# Test turn queue shared by every Claude session on this machine (user rule 2026-11-28):
# if another session is running tests, wait until it ends; when two or more sessions wait,
# the one that started waiting first goes first. (ASCII only: Windows PowerShell 5.1.)
#
#   powershell -ExecutionPolicy Bypass -File C:\godot\bravi\tests\wait_turn.ps1 -Name <session-label>
#       Takes a ticket (once) and waits until this ticket is the oldest AND no Godot test process of
#       another worktree is running. Prints "TURN <name>" and exits 0. Keep the ticket while you run
#       your whole batch of tests; other sessions wait for you.
#       -MaxWaitSec 0 waits without a deadline: run it in the background and act on the exit notice
#       (user rule 2026-11-30: polling re-sent the whole context about 400 times, ~10M tokens).
#       If -MaxWaitSec passes first, prints "STILL WAITING <name> (ahead: ...)" and exits 2; call it
#       again with the same -Name (the ticket and its place in line are kept).
#   powershell -ExecutionPolicy Bypass -File C:\godot\bravi\tests\wait_turn.ps1 -Name <session-label> -Release
#       Removes the ticket. Always release when the batch ends (also after a failure).
#   ... -Status       prints the queue and the running Godot test processes, changes nothing.
#
# The queue lives outside every worktree: C:\godot\.bravi-test-queue (one file per waiting session,
# named by the time it joined). A Godot test process is one whose command line has "res://tests/".
# Call it before the first command of a batch, not between your own commands (your own Godot would block you).
# A game window started for play has no "res://tests/" and never blocks anyone.
# A ticket older than -StaleMin minutes whose owner runs no Godot test is treated as abandoned.
param(
	[string]$Name = '',
	[switch]$Release,
	[switch]$Status,
	[int]$MaxWaitSec = 540,
	[int]$PollSec = 10,
	[int]$StaleMin = 180,
	[int]$OwnerPid = 0,
	[string]$Worktree = '',
	[switch]$Shared,
	[int]$KeptMin = 10,
	[int]$HeldMin = 60
)

# Q02h D2: without -OwnerPid the owner is this process ($PID). On TURN a self-owned ticket is rewritten as
# "owner=0:0 ... kept=2 held=<min>" and "HELD <name> <min>min" is printed before the TURN line: the batch keeps
# the turn while the (dead) waiting shell is gone. -HeldMin sets the minutes; without it the ticket's old held
# is kept (default 60). Other waiters drop a kept=2 ticket after held minutes (only while no Godot test runs).
# Ticket first line ends with "owner=<pid>:<start ticks> mode=<solo|shared> wt=<worktree> kept=<0|1>" (Q02g 7118);
# a ticket without these fields is an old-style one and counts as solo.
$queue = 'C:\godot\.bravi-test-queue'
if ($env:BRAVI_TURN_QUEUE) { $queue = $env:BRAVI_TURN_QUEUE }
New-Item -ItemType Directory -Force -Path $queue | Out-Null
$slots = 2
if ($env:BRAVI_TURN_SLOTS -match '^\d+$') { $slots = [int]$env:BRAVI_TURN_SLOTS }

function Get-TestProcs {
	# Test only: BRAVI_TURN_FAKE_PROCS is a file with one "<pid> <worktree>" per line.
	if ($env:BRAVI_TURN_FAKE_PROCS) {
		$fake = @()
		if (Test-Path -LiteralPath $env:BRAVI_TURN_FAKE_PROCS) {
			foreach ($l in (Get-Content -LiteralPath $env:BRAVI_TURN_FAKE_PROCS)) {
				if ($l -match '^\s*(\d+)\s+(.+?)\s*$') {
					$fake += [pscustomobject]@{ ProcessId = [int]$Matches[1]; CommandLine = ('godot --path "{0}" res://tests/fake' -f $Matches[2]) }
				}
			}
		}
		return @($fake)
	}
	@(Get-CimInstance Win32_Process -Filter "Name LIKE '%odot%'" -Property ProcessId,CommandLine | Where-Object {
		$_.CommandLine -match 'res://tests/'
	})
}

