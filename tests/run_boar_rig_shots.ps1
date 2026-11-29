# Boar rig test tool (plan 058). (ASCII only: Windows PowerShell 5.1 reads BOM-less files as ANSI.)
#
#   powershell -ExecutionPolicy Bypass -File tests/run_boar_rig_shots.ps1 -Measure bartolo          (headless: bar, lines, task A6/A7)
#   powershell -ExecutionPolicy Bypass -File tests/run_boar_rig_shots.ps1                           (headless: rig check R-1 R-2 R-3 R-3p, task A8)
#   powershell -ExecutionPolicy Bypass -File tests/run_boar_rig_shots.ps1 -Shots "$env:TEMP\bravi-rig"   (window: check, then frames for R-7)
#   powershell -ExecutionPolicy Bypass -File tests/run_boar_rig_shots.ps1 -WriteArt                       (headless: writes the 7 placeholder PNGs to assets/art/opponents/boar/, skips import, plan 058b task 7)
#   powershell -ExecutionPolicy Bypass -File tests/run_boar_rig_shots.ps1 -Opponent res://data/opponents/opponent_09.tres   (measures that opponent data instead of the builder; adds R-8)
#
#   ... -Measure bartolo -Approach   (adds the approach moments x1.05 and range, lines: plan 058c decision 1041)
#   ... -Opponent <res path> [-Strict]   (R-1c and R-9 print NOTE when they fail; -Strict makes them FAIL. R-4 is always strict)
#
# Runs tests/boar_rig_shots.tscn. -Measure bartolo prints "bar," lines (state, distance, hat, part, center x/y, screen row, margin to the nearest
# row border, box w/h) and ends with "BAR MEASURE OK <n>". Without -Measure it builds the color-shape boar (tests/boar_rig.gd), prints "rig," and
# "R," lines and ends with "RIG CHECK OK" (and "RIG SHOTS OK <n>" with -Shots).
# Judges: exit code 0, no ERROR lines, the OK line(s), no FAIL in rig/R lines, R-6 no "OpponentView:" warning lines, R-5 git status of scripts/ is empty.
param(
	[switch]$SkipImport,
	[string]$Godot,
	[string]$Shots,
	[string]$Measure = '',
	[switch]$WriteArt,
	[string]$Opponent = '',
	[switch]$Approach,
	[switch]$Strict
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

# -WriteArt runs before the PNGs exist, so an import would see boar_art.tres with missing textures: it never imports.
if (-not $SkipImport -and -not $WriteArt) {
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

$measureArg = ''
if ($Measure) { $measureArg = "--measure=$Measure" }
if ($WriteArt) { $measureArg = "$measureArg --write-art" }
if ($Opponent) { $measureArg = "$measureArg `"--opponent=$Opponent`"" }
if ($Approach) { $measureArg = "$measureArg --approach" }
if ($Strict) { $measureArg = "$measureArg --strict" }
if ($Shots -and -not $WriteArt) {
	New-Item -ItemType Directory -Force -Path $Shots | Out-Null
	$out = cmd /c "`"$Godot`" --path `"$project`" res://tests/boar_rig_shots.tscn --quit-after 20000 -- $measureArg `"--shots=$Shots`" 2>&1"
} else {
	$out = cmd /c "`"$Godot`" --headless --path `"$project`" res://tests/boar_rig_shots.tscn --quit-after 20000 -- $measureArg 2>&1"
}
$runExit = $LASTEXITCODE
$out | ForEach-Object { Write-Output $_ }

$errors = @($out | Where-Object { $_ -match $errorPattern })
$reasons = @()
if ($runExit -ne 0) { $reasons += "exit code $runExit" }
if ($errors.Count -gt 0) { $reasons += "error lines $($errors.Count)" }

if ($WriteArt) {
	$ok = @($out | Where-Object { $_ -match '^ART WRITTEN 7 ' })
	if ($ok.Count -ne 1) { $reasons += 'no "ART WRITTEN 7" line' }
	$summary = "ART WRITTEN 7 (import them next: run with --import)"
} elseif ($Measure -eq 'bartolo') {
	$ok = @($out | Where-Object { $_ -match '^BAR MEASURE OK \d+$' })
	$bars = @($out | Where-Object { $_ -match '^bar,' })
	# bar,<state>,<dist>,<hat>,<part>,<cx>,<cy>,<row>,<margin>,<w>,<h>
	$empty = @($bars | Where-Object {
		$f = $_.Split(',')
		$f.Count -ge 11 -and @('head', 'torso', 'legs') -contains $f[4] -and ([double]$f[9] -le 0 -or [double]$f[10] -le 0)
	})
	if ($ok.Count -ne 1) { $reasons += 'no "BAR MEASURE OK" line' }
	elseif ([int]($ok[0] -replace '\D', '') -ne $bars.Count) { $reasons += "bar lines $($bars.Count) differ from OK count" }
	if ($empty.Count -gt 0) { $reasons += "empty boxes $($empty.Count) (headless may not size the art: rerun with -Shots)" }
	$summary = "$($ok[0]), bar lines $($bars.Count)"
	if ($Approach) {
		$ranges = @($out | Where-Object { $_ -match '^range,' })
		if ($ranges.Count -eq 0) { $reasons += 'no range lines (-Approach)' }
		$summary = "$summary, range lines $($ranges.Count)"
	}
} else {
	# Rig check: R-1 R-2 R-3 R-3p from the tool, R-5 (git) and R-6 (log warnings) here.
	$ok = @($out | Where-Object { $_ -match '^RIG CHECK OK$' })
	$rigFail = @($out | Where-Object { $_ -match '^(rig,|R,R-\d)' -and $_ -match 'FAIL' })
	$warnings = @($out | Where-Object { $_ -match 'OpponentView:' })
	if ($ok.Count -ne 1) { $reasons += 'no "RIG CHECK OK" line' }
	if ($rigFail.Count -gt 0) { $reasons += "rig FAIL lines $($rigFail.Count)" }
	if ($warnings.Count -gt 0) { $reasons += "R-6 OpponentView warning lines $($warnings.Count)" }
	if ($Shots) {
		$shotOk = @($out | Where-Object { $_ -match '^RIG SHOTS OK \d+$' })
		if ($shotOk.Count -ne 1) { $reasons += 'no "RIG SHOTS OK" line' }
	}
	# R-5: the rig must not touch scripts/ (compared with HEAD, staged or not).
	$scriptDiff = @(git -C $project status --porcelain -- scripts 2>$null)
	$scriptDiffLine = ($scriptDiff -join '; ')
	if ($scriptDiff.Count -gt 0) { $reasons += "R-5 scripts/ changed: $scriptDiffLine" }
	$summary = "RIG CHECK OK, R-5 scripts/ clean, R-6 warnings 0"
	$notes = @($out | Where-Object { $_ -match '^R,R-[0-9a-z]+,NOTE,' })
	if ($notes.Count -gt 0) { $summary = "$summary, NOTE lines $($notes.Count)" }
}

Write-Output ''
if ($reasons.Count -eq 0) {
	Write-Output "RESULT: OK ($summary, error lines 0)"
	exit 0
}
Write-Output "RESULT: FAIL ($($reasons -join ', '))"
exit 1
