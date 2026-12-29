# plan 202b check (3): T166 box formula (bare top + foot, piece boxes) rank of her height among human opponents (boar and borrowed bodies excluded).
# powershell -File formula19.ps1 [-Art <her art json/tres>] [-Height <her height>]
param([string]$Repo = 'C:\godot\bravi-arttools', [string]$Art = '', [double]$Height = 0)
. (Join-Path $PSScriptRoot 'lib202b.ps1')
function Get-ArtHeight($a) { $lb = [P202]::Load($a.parts.legs.File); (-$a.neck[1] + $a.parts.head.J[1] * $a.parts.head.U[1]) + ($lb.H - $a.parts.legs.J[1]) * $a.parts.legs.U[1] }
$rows = @(Get-Column $Repo | Where-Object { -not $_.Aim } | ForEach-Object { @{ n = "$($_.Id) $($_.Name)"; h = (Get-ArtHeight $_.Art) } })
$mine = $Height; if ($Art) { $mine = Get-ArtHeight (Read-Art202 $Art $Repo) }; if ($mine -eq 0) { $mine = 532.1 }
$rows += @{ n = '19 gemma'; h = $mine }
($rows | Sort-Object { $_.h } | ForEach-Object { "$($_.n) $(F202 $_.h 1)" }) -join ' | '
$small = @($rows | Where-Object { $_.n -ne '19 gemma' -and $_.h -lt $mine }).Count; $big = @($rows | Where-Object { $_.n -ne '19 gemma' -and $_.h -gt $mine }).Count
$sorted = @($rows | Where-Object { $_.n -ne '19 gemma' } | ForEach-Object { $_.h } | Sort-Object)
$lo = @($sorted | Where-Object { $_ -lt $mine })[-1]; $hi = @($sorted | Where-Object { $_ -gt $mine })[0]
"formula19,height=$(F202 $mine 2),small=$small (>=7),big=$big (>=10),n=$($rows.Count),neighbours=$(F202 $lo 1)/$(F202 $hi 1) (gap >= 1.0),band 531.5..532.7=$($mine -ge 531.5 -and $mine -le 532.7)"
