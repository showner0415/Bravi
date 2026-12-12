@{
  K = 0.30
  # G06 task 5 candidate K1: knocked-aside arm, 'up' rule. Sheet = G06-bartolo-arm1.png. K = 0.30 (override: fist width band, see K-result.md).
  Arms = @(
    @{ Kind = 'up'; Name = 'ArmKnocked'; File = 'arm_knocked'; Joint = @(421, 927); Grip = 555; Cuff = 662; Sword = @(372, 22, 745); Sleeve = @(368, 478, 976); Fist = @(360, 515); Box = @(360, 22, 745, 976) }
  )
}
