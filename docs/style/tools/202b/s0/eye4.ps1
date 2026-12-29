# boards for eye4 (no labels) and crops for the user html
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Drawing
$s0 = "$env:TEMP\bravi-style\202b\s0"; $b = "$s0\boards3"; $e = "$env:TEMP\eye4"; $u = "$env:TEMP\bravi-202b\s0-show"
New-Item -ItemType Directory -Force $e, $u | Out-Null
function Cut($src, $x, $y, $w, $h, $scale, $out) {
  $im = [Drawing.Image]::FromFile($src); $bm = New-Object Drawing.Bitmap([int]($w * $scale), [int]($h * $scale)); $g = [Drawing.Graphics]::FromImage($bm)
  $g.InterpolationMode = 'HighQualityBicubic'; $g.PixelOffsetMode = 'HighQuality'
  $g.DrawImage($im, (New-Object Drawing.Rectangle(0, 0, $bm.Width, $bm.Height)), (New-Object Drawing.Rectangle($x, $y, $w, $h)), [Drawing.GraphicsUnit]::Pixel)
  $g.Dispose(); $im.Dispose(); $bm.Save($out, [Drawing.Imaging.ImageFormat]::Png); $bm.Dispose()
}
Copy-Item 'C:\godot\bravi-arttools\docs\style\generated\in\202b-in-front.png' "$e\a.png" -Force
Copy-Item "$b\sk-idle-tint.png" "$e\b.png" -Force
$keys = 'thrust','cutl','cutr','big','double','p','q','bow'
$rnd = New-Object Random 40404
$order = @($keys | Sort-Object { $rnd.Next() })
$w = 560; $h = 660; $gap = 8
$bm = New-Object Drawing.Bitmap((4 * $w + 3 * $gap), (2 * $h + $gap)); $g = [Drawing.Graphics]::FromImage($bm); $g.Clear([Drawing.Color]::White)
$font = New-Object Drawing.Font('Arial', 30, [Drawing.FontStyle]::Bold)
for ($i = 0; $i -lt 8; $i++) {
  $x = ($i % 4) * ($w + $gap); $y = [math]::Floor($i / 4) * ($h + $gap)
  $im = [Drawing.Image]::FromFile("$b\sk-$($order[$i])-plain.png")
  $g.DrawImage($im, (New-Object Drawing.Rectangle($x, $y, $w, $h)), (New-Object Drawing.Rectangle(300, 0, $w, $h)), [Drawing.GraphicsUnit]::Pixel); $im.Dispose()
  $g.FillRectangle([Drawing.Brushes]::White, ($x + 6), ($y + $h - 56), 46, 50); $g.DrawString("$($i + 1)", $font, [Drawing.Brushes]::Black, ($x + 12), ($y + $h - 54))
}
$g.Dispose(); $bm.Save("$e\c.png", [Drawing.Imaging.ImageFormat]::Png); $bm.Dispose()
$i = 0; ($order | ForEach-Object { $i++; "$i=$_" }) | Set-Content "$s0\eye4-key.txt" -Encoding ascii
# html crops
foreach ($k in $keys) { Cut "$b\sk-$k-plain.png" 320 0 540 660 1 "$u\t-$k.png" }
Cut "$b\v0-idle-plain.png" 440 0 420 660 1 "$u\idle-v0.png"
Cut "$b\sk-idle-plain.png" 440 0 420 660 1 "$u\idle-sk.png"
Cut "$b\v0-p-plain.png" 380 140 360 320 2 "$u\p-v0.png"
Cut "$b\sk-p-plain.png" 380 140 360 320 2 "$u\p-sk.png"
Cut "$b\sk-idle-plain.png" 590 300 100 110 5 "$u\paper-big.png"
Cut "$b\sk-idle-plain.png" 540 270 200 180 1 "$u\paper-1x.png"
Copy-Item "$s0\board-S0-sil.png" "$u\sil.png" -Force
Get-Content "$s0\eye4-key.txt"
