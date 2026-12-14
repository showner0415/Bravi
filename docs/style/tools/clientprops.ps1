# clientprops.ps1 - plan 101b (decision 8079): add props / recolor to a client picture (450x675) writing only inside a zone.
# final.png starts as a byte copy of -Src (32bppArgb LockBits). Output alpha == source alpha for EVERY pixel; compositing touches RGB only; pixels with source alpha 0 are never written.
# Write mask = Zone minus Protect (computed before any write; pixels outside it keep their source bytes by construction). Zone and Protect overlapping is an error.
# Order: Recolor -> Shapes. Shapes are drawn on a 4x transparent layer, reduced to coverage, composited as bytes (same scheme as facetouch.ps1 Arcs); the Behind mask hides them.
# Spec (.psd1) keys: Zone 'x0,y0,x1,y1;..' (inclusive, required) - Protect 'x0,y0,x1,y1;..' - LineColor '#RRGGBB' (default colour of Line shapes)
#   Recolor (one hashtable or an array of them, applied in order) @{ Poly='x,y;x,y;..'; From='hex,hex'; To='hex,hex'; Thr=0.08; Thr2=0.105 }  (colour-delta shift as recolor-zanobi.ps1, only pixels whose centre is inside Poly)
#   Behind  (one hashtable or an array; masks are OR-ed) @{ Poly='x,y;..'; Classes='hex,..'; Tol=12; Grow=0 }  (pixels of the SOURCE inside Poly within Tol (max channel) of a class colour, grown by Grow px: shapes are not drawn there)
#   Shapes  @( @{ Kind='Poly'|'Ellipse'|'Line'; Pts='x,y;..' (Ellipse: 'x0,y0,x1,y1'); Fill='#hex'; Line='#hex'; Width=1 }, .. )  drawn in order
#   Paste is NOT implemented yet (generation route only; added later).
# Outputs in -Out: final.png, report.txt (zone= recolor_px= shape_px= written_box= outside_zone_changed= protect_changed= alpha_changed=).
# -Verify -Base <png> -Img <png> [-Spec <.psd1>] prints key=value lines: outside_zone_changed protect_changed alpha_changed rederive=same|diff (zone values and rederive need -Spec; else na).
# The repository is never written: -Out must be outside it. ASCII only. Same input -> same bytes.
param(
  [string]$Src = '',
  [string]$Spec = '',
  [string]$Out = '',
  [switch]$Verify,
  [string]$Base = '',
  [string]$Img = ''
)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot 'paths.ps1')
Add-Type -AssemblyName System.Drawing
$IC = [Globalization.CultureInfo]::InvariantCulture

