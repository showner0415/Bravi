# 202b work0-7: V0 numbers from probe masks and shots. Writes lines to stdout.
param([string]$V = "$env:TEMP\bravi-202b\v0", [string]$SwordPng = 'C:\godot\bravi-arttools\assets\art\opponents\serafina\sword.png', [string]$SwordJointTip = 'joint=59/345,tip=58.5/3.5', [string]$ProbeDir = '')
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Drawing
$v = $V; $p = "$v\probe"; if ($ProbeDir) { $p = $ProbeDir }
Add-Type -ReferencedAssemblies System.Drawing -TypeDefinition @'
using System; using System.Drawing; using System.Drawing.Imaging; using System.Runtime.InteropServices;
public class Img {
  public byte[] R, G, B; public int W, H;
  public static Img Load(string path) {
    var bm = new Bitmap(path); var im = new Img(); im.W = bm.Width; im.H = bm.Height;
    var d = bm.LockBits(new Rectangle(0, 0, im.W, im.H), ImageLockMode.ReadOnly, PixelFormat.Format32bppArgb);
    var px = new byte[d.Stride * im.H]; Marshal.Copy(d.Scan0, px, 0, px.Length); int st = d.Stride; bm.UnlockBits(d); bm.Dispose();
    im.R = new byte[im.W * im.H]; im.G = new byte[im.W * im.H]; im.B = new byte[im.W * im.H];
    for (int y = 0; y < im.H; y++) for (int x = 0; x < im.W; x++) { int i = y * st + x * 4, k = y * im.W + x; im.B[k] = px[i]; im.G[k] = px[i+1]; im.R[k] = px[i+2]; }
    return im;
  }
  public static bool[] Mask(string path) { var im = Load(path); var m = new bool[im.W * im.H]; for (int i = 0; i < m.Length; i++) m[i] = im.R[i] > 127; return m; }
  // count, cx, cy, minx, maxx, miny, maxy
  public static double[] Stat(bool[] m) {
    double n = 0, sx = 0, sy = 0, x0 = 1e9, x1 = -1, y0 = 1e9, y1 = -1;
    for (int i = 0; i < m.Length; i++) if (m[i]) { int x = i % 1280, y = i / 1280; n++; sx += x; sy += y; if (x < x0) x0 = x; if (x > x1) x1 = x; if (y < y0) y0 = y; if (y > y1) y1 = y; }
    return new double[] { n, n > 0 ? sx / n : -1, n > 0 ? sy / n : -1, x0, x1, y0, y1 };
  }
  public static bool[] Or(bool[] a, bool[] b) { var m = new bool[a.Length]; for (int i = 0; i < a.Length; i++) m[i] = a[i] || b[i]; return m; }
  public static bool[] And(bool[] a, bool[] b) { var m = new bool[a.Length]; for (int i = 0; i < a.Length; i++) m[i] = a[i] && b[i]; return m; }
  public static bool[] Sub(bool[] a, bool[] b) { var m = new bool[a.Length]; for (int i = 0; i < a.Length; i++) m[i] = a[i] && !b[i]; return m; }
  // largest pairwise distance inside the mask
  public static double Extent(bool[] m) {
    var pts = new System.Collections.Generic.List<int>();
    for (int i = 0; i < m.Length; i++) if (m[i]) { int x = i % 1280;
      if (x == 0 || x == 1279 || i < 1280 || i >= m.Length - 1280 || !m[i-1] || !m[i+1] || !m[i-1280] || !m[i+1280]) pts.Add(i); }
    double best = 0;
    for (int a = 0; a < pts.Count; a++) for (int b = a + 1; b < pts.Count; b++) { double dx = pts[a]%1280 - pts[b]%1280, dy = pts[a]/1280 - pts[b]/1280; double d = dx*dx + dy*dy; if (d > best) best = d; }
    return Math.Sqrt(best);
  }
  // background pixels strictly between arm (viewer-left) and torso, summed over rows that have both
  public static int[] Gap(bool[] arm, bool[] torso, bool[] fig) {
    int total = 0, rows = 0, open = 0;
    for (int y = 0; y < 720; y++) {
      int ar = -1, tl = -1;
      for (int x = 0; x < 1280; x++) { if (torso[y*1280+x]) { tl = x; break; } }
      if (tl < 0) continue;
      for (int x = 0; x < tl; x++) if (arm[y*1280+x]) ar = x;
      if (ar < 0) continue;
      rows++; int g = 0; for (int x = ar + 1; x < tl; x++) if (!fig[y*1280+x]) g++;
      total += g; if (g > 0) open++;
    }
    return new int[] { total, open, rows };
  }
  // background pixels between head and torso in neck columns
  public static int Neck(bool[] head, bool[] torso, bool[] fig, int nx, int ny) {
    int n = 0;
    for (int x = nx - 12; x <= nx + 12; x++) {
      int hb = -1, tt = -1;
      for (int y = ny - 30; y <= ny + 10; y++) if (y >= 0 && y < 720 && x >= 0 && x < 1280 && head[y*1280+x]) hb = y;
      if (hb < 0) continue;
      for (int y = hb + 1; y <= Math.Min(719, ny + 40); y++) if (torso[y*1280+x]) { tt = y; break; }
      if (tt < 0) continue;
      for (int y = hb + 1; y < tt; y++) if (!fig[y*1280+x]) n++;
    }
    return n;
  }
  static double Y(Img im, int i) { return (0.2126 * im.R[i] + 0.7152 * im.G[i] + 0.0722 * im.B[i]) / 255.0; }
  // body mean Y, surround(1..8 px outside figure) mean Y
  public static double[] Bury(Img im, bool[] body, bool[] fig) {
    var dil = (bool[])fig.Clone();
    for (int k = 0; k < 8; k++) { var nx = (bool[])dil.Clone(); for (int y = 1; y < 719; y++) for (int x = 1; x < 1279; x++) { int i = y*1280+x; if (dil[i-1] || dil[i+1] || dil[i-1280] || dil[i+1280]) nx[i] = true; } dil = nx; }
    double a = 0, b = 0; int na = 0, nb = 0;
    for (int i = 0; i < fig.Length; i++) { if (body[i]) { a += Y(im, i); na++; } else if (dil[i] && !fig[i]) { b += Y(im, i); nb++; } }
    return new double[] { a / na, b / nb };
  }
  // fraction of angles with a ring-coloured pixel at radius r (kind 0 white, 1 green)
  public static double RingHit(Img im, double cx, double cy, double r, int kind) {
    int hit = 0;
    for (int a = 0; a < 90; a++) {
      double t = a * Math.PI * 2 / 90; bool ok = false;
      for (double dr = -1; dr <= 1 && !ok; dr += 1) {
        int x = (int)Math.Floor(cx + (r + dr) * Math.Cos(t)), y = (int)Math.Floor(cy + (r + dr) * Math.Sin(t));
        if (x < 0 || y < 0 || x >= 1280 || y >= 720) continue; int i = y*1280+x;
        ok = kind == 0 ? (im.R[i] >= 215 && im.G[i] >= 215 && im.B[i] >= 215) : (im.G[i] >= 200 && im.R[i] <= 170 && im.G[i] - im.R[i] >= 70);
      }
      if (ok) hit++;
    }
    return hit / 90.0;
  }
  // median RGB distance (0..1 units) between ring pixel and the mean of the band r+3..r+8 on the same angle
  public static double RingContrast(Img im, double cx, double cy, double r, int kind) {
    var list = new System.Collections.Generic.List<double>();
    for (int a = 0; a < 90; a++) {
      double t = a * Math.PI * 2 / 90; int ri = -1; double best = -1;
      for (double dr = -1; dr <= 1; dr += 0.5) {
        int x = (int)Math.Floor(cx + (r + dr) * Math.Cos(t)), y = (int)Math.Floor(cy + (r + dr) * Math.Sin(t));
        if (x < 0 || y < 0 || x >= 1280 || y >= 720) continue; int i = y*1280+x;
        double s = kind == 0 ? Math.Min(im.R[i], Math.Min(im.G[i], im.B[i])) : im.G[i] - im.R[i];
        if (s > best) { best = s; ri = i; }
      }
      if (ri < 0 || best < (kind == 0 ? 215 : 70)) continue;
      double sr = 0, sg = 0, sb = 0; int n = 0;
      for (int d = 3; d <= 8; d++) { int x = (int)Math.Floor(cx + (r + d) * Math.Cos(t)), y = (int)Math.Floor(cy + (r + d) * Math.Sin(t));
        if (x < 0 || y < 0 || x >= 1280 || y >= 720) continue; int i = y*1280+x; sr += im.R[i]; sg += im.G[i]; sb += im.B[i]; n++; }
      if (n == 0) continue;
      double dR = (im.R[ri] - sr/n)/255.0, dG = (im.G[ri] - sg/n)/255.0, dB = (im.B[ri] - sb/n)/255.0;
      list.Add(Math.Sqrt(dR*dR + dG*dG + dB*dB));
    }
    if (list.Count == 0) return -1; list.Sort(); return list[list.Count/2];
  }
  // share of each class colour in the annulus r0..r1 (comp image): none,head,torso,legs,sleeve,fist,sword,blade
  public static double[] Under(Img im, double cx, double cy, double r0, double r1) {
    var c = new double[8]; int n = 0;
    for (int y = (int)(cy - r1); y <= cy + r1; y++) for (int x = (int)(cx - r1); x <= cx + r1; x++) {
      double d = Math.Sqrt((x+0.5-cx)*(x+0.5-cx) + (y+0.5-cy)*(y+0.5-cy)); if (d < r0 || d > r1 || x < 0 || y < 0 || x >= 1280 || y >= 720) continue;
      int i = y*1280+x; c[Cls(im, i)]++; n++; }
    for (int k = 0; k < 8; k++) c[k] /= Math.Max(1, n); return c;
  }
  public static int Cls(Img im, int i) {
    bool r = im.R[i] > 127, g = im.G[i] > 127, b = im.B[i] > 127;
    if (r && g && b) return 7; if (r && g) return 4; if (r && b) return 5; if (g && b) return 6; if (r) return 1; if (g) return 2; if (b) return 3; return 0;
  }
}
'@
$meta = Get-Content "$p\meta.json" -Raw | ConvertFrom-Json
$names = 'none','head','torso','legs','sleeve','fist','sword','blade'
$cache = @{}
function Get-M($pose, $c) { $k = "$pose.$c"; if (-not $cache[$k]) { $cache[$k] = [Img]::Mask("$p\$pose.$c.png") }; return ,$cache[$k] }
function Get-Fig($pose) { $f = Get-M $pose 'head'; foreach ($c in 'torso','legs','sleeve','fist','sword','blade') { $f = [Img]::Or($f, (Get-M $pose $c)) }; return ,$f }
function Get-Dist($a, $b) { [math]::Sqrt(($a[0]-$b[0])*($a[0]-$b[0]) + ($a[1]-$b[1])*($a[1]-$b[1])) }
function F($x) { '{0:0.0}' -f [double]$x }
$S = @{}
foreach ($d in 'engage','close') {
  foreach ($k in 'idle','stagger','thrust','cutl','cutr','big','double','p','q','bow','thrust_strike','qmid') {
    $n = "$k-$d"
    $fist = [Img]::Stat((Get-M $n 'fist')); $head = [Img]::Stat((Get-M $n 'head')); $fig = [Img]::Stat((Get-Fig $n))
    $S[$n] = @{ fist = @($fist[1], $fist[2]); tip = @($meta.$n.tip[0], $meta.$n.tip[1]); head = $head; fig = $fig }
    "pos,$n,art=$($meta.$n.art),fist=$(F $fist[1])/$(F $fist[2]),tip=$(F $meta.$n.tip[0])/$(F $meta.$n.tip[1]),headC=$(F $head[1])/$(F $head[2]),headY=$($head[5])..$($head[6]),figX=$($fig[3])..$($fig[4]),figY=$($fig[5])..$($fig[6])"
  }
}
$tells = 'thrust','cutl','cutr','big','double','p','q','bow'
"## pose A (engage): pair,fist_dist,tip_dist"
for ($i = 0; $i -lt 8; $i++) { for ($j = $i + 1; $j -lt 8; $j++) { $a = $S["$($tells[$i])-engage"]; $b = $S["$($tells[$j])-engage"]
  "pose,$($tells[$i])~$($tells[$j]),$(F (Get-Dist $a.fist $b.fist)),$(F (Get-Dist $a.tip $b.tip))" } }
