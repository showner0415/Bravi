# plan 202b v1.15: pose sketch for the A2b sheet (one sword arm, P tell). Two separate drawings, sleeve on top, wrist+fist+sword below. No Godot, no image generation.
# Coordinates are sheet px at the A1a scale (K=0.42). Bones relative to the shoulder joint S: elbow (-126,92), wrist (-208,-40): upper 156, forearm 156, elbow 86 deg.
# The hand drawing is the assembled place moved down by $Drop rows; cut-and-seat moves it back (README "A2b").
param([string]$Out = '', [int]$Drop = 430)
$ErrorActionPreference = 'Stop'
if (-not $Out) { $Out = [IO.Path]::GetFullPath("$PSScriptRoot\..\..\generated\in\202b-in-aim2.png") }
Add-Type -AssemblyName System.Drawing
function C($hex) { [Drawing.ColorTranslator]::FromHtml("#$hex") }
function P($x, $y) { New-Object Drawing.PointF([single]$x, [single]$y) }
$bm = New-Object Drawing.Bitmap(1536, 1024); $g = [Drawing.Graphics]::FromImage($bm); $g.SmoothingMode = 'AntiAlias'; $g.Clear((C 'D8D8D8'))
$line = C '3B2A1E'; $lw = 10
# tapered limb segment from a (radius ra) to b (radius rb); grow = outline pass. roundB = round cap at b, else flat end
function Limb($a, $ra, $b, $rb, $color, $grow, [bool]$roundB = $true) {
  $br = New-Object Drawing.SolidBrush($color)
  $dx = $b[0] - $a[0]; $dy = $b[1] - $a[1]; $n = [Math]::Sqrt($dx * $dx + $dy * $dy); $ux = $dx / $n; $uy = $dy / $n; $nx = -$uy; $ny = $ux
  $r0 = $ra + $grow; $r1 = $rb + $grow; $bx = $b[0]; $by = $b[1]; if (-not $roundB) { $bx += $ux * $grow; $by += $uy * $grow }
  $g.FillPolygon($br, [Drawing.PointF[]]@((P ($a[0] + $nx * $r0) ($a[1] + $ny * $r0)), (P ($bx + $nx * $r1) ($by + $ny * $r1)), (P ($bx - $nx * $r1) ($by - $ny * $r1)), (P ($a[0] - $nx * $r0) ($a[1] - $ny * $r0))))
  $g.FillEllipse($br, [single]($a[0] - $r0), [single]($a[1] - $r0), [single](2 * $r0), [single](2 * $r0))
  if ($roundB) { $g.FillEllipse($br, [single]($b[0] - $r1), [single]($b[1] - $r1), [single](2 * $r1), [single](2 * $r1)) }
  $br.Dispose()
}
function Poly($pts, $fill) {
  $arr = [Drawing.PointF[]]@($pts | ForEach-Object { P $_[0] $_[1] })
  $br = New-Object Drawing.SolidBrush($fill); $pen = New-Object Drawing.Pen($line, $lw); $pen.LineJoin = 'Round'
  $g.DrawPolygon($pen, $arr); $g.FillPolygon($br, $arr); $g.DrawPolygon((New-Object Drawing.Pen($line, ($lw * 0.6))), $arr); $br.Dispose(); $pen.Dispose()
}
function Stroke($a, $b, $w) { $pen = New-Object Drawing.Pen($line, $w); $pen.StartCap = 'Round'; $pen.EndCap = 'Round'; $g.DrawLine($pen, (P $a[0] $a[1]), (P $b[0] $b[1])); $pen.Dispose() }
# ---- upper drawing: bent sleeve
$S = @(880, 300); $E = @(754, 392); $W = @(672, 260)
$f = @(($W[0] - $E[0]), ($W[1] - $E[1])); $fn = [Math]::Sqrt($f[0] * $f[0] + $f[1] * $f[1]); $f = @(($f[0] / $fn), ($f[1] / $fn))
$Cuff = @(($W[0] - 34 * $f[0]), ($W[1] - 34 * $f[1]))
Limb $S 36 $E 34 $line $lw; Limb $E 34 $Cuff 30 $line $lw $false
Limb $S 36 $E 34 (C 'BAB294') 0; Limb $E 34 $Cuff 30 (C 'BAB294') 0 $false
Stroke @(($E[0] - 2), ($E[1] - 30)) @(($E[0] - 9), ($E[1] - 6)) 6
# ---- lower drawing: wrist, fist, rapier (hammer grip, blade toward the viewer, a little to the centre and down)
function Rel-Pt($rx, $ry) { ,@(($S[0] + $rx), ($S[1] + $ry + $Drop)) }
$F = Rel-Pt -227 -71; $Gd = Rel-Pt -168 -104; $Cw = Rel-Pt ($Cuff[0] - $S[0]) ($Cuff[1] - $S[1])
$d = @(0.883, 0.469); $q = @(-0.469, 0.883)
function At($o, $along, $across) { ,@(($o[0] + $d[0] * $along + $q[0] * $across), ($o[1] + $d[1] * $along + $q[1] * $across)) }
# pommel peeks out behind the fist
$pm = At $F -58 0
$g.FillEllipse((New-Object Drawing.SolidBrush($line)), [single]($pm[0] - 18), [single]($pm[1] - 18), 36, 36)
$g.FillEllipse((New-Object Drawing.SolidBrush((C 'CFC8BA'))), [single]($pm[0] - 11), [single]($pm[1] - 11), 22, 22)
Limb $F 24 $Cw 20 $line $lw $false; Limb $F 24 $Cw 20 (C 'EBC49F') 0 $false
# grip from the fist to the guard
Limb $F 12 $Gd 12 $line 7; Limb $F 12 $Gd 12 (C '5A4636') 0
# fist: rounded block turned with the grip, four finger bands across the grip, thumb along it
$fist = @((At $F -40 -28), (At $F -28 -44), (At $F 30 -44), (At $F 42 -30), (At $F 42 30), (At $F 30 44), (At $F -28 44), (At $F -40 28))
Poly $fist (C 'EBC49F')
foreach ($off in -19, 2, 23) { Stroke (At $F $off -42) (At $F $off 20) 6 }
Poly @((At $F -30 22), (At $F 36 22), (At $F 36 40), (At $F -30 40)) (C 'EBC49F')
# guard seen almost from the front, then the blade coming out of it
Poly @((At $Gd -12 -52), (At $Gd 12 -52), (At $Gd 12 52), (At $Gd -12 52)) (C 'CFC8BA')
Poly @((At $Gd 6 -11), (At $Gd 122 -17), (At $Gd 150 0), (At $Gd 122 17), (At $Gd 6 11)) (C 'CFC8BA')
$g.Dispose(); New-Item -ItemType Directory -Force (Split-Path $Out) | Out-Null; $bm.Save($Out, [Drawing.Imaging.ImageFormat]::Png); $bm.Dispose()
$tip = At $Gd 150 0
"ok $Out"
"S=$($S -join ',') E=$($E -join ',') W=$($W -join ',') cuff=$([int]$Cuff[0]),$([int]$Cuff[1]) hand(+$Drop): F=$($F -join ',') G=$($Gd -join ',') tip=$([int]$tip[0]),$([int]$tip[1]) wristEnd=$([int]$Cw[0]),$([int]$Cw[1])"
