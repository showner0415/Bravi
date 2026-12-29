# plan 202b ruler 5 (mHead): head piece. a = head opaque area share of head+torso+legs (compared with the column band), c = brow colour class differs from hair,
# d = hat (top of hatted head <=355 and <= bartolo 360.9, width <= head width x 1.4), e = no closed ring 8..30px around the eyes, hair-tail below the chin <= 25% of head height.
# e is judged on the idle head only: glasses show as 2 rings there (serafina V0 = 2, she wears them; the other 17 column heads = 0). head_oops draws eye whites as rings (2 on most heads), so it is info only.
# powershell -File mHead.ps1 -Art <sketch.json|art.tres>   |   -SelfCheck (runs the column; serafina V0 row first)
param([string]$Repo = 'C:\godot\bravi-arttools', [string]$Art = '', [switch]$SelfCheck)
. (Join-Path $PSScriptRoot 'lib202b.ps1')
function Share($a) { $x = @{}; foreach ($n in 'head', 'torso', 'legs') { $p = [P202]::Load($a.parts[$n].File); $x[$n] = [P202]::Count($p.Opaque()) * $a.parts[$n].U[0] * $a.parts[$n].U[1] }; $x.head / ($x.head + $x.torso + $x.legs) }
$col = @(Get-Column $Repo | Where-Object { -not $_.Aim } | ForEach-Object { @{ n = $_.Name; s = (Share $_.Art) } })
$lo = ($col | ForEach-Object { $_.s } | Measure-Object -Minimum -Maximum)
"headShare,column n=$($col.Count) band=$(F202 (100*$lo.Minimum) 1)..$(F202 (100*$lo.Maximum) 1)%,serafina V0=$(F202 (100*($col | Where-Object { $_.n -eq 'serafina' }).s) 1)%"
if ($SelfCheck -and -not $Art) { $Art = "$Repo\data\opponents\serafina_art.tres" }
$a = Read-Art202 $Art $Repo
"headShare,this=$(F202 (100*(Share $a)) 1)%"
foreach ($n in 'head', 'head_oops', 'head_dizzy') {
  $p = [P202]::Load($a.parts[$n].File)
  # enclosed non-dark regions 8..30px = rings (glasses). Holes of the dark mask.
  $nd = New-Object bool[] ($p.W * $p.H); for ($i = 0; $i -lt $nd.Length; $i++) { $nd[$i] = -not ($p.Op($i) -and $p.Y($i) -lt 0.22) }
  $dk = @($p.Blobs($p.Dark(), $false) | Where-Object { $_[5] -eq 0 })
  # a ring = an enclosed region 8..30px that surrounds a separate dark blob (the eye)
  $rings = @($p.Blobs($nd, $true) | Where-Object { $r = $_; (@($dk | Where-Object { $_[1] -gt $r[1] -and $_[2] -gt $r[2] -and $_[3] -lt $r[3] -and $_[4] -lt $r[4] }).Count -gt 0) -and $_[1] -gt 0 -and $_[2] -gt 0 -and $_[3] -lt $p.W - 1 -and $_[4] -lt $p.H - 1 -and ($_[3]-$_[1]+1) -ge 8 -and ($_[3]-$_[1]+1) -le 30 -and ($_[4]-$_[2]+1) -ge 8 -and ($_[4]-$_[2]+1) -le 30 })
  $w = @($p.Blobs($p.Near([int[]]@(0x6B4A36, 0x5A3E2D), 0.03), $false) | Where-Object { $_[0] -ge 40 }); $tail = 0; if ($w.Count -gt 1) { $o = $p.Blobs($p.Opaque(), $false)[0]; $tail = ($w[1][4] - $w[1][2] + 1) / ($o[4] - $o[2] + 1) }
  "head5tail,$n,second hair blob height/head=$(F202 (100*$tail) 0)% (<=25)"
  "head5e,$n,rings8..30=$($rings.Count) $(if ($n -eq 'head') { '(gate: 0)' } else { '(info only: drawn eye whites are rings too)' }),size=$($p.W)x$($p.H)"
}
$h = $a.parts.head; $p = [P202]::Load($h.File)
$topU = -$a.neck[1] + $h.J[1] * $h.U[1]
"head,bareTop=$(F202 $topU 1),mid=$(F202 ($topU - $h.J[1] * $h.U[1] / 2) 1) (>=252.7)"
$hat = $a.parts.hat; $hp = [P202]::Load($hat.File)
$hatTop = -$a.neck[1] - $a.hat_at[1] + $hat.J[1] * $hat.U[1]
"head5d,hatTop=$(F202 $hatTop 1) (<=355, <=360.9),hatW/headW=$(F202 (($hp.W - 6) * $hat.U[0] / (($p.W - 6) * $h.U[0])) 2) (<=1.4)"
