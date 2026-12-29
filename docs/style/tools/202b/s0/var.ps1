$src = [IO.File]::ReadAllText('C:\godot\bravi-arttools\docs\style\tools\202b\mStraight.ps1', [Text.Encoding]::UTF8)
# run only the library + row loop, then try rounding variants of the side fit
$head = $src.Substring(0, $src.IndexOf('if ($SelfCheck)'))
$head = $head -replace '(?m)^param\(.*$', '$Repo=''C:\godot\bravi-arttools''; $Out=''''; $Json='''''
$head = $head.Replace('  public double[] Sym(int y0,int y1){', @'
  public double Var(double S,double lo,double hi,int side,int mode){ double sx=0,sy=0,sxx=0,sxy=0; int m=0;
    int a = mode==0?(int)(lo*S):mode==1?(int)Math.Ceiling(lo*S):mode==2?(int)Math.Round(lo*S):(int)(lo*S);
    int b = mode==0?(int)(hi*S):mode==1?(int)Math.Floor(hi*S):mode==2?(int)Math.Round(hi*S):(int)Math.Ceiling(hi*S);
    for(int k=a;k<=b;k++){ int u=side*k; if(mode>=4) u = side<0? -k-1 : k; for(int y=-OY;y<0;y++){ if(A(u,y)){ sx+=k; sy+=y; sxx+=(double)k*k; sxy+=(double)k*y; m++; break; } } } return m<=2?double.NaN:Math.Atan((m*sxy-sx*sy)/(m*sxx-sx*sx))*180/Math.PI; }
  public double[] Sym(int y0,int y1){
'@)
Invoke-Expression $head
$want = @{}
foreach ($l in (Get-Content 'C:\godot\bravi-arttools\docs\style\tools\202b\work0-col.md' -Encoding UTF8)) { if ($l -match '^\| ([a-z]+) \| (\d+) \| ([-\d.]+) / ([-\d.]+) \| ([-\d.]+) / ([-\d.]+) \|') { $want[$Matches[1]] = @([double]$Matches[3],[double]$Matches[4],[double]$Matches[5],[double]$Matches[6]) } }
$res = @{}
foreach ($f in Get-ChildItem "$Repo\data\opponents\opponent_*.tres") {
  if ($f.BaseName -notmatch '^opponent_\d+$' -or $f.BaseName -eq 'opponent_19') { continue }
  $t = [IO.File]::ReadAllText($f.FullName, [Text.Encoding]::UTF8)
  $artName = [regex]::Match($t, 'res://data/opponents/([a-z_]+_art)\.tres').Groups[1].Value
  $a = Read-Art "$Repo\data\opponents\$artName.tres"
  $torso = Render @(, @{ P = $a.torso; At = @(0, 0) }); $all = Render @(@{P=$a.legs;At=@(0,0)}, @{P=$a.torso;At=@(0,0)}, @{P=$a.head;At=$a.neck})
  $S = $all.Width(-175, -120, $true); $n = $artName -replace '_art$',''
  foreach ($mode in 0..5) { $v = @($torso.Var($S,0.22,0.42,-1,$mode), $torso.Var($S,0.22,0.42,1,$mode), $torso.Var($S,0.15,0.32,-1,$mode), $torso.Var($S,0.15,0.32,1,$mode)); $e = 0; 0..3 | ForEach-Object { if ([Math]::Abs($v[$_] - $want[$n][$_]) -gt 0.1) { $e++ } }; $res[$mode] += $e }
}
"mismatched values of $($want.Count*4):"; $res.GetEnumerator() | Sort-Object Name | ForEach-Object { "mode $($_.Name): $($_.Value)" }