"## pose B: tip y vs head top"
foreach ($k in 'big','q') { $a = $S["$k-engage"]; "poseB,$k,tipY=$(F $a.tip[1]),headTop=$($a.head[5]),above=$($a.tip[1] -lt $a.head[5])" }
"## pose C / face: arm+fist+weapon pixels over head mask"
foreach ($d in 'engage','close') { foreach ($k in $tells) { $n = "$k-$d"; $h = Get-M $n 'head'
  $arm = [Img]::Or([Img]::Or((Get-M $n 'sleeve'), (Get-M $n 'fist')), [Img]::Or((Get-M $n 'sword'), (Get-M $n 'blade')))
  "face,$n,$([Img]::Stat([Img]::And($h, $arm))[0])" } }
"## pose E: tip x - 640"
foreach ($d in 'engage','close') { foreach ($k in 'thrust_strike','qmid') { "poseE,$k-$d,$(F ($S["$k-$d"].tip[0] - 640))" } }
"## bow (q vs bow): head centre move, face bottom drop"
foreach ($d in 'engage','close') { $q = $S["q-$d"].head; $b = $S["bow-$d"].head
  "bow,$d,centre=$(F (Get-Dist @($q[1],$q[2]) @($b[1],$b[2]))),bottom_drop=$($b[6] - $q[6]),top_drop=$($b[5] - $q[5]),head_h=$($q[6] - $q[5])" }
