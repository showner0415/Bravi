# Motion reel tool (plan G08 decision 7409). (ASCII only: Windows PowerShell 5.1 reads BOM-less files as ANSI.)
#
#   powershell -ExecutionPolicy Bypass -File tests/run_motion_reel.ps1 -Mode phase -Scene all -Out "$env:TEMP\bravi-G08\phase"
#   powershell -ExecutionPolicy Bypass -File tests/run_motion_reel.ps1 -Mode reel  -Scene all -Out "$env:TEMP\bravi-G08\reel"
#   powershell -ExecutionPolicy Bypass -File tests/run_motion_reel.ps1 -Mode probe -Scene counter -Out "$env:TEMP\bravi-G08\probe"
#
# phase: four fixed breath phases per scene -> <Out>\phase-<scene>-<k>.png (k = 0..3), lines "phase,<scene>,<k>,<t>,<file>",
#        then one eyes-closed shot phase-<scene>-blink.png (line "phase,<scene>,blink,<t>,<file>") or, with no blink art, the line "phase,<scene>,blink,none".
#        Verdict: counter 5 pngs, counter-pair 4 pngs, 5 lines each.
# reel : --write-movie of <Seconds> (default 8) at <Fps>: <Out>\reel-<scene>.<Ext> (png: <Out>\reel-<scene>\frame*.png plus reel-<scene>.html), line "reel,<scene>,<frames>,<blinks>".
#        Verdict: frame count as before, plus counter blinks >= 2 and counter-pair blinks = 0.
# probe: window frame times, <Seconds> (default 10) with motion on, then as long with it off: two "probe," lines per scene (recorded only, no verdict).
#        -First on|off picks which segment comes first (default on); off builds the counter with motion on, then switches it off for the first segment.
# Judges: exit code 0, no ERROR lines (a "resources still in use at exit" ERROR line is left to fail on purpose), the lines and files above.
#
# Godot path: -Godot argument, else the GODOT environment variable, else the candidates in tests/godot_path.ps1.
param(
	[string]$Godot,
	[ValidateSet('phase', 'reel', 'probe')][string]$Mode = 'phase',
	[ValidateSet('counter', 'counter-pair', 'all')][string]$Scene = 'all',
	[string]$Out,
	[string]$Ext = 'avi',
	[double]$Seconds = 0,
	[int]$Fps = 30,
	[ValidateSet('on', 'off')][string]$First = 'on'
)

. "$PSScriptRoot\godot_path.ps1"
$Godot = Find-Godot $Godot
if (-not (Test-Path -LiteralPath $Godot -PathType Leaf)) {
	Write-Output "RESULT: FAIL (Godot not found: $Godot  -- pass -Godot <path> or set GODOT)"
	exit 1
}
if (-not $Out) {
	Write-Output 'RESULT: FAIL (-Out <folder> is required)'
	exit 1
}

$project = Split-Path -Parent $PSScriptRoot
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
$errorPattern = '^\s*(USER |)(SCRIPT |SHADER |)ERROR'
$scenes = if ($Scene -eq 'all') { @('counter', 'counter-pair') } else { @($Scene) }
if ($Seconds -le 0) { $Seconds = if ($Mode -eq 'probe') { 10 } else { 8 } }
New-Item -ItemType Directory -Force -Path $Out | Out-Null

# The first import may log errors while the project theme reads fonts that are not imported yet: import twice, judge the second.
cmd /c "`"$Godot`" --headless --path `"$project`" --import 2>&1" | Out-Null
$import = cmd /c "`"$Godot`" --headless --path `"$project`" --import 2>&1"
$importExit = $LASTEXITCODE
$importErrors = @($import | Where-Object { $_ -match $errorPattern })
if ($importExit -ne 0 -or $importErrors.Count -gt 0) {
	$importErrors | ForEach-Object { Write-Output $_ }
	Write-Output "RESULT: FAIL (import step: exit code $importExit, error lines $($importErrors.Count))"
	exit 1
}

