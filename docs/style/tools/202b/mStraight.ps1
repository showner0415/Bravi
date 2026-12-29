# plan 202b work 0(4): ruler 1g (a..f) on torso + legs + head (0 deg, no arm/hand/sword/hat). 1 px = 1 rig unit. Out-of-repo measuring script.
param([string]$Repo = 'C:\godot\bravi-arttools', [string]$Out = "$env:TEMP\bravi-style\202b", [switch]$SelfCheck, [string]$Json = '')
$ErrorActionPreference = 'Stop'
$inv = [Globalization.CultureInfo]::InvariantCulture
Add-Type -AssemblyName System.Drawing
Add-Type -ReferencedAssemblies System.Drawing -TypeDefinition @'
using System; using System.Collections.Generic; using System.Drawing; using System.Drawing.Imaging; using System.Runtime.InteropServices;
public class Img {
  public int W, H, OX, OY; public byte[] P;
  public static Img From(Bitmap b, int ox, int oy) {
    var i = new Img(); i.W=b.Width; i.H=b.Height; i.OX=ox; i.OY=oy; i.P=new byte[i.W*i.H*4];
    var d=b.LockBits(new Rectangle(0,0,i.W,i.H), ImageLockMode.ReadOnly, PixelFormat.Format32bppArgb);
    for(int y=0;y<i.H;y++) Marshal.Copy(IntPtr.Add(d.Scan0,y*d.Stride), i.P, y*i.W*4, i.W*4);
    b.UnlockBits(d); return i; }
  public bool A(int ux,int uy){ int x=ux+OX,y=uy+OY; if(x<0||y<0||x>=W||y>=H) return false; return P[(y*W+x)*4+3]>=128; }
  int[] Ext(int uy){ int a=int.MaxValue,b=int.MinValue; for(int x=0;x<W;x++) if(A(x-OX,uy)){ int u=x-OX; if(u<a)a=u; if(u>b)b=u; } return a==int.MaxValue?null:new int[]{a,b}; }
  public int Width(int y0,int y1,bool max){ int r=max?0:int.MaxValue; for(int y=y0;y<=y1;y++){ var e=Ext(y); if(e==null) continue; int w=e[1]-e[0]+1; r=max?Math.Max(r,w):Math.Min(r,w);} return r==int.MaxValue?0:r; }
  public double Gap(int y0,int y1){ var l=new List<double>(); for(int y=y0;y<=y1;y++){ var e=Ext(y); if(e==null) continue; int run=0,best=0; for(int u=e[0];u<=e[1];u++){ if(!A(u,y)){run++; if(run>best)best=run;} else run=0; } l.Add(best);} if(l.Count==0) return 0; l.Sort(); return l[l.Count/2]; }
  public double Slope(double S){ double sum=0; int n=0; foreach(int side in new int[]{-1,1}){ double sx=0,sy=0,sxx=0,sxy=0; int m=0; for(int k=(int)(0.22*S);k<=(int)(0.42*S);k++){ int u=side*k; for(int y=-OY;y<0;y++){ if(A(u,y)){ sx+=k; sy+=y; sxx+=(double)k*k; sxy+=(double)k*y; m++; break; } } } if(m>2){ sum+=Math.Atan((m*sxy-sx*sy)/(m*sxx-sx*sx))*180/Math.PI; n++; } } return n==0?double.NaN:sum/n; }
  // plan 202b 1b second reading: top edge line fit per side and x range (lo..hi as fraction of S). + = falling outward
  public double SlopeSide(double S,double lo,double hi,int side){ double sx=0,sy=0,sxx=0,sxy=0; int m=0; for(int k=(int)Math.Round(lo*S);k<=(int)Math.Round(hi*S);k++){ int u=side*k; for(int y=-OY;y<0;y++){ if(A(u,y)){ sx+=k; sy+=y; sxx+=(double)k*k; sxy+=(double)k*y; m++; break; } } } return m<=2?double.NaN:Math.Atan((m*sxy-sx*sy)/(m*sxx-sx*sx))*180/Math.PI; }
  // inner .. outer range of the four values: L 0.22-0.42, R 0.22-0.42, L 0.15-0.32, R 0.15-0.32
  public double[] Four(double S){ return new double[]{ SlopeSide(S,0.22,0.42,-1), SlopeSide(S,0.22,0.42,1), SlopeSide(S,0.15,0.32,-1), SlopeSide(S,0.15,0.32,1) }; }
  public double[] Sym(int y0,int y1){ var l=new List<double>(); for(int y=y0;y<=y1;y++){ var e=Ext(y); if(e==null) continue; l.Add(Math.Abs((-e[0])-e[1])); } if(l.Count==0) return new double[]{0,0,0}; l.Sort(); return new double[]{ l[l.Count/2], l[(int)(l.Count*0.9)], l[l.Count-1]}; }
  double[] Med(int y0,int y1){ var c=new List<byte>[]{new List<byte>(),new List<byte>(),new List<byte>()}; for(int y=y0;y<y1;y++) for(int x=0;x<W;x++){ if(!A(x-OX,y)) continue; int o=((y+OY)*W+x)*4; for(int k=0;k<3;k++) c[k].Add(P[o+k]); } if(c[0].Count<50) return null; var r=new double[3]; for(int k=0;k<3;k++){ c[k].Sort(); r[2-k]=c[k][c[k].Count/2]/255.0; } return r; }
  public double[] Boot(int y0,int y1){ double best=0; int at=0,last=0; for(int y=y0;y<=y1;y++){ var a=Med(y-20,y); var b=Med(y,y+20); if(a==null||b==null) continue; double d=Math.Sqrt(Math.Pow(a[0]-b[0],2)+Math.Pow(a[1]-b[1],2)+Math.Pow(a[2]-b[2],2)); if(d>best+1e-9){best=d;at=y;last=y;} else if(d>best-1e-9){last=y;} } return new double[]{best,(at+last)/2}; }
  public string Colors(int n){ var h=new Dictionary<int,int>(); int tot=0; for(int i=0;i<P.Length;i+=4){ if(P[i+3]<250) continue; tot++; int key=(P[i+2]<<16)|(P[i+1]<<8)|P[i]; int v; h.TryGetValue(key,out v); h[key]=v+1; } var l=new List<KeyValuePair<int,int>>(h); l.Sort((a,b)=>b.Value-a.Value); var res=new List<string>(); var seen=new List<int>(); foreach(var kv in l){ int c=kv.Key; int r=c>>16,g=(c>>8)&255,b=c&255; if(0.2126*r+0.7152*g+0.0722*b < 0.22*255) continue; bool dup=false; foreach(int s in seen){ if(Math.Abs((s>>16)-r)+Math.Abs(((s>>8)&255)-g)+Math.Abs((s&255)-b)<24){dup=true;break;} } if(dup) continue; seen.Add(c); int cnt=0; foreach(var k2 in l){ int d=k2.Key; if(Math.Abs((d>>16)-r)+Math.Abs(((d>>8)&255)-g)+Math.Abs((d&255)-b)<18) cnt+=k2.Value; } res.Add(String.Format("#{0:X6} {1}%",c,(int)Math.Round(100.0*cnt/tot))); if(res.Count>=n) break; } return String.Join(" / ",res.ToArray()); }
  // tag: largest connected component close to one of the given colours, divided by opaque pixels
  public double[] Tag(int[] cols, double tol){ var m=new bool[W*H]; int opaque=0; for(int p=0;p<W*H;p++){ int o=p*4; if(P[o+3]<128) continue; opaque++; foreach(int c in cols){ double dr=(P[o+2]-(c>>16))/255.0, dg=(P[o+1]-((c>>8)&255))/255.0, db=(P[o]-(c&255))/255.0; if(Math.Sqrt(dr*dr+dg*dg+db*db)<=tol){m[p]=true;break;} } } int best=0,bx0=0,by0=0,bx1=0,by1=0; var st=new Stack<int>(); for(int p=0;p<W*H;p++){ if(!m[p]) continue; int n=0,x0=W,y0=H,x1=0,y1=0; st.Push(p); m[p]=false; while(st.Count>0){ int q=st.Pop(); n++; int x=q%W,y=q/W; if(x<x0)x0=x; if(x>x1)x1=x; if(y<y0)y0=y; if(y>y1)y1=y; if(x>0&&m[q-1]){m[q-1]=false;st.Push(q-1);} if(x<W-1&&m[q+1]){m[q+1]=false;st.Push(q+1);} if(y>0&&m[q-W]){m[q-W]=false;st.Push(q-W);} if(y<H-1&&m[q+W]){m[q+W]=false;st.Push(q+W);} } if(n>best){best=n;bx0=x0;by0=y0;bx1=x1;by1=y1;} } return new double[]{best,opaque,bx1-bx0+1,by1-by0+1,bx0,by0}; }
  public List<double[]> Points(){ var l=new List<double[]>(); for(int y=0;y<H;y++) for(int x=0;x<W;x++) if(P[(y*W+x)*4+3]>=128) l.Add(new double[]{x-OX+0.5,y-OY+0.5}); return l; }
}
public static class Sw {
  // straight sword: axis (ax,ay)->(tx,ty); guard = widest cross-section between -60 and +120 units from the grip joint
  public static double[] Straight(List<double[]> p, double ax,double ay,double tx,double ty){ double dx=tx-ax,dy=ty-ay,len=Math.Sqrt(dx*dx+dy*dy); dx/=len; dy/=len; var lo=new Dictionary<int,double>(); var hi=new Dictionary<int,double>(); foreach(var q in p){ double t=(q[0]-ax)*dx+(q[1]-ay)*dy, s=-(q[0]-ax)*dy+(q[1]-ay)*dx; if(t>len-30) continue; int b=(int)Math.Floor(t/2); if(!lo.ContainsKey(b)){lo[b]=s;hi[b]=s;} else { if(s<lo[b])lo[b]=s; if(s>hi[b])hi[b]=s; } } double w=0; int at=0; foreach(var k in lo.Keys){ if(hi[k]-lo[k]>w){w=hi[k]-lo[k];at=k;} } return new double[]{ len-(at*2+1), w+1 }; }
  // foreshortened sword: guard piece centroid + principal major extent; blade = centroid -> tip
  public static double[] Short(List<double[]> g, double tx,double ty){ double cx=0,cy=0; foreach(var q in g){cx+=q[0];cy+=q[1];} cx/=g.Count; cy/=g.Count; double best=0; for(int a=0;a<180;a+=2){ double c=Math.Cos(a*Math.PI/180),s=Math.Sin(a*Math.PI/180),mn=1e9,mx=-1e9; foreach(var q in g){ double t=(q[0]-cx)*c+(q[1]-cy)*s; if(t<mn)mn=t; if(t>mx)mx=t; } if(mx-mn>best)best=mx-mn; } return new double[]{ Math.Sqrt((tx-cx)*(tx-cx)+(ty-cy)*(ty-cy)), best }; }
}
'@

