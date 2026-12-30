# 계획 202b: 젬마 조각 묶음을 처음부터 다시 만든다. 자르기(P1c · A1a) → 칠 옮김(paint-gemma 한 표) → 소매 마개 녹이기(capfade -Mode C) → gemma_art_final.json.
# -ShX/-ShY: 그림의 칼 팔 어깨 관절(파츠 단위). (-52,-166)이면 팔 마개가 셔츠 어깨 조각을 덮어 한 덩이가 된다. -AimDx/-AimDy: armAim 네 조각을 관절에 대해 옮기는 양(기본 0 — 마개가 관절에 있다). 포즈 값은 건드리지 않는다. 생성 0 · Godot 0.
param([string]$Out = "$env:TEMP\bravi-style\202b\s5", [double]$ShX = -52, [double]$ShY = -166, [double]$AimDx = 0, [double]$AimDy = 0, [int]$StumpPad = 18)
$ErrorActionPreference = 'Stop'
$tools = Split-Path $PSScriptRoot -Parent; $repo = [IO.Path]::GetFullPath("$tools\..\..\..")
$env:BRAVI_STYLE_WORK = "$Out\work"
$utf8 = New-Object Text.UTF8Encoding($false)
function Run($script, $argList) { $o = & powershell -NoProfile -ExecutionPolicy Bypass -File $script @argList; if ($LASTEXITCODE) { throw "$script failed" }; $o }
foreach ($d in 'cut-parts', 'cut-arms', 'pieces', 'cap') { if (Test-Path "$Out\$d") { Remove-Item "$Out\$d" -Recurse -Force } }
New-Item -ItemType Directory -Force $Out | Out-Null
Run "$tools\cutparts.ps1" @('-Sheet', "$repo\docs\style\basis\gemma-parts.png", '-Layout', "$tools\cutparts-gemma.psd1", '-Out', "$Out\cut-parts") | Set-Content "$Out\cutparts.txt" -Encoding utf8
Run "$tools\cutarms.ps1" @('-Sheet', "$repo\docs\style\basis\gemma-arms.png", '-Layout', "$tools\cutarms-gemma.psd1", '-Out', "$Out\cut-arms") | Set-Content "$Out\cutarms.txt" -Encoding utf8
foreach ($d in 'cut-parts', 'cut-arms') { Run "$PSScriptRoot\paint-gemma.ps1" @('-In', "$Out\$d", '-Out', "$Out\pieces", '-StumpPad', $StumpPad) | Set-Content "$Out\paint-$d.txt" -Encoding utf8 }

function Fp($f) { "$Out\pieces\$f.png" -replace '\\', '/' }
$lay = Import-PowerShellDataFile "$tools\cutparts-gemma.psd1"
$parts = [ordered]@{}
foreach ($p in $lay.Parts) { $parts[$p[1]] = [ordered]@{ file = (Fp $p[1]); joint = @(($p[6] - $p[2]), ($p[7] - $p[3])); upp = @($p[8], $p[9]) } }
# 판 S2의 값(P1c): 몸통 배율은 값 파일 그대로, 손 윤곽 · 칼끝
$parts.hand.outline = @(17.7, 6.8, 76.6, 6.8, 91.4, 32.8, 86.5, 67.1, 61.4, 88, 17.7, 88, 5.5, 67.1, 5.5, 20.4)
$parts.sword.tip = @(57, 4)
# 몸통 조각은 목 그루터기 때문에 위아래로 StumpPad 줄씩 커졌다
$parts.torso.joint = @($parts.torso.joint[0], ($parts.torso.joint[1] + $StumpPad))
function L($f, $jx, $jy, $part, $tip) { $o = [ordered]@{ file = (Fp $f); joint = @([double]$jx, [double]$jy); upp = @(0.42, 0.42); part = $part }; if ($tip) { $o.tip = $tip }; $o }
function A($f, $jx, $jy, $part, $tip) { L $f ($jx - $AimDx) ($jy - $AimDy) $part $tip }
# 팔 관절(판 S3): armAim의 주먹 · 날밑 · 날은 시트에서 (-37,-207) 옮겨 소매 끝에 문다
$arms = @(
  [ordered]@{ key = 'armUp'; rotation = 180; layers = @((L 'arm_up_sword' 77 915 -1 @(76, 2)), (L 'arm_up' 50 248 3), (L 'arm_up_fist' 52 359 4)) }
  [ordered]@{ key = 'armThrust'; rotation = 0; layers = @((L 'arm_thrust' 83 39 3), (L 'arm_thrust_fist' 83 -74 4), (L 'arm_thrust_sword' 90 -143 -1), (L 'arm_thrust_blade' 3 -215 -1 @(106, 158))) }
  [ordered]@{ key = 'armAim'; rotation = 0; layers = @((A 'arm_aim' 159.5 48 3), (A 'arm_aim_fist' 196.5 -18 4), (A 'arm_aim_sword' 197.5 -154 -1), (A 'arm_aim_blade' 166.5 -177 -1 @(52, 245))) })
$art = [ordered]@{ neck = @(-0.4, -199.8); shoulder = @($ShX, $ShY); hand_at = @(0, 112); sword_at = @(0, 22); hat_at = @(0, -98); parts = $parts; arms = $arms }
[IO.File]::WriteAllText("$Out\gemma_art_precap.json", ($art | ConvertTo-Json -Depth 8), $utf8)
Run "$PSScriptRoot\capfade.ps1" @('-Art', "$Out\gemma_art_precap.json", '-Mode', 'C', '-Out', "$Out\cap") | Set-Content "$Out\capfade.txt" -Encoding utf8
Copy-Item "$Out\cap\art.json" "$Out\gemma_art_final.json" -Force
"built $Out\gemma_art_final.json"

