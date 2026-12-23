# Plan G06d: knocked-aside arm for Lamberto (opponent 17), 'up' rule + FistLine (blade lies ~45 deg, so the guard is a slanted bar). Sheet = docs/style/generated/G06d-lamberto-arm1.png (1536x1024). Cut OUTSIDE the repository:
#   docs\style\tools\cutarms.ps1 -Sheet <sheet> -Layout <this> -Out <dir>
# Geometry measured on the background-erased sheet (measure.ps1, then row / column colour runs), same method as cutarms-G06c-ferruccio.psd1.
# FistLine (x, y pairs; Sword = above, Fist = below): left of x 453 the guard does not touch the fist, so the line is y 544 = the top edge of the fist's own outline
# (the fist keeps its whole outline). From x 453 the guard lies over the back of the fist, so the line follows the lower edge of the guard's outline
# (last guard fill row + 11), read per column. Past x 515 everything belongs to the sword (guard lower outline ends by row 595, hence Grip = 597).
# Cuff = first full-width dark row under the fist = top outline of the cuff band (691); the same-colour cuff band goes with the sleeve piece, as armUp.
# Joint x = centre of the sleeve shaft (387..478 -> 433), y = 45.8 px above the shoulder end (last opaque row 975 -> end 976), same depth as armUp.
# K 0.295 = armUp: no change needed (sleeve, fist and shoulder -> fist are all inside the same-person band).
# Glove = copied from cutarms-lamberto.psd1 (shaded skin (195,136,94)). The 'up' kind does not read it; kept so a re-cut with a 'forward' row is not cut too high.
@{
  Glove = @(192, 250, 125, 212, 75, 165)
  K = 0.295
  Arms = @(
    @{ Kind = 'up'; Name = 'ArmKnocked'; File = 'arm_knocked'; Joint = @(433, 930.2); Grip = 597; Cuff = 691; Sword = @(374, 22, 994); Sleeve = @(380, 486, 976); Fist = @(374, 513); Box = @(374, 22, 994, 976)
      FistLine = @(374, 544, 453, 544, 462.5, 550, 478.5, 562, 494.5, 572, 510.5, 584, 516, 597, 560, 597) }
  )
}
