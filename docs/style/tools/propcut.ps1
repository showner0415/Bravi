param(
  [string]$Stem, [string]$Spec, [string]$OutDir, [string]$Src, [string]$Preview,
  [switch]$Verify, [switch]$CheckRest, [string]$Closed, [string]$Zero,
  [string]$Patch, [string]$PatchAt, [double]$Deg = 0
)
# G12 7466: cut stage props (hanging signs) out of a stage picture and fill the wall behind them. ASCII only; the source stage picture is only read.
# default : cut + fill + lines (+ -Preview <dir>)     -Verify : re-derive from the spec and compare the written files
# -CheckRest -Closed <1280x720 png> -Zero <1280x720 png> : do the two pictures differ only inside a 2px band around the screen-scaled mask edge
# -Patch <png> -PatchAt x,y : copy the patch picture's pixels (top-left at x,y in stage px) into the base, only where a mask covers
# spec (.psd1): Props = @( @{ Name; Box = x,y,w,h; Bg = '#rrggbb' or 'r,g,b' list; Tol; Keep = boxes; Dilate; Pivot = x,y; Donor = dx; SwingDeg; MinPx } ); SwingDeg may also sit at top level
# Donor dx: same row, the wall pixel at x+dx*m is copied (m=1..8, then x-dx*m); a source inside any mask is skipped.
# prop keys Clone = dx,dy (masked pixel <- source (x+dx,y+dy); a source inside any mask or off the picture keeps the Donor fill) ; Patch = '<png>' + PatchAt = x,y (patch picture over this prop's masked pixels; a relative path is from the work-tree root, missing file = FAIL no patch). Order: Donor -> Clone -> Patch, in memory, so -Verify re-derives it from the spec alone.
# the -Patch CLI above does NOT agree with -Verify (it edits the written base) - put Patch in the spec instead.
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Drawing
if (-not ('PropCut' -as [type])) {
Add-Type -ReferencedAssemblies System.Drawing -TypeDefinition @'
using System; using System.Drawing; using System.Drawing.Imaging; using System.Runtime.InteropServices; using System.Collections.Generic;
public static class PropCut {
  public static byte[] Load(string p, out int w, out int h) {
    var b = new Bitmap(p); w = b.Width; h = b.Height;
    var d = b.LockBits(new Rectangle(0, 0, w, h), ImageLockMode.ReadOnly, PixelFormat.Format32bppArgb);
    var a = new byte[w * h * 4];
    for (int y = 0; y < h; y++) Marshal.Copy(IntPtr.Add(d.Scan0, y * d.Stride), a, y * w * 4, w * 4);
    b.UnlockBits(d); b.Dispose(); return a;
  }
  public static int Fmt(string p) { var b = new Bitmap(p); int f = (int)b.PixelFormat; b.Dispose(); return f; }
  public static Bitmap ToBmp(byte[] px, int w, int h) {
    var b = new Bitmap(w, h, PixelFormat.Format32bppArgb);
    var d = b.LockBits(new Rectangle(0, 0, w, h), ImageLockMode.WriteOnly, PixelFormat.Format32bppArgb);
    for (int y = 0; y < h; y++) Marshal.Copy(px, y * w * 4, IntPtr.Add(d.Scan0, y * d.Stride), w * 4);
    b.UnlockBits(d); return b;
  }
  public static void SaveRgba(string p, byte[] px, int w, int h) { var b = ToBmp(px, w, h); b.Save(p, ImageFormat.Png); b.Dispose(); }
  public static void SaveRgb(string p, byte[] px, int w, int h) {
    var b = new Bitmap(w, h, PixelFormat.Format24bppRgb);
    var d = b.LockBits(new Rectangle(0, 0, w, h), ImageLockMode.WriteOnly, PixelFormat.Format24bppRgb);
    var row = new byte[w * 3];
    for (int y = 0; y < h; y++) { for (int x = 0; x < w; x++) { int i = (y * w + x) * 4; row[x * 3] = px[i]; row[x * 3 + 1] = px[i + 1]; row[x * 3 + 2] = px[i + 2]; } Marshal.Copy(row, 0, IntPtr.Add(d.Scan0, y * d.Stride), w * 3); }
    b.UnlockBits(d); b.Save(p, ImageFormat.Png); b.Dispose();
  }
  public static bool[] Dil(bool[] m, int w, int h, int r) {
    if (r <= 0) return (bool[])m.Clone();
    var t = new bool[m.Length]; var o = new bool[m.Length];
    for (int y = 0; y < h; y++) for (int x = 0; x < w; x++) { if (!m[y * w + x]) continue; int a = Math.Max(0, x - r), b = Math.Min(w - 1, x + r); for (int k = a; k <= b; k++) t[y * w + k] = true; }
    for (int y = 0; y < h; y++) for (int x = 0; x < w; x++) { if (!t[y * w + x]) continue; int a = Math.Max(0, y - r), b = Math.Min(h - 1, y + r); for (int k = a; k <= b; k++) o[k * w + x] = true; }
    return o;
  }
  public static bool[] Not(bool[] m) { var o = new bool[m.Length]; for (int i = 0; i < m.Length; i++) o[i] = !m[i]; return o; }
  // box = x,y,w,h ; bg = colours (r,g,b) ; keep = boxes. wall = within tol (max channel) of any bg colour.
  public static bool[] Mask(byte[] px, int w, int h, int[] box, int[][] bg, int tol, int[][] keep, int dilate, int minpx) {
    int x0 = Math.Max(0, box[0]), y0 = Math.Max(0, box[1]), x1 = Math.Min(w, box[0] + box[2]), y1 = Math.Min(h, box[1] + box[3]);
    var m = new bool[w * h];
    for (int y = y0; y < y1; y++) for (int x = x0; x < x1; x++) {
      int i = (y * w + x) * 4; bool wall = false;
      foreach (var c in bg) if (Math.Abs(px[i + 2] - c[0]) <= tol && Math.Abs(px[i + 1] - c[1]) <= tol && Math.Abs(px[i] - c[2]) <= tol) { wall = true; break; }
      m[y * w + x] = !wall;
    }
    // drop specks (8-connected components under minpx)
    var seen = new bool[w * h]; var st = new Stack<int>(); var comp = new List<int>();
    for (int y = y0; y < y1; y++) for (int x = x0; x < x1; x++) {
      int s = y * w + x; if (!m[s] || seen[s]) continue;
      comp.Clear(); st.Push(s); seen[s] = true;
      while (st.Count > 0) { int c = st.Pop(); comp.Add(c); int cx = c % w, cy = c / w;
        for (int dy = -1; dy <= 1; dy++) for (int dx = -1; dx <= 1; dx++) { int nx = cx + dx, ny = cy + dy; if (nx < x0 || nx >= x1 || ny < y0 || ny >= y1) continue; int n = ny * w + nx; if (m[n] && !seen[n]) { seen[n] = true; st.Push(n); } } }
      if (comp.Count < minpx) foreach (int c in comp) m[c] = false;
    }
    // fill holes: non-mask cells of the box not reachable from the box border
    var reach = new bool[w * h];
    for (int y = y0; y < y1; y++) for (int x = x0; x < x1; x++) { if (x != x0 && x != x1 - 1 && y != y0 && y != y1 - 1) continue; int s = y * w + x; if (!m[s] && !reach[s]) { reach[s] = true; st.Push(s); } }
    while (st.Count > 0) { int c = st.Pop(); int cx = c % w, cy = c / w;
      for (int d = 0; d < 4; d++) { int nx = cx + (d == 0 ? 1 : d == 1 ? -1 : 0), ny = cy + (d == 2 ? 1 : d == 3 ? -1 : 0); if (nx < x0 || nx >= x1 || ny < y0 || ny >= y1) continue; int n = ny * w + nx; if (!m[n] && !reach[n]) { reach[n] = true; st.Push(n); } } }
    for (int y = y0; y < y1; y++) for (int x = x0; x < x1; x++) { int s = y * w + x; if (!m[s] && !reach[s]) m[s] = true; }
    m = Dil(m, w, h, dilate);
    foreach (var k in keep) for (int y = Math.Max(0, k[1]); y < Math.Min(h, k[1] + k[3]); y++) for (int x = Math.Max(0, k[0]); x < Math.Min(w, k[0] + k[2]); x++) m[y * w + x] = false;
    return m;
  }
  public static int Count(bool[] m) { int n = 0; foreach (var b in m) if (b) n++; return n; }
  // crop x,y,w,h: mask bbox + 3px margin, top-left floored and size ceiled to multiples of 3
  public static int[] Crop(bool[] m, int w, int h) {
    int mnx = w, mny = h, mxx = -1, mxy = -1;
    for (int y = 0; y < h; y++) for (int x = 0; x < w; x++) if (m[y * w + x]) { if (x < mnx) mnx = x; if (x > mxx) mxx = x; if (y < mny) mny = y; if (y > mxy) mxy = y; }
    if (mxx < 0) return new int[] { 0, 0, 0, 0 };
    int x0 = Math.Max(0, ((mnx - 3) / 3) * 3), y0 = Math.Max(0, ((mny - 3) / 3) * 3);
    int x1 = Math.Min(w, ((mxx + 3 + 3) / 3) * 3), y1 = Math.Min(h, ((mxy + 3 + 3) / 3) * 3);
    return new int[] { x0, y0, x1 - x0, y1 - y0 };
  }
  public static int[] Owner(List<bool[]> ms, int w, int h) {
    var o = new int[w * h]; for (int i = 0; i < o.Length; i++) o[i] = -1;
    for (int k = 0; k < ms.Count; k++) for (int i = 0; i < o.Length; i++) if (ms[k][i] && o[i] < 0) o[i] = k;
    return o;
  }
  public static byte[] Fill(byte[] src, int[] owner, int[] donor, int w, int h) {
    var o = (byte[])src.Clone();
    for (int y = 0; y < h; y++) for (int x = 0; x < w; x++) {
      int k = owner[y * w + x]; if (k < 0) continue; int dx = donor[k]; int sx = -1;
      for (int m = 1; m <= 8 && sx < 0; m++) for (int s = 0; s < 2 && sx < 0; s++) { int cx = x + (s == 0 ? dx * m : -dx * m); if (cx >= 0 && cx < w && owner[y * w + cx] < 0) sx = cx; }
      if (sx < 0) for (int d = 1; d < w && sx < 0; d++) { if (x - d >= 0 && owner[y * w + x - d] < 0) sx = x - d; else if (x + d < w && owner[y * w + x + d] < 0) sx = x + d; }
      int i = (y * w + x) * 4, j = (y * w + sx) * 4; o[i] = src[j]; o[i + 1] = src[j + 1]; o[i + 2] = src[j + 2]; o[i + 3] = 255;
    }
    return o;
  }
  // Clone: a masked pixel of prop k takes the source picture's (x+dx, y+dy); a source outside the picture or inside any mask leaves the row fill as is
  public static void CloneFill(byte[] bs, byte[] src, int[] owner, int[] cdx, int[] cdy, bool[] has, int w, int h) {
    for (int y = 0; y < h; y++) for (int x = 0; x < w; x++) {
      int k = owner[y * w + x]; if (k < 0 || !has[k]) continue;
      int sx = x + cdx[k], sy = y + cdy[k]; if (sx < 0 || sx >= w || sy < 0 || sy >= h || owner[sy * w + sx] >= 0) continue;
      int i = (y * w + x) * 4, j = (sy * w + sx) * 4; bs[i] = src[j]; bs[i + 1] = src[j + 1]; bs[i + 2] = src[j + 2]; bs[i + 3] = 255;
    }
  }
  // Patch: copy the patch picture (top-left at ax,ay) over the base, only where prop k owns the pixel
  public static int PatchApply(byte[] bs, int[] owner, int k, byte[] pp, int pw, int ph, int ax, int ay, int w, int h) {
    int n = 0;
    for (int y = 0; y < ph; y++) for (int x = 0; x < pw; x++) {
      int tx = ax + x, ty = ay + y; if (tx < 0 || tx >= w || ty < 0 || ty >= h || owner[ty * w + tx] != k) continue;
      int i = (y * pw + x) * 4, j = (ty * w + tx) * 4; bs[j] = pp[i]; bs[j + 1] = pp[i + 1]; bs[j + 2] = pp[i + 2]; bs[j + 3] = 255; n++;
    }
    return n;
  }
  public static byte[] PropPng(byte[] src, int[] owner, int idx, int[] crop, int w) {
    var o = new byte[crop[2] * crop[3] * 4];
    for (int y = 0; y < crop[3]; y++) for (int x = 0; x < crop[2]; x++) {
      int si = ((crop[1] + y) * w + crop[0] + x), i = (y * crop[2] + x) * 4;
      o[i] = src[si * 4]; o[i + 1] = src[si * 4 + 1]; o[i + 2] = src[si * 4 + 2]; o[i + 3] = (byte)(owner[si] == idx ? 255 : 0);
    }
    return o;
  }
  public static double Reach(int[] owner, int idx, int w, int h, double px, double py) {
    double mx = 0; for (int y = 0; y < h; y++) for (int x = 0; x < w; x++) if (owner[y * w + x] == idx) { double d = Math.Sqrt((x - px) * (x - px) + (y - py) * (y - py)); if (d > mx) mx = d; }
    return mx;
  }
  static double Y(byte[] p, int i) { return (0.2126 * p[i + 2] + 0.7152 * p[i + 1] + 0.0722 * p[i]) / 255.0; }
  // mean Y of the filled pixels within 4px of the mask edge versus the untouched pixels within 4px outside it
  public static double SeamDY(byte[] bs, int[] owner, int idx, int w, int h) {
    var m = new bool[w * h]; var any = new bool[w * h];
    for (int i = 0; i < m.Length; i++) { m[i] = owner[i] == idx; any[i] = owner[i] >= 0; }
    var inner = Dil(Not(m), w, h, 4); var outer = Dil(m, w, h, 4);
    double si = 0, so = 0; int ni = 0, no = 0;
    for (int i = 0; i < m.Length; i++) { if (m[i] && inner[i]) { si += Y(bs, i * 4); ni++; } else if (!any[i] && outer[i]) { so += Y(bs, i * 4); no++; } }
    if (ni == 0 || no == 0) return 0; return Math.Abs(si / ni - so / no);
  }
  // paste a prop picture over a copy of the base where its alpha > 0
  public static void Compose(byte[] dst, byte[] rgba, int[] crop, int w) {
    for (int y = 0; y < crop[3]; y++) for (int x = 0; x < crop[2]; x++) { int i = (y * crop[2] + x) * 4; if (rgba[i + 3] == 0) continue; int j = ((crop[1] + y) * w + crop[0] + x) * 4; dst[j] = rgba[i]; dst[j + 1] = rgba[i + 1]; dst[j + 2] = rgba[i + 2]; }
  }
  public static int Diff(byte[] a, byte[] b) { int n = 0; for (int i = 0; i < a.Length; i += 4) if (a[i] != b[i] || a[i + 1] != b[i + 1] || a[i + 2] != b[i + 2]) n++; return n; }
  public static int DiffOutside(byte[] a, byte[] b, int[] owner) { int n = 0; for (int i = 0; i < a.Length; i += 4) if (owner[i / 4] < 0 && (a[i] != b[i] || a[i + 1] != b[i + 1] || a[i + 2] != b[i + 2])) n++; return n; }
  // loaded prop picture: alpha only 0/255, 255 exactly on the owner mask, RGB equals the source everywhere
  public static int PropBad(byte[] rgba, int[] crop, byte[] src, int[] owner, int idx, int w) {
    int bad = 0;
    for (int y = 0; y < crop[3]; y++) for (int x = 0; x < crop[2]; x++) {
      int i = (y * crop[2] + x) * 4, si = (crop[1] + y) * w + crop[0] + x; byte a = rgba[i + 3];
      if (a != 0 && a != 255) { bad++; continue; }
      if ((a == 255) != (owner[si] == idx)) { bad++; continue; }
      if (rgba[i] != src[si * 4] || rgba[i + 1] != src[si * 4 + 1] || rgba[i + 2] != src[si * 4 + 2]) bad++;
    }
    return bad;
  }
  public static void Zoom(Bitmap s, int x, int y, int w, int h, int k, string p) {
    var b = new Bitmap(w * k, h * k, PixelFormat.Format24bppRgb);
    using (var g = Graphics.FromImage(b)) { g.InterpolationMode = System.Drawing.Drawing2D.InterpolationMode.NearestNeighbor; g.PixelOffsetMode = System.Drawing.Drawing2D.PixelOffsetMode.Half; g.DrawImage(s, new Rectangle(0, 0, w * k, h * k), new Rectangle(x, y, w, h), GraphicsUnit.Pixel); }
    b.Save(p, ImageFormat.Png); b.Dispose();
  }
  // screen-scaled (2/3) union mask, then the band within r px of its edge
  public static bool[] ScreenBand(bool[] m, int w, int h, int sw, int sh, int r) {
    var s = new bool[sw * sh];
    for (int y = 0; y < h; y++) for (int x = 0; x < w; x++) if (m[y * w + x]) { int sx = x * sw / w, sy = y * sh / h; if (sx < sw && sy < sh) s[sy * sw + sx] = true; }
    var dl = Dil(s, sw, sh, r); var er = Not(Dil(Not(s), sw, sh, r)); var o = new bool[sw * sh];
    for (int i = 0; i < o.Length; i++) o[i] = dl[i] && !er[i];
    return o;
  }
  public static string CheckRest(byte[] a, byte[] b, bool[] band) {
    int n = 0, outn = 0; for (int i = 0; i < band.Length; i++) { int j = i * 4; if (a[j] != b[j] || a[j + 1] != b[j + 1] || a[j + 2] != b[j + 2]) { n++; if (!band[i]) outn++; } }
    return "rest_screen_px=" + n + " outside_edge=" + outn;
  }
}
'@
}
$P = [PropCut]
function Parse-Color($c) {
  $s = ([string]$c).Trim()
  if ($s.StartsWith('#')) { return [int[]]@([Convert]::ToInt32($s.Substring(1, 2), 16), [Convert]::ToInt32($s.Substring(3, 2), 16), [Convert]::ToInt32($s.Substring(5, 2), 16)) }
  return [int[]]@($s.Split(',') | ForEach-Object { [int]$_.Trim() })
}
function Parse-Boxes($v) {
  $l = New-Object 'System.Collections.Generic.List[int[]]'
  $a = @($v)
  if ($a.Count -eq 0) { return , $l }
  if ($a[0] -is [array]) { foreach ($b in $a) { $l.Add([int[]]@($b | ForEach-Object { [int]$_ })) } }
  else { $l.Add([int[]]@($a | ForEach-Object { [int]$_ })) }
  return , $l
}
function Fmt([double]$v, [string]$f = 'F4') { return $v.ToString($f, [System.Globalization.CultureInfo]::InvariantCulture) }