function V2([string]$s) { $m = [regex]::Match($s, 'Vector2i?\(([^,]+),\s*([^)]+)\)'); ,@([double]::Parse($m.Groups[1].Value.Trim(), $inv), [double]::Parse($m.Groups[2].Value.Trim(), $inv)) }
function Read-Art([string]$path) {
  $ext = @{}; $sub = @{}; $cur = $null
  foreach ($line in [IO.File]::ReadAllLines($path)) {
    if ($line -match '^\[ext_resource .*path="res://([^"]+)".* id="([^"]+)"') { $ext[$Matches[2]] = $Matches[1]; continue }
    if ($line -match '^\[sub_resource .*id="([^"]+)"') { $cur = @{}; $sub[$Matches[1]] = $cur; continue }
    if ($line -match '^\[resource\]') { $cur = @{}; $sub['_res'] = $cur; continue }
    if ($cur -ne $null -and $line -match '^(\w+) = (.*)$') { $cur[$Matches[1]] = $Matches[2] }
  }
  $res = $sub['_res']
  $get = { param($id) $s = $sub[$id]; if (-not $s) { return $null }
    $tex = [regex]::Match($s['texture'], '"([^"]+)"').Groups[1].Value
    $j = @(0, 0); if ($s['joint']) { $j = V2 $s['joint'] }
    $u = @(1, 1); if ($s['units_per_px']) { $u = V2 $s['units_per_px'] }
    $t = $null; if ($s['tip']) { $t = V2 $s['tip'] }
    @{ File = (Join-Path $Repo $ext[$tex]); J = $j; U = $u; T = $t } }.GetNewClosure()
  $art = @{ sub = $sub; get = $get }
  foreach ($k in 'legs', 'torso', 'head', 'hat', 'sword') { if ($res[$k]) { $id = [regex]::Match($res[$k], '"([^"]+)"').Groups[1].Value; $art[$k] = & $get $id } }
  $art.neck = @(0, -200); if ($res['neck']) { $art.neck = V2 $res['neck'] }
  $art.hat_at = @(0, -104); if ($res['hat_at']) { $art.hat_at = V2 $res['hat_at'] }
  return $art
}
function Render($layers, [int]$w = 900, [int]$h = 1100, [int]$ox = 450, [int]$oy = 750) {
  $bmp = New-Object Drawing.Bitmap($w, $h, [Drawing.Imaging.PixelFormat]::Format32bppArgb)
  $g = [Drawing.Graphics]::FromImage($bmp); $g.InterpolationMode = 'HighQualityBilinear'; $g.PixelOffsetMode = 'HighQuality'
  foreach ($l in $layers) {
    $p = $l.P; $src = New-Object Drawing.Bitmap($p.File)
    $rx = [single]($ox + $l.At[0] - $p.J[0] * $p.U[0]); $ry = [single]($oy + $l.At[1] - $p.J[1] * $p.U[1])
    $g.DrawImage($src, (New-Object Drawing.RectangleF($rx, $ry, [single]($src.Width * $p.U[0]), [single]($src.Height * $p.U[1]))))
    $src.Dispose()
  }
  $g.Dispose(); $img = [Img]::From($bmp, $ox, $oy); $bmp.Dispose(); return $img
}
function Native([string]$file) { $b = New-Object Drawing.Bitmap($file); $i = [Img]::From($b, 0, 0); $b.Dispose(); return $i }
function F($v, $d = 1) { ([double]$v).ToString("F$d", $inv) }
function Measure-Body($all, $torso, $legs, [double]$foot) {
  $S = $all.Width(-175, -120, $true); $W = $all.Width(-80, -20, $false); $H = $all.Width(5, 40, $true)
  $gap = $all.Gap(105, 125); $Fw = $legs.Width([int]($foot - 20), [int]$foot, $true)
  $boot = $legs.Boot(110, 145); $sym = $torso.Sym(-175, 20); $ang = $torso.Slope($S); $four = $torso.Four($S)
  # 1d': gap between the legs 10..30 rows below the boot top
  $gap2 = $all.Gap([int]($boot[1] + 10), [int]($boot[1] + 30))
  @{ Four = $four; Gap2 = $gap2; S = $S; A = $ang; W = $W; H = $H; WS = $W / $S; HS = $H / $S; Gap = $gap; FS = $Fw / $S; Boot = $boot[0]; BootY = $boot[1]; Sym = $sym }
}

