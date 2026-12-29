# 판 S0의 견줌 장(한 색 실루엣 줄 · 그 블라인드 · 스케치 전신 · 교전 크기의 종이). Godot 없이 조각을 합성한다. 출력 %TEMP%\bravi-style\202b\s0\
param([string]$Repo = 'C:\godot\bravi-arttools', [string]$Out = "$env:TEMP\bravi-style\202b\s0")
. (Join-Path (Split-Path $PSScriptRoot) 'lib202b.ps1')
$sk = Read-Art202 "$Out\gemma_art_sketch.json" $Repo

# 파츠 한 장을 지금 변환 위에: at = 원점(리그 단위), rot = 도
function Draw-Part($g, $p, $at = @(0, 0), $rot = 0.0) {
  if (-not $p) { return }
  $st = $g.Save(); $g.TranslateTransform([single]$at[0], [single]$at[1]); $g.RotateTransform([single]$rot)
  $b = New-Object Drawing.Bitmap($p.File)
  $r = New-Object Drawing.RectangleF([single](-$p.J[0] * $p.U[0]), [single](-$p.J[1] * $p.U[1]), [single]($b.Width * $p.U[0]), [single]($b.Height * $p.U[1]))
  $g.DrawImage($b, $r); $b.Dispose(); $g.Restore($st)
}
# 대기 포즈(arm 0 · sword -21 · lean 0). Plain = 몸통+다리+머리+보통 팔(칼 · 모자 없음), 아니면 게임의 대기 그대로(armAim 묶음 + 모자)
function Draw-Figure($g, $a, [double]$ox, [double]$oy, [double]$k, [bool]$plain, [bool]$noHat = $false) {
  $st = $g.Save(); $g.TranslateTransform([single]$ox, [single]$oy); $g.ScaleTransform([single]$k, [single]$k)
  Draw-Part $g $a.parts.legs
  Draw-Part $g $a.parts.torso
  Draw-Part $g $a.parts.head $a.neck
  if (-not $plain -and -not $noHat) {
    $h = @(($a.neck[0] + $a.hat_at[0]), ($a.neck[1] + $a.hat_at[1]))
    Draw-Part $g $a.parts.hat $h; Draw-Part $g $a.parts.feather $h
  }
  $s = $g.Save(); $g.TranslateTransform([single]$a.shoulder[0], [single]$a.shoulder[1])
  if ($plain) {
    Draw-Part $g $a.parts.arm
    Draw-Part $g $a.parts.hand $a.hand_at
  } else {
    $grp = $a.arms['armAim']; $g.RotateTransform([single]$grp.rot)
    foreach ($l in $grp.layers) { Draw-Part $g $l }
  }
  $g.Restore($s); $g.Restore($st)
}
function New-Canvas([int]$w, [int]$h, $bg) {
  $b = New-Object Drawing.Bitmap($w, $h, [Drawing.Imaging.PixelFormat]::Format32bppArgb)
  $g = [Drawing.Graphics]::FromImage($b); $g.InterpolationMode = 'HighQualityBicubic'; $g.PixelOffsetMode = 'HighQuality'; $g.SmoothingMode = 'AntiAlias'
  if ($bg -ne $null) { $g.Clear($bg) }
  @($b, $g)
}
function Foot($a) { $b = New-Object Drawing.Bitmap($a.parts.legs.File); $f = ($b.Height - $a.parts.legs.J[1]) * $a.parts.legs.U[1]; $b.Dispose(); $f }

$paper = [Drawing.Color]::FromArgb(255, 232, 224, 205); $ink = [Drawing.Color]::FromArgb(255, 45, 38, 34)

