param(
  [Parameter(Mandatory)][string]$Sheet,
  [Parameter(Mandatory)][string]$OutTied,
  [Parameter(Mandatory)][string]$OutUntied,
  [int]$Height = 600,
  [int]$Pad = 4,
  [int]$Tol = 28,
  [int]$MinBlob = 3000,
  [switch]$Verify
)
# plan 067 decision 1704: one sheet with two drawings of the same object side by side (left = tied, right = untied) -> two game pictures of the SAME size.
# Steps: wipe the ground (the four borders' median colour, flood from the edges, tolerance 28, one ring more - measure.ps1's cut) -> the two biggest blobs (alpha >= 128, 8-connected)
# -> ONE common box size (the larger width, the larger height of the two blobs), each box centred on its own blob's centre column and starting at its own top row
# -> shrink with premultiplied alpha (fitclient.ps1's way) so the cleared edge keeps no grey rim -> add a transparent margin of -Pad pixels on all four sides.
# -Height counts the margin (picture 592 + 4 + 4 = 600). The margin pixels are (0,0,0,0), the same RGBA as every other transparent pixel of the picture.
# Pixels of the OTHER big blob that fall inside a box are cleared; small loose pieces of the same drawing are kept.
# -Verify: the same arguments again into a temp folder and the SHA-256 of both files must match; the outer -Pad pixel ring of each output must have alpha 0 (max 0), the four
# corners alpha 0, the two sizes equal, the opaque height of the two within 2%. The files in -OutTied / -OutUntied are only read in -Verify.
# Output lines (ASCII): cutpair,blobs,... cutpair,tied,... cutpair,untied,... ; verify,... then PASS or FAIL. Absolute paths only.
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Drawing
if (-not ('CutPairTool' -as [type])) {
Add-Type -ReferencedAssemblies System.Drawing -TypeDefinition @'
using System; using System.Drawing; using System.Drawing.Imaging; using System.Collections.Generic; using System.Runtime.InteropServices;
public static class CutPairTool {
  public static int W, H, St;
  public static byte[] Px;
  public static void Load(string p) {
    var b0 = new Bitmap(p); var b = new Bitmap(b0.Width, b0.Height, PixelFormat.Format32bppArgb);
    using (var g = Graphics.FromImage(b)) g.DrawImage(b0, 0, 0, b0.Width, b0.Height); b0.Dispose();
    W = b.Width; H = b.Height; var d = b.LockBits(new Rectangle(0, 0, W, H), ImageLockMode.ReadOnly, PixelFormat.Format32bppArgb); St = d.Stride;
    Px = new byte[St * H]; Marshal.Copy(d.Scan0, Px, 0, Px.Length); b.UnlockBits(d); b.Dispose(); }
  public static string Cut(int tol) {
    var rs = new List<int>(); var gs = new List<int>(); var bs = new List<int>();
    for (int x = 0; x < W; x++) foreach (int y in new[] { 0, H - 1 }) { int i = y * St + x * 4; bs.Add(Px[i]); gs.Add(Px[i + 1]); rs.Add(Px[i + 2]); }
    for (int y = 0; y < H; y++) foreach (int x in new[] { 0, W - 1 }) { int i = y * St + x * 4; bs.Add(Px[i]); gs.Add(Px[i + 1]); rs.Add(Px[i + 2]); }
    rs.Sort(); gs.Sort(); bs.Sort(); int R = rs[rs.Count / 2], G = gs[gs.Count / 2], B = bs[bs.Count / 2];
    var bg = new bool[W * H]; var q = new Queue<int>();
    Func<int, bool> near = k => { int i = (k / W) * St + (k % W) * 4; return Math.Abs(Px[i + 2] - R) <= tol && Math.Abs(Px[i + 1] - G) <= tol && Math.Abs(Px[i] - B) <= tol; };
    for (int x = 0; x < W; x++) foreach (int y in new[] { 0, H - 1 }) { int k = y * W + x; if (!bg[k] && near(k)) { bg[k] = true; q.Enqueue(k); } }
    for (int y = 0; y < H; y++) foreach (int x in new[] { 0, W - 1 }) { int k = y * W + x; if (!bg[k] && near(k)) { bg[k] = true; q.Enqueue(k); } }
    while (q.Count > 0) { int k = q.Dequeue(); int x = k % W, y = k / W;
      if (x > 0 && !bg[k - 1] && near(k - 1)) { bg[k - 1] = true; q.Enqueue(k - 1); }
      if (x < W - 1 && !bg[k + 1] && near(k + 1)) { bg[k + 1] = true; q.Enqueue(k + 1); }
      if (y > 0 && !bg[k - W] && near(k - W)) { bg[k - W] = true; q.Enqueue(k - W); }
      if (y < H - 1 && !bg[k + W] && near(k + W)) { bg[k + W] = true; q.Enqueue(k + W); } }
    var ring = new bool[W * H];
    for (int y = 1; y < H - 1; y++) for (int x = 1; x < W - 1; x++) { int k = y * W + x; if (!bg[k] && (bg[k - 1] || bg[k + 1] || bg[k - W] || bg[k + W])) ring[k] = true; }
    for (int k = 0; k < W * H; k++) if (bg[k] || ring[k]) Px[(k / W) * St + (k % W) * 4 + 3] = 0;
    return string.Format("ground #{0:X2}{1:X2}{2:X2}", R, G, B); }
  // blobs of alpha >= 128 (8-connected) with at least min pixels, big first: x0,y0,x1,y1,n, plus the label map in Lab
  public static int[] Lab;
  public static List<int[]> Blobs(int min) {
    Lab = new int[W * H]; var outList = new List<int[]>(); var stack = new Stack<int>(); int label = 0;
    for (int s = 0; s < W * H; s++) {
      if (Lab[s] != 0 || Px[(s / W) * St + (s % W) * 4 + 3] < 128) continue;
      label++; int x0 = W, y0 = H, x1 = -1, y1 = -1, n = 0; Lab[s] = label; stack.Push(s);
      while (stack.Count > 0) { int c = stack.Pop(), cx = c % W, cy = c / W; n++;
        if (cx < x0) x0 = cx; if (cx > x1) x1 = cx; if (cy < y0) y0 = cy; if (cy > y1) y1 = cy;
        for (int dy = -1; dy <= 1; dy++) for (int dx = -1; dx <= 1; dx++) { int nx = cx + dx, ny = cy + dy; if (nx < 0 || ny < 0 || nx >= W || ny >= H) continue;
          int k = ny * W + nx; if (Lab[k] != 0 || Px[ny * St + nx * 4 + 3] < 128) continue; Lab[k] = label; stack.Push(k); } }
      if (n >= min) outList.Add(new int[] { x0, y0, x1, y1, n, label }); }
    outList.Sort((a, b) => b[4].CompareTo(a[4])); return outList; }
  public static void MakeOne(string dst, int[] blob, int[] other, int bw, int bh, int height, int pad) {
    int cx = (blob[0] + blob[2]) / 2; int bx0 = cx - bw / 2, by0 = blob[1];
    var src = new Bitmap(bw, bh, PixelFormat.Format32bppPArgb);
    var data = src.LockBits(new Rectangle(0, 0, bw, bh), ImageLockMode.WriteOnly, PixelFormat.Format32bppPArgb); var buf = new byte[data.Stride * bh];
    for (int y = 0; y < bh; y++) for (int x = 0; x < bw; x++) { int sx = bx0 + x, sy = by0 + y; if (sx < 0 || sy < 0 || sx >= W || sy >= H) continue;
      if (other != null && Lab[sy * W + sx] == other[5]) continue; int i = sy * St + sx * 4; int a = Px[i + 3]; if (a == 0) continue; int o = y * data.Stride + x * 4;
      buf[o] = (byte)((Px[i] * a + 127) / 255); buf[o + 1] = (byte)((Px[i + 1] * a + 127) / 255); buf[o + 2] = (byte)((Px[i + 2] * a + 127) / 255); buf[o + 3] = (byte)a; }
    Marshal.Copy(buf, 0, data.Scan0, buf.Length); src.UnlockBits(data);
    int ch = height - 2 * pad; double k = (double)ch / bh; int cw = (int)Math.Round(bw * k);
    var shr = new Bitmap(cw, ch, PixelFormat.Format32bppPArgb);
    using (var g = Graphics.FromImage(shr)) { g.CompositingMode = System.Drawing.Drawing2D.CompositingMode.SourceCopy; g.InterpolationMode = System.Drawing.Drawing2D.InterpolationMode.HighQualityBicubic; g.PixelOffsetMode = System.Drawing.Drawing2D.PixelOffsetMode.HighQuality;
      var attr = new System.Drawing.Imaging.ImageAttributes(); attr.SetWrapMode(System.Drawing.Drawing2D.WrapMode.TileFlipXY);
      g.DrawImage(src, new Rectangle(0, 0, cw, ch), 0, 0, bw, bh, GraphicsUnit.Pixel, attr); }
    var canvas = new Bitmap(cw + 2 * pad, height, PixelFormat.Format32bppPArgb);
    using (var g = Graphics.FromImage(canvas)) { g.CompositingMode = System.Drawing.Drawing2D.CompositingMode.SourceCopy; g.DrawImageUnscaled(shr, pad, pad); }
    var o2 = canvas.Clone(new Rectangle(0, 0, canvas.Width, canvas.Height), PixelFormat.Format32bppArgb);
    o2.Save(dst, ImageFormat.Png); o2.Dispose(); canvas.Dispose(); shr.Dispose(); src.Dispose(); }
  public static string Inspect(string p, int pad) {
    var b0 = new Bitmap(p); int w = b0.Width, h = b0.Height; var b = new Bitmap(w, h, PixelFormat.Format32bppArgb);
    using (var g = Graphics.FromImage(b)) { g.CompositingMode = System.Drawing.Drawing2D.CompositingMode.SourceCopy; g.DrawImage(b0, 0, 0, w, h); } b0.Dispose();
    var d = b.LockBits(new Rectangle(0, 0, w, h), ImageLockMode.ReadOnly, PixelFormat.Format32bppArgb); int st = d.Stride; var px = new byte[st * h]; Marshal.Copy(d.Scan0, px, 0, px.Length); b.UnlockBits(d); b.Dispose();
    int ring = 0, top = -1, bot = -1, n128 = 0;
    for (int y = 0; y < h; y++) for (int x = 0; x < w; x++) { int a = px[y * st + x * 4 + 3]; if (x < pad || y < pad || x >= w - pad || y >= h - pad) { if (a > ring) ring = a; }
      if (a >= 128) { n128++; if (top < 0) top = y; bot = y; } }
    int c = px[3] + px[(w - 1) * 4 + 3] + px[(h - 1) * st + 3] + px[(h - 1) * st + (w - 1) * 4 + 3];
    return string.Format("{0},{1},{2},{3},{4},{5}", w, h, ring, c, top, bot); }
}
'@
}
function Run-Pair([string]$sheet, [string]$tied, [string]$untied) {
  $T = [CutPairTool]; $T::Load($sheet); $g = $T::Cut($Tol); $bl = $T::Blobs($MinBlob)
  "cutpair,blobs,{0},{1},sheet {2}x{3}" -f $bl.Count, $g, $T::W, $T::H
  if ($bl.Count -lt 2) { throw "fewer than two blobs of $MinBlob px" }
  $two = @($bl[0], $bl[1]) | Sort-Object { ($_[0] + $_[2]) / 2 }
  $left = $two[0]; $right = $two[1]
  $bw = [Math]::Max($left[2] - $left[0] + 1, $right[2] - $right[0] + 1); $bh = [Math]::Max($left[3] - $left[1] + 1, $right[3] - $right[1] + 1)
  "cutpair,boxes,tied {0},{1},{2},{3} px {4},untied {5},{6},{7},{8} px {9},common {10}x{11}" -f $left[0], $left[1], $left[2], $left[3], $left[4], $right[0], $right[1], $right[2], $right[3], $right[4], $bw, $bh
  $T::MakeOne($tied, $left, $right, $bw, $bh, $Height, $Pad); $T::MakeOne($untied, $right, $left, $bw, $bh, $Height, $Pad)
  "cutpair,tied,{0}" -f $T::Inspect($tied, $Pad); "cutpair,untied,{0}" -f $T::Inspect($untied, $Pad)
}
Run-Pair $Sheet $OutTied $OutUntied
if ($Verify) {
  $tmp = Join-Path ([IO.Path]::GetTempPath()) ('cutpair-verify-' + [Guid]::NewGuid().ToString('N')); New-Item -ItemType Directory -Path $tmp | Out-Null
  $t2 = Join-Path $tmp 't.png'; $u2 = Join-Path $tmp 'u.png'
  $null = Run-Pair $Sheet $t2 $u2
  $same = ((Get-FileHash $OutTied).Hash -eq (Get-FileHash $t2).Hash) -and ((Get-FileHash $OutUntied).Hash -eq (Get-FileHash $u2).Hash)
  $a = ([CutPairTool]::Inspect($OutTied, $Pad)).Split(','); $b = ([CutPairTool]::Inspect($OutUntied, $Pad)).Split(',')
  $sizeEq = ($a[0] -eq $b[0]) -and ($a[1] -eq $b[1]); $ringZero = ([int]$a[2] -eq 0) -and ([int]$b[2] -eq 0); $cornersZero = ([int]$a[3] -eq 0) -and ([int]$b[3] -eq 0)
  $hA = [int]$a[5] - [int]$a[4] + 1; $hB = [int]$b[5] - [int]$b[4] + 1; $hd = [Math]::Abs($hA - $hB) / [double][Math]::Max($hA, $hB)
  Remove-Item -Recurse -Force $tmp
  "verify,rebuild_same {0},size_equal {1},ring_alpha_max {2}/{3},corners_zero {4},opaque_height {5}/{6} diff {7:P2},height {8}" -f $same, $sizeEq, $a[2], $b[2], $cornersZero, $hA, $hB, $hd, $a[1]
  if ($same -and $sizeEq -and $ringZero -and $cornersZero -and $hd -le 0.02 -and [int]$a[1] -eq $Height) { 'PASS' } else { 'FAIL'; exit 1 }
}
