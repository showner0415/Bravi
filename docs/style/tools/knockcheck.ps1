param([Parameter(Mandatory = $true)][string]$Art)
# Plan G06e 8416: reads an *_art.tres (no Godot, no PNG written) and prints one line
# knockcheck,<name>,skin_in_sword=..,sleeve_w=..,fist_w=..,blade=..,reach=..,blobs=..,arm_mid_in=..,arm_mid_gap=..(units to the nearest sleeve pixel),PASS|FAIL
# arm_mid_in is INFO only (the midpoint of shoulder-Hand, opponent_view.gd contact_point(SWORD_ARM), inside the knocked sleeve's opaque pixels).
Add-Type -AssemblyName System.Drawing
Add-Type -ReferencedAssemblies System.Drawing -TypeDefinition @'
using System;
using System.Collections.Generic;
using System.Drawing;
using System.Drawing.Imaging;
public static class KC {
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
    public static int[] Size(string p) { int w, h; Load(p, out w, out h); return new int[] { w, h }; }
    public static int BottomY(string p) {
        int w, h; var a = Load(p, out w, out h);
        for (int y = h - 1; y >= 0; y--) for (int x = 0; x < w; x++) if (a[(y * w + x) * 4 + 3] > 128) return y;
        return 0;
    }
    public static int RowCount(string p, int y) {
        int w, h; var a = Load(p, out w, out h);
        if (y < 0 || y >= h) return 0;
        int n = 0; for (int x = 0; x < w; x++) if (a[(y * w + x) * 4 + 3] > 128) n++;
        return n;
    }
    public static int BBoxW(string p) {
        int w, h; var a = Load(p, out w, out h);
        int lo = w, hi = -1;
        for (int y = 0; y < h; y++) for (int x = 0; x < w; x++) if (a[(y * w + x) * 4 + 3] > 128) { if (x < lo) lo = x; if (x > hi) hi = x; }
        return hi < 0 ? 0 : hi - lo + 1;
    }
    // fist thickness: opaque extent (units) perpendicular to the blade axis (ax, ay in units), only over the half of the fist nearest the guard
    // (the tip side of the axis), so a long wrist or a slanted forearm does not widen it. Axis vertical -> same as the old horizontal width.
    public static double PerpWidth(string p, double ux, double uy, double ax, double ay) {
        int w, h; var a = Load(p, out w, out h);
        double len = Math.Sqrt(ax * ax + ay * ay); if (len <= 0) return 0; ax /= len; ay /= len; double px = -ay, py = ax;
        double smin = 1e18, smax = -1e18;
        for (int y = 0; y < h; y++) for (int x = 0; x < w; x++) if (a[(y * w + x) * 4 + 3] > 128) { double s = (x + 0.5) * ux * ax + (y + 0.5) * uy * ay; if (s < smin) smin = s; if (s > smax) smax = s; }
        if (smax < smin) return 0;
        double cut = smax - 0.5 * (smax - smin), lo = 1e18, hi = -1e18;
        for (int y = 0; y < h; y++) for (int x = 0; x < w; x++) if (a[(y * w + x) * 4 + 3] > 128) {
            double s = (x + 0.5) * ux * ax + (y + 0.5) * uy * ay; if (s < cut) continue;
            double q = (x + 0.5) * ux * px + (y + 0.5) * uy * py; if (q < lo) lo = q; if (q > hi) hi = q; }
        return hi - lo + Math.Abs(px) * ux + Math.Abs(py) * uy;
    }
    // distance (pixels) from (x, y) to the nearest opaque pixel, 0 when inside
    public static double NearestOpaque(string p, double x, double y) {
        int w, h; var a = Load(p, out w, out h); double best = 1e18;
        for (int j = 0; j < h; j++) for (int i = 0; i < w; i++) if (a[(j * w + i) * 4 + 3] > 128) {
            double dx = Math.Max(Math.Max(i - x, x - (i + 1)), 0), dy = Math.Max(Math.Max(j - y, y - (j + 1)), 0); double d = Math.Sqrt(dx * dx + dy * dy); if (d < best) best = d; }
        return best;
    }
    // G06f 8434: how far (units) the opaque pixels reach past the joint along the axis (ax, ay); 0 when none do
    public static double AxisHeight(string p, double jx, double jy, double ux, double uy, double ax, double ay) {
        int w, h; var a = Load(p, out w, out h);
        double len = Math.Sqrt(ax * ax + ay * ay); if (len <= 0) return 0; ax /= len; ay /= len;
        double best = 0;
        for (int y = 0; y < h; y++) for (int x = 0; x < w; x++) if (a[(y * w + x) * 4 + 3] > 128) {
            double s = ((x + 0.5 - jx) * ux) * ax + ((y + 0.5 - jy) * uy) * ay; if (s > best) best = s; }
        return best;
    }
    public static bool Opaque(string p, double x, double y) {
        int w, h; var a = Load(p, out w, out h);
        int ix = (int)Math.Floor(x), iy = (int)Math.Floor(y);
        if (ix < 0 || iy < 0 || ix >= w || iy >= h) return false;
        return a[(iy * w + ix) * 4 + 3] > 128;
    }
    public static int Blobs(string p, int minArea) {
        int w, h; var a = Load(p, out w, out h);
        var seen = new bool[w * h]; int blobs = 0;
        var st = new Stack<int>();
        for (int s = 0; s < w * h; s++) {
            if (seen[s] || a[s * 4 + 3] <= 128) continue;
            int area = 0; st.Push(s); seen[s] = true;
            while (st.Count > 0) {
                int c = st.Pop(); area++;
                int cx = c % w, cy = c / w;
                for (int dy = -1; dy <= 1; dy++) for (int dx = -1; dx <= 1; dx++) {
                    int nx = cx + dx, ny = cy + dy;
                    if (nx < 0 || ny < 0 || nx >= w || ny >= h) continue;
                    int n = ny * w + nx;
                    if (seen[n] || a[n * 4 + 3] <= 128) continue;
                    seen[n] = true; st.Push(n);
                }
            }
            if (area >= minArea) blobs++;
        }
        return blobs;
    }
    // two most common fills of the fist (8-level buckets, second must differ by >24), then sword pixels within +-12 of either
    public static int SkinInSword(string fist, string sword) {
        int w, h; var a = Load(fist, out w, out h);
        var cnt = new Dictionary<int, int>(); var sum = new Dictionary<int, long[]>();
        for (int i = 0; i < w * h; i++) {
            if (a[i * 4 + 3] <= 200) continue;
            int b = a[i * 4], g = a[i * 4 + 1], r = a[i * 4 + 2];
            int k = ((r >> 3) << 10) | ((g >> 3) << 5) | (b >> 3);
            if (!cnt.ContainsKey(k)) { cnt[k] = 0; sum[k] = new long[3]; }
            cnt[k]++; sum[k][0] += r; sum[k][1] += g; sum[k][2] += b;
        }
        var keys = new List<int>(cnt.Keys); keys.Sort((x, y) => cnt[y].CompareTo(cnt[x]));
        var cols = new List<double[]>();
        foreach (var k in keys) {
            var c = new double[] { sum[k][0] / (double)cnt[k], sum[k][1] / (double)cnt[k], sum[k][2] / (double)cnt[k] };
            if ((c[0] + c[1] + c[2]) / 3.0 < 100.0) continue; // dark outline ink is shared with the sword, not a skin fill
            if (c[0] - c[2] < 40.0) continue; // grey-ish tones are steel/leather, only warm skin tones count
            bool far = true;
            foreach (var o in cols) if (Math.Abs(o[0] - c[0]) <= 24 && Math.Abs(o[1] - c[1]) <= 24 && Math.Abs(o[2] - c[2]) <= 24) far = false;
            if (far) cols.Add(c);
            if (cols.Count == 2) break;
        }
        if (Environment.GetEnvironmentVariable("KC_DEBUG") != null) foreach (var c in cols) Console.Error.WriteLine("skin color " + c[0] + "," + c[1] + "," + c[2]);
        int sw, sh; var s = Load(sword, out sw, out sh);
        int n = 0;
        for (int i = 0; i < sw * sh; i++) {
            if (s[i * 4 + 3] <= 128) continue;
            int r = s[i * 4 + 2], g = s[i * 4 + 1], b = s[i * 4];
            foreach (var c in cols) if (Math.Abs(r - c[0]) <= 12 && Math.Abs(g - c[1]) <= 12 && Math.Abs(b - c[2]) <= 12) { n++; break; }
        }
        return n;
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
    $upp = V2 $r['units_per_px'] @(1.0, 1.0)
    return @{ Tex = $tex; Joint = (V2 $r['joint'] @(0.0, 0.0)); Upp = $upp; Tip = (V2 $r['tip'] @(-1.0, -1.0)); Part = [int]($r['part']) }
}
function ArmLayers([hashtable]$arm) {
    $out = @()
    foreach ($m in [regex]::Matches($arm['layers'], 'SubResource\("([^"]+)"\)')) { $out += , (Layer $sub[$m.Groups[1].Value]) }
    return , $out
}
function FindArm([string]$key) {
    foreach ($id in $sub.Keys) { if ($sub[$id]['key'] -eq "&`"$key`"") { return $sub[$id] } }
    return $null
}
function Pick($layers, [int]$part) { foreach ($l in $layers) { if ($l.Part -eq $part) { return $l } }; return $null }
function Center($l) {
    $s = [KC]::Size($l.Tex)
    return @(((($s[0] / 2.0) - $l.Joint[0]) * $l.Upp[0]), ((($s[1] / 2.0) - $l.Joint[1]) * $l.Upp[1]))
}
function Rot([double[]]$v, [double]$deg) {
    $r = $deg * [Math]::PI / 180.0
    return @(($v[0] * [Math]::Cos($r) - $v[1] * [Math]::Sin($r)), ($v[0] * [Math]::Sin($r) + $v[1] * [Math]::Cos($r)))
}
function Dist([double[]]$a, [double[]]$b) { return [Math]::Sqrt([Math]::Pow($a[0] - $b[0], 2) + [Math]::Pow($a[1] - $b[1], 2)) }

$kn = FindArm 'armKnocked'
$up = FindArm 'armUp'
if ($null -eq $kn -or $null -eq $up) { Write-Output "knockcheck,$name,FAIL,no armKnocked or armUp"; exit 1 }
$kl = ArmLayers $kn
$ul = ArmLayers $up
$kDeg = 0.0; if ($kn['rotation_deg']) { $kDeg = [double]$kn['rotation_deg'] }
$kSword = Pick $kl -1; $kSleeve = Pick $kl 3; $kFist = Pick $kl 4
$uSword = Pick $ul -1; $uSleeve = Pick $ul 3; $uFist = Pick $ul 4
$handAt = V2 $main['hand_at'] @(0.0, 105.0)
$armPart = Layer ($sub[([regex]::Match($main['arm'], 'SubResource\("([^"]+)"\)')).Groups[1].Value])

# skin_in_sword
$skin = [KC]::SkinInSword($kFist.Tex, $kSword.Tex)

# sleeve_w: opaque width (units) at 15/20/25% of the arm length below the shoulder joint, knocked sleeve / arm.png
$armLen = ([KC]::BottomY($armPart.Tex) - $armPart.Joint[1]) * $armPart.Upp[1]
$wk = 0.0; $wa = 0.0
foreach ($f in @(0.15, 0.20, 0.25)) {
    $d = $armLen * $f
    $wk += [KC]::RowCount($kSleeve.Tex, [int][Math]::Round($kSleeve.Joint[1] - $d / $kSleeve.Upp[1])) * $kSleeve.Upp[0]
    $wa += [KC]::RowCount($armPart.Tex, [int][Math]::Round($armPart.Joint[1] + $d / $armPart.Upp[1])) * $armPart.Upp[0]
}
$sleeveW = 0.0; if ($wa -gt 0) { $sleeveW = $wk / $wa }

# fist_w
$kAx = @((($kSword.Tip[0] - $kSword.Joint[0]) * $kSword.Upp[0]), (($kSword.Tip[1] - $kSword.Joint[1]) * $kSword.Upp[1]))
$uAx = @((($uSword.Tip[0] - $uSword.Joint[0]) * $uSword.Upp[0]), (($uSword.Tip[1] - $uSword.Joint[1]) * $uSword.Upp[1]))
$fk = [KC]::PerpWidth($kFist.Tex, $kFist.Upp[0], $kFist.Upp[1], $kAx[0], $kAx[1])
$fu = [KC]::PerpWidth($uFist.Tex, $uFist.Upp[0], $uFist.Upp[1], $uAx[0], $uAx[1])
$fistW = 0.0; if ($fu -gt 0) { $fistW = $fk / $fu }

# blade: fist center -> sword tip, knocked / armUp
$kc = Center $kFist
$kt = @((($kSword.Tip[0] - $kSword.Joint[0]) * $kSword.Upp[0]), (($kSword.Tip[1] - $kSword.Joint[1]) * $kSword.Upp[1]))
$uc = Center $uFist
$ut = @((($uSword.Tip[0] - $uSword.Joint[0]) * $uSword.Upp[0]), (($uSword.Tip[1] - $uSword.Joint[1]) * $uSword.Upp[1]))
$bk = Dist $kc $kt
$bu = Dist $uc $ut
$blade = 0.0; if ($bu -gt 0) { $blade = $bk / $bu }

# reach: rotated fist center vs hand_at
$fc = Rot $kc $kDeg
$hl = [Math]::Sqrt($handAt[0] * $handAt[0] + $handAt[1] * $handAt[1])

# G06f 8433: a pinned picture is measured against the standing fist's centre (rest_fist = hand_at + hand centre), not hand_at
$pin = ($kn['pin_arm'] -eq 'true')
$refLen = $hl
if ($pin) {
    $handPart = Layer ($sub[([regex]::Match($main['hand'], 'SubResource\("([^"]+)"\)')).Groups[1].Value])
    $hc = Center $handPart
    $refLen = [Math]::Sqrt(($handAt[0] + $hc[0]) * ($handAt[0] + $hc[0]) + ($handAt[1] + $hc[1]) * ($handAt[1] + $hc[1]))
}

$reach = 0.0; if ($refLen -gt 0) { $reach = [Math]::Sqrt($fc[0] * $fc[0] + $fc[1] * $fc[1]) / $refLen }

# cap (G06f 8434): how far the knocked sleeve rises past the shoulder joint (shoulder side = Arm-space up, taken into sleeve space) / the same for arm.png
$up2 = Rot @(0.0, -1.0) (-$kDeg)
$capK = [KC]::AxisHeight($kSleeve.Tex, $kSleeve.Joint[0], $kSleeve.Joint[1], $kSleeve.Upp[0], $kSleeve.Upp[1], $up2[0], $up2[1])
$capA = [KC]::AxisHeight($armPart.Tex, $armPart.Joint[0], $armPart.Joint[1], $armPart.Upp[0], $armPart.Upp[1], 0.0, -1.0)
$cap = 1.0; if ($capA -gt 0.001) { $cap = $capK / $capA }

# blobs per layer
$b0 = [KC]::Blobs($kSword.Tex, 30); $b1 = [KC]::Blobs($kSleeve.Tex, 30); $b2 = [KC]::Blobs($kFist.Tex, 30)
$blobsOk = ($b0 -eq 1 -and $b1 -eq 1 -and $b2 -eq 1)

# arm_mid_in (INFO)
$mid = Rot @(($handAt[0] * 0.5), ($handAt[1] * 0.5)) (-$kDeg)
$px = $kSleeve.Joint[0] + $mid[0] / $kSleeve.Upp[0]
$py = $kSleeve.Joint[1] + $mid[1] / $kSleeve.Upp[1]
$midIn = [int][KC]::Opaque($kSleeve.Tex, $px, $py)
$midGap = [KC]::NearestOpaque($kSleeve.Tex, $px, $py) * $kSleeve.Upp[0]

# own layers: textures differ from armUp's
$ownOk = ($kSleeve.Tex -ne $uSleeve.Tex) -and ($kFist.Tex -ne $uFist.Tex)

$fails = @()
if ($skin -gt 5) { $fails += 'skin_in_sword' }
if ($sleeveW -lt 0.90 -or $sleeveW -gt 1.10) { $fails += 'sleeve_w' }
if ($fistW -lt 0.90 -or $fistW -gt 1.15) { $fails += 'fist_w' }
if ($blade -lt 1.00 -or $blade -gt 1.10) { $fails += 'blade' }
$reachLo = 0.90; if ($pin) { $reachLo = 0.95 }
if ($reach -lt $reachLo -or $reach -gt 1.10) { $fails += 'reach' }
if ($pin -and ($cap -lt 0.85 -or $cap -gt 1.05)) { $fails += 'cap' }
if (-not $blobsOk) { $fails += 'blobs' }
if (-not $ownOk) { $fails += 'own_layer' }
$verdict = 'PASS'; if ($fails.Count -gt 0) { $verdict = 'FAIL ' + ($fails -join '+') }
$ci = [Globalization.CultureInfo]::InvariantCulture
$line = 'knockcheck,{0},skin_in_sword={1},sleeve_w={2},fist_w={3},blade={4},reach={5},blobs={6}/{7}/{8},arm_mid_in={9},arm_mid_gap={10},cap={11},{12}' -f $name, $skin, $sleeveW.ToString('0.00', $ci), $fistW.ToString('0.00', $ci), $blade.ToString('0.00', $ci), $reach.ToString('0.00', $ci), $b0, $b1, $b2, $midIn, $midGap.ToString('0.0', $ci), $cap.ToString('0.00', $ci), $verdict
Write-Output $line
# T860 redo (b)/(c) hand-check numbers: fist center to hand_at distance vs 0.3 x sheet fist width, raw blade ratio
if ($env:KC_DEBUG) { $fs = [KC]::Size($kFist.Tex); [Console]::Error.WriteLine(('t860 b: dist={0:0.000} limit={1:0.000}; c: ratio={2:0.0000}' -f (Dist $fc $handAt), (0.3 * $fs[0] * $kFist.Upp[0]), $blade)) }
if ($fails.Count -gt 0) { exit 1 }