# 1) 한 색 실루엣 줄. 번호 차례는 고정한 섞음(다시 구워도 같은 번호)
$people = @(
  @{ n = '젬마(스케치)'; art = $sk }
  foreach ($x in @(@('자노비', 'zanobi'), @('세라피나', 'serafina'), @('페루초', 'ferruccio'), @('디아만테', 'diamante'), @('로산나', 'rosanna'), @('람베르토', 'lamberto'), @('코르넬리아', 'cornelia'))) {
    @{ n = $x[0]; art = (Read-Art202 "$Repo\data\opponents\$($x[1])_art.tres" $Repo) } }
)
$blindOrder = 5, 2, 7, 0, 4, 1, 6, 3
$k = 0.85; $cw = 300; $ch = 600; $base = 560
$attr = New-Object Drawing.Imaging.ImageAttributes
$cm = New-Object Drawing.Imaging.ColorMatrix
$cm.Matrix00 = 0; $cm.Matrix11 = 0; $cm.Matrix22 = 0; $cm.Matrix40 = $ink.R / 255.0; $cm.Matrix41 = $ink.G / 255.0; $cm.Matrix42 = $ink.B / 255.0
$attr.SetColorMatrix($cm)
$font = New-Object Drawing.Font('Malgun Gothic', 18); $tb = New-Object Drawing.SolidBrush($ink)
$fmt = New-Object Drawing.StringFormat; $fmt.Alignment = 'Center'
function Sil-Board($list, $labels, $path) {
  $c = New-Canvas ($cw * $list.Count) $ch $paper; $b = $c[0]; $g = $c[1]
  for ($i = 0; $i -lt $list.Count; $i++) {
    $a = $list[$i].art
    $c2 = New-Canvas $cw $ch $null; $lb = $c2[0]; $lg = $c2[1]
    Draw-Figure $lg $a ($cw / 2 + 10) ($base - $k * (Foot $a)) $k $true; $lg.Dispose()
    $g.DrawImage($lb, (New-Object Drawing.Rectangle(($cw * $i), 0, $cw, $ch)), 0, 0, $cw, $ch, [Drawing.GraphicsUnit]::Pixel, $attr); $lb.Dispose()
    $g.DrawString($labels[$i], $font, $tb, [single]($cw * $i + $cw / 2), [single]566, $fmt)
  }
  $g.Dispose(); $b.Save($path, [Drawing.Imaging.ImageFormat]::Png); $b.Dispose(); $path
}
Sil-Board $people @($people | ForEach-Object { $_.n }) "$Out\board-S0-sil.png"
$shuffled = @($blindOrder | ForEach-Object { $people[$_] })
Sil-Board $shuffled @(1..8 | ForEach-Object { "$_" }) "$Out\board-S0-sil-blind.png"
[IO.File]::WriteAllLines("$Out\sil-blind-key.txt", [string[]]@(0..7 | ForEach-Object { "$($_ + 1) = $($shuffled[$_].n)" }), (New-Object Text.UTF8Encoding($true)))

# 2) 스케치 전신(게임의 대기, 모자 없이 — 의뢰가 씌울 때만 쓴다. 글자 0)
$c = New-Canvas 700 900 $paper; $b = $c[0]; $g = $c[1]
Draw-Figure $g $sk 380 (850 - 1.35 * (Foot $sk)) 1.35 $false $true
$g.Dispose(); $b.Save("$Out\blind-front.png", [Drawing.Imaging.ImageFormat]::Png); $b.Dispose(); "$Out\blind-front.png"

# 3) 교전 대기의 실제 화면 크기(배율 0.85 · 원점 640,446.4 — mReach · opponent_view), 광장 바탕
$c = New-Canvas 1280 720 $paper; $b = $c[0]; $g = $c[1]
$bg = New-Object Drawing.Bitmap("$Repo\assets\art\stages\piazza.png"); $g.DrawImage($bg, (New-Object Drawing.Rectangle(0, 0, 1280, 720))); $bg.Dispose()
Draw-Figure $g $sk 640 446.4 0.85 $false
$g.Dispose(); $b.Save("$Out\blind-paper.png", [Drawing.Imaging.ImageFormat]::Png); $b.Dispose(); "$Out\blind-paper.png"
