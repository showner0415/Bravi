# plan 202b (8516a, 0 images): paint pass on Gemma's cut pieces. Step 1 clears sheet background trapped inside pieces (head / head_oops / head_dizzy / torso),
# step 2 moves flat fills to the spec colours (delta keeps the paper texture; full within 0.05 RGB distance, fading to 0 at 0.08). Alpha is only changed by step 1.
# Both source sheets are listed (parts P1c, arms A1a) so sleeve and skin match. Run on a fresh cut only: -In <cut folder> -Out <other folder>.
# Step 3 draws a neck stump into the torso (-StumpPad rows added at both ends; build-gemma adds the same to the torso joint).
param([Parameter(Mandatory)][string]$In, [Parameter(Mandatory)][string]$Out, [int]$StumpPad = 18)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot 'lib202b.ps1')
if ([IO.Path]::GetFullPath($In).TrimEnd('\') -eq [IO.Path]::GetFullPath($Out).TrimEnd('\')) { throw '-Out must differ from -In' }
Add-Type -ReferencedAssemblies System.Drawing -TypeDefinition @'
using System; using System.Drawing; using System.Drawing.Imaging; using System.Runtime.InteropServices;
public static class GemmaPaint {
  public static byte[] Read(string f, out int w, out int h) { var b = new Bitmap(f); w = b.Width; h = b.Height; var d = b.LockBits(new Rectangle(0,0,w,h), ImageLockMode.ReadOnly, PixelFormat.Format32bppArgb);
    var a = new byte[w*h*4]; for (int y = 0; y < h; y++) Marshal.Copy(IntPtr.Add(d.Scan0, y*d.Stride), a, y*w*4, w*4); b.UnlockBits(d); b.Dispose(); return a; }
  public static void Write(string f, byte[] a, int w, int h) { var b = new Bitmap(w,h,PixelFormat.Format32bppArgb); var d = b.LockBits(new Rectangle(0,0,w,h), ImageLockMode.WriteOnly, PixelFormat.Format32bppArgb);
    for (int y = 0; y < h; y++) Marshal.Copy(a, y*w*4, IntPtr.Add(d.Scan0, y*d.Stride), w*4); b.UnlockBits(d); b.Save(f, ImageFormat.Png); b.Dispose(); }
  // one pass over the original pixels: each pixel takes the delta of the nearest listed fill only
  public static int[] Move(byte[] a, int w, int[] src, int[] dst, int minRow) {
    var cnt = new int[src.Length]; double t1 = 0.05*255, t2 = 0.08*255;
    for (int i = minRow*w*4; i < a.Length; i += 4) { if (a[i+3] == 0) continue; int b = a[i], g = a[i+1], r = a[i+2]; int best = -1; double bd = t2;
      for (int c = 0; c < src.Length; c++) { double x = r-(src[c]>>16), y = g-((src[c]>>8)&255), z = b-(src[c]&255); double d = Math.Sqrt(x*x+y*y+z*z); if (d <= bd) { bd = d; best = c; } }
      if (best < 0) continue; double k = bd <= t1 ? 1.0 : (t2-bd)/(t2-t1); if (bd <= t1) cnt[best]++;
      a[i+2] = (byte)Math.Max(0, Math.Min(255, r + (int)Math.Round(k*((dst[best]>>16)-(src[best]>>16)))));
      a[i+1] = (byte)Math.Max(0, Math.Min(255, g + (int)Math.Round(k*(((dst[best]>>8)&255)-((src[best]>>8)&255)))));
      a[i] = (byte)Math.Max(0, Math.Min(255, b + (int)Math.Round(k*((dst[best]&255)-(src[best]&255))))); }
    return cnt; }
  // neck stump drawn into the torso piece: skin + side lines, only where the torso is not opaque, hidden behind the upright head and filling the lifted
  // corner when the head tilts. The canvas grows by pad rows at BOTH ends so the sprite centre (the torso contact point) stays put; the caller adds pad to joint y.
  public static byte[] Stump(byte[] a, int w, ref int h, int pad, double cx, double hw, int rise) {
    int nh = h+2*pad; var o = new byte[w*nh*4]; Array.Copy(a, 0, o, pad*w*4, a.Length);
    int top = pad-rise; int[] skin = { 0x9F, 0xC4, 0xEB }, line = { 0x1C, 0x2D, 0x49 }; const double lw = 6;
    for (int x = (int)(cx-hw); x <= (int)(cx+hw); x++) {
      double u = Math.Abs(x+0.5-cx); if (u > hw) continue;
      for (int y = top; y < pad+40; y++) { int i = (y*w+x)*4; if (o[i+3] == 255) break;
        double m = Math.Max(0, Math.Min(1, lw - Math.Min(hw-u, y-top+0.5) + 0.5)); double under = o[i+3]/255.0;
        for (int c = 0; c < 3; c++) o[i+c] = (byte)Math.Round(o[i+c]*under + (skin[c]*(1-m) + line[c]*m)*(1-under));
        o[i+3] = 255; } }
    h = nh; return o; }
  // pixels within 3px of a cleared one that are a line/background blend become line colour with alpha = line share (no light halo)
  public static int Fringe(byte[] a, int w, int h, int[] gone) {
    var seen = new bool[w*h]; foreach (var i in gone) seen[i] = true; var front = new System.Collections.Generic.List<int>(gone); int n = 0;
    double[] line = { 0x49, 0x2D, 0x1C }, bg = { 0xD7, 0xD6, 0xD6 }; double vv = 0; for (int c = 0; c < 3; c++) vv += (bg[c]-line[c])*(bg[c]-line[c]);
    for (int step = 0; step < 3; step++) { var next = new System.Collections.Generic.List<int>();
      foreach (var q in front) for (int dy = -1; dy <= 1; dy++) for (int dx = -1; dx <= 1; dx++) { int x = q%w+dx, y = q/w+dy; if (x < 0 || y < 0 || x >= w || y >= h) continue; int j = y*w+x; if (seen[j]) continue; seen[j] = true; next.Add(j);
        if (a[j*4+3] == 0) continue; double t = 0; for (int c = 0; c < 3; c++) t += (a[j*4+2-c]-line[c])*(bg[c]-line[c]); t /= vv;
        double off = 0; for (int c = 0; c < 3; c++) { double e = a[j*4+2-c] - (line[c] + t*(bg[c]-line[c])); off += e*e; }
        if (t <= 0.12 || Math.Sqrt(off) > 30) continue; t = Math.Min(1, t); for (int c = 0; c < 3; c++) a[j*4+2-c] = (byte)line[c]; a[j*4+3] = (byte)Math.Round(a[j*4+3]*(1-t)); n++; }
      front = next; }
    return n; }
}
'@
# name, from (sheet fill), to (spec), pieces (regex on the file name), first row of the piece
# boots keep the generated colour (#7C5C44 / #6B4E39): the spec #5A4636 has the same luminance as the piazza ground behind them
$table = @(
  @('D vest fill',        0xC58771, 0xB67E6E, '^torso$', 0),
  @('D vest shadow',      0xAC735F, 0x9C6A5C, '^torso$', 0),
  @('L shirt fill P1c',   0xC6B791, 0xBAB294, '^(torso|arm)$', 0),
  @('L shirt shadow P1c', 0xAC9C7A, 0xA29A7E, '^(torso|arm)$', 0),
  @('L sleeve fill aim',  0xC3B89A, 0xBAB294, '^arm_aim$', 0),
  @('L sleeve fill up',   0xC1B698, 0xBAB294, '^arm_up$', 0),
  @('L sleeve fill thr',  0xC2B799, 0xBAB294, '^arm_thrust$', 0),
  @('L sleeve shadow A1a',0xA69A7E, 0xA29A7E, '^arm_(up|thrust|aim)$', 0),
  @('skin fill P1c',      0xF7C097, 0xEBC49F, '^(head|head_oops|head_dizzy|hand|arm)$', 0),
  @('skin shade P1c',     0xE4A47A, 0xD8A882, '^(head|head_oops|head_dizzy|hand|arm)$', 0)
)
New-Item -ItemType Directory -Force $Out | Out-Null
foreach ($file in Get-ChildItem $In -Filter *.png) {
  $n = $file.BaseName; $w = 0; $h = 0; $a = [GemmaPaint]::Read($file.FullName, [ref]$w, [ref]$h); $log = @()
  if ($n -match '^(head|head_oops|head_dizzy|torso)$') {
    $gone = New-Object Collections.Generic.List[int]; $p = [P202]::Load($file.FullName); $near = $p.Near([int[]]@(0xD7D6D6), 0.06); $core = $p.Near([int[]]@(0xD7D6D6), 0.03); $k = 0
    foreach ($bl in $p.Blobs($near, $false)) {
      $px = New-Object Collections.Generic.List[int]; $has = 0
      for ($y = [int]$bl[2]; $y -le $bl[4]; $y++) { for ($x = [int]$bl[1]; $x -le $bl[3]; $x++) { $i = $y * $w + $x; if ($near[$i]) { $px.Add($i); if ($core[$i]) { $has++ } } } }
      if ($has -le 10) { continue }
      foreach ($i in $px) { $gone.Add($i); $a[$i * 4] = 0; $a[$i * 4 + 1] = 0; $a[$i * 4 + 2] = 0; $a[$i * 4 + 3] = 0; $k++ }
    }
    if ($k) { $log += "cleared $k, fringe $([GemmaPaint]::Fringe($a, $w, $h, $gone.ToArray()))" }
  }
  $rows = @($table | Where-Object { $n -match $_[3] })
  foreach ($g in ($rows | Group-Object { $_[4] })) {
    $c = [GemmaPaint]::Move($a, $w, [int[]]@($g.Group | ForEach-Object { $_[1] }), [int[]]@($g.Group | ForEach-Object { $_[2] }), [int]$g.Group[0][4])
    for ($j = 0; $j -lt $g.Group.Count; $j++) { if ($c[$j]) { $log += "$($g.Group[$j][0]) $($c[$j])" } }
  }
  if ($n -eq "torso" -and $StumpPad) { $a = [GemmaPaint]::Stump($a, $w, [ref]$h, $StumpPad, 129, 30, 15); $log += "neck stump, canvas +$StumpPad both ends" }
  [GemmaPaint]::Write((Join-Path $Out $file.Name), $a, $w, $h)
  "$n : $($log -join ', ')"
}
