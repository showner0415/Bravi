param([string]$Stem, [string]$Spec, [string]$Out, [string]$Preview, [string[]]$Calm = @())
# G11 7456: stage air mask tool. Paints a 640x360 RGB mask (R light+dust, G glint, B mist) from a per-stage spec (.psd1)
# over assets\art\stages\<Stem>.png (1920x1080), and measures the strength bound of 7455 with the same 7x7 window as tests/stage_motion_tests.gd.
# Spec: Regions = @( @{ Channel='R'|'G'|'B'; Box=@(x,y,w,h) (1280 screen px); Colors=@('3E4A55',..) (empty = whole box); Tol=<rgb distance>; Feather=<px> } ..)
#       optional LayerColors = @{ light=..; dust=..; glint=..; mist=.. } (hex) -> D_* lines; optional Values = @{ light_amp=..; dust_alpha=..; glint_alpha=..; mist_alpha=.. } -> bound_* lines.
# -Calm 393,887 : screen x band forced to 0 (mask columns floor(x0/2)..ceil(x1/2)), ramping back in over 24 screen px outside it.
# ASCII only (Windows PowerShell 5.1).
Add-Type -AssemblyName System.Drawing
if (-not ('AirMask' -as [type])) {
Add-Type -ReferencedAssemblies System.Drawing -TypeDefinition @'
using System; using System.Collections.Generic; using System.Drawing; using System.Drawing.Imaging; using System.Runtime.InteropServices;
public class AirRegion { public int Ch; public double X, Y, W, H, Tol, Feather; public int[] Cols = new int[0]; }
public static class AirMask {
  const int MW = 640, MH = 360;
  static float Lum(double r, double g, double b) { return (float)(0.2126 * r + 0.7152 * g + 0.0722 * b); }
  static void Save(string path, byte[] rgb) {
    var bmp = new Bitmap(MW, MH, PixelFormat.Format24bppRgb);
    var d = bmp.LockBits(new Rectangle(0, 0, MW, MH), ImageLockMode.WriteOnly, PixelFormat.Format24bppRgb);
    var row = new byte[MW * 3];
    for (int y = 0; y < MH; y++) {
      for (int x = 0; x < MW; x++) { int k = (y * MW + x) * 3; row[x * 3] = rgb[k + 2]; row[x * 3 + 1] = rgb[k + 1]; row[x * 3 + 2] = rgb[k]; }
      Marshal.Copy(row, 0, new IntPtr(d.Scan0.ToInt64() + (long)y * d.Stride), row.Length);
    }
    bmp.UnlockBits(d); bmp.Save(path, ImageFormat.Png); bmp.Dispose();
  }
  public static string Run(string stage, List<AirRegion> regs, bool haveCalm, int calmLo, int calmHi, double[] layerY, double[] vals, string outPng, string prevPng) {
    var src = new Bitmap(stage); int ow = src.Width, oh = src.Height;
    if (ow % MW != 0 || oh % MH != 0 || ow / MW != oh / MH) { src.Dispose(); return "ERROR size=" + ow + "x" + oh + " is not a multiple of 640x360"; }
    var sd = src.LockBits(new Rectangle(0, 0, ow, oh), ImageLockMode.ReadOnly, PixelFormat.Format24bppRgb);
    var raw = new byte[sd.Stride * oh]; Marshal.Copy(sd.Scan0, raw, 0, raw.Length); int st = sd.Stride; src.UnlockBits(sd); src.Dispose();
    int bx = ow / MW, by = oh / MH;
    var lum = new float[ow * oh];
    for (int y = 0; y < oh; y++) for (int x = 0; x < ow; x++) { int i = y * st + x * 3; lum[y * ow + x] = Lum(raw[i + 2], raw[i + 1], raw[i]); }
    // 3x3 box mean, used only to pick the places to paint.
    var mean = new double[MW * MH * 3];
    for (int j = 0; j < MH; j++) for (int i = 0; i < MW; i++) {
      double r = 0, g = 0, b = 0;
      for (int y = by * j; y < by * j + by; y++) for (int x = bx * i; x < bx * i + bx; x++) { int k = y * st + x * 3; r += raw[k + 2]; g += raw[k + 1]; b += raw[k]; }
      int n = bx * by; int o = (j * MW + i) * 3; mean[o] = r / n; mean[o + 1] = g / n; mean[o + 2] = b / n;
    }
    var v = new double[3][]; for (int c = 0; c < 3; c++) v[c] = new double[MW * MH];
    foreach (var rg in regs) {
      for (int j = 0; j < MH; j++) for (int i = 0; i < MW; i++) {
        double cx = i * 2 + 1, cy = j * 2 + 1;
        if (cx < rg.X || cx > rg.X + rg.W || cy < rg.Y || cy > rg.Y + rg.H) continue;
        int o = (j * MW + i) * 3;
        if (rg.Cols.Length > 0) {
          bool hit = false;
          for (int q = 0; q + 2 < rg.Cols.Length; q += 3) {
            double dr = mean[o] - rg.Cols[q], dg = mean[o + 1] - rg.Cols[q + 1], db = mean[o + 2] - rg.Cols[q + 2];
            if (Math.Sqrt(dr * dr + dg * dg + db * db) <= rg.Tol) { hit = true; break; }
          }
          if (!hit) continue;
        }
        double f = 1.0;
        if (rg.Feather > 0) { double dist = Math.Min(Math.Min(cx - rg.X, rg.X + rg.W - cx), Math.Min(cy - rg.Y, rg.Y + rg.H - cy)); f = Math.Max(0.0, Math.Min(1.0, dist / rg.Feather)); }
        int p = j * MW + i; if (f > v[rg.Ch][p]) v[rg.Ch][p] = f;
      }
    }
    for (int p = 0; p < MW * MH; p++) {
      int best = 0; for (int c = 1; c < 3; c++) if (v[c][p] > v[best][p]) best = c;
      for (int c = 0; c < 3; c++) if (c != best) v[c][p] = 0;
    }
    if (haveCalm) {
      for (int j = 0; j < MH; j++) for (int i = 0; i < MW; i++) {
        double f = 1.0;
        if (i >= calmLo && i <= calmHi) f = 0.0;
        else { double d = (i < calmLo ? calmLo - i : i - calmHi) * 2.0; f = Math.Min(1.0, d / 24.0); }
        for (int c = 0; c < 3; c++) v[c][j * MW + i] *= f;
      }
    }
    var mask = new byte[MW * MH * 3];
    for (int p = 0; p < MW * MH; p++) for (int c = 0; c < 3; c++) mask[p * 3 + c] = (byte)Math.Round(v[c][p] * 255.0);
    var sb = new System.Text.StringBuilder();
    int[] cnt = new int[3]; int calmNz = 0;
    for (int p = 0; p < MW * MH; p++) {
      for (int c = 0; c < 3; c++) if (mask[p * 3 + c] > 0) cnt[c]++;
      int i = p % MW; if (i >= calmLo && i <= calmHi && haveCalm && (mask[p * 3] > 0 || mask[p * 3 + 1] > 0 || mask[p * 3 + 2] > 0)) calmNz++;
    }
    double tot = MW * MH;
    sb.AppendFormat("cover_R={0:F4} cover_G={1:F4} cover_B={2:F4}\n", cnt[0] / tot, cnt[1] / tot, cnt[2] / tot);
    if (layerY != null || vals != null) {
      // 7455 window: block +-2 original pixels, row pass then column pass, same as the test.
      var rmin = new float[oh * MW]; var rmax = new float[oh * MW];
      for (int y = 0; y < oh; y++) for (int i = 0; i < MW; i++) {
        float lo = 1000f, hi = -1000f;
        for (int x = Math.Max(0, bx * i - 2); x <= Math.Min(ow - 1, bx * i + bx - 1 + 2); x++) { float q = lum[y * ow + x]; if (q < lo) lo = q; if (q > hi) hi = q; }
        rmin[y * MW + i] = lo; rmax[y * MW + i] = hi;
      }
      var ymin = new float[MW * MH]; var ymax = new float[MW * MH];
      for (int j = 0; j < MH; j++) for (int i = 0; i < MW; i++) {
        float lo = 1000f, hi = -1000f;
        for (int y = Math.Max(0, by * j - 2); y <= Math.Min(oh - 1, by * j + by - 1 + 2); y++) { float a = rmin[y * MW + i], b = rmax[y * MW + i]; if (a < lo) lo = a; if (b > hi) hi = b; }
        ymin[j * MW + i] = lo; ymax[j * MW + i] = hi;
      }
      double[] dm = new double[4] { -1, -1, -1, -1 };
      double bmax = 0, bsum = 0;
      for (int p = 0; p < MW * MH; p++) {
        double lo = ymin[p], hi = ymax[p];
        double[] d = new double[4];
        if (layerY != null) {
          for (int k = 0; k < 4; k++) d[k] = Math.Max(Math.Abs(layerY[k] - lo), Math.Abs(layerY[k] - hi));
          d[0] = Math.Max(d[0], hi);
          if (mask[p * 3] > 0) { dm[0] = Math.Max(dm[0], d[0]); dm[1] = Math.Max(dm[1], d[1]); }
          if (mask[p * 3 + 1] > 0) dm[2] = Math.Max(dm[2], d[2]);
          if (mask[p * 3 + 2] > 0) dm[3] = Math.Max(dm[3], d[3]);
        }
        if (vals != null && layerY != null) {
          double r = mask[p * 3] / 255.0, g = mask[p * 3 + 1] / 255.0, b = mask[p * 3 + 2] / 255.0;
          double bv = vals[0] * r * d[0] + vals[1] * r * d[1] + vals[2] * g * d[2] + vals[3] * b * d[3];
          bsum += bv; if (bv > bmax) bmax = bv;
        }
      }
      if (layerY != null) sb.AppendFormat("D_light={0:F2} D_dust={1:F2} D_glint={2:F2} D_mist={3:F2}\n", Math.Max(dm[0], 0), Math.Max(dm[1], 0), Math.Max(dm[2], 0), Math.Max(dm[3], 0));
      else sb.Append("D_light=n/a D_dust=n/a D_glint=n/a D_mist=n/a\n");
      if (vals != null && layerY != null) sb.AppendFormat("bound_max={0:F3} bound_mean={1:F3}\n", bmax, bsum / tot);
      else sb.Append("bound_max=n/a bound_mean=n/a\n");
    } else {
      sb.Append("D_light=n/a D_dust=n/a D_glint=n/a D_mist=n/a\nbound_max=n/a bound_mean=n/a\n");
    }
    sb.AppendFormat("calm_nonzero={0}", calmNz);
    Save(outPng, mask);
    if (prevPng != null && prevPng != "") {
      var pv = new byte[MW * MH * 3];
      for (int p = 0; p < MW * MH; p++) {
        double r = mean[p * 3], g = mean[p * 3 + 1], b = mean[p * 3 + 2];
        double a0 = 0.6 * mask[p * 3] / 255.0, a1 = 0.6 * mask[p * 3 + 1] / 255.0, a2 = 0.6 * mask[p * 3 + 2] / 255.0;
        r = r * (1 - a0) + 255 * a0; g = g * (1 - a0); b = b * (1 - a0);
        r = r * (1 - a1); g = g * (1 - a1) + 255 * a1; b = b * (1 - a1);
        r = r * (1 - a2); g = g * (1 - a2); b = b * (1 - a2) + 255 * a2;
        pv[p * 3] = (byte)Math.Round(Math.Min(255, r)); pv[p * 3 + 1] = (byte)Math.Round(Math.Min(255, g)); pv[p * 3 + 2] = (byte)Math.Round(Math.Min(255, b));
      }
      Save(prevPng, pv);
    }
    return sb.ToString();
  }
}
'@
}

