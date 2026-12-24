param(
  [Parameter(Mandatory = $true)][string]$Before,      # shots folder before the fix (r0)
  [Parameter(Mandatory = $true)][string]$After,       # shots folder after the fix (rN)
  [Parameter(Mandatory = $true)][string]$LogBefore,   # headless log with the M lines of the "before" run
  [Parameter(Mandatory = $true)][string]$LogAfter,    # same for the "after" run
  [Parameter(Mandatory = $true)][string]$Out,         # judge folder root; one sub folder per opponent
  [string[]]$Only = @(),                              # opponent names (default: all in the values file)
  [string]$Values = '',                               # default: fistjudge-M.psd1 next to this script
  [string]$Repo = ''                                  # default: three folders above this script
)
# Plan G06g 8463 (ASCII only: Windows PowerShell 5.1 reads BOM-less files as ANSI).
#   fistjudge.ps1 -Before shots\r0 -After shots\r1 -LogBefore r0.log -LogAfter r1.log -Out judge\r1 [-Only guglielmo]
# Per opponent and per parry kind (thrust, slash) it writes into <Out>\<name>\:
#   <kind>-before-1x.png / <kind>-after-1x.png   whole shot with the gauge title band covered grey (no name)
#   <kind>-before-3x.png / <kind>-after-3x.png   crop of the fist_box union (+Pad), enlarged by Zoom, same crop for both
#   <kind>-pair-3x.png                           before (left) and after (right) side by side
# fist_box comes from the INFO field "fist_box=x0,y0,x1,y1" of the M line (feel,M4-bartolo-parry,...,fist_box=...,PASS) of each log.
# A kind whose M line / PNG / fist_box is missing is reported as "warn" and skipped. Output lines: fistjudge,<name>,<kind>,files=n | fistjudge,warn,...
# Exit codes: 0 done (warnings allowed), 1 bad input.
$ErrorActionPreference = 'Stop'
# $PSScriptRoot is empty inside param() defaults under "powershell -File" (5.1), so the defaults are filled here.
if (-not $Values) { $Values = Join-Path $PSScriptRoot 'fistjudge-M.psd1' }
if (-not $Repo) { $Repo = Join-Path $PSScriptRoot '..\..\..' }
$Repo = [IO.Path]::GetFullPath($Repo).TrimEnd('\')
Add-Type -AssemblyName System.Drawing
$cfg = Import-PowerShellDataFile $Values
$zoom = [int]$cfg.Zoom; $pad = [int]$cfg.Pad; $band = $cfg.NameBand; $grey = $cfg.BandGrey
function Read-Boxes([string]$log) {
  $h = @{}
  if (-not (Test-Path -LiteralPath $log)) { [Console]::Error.WriteLine("fistjudge: missing log $log"); exit 1 }
  foreach ($ln in Get-Content -LiteralPath $log) {
    if ($ln -match '^feel,(M\d+)-[^,]*,') {
      $mk = $Matches[1]
      if ($ln -notmatch 'fist_box=(-?[\d.]+),(-?[\d.]+),(-?[\d.]+),(-?[\d.]+)') { continue }
      $ci = [Globalization.CultureInfo]::InvariantCulture
      $h[$mk] = @([double]::Parse($Matches[1], $ci), [double]::Parse($Matches[2], $ci), [double]::Parse($Matches[3], $ci), [double]::Parse($Matches[4], $ci))
    }
  }
  return $h
}
function Find-Shot([string]$dir, [int]$n) {
  if (-not (Test-Path -LiteralPath $dir)) { return $null }
  return Get-ChildItem -LiteralPath $dir -Filter "M$n-*.png" | Where-Object { $_.Name -match "^M$n-" } | Select-Object -First 1
}
function Save-Band([string]$src, [string]$dst) {
  $b = New-Object System.Drawing.Bitmap($src)
  try {
    $g = [System.Drawing.Graphics]::FromImage($b)
    $br = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb($grey[0], $grey[1], $grey[2]))
    $g.FillRectangle($br, $band[0], $band[1], $band[2] - $band[0] + 1, $band[3] - $band[1] + 1); $g.Dispose(); $br.Dispose()
    $b.Save($dst, [System.Drawing.Imaging.ImageFormat]::Png)
  } finally { $b.Dispose() }
}
function Save-Crop([string]$src, [int[]]$box, [string]$dst) {
  $b = New-Object System.Drawing.Bitmap($src)
  try {
    $x0 = [Math]::Max(0, $box[0]); $y0 = [Math]::Max(0, $box[1]); $x1 = [Math]::Min($b.Width - 1, $box[2]); $y1 = [Math]::Min($b.Height - 1, $box[3])
    $w = $x1 - $x0 + 1; $h = $y1 - $y0 + 1
    $o = New-Object System.Drawing.Bitmap(($w * $zoom), ($h * $zoom), [System.Drawing.Imaging.PixelFormat]::Format32bppArgb)
    $g = [System.Drawing.Graphics]::FromImage($o)
    $g.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::NearestNeighbor; $g.PixelOffsetMode = [System.Drawing.Drawing2D.PixelOffsetMode]::Half
    $g.DrawImage($b, (New-Object System.Drawing.Rectangle(0, 0, ($w * $zoom), ($h * $zoom))), (New-Object System.Drawing.Rectangle($x0, $y0, $w, $h)), [System.Drawing.GraphicsUnit]::Pixel)
    $g.Dispose(); $o.Save($dst, [System.Drawing.Imaging.ImageFormat]::Png); $o.Dispose()
  } finally { $b.Dispose() }
}
function Save-Pair([string]$l, [string]$r, [string]$dst) {
  $a = New-Object System.Drawing.Bitmap($l); $b = New-Object System.Drawing.Bitmap($r)
  try {
    $o = New-Object System.Drawing.Bitmap(($a.Width + $b.Width + 12), ([Math]::Max($a.Height, $b.Height)))
    $g = [System.Drawing.Graphics]::FromImage($o); $g.Clear([System.Drawing.Color]::FromArgb($grey[0], $grey[1], $grey[2]))
    $g.DrawImage($a, 0, 0, $a.Width, $a.Height); $g.DrawImage($b, ($a.Width + 12), 0, $b.Width, $b.Height); $g.Dispose()
    $o.Save($dst, [System.Drawing.Imaging.ImageFormat]::Png); $o.Dispose()
  } finally { $a.Dispose(); $b.Dispose() }
}
$boxB = Read-Boxes $LogBefore; $boxA = Read-Boxes $LogAfter
$beforeP = [IO.Path]::GetFullPath($Before); $afterP = [IO.Path]::GetFullPath($After); $outRoot = [IO.Path]::GetFullPath($Out)
$names = @($cfg.Opponents | ForEach-Object { $_.Name })
foreach ($o in $Only) { if ($names -notcontains $o) { [Console]::Error.WriteLine("fistjudge: '$o' is not in $Values"); exit 1 } }
foreach ($op in $cfg.Opponents) {
  if ($Only.Count -gt 0 -and $Only -notcontains $op.Name) { continue }
  foreach ($kind in @('thrust', 'slash')) {
    $n = [int]$op[($kind.Substring(0, 1).ToUpper() + $kind.Substring(1))]
    $key = "M$n"
    $fb = Find-Shot $beforeP $n; $fa = Find-Shot $afterP $n
    if (-not $fb -or -not $fa) { "fistjudge,warn,$($op.Name),$kind,missing PNG for $key"; continue }
    if (-not $boxB.ContainsKey($key) -or -not $boxA.ContainsKey($key)) { "fistjudge,warn,$($op.Name),$kind,no fist_box in the log for $key"; continue }
    $dir = Join-Path $outRoot $op.Name; New-Item -ItemType Directory -Force -Path $dir | Out-Null
    $bb = $boxB[$key]; $ba = $boxA[$key]
    $u = @([int]([Math]::Floor([Math]::Min($bb[0], $ba[0])) - $pad), [int]([Math]::Floor([Math]::Min($bb[1], $ba[1])) - $pad), [int]([Math]::Ceiling([Math]::Max($bb[2], $ba[2])) + $pad), [int]([Math]::Ceiling([Math]::Max($bb[3], $ba[3])) + $pad))
    Save-Band $fb.FullName (Join-Path $dir "$kind-before-1x.png"); Save-Band $fa.FullName (Join-Path $dir "$kind-after-1x.png")
    Save-Crop $fb.FullName $u (Join-Path $dir "$kind-before-3x.png"); Save-Crop $fa.FullName $u (Join-Path $dir "$kind-after-3x.png")
    Save-Pair (Join-Path $dir "$kind-before-3x.png") (Join-Path $dir "$kind-after-3x.png") (Join-Path $dir "$kind-pair-3x.png")
    "fistjudge,$($op.Name),$kind,$key,files=5,crop=$($u -join ',')"
  }
}
exit 0
