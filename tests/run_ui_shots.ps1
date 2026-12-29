# Manuscript UI shots (plan 033 task 7). (ASCII only: Windows PowerShell 5.1 reads BOM-less files as ANSI.)
#
#   powershell -ExecutionPolicy Bypass -File tests/run_ui_shots.ps1 -Shots "$env:TEMP\bravi-033-ui"
#   powershell -ExecutionPolicy Bypass -File tests/run_ui_shots.ps1 -Shots "$env:TEMP\bravi-033-ui-1600" -Resolution 1600x900
#
# Runs tests/ui_shots.tscn: five shots that pair with the 025 sample (pair-*), eleven more, six pause/quit shots and two controls shots and one display shot and three practice-screen shots and three spar-commission shots and two court/noble counter shots and five pair/after counter shots and one hat duel shot and three hold/rival/dun counter shots and two hold duel shots and two washer shots (one counter, one hold duel) (63 shots; plan 056 added four counter shots and one practice-card shot, plan 057 six counter shots, plan R03 added six injury shots, plan R03c added four ward shots, plan 058c one boar-drive counter shot, plan R03d added five closing shots: result-new, shop-locked, result-done, shop-done, shop-six, plan R03b added six tale shots: counter-tale-first, closing-tale-waiting, counter-tale-return, counter-tale-putoff, counter-tale-lastday, closing-tale-full, plan R03e added one tale shot: counter-tale-once; counter-tale-putoff is now day 5 with the closing note, plan 059 added three week-2 counter shots: counter-week2-day08, counter-week2-day12, counter-week2-day14, plan 063 added five help-page shots: help-posture, help-range, help-read, help-work, help-shop) (88 shots in all).
# Plan 065a added ten story shots (appended at the end of the list): counter-story-prologue, -resume, -key, -putoff, -side, title-story, closing-story-progress, -wait, -open, -end (98 shots in all). Plan 066 added ten real chapter-1 shots: counter-ch1-prologue, -resume, -key-long, -key-other, closing-ch1-progress, -open, -kept, -failed, -declined, title-ch1 (108 shots in all).
# Plan 068 added eight real chapter-2 shots: counter-ch2-key, counter-ch2-side, closing-ch2-progress, -open, -kept, -failed, -declined, title-ch2 (116 shots in all).
# Plan 069 added one practice-screen shot: select-bastiano (117 shots in all).
# Plan 068b added nine real chapter-3 shots: counter-ch3-key, -bent, -side, closing-ch3-progress, -open, -kept, -failed, -declined, title-ch3 (126 shots in all).
# Plan 070 added nine real chapter-4 shots: counter-ch4-page, -base, -side, closing-ch4-progress, -open, -kept, -failed, -declined, title-ch4 (135 shots in all).
# Plan 071 added eleven real chapter-5 shots: counter-ch5-letgo, -base, -retry1, -retry2, closing-ch5-progress, -open, -retry, -kept, -failed, -declined, title-ch5 (146 shots in all).
# Plan 075 C4 added one closing shot: closing-story-knots (147 shots in all).
# Plan 077 C3 added one closing shot: closing-story-news (148 shots in all).
# Plan 078 C3 added one practice-screen shot: select-rosanna (149 shots in all; not a story shot, so no storyfit/wearhit line).
# Plan 082 C3 added one practice-screen shot: select-ferruccio (150 shots in all; not a story shot, so no storyfit/wearhit line).
# Plan 084 C4 added one practice-screen shot: select-marzia (151 shots in all; not a story shot, so no storyfit/wearhit line).
# Plan 086 C4 added one practice-screen shot: select-ugo (152 shots in all; not a story shot, so no storyfit/wearhit line).
# Plan U01 C2 added four shots: counter-pages-first, -mid, -longest, settings-reading (156 shots in all; the counter-pages-* are judged by counterfit like every counter-* shot, but as the paged bubble: 830 x 200..440, text bottom <= 70 + height - 16 - U01b 6020).
# Plan 088 added two closing shots with cameo lines: closing-ch2-cameo, closing-ch5-cameo (158 shots in all).
# Plan 072 C2 added five shots: counter-interlude-kept, -failed, -dismissed, closing-interlude-kept, title-interlude (163 shots in all; the first two are judged by storyfit as prologue shots, with a sign-top column).
# Plan 100 C4 added one practice-screen shot: select-zanobi (164 shots in all; not a story shot, so no storyfit/wearhit line).
# Plan 101 C4 added three real chapter-6 shots: counter-ch6-key, closing-ch6-open, closing-ch6-kept (167 shots in all).
# Plan 104 C4 added one practice-screen shot: select-diamante (168 shots in all; not a story shot, so no storyfit/wearhit line).
# Plan 105 C4 added three real chapter-7 shots: counter-ch7-key, closing-ch7-open, closing-ch7-kept (171 shots in all).
# Plan 109 C4 added one practice-screen shot: select-lamberto (172 shots in all; not a story shot, so no storyfit/wearhit line).
# Plan 114 C2 added one practice-screen shot: select-vincenza (180 shots in all; not a story shot, so no storyfit/wearhit line).
# Plan 110 C4 added three real chapter-8 shots: counter-ch8-key, closing-ch8-open, closing-ch8-kept (175 shots in all).
# Plan 115 C2 added three real chapter-9 shots: counter-ch9-key, closing-ch9-open, closing-ch9-kept (183 shots in all).
# Plan 118 C2 added three real chapter-10 shots: counter-ch10-key, closing-ch10-open, closing-ch10-kept (192 shots in all).
# Plan 129 C2 added six shots: counter-ch11-key, counter-ch11-retry1, closing-ch11-open, closing-ch11-kept, counter-interlude2-kept, closing-interlude2-kept (198 shots in all; the act-2 interlude counter shot is judged by storyfit as a prologue shot).
# Plan 200 C4 added one counter shot: counter-ending-lines (209 shots in all; not a storyfit shot - it prints six endingfit lines that are counted and checked for integers, not judged for fit).
# Plan 202 C2 added one practice-screen shot: select-gemma (210 shots in all; not a story shot, so no storyfit/wearhit line).
# Plan 206 C2 added one practice-screen shot: select-chimenti (214 shots in all; not a story shot, so no storyfit/wearhit line).
# Plan 207 C2 added three real chapter-13 shots: counter-ch13-key, closing-ch13-open, closing-ch13-kept (217 shots in all).
# Judges the run: exit code 0, one "UI SHOTS OK 148" line, no ERROR lines, 148 "size," lines all equal to the
# resolution (1280x720 without -Resolution). "state," lines say how each scene was posed; they are not judged.
#
# Plan 062: the shot waits for tweens and the client's place (a "settle,<shot>,timeout" line fails the run), and two fit judgments run:
# "helpfit," (six lines, one per help page shot: text inside the panel, panel bottom <= HELP_RECT bottom and above the close button, panel right <= HELP_RECT right) and "counterfit," (one line per counter-scene shot:
# bubble 830x440, bubble text bottom <= 494, no overlap among the lines under the bubble, far edge <= 1280x720; "nopanel" fails). Neither is judged with -Resolution.
# $knownFit lists "<shot>:<helpfit|counterfit>" pairs that overflow today and are reported to the user (never loosen the judgments to pass).
# -Baseline <folder> (with -Shots): after shooting, prints "hash,<shot>,same|diff|new|gone" per PNG against that folder and a "HASH SAME a DIFF b NEW c GONE d" line. A report only, never in RESULT.
# -CompareOnly -Baseline <folderA> -Shots <folderB>: no Godot, only the hash report and "COMPARE: OK (SAME a DIFF b NEW c GONE d)" (exit 0 even with diffs; exit 1 on "COMPARE: FAIL (...)").
#
# -Filter <fragment,...> (Q01): shoot only the shots whose name contains a fragment, plus the shots they continue from (PREREQ in ui_shots.gd). The count judged is the "ui-only,<n>,<names>" line; named judgments run only for shots that ran.
#
# Godot path: -Godot argument, else the GODOT environment variable, else the candidates in tests/godot_path.ps1.
param(
	# verify.ps1 imports once and passes this.
	[switch]$SkipImport,
	[string]$Godot,
	[string]$Shots,
	[string]$Resolution = '',
	[string]$Baseline = '',
	[switch]$CompareOnly,
	# Comma list of shot-name fragments (Q01): shoot only the shots whose name contains one (plus the shots they continue from). Judgments that name a shot run only for shots that ran.
	[string[]]$Filter = @(),
	# Q02f D2: separate Godot log per parallel run (empty = the command is unchanged)
	[string]$LogFile = ''
)

