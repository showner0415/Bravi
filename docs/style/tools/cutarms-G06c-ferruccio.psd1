# Plan G06c 8386: knocked-aside arm for Ferruccio, 'up' rule + FistLine (blade lies ~41 deg, so the guard is a slanted bar). Sheet = docs/style/basis/ferruccio-arms-knocked.png (= G06c-ferruccio-arm1.png).
# Bare fist: no Glove box, cutarms uses its skin test (same as cutarms-ferruccio.psd1). The ochre sleeve is not skin.
# FistLine (x, y pairs; Sword = above, Fist = below): left of x 472 the guard does not touch the fist, so the line is y 552 = the top edge of the fist's own outline
# (only the grip stub ends on it) and the fist keeps its whole outline. From x 480 the guard lies over the back of the fist, so the line follows the lower edge of the
# guard's outline (last guard fill row + 11), read per column. Past x 515 everything belongs to the sword.
# Cuff = first dark row under the fist (664). Joint x = centre of the sleeve shaft (400..488), y = 42 rows above the last shoulder-end row (975), same depth as armUp.
# K 0.32 = armUp: sleeve 1.00x, fist 1.03x, shoulder -> fist 1.06x. No SleeveCut needed.
@{
  K = 0.32
  Arms = @(
    @{ Kind = 'up'; Name = 'ArmKnocked'; File = 'arm_knocked'; Joint = @(444.5, 933); Grip = 590; Cuff = 664; Sword = @(386, 36, 925); Sleeve = @(396, 492, 976); Fist = @(386, 509); Box = @(386, 36, 925, 976)
      FistLine = @(385, 552, 472, 552, 480, 555, 490, 563, 500, 571, 510, 579, 515, 590, 560, 590) }
  )
}
