# Plan 082b task 5 (S3): cutarms.ps1 (the repo tool, bare hand = skin test) -Sheet docs/style/generated/082b-A1a-ferruccio-arms.png -Layout cutarms-ferruccio.psd1 -Out cut-A1a (work folder, BRAVI_STYLE_WORK = the work folder).
# Rows read with mA2.ps1 (skin test r>=195, r-g>=42, g-b<=45, r-b>=60 so the ochre sleeve is not skin), part 3's blade by eye (crop-p3.png): Blade box and BladeLine (upper edge of the blade, tip side first).
# up: Grip = middle of the dark band over the fist (569-578), Cuff = first dark row under the fist (667); the pommel ring and the forearm go with the sleeve piece.
# forward: Cuff = last dark row above the fist, Guard = cup ellipse (flood fit + 13), Split = (lowest skin row + 8, row where the fist is widest), Blade box.
# Sleeve = his doublet ochre, to the wrist, bare fist (no cuff, no glove). Joints: up = centre of the sleeve shaft, 13.5 units above the shoulder end (the parts arm's own depth); forward = sleeve centre, 23 units under the shoulder end (069b foreshortening).
@{
  K = 0.32
  Arms = @(
    @{ Kind = 'up'; Name = 'ArmUp'; File = 'arm_up'; Joint = @(453, 928.8); Grip = 574; Cuff = 667; Sword = @(375, 21, 531); Sleeve = @(405, 500, 974); Fist = @(385, 521); Box = @(375, 21, 531, 974) }
    @{ Kind = 'forward'; Name = 'ArmThrust'; File = 'arm_thrust'; Joint = @(892.5, 298); Cuff = 345; Sleeve = @(821, 223, 964); Guard = @(889.2, 577.4, 136, 147); Split = @(448, 385); Blade = @(1021, 547, 1089, 594); Box = @(753, 223, 1089, 724) }
    @{ Kind = 'forward'; Name = 'ArmAim'; File = 'arm_aim'; Joint = @(1267.5, 337); Cuff = 427; Sleeve = @(1201, 262, 1342); Guard = @(1271.6, 593.7, 108, 70, 44.2); Split = @(534, 465); Blade = @(1306, 450, 1417, 560); Cuts = @(0, 4); BladeLine = @(1411, 451, 1309, 518); Box = @(1181, 262, 1417, 684) }
  )
}