# Prints a hash line per PNG (Baseline = old, New = new) and returns the four counts.
function Compare-ShotFolders([string]$Old, [string]$New) {
	$oldMap = @{}
	$newMap = @{}
	foreach ($f in @(Get-ChildItem -LiteralPath $Old -Filter '*.png' -File)) { $oldMap[$f.Name] = (Get-FileHash -LiteralPath $f.FullName -Algorithm SHA256).Hash }
	foreach ($f in @(Get-ChildItem -LiteralPath $New -Filter '*.png' -File)) { $newMap[$f.Name] = (Get-FileHash -LiteralPath $f.FullName -Algorithm SHA256).Hash }
	$counts = @{ same = 0; diff = 0; new = 0; gone = 0 }
	foreach ($name in (@($oldMap.Keys) + @($newMap.Keys) | Sort-Object -Unique)) {
		if ($oldMap.ContainsKey($name) -and $newMap.ContainsKey($name)) { $kind = if ($oldMap[$name] -eq $newMap[$name]) { 'same' } else { 'diff' } }
		elseif ($newMap.ContainsKey($name)) { $kind = 'new' }
		else { $kind = 'gone' }
		$counts[$kind]++
		Write-Output ("hash,{0},{1}" -f [System.IO.Path]::GetFileNameWithoutExtension($name), $kind)
	}
	Write-Output "HASH SAME $($counts['same']) DIFF $($counts['diff']) NEW $($counts['new']) GONE $($counts['gone'])"
	return $counts
}

