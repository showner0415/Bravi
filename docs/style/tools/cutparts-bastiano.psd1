# Plan 069b task 4: Bastiano's parts sheet (docs/style/basis/bastiano-parts.png = P1a (generated/069b-P1a-bastiano-parts.png), sha256 DBC062D6...D715240C).
#   053b cutparts-cornelia.psd1's form. A box is the opaque blob bounding box + 3 (ten blobs on the cut sheet - HP1). Cut outside the repository first:
#   docs\style\tools\cutparts.ps1 -Layout <this> -Out assets/art/opponents/bastiano
# Each part: name, file, box x0,y0,x1,y1 (sheet px), joint x,y (sheet px), scale x,y. units_per_px = K * scale.
# K = 79.17 / 120 = 0.6597 (plan S2: k by the doublet's shoulder row, not the cloak): the sketch torso's row 48 runs from the doublet's outer edge (x 4) to the cloak's inner line (x 80) = 76 px x 1.0417;
#   the sheet's widest doublet row 460 runs x 152 .. 272 = 120 px.
# Joints: Torso = the neck stub's middle (x 227-275; the sketch's joint x is its stub middle too), pelvis row = doublet hem bottom 784 + 1 - 26.0 / K = 745.59 (the sketch's hem 26.0 below the pelvis);
#   the cloak outline ends at row 939 (128.3 below), the neck stub top at 393 (232.6 above - under the head).
#   Legs = the middle of the line between the two legs (x 616-629), pelvis row = top 464 + 17.7 / (K x 0.8285) (the sketch's legs top 17.7 above the pelvis); scale 0.8285 gives the toe 213.5 (the sketch's).
#   Head = the blob middle (= between the eye dots 130.5 / 176.5 on the first head), neck joint = chin bottom 288 + 1 + 5.2 / K (the sketch's 5 px under the chin); scale 1 -> top 331.3.
#   Hat = the blob middle x, 5.2 units above the brim bottom (the sketch's); scale 0.776 = the sketch's hat width 116.7 units (the sheet drew it 1.44 x the head, the sketch 1.08 x).
#   Feather = its left end 24 units right of the hat origin and its bottom 1 unit above it (the sketch's place); scale 0.728 = the sketch's feather width 61.5.
#   Arm = the middle, top + 13.5 units; scale 0.8217 = the sketch's arm piece length 119.8 (arm 106.3 from the joint). Hand = the middle, top + 2.1 units; scale 0.916 = the sketch's fist width 41.7.
#   Sword = the blade axis (x 1251-1278), the grip at 0.74 of the way from the guard bottom 814 to the pommel top 850 (the sketch's joint 189 in 175 .. 194); scale 0.7669 = the sketch's tip-to-joint 193.75.
@{
  Sheet = 'docs\style\basis\bastiano-parts.png'
  Out = 'assets\art\opponents\bastiano'
  K = 0.6597
  Parts = @(
    @('Head', 'head', 72, 107, 235, 291, 153.5, 296.9, 1, 1), @('HeadOops', 'head_oops', 313, 107, 476, 291, 394.5, 296.9, 1, 1),
    @('HeadDizzy', 'head_dizzy', 554, 107, 717, 291, 635.5, 296.9, 1, 1), @('Hat', 'hat', 841, 213, 1074, 291, 957.5, 277.8, 0.776, 0.776),
    @('Feather', 'feather', 1164, 232, 1297, 300, 1117.0, 299.1, 0.728, 0.728), @('Torso', 'torso', 149, 390, 381, 942, 251, 745.59, 1, 1),
    @('Legs', 'legs', 539, 461, 706, 889, 622.5, 496.38, 0.8285, 0.8285), @('Arm', 'arm', 820, 496, 892, 722, 856, 523.9, 0.8217, 0.8217),
    @('Hand', 'hand', 1005, 589, 1079, 654, 1042, 595.5, 0.916, 0.916), @('Sword', 'sword', 1202, 454, 1328, 879, 1264.5, 840.6, 0.7669, 0.7669)
  )
}
