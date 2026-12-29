# plan 202b check (4): where the blade tip lands on screen for every pose of the opponent, from data only (no Godot). Same transforms as opponent_view.
# reach, = the pose resources as they are. reach35, = what probe_v0.gd shows at tell progress 0.35: the arm angle is already on its way to the attack's hold_arm_deg
# (opponent_motion.tell_pose; the probe sets no pattern_root, so no height shift / openings). Constants below = opponent_data defaults + rapier parry window.
# powershell -File mReach.ps1 -Art <art.tres|sketch.json> [-Art2 <...>] [-Meta <probe meta.json>  (self check: tip of V0)]
param([string]$Repo = 'C:\godot\bravi-arttools', [string]$Art = "$Repo\data\opponents\serafina_art.tres", [string]$Art2 = '', [string]$Meta = '', [double]$P = 0.35, [string]$Opp = "$Repo\data\opponents\opponent_19.tres")
. (Join-Path $PSScriptRoot 'lib202b.ps1')
function Rot($v, $deg) { $r = $deg * [Math]::PI / 180; ,@(($v[0] * [Math]::Cos($r) - $v[1] * [Math]::Sin($r)), ($v[0] * [Math]::Sin($r) + $v[1] * [Math]::Cos($r))) }
function Add2($a, $b) { ,@(($a[0] + $b[0]), ($a[1] + $b[1])) }
function Local($p) { ,@((($p.T[0] - $p.J[0]) * $p.U[0]), (($p.T[1] - $p.J[1]) * $p.U[1])) }
$poses = [ordered]@{}; $cur = $null
foreach ($l in [IO.File]::ReadAllLines($Opp, [Text.Encoding]::UTF8)) {
  if ($l -match '^\[sub_resource .*id="(pose_[^"]+)"') { $cur = @{ arm = 0.0; sword = 0.0; lean = 0.0; sh = @(0, 0); art = 'arm' }; $poses[$Matches[1]] = $cur; continue }
  if ($l -match '^\[') { $cur = $null; continue }
  if ($cur -eq $null) { continue }
  if ($l -match '^arm_deg = (.*)') { $cur.arm = [double]::Parse($Matches[1], $inv) } elseif ($l -match '^sword_deg = (.*)') { $cur.sword = [double]::Parse($Matches[1], $inv) }
  elseif ($l -match '^lean_deg = (.*)') { $cur.lean = [double]::Parse($Matches[1], $inv) } elseif ($l -match '^shoulder = (.*)') { $cur.sh = V202 $Matches[1] } elseif ($l -match '^arm_art = &"(\w+)"') { $cur.art = $Matches[1] }
}
function Tip($a, $p, $close, $grow = 1.0) {
  $sh = Add2 $a.shoulder $p.sh
  if ($p.art -ne 'arm' -and $a.arms[$p.art]) { $g = $a.arms[$p.art]; $lay = @($g.layers | Where-Object { $_.T })[0]; $v = Rot (Rot (Local $lay) $g.rot) $p.arm }
  else { $s = $a.parts.sword; $v = Add2 (Add2 $a.hand_at $a.sword_at) (Rot (Local $s) ($p.sword - $p.arm - $p.lean)); $v = Rot $v $p.arm }
  $v = Rot (Add2 $sh $v) $p.lean
  $k = 0.85; $ay = 446.4; if ($close) { $k = 1.1; $ay = 476.4 }; $k *= $grow
  ,@((640 + $k * $v[0]), ($ay + $k * $v[1]))
}
$attacks = New-Object Collections.ArrayList; $cur = $null
foreach ($l in [IO.File]::ReadAllLines($Opp, [Text.Encoding]::UTF8)) {
  if ($l -match '^\[sub_resource .*id="([^"]+)"') { $cur = @{ id = $Matches[1]; chain = $false; dir = 0; name = ''; tell = ''; strike = ''; hold = 0.0; time = 0.0 }; [void]$attacks.Add($cur); continue }
  if ($l -match '^\[') { $cur = $null; continue }
  if ($cur -eq $null) { continue }
  if ($l -match '^attack_name = "(.*)"') { $cur.name = $Matches[1] } elseif ($l -match '^direction = (\d+)') { $cur.dir = [int]$Matches[1] } elseif ($l -match '^chain = ') { $cur.chain = $true }
  elseif ($l -match '^tell_pose = SubResource\("([^"]+)"\)') { $cur.tell = $Matches[1] } elseif ($l -match '^strike_pose = SubResource\("([^"]+)"\)') { $cur.strike = $Matches[1] }
  elseif ($l -match '^hold_arm_deg = (.*)') { $cur.hold = [double]::Parse($Matches[1], $inv) } elseif ($l -match '^tell_time = (.*)') { $cur.time = [double]::Parse($Matches[1], $inv) }
}
function Pick($id) { @($attacks | Where-Object { $_.id -eq $id })[0] }
$pick = @{ thrust = (Pick 'attack_thrust'); cutl = (Pick 'attack_cut_left'); cutr = (Pick 'attack_cut_right'); big = (Pick 'attack_big_cut'); double = (Pick 'attack_double_thrust')
  p = @($attacks | Where-Object { $_.tell -eq 'pose_p_tell' -and -not $_.chain -and $_.dir -eq 1 })[0]; q = @($attacks | Where-Object { $_.tell -eq 'pose_q_tell' -and $_.dir -eq 1 })[0]; bow = @($attacks | Where-Object { $_.tell -eq 'pose_bow_tell' })[0]; qmid = @($attacks | Where-Object { $_.tell -eq 'pose_sweep_lr_mid' })[0] }
