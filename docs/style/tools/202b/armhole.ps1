# plan 202b v1.16: let the P-tell sleeve come out from under the vest. Clears the sleeve pixels that land right of the torso's left armhole outline at the P pose,
# so the torso's own outline and shirt shoulder show there instead of a round cap lying on the vest. Sleeve piece only; the arm has upp 0.42.
# -Jx -Jy = shoulder joint in piece px. -ArmDeg / -Shx -Shy = P tell pose. Torso joint (126,382), upp (0.501,0.544), art shoulder (-52,-166) as gemma_art.tres.
param([Parameter(Mandatory)][string]$In, [Parameter(Mandatory)][string]$Out, [Parameter(Mandatory)][double]$Jx, [Parameter(Mandatory)][double]$Jy,
  [double]$ArmDeg = 56, [double]$Shx = 6, [double]$Shy = -6, [double]$R = 46)
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Drawing
# left edge of the armhole outline in torso.png px: y, x
$edge = @(@(0, 41), @(44, 41), @(52, 43), @(76, 43), @(84, 42), @(92, 41), @(100, 38), @(108, 35), @(116, 31), @(124, 24), @(132, 17), @(150, 19), @(230, 19))
$src = [Drawing.Bitmap]::new((Resolve-Path $In).Path); $b = New-Object Drawing.Bitmap($src)
$c = [Math]::Cos($ArmDeg * [Math]::PI / 180); $s = [Math]::Sin($ArmDeg * [Math]::PI / 180); $n = 0
for ($y = 0; $y -lt $b.Height; $y++) { for ($x = 0; $x -lt $b.Width; $x++) {
  $dx = ($x + 0.5 - $Jx) * 0.42; $dy = ($y + 0.5 - $Jy) * 0.42
  if ($dx * $dx + $dy * $dy -gt $R * $R) { continue }   # shoulder end and armpit; the elbow is 67 units away
  $tx = 126 + (-52 + $Shx + $dx * $c - $dy * $s) / 0.501; $ty = 382 + (-166 + $Shy + $dx * $s + $dy * $c) / 0.544
  $lim = $edge[0][1]
  for ($i = 1; $i -lt $edge.Count; $i++) { $p = $edge[$i - 1]; $q = $edge[$i]; if ($ty -ge $p[0] -and $ty -le $q[0]) { $lim = $p[1] + ($q[1] - $p[1]) * ($ty - $p[0]) / ($q[0] - $p[0]); break } }
  if ($tx -gt $lim -and $b.GetPixel($x, $y).A -gt 0) { $b.SetPixel($x, $y, [Drawing.Color]::Transparent); $n++ } } }
$b.Save($Out, [Drawing.Imaging.ImageFormat]::Png); $b.Dispose(); $src.Dispose()
"armhole cut px=$n -> $Out"
