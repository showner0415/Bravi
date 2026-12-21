param([string]$Layout = '', [string]$Only = '', [string]$Out = '', [string]$Deg = '', [string]$Sign = '')
# Plan G06b 8371 (ASCII only: Windows PowerShell 5.1 reads BOM-less files as ANSI).
# Knocked arm by synthesis: the armUp sleeve and fist stay as they are, only the sword PNG is turned about the grip point.
#   powershell -ExecutionPolicy Bypass -File docs/style/tools/knockarm.ps1 -Only bruno -Out <dir>   (Layout defaults to knockarm-G06b.psd1)
# -Deg / -Sign override the line's values (self test: -Deg 0). Output: <Out>\arm_knocked_sword.png and one line
#   knock,<Name>,deg=,sign=,pivot=(x,y),offset=(ox,oy),size=WxH,joint=(x,y),tip=(x,y),pommel_erased=n,blobs=n,holes=n
# All maths in the sword PNG's pixel space (x right, y down, pixel i covers [i,i+1)). Rotation by a = Sign*Deg uses
# x' = P + R(a)(x - P), R(a) = [[cos,-sin],[sin,cos]] (clockwise on screen for a > 0). The new joint is the old joint + o (not turned).
$ErrorActionPreference = 'Stop'
$Repo = [IO.Path]::GetFullPath((Join-Path $PSScriptRoot '..\..\..')).TrimEnd('\')
if (-not $Layout) { $Layout = Join-Path $PSScriptRoot 'knockarm-G06b.psd1' }
if (-not $Only) { throw 'knockarm: -Only <line name> is required' }
if (-not $Out) { throw 'knockarm: -Out <folder> is required' }
Add-Type -AssemblyName System.Drawing
if (-not ('KnockArm' -as [type])) {
Add-Type -ReferencedAssemblies System.Drawing -TypeDefinition @'
using System; using System.Drawing; using System.Drawing.Imaging; using System.Globalization; using System.Collections.Generic; using System.Runtime.InteropServices;
public static class KnockArm {
  static void Load(string p, out byte[] a, out int w, out int h) {
    using (var b = new Bitmap(p)) {
      w = b.Width; h = b.Height;
      var d = b.LockBits(new Rectangle(0, 0, w, h), ImageLockMode.ReadOnly, PixelFormat.Format32bppArgb);
      var raw = new byte[d.Stride * h]; Marshal.Copy(d.Scan0, raw, 0, raw.Length); int st = d.Stride; b.UnlockBits(d);
      a = new byte[w * h * 4]; for (int y = 0; y < h; y++) Buffer.BlockCopy(raw, y * st, a, y * w * 4, w * 4);
    }
  }
  static void Save(string p, byte[] a, int w, int h) {
    using (var b = new Bitmap(w, h, PixelFormat.Format32bppArgb)) {
      var d = b.LockBits(new Rectangle(0, 0, w, h), ImageLockMode.WriteOnly, PixelFormat.Format32bppArgb);
      for (int y = 0; y < h; y++) Marshal.Copy(a, y * w * 4, new IntPtr(d.Scan0.ToInt64() + (long)y * d.Stride), w * 4);
      b.UnlockBits(d); b.Save(p, ImageFormat.Png);
    }
  }
  static void Weights(double t, double[] k) {
    double t2 = t * t, t3 = t2 * t;
    k[0] = -0.5 * t3 + t2 - 0.5 * t; k[1] = 1.5 * t3 - 2.5 * t2 + 1; k[2] = -1.5 * t3 + 2 * t2 + 0.5 * t; k[3] = 0.5 * t3 - 0.5 * t2;
  }
  // bicubic (Catmull-Rom) on premultiplied colour; outside the image is transparent
  static void Sample(byte[] s, int w, int h, double sx, double sy, byte[] o, int oi) {
    double fx = sx - 0.5, fy = sy - 0.5; int ix = (int)Math.Floor(fx), iy = (int)Math.Floor(fy);
    var kx = new double[4]; var ky = new double[4]; Weights(fx - ix, kx); Weights(fy - iy, ky);
    double b = 0, g = 0, r = 0, al = 0;
    for (int j = 0; j < 4; j++) for (int i = 0; i < 4; i++) {
      int x = ix - 1 + i, y = iy - 1 + j; if (x < 0 || y < 0 || x >= w || y >= h) continue;
      int q = (y * w + x) * 4; double a = s[q + 3] / 255.0, wt = kx[i] * ky[j];
      b += wt * s[q] * a; g += wt * s[q + 1] * a; r += wt * s[q + 2] * a; al += wt * a;
    }
    if (al < 0) al = 0; if (al > 1) al = 1;
    if (al <= 0.5 / 255.0) { o[oi] = 0; o[oi + 1] = 0; o[oi + 2] = 0; o[oi + 3] = 0; return; }
    double inv = 1.0 / al; b *= inv / 1.0; g *= inv; r *= inv;
    o[oi] = Clamp(b); o[oi + 1] = Clamp(g); o[oi + 2] = Clamp(r); o[oi + 3] = (byte)Math.Round(al * 255.0);
  }
  static byte Clamp(double v) { if (v < 0) return 0; if (v > 255) return 255; return (byte)Math.Round(v); }
  static string F(double v) { return v.ToString("F2", CultureInfo.InvariantCulture); }

  public static string Run(string name, string swordPath, string fistPath, double sjx, double sjy, double stx, double sty, double fjx, double fjy, double deg, int sign, string outPath) {
    byte[] sw, fi; int W, H, FW, FH; Load(swordPath, out sw, out W, out H); Load(fistPath, out fi, out FW, out FH);
    int fox = (int)Math.Round(sjx - fjx), foy = (int)Math.Round(sjy - fjy);   // fist pixel q lies at q + (fox, foy) in sword space
    double ux = sjx - stx, uy = sjy - sty, ul = Math.Sqrt(ux * ux + uy * uy); ux /= ul; uy /= ul;   // tip -> joint = shoulder side
    double tmax = 0; bool any = false;
    for (int y = 0; y < H; y++) for (int x = 0; x < W; x++) if (sw[(y * W + x) * 4 + 3] > 0) { double t = (x + 0.5 - stx) * ux + (y + 0.5 - sty) * uy; if (!any || t > tmax) tmax = t; any = true; }
    if (!any) throw new Exception("sword PNG has no opaque pixel");
    double cx = 0, cy = 0; long fn = 0;
    for (int y = 0; y < FH; y++) for (int x = 0; x < FW; x++) if (fi[(y * FW + x) * 4 + 3] > 0) { cx += x + 0.5 + fox; cy += y + 0.5 + foy; fn++; }
    if (fn == 0) throw new Exception("fist PNG has no opaque pixel");
    cx /= fn; cy /= fn;
    double tp = (cx - stx) * ux + (cy - sty) * uy; if (tp < 0) tp = 0; if (tp > tmax) tp = tmax;
    double px = stx + ux * tp, py = sty + uy * tp;   // pivot P: the point of the sword's centre line nearest the fist centroid
    double a = sign * deg * Math.PI / 180.0, ca = Math.Cos(a), sa = Math.Sin(a);
    int ox = 0, oy = 0, NW = W, NH = H; int erased = 0;
    byte[] o;
    if (deg == 0) {
      o = (byte[])sw.Clone();
    } else {
      double minX = 0, minY = 0, maxX = W, maxY = H;
      for (int y = 0; y < H; y++) for (int x = 0; x < W; x++) {
        if (sw[(y * W + x) * 4 + 3] == 0) continue;
        for (int c = 0; c < 4; c++) {
          double qx = x + (c & 1) - px, qy = y + (c >> 1) - py; double rx = px + qx * ca - qy * sa, ry = py + qx * sa + qy * ca;
          if (rx < minX) minX = rx; if (rx > maxX) maxX = rx; if (ry < minY) minY = ry; if (ry > maxY) maxY = ry;
        }
      }
      ox = (int)Math.Max(0, -Math.Floor(minX)); oy = (int)Math.Max(0, -Math.Floor(minY));
      NW = (int)Math.Max(W, Math.Ceiling(maxX)) + ox; NH = (int)Math.Max(H, Math.Ceiling(maxY)) + oy;
      o = new byte[NW * NH * 4];
      for (int Y = 0; Y < NH; Y++) for (int X = 0; X < NW; X++) {
        double qx = X + 0.5 - ox - px, qy = Y + 0.5 - oy - py;   // inverse map: R(-a)
        double sx = px + qx * ca + qy * sa, sy = py - qx * sa + qy * ca;
        Sample(sw, W, H, sx, sy, o, (Y * NW + X) * 4);
      }
      double ppx = px + ox, ppy = py + oy;
      for (int Y = 0; Y < NH; Y++) for (int X = 0; X < NW; X++) {
        int oi = (Y * NW + X) * 4; if (o[oi + 3] == 0) continue;
        if ((X + 0.5 - ppx) * ux + (Y + 0.5 - ppy) * uy <= 0) continue;               // 2: shoulder-side half plane
        int fx = X - ox - fox, fy = Y - oy - foy;
        if (fx >= 0 && fy >= 0 && fx < FW && fy < FH && fi[(fy * FW + fx) * 4 + 3] > 0) continue;   // 3: outside the fist alpha
        int sx0 = X - ox, sy0 = Y - oy;
        if (sx0 >= 0 && sy0 >= 0 && sx0 < W && sy0 < H && sw[(sy0 * W + sx0) * 4 + 3] > 0) continue; // 4: only pixels newly entered
        o[oi] = 0; o[oi + 1] = 0; o[oi + 2] = 0; o[oi + 3] = 0; erased++;
      }
    }
    Save(outPath, o, NW, NH);
    double ppx2 = px + ox, ppy2 = py + oy;
    double tdx = stx + ox - ppx2, tdy = sty + oy - ppy2;
    double ntx = ppx2 + tdx * ca - tdy * sa, nty = ppy2 + tdx * sa + tdy * ca;
    if (deg == 0) { ntx = stx; nty = sty; }
    // blobs: alpha >= 128, 8-connected. holes: alpha < 128 areas (4-connected) that do not reach the border
    var seen = new bool[NW * NH]; int blobs = 0; var st = new Stack<int>();
    for (int s = 0; s < NW * NH; s++) {
      if (seen[s] || o[s * 4 + 3] < 128) continue; blobs++; seen[s] = true; st.Push(s);
      while (st.Count > 0) { int c = st.Pop(), x = c % NW, y = c / NW;
        for (int dy = -1; dy <= 1; dy++) for (int dx = -1; dx <= 1; dx++) { int nx = x + dx, ny = y + dy; if (nx < 0 || ny < 0 || nx >= NW || ny >= NH) continue; int n = ny * NW + nx; if (seen[n] || o[n * 4 + 3] < 128) continue; seen[n] = true; st.Push(n); } }
    }
    var seen2 = new bool[NW * NH]; int holes = 0;
    for (int s = 0; s < NW * NH; s++) {
      if (seen2[s] || o[s * 4 + 3] >= 128) continue; bool border = false; seen2[s] = true; st.Push(s);
      while (st.Count > 0) { int c = st.Pop(), x = c % NW, y = c / NW; if (x == 0 || y == 0 || x == NW - 1 || y == NH - 1) border = true;
        int[] nb = new int[] { x - 1, y, x + 1, y, x, y - 1, x, y + 1 };
        for (int k = 0; k < 8; k += 2) { int nx = nb[k], ny = nb[k + 1]; if (nx < 0 || ny < 0 || nx >= NW || ny >= NH) continue; int n = ny * NW + nx; if (seen2[n] || o[n * 4 + 3] >= 128) continue; seen2[n] = true; st.Push(n); } }
      if (!border) holes++;
    }
    return "knock," + name + ",deg=" + F(deg) + ",sign=" + sign + ",pivot=(" + F(px) + "," + F(py) + "),offset=(" + ox + "," + oy + "),size=" + NW + "x" + NH
      + ",joint=(" + F(sjx + ox) + "," + F(sjy + oy) + "),tip=(" + F(ntx) + "," + F(nty) + "),pommel_erased=" + erased + ",blobs=" + blobs + ",holes=" + holes;
  }
}
'@
}
$lines = (Import-PowerShellDataFile $Layout).Lines
$row = $lines | Where-Object { $_.Name -eq $Only } | Select-Object -First 1
if (-not $row) { throw "knockarm: no line named '$Only' in $Layout" }
$degV = if ($Deg -ne '') { [double]::Parse($Deg, [Globalization.CultureInfo]::InvariantCulture) } else { $row.Deg }
$signV = if ($Sign -ne '') { [int]$Sign } else { $row.Sign }
if ($null -eq $degV -or $null -eq $signV) { throw "knockarm: line '$Only' has no Deg / Sign yet (work 3 fills them; or pass -Deg / -Sign)" }
if ([int]$signV -ne 1 -and [int]$signV -ne -1) { throw "knockarm: Sign must be +1 or -1, got $signV" }
if ([Math]::Abs([double]$row.SwordUnits - [double]$row.FistUnits) -gt 1e-9) { throw "knockarm: units_per_px differ (sword $($row.SwordUnits), fist $($row.FistUnits)); the two layers must share one" }
$sw = Join-Path $Repo $row.Sword; $fi = Join-Path $Repo $row.Fist
if (-not (Test-Path $sw)) { throw "knockarm: missing $sw" }
if (-not (Test-Path $fi)) { throw "knockarm: missing $fi" }
New-Item -ItemType Directory -Force -Path $Out | Out-Null
$outPng = Join-Path ([IO.Path]::GetFullPath($Out)) 'arm_knocked_sword.png'
[KnockArm]::Run($row.Name, $sw, $fi, [double]$row.SwordJoint[0], [double]$row.SwordJoint[1], [double]$row.SwordTip[0], [double]$row.SwordTip[1], [double]$row.FistJoint[0], [double]$row.FistJoint[1], [double]$degV, [int]$signV, $outPng)
