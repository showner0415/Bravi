# Plan 202b v1.16 (A2c): Gemma's P-tell arm (the current drawn-back arm with its anatomy fixed), two separate drawings on one sheet (docs/style/generated/202b-A2c-gemma-aim.png).
# Fitted to the generated sheet. The sheet given to cutarms is the trimmed copy (202b/trim-a2c.ps1: sleeve forearm -101 px).
# Arm-local space as A1a armAim (blade straight down, P tell arm_deg 56).
# Joint = shoulder joint (centre of the round end). Cuff = an empty row between the two drawings. Guard = cx,cy,half length,half width,tilt of the cross bar.
# Move = sheet px added to the lower drawing so that the wrist end sits 3 px inside the sleeve cuff centre. Sleeve/Box x0 must stay left of the fist and the guard.
@{
  K = 0.42
  Arms = @(
    @{ Kind = 'forward'; Name = 'ArmAim'; File = 'arm_aim'; Joint = @(880, 170); Cuff = 420; Sleeve = @(660, 120, 1010); Guard = @(768, 629, 86, 26, 0); Split = @(0, 0); Blade = @(710, 630, 826, 890); FistBottom = 629; Cuts = @(0, 0); Box = @(660, 120, 1010, 890); Move = @(-12, -254) }
  )
}
