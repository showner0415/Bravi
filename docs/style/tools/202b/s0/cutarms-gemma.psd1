# 202b S0 스케치 팔(저장소 밖). 시트 = 견본 in-arms-f85(V0 팔 시트의 배치), K 0.42 단위/화소(V0 세라피나와 같음).
@{
  K = 0.42
  Arms = @(
    @{ Kind = 'up'; Name = 'ArmUp'; File = 'arm_up'; Joint = @(448.5, 931); Grip = 572; Cuff = 683; Sword = @(373, 16, 522); Sleeve = @(400, 500, 978); Fist = @(398, 500); Box = @(373, 16, 522, 978) }
    @{ Kind = 'forward'; Name = 'ArmThrust'; File = 'arm_thrust'; Joint = @(889.5, 276); Cuff = 347; Sleeve = @(840, 220, 940); Guard = @(888, 478, 112, 40); Split = @(456, 420); Blade = @(940, 460, 1076, 562); Box = @(774, 220, 1076, 562) }
    @{ Kind = 'forward'; Name = 'ArmAim'; File = 'arm_aim'; Joint = @(1269.5, 299); Cuff = 416; Sleeve = @(1218, 244, 1322); Guard = @(1266, 556, 80, 40); Split = @(534, 480); Blade = @(1312, 420, 1516, 572); Cuts = @(0, 0); BladeLine = @(1326, 400, 1326, 580); Box = @(1200, 244, 1516, 580) }
  )
}
