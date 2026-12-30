# plan 202b: canvas + whole-figure helpers for armsheet*.ps1 (dot-source after lib202b.ps1). Layer order and transforms follow compose.ps1.
Add-Type -AssemblyName System.Drawing
function New-Canvas([int]$w, [int]$h, $color) {
  $bm = New-Object Drawing.Bitmap($w, $h); $g = [Drawing.Graphics]::FromImage($bm)
  $g.InterpolationMode = 'HighQualityBicubic'; $g.PixelOffsetMode = 'HighQuality'; $g.SmoothingMode = 'AntiAlias'; $g.Clear($color)
  ,@($bm, $g)
}
function Save($canvas, [string]$path) { $canvas[1].Dispose(); $canvas[0].Save($path); $canvas[0].Dispose(); $path }
# default = the idle pose of lorenzo (opponent_03) and vincenza (opponent_18): armAim art, arm 0, lean 0, sword -21
function Opt([hashtable]$over = @{}) {
  $o = @{ arm = 0.0; sword = -21.0; lean = 0.0; head = 0.0; sh = @(0, 0); art = 'armAim' }
  foreach ($k in $over.Keys) { $o[$k] = $over[$k] }
  $o
}
function HMul($m, $n) { ,[double[]]@(($m[0]*$n[0] + $m[2]*$n[1]), ($m[1]*$n[0] + $m[3]*$n[1]), ($m[0]*$n[2] + $m[2]*$n[3]), ($m[1]*$n[2] + $m[3]*$n[3]), ($m[0]*$n[4] + $m[2]*$n[5] + $m[4]), ($m[1]*$n[4] + $m[3]*$n[5] + $m[5])) }
function HTr($x, $y) { ,[double[]]@(1, 0, 0, 1, $x, $y) }
function HRo($d) { $r = $d * [Math]::PI / 180; ,[double[]]@([Math]::Cos($r), [Math]::Sin($r), (-[Math]::Sin($r)), [Math]::Cos($r), 0, 0) }
function HSprite($g, $m, $p) {
  $s = HMul $m ([double[]]@($p.U[0], 0, 0, $p.U[1], (-$p.J[0] * $p.U[0]), (-$p.J[1] * $p.U[1])))
  $b = New-Object Drawing.Bitmap($p.File)
  $g.Transform = New-Object Drawing.Drawing2D.Matrix([single]$s[0], [single]$s[1], [single]$s[2], [single]$s[3], [single]$s[4], [single]$s[5])
  $g.DrawImage($b, (New-Object Drawing.Rectangle(0, 0, $b.Width, $b.Height))); $b.Dispose()
}
function Draw-Figure($g, $a, $x, $y, $k, $o) {
  $root = [double[]]@($k, 0, 0, $k, $x, $y)
  $torso = HMul $root (HRo $o.lean)
  $head = HMul (HMul $torso (HTr $a.neck[0] $a.neck[1])) (HRo $o.head)
  $arm = HMul (HMul $torso (HTr ($a.shoulder[0] + $o.sh[0]) ($a.shoulder[1] + $o.sh[1]))) (HRo $o.arm)
  HSprite $g $root $a.parts.legs; HSprite $g $torso $a.parts.torso; HSprite $g $head $a.parts.head
  if ($o.art -ne 'arm') {
    $gr = $a.arms[$o.art]; $gm = HMul $arm (HRo $gr.rot)
    foreach ($l in $gr.layers) { HSprite $g $gm $l }
  } else {
    HSprite $g $arm $a.parts.arm
    $hand = HMul $arm (HTr $a.hand_at[0] $a.hand_at[1])
    HSprite $g (HMul (HMul $hand (HTr $a.sword_at[0] $a.sword_at[1])) (HRo ($o.sword - $o.arm - $o.lean))) $a.parts.sword
    HSprite $g $hand $a.parts.hand
  }
  $g.ResetTransform()
}
