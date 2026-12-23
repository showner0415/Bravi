# Plan G06d: knocked-aside arm for Serafina, 'up' rule + FistLine. Sheet = docs/style/generated/G06d-serafina-arm2.png (blade almost level, 79.6 deg from sheet vertical).
# arm1 (-arm1-t2.png, blade 36.7 deg) was dropped: eye check (1) "the knock-aside reads weak".
# Bare fist: no Glove box (cutarms-serafina.psd1 has none either), cutarms uses its skin test.
# Values are read from the row/column colour runs of the background-removed sheet (measure.ps1), as in cutarms-G06c-ferruccio.psd1.
# FistLine (x, y pairs; Sword = above, Fist = below): left of x 483 the line is y 511, just above the fist's own outline.
# From there the guard stands beside the thumb, so the line follows the left edge of the guard's outline (first guard fill column - 9, read per row) down to y 624.
# Cuff = first dark row of the cuff's top line (615). Joint x = centre of the sleeve shaft (396..477), y = 42 rows above the last shoulder-end row (973), same depth as armUp.
# K 0.37 (armUp uses 0.42). Against armUp at 0.37: sleeve width 1.01x, fist width 1.04x, line 0.89x, shoulder -> fist 0.95x.
# This sheet's sleeve is longer than arm1's, so SleeveCut removes 35 rows (800..834) of the straight shaft: the fist box centre is then 122.66 units from the shoulder joint, as on arm1 (without the cut 135).
@{
  K = 0.37
  Arms = @(
    @{ Kind = 'up'; Name = 'ArmKnocked'; File = 'arm_knocked'; Joint = @(437, 931); Grip = 624; Cuff = 615; Sword = @(364, 403, 1180); Sleeve = @(372, 486, 973); Fist = @(364, 506); Box = @(364, 403, 1180, 973); SleeveCut = @(800, 834)
      FistLine = @(364, 511, 483, 511, 486, 516, 488, 518, 491, 530, 494, 550, 498, 573, 501, 592, 504, 603, 506, 624, 560, 624) }
  )
}
