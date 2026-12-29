# P 자세 후보의 띄울 장 · 블라인드 장 · html
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Drawing
$s0 = "$env:TEMP\bravi-style\202b\s0"; $u = "$env:TEMP\bravi-202b\p-show"; $e = "$env:TEMP\eye5"
New-Item -ItemType Directory -Force $u, $e | Out-Null
function Cut($src, $out) {
  $im = [Drawing.Image]::FromFile($src); $bm = New-Object Drawing.Bitmap(540, 660); $g = [Drawing.Graphics]::FromImage($bm)
  $g.DrawImage($im, (New-Object Drawing.Rectangle(0, 0, 540, 660)), (New-Object Drawing.Rectangle(300, 0, 540, 660)), [Drawing.GraphicsUnit]::Pixel)
  $g.Dispose(); $im.Dispose(); $bm.Save($out, [Drawing.Imaging.ImageFormat]::Png); $bm.Dispose()
}
foreach ($c in 'now', 'a', 'b', 'c') { Cut "$s0\cand-$c\p-engage#color.png" "$u\p-$c.png"; Cut "$s0\cand-$c\idle-engage#color.png" "$u\idle-$c.png" }
Cut "$s0\boards3\v0-p-plain.png" "$u\p-v0.png"; Cut "$s0\boards3\v0-idle-plain.png" "$u\idle-v0.png"
$order = @('b', 'now', 'c', 'a')   # 블라인드 순서(섞음)
$i = 0; $key = foreach ($c in $order) { $i++; Copy-Item "$u\p-$c.png" "$e\$i.png" -Force; "$i=$c" }
$key | Set-Content "$s0\eye5-key.txt" -Encoding ascii
$cols = @(@('now', '지금 스케치', '팔을 옆으로 곧게 뻗은 자세'), @('a', '가', '같은 팔 그림에서 팔만 더 내린 것'), @('b', '나', '팔꿈치를 굽혀 주먹을 가슴 앞으로, 둥근 날밑이 정면으로 보이고 날은 앞쪽으로 갈수록 넓게'), @('c', '다', '주먹을 어깨 가까이 옆으로 당겨 들고, 짧게 줄어 보이는 날을 내밂'), @('v0', '참고: 지금 빌려 쓰는 몸', '지금 게임에 나오는 모습'))
$url = ($u -replace '\\', '/')
function Row($kind) { ($cols | ForEach-Object { "<figure><img src=""file:///$url/$kind-$($_[0]).png""><figcaption><b>$($_[1])</b><br>$($_[2])</figcaption></figure>" }) -join "`n" }
$html = @"
<!doctype html><html lang="ko"><meta charset="utf-8"><title>내민 칼 자세 후보</title>
<style>body{margin:16px;background:#F6F1E6;color:#3B2A1E;font-family:'Malgun Gothic',sans-serif}h1{font-size:22px}h2{font-size:18px}.r{display:grid;grid-template-columns:repeat(5,1fr);gap:10px}figure{margin:0}img{width:100%;display:block;border:1px solid #bbb}figcaption{font-size:15px;line-height:1.5;margin-top:6px}</style>
<h1>내민 칼 자세 후보</h1>
<h2>공격 직전 — 어느 것이 "나를 겨눈다, 곧 찌른다"로 보이나요?</h2><div class="r">$(Row 'p')</div>
<h2>가만히 서 있을 때 (같은 팔 그림)</h2><div class="r">$(Row 'idle')</div>
</html>
"@
[IO.File]::WriteAllText("$env:TEMP\bravi-202b\p-show.html", $html, (New-Object Text.UTF8Encoding($false)))
$edge = Get-ChildItem 'C:\Program Files (x86)\Microsoft\Edge\Application\*\msedge.exe' | Sort-Object { [version]$_.Directory.Name } -Descending | Select-Object -First 1 -ExpandProperty FullName
$prof = "$s0\edge-pshow"; $shot = "$s0\pshow-check.png"
$p = Start-Process $edge -PassThru -WindowStyle Hidden -ArgumentList '--headless', '--disable-gpu', '--hide-scrollbars', '--no-first-run', '--allow-file-access-from-files', "--user-data-dir=$prof", '--virtual-time-budget=3000', '--window-size=1800,1100', "--screenshot=$shot", "`"file:///$(($env:TEMP -replace '\\','/'))/bravi-202b/p-show.html`""
$p | Wait-Process -Timeout 60
Start-Sleep -Milliseconds 500
Get-CimInstance Win32_Process -Filter "Name='msedge.exe'" | Where-Object { $_.CommandLine -like "*$prof*" } | ForEach-Object { cmd /c "taskkill /PID $($_.ProcessId) /T /F >nul 2>&1" }
$key; Get-Item $shot | ForEach-Object { "$($_.FullName) $($_.Length)" }
