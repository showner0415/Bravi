# plan 202b board S2 (P1b): sheet docs/style/generated/202b-P1b-gemma-parts.png (torso redrawn; the other nine drawn again with it). K = 1.0.
# Run: docs\style\tools\cutparts.ps1 -Layout <this> [-Out <dir>]. Box = opaque blob bounding box + 3 (measure.ps1 bg cut).
# Art values as in cutparts-gemma.psd1: neck (-0.4, -199.8), shoulder (-54, -149), hand_at (0, 112), sword_at (0, 22), hat_at (0, -98).
# Torso joint = vest seam x 221, hem as in P1a. Other joints = P1a joints moved by their box offset.
# Enclosed sheet background (if any) stays opaque after the cut - clear it before accepting.
@{
  Sheet = 'docs\style\generated\202b-P1b-gemma-parts.png'
  Out = 'assets\art\opponents\gemma'
  K = 1.0
  Parts = @(
    @('Head', 'head', 85, 46, 278, 311, 182, 291, 0.47, 0.47),
    @('HeadOops', 'head_oops', 343, 46, 535, 311, 440, 291, 0.47, 0.47),
    @('HeadDizzy', 'head_dizzy', 600, 46, 793, 312, 697, 291, 0.47, 0.47),
    @('Hat', 'hat', 909, 137, 1128, 239, 1019, 225, 0.44, 0.44),
    @('Feather', 'feather', 1265, 140, 1387, 231, 1222, 258, 0.36, 0.36),
    @('Torso', 'torso', 95, 446, 348, 826, 221, 807, 0.51, 0.544),
    @('Legs', 'legs', 460, 464, 694, 934, 575, 499, 0.52, 0.494),
    @('Arm', 'arm', 802, 447, 879, 764, 841, 480, 0.42, 0.42),
    @('Hand', 'hand', 1002, 570, 1097, 662, 1049, 573, 0.38, 0.38),
    @('Sword', 'sword', 1193, 381, 1306, 921, 1250, 876, 0.40, 0.40)
  )
}
