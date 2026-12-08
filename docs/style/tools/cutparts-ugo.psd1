# Plan 086b task 7: Ugo's parts sheet P1b recoloured (docs/style/basis/ugo-parts.png is the generated original; Sheet = its copy with the V and C fills moved to the spec hex by recolor-ugo.ps1 (torso box only), saved as $env:TEMP\bravi-style\086b\accepted\ugo-parts.png), Out = assets/art/opponents/ugo. Run: cutparts.ps1 -Layout cutparts-ugo.psd1.
# Box = the opaque blob bounding box + 3 (heads share one 158 x 197 box); K = 0.5417 = 200 units from the neck line (shoulder start row 442.5) to the pelvis, belt centre at -5 (pelvis row 811.73). Scale is NOT taken from the cloak or the gourd.
# Scales (units per px = K x mult): head 0.5041, legs 0.5283, hat 0.4722 / feather 0.4810, arm 0.3230, hand 0.545, sword 0.47. Torso joint x = the neck stub centre (238), legs joint x = the crotch gap centre (1004).
@{
  Sheet = 'accepted\ugo-parts.png'
  Out = 'assets\art\opponents\ugo'
  K = 0.5417
  Parts = @(
    @('Head', 'head', 107, 102, 264, 298, 186.0, 306.31, 0.9307, 0.9307),
    @('HeadOops', 'head_oops', 354, 102, 511, 298, 432.5, 306.31, 0.9307, 0.9307),
    @('HeadDizzy', 'head_dizzy', 601, 102, 758, 298, 680.0, 306.31, 0.9307, 0.9307),
    @('Hat', 'hat', 894, 149, 1115, 278, 1004.5, 245.35, 0.8718, 0.8718),
    @('Feather', 'feather', 1247, 193, 1411, 266, 1256.0, 258.0, 0.8880, 0.8880),
    @('Torso', 'torso', 116, 422, 409, 951, 238.0, 811.73, 1, 1),
    @('Legs', 'legs', 828, 463, 1181, 906, 1004.0, 503.85, 0.9754, 0.9754),
    @('Arm', 'arm', 508, 471, 597, 802, 552.5, 488.30, 0.5963, 0.5963),
    @('Hand', 'hand', 683, 659, 768, 735, 725.5, 673.01, 1.0062, 1.0062),
    @('Sword', 'sword', 1262, 437, 1408, 891, 1332.5, 865.0, 0.8677, 0.8677)
  )
}
