# 202b S0 스케치 팔(저장소 밖). 시트 = 견본 in-arms-f85(V0 팔 시트의 배치), K 0.42 단위/화소(V0 세라피나와 같음).
@{
  K = 0.42
  Arms = @(
    @{ Kind = 'up'; Name = 'ArmUp'; File = 'arm_up'; Joint = @(448.5, 931); Grip = 572; Cuff = 683; Sword = @(373, 16, 522); Sleeve = @(400, 500, 978); Fist = @(398, 500); Box = @(373, 16, 522, 978) }
    @{ Kind = 'forward'; Name = 'ArmThrust'; File = 'arm_thrust'; Joint = @(889.5, 276); Cuff = 347; Sleeve = @(805, 236, 985); Guard = @(889, 480, 104, 30, -30); Split = @(472, 420); Blade = @(880, 490, 1000, 660); Cuts = @(0, 0); Box = @(774, 236, 1000, 660) }
    @{ Kind = 'forward'; Name = 'ArmAim'; File = 'arm_aim'; Joint = @(1269.5, 299); Cuff = 383; Sleeve = @(1188, 260, 1385); Guard = @(1329, 460, 20, 54, 41); Split = @(505, 420); Blade = @(1318, 420, 1515, 630); BladeLine = @(1383, 428, 1304, 518); FistBottom = 505; Cuts = @(0, 0); Box = @(1188, 260, 1515, 690) }
  )
}
