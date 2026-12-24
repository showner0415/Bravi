# Plan G06g 8463: values for fistjudge.ps1 (ASCII only).
# M numbers are copied from feel_shots.gd (thrust parry M4..M62 in the opponent loops, slash parry M63..M79). Serafina's thrust parry also exists as M41; M8 is used here.
@{
  # 1x shot: the gauge title line (opponent name + posture) is covered with flat grey so the judge does not see who it is. Inclusive pixel box x0,y0,x1,y1 on a 1280x720 shot.
  # Measured on r2\M1 (G06f): the panel title spans x 348..892, y 6..30.
  NameBand = @(350, 6, 890, 30)
  BandGrey = @(128, 128, 128)
  Zoom = 3        # fist_box crop scale (nearest neighbour)
  Pad = 4         # pixels added around the fist_box union before cropping
  Opponents = @(
    @{ Name = 'bartolo';  Thrust = 4;  Slash = 63 },
    @{ Name = 'bruno';    Thrust = 9;  Slash = 64 },
    @{ Name = 'lorenzo';  Thrust = 12; Slash = 65 },
    @{ Name = 'agostino'; Thrust = 15; Slash = 66 },
    @{ Name = 'beatrice'; Thrust = 18; Slash = 67 },
    @{ Name = 'guglielmo'; Thrust = 21; Slash = 68 },
    @{ Name = 'cornelia'; Thrust = 24; Slash = 69 },
    @{ Name = 'bastiano'; Thrust = 27; Slash = 70 },
    @{ Name = 'rosanna';  Thrust = 30; Slash = 71 },
    @{ Name = 'ferruccio'; Thrust = 33; Slash = 72 },
    @{ Name = 'marzia';   Thrust = 36; Slash = 73 },
    @{ Name = 'serafina'; Thrust = 8;  Slash = 74 },
    @{ Name = 'ugo';      Thrust = 44; Slash = 75 },
    @{ Name = 'zanobi';   Thrust = 47; Slash = 76 },
    @{ Name = 'diamante'; Thrust = 50; Slash = 77 },
    @{ Name = 'lamberto'; Thrust = 53; Slash = 78 },
    @{ Name = 'vincenza'; Thrust = 56; Slash = 79 }
  )
}
