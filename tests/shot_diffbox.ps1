param(
  [string]$Before = '',
  [string]$After = '',
  [string]$Allow = '',
  [string]$AllowFile = '',
  [string]$Out = '',
  [string]$SelfTest = ''
)
# Plan 067 decision 1714: compares the UI shots of two folders pixel by pixel (no Godot). For every PNG name found in both folders it prints
#   same,<name>                                     nothing changed
#   diffbox,<name>,<changed px>,<x0>,<y0>,<x1>,<y1> the box of all changed pixels (a reference only)
#   outside,<name>,<n>                              changed pixels outside the union of the allowed rectangles of that name (expected 0)
# and only,before,<name> / only,after,<name> for a shot found in one folder only, size,<name>,... when the sizes differ (every pixel counts as changed).
# -Allow "x,y,w,h;x,y,w,h" applies to every shot. -AllowFile lines: <name or prefix*>,x,y,w,h;x,y,w,h (a line starting with # is a comment). All matching
# lines of a name are united. A pixel is changed when any of its R, G, B, A bytes differ. The last line is summary,<n same>,<n changed>,<n outside nonzero>,<n only>.
# -Out <csv> also writes every line. -SelfTest <folder>: (a) the folder against itself is all same, (b) a copy of the first shot with one pixel changed gives that
# pixel as the box, outside 1 without an allowance and outside 0 with the pixel inside an allowed rectangle. Prints SELFTEST PASS or FAIL. ASCII only.
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Drawing
if (-not ('ShotDiffBox' -as [type])) {
Add-Type -ReferencedAssemblies System.Drawing -TypeDefinition @'
using System; using System.Drawing; using System.Drawing.Imaging; using System.Collections.Generic; using System.Runtime.InteropServices;
public static class ShotDiffBox {
  static byte[] Load(string p, out int w, out int h) {
    var b0 = new Bitmap(p); w = b0.Width; h = b0.Height; var b = new Bitmap(w, h, PixelFormat.Format32bppArgb);
    using (var g = Graphics.FromImage(b)) { g.CompositingMode = System.Drawing.Drawing2D.CompositingMode.SourceCopy; g.DrawImage(b0, 0, 0, w, h); }
    b0.Dispose(); var d = b.LockBits(new Rectangle(0, 0, w, h), ImageLockMode.ReadOnly, PixelFormat.Format32bppArgb);
    var px = new byte[d.Stride * h]; Marshal.Copy(d.Scan0, px, 0, px.Length); b.UnlockBits(d); b.Dispose(); return px; }
  // returns { sizeDiffers, changed, x0, y0, x1, y1, outside }
  public static long[] Compare(string a, string b, List<int[]> allow) {
    int wa, ha, wb, hb; var pa = Load(a, out wa, out ha); var pb = Load(b, out wb, out hb);
    if (wa != wb || ha != hb) return new long[] { 1, (long)Math.Max(wa, wb) * Math.Max(ha, hb), 0, 0, Math.Max(wa, wb) - 1, Math.Max(ha, hb) - 1, (long)Math.Max(wa, wb) * Math.Max(ha, hb) };
    long n = 0, outside = 0; int x0 = wa, y0 = ha, x1 = -1, y1 = -1; int stride = wa * 4;
    for (int y = 0; y < ha; y++) for (int x = 0; x < wa; x++) { int i = y * stride + x * 4;
      if (pa[i] == pb[i] && pa[i + 1] == pb[i + 1] && pa[i + 2] == pb[i + 2] && pa[i + 3] == pb[i + 3]) continue;
      n++; if (x < x0) x0 = x; if (x > x1) x1 = x; if (y < y0) y0 = y; if (y > y1) y1 = y;
      bool inside = false; foreach (var r in allow) if (x >= r[0] && y >= r[1] && x < r[0] + r[2] && y < r[1] + r[3]) { inside = true; break; }
      if (!inside) outside++; }
    return new long[] { 0, n, x0, y0, x1, y1, outside }; }
  public static void SetPixel(string src, string dst, int x, int y, int delta) {
    var b0 = new Bitmap(src); var b = new Bitmap(b0.Width, b0.Height, PixelFormat.Format32bppArgb);
    using (var g = Graphics.FromImage(b)) { g.CompositingMode = System.Drawing.Drawing2D.CompositingMode.SourceCopy; g.DrawImage(b0, 0, 0, b0.Width, b0.Height); } b0.Dispose();
    Color c = b.GetPixel(x, y); b.SetPixel(x, y, Color.FromArgb(c.A, (c.R + delta) % 256, c.G, c.B)); b.Save(dst, ImageFormat.Png); b.Dispose(); }
  public static int[] FindOpaque(string src) { using (var b = new Bitmap(src)) { for (int y = b.Height / 2; y < b.Height; y++) for (int x = b.Width / 2; x < b.Width; x++) if (b.GetPixel(x, y).A == 255) return new[] { x, y }; return new[] { 0, 0 }; } }
  public static string Size(string p) { using (var b = new Bitmap(p)) return b.Width + "x" + b.Height; }
}
'@
}
function ConvertTo-Rects([string]$s) {
  $l = New-Object 'System.Collections.Generic.List[int[]]'
  foreach ($t in ($s -split ';')) { $t = $t.Trim(); if ($t -eq '') { continue }; $v = @($t.Split(',') | ForEach-Object { [int]$_.Trim() }); if ($v.Count -ne 4) { throw "bad rectangle '$t' (x,y,w,h)" }; $l.Add([int[]]$v) }
  , $l }
