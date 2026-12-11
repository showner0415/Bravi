param([string]$Img, [string]$Rects, [switch]$Stage)
# G04 7358: -Stage
# 계획 021 H7: 상대 휘도 L(선형)의 평균·95번째 값, 그림 전체의 신호 구역 화소 비율
Add-Type -AssemblyName System.Drawing
if (-not ('Lum' -as [type])) {
Add-Type -ReferencedAssemblies System.Drawing -TypeDefinition @'
using System; using System.Drawing; using System.Drawing.Imaging; using System.Runtime.InteropServices; using System.Collections.Generic;
public static class Lum {
  static double Lin(int c) { double v = c / 255.0; return v <= 0.04045 ? v / 12.92 : Math.Pow((v + 0.055) / 1.055, 2.4); }
  static byte[] Load(string p, out int st, out int w, out int h) { var b = new Bitmap(p); w = b.Width; h = b.Height; var d = b.LockBits(new Rectangle(0, 0, w, h), ImageLockMode.ReadOnly, PixelFormat.Format32bppArgb); st = d.Stride; var a = new byte[st * h]; Marshal.Copy(d.Scan0, a, 0, a.Length); b.UnlockBits(d); b.Dispose(); return a; }
  public static string Rect(string p, string name, int x0, int y0, int x1, int y1) {
    int st, w, h; var px = Load(p, out st, out w, out h); var L = new List<double>();
    for (int y = y0; y < y1; y++) for (int x = x0; x < x1; x++) { int i = y * st + x * 4; L.Add(0.2126 * Lin(px[i + 2]) + 0.7152 * Lin(px[i + 1]) + 0.0722 * Lin(px[i])); }
    L.Sort(); double s = 0; foreach (var v in L) s += v;
    return string.Format("{0}: mean L {1:F3}  p95 {2:F3}  max {3:F3}  n {4}", name, s / L.Count, L[L.Count * 95 / 100], L[L.Count - 1], L.Count);
  }
  public static string Sig(string p) {
    int st, w, h; var px = Load(p, out st, out w, out h); int n = 0;
    for (int y = 0; y < h; y++) for (int x = 0; x < w; x++) { int i = y * st + x * 4; double r = px[i + 2] / 255.0, g = px[i + 1] / 255.0, b = px[i] / 255.0; double mx = Math.Max(r, Math.Max(g, b)), mn = Math.Min(r, Math.Min(g, b)); if (mx >= 0.85 && (mx - mn) / mx >= 0.55) n++; }
    return string.Format("sigZone {0} of {1} ({2:P3})", n, w * h, (double)n / (w * h));
  }
  // G04 7358: 1280x720 only. Same definitions as Sig / Rect(433,62,847,683) / edge-band.ps1 (G03 7350 c/d).
  public static string Stage(string p) {
    int st, w, h; var px = Load(p, out st, out w, out h); int n = 0;
    for (int y = 0; y < h; y++) for (int x = 0; x < w; x++) { int i = y * st + x * 4; double r = px[i + 2] / 255.0, g = px[i + 1] / 255.0, b = px[i] / 255.0; double mx = Math.Max(r, Math.Max(g, b)), mn = Math.Min(r, Math.Min(g, b)); if (mx >= 0.85 && (mx - mn) / mx >= 0.55) n++; }
    var Q = new List<double>(); double qs = 0;
    for (int y = 62; y < 683; y++) for (int x = 433; x < 847; x++) { int i = y * st + x * 4; double l = 0.2126 * Lin(px[i + 2]) + 0.7152 * Lin(px[i + 1]) + 0.0722 * Lin(px[i]); Q.Add(l); qs += l; }
    Q.Sort(); double qm = qs / Q.Count, qp = Q[Q.Count * 95 / 100], qx = Q[Q.Count - 1];
    double ms = 0; long mn2 = 0;
    for (int y = 0; y < 720; y++) for (int x = 290; x < 990; x++) { int i = y * st + x * 4; ms += 0.2126 * Lin(px[i + 2]) + 0.7152 * Lin(px[i + 1]) + 0.0722 * Lin(px[i]); mn2++; }
    long bn = 0, bt = 0;
    for (int y = 61; y < 720; y++) for (int x = 290; x < 990; x++) { int i = y * st + x * 4; bt++; if (0.2126 * Lin(px[i + 2]) + 0.7152 * Lin(px[i + 1]) + 0.0722 * Lin(px[i]) >= 0.40) bn++; }
    long ct = 0, cb = 0;
    for (int k = 0; k < 3; k++) for (int x = 0; x < w; x++) {
      int i = k * st + x * 4; if (Math.Abs(px[i + 2] - 216) <= 10 && Math.Abs(px[i + 1] - 215) <= 10 && Math.Abs(px[i] - 215) <= 10) ct++;
      i = (h - 1 - k) * st + x * 4; if (Math.Abs(px[i + 2] - 216) <= 10 && Math.Abs(px[i + 1] - 215) <= 10 && Math.Abs(px[i] - 215) <= 10) cb++; }
    double sr = (double)n / (w * h);
    bool h7 = qm <= 0.20 && qp <= 0.30 && sr <= 0.005;
    var sb = new System.Text.StringBuilder();
    sb.AppendFormat("sig_px={0}\nsig_ratio={1:F5}\nquiet_mean={2:F3}\nquiet_p95={3:F3}\nquiet_max={4:F3}\nmid290_mean={5:F3}\nbright_ratio={6:F5}\nband_top={7:F5}\nband_bottom={8:F5}\nband_max={9:F5}\nH7={10}\nH6=EYE",
      n, sr, qm, qp, qx, ms / mn2, (double)bn / bt, (double)ct / (3.0 * w), (double)cb / (3.0 * w), Math.Max((double)ct, (double)cb) / (3.0 * w), h7 ? "PASS" : "FAIL");
    return sb.ToString();
  }
}
'@
}
if ($Stage) {
  $src = New-Object System.Drawing.Bitmap $Img
  $sw = $src.Width; $sh = $src.Height
  if (($sw * 9) -ne ($sh * 16)) { $src.Dispose(); "ERROR size=${sw}x${sh} is not 16:9"; exit 2 }
  $meas = $Img; $tmp = $null
  if ($sw -ne 1280) {
    $d = New-Object System.Drawing.Bitmap 1280, 720, ([System.Drawing.Imaging.PixelFormat]::Format32bppArgb)
    $g = [System.Drawing.Graphics]::FromImage($d); $g.InterpolationMode = 'HighQualityBicubic'; $g.PixelOffsetMode = 'HighQuality'
    $g.DrawImage($src, (New-Object System.Drawing.Rectangle 0, 0, 1280, 720), (New-Object System.Drawing.Rectangle 0, 0, $sw, $sh), 'Pixel'); $g.Dispose()
    $tmp = Join-Path ([System.IO.Path]::GetTempPath()) ("lum-stage-" + [guid]::NewGuid().ToString('N') + ".png")
    $d.Save($tmp, [System.Drawing.Imaging.ImageFormat]::Png); $d.Dispose(); $meas = $tmp
  }
  $src.Dispose()
  "size=1280x720"
  if ($tmp) { "scaled_from=${sw}x${sh}" }
  [Lum]::Stage($meas)
  if ($tmp) { Remove-Item -LiteralPath $tmp -Force }
} else {
  [Lum]::Sig($Img)
}
if ($Rects) { foreach ($r in $Rects.Split(';')) { $p = $r.Split(','); [Lum]::Rect($Img, $p[0], [int]$p[1], [int]$p[2], [int]$p[3], [int]$p[4]) } }