if (-not $Stem -or -not $Spec) { 'ERROR usage: propcut.ps1 -Stem <stage> -Spec <psd1> [-OutDir <dir>] [-Src <stage png>] [-Preview <dir>] [-Deg <n>] [-Verify] [-CheckRest -Closed <png> -Zero <png>] [-Patch <png> -PatchAt x,y]'; exit 2 }
$root = (Resolve-Path (Join-Path $PSScriptRoot '..\..\..')).Path
if (-not $Src) { $Src = Join-Path $root "assets\art\stages\$Stem.png" }
if (-not (Test-Path -LiteralPath $Src)) { "ERROR no stage picture $Src"; exit 2 }
if (-not $OutDir -and -not $CheckRest) { 'ERROR -OutDir is required'; exit 2 }
$data = Import-PowerShellDataFile -LiteralPath (Resolve-Path -LiteralPath $Spec).Path
$W = 0; $H = 0
$srcPx = $P::Load($Src, [ref]$W, [ref]$H)
$topDeg = 3.0; if ($data.ContainsKey('SwingDeg')) { $topDeg = [double]$data.SwingDeg }

$props = New-Object 'System.Collections.Generic.List[object]'
$masks = New-Object 'System.Collections.Generic.List[bool[]]'
$donors = New-Object 'System.Collections.Generic.List[int]'
$extras = New-Object 'System.Collections.Generic.List[object]'
foreach ($e in @($data.Props)) {
  $bg = New-Object 'System.Collections.Generic.List[int[]]'; foreach ($c in @($e.Bg)) { $bg.Add((Parse-Color $c)) }
  $keep = if ($e.ContainsKey('Keep')) { Parse-Boxes $e.Keep } else { Parse-Boxes @() }
  $tol = 24; if ($e.ContainsKey('Tol')) { $tol = [int]$e.Tol }
  $dil = 2; if ($e.ContainsKey('Dilate')) { $dil = [int]$e.Dilate }
  $minpx = 12; if ($e.ContainsKey('MinPx')) { $minpx = [int]$e.MinPx }
  $don = -200; if ($e.ContainsKey('Donor')) { $don = [int]$e.Donor }
  $sw = $topDeg; if ($e.ContainsKey('SwingDeg')) { $sw = [double]$e.SwingDeg }
  if ($Deg -gt 0) { $sw = $Deg }
  $m = $P::Mask($srcPx, $W, $H, [int[]]@($e.Box | ForEach-Object { [int]$_ }), $bg.ToArray(), $tol, $keep.ToArray(), $dil, $minpx)
  $masks.Add($m); $donors.Add($don)
  $cl = $null; if ($e.ContainsKey('Clone')) { $cl = [int[]]@(([string]($e.Clone -join ',')).Split(',') | ForEach-Object { [int]$_.Trim() }) }
  $pt = $null; $pa = @(0, 0)
  if ($e.ContainsKey('Patch')) {
    $pt = [string]$e.Patch; if (-not [System.IO.Path]::IsPathRooted($pt)) { $pt = Join-Path $root $pt }
    if ($e.ContainsKey('PatchAt')) { $pa = [int[]]@(([string]($e.PatchAt -join ',')).Split(',') | ForEach-Object { [int]$_.Trim() }) }
  }
  $extras.Add([pscustomobject]@{ Clone = $cl; Patch = $pt; PatchAt = $pa })
  $props.Add([pscustomobject]@{ Name = [string]$e.Name; Pivot = [double[]]@($e.Pivot | ForEach-Object { [double]$_ }); Deg = $sw })
}
$owner = $P::Owner($masks, $W, $H)
$unionMask = New-Object 'bool[]' ($W * $H); for ($i = 0; $i -lt $owner.Length; $i++) { $unionMask[$i] = ($owner[$i] -ge 0) }

