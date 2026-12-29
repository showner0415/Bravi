# Plan 202b v1.11: DRAFT cut of the new armAim sheet (A2a). Values are measured on the pose sketch generated/in/202b-in-aim2.png; re-measure on the generated sheet.
#   docs\style\tools\cutarms.ps1 -Sheet <sheet> -Layout <this> -Out <dir>   then   docs\style\tools\202b\rot-aim.ps1 -Dir <dir> -Log <cutarms output> -Dx -20 -Dy -810
# The sheet is 1.5x the other arm sheets (K = 0.42 / 1.5 = 0.28). Sleeve (y 8..425) in arm space, shoulder joint (650, 80).
# Hand drawing (y 443..1008) is half a turn away (blade down) so the row rules work; Cuff 432 is the empty row between the two drawings.
# Art data: rotation 0, upp 0.28, order sleeve, fist, sword, blade. Dx/Dy = sleeve joint - (670, 890), the shoulder as the upside-down hand sees it.
@{
  K = 0.28
  Arms = @(
    @{ Kind = 'forward'; Name = 'ArmAim'; File = 'arm_aim'; Joint = @(650, 80); Cuff = 432; Sleeve = @(578, 2, 876); Guard = @(738, 653, 102, 24, 1); Split = @(640, 600); Blade = @(700, 656, 780, 1014); FistBottom = 678; Cuts = @(0, 0); Box = @(578, 2, 876, 1014) }
  )
}