if (-not ('BraviClientProps' -as [type])) {
Add-Type -ReferencedAssemblies System.Drawing -TypeDefinition @'
using System; using System.Drawing; using System.Drawing.Drawing2D; using System.Drawing.Imaging; using System.Collections.Generic; using System.Runtime.InteropServices; using System.Text;
public class BraviCpRecolor { public double[] Poly; public int[] From; public int[] To; public double Thr = 0.08; public double Thr2 = 0.105; }
public class BraviCpBehind { public double[] Poly; public int[] Cls; public int Tol = 12; public double Grow = 0; }
public class BraviCpShape { public string Kind; public double[] Pts; public double[] Fill; public double[] Line; public double Width; }
public static class BraviClientProps {
  public static Bitmap LoadArgb(string p) {
    using (var b0 = new Bitmap(p)) { var b = b0.Clone(new Rectangle(0, 0, b0.Width, b0.Height), PixelFormat.Format32bppArgb); b.SetResolution(96, 96); return b; } }
  public static byte[] Bytes(Bitmap b) {
    var d = b.LockBits(new Rectangle(0, 0, b.Width, b.Height), ImageLockMode.ReadOnly, PixelFormat.Format32bppArgb);
    var px = new byte[b.Width * b.Height * 4];
    for (int y = 0; y < b.Height; y++) Marshal.Copy(IntPtr.Add(d.Scan0, y * d.Stride), px, y * b.Width * 4, b.Width * 4);
    b.UnlockBits(d); return px; }
  public static Bitmap FromBytes(byte[] o, int W, int H) {
    var res = new Bitmap(W, H, PixelFormat.Format32bppArgb); res.SetResolution(96, 96);
    var d = res.LockBits(new Rectangle(0, 0, W, H), ImageLockMode.WriteOnly, PixelFormat.Format32bppArgb);
    for (int y = 0; y < H; y++) Marshal.Copy(o, y * W * 4, IntPtr.Add(d.Scan0, y * d.Stride), W * 4);
    res.UnlockBits(d); return res; }
  static int Clamp(int v, int lo, int hi) { return v < lo ? lo : (v > hi ? hi : v); }
  static bool[] RectMask(int[] r, int W, int H) {
    var m = new bool[W * H];
    for (int i = 0; i + 3 < r.Length; i += 4) {
      int x0 = Clamp(r[i], 0, W - 1), y0 = Clamp(r[i + 1], 0, H - 1), x1 = Clamp(r[i + 2], 0, W - 1), y1 = Clamp(r[i + 3], 0, H - 1);
      for (int y = y0; y <= y1; y++) for (int x = x0; x <= x1; x++) m[y * W + x] = true; }
    return m; }
  // even-odd fill, pixel centre; poly = x0,y0,x1,y1,..
  static bool[] PolyMask(double[] poly, int W, int H) {
    var m = new bool[W * H]; int n = poly.Length / 2; if (n < 3) throw new Exception("Poly needs at least 3 points");
    for (int y = 0; y < H; y++) { double py = y + 0.5;
      for (int x = 0; x < W; x++) { double px = x + 0.5; bool inside = false;
        for (int i = 0, j = n - 1; i < n; j = i++) { double xi = poly[i * 2], yi = poly[i * 2 + 1], xj = poly[j * 2], yj = poly[j * 2 + 1];
          if ((yi > py) != (yj > py) && px < (xj - xi) * (py - yi) / (yj - yi) + xi) inside = !inside; }
        m[y * W + x] = inside; } }
    return m; }
  static void Pass(byte[] o, bool[] wm, bool[] hide, bool[] touched, int W, int H, double[] col, Action<Graphics, int> draw) {
    int S = 4; byte[] lp;
    using (var layer = new Bitmap(W * S, H * S, PixelFormat.Format32bppArgb)) {
      layer.SetResolution(96, 96);
      using (var g = Graphics.FromImage(layer)) { g.Clear(Color.Transparent); g.SmoothingMode = SmoothingMode.AntiAlias; g.PixelOffsetMode = PixelOffsetMode.HighQuality; draw(g, S); }
      lp = Bytes(layer); }
    int LW = W * S;
    for (int y = 0; y < H; y++) for (int x = 0; x < W; x++) { int k = y * W + x; if (!wm[k] || hide[k]) continue; int sum = 0;
      for (int sy = 0; sy < S; sy++) for (int sx = 0; sx < S; sx++) sum += lp[((y * S + sy) * LW + x * S + sx) * 4 + 3];
      if (sum == 0) continue; double al = sum / (16.0 * 255); int i = k * 4;
      o[i + 2] = (byte)Math.Round(col[0] * al + o[i + 2] * (1 - al));
      o[i + 1] = (byte)Math.Round(col[1] * al + o[i + 1] * (1 - al));
      o[i] = (byte)Math.Round(col[2] * al + o[i] * (1 - al));
      touched[k] = true; } }
  static PointF[] Pts(double[] p, int S) { var r = new PointF[p.Length / 2]; for (int i = 0; i < r.Length; i++) r[i] = new PointF((float)(p[i * 2] * S), (float)(p[i * 2 + 1] * S)); return r; }
  // returns final bytes; info gets report lines (zone, recolor_px, shape_px, written_box)
  public static byte[] Run(byte[] src, int W, int H, int[] zone, int[] prot, List<BraviCpRecolor> rcs, List<BraviCpBehind> bhs, List<BraviCpShape> shapes, StringBuilder info) {
    var zm = RectMask(zone, W, H); var pm = RectMask(prot, W, H); var wm = new bool[W * H];
    for (int k = 0; k < W * H; k++) { if (zm[k] && pm[k]) throw new Exception("Zone and Protect overlap at " + (k % W) + "," + (k / W)); wm[k] = zm[k] && src[k * 4 + 3] > 0; }
    var o = (byte[])src.Clone(); int recPx = 0;
    foreach (var rc in rcs) {
      var rcPoly = rc.Poly; var rcFrom = rc.From; var rcTo = rc.To; double thr = rc.Thr, thr2 = rc.Thr2;
      if (rcFrom.Length == 0 || rcFrom.Length != rcTo.Length) throw new Exception("Recolor From / To must be equal-length colour lists");
      var inP = PolyMask(rcPoly, W, H); int nc = rcFrom.Length / 3;
      for (int k = 0; k < W * H; k++) { if (!wm[k] || !inP[k]) continue; int i = k * 4; int b = o[i], g = o[i + 1], rr = o[i + 2]; int best = -1; double bd2 = thr2 * thr2 * 65025.0;
        for (int c = 0; c < nc; c++) { double d = (rr - rcFrom[c * 3]) * (rr - rcFrom[c * 3]) + (g - rcFrom[c * 3 + 1]) * (g - rcFrom[c * 3 + 1]) + (b - rcFrom[c * 3 + 2]) * (b - rcFrom[c * 3 + 2]); if (d <= bd2) { bd2 = d; best = c; } }
        if (best < 0) continue; double dd = Math.Sqrt(bd2) / 255.0; double wt = dd <= thr ? 1.0 : (thr2 - dd) / (thr2 - thr);
        int dr = (int)Math.Round(wt * (rcTo[best * 3] - rcFrom[best * 3])), dg = (int)Math.Round(wt * (rcTo[best * 3 + 1] - rcFrom[best * 3 + 1])), db = (int)Math.Round(wt * (rcTo[best * 3 + 2] - rcFrom[best * 3 + 2]));
        byte nr = (byte)Math.Max(0, Math.Min(255, rr + dr)), ng = (byte)Math.Max(0, Math.Min(255, g + dg)), nb = (byte)Math.Max(0, Math.Min(255, b + db));
        if (nr != o[i + 2] || ng != o[i + 1] || nb != o[i]) recPx++;
        o[i + 2] = nr; o[i + 1] = ng; o[i] = nb; } }
    var hide = new bool[W * H];
    foreach (var bh in bhs) {
      var bhPoly = bh.Poly; var bhCls = bh.Cls; int bhTol = bh.Tol; double bhGrow = bh.Grow;
      var inB = PolyMask(bhPoly, W, H); int nc = bhCls.Length / 3; int gr = (int)Math.Ceiling(bhGrow);
      for (int k = 0; k < W * H; k++) { if (!inB[k] || src[k * 4 + 3] == 0) continue; int i = k * 4; bool hit = false;
        for (int c = 0; c < nc && !hit; c++) hit = Math.Abs(src[i + 2] - bhCls[c * 3]) <= bhTol && Math.Abs(src[i + 1] - bhCls[c * 3 + 1]) <= bhTol && Math.Abs(src[i] - bhCls[c * 3 + 2]) <= bhTol;
        if (!hit) continue; int cx = k % W, cy = k / W;
        for (int dy = -gr; dy <= gr; dy++) for (int dx = -gr; dx <= gr; dx++) { if (dx * dx + dy * dy > bhGrow * bhGrow) continue; int nx = cx + dx, ny = cy + dy; if (nx < 0 || ny < 0 || nx >= W || ny >= H) continue; hide[ny * W + nx] = true; } } }
    var touched = new bool[W * H];
    foreach (var sh in shapes) {
      var s = sh; double wdt = s.Width > 0 ? s.Width : 1.0;
      if (s.Kind == "Poly") {
        if (s.Pts.Length < 6) throw new Exception("Poly shape needs at least 3 points");
        if (s.Fill != null) Pass(o, wm, hide, touched, W, H, s.Fill, (g, S) => { using (var br = new SolidBrush(Color.White)) g.FillPolygon(br, Pts(s.Pts, S)); });
        if (s.Line != null) Pass(o, wm, hide, touched, W, H, s.Line, (g, S) => { using (var pen = new Pen(Color.White, (float)(wdt * S))) { pen.LineJoin = LineJoin.Round; g.DrawPolygon(pen, Pts(s.Pts, S)); } });
      } else if (s.Kind == "Ellipse") {
        if (s.Pts.Length != 4) throw new Exception("Ellipse shape Pts must be x0,y0,x1,y1");
        if (s.Fill != null) Pass(o, wm, hide, touched, W, H, s.Fill, (g, S) => { using (var br = new SolidBrush(Color.White)) g.FillEllipse(br, (float)(s.Pts[0] * S), (float)(s.Pts[1] * S), (float)((s.Pts[2] - s.Pts[0]) * S), (float)((s.Pts[3] - s.Pts[1]) * S)); });
        if (s.Line != null) Pass(o, wm, hide, touched, W, H, s.Line, (g, S) => { using (var pen = new Pen(Color.White, (float)(wdt * S))) g.DrawEllipse(pen, (float)(s.Pts[0] * S), (float)(s.Pts[1] * S), (float)((s.Pts[2] - s.Pts[0]) * S), (float)((s.Pts[3] - s.Pts[1]) * S)); });
      } else if (s.Kind == "Line") {
        if (s.Pts.Length < 4) throw new Exception("Line shape needs at least 2 points");
        if (s.Line == null) throw new Exception("Line shape needs a Line colour (or Spec LineColor)");
        Pass(o, wm, hide, touched, W, H, s.Line, (g, S) => { using (var pen = new Pen(Color.White, (float)(wdt * S))) { pen.StartCap = LineCap.Round; pen.EndCap = LineCap.Round; pen.LineJoin = LineJoin.Round; g.DrawLines(pen, Pts(s.Pts, S)); } });
      } else throw new Exception("unknown shape Kind: " + s.Kind); }
    int shapePx = 0; int bx0 = W, by0 = H, bx1 = -1, by1 = -1;
    for (int k = 0; k < W * H; k++) { if (touched[k]) shapePx++; int i = k * 4;
      if (o[i] != src[i] || o[i + 1] != src[i + 1] || o[i + 2] != src[i + 2]) { int x = k % W, y = k / W; if (x < bx0) bx0 = x; if (x > bx1) bx1 = x; if (y < by0) by0 = y; if (y > by1) by1 = y; } }
    int zc = 0; for (int k = 0; k < W * H; k++) if (wm[k]) zc++;
    info.AppendLine("zone=" + zc);
    info.AppendLine("recolor_px=" + recPx);
    info.AppendLine("shape_px=" + shapePx);
    info.AppendLine("written_box=" + (bx1 < 0 ? "none" : bx0 + "," + by0 + "," + bx1 + "," + by1));
    return o; }
  // counts: outside_zone (changed pixel not in Zone), protect (changed pixel in Protect), alpha (alpha differs)
  public static long[] Metrics(byte[] a, byte[] b, int W, int H, int[] zone, int[] prot) {
    var zm = RectMask(zone, W, H); var pm = RectMask(prot, W, H); long outside = 0, pr = 0, al = 0;
    for (int k = 0; k < W * H; k++) { int i = k * 4;
      bool ch = a[i] != b[i] || a[i + 1] != b[i + 1] || a[i + 2] != b[i + 2] || a[i + 3] != b[i + 3];
      if (ch && !zm[k]) outside++; if (ch && pm[k]) pr++; if (a[i + 3] != b[i + 3]) al++; }
    return new long[] { outside, pr, al }; }
  public static long AlphaDiff(byte[] a, byte[] b, int W, int H) { long n = 0; for (int k = 0; k < W * H; k++) if (a[k * 4 + 3] != b[k * 4 + 3]) n++; return n; }
}
'@
}

