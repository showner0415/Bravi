# 계획 202b 작업 7(SK): 쳐내진 순간을 Godot 없이 얹어 본다. 젬마는 gemma_art_final.json + 합성 칼, 나머지는 .tres를 읽는다.
# 자세: 회수 0.5의 recover_pose + data/hit_feel.tres의 parried(부호 = sword_side LEFT면 +1). 모자 · 고리 · 게이지 · 부위 색은 그리지 않는다.
#   powershell -ExecutionPolicy Bypass -File docs/style/tools/202b/sk-render.ps1
param([string]$Work = "$env:TEMP\bravi-style\202b", [string]$Eye = "$env:TEMP\eye13")
$ErrorActionPreference = 'Stop'
$Repo = [IO.Path]::GetFullPath((Join-Path $PSScriptRoot '..\..\..\..'))
$inv = [Globalization.CultureInfo]::InvariantCulture
$Sk = "$Work\sk"
New-Item -ItemType Directory -Force $Sk, $Eye | Out-Null
Add-Type -AssemblyName System.Drawing

function Nums($s) { ,[double[]]@([regex]::Matches(($s -replace '^\w+\(', ''), '-?\d+(\.\d+)?') | ForEach-Object { [double]::Parse($_.Value, $inv) }) }
function Read-Tres($path) {
  $ext = @{}; $sub = @{}; $res = @{}; $cur = $null
  foreach ($l in [IO.File]::ReadAllLines($path, [Text.Encoding]::UTF8)) {
    if ($l -match '^\[ext_resource .*path="res://([^"]+)".* id="([^"]+)"') { $ext[$Matches[2]] = $Matches[1]; $cur = $null }
    elseif ($l -match '^\[sub_resource .*id="([^"]+)"') { $cur = @{}; $sub[$Matches[1]] = $cur }
    elseif ($l -match '^\[resource\]') { $cur = $res }
    elseif ($l -match '^\[') { $cur = $null }
    elseif ($cur -ne $null -and $l -match '^(\w+) = (.*)$') { $cur[$Matches[1]] = $Matches[2] }
  }
  @{ ext = $ext; sub = $sub; res = $res }
}
function Ref($v) { if ($v -match 'Resource\("([^"]+)"\)') { $Matches[1] } }

function Part($t, $p) {
  $j = Nums $p.joint; $u = if ($p.units_per_px) { Nums $p.units_per_px } else { @(1.0, 1.0) }
  $tip = if ($p.tip) { Nums $p.tip } else { $null }
  @{ File = (Join-Path $Repo $t.ext[(Ref $p.texture)]); J = $j; U = $u; T = $tip }
}
function Art-FromTres($path) {
  $t = Read-Tres $path; $r = $t.res
  $a = @{ parts = @{}; arms = @{} }
  $def = @{ neck = @(0.0, -200.0); shoulder = @(-65.0, -180.0); hand_at = @(0.0, 105.0); sword_at = @(0.0, 15.0) }  # opponent_art.gd 기본값
  foreach ($n in $def.Keys) { $a[$n] = if ($r[$n]) { Nums $r[$n] } else { $def[$n] } }
  foreach ($n in 'legs', 'torso', 'head', 'head_oops', 'arm', 'hand', 'sword') { if ($r[$n]) { $a.parts[$n] = Part $t $t.sub[(Ref $r[$n])] } }
  $ids = @([regex]::Matches($r.arm_arts.Substring($r.arm_arts.IndexOf('([')), 'SubResource\("([^"]+)"\)') | ForEach-Object { $_.Groups[1].Value })
  if ($r.arm_knocked) { $ids += Ref $r.arm_knocked }
  foreach ($id in $ids) {
    $g = $t.sub[$id]; $key = $g.key -replace '^&"|"$', ''
    $layers = @([regex]::Matches($g.layers.Substring($g.layers.IndexOf('([')), 'SubResource\("([^"]+)"\)') | ForEach-Object { Part $t $t.sub[$_.Groups[1].Value] })
    $rot = 0.0; if ($g.rotation_deg) { $rot = [double]::Parse($g.rotation_deg, $inv) }
    $a.arms[$key] = @{ rot = $rot; layers = $layers }
  }
  $a
}
function Art-Gemma {
  $j = Get-Content "$Work\s5\gemma_art_final.json" -Raw | ConvertFrom-Json
  function P($p) { @{ File = $p.file; J = @($p.joint); U = @($p.upp); T = $p.tip } }
  $a = @{ parts = @{}; arms = @{}; neck = @($j.neck); shoulder = @($j.shoulder); hand_at = @($j.hand_at); sword_at = @($j.sword_at) }
  foreach ($n in 'legs', 'torso', 'head', 'head_oops', 'arm', 'hand', 'sword') { $a.parts[$n] = P $j.parts.$n }
  foreach ($g in $j.arms) { $a.arms[$g.key] = @{ rot = [double]$g.rotation; layers = @($g.layers | ForEach-Object { P $_ }) } }
  $up = $a.arms['armUp'].layers
  $a.arms['armKnocked'] = @{ rot = 180.0; layers = @(@{ File = "$Sk\syn\arm_knocked_sword.png"; J = @(77.0, 915.0); U = @(0.42, 0.42); T = @(352.85, 75.86) }, $up[1], $up[2]) }
  $a
}

