# plan 202b v1.12: rebuild %TEMP%\bravi-style\202b inputs that are not in git (s0\probe, s5\gemma_art_final.json, s5\pieces, s5\helpers.ps1)
# from the committed gemma_art.tres / assets and the V0 probe. Generation 0, Godot 0.
$ErrorActionPreference = 'Stop'
$t = $PSScriptRoot; $repo = [IO.Path]::GetFullPath("$t\..\..\..\..")
. "$t\lib202b.ps1"
$root = "$env:TEMP\bravi-style\202b"; $u = New-Object Text.UTF8Encoding($false)
$v0 = "$env:TEMP\bravi-202b\v0\probe"; $pr = "$root\s0\probe"; $s5 = "$root\s5"; $pc = "$s5\pieces"
New-Item -ItemType Directory -Force $pr, $pc | Out-Null
Copy-Item "$v0\meta.json", "$v0\*@*.png" $pr -Force
Copy-Item "$repo\assets\art\opponents\gemma\*.png" $pc -Force
Copy-Item "$t\helpers.ps1" "$s5\helpers.ps1" -Force

$tres = "$repo\data\opponents\gemma_art.tres"
$a = Read-Art202 $tres $repo
# "part" of each arm layer (Read-Art202 drops it), by texture name
$ext = @{}; $part = @{}; $tex = $null
foreach ($l in [IO.File]::ReadAllLines($tres, [Text.Encoding]::UTF8)) {
  if ($l -match '^\[ext_resource .*path="res://([^"]+)".* id="([^"]+)"') { $ext[$Matches[2]] = [IO.Path]::GetFileNameWithoutExtension($Matches[1]) }
  elseif ($l -match '^\[') { $tex = $null }
  elseif ($l -match '^texture = ExtResource\("([^"]+)"\)') { $tex = $ext[$Matches[1]] }
  elseif ($l -match '^part = (-?\d+)' -and $tex) { $part[$tex] = [int]$Matches[1] }
}
function Rec($p) { $r = [ordered]@{ file = ("$pc\$($p.name).png" -replace '\\', '/'); joint = $p.J; upp = $p.U }; if ($p.T) { $r.tip = $p.T }; $r }
$parts = [ordered]@{}; foreach ($n in $a.parts.Keys | Sort-Object) { $parts[$n] = Rec $a.parts[$n] }
$arms = @(foreach ($k in $a.arms.Keys | Sort-Object) {
  $layers = @(foreach ($l in $a.arms[$k].layers) { $r = Rec $l; if ($part.ContainsKey($l.name)) { $r.part = $part[$l.name] }; $r })
  [ordered]@{ key = $k; rotation = $a.arms[$k].rot; layers = $layers } })
$json = [ordered]@{ neck = $a.neck; shoulder = $a.shoulder; hand_at = $a.hand_at; sword_at = $a.sword_at; hat_at = $a.hat_at; parts = $parts; arms = $arms }
[IO.File]::WriteAllText("$s5\gemma_art_final.json", ($json | ConvertTo-Json -Depth 8), $u)

# check (a): json and tres read back to the same values
function Flat($art) {
  $f = { param($p) "$($p.name) J=$($p.J -join ',') U=$($p.U -join ',') T=$($p.T -join ',')" }
  $o = @(foreach ($k in 'neck', 'shoulder', 'hand_at', 'sword_at', 'hat_at') { "$k=$($art[$k] -join ',')" })
  $o += @(foreach ($n in $art.parts.Keys | Sort-Object) { "part $n " + (& $f $art.parts[$n]) })
  $o += @(foreach ($k in $art.arms.Keys | Sort-Object) { "arm $k rot=$($art.arms[$k].rot)"; foreach ($l in $art.arms[$k].layers) { "  " + (& $f $l) } })
  $o
}
$x = @(Flat $a); $y = @(Flat (Read-Art202 "$s5\gemma_art_final.json" $repo))
$diff = @(Compare-Object $x $y -SyncWindow 0)
"(a) values: lines=$($x.Count)/$($y.Count) diff=$($diff.Count)"; $diff

# check (b): compose from tres and from json gives identical pixels
Add-Type -AssemblyName System.Drawing
function PixHash($f) { $b = New-Object Drawing.Bitmap($f); $d = $b.LockBits((New-Object Drawing.Rectangle(0, 0, $b.Width, $b.Height)), 'ReadOnly', 'Format32bppArgb'); $px = New-Object byte[] ($d.Stride * $b.Height); [Runtime.InteropServices.Marshal]::Copy($d.Scan0, $px, 0, $px.Length); $b.UnlockBits($d); $b.Dispose(); [Convert]::ToBase64String([Security.Cryptography.SHA256]::Create().ComputeHash($px)) }
foreach ($s in @(@('tres', $tres), @('json', "$s5\gemma_art_final.json"))) {
  foreach ($n in 'idle', 'p') { & powershell -NoProfile -ExecutionPolicy Bypass -File "$t\compose.ps1" -Art $s[1] -Out "$s5\check-$($s[0])" -BowHead 22 -Color -Only $n | Out-Null; if ($LASTEXITCODE) { throw "compose $($s[0])" } }
}
$files = @(Get-ChildItem "$s5\check-tres" -Filter *.png)
$bad = @($files | Where-Object { (PixHash $_.FullName) -ne (PixHash "$s5\check-json\$($_.Name)") })
"(b) compose: files=$($files.Count) different=$($bad.Count) $($bad.Name -join ' ')"
"(c) sword joint=$($a.parts.sword.J -join '/') tip=$($a.parts.sword.T -join '/')"
