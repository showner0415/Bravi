# Long-frame probe runner (plan 092, decision 2190). (ASCII only: Windows PowerShell 5.1 reads BOM-less files as ANSI.)
#
#   powershell -ExecutionPolicy Bypass -File tests/run_frame_probe.ps1 [-SkipImport]
#
# Prints "probe,<name>,<value>,<unit>" lines: build_now, build_full, save_2048, save_2048_bytes, save_4096, save_4096_bytes (plus helper count lines).
# Judges the run: exit code 0, one "FRAME PROBE OK" line, no ERROR lines. It does not judge the overflow threshold.
param(
	[switch]$SkipImport,
	[string]$Godot
)

. "$PSScriptRoot\godot_path.ps1"
$Godot = Find-Godot $Godot
if (-not (Test-Path -LiteralPath $Godot -PathType Leaf)) {
	Write-Output "RESULT: FAIL (Godot not found: $Godot  -- pass -Godot <path> or set GODOT)"
	exit 1
}

$project = Split-Path -Parent $PSScriptRoot
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
$errorPattern = '^\s*(USER |)(SCRIPT |)ERROR:'

if (-not $SkipImport) {
	$import = cmd /c "`"$Godot`" --headless --path `"$project`" --import 2>&1"
	$importExit = $LASTEXITCODE
	$importErrors = @($import | Where-Object { $_ -match $errorPattern })
	if ($importExit -ne 0 -or $importErrors.Count -gt 0) {
		$importErrors | ForEach-Object { Write-Output $_ }
		Write-Output "RESULT: FAIL (import step: exit code $importExit, error lines $($importErrors.Count))"
		exit 1
	}
}

$out = cmd /c "`"$Godot`" --headless --path `"$project`" --script res://tests/long_frame_probe.gd 2>&1"
$runExit = $LASTEXITCODE
$out | Where-Object { $_ -match '^(probe|INFO),|^FRAME PROBE|ERROR|WARNING' } | ForEach-Object { Write-Output $_ }

$errors = @($out | Where-Object { $_ -match $errorPattern })
$ok = @($out | Where-Object { $_ -match '^FRAME PROBE OK$' })
$failLine = @($out | Where-Object { $_ -match '^FRAME PROBE FAIL' })

Write-Output ''
if ($failLine.Count -gt 0) {
	Write-Output "RESULT: FAIL ($($failLine[0]))"
	exit 1
}
$reasons = @()
if ($runExit -ne 0) { $reasons += "exit code $runExit" }
if ($ok.Count -ne 1) { $reasons += 'no "FRAME PROBE OK" line' }
if ($errors.Count -gt 0) { $reasons += "error lines $($errors.Count)" }
if ($reasons.Count -eq 0) {
	Write-Output 'RESULT: OK (FRAME PROBE OK, error lines 0)'
	exit 0
}
Write-Output "RESULT: FAIL ($($reasons -join ', '))"
exit 1
