# plan 202b v1.12: 견줌 장(s8\split.png: 지금 · r7 · 새 팔)과 블라인드 장(%TEMP%\eye17\a.png). armcand.ps1 -Rest 뒤에. 새 팔의 대기 = 지금 팔(armRest). 생성 0 · Godot 0.
# v1.13: -Cand2(둘째 새 팔, 없으면 네 짝), -Eye · -Out(출력 폴더), 차례는 부를 때마다 섞고 key.txt에 적는다
param([string]$Cand = 'n2', [string]$Cand2 = '', [string]$Eye = 'eye18', [string]$Out = 's9', [string]$Prev = 'n10')
$ErrorActionPreference = 'Stop'
$t = $PSScriptRoot; $repo = [IO.Path]::GetFullPath("$t\..\..\..\..")
. "$t\lib202b.ps1"
$root = "$env:TEMP\bravi-style\202b"; $w = "$root\s6"; $eyeDir = "$env:TEMP\$Eye"; $outDir = "$root\$Out"; New-Item -ItemType Directory -Force $outDir | Out-Null; New-Item -ItemType Directory -Force $eyeDir | Out-Null
. "$root\s5\helpers.ps1"
Add-Type -ReferencedAssemblies System.Drawing -TypeDefinition @'
using System; using System.Drawing; using System.Drawing.Imaging; using System.Runtime.InteropServices;
public static class Tint {
  static int[] Px(string f) { var b = new Bitmap(f); var d = b.LockBits(new Rectangle(0,0,1280,720), ImageLockMode.ReadOnly, PixelFormat.Format32bppArgb); var a = new int[1280*720]; Marshal.Copy(d.Scan0, a, 0, a.Length); b.UnlockBits(d); b.Dispose(); return a; }
  // 게임의 예비 색(80%): 몸 · 팔 · 주먹만, 칼 · 날은 그대로
  public static Bitmap Apply(string stem, double r, double g, double bl) {
    var c = Px(stem + "#color.png"); var body = new bool[921600]; var steel = new bool[921600];
    foreach (var k in new[]{"head","torso","legs","sleeve","fist"}) { var m = Px(stem + "." + k + ".png"); for (int i = 0; i < m.Length; i++) body[i] |= ((m[i] >> 16) & 255) > 127; }
    foreach (var k in new[]{"sword","blade"}) { var m = Px(stem + "." + k + ".png"); for (int i = 0; i < m.Length; i++) steel[i] |= ((m[i] >> 16) & 255) > 127; }
    for (int i = 0; i < c.Length; i++) if (body[i] && !steel[i]) { int R = (c[i] >> 16) & 255, G = (c[i] >> 8) & 255, B = c[i] & 255;
      c[i] = unchecked((int)0xFF000000) | ((int)(R*0.2 + r*204) << 16) | ((int)(G*0.2 + g*204) << 8) | (int)(B*0.2 + bl*204); }
    var o = new Bitmap(1280,720,PixelFormat.Format32bppArgb); var od = o.LockBits(new Rectangle(0,0,1280,720), ImageLockMode.WriteOnly, PixelFormat.Format32bppArgb); Marshal.Copy(c,0,od.Scan0,c.Length); o.UnlockBits(od); return o; }
}
'@
# 지금 = s5의 그림 데이터 + 저장소의 자세 값(P 56 · (3,7))
if (-not (Test-Path "$w\now\composed")) { & powershell -NoProfile -ExecutionPolicy Bypass -File "$t\compose.ps1" -Art "$root\s5\gemma_art_final.json" -Out "$w\now\composed" -BowHead 22 -Color | Out-Null; if ($LASTEXITCODE) { throw 'compose now' } }
if (-not (Test-Path "$w\now\measure.txt")) { & powershell -NoProfile -ExecutionPolicy Bypass -File "$t\measure-v0.ps1" -ProbeDir "$w\now\composed" -SwordPng "$root\s5\pieces\sword.png" -SwordJointTip 'joint=57/495,tip=57/4' | Set-Content "$w\now\measure.txt" -Encoding utf8 }
$paper = [Drawing.Color]::FromArgb(255, 232, 224, 205); $ink = New-Object Drawing.SolidBrush([Drawing.Color]::FromArgb(255, 45, 38, 34))
$font = New-Object Drawing.Font('Malgun Gothic', 20, [Drawing.FontStyle]::Bold)
function Cell($g, $bm, $dx, $dy, $sx, $sy, $sw, $sh, $dw, $dh) { $g.DrawImage($bm, (New-Object Drawing.Rectangle($dx, $dy, $dw, $dh)), $sx, $sy, $sw, $sh, [Drawing.GraphicsUnit]::Pixel); $bm.Dispose() }
$news = @($Cand); if ($Cand2) { $news += $Cand2 }
$rows = @(@('now', '지금 팔'), @($Prev, "앞 회차 $Prev")); foreach ($n in $news) { $rows += , @($n, "새 팔 $n (대기는 지금 팔)") }
$heads = '대기', 'P 예비 (색 없음)', 'P 예비 (예비 색)', '크게 본 팔'
$c = New-Canvas 1960 (40 + 550 * $rows.Count) $paper; $g = $c[1]
for ($j = 0; $j -lt 4; $j++) { $g.DrawString($heads[$j], $font, $ink, [single](10 + $j * 490), [single]6) }
$i = 0
foreach ($r in $rows) { $y = 40 + $i * 550; $d = "$w\$($r[0])\composed"
  $g.DrawString($r[1], $font, $ink, [single]10, [single]($y + 2))
  Cell $g (New-Object Drawing.Bitmap("$d\idle-engage#color.png")) 0 ($y + 40) 400 140 480 500 480 500
  Cell $g (New-Object Drawing.Bitmap("$d\p-engage#color.png")) 490 ($y + 40) 400 140 480 500 480 500
  Cell $g ([Tint]::Apply("$d\p-engage", 0.8, 0.9, 0.55)) 980 ($y + 40) 400 140 480 500 480 500
  Cell $g (New-Object Drawing.Bitmap("$d\p-engage#color.png")) 1470 ($y + 40) 465 205 200 208 480 500
  $i++ }
