# plan 202b check (1) colPair (rule of 100b 8005): for every other opponent X, D or S must differ from ALL of X's big faces by Y >= 0.10 or hue >= 40 deg.
# X's big faces come from work0-col.md (two torso + two legs colours). Also tint (8505) and contrast (6).
# powershell -File colPair.ps1 [-D '#B67E6E'] [-S '#6A6670']
param([string]$D = '#B67E6E', [string]$S = '#6A6670', [switch]$NoExtra)
$ErrorActionPreference = 'Stop'; $inv = [Globalization.CultureInfo]::InvariantCulture
Add-Type -AssemblyName System.Drawing
function Rgb($h) { $c = [Drawing.ColorTranslator]::FromHtml($h); ,@([double]$c.R, [double]$c.G, [double]$c.B) }
function Lum($h) { $c = Rgb $h; (0.2126 * $c[0] + 0.7152 * $c[1] + 0.0722 * $c[2]) / 255 }
function Hsv($c) { $mx = ($c | Measure-Object -Maximum).Maximum; $mn = ($c | Measure-Object -Minimum).Minimum; $h = 0.0; $dl = $mx - $mn
  if ($dl -gt 0) { if ($mx -eq $c[0]) { $h = 60 * (($c[1] - $c[2]) / $dl) } elseif ($mx -eq $c[1]) { $h = 60 * (($c[2] - $c[0]) / $dl + 2) } else { $h = 60 * (($c[0] - $c[1]) / $dl + 4) } }
  if ($h -lt 0) { $h += 360 }; ,@($h, $(if ($mx -gt 0) { $dl / $mx } else { 0 }), ($mx / 255)) }
function HueD($a, $b) { $d = [Math]::Abs($a - $b); [Math]::Min($d, 360 - $d) }
function Apart($a, $b) { ([Math]::Abs((Lum $a) - (Lum $b)) -ge 0.10) -or ((HueD (Hsv (Rgb $a))[0] (Hsv (Rgb $b))[0]) -ge 40) }
function F($v, $n = 3) { ([double]$v).ToString("F$n", $inv) }
function Dist($a, $b) { $x = Rgb $a; $y = Rgb $b; [Math]::Sqrt([Math]::Pow($x[0]-$y[0],2) + [Math]::Pow($x[1]-$y[1],2) + [Math]::Pow($x[2]-$y[2],2)) / 255 }
$fail = @(); $n = 0; $thin = @()
foreach ($l in (Get-Content (Join-Path $PSScriptRoot 'work0-col.md') -Encoding UTF8)) {
  if ($l -notmatch '^\| ([a-z]+) \| (#[0-9A-F]{6}) \d+% / (#[0-9A-F]{6}) \d+% \| (#[0-9A-F]{6}) \d+% / (#[0-9A-F]{6}) \d+% \|') { continue }
  $name = $Matches[1]; $cols = @($Matches[2], $Matches[3], $Matches[4], $Matches[5]); $n++
  $dOk = @($cols | Where-Object { -not (Apart $D $_) }).Count -eq 0; $sOk = @($cols | Where-Object { -not (Apart $S $_) }).Count -eq 0
  if (-not ($dOk -or $sOk)) { $fail += $name } elseif ($dOk -ne $sOk) { $thin += "$name($(if ($dOk) { 'D' } else { 'S' }))" }
}
"colPair,D=$D,S=$S,others=$n,fail=$($fail.Count) [$($fail -join ' ')],only-one-face=[$($thin -join ' ')]"
if ($NoExtra) { return }
$hD = Hsv (Rgb $D); $hS = Hsv (Rgb $S)
"colour,D hue=$(F $hD[0] 1) S=$(F $hD[1] 2) Y=$(F (Lum $D)) (band 8..18 / .32..45 / .53..60); S hue=$(F $hS[0] 1) S=$(F $hS[1] 2) Y=$(F (Lum $S)) (band 220..290 / <=.14 / .36..44); vs boots #5A4636=$(F (Dist $S '#5A4636')) (>=.12) vs D=$(F (Dist $S $D)) (>=.25)"
$tints = [ordered]@{ pale_grass = '#CCE68C'; yellow = '#FFE640'; orange = '#FFBF33'; big_orange = '#FF801A'; strike_red = '#F23333'; recovery_blue = '#4D80F2'; stagger_purple = '#A659D9' }
foreach ($k in $tints.Keys) {
  $t = Rgb $tints[$k]; $mix = { param($h) $c = Rgb $h; '#{0:X2}{1:X2}{2:X2}' -f [int]($c[0]*0.2+$t[0]*0.8), [int]($c[1]*0.2+$t[1]*0.8), [int]($c[2]*0.2+$t[2]*0.8) }
  $m = & $mix $D; $ms = & $mix $S
  "tint,$k,vest hue $(F $hD[0] 1)->$(F (Hsv (Rgb $m))[0] 1) (shift $(F (HueD $hD[0] (Hsv (Rgb $m))[0]) 1)),dist D=$(F (Dist $D $m)) S=$(F (Dist $S $ms)) (>=.20),paper-vs-vest under tint=$(F (Dist (& $mix '#BCA47E') $m)) (<=.05)"
}
foreach ($p in @(@('skin~L', '#EBC49F', '#BAB294', 0.20), @('skin~D', '#EBC49F', $D, 0.20), @('D~S', $D, $S, 0.25), @('S~T', $S, '#5A4636', 0.12), @('W~skin', '#6B4A36', '#EBC49F', 0.40), @('L~D', '#BAB294', $D, 0.25))) { "contrast,$($p[0])=$(F (Dist $p[1] $p[2])) (>=$($p[3]))" }
