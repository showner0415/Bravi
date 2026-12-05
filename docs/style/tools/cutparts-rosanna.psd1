# Plan 078b task 4: Rosanna's parts sheet (P1a = docs/style/generated/078b-P1a-rosanna-parts.png), values file kept in the work folder (not in the repo).
# A box = the opaque blob bounding box + 3 (ten blobs on the cut sheet - HP1). Cut outside the repository first (-Sheet / -Out).
# Each part: name, file, box x0,y0,x1,y1 (sheet px), joint x,y (sheet px), scale x,y. units_per_px = K * scale.
# K = 0.55: torso at scale 1 - the stub top (row 490) to the pelvis row 856.8 = 201.8 units; vest hem (left, row 875 + 1) 10.6 below the pelvis; cloak end ~98 above; shoulder row ~192.
# Torso joint x = the neck stub middle (210..289). Legs: scale 1 (same u), joint x = blob middle, pelvis row = top 491 + 16 / u (legs top 16 above the pelvis, toe ~209.5).
# Head: scale 0.87 (u 0.4785) so that the hair top is 112 above the neck joint; joint x = the face middle (chin rows 60..130 of the blob, +95.5), joint y = chin bottom 357 + 5.2 / u.
# Hat: scale 0.85 (width ~100 units), origin = blob middle x, 5.2 units above the brim bottom (row 306). Feather: scale 0.58 (width ~60), left end 24 units right of the origin, bottom 1 unit above it.
# Arm: scale 0.7636 (length 120), joint = top + 13.5 units. Hand: scale 0.824 (fist 41.7 units), joint = top + 2.1 units. Sword: scale 0.9345 (tip to joint 193.8), joint x = blade axis, row 860.
@{
  Sheet = 'docs\style\generated\078b-P1a-rosanna-parts.png'
  Out = 'docs\style\generated\cut-P1a-078b'
  K = 0.55
  Parts = @(
    @('Head', 'head', 77, 131, 288, 359, 175.5, 367.9, 0.87, 0.87), @('HeadOops', 'head_oops', 345, 131, 555, 359, 443.5, 367.9, 0.87, 0.87),
    @('HeadDizzy', 'head_dizzy', 611, 131, 821, 359, 709.5, 367.9, 0.87, 0.87), @('Hat', 'hat', 920, 209, 1138, 308, 1029.5, 294.9, 0.85, 0.85),
    @('Feather', 'feather', 1268, 230, 1461, 317, 1195.8, 318.1, 0.58, 0.58), @('Torso', 'torso', 89, 487, 408, 879, 250, 856.8, 1, 1),
    @('Legs', 'legs', 536, 488, 681, 903, 609.0, 520.1, 1, 1), @('Arm', 'arm', 818, 524, 892, 815, 855.5, 560.0, 0.7636, 0.7636),
    @('Hand', 'hand', 1017, 618, 1114, 714, 1066.0, 625.6, 0.824, 0.824), @('Sword', 'sword', 1262, 480, 1390, 903, 1324.0, 860.0, 0.9345, 0.9345)
  )
}

