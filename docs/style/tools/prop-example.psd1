# G12 7466: example spec for propcut.ps1 (alley hanging sign). Boxes are x,y,w,h in stage px (1920x1080).
@{
  SwingDeg = 3
  Props = @(
    @{
      Name   = 'boot_sign'
      Box    = 490, 428, 130, 122       # search box, about +-10px loose
      Pivot  = 555, 430                  # where the chain meets the iron hook
      Keep   = @()                       # iron hook box(es) x,y,w,h that stay in the wall picture; W1 measures it
      Bg     = @('#3b2e25')              # wall colour measured near (470,500) = 59,46,37
      Tol    = 14
      Dilate = 2
      Donor  = -200                      # take wall from 200px to the left (then right, then 400px ...)
    }
  )
}
