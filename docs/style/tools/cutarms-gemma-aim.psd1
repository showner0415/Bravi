# Plan 202b v1.15 (A2b): Gemma's P-tell arm, two separate drawings on one sheet (docs/style/generated/202b-A2b-gemma-aim.png).
# Fitted to the generated sheet (try 1). Run tools/202b/a2bcand.ps1 -Cand a2b.
# Joint = shoulder joint (centre of the round end). Cuff = an empty row between the two drawings. Guard = cx,cy,half length,half width,tilt of the cross bar.
# Split = (0,0): the whole guard ellipse is the sword layer (the guard sits in front of the fist, there is skin below it). BladeLine: fist layer stops left of it.
# Move = sheet px added to the lower drawing so that the wrist end sits 3 px inside the sleeve cuff centre.
@{
  K = 0.42
  Arms = @(
    @{ Kind = 'forward'; Name = 'ArmAim'; File = 'arm_aim'; Joint = @(881, 299); Cuff = 500; Sleeve = @(560, 230, 960); Guard = @(712, 627, 66, 17, -62.5); Split = @(0, 0); Blade = @(705, 595, 885, 730); BladeLine = @(738, 595, 738, 730); FistBottom = 760; Cuts = @(0, 0); Box = @(560, 230, 960, 760); Move = @(-22, -439) }
  )
}
