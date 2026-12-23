param(
    [Parameter(Mandatory = $true)][string]$Art,
    [Parameter(Mandatory = $true)][double]$Units,
    [int]$Feather = 6,
    [Parameter(Mandatory = $true)][string]$Out
)
# Plan G06f 8434: grafts the standing arm's shoulder onto the knocked sleeve layer (after cutting). Reads an *_art.tres (no Godot) and writes one PNG.
#   shouldergraft.ps1 -Art data/opponents/<name>_art.tres -Units <n> [-Feather 6] -Out <png>
# Everything on the shoulder side of the joint (Arm space y <= Units, i.e. above the joint plus Units below it) is replaced by arm.png's pixels,
# the last -Feather sleeve pixels of that band are blended, and any leftover sleeve pixels above the joint that arm.png does not cover are erased.
# The sleeve layer's rotation_deg maps sleeve space to Arm space (same as knockcheck.ps1). The original sleeve is copied once to %TEMP%\bravi-G06f\pregraft\.
Add-Type -AssemblyName System.Drawing
Add-Type -ReferencedAssemblies System.Drawing -TypeDefinition @'
using System;
using System.Drawing;
using System.Drawing.Imaging;
public static class SG {
    public static byte[] Load(string p, out int w, out int h) {
        using (var src = new Bitmap(p)) {
            w = src.Width; h = src.Height;
            using (var b = new Bitmap(w, h, PixelFormat.Format32bppArgb)) {
                using (var g = Graphics.FromImage(b)) { g.DrawImage(src, 0, 0, w, h); }
                var d = b.LockBits(new Rectangle(0, 0, w, h), ImageLockMode.ReadOnly, PixelFormat.Format32bppArgb);
                var buf = new byte[d.Stride * h];
                System.Runtime.InteropServices.Marshal.Copy(d.Scan0, buf, 0, buf.Length);
                b.UnlockBits(d);
                if (d.Stride != w * 4) { var o = new byte[w * h * 4]; for (int y = 0; y < h; y++) Array.Copy(buf, y * d.Stride, o, y * w * 4, w * 4); buf = o; }
                return buf;
            }
        }
    }
    // premultiplied bilinear sample of a BGRA buffer at pixel-centre coordinates (px, py are corner-based: pixel i covers [i, i+1))
    static void Sample(byte[] a, int w, int h, double px, double py, double[] o) {
        px -= 0.5; py -= 0.5;
        int x0 = (int)Math.Floor(px), y0 = (int)Math.Floor(py);
        double fx = px - x0, fy = py - y0;
        o[0] = o[1] = o[2] = o[3] = 0;
        for (int j = 0; j < 2; j++) for (int i = 0; i < 2; i++) {
            int x = x0 + i, y = y0 + j;
            double wt = (i == 0 ? 1 - fx : fx) * (j == 0 ? 1 - fy : fy);
            if (x < 0 || y < 0 || x >= w || y >= h) continue;
            int k = (y * w + x) * 4; double al = a[k + 3] / 255.0;
            o[0] += wt * a[k] * al; o[1] += wt * a[k + 1] * al; o[2] += wt * a[k + 2] * al; o[3] += wt * al;
        }
    }
    public static void Graft(string sp, string ap, double sjx, double sjy, double sux, double suy, double ajx, double ajy, double aux, double auy, double rotDeg, double units, double featherUnits, string outp) {
        int sw, sh; var s = Load(sp, out sw, out sh);
        int aw, ah; var a = Load(ap, out aw, out ah);
        double r = rotDeg * Math.PI / 180.0, cs = Math.Cos(r), sn = Math.Sin(r);
        var smp = new double[4];
        using (var o = new Bitmap(sw, sh, PixelFormat.Format32bppArgb)) {
            var d = o.LockBits(new Rectangle(0, 0, sw, sh), ImageLockMode.WriteOnly, PixelFormat.Format32bppArgb);
            var buf = new byte[d.Stride * sh];
            for (int y = 0; y < sh; y++) for (int x = 0; x < sw; x++) {
                double ux = (x + 0.5 - sjx) * sux, uy = (y + 0.5 - sjy) * suy;
                double vx = ux * cs - uy * sn, vy = ux * sn + uy * cs;
                double t;
                if (vy > units) t = 0; else if (featherUnits <= 0 || vy <= units - featherUnits) t = 1; else t = (units - vy) / featherUnits;
                int i = (y * sw + x) * 4;
                double sA = s[i + 3] / 255.0;
                double pb = s[i] * sA, pg = s[i + 1] * sA, pr = s[i + 2] * sA, pa = sA;
                if (t > 0) {
                    Sample(a, aw, ah, ajx + vx / aux, ajy + vy / auy, smp);
                    pb = pb * (1 - t) + smp[0] * t; pg = pg * (1 - t) + smp[1] * t; pr = pr * (1 - t) + smp[2] * t; pa = pa * (1 - t) + smp[3] * t;
                }
                int k = y * d.Stride + x * 4;
                if (pa <= 0.0001) { buf[k] = 0; buf[k + 1] = 0; buf[k + 2] = 0; buf[k + 3] = 0; continue; }
                buf[k] = (byte)Math.Min(255, Math.Round(pb / pa)); buf[k + 1] = (byte)Math.Min(255, Math.Round(pg / pa)); buf[k + 2] = (byte)Math.Min(255, Math.Round(pr / pa));
                buf[k + 3] = (byte)Math.Min(255, Math.Round(pa * 255.0));
            }
            System.Runtime.InteropServices.Marshal.Copy(buf, 0, d.Scan0, buf.Length);
            o.UnlockBits(d);
            o.Save(outp, ImageFormat.Png);
        }
    }
}
'@