if ($CheckRest) {
  if (-not $Closed -or -not $Zero) { 'ERROR -CheckRest needs -Closed and -Zero'; exit 2 }
  $cw = 0; $ch = 0; $a = $P::Load($Closed, [ref]$cw, [ref]$ch); $zw = 0; $zh = 0; $b = $P::Load($Zero, [ref]$zw, [ref]$zh)
  if ($cw -ne $zw -or $ch -ne $zh) { 'ERROR picture sizes differ'; exit 2 }
  $band = $P::ScreenBand($unionMask, $W, $H, $cw, $ch, 2)
  $P::CheckRest($a, $b, $band); exit 0
}

$baseFile = Join-Path $OutDir "${Stem}_base.png"
$propDir = Join-Path $OutDir 'props'
$basePx = $P::Fill($srcPx, $owner, $donors.ToArray(), $W, $H)
$fillTag = @('row') * $props.Count
$hasClone = New-Object 'bool[]' $props.Count; $cdx = New-Object 'int[]' $props.Count; $cdy = New-Object 'int[]' $props.Count
for ($k = 0; $k -lt $props.Count; $k++) { if ($extras[$k].Clone) { $hasClone[$k] = $true; $cdx[$k] = $extras[$k].Clone[0]; $cdy[$k] = $extras[$k].Clone[1]; $fillTag[$k] = 'clone' } }
if ($hasClone -contains $true) { $P::CloneFill($basePx, $srcPx, $owner, $cdx, $cdy, $hasClone, $W, $H) }
for ($k = 0; $k -lt $props.Count; $k++) {
  if (-not $extras[$k].Patch) { continue }
  if (-not (Test-Path -LiteralPath $extras[$k].Patch)) { "FAIL no patch " + $extras[$k].Patch; exit 1 }
  $pw = 0; $ph = 0; $pp = $P::Load($extras[$k].Patch, [ref]$pw, [ref]$ph)
  [void]$P::PatchApply($basePx, $owner, $k, $pp, $pw, $ph, $extras[$k].PatchAt[0], $extras[$k].PatchAt[1], $W, $H); $fillTag[$k] = 'patch'
}