$reasons = @()
$summary = @()
foreach ($name in $scenes) {
	$movieArg = ''
	$quitFrames = [int]([math]::Ceiling($Seconds * $Fps)) + 60
	$moviePath = ''
	if ($Mode -eq 'reel') {
		if ($Ext -eq 'png') {
			$frameDir = Join-Path $Out "reel-$name"
			New-Item -ItemType Directory -Force -Path $frameDir | Out-Null
			$moviePath = Join-Path $frameDir 'frame.png'
		} else {
			$moviePath = Join-Path $Out "reel-$name.$Ext"
		}
		$movieArg = "--write-movie `"$moviePath`" --fixed-fps $Fps"
	}
	$phaseOut = if ($Mode -eq 'phase') { "`"--out=$Out`"" } else { '' }
	$quit = if ($Mode -eq 'reel') { $quitFrames } else { 200000 }
	$run = cmd /c "`"$Godot`" --path `"$project`" $movieArg res://tests/motion_reel.tscn --quit-after $quit -- --mode=$Mode --scene=$name $phaseOut --seconds=$Seconds --fps=$Fps --first=$First 2>&1"
	$runExit = $LASTEXITCODE
	$run | ForEach-Object { Write-Output $_ }
	$errors = @($run | Where-Object { $_ -match $errorPattern })
	if ($runExit -ne 0) { $reasons += "$name exit code $runExit" }
	if ($errors.Count -gt 0) { $reasons += "$name error lines $($errors.Count)" }

	if ($Mode -eq 'phase') {
		$lines = @($run | Where-Object { $_ -match "^phase,$name," })
		$pngs = @(@(0..3) + @('blink') | Where-Object { Test-Path -LiteralPath (Join-Path $Out "phase-$name-$_.png") })
		$wantPngs = if ($name -eq 'counter') { 5 } else { 4 }
		if ($lines.Count -ne 5) { $reasons += "$name phase lines $($lines.Count)" }
		if ($pngs.Count -ne $wantPngs) { $reasons += "$name phase pngs $($pngs.Count), not $wantPngs" }
		$summary += "$name phase $($lines.Count)/$($pngs.Count)"
	} elseif ($Mode -eq 'reel') {
		$lines = @($run | Where-Object { $_ -match "^reel,$name," })
		$want = [int]([math]::Round($Seconds * $Fps))
		if ($lines.Count -ne 1) {
			$reasons += "$name reel lines $($lines.Count)"
		} else {
			$got = [int](($lines[0] -split ',')[2])
			if ([math]::Abs($got - $want) -gt 1) { $reasons += "$name reel frames $got, not $want" }
			$blinks = [int](($lines[0] -split ',')[3])
			if ($name -eq 'counter' -and $blinks -lt 2) { $reasons += "$name reel blinks $blinks, want >= 2" }
			if ($name -eq 'counter-pair' -and $blinks -ne 0) { $reasons += "$name reel blinks $blinks, want 0" }
		}
		if ($Ext -eq 'png') {
			$frames = @(Get-ChildItem -LiteralPath (Split-Path -Parent $moviePath) -Filter '*.png' -ErrorAction SilentlyContinue)
			if ($frames.Count -lt $want - 1) { $reasons += "$name png frames $($frames.Count)" }
			$dir = "reel-$name"
			$html = "<!DOCTYPE html><meta charset=`"utf-8`"><title>$name</title><body style=`"background:#222;margin:0`"><img id=`"f`" style=`"width:100%`"><script>var n=$($frames.Count),i=0,d='$dir/';function p(k){return d+'frame'+String(k).padStart(8,'0')+'.png';}setInterval(function(){document.getElementById('f').src=p(i);i=(i+1)%n;},$([int](1000 / $Fps)));</script>"
			Set-Content -LiteralPath (Join-Path $Out "reel-$name.html") -Value $html -Encoding utf8
		} else {
			$file = Get-Item -LiteralPath $moviePath -ErrorAction SilentlyContinue
			if ($null -eq $file -or $file.Length -le 0) {
				$reasons += "$name movie missing or empty"
			} elseif ($Ext -eq 'avi') {
				$bytes = [System.IO.File]::ReadAllBytes($moviePath)
				$total = [int][System.BitConverter]::ToUInt32($bytes, 48)
				# The movie keeps recording while QuietExit winds down (about 1s of tail): allow up to 2s over.
				if ($total -lt ($want - 1) -or $total -gt ($want + 2 * $Fps)) { $reasons += "$name avi dwTotalFrames $total, not $want..$($want + 2 * $Fps)" }
			}
		}
		$summary += "$name reel"
	} else {
		$lines = @($run | Where-Object { $_ -match "^probe,$name," })
		if ($lines.Count -ne 2) { $reasons += "$name probe lines $($lines.Count)" }
		$summary += "$name probe $($lines.Count)"
	}
}

Write-Output ''
if ($reasons.Count -eq 0) {
	Write-Output "RESULT: OK ($Mode, $($summary -join ', '), error lines 0)"
	exit 0
}
Write-Output "RESULT: FAIL ($($reasons -join ', '))"
exit 1
