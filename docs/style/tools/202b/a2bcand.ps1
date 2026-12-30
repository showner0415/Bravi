# plan 202b v1.15: A2b sheet -> cut -> paint -> shoulder cap -> s6\<Cand> (art.json, opp.tres, composed, measure.txt). Idle keeps the current arm (armRest), armAim = new arm for the P tell. No Godot, no generation.
# powershell -File a2bcand.ps1 [-Sheet <png>] [-Layout <psd1>] [-Cand a2b] [-PArm 0]   (the new arm is drawn as seen on screen, so the P tell arm_deg is 0)
param([string]$Sheet = '', [string]$Layout = '', [string]$Cand = 'a2b', [double]$PArm = 0, [double]$Shx = 3, [double]$Shy = 7, [double]$CapDeg = [double]::NaN, [switch]$Clip)
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Drawing
$t = $PSScriptRoot; $tools = Split-Path $t -Parent; $repo = [IO.Path]::GetFullPath("$tools\..\..\..")
if (-not $Sheet) { $Sheet = "$repo\docs\style\generated\202b-A2b-gemma-aim.png" }
if (-not $Layout) { $Layout = "$tools\cutarms-gemma-aim.psd1" }
$root = "$env:TEMP\bravi-style\202b"; $o = "$root\s6\$Cand"; $u = New-Object Text.UTF8Encoding($false)
if (Test-Path $o) { Remove-Item $o -Recurse -Force }; New-Item -ItemType Directory -Force $o | Out-Null
$env:BRAVI_STYLE_WORK = "$o\work"
function Run($script, $argList) { $r = & powershell -NoProfile -ExecutionPolicy Bypass -File $script @argList; if ($LASTEXITCODE) { throw "$script failed" }; $r }
$cut = Run "$tools\cutarms.ps1" @('-Sheet', $Sheet, '-Layout', $Layout, '-Out', "$o\cut"); $cut | Set-Content "$o\cutarms.txt" -Encoding utf8
$cut | Where-Object { $_ -like 'recompose*' }
Run "$t\paint-gemma.ps1" @('-In', "$o\cut", '-Out', "$o\pieces") | Set-Content "$o\paint.txt" -Encoding utf8
$arm = (Import-PowerShellDataFile $Layout).Arms[0]; $mv = $arm.Move
$layers = @()
foreach ($it in @(@('ArmAim', 'arm_aim', 3, $false), @('ArmAimFist', 'arm_aim_fist', 4, $true), @('ArmAimSword', 'arm_aim_sword', -1, $true), @('ArmAimBlade', 'arm_aim_blade', -1, $true))) {
  $line = @($cut | Where-Object { $_ -like "part,$($it[0]),*" })[0]; $m = [regex]::Match($line, 'joint (-?[\d.]+),(-?[\d.]+)')
  $jx = [double]$m.Groups[1].Value; $jy = [double]$m.Groups[2].Value
  if ($it[3]) { $jx -= $mv[0]; $jy -= $mv[1] }
  $layers += [ordered]@{ file = ("$o\pieces\$($it[1]).png" -replace '\\', '/'); joint = @($jx, $jy); upp = @(0.42, 0.42); part = $it[2] }
}
$deg = if ([double]::IsNaN($CapDeg)) { [Math]::Atan2(-92, 126) * 180 / [Math]::PI } else { $CapDeg }
Run "$t\capsec.ps1" @('-In', "$o\pieces\arm_aim.png", '-Out', "$o\pieces\arm_aim_cap.png", '-Cx', $layers[0].joint[0], '-Cy', $layers[0].joint[1], '-AxisDeg', $deg)
$layers[0].file = "$o\pieces\arm_aim_cap.png" -replace '\\', '/'
if ($Clip) { Run "$t\armhole.ps1" @('-In', "$o\pieces\arm_aim_cap.png", '-Out', "$o\pieces\arm_aim_hole.png", '-Jx', $layers[0].joint[0], '-Jy', $layers[0].joint[1], '-ArmDeg', $PArm, '-Shx', $Shx, '-Shy', $Shy); $layers[0].file = "$o\pieces\arm_aim_hole.png" -replace '\\', '/' }
# tip = blade pixel farthest from the guard centre (guard centre in blade-piece px)
$bl = @($cut | Where-Object { $_ -like 'part,ArmAimBlade,*' })[0]; $bx = [regex]::Match($bl, 'box (\d+),(\d+)'); $gx = $arm.Guard[0] - [int]$bx.Groups[1].Value; $gy = $arm.Guard[1] - [int]$bx.Groups[2].Value
$b = [Drawing.Bitmap]::new("$o\pieces\arm_aim_blade.png"); $best = -1; $tip = $null
for ($y = 0; $y -lt $b.Height; $y++) { for ($x = 0; $x -lt $b.Width; $x++) { if ($b.GetPixel($x, $y).A -ge 128) { $d = ($x - $gx) * ($x - $gx) + ($y - $gy) * ($y - $gy); if ($d -gt $best) { $best = $d; $tip = @($x, $y) } } } }
$b.Dispose(); $layers[3].tip = $tip
$art = [IO.File]::ReadAllText("$root\s5\gemma_art_final.json") | ConvertFrom-Json
$aim = $art.arms | Where-Object { $_.key -eq 'armAim' }
$art.arms = @($art.arms) + @([pscustomobject]@{ key = 'armRest'; rotation = $aim.rotation; layers = $aim.layers })
$aim.layers = $layers
[IO.File]::WriteAllText("$o\art.json", ($art | ConvertTo-Json -Depth 8), $u)
$opp = [IO.File]::ReadAllText("$repo\data\opponents\opponent_19.tres", $u)
$block = [regex]::Match($opp, '(?s)(\[sub_resource type="Resource" id="pose_p_tell"\].*?)(\r?\n\r?\n)').Groups[1].Value
$new = ($block -replace '(?m)^arm_deg = .*?(?=\r?$)', "arm_deg = $PArm") -replace '(?m)^shoulder = .*?(?=\r?$)', "shoulder = Vector2($Shx, $Shy)"
$opp = $opp.Replace($block, $new) -replace '(?s)(id="pose_idle"\].*?arm_art = &")armAim"', '${1}armRest"'
[IO.File]::WriteAllText("$o\opp.tres", $opp, $u)
Run "$t\compose.ps1" @('-Art', "$o\art.json", '-Out', "$o\composed", '-Opp', "$o\opp.tres", '-PArm', $PArm, '-BowHead', 22, '-Color') | Out-Null
Run "$t\measure-v0.ps1" @('-ProbeDir', "$o\composed", '-SwordPng', "$root\s5\pieces\sword.png", '-SwordJointTip', 'joint=57/495,tip=57/4') | Set-Content "$o\measure.txt" -Encoding utf8
"done $Cand arm=$PArm tip=$($tip -join ',')"
