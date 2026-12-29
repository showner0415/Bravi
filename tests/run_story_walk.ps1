# Story walk runner (plan 065). (ASCII only: Windows PowerShell 5.1 reads BOM-less files as ANSI.)
#
#   -Days defaults to 100 and the walk uses the real schedule (golden days N = 100); -Old14 walks the old 14-day schedule (tests/old14.gd, golden days N = 42, so pass -Days 42).
#   Golden paths: tests/golden/tale_walk_N.txt, tale_walk_N_nostory.txt, story_walk_N.txt. -WriteGolden and -CheckGolden accept only -Days N.
#
#   powershell -ExecutionPolicy Bypass -File tests/run_story_walk.ps1 -Mode base -Old14 -Days 42 -WriteGolden   # record hands calm,hurt,decline: writes tests/golden/tale_walk_42.txt
#   powershell -ExecutionPolicy Bypass -File tests/run_story_walk.ps1 -Mode base -Old14 -Days 42 -Hands always,half,halfb,fail,failhurt   # score hands: "walk," and "walksum," lines
#   The hand "door" is not passed in -Hands: story_walk_main walks it 30 days after the always walk in the same process and prints "walkrelay," lines (R13i).
#
#   ... -Mode base -Old14 -Days 42 -NoStory -WriteGolden              # old 14-day schedule WITHOUT its chapters: writes tests/golden/tale_walk_42_nostory.txt
#   ... -Mode base -Old14 -Days 42 -NoStory -Hands calm,hurt,decline   # same walk, compared with tale_walk_42_nostory.txt ("nostory golden SAME|DIFF")
#   ... -Mode base -Old14 -Days 42 -Hands always -WriteGolden          # the one score hand that writes a golden: tests/golden/story_walk_42.txt (walk lines + digest lines)
#   ... -Mode base -Old14 -Days 42 -Hands always -CheckGolden          # compares that hand's lines with story_walk_42.txt ("story golden SAME|DIFF"; verify.ps1 step storygold)
#   ... -Mode base -Hands declinekey                                  # real schedule: score hands also write walkchap/band lines once chapters are on
#   ... -Mode frame -Hands always,half,halfb,fail,failhurt,declinekey   # real schedule + 5 test chapters: also "walkchap," "band," lines and chapter columns
#   ... -Mode frame -Days 100 -Hands always,half,halfb,fail,failhurt,declinekey   # plan 075: also bandend/walkknot/walkvia/walkratio/walkgap/walkqueue/walkchain/walkmoney/walkfoe(plan 081) lines (score hands only)
#   ... -Mode base -Gates 'draft,ch1=24/9/5/0/16' -Hands always,half   # plan 075c: real schedule with gate fields overridden (presets draft, ch1early; chN=rep/done/day/gap/latest); adds walkshort lines
#   ... -Mode base -Hands always -Days 100                           # plan R13a: score hands also print walkkind/walkkindspan/walkplain/walkrepeat/walkday3 lines; this run (30+ days, real schedule) ends with walkpin lines and the T584 gate
#                                                                      plan R14a: the same run also prints door's walkrepeat/walkpin lines and the slot map (walkslot/walkslotsum/walkslotneed/walkfrontonly/walkclient/walkclientsum/walkclientneed)
#   ... -Mode only5 -Hands ch5lose,ch5losedecline,ch5worst              # real schedule + chapter 5 alone (opens on day 2)
#   ... -Mode base -Long -Hands always -WriteGolden                   # plan 092: -Long = --days=500 --long (500-day walk, bandact lines, 30-day ratio windows); golden tests/golden/story_walk_500.txt; -Mode base -Hands always only
#
# Walks the real schedule day by day (no duels; the hand decides the result). Record hands and score hands never run in one process:
# mixing them (or -WriteGolden with a score hand) ends with "RESULT: FAIL (record and score hands in one run)".
# -WriteGolden without hands writes the record hands' golden and installs no score hand; with -Hands always (and -Mode base, N days, no -NoStory) it writes story_walk_42.txt.
# Any other score hand with -WriteGolden, and -CheckGolden with any other hand / mode / -NoStory / -WriteGolden, ends with "RESULT: FAIL". Judges the run: exit code 0, one "STORY WALK OK" line, no ERROR lines.
param(
	[ValidateSet('base', 'frame', 'only5')]
	[string]$Mode = 'base',
	[string]$Hands = '',
	[int]$Days = 100,
	[switch]$Old14,
	[switch]$Long,
	[string]$Gates = '',
	[switch]$WriteGolden,
	[switch]$NoStory,
	[switch]$CheckGolden,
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

if ($Long -and $PSBoundParameters.ContainsKey('Days') -and $Days -ne 500) {
	Write-Output "RESULT: FAIL (-Long walks 500 days; -Days $Days given)"
	exit 1
}
if ($Long) { $Days = 500 }
$userArgs = "--mode=$Mode --days=$Days"
if ($Long) { $userArgs += " --long" }
if ($Hands) { $userArgs += " --hands=$Hands" }
if ($Old14) { $userArgs += " --old14" }
if ($Gates) { $userArgs += " --gates=$Gates" }
if ($WriteGolden) { $userArgs += " --write-golden" }
if ($NoStory) { $userArgs += " --no-story" }
if ($CheckGolden) { $userArgs += " --check-golden" }
$out = cmd /c "`"$Godot`" --headless --path `"$project`" --script res://tests/story_walk_main.gd -- $userArgs 2>&1"
$runExit = $LASTEXITCODE
$out | Where-Object { $_ -match '^(walk|walksum|walkchap|band|bandend|bandact|walkknot|walkvia|walkshort|walkratio|walkgap|walkgapwin|walknews|walkqueue|walkchain|walkmoney|walkfoe|walkfoeweek|walkfoesum|walkkind|walkkindspan|walkplain|walkrepeat|walkrepeatsum|walkday3|walkday3d|walkpin|walkrelay|walkslot|walkslotsum|walkslotneed|walkfrontonly|walkclient|walkclientsum|walkclientneed|firstseen|digest|INFO),|^STORY WALK|^nostory golden|^story golden|ERROR|WARNING' } | ForEach-Object { Write-Output $_ }

$errors = @($out | Where-Object { $_ -match $errorPattern })
$ok = @($out | Where-Object { $_ -match '^STORY WALK OK \d+$' })
$failLine = @($out | Where-Object { $_ -match '^STORY WALK FAIL \((.*)\)$' })

Write-Output ''
if ($failLine.Count -gt 0) {
	$reason = ($failLine[0] -replace '^STORY WALK FAIL \((.*)\)$', '$1')
	Write-Output "RESULT: FAIL ($reason)"
	exit 1
}
$reasons = @()
if ($runExit -ne 0) { $reasons += "exit code $runExit" }
if ($ok.Count -ne 1) { $reasons += 'no "STORY WALK OK" line' }
if ($errors.Count -gt 0) { $reasons += "error lines $($errors.Count)" }
if ($reasons.Count -eq 0) {
	Write-Output "RESULT: OK ($($ok[0]), error lines 0)"
	exit 0
}
Write-Output "RESULT: FAIL ($($reasons -join ', '))"
exit 1
