param([string]$Sheet = '', [string]$Out = '')
# Plan G06d: Vincenza's knocked-aside arm sheet (docs/style/generated/G06d-vincenza-arm1-t2.png) draws the skin shadow lighter than her armUp pieces
# (up to 23 per channel), so the arm would change colour for the 0.225 s it shows. Move only that shadow tone onto the armUp skin shadow:
# DCAB84 -> DB9F71, same weighting as recolor-vincenza.ps1 (full within RGB distance 0.05, feathered to 0 at 0.08). The result is the sheet that
# cutarms-G06d-vincenza.psd1 cuts (docs/style/basis/vincenza-arms-knocked.png). Nothing else on the sheet is touched; it draws no studded band.
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot 'paths.ps1')
if (-not $Sheet) { $Sheet = Join-Path $BraviRepo 'docs\style\generated\G06d-vincenza-arm1-t2.png' }
if (-not $Out) { $Out = Join-Path $BraviRepo 'docs\style\basis\vincenza-arms-knocked.png' }
Add-Type -AssemblyName System.Drawing
if (-not ('Recol' -as [type])) {
  # The pixel routine lives in recolor-vincenza.ps1; take its class instead of keeping a second copy.
  $src = Join-Path $PSScriptRoot 'recolor-vincenza.ps1'
  $code = [regex]::Match((Get-Content -Raw $src), "(?s)-TypeDefinition @'\r?\n(.*?)\r?\n'@").Groups[1].Value
  Add-Type -ReferencedAssemblies System.Drawing -TypeDefinition $code
}
$c = [Recol]::Run($Sheet, $Out, [int[]]@(0xDC, 0xAB, 0x84), [int[]]@(0xDB, 0x9F, 0x71), 0.05, 0.08, [int[]]@(0, 0, 1535, 1023))
"skin shadow DCAB84 -> DB9F71: $($c[0]) px"
"sha256 $((Get-FileHash $Out -Algorithm SHA256).Hash)"
