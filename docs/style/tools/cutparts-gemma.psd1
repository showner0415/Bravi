# plan 202b board S2 (P1c): sheet docs/style/generated/202b-P1c-gemma-parts.png (torso = the middle of P1a and P1b, user's pick; all ten pieces come from this sheet). K = 1.0, so units/px = the scale columns.
# Run: docs\style\tools\cutparts.ps1 -Layout <this> [-Out <dir>], then docs\style\tools\202b\paint-gemma.ps1 -In <dir> -Out <dir2> (trapped sheet background + spec colours). Box = opaque blob bounding box + 3.
# Art data that goes with these values (board S2): neck (-0.4, -199.8), shoulder (-54, -149), hand_at (0, 112), sword_at (0, 22), hat_at (0, -98).
# Joints (sheet px): head = neck base centre; torso = pelvis (vest seam x, hem as in P1a); legs = pelvis (boot-pair centre x 575, legs top row 467 -> -16 u);
# hat = brim bottom centre; feather = origin set so the stem lands (+18,-12) u from the hat origin; arm = shoulder centre; hand = fist top centre; sword = grip centre.
@{
  Sheet = 'docs\style\generated\202b-P1c-gemma-parts.png'
  Out = 'assets\art\opponents\gemma'
  K = 1.0
  Parts = @(
    @('Head', 'head', 85, 45, 279, 312, 182, 292, 0.47, 0.47),
    @('HeadOops', 'head_oops', 343, 45, 536, 312, 440, 292, 0.47, 0.47),
    @('HeadDizzy', 'head_dizzy', 600, 45, 794, 312, 697, 292, 0.47, 0.47),
    @('Hat', 'hat', 909, 137, 1129, 239, 1019, 225, 0.44, 0.44),
    @('Feather', 'feather', 1265, 140, 1388, 231, 1222, 258, 0.36, 0.36),
    @('Torso', 'torso', 96, 444, 366, 827, 222, 808, 0.501, 0.544),
    @('Legs', 'legs', 460, 464, 694, 935, 575, 499, 0.52, 0.494),
    @('Arm', 'arm', 802, 447, 879, 764, 841, 480, 0.42, 0.42),
    @('Hand', 'hand', 1003, 570, 1098, 662, 1050, 573, 0.38, 0.38),
    @('Sword', 'sword', 1193, 381, 1306, 921, 1250, 876, 0.40, 0.40)
  )
}
