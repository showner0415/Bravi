# Plan 104b board S2 (P1a): Diamante's parts sheet P1a (docs/style/generated/104b-P1a-diamante-parts.png). Cut OUTSIDE the repository: run docs\style\tools\cutparts.ps1 -Layout <this> -Sheet <sheet> -Out <dir>.
# Box = the opaque blob bounding box + 3 (heads share one box). K = 0.57 units/px on the torso: shoulders / belt / hem fit by the torso scale 0.57 (belt centre -20, vest hem +27.6, stub top -213), pelvis row 821.6.
# Scales (units per px = K x mult): head 0.4808, legs 0.5530, hat 0.45, feather 0.27, arm 0.32, hand 0.46, sword 0.44. Neck -200 (T166 formula: height = 200 + head jy*uy + legs (h - jy)*uy).
# Plan 104b2: torso.png is NOT the raw cut - after cutting, run clientprops.ps1 -Spec docs\style\samples\104b2-diamante-torso-tag.psd1 on it (lead tag enlarged). Skipping that brings the old small tag back (test T801 catches it).
@{
  Sheet = 'docs\style\basis\diamante-parts.png'
  Out = 'assets\art\opponents\diamante'
  K = 0.57
  Parts = @(
    @('Head', 'head', 70, 98, 283, 342, 176.5, 348, 0.8435, 0.8435),
    @('HeadOops', 'head_oops', 351, 98, 564, 342, 457.5, 348, 0.8435, 0.8435),
    @('HeadDizzy', 'head_dizzy', 633, 98, 846, 342, 739.5, 348, 0.8435, 0.8435),
    @('Hat', 'hat', 947, 217, 1146, 303, 1046.5, 297, 0.7895, 0.7895),
    @('Feather', 'feather', 1249, 202, 1456, 298, 1262, 290, 0.4737, 0.4737),
    @('Torso', 'torso', 107, 444, 431, 872, 269, 821.6, 1, 1),
    @('Legs', 'legs', 520, 469, 846, 911, 683, 523, 0.9702, 0.9702),
    @('Arm', 'arm', 930, 469, 1019, 840, 974.5, 485, 0.5614, 0.5614),
    @('Hand', 'hand', 1114, 623, 1202, 715, 1158, 638, 0.8070, 0.8070),
    @('Sword', 'sword', 1290, 398, 1430, 894, 1360, 856, 0.7719, 0.7719)
  )
}

