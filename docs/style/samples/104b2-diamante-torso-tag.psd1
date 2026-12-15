# 104b2 (plan docs/plans/104b2-diamante-tag.md, decisions 8200 + 8202, hand-off 8208 2): Diamante's lead tag under the collar enlarged by redrawing it with Shapes (no scaling, so the outline stays w_t). Run: clientprops.ps1 -Src docs/style/basis/diamante-torso-104b.png -Spec this -Out <dir outside repo> (325x429, output final.png = assets/art/opponents/diamante/torso.png).
# Old tag (piece px, unit = px * 0.57): fill block x150..176 y86..117 (27x32 px), outline box x146..182 y81..122, fill #838485, shadow band #757678 on the RIGHT (median 8 px = 0.30 of the width), outline #3B2A1E w_t = 5 px, square corners, cord ends on row 80 just above the top outline.
# New tag (second try, W1a said the 20x27u one was too big): fill block x147..179 y86..128 (33x43 px = 18.2 x 24.5 u), top edge T' = T0 = 86, centred on x 163, band same colour on the right (10 px, starts 5 rows below the top, left edge ragged 1 px), outline w_t = 5 px centred on the Poly edge (outer box x142..184 y81..134). The old tag lies inside the new box.
# Zone top = 79; Protect = cord rows 60..78 above it.
@{
  Zone = '140,79,186,134'
  Protect = '120,60,205,78'
  Shapes = @(
    @{ Kind = 'Poly'; Pts = '144.5,83.5;181.5,83.5;181.5,131.5;144.5,131.5'; Fill = '#838485' }
    @{ Kind = 'Poly'; Pts = '171,91;182,91;182,131;171,131;170,126;171,120;170,113;171,106;170,98'; Fill = '#757678' }
    @{ Kind = 'Poly'; Pts = '144.5,83.5;181.5,83.5;181.5,131.5;144.5,131.5'; Line = '#3B2A1E'; Width = 5 }
  )
}