# -CompareOnly branches off before Godot is looked up or imported.
if ($CompareOnly) {
	$why = @()
	if (-not $Shots) { $why += '-Shots missing' } elseif (-not (Test-Path -LiteralPath $Shots -PathType Container)) { $why += "folder not found: $Shots" }
	if (-not $Baseline) { $why += '-Baseline missing' } elseif (-not (Test-Path -LiteralPath $Baseline -PathType Container)) { $why += "folder not found: $Baseline" }
	if ($why.Count -gt 0) {
		Write-Output "COMPARE: FAIL ($($why -join ', '))"
		exit 1
	}
	$res = @(Compare-ShotFolders $Baseline $Shots)
	$res | Where-Object { $_ -is [string] } | ForEach-Object { Write-Output $_ }
	$c = $res | Where-Object { $_ -is [hashtable] } | Select-Object -First 1
	Write-Output "COMPARE: OK (SAME $($c['same']) DIFF $($c['diff']) NEW $($c['new']) GONE $($c['gone']))"
	exit 0
}

. "$PSScriptRoot\godot_path.ps1"
$Godot = Find-Godot $Godot
if (-not (Test-Path -LiteralPath $Godot -PathType Leaf)) {
	Write-Output "RESULT: FAIL (Godot not found: $Godot  -- pass -Godot <path> or set GODOT)"
	exit 1
}

$project = Split-Path -Parent $PSScriptRoot
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
$errorPattern = '^\s*(USER |)(SCRIPT |SHADER |)ERROR'
$count = 217

