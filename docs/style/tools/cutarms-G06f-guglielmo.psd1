# Plan G06f task 5 (8440): Guglielmo knocked-aside arm, new pose. Sheet = docs/style/basis/guglielmo-arms-knocked.png (= docs/style/generated/G06f-guglielmo-arm2.png).
# The arm1 values are in commit a0e6bb8f. The S5 values (arm4 sheet, basis/guglielmo-arms-knocked-s5.png) are in cutarms-G06f-guglielmo-s5.psd1.
# Two straight segments (upright upper arm, forearm ~12 deg to the upper right), one cuff line, bare wrist, blade 45 deg. The wrist goes with the fist:
#   cutarms cuts with Cuff = 722 (the lowest fist row), then re-splits the sleeve + fist pieces along CuffLine (x0, y0, x1, y1, yBelow; sheet px),
#   the upper outline of the cuff: below = sleeve, above = fist (1 px overlap into the fist), rows below yBelow are all sleeve. Both pieces are rewritten with tight boxes.
# FistLine follows the dark band between the guard's lower outline and the fist (x, y pairs); left of x 505 it only sets the fist box top (593), right of x 580 everything is guard.
# K puts shoulder -> fist box centre on |rest_fist| 115.4. Joint = centre of the round shoulder end (448, 925). The shoulder end is replaced afterwards by shouldergraft.ps1.
@{
  K = 0.423
  Arms = @(
    @{ Kind = 'up'; Name = 'ArmKnocked'; File = 'arm_knocked'; Joint = @(448, 925); Grip = 677; Cuff = 722; Sword = @(495, 225, 945); Sleeve = @(390, 580, 980); Fist = @(390, 580); Box = @(390, 225, 945, 980)
      FistLine = @(480, 593, 505, 593, 515, 596, 525, 604, 535, 612, 545, 621, 555, 630, 565, 639, 578, 652, 581, 677, 700, 677)
      CuffLine = @(428, 703, 505, 719, 722) }
  )
}
