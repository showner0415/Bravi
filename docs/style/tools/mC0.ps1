# plan 058c board C0 (task 13, 0 pictures; 057 mC0.ps1's form): matteo's baked sketch (bakeC\in-client.png, 1024x1536) measured with the repository tool clientmeasure.ps1
# (cut four borders, fitclient 450x675) against the sixteen client assets (measured again here with the same tool -> c0\cm-<name>.csv, rep-16.csv).
# Firm checks: face height, frame, holes, ribbon px in the face box, d2 blobs of 20 px or more 0, the brows are not a V (inner ends higher - emilio's angry brows are the
# other way), the head-top rise against leandro's wig, the ribbon's colour (cream, not red), the guild badge is there, the representative face against the sixteen
# (034 decision 348), and the class check against the key bake (053b T2, lib056 KeyCheck). Written only: shoulder / Fw and its droop, the mouth, the prop's place.
# Output -> measure-C0.txt, c0-checks.csv, rep-16.csv. Nothing is written to the repository. ASCII only.
param([switch]$SkipAssets)
$WD = "$env:TEMP\bravi-style\058c"; $T = $PSScriptRoot; $C = [IO.Path]::GetFullPath("$PSScriptRoot\..\..\..\assets\art\clients"); $CM = "$T\clientmeasure.ps1"
. "$WD\clib.ps1"
$o = @(); $chk = @()
function Add-Chk($id, $what, $val, $ok) { $script:chk += [pscustomobject]@{ id = $id; what = $what; value = $val; result = $(if ($ok -eq $null) { 'INFO' } elseif ($ok) { 'PASS' } else { 'FAIL' }) } }
Copy-Item "$WD\bakeC\in-client.png" "$WD\c0\client-matteo-sketch.png" -Force
# (1) the sixteen assets and his sketch, all with the repository tool
if (-not $SkipAssets) { foreach ($n in $Sixteen) { $null = & $CM -Img "$C\$n.png" -Out "$WD\c0\cm-$n.csv" -Quiet } }
$ref = @{}; foreach ($n in $Sixteen) { $ref[$n] = Get-H "$WD\c0\cm-$n.csv" }
$Sixteen | % { [pscustomobject]@{ name = $_; rep = $ref[$_].rep; rep_H = $ref[$_].rep_H; rep_S = $ref[$_].rep_S; rep_Y = $ref[$_].rep_Y } } | Export-Csv "$WD\rep-16.csv" -NoTypeInformation -Encoding ascii
$null = & $CM -Img "$WD\c0\client-matteo-sketch.png" -Out "$WD\c0\cm-matteo-sketch.csv" -Name matteo -Pal $SpecPal -Quiet; $s = Get-H "$WD\c0\cm-matteo-sketch.csv"
$fit = "$WD\c0\sk-matteo-450.png"; Copy-Item $s.measured $fit -Force
$o += "matteo sketch: $($s.cut)"; $o += "measured $fit sha256 $((Get-FileHash $fit).Hash)"; foreach ($k in 'face_open_line', 'eyes_line', 'brows_line', 'shoulder_line', 'd2_line', 'holes_line') { $o += "$k : $($s[$k])" }
# (2) the checks shared with board S5 (clib.ps1), then the key bake
$p = Get-PropLine $fit $SpecPal; $o += $p.lines
Add-ClientChecks $s $ref $p
. "$PSScriptRoot\lib056.ps1"; $kc = "$WD\c0\key-cut.png"; $kf = "$WD\c0\key-450.png"; $null = & "$T\measure.ps1" -Src "$WD\bakeC\in-client-key-1.png" -Cut $kc; $null = & "$T\fitclient.ps1" -Src $kc -Out $kf
[L54]::Load($fit); [L54]::Classify($SpecPal, 40)
$kl = [L54]::KeyCheck($kf, 'skin:FF00FF;coat:FF0000;ribbon:0000FF;badge:00FF00;hair:FF8000'); $o += $kl; $off = [int]([regex]::Match($kl, 'total off (\d+)').Groups[1].Value)
Add-Chk 'K' 'class check against the key bake (053b T2)' $off ($off -eq 0)
$o += ''; $o += ($chk | Format-Table id, result, value, what -AutoSize | Out-String -Width 320); $chk | Export-Csv "$WD\c0-checks.csv" -NoTypeInformation -Encoding ascii; $o | Set-Content "$WD\measure-C0.txt" -Encoding ascii
$chk | Format-Table id, result, value, what -AutoSize | Out-String -Width 320
"FAIL count: " + @($chk | ? { $_.result -eq 'FAIL' }).Count
& "$WD\boardC.ps1" -Fit $fit -Csv "$WD\c0\cm-matteo-sketch.csv" -PropBox $p.box -PropNote $p.aspect -Out 'board-C0' -Who 'sketch' -Board 'C0'
