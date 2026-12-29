# Godot-free stand-in for probe_v0.gd: composes the cut pieces at the tell poses into the probe's class masks + meta.json, so measure-v0.ps1 reads them unchanged.
# A class mask is the union of that class's sprites (the probe draws other classes fully transparent). Sampling = bilinear alpha >= 0.5.
# @stage / comp colours: comp is written, bury (@stage) is NOT recomposed (copied from -Keep, ignore those lines).
param([string]$Repo = 'C:\godot\bravi-arttools', [string]$Art = "$env:TEMP\bravi-style\202b\s0\gemma_art_sketch.json", [string]$Out = "$env:TEMP\bravi-style\202b\s0\composed",
  [string]$Keep = "$env:TEMP\bravi-style\202b\s0\probe", [string]$Opp = "$Repo\data\opponents\opponent_19.tres", [double]$BowHead = [double]::NaN, [string[]]$Only = @(), [switch]$Color, [double]$PArm = [double]::NaN)
. (Join-Path $PSScriptRoot 'lib202b.ps1')
Add-Type -ReferencedAssemblies System.Drawing -TypeDefinition @'
using System; using System.Drawing; using System.Drawing.Imaging; using System.Runtime.InteropServices;
public class Cmp {
  // m = {a,b,c,d,e,f}: screen = (a*tx + c*ty + e, b*tx + d*ty + f), tx/ty in texels
  public static void Draw(bool[] mask, int[] comp, int col, int W, int H, byte[] D, double[] m) {
    double det = m[0]*m[3] - m[2]*m[1];
    double x0 = 1e9, y0 = 1e9, x1 = -1e9, y1 = -1e9;
    foreach (var c in new double[][] { new double[]{0,0}, new double[]{W,0}, new double[]{0,H}, new double[]{W,H} }) {
      double x = m[0]*c[0] + m[2]*c[1] + m[4], y = m[1]*c[0] + m[3]*c[1] + m[5]; x0 = Math.Min(x0,x); x1 = Math.Max(x1,x); y0 = Math.Min(y0,y); y1 = Math.Max(y1,y); }
    for (int y = Math.Max(0,(int)y0); y <= Math.Min(719,(int)y1+1); y++) for (int x = Math.Max(0,(int)x0); x <= Math.Min(1279,(int)x1+1); x++) {
      double px = x + 0.5 - m[4], py = y + 0.5 - m[5];
      double tx = (m[3]*px - m[2]*py) / det, ty = (-m[1]*px + m[0]*py) / det;
      if (tx < 0 || ty < 0 || tx >= W || ty >= H) continue;
      double u = tx - 0.5, v = ty - 0.5; int i = (int)Math.Floor(u), j = (int)Math.Floor(v); double fu = u - i, fv = v - j;
      double a = A(W,H,D,i,j)*(1-fu)*(1-fv) + A(W,H,D,i+1,j)*fu*(1-fv) + A(W,H,D,i,j+1)*(1-fu)*fv + A(W,H,D,i+1,j+1)*fu*fv;
      if (a >= 127.5) { mask[y*1280+x] = true; if (comp != null) comp[y*1280+x] = col; }
    }
  }
  static double A(int W, int H, byte[] D, int i, int j) { i = Math.Max(0, Math.Min(W-1, i)); j = Math.Max(0, Math.Min(H-1, j)); return D[(j*W+i)*4+3]; }
  public static void SaveMask(bool[] m, string path) { var c = new int[m.Length]; for (int i = 0; i < m.Length; i++) c[i] = m[i] ? unchecked((int)0xFFFFFFFF) : unchecked((int)0xFF000000); Save(c, path); }
  public static void Save(int[] c, string path) { var b = new Bitmap(1280, 720, PixelFormat.Format32bppArgb); var d = b.LockBits(new Rectangle(0,0,1280,720), ImageLockMode.WriteOnly, PixelFormat.Format32bppArgb);
    Marshal.Copy(c, 0, d.Scan0, c.Length); b.UnlockBits(d); b.Save(path, ImageFormat.Png); b.Dispose(); }
}
'@
New-Item -ItemType Directory -Force $Out | Out-Null
$a = Read-Art202 $Art $Repo
$poses = @{}; $cur = $null; $atk = New-Object Collections.ArrayList
foreach ($l in [IO.File]::ReadAllLines($Opp, [Text.Encoding]::UTF8)) {
  if ($l -match '^\[sub_resource .*id="(pose_[^"]+)"') { $cur = @{ arm = 0.0; sword = 0.0; lean = 0.0; head = 0.0; sh = @(0, 0); art = 'arm' }; $poses[$Matches[1]] = $cur; continue }
  if ($l -match '^\[sub_resource .*id="([^"]+)"') { $cur = @{ id = $Matches[1]; chain = $false; dir = 0; name = ''; tell = ''; strike = ''; hold = 0.0; time = 0.0 }; [void]$atk.Add($cur); continue }
  if ($l -match '^\[') { $cur = $null; continue }
  if ($cur -eq $null) { continue }
  if ($l -match '^(arm|sword|lean|head)_deg = (.*)') { $cur[$Matches[1]] = [double]::Parse($Matches[2], $inv) } elseif ($l -match '^shoulder = (.*)') { $cur.sh = V202 $Matches[1] } elseif ($l -match '^arm_art = &"(\w+)"') { $cur.art = $Matches[1] }
  elseif ($l -match '^attack_name = "(.*)"') { $cur.name = $Matches[1] } elseif ($l -match '^direction = (\d+)') { $cur.dir = [int]$Matches[1] } elseif ($l -match '^chain = ') { $cur.chain = $true }
  elseif ($l -match '^tell_pose = SubResource\("([^"]+)"\)') { $cur.tell = $Matches[1] } elseif ($l -match '^strike_pose = SubResource\("([^"]+)"\)') { $cur.strike = $Matches[1] }
  elseif ($l -match '^hold_arm_deg = (.*)') { $cur.hold = [double]::Parse($Matches[1], $inv) } elseif ($l -match '^tell_time = (.*)') { $cur.time = [double]::Parse($Matches[1], $inv) }
}
if (-not [double]::IsNaN($BowHead)) { $poses['pose_bow_tell'].head = $BowHead }
# 자세 후보: P 예비의 팔 각(hold는 지금 데이터처럼 +8)
if (-not [double]::IsNaN($PArm)) { $poses["pose_p_tell"].arm = $PArm; foreach ($x in $atk) { if ($x.tell -eq "pose_p_tell") { $x.hold = $PArm + 8 } } }
function Pick($id) { @($atk | Where-Object { $_.id -eq $id })[0] }
$pick = @{ thrust = (Pick 'attack_thrust'); cutl = (Pick 'attack_cut_left'); cutr = (Pick 'attack_cut_right'); big = (Pick 'attack_big_cut'); double = (Pick 'attack_double_thrust')
  p = @($atk | Where-Object { $_.tell -eq 'pose_p_tell' -and -not $_.chain -and $_.dir -eq 1 })[0]; q = @($atk | Where-Object { $_.tell -eq 'pose_q_tell' -and $_.dir -eq 1 })[0]; bow = @($atk | Where-Object { $_.tell -eq 'pose_bow_tell' })[0]; qmid = @($atk | Where-Object { $_.tell -eq 'pose_sweep_lr_mid' })[0] }
