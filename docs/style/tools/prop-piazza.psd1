# G12b W1: piazza wall lantern. Arm bar (y250..256) stays in wall (outside Box). Clone fill from plain blue wall to the left.
@{
  SwingDeg = 2.3
  Props = @(
    @{
      Name   = 'wall_lamp'
      Box    = 1503, 257, 50, 86
      Pivot  = 1527, 256
      Keep   = @()
      Bg     = @('#404a54', '#3f4953', '#3e4954', '#3f4a53')
      Tol    = 6
      Dilate = 2
      Clone  = -50, 0
      HzA    = 0.62
      HzB    = 0.85
      Mix    = 0.4
    }
  )
}
