# facetouch.ps1 - G05 (decision 7362): touch up only the face strokes (eyes, brows, mouth) of a client picture or an opponent head.
# Erase = for every pixel of the area, copy (never blend) the colour of the nearest skin-class pixel in the same row outside the area (tie -> left).
# New strokes (Dots, Arcs) are drawn on a 4x transparent layer, reduced to coverage, and composited as bytes. Stamp fits a generated 1024x1536 picture onto the face of -Src.
# final.png is a byte copy of -Src (32bppArgb LockBits); only pixels inside the allow boxes computed from the overlay are ever written. The boxes are printed in report.txt as allow=x0,y0,x1,y1;...
# Overlay (.psd1) keys, all optional: EraseRects 'x0,y0,x1,y1;..' (inclusive) - EraseCircles 'cx,cy,r;..' - Dots 'cx,cy,r;..' - Arcs 'ax,ay,cx,cy,bx,by,width;..' (quadratic bezier a->b, control c)
#   LineColor '#RRGGBB' (needed by Dots, Arcs, Stamp) - Stamp @{ Src='<repo-relative or absolute png>'; Rects='x0,y0,x1,y1;..'; FaceHint='x0,y0,x1,y1' (search window for the face skin blob, 450 space; default whole picture); Crop='x0,y0,x1,y1' (inclusive, in the generated picture; cut first, expected scale = W / cropped width) }
# -Verify -Base -Img -Allow [-Line -Fill -Shade] [-Protect 'x0,y0,x1,y1;..'] prints key=value lines: outside_changed inside_changed foreign_color allow_hits=other:n,protect:m
# The repository is never written: -Out must be outside it. ASCII only. Same input -> same bytes.
param(
  [string]$Src = '',
  [string]$Overlay = '',
  [string]$Out = '',
  [switch]$Verify,
  [string]$Base = '',
  [string]$Img = '',
  [string]$Allow = '',
  [string]$Line = '',
  [string]$Fill = '',
  [string]$Shade = '',
  [string]$Protect = ''
)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot 'paths.ps1')
Add-Type -AssemblyName System.Drawing
$IC = [Globalization.CultureInfo]::InvariantCulture