function ConvertTo-Rgb([string]$hex) {
  $h = $hex.TrimStart('#')
  return @([Convert]::ToInt32($h.Substring(0, 2), 16), [Convert]::ToInt32($h.Substring(2, 2), 16), [Convert]::ToInt32($h.Substring(4, 2), 16))
}
function ConvertTo-Luma([string]$hex) {
  $c = ConvertTo-Rgb $hex
  return 0.2126 * $c[0] + 0.7152 * $c[1] + 0.0722 * $c[2]
}

if (-not $Stem -or -not $Spec -or -not $Out) { 'ERROR usage: airmask.ps1 -Stem <stage> -Spec <psd1> -Out <png> [-Preview <png>] [-Calm x0,x1]'; exit 2 }
$root = (Resolve-Path (Join-Path $PSScriptRoot '..\..\..')).Path
$stagePath = Join-Path $root "assets\art\stages\$Stem.png"
if (-not (Test-Path -LiteralPath $stagePath)) { "ERROR no stage picture $stagePath"; exit 2 }
$specPath = (Resolve-Path -LiteralPath $Spec).Path
$data = Import-PowerShellDataFile -LiteralPath $specPath

$regs = New-Object 'System.Collections.Generic.List[AirRegion]'
foreach ($r in $data.Regions) {
  $reg = New-Object AirRegion
  $reg.Ch = @{ 'R' = 0; 'G' = 1; 'B' = 2 }[[string]$r.Channel]
  $reg.X = [double]$r.Box[0]; $reg.Y = [double]$r.Box[1]; $reg.W = [double]$r.Box[2]; $reg.H = [double]$r.Box[3]
  $reg.Tol = [double]$r.Tol; $reg.Feather = [double]$r.Feather
  $cols = New-Object 'System.Collections.Generic.List[int]'
  foreach ($h in @($r.Colors)) { if ($h) { foreach ($n in (ConvertTo-Rgb ([string]$h))) { $cols.Add([int]$n) } } }
  $reg.Cols = $cols.ToArray()
  $regs.Add($reg)
}

