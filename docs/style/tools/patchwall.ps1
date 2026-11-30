param(
  [Parameter(Mandatory)][string]$Src,
  [Parameter(Mandatory)][string]$Out,
  [Parameter(Mandatory)][string]$Boxes,
  [int]$Donor = 306,
  [string]$Band = '',
  [switch]$Verify
)
# plan 067 decision 1703: cover boxes of a room picture with clean wall taken from the SAME rows of a clean wall strip (the paper grain moves sideways only).
# -Boxes 'x0,y0,x1,y1;...' inclusive pixel boxes. A column x of a box takes the source column Donor + (x - (bandEnd + 1)); rows stay.
# -Band 'bx0,bx1,sy0,sy1': the columns bx0..bx1 of a box (the dashed edge strip of the wall) take (x, sy0 + ((y - boxY0) mod (sy1 - sy0 + 1))) - rows of that same strip
# that carry no shelf ink - so the dashed strip is kept and not smeared. Without -Band the whole box width moves from the donor strip.
# -Verify: pixels outside the boxes equal the source byte for byte, pixels inside equal the expected moved pixel, and the seam (4 columns / rows each side)
# has a mean Y difference of at most 0.01. The source file is never written. ASCII only; absolute paths only.
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Drawing
if (-not ('PatchWallTool' -as [type])) {
Add-Type -ReferencedAssemblies System.Drawing -TypeDefinition @'
using System; using System.Drawing; using System.Drawing.Imaging; using System.Collections.Generic; using System.Runtime.InteropServices; using System.Globalization;
public static class PatchWallTool {
  public static int W, H, St;
  public static byte[] Load(string p) {
    var b0 = new Bitmap(p); var b = new Bitmap(b0.Width, b0.Height, PixelFormat.Format32bppArgb);
    using (var g = Graphics.FromImage(b)) { g.CompositingMode = System.Drawing.Drawing2D.CompositingMode.SourceCopy; g.DrawImage(b0, 0, 0, b0.Width, b0.Height); }
    b0.Dispose(); W = b.Width; H = b.Height;
    var d = b.LockBits(new Rectangle(0, 0, W, H), ImageLockMode.ReadOnly, PixelFormat.Format32bppArgb); St = d.Stride;
    var px = new byte[St * H]; Marshal.Copy(d.Scan0, px, 0, px.Length); b.UnlockBits(d); b.Dispose(); return px; }
  public static void Save(string p, byte[] px) {
    var b = new Bitmap(W, H, PixelFormat.Format32bppArgb);
    var d = b.LockBits(new Rectangle(0, 0, W, H), ImageLockMode.WriteOnly, PixelFormat.Format32bppArgb); Marshal.Copy(px, 0, d.Scan0, px.Length); b.UnlockBits(d);
    b.Save(p, ImageFormat.Png); b.Dispose(); }
  // (src x, src y) for a target pixel of a box; band columns first
  public static void Map(int x, int y, int[] box, int donor, int[] band, out int sx, out int sy) {
    sy = y; sx = x;
    if (band != null && x >= band[0] && x <= band[1]) { int n = band[3] - band[2] + 1; sx = x; sy = band[2] + ((y - box[1]) % n); }
    else { int bend = band != null ? band[1] : box[0] - 1; sx = donor + (x - (bend + 1)); }
  }
  public static byte[] Patch(byte[] src, List<int[]> boxes, int donor, int[] band) {
    var o = (byte[])src.Clone();
    foreach (var bx in boxes) for (int y = bx[1]; y <= bx[3]; y++) for (int x = bx[0]; x <= bx[2]; x++) {
      int sx, sy; Map(x, y, bx, donor, band, out sx, out sy); int i = y * St + x * 4, k = sy * St + sx * 4;
      o[i] = src[k]; o[i + 1] = src[k + 1]; o[i + 2] = src[k + 2]; o[i + 3] = src[k + 3]; }
    return o; }
  public static double Y(byte[] p, int x, int y) { int i = y * St + x * 4; return (0.2126 * p[i + 2] + 0.7152 * p[i + 1] + 0.0722 * p[i]) / 255.0; }
  public static double MeanY(byte[] p, int x0, int x1, int y0, int y1) { double s = 0; int n = 0; for (int y = y0; y <= y1; y++) for (int x = x0; x <= x1; x++) { s += Y(p, x, y); n++; } return n == 0 ? 0 : s / n; }
  // the farthest a donor pixel is from the wall's own median colour (a clean strip stays small)
  public static double DonorMaxDev(byte[] p, List<int[]> boxes, int donor, int[] band) {
    double r = 0, g = 0, b = 0; int n = 0; var list = new List<int[]>();
    foreach (var bx in boxes) for (int y = bx[1]; y <= bx[3]; y++) for (int x = (band != null ? band[1] + 1 : bx[0]); x <= bx[2]; x++) { int sx, sy; Map(x, y, bx, donor, band, out sx, out sy); int k = sy * St + sx * 4; list.Add(new int[] { p[k + 2], p[k + 1], p[k] }); r += p[k + 2]; g += p[k + 1]; b += p[k]; n++; }
    r /= n; g /= n; b /= n; double mx = 0; foreach (var c in list) { double d = Math.Sqrt((c[0] - r) * (c[0] - r) + (c[1] - g) * (c[1] - g) + (c[2] - b) * (c[2] - b)); if (d > mx) mx = d; } return mx; }
}
'@
}
function Parse-Boxes([string]$s) { $l = New-Object 'System.Collections.Generic.List[int[]]'; foreach ($t in ($s -split ';')) { if ($t.Trim() -eq '') { continue }; $v = @($t.Split(',') | ForEach-Object { [int]$_ }); $l.Add([int[]]$v) }; , $l }
$boxList = Parse-Boxes $Boxes
$bandArr = $null; if ($Band) { $bandArr = [int[]]@($Band.Split(',') | ForEach-Object { [int]$_ }) }
$P = [PatchWallTool]
$srcPx = $P::Load($Src); $w = $P::W; $h = $P::H
$outPx = $P::Patch($srcPx, $boxList, $Donor, $bandArr)
$P::Save($Out, $outPx)
"patchwall,{0},{1}x{2},boxes {3},donor {4},band {5}" -f (Split-Path $Out -Leaf), $w, $h, $boxList.Count, $Donor, $(if ($bandArr) { $Band } else { "none" })
"donor_max_dev,{0:N1}" -f $P::DonorMaxDev($srcPx, $boxList, $Donor, $bandArr)
if ($Verify) {
  $chk = $P::Load($Out)
  if ($P::W -ne $w -or $P::H -ne $h) { 'FAIL size'; exit 1 }
  $st = $P::St; $inside = New-Object 'bool[]' ($w * $h)
  foreach ($bx in $boxList) { for ($y = $bx[1]; $y -le $bx[3]; $y++) { for ($x = $bx[0]; $x -le $bx[2]; $x++) { $inside[$y * $w + $x] = $true } } }
  $outsideBad = 0; for ($y = 0; $y -lt $h; $y++) { for ($x = 0; $x -lt $w; $x++) { if (-not $inside[$y * $w + $x]) { $i = $y * $st + $x * 4; if ($srcPx[$i] -ne $chk[$i] -or $srcPx[$i + 1] -ne $chk[$i + 1] -or $srcPx[$i + 2] -ne $chk[$i + 2] -or $srcPx[$i + 3] -ne $chk[$i + 3]) { $outsideBad++ } } } }
  $insideBad = 0; foreach ($bx in $boxList) { for ($y = $bx[1]; $y -le $bx[3]; $y++) { for ($x = $bx[0]; $x -le $bx[2]; $x++) { $sx = 0; $sy = 0; $m = $P::Map($x, $y, $bx, $Donor, $bandArr, [ref]$sx, [ref]$sy); $i = $y * $st + $x * 4; $k = $sy * $st + $sx * 4; if ($chk[$i] -ne $srcPx[$k] -or $chk[$i + 1] -ne $srcPx[$k + 1] -or $chk[$i + 2] -ne $srcPx[$k + 2]) { $insideBad++ } } } }
  $seam = 0.0
  foreach ($bx in $boxList) {
    $cx0 = $(if ($bandArr) { $bandArr[1] + 1 } else { $bx[0] })
    $r = [Math]::Abs($P::MeanY($chk, $bx[2] - 3, $bx[2], $bx[1], $bx[3]) - $P::MeanY($chk, $bx[2] + 1, $bx[2] + 4, $bx[1], $bx[3]))
    $t = [Math]::Abs($P::MeanY($chk, $cx0, $bx[2], $bx[1] - 4, $bx[1] - 1) - $P::MeanY($chk, $cx0, $bx[2], $bx[1], $bx[1] + 3))
    $b = [Math]::Abs($P::MeanY($chk, $cx0, $bx[2], $bx[3] - 3, $bx[3]) - $P::MeanY($chk, $cx0, $bx[2], $bx[3] + 1, $bx[3] + 4))
    "seam,box {0},right {1:N4},top {2:N4},bottom {3:N4}" -f ($bx -join ','), $r, $t, $b
    $seam = [Math]::Max($seam, [Math]::Max($r, [Math]::Max($t, $b)))
  }
  "verify,outside_diff {0},inside_diff {1},seam_max {2:N4}" -f $outsideBad, $insideBad, $seam
  if ($outsideBad -eq 0 -and $insideBad -eq 0 -and $seam -le 0.01) { 'PASS' } else { 'FAIL'; exit 1 }
}
