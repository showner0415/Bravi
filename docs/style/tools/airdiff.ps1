param([string]$Base, [string]$Img, [string[]]$Calm = @('393', '887'))
# G11 7456: luma difference of two 1280x720 stage shots (8-bit sRGB luma, 0.2126R + 0.7152G + 0.0722B).
# Prints: diff_max diff_mean_pct (mean / 255 * 100) diff_px (pixels differing by more than 0.5) calm_max (largest difference in the calm columns x0..x1-1, all rows).
# ASCII only (Windows PowerShell 5.1).
Add-Type -AssemblyName System.Drawing
if (-not ('AirDiff' -as [type])) {
Add-Type -ReferencedAssemblies System.Drawing -TypeDefinition @'
using System; using System.Drawing; using System.Drawing.Imaging; using System.Runtime.InteropServices;
public static class AirDiff {
  static byte[] Load(string p, out int st, out int w, out int h) { var b = new Bitmap(p); w = b.Width; h = b.Height; var d = b.LockBits(new Rectangle(0, 0, w, h), ImageLockMode.ReadOnly, PixelFormat.Format24bppRgb); st = d.Stride; var a = new byte[st * h]; Marshal.Copy(d.Scan0, a, 0, a.Length); b.UnlockBits(d); b.Dispose(); return a; }
  public static int[] Size(string p) { using (var b = new Bitmap(p)) { return new int[] { b.Width, b.Height }; } }
  public static string Run(string pa, string pb, int c0, int c1) {
    int sa, wa, ha, sb, wb, hb; var a = Load(pa, out sa, out wa, out ha); var b = Load(pb, out sb, out wb, out hb);
    double mx = 0, sum = 0, cm = 0; long n = 0;
    for (int y = 0; y < ha; y++) for (int x = 0; x < wa; x++) {
      int ia = y * sa + x * 3, ib = y * sb + x * 3;
      double la = 0.2126 * a[ia + 2] + 0.7152 * a[ia + 1] + 0.0722 * a[ia];
      double lb = 0.2126 * b[ib + 2] + 0.7152 * b[ib + 1] + 0.0722 * b[ib];
      double d = Math.Abs(la - lb);
      if (d > mx) mx = d; sum += d; if (d > 0.5) n++;
      if (x >= c0 && x < c1 && d > cm) cm = d;
    }
    return string.Format(System.Globalization.CultureInfo.InvariantCulture, "diff_max={0:0.##} diff_mean_pct={1:F3} diff_px={2} calm_max={3:0.##}", mx, sum / (wa * ha) / 255.0 * 100.0, n, cm);
  }
}
'@
}
if (-not $Base -or -not $Img) { 'ERROR usage: airdiff.ps1 -Base <png> -Img <png> [-Calm x0,x1]'; exit 2 }
foreach ($f in @($Base, $Img)) {
  if (-not (Test-Path -LiteralPath $f)) { "ERROR missing $f"; exit 2 }
  $s = [AirDiff]::Size((Resolve-Path -LiteralPath $f).Path)
  if ($s[0] -ne 1280 -or $s[1] -ne 720) { "ERROR size=$($s[0])x$($s[1]) is not 1280x720 ($f)"; exit 2 }
}
$p = ($Calm -join ',').Split(',')
[AirDiff]::Run((Resolve-Path -LiteralPath $Base).Path, (Resolve-Path -LiteralPath $Img).Path, [int]$p[0], [int]$p[1])
