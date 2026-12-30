# plan 202b v1.14: the K rows with sk:1 -> projected points and structure numbers (bone lengths in arm sheet px, 0.42 units/px). -Write stores G into the row.
param([string]$Cands = 's1,s2,s3,s4,s5,s6', [switch]$Write)
$ErrorActionPreference = 'Stop'
$f = [IO.Path]::GetFullPath("$PSScriptRoot\..\..\samples\202b-nineteenth-opponent.html")
$enc = New-Object Text.UTF8Encoding($false)
$inv = [Globalization.CultureInfo]::InvariantCulture
$s = [IO.File]::ReadAllText($f, $enc)
$Lu = 156; $Lf = 112; $Lh = 34; $Lb = 468; $P0 = @(-5, 2)
function V($row, $k) { $a = [regex]::Match($row, "$k\: \[([^\]]+)\]").Groups[1].Value -split ',' | ForEach-Object { [double]::Parse($_.Trim(), $inv) }; $n = [Math]::Sqrt($a[0]*$a[0] + $a[1]*$a[1] + $a[2]*$a[2]); ,@(($a[0]/$n), ($a[1]/$n), ($a[2]/$n)) }
function Ang($a, $b) { [Math]::Acos([Math]::Max(-1.0, [Math]::Min(1.0, $a[0]*$b[0] + $a[1]*$b[1] + $a[2]*$b[2]))) * 180 / [Math]::PI }
foreach ($c in $Cands -split ',') {
  $row = [regex]::Match($s, "(?m)^\s*${c}: \{ arm.*?(?=\r?$)").Value
  $u = V $row 'u'; $fo = V $row 'f'; $b = V $row 'b'
  $E = @(($P0[0] + $Lu*$u[0]), ($P0[1] + $Lu*$u[1])); $W = @(($E[0] + $Lf*$fo[0]), ($E[1] + $Lf*$fo[1])); $G = @(($W[0] + $Lh*$fo[0]), ($W[1] + $Lh*$fo[1]))
  $elbow = Ang @((-$u[0]), (-$u[1]), (-$u[2])) $fo
  $h = [Math]::Sqrt($b[0]*$b[0] + $b[1]*$b[1]); $Cg = @(($G[0] + 34*$b[0]/$h), ($G[1] + 34*$b[1]/$h)); $T = @(($Cg[0] + $Lb*$b[0]), ($Cg[1] + $Lb*$b[1]))
  '{0}: u ({1:F2},{2:F2},{3:F2}) f ({4:F2},{5:F2},{6:F2}) b ({7:F2},{8:F2},{9:F2}) | E ({10:F0},{11:F0}) W ({12:F0},{13:F0}) G ({14:F0},{15:F0}) tip ({16:F0},{17:F0}) | upper {18:F2} fore {19:F2} | elbow {20:F0} deg | grip off fore axis 0 px | blade vs fist axis {21:F0} deg | blade px {22:F0} | z E {23:F0} G {24:F0}' -f $c, $u[0], $u[1], $u[2], $fo[0], $fo[1], $fo[2], $b[0], $b[1], $b[2], $E[0], $E[1], $W[0], $W[1], $G[0], $G[1], $T[0], $T[1], [Math]::Sqrt($u[0]*$u[0]+$u[1]*$u[1]), [Math]::Sqrt($fo[0]*$fo[0]+$fo[1]*$fo[1]), $elbow, (Ang $fo $b), ($Lb*$h), ($Lu*$u[2]), ($Lu*$u[2] + ($Lf+$Lh)*$fo[2])
  if ($Write) { $new = $row -replace 'G: \[[^\]]*\]', ('G: [{0}, {1}]' -f [int]$G[0], [int]$G[1]); $s = $s.Replace($row, $new) }
}
if ($Write) { [IO.File]::WriteAllText($f, $s, $enc) }