if ($Patch) {
  $at = @($PatchAt.Split(',') | ForEach-Object { [int]$_ }); $pw = 0; $ph = 0; $pp = $P::Load($Patch, [ref]$pw, [ref]$ph)
  $bw = 0; $bh = 0; $cur = $P::Load($baseFile, [ref]$bw, [ref]$bh); $n = 0
  for ($y = 0; $y -lt $ph; $y++) { for ($x = 0; $x -lt $pw; $x++) { $tx = $at[0] + $x; $ty = $at[1] + $y; if ($tx -ge $W -or $ty -ge $H) { continue }; if ($owner[$ty * $W + $tx] -lt 0) { continue }; $i = ($y * $pw + $x) * 4; $j = ($ty * $W + $tx) * 4; $cur[$j] = $pp[$i]; $cur[$j + 1] = $pp[$i + 1]; $cur[$j + 2] = $pp[$i + 2]; $n++ } }
  $P::SaveRgb($baseFile, $cur, $W, $H); "patched_px=$n"; exit 0
}

$crops = @(); $pngs = @()
for ($k = 0; $k -lt $props.Count; $k++) { $crops += , $P::Crop($masks[$k], $W, $H); $pngs += , $P::PropPng($srcPx, $owner, $k, $crops[$k], $W) }

