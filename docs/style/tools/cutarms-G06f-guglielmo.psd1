# Plan G06f task 5 (8440): Guglielmo knocked-aside arm, new pose. Sheet = docs/style/basis/guglielmo-arms-knocked.png (= docs/style/generated/G06f-guglielmo-arm1.png).
# The S5 values (arm4 sheet, basis/guglielmo-arms-knocked-s5.png) are kept in cutarms-G06f-guglielmo-s5.psd1.
# Upright upper arm, elbow bent to the upper right, blade ~45 deg. The sleeve/fist boundary is the slanted lower-left outline of the fist:
#   cutarms cuts with Cuff = 724 (the lowest fist row), then re-splits the sleeve + fist pieces along CuffLine (x0, y0, x1, y1, yBelow; sheet px):
#   down-left = sleeve, up-right = fist (1 px overlap into the fist), rows below yBelow are all sleeve. Both pieces are rewritten with tight boxes.
# FistLine follows the dark band between the guard's lower outline and the fist (x, y pairs); left of x 505 it only sets the fist box top (592).
# K puts shoulder -> fist centre on |rest_fist| 115.4. Joint = centre of the round shoulder end (447, 925). The shoulder end is replaced afterwards by shouldergraft.ps1.
@{
  K = 0.419
  Arms = @(
    @{ Kind = 'up'; Name = 'ArmKnocked'; File = 'arm_knocked'; Joint = @(447, 925); Grip = 677; Cuff = 724; Sword = @(495, 225, 945); Sleeve = @(390, 580, 980); Fist = @(390, 580); Box = @(390, 225, 945, 980)
      FistLine = @(480, 592, 505, 592, 513, 598, 521, 603, 570, 656, 576, 667, 590, 677, 700, 677)
      CuffLine = @(438, 672, 492, 723, 724) }
  )
}
