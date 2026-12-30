# plan 202b v1.15: capfade -Mode C for a tilted shoulder end (capfade.ps1 only handles a cap at the top or bottom row, the bent A2b sleeve has neither).
# Paints the outline with the sleeve fill in the sector around the axis joint -> dome: full within 30 deg, gone at 70 deg. -Cx -Cy = shoulder joint in piece px, -AxisDeg = screen angle (y down).
param([Parameter(Mandatory)][string]$In, [Parameter(Mandatory)][string]$Out, [Parameter(Mandatory)][double]$Cx, [Parameter(Mandatory)][double]$Cy, [double]$AxisDeg = -36)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot 'lib202b.ps1')
$p = [P202]::Load((Resolve-Path $In).Path); $wid = $p.W; $H = $p.H; $d = $p.D
$ax = [Math]::Cos($AxisDeg * [Math]::PI / 180); $ay = [Math]::Sin($AxisDeg * [Math]::PI / 180)
$r = 0.0; while ($r -lt 200) { $x = [int][Math]::Floor($Cx + $ax * ($r + 1)); $y = [int][Math]::Floor($Cy + $ay * ($r + 1)); if ($x -lt 0 -or $y -lt 0 -or $x -ge $wid -or $y -ge $H -or $d[($y * $wid + $x) * 4 + 3] -lt 128) { break }; $r++ }
if ($r -lt 15 -or $r -gt 80) { throw "cap radius $r - check -Cx -Cy -AxisDeg" }
$fill = New-Object Collections.Generic.List[int]; $box = [int]($r + 2)
for ($y = [Math]::Max(0, [int]$Cy - $box); $y -lt [Math]::Min($H, [int]$Cy + $box); $y++) { for ($x = [Math]::Max(0, [int]$Cx - $box); $x -lt [Math]::Min($wid, [int]$Cx + $box); $x++) {
  $i = ($y * $wid + $x) * 4; if ($d[$i + 3] -eq 255 -and $d[$i + 2] -gt 150) { $fill.Add(([int]$d[$i + 2] -shl 16) -bor ([int]$d[$i + 1] -shl 8) -bor [int]$d[$i]) } } }
$fill.Sort(); $f = $fill[[int]($fill.Count / 2)]; $n = 0
for ($y = [Math]::Max(0, [int]$Cy - $box); $y -lt [Math]::Min($H, [int]$Cy + $box); $y++) { for ($x = [Math]::Max(0, [int]$Cx - $box); $x -lt [Math]::Min($wid, [int]$Cx + $box); $x++) {
  $i = ($y * $wid + $x) * 4; if ($d[$i + 3] -eq 0) { continue }
  $dx = $x + 0.5 - $Cx; $dy = $y + 0.5 - $Cy; $rr = [Math]::Sqrt($dx * $dx + $dy * $dy); if ($rr -lt $r - 16 -or $rr -gt $r + 2) { continue }
  $th = [Math]::Acos([Math]::Max(-1, [Math]::Min(1, ($dx * $ax + $dy * $ay) / [Math]::Max($rr, 0.001)))) * 180 / [Math]::PI
  $wt = if ($th -le 30) { 1 } elseif ($th -ge 70) { 0 } else { (70 - $th) / 40 }; if ($wt -le 0) { continue }
  $m = [Math]::Max(0, [Math]::Min(1, ($r - 10 * (1 - $wt)) - $rr + 0.5)); if ($wt -ge 1) { $m = 1 }; if ($m -le 0) { continue }
  $d[$i + 2] = [byte]($d[$i + 2] + ((($f -shr 16) -band 255) - $d[$i + 2]) * $m); $d[$i + 1] = [byte]($d[$i + 1] + ((($f -shr 8) -band 255) - $d[$i + 1]) * $m); $d[$i] = [byte]($d[$i] + (($f -band 255) - $d[$i]) * $m); $n++ } }
$o = New-Object Drawing.Bitmap($wid, $H, [Drawing.Imaging.PixelFormat]::Format32bppArgb)
$od = $o.LockBits((New-Object Drawing.Rectangle(0, 0, $wid, $H)), 'WriteOnly', 'Format32bppArgb'); for ($y = 0; $y -lt $H; $y++) { [Runtime.InteropServices.Marshal]::Copy($d, $y * $wid * 4, [IntPtr]::Add($od.Scan0, $y * $od.Stride), $wid * 4) }; $o.UnlockBits($od)
$o.Save($Out, [Drawing.Imaging.ImageFormat]::Png); $o.Dispose()
"capsec r=$r px=$n -> $Out"