function Opp($path) {
  $t = Read-Tres $path
  $pose = {
    param($t, $id)
    $p = $t.sub[$id]; $o = @{ arm = 0.0; sword = 0.0; lean = 0.0; head = 0.0; sh = @(0.0, 0.0); art = 'arm' }
    foreach ($n in 'arm', 'sword', 'lean', 'head') { if ($p["${n}_deg"]) { $o[$n] = [double]::Parse($p["${n}_deg"], $inv) } }
    if ($p.shoulder) { $o.sh = Nums $p.shoulder }
    if ($p.arm_art) { $o.art = $p.arm_art -replace '^&"|"$', '' }
    $o
  }
  @{ t = $t; pose = $pose }
}
function Atk($o, $id) { $x = $o.t.sub[$id]; if (-not $x) { throw "no attack $id" }; $x }
# 순간 이름: before | parry | later | disarm | slash | slash_before | idle | tell:<공격 id>
function Moment($o, $kind) {
  $id = 'attack_thrust'; if ($kind -like 'slash*') { $id = 'attack_cut_left' }
  if ($kind -eq 'idle') { $p = & $o.pose $o.t (Ref $o.t.res.idle_pose); $p.oops = $false; return $p }
  if ($kind -like 'tell:*') {
    $x = Atk $o $kind.Substring(5); $p = & $o.pose $o.t (Ref $x.tell_pose); if ($x.hold_arm_deg) { $p.arm = [double]::Parse($x.hold_arm_deg, $inv) }; $p.oops = $false; return $p
  }
  $x = Atk $o $id; $s = & $o.pose $o.t (Ref $x.strike_pose)
  if ($kind -like '*before') { $s.oops = $false; return $s }
  $end = 0.0; if ($x.recover_arm_deg) { $end = [double]::Parse($x.recover_arm_deg, $inv) }
  $q = 0.5; if ($kind -eq 'later') { $q = 1.0 }
  $p = $s.Clone(); $p.arm = $s.arm + ($end - $s.arm) * (1 - (1 - $q) * (1 - $q))
  $w = 1.0; $sway = 0.0
  if ($kind -eq 'disarm') { $w = 1.4 }
  if ($kind -eq 'later') {
    # t = knocked_art_end(0.25) + 0.075 = 0.44: 무게 (1 - (0.44 - 0.14) / 0.45)^2, 흔들림 sin(2pi*2.5t) * (1 - t/0.59)
    $w = [Math]::Pow(1 - (0.44 - 0.14) / 0.45, 2); $sway = [Math]::Sin(2 * [Math]::PI * 2.5 * 0.44) * (1 - 0.44 / 0.59)
  }
  $p.arm += 28 * $w; $p.sword += 50 * $w + 10 * $sway; $p.lean += 4 * $w + 3 * $sway; $p.head += -5 * $sway
  if ($kind -eq 'parry' -or $kind -eq 'slash') { $p.art = 'armKnocked' }
  if ($kind -eq 'disarm') { $p.art = 'arm'; $p.disarm = $true }
  $p.oops = $true
  $p
}

