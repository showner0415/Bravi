Add-Type -AssemblyName System.Drawing
$p = "$env:TEMP\bravi-style\202b\s0\pieces"
foreach ($n in 'arm_up','arm_up_fist','arm_up_sword','arm_thrust','arm_thrust_fist','arm_thrust_sword','arm_thrust_blade','arm_aim','arm_aim_fist','arm_aim_sword','arm_aim_blade') {
  $b = [Drawing.Bitmap]::new("$p\$n.png"); $s = 0; $ly = -1
  for ($y=0; $y -lt $b.Height; $y++) { for ($x=0; $x -lt $b.Width; $x++) { $c = $b.GetPixel($x,$y); if ($c.A -ge 128 -and $c.R -ge 200 -and $c.G -ge 140 -and ($c.R - $c.B) -ge 60) { $s++; if ($y -gt $ly) { $ly = $y } } } }
  "$n skin=$s lowestRow=$ly h=$($b.Height)"; $b.Dispose() }
