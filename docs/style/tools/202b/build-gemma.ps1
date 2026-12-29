# 계획 202b: 젬마 조각 묶음을 처음부터 다시 만든다. 자르기(P1c · A1a) → 칠 옮김(paint-gemma 한 표) → 소매 마개 녹이기(capfade -Mode C) → gemma_art_final.json.
# -AimDx/-AimDy: 대기 · P의 armAim 묶음 네 조각을 어깨 관절에 대해 옮기는 양(조각 화소, +x 몸 쪽 · +y 아래). 포즈 값은 건드리지 않는다. 기본 (14, -26) = 대기 위팔 위 끝을 셔츠 어깨 쪽으로 올림. 생성 0 · Godot 0.
param([string]$Out = "$env:TEMP\bravi-style\202b\s4", [double]$AimDx = 14, [double]$AimDy = -26)
$ErrorActionPreference = 'Stop'
$tools = Split-Path $PSScriptRoot -Parent; $repo = [IO.Path]::GetFullPath("$tools\..\..\..")
$env:BRAVI_STYLE_WORK = "$Out\work"
$utf8 = New-Object Text.UTF8Encoding($false)
function Run($script, $argList) { $o = & powershell -NoProfile -ExecutionPolicy Bypass -File $script @argList; if ($LASTEXITCODE) { throw "$script failed" }; $o }
foreach ($d in 'cut-parts', 'cut-arms', 'pieces', 'cap') { if (Test-Path "$Out\$d") { Remove-Item "$Out\$d" -Recurse -Force } }
New-Item -ItemType Directory -Force $Out | Out-Null
Run "$tools\cutparts.ps1" @('-Layout', "$tools\cutparts-gemma.psd1", '-Out', "$Out\cut-parts") | Set-Content "$Out\cutparts.txt" -Encoding utf8
Run "$tools\cutarms.ps1" @('-Sheet', "$repo\docs\style\generated\202b-A1a-gemma-arms.png", '-Layout', "$tools\cutarms-gemma.psd1", '-Out', "$Out\cut-arms") | Set-Content "$Out\cutarms.txt" -Encoding utf8
foreach ($d in 'cut-parts', 'cut-arms') { Run "$PSScriptRoot\paint-gemma.ps1" @('-In', "$Out\$d", '-Out', "$Out\pieces") | Set-Content "$Out\paint-$d.txt" -Encoding utf8 }

function Fp($f) { "$Out\pieces\$f.png" -replace '\\', '/' }
$lay = Import-PowerShellDataFile "$tools\cutparts-gemma.psd1"
$parts = [ordered]@{}
foreach ($p in $lay.Parts) { $parts[$p[1]] = [ordered]@{ file = (Fp $p[1]); joint = @(($p[6] - $p[2]), ($p[7] - $p[3])); upp = @($p[8], $p[9]) } }
# 판 S2의 값(P1c): 몸통 배율은 값 파일 그대로, 손 윤곽 · 칼끝
$parts.hand.outline = @(17.7, 6.8, 76.6, 6.8, 91.4, 32.8, 86.5, 67.1, 61.4, 88, 17.7, 88, 5.5, 67.1, 5.5, 20.4)
$parts.sword.tip = @(57, 4)
function L($f, $jx, $jy, $part, $tip) { $o = [ordered]@{ file = (Fp $f); joint = @([double]$jx, [double]$jy); upp = @(0.42, 0.42); part = $part }; if ($tip) { $o.tip = $tip }; $o }
function A($f, $jx, $jy, $part, $tip) { L $f ($jx - $AimDx) ($jy - $AimDy) $part $tip }
# 팔 관절(판 S3): armAim의 주먹 · 날밑 · 날은 시트에서 (-37,-207) 옮겨 소매 끝에 문다
$arms = @(
  [ordered]@{ key = 'armUp'; rotation = 180; layers = @((L 'arm_up_sword' 77 915 -1 @(76, 2)), (L 'arm_up' 50 248 3), (L 'arm_up_fist' 52 359 4)) }
  [ordered]@{ key = 'armThrust'; rotation = 0; layers = @((L 'arm_thrust' 83 39 3), (L 'arm_thrust_fist' 83 -74 4), (L 'arm_thrust_sword' 90 -143 -1), (L 'arm_thrust_blade' 3 -215 -1 @(106, 158))) }
  [ordered]@{ key = 'armAim'; rotation = 0; layers = @((A 'arm_aim' 159.5 48 3), (A 'arm_aim_fist' 196.5 -18 4), (A 'arm_aim_sword' 197.5 -154 -1), (A 'arm_aim_blade' 166.5 -177 -1 @(52, 245))) })
$art = [ordered]@{ neck = @(-0.4, -199.8); shoulder = @(-54, -149); hand_at = @(0, 112); sword_at = @(0, 22); hat_at = @(0, -98); parts = $parts; arms = $arms }
[IO.File]::WriteAllText("$Out\gemma_art_precap.json", ($art | ConvertTo-Json -Depth 8), $utf8)
Run "$PSScriptRoot\capfade.ps1" @('-Art', "$Out\gemma_art_precap.json", '-Mode', 'C', '-Out', "$Out\cap") | Set-Content "$Out\capfade.txt" -Encoding utf8
Copy-Item "$Out\cap\art.json" "$Out\gemma_art_final.json" -Force
"built $Out\gemma_art_final.json"
