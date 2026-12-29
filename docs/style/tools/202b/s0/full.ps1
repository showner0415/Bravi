# 후보 하나를 모든 포즈로 합성하고 measure-v0.ps1로 잰다. powershell -File full.ps1 -Cand now|a|b|c
param([string]$Cand)
$s0 = "$env:TEMP\bravi-style\202b\s0"; $t = 'C:\godot\bravi-arttools\docs\style\tools\202b'
$th = @{ now = 85; a = 60; b = 50; c = 60 }[$Cand]
$art = if ($Cand -in 'b', 'c') { "$s0\gemma_art_$Cand.json" } else { "$s0\gemma_art_sketch.json" }
$out = "$s0\cand-$Cand"
& "$t\compose.ps1" -BowHead 22 -PArm $th -Art $art -Out $out -Color
& "$t\measure-v0.ps1" -ProbeDir $out > "$s0\measure-cand-$Cand.txt"
"measured $Cand"
