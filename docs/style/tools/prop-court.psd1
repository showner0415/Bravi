# G12b W1: court well bucket + rope. Pulley block and crossbar stay in the picture (above Box top y520).
@{
  SwingDeg = 1.2
  Props = @(
    @{
      Name   = 'well_bucket'
      Box    = 206, 520, 92, 164
      Pivot  = 250, 520
      Keep   = @(,@(190, 470, 130, 49))
      Bg     = @('#e3c79c', '#e2c8a2', '#e4c9a0', '#e2c7a0', '#e3c8a0')
      Tol    = 10
      Dilate = 4
      Donor  = 30
    }
  )
}




