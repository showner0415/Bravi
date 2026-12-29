# plan 202b shared loader and pixel helpers. Dot-source. Reads *_art.tres (text) or the sketch JSON (same shape, absolute PNG paths).
# Pixel rule (plan "new rulers"): opaque = alpha >= 128, dark = Y < 0.22, blobs are 8-connected.
$ErrorActionPreference = 'Stop'
$inv = [Globalization.CultureInfo]::InvariantCulture
Add-Type -AssemblyName System.Drawing
if (-not ('P202' -as [type])) {
Add-Type -ReferencedAssemblies System.Drawing -TypeDefinition @'
using System; using System.Collections.Generic; using System.Drawing; using System.Drawing.Imaging; using System.Runtime.InteropServices;
public class P202 {
  public int W, H; public byte[] D;
  public static P202 Load(string path) { var b = new Bitmap(path); var p = new P202(); p.W = b.Width; p.H = b.Height; p.D = new byte[p.W * p.H * 4];
    var d = b.LockBits(new Rectangle(0, 0, p.W, p.H), ImageLockMode.ReadOnly, PixelFormat.Format32bppArgb);
    for (int y = 0; y < p.H; y++) Marshal.Copy(IntPtr.Add(d.Scan0, y * d.Stride), p.D, y * p.W * 4, p.W * 4); b.UnlockBits(d); b.Dispose(); return p; }
  public bool Op(int i) { return D[i * 4 + 3] >= 128; }
  public double Y(int i) { return (0.2126 * D[i * 4 + 2] + 0.7152 * D[i * 4 + 1] + 0.0722 * D[i * 4]) / 255.0; }
  public bool[] Opaque() { var m = new bool[W * H]; for (int i = 0; i < m.Length; i++) m[i] = Op(i); return m; }
  public bool[] Dark() { var m = new bool[W * H]; for (int i = 0; i < m.Length; i++) m[i] = Op(i) && Y(i) < 0.22; return m; }
  public bool[] Near(int[] cols, double tol) { var m = new bool[W * H]; for (int i = 0; i < m.Length; i++) { if (!Op(i)) continue; foreach (int c in cols) { double r = (D[i*4+2] - (c >> 16)) / 255.0, g = (D[i*4+1] - ((c >> 8) & 255)) / 255.0, b = (D[i*4] - (c & 255)) / 255.0; if (Math.Sqrt(r*r + g*g + b*b) <= tol) { m[i] = true; break; } } } return m; }
  public static int Count(bool[] m) { int n = 0; foreach (var v in m) if (v) n++; return n; }
  // blobs: {area, x0, y0, x1, y1, touchesTransparent(0/1), perimeter(edge count * pi/4), cx, cy, axisDegFromVertical, major, minor}
  public List<double[]> Blobs(bool[] mask, bool four) { var m = (bool[])mask.Clone(); var res = new List<double[]>(); var st = new Stack<int>();
    for (int s = 0; s < m.Length; s++) { if (!m[s]) continue; var pts = new List<int>(); st.Push(s); m[s] = false; bool touch = false; int edges = 0;
      while (st.Count > 0) { int q = st.Pop(); pts.Add(q); int x = q % W, y = q / W;
        for (int dy = -1; dy <= 1; dy++) for (int dx = -1; dx <= 1; dx++) { if (dx == 0 && dy == 0) continue; bool diag = dx != 0 && dy != 0; int nx = x + dx, ny = y + dy;
          if (nx < 0 || ny < 0 || nx >= W || ny >= H) { if (!diag) { touch = true; edges++; } continue; } int n = ny * W + nx;
          if (!diag) { if (!Op(n)) touch = true; if (!mask[n]) edges++; }
          if (m[n] && !(four && diag)) { m[n] = false; st.Push(n); } } }
      double sx = 0, sy = 0; int x0 = W, y0 = H, x1 = 0, y1 = 0; foreach (int q in pts) { int x = q % W, y = q / W; sx += x; sy += y; if (x < x0) x0 = x; if (x > x1) x1 = x; if (y < y0) y0 = y; if (y > y1) y1 = y; }
      double cx = sx / pts.Count, cy = sy / pts.Count, xx = 0, yy = 0, xy = 0; foreach (int q in pts) { double a = q % W - cx, b = q / W - cy; xx += a*a; yy += b*b; xy += a*b; }
      double th = 0.5 * Math.Atan2(2 * xy, xx - yy); double mn = 1e9, mx = -1e9, mn2 = 1e9, mx2 = -1e9; foreach (int q in pts) { double a = q % W - cx, b = q / W - cy; double t = a * Math.Cos(th) + b * Math.Sin(th), u = -a * Math.Sin(th) + b * Math.Cos(th); if (t < mn) mn = t; if (t > mx) mx = t; if (u < mn2) mn2 = u; if (u > mx2) mx2 = u; }
      double fromV = Math.Abs(90 - Math.Abs(th * 180 / Math.PI));
      res.Add(new double[] { pts.Count, x0, y0, x1, y1, touch ? 1 : 0, edges * Math.PI / 4, cx, cy, fromV, mx - mn + 1, mx2 - mn2 + 1 }); }
    res.Sort((a, b) => b[0].CompareTo(a[0])); return res; }
  // transparent regions not connected to the picture border
  public int Holes() { var m = new bool[W * H]; for (int i = 0; i < m.Length; i++) m[i] = !Op(i); int n = 0; foreach (var b in Blobs(m, true)) if (b[1] > 0 && b[2] > 0 && b[3] < W - 1 && b[4] < H - 1) n++; return n; }
}
'@
}
function V202([string]$s) { $m = [regex]::Match($s, 'Vector2i?\(([^,]+),\s*([^)]+)\)'); ,@([double]::Parse($m.Groups[1].Value.Trim(), $inv), [double]::Parse($m.Groups[2].Value.Trim(), $inv)) }
function F202($v, $d = 1) { ([double]$v).ToString("F$d", $inv) }
# returns @{neck; shoulder; hand_at; sword_at; hat_at; parts=@{name=@{File;J;U;T}}; arms=@{key=@{rot; layers=@(@{name;File;J;U;T})}}}
function Read-Art202([string]$path, [string]$repo) {
  if ($path.EndsWith('.json')) {
    $j = [IO.File]::ReadAllText($path, [Text.Encoding]::UTF8) | ConvertFrom-Json
    $art = @{ neck = @($j.neck); shoulder = @($j.shoulder); hand_at = @($j.hand_at); sword_at = @($j.sword_at); hat_at = @($j.hat_at); parts = @{}; arms = @{} }
    $mk = { param($p) @{ name = [IO.Path]::GetFileNameWithoutExtension($p.file); File = $p.file; J = @($p.joint); U = @($p.upp); T = $(if ($p.tip) { @($p.tip) } else { $null }) } }
    foreach ($n in $j.parts.PSObject.Properties.Name) { $art.parts[$n] = & $mk $j.parts.$n }
    foreach ($a in $j.arms) { $art.arms[$a.key] = @{ rot = [double]$a.rotation; layers = @($a.layers | ForEach-Object { & $mk $_ }) } }
    return $art
  }
  $ext = @{}; $sub = @{}; $cur = $null
  foreach ($line in [IO.File]::ReadAllLines($path, [Text.Encoding]::UTF8)) {
    if ($line -match '^\[ext_resource .*path="res://([^"]+)".* id="([^"]+)"') { $ext[$Matches[2]] = $Matches[1]; continue }
    if ($line -match '^\[sub_resource .*id="([^"]+)"') { $cur = @{}; $sub[$Matches[1]] = $cur; continue }
    if ($line -match '^\[resource\]') { $cur = @{}; $sub['_res'] = $cur; continue }
    if ($cur -ne $null -and $line -match '^(\w+) = (.*)$') { $cur[$Matches[1]] = $Matches[2] }
  }
  $res = $sub['_res']
  $part = { param($id) $s = $sub[$id]; $tex = [regex]::Match($s['texture'], '"([^"]+)"').Groups[1].Value
    $J = @(0, 0); if ($s['joint']) { $J = V202 $s['joint'] }; $U = @(1, 1); if ($s['units_per_px']) { $U = V202 $s['units_per_px'] }; $T = $null; if ($s['tip']) { $T = V202 $s['tip'] }
    @{ name = [IO.Path]::GetFileNameWithoutExtension($ext[$tex]); File = (Join-Path $repo $ext[$tex]); J = $J; U = $U; T = $T } }
  $art = @{ neck = @(0, -200); shoulder = @(-65, -180); hand_at = @(0, 105); sword_at = @(0, 15); hat_at = @(0, -104); parts = @{}; arms = @{} }
  foreach ($k in 'neck', 'shoulder', 'hand_at', 'sword_at', 'hat_at') { if ($res[$k]) { $art[$k] = V202 $res[$k] } }
  foreach ($k in 'legs', 'torso', 'head', 'head_oops', 'head_dizzy', 'hat', 'feather', 'arm', 'hand', 'sword') { if ($res[$k]) { $art.parts[$k] = & $part ([regex]::Match($res[$k], '"([^"]+)"').Groups[1].Value) } }
  foreach ($id in $sub.Keys) { $s = $sub[$id]; if (-not $s['key'] -or -not $s['layers']) { continue }
    $rot = 0.0; if ($s['rotation_deg']) { $rot = [double]::Parse($s['rotation_deg'], $inv) }
    $ids = [regex]::Matches($s['layers'], 'SubResource\("([^"]+)"\)') | ForEach-Object { $_.Groups[1].Value }
    $art.arms[[regex]::Match($s['key'], '"([^"]+)"').Groups[1].Value] = @{ rot = $rot; layers = @($ids | ForEach-Object { & $part $_ }) } }
  return $art
}
# opponents 1..18 with their art (gemma = opponent_19 excluded)
function Get-Column([string]$repo) {
  foreach ($f in Get-ChildItem "$repo\data\opponents\opponent_*.tres" | Sort-Object Name) {
    if ($f.BaseName -notmatch '^opponent_\d+$' -or $f.BaseName -eq 'opponent_19') { continue }
    $t = [IO.File]::ReadAllText($f.FullName, [Text.Encoding]::UTF8)
    $art = [regex]::Match($t, 'res://data/opponents/([a-z_]+)_art\.tres').Groups[1].Value
    @{ Id = $f.BaseName.Substring(9); Name = $art; Aim = ($t -match '(?m)^aim_table = '); Art = (Read-Art202 "$repo\data\opponents\${art}_art.tres" $repo) }
  }
}
