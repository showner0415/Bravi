# Q02j: checks of tests/check.ps1 -UntilDone (the outer loop) with a fake child. No Godot, no real cache, no turn queue.
# BRAVI_CHECK_UNTIL_CHILD points at the fake; BRAVI_FAKE_ROUNDS is the case file, one round per line: "exit|line;line;...".
# U16 / U17 (and the b controls): the real check.ps1 up to the turn - fake Godot (.cmd), scratch queue and cache, no Godot. They are started side by side first and judged at the end.
# Last line: "untilq: PASS n/n" or "untilq: FAIL k/n". (ASCII only: Windows PowerShell 5.1.)
$ErrorActionPreference = 'Stop'
$check = Join-Path $PSScriptRoot 'check.ps1'
$scratch = Join-Path ([System.IO.Path]::GetTempPath()) ("untilq-" + [guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Force -Path $scratch | Out-Null
$envNames = 'BRAVI_CHECK_UNTIL_CHILD', 'BRAVI_FAKE_ROUNDS', 'BRAVI_CHECK_UNTIL_WAIT_MIN', 'BRAVI_CHECK_UNTIL_STALL', 'BRAVI_CHECK_UNTIL_ROUNDS', 'BRAVI_CHECK_CACHE', 'BRAVI_CHECK_REUSE_SINCE', 'BRAVI_CHECK_UNTIL_WAIT_SEC', 'BRAVI_CHECK_FG_SEC', 'BRAVI_TURN_QUEUE', 'BRAVI_TURN_FAKE_PROCS', 'BRAVI_CHECK_USERDATA'
$standins = New-Object System.Collections.Generic.List[object]
$reals = New-Object System.Collections.Generic.List[object]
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
Add-Content -LiteralPath "$f.waitenv" -Value $env:BRAVI_CHECK_UNTIL_WAIT_SEC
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
	$r.WaitEnv = @()
	if (Test-Path -LiteralPath "$f.waitenv") { $r.WaitEnv = @(Get-Content -LiteralPath "$f.waitenv") }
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

function Test-WaitEnv($r, [string[]]$want) { return (($r.WaitEnv -join ',') -eq ($want -join ',')) }

# one real check.ps1 call (no -UntilDone: the env stands in for being a child) in its own process, queue, cache and log folder; env values are set only while it starts
function Start-Real([string]$id, [string]$fgSec, [string]$untilSec, [bool]$standin) {
	$dir = Join-Path $script:scratch $id
	$q = Join-Path $dir 'queue'
	New-Item -ItemType Directory -Force -Path $q | Out-Null
	$godotCmd = Join-Path $dir 'fake-godot.cmd'
	Set-Content -LiteralPath $godotCmd -Encoding ascii -Value @('@echo off', 'if "%1"=="--version" (echo 4.7.2.fake& exit /b 0)', 'echo %* >> "%~dp0ran.txt"', 'echo ERROR: fake godot', 'exit /b 1')
	$procs = Join-Path $dir 'fake-procs.txt'
	Set-Content -LiteralPath $procs -Encoding ascii -Value @()
	$sp = $null
	if ($standin) {
		$sp = Start-Process -FilePath powershell -ArgumentList '-NoProfile -Command Start-Sleep 300' -PassThru -WindowStyle Hidden
		$script:standins.Add($sp)
		$null = $sp.Handle
		$path = Join-Path $q '20200101000000000-ahead.ticket'
		Set-Content -LiteralPath $path -Encoding ascii -Value ("ahead joined 2020-01-01T00:00:00 from X:\old owner={0}:{1} mode=solo wt=C:\x kept=0" -f $sp.Id, $sp.StartTime.Ticks)
	}
	$vals = @{ BRAVI_TURN_QUEUE = $q; BRAVI_TURN_FAKE_PROCS = $procs; BRAVI_CHECK_USERDATA = '0'; BRAVI_CHECK_CACHE = (Join-Path $dir 'cache'); BRAVI_CHECK_FG_SEC = $fgSec; BRAVI_CHECK_UNTIL_WAIT_SEC = $untilSec }
	$saved = @{}
	foreach ($k in $vals.Keys) { $saved[$k] = [Environment]::GetEnvironmentVariable($k); [Environment]::SetEnvironmentVariable($k, $vals[$k]) }
	$outF = Join-Path $dir 'out.txt'; $errF = Join-Path $dir 'err.txt'
	$argStr = ('-NoProfile -ExecutionPolicy Bypass -File "{0}" -Turn untilq-{1} -Tests bind_tests -Budget 450 -Godot "{2}" -LogDir "{3}"' -f $script:check, [guid]::NewGuid().ToString('N').Substring(0, 8), $godotCmd, (Join-Path $dir 'log'))
	$p = Start-Process -FilePath powershell -ArgumentList $argStr -PassThru -WindowStyle Hidden -RedirectStandardOutput $outF -RedirectStandardError $errF
	$null = $p.Handle
	foreach ($k in $vals.Keys) { [Environment]::SetEnvironmentVariable($k, $saved[$k]) }
	$script:reals.Add(@{ Id = $id; Proc = $p; Out = $outF; Dir = $dir; Queue = $q; Start = Get-Date })
}

# one real -DryRun call beside the others; the fake child's .calls file shows whether the outer loop ran
function Start-Dry([string]$id, [string]$argStr) {
	$dir = Join-Path $script:scratch $id
	New-Item -ItemType Directory -Force -Path (Join-Path $dir 'queue') | Out-Null
	$f = Join-Path $dir 'rounds.txt'
	Set-Content -LiteralPath $f -Encoding ascii -Value (New-Round 0 'OK [1s]')
	$saved = $env:BRAVI_FAKE_ROUNDS
	$env:BRAVI_FAKE_ROUNDS = $f
	$outF = Join-Path $dir 'out.txt'
	$p = Start-Process -FilePath powershell -ArgumentList ('-NoProfile -ExecutionPolicy Bypass -File "{0}" {1} -LogDir "{2}"' -f $script:check, $argStr, (Join-Path $dir 'log')) -PassThru -WindowStyle Hidden -RedirectStandardOutput $outF -RedirectStandardError (Join-Path $dir 'err.txt')
	$null = $p.Handle
	$env:BRAVI_FAKE_ROUNDS = $saved
	$script:reals.Add(@{ Id = $id; Proc = $p; Out = $outF; Dir = $dir; Queue = (Join-Path $dir 'queue'); Start = Get-Date })
}

function Get-Dry([string]$id) {
	$x = Get-Real $id
	$x.Ends = @($x.Lines | Where-Object { $_ -cmatch '^CHECK: ' })
	$x.Rounds = @($x.Lines | Where-Object { $_ -match '^round \d+:' })
	$x.Called = Test-Path -LiteralPath (Join-Path (Join-Path $script:scratch $id) 'rounds.txt.calls')
	return $x
}

function Get-Real([string]$id) {
	$e = $script:reals | Where-Object { $_.Id -eq $id } | Select-Object -First 1
	if (-not $e.Proc.WaitForExit(240000)) { $e.Proc.Kill() }
	$sec = [int]($e.Proc.ExitTime - $e.Start).TotalSeconds
	$lines = @(); if (Test-Path -LiteralPath $e.Out) { $lines = @(Get-Content -LiteralPath $e.Out) }
	$last = ''; if ($lines.Count -gt 0) { $last = [string]$lines[$lines.Count - 1] }
	return @{ Lines = $lines; Text = ($lines -join "`n"); Exit = $e.Proc.ExitCode; Last = $last; Ran = (Test-Path -LiteralPath (Join-Path $e.Dir 'ran.txt')); Tickets = @(Get-ChildItem -LiteralPath $e.Queue -Filter '*.ticket' -ErrorAction SilentlyContinue).Count; Sec = $sec }
}

# one end line, and it is the last line of the output
function Test-End($r, [string]$text, [int]$code) { return (($r.Exit -eq $code) -and ($r.Ends.Count -eq 1) -and ($r.Last -like "CHECK: $text ``[*")) }

try {
	foreach ($k in $envNames) { [Environment]::SetEnvironmentVariable($k, $null) }
	$env:BRAVI_CHECK_UNTIL_CHILD = $fake
	$env:BRAVI_CHECK_CACHE = Join-Path $scratch 'cache'

	# the real-check cases do not lean on each other: start them all now, judge them after the fake-child cases
	Start-Real 'U16' '205' '25' $true
	Start-Real 'U16b' '205' '' $true
	Start-Real 'U17' '60' '600' $false
	Start-Real 'U17b' '60' '' $false
	$dry = '-DryRun -Base HEAD -Head HEAD -Tests bind_tests'
	Start-Dry 'U11' "-UntilDone $dry"
	Start-Dry 'U12' $dry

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

	# Q02k D1: a round that waited and then got the turn counts too (turn: waited Ns)
	$w1 = New-Round 4 'PARTIAL [1s]' 0 -extra 'turn: still waiting after 5s (place kept) -- run the same command again to continue'
	$w2 = New-Round 4 'PARTIAL [1s]' 4 -extra 'turn: waited 7s'
	$w3 = New-Round 0 'OK [1s]' 0 -extra 'turn: waited 6s'
	$r = Invoke-Case @($w1, $w2, $w3) @('-UntilDone')
	$rl2 = [string]($r.Rounds | Select-Object -Skip 1 -First 1)
	Add-Result 'U13' ((Test-End $r 'OK' 0) -and $r.Calls.Count -eq 3 -and $r.Text.Contains('turn waits 3 (18s)') -and $rl2.Contains('| wait 7s') -and (Test-WaitEnv $r @('900', '900', '900'))) ("exit $($r.Exit) :: $rl2")

	# Q02k D1: the 60 minute cap counts granted rounds too (the code before Q02k made 3 calls and ended OK)
	$env:BRAVI_CHECK_UNTIL_WAIT_MIN = '1'
	$c1 = New-Round 4 'PARTIAL [1s]' 5 -extra 'turn: waited 58s'
	$c2 = New-Round 4 'PARTIAL [1s]' 0 -extra 'turn: still waiting after 5s (place kept) -- run the same command again to continue'
	$r = Invoke-Case @($c1, $c2, (New-Round 0 'OK [1s]')) @('-UntilDone')
	Add-Result 'U14' ((Test-End $r 'PARTIAL (turn wait cap)' 4) -and $r.Calls.Count -eq 2) ("exit $($r.Exit) calls $($r.Calls.Count) :: $($r.Last)")
	# Q02k D2: the child gets min(900, wait cap left) seconds to wait for the turn
	$u15a = New-Round 4 'PARTIAL [1s]' 0 -extra 'turn: still waiting after 20s (place kept) -- run the same command again to continue'
	$u15b = New-Round 4 'PARTIAL [1s]' 3 -extra 'turn: waited 10s'
	$r = Invoke-Case @($u15a, $u15b, (New-Round 0 'OK [1s]')) @('-UntilDone')
	Add-Result 'U15' ((Test-End $r 'OK' 0) -and (Test-WaitEnv $r @('60', '40', '30'))) ("exit $($r.Exit) env $($r.WaitEnv -join ',')")
	$env:BRAVI_CHECK_UNTIL_WAIT_MIN = $null

	$r = Get-Dry 'U11'
	Add-Result 'U11' ((Test-End $r 'OK (dry run)' 0) -and $r.Rounds.Count -eq 0 -and -not $r.Called) ("exit $($r.Exit) [$($r.Sec)s] :: $($r.Last)")
	$r = Get-Dry 'U12'
	Add-Result 'U12' ((Test-End $r 'OK (dry run)' 0) -and -not $r.Called -and -not $r.Text.Contains('untildone:')) ("exit $($r.Exit) [$($r.Sec)s] :: $($r.Last)")

	# Q02k D2 on the real check.ps1: the env raises the wait cap and drops the effective budget; without it the old formulas stand
	$x = Get-Real 'U16'
	$m = [regex]::Match($x.Text, 'turn: still waiting after (\d+)s'); $n = -1; if ($m.Success) { $n = [int]$m.Groups[1].Value }
	Add-Result 'U16' ($x.Exit -eq 4 -and $n -ge 24 -and $n -le 45 -and -not $x.Ran) ("exit $($x.Exit) waited ${n}s ran $($x.Ran) [$($x.Sec)s]")
	$x = Get-Real 'U16b'
	$m = [regex]::Match($x.Text, 'turn: still waiting after (\d+)s'); $n = -1; if ($m.Success) { $n = [int]$m.Groups[1].Value }
	Add-Result 'U16b' ($x.Exit -eq 4 -and $n -ge 0 -and $n -le 15 -and -not $x.Ran) ("exit $($x.Exit) waited ${n}s ran $($x.Ran) [$($x.Sec)s]")
	$x = Get-Real 'U17'
	$eff = @($x.Lines | Where-Object { $_ -match '^budget: effective' }).Count
	Add-Result 'U17' ($x.Exit -eq 1 -and $eff -eq 0 -and $x.Ran -and $x.Last -like 'CHECK: FAIL (import)*' -and $x.Tickets -eq 0) ("exit $($x.Exit) effective-lines $eff ran $($x.Ran) tickets $($x.Tickets) [$($x.Sec)s] :: $($x.Last)")
	$x = Get-Real 'U17b'
	$eff = @($x.Lines | Where-Object { $_ -match '^budget: effective' }).Count
	Add-Result 'U17b' ($eff -ge 1 -and $x.Ran) ("exit $($x.Exit) effective-lines $eff ran $($x.Ran) [$($x.Sec)s] :: $($x.Last)")
} catch {
	Write-Output ("untilq,error,FAIL,{0}" -f $_.Exception.Message)
	$results.Add(@{ Id = 'error'; Ok = $false })
} finally {
	foreach ($p in $standins) { try { if (-not $p.HasExited) { $p.Kill() } } catch { } }
	foreach ($e in $reals) { try { if (-not $e.Proc.HasExited) { $e.Proc.Kill() } } catch { } }
	foreach ($k in $envNames) { [Environment]::SetEnvironmentVariable($k, $oldEnv[$k]) }
	Remove-Item -LiteralPath $scratch -Recurse -Force -ErrorAction SilentlyContinue
}

$n = $results.Count
$bad = @($results | Where-Object { -not $_.Ok }).Count
if ($bad -eq 0 -and $n -gt 0) { Write-Output "untilq: PASS $n/$n"; exit 0 }
Write-Output "untilq: FAIL $bad/$n"
exit 1