$root = (Resolve-Path (Join-Path $PSScriptRoot '..\..\..')).Path
$artPath = (Resolve-Path $Art).Path
$name = ([IO.Path]::GetFileNameWithoutExtension($artPath)) -replace '_art$', ''
$text = [IO.File]::ReadAllText($artPath)

$ext = @{}
foreach ($m in [regex]::Matches($text, '\[ext_resource[^\]]*path="res://([^"]+)"[^\]]*id="([^"]+)"')) { $ext[$m.Groups[2].Value] = Join-Path $root $m.Groups[1].Value }
$sub = @{}
$cur = $null
$main = @{}
foreach ($line in ($text -split "`r?`n")) {
    if ($line -match '^\[sub_resource[^\]]*id="([^"]+)"') { $cur = @{}; $sub[$Matches[1]] = $cur; continue }
    if ($line -match '^\[resource\]') { $cur = $main; continue }
    if ($line -match '^\[') { $cur = $null; continue }
    if ($null -ne $cur -and $line -match '^(\w+) = (.*)$') { $cur[$Matches[1]] = $Matches[2] }
}
function V2([string]$s, [double[]]$def) {
    if ($s -match 'Vector2\(\s*([-\d.eE+]+)\s*,\s*([-\d.eE+]+)\s*\)') { return @([double]$Matches[1], [double]$Matches[2]) }
    return $def
}
function Layer([hashtable]$r) {
    $tex = $null
    if ($r['texture'] -match 'ExtResource\("([^"]+)"\)') { $tex = $ext[$Matches[1]] }
    return @{ Tex = $tex; Joint = (V2 $r['joint'] @(0.0, 0.0)); Upp = (V2 $r['units_per_px'] @(1.0, 1.0)); Part = [int]($r['part']) }
}

$kn = $null
foreach ($id in $sub.Keys) { if ($sub[$id]['key'] -eq '&"armKnocked"') { $kn = $sub[$id] } }
if ($null -eq $kn) { Write-Output "shouldergraft,$name,FAIL,no armKnocked"; exit 1 }
$sleeve = $null
foreach ($m in [regex]::Matches($kn['layers'], 'SubResource\("([^"]+)"\)')) {
    $l = Layer $sub[$m.Groups[1].Value]
    if ($l.Part -eq 3) { $sleeve = $l }
}
if ($null -eq $sleeve) { Write-Output "shouldergraft,$name,FAIL,no knocked sleeve layer (part 3)"; exit 1 }
$arm = Layer ($sub[([regex]::Match($main['arm'], 'SubResource\("([^"]+)"\)')).Groups[1].Value])
$rot = 0.0; if ($kn['rotation_deg']) { $rot = [double]$kn['rotation_deg'] }

$pre = Join-Path $env:TEMP 'bravi-G06f\pregraft'
New-Item -ItemType Directory -Force $pre | Out-Null
$preFile = Join-Path $pre ($name + '-' + [IO.Path]::GetFileName($sleeve.Tex))
if (-not (Test-Path $preFile)) { Copy-Item $sleeve.Tex $preFile }

$outFull = $Out
if (-not [IO.Path]::IsPathRooted($Out)) { $outFull = [IO.Path]::GetFullPath((Join-Path (Get-Location).Path $Out)) }
New-Item -ItemType Directory -Force ([IO.Path]::GetDirectoryName($outFull)) | Out-Null
$featherUnits = $Feather * $sleeve.Upp[1]
[SG]::Graft($sleeve.Tex, $arm.Tex, $sleeve.Joint[0], $sleeve.Joint[1], $sleeve.Upp[0], $sleeve.Upp[1], $arm.Joint[0], $arm.Joint[1], $arm.Upp[0], $arm.Upp[1], $rot, $Units, $featherUnits, $outFull)
Write-Output "shouldergraft,$name,units=$Units,feather=$Feather,rotation_deg=$rot,out=$outFull"
