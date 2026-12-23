# Plan G06e task 4: redrawn knocked-aside arm for Lorenzo, Z pose (8430). Sheet = docs/style/basis/lorenzo-arms-knocked.png (copy of generated/G06e-lorenzo-arm5.png).
# The cuff is curved and slanted, so one run cuts the sleeve from a copy of the sheet with MaskSleeve filled (fist side of the cuff erased)
# and the sword + fist from a copy with MaskFist filled (sleeve side erased); cutarms.ps1 does both copies itself (polygons filled with the pixel colour at (5,5)).
# SleeveTop = first row of the sleeve piece (Cuff is the fist piece's lowest row - 2).
# MaskSleeve follows the skin edge of the cuff's upper line (the sleeve keeps the whole line); MaskFist follows its middle.
# FistLine = lower-left edge of the guard (sword above, fist below). SleeveCut takes rows of the straight upper arm so that shoulder -> fist = hand_at.
# K 0.432 = armUp's 0.418 + 3.3% so the blade reaches knockcheck's 1.00x (0.429 still fell short).
@{
  K = 0.432
  Arms = @(
    @{ Kind = 'up'; Name = 'ArmKnocked'; File = 'arm_knocked'; Joint = @(448, 931); Grip = 660; Cuff = 725; SleeveTop = 688; SleeveCut = @(875, 903); Sword = @(422, 190, 844); Sleeve = @(344, 495, 980); Fist = @(359, 516); Box = @(344, 190, 844, 980)
      MaskSleeve = @(300,600, 300,688, 362,689, 373,696, 385,709, 400,716, 415,721, 430,722, 441,719, 449,713, 453,716, 600,720, 600,600)
      MaskFist = @(300,689, 362,692, 367,700, 380,715, 398,723, 415,727, 430,727, 442,725, 449,718, 453,730, 600,730, 600,1000, 300,1000)
      FistLine = @(340,584, 428,584, 437,587, 450,595, 465,606, 480,618, 492,628, 500,638, 506,648, 512,653, 522,660, 1120,660) }
  )
}
