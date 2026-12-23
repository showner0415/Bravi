# Headless duel statistics. (ASCII only: Windows PowerShell 5.1 reads BOM-less files as ANSI.)
#
#   powershell -ExecutionPolicy Bypass -File tests/run_duel_stats.ps1
#   powershell -ExecutionPolicy Bypass -File tests/run_duel_stats.ps1 -Runs 50 -Delay 0.3 -Counter mid,same,thrust -Miss 0.1
#   powershell -ExecutionPolicy Bypass -File tests/run_duel_stats.ps1 -Opponent res://data/opponents/opponent_01.tres
#   powershell -ExecutionPolicy Bypass -File tests/run_duel_stats.ps1 -Runs 30 -Opening off,1,2,3
#   powershell -ExecutionPolicy Bypass -File tests/run_duel_stats.ps1 -Opponent res://data/opponents/opponent_01.tres -Opening 1 -Effects off,on -Counter thrust,arm,low -Nine
#
# Runs tests/duel_stats.gd: a bot plays whole duels and prints one "stat," line per setting
# (length, endings, hits by reason, how openings ended) and one "routes," line (pattern routes seen).
# -Delay: seconds the bot waits before countering. -Miss: chance to guard the wrong height.
# -Opening: opening chance settings (base = as the data says, off = always opens, 1/2/3 = that day). Default base.
# -Bonus: adds to the chance of the day settings 1/2/3 only (the upgrade), e.g. -Opening 3 -Bonus 0.15. Default 0.
# -Dive: block (default) or retreat: how the bot meets a dive attack (retreat = step back, then strike the opening).
# -Counter: where the counter is aimed (same = the guarded cell, mid = same side mid row, thrust = centre mid, arm = sword-arm mid row, low = centre low row, head = centre high row, hand = sword-side top row: the hand when no hat, plan 056).
# -Effects: on (default, the opponent data as it is; data/part_effects.tres is worn if it has none) and/or off (effects stripped, the old rule). The stat line ends with ",<old|new>,effects{...}" (plan R02b).
# -Nine: only the 9-cell rows (skips the "flat" rows of opponents that have heights).
# -Tier: sword-style tiers as the screen counts them (1 = first), a list or "last" (each opponent's last tier), e.g. -Tier 1,3,last. The opponent name in the line becomes e.g. opponent_01-t3. Default none (lines as before).
# -Guard read (plan 078 decision 2130): the reading hand holds a sweep and parries every beat of a chain; same -Jitter as parry. The tag reads ",guard=read,jitter=..".
# -Guard: hold (default, the bot holds the guard) or parry (the beat bot: tries to parry every strike). -Jitter: the beat bot press error as a share of the wait, e.g. -Guard parry -Jitter 0.15 (error = jitter * wait * random -1..1 seconds). Given, the stat line gets ",guard=..,jitter=.." after miss; not given, lines are as before.
# -Commission: a commission .tres (res:// path); the bot plays by its conditions, hat and opponent fit (without -Opponent, the commission opponent only). -Finisher off: the bot does not strike a staggered opponent (plan 043); -Finisher low: it finishes a staggered opponent in the leg row (plan 046); -Finisher top: in the top row on the sword side (the hat, or the sword hand; plan 047). Given, the stat line gets ",commission=..,finisher=.." after miss, and each setting adds a "score," line (full / partial / zero scores, mean, topples per duel) and, for a target-part commission, a "parts," line (my grazes and hits per part per duel, duels with a graze off the target); not given, lines are as before.
# -Bite: the bite bot (plan 044): chance to guard the cell of a feint (a hollow dotted ring) and be fooled, e.g. -Bite 0.3 (0 = never, 1 = always). Given, the stat line gets ",bite=.." after miss; opponents with feints also print a "feint," line (feints, bitten, lost openings per duel; share of feint patterns that fooled the bot). Not given, lines are as before.
# -Chase: the chase bot (plan 045): chance to follow an opponent that struck and stepped back (release the guard, step in, strike inside the opening), per withdraw opening, e.g. -Chase 0 (never) -Chase 0.5. Default: always follows. Given, the stat line gets ",chase=.." after miss; opponents that withdraw also print a "withdraw," line (withdraws, open withdraws, reached by the chase per duel; reach share). Not given, lines are as before.
# -Patient: the patient bot (plan 048): it does not counter until the commission meter (hold: blocks counted) is full; the stat line gets ",patient". -Finisher arm / head: the bot finishes on the sword-arm mid row / centre high row. A hold commission also prints one "hold," line (runs, runs that reached the block count, mean time reached, early touches per run).
# -Aim: center (default, the counter aim as -Counter says) or last (the guarded strike cell as it was: plan 053 the bot that counters the last cell). -Spike: chance the bot does not read the spike cover on a covered opening, e.g. -Spike 1 (0 = always reads). Given, the stat line gets ",aim=last" and ",spike=.."; opponents with a spike cover also print a "cover," line (covers, caught, reached aside per duel; reached share, caught share).
# -Meet: off (default) / start / mid: the bot that thrusts at the centre-mid cell inside a charge's tell window (plan 058b; start = the window start, mid = its middle). -MeetJitter: seconds, the press time moves by a random amount within +-that (only on tells that can be met). -MeetFollow: after a meet the bot thrusts once more at once. Given, the stat line gets ",meet=..,mjit=.." (and ",mfollow"); opponents with a meet window also print a "meet," line (charges, meets, early thrusts, hit after an early thrust, rash after a meet per duel; meet share).
# -Route: hold,late,tight,close,inout (plan R06a): runs each hand in turn inside the counter loop, the first token is the base. hold = the plain bot, late / tight = step back to far and return late / just in time, close / inout = stay in close range / go in and out. Given, the stat line gets ",route=..", a "dist," line follows (late / tight also a "retreat," line), and two or more tokens add "versus," lines against the first. Not given, lines are as before.
# -StepJitter: seconds, moves the return press of late / tight by a fixed six-step cycle (no random numbers), e.g. 0.1.
# -RetreatOn: all (default) or pattern (retreat only from chains and big attacks; a dive root is never retreated from).
# -InOut: "E,L" the enter / leave gauge of the inout hand, default 0.2,0.8.
# -Throw: ready or seconds (plan R06a): the bot that loses on purpose after that point (it stops guarding and presses the centre-mid cell 0.25 s before each strike). Needs a throw-undetected commission for ready. Given, the stat line gets ",throw=.." and a "throw," line follows.
# -TimeLimit: seconds, 30..180 (plan 061): plays with that duel time limit instead of data/duel_rules.tres. Given, the stat/score/parts/hold/dist lines get ",limit=<as typed>" at the end of their tag; not given, lines are as before.
# -Counter disarm / disarm_naive / disarm_low (plan R04): the disarm hands. disarm = strike the sword hand only when the opening came from a parry with 0.5 s or more to spare, disarm_naive = the hand on every parry opening, disarm_low = disarm + the leg row on openings that are not parries. A commission with a disarm condition also prints one "disarm," line.
# plan R05b: the "habit," line (with -Habits) gains a grazed column for the GRAZED_PART trigger.
# -Provoke on|<counter> (plan R08d decision 5043): until the main condition meter is full the bot does not finish a staggered opponent; a counter value also replaces -Counter until then. Not given, lines are as before.
# -CloseFinish (plan R09d decision 5141): when the opponent staggers, step in to close before the finisher.
# -SigFinish (plan R12b decision 5387): the knowing hand - never press a graze that would topple the opponent outside its signature pattern.
# -BigFinish (plan R13d decision 5423): like -SigFinish but the big swing (habit reactions included) counts as the opening; the stat line gets ",bigfinish".
# -AddIntent only:<part number>|spread:<n>|big (plan R13d): adds a CommissionIntent (tip bonus 10) to a commission copy; the stat line gets ",addintent=..". A commission with an intent also prints one "intent," line. -Counter spread cycles the sword arm, the centre low row and the sword-side high row on every counter. Not given, lines are as before.
# plan R13k decision 5521: -AddTouch <part numbers, comma separated> puts first touch parts on a first-blood commission copy (stat line gets ",addtouch=.."); -Moments adds one "moment," line (which settlement words fire / hold). Not given, lines are as before.
# plan R13f: a commission whose first-blood condition has first touch parts also prints one "touch," line (runs, on, first_try, missed, full, mean); not given, lines are as before.
# -FinishReact <sec> (plan R09d decision 5141): human reaction per gate before the finisher and its step. Not given, lines are as before.
# -CloseAt <n> (plan R09f decision 5178): step in to close only when the opponent's posture is n or less, then stay.
# -Lunge mid or high (plan R09e decision 5150): the bot steps back and lunges once the opponent is complacent (the duel_bots lunge hand). Not given, lines are as before.
# -Provoke bighead (plan R09e decision 5150): until the main condition meter is full, counter only openings where the head is open, at the centre high cell. A flourish commission also prints one "flourish," line.
# -HabitDive block|retreat, -ShoveStep, -Habits (plan R05a): the retreat routes (late, tight) also back away from a habit reaction dive; the bot that steps back one step on a shove tell started in close range and blocks it; adds "habit," lines. Not given, lines are as before.
# -Opponent may hold several paths separated by commas (split here, passed one --opponent= each).
# The stat line ends with ",<label> <sum>" after the effects{...}: the label is the Korean word for "hit total" and the sum is total hits taken per duel (two decimals).
# Without -Opponent it plays every opponent in data/opponents, 9-cell and flat.
# Judges the run: exit code 0, one "DUEL STATS OK <n>" line, no ERROR lines. The numbers are not judged.
param(
	[switch]$SkipImport,
	[string]$Godot,
	[int]$Runs = 20,
	[double]$Delay = 0.25,
	[double]$Miss = 0.0,
	[string]$Counter = 'mid',
	[string[]]$Opponent = @(),
	[string]$Opening = 'base',
	[double]$Bonus = 0.0,
	[string]$Dive = 'block',
	[string]$Effects = 'on',
	[switch]$Nine,
	[string]$Tier = '',
	[string]$Guard = '',
	[string]$Jitter = '',
	[string]$Commission = '',
	[string]$Finisher = '',
	[string]$Bite = '',
	[string]$Chase = '',
	[switch]$Patient,
	[string]$Aim = '',
	[string]$Spike = '',
	[string]$Meet = '',
	[string]$MeetJitter = '',
	[switch]$MeetFollow,
	[string]$Route = '',
	[string]$StepJitter = '',
	[string]$RetreatOn = '',
	[string]$InOut = '',
	[string]$Throw = '',
	[string]$TimeLimit = '',
	[string]$HabitDive = '',
	[switch]$ShoveStep,
	[switch]$Habits,
	[string]$Provoke = '',
	# Plan R10d decision 5282: run on the extra-order copy (with_extra_order); empty = command unchanged.
	[switch]$Extra,
	[switch]$CloseFinish,
	[switch]$SigFinish,
	[switch]$BigFinish,
	[string]$AddIntent = '',
	[string]$AddTouch = '',
	[switch]$Moments,
	[double]$FinishReact = 0,
	# Plan R11x decision 5325: -Early <sec> presses ahead of the recovery end; -NoBuffer zeroes input_buffer_time on a rules copy; -AddClose adds a CloseFinishCondition to a commission copy.
	[double]$Early = 0,
	[switch]$NoBuffer,
	[switch]$AddClose,
	[int]$CloseAt = 0,
	[string]$Lunge = '',
	# Q02g D5: Godot --log-file target (parallel bot runs keep separate logs). Empty = Godot default, command unchanged.
	[string]$LogFile = ''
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

$inv = [System.Globalization.CultureInfo]::InvariantCulture
$userArgs = "--runs=$Runs --delay=$($Delay.ToString($inv)) --miss=$($Miss.ToString($inv)) --counter=$Counter --opening=$Opening --bonus=$($Bonus.ToString($inv)) --dive=$Dive --effects=$Effects"
if ($Nine) { $userArgs += " --nine" }
if ($Tier) { $userArgs += " --tier=$Tier" }
if ($Guard) { $userArgs += " --guard=$Guard" }
if ($Jitter) { $userArgs += " --jitter=$Jitter" }
if ($Commission) { $userArgs += " --commission=$Commission" }
if ($Finisher) { $userArgs += " --finisher=$Finisher" }
if ($Bite) { $userArgs += " --bite=$Bite" }
if ($Chase) { $userArgs += " --chase=$Chase" }
if ($Patient) { $userArgs += " --patient" }
if ($Aim) { $userArgs += " --aim=$Aim" }
if ($Spike) { $userArgs += " --spike=$Spike" }
if ($Meet) { $userArgs += " --meet=$Meet" }
if ($MeetJitter) { $userArgs += " --meet-jitter=$MeetJitter" }
if ($MeetFollow) { $userArgs += " --meet-follow" }
if ($Route) { $userArgs += " --route=$Route" }
if ($StepJitter) { $userArgs += " --step-jitter=$StepJitter" }
if ($RetreatOn) { $userArgs += " --retreat-on=$RetreatOn" }
if ($InOut) { $userArgs += " --inout=$InOut" }
if ($Throw) { $userArgs += " --throw=$Throw" }
if ($TimeLimit) { $userArgs += " --time-limit=$TimeLimit" }
if ($HabitDive) { $userArgs += " --habit-dive=$HabitDive" }
if ($ShoveStep) { $userArgs += " --shove=step" }
if ($Habits) { $userArgs += " --habits" }
if ($Provoke) { $userArgs += " --provoke=$Provoke" }
if ($Extra) { $userArgs += " --extra" }
if ($CloseFinish) { $userArgs += " --close-finish" }
if ($SigFinish) { $userArgs += " --sig-finish" }
if ($BigFinish) { $userArgs += " --big-finish" }
if ($AddIntent) { $userArgs += " --add-intent=$AddIntent" }
if ($AddTouch) { $userArgs += " --add-touch=$AddTouch" }
if ($Moments) { $userArgs += " --moments" }
if ($FinishReact -gt 0) { $userArgs += " --finish-react=$($FinishReact.ToString($inv))" }
if ($CloseAt -gt 0) { $userArgs += " --close-at=$CloseAt" }
if ($Early -gt 0) { $userArgs += " --early=$($Early.ToString($inv))" }
if ($NoBuffer) { $userArgs += " --no-buffer" }
if ($AddClose) { $userArgs += " --add-close" }
if ($Lunge) { $userArgs += " --lunge=$Lunge" }
foreach ($opponentValue in $Opponent) {
	foreach ($opponentPath in ($opponentValue -split ',')) {
		if ($opponentPath) { $userArgs += " --opponent=$opponentPath" }
	}
}
$logArg = ''
if ($LogFile -ne '') { $logArg = " --log-file `"$LogFile`"" }
$out = cmd /c "`"$Godot`" --headless --path `"$project`"$logArg --script res://tests/duel_stats.gd -- $userArgs 2>&1"
$runExit = $LASTEXITCODE
$out | Where-Object { $_ -match '^(stat|routes|score|modscore|feint|withdraw|parts|hold|cover|meet|INFO|retreat|dist|throw|versus|disarm|habit),|^DUEL STATS|ERROR|WARNING' } | ForEach-Object { Write-Output $_ }

$errors = @($out | Where-Object { $_ -match $errorPattern })
$ok = @($out | Where-Object { $_ -match '^DUEL STATS OK \d+$' })

$reasons = @()
if ($runExit -ne 0) { $reasons += "exit code $runExit" }
if ($ok.Count -ne 1) { $reasons += 'no "DUEL STATS OK" line' }
if ($errors.Count -gt 0) { $reasons += "error lines $($errors.Count)" }

Write-Output ''
if ($reasons.Count -eq 0) {
	Write-Output "RESULT: OK ($($ok[0]), error lines 0)"
	exit 0
}
Write-Output "RESULT: FAIL ($($reasons -join ', '))"
exit 1
