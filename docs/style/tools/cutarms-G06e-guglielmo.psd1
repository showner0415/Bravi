# Plan G06e task 4: knocked-aside arm for Guglielmo, 'up' rule + FistLine + CuffLine. Sheet = docs/style/basis/guglielmo-arms-knocked.png (copy of generated/G06e-guglielmo-arm4.png).
# Upper arm upright, forearm ~45 deg, so the sleeve/fist boundary is slanted too:
#   cutarms cuts with Cuff = 735 (the lowest fist row), then re-splits the sleeve + fist pieces along CuffLine (x0, y0, x1, y1, yBelow; sheet px):
#   down-left = sleeve, up-right = fist (1 px overlap into the fist), rows below yBelow are all sleeve. Both pieces are rewritten with tight boxes.
# FistLine follows the dark band between the guard's lower outline and the fist (x, y pairs); left of x 578 it only sets the fist box top (595).
# K 0.403 as armUp (same pixel scale sheet). SleeveCut removes 44 rows of the upright upper arm so that shoulder -> fist is ~100 units (= hand_at);
# Joint = sheet shoulder end (448, 928), effective pivot 884. rotation_deg in the .tres turns the shoulder -> fist line onto hand_at.
@{
  K = 0.403
  Arms = @(
    @{ Kind = 'up'; Name = 'ArmKnocked'; File = 'arm_knocked'; Joint = @(448, 928); Grip = 712; Cuff = 735; Sword = @(578, 360, 1093); Sleeve = @(395, 570, 975); Fist = @(395, 640); Box = @(395, 360, 1093, 975)
      FistLine = @(480, 595, 578, 595, 579, 603, 588, 605, 598, 621, 608, 639, 620, 660, 627, 674, 631, 696, 635, 712, 700, 712)
      SleeveCut = @(850, 893)
      CuffLine = @(504, 668, 543, 731, 770) }
  )
}
