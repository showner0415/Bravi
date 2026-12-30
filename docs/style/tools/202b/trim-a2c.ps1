# plan 202b v1.16: A2c sheet came with the sleeve forearm too long (elbow->cuff 220 sheet px, sketch 118, upper arm 159).
# Copy of the sheet with 101 columns removed from the straight level part of the forearm: the sleeve end moves right. The generated sheet is not touched.
param([string]$Out = "$env:TEMP\bravi-style\202b\s13\sheet-a2c-fit.png", [int]$N = 101)
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Drawing
$src = [Drawing.Bitmap]::new([IO.Path]::GetFullPath("$PSScriptRoot\..\..\generated\202b-A2c-gemma-aim.png"))
$b = New-Object Drawing.Bitmap($src)
$x0 = 720; $x1 = 775   # columns [x0,x1) hold the sleeve end plus a bit of straight tube
for ($y = 255; $y -lt 365; $y++) {
  for ($x = $x0; $x -lt $x1; $x++) { $b.SetPixel($x + $N, $y, $src.GetPixel($x, $y)) }
  for ($x = $x0; $x -lt $x0 + $N; $x++) { $b.SetPixel($x, $y, $src.GetPixel($x - 300, $y)) }
}
New-Item -ItemType Directory -Force (Split-Path $Out) | Out-Null
$b.Save($Out, [Drawing.Imaging.ImageFormat]::Png); $b.Dispose(); $src.Dispose()
"ok $Out (forearm -$N px)"
