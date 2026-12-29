# Pattern ring shots. (ASCII only: Windows PowerShell 5.1 reads BOM-less files as ANSI.)
#
#   powershell -ExecutionPolicy Bypass -File tests/run_pattern_shots.ps1                     (headless: overlap lines only)
#   powershell -ExecutionPolicy Bypass -File tests/run_pattern_shots.ps1 -Shots "$env:TEMP\bravi-pattern"
#   powershell -ExecutionPolicy Bypass -File tests/run_pattern_shots.ps1 -Commission res://data/commissions/feather_cut.tres  (that commission's HUD and hat)
#
#   powershell -ExecutionPolicy Bypass -File tests/run_pattern_shots.ps1 -Tier 3 -Shots "$env:TEMP\bravi-pattern-t3"  (the 3rd sword-style tier, 1 = first; "last" = each opponent's last)
#   With -Tier the shot names become e.g. opponent_01-t3-p1-l0-engage; without it the names are as before.
#
#   -Only opponent_09        only that opponent (file stem in data/opponents/); spare-attack shots are skipped
#   -Stage piazza|alley|court  swap the background (data/stages/ stem; plaza = piazza); shot names get "@<stage>" appended
#   e.g. -Only opponent_09 -Tier 2 -Stage piazza -Shots "$env:TEMP\bravi-boar"
#   -Progress 0.2,0.28,0.35  shoot each plain shot (routes and -raise-engage) at those tell progresses, names get "-q<percent>"; empty = one shot at 0.35 as before
#   e.g. -Only opponent_20 -Progress 0.2,0.28,0.35 -Shots "$env:TEMP\bravi-q"  (opponent_20-p0-l0-engage-q20.png ...)
#
# Runs tests/pattern_shots.tscn: every day-opponent pattern, every route (base and variants), three distances.
# Prints "shot," lines (what was posed) and "overlap," lines (a numbered ring over a HUD panel or label).
# Also prints "view," (opponent view y and scale per shot) and "label," (ring vs state label overlap) lines: recorded numbers, never judged.
# Routes with a meet window (plan 058b) also get "-early" and "-hit" shots and "meet," lines; the runner judges the state each line reports.
# Routes with cover columns (plan 062) also get an "-open" shot (the cover recovery, engage only) and "cover," lines; the runner judges the last column.
# Judges the run: exit code 0, one "PATTERN SHOTS OK <n>" line, no ERROR lines, no hint overlaps, no wrong meet states. Overlaps are reported, not judged.
param(
	[switch]$SkipImport,
	[string]$Godot,
	[string]$Shots,
	[string]$Commission = "",
	[string]$Tier = "",
	[string]$Only = "",
	[string]$Stage = "",
	[string]$Progress = ""
)

. "$PSScriptRoot\godot_path.ps1"
$Godot = Find-Godot $Godot
if (-not (Test-Path -LiteralPath $Godot -PathType Leaf)) {
	Write-Output "RESULT: FAIL (Godot not found: $Godot  -- pass -Godot <path> or set GODOT)"
	exit 1
}

$project = Split-Path -Parent $PSScriptRoot
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
$errorPattern = '^\s*(USER |)(SCRIPT |SHADER |)ERROR'

if (-not $SkipImport) {
	cmd /c "`"$Godot`" --headless --path `"$project`" --import 2>&1" | Out-Null
	$import = cmd /c "`"$Godot`" --headless --path `"$project`" --import 2>&1"
	$importExit = $LASTEXITCODE
	$importErrors = @($import | Where-Object { $_ -match $errorPattern })
	if ($importExit -ne 0 -or $importErrors.Count -gt 0) {
		$importErrors | ForEach-Object { Write-Output $_ }
		Write-Output "RESULT: FAIL (import step: exit code $importExit, error lines $($importErrors.Count))"
		exit 1
	}
}

