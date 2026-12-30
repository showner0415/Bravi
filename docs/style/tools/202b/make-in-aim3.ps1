# plan 202b v1.16: pose sketch for the A2c sheet (the current drawn-back arm, only the basic anatomy fixed). Two separate drawings, sleeve on top, wrist+fist+sword below. No Godot, no image generation.
# Drawn in arm-local space like A1a armAim: the game turns it by the P tell arm_deg 56, so the blade is straight down here and 34 deg below level on screen.
# Sheet px (K=0.42) relative to shoulder joint S: elbow (80,134), wrist joint (-76,134): upper 156, forearm 156 (cuff end -36, 40 px bare wrist), elbow 59 deg,
# fist (-112,134), guard (-112,199), tip (-112,443): guard->tip 244 = the current arm. The hand drawing sits $Drop rows lower; cut-and-seat moves it back.
param([string]$Out = '', [int]$Drop = 260)
$ErrorActionPreference = 'Stop'
if (-not $Out) { $Out = [IO.Path]::GetFullPath("$PSScriptRoot\..\..\generated\in\202b-in-aim3.png") }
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
$S = @(880, 170)
function Rel-Pt($rx, $ry, $dy = 0) { ,@(($S[0] + $rx), ($S[1] + $ry + $dy)) }
$E = Rel-Pt 80 134; $Cuff = Rel-Pt -36 134
Limb $S 30 $E 29 $line $lw; Limb $E 29 $Cuff 26 $line $lw $false
Limb $S 30 $E 29 (C 'BAB294') 0; Limb $E 29 $Cuff 26 (C 'BAB294') 0 $false
Stroke @(($E[0] - 30), ($E[1] - 13)) @(($E[0] - 9), ($E[1] - 4)) 6
# ---- lower drawing: wrist, fist, rapier (hammer grip, wrist straight in line with the forearm, grip-guard-blade one vertical axis)
$F = Rel-Pt -112 134 $Drop; $Gd = Rel-Pt -112 199 $Drop; $Cw = Rel-Pt -33 134 $Drop
function At($along, $across) { ,@(($F[0] + $across), ($F[1] + $along)) }
$pm = At -47 0
$g.FillEllipse((New-Object Drawing.SolidBrush($line)), [single]($pm[0] - 18), [single]($pm[1] - 18), 36, 36)
$g.FillEllipse((New-Object Drawing.SolidBrush((C 'CFC8BA'))), [single]($pm[0] - 11), [single]($pm[1] - 11), 22, 22)
Limb $F 22 $Cw 20 $line $lw $false; Limb $F 22 $Cw 20 (C 'EBC49F') 0 $false
Limb $F 12 $Gd 12 $line 7; Limb $F 12 $Gd 12 (C '5A4636') 0
$fist = @((At -40 -24), (At -28 -38), (At 28 -38), (At 40 -24), (At 40 24), (At 28 38), (At -28 38), (At -40 24))
Poly $fist (C 'EBC49F')
foreach ($off in -20, 0, 20) { Stroke (At $off -36) (At $off 12) 6 }
Poly @((At -34 14), (At 26 14), (At 26 34), (At -34 34)) (C 'EBC49F')
# guard: straight cross bar seen from the side, then the long blade
Poly @((At 54 -62), (At 76 -62), (At 76 62), (At 54 62)) (C 'CFC8BA')
Poly @((At 76 -10), (At 279 -10), (At 309 0), (At 279 10), (At 76 10)) (C 'CFC8BA')
$g.Dispose(); New-Item -ItemType Directory -Force (Split-Path $Out) | Out-Null; $bm.Save($Out, [Drawing.Imaging.ImageFormat]::Png); $bm.Dispose()
"ok $Out"
"S=$($S -join ',') E=$($E -join ',') cuff=$($Cuff -join ',') hand(+$Drop): F=$($F -join ',') G=$($Gd -join ',') tip=$((At 309 0) -join ',') wristEnd=$($Cw -join ',')"
