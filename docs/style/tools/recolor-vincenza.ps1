# Plan 114b: Vincenza's by-hand steps, in one file (form of recolor-zanobi.ps1). Two modes; the whole chain from the generated originals:
#   1. -Mode Recolor (default): basis/vincenza-parts.png (= generated P1b) -> docs/style/generated/accepted/vincenza-parts.png. Each pixel within RGB distance 0.05 of a measured flat fill gets that fill's delta (feathered to 0 at 0.08); boxes keep the vest brown (V) and the hair (W) apart (8230 spec hex).
#   2. cutparts.ps1 -Layout cutparts-vincenza.psd1 -Out <dir>   and   cutarms.ps1 -Sheet basis/vincenza-arms.png -Layout cutarms-vincenza.psd1 -Out <dir>
#   3. -Mode Finish -Dir <dir>: sword.png loses the 14 rows 400..413 of the grip (board S3: the grip centre joint 384 sits closer to the guard, rows above and below stay as cut); arm_up.png loses its top 44 rows (board S3b: the dark studded wrist band of A1b, sheet rows 546..589; the game's art tres moves the fist and sword layers up 41). arm.png (the plain arm of the game) is cut from the parts sheet by cutparts-vincenza.psd1 (the Arm row, task 7b: the sheet draws it, the earlier sketch piece is gone), Finish leaves it as cut.
param([ValidateSet('Recolor', 'Finish')][string]$Mode = 'Recolor', [string]$Parts = '', [string]$OutDir = '', [string]$Dir = '')
$ErrorActionPreference = 'Stop'
$repo = [IO.Path]::GetFullPath((Join-Path $PSScriptRoot '..\..\..')).TrimEnd('\')
Add-Type -AssemblyName System.Drawing
if (-not ('Recol' -as [type])) {
Add-Type -ReferencedAssemblies System.Drawing -TypeDefinition @'
using System; using System.Drawing; using System.Drawing.Imaging; using System.Runtime.InteropServices;
public static class Recol {
  public static int[] Run(string inp, string outp, int[] src, int[] dst, double thr, double thr2, int[] box) {
    var bm = new Bitmap(inp); var r = new Rectangle(0,0,bm.Width,bm.Height);
    var bd = bm.LockBits(r, ImageLockMode.ReadWrite, PixelFormat.Format32bppArgb);
    int n = bm.Width*bm.Height*4; var px = new byte[n]; Marshal.Copy(bd.Scan0, px, 0, n);
    int k = src.Length/3; var cnt = new int[k];
    for (int i=0;i<n;i+=4){ int p=i/4, x=p%bm.Width, y=p/bm.Width;
      if (x<box[0]||x>box[2]||y<box[1]||y>box[3]) continue;
      int b=px[i],g=px[i+1],rr=px[i+2]; int best=-1; double bd2=thr2*thr2*65025.0;
      for(int c=0;c<k;c++){ double d=(rr-src[c*3])*(rr-src[c*3])+(g-src[c*3+1])*(g-src[c*3+1])+(b-src[c*3+2])*(b-src[c*3+2]); if(d<=bd2){bd2=d;best=c;} }
      if(best<0) continue; double dd=Math.Sqrt(bd2)/255.0; double wt=dd<=thr?1.0:(thr2-dd)/(thr2-thr); if(dd<=thr) cnt[best]++;
      int dr=(int)Math.Round(wt*(dst[best*3]-src[best*3])), dg=(int)Math.Round(wt*(dst[best*3+1]-src[best*3+1])), db=(int)Math.Round(wt*(dst[best*3+2]-src[best*3+2]));
      px[i+2]=(byte)Math.Max(0,Math.Min(255,rr+dr)); px[i+1]=(byte)Math.Max(0,Math.Min(255,g+dg)); px[i]=(byte)Math.Max(0,Math.Min(255,b+db)); }
    Marshal.Copy(px,0,bd.Scan0,n); bm.UnlockBits(bd); bm.Save(outp, ImageFormat.Png); bm.Dispose(); return cnt; }
  // Finish: remove rows y0..y1 (inclusive) of a piece and write it back (same pixels above and below, no blending).
  public static void DropRows(string path, int y0, int y1) {
    var bm = new Bitmap(path); int w = bm.Width, h = bm.Height, cut = y1 - y0 + 1;
    if (y0 < 0 || y1 >= h || cut <= 0) throw new Exception("rows out of range " + y0 + ".." + y1 + " of " + h);
    var o = new Bitmap(w, h - cut, PixelFormat.Format32bppArgb);
    var sd = bm.LockBits(new Rectangle(0,0,w,h), ImageLockMode.ReadOnly, PixelFormat.Format32bppArgb);
    var od = o.LockBits(new Rectangle(0,0,w,h-cut), ImageLockMode.WriteOnly, PixelFormat.Format32bppArgb);
    var row = new byte[w*4];
    for (int y = 0, oy = 0; y < h; y++) { if (y >= y0 && y <= y1) continue;
      Marshal.Copy(new IntPtr(sd.Scan0.ToInt64() + (long)y*sd.Stride), row, 0, row.Length); Marshal.Copy(row, 0, new IntPtr(od.Scan0.ToInt64() + (long)oy*od.Stride), row.Length); oy++; }
    bm.UnlockBits(sd); o.UnlockBits(od); bm.Dispose(); var tmp = path + ".tmp"; o.Save(tmp, ImageFormat.Png); o.Dispose();
    System.IO.File.Delete(path); System.IO.File.Move(tmp, path); } }
'@
}
if ($Mode -eq 'Finish') {
  if (-not $Dir) { throw 'Finish needs -Dir (the folder cutparts.ps1 and cutarms.ps1 wrote to)' }
  [Recol]::DropRows((Join-Path $Dir 'sword.png'), 400, 413)
  [Recol]::DropRows((Join-Path $Dir 'arm_up.png'), 0, 43)
  'finish: sword rows 400..413 dropped, arm_up rows 0..43 dropped'
  return
}
function Convert-HexRgb([string]$h) { @([Convert]::ToInt32($h.Substring(0,2),16), [Convert]::ToInt32($h.Substring(2,2),16), [Convert]::ToInt32($h.Substring(4,2),16)) }
if (-not $Parts) { $Parts = Join-Path $repo 'docs\style\basis\vincenza-parts.png' }
if (-not $OutDir) { $OutDir = Join-Path $repo 'docs\style\generated\accepted' }
New-Item -ItemType Directory -Force $OutDir | Out-Null
$all = @(@('A66E50','9E6A50','D fill'), @('905E43','855640','D shadow'), @('5C6066','535A64','S fill'), @('4F5155','4A5059','S shadow'), @('C1B294','BAB294','L fill'), @('B0A183','A29A7E','L shadow'))
$vest = @(@('6A4C38','5E4636','V fill / boots'), @('5C4230','4E3A2D','V shadow / boots shadow'))
$hair = @(@('6A4C38','58432F','W hair'), @('5C4230','4A3828','W hair shadow'))
$tmp1 = Join-Path $OutDir 'p1.png'; $tmp2 = Join-Path $OutDir 'p2.png'; $Out = Join-Path $OutDir 'vincenza-parts.png'
function Pass([string]$i, [string]$o, $pairs, [int[]]$box) { $s = @(); $d = @(); foreach ($p in $pairs) { $s += Convert-HexRgb $p[0]; $d += Convert-HexRgb $p[1] }
  $c = [Recol]::Run($i, $o, [int[]]$s, [int[]]$d, 0.05, 0.08, $box); for ($k = 0; $k -lt $pairs.Count; $k++) { "{0} {1} -> {2}: {3} px" -f $pairs[$k][2], $pairs[$k][0], $pairs[$k][1], $c[$k] } }
Pass $Parts $tmp1 $all @(0, 0, 1535, 1023)
Pass $tmp1 $tmp2 $vest @(0, 420, 1535, 1023)
Pass $tmp2 $Out $hair @(0, 0, 900, 419)
Remove-Item $tmp1, $tmp2
"out $Out"
