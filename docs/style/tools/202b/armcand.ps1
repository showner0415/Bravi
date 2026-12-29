# plan 202b v1.10: 팔 후보 k1·k2·k3 — 견본의 armAim 겹 넷을 투명 바탕으로 굽고, 겹을 갈아 끼운 그림 데이터 · 자세 파일을 만들어 compose + measure-v0를 돌린다. 생성 0 · Godot 0.
# powershell -File armcand.ps1 -Cand k1 [-Shx 3 -Shy 7]   (arm_deg는 견본의 K 표에서 읽는다)
param([string]$Cand, [double]$Shx = 3, [double]$Shy = 7, [switch]$NoMeasure, [switch]$Rest)
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Drawing
$repo = [IO.Path]::GetFullPath("$PSScriptRoot\..\..\..\.."); $t = $PSScriptRoot
$root = "$env:TEMP\bravi-style\202b"; $o = "$root\s6\$Cand"; New-Item -ItemType Directory -Force $o | Out-Null
$u = New-Object Text.UTF8Encoding($false)
$html = "$repo\docs\style\samples\202b-nineteenth-opponent.html"
$PArm = [double][regex]::Match([IO.File]::ReadAllText($html, $u), "(?m)^\s*${Cand}: \{ arm: (-?[\d.]+)").Groups[1].Value
$prof = "$o\edge"
$edge = Get-ChildItem 'C:\Program Files (x86)\Microsoft\Edge\Application\*\msedge.exe' | Sort-Object { [version]$_.Directory.Name } -Descending | Select-Object -First 1 -ExpandProperty FullName
$url = 'file:///' + ($html -replace '\\', '/')
$layers = @()
foreach ($n in 'sleeve', 'fist', 'sword', 'blade') {
  $png = "$o\sheet-$n.png"; if (Test-Path $png) { Remove-Item $png }
  $p = Start-Process $edge -PassThru -WindowStyle Hidden -ArgumentList '--headless', '--disable-gpu', '--hide-scrollbars', '--no-first-run', '--force-device-scale-factor=1', '--allow-file-access-from-files', "--user-data-dir=$prof", '--virtual-time-budget=3000', '--default-background-color=00000000', '--window-size=1536,1024', "--screenshot=$png", "`"$url`?aim=$Cand&layer=$n#aim-layer`""
  $p | Wait-Process -Timeout 60
  for ($w = 0; $w -lt 50 -and -not (Test-Path $png); $w++) { Start-Sleep -Milliseconds 200 }
  Start-Sleep -Milliseconds 300
  $b = [Drawing.Bitmap]::new($png); $W = $b.Width; $H = $b.Height
  $x0 = 99999; $y0 = 99999; $x1 = -1; $y1 = -1
  $bd = $b.LockBits((New-Object Drawing.Rectangle(0, 0, $W, $H)), 'ReadOnly', 'Format32bppArgb'); $px = New-Object byte[] ($bd.Stride * $H); [Runtime.InteropServices.Marshal]::Copy($bd.Scan0, $px, 0, $px.Length); $st = $bd.Stride; $b.UnlockBits($bd)
  for ($y = 0; $y -lt $H; $y++) { $r = $y * $st + 3; for ($x = 0; $x -lt $W; $x++) { if ($px[$r + 4 * $x] -ne 0) { if ($x -lt $x0) { $x0 = $x }; if ($x -gt $x1) { $x1 = $x }; if ($y -lt $y0) { $y0 = $y }; if ($y -gt $y1) { $y1 = $y } } } }
  if ($x1 -lt 0 -or $x0 -le 0 -or $y0 -le 0 -or $x1 -ge $W - 1 -or $y1 -ge $H - 1) { throw "$n box $x0 $y0 $x1 $y1" }
  $c = $b.Clone((New-Object Drawing.Rectangle($x0, $y0, ($x1 - $x0 + 1), ($y1 - $y0 + 1))), 'Format32bppArgb'); $b.Dispose()
  $f = "$o\arm_aim_$n.png"; $c.Save($f); $c.Dispose()
  $layers += [ordered]@{ file = ($f -replace '\\', '/'); joint = @((1269.5 - $x0), (299 - $y0)); upp = @(0.42, 0.42); part = -1 }
}
Get-CimInstance Win32_Process -Filter "Name='msedge.exe'" | Where-Object { $_.CommandLine -like "*$prof*" } | ForEach-Object { cmd /c "taskkill /PID $($_.ProcessId) /T /F >nul 2>&1" }
$layers[0].part = 3; $layers[1].part = 4
# 칼끝: 날 겹에서 자루 가운데(G)로부터 가장 먼 불투명 화소
$m = [regex]::Match([IO.File]::ReadAllText($html, $u), "(?m)^\s*${Cand}: \{.*?G: \[(-?[\d.]+), (-?[\d.]+)\]")
$gx = [double]$m.Groups[1].Value; $gy = [double]$m.Groups[2].Value; $r = - $PArm * [Math]::PI / 180
$ax = $gx * [Math]::Cos($r) - $gy * [Math]::Sin($r) + $layers[3].joint[0]; $ay = $gx * [Math]::Sin($r) + $gy * [Math]::Cos($r) + $layers[3].joint[1]
$b = [Drawing.Bitmap]::new($layers[3].file); $best = -1; $tip = $null
for ($y = 0; $y -lt $b.Height; $y++) { for ($x = 0; $x -lt $b.Width; $x++) { if ($b.GetPixel($x, $y).A -ge 128) { $d = ($x - $ax) * ($x - $ax) + ($y - $ay) * ($y - $ay); if ($d -gt $best) { $best = $d; $tip = @($x, $y) } } } }
$b.Dispose(); $layers[3].tip = $tip
$art = [IO.File]::ReadAllText("$root\s5\gemma_art_final.json") | ConvertFrom-Json
$aim = $art.arms | Where-Object { $_.key -eq 'armAim' }
# v1.12: 대기는 지금 팔을 새 키 armRest로, armAim은 P 예비의 새 팔
if ($Rest) { $art.arms = @($art.arms) + @([pscustomobject]@{ key = 'armRest'; rotation = $aim.rotation; layers = $aim.layers }) }
$aim.layers = $layers
[IO.File]::WriteAllText("$o\art.json", ($art | ConvertTo-Json -Depth 8), $u)
$opp = [IO.File]::ReadAllText("$repo\data\opponents\opponent_19.tres", $u)
$re = '(?s)(\[sub_resource type="Resource" id="pose_p_tell"\].*?)(\r?\n\r?\n)'
$block = [regex]::Match($opp, $re).Groups[1].Value
$new = $block -replace '(?m)^arm_deg = .*?(?=\r?$)', "arm_deg = $PArm"
$new = $new -replace '(?m)^shoulder = .*?(?=\r?$)', "shoulder = Vector2($Shx, $Shy)"
$opp = $opp.Replace($block, $new)
if ($Rest) { $opp = $opp -replace '(?s)(id="pose_idle"\].*?arm_art = &")armAim"', '${1}armRest"' }
[IO.File]::WriteAllText("$o\opp.tres", $opp, $u)
& powershell -NoProfile -ExecutionPolicy Bypass -File "$t\compose.ps1" -Art "$o\art.json" -Out "$o\composed" -Opp "$o\opp.tres" -PArm $PArm -BowHead 22 -Color | Out-Null
if ($LASTEXITCODE) { throw 'compose' }
if (-not $NoMeasure) { & powershell -NoProfile -ExecutionPolicy Bypass -File "$t\measure-v0.ps1" -ProbeDir "$o\composed" -SwordPng "$root\s5\pieces\sword.png" -SwordJointTip 'joint=57/495,tip=57/4' | Set-Content "$o\measure.txt" -Encoding utf8 }
"done $Cand arm=$PArm shoulder=($Shx,$Shy) tip=$($tip -join ',')"
