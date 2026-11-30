# Plan 069b task 5: cutarms.ps1 -Sheet docs/style/basis/bastiano-arms.png -Layout docs/style/tools/cutarms-bastiano.psd1 -Out assets/art/opponents/bastiano (the sheet is A1b, sha256 7738CAF3...C42267BC; -Out must be given).
# Same rules as cutarms-cornelia.psd1. Rows read with mA2.ps1 and checked with cutA.ps1, cups fitted by the second moments of the cup fill and widened by 13 px.
# up:      Grip = middle of the dark band under the guard (567-575 on x448), Cuff = first dark row under the fist's skin (skin ends at 677). The pommel disc (x 437-465, y 683-717) sits on the sleeve top and goes with the sleeve piece.
# forward: Cuff = last dark row above the skin, Guard = cup ellipse cx,cy,rx,ry[,tilt], Split = (lowest row to look for skin, the row where the fist is widest), Blade box.
# His sleeve is the doublet's mulberry B down to the wrist and ends in a plain hem of the same colour (no cuff of another colour, no bare forearm).
# K 0.38 (board S3): his rulers are the raised arm's sleeve shaft against his parts-sheet arm (67 px x 0.6597 x 0.8217 = 36.3 units), the fist against bartolo's fist (42.4 units)
#   and the line 3.6-7.8 units. On the sheet: sleeve 108 px, fist 118 px, line 7 px. No K passes all three (sleeve <= 0.387, line >= 0.514) - as 053b 848a, the line is written and taken:
#   K 0.38 = sleeve 1.13, fist 1.06, line 2.7 units (the two forward sleeves 1.10 / 1.09 - written only).
# Arm 3: the blade leaves the cup on the right (box 1332..1419 x 484..567), right of the fist and sleeve box (x <= 1328), so no Cuts / BladeLine.
# Joints: up = centre of the sleeve shaft (x 397-504), 16 units above the shoulder end; forward = centre of the sleeve shaft (thrust x 838-942, aim x 1211-1314), 23 units under the shoulder end.
@{
  K = 0.38
  Arms = @(
    @{ Kind = 'up'; Name = 'ArmUp'; File = 'arm_up'; Joint = @(450.5, 940.9); Grip = 571; Cuff = 678; Sword = @(374, 21, 526); Sleeve = @(394, 507, 983); Fist = @(384, 516); Box = @(374, 21, 526, 983) }
    @{ Kind = 'forward'; Name = 'ArmThrust'; File = 'arm_thrust'; Joint = @(890, 282.5); Cuff = 352; Sleeve = @(814, 222, 959); Guard = @(886.7, 584.8, 133, 138); Split = @(473, 394); Blade = @(1014, 551, 1074, 597); Box = @(756, 222, 1074, 720) }
    @{ Kind = 'forward'; Name = 'ArmAim'; File = 'arm_aim'; Joint = @(1262.5, 228.5); Cuff = 433; Sleeve = @(1196, 168, 1328); Guard = @(1274.5, 609.7, 110, 92, 42.7); Split = @(550, 471); Blade = @(1332, 484, 1419, 567); Box = @(1176, 168, 1419, 708) }
  )
}
