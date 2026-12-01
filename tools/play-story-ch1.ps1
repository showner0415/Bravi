# Writes a save that opens a story chapter at that evening's closing, then starts the game on it. (ASCII only: Windows PowerShell 5.1 reads BOM-less files as ANSI.)
# Plan 066 decision 1635, plan 068 (-Chapter 2), plan 068b (-Chapter 3, -Bent), plan 070 (-Chapter 4, -Base), plan 071 (-Chapter 5, -Base, -Retry).
#
#   powershell -ExecutionPolicy Bypass -File tools\play-story-ch1.ps1
#   powershell -ExecutionPolicy Bypass -File tools\play-story-ch1.ps1 -Flags dunned_master,sparred_master    # choose the branch paragraph (chapter 1)
#   powershell -ExecutionPolicy Bypass -File tools\play-story-ch1.ps1 -Chapter 2                              # day-8 morning after chapter 1 is done (reputation 40, 14 jobs done)
#   powershell -ExecutionPolicy Bypass -File tools\play-story-ch1.ps1 -Chapter 3                              # day-10 morning after chapter 2 is done (reputation 40, 17 jobs done)
#   powershell -ExecutionPolicy Bypass -File tools\play-story-ch1.ps1 -Chapter 3 -Bent                        # same, plus story.oath_bent (the bent paragraph; only with -Chapter 3)
#   powershell -ExecutionPolicy Bypass -File tools\play-story-ch1.ps1 -Chapter 4                              # day-13 morning after chapter 3 is done (reputation 40, 4 jobs done since); day 14 starts with Nino (Bastiano's duel)
#   powershell -ExecutionPolicy Bypass -File tools\play-story-ch1.ps1 -Chapter 4 -Base                        # same, but chapter 3 ended failed (the base paragraph; only with -Chapter 4 or 5)
#   powershell -ExecutionPolicy Bypass -File tools\play-story-ch1.ps1 -Chapter 5                              # day-16 morning after chapter 4 is done (reputation 40, 2 jobs done since); day 17 starts with Anselmo (the edict duel)
#   powershell -ExecutionPolicy Bypass -File tools\play-story-ch1.ps1 -Chapter 5 -Base                        # same, but chapter 4 ended failed (the base paragraph)
#   powershell -ExecutionPolicy Bypass -File tools\play-story-ch1.ps1 -Chapter 5 -Retry                       # chapter 5 already opened and lost once (story.open.edict.17.letgo.1): day 17 shows the asked-again line (only with -Chapter 5)
#   powershell -ExecutionPolicy Bypass -File tools\play-story-ch1.ps1 -NoPlay                               # write only, no window
#
# Writes ONLY user://bravi_story_ch1_save.json (-Chapter 1, day 4), user://bravi_story_ch2_save.json (-Chapter 2, day 8) or user://bravi_story_ch3_save.json (-Chapter 3, day 10) user://bravi_story_ch4_save.json (-Chapter 4, day 13) or user://bravi_story_ch5_save.json (-Chapter 5, day 16): separate files.
# A path that is another chapter's file is refused too.
# The real save (user://bravi_save.json) and the playtest save (user://bravi_playtest_save.json) are refused by tests/story_save_main.gd, and the settings file is never touched.
# The game is started with BRAVI_SAVE_PATH pointing at that file; the variable is put back afterwards (like tools/start-playtest.ps1).
# In the game: Continue on the title screen. Decline or take the guests; the chapter opens at that closing. Chapter 1: day 5 starts with Adele. Chapter 2: day 9 starts with Anselmo, day 11 brings Silvio. Chapter 3: day 11 starts with Serafina, day 13 brings Leandro. Chapter 5: day 17 starts with Anselmo.
[CmdletBinding()]
param(
	[string[]]$Flags = @(),
	[ValidateSet(1, 2, 3, 4, 5)]
	[int]$Chapter = 1,
	[switch]$Bent,
	[switch]$Base,
	[switch]$Retry,
	[switch]$NoPlay,
	[string]$Path = '',
	[string]$Godot
)
if (-not $Path) { $Path = "user://bravi_story_ch${Chapter}_save.json" }
$ErrorActionPreference = 'Stop'
. "$PSScriptRoot\..\tests\godot_path.ps1"
$Godot = Find-Godot $Godot
if (-not (Test-Path -LiteralPath $Godot -PathType Leaf)) {
	Write-Output "RESULT: FAIL (Godot not found: $Godot  -- pass -Godot <path> or set GODOT)"
	exit 1
}
$project = Split-Path -Parent $PSScriptRoot
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8

$userArgs = "--chapter=$Chapter --path=$Path"
if ($Bent) { $userArgs += ' --bent' }
if ($Base) { $userArgs += ' --base' }
if ($Retry) { $userArgs += ' --retry' }
$flagText = (($Flags | ForEach-Object { $_ -split ',' }) | Where-Object { $_ }) -join ','
if ($flagText) { $userArgs += " --flags=$flagText" }
$out = cmd /c "`"$Godot`" --headless --path `"$project`" --script res://tests/story_save_main.gd -- $userArgs 2>&1"
$writeExit = $LASTEXITCODE
$out | Where-Object { $_ -match '^STORY SAVE|ERROR' } | ForEach-Object { Write-Output $_ }
$okLine = @($out | Where-Object { $_ -match '^STORY SAVE OK ' })
if ($writeExit -ne 0 -or $okLine.Count -ne 1) {
	Write-Output "RESULT: FAIL (save not written, exit code $writeExit)"
	exit 1
}
if ($NoPlay) {
	Write-Output "RESULT: OK (written, not started)"
	exit 0
}

$originalSave = $env:BRAVI_SAVE_PATH
try {
	$env:BRAVI_SAVE_PATH = $Path
	& "$project\play.ps1" -Godot $Godot
	$code = $LASTEXITCODE
} finally { $env:BRAVI_SAVE_PATH = $originalSave }
exit $code
