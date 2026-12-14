# Plan 100b (8014 colour shift; folds the two working scripts recolor-zanobi-P1b.ps1 + recolor-zanobi-arms.ps1 into one, from recolor-ugo.ps1 - name, colour table and boxes only): move the measured flat fills of Zanobi's sleeve / doublet D (parts sheet P1b: fill AB6278, shadow 904E61; arm sheet A1a: fill AB667D, shadow 935468) to the spec hex A6657C / 8C5266 (0 images). Each pixel within RGB distance 0.08 of a measured colour gets that colour's delta; everything else is left alone. Parts: only inside the torso piece box (x 107..354, y 455..911) and the arm piece box (x 831..912, y 493..854). Arms: whole sheet (G / steel / ink are far from D). The generated originals are docs/style/basis/zanobi-parts.png and zanobi-arms.png; cutparts-zanobi.psd1 / cutarms-zanobi.psd1 cut the -rc copies this writes (Sheet = accepted\zanobi-*-rc.png in the work folder). ASCII only.
param([string]$Parts = (Join-Path $PSScriptRoot '..\basis\zanobi-parts.png'), [string]$Arms = (Join-Path $PSScriptRoot '..\basis\zanobi-arms.png'), [string]$OutDir = (Join-Path $env:TEMP 'bravi-style\100b\accepted'))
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
New-Item -ItemType Directory -Force $OutDir | Out-Null
# Parts sheet P1b (two boxes, via a temp file)
$pairs = @(@('AB6278','A6657C','D fill (doublet, cloak, sleeve)'), @('904E61','8C5266','D shadow (cloak edge, sleeve)'))
$s = @(); $d = @(); foreach ($p in $pairs) { $s += Convert-HexRgb $p[0]; $d += Convert-HexRgb $p[1] }
$OutP = Join-Path $OutDir 'zanobi-parts-rc.png'; $tmp = [IO.Path]::ChangeExtension($OutP, '.tmp.png')
$c1 = [Recol]::Run($Parts, $tmp, [int[]]$s, [int[]]$d, 0.08, [int[]]@(107, 455, 354, 911))
$c2 = [Recol]::Run($tmp, $OutP, [int[]]$s, [int[]]$d, 0.08, [int[]]@(831, 493, 912, 854)); Remove-Item $tmp
for ($i = 0; $i -lt $pairs.Count; $i++) { "{0} {1} -> {2}: torso {3} px, arm {4} px" -f $pairs[$i][2], $pairs[$i][0], $pairs[$i][1], $c1[$i], $c2[$i] }
"out $OutP"
# Arm sheet A1a (whole sheet)
$pairs = @(@('AB667D','A6657C','D fill (sleeve)'), @('935468','8C5266','D shadow (sleeve)'))
$s = @(); $d = @(); foreach ($p in $pairs) { $s += Convert-HexRgb $p[0]; $d += Convert-HexRgb $p[1] }
$OutA = Join-Path $OutDir 'zanobi-arms-rc.png'
$c = [Recol]::Run($Arms, $OutA, [int[]]$s, [int[]]$d, 0.08, [int[]]@(0, 0, 1535, 1023))
for ($i = 0; $i -lt $pairs.Count; $i++) { "{0} {1} -> {2}: {3} px" -f $pairs[$i][2], $pairs[$i][0], $pairs[$i][1], $c[$i] }
"out $OutA"
