# Plan 086b task 7 (from board S2): move the measured flat fills of Ugo P1b (vest V, cloak C: fill and shadow tone each) to the spec hex (0 images; the precedent is plan 084b recolor-marzia.ps1, repaint the piece only). Each pixel within RGB distance 0.08 of a measured colour gets that colour's delta; everything else (outlines, skin, hair, shirt, gourd, gaiter, bandage, glove, boots, hat, feather) is outside the radius and left alone; the recolour applies only inside the torso piece box (x 116..409, y 422..951 on the P1b sheet) because V and C exist on that piece only and the neutral hair/beard shades on the heads sit within 0.08 of the cloak grey. ASCII only.
param([string]$In = (Join-Path $PSScriptRoot '..\basis\ugo-parts.png'), [string]$Out = (Join-Path $env:TEMP 'bravi-style\086b\accepted\ugo-parts.png'))
Add-Type -AssemblyName System.Drawing
Add-Type -ReferencedAssemblies System.Drawing -TypeDefinition @'
using System; using System.Drawing; using System.Drawing.Imaging; using System.Runtime.InteropServices;
public static class Recol {
  public static int[] Run(string inp, string outp, int[] src, int[] dst, double thr, int[] box) { return Run(inp, outp, src, dst, thr, 0.105, box); }
  public static int[] Run(string inp, string outp, int[] src, int[] dst, double thr, double thr2, int[] box) {
    var bm = new Bitmap(inp); var r = new Rectangle(0,0,bm.Width,bm.Height);
    var bd = bm.LockBits(r, ImageLockMode.ReadWrite, PixelFormat.Format32bppArgb);
    int n = bm.Width*bm.Height*4; var px = new byte[n]; Marshal.Copy(bd.Scan0, px, 0, n);
    int k = src.Length/3; var cnt = new int[k];
    for (int i=0;i<n;i+=4){ int p=i/4, x=p%bm.Width, y=p/bm.Width;
      if (x<box[0]||x>box[2]||y<box[1]||y>box[3]) continue;
      int b=px[i],g=px[i+1],rr=px[i+2]; int best=-1; double bd2=thr2*thr2*65025.0;
      for(int c=0;c<k;c++){ double d=(rr-src[c*3])*(rr-src[c*3])+(g-src[c*3+1])*(g-src[c*3+1])+(b-src[c*3+2])*(b-src[c*3+2]); if(d<=bd2){bd2=d;best=c;} }
      if(best<0) continue; double dd=Math.Sqrt(bd2)/255.0; double wt=dd<=thr?1.0:(thr2-dd)/(thr2-thr); if(dd<=thr) cnt[best]++; int dr=(int)Math.Round(wt*(dst[best*3]-src[best*3])), dg=(int)Math.Round(wt*(dst[best*3+1]-src[best*3+1])), db=(int)Math.Round(wt*(dst[best*3+2]-src[best*3+2]));
      px[i+2]=(byte)Math.Max(0,Math.Min(255,rr+dr));
      px[i+1]=(byte)Math.Max(0,Math.Min(255,g+dg));
      px[i]  =(byte)Math.Max(0,Math.Min(255,b+db)); }
    Marshal.Copy(px,0,bd.Scan0,n); bm.UnlockBits(bd); bm.Save(outp, ImageFormat.Png); bm.Dispose(); return cnt; } }
'@
function Convert-HexRgb([string]$h) { @([Convert]::ToInt32($h.Substring(0,2),16), [Convert]::ToInt32($h.Substring(2,2),16), [Convert]::ToInt32($h.Substring(4,2),16)) }
$pairs = @(@('B28C6D','A6866B','V vest fill'), @('9E7A5D','8C7058','V vest shadow'), @('9CA0A3','959EA5','C cloak fill'), @('848689','7D858B','C cloak shadow'))
$s = @(); $d = @(); foreach ($p in $pairs) { $s += Convert-HexRgb $p[0]; $d += Convert-HexRgb $p[1] }
$c = [Recol]::Run($In, $Out, [int[]]$s, [int[]]$d, 0.08, [int[]]@(116, 422, 409, 951))
for ($i = 0; $i -lt $pairs.Count; $i++) { "{0} {1} -> {2}: {3} px" -f $pairs[$i][2], $pairs[$i][0], $pairs[$i][1], $c[$i] }
"out $Out"





