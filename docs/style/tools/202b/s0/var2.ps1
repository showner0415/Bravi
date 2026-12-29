$src = [IO.File]::ReadAllText('C:\godot\bravi-arttools\docs\style\tools\202b\mStraight.ps1', [Text.Encoding]::UTF8)
$head = $src.Substring(0, $src.IndexOf('if ($SelfCheck)')) -replace '(?m)^param\(.*$', '$Repo=''C:\godot\bravi-arttools''; $Out=''''; $Json='''''
Invoke-Expression $head
$a = Read-Art "$Repo\data\opponents\boar_art.tres"; $torso = Render @(, @{ P = $a.torso; At = @(0, 0) })
$hits = @()
foreach ($lo in 36..52) { foreach ($hi in 80..100) { $l = $torso.SlopeSide(1, $lo, $hi, -1); $r = $torso.SlopeSide(1, $lo, $hi, 1); if ([Math]::Abs($l - 12.3) -lt 0.06 -and [Math]::Abs($r - 13.4) -lt 0.06) { $hits += "$lo..$hi" } } }
"boar 0.15-0.32 hits: $($hits -join ' ')"