if ($Verify) {
  $bad = 0; $bw = 0; $bh = 0
  if (-not (Test-Path -LiteralPath $baseFile)) { "FAIL no base $baseFile"; exit 1 }
  $ld = $P::Load($baseFile, [ref]$bw, [ref]$bh)
  if ($bw -ne $W -or $bh -ne $H) { 'FAIL base size'; $bad++ }
  if ($P::Fmt($baseFile) -ne [int][System.Drawing.Imaging.PixelFormat]::Format24bppRgb) { 'FAIL base is not 24-bit'; $bad++ }
  $o = $P::DiffOutside($srcPx, $ld, $owner); if ($o -ne 0) { "FAIL base outside diff=$o"; $bad++ }
  $f = $P::Diff($basePx, $ld); if ($f -ne 0) { "FAIL base fill diff=$f"; $bad++ }
  $rest = $ld.Clone()
  for ($k = 0; $k -lt $props.Count; $k++) {
    $pf = Join-Path $propDir ("$Stem-" + $props[$k].Name + '.png'); $cr = $crops[$k]
    if (-not (Test-Path -LiteralPath $pf)) { "FAIL no prop $pf"; $bad++; continue }
    $pw = 0; $ph = 0; $lp = $P::Load($pf, [ref]$pw, [ref]$ph)
    if ($pw -ne $cr[2] -or $ph -ne $cr[3]) { "FAIL prop size ${pw}x${ph}"; $bad++; continue }
    if (($cr[0] % 3) -or ($cr[1] % 3) -or ($cr[2] % 3) -or ($cr[3] % 3)) { 'FAIL crop not a multiple of 3'; $bad++ }
    if ($P::Fmt($pf) -ne [int][System.Drawing.Imaging.PixelFormat]::Format32bppArgb) { 'FAIL prop is not 32-bit'; $bad++ }
    $pb = $P::PropBad($lp, $cr, $srcPx, $owner, $k, $W); if ($pb -ne 0) { "FAIL prop " + $props[$k].Name + " bad px=$pb"; $bad++ }
    $P::Compose($rest, $lp, $cr, $W)
  }
  $rd = $P::Diff($srcPx, $rest); if ($rd -ne 0) { "FAIL rest_diff=$rd"; $bad++ }
  if ($bad -eq 0) { 'VERIFY OK rest_diff=0'; exit 0 } else { "VERIFY FAIL $bad"; exit 1 }
}

