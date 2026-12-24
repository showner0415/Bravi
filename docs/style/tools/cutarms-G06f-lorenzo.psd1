# Plan G06f S5 - arm4 sheet (bent elbow), fist centre on rest_fist (8433), sheet = basis/lorenzo-arms-knocked-s5.png (from commit 69093cb4).
# Differs from 69093cb4's cutarms-G06e-lorenzo.psd1 in K 0.423 -> 0.436 and Joint y 928 -> 934, so that shoulder joint -> fist centre = |rest_fist| 120.02 units
# (no SleeveCut - it can only shorten; K alone at 0.444 put sleeve_w at 1.11). shouldergraft.ps1 then replaces the sleeve's rounded end.
# The cuff is slanted (~45 deg): MaskSleeve erases the fist side of the cuff for the sleeve piece, MaskFist the sleeve side for sword + fist.
# SleeveTop = first row of the sleeve piece (Cuff is the fist piece's lowest row - 2). FistLine = left edge of the guard (sword above, fist below).
@{
  K = 0.436
  Arms = @(
    @{ Kind = 'up'; Name = 'ArmKnocked'; File = 'arm_knocked'; Joint = @(446, 934); Grip = 719; Cuff = 759; SleeveTop = 690; Sword = @(600, 380, 1112); Sleeve = @(395, 551, 978); Fist = @(484, 663); Box = @(395, 380, 1112, 978)
      MaskSleeve = @(480,600, 480,690, 492,699, 506,718, 521,737, 536,752, 541,752, 550,744, 550,1000, 1180,1000, 1180,600)
      MaskFist = @(300,650, 462,690, 482,690, 488,699, 498,714, 510,731, 522,745, 535,757, 550,768, 550,1000, 300,1000)
      FistLine = @(380,618, 600,618, 601,619, 608,620, 615,628, 624,640, 631,651, 639,662, 644,676, 646,682, 651,690, 653,705, 655,714, 658,722, 672,725, 1120,725) }
  )
}
