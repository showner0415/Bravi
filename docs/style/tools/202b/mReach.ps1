# plan 202b check (4): where the blade tip lands on screen for every pose of the opponent, from data only (no Godot). Same transforms as opponent_view.
# Static poses only: tell/swing motion on top of a pose is not modelled (V0 probe at tell progress 0.35 differs by up to 13.6px, q tell); give allow rectangles that margin.
# powershell -File mReach.ps1 -Art <art.tres|sketch.json> [-Art2 <...>] [-Meta <probe meta.json>  (self check: tip of V0)]
param([string]$Repo = 'C:\godot\bravi-arttools', [string]$Art = "$Repo\data\opponents\serafina_art.tres", [string]$Art2 = '', [string]$Meta = '', [string]$Opp = "$Repo\data\opponents\opponent_19.tres")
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
function Tip($a, $p, $close) {
  $sh = Add2 $a.shoulder $p.sh
  if ($p.art -ne 'arm' -and $a.arms[$p.art]) { $g = $a.arms[$p.art]; $lay = @($g.layers | Where-Object { $_.T })[0]; $v = Rot (Rot (Local $lay) $g.rot) $p.arm }
  else { $s = $a.parts.sword; $v = Add2 (Add2 $a.hand_at $a.sword_at) (Rot (Local $s) ($p.sword - $p.arm - $p.lean)); $v = Rot $v $p.arm }
  $v = Rot (Add2 $sh $v) $p.lean
  $k = 0.85; $ay = 446.4; if ($close) { $k = 1.1; $ay = 476.4 }
  ,@((640 + $k * $v[0]), ($ay + $k * $v[1]))
}
$map = @{ idle = 'pose_idle'; thrust = 'pose_thrust_tell'; cutl = 'pose_cut_left_tell'; cutr = 'pose_cut_right_tell'; big = 'pose_big_cut_tell'; double = 'pose_thrust_tell'; p = 'pose_p_tell'; q = 'pose_q_tell'; bow = 'pose_bow_tell'; qmid = 'pose_sweep_lr_mid'; thrust_rec = 'pose_thrust_strike'; stagger = 'pose_stagger' }
foreach ($file in @($Art, $Art2) | Where-Object { $_ }) {
  $a = Read-Art202 $file $Repo
  "## $([IO.Path]::GetFileName($file))"
  foreach ($n in $poses.Keys) { $e = Tip $a $poses[$n] $false; $c = Tip $a $poses[$n] $true; "reach,$n,engage=$(F202 $e[0])/$(F202 $e[1]),close=$(F202 $c[0])/$(F202 $c[1])" }
  if ($Meta) {
    $m = Get-Content $Meta -Raw | ConvertFrom-Json; $worst = 0.0
    foreach ($k in $map.Keys) { foreach ($d in 'engage', 'close') { $mm = $m."$k-$d"; if (-not $mm) { continue }; $t = Tip $a $poses[$map[$k]] ($d -eq 'close')
        $err = [Math]::Sqrt([Math]::Pow($t[0] - $mm.tip[0], 2) + [Math]::Pow($t[1] - $mm.tip[1], 2)); if ($err -gt $worst) { $worst = $err }; if ($err -gt 1) { "meta-diff,$k-$d,mine=$(F202 $t[0])/$(F202 $t[1]),probe=$($mm.tip[0])/$($mm.tip[1])" } } }
    "selfcheck,meta worst=$(F202 $worst 2)px"
  }
}
