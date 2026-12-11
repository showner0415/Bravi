# Plan 086b task 7: Ugo's arm sheet A1a Try 2 (docs/style/basis/ugo-arms.png = the generated original, 1536x1024), values file kept in the repo; Out = assets/art/opponents/ugo.
#   cutarms.ps1 -Sheet docs/style/basis/ugo-arms.png -Layout cutarms-ugo.psd1 -Out assets/art/opponents/ugo   (Glove below = r,g,b ranges + Y range 72,131,47,100,29,78,0.24,0.45 = spec; G01 merged the old cutarms-ugo-glove.ps1, decision 7302; measured G tones stayed inside it, no shift)
# K = 0.295 units/px (same as 084b).
# up: sword box x 371..529, rows 17..Grip 572 (middle of the guard's lower outline 568-576); fist piece rows 573..Cuff+2, Cuff 674 = first row of the glove's lower outline (670-678) under the fingers; the neck band with the round pommel and the bandage go with the sleeve piece.
#   Joint = centre of the sleeve shaft (x 401..497 -> 449), 45.8 px above the shoulder end row 972 (13.5 units).
# forward: Cuff = last dark row of the glove's top outline under the last bandage wrap (thrust 371, aim 437), fist piece starts 2 rows above it; Guard = the cup (thrust: circle; aim: conic fit, tilt 43.6 deg); Split = (lowest row to look for glove, row where the fist is widest); Blade box / BladeLine (aim only). Joint = centre of the sleeve shaft, 23 units (78 px) under the shoulder end row (225 / 231).
@{
  K = 0.295
  Glove = @(72, 131, 47, 100, 29, 78, 0.24, 0.45)
  Arms = @(
    @{ Kind = 'up'; Name = 'ArmUp'; File = 'arm_up'; Joint = @(449, 926.2); Grip = 572; Cuff = 674; Sword = @(371, 17, 529); Sleeve = @(395, 503, 976); Fist = @(372, 528); Box = @(371, 17, 529, 976) }
    @{ Kind = 'forward'; Name = 'ArmThrust'; File = 'arm_thrust'; Joint = @(892, 303); Cuff = 371; Sleeve = @(809, 218, 975); Guard = @(884, 596.5, 138.5, 138.5); Split = @(500, 424); Blade = @(1010, 566, 1076, 616); Box = @(745, 219, 1078, 738) }
    @{ Kind = 'forward'; Name = 'ArmAim'; File = 'arm_aim'; Joint = @(1260.5, 309); Cuff = 437; Sleeve = @(1189, 224, 1331); Guard = @(1260, 621.5, 113, 72, 43.6); Split = @(560, 490); Blade = @(1300, 486, 1414, 606); Cuts = @(0, 0); BladeLine = @(1326, 536, 1308, 566); Box = @(1166, 227, 1414, 712) }
  )
}
