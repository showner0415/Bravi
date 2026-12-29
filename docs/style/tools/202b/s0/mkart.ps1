# 스케치 조각의 임시 그림 데이터(gemma_art의 꼴, 저장소 밖). probe_v0.gd --art= · mStraight.ps1 -Art 가 읽는다.
$ErrorActionPreference = 'Stop'
$s0 = "$env:TEMP\bravi-style\202b\s0"; $p = "$s0\pieces"
function P($f, $j, $u, $tip, $ol, $part) { $o = [ordered]@{ file = ("$p\$f.png" -replace '\\', '/'); joint = $j; upp = @($u, $u) }; if ($tip) { $o.tip = $tip }; if ($ol) { $o.outline = $ol }; if ($part -ne $null) { $o.part = $part }; $o }
$u = 0.666667; $k = 0.42
function OL($pts, $dx, $dy) { $r = @(); for ($i = 0; $i -lt $pts.Count; $i += 2) { $r += ($pts[$i] - $dx); $r += ($pts[$i + 1] - $dy) }; $r }
$handOl = @(10.5,6.5, 49.5,6.5, 55.5,23, 52.5,39.5, 42,48.5, 18,48.5, 7.5,39.5, 4.5,23)
function FistOl($cx, $y0, $y1, $bx, $by) { OL @(($cx-36),$y0, ($cx+34),$y0, ($cx+45),($y0+28), ($cx+40),($y1-14), $cx,$y1, ($cx-40),($y1-16), ($cx-44),($y0+26)) $bx $by }
$art = [ordered]@{
  neck = @(0, -197.4); shoulder = @(-50, -168); hand_at = @(0, 96); sword_at = @(0, -1); hat_at = @(0, -98)
  parts = [ordered]@{
    legs = (P 'legs' @(87,27) $u); torso = (P 'torso' @(92,301) $u); head = (P 'head' @(66,179) $u); head_oops = (P 'head_oops' @(66,179) $u); head_dizzy = (P 'head_dizzy' @(66,179) $u)
    hat = (P 'hat' @(70,54) $u); feather = (P 'feather' @(-24,77) $u); arm = (P 'arm' @(29,32) $u); hand = (P 'hand' @(30,5) $u $null $handOl); sword = (P 'sword' @(36,299) $u @(36,4.4))
  }
  arms = @(
    [ordered]@{ key = 'armUp'; rotation = 180.0; layers = @((P 'arm_up_sword' @(75.5,915) $k @(76,6) $null -1), (P 'arm_up' @(48.5,248) $k $null $null 3), (P 'arm_up_fist' @(50.5,358) $k $null (FistOl 449 572 664 398 573) 4)) }
    [ordered]@{ key = 'armThrust'; rotation = 0.0; layers = @((P 'arm_thrust' @(49.5,56) $k $null $null 3), (P 'arm_thrust_fist' @(49.5,-69) $k $null (FistOl 889 349 500 840 345) 4), (P 'arm_thrust_sword' @(113.5,-162) $k $null $null -1), (P 'arm_thrust_blade' @(-50.5,-184) $k @(125,89) $null -1)) }
    [ordered]@{ key = 'armAim'; rotation = 0.0; layers = @((P 'arm_aim' @(51.5,55) $k $null $null 3), (P 'arm_aim_fist' @(51.5,-115) $k $null (FistOl 1269 418 570 1218 414) 4), (P 'arm_aim_sword' @(83.5,-217) $k $null $null -1), (P 'arm_aim_blade' @(-42.5,-121) $k @(197,7) $null -1)) }
  )
}
[IO.File]::WriteAllText("$s0\gemma_art_sketch.json", ($art | ConvertTo-Json -Depth 8), (New-Object Text.UTF8Encoding($false)))
"ok $s0\gemma_art_sketch.json"
