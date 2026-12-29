# P 자세 후보(v1.6): 견본의 armAim 겹 넷을 투명 바탕으로 굽고 조각 · 그림 데이터를 만든다(b · c). a는 지금 조각 그대로.
# powershell -File aimcand.ps1 -Cand b
param([string]$Cand)
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Drawing
$s0 = "$env:TEMP\bravi-style\202b\s0"; $d = "$s0\aim-$Cand"; New-Item -ItemType Directory -Force $d | Out-Null
$prof = "$s0\edge-aim-$Cand"
$edge = Get-ChildItem 'C:\Program Files (x86)\Microsoft\Edge\Application\*\msedge.exe' | Sort-Object { [version]$_.Directory.Name } -Descending | Select-Object -First 1 -ExpandProperty FullName
$art = Get-Content "$s0\gemma_art_sketch.json" -Raw | ConvertFrom-Json
$layers = @()
foreach ($n in 'sleeve', 'fist', 'sword', 'blade') {
  $png = "$d\sheet-$n.png"; if (Test-Path $png) { Remove-Item $png }
  $p = Start-Process $edge -PassThru -WindowStyle Hidden -ArgumentList '--headless', '--disable-gpu', '--hide-scrollbars', '--no-first-run', '--force-device-scale-factor=1', '--allow-file-access-from-files', "--user-data-dir=$prof", '--virtual-time-budget=3000', '--default-background-color=00000000', '--window-size=1536,1024', "--screenshot=$png", "`"file:///C:/godot/bravi-arttools/docs/style/samples/202b-nineteenth-opponent.html?aim=$Cand&layer=$n#aim-layer`""
  $p | Wait-Process -Timeout 60
  Start-Sleep -Milliseconds 300
  $b = [Drawing.Bitmap]::new($png); $W = $b.Width; $H = $b.Height
  $x0 = 99999; $y0 = 99999; $x1 = -1; $y1 = -1
  $bd = $b.LockBits((New-Object Drawing.Rectangle(0, 0, $W, $H)), 'ReadOnly', 'Format32bppArgb'); $px = New-Object byte[] ($bd.Stride * $H); [Runtime.InteropServices.Marshal]::Copy($bd.Scan0, $px, 0, $px.Length); $st = $bd.Stride; $b.UnlockBits($bd)
  for ($y = 0; $y -lt $H; $y++) { $r = $y * $st + 3; for ($x = 0; $x -lt $W; $x++) { if ($px[$r + 4 * $x] -ne 0) { if ($x -lt $x0) { $x0 = $x }; if ($x -gt $x1) { $x1 = $x }; if ($y -lt $y0) { $y0 = $y }; if ($y -gt $y1) { $y1 = $y } } } }
  if ($x0 -le 0 -or $y0 -le 0 -or $x1 -ge $W - 1 -or $y1 -ge $H - 1 -or $x1 -lt 0) { throw "$n box $x0 $y0 $x1 $y1" }
  $c = $b.Clone((New-Object Drawing.Rectangle($x0, $y0, ($x1 - $x0 + 1), ($y1 - $y0 + 1))), 'Format32bppArgb'); $b.Dispose()
  $f = "$d\arm_aim_$n.png"; $c.Save($f); $c.Dispose()
  "$n box $x0 $y0 $x1 $y1"
  $layers += [ordered]@{ file = ($f -replace '\\', '/'); joint = @((1269.5 - $x0), (299 - $y0)); upp = @(0.42, 0.42); part = -1 }
}
# 칼끝(measure가 읽는 tip): 견본 CAND의 guard + len * dir 를 -각으로 돌린 시트 점
$c = @{ b = @(50, -150, 90, 163, 270); c = @(60, -197, 21, 147, 246) }[$Cand]
$r = $c[3] * [Math]::PI / 180; $lx = $c[1] + $c[4] * [Math]::Cos($r); $ly = $c[2] + $c[4] * [Math]::Sin($r); $t = -$c[0] * [Math]::PI / 180
$tx = 1269.5 + $lx * [Math]::Cos($t) - $ly * [Math]::Sin($t); $ty = 299 + $lx * [Math]::Sin($t) + $ly * [Math]::Cos($t)
$layers[3].tip = @([Math]::Round($tx - (1269.5 - $layers[3].joint[0]), 1), [Math]::Round($ty - (299 - $layers[3].joint[1]), 1))
$layers[0].part = 3; $layers[1].part = 4
($art.arms | Where-Object { $_.key -eq 'armAim' }).layers = $layers
[IO.File]::WriteAllText("$s0\gemma_art_$Cand.json", ($art | ConvertTo-Json -Depth 8), (New-Object Text.UTF8Encoding($false)))
Get-CimInstance Win32_Process -Filter "Name='msedge.exe'" | Where-Object { $_.CommandLine -like "*$prof*" } | ForEach-Object { cmd /c "taskkill /PID $($_.ProcessId) /T /F >nul 2>&1" }
"ok $s0\gemma_art_$Cand.json"