"## pose H: q weapon angle from vertical (fist->tip), torso top edge height diff (15%/85% of torso width)"
foreach ($k in 'q','bow','big','idle') { $n = "$k-engage"; $a = $S[$n]; $ang = [math]::Atan2($a.tip[0] - $a.fist[0], $a.fist[1] - $a.tip[1]) * 180 / [math]::PI
  $t = Get-M $n 'torso'; $ts = [Img]::Stat($t); $tops = foreach ($fr in 0.15, 0.85) { $x = [int]($ts[3] + $fr * ($ts[4] - $ts[3])); $y = 0; while ($y -lt 720 -and -not $t[$y*1280+$x]) { $y++ }; $y }
  "poseH,$k,angle=$(F $ang),shoulderTop=$($tops[0])/$($tops[1]),diff=$($tops[1]-$tops[0])" }
"## float: background pixels between head and torso in neck columns"
foreach ($d in 'engage','close') { foreach ($k in 'idle','big','q','bow','stagger') { $n = "$k-$d"
  "float,$n,$([Img]::Neck((Get-M $n 'head'), (Get-M $n 'torso'), (Get-Fig $n), [int]$meta.$n.neck[0], [int]$meta.$n.neck[1]))" } }
"## aimblade: weapon pixels on bare background (not over head/torso/legs/sleeve/fist)"
foreach ($k in 'p','thrust','idle') { foreach ($d in 'engage','close') { $n = "$k-$d"
  $body = [Img]::Or([Img]::Or((Get-M $n 'head'), (Get-M $n 'torso')), [Img]::Or([Img]::Or((Get-M $n 'legs'), (Get-M $n 'sleeve')), (Get-M $n 'fist')))
  foreach ($cl in 'blade','sword','weapon') {
    $m = if ($cl -eq 'weapon') { [Img]::Or((Get-M $n 'blade'), (Get-M $n 'sword')) } else { Get-M $n $cl }
    $free = [Img]::Sub($m, $body); $st = [Img]::Stat($free); $all = [Img]::Stat($m)[0]
    $ext = if ($st[0] -gt 0) { [Img]::Extent($free) } else { 0 }
    "aimblade,$n,$cl,drawn_px=$all,free_px=$($st[0]),free_len=$(F $ext),len_all=$(F ([Img]::Extent($m)))" }
  $hh = [Img]::Stat([Img]::And((Get-M $n 'head'), (Get-M $n 'blade')))[0]; "aimblade,$n,blade_over_head=$hh" } }
