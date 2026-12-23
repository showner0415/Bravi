# Plan G06e task 4: redrawn knocked-aside arm for Lorenzo, bent elbow. Sheet = docs/style/basis/lorenzo-arms-knocked.png (copy of generated/G06e-lorenzo-arm4-t3.png).
# The cuff is slanted (~45 deg), so one run cuts the sleeve from a copy of the sheet with MaskSleeve filled (fist side of the cuff erased)
# and the sword + fist from a copy with MaskFist filled (sleeve side erased); cutarms.ps1 does both copies itself (polygons filled with the pixel colour at (5,5)).
# SleeveTop = first row of the sleeve piece (Cuff is the fist piece's lowest row - 2).
# MaskSleeve follows the skin edge of the cuff's upper line (the sleeve keeps the whole line); MaskFist follows its middle.
# FistLine = left edge of the guard (sword above, fist below). K 0.423 = armUp's 0.418 + 1.2% so the blade reaches knockcheck's 1.00x.
@{
  K = 0.423
  Arms = @(
    @{ Kind = 'up'; Name = 'ArmKnocked'; File = 'arm_knocked'; Joint = @(446, 928); Grip = 719; Cuff = 759; SleeveTop = 690; Sword = @(600, 380, 1112); Sleeve = @(395, 551, 978); Fist = @(484, 663); Box = @(395, 380, 1112, 978)
      MaskSleeve = @(480,600, 480,690, 492,699, 506,718, 521,737, 536,752, 541,752, 550,744, 550,1000, 1180,1000, 1180,600)
      MaskFist = @(300,650, 462,690, 482,690, 488,699, 498,714, 510,731, 522,745, 535,757, 550,768, 550,1000, 300,1000)
      FistLine = @(380,618, 600,618, 601,619, 608,620, 615,628, 624,640, 631,651, 639,662, 644,676, 646,682, 651,690, 653,705, 655,714, 658,722, 672,725, 1120,725) }
  )
}
