# Plan 109b board S3: Lamberto's arm sheet A1a (docs/style/generated/109b-A1a-lamberto-arms.png, 1536x1024, used as generated). Cut OUTSIDE the repository:
#   docs\style\tools\cutarms.ps1 -Sheet <sheet> -Layout <this> -Out <dir>   (no Glove box: bare-skin branch; the same-colour cuff band goes with the sleeve piece)
# K = 0.295 units/px as 104b (no horizontal scale, 8037). Sheet geometry measured on the background-erased sheet (s3\lib.ps1 profiles, s3\fit.ps1 for the bars):
#   up: blade top row 19, guard rows 540..579 (lower outline 571..579, Grip 575), fist + pommel + wrist skin rows 580..694, cuff band top outline from row 695 (Cuff), sleeve x 404..494 (band 399..498), bottom row 973 -> end 974, joint 45.8 px above = 928.2.
#   forward thrust: sleeve top row 347 x 762..860 (centre 811), band lower outline rows 496..504 (Cuff 504, skin from 505), joint 78 px under the top = 425; the cross guard is a straight bar rows 616..663, x 713..912 (fill by moments centre 813.4,638.8), seen end-on: the straight bar is covered by a LONG ellipse (corners of the bar must stay inside).
#   forward aim: sleeve top row 271 x 1155..1248 (centre 1201.5), band lower outline rows 569..577 (Cuff 577), joint 349; bar tilted 18.9 deg (fill centre 1207.6,712.2), blade goes up-right from the bar's right end to the tip (1360,612).
@{
  # Glove = the skin box for the split rows (value-file threshold of the skin branch): the default skin test (r >= 200, g >= 140) misses the shaded skin (195,136,94); the box stays clear of the steel blends (r-b < 60), so shaded fist columns were split too high (thrust split 528..618).
  Glove = @(192, 250, 125, 212, 75, 165)
  K = 0.295
  Arms = @(
    @{ Kind = 'up'; Name = 'ArmUp'; File = 'arm_up'; Joint = @(449, 928.2); Grip = 575; Cuff = 695; Sword = @(371, 14, 530); Sleeve = @(396, 501, 976); Fist = @(371, 530); Box = @(371, 14, 530, 976) }
    @{ Kind = 'forward'; Name = 'ArmThrust'; File = 'arm_thrust'; Joint = @(811, 425); Cuff = 504; Sleeve = @(733, 344, 897); Guard = @(813.4, 639.5, 118, 46); Split = @(622, 560); Blade = @(905, 600, 1000, 676); Box = @(700, 344, 1000, 676) }
    @{ Kind = 'forward'; Name = 'ArmAim'; File = 'arm_aim'; Joint = @(1201.5, 349); Cuff = 577; Sleeve = @(1137, 268, 1272); Guard = @(1207.6, 712.2, 90, 40, 18.9); Split = @(702, 630); Blade = @(1230, 600, 1365, 748); BladeLine = @(1268, 676, 1218, 745); Box = @(1130, 268, 1365, 748) }
  )
}





