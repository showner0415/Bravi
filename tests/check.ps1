# Pick-and-run verification (plan Q01, decisions 2490~2499). (ASCII only: Windows PowerShell 5.1 reads BOM-less files as ANSI.)
#
#   powershell -ExecutionPolicy Bypass -File tests/check.ps1 -Turn <session>          # what changed since the nearest trusted tree
#   powershell -ExecutionPolicy Bypass -File tests/check.ps1 -Turn <session> -Full    # everything (tests both layers + the default verify steps)
#   powershell -ExecutionPolicy Bypass -File tests/check.ps1 -DryRun [-Base <rev> [-Head <rev>]] [-PathsFile <file>]   # selection + table checks only, no Godot
#
# 1. Reads the changed paths (git diff against the base commit + untracked files). The base is -Base, else the nearest of HEAD..HEAD~49 whose tree or cache key a former run marked trusted (D3, Q02h D1b), else everything.
# 2. Maps each path with tests/impact.psd1 (Full / FullFast / Rules / Opponents / Ignore) and a reverse index of what the test files load by "res://" strings (D2b). A path no rule knows means everything.
# 3. Checks the table (exit 2 on a violation): shards, test stems, UI fragments, opponents, STATS_IDS, built res:// paths.
# 4. Runs only the units that have no OK record for this tree in C:\godot\.bravi-verify-cache (key: cache key k1-... = tree minus doc-only paths (Q02h D1) + Godot version + unit). One import per run (a second only when the first had errors).
# 4b. After the import a load step (tests/load_check.gd) loads every .gd under scripts / scenes / tests; any load or analyzer error fails the run ("load:" line).
# 5. Prints a summary of about 25 lines (full text: <LogDir>\summary.txt, step logs next to it).
#
# Args: -Base <rev> -Head <rev> (select from Base..Head, run on the working tree) -PathsFile <file> (one path per line instead of a diff) -Full -Sim (add the stats layer)
#   -Bots <name,..|all> (verify bot steps) -Tests <fragments> -Ui <fragments> -Steps <steps> -Shots <dir> (steps open a window and save PNGs; those steps skip cache reads)
#   -Long (storygold500 + storylong) -NoCache (ignore cached results, still write; compares with the earlier record of this tree) -DryRun -Turn <name> (waits for the test turn queue only when Godot is needed)
#   -LogDir <dir> -Godot <path> -TablePath <file> (alternate impact table, for table-check tests)
#   -Budget <sec> (default 0 = no limit; above 0 no new unit starts once that many seconds have passed since the run began (the wait for the turn is not counted), a running unit finishes; the first unit of a call always starts so every call makes progress)
#   (Q02f D1) a diff of run_tests.gd / impact.psd1 / verify.ps1 that has the usual shape selects only what it names (why: tool-diff <n>, line "tool-diff: ..."); any other shape stays Full.
#   (Q02f D3) with -Budget the effective budget is min(Budget, 510 - seconds from start to the turn) (env BRAVI_CHECK_FG_SEC replaces 510), so a foreground call ends before 600s (not in an -UntilDone child: full budget after the turn, wait up to min(900, wait cap left) s - Q02k).
#   (Q02f D3b) with -Budget the wait for the turn is capped so the call returns inside the foreground limit; the ticket is kept and the next call resumes the wait (not in an -UntilDone child: see above - Q02k).
#   -UiBatch <n> (default 40; with -Budget the missing UI shots run n at a time, one unit group each)
#   -TestJobs <n> (default 0 = auto = $DefaultTestJobs; test shards A..D and stats run side by side up to n processes; a new one starts only while free memory minus what the running ones will still use stays above one more job plus 1536 MB; -TestJobs 1 = one after another)
#   -UiJobs <n> (Q02f D2; default 0 = auto = $DefaultUiJobs; with -Budget and no -Shots the UI shot groups run side by side up to n processes, overlapping the other steps, under the same free-memory gate; -UiJobs 1 = one after another)
#   (Q02i D1-D3) with -Budget > 0, no -Shots and -TestJobs != 1 the test pieces join the UI / bot groups in one background pool while the foreground steps run beside it (session cap BRAVI_CHECK_SESSION_CAP, default = the machine cap 6, half of it while another tree is on the machine; no test piece starts in the last BRAVI_CHECK_TEST_LATE_SEC = 90 s of the budget). BRAVI_CHECK_OVERLAP=0 = the old order (all tests, then the rest).
#   check.ps1 -Turn <name> -Full -Budget 120   # run again until CHECK is not PARTIAL (records are kept per unit in the cache)
#   -UntilDone (Q02j) repeats this call as a child until no unit is left (each round takes and frees the turn; -Budget 0 = 450): check.ps1 -Turn <name> -Full -UntilDone (turn waits count granted rounds too - Q02k)
# Exit: 0 pass, 1 fail ("FAIL (left N)" = units not run yet), 2 table / argument error, 3 no turn, 4 partial (budget stopped, nothing failed; no trusted mark).
param(
	[string]$Base = '',
	[string]$Head = '',
	[string]$PathsFile = '',
	[switch]$Full,
	[switch]$Sim,
	[string[]]$Bots = @(),
	[string[]]$Tests = @(),
	[string[]]$Ui = @(),
	[string[]]$Steps = @(),
	[string]$Shots = '',
	[switch]$Long,
	[switch]$NoCache,
	[switch]$DryRun,
	[string]$Turn = '',
	[string]$LogDir = '',
	[string]$Godot = '',
	[string]$TablePath = '',
	[int]$Budget = 0,
	[int]$UiBatch = 40,
	[int]$TestJobs = 0,
	[int]$UiJobs = 0,
	[switch]$UntilDone
)