function Held($atk, $pr, $close) {
  $base = $poses[$atk.tell]; $dur = $atk.time; if ($close) { $dur *= 0.8 }
  $tin = 0.2; $he = [Math]::Max(1.0 - [Math]::Min(0.2 * $dur, 0.18 - 0.03) / $dur, $tin)
  $k = ($pr - $tin) / ($he - $tin); $e = if ($k -lt 0.5) { 2 * $k * $k } else { 1 - 2 * (1 - $k) * (1 - $k) }
  $c = @{ arm = $base.arm + ($atk.hold - $base.arm) * $e; sword = $base.sword; lean = $base.lean; sh = $base.sh; art = $base.art }; $c
}
$rows = [ordered]@{ idle = 'pose_idle'; stagger = 'pose_stagger'; thrust = 'thrust'; cutl = 'cutl'; cutr = 'cutr'; big = 'big'; double = 'double'; p = 'p'; q = 'q'; bow = 'bow'; thrust_strike = 'pose_thrust_strike'; thrust_rec = 'pose_thrust_strike'; qmid = 'qmid' }
# last TELL frame: the view grows by APPROACH_SCALE (0.05) toward the strike
function Grow($n) { if ($n -eq 'qmid' -or $n -eq 'thrust_strike') { 1.05 } else { 1.0 } }
function ProbePose($n, $close) {
  if ($n -ne 'thrust_strike' -and $rows[$n] -like 'pose_*') { return $poses[$rows[$n]] }
  if ($n -eq 'qmid' -or $n -eq 'thrust_strike') { $atk = $pick[$(if ($n -eq 'qmid') { 'qmid' } else { 'thrust' })]; $s = $poses[$atk.strike]; return @{ arm = $s.arm; sword = $s.sword; lean = $s.lean; sh = $s.sh; art = $poses[$atk.tell].art } }
  Held $pick[$n] $P $close
}
$known = @{}
if ($Meta) {
  # meta.json of probe_v0.gd, or a text file with "pos,<pose>-<dist>,...,tip=x/y" lines (work0-v0.md)
  if ($Meta.EndsWith('.json')) { $m = Get-Content $Meta -Raw | ConvertFrom-Json; foreach ($q in $m.PSObject.Properties) { $known[$q.Name] = @([double]$q.Value.tip[0], [double]$q.Value.tip[1]) } }
  else { foreach ($l in [IO.File]::ReadAllLines($Meta, [Text.Encoding]::UTF8)) { if ($l -match '^pos,([a-z_]+-[a-z]+),.*tip=(-?[\d.]+)/(-?[\d.]+)') { $known[$Matches[1]] = @([double]::Parse($Matches[2], $inv), [double]::Parse($Matches[3], $inv)) } } }
}
foreach ($file in @($Art, $Art2) | Where-Object { $_ }) {
  $a = Read-Art202 $file $Repo
  "## $([IO.Path]::GetFileName($file))"
  foreach ($n in $poses.Keys) { $e = Tip $a $poses[$n] $false; $c = Tip $a $poses[$n] $true; "reach,$n,engage=$(F202 $e[0])/$(F202 $e[1]),close=$(F202 $c[0])/$(F202 $c[1])" }
  foreach ($n in $rows.Keys) { $e = Tip $a (ProbePose $n $false) $false (Grow $n); $c = Tip $a (ProbePose $n $true) $true (Grow $n); "reach35,$n,engage=$(F202 $e[0])/$(F202 $e[1]),close=$(F202 $c[0])/$(F202 $c[1])" }
  if ($Meta) {
    $worst = 0.0; $at = ''; $count = 0
    foreach ($n in $rows.Keys) { foreach ($d in 'engage', 'close') { $mm = $known["$n-$d"]; if (-not $mm) { continue }; $count++; $t = Tip $a (ProbePose $n ($d -eq 'close')) ($d -eq 'close') (Grow $n)
        $err = [Math]::Sqrt([Math]::Pow($t[0] - $mm[0], 2) + [Math]::Pow($t[1] - $mm[1], 2)); if ($err -gt $worst) { $worst = $err; $at = "$n-$d" }; if ($err -gt 1) { "meta-diff,$n-$d,mine=$(F202 $t[0])/$(F202 $t[1]),probe=$($mm[0])/$($mm[1])" } } }
    "selfcheck,meta n=$count worst=$(F202 $worst 2)px $at"
  }
}