# 계획 202b v1.16: A2c — 내민 칼(P) 예비 전용 팔. 지금 팔(A1a)은 armRest(대기)로 옮기고 새 팔이 armAim이 된다. 입력 basis\gemma-aim.png.
Add-Type -AssemblyName System.Drawing
$a2 = "$Out\a2c"; if (Test-Path $a2) { Remove-Item $a2 -Recurse -Force }; New-Item -ItemType Directory -Force $a2 | Out-Null
$aimLay = "$tools\cutarms-gemma-aim-c.psd1"
Run "$PSScriptRoot\trim-a2c.ps1" @('-Out', "$a2\sheet-fit.png") | Set-Content "$a2\trim.txt" -Encoding utf8
$cut = Run "$tools\cutarms.ps1" @('-Sheet', "$a2\sheet-fit.png", '-Layout', $aimLay, '-Out', "$a2\cut"); $cut | Set-Content "$a2\cutarms.txt" -Encoding utf8
Run "$PSScriptRoot\paint-gemma.ps1" @('-In', "$a2\cut", '-Out', "$a2\pieces") | Set-Content "$a2\paint.txt" -Encoding utf8
$aimArm = (Import-PowerShellDataFile $aimLay).Arms[0]; $mv = $aimArm.Move
$aimLayers = @()
foreach ($it in @(@('ArmAim', 'arm_aim', 3, $false), @('ArmAimFist', 'arm_aim_fist', 4, $true), @('ArmAimSword', 'arm_aim_sword', -1, $true), @('ArmAimBlade', 'arm_aim_blade', -1, $true))) {
  $line = @($cut | Where-Object { $_ -like "part,$($it[0]),*" })[0]; $m = [regex]::Match($line, 'joint (-?[\d.]+),(-?[\d.]+)')
  $jx = [double]$m.Groups[1].Value; $jy = [double]$m.Groups[2].Value
  if ($it[3]) { $jx -= $mv[0]; $jy -= $mv[1] }
  $aimLayers += [ordered]@{ file = ("$a2\pieces\$($it[1]).png" -replace '\\', '/'); joint = @($jx, $jy); upp = @(0.42, 0.42); part = $it[2] }
}
Run "$PSScriptRoot\capsec.ps1" @('-In', "$a2\pieces\arm_aim.png", '-Out', "$a2\pieces\arm_aim_cap.png", '-Cx', $aimLayers[0].joint[0], '-Cy', $aimLayers[0].joint[1], '-AxisDeg', -119) | Out-Null
Run "$PSScriptRoot\armhole.ps1" @('-In', "$a2\pieces\arm_aim_cap.png", '-Out', "$a2\pieces\arm_aim_hole.png", '-Jx', $aimLayers[0].joint[0], '-Jy', $aimLayers[0].joint[1], '-ArmDeg', 56, '-Shx', 6, '-Shy', -6) | Out-Null
# 칼끝 = 날 조각에서 날밑 중심으로부터 가장 먼 화소
$bl = @($cut | Where-Object { $_ -like 'part,ArmAimBlade,*' })[0]; $bx = [regex]::Match($bl, 'box (\d+),(\d+)'); $gx = $aimArm.Guard[0] - [int]$bx.Groups[1].Value; $gy = $aimArm.Guard[1] - [int]$bx.Groups[2].Value
$bm = [Drawing.Bitmap]::new("$a2\pieces\arm_aim_blade.png"); $best = -1; $tip = $null
for ($y = 0; $y -lt $bm.Height; $y++) { for ($x = 0; $x -lt $bm.Width; $x++) { if ($bm.GetPixel($x, $y).A -ge 128) { $d = ($x - $gx) * ($x - $gx) + ($y - $gy) * ($y - $gy); if ($d -gt $best) { $best = $d; $tip = @($x, $y) } } } }
$bm.Dispose(); $aimLayers[3].tip = $tip
# 새 조각 이름 arm_p_aim*(옛 A1a 조각 arm_aim*은 armRest가 그대로 쓴다)
$final = [IO.File]::ReadAllText("$Out\gemma_art_final.json") | ConvertFrom-Json
$rest = $final.arms | Where-Object { $_.key -eq 'armAim' }; $rest.key = 'armRest'
$map = @('arm_aim_hole', 'arm_aim_fist', 'arm_aim_sword', 'arm_aim_blade'); $newNames = @('arm_p_aim', 'arm_p_aim_fist', 'arm_p_aim_sword', 'arm_p_aim_blade')
for ($i = 0; $i -lt 4; $i++) { Copy-Item "$a2\pieces\$($map[$i]).png" "$Out\pieces\$($newNames[$i]).png" -Force; $aimLayers[$i].file = "$Out\pieces\$($newNames[$i]).png" -replace '\\', '/' }
$final.arms = @($final.arms | Where-Object { $_.key -ne 'armRest' }) + @([pscustomobject]@{ key = 'armAim'; rotation = 0; layers = $aimLayers }) + @($rest)
[IO.File]::WriteAllText("$Out\gemma_art_final.json", ($final | ConvertTo-Json -Depth 8), $utf8)
"a2c tip=$($tip -join ',')"