$haveCalm = $false; $lo = 0; $hi = 0
if (@($Calm).Count -gt 0) {
  $p = ($Calm -join ',').Split(',')
  $haveCalm = $true
  $lo = [int][math]::Floor([double]$p[0] / 2.0)
  $hi = [int][math]::Ceiling([double]$p[1] / 2.0)
}
$layerY = $null
if ($data.ContainsKey('LayerColors')) {
  $lc = $data.LayerColors
  $layerY = [double[]]@((ConvertTo-Luma $lc.light), (ConvertTo-Luma $lc.dust), (ConvertTo-Luma $lc.glint), (ConvertTo-Luma $lc.mist))
}
$vals = $null
if ($data.ContainsKey('Values')) {
  $vv = $data.Values
  $vals = [double[]]@([double]$vv.light_amp, [double]$vv.dust_alpha, [double]$vv.glint_alpha, [double]$vv.mist_alpha)
}
foreach ($f in @($Out, $Preview)) {
  if ($f) { $dir = Split-Path -Parent ([System.IO.Path]::GetFullPath($f)); if (-not (Test-Path -LiteralPath $dir)) { New-Item -ItemType Directory -Force -Path $dir | Out-Null } }
}
$outFull = [System.IO.Path]::GetFullPath($Out)
$prevFull = if ($Preview) { [System.IO.Path]::GetFullPath($Preview) } else { '' }
$res = [AirMask]::Run($stagePath, $regs, $haveCalm, $lo, $hi, $layerY, $vals, $outFull, $prevFull)
if ($res.StartsWith('ERROR')) { $res; exit 2 }
$res
