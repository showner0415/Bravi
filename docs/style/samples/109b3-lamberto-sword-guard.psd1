# 109b3 (plan docs/plans/109b3-lamberto-back-fist.md, decision 8214, path D): Lamberto's sword.png (131x510) with the guard band moved 23 rows toward the grip so the fist touches the guard. Run: clientprops.ps1 -Src docs/style/basis/lamberto-sword-109b.png -Spec this -Out <dir outside repo> (output final.png = assets/art/opponents/lamberto/sword.png).
# Rule: new rows 385..439 = old rows 362..416 (whole rows copied as RGBA bytes, no interpolation, alpha 0 included); every other row is byte-identical to the old picture. D = 23: the grip loses 23 rows, the blade gains 23 rows; tip, pommel, canvas and joint (65,482) do not change.
# Zone starts at row 385 (not 387 as in the plan text): old rows 385 and 386 are the guard's top outline (widths 32 / 35, blade is 30) and have to travel with the band, else a bump is left in the blade.
@{
  Zone = '0,385,130,439'
  Move = @{ Poly = '0,385;131,385;131,440;0,440'; Dx = 0; Dy = 23 }
}
