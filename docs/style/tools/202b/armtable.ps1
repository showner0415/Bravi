# plan 202b v1.12: table rows for s6\<cand> (compose + measure output). Ratios are P-pair distances over the same V0 pair (measure-v0.txt, pose A).
param([string]$Cands = 'now,r7,n1,n2,n3')
$ErrorActionPreference = 'Stop'
$t = $PSScriptRoot; $w = "$env:TEMP\bravi-style\202b\s6"
Add-Type -ReferencedAssemblies System.Drawing -TypeDefinition @'
using System; using System.Drawing; using System.Drawing.Imaging; using System.Runtime.InteropServices;
public static class Msk {
  static bool[] Load(string f) { var b = new Bitmap(f); var d = b.LockBits(new Rectangle(0,0,1280,720), ImageLockMode.ReadOnly, PixelFormat.Format32bppArgb); var a = new int[1280*720]; Marshal.Copy(d.Scan0, a, 0, a.Length); b.UnlockBits(d); b.Dispose(); var m = new bool[a.Length]; for (int i = 0; i < a.Length; i++) m[i] = ((a[i] >> 16) & 255) > 127; return m; }
  static bool[] Union(string stem, string[] kinds) { var u = new bool[921600]; foreach (var k in kinds) { var m = Load(stem + "." + k + ".png"); for (int i = 0; i < u.Length; i++) u[i] |= m[i]; } return u; }
  public static int Face(string stem) { var a = Union(stem, new[]{"sleeve","fist","sword","blade"}); var h = Load(stem + ".head.png"); int n = 0; for (int i = 0; i < a.Length; i++) if (a[i] && h[i]) n++; return n; }
  public static double Sil(string s0, string s1) { var k = new[]{"head","torso","legs","sleeve","fist","sword","blade"}; var a = Union(s0, k); var b = Union(s1, k); int x = 0, u = 0; for (int i = 0; i < a.Length; i++) { if (a[i] || b[i]) u++; if (a[i] != b[i]) x++; } return 100.0 * x / u; }
}
'@
$inv = [Globalization.CultureInfo]::InvariantCulture
function D($s) { [double]::Parse($s, $inv) }
function Pairs($file) { $h = @{}; foreach ($l in [IO.File]::ReadAllLines($file)) { if ($l -match '^pose,(\w+)~(\w+),([\d.]+),([\d.]+)') { if ($Matches[1] -eq 'p' -or $Matches[2] -eq 'p') { $h["$($Matches[1])~$($Matches[2])"] = @((D $Matches[3]), (D $Matches[4])) } } }; $h }
$v0 = Pairs "$t\measure-v0.txt"
foreach ($c in $Cands -split ',') {
  $m = [IO.File]::ReadAllLines("$w\$c\measure.txt"); $p = Pairs "$w\$c\measure.txt"
  $fr = @($v0.Keys | ForEach-Object { [pscustomobject]@{ k = $_; r = $p[$_][0] / $v0[$_][0] } } | Sort-Object r)[0]
  $tr = @($v0.Keys | ForEach-Object { [pscustomobject]@{ k = $_; r = $p[$_][1] / $v0[$_][1] } } | Sort-Object r)[0]
  $pos = @{}; foreach ($l in $m) { if ($l -match '^pos,(idle|p)-engage,.*fist=([\d.]+)/([\d.]+),tip=([\d.]+)/([\d.]+)') { $pos[$Matches[1]] = @((D $Matches[2]), (D $Matches[3]), (D $Matches[4]), (D $Matches[5])) } }
  $mv = { param($i) [Math]::Sqrt([Math]::Pow($pos.p[$i] - $pos.idle[$i], 2) + [Math]::Pow($pos.p[$i + 1] - $pos.idle[$i + 1], 2)) }
  $bg = foreach ($d in 'engage', 'close') { $l = @($m -match "^aimblade,p-$d,blade,")[0]; if ($l -match 'free_len=([\d.]+),len_all=([\d.]+)') { @($Matches[1], $Matches[2]) } }
  $s = "$w\$c\composed"
  '{0}: fistMin {1:F3} ({2}) | tipMin {3:F3} ({4}) | thrust~p fist {5} tip {6} | Bg {7}/{8} | seen {9}/{10} | face idle {11} p {12} (close {13}/{14}) | move fist {15:F0} tip {16:F0} | sil {17:F1}%' -f $c, $fr.r, $fr.k, $tr.r, $tr.k, $p['thrust~p'][0], $p['thrust~p'][1], $bg[0], $bg[2], $bg[1], $bg[3],
    [Msk]::Face("$s\idle-engage"), [Msk]::Face("$s\p-engage"), [Msk]::Face("$s\idle-close"), [Msk]::Face("$s\p-close"), (& $mv 0), (& $mv 2), [Msk]::Sil("$s\idle-engage", "$s\p-engage")
}
