# Help screen mock shots (plan 063 task 3; removed in part 2). (ASCII only: Windows PowerShell 5.1 reads BOM-less files as ANSI.)
#
#   powershell -ExecutionPolicy Bypass -File tests/run_help_mock.ps1 -SkipImport -Shots "$env:TEMP\bravi-063-mock"
#
# Runs tests/help_mock.tscn in a window: six tab-form shots (mock-tabs-*) and two scroll-form shots (mock-scroll-top, mock-scroll-mid).
# Judges the run: exit code 0, one "HELP MOCK OK 8" line, no ERROR lines, 8 "size," lines all 1280x720,
# six "mockfit," lines (text bottom <= VBox bottom, panel bottom <= HELP_RECT bottom, panel bottom <= button top, panel right <= HELP_RECT right)
# and a "mockroute," line with 0 data items without a page. A failing page is named with the overflow in px: RESULT: FAIL (...).
#
# Godot path: -Godot argument, else the GODOT environment variable, else the candidates in tests/godot_path.ps1.
param(
	[switch]$SkipImport,
	[string]$Godot,
	[Parameter(Mandatory = $true)][string]$Shots
)

. "$PSScriptRoot\godot_path.ps1"
$Godot = Find-Godot $Godot
if (-not (Test-Path -LiteralPath $Godot -PathType Leaf)) {
	Write-Output "RESULT: FAIL (Godot not found: $Godot  -- pass -Godot <path> or set GODOT)"
	exit 1
}
if (-not $env:BRAVI_SAVE_PATH) { $env:BRAVI_SAVE_PATH = 'user://bravi_playtest_save.json' }
if (-not $env:BRAVI_SETTINGS_PATH) { $env:BRAVI_SETTINGS_PATH = 'user://bravi_playtest_settings.json' }

$project = Split-Path -Parent $PSScriptRoot
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
$errorPattern = '^\s*(USER |)(SCRIPT |SHADER |)ERROR'
$count = 8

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

New-Item -ItemType Directory -Force -Path $Shots | Out-Null
$out = cmd /c "`"$Godot`" --path `"$project`" res://tests/help_mock.tscn --quit-after 20000 -- `"--shots=$Shots`" 2>&1"
$runExit = $LASTEXITCODE
$out | ForEach-Object { Write-Output $_ }

$errors = @($out | Where-Object { $_ -match $errorPattern })
$ok = @($out | Where-Object { $_ -match "^HELP MOCK OK $count`$" })
$sizes = @($out | Where-Object { $_ -match '^size,' })
$badSize = @($sizes | Where-Object { ($_ -split ',')[2] -ne '1280x720' })

$reasons = @()
if ($runExit -ne 0) { $reasons += "exit code $runExit" }
if ($ok.Count -ne 1) { $reasons += "no `"HELP MOCK OK $count`" line" }
if ($errors.Count -gt 0) { $reasons += "error lines $($errors.Count)" }
if ($sizes.Count -ne $count -or $badSize.Count -gt 0) { $reasons += "size lines $($sizes.Count), not 1280x720 $($badSize.Count)" }

$fits = @($out | Where-Object { $_ -match '^mockfit,' })
if ($fits.Count -ne 6) { $reasons += "mockfit lines $($fits.Count), not 6" }
foreach ($line in $fits) {
	$p = $line -split ','
	if ($p.Count -lt 9) { $reasons += "mockfit line unreadable ($line)"; continue }
	$shot = $p[1]
	$textBottom = [int]$p[2]
	$boxBottom = [int]$p[3]
	$panelBottom = [int]$p[4]
	$buttonTop = [int]$p[5]
	$rectBottom = [int]$p[6]
	$panelRight = [int]$p[7]
	$rectRight = [int]$p[8]
	if ($textBottom -gt $boxBottom) { $reasons += "$shot text over VBox by $($textBottom - $boxBottom)px" }
	if ($panelBottom -gt $rectBottom) { $reasons += "$shot panel over HELP_RECT bottom by $($panelBottom - $rectBottom)px" }
	if ($panelBottom -gt $buttonTop) { $reasons += "$shot panel over close button by $($panelBottom - $buttonTop)px" }
	if ($panelRight -gt $rectRight) { $reasons += "$shot panel right over by $($panelRight - $rectRight)px" }
}

$route = @($out | Where-Object { $_ -match '^mockroute,' })
if ($route.Count -ne 1) { $reasons += "mockroute lines $($route.Count), not 1" }
elseif ((($route[0] -split ',')[1]) -ne '0') { $reasons += "data items without a page: $((($route[0] -split ',')[1]))" }

if ($reasons.Count -gt 0) {
	Write-Output "RESULT: FAIL ($($reasons -join '; '))"
	exit 1
}
Write-Output "RESULT: OK ($($ok[0]), 1280x720, mockfit 6, mockroute $((($route[0] -split ',')[2])) items, error lines 0)"
exit 0
