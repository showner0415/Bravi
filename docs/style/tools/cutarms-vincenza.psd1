# Plan 114b (board S3b, A1b): Vincenza's arm sheet A1b (docs/style/generated/114b-A1b-vincenza-arms.png, = docs/style/basis/vincenza-arms.png, used as generated). Cut:
#   docs\style\tools\cutarms.ps1 -Sheet docs\style\basis\vincenza-arms.png -Layout <this> -Out <dir>; then recolor-vincenza.ps1 -Mode Finish drops the top 44 rows of arm_up.png (the dark studded wrist band, rows 546..589 of the sheet) and the game's tres moves the fist and sword layers up 41 (S3b).
# up: Grip 457 = middle of the guard lower outline (453-461), Cuff 546 = first full dark row under the fist (A1b: dark band + stud 546-590, rope coils 592-640 below it).
# thrust: Cuff 547 = last full dark row between the rope coils and the fist; guard = bar+lower hand ellipse (836,676,118,58); blade box right of the bar end (x 935..).
# aim: Cuff 597 = last full dark row between the rope coils and the fist; bar is horizontal (rot 0) ellipse (1204,705,100,28); blade = right of the vertical line x 1264.
# Joints: sleeve centre; y = sleeve top + 80 (A1a: 387 = 307 + 80), up = last row 978 - 47.8 = 930.2 (A1a 980 -> 932.2).
@{
  K = 0.295
  Arms = @(
    @{ Kind = 'up'; Name = 'ArmUp'; File = 'arm_up'; Joint = @(452.5, 930.2); Grip = 457; Cuff = 546; Sword = @(372, 14, 534); Sleeve = @(378, 526, 982); Fist = @(380, 523); Box = @(372, 14, 534, 982) }
    @{ Kind = 'forward'; Name = 'ArmThrust'; File = 'arm_thrust'; Joint = @(837, 436); Cuff = 547; Sleeve = @(756, 352, 921); Guard = @(836, 676, 118, 58); Split = @(640, 560); Blade = @(935, 640, 1002, 690); Box = @(718, 352, 1002, 735) }
    @{ Kind = 'forward'; Name = 'ArmAim'; File = 'arm_aim'; Joint = @(1203, 359); Cuff = 597; Sleeve = @(1118, 270, 1280); Guard = @(1204, 705, 100, 28); Split = @(683, 620); Blade = @(1264, 574, 1362, 724); Cuts = @(0, 0); BladeLine = @(1264, 574, 1264, 724); Box = @(1104, 270, 1362, 735) }
  )
}
