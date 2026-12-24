param(
  [string]$A = '', [string]$B = '',                  # two shots (PNG) to compare
  [string]$DirA = '', [string]$DirB = '',            # or two folders: files are paired by the leading M number (M12-... pairs with M12-...)
  [string[]]$BoxA = @(), [string[]]$BoxB = @(),           # fist_box "x0,y0,x1,y1" of each shot (INFO of the M line); the union plus -Pad is the allowed box
  [int]$Pad = 2,
  [string]$Mask = '',                                # noise mask: boxes "x0,y0,x1,y1;x0,y0,x1,y1" whose differences are not counted
  [switch]$NoBox                                     # no fist box: report the whole-image difference and its bounding box
)
# Plan G06g 8460 (ASCII only: Windows PowerShell 5.1 reads BOM-less files as ANSI).
#   shotdiff.ps1 -A r0\M4.png -B r1\M4.png -BoxA 500,300,600,380 -BoxB 505,300,610,385 [-Mask "x0,y0,x1,y1;..."]
#   shotdiff.ps1 -A r0\M4.png -B r0b\M4.png -NoBox               (noise mask: bbox of every differing pixel)
#   shotdiff.ps1 -DirA r0 -DirB r0b -NoBox                       (one line per pair + a union line)
# Boxes are inclusive pixel ranges; fractional values are widened (floor the min, ceil the max). A pixel differs when any RGBA channel differs.
# Output per pair: shotdiff,<name>,diff=<all differing px>,outside=<differing px outside box+pad and mask>,bbox=x0,y0,x1,y1|none
# With -NoBox outside is the count outside the mask only (so a -Mask run shows what the mask leaves). Union line: shotdiff,union,pairs=,diff=,bbox=
# Exit codes: 0 compared, 1 bad input (sizes differ, missing file).
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Drawing
if (-not ('ShotDiff' -as [type])) {
Add-Type -ReferencedAssemblies System.Drawing -TypeDefinition @'
using System; using System.Drawing; using System.Drawing.Imaging; using System.Collections.Generic; using System.Runtime.InteropServices;
public static class ShotDiff {
  public static void Load(string p, out byte[] a, out int w, out int h) {
    using (var b = new Bitmap(p)) {
      w = b.Width; h = b.Height;
      var d = b.LockBits(new Rectangle(0, 0, w, h), ImageLockMode.ReadOnly, PixelFormat.Format32bppArgb);
      var raw = new byte[d.Stride * h]; Marshal.Copy(d.Scan0, raw, 0, raw.Length); int st = d.Stride; b.UnlockBits(d);
      a = new byte[w * h * 4]; for (int y = 0; y < h; y++) Buffer.BlockCopy(raw, y * st, a, y * w * 4, w * 4);
    }
  }
  static bool In(int[] b, int x, int y) { return x >= b[0] && x <= b[2] && y >= b[1] && y <= b[3]; }
  // allow: boxes (already padded) where a difference is expected; mask: boxes where it is ignored. Returns diff, outside, bbox (x0,y0,x1,y1 or null)
  public static long[] Compare(string pa, string pb, List<int[]> allow, List<int[]> mask, out string err) {
    err = null; byte[] a, b; int w, h, w2, h2; Load(pa, out a, out w, out h); Load(pb, out b, out w2, out h2);
    if (w != w2 || h != h2) { err = "size " + w + "x" + h + " vs " + w2 + "x" + h2; return null; }
    long diff = 0, outside = 0; long x0 = w, y0 = h, x1 = -1, y1 = -1;
    for (int y = 0; y < h; y++) for (int x = 0; x < w; x++) {
      int i = (y * w + x) * 4;
      if (a[i] == b[i] && a[i + 1] == b[i + 1] && a[i + 2] == b[i + 2] && a[i + 3] == b[i + 3]) continue;
      diff++; if (x < x0) x0 = x; if (x > x1) x1 = x; if (y < y0) y0 = y; if (y > y1) y1 = y;
      bool ign = false; foreach (var m in mask) if (In(m, x, y)) { ign = true; break; }
      if (!ign) foreach (var m in allow) if (In(m, x, y)) { ign = true; break; }
      if (!ign) outside++;
    }
    return new long[] { diff, outside, x0, y0, x1, y1 };
  }
}
'@
}
function Parse-Box([string[]]$s) {
  $t = ($s -join ',').Split(','); if ($t.Count -ne 4) { throw "shotdiff: box must be x0,y0,x1,y1 (got '$s')" }
  $v = @($t | ForEach-Object { [double]::Parse($_, [Globalization.CultureInfo]::InvariantCulture) })
  return ,@([int][Math]::Floor($v[0]), [int][Math]::Floor($v[1]), [int][Math]::Ceiling($v[2]), [int][Math]::Ceiling($v[3]))
}
$maskList = New-Object 'System.Collections.Generic.List[int[]]'
if ($Mask) { foreach ($m in $Mask.Split(';')) { if ($m.Trim()) { $maskList.Add([int[]](Parse-Box $m.Trim())) } } }
$allow = New-Object 'System.Collections.Generic.List[int[]]'
if (-not $NoBox -and ($BoxA.Count -gt 0 -or $BoxB.Count -gt 0)) {
  $bx = @(); if ($BoxA.Count -gt 0) { $bx += , (Parse-Box $BoxA) }; if ($BoxB.Count -gt 0) { $bx += , (Parse-Box $BoxB) }
  $u = @($bx[0][0], $bx[0][1], $bx[0][2], $bx[0][3])
  foreach ($q in $bx) { if ($q[0] -lt $u[0]) { $u[0] = $q[0] }; if ($q[1] -lt $u[1]) { $u[1] = $q[1] }; if ($q[2] -gt $u[2]) { $u[2] = $q[2] }; if ($q[3] -gt $u[3]) { $u[3] = $q[3] } }
  $allow.Add([int[]]@(($u[0] - $Pad), ($u[1] - $Pad), ($u[2] + $Pad), ($u[3] + $Pad)))
}
if (-not $NoBox -and $allow.Count -eq 0) { [Console]::Error.WriteLine('shotdiff: give -BoxA / -BoxB, or -NoBox'); exit 1 }
$pairs = @()
if ($DirA -and $DirB) {
  $fa = @{}; foreach ($f in Get-ChildItem -LiteralPath $DirA -Filter 'M*.png') { if ($f.Name -match '^(M\d+)-') { $fa[$Matches[1]] = $f.FullName } }
  foreach ($f in Get-ChildItem -LiteralPath $DirB -Filter 'M*.png') { if ($f.Name -match '^(M\d+)-' -and $fa.ContainsKey($Matches[1])) { $pairs += , @($f.BaseName, $fa[$Matches[1]], $f.FullName) } }
  if ($pairs.Count -eq 0) { [Console]::Error.WriteLine('shotdiff: no M pairs between the two folders'); exit 1 }
} elseif ($A -and $B) { $pairs += , @([IO.Path]::GetFileNameWithoutExtension($B), $A, $B) }
else { [Console]::Error.WriteLine('shotdiff: give -A and -B, or -DirA and -DirB'); exit 1 }
$tot = 0L; $ux0 = [long]::MaxValue; $uy0 = [long]::MaxValue; $ux1 = -1L; $uy1 = -1L; $nPairs = 0
foreach ($p in $pairs) {
  foreach ($f in @($p[1], $p[2])) { if (-not (Test-Path -LiteralPath $f)) { [Console]::Error.WriteLine("shotdiff: missing $f"); exit 1 } }
  $err = $null
  $r = [ShotDiff]::Compare($p[1], $p[2], $allow, $maskList, [ref]$err)
  if ($null -eq $r) { [Console]::Error.WriteLine("shotdiff: $($p[0]): $err"); exit 1 }
  $nPairs++; $tot += $r[0]
  $bb = 'none'
  if ($r[0] -gt 0) { $bb = "$($r[2]),$($r[3]),$($r[4]),$($r[5])"; if ($r[2] -lt $ux0) { $ux0 = $r[2] }; if ($r[3] -lt $uy0) { $uy0 = $r[3] }; if ($r[4] -gt $ux1) { $ux1 = $r[4] }; if ($r[5] -gt $uy1) { $uy1 = $r[5] } }
  "shotdiff,$($p[0]),diff=$($r[0]),outside=$($r[1]),bbox=$bb"
}
if ($pairs.Count -gt 1 -or $DirA) {
  $ub = 'none'; if ($tot -gt 0) { $ub = "$ux0,$uy0,$ux1,$uy1" }
  "shotdiff,union,pairs=$nPairs,diff=$tot,bbox=$ub"
}
exit 0