New-Item -ItemType Directory -Force -Path $propDir | Out-Null
$P::SaveRgb($baseFile, $basePx, $W, $H)
$restPx = $basePx.Clone()
for ($k = 0; $k -lt $props.Count; $k++) {
  $cr = $crops[$k]; $nm = $props[$k].Name
  $P::SaveRgba((Join-Path $propDir "$Stem-$nm.png"), $pngs[$k], $cr[2], $cr[3])
  $P::Compose($restPx, $pngs[$k], $cr, $W)
  $pv = $props[$k].Pivot; $reach = $P::Reach($owner, $k, $W, $H, $pv[0], $pv[1]); $deg = $props[$k].Deg
  $mv = 2 * $reach * [Math]::Sin($deg * [Math]::PI / 180 / 2) * (2.0 / 3.0)
  $mpx = $P::Count($masks[$k]); $own = 0; foreach ($q in $owner) { if ($q -eq $k) { $own++ } }
  $rdOne = $P::Diff($srcPx, $restPx)
  $line = "prop=$nm crop=" + ($cr -join ',') + " pivot=" + ($pv[0]) + ',' + ($pv[1]) + " mask_px=$mpx reach_px=" + (Fmt $reach 'F1') + " fill_px=$own seam_dY=" + (Fmt ($P::SeamDY($basePx, $owner, $k, $W, $H))) + " rest_diff=$rdOne move_px@" + (Fmt $deg 'G') + "=" + (Fmt $mv 'F2') + " fill=" + $fillTag[$k]
  $line
}