function Read-AllowFile([string]$path) {
  $rules = New-Object System.Collections.ArrayList
  foreach ($line in (Get-Content -LiteralPath $path)) {
    $t = $line.Trim(); if ($t -eq '' -or $t.StartsWith('#')) { continue }
    $i = $t.IndexOf(','); if ($i -lt 1) { throw "bad allow line '$t'" }
    [void]$rules.Add([pscustomobject]@{ pattern = $t.Substring(0, $i).Trim(); rects = (ConvertTo-Rects $t.Substring($i + 1)) }) }
  , $rules }
function Test-Name([string]$pattern, [string]$name) { if ($pattern.EndsWith('*')) { $name.StartsWith($pattern.Substring(0, $pattern.Length - 1), [StringComparison]::Ordinal) } else { $name -ceq $pattern } }
function Invoke-Diff([string]$before, [string]$after, [string]$allowText, $rules) {
  $names = @{}
  Get-ChildItem -LiteralPath $before -Filter '*.png' | ForEach-Object { $names[$_.BaseName] = 1 }
  Get-ChildItem -LiteralPath $after -Filter '*.png' | ForEach-Object { if ($names.ContainsKey($_.BaseName)) { $names[$_.BaseName] = 3 } else { $names[$_.BaseName] = 2 } }
  $gAllow = ConvertTo-Rects $allowText
  $lines = New-Object System.Collections.ArrayList; $same = 0; $changed = 0; $outNz = 0; $only = 0
  foreach ($name in ($names.Keys | Sort-Object)) {
    $kind = $names[$name]
    if ($kind -eq 1) { [void]$lines.Add("only,before,$name"); $only++; continue }
    if ($kind -eq 2) { [void]$lines.Add("only,after,$name"); $only++; continue }
    $allow = New-Object 'System.Collections.Generic.List[int[]]'; foreach ($r in $gAllow) { $allow.Add($r) }
    foreach ($rule in $rules) { if (Test-Name $rule.pattern $name) { foreach ($r in $rule.rects) { $allow.Add($r) } } }
    $r = [ShotDiffBox]::Compare((Join-Path $before "$name.png"), (Join-Path $after "$name.png"), $allow)
    if ($r[0] -eq 1) { [void]$lines.Add("size,$name,$([ShotDiffBox]::Size((Join-Path $before "$name.png"))),$([ShotDiffBox]::Size((Join-Path $after "$name.png")))") }
    if ($r[1] -eq 0) { [void]$lines.Add("same,$name"); $same++ }
    else { [void]$lines.Add(("diffbox,{0},{1},{2},{3},{4},{5}" -f $name, $r[1], $r[2], $r[3], $r[4], $r[5])); [void]$lines.Add("outside,$name,$($r[6])"); $changed++; if ($r[6] -ne 0) { $outNz++ } }
  }
  [void]$lines.Add("summary,$same,$changed,$outNz,$only")
  , $lines }

