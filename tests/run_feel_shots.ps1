# Feel shots (plan H03 task 1). (ASCII only: Windows PowerShell 5.1 reads BOM-less files as ANSI.)
#
#   powershell -ExecutionPolicy Bypass -File tests/run_feel_shots.ps1 -Group A,B,C -Shots "$env:TEMP\bravi-h03-shots"
#
#   ... -Group G1 (or G0, G2, G3; G = all four)   -SwingOff: G0-G2 with the old curve, G3 skipped (44 shots)   -TrailPull 0.6: one trail pull for every strip, G3 only 5 shots
# G = sword tip and swing (plan R02c 7-2, 59): G0 tip marks 8, G1 kind strips 32, G2 step strips 4, G3 height strips 15. H = disarm marks (plan R04, 4 shots: hint, loosened hand, sword flying at 0.25 s and 0.6 s). No -Group = all (186).
# I = habit reactions (plan R05a, 5 shots: I1 dive, I2 shove tell, I3 shoved, I4 stepped back, I5 big cut silhouette). Needs the second habits of opponents 04 and 07; only with -Group I, not in the default list.
# J = habit reactions next to the opponent's own attacks (plan R05b, 4 shots: J1 raise chain, J2 angry dive, J3 own dive, J4 own low sweep). Only with -Group J, not in the default list; a shot whose attack is not in the data yet prints SKIP and passes.
# K = habit reactions of opponents 05, 06, 08 next to their own attacks (plan R05c, 6 shots: K1 scold, K2 big cut, K3 brim cut, K4 feint cut, K5 slash, K6 cover). Only with -Group K, not in the default list; a shot whose attack is not in the data yet prints SKIP and passes.
# M = hit-moment art on opponent 01 (Bartolo) and 04 (Serafina) (plan G06 8 shots: M1 graze, M2 graze 0.2 s later, M3 hit, M4 open parry, M5 parry 0.3 s later, M6 parry then disarm, M7 Serafina graze, M8 Serafina parry; plan G06b 15 shots: M9-M23 parry / parry 0.3 s later / parry then disarm for opponents 02, 03, 05, 06, 07; plan G06c 17 shots: M24-M38 the same three for opponents 08, 10, 11, 12, 13, M39-M40 open parry on a spike-cover recovery for 08 and 12; plan G06d 22 shots: M41-M58 the same three for opponents 04, 14, 15, 16, 17, 18, M59 spike-cover parry for 17, M60-M62 shoved parry for 14, 18 and Guglielmo; plan G06e 17 shots: M63-M79 slash parry for the seventeen; plan 202b 4 shots: M80-M83 parry / parry 0.3 s later / parry then disarm / slash parry for opponent 19 = 83 in all). Only with -Group M, not in the default list.
# N = recoil motion of a parried blade (plan G06h, 24 shots: for opponents 01, 07 (twice), 02, 03, 14 and 10, 11, 18 (twice each), picked by hit_art_tests T878 where marked, a strip N-<name>-strip of 5 rows x 11 cells and a flip set N-<name>-flip of 5 rows x 46 frames plus an HTML page). Only with -Group N, not in the default list.
# With -Shots, the feel lines are also written to <Shots>\lines.txt.
# Runs tests/feel_shots.tscn (the duel scene, physics off, stepped with advance). Groups: A = my attack step by step (25 shots),
# B = the contact frame of 9 cells x engage/close + 3 lunges (21), C = results and short whiffs (16). D = hit poses of 8 opponents (35), E = opponent strikes (15), F = vignette, sparks, contact marks, afterimage, posture flash (11). No -Group = all (123).
# Prints one "feel,<name>,dist=..,move=..,kink=..,scale=..,sleeve=..,PASS|FAIL" line per shot.
# Judges the run: exit code 0, one "FEEL SHOTS OK <n>" line, no ERROR lines, n feel lines all PASS. Without -Shots no PNG is saved (headless).
param(
	[switch]$SkipImport,
	[string]$Godot,
	[string]$Shots,
	[string]$Group = '',
	[switch]$SwingOff,
	[string]$TrailPull = ''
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

$g3 = 15
if ($SwingOff) { $g3 = 0 } elseif ($TrailPull) { $g3 = 5 }
$counts = @{ A = 25; B = 21; C = 16; D = 35; E = 15; F = 11; G0 = 8; G1 = 32; G2 = 4; G3 = $g3; H = 4; I = 5; J = 4; K = 6; M = 83; N = 24 }
$counts["G"] = $counts["G0"] + $counts["G1"] + $counts["G2"] + $counts["G3"]
$groups = if ($Group) { @($Group -split ',' | ForEach-Object { $_.Trim().ToUpper() } | Where-Object { $_ }) } else { @("A", "B", "C", "D", "E", "F", "G", "H") }
$expected = 0
foreach ($g in $groups) { if ($counts.ContainsKey($g)) { $expected += $counts[$g] } }
$groupArg = if ($Group) { "`"--group=$Group`"" } else { '' }
if ($SwingOff) { $groupArg += ' "--swing=off"' }
if ($TrailPull) { $groupArg += " `"--trail-pull=$TrailPull`"" }

if ($Shots) {
	New-Item -ItemType Directory -Force -Path $Shots | Out-Null
	$out = @()
	cmd /c "`"$Godot`" --path `"$project`" res://tests/feel_shots.tscn --quit-after 60000 -- `"--shots=$Shots`" $groupArg 2>&1" | ForEach-Object { $out += $_; Write-Output $_ }
} else {
	$out = @()
	cmd /c "`"$Godot`" --headless --path `"$project`" res://tests/feel_shots.tscn --quit-after 60000 -- $groupArg 2>&1" | ForEach-Object { $out += $_; Write-Output $_ }
}
$runExit = $LASTEXITCODE

$errors = @($out | Where-Object { $_ -match $errorPattern })
$warnings = @($out | Where-Object { $_ -match '^\s*WARNING:' })
$ok = @($out | Where-Object { $_ -match "^FEEL SHOTS OK $expected$" })
$lines = @($out | Where-Object { $_ -match '^feel,' })
$bad = @($lines | Where-Object { $_ -notmatch ',PASS$' })
if ($Shots) { Set-Content -LiteralPath (Join-Path $Shots 'lines.txt') -Value $lines -Encoding UTF8 }

$reasons = @()
if ($runExit -ne 0) { $reasons += "exit code $runExit" }
if ($ok.Count -ne 1) { $reasons += "no `"FEEL SHOTS OK $expected`" line" }
if ($errors.Count -gt 0) { $reasons += "error lines $($errors.Count)" }
if ($lines.Count -ne $expected -or $bad.Count -gt 0) { $reasons += "feel lines $($lines.Count) (want $expected), not PASS $($bad.Count)" }

Write-Output ''
if ($reasons.Count -eq 0) {
	Write-Output "RESULT: OK ($($ok[0]), error lines 0, warning lines $($warnings.Count))"
	exit 0
}
Write-Output "RESULT: FAIL ($($reasons -join ', '))"
exit 1