if ($Preview) {
  New-Item -ItemType Directory -Force -Path $Preview | Out-Null
  $origBmp = $P::ToBmp($srcPx, $W, $H); $baseBmp = $P::ToBmp($basePx, $W, $H)
  $cov = $srcPx.Clone(); for ($i = 0; $i -lt $owner.Length; $i++) { if ($owner[$i] -ge 0) { $j = $i * 4; $cov[$j] = 255; $cov[$j + 1] = 0; $cov[$j + 2] = 255 } }
  $P::SaveRgb((Join-Path $Preview "${Stem}_covered.png"), $cov, $W, $H)
  $P::SaveRgb((Join-Path $Preview "${Stem}_base.png"), $basePx, $W, $H)
  $swung = @{}
  foreach ($sign in @(-1, 1)) {
    $full = New-Object System.Drawing.Bitmap $W, $H, ([System.Drawing.Imaging.PixelFormat]::Format32bppArgb)
    $g = [System.Drawing.Graphics]::FromImage($full); $g.DrawImage($baseBmp, 0, 0, $W, $H); $g.InterpolationMode = 'HighQualityBicubic'; $g.PixelOffsetMode = 'HighQuality'
    for ($k = 0; $k -lt $props.Count; $k++) {
      $pb = $P::ToBmp($pngs[$k], $crops[$k][2], $crops[$k][3]); $pv = $props[$k].Pivot
      $g.ResetTransform(); $g.TranslateTransform([single]$pv[0], [single]$pv[1]); $g.RotateTransform([single]($sign * $props[$k].Deg)); $g.TranslateTransform([single](-$pv[0]), [single](-$pv[1]))
      $g.DrawImage($pb, $crops[$k][0], $crops[$k][1], $crops[$k][2], $crops[$k][3]); $pb.Dispose()
    }
    $g.Dispose(); $swung[$sign] = $full
    $sc = New-Object System.Drawing.Bitmap 1280, 720, ([System.Drawing.Imaging.PixelFormat]::Format24bppRgb)
    $g2 = [System.Drawing.Graphics]::FromImage($sc); $g2.InterpolationMode = 'HighQualityBicubic'; $g2.PixelOffsetMode = 'HighQuality'; $g2.DrawImage($full, 0, 0, 1280, 720); $g2.Dispose()
    $tag = if ($sign -lt 0) { 'minus' } else { 'plus' }
    $sc.Save((Join-Path $Preview "${Stem}_screen_$tag.png"), [System.Drawing.Imaging.ImageFormat]::Png); $sc.Dispose()
  }
  for ($k = 0; $k -lt $props.Count; $k++) {
    $cr = $crops[$k]; $nm = $props[$k].Name; $zx = [Math]::Max(0, $cr[0] - 8); $zy = [Math]::Max(0, $cr[1] - 8); $zw2 = [Math]::Min($W - $zx, $cr[2] + 16); $zh2 = [Math]::Min($H - $zy, $cr[3] + 16)
    $P::Zoom($origBmp, $zx, $zy, $zw2, $zh2, 4, (Join-Path $Preview "$Stem-$nm-zoom1_orig.png"))
    $P::Zoom($baseBmp, $zx, $zy, $zw2, $zh2, 4, (Join-Path $Preview "$Stem-$nm-zoom2_base.png"))
    $P::Zoom($swung[-1], $zx, $zy, $zw2, $zh2, 4, (Join-Path $Preview "$Stem-$nm-zoom3_minus.png"))
    $P::Zoom($swung[1], $zx, $zy, $zw2, $zh2, 4, (Join-Path $Preview "$Stem-$nm-zoom4_plus.png"))
  }
  $origBmp.Dispose(); $baseBmp.Dispose(); $swung[-1].Dispose(); $swung[1].Dispose()
}
