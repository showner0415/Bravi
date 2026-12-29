# plan 202b check (20): guard long axis / blade and blade length against V0 (serafina). Plain and raised-arm swords: axis from grip joint to tip, guard = widest cross-section.
# Pointed-at-viewer swords (thrust / aim): blade = guard piece centroid -> tip; guard long axis. Same definitions as mStraight.ps1.
# powershell -File mGuard.ps1 -Art <sketch.json|art.tres>   (no -Art = V0 self check: 186.4/65.0/.349, 224.2/60/.268, 78.9/122.6, 31.8/93.0)
param([string]$Repo = 'C:\godot\bravi-arttools', [string]$Art = "$Repo\data\opponents\serafina_art.tres")
. (Join-Path $PSScriptRoot 'lib202b.ps1')
# same raster as mStraight.ps1: draw the piece at 1 unit = 1 px with its joint at (1000,1000), bilinear, then take alpha >= 128
function Pts($l) { $bmp = New-Object Drawing.Bitmap(2000, 2000, [Drawing.Imaging.PixelFormat]::Format32bppArgb); $g = [Drawing.Graphics]::FromImage($bmp); $g.InterpolationMode = 'HighQualityBilinear'; $g.PixelOffsetMode = 'HighQuality'
  $src = New-Object Drawing.Bitmap($l.File); $g.DrawImage($src, (New-Object Drawing.RectangleF([single](1000 - $l.J[0] * $l.U[0]), [single](1000 - $l.J[1] * $l.U[1]), [single]($src.Width * $l.U[0]), [single]($src.Height * $l.U[1])))); $src.Dispose(); $g.Dispose()
  $tmp = [IO.Path]::GetTempFileName() + '.png'; $bmp.Save($tmp); $bmp.Dispose(); $p = [P202]::Load($tmp); Remove-Item $tmp
  $r = New-Object Collections.ArrayList; for ($i = 0; $i -lt $p.W * $p.H; $i++) { if ($p.Op($i)) { $px = ($i % $p.W) - 999.5; $py = [Math]::Floor($i / $p.W) - 999.5; [void]$r.Add(@($px, $py)) } }; ,$r }
function Tip($l) { ,@((($l.T[0] - $l.J[0]) * $l.U[0]), (($l.T[1] - $l.J[1]) * $l.U[1])) }
function Straight($l) { $t = Tip $l; $len = [Math]::Sqrt($t[0]*$t[0]+$t[1]*$t[1]); $dx = $t[0]/$len; $dy = $t[1]/$len; $lo = @{}; $hi = @{}
  foreach ($q in (Pts $l)) { $u = $q[0]*$dx + $q[1]*$dy; $s = -$q[0]*$dy + $q[1]*$dx; if ($u -gt $len - 30) { continue }; $b = [int][Math]::Floor($u/2); if (-not $lo.ContainsKey($b)) { $lo[$b]=$s; $hi[$b]=$s } else { if ($s -lt $lo[$b]) { $lo[$b]=$s }; if ($s -gt $hi[$b]) { $hi[$b]=$s } } }
  $w = 0; $at = 0; foreach ($k in $lo.Keys) { if ($hi[$k]-$lo[$k] -gt $w) { $w = $hi[$k]-$lo[$k]; $at = $k } }; ,@(($len - ($at*2+1)), ($w+1)) }
function Short($g, $bl) { $pts = Pts $g; $cx = 0; $cy = 0; foreach ($q in $pts) { $cx += $q[0]; $cy += $q[1] }; $cx /= $pts.Count; $cy /= $pts.Count; $best = 0
  for ($a = 0; $a -lt 180; $a += 2) { $c = [Math]::Cos($a*[Math]::PI/180); $s = [Math]::Sin($a*[Math]::PI/180); $mn = 1e9; $mx = -1e9; foreach ($q in $pts) { $u = ($q[0]-$cx)*$c + ($q[1]-$cy)*$s; if ($u -lt $mn) { $mn = $u }; if ($u -gt $mx) { $mx = $u } }; if ($mx-$mn -gt $best) { $best = $mx-$mn } }
  $t = Tip $bl; ,@([Math]::Sqrt(($t[0]-$cx)*($t[0]-$cx)+($t[1]-$cy)*($t[1]-$cy)), $best) }
$a = Read-Art202 $Art $Repo
$lay = { param($key, $re) @($a.arms[$key].layers | Where-Object { $_.name -match $re })[0] }
$r = Straight $a.parts.sword; "blade,sword,$(F202 $r[0]),/V0=$(F202 ($r[0]/186.4) 3) (0.92..1.05),guard=$(F202 $r[1]),guard/blade=$(F202 ($r[1]/$r[0]) 3) (<=0.349)"
$r = Straight (& $lay 'armUp' '_sword$'); "blade,arm_up,$(F202 $r[0]),/V0=$(F202 ($r[0]/224.2) 3),guard=$(F202 $r[1]),guard/blade=$(F202 ($r[1]/$r[0]) 3) (<=0.268 or .22)"
$r = Short (& $lay 'armThrust' '_sword$') (& $lay 'armThrust' '_blade$'); "blade,arm_thrust,$(F202 $r[0]),/V0=$(F202 ($r[0]/78.9) 3),guardLong=$(F202 $r[1]) (<=122.6)"
$r = Short (& $lay 'armAim' '_sword$') (& $lay 'armAim' '_blade$'); "blade,arm_aim,$(F202 $r[0]),/V0=$(F202 ($r[0]/31.8) 3) (record only, plan v1.5),guardLong=$(F202 $r[1]) (<=93.0)"
"guard,holes,sword=$([P202]::Load($a.parts.sword.File).Holes()) (0)"
