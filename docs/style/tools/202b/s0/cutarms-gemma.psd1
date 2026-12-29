# 202b S0 스케치 팔(저장소 밖). 시트 = 견본 in-arms-f85(V0 팔 시트의 배치), K 0.42 단위/화소(V0 세라피나와 같음).
@{
  K = 0.42
  Arms = @(
    @{ Kind = 'up'; Name = 'ArmUp'; File = 'arm_up'; Joint = @(448.5, 931); Grip = 572; Cuff = 683; Sword = @(373, 16, 522); Sleeve = @(400, 500, 978); Fist = @(398, 500); Box = @(373, 16, 522, 978) }
    @{ Kind = 'forward'; Name = 'ArmThrust'; File = 'arm_thrust'; Joint = @(889.5, 276); Cuff = 347; Sleeve = @(805, 236, 985); Guard = @(889, 480, 104, 30, -30); Split = @(472, 420); Blade = @(880, 490, 1000, 660); Cuts = @(0, 0); Box = @(774, 236, 1000, 660) }
    @{ Kind = 'forward'; Name = 'ArmAim'; File = 'arm_aim'; Joint = @(1269.5, 299); Cuff = 525; Sleeve = @(1110, 250, 1310); Guard = @(1189, 680, 80, 20, -3); Split = @(668, 640); Blade = @(1140, 682, 1260, 940); FistBottom = 694; Cuts = @(0, 0); Box = @(1110, 250, 1310, 940) }
  )
}
