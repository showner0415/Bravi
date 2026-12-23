# Q02j: checks of tests/check.ps1 -UntilDone (the outer loop) with a fake child. No Godot, no real cache, no turn queue.
# BRAVI_CHECK_UNTIL_CHILD points at the fake; BRAVI_FAKE_ROUNDS is the case file, one round per line: "exit|line;line;...".
# Last line: "untilq: PASS n/n" or "untilq: FAIL k/n". (ASCII only: Windows PowerShell 5.1.)
$ErrorActionPreference = 'Stop'
$check = Join-Path $PSScriptRoot 'check.ps1'
$scratch = Join-Path ([System.IO.Path]::GetTempPath()) ("untilq-" + [guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Force -Path $scratch | Out-Null
$envNames = 'BRAVI_CHECK_UNTIL_CHILD', 'BRAVI_FAKE_ROUNDS', 'BRAVI_CHECK_UNTIL_WAIT_MIN', 'BRAVI_CHECK_UNTIL_STALL', 'BRAVI_CHECK_UNTIL_ROUNDS', 'BRAVI_CHECK_CACHE', 'BRAVI_CHECK_REUSE_SINCE'
$oldEnv = @{}
foreach ($k in $envNames) { $oldEnv[$k] = [Environment]::GetEnvironmentVariable($k) }
$results = New-Object System.Collections.Generic.List[object]
$caseNo = 0

$fake = Join-Path $scratch 'fake-child.ps1'
Set-Content -LiteralPath $fake -Encoding ascii -Value @'
$f = $env:BRAVI_FAKE_ROUNDS
$n = 0
if (Test-Path -LiteralPath "$f.count") { $n = [int](Get-Content -LiteralPath "$f.count") }
$n++
Set-Content -LiteralPath "$f.count" -Value $n
Add-Content -LiteralPath "$f.calls" -Value (($args -join '|') + "|since=$env:BRAVI_CHECK_REUSE_SINCE")
$rows = @(Get-Content -LiteralPath $f)
$row = $rows[[math]::Min($n, $rows.Count) - 1]
$cut = $row.IndexOf('|')
foreach ($l in $row.Substring($cut + 1).Split(';')) { Write-Output $l }
exit ([int]$row.Substring(0, $cut))
'@

function New-Round([int]$code, [string]$check, [int]$left = 0, [string]$key = 'k1-aaaaaaa', [string]$extra = '') {
	$l = @("check: tree abc1234 (clean) key $key (drop 0) base none changed 0 paths")
	if ($extra) { $l += $extra }
	$l += 'cache: C:\x (ran 3, reused 2) | godot runs 1'
	if ($left -gt 0) { $l += "budget: stopped at 400s, done 3 units, left $left units (a) -- run the same command again to continue" }
	$l += "CHECK: $check"
	return ("$code|" + ($l -join ';'))
}

function Invoke-Check([string[]]$a) {
	$out = @(& powershell -NoProfile -ExecutionPolicy Bypass -File $script:check @a 2>&1 | ForEach-Object { "$_" })
	return @{ Out = $out; Exit = $LASTEXITCODE }
}

function Invoke-Case([string[]]$rounds, [string[]]$a) {
	$script:caseNo++
	$dir = Join-Path $script:scratch ("c{0}" -f $script:caseNo)
	New-Item -ItemType Directory -Force -Path $dir | Out-Null
	$f = Join-Path $dir 'rounds.txt'
	Set-Content -LiteralPath $f -Encoding ascii -Value $rounds
	$env:BRAVI_FAKE_ROUNDS = $f
	if ($a -notcontains '-LogDir') { $a += @('-LogDir', (Join-Path $dir 'log')) }
	$r = Invoke-Check $a
	$r.Calls = @()
	if (Test-Path -LiteralPath "$f.calls") { $r.Calls = @(Get-Content -LiteralPath "$f.calls") }
	$r.Ends = @($r.Out | Where-Object { $_ -cmatch '^CHECK: ' })
	$r.Rounds = @($r.Out | Where-Object { $_ -match '^round \d+:' })
	$r.Last = ''; if ($r.Out.Count -gt 0) { $r.Last = $r.Out[$r.Out.Count - 1] }
	$r.Text = $r.Out -join "`n"
	$r.Dir = $dir
	return $r
}

function Add-Result([string]$id, [bool]$ok, [string]$why) {
	$script:results.Add(@{ Id = $id; Ok = $ok })
	$tag = 'FAIL'; if ($ok) { $tag = 'PASS' }
	Write-Output ("untilq,{0},{1},{2}" -f $id, $tag, $why)
}

# one end line, and it is the last line of the output
function Test-End($r, [string]$text, [int]$code) { return (($r.Exit -eq $code) -and ($r.Ends.Count -eq 1) -and ($r.Last -like "CHECK: $text ``[*")) }

try {
	foreach ($k in $envNames) { [Environment]::SetEnvironmentVariable($k, $null) }
	$env:BRAVI_CHECK_UNTIL_CHILD = $fake
	$env:BRAVI_CHECK_CACHE = Join-Path $scratch 'cache'

	$r = Invoke-Case @((New-Round 4 'PARTIAL [1s]' 10 -extra 'mark: one'), (New-Round 4 'PARTIAL [1s]' 4), (New-Round 0 'OK [1s]' 0 -extra 'mark: three')) @('-UntilDone')
	Add-Result 'U1' ((Test-End $r 'OK' 0) -and $r.Rounds.Count -eq 3 -and $r.Text.Contains('mark: three') -and -not $r.Text.Contains('mark: one')) ("exit $($r.Exit) rounds $($r.Rounds.Count) :: $($r.Last)")

	$r = Invoke-Case @((New-Round 1 'FAIL (left 5) [1s]' 5), (New-Round 1 'FAIL [1s]')) @('-UntilDone')
	$fr = [string](@($r.Out | Where-Object { $_ -like 'untildone: rounds*' }) | Select-Object -First 1)
	Add-Result 'U2' ((Test-End $r 'FAIL' 1) -and $r.Rounds.Count -eq 2 -and $fr -match 'fail rounds .*\\r1 .*\\r2') ("exit $($r.Exit) :: $fr")

	$r = Invoke-Case @((New-Round 1 'FAIL (load) [1s]')) @('-UntilDone')
	Add-Result 'U3' ((Test-End $r 'FAIL (load)' 1) -and $r.Calls.Count -eq 1) ("exit $($r.Exit) calls $($r.Calls.Count) :: $($r.Last)")

	$wait = New-Round 4 'PARTIAL [1s]' 0 -extra 'turn: still waiting after 5s (place kept) -- run the same command again to continue'
	$r = Invoke-Case @($wait, $wait, (New-Round 0 'OK [1s]')) @('-UntilDone')
	Add-Result 'U4' ((Test-End $r 'OK' 0) -and $r.Calls.Count -eq 3 -and $r.Text.Contains('turn waits 2 (10s)')) ("exit $($r.Exit) calls $($r.Calls.Count)")

	$same = New-Round 4 'PARTIAL [1s]' 5
	$r = Invoke-Case @($same, $same, $same, (New-Round 0 'OK [1s]')) @('-UntilDone')
	Add-Result 'U5' ((Test-End $r 'FAIL (stalled, left 5)' 1) -and $r.Calls.Count -eq 3) ("exit $($r.Exit) calls $($r.Calls.Count) :: $($r.Last)")

	$r = Invoke-Case @((New-Round 4 'PARTIAL [1s]' 9), (New-Round 4 'PARTIAL [1s]' 3 'k1-bbbbbbb'), (New-Round 0 'OK [1s]')) @('-UntilDone')
	Add-Result 'U6' ((Test-End $r 'PARTIAL (tree changed: k1-aaaaaaa -> k1-bbbbbbb)' 4) -and $r.Calls.Count -eq 2) ("exit $($r.Exit) calls $($r.Calls.Count) :: $($r.Last)")

	$r = Invoke-Case @('2|CHECK: FAIL (table check: 1 problems) exit 2', (New-Round 0 'OK [1s]')) @('-UntilDone')
	Add-Result 'U7a' ((Test-End $r 'FAIL (table check: 1 problems) exit 2' 2) -and $r.Calls.Count -eq 1) ("exit $($r.Exit) :: $($r.Last)")

	$r = Invoke-Case @((New-Round 3 'FAIL (no turn) [1s]'), (New-Round 0 'OK [1s]')) @('-UntilDone')
	Add-Result 'U7b' ((Test-End $r 'FAIL (no turn)' 3) -and $r.Calls.Count -eq 1) ("exit $($r.Exit) :: $($r.Last)")

	$spaced = Join-Path $scratch 'log with space'
	$r = Invoke-Case @((New-Round 0 'OK [1s]')) @('-UntilDone', '-Full', '-Tests', 'a,b', '-LogDir', $spaced)
	$r2 = Invoke-Case @((New-Round 0 'OK [1s]')) @('-UntilDone', '-Budget', '60')
	$c1 = [string]($r.Calls | Select-Object -First 1); $c2 = [string]($r2.Calls | Select-Object -First 1)
	$f1 = "|$c1|"; $f2 = "|$c2|"
	$ok = ($f1 -notmatch '\|-UntilDone\|') -and $f1.Contains('|-Full|') -and $f1.Contains('|-Budget|450|') -and $f2.Contains('|-Budget|60|') -and $f1.Contains('|-Tests|a,b|') -and $f1.Contains("|-LogDir|$spaced\r1|") -and ($c1 -match '\|since=\d+$') -and (Test-Path -LiteralPath (Join-Path $spaced 'summary.txt'))
	Add-Result 'U8' $ok ("$c1 :: $c2")

	$r = Invoke-Case @((New-Round 0 'OK [1s]')) @('-UntilDone', '-NoCache')
	$r2 = Invoke-Case @((New-Round 0 'OK [1s]')) @('-UntilDone', '-Shots', (Join-Path $scratch 'shots'))
	Add-Result 'U9' ($r.Exit -eq 2 -and $r2.Exit -eq 2 -and $r.Calls.Count -eq 0 -and $r2.Calls.Count -eq 0) ("exits $($r.Exit),$($r2.Exit) calls $($r.Calls.Count),$($r2.Calls.Count)")

	$env:BRAVI_CHECK_UNTIL_WAIT_MIN = '0'
	$r = Invoke-Case @($wait, (New-Round 0 'OK [1s]')) @('-UntilDone')
	Add-Result 'U10' ((Test-End $r 'PARTIAL (turn wait cap)' 4) -and $r.Calls.Count -eq 1) ("exit $($r.Exit) :: $($r.Last)")
	$env:BRAVI_CHECK_UNTIL_WAIT_MIN = $null

	$dry = @('-DryRun', '-Base', 'HEAD', '-Head', 'HEAD', '-Tests', 'bind_tests')
	$r = Invoke-Case @((New-Round 0 'OK [1s]')) (@('-UntilDone') + $dry)
	Add-Result 'U11' ((Test-End $r 'OK (dry run)' 0) -and $r.Rounds.Count -eq 0 -and $r.Calls.Count -eq 0) ("exit $($r.Exit) :: $($r.Last)")

	$r = Invoke-Case @((New-Round 0 'OK [1s]')) $dry
	Add-Result 'U12' ((Test-End $r 'OK (dry run)' 0) -and $r.Calls.Count -eq 0 -and -not $r.Text.Contains('untildone:')) ("exit $($r.Exit) :: $($r.Last)")

	# Q02k D1: a round that waited and then got the turn counts too (turn: waited Ns)
	$w1 = New-Round 4 'PARTIAL [1s]' 0 -extra 'turn: still waiting after 5s (place kept) -- run the same command again to continue'
	$w2 = New-Round 4 'PARTIAL [1s]' 4 -extra 'turn: waited 7s'
	$w3 = New-Round 0 'OK [1s]' 0 -extra 'turn: waited 6s'
	$r = Invoke-Case @($w1, $w2, $w3) @('-UntilDone')
	$rl2 = [string]($r.Rounds | Select-Object -Skip 1 -First 1)
	Add-Result 'U13' ((Test-End $r 'OK' 0) -and $r.Calls.Count -eq 3 -and $r.Text.Contains('turn waits 3 (18s)') -and $rl2.Contains('| wait 7s')) ("exit $($r.Exit) :: $rl2")

	# Q02k D1: the 60 minute cap counts granted rounds too (the code before Q02k made 3 calls and ended OK)
	$env:BRAVI_CHECK_UNTIL_WAIT_MIN = '1'
	$c1 = New-Round 4 'PARTIAL [1s]' 5 -extra 'turn: waited 58s'
	$c2 = New-Round 4 'PARTIAL [1s]' 0 -extra 'turn: still waiting after 5s (place kept) -- run the same command again to continue'
	$r = Invoke-Case @($c1, $c2, (New-Round 0 'OK [1s]')) @('-UntilDone')
	Add-Result 'U14' ((Test-End $r 'PARTIAL (turn wait cap)' 4) -and $r.Calls.Count -eq 2) ("exit $($r.Exit) calls $($r.Calls.Count) :: $($r.Last)")
	$env:BRAVI_CHECK_UNTIL_WAIT_MIN = $null
} catch {
	Write-Output ("untilq,error,FAIL,{0}" -f $_.Exception.Message)
	$results.Add(@{ Id = 'error'; Ok = $false })
} finally {
	foreach ($k in $envNames) { [Environment]::SetEnvironmentVariable($k, $oldEnv[$k]) }
	Remove-Item -LiteralPath $scratch -Recurse -Force -ErrorAction SilentlyContinue
}

$n = $results.Count
$bad = @($results | Where-Object { -not $_.Ok }).Count
if ($bad -eq 0 -and $n -gt 0) { Write-Output "untilq: PASS $n/$n"; exit 0 }
Write-Output "untilq: FAIL $bad/$n"
exit 1