$commissionArg = ""
$headlessArgs = ""
if ($Commission) { $commissionArg = " `"--commission=$Commission`"" }
if ($Tier) { $commissionArg += " `"--tier=$Tier`"" }
if ($Only) { $commissionArg += " `"--only=$Only`"" }
if ($Stage) { $commissionArg += " `"--stage=$Stage`"" }
if ($Progress) { $commissionArg += " `"--progress=$Progress`"" }
if ($commissionArg) { $headlessArgs = " --$commissionArg" }
if ($Shots) {
	New-Item -ItemType Directory -Force -Path $Shots | Out-Null
	$out = cmd /c "`"$Godot`" --path `"$project`" res://tests/pattern_shots.tscn --quit-after 20000 -- `"--shots=$Shots`"$commissionArg 2>&1"
} else {
	$out = cmd /c "`"$Godot`" --headless --path `"$project`" res://tests/pattern_shots.tscn --quit-after 20000$headlessArgs 2>&1"
}
$runExit = $LASTEXITCODE
$out | ForEach-Object { Write-Output $_ }

$errors = @($out | Where-Object { $_ -match $errorPattern })
$ok = @($out | Where-Object { $_ -match '^PATTERN SHOTS OK \d+$' })
$overlaps = @($out | Where-Object { $_ -match '^overlap,' })
# hint, lines: StateHint box vs ring boxes; any nonzero area is a FAIL (plan 041b decision 627).
$hints = @($out | Where-Object { $_ -match '^hint,' })
$badHints = @($hints | Where-Object { ($_ -split ',')[3] -ne '0' })
# meet, lines (plan 058b decision 1029): meet,<shot>,<dir>,<height>,<early|live|none>. A -early shot must read early, a -hit shot none,
# an engage/close shot live. Far shots are not judged (the opponent may approach before its tell), nor are -q shots (the window opens and closes with the progress).
$meets = @($out | Where-Object { $_ -match '^meet,' })
$badMeets = @($meets | Where-Object {
	$cols = $_ -split ','
	$shot = $cols[1] -replace '@[A-Za-z0-9_]+$', '' -replace '-q\d+$', ''
	$state = $cols[4]
	if ($shot -match '-early$') { $state -ne 'early' }
	elseif ($shot -match '-hit$') { $state -ne 'none' }
	elseif ($shot -match '-far$' -or $cols[1] -match '-q\d+(@|$)') { $false }
	else { $state -ne 'live' }
})
# cover, lines (plan 062 decision 1444): cover,<shot>,<columns joined by +>,<tell|live|none>. The last column is judged:
# an -open shot must read live, an engage/close shot tell. Far shots are not judged.
$covers = @($out | Where-Object { $_ -match '^cover,' })
$badCovers = @($covers | Where-Object {
	$cols = $_ -split ','
	$shot = $cols[1] -replace '@[A-Za-z0-9_]+$', '' -replace '-q\d+$', ''
	$state = $cols[-1]
	if ($shot -match '-open$') { $state -ne 'live' }
	elseif ($shot -match '-far$' -or $cols[1] -match '-q\d+(@|$)') { $false }
	else { $state -ne 'tell' }
})

$reasons = @()
if ($runExit -ne 0) { $reasons += "exit code $runExit" }
if ($ok.Count -ne 1) { $reasons += 'no "PATTERN SHOTS OK" line' }
if ($errors.Count -gt 0) { $reasons += "error lines $($errors.Count)" }
if ($badHints.Count -gt 0) { $reasons += "hint overlap lines $($badHints.Count)" }
if ($badMeets.Count -gt 0) { $reasons += "meet state lines $($badMeets.Count)" }
if ($badCovers.Count -gt 0) { $reasons += "cover state lines $($badCovers.Count)" }

Write-Output ''
if ($reasons.Count -eq 0) {
	Write-Output "RESULT: OK ($($ok[0]), overlap lines $($overlaps.Count), hint lines $($hints.Count), hint overlaps 0, error lines 0)"
	exit 0
}
Write-Output "RESULT: FAIL ($($reasons -join ', '))"
exit 1
