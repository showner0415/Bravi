# S5 values kept - Plan G06f S5 (8439): Guglielmo knocked-aside arm re-cut from the arm4 sheet so that the fist centre lands on rest_fist (8433), not on Hand.
# Sheet = docs/style/basis/guglielmo-arms-knocked-s5.png (= docs/style/basis/guglielmo-arms-knocked.png of commit 69093cb4; the un-suffixed file is the arm5 sheet).
# Values = cutarms-G06e-guglielmo.psd1 of 69093cb4 (arm4), except: SleeveCut (850, 893) dropped - the upright upper arm keeps all its rows,
# so shoulder -> fist is ~113 units (|rest_fist| 115.4; with the 44 rows removed it was ~97). The shoulder end is replaced afterwards by shouldergraft.ps1.
# Upper arm upright, forearm ~45 deg, so the sleeve/fist boundary is slanted too:
#   cutarms cuts with Cuff = 735 (the lowest fist row), then re-splits the sleeve + fist pieces along CuffLine (x0, y0, x1, y1, yBelow; sheet px):
#   down-left = sleeve, up-right = fist (1 px overlap into the fist), rows below yBelow are all sleeve. Both pieces are rewritten with tight boxes.
# FistLine follows the dark band between the guard's lower outline and the fist (x, y pairs); left of x 578 it only sets the fist box top (595).
# K 0.403 as armUp (same pixel scale sheet). Joint = sheet shoulder end (448, 928). rotation_deg in the .tres turns the shoulder -> fist line onto rest_fist.
@{
  K = 0.403
  Arms = @(
    @{ Kind = 'up'; Name = 'ArmKnocked'; File = 'arm_knocked'; Joint = @(448, 928); Grip = 712; Cuff = 735; Sword = @(578, 360, 1093); Sleeve = @(395, 570, 975); Fist = @(395, 640); Box = @(395, 360, 1093, 975)
      FistLine = @(480, 595, 578, 595, 579, 603, 588, 605, 598, 621, 608, 639, 620, 660, 627, 674, 631, 696, 635, 712, 700, 712)
      CuffLine = @(504, 668, 543, 731, 770) }
  )
}
