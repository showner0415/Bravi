# Q02g: checks of tests/wait_turn.ps1's ticket fields, dead tickets and shared turns. No Godot.
# Each case gets its own scratch queue folder (BRAVI_TURN_QUEUE) and a fake process list (BRAVI_TURN_FAKE_PROCS).
# Last line: "turnq: PASS n/n" or "turnq: FAIL k/n". (ASCII only: Windows PowerShell 5.1.)
$ErrorActionPreference = 'Stop'
$wt = Join-Path $PSScriptRoot 'wait_turn.ps1'
$scratch = Join-Path ([System.IO.Path]::GetTempPath()) ("turnq-" + [guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Force -Path $scratch | Out-Null
$oldEnv = @{}
foreach ($k in 'BRAVI_TURN_QUEUE', 'BRAVI_TURN_FAKE_PROCS', 'BRAVI_TURN_SLOTS') { $oldEnv[$k] = [Environment]::GetEnvironmentVariable($k) }
$standins = New-Object System.Collections.Generic.List[object]
$results = New-Object System.Collections.Generic.List[object]
$caseNo = 0

function New-Standin {
	$p = Start-Process -FilePath powershell -ArgumentList '-NoProfile -Command Start-Sleep 120' -PassThru -WindowStyle Hidden
	$script:standins.Add($p)
	$null = $p.Handle
	return $p
}

function New-Case([string]$name, [string[]]$fakeProcs) {
	$script:caseNo++
	$q = Join-Path $script:scratch ("c{0}" -f $script:caseNo)
	New-Item -ItemType Directory -Force -Path $q | Out-Null
	$f = Join-Path $q 'fake-procs.txt'
	Set-Content -LiteralPath $f -Value $fakeProcs -Encoding ascii
	[Environment]::SetEnvironmentVariable('BRAVI_TURN_QUEUE', $q)
	[Environment]::SetEnvironmentVariable('BRAVI_TURN_FAKE_PROCS', $f)
	[Environment]::SetEnvironmentVariable('BRAVI_TURN_SLOTS', $null)
	return $q
}

# stamp sorts before any real ticket (those use the current time)
function Add-Ticket([string]$q, [string]$name, [string]$ownerField, [string]$mode, [string]$wtv, [int]$kept, [int]$ageMin, [bool]$fields = $true, [int]$held = 0) {
	$line = "$name joined 2020-01-01T00:00:00 from X:\old"
	if ($fields) { $line += " owner=$ownerField mode=$mode wt=$wtv kept=$kept" }
	if ($fields -and $held -gt 0) { $line += " held=$held" }
	$path = Join-Path $q ("20200101000000{0}-{1}.ticket" -f ('{0:D3}' -f (Get-ChildItem -LiteralPath $q -Filter '*.ticket').Count), $name)
	Set-Content -LiteralPath $path -Value $line -Encoding ascii
	(Get-Item -LiteralPath $path).LastWriteTime = (Get-Date).AddMinutes(-$ageMin)
	return $path
}

function Invoke-Wait([string[]]$a) {
	$out = & powershell -NoProfile -ExecutionPolicy Bypass -File $script:wt @a 2>&1 | Out-String
	return @{ Out = $out; Exit = $LASTEXITCODE }
}

function Add-Result([string]$id, [bool]$ok, [string]$why) {
	$script:results.Add(@{ Id = $id; Ok = $ok })
	$tag = 'FAIL'; if ($ok) { $tag = 'PASS' }
	Write-Output ("turnq,{0},{1},{2}" -f $id, $tag, $why)
}

function Get-MyTicketText([string]$q, [string]$name) {
	$t = @(Get-ChildItem -LiteralPath $q -Filter "*-$name.ticket")
	if ($t.Count -ne 1) { return "tickets=$($t.Count)" }
	return (Get-Content -LiteralPath $t[0].FullName -TotalCount 1)
}

try {
	# q1: ticket whose owner process is gone is removed at once
	$q = New-Case 'q1' @()
	$null = Add-Ticket $q 'dead' '999999:1' 'solo' 'C:\x' 0 1
	$r = Invoke-Wait @('-Name', 'me', '-MaxWaitSec', '1', '-PollSec', '1')
	Add-Result 'q1' (($r.Out -match 'DEAD ticket removed') -and ($r.Out -match 'TURN me') -and $r.Exit -eq 0) ("exit $($r.Exit)")

	# q2: owner pid alive but a different start time -> dead
	$q = New-Case 'q2' @()
	$s = New-Standin
	$null = Add-Ticket $q 'reused' ("{0}:{1}" -f $s.Id, ($s.StartTime.Ticks + 12345)) 'solo' 'C:\x' 0 1
	$r = Invoke-Wait @('-Name', 'me', '-MaxWaitSec', '1', '-PollSec', '1')
	Add-Result 'q2' (($r.Out -match 'DEAD ticket removed') -and ($r.Out -match 'TURN me')) ("exit $($r.Exit)")

	# q3: leaving with STILL WAITING marks my ticket owner=0 kept=1
	$q = New-Case 'q3' @()
	$null = Add-Ticket $q 'ahead' '0:0' 'solo' '' 0 0
	$s = New-Standin
	$r = Invoke-Wait @('-Name', 'me', '-MaxWaitSec', '1', '-PollSec', '1', '-OwnerPid', $s.Id, '-Worktree', 'C:\wtMe')
	$txt = Get-MyTicketText $q 'me'
	Add-Result 'q3' (($r.Exit -eq 2) -and ($txt -match 'owner=0:0 ') -and ($txt -match 'kept=1\s*$')) ("exit $($r.Exit) :: $txt")

	# q4: kept=1 ticket untouched for 11 minutes is removed by another waiter
	$q = New-Case 'q4' @()
	$null = Add-Ticket $q 'kept' '0:0' 'shared' 'C:\x' 1 11
	$r = Invoke-Wait @('-Name', 'me', '-MaxWaitSec', '1', '-PollSec', '1')
	Add-Result 'q4' (($r.Out -match 'KEPT ticket expired') -and ($r.Out -match 'TURN me')) ("exit $($r.Exit)")

	# q5: old-style ticket (no fields), 30 minutes old, no Godot: not removed, I wait
	$q = New-Case 'q5' @()
	$old = Add-Ticket $q 'oldstyle' '' '' '' 0 30 $false
	$r = Invoke-Wait @('-Name', 'me', '-MaxWaitSec', '1', '-PollSec', '1')
	Add-Result 'q5' (($r.Exit -eq 2) -and (Test-Path -LiteralPath $old) -and ($r.Out -notmatch 'removed')) ("exit $($r.Exit)")

	# q6: same name again -> one ticket, owner is the new pid
	$q = New-Case 'q6' @()
	$s1 = New-Standin; $s2 = New-Standin
	$null = Invoke-Wait @('-Name', 'me', '-MaxWaitSec', '1', '-PollSec', '1', '-OwnerPid', $s1.Id)
	$null = Invoke-Wait @('-Name', 'me', '-MaxWaitSec', '1', '-PollSec', '1', '-OwnerPid', $s2.Id)
	$txt = Get-MyTicketText $q 'me'
	Add-Result 'q6' (($txt -match ("owner={0}:" -f $s2.Id)) -and ($txt -match 'kept=0\s*$')) $txt

	# q7: a shared ticket of another worktree is ahead, one Godot of that worktree runs -> shared turn
	$q = New-Case 'q7' @('5555 C:\wtA')
	$null = Add-Ticket $q 'A' '0:0' 'shared' 'C:\wtA' 0 0
	$r = Invoke-Wait @('-Name', 'me', '-MaxWaitSec', '1', '-PollSec', '1', '-Worktree', 'C:\wtB', '-Shared')
	Add-Result 'q7' (($r.Exit -eq 0) -and ($r.Out -match 'TURN me \(shared with: A\)')) ("exit $($r.Exit) :: " + $r.Out.Trim())

	# q8: an old-style (solo) ticket ahead blocks a shared caller
	$q = New-Case 'q8' @()
	$null = Add-Ticket $q 'old' '' '' '' 0 0 $false
	$r = Invoke-Wait @('-Name', 'me', '-MaxWaitSec', '1', '-PollSec', '1', '-Worktree', 'C:\wtB', '-Shared')
	Add-Result 'q8' ($r.Exit -eq 2) ("exit $($r.Exit)")

	# q8b: a solo caller waits behind a shared ticket
	$q = New-Case 'q8b' @()
	$null = Add-Ticket $q 'A' '0:0' 'shared' 'C:\wtA' 0 0
	$r = Invoke-Wait @('-Name', 'me', '-MaxWaitSec', '1', '-PollSec', '1', '-Worktree', 'C:\wtB')
	Add-Result 'q8b' ($r.Exit -eq 2) ("exit $($r.Exit)")

	# q9: two shared tickets ahead -> wait; one turned kept=1 -> turn
	$q = New-Case 'q9' @()
	$pa = Add-Ticket $q 'A' '0:0' 'shared' 'C:\wtA' 0 0
	$null = Add-Ticket $q 'B' '0:0' 'shared' 'C:\wtC' 0 0
	$r1 = Invoke-Wait @('-Name', 'me', '-MaxWaitSec', '1', '-PollSec', '1', '-Worktree', 'C:\wtB', '-Shared')
	Set-Content -LiteralPath $pa -Value 'A joined 2020-01-01T00:00:00 from X:\old owner=0:0 mode=shared wt=C:\wtA kept=1' -Encoding ascii
	$r2 = Invoke-Wait @('-Name', 'me', '-MaxWaitSec', '1', '-PollSec', '1', '-Worktree', 'C:\wtB', '-Shared')
	Add-Result 'q9' (($r1.Exit -eq 2) -and ($r2.Exit -eq 0) -and ($r2.Out -match 'shared with')) ("exits $($r1.Exit),$($r2.Exit)")

	# q10: Slots=1 -> the q7 situation waits
	$q = New-Case 'q10' @('5555 C:\wtA')
	[Environment]::SetEnvironmentVariable('BRAVI_TURN_SLOTS', '1')
	$null = Add-Ticket $q 'A' '0:0' 'shared' 'C:\wtA' 0 0
	$r = Invoke-Wait @('-Name', 'me', '-MaxWaitSec', '1', '-PollSec', '1', '-Worktree', 'C:\wtB', '-Shared')
	Add-Result 'q10' ($r.Exit -eq 2) ("exit $($r.Exit)")

	# q11: no -OwnerPid, empty line -> TURN and my ticket becomes owner=0:0 kept=2 held=60
	$q = New-Case 'q11' @()
	$r = Invoke-Wait @('-Name', 'me', '-MaxWaitSec', '1', '-PollSec', '1')
	$txt = Get-MyTicketText $q 'me'
	Add-Result 'q11' (($r.Exit -eq 0) -and ($r.Out -match 'HELD me 60min') -and ($r.Out -match 'TURN me') -and ($txt -match 'owner=0:0 ') -and ($txt -match 'kept=2 held=60\s*$')) ("exit $($r.Exit) :: $txt")

	# q12: another session's kept=2 held=60 ticket, 5 minutes old, is ahead -> I wait
	$q = New-Case 'q12' @()
	$null = Add-Ticket $q 'held' '0:0' 'solo' '' 2 5 $true 60
	$r = Invoke-Wait @('-Name', 'me', '-MaxWaitSec', '1', '-PollSec', '1')
	Add-Result 'q12' (($r.Exit -eq 2) -and ($r.Out -match 'STILL WAITING')) ("exit $($r.Exit)")

	# q13: the same ticket 61 minutes old (no Godot test runs) expires
	$q = New-Case 'q13' @()
	$null = Add-Ticket $q 'held' '0:0' 'solo' '' 2 61 $true 60
	$r = Invoke-Wait @('-Name', 'me', '-MaxWaitSec', '1', '-PollSec', '1')
	Add-Result 'q13' (($r.Out -match 'HELD ticket expired') -and ($r.Out -match 'TURN me')) ("exit $($r.Exit)")

	# q14: held=120 at 61 minutes: the written value wins -> I wait
	$q = New-Case 'q14' @()
	$null = Add-Ticket $q 'held' '0:0' 'solo' '' 2 61 $true 120
	$r = Invoke-Wait @('-Name', 'me', '-MaxWaitSec', '1', '-PollSec', '1')
	Add-Result 'q14' (($r.Exit -eq 2) -and ($r.Out -notmatch 'HELD ticket expired')) ("exit $($r.Exit)")

	# q15: a waiter without -OwnerPid owns its ticket by its own pid; when it dies another call removes the ticket
	$q = New-Case 'q15' @()
	$s = New-Standin
	$null = Add-Ticket $q 'ahead' ("{0}:{1}" -f $s.Id, $s.StartTime.Ticks) 'solo' '' 0 0
	$w = Start-Process -FilePath powershell -ArgumentList ('-NoProfile -ExecutionPolicy Bypass -File "{0}" -Name waiter -MaxWaitSec 0 -PollSec 1' -f $wt) -PassThru -WindowStyle Hidden
	$script:standins.Add($w)
	$txt = ''
	for ($i = 0; $i -lt 20; $i++) {
		Start-Sleep -Milliseconds 500
		$txt = Get-MyTicketText $q 'waiter'
		if ($txt -match 'owner=') { break }
	}
	$ownerOk = ($txt -match ("owner={0}:" -f $w.Id))
	try { $w.Kill() } catch { }
	$w.WaitForExit()
	$r = Invoke-Wait @('-Name', 'me', '-MaxWaitSec', '1', '-PollSec', '1')
	Add-Result 'q15' ($ownerOk -and ($r.Out -match 'DEAD ticket removed') -and ($r.Out -notmatch 'TURN waiter')) ("owner=$ownerOk :: $txt")
} catch {
	Write-Output ("turnq,error,FAIL,{0}" -f $_.Exception.Message)
	$results.Add(@{ Id = 'error'; Ok = $false })
} finally {
	foreach ($k in $oldEnv.Keys) { [Environment]::SetEnvironmentVariable($k, $oldEnv[$k]) }
	foreach ($p in $standins) { try { $p.Kill() } catch { } }
	Remove-Item -LiteralPath $scratch -Recurse -Force -ErrorAction SilentlyContinue
}

$n = $results.Count
$bad = @($results | Where-Object { -not $_.Ok }).Count
if ($bad -eq 0 -and $n -gt 0) { Write-Output "turnq: PASS $n/$n"; exit 0 }
Write-Output "turnq: FAIL $bad/$n"
exit 1