function Mul($m, $n) { ,[double[]]@(($m[0]*$n[0] + $m[2]*$n[1]), ($m[1]*$n[0] + $m[3]*$n[1]), ($m[0]*$n[2] + $m[2]*$n[3]), ($m[1]*$n[2] + $m[3]*$n[3]), ($m[0]*$n[4] + $m[2]*$n[5] + $m[4]), ($m[1]*$n[4] + $m[3]*$n[5] + $m[5])) }
function Tr2($x, $y) { ,[double[]]@(1, 0, 0, 1, $x, $y) }
function Ro2($d) { $r = $d * [Math]::PI / 180; ,[double[]]@([Math]::Cos($r), [Math]::Sin($r), (-[Math]::Sin($r)), [Math]::Cos($r), 0, 0) }
$cache = @{}
function Img($f) { if (-not $cache[$f]) { $cache[$f] = New-Object Drawing.Bitmap($f) }; $cache[$f] }
$bg = New-Object Drawing.Bitmap("$Repo\assets\art\stages\piazza.png")
function Draw($a, $ps) {
  $bm = New-Object Drawing.Bitmap(1280, 720); $g = [Drawing.Graphics]::FromImage($bm)
  $g.InterpolationMode = 'HighQualityBicubic'; $g.PixelOffsetMode = 'HighQuality'; $g.SmoothingMode = 'AntiAlias'
  $g.DrawImage($bg, (New-Object Drawing.Rectangle(0, 0, 1280, 720)))
  $put = {
    param($m, $p)
    $s = Mul $m ([double[]]@($p.U[0], 0, 0, $p.U[1], (-$p.J[0] * $p.U[0]), (-$p.J[1] * $p.U[1])))
    $im = Img $p.File
    $g.Transform = New-Object Drawing.Drawing2D.Matrix([single]$s[0], [single]$s[1], [single]$s[2], [single]$s[3], [single]$s[4], [single]$s[5])
    $g.DrawImage($im, (New-Object Drawing.Rectangle(0, 0, $im.Width, $im.Height)))
  }
  $root = [double[]]@(0.85, 0, 0, 0.85, 640, 446.4)
  $torso = Mul $root (Ro2 $ps.lean)
  $head = Mul (Mul $torso (Tr2 $a.neck[0] $a.neck[1])) (Ro2 $ps.head)
  $arm = Mul (Mul $torso (Tr2 ($a.shoulder[0] + $ps.sh[0]) ($a.shoulder[1] + $ps.sh[1]))) (Ro2 $ps.arm)
  $hand = Mul $arm (Tr2 $a.hand_at[0] $a.hand_at[1])
  $sw = Mul (Mul $hand (Tr2 $a.sword_at[0] $a.sword_at[1])) (Ro2 ($ps.sword - $ps.arm - $ps.lean))
  & $put $root $a.parts.legs
  & $put $torso $a.parts.torso
  & $put $head $(if ($ps.oops -and $a.parts.head_oops) { $a.parts.head_oops } else { $a.parts.head })
  if ($ps.art -ne 'arm') {
    $grp = $a.arms[$ps.art]; $gm = Mul $arm (Ro2 $grp.rot)
    foreach ($l in $grp.layers) { & $put $gm $l }
  } else {
    & $put $arm $a.parts.arm
    if (-not $ps.disarm) { & $put $sw $a.parts.sword }
    & $put $hand $a.parts.hand
    # 날아가는 칼의 첫 프레임: 그때 칼 노드 자리
    if ($ps.disarm) { & $put $sw $a.parts.sword }
  }
  $g.Dispose(); $bm
}
function Cell($dst, $a, $ps, $x, $y, $s) {
  $full = Draw $a $ps
  $g = [Drawing.Graphics]::FromImage($dst); $g.InterpolationMode = 'HighQualityBicubic'
  $g.DrawImage($full, (New-Object Drawing.Rectangle($x, $y, [int](640 * $s), [int](660 * $s))), (New-Object Drawing.Rectangle(320, 60, 640, 660)), [Drawing.GraphicsUnit]::Pixel)
  $g.Dispose(); $full.Dispose()
}
function Label($dst, $text, $x, $y, $size) {
  $g = [Drawing.Graphics]::FromImage($dst); $f = New-Object Drawing.Font('Arial', $size, [Drawing.FontStyle]::Bold)
  $m = $g.MeasureString($text, $f); $g.FillRectangle([Drawing.Brushes]::White, $x, $y, $m.Width, $m.Height); $g.DrawString($text, $f, [Drawing.Brushes]::Black, $x, $y); $g.Dispose()
}

