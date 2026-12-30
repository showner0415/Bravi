# plan 202b v1.14: P-tell arm close-ups side by side (screen crop x3, both arms in frame), no bone lines.
# -Names: s6 folders in the order shown; -Labels: captions (default A, B, C...). -Key writes label = folder.
param([string]$Names, [string]$Out, [string]$Key = '', [string]$Labels = '', [int]$Cols = 3, [switch]$Full)
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Drawing
$w = "$env:TEMP\bravi-style\202b\s6"; $n = $Names -split ','
$lab = if ($Labels) { $Labels -split ',' } else { 0..($n.Count - 1) | ForEach-Object { [string][char](65 + $_) } }
# screen crop around both shoulders
$sx = 490; $sy = 210; $sw = 250; $sh = 200; $z = 3
$cw = $sw * $z + 20; $ch = $sh * $z + 40
$sheet = New-Object Drawing.Bitmap(($cw * $Cols), ($ch * [int][Math]::Ceiling($n.Count / $Cols)))
$g = [Drawing.Graphics]::FromImage($sheet); $g.Clear([Drawing.Color]::FromArgb(255, 232, 224, 205)); $g.InterpolationMode = 'HighQualityBicubic'
$font = New-Object Drawing.Font('Malgun Gothic', 20, [Drawing.FontStyle]::Bold); $ink = [Drawing.Brushes]::Black
for ($i = 0; $i -lt $n.Count; $i++) {
  $x = ($i % $Cols) * $cw; $y = [Math]::Floor($i / $Cols) * $ch
  $b = New-Object Drawing.Bitmap("$w\$($n[$i])\composed\p-engage#color.png")
  $g.DrawImage($b, (New-Object Drawing.Rectangle(($x + 10), ($y + 38), ($sw * $z), ($sh * $z))), $sx, $sy, $sw, $sh, [Drawing.GraphicsUnit]::Pixel); $b.Dispose()
  $g.DrawString($lab[$i], $font, $ink, [single]($x + 12), [single]($y + 2))
}
$g.Dispose(); New-Item -ItemType Directory -Force (Split-Path $Out) | Out-Null; $sheet.Save($Out, [Drawing.Imaging.ImageFormat]::Png); $sheet.Dispose()
if ($Key) { [IO.File]::WriteAllLines($Key, [string[]](0..($n.Count - 1) | ForEach-Object { "$($lab[$_]) = $($n[$_])" }), (New-Object Text.UTF8Encoding($true))) }
"ok $Out"
