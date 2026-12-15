# Plan 100b board S2 (P1b): Zanobi's re-drawn parts sheet P1b (docs/style/generated/100b-P1b-zanobi-parts.png). Cut OUTSIDE the repository: run docs\style\tools\cutparts.ps1 -Layout <this> -Sheet <sheet> -Out <dir>.
# Box = the opaque blob bounding box + 3 (heads share one box). K = 0.565 units/px on the torso: neck line (shoulder start, torso row ~490) to belt centre (row 853) = 205 units, belt centre at -5 (pelvis row 861.85).
# S3 (plan 100b board S3): the plain Arm piece is widened only (x mult 0.7947 -> 0.449 units/px, y unchanged 0.33) so its paint width 29.2 units equals the A1a sleeves (29.2 / 37.2 foreshortened thrust / 31.9) - A-4 vs the 21.5-unit arm of the pf fit failed (mean 1.53). Cut from the colour-shifted copy accepted\zanobi-parts-rc.png (docs/style/tools/recolor-zanobi.ps1 on docs/style/basis/zanobi-parts.png = the generated original; Sheet below is that copy in the work folder, as in cutparts-ugo.psd1).
# Plan 100b2: torso.png is NOT the raw cut - after cutting, run clientprops.ps1 -Spec docs\style\samples\100b2-zanobi-torso-belt.psd1 on it (belt raised to the waist and levelled). Skipping that brings the old low belt back (test T800 catches it).
# Scales (units per px = K x mult): head 0.5421, legs 0.5427, hat 0.405, feather 0.34, arm 0.33, hand 0.57, sword 0.487. Body-value table fit by the scales only (plan 8014).
@{
  Sheet = 'accepted\zanobi-parts-rc.png'
  Out = 'assets\art\opponents\zanobi'
  K = 0.565
  Parts = @(
    @('Head', 'head', 90, 94, 239, 321, 164.5, 327.59, 0.9595, 0.9595),
    @('HeadOops', 'head_oops', 348, 94, 497, 321, 422.5, 327.59, 0.9595, 0.9595),
    @('HeadDizzy', 'head_dizzy', 607, 94, 756, 321, 681.5, 327.59, 0.9595, 0.9595),
    @('Hat', 'hat', 874, 187, 1073, 287, 973.5, 285, 0.7168, 0.7168),
    @('Feather', 'feather', 1194, 198, 1398, 279, 1210.0, 270.0, 0.6018, 0.6018),
    @('Torso', 'torso', 107, 455, 354, 911, 232, 861.85, 0.9, 1),
    @('Legs', 'legs', 525, 468, 673, 911, 599, 507.85, 0.9605, 0.9605),
    @('Arm', 'arm', 831, 493, 912, 854, 871.5, 538.0, 0.7947, 0.5841),
    @('Hand', 'hand', 1061, 624, 1140, 698, 1100.5, 641.0, 1.0088, 1.0088),
    @('Sword', 'sword', 1293, 438, 1426, 882, 1359.5, 853.0, 0.8619, 0.8619)
  )
}