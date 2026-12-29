# Plan 202b (board S3, A1a): Gemma's arm sheet A1a (docs/style/generated/202b-A1a-gemma-arms.png, used as generated). Cut:
#   docs\style\tools\cutarms.ps1 -Sheet docs\style\generated\202b-A1a-gemma-arms.png -Layout <this> -Out <dir>
# up: Grip 571 = last row of the guard lower outline, Cuff 683 = first full dark row of the sleeve top line.
# thrust: Cuff 351 (no cuff line, the fist overlaps the sleeve). aim: the sleeve (y 272..496) and the wrist + fist + sword (y 556..927)
# are two separate pictures, Cuff 525 is the empty row between them. In the art data the fist, sword and blade layers move by
# (-37, -207) sheet px so that the wrist stub end (1240, 638) sits 3 px inside the sleeve cuff centre (1201, 429).
# Joints: sleeve centre, 24..28 px inside the sleeve end.
# After the cut: 202b\capfade.ps1 -Mode C paints out the outline on the top arc of the shoulder cap (the three sleeve pieces and the plain arm), so it does not read as a pinned patch.
@{
  K = 0.42
  Arms = @(
    @{ Kind = 'up'; Name = 'ArmUp'; File = 'arm_up'; Joint = @(450, 931); Grip = 571; Cuff = 683; Sword = @(373, 16, 522); Sleeve = @(400, 500, 978); Fist = @(398, 500); Box = @(373, 16, 522, 978) }
    @{ Kind = 'forward'; Name = 'ArmThrust'; File = 'arm_thrust'; Joint = @(883, 275); Cuff = 351; Sleeve = @(800, 236, 985); Guard = @(888, 478, 108, 30, -30); Split = @(470, 420); Blade = @(880, 490, 1000, 660); Cuts = @(0, 0); Box = @(774, 236, 1000, 660) }
    @{ Kind = 'forward'; Name = 'ArmAim'; File = 'arm_aim'; Joint = @(1269.5, 298); Cuff = 525; Sleeve = @(1110, 250, 1310); Guard = @(1189, 680, 80, 20, -2); Split = @(668, 640); Blade = @(1140, 682, 1260, 940); FistBottom = 694; Cuts = @(0, 0); Box = @(1110, 250, 1310, 940) }
  )
}
