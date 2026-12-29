# Writes a save that opens a story chapter at that evening's closing, then starts the game on it. (ASCII only: Windows PowerShell 5.1 reads BOM-less files as ANSI.)
# Plan 066 decision 1635, plan 068 (-Chapter 2), plan 068b (-Chapter 3, -Bent), plan 070 (-Chapter 4, -Base), plan 071 (-Chapter 5, -Base, -Retry).
#
#   powershell -ExecutionPolicy Bypass -File tools\play-story-ch1.ps1
#   powershell -ExecutionPolicy Bypass -File tools\play-story-ch1.ps1 -Flags dunned_master,sparred_master    # choose the branch paragraph (chapter 1)
#   powershell -ExecutionPolicy Bypass -File tools\play-story-ch1.ps1 -Chapter 2                              # day-19 morning after chapter 1 is done (reputation 40, 40 jobs done)
#   powershell -ExecutionPolicy Bypass -File tools\play-story-ch1.ps1 -Chapter 3                              # day-32 morning after chapter 2 is done (reputation 40, 67 jobs done)
#   powershell -ExecutionPolicy Bypass -File tools\play-story-ch1.ps1 -Chapter 3 -Bent                        # same, plus story.oath_bent (the bent paragraph; only with -Chapter 3)
#   powershell -ExecutionPolicy Bypass -File tools\play-story-ch1.ps1 -Chapter 4                              # day-45 morning after chapter 3 is done (reputation 40, 94 jobs done); day 46 starts with Nino (Bastiano's duel)
#   powershell -ExecutionPolicy Bypass -File tools\play-story-ch1.ps1 -Chapter 4 -Base                        # same, but chapter 3 ended failed (the base paragraph; only with -Chapter 4 or 5)
#   powershell -ExecutionPolicy Bypass -File tools\play-story-ch1.ps1 -Chapter 5                              # day-59 morning after chapter 4 is done (reputation 40, 121 jobs done); day 60 starts with Anselmo (the edict duel)
#   powershell -ExecutionPolicy Bypass -File tools\play-story-ch1.ps1 -Chapter 5 -Base                        # same, but chapter 4 ended failed (the base paragraph)
#   powershell -ExecutionPolicy Bypass -File tools\play-story-ch1.ps1 -Chapter 5 -Retry                       # chapter 5 already opened and lost once (story.open.edict.60.letgo.1): day 60 shows the asked-again line (only with -Chapter 5)
#   powershell -ExecutionPolicy Bypass -File tools\play-story-ch1.ps1 -Day 20|25|30|37|40|55                  # plan 076c (094 adds 37, 40, 55): the always-done hand's morning of that day, from the 100-day golden's walk (user://bravi_story_d<N>_save.json); not with -Chapter -Bent -Base -Retry -Flags
#   powershell -ExecutionPolicy Bypass -File tools\play-story-ch1.ps1 -Day 40|55 -KnotFail                    # plan 094 decision 2251: same morning without sister_sword_kept (the knot failed; user://bravi_story_d<N>_fail_save.json); not with -Day 37 or without -Day
#   powershell -ExecutionPolicy Bypass -File tools\play-story-ch1.ps1 -Day 61|78|87                          # plan 073 2706: the morning after act 1 closed for that day's hand (61 always, 78 half, 87 fail; 073b 2749), walked with -Shop lasting
#   powershell -ExecutionPolicy Bypass -File tools\play-story-ch1.ps1 -Day 79|114                            # plan 101 2812: the morning of the day chapter 6 opens at closing (79 always, 114 fail; walked one day further to check chapter 6 starts the next day), walked with -Shop lasting
#   powershell -ExecutionPolicy Bypass -File tools\play-story-ch1.ps1 -Day 98|108|117                         # plan 108 2888: shop saves (98 always, 108 always, 117 half; 108 and 117 check chapter 7 purse opens that day), walked with -Shop lasting
#   powershell -ExecutionPolicy Bypass -File tools\play-story-ch1.ps1 -Day 126|136|150|164|165               # plan 113 board S-L-5: five shop saves (hands from SHOP_SAVE_HANDS in tests/story_save.gd), walked with -Shop lasting
#   powershell -ExecutionPolicy Bypass -File tools\play-story-ch1.ps1 -Day 155|220|223|233|262               # plan 131 3200: board S-L-6 saves, walked with -Shop lasting
#   -Day also prints "STORY SAVE LINE <day> guests=<that day's guest count> <id>|<id>|..." (the whole line of that day, built the way the game builds it).
#   powershell -ExecutionPolicy Bypass -File tools\play-story-ch1.ps1 -NoPlay                               # write only, no window
#
# Writes ONLY user://bravi_story_ch1_save.json (-Chapter 1, day 4), user://bravi_story_ch2_save.json (-Chapter 2, day 19) or user://bravi_story_ch3_save.json (-Chapter 3, day 32) user://bravi_story_ch4_save.json (-Chapter 4, day 45) or user://bravi_story_ch5_save.json (-Chapter 5, day 59): separate files.
# -Day writes ONLY user://bravi_story_d20_save.json, _d25_, _d30_, _d37_, _d40_, _d55_, _d61_, _d78_, _d79_, _d87_, _d98_, _d108_, _d114_, _d117_, _d126_, _d136_, _d150_, _d164_ or _d165_ (and _d40_fail_ / _d55_fail_ with -KnotFail; separate files); the story save prints a "STORY SAVE FRONT" line with that day's first three guests.
# A path that is another chapter's file (or another day's) is refused too.
# The real save (user://bravi_save.json) and the playtest save (user://bravi_playtest_save.json) are refused by tests/story_save_main.gd, and the settings file is never touched.
# The game is started with BRAVI_SAVE_PATH pointing at that file; the variable is put back afterwards (like tools/start-playtest.ps1).
# In the game: Continue on the title screen. Decline or take the guests; the chapter opens at that closing. Chapter 1: day 5 starts with Adele. Chapter 2: day 20 starts with Anselmo. Chapter 3: day 33 starts with Serafina. Chapter 5: day 60 starts with Anselmo.
[CmdletBinding()]
param(
	[string[]]$Flags = @(),
	[ValidateSet(1, 2, 3, 4, 5)]
	[int]$Chapter = 1,
	[ValidateSet(20, 25, 30, 37, 40, 55, 61, 78, 79, 87, 98, 108, 114, 117, 126, 136, 150, 155, 164, 165, 220, 223, 233, 249, 250, 262, 279, 280, 310, 338)]
	[int]$Day = 0,
	[switch]$KnotFail,
	[switch]$Bent,
	[switch]$Base,
	[switch]$Retry,
	[switch]$NoPlay,
	[string]$Path = '',
	[string]$Godot
)
if ($PSBoundParameters.ContainsKey('Day')) {
	# -Chapter has a default and a ValidateSet, so only ContainsKey tells whether it was given.
	if ($PSBoundParameters.ContainsKey('Chapter') -or $Bent -or $Base -or $Retry -or $Flags.Count -gt 0) {
		Write-Output "RESULT: FAIL (-Day cannot be combined with -Chapter, -Bent, -Base, -Retry or -Flags; no save written)"
		exit 1
	}
	if ($KnotFail -and @(40, 55) -notcontains $Day) {
		Write-Output "RESULT: FAIL (-KnotFail only goes with -Day 40 or 55; no save written)"
		exit 1
	}
	if (-not $Path) { $Path = if ($KnotFail) { "user://bravi_story_d${Day}_fail_save.json" } else { "user://bravi_story_d${Day}_save.json" } }
}
if ($KnotFail -and -not $PSBoundParameters.ContainsKey('Day')) {
	Write-Output "RESULT: FAIL (-KnotFail only goes with -Day 40 or 55; no save written)"
	exit 1
}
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
if ($PSBoundParameters.ContainsKey('Day')) { $userArgs = "--day=$Day --path=$Path" }
if ($KnotFail) { $userArgs += ' --knotfail' }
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