$who = [ordered]@{
  gemma = @{ art = (Art-Gemma); opp = (Opp "$Repo\data\opponents\opponent_19.tres") }
}
foreach ($n in 'zanobi', 'ugo', 'bartolo') {
  $path = @(Get-ChildItem "$Repo\data\opponents\opponent_*.tres" | Where-Object { Select-String -Path $_.FullName -SimpleMatch "${n}_art.tres" -Quiet })[0].FullName
  $who[$n] = @{ art = (Art-FromTres "$Repo\data\opponents\${n}_art.tres"); opp = (Opp $path) }
}

# 얹은 장: 줄 = 젬마 · 자노비 · 우고 · 바르톨로(K1), 칸 = parry · 0.3s 뒤 · 무장 해제 · 베기 받아넘김. 끝 줄 = 젬마의 대기 · 큰 베기 · Q · P 예비(헷갈림 견줌)
$cw = 384; $ch = 396
$sheet = New-Object Drawing.Bitmap(($cw * 4), ($ch * 5))
$r = 0
foreach ($n in $who.Keys) {
  $c = 0
  foreach ($k in 'parry', 'later', 'disarm', 'slash') {
    Cell $sheet $who[$n].art (Moment $who[$n].opp $k) ($c * $cw) ($r * $ch) 0.6
    Label $sheet "$n $k" ($c * $cw + 4) ($r * $ch + 4) 12
    $c++
  }
  $r++
}
$gm = $who.gemma
$tells = @(@('idle', 'idle'), @('tell:attack_big_cut', 'big tell'))
$q = @($gm.opp.t.sub.Keys | Where-Object { (Ref $gm.opp.t.sub[$_].tell_pose) -eq 'pose_q_tell' })[0]
$p = @($gm.opp.t.sub.Keys | Where-Object { (Ref $gm.opp.t.sub[$_].tell_pose) -eq 'pose_p_tell' })[0]
$tells += , @("tell:$q", 'Q tell'); $tells += , @("tell:$p", 'P tell')
$c = 0
foreach ($t in $tells) { Cell $sheet $gm.art (Moment $gm.opp $t[0]) ($c * $cw) (4 * $ch) 0.6; Label $sheet "gemma $($t[1])" ($c * $cw + 4) (4 * $ch + 4) 12; $c++ }
$sheet.Save("$Sk\overlay-sk.png"); $sheet.Dispose()

# 블라인드 장: 번호마다 [앞 자세 | 쳐내진 순간], 이름 없음
$order = @($who.Keys | Sort-Object { Get-Random })
$blind = New-Object Drawing.Bitmap((384 * 4 + 24), (396 * 2 + 24))
$g = [Drawing.Graphics]::FromImage($blind); $g.Clear([Drawing.Color]::FromArgb(255, 40, 40, 40)); $g.Dispose()
$key = @()
for ($i = 0; $i -lt 4; $i++) {
  $n = $order[$i]; $x = ($i % 2) * (768 + 24); $y = [Math]::Floor($i / 2) * (396 + 24)
  Cell $blind $who[$n].art (Moment $who[$n].opp 'before') $x $y 0.6
  Cell $blind $who[$n].art (Moment $who[$n].opp 'parry') ($x + 384) $y 0.6
  Label $blind "$($i + 1)" ($x + 4) ($y + 4) 22
  $key += "$($i + 1)=$n"
}
$blind.Save("$Eye\a.png"); $blind.Dispose()
[IO.File]::WriteAllLines("$Sk\key.txt", [string[]]$key)
foreach ($n in $who.Keys) { foreach ($k in 'before', 'parry', 'later', 'disarm', 'slash') { $ps = Moment $who[$n].opp $k; "pose,$n,$k,art=$($ps.art),arm=$([Math]::Round($ps.arm,1)),sword=$([Math]::Round($ps.sword,1)),lean=$([Math]::Round($ps.lean,1))" } }
