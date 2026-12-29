# plan 202b ruler 18g (decision 8506): shapes of the vest, the folded paper, the glove on the hip and the boot line, on torso / legs pieces (0 deg, no arm).
# powershell -File mVest.ps1 -Art <sketch.json|art.tres>   |   -SelfCheck (diamante tag ratio must be 1.019%)
param([string]$Repo = 'C:\godot\bravi-arttools', [string]$Art = '', [switch]$SelfCheck)
. (Join-Path $PSScriptRoot 'lib202b.ps1')
if ($SelfCheck) {
  $d = [P202]::Load("$Repo\assets\art\opponents\diamante\torso.png"); $b = $d.Blobs($d.Near([int[]]@(0x7E8288, 0x6A6E74), 0.03), $false)[0]; $all = [P202]::Count($d.Opaque())
  "selfcheck,diamante tag=$($b[0]) / torso=$all = $(F202 (100*$b[0]/$all) 3)% box $($b[3]-$b[1]+1)x$($b[4]-$b[2]+1) (work0: 1047 / 102712 = 1.019% 32x43)"; return
}
$a = Read-Art202 $Art $Repo
$t = [P202]::Load($a.parts.torso.File); $J = $a.parts.torso.J; $U = $a.parts.torso.U
$torsoN = [P202]::Count($t.Opaque()); $ob = $t.Blobs($t.Opaque(), $false)[0]; $top = $ob[2]; $hgt = $ob[4] - $ob[2] + 1
# paper (fill + fold shade)
$pm = $t.Near([int[]]@(0xBCA47E, 0xA08A68), 0.03); $blobs = @($t.Blobs($pm, $false) | Where-Object { $_[0] -ge 6 })
if ($blobs.Count -eq 0) { 'paper,NONE (v1.6: no paper on the chest, expected)' } else {
  $p = $blobs[0]; $area = 0; foreach ($q in $blobs) { $area += $q[0] }
  $fill = $p[0] / (($p[3] - $p[1] + 1) * ($p[4] - $p[2] + 1)); $circ = [Math]::Min(1.0, 4 * [Math]::PI * $p[0] / ($p[6] * $p[6]))
  $cx = $t.W / 2.0; $cy = $t.H / 2.0; $min = 1e9
  for ($y = [int]$p[2]; $y -le $p[4]; $y++) { for ($x = [int]$p[1]; $x -le $p[3]; $x++) { if ($pm[$y * $t.W + $x]) { $dd = [Math]::Sqrt([Math]::Pow(($x + 0.5 - $cx) * $U[0], 2) + [Math]::Pow(($y + 0.5 - $cy) * $U[1], 2)); if ($dd -lt $min) { $min = $dd } } } }
  $dk = $t.Dark(); $inPaper = 0; for ($y = [int]$p[2] + 2; $y -le $p[4] - 2; $y++) { for ($x = [int]$p[1] + 2; $x -le $p[3] - 2; $x++) { if ($pm[$y*$t.W+$x-2] -and $pm[$y*$t.W+$x+2] -and $dk[$y*$t.W+$x]) { $inPaper++ } } }
  function Yc($c) { (0.2126 * ($c -shr 16) + 0.7152 * (($c -shr 8) -band 255) + 0.0722 * ($c -band 255)) / 255.0 }
  "paper,area=$(F202 (100*$area/$torsoN) 3)% (0.30..0.61),px=$area/$torsoN,pieces=$($blobs.Count),boxfill=$(F202 $fill 2) (0.40..0.65),circ=$(F202 $circ 2) (<=0.65),axis=$(F202 $p[9] 1)deg (25..55),darkInside=$inPaper (0)"
  "paper,top=$(F202 (100*($p[2]-$top)/$hgt) 1)% (20..45),bottom=$(F202 (100*($p[4]+1-$top)/$hgt) 1)% (<=60),toContact=$(F202 $min 1)u (>=8),dY(paper-vest)=$(F202 ((Yc 0xBCA47E)-(Yc 0xB67E6E)) 3) (+0.06..+0.14),paperY=$(F202 (Yc 0xBCA47E) 3)<=shirtY=$(F202 (Yc 0xBAB294) 3),tintDist=$(F202 (0.2*[Math]::Sqrt(36+1444+1600)/255.0) 3) (<=0.05)"
}
# a: closed holes  b: wide dark blobs  c: small round blobs  d: parallel short lines  (interior dark blobs only = not touching transparent)
foreach ($n in 'torso', 'legs') {
  $g = [P202]::Load($a.parts[$n].File)
  $int = @($g.Blobs($g.Dark(), $false) | Where-Object { $_[5] -eq 0 -and $_[0] -ge 6 })
  $wide = @($int | Where-Object { ($_[3]-$_[1]+1) -gt 3 * ($_[4]-$_[2]+1) -and ($_[3]-$_[1]+1) -gt 20 }).Count
  $round = @($int | Where-Object { $_[10] -ge 4 -and $_[10] -le 14 -and (4*[Math]::PI*$_[0]/($_[6]*$_[6])) -ge 0.7 }).Count
  "vest18,$n,holes=$($g.Holes()) (0),wideDark=$wide (0),roundDark=$round (0),interiorDarkBlobs=$($int.Count) (parallel short lines: <3)"
}
# glove
$l = [P202]::Load($a.parts.legs.File); $gm = $l.Near([int[]]@(0x8C7258, 0x76604A), 0.03); $gb = $l.Blobs($gm, $false)[0]; $gn = [P202]::Count($gm)
$areaU = $gn * $a.parts.legs.U[0] * $a.parts.legs.U[1]; $torsoU = $torsoN * $U[0] * $U[1]
$gy0 = ($gb[2] - $a.parts.legs.J[1]) * $a.parts.legs.U[1]; $gy1 = ($gb[4] + 1 - $a.parts.legs.J[1]) * $a.parts.legs.U[1]
$hem = ($t.H - 3 - $J[1]) * $U[1]; $limit = $hem + (125 - $hem) / 3
"glove,area=$(F202 (100*$areaU/$torsoU) 2)% of torso (<=4),y=$(F202 $gy0 0)..$(F202 $gy1 0) visible below vest hem $(F202 $hem 0); bottom limit (hem + third of thigh)=$(F202 $limit 0),ok=$($gy1 -le $limit)"
