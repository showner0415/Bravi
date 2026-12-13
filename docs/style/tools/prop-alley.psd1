# G12 W1: alley boot shop sign. Rod at y415..427 stays in wall (outside Box).
@{
  SwingDeg = 1.5
  Props = @(
    @{
      Name   = 'boot_sign'
      Box    = 488, 428, 134, 124
      Pivot  = 555, 427
      Keep   = @()
      Bg     = @('#3b2e25', '#3c3027', '#3d3028')
      Tol    = 7
      Dilate = 2
      Donor  = 215
    }
  )
}