if ($SelfCheck) {
  # synthetic: torso trapezoid top slope 10 deg width 120; legs two 30-wide bars with 20 gap, colour change at y=125
  $b = New-Object Drawing.Bitmap(900, 1100); $g = [Drawing.Graphics]::FromImage($b)
  $dy = [single](60 * [Math]::Tan(10 * [Math]::PI / 180))
  $pts = [Drawing.PointF[]]@((New-Object Drawing.PointF(390, (750 - 180 + $dy))), (New-Object Drawing.PointF(450, (750 - 180))), (New-Object Drawing.PointF(510, (750 - 180 + $dy))), (New-Object Drawing.PointF(510, 760)), (New-Object Drawing.PointF(390, 760)))
  $br = New-Object Drawing.SolidBrush([Drawing.Color]::FromArgb(255, 150, 100, 80)); $g.FillPolygon($br, $pts); $g.Dispose(); $torso = [Img]::From($b, 450, 750)
  $b2 = New-Object Drawing.Bitmap(900, 1100); $g = [Drawing.Graphics]::FromImage($b2)
  foreach ($x in 410, 460) { $g.FillRectangle((New-Object Drawing.SolidBrush([Drawing.Color]::FromArgb(255, 106, 102, 112))), $x, 750, 30, 125); $g.FillRectangle((New-Object Drawing.SolidBrush([Drawing.Color]::FromArgb(255, 90, 70, 54))), $x, 875, 30, 91) }
  $g.Dispose(); $legs = [Img]::From($b2, 450, 750)
  $g = [Drawing.Graphics]::FromImage($b); $g.DrawImage($b2, 0, 0); $g.Dispose(); $all = [Img]::From($b, 450, 750)
  $m = Measure-Body $all $torso $legs 216
  "selfcheck: S=$($m.S) (want 120) angle=$(F $m.A 2) (want 10) W=$($m.W) (120) H=$($m.H) (120) gap=$($m.Gap) (20) F/S=$(F $m.FS 3) (0.667) boot=$(F $m.Boot 3)@$($m.BootY) (want @125) sym=$($m.Sym -join ',') (0..1)"
  # alpha-only symmetry: recolour half of the torso, result must not change
  $g = [Drawing.Graphics]::FromImage($b); $g.FillRectangle((New-Object Drawing.SolidBrush([Drawing.Color]::FromArgb(255, 230, 220, 180))), 452, 620, 30, 40); $g.Dispose()
  "selfcheck: sym after recolour inside silhouette = $(([Img]::From($b,450,750).Sym(-175,20)) -join ',') (alpha only)"
  return
}

