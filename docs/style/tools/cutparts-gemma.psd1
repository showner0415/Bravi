# plan 202b board S2 (P1a): Gemma parts sheet docs/style/generated/202b-P1a-gemma-parts.png cut into ten pieces. K = 1.0, so units/px = the scale columns.
# Run: docs\style\tools\cutparts.ps1 -Layout <this> [-Sheet <png>] [-Out <dir>]. Box = opaque blob bounding box + 3 (measure.ps1 bg cut).
# Art data that goes with these values (board S2): neck (-0.4, -199.8), shoulder (-54, -149), hand_at (0, 112), sword_at (0, 22), hat_at (0, -98).
# Enclosed sheet background stays opaque after the cut (head 156,183..163,195; head_oops 154,182..163,198; torso 215,163..217,174 px in piece) - clear it before accepting.
# Joints (sheet px): head = neck base centre (183, 292; oops / dizzy +258 / +515 x); torso = pelvis (vest seam x 223, hem at +14 u); legs = pelvis (boot-pair centre x 575, legs top row 467 -> -16 u);
# hat = brim bottom centre; feather = origin set so the stem lands (+18,-12) u from the hat origin; arm = shoulder centre; hand = fist top centre; sword = grip centre.
@{
  Sheet = 'docs\style\generated\202b-P1a-gemma-parts.png'
  Out = 'assets\art\opponents\gemma'
  K = 1.0
  Parts = @(
    @('Head', 'head', 86, 44, 280, 312, 183, 292, 0.47, 0.47),
    @('HeadOops', 'head_oops', 343, 44, 537, 312, 441, 292, 0.47, 0.47),
    @('HeadDizzy', 'head_dizzy', 601, 44, 794, 312, 698, 292, 0.47, 0.47),
    @('Hat', 'hat', 909, 137, 1129, 239, 1019, 225, 0.44, 0.44),
    @('Feather', 'feather', 1265, 140, 1388, 231, 1222, 258, 0.36, 0.36),
    @('Torso', 'torso', 100, 441, 381, 827, 223, 808, 0.501, 0.544),
    @('Legs', 'legs', 460, 464, 694, 935, 575, 499, 0.52, 0.494),
    @('Arm', 'arm', 803, 447, 879, 764, 841, 480, 0.42, 0.42),
    @('Hand', 'hand', 1003, 570, 1098, 662, 1050, 573, 0.38, 0.38),
    @('Sword', 'sword', 1193, 381, 1306, 921, 1250, 876, 0.40, 0.40)
  )
}