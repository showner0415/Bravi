# Hit-feel shots (plan H01 task 7). (ASCII only: Windows PowerShell 5.1 reads BOM-less files as ANSI.)
#
#   powershell -ExecutionPolicy Bypass -File tests/run_feel_shots.ps1                     (headless: spark/ring overlap lines only)
#   powershell -ExecutionPolicy Bypass -File tests/run_feel_shots.ps1 -Shots "$env:TEMP\bravi-feel"
#
# Runs tests/feel_shots.tscn: 11 moments x (4 fx times on + 1 off) + chain_guard (1 on + 1 off) = 57 shots.
# Prints "feel hud_diff," (HUD pixels that differ on vs off), "feel spark_ring_overlap," (spark box over a numbered ring) and "feel stage_gap," (pure black pixels in the 2px edge band) lines.
# Judges the run: exit code 0, one "FEEL SHOTS OK 57" line, no ERROR lines; with -Shots also 57 stage_gap lines and 45 hud_diff lines.
# The scene itself prints FAIL and exits 1 unless all three measures are 0.
param(
	[switch]$SkipImport,
	[string]$Godot,
	[string]$Shots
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

if ($Shots) {
	New-Item -ItemType Directory -Force -Path $Shots | Out-Null
	$out = cmd /c "`"$Godot`" --path `"$project`" res://tests/feel_shots.tscn --quit-after 60000 -- `"--shots=$Shots`" 2>&1"
} else {
	$out = cmd /c "`"$Godot`" --headless --path `"$project`" res://tests/feel_shots.tscn --quit-after 60000 2>&1"
}
$runExit = $LASTEXITCODE
$out | ForEach-Object { Write-Output $_ }

$errors = @($out | Where-Object { $_ -match $errorPattern })
$warnings = @($out | Where-Object { $_ -match '^\s*WARNING:' })
$ok = @($out | Where-Object { $_ -match '^FEEL SHOTS OK 57$' })
$overlaps = @($out | Where-Object { $_ -match '^feel spark_ring_overlap,' })
$gaps = @($out | Where-Object { $_ -match '^feel stage_gap,' })
$diffs = @($out | Where-Object { $_ -match '^feel hud_diff,' })

$reasons = @()
if ($runExit -ne 0) { $reasons += "exit code $runExit" }
if ($ok.Count -ne 1) { $reasons += 'no "FEEL SHOTS OK 57" line' }
if ($errors.Count -gt 0) { $reasons += "error lines $($errors.Count)" }
if ($overlaps.Count -ne 57) { $reasons += "spark_ring_overlap lines $($overlaps.Count)" }
if ($Shots -and ($gaps.Count -ne 57 -or $diffs.Count -ne 45)) { $reasons += "stage_gap lines $($gaps.Count), hud_diff lines $($diffs.Count)" }

Write-Output ''
if ($reasons.Count -eq 0) {
	Write-Output "RESULT: OK ($($ok[0]), error lines 0, warning lines $($warnings.Count))"
	exit 0
}
Write-Output "RESULT: FAIL ($($reasons -join ', '))"
exit 1