function PoseOf($n, $close) {
  if ($n -eq 'idle') { return $poses['pose_idle'] }; if ($n -eq 'stagger') { return $poses['pose_stagger'] }
  if ($n -eq 'thrust_rec') { $s = $poses['pose_thrust_strike']; return $s }
  if ($n -eq 'qmid' -or $n -eq 'thrust_strike') { $x = $pick[$(if ($n -eq 'qmid') { 'qmid' } else { 'thrust' })]; $s = $poses[$x.strike].Clone(); $s.art = $poses[$x.tell].art; return $s }
  $x = $pick[$n]; $base = $poses[$x.tell]; $dur = $x.time; if ($close) { $dur *= 0.8 }
  $tin = 0.2; $he = [Math]::Max(1.0 - [Math]::Min(0.2 * $dur, 0.15) / $dur, $tin)
  $k = (0.35 - $tin) / ($he - $tin); $e = if ($k -lt 0.5) { 2 * $k * $k } else { 1 - 2 * (1 - $k) * (1 - $k) }
  $c = $base.Clone(); $c.arm = $base.arm + ($x.hold - $base.arm) * $e; $c
}
# affine helpers: {a,b,c,d,e,f}
function Mul($m, $n) { ,[double[]]@(($m[0]*$n[0] + $m[2]*$n[1]), ($m[1]*$n[0] + $m[3]*$n[1]), ($m[0]*$n[2] + $m[2]*$n[3]), ($m[1]*$n[2] + $m[3]*$n[3]), ($m[0]*$n[4] + $m[2]*$n[5] + $m[4]), ($m[1]*$n[4] + $m[3]*$n[5] + $m[5])) }
function Tr2($x, $y) { ,[double[]]@(1, 0, 0, 1, $x, $y) }
function Ro2($d) { $r = $d * [Math]::PI / 180; ,[double[]]@([Math]::Cos($r), [Math]::Sin($r), (-[Math]::Sin($r)), [Math]::Cos($r), 0, 0) }
function Pt($m, $x, $y) { ,@([Math]::Round($m[0]*$x + $m[2]*$y + $m[4], 2), [Math]::Round($m[1]*$x + $m[3]*$y + $m[5], 2)) }
$cache = @{}
function Img($f) { if (-not $cache[$f]) { $cache[$f] = [P202]::Load($f) }; $cache[$f] }
$COL = @{ head = 0xFFFF0000; torso = 0xFF00FF00; legs = 0xFF0000FF; sleeve = 0xFFFFFF00; fist = 0xFFFF00FF; sword = 0xFF00FFFF; blade = 0xFFFFFFFF }
function Get-Kind($f) { $n = [IO.Path]::GetFileName($f); if ($n -like '*_blade.png') { 'blade' } elseif ($n -like '*sword.png') { 'sword' } elseif ($n -like '*_fist.png' -or $n -eq 'hand.png') { 'fist' } else { 'sleeve' } }
$probeMeta = Get-Content "$Keep\meta.json" -Raw | ConvertFrom-Json
$meta = [ordered]@{}
$names = 'idle', 'stagger', 'thrust', 'cutl', 'cutr', 'big', 'double', 'p', 'q', 'bow', 'thrust_strike', 'qmid', 'thrust_rec'; if ($Only) { $names = $Only }
foreach ($n in $names) {
  foreach ($d in 'engage', 'close') {
    $close = $d -eq 'close'; $ps = PoseOf $n $close
    $k = 0.85; $ay = 446.4; if ($close) { $k = 1.1; $ay = 476.4 }; if ($n -eq 'thrust_strike' -or $n -eq 'qmid') { $k *= 1.05 }
    $root = [double[]]@($k, 0, 0, $k, 640, $ay)
    $torso = Mul $root (Ro2 $ps.lean)
    $head = Mul (Mul $torso (Tr2 $a.neck[0] $a.neck[1])) (Ro2 $ps.head)
    $arm = Mul (Mul $torso (Tr2 ($a.shoulder[0] + $ps.sh[0]) ($a.shoulder[1] + $ps.sh[1]))) (Ro2 $ps.arm)
    $draw = New-Object Collections.ArrayList
    $sprite = { param($m, $p) $s = Mul $m ([double[]]@($p.U[0], 0, 0, $p.U[1], (-$p.J[0] * $p.U[0]), (-$p.J[1] * $p.U[1]))); ,$s }
    [void]$draw.Add(@('legs', $a.parts.legs, (& $sprite $root $a.parts.legs)))
    [void]$draw.Add(@('torso', $a.parts.torso, (& $sprite $torso $a.parts.torso)))
    [void]$draw.Add(@('head', $a.parts.head, (& $sprite $head $a.parts.head)))
    $tip = $null
    if ($ps.art -ne 'arm') {
      $g = $a.arms[$ps.art]; $gm = Mul $arm (Ro2 $g.rot)
      foreach ($l in $g.layers) { [void]$draw.Add(@((Get-Kind $l.File), $l, (& $sprite $gm $l))); if ($l.T -and -not $tip) { $tip = Pt $gm (($l.T[0] - $l.J[0]) * $l.U[0]) (($l.T[1] - $l.J[1]) * $l.U[1]) } }
      $hand = Mul $arm (Tr2 $a.hand_at[0] $a.hand_at[1])
    } else {
      [void]$draw.Add(@('sleeve', $a.parts.arm, (& $sprite $arm $a.parts.arm)))
      $hand = Mul $arm (Tr2 $a.hand_at[0] $a.hand_at[1])
      $sw = Mul (Mul $hand (Tr2 $a.sword_at[0] $a.sword_at[1])) (Ro2 ($ps.sword - $ps.arm - $ps.lean))
      $s = $a.parts.sword
      [void]$draw.Add(@('sword', $s, (& $sprite $sw $s)))
      [void]$draw.Add(@('fist', $a.parts.hand, (& $sprite $hand $a.parts.hand)))
      $tip = Pt $sw (($s.T[0] - $s.J[0]) * $s.U[0]) (($s.T[1] - $s.J[1]) * $s.U[1])
    }
    $name = "$n-$d"; $comp = New-Object int[] 921600; for ($i = 0; $i -lt 921600; $i++) { $comp[$i] = -16777216 }
    $masks = @{}; foreach ($c in $COL.Keys) { $masks[$c] = New-Object bool[] 921600 }
    foreach ($it in $draw) { $im = Img $it[1].File; [Cmp]::Draw($masks[$it[0]], $comp, [int]$COL[$it[0]], $im.W, $im.H, $im.D, $it[2]) }
    foreach ($c in $COL.Keys) { [Cmp]::SaveMask($masks[$c], "$Out\$name.$c.png") }
    [Cmp]::Save($comp, "$Out\$name.comp.png")
    if ($Color) {
      $bm = New-Object Drawing.Bitmap(1280, 720); $gx = [Drawing.Graphics]::FromImage($bm); $gx.InterpolationMode = 'HighQualityBicubic'; $gx.PixelOffsetMode = 'HighQuality'; $gx.SmoothingMode = 'AntiAlias'
      $bg = New-Object Drawing.Bitmap("$Repo\assets\art\stages\piazza.png"); $gx.DrawImage($bg, (New-Object Drawing.Rectangle(0, 0, 1280, 720))); $bg.Dispose()
      foreach ($it in $draw) { $pb = New-Object Drawing.Bitmap($it[1].File); $mx = New-Object Drawing.Drawing2D.Matrix([single]$it[2][0], [single]$it[2][1], [single]$it[2][2], [single]$it[2][3], [single]$it[2][4], [single]$it[2][5]); $gx.Transform = $mx; $gx.DrawImage($pb, (New-Object Drawing.Rectangle(0, 0, $pb.Width, $pb.Height))); $pb.Dispose() }
      $gx.Dispose(); $bm.Save("$Out\$name#color.png"); $bm.Dispose()
    }
    $mid = { param($it) $p = Img $it[1].File; Pt $it[2] ($p.W / 2.0) ($p.H / 2.0) }
    $meta[$name] = [ordered]@{ scale = $k; art = $ps.art; tip = $tip; neck = (Pt $head 0 0); shoulder = (Pt $arm 0 0); head_pt = (& $mid $draw[2]); torso_pt = (& $mid $draw[1]); legs_pt = (& $mid $draw[0]); rings = $probeMeta.$name.rings; band = $probeMeta.$name.band; arm_deg = $ps.arm; head_deg = $ps.head }
    if ($name -eq 'cutl-engage') {
      $p = Img $a.parts.sword.File; $m = $draw[$draw.Count - 2][2]; $lines = New-Object Collections.Generic.List[string]
      for ($j = 0; $j -lt $p.H; $j++) { for ($i = 0; $i -lt $p.W; $i++) { if ($p.Op($j * $p.W + $i)) { $q = Pt $m ($i + 0.5) ($j + 0.5); $lines.Add("$i,$j,$([int][Math]::Floor($q[0])),$([int][Math]::Floor($q[1]))") } } }
      [IO.File]::WriteAllText("$Out\sword_texels.csv", ($lines -join "`n"))
    }
  }
}
[IO.File]::WriteAllText("$Out\meta.json", ($meta | ConvertTo-Json -Depth 6), (New-Object Text.UTF8Encoding($false)))
if (-not $Only) { Copy-Item "$Keep\*@*.png" $Out -Force }
"composed $($meta.Count) -> $Out"