function Normalize-Wt([string]$p) {
	return $p.Trim().TrimEnd('\', '/').ToLowerInvariant()
}

function Get-OwnerTicks([int]$procId) {
	if ($procId -le 0) { return 0 }
	try { return [int64](([System.Diagnostics.Process]::GetProcessById($procId)).StartTime.Ticks) } catch { return 0 }
}

function Read-Fields([string]$file) {
	$f = @{ has = $false; ownerPid = 0; ownerTicks = [int64]0; mode = 'solo'; wt = ''; kept = 0; held = 0 }
	try {
		$line = (Get-Content -LiteralPath $file -TotalCount 1 -ErrorAction Stop)
		if ($line -match 'owner=(\d+)(?::(\d+))? mode=(solo|shared) wt=(.*?) kept=([012])(?: held=(\d+))?\s*$') {
			$f.has = $true
			$f.ownerPid = [int]$Matches[1]
			if ($Matches[2]) { $f.ownerTicks = [int64]$Matches[2] }
			$f.mode = $Matches[3]
			$f.wt = $Matches[4]
			$f.kept = [int]$Matches[5]
			if ($Matches[6]) { $f.held = [int]$Matches[6] }
		}
	} catch { }
	return $f
}

function Test-OwnerDead($f) {
	if (-not $f.has -or $f.ownerPid -le 0) { return $false }
	try {
		$p = [System.Diagnostics.Process]::GetProcessById($f.ownerPid)
	} catch { return $true }
	try { return ([int64]$p.StartTime.Ticks -ne $f.ownerTicks) } catch { return $false }
}

# Atomic write: a temp name that does not end in .ticket, then rename over the ticket.
function Write-Ticket([string]$path, [string]$stamp, [string]$label, [int]$ownPid, [int64]$ownTicks, [string]$mode, [string]$wt, [int]$kept, [int]$held = 0) {
	$text = ("{0} joined {1} from {2} owner={3}:{4} mode={5} wt={6} kept={7}" -f $label, (Get-Date -Format 's'), (Get-Location).Path, $ownPid, $ownTicks, $mode, $wt, $kept)
	if ($held -gt 0) { $text += " held=$held" }
	$tmp = "$path.tmp-$PID"
	Set-Content -LiteralPath $tmp -Value $text -Encoding ascii
	Move-Item -LiteralPath $tmp -Destination $path -Force
}

function Get-Tickets {
	@(Get-ChildItem -LiteralPath $queue -Filter '*.ticket' -ErrorAction SilentlyContinue | Sort-Object Name)
}

function Get-Worktree([string]$cmd) {
	if ($cmd -match '--path\s+"([^"]+)"') { return $Matches[1] }
	if ($cmd -match '--path\s+(\S+)') { return $Matches[1] }
	return '?'
}

function Show-State {
	Write-Output 'queue (oldest first):'
	foreach ($t in Get-Tickets) { Write-Output ("  {0}  {1}" -f $t.Name, (Get-Content -LiteralPath $t.FullName -Raw).Trim()) }
	Write-Output 'running Godot test processes:'
	foreach ($p in Get-TestProcs) { Write-Output ("  pid {0}  {1}" -f $p.ProcessId, (Get-Worktree $p.CommandLine)) }
}

if ($Status) { Show-State; exit 0 }
if ($Name -eq '') { Write-Output 'RESULT: FAIL (-Name is required)'; exit 1 }
$safe = ($Name -replace '[^A-Za-z0-9_.-]', '_')

$mine = @(Get-Tickets | Where-Object { $_.Name -like "*-$safe.ticket" })
if ($Release) {
	$mine | ForEach-Object { Remove-Item -LiteralPath $_.FullName -Force }
	Write-Output "RELEASED $safe ($($mine.Count) ticket)"
	exit 0
}

$myMode = 'solo'
if ($Shared) { $myMode = 'shared' }
$selfOwned = ($OwnerPid -eq 0)
$ownerArg = $OwnerPid
if ($selfOwned) { $ownerArg = $PID }
$myTicks = Get-OwnerTicks $ownerArg
$myPid = $ownerArg
if ($myTicks -eq 0) { $myPid = 0 }
$myWt = $Worktree.Trim().TrimEnd('\', '/')
$heldVal = 60
if ($PSBoundParameters.ContainsKey('HeldMin')) {
	$heldVal = $HeldMin
} elseif ($mine.Count -gt 0) {
	$prev = Read-Fields $mine[0].FullName
	if ($prev.held -gt 0) { $heldVal = $prev.held }
}
if ($mine.Count -eq 0) {
	$stamp = (Get-Date).ToUniversalTime().ToString('yyyyMMddHHmmssfff')
	$path = Join-Path $queue "$stamp-$safe.ticket"
	Write-Ticket $path $stamp $safe $myPid $myTicks $myMode $myWt 0
	Write-Output "TICKET $stamp-$safe"
} else {
	$path = $mine[0].FullName
	Write-Ticket $path '' $safe $myPid $myTicks $myMode $myWt 0
}
$myWtN = Normalize-Wt $myWt
$deadline = (Get-Date).AddSeconds($MaxWaitSec)
while ($true) {
	# Keep a long wait from looking abandoned to other sessions.
	if (Test-Path -LiteralPath $path) { (Get-Item -LiteralPath $path).LastWriteTime = Get-Date }
	$procs = Get-TestProcs
	# Any running Godot test blocks: the caller has not started its own batch yet, and another session
	# may share this worktree.
	$foreign = $procs
	# Abandoned tickets: old and no Godot test runs at all.
	foreach ($t in Get-Tickets) {
		if ($t.FullName -eq $path) { continue }
		$tf = Read-Fields $t.FullName
		if (Test-OwnerDead $tf) {
			Remove-Item -LiteralPath $t.FullName -Force -ErrorAction SilentlyContinue
			Write-Output "DEAD ticket removed: $($t.Name)"
		} elseif ($tf.has -and $tf.kept -eq 1 -and $t.LastWriteTime -lt (Get-Date).AddMinutes(-$KeptMin)) {
			Remove-Item -LiteralPath $t.FullName -Force -ErrorAction SilentlyContinue
			Write-Output "KEPT ticket expired: $($t.Name)"
		} elseif ($tf.has -and $tf.kept -eq 2 -and $t.LastWriteTime -lt (Get-Date).AddMinutes(-$(if ($tf.held -gt 0) { $tf.held } else { 60 })) -and $procs.Count -eq 0) {
			# Only while no Godot test runs: a long verifier batch must not lose its ticket mid-step.
			Remove-Item -LiteralPath $t.FullName -Force -ErrorAction SilentlyContinue
			Write-Output "HELD ticket expired: $($t.Name)"
		} elseif ((-not $tf.has -or ($tf.ownerPid -eq 0 -and $tf.kept -eq 0)) -and $t.LastWriteTime -lt (Get-Date).AddMinutes(-$StaleMin) -and $procs.Count -eq 0) {
			Remove-Item -LiteralPath $t.FullName -Force -ErrorAction SilentlyContinue
			Write-Output "STALE ticket removed: $($t.Name)"
		}
	}
	$tickets = Get-Tickets
	$ahead = @($tickets | Where-Object { $_.Name -lt (Split-Path $path -Leaf) })
	$canGo = $false
	$withNames = @()
	if ($ahead.Count -eq 0 -and $foreign.Count -eq 0) {
		$canGo = $true
	} elseif ($Shared -and $slots -gt 1) {
		$allShared = $true
		$count = 0
		$sameWt = $false
		foreach ($t in $ahead) {
			$tf = Read-Fields $t.FullName
			if (-not $tf.has -or $tf.mode -ne 'shared') { $allShared = $false }
			if (-not ($tf.has -and $tf.kept -eq 1)) { $count++ }
			if ($myWtN -ne '' -and $tf.has -and (Normalize-Wt $tf.wt) -eq $myWtN) { $sameWt = $true }
			$withNames += (($t.Name -replace '^\d+-', '') -replace '\.ticket$', '')
		}
		$trees = @{}
		foreach ($p in $procs) { $trees[(Normalize-Wt (Get-Worktree $p.CommandLine))] = 1 }
		if ($allShared -and -not $sameWt -and $count -lt $slots -and $trees.Count -lt $slots -and -not ($myWtN -ne '' -and $trees.ContainsKey($myWtN))) { $canGo = $true }
	}
	if ($canGo) {
		# Touch so a long batch is not mistaken for an abandoned ticket.
		(Get-Item -LiteralPath $path).LastWriteTime = Get-Date
		if ($selfOwned) {
			Write-Ticket $path '' $safe 0 0 $myMode $myWt 2 $heldVal
			Write-Output "HELD $safe ${heldVal}min"
		}
		if ($withNames.Count -gt 0) { Write-Output ("TURN $safe (shared with: {0})" -f ($withNames -join ', ')) } else { Write-Output "TURN $safe" }
		exit 0
	}
	if ($MaxWaitSec -gt 0 -and (Get-Date) -gt $deadline) {
		# Leaving the wait: keep the place in line but let it expire if the caller never returns.
		Write-Ticket $path '' $safe 0 0 $myMode $myWt 1
		$names = ($ahead | ForEach-Object { $_.Name }) -join ', '
		Write-Output "STILL WAITING $safe (ahead: $names; foreign Godot tests: $($foreign.Count))"
		exit 2
	}
	Start-Sleep -Seconds $PollSec
}
