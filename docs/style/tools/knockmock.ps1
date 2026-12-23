param(
  [Parameter(Mandatory = $true)][string]$Name,
  [Parameter(Mandatory = $true)][string]$Out,
  [double]$ForearmDeg = 30, [double]$BladeDeg = 60,
  [string]$Sheet = '', [string]$Layout = '',
  [string]$SleeveBox = '', [string]$FistBox = '', [string]$SwordBox = '', [string]$Pommel = '',
  [switch]$NoPommel
)
# "쳐내진 팔" 배치 밑그림(계획 G06e): 팔 시트의 든 팔을 확대 없이 팔꿈치 · 손목에서 꺾어 다시 놓는다. 이미지 모델의 둘째 참조용.
# 상자는 cutarms-<이름>.psd1의 'up' 팔에서 읽는다. 덮어쓰기(시트 화소): -SleeveBox "x0,x1,y어깨,y소맷부리" -FistBox "x0,x1,y날밑" -SwordBox "x0,y0,x1" -Pommel "cx,cy,r"
# 그리는 차례: 손목 메움 원 -> 소매 -> 칼 + 주먹(든 팔에서 둘은 이미 겹친 한 덩이라 함께 돌린다 = 주먹 속 칼 축 자리가 그대로)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot 'paths.ps1')
Add-Type -AssemblyName System.Drawing
if (-not $Sheet) { $Sheet = Join-Path $BraviRepo "docs\style\basis\$Name-arms.png" }
if (-not $Layout) { $Layout = Join-Path $PSScriptRoot "cutarms-$Name.psd1" }

$up = $null
if (Test-Path $Layout) {
  $cfg = Import-PowerShellDataFile $Layout
  $up = $cfg.Arms | Where-Object { $_.Kind -eq 'up' } | Select-Object -First 1
}
function Read-Nums([string]$s) { return ,@($s.Split(',') | ForEach-Object { [double]$_ }) }
if ($SleeveBox) { $v = Read-Nums $SleeveBox; $slX0 = $v[0]; $slX1 = $v[1]; $slY1 = $v[2]; $cuff = $v[3] }
elseif ($up) { $slX0 = $up.Sleeve[0]; $slX1 = $up.Sleeve[1]; $slY1 = $up.Sleeve[2]; $cuff = $up.Cuff }
else { throw "knockmock: no 'up' values in $Layout - pass -SleeveBox -FistBox -SwordBox" }
if ($FistBox) { $v = Read-Nums $FistBox; $fiX0 = $v[0]; $fiX1 = $v[1]; $grip = $v[2] } else { $fiX0 = $up.Fist[0]; $fiX1 = $up.Fist[1]; $grip = $up.Grip }
if ($SwordBox) { $v = Read-Nums $SwordBox; $swX0 = $v[0]; $swY0 = $v[1]; $swX1 = $v[2] } else { $swX0 = $up.Sword[0]; $swY0 = $up.Sword[1]; $swX1 = $up.Sword[2] }
$pm = [double[]]@()
if ($Pommel) { $pm = [double[]](Read-Nums $Pommel) }

