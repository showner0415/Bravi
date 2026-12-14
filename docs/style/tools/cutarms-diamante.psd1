# Plan 104b board S3: Diamante's arm sheet A1a (docs/style/generated/104b-A1a-diamante-arms-t2.png, 1536x1024, used as generated: sleeve 9B874E..9D8950 vs vest D 9F894E). Cut OUTSIDE the repository:
#   docs\style\tools\cutarms.ps1 -Sheet <sheet> -Layout <this> -Out <dir>   (no Glove box: bare-skin branch like cutarms-marzia.psd1; no coloured cuff, the narrow same-colour hem goes with the sleeve piece)
# K = 0.295 units/px (as 086b / 100b), no horizontal scale (8037: guide as is). Sheet geometry measured by s3\lib.ps1 / fit.ps1 (profiles of the background-erased sheet):
#   up: guard lower outline rows 568..576 (Grip 572), fist lower outline + pommel + wrist skin rows 668..694, sleeve top outline starts row 695 (Cuff), sleeve x 401..491 (shaft centre 446), bottom row 974 -> end row 975, joint 45.8 px above = 929.2.
#   forward: thrust hem band lower outline rows 360..368 (Cuff 368, skin from 369), sleeve top row 220 x 830..948 (centre 889.5), joint 78 px under the top = 298; cup circle: outer outline x 748..1019, bottom row 733 -> centre (884,597.5) r 138 (outline measured up to 137.6 off the fit circle);
#   aim: hem lower outline rows 436..445 (Cuff 444, skin from 446), sleeve top row 224 x 1207..1311 (centre 1259.5), joint 302; cup ellipse by fill moments centre (1259.7,618.4) semi 93.8 x 61.6 tilt 44.7 (+10 outline +1.5).
@{
  K = 0.295
  Arms = @(
    @{ Kind = 'up'; Name = 'ArmUp'; File = 'arm_up'; Joint = @(446, 929.2); Grip = 572; Cuff = 695; Sword = @(369, 12, 528); Sleeve = @(396, 497, 976); Fist = @(369, 528); Box = @(369, 12, 528, 976) }
    @{ Kind = 'forward'; Name = 'ArmThrust'; File = 'arm_thrust'; Joint = @(889.5, 298); Cuff = 368; Sleeve = @(815, 217, 975); Guard = @(884, 597.5, 138, 138); Split = @(520, 430); Blade = @(1000, 566, 1078, 622); Box = @(750, 217, 1078, 736) }
    @{ Kind = 'forward'; Name = 'ArmAim'; File = 'arm_aim'; Joint = @(1259.5, 302); Cuff = 444; Sleeve = @(1192, 221, 1334); Guard = @(1259.7, 618.4, 105.3, 73.1, 44.7); Split = @(600, 500); Blade = @(1296, 483, 1414, 612); Cuts = @(0, 0); BladeLine = @(1326, 536, 1304, 572); Box = @(1170, 221, 1414, 705) }
  )
}



