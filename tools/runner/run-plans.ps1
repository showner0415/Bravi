# 계획을 세션 하나씩 이어 돌리는 러너 — /clear + "계획 계속 진행해줘"를 대신한다.
# 쓰기:  powershell -ExecutionPolicy Bypass -File tools\runner\run-plans.ps1 [-MaxRuns 5] [-Model claude-opus-5-5] [-Effort high]
# 세션마다 새 claude -p(--continue · --resume 없음)라 앞 세션의 대화는 다음 세션에 실리지 않는다.
# 세션이 .runner/status.json에 state=continue를 쓰고 커밋이 늘었을 때만 다음 세션을 띄운다. 그 밖엔 멈춘다.
# 도중에 멈추려면 .runner/STOP 파일을 만든다(지금 세션이 끝난 뒤 멈춘다).
param(
    [int]$MaxRuns = 6,
    [string]$Model = 'claude-opus-5-5',
    [string]$Effort = 'high',
    [string]$Prompt = '계획 계속 진행해줘 (메인 스토리 묶음 갈래)',
    [double]$MaxBudgetUsd = 0
)

$ErrorActionPreference = 'Continue'
[Console]::OutputEncoding = New-Object System.Text.UTF8Encoding $false
$OutputEncoding = [Console]::OutputEncoding
# -p는 턴이 끝난 뒤 백그라운드 하위 에이전트를 기본 10분만 기다리고 죽인다(2026-12-08 planner가 잘림). 0 = 끝까지 기다림.
$env:CLAUDE_CODE_PRINT_BG_WAIT_CEILING_MS = '0'

$repo = (Resolve-Path (Join-Path $PSScriptRoot '..\..')).Path
Set-Location $repo
$runDir = Join-Path $repo '.runner'
New-Item -ItemType Directory -Force $runDir | Out-Null
$statusPath = Join-Path $runDir 'status.json'
$stopPath = Join-Path $runDir 'STOP'
$summaryPath = Join-Path $runDir 'summary.md'
$sysPromptFile = Join-Path $PSScriptRoot 'runner-prompt.md'

$claude = (Get-Command claude -ErrorAction SilentlyContinue).Source
if (-not $claude) { $claude = Join-Path $env:USERPROFILE '.local\bin\claude.exe' }
if (-not (Test-Path $claude)) { Write-Host 'claude를 찾지 못했다.'; exit 1 }

function Get-Head { (git rev-parse HEAD).Trim() }

# 누가 summary.md를 잠깐 열고 있어도(편집기 · 감시) 보고가 사라지지 않게 몇 번 다시 쓴다.
function Add-Summary([string[]]$lines) {
    for ($i = 0; $i -lt 30; $i++) {
        try { Add-Content -LiteralPath $summaryPath -Encoding UTF8 -Value $lines -ErrorAction Stop; return }
        catch { Start-Sleep -Seconds 2 }
    }
    Write-Line 'summary.md에 쓰지 못함 — 세션 보고는 .runner\run-*.md에 있다' 'Red'
}

function Write-Line([string]$text, [string]$color = 'Gray') {
    Write-Host ("[{0}] {1}" -f (Get-Date -Format 'HH:mm:ss'), $text) -ForegroundColor $color
}

function Get-Short([string]$s, [int]$n) {
    if (-not $s) { return '' }
    $s = ($s -replace '\s+', ' ').Trim()
    if ($s.Length -gt $n) { return $s.Substring(0, $n) + '…' }
    return $s
}

# stream-json 한 줄을 사람이 볼 한 줄로. 하위 에이전트 안쪽 메시지는 건너뛴다.
function Show-Event([string]$line) {
    if ($line.Length -gt 400000) { return $null }
    try { $o = $line | ConvertFrom-Json } catch { return $null }
    if ($o.type -eq 'result') { return $o }
    if ($o.type -ne 'assistant' -or $o.parent_tool_use_id) { return $null }
    foreach ($b in $o.message.content) {
        if ($b.type -eq 'text' -and $b.text.Trim()) {
            Write-Line (Get-Short $b.text 220) 'White'
        } elseif ($b.type -eq 'tool_use') {
            $i = $b.input
            $what = $i.description
            if (-not $what) { $what = $i.file_path }
            if (-not $what) { $what = $i.pattern }
            if (-not $what) { $what = $i.command }
            Write-Line ("  · {0} {1}" -f $b.name, (Get-Short ([string]$what) 140)) 'DarkGray'
        }
    }
    return $null
}

