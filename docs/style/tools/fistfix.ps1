param(
  [Parameter(Mandatory = $true)][ValidateSet('mirror', 'fit')][string]$Mode,
  [Parameter(Mandatory = $true)][string]$Ref,        # old fist PNG (arm_up_fist.png): the grid and the alpha the numbers are measured against
  [Parameter(Mandatory = $true)][string]$Out,
  [Parameter(Mandatory = $true)][string[]]$RefJoint, # x,y joint of the old fist layer (quoted "x,y" or bare x,y both work)
  [Parameter(Mandatory = $true)][double]$Units,      # units_per_px of the fist layer (old and new share it)
  [string]$Src = '',                                 # fit: the newly generated fist PNG; mirror: defaults to -Ref
  [string[]]$OutJoint = @(),                          # fit: joint written for the new fist (default = -RefJoint; pass the mirrored joint after a mirror)
  [string]$Sword = '', [string[]]$SwordJoint = @(), [double]$SwordUnits = 0,   # knocked sword layer (arm_knocked.layers[0]) for grip
  [double]$Scale = 1.0, [double]$Dx = 0, [double]$Dy = 0,                    # fit: tuning of the uniform scale and the centre shift
  [string]$Repo = ''                                 # default: three folders above this script
)
# Plan G06g 8459 (ASCII only: Windows PowerShell 5.1 reads BOM-less files as ANSI).
#   fistfix.ps1 -Mode mirror -Ref <arm_up_fist.png> -Out <new png> -RefJoint 66.5,368.9 -Units 0.38 -Sword <arm_knocked_sword.png> -SwordJoint 76.5,919.9 -SwordUnits 0.38
#   fistfix.ps1 -Mode fit    -Ref <arm_up_fist.png> -Src <generated.png> -Out <new png> -RefJoint ... -Units ... [-OutJoint x,y] [-Sword ...]
# Output line: fistfix,<mode>,out=,size=WxH,joint=(x,y),cover=,grip=,[clipped=,scale=,dx=,dy=,]verdict=
#   mirror: verdict OK when cover >= 0.90 and grip >= 0.90 (grip=na or nosword is NG: no rung "a" without a measured grip)
#   fit:    verdict OK when cover >= 0.95 and clipped <= 0.02 (grip is INFO only)
# Exit codes: 0 measured (verdict is in the line), 1 bad input, 3 refused to overwrite an input.
# Coordinates: all numbers are measured on the old fist canvas grid after matching joints (plan 8459 "number coordinates").
$ErrorActionPreference = 'Stop'
# $PSScriptRoot is empty inside param() defaults under "powershell -File" (5.1), so the default is filled here.
if (-not $Repo) { $Repo = Join-Path $PSScriptRoot '..\..\..' }
$Repo = [IO.Path]::GetFullPath($Repo).TrimEnd('\')
function Resolve-Arg([string]$p) { if (-not $p) { return '' }; if ([IO.Path]::IsPathRooted($p)) { return [IO.Path]::GetFullPath($p) }; return [IO.Path]::GetFullPath((Join-Path $Repo $p)) }
function Parse-Pair([string[]]$s, [string]$what) {
  $t = ($s -join ',').Split(','); if ($t.Count -ne 2) { throw "fistfix: $what must be x,y" }
  return ,@([double]::Parse($t[0], [Globalization.CultureInfo]::InvariantCulture), [double]::Parse($t[1], [Globalization.CultureInfo]::InvariantCulture))
}
$refP = Resolve-Arg $Ref; $outP = Resolve-Arg $Out
$srcP = if ($Src) { Resolve-Arg $Src } else { $refP }
$swP = Resolve-Arg $Sword
# overwrite guard (D2): the output may not be any input path (case-insensitive, full path), checked before anything is read or written
foreach ($in in @($refP, $srcP, $swP)) {
  if ($in -and [string]::Equals($in, $outP, [StringComparison]::OrdinalIgnoreCase)) { [Console]::Error.WriteLine("fistfix: refused, -Out equals an input path: $outP"); exit 3 }
}
foreach ($in in @($refP, $srcP)) { if (-not (Test-Path -LiteralPath $in)) { [Console]::Error.WriteLine("fistfix: missing $in"); exit 1 } }
if ($swP -and -not (Test-Path -LiteralPath $swP)) { [Console]::Error.WriteLine("fistfix: missing $swP"); exit 1 }
$rj = Parse-Pair $RefJoint '-RefJoint'
$oj = if ($OutJoint.Count -gt 0) { Parse-Pair $OutJoint '-OutJoint' } else { $rj }
$sj = @(0.0, 0.0); if ($swP) { if ($SwordJoint.Count -eq 0 -or $SwordUnits -le 0) { [Console]::Error.WriteLine('fistfix: -Sword needs -SwordJoint and -SwordUnits'); exit 1 }; $sj = Parse-Pair $SwordJoint '-SwordJoint' }
New-Item -ItemType Directory -Force -Path ([IO.Path]::GetDirectoryName($outP)) | Out-Null
Add-Type -AssemblyName System.Drawing
if (-not ('FistFix' -as [type])) {
Add-Type -ReferencedAssemblies System.Drawing -TypeDefinition @'
using System; using System.Drawing; using System.Drawing.Imaging; using System.Globalization; using System.Runtime.InteropServices;
public static class FistFix {
  public static void Load(string p, out byte[] a, out int w, out int h) {
    using (var b = new Bitmap(p)) {
      w = b.Width; h = b.Height;
      var d = b.LockBits(new Rectangle(0, 0, w, h), ImageLockMode.ReadOnly, PixelFormat.Format32bppArgb);
      var raw = new byte[d.Stride * h]; Marshal.Copy(d.Scan0, raw, 0, raw.Length); int st = d.Stride; b.UnlockBits(d);
      a = new byte[w * h * 4]; for (int y = 0; y < h; y++) Buffer.BlockCopy(raw, y * st, a, y * w * 4, w * 4);
    }
  }
  public static void Save(string p, byte[] a, int w, int h) {
    using (var b = new Bitmap(w, h, PixelFormat.Format32bppArgb)) {
      var d = b.LockBits(new Rectangle(0, 0, w, h), ImageLockMode.WriteOnly, PixelFormat.Format32bppArgb);
      for (int y = 0; y < h; y++) Marshal.Copy(a, y * w * 4, new IntPtr(d.Scan0.ToInt64() + (long)y * d.Stride), w * 4);
      b.UnlockBits(d); b.Save(p, ImageFormat.Png);
    }
  }
  static bool Bbox(byte[] a, int w, int h, out int x0, out int y0, out int x1, out int y1) {
    x0 = w; y0 = h; x1 = -1; y1 = -1;
    for (int y = 0; y < h; y++) for (int x = 0; x < w; x++) if (a[(y * w + x) * 4 + 3] >= 128) { if (x < x0) x0 = x; if (x > x1) x1 = x; if (y < y0) y0 = y; if (y > y1) y1 = y; }
    return x1 >= 0;
  }
  // bilinear on premultiplied colour; outside the image is transparent
  static void Sample(byte[] s, int w, int h, double sx, double sy, byte[] o, int oi) {
    double fx = sx - 0.5, fy = sy - 0.5; int ix = (int)Math.Floor(fx), iy = (int)Math.Floor(fy); double tx = fx - ix, ty = fy - iy;
    double b = 0, g = 0, r = 0, al = 0;
    for (int j = 0; j < 2; j++) for (int i = 0; i < 2; i++) {
      int x = ix + i, y = iy + j; if (x < 0 || y < 0 || x >= w || y >= h) continue;
      double wt = (i == 0 ? 1 - tx : tx) * (j == 0 ? 1 - ty : ty); int q = (y * w + x) * 4; double a = s[q + 3] / 255.0;
      b += wt * s[q] * a; g += wt * s[q + 1] * a; r += wt * s[q + 2] * a; al += wt * a;
    }
    if (al <= 0.5 / 255.0) { o[oi] = 0; o[oi + 1] = 0; o[oi + 2] = 0; o[oi + 3] = 0; return; }
    o[oi] = Cl(b / al); o[oi + 1] = Cl(g / al); o[oi + 2] = Cl(r / al); o[oi + 3] = Cl(al * 255.0);
  }
  static byte Cl(double v) { if (v < 0) return 0; if (v > 255) return 255; return (byte)Math.Round(v); }
  static string F(double v) { return v.ToString("F3", CultureInfo.InvariantCulture); }
  static string F2(double v) { return v.ToString("F2", CultureInfo.InvariantCulture); }

  public static string Run(string mode, string refP, string srcP, string outP, string swP, double rjx, double rjy, double ru, double sjx, double sjy, double su,
      double ojx, double ojy, double adj, double adx, double ady) {
    byte[] rf, src; int W, H, SW, SH; Load(refP, out rf, out W, out H); Load(srcP, out src, out SW, out SH);
    byte[] o; double clipped = 0, scale = 0, dx = 0, dy = 0;
    if (mode == "mirror") {
      o = new byte[W * H * 4]; ojx = W - rjx; ojy = rjy;
      for (int y = 0; y < H; y++) for (int x = 0; x < W; x++) Buffer.BlockCopy(rf, (y * W + (W - 1 - x)) * 4, o, (y * W + x) * 4, 4);
    } else {
      int rx0, ry0, rx1, ry1, sx0, sy0, sx1, sy1;
      if (!Bbox(rf, W, H, out rx0, out ry0, out rx1, out ry1)) throw new Exception("old fist has no opaque pixel");
      if (!Bbox(src, SW, SH, out sx0, out sy0, out sx1, out sy1)) throw new Exception("new fist has no opaque pixel");
      double rw = rx1 - rx0 + 1, rh = ry1 - ry0 + 1, sw = sx1 - sx0 + 1, sh = sy1 - sy0 + 1;
      scale = Math.Sqrt(rw * rw + rh * rh) / Math.Sqrt(sw * sw + sh * sh) * adj;   // uniform scale matching the alpha-box diagonal
      double rcx = rx0 + rw / 2.0, rcy = ry0 + rh / 2.0, scx = sx0 + sw / 2.0, scy = sy0 + sh / 2.0;
      dx = adx; dy = ady;
      o = new byte[W * H * 4];
      for (int Y = 0; Y < H; Y++) for (int X = 0; X < W; X++) Sample(src, SW, SH, scx + (X + 0.5 - rcx - dx) / scale, scy + (Y + 0.5 - rcy - dy) / scale, o, (Y * W + X) * 4);
      long tot = 0, cut = 0;
      for (int y = 0; y < SH; y++) for (int x = 0; x < SW; x++) if (src[(y * SW + x) * 4 + 3] >= 128) {
        tot++; double px = rcx + dx + (x + 0.5 - scx) * scale, py = rcy + dy + (y + 0.5 - scy) * scale;
        if (px < 0 || py < 0 || px >= W || py >= H) cut++;
      }
      clipped = tot > 0 ? (double)cut / tot : 0;
    }
    Save(outP, o, W, H);
    // cover: old opaque cells that are also opaque in the new fist, new fist read at the cell with joints matched (backward map)
    var aOld = new bool[W * H]; var aNew = new bool[W * H]; long nOld = 0, nBoth = 0;
    for (int y = 0; y < H; y++) for (int x = 0; x < W; x++) {
      int i = y * W + x; if (rf[i * 4 + 3] < 128) continue; aOld[i] = true; nOld++;
      int nx = (int)Math.Floor(x + 0.5 - rjx + ojx), ny = (int)Math.Floor(y + 0.5 - rjy + ojy);
      if (nx >= 0 && ny >= 0 && nx < W && ny < H && o[(ny * W + nx) * 4 + 3] >= 128) { aNew[i] = true; nBoth++; }
    }
    double cover = nOld > 0 ? (double)nBoth / nOld : 0;
    string grip = "nosword"; double gripV = -1;
    if (swP.Length > 0) {
      byte[] sw; int KW, KH; Load(swP, out sw, out KW, out KH);
      var sset = new bool[W * H];
      for (int y = 0; y < KH; y++) for (int x = 0; x < KW; x++) if (sw[(y * KW + x) * 4 + 3] >= 128) {
        int cx = (int)Math.Floor((x + 0.5 - sjx) * su / ru + rjx), cy = (int)Math.Floor((y + 0.5 - sjy) * su / ru + rjy);
        if (cx >= 0 && cy >= 0 && cx < W && cy < H) sset[cy * W + cx] = true;
      }
      long d = 0, n = 0; for (int i = 0; i < W * H; i++) if (sset[i] && aOld[i]) { d++; if (aNew[i]) n++; }
      if (d == 0) grip = "na"; else { gripV = (double)n / d; grip = F(gripV); }
    }
    string line = "fistfix," + mode + ",out=" + System.IO.Path.GetFileName(outP) + ",size=" + W + "x" + H + ",joint=(" + F2(ojx) + "," + F2(ojy) + "),cover=" + F(cover) + ",grip=" + grip;
    bool ok;
    if (mode == "mirror") ok = cover >= 0.90 && gripV >= 0.90;
    else { line += ",clipped=" + F(clipped) + ",scale=" + F(scale) + ",dx=" + F2(dx) + ",dy=" + F2(dy); ok = cover >= 0.95 && clipped <= 0.02; }
    return line + ",verdict=" + (ok ? "OK" : "NG");
  }
}
'@
}
try {
  $line = [FistFix]::Run($Mode, $refP, $srcP, $outP, $swP, $rj[0], $rj[1], $Units, $sj[0], $sj[1], $SwordUnits, $oj[0], $oj[1], $Scale, $Dx, $Dy)
} catch { [Console]::Error.WriteLine("fistfix: $($_.Exception.Message)"); exit 1 }
$line
exit 0
