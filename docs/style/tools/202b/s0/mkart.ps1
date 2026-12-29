# 스케치 조각의 임시 그림 데이터(gemma_art의 꼴, 저장소 밖). probe_v0.gd --art= · mStraight.ps1 -Art 가 읽는다.
$ErrorActionPreference = 'Stop'
$s0 = "$env:TEMP\bravi-style\202b\s0"; $p = "$s0\pieces"
function P($f, $j, $u, $tip, $ol, $part) { $o = [ordered]@{ file = ("$p\$f.png" -replace '\\', '/'); joint = $j; upp = @($u, $u) }; if ($tip) { $o.tip = $tip }; if ($ol) { $o.outline = $ol }; if ($part -ne $null) { $o.part = $part }; $o }
$u = 0.666667; $k = 0.42
function OL($pts, $dx, $dy) { $r = @(); for ($i = 0; $i -lt $pts.Count; $i += 2) { $r += ($pts[$i] - $dx); $r += ($pts[$i + 1] - $dy) }; $r }
$handOl = @(12,4.5, 48,4.5, 57,18, 54,36, 39,47, 12,47, 4.5,36, 4.5,12)
function FistOl($cx, $y0, $y1, $bx, $by) { OL @(($cx-36),$y0, ($cx+34),$y0, ($cx+45),($y0+28), ($cx+40),($y1-14), $cx,$y1, ($cx-40),($y1-16), ($cx-44),($y0+26)) $bx $by }
function TurnOl($pts, [double]$deg, [double]$cx, [double]$cy, [double]$bx, [double]$by) { $c = [Math]::Cos($deg * [Math]::PI / 180); $s = [Math]::Sin($deg * [Math]::PI / 180); $r = @(); for ($i = 0; $i -lt $pts.Count; $i += 2) { $x = $pts[$i] - $cx; $y = $pts[$i + 1] - $cy; $r += [Math]::Round($cx + $x * $c - $y * $s - $bx, 1); $r += [Math]::Round($cy + $x * $s + $y * $c - $by, 1) }; $r }
function FistPts([double]$cx, [double]$y0, [double]$y1) { @(($cx-40),($y0+8), ($cx-30),$y0, ($cx+26),$y0, ($cx+43),($y0+22), ($cx+38),($y1-22), ($cx+10),$y1, ($cx-30),$y1, ($cx-40),($y1-8)) }
$art = [ordered]@{
  neck = @(0, -197.4); shoulder = @(-50, -168); hand_at = @(0, 112); sword_at = @(0, -1); hat_at = @(0, -98)
  parts = [ordered]@{
    legs = (P 'legs' @(90,27) $u); torso = (P 'torso' @(99,301) $u); head = (P 'head' @(66,179) $u); head_oops = (P 'head_oops' @(66,179) $u); head_dizzy = (P 'head_dizzy' @(66,179) $u)
    hat = (P 'hat' @(70,54) $u); feather = (P 'feather' @(-24,77) $u); arm = (P 'arm' @(25,23) $u); hand = (P 'hand' @(30,3) $u $null $handOl); sword = (P 'sword' @(36,299) $u @(36,4.4))
  }
  arms = @(
    [ordered]@{ key = 'armUp'; rotation = 180.0; layers = @((P 'arm_up_sword' @(75.5,915) $k @(76,6) $null -1), (P 'arm_up' @(48.5,248) $k $null $null 3), (P 'arm_up_fist' @(50.5,358) $k $null (TurnOl (FistPts 449 572 664) 0 449 618 398 573) 4)) }
    [ordered]@{ key = 'armThrust'; rotation = 0.0; layers = @((P 'arm_thrust' @(84.5,40) $k $null $null 3), (P 'arm_thrust_fist' @(84.5,-69) $k $null (TurnOl (FistPts 889 350 466) -20 889 408 805 345) 4), (P 'arm_thrust_sword' @(92.5,-145) $k $null $null -1), (P 'arm_thrust_blade' @(9.5,-214) $k @(105,156) $null -1)) }
    [ordered]@{ key = 'armAim'; rotation = 0.0; layers = @((P 'arm_aim' @(81.5,39) $k $null $null 3), (P 'arm_aim_fist' @(81.5,-115) $k $null (TurnOl (FistPts 1262 426 526) -45 1262 476 1188 414) 4), (P 'arm_aim_sword' @(18.5,-176) $k $null $null -1), (P 'arm_aim_blade' @(-56.5,-221) $k @(131,151) $null -1)) }
  )
}
[IO.File]::WriteAllText("$s0\gemma_art_sketch.json", ($art | ConvertTo-Json -Depth 8), (New-Object Text.UTF8Encoding($false)))
"ok $s0\gemma_art_sketch.json"
