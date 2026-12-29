# One-shot verification with a short report. (ASCII only: Windows PowerShell 5.1 reads BOM-less files as ANSI.)
#
#   powershell -ExecutionPolicy Bypass -File tests/verify.ps1
#   powershell -ExecutionPolicy Bypass -File tests/verify.ps1 -Only tests,smoke
#   powershell -ExecutionPolicy Bypass -File tests/verify.ps1 -Shots "$env:TEMP\bravi-shots" -Stats
#
# -Long (plan 092 decision 2187) adds, at the end of the default steps, storygold500 (the 500-day line golden tests/golden/story_walk_500.txt, hand always) and storylong (the 500-day walk of all six default hands, no golden; prints its "bandact," and "walkratio," lines). Without -Long the steps and the output do not change; name them with -Only to run them alone.
# Imports once, then runs the steps with -SkipImport: tests, smoke, opponent (shots), ui (shots), pattern (shots), counter (shots), storygold (the score-hand line golden of the 14-day story walk, plan 068), storygold100 (the same for the 100-day walk, plan 075b).
# -Stats adds the headless duel statistics (tests/run_duel_stats.ps1 with its defaults; run that script for other settings). It also adds the part-reach table (tests/run_part_reach.ps1 defaults; its "reach," lines are printed).
# -Shots <dir>: the three shot steps open a window and save PNGs under <dir>\opponent, <dir>\ui, <dir>\pattern.
# Prints one line per step, and only for a failed step its ERROR / FAIL lines. Full output goes to <log dir>\<step>.log.
# -Stats also adds tierwrong and tierclean (each opponent's last sword-style tier, -Opening 3 -Nine; -Miss 0.1 for tierwrong): their "stat," lines are printed.
# -Stats also adds spar, sparwrong, sparparry (plan 043 decision 662: run_duel_stats.ps1 -Commission res://data/commissions/spar.tres -Opening 3 -Nine -Finisher off -Runs 60; sparwrong adds -Miss 0.1, sparparry adds -Guard parry -Jitter 0). These three steps print "stat," and "score," lines.
# -Stats also adds court, courtwrong, courtnaive, noble, noblewrong (plan 046 decision 741; the five bands are in the plan). They print "stat,", "score," and "parts," lines.
# -Stats also adds pairhat, pairhatwrong, pairspar, pairsparclean, afterhand (plan 047 decision 760; the bands are in the plan). They print "stat,", "score," and "parts," lines.
# -Stats also adds hold, holdwrong, holdrash, sleeve, dunhead (plan 048 decision 778; the bands are in the plan). They print "stat,", "score,", "hold," and "parts," lines.
# -Stats also adds ledger, ledgerwrong, ledgerrash, ledgerdodge (plan 049 decision 792; Nella's washer errand at Lorenzo tier 1; the bands are in the plan, ledgerdodge has none). They print the same lines as hold. The hold steps run Bruno tier 1 since plan 049 (line name opponent_02).
# -Stats also adds challenge, challengewrong, challengearm, returnhat, returnhatwrong, returnbake, returnbakewrong, washhand, washhandwrong, washhandnaive (plan 056 decision 890; the week-2 sequel commissions in data/commissions/variants, bands in the plan; washhand* use -Counter hand). They print "stat,", "score," and "parts," lines.
# -Stats also adds swarm, swarmblind, swarmwrong, spice, spicehint, spicenaive, spicewrong, boot, bootwrong, dance, dancehold, dancewrong, bet, betstay, betwrong, pen, penwrong (plan 057 decision 962; week-2 commissions at their draft-day tiers, bands and evidence in the plan; M's second circle (9 x 3) is measured by editing the .tres and re-running spice, spicehint, spicenaive, not by a separate step). They print "stat,", "score," and "parts," lines; the "cover," and "withdraw," lines are read from the step log.
# -Stats also adds drive, drivewrong, driveblock (plan 058c decision 1036; the boar drive commission boar_drive.tres at tier 1, opening 3; the bands and the evidence are in the plan). They print "stat," and "score," lines; the "meet," line (early strikes that were hit, share of meets) is read from the step log.
# -Stats also adds sheath, sheathwrong, sheathrash, sheathbeat, sheathtiers (plan 066 decision 1627; chapter 1 key commission sheath_adele.tres at Agostino tier 2, opening 3; the bands are in the plan, sheathbeat has none). They print "stat,", "score," and "hold," lines.
# -Stats also adds hearing, hearingwrong, hearingblind, hearingnaive, hearingtiers, market, marketbite, markettiers (plan 068 decision 1728; chapter 2 key commission hearing_anselmo.tres (hat, hits only, Cornelia tier 6) and side commission market_silvio.tres (first blood, Beatrice tier 6), opening 3; the bands are in the plan, marketbite has none). They print "stat,", "score," and "parts," lines; the "cover," and "feint," lines are read from the step log.
# -Stats also adds sera3, sera3wrong, sera3naive, sera3tiers, amends, amendswrong, amendsrash, amendstiers (plan 068b decision 1819; chapter 3 key commission ledger_serafina.tres (spar, Serafina tier 6) and side commission amends_leandro.tres (hold, Guglielmo tier 6), opening 3; the bands are in the plan). The first four print "stat,", "score," and "parts," lines, the last four "stat,", "score," and "hold," lines.
# -Stats also adds nino4, nino4wrong, nino4naive, nino4tiers, nino4parry, matteo4, matteo4wrong, matteo4rash, matteo4tiers (plan 070; chapter 4 key commission scar_nino.tres (sword hand, Bastiano tier 3) and side commission guild_matteo.tres (hold, Cornelia tier 6), opening 3). They print "stat,", "score," and "parts," lines (nino4*) or "stat,", "score," and "hold," lines (matteo4*).
# -Stats also adds bastihand, bastihandwrong, bastihandtiers, bastidisarm, bastinaive, bastidisarmtiers, edict5, edict5wrong, edict5naive, edict5low, edict5tiers (plan 071 decision 1857 for the edict5 five; plan 069 decision 1750; the tenth opponent Bastiano with the test commissions in tests/fixtures/bastiano, opening 3; the bands are in the plan, bastihandwrong has none). They print "stat,", "score,", "parts," and "disarm," lines.
# -Stats also adds dojo1, dojo1wrong, dojo1naive, dojo2, dojo2wrong, dojo3, dojo3wrong, dojo4, dojo4wrong, father1, father1wrong, father2, father2wrong, father3, father3wrong, father3rash, father4, father4naive (plan 076 decision 2081; chain commissions dojo_1..4 and fathers_sword_1..3 plus sister_sword.tres, last tier, opening 3). They print "stat," and "score," lines, plus "parts," (all but father4), "hold," (father3*) or "disarm," (father4*).
# -Stats also adds wideapron, wideapronwrong, widehead, wideheadwrong, wideshove, wideshovewrong, widehat, widehatwrong, widehold, wideholdwrong, wideholdrash, widehand, widehandwrong, widehandnaive (plan 076b decision 2093; recurring variants in data/commissions/variants at Beatrice/Guglielmo last tier 6, opening 3). They print "stat," and "score," lines, plus "parts," (all but widehold*) or "hold," (widehold*).
# -Stats also adds dyers1..3 and oncesilk, oncehat, oncetoll, oncepipe, oncebooth, oncesaffron, oncefeud, each with a wrong twin (plan 076c decision 2105; dyers chain and one-off variants, day-end tier, opening 3). They print "stat," "score," and "parts," lines.
# -Stats also adds rosa, rosaparry, rosaread, rosahead, rosamask, rosamaskwrong, rosamaskread (plan 078 decision 2130; Rosanna opponent_11 and the recurring commission clara_mask.tres, opening 3; the bands are in the plan, rosamaskread has none). They print "stat," with "routes," (rosa*), "habit," (rosahead) or "score," and "parts," (rosamask*) lines.
# -Stats also adds lace1, lace1wrong, lace2, lace2wrong, lace3, lace3wrong, lace4, lace4wrong, lace4naive, lace4low (plan 080 decision 2281; chain commissions lace_1..4 at tier 6, opening 3). They print "stat," "score," and "parts," lines, plus "disarm," (lace4*). (lace_1 is a sequence board since R11b: no parts line)
# -Stats also adds pond, pondwrong, spicescale, spicescalewrong, apiary, apiarywrong (plan 080c decision 2295; variants raffaele_pond / silvio_scale / hive_hireling, opening 3). They print "stat," "score," and "parts," lines, plus "disarm," (spicescale*).
# -Stats also adds carn1, carn1wrong, carn1naive, carn2, carn2wrong, carn3, carn3wrong, carn3read, vet1, vet1wrong, vet2, vet2wrong, vet3, vet3wrong, vet4, vet4wrong, vet4naive (plan 079 decision 2263; chain commissions carnival_1..3 and veteran_1..4 at their from_day tiers, opening 3). They print "stat," "score," and "parts," lines.
# -Stats also adds ines1spar, ines1sparwrong (plan 094 decision 2249; throw_match_s1_kept.tres, Bartolo tier last = 8th, opening 3, the spar steps' arguments; the bands are decision 662's). They print "stat," and "score," lines.
# -Stats also adds ugo, ugostay, ugoclose, ugoshoved, ugobet, ugobetwrong (plan 086 decision 2466; Ugo opponent_14 chase / stay / close / shoved hands, and the bet_hand.tres spar, opening 3; "withdraw," "habit," "dist," or "score," "parts," lines).
# -Stats also adds marz,marzblock, marzclumsy, marzparry, exam, examwrong, examblock (plan 084 decision 2398; Marzia opponent_13 and the spar usurer_exam.tres, opening 3). They print "stat," with "routes," "meet," "habit," (marz*) or "score," "meet," (exam*) lines.
# -Stats also adds ferr, ferrblind, ferrparry, ferrhand, gown, gownwrong, gownblind (plan 082 decision 2336; Ferruccio opponent_12 and the recurring commission draper_gown.tres, opening 3; the bands are in the plan, ferrparry and gownblind have none). They print "stat," with "routes," and "cover," (ferr, ferrblind), "cover," (ferrparry), "habit," and "cover," (ferrhand) or "score," "parts," and "cover," (gown*) lines.
# -Stats also adds appeal1, appeal1wrong, appeal1rash, appeal2, appeal2wrong, appeal3, appeal3wrong, town1, town1wrong, town2, town2wrong, town2naive, town2low, town3, town3wrong, town4, town4wrong (plan 083 decision 2369; chain commissions appeal_1..3 and town_gown_1..4, opening 3). They print "stat," "score," and "parts," lines, plus "hold," (appeal1*) or "disarm," (town2*).
# -Stats also adds mast1, mast1wrong, mast2, mast2wrong, mast2rash, mast3, mast3wrong, wed1, wed1wrong, wed1naive, wed1low, wed2, wed2wrong, wed3, wed3wrong, awning, awningwrong, relic2, relic4, phys1 (plan 087 decision 2516: chain commissions relic_2, relic_4, physician_1, opening 3; plan 085 decision 2436; chain commissions masterpiece_1..3 and wedding_1..3 and the one-off variants/draper_awning.tres, opening 3). They print "stat," "score," and "parts," lines, plus "meet," (mast1, mast3, wed1*), "hold," (mast2*) or "disarm," (wed1*).
# The counter step (tests/part_counter_shots.gd) prints its "counter," and "overlap," lines; the partstats step (run_duel_stats.ps1 with $extra args) prints its "stat," lines.
# Also prints the pattern step's "overlap," lines and the stats step's "stat," lines: they are what a reader needs.
# Sets BRAVI_SAVE_PATH to the playtest save when it is not set, so no run touches the player's save.
# Likewise BRAVI_SETTINGS_PATH to the playtest settings file, so no run touches the player's settings.
# Q01 new switches (tests/check.ps1 uses them; without them nothing changes): -SkipImport (no import, prints "import: SKIPPED"), -UiFilter <fragments> (ui step -Filter), -OpponentPath <res path> (opponent step -Opponent), -PatternOnly <stem> (pattern step -Only), -StatsOnly (with -Stats: only the bot steps).
# Exits 0 when every step passed, 1 otherwise. Last line: "VERIFY: OK" or "VERIFY: FAIL (<steps>)".
param(
	[string]$Godot,
	[string]$Only = '',
	[string]$Shots = '',
	[switch]$Stats,
	[switch]$Long,
	[string]$LogDir = '',
	# Q01 (tests/check.ps1): the importer already ran; -StatsOnly (with -Stats) drops the default steps and keeps the bot steps.
	[switch]$SkipImport,
	[string]$UiFilter = '',
	[string]$OpponentPath = '',
	[string]$PatternOnly = '',
	[switch]$StatsOnly,
	# Q02f D2: Godot log file for the ui step only (empty = unchanged)
	[string]$GodotLogFile = '',
	# Q02g D5: print the bot step names that -Stats -StatsOnly would run, one per line, and exit 0 (no Godot)
	[switch]$ListBots
)

. "$PSScriptRoot\godot_path.ps1"
$Godot = Find-Godot $Godot
if (-not $ListBots -and -not (Test-Path -LiteralPath $Godot -PathType Leaf)) {
	Write-Output "VERIFY: FAIL (Godot not found: $Godot  -- pass -Godot <path> or set GODOT)"
	exit 1
}
if (-not $env:BRAVI_SAVE_PATH) { $env:BRAVI_SAVE_PATH = 'user://bravi_playtest_save.json' }
if (-not $env:BRAVI_SETTINGS_PATH) { $env:BRAVI_SETTINGS_PATH = 'user://bravi_playtest_settings.json' }