if (-not ('BraviFaceTouch' -as [type])) {
Add-Type -ReferencedAssemblies System.Drawing -TypeDefinition @'
using System; using System.Drawing; using System.Drawing.Drawing2D; using System.Drawing.Imaging; using System.Collections.Generic; using System.Runtime.InteropServices; using System.Text;
public static class BraviFaceTouch {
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
  static double Luma(byte r, byte g, byte bl) { return 0.2126 * r + 0.7152 * g + 0.0722 * bl; }
  // skin class: opaque, light, warm (r >= g >= b, r - b >= 40); bytes are b, g, r, a
  static bool Skin(byte[] p, int i) { byte B = p[i], G = p[i + 1], R = p[i + 2], A = p[i + 3]; return A >= 250 && Luma(R, G, B) >= 130 && R >= G && G >= B && R - B >= 40; }
  public static bool IsSkin(byte[] p, int i) { return Skin(p, i); }
  static int Clamp(int v, int lo, int hi) { return v < lo ? lo : (v > hi ? hi : v); }
  static void MarkRect(bool[] m, int W, int H, int x0, int y0, int x1, int y1) {
    x0 = Clamp(x0, 0, W - 1); x1 = Clamp(x1, 0, W - 1); y0 = Clamp(y0, 0, H - 1); y1 = Clamp(y1, 0, H - 1);
    for (int y = y0; y <= y1; y++) for (int x = x0; x <= x1; x++) m[y * W + x] = true; }
  // largest 8-connected skin-class blob inside win (x0,y0,x1,y1): bbox, median colour (r, g, b), area
  public static double[] FaceBlob(byte[] p, int W, int H, int[] win) {
    int wx0 = Clamp(win[0], 0, W - 1), wy0 = Clamp(win[1], 0, H - 1), wx1 = Clamp(win[2], 0, W - 1), wy1 = Clamp(win[3], 0, H - 1);
    var seen = new bool[W * H]; int bestArea = 0; List<int> best = null;
    for (int y = wy0; y <= wy1; y++) for (int x = wx0; x <= wx1; x++) {
      int k0 = y * W + x; if (seen[k0] || !Skin(p, k0 * 4)) continue;
      var lst = new List<int>(); var st = new Stack<int>(); st.Push(k0); seen[k0] = true;
      while (st.Count > 0) { int k = st.Pop(); lst.Add(k); int cx = k % W, cy = k / W;
        for (int dy = -1; dy <= 1; dy++) for (int dx = -1; dx <= 1; dx++) { int nx = cx + dx, ny = cy + dy; if (nx < wx0 || nx > wx1 || ny < wy0 || ny > wy1) continue; int j = ny * W + nx; if (seen[j] || !Skin(p, j * 4)) continue; seen[j] = true; st.Push(j); } }
      if (lst.Count > bestArea) { bestArea = lst.Count; best = lst; } }
    if (best == null) throw new Exception("no skin blob in window " + wx0 + "," + wy0 + "," + wx1 + "," + wy1);
    int x0 = W, y0 = H, x1 = -1, y1 = -1; var rr = new List<int>(); var gg = new List<int>(); var bb = new List<int>();
    foreach (int k in best) { int x = k % W, y = k / W; if (x < x0) x0 = x; if (x > x1) x1 = x; if (y < y0) y0 = y; if (y > y1) y1 = y; bb.Add(p[k * 4]); gg.Add(p[k * 4 + 1]); rr.Add(p[k * 4 + 2]); }
    rr.Sort(); gg.Sort(); bb.Sort(); int h = best.Count / 2;
    return new double[] { x0, y0, x1, y1, rr[h], gg[h], bb[h], best.Count }; }
  static void Blend(byte[] o, int i, double r, double g, double b, double al) {
    if (al <= 0) return; double ca = o[i + 3] / 255.0; double oa = al + ca * (1 - al); if (oa <= 0) return;
    o[i + 2] = (byte)Math.Round((r * al + o[i + 2] * ca * (1 - al)) / oa);
    o[i + 1] = (byte)Math.Round((g * al + o[i + 1] * ca * (1 - al)) / oa);
    o[i] = (byte)Math.Round((b * al + o[i] * ca * (1 - al)) / oa);
    o[i + 3] = (byte)Math.Round(oa * 255); }
  // returns the final bytes; allowOut gets the allow boxes, info gets report lines
  public static byte[] Touch(byte[] src, int W, int H, int[] erRects, double[] erCirc, double[] dots, double[] arcs, double[] line, Bitmap gen, int[] stRects, int[] hint, List<int[]> allowOut, StringBuilder info) {
    var o = (byte[])src.Clone(); var m = new bool[W * H]; var allow = new bool[W * H];
    for (int r = 0; r + 3 < erRects.Length; r += 4) { MarkRect(m, W, H, erRects[r], erRects[r + 1], erRects[r + 2], erRects[r + 3]); MarkRect(allow, W, H, erRects[r], erRects[r + 1], erRects[r + 2], erRects[r + 3]); allowOut.Add(new int[] { erRects[r], erRects[r + 1], erRects[r + 2], erRects[r + 3] }); }
    for (int r = 0; r + 3 < stRects.Length; r += 4) { MarkRect(m, W, H, stRects[r], stRects[r + 1], stRects[r + 2], stRects[r + 3]); MarkRect(allow, W, H, stRects[r], stRects[r + 1], stRects[r + 2], stRects[r + 3]); allowOut.Add(new int[] { stRects[r], stRects[r + 1], stRects[r + 2], stRects[r + 3] }); }
    for (int c = 0; c + 2 < erCirc.Length; c += 3) {
      double cx = erCirc[c], cy = erCirc[c + 1], rad = erCirc[c + 2];
      int bx0 = (int)Math.Floor(cx - rad), by0 = (int)Math.Floor(cy - rad), bx1 = (int)Math.Floor(cx + rad), by1 = (int)Math.Floor(cy + rad);
      for (int y = Clamp(by0, 0, H - 1); y <= Clamp(by1, 0, H - 1); y++) for (int x = Clamp(bx0, 0, W - 1); x <= Clamp(bx1, 0, W - 1); x++) { double dx = x + 0.5 - cx, dy = y + 0.5 - cy; if (dx * dx + dy * dy <= rad * rad) m[y * W + x] = true; }
      MarkRect(allow, W, H, bx0, by0, bx1, by1); allowOut.Add(new int[] { bx0, by0, bx1, by1 }); }
    // stroke boxes (+4 px margin)
    var strokes = new List<double[]>(); // kind 0 dot: cx,cy,r ; kind 1 arc: ax,ay,cx,cy,bx,by,w
    for (int d = 0; d + 2 < dots.Length; d += 3) {
      int bx0 = (int)Math.Floor(dots[d] - dots[d + 2]) - 4, by0 = (int)Math.Floor(dots[d + 1] - dots[d + 2]) - 4, bx1 = (int)Math.Floor(dots[d] + dots[d + 2]) + 4, by1 = (int)Math.Floor(dots[d + 1] + dots[d + 2]) + 4;
      bx0 = Clamp(bx0, 0, W - 1); by0 = Clamp(by0, 0, H - 1); bx1 = Clamp(bx1, 0, W - 1); by1 = Clamp(by1, 0, H - 1);
      MarkRect(allow, W, H, bx0, by0, bx1, by1); allowOut.Add(new int[] { bx0, by0, bx1, by1 }); }
    for (int a = 0; a + 6 < arcs.Length; a += 7) {
      double mnx = Math.Min(arcs[a], Math.Min(arcs[a + 2], arcs[a + 4])), mxx = Math.Max(arcs[a], Math.Max(arcs[a + 2], arcs[a + 4]));
      double mny = Math.Min(arcs[a + 1], Math.Min(arcs[a + 3], arcs[a + 5])), mxy = Math.Max(arcs[a + 1], Math.Max(arcs[a + 3], arcs[a + 5])); double hw = arcs[a + 6] / 2;
      int bx0 = Clamp((int)Math.Floor(mnx - hw) - 4, 0, W - 1), by0 = Clamp((int)Math.Floor(mny - hw) - 4, 0, H - 1), bx1 = Clamp((int)Math.Floor(mxx + hw) + 4, 0, W - 1), by1 = Clamp((int)Math.Floor(mxy + hw) + 4, 0, H - 1);
      MarkRect(allow, W, H, bx0, by0, bx1, by1); allowOut.Add(new int[] { bx0, by0, bx1, by1 }); }
    // erase: copy the nearest skin-class pixel of the same row outside the area (tie -> left)
    for (int y = 0; y < H; y++) for (int x = 0; x < W; x++) {
      if (!m[y * W + x]) continue; int found = -1;
      for (int k = 1; k < W && found < 0; k++) {
        int xl = x - k, xr = x + k;
        if (xl >= 0 && !m[y * W + xl] && Skin(src, (y * W + xl) * 4)) { found = xl; break; }
        if (xr < W && !m[y * W + xr] && Skin(src, (y * W + xr) * 4)) { found = xr; break; } }
      if (found < 0) continue; int s = (y * W + found) * 4, t = (y * W + x) * 4;
      o[t] = src[s]; o[t + 1] = src[s + 1]; o[t + 2] = src[s + 2]; o[t + 3] = src[s + 3]; }
    // new strokes
    if ((dots.Length >= 3 || arcs.Length >= 7) && line != null) {
      int S = 4; var layer = new Bitmap(W * S, H * S, PixelFormat.Format32bppArgb); layer.SetResolution(96, 96);
      using (var g = Graphics.FromImage(layer)) {
        g.Clear(Color.Transparent); g.SmoothingMode = SmoothingMode.AntiAlias; g.PixelOffsetMode = PixelOffsetMode.HighQuality;
        using (var br = new SolidBrush(Color.White)) for (int d = 0; d + 2 < dots.Length; d += 3) { float r = (float)dots[d + 2]; g.FillEllipse(br, (float)(dots[d] - r) * S, (float)(dots[d + 1] - r) * S, 2 * r * S, 2 * r * S); }
        for (int a = 0; a + 6 < arcs.Length; a += 7) {
          double ax = arcs[a], ay = arcs[a + 1], cx = arcs[a + 2], cy = arcs[a + 3], bx = arcs[a + 4], by = arcs[a + 5];
          using (var pen = new Pen(Color.White, (float)(arcs[a + 6] * S))) { pen.StartCap = LineCap.Round; pen.EndCap = LineCap.Round; pen.LineJoin = LineJoin.Round;
            g.DrawBezier(pen, (float)(ax * S), (float)(ay * S), (float)((ax + 2.0 / 3 * (cx - ax)) * S), (float)((ay + 2.0 / 3 * (cy - ay)) * S), (float)((bx + 2.0 / 3 * (cx - bx)) * S), (float)((by + 2.0 / 3 * (cy - by)) * S), (float)(bx * S), (float)(by * S)); } } }
      var lp = Bytes(layer); layer.Dispose(); int LW = W * S;
      for (int y = 0; y < H; y++) for (int x = 0; x < W; x++) { if (!allow[y * W + x]) continue; int sum = 0;
        for (int sy = 0; sy < S; sy++) for (int sx = 0; sx < S; sx++) sum += lp[((y * S + sy) * LW + x * S + sx) * 4 + 3];
        if (sum == 0) continue; Blend(o, (y * W + x) * 4, line[0], line[1], line[2], sum / (16.0 * 255)); } }
    // stamp: fit the generated picture to this one by the face skin blob
    if (gen != null && stRects.Length >= 4) {
      if (line == null) throw new Exception("Stamp needs LineColor");
      int GW = gen.Width, GH = gen.Height; var gp = Bytes(gen);
      var fc = FaceBlob(src, W, H, hint);
      int[] ghint = new int[] { (int)Math.Floor(hint[0] * (double)GW / W), (int)Math.Floor(hint[1] * (double)GH / H), (int)Math.Ceiling(hint[2] * (double)GW / W), (int)Math.Ceiling(hint[3] * (double)GH / H) };
      var fg = FaceBlob(gp, GW, GH, ghint);
      double cw = fc[2] - fc[0] + 1, ch = fc[3] - fc[1] + 1, gw = fg[2] - fg[0] + 1, gh = fg[3] - fg[1] + 1;
      double sxr = cw / gw, syr = ch / gh, scale = (sxr + syr) / 2; double asp = Math.Abs((cw / ch) - (gw / gh)) / (gw / gh);
      double ccx = (fc[0] + fc[2] + 1) / 2, ccy = (fc[1] + fc[3] + 1) / 2, gcx = (fg[0] + fg[2] + 1) / 2, gcy = (fg[1] + fg[3] + 1) / 2;
      double scaleRel = scale / ((double)W / GW);
      bool warn = Math.Abs(scaleRel - 1) > 0.15 || asp > 0.08;
      info.AppendLine("face_cur=" + fc[0] + "," + fc[1] + "," + fc[2] + "," + fc[3]);
      info.AppendLine("face_gen=" + fg[0] + "," + fg[1] + "," + fg[2] + "," + fg[3]);
      info.AppendLine(string.Format(System.Globalization.CultureInfo.InvariantCulture, "scale={0:F4} scale_x={1:F4} scale_y={2:F4} aspect_diff={3:F4}", scale, sxr, syr, asp));
      info.AppendLine(string.Format(System.Globalization.CultureInfo.InvariantCulture, "scale_rel={0:F4}", scaleRel));
      info.AppendLine(warn ? "ALIGN=WARN" : "ALIGN=OK");
      var sc = new Bitmap(W, H, PixelFormat.Format32bppArgb); sc.SetResolution(96, 96);
      using (var g = Graphics.FromImage(sc)) { g.Clear(Color.Transparent); g.InterpolationMode = InterpolationMode.HighQualityBicubic; g.PixelOffsetMode = PixelOffsetMode.Half; g.SmoothingMode = SmoothingMode.None;
        using (var ia = new ImageAttributes()) { ia.SetWrapMode(WrapMode.TileFlipXY);
          g.DrawImage(gen, new Rectangle((int)Math.Round(ccx - scale * gcx), (int)Math.Round(ccy - scale * gcy), (int)Math.Round(scale * GW), (int)Math.Round(scale * GH)), 0, 0, GW, GH, GraphicsUnit.Pixel, ia); } }
      var scp = Bytes(sc); sc.Dispose();
      double sr = fg[4], sg = fg[5], sb = fg[6]; double ar = line[0] - sr, ag = line[1] - sg, ab = line[2] - sb; double len2 = ar * ar + ag * ag + ab * ab;
      info.AppendLine(string.Format(System.Globalization.CultureInfo.InvariantCulture, "gen_skin={0:F0},{1:F0},{2:F0}", sr, sg, sb));
      for (int r = 0; r + 3 < stRects.Length; r += 4) for (int y = Clamp(stRects[r + 1], 0, H - 1); y <= Clamp(stRects[r + 3], 0, H - 1); y++) for (int x = Clamp(stRects[r], 0, W - 1); x <= Clamp(stRects[r + 2], 0, W - 1); x++) {
        int i = (y * W + x) * 4; double ga = scp[i + 3] / 255.0; if (ga <= 0) continue;
        double t = len2 <= 0 ? 0 : ((scp[i + 2] - sr) * ar + (scp[i + 1] - sg) * ag + (scp[i] - sb) * ab) / len2;
        double al = (t - 0.35) / 0.65; if (al < 0) al = 0; if (al > 1) al = 1; al *= ga; Blend(o, i, line[0], line[1], line[2], al); } }
    return o; }
  const double ColorTol = 12; // max channel distance to the line-fill / line-shade segments (G05 task 0: 98% of face-interior pixels fall within 12)
  static double SegDist(double[] p, double[] a, double[] b) {
    double dx = b[0] - a[0], dy = b[1] - a[1], dz = b[2] - a[2]; double l2 = dx * dx + dy * dy + dz * dz;
    double t = l2 <= 0 ? 0 : ((p[0] - a[0]) * dx + (p[1] - a[1]) * dy + (p[2] - a[2]) * dz) / l2; if (t < 0) t = 0; if (t > 1) t = 1;
    return Math.Max(Math.Abs(p[0] - (a[0] + t * dx)), Math.Max(Math.Abs(p[1] - (a[1] + t * dy)), Math.Abs(p[2] - (a[2] + t * dz)))); }
  public static string Verify(byte[] a, byte[] b, int W, int H, int[] allowRects, double[] line, double[] fill, double[] shade, int[] prot) {
    var al = new bool[W * H]; for (int r = 0; r + 3 < allowRects.Length; r += 4) MarkRect(al, W, H, allowRects[r], allowRects[r + 1], allowRects[r + 2], allowRects[r + 3]);
    var pr = new bool[W * H]; for (int r = 0; r + 3 < prot.Length; r += 4) MarkRect(pr, W, H, prot[r], prot[r + 1], prot[r + 2], prot[r + 3]);
    long outside = 0, inside = 0, foreign = 0, other = 0, protHit = 0;
    for (int k = 0; k < W * H; k++) { int i = k * 4;
      bool ch = a[i] != b[i] || a[i + 1] != b[i + 1] || a[i + 2] != b[i + 2] || a[i + 3] != b[i + 3];
      if (ch) { if (al[k]) inside++; else outside++;
        if (line != null && fill != null && shade != null) { var px = new double[] { b[i + 2], b[i + 1], b[i] };
          if (SegDist(px, line, fill) > ColorTol && SegDist(px, line, shade) > ColorTol) foreign++; } }
      if (al[k]) { bool ok = Skin(a, i); if (!ok && line != null && fill != null && shade != null) { var pa = new double[] { a[i + 2], a[i + 1], a[i] }; ok = SegDist(pa, line, fill) <= ColorTol || SegDist(pa, line, shade) <= ColorTol; }
        if (!ok) other++; if (pr[k]) protHit++; } }
    return "outside_changed=" + outside + "\ninside_changed=" + inside + "\nforeign_color=" + foreign + "\nallow_hits=other:" + other + ",protect:" + protHit; }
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
  $h = $h.TrimStart('#'); if ($h.Length -ne 6) { throw "bad colour: $h" }
  return [double[]]@([Convert]::ToInt32($h.Substring(0, 2), 16), [Convert]::ToInt32($h.Substring(2, 2), 16), [Convert]::ToInt32($h.Substring(4, 2), 16))
}
function Resolve-Repo([string]$p) { if ([IO.Path]::IsPathRooted($p)) { return $p } return (Join-Path $BraviRepo $p) }

if ($Verify) {
  if (-not $Base -or -not $Img -or -not $Allow) { throw '-Verify needs -Base -Img -Allow' }
  $a = [BraviFaceTouch]::LoadArgb((Resolve-Repo $Base)); $b = [BraviFaceTouch]::LoadArgb((Resolve-Repo $Img))
  if ($a.Width -ne $b.Width -or $a.Height -ne $b.Height) { throw 'size differs' }
  $res = [BraviFaceTouch]::Verify([BraviFaceTouch]::Bytes($a), [BraviFaceTouch]::Bytes($b), $a.Width, $a.Height, (Get-Ints $Allow), (Get-Rgb $Line), (Get-Rgb $Fill), (Get-Rgb $Shade), (Get-Ints $Protect))
  Write-Output $res
  return
}

if (-not $Src -or -not $Out) { throw '-Src and -Out are required' }
$OutFull = [IO.Path]::GetFullPath($Out).TrimEnd('\')
if ($OutFull -ieq $BraviRepo -or $OutFull.StartsWith($BraviRepo + '\', [StringComparison]::OrdinalIgnoreCase)) { throw "-Out must be outside the repository: $OutFull" }
New-Item -ItemType Directory -Force -Path $OutFull | Out-Null

$ov = @{}
if ($Overlay) { $ov = Import-PowerShellDataFile -Path (Resolve-Repo $Overlay) }
function Get-Key($k) { if ($ov.ContainsKey($k)) { return [string]$ov[$k] } return '' }

$bmp = [BraviFaceTouch]::LoadArgb((Resolve-Repo $Src)); $W = $bmp.Width; $H = $bmp.Height
$px = [BraviFaceTouch]::Bytes($bmp)
$erRects = Get-Ints (Get-Key 'EraseRects'); $erCirc = Get-Nums (Get-Key 'EraseCircles')
$dots = Get-Nums (Get-Key 'Dots'); $arcs = Get-Nums (Get-Key 'Arcs'); $lineRgb = Get-Rgb (Get-Key 'LineColor')
if (($dots.Length -gt 0 -or $arcs.Length -gt 0) -and $null -eq $lineRgb) { throw 'Dots / Arcs need LineColor' }
$gen = $null; $stRects = [int[]]@(); $hint = [int[]]@(0, 0, ($W - 1), ($H - 1))
if ($ov.ContainsKey('Stamp')) {
  $st = $ov['Stamp']; $gen = [BraviFaceTouch]::LoadArgb((Resolve-Repo ([string]$st['Src']))); $stRects = Get-Ints ([string]$st['Rects'])
  if ($st.ContainsKey('FaceHint')) { $hint = Get-Ints ([string]$st['FaceHint']) }
  if ($st.ContainsKey('Crop')) {
    # G06 (decision 7375): cut the generated picture to this box first; expected scale then becomes W / cropped width.
    $cr = Get-Ints ([string]$st['Crop'])
    if ($cr.Length -ne 4 -or $cr[0] -lt 0 -or $cr[1] -lt 0 -or $cr[2] -ge $gen.Width -or $cr[3] -ge $gen.Height -or $cr[2] -le $cr[0] -or $cr[3] -le $cr[1]) { throw 'Stamp Crop must be x0,y0,x1,y1 inside the generated picture' }
    $rect = New-Object System.Drawing.Rectangle($cr[0], $cr[1], ($cr[2] - $cr[0] + 1), ($cr[3] - $cr[1] + 1))
    $cropped = $gen.Clone($rect, [System.Drawing.Imaging.PixelFormat]::Format32bppArgb); $cropped.SetResolution(96, 96)
    $gen.Dispose(); $gen = $cropped
  }
}
$allowList = New-Object 'System.Collections.Generic.List[int[]]'; $info = New-Object System.Text.StringBuilder
$o = [BraviFaceTouch]::Touch($px, $W, $H, $erRects, $erCirc, $dots, $arcs, $lineRgb, $gen, $stRects, $hint, $allowList, $info)
$final = [BraviFaceTouch]::FromBytes($o, $W, $H)
$final.Save((Join-Path $OutFull 'final.png'), [Drawing.Imaging.ImageFormat]::Png)
$allowStr = ($allowList | ForEach-Object { '{0},{1},{2},{3}' -f $_[0], $_[1], $_[2], $_[3] }) -join ';'
$rep = "src=$Src`r`nsize=$W,$H`r`nallow=$allowStr`r`n" + $info.ToString()
Set-Content -Path (Join-Path $OutFull 'report.txt') -Value $rep -Encoding ASCII
Write-Output $rep