if (-not ('KnockMock' -as [type])) {
Add-Type -ReferencedAssemblies System.Drawing -TypeDefinition @'
using System; using System.Collections.Generic; using System.Drawing; using System.Drawing.Imaging; using System.Runtime.InteropServices;
public static class KnockMock {
  static byte[] src; static int st, W, H; static bool[] mask; static int[] bg;
  static int slX0, slX1, slY1, cuff, grip, hx0, hx1, hy0;
  static int wa, wb;
  static double pcx, pcy, pr; static double axis, mid, hw, lw, whw, ex, ey, wx, wy, ca, sa, cb, sb, offx, offy;
  static int[] elbowFill, wristFill, lineCol;
  static int[] Px(int x, int y) { int i = y * st + x * 4; return new int[] { src[i + 2], src[i + 1], src[i] }; }
  static bool Dark(int[] c) { return 0.2126 * c[0] + 0.7152 * c[1] + 0.0722 * c[2] < 110; }
  static bool M(int x, int y) { return x >= 0 && y >= 0 && x < W && y < H && mask[y * W + x]; }
  static void Load(string p) {
    using (var b = new Bitmap(p)) {
      W = b.Width; H = b.Height; var d = b.LockBits(new Rectangle(0, 0, W, H), ImageLockMode.ReadOnly, PixelFormat.Format32bppArgb);
      st = d.Stride; src = new byte[st * H]; Marshal.Copy(d.Scan0, src, 0, src.Length); b.UnlockBits(d);
    }
    bg = Px(4, 4);
    // 바탕은 가장자리에서 번져 지운다 - 칼의 크림색은 바탕과 가까워 색 차만으로는 속이 빈다
    var outside = new bool[W * H]; var q = new Stack<int>();
    for (int x = 0; x < W; x++) { q.Push(x); q.Push((H - 1) * W + x); }
    for (int y = 0; y < H; y++) { q.Push(y * W); q.Push(y * W + W - 1); }
    while (q.Count > 0) {
      int i = q.Pop(); if (outside[i]) continue; int x = i % W, y = i / W; var c = Px(x, y);
      if (Math.Max(Math.Abs(c[0] - bg[0]), Math.Max(Math.Abs(c[1] - bg[1]), Math.Abs(c[2] - bg[2]))) > 20) continue;
      outside[i] = true;
      if (x > 0) q.Push(i - 1); if (x < W - 1) q.Push(i + 1); if (y > 0) q.Push(i - W); if (y < H - 1) q.Push(i + W);
    }
    mask = new bool[W * H]; for (int i = 0; i < W * H; i++) mask[i] = !outside[i];
  }
  static void Span(int y, int x0, int x1, out int a, out int b) { a = -1; b = -1; for (int x = x0; x <= x1; x++) if (M(x, y)) { if (a < 0) a = x; b = x; } }
  static void FindPommel(double[] given) {
    if (given.Length == 3) { pcx = given[0]; pcy = given[1]; pr = given[2]; return; }
    int x0 = 1 << 20, x1 = -1, y0 = 1 << 20, y1 = -1, n = 0;
    for (int y = cuff - 45; y <= cuff + 60; y++) for (int x = (int)(axis - 30); x <= (int)(axis + 30); x++) {
      var c = Px(x, y); if (!M(x, y) || !(c[0] > 150 && c[0] >= c[2] && c[0] - c[2] < 35)) continue;
      n++; x0 = Math.Min(x0, x); x1 = Math.Max(x1, x); y0 = Math.Min(y0, y); y1 = Math.Max(y1, y);
    }
    if (n < 80) { pr = 0; return; }
    pcx = (x0 + x1 + 1) / 2.0; pcy = (y0 + y1 + 1) / 2.0; pr = Math.Max(x1 - x0 + 1, y1 - y0 + 1) / 2.0 + lw + 1;
  }
  static bool InPommel(double x, double y) { return pr > 0 && (x - pcx) * (x - pcx) + (y - pcy) * (y - pcy) <= pr * pr; }
  public static bool NoPom;
  static int Diff(int[] a, int[] b) { return Math.Abs(a[0] - b[0]) + Math.Abs(a[1] - b[1]) + Math.Abs(a[2] - b[2]); }
  // 원본에서 폼멜을 지운다: 가로로 베껴 주먹 · 소맷부리의 가로선은 남기고, 그늘 경계(sx) 오른쪽은 오른쪽 열을 베껴 그늘에 턱이 안 생기게 한다
  static void Erase() {
    if (pr <= 0) return;
    double er = pr + 3; int l = (int)(pcx - er - 3), r = (int)(pcx + er + 2), cy = (int)pcy;
    int below = (int)(pcy + er + 3); int sx = (int)(pcx + pr * 0.7);
    if (Diff(Px(l, below), Px(l, cy)) < 30) for (int x = l; x <= r; x++) if (Diff(Px(x, below), Px(l, below)) > 24 && Diff(Px(x + 3, below), Px(r, below)) < 24) { sx = x; break; }
    var copy = (byte[])src.Clone();
    for (int y = (int)(pcy - er); y <= (int)(pcy + er); y++) for (int x = (int)(pcx - er); x <= (int)(pcx + er); x++) {
      if ((x + 0.5 - pcx) * (x + 0.5 - pcx) + (y + 0.5 - pcy) * (y + 0.5 - pcy) > er * er) continue;
      // 소맷부리 위의 폼멜이면 소맷부리 선(휘어 있어 베끼면 턱이 진다)은 건드리지 않는다. 오른쪽 열이 외곽선에 걸린 행은 왼쪽 열
      if (pcy < cuff && y >= cuff) continue;
      int from = x < sx || Dark(Px(r, y)) ? l : r;
      Array.Copy(copy, y * st + from * 4, src, y * st + x * 4, 4);
    }
  }
  // 소매에서 폼멜 지우기: 같은 행의 폼멜 왼쪽 화소
  static int[] Sleeve(double x, double y) {
    int ix = (int)Math.Floor(x), iy = (int)Math.Floor(y);
    if (ix < slX0 || ix > slX1 || iy > slY1 || !M(ix, iy)) return null;
    if (!NoPom && pr > 0 && (x - pcx) * (x - pcx) + (y - pcy) * (y - pcy) <= (pr + 3) * (pr + 3)) return Px((int)(pcx - pr - 5), iy);
    return Px(ix, iy);
  }
  static int[] Hand(double x, double y) {
    int ix = (int)Math.Floor(x), iy = (int)Math.Floor(y);
    if (ix < hx0 || ix > hx1 || iy < hy0 || !M(ix, iy)) return null;
    // 소맷부리의 둥근 윗모서리가 손 덩이에 딸려 오지 않게 끝 14줄은 손목 폭만
    if ((iy < cuff && (iy < cuff - 14 || (ix >= wa && ix <= wb))) || (!NoPom && InPommel(x, y))) return Px(ix, iy);
    return null;
  }
  static int[] Disc(double dx, double dy, double r, int[] fill) { double d = Math.Sqrt(dx * dx + dy * dy); if (d > r) return null; return d > r - lw ? lineCol : fill; }
  static bool Inner(double x, double y) { return M((int)Math.Floor(x - lw), (int)Math.Floor(y)) && M((int)Math.Floor(x + lw), (int)Math.Floor(y)); }
  static int[] Sample(double x, double y) {
    var h = Hand(axis + ca0(x - wx, y - wy), cuff + sa0(x - wx, y - wy)); if (h != null) return h;
    // 소매 = 아래 절반 + 돌린 위 절반 + 팔꿈치 원의 합. 칠이 외곽선을 이겨 안쪽 이음선이 남지 않는다
    int[] a = null, b = null;
    if (y >= mid - 0.5) a = Sleeve(x, y);
    double dx = x - ex, dy = y - ey, ux = ex + dx * ca + dy * sa, uy = ey - dx * sa + dy * ca;
    if (uy < mid + 0.5 && uy >= cuff) b = Sleeve(ux, uy);
    var e = Disc(dx, dy, hw, elbowFill);
    if (a != null && Inner(x, y) && !Dark(a)) return a; if (b != null && Inner(ux, uy) && !Dark(b)) return b;
    if (e != null && e != lineCol) return e;
    if (a != null && Dark(a)) return a; if (b != null && Dark(b)) return b;
    if (a != null) return a; if (b != null) return b; if (e != null) return e;
    return Disc(x - wx, y - wy, whw, wristFill);
  }
  static double ca0(double dx, double dy) { return dx * cb + dy * sb; }
  static double sa0(double dx, double dy) { return -dx * sb + dy * cb; }
  public static string Run(string sheet, string outPath, int[] box, double[] pommel, double foreDeg, double bladeDeg) {
    Load(sheet);
    slX0 = box[0]; slX1 = box[1]; slY1 = box[2]; cuff = box[3]; grip = box[6]; hx0 = Math.Min(box[4], box[7]); hx1 = Math.Max(box[5], box[9]); hy0 = box[8];
    int bottom = slY1; int a, b; while (bottom > cuff) { Span(bottom, slX0, slX1, out a, out b); if (a >= 0) break; bottom--; }
    mid = Math.Round((cuff + bottom) / 2.0);
    Span((int)mid, slX0, slX1, out a, out b); axis = (a + b + 1) / 2.0; hw = (b - a + 1) / 2.0;
    int s0 = 0; while (s0 < 4 && !Dark(Px(a + s0, (int)mid))) s0++;
    int n = 0; while (Dark(Px(a + s0 + n, (int)mid)) && n < 30) n++; lw = s0 + n; lineCol = Px(a + s0 + n / 2, (int)mid);
    elbowFill = Px((int)axis, (int)mid);
    FindPommel(pommel);
    if (NoPom) Erase();
    Span(cuff - 14, box[4], box[5], out wa, out wb);
    Span(cuff + 12, slX0, slX1, out a, out b); whw = (b - a + 1) / 2.0 - 1; wristFill = Px((int)(axis - whw * 0.5), cuff + 14);
    if (InPommel(axis - whw * 0.5, cuff + 14)) wristFill = Px((int)(pcx - pr - 4), cuff + 14);
    // 다른 색 소맷부리(그 아래 맨 손목)면 꺾인 틈은 살갗 칠
    if (Math.Abs(wristFill[0] - elbowFill[0]) + Math.Abs(wristFill[1] - elbowFill[1]) + Math.Abs(wristFill[2] - elbowFill[2]) > 60) wristFill = Px((int)(axis - whw * 0.5), cuff - 14);
    double f = foreDeg * Math.PI / 180, g = bladeDeg * Math.PI / 180;
    ca = Math.Cos(f); sa = Math.Sin(f); cb = Math.Cos(g); sb = Math.Sin(g);
    ex = axis; ey = mid; wx = ex - (cuff - mid) * sa; wy = ey + (cuff - mid) * ca;
    // 넉넉한 판에 한 번 훑어 그림의 범위를 잡고, 여백 40px 밖이면 통째로 옮긴다
    int bx0 = 1 << 20, bx1 = -(1 << 20), by0 = 1 << 20, by1 = -(1 << 20);
    for (int y = -H; y < 2 * H; y += 2) for (int x = -W / 2; x < W * 3 / 2; x += 2)
      if (Sample(x + 0.5, y + 0.5) != null) { bx0 = Math.Min(bx0, x); bx1 = Math.Max(bx1, x + 1); by0 = Math.Min(by0, y); by1 = Math.Max(by1, y + 1); }
    const int m = 42; offx = 0; offy = 0;
    if (bx1 > W - 1 - m) offx = (W - 1 - m) - bx1; if (bx0 + offx < m) offx = m - bx0;
    if (by0 < m) offy = m - by0; if (by1 + offy > H - 1 - m) offy = (H - 1 - m) - by1;
    bool ok = bx0 + offx >= 40 && bx1 + offx <= W - 41 && by0 + offy >= 40 && by1 + offy <= H - 41;
    var o = new byte[st * H];
    for (int y = 0; y < H; y++) for (int x = 0; x < W; x++) {
      int r = 0, gg = 0, bl = 0;
      for (int j = 0; j < 3; j++) for (int i = 0; i < 3; i++) { var c = Sample(x - offx + (i + 0.5) / 3, y - offy + (j + 0.5) / 3) ?? bg; r += c[0]; gg += c[1]; bl += c[2]; }
      int p = y * st + x * 4; o[p] = (byte)((bl + 4) / 9); o[p + 1] = (byte)((gg + 4) / 9); o[p + 2] = (byte)((r + 4) / 9); o[p + 3] = 255;
    }
    using (var bm = new Bitmap(W, H, PixelFormat.Format32bppArgb)) {
      var d = bm.LockBits(new Rectangle(0, 0, W, H), ImageLockMode.WriteOnly, PixelFormat.Format32bppArgb); Marshal.Copy(o, 0, d.Scan0, o.Length); bm.UnlockBits(d); bm.Save(outPath, ImageFormat.Png);
    }
    int tip = hy0; while (tip < grip) { Span(tip, box[7], box[9], out a, out b); if (a >= 0) break; tip++; }
    double fist = (grip + cuff) / 2.0;
    double upLen = bottom - fist;
    double len = (bottom - mid) + Math.Sqrt((wx - ex) * (wx - ex) + (wy - ey) * (wy - ey)) + (cuff - fist);
    return string.Format("arm_len={0:0},up_arm_len={1:0},blade_len={2:0},forearm_deg={3},blade_deg={4},canvas_ok={5}|pommel={6:0},{7:0},r{8:0} shift={9},{10}",
      len, upLen, grip - tip, foreDeg, bladeDeg, ok ? 1 : 0, pcx, pcy, pr, offx, offy);
  }
}
'@
}
$box = [int[]]@($slX0, $slX1, $slY1, $cuff, $fiX0, $fiX1, $grip, $swX0, $swY0, $swX1)
if (-not [IO.Path]::IsPathRooted($Out)) { $Out = Join-Path (Get-Location).Path $Out }
[KnockMock]::NoPom = $NoPommel.IsPresent
$res = [KnockMock]::Run($Sheet, $Out, $box, $pm, $ForearmDeg, $BladeDeg)
$parts = $res.Split('|')
Write-Verbose $parts[1]
"knockmock,$Name,$($parts[0]),pommel=$(if ($NoPommel) { 'removed' } else { 'kept' })"
