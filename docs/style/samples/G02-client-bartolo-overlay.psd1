# G02 (7334): hand-finishing data for the Bartolo client picture built by docs/style/tools/partsclient.ps1. ASCII only.
# Face data are pixel coordinates of assets/art/opponents/bartolo/head.png (225x255); paper data are pixel coordinates of hand.png (100x109).
# Everything is scaled with the composition, so nothing here is in canvas pixels. Re-run the tool after editing; zero images are generated.
@{
  Expression = 'excitement'   # row "seolrem" of the style bible: level low round brows with a gap over the eyes, short bold smile under the moustache

  # 1. Erase (inclusive x0,y0,x1,y1). Each hole is filled from the nearest skin pixel above or below in the same column (outside the holes).
  #    Eyes, moustache, nose, hair, ears and chin line stay outside; the eye circles are protected from the rectangles.
  EraseRects = @(
    @{ Name = 'brow_l'; Rect = @(57, 66, 110, 89) },
    @{ Name = 'brow_r'; Rect = @(116, 70, 170, 92) },
    @{ Name = 'mouth';  Rect = @(90, 174, 138, 199) }
  )
  ProtectCircles = @( @(86.0, 100.0, 9.6), @(139.5, 100.3, 9.6) )   # cx, cy, r of the two eyes - never touched

  # 2. Line colour and width are measured on the old left brow (the dark blob that contains the seed pixel).
  LineSeed = @(80, 72)
  LineThreshold = 110      # luma below this counts as line
  # Brows: quadratic curves, outer end -> inner end, control point. The two ends are level (lift = inner end higher by LiftPx).
  LiftPx = 1.5
  Brows = @(
    @{ Name = 'brow_l'; Outer = @(66.0, 76.5);  Inner = @(106.0, 75.0); Ctrl = @(86.0, 66.5) },
    @{ Name = 'brow_r'; Outer = @(159.5, 76.5); Inner = @(119.5, 75.0); Ctrl = @(139.5, 66.5) }
  )
  # Mouth: short bold upward curve just under the moustache, narrower than it, away from the chin line. Width = measured brow width x factor.
  Mouth = @{ Left = @(96.0, 181.0); Right = @(129.0, 181.0); Ctrl = @(112.5, 199.0); WidthFactor = 0.77 }
  # Face box (head px) used only to report the face height Fh; measured by eye on head.png (hair line .. lower edge of the chin line).
  FaceTop = 55
  FaceBottom = 219

  # 3. Folded paper (the challenge letter): a rotated rectangle in hand px with one dog-ear corner and one crease, no text.
  #    It runs through the fist: drawn after the arm and before the hand, so the fingers cover its middle and its two ends show above and below.
  Paper = @{
    Center = @(50.0, 56.0)
    Size = @(72.0, 132.0)    # width, height before rotation: a long folded sheet that runs through the fist along the grip axis
    AngleDeg = -14.0         # slight lean, like the sword that was held
    EarFrac = @(0.34, 0.30)  # dog-ear cut along the top-right corner, as a fraction of width / height
    Fill = 'E9D8B4'
    Shade = 'D2B98C'
  }
  BoxMargin = 4
}