[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
$started = Get-Date
$root = Split-Path -Parent $PSScriptRoot
$cacheRoot = 'C:\godot\.bravi-verify-cache'
if ($env:BRAVI_CHECK_CACHE) { $cacheRoot = $env:BRAVI_CHECK_CACHE }
$errorPattern = '^\s*(USER |)(SCRIPT |SHADER |)ERROR'
$summary = New-Object System.Collections.Generic.List[string]
function Out-Line([string]$text) { $summary.Add($text); Write-Output $text }
function Format-Elapsed([double]$sec) { $s = [int]$sec; if ($s -ge 60) { return ('{0}m{1:00}s' -f [int][math]::Floor($s / 60), ($s % 60)) } else { return "${s}s" } }
function Split-List([string[]]$items) { return @($items | ForEach-Object { $_ -split ',' } | ForEach-Object { $_.Trim() } | Where-Object { $_ -ne '' }) }

function Invoke-Git {
	param([string[]]$GitArgs)
	$o = & git -C $root -c core.quotepath=false @GitArgs 2>$null
	return @($o | Where-Object { $_ -ne $null -and "$_" -ne '' })
}

# ---------------------------------------------------------------- -UntilDone (Q02j 7136): call this script as a child until no unit is left
# A child is the plain one-call check, so turn and budget work per round as one call; the foreground limit does not apply (Q02k) and others can queue between rounds.
if ($UntilDone -and -not $DryRun) {
	if ($NoCache -or $Shots) { Write-Output 'CHECK: FAIL (-UntilDone with -NoCache|-Shots) exit 2'; exit 2 }
	$uBudget = $Budget; if ($uBudget -eq 0) { $uBudget = 450 }
	$uLog = $LogDir
	if ($uLog -eq '') { $uLog = Join-Path $env:TEMP ('bravi-check\' + (Get-Date -Format 'yyyyMMdd-HHmmss') + "-$PID") }
	New-Item -ItemType Directory -Force -Path $uLog | Out-Null
	$passArgs = @()
	foreach ($name in @($PSBoundParameters.Keys)) {
		if (@('UntilDone', 'Budget', 'LogDir') -contains $name) { continue }
		$val = $PSBoundParameters[$name]
		if ($val -is [System.Management.Automation.SwitchParameter]) { if ($val.IsPresent) { $passArgs += "-$name" }; continue }
		$text = @($val) -join ','
		if ($text -ne '') { $passArgs += @("-$name", $text) }
	}
	$child = $PSCommandPath
	if ($env:BRAVI_CHECK_UNTIL_CHILD) { $child = $env:BRAVI_CHECK_UNTIL_CHILD }
	$waitCap = 60; if ($env:BRAVI_CHECK_UNTIL_WAIT_MIN -match '^\d+$') { $waitCap = [int]$env:BRAVI_CHECK_UNTIL_WAIT_MIN }
	$stallCap = 2; if ($env:BRAVI_CHECK_UNTIL_STALL -match '^\d+$') { $stallCap = [int]$env:BRAVI_CHECK_UNTIL_STALL }
	$roundCap = 40; if ($env:BRAVI_CHECK_UNTIL_ROUNDS -match '^\d+$') { $roundCap = [int]$env:BRAVI_CHECK_UNTIL_ROUNDS }
	$oldSince = $env:BRAVI_CHECK_REUSE_SINCE
	$oldUntilWait = $env:BRAVI_CHECK_UNTIL_WAIT_SEC
	$uKey = ''; $lastLeft = -1; $stall = 0; $turnWaits = 0; $turnSecs = 0
	$failRounds = New-Object System.Collections.Generic.List[string]
	$endText = ''; $endCode = 1; $body = @()
	try {
		$env:BRAVI_CHECK_REUSE_SINCE = [string]$started.ToUniversalTime().Ticks
		Write-Output "untildone: budget ${uBudget}s, logs $uLog"
		for ($k = 1; $endText -eq ''; $k++) {
			$rDir = Join-Path $uLog "r$k"
			$childArgs = @($passArgs) + @('-Budget', "$uBudget", '-LogDir', $rDir)
			$env:BRAVI_CHECK_UNTIL_WAIT_SEC = [string][math]::Max(1, [math]::Min(900, $waitCap * 60 - $turnSecs))
			$rStart = Get-Date
			$out = @(& powershell -NoProfile -ExecutionPolicy Bypass -File $child @childArgs 2>&1 | ForEach-Object { "$_" })
			$code = $LASTEXITCODE
			$rTime = Format-Elapsed ((Get-Date) - $rStart).TotalSeconds
			$text = ''; $key1 = ''; $left = 0; $waiting = $false; $waited = 0; $ran = 0; $reused = 0
			foreach ($line in $out) {
				# -cmatch: the head line starts with "check: ", the result line with "CHECK: "
				if ($line -cmatch '^CHECK: (.+?)( \[[^\]]+\])?$') { $text = $Matches[1] }
				elseif ($line -match '^check: tree \S+ \((dirty|clean)\) key (\S+)') { $key1 = $Matches[2] }
				elseif ($line -match '^budget: stopped .* left (\d+) units') { $left = [int]$Matches[1] }
				elseif ($line -match '^turn: still waiting(?: after (\d+)s)?') { $waiting = $true; if ($Matches[1]) { $waited = [int]$Matches[1] } }
				elseif ($line -match '^turn: waited (\d+)s') { $waited = [int]$Matches[1] }
				elseif ($line -match '^cache: .*\(ran (\d+), reused (\d+)\)') { $ran = [int]$Matches[1]; $reused = [int]$Matches[2] }
				elseif ($line -match '^cache: hit (\d+)/') { $reused = [int]$Matches[1] }
			}
			$body = @($out | Where-Object { $_ -cnotmatch '^CHECK: ' })
			if ($text -eq '') { $text = "FAIL (child exit $code, no CHECK line)"; if ($code -eq 0) { $code = 1 } }
			$isWait = ($code -eq 4) -and $waiting
			if ($isWait) { Write-Output "round ${k}: turn still waiting [$rTime]" }
			else {
				$waitNote = ''; if ($waited -gt 0) { $waitNote = " | wait ${waited}s" }
				Write-Output "round ${k}: $text | left $left | ran $ran reused $reused$waitNote [$rTime]"
			}
			if ($text -like 'FAIL*') { $failRounds.Add($rDir) }
			$oldKey = $uKey; if ($key1) { $uKey = $key1 }
			$goOn = $false
			if ($isWait -or $waited -gt 0) { $turnWaits++; $turnSecs += $waited }
			if ($oldKey -and $key1 -and $key1 -ne $oldKey) { $endText = "PARTIAL (tree changed: $oldKey -> $key1)"; $endCode = 4 }
			elseif ($code -eq 0) { $endText = $text; $endCode = 0 }
			elseif ($isWait) {
				if ($turnSecs -ge ($waitCap * 60)) { $endText = 'PARTIAL (turn wait cap)'; $endCode = 4 } else { $goOn = $true }
			}
			elseif (($code -eq 4 -and $left -gt 0) -or ($code -eq 1 -and $text -match '^FAIL \(left \d+\)')) {
				if ($lastLeft -ge 0 -and $left -ge $lastLeft) { $stall++ } else { $stall = 0 }
				$lastLeft = $left
				if ($stall -ge $stallCap) { $endText = "FAIL (stalled, left $left)"; $endCode = 1 } else { $goOn = $true }
			}
			else { $endText = $text; $endCode = $code }
			if ($goOn -and $k -ge $roundCap) { $endText = "FAIL (round cap, left $([math]::Max(0, $lastLeft)))"; $endCode = 1 }
		}
		$rounds = $k - 1
		$fr = '-'; if ($failRounds.Count -gt 0) { $fr = $failRounds -join ' ' }
		$tail = @($body) + @("untildone: rounds $rounds, turn waits $turnWaits (${turnSecs}s), fail rounds $fr", "CHECK: $endText [$(Format-Elapsed ((Get-Date) - $started).TotalSeconds)]")
		Set-Content -LiteralPath (Join-Path $uLog 'summary.txt') -Encoding UTF8 -Value $tail
		Write-Output $tail
	} finally {
		if ($null -eq $oldSince) { Remove-Item Env:BRAVI_CHECK_REUSE_SINCE -ErrorAction SilentlyContinue } else { $env:BRAVI_CHECK_REUSE_SINCE = $oldSince }
		if ($null -eq $oldUntilWait) { Remove-Item Env:BRAVI_CHECK_UNTIL_WAIT_SEC -ErrorAction SilentlyContinue } else { $env:BRAVI_CHECK_UNTIL_WAIT_SEC = $oldUntilWait }
	}
	exit $endCode
}

# ---------------------------------------------------------------- table and the repo facts it is checked against
$tablePath = $TablePath
if (-not $tablePath) { $tablePath = Join-Path $PSScriptRoot 'impact.psd1' }
if (-not (Test-Path -LiteralPath $tablePath)) { Write-Output "CHECK: FAIL (table not found: $tablePath)"; exit 2 }
$T = Import-PowerShellDataFile -LiteralPath $tablePath

$runnerText = [IO.File]::ReadAllText((Join-Path $PSScriptRoot 'run_tests.gd'))
$mTests = [regex]::Match($runnerText, 'const TEST_FILES[^=]*=\s*\[(.*?)\]', 'Singleline')
$testStems = @([regex]::Matches($mTests.Groups[1].Value, 'res://tests/([a-z0-9_]+)\.gd') | ForEach-Object { $_.Groups[1].Value })
$mStats = [regex]::Match($runnerText, 'const STATS_IDS[^=]*=\s*\[(.*?)\]', 'Singleline')
$statsIds = @([regex]::Matches($mStats.Groups[1].Value, '"(T\d+)"') | ForEach-Object { $_.Groups[1].Value })
$uiText = [IO.File]::ReadAllText((Join-Path $PSScriptRoot 'ui_shots.gd'))
$uiNames = @([regex]::Matches($uiText, '\["([a-z0-9-]+)", _') | ForEach-Object { $_.Groups[1].Value })
$chunkOf = @{}
foreach ($k in $T.TestChunks.Keys) { foreach ($s in $T.TestChunks[$k]) { $chunkOf[$s] = $k } }
$chunkNames = @($T.TestChunks.Keys | Sort-Object)
$statsChunkNames = @(); if ($T.ContainsKey('StatsChunks')) { $statsChunkNames = @($T.StatsChunks.Keys | Sort-Object) }
$statsChunkOf = @{}; foreach ($k in $statsChunkNames) { foreach ($s in $T.StatsChunks[$k]) { $statsChunkOf[$s] = $k } }
$oppNames = @($T.Opponents.Keys | Sort-Object)

# ---------------------------------------------------------------- reverse index (D2b)
$swIndex = [System.Diagnostics.Stopwatch]::StartNew()
$codeCache = @{}
function Get-Code([string]$rel) {
	if ($codeCache.ContainsKey($rel)) { return $codeCache[$rel] }
	$full = Join-Path $root ($rel -replace '/', '\')
	$text = $null
	if (Test-Path -LiteralPath $full -PathType Leaf) {
		$keep = @([IO.File]::ReadAllLines($full) | Where-Object { $_ -notmatch '^\s*#' })
		$text = $keep -join "`n"
	}
	$codeCache[$rel] = $text
	return $text
}
function New-PathSet { return ,(New-Object 'System.Collections.Generic.HashSet[string]' -ArgumentList ([StringComparer]::OrdinalIgnoreCase)) }

# const NAME = "res://..." in scripts/**: a test that uses the NAME loads those paths (decision 6 of the main).
$constMap = @{}
foreach ($f in (Get-ChildItem -LiteralPath (Join-Path $root 'scripts') -Recurse -Filter '*.gd')) {
	foreach ($line in [IO.File]::ReadAllLines($f.FullName)) {
		if ($line -match '^\s*const\s+([A-Z][A-Z0-9_]+)\b[^=]*=\s*(.*)$') {
			$cn = $Matches[1]; $rest = $Matches[2]
			foreach ($sm in [regex]::Matches($rest, '["'']res://([^"'']*)["'']')) {
				if (-not $constMap.ContainsKey($cn)) { $constMap[$cn] = New-Object System.Collections.Generic.List[string] }
				$constMap[$cn].Add($sm.Groups[1].Value)
			}
		}
	}
}

# art references of data .tres (one step to *_art.tres and assets, then art -> assets)
$dataRefs = @{}
foreach ($f in (Get-ChildItem -LiteralPath (Join-Path $root 'data') -Recurse -Filter '*.tres')) {
	$rel = $f.FullName.Substring($root.Length + 1) -replace '\\', '/'
	$text = [IO.File]::ReadAllText($f.FullName)
	$list = New-Object System.Collections.Generic.List[string]
	foreach ($rm in [regex]::Matches($text, 'res://([^"'']+)')) {
		$r = $rm.Groups[1].Value
		if ($r -match '^assets/' -or $r -match '^data/opponents/[a-z0-9_]+_art\.tres$') { if (-not $list.Contains($r)) { $list.Add($r) } }
	}
	if ($list.Count -gt 0) { $dataRefs[$rel] = $list }
}
$artUsers = @{}
foreach ($d in @($dataRefs.Keys)) {
	$all = New-Object System.Collections.Generic.List[string]
	foreach ($r in $dataRefs[$d]) {
		$all.Add($r)
		if ($dataRefs.ContainsKey($r)) { foreach ($r2 in $dataRefs[$r]) { $all.Add($r2) } }
	}
	foreach ($r in $all) {
		if (-not $artUsers.ContainsKey($r)) { $artUsers[$r] = New-Object System.Collections.Generic.List[string] }
		if (-not $artUsers[$r].Contains($d)) { $artUsers[$r].Add($d) }
	}
}

# per test: closure of tests/*.gd it preloads, the res:// strings of those files, built-path files
$idx = @{}
$builtFiles = New-Object System.Collections.Generic.List[string]
$helperUsers = @{}
$pathCount = 0
foreach ($stem in $testStems) {
	$files = New-PathSet; $folders = New-Object System.Collections.Generic.List[string]
	$closure = New-Object System.Collections.Generic.List[string]
	$queue = New-Object System.Collections.Queue; $queue.Enqueue("tests/$stem.gd"); $seen = New-PathSet
	while ($queue.Count -gt 0) {
		$cur = $queue.Dequeue()
		if (-not $seen.Add($cur)) { continue }
		$code = Get-Code $cur
		if ($null -eq $code) { continue }
		$closure.Add($cur)
		foreach ($pm in [regex]::Matches($code, '["'']res://(tests/[A-Za-z0-9_]+\.gd)["'']')) { $queue.Enqueue($pm.Groups[1].Value) }
		foreach ($sm in [regex]::Matches($code, '["'']res://([^"'']*)["'']')) {
			$s = $sm.Groups[1].Value
			if ($s -eq '' -or $s.Contains('%')) { continue }
			if ($s.EndsWith('/')) { $folders.Add($s.TrimEnd('/')) }
			elseif ([IO.Path]::GetFileName($s) -notmatch '\.') { $folders.Add($s) }
			else { [void]$files.Add($s) }
		}
		foreach ($tm in [regex]::Matches($code, '\b[A-Z][A-Z0-9_]{3,}\b')) {
			$tn = $tm.Value
			if ($constMap.ContainsKey($tn)) {
				foreach ($s in $constMap[$tn]) {
					if ($s -eq '' -or $s.Contains('%')) { continue }
					if ($s.EndsWith('/')) { $folders.Add($s.TrimEnd('/')) }
					elseif ([IO.Path]::GetFileName($s) -notmatch '\.') { $folders.Add($s) }
					else { [void]$files.Add($s) }
				}
			}
		}
		if (($code -match '"res://[^"]*%[^"]*"') -or ($code -match '"res://"\s*\+')) {
			$cs = [IO.Path]::GetFileNameWithoutExtension($cur)
			if (-not $builtFiles.Contains($cs)) { $builtFiles.Add($cs) }
		}
	}
	foreach ($c in $closure) {
		[void]$files.Add($c)
		$cs = [IO.Path]::GetFileNameWithoutExtension($c)
		if ($cs -ne $stem) {
			if (-not $helperUsers.ContainsKey($cs)) { $helperUsers[$cs] = New-Object System.Collections.Generic.List[string] }
			if (-not $helperUsers[$cs].Contains($stem)) { $helperUsers[$cs].Add($stem) }
		}
	}
	$idx[$stem] = @{ Files = $files; Folders = @($folders | Select-Object -Unique) }
	$pathCount += $files.Count + $idx[$stem].Folders.Count
}
$swIndex.Stop()

function Test-IndexHit($ix, [string]$rel, $users) {
	if ($ix.Files.Contains($rel)) { return $true }
	foreach ($f in $ix.Folders) { if ($rel.StartsWith($f + '/')) { return $true } }
	if ($users) {
		foreach ($d in $users) {
			# decision 2490: a folder reader does not follow the art step - keep art plans narrow
			if ($ix.Files.Contains($d)) { return $true }
		}
	}
	return $false
}
function Get-IdxTests([string]$rel) {
	$res = New-Object System.Collections.Generic.List[string]
	$users = $null
	if ($artUsers.ContainsKey($rel)) { $users = $artUsers[$rel] }
	foreach ($stem in $testStems) { if (Test-IndexHit $idx[$stem] $rel $users) { $res.Add($stem) } }
	return @($res)
}
function Get-ScheduleReaders {
	$dirs = @('data/commissions', 'data/days', 'data/tales', 'data/story')
	$res = New-Object System.Collections.Generic.List[string]
	foreach ($stem in $testStems) {
		$ix = $idx[$stem]; $hit = $ix.Files.Contains('data/day_schedule.tres')
		if (-not $hit) {
			foreach ($f in $ix.Folders) { foreach ($d in $dirs) { if ($f -eq $d -or $f.StartsWith($d + '/') -or $d.StartsWith($f + '/')) { $hit = $true } } }
		}
		if ($hit) { $res.Add($stem) }
	}
	return @($res)
}
function Resolve-Stem([string]$stem) {
	if ($testStems -contains $stem) { return @($stem) }
	if ($helperUsers.ContainsKey($stem)) { return @($helperUsers[$stem]) }
	return @()
}

# ---------------------------------------------------------------- table checks (exit 2)
$tableErrors = New-Object System.Collections.Generic.List[string]
# 1: TEST_FILES in the shards exactly once
$chunkAll = @(); foreach ($k in $chunkNames) { $chunkAll += @($T.TestChunks[$k]) }
foreach ($s in $testStems) { $n = @($chunkAll | Where-Object { $_ -eq $s }).Count; if ($n -ne 1) { $tableErrors.Add("check 1: TEST_FILES stem '$s' is in $n shards (want 1)") } }
foreach ($s in ($chunkAll | Select-Object -Unique)) { if ($testStems -notcontains $s) { $tableErrors.Add("check 1: shard stem '$s' is not in TEST_FILES") } }
# 2: every stem matches exactly one TEST_FILES file name by contains (the runner's _matches)
$stemsToCheck = New-Object System.Collections.Generic.List[string]
foreach ($s in $testStems) { $stemsToCheck.Add($s) }
foreach ($s in @($T.OpponentShared) + @($T.StatsFiles)) { $stemsToCheck.Add($s) }
foreach ($r in $T.Rules) { foreach ($s in @($r.Tests)) { if ($helperUsers.ContainsKey($s) -or (($testStems -notcontains $s) -and (Test-Path -LiteralPath (Join-Path $PSScriptRoot "$s.gd")))) { continue }; $stemsToCheck.Add($s) } }
foreach ($s in ($stemsToCheck | Select-Object -Unique)) {
	$n = @($testStems | Where-Object { ($_ + '.gd').Contains($s) }).Count
	if ($n -ne 1) { $tableErrors.Add("check 2: stem '$s' matches $n test files by contains (want 1)") }
}
# 3: UI fragments
$uiFrags = New-Object System.Collections.Generic.List[string]
foreach ($r in $T.Rules) { foreach ($f in @($r.Ui)) { $uiFrags.Add($f) } }
foreach ($o in $oppNames) { foreach ($f in @($T.Opponents[$o].Ui)) { $uiFrags.Add($f) } }
foreach ($f in ($uiFrags | Select-Object -Unique)) { if (@($uiNames | Where-Object { $_.Contains($f) }).Count -lt 1) { $tableErrors.Add("check 3: UI fragment '$f' matches no shot name in ui_shots.gd") } }
# 4: opponents
$oppFiles = @(Get-ChildItem -LiteralPath (Join-Path $root 'data\opponents') -Filter 'opponent_*.tres' | ForEach-Object { $_.BaseName } | Sort-Object)
foreach ($n in $oppFiles) { if ($oppNames -notcontains $n) { $tableErrors.Add("check 4: data/opponents/$n.tres has no Opponents entry") } }
foreach ($n in $oppNames) {
	if ($oppFiles -notcontains $n) { $tableErrors.Add("check 4: Opponents entry '$n' has no data/opponents/$n.tres") }
	elseif (-not (Test-Path -LiteralPath (Join-Path $root ("data\opponents\" + $T.Opponents[$n].Art + '_art.tres')))) { $tableErrors.Add("check 4: Opponents $n Art '" + $T.Opponents[$n].Art + "' has no _art.tres") }
}
foreach ($n in @($T.StatsOpponents)) { if ($oppNames -notcontains $n) { $tableErrors.Add("check 4: StatsOpponents '$n' is not an opponent") } }
# 5: STATS_IDS found in StatsFiles
if ($statsIds.Count -lt 1) { $tableErrors.Add('check 5: STATS_IDS not found in run_tests.gd') }
foreach ($id in $statsIds) {
	$found = 0
	foreach ($sf in @($T.StatsFiles)) { $c = Get-Code "tests/$sf.gd"; if ($null -ne $c -and $c -match ('"id":\s*"' + $id + '"')) { $found++ } }
	if ($found -ne 1) { $tableErrors.Add("check 5: stats id $id is in $found StatsFiles files (want 1)") }
}
foreach ($sf in @($T.StatsFiles)) { if ($testStems -notcontains $sf) { $tableErrors.Add("check 5: StatsFiles stem '$sf' is not in TEST_FILES") } }
# 5b (Q02g 7121): StatsChunks, when present, split StatsFiles exactly (union equal, no overlap)
if ($T.ContainsKey('StatsChunks')) {
	$scAll = @(); foreach ($k in $T.StatsChunks.Keys) { $scAll += @($T.StatsChunks[$k]) }
	foreach ($sf in @($T.StatsFiles)) { $n = @($scAll | Where-Object { $_ -eq $sf }).Count; if ($n -ne 1) { $tableErrors.Add("check 5b: StatsFiles stem '$sf' is in $n StatsChunks (want 1)") } }
	foreach ($s in ($scAll | Select-Object -Unique)) { if (@($T.StatsFiles) -notcontains $s) { $tableErrors.Add("check 5b: StatsChunks stem '$s' is not in StatsFiles") } }
}
# 6: files that build a res:// path have a hand line or OpponentShared
$handStems = New-Object System.Collections.Generic.List[string]
foreach ($r in $T.Rules) { if ($r.Name -like 'hand*') { foreach ($s in @($r.Tests)) { $handStems.Add($s) } } }
foreach ($s in @($T.OpponentShared)) { $handStems.Add($s) }
foreach ($b in $builtFiles) { if ($handStems -notcontains $b) { $tableErrors.Add("check 6: '$b' builds a res:// path (% or +) but has no hand rule / OpponentShared line in the table") } }
if ($tableErrors.Count -gt 0) {
	$tableErrors | Select-Object -First 15 | ForEach-Object { Write-Output $_ }
	Write-Output "CHECK: FAIL (table check: $($tableErrors.Count) problems) exit 2"
	exit 2
}

# ---------------------------------------------------------------- changed paths and base
function Normalize-Paths([string[]]$raw) {
	$set = New-PathSet; $res = New-Object System.Collections.Generic.List[string]
	foreach ($r in $raw) {
		$p = ($r.Trim() -replace '\\', '/') -replace '\.(uid|import)$', ''
		if ($p -ne '' -and $set.Add($p)) { $res.Add($p) }
	}
	return @($res)
}
$godotKey = 'nogodot'
. "$PSScriptRoot\godot_path.ps1"
$Godot = Find-Godot $Godot
$godotOk = Test-Path -LiteralPath $Godot -PathType Leaf
function Get-GodotKey {
	if (-not $godotOk) { return 'nogodot' }
	$fi = Get-Item -LiteralPath $Godot
	$sig = "$($fi.FullName)|$($fi.Length)|$($fi.LastWriteTimeUtc.Ticks)"
	$kf = Join-Path $cacheRoot 'godot-version.txt'
	$ver = $null
	if (Test-Path -LiteralPath $kf) { $l = @(Get-Content -LiteralPath $kf -Encoding UTF8); if ($l.Count -ge 2 -and $l[0] -eq $sig) { $ver = $l[1] } }
	if (-not $ver) {
		$ver = (@(& $Godot --version 2>$null) | Select-Object -First 1)
		if (-not $ver) { $ver = 'unknown' }
		New-Item -ItemType Directory -Force -Path $cacheRoot | Out-Null
		Set-Content -LiteralPath $kf -Encoding UTF8 -Value @($sig, "$ver")
	}
	$sha = [Security.Cryptography.SHA1]::Create()
	$bytes = $sha.ComputeHash([Text.Encoding]::UTF8.GetBytes("$ver"))
	return ((($bytes | ForEach-Object { $_.ToString('x2') }) -join '').Substring(0, 12))
}
$godotKey = Get-GodotKey

function Get-TreeHash {
	$dirty = @(Invoke-Git @('status', '--porcelain'))
	if ($dirty.Count -eq 0) { return @{ Tree = @(Invoke-Git @('rev-parse', 'HEAD^{tree}'))[0]; Dirty = $false } }
	$ip = @(Invoke-Git @('rev-parse', '--git-path', 'index'))[0]
	if (-not [IO.Path]::IsPathRooted($ip)) { $ip = Join-Path $root $ip }
	$tmp = Join-Path ([IO.Path]::GetTempPath()) ("bravi-check-index-" + [guid]::NewGuid().ToString('N'))
	Copy-Item -LiteralPath $ip -Destination $tmp -Force
	$old = $env:GIT_INDEX_FILE
	try {
		$env:GIT_INDEX_FILE = $tmp
		& git -C $root add -A 2>$null | Out-Null
		$tree = (@(& git -C $root write-tree 2>$null))[0]
	} finally {
		if ($null -eq $old) { Remove-Item Env:\GIT_INDEX_FILE -ErrorAction SilentlyContinue } else { $env:GIT_INDEX_FILE = $old }
		Remove-Item -LiteralPath $tmp -Force -ErrorAction SilentlyContinue
	}
	return @{ Tree = $tree; Dirty = $true }
}
function Get-TreeDir([string]$tree) { return (Join-Path (Join-Path $cacheRoot $tree) $godotKey) }
function Test-Trusted([string]$tree) { return (Test-Path -LiteralPath (Join-Path (Join-Path $cacheRoot $tree) "trusted-$godotKey.txt")) }

# Q02h D1: the cache folder is named by a key = the tree minus the paths the selection ignores AND CacheKeyDrop lists (docs only edits keep the key). Keep the judgment in step with the selection loop (D1c checks it).
function Test-Glob([string]$p, $globs) { foreach ($g in @($globs)) { if ($p -like $g) { return $true } }; return $false }
$keyJudge = @{}
function Test-KeyDrop([string]$raw) {
	$p = ($raw.Trim() -replace '\\', '/') -replace '\.(uid|import)$', ''
	if (-not $T.ContainsKey('CacheKeyDrop') -or -not (Test-Glob $p $T.CacheKeyDrop)) { return $false }
	if ($keyJudge.ContainsKey($p)) { return $keyJudge[$p] }
	$drop = $false
	$statsOpp = $false
	if ($p -match '^data/opponents/(opponent_\d+)\.tres$') { if (@($T.StatsOpponents) -contains $Matches[1]) { $statsOpp = $true } }
	if ($statsOpp -or (Test-Glob $p $T.Full) -or (Test-Glob $p $T.FullFast)) { $drop = $false }
	elseif (@(Get-IdxTests $p).Count -gt 0) { $drop = $false }
	elseif ($p -match '^tests/([a-z0-9_]+)\.gd$' -and ($testStems -contains $Matches[1])) { $drop = $false }
	else {
		$ruleHit = $false
		foreach ($r in $T.Rules) { if (Test-Glob $p $r.Glob) { $ruleHit = $true; break } }
		$art = ''
		if ($p -match '^data/opponents/([a-z0-9]+)_art\.tres$') { $art = $Matches[1] }
		elseif ($p -match '^assets/art/opponents/([a-z0-9]+)/') { $art = $Matches[1] }
		$oppHit = $false
		if ($p -match '^data/opponents/(opponent_\d+)\.tres$') { if ($T.Opponents.ContainsKey($Matches[1])) { $oppHit = $true } }
		elseif ($art) { foreach ($o in $oppNames) { if ($T.Opponents[$o].Art -eq $art) { $oppHit = $true } } }
		$drop = (-not $ruleHit) -and (-not $oppHit) -and (Test-Glob $p $T.Ignore)
	}
	$keyJudge[$p] = $drop
	return $drop
}
$keyMemo = @{}; $keyDrops = @{}
function Get-CacheKey([string]$rawTree) {
	if (-not $rawTree) { return '' }
	if ($keyMemo.ContainsKey($rawTree)) { return $keyMemo[$rawTree] }
	$keep = New-Object System.Collections.Generic.List[string]
	$n = 0
	foreach ($l in @(Invoke-Git @('ls-tree', '-r', '--full-tree', $rawTree))) {
		$tab = $l.IndexOf("`t")
		if ($tab -ge 0 -and (Test-KeyDrop $l.Substring($tab + 1))) { $n++; continue }
		$keep.Add($l)
	}
	$sha = [Security.Cryptography.SHA1]::Create()
	$bytes = $sha.ComputeHash([Text.Encoding]::UTF8.GetBytes(($keep -join "`n")))
	$k = 'k1-' + ((($bytes | ForEach-Object { $_.ToString('x2') }) -join ''))
	$keyMemo[$rawTree] = $k; $keyDrops[$rawTree] = $n
	return $k
}
# D1b: a trusted mark under the old tree folder, or (for the 10 newest commits looked at) under the key folder
function Test-TrustedTree([string]$rawTree, [ref]$n) {
	if (Test-Trusted $rawTree) { return $true }
	if ($keyMemo.ContainsKey($rawTree) -or $n.Value -lt 10) {
		if (-not $keyMemo.ContainsKey($rawTree)) { $n.Value++ }
		return (Test-Trusted (Get-CacheKey $rawTree))
	}
	return $false
}

$tree = ''; $treeDirty = $false
$usePaths = [bool]$PathsFile
if ($usePaths -and -not $DryRun) { Write-Output 'CHECK: FAIL (-PathsFile is for -DryRun only) exit 2'; exit 2 }
$key = ''
if (-not $usePaths) { $th = Get-TreeHash; $tree = $th.Tree; $treeDirty = $th.Dirty; $key = Get-CacheKey $tree }
$baseCommit = ''; $baseKind = 'none'; $baseTree = ''; $baseKey = ''
if ($Base) {
	$bc = @(Invoke-Git @('rev-parse', "$Base^{commit}"))
	if ($bc.Count -eq 0) { Write-Output "CHECK: FAIL (-Base not found: $Base) exit 2"; exit 2 }
	$baseCommit = $bc[0]; $baseKind = 'explicit'
} elseif (-not $usePaths) {
	$keyLooks = 0
	foreach ($row in (Invoke-Git @('log', '-50', '--format=%H %T'))) {
		$parts = $row -split ' '
		if (Test-TrustedTree $parts[1] ([ref]$keyLooks)) { $baseCommit = $parts[0]; $baseKind = 'trusted'; break }
	}
}
if ($baseCommit) { $baseTree = @(Invoke-Git @('rev-parse', "$baseCommit^{tree}"))[0]; $baseKey = Get-CacheKey $baseTree }
if ($Head -and -not $baseCommit) { Write-Output 'CHECK: FAIL (-Head needs -Base) exit 2'; exit 2 }

$changed = @()
$fullAll = [bool]$Full
$fullWhy = ''
if ($usePaths) {
	if (-not (Test-Path -LiteralPath $PathsFile)) { Write-Output "CHECK: FAIL (-PathsFile not found: $PathsFile) exit 2"; exit 2 }
	$changed = Normalize-Paths @(Get-Content -LiteralPath $PathsFile -Encoding UTF8)
} elseif ($baseCommit) {
	if ($Head) { $raw = @(Invoke-Git @('diff', '--name-only', '--no-renames', $baseCommit, $Head)) }
	else {
		$raw = @(Invoke-Git @('diff', '--name-only', '--no-renames', $baseCommit)) + @(Invoke-Git @('ls-files', '--others', '--exclude-standard'))
	}
	$changed = Normalize-Paths $raw
} else {
	if (-not $fullAll) { $fullAll = $true; $fullWhy = 'no trusted base within 50 commits' }
}

# ---------------------------------------------------------------- tool diff narrowing (Q02f D1)
# run_tests.gd / impact.psd1 / verify.ps1 are on the Full list, but an ordinary edit of them only needs the units it names; any other shape stays Full ($null).
function Get-DiffBody([string]$p) {
	$ga = @('diff', '-U0', '--no-color', '--no-renames', $baseCommit)
	if ($Head) { $ga += $Head }
	$ga += @('--', $p)
	$body = New-Object System.Collections.Generic.List[string]
	$inHunk = $false
	foreach ($l in @(Invoke-Git $ga)) {
		if ($l.StartsWith('@@')) { $inHunk = $true; continue }
		if ($inHunk -and ($l.StartsWith('+') -or $l.StartsWith('-'))) { $body.Add($l) }
	}
	return @($body)
}
function Get-RuleKey($r) { return ((@($r.Keys | Sort-Object) | ForEach-Object { "$_=" + (@($r[$_]) -join ',') }) -join ';') }
function Get-ToolNarrowOne([string]$p) {
	$nr = @{ Stems = @(); Steps = @(); Ui = @(); Sim = $false; Opps = @(); Reason = '' }
	if ($p -eq 'tests/run_tests.gd') {
		$body = @(Get-DiffBody $p)
		if ($body.Count -eq 0) { return $null }
		$stems = @()
		foreach ($l in $body) {
			if ($l -notmatch '^\+\s*"res://tests/([a-z0-9_]+)\.gd",\s*$') { return $null }
			if ($testStems -notcontains $Matches[1]) { return $null }
			$stems += $Matches[1]
		}
		$nr.Stems = $stems
		$nr.Reason = "run_tests.gd +$($stems.Count) stem"
		return $nr
	}
	if ($p -eq 'tests/verify.ps1') {
		if (@(Get-DiffBody $p).Count -eq 0) { return $null }
		$nr.Steps = @('smoke', 'counter', 'storygold', 'storygold100', 'ui', 'opponent', 'pattern')
		$nr.Reason = 'verify.ps1 -> steps+shots'
		return $nr
	}
	if ($p -eq 'tests/impact.psd1') {
		if (@(Get-DiffBody $p).Count -eq 0) { return $null }
		$bt = @(& git -C $root show "${baseCommit}:$p" 2>$null)
		if ($LASTEXITCODE -ne 0 -or $bt.Count -eq 0) { return $null }
		$tmp = Join-Path ([IO.Path]::GetTempPath()) ('q02f_impact_' + [guid]::NewGuid().ToString('N') + '.psd1')
		$B = $null
		try {
			Set-Content -LiteralPath $tmp -Encoding ASCII -Value $bt
			$B = Import-PowerShellDataFile -LiteralPath $tmp
		} catch { $B = $null }
		finally { if (Test-Path -LiteralPath $tmp) { Remove-Item -LiteralPath $tmp -Force -ErrorAction SilentlyContinue } }
		if (-not $B) { return $null }
		if ((@($B.Keys | Sort-Object) -join '|') -ne (@($T.Keys | Sort-Object) -join '|')) { return $null }
		foreach ($k in @('Full', 'FullFast', 'Ignore', 'CacheKeyDrop', 'StatsOpponents', 'OpponentShared', 'StatsFiles')) {
			if ((@($B[$k]) -join '|') -ne (@($T[$k]) -join '|')) { return $null }
		}
		# chunks: a stem that left the table or moved is not narrowable; a new or moved-in stem runs its fast test
		$baseChunkOf = @{}
		foreach ($k in $B.TestChunks.Keys) { foreach ($s in $B.TestChunks[$k]) { $baseChunkOf[$s] = $k } }
		foreach ($s in $baseChunkOf.Keys) { if (-not $chunkOf.ContainsKey($s)) { return $null } }
		$nStem = @()
		foreach ($s in @($chunkOf.Keys | Sort-Object)) { if ((-not $baseChunkOf.ContainsKey($s)) -or $baseChunkOf[$s] -ne $chunkOf[$s]) { $nStem += $s } }
		# rules
		$baseRules = @{}
		foreach ($r in $B.Rules) { $baseRules[$r.Name] = Get-RuleKey $r }
		$headNames = @($T.Rules | ForEach-Object { $_.Name })
		foreach ($n in $baseRules.Keys) { if ($headNames -notcontains $n) { return $null } }
		$ruleNames = @(); $tests = @(); $steps = @(); $uis = @(); $sim = $false
		foreach ($r in $T.Rules) {
			if ((-not $baseRules.ContainsKey($r.Name)) -or $baseRules[$r.Name] -ne (Get-RuleKey $r)) {
				$ruleNames += $r.Name
				$tests += @($r.Tests); $steps += @($r.Steps); $uis += @($r.Ui)
				if ($r.Sim) { $sim = $true }
			}
		}
		# opponents: only new keys are narrowable
		$newOpps = @()
		foreach ($o in $B.Opponents.Keys) {
			if (-not $T.Opponents.ContainsKey($o)) { return $null }
			if (("$($B.Opponents[$o].Art)|" + (@($B.Opponents[$o].Ui) -join ',')) -ne ("$($T.Opponents[$o].Art)|" + (@($T.Opponents[$o].Ui) -join ','))) { return $null }
		}
		foreach ($o in @($T.Opponents.Keys | Sort-Object)) { if (-not $B.Opponents.ContainsKey($o)) { $newOpps += $o } }
		$nr.Stems = @($nStem + $tests)
		$nr.Steps = $steps; $nr.Ui = $uis; $nr.Sim = $sim; $nr.Opps = $newOpps
		$nr.Reason = "impact.psd1 chunks +$($nStem.Count) rules $($ruleNames.Count) ($($ruleNames -join ',')) opp +$($newOpps.Count)"
		return $nr
	}
	return $null
}
$toolNarrow = @{}
$toolReasons = New-Object System.Collections.Generic.List[string]
if ($baseCommit -and -not $usePaths -and -not $Full) {
	foreach ($tp in @('tests/run_tests.gd', 'tests/impact.psd1', 'tests/verify.ps1')) {
		if ($changed -contains $tp) { $tn = Get-ToolNarrowOne $tp; if ($tn) { $toolNarrow[$tp] = $tn } }
	}
}

# ---------------------------------------------------------------- selection
$sel =@{ Full = $fullAll; FullFast = $false; Sim = [bool]$Sim; Tests = @{}; Steps = @{}; UiAll = $false; OppAll = $false; PatAll = $false; UiFrag = @{}; Opp = @{}; OppData = @{} }
$whyCount = @{}
$fullPaths = New-Object System.Collections.Generic.List[string]
$unknownPaths = New-Object System.Collections.Generic.List[string]
$idxGroups = @{}
$idxOrder = New-Object System.Collections.Generic.List[string]
function Add-Why([string]$tag) { if ($whyCount.ContainsKey($tag)) { $whyCount[$tag]++ } else { $whyCount[$tag] = 1 } }
$selIgnored = New-Object System.Collections.Generic.HashSet[string]
function Add-Step($s, [string]$name) {
	switch ($name) {
		'ui' { $s.UiAll = $true }
		'opponent' { $s.OppAll = $true }
		'pattern' { $s.PatAll = $true }
		default { $s.Steps[$name] = $true }
	}
}
function Add-TestStems($s, $stems) { foreach ($x in @($stems)) { foreach ($r in (Resolve-Stem $x)) { $s.Tests["$r|fast"] = $true } } }

foreach ($p in $changed) {
	$tn = $toolNarrow[$p]
	if ($tn) {
		Add-TestStems $sel $tn.Stems
		foreach ($st in @($tn.Steps)) { Add-Step $sel $st }
		foreach ($u in @($tn.Ui)) { $sel.UiFrag[$u] = $true }
		if ($tn.Sim) { $sel.Sim = $true }
		foreach ($o in @($tn.Opps)) {
			$sel.Opp[$o] = $true
			Add-TestStems $sel (Get-IdxTests "data/opponents/$o.tres")
			Add-TestStems $sel $T.OpponentShared
			foreach ($u in @($T.Opponents[$o].Ui)) { $sel.UiFrag[$u] = $true }
		}
		$toolReasons.Add($tn.Reason); Add-Why 'tool-diff'
		continue
	}
	$statsOppHit = $false
	if ($p -match '^data/opponents/(opponent_\d+)\.tres$') { if (@($T.StatsOpponents) -contains $Matches[1]) { $statsOppHit = $true } }
	if ($statsOppHit -or (Test-Glob $p $T.Full)) { $sel.Full = $true; $fullPaths.Add($p); Add-Why 'full'; continue }
	if (Test-Glob $p $T.FullFast) { $sel.FullFast = $true; Add-Why 'fast'; continue }
	$tags = New-Object System.Collections.Generic.List[string]
	$it = @(Get-IdxTests $p)
	if ($it.Count -gt 0) {
		Add-TestStems $sel $it; $tags.Add('idx')
		$ik = $it -join ','
		if (-not $idxGroups.ContainsKey($ik)) { $idxGroups[$ik] = New-Object System.Collections.Generic.List[string]; $idxOrder.Add($ik) }
		$idxGroups[$ik].Add($p)
	}
	if ($p -match '^tests/([a-z0-9_]+)\.gd$' -and ($testStems -contains $Matches[1])) {
		$ts = $Matches[1]; $sel.Tests["$ts|fast"] = $true
		if (@($T.StatsFiles) -contains $ts) { $sel.Tests["$ts|stats"] = $true }
		$tags.Insert(0, 'test-file')
	}
	foreach ($r in $T.Rules) {
		if (Test-Glob $p $r.Glob) {
			Add-TestStems $sel $r.Tests
			foreach ($st in @($r.Steps)) { Add-Step $sel $st }
			foreach ($u in @($r.Ui)) { $sel.UiFrag[$u] = $true }
			if ($r.Sim) { $sel.Sim = $true }
			$tags.Add('rule:' + $r.Name)
		}
	}
	$oppHit = @{}; $judgment = ''
	if ($p -match '^data/opponents/(opponent_\d+)\.tres$') { if ($T.Opponents.ContainsKey($Matches[1])) { $oppHit[$Matches[1]] = $true; $judgment = $Matches[1] } }
	else {
		$art = ''
		if ($p -match '^data/opponents/([a-z0-9]+)_art\.tres$') { $art = $Matches[1] }
		elseif ($p -match '^assets/art/opponents/([a-z0-9]+)/') { $art = $Matches[1] }
		if ($art) { foreach ($o in $oppNames) { if ($T.Opponents[$o].Art -eq $art) { $oppHit[$o] = $true } } }
	}
	foreach ($o in @($oppHit.Keys)) {
		$sel.Opp[$o] = $true
		Add-TestStems $sel (Get-IdxTests "data/opponents/$o.tres")
		Add-TestStems $sel $T.OpponentShared
		foreach ($u in @($T.Opponents[$o].Ui)) { $sel.UiFrag[$u] = $true }
		$tags.Add("opp:$o")
	}
	if ($judgment) {
		$rd = @(Get-ScheduleReaders)
		Add-TestStems $sel $rd
		$sel.Steps['storygold'] = $true; $sel.Steps['storygold100'] = $true
		$sel.OppData[$judgment] = $rd
	}
	if ($tags.Count -gt 0) {
		$primary = $tags[0]
		foreach ($pre in @('test-file', 'opp:', 'rule:', 'idx')) { $hitTag = @($tags | Where-Object { $_ -like "$pre*" }); if ($hitTag.Count -gt 0) { $primary = $hitTag[0]; break } }
		Add-Why $primary
		continue
	}
	if (Test-Glob $p $T.Ignore) { Add-Why 'ignore'; [void]$selIgnored.Add($p); continue }
	$sel.Full = $true; $unknownPaths.Add($p); Add-Why 'unknown'
}
# Q02h D1c: the cache key drops only what this loop ignores
if (-not $usePaths) {
	foreach ($p in $changed) {
		if ((Test-KeyDrop $p) -and -not $selIgnored.Contains($p)) { Write-Output "CHECK: FAIL (key/select mismatch: $p) exit 2"; exit 2 }
	}
}
# manual additions
foreach ($tn in (Split-List $Tests)) {
	$hit = @($testStems | Where-Object { ($_ + '.gd').Contains($tn) })
	if ($hit.Count -eq 0) { Write-Output "CHECK: FAIL (-Tests '$tn' matches no test file) exit 2"; exit 2 }
	foreach ($h in $hit) { $sel.Tests["$h|fast"] = $true }
}
foreach ($u in (Split-List $Ui)) { $sel.UiFrag[$u] = $true }
$knownSteps = @('smoke', 'opponent', 'ui', 'pattern', 'counter', 'storygold', 'storygold100', 'storygold500', 'storylong')
foreach ($s in (Split-List $Steps)) {
	if ($knownSteps -notcontains $s) { Write-Output "CHECK: FAIL (-Steps '$s' unknown; known: $($knownSteps -join ', ')) exit 2"; exit 2 }
	Add-Step $sel $s
}
if ($Long) { $sel.Steps['storygold500'] = $true; $sel.Steps['storylong'] = $true }
$botList = Split-List $Bots
$botsAll = ($botList -contains 'all')

# expand to a plan
$defaultSteps = @('smoke', 'counter', 'storygold', 'storygold100')
$planTests = New-Object System.Collections.Generic.List[object]
$planSteps = New-Object System.Collections.Generic.List[string]
$uiWant = New-Object System.Collections.Generic.List[string]
$oppWant = New-Object System.Collections.Generic.List[string]
$patWant = New-Object System.Collections.Generic.List[string]
$wholeStats = $sel.Full -or $sel.Sim
if ($sel.Full -or $sel.FullFast) {
	foreach ($s in $testStems) { $planTests.Add(@{ Stem = $s; Layer = 'fast' }) }
	foreach ($s in $defaultSteps) { $planSteps.Add($s) }
	$sel.UiAll = $true; $sel.OppAll = $true; $sel.PatAll = $true
} else {
	foreach ($s in $testStems) { if ($sel.Tests.ContainsKey("$s|fast")) { $planTests.Add(@{ Stem = $s; Layer = 'fast' }) } }
	foreach ($s in @('smoke', 'counter', 'storygold', 'storygold100')) { if ($sel.Steps.ContainsKey($s)) { $planSteps.Add($s) } }
}
foreach ($s in @('storygold500', 'storylong')) { if ($sel.Steps.ContainsKey($s)) { $planSteps.Add($s) } }
if ($wholeStats) { foreach ($s in @($T.StatsFiles)) { $planTests.Add(@{ Stem = $s; Layer = 'stats' }) } }
else { foreach ($s in $testStems) { if ($sel.Tests.ContainsKey("$s|stats")) { $planTests.Add(@{ Stem = $s; Layer = 'stats' }) } } }
if ($sel.UiAll) { foreach ($n in $uiNames) { $uiWant.Add($n) } }
else {
	foreach ($f in @($sel.UiFrag.Keys)) {
		$hit = @($uiNames | Where-Object { $_.Contains($f) })
		if ($hit.Count -eq 0) { Write-Output "CHECK: FAIL (-Ui '$f' matches no shot) exit 2"; exit 2 }
		foreach ($h in $hit) { if (-not $uiWant.Contains($h)) { $uiWant.Add($h) } }
	}
}
if ($sel.OppAll) { $oppWant.Add('all') } else { foreach ($o in @($sel.Opp.Keys | Sort-Object)) { $oppWant.Add($o) } }
if ($sel.PatAll) { $patWant.Add('all') } else { foreach ($o in @($sel.Opp.Keys | Sort-Object)) { $patWant.Add($o) } }
$statsFilesRun = @($planTests | Where-Object { $_.Layer -eq 'stats' } | ForEach-Object { $_.Stem })

# ---------------------------------------------------------------- units and cache
$mode = 'h'; if ($Shots) { $mode = 'w' }
$units = New-Object System.Collections.Generic.List[object]
foreach ($pt in $planTests) { $units.Add(@{ Id = "test.$($pt.Stem).$($pt.Layer)"; Kind = 'test'; Stem = $pt.Stem; Layer = $pt.Layer }) }
foreach ($s in $planSteps) { $units.Add(@{ Id = "step.$s"; Kind = 'step'; Step = $s }) }
foreach ($n in $uiWant) { $units.Add(@{ Id = "ui.$n.$mode"; Kind = 'ui'; Shot = $n }) }
foreach ($o in $oppWant) { $units.Add(@{ Id = "opponent.$o.$mode"; Kind = 'opp'; Opp = $o }) }
foreach ($o in $patWant) { $units.Add(@{ Id = "pattern.$o.$mode"; Kind = 'pat'; Opp = $o }) }
# Q02g 7122: with a budget, -Bots all becomes one unit per bot step (verify.ps1 -ListBots, no Godot) so the bots can run side by side; -Budget 0 keeps the single bots.all unit
$botAllNames = @()
if ($botsAll -and $Budget -gt 0) {
	$botAllNames = @(& powershell -NoProfile -ExecutionPolicy Bypass -File (Join-Path $PSScriptRoot 'verify.ps1') -ListBots | ForEach-Object { "$_".Trim() } | Where-Object { $_ -match '^[A-Za-z0-9_]+$' })
}
if ($botAllNames.Count -gt 0) { foreach ($b in $botAllNames) { $units.Add(@{ Id = "bot.$b"; Kind = 'bot'; Bot = $b; Expanded = $true }) } }
elseif ($botsAll) { $units.Add(@{ Id = 'bots.all'; Kind = 'bot'; Bot = 'all' }) }
else { foreach ($b in $botList) { $units.Add(@{ Id = "bot.$b"; Kind = 'bot'; Bot = $b }) } }

function Get-UnitFile([string]$treeHash, [string]$id) { return (Join-Path (Get-TreeDir $treeHash) (($id -replace '[^A-Za-z0-9._-]', '_') + '.txt')) }
function Read-Record([string]$treeHash, [string]$id) {
	if (-not $treeHash) { return $null }
	$f = Get-UnitFile $treeHash $id
	if (-not (Test-Path -LiteralPath $f)) { return $null }
	$l = @(Get-Content -LiteralPath $f -Encoding UTF8)
	if ($l.Count -lt 2) { return $null }
	$rec = @{ Ok = ($l[0] -eq 'STATUS OK'); Secs = 0; Lines = @() }
	if ($l[1] -match '^SECS (\d+)') { $rec.Secs = [int]$Matches[1] }
	if ($l.Count -gt 2) { $rec.Lines = @($l[2..($l.Count - 1)]) }
	return $rec
}
function Write-Record([string]$treeHash, [string]$id, [bool]$ok, [int]$secs, $lines) {
	$dir = Get-TreeDir $treeHash
	New-Item -ItemType Directory -Force -Path $dir | Out-Null
	$f = Get-UnitFile $treeHash $id
	$tmp = "$f.$PID.tmp"
	$head = 'STATUS FAIL'; if ($ok) { $head = 'STATUS OK' }
	Set-Content -LiteralPath $tmp -Encoding UTF8 -Value (@($head, "SECS $secs") + @($lines))
	for ($try = 0; $try -lt 3; $try++) {
		try { Move-Item -LiteralPath $tmp -Destination $f -Force -ErrorAction Stop; return } catch { Start-Sleep -Milliseconds 100 }
	}
	Remove-Item -LiteralPath $tmp -Force -ErrorAction SilentlyContinue # Q02g D1: after 3 tries drop the record, the next call reruns it
}
function Compare-Count($a, $b) {
	$sa = @{}; foreach ($x in @($a)) { $sa[$x] = 1 }
	$sb = @{}; foreach ($x in @($b)) { $sb[$x] = 1 }
	$d = 0
	foreach ($k in $sa.Keys) { if (-not $sb.ContainsKey($k)) { $d++ } }
	foreach ($k in $sb.Keys) { if (-not $sa.ContainsKey($k)) { $d++ } }
	return $d
}

$bypass = @{}
if ($Shots) { $bypass['ui'] = $true; $bypass['opp'] = $true; $bypass['pat'] = $true; $bypass['step:counter'] = $true }
$cached = @{}
# Q02j 7137: inside one -UntilDone run the FAIL records it wrote itself are reused too, or failed units would eat every round
$reuseSince = [long]0
if ($env:BRAVI_CHECK_REUSE_SINCE -match '^\d+$') { $reuseSince = [long]$env:BRAVI_CHECK_REUSE_SINCE }
$reusedFail = New-Object System.Collections.Generic.List[string]
foreach ($u in $units) {
	$skip = $NoCache -or $bypass.ContainsKey($u.Kind) -or ($u.Kind -eq 'step' -and $bypass.ContainsKey("step:$($u.Step)"))
	$rec = $null
	if (-not $skip -and $tree) { $rec = Read-Record $key $u.Id }
	if ($rec -and $rec.Ok) { $cached[$u.Id] = $rec }
	elseif ($rec -and $reuseSince -gt 0 -and (Get-Item -LiteralPath (Get-UnitFile $key $u.Id)).LastWriteTimeUtc.Ticks -ge $reuseSince) { $cached[$u.Id] = $rec; $reusedFail.Add($u.Id) }
}
$prevRec = @{}
if ($NoCache -and $tree) { foreach ($u in $units) { $r = Read-Record $key $u.Id; if ($r) { $prevRec[$u.Id] = $r } } }
$missing = @($units | Where-Object { -not $cached.ContainsKey($_.Id) })

# ---------------------------------------------------------------- summary head
function Format-Select {
	$tf = @($planTests | Where-Object { $_.Layer -eq 'fast' })
	$chunks = @($chunkNames | Where-Object { $c = $_; @($tf | Where-Object { $chunkOf[$_.Stem] -eq $c }).Count -gt 0 })
	$parts = @()
	$parts += "tests fast $($tf.Count) files [$($chunks -join ' ')]"
	if ($statsFilesRun.Count -gt 0) { $parts += "stats $($statsFilesRun.Count) files" } else { $parts += 'stats no' }
	$st = @()
	foreach ($s in $planSteps) { $st += $s }
	if ($oppWant.Count -gt 0) { $st += ('opponent(' + ($oppWant -join ',') + ')') }
	if ($patWant.Count -gt 0) { $st += ('pattern(' + ($patWant -join ',') + ')') }
	if ($uiWant.Count -gt 0) { if ($sel.UiAll) { $st += "ui(all $($uiWant.Count))" } else { $st += "ui($($uiWant.Count))" } }
	if ($botAllNames.Count -gt 0) { $st += "bots: all -> $($botAllNames.Count) units" } elseif ($botsAll) { $st += 'bots(all)' } elseif ($botList.Count -gt 0) { $st += ('bots(' + ($botList -join ',') + ')') }
	if ($st.Count -eq 0) { $parts += 'steps none' } else { $parts += ('steps ' + ($st -join ' ')) }
	return ('select: ' + ($parts -join ' | '))
}
$treeText = 'paths-file'
if ($tree) { $treeText = $tree.Substring(0, 7); if ($treeDirty) { $treeText += ' (dirty)' } else { $treeText += ' (clean)' } }
$keyText = ''
if ($key) { $keyText = " key $($key.Substring(0, 10)) (drop $($keyDrops[$tree]))" }
$baseText = 'none'
if ($baseCommit) { $baseText = $baseCommit.Substring(0, 7) + " ($baseKind)" }
if ($sel.Full -and -not $Full -and $unknownPaths.Count -eq 0 -and $fullPaths.Count -eq 0 -and $fullWhy) { $baseText = "none -> FULL" }
$dry = ''; if ($DryRun) { $dry = ' [dry run]' }
if ($LogDir -eq '') { $LogDir = Join-Path $env:TEMP ('bravi-check\' + (Get-Date -Format 'yyyyMMdd-HHmmss') + "-$PID") }
New-Item -ItemType Directory -Force -Path $LogDir | Out-Null
Out-Line "check: tree $treeText$keyText base $baseText changed $($changed.Count) paths$dry"
$whyText = @($whyCount.GetEnumerator() | Sort-Object { -$_.Value }, Name | Select-Object -First 6 | ForEach-Object { "$($_.Name) $($_.Value)" }) -join ', '
if (-not $whyText) { $whyText = '-' }
if ($Full) { $whyText = "-Full, $whyText" }
if ($fullWhy) { $whyText = "$fullWhy, $whyText" }
Out-Line "why: $whyText"
if ($toolReasons.Count -gt 0) { Out-Line ('tool-diff: ' + ($toolReasons -join ' | ')) }
if ($sel.Full -and -not $Full) {
	$fp = @($fullPaths | Select-Object -First 3) + @($unknownPaths | Select-Object -First 3)
	if ($fp.Count -gt 0) { Out-Line ('full because: ' + (($fp | Select-Object -First 3) -join ', ')) }
}
foreach ($k in @($sel.OppData.Keys | Sort-Object)) { Out-Line ("oppdata:$k -> " + (@($sel.OppData[$k]) -join ',')) }
if ($DryRun) {
	foreach ($ik in @($idxOrder | Select-Object -First 10)) {
		$ps = @($idxGroups[$ik]); $st = @($ik -split ',')
		$more = ''; if ($st.Count -gt 5) { $more = " (+$($st.Count - 5))" }
		$pmore = ''; if ($ps.Count -gt 1) { $pmore = " (+$($ps.Count - 1) paths)" }
		Out-Line ("idx:$($ps[0])$pmore -> " + (($st | Select-Object -First 5) -join ',') + $more)
	}
	if ($idxOrder.Count -gt 10) { Out-Line "idx: ... $($idxOrder.Count - 10) more groups" }
}
Out-Line ('index: built in {0:N1}s ({1} test files, {2} paths, {3} consts) | table: OK' -f $swIndex.Elapsed.TotalSeconds, $testStems.Count, $pathCount, $constMap.Count)
if ($units.Count -eq 0) {
	Out-Line 'select: nothing to run (docs / ignored paths only)'
} else {
	Out-Line (Format-Select)
}

# ---------------------------------------------------------------- execution
function Save-Summary {
	Set-Content -LiteralPath (Join-Path $LogDir 'summary.txt') -Encoding UTF8 -Value @($summary)
	if ($tree -and -not $DryRun) {
		$dir = Get-TreeDir $key
		New-Item -ItemType Directory -Force -Path $dir | Out-Null
		Set-Content -LiteralPath (Join-Path $dir 'last-summary.txt') -Encoding UTF8 -Value @($summary)
	}
}
function Finish([int]$code, [string]$text) {
	$el = Format-Elapsed ((Get-Date) - $started).TotalSeconds
	Out-Line "CHECK: $text [$el]"
	Save-Summary
	exit $code
}

if ($DryRun) {
	Out-Line ("cache: would reuse $($cached.Count)/$($units.Count) units | godot runs 0")
	Finish 0 'OK (dry run)'
}

$godotRuns = 0
$failLines = New-Object System.Collections.Generic.List[string]
$resultLines = New-Object System.Collections.Generic.List[string]
$compareLines = New-Object System.Collections.Generic.List[string]
$anyFail = $false
$ranCount = 0
$newRec = @{}
# -Budget: a group of units is skipped (not failed) once the time is up; the first group of a call always starts
$budgetSkipped = New-Object System.Collections.Generic.List[string]
$startedIds = New-Object System.Collections.Generic.HashSet[string]
$budgetStarts = 0
$budgetDone = 0
$budgetStopSec = 0
$effBudget = $Budget
# Q02 task 0 (2026-12-10): one test process peaks at 332..458 MB (console wrapper + main), so 500 MB each; min(4, (4700 - 1536) / 458) = 4 jobs
$DefaultTestJobs = 5   # Q02g 7121 work 0: min free 4088 MB >= 2000 with 5 jobs
$TestJobMB = 500
if ($env:BRAVI_CHECK_TEST_MEM_MB -match '^\d+$') { $TestJobMB = [int]$env:BRAVI_CHECK_TEST_MEM_MB }
# Q02f task 0 (2026-12-11): one UI shot Godot peaks at 683 MB (689 MB with descendants), 6.3 GB free, 6 cores: 800 MB each, 3 side by side plus the foreground step
$DefaultUiJobs = 3
$UiJobMB = 800
if ($env:BRAVI_CHECK_UI_MEM_MB -match '^\d+$') { $UiJobMB = [int]$env:BRAVI_CHECK_UI_MEM_MB }
# Q02g 7120 (work 0): machine-wide cap on test Godot trees, and what another worktree's tree is still expected to grow to
$GodotCap = 6
if ($env:BRAVI_CHECK_GODOT_CAP -match '^\d+$') { $GodotCap = [int]$env:BRAVI_CHECK_GODOT_CAP }
# Q02g 7122 (work 0): one bot Godot (run_duel_stats) peaks at 205 MB, 400 MB each with headroom
$BotJobMB = 400
if ($env:BRAVI_CHECK_BOT_MEM_MB -match '^\d+$') { $BotJobMB = [int]$env:BRAVI_CHECK_BOT_MEM_MB }
$botT0 = $null; $botWall = 0
$ForeignJobMB = 500
$capWaits = 0; $capWaitCounted = $false
$tjItems = New-Object System.Collections.Generic.List[object]
$uiItems = New-Object System.Collections.Generic.List[object]
$uiQueue = New-Object System.Collections.Generic.List[object]
$uiParallel = $false; $uiCap = 1; $uiWall = 0; $uiMaxRun = 0; $uiWaits = 0; $uiWaitCounted = $false; $uiT0 = $null
$turnWaitSec = 0
$tjRan = $false; $tjWall = 0; $tjJobs = 1; $tjMaxRun = 0; $tjWaits = 0; $tjMinFree = 0
# Q02i (decisions 7130-7132): one pool for test pieces + UI / bot groups; the session cap defaults to the machine cap
$SessionCap = $GodotCap
if ($env:BRAVI_CHECK_SESSION_CAP -match '^\d+$') { $SessionCap = [int]$env:BRAVI_CHECK_SESSION_CAP }
$TestLateSec = 90
if ($env:BRAVI_CHECK_TEST_LATE_SEC -match '^\d+$') { $TestLateSec = [int]$env:BRAVI_CHECK_TEST_LATE_SEC }
$overlap = $false; $tjCap = 1
$tjQueue = New-Object System.Collections.Generic.List[object]
$tjStarted = New-Object System.Collections.Generic.List[object]
$shareWaits = 0; $shareWaitCounted = $false; $tjWaitCounted = $false
$poolMaxRun = 0; $fgActive = $false; $gateAt = $null; $gateN = 0
function Test-BudgetStop([string[]]$ids, [int]$lead = 0) {
	if ($Budget -gt 0 -and $script:budgetStarts -gt 0) {
		# Q02: the budget clock starts when the turn is granted; counting the queue wait left one unit per call on busy days
		$elapsed = ((Get-Date) - $started).TotalSeconds - $turnWaitSec
		if ($elapsed -ge ($effBudget - $lead)) {
			if ($script:budgetSkipped.Count -eq 0) { $script:budgetStopSec = [int]$elapsed }
			foreach ($sid in $ids) { $script:budgetSkipped.Add($sid) }
			return $true
		}
	}
	$script:budgetStarts++
	foreach ($sid in $ids) { $null = $script:startedIds.Add($sid) }
	$script:budgetDone += @($ids).Count
	return $false
}

function Get-RefRecord([string]$id) {
	if ($prevRec.ContainsKey($id)) { return @{ Rec = $prevRec[$id]; Kind = 'prev' } }
	if ($baseKey -and $baseKey -ne $key) {
		$r = Read-Record $baseKey $id
		if (-not $r -and $baseTree -ne $tree) { $r = Read-Record $baseTree $id }
		if ($r) { return @{ Rec = $r; Kind = 'base' } }
	}
	return $null
}
function Get-CompareText($ids) {
	$same = 0; $diff = 0; $na = 0; $kind = 'base'
	foreach ($id in $ids) {
		$rec = $null
		if ($newRec.ContainsKey($id)) { $rec = $newRec[$id] } elseif ($cached.ContainsKey($id)) { $rec = $cached[$id] }
		$ref = Get-RefRecord $id
		if (-not $rec -or -not $ref) { $na++; continue }
		$kind = $ref.Kind
		$d = Compare-Count $rec.Lines $ref.Rec.Lines
		if ($d -eq 0) { $same++ } else { $diff += $d }
		$compareLines.Add("${id}: " + $(if ($d -eq 0) { 'same' } else { "diff $d" }) + " (vs $kind)")
	}
	if ($diff -gt 0) { return " (vs ${kind}: diff $diff)" }
	if ($same -gt 0 -and $na -eq 0) { return " (vs ${kind}: same)" }
	if ($same -gt 0) { return " (vs ${kind}: same $same, n/a $na)" }
	return ' (vs base: n/a)'
}

$needGodot = $missing.Count -gt 0
if (-not $needGodot) {
	$hitLine = "cache: hit $($cached.Count)/$($units.Count) | godot runs 0"
} elseif (-not $godotOk) {
	Out-Line "import: FAIL (Godot not found: $Godot)"
	Finish 1 'FAIL (godot)'
} else {
	# Q02g D1 (decision 7117): per-tree user:// folder via APPDATA (XDG_DATA_HOME does not work for Godot on Windows); off with BRAVI_CHECK_USERDATA=0 or -Shots
	if ($env:BRAVI_CHECK_USERDATA -ne '0' -and -not $Shots) {
		$udBase = 'C:\godot\.bravi-userdata\'
		$udCur = "$env:APPDATA".TrimEnd('\')
		if (-not ($udCur + '\').StartsWith($udBase, [System.StringComparison]::OrdinalIgnoreCase)) {
			$env:APPDATA = $udBase + (Split-Path $root -Leaf)
		}
		New-Item -ItemType Directory -Force -Path $env:APPDATA | Out-Null
		Out-Line "userdata: $env:APPDATA"
	}
	if (-not $env:BRAVI_SAVE_PATH) { $env:BRAVI_SAVE_PATH = 'user://bravi_playtest_save.json' }
	if (-not $env:BRAVI_SETTINGS_PATH) { $env:BRAVI_SETTINGS_PATH = 'user://bravi_playtest_settings.json' }
	$turnTaken = $false
	$fgLimit = 510
	if ($env:BRAVI_CHECK_FG_SEC -match '^\d+$') { $fgLimit = [int]$env:BRAVI_CHECK_FG_SEC }
	$untilWait = 0
	if ($env:BRAVI_CHECK_UNTIL_WAIT_SEC -match '^\d+$') { $untilWait = [int]$env:BRAVI_CHECK_UNTIL_WAIT_SEC }
	try {
		if ($Turn) {
			$wt = Join-Path $PSScriptRoot 'wait_turn.ps1'
				# Q02g 7123: this worktree's own copy, so the new arguments work even when the session folder's copy is old
				$wtArgs = @('-OwnerPid', $PID, '-Worktree', $root)
				if (-not $Shots) { $wtArgs += '-Shared' }
						$swTurn = Get-Date
			# Q02f D3b: with -Budget the queue wait is capped (200s is left for the first group) so the call ends inside the foreground limit; the ticket stays
			$twMax = 0
			if ($untilWait -gt 0) { $twMax = $untilWait }
			elseif ($Budget -gt 0) { $twMax = [math]::Max(1, [int]($fgLimit - ((Get-Date) - $started).TotalSeconds - 200)) }
			$tw = & powershell -NoProfile -ExecutionPolicy Bypass -File $wt -Name $Turn -MaxWaitSec $twMax @wtArgs
			$twExit = $LASTEXITCODE
			$turnWaitSec = [int]((Get-Date) - $swTurn).TotalSeconds
			if ($twExit -eq 2) {
				# not granted yet: the place in line is kept, so do not release (turnTaken stays false)
				Out-Line "turn: still waiting after ${turnWaitSec}s (place kept) -- run the same command again to continue"
				Finish 4 'PARTIAL'
			}
			$turnTaken = $true
			if ($turnWaitSec -ge 5) { Out-Line "turn: waited ${turnWaitSec}s" }
				foreach ($twl in @($tw)) { if ([string]$twl -match 'shared with: (.+?)\)') { Out-Line "turn: shared with $($Matches[1])" } }
			if ($twExit -ne 0) { Out-Line 'turn: not granted'; Finish 3 'FAIL (no turn)' }
		}
		# Q02f D3: a foreground call dies at 600s, so what the index and the queue wait used up comes off the budget (t counts from the start)
		if ($Budget -gt 0 -and $untilWait -eq 0) {
			$turnAtSec = [int]((Get-Date) - $started).TotalSeconds
			$effBudget = [math]::Max(0, [math]::Min($Budget, $fgLimit - $turnAtSec))
			if ($effBudget -lt $Budget) { Out-Line "budget: effective ${effBudget}s of ${Budget}s (turn at ${turnAtSec}s)" }
		}
		# --- import (once; a second only when the first had errors)
		$swImp = Get-Date
		$importText = 'OK'
		$imp = cmd /c "`"$Godot`" --headless --path `"$root`" --import 2>&1"
		$impExit = $LASTEXITCODE; $godotRuns++
		$impErr = @($imp | Where-Object { $_ -match $errorPattern -or $_ -match 'leaked|Parse Error' })
		if ($impExit -ne 0 -or $impErr.Count -gt 0) {
			$imp | Set-Content -Encoding UTF8 -Path (Join-Path $LogDir 'import-first.log')
			$imp = cmd /c "`"$Godot`" --headless --path `"$root`" --import 2>&1"
			$impExit = $LASTEXITCODE; $godotRuns++
			$impErr = @($imp | Where-Object { $_ -match $errorPattern -or $_ -match 'leaked|Parse Error' })
			$importText = 'OK (retried)'
		}
		$imp | Set-Content -Encoding UTF8 -Path (Join-Path $LogDir 'import.log')
		$impSec = [int]((Get-Date) - $swImp).TotalSeconds
		if ($impExit -ne 0 -or $impErr.Count -gt 0) {
			$impErr | Select-Object -First 10 | ForEach-Object { $failLines.Add("  $_") }
			Out-Line "import: FAIL (exit $impExit, error lines $($impErr.Count)) [${impSec}s]"
			Out-Line 'fail:'; foreach ($l in $failLines) { Out-Line $l }
			Finish 1 'FAIL (import)'
		}
		Out-Line "import: $importText [${impSec}s]"

		# --- load check: every .gd under scripts / scenes / tests must load (analyzer errors of unpicked scripts fail here)
		$swLoad = Get-Date
		$loadOut = cmd /c "`"$Godot`" --headless --path `"$root`" --script res://tests/load_check.gd 2>&1"
		$loadExit = $LASTEXITCODE; $godotRuns++
		$loadOut | Set-Content -Encoding UTF8 -Path (Join-Path $LogDir 'load.log')
		$loadSec = [int]((Get-Date) - $swLoad).TotalSeconds
		$loadFailLines = @($loadOut | Where-Object { $_ -match '^LOADFAIL,' })
		$loadSumLines = @($loadOut | Where-Object { $_ -match '^LOADCHECK,\d+,\d+\s*$' })
		$loadErr = @($loadOut | Where-Object { $_ -match $errorPattern -or $_ -match 'Parse Error' })
		$loadCount = 0; $loadBad = 0
		if ($loadSumLines.Count -eq 1) {
			$loadParts = ([string]$loadSumLines[0]).Trim().Split(',')
			$loadCount = [int]$loadParts[1]; $loadBad = [int]$loadParts[2]
		}
		if ($loadExit -ne 0 -or $loadSumLines.Count -ne 1 -or $loadBad -gt 0 -or $loadErr.Count -gt 0) {
			@($loadFailLines + $loadErr) | Select-Object -First 10 | ForEach-Object { $failLines.Add("  $_") }
			Out-Line "load: FAIL ($loadCount scripts) [${loadSec}s]"
			Out-Line 'fail:'; foreach ($l in $failLines) { Out-Line $l }
			Finish 1 'FAIL (load)'
		}
		Out-Line "load: OK ($loadCount scripts) [${loadSec}s]"

		# --- tests: one process per shard and layer, only the units that are missing
		# Q02 D1/D2: Start-Process with one argument string (PS 5.1 joins an array without quotes); the child writes UTF-8 because this script sets the console output code page (top of file)
		function Start-TestJob([string]$label, [string]$layer, $stems, [bool]$allStems) {
			$q = [string][char]34
			$a = "-NoProfile -ExecutionPolicy Bypass -File $q$(Join-Path $PSScriptRoot 'run_tests.ps1')$q -SkipImport -Godot $q$Godot$q -Layer $layer"
			if (-not $allStems) { $a += " -Only $q$((($stems | ForEach-Object { $_ + '.gd' }) -join ','))$q" }
			$a += " -LogFile $q$(Join-Path $LogDir "godot-$label.log")$q"
			$outF = Join-Path $LogDir "tests-$label.out"; $errF = Join-Path $LogDir "tests-$label.err"
			$oldSave = $env:BRAVI_SAVE_PATH; $oldSet = $env:BRAVI_SETTINGS_PATH
			$env:BRAVI_SAVE_PATH = "user://bravi_check_${label}_save.json"
			$env:BRAVI_SETTINGS_PATH = "user://bravi_check_${label}_settings.json"
			try {
				$p = Start-Process -FilePath powershell -ArgumentList $a -NoNewWindow -PassThru -RedirectStandardOutput $outF -RedirectStandardError $errF
				$null = $p.Handle
			} finally {
				if ($null -eq $oldSave) { Remove-Item Env:BRAVI_SAVE_PATH -ErrorAction SilentlyContinue } else { $env:BRAVI_SAVE_PATH = $oldSave }
				if ($null -eq $oldSet) { Remove-Item Env:BRAVI_SETTINGS_PATH -ErrorAction SilentlyContinue } else { $env:BRAVI_SETTINGS_PATH = $oldSet }
			}
			$item = @{ Label = $label; Layer = $layer; Proc = $p; OutF = $outF; ErrF = $errF; T0 = (Get-Date); Secs = -1; Mb = $TestJobMB }
			$script:tjItems.Add($item)
			return $item
		}
		# Q02g 7120: one CIM pass. Trees = test Godot trees on the machine (res://tests/ in the command line, parent not Godot-named, so the console wrapper and the engine count once); Foreign = what trees not under this process still grow to $ForeignJobMB
		function Get-MachineGodot() {
			$procs = @(Get-CimInstance Win32_Process -Property ProcessId, ParentProcessId, Name, CommandLine, WorkingSetSize -ErrorAction SilentlyContinue)
			$byPid = @{}; $kids = @{}
			foreach ($pr in $procs) {
				$byPid[[int]$pr.ProcessId] = $pr
				$pp = [int]$pr.ParentProcessId
				if (-not $kids.ContainsKey($pp)) { $kids[$pp] = New-Object System.Collections.Generic.List[object] }
				$kids[$pp].Add($pr)
			}
			$mine = @{}; $stack = New-Object System.Collections.Generic.Stack[int]; $stack.Push([int]$PID)
			while ($stack.Count -gt 0) {
				$cur = $stack.Pop()
				if ($mine.ContainsKey($cur)) { continue }
				$mine[$cur] = $true
				if ($kids.ContainsKey($cur)) { foreach ($ch in $kids[$cur]) { $stack.Push([int]$ch.ProcessId) } }
			}
			$trees = 0; $foreign = 0.0; $foreignTrees = 0
			foreach ($pr in $procs) {
				if ($pr.Name -notlike '*odot*' -or [string]$pr.CommandLine -notmatch 'res://tests/') { continue }
				$par = $byPid[[int]$pr.ParentProcessId]
				if ($null -ne $par -and $par.Name -like '*odot*') { continue }
				$trees++
				if ($mine.ContainsKey([int]$pr.ProcessId)) { continue }
					$foreignTrees++
				$mb = 0.0; $st = New-Object System.Collections.Generic.Stack[int]; $seen = @{}
				$st.Push([int]$pr.ProcessId)
				while ($st.Count -gt 0) {
					$cur = $st.Pop()
					if ($seen.ContainsKey($cur)) { continue }
					$seen[$cur] = $true
					if ($byPid.ContainsKey($cur) -and $byPid[$cur].Name -like '*odot*') { $mb += [double]$byPid[$cur].WorkingSetSize / 1MB }
					if ($kids.ContainsKey($cur)) { foreach ($ch in $kids[$cur]) { $st.Push([int]$ch.ProcessId) } }
				}
				$foreign += [math]::Max(0.0, $ForeignJobMB - $mb)
			}
			return @{ Trees = $trees; Foreign = $foreign; ForeignTrees = $foreignTrees }
		}
		# Godot*-named descendants (any depth) of the running jobs: sum over jobs of what each still has to grow to $jobMB
		function Get-JobReserveMB($running, [double]$jobMB) {
			if (@($running).Count -eq 0) { return 0 }
			$procs = @(Get-CimInstance Win32_Process -Property ProcessId, ParentProcessId, Name, WorkingSetSize -ErrorAction SilentlyContinue)
			$kids = @{}
			foreach ($pr in $procs) { $pp = [int]$pr.ParentProcessId; if (-not $kids.ContainsKey($pp)) { $kids[$pp] = New-Object System.Collections.Generic.List[object] }; $kids[$pp].Add($pr) }
			$reserve = 0.0
			foreach ($it in $running) {
				$jm = $jobMB; if ($it -is [hashtable] -and $it.ContainsKey('Mb')) { $jm = [double]$it.Mb }
					$mb = 0.0; $stack = New-Object System.Collections.Generic.Stack[int]; $seen = @{}
				$stack.Push([int]$it.Proc.Id)
				while ($stack.Count -gt 0) {
					$cur = $stack.Pop()
					if ($seen.ContainsKey($cur)) { continue }
					$seen[$cur] = $true
					if ($kids.ContainsKey($cur)) {
						foreach ($ch in $kids[$cur]) {
							if ($ch.Name -like 'Godot*') { $mb += [double]$ch.WorkingSetSize / 1MB }
							$stack.Push([int]$ch.ProcessId)
						}
					}
				}
				$reserve += [math]::Max(0.0, $jm - $mb)
			}
			return $reserve
		}
		function Get-FreeMB { return [double]((Get-CimInstance Win32_OperatingSystem).FreePhysicalMemory) / 1024 }
		function Update-TestJobs {
			$n = 0
			foreach ($it in $script:tjItems) {
				if ($it.Proc.HasExited) {
					if ($it.Secs -lt 0) {
						$it.Secs = [int]((Get-Date) - $it.T0).TotalSeconds
						# pooled pieces end while a foreground step runs and nobody polls, so the exit time is the true length
						if ($script:overlap) { try { $it.Secs = [int]($it.Proc.ExitTime - $it.T0).TotalSeconds } catch { } }
					}
				} else { $n++ }
			}
			if ($n -gt $script:tjMaxRun) { $script:tjMaxRun = $n }
			return $n
		}
		function Complete-TestRun([string]$label, [string]$layer, $out, [int]$secs) {
			$script:godotRuns++
			$out | Set-Content -Encoding UTF8 -Path (Join-Path $LogDir "tests-$label.log")
			$fileRows = New-Object System.Collections.Generic.List[object]; $rows = New-Object System.Collections.Generic.List[string]
			$structural = @($out | Where-Object { $_ -match $errorPattern -or $_ -match '^FAIL \(' })
			$ended = @($out | Where-Object { $_ -match '^(ALL PASS|FAILED) \d+/\d+\s*$' }).Count -eq 1
			foreach ($l in $out) {
				if ($l -match '^FILE,([^,]+),(\d+)\s*$') { $fileRows.Add(@{ Stem = $Matches[1]; N = [int]$Matches[2] }) }
				elseif ($l -match '^(PASS|FAIL) T\d+') { $rows.Add($l) }
			}
			$sum = 0; foreach ($fr in $fileRows) { $sum += $fr.N }
			$okAll = $ended -and ($structural.Count -eq 0) -and ($sum -eq $rows.Count)
			$pos = 0
			$outcome = @{ Secs = $secs; Pass = 0; Fail = 0; Structural = (-not $okAll) }
			foreach ($fr in $fileRows) {
				$mine = @(); if ($fr.N -gt 0 -and $okAll) { $mine = @($rows.GetRange($pos, $fr.N)) }; $pos += $fr.N
				$fails = @($mine | Where-Object { $_ -like 'FAIL *' })
				$unitOk = $okAll -and ($fails.Count -eq 0) -and ($mine.Count -eq $fr.N)
				$id = "test.$($fr.Stem).$layer"
				$lines = @("FILE,$($fr.Stem),$($fr.N)") + $mine
				$share = [int]($secs / [math]::Max(1, $fileRows.Count))
				Write-Record $key $id $unitOk $share $lines
				$script:newRec[$id] = @{ Ok = $unitOk; Secs = $share; Lines = $lines }
				foreach ($f in $fails) { if ($script:failLines.Count -lt 30) { $script:failLines.Add($f) } }
				$outcome.Pass += @($mine | Where-Object { $_ -like 'PASS *' }).Count
				$outcome.Fail += $fails.Count
			}
			if (-not $okAll) {
				foreach ($s in @($structural | Select-Object -First 5)) { $script:failLines.Add($s) }
				if (-not $ended) { $script:failLines.Add("tests ${label}: no ALL PASS / FAILED line") }
				elseif ($sum -ne $rows.Count) { $script:failLines.Add("tests ${label}: result lines $($rows.Count) != FILE counts $sum") }
			}
			return $outcome
		}
		$testResultText = @{}
		# jobs list (A..D, stats) -> memory gate -> start (budget checked at the start) -> wait for all -> complete in list order
		$tjList = New-Object System.Collections.Generic.List[object]
		foreach ($c in $chunkNames) {
			$mine = @($missing | Where-Object { $_.Kind -eq 'test' -and $_.Layer -eq 'fast' -and $chunkOf[$_.Stem] -eq $c } | ForEach-Object { $_.Stem })
			if ($mine.Count -eq 0) { continue }
			$tjList.Add(@{ Label = "$c-fast"; Layer = 'fast'; Stems = $mine; AllStems = $false; Key = "$c|fast" })
		}
		# Q02g 7121: fast shards first, stats chunks last -- with 5 jobs the sixth unit starts only when the first ends (~65 s), so it must be a short one (stats ~65 s; a fast shard there made the wall ~200 s)
		$sm = @($missing | Where-Object { $_.Kind -eq 'test' -and $_.Layer -eq 'stats' } | ForEach-Object { $_.Stem })
		if ($sm.Count -gt 0) {
			if ($statsChunkNames.Count -gt 0) {
				foreach ($sc in $statsChunkNames) {
					$mineS = @($sm | Where-Object { $statsChunkOf[$_] -eq $sc })
					if ($mineS.Count -eq 0) { continue }
					$tjList.Add(@{ Label = "$sc-stats"; Layer = 'stats'; Stems = $mineS; AllStems = $false; Key = "$sc|stats" })
				}
			} else {
				$tjList.Add(@{ Label = 'stats'; Layer = 'stats'; Stems = $sm; AllStems = ($sm.Count -eq @($T.StatsFiles).Count); Key = 'stats|stats' })
			}
		}
		$tjCap = $TestJobs; if ($tjCap -le 0) { $tjCap = $DefaultTestJobs }
		$overlap = ($tjList.Count -gt 0) -and ($Budget -gt 0) -and (-not $Shots) -and ($tjCap -gt 1) -and ($env:BRAVI_CHECK_OVERLAP -ne '0')
		if ($overlap) { $tjJobs = $tjCap; $tjRan = $true }
		if ($tjList.Count -gt 0 -and -not $overlap) {
			$tjJobs = $tjCap; $tjRan = $true
			$swTests = Get-Date
			$tjMinFree = Get-FreeMB
			$tjStarted = New-Object System.Collections.Generic.List[object]
			foreach ($d in $tjList) {
				$counted = $false; $lastCheck = Get-Date
				while ($true) {
					$nRun = Update-TestJobs
					if ($nRun -eq 0) { break }
					if ($nRun -lt $tjCap) {
						$running = @($tjItems | Where-Object { -not $_.Proc.HasExited })
						$free = Get-FreeMB; if ($free -lt $tjMinFree) { $tjMinFree = $free }
						$mg = Get-MachineGodot
							if ($mg.Trees -ge $GodotCap) {
								if (-not $capWaitCounted) { $capWaitCounted = $true; $capWaits++ }
							} elseif (($free - (Get-JobReserveMB $running $TestJobMB) - $mg.Foreign) -ge ($TestJobMB + 1536)) { $capWaitCounted = $false; break }
						if (-not $counted) { $counted = $true; $tjWaits++ }
					}
					$tw = Get-Date
					while (((Get-Date) - $tw).TotalSeconds -lt 2) {
						Start-Sleep -Milliseconds 200
						$before = $nRun; $nRun = Update-TestJobs
						if ($nRun -lt $before) { break }
					}
				}
				if (Test-BudgetStop @($d.Stems | ForEach-Object { "test.$_.$($d.Layer)" })) { continue }
				$ranCount += $d.Stems.Count
				$d.Item = Start-TestJob $d.Label $d.Layer $d.Stems $d.AllStems
				$tjStarted.Add($d)
				$null = Update-TestJobs
			}
			$lastFreeAt = Get-Date
			while ((Update-TestJobs) -gt 0) {
				Start-Sleep -Milliseconds 200
				if (((Get-Date) - $lastFreeAt).TotalSeconds -ge 2) {
					$lastFreeAt = Get-Date
					$free = Get-FreeMB; if ($free -lt $tjMinFree) { $tjMinFree = $free }
				}
			}
			$tjWall = [int]((Get-Date) - $swTests).TotalSeconds
			foreach ($d in $tjStarted) {
				$lines = @(Get-Content -Encoding UTF8 -LiteralPath $d.Item.OutF -ErrorAction SilentlyContinue | ForEach-Object { $_.TrimStart([char]65279) })
				$errLines = @(Get-Content -Encoding UTF8 -LiteralPath $d.Item.ErrF -ErrorAction SilentlyContinue | Where-Object { $_ -ne '' })
				if ($errLines.Count -gt 0) { $lines += $errLines }
				$o = Complete-TestRun $d.Label $d.Layer $lines $d.Item.Secs
				$testResultText[$d.Key] = $o
				if ($o.Fail -gt 0 -or $o.Structural) { $anyFail = $true }
			}
		}

		# --- verify steps (one verify.ps1 per batch; check.ps1 has already imported)
		function Invoke-VerifyBatch([string]$name, [string[]]$only, [string]$uiFilter, [string]$oppPath, [string]$patOnly, [bool]$statsMode) {
			$dir = Join-Path $LogDir $name
			New-Item -ItemType Directory -Force -Path $dir | Out-Null
			$a = @('-NoProfile', '-ExecutionPolicy', 'Bypass', '-File', (Join-Path $PSScriptRoot 'verify.ps1'), '-SkipImport', '-Godot', $Godot, '-LogDir', $dir)
			if ($statsMode) { $a += @('-Stats', '-StatsOnly') } else { $a += @('-Only', ($only -join ',')) }
			if ($uiFilter) { $a += @('-UiFilter', $uiFilter) }
			if ($oppPath) { $a += @('-OpponentPath', $oppPath) }
			if ($patOnly) { $a += @('-PatternOnly', $patOnly) }
			if ($Shots) { $a += @('-Shots', (Join-Path $Shots $name)) }
			$out = & powershell @a
			$out | Set-Content -Encoding UTF8 -Path (Join-Path $dir 'verify-out.log')
			$res = @{}
			foreach ($l in $out) {
				if ($l -match '^(\S+): (OK.*|FAIL.*) \[(\d+)s\]\s*$') { $res[$Matches[1]] = @{ Text = $Matches[2]; Secs = [int]$Matches[3]; Ok = ($Matches[2] -like 'OK*') }; $script:godotRuns++ }
			}
			return @{ Dir = $dir; Res = $res; Out = $out }
		}
		function Get-StepLines([string]$dir, [string]$step) {
			$f = Join-Path $dir "$step.log"
			if (-not (Test-Path -LiteralPath $f)) { return @() }
			return @(Get-Content -LiteralPath $f -Encoding UTF8)
		}
		function Get-PngLines([string]$batchName, [string]$step) {
			if (-not $Shots) { return @() }
			$d = Join-Path (Join-Path $Shots $batchName) $step
			if (-not (Test-Path -LiteralPath $d)) { return @() }
			return @(Get-ChildItem -LiteralPath $d -Filter '*.png' | Sort-Object Name | ForEach-Object { 'png,' + $_.Name + ',' + (Get-FileHash -Algorithm SHA256 -LiteralPath $_.FullName).Hash.Substring(0, 16) })
		}
		function Save-StepUnit([string]$id, $r, [string]$dir, [string]$step, [string]$batchName, [string]$keep) {
			if (-not $r) { return }
			$lines = @(($r.Text -replace '\s*\[\d+s\]$', ''))
			$lines += @(Get-StepLines $dir $step | Where-Object { $_ -match $keep })
			$lines += @(Get-PngLines $batchName $step)
			Write-Record $key $id $r.Ok $r.Secs $lines
			$script:newRec[$id] = @{ Ok = $r.Ok; Secs = $r.Secs; Lines = $lines }
			if (-not $r.Ok) {
				$script:anyFail = $true
				foreach ($fl in @(Get-StepLines $dir $step | Where-Object { $_ -match 'FAIL|ERROR|Parse Error|leaked' -and $_ -notmatch '^RESULT:' } | Select-Object -First 8)) { $script:failLines.Add("${step}: $fl") }
				if ($script:failLines.Count -eq 0 -or -not ($script:failLines[$script:failLines.Count - 1] -like "${step}:*")) { $script:failLines.Add("${step}: $($r.Text)") }
			}
		}
		# ui records of one group (shared by the one-after-another path and the side-by-side path, so the cache records are identical)
			function Save-UiGroup($grp, $b) {
				$uiMiss = @($grp.Ui)
				$r = $b.Res['ui']
				if ($r -and $r.Ok) {
					$log = Get-StepLines $b.Dir 'ui'
					$byShot = @{}
					foreach ($l in $log) {
						if ($l -match '^[a-z]+,([a-z0-9-]+),') { $sn = $Matches[1]; if ($uiNames -contains $sn) { if (-not $byShot.ContainsKey($sn)) { $byShot[$sn] = New-Object System.Collections.Generic.List[string] }; $byShot[$sn].Add($l) } }
					}
					$pngs = @{}; foreach ($pl in (Get-PngLines $grp.Name 'ui')) { $pngs[(($pl -split ',')[1] -replace '\.png$', '')] = $pl }
					foreach ($sn in @($byShot.Keys)) {
						$lines = @($byShot[$sn]); if ($pngs.ContainsKey($sn)) { $lines += $pngs[$sn] }
						Write-Record $key "ui.$sn.$mode" $true $r.Secs $lines
						$script:newRec["ui.$sn.$mode"] = @{ Ok = $true; Secs = $r.Secs; Lines = $lines }
					}
					foreach ($sn in $uiMiss) { if (-not $byShot.ContainsKey($sn)) { $script:anyFail = $true; $script:failLines.Add("ui: no lines for shot $sn") } }
				} else {
					$script:anyFail = $true
					foreach ($fl in @(Get-StepLines $b.Dir 'ui' | Where-Object { $_ -match 'FAIL|ERROR|Parse Error|leaked' -and $_ -notmatch '^RESULT:' } | Select-Object -First 8)) { $script:failLines.Add("ui: $fl") }
					if ($r) { $script:failLines.Add("ui: $($r.Text)") }
				}
			}
			# Q02f D2: UI shot groups as background verify.ps1 processes (same raw-file and env handling as Start-TestJob)
			function Update-UiJobs {
				$n = 0
				foreach ($it in $script:uiItems) {
					if ($it.Proc.HasExited) { if ($it.Secs -lt 0) { $it.Secs = [int]((Get-Date) - $it.T0).TotalSeconds } } else { $n++ }
				}
				if ($n -gt $script:uiMaxRun) { $script:uiMaxRun = $n }
				return $n
			}
			function Start-UiJob($grp) {
				$name = [string]$grp.Name
				$dir = Join-Path $LogDir $name
				New-Item -ItemType Directory -Force -Path $dir | Out-Null
				$q = [string][char]34
				$a = "-NoProfile -ExecutionPolicy Bypass -File $q$(Join-Path $PSScriptRoot 'verify.ps1')$q -SkipImport -Godot $q$Godot$q -LogDir $q$dir$q -Only ui -UiFilter $q$((@($grp.Ui)) -join ',')$q -GodotLogFile $q$(Join-Path $dir "godot-$name.log")$q"
					$isBot = (@($grp.Bots).Count -gt 0)
					if ($isBot) { $a = "-NoProfile -ExecutionPolicy Bypass -File $q$(Join-Path $PSScriptRoot 'verify.ps1')$q -SkipImport -Godot $q$Godot$q -LogDir $q$dir$q -Only $q$((@($grp.Bots)) -join ',')$q -GodotLogFile $q$(Join-Path $dir "godot-$name.log")$q" }
				$outF = Join-Path $dir 'verify-out.raw'; $errF = Join-Path $dir 'verify-err.raw'
				$oldSave = $env:BRAVI_SAVE_PATH; $oldSet = $env:BRAVI_SETTINGS_PATH
				$env:BRAVI_SAVE_PATH = "user://bravi_check_${name}_save.json"
				$env:BRAVI_SETTINGS_PATH = "user://bravi_check_${name}_settings.json"
				try {
					$p = Start-Process -FilePath powershell -ArgumentList $a -NoNewWindow -PassThru -RedirectStandardOutput $outF -RedirectStandardError $errF
					$null = $p.Handle
				} finally {
					if ($null -eq $oldSave) { Remove-Item Env:BRAVI_SAVE_PATH -ErrorAction SilentlyContinue } else { $env:BRAVI_SAVE_PATH = $oldSave }
					if ($null -eq $oldSet) { Remove-Item Env:BRAVI_SETTINGS_PATH -ErrorAction SilentlyContinue } else { $env:BRAVI_SETTINGS_PATH = $oldSet }
				}
				if ($null -eq $script:uiT0) { $script:uiT0 = Get-Date }
				if ($isBot -and $null -eq $script:botT0) { $script:botT0 = Get-Date }
					$jmb = $UiJobMB; if ($isBot) { $jmb = $BotJobMB }
					$script:uiItems.Add(@{ Name = $name; Dir = $dir; Proc = $p; OutF = $outF; ErrF = $errF; T0 = (Get-Date); Secs = -1; Mb = $jmb; IsBot = $isBot })
			}
			# start queued UI groups while a slot and memory allow; $force (the final wait loop with nothing running) skips the memory gate so the loop always ends
			function Start-PendingUi([bool]$force) {
				while ($script:uiQueue.Count -gt 0) {
					$nRun = Update-UiJobs
					if ($nRun -ge $uiCap) { return }
					if (-not ($force -and $nRun -eq 0)) {
						$running = @($uiItems | Where-Object { -not $_.Proc.HasExited })
						$free = Get-FreeMB; if ($free -lt $tjMinFree) { $script:tjMinFree = $free }
						$mg = Get-MachineGodot
							if ($mg.Trees -ge $GodotCap) {
								if (-not $script:capWaitCounted) { $script:capWaitCounted = $true; $script:capWaits++ }
								return
							}
							$script:capWaitCounted = $false
							$headMB = $UiJobMB; if (@($script:uiQueue[0].Bots).Count -gt 0) { $headMB = $BotJobMB }
							if (($free - (Get-JobReserveMB $running $UiJobMB) - $mg.Foreign) -lt ($headMB + 1536)) {
							if (-not $script:uiWaitCounted) { $script:uiWaitCounted = $true; $script:uiWaits++ }
							return
						}
					}
					$g = $script:uiQueue[0]; $script:uiQueue.RemoveAt(0); $script:uiWaitCounted = $false
					if (Test-BudgetStop (@($g.Ui | ForEach-Object { "ui.$_.$mode" }) + @($g.Bots | ForEach-Object { "bot.$_" }))) { continue }
					Start-UiJob $g
				}
			}
			# Q02i: record pooled test pieces as they end (so a killed call keeps them); their fail lines are kept apart and put first at the end (D4)
			function Complete-FinishedTests {
				foreach ($d in $script:tjStarted) {
					if ($d.ContainsKey('Done') -or -not $d.Item.Proc.HasExited) { continue }
					$d.Done = $true
					$lines = @(Get-Content -Encoding UTF8 -LiteralPath $d.Item.OutF -ErrorAction SilentlyContinue | ForEach-Object { $_.TrimStart([char]65279) })
					$errLines = @(Get-Content -Encoding UTF8 -LiteralPath $d.Item.ErrF -ErrorAction SilentlyContinue | Where-Object { $_ -ne '' })
					if ($errLines.Count -gt 0) { $lines += $errLines }
					$n0 = $script:failLines.Count
					$o = Complete-TestRun $d.Label $d.Layer $lines $d.Item.Secs
					$d.FailLines = @($script:failLines.GetRange($n0, $script:failLines.Count - $n0))
					$script:failLines.RemoveRange($n0, $script:failLines.Count - $n0)
					$script:testResultText[$d.Key] = $o
					if ($o.Fail -gt 0 -or $o.Structural) { $script:anyFail = $true }
				}
			}
			# Q02i D1/D2: start the head of the test queue or of the UI / bot queue while the session cap, the machine cap and memory allow; a pool of zero starts one without a gate
			function Start-PendingBg([bool]$force) {
				while ($true) {
					$nT = Update-TestJobs; $nU = Update-UiJobs
					Complete-FinishedTests
					$head = ''
					if ($script:tjQueue.Count -gt 0 -and $nT -lt $tjCap) { $head = 'test' }
					elseif ($script:uiQueue.Count -gt 0 -and $nU -lt $uiCap) { $head = 'ui' }
					if ($head -eq '') { return }
					$nRun = $nT + $nU
					if ($nRun -gt 0) {
						# the gate costs CIM calls: re-ask at most every 2 s unless one of our jobs ended since the last no
						if ($null -ne $script:gateAt -and ((Get-Date) - $script:gateAt).TotalSeconds -lt 2 -and $nRun -ge $script:gateN) { return }
						$fgRes = 0; if ($script:fgActive) { $fgRes = 1 }
						$mg = Get-MachineGodot
						$quota = $SessionCap; if ($mg.ForeignTrees -gt 0) { $quota = [int][math]::Ceiling($SessionCap / 2.0) }
						$headMB = $TestJobMB
						if ($head -eq 'ui') { $headMB = $UiJobMB; if (@($script:uiQueue[0].Bots).Count -gt 0) { $headMB = $BotJobMB } }
						$blocked = $false
						if (($nRun + $fgRes) -ge $quota) {
							$blocked = $true
							if ($quota -lt $SessionCap -and ($nRun + $fgRes) -lt $SessionCap -and -not $script:shareWaitCounted) { $script:shareWaitCounted = $true; $script:shareWaits++ }
						} elseif (($mg.Trees + $fgRes) -ge $GodotCap) {
							$blocked = $true
							if (-not $script:capWaitCounted) { $script:capWaitCounted = $true; $script:capWaits++ }
						} else {
							# PS 5.1 fails on "@(list) + @(list)" (Argument types do not match): collect with a loop
							$running = @(); foreach ($ri in $script:tjItems) { if (-not $ri.Proc.HasExited) { $running += $ri } }; foreach ($ri in $script:uiItems) { if (-not $ri.Proc.HasExited) { $running += $ri } }
							$free = Get-FreeMB; if ($script:tjMinFree -le 0 -or $free -lt $script:tjMinFree) { $script:tjMinFree = $free }
							if (($free - (Get-JobReserveMB $running $UiJobMB) - $mg.Foreign) -lt ($headMB + 1536)) {
								$blocked = $true
								if ($head -eq 'test') { if (-not $script:tjWaitCounted) { $script:tjWaitCounted = $true; $script:tjWaits++ } }
								elseif (-not $script:uiWaitCounted) { $script:uiWaitCounted = $true; $script:uiWaits++ }
							}
						}
						if ($blocked) { $script:gateAt = Get-Date; $script:gateN = $nRun; return }
						$script:gateAt = $null; $script:capWaitCounted = $false; $script:shareWaitCounted = $false
					}
					if ($head -eq 'test') {
						$d = $script:tjQueue[0]; $script:tjQueue.RemoveAt(0); $script:tjWaitCounted = $false
						if (Test-BudgetStop @($d.Stems | ForEach-Object { "test.$_.$($d.Layer)" }) $TestLateSec) { continue }
						if ($script:tjStarted.Count -eq 0) { $script:tjMinFree = Get-FreeMB }
						$script:ranCount += $d.Stems.Count
						$d.Item = Start-TestJob $d.Label $d.Layer $d.Stems $d.AllStems
						$script:tjStarted.Add($d)
					} else {
						$g = $script:uiQueue[0]; $script:uiQueue.RemoveAt(0); $script:uiWaitCounted = $false
						if (Test-BudgetStop (@($g.Ui | ForEach-Object { "ui.$_.$mode" }) + @($g.Bots | ForEach-Object { "bot.$_" }))) { continue }
						Start-UiJob $g
					}
					$cur = (Update-TestJobs) + (Update-UiJobs); if ($script:fgActive) { $cur++ }
					if ($cur -gt $script:poolMaxRun) { $script:poolMaxRun = $cur }
				}
			}
			function Read-VerifyJob($it) {
				$out = @(Get-Content -Encoding UTF8 -LiteralPath $it.OutF -ErrorAction SilentlyContinue | ForEach-Object { $_.TrimStart([char]65279) })
				$errLines = @(Get-Content -Encoding UTF8 -LiteralPath $it.ErrF -ErrorAction SilentlyContinue | Where-Object { $_ -ne '' })
				if ($errLines.Count -gt 0) { $out += $errLines }
				$out | Set-Content -Encoding UTF8 -Path (Join-Path $it.Dir 'verify-out.log')
				$res = @{}
				foreach ($l in $out) {
					if ($l -match '^(\S+): (OK.*|FAIL.*) \[(\d+)s\]\s*$') { $res[$Matches[1]] = @{ Text = $Matches[2]; Secs = [int]$Matches[3]; Ok = ($Matches[2] -like 'OK*') }; $script:godotRuns++ }
				}
				return @{ Dir = $it.Dir; Res = $res; Out = $out }
			}
			$botKeep = '^(stat|score|modscore|parts|hold|disarm|meet|cover|feint|routes|habit|withdraw|dist|bandact|walkratio|reach|overlap|counter|buffer),'
		# main batch
		$simpleMissing = @($missing | Where-Object { $_.Kind -eq 'step' } | ForEach-Object { $_.Step })
		$uiMiss = @($missing | Where-Object { $_.Kind -eq 'ui' } | ForEach-Object { $_.Shot })
		$oppAllMiss = @($missing | Where-Object { $_.Kind -eq 'opp' -and $_.Opp -eq 'all' }).Count -gt 0
		$patAllMiss = @($missing | Where-Object { $_.Kind -eq 'pat' -and $_.Opp -eq 'all' }).Count -gt 0
		$botMiss = @($missing | Where-Object { $_.Kind -eq 'bot' -and $_.Bot -ne 'all' } | ForEach-Object { $_.Bot })
		# -Budget 0: one batch; above 0: one group per step / bot / opponent-all / pattern-all and the shots in -UiBatch pieces
		$groups = New-Object System.Collections.Generic.List[object]
		if ($Budget -le 0) {
			$groups.Add(@{ Name = 'main'; Simple = $simpleMissing; Ui = $uiMiss; Opp = $oppAllMiss; Pat = $patAllMiss; Bots = $botMiss })
		} else {
			foreach ($st in $simpleMissing) { $groups.Add(@{ Name = "main-$st"; Simple = @($st); Ui = @(); Opp = $false; Pat = $false; Bots = @() }) }
			if ($oppAllMiss) { $groups.Add(@{ Name = 'main-opponent'; Simple = @(); Ui = @(); Opp = $true; Pat = $false; Bots = @() }) }
			if ($patAllMiss) { $groups.Add(@{ Name = 'main-pattern'; Simple = @(); Ui = @(); Opp = $false; Pat = $true; Bots = @() }) }
			foreach ($bn in $botMiss) { $groups.Add(@{ Name = "main-bot-$bn"; Simple = @(); Ui = @(); Opp = $false; Pat = $false; Bots = @($bn) }) }
			$uiStep = [math]::Max(1, $UiBatch)
			for ($ui0 = 0; $ui0 -lt $uiMiss.Count; $ui0 += $uiStep) {
				$uiHi = [math]::Min($ui0 + $uiStep, $uiMiss.Count) - 1
				$groups.Add(@{ Name = "main-ui$([int]($ui0 / $uiStep))"; Simple = @(); Ui = @($uiMiss[$ui0..$uiHi]); Opp = $false; Pat = $false; Bots = @() })
			}
		}
		# Q02f D2: with a budget, headless, more than one UI slot and two or more UI groups, the UI groups run in the background beside the other steps
		$uiCap = $UiJobs; if ($uiCap -le 0) { $uiCap = $DefaultUiJobs }
		$uiGroupN = @($groups | Where-Object { @($_.Ui).Count -gt 0 -or @($_.Bots).Count -gt 0 }).Count
		$uiParallel = ($Budget -gt 0) -and (-not $Shots) -and ($uiCap -gt 1) -and ($uiGroupN -ge 2)
		if ($uiParallel) {
			foreach ($g in $groups) { if (@($g.Ui).Count -gt 0) { $uiQueue.Add($g) } }
			foreach ($g in $groups) { if (@($g.Bots).Count -gt 0) { $uiQueue.Add($g) } }
			if (-not $overlap) { Start-PendingUi $false }
		}
		if ($overlap) {
			foreach ($d in $tjList) { $tjQueue.Add($d) }
			$fgActive = $true
			Start-PendingBg $false
		}
		foreach ($grp in $groups) {
		$simpleMissing = @($grp.Simple); $uiMiss = @($grp.Ui); $oppAllMiss = [bool]$grp.Opp; $patAllMiss = [bool]$grp.Pat; $botMiss = @($grp.Bots)
		if ($uiParallel) { if ($uiMiss.Count -gt 0 -or $botMiss.Count -gt 0) { continue } }
		if ($overlap) { Start-PendingBg $false } elseif ($uiParallel) { Start-PendingUi $false }
		$gIds = @($simpleMissing | ForEach-Object { "step.$_" }) + @($uiMiss | ForEach-Object { "ui.$_.$mode" }) + @($botMiss | ForEach-Object { "bot.$_" })
		if ($oppAllMiss) { $gIds += "opponent.all.$mode" }
		if ($patAllMiss) { $gIds += "pattern.all.$mode" }
		if (Test-BudgetStop $gIds) { continue }
		$only = @($simpleMissing)
		if ($uiMiss.Count -gt 0) { $only += 'ui' }
		if ($oppAllMiss) { $only += 'opponent' }
		if ($patAllMiss) { $only += 'pattern' }
		$only += $botMiss
		if ($only.Count -gt 0) {
			$uiFilter = ''
			if ($uiMiss.Count -gt 0 -and ($Budget -gt 0 -or $uiMiss.Count -lt $uiNames.Count)) { $uiFilter = ($uiMiss -join ',') }
			$b = Invoke-VerifyBatch $grp.Name $only $uiFilter '' '' $false
			$ranCount += $only.Count
			foreach ($st in $simpleMissing) { Save-StepUnit "step.$st" $b.Res[$st] $b.Dir $st $grp.Name '^(story golden|overlap|counter),' }
			if ($oppAllMiss) { Save-StepUnit "opponent.all.$mode" $b.Res['opponent'] $b.Dir 'opponent' $grp.Name '^(overlap),' }
			if ($patAllMiss) { Save-StepUnit "pattern.all.$mode" $b.Res['pattern'] $b.Dir 'pattern' $grp.Name '^(overlap),' }
			foreach ($bn in $botMiss) { Save-StepUnit "bot.$bn" $b.Res[$bn] $b.Dir $bn $grp.Name $botKeep }
			if ($uiMiss.Count -gt 0) { Save-UiGroup $grp $b }
		}
		}
		# per-opponent batches
		$oppMissing = @($missing | Where-Object { $_.Kind -eq 'opp' -and $_.Opp -ne 'all' } | ForEach-Object { $_.Opp })
		$patMissing = @($missing | Where-Object { $_.Kind -eq 'pat' -and $_.Opp -ne 'all' } | ForEach-Object { $_.Opp })
		foreach ($o in @(($oppMissing + $patMissing) | Select-Object -Unique | Sort-Object)) {
			if ($overlap) { Start-PendingBg $false } elseif ($uiParallel) { Start-PendingUi $false }
			$oIds = @(); if ($oppMissing -contains $o) { $oIds += "opponent.$o.$mode" }; if ($patMissing -contains $o) { $oIds += "pattern.$o.$mode" }
			if (Test-BudgetStop $oIds) { continue }
			$only2 = @(); $op = ''; $po = ''
			if ($oppMissing -contains $o) { $only2 += 'opponent'; $op = "res://data/opponents/$o.tres" }
			if ($patMissing -contains $o) { $only2 += 'pattern'; $po = $o }
			$b = Invoke-VerifyBatch "opp-$o" $only2 '' $op $po $false
			$ranCount += $only2.Count
			if ($oppMissing -contains $o) { Save-StepUnit "opponent.$o.$mode" $b.Res['opponent'] $b.Dir 'opponent' "opp-$o" '^(overlap),' }
			if ($patMissing -contains $o) { Save-StepUnit "pattern.$o.$mode" $b.Res['pattern'] $b.Dir 'pattern' "opp-$o" '^(overlap),' }
		}
		if ($overlap) { Start-PendingBg $false } elseif ($uiParallel) { Start-PendingUi $false }
		# the whole bot set
		if (@($missing | Where-Object { $_.Id -eq 'bots.all' }).Count -gt 0 -and -not (Test-BudgetStop @('bots.all'))) {
			$b = Invoke-VerifyBatch 'bots' @() '' '' '' $true
			$ranCount++
			$okAllBots = ($b.Res.Count -gt 0) -and (@($b.Res.Values | Where-Object { -not $_.Ok }).Count -eq 0) -and (@($b.Out | Where-Object { $_ -match '^VERIFY: OK' }).Count -eq 1)
			$bl = New-Object System.Collections.Generic.List[string]
			foreach ($k in @($b.Res.Keys | Sort-Object)) { $bl.Add("${k}: " + ($b.Res[$k].Text)) ; foreach ($x in @(Get-StepLines $b.Dir $k | Where-Object { $_ -match $botKeep })) { $bl.Add("${k}|$x") } }
			Set-Content -LiteralPath (Join-Path $LogDir 'bots.txt') -Encoding UTF8 -Value @($bl)
			Write-Record $key 'bots.all' $okAllBots 0 @($bl)
			$newRec['bots.all'] = @{ Ok = $okAllBots; Secs = 0; Lines = @($bl) }
			if (-not $okAllBots) { $anyFail = $true; foreach ($x in @($b.Out | Where-Object { $_ -match 'FAIL' } | Select-Object -First 8)) { $failLines.Add("bots: $x") } }
		}
		# Q02f D2 loops 3 and 4: wait for the queued UI groups (nothing running = start one whatever the memory), then record them in group order
		$fgActive = $false; $gateAt = $null
		if ($overlap -or $uiParallel) {
			while ($true) {
				if ($overlap) { Start-PendingBg $true } else { Start-PendingUi $true }
				$nUi = Update-UiJobs
				if ($overlap) {
					if ($tjQueue.Count -eq 0 -and $uiQueue.Count -eq 0 -and $nUi -eq 0 -and (Update-TestJobs) -eq 0) { break }
				} elseif ($uiQueue.Count -eq 0 -and $nUi -eq 0) { break }
				Start-Sleep -Milliseconds 200
			}
			if ($overlap) {
				Complete-FinishedTests
				if ($tjStarted.Count -gt 0) {
					$tjFirst = $tjStarted[0].Item.T0; $tjLast = $tjFirst
					foreach ($d in $tjStarted) {
						if ($d.Item.T0 -lt $tjFirst) { $tjFirst = $d.Item.T0 }
						$te = $d.Item.T0.AddSeconds([math]::Max(0, $d.Item.Secs)); if ($te -gt $tjLast) { $tjLast = $te }
					}
					$tjWall = [int]($tjLast - $tjFirst).TotalSeconds
				}
				# D4: fail lines in the old order (tests in list order, then steps / opponents / bots)
				$restFail = @($failLines); $failLines.Clear()
				foreach ($d in $tjStarted) { foreach ($fl in @($d.FailLines)) { $failLines.Add($fl) } }
				foreach ($fl in $restFail) { $failLines.Add($fl) }
			}
			if ($null -ne $uiT0) { $uiWall = [int]((Get-Date) - $uiT0).TotalSeconds }
				if ($null -ne $botT0) { $botWall = [int]((Get-Date) - $botT0).TotalSeconds }
			foreach ($grp in $groups) {
				if (@($grp.Ui).Count -eq 0 -and @($grp.Bots).Count -eq 0) { continue }
				$uit = @($uiItems | Where-Object { $_.Name -eq $grp.Name })
				if ($uit.Count -eq 0) { continue }
				$b = Read-VerifyJob $uit[0]
				$ranCount += 1
				if (@($grp.Bots).Count -gt 0) { foreach ($bn in @($grp.Bots)) { Save-StepUnit "bot.$bn" $b.Res[$bn] $b.Dir $bn $grp.Name $botKeep } }
				else { Save-UiGroup $grp $b }
			}
		}
	} finally {
		foreach ($it in $tjItems) { if ($it.Proc -and -not $it.Proc.HasExited) { & taskkill /T /F /PID $it.Proc.Id | Out-Null } }
		foreach ($it in $uiItems) { if ($it.Proc -and -not $it.Proc.HasExited) { & taskkill /T /F /PID $it.Proc.Id | Out-Null } }
		if ($turnTaken) { & powershell -NoProfile -ExecutionPolicy Bypass -File $wt -Name $Turn -Release | Out-Null }
	}
}

# ---------------------------------------------------------------- report from the records (cached + new)
function Get-Rec([string]$id) { if ($newRec.ContainsKey($id)) { return $newRec[$id] }; if ($cached.ContainsKey($id)) { return $cached[$id] }; return $null }
function Test-Pending([string]$id) { return ($budgetSkipped.Contains($id) -and -not (Get-Rec $id)) }
# Q02j 7137: a unit that started but left no record would rerun every -UntilDone round, so it gets a FAIL record here
if ($reuseSince -gt 0) {
	foreach ($id in @($startedIds)) {
		if ($budgetSkipped.Contains($id) -or (Get-Rec $id)) { continue }
		$hit = @()
		if ($id -like 'ui.*') { $hit = @($failLines | Where-Object { $_ -like 'ui:*' }) }
		elseif ($id -match '^test\.(.+)\.[^.]+$') { $stem = $Matches[1]; $hit = @($failLines | Where-Object { $_.Contains($stem) }) }
		$why = 'ran but wrote no record (process ended before its lines)'
		if ($hit.Count -gt 0) { $why = [string]$hit[0] }
		$lines = @("FAIL no record: $why")
		Write-Record $key $id $false 0 $lines
		$newRec[$id] = @{ Ok = $false; Secs = 0; Lines = $lines }
		$anyFail = $true
		if ($failLines.Count -lt 30) { $failLines.Add("${id}: FAIL no record: $why") }
	}
}
$reused = $cached.Count
foreach ($layer in @('fast', 'stats')) {
	$labels = New-Object System.Collections.Generic.List[string]
	if ($layer -eq 'fast') { foreach ($c in $chunkNames) { $labels.Add($c) } } elseif ($statsChunkNames.Count -gt 0) { foreach ($c in $statsChunkNames) { $labels.Add($c) } } else { $labels.Add('stats') }
	foreach ($c in $labels) {
		$us = @($units | Where-Object { $_.Kind -eq 'test' -and $_.Layer -eq $layer -and (($layer -eq 'stats' -and ($statsChunkNames.Count -eq 0 -or $statsChunkOf[$_.Stem] -eq $c)) -or ($layer -eq 'fast' -and $chunkOf[$_.Stem] -eq $c)) })
		if ($us.Count -eq 0) { continue }
		$pass = 0; $bad = 0; $ranHere = 0; $secs = 0; $unitIds = @(); $left = 0
		foreach ($u in $us) {
			$unitIds += $u.Id
			$r = Get-Rec $u.Id
			if (Test-Pending $u.Id) { $left++; continue }
			if (-not $r -or -not $r.Ok) { $bad++ } else { $pass += @($r.Lines | Where-Object { $_ -like 'PASS *' }).Count }
			if ($newRec.ContainsKey($u.Id)) { $ranHere++; $secs += $r.Secs }
		}
		$status = 'ALL PASS'; if ($left -gt 0) { $status = "PASS so far, $left files left" }; if ($bad -gt 0) { $status = "FAIL ($bad files)"; $anyFail = $true }
		$cmp = Get-CompareText $unitIds
		$label = "tests $c $layer"; if ($layer -eq 'stats') { $label = 'tests stats'; if ($statsChunkNames.Count -gt 0) { $label = "tests $c stats" } }
		Out-Line ("${label}: $status $pass tests [${secs}s] ran $ranHere/$($us.Count) files$cmp")
	}
}
if ($tjRan) { Out-Line ("tests wall: ${tjWall}s, jobs $tjJobs, max running $tjMaxRun, waits $tjWaits, min free $([int]$tjMinFree)MB" + $(if ($capWaits -gt 0) { ", cap waits $capWaits" } else { '' })) }
if ($botWall -gt 0) { Out-Line ("bots wall: ${botWall}s, jobs $uiCap") }
if (@($uiItems | Where-Object { -not $_.IsBot }).Count -gt 0) { Out-Line ("ui wall: ${uiWall}s, jobs $uiCap, max running $uiMaxRun, waits $uiWaits" + $(if ($capWaits -gt 0) { ", cap waits $capWaits" } else { '' })) }
if ($overlap -and $poolMaxRun -gt 0) { Out-Line "pool: cap $SessionCap, max running $poolMaxRun, share waits $shareWaits" }
foreach ($u in @($units | Where-Object { $_.Kind -eq 'step' })) {
	$r = Get-Rec $u.Id
	if (Test-Pending $u.Id) { Out-Line "$($u.Step): left (budget)"; continue }
	if (-not $r) { Out-Line "$($u.Step): FAIL (no result)"; $anyFail = $true; continue }
	$tag = 'ran'; if ($cached.ContainsKey($u.Id)) { $tag = 'cached' }
	$state = 'OK'; if (-not $r.Ok) { $state = 'FAIL'; $anyFail = $true }
	Out-Line ("$($u.Step): $($r.Lines[0]) [$($r.Secs)s] $tag" + (Get-CompareText @($u.Id)))
}
foreach ($kind in @('opp', 'pat')) {
	$us = @($units | Where-Object { $_.Kind -eq $kind })
	if ($us.Count -eq 0) { continue }
	$nm = 'opponent'; if ($kind -eq 'pat') { $nm = 'pattern' }
	$bad = @($us | Where-Object { $r = Get-Rec $_.Id; (-not (Test-Pending $_.Id)) -and (-not $r -or -not $r.Ok) })
	$leftN = @($us | Where-Object { Test-Pending $_.Id }).Count
	$ranN = @($us | Where-Object { $newRec.ContainsKey($_.Id) }).Count
	$first = Get-Rec $us[0].Id
	$detail = ''; if ($first -and $first.Lines.Count -gt 0) { $detail = [string]$first.Lines[0] }
	if ($leftN -gt 0) { $detail = "left $leftN" }
	if ($bad.Count -gt 0) { $detail = "FAIL ($($bad.Count) units)"; $anyFail = $true }
	Out-Line ("${nm}: $detail units $($us.Count) ran $ranN" + (Get-CompareText @($us | ForEach-Object { $_.Id })))
}
$uiUnits = @($units | Where-Object { $_.Kind -eq 'ui' })
if ($uiUnits.Count -gt 0) {
	$bad = @($uiUnits | Where-Object { $r = Get-Rec $_.Id; (-not (Test-Pending $_.Id)) -and (-not $r -or -not $r.Ok) })
	$leftN = @($uiUnits | Where-Object { Test-Pending $_.Id }).Count
	$ranN = @($uiUnits | Where-Object { $newRec.ContainsKey($_.Id) }).Count
	$state = 'OK'; if ($leftN -gt 0) { $state = "left $leftN" }; if ($bad.Count -gt 0) { $state = "FAIL ($($bad.Count) shots)"; $anyFail = $true }
	Out-Line ("ui: $state shots $($uiUnits.Count) ran $ranN" + (Get-CompareText @($uiUnits | ForEach-Object { $_.Id })))
}
$botExp = @($units | Where-Object { $_.Kind -eq 'bot' -and $_.Expanded })
if ($botExp.Count -gt 0) {
	# Q02g 7122: -Bots all with a budget = one line for the whole set (one record per bot)
	$bPend = 0; $bBad = 0; $bRan = 0
	foreach ($u in $botExp) {
		$r = Get-Rec $u.Id
		if (Test-Pending $u.Id) { $bPend++; continue }
		if (-not $r -or -not $r.Ok) { $bBad++; $anyFail = $true; Out-Line "bots $($u.Bot): FAIL (see step logs)" }
		if ($newRec.ContainsKey($u.Id)) { $bRan++ }
	}
	$bState = 'OK'; if ($bPend -gt 0) { $bState = "left $bPend (budget)" }; if ($bBad -gt 0) { $bState = "FAIL ($bBad bots)" }
	Out-Line ("bots all: $bState units $($botExp.Count) ran $bRan" + (Get-CompareText @($botExp | ForEach-Object { $_.Id })))
}
foreach ($u in @($units | Where-Object { $_.Kind -eq 'bot' -and -not $_.Expanded })) {
	$r = Get-Rec $u.Id
	if (Test-Pending $u.Id) { Out-Line "bots $($u.Bot): left (budget)"; continue }
	$state = 'OK'; if (-not $r -or -not $r.Ok) { $state = 'FAIL'; $anyFail = $true }
	Out-Line ("bots $($u.Bot): $state lines $(if ($r) { $r.Lines.Count } else { 0 }) (see bots.txt / step logs)" + (Get-CompareText @($u.Id)))
}
if ($compareLines.Count -gt 0) { Set-Content -LiteralPath (Join-Path $LogDir 'compare.txt') -Encoding UTF8 -Value @($compareLines) }
foreach ($id in $reusedFail) {
	$why = @($cached[$id].Lines | Where-Object { $_ -match 'FAIL|ERROR' } | Select-Object -First 2)
	if ($why.Count -eq 0) { $why = @('failed in an earlier round') }
	foreach ($w in $why) { if ($failLines.Count -lt 30) { $failLines.Add("${id}: $w") } }
}
if ($failLines.Count -eq 0) { Out-Line 'fail: -' }
else { Out-Line 'fail:'; foreach ($l in @($failLines | Select-Object -First 10)) { Out-Line "  $l" } }
$cdir = '-'; if ($tree) { $cdir = Get-TreeDir $key }
if ($needGodot) { Out-Line ("cache: $cdir (ran $ranCount, reused $reused) | godot runs $godotRuns") } else { Out-Line $hitLine }

# trusted mark: everything passed on a tree selected from a diff against a base that is trusted (or on a -Full run)
if (-not $anyFail -and $budgetSkipped.Count -eq 0 -and $tree -and -not $usePaths -and -not $Head -and ($sel.Full -or ($baseCommit -and ((Test-Trusted $baseKey) -or (Test-Trusted $baseTree))))) {
	$td = Join-Path $cacheRoot $key
	New-Item -ItemType Directory -Force -Path $td | Out-Null
	Set-Content -LiteralPath (Join-Path $td "trusted-$godotKey.txt") -Encoding UTF8 -Value @("trusted $(Get-Date -Format s) base $baseCommit")
	# Q02j 7139: also under the raw tree, which the base search reads for all 50 ancestors (keys only for the nearest 10)
	$rtd = Join-Path $cacheRoot $tree
	New-Item -ItemType Directory -Force -Path $rtd | Out-Null
	Set-Content -LiteralPath (Join-Path $rtd "trusted-$godotKey.txt") -Encoding UTF8 -Value @("trusted $(Get-Date -Format s) base $baseCommit")
}
# keep at most 300 tree folders
if (Test-Path -LiteralPath $cacheRoot) {
	$dirs = @(Get-ChildItem -LiteralPath $cacheRoot -Directory | Sort-Object LastWriteTime)
	if ($dirs.Count -gt 300) { foreach ($d in ($dirs | Select-Object -First ($dirs.Count - 300))) { Remove-Item -LiteralPath $d.FullName -Recurse -Force -ErrorAction SilentlyContinue } }
}
if ($budgetSkipped.Count -gt 0) {
	$leftNames = @($budgetSkipped | Select-Object -First 4) -join ', '; if ($budgetSkipped.Count -gt 4) { $leftNames += ', ...' }
	Out-Line "budget: stopped at $($budgetStopSec)s, done $budgetDone units, left $($budgetSkipped.Count) units ($leftNames) -- run the same command again to continue"
}
Out-Line "logs: $LogDir"
# Q02j 7135: a FAIL with units still unrun says so on the last line (exit code stays 1)
if ($anyFail) { if ($budgetSkipped.Count -gt 0) { Finish 1 "FAIL (left $($budgetSkipped.Count))" } else { Finish 1 'FAIL' } }
if ($budgetSkipped.Count -gt 0) { Finish 4 'PARTIAL' }
Finish 0 'OK'