function Read-ArtJson([string]$path) {
  $j = [IO.File]::ReadAllText($path, [Text.Encoding]::UTF8) | ConvertFrom-Json
  $art = @{ neck = @($j.neck); hat_at = @($j.hat_at) }
  foreach ($k in 'legs', 'torso', 'head', 'hat') { $p = $j.parts.$k; $art[$k] = @{ File = $p.file; J = @($p.joint); U = @($p.upp) } }
  return $art
}
if ($Json) {
  $a = Read-ArtJson $Json
  $all = Render @(@{ P = $a.legs; At = @(0, 0) }, @{ P = $a.torso; At = @(0, 0) }, @{ P = $a.head; At = $a.neck })
  $torso = Render @(, @{ P = $a.torso; At = @(0, 0) }); $legs = Render @(, @{ P = $a.legs; At = @(0, 0) })
  $lh = New-Object Drawing.Bitmap($a.legs.File); $foot = ($lh.Height - $a.legs.J[1]) * $a.legs.U[1]; $lh.Dispose()
  $m = Measure-Body $all $torso $legs $foot
  $top = -$a.neck[1] + $a.head.J[1] * $a.head.U[1]; $mid = $top - $a.head.J[1] * $a.head.U[1] / 2; $hat = -$a.neck[1] - $a.hat_at[1] + $a.hat.J[1] * $a.hat.U[1]
  "S=$($m.S) W=$($m.W) H=$($m.H) W/S=$(F $m.WS 3) H/S=$(F $m.HS 3) slopes(L22,R22,L15,R15)=$(($m.Four | ForEach-Object { F $_ 1 }) -join ',') slopeMean=$(F (($m.Four | Measure-Object -Average).Average) 2) gap=$($m.Gap) gap2=$($m.Gap2) F/S=$(F $m.FS 3) boot=$(F $m.Boot 3)@$($m.BootY) sym=$(($m.Sym | ForEach-Object { F $_ 0 }) -join '/') neck=$($a.neck[1]) top=$(F $top 2) foot=$(F $foot 2) height=$(F ($top + $foot) 2) headMid=$(F $mid 2) hatTop=$(F $hat 2)"
  return
}
$rows = @()
foreach ($f in Get-ChildItem "$Repo\data\opponents\opponent_*.tres" | Sort-Object Name) {
  if ($f.BaseName -notmatch '^opponent_\d+$' -or $f.BaseName -eq 'opponent_19') { continue }
  $t = [IO.File]::ReadAllText($f.FullName, [Text.Encoding]::UTF8)
  $artName = [regex]::Match($t, 'res://data/opponents/([a-z_]+_art)\.tres').Groups[1].Value
  $a = Read-Art "$Repo\data\opponents\$artName.tres"
  $legsL = @{ P = $a.legs; At = @(0, 0) }; $torsoL = @{ P = $a.torso; At = @(0, 0) }; $headL = @{ P = $a.head; At = $a.neck }
  $all = Render @($legsL, $torsoL, $headL); $torso = Render @(, $torsoL); $legs = Render @(, $legsL)
  $lh = (New-Object Drawing.Bitmap($a.legs.File)); $foot = ($lh.Height - $a.legs.J[1]) * $a.legs.U[1]; $lh.Dispose()
  $m = Measure-Body $all $torso $legs $foot
  $top = -$a.neck[1] + $a.head.J[1] * $a.head.U[1]
  $mid = $top - $a.head.J[1] * $a.head.U[1] / 2
  $hatTop = $null; if ($a.hat) { $hatTop = -$a.neck[1] - $a.hat_at[1] + $a.hat.J[1] * $a.hat.U[1] }
  $m.Id = $f.BaseName.Substring(9); $m.Art = $artName -replace '_art$', ''; $m.Neck = $a.neck[1]; $m.Top = $top; $m.Foot = $foot; $m.Mid = $mid; $m.Hat = $hatTop; $m.Height = $top + $foot
  $m.TorsoCol = (Native $a.torso.File).Colors(2); $m.LegsCol = (Native $a.legs.File).Colors(2)
  $rows += , $m
}
$md = @('# 202b 작업 0 (4) 열의 표', '', '자: `mStraight.ps1`(이 폴더 — 114b 스크립트가 이 컴퓨터에 없어 새로 씀). 1px = 리그 1단위, 몸통 + 다리 + 머리(0도, 팔·손·칼·모자 없음), 알파 >= 128. 빌린 몸의 젬마는 뺐다.', '')
$md += '## 자 ①ᵍ ⓐ~ⓕ'; $md += ''
$md += '| 열 | 그림 | ⓐS | ⓑ어깨각 | W | ⓒW/S | H | ⓒH/S | ⓓ틈 | ⓓF/S | ⓔ장화선 RGB@y | ⓕ대칭(가운데/90%/최대) | ⓑ<=12 | ⓒ | ⓓ | ⓔ | 넘은 수(ⓑ~ⓔ) |'
$md += '|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|'
$women = 'serafina', 'beatrice', 'marzia', 'diamante'
$minA = ($rows | Where-Object { $women -contains $_.Art } | ForEach-Object { $_.A } | Measure-Object -Minimum).Minimum
$limA = 12.0
foreach ($m in $rows) {
  $b = $m.A -le $limA; $c = ($m.WS -ge 0.86) -and ($m.HS -ge 0.85) -and ($m.HS -le 1.02); $d = ($m.Gap -ge 10) -and ($m.FS -ge 0.80) -and ($m.FS -le 1.05); $e = ($m.Boot -ge 0.12)
  $n = @($b, $c, $d, $e | Where-Object { $_ }).Count
  $y = { param($x) if ($x) { 'O' } else { '-' } }
  $md += "| $($m.Id) | $($m.Art) | $($m.S) | $(F $m.A) | $($m.W) | $(F $m.WS 2) | $($m.H) | $(F $m.HS 2) | $($m.Gap) | $(F $m.FS 2) | $(F $m.Boot 3)@$($m.BootY) | $(($m.Sym | ForEach-Object { F $_ 0 }) -join '/') | $(& $y $b) | $(& $y $c) | $(& $y $d) | $(& $y $e) | $n |"
}
$md += ''; $md += '## 어깨 윗변 각 — 둘째 읽기(좌우 따로, 두 x 구간). + 가 처짐'; $md += ''; $md += '| 그림 | S | 0.22~0.42S 왼 / 오른 | 0.15~0.32S 왼 / 오른 | ⓓ''(장화 윗선 아래 10~30) |'; $md += '|---|---|---|---|---|'
function N($v) { ([Math]::Round([double]$v, 1)).ToString($inv) }
foreach ($m in $rows) { $md += "| $($m.Art) | $($m.S) | $(N $m.Four[0]) / $(N $m.Four[1]) | $(N $m.Four[2]) / $(N $m.Four[3]) | $($m.Gap2) |" }
$md += ''; $md += "ⓑ 표의 O는 <= 12만 본 것. 계획의 둘째 조건(열 여자 넷의 가장 작은 값 이하)은 여자 넷의 최소가 $(F $minA)(어깨 끝이 목 옆보다 높음)이라 그대로 대면 어느 곧은 어깨도 넘지 못한다. 각 정의: 몸통 조각만, |x| = 0.22S~0.42S의 열마다 맨 윗 칠에 직선 맞춤, 좌우 평균, +가 처짐."
$ws = $rows | Where-Object { $women -contains $_.Art }
$sv = @($ws | ForEach-Object { $_.S } | Sort-Object)
$md += "여자 넷(세라피나·베아트리체·마르치아·디아만테) S / 각: $((($ws | ForEach-Object { "$($_.Art) $($_.S) / $(F $_.A)" }) -join ', ')). S 띠: 최소-4 = $($sv[0]-4) 이상, 가운데 값 = $(F (($sv[1]+$sv[2])/2)) 이하."
$md += ''; $md += '## 몸의 값'; $md += ''; $md += '| 열 | 그림 | neck.y | 꼭대기 | 발끝 | 키 | 모자 쓴 꼭대기 | 머리 가운데 |'; $md += '|---|---|---|---|---|---|---|---|'
foreach ($m in $rows) { $ht = '-'; if ($m.Hat -ne $null) { $ht = F $m.Hat }; $md += "| $($m.Id) | $($m.Art) | $(F $m.Neck) | $(F $m.Top) | $(F $m.Foot) | $(F $m.Height) | $ht | $(F $m.Mid) |" }
$hum = @($rows | Where-Object { $_.Art -ne 'boar' })
$lowMid = $hum | Sort-Object { $_.Mid } | Select-Object -First 1
$md += ''; $md += "머리 가운데의 바닥(사람 $($hum.Count)): $(F $lowMid.Mid) ($($lowMid.Art))."
$md += ''; $md += '## 큰 면의 색 (조각 PNG에서 잰 가장 많은 두 칠, 선 색 Y<0.22 제외)'; $md += ''; $md += '| 그림 | 몸통 | 다리 |'; $md += '|---|---|---|'
foreach ($m in $rows) { $md += "| $($m.Art) | $($m.TorsoCol) | $($m.LegsCol) |" }

