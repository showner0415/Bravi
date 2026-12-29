$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Drawing
$s0 = "$env:TEMP\bravi-style\202b\s0"; $b = "$s0\boards2"; $e = "$env:TEMP\eye2"; $ev = "$env:TEMP\eye2v"
New-Item -ItemType Directory -Force $e, $ev | Out-Null
$crop = New-Object Drawing.Rectangle(300, 0, 560, 660)
function Grid($files, $cols, $out, [switch]$numbers) {
  $rows = [int][math]::Ceiling($files.Count / $cols); $w = $crop.Width; $h = $crop.Height; $gap = 8
  $bm = New-Object Drawing.Bitmap(($cols * $w + ($cols - 1) * $gap), ($rows * $h + ($rows - 1) * $gap))
  $g = [Drawing.Graphics]::FromImage($bm); $g.Clear([Drawing.Color]::White)
  $font = New-Object Drawing.Font('Arial', 30, [Drawing.FontStyle]::Bold)
  for ($i = 0; $i -lt $files.Count; $i++) {
    $x = ($i % $cols) * ($w + $gap); $y = [math]::Floor($i / $cols) * ($h + $gap)
    $im = [Drawing.Image]::FromFile($files[$i])
    $g.DrawImage($im, (New-Object Drawing.Rectangle($x, $y, $w, $h)), $crop, [Drawing.GraphicsUnit]::Pixel); $im.Dispose()
    if ($numbers) { $g.FillRectangle([Drawing.Brushes]::White, ($x + 6), ($y + $h - 56), 46, 50); $g.DrawString("$($i + 1)", $font, [Drawing.Brushes]::Black, ($x + 12), ($y + $h - 54)) }
  }
  $g.Dispose(); $bm.Save($out, [Drawing.Imaging.ImageFormat]::Png); $bm.Dispose()
}
$keys = 'thrust','cutl','cutr','big','double','p','q','bow'
$rnd = New-Object Random 20261229
$order = @($keys | Sort-Object { $rnd.Next() })
Grid @($order | ForEach-Object { "$b\sk-$_-plain.png" }) 4 "$e\t1.png" -numbers
Grid @($order | ForEach-Object { "$b\sk-$_-tint.png" }) 4 "$e\t2.png" -numbers
Copy-Item "$b\sk-p-tint.png" "$e\p1.png" -Force
Copy-Item "$b\sk-idle-tint.png" "$e\p2.png" -Force
$i = 0; ($order | ForEach-Object { $i++; "$i=$_" }) | Set-Content "$s0\eye2-key.txt" -Encoding ascii
$five = 'p','idle','thrust','q','bow'
Grid @(@($five | ForEach-Object { "$b\v0-$_-tint.png" }) + @($five | ForEach-Object { "$b\sk-$_-tint.png" })) 5 "$ev\v1.png"
Grid @("$b\sk-q-tint.png", "$b\sk-bow-tint.png", "$b\zan-tint.png") 3 "$ev\v2.png"
Get-Content "$s0\eye2-key.txt"
