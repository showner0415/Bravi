# Plan 084b board S3: Marzia's arm sheet A1a (docs/style/basis/marzia-arms.png), values file now kept in the repo (docs/style/tools/); Sheet = docs/style/basis/marzia-arms.png (= the generated original), Out = assets/art/opponents/marzia.
# cutarms.ps1 (repo tool, unchanged) separates the bare fist from the bare forearm because the cut rows sit on the dark wrist band:
#   up: Grip = middle of the guard's lower outline (566-574), Cuff = first dark row of the wrist band under the fist (662); the pommel, forearm, rolled hem and sleeve go with the sleeve piece.
#   forward: Cuff = last dark row of the wrist band (part 2: 413, part 3: 484), the fist piece starts 2 rows above it; Guard = cup ellipse (flood fit of the cup fill + 10 px outline), Split = (lowest row to look for skin, row where the fist is widest), Blade box / BladeLine.
# Joints: up = centre of the sleeve shaft (x 409..499 -> 454), 932.2 units above the shoulder end (row 978); forward = centre of the sleeve shaft, 23 units under the shoulder end row (224 / 241).
@{
  K = 0.295
  Arms = @(
    @{ Kind = 'up'; Name = 'ArmUp'; File = 'arm_up'; Joint = @(454, 932.2); Grip = 570; Cuff = 662; Sword = @(372, 14, 534); Sleeve = @(395, 515, 982); Fist = @(380, 523); Box = @(372, 14, 534, 982) }
    @{ Kind = 'forward'; Name = 'ArmThrust'; File = 'arm_thrust'; Joint = @(885.5, 302); Cuff = 413; Sleeve = @(810, 220, 960); Guard = @(878.1, 615.1, 125, 125); Split = @(520, 460); Blade = @(996, 580, 1072, 636); Box = @(752, 220, 1072, 742) }
    @{ Kind = 'forward'; Name = 'ArmAim'; File = 'arm_aim'; Joint = @(1245, 319); Cuff = 484; Sleeve = @(1176, 238, 1322); Guard = @(1256, 636.1, 100.1, 74.1, 42.6); Split = @(590, 530); Blade = @(1300, 486, 1404, 604); Cuts = @(0, 0); BladeLine = @(1318, 548, 1312, 570); Box = @(1170, 238, 1404, 720) }
  )
}