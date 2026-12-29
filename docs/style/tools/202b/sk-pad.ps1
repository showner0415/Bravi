# Plan 202b SK (ASCII only). Adds one transparent column (right) and row (bottom) to the knockarm output so no border pixel is opaque.
# Top-left stays, so joint and tip do not change.
#   powershell -ExecutionPolicy Bypass -File docs/style/tools/202b/sk-pad.ps1 -In <knockarm png> -Out <png>
param([Parameter(Mandatory = $true)][string]$In, [Parameter(Mandatory = $true)][string]$Out)
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Drawing
$a = New-Object Drawing.Bitmap($In)
$b = New-Object Drawing.Bitmap(($a.Width + 1), ($a.Height + 1), [Drawing.Imaging.PixelFormat]::Format32bppArgb)
for ($y = 0; $y -lt $a.Height; $y++) { for ($x = 0; $x -lt $a.Width; $x++) { $b.SetPixel($x, $y, $a.GetPixel($x, $y)) } }
$n = 0
for ($y = 0; $y -lt $b.Height; $y++) { foreach ($x in 0, ($b.Width - 1)) { if ($b.GetPixel($x, $y).A -ge 128) { $n++ } } }
for ($x = 0; $x -lt $b.Width; $x++) { foreach ($y in 0, ($b.Height - 1)) { if ($b.GetPixel($x, $y).A -ge 128) { $n++ } } }
$b.Save($Out, [Drawing.Imaging.ImageFormat]::Png)
"pad,size=$($b.Width)x$($b.Height),edge_a128=$n"
$a.Dispose(); $b.Dispose()