function Get-Nums([string]$s) {
  if (-not $s) { return ,@() }
  $o = New-Object System.Collections.Generic.List[double]
  foreach ($grp in ($s -split ';')) { if ($grp.Trim() -eq '') { continue }; foreach ($t in ($grp -split ',')) { $o.Add([double]::Parse($t.Trim(), $IC)) } }
  return ,$o.ToArray()
}
function Get-Ints([string]$s) { $d = Get-Nums $s; $r = New-Object System.Collections.Generic.List[int]; foreach ($v in $d) { $r.Add([int][Math]::Round($v)) }; return ,$r.ToArray() }
function Get-Rgb([string]$h) {
  if (-not $h) { return $null }
  $h = $h.Trim().TrimStart('#'); if ($h.Length -ne 6) { throw "bad colour: $h" }
  return [double[]]@([Convert]::ToInt32($h.Substring(0, 2), 16), [Convert]::ToInt32($h.Substring(2, 2), 16), [Convert]::ToInt32($h.Substring(4, 2), 16))
}
function Get-HexList([string]$s) {
  $r = New-Object System.Collections.Generic.List[int]
  foreach ($t in ($s -split ',')) { if ($t.Trim() -eq '') { continue }; foreach ($v in (Get-Rgb $t)) { $r.Add([int]$v) } }
  return ,$r.ToArray()
}
function Resolve-Repo([string]$p) { if ([IO.Path]::IsPathRooted($p)) { return $p } return (Join-Path $BraviRepo $p) }
function Test-Keys($h, [string[]]$allowed, [string]$what) { foreach ($k in $h.Keys) { if ($allowed -notcontains $k) { throw "unknown $what key: $k" } } }