if ($SelfTest) {
  $dir = (Resolve-Path -LiteralPath $SelfTest).Path
  $first = Get-ChildItem -LiteralPath $dir -Filter '*.png' | Sort-Object Name | Select-Object -First 1
  if (-not $first) { 'SELFTEST FAIL no png in the folder'; exit 1 }
  $tmp = Join-Path ([IO.Path]::GetTempPath()) ('shot-diffbox-self-' + [Guid]::NewGuid().ToString('N')); New-Item -ItemType Directory -Path $tmp | Out-Null
  try {
    $a = Invoke-Diff $dir $dir '' (New-Object System.Collections.ArrayList)
    $sumA = ($a[$a.Count - 1] -split ','); $okA = ([int]$sumA[2] -eq 0) -and ([int]$sumA[1] -gt 0)
    "selftest,a,same {0} changed {1} (all same expected)" -f $sumA[1], $sumA[2]
    $tmpA = Join-Path $tmp 'a'; $tmpB = Join-Path $tmp 'b'; New-Item -ItemType Directory -Path $tmpA, $tmpB | Out-Null
    $xy = [ShotDiffBox]::FindOpaque($first.FullName); $px = $xy[0]; $py = $xy[1]; [ShotDiffBox]::SetPixel($first.FullName, (Join-Path $tmpA $first.Name), $px, $py, 0); [ShotDiffBox]::SetPixel($first.FullName, (Join-Path $tmpB $first.Name), $px, $py, 100)
    $nm = $first.BaseName; $dir = $tmpA; $tmp = $tmpB
    $b0 = Invoke-Diff $dir $tmp '' (New-Object System.Collections.ArrayList)
    $d0 = @($b0 | Where-Object { $_ -like "diffbox,$nm,*" })[0]; $o0 = @($b0 | Where-Object { $_ -like "outside,$nm,*" })[0]
    $b1 = Invoke-Diff $dir $tmp "$($px - 1),$($py - 1),3,3" (New-Object System.Collections.ArrayList)
    $o1 = @($b1 | Where-Object { $_ -like "outside,$nm,*" })[0]
    "selftest,b,$d0 | $o0 | with the pixel allowed: $o1"
    $okB = ($d0 -eq "diffbox,$nm,1,$px,$py,$px,$py") -and ($o0 -eq "outside,$nm,1") -and ($o1 -eq "outside,$nm,0")
    if ($okA -and $okB) { 'SELFTEST PASS' } else { 'SELFTEST FAIL'; exit 1 }
  } finally { Remove-Item -Recurse -Force (Split-Path $tmpA -Parent) }
  exit 0
}
if (-not $Before -or -not $After) { throw '-Before and -After are required (or -SelfTest <folder>)' }
$rules = New-Object System.Collections.ArrayList
if ($AllowFile) { $rules = Read-AllowFile $AllowFile }
$lines = Invoke-Diff (Resolve-Path -LiteralPath $Before).Path (Resolve-Path -LiteralPath $After).Path $Allow $rules
$lines
if ($Out) { $lines | Set-Content -LiteralPath $Out -Encoding ascii }
$sum = ($lines[$lines.Count - 1] -split ',')
if ([int]$sum[3] -ne 0) { exit 1 }
