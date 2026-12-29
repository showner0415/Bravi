param([string]$Only = 'in')
$env:BRAVI_STYLE_WORK = "$env:TEMP\bravi-style\202b\s0"
$t = 'C:\godot\bravi-arttools\docs\style\tools\bake026.ps1'
$p = '202b-nineteenth-opponent.html'
if ($Only -eq 'in') {
  & $t -Page $p -OutDir in -Size '1024,1536' -Budget 3000 -Shots 'in-front'
  & $t -Page $p -OutDir in -Size '1536,1024' -Budget 3000 -Shots 'in-parts','in-arms-f85'
  $g = 'C:\godot\bravi-arttools\docs\style\generated\in'
  foreach ($n in 'in-front','in-parts','in-arms-f85') { Copy-Item "$env:BRAVI_STYLE_WORK\in\$n.png" "$g\202b-$n.png" -Force }
} else {
  $sizes = @{ 's0-body'='2400,760'; 's0-heads'='2400,700'; 's0-arms'='2400,700'; 's0-tells'='1600,920'; 's0-tints-piazza'='1600,920'; 's0-tints-alley'='1600,920'; 's0-states-piazza'='1600,920'; 's0-states-alley'='1600,920'; 's0-colors'='1920,700'; 's0-paper'='1600,800'; 's0-rings'='1280,720'; 's0-compare'='1920,700'; 's0-legs'='960,700'; 's0-seam'='1600,500' }
  foreach ($k in $sizes.Keys) { & $t -Page $p -OutDir boards -Size $sizes[$k] -Budget 3000 -Shots $k; if (Test-Path "$env:BRAVI_STYLE_WORK\boards\$k.png") { Move-Item "$env:BRAVI_STYLE_WORK\boards\$k.png" "$env:BRAVI_STYLE_WORK\board-$($k -replace '^s0','S0').png" -Force } }
}
