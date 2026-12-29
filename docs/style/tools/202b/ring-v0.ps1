# 19: rings in pattern shots (white circles found by search), contrast only on angles whose outside lies on the figure.
$src = Get-Content "$PSScriptRoot\measure-v0.ps1" -Raw
$a = $src.IndexOf("Add-Type -ReferencedAssemblies"); $b = $src.IndexOf("`n'@", $a) + 3
Add-Type -AssemblyName System.Drawing
Invoke-Expression $src.Substring($a, $b - $a)
Add-Type -ReferencedAssemblies System.Drawing -TypeDefinition @'
using System; using System.Collections.Generic;
public static class Ring2 {
  static bool White(byte[] R, byte[] G, byte[] B, double x, double y) {
    int ix = (int)Math.Floor(x), iy = (int)Math.Floor(y); if (ix < 0 || iy < 0 || ix >= 1280 || iy >= 720) return false; int i = iy*1280+ix;
    return R[i] >= 220 && G[i] >= 220 && B[i] >= 220; }
  public static List<double[]> Find(byte[] R, byte[] G, byte[] B, double cx, double cy) {
    var res = new List<double[]>(); var cos = new double[90]; var sin = new double[90];
    for (int a = 0; a < 90; a++) { cos[a] = Math.Cos(a*Math.PI*2/90); sin[a] = Math.Sin(a*Math.PI*2/90); }
    for (int r = 24; r <= 340; r++) {
      int hit = 0, seen = 0;
      for (int a = 0; a < 90; a++) { double x = cx + r*cos[a], y = cy + r*sin[a]; if (x < 0 || y < 0 || x >= 1280 || y >= 720) continue; seen++;
        if (White(R,G,B,x,y) || White(R,G,B,cx+(r+1)*cos[a], cy+(r+1)*sin[a])) hit++; }
      if (seen >= 60 && hit >= 0.6*seen) res.Add(new double[] { r, hit/(double)seen });
    }
    return res;
  }
  public static double[] Contrast(byte[] R, byte[] G, byte[] B, bool[] fig, double cx, double cy, double r) {
    var list = new List<double>();
    for (int a = 0; a < 180; a++) { double t = a*Math.PI/90; double c = Math.Cos(t), s = Math.Sin(t);
      int ri = -1; double best = 219;
      for (double dr = -2; dr <= 2; dr += 0.5) { int x = (int)Math.Floor(cx+(r+dr)*c), y = (int)Math.Floor(cy+(r+dr)*s); if (x<0||y<0||x>=1280||y>=720) continue; int i=y*1280+x;
        double m = Math.Min(R[i], Math.Min(G[i], B[i])); if (m > best) { best = m; ri = i; } }
      if (ri < 0) continue;
      double sr=0,sg=0,sb=0; int n=0;
      for (int d = 3; d <= 8; d++) { int x = (int)Math.Floor(cx+(r+d)*c), y = (int)Math.Floor(cy+(r+d)*s); if (x<0||y<0||x>=1280||y>=720) continue; int i=y*1280+x; if (!fig[i]) continue; sr+=R[i]; sg+=G[i]; sb+=B[i]; n++; }
      if (n < 4) continue;
      double dR=(R[ri]-sr/n)/255, dG=(G[ri]-sg/n)/255, dB=(B[ri]-sb/n)/255; list.Add(Math.Sqrt(dR*dR+dG*dG+dB*dB)); }
    list.Sort(); return new double[] { list.Count > 0 ? list[list.Count/2] : -1, list.Count };
  }
}
'@
$v = "$env:TEMP\bravi-202b\v0"; $p = "$v\probe"
$meta = Get-Content "$p\meta.json" -Raw | ConvertFrom-Json
$fig = $null
foreach ($n in 'q-engage','p-engage') { foreach ($c in 'head','torso','legs','sleeve','fist') { $m = [Img]::Mask("$p\$n.$c.png"); $fig = if ($fig) { [Img]::Or($fig, $m) } else { $m } } }
foreach ($tier in 1, 5) { foreach ($f in Get-ChildItem "$v\pat-gemma-t$tier" -Filter '*-engage.png' | Sort-Object Name) {
  $im = [Img]::Load($f.FullName)
  foreach ($cell in '0_0','1_0','2_0','0_1','1_1','2_1','0_2','1_2','2_2') { $at = $meta.'idle-engage'.rings.$cell
    $hits = [Ring2]::Find($im.R, $im.G, $im.B, $at[0], $at[1])
    $group = @(); $done = @()
    foreach ($h in $hits) { if ($group.Count -and $h[0] - $group[-1][0] -gt 4) { $done += ,$group; $group = @() }; $group += ,$h }
    if ($group.Count) { $done += ,$group }
    foreach ($g in $done) { $best = $g | Sort-Object @{e={$_[1]};d=$true} | Select-Object -First 1
      $c = [Ring2]::Contrast($im.R, $im.G, $im.B, $fig, $at[0], $at[1], $best[0])
      if ($c[1] -ge 6) { "ring,t$tier,$($f.BaseName -replace 'opponent_19-',''),$cell,r=$($best[0]),hit=$('{0:0.00}' -f $best[1]),on_body_angles=$($c[1]),contrast=$('{0:0.000}' -f $c[0])" }
      else { "ring-offbody,t$tier,$($f.BaseName -replace 'opponent_19-',''),$cell,r=$($best[0])" } }
  } } }