$branch = (git rev-parse --abbrev-ref HEAD).Trim()
Write-Line "러너 시작 — 브랜치 $branch, 최대 $MaxRuns 세션, $Model / $Effort" 'Cyan'
Add-Summary ("`n# 러너 {0} — {1}`n" -f (Get-Date -Format 'yyyy-MM-dd HH:mm'), $branch)

$stopReason = "최대 세션 수($MaxRuns)에 닿음"
for ($run = 1; $run -le $MaxRuns; $run++) {
    if (Test-Path $stopPath) { Remove-Item $stopPath -Force; $stopReason = '.runner/STOP 파일'; break }
    if (Test-Path $statusPath) { Remove-Item $statusPath -Force }

    $stamp = Get-Date -Format 'yyyyMMdd-HHmmss'
    $logPath = Join-Path $runDir "run-$stamp.jsonl"
    $headBefore = Get-Head
    $clock = [Diagnostics.Stopwatch]::StartNew()
    Write-Line "세션 $run 시작 (로그 .runner\run-$stamp.jsonl)" 'Cyan'

    $cliArgs = @('-p', $Prompt,
        '--model', $Model, '--effort', $Effort,
        '--permission-mode', 'auto', '--permission-prompts', 'none',
        '--append-system-prompt-file', $sysPromptFile,
        '--output-format', 'stream-json', '--verbose',
        '--name', "runner-$stamp")
    if ($MaxBudgetUsd -gt 0) { $cliArgs += @('--max-budget-usd', [string]$MaxBudgetUsd) }

    $result = $null
    & $claude @cliArgs | ForEach-Object {
        Add-Content -LiteralPath $logPath -Value $_ -Encoding UTF8
        $r = Show-Event $_
        if ($r) { $result = $r }
    }
    $exitCode = $LASTEXITCODE
    $headAfter = Get-Head

    $status = $null
    if (Test-Path $statusPath) {
        try { $status = Get-Content -LiteralPath $statusPath -Raw -Encoding UTF8 | ConvertFrom-Json } catch { $status = $null }
    }
    $state = if ($status) { [string]$status.state } else { '(없음)' }
    $next = if ($status) { [string]$status.next } else { '' }
    $why = if ($status) { [string]$status.reason } else { '' }
    $cost = if ($result) { '{0:N2}' -f $result.total_cost_usd } else { '?' }
    $mins = '{0:N0}' -f $clock.Elapsed.TotalMinutes
    $dirty = (git status --porcelain | Measure-Object).Count

    $report = if ($result) { [string]$result.result } else { '(결과 없음)' }
    Set-Content -LiteralPath (Join-Path $runDir "run-$stamp.md") -Encoding UTF8 -Value $report
    Add-Summary @(
        "## 세션 $run — $stamp — state=$state next=$next — 종료코드 $exitCode, ${mins}분, `$$cost, 커밋 $($headBefore.Substring(0,7))→$($headAfter.Substring(0,7)), 커밋 안 된 파일 $dirty",
        '', "상태: $why", '', $report, '')
    Write-Line "세션 $run 끝 — state=$state next=$next ($why) · ${mins}분 · `$$cost" 'Cyan'

    if ($exitCode -ne 0 -or -not $result -or $result.is_error) { $stopReason = "세션이 오류로 끝남(종료코드 $exitCode) — 한도에 걸렸는지 로그를 볼 것"; break }
    if (-not $status) { $stopReason = '상태 파일이 없음'; break }
    if ($state -ne 'continue') { $stopReason = "세션이 멈춤을 청함: $why"; break }
    if ($headAfter -eq $headBefore) { $stopReason = '커밋이 늘지 않음 — 같은 자리를 되풀이하지 않게 멈춤'; break }
    if ($dirty -gt 0) { Write-Line "주의: 커밋 안 된 파일 $dirty 개(다른 세션의 것일 수 있다)" 'Yellow' }
}

Write-Line "러너 멈춤 — $stopReason" 'Yellow'
Write-Line "보고 모음: .runner\summary.md" 'Yellow'
Add-Summary "**러너 멈춤** — $stopReason`n"
