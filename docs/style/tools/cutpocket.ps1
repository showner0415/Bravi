# cutpocket.ps1 - plan 057 decision 970 (BACKLOG 056-6): wipe a closed gap of the generated grey ground that a background cut left opaque inside a client picture.
# measure.ps1 clears only the ground joined to an edge, so a gap closed by an arm and the body keeps its grey (d2). From each seed (one per pocket, a d2 pixel of it) the 4-connected
# d2 blob and the ring around it (8-neighbours of the blob whose three channels are all within -Tol of -Bg - the anti-aliased rim) are written with this picture's transparent RGBA
# (its top-left corner when that is transparent, else 0,0,0,0). d2 is decision 970's one definition, the same numbers as clientmeasure.ps1's IsD2 and T176:
# alpha >= 128, max - min of R, G, B <= 6, every channel 200..222. Every other pixel keeps its bytes (-Report checks it by reading the output back).
# -Report writes, per pocket: the seed, the blob, the ring, the wiped pixels and their box, and how many wiped pixels the hole ruler counts (alpha 0 not 4-connected to the border -
# clientmeasure.ps1 -Pockets gives the same count). Absolute paths. ASCII only.
param(
  [Parameter(Mandatory)][string]$Src,
  [Parameter(Mandatory)][string]$Out,
  [Parameter(Mandatory)][string]$Seeds,
  [int]$Tol = 28,
  [string]$Bg = '#D8D8D8',
  [switch]$Report,
  [string]$ReportCsv = ''
)
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Drawing
if (-not ('BraviCutPocket' -as [type])) {
Add-Type -ReferencedAssemblies System.Drawing -TypeDefinition @'
using System; using System.Drawing; using System.Drawing.Imaging; using System.Collections.Generic; using System.Runtime.InteropServices; using System.Text;
public static class BraviCutPocket {
  public static int D2Spread = 6, D2Lo = 200, D2Hi = 222;
  public static List<string> Rows = new List<string>();
  static byte[] Read(string p, out int w, out int h, out int st) { var b = new Bitmap(p); w = b.Width; h = b.Height; var d = b.LockBits(new Rectangle(0, 0, w, h), ImageLockMode.ReadOnly, PixelFormat.Format32bppArgb); st = d.Stride; var px = new byte[st * h]; Marshal.Copy(d.Scan0, px, 0, px.Length); b.UnlockBits(d); b.Dispose(); return px; }
  public static string Run(string src, string dst, string seeds, int tol, int bgR, int bgG, int bgB) {
    Rows.Clear(); var bmp = new Bitmap(src); int W = bmp.Width, H = bmp.Height;
    var d = bmp.LockBits(new Rectangle(0, 0, W, H), ImageLockMode.ReadWrite, PixelFormat.Format32bppArgb); int st = d.Stride; var px = new byte[st * H]; Marshal.Copy(d.Scan0, px, 0, px.Length);
    Func<int, int> I = k => (k / W) * st + (k % W) * 4;
    Func<int, bool> isD2 = k => { int i = I(k); if (px[i + 3] < 128) return false; int r = px[i + 2], g = px[i + 1], b = px[i]; int mx = Math.Max(r, Math.Max(g, b)), mn = Math.Min(r, Math.Min(g, b)); return mx - mn <= D2Spread && mn >= D2Lo && mx <= D2Hi; };
    byte tB = px[0], tG = px[1], tR = px[2], tA = px[3]; if (tA != 0) { tB = 0; tG = 0; tR = 0; tA = 0; }
    var wiped = new bool[W * H]; var lists = new List<List<int>>(); var info = new List<int[]>(); var seedXY = new List<int[]>();
    foreach (var s in seeds.Split(';')) { if (s.Trim() == "") continue; var p = s.Split(','); int sx = int.Parse(p[0].Trim()), sy = int.Parse(p[1].Trim()); seedXY.Add(new int[] { sx, sy });
      var mine = new List<int>(); lists.Add(mine);
      if (sx < 0 || sy < 0 || sx >= W || sy >= H || !isD2(sy * W + sx)) { info.Add(new int[] { -1, 0, 0 }); continue; }
      var inBlob = new bool[W * H]; var stk = new Stack<int>(); var blob = new List<int>(); inBlob[sy * W + sx] = true; stk.Push(sy * W + sx);
      while (stk.Count > 0) { int k = stk.Pop(); blob.Add(k); int x = k % W, y = k / W;
        if (x > 0 && !inBlob[k - 1] && isD2(k - 1)) { inBlob[k - 1] = true; stk.Push(k - 1); } if (x < W - 1 && !inBlob[k + 1] && isD2(k + 1)) { inBlob[k + 1] = true; stk.Push(k + 1); }
        if (y > 0 && !inBlob[k - W] && isD2(k - W)) { inBlob[k - W] = true; stk.Push(k - W); } if (y < H - 1 && !inBlob[k + W] && isD2(k + W)) { inBlob[k + W] = true; stk.Push(k + W); } }
      var inRing = new bool[W * H]; int ringN = 0; var ring = new List<int>();
      foreach (int k in blob) { int x = k % W, y = k / W; for (int dy = -1; dy <= 1; dy++) for (int dx = -1; dx <= 1; dx++) { if (dx == 0 && dy == 0) continue; int nx = x + dx, ny = y + dy; if (nx < 0 || ny < 0 || nx >= W || ny >= H) continue;
          int nk = ny * W + nx; if (inBlob[nk] || inRing[nk]) continue; int i = I(nk); if (Math.Abs(px[i + 2] - bgR) <= tol && Math.Abs(px[i + 1] - bgG) <= tol && Math.Abs(px[i] - bgB) <= tol) { inRing[nk] = true; ring.Add(nk); ringN++; } } }
      foreach (int k in blob) if (!wiped[k]) { wiped[k] = true; mine.Add(k); } foreach (int k in ring) if (!wiped[k]) { wiped[k] = true; mine.Add(k); }
      foreach (int k in mine) { int i = I(k); px[i] = tB; px[i + 1] = tG; px[i + 2] = tR; px[i + 3] = tA; }
      info.Add(new int[] { blob.Count, ringN, mine.Count }); }
    Marshal.Copy(px, 0, d.Scan0, px.Length); bmp.UnlockBits(d); bmp.Save(dst, ImageFormat.Png); bmp.Dispose();
    // read the output back: the wiped pixels are transparent and every other pixel keeps its bytes; then the hole ruler (alpha 0 not 4-connected to the border)
    int w2, h2, st2, w0, h0, st0; var after = Read(dst, out w2, out h2, out st2); var before = Read(src, out w0, out h0, out st0); int kept = 0, moved = 0;
    for (int k = 0; k < W * H; k++) { int i = I(k); bool same = before[i] == after[i] && before[i + 1] == after[i + 1] && before[i + 2] == after[i + 2] && before[i + 3] == after[i + 3]; if (wiped[k]) continue; if (same) kept++; else moved++; }
    var o = new bool[W * H]; var q = new Queue<int>();
    for (int x = 0; x < W; x++) foreach (int y in new int[] { 0, H - 1 }) { int k = y * W + x; if (after[I(k) + 3] == 0 && !o[k]) { o[k] = true; q.Enqueue(k); } }
    for (int y = 0; y < H; y++) foreach (int x in new int[] { 0, W - 1 }) { int k = y * W + x; if (after[I(k) + 3] == 0 && !o[k]) { o[k] = true; q.Enqueue(k); } }
    while (q.Count > 0) { int k = q.Dequeue(), x = k % W, y = k / W; foreach (int nk in new int[] { x > 0 ? k - 1 : -1, x < W - 1 ? k + 1 : -1, y > 0 ? k - W : -1, y < H - 1 ? k + W : -1 }) { if (nk < 0 || o[nk] || after[I(nk) + 3] != 0) continue; o[nk] = true; q.Enqueue(nk); } }
    int holes = 0; for (int k = 0; k < W * H; k++) if (after[I(k) + 3] == 0 && !o[k]) holes++;
    var sb = new StringBuilder();
    for (int n = 0; n < lists.Count; n++) { var L = lists[n]; var inf = info[n]; if (inf[0] < 0) { Rows.Add(string.Format("{0},{1},{2},seed not on d2,0,0,0,,0", n + 1, seedXY[n][0], seedXY[n][1])); continue; }
      int x0 = W, y0 = H, x1 = -1, y1 = -1, asHole = 0; foreach (int k in L) { int x = k % W, y = k / W; if (x < x0) x0 = x; if (x > x1) x1 = x; if (y < y0) y0 = y; if (y > y1) y1 = y; if (!o[k]) asHole++; }
      Rows.Add(string.Format("{0},{1},{2},ok,{3},{4},{5},{6} {7} {8} {9},{10}", n + 1, seedXY[n][0], seedXY[n][1], inf[0], inf[1], inf[2], x0, y0, x1, y1, asHole)); }
    return string.Format("cutpocket {0}x{1}: pockets {2}, wiped {3} px, other px kept {4} / changed {5}, holes after {6}, transparent RGBA {7},{8},{9},{10}", W, H, lists.Count, CountTrue(wiped), kept, moved, holes, tR, tG, tB, tA); }
  static int CountTrue(bool[] a) { int n = 0; foreach (var v in a) if (v) n++; return n; }
}
'@
}
if (-not [IO.Path]::IsPathRooted($Src) -or -not [IO.Path]::IsPathRooted($Out)) { throw '-Src and -Out must be absolute paths' }
$bgHex = $Bg.TrimStart('#'); $line = [BraviCutPocket]::Run($Src, $Out, $Seeds, $Tol, [Convert]::ToInt32($bgHex.Substring(0, 2), 16), [Convert]::ToInt32($bgHex.Substring(2, 2), 16), [Convert]::ToInt32($bgHex.Substring(4, 2), 16))
$line
if ($Report -or $ReportCsv) {
  $rows = foreach ($r in [BraviCutPocket]::Rows) { $p = $r.Split(','); [pscustomobject]@{ pocket = $p[0]; seed = "$($p[1]),$($p[2])"; state = $p[3]; blob = $p[4]; ring = $p[5]; wiped = $p[6]; box = $p[7]; wiped_as_holes = $p[8] } }
  if ($Report) { $rows | Format-Table -AutoSize | Out-String -Width 200 }
  if ($ReportCsv) { $rows | Export-Csv -Path $ReportCsv -NoTypeInformation -Encoding ascii } }
