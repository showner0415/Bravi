# Plan 114b (board S2, P1b): Vincenza's parts sheet P1b (docs/style/generated/114b-P1b-vincenza-parts.png, = docs/style/basis/vincenza-parts.png) recoloured by recolor-vincenza.ps1 (D / S / V / L / W moved to the spec hex, 8230) as docs/style/generated/accepted/vincenza-parts.png.
# Run: docs\style\tools\cutparts.ps1 -Layout <this> [-Out <dir>]; then recolor-vincenza.ps1 -Mode Finish -Dir <dir> does the by-hand part (sword grip splice, arm_up trim) - see its header.
# Box = the opaque blob bounding box + 3 (measure.ps1 bg cut, G7 blobs). K = 1.0, so units/px = the scale column.
# Joints (sheet px): head = neck base centre (183, 352; the oops / dizzy heads +289 / +580 x); torso = pelvis, placed so the collar top (strap tips, row 512) is -223 (223 / 0.62 = 359.7 below 512 -> 871.7), the torso ENDS at the hip line, row 873, the cut under the belt (P1b draws the peplum down to 937 - it is cut off, the legs piece carries the apron below);
# legs = the pelvis, placed so the legs top (row 467) is -70 (70 / 0.571 = 122.6 below the top 467 -> 589.6), boots lowest row 965; hat = brim bottom centre; feather = stem; hand = fist top centre; sword = grip centre (handle 826..890 -> 858; the game joint 384 is after the splice, Finish).
# Scales: torso 0.62 x 0.62, legs 0.55 x 0.571 (+3.8%), head 0.481, hat 0.46, feather 0.36, hand 0.52, sword 0.49. arm 0.295 (the plain arm of the game, drawn on this sheet: box = blob 454..595 x 524..924 + 3; joint = shoulder centre x 525, y 566 = 45 px under the top; units/px 0.295 = the A1b arms; the game's hand_at (0, 96) puts the fist top 9.6 u over the bare wrist end).
@{
  Sheet = 'docs\style\generated\accepted\vincenza-parts.png'
  Out = 'assets\art\opponents\vincenza'
  K = 1.0
  Parts = @(
    @('Head', 'head', 71, 70, 324, 377, 183, 352, 0.481, 0.481),
    @('HeadOops', 'head_oops', 360, 70, 613, 377, 472, 352, 0.481, 0.481),
    @('HeadDizzy', 'head_dizzy', 651, 70, 904, 377, 763, 352, 0.481, 0.481),
    @('Hat', 'hat', 976, 253, 1187, 330, 1082, 316, 0.46, 0.46),
    @('Feather', 'feather', 1260, 250, 1419, 324, 1268, 317, 0.36, 0.36),
    @('Torso', 'torso', 52, 509, 390, 873, 221, 871.7, 0.62, 0.62),
    @('Legs', 'legs', 990, 464, 1481, 968, 1236, 589.6, 0.55, 0.571),
    @('Arm', 'arm', 451, 521, 598, 927, 525, 566, 0.295, 0.295),
    @('Hand', 'hand', 652, 765, 753, 873, 703, 775, 0.52, 0.52),
    @('Sword', 'sword', 821, 486, 944, 931, 882, 858, 0.49, 0.49)
  )
}
