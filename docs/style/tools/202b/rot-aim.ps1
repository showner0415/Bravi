# plan 202b v1.11: new armAim sheet (2x). The hand drawing sits upside down on the sheet (blade down, so the row-based cutarms rules work);
# rotate its three cut pieces back by 180 (lossless) and print the joints for the art data. The sleeve is already in arm space.
#   rot-aim.ps1 -Dir <cutarms out> -Log <cutarms output> [-Dx -Dy: sheet px that move the hand drawing onto the sleeve cuff]
# Sheet px -> art data: upp 0.21, rotation 0. joint' = (w - jx, h - jy) after the turn; (jx, jy) = cutarms joint moved by (Dx, Dy).
param([string]$Dir, [string]$Log, [int]$Dx = 0, [int]$Dy = 0)
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Drawing
# Sheet point P (hand drawing) belongs at arm point J - (P + (Dx, Dy)) where J = sleeve joint: a half turn about the joint.
foreach ($l in Get-Content $Log) {
  if ($l -notmatch '^part,(ArmAim(?:Fist|Sword|Blade)?),(\d+),(\d+),joint (-?[\d.]+),(-?[\d.]+)') { continue }
  $name = $Matches[1]; $w = [int]$Matches[2]; $h = [int]$Matches[3]; $jx = [double]$Matches[4]; $jy = [double]$Matches[5]
  $file = @{ ArmAim = 'arm_aim'; ArmAimFist = 'arm_aim_fist'; ArmAimSword = 'arm_aim_sword'; ArmAimBlade = 'arm_aim_blade' }[$name]
  if ($name -eq 'ArmAim') { "layer,$file,joint $jx,$jy"; continue }
  $p = Join-Path $Dir "$file.png"
  $b = New-Object Drawing.Bitmap($p); $c = $b.Clone((New-Object Drawing.Rectangle(0, 0, $b.Width, $b.Height)), 'Format32bppArgb'); $b.Dispose()
  $c.RotateFlip('Rotate180FlipNone'); $c.Save($p, [Drawing.Imaging.ImageFormat]::Png); $c.Dispose()
  "layer,$file,joint $($w - ($jx - $Dx)),$($h - ($jy - $Dy))"
}
