# plan 202b: removes the outline of the round shoulder cap on Gemma's four sleeve pieces, so the cap stops reading as a pinned patch.
# A = dome line painted with the fill, B = dome line cut away (alpha, no bulge), C = only the top arc painted. Writes <Out>\pieces\*.png and <Out>\art.json; inputs are never edited.
param([string]$Art = "$env:TEMP\bravi-style\202b\s3\gemma_art_a1.json", [ValidateSet('A', 'B', 'C')][string]$Mode = 'A', [Parameter(Mandatory)][string]$Out, [double]$Full = 62, [double]$Zero = 100)
$ErrorActionPreference = 'Stop'
Add-Type -ReferencedAssemblies System.Drawing -TypeDefinition @'
using System; using System.Drawing; using System.Drawing.Imaging; using System.Runtime.InteropServices;
public static class CapFade {
  // bottom: shoulder end is the last row. trim: cut the line away by alpha instead of painting it
  public static string Run(string src, string dst, bool bottom, bool trim, double full, double zero) {
    var b = new Bitmap(src); int W = b.Width, H = b.Height; var d = b.LockBits(new Rectangle(0, 0, W, H), ImageLockMode.ReadOnly, PixelFormat.Format32bppArgb);
    var a = new byte[W * H * 4]; for (int y = 0; y < H; y++) Marshal.Copy(IntPtr.Add(d.Scan0, y * d.Stride), a, y * W * 4, W * 4); b.UnlockBits(d); b.Dispose();
    Func<int, int> row = t => bottom ? H - 1 - t : t;
    int end = 0; for (; end < H; end++) { bool any = false; for (int x = 0; x < W; x++) if (a[(row(end) * W + x) * 4 + 3] >= 128) { any = true; break; } if (any) break; }
    int x0 = W, x1 = -1; int ry = row(end + 45); for (int x = 0; x < W; x++) if (a[(ry * W + x) * 4 + 3] >= 128) { if (x < x0) x0 = x; if (x > x1) x1 = x; }
    double r = (x1 - x0 + 1) / 2.0, cx = (x0 + x1 + 1) / 2.0, tc = end + r;
    // fill = median of light opaque pixels inside the cap
    var rs = new System.Collections.Generic.List<int>(); var gs = new System.Collections.Generic.List<int>(); var bs = new System.Collections.Generic.List<int>();
    for (int t = end; t < end + 2 * r; t++) for (int x = x0; x <= x1; x++) { int i = (row(t) * W + x) * 4; if (a[i + 3] == 255 && a[i + 2] > 150) { rs.Add(a[i + 2]); gs.Add(a[i + 1]); bs.Add(a[i]); } }
    rs.Sort(); gs.Sort(); bs.Sort(); byte fr = (byte)rs[rs.Count / 2], fg = (byte)gs[gs.Count / 2], fb = (byte)bs[bs.Count / 2];
    const double band = 16, line = 10; int n = 0;
    for (int t = 0; t < H && t < tc + r; t++) for (int x = 0; x < W; x++) {
      int i = (row(t) * W + x) * 4; if (a[i + 3] == 0) continue;
      double dx = x + 0.5 - cx, up = tc - (t + 0.5), th = Math.Atan2(Math.Abs(dx), up) * 180 / Math.PI;
      double w = th <= full ? 1 : th >= zero ? 0 : (zero - th) / (zero - full);
      if (w <= 0) continue;
      double rr = up > 0 ? Math.Sqrt(dx * dx + up * up) : Math.Abs(dx);
      double keep = trim ? 0 : line * (1 - w);
      // the outer sliver of the line stays and thins to nothing; antialias weight 1px
      double m = Math.Max(0, Math.Min(1, (r - keep) - rr + 0.5)); if (w >= 1) m = 1;
      if (rr < r - band || m <= 0) continue;
      a[i + 2] = (byte)(a[i + 2] + (fr - a[i + 2]) * m); a[i + 1] = (byte)(a[i + 1] + (fg - a[i + 1]) * m); a[i] = (byte)(a[i] + (fb - a[i]) * m); n++;
    }
    if (trim) for (int t = 0; t < H && t < tc + r; t++) for (int x = 0; x < W; x++) {
      int i = (row(t) * W + x) * 4; double dx = x + 0.5 - cx, up = tc - (t + 0.5), th = Math.Atan2(Math.Abs(dx), up) * 180 / Math.PI;
      double w = th <= full ? 1 : th >= zero ? 0 : (zero - th) / (zero - full); if (w <= 0) continue;
      double rr = up > 0 ? Math.Sqrt(dx * dx + up * up) : Math.Abs(dx);
      a[i + 3] = (byte)(a[i + 3] * Math.Max(0, Math.Min(1, (r - line * w) - rr + 0.5 + (1 - w) * 2)));
    }
    var o = new Bitmap(W, H, PixelFormat.Format32bppArgb); var od = o.LockBits(new Rectangle(0, 0, W, H), ImageLockMode.WriteOnly, PixelFormat.Format32bppArgb);
    for (int y = 0; y < H; y++) Marshal.Copy(a, y * W * 4, IntPtr.Add(od.Scan0, y * od.Stride), W * 4); o.UnlockBits(od); o.Save(dst, ImageFormat.Png); o.Dispose();
    return string.Format("end {0} r {1} cx {2} fill {3:X2}{4:X2}{5:X2} px {6}", end, r, cx, fr, fg, fb, n);
  }
}
'@
New-Item -ItemType Directory -Force "$Out\pieces" | Out-Null
$j = [IO.File]::ReadAllText($Art, [Text.Encoding]::UTF8) | ConvertFrom-Json
# [0] = piece, [1] = its shoulder end is the last row (armUp is drawn rotated 180)
$list = @(, @($j.parts.arm, $false))
foreach ($g in $j.arms) { $l = @($g.layers | Where-Object { [IO.Path]::GetFileNameWithoutExtension($_.file) -in 'arm_up', 'arm_thrust', 'arm_aim' })[0]; if ($g.rotation -eq 180) { $list += , @($l, $true) } else { $list += , @($l, $false) } }
foreach ($it in $list) {
  $name = [IO.Path]::GetFileName($it[0].file); $dst = "$Out\pieces\$name"
  $trim = $Mode -eq 'B'; $f = if ($Mode -eq 'C') { 30 } else { $Full }; $z = if ($Mode -eq 'C') { 70 } else { $Zero }
  "$name " + [CapFade]::Run(($it[0].file -replace '/', '\'), $dst, $it[1], $trim, $f, $z)
  $it[0].file = $dst -replace '\\', '/'
}
[IO.File]::WriteAllText("$Out\art.json", ($j | ConvertTo-Json -Depth 8), (New-Object Text.UTF8Encoding($false)))
