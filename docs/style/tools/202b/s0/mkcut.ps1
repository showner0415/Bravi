$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Drawing
$s0 = "$env:TEMP\bravi-style\202b\s0"; $sheet = "$s0\in\in-parts.png"; $cut = "$s0\in-parts-cut.png"
$env:BRAVI_STYLE_WORK = $s0
if (Test-Path $cut) { Remove-Item $cut }
& 'C:\godot\bravi-arttools\docs\style\tools\measure.ps1' -Src $sheet -Cut $cut | Out-Null
$b = [Drawing.Bitmap]::new($cut)
# name, file, window x0 y0 x1 y1, joint sheet x y
$cells = @(@('Head','head',60,30,245,300,150,240), @('HeadOops','head_oops',260,30,445,300,350,240), @('HeadDizzy','head_dizzy',460,30,645,300,550,240),
  @('Hat','hat',690,100,870,240,780,200), @('Feather','feather',920,100,1100,240,960,220), @('Torso','torso',40,430,285,830,150,760),
  @('Legs','legs',290,460,520,870,400,520), @('Arm','arm',560,440,660,660,600,480), @('Hand','hand',710,540,810,630,760,560), @('Sword','sword',850,440,950,820,900,760))
$lines = @()
foreach ($c in $cells) {
  $x0=99999;$y0=99999;$x1=-1;$y1=-1
  for ($y=$c[3]; $y -le $c[5]; $y++) { for ($x=$c[2]; $x -le $c[4]; $x++) { if ($b.GetPixel($x,$y).A -ge 128) { if($x -lt $x0){$x0=$x}; if($x -gt $x1){$x1=$x}; if($y -lt $y0){$y0=$y}; if($y -gt $y1){$y1=$y} } } }
  if ($x0 -le $c[2] -or $x1 -ge $c[4] -or $y0 -le $c[3] -or $y1 -ge $c[5]) { "WARN window edge $($c[1]) $x0 $y0 $x1 $y1" }
  $u = '0.666667'
  $lines += "    @('$($c[0])', '$($c[1])', $($x0-3), $($y0-3), $($x1+3), $($y1+3), $($c[6]), $($c[7]), $u, $u)"
}
$b.Dispose()
$psd = "# 202b S0 스케치 조각(저장소 밖 임시 값 파일). 시트 = in-parts 굽은 장, 단위/화소 1/1.5, 관절 = 견본 SHEET의 자리.`r`n@{`r`n  Sheet = 'x'`r`n  Out = 'x'`r`n  K = 1.0`r`n  Parts = @(`r`n" + ($lines -join ",`r`n") + "`r`n  )`r`n}`r`n"
[IO.File]::WriteAllText("$s0\cutparts-sketch.psd1", $psd, (New-Object Text.UTF8Encoding($true)))
& 'C:\godot\bravi-arttools\docs\style\tools\cutparts.ps1' -Layout "$s0\cutparts-sketch.psd1" -Sheet $sheet -Out "$s0\pieces"
