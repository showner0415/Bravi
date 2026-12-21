# Plan G06b task 8: knocked-aside arm for Lorenzo, 'up' rule + FistLine (blade lies ~38 deg, so the guard is a slanted bar). Sheet = G06b-lorenzo-arm2.png.
# FistLine = the dark band between the guard's lower outline and the fist's top outline, read per column (x, y pairs). Sword = above it, Fist = below it.
# K 0.39: sleeve 0.92x and fist 1.01x of armUp (band +-10%), outline 1.04x. Joint y 927 = centre of the sleeve's round shoulder end on the sheet.
# The generated arm is 11% longer than armUp, so SleeveCut removes 37 sheet rows (819..855) of the straight sleeve and pulls the shoulder end up: the effective pivot
# is 927 - 37 = 890 (shoulder -> fist 118.6 = 0.992 x armUp) and the round end stays whole behind the pivot (plan 7382: fist_d <= 0.3 x fist width).
@{
  K = 0.39
  Arms = @(
    @{ Kind = 'up'; Name = 'ArmKnocked'; File = 'arm_knocked'; Joint = @(425, 927); Grip = 560; Cuff = 673; Sword = @(425, 36, 859); Sleeve = @(374, 474, 975); Fist = @(375, 526); Box = @(374, 36, 859, 975)
      FistLine = @(410, 498, 444, 499, 480, 516, 510, 539, 522, 549, 528, 557, 534, 560, 580, 560)
      SleeveCut = @(819, 855) }
  )
}