# swords of the borrowed body (V0 = serafina)
$a = Read-Art "$Repo\data\opponents\serafina_art.tres"
$md += ''; $md += '## 세라피나(V0) 칼: 날 길이(리그 단위)와 날밑 ÷ 날'; $md += ''; $md += '| 조각 | 날 | 날밑 긴 축 | 비 |'; $md += '|---|---|---|---|'
function Pts($p) { (Render @(, @{ P = $p; At = @(0, 0) }) 2000 2000 1000 1000).Points() }
function U($p, $xy) { , @((($xy[0] - $p.J[0]) * $p.U[0]), (($xy[1] - $p.J[1]) * $p.U[1])) }
foreach ($pair in @(@('sword.png', $a.sword), @('arm_up_sword', (& $a.get 'layer_up_sword')), @('knocked_sword', (& $a.get 'layer_knocked_sword')))) {
  $p = $pair[1]; $tip = U $p $p.T
  if ($pair[0] -eq 'knocked_sword') { $md += "| $($pair[0]) | $(F ([Math]::Sqrt($tip[0]*$tip[0]+$tip[1]*$tip[1]))) (관절→끝, tip 값이 30도 돌린 조각 밖 좌표라 참고) | - | - |"; continue }
  $r = [Sw]::Straight((Pts $p), 0, 0, $tip[0], $tip[1]); $md += "| $($pair[0]) | $(F $r[0]) | $(F $r[1]) | $(F ($r[1]/$r[0]) 3) |"
}
foreach ($trio in @(@('arm_thrust(대찌르기)', 'layer_thrust_sword', 'layer_thrust_blade'), @('arm_aim(대기)', 'layer_aim_sword', 'layer_aim_blade'))) {
  $g = & $a.get $trio[1]; $bl = & $a.get $trio[2]; $tip = U $bl $bl.T
  $r = [Sw]::Short((Pts $g), $tip[0], $tip[1]); $md += "| $($trio[0]) | $(F $r[0]) (날밑 조각 무게중심→끝) | $(F $r[1]) | $(F ($r[1]/$r[0]) 3) |"
}