$project = Split-Path -Parent $PSScriptRoot
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
if (-not $ListBots) {
	if (-not $LogDir) { $LogDir = Join-Path $env:TEMP ("bravi-verify\" + (Get-Date -Format 'yyyyMMdd-HHmmss')) }
	New-Item -ItemType Directory -Force -Path $LogDir | Out-Null
	Write-Output "logs: $LogDir"
}

$steps = @('tests', 'smoke', 'opponent', 'ui', 'pattern', 'counter', 'storygold', 'storygold100')
if ($Stats -or $ListBots) { $steps += @('stats', 'reach', 'partstats', 'tierwrong', 'tierclean', 'spar', 'sparwrong', 'sparparry', 'court', 'courtwrong', 'courtnaive', 'noble', 'noblewrong', 'pairhat', 'pairhatwrong', 'pairspar', 'pairsparclean', 'afterhand', 'hold', 'holdwrong', 'holdrash', 'ledger', 'ledgerwrong', 'ledgerrash', 'ledgerdodge', 'sleeve', 'dunhead', 'challenge', 'challengewrong', 'challengearm', 'returnhat', 'returnhatwrong', 'returnbake', 'returnbakewrong', 'washhand', 'washhandwrong', 'washhandnaive', 'swarm', 'swarmblind', 'swarmwrong', 'spice', 'spicehint', 'spicenaive', 'spicewrong', 'boot', 'bootwrong', 'dance', 'dancehold', 'dancewrong', 'bet', 'betstay', 'betwrong', 'pen', 'penwrong', 'drive', 'drivewrong', 'driveblock', 'sheath', 'sheathwrong', 'sheathrash', 'sheathbeat', 'sheathtiers', 'hearing', 'hearingwrong', 'hearingblind', 'hearingnaive', 'hearingtiers', 'market', 'marketbite', 'markettiers', 'sera3', 'sera3wrong', 'sera3naive', 'sera3tiers', 'amends', 'amendswrong', 'amendsrash', 'amendstiers', 'nino4', 'nino4wrong', 'nino4naive', 'nino4tiers', 'nino4parry', 'matteo4', 'matteo4wrong', 'matteo4rash', 'matteo4tiers', 'bastihand','bastihandwrong', 'bastihandtiers', 'bastidisarm', 'bastinaive', 'bastidisarmtiers', 'edict5', 'edict5wrong', 'edict5naive', 'edict5low', 'edict5tiers', 'dojo1', 'dojo1wrong', 'dojo1naive', 'dojo2', 'dojo2wrong', 'dojo3', 'dojo3wrong', 'dojo4', 'dojo4wrong', 'father1', 'father1wrong', 'father2', 'father2wrong', 'father3', 'father3wrong', 'father3rash', 'father4', 'father4naive', 'wideapron', 'wideapronwrong', 'widehead', 'wideheadwrong', 'wideshove', 'wideshovewrong', 'widehat', 'widehatwrong', 'widehold', 'wideholdwrong', 'wideholdrash', 'widehand', 'widehandwrong', 'widehandnaive', 'dyers1', 'dyers1wrong', 'dyers2', 'dyers2wrong', 'dyers3', 'dyers3wrong', 'oncesilk', 'oncesilkwrong', 'oncehat', 'oncehatwrong', 'oncetoll', 'oncetollwrong', 'oncepipe', 'oncepipewrong', 'oncebooth', 'onceboothwrong','oncesaffron', 'oncesaffronwrong', 'oncefeud', 'oncefeudwrong', 'rosa', 'rosaparry', 'rosaread', 'rosahead', 'rosamask', 'rosamaskwrong', 'rosamaskread', 'ines1spar', 'ines1sparwrong', 'carn1', 'carn1wrong', 'carn1naive', 'carn2', 'carn2wrong', 'carn3', 'carn3wrong', 'carn3read', 'vet1', 'vet1wrong', 'vet2', 'vet2wrong', 'vet3', 'vet3wrong', 'vet4', 'vet4wrong', 'vet4naive', 'lace1', 'lace1wrong', 'lace2', 'lace2wrong', 'lace3', 'lace3wrong', 'lace4', 'lace4wrong', 'lace4naive', 'lace4low', 'pond', 'pondwrong', 'spicescale', 'spicescalewrong', 'apiary', 'apiarywrong', 'ferr', 'ferrblind', 'ferrparry', 'ferrhand', 'gown', 'gownwrong', 'gownblind', 'appeal1', 'appeal1wrong', 'appeal1rash', 'appeal2', 'appeal2wrong', 'appeal3', 'appeal3wrong', 'town1', 'town1wrong', 'town2', 'town2wrong', 'town2naive', 'town2low', 'town3', 'town3wrong', 'town4', 'town4wrong', 'marz', 'marzblock', 'marzclumsy', 'marzparry', 'exam', 'examwrong', 'examblock', 'ugo', 'ugostay', 'ugoclose', 'ugoshoved', 'ugobet', 'ugobetwrong', 'mast1', 'mast1wrong', 'mast2', 'mast2wrong', 'mast2rash', 'mast3', 'mast3wrong', 'wed1', 'wed1wrong', 'wed1naive', 'wed1low', 'wed2', 'wed2wrong', 'wed3', 'wed3wrong', 'awning', 'awningwrong', 'relic2', 'relic4', 'phys1') }
if ($Long) { $steps += @('storygold500', 'storylong') }
if (($StatsOnly -and $Stats) -or $ListBots) { $steps = @($steps | Where-Object { @('tests', 'smoke', 'opponent', 'ui', 'pattern', 'counter', 'storygold', 'storygold100') -notcontains $_ }) }
if ($ListBots) { $steps | ForEach-Object { Write-Output $_ }; exit 0 }
if ($Only) { $steps = @($Only -split ',' | ForEach-Object { $_.Trim() } | Where-Object { $_ }) }

$errorPattern = '^\s*(USER |)(SCRIPT |SHADER |)ERROR'
$started = Get-Date
if ($SkipImport) {
	Write-Output 'import: SKIPPED'
} else {
	# The first import may log font errors while the theme loads: import twice, judge the second.
	cmd /c "`"$Godot`" --headless --path `"$project`" --import 2>&1" | Out-Null
	$import = cmd /c "`"$Godot`" --headless --path `"$project`" --import 2>&1"
	$importExit = $LASTEXITCODE
	$import | Set-Content -Encoding UTF8 -Path (Join-Path $LogDir 'import.log')
	$importErrors = @($import | Where-Object { $_ -match $errorPattern -or $_ -match 'leaked|Parse Error' })
	if ($importExit -ne 0 -or $importErrors.Count -gt 0) {
		$importErrors | Select-Object -First 30 | ForEach-Object { Write-Output "  $_" }
		Write-Output "import: FAIL (exit code $importExit, error lines $($importErrors.Count))"
		Write-Output 'VERIFY: FAIL (import)'
		exit 1
	}
	Write-Output 'import: OK'
}

$scripts = @{
	tests = 'run_tests.ps1'; smoke = 'run_smoke.ps1'; opponent = 'run_opponent_shots.ps1'
	ui = 'run_ui_shots.ps1'; pattern = 'run_pattern_shots.ps1'; feel = 'run_feel_shots.ps1'; stats = 'run_duel_stats.ps1'
	reach = 'run_part_reach.ps1'; counter = 'run_part_counter_shots.ps1'; partstats = 'run_duel_stats.ps1'; storygold = 'run_story_walk.ps1'; storygold100 = 'run_story_walk.ps1'; storygold500 = 'run_story_walk.ps1'; storylong = 'run_story_walk.ps1'
	tierwrong = 'run_duel_stats.ps1'; tierclean = 'run_duel_stats.ps1'
	spar = 'run_duel_stats.ps1'; sparwrong = 'run_duel_stats.ps1'; sparparry = 'run_duel_stats.ps1'
	court = 'run_duel_stats.ps1'; courtwrong = 'run_duel_stats.ps1'; courtnaive = 'run_duel_stats.ps1'; noble = 'run_duel_stats.ps1'; noblewrong = 'run_duel_stats.ps1'
	pairhat = 'run_duel_stats.ps1'; pairhatwrong = 'run_duel_stats.ps1'; pairspar = 'run_duel_stats.ps1'; pairsparclean = 'run_duel_stats.ps1'; afterhand = 'run_duel_stats.ps1'
	hold = 'run_duel_stats.ps1'; holdwrong = 'run_duel_stats.ps1'; holdrash = 'run_duel_stats.ps1'; ledger = 'run_duel_stats.ps1'; ledgerwrong = 'run_duel_stats.ps1'; ledgerrash = 'run_duel_stats.ps1'; ledgerdodge = 'run_duel_stats.ps1'; sleeve = 'run_duel_stats.ps1'; dunhead = 'run_duel_stats.ps1'
	challenge = 'run_duel_stats.ps1'; challengewrong = 'run_duel_stats.ps1'; challengearm = 'run_duel_stats.ps1'; returnhat = 'run_duel_stats.ps1'; returnhatwrong = 'run_duel_stats.ps1'; returnbake = 'run_duel_stats.ps1'; returnbakewrong = 'run_duel_stats.ps1'; washhand = 'run_duel_stats.ps1'; washhandwrong = 'run_duel_stats.ps1'; washhandnaive = 'run_duel_stats.ps1'
	swarm = 'run_duel_stats.ps1'; swarmblind = 'run_duel_stats.ps1'; swarmwrong = 'run_duel_stats.ps1'; spice = 'run_duel_stats.ps1'; spicehint = 'run_duel_stats.ps1'; spicenaive = 'run_duel_stats.ps1'; spicewrong = 'run_duel_stats.ps1'; boot = 'run_duel_stats.ps1'; bootwrong = 'run_duel_stats.ps1'; dance = 'run_duel_stats.ps1'; dancehold = 'run_duel_stats.ps1'; dancewrong = 'run_duel_stats.ps1'; bet = 'run_duel_stats.ps1'; betstay = 'run_duel_stats.ps1'; betwrong = 'run_duel_stats.ps1'; pen = 'run_duel_stats.ps1'; penwrong = 'run_duel_stats.ps1'
	drive = 'run_duel_stats.ps1'; drivewrong = 'run_duel_stats.ps1'; driveblock = 'run_duel_stats.ps1'
	r12bbaker = 'run_duel_stats.ps1'; r12bbakersig = 'run_duel_stats.ps1'; r12bbeat = 'run_duel_stats.ps1'; r12bbeatsig = 'run_duel_stats.ps1'; r12bcover = 'run_duel_stats.ps1'; r12bcoversig = 'run_duel_stats.ps1'
	r13aemilio = 'run_duel_stats.ps1'; r13aclara = 'run_duel_stats.ps1'; r13aines = 'run_duel_stats.ps1'; r13aemiliomiss = 'run_duel_stats.ps1'; r13aclaramiss = 'run_duel_stats.ps1'; r13aclaraarm = 'run_duel_stats.ps1'; r13aclarahat = 'run_duel_stats.ps1'; r13bsweep = 'run_duel_stats.ps1'; r13bsplash = 'run_duel_stats.ps1'; r13bguildhat = 'run_duel_stats.ps1'; r13bsweep4 = 'run_duel_stats.ps1'; r13bsplash4 = 'run_duel_stats.ps1'; r13b2saffron = 'run_duel_stats.ps1'; r13b2usurer = 'run_duel_stats.ps1'; r13b2vet2 = 'run_duel_stats.ps1'; r13b2appeal = 'run_duel_stats.ps1'; r13b2saffronarm = 'run_duel_stats.ps1'; r13b2usurerarm = 'run_duel_stats.ps1'; r13b2shove = 'run_duel_stats.ps1'; r13b2lace2 = 'run_duel_stats.ps1'; r13dhat = 'run_duel_stats.ps1'; r13dhatlazy = 'run_duel_stats.ps1'; r13dspread = 'run_duel_stats.ps1'; r13dspreadlazy = 'run_duel_stats.ps1'; r13dbig = 'run_duel_stats.ps1'; r13dbiglazy = 'run_duel_stats.ps1'; r13dtorsoappeal = 'run_duel_stats.ps1'; r13dtorsospread = 'run_duel_stats.ps1'; r13flegs = 'run_duel_stats.ps1'; r13flegsarm = 'run_duel_stats.ps1'; r13flegsthrust = 'run_duel_stats.ps1'; r13fhand = 'run_duel_stats.ps1'; r13fhandarm = 'run_duel_stats.ps1'; r13fhandthrust = 'run_duel_stats.ps1'; r13gtopple = 'run_duel_stats.ps1'; r13gfair = 'run_duel_stats.ps1'; r13i2straw = 'run_duel_stats.ps1'; r13i2crowd = 'run_duel_stats.ps1'; r13jbusker = 'run_duel_stats.ps1'; r13jstraw = 'run_duel_stats.ps1'; r13jstall = 'run_duel_stats.ps1'; r13jballad = 'run_duel_stats.ps1'; r13kpoorlegs2 = 'run_duel_stats.ps1'; r13kpoorhand2 = 'run_duel_stats.ps1'; r13kpoorlegs5 = 'run_duel_stats.ps1'; r13kpoorhand5 = 'run_duel_stats.ps1'; r13kproxylegs = 'run_duel_stats.ps1'; r13kproxyhand = 'run_duel_stats.ps1'; r13kusurer1 = 'run_duel_stats.ps1'; r13kusurer6 = 'run_duel_stats.ps1'; r13kbaker = 'run_duel_stats.ps1'; r13kdance = 'run_duel_stats.ps1'; r13kboarhat = 'run_duel_stats.ps1'; r13kmomfirst = 'run_duel_stats.ps1'; r13kmomfeather = 'run_duel_stats.ps1'; r13kmomthrow = 'run_duel_stats.ps1'
	r13k2feather = 'run_duel_stats.ps1'; r13k2feather5 = 'run_duel_stats.ps1'; r13k2featherlazy = 'run_duel_stats.ps1'; r13k2usurer1 = 'run_duel_stats.ps1'; r13k2usurer6 = 'run_duel_stats.ps1'; r13k2usurerlazy = 'run_duel_stats.ps1'; r13k2proxylegs = 'run_duel_stats.ps1'; r13k2proxyarm = 'run_duel_stats.ps1'; r13k2proxythrust = 'run_duel_stats.ps1'; r13k2proxylate = 'run_duel_stats.ps1'
	r13k3bolt = 'run_duel_stats.ps1'; r13k3boltmiss = 'run_duel_stats.ps1'; r13k3sweep = 'run_duel_stats.ps1'; r13k3sweepparry = 'run_duel_stats.ps1'; r13k3bet = 'run_duel_stats.ps1'; r13k3betparry = 'run_duel_stats.ps1'; r13k3boltalt = 'run_duel_stats.ps1'
	r13k4straw = 'run_duel_stats.ps1'; r13k4strawjit = 'run_duel_stats.ps1'; r13k4ledger = 'run_duel_stats.ps1'; r13k4ledgerparry = 'run_duel_stats.ps1'; r13k4after = 'run_duel_stats.ps1'; r13k4afterparry = 'run_duel_stats.ps1'; r13k4return = 'run_duel_stats.ps1'; r13k4returnparry = 'run_duel_stats.ps1'
	r13k4busker = 'run_duel_stats.ps1'; r13k4buskerbig = 'run_duel_stats.ps1'; r13k4swarm = 'run_duel_stats.ps1'; r13k4swarmparry = 'run_duel_stats.ps1'; r13k4boots = 'run_duel_stats.ps1'; r13k4bootsparry = 'run_duel_stats.ps1'; r13k4splash = 'run_duel_stats.ps1'; r13k4splashmiss = 'run_duel_stats.ps1'
	r13k5boar = 'run_duel_stats.ps1'; r13k5boarbig = 'run_duel_stats.ps1'; r13k5dance = 'run_duel_stats.ps1'; r13k5danceparry = 'run_duel_stats.ps1'; r13k5hat = 'run_duel_stats.ps1'; r13k5hatonly = 'run_duel_stats.ps1'; r13k5busker = 'run_duel_stats.ps1'; r13k5buskerparry = 'run_duel_stats.ps1'; r13k5straw = 'run_duel_stats.ps1'; r13k5strawparry = 'run_duel_stats.ps1'
	r13k5silk = 'run_duel_stats.ps1'; r13k5silkbig = 'run_duel_stats.ps1'; r13k5stall = 'run_duel_stats.ps1'; r13k5stallbig = 'run_duel_stats.ps1'; r13k5guild = 'run_duel_stats.ps1'; r13k5guildonly = 'run_duel_stats.ps1'; r13k5pipe = 'run_duel_stats.ps1'; r13k5piperead = 'run_duel_stats.ps1'; r13k5booth = 'run_duel_stats.ps1'; r13k5boothbig = 'run_duel_stats.ps1'
	r14bmaster = 'run_duel_stats.ps1'; r14bmasterlazy = 'run_duel_stats.ps1'; r14bdance = 'run_duel_stats.ps1'; r14bdancemiss = 'run_duel_stats.ps1'; r14bshow = 'run_duel_stats.ps1'; r14bshowstay = 'run_duel_stats.ps1'; r14blegs = 'run_duel_stats.ps1'; r14blegsarm = 'run_duel_stats.ps1'
	r14cpawn = 'run_duel_stats.ps1'; r14cpawnmiss = 'run_duel_stats.ps1'; r14ccrowd = 'run_duel_stats.ps1'; r14ccrowdarm = 'run_duel_stats.ps1'; r14cdojo = 'run_duel_stats.ps1'; r14cdojothrust = 'run_duel_stats.ps1'; r14cclose = 'run_duel_stats.ps1'; r14ccloselazy = 'run_duel_stats.ps1'; r14cafter = 'run_duel_stats.ps1'; r14caftermiss = 'run_duel_stats.ps1'
	sheath ='run_duel_stats.ps1'; sheathwrong ='run_duel_stats.ps1'; sheathrash = 'run_duel_stats.ps1'; sheathbeat = 'run_duel_stats.ps1'; sheathtiers = 'run_duel_stats.ps1'
	hearing = 'run_duel_stats.ps1'; hearingwrong = 'run_duel_stats.ps1'; hearingblind = 'run_duel_stats.ps1'; hearingnaive = 'run_duel_stats.ps1'; hearingtiers = 'run_duel_stats.ps1'; market = 'run_duel_stats.ps1'; marketbite = 'run_duel_stats.ps1'; markettiers = 'run_duel_stats.ps1'
	sera3 = 'run_duel_stats.ps1'; sera3wrong = 'run_duel_stats.ps1'; sera3naive = 'run_duel_stats.ps1'; sera3tiers = 'run_duel_stats.ps1'; amends = 'run_duel_stats.ps1'; amendswrong = 'run_duel_stats.ps1'; amendsrash = 'run_duel_stats.ps1'; amendstiers = 'run_duel_stats.ps1'
	nino4 = 'run_duel_stats.ps1'; nino4wrong = 'run_duel_stats.ps1'; nino4naive = 'run_duel_stats.ps1'; nino4tiers = 'run_duel_stats.ps1'; nino4parry = 'run_duel_stats.ps1'; matteo4 = 'run_duel_stats.ps1'; matteo4wrong = 'run_duel_stats.ps1'; matteo4rash = 'run_duel_stats.ps1'; matteo4tiers = 'run_duel_stats.ps1'
	bastihand = 'run_duel_stats.ps1'; bastihandwrong = 'run_duel_stats.ps1'; bastihandtiers = 'run_duel_stats.ps1'; bastidisarm = 'run_duel_stats.ps1'; bastinaive = 'run_duel_stats.ps1'; bastidisarmtiers = 'run_duel_stats.ps1'; edict5 = 'run_duel_stats.ps1'; edict5wrong = 'run_duel_stats.ps1'; edict5naive = 'run_duel_stats.ps1'; edict5low = 'run_duel_stats.ps1'; edict5tiers = 'run_duel_stats.ps1'; dojo1 = 'run_duel_stats.ps1'; dojo1wrong = 'run_duel_stats.ps1'; dojo1naive = 'run_duel_stats.ps1'; dojo2 = 'run_duel_stats.ps1'; dojo2wrong = 'run_duel_stats.ps1'; dojo3 = 'run_duel_stats.ps1'; dojo3wrong = 'run_duel_stats.ps1'; dojo4 = 'run_duel_stats.ps1'; dojo4wrong = 'run_duel_stats.ps1'; father1 = 'run_duel_stats.ps1'; father1wrong = 'run_duel_stats.ps1'; father2 = 'run_duel_stats.ps1'; father2wrong = 'run_duel_stats.ps1'; father3 = 'run_duel_stats.ps1'; father3wrong = 'run_duel_stats.ps1'; father3rash = 'run_duel_stats.ps1'; father4 = 'run_duel_stats.ps1'; father4naive = 'run_duel_stats.ps1'
	wideapron = 'run_duel_stats.ps1'; wideapronwrong = 'run_duel_stats.ps1'; widehead = 'run_duel_stats.ps1'; wideheadwrong = 'run_duel_stats.ps1'; wideshove = 'run_duel_stats.ps1'; wideshovewrong = 'run_duel_stats.ps1'; widehat = 'run_duel_stats.ps1'; widehatwrong = 'run_duel_stats.ps1'; widehold = 'run_duel_stats.ps1'; wideholdwrong = 'run_duel_stats.ps1'; wideholdrash = 'run_duel_stats.ps1'; widehand = 'run_duel_stats.ps1'; widehandwrong = 'run_duel_stats.ps1'; widehandnaive = 'run_duel_stats.ps1'; dyers1 = 'run_duel_stats.ps1'; dyers1wrong = 'run_duel_stats.ps1'; dyers2 = 'run_duel_stats.ps1'; dyers2wrong = 'run_duel_stats.ps1'; dyers3 = 'run_duel_stats.ps1'; dyers3wrong = 'run_duel_stats.ps1'; oncesilk = 'run_duel_stats.ps1'; oncesilkwrong = 'run_duel_stats.ps1'; oncehat = 'run_duel_stats.ps1'; oncehatwrong = 'run_duel_stats.ps1'; oncetoll = 'run_duel_stats.ps1'; oncetollwrong = 'run_duel_stats.ps1'; oncepipe = 'run_duel_stats.ps1'; oncepipewrong = 'run_duel_stats.ps1'; oncebooth = 'run_duel_stats.ps1'; onceboothwrong = 'run_duel_stats.ps1'; oncesaffron = 'run_duel_stats.ps1'; oncesaffronwrong = 'run_duel_stats.ps1'; oncefeud = 'run_duel_stats.ps1'; oncefeudwrong = 'run_duel_stats.ps1'; rosa = 'run_duel_stats.ps1'; rosaparry = 'run_duel_stats.ps1'; rosaread = 'run_duel_stats.ps1'; rosahead = 'run_duel_stats.ps1'; rosamask = 'run_duel_stats.ps1'; rosamaskwrong = 'run_duel_stats.ps1'; rosamaskread = 'run_duel_stats.ps1'; ines1spar = 'run_duel_stats.ps1'; ines1sparwrong = 'run_duel_stats.ps1'; carn1 = 'run_duel_stats.ps1'; carn1wrong = 'run_duel_stats.ps1'; carn1naive = 'run_duel_stats.ps1'; carn2 = 'run_duel_stats.ps1'; carn2wrong = 'run_duel_stats.ps1'; carn3 = 'run_duel_stats.ps1'; carn3wrong = 'run_duel_stats.ps1'; carn3read = 'run_duel_stats.ps1'; vet1 = 'run_duel_stats.ps1'; vet1wrong = 'run_duel_stats.ps1'; vet2 = 'run_duel_stats.ps1'; vet2wrong = 'run_duel_stats.ps1'; vet3 = 'run_duel_stats.ps1'; vet3wrong = 'run_duel_stats.ps1'; vet4 = 'run_duel_stats.ps1'; vet4wrong = 'run_duel_stats.ps1'; vet4naive = 'run_duel_stats.ps1'; lace1 = 'run_duel_stats.ps1'; lace1wrong = 'run_duel_stats.ps1'; lace2 = 'run_duel_stats.ps1'; lace2wrong = 'run_duel_stats.ps1'; lace3 = 'run_duel_stats.ps1'; lace3wrong = 'run_duel_stats.ps1'; lace4 = 'run_duel_stats.ps1'; lace4wrong = 'run_duel_stats.ps1'; lace4naive = 'run_duel_stats.ps1'; lace4low = 'run_duel_stats.ps1'; pond = 'run_duel_stats.ps1'; pondwrong = 'run_duel_stats.ps1'; spicescale = 'run_duel_stats.ps1'; spicescalewrong = 'run_duel_stats.ps1'; apiary = 'run_duel_stats.ps1'; apiarywrong = 'run_duel_stats.ps1'; ferr = 'run_duel_stats.ps1'; ferrblind = 'run_duel_stats.ps1'; ferrparry = 'run_duel_stats.ps1'; ferrhand = 'run_duel_stats.ps1'; gown = 'run_duel_stats.ps1'; gownwrong = 'run_duel_stats.ps1'; gownblind = 'run_duel_stats.ps1'
	appeal1 = 'run_duel_stats.ps1'; appeal1wrong = 'run_duel_stats.ps1'; appeal1rash = 'run_duel_stats.ps1'; appeal2 = 'run_duel_stats.ps1'; appeal2wrong = 'run_duel_stats.ps1'; appeal3 = 'run_duel_stats.ps1'; appeal3wrong = 'run_duel_stats.ps1'; town1 = 'run_duel_stats.ps1'; town1wrong = 'run_duel_stats.ps1'; town2 = 'run_duel_stats.ps1'; town2wrong = 'run_duel_stats.ps1'; town2naive = 'run_duel_stats.ps1'; town2low = 'run_duel_stats.ps1'; town3 = 'run_duel_stats.ps1'; town3wrong = 'run_duel_stats.ps1'; town4 = 'run_duel_stats.ps1'; town4wrong = 'run_duel_stats.ps1'; marz = 'run_duel_stats.ps1'; marzblock = 'run_duel_stats.ps1'; marzclumsy = 'run_duel_stats.ps1'; marzparry = 'run_duel_stats.ps1'; exam = 'run_duel_stats.ps1'; examwrong = 'run_duel_stats.ps1'; examblock = 'run_duel_stats.ps1'; ugo = 'run_duel_stats.ps1'; ugostay = 'run_duel_stats.ps1'; ugoclose = 'run_duel_stats.ps1'; ugoshoved = 'run_duel_stats.ps1'; ugobet = 'run_duel_stats.ps1'; ugobetwrong = 'run_duel_stats.ps1'
	mast1 = 'run_duel_stats.ps1'; mast1wrong = 'run_duel_stats.ps1'; mast2 = 'run_duel_stats.ps1'; mast2wrong = 'run_duel_stats.ps1'; mast2rash = 'run_duel_stats.ps1'; mast3 = 'run_duel_stats.ps1'; mast3wrong = 'run_duel_stats.ps1'; wed1 = 'run_duel_stats.ps1'; wed1wrong = 'run_duel_stats.ps1'; wed1naive = 'run_duel_stats.ps1'; wed1low = 'run_duel_stats.ps1'; wed2 = 'run_duel_stats.ps1'; wed2wrong = 'run_duel_stats.ps1'; wed3 = 'run_duel_stats.ps1'; wed3wrong = 'run_duel_stats.ps1'; awning = 'run_duel_stats.ps1'; awningwrong = 'run_duel_stats.ps1'; relic2 = 'run_duel_stats.ps1'; relic4 = 'run_duel_stats.ps1'; phys1 = 'run_duel_stats.ps1'
	r08athrust = 'run_duel_stats.ps1'; r08aretreat = 'run_duel_stats.ps1'; r08barm = 'run_duel_stats.ps1'; r08bleg = 'run_duel_stats.ps1'; r08cfast = 'run_duel_stats.ps1'; r08cfastlast = 'run_duel_stats.ps1'; r08cslow = 'run_duel_stats.ps1'; r08athrustarm = 'run_duel_stats.ps1'; r08dleg = 'run_duel_stats.ps1'; r08dlegwise = 'run_duel_stats.ps1'; r08dshove = 'run_duel_stats.ps1'; r08dshovewise = 'run_duel_stats.ps1'; r08ddive = 'run_duel_stats.ps1'; r08ddivewise = 'run_duel_stats.ps1'; r08ddiveflee = 'run_duel_stats.ps1'; r08dnatural = 'run_duel_stats.ps1'; r08fbet = 'run_duel_stats.ps1'; r08fbetwise = 'run_duel_stats.ps1'; r08fhat = 'run_duel_stats.ps1'; r08fhatwise = 'run_duel_stats.ps1'; r08fhatflee = 'run_duel_stats.ps1'; r08fbooth = 'run_duel_stats.ps1'; r08fboothwise = 'run_duel_stats.ps1'; r09bthrow1 = 'run_duel_stats.ps1'; r09bthrow5 = 'run_duel_stats.ps1'; r09bbaker = 'run_duel_stats.ps1'; r09bthrowlate = 'run_duel_stats.ps1'; r09dmask = 'run_duel_stats.ps1'; r09dmaskclose = 'run_duel_stats.ps1'; r09dmaskstep = 'run_duel_stats.ps1'; r09dlegs = 'run_duel_stats.ps1'; r09dlegsclose = 'run_duel_stats.ps1'; r09dlegsstep = 'run_duel_stats.ps1'; r09dscold = 'run_duel_stats.ps1'; r09dshove = 'run_duel_stats.ps1'; r09dshoveclose = 'run_duel_stats.ps1'; r09eball = 'run_duel_stats.ps1'; r09eballwise = 'run_duel_stats.ps1'; r09eballhead = 'run_duel_stats.ps1'; r09eballparry = 'run_duel_stats.ps1'; r09eguild = 'run_duel_stats.ps1'; r09eguildwise = 'run_duel_stats.ps1'; r09eguildhead = 'run_duel_stats.ps1'; r09eguildparry = 'run_duel_stats.ps1'; r09eballall = 'run_duel_stats.ps1'; r09eguildall = 'run_duel_stats.ps1'; r09fvet = 'run_duel_stats.ps1'; r09fvetstep = 'run_duel_stats.ps1'; r09fvetstay = 'run_duel_stats.ps1';r09fdyersstep = 'run_duel_stats.ps1'; r09fdance = 'run_duel_stats.ps1'; r09fdanceparry = 'run_duel_stats.ps1'; r09fbelt = 'run_duel_stats.ps1'; r09fappeal = 'run_duel_stats.ps1'; r09fappeallate = 'run_duel_stats.ps1'; r09gtown = 'run_duel_stats.ps1'; r09gtownall = 'run_duel_stats.ps1'; r09grelic = 'run_duel_stats.ps1'; r09grelicall = 'run_duel_stats.ps1'; r09gdojo = 'run_duel_stats.ps1'; r09gdojoall = 'run_duel_stats.ps1'; r09itown = 'run_duel_stats.ps1'; r09itownall = 'run_duel_stats.ps1'; r09irelic = 'run_duel_stats.ps1'; r09irelicall = 'run_duel_stats.ps1'; r09idojo = 'run_duel_stats.ps1'; r09idojoall = 'run_duel_stats.ps1'; r09iguild = 'run_duel_stats.ps1'; r09iguildall = 'run_duel_stats.ps1';r09gboot = 'run_duel_stats.ps1'; r09gbootwise = 'run_duel_stats.ps1'; r09gbootflee = 'run_duel_stats.ps1'; r10ahold = 'run_duel_stats.ps1'; r10aholdwrong = 'run_duel_stats.ps1'; r10aspar = 'run_duel_stats.ps1'; r10asparwrong = 'run_duel_stats.ps1'; r10aseq = 'run_duel_stats.ps1'; r10aseqstep = 'run_duel_stats.ps1'; r10clace2 = 'run_duel_stats.ps1'; betx = 'run_duel_stats.ps1'; washx = 'run_duel_stats.ps1'; washxarm = 'run_duel_stats.ps1'; r11blace = 'run_duel_stats.ps1'; r11blacestep = 'run_duel_stats.ps1'; r11xlace0 = 'run_duel_stats.ps1'; r11xlace = 'run_duel_stats.ps1'; r11xlaceoff = 'run_duel_stats.ps1'; r11xwash0 = 'run_duel_stats.ps1'; r11xwash = 'run_duel_stats.ps1'; r11xwashoff = 'run_duel_stats.ps1'; r11xlacestep = 'run_duel_stats.ps1'; r11xbet = 'run_duel_stats.ps1'; r11r2betwrong = 'run_duel_stats.ps1'; r11r2lendojo1 = 'run_duel_stats.ps1'; r11r2lenfather1 = 'run_duel_stats.ps1'; r11r2lenguild = 'run_duel_stats.ps1'; r11r2lencarn2 = 'run_duel_stats.ps1'; r11r2lendojo3 = 'run_duel_stats.ps1'; r11r2lenvet2 = 'run_duel_stats.ps1'; r11r2lenpond = 'run_duel_stats.ps1'; r11r2lenvet3 = 'run_duel_stats.ps1'; r11r3lenphys1 = 'run_duel_stats.ps1'; r11r3lenphys3 = 'run_duel_stats.ps1';r11xchat ='run_duel_stats.ps1'; r11xchatbuf = 'run_duel_stats.ps1'; r11xchand = 'run_duel_stats.ps1'; r11xchandbuf = 'run_duel_stats.ps1'; r11xcdyers2 = 'run_duel_stats.ps1'; r11xcdyers2buf = 'run_duel_stats.ps1'; r11xceaster = 'run_duel_stats.ps1'; r11xceasterbuf = 'run_duel_stats.ps1'; r11xchive = 'run_duel_stats.ps1'; r11xchivebuf = 'run_duel_stats.ps1'; r11xcgown = 'run_duel_stats.ps1'; r11xcgownbuf = 'run_duel_stats.ps1'; r11crelic = 'run_duel_stats.ps1'; r11crelicwrong = 'run_duel_stats.ps1'; r11cdice = 'run_duel_stats.ps1'; r11cdicewrong = 'run_duel_stats.ps1';}
$extra = @{
	# Plan 068 decision 1730: the score-hand golden. The hand "always" walks the OLD14 schedule (tests/old14.gd) 42 days and its lines are compared with tests/golden/story_walk_42.txt (rewrite it with run_story_walk.ps1 -Mode base -Old14 -Days 42 -Hands always -WriteGolden whenever a chapter is added). (plan 075b: -Old14, the walk default is now 100 days on the real schedule)
	storygold = @('-Mode', 'base', '-Hands', 'always', '-CheckGolden', '-Old14', '-Days', '42')
	storygold100 = @('-Mode', 'base', '-Hands', 'always', '-CheckGolden', '-Days', '100')
	storygold500 = @('-Mode', 'base', '-Hands', 'always', '-CheckGolden', '-Long')
	storylong = @('-Mode', 'base', '-Long')
	# Small tier set (plan 040 decision 593): every opponent's last tier; a bot that misjudges heights and one that does not.
	tierwrong = @('-Tier', 'last', '-Opening', '3', '-Nine', '-Miss', '0.1')
	tierclean = @('-Tier', 'last', '-Opening', '3', '-Nine')
	partstats = @('-Opponent', 'res://data/opponents/opponent_01.tres', '-Opening', '1', '-Effects', 'off,on', '-Counter', 'thrust,arm,low', '-Nine')
	# Plan 043 decision 662: the spar commission on day 4 (opening 3) with a bot that never strikes a staggered opponent. sparparry has no band: it only reports.
	spar = @('-Commission', 'res://data/commissions/spar.tres', '-Opening', '3', '-Nine', '-Finisher', 'off', '-Runs', '60')
	sparwrong = @('-Commission', 'res://data/commissions/spar.tres', '-Opening', '3', '-Nine', '-Finisher', 'off', '-Runs', '60', '-Miss', '0.1')
	sparparry = @('-Commission', 'res://data/commissions/spar.tres', '-Opening', '3', '-Nine', '-Finisher', 'off', '-Runs', '60', '-Guard', 'parry', '-Jitter', '0')
	# Plan 046 decision 741: day 5 (opening 3). court = chest-only court errand, courtwrong adds -Miss 0.1, courtnaive strikes back at the guarded cell (-Counter same: the evidence for decision 735). noble = leg-only noble errand with a bot that finishes low, noblewrong adds -Miss 0.1.
	court = @('-Commission', 'res://data/commissions/variants/court_beehive.tres', '-Opening', '3', '-Nine', '-Runs', '60')
	courtwrong = @('-Commission', 'res://data/commissions/variants/court_beehive.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Miss', '0.1')
	courtnaive = @('-Commission', 'res://data/commissions/variants/court_beehive.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Counter', 'same')
	noble = @('-Commission', 'res://data/commissions/variants/noble_baker.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Finisher', 'low')
	noblewrong = @('-Commission', 'res://data/commissions/variants/noble_baker.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Finisher', 'low', '-Miss', '0.1')
	# Plan 047 decision 760: day 6-7 (opening 3). pairhat = hat errand (finisher top: the sword-side slash in the top row), pairhatwrong adds -Miss 0.1, pairspar = spar with a bot fooled by feints (-Bite 0.3), pairsparclean is the same bot never fooled (no band), afterhand = sword-hand errand at sword-style tier 2 (-Dive retreat).
	pairhat = @('-Commission', 'res://data/commissions/variants/pair_hatter.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Finisher', 'top')
	pairhatwrong = @('-Commission', 'res://data/commissions/variants/pair_hatter.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Finisher', 'top', '-Miss', '0.1')
	pairspar = @('-Commission', 'res://data/commissions/variants/pair_baker.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Finisher', 'off', '-Bite', '0.3')
	pairsparclean = @('-Commission', 'res://data/commissions/variants/pair_baker.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Finisher', 'off')
	afterhand = @('-Commission', 'res://data/commissions/variants/after_hatter.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Finisher', 'top', '-Dive', 'retreat', '-Tier', '2')
	# Plan 048 decision 778: day 4-6 (opening 3). hold = the patient bot on the hold errand at Bruno tier 2 (Bruno tier 1 since plan 049, the line name is opponent_02), holdwrong adds -Miss 0.1, holdrash is the same without -Patient (counters at once: early touches cost points), sleeve = sword-arm errand (finisher arm, -Bite 0.3), dunhead = head errand at Agostino tier 2 (finisher head). They print stat, score, hold and parts lines.
	hold = @('-Commission', 'res://data/commissions/variants/close_baker.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Patient')
	holdwrong = @('-Commission', 'res://data/commissions/variants/close_baker.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Patient', '-Miss', '0.1')
	holdrash = @('-Commission', 'res://data/commissions/variants/close_baker.tres', '-Opening', '3', '-Nine', '-Runs', '60')
	# Plan 049 decision 792: day 6 washer errand (Lorenzo tier 1, no -Tier, the line name is opponent_03). ledger = patient bot that blocks the dive, ledgerwrong adds -Miss 0.1, ledgerrash drops -Patient, ledgerdodge steps back from the dive (no band).
	ledger = @('-Commission', 'res://data/commissions/variants/washer_ledger.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Patient')
	ledgerwrong = @('-Commission', 'res://data/commissions/variants/washer_ledger.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Patient', '-Miss', '0.1')
	ledgerrash = @('-Commission', 'res://data/commissions/variants/washer_ledger.tres', '-Opening', '3', '-Nine', '-Runs', '60')
	ledgerdodge = @('-Commission', 'res://data/commissions/variants/washer_ledger.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Patient', '-Dive', 'retreat')
	sleeve = @('-Commission', 'res://data/commissions/variants/rival_milliner.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Finisher', 'arm', '-Bite', '0.3')
	dunhead = @('-Commission', 'res://data/commissions/variants/dun_master.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Finisher', 'head', '-Tier', '2')
	# Plan 056 decision 890: week-2 sequel commissions at their draft-day tiers (opening 3). challenge = Serafina's challenge (tier 3), challengewrong adds -Miss 0.1, challengearm counters on the sword arm (record only). returnhat = Beatrice's three-topple spar at Bruno tier 5 (never strikes a staggered foe), returnbake = Guglielmo's first blood at Bruno tier 5. washhand = Nella's sword-hand errand at Bartolo tier 6 with a bot that counters and finishes on the sword-side top row, washhandnaive counters on the mid row (cuts the clothes).
	challenge = @('-Commission', 'res://data/commissions/variants/proxy_challenge.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '3')
	challengewrong = @('-Commission', 'res://data/commissions/variants/proxy_challenge.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '3', '-Miss', '0.1')
	challengearm = @('-Commission', 'res://data/commissions/variants/proxy_challenge.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '3', '-Counter', 'arm')
	returnhat = @('-Commission', 'res://data/commissions/variants/return_hatter.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Finisher', 'off', '-Tier', '5')
	returnhatwrong = @('-Commission', 'res://data/commissions/variants/return_hatter.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Finisher', 'off', '-Tier', '5', '-Miss', '0.1')
	returnbake = @('-Commission', 'res://data/commissions/variants/return_baker.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '5')
	returnbakewrong = @('-Commission', 'res://data/commissions/variants/return_baker.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '5', '-Miss', '0.1')
	washhand = @('-Commission', 'res://data/commissions/variants/washer_hand.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Counter', 'hand', '-Finisher', 'top', '-Tier', '6')
	washhandwrong = @('-Commission', 'res://data/commissions/variants/washer_hand.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Counter', 'hand', '-Finisher', 'top', '-Tier', '6', '-Miss', '0.1')
	washhandnaive = @('-Commission', 'res://data/commissions/variants/washer_hand.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Finisher', 'top', '-Tier', '6')
	# Plan 057 decision 962: week-2 commissions at their draft-day tiers (opening 3). swarm/swarmblind/swarmwrong = Cecilia's spar at Cornelia tier 1 (-Aim last: counters the guarded cell; -Spike 1: never reads the spike cover), spice* = Silvio's sword-arm errand at Cornelia tier 1 (spice never reads the cover, spicehint reads it, spicenaive counters mid), boot = Cornelia's leg errand at Lorenzo tier 4, dance* = Orsola's first blood at Agostino tier 5 (-Guard parry -Jitter 0; dancehold holds), bet* = Gasparo's spar at Guglielmo tier 4 (betstay never chases), pen = Leandro's sword-hand errand at Serafina tier 5. *wrong adds -Miss 0.1.
	swarm = @('-Commission', 'res://data/commissions/variants/swarm_customs.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Finisher', 'off', '-Aim', 'last', '-Tier', '1')
	swarmblind = @('-Commission', 'res://data/commissions/variants/swarm_customs.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Finisher', 'off', '-Aim', 'last', '-Spike', '1', '-Tier', '1')
	swarmwrong = @('-Commission', 'res://data/commissions/variants/swarm_customs.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Finisher', 'off', '-Aim', 'last', '-Tier', '1', '-Miss', '0.1')
	spice = @('-Commission', 'res://data/commissions/variants/spice_armband.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Counter', 'arm', '-Finisher', 'arm', '-Spike', '1', '-Tier', '1')
	spicehint = @('-Commission', 'res://data/commissions/variants/spice_armband.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Counter', 'arm', '-Finisher', 'arm', '-Tier', '1')
	spicenaive = @('-Commission', 'res://data/commissions/variants/spice_armband.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Finisher', 'arm', '-Tier', '1')
	spicewrong = @('-Commission', 'res://data/commissions/variants/spice_armband.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Counter', 'arm', '-Finisher', 'arm', '-Spike', '1', '-Tier', '1', '-Miss', '0.1')
	# R09g-3 (plan R10a decision 5232): this commission was swapped to provoke in R09g; the step stays as a flow baseline (its stat line), the old band was for the target-part condition and is not judged.
	boot = @('-Commission', 'res://data/commissions/variants/customs_boots.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Finisher', 'low', '-Tier', '4')
	bootwrong = @('-Commission', 'res://data/commissions/variants/customs_boots.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Finisher', 'low', '-Tier', '4', '-Miss', '0.1')
	dance = @('-Commission', 'res://data/commissions/variants/dance_beat.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Guard', 'parry', '-Jitter', '0', '-Tier', '5')
	dancehold = @('-Commission', 'res://data/commissions/variants/dance_beat.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '5')
	dancewrong = @('-Commission', 'res://data/commissions/variants/dance_beat.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '5', '-Miss', '0.1')
	bet = @('-Commission', 'res://data/commissions/variants/bet_falls.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Finisher', 'off', '-Tier', '4')
	betstay = @('-Commission', 'res://data/commissions/variants/bet_falls.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Finisher', 'off', '-Chase', '0', '-Tier', '4')
	betwrong = @('-Commission', 'res://data/commissions/variants/bet_falls.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Finisher', 'off', '-Tier', '4', '-Miss', '0.1')
	pen = @('-Commission', 'res://data/commissions/variants/noble_ledger.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Finisher', 'top', '-Tier', '5')
	penwrong = @('-Commission', 'res://data/commissions/variants/noble_ledger.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Finisher', 'top', '-Tier', '5', '-Miss', '0.1')
	# Plan 058c decision 1036: the boar drive commission (day 12 draft, tier 1, opening 3). drive = a bot that meets the charge at the middle of the window and finishes top, drivewrong = a clumsy hand (meets at the window start with jitter, -Miss 0.1, -Delay 0.25), driveblock = never meets (guards only; the evidence).
	drive = @('-Commission', 'res://data/commissions/variants/boar_drive.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '1', '-Finisher', 'top', '-Meet', 'mid')
	drivewrong = @('-Commission', 'res://data/commissions/variants/boar_drive.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '1', '-Finisher', 'top', '-Meet', 'start', '-MeetJitter', '0.25', '-Miss', '0.1', '-Delay', '0.25')
	driveblock = @('-Commission', 'res://data/commissions/variants/boar_drive.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '1', '-Finisher', 'top', '-Delay', '0.25')
	# Plan 066 decision 1627: chapter 1 key commission (Adele's hold errand at Agostino tier 2, opening 3, -Patient: counters only when the block count is full). sheath = the patient bot, sheathwrong adds -Miss 0.1, sheathrash drops -Patient (early touches cost points), sheathbeat = the beat bot (-Guard parry -Jitter 0.15; numbers only), sheathtiers = tiers 1, 2, 3 and last (numbers only for last).
	sheath = @('-Commission', 'res://data/commissions/story/sheath_adele.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '2', '-Patient')
	sheathwrong = @('-Commission', 'res://data/commissions/story/sheath_adele.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '2', '-Patient', '-Miss', '0.1')
	sheathrash = @('-Commission', 'res://data/commissions/story/sheath_adele.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '2')
	sheathbeat = @('-Commission', 'res://data/commissions/story/sheath_adele.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '2', '-Patient', '-Guard', 'parry', '-Jitter', '0.15')
	sheathtiers = @('-Commission', 'res://data/commissions/story/sheath_adele.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '1,2,3,last', '-Patient')
	# Plan 068 decision 1728: chapter 2 key commission (hat, hits only, Cornelia tier 2; hearingblind = the bot that misses the spike cover, hearingnaive = no finisher, hits the staggered opponent where it aims, hearingtiers = tiers 1, 2, 3 and last) and the side commission (first blood, Beatrice tier 4; marketbite = the bot that bites on feints; markettiers = tiers 4, 5 and last). Numbers only for last.
	hearing = @('-Commission', 'res://data/commissions/story/hearing_anselmo.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6', '-Finisher', 'top')
	hearingwrong = @('-Commission', 'res://data/commissions/story/hearing_anselmo.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6', '-Finisher', 'top', '-Miss', '0.1')
	hearingblind = @('-Commission', 'res://data/commissions/story/hearing_anselmo.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6', '-Finisher', 'top', '-Spike', '1')
	hearingnaive = @('-Commission', 'res://data/commissions/story/hearing_anselmo.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6')
	hearingtiers = @('-Commission', 'res://data/commissions/story/hearing_anselmo.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '5,last', '-Finisher', 'top')
	market = @('-Commission', 'res://data/commissions/story/market_silvio.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6')
	marketbite = @('-Commission', 'res://data/commissions/story/market_silvio.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6', '-Bite', '0.3')
	markettiers = @('-Commission', 'res://data/commissions/story/market_silvio.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '5,last')
	# Plan 068b decision 1819: chapter 3 key commission ledger_serafina.tres (spar vs Serafina, tier 5, no finisher so the bot never hits the toppled; sera3naive hits where it aims) and side commission amends_leandro.tres (hold vs Guglielmo, tier 5, -Patient; amendsrash drops -Patient). The step is named sera3* because ledger and ledgerwrong already belong to plan 049 (Lorenzo).
	sera3 = @('-Commission', 'res://data/commissions/story/ledger_serafina.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6', '-Finisher', 'off')
	sera3wrong = @('-Commission', 'res://data/commissions/story/ledger_serafina.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6', '-Finisher', 'off', '-Miss', '0.1')
	sera3naive = @('-Commission', 'res://data/commissions/story/ledger_serafina.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6')
	sera3tiers = @('-Commission', 'res://data/commissions/story/ledger_serafina.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '5,last', '-Finisher', 'off')
	amends = @('-Commission', 'res://data/commissions/story/amends_leandro.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6', '-Patient')
	amendswrong = @('-Commission', 'res://data/commissions/story/amends_leandro.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6', '-Patient', '-Miss', '0.1')
	amendsrash = @('-Commission', 'res://data/commissions/story/amends_leandro.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6')
	amendstiers = @('-Commission', 'res://data/commissions/story/amends_leandro.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '5,last', '-Patient')
	# Plan 070: chapter 4 key commission scar_nino.tres (target part = sword hand vs Bastiano, tier 1, hand-reading bot that finishes on the top row; nino4wrong adds -Miss, nino4naive drops -Counter hand, nino4tiers = 1, 2, 3, nino4parry = a beat bot with jitter) and side commission guild_matteo.tres (hold vs Cornelia, tier 3, patient bot like amends; matteo4wrong adds -Miss, matteo4rash drops -Patient, matteo4tiers = 3, 4, 5, last).
	nino4 = @('-Commission', 'res://data/commissions/story/scar_nino.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '3', '-Counter', 'hand', '-Finisher', 'top')
	nino4wrong = @('-Commission', 'res://data/commissions/story/scar_nino.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '3', '-Counter', 'hand', '-Finisher', 'top', '-Miss', '0.1')
	nino4naive = @('-Commission', 'res://data/commissions/story/scar_nino.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '3', '-Finisher', 'top')
	nino4tiers = @('-Commission', 'res://data/commissions/story/scar_nino.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '2,3', '-Counter', 'hand', '-Finisher', 'top')
	nino4parry = @('-Commission', 'res://data/commissions/story/scar_nino.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '3', '-Guard', 'parry', '-Jitter', '0.15', '-Counter', 'hand', '-Finisher', 'top')
	matteo4 = @('-Commission', 'res://data/commissions/story/guild_matteo.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6', '-Patient')
	matteo4wrong = @('-Commission', 'res://data/commissions/story/guild_matteo.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6', '-Patient', '-Miss', '0.1')
	matteo4rash = @('-Commission', 'res://data/commissions/story/guild_matteo.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6')
	matteo4tiers = @('-Commission', 'res://data/commissions/story/guild_matteo.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '5,last', '-Patient')
	# Plan 069 decision 1750: the tenth opponent Bastiano (borrowed hands) with the two test commissions under tests/fixtures/bastiano (not in data/). bastihand* = the sword-hand trial (self-set 7 x 3) at tier 1 with the hand-reading bot that finishes on the sword-side top row (-Counter hand -Finisher top; wrong adds -Miss 0.1; tiers = 1, 2, 3), bastidisarm* = the three-disarm trial at tier 2 with a beat bot (-Guard parry -Jitter 0.15; naive = -Counter disarm_naive hits every opened parry; tiers = 1, 2, 3). They print "stat,", "score,", "parts," (hand) and "disarm," (disarm) lines.
	bastihand = @('-Commission', 'res://tests/fixtures/bastiano/hand_trial.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '1', '-Counter', 'hand', '-Finisher', 'top')
	bastihandwrong = @('-Commission', 'res://tests/fixtures/bastiano/hand_trial.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '1', '-Counter', 'hand', '-Finisher', 'top', '-Miss', '0.1')
	bastihandtiers = @('-Commission', 'res://tests/fixtures/bastiano/hand_trial.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '1,2,3', '-Counter', 'hand', '-Finisher', 'top')
	bastidisarm = @('-Commission', 'res://tests/fixtures/bastiano/disarm_trial.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '2', '-Guard', 'parry', '-Jitter', '0.15', '-Counter', 'disarm')
	bastinaive = @('-Commission', 'res://tests/fixtures/bastiano/disarm_trial.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '2', '-Guard', 'parry', '-Jitter', '0.15', '-Counter', 'disarm_naive')
	bastidisarmtiers = @('-Commission', 'res://tests/fixtures/bastiano/disarm_trial.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '1,2,3', '-Guard', 'parry', '-Jitter', '0.15', '-Counter', 'disarm')
	# Plan 071 decision 1857: chapter 5 key commission (Bastiano disarm, Anselmo) with the same bot as bastidisarm (wrong adds -Miss 0.1; naive = disarm_naive; low = disarm_low; tiers = 1, 2, 3). Since the user's answer U1 (6 disarms) the reading hand does not strike a staggered Bastiano (-Finisher off): striking him then is a bleed and breaks the success.
	edict5 = @('-Commission', 'res://data/commissions/story/edict_anselmo.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '3', '-Guard', 'parry', '-Jitter', '0.15', '-Counter', 'disarm', '-Finisher', 'off')
	edict5wrong = @('-Commission', 'res://data/commissions/story/edict_anselmo.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '3', '-Guard', 'parry', '-Jitter', '0.15', '-Counter', 'disarm', '-Miss', '0.1', '-Finisher', 'off')
	edict5naive = @('-Commission', 'res://data/commissions/story/edict_anselmo.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '3', '-Guard', 'parry', '-Jitter', '0.15', '-Counter', 'disarm_naive', '-Finisher', 'off')
	edict5low = @('-Commission', 'res://data/commissions/story/edict_anselmo.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '3', '-Guard', 'parry', '-Jitter', '0.15', '-Counter', 'disarm_low', '-Finisher', 'off')
	edict5tiers = @('-Commission', 'res://data/commissions/story/edict_anselmo.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '2,3', '-Guard', 'parry', '-Jitter', '0.15', '-Counter', 'disarm', '-Finisher', 'off')
	# Plan 076 decision 2081: chain commissions in data/commissions/chains/ (dojo_1..4, fathers_sword_1..3) and sister_sword.tres, each at its last tier with opening 3; dojo1/2/4 and father1 finish on a chosen row, dojo3 hits the torso, father3 is the patient bot, father4 is the edict5 bot; *wrong adds -Miss, dojo1naive/father3rash/father4naive drop the reading.
	dojo1 = @('-Commission', 'res://data/commissions/chains/dojo_1.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6', '-Finisher', 'off')
	dojo1wrong = @('-Commission', 'res://data/commissions/chains/dojo_1.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6', '-Finisher', 'off', '-Miss', '0.1')
	dojo1naive = @('-Commission', 'res://data/commissions/chains/dojo_1.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6')
	# R09g-3 (plan R10a decision 5232): this commission was swapped to flourish in R09g; the step stays as a flow baseline (its stat line), the old band was for the target-part condition and is not judged.
	dojo2 = @('-Commission', 'res://data/commissions/chains/dojo_2.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6', '-Finisher', 'low')
	dojo2wrong = @('-Commission', 'res://data/commissions/chains/dojo_2.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6', '-Finisher', 'low', '-Miss', '0.1')
	dojo3 = @('-Commission', 'res://data/commissions/chains/dojo_3.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6')
	dojo3wrong = @('-Commission', 'res://data/commissions/chains/dojo_3.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6', '-Miss', '0.1')
	dojo4 = @('-Commission', 'res://data/commissions/chains/dojo_4.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6', '-Finisher', 'top')
	dojo4wrong = @('-Commission', 'res://data/commissions/chains/dojo_4.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6', '-Finisher', 'top', '-Miss', '0.1')
	father1 = @('-Commission', 'res://data/commissions/chains/fathers_sword_1.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '7', '-Counter', 'arm', '-Finisher', 'arm')
	father1wrong = @('-Commission', 'res://data/commissions/chains/fathers_sword_1.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '7', '-Counter', 'arm', '-Finisher', 'arm', '-Miss', '0.1')
	father2 = @('-Commission', 'res://data/commissions/chains/fathers_sword_2.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6')
	father2wrong = @('-Commission', 'res://data/commissions/chains/fathers_sword_2.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6', '-Miss', '0.1')
	father3 = @('-Commission', 'res://data/commissions/chains/fathers_sword_3.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '7', '-Patient')
	father3wrong = @('-Commission', 'res://data/commissions/chains/fathers_sword_3.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '7', '-Patient', '-Miss', '0.1')
	father3rash = @('-Commission', 'res://data/commissions/chains/fathers_sword_3.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '7')
	father4 = @('-Commission', 'res://data/commissions/variants/sister_sword.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '7', '-Guard', 'parry', '-Jitter', '0.15', '-Counter', 'disarm', '-Finisher', 'off')
	father4naive = @('-Commission', 'res://data/commissions/variants/sister_sword.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '7', '-Guard', 'parry', '-Jitter', '0.15', '-Counter', 'disarm_naive', '-Finisher', 'off')
	# Plan 076b decision 2093: recurring variants (draper_apron, bet_head, dance_shove at Guglielmo; sister_hat, milliner_hold, usurer_hand at Beatrice), last tier 6, opening 3; *wrong adds -Miss, widehold* is the patient bot (wideholdrash drops it), widehandnaive counters on the mid row.
	wideapron = @('-Commission', 'res://data/commissions/variants/draper_apron.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6')
	wideapronwrong = @('-Commission', 'res://data/commissions/variants/draper_apron.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6', '-Miss', '0.1')
	widehead = @('-Commission', 'res://data/commissions/variants/bet_head.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6', '-Finisher', 'head')
	wideheadwrong = @('-Commission', 'res://data/commissions/variants/bet_head.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6', '-Finisher', 'head', '-Miss', '0.1')
	wideshove = @('-Commission', 'res://data/commissions/variants/dance_shove.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6', '-Counter', 'arm', '-Finisher', 'arm')
	wideshovewrong = @('-Commission', 'res://data/commissions/variants/dance_shove.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6', '-Counter', 'arm', '-Finisher', 'arm', '-Miss', '0.1')
	widehat = @('-Commission', 'res://data/commissions/variants/sister_hat.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6', '-Finisher', 'top')
	widehatwrong = @('-Commission', 'res://data/commissions/variants/sister_hat.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6', '-Finisher', 'top', '-Miss', '0.1')
	widehold = @('-Commission', 'res://data/commissions/variants/milliner_hold.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6', '-Patient')
	wideholdwrong = @('-Commission', 'res://data/commissions/variants/milliner_hold.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6', '-Patient', '-Miss', '0.1')
	wideholdrash = @('-Commission', 'res://data/commissions/variants/milliner_hold.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6')
	widehand = @('-Commission', 'res://data/commissions/variants/usurer_hand.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6', '-Counter', 'hand', '-Finisher', 'top')
	widehandwrong = @('-Commission', 'res://data/commissions/variants/usurer_hand.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6', '-Counter', 'hand', '-Finisher', 'top', '-Miss', '0.1')
	widehandnaive = @('-Commission', 'res://data/commissions/variants/usurer_hand.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6', '-Finisher', 'top')
	# Plan 076c decision 2105: dyers chain (chains/dyers_1..3) and one-off variants at the day-end tier, opening 3; *wrong adds -Miss.
	dyers1 = @('-Commission', 'res://data/commissions/chains/dyers_1.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6', '-Counter', 'arm', '-Finisher', 'arm')
	dyers1wrong = @('-Commission', 'res://data/commissions/chains/dyers_1.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6', '-Counter', 'arm', '-Finisher', 'arm', '-Miss', '0.1')
	dyers2 = @('-Commission', 'res://data/commissions/chains/dyers_2.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6', '-Finisher', 'head')
	dyers2wrong = @('-Commission', 'res://data/commissions/chains/dyers_2.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6', '-Finisher', 'head', '-Miss', '0.1')
	dyers3 = @('-Commission', 'res://data/commissions/chains/dyers_3.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6', '-Finisher', 'low')
	dyers3wrong = @('-Commission', 'res://data/commissions/chains/dyers_3.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6', '-Finisher', 'low', '-Miss', '0.1')
	oncesilk = @('-Commission', 'res://data/commissions/variants/draper_silk.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6')
	oncesilkwrong = @('-Commission', 'res://data/commissions/variants/draper_silk.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6', '-Miss', '0.1')
	oncehat = @('-Commission', 'res://data/commissions/variants/guild_hat.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '7', '-Finisher', 'top')
	oncehatwrong = @('-Commission', 'res://data/commissions/variants/guild_hat.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '7', '-Finisher', 'top', '-Miss', '0.1')
	oncetoll = @('-Commission', 'res://data/commissions/variants/count_toll.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6')
	oncetollwrong = @('-Commission', 'res://data/commissions/variants/count_toll.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6', '-Miss', '0.1')
	oncepipe = @('-Commission', 'res://data/commissions/variants/hive_pipe.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '7', '-Counter', 'hand', '-Finisher', 'top')
	oncepipewrong = @('-Commission', 'res://data/commissions/variants/hive_pipe.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '7', '-Counter', 'hand', '-Finisher', 'top', '-Miss', '0.1')
	oncebooth = @('-Commission', 'res://data/commissions/variants/dance_booth.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6')
	onceboothwrong = @('-Commission', 'res://data/commissions/variants/dance_booth.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6', '-Miss', '0.1')
	oncesaffron = @('-Commission', 'res://data/commissions/variants/saffron_hand.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6', '-Counter', 'hand', '-Finisher', 'top')
	oncesaffronwrong = @('-Commission', 'res://data/commissions/variants/saffron_hand.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6', '-Counter', 'hand', '-Finisher', 'top', '-Miss', '0.1')
	oncefeud = @('-Commission', 'res://data/commissions/variants/easter_feud.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6', '-Finisher', 'head')
	oncefeudwrong = @('-Commission', 'res://data/commissions/variants/easter_feud.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6', '-Finisher', 'head', '-Miss', '0.1')
	# Plan 078 decision 2130: the eleventh opponent Rosanna (opponent_11, opening 3). rosa = tiers 1..5 hold bot (routes lines), rosaparry = the beat bot, rosaread = the reading hand (-Guard read: holds a sweep, parries every beat of a chain), rosahead = head counter with habit lines at tiers 1 and 5; rosamask* = the recurring commission clara_mask.tres at the last tier (head finisher; wrong adds -Miss 0.1; read adds -Guard read).
	rosa = @('-Opponent', 'res://data/opponents/opponent_11.tres', '-Opening', '3', '-Nine', '-Tier', '1,2,3,4,5', '-Runs', '40')
	rosaparry = @('-Opponent', 'res://data/opponents/opponent_11.tres', '-Opening', '3', '-Nine', '-Tier', '1,2,3,4,5', '-Runs', '40', '-Guard', 'parry', '-Jitter', '0.15')
	rosaread = @('-Opponent', 'res://data/opponents/opponent_11.tres', '-Opening', '3', '-Nine', '-Tier', '1,2,3,4,5', '-Runs', '40', '-Guard', 'read', '-Jitter', '0.15')
	rosahead = @('-Opponent', 'res://data/opponents/opponent_11.tres', '-Opening', '3', '-Nine', '-Tier', '1,5', '-Runs', '40', '-Counter', 'head', '-Habits')
	rosamask = @('-Commission', 'res://data/commissions/variants/clara_mask.tres', '-Opening', '3', '-Nine', '-Tier', 'last', '-Runs', '60', '-Finisher', 'head')
	rosamaskwrong = @('-Commission', 'res://data/commissions/variants/clara_mask.tres', '-Opening', '3', '-Nine', '-Tier', 'last', '-Runs', '60', '-Finisher', 'head', '-Miss', '0.1')
	rosamaskread = @('-Commission', 'res://data/commissions/variants/clara_mask.tres', '-Opening', '3', '-Nine', '-Tier', 'last', '-Runs', '60', '-Finisher', 'head', '-Guard', 'read', '-Jitter', '0.15')
	# Plan 094 decision 2249: Ines's sister S1 copy throw_match_s1_kept.tres (same spar duel as throw_match) at the last tier = Bartolo's 8th (opening 3); wrong adds -Miss 0.1.
	ines1spar = @('-Commission', 'res://data/commissions/variants/throw_match_s1_kept.tres', '-Opening', '3', '-Nine', '-Finisher', 'off', '-Runs', '60', '-Tier', 'last')
	ines1sparwrong = @('-Commission', 'res://data/commissions/variants/throw_match_s1_kept.tres', '-Opening', '3', '-Nine', '-Finisher', 'off', '-Runs', '60', '-Tier', 'last', '-Miss', '0.1')
	# Plan 079 decision 2263: carnival_1..3 and veteran_1..4 (data/commissions/chains/) at each tale's from_day tier, opening 3; *wrong adds -Miss 0.1, carn1naive/vet4naive drop the finisher, carn3read adds the reading guard.
	carn1 = @('-Commission', 'res://data/commissions/chains/carnival_1.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '1', '-Finisher', 'off')
	carn1wrong = @('-Commission', 'res://data/commissions/chains/carnival_1.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '1', '-Finisher', 'off', '-Miss', '0.1')
	carn1naive = @('-Commission', 'res://data/commissions/chains/carnival_1.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '1')
	carn2 = @('-Commission', 'res://data/commissions/chains/carnival_2.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '2', '-Counter', 'arm', '-Finisher', 'arm')
	carn2wrong = @('-Commission', 'res://data/commissions/chains/carnival_2.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '2', '-Counter', 'arm', '-Finisher', 'arm', '-Miss', '0.1')
	carn3 = @('-Commission', 'res://data/commissions/chains/carnival_3.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '3', '-Finisher', 'head')
	carn3wrong = @('-Commission', 'res://data/commissions/chains/carnival_3.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '3', '-Finisher', 'head', '-Miss', '0.1')
	carn3read = @('-Commission', 'res://data/commissions/chains/carnival_3.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '3', '-Finisher', 'head', '-Guard', 'read', '-Jitter', '0.15')
	vet1 = @('-Commission', 'res://data/commissions/chains/veteran_1.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6')
	vet1wrong = @('-Commission', 'res://data/commissions/chains/veteran_1.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6', '-Miss', '0.1')
	vet2 = @('-Commission', 'res://data/commissions/chains/veteran_2.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '5', '-Finisher', 'low')
	vet2wrong = @('-Commission', 'res://data/commissions/chains/veteran_2.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '5', '-Finisher', 'low', '-Miss', '0.1')
	vet3 = @('-Commission', 'res://data/commissions/chains/veteran_3.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6', '-Counter', 'hand', '-Finisher', 'top')
	vet3wrong = @('-Commission', 'res://data/commissions/chains/veteran_3.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6', '-Counter', 'hand', '-Finisher', 'top', '-Miss', '0.1')
	vet4 = @('-Commission', 'res://data/commissions/chains/veteran_4.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6', '-Finisher', 'off')
	vet4wrong = @('-Commission', 'res://data/commissions/chains/veteran_4.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6', '-Finisher', 'off', '-Miss', '0.1')
	vet4naive = @('-Commission', 'res://data/commissions/chains/veteran_4.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6')
	# Plan 080 decision 2281: lace_1..4 (data/commissions/chains/) at the opponent's last tier 6, opening 3; *wrong adds -Miss 0.1, lace4naive/lace4low swap the disarm counter for disarm_naive/disarm_low.
	lace1 = @('-Commission', 'res://data/commissions/chains/lace_1.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6', '-Finisher', 'low')
	lace1wrong = @('-Commission', 'res://data/commissions/chains/lace_1.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6', '-Finisher', 'low', '-Miss', '0.1')
	lace2 = @('-Commission', 'res://data/commissions/chains/lace_2.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6', '-Counter', 'arm', '-Finisher', 'arm')
	lace2wrong = @('-Commission', 'res://data/commissions/chains/lace_2.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6', '-Counter', 'arm', '-Finisher', 'arm', '-Miss', '0.1')
	lace3 = @('-Commission', 'res://data/commissions/chains/lace_3.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6')
	lace3wrong = @('-Commission', 'res://data/commissions/chains/lace_3.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6', '-Miss', '0.1')
	lace4 = @('-Commission', 'res://data/commissions/chains/lace_4.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6', '-Guard', 'parry', '-Jitter', '0.15', '-Counter', 'disarm', '-Finisher', 'off')
	lace4wrong = @('-Commission', 'res://data/commissions/chains/lace_4.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6', '-Guard', 'parry', '-Jitter', '0.15', '-Counter', 'disarm', '-Finisher', 'off', '-Miss', '0.1')
	lace4naive = @('-Commission', 'res://data/commissions/chains/lace_4.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6', '-Guard', 'parry', '-Jitter', '0.15', '-Counter', 'disarm_naive', '-Finisher', 'off')
	lace4low = @('-Commission', 'res://data/commissions/chains/lace_4.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6', '-Guard', 'parry', '-Jitter', '0.15', '-Counter', 'disarm_low', '-Finisher', 'off')
	# Plan 080c decision 2295: Raffaele pond (arm x opponent_01 tier 8) and two one-off commissions (disarm x opponent_05 tier 6, legs x opponent_01 tier 8), opening 3; *wrong adds -Miss 0.1.
	pond = @('-Commission', 'res://data/commissions/variants/raffaele_pond.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '8', '-Counter', 'arm', '-Finisher', 'arm')
	pondwrong = @('-Commission', 'res://data/commissions/variants/raffaele_pond.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '8', '-Counter', 'arm', '-Finisher', 'arm', '-Miss', '0.1')
	spicescale = @('-Commission', 'res://data/commissions/variants/silvio_scale.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6', '-Guard', 'parry', '-Jitter', '0.15', '-Counter', 'disarm', '-Finisher', 'off')
	spicescalewrong = @('-Commission', 'res://data/commissions/variants/silvio_scale.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6', '-Guard', 'parry', '-Jitter', '0.15', '-Counter', 'disarm', '-Finisher', 'off', '-Miss', '0.1')
	apiary = @('-Commission', 'res://data/commissions/variants/hive_hireling.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '8', '-Finisher', 'low')
	apiarywrong = @('-Commission', 'res://data/commissions/variants/hive_hireling.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '8', '-Finisher', 'low', '-Miss', '0.1')
	# Plan 082 decision 2336: the twelfth opponent Ferruccio (opponent_12, opening 3). ferr = tiers 1..5 hold bot (routes + cover lines), ferrblind = -Spike 1 (does not read the guard), ferrparry = beat bot, ferrhand = hand counter with habit lines at tiers 1 and 5; gown* = the recurring commission draper_gown.tres at the last tier (top finisher; wrong adds -Miss 0.1; blind adds -Spike 1).
	ferr = @('-Opponent', 'res://data/opponents/opponent_12.tres', '-Opening', '3', '-Nine', '-Tier', '1,2,3,4,5', '-Runs', '40')
	ferrblind = @('-Opponent', 'res://data/opponents/opponent_12.tres', '-Opening', '3', '-Nine', '-Tier', '1,2,3,4,5', '-Runs', '40', '-Spike', '1')
	ferrparry = @('-Opponent', 'res://data/opponents/opponent_12.tres', '-Opening', '3', '-Nine', '-Tier', '1,2,3,4,5', '-Runs', '40', '-Guard', 'parry', '-Jitter', '0.15')
	ferrhand = @('-Opponent', 'res://data/opponents/opponent_12.tres', '-Opening', '3', '-Nine', '-Tier', '1,5', '-Runs', '40', '-Counter', 'hand', '-Habits')
	gown = @('-Commission', 'res://data/commissions/variants/draper_gown.tres', '-Opening', '3', '-Nine', '-Tier', 'last', '-Runs', '60', '-Finisher', 'top')
	gownwrong = @('-Commission', 'res://data/commissions/variants/draper_gown.tres', '-Opening', '3', '-Nine', '-Tier', 'last', '-Runs', '60', '-Finisher', 'top', '-Miss', '0.1')
	gownblind = @('-Commission', 'res://data/commissions/variants/draper_gown.tres', '-Opening', '3', '-Nine', '-Tier', 'last', '-Runs', '60', '-Finisher', 'top', '-Spike', '1')
	# Plan 083 decision 2369: appeal_1..3 and town_gown_1..4 (data/commissions/chains/), opening 3. Tier is the day's tier (03/04/05 last, 12 by day); *wrong adds -Miss 0.1; appeal1rash drops -Patient; town2naive/town2low swap the disarm counter for disarm_naive/disarm_low.
	appeal1 = @('-Commission', 'res://data/commissions/chains/appeal_1.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', 'last', '-Patient')
	appeal1wrong = @('-Commission', 'res://data/commissions/chains/appeal_1.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', 'last', '-Patient', '-Miss', '0.1')
	appeal1rash = @('-Commission', 'res://data/commissions/chains/appeal_1.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', 'last')
	appeal2 = @('-Commission', 'res://data/commissions/chains/appeal_2.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '2,5')
	appeal2wrong = @('-Commission', 'res://data/commissions/chains/appeal_2.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '2,5', '-Miss', '0.1')
	appeal3 = @('-Commission', 'res://data/commissions/chains/appeal_3.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', 'last', '-Counter', 'arm', '-Finisher', 'arm')
	appeal3wrong = @('-Commission', 'res://data/commissions/chains/appeal_3.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', 'last', '-Counter', 'arm', '-Finisher', 'arm', '-Miss', '0.1')
	town1 = @('-Commission', 'res://data/commissions/chains/town_gown_1.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '1')
	town1wrong = @('-Commission', 'res://data/commissions/chains/town_gown_1.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '1', '-Miss', '0.1')
	town2 = @('-Commission', 'res://data/commissions/chains/town_gown_2.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', 'last', '-Guard', 'parry', '-Jitter', '0.15', '-Counter', 'disarm', '-Finisher', 'off')
	town2wrong = @('-Commission', 'res://data/commissions/chains/town_gown_2.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', 'last', '-Guard', 'parry', '-Jitter', '0.15', '-Counter', 'disarm', '-Finisher', 'off', '-Miss', '0.1')
	town2naive = @('-Commission', 'res://data/commissions/chains/town_gown_2.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', 'last', '-Guard', 'parry', '-Jitter', '0.15', '-Counter', 'disarm_naive', '-Finisher', 'off')
	town2low = @('-Commission', 'res://data/commissions/chains/town_gown_2.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', 'last', '-Guard', 'parry', '-Jitter', '0.15', '-Counter', 'disarm_low', '-Finisher', 'off')
	# R09g-3 (plan R10a decision 5232): this commission was swapped to flourish in R09g; the step stays as a flow baseline (its stat line), the old band was for the target-part condition and is not judged.
	town3 = @('-Commission', 'res://data/commissions/chains/town_gown_3.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '4', '-Finisher', 'low')
	town3wrong = @('-Commission', 'res://data/commissions/chains/town_gown_3.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '4', '-Finisher', 'low', '-Miss', '0.1')
	town4 = @('-Commission', 'res://data/commissions/chains/town_gown_4.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', 'last', '-Counter', 'arm', '-Finisher', 'arm')
	town4wrong = @('-Commission', 'res://data/commissions/chains/town_gown_4.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', 'last', '-Counter', 'arm', '-Finisher', 'arm', '-Miss', '0.1')
	# Plan 084 decision 2398: the thirteenth opponent Marzia (opponent_13, opening 3) and the recurring spar usurer_exam.tres. marz = tiers 1..5 with the meet-in-the-middle counter and habit lines; marzblock drops -Meet mid; marzclumsy = -Meet start with jitter; marzparry = marz + beat bot; exam* = the spar at the last tier (finisher off, meet mid); examwrong adds -Miss 0.1; examblock drops -Meet mid.
	marz = @('-Opponent', 'res://data/opponents/opponent_13.tres', '-Opening', '3', '-Nine', '-Tier', '1,2,3,4,5', '-Runs', '40', '-Meet', 'mid', '-Habits')
	marzblock = @('-Opponent', 'res://data/opponents/opponent_13.tres', '-Opening', '3', '-Nine', '-Tier', '1,2,3,4,5', '-Runs', '40', '-Habits')
	marzclumsy = @('-Opponent', 'res://data/opponents/opponent_13.tres', '-Opening', '3', '-Nine', '-Tier', '1,2,3,4,5', '-Runs', '40', '-Meet', 'start', '-MeetJitter', '0.25', '-Habits')
	marzparry = @('-Opponent', 'res://data/opponents/opponent_13.tres', '-Opening', '3', '-Nine', '-Tier', '1,2,3,4,5', '-Runs', '40', '-Meet', 'mid', '-Habits', '-Guard', 'parry', '-Jitter', '0.15')
	exam = @('-Commission', 'res://data/commissions/variants/usurer_exam.tres', '-Opening', '3', '-Nine', '-Tier', 'last', '-Runs', '60', '-Finisher', 'off', '-Meet', 'mid')
	examwrong = @('-Commission', 'res://data/commissions/variants/usurer_exam.tres', '-Opening', '3', '-Nine', '-Tier', 'last', '-Runs', '60', '-Finisher', 'off', '-Meet', 'mid', '-Miss', '0.1')
	examblock = @('-Commission', 'res://data/commissions/variants/usurer_exam.tres', '-Opening', '3', '-Nine', '-Tier', 'last', '-Runs', '60', '-Finisher', 'off')
	# Plan 086 decision 2466: the fourteenth opponent Ugo (opponent_14, opening 3) and the bet_hand.tres spar. ugo = tiers 1..5 with the chase bot; ugostay = -Chase 0 (same hand otherwise); ugoclose = ugo + close route + shove step; ugoshoved = ugoclose without -ShoveStep; ugobet = the spar at the last tier, finisher top; ugobetwrong adds -Miss 0.1.
	ugo = @('-Opponent', 'res://data/opponents/opponent_14.tres', '-Opening', '3', '-Nine', '-Tier', '1,2,3,4,5', '-Runs', '40', '-Chase', '1', '-Habits')
	ugostay = @('-Opponent', 'res://data/opponents/opponent_14.tres', '-Opening', '3', '-Nine', '-Tier', '1,2,3,4,5', '-Runs', '40', '-Chase', '0', '-Habits')
	ugoclose = @('-Opponent', 'res://data/opponents/opponent_14.tres', '-Opening', '3', '-Nine', '-Tier', '1,2,3,4,5', '-Runs', '40', '-Chase', '1', '-Habits', '-Route', 'close', '-ShoveStep')
	ugoshoved = @('-Opponent', 'res://data/opponents/opponent_14.tres', '-Opening', '3', '-Nine', '-Tier', '1,2,3,4,5', '-Runs', '40', '-Chase', '1', '-Habits', '-Route', 'close')
	ugobet = @('-Commission', 'res://data/commissions/variants/bet_hand.tres', '-Opening', '3', '-Nine', '-Tier', 'last', '-Runs', '60', '-Finisher', 'top')
	ugobetwrong = @('-Commission', 'res://data/commissions/variants/bet_hand.tres', '-Opening', '3', '-Nine', '-Tier', 'last', '-Runs', '60', '-Finisher', 'top', '-Miss', '0.1')
	# Plan 085 decision 2436: masterpiece and wedding chains (Marzia with -Meet mid except the hold) and the one-off draper_awning, opening 3. Tier is the day's tier (13: 46=1, 51=2, 55=4, 58=5; 03/07/11 last); *wrong adds -Miss 0.1; mast2rash drops -Patient; wed1naive/wed1low swap the disarm counter for disarm_naive/disarm_low.
	mast1 = @('-Commission', 'res://data/commissions/chains/masterpiece_1.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '1', '-Meet', 'mid', '-Counter', 'thrust')
	mast1wrong = @('-Commission', 'res://data/commissions/chains/masterpiece_1.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '1', '-Meet', 'mid', '-Counter', 'thrust', '-Miss', '0.1')
	mast2 = @('-Commission', 'res://data/commissions/chains/masterpiece_2.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '2', '-Patient')
	mast2wrong = @('-Commission', 'res://data/commissions/chains/masterpiece_2.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '2', '-Patient', '-Miss', '0.1')
	mast2rash = @('-Commission', 'res://data/commissions/chains/masterpiece_2.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '2')
	mast3 = @('-Commission', 'res://data/commissions/chains/masterpiece_3.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', 'last', '-Finisher', 'off', '-Meet', 'mid')
	mast3wrong = @('-Commission', 'res://data/commissions/chains/masterpiece_3.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', 'last', '-Finisher', 'off', '-Meet', 'mid', '-Miss', '0.1')
	wed1 = @('-Commission', 'res://data/commissions/chains/wedding_1.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '4', '-Guard', 'parry', '-Jitter', '0.15', '-Counter', 'disarm', '-Finisher', 'off', '-Meet', 'mid')
	wed1wrong = @('-Commission', 'res://data/commissions/chains/wedding_1.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '4', '-Guard', 'parry', '-Jitter', '0.15', '-Counter', 'disarm', '-Finisher', 'off', '-Meet', 'mid', '-Miss', '0.1')
	wed1naive = @('-Commission', 'res://data/commissions/chains/wedding_1.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '4', '-Guard', 'parry', '-Jitter', '0.15', '-Counter', 'disarm_naive', '-Finisher', 'off', '-Meet', 'mid')
	wed1low = @('-Commission', 'res://data/commissions/chains/wedding_1.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '4', '-Guard', 'parry', '-Jitter', '0.15', '-Counter', 'disarm_low', '-Finisher', 'off', '-Meet', 'mid')
	wed2 = @('-Commission', 'res://data/commissions/chains/wedding_2.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', 'last')
	wed2wrong = @('-Commission', 'res://data/commissions/chains/wedding_2.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', 'last', '-Miss', '0.1')
	wed3 = @('-Commission', 'res://data/commissions/chains/wedding_3.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', 'last', '-Finisher', 'top')
	wed3wrong = @('-Commission', 'res://data/commissions/chains/wedding_3.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', 'last', '-Finisher', 'top', '-Miss', '0.1')
	awning = @('-Commission', 'res://data/commissions/variants/draper_awning.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', 'last')
	awningwrong = @('-Commission', 'res://data/commissions/variants/draper_awning.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', 'last', '-Miss', '0.1')
	# Plan 087 decision 2516: relic/physician chains, opening 3 (relic2 patient + habits, relic4 parry + disarm counter like wed1).
	relic2 = @('-Commission', 'res://data/commissions/chains/relic_2.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', 'last', '-Patient', '-Habits')
	relic4 = @('-Commission', 'res://data/commissions/chains/relic_4.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '5', '-Guard', 'parry', '-Jitter', '0.15', '-Counter', 'disarm', '-Finisher', 'off')
	phys1 = @('-Commission', 'res://data/commissions/chains/physician_1.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', 'last', '-Finisher', 'off')
	# Plan R08a decision 5008: the bot does not know the extra conditions and plays as usual; read the "modscore," line (run with -Only r08athrust,r08aretreat; not in the -Stats list).
	r08athrust = @('-Commission', 'res://data/trials/r08a_no_thrust.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Counter', 'thrust')
	r08aretreat = @('-Commission', 'res://data/trials/r08a_no_retreat.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Dive', 'retreat')
	# Plan R08b decision 5022: the bot does not know the order; the "score," line is a baseline only (run with -Bots r08barm,r08bleg; not in the -Stats list).
	r08barm = @('-Commission', 'res://data/trials/r08b_arm_head.tres', '-Opening', '3', '-Nine', '-Runs', '60')
	r08bleg = @('-Commission', 'res://data/trials/r08b_leg_torso.tres', '-Opening', '3', '-Nine', '-Runs', '60')
	# Plan R08c decisions 5031 / 5032: the bot does not know the bell; read "modscore," and "score," as the floor (run with -Bots r08cfast,r08cfastlast,r08cslow,r08athrustarm; not in the -Stats list).
	r08cfast = @('-Commission', 'res://data/trials/r08c_before_feast.tres', '-Opening', '3', '-Nine', '-Runs', '60')
	r08cfastlast = @('-Commission', 'res://data/trials/r08c_before_feast.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', 'last')
	r08cslow = @('-Commission', 'res://data/trials/r08c_after_bell.tres', '-Opening', '3', '-Nine', '-Runs', '60')
	r08athrustarm = @('-Commission', 'res://data/trials/r08a_no_thrust.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Counter', 'arm')
	# Plan R08d decision 5044: provoke trials - plain bot (does not know the habit) and the bot that steps on the trigger and waits (-Provoke); r08ddiveflee is the bot that also backs away from the reaction (dodges never count); r08dnatural measures natural draws for R08f (run with -Bots ...; not in the -Stats list).
	r08dleg = @('-Commission', 'res://data/trials/r08d_hive_raise.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Habits')
	r08dlegwise = @('-Commission', 'res://data/trials/r08d_hive_raise.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Habits', '-Provoke', 'low')
	r08dshove = @('-Commission', 'res://data/trials/r08d_baker_shove.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Habits')
	r08dshovewise = @('-Commission', 'res://data/trials/r08d_baker_shove.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Habits', '-Route', 'close', '-ShoveStep', '-Provoke', 'on')
	r08ddive = @('-Commission', 'res://data/trials/r08d_rival_dive.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Habits')
	r08ddivewise = @('-Commission', 'res://data/trials/r08d_rival_dive.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Habits', '-Route', 'late', '-Provoke', 'on')
	r08ddiveflee = @('-Commission', 'res://data/trials/r08d_rival_dive.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Habits', '-Route', 'late', '-HabitDive', 'retreat', '-Provoke', 'on')
	r08dnatural = @('-Opponent', 'res://data/opponents/opponent_03.tres,res://data/opponents/opponent_08.tres,res://data/opponents/opponent_13.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Habits')
	# Plan R08f decision 5067: provoke real boards - plain bot (does not know the habit), wise bot (-Provoke; Lorenzo also -Route late), and r08fhatflee takes the same late route but backs away from Lorenzo's reaction (dodges never count); run with -Bots ...; not in the -Stats list.
	r08fbet = @('-Commission', 'res://data/commissions/variants/bet_head.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6', '-Finisher', 'head', '-Habits')
	r08fbetwise = @('-Commission', 'res://data/commissions/variants/bet_head.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6', '-Finisher', 'head', '-Habits', '-Route', 'close', '-ShoveStep', '-Provoke', 'on')
	r08fhat = @('-Commission', 'res://data/commissions/variants/after_hatter.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '2', '-Finisher', 'top', '-Habits')
	r08fhatwise = @('-Commission', 'res://data/commissions/variants/after_hatter.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '2', '-Finisher', 'top', '-Habits', '-Route', 'late', '-Provoke', 'on')
	r08fhatflee = @('-Commission', 'res://data/commissions/variants/after_hatter.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '2', '-Finisher', 'top', '-Habits', '-Route', 'late', '-HabitDive', 'retreat', '-Provoke', 'on')
	r08fbooth = @('-Commission', 'res://data/commissions/variants/dance_booth.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6', '-Habits')
	r08fboothwise = @('-Commission', 'res://data/commissions/variants/dance_booth.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6', '-Habits', '-Provoke', 'on')
	# Plan R09b decision 5124: throw bots of R06a S11 / S12 / S13 / S11b; run with tests\check.ps1 -Turn r09b -Bots r09bthrow1,r09bthrow5,r09bbaker,r09bthrowlate -Budget 450 -LogDir <dir> (throw lines are only in the step logs); not in the -Stats list.
	r09bthrow1 = @('-Commission', 'res://data/commissions/throw_match.tres', '-Finisher', 'off', '-Throw', 'ready', '-Opening', '1', '-Runs', '60')
	r09bthrow5 = @('-Commission', 'res://data/commissions/throw_match.tres', '-Finisher', 'off', '-Throw', 'ready', '-Tier', '5', '-Opening', '3', '-Runs', '60')
	r09bbaker = @('-Commission', 'res://data/commissions/variants/after_baker.tres', '-Finisher', 'off', '-Throw', 'ready', '-Tier', '2', '-Opening', '3', '-Runs', '60')
	r09bthrowlate = @('-Commission', 'res://data/commissions/throw_match.tres', '-Finisher', 'off', '-Throw', '30', '-Route', 'hold,late', '-Opening', '1', '-Runs', '60')
	# Plan R09d decision 5141: close-finish trials - plain bot, the taught hand (stay close, -Route close) and stepping in on stagger (-CloseFinish), both with a 0.25 s human reaction per gate (run with -Bots ...; not in the -Stats list).
	r09dmask = @('-Commission', 'res://data/trials/r09d_close_mask.tres', '-Opening', '3', '-Nine', '-Runs', '60')
	r09dmaskclose = @('-Commission', 'res://data/trials/r09d_close_mask.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Route', 'close', '-FinishReact', '0.25')
	r09dmaskstep = @('-Commission', 'res://data/trials/r09d_close_mask.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-CloseFinish', '-FinishReact', '0.25')
	r09dlegs = @('-Commission', 'res://data/trials/r09d_close_legs.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Finisher', 'low')
	r09dlegsclose = @('-Commission', 'res://data/trials/r09d_close_legs.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Finisher', 'low', '-Route', 'close', '-FinishReact', '0.25')
	r09dlegsstep = @('-Commission', 'res://data/trials/r09d_close_legs.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Finisher', 'low', '-CloseFinish', '-FinishReact', '0.25')
	# Plan R09d decision 5141: habit-avoid trials - plain bot; r09dshoveclose camps in close (-Route close).
	r09dscold = @('-Commission', 'res://data/trials/r09d_avoid_scold.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Habits')
	r09dshove = @('-Commission', 'res://data/trials/r09d_avoid_shove.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Habits')
	r09dshoveclose = @('-Commission', 'res://data/trials/r09d_avoid_shove.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Habits', '-Route', 'close')
	# Plan R09e decision 5150: flourish trials - plain bot, the parry + lunge hand (-Guard read -Lunge mid -Provoke on), the head + lunge hand (-Lunge mid -Provoke bighead) and parry only (run with -Bots ...; not in the -Stats list).
	r09eball = @('-Commission', 'res://data/trials/r09e_crowd_ball.tres', '-Opening', '3', '-Nine', '-Runs', '60')
	r09eballwise = @('-Commission', 'res://data/trials/r09e_crowd_ball.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Guard', 'read', '-Jitter', '0.15', '-Lunge', 'mid', '-Provoke', 'on')
	r09eballhead = @('-Commission', 'res://data/trials/r09e_crowd_ball.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Lunge', 'mid', '-Provoke', 'bighead')
	r09eballparry = @('-Commission', 'res://data/trials/r09e_crowd_ball.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Guard', 'read', '-Jitter', '0.15')
	r09eguild = @('-Commission', 'res://data/trials/r09e_crowd_guild.tres', '-Opening', '3', '-Nine', '-Runs', '60')
	r09eguildwise = @('-Commission', 'res://data/trials/r09e_crowd_guild.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Guard', 'read', '-Jitter', '0.15', '-Lunge', 'mid', '-Provoke', 'on')
	r09eguildhead = @('-Commission', 'res://data/trials/r09e_crowd_guild.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Lunge', 'mid', '-Provoke', 'bighead')
	r09eguildparry = @('-Commission', 'res://data/trials/r09e_crowd_guild.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Guard', 'read', '-Jitter', '0.15')
	# Plan R09e2 decision 5163: the all-three hand (parry + head after a big swing + lunge) - one of each kind earns the three claps.
	r09eballall = @('-Commission', 'res://data/trials/r09e_crowd_ball.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Guard', 'read', '-Jitter', '0.15', '-Lunge', 'mid', '-Provoke', 'bighead')
	r09eguildall = @('-Commission', 'res://data/trials/r09e_crowd_guild.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Guard', 'read', '-Jitter', '0.15', '-Lunge', 'mid', '-Provoke', 'bighead')
	# Plan R09f decision 5178: the swapped-modifier commissions, only with -Bots (not in the -Stats list). -FinishReact 0.25 = a human's reaction per gate; -CloseAt n = step in late (posture n or less) and stay.
	r09fvet = @('-Commission', 'res://data/commissions/chains/veteran_1.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6', '-Habits')
	r09fvetstep = @('-Commission', 'res://data/commissions/chains/veteran_1.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6', '-Habits', '-CloseFinish', '-FinishReact', '0.25')
	r09fvetstay = @('-Commission', 'res://data/commissions/chains/veteran_1.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6', '-Habits', '-Route', 'close', '-FinishReact', '0.25')
	r09fdyersstep = @('-Commission', 'res://data/commissions/chains/dyers_1.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6', '-Counter', 'arm', '-Finisher', 'arm', '-CloseFinish', '-FinishReact', '0.25')
	r09fdance = @('-Commission', 'res://data/commissions/variants/dance_beat.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '5', '-Habits')
	r09fdanceparry = @('-Commission', 'res://data/commissions/variants/dance_beat.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '5', '-Guard', 'parry', '-Jitter', '0.15', '-Habits')
	r09fbelt = @('-Commission', 'res://data/commissions/variants/draper_belt.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '8')
	r09fappeal = @('-Commission', 'res://data/commissions/chains/appeal_2.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '2')
	r09fappeallate = @('-Commission', 'res://data/commissions/chains/appeal_2.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '2', '-Route', 'late')
	# Plan R09g decision 5194: real crowd boards (plain / all three feats) and the provoke board customs_boots (plain / wise / flee); run with -Bots ...; not in the -Stats list.
	r09gtown = @('-Commission', 'res://data/commissions/chains/town_gown_3.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '4')
	r09gtownall = @('-Commission', 'res://data/commissions/chains/town_gown_3.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '4', '-Guard', 'read', '-Jitter', '0.15', '-Lunge', 'mid', '-Provoke', 'bighead')
	r09grelic = @('-Commission', 'res://data/commissions/chains/relic_3.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '5')
	r09grelicall = @('-Commission', 'res://data/commissions/chains/relic_3.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '5', '-Guard', 'read', '-Jitter', '0.15', '-Lunge', 'mid', '-Provoke', 'bighead')
	r09gdojo = @('-Commission', 'res://data/commissions/chains/dojo_2.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6')
	r09gdojoall = @('-Commission', 'res://data/commissions/chains/dojo_2.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6', '-Guard', 'read', '-Jitter', '0.15', '-Lunge', 'mid', '-Provoke', 'bighead')
	r09gboot = @('-Commission', 'res://data/commissions/variants/customs_boots.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '4', '-Finisher', 'low', '-Habits')
	r09gbootwise = @('-Commission', 'res://data/commissions/variants/customs_boots.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '4', '-Finisher', 'low', '-Habits', '-Route', 'late', '-Provoke', 'on')
	r09gbootflee = @('-Commission', 'res://data/commissions/variants/customs_boots.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '4', '-Finisher', 'low', '-Habits', '-Route', 'late', '-HabitDive', 'retreat', '-Provoke', 'on')
	# Plan R09i: the four crowd boards with per-board recipes (plain / all feats); run with -Bots ...; not in the -Stats list.
	r09itown = @('-Commission', 'res://data/commissions/chains/town_gown_3.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '4')
	r09itownall = @('-Commission', 'res://data/commissions/chains/town_gown_3.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '4', '-Guard', 'read', '-Jitter', '0.15', '-Lunge', 'mid', '-Provoke', 'hand', '-Habits')
	r09irelic = @('-Commission', 'res://data/commissions/chains/relic_3.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '5')
	r09irelicall = @('-Commission', 'res://data/commissions/chains/relic_3.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '5', '-Guard', 'read', '-Jitter', '0.15', '-Provoke', 'bighead', '-Habits')
	r09idojo = @('-Commission', 'res://data/commissions/chains/dojo_2.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6')
	r09idojoall = @('-Commission', 'res://data/commissions/chains/dojo_2.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6', '-Guard', 'read', '-Jitter', '0.15', '-Provoke', 'recipe', '-Habits')
	r09iguild = @('-Commission', 'res://data/trials/r09e_crowd_guild.tres', '-Opening', '3', '-Nine', '-Runs', '60')
	r09iguildall = @('-Commission', 'res://data/trials/r09e_crowd_guild.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Guard', 'read', '-Jitter', '0.15', '-Provoke', 'mid', '-Meet', 'mid', '-Habits')
	# Plan R10a decision 5229: trial gauge boards with one modifier (hold + no touch, spar + before the bell, sequence + close finish); run with -Bots ...; not in the -Stats list.
	r10ahold = @('-Commission', 'res://data/trials/r10a_hold_untouched.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Patient')
	r10aholdwrong = @('-Commission', 'res://data/trials/r10a_hold_untouched.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Patient', '-Miss', '0.1')
	r10aspar = @('-Commission', 'res://data/trials/r10a_spar_bell.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Finisher', 'off')
	r10asparwrong = @('-Commission', 'res://data/trials/r10a_spar_bell.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Finisher', 'off', '-Miss', '0.1')
	r10aseq = @('-Commission', 'res://data/trials/r10a_seq_close.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Finisher', 'low')
	r10aseqstep = @('-Commission', 'res://data/trials/r10a_seq_close.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Finisher', 'low', '-CloseFinish', '-FinishReact', '0.25')
	# Plan R10c decision 5262: lace_2 with a thrust ban; r10clace2 is lace2 without -Counter arm (default mid counter thrusts after a centre block).
	r10clace2 = @('-Commission', 'res://data/commissions/chains/lace_2.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6', '-Finisher', 'arm')
	# Plan R10d decision 5282: the extra-order copy of a real board (-Extra). betx = bet on the copy (no-touch extra since R11r2 5336).
	betx = @('-Commission', 'res://data/commissions/variants/bet_falls.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Finisher', 'off', '-Tier', '4', '-Extra')
	# Plan R11a decision 5308: Nella's real board on the extra-order copy. washx = ledger on the copy (the default mid counter thrusts: the unknowing hand), washxarm = the knowing hand (arm counter and finisher).
	washx = @('-Commission', 'res://data/commissions/variants/washer_ledger.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Patient', '-Extra')
	washxarm = @('-Commission', 'res://data/commissions/variants/washer_ledger.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Patient', '-Counter', 'arm', '-Finisher', 'arm', '-Extra')
	# Plan R11b decision 5315: lace_1 as sequence + close finish. r11blace = lace1 (the unknowing hand: mid counter, finishes at engage), r11blacestep = arm counter + step in on the stagger (the taught hand).
	r11blace = @('-Commission', 'res://data/commissions/chains/lace_1.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6', '-Finisher', 'low')
	r11blacestep = @('-Commission', 'res://data/commissions/chains/lace_1.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6', '-Finisher', 'low', '-Counter', 'arm', '-CloseFinish', '-FinishReact', '0.25')
	# Plan R12b decision 5387: signature-finish trials - plain bot (the unknowing hand) and the knowing hand (-SigFinish: the toppling graze only inside the signature pattern) with a 0.25 s human reaction; run with -Bots ...; not in the -Stats list.
	r12bbaker = @('-Commission', 'res://data/trials/r12b_sig_baker.tres', '-Opening', '3', '-Nine', '-Runs', '60')
	r12bbakersig = @('-Commission', 'res://data/trials/r12b_sig_baker.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-SigFinish', '-FinishReact', '0.25')
	r12bbeat = @('-Commission', 'res://data/trials/r12b_sig_beat.tres', '-Opening', '3', '-Nine', '-Runs', '60')
	r12bbeatsig = @('-Commission', 'res://data/trials/r12b_sig_beat.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-SigFinish', '-FinishReact', '0.25')
	r12bcover = @('-Commission', 'res://data/trials/r12b_sig_cover.tres', '-Opening', '3', '-Nine', '-Runs', '60')
	r12bcoversig = @('-Commission', 'res://data/trials/r12b_sig_cover.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-SigFinish', '-FinishReact', '0.25')
	# Plan R13a decision 5408: the 12-19 twin boards on the arm-counter bot (first-day opening 1 and the data's own, base), so the measure can be compared; run with -Bots ...; not in the -Stats list.
	r13aemilio = @('-Commission', 'res://data/commissions/first_blood.tres', '-Nine', '-Tier', '1', '-Counter', 'arm', '-Finisher', 'top', '-Opening', '1,base', '-Runs', '30')
	r13aclara = @('-Commission', 'res://data/commissions/feather_cut.tres', '-Nine', '-Tier', '1', '-Counter', 'arm', '-Finisher', 'top', '-Opening', '1,base', '-Runs', '30')
	r13aines = @('-Commission', 'res://data/commissions/throw_match.tres', '-Nine', '-Tier', '1', '-Counter', 'arm', '-Finisher', 'top', '-Opening', '1,base', '-Runs', '30')
	r13aemiliomiss = @('-Commission', 'res://data/commissions/first_blood.tres', '-Nine', '-Tier', '1', '-Counter', 'arm', '-Finisher', 'top', '-Opening', '1,base', '-Runs', '30', '-Miss', '0.1')
	r13aclaramiss = @('-Commission', 'res://data/commissions/feather_cut.tres', '-Nine', '-Tier', '1', '-Counter', 'arm', '-Finisher', 'top', '-Opening', '1,base', '-Runs', '30', '-Miss', '0.1')
	r13aclaraarm = @('-Commission', 'res://data/commissions/feather_cut.tres', '-Nine', '-Tier', '1', '-Counter', 'arm', '-Finisher', 'top', '-Opening', '1', '-Runs', '60')
	r13aclarahat = @('-Commission', 'res://data/commissions/feather_cut.tres', '-Nine', '-Tier', '1', '-Counter', 'hand', '-Finisher', 'top', '-Opening', '1', '-Runs', '60')
	# Plan R13b decision 5411 · 5413: the two new boards and the guild_hat with graze_penalty on (Bruno's day-22 screen tier 7; the *4 steps are the reserve at tier 4); not in the -Stats list.
	r13bsweep = @('-Commission', 'res://data/commissions/variants/master_sweep.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '7', '-Habits', '-Provoke', 'low')
	r13bsplash = @('-Commission', 'res://data/commissions/variants/porter_splash.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '7', '-Finisher', 'off', '-Throw', 'ready')
	r13bguildhat = @('-Commission', 'res://data/commissions/variants/guild_hat.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '7', '-Counter', 'hand', '-Finisher', 'top', '-Early', '0.2')
	r13bsweep4 = @('-Commission', 'res://data/commissions/variants/master_sweep.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '4', '-Habits', '-Provoke', 'low')
	r13bsplash4 = @('-Commission', 'res://data/commissions/variants/porter_splash.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '4', '-Finisher', 'off', '-Throw', 'ready')
	# Plan R13b2 decision 5415 · 5417 · 5418: the six boards with graze_penalty on (each at its day's screen tier; *arm = the old arm-graze hand for E5); not in the -Stats list.
	r13b2saffron = @('-Commission', 'res://data/commissions/variants/saffron_hand.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Early', '0.2', '-Tier', '6', '-Counter', 'hand', '-Finisher', 'top')
	r13b2usurer = @('-Commission', 'res://data/commissions/variants/usurer_hand_s1_done.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Early', '0.2', '-Tier', '6', '-Counter', 'hand', '-Finisher', 'top')
	r13b2vet2 = @('-Commission', 'res://data/commissions/chains/veteran_2.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Early', '0.2', '-Tier', '5', '-Counter', 'low', '-Finisher', 'low')
	r13b2appeal = @('-Commission', 'res://data/commissions/chains/appeal_2.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Early', '0.2', '-Tier', '2', '-Counter', 'thrust')
	r13b2saffronarm = @('-Commission', 'res://data/commissions/variants/saffron_hand.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Early', '0.2', '-Tier', '6', '-Counter', 'arm', '-Finisher', 'top')
	r13b2usurerarm = @('-Commission', 'res://data/commissions/variants/usurer_hand_s1_done.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Early', '0.2', '-Tier', '6', '-Counter', 'arm', '-Finisher', 'top')
	r13b2shove = @('-Commission', 'res://data/commissions/variants/dance_shove_s1_done.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Early', '0.2', '-Tier', '6', '-Counter', 'arm', '-Finisher', 'arm')
	# Plan R13d decision 5423 and 5424: intent trials (knowing / lazy hands) and the torso check of R13b2-6; not in the -Stats list.
	r13dhat = @('-Commission', 'res://data/trials/r13d_intent_hat.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Early', '0.2', '-Counter', 'hand', '-Finisher', 'top')
	r13dhatlazy = @('-Commission', 'res://data/trials/r13d_intent_hat.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Early', '0.2', '-Counter', 'arm', '-Finisher', 'top')
	r13dspread = @('-Commission', 'res://data/trials/r13d_intent_spread.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Early', '0.2', '-Counter', 'spread')
	r13dspreadlazy = @('-Commission', 'res://data/trials/r13d_intent_spread.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Early', '0.2', '-Counter', 'arm')
	r13dbig = @('-Commission', 'res://data/trials/r13d_intent_big.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Early', '0.2', '-Counter', 'arm', '-Finisher', 'top', '-BigFinish', '-FinishReact', '0.25')
	r13dbiglazy = @('-Commission', 'res://data/trials/r13d_intent_big.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Early', '0.2', '-Counter', 'arm', '-Finisher', 'top')
	r13dtorsoappeal = @('-Commission', 'res://data/commissions/chains/appeal_2.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Early', '0.2', '-Tier', '2', '-Counter', 'thrust', '-AddIntent', 'only:2')
	r13dtorsospread = @('-Commission', 'res://data/commissions/chains/appeal_2.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Early', '0.2', '-Tier', '2', '-Counter', 'thrust', '-AddIntent', 'spread:3')
	r13b2lace2 = @('-Commission', 'res://data/commissions/chains/lace_2.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Early', '0.2', '-Tier', '6', '-Counter', 'arm', '-Finisher', 'arm')
	# Plan R13f decision 5435: first touch trials (knowing hand, lazy arm / thrust hands); not in the -Stats list.
	r13flegs = @('-Commission', 'res://data/trials/r13f_touch_legs.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Early', '0.2', '-Counter', 'low', '-Finisher', 'low')
	r13flegsarm = @('-Commission', 'res://data/trials/r13f_touch_legs.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Early', '0.2', '-Counter', 'arm', '-Finisher', 'top')
	r13flegsthrust = @('-Commission', 'res://data/trials/r13f_touch_legs.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Early', '0.2', '-Counter', 'thrust')
	r13fhand = @('-Commission', 'res://data/trials/r13f_touch_hand.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Early', '0.2', '-Counter', 'hand', '-Finisher', 'top')
	r13fhandarm = @('-Commission', 'res://data/trials/r13f_touch_hand.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Early', '0.2', '-Counter', 'arm', '-Finisher', 'top')
	r13fhandthrust = @('-Commission', 'res://data/trials/r13f_touch_hand.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Early', '0.2', '-Counter', 'thrust')
	# Plan R13g decision 5458: Ines ladder 2a/2b at the last day of each window (day 9 = tier 6, day 7 = tier 5); not in the -Stats list.
	r13gtopple = @('-Commission', 'res://data/commissions/variants/ines_topple.tres', '-Opening', '3', '-Nine', '-Finisher', 'off', '-Runs', '60', '-Tier', '6')
	r13gfair = @('-Commission', 'res://data/commissions/variants/ines_fair.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '5', '-Guard', 'parry', '-Jitter', '0.15', '-Counter', 'disarm', '-Finisher', 'off')
	# Plan R13i2 decisions 5490 5491: easy disarm / easy crowd.
	r13i2straw = @('-Commission', 'res://data/commissions/variants/straw_credit.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '1', '-Guard', 'parry', '-Jitter', '0.15', '-Counter', 'disarm', '-Finisher', 'off')
	r13i2crowd = @('-Commission', 'res://data/commissions/variants/busker_song.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '3', '-Guard', 'read', '-Jitter', '0.15', '-Provoke', 'recipe', '-Habits')
	# Plan R13j decisions 5510 5511: side pick (sequence / hold / crowd / disarm).
	r13jbusker = @('-Commission', 'res://data/commissions/variants/pair_busker.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6', '-Counter', 'spread')
	r13jstraw = @('-Commission', 'res://data/commissions/variants/pair_straw.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6', '-Patient')
	r13jstall = @('-Commission', 'res://data/commissions/variants/straw_stall.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '5', '-Guard', 'read', '-Jitter', '0.15', '-Provoke', 'recipe', '-Habits')
	r13jballad = @('-Commission', 'res://data/commissions/variants/busker_ballad.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6', '-Guard', 'parry', '-Jitter', '0.15', '-Counter', 'disarm', '-Finisher', 'off')
	# Plan R13k decision 5521: pre-measure first touch / intent / moments on real boards (no data change).
	r13kpoorlegs2 = @('-Commission', 'res://data/commissions/variants/first_blood_poor.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Early', '0.2', '-Tier', '2', '-AddTouch', '5', '-Counter', 'low', '-Finisher', 'low')
	r13kpoorhand2 = @('-Commission', 'res://data/commissions/variants/first_blood_poor.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Early', '0.2', '-Tier', '2', '-AddTouch', '4', '-Counter', 'hand', '-Finisher', 'top')
	r13kpoorlegs5 = @('-Commission', 'res://data/commissions/variants/first_blood_poor.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Early', '0.2', '-Tier', '5', '-AddTouch', '5', '-Counter', 'low', '-Finisher', 'low')
	r13kpoorhand5 = @('-Commission', 'res://data/commissions/variants/first_blood_poor.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Early', '0.2', '-Tier', '5', '-AddTouch', '4', '-Counter', 'hand', '-Finisher', 'top')
	r13kproxylegs = @('-Commission', 'res://data/commissions/variants/proxy_challenge.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Early', '0.2', '-Tier', '3', '-AddTouch', '5', '-Counter', 'low', '-Finisher', 'low')
	r13kproxyhand = @('-Commission', 'res://data/commissions/variants/proxy_challenge.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Early', '0.2', '-Tier', '3', '-AddTouch', '4', '-Counter', 'hand', '-Finisher', 'top')
	r13kusurer1 = @('-Commission', 'res://data/commissions/variants/first_blood_usurer.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Early', '0.2', '-Tier', '1', '-AddIntent', 'spread:3', '-Counter', 'spread')
	r13kusurer6 = @('-Commission', 'res://data/commissions/variants/first_blood_usurer.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Early', '0.2', '-Tier', '6', '-AddIntent', 'spread:3', '-Counter', 'spread')
	r13kbaker = @('-Commission', 'res://data/commissions/variants/return_baker.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Early', '0.2', '-Tier', '5', '-AddIntent', 'spread:3', '-Counter', 'spread')
	r13kdance = @('-Commission', 'res://data/commissions/variants/dance_beat.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Early', '0.2', '-Tier', '5', '-AddIntent', 'spread:3', '-Counter', 'spread')
	r13kboarhat = @('-Commission', 'res://data/commissions/variants/boar_drive.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Early', '0.2', '-Tier', '1', '-AddIntent', 'only:1', '-Counter', 'hand', '-Finisher', 'top')
	r13kmomfirst = @('-Commission', 'res://data/commissions/first_blood.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Early', '0.2', '-Tier', '1', '-Moments', '-Counter', 'arm', '-Finisher', 'top')
	r13kmomfeather = @('-Commission', 'res://data/commissions/feather_cut.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Early', '0.2', '-Tier', '1', '-Moments', '-Counter', 'hand', '-Finisher', 'top')
	r13kmomthrow = @('-Commission', 'res://data/commissions/throw_match.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Early', '0.2', '-Tier', '1', '-Moments', '-Finisher', 'off', '-Throw', 'ready')
	r13k2feather = @('-Commission', 'res://data/commissions/feather_cut.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Early', '0.2', '-Tier', '1', '-Moments', '-Counter', 'hand', '-Finisher', 'top')
	r13k2feather5 = @('-Commission', 'res://data/commissions/feather_cut.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Early', '0.2', '-Tier', '5', '-Moments', '-Counter', 'hand', '-Finisher', 'top')
	r13k2featherlazy = @('-Commission', 'res://data/commissions/feather_cut.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Early', '0.2', '-Tier', '1', '-Moments', '-Counter', 'arm', '-Finisher', 'top')
	r13k2usurer1 = @('-Commission', 'res://data/commissions/variants/first_blood_usurer.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Early', '0.2', '-Tier', '1', '-Moments', '-Counter', 'spread')
	r13k2usurer6 = @('-Commission', 'res://data/commissions/variants/first_blood_usurer.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Early', '0.2', '-Tier', '6', '-Moments', '-Counter', 'spread')
	r13k2usurerlazy = @('-Commission', 'res://data/commissions/variants/first_blood_usurer.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Early', '0.2', '-Tier', '1', '-Moments', '-Counter', 'arm', '-Finisher', 'top')
	r13k2proxylegs = @('-Commission', 'res://data/commissions/variants/proxy_challenge.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Early', '0.2', '-Tier', '3', '-Moments', '-Counter', 'low', '-Finisher', 'low')
	r13k2proxyarm = @('-Commission', 'res://data/commissions/variants/proxy_challenge.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Early', '0.2', '-Tier', '3', '-Moments', '-Counter', 'arm', '-Finisher', 'top')
	r13k2proxythrust = @('-Commission', 'res://data/commissions/variants/proxy_challenge.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Early', '0.2', '-Tier', '3', '-Counter', 'thrust')
	r13k2proxylate = @('-Commission', 'res://data/commissions/variants/proxy_challenge.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Early', '0.2', '-Tier', '6', '-Moments', '-Counter', 'low', '-Finisher', 'low')
	# Plan R13k3 decision 5539: disarm board porter_bolt, moment lines on master_sweep / bet_head / porter_bolt (two hands each). boltmiss uses -Jitter 0.3 because -Miss does not reach the parry guard.
	r13k3bolt = @('-Commission', 'res://data/commissions/variants/porter_bolt.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Moments', '-Tier', '6', '-Guard', 'parry', '-Jitter', '0.15', '-Counter', 'disarm', '-Finisher', 'off')
	r13k3boltmiss = @('-Commission', 'res://data/commissions/variants/porter_bolt.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Moments', '-Tier', '6', '-Guard', 'parry', '-Jitter', '0.3', '-Counter', 'disarm', '-Finisher', 'off')
	r13k3sweep = @('-Commission', 'res://data/commissions/variants/master_sweep.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Moments', '-Tier', '7', '-Habits', '-Provoke', 'low')
	r13k3sweepparry = @('-Commission', 'res://data/commissions/variants/master_sweep.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Moments', '-Tier', '7', '-Habits', '-Provoke', 'low', '-Guard', 'parry', '-Jitter', '0.15')
	r13k3bet = @('-Commission', 'res://data/commissions/variants/bet_head.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Moments', '-Tier', '6', '-Finisher', 'head', '-Habits', '-Route', 'close', '-ShoveStep', '-Provoke', 'on')
	r13k3betparry = @('-Commission', 'res://data/commissions/variants/bet_head.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Moments', '-Tier', '6', '-Finisher', 'head', '-Habits', '-Route', 'close', '-ShoveStep', '-Provoke', 'on', '-Guard', 'parry', '-Jitter', '0.15')
	r13k3boltalt = @('-Commission', 'res://data/commissions/variants/porter_bolt.tres', '-Opponent', 'res://data/opponents/opponent_05.tres,res://data/opponents/opponent_08.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Moments', '-Tier', '6', '-Guard', 'parry', '-Jitter', '0.15', '-Counter', 'disarm', '-Finisher', 'off')
	# Plan R13k4 decision 5544: moment lines on eight day 3-13 boards (two hands each).
	r13k4straw = @('-Commission', 'res://data/commissions/variants/straw_credit.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Moments', '-Tier', '1', '-Guard', 'parry', '-Jitter', '0.15', '-Counter', 'disarm', '-Finisher', 'off')
	r13k4strawjit = @('-Commission', 'res://data/commissions/variants/straw_credit.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Moments', '-Tier', '1', '-Guard', 'parry', '-Jitter', '0.3', '-Counter', 'disarm', '-Finisher', 'off')
	r13k4ledger = @('-Commission', 'res://data/commissions/variants/washer_ledger.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Moments', '-Patient')
	r13k4ledgerparry = @('-Commission', 'res://data/commissions/variants/washer_ledger.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Moments', '-Patient', '-Guard', 'parry', '-Jitter', '0.15')
	r13k4after = @('-Commission', 'res://data/commissions/variants/after_hatter.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Moments', '-Tier', '2', '-Finisher', 'top', '-Habits', '-Route', 'late', '-Provoke', 'on')
	r13k4afterparry = @('-Commission', 'res://data/commissions/variants/after_hatter.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Moments', '-Tier', '2', '-Finisher', 'top', '-Habits', '-Route', 'late', '-Provoke', 'on', '-Guard', 'parry', '-Jitter', '0.15')
	r13k4return = @('-Commission', 'res://data/commissions/variants/return_hatter.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Moments', '-Finisher', 'off', '-Tier', '5')
	r13k4returnparry = @('-Commission', 'res://data/commissions/variants/return_hatter.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Moments', '-Finisher', 'off', '-Tier', '5', '-Guard', 'parry', '-Jitter', '0.15')
	r13k4busker = @('-Commission', 'res://data/commissions/variants/busker_song.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Moments', '-Tier', '3', '-Guard', 'read', '-Jitter', '0.15', '-Provoke', 'recipe', '-Habits')
	r13k4buskerbig = @('-Commission', 'res://data/commissions/variants/busker_song.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Moments', '-Tier', '3', '-Guard', 'read', '-Jitter', '0.15', '-Provoke', 'recipe', '-Habits', '-BigFinish')
	r13k4swarm = @('-Commission', 'res://data/commissions/variants/swarm_customs.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Moments', '-Finisher', 'off', '-Aim', 'last', '-Tier', '1')
	r13k4swarmparry = @('-Commission', 'res://data/commissions/variants/swarm_customs.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Moments', '-Finisher', 'off', '-Aim', 'last', '-Tier', '1', '-Guard', 'parry', '-Jitter', '0.15')
	r13k4boots = @('-Commission', 'res://data/commissions/variants/customs_boots.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Moments', '-Tier', '4', '-Finisher', 'low', '-Habits', '-Route', 'late', '-Provoke', 'on')
	r13k4bootsparry = @('-Commission', 'res://data/commissions/variants/customs_boots.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Moments', '-Tier', '4', '-Finisher', 'low', '-Habits', '-Route', 'late', '-Provoke', 'on', '-Guard', 'parry', '-Jitter', '0.15')
	r13k4splash = @('-Commission', 'res://data/commissions/variants/porter_splash.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Moments', '-Tier', '7', '-Finisher', 'off', '-Throw', 'ready')
	r13k4splashmiss = @('-Commission', 'res://data/commissions/variants/porter_splash.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Moments', '-Tier', '7', '-Finisher', 'off', '-Miss', '0.2')
	# Plan R13k5 decision 5551: moment lines on ten day 12-29 boards (two hands each).
	r13k5boar = @('-Commission', 'res://data/commissions/variants/boar_drive.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Moments', '-Tier', '1', '-Finisher', 'top', '-Meet', 'mid')
	r13k5boarbig = @('-Commission', 'res://data/commissions/variants/boar_drive.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Moments', '-Tier', '1', '-Finisher', 'top', '-Meet', 'mid', '-BigFinish')
	r13k5dance = @('-Commission', 'res://data/commissions/variants/dance_beat.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Moments', '-Tier', '5', '-Habits')
	r13k5danceparry = @('-Commission', 'res://data/commissions/variants/dance_beat.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Moments', '-Tier', '5', '-Habits', '-Guard', 'parry', '-Jitter', '0.15')
	r13k5hat = @('-Commission', 'res://data/commissions/variants/sister_hat.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Moments', '-Tier', '6', '-Finisher', 'top')
	r13k5hatonly = @('-Commission', 'res://data/commissions/variants/sister_hat.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Moments', '-Tier', '6', '-Counter', 'hand', '-Finisher', 'top')
	r13k5busker = @('-Commission', 'res://data/commissions/variants/pair_busker.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Moments', '-Tier', '6', '-Counter', 'spread')
	r13k5buskerparry = @('-Commission', 'res://data/commissions/variants/pair_busker.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Moments', '-Tier', '6', '-Counter', 'spread', '-Guard', 'parry', '-Jitter', '0.15')
	r13k5straw = @('-Commission', 'res://data/commissions/variants/pair_straw.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Moments', '-Tier', '6', '-Patient')
	r13k5strawparry = @('-Commission', 'res://data/commissions/variants/pair_straw.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Moments', '-Tier', '6', '-Patient', '-Guard', 'parry', '-Jitter', '0.15')
	r13k5silk = @('-Commission', 'res://data/commissions/variants/draper_silk.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Moments', '-Tier', '6', '-Counter', 'arm')
	r13k5silkbig = @('-Commission', 'res://data/commissions/variants/draper_silk.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Moments', '-Tier', '6', '-Counter', 'arm', '-BigFinish')
	r13k5stall = @('-Commission', 'res://data/commissions/variants/straw_stall.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Moments', '-Tier', '5', '-Guard', 'read', '-Jitter', '0.15', '-Provoke', 'recipe', '-Habits')
	r13k5stallbig = @('-Commission', 'res://data/commissions/variants/straw_stall.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Moments', '-Tier', '5', '-Guard', 'read', '-Jitter', '0.15', '-Provoke', 'recipe', '-Habits', '-BigFinish')
	r13k5guild = @('-Commission', 'res://data/commissions/variants/guild_hat.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Moments', '-Tier', '7', '-Finisher', 'top')
	r13k5guildonly = @('-Commission', 'res://data/commissions/variants/guild_hat.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Moments', '-Tier', '7', '-Counter', 'hand', '-Finisher', 'top', '-Early', '0.2')
	r13k5pipe = @('-Commission', 'res://data/commissions/variants/hive_pipe.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Moments', '-Tier', '7', '-Counter', 'hand', '-Finisher', 'top')
	r13k5piperead = @('-Commission', 'res://data/commissions/variants/hive_pipe.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Moments', '-Tier', '7', '-Counter', 'hand', '-Finisher', 'top', '-Guard', 'read', '-Jitter', '0.15')
	r13k5booth = @('-Commission', 'res://data/commissions/variants/dance_booth.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Moments', '-Tier', '6', '-Habits', '-Provoke', 'on')
	r13k5boothbig = @('-Commission', 'res://data/commissions/variants/dance_booth.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Moments', '-Tier', '6', '-Habits', '-Provoke', 'on', '-BigFinish')
	# Plan R14b decisions 5573-5577: four practice-only boards, two hands each at tier 6 (days 20-30); not in the -Stats list.
	r14bmaster = @('-Commission', 'res://data/commissions/variants/milliner_master.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Moments', '-Tier', '6', '-Early', '0.2', '-Counter', 'arm', '-Finisher', 'top', '-BigFinish', '-FinishReact', '0.25')
	r14bmasterlazy = @('-Commission', 'res://data/commissions/variants/milliner_master.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Moments', '-Tier', '6', '-Early', '0.2', '-Counter', 'arm', '-Finisher', 'top')
	r14bdance = @('-Commission', 'res://data/commissions/variants/dance_baker.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Moments', '-Tier', '6', '-Guard', 'parry', '-Jitter', '0.15', '-Counter', 'disarm', '-Finisher', 'off')
	r14bdancemiss = @('-Commission', 'res://data/commissions/variants/dance_baker.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Moments', '-Tier', '6', '-Guard', 'parry', '-Jitter', '0.3', '-Counter', 'disarm', '-Finisher', 'off')
	r14bshow = @('-Commission', 'res://data/commissions/variants/master_show.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Moments', '-Tier', '6', '-Guard', 'read', '-Jitter', '0.15', '-Provoke', 'recipe', '-Habits', '-Route', 'late')
	r14bshowstay = @('-Commission', 'res://data/commissions/variants/master_show.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Moments', '-Tier', '6', '-Guard', 'read', '-Jitter', '0.15', '-Provoke', 'recipe', '-Habits')
	r14blegs = @('-Commission', 'res://data/commissions/variants/bet_legs.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Moments', '-Tier', '6', '-Counter', 'low', '-Finisher', 'low')
	r14blegsarm = @('-Commission', 'res://data/commissions/variants/bet_legs.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Moments', '-Tier', '6', '-Counter', 'arm', '-Finisher', 'low')
	# Plan R14c decisions 5578-5582: four practice-only boards and moment lines on after_baker, two hands each (return_baker's BIG_FINISH line stood for both hands 60/60 and was dropped, its two steps with it); not in the -Stats list.
	r14cpawn = @('-Commission', 'res://data/commissions/variants/usurer_pawn.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Moments', '-Tier', '6', '-Guard', 'parry', '-Jitter', '0.15', '-Counter', 'disarm', '-Finisher', 'off')
	r14cpawnmiss = @('-Commission', 'res://data/commissions/variants/usurer_pawn.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Moments', '-Tier', '6', '-Guard', 'parry', '-Jitter', '0.3', '-Counter', 'disarm', '-Finisher', 'off')
	r14ccrowd = @('-Commission', 'res://data/commissions/variants/bet_crowd.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Moments', '-Tier', '7', '-Guard', 'read', '-Jitter', '0.15', '-Provoke', 'recipe', '-Habits')
	r14ccrowdarm = @('-Commission', 'res://data/commissions/variants/bet_crowd.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Moments', '-Tier', '7', '-Guard', 'read', '-Jitter', '0.15', '-Provoke', 'arm', '-Habits')
	r14cdojo = @('-Commission', 'res://data/commissions/variants/straw_dojo.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Moments', '-Tier', '6', '-Counter', 'arm', '-Finisher', 'off')
	r14cdojothrust = @('-Commission', 'res://data/commissions/variants/straw_dojo.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Moments', '-Tier', '6', '-Counter', 'thrust', '-Finisher', 'off')
	r14cclose = @('-Commission', 'res://data/commissions/variants/busker_close.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Moments', '-Tier', '6', '-Counter', 'arm', '-Finisher', 'arm', '-CloseFinish', '-FinishReact', '0.25')
	r14ccloselazy = @('-Commission', 'res://data/commissions/variants/busker_close.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Moments', '-Tier', '6', '-Counter', 'arm', '-Finisher', 'arm')
	r14cafter = @('-Commission', 'res://data/commissions/variants/after_baker.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Moments', '-Tier', '2', '-Finisher', 'off', '-Throw', 'ready')
	r14caftermiss = @('-Commission', 'res://data/commissions/variants/after_baker.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Moments', '-Tier', '2', '-Finisher', 'off', '-Miss', '0.2')
}
# Plan R11x decision 5325 (C2): old hands + the early-press slot. 0 = -NoBuffer (no buffer), plain = -Early 0.2, off = -Early 0.2 -NoBuffer (the press is dropped). Built after the literal because a hashtable literal cannot read its own keys.
$extra['r11xlace0'] = $extra['r11blace'] + @('-NoBuffer')
$extra['r11xlace'] = $extra['r11blace'] + @('-Early', '0.2')
$extra['r11xlaceoff'] = $extra['r11blace'] + @('-Early', '0.2', '-NoBuffer')
$extra['r11xwash0'] = $extra['washx'] + @('-NoBuffer')
$extra['r11xwash'] = $extra['washx'] + @('-Early', '0.2')
$extra['r11xwashoff'] = $extra['washx'] + @('-Early', '0.2', '-NoBuffer')
$extra['r11xlacestep'] = $extra['r11blacestep'] + @('-Early', '0.2')
$extra['r11xbet'] = $extra['betx'] + @('-Early', '0.2')
$extra['r11r2betwrong'] = $extra['r11xbet'] + @('-Miss', '0.1')
# Plan R11r2 decision 5341: board length at the day's tier, buffered hand.
$extra['r11r2lendojo1'] = @('-Commission', 'res://data/commissions/chains/dojo_1.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6', '-Finisher', 'off', '-Early', '0.2')
$extra['r11r2lenfather1'] = @('-Commission', 'res://data/commissions/chains/fathers_sword_1.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '7', '-Counter', 'arm', '-Finisher', 'arm', '-Early', '0.2')
$extra['r11r2lenguild'] = @('-Commission', 'res://data/commissions/variants/guild_hat.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '7', '-Finisher', 'top', '-Early', '0.2')
$extra['r11r2lencarn2'] = @('-Commission', 'res://data/commissions/chains/carnival_2.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '2', '-Counter', 'arm', '-Finisher', 'arm', '-Early', '0.2')
$extra['r11r2lendojo3'] = @('-Commission', 'res://data/commissions/chains/dojo_3.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6', '-Early', '0.2')
$extra['r11r2lenvet2'] = @('-Commission', 'res://data/commissions/chains/veteran_2.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '5', '-Finisher', 'low', '-Early', '0.2')
$extra['r11r2lenpond'] = @('-Commission', 'res://data/commissions/variants/raffaele_pond.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '8', '-Counter', 'arm', '-Finisher', 'arm', '-Early', '0.2')
$extra['r11r2lenvet3'] = @('-Commission', 'res://data/commissions/chains/veteran_3.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6', '-Counter', 'hand', '-Finisher', 'top', '-Early', '0.2')
$extra['r11r3lenphys1'] = @('-Commission', 'res://data/commissions/chains/physician_1.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '5', '-Finisher', 'off', '-Early', '0.2')
$extra['r11r3lenphys3'] = @('-Commission', 'res://data/commissions/chains/physician_3.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6', '-Early', '0.2')
# Plan R11c decision 5354: the two new extra boards, the taught hand and the unknowing hand (-Miss 0.1; dice: no close finish).
$extra['r11crelic'] = @('-Commission', 'res://data/commissions/chains/relic_1.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '1', '-Extra', '-Early', '0.2')
$extra['r11crelicwrong'] = $extra['r11crelic'] + @('-Miss', '0.1')
$extra['r11cdice'] = @('-Commission', 'res://data/commissions/variants/customs_dice.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6', '-Extra', '-Early', '0.2', '-CloseFinish', '-FinishReact', '0.25')
$extra['r11cdicewrong'] = @('-Commission', 'res://data/commissions/variants/customs_dice.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6', '-Extra', '-Early', '0.2')
# Top close-finish doors (six boards x two): the board's old hand + an added CloseFinishCondition, buf = plus -Early 0.2.
$r11xdoors = @{ hat = 'pairhat'; hand = 'ugobet'; dyers2 = 'dyers2'; easter = 'oncefeud'; hive = 'oncepipe'; gown = 'gown' }
foreach ($door in $r11xdoors.Keys) {
	$extra["r11xc$door"] = $extra[$r11xdoors[$door]] + @('-AddClose', '-CloseFinish', '-FinishReact', '0.25')
	$extra["r11xc${door}buf"] = $extra["r11xc$door"] + @('-Early', '0.2')
}
$failed = @()
foreach ($step in $steps) {
	if (-not $scripts.ContainsKey($step)) {
		Write-Output "${step}: FAIL (unknown step; known: $($scripts.Keys -join ', '))"
		$failed += $step
		continue
	}
	$stepArgs = @('-NoProfile', '-ExecutionPolicy', 'Bypass', '-File', (Join-Path $PSScriptRoot $scripts[$step]), '-SkipImport', '-Godot', $Godot)
	if ($Shots -and @('opponent', 'ui', 'pattern', 'counter', 'feel') -contains $step) { $stepArgs += @('-Shots', (Join-Path $Shots $step)) }
	if ($step -eq 'ui' -and $UiFilter) { $stepArgs += @('-Filter', $UiFilter) }
	if ($GodotLogFile -and ($step -eq 'ui' -or $scripts[$step] -eq 'run_duel_stats.ps1')) { $stepArgs += @('-LogFile', $GodotLogFile) }
	if ($step -eq 'opponent' -and $OpponentPath) { $stepArgs += @('-Opponent', $OpponentPath) }
	if ($step -eq 'pattern' -and $PatternOnly) { $stepArgs += @('-Only', $PatternOnly) }
	if ($extra.ContainsKey($step)) { $stepArgs += $extra[$step] }
	$stepStart = Get-Date
	$out = & powershell @stepArgs
	$code = $LASTEXITCODE
	$out | Set-Content -Encoding UTF8 -Path (Join-Path $LogDir "$step.log")
	$seconds = [int]((Get-Date) - $stepStart).TotalSeconds
	$result = @($out | Where-Object { $_ -match '^RESULT:' }) | Select-Object -Last 1
	if (-not $result) { $result = 'RESULT: (none)' }
	if ($code -ne 0) {
		$failed += $step
		$out | Where-Object { $_ -match 'FAIL|ERROR|Parse Error|leaked' -and $_ -notmatch '^RESULT:' } | Select-Object -First 30 | ForEach-Object { Write-Output "  $_" }
	}
	Write-Output "${step}: $($result -replace '^RESULT:\s*', '') [${seconds}s]"
	if ($step -eq 'pattern') { $out | Where-Object { $_ -match '^overlap,' } | Select-Object -First 60 | ForEach-Object { Write-Output "  $_" } }
	if ($step -eq 'counter') { $out | Where-Object { $_ -match '^(overlap|counter),' } | ForEach-Object { Write-Output "  $_" } }
	if ($step -eq 'stats') { $out | Where-Object { $_ -match '^(stat|routes),' } | ForEach-Object { Write-Output "  $_" } }
	if (@('partstats', 'tierwrong', 'tierclean') -contains $step) { $out | Where-Object { $_ -match '^stat,' } | ForEach-Object { Write-Output "  $_" } }
	# The spar and court/noble steps print the "score," lines too ("parts," only exists for a target-part commission).
	if (@('spar', 'sparwrong', 'sparparry', 'court', 'courtwrong', 'courtnaive', 'noble', 'noblewrong', 'pairhat', 'pairhatwrong', 'pairspar', 'pairsparclean', 'afterhand', 'hold', 'holdwrong', 'holdrash', 'ledger', 'ledgerwrong', 'ledgerrash', 'ledgerdodge', 'sleeve', 'dunhead', 'challenge', 'challengewrong', 'challengearm', 'returnhat', 'returnhatwrong', 'returnbake', 'returnbakewrong', 'washhand', 'washhandwrong', 'washhandnaive', 'swarm', 'swarmblind', 'swarmwrong', 'spice', 'spicehint', 'spicenaive', 'spicewrong', 'boot', 'bootwrong', 'dance', 'dancehold', 'dancewrong', 'bet', 'betstay', 'betwrong', 'pen', 'penwrong', 'drive', 'drivewrong', 'driveblock', 'sheath', 'sheathwrong', 'sheathrash', 'sheathbeat', 'sheathtiers', 'hearing', 'hearingwrong', 'hearingblind', 'hearingnaive', 'hearingtiers', 'market', 'marketbite', 'markettiers', 'sera3', 'sera3wrong', 'sera3naive', 'sera3tiers', 'amends', 'amendswrong', 'amendsrash', 'amendstiers', 'nino4', 'nino4wrong', 'nino4naive', 'nino4tiers', 'nino4parry', 'matteo4', 'matteo4wrong', 'matteo4rash', 'matteo4tiers', 'dojo1', 'dojo1wrong', 'dojo1naive', 'dojo2', 'dojo2wrong', 'dojo3', 'dojo3wrong', 'dojo4', 'dojo4wrong', 'father1', 'father1wrong', 'father2', 'father2wrong') -contains $step) { $out | Where-Object { $_ -match '^(stat|score|modscore|parts|hold|meet),' } | ForEach-Object { Write-Output "  $_" } }
	if (@('bastihand', 'bastihandwrong', 'bastihandtiers', 'bastidisarm', 'bastinaive', 'bastidisarmtiers', 'edict5', 'edict5wrong', 'edict5naive', 'edict5low', 'edict5tiers', 'father4', 'father4naive', 'lace4', 'lace4wrong', 'lace4naive', 'lace4low', 'spicescale', 'spicescalewrong', 'town2', 'town2wrong', 'town2naive', 'town2low') -contains $step) { $out | Where-Object { $_ -match '^(stat|score|modscore|parts|disarm),' } | ForEach-Object { Write-Output "  $_" } }
	if (@('father3', 'father3wrong', 'father3rash') -contains $step) { $out | Where-Object { $_ -match '^(stat|score|hold|parts),' } | ForEach-Object { Write-Output "  $_" } }
	if (@('wideapron', 'wideapronwrong', 'widehead', 'wideheadwrong', 'wideshove', 'wideshovewrong', 'widehat', 'widehatwrong', 'widehand', 'widehandwrong', 'widehandnaive', 'dyers1wrong', 'dyers2', 'dyers2wrong', 'dyers3', 'dyers3wrong', 'oncesilk', 'oncesilkwrong', 'oncehat', 'oncehatwrong', 'oncetoll', 'oncetollwrong', 'oncepipe', 'oncepipewrong', 'oncebooth', 'onceboothwrong', 'oncesaffron', 'oncesaffronwrong', 'oncefeud', 'oncefeudwrong') -contains $step) { $out | Where-Object { $_ -match '^(stat|score|parts),' } | ForEach-Object { Write-Output "  $_" } }
	if (@('rosa', 'rosaparry', 'rosaread') -contains $step) { $out | Where-Object { $_ -match '^(stat|routes),' } | ForEach-Object { Write-Output "  $_" } }
	if ($step -eq 'rosahead') { $out | Where-Object { $_ -match '^(stat|habit),' } | ForEach-Object { Write-Output "  $_" } }
	if (@('rosamask', 'rosamaskwrong', 'rosamaskread', 'ines1spar', 'ines1sparwrong', 'carn1', 'carn1wrong', 'carn1naive', 'carn2', 'carn2wrong', 'carn3', 'carn3wrong', 'carn3read', 'vet1', 'vet1wrong', 'vet2', 'vet2wrong', 'vet3wrong', 'vet4', 'vet4wrong', 'vet4naive', 'lace1', 'lace1wrong', 'lace2wrong', 'lace3', 'lace3wrong', 'pondwrong', 'apiary', 'apiarywrong', 'appeal2wrong', 'appeal3', 'appeal3wrong', 'town1', 'town1wrong', 'town3', 'town3wrong', 'town4', 'town4wrong') -contains $step) { $out | Where-Object { $_ -match '^(stat|score|parts),' } | ForEach-Object { Write-Output "  $_" } }
	if (@('ferr', 'ferrblind') -contains $step) { $out | Where-Object { $_ -match '^(stat|routes|cover),' } | ForEach-Object { Write-Output "  $_" } }
	if ($step -eq 'ferrparry') { $out | Where-Object { $_ -match '^(stat|cover),' } | ForEach-Object { Write-Output "  $_" } }
	if ($step -eq 'ferrhand') { $out | Where-Object { $_ -match '^(stat|habit|cover),' } | ForEach-Object { Write-Output "  $_" } }
	if (@('gown', 'gownwrong', 'gownblind') -contains $step) { $out | Where-Object { $_ -match '^(stat|score|parts|cover),' } | ForEach-Object { Write-Output "  $_" } }
	if (@('widehold', 'wideholdwrong', 'wideholdrash', 'appeal1', 'appeal1wrong', 'appeal1rash') -contains $step) { $out | Where-Object { $_ -match '^(stat|score|hold|parts),' } | ForEach-Object { Write-Output "  $_" } }
	if ($step -eq 'storygold' -or $step -eq 'storygold100' -or $step -eq 'storygold500') { $out | Where-Object { $_ -match '^story golden' } | ForEach-Object { Write-Output "  $_" } }
	if (@('marz') -contains $step) { $out | Where-Object { $_ -match '^(stat|routes|meet|habit),' } | ForEach-Object { Write-Output "  $_" } }
	if (@('marzblock') -contains $step) { $out | Where-Object { $_ -match '^(stat|routes|habit),' } | ForEach-Object { Write-Output "  $_" } }
	if (@('marzclumsy', 'marzparry') -contains $step) { $out | Where-Object { $_ -match '^(stat|meet),' } | ForEach-Object { Write-Output "  $_" } }
	if (@('exam', 'examwrong') -contains $step) { $out | Where-Object { $_ -match '^(stat|score|meet),' } | ForEach-Object { Write-Output "  $_" } }
	if ($step -eq 'examblock') { $out | Where-Object { $_ -match '^(stat|score),' } | ForEach-Object { Write-Output "  $_" } }
	if ($step -eq 'ugo') { $out | Where-Object { $_ -match '^(stat|withdraw|habit),' } | ForEach-Object { Write-Output "  $_" } }
	if ($step -eq 'ugostay') { $out | Where-Object { $_ -match '^(stat|withdraw),' } | ForEach-Object { Write-Output "  $_" } }
	if ($step -eq 'ugoclose') { $out | Where-Object { $_ -match '^(stat|withdraw|dist|habit),' } | ForEach-Object { Write-Output "  $_" } }
	if ($step -eq 'ugoshoved') { $out | Where-Object { $_ -match '^(stat|withdraw|dist),' } | ForEach-Object { Write-Output "  $_" } }
	# Plan R09f decision 5178: these four commissions get a second modifier in C2-C4, so their modscore lines (the per-modifier cut counts) are shown too.
	if (@('dyers1', 'pond', 'appeal2', 'ugobet') -contains $step) { $out | Where-Object { $_ -match '^(stat|score|modscore|parts),' } | ForEach-Object { Write-Output "  $_" } }
	# Plan R09f decision 5178: the new steps' filters (A + B / A / B / forbid), one line each.
	if (@('r09fvet', 'r09fvetstep', 'r09fvetstay') -contains $step) { $out | Where-Object { $_ -match '^(stat|score|modscore|habit|dist),' } | ForEach-Object { Write-Output "  $_" } }
	if (@('r09fdyersstep') -contains $step) { $out | Where-Object { $_ -match '^(stat|score|modscore|dist),' } | ForEach-Object { Write-Output "  $_" } }
	if (@('r09fdance', 'r09fdanceparry') -contains $step) { $out | Where-Object { $_ -match '^(stat|score|modscore|habit),' } | ForEach-Object { Write-Output "  $_" } }
	if (@('r09fbelt', 'r09fappeal', 'r09fappeallate') -contains $step) { $out | Where-Object { $_ -match '^(stat|score|modscore|dist|retreat),' } | ForEach-Object { Write-Output "  $_" } }
	if (@('ugobetwrong') -contains $step) { $out | Where-Object { $_ -match '^(stat|score|parts),' } | ForEach-Object { Write-Output "  $_" } }
	if (@('mast1', 'mast1wrong', 'mast3', 'mast3wrong', 'phys1') -contains $step) { $out | Where-Object { $_ -match '^(stat|score|parts|meet),' } | ForEach-Object { Write-Output "  $_" } }
	if (@('r08athrust', 'r08aretreat', 'r08cfast', 'r08cfastlast', 'r08cslow', 'r08athrustarm') -contains $step) { $out | Where-Object { $_ -match '^(stat|score|modscore|meet|dist),' } | ForEach-Object { Write-Output "  $_" } }
	if (@('r08dleg', 'r08dlegwise', 'r08dshove', 'r08dshovewise', 'r08ddive', 'r08ddivewise', 'r08ddiveflee', 'r08fbet', 'r08fbetwise', 'r08fhat', 'r08fhatwise', 'r08fhatflee', 'r08fbooth', 'r08fboothwise') -contains $step) { $out | Where-Object { $_ -match '^(stat|score|habit|dist),' } | ForEach-Object { Write-Output "  $_" } }
	if (@('r09dmask', 'r09dmaskclose', 'r09dmaskstep', 'r09dlegs', 'r09dlegsclose', 'r09dlegsstep') -contains $step) { $out | Where-Object { $_ -match '^(stat|score|modscore|dist),' } | ForEach-Object { Write-Output "  $_" } }
	if (@('r09dscold', 'r09dshove', 'r09dshoveclose') -contains $step) { $out | Where-Object { $_ -match '^(stat|score|modscore|habit),' } | ForEach-Object { Write-Output "  $_" } }
	if (@('r09eball', 'r09eballwise', 'r09eballhead', 'r09eballparry', 'r09eguild', 'r09eguildwise', 'r09eguildhead', 'r09eguildparry', 'r09eballall', 'r09eguildall') -contains $step) { $out | Where-Object { $_ -match '^(stat|score|flourish),' } | ForEach-Object { Write-Output "  $_" } }
	if (@('r09gtown', 'r09gtownall', 'r09grelic', 'r09grelicall', 'r09gdojo', 'r09gdojoall') -contains $step) { $out | Where-Object { $_ -match '^(stat|score|flourish),' } | ForEach-Object { Write-Output "  $_" } }
	if (@('r09itown', 'r09itownall', 'r09irelic', 'r09irelicall', 'r09idojo', 'r09idojoall', 'r09iguild', 'r09iguildall', 'r13i2crowd', 'r13jstall') -contains $step) { $out | Where-Object { $_ -match '^(stat|score|flourish|habit|meet),' } | ForEach-Object { Write-Output "  $_" } }
	if (@('r10ahold', 'r10aholdwrong', 'r10aspar', 'r10asparwrong', 'r10aseq', 'r10aseqstep') -contains $step) { $out | Where-Object { $_ -match '^(stat|score|modscore|hold|dist),' } | ForEach-Object { Write-Output "  $_" } }
	if (@('vet3', 'lace2', 'r10clace2') -contains $step) { $out | Where-Object { $_ -match '^(stat|score|modscore|parts),' } | ForEach-Object { Write-Output "  $_" } }
	if (@('betx', 'washx', 'washxarm') -contains $step) { $out | Where-Object { $_ -match '^(stat|score|modscore|hold),' } | ForEach-Object { Write-Output "  $_" } }
	if (@('r11r2lendojo1', 'r11r2lenfather1', 'r11r2lenguild', 'r11r2lencarn2', 'r11r2lendojo3', 'r11r2lenvet2', 'r11r2lenpond', 'r11r2lenvet3', 'r11r3lenphys1', 'r11r3lenphys3') -contains $step) { $out | Where-Object { $_ -match '^(stat|score|modscore),' } | ForEach-Object { Write-Output "  $_" } }
	if (@('r11xlace0', 'r11xlace', 'r11xlaceoff', 'r11xwash0', 'r11xwash', 'r11xwashoff', 'r11xlacestep', 'r11xbet', 'r11r2betwrong', 'r11xchat','r11xchatbuf', 'r11xchand', 'r11xchandbuf', 'r11xcdyers2', 'r11xcdyers2buf', 'r11xceaster', 'r11xceasterbuf', 'r11xchive', 'r11xchivebuf', 'r11xcgown', 'r11xcgownbuf') -contains $step) { $out | Where-Object { $_ -match '^(stat|score|modscore|buffer|dist),' } | ForEach-Object { Write-Output "  $_" } }
	if (@('r11crelic', 'r11crelicwrong', 'r11cdice', 'r11cdicewrong') -contains $step) { $out | Where-Object { $_ -match '^(stat|score|modscore|buffer|dist),' } | ForEach-Object { Write-Output "  $_" } }
	if (@('r11blace', 'r11blacestep', 'r12bbaker', 'r12bbakersig', 'r12bbeat', 'r12bbeatsig', 'r12bcover', 'r12bcoversig') -contains $step) { $out | Where-Object { $_ -match '^(stat|score|modscore|dist|cover),' } | ForEach-Object { Write-Output "  $_" } }
	if (@('r13aemilio', 'r13aclara', 'r13aines', 'r13aemiliomiss', 'r13aclaramiss', 'r13aclaraarm', 'r13aclarahat') -contains $step) { $out | Where-Object { $_ -match '^(stat|score|parts),' } | ForEach-Object { Write-Output "  $_" } }
	if (@('r13bsweep', 'r13bsplash', 'r13bguildhat', 'r13bsweep4', 'r13bsplash4', 'r13b2saffron', 'r13b2usurer', 'r13b2vet2', 'r13b2appeal', 'r13b2saffronarm', 'r13b2usurerarm', 'r13b2shove', 'r13b2lace2') -contains $step) { $out | Where-Object { $_ -match '^(stat|score|modscore|parts),' } | ForEach-Object { Write-Output "  $_" } }
	if (@('r13dhat', 'r13dhatlazy', 'r13dspread', 'r13dspreadlazy', 'r13dbig', 'r13dbiglazy', 'r13dtorsoappeal', 'r13dtorsospread') -contains $step) { $out | Where-Object { $_ -match '^(stat|score|parts|intent),' } | ForEach-Object { Write-Output "  $_" } }
	if (@('r13flegs', 'r13flegsarm', 'r13flegsthrust', 'r13fhand', 'r13fhandarm', 'r13fhandthrust', 'r13gtopple', 'r13gfair', 'r13i2straw', 'r13jbusker', 'r13jstraw', 'r13jballad') -contains $step) { $out | Where-Object { $_ -match '^(stat|score|touch),' } | ForEach-Object { Write-Output "  $_" } }
	if (@('r13kpoorlegs2', 'r13kpoorhand2', 'r13kpoorlegs5', 'r13kpoorhand5', 'r13kproxylegs', 'r13kproxyhand') -contains $step) { $out | Where-Object { $_ -match '^(stat|score|touch),' } | ForEach-Object { Write-Output "  $_" } }
	if (@('r13kusurer1', 'r13kusurer6', 'r13kbaker', 'r13kdance', 'r13kboarhat') -contains $step) { $out | Where-Object { $_ -match '^(stat|score|parts|intent),' } | ForEach-Object { Write-Output "  $_" } }
	if (@('r13kmomfirst', 'r13kmomfeather', 'r13kmomthrow') -contains $step) { $out | Where-Object { $_ -match '^(stat|score|moment),' } | ForEach-Object { Write-Output "  $_" } }
	if (@('r13k2feather', 'r13k2feather5', 'r13k2featherlazy', 'r13k2usurer1', 'r13k2usurer6', 'r13k2usurerlazy', 'r13k2proxylegs', 'r13k2proxyarm', 'r13k2proxythrust', 'r13k2proxylate') -contains $step) { $out | Where-Object { $_ -match '^(stat|score|parts|intent|touch|moment),' } | ForEach-Object { Write-Output "  $_" } }
	if (@('r13k3bolt', 'r13k3boltmiss', 'r13k3sweep', 'r13k3sweepparry', 'r13k3bet', 'r13k3betparry', 'r13k3boltalt') -contains $step) { $out | Where-Object { $_ -match '^(stat|score|disarm|habit|moment),' } | ForEach-Object { Write-Output "  $_" } }
	if (@('r13k4straw', 'r13k4strawjit', 'r13k4ledger', 'r13k4ledgerparry', 'r13k4after', 'r13k4afterparry', 'r13k4return', 'r13k4returnparry', 'r13k4busker', 'r13k4buskerbig', 'r13k4swarm', 'r13k4swarmparry', 'r13k4boots', 'r13k4bootsparry', 'r13k4splash', 'r13k4splashmiss') -contains $step) { $out | Where-Object { $_ -match '^(stat|score|disarm|habit|throw|flourish|moment),' } | ForEach-Object { Write-Output "  $_" } }
	if (@('r13k5boar', 'r13k5boarbig', 'r13k5dance', 'r13k5danceparry', 'r13k5hat', 'r13k5hatonly', 'r13k5busker', 'r13k5buskerparry', 'r13k5straw', 'r13k5strawparry', 'r13k5silk', 'r13k5silkbig', 'r13k5stall', 'r13k5stallbig', 'r13k5guild', 'r13k5guildonly', 'r13k5pipe', 'r13k5piperead', 'r13k5booth', 'r13k5boothbig') -contains $step) { $out | Where-Object { $_ -match '^(stat|score|habit|flourish|moment),' } | ForEach-Object { Write-Output "  $_" } }
	if (@('r14bmaster', 'r14bmasterlazy', 'r14bdance', 'r14bdancemiss', 'r14bshow', 'r14bshowstay', 'r14blegs', 'r14blegsarm') -contains $step) { $out | Where-Object { $_ -match '^(stat|score|parts|intent|disarm|habit|flourish|hold|moment),' } | ForEach-Object { Write-Output "  $_" } }
	if (@('r14cpawn', 'r14cpawnmiss', 'r14ccrowd', 'r14ccrowdarm', 'r14cdojo', 'r14cdojothrust', 'r14cclose', 'r14ccloselazy', 'r14cafter', 'r14caftermiss') -contains $step) { $out | Where-Object { $_ -match '^(stat|score|modscore|dist|parts|intent|disarm|habit|flourish|hold|moment|throw),' } | ForEach-Object { Write-Output "  $_" } }
	if (@('r09gboot', 'r09gbootwise', 'r09gbootflee') -contains $step) { $out | Where-Object { $_ -match '^(stat|score|habit|dist),' } | ForEach-Object { Write-Output "  $_" } }
	if ($step -eq 'r08dnatural') { $out | Where-Object { $_ -match '^(stat|habit),' } | ForEach-Object { Write-Output "  $_" } }
	if (@('r08barm', 'r08bleg') -contains $step) { $out | Where-Object { $_ -match '^(stat|score|meet|dist),' } | ForEach-Object { Write-Output "  $_" } }
	if ($step -eq 'relic2') { $out | Where-Object { $_ -match '^(stat|score|parts|habit),' } | ForEach-Object { Write-Output "  $_" } }
	if (@('wed1', 'wed1wrong', 'wed1naive', 'wed1low', 'relic4') -contains $step) { $out | Where-Object { $_ -match '^(stat|score|parts|meet|disarm),' } | ForEach-Object { Write-Output "  $_" } }
	# Plan R10c-2 decision 5274: masterpiece_2 carries a no-touch ban, so its modscore lines are shown too.
	if (@('mast2', 'mast2wrong', 'mast2rash') -contains $step) { $out | Where-Object { $_ -match '^(stat|score|modscore|hold|parts),' } | ForEach-Object { Write-Output "  $_" } }
	if (@('wed2', 'wed2wrong', 'wed3', 'wed3wrong', 'awning', 'awningwrong') -contains $step) { $out | Where-Object { $_ -match '^(stat|score|parts),' } | ForEach-Object { Write-Output "  $_" } }
	if ($step -eq 'storylong') { $out | Where-Object { $_ -match '^(bandact|walkratio),' } | ForEach-Object { Write-Output "  $_" } }
	if ($step -eq 'reach') { $out | Where-Object { $_ -match '^reach,' } | ForEach-Object { Write-Output "  $_" } }
}

$total = [int]((Get-Date) - $started).TotalSeconds
if ($Shots) { Write-Output "shots: $Shots" }
if ($failed.Count -eq 0) {
	Write-Output "VERIFY: OK ($($steps -join ', ')) [${total}s]"
	exit 0
}
Write-Output "VERIFY: FAIL ($($failed -join ', ')) [${total}s]"
exit 1
