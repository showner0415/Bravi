# plan 056 (copied from plan 054 lib054.ps1 - the same rulers, plus the ledger / lens / head-top shape rulers of board C0 at the end; work folder only, not the repository): the rulers of plan 054 (the plan's measuring rules 1-6) as one library - mCol (classify), mFace (face box, eyes, mouth),
# mTop (head-top mass, shoulder), mProp (prop blob, long axis, widths), mArm (forearm), mHole (inner holes), plus the frame checks and the class check against a key bake.
# Thresholds are 053b's: opaque = alpha >= 128, line = Y < 0.22, blobs are 8-connected. Classes: nearest palette colour by channel distance (max |dR|,|dG|,|dB|), "other" when > 40.
# Eroded classes (3x3 all the same class) drop the anti-aliased rim between a line and a fill, so a rim pixel never counts as a prop / veil / wig pixel. Dot-source it. ASCII only.
Add-Type -AssemblyName System.Drawing
if (-not ('L54' -as [type])) {
Add-Type -ReferencedAssemblies System.Drawing -TypeDefinition @'
using System; using System.Drawing; using System.Drawing.Imaging; using System.Collections.Generic; using System.Runtime.InteropServices; using System.Text; using System.Globalization;
public static class L54 {
  public static int W, H; public static byte[] A, R, G, B; public static int[] Cls, Ero; public static List<string> Names = new List<string>(); public static List<string> Roles = new List<string>();
  static List<int[]> pal = new List<int[]>(); // r,g,b,class
  public static int FX0, FY0, FX1, FY1, FaceLabel; public static int[] FaceLab; public static bool HasFace;
  public static int[] EyeA, EyeB, Mouth; public static double EyeRow;
  static CultureInfo IC = CultureInfo.InvariantCulture;
  public static string F(double v) { return v.ToString("0.###", IC); }
  public static void Load(string p) {
    var b0 = new Bitmap(p); var b = new Bitmap(b0.Width, b0.Height, PixelFormat.Format32bppArgb); using (var g = Graphics.FromImage(b)) g.DrawImage(b0, 0, 0, b0.Width, b0.Height); b0.Dispose();
    W = b.Width; H = b.Height; var d = b.LockBits(new Rectangle(0, 0, W, H), ImageLockMode.ReadOnly, PixelFormat.Format32bppArgb); int st = d.Stride; var px = new byte[st * H]; Marshal.Copy(d.Scan0, px, 0, px.Length); b.UnlockBits(d); b.Dispose();
    A = new byte[W * H]; R = new byte[W * H]; G = new byte[W * H]; B = new byte[W * H];
    for (int y = 0; y < H; y++) for (int x = 0; x < W; x++) { int i = y * st + x * 4, k = y * W + x; B[k] = px[i]; G[k] = px[i + 1]; R[k] = px[i + 2]; A[k] = px[i + 3]; }
    HasFace = false; EyeA = null; EyeB = null; Mouth = null; }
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
    FaceLab = lab; FaceLabel = pick; FX0 = bl[pick][0]; FY0 = bl[pick][1]; FX1 = bl[pick][2]; FY1 = bl[pick][3]; HasFace = true; int nn = bl[pick][4];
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
  public static int[] PBox; public static double PLen, PAng, PHandleW, PPaddleW, PMaxW, PMedW, PHandleY, PPaddleY, PHandleX, PPaddleX;
  public static string Prop(string roles, string label, bool handle) {
    var pm = RoleMask(roles, true); var pa = RoleMask(roles, false); var m = new bool[W * H]; for (int k = 0; k < W * H; k++) if (pa[k]) m[k] = true; // the blob takes the unshrunk class (a thin inner line blends into the fill class); the eroded core seeds the line join
    var near = new bool[W * H]; for (int y = 0; y < H; y++) for (int x = 0; x < W; x++) { if (!pm[y * W + x]) continue; for (int dy = -6; dy <= 6; dy++) for (int dx = -6; dx <= 6; dx++) { int nx = x + dx, ny = y + dy; if (nx >= 0 && ny >= 0 && nx < W && ny < H) near[ny * W + nx] = true; } }
    for (int k = 0; k < W * H; k++) if (near[k] && (Cls[k] == -2 || Cls[k] == -3)) m[k] = true; // lines and the unclassed rim (a thin inner line at 450 is lighter than Y 0.22)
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
  // Lenses: from each eye centre (Eyes first) step left / right / up / down: leave the eye dot, cross the skin, meet the dark ring and stop at its far edge.
  // The ring's outer size = the mean of the horizontal and the vertical span (a bridge or a rim joined to the other lens does not matter). None within 0.35 Fw = no ring.
  public static double LensD;
  public static double LensY = 0.22; // the ring threshold: 0.22 is the line rule; a thin generated rim at 450 is lighter - 053b measured the spectacle rims at Y < 0.30
  public static string Lenses() {
    if (EyeA == null) return "lenses: no eyes";
    var sb = new StringBuilder("lenses:"); double sum = 0; int cnt = 0; int lim = (int)(0.35 * FW);
    foreach (var e in new int[][] { EyeA, EyeB }) { int cx = (e[0] + e[2]) / 2, cy = (e[1] + e[3]) / 2; var far = new int[4]; bool ok = true; int[,] dir = { { -1, 0 }, { 1, 0 }, { 0, -1 }, { 0, 1 } };
      for (int d = 0; d < 4; d++) { int x = cx, y = cy, s = 0, state = 0, edge = -1; // 0 in the dot, 1 on skin, 2 on the ring
        while (s < lim) { x += dir[d, 0]; y += dir[d, 1]; s++; if (x < 0 || y < 0 || x >= W || y >= H) break; bool dark = A[y * W + x] >= 128 && Y(y * W + x) < LensY;
          if (state == 0 && !dark) state = 1; else if (state == 1 && dark) state = 2; else if (state == 2 && !dark) { edge = s; break; } }
        if (edge < 0) { ok = false; break; } far[d] = edge; }
      if (!ok) { sb.Append(" [no ring around the eye at " + cx + "," + cy + "]"); continue; }
      double dh = far[0] + far[1] - 1, dv = far[2] + far[3] - 1, dd = (dh + dv) / 2; sum += dd; cnt++;
      sb.Append(string.Format(" [eye {0},{1}: ring outer {2} x {3} px, mean {4} = {5} Fw]", cx, cy, F(dh), F(dv), F(dd), F(dd / FW))); }
    LensD = cnt > 0 ? sum / cnt : 0; return sb.ToString(); }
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
  // Lenses2: the ring's outer diameter along 8 axes through the eye centre (rays every 22.5 deg, half-pixel steps): leave the eye dot, cross the skin, cross the ring.
  // A ray whose dark run is longer than 0.08 Fw has run into a bridge, a brow or a nose line touching the ring and is dropped with its axis; the median of the kept axes is the
  // ring's outer size (C1a's bridge sits on the eye row and its brow touches the left ring - the four-way scan of Lenses() read them as ring).
  public static string Lenses2() {
    if (EyeA == null) return "lenses2: no eyes";
    var sb = new StringBuilder("lenses (median of 8 axes, rays with a dark run > 0.08 Fw dropped):"); double sum = 0; int cnt = 0; double lim = 0.35 * FW, maxRun = 0.08 * FW;
    foreach (var e in new int[][] { EyeA, EyeB }) { double cx = (e[0] + e[2]) / 2.0, cy = (e[1] + e[3]) / 2.0; var diam = new List<double>();
      for (int a = 0; a < 8; a++) { double th = a * Math.PI / 8; var rr = new double[2]; bool ok = true;
        for (int sg = 0; sg < 2 && ok; sg++) { double ux = Math.Cos(th) * (sg == 0 ? 1 : -1), uy = Math.Sin(th) * (sg == 0 ? 1 : -1); int state = 0; double runStart = 0, edge = -1;
          for (double s = 0.5; s < lim; s += 0.5) { int x = (int)Math.Round(cx + ux * s), y = (int)Math.Round(cy + uy * s); if (x < 0 || y < 0 || x >= W || y >= H) break; bool dark = A[y * W + x] >= 128 && Y(y * W + x) < LensY;
            if (state == 0 && !dark) state = 1; else if (state == 1 && dark) { state = 2; runStart = s; } else if (state == 2 && !dark) { if (s - runStart <= maxRun) edge = s; break; } }
          if (edge < 0) ok = false; else rr[sg] = edge; }
        if (ok) diam.Add(rr[0] + rr[1] - 1); }
      if (diam.Count < 3) { sb.Append(string.Format(" [eye {0},{1}: {2} axes kept - no ring]", F(cx), F(cy), diam.Count)); continue; }
      diam.Sort(); double med = diam.Count % 2 == 1 ? diam[diam.Count / 2] : (diam[diam.Count / 2 - 1] + diam[diam.Count / 2]) / 2; sum += med; cnt++;
      sb.Append(string.Format(" [eye {0},{1}: axes kept {2} of 8, outer {3} .. {4} px, median {5} = {6} Fw]", F(cx), F(cy), diam.Count, F(diam[0]), F(diam[diam.Count - 1]), F(med), F(med / FW))); }
    LensD = cnt > 0 ? sum / cnt : 0; return sb.ToString(); }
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
  public static string Frame() { int top = 0, lr = 0; for (int y = 0; y < 4; y++) for (int x = 0; x < W; x++) if (A[y * W + x] >= 128) top++;
    for (int y = 0; y < Math.Min(H, 450); y++) foreach (int x in new int[] { 0, 1, 2, 3, W - 4, W - 3, W - 2, W - 1 }) if (A[y * W + x] >= 128) lr++;
    int first = -1; for (int y = 0; y < H && first < 0; y++) for (int x = 0; x < W; x++) if (A[y * W + x] >= 128) { first = y; break; }
    return string.Format("frame {0}x{1}: corner alphas {2},{3} | opaque px in the top 4 rows {4} | in the left / right 4 columns of rows 0-449 {5} | first opaque row {6}", W, H, A[0], A[W - 1], top, lr, first); }
  public static string Median(string roles) { var m = RoleMask(roles, true); var rs = new List<int>(); var gs = new List<int>(); var bs = new List<int>(); for (int k = 0; k < W * H; k++) if (m[k]) { rs.Add(R[k]); gs.Add(G[k]); bs.Add(B[k]); }
    if (rs.Count < 20) return "none"; rs.Sort(); gs.Sort(); bs.Sort(); return string.Format("{0:X2}{1:X2}{2:X2} n {3}", rs[rs.Count / 2], gs[gs.Count / 2], bs[bs.Count / 2], rs.Count); }
  // the class check (053b T2): eroded pixels of each class in this image whose pixel in the key bake (same geometry, one key colour per class) is another key colour
  public static string KeyCheck(string keyPath, string keyPal) {
    var cl = (int[])Ero.Clone(); var nm = new List<string>(Names); var keyR = new List<int[]>();
    foreach (var e in keyPal.Split(';')) { if (e.Trim() == "") continue; var p = e.Trim().Split(':'); keyR.Add(new int[] { nm.IndexOf(p[0]), Convert.ToInt32(p[1].Substring(0, 2), 16), Convert.ToInt32(p[1].Substring(2, 2), 16), Convert.ToInt32(p[1].Substring(4, 2), 16) }); }
    var b0 = new Bitmap(keyPath); var b = new Bitmap(b0.Width, b0.Height, PixelFormat.Format32bppArgb); using (var g = Graphics.FromImage(b)) g.DrawImage(b0, 0, 0, b0.Width, b0.Height); b0.Dispose();
    var d = b.LockBits(new Rectangle(0, 0, W, H), ImageLockMode.ReadOnly, PixelFormat.Format32bppArgb); int st = d.Stride; var px = new byte[st * H]; Marshal.Copy(d.Scan0, px, 0, px.Length); b.UnlockBits(d); b.Dispose();
    var sb = new StringBuilder(); int totalBad = 0;
    for (int c = 0; c < nm.Count; c++) { int n = 0, bad = 0, unk = 0;
      for (int y = 0; y < H; y++) for (int x = 0; x < W; x++) { int k = y * W + x; if (cl[k] != c) continue; n++; int i = y * st + x * 4; int kc = -9, bd = 9999;
        foreach (var kr in keyR) { int dd = Math.Max(Math.Abs(px[i + 2] - kr[1]), Math.Max(Math.Abs(px[i + 1] - kr[2]), Math.Abs(px[i] - kr[3]))); if (dd < bd) { bd = dd; kc = kr[0]; } }
        if (bd > 30) { unk++; continue; } if (kc != c) bad++; }
      totalBad += bad; sb.Append(string.Format("{0} n{1} off {2} rim {3}; ", nm[c], n, bad, unk)); }
    return "class check (eroded px whose key-bake pixel is another class): " + sb.ToString() + "total off " + totalBad; }
}
'@
}
function HSVY([string]$hex) { $r = [Convert]::ToInt32($hex.Substring(0, 2), 16) / 255.0; $g = [Convert]::ToInt32($hex.Substring(2, 2), 16) / 255.0; $b = [Convert]::ToInt32($hex.Substring(4, 2), 16) / 255.0
  $mx = [Math]::Max($r, [Math]::Max($g, $b)); $mn = [Math]::Min($r, [Math]::Min($g, $b)); $d = $mx - $mn; $h = 0
  if ($d -gt 0) { if ($mx -eq $r) { $h = 60 * ((($g - $b) / $d) % 6) } elseif ($mx -eq $g) { $h = 60 * ((($b - $r) / $d) + 2) } else { $h = 60 * ((($r - $g) / $d) + 4) } }; if ($h -lt 0) { $h += 360 }
  $s = if ($mx -eq 0) { 0 } else { $d / $mx }; [pscustomobject]@{ hex = $hex; H = [Math]::Round($h, 1); S = [Math]::Round(100 * $s, 1); V = [Math]::Round(100 * $mx, 1); Y = [Math]::Round(0.2126 * $r + 0.7152 * $g + 0.0722 * $b, 3) } }
function HueDiff([double]$a, [double]$b) { $d = [Math]::Abs($a - $b) % 360; if ($d -gt 180) { 360 - $d } else { $d } }
