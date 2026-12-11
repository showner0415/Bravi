# partsclient.ps1 - G02 (decisions 7332-7336): the client picture of a duel opponent built from the game's own parts, waist up, 450x675.
# Parts (torso, head, arm, hand; the other arm is the same arm and hand mirrored) are placed exactly as the duel scene places them: the joint and units_per_px of the
# OpponentArt .tres, the neck / shoulder / hand_at cells of that .tres (default: opponent_art.gd), nothing taken from scene node values except as a cross-check.
# One scale s fits the whole figure into the frame (belt at row 675, head top at row >= 8, four free columns each side). -Overlay adds the hand finishing
# (erase + redraw of brows and mouth, a folded paper) from a .psd1; base.png (parts only) and final.png (finished) are both written.
# The repository is never written: -Out must be outside it. ASCII only. Same input -> same bytes.
param(
  [Parameter(Mandatory)][string]$Art,
  [Parameter(Mandatory)][string]$Scene,
  [Parameter(Mandatory)][string]$Out,
  [string]$Overlay = ''
)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot 'paths.ps1')
Add-Type -AssemblyName System.Drawing
$IC = [Globalization.CultureInfo]::InvariantCulture
$OutFull = [IO.Path]::GetFullPath($Out).TrimEnd('\')
if ($OutFull -ieq $BraviRepo -or $OutFull.StartsWith($BraviRepo + '\', [StringComparison]::OrdinalIgnoreCase)) { throw "-Out must be outside the repository: $OutFull" }
New-Item -ItemType Directory -Force -Path $OutFull | Out-Null

if (-not ('BraviPartsClient' -as [type])) {
Add-Type -ReferencedAssemblies System.Drawing -TypeDefinition @'
using System; using System.Drawing; using System.Drawing.Imaging; using System.Collections.Generic; using System.Runtime.InteropServices;
public static class BraviPartsClient {
  public static byte[] Bytes(Bitmap b) {
    var d = b.LockBits(new Rectangle(0, 0, b.Width, b.Height), ImageLockMode.ReadOnly, PixelFormat.Format32bppArgb);
    var px = new byte[d.Stride * b.Height]; Marshal.Copy(d.Scan0, px, 0, px.Length); b.UnlockBits(d); return px; }
  public static Bitmap LoadArgb(string p) {
    using (var b0 = new Bitmap(p)) { var b = b0.Clone(new Rectangle(0, 0, b0.Width, b0.Height), PixelFormat.Format32bppArgb); b.SetResolution(96, 96); return b; } }
  public static Bitmap ToP(Bitmap s) { var b = s.Clone(new Rectangle(0, 0, s.Width, s.Height), PixelFormat.Format32bppPArgb); b.SetResolution(96, 96); return b; }
  public static Bitmap ToArgb(Bitmap s) { var b = s.Clone(new Rectangle(0, 0, s.Width, s.Height), PixelFormat.Format32bppArgb); b.SetResolution(96, 96); return b; }
  public static Bitmap Flip(Bitmap s) { var b = (Bitmap)s.Clone(); b.RotateFlip(RotateFlipType.RotateNoneFlipX); b.SetResolution(96, 96); return b; }
  // opaque (alpha >= 128) bounding box: x0, y0, x1, y1 (inclusive)
  public static int[] Opaque(Bitmap b) {
    var px = Bytes(b); int W = b.Width, H = b.Height, x0 = W, y0 = H, x1 = -1, y1 = -1;
    for (int y = 0; y < H; y++) for (int x = 0; x < W; x++) if (px[y * W * 4 + x * 4 + 3] >= 128) { if (x < x0) x0 = x; if (x > x1) x1 = x; if (y < y0) y0 = y; if (y > y1) y1 = y; }
    return new int[] { x0, y0, x1, y1 }; }
  static double Luma(byte r, byte g, byte bl) { return 0.2126 * r + 0.7152 * g + 0.0722 * bl; }
  static bool Skin(byte[] p, int i) { byte B = p[i], G = p[i + 1], R = p[i + 2], A = p[i + 3]; return A >= 250 && Luma(R, G, B) >= 130 && R >= G && G >= B && R - B >= 40; }
  // rects: 4 ints per rect (inclusive), circ: 3 doubles per circle (protected). Each hole column run is filled by linear interpolation between the skin colour just above and just below the run
  // (median of skin pixels 2..5 rows away over 9 columns, so the anti-aliased fringe of the old line is never sampled); fewer than 8 skin samples on a side (eye or moustache next to the hole) -> that side is ignored. No horizontal blending, so shadow edges stay straight.
  static byte[] Side(byte[] p, bool[] m, int W, int H, int x, int y0, int dir) {
    var cb = new List<int>(); var cg = new List<int>(); var cr = new List<int>();
    for (int k = 2; k <= 5; k++) for (int xx = x - 4; xx <= x + 4; xx++) { int yy = y0 + dir * k; if (xx < 0 || xx >= W || yy < 0 || yy >= H || m[yy * W + xx]) continue; int i = yy * W * 4 + xx * 4; if (!Skin(p, i)) continue; cb.Add(p[i]); cg.Add(p[i + 1]); cr.Add(p[i + 2]); }
    if (cb.Count < 8) return null; cb.Sort(); cg.Sort(); cr.Sort(); int h = cb.Count / 2;
    return new byte[] { (byte)cb[h], (byte)cg[h], (byte)cr[h] }; }
  public static Bitmap Erase(Bitmap src, int[] rects, double[] circ) {
    int W = src.Width, H = src.Height; var p = Bytes(src); var o = (byte[])p.Clone(); var m = new bool[W * H];
    for (int r = 0; r + 3 < rects.Length; r += 4) for (int y = rects[r + 1]; y <= rects[r + 3]; y++) for (int x = rects[r]; x <= rects[r + 2]; x++) m[y * W + x] = true;
    for (int c = 0; c + 2 < circ.Length; c += 3) for (int y = 0; y < H; y++) for (int x = 0; x < W; x++) {
      double dx = x + 0.5 - circ[c], dy = y + 0.5 - circ[c + 1]; if (dx * dx + dy * dy <= circ[c + 2] * circ[c + 2]) m[y * W + x] = false; }
    for (int x = 0; x < W; x++) { int y = 0;
      while (y < H) { if (!m[y * W + x]) { y++; continue; } int ya = y; while (y < H && m[y * W + x]) y++; int yb = y - 1;
        var A = Side(p, m, W, H, x, ya, -1); var B = Side(p, m, W, H, x, yb, 1); if (A == null && B == null) continue;
        for (int yy = ya; yy <= yb; yy++) { double t = (yb == ya) ? 0.5 : (double)(yy - ya) / (yb - ya); int j = yy * W * 4 + x * 4;
          for (int c = 0; c < 3; c++) { double v = A == null ? B[c] : (B == null ? A[c] : A[c] * (1 - t) + B[c] * t); o[j + c] = (byte)Math.Round(v); } } } }
    var res = new Bitmap(W, H, PixelFormat.Format32bppArgb); res.SetResolution(96, 96);
    var d = res.LockBits(new Rectangle(0, 0, W, H), ImageLockMode.WriteOnly, PixelFormat.Format32bppArgb); Marshal.Copy(o, 0, d.Scan0, o.Length); res.UnlockBits(d); return res; }
  // the dark blob containing the seed: r, g, b (mean of core pixels, luma < 80), area, centre-line length, width = area / length
  public static double[] MeasureLine(Bitmap b, int sx, int sy, int thr) {
    int W = b.Width, H = b.Height; var p = Bytes(b); var lab = new bool[W * H]; var st = new Stack<int>(); int s0 = sy * W + sx;
    Func<int, bool> dark = k => p[k * 4 + 3] >= 128 && Luma(p[k * 4 + 2], p[k * 4 + 1], p[k * 4]) < thr;
    if (!dark(s0)) return new double[] { -1, 0, 0, 0, 0, 0 };
    lab[s0] = true; st.Push(s0); long area = 0; double sr = 0, sg = 0, sb = 0; int core = 0; var sumY = new double[W]; var cnt = new int[W];
    while (st.Count > 0) { int k = st.Pop(); int x = k % W, y = k / W; area++; sumY[x] += y; cnt[x]++;
      if (Luma(p[k * 4 + 2], p[k * 4 + 1], p[k * 4]) < 80) { sr += p[k * 4 + 2]; sg += p[k * 4 + 1]; sb += p[k * 4]; core++; }
      for (int dy = -1; dy <= 1; dy++) for (int dx = -1; dx <= 1; dx++) { int nx = x + dx, ny = y + dy; if (nx < 0 || ny < 0 || nx >= W || ny >= H) continue; int j = ny * W + nx; if (!lab[j] && dark(j)) { lab[j] = true; st.Push(j); } } }
    double len = 0, prev = -1; for (int x = 0; x < W; x++) { if (cnt[x] == 0) continue; double ym = sumY[x] / cnt[x]; if (prev >= 0) len += Math.Sqrt(1 + (ym - prev) * (ym - prev)); prev = ym; }
    if (len < 1) len = 1; if (core == 0) core = 1;
    return new double[] { sr / core, sg / core, sb / core, area, len, area / len }; }
  // median thickness of the dark run that starts at the first opaque pixel of each row (outline thickness), rows y0..y1
  public static double OutlineThickness(Bitmap b, int y0, int y1, int thr) {
    int W = b.Width; var p = Bytes(b); var l = new List<int>();
    for (int y = y0; y <= y1; y++) { int x = 0; while (x < W && p[y * W * 4 + x * 4 + 3] < 128) x++; if (x >= W) continue; int n = 0; while (x < W && p[y * W * 4 + x * 4 + 3] >= 128 && Luma(p[y * W * 4 + x * 4 + 2], p[y * W * 4 + x * 4 + 1], p[y * W * 4 + x * 4]) < thr) { n++; x++; } l.Add(n); }
    l.Sort(); return l.Count == 0 ? 0 : l[l.Count / 2]; }
  // pixels that differ between a and b outside the allowed boxes (4 ints per box: x0, y0, x1, y1 inclusive); also the total differing count
  public static int[] DiffOutside(Bitmap a, Bitmap b, int[] boxes) {
    var pa = Bytes(a); var pb = Bytes(b); int W = a.Width, H = a.Height, outside = 0, total = 0;
    for (int y = 0; y < H; y++) for (int x = 0; x < W; x++) { int i = y * W * 4 + x * 4; if (pa[i] == pb[i] && pa[i + 1] == pb[i + 1] && pa[i + 2] == pb[i + 2] && pa[i + 3] == pb[i + 3]) continue;
      total++; bool inb = false; for (int k = 0; k + 3 < boxes.Length; k += 4) if (x >= boxes[k] && y >= boxes[k + 1] && x <= boxes[k + 2] && y <= boxes[k + 3]) { inb = true; break; } if (!inb) outside++; }
    return new int[] { outside, total }; }
}
'@
}

function Parse-Num([string]$t) { [double]::Parse($t, $IC) }
function Get-V2([string]$text, [string]$key) {
  $m = [regex]::Match($text, '(?m)^\s*(?:@export var )?' + [regex]::Escape($key) + '\s*(?::=|=)\s*Vector2\(\s*([-\d.eE]+)\s*,\s*([-\d.eE]+)\s*\)')
  if (-not $m.Success) { return $null }
  return @((Parse-Num $m.Groups[1].Value), (Parse-Num $m.Groups[2].Value))
}
function Get-NodePos([string]$scene, [string]$name, [string]$parent) {
  $m = [regex]::Match($scene, '\[node name="' + $name + '" type="Node2D" parent="' + [regex]::Escape($parent) + '"\][^\[]*?position = Vector2\(\s*([-\d.]+)\s*,\s*([-\d.]+)\s*\)')
  if (-not $m.Success) { return $null }
  return @((Parse-Num $m.Groups[1].Value), (Parse-Num $m.Groups[2].Value))
}
function Hex-Color([string]$h) { [Drawing.Color]::FromArgb(255, [Convert]::ToInt32($h.Substring(0, 2), 16), [Convert]::ToInt32($h.Substring(2, 2), 16), [Convert]::ToInt32($h.Substring(4, 2), 16)) }

# ---- read the inputs ----
$ArtPath = (Resolve-Path $Art).Path; $ScenePath = (Resolve-Path $Scene).Path
$artText = [IO.File]::ReadAllText($ArtPath, [Text.Encoding]::UTF8)
$sceneText = [IO.File]::ReadAllText($ScenePath, [Text.Encoding]::UTF8)
$gdPath = Join-Path $BraviRepo 'scripts\duel\opponent_art.gd'
$gdText = [IO.File]::ReadAllText($gdPath, [Text.Encoding]::UTF8)
$ext = @{}
foreach ($m in [regex]::Matches($artText, '\[ext_resource [^\]]*?path="([^"]+)" id="([^"]+)"\]')) { $ext[$m.Groups[2].Value] = $m.Groups[1].Value }
function Read-Part([string]$part) {
  $m = [regex]::Match($artText, '\[sub_resource type="Resource" id="part_' + $part + '"\]\r?\n(.*?)(?=\r?\n\[|\z)', 'Singleline')
  if (-not $m.Success) { throw "part_$part not found in the art file" }
  $b = $m.Groups[1].Value
  $tm = [regex]::Match($b, 'texture = ExtResource\("([^"]+)"\)')
  $rel = $ext[$tm.Groups[1].Value] -replace '^res://', ''
  [pscustomobject]@{ Name = $part; Path = (Join-Path $BraviRepo ($rel -replace '/', '\')); Joint = (Get-V2 $b 'joint'); Upp = (Get-V2 $b 'units_per_px') }
}
$P = @{}; foreach ($n in 'torso', 'head', 'arm', 'hand') { $P[$n] = Read-Part $n }
$rm = [regex]::Match($artText, '\[resource\]\r?\n(.*)', 'Singleline'); $resText = $rm.Groups[1].Value
$cells = @{}; $cellSrc = @{}
$gdDefault = @{ neck = 'neck'; shoulder = 'shoulder'; hand_at = 'hand_at' }
foreach ($k in 'neck', 'shoulder', 'hand_at') {
  $v = Get-V2 $resText $k
  if ($v) { $cells[$k] = $v; $cellSrc[$k] = 'art tres' } else { $cells[$k] = Get-V2 $gdText $k; $cellSrc[$k] = 'opponent_art.gd default' }
}
$sceneVals = @{ neck = (Get-NodePos $sceneText 'Head' 'Torso'); shoulder = (Get-NodePos $sceneText 'Arm' 'Torso'); hand_at = (Get-NodePos $sceneText 'Hand' 'Torso/Arm') }
$neck = $cells['neck']; $sho = $cells['shoulder']; $hat = $cells['hand_at']

$bm = @{}; $bmP = @{}; $opq = @{}
foreach ($n in 'torso', 'head', 'arm', 'hand') { $bm[$n] = [BraviPartsClient]::LoadArgb($P[$n].Path); $bmP[$n] = [BraviPartsClient]::ToP($bm[$n]); $opq[$n] = [BraviPartsClient]::Opaque($bm[$n]) }
$flipArm = [BraviPartsClient]::Flip($bmP['arm']); $flipHand = [BraviPartsClient]::Flip($bmP['hand'])

# ---- unit-space boxes (torso origin (0,0)) ----
# placements: name, bitmap, flipped?, node position, joint, units per px
$jt = $P['torso'].Joint; $ut = $P['torso'].Upp; $jh = $P['head'].Joint; $uh = $P['head'].Upp
$ja = $P['arm'].Joint; $ua = $P['arm'].Upp; $jd = $P['hand'].Joint; $ud = $P['hand'].Upp
$posT = @(0.0, 0.0); $posH = @($neck[0], $neck[1])
$posAL = @($sho[0], $sho[1]); $posAR = @(-$sho[0], $sho[1])
$posDL = @(($sho[0] + $hat[0]), ($sho[1] + $hat[1])); $posDR = @((-$sho[0] - $hat[0]), ($sho[1] + $hat[1]))
$aw = $bm['arm'].Width; $dw = $bm['hand'].Width
$layers = @(
  @{ N = 'torso'; B = $bmP['torso']; Pos = $posT; J = $jt; U = $ut; Op = $opq['torso']; Flip = $false },
  @{ N = 'head'; B = $bmP['head']; Pos = $posH; J = $jh; U = $uh; Op = $opq['head']; Flip = $false },
  @{ N = 'arm_l'; B = $bmP['arm']; Pos = $posAL; J = $ja; U = $ua; Op = $opq['arm']; Flip = $false },
  @{ N = 'arm_r'; B = $flipArm; Pos = $posAR; J = @(($aw - $ja[0]), $ja[1]); U = $ua; Op = @(($aw - 1 - $opq['arm'][2]), $opq['arm'][1], ($aw - 1 - $opq['arm'][0]), $opq['arm'][3]); Flip = $true },
  @{ N = 'hand_l'; B = $bmP['hand']; Pos = $posDL; J = $jd; U = $ud; Op = $opq['hand']; Flip = $false },
  @{ N = 'hand_r'; B = $flipHand; Pos = $posDR; J = @(($dw - $jd[0]), $jd[1]); U = $ud; Op = @(($dw - 1 - $opq['hand'][2]), $opq['hand'][1], ($dw - 1 - $opq['hand'][0]), $opq['hand'][3]); Flip = $true }
)
foreach ($l in $layers) {
  $o = $l.Op; $l.UX0 = $l.Pos[0] + ($o[0] - $l.J[0]) * $l.U[0]; $l.UX1 = $l.Pos[0] + ($o[2] + 1 - $l.J[0]) * $l.U[0]
  $l.UY0 = $l.Pos[1] + ($o[1] - $l.J[1]) * $l.U[1]; $l.UY1 = $l.Pos[1] + ($o[3] + 1 - $l.J[1]) * $l.U[1]
}
$byName = @{}; foreach ($l in $layers) { $byName[$l.N] = $l }
$uMinX = ($layers | ForEach-Object { $_.UX0 } | Measure-Object -Minimum).Minimum
$uMaxX = ($layers | ForEach-Object { $_.UX1 } | Measure-Object -Maximum).Maximum
$headTop = $byName['head'].UY0; $beltBottom = $byName['torso'].UY1

$FW = 450; $FH = 675; $TopRow = 8; $SideCols = 4
$sV = ($FH - $TopRow) / ($beltBottom - $headTop)
$sH = ($FW - 2 * $SideCols) / ($uMaxX - $uMinX)
$S = [Math]::Min($sV, $sH)
$cxu = ($uMinX + $uMaxX) / 2
$Ox = $cxu - ($FW / 2) / $S
$Oy = $beltBottom - $FH / $S
$headTopRow = ($headTop - $Oy) * $S
function To-C([double]$ux, [double]$uy) { @((($ux - $Ox) * $S), (($uy - $Oy) * $S)) }

$attr = New-Object Drawing.Imaging.ImageAttributes; $attr.SetWrapMode([Drawing.Drawing2D.WrapMode]::TileFlipXY)
function New-G([Drawing.Bitmap]$b) {
  $g = [Drawing.Graphics]::FromImage($b)
  $g.InterpolationMode = [Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
  $g.PixelOffsetMode = [Drawing.Drawing2D.PixelOffsetMode]::HighQuality
  $g.CompositingMode = [Drawing.Drawing2D.CompositingMode]::SourceOver
  $g.CompositingQuality = [Drawing.Drawing2D.CompositingQuality]::HighQuality
  $g.SmoothingMode = [Drawing.Drawing2D.SmoothingMode]::AntiAlias
  $g
}
function Draw-Layer($g, $l, $bmp) {
  $x = ($l.Pos[0] - $l.J[0] * $l.U[0] - $Ox) * $S; $y = ($l.Pos[1] - $l.J[1] * $l.U[1] - $Oy) * $S
  $w = $bmp.Width * $l.U[0] * $S; $h = $bmp.Height * $l.U[1] * $S
  $pts = [Drawing.PointF[]]@((New-Object Drawing.PointF ([single]$x), ([single]$y)), (New-Object Drawing.PointF ([single]($x + $w)), ([single]$y)), (New-Object Drawing.PointF ([single]$x), ([single]($y + $h))))
  $src = New-Object Drawing.RectangleF 0, 0, ([single]$bmp.Width), ([single]$bmp.Height)
  $g.DrawImage($bmp, $pts, $src, [Drawing.GraphicsUnit]::Pixel, $attr)
}

# ---- overlay data ----
$ov = $null
if ($Overlay) { $ov = Import-PowerShellDataFile -Path (Resolve-Path $Overlay).Path }
$lineInfo = $null; $handThick = 0.0
$allow = New-Object Collections.Generic.List[int]
$headFinal = $null
if ($ov) {
  $ms = [BraviPartsClient]::MeasureLine($bm['head'], [int]$ov.LineSeed[0], [int]$ov.LineSeed[1], [int]$ov.LineThreshold)
  if ($ms[0] -lt 0) { throw 'LineSeed is not on a dark pixel of head.png' }
  $lineInfo = $ms
  $handThick = [BraviPartsClient]::OutlineThickness($bm['hand'], 40, 90, 95)
  $rects = New-Object Collections.Generic.List[int]
  foreach ($e in $ov.EraseRects) { foreach ($v in $e.Rect) { $rects.Add([int]$v) } }
  $circ = New-Object Collections.Generic.List[double]
  foreach ($c in $ov.ProtectCircles) { foreach ($v in $c) { $circ.Add([double]$v) } }
  $headFinal = [BraviPartsClient]::ToP([BraviPartsClient]::Erase($bm['head'], $rects.ToArray(), $circ.ToArray()))
}
function Head-To-C([double]$hx, [double]$hy) { To-C ($posH[0] + ($hx - $jh[0]) * $uh[0]) ($posH[1] + ($hy - $jh[1]) * $uh[1]) }
function Hand-To-C([double]$hx, [double]$hy) { To-C ($posDL[0] + ($hx - $jd[0]) * $ud[0]) ($posDL[1] + ($hy - $jd[1]) * $ud[1]) }
function Add-Box([double]$x0, [double]$y0, [double]$x1, [double]$y1, [double]$pad) {
  $m = [int]$ov.BoxMargin
  $allow.Add([int][Math]::Floor([Math]::Min($x0, $x1) - $pad - $m)); $allow.Add([int][Math]::Floor([Math]::Min($y0, $y1) - $pad - $m))
  $allow.Add([int][Math]::Ceiling([Math]::Max($x0, $x1) + $pad + $m)); $allow.Add([int][Math]::Ceiling([Math]::Max($y0, $y1) + $pad + $m))
}
function Quad-Points([double[]]$p0, [double[]]$c, [double[]]$p1) {
  # quadratic curve as the equivalent cubic bezier for GraphicsPath
  $c1 = @(($p0[0] + 2.0 / 3 * ($c[0] - $p0[0])), ($p0[1] + 2.0 / 3 * ($c[1] - $p0[1])))
  $c2 = @(($p1[0] + 2.0 / 3 * ($c[0] - $p1[0])), ($p1[1] + 2.0 / 3 * ($c[1] - $p1[1])))
  , @($p0, $c1, $c2, $p1)
}

$linePenW = 0.0; $mouthPenW = 0.0; $paperPenW = 0.0; $paperCorners = $null
if ($ov) {
  $linePenW = $lineInfo[5] * $uh[0] * $S
  $mouthPenW = $linePenW * [double]$ov.Mouth.WidthFactor
  $paperPenW = $handThick * $ud[0] * $S
}

function Draw-Curve($g, [double[]]$a, [double[]]$c, [double[]]$b, [double]$pw, $col) {
  $pts = Quad-Points $a $c $b
  $ca = Head-To-C $pts[0][0] $pts[0][1]; $c1 = Head-To-C $pts[1][0] $pts[1][1]; $c2 = Head-To-C $pts[2][0] $pts[2][1]; $cb = Head-To-C $pts[3][0] $pts[3][1]
  $path = New-Object Drawing.Drawing2D.GraphicsPath
  $path.AddBezier([single]$ca[0], [single]$ca[1], [single]$c1[0], [single]$c1[1], [single]$c2[0], [single]$c2[1], [single]$cb[0], [single]$cb[1])
  $pen = New-Object Drawing.Pen $col, ([single]$pw); $pen.StartCap = 'Round'; $pen.EndCap = 'Round'; $pen.LineJoin = 'Round'
  $g.DrawPath($pen, $path)
  $bb = $path.GetBounds(); Add-Box $bb.Left $bb.Top $bb.Right $bb.Bottom ($pw / 2); $pen.Dispose(); $path.Dispose()
}

function Draw-Paper($g) {
  $pp = $ov.Paper; $th = [Math]::PI * [double]$pp.AngleDeg / 180.0; $co = [Math]::Cos($th); $si = [Math]::Sin($th)
  $W = [double]$pp.Size[0]; $H = [double]$pp.Size[1]
  function Loc([double]$u, [double]$v) { @(([double]$pp.Center[0] + $u * $co - $v * $si), ([double]$pp.Center[1] + $u * $si + $v * $co)) }
  $ex = [double]$pp.EarFrac[0] * $W; $ey = [double]$pp.EarFrac[1] * $H
  $Pc = @(($W / 2), (-$H / 2)); $A = @((($W / 2) - $ex), (-$H / 2)); $B = @(($W / 2), ((-$H / 2) + $ey))
  $dx = $B[0] - $A[0]; $dy = $B[1] - $A[1]; $t = (($Pc[0] - $A[0]) * $dx + ($Pc[1] - $A[1]) * $dy) / ($dx * $dx + $dy * $dy)
  $Fx = $A[0] + $t * $dx; $Fy = $A[1] + $t * $dy; $Cp = @((2 * $Fx - $Pc[0]), (2 * $Fy - $Pc[1]))
  $penta = @((Loc (-$W / 2) (-$H / 2)), (Loc $A[0] $A[1]), (Loc $B[0] $B[1]), (Loc ($W / 2) ($H / 2)), (Loc (-$W / 2) ($H / 2)))
  $flap = @((Loc $A[0] $A[1]), (Loc $B[0] $B[1]), (Loc $Cp[0] $Cp[1]))
  function To-PtF($list) { $r = @(); foreach ($q in $list) { $c = Hand-To-C $q[0] $q[1]; $r += (New-Object Drawing.PointF ([single]$c[0]), ([single]$c[1])) }; , $r }
  $pa = To-PtF $penta; $fa = To-PtF $flap
  $g.FillPolygon((New-Object Drawing.SolidBrush (Hex-Color $pp.Fill)), [Drawing.PointF[]]$pa)
  $g.FillPolygon((New-Object Drawing.SolidBrush (Hex-Color $pp.Shade)), [Drawing.PointF[]]$fa)
  $lc = [Drawing.Color]::FromArgb(255, [int][Math]::Round($lineInfo[0]), [int][Math]::Round($lineInfo[1]), [int][Math]::Round($lineInfo[2]))
  $pen = New-Object Drawing.Pen $lc, ([single]$paperPenW); $pen.LineJoin = 'Round'
  $g.DrawPolygon($pen, [Drawing.PointF[]]$pa)
  $xs = @($pa | ForEach-Object { $_.X }); $ys = @($pa | ForEach-Object { $_.Y })
  Add-Box (($xs | Measure-Object -Minimum).Minimum) (($ys | Measure-Object -Minimum).Minimum) (($xs | Measure-Object -Maximum).Maximum) (($ys | Measure-Object -Maximum).Maximum) ($paperPenW / 2)
  $script:paperCorners = $pa; $pen.Dispose()
}

function Compose([bool]$finish) {
  $bmp = New-Object Drawing.Bitmap $FW, $FH, ([Drawing.Imaging.PixelFormat]::Format32bppPArgb); $bmp.SetResolution(96, 96)
  $g = New-G $bmp; $g.Clear([Drawing.Color]::Transparent)
  Draw-Layer $g $byName['torso'] $byName['torso'].B
  $hb = if ($finish -and $headFinal) { $headFinal } else { $byName['head'].B }
  Draw-Layer $g $byName['head'] $hb
  if ($finish -and $ov) {
    $lc = [Drawing.Color]::FromArgb(255, [int][Math]::Round($lineInfo[0]), [int][Math]::Round($lineInfo[1]), [int][Math]::Round($lineInfo[2]))
    foreach ($br in $ov.Brows) { Draw-Curve $g $br.Outer $br.Ctrl $br.Inner $linePenW $lc }
    Draw-Curve $g $ov.Mouth.Left $ov.Mouth.Ctrl $ov.Mouth.Right $mouthPenW $lc
    foreach ($e in $ov.EraseRects) { $r = $e.Rect; $a = Head-To-C $r[0] $r[1]; $b = Head-To-C ($r[2] + 1) ($r[3] + 1); Add-Box $a[0] $a[1] $b[0] $b[1] 0 }
  }
  Draw-Layer $g $byName['arm_l'] $byName['arm_l'].B
  Draw-Layer $g $byName['arm_r'] $byName['arm_r'].B
  if ($finish -and $ov) { Draw-Paper $g }
  Draw-Layer $g $byName['hand_l'] $byName['hand_l'].B
  Draw-Layer $g $byName['hand_r'] $byName['hand_r'].B
  $g.Dispose()
  [BraviPartsClient]::ToArgb($bmp)
}

$base = Compose $false
$basePath = Join-Path $OutFull 'base.png'; $base.Save($basePath, [Drawing.Imaging.ImageFormat]::Png)
$final = $null; $finalPath = ''; $diff = $null
if ($ov) {
  $final = Compose $true
  $finalPath = Join-Path $OutFull 'final.png'; $final.Save($finalPath, [Drawing.Imaging.ImageFormat]::Png)
  $diff = [BraviPartsClient]::DiffOutside($base, $final, $allow.ToArray())
}


# ---- frame check on base ----
$bb = [BraviPartsClient]::Opaque($base)
$topFree = $bb[1]; $leftFree = $bb[0]; $rightFree = $FW - 1 - $bb[2]; $botRow = $bb[3] + 1

# ---- report ----
$Rp = New-Object Collections.Generic.List[string]
function F3($v) { ([double]$v).ToString('0.###', $IC) }
$Rp.Add("partsclient report (ASCII)")
$Rp.Add("inputs: art=$ArtPath ; scene=$ScenePath ; overlay=$(if ($Overlay) { (Resolve-Path $Overlay).Path } else { '(none)' })")
foreach ($n in 'torso', 'head', 'arm', 'hand') { $Rp.Add("input $n : $($P[$n].Path) size $($bm[$n].Width)x$($bm[$n].Height) joint $(F3 $P[$n].Joint[0]),$(F3 $P[$n].Joint[1]) units_per_px $(F3 $P[$n].Upp[0]),$(F3 $P[$n].Upp[1]) opaque $($opq[$n] -join ',') sha256 $((Get-FileHash $P[$n].Path -Algorithm SHA256).Hash)") }
$Rp.Add("sha256 art $((Get-FileHash $ArtPath -Algorithm SHA256).Hash) scene $((Get-FileHash $ScenePath -Algorithm SHA256).Hash)$(if ($Overlay) { ' overlay ' + (Get-FileHash $Overlay -Algorithm SHA256).Hash })")
foreach ($k in 'neck', 'shoulder', 'hand_at') {
  $scv = $sceneVals[$k]; $tag = if ($scv -and ([Math]::Abs($scv[0] - $cells[$k][0]) -lt 1e-6) -and ([Math]::Abs($scv[1] - $cells[$k][1]) -lt 1e-6)) { 'matches scene node' } elseif ($scv) { "DIFFERS from scene node $(F3 $scv[0]),$(F3 $scv[1])" } else { 'scene node not found' }
  $Rp.Add("cell $k = $(F3 $cells[$k][0]),$(F3 $cells[$k][1]) ($($cellSrc[$k]); $tag)")
}
$Rp.Add("placement: unit = node position + (pixel - joint) * units_per_px, torso origin (0,0); mirrored arm/hand: x negated, image flipped, joint = width - joint.x")
$Rp.Add("draw order: torso, head, [brows, mouth], arm_l, arm_r, [paper], hand_l, hand_r")
$Rp.Add("unit box x $(F3 $uMinX)..$(F3 $uMaxX) ; head top y $(F3 $headTop) ; belt bottom y $(F3 $beltBottom)")
$Rp.Add("scale s = $(F3 $S) canvas px per unit (sV $(F3 $sV), sH $(F3 $sH)); canvas origin unit ($(F3 $Ox), $(F3 $Oy))")
foreach ($l in $layers) {
  $pxw = $l.Op[2] - $l.Op[0] + 1; $pxh = $l.Op[3] - $l.Op[1] + 1
  $a = To-C $l.UX0 $l.UY0; $b = To-C $l.UX1 $l.UY1
  $Rp.Add("part $($l.N): px scale x $(F3 ($l.U[0] * $S)) y $(F3 ($l.U[1] * $S)) ; opaque width px $pxw -> units $(F3 ($pxw * $l.U[0])) -> canvas $(F3 ($pxw * $l.U[0] * $S)) ; drawn opaque box x $(F3 $a[0])..$(F3 $b[0]) y $(F3 $a[1])..$(F3 $b[1])")
}
$fhU = $null
if ($ov) { $fhU = ([double]$ov.FaceBottom - [double]$ov.FaceTop) * $uh[0] * $S }
$Rp.Add("frame (base): top free rows $topFree (need >= 8), left free cols $leftFree, right free cols $rightFree (need >= 4), belt bottom row $botRow (want 675)")
if ($ov) {
  $Rp.Add("face height Fh ~ $(F3 $fhU) canvas px (head px $($ov.FaceTop)..$($ov.FaceBottom); window 153.4..207.6 - outside is carried over, not corrected)")
  $Rp.Add("measured line (old left brow, seed $($ov.LineSeed -join ',')): colour $('{0:X2}{1:X2}{2:X2}' -f [int][Math]::Round($lineInfo[0]), [int][Math]::Round($lineInfo[1]), [int][Math]::Round($lineInfo[2])) area $(F3 $lineInfo[3]) length $(F3 $lineInfo[4]) width head px $(F3 $lineInfo[5]) -> canvas px $(F3 $linePenW)")
  $Rp.Add("mouth pen canvas px $(F3 $mouthPenW) (factor $($ov.Mouth.WidthFactor)) ; hand outline thickness hand px $(F3 $handThick) -> paper pen canvas px $(F3 $paperPenW)")
  $Rp.Add("brow lift (inner end higher than outer, head px) $(F3 $ov.LiftPx) = $(F3 ([double]$ov.LiftPx / ([double]$ov.FaceBottom - [double]$ov.FaceTop))) Fh (window -0.02..+0.03)")
  $pxs = @($paperCorners | ForEach-Object { $_.X }); $pys = @($paperCorners | ForEach-Object { $_.Y })
  $pw = ($pxs | Measure-Object -Maximum).Maximum - ($pxs | Measure-Object -Minimum).Minimum
  $Rp.Add("paper bbox canvas x $(F3 ($pxs | Measure-Object -Minimum).Minimum)..$(F3 ($pxs | Measure-Object -Maximum).Maximum) y $(F3 ($pys | Measure-Object -Minimum).Minimum)..$(F3 ($pys | Measure-Object -Maximum).Maximum) ; width $(F3 $pw) px = $(F3 ($pw / ([double]$fhU * 1.0))) Fh (inside frame: left >= 4 $((($pxs | Measure-Object -Minimum).Minimum) -ge 4))")
  $Rp.Add("allowed boxes (canvas, inclusive x0,y0,x1,y1, margin $($ov.BoxMargin)): " + ((0..([int]($allow.Count / 4) - 1) | ForEach-Object { '[' + (($allow.GetRange($_ * 4, 4)) -join ',') + ']' }) -join ' '))
  $Rp.Add("final vs base: changed pixels $($diff[1]) ; outside allowed boxes $($diff[0])   (this duplicates part of the 7336 a check; the boxes above are the 7334 ones)")
}
$Rp.Add("base $basePath sha256 $((Get-FileHash $basePath -Algorithm SHA256).Hash)")
if ($ov) { $Rp.Add("final $finalPath sha256 $((Get-FileHash $finalPath -Algorithm SHA256).Hash)") }
[IO.File]::WriteAllLines((Join-Path $OutFull 'report.txt'), $Rp, (New-Object Text.UTF8Encoding($false)))
$Rp | ForEach-Object { $_ }