Save $c "$outDir\split.png" | Out-Null
# 블라인드: 짝(대기 | 예비) 여섯, 번호만
$rd = { param($n) Read-Art202 "$repo\data\opponents\${n}_art.tres" $repo }
function Prog($base, $hold, $dur) { $he = [Math]::Max(1.0 - [Math]::Min(0.2 * $dur, 0.15) / $dur, 0.2); $k = (0.35 - 0.2) / ($he - 0.2); $e = if ($k -lt 0.5) { 2 * $k * $k } else { 1 - 2 * (1 - $k) * (1 - $k) }; $base + ($hold - $base) * $e }
function Game($a, $o) { $cv = New-Canvas 1280 720 $paper; $bg = New-Object Drawing.Bitmap("$repo\assets\art\stages\piazza.png"); $cv[1].DrawImage($bg, (New-Object Drawing.Rectangle(0, 0, 1280, 720))); $bg.Dispose(); Draw-Figure $cv[1] $a 640 446.4 0.85 $o; $cv[1].Dispose(); $cv[0] }
$pair = @{}
foreach ($n in @('now') + $news) { $pair[$n] = @((New-Object Drawing.Bitmap("$w\$n\composed\idle-engage#color.png")), (New-Object Drawing.Bitmap("$w\$n\composed\p-engage#color.png"))) }
$lo = & $rd 'lorenzo'; $pair.lorenzo = @((Game $lo (Opt)), (Game $lo (Opt @{ arm = (Prog 85 93 1.2); lean = -8.0 })))
$vi = & $rd 'vincenza'; $pair.vincenza = @((Game $vi (Opt)), (Game $vi (Opt @{ arm = (Prog 85 93 1.3); lean = -8.0 })))
$names = @('vincenza', 'now', 'lorenzo') + $news; $order = @($names | Get-Random -Count $names.Count)
$c = New-Canvas 2020 (570 * [int][Math]::Ceiling($order.Count / 2)) $paper; $i = 0; $key = @("$Eye\a.png (each pair: left = idle, right = tell):")
foreach ($n in $order) { $cx = ($i % 2) * 1020; $cy = [Math]::Floor($i / 2) * 570
  Cell $c[1] $pair[$n][0] $cx ($cy + 40) 390 90 500 530 500 530; Cell $c[1] $pair[$n][1] ($cx + 500) ($cy + 40) 390 90 500 530 500 530
  $c[1].DrawString("$($i + 1)", $font, $ink, [single]($cx + 8), [single]($cy + 4)); $key += "  $($i + 1) = $n"; $i++ }
Save $c "$eyeDir\a.png" | Out-Null
[IO.File]::WriteAllLines("$outDir\key.txt", [string[]]$key, (New-Object Text.UTF8Encoding($true)))
"ok $outDir\split.png $eyeDir\a.png"