"## G2 arm-torso gap (idle, cutl plain arm): background_px,rows_with_gap,rows"
foreach ($n in 'idle-engage','idle-close','cutl-engage') { $g = [Img]::Gap([Img]::Or((Get-M $n 'sleeve'), (Get-M $n 'fist')), (Get-M $n 'torso'), (Get-Fig $n)); "gap,$n,$($g[0]),$($g[1]),$($g[2])" }
"## contact points: what is under them (comp), nearest other-class distance"
foreach ($n in 'idle-engage','idle-close','idle-stagger','big-engage','p-engage','q-engage') { if (-not $meta.$n) { continue }
  $c = [Img]::Load("$p\$n.comp.png")
  foreach ($pt in 'torso_pt','legs_pt') { $x = [int][math]::Floor($meta.$n.$pt[0]); $y = [int][math]::Floor($meta.$n.$pt[1]); $cl = [Img]::Cls($c, $y*1280+$x); $r = 0
    :o while ($r -lt 60) { $r++; foreach ($a in 0..71) { $t = $a * [math]::PI / 36; $xx = [int]($x + $r*[math]::Cos($t)); $yy = [int]($y + $r*[math]::Sin($t)); if ($xx -ge 0 -and $yy -ge 0 -and $xx -lt 1280 -and $yy -lt 720 -and [Img]::Cls($c, $yy*1280+$xx) -ne $cl) { break o } } }
    "contact,$n,$pt,at=$x/$y,on=$($names[$cl]),margin=$r" } }
"## ring cells (dir_height: dir 0 left 1 mid 2 right; height 0 high 1 mid 2 low): screen centre and share under disc r<=34"
foreach ($d in 'engage','close') { $n = "idle-$d"; $c = [Img]::Load("$p\$n.comp.png"); "band_radius,$d,$($meta.$n.band)"
  foreach ($cell in '0_0','1_0','2_0','0_1','1_1','2_1','0_2','1_2','2_2') { $at = $meta.$n.rings.$cell; $u = [Img]::Under($c, $at[0], $at[1], 0, 34)
    $desc = (0..7 | Where-Object { $u[$_] -ge 0.02 } | ForEach-Object { "$($names[$_])=$('{0:0.00}' -f $u[$_])" }) -join ' '
    "lowband,$d,$cell,at=$(F $at[0])/$(F $at[1]),$desc" } }
"## ring contrast (19): every ring found in pattern shots, engage"
foreach ($tier in 1, 5) { foreach ($f in Get-ChildItem "$v\pat-gemma-t$tier" -Filter '*-engage.png' -ErrorAction SilentlyContinue | Sort-Object Name) {
  $im = [Img]::Load($f.FullName)
  foreach ($cell in '0_0','1_0','2_0','0_1','1_1','2_1','0_2','1_2','2_2') { $at = $meta.'idle-engage'.rings.$cell
    if ([Img]::RingHit($im, $at[0], $at[1], 26, 0) -ge 0.55) { "ring,t$tier,$($f.BaseName),$cell,mark,$('{0:0.000}' -f [Img]::RingContrast($im, $at[0], $at[1], 26, 0))" }
    $band = $meta.'idle-engage'.band
    if ([Img]::RingHit($im, $at[0], $at[1], $band, 1) -ge 0.55) { "ring,t$tier,$($f.BaseName),$cell,now-band,$('{0:0.000}' -f [Img]::RingContrast($im, $at[0], $at[1], $band, 1))" }
  } } }
"## bury: |Y(body) - Y(surround 8px)| on stage"
foreach ($st in 'piazza','alley','court') { foreach ($k in 'idle','q','p','big','thrust') { $n = "$k-engage"
  $im = [Img]::Load("$p\$n@$st.png"); $body = [Img]::Or([Img]::Or((Get-M $n 'torso'), (Get-M $n 'legs')), (Get-M $n 'sleeve'))
  $b = [Img]::Bury($im, $body, (Get-Fig $n)); "bury,$st,$n,body=$('{0:0.000}' -f $b[0]),around=$('{0:0.000}' -f $b[1]),diff=$('{0:0.000}' -f [math]::Abs($b[0]-$b[1]))" } }
