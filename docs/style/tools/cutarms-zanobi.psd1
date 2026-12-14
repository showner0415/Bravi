# FINAL (plan 100b board S3, accepted): cut with docs\style\tools\cutarms.ps1 -Sheet accepted\zanobi-arms-rc.png -Layout <this> -Out assets\art\opponents\zanobi. The rc sheet = accepted\zanobi-arms.png (the generated 100b-A1a-zanobi-arms.png as drawn) after docs/style/tools/recolor-zanobi.ps1 (input docs/style/basis/zanobi-arms.png;sleeve D AB667D -> A6657C, shadow 935468 -> 8C5266; 0 images).
# Rig values fixed with this cut (not used by the cutter): shoulder (-58, -176), neck (0, -210), hat_at (0, -106.5), hand_at (0, 105), sword_at (0, 19), armUp rotation_deg 180.
# Plan 100b board S3: Zanobi's arm sheet A1a (docs/style/generated/100b-A1a-zanobi-arms.png, 1536x1024; cut from the colour-shifted copy S3\zanobi-arms-rc.png). Cut OUTSIDE the repository:
#   docs\style\tools\cutarms.ps1 -Sheet <sheet> -Layout <this> -Out <dir>   (Glove = the S0 box: G #CDB892 / #B39E78 -> r 159..225 g 138..190 b 100..152 Y 0.55..0.80; measured G tones D0B88F / B39971 stay within 15 channels, no shift)
# K = 0.295 units/px (as 086b). Sheet geometry measured by prof.ps1 / fit.ps1 (S3\): up guard lower outline rows 567..576 (Grip 572), glove lower outline 669..678 (Cuff 674), sleeve rows 705..975, joint x 448 (shaft 397..498), shoulder end row 975 -> joint 45.8 px above = 929.2.
# forward: thrust Cuff 370 (last dark row of the glove top outline), sleeve top 220; cup circle fit centre (882.6,595.0) axes 135.2 x 139.3 +1.5; aim Cuff 436, cup ellipse fit centre (1262.8,604.1) 109.3 x 84.2 tilt 60.6 +1.5; blade tip (1410,493).
@{
  K = 0.295
  Glove = @(159, 225, 138, 190, 100, 152, 0.55, 0.80)
  Arms = @(
    @{ Kind = 'up'; Name = 'ArmUp'; File = 'arm_up'; Joint = @(448, 929.2); Grip = 572; Cuff = 674; Sword = @(371, 17, 529); Sleeve = @(395, 503, 976); Fist = @(372, 528); Box = @(371, 17, 529, 976) }
    @{ Kind = 'forward'; Name = 'ArmThrust'; File = 'arm_thrust'; Joint = @(889.5, 303); Cuff = 370; Sleeve = @(808, 218, 975); Guard = @(882.5, 595, 137, 141); Split = @(482, 418); Blade = @(1010, 566, 1076, 616); Box = @(744, 219, 1078, 738) }
    @{ Kind = 'forward'; Name = 'ArmAim'; File = 'arm_aim'; Joint = @(1260, 309); Cuff = 436; Sleeve = @(1189, 224, 1331); Guard = @(1262.8, 604.1, 113.3, 88.2, 60.6); Split = @(545, 484); Blade = @(1300, 486, 1414, 606); Cuts = @(0, 0); BladeLine = @(1326, 500, 1333, 572); Box = @(1166, 227, 1414, 712) }
  )
}