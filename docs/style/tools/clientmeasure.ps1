# clientmeasure.ps1 - plan 057 decision 969 (BACKLOG 054-1): the client-picture rulers of plans 054 and 056 in one tool, out of the work folders.
# One image: the fitted 450x675 asset, or a basis original (1024x1536 on its grey ground) that is cut and fitted first (measure.ps1 four borders, or the no-bottom
# flood for a figure that runs off the bottom edge - 045b cutC; then fitclient.ps1) inside the work folder of paths.ps1. The repository is never written.
# Rulers: the face box (the skin blob opened 7x7 - 056, a hair parting is not the face) and its height against clara / vittorio taken the same way, the first opaque
# row and the frame, the head-top mass (opened 7x7 - 871a) with its rise and flatness (056), the torso shoulder (fixed: ShoulderFix), the thicker forearm (fixed: 867d),
# the brows' tilt (054 D3), the lens circle (056), the prop's long axis / fill / widths (054), a dark prop's mass (056), a wig's hull fill (054), the holes against
# allowed boxes (-Pockets, plan 057 T1), d2 (decision 970) with its blobs and boxes, and the representative face's colour (034 decision 348).
# Readings of plan 054 on the face box without the opening are written with the suffix _lit, so the recorded values stay comparable.
# Classes come from the palette table below (the eleven's spec colour blocks, decision 868's three, serafina's measured palette) or -Pal. Output: an ASCII CSV name,key,value.
# Ratios are 3 decimals, pixels as measured. ASCII only.
param(
  [Parameter(Mandatory)][string]$Img,
  [Parameter(Mandatory)][string]$Out,
  [string]$Name = '',
  [string]$Pal = '',
  [ValidateSet('', 'four', 'nobottom')][string]$CutMode = '',
  [string]$Pockets = '',
  [string]$Hint = '',
  [switch]$Quiet
)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot 'paths.ps1')
Add-Type -AssemblyName System.Drawing
if (-not ('BraviClientMeasure' -as [type])) {
Add-Type -ReferencedAssemblies System.Drawing -TypeDefinition @'
using System; using System.Drawing; using System.Drawing.Imaging; using System.Collections.Generic; using System.Runtime.InteropServices; using System.Text; using System.Globalization;
public static class BraviClientMeasure {
  public static int W, H; public static byte[] A, R, G, B; public static int[] Cls, Ero; public static List<string> Names = new List<string>(); public static List<string> Roles = new List<string>();
  static List<int[]> pal = new List<int[]>(); // r,g,b,class
  public static int FX0, FY0, FX1, FY1, FaceLabel; public static int[] FaceLab; public static bool HasFace;
  public static int[] EyeA, EyeB, Mouth; public static double EyeRow;
  public static List<int[]> FaceBl = new List<int[]>(); public static int FacePick = -1; // G01 (decision 7304): read only by ChinJoin, never by the old rulers
  static CultureInfo IC = CultureInfo.InvariantCulture;
  public static string F(double v) { return v.ToString("0.###", IC); }
  public static void Load(string p) {
    var b0 = new Bitmap(p); var b = new Bitmap(b0.Width, b0.Height, PixelFormat.Format32bppArgb); using (var g = Graphics.FromImage(b)) g.DrawImage(b0, 0, 0, b0.Width, b0.Height); b0.Dispose();
    W = b.Width; H = b.Height; var d = b.LockBits(new Rectangle(0, 0, W, H), ImageLockMode.ReadOnly, PixelFormat.Format32bppArgb); int st = d.Stride; var px = new byte[st * H]; Marshal.Copy(d.Scan0, px, 0, px.Length); b.UnlockBits(d); b.Dispose();
    A = new byte[W * H]; R = new byte[W * H]; G = new byte[W * H]; B = new byte[W * H];
    for (int y = 0; y < H; y++) for (int x = 0; x < W; x++) { int i = y * st + x * 4, k = y * W + x; B[k] = px[i]; G[k] = px[i + 1]; R[k] = px[i + 2]; A[k] = px[i + 3]; }
    HasFace = false; EyeA = null; EyeB = null; Mouth = null; FaceBl = new List<int[]>(); FacePick = -1; }
  public static double Y(int k) { return (0.2126 * R[k] + 0.7152 * G[k] + 0.0722 * B[k]) / 255.0; }
  // palette: "name:RRGGBB/RRGGBB:role;..."  roles: skin body rep prop hair veil wig brim scarf other
  public static void Classify(string palette, int tol) {
    Names.Clear(); Roles.Clear(); pal.Clear();
    foreach (var e in palette.Split(';')) { if (e.Trim() == "") continue; var p = e.Trim().Split(':'); int c = Names.Count; Names.Add(p[0]); Roles.Add(p[2]);
      foreach (var h in p[1].Split('/')) pal.Add(new int[] { Convert.ToInt32(h.Substring(0, 2), 16), Convert.ToInt32(h.Substring(2, 2), 16), Convert.ToInt32(h.Substring(4, 2), 16), c }); }
    Cls = new int[W * H];
    for (int k = 0; k < W * H; k++) { if (A[k] < 128) { Cls[k] = -1; continue; } if (Y(k) < 0.22) { Cls[k] = -2; continue; }
      int best = -3, bd = 9999; foreach (var q in pal) { int dd = Math.Max(Math.Abs(R[k] - q[0]), Math.Max(Math.Abs(G[k] - q[1]), Math.Abs(B[k] - q[2]))); if (dd < bd) { bd = dd; best = q[3]; } }
      Cls[k] = bd <= tol ? best : -3; }
    Ero = new int[W * H];
    for (int y = 0; y < H; y++) for (int x = 0; x < W; x++) { int k = y * W + x, c = Cls[k]; if (c < 0) { Ero[k] = c; continue; } bool ok = true;
      for (int dy = -1; dy <= 1 && ok; dy++) for (int dx = -1; dx <= 1; dx++) { int nx = x + dx, ny = y + dy; if (nx < 0 || ny < 0 || nx >= W || ny >= H || Cls[ny * W + nx] != c) { ok = false; break; } }
      Ero[k] = ok ? c : -3; } }
  public static bool[] RoleMask(string roles, bool eroded) { var rs = new HashSet<string>(roles.Split(',')); var m = new bool[W * H]; var src = eroded ? Ero : Cls;
    for (int k = 0; k < W * H; k++) { int c = src[k]; if (c >= 0 && (rs.Contains(Roles[c]) || rs.Contains(Names[c]))) m[k] = true; } return m; }
  // blobs {x0,y0,x1,y1,n}, label array (index into list, -1 none)
  public static List<int[]> Blobs(bool[] m, out int[] lab) {
    lab = new int[W * H]; for (int k = 0; k < W * H; k++) lab[k] = -1; var res = new List<int[]>(); var stk = new Stack<int>();
    for (int s = 0; s < W * H; s++) { if (!m[s] || lab[s] >= 0) continue; int id = res.Count; int x0 = W, y0 = H, x1 = -1, y1 = -1, n = 0; lab[s] = id; stk.Push(s);
      while (stk.Count > 0) { int c = stk.Pop(), cx = c % W, cy = c / W; n++; if (cx < x0) x0 = cx; if (cx > x1) x1 = cx; if (cy < y0) y0 = cy; if (cy > y1) y1 = cy;
        for (int dy = -1; dy <= 1; dy++) for (int dx = -1; dx <= 1; dx++) { int nx = cx + dx, ny = cy + dy; if (nx < 0 || ny < 0 || nx >= W || ny >= H) continue; int kk = ny * W + nx; if (m[kk] && lab[kk] < 0) { lab[kk] = id; stk.Push(kk); } } }
      res.Add(new int[] { x0, y0, x1, y1, n }); }
    return res; }
  public static int FW { get { return FX1 - FX0 + 1; } } public static int FH { get { return FY1 - FY0 + 1; } }
  // mFace: the skin blob (eroded) that is highest among the skin blobs of at least a quarter of the biggest one's area
  public static string Face(string skinRoles) {
    var m = RoleMask(skinRoles, true); int[] lab; var bl = Blobs(m, out lab); int maxN = 0; foreach (var b in bl) if (b[4] > maxN) maxN = b[4];
    int pick = -1; for (int i = 0; i < bl.Count; i++) { if (bl[i][4] * 4 < maxN) continue; if (pick < 0 || bl[i][1] < bl[pick][1]) pick = i; }
    if (pick < 0) { HasFace = false; return "face none"; }
    FaceBl = bl; FacePick = pick; FaceLab = lab; FaceLabel = pick; FX0 = bl[pick][0]; FY0 = bl[pick][1]; FX1 = bl[pick][2]; FY1 = bl[pick][3]; HasFace = true; int nn = bl[pick][4];
    // a face cut in two by a closed line across it (cornelia's spectacles): a skin blob at least 0.8 of the face width that starts within 12 px under it is the same face;
    // then the blobs inside the joined box (the skin inside the lenses). A neck is narrower than 0.8 of the face and stays out. The pieces are relabelled to the face.
    string merged = ""; bool again = true;
    while (again) { again = false; for (int i = 0; i < bl.Count; i++) { if (i == pick || bl[i][4] < 0) continue; var b = bl[i]; int bw = b[2] - b[0] + 1;
        bool below = bw >= 0.8 * FW && b[1] <= FY1 + 12 && b[1] > FY0 && Math.Min(b[2], FX1) - Math.Max(b[0], FX0) + 1 >= 0.8 * bw;
        bool inside = b[0] >= FX0 && b[2] <= FX1 && b[1] >= FY0 && b[3] <= FY1;
        if (!below && !inside) continue; for (int k = 0; k < W * H; k++) if (lab[k] == i) lab[k] = pick; nn += b[4]; merged += string.Format(" +{0},{1}-{2},{3}", b[0], b[1], b[2], b[3]);
        FX0 = Math.Min(FX0, b[0]); FY0 = Math.Min(FY0, b[1]); FX1 = Math.Max(FX1, b[2]); FY1 = Math.Max(FY1, b[3]); b[4] = -1; again = true; } }
    return string.Format("face box {0},{1}-{2},{3} Fw {4} Fh {5} n {6} (skin blobs {7}, biggest {8}{9})", FX0, FY0, FX1, FY1, FW, FH, nn, bl.Count, maxN, merged == "" ? "" : "; joined" + merged); }
  // dark blobs inside the face box whose box border (+3 px) lies mostly on the face blob
  static List<int[]> Enclosed(out int[] dlab) {
    var m = new bool[W * H]; for (int k = 0; k < W * H; k++) m[k] = Cls[k] == -2; var bl = Blobs(m, out dlab); var res = new List<int[]>();
    for (int i = 0; i < bl.Count; i++) { var b = bl[i]; if (b[0] < FX0 || b[2] > FX1 || b[1] < FY0 || b[3] > FY1 || b[4] < 3) continue;
      int tot = 0, on = 0; for (int x = b[0] - 3; x <= b[2] + 3; x++) foreach (int y in new int[] { b[1] - 3, b[3] + 3 }) { tot++; if (x >= 0 && y >= 0 && x < W && y < H && FaceLab[y * W + x] == FaceLabel) on++; }
      for (int y = b[1] - 3; y <= b[3] + 3; y++) foreach (int x in new int[] { b[0] - 3, b[2] + 3 }) { tot++; if (x >= 0 && y >= 0 && x < W && y < H && FaceLab[y * W + x] == FaceLabel) on++; }
      if (on >= 0.6 * tot) res.Add(new int[] { b[0], b[1], b[2], b[3], b[4], i }); }
    return res; }
  // mode "dot" (solid round eyes) or "bar" (squint lines: the lower pair of bars - the brows are above)
  public static string Eyes(string mode) {
    int[] dlab; var c = Enclosed(out dlab); var cand = new List<int[]>();
    foreach (var b in c) { double w = b[2] - b[0] + 1, h = b[3] - b[1] + 1; if (h > 0.25 * FH || w > 0.4 * FW) continue; double asp = w / h, sol = b[4] / (w * h);
      if (mode == "dot" && sol >= 0.45 && asp >= 0.5 && asp <= 2.2) cand.Add(b); if (mode == "bar" && asp >= 2.0) cand.Add(b); }
    int[] ba = null, bb = null; double score = -1;
    for (int i = 0; i < cand.Count; i++) for (int j = i + 1; j < cand.Count; j++) { var a = cand[i]; var q = cand[j]; double ay = (a[1] + a[3]) / 2.0, qy = (q[1] + q[3]) / 2.0, ax = (a[0] + a[2]) / 2.0, qx = (q[0] + q[2]) / 2.0;
      if (Math.Abs(ay - qy) > 0.08 * FH) continue; double dx = Math.Abs(ax - qx); if (dx < 0.2 * FW || dx > 0.75 * FW) continue; double my = (ay + qy) / 2;
      if (my > FY0 + 0.7 * FH) continue; double s = mode == "dot" ? a[4] + q[4] : my; if (s > score) { score = s; ba = a; bb = q; } }
    if (ba == null) { EyeA = null; EyeB = null; return string.Format("eyes ({0}) none - candidates {1}", mode, cand.Count); }
    if (ba[0] > bb[0]) { var t = ba; ba = bb; bb = t; } EyeA = ba; EyeB = bb; EyeRow = ((ba[1] + ba[3]) / 2.0 + (bb[1] + bb[3]) / 2.0) / 2;
    // mouth: the biggest enclosed dark blob below the eye row + 0.15 Fh
    int[] mo = null; foreach (var b in c) { if (b == ba || b == bb) continue; double cy = (b[1] + b[3]) / 2.0; if (cy < EyeRow + 0.15 * FH) continue; if (mo == null || b[4] > mo[4]) mo = b; }
    Mouth = mo; string ms = mo == null ? "mouth none" : string.Format("mouth {0},{1}-{2},{3} n {4}", mo[0], mo[1], mo[2], mo[3], mo[4]);
    string teeth = ""; if (mo != null) { int holes, bright; MouthHoles(mo, dlab, out holes, out bright); int area = (mo[2] - mo[0] + 1) * (mo[3] - mo[1] + 1); teeth = string.Format(" | inside the mouth: hole px {0}, bright (Y >= 0.70) {1} = {2} of the mouth box {3}", holes, bright, F((double)bright / area), area); }
    return string.Format("eyes ({0}) L {1},{2}-{3},{4} R {5},{6}-{7},{8} row {9} | {10}{11}", mode, ba[0], ba[1], ba[2], ba[3], bb[0], bb[1], bb[2], bb[3], F(EyeRow), ms, teeth); }
  // the two brows (plan 054 board D3, main's ask): the two biggest dark blobs inside the face box with width >= 1.4 x height whose centre is above the eye row (Eyes first).
  // A straight line is fitted through each (least squares y on x); "inner" is the end nearer the face centre. lift = y(outer end) - y(inner end) in px: > 0 the inner end is HIGHER
  // (lifted - worried / wronged), < 0 the inner end is LOWER (slanting down to the nose - the angry brow). Also the angle of the line from horizontal, signed like lift.
  public static string Brows() {
    if (EyeA == null) return "brows: no eye row";
    // every dark blob whose box lies inside the face box above the eye row (a brow near the headscarf edge fails the skin-border test of Enclosed, so it is not used here)
    var dm = new bool[W * H]; for (int k = 0; k < W * H; k++) dm[k] = Cls[k] == -2; int[] dlab; var all = Blobs(dm, out dlab); var cand = new List<int[]>();
    for (int i = 0; i < all.Count; i++) { var b = all[i]; if (b[0] < FX0 - 2 || b[2] > FX1 + 2 || b[1] < FY0 - 2 || b[4] < 10) continue; if ((b[0] == EyeA[0] && b[1] == EyeA[1]) || (b[0] == EyeB[0] && b[1] == EyeB[1])) continue;
      double w = b[2] - b[0] + 1, h = b[3] - b[1] + 1; double cy = (b[1] + b[3]) / 2.0; if (w < 1.4 * h || cy >= EyeRow || b[3] >= EyeRow + 2) continue; cand.Add(new int[] { b[0], b[1], b[2], b[3], b[4], i }); }
    cand.Sort((p, q) => q[4].CompareTo(p[4])); if (cand.Count < 2) return "brows: found " + cand.Count;
    double fc = (FX0 + FX1) / 2.0; var sb = new StringBuilder("brows (lift = y outer end - y inner end; > 0 inner end higher):"); LastLift = new List<double>();
    var two = new List<int[]> { cand[0], cand[1] }; two.Sort((p, q) => p[0].CompareTo(q[0]));
    foreach (var b in two) { double sx = 0, sy = 0, sxx = 0, sxy = 0; int n = 0;
      for (int y = b[1]; y <= b[3]; y++) for (int x = b[0]; x <= b[2]; x++) if (dlab[y * W + x] == b[5]) { n++; sx += x; sy += y; sxx += (double)x * x; sxy += (double)x * y; }
      double slope = (n * sxy - sx * sy) / (n * sxx - sx * sx), icpt = (sy - slope * sx) / n; double yl = slope * b[0] + icpt, yr = slope * b[2] + icpt;
      bool leftIsInner = Math.Abs(b[0] - fc) < Math.Abs(b[2] - fc); double yin = leftIsInner ? yl : yr, yout = leftIsInner ? yr : yl; double lift = yout - yin; LastLift.Add(lift);
      sb.Append(string.Format(" [{0} brow box {1},{2}-{3},{4}: inner y {5}, outer y {6}, lift {7} px = {8} Fh, {9} deg]", (b[0] + b[2]) / 2.0 < fc ? "left" : "right", b[0], b[1], b[2], b[3], F(yin), F(yout), F(lift), F(lift / FH), F(Math.Atan(Math.Abs(slope)) * 180 / Math.PI * Math.Sign(lift)))); }
    return sb.ToString(); }
  public static List<double> LastLift = new List<double>();
  static void MouthHoles(int[] mo, int[] dlab, out int holes, out int bright) {
    int x0 = mo[0], y0 = mo[1], x1 = mo[2], y1 = mo[3], w = x1 - x0 + 1, h = y1 - y0 + 1; var outside = new bool[w * h]; var q = new Queue<int>();
    Func<int, int, bool> wall = (x, y) => dlab[y * W + x] == mo[5];
    for (int x = x0; x <= x1; x++) foreach (int y in new int[] { y0, y1 }) { int k = (y - y0) * w + (x - x0); if (!wall(x, y) && !outside[k]) { outside[k] = true; q.Enqueue(k); } }
    for (int y = y0; y <= y1; y++) foreach (int x in new int[] { x0, x1 }) { int k = (y - y0) * w + (x - x0); if (!wall(x, y) && !outside[k]) { outside[k] = true; q.Enqueue(k); } }
    while (q.Count > 0) { int k = q.Dequeue(), lx = k % w, ly = k / w; int[,] nb = { { 1, 0 }, { -1, 0 }, { 0, 1 }, { 0, -1 } };
      for (int t = 0; t < 4; t++) { int nx = lx + nb[t, 0], ny = ly + nb[t, 1]; if (nx < 0 || ny < 0 || nx >= w || ny >= h) continue; int kk = ny * w + nx; if (outside[kk] || wall(nx + x0, ny + y0)) continue; outside[kk] = true; q.Enqueue(kk); } }
    holes = 0; bright = 0; for (int ly = 0; ly < h; ly++) for (int lx = 0; lx < w; lx++) { int k = ly * w + lx; if (outside[k] || wall(lx + x0, ly + y0)) continue; holes++; if (Y((ly + y0) * W + lx + x0) >= 0.70) bright++; } }
  // mTop: rows above the face top Ft
  public static int TopW, TopRow, TopY, TopX0, TopX1;
  public static string Top() {
    TopY = -1; TopW = 0; TopRow = -1;
    for (int y = 0; y < FY0; y++) { int l = -1, r = -1; for (int x = 0; x < W; x++) if (A[y * W + x] >= 128) { if (l < 0) l = x; r = x; } if (l < 0) continue; if (TopY < 0) TopY = y; if (r - l + 1 > TopW) { TopW = r - l + 1; TopRow = y; TopX0 = l; TopX1 = r; } }
    return string.Format("head-top mass: first opaque row {0}, rise above Ft {1} = {2} Fh, widest {3} px (row {4}, x {5}-{6}) = {7} Fw", TopY, FY0 - TopY, F((FY0 - TopY) / (double)FH), TopW, TopRow, TopX0, TopX1, F(TopW / (double)FW)); }
  // the same with thin protrusions removed (decision for main, task 0: beatrice's hatpins are not a mass): the opaque mask opened by a k x k square, its biggest 8-blob only
  public static int TopSW, TopSY;
  public static string TopSolid(int k) {
    var op = new bool[W * H]; for (int i = 0; i < W * H; i++) op[i] = A[i] >= 128; int r = k / 2;
    var er = new bool[W * H]; for (int y = 0; y < H; y++) for (int x = 0; x < W; x++) { bool ok = true; for (int dy = -r; dy <= r && ok; dy++) for (int dx = -r; dx <= r; dx++) { int nx = x + dx, ny = y + dy; if (nx < 0 || ny < 0 || nx >= W || ny >= H || !op[ny * W + nx]) { ok = false; break; } } er[y * W + x] = ok; }
    var di = new bool[W * H]; for (int y = 0; y < H; y++) for (int x = 0; x < W; x++) { if (!er[y * W + x]) continue; for (int dy = -r; dy <= r; dy++) for (int dx = -r; dx <= r; dx++) { int nx = x + dx, ny = y + dy; if (nx >= 0 && ny >= 0 && nx < W && ny < H) di[ny * W + nx] = true; } }
    int[] lab; var bl = Blobs(di, out lab); int pick = 0; for (int i = 1; i < bl.Count; i++) if (bl[i][4] > bl[pick][4]) pick = i;
    TopSW = 0; TopSY = -1; int row = -1, l0 = 0, r0 = 0;
    for (int y = 0; y < FY0; y++) { int l = -1, rr = -1; for (int x = 0; x < W; x++) if (lab[y * W + x] == pick) { if (l < 0) l = x; rr = x; } if (l < 0) continue; if (TopSY < 0) TopSY = y; if (rr - l + 1 > TopSW) { TopSW = rr - l + 1; row = y; l0 = l; r0 = rr; } }
    return string.Format("head-top mass, solid (opened {0}x{0}, biggest blob): first row {1}, widest {2} px (row {3}, x {4}-{5}) = {6} Fw", k, TopSY, TopSW, row, l0, r0, F(TopSW / (double)FW)); }
  public static int ShW, ShRow, ShX0, ShX1;
  public static string Shoulder(string bodyRoles) {
    var m = RoleMask(bodyRoles, false); ShRow = (int)Math.Round(FY1 + 0.5 * FH); ShX0 = -1; ShX1 = -1;
    for (int x = 0; x < W; x++) if (m[ShRow * W + x]) { if (ShX0 < 0) ShX0 = x; ShX1 = x; }
    ShW = ShX0 < 0 ? 0 : ShX1 - ShX0 + 1;
    return string.Format("shoulder row {0} (Fb + 0.5 Fh): body px x {1}-{2} = {3} px = {4} Fw", ShRow, ShX0, ShX1, ShW, F(ShW / (double)FW)); }
  // the widest run of a class (rows above a given row) and its thickness at 10% in from each end
  public static string ClassSpan(string roles, int yMax, string label) {
    var m = RoleMask(roles, false); int best = 0, br = -1, bl = -1, brr = -1;
    for (int y = 0; y < Math.Min(H, yMax); y++) { int l = -1, r = -1; for (int x = 0; x < W; x++) if (m[y * W + x]) { if (l < 0) l = x; r = x; } if (l >= 0 && r - l + 1 > best) { best = r - l + 1; br = y; bl = l; brr = r; } }
    if (best == 0) return label + " none";
    int xa = bl + (int)Math.Round(0.1 * best), xb = brr - (int)Math.Round(0.1 * best); int ta = 0, tb = 0; for (int y = 0; y < Math.Min(H, yMax); y++) { if (m[y * W + xa]) ta++; if (m[y * W + xb]) tb++; }
    double th = (ta + tb) / 2.0; LastSpan = best; LastThick = th;
    return string.Format("{0}: widest {1} px (row {2}, x {3}-{4}), thickness at x {5} / {6}: {7} / {8} px, mean {9} = {10} of the width", label, best, br, bl, brr, xa, xb, ta, tb, F(th), F(th / best)); }
  public static int LastSpan; public static double LastThick;
  public static int CountIn(string roles, int x0, int y0, int x1, int y1) { var m = RoleMask(roles, true); int n = 0; for (int y = Math.Max(0, y0); y <= Math.Min(H - 1, y1); y++) for (int x = Math.Max(0, x0); x <= Math.Min(W - 1, x1); x++) if (m[y * W + x]) n++; return n; }
  // mProp: prop-class pixels (eroded) plus line / unclassed pixels within 6 px (the plan's 4 units: 1 sketch unit = 1.58 px at 450); the biggest 8-blob; long axis by PCA; widths across the axis
  public static int PropYMin = 0;
  public static int[] PBox; public static double PLen, PAng, PHandleW, PPaddleW, PMaxW, PMedW, PHandleY, PPaddleY, PHandleX, PPaddleX;
  public static string Prop(string roles, string label, bool handle) {
    var pm = RoleMask(roles, true); var pa = RoleMask(roles, false); var m = new bool[W * H]; for (int k = 0; k < W * H; k++) if (pa[k]) m[k] = true; // the blob takes the unshrunk class (a thin inner line blends into the fill class); the eroded core seeds the line join
    var near = new bool[W * H]; for (int y = 0; y < H; y++) for (int x = 0; x < W; x++) { if (!pm[y * W + x]) continue; for (int dy = -6; dy <= 6; dy++) for (int dx = -6; dx <= 6; dx++) { int nx = x + dx, ny = y + dy; if (nx >= 0 && ny >= 0 && nx < W && ny < H) near[ny * W + nx] = true; } }
    for (int k = 0; k < W * H; k++) if (near[k] && (Cls[k] == -2 || Cls[k] == -3)) m[k] = true; // lines and the unclassed rim (a thin inner line at 450 is lighter than Y 0.22)
    if (PropYMin > 0) for (int k = 0; k < Math.Min(W * H, PropYMin * W); k++) m[k] = false; // a prop below a panel of the same colour (beatrice's hatbox under her front panel - plan 057)
    int[] lab; var bl = Blobs(m, out lab); int pick = -1; for (int i = 0; i < bl.Count; i++) { if (pick < 0 || bl[i][4] > bl[pick][4]) pick = i; }
    if (pick < 0) { PBox = null; return label + " none"; }
    // the biggest blob must hold prop pixels (not only lines)
    var bx = bl[pick]; PBox = new int[] { bx[0], bx[1], bx[2], bx[3] };
    double sx = 0, sy = 0; int n = 0; for (int k = 0; k < W * H; k++) if (lab[k] == pick) { sx += k % W; sy += k / W; n++; } double mx = sx / n, my = sy / n;
    double cxx = 0, cyy = 0, cxy = 0; for (int k = 0; k < W * H; k++) if (lab[k] == pick) { double dx = k % W - mx, dy = k / W - my; cxx += dx * dx; cyy += dy * dy; cxy += dx * dy; }
    double th = 0.5 * Math.Atan2(2 * cxy, cxx - cyy); double ux = Math.Cos(th), uy = Math.Sin(th);
    double tmin = 1e9, tmax = -1e9; for (int k = 0; k < W * H; k++) if (lab[k] == pick) { double t = (k % W - mx) * ux + (k / W - my) * uy; if (t < tmin) tmin = t; if (t > tmax) tmax = t; }
    PLen = tmax - tmin + 1; PAng = Math.Abs(Math.Atan2(ux, uy) * 180 / Math.PI); if (PAng > 90) PAng = 180 - PAng; // angle from vertical
    int nb = (int)Math.Ceiling(PLen); var smin = new double[nb]; var smax = new double[nb]; for (int i = 0; i < nb; i++) { smin[i] = 1e9; smax[i] = -1e9; }
    double sxa = 0, sya = 0, sxb = 0, syb = 0; int na = 0, nbb = 0;
    for (int k = 0; k < W * H; k++) if (lab[k] == pick) { double dx = k % W - mx, dy = k / W - my, t = dx * ux + dy * uy, s = -dx * uy + dy * ux; int i = Math.Min(nb - 1, (int)(t - tmin)); if (s < smin[i]) smin[i] = s; if (s > smax[i]) smax[i] = s;
      if (t - tmin <= 0.03 * PLen) { sxa += k % W; sya += k / W; na++; } if (tmax - t <= 0.03 * PLen) { sxb += k % W; syb += k / W; nbb++; } }
    var wd = new List<double>(); for (int i = 0; i < nb; i++) wd.Add(smax[i] >= smin[i] ? smax[i] - smin[i] + 1 : 0);
    var all = new List<double>(wd); all.Sort(); PMedW = all[all.Count / 2]; PMaxW = all[all.Count - 1];
    string extra = "";
    if (handle) { int cut = (int)(0.3 * nb); var a = wd.GetRange(0, Math.Max(1, cut)); var b2 = wd.GetRange(nb - Math.Max(1, cut), Math.Max(1, cut)); var a2 = new List<double>(a); a2.Sort(); var b3 = new List<double>(b2); b3.Sort();
      double ma = a2[a2.Count / 2], mb = b3[b3.Count / 2]; bool handleAtA = ma <= mb; double hw = handleAtA ? ma : mb; var rest = handleAtA ? wd.GetRange(cut, nb - cut) : wd.GetRange(0, nb - cut); double pw = 0; foreach (var v in rest) if (v > pw) pw = v;
      PHandleW = hw; PPaddleW = pw; PHandleX = handleAtA ? sxa / na : sxb / nbb; PHandleY = handleAtA ? sya / na : syb / nbb; PPaddleX = handleAtA ? sxb / nbb : sxa / na; PPaddleY = handleAtA ? syb / nbb : sya / na;
      extra = string.Format(" | handle end ({0},{1}) width (median of its 30%) {2}, paddle end ({3},{4}) widest of the other 70% {5}, paddle / handle {6}, paddle / length {7}", F(PHandleX), F(PHandleY), F(hw), F(PPaddleX), F(PPaddleY), F(pw), F(pw / Math.Max(1, hw)), F(pw / PLen)); }
    return string.Format("{0}: blob n {1} box {2},{3}-{4},{5} ({6} x {7}, h / w {8}) long axis {9} px at {10} deg from vertical, width across the axis max {11} median {12}{13}", label, n, bx[0], bx[1], bx[2], bx[3], bx[2] - bx[0] + 1, bx[3] - bx[1] + 1, F((bx[3] - bx[1] + 1) / (double)(bx[2] - bx[0] + 1)), F(PLen), F(PAng), F(PMaxW), F(PMedW), extra); }
  // mArm: the biggest skin blob (eroded) that is not the face; median width across its long axis
  public static double ArmW;
  public static string Arm(string skinRoles) {
    var m = RoleMask(skinRoles, true); int[] lab; var bl = Blobs(m, out lab); int pick = -1; for (int i = 0; i < bl.Count; i++) { if (bl[i][0] >= FX0 && bl[i][1] >= FY0 && bl[i][2] <= FX1 && bl[i][3] <= FY1) continue; if (pick < 0 || bl[i][4] > bl[pick][4]) pick = i; }
    if (pick < 0) { ArmW = 0; return "forearm none"; }
    double sx = 0, sy = 0; int n = 0; for (int k = 0; k < W * H; k++) if (lab[k] == pick) { sx += k % W; sy += k / W; n++; } double mx = sx / n, my = sy / n; double cxx = 0, cyy = 0, cxy = 0;
    for (int k = 0; k < W * H; k++) if (lab[k] == pick) { double dx = k % W - mx, dy = k / W - my; cxx += dx * dx; cyy += dy * dy; cxy += dx * dy; }
    double th = 0.5 * Math.Atan2(2 * cxy, cxx - cyy); double ux = Math.Cos(th), uy = Math.Sin(th); double tmin = 1e9, tmax = -1e9;
    for (int k = 0; k < W * H; k++) if (lab[k] == pick) { double t = (k % W - mx) * ux + (k / W - my) * uy; if (t < tmin) tmin = t; if (t > tmax) tmax = t; }
    int nb = (int)Math.Ceiling(tmax - tmin + 1); var smin = new double[nb]; var smax = new double[nb]; for (int i = 0; i < nb; i++) { smin[i] = 1e9; smax[i] = -1e9; }
    for (int k = 0; k < W * H; k++) if (lab[k] == pick) { double dx = k % W - mx, dy = k / W - my, t = dx * ux + dy * uy, s = -dx * uy + dy * ux; int i = Math.Min(nb - 1, (int)(t - tmin)); if (s < smin[i]) smin[i] = s; if (s > smax[i]) smax[i] = s; }
    var wd = new List<double>(); for (int i = 0; i < nb; i++) if (smax[i] >= smin[i]) wd.Add(smax[i] - smin[i] + 1); wd.Sort(); ArmW = wd[wd.Count / 2];
    var b = bl[pick]; return string.Format("forearm: skin blob n {0} box {1},{2}-{3},{4} long axis {5} px, median width {6} = {7} Fw", n, b[0], b[1], b[2], b[3], F(tmax - tmin + 1), F(ArmW), F(ArmW / FW)); }
  // the wig's fill against its convex hull (decision 866's ruler): class pixels + lines within 6 px (4 units), rows above yMax only (the part above the face - the face would be a hole in it), biggest blob
  public static double LastHull;
  public static string HullFill(string roles, int yMax, string label) {
    var pm = RoleMask(roles, false); var m = new bool[W * H];
    for (int y = 0; y < Math.Min(H, yMax); y++) for (int x = 0; x < W; x++) { int k = y * W + x; if (pm[k]) { m[k] = true; continue; } if (Cls[k] != -2) continue;
      bool near = false; for (int dy = -6; dy <= 6 && !near; dy++) for (int dx = -6; dx <= 6; dx++) { int nx = x + dx, ny = y + dy; if (nx >= 0 && ny >= 0 && nx < W && ny < H && pm[ny * W + nx]) { near = true; break; } } m[k] = near; }
    int[] lab; var bl = Blobs(m, out lab); if (bl.Count == 0) return label + " none"; int pick = 0; for (int i = 1; i < bl.Count; i++) if (bl[i][4] > bl[pick][4]) pick = i;
    var pts = new List<long>(); int n = 0;
    for (int y = 0; y < H; y++) for (int x = 0; x < W; x++) { if (lab[y * W + x] != pick) continue; n++; pts.Add((long)x * 1048576L + y); pts.Add((long)(x + 1) * 1048576L + y); pts.Add((long)x * 1048576L + y + 1); pts.Add((long)(x + 1) * 1048576L + y + 1); }
    pts.Sort(); var u = new List<long>(); long prev = -1; foreach (var p in pts) if (p != prev) { u.Add(p); prev = p; }
    Func<long, long, long, long> cross = (o, a, b) => ((a >> 20) - (o >> 20)) * ((b & 0xFFFFF) - (o & 0xFFFFF)) - ((a & 0xFFFFF) - (o & 0xFFFFF)) * ((b >> 20) - (o >> 20));
    var hull = new List<long>(); for (int pass = 0; pass < 2; pass++) { int start = hull.Count; for (int i = 0; i < u.Count; i++) { var p = pass == 0 ? u[i] : u[u.Count - 1 - i]; while (hull.Count >= start + 2 && cross(hull[hull.Count - 2], hull[hull.Count - 1], p) <= 0) hull.RemoveAt(hull.Count - 1); hull.Add(p); } hull.RemoveAt(hull.Count - 1); }
    double area = 0; for (int i = 0; i < hull.Count; i++) { var a = hull[i]; var b = hull[(i + 1) % hull.Count]; area += (double)(a >> 20) * (b & 0xFFFFF) - (double)(b >> 20) * (a & 0xFFFFF); } area = Math.Abs(area) / 2;
    LastHull = n / area; var bx = bl[pick];
    return string.Format("{0}: blob above row {1} n {2} box {3},{4}-{5},{6}, convex hull {7} px2, fill / hull {8}", label, yMax, n, bx[0], bx[1], bx[2], bx[3], F(area), F(LastHull)); }
  // the median width across the long axis of every non-face skin blob of at least minN px (both forearms - main reads which one the ruler took)
  public static string ArmAll(string skinRoles, int minN) {
    var m = RoleMask(skinRoles, true); int[] lab; var bl = Blobs(m, out lab); var sb = new StringBuilder("skin blobs outside the face:");
    for (int bi = 0; bi < bl.Count; bi++) { var b = bl[bi]; if (b[4] < minN || (b[0] >= FX0 && b[1] >= FY0 && b[2] <= FX1 && b[3] <= FY1)) continue;
      double sx = 0, sy = 0; int n = 0; for (int y = b[1]; y <= b[3]; y++) for (int x = b[0]; x <= b[2]; x++) if (lab[y * W + x] == bi) { sx += x; sy += y; n++; } double mx = sx / n, my = sy / n, cxx = 0, cyy = 0, cxy = 0;
      for (int y = b[1]; y <= b[3]; y++) for (int x = b[0]; x <= b[2]; x++) if (lab[y * W + x] == bi) { double dx = x - mx, dy = y - my; cxx += dx * dx; cyy += dy * dy; cxy += dx * dy; }
      double th = 0.5 * Math.Atan2(2 * cxy, cxx - cyy), ux = Math.Cos(th), uy = Math.Sin(th); var mins = new Dictionary<int, double>(); var maxs = new Dictionary<int, double>();
      for (int y = b[1]; y <= b[3]; y++) for (int x = b[0]; x <= b[2]; x++) if (lab[y * W + x] == bi) { double dx = x - mx, dy = y - my; int t = (int)Math.Floor(dx * ux + dy * uy); double s = -dx * uy + dy * ux; if (!mins.ContainsKey(t) || s < mins[t]) mins[t] = s; if (!maxs.ContainsKey(t) || s > maxs[t]) maxs[t] = s; }
      var wd = new List<double>(); foreach (var k in mins.Keys) wd.Add(maxs[k] - mins[k] + 1); wd.Sort();
      sb.Append(string.Format(" [box {0},{1}-{2},{3} n {4}: median width {5} px = {6} Fw, axis {7} px]", b[0], b[1], b[2], b[3], b[4], F(wd[wd.Count / 2]), F(wd[wd.Count / 2] / FW), wd.Count)); }
    return sb.ToString(); }
  // ---- plan 056 board C0: the rulers that part serafina from orsola and cornelia
  // DarkMass: the dark (line-class) pixels opened by a k x k square keep only thick dark masses (hair, a dark ledger cover - an 8 px outline at 450 does not survive k = 9);
  // the biggest such blob whose top is at or below minRow. Its box, fill / box (solidity), height / width and long-axis angle from vertical.
  public static int[] DBox; public static double DSol, DHW, DAng;
  public static string DarkMass(int minRow, int k, string label) {
    var dm = new bool[W * H]; for (int i = 0; i < W * H; i++) dm[i] = Cls[i] == -2; int r = k / 2;
    var er = new bool[W * H]; for (int y = 0; y < H; y++) for (int x = 0; x < W; x++) { bool ok = true; for (int dy = -r; dy <= r && ok; dy++) for (int dx = -r; dx <= r; dx++) { int nx = x + dx, ny = y + dy; if (nx < 0 || ny < 0 || nx >= W || ny >= H || !dm[ny * W + nx]) { ok = false; break; } } er[y * W + x] = ok; }
    var di = new bool[W * H]; for (int y = 0; y < H; y++) for (int x = 0; x < W; x++) { if (!er[y * W + x]) continue; for (int dy = -r; dy <= r; dy++) for (int dx = -r; dx <= r; dx++) { int nx = x + dx, ny = y + dy; if (nx >= 0 && ny >= 0 && nx < W && ny < H) di[ny * W + nx] = true; } }
    int[] lab; var bl = Blobs(di, out lab); int pick = -1; for (int i = 0; i < bl.Count; i++) { if (bl[i][1] < minRow) continue; if (pick < 0 || bl[i][4] > bl[pick][4]) pick = i; }
    if (pick < 0) { DBox = null; return label + ": no dark mass below row " + minRow; }
    var b = bl[pick]; DBox = new int[] { b[0], b[1], b[2], b[3] }; double bw = b[2] - b[0] + 1, bh = b[3] - b[1] + 1; DSol = b[4] / (bw * bh); DHW = bh / bw;
    double sx = 0, sy = 0; int n = 0; for (int y = b[1]; y <= b[3]; y++) for (int x = b[0]; x <= b[2]; x++) if (lab[y * W + x] == pick) { sx += x; sy += y; n++; } double mx = sx / n, my = sy / n, cxx = 0, cyy = 0, cxy = 0;
    for (int y = b[1]; y <= b[3]; y++) for (int x = b[0]; x <= b[2]; x++) if (lab[y * W + x] == pick) { double dx = x - mx, dy = y - my; cxx += dx * dx; cyy += dy * dy; cxy += dx * dy; }
    double th = 0.5 * Math.Atan2(2 * cxy, cxx - cyy); DAng = Math.Abs(Math.Atan2(Math.Cos(th), Math.Sin(th)) * 180 / Math.PI); if (DAng > 90) DAng = 180 - DAng;
    return string.Format("{0}: dark mass (opened {1}x{1}) below row {2}: box {3},{4}-{5},{6} n {7}, fill / box {8}, height / width {9}, long axis {10} deg from vertical", label, k, minRow, b[0], b[1], b[2], b[3], b[4], F(DSol), F(DHW), F(DAng)); }
  // TopShape: on the solid head-top mass (TopSolid first): the width 15% of the rise below its top row against its widest row - a flat-topped cap or block is near 1, a rounded dome is low
  public static double TopFlat;
  public static string TopShape(int k) {
    TopSolid(k); if (TopSY < 0) return "head-top shape: no mass";
    var op = new bool[W * H]; for (int i = 0; i < W * H; i++) op[i] = A[i] >= 128; int rr = k / 2;
    var er = new bool[W * H]; for (int y = 0; y < H; y++) for (int x = 0; x < W; x++) { bool ok = true; for (int dy = -rr; dy <= rr && ok; dy++) for (int dx = -rr; dx <= rr; dx++) { int nx = x + dx, ny = y + dy; if (nx < 0 || ny < 0 || nx >= W || ny >= H || !op[ny * W + nx]) { ok = false; break; } } er[y * W + x] = ok; }
    var di = new bool[W * H]; for (int y = 0; y < H; y++) for (int x = 0; x < W; x++) { if (!er[y * W + x]) continue; for (int dy = -rr; dy <= rr; dy++) for (int dx = -rr; dx <= rr; dx++) { int nx = x + dx, ny = y + dy; if (nx >= 0 && ny >= 0 && nx < W && ny < H) di[ny * W + nx] = true; } }
    int[] lab; var bl = Blobs(di, out lab); int pick = 0; for (int i = 1; i < bl.Count; i++) if (bl[i][4] > bl[pick][4]) pick = i;
    int row = TopSY + (int)Math.Round(0.15 * (FY0 - TopSY)); int l = -1, rgt = -1; for (int x = 0; x < W; x++) if (lab[row * W + x] == pick) { if (l < 0) l = x; rgt = x; }
    int w15 = l < 0 ? 0 : rgt - l + 1; TopFlat = TopSW > 0 ? (double)w15 / TopSW : 0;
    return string.Format("head-top shape: rise {0} px ({1} Fh), widest {2} px, width 15% below the top (row {3}) {4} px = {5} of the widest", FY0 - TopSY, F((FY0 - TopSY) / (double)FH), TopSW, row, w15, F(TopFlat)); }
  public static double LensD;
  public static double LensY = 0.22; // the ring threshold: 0.22 is the line rule; a thin generated rim at 450 is lighter - 053b measured the spectacle rims at Y < 0.30
  // ---- plan 056 board C1 (the firm rulers): FaceOpen - the face box over the face blob opened by a k x k square, so a skin strip thinner than k joined to the face
  // (C1a's hair parting runs from the head top down to the forehead) is not the face; all surviving pieces count (cornelia's forehead is cut off by her spectacles and still counts).
  public static string FaceOpen(int k) {
    if (!HasFace) return "face opened: no face";
    var m = new bool[W * H]; for (int i = 0; i < W * H; i++) m[i] = FaceLab[i] == FaceLabel; int r = k / 2;
    var er = new bool[W * H]; for (int y = 0; y < H; y++) for (int x = 0; x < W; x++) { bool ok = true; for (int dy = -r; dy <= r && ok; dy++) for (int dx = -r; dx <= r; dx++) { int nx = x + dx, ny = y + dy; if (nx < 0 || ny < 0 || nx >= W || ny >= H || !m[ny * W + nx]) { ok = false; break; } } er[y * W + x] = ok; }
    int x0 = W, y0 = H, x1 = -1, y1 = -1;
    for (int y = 0; y < H; y++) for (int x = 0; x < W; x++) { if (!er[y * W + x]) continue; int ax = Math.Max(0, x - r), bx = Math.Min(W - 1, x + r), ay = Math.Max(0, y - r), by = Math.Min(H - 1, y + r); if (ax < x0) x0 = ax; if (bx > x1) x1 = bx; if (ay < y0) y0 = ay; if (by > y1) y1 = by; }
    if (x1 < 0) return "face opened: nothing left";
    string s = string.Format("face opened {0}x{0}: box {1},{2}-{3},{4} Fw {5} Fh {6} (literal box {7},{8}-{9},{10} Fw {11} Fh {12})", k, x0, y0, x1, y1, x1 - x0 + 1, y1 - y0 + 1, FX0, FY0, FX1, FY1, FW, FH);
    FX0 = x0; FY0 = y0; FX1 = x1; FY1 = y1; return s; }
  public static List<double[]> LensFits = new List<double[]>();
  // least-squares circle (Kasa): x^2 + y^2 + D x + E y + F = 0 -> {cx, cy, R, max residual, index of the worst point}
  static double[] FitCircle(List<double> px, List<double> py) {
    double sx = 0, sy = 0, sxx = 0, syy = 0, sxy = 0, sxz = 0, syz = 0, sz = 0; int n = px.Count;
    for (int i = 0; i < n; i++) { double x = px[i], y = py[i], z = x * x + y * y; sx += x; sy += y; sxx += x * x; syy += y * y; sxy += x * y; sxz += x * z; syz += y * z; sz += z; }
    double a11 = sxx, a12 = sxy, a13 = sx, a21 = sxy, a22 = syy, a23 = sy, a31 = sx, a32 = sy, a33 = n, b1 = -sxz, b2 = -syz, b3 = -sz;
    double det = a11 * (a22 * a33 - a23 * a32) - a12 * (a21 * a33 - a23 * a31) + a13 * (a21 * a32 - a22 * a31);
    double D = (b1 * (a22 * a33 - a23 * a32) - a12 * (b2 * a33 - a23 * b3) + a13 * (b2 * a32 - a22 * b3)) / det;
    double E = (a11 * (b2 * a33 - a23 * b3) - b1 * (a21 * a33 - a23 * a31) + a13 * (a21 * b3 - b2 * a31)) / det;
    double Fc = (a11 * (a22 * b3 - b2 * a32) - a12 * (a21 * b3 - b2 * a31) + b1 * (a21 * a32 - a22 * a31)) / det;
    double R = Math.Sqrt(D * D / 4 + E * E / 4 - Fc), ox = -D / 2, oy = -E / 2, res = 0; int worst = 0;
    for (int i = 0; i < n; i++) { double dd = Math.Abs(Math.Sqrt((px[i] - ox) * (px[i] - ox) + (py[i] - oy) * (py[i] - oy)) - R); if (dd > res) { res = dd; worst = i; } }
    return new double[] { ox, oy, R, res, worst }; }
  // LensesFit: a circle fitted (least squares, Kasa) to the ring's outer edge points on 16 rays from the eye - the eye need not sit at the ring's centre (cornelia's eyes sit low
  // in her lenses, so an axis through the eye is a chord, not a diameter). Rays with a dark run > 0.08 Fw (bridge, brow, nose line on the ring) are dropped. Outer size = 2R + 1 px.
  public static string LensesFit() {
    LensFits.Clear(); if (EyeA == null) return "lens fit: no eyes";
    var sb = new StringBuilder("lenses (circle fitted to the ring's outer edge on 16 rays; a ray whose dark run is over 2 x the median rim run, or over 0.08 Fw, is dropped):"); double sum = 0; int cnt = 0; double lim = 0.35 * FW, maxRun = 0.08 * FW;
    foreach (var e in new int[][] { EyeA, EyeB }) { double cx = (e[0] + e[2]) / 2.0, cy = (e[1] + e[3]) / 2.0; var px = new List<double>(); var py = new List<double>();
      var ex = new List<double>(); var ey = new List<double>(); var er = new List<double>();
      for (int a = 0; a < 16; a++) { double th = a * Math.PI / 8, ux = Math.Cos(th), uy = Math.Sin(th); int state = 0; double runStart = 0, edge = -1, run = 0;
        for (double s = 0.5; s < lim; s += 0.5) { int x = (int)Math.Round(cx + ux * s), y = (int)Math.Round(cy + uy * s); if (x < 0 || y < 0 || x >= W || y >= H) break; bool dark = A[y * W + x] >= 128 && Y(y * W + x) < LensY;
          if (state == 0 && !dark) state = 1; else if (state == 1 && dark) { state = 2; runStart = s; } else if (state == 2 && !dark) { if (s - runStart <= maxRun) { edge = s - 0.5; run = s - runStart; } break; } }
        if (edge > 0) { ex.Add(ux * edge); ey.Add(uy * edge); er.Add(run); } }
      // the ring's own stroke: a run longer than 2 x the median run (and 2 px more) has crossed into a brow, bridge or nose line touching the ring (C1a's left brow: runs 10 on a 3 px rim)
      var rs = new List<double>(er); rs.Sort(); double medRun = rs.Count > 0 ? rs[rs.Count / 2] : 0; double runCap = Math.Max(2 * medRun, medRun + 2);
      for (int i = 0; i < ex.Count; i++) if (er[i] <= runCap) { px.Add(ex[i]); py.Add(ey[i]); }
      if (px.Count < 5) { sb.Append(string.Format(" [eye {0},{1}: {2} rays kept - no ring]", F(cx), F(cy), px.Count)); continue; }
      int kept = px.Count; var fit = FitCircle(px, py); int trimmed = 0;
      // a ray whose run into a touching brow stayed under 0.08 Fw still bends the circle: drop the worst point while it is off by more than 2 px and more than 8 remain
      while (fit[3] > 2 && px.Count > 8) { px.RemoveAt((int)fit[4]); py.RemoveAt((int)fit[4]); trimmed++; fit = FitCircle(px, py); }
      double dia = 2 * fit[2] + 1; sum += dia; cnt++; LensFits.Add(new double[] { cx + fit[0], cy + fit[1], dia });
      sb.Append(string.Format(" [eye {0},{1}: rim run median {9} px, rays kept {2} of 16, trimmed {3}, ring centre {4},{5}, outer {6} px = {7} Fw, max residual {8} px]", F(cx), F(cy), kept, trimmed, F(cx + fit[0]), F(cy + fit[1]), F(dia), F(dia / FW), F(fit[3]), F(medRun))); }
    LensD = cnt > 0 ? sum / cnt : 0; return sb.ToString(); }
  // mHole: alpha-0 pixels not 4-connected to the border
  public static int Holes() { var o = new bool[W * H]; var q = new Queue<int>(); for (int x = 0; x < W; x++) foreach (int y in new int[] { 0, H - 1 }) { int k = y * W + x; if (A[k] == 0 && !o[k]) { o[k] = true; q.Enqueue(k); } }
    for (int y = 0; y < H; y++) foreach (int x in new int[] { 0, W - 1 }) { int k = y * W + x; if (A[k] == 0 && !o[k]) { o[k] = true; q.Enqueue(k); } }
    while (q.Count > 0) { int k = q.Dequeue(), x = k % W, y = k / W; if (x > 0 && A[k - 1] == 0 && !o[k - 1]) { o[k - 1] = true; q.Enqueue(k - 1); } if (x < W - 1 && A[k + 1] == 0 && !o[k + 1]) { o[k + 1] = true; q.Enqueue(k + 1); }
      if (y > 0 && A[k - W] == 0 && !o[k - W]) { o[k - W] = true; q.Enqueue(k - W); } if (y < H - 1 && A[k + W] == 0 && !o[k + W]) { o[k + W] = true; q.Enqueue(k + W); } }
    int n = 0; for (int k = 0; k < W * H; k++) if (A[k] == 0 && !o[k]) n++; return n; }
  // ---- G01 decision 7304: the chin join. A skin blob under the opened face box (a chin that a moustache / beard cuts off) is joined to the face when it is 0.08 - 0.25 Fh below Fb,
  // at least 0.5 Fw wide, at most 0.4 Fh high, centred inside the face columns, and the rows between are opaque (90%) and mostly dark or hair (60%). Fb_j = the opened box bottom of both.
  public static int[] CJBox; public static int CJFb;
  static int[] OpenedBox(bool[] m, int k) { int r = k / 2; var er = new bool[W * H];
    for (int y = 0; y < H; y++) for (int x = 0; x < W; x++) { bool ok = true; for (int dy = -r; dy <= r && ok; dy++) for (int dx = -r; dx <= r; dx++) { int nx = x + dx, ny = y + dy; if (nx < 0 || ny < 0 || nx >= W || ny >= H || !m[ny * W + nx]) { ok = false; break; } } er[y * W + x] = ok; }
    int x0 = W, y0 = H, x1 = -1, y1 = -1;
    for (int y = 0; y < H; y++) for (int x = 0; x < W; x++) { if (!er[y * W + x]) continue; int ax = Math.Max(0, x - r), bx = Math.Min(W - 1, x + r), ay = Math.Max(0, y - r), by = Math.Min(H - 1, y + r); if (ax < x0) x0 = ax; if (bx > x1) x1 = bx; if (ay < y0) y0 = ay; if (by > y1) y1 = by; }
    return x1 < 0 ? null : new int[] { x0, y0, x1, y1 }; }
  public static string ChinJoin() {
    CJBox = null; CJFb = FY1; if (!HasFace || FacePick < 0) return "chin join: no face";
    double fh = FH, fw = FW; int best = -1, bestGap = int.MaxValue;
    for (int i = 0; i < FaceBl.Count; i++) { var b = FaceBl[i]; if (i == FacePick || b[4] < 0) continue;
      int gap = b[1] - FY1; if (gap < 0.08 * fh || gap > 0.25 * fh) continue;
      if (b[2] - b[0] + 1 < 0.5 * fw || b[3] - b[1] + 1 > 0.4 * fh) continue; double cx = (b[0] + b[2]) / 2.0; if (cx < FX0 || cx > FX1) continue;
      int tot = 0, op = 0, dk = 0;
      for (int y = FY1 + 1; y < b[1]; y++) for (int x = b[0]; x <= b[2]; x++) { tot++; int k = y * W + x; if (A[k] < 128) continue; op++; int c = Cls[k]; if (c == -2 || (c >= 0 && Roles[c] == "hair")) dk++; }
      if (tot == 0 || op < 0.9 * tot || dk < 0.6 * op) continue; if (gap < bestGap) { bestGap = gap; best = i; } }
    if (best < 0) return "chin join: none";
    var m = new bool[W * H]; for (int k = 0; k < W * H; k++) m[k] = FaceLab[k] == FaceLabel || FaceLab[k] == best;
    var ob = OpenedBox(m, 7); if (ob == null) return "chin join: none";
    CJBox = new int[] { FaceBl[best][0], FaceBl[best][1], FaceBl[best][2], FaceBl[best][3] }; CJFb = Math.Max(FY1, ob[3]);
    return string.Format("chin join: blob {0},{1}-{2},{3} Fb {4} -> {5}", CJBox[0], CJBox[1], CJBox[2], CJBox[3], FY1, CJFb); }
  public static string Frame() { int top = 0, lr = 0; for (int y = 0; y < 4; y++) for (int x = 0; x < W; x++) if (A[y * W + x] >= 128) top++;
    for (int y = 0; y < Math.Min(H, 450); y++) foreach (int x in new int[] { 0, 1, 2, 3, W - 4, W - 3, W - 2, W - 1 }) if (A[y * W + x] >= 128) lr++;
    int first = -1; for (int y = 0; y < H && first < 0; y++) for (int x = 0; x < W; x++) if (A[y * W + x] >= 128) { first = y; break; }
    return string.Format("frame {0}x{1}: corner alphas {2},{3} | opaque px in the top 4 rows {4} | in the left / right 4 columns of rows 0-449 {5} | first opaque row {6}", W, H, A[0], A[W - 1], top, lr, first); }
  public static string Median(string roles) { var m = RoleMask(roles, true); var rs = new List<int>(); var gs = new List<int>(); var bs = new List<int>(); for (int k = 0; k < W * H; k++) if (m[k]) { rs.Add(R[k]); gs.Add(G[k]); bs.Add(B[k]); }
    if (rs.Count < 20) return "none"; rs.Sort(); gs.Sort(); bs.Sort(); return string.Format("{0:X2}{1:X2}{2:X2} n {3}", rs[rs.Count / 2], gs[gs.Count / 2], bs[bs.Count / 2], rs.Count); }
  // ---- plan 057 decision 969 (054-1): the rulers added when the work-folder rulers moved here - d2, holes against allowed boxes, the torso shoulder, the thicker forearm
  // d2 (decision 970 - one definition for clientmeasure, cutpocket and T176): alpha >= 128, max - min of R, G, B <= 6 and every channel 200..222 (the generated grey ground);
  // a 4-connected blob of 20 px or more is a pocket, smaller blobs are dots (INFO only - a light grey paint is not wiped).
  public static int D2Spread = 6, D2Lo = 200, D2Hi = 222, D2Min = 20;
  public static bool IsD2(int k) { if (A[k] < 128) return false; int mx = Math.Max(R[k], Math.Max(G[k], B[k])), mn = Math.Min(R[k], Math.Min(G[k], B[k])); return mx - mn <= D2Spread && mn >= D2Lo && mx <= D2Hi; }
  public static List<int[]> D2Blobs = new List<int[]>(); public static int D2Total, D2SmallN, D2SmallPx;
  public static string D2() {
    var m = new bool[W * H]; D2Total = 0; for (int k = 0; k < W * H; k++) if (IsD2(k)) { m[k] = true; D2Total++; }
    var seen = new bool[W * H]; var stk = new Stack<int>(); D2Blobs = new List<int[]>(); D2SmallN = 0; D2SmallPx = 0;
    for (int s = 0; s < W * H; s++) { if (!m[s] || seen[s]) continue; int x0 = W, y0 = H, x1 = -1, y1 = -1, n = 0; seen[s] = true; stk.Push(s);
      while (stk.Count > 0) { int c = stk.Pop(), cx = c % W, cy = c / W; n++; if (cx < x0) x0 = cx; if (cx > x1) x1 = cx; if (cy < y0) y0 = cy; if (cy > y1) y1 = cy;
        if (cx > 0 && m[c - 1] && !seen[c - 1]) { seen[c - 1] = true; stk.Push(c - 1); } if (cx < W - 1 && m[c + 1] && !seen[c + 1]) { seen[c + 1] = true; stk.Push(c + 1); }
        if (cy > 0 && m[c - W] && !seen[c - W]) { seen[c - W] = true; stk.Push(c - W); } if (cy < H - 1 && m[c + W] && !seen[c + W]) { seen[c + W] = true; stk.Push(c + W); } }
      if (n >= D2Min) D2Blobs.Add(new int[] { x0, y0, x1, y1, n }); else { D2SmallN++; D2SmallPx += n; } }
    D2Blobs.Sort((p, q) => p[1] != q[1] ? p[1].CompareTo(q[1]) : p[0].CompareTo(q[0]));
    var sb = new StringBuilder(); foreach (var b in D2Blobs) sb.Append(string.Format(" [{0} px box {1},{2}-{3},{4}]", b[4], b[0], b[1], b[2], b[3]));
    return string.Format("d2: {0} px, blobs of {1} px or more {2}{3}; small dots {4} ({5} px)", D2Total, D2Min, D2Blobs.Count, sb.ToString(), D2SmallN, D2SmallPx); }
  // holes (mHole: alpha-0 pixels not 4-connected to the border) against allowed boxes "x0,y0,x1,y1;..." (inclusive): the total and the count outside every box (plan 057 T1)
  public static int HoleTotal, HoleOutside;
  public static string HolesIn(string boxes) {
    var bx = new List<int[]>(); foreach (var s in (boxes ?? "").Split(';')) { if (s.Trim() == "") continue; var p = s.Split(','); bx.Add(new int[] { int.Parse(p[0].Trim()), int.Parse(p[1].Trim()), int.Parse(p[2].Trim()), int.Parse(p[3].Trim()) }); }
    var o = new bool[W * H]; var q = new Queue<int>();
    for (int x = 0; x < W; x++) foreach (int y in new int[] { 0, H - 1 }) { int k = y * W + x; if (A[k] == 0 && !o[k]) { o[k] = true; q.Enqueue(k); } }
    for (int y = 0; y < H; y++) foreach (int x in new int[] { 0, W - 1 }) { int k = y * W + x; if (A[k] == 0 && !o[k]) { o[k] = true; q.Enqueue(k); } }
    while (q.Count > 0) { int k = q.Dequeue(), x = k % W, y = k / W; if (x > 0 && A[k - 1] == 0 && !o[k - 1]) { o[k - 1] = true; q.Enqueue(k - 1); } if (x < W - 1 && A[k + 1] == 0 && !o[k + 1]) { o[k + 1] = true; q.Enqueue(k + 1); }
      if (y > 0 && A[k - W] == 0 && !o[k - W]) { o[k - W] = true; q.Enqueue(k - W); } if (y < H - 1 && A[k + W] == 0 && !o[k + W]) { o[k + W] = true; q.Enqueue(k + W); } }
    HoleTotal = 0; HoleOutside = 0;
    for (int k = 0; k < W * H; k++) { if (A[k] != 0 || o[k]) continue; HoleTotal++; int x = k % W, y = k / W; bool inBox = false; foreach (var b in bx) if (x >= b[0] && x <= b[2] && y >= b[1] && y <= b[3]) { inBox = true; break; } if (!inBox) HoleOutside++; }
    return string.Format("holes {0}, outside the {1} allowed boxes {2}", HoleTotal, bx.Count, HoleOutside); }
  // shoulder of the torso (054-1 - "the torso paint only"): at each row Fb + f Fh the body-role span inside the opaque band through the face centre column. The band ends at
  // alpha < 128 or a d2 pixel, so an arm parted from the body by a gap or a grey pocket is not the torso (gasparo's elbow). Rows f = 0.25 .. 0.50 are all written (054 lesson 3).
  // An arm that leaves the body line with no gap in the row (leandro's elbow and raised sleeve, decision 871c) shows as a step from the 0.40 row to the 0.45 row of more than
  // 0.10 Fw and more than 3 x the mean step of the rows 0.25 - 0.40 while the 0.40 row is already shoulder-wide (>= 0.8 Fw - the shoulders have levelled off, then the span
  // jumps; a narrow neck or standing collar above the shoulders is not a plateau); the value is then the 0.40 row, else the 0.50 row.
  public static double[] ShRows = new double[6]; public static double ShFix; public static bool ShJump;
  public static string ShoulderFix(string bodyRoles) {
    var body = RoleMask(bodyRoles, false); int cx = (FX0 + FX1) / 2; double[] fs = { 0.25, 0.30, 0.35, 0.40, 0.45, 0.50 };
    for (int i = 0; i < 6; i++) { int y = (int)Math.Round(FY1 + fs[i] * FH); ShRows[i] = 0; if (y < 0 || y >= H || A[y * W + cx] < 128) continue;
      int l = cx, r = cx; while (l > 0 && A[y * W + l - 1] >= 128 && !IsD2(y * W + l - 1)) l--; while (r < W - 1 && A[y * W + r + 1] >= 128 && !IsD2(y * W + r + 1)) r++;
      int bl = -1, br = -1; for (int x = l; x <= r; x++) if (body[y * W + x]) { if (bl < 0) bl = x; br = x; } ShRows[i] = bl < 0 ? 0 : br - bl + 1; }
    double meanStep = (ShRows[3] - ShRows[0]) / 3.0, step = ShRows[4] - ShRows[3];
    ShJump = ShRows[3] >= 0.8 * FW && step > 0.10 * FW && step > 3 * Math.Max(meanStep, 0); ShFix = ShJump ? ShRows[3] : ShRows[5];
    return string.Format("shoulder (torso band): rows Fb + 0.25 .. 0.50 Fh {0} / {1} / {2} / {3} / {4} / {5} px; {6} -> {7} px = {8} Fw", F(ShRows[0]), F(ShRows[1]), F(ShRows[2]), F(ShRows[3]), F(ShRows[4]), F(ShRows[5]),
      ShJump ? "the 0.45 row jumps (an arm leaves the body line) - the 0.40 row" : "the 0.50 row", F(ShFix), F(ShFix / FW)); }
  // forearm (054-1 - decision 867d made a ruler): the median width across the long axis of every non-face skin blob of minN px or more; the thicker arm counts
  public static double ArmThick; public static int ArmCount;
  public static string ArmThicker(string skinRoles, int minN) {
    var m = RoleMask(skinRoles, true); int[] lab; var bl = Blobs(m, out lab); var sb = new StringBuilder(); ArmThick = 0; ArmCount = 0;
    for (int bi = 0; bi < bl.Count; bi++) { var b = bl[bi]; if (b[4] < minN || (b[0] >= FX0 && b[1] >= FY0 && b[2] <= FX1 && b[3] <= FY1)) continue;
      double sx = 0, sy = 0; int n = 0; for (int y = b[1]; y <= b[3]; y++) for (int x = b[0]; x <= b[2]; x++) if (lab[y * W + x] == bi) { sx += x; sy += y; n++; } double mx = sx / n, my = sy / n, cxx = 0, cyy = 0, cxy = 0;
      for (int y = b[1]; y <= b[3]; y++) for (int x = b[0]; x <= b[2]; x++) if (lab[y * W + x] == bi) { double dx = x - mx, dy = y - my; cxx += dx * dx; cyy += dy * dy; cxy += dx * dy; }
      double th = 0.5 * Math.Atan2(2 * cxy, cxx - cyy), ux = Math.Cos(th), uy = Math.Sin(th); var mins = new Dictionary<int, double>(); var maxs = new Dictionary<int, double>();
      for (int y = b[1]; y <= b[3]; y++) for (int x = b[0]; x <= b[2]; x++) if (lab[y * W + x] == bi) { double dx = x - mx, dy = y - my; int t = (int)Math.Floor(dx * ux + dy * uy); double s = -dx * uy + dy * ux; if (!mins.ContainsKey(t) || s < mins[t]) mins[t] = s; if (!maxs.ContainsKey(t) || s > maxs[t]) maxs[t] = s; }
      var wd = new List<double>(); foreach (var k in mins.Keys) wd.Add(maxs[k] - mins[k] + 1); wd.Sort(); double med = wd[wd.Count / 2]; ArmCount++; if (med > ArmThick) ArmThick = med;
      sb.Append(string.Format(" [box {0},{1}-{2},{3} n {4}: median width {5} px]", b[0], b[1], b[2], b[3], b[4], F(med))); }
    return string.Format("forearm (thicker of the skin blobs of {0} px or more outside the face): {1} px = {2} Fw;{3}", minN, F(ArmThick), F(FW > 0 ? ArmThick / FW : 0), sb.ToString()); }
  // hue / saturation / Y of a colour (034 decision 348's separation rule reads hue and Y)
  public static string Hsy(string hex) { int r = Convert.ToInt32(hex.Substring(0, 2), 16), g = Convert.ToInt32(hex.Substring(2, 2), 16), b = Convert.ToInt32(hex.Substring(4, 2), 16);
    double mx = Math.Max(r, Math.Max(g, b)), mn = Math.Min(r, Math.Min(g, b)), h = 0;
    if (mx > mn) { if (mx == r) h = 60 * (((g - b) / (mx - mn)) % 6); else if (mx == g) h = 60 * ((b - r) / (mx - mn) + 2); else h = 60 * ((r - g) / (mx - mn) + 4); } if (h < 0) h += 360;
    double s = mx == 0 ? 0 : (mx - mn) / mx * 100, y = (0.2126 * r + 0.7152 * g + 0.0722 * b) / 255.0; return string.Format(IC, "{0:0.0},{1:0.0},{2:0.000}", h, s, y); }
  // the no-bottom cut (045b cutC.ps1, moved here): measure.ps1's flood (tolerance 28 against the border median, the one-pixel ring removed) seeded from the top, left and right borders
  // only - for a figure that runs off the bottom edge with a colour within 28 of the ground (guglielmo's white apron)
  public static string CutNoBottom(string src, string dst, int tol) {
    var b0 = new Bitmap(src); var b = new Bitmap(b0.Width, b0.Height, PixelFormat.Format32bppArgb); using (var g = Graphics.FromImage(b)) g.DrawImage(b0, 0, 0, b0.Width, b0.Height); b0.Dispose();
    int w = b.Width, h = b.Height; var d = b.LockBits(new Rectangle(0, 0, w, h), ImageLockMode.ReadWrite, PixelFormat.Format32bppArgb); int st = d.Stride; var px = new byte[st * h]; Marshal.Copy(d.Scan0, px, 0, px.Length);
    var rs = new List<int>(); var gs = new List<int>(); var bs = new List<int>();
    for (int x = 0; x < w; x++) { int i = x * 4; bs.Add(px[i]); gs.Add(px[i + 1]); rs.Add(px[i + 2]); }
    for (int y = 0; y < h; y++) foreach (int x in new[] { 0, w - 1 }) { int i = y * st + x * 4; bs.Add(px[i]); gs.Add(px[i + 1]); rs.Add(px[i + 2]); }
    rs.Sort(); gs.Sort(); bs.Sort(); int R0 = rs[rs.Count / 2], G0 = gs[gs.Count / 2], B0 = bs[bs.Count / 2]; int spread = rs[rs.Count * 95 / 100] - rs[rs.Count * 5 / 100];
    var bg = new bool[w * h]; var q = new Queue<int>();
    Func<int, bool> near = k => { int i = (k / w) * st + (k % w) * 4; return Math.Abs(px[i + 2] - R0) <= tol && Math.Abs(px[i + 1] - G0) <= tol && Math.Abs(px[i] - B0) <= tol; };
    for (int x = 0; x < w; x++) { int k = x; if (!bg[k] && near(k)) { bg[k] = true; q.Enqueue(k); } }
    for (int y = 0; y < h; y++) foreach (int x in new[] { 0, w - 1 }) { int k = y * w + x; if (!bg[k] && near(k)) { bg[k] = true; q.Enqueue(k); } }
    while (q.Count > 0) { int k = q.Dequeue(); int x = k % w, y = k / w;
      if (x > 0 && !bg[k - 1] && near(k - 1)) { bg[k - 1] = true; q.Enqueue(k - 1); }
      if (x < w - 1 && !bg[k + 1] && near(k + 1)) { bg[k + 1] = true; q.Enqueue(k + 1); }
      if (y > 0 && !bg[k - w] && near(k - w)) { bg[k - w] = true; q.Enqueue(k - w); }
      if (y < h - 1 && !bg[k + w] && near(k + w)) { bg[k + w] = true; q.Enqueue(k + w); } }
    var ring = new bool[w * h];
    for (int y = 1; y < h; y++) for (int x = 1; x < w - 1; x++) { int k = y * w + x; if (!bg[k] && (bg[k - 1] || bg[k + 1] || bg[k - w] || (y < h - 1 && bg[k + w]))) ring[k] = true; }
    int fig = 0; for (int k = 0; k < w * h; k++) { int i = (k / w) * st + (k % w) * 4; if (bg[k] || ring[k]) { px[i + 3] = 0; continue; } fig++; }
    Marshal.Copy(px, 0, d.Scan0, px.Length); b.UnlockBits(d); b.Save(dst, ImageFormat.Png); b.Dispose();
    return string.Format("size {0}x{1} bg #{2:X2}{3:X2}{4:X2} borderSpreadR(top, left, right) {5} figurePx {6} ({7:P1}) - flood from the top, left and right borders only", w, h, R0, G0, B0, spread, fig, (double)fig / (w * h)); }
}
'@
}
$M = [BraviClientMeasure]
$SK = 'skin:EBC49F/C98E66:skin'
# palettes: the eleven from their prompts' colour blocks (054 task 0); the four drawn since by plans 054 / 056 take the palette measured on the picture on their boards (054 D1 / D2 / D3,
# 056 C1 - their props read the measured colours: nella's beater angle is 25.5 deg with it, 22.7 deg with the spec colours). Options: eyes 'bar' (squint eyes),
# prop = roles or class names of the prop blob (propy = the first row it may use - beatrice's parchment hatbox sits under her parchment front panel), handle = a handle and a paddle (054 D3), dark = a dark prop (056 ledger), lens = spectacles, hull = a wig's classes,
# cut = 'nobottom' when the basis original runs off the bottom edge.
$Table = @{
  clara     = @{ pal = "$SK;dress:6F7F4F/59663F:rep;apron:E9D8B4/D2B98C:body;hair:7A5232:hair;hat:A5533F:hat;ribbon:E2D3B4:hat" }
  vittorio  = @{ pal = "$SK;robe:7E4A4A/663B3B:rep;fur:A8895E/8C7050:body;gold:C08A3E:prop;purse:7A5232:prop" }
  emilio    = @{ pal = "$SK;vest:8A7357/6F5D46:rep;shirt:E2D3B4/D2B98C:body;hair:4A3A2C:hair;cloth:A5533F/84422F:prop;tape:C08A3E:prop"; prop = 'cloth' }
  ines      = @{ pal = "$SK;shawl:5C6F7E/4A5A67:rep;dress:6B5440/57442F:body;kerchief:E9D8B4:prop" }
  gasparo   = @{ pal = "$SK;vest:5E5A6E/524E60:rep;shirt:E2D3B4:body;scarf:A5533F/84422F:body;dice:E9D8B4:prop" }
  orsola    = @{ pal = "$SK;bodice:8A5A6E/6F4859:rep;shawl:D2B98C/B89E74:body;fan:7A5232:prop;hair:6B5440:hair"; prop = 'prop' }
  tomaso    = @{ pal = "$SK;shirt:B8A88A/9C8D71:rep;patch:8A7357:body;rope:A8895E:body;cap:6B5440:prop;hair:7A5232:hair" }
  agostino  = @{ pal = "$SK;jacket:B7AD9A/9C927F:rep;tuft:E9D8B4/D2B98C:hair" }
  beatrice  = @{ pal = "$SK;bodice:5E7F72/4B665B:rep;panel:E9D8B4/D2B98C:body"; prop = 'panel'; propy = 548 }
  guglielmo = @{ pal = "$SK;shirt:9AA7AE/7F8B92:rep;apron:F0ECE2/D8D2C4:body;pin:A8895E/8C7050:prop"; cut = 'nobottom'; prop = 'pin' }
  cornelia  = @{ pal = "$SK;coat:A59EBA/89829D:rep;brass:B08D45:body;seal:A5533F:body;wood:A8895E/8C7050:prop;iron:CFC8BA:prop;tag:F0ECE2/D8D2C4:prop"; prop = 'wood'; lens = $true }
  cecilia   = @{ pal = 'skin:EFC19A/D6A079:skin;dress:C68B7C/A97466:rep;straw:B49163/997851:brim;veil:B2AB9E/9B9488:veil;tin:868076/706A62:prop;bellows:8B5E38:prop;hair:E8D5AF:hair'; eyes = 'bar'; prop = 'prop' }
  leandro   = @{ pal = 'skin:ECC19A/CC8F65:skin;coat:9A7794/7B6079:rep;wig:E0D8CC/C8BEB0:wig;kerchief:C1C9CE/C1C9CE:kerchief'; prop = 'kerchief'; hull = 'wig' }
  nella     = @{ pal = 'skin:F0BF96/D49366:skin;bodice:7C9170/607659:rep;scarf:A67267/885B4E:scarf;shirt:E4CFAB:body;apron:CABCA6/C9BBA6/9E8F79:body;beater:B18A5A/B18A5A:prop'; prop = 'prop'; handle = $true }
  serafina  = @{ pal = 'skin:EDC199/CF9367:skin;gown:926E81/78596A:rep;collar:E8D5AD/E8D5AD:body'; dark = $true; lens = $true }
  silvio    = @{ pal = 'skin:EABE98/C9916B:skin;coat:6B8B84/4E6B65:rep;cap:BD9566/967044:hat;shirt:E3D0AF:body;sack:BA9A73/987A57:prop;belt:68462C:body;hair:5F422C:hair'; prop = 'sack' }  # plan 057 board C1's measured palette (the sketch's board C0 took the spec colours with -Pal)
  matteo    = @{ pal = 'skin:ECBF98/D0946A:skin;coat:8086B3/646990:rep;ribbon:E6D9BA/CEC09E:prop;badge:B38D42:body;hair:8F623F:hair'; prop = 'ribbon' }  # plan 058c board S5's measured palette (C1a)
}
$IC = [Globalization.CultureInfo]::InvariantCulture
# G01 (decisions 7304 - 7305): the chin join and the face height without the eye row. Plan A (Fh_e on the eye row) failed its adoption on the 31 pictures - decision 7305 - so this is plan B.
# New keys only, written after every old key; the old rulers never read them (decision 7303).
function Get-NewKeys([string]$hintText, [double]$refOpenFh) {
  # reads the statics of the picture just measured (Get-Measure was the last Load); -Hint 'chin=<row>;top=<row>' (450x675 rows) overrides only the new keys
  $x = [ordered]@{}; $hv = @{}; foreach ($part in ($hintText -split ';')) { if ($part.Trim() -eq '') { continue }; $kv = $part.Split('=', 2); $hv[$kv[0].Trim().ToLowerInvariant()] = [double]$kv[1].Trim() }
  $null = $M::ChinJoin(); $fbj = $M::CJFb; $ftj = $M::FY0; $topSy = $M::TopSY
  $x.chin_join = if ($M::CJBox) { ($M::CJBox -join ',') } else { 'none' }
  if ($hv.ContainsKey('chin')) { $fbj = $hv['chin'] }; if ($hv.ContainsKey('top')) { $ftj = $hv['top'] }
  $fhj = $fbj - $ftj + 1; $x.Fb_j = $fbj; $x.Ft_j = $ftj; $x.Fh_j = $fhj; $x.Fh_j_ratio = R3 ($fhj / $refOpenFh)
  $x.rise_j = if ($topSy -ge 0) { R3 (($ftj - $topSy) / [double]$fhj) } else { 'none' }
  if ($hintText) { $x.hint = $hintText }
  return $x }
function R3([double]$v) { [Math]::Round($v, 3).ToString('0.###', $IC) }
function Get-Face([string]$png, [string]$palette) {
  # face heights the way this tool takes them: literal (054) and opened (056)
  $M::Load($png); $M::Classify($palette, 40); $null = $M::Face('skin'); $lit = $M::FH; $null = $M::FaceOpen(7); @($lit, $M::FH) }
function Get-Measure([string]$png, [hashtable]$o, [string]$boxes) {
  $r = [ordered]@{}
  $M::Load($png); $M::Classify($o.pal, 40); $r.size = '{0}x{1}' -f $M::W, $M::H
  # plan 054 - the literal face box and the readings taken on it
  $r.face_lit_line = $M::Face('skin'); if (-not $M::HasFace) { $r.face = 'none'; return $r }
  $fhL = $M::FH; $fwL = $M::FW; $r.face_lit_box = '{0},{1},{2},{3}' -f $M::FX0, $M::FY0, $M::FX1, $M::FY1; $r.Fh_lit = $fhL; $r.Fw_lit = $fwL
  $null = $M::Top(); $r.top_lit_row = $M::TopY; $r.top_lit_w = $M::TopW; $r.rise_t0 = R3 (($M::FY0 - $M::TopY) / [double]$fhL)
  $null = $M::TopShape(7); $r.top_solid_row_lit = $M::TopSY; $r.top_solid_w_lit = $M::TopSW; $r.top_solid_Fw_lit = R3 ($M::TopSW / [double]$fwL); $r.rise_lit = R3 (($M::FY0 - $M::TopSY) / [double]$fhL); $r.flat_lit = R3 $M::TopFlat
  $null = $M::Shoulder('rep,body,skin'); $r.sh_lit_row = $M::ShRow; $r.sh_lit_px = $M::ShW; $r.sh_lit_Fw = R3 ($M::ShW / [double]$fwL)
  # plan 056 - the opened face box: everything below is read on it
  $null = $M::ShoulderFix('rep,body,skin'); $r.sh_band_lit_px = $M::ShRows[5]  # the torso band on the literal row: equal to sh_lit_px unless a gap parts an arm from the body
  $r.face_open_line = $M::FaceOpen(7); $fh = $M::FH; $fw = $M::FW; $r.face_box = '{0},{1},{2},{3}' -f $M::FX0, $M::FY0, $M::FX1, $M::FY1; $r.Fh = $fh; $r.Fw = $fw; $r.Ft = $M::FY0; $r.Fb = $M::FY1
  $null = $M::TopShape(7); $r.top_solid_row = $M::TopSY; $r.top_solid_w = $M::TopSW; $r.top_solid_Fw = R3 ($M::TopSW / [double]$fw); $r.rise = R3 (($M::FY0 - $M::TopSY) / [double]$fh); $r.flat = R3 $M::TopFlat
  $fr = $M::Frame(); $fm = [regex]::Match($fr, 'corner alphas (\d+),(\d+) \| opaque px in the top 4 rows (\d+) \| in the left / right 4 columns of rows 0-449 (\d+) \| first opaque row (-?\d+)')
  $r.frame_corners = "$($fm.Groups[1].Value),$($fm.Groups[2].Value)"; $r.frame_top4 = $fm.Groups[3].Value; $r.frame_lr4 = $fm.Groups[4].Value; $r.first_row = $fm.Groups[5].Value
  $r.shoulder_line = $M::ShoulderFix('rep,body,skin'); $sr = $M::ShRows; $r.sh_rows_Fw = (($sr | % { R3 ($_ / [double]$fw) }) -join '/'); $r.sh_jump = $M::ShJump; $r.sh_px = $M::ShFix; $r.sh_Fw = R3 ($M::ShFix / [double]$fw)
  $eyes = if ($o.eyes) { $o.eyes } else { 'dot' }; $r.eyes_line = $M::Eyes($eyes)
  if ($M::Mouth) { $mo = $M::Mouth; $mw = $mo[2] - $mo[0] + 1; $mh = $mo[3] - $mo[1] + 1; $r.mouth_box = '{0},{1},{2},{3}' -f $mo[0], $mo[1], $mo[2], $mo[3]; $r.mouth_w_Fw = R3 ($mw / [double]$fw); $r.mouth_hw = R3 ($mh / [double]$mw) }
  if ($M::EyeA) { $r.eyes = '{0},{1},{2},{3};{4},{5},{6},{7}' -f $M::EyeA[0], $M::EyeA[1], $M::EyeA[2], $M::EyeA[3], $M::EyeB[0], $M::EyeB[1], $M::EyeB[2], $M::EyeB[3]
    $M::LastLift.Clear(); $r.brows_line = $M::Brows(); if ($M::LastLift.Count -eq 2) { $r.brow_lift = '{0}/{1}' -f (R3 $M::LastLift[0]), (R3 $M::LastLift[1]) } }
  if ($o.lens) { $M::LensY = 0.30; $r.lens_line = $M::LensesFit(); $r.lens_Fw = R3 ($M::LensD / [double]$fw) }
  $r.arm_big_line = $M::Arm('skin'); $r.arm_big_px = R3 $M::ArmW
  $r.arm_line = $M::ArmThicker('skin', 1000); $r.arm_px = R3 $M::ArmThick; $r.arm_Fw = R3 ($M::ArmThick / [double]$fw)
  if ($o.prop) { $M::PropYMin = $(if ($o.propy) { [int]$o.propy } else { 0 }); $pl = $M::Prop($o.prop, 'prop', [bool]$o.handle); $r.prop_line = $pl; $M::PropYMin = 0
    if ($M::PBox) { $pb = $M::PBox; $pn = [int]([regex]::Match($pl, 'blob n (\d+)').Groups[1].Value); $pw = $pb[2] - $pb[0] + 1; $ph = $pb[3] - $pb[1] + 1
      $r.prop_box = '{0},{1},{2},{3}' -f $pb[0], $pb[1], $pb[2], $pb[3]; $r.prop_n = $pn; $r.prop_fill = R3 ($pn / [double]($pw * $ph)); $r.prop_hw = R3 ($ph / [double]$pw); $r.prop_h_Fh = R3 ($ph / [double]$fh)
      $r.prop_len = R3 $M::PLen; $r.prop_len_Fh = R3 ($M::PLen / [double]$fh); $r.prop_ang = R3 $M::PAng; $r.prop_maxw = R3 $M::PMaxW; $r.prop_medw = R3 $M::PMedW
      $r.prop_aspect = R3 ($M::PLen / [Math]::Max(1, $M::PMaxW)); $r.prop_ofill = R3 ($pn / [Math]::Max(1, $M::PLen * $M::PMaxW))  # the oriented box: long side / short side and its fill (plan 057 board C0)
      if ($o.handle) { $r.prop_paddle_len = R3 ($M::PPaddleW / $M::PLen); $r.prop_paddle_handle = R3 ($M::PPaddleW / [Math]::Max(1, $M::PHandleW)); $r.prop_paddle_Fw = R3 ($M::PPaddleW / [double]$fw) } } }
  if ($o.dark) { $r.dark_line = $M::DarkMass($M::FY1, 9, 'dark prop'); if ($M::DBox) { $r.dark_box = ($M::DBox -join ','); $r.dark_fill = R3 $M::DSol; $r.dark_hw = R3 $M::DHW; $r.dark_ang = R3 $M::DAng } }
  if ($o.hull) { $r.hull_line = $M::HullFill($o.hull, $M::FY0, 'hull'); $r.hull_fill = R3 $M::LastHull }
  $r.holes_line = $M::HolesIn($boxes); $r.holes = $M::HoleTotal; $r.holes_outside = $M::HoleOutside
  $r.d2_line = $M::D2(); $r.d2_px = $M::D2Total; $r.d2_blobs = $M::D2Blobs.Count; $r.d2_boxes = (($M::D2Blobs | % { '{0}:{1},{2},{3},{4}' -f $_[4], $_[0], $_[1], $_[2], $_[3] }) -join ';'); $r.d2_dots = $M::D2SmallN; $r.d2_dot_px = $M::D2SmallPx
  $med = $M::Median('rep'); $hex = ($med -split ' ')[0]; $r.rep = $hex; if ($hex -match '^[0-9A-F]{6}$') { $hsy = $M::Hsy($hex).Split(','); $r.rep_H = $hsy[0]; $r.rep_S = $hsy[1]; $r.rep_Y = $hsy[2] }
  return $r }
# the name, the options and the image to measure
if (-not [IO.Path]::IsPathRooted($Img)) { throw "-Img must be an absolute path: $Img" }
if (-not $Name) { $leaf = [IO.Path]::GetFileNameWithoutExtension($Img).ToLowerInvariant(); $mm = [regex]::Match($leaf, 'client-([a-z]+)'); $Name = if ($mm.Success) { $mm.Groups[1].Value } else { ($leaf -replace '[^a-z].*$', '') } }
$opt = @{}; if ($Table.ContainsKey($Name)) { foreach ($k in $Table[$Name].Keys) { $opt[$k] = $Table[$Name][$k] } }
if ($Pal) { $opt.pal = $Pal }; if (-not $opt.pal) { throw "no palette for '$Name' - give -Pal 'name:RRGGBB/RRGGBB:role;...'" }
$mode = if ($CutMode) { $CutMode } elseif ($opt.cut) { $opt.cut } else { 'four' }
$work = Join-Path $BraviWork 'clientmeasure'; if (-not (Test-Path $work)) { New-Item -ItemType Directory -Force -Path $work | Out-Null }
$probe = New-Object System.Drawing.Bitmap $Img; $pw0 = $probe.Width; $ph0 = $probe.Height; $a00 = $probe.GetPixel(0, 0).A; $probe.Dispose()
$src = $Img; $kind = 'asset'; $cutLine = ''
if ($pw0 -ne 450 -or $ph0 -ne 675) {
  $fit = Join-Path $work "$Name-450.png"
  if ($a00 -ge 128) { $cut = Join-Path $work "$Name-cut.png"; $kind = "original, cut $mode"
    if ($mode -eq 'nobottom') { $cutLine = $M::CutNoBottom($Img, $cut, 28) } else { $cutLine = (& (Join-Path $PSScriptRoot 'measure.ps1') -Src $Img -Cut $cut) | Select-Object -First 1 } }
  else { $cut = $Img; $kind = 'cut picture' }
  $null = & (Join-Path $PSScriptRoot 'fitclient.ps1') -Src $cut -Out $fit; $src = $fit }
# references: clara and vittorio's assets taken the same way (decision 346's band)
$ca = Join-Path $BraviRepo 'assets\art\clients\clara.png'; $va = Join-Path $BraviRepo 'assets\art\clients\vittorio.png'
$cf = Get-Face $ca $Table.clara.pal; $vf = Get-Face $va $Table.vittorio.pal; $refLit = ($cf[0] + $vf[0]) / 2.0; $refOpen = ($cf[1] + $vf[1]) / 2.0
$res = Get-Measure $src $opt $Pockets
$head = [ordered]@{ name = $Name; image = $Img; kind = $kind; cut = $cutLine; measured = $src; measured_sha256 = (Get-FileHash $src -Algorithm SHA256).Hash; ref_Fh_lit = $refLit; ref_Fh = $refOpen }
if ($res.Fh) { $head.Fh_ratio = R3 ($res.Fh / $refOpen); $head.Fh_ratio_lit = R3 ($res.Fh_lit / $refLit) }
$rows = @(); foreach ($k in $head.Keys) { $rows += [pscustomobject]@{ name = $Name; key = $k; value = [string]$head[$k] } }; foreach ($k in $res.Keys) { $rows += [pscustomobject]@{ name = $Name; key = $k; value = [string]$res[$k] } }
if ($M::HasFace) { $nk = Get-NewKeys $Hint $refOpen; foreach ($k in $nk.Keys) { $rows += [pscustomobject]@{ name = $Name; key = $k; value = [string]$nk[$k] } } }  # G01: new keys last (decision 7303)
$rows | Export-Csv -Path $Out -NoTypeInformation -Encoding ascii
if (-not $Quiet) { "clientmeasure,{0},Fh {1} ({2}) lit {3} ({4}),rise {5},flat {6},shoulder {7} Fw,arm {8} px,holes {9}/{10},d2 {11} px blobs {12},rep {13}" -f $Name, $res.Fh, $head.Fh_ratio, $res.Fh_lit, $head.Fh_ratio_lit, $res.rise, $res.flat, $res.sh_Fw, $res.arm_px, $res.holes, $res.holes_outside, $res.d2_px, $res.d2_blobs, $res.rep }
