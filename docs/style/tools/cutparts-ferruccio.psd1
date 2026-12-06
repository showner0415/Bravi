# Plan 082b task 4 (S2): Ferruccio's parts sheet P2a (docs/style/generated/082b-P2a-ferruccio-parts.png), values file now kept in the repo (docs/style/tools/); Sheet = docs/style/basis/ferruccio-parts.png (= the generated original), Out = assets/art/opponents/ferruccio. HatAt and the shoulder joint x -58 are read by the work folder's assemble scripts only, not by cutparts.ps1.
# Box = the opaque blob bounding box (alpha >= 128, measure.ps1 cut) + 3. Ten blobs on the cut sheet.
# K = 0.5308 units per px: the neck stub top (torso row 441) to the pelvis = 200.0 units, the pelvis row = hem bottom row 882 - 34.1 / K = 817.8 (the front F2a hem is 34.1 below the pelvis). Not scaled from the sleeves' width.
# Torso: joint x = the neck stub middle (289), joint y = the pelvis row 817.8; both outer sleeves' outer edges (x 128..450) are inside the box.
# Head: scale 1.11 (the F2a front's face width is 60.6 u, the sheet's head at scale 1 is 55.7 u wide and 115 u tall against the front's 138 u; 1.11 keeps the total height 539.9 without a wider face than F2a +2%). Joint x = the face middle (jaw rows), joint y = chin bottom edge row - 4.2 px: with the neck joint at 200 the chin outline sits 197.5 above the pelvis (neck ~6 u visible above the collar, F1b ~6).
# Legs box: x1 grown 50 px to the right so that the box centre (OpponentView.contact_point) lands on the right leg's hose and not on the dark line between the legs (joint x stays 660).
# Hat: scale 1, joint = the blob middle; HatAt -103 hides the whole student cap (hatfit3.ps1 - visible cap px 0, window -100..-107). Feather: left end region. Legs: scale 1, joint x = blob middle 660, joint y = top row 457 + 16 / K = 487.1 (legs top 16 above the pelvis).
# Arm / Hand / Sword: scale 1, joints as in 078b (arm joint = top + 13.5 u, hand = top + 2.1 u, sword tip to joint 193.8 u); A1a / the arm sheet decides them later.
@{
  Sheet = 'docs\style\basis\ferruccio-parts.png'
  Out = 'assets\art\opponents\ferruccio'
  K = 0.5308
  Parts = @(
    @('Head', 'head', 109, 96, 271, 318, 185, 311.8, 1.11, 1.11), @('HeadOops', 'head_oops', 369, 96, 530, 319, 443.5, 312.8, 1.11, 1.11),
    @('HeadDizzy', 'head_dizzy', 628, 96, 789, 318, 702.5, 311.8, 1.11, 1.11), @('Hat', 'hat', 922, 195, 1146, 286, 1034, 241, 1, 1),
    @('Feather', 'feather', 1266, 216, 1427, 282, 1302, 252, 1, 1), @('Torso', 'torso', 125, 438, 453, 884, 289, 817.8, 1, 1),
    @('Legs', 'legs', 603, 454, 768, 887, 660, 487.1, 1, 1), @('Arm', 'arm', 852, 487, 925, 777, 888.5, 515, 1, 1),
    @('Hand', 'hand', 1040, 605, 1119, 674, 1079.5, 612, 1, 1), @('Sword', 'sword', 1246, 452, 1378, 874, 1312, 820, 1, 1)
  )
}
