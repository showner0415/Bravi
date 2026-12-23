# Plan G06d: knocked-aside arm for Vincenza, 'up' rule + FistLine (blade lies ~48 deg, so the guard is a slanted bar). Sheet = docs/style/generated/G06d-vincenza-arm1-t2.png, used as generated.
# Values were read from the sheet with the background removed (measure.ps1, same as cutarms.ps1). Run: cutarms.ps1 -Sheet <colour-shifted copy, see below> -Layout <this> -Out <dir>.
# Bare fist: no Glove box (cutarms-vincenza.psd1 has none either), cutarms uses its skin test.
# FistLine (x, y pairs; Sword = above, Fist = below): left of x 458 the guard does not touch the fist, so the line is y 445 = the top edge of the fist's own outline.
# From x 464 the guard lies over the back of the fist: the line follows the lower edge of the guard outline (last guard fill row + 12), read per column. Past x 516 everything belongs to the sword.
# Cuff = first full dark row under the fist (585, top outline of the rope band), same form as armUp. The short bare wrist (about 20 rows) therefore stays in the fist piece.
# Joint x = centre of the sleeve shaft (387..515 lower sleeve), y = 47.8 rows above the last shoulder-end row (976), same depth as armUp.
# K 0.295 = armUp (cutarms-vincenza.psd1); the band check against arm_up*.png passed with it.
# Studded band: the sheet draws none (the prompt forbids strap, studs, rivets), so recolor-vincenza.ps1 -Mode Finish (drop rows) is not run on this sleeve. Rope band: one band (two coils), kept whole.
# Colour shift: Finish does not recolour the arm and armUp was used as generated, but this sheet drew the skin shadow lighter than the armUp pieces (channel diff up to 23). So the cut is made from a copy outside the repo
# where DCAB84 is moved to DB9F71 with the weighting of recolor-vincenza.ps1 ([Recol]::Run, src DCAB84, dst DB9F71, thr 0.05, thr2 0.08, whole image; 3806 px). No other colour is touched. Cut that copy, not the sheet as generated.
# SleeveCut removes 50 rows (867..916) of the straight cloth sleeve: fist_d was 21.64 (limit 0.3 x fist width), now about 9.1, arm as long as armUp; seam channel diff max 15/255.
@{
  K = 0.295
  Arms = @(
    @{ Kind = 'up'; Name = 'ArmKnocked'; File = 'arm_knocked'; Joint = @(451, 928.2); Grip = 510; Cuff = 585; Sword = @(380, 37, 954); Sleeve = @(382, 520, 976); Fist = @(380, 516); Box = @(380, 37, 954, 976)
      FistLine = @(380, 445, 458, 445, 464, 448, 468, 451, 472, 454, 476, 458, 480, 462, 484, 466, 488, 469, 492, 473, 496, 477, 500, 480, 504, 484, 508, 488, 512, 492, 516, 496, 520, 510, 560, 510)
      SleeveCut = @(867, 916) }
  )
}