function Read-Spec([string]$path) {
  $ov = Import-PowerShellDataFile -Path (Resolve-Repo $path)
  Test-Keys $ov @('Zone', 'Protect', 'Recolor', 'Behind', 'Shapes', 'LineColor') 'Spec'
  # Paste (generation route) is added later by plan 101b C1c; keeping it out of the key list makes it an error now.
  $zone = Get-Ints ([string]$ov['Zone']); if ($zone.Length -lt 4) { throw 'Spec needs Zone' }
  $prot = Get-Ints ([string]$ov['Protect'])
  $line = Get-Rgb ([string]$ov['LineColor'])
  $s = @{ Zone = $zone; Protect = $prot }
  $shapes = New-Object 'System.Collections.Generic.List[BraviCpShape]'
  $rcs = New-Object 'System.Collections.Generic.List[BraviCpRecolor]'
  $bhs = New-Object 'System.Collections.Generic.List[BraviCpBehind]'
  if ($ov.ContainsKey('Recolor')) {
    $rl = $ov['Recolor']; if ($rl -is [hashtable]) { $rl = @($rl) }
    foreach ($r in $rl) {
      Test-Keys $r @('Poly', 'From', 'To', 'Thr', 'Thr2') 'Recolor'
      $o = New-Object BraviCpRecolor
      $o.Poly = Get-Nums ([string]$r['Poly']); $o.From = Get-HexList ([string]$r['From']); $o.To = Get-HexList ([string]$r['To'])
      if ($r.ContainsKey('Thr')) { $o.Thr = [double]$r['Thr'] }; if ($r.ContainsKey('Thr2')) { $o.Thr2 = [double]$r['Thr2'] }
      if ($o.Thr2 -le $o.Thr) { throw 'Recolor Thr2 must be greater than Thr' }
      $rcs.Add($o)
    }
  }
  if ($ov.ContainsKey('Behind')) {
    $bl = $ov['Behind']; if ($bl -is [hashtable]) { $bl = @($bl) }
    foreach ($b in $bl) {
      Test-Keys $b @('Poly', 'Classes', 'Tol', 'Grow') 'Behind'
      $o = New-Object BraviCpBehind
      $o.Poly = Get-Nums ([string]$b['Poly']); $o.Cls = Get-HexList ([string]$b['Classes'])
      if ($b.ContainsKey('Tol')) { $o.Tol = [int]$b['Tol'] }; if ($b.ContainsKey('Grow')) { $o.Grow = [double]$b['Grow'] }
      $bhs.Add($o)
    }
  }
  $s['Rcs'] = $rcs; $s['Bhs'] = $bhs
  if ($ov.ContainsKey('Shapes')) {
    $list = $ov['Shapes']; if ($list -is [hashtable]) { $list = @($list) }
    foreach ($sp in $list) {
      Test-Keys $sp @('Kind', 'Pts', 'Fill', 'Line', 'Width') 'Shape'
      $sh = New-Object BraviCpShape; $sh.Kind = [string]$sp['Kind']; $sh.Pts = Get-Nums ([string]$sp['Pts'])
      $sh.Fill = Get-Rgb ([string]$sp['Fill']); $sh.Line = Get-Rgb ([string]$sp['Line'])
      if ($sh.Kind -eq 'Line' -and $null -eq $sh.Line) { $sh.Line = $line }
      if ($sp.ContainsKey('Width')) { $sh.Width = [double]$sp['Width'] } else { $sh.Width = 1.0 }
      $shapes.Add($sh)
    }
  }
  $s['Shapes'] = $shapes
  return $s
}
function Invoke-Spec([byte[]]$px, [int]$W, [int]$H, $s, $info) {
  return [BraviClientProps]::Run($px, $W, $H, $s.Zone, $s.Protect, $s.Rcs, $s.Bhs, $s.Shapes, $info)
}

