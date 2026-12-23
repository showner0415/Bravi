# Plan G06d: knocked-aside arm for Diamante, 'up' rule + FistLine (blade lies ~42 deg, so the guard is a slanted bar). Sheet = docs/style/generated/G06d-diamante-arm1.png (1536x1024).
# Bare fist: no Glove box, cutarms uses its skin test (same as cutarms-diamante.psd1). No coloured cuff: the wrist skin goes with the fist, the dark sleeve-top line with the sleeve (as armUp).
# Values were read from row/column colour runs of the background-erased sheet (measure.ps1).
# FistLine (x, y pairs; Sword = above, Fist = below): left of x 467 the guard does not touch the fist, so the line is y 535.5 = the top edge of the fist's own outline.
# From x 472 the guard lies over the back of the fist, so the line follows the lower edge of the guard's outline (last guard fill row + 13, this sheet's line width), read per column.
# Past x 548 the line stays at 603 (rounded end of the guard); everything above belongs to the sword.
# Cuff = first full dark row under the wrist (668). Joint x = centre of the sleeve shaft (395..492), y = 929.2: the last opaque row is 974 as on the armUp sheet, so the same
# end row 975 and the same depth (45.8 px) as armUp. K 0.295 = armUp (see the band ratios in the G06d data.txt). No SleeveCut.
@{
  K = 0.295
  Arms = @(
    @{ Kind = 'up'; Name = 'ArmKnocked'; File = 'arm_knocked'; Joint = @(443.5, 929.2); Grip = 603; Cuff = 668; Sword = @(383, 34, 976); Sleeve = @(395, 492, 975); Fist = @(383, 532); Box = @(383, 34, 976, 975)
      FistLine = @(383, 535.5, 467, 535.5, 472, 540, 482, 549, 492, 557, 502, 565, 512, 574, 522, 582, 532, 590, 542, 599, 548, 603, 590, 603) }
  )
}