# diamante tag ratio
$d = Native "$Repo\assets\art\opponents\diamante\torso.png"
foreach ($tol in 0.03, 0.05, 0.07) {
  $r = $d.Tag([int[]]@(0x7E8288, 0x6A6E74), $tol)
  $md += ''; $md += "디아만테 표찰(tol $tol): 칠 $($r[0])px / 몸통 칠 $($r[1])px = $(F (100*$r[0]/$r[1]) 3)% ; 상자 $($r[2])x$($r[3]) @($($r[4]),$($r[5])) ; x0.6 = $(F (60*$r[0]/$r[1]) 3)%"
}
$b = New-Object Drawing.Bitmap("$Repo\assets\art\opponents\serafina\torso.png")
$md += ''; $md += "세라피나 몸통 점(= 몸통 조각 상자 가운데, 간격 셋 공통): torso.png $($b.Width)x$($b.Height) → ($($b.Width/2), $($b.Height/2)) px ; 관절에서 리그 단위 ($(F (($b.Width/2-$a.torso.J[0])*$a.torso.U[0])), $(F (($b.Height/2-$a.torso.J[1])*$a.torso.U[1])))"
$b.Dispose()
[IO.File]::WriteAllLines("$Out\work0-col.md", [string[]]$md, (New-Object Text.UTF8Encoding($false)))
$md