if ($Verify) {
  if (-not $Base -or -not $Img) { throw '-Verify needs -Base -Img' }
  $a = [BraviClientProps]::LoadArgb((Resolve-Repo $Base)); $b = [BraviClientProps]::LoadArgb((Resolve-Repo $Img))
  if ($a.Width -ne $b.Width -or $a.Height -ne $b.Height) { throw 'size differs' }
  $W = $a.Width; $H = $a.Height; $pa = [BraviClientProps]::Bytes($a); $pb = [BraviClientProps]::Bytes($b)
  if ($Spec) {
    $s = Read-Spec $Spec
    $m = [BraviClientProps]::Metrics($pa, $pb, $W, $H, $s.Zone, $s.Protect)
    $again = Invoke-Spec $pa $W $H $s (New-Object System.Text.StringBuilder)
    $same = $true; for ($i = 0; $i -lt $pb.Length; $i++) { if ($again[$i] -ne $pb[$i]) { $same = $false; break } }
    Write-Output ('outside_zone_changed=' + $m[0]); Write-Output ('protect_changed=' + $m[1]); Write-Output ('alpha_changed=' + $m[2])
    Write-Output ('rederive=' + $(if ($same) { 'same' } else { 'diff' }))
  } else {
    Write-Output 'outside_zone_changed=na'; Write-Output 'protect_changed=na'
    Write-Output ('alpha_changed=' + [BraviClientProps]::AlphaDiff($pa, $pb, $W, $H)); Write-Output 'rederive=na'
  }
  return
}

