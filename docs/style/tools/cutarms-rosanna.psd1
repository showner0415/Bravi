# Plan 078b task 5 (G01: merged into cutarms.ps1 via the Glove key below, decision 7302): cutarms.ps1 (glove test r>=222 g>=215 b>=198 instead of the skin test) -Sheet docs/style/generated/078b-A1a-rosanna-arms.png -Layout cutarms-rosanna.psd1 -Out (outside the repo first: work folder cut-A1a).
# Rows read with mA2r.ps1 (skin test -> glove test; part 1 fist rows limited to 545..690), the raised arm's rows by hand (col.ps1: fist glove 577-668, line 669-679, forearm glove 680-775, line 776-784, sleeve 785-958).
# up:      Grip = middle of the dark band over the fist glove (566-576), Cuff = first dark row under the fist (669); the pommel ring (y ~683-717) and the forearm glove go with the sleeve piece.
# forward: Cuff = last dark row above the glove, Guard = cup ellipse, Split = (lowest row to look for glove, row where the fist is widest), Blade box.
# Her sleeve is the wine D (#9A6B71) at the shoulder end, the glove (cream) from the fist to the elbow-ish boundary: raised arm boundary at row 780 = 57 units from the shoulder end (parts sheet 48.7).
# K 0.30 (board S3): sleeve shaft 100 px x 0.30 = 30.0 units vs parts-sheet arm width 29.0 (1.03), fist 124 px x 0.30 = 37.2 units vs bartolo 42.4 (0.88) and her parts fist 41.7 (0.89), line 10 px (K2 median) x 0.30 = 3.0 units (3.6-7.8 fails).
#   No K passes all three (line >= 0.36 vs sleeve <= 0.333) - as 053b 848a, 069b 1801, the line is written and taken. Forward sleeves 1.43 (thrust) / 1.15 (aim): written only.
# Joints: up = centre of the sleeve shaft, 13.5 units above the shoulder end (the parts arm's own joint depth); forward = centre of the sleeve, 23 units under the shoulder end (069b's foreshortening).
@{
  K = 0.30
  Glove = @(222, 255, 215, 255, 198, 255)
  Arms = @(
    @{ Kind = 'up'; Name = 'ArmUp'; File = 'arm_up'; Joint = @(449.5, 931); Grip = 571; Cuff = 669; Sword = @(371, 16, 531); Sleeve = @(397, 502, 979); Fist = @(379, 523); Box = @(371, 16, 531, 979) }
    @{ Kind = 'forward'; Name = 'ArmThrust'; File = 'arm_thrust'; Joint = @(898.5, 300); Cuff = 339; Sleeve = @(815, 220, 982); Guard = @(893.3, 575.3, 143, 150); Split = @(448, 390); Blade = @(1032, 547, 1092, 596); Box = @(750, 220, 1092, 725) }
    @{ Kind = 'forward'; Name = 'ArmAim'; File = 'arm_aim'; Joint = @(1275, 338); Cuff = 385; Sleeve = @(1208, 258, 1342); Guard = @(1268.7, 573.1, 117, 73, 49.1); Split = @(517, 426); Blade = @(1312, 445, 1416, 548); Cuts = @(0, 0); BladeLine = @(1341, 462, 1319, 507); Box = @(1175, 258, 1416, 673) }
  )
}
