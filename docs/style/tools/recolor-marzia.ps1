# Plan 084b task 7 (from board S2, recolorP1a.ps1): move the measured flat fills of P1a to the spec hex (0 images; the precedent is "repaint the piece only", bible 13.8 648). Each pixel near a measured colour (RGB dist <= 0.08) gets that colour's delta; outlines, skin, scarf, blade, hat and the feather box are left alone. ASCII only.
param([string]$In = (Join-Path $PSScriptRoot '..\basis\marzia-parts.png'), [string]$Out = (Join-Path $env:TEMP 'bravi-style\084b\accepted\marzia-parts.png'))
Add-Type -AssemblyName System.Drawing
Add-Type -ReferencedAssemblies System.Drawing -TypeDefinition @'
using System; using System.Drawing; using System.Drawing.Imaging; using System.Runtime.InteropServices;
public static class Recol {
  public static int[] Run(string inp, string outp, int[] src, int[] dst, double thr, int[] skipBox) {
    var bm = new Bitmap(inp); var r = new Rectangle(0,0,bm.Width,bm.Height);
    var bd = bm.LockBits(r, ImageLockMode.ReadWrite, PixelFormat.Format32bppArgb);
    int n = bm.Width*bm.Height*4; var px = new byte[n]; Marshal.Copy(bd.Scan0, px, 0, n);
    int k = src.Length/3; var cnt = new int[k];
    for (int i=0;i<n;i+=4){ int p=i/4, x=p%bm.Width, y=p/bm.Width;
      if (x>=skipBox[0]&&x<=skipBox[2]&&y>=skipBox[1]&&y<=skipBox[3]) continue;
      int b=px[i],g=px[i+1],rr=px[i+2]; int best=-1; double bd2=thr*thr*65025.0;
      for(int c=0;c<k;c++){ double d=(rr-src[c*3])*(rr-src[c*3])+(g-src[c*3+1])*(g-src[c*3+1])+(b-src[c*3+2])*(b-src[c*3+2]); if(d<=bd2){bd2=d;best=c;} }
      if(best<0) continue; cnt[best]++;
      px[i+2]=(byte)Math.Max(0,Math.Min(255,rr+dst[best*3]-src[best*3]));
      px[i+1]=(byte)Math.Max(0,Math.Min(255,g+dst[best*3+1]-src[best*3+1]));
      px[i]  =(byte)Math.Max(0,Math.Min(255,b+dst[best*3+2]-src[best*3+2])); }
    Marshal.Copy(px,0,bd.Scan0,n); bm.UnlockBits(bd); bm.Save(outp, ImageFormat.Png); bm.Dispose(); return cnt; } }
'@
function Convert-HexRgb([string]$h) { @([Convert]::ToInt32($h.Substring(0,2),16), [Convert]::ToInt32($h.Substring(2,2),16), [Convert]::ToInt32($h.Substring(4,2),16)) }
$pairs = @(@('7F8691','6B7686','D bodice'), @('7A818D','6B7686','D skirt'), @('7B838E','6B7686','D sleeve'), @('666C75','57606E','D shadow'), @('CAB89F','C4B49A','A apron'), @('B09C81','A8987F','A shadow'), @('DCBB82','C9A86A','R fill'), @('B59258','AD8E55','R shade'))
$s = @(); $d = @(); foreach ($p in $pairs) { $s += Convert-HexRgb $p[0]; $d += Convert-HexRgb $p[1] }
$c = [Recol]::Run($In, $Out, [int[]]$s, [int[]]$d, 0.08, [int[]]@(960, 255, 1110, 330))
for ($i = 0; $i -lt $pairs.Count; $i++) { "{0} {1} -> {2}: {3} px" -f $pairs[$i][2], $pairs[$i][0], $pairs[$i][1], $c[$i] }
"out $Out"