if (-not $Src -or -not $Spec -or -not $Out) { throw '-Src, -Spec and -Out are required' }
$OutFull = [IO.Path]::GetFullPath($Out).TrimEnd('\')
if ($OutFull -ieq $BraviRepo -or $OutFull.StartsWith($BraviRepo + '\', [StringComparison]::OrdinalIgnoreCase)) { throw "-Out must be outside the repository: $OutFull" }
$bmp = [BraviClientProps]::LoadArgb((Resolve-Repo $Src)); $W = $bmp.Width; $H = $bmp.Height
$px = [BraviClientProps]::Bytes($bmp)
$s = Read-Spec $Spec
$info = New-Object System.Text.StringBuilder
$o = Invoke-Spec $px $W $H $s $info
$m = [BraviClientProps]::Metrics($px, $o, $W, $H, $s.Zone, $s.Protect)
New-Item -ItemType Directory -Force -Path $OutFull | Out-Null
$final = [BraviClientProps]::FromBytes($o, $W, $H)
$final.Save((Join-Path $OutFull 'final.png'), [Drawing.Imaging.ImageFormat]::Png)
$rep = "src=$Src`r`nsize=$W,$H`r`n" + $info.ToString() + "outside_zone_changed=$($m[0])`r`nprotect_changed=$($m[1])`r`nalpha_changed=$($m[2])`r`n"
Set-Content -Path (Join-Path $OutFull 'report.txt') -Value $rep -Encoding ASCII
Write-Output $rep
