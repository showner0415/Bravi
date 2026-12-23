# Plan G06e task 4: knocked-aside arm for Guglielmo, Z pose (8430). Sheet = docs/style/basis/guglielmo-arms-knocked.png (copy of generated/G06e-guglielmo-arm5-t2.png).
# Forearm ~25 deg up-left, so the fist sits upper-left of the sleeve and the boundary is the slanted lower outline of the fist:
#   one run cuts the sleeve from a copy of the sheet with MaskSleeve filled (fist erased down to the skin edge) and the sword + fist
#   from a copy with MaskFist filled (sleeve erased down to the outer edge of the fist outline). The outline is in both pieces.
# SleeveTop = first row of the sleeve piece (Cuff = lowest fist row).
# FistLine follows the dark band between the guard's lower outline and the fist (x, y pairs).
# K 0.409 = armUp's 0.403 + 1.5% so the blade reaches knockcheck's 1.00x. SleeveCut removes 39 rows of the upright upper arm so that shoulder -> fist is ~100 units (= hand_at);
# Joint = sheet shoulder end (449, 927), effective pivot 888. rotation_deg in the .tres turns the shoulder -> fist line onto hand_at.
@{
  K = 0.409
  Arms = @(
    @{ Kind = 'up'; Name = 'ArmKnocked'; File = 'arm_knocked'; Joint = @(449, 927); Grip = 665; Cuff = 716; SleeveTop = 660; Sword = @(395, 180, 815); Sleeve = @(330, 505, 978); Fist = @(335, 500); Box = @(330, 180, 815, 978)
      MaskSleeve = @(320,560, 320,650, 348,660, 357,664, 365,672, 378,683, 390,694, 400,702, 408,707, 418,708, 430,707, 440,706, 446,709, 452,712, 560,712, 560,560)
      MaskFist = @(300,662, 348,662, 353,673, 362,680, 375,690, 388,702, 397,711, 403,714, 410,716, 428,716, 437,715, 444,712, 452,708, 560,708, 560,1000, 300,1000)
      FistLine = @(335,580, 404,580, 412,583, 424,589, 440,601, 469,626, 478,637, 484,646, 490,655, 500,664, 530,664)
      SleeveCut = @(852, 890) }
  )
}