# The first import may log errors while the project theme reads fonts that are not imported yet: import twice, judge the second.
if (-not $SkipImport) { cmd /c "`"$Godot`" --headless --path `"$project`" --import 2>&1" | Out-Null }
$import = @()
$importExit = 0
if (-not $SkipImport) {
	$import = cmd /c "`"$Godot`" --headless --path `"$project`" --import 2>&1"
	$importExit = $LASTEXITCODE
}
$importErrors = @($import | Where-Object { $_ -match $errorPattern })
if ($importExit -ne 0 -or $importErrors.Count -gt 0) {
	$importErrors | ForEach-Object { Write-Output $_ }
	Write-Output "RESULT: FAIL (import step: exit code $importExit, error lines $($importErrors.Count))"
	exit 1
}

$resArg = if ($Resolution) { "--resolution $Resolution" } else { '' }
$wantSize = if ($Resolution) { $Resolution } else { '1280x720' }
$filterList = @($Filter | ForEach-Object { $_ -split ',' } | ForEach-Object { $_.Trim() } | Where-Object { $_ -ne '' })
$logArg = ''
if ($LogFile -ne '') { $logArg = " --log-file `"$LogFile`"" }
$onlyArg = ''
if ($filterList.Count -gt 0) { $onlyArg = " `"--only=$($filterList -join ',')`"" }
if ($Shots) {
	New-Item -ItemType Directory -Force -Path $Shots | Out-Null
	$out = cmd /c "`"$Godot`" --path `"$project`"$logArg $resArg res://tests/ui_shots.tscn --quit-after 20000 -- `"--shots=$Shots`"$onlyArg 2>&1"
} else {
	$userArgs = ''
	if ($onlyArg -ne '') { $userArgs = " --$onlyArg" }
	$out = cmd /c "`"$Godot`" --headless --path `"$project`"$logArg res://tests/ui_shots.tscn --quit-after 20000$userArgs 2>&1"
}
$runExit = $LASTEXITCODE
$out | ForEach-Object { Write-Output $_ }

# Q01: with -Filter the count is the "ui-only,<n>,<names>" line (the kept shots, prerequisites included). Without it nothing changes.
$onlyShots = $null
if ($filterList.Count -gt 0) {
	$onlyLine = @($out | Where-Object { $_ -match '^ui-only,' })
	if ($onlyLine.Count -ne 1 -or [int](($onlyLine[0] -split ',')[1]) -eq 0) {
		Write-Output ''
		Write-Output "RESULT: FAIL (no shot matched -Filter $($filterList -join ','))"
		exit 1
	}
	$onlyParts = $onlyLine[0] -split ',', 3
	$count = [int]$onlyParts[1]
	$onlyShots = @($onlyParts[2] -split ';')
}
function Want([string]$name) { return ($null -eq $onlyShots) -or ($onlyShots -contains $name) }

$errors = @($out | Where-Object { $_ -match $errorPattern })
$warnings = @($out | Where-Object { $_ -match '^\s*WARNING:' })
$ok = @($out | Where-Object { $_ -match "^UI SHOTS OK $count`$" })
$sizes = @($out | Where-Object { $_ -match '^size,' })
$badSize = @($sizes | Where-Object { ($_ -split ',')[2] -ne $wantSize })

$reasons = @()
if ($runExit -ne 0) { $reasons += "exit code $runExit" }
if ($ok.Count -ne 1) { $reasons += "no `"UI SHOTS OK $count`" line" }
if ($errors.Count -gt 0) { $reasons += "error lines $($errors.Count)" }
if ($sizes.Count -ne $count -or $badSize.Count -gt 0) { $reasons += "size lines $($sizes.Count), not $wantSize $($badSize.Count)" }

# Plan 037 task 0b: the practice grid must fit 1280x720 (right edge <= 1248, help text bottom <= 720). Not judged with -Resolution.
$fit = @($out | Where-Object { $_ -match '^fit,select,' })
$fitNote = 'fit none'
if ($fit.Count -eq 1) {
	$fitParts = $fit[0] -split ','
	$fitX = [int]$fitParts[2]
	$fitY = [int]$fitParts[3]
	$fitNote = "fit select ${fitX}x${fitY}"
	if (-not $Resolution -and ($fitX -gt 1248 -or $fitY -gt 720)) { $reasons += "fit select ${fitX}x${fitY} (limit 1248x720)" }
} elseif (-not $Resolution -and (Want 'select')) {
	$reasons += "fit,select lines $($fit.Count), not 1"
}

# Plan R02b: the practice shot has the "SlashDrill" button and every button and label ends inside 1280x720 ("practice,select,<slash>,<x>,<y>").
$practice = @($out | Where-Object { $_ -match "^practice,select," })
if (-not $Resolution -and (Want 'select')) {
	if ($practice.Count -ne 1) { $reasons += "practice,select lines $($practice.Count), not 1" }
	else {
		$pp = $practice[0] -split ","
		if ($pp[2] -ne "1") { $reasons += "practice,select lacks the slash button ($($practice[0]))" }
		if ([int]$pp[3] -gt 1280 -or [int]$pp[4] -gt 720) { $reasons += "practice,select edge $($pp[3])x$($pp[4]) (limit 1280x720)" }
	}
}

# Plan 040b task 7: "many,select-many,<x>,<y>,<button rows>,<opponent rows>,<commission rows>" stays inside 1280x720 with at most 2 button rows and 5 list rows.
$many = @($out | Where-Object { $_ -match '^many,select-many,' })
if (-not $Resolution -and (Want 'select-many')) {
	if ($many.Count -ne 1) { $reasons += "many,select-many lines $($many.Count), not 1" }
	else {
		$mp = $many[0] -split ','
		if ([int]$mp[2] -gt 1280 -or [int]$mp[3] -gt 720) { $reasons += "many select-many edge $($mp[2])x$($mp[3]) (limit 1280x720)" }
		if ([int]$mp[4] -gt 2) { $reasons += "many select-many button rows $($mp[4]) (limit 2)" }
		if ([int]$mp[5] -gt 5 -or [int]$mp[6] -gt 5) { $reasons += "many select-many list rows $($mp[5])/$($mp[6]) (limit 5)" }
	}
}

# Plan 040b task 7: "story,select-story,<placed lines>,<box lines>,<content height>,<box height>,<box width>,<STORY_WIDTH>": the longest real story fits without scrolling and the counting width is not wider than the box.
$story = @($out | Where-Object { $_ -match '^story,select-story,' })
if (-not $Resolution -and (Want 'select-story')) {
	if ($story.Count -ne 1) { $reasons += "story,select-story lines $($story.Count), not 1" }
	else {
		$sp = $story[0] -split ','
		if ([int]$sp[2] -gt [int]$sp[3]) { $reasons += "story placed lines $($sp[2]) > box lines $($sp[3])" }
		if ([int]$sp[4] -gt [int]$sp[5]) { $reasons += "story content height $($sp[4]) > box height $($sp[5])" }
		if ([int]$sp[7] -gt [int]$sp[6]) { $reasons += "story STORY_WIDTH $($sp[7]) > box width $($sp[6])" }
	}
}

# Plan S02 task 7: in the six new pause/quit shots no worn-edge cut may touch a label or button ("wearhit,<shot>,<n>"). Other shots are only listed.
$helpShots = @('help', 'help-posture', 'help-range', 'help-read', 'help-work', 'help-shop')
$s02Shots = @('help', 'help-posture', 'help-range', 'help-read', 'help-work', 'help-shop', 'pause-practice', 'pause-day', 'pause-settings', 'quit-confirm', 'menu-counter', 'pause-hold', 'settings-controls', 'settings-controls-empty', 'settings-display')
$helpShots = @($helpShots | Where-Object { Want $_ })
$s02Shots = @($s02Shots | Where-Object { Want $_ })
foreach ($s02 in $s02Shots) {
	$hit = @($out | Where-Object { $_ -match "^wearhit,$s02," })
	if ($hit.Count -ne 1) { $reasons += "wearhit,$s02 lines $($hit.Count), not 1"; continue }
	if ([int](($hit[0] -split ',')[2]) -ne 0) { $reasons += "wearhit $s02 $(($hit[0] -split ',')[2]) (must be 0)" }
}

# Plan R03c task 5 / R03d task 4: "shop,<shot>,<bottom y>,<buy buttons>,<disabled buy buttons>" for each shop-page shot (exactly one line per shot). Not judged with -Resolution.
# ward: bottom <= 584, 17 buttons. locked: bottom <= 584, 17 buttons, at least 5 disabled. six: bottom <= 584, 18 buttons. done: bottom <= 584, 17 buttons, 16+ disabled. tab-apprentice: the drill stays locked.
# Plan 108 (4 act-2 items, locked without the act-2 flag): +4 buttons and +4 disabled over the old values. act2-gear / act2-apprentice: 17 buttons, 3+ disabled.
$shopRules = @(
	@{ name = 'closing-shop-ward'; buttons = 17; minOff = 4 },
	@{ name = 'closing-shop-locked'; buttons = 17; minOff = 5 },
	@{ name = 'closing-shop-six'; buttons = 18; minOff = 4 },
	@{ name = 'closing-shop-done'; buttons = 17; minOff = 16 },  # 하루치 꽃은 폐점에 들어설 때 빠져 다시 살 수 있다(결정 2667)
	@{ name = 'closing-shop-tab-gear'; buttons = 17; minOff = 4 },
	@{ name = 'closing-shop-tab-training'; buttons = 17; minOff = 4 },
	@{ name = 'closing-shop-tab-interior'; buttons = 17; minOff = 4 },
	@{ name = 'closing-shop-tab-apprentice'; buttons = 17; minOff = 5 },
	@{ name = 'closing-shop-act2-gear'; buttons = 17; minOff = 3 },
	@{ name = 'closing-shop-act2-apprentice'; buttons = 17; minOff = 3 }
)
$shopRules = @($shopRules | Where-Object { Want $_.name })
if (-not $Resolution) {
	foreach ($rule in $shopRules) {
		$shopLine = @($out | Where-Object { $_ -match "^shop,$($rule.name)," })
		if ($shopLine.Count -ne 1) { $reasons += "shop,$($rule.name) lines $($shopLine.Count), not 1"; continue }
		$shp = $shopLine[0] -split ','
		if ([int]$shp[2] -gt 584) { $reasons += "$($rule.name) shop panel bottom $($shp[2]) (limit 584)" }
		if ([int]$shp[3] -ne $rule.buttons) { $reasons += "$($rule.name) buy buttons $($shp[3]), not $($rule.buttons)" }
		if ([int]$shp[4] -lt $rule.minOff) { $reasons += "$($rule.name) disabled buy buttons $($shp[4]) (need >= $($rule.minOff))" }
	}
}

# Plan R03b task 5: "book,<shot>,<text bottom y>,<book panel bottom y>" for closing-tale-full (exactly one line). In the longest closing (three results, a declined guest,
# missed guests, returning guests) every label of the book panel stays above the panel bottom, and the panel has not grown past its set place (BOOK_RECT bottom 584). Not judged with -Resolution.
foreach ($bookShot in @('closing-tale-full', 'closing-result-apprentice-full', 'closing-result-apprentice-pair')) {
	if (-not $Resolution -and (Want $bookShot)) {
		$bookLine = @($out | Where-Object { $_ -match "^book,$bookShot," })
		if ($bookLine.Count -ne 1) { $reasons += "book,$bookShot lines $($bookLine.Count), not 1" }
		else {
			$bk = $bookLine[0] -split ','
			if ([int]$bk[2] -gt [int]$bk[3]) { $reasons += "$bookShot book text bottom $($bk[2]) > panel bottom $($bk[3])" }
			if ([int]$bk[3] -gt 584) { $reasons += "$bookShot book panel bottom $($bk[3]) (limit 584)" }
		}
	}
}

# Plan R03d task 4: in the eight closing shots no worn-edge cut may touch a label or button ("wearhit,<shot>,<n>").
$r03dShots = @('pair-closing', 'closing-injury', 'closing-shop-ward', 'closing-result-new', 'closing-shop-locked', 'closing-result-done', 'closing-shop-done', 'closing-shop-six', 'closing-shop-tab-gear', 'closing-shop-tab-training', 'closing-shop-tab-interior', 'closing-result-daily-only')
$r03dShots = @($r03dShots | Where-Object { Want $_ })
foreach ($r03d in $r03dShots) {
	$hit = @($out | Where-Object { $_ -match "^wearhit,$r03d," })
	if ($hit.Count -ne 1) { $reasons += "wearhit,$r03d lines $($hit.Count), not 1"; continue }
	if ([int](($hit[0] -split ',')[2]) -ne 0) { $reasons += "wearhit $r03d $(($hit[0] -split ',')[2]) (must be 0)" }
}

# Plan 065a / 066: in the ten new story shots and the ten real chapter-1 shots (counter-ch1-*, closing-ch1-*, title-ch1) no worn-edge cut may touch a label or button (ProloguePanel and StoryPanel are big panels that can wear).
$storyShots = @('counter-story-prologue', 'counter-story-resume', 'counter-story-key', 'counter-story-putoff', 'counter-story-side', 'title-story', 'closing-story-progress', 'closing-story-wait', 'closing-story-open', 'closing-story-end',
	'counter-ch1-prologue', 'counter-ch1-resume', 'counter-ch1-key-long', 'counter-ch1-key-other', 'closing-ch1-progress', 'closing-ch1-open', 'closing-ch1-kept', 'closing-ch1-failed', 'closing-ch1-declined', 'title-ch1',
	'counter-ch2-key', 'counter-ch2-side', 'closing-ch2-progress', 'closing-ch2-open', 'closing-ch2-kept', 'closing-ch2-failed', 'closing-ch2-declined', 'title-ch2', 'closing-ch2-cameo',
	'counter-ch3-key', 'counter-ch3-bent', 'counter-ch3-side', 'closing-ch3-progress', 'closing-ch3-open', 'closing-ch3-kept', 'closing-ch3-failed', 'closing-ch3-declined', 'title-ch3',
	'counter-ch4-page', 'counter-ch4-base', 'counter-ch4-side', 'closing-ch4-progress', 'closing-ch4-open', 'closing-ch4-kept', 'closing-ch4-failed', 'closing-ch4-declined', 'title-ch4',
	'counter-ch5-letgo', 'counter-ch5-base', 'counter-ch5-retry1', 'counter-ch5-retry2', 'closing-ch5-progress', 'closing-ch5-open', 'closing-ch5-retry', 'closing-ch5-kept', 'closing-ch5-failed', 'closing-ch5-declined', 'title-ch5', 'closing-ch5-cameo',
	'counter-ch6-key', 'closing-ch6-open', 'closing-ch6-kept',
	'counter-ch7-key', 'closing-ch7-open', 'closing-ch7-kept',
	'counter-ch8-key', 'closing-ch8-open', 'closing-ch8-kept',
	'counter-ch9-key', 'closing-ch9-open', 'closing-ch9-kept',
	'counter-ch10-key', 'closing-ch10-open', 'closing-ch10-kept',
	'counter-ch11-key', 'counter-ch11-retry1', 'closing-ch11-open', 'closing-ch11-kept',
	'counter-ch12-key', 'closing-ch12-open', 'closing-ch12-kept',
	'counter-ch13-key', 'closing-ch13-open', 'closing-ch13-kept',
	'closing-story-knots', 'closing-story-news')
$storyShots = @($storyShots | Where-Object { Want $_ })
foreach ($storyShot in $storyShots) {
	$hit = @($out | Where-Object { $_ -match "^wearhit,$storyShot," })
	if ($hit.Count -ne 1) { $reasons += "wearhit,$storyShot lines $($hit.Count), not 1"; continue }
	if ([int](($hit[0] -split ',')[2]) -ne 0) { $reasons += "wearhit $storyShot $(($hit[0] -split ',')[2]) (must be 0)" }
}

# Plan S04 task 4: the run must be window-locked and must never have touched the real window ("display,<locked 1/0>,<window_calls>").
$displayLine = @($out | Where-Object { $_ -match '^display,' })
if ($displayLine.Count -ne 1 -or $displayLine[0] -ne 'display,1,0') { $reasons += "display line not exactly one 'display,1,0' ($($displayLine -join ' | '))" }

# Plan 062 D2: a shot that was taken before its tweens / client place settled.
$settle = @($out | Where-Object { $_ -match '^settle,' })
if ($settle.Count -gt 0) { $reasons += "settle timeout lines $($settle.Count) ($($settle -join ' | '))" }

# Plan 062 D4: overflow judgments. Known overflows go here as "<shot>:helpfit" / "<shot>:counterfit" (empty on purpose; the main session asks the user, never loosen the judgments).
$knownFit = @()
$helpFitNote = 'helpfit not judged'
$counterFitNote = 'counterfit not judged'
$storyFitNote = 'storyfit not judged'
if (-not $Resolution) {
	# Plan 063: one helpfit line per help page shot (the first page is "help"). Fields: shot, text bottom, column bottom, panel bottom, button top, gap, HELP_RECT bottom, panel right, HELP_RECT right.
	$helpFit = @($out | Where-Object { $_ -match '^helpfit,' })
	if ($helpFit.Count -ne $helpShots.Count) { $reasons += "helpfit lines $($helpFit.Count), not $($helpShots.Count)" }
	$helpGaps = @()
	foreach ($helpShot in $helpShots) {
		$helpLine = @($helpFit | Where-Object { $_ -match "^helpfit,$helpShot," })
		if ($helpLine.Count -ne 1) { $reasons += "helpfit,$helpShot lines $($helpLine.Count), not 1"; continue }
		$hp = $helpLine[0] -split ','
		if ($hp.Count -lt 10) { $reasons += "helpfit,$helpShot line unreadable ($($helpLine[0]))"; continue }
		$helpGaps += [int]$hp[6]
		if ($knownFit -contains "${helpShot}:helpfit") { continue }
		if ([int]$hp[2] -gt [int]$hp[3]) { $reasons += "helpfit $helpShot text bottom $($hp[2]) > column bottom $($hp[3])" }
		if ([int]$hp[4] -gt [int]$hp[7]) { $reasons += "helpfit $helpShot panel bottom $($hp[4]) > HELP_RECT bottom $($hp[7])" }
		if ([int]$hp[4] -gt [int]$hp[5]) { $reasons += "helpfit $helpShot panel bottom $($hp[4]) > close button top $($hp[5])" }
		if ([int]$hp[8] -gt [int]$hp[9]) { $reasons += "helpfit $helpShot panel right $($hp[8]) > HELP_RECT right $($hp[9])" }
	}
	$helpFitNote = "helpfit $($helpFit.Count) lines, narrowest gap $(if ($helpGaps.Count -gt 0) { ($helpGaps | Measure-Object -Minimum).Minimum } else { 'none' })"

	$counterShots = @($out | Where-Object { $_ -match '^state,' } | ForEach-Object { ($_ -split ',')[1] } |
		Where-Object { $_ -like 'counter-*' -or $_ -in @('pair-counter', 'menu-counter', 'quit-confirm') })
	$counterFit = @($out | Where-Object { $_ -match '^counterfit,' })
	if ($counterFit.Count -ne $counterShots.Count) { $reasons += "counterfit lines $($counterFit.Count), not $($counterShots.Count) (counter-scene state lines)" }
	$gaps = @()
	foreach ($line in $counterFit) {
		$cp = $line -split ','
		$name = $cp[1]
		if ($cp[2] -eq 'nopanel') { $reasons += "counterfit $name nopanel"; continue }
		if ($cp.Count -lt 9) { $reasons += "counterfit $name unreadable"; continue }
		$gaps += [int]$cp[6]
		if ($knownFit -contains "${name}:counterfit") { continue }
		if ($name -like 'counter-pages-*') {
			if ([int]$cp[2] -ne 830 -or [int]$cp[3] -lt 200 -or [int]$cp[3] -gt 440) { $reasons += "counterfit $name bubble $($cp[2])x$($cp[3]) (set 830x200..440)" }
			if ([int]$cp[4] -gt 70 + [int]$cp[3] - 16) { $reasons += "counterfit $name bubble text bottom $($cp[4]) (limit $(70 + [int]$cp[3] - 16))" }
		} else {
			if ([int]$cp[2] -ne 830 -or [int]$cp[3] -ne 440) { $reasons += "counterfit $name bubble $($cp[2])x$($cp[3]) (set 830x440)" }
			if ([int]$cp[4] -gt 494) { $reasons += "counterfit $name bubble text bottom $($cp[4]) (limit 494)" }
		}
		if ([int]$cp[5] -gt 0) { $reasons += "counterfit $name lower-line overlaps $($cp[5])" }
		# plan 200: overflow is what counter-ending-lines measures (8 lines on purpose), so only its far-edge check is skipped; every other column is still judged.
		if ([int]$cp[7] -gt 1280 -or ([int]$cp[8] -gt 720 -and $name -ne 'counter-ending-lines')) { $reasons += "counterfit $name far edge $($cp[7])x$($cp[8]) (limit 1280x720)" }
	}
	$counterFitNote = "counterfit $($counterFit.Count) lines, narrowest gap $(if ($gaps.Count -gt 0) { ($gaps | Measure-Object -Minimum).Minimum } else { 'none' })"

	# Plan 065a / 066: fifteen storyfit lines (seven test-chapter shots + eight real chapter-1 shots). prologue: storyfit,<shot>,prologue,<panel left>,<top>,<right>,<bottom>,<text bottom>,<go button top>,<scabbard overlap area>,<sign bottom>,<text right>.
	# closing: storyfit,<shot>,closing,<StoryPanel left>,<right>,<bottom>,<text bottom>,<BookPanel right>,<text right>. title: storyfit,title-story,title,<SaveInfo text width>,<text bottom>,<NewGame top>.
	$storyFit = @($out | Where-Object { $_ -match '^storyfit,' })
	$storyKinds = @{
		'counter-story-prologue' = 'prologue'; 'counter-story-resume' = 'prologue'
		'closing-story-progress' = 'closing'; 'closing-story-wait' = 'closing'; 'closing-story-open' = 'closing'; 'closing-story-end' = 'closing'
		'title-story' = 'title'
		'counter-ch1-prologue' = 'prologue'; 'counter-ch1-resume' = 'prologue'
		'closing-ch1-progress' = 'closing'; 'closing-ch1-open' = 'closing'; 'closing-ch1-kept' = 'closing'; 'closing-ch1-failed' = 'closing'; 'closing-ch1-declined' = 'closing'
		'title-ch1' = 'title'
		'closing-ch2-progress' = 'closing'; 'closing-ch2-open' = 'closing'; 'closing-ch2-kept' = 'closing'; 'closing-ch2-failed' = 'closing'; 'closing-ch2-declined' = 'closing'; 'closing-ch2-cameo' = 'closing'
		'title-ch2' = 'title'
		'closing-ch3-progress' = 'closing'; 'closing-ch3-open' = 'closing'; 'closing-ch3-kept' = 'closing'; 'closing-ch3-failed' = 'closing'; 'closing-ch3-declined' = 'closing'
		'title-ch3' = 'title'
		'closing-ch4-progress' = 'closing'; 'closing-ch4-open' = 'closing'; 'closing-ch4-kept' = 'closing'; 'closing-ch4-failed' = 'closing'; 'closing-ch4-declined' = 'closing'
		'title-ch4' = 'title'
		'closing-ch5-progress' = 'closing'; 'closing-ch5-open' = 'closing'; 'closing-ch5-retry' = 'closing'; 'closing-ch5-kept' = 'closing'; 'closing-ch5-failed' = 'closing'; 'closing-ch5-declined' = 'closing'; 'closing-ch5-cameo' = 'closing'
		'title-ch5' = 'title'
		'closing-ch6-open' = 'closing'; 'closing-ch6-kept' = 'closing'
		'closing-ch7-open' = 'closing'; 'closing-ch7-kept' = 'closing'
		'closing-ch8-open' = 'closing'; 'closing-ch8-kept' = 'closing'
		'closing-ch9-open' = 'closing'; 'closing-ch9-kept' = 'closing'
		'closing-ch10-open' = 'closing'; 'closing-ch10-kept' = 'closing'
		'closing-ch11-open' = 'closing'; 'closing-ch11-kept' = 'closing'; 'counter-interlude2-kept' = 'prologue'
		'closing-ch12-open' = 'closing'; 'closing-ch12-kept' = 'closing'
		'closing-ch13-open' = 'closing'; 'closing-ch13-kept' = 'closing'
		'closing-story-knots' = 'closing'
		'closing-story-news' = 'closing'; 'counter-interlude-kept' = 'prologue'; 'counter-interlude-failed' = 'prologue'
	}
	foreach ($storyKey in @($storyKinds.Keys)) { if (-not (Want $storyKey)) { $storyKinds.Remove($storyKey) } }
	if ($storyFit.Count -ne $storyKinds.Count) { $reasons += "storyfit lines $($storyFit.Count), not $($storyKinds.Count)" }
	foreach ($storyShot in ($storyKinds.Keys | Sort-Object)) {
		$kind = $storyKinds[$storyShot]
		$storyLine = @($storyFit | Where-Object { $_ -match "^storyfit,$storyShot," })
		if ($storyLine.Count -ne 1) { $reasons += "storyfit,$storyShot lines $($storyLine.Count), not 1"; continue }
		if ($knownFit -contains "${storyShot}:storyfit") { continue }
		$sp = $storyLine[0] -split ','
		$need = @{ prologue = 13; closing = 9; title = 6 }[$kind]
		if ($sp[2] -ne $kind -or $sp.Count -lt $need) { $reasons += "storyfit $storyShot unreadable ($($storyLine[0]))"; continue }
		if ($kind -eq 'prologue') {
			if ([int]$sp[3] -lt 0 -or [int]$sp[4] -lt 0 -or [int]$sp[5] -gt 1280 -or [int]$sp[6] -gt 720) { $reasons += "storyfit $storyShot panel $($sp[3]),$($sp[4])-$($sp[5]),$($sp[6]) outside 1280x720" }
			if ([int]$sp[7] -gt [int]$sp[8] - 8) { $reasons += "storyfit $storyShot text bottom $($sp[7]) > button top $($sp[8]) - 8" }
			if ([int]$sp[9] -gt 0) { $reasons += "storyfit $storyShot text overlaps the scabbard slot (area $($sp[9]))" }
			if ([int]$sp[11] -gt [int]$sp[5] - 8) { $reasons += "storyfit $storyShot text right $($sp[11]) > panel right $($sp[5]) - 8" }
				if ([int]$sp[12] -gt 0 -and [int]$sp[7] -gt [int]$sp[12] - 8) { $reasons += "storyfit $storyShot text bottom $($sp[7]) > sign top $($sp[12]) - 8" }
		} elseif ($kind -eq 'closing') {
			if ([int]$sp[6] -gt [int]$sp[5]) { $reasons += "storyfit $storyShot text bottom $($sp[6]) > panel bottom $($sp[5])" }
			if ([int]$sp[5] -gt 584) { $reasons += "storyfit $storyShot panel bottom $($sp[5]) (limit 584)" }
			if ([int]$sp[4] -gt 1248) { $reasons += "storyfit $storyShot panel right $($sp[4]) (limit 1248)" }
			if ([int]$sp[7] -ge [int]$sp[3]) { $reasons += "storyfit $storyShot BookPanel right $($sp[7]) >= StoryPanel left $($sp[3])" }
			if ([int]$sp[8] -gt [int]$sp[4] - 8) { $reasons += "storyfit $storyShot text right $($sp[8]) > panel right $($sp[4]) - 8" }
		} else {
			if ([int]$sp[3] -gt 1216) { $reasons += "storyfit $storyShot text width $($sp[3]) (limit 1216)" }
			if ([int]$sp[4] -gt [int]$sp[5]) { $reasons += "storyfit $storyShot text bottom $($sp[4]) > NewGame top $($sp[5])" }
		}
	}
	$storyFitNote = "storyfit $($storyFit.Count) lines"
}

# Plan 200 C4 (decision 3230): counter-ending-lines prints six "endingfit," lines (body, A, B, C, D, check); only their count, order and integer columns are judged - the fit itself is read by the main session.
$endingFitNote = 'endingfit not judged'
if (Want 'counter-ending-lines') {
	$endingFit = @($out | Where-Object { $_ -match '^endingfit,' })
	$endingKinds = @('body', 'A', 'B', 'C', 'D', 'check')
	if ($endingFit.Count -ne 6) { $reasons += "endingfit lines $($endingFit.Count), not 6" }
	else {
		for ($ei = 0; $ei -lt 6; $ei++) {
			$ep = $endingFit[$ei] -split ','
			$cells = @($ep | Select-Object -Skip 2)
			$wantCells = if ($ei -eq 0) { 2 } elseif ($ei -eq 5) { 2 } else { 4 }
			if ($ep[1] -ne $endingKinds[$ei] -or $cells.Count -ne $wantCells -or @($cells | Where-Object { $_ -notmatch '^-?\d+$' }).Count -gt 0) { $reasons += "endingfit line $($ei + 1) unreadable ($($endingFit[$ei]))" }
		}
	}
	$endingFitNote = "endingfit $($endingFit.Count) lines"
}

# Plan 062 D3: the hash report against -Baseline is a report, never a judgment.
if ($Baseline -and $Shots) {
	if (Test-Path -LiteralPath $Baseline -PathType Container) {
		$hashRes = @(Compare-ShotFolders $Baseline $Shots)
		$hashRes | Where-Object { $_ -is [string] } | ForEach-Object { Write-Output $_ }
	} else {
		Write-Output "HASH SKIP (baseline folder not found: $Baseline)"
	}
}

Write-Output ''
if ($reasons.Count -eq 0) {
	Write-Output "RESULT: OK ($($ok[0]), $wantSize, $fitNote, $helpFitNote, $counterFitNote, $storyFitNote, $endingFitNote, error lines 0, warning lines $($warnings.Count))"
	exit 0
}
Write-Output "RESULT: FAIL ($($reasons -join ', '))"
exit 1