"## J ruler (plain sword.png, cutl-engage)"
$sw = [Drawing.Bitmap]::new($SwordPng)
$widths = foreach ($y in 0..($sw.Height-1)) { $n = 0; foreach ($x in 0..($sw.Width-1)) { if ($sw.GetPixel($x,$y).A -ge 128) { $n++ } }; $n }
"sword_png,$($sw.Width)x$($sw.Height),$SwordJointTip"
"sword_rows(y:width every 5 from 260)," + ((260..($sw.Height-1) | Where-Object { $_ % 5 -eq 0 } | ForEach-Object { "$($_):$($widths[$_])" }) -join ' ')
$sw.Dispose()
$fistm = Get-M 'cutl-engage' 'fist'
$rows = @{}
foreach ($l in Get-Content "$p\sword_texels.csv") { $a = $l.Split(','); $y = [int]$a[1]; if (-not $rows[$y]) { $rows[$y] = @(0,0) }
  $rows[$y][0]++; $xx = [int]$a[2]; $yy = [int]$a[3]; if ($xx -ge 0 -and $yy -ge 0 -and $xx -lt 1280 -and $yy -lt 720 -and -not $fistm[$yy*1280+$xx]) { $rows[$y][1]++ } }
"sword_cover(y:opaque/not-under-fist every 5 from 240)," + (($rows.Keys | Sort-Object | Where-Object { $_ -ge 240 -and $_ % 5 -eq 0 } | ForEach-Object { "$($_):$($rows[$_][0])/$($rows[$_][1])" }) -join ' ')
"scale,engage=$($meta.'cutl-engage'.scale),close=$($meta.'cutl-close'.scale)"

"## work 1 additions: pose D head line (head point inside head row 0..240, margin >= 5.1), pose G blade view difference, pose H shoulder change"
foreach ($d in 'engage','close') { foreach ($k in 'idle','thrust','cutl','cutr','big','double','p','q','bow') { $n = "$k-$d"
  if ($meta.$n.head_pt) { $y = [double]$meta.$n.head_pt[1]; $src = 'contact_point' } else { $y = ($S[$n].head[5] + $S[$n].head[6]) / 2; $src = 'head mask box' }
  "poseD,$n,headPtY=$(F $y),margin=$(F (240 - $y)),ok=$((240 - $y) -ge 5.1),source=$src" } }
function Get-Free($pose, [string[]]$classes) { $body = [Img]::Or([Img]::Or((Get-M $pose 'head'), (Get-M $pose 'torso')), [Img]::Or([Img]::Or((Get-M $pose 'legs'), (Get-M $pose 'sleeve')), (Get-M $pose 'fist')))
  $m = Get-M $pose $classes[0]; for ($i = 1; $i -lt $classes.Count; $i++) { $m = [Img]::Or($m, (Get-M $pose $classes[$i])) }; $free = [Img]::Sub($m, $body); if ([Img]::Stat($free)[0] -gt 0) { [Img]::Extent($free) } else { 0 } }
foreach ($d in 'engage','close') { $pb = Get-Free "p-$d" @('blade'); $tb = Get-Free "thrust-$d" @('blade','sword'); "pvt,bg,$d,p_blade=$(F $pb),thrust_weapon=$(F $tb),diff=$(F ($pb - $tb))" }
$hd = @{}; foreach ($k in 'idle','q') { $t2 = Get-M "$k-engage" 'torso'; $ts = [Img]::Stat($t2); $tops = foreach ($fr in 0.15, 0.85) { $x = [int]($ts[3] + $fr * ($ts[4] - $ts[3])); $y = 0; while ($y -lt 720 -and -not $t2[$y*1280+$x]) { $y++ }; $y }; $hd[$k] = $tops[1] - $tops[0] }
"poseH2,q,shoulder_diff_change_from_idle=$($hd.q - $hd.idle) (<=2)"
