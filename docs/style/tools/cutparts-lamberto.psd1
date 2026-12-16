# Plan 109b board S2 (P1a): Lamberto's parts sheet P1a (docs/style/generated/109b-P1a-lamberto-parts.png, = docs/style/basis/lamberto-parts.png). Cut OUTSIDE the repository: run docs\style\tools\cutparts.ps1 -Layout <this> -Sheet <sheet> -Out <dir>.
# Re-cutting sword.png needs samples\109b3-lamberto-sword-guard.psd1 run on it again, or the old guard spot returns (T802 catches it).
# Box = the opaque blob bounding box + 3 (heads share one box). K = 0.5 units/px base; torso x 0.504 / y 0.67 (shoulders S 114.5, collar top -243 hidden behind the head, hem +98), pelvis row 778.
# Scales (units per px = K x mult): head 0.445, hat 0.43, feather 0.32, torso x 0.504 / y 0.67, legs 0.49, arm 0.30, hand 0.50, sword 0.49. Neck -199 (T166 formula). Plain arm drawn at ux 0.39 in lamberto_art.tres (8037 plain-arm width multiplier, board S3 A-4).
@{
  Sheet = 'docs\style\basis\lamberto-parts.png'
  Out = 'assets\art\opponents\lamberto'
  K = 0.5
  Parts = @(
    @('Head', 'head', 73, 77, 292, 317, 182.5, 318.5, 0.89, 0.89),
    @('HeadOops', 'head_oops', 362, 77, 581, 317, 471.5, 318.5, 0.89, 0.89),
    @('HeadDizzy', 'head_dizzy', 651, 77, 870, 317, 760.5, 318.5, 0.89, 0.89),
    @('Hat', 'hat', 986, 164, 1164, 250, 1075, 244, 0.86, 0.86),
    @('Feather', 'feather', 1287, 171, 1451, 245, 1292, 239, 0.64, 0.64),
    @('Torso', 'torso', 100, 412, 418, 926, 248.5, 778, 1.008, 1.34),
    @('Legs', 'legs', 959, 436, 1166, 901, 1062.5, 468, 0.98, 0.98),
    @('Arm', 'arm', 529, 457, 608, 854, 568.5, 473, 0.6, 0.6),
    @('Hand', 'hand', 745, 628, 825, 718, 785, 639, 1.0, 1.0),
    @('Sword', 'sword', 1299, 398, 1429, 907, 1364, 880, 0.98, 0.98)
  )
}
