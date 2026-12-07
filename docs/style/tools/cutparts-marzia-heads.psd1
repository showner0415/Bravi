# Plan 084b task 7: P1b's three heads only (the redraw that fixed the forehead; the other parts come from cutparts-marzia.psd1). Boxes = blob + 3, shared 156 x 257; joint = chin middle x, row 362.2 (5.2 units below the chin bottom at scale 0.8133 / u 0.4619).
# Scale 0.8133 = 0.8623 x (P1a head paint h 239.3 / P1b 253.7) so the head paint height matches P1a. Not recoloured.
@{
  Sheet = 'docs\style\basis\marzia-parts-heads.png'
  Out = 'assets\art\opponents\marzia'
  K = 0.5679
  Parts = @(
    @('Head', 'head', 81, 95, 236, 351, 159.5, 362.2, 0.8133, 0.8133), @('HeadOops', 'head_oops', 323, 95, 478, 351, 401.0, 362.2, 0.8133, 0.8133),
    @('HeadDizzy', 'head_dizzy', 563, 95, 718, 351, 641.5, 362.2, 0.8133, 0.8133)
  )
}
