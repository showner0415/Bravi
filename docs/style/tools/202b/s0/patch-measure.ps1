$f = 'C:\godot\bravi-arttools\docs\style\tools\202b\measure-v0.ps1'
$t = [IO.File]::ReadAllText($f)
function Rep([string]$a, [string]$b) { if (-not $script:t.Contains($a)) { throw "missing: $a" }; $script:t = $script:t.Replace($a, $b) }
Rep "`$ErrorActionPreference = 'Stop'" ("param([string]`$V = `"`$env:TEMP\bravi-202b\v0`", [string]`$SwordPng = 'C:\godot\bravi-arttools\assets\art\opponents\serafina\sword.png', [string]`$SwordJointTip = 'joint=59/345,tip=58.5/3.5', [string]`$ProbeDir = '')`r`n`$ErrorActionPreference = 'Stop'")
Rep '$v = "$env:TEMP\bravi-202b\v0"; $p = "$v\probe"' '$v = $V; $p = "$v\probe"; if ($ProbeDir) { $p = $ProbeDir }'
Rep "-Filter '*-engage.png' | Sort-Object Name" "-Filter '*-engage.png' -ErrorAction SilentlyContinue | Sort-Object Name"
Rep "[Drawing.Bitmap]::new('C:\godot\bravi-arttools\assets\art\opponents\serafina\sword.png')" '[Drawing.Bitmap]::new($SwordPng)'
Rep '"sword_png,$($sw.Width)x$($sw.Height),joint=59/345,tip=58.5/3.5"' '"sword_png,$($sw.Width)x$($sw.Height),$SwordJointTip"'
$add = @'

"## work 1 additions: pose D head line (head point inside head row 0..240, margin >= 5.1), pose G blade view difference, pose H shoulder change"
foreach ($d in 'engage','close') { foreach ($k in 'idle','thrust','cutl','cutr','big','double','p','q','bow') { $n = "$k-$d"
  if ($meta.$n.head_pt) { $y = [double]$meta.$n.head_pt[1]; $src = 'contact_point' } else { $y = ($S[$n].head[5] + $S[$n].head[6]) / 2; $src = 'head mask box' }
  "poseD,$n,headPtY=$(F $y),margin=$(F (240 - $y)),ok=$((240 - $y) -ge 5.1),source=$src" } }
function Get-Free($pose, [string[]]$classes) { $body = [Img]::Or([Img]::Or((Get-M $pose 'head'), (Get-M $pose 'torso')), [Img]::Or([Img]::Or((Get-M $pose 'legs'), (Get-M $pose 'sleeve')), (Get-M $pose 'fist')))
  $m = Get-M $pose $classes[0]; for ($i = 1; $i -lt $classes.Count; $i++) { $m = [Img]::Or($m, (Get-M $pose $classes[$i])) }; $free = [Img]::Sub($m, $body); if ([Img]::Stat($free)[0] -gt 0) { [Img]::Extent($free) } else { 0 } }
foreach ($d in 'engage','close') { $pb = Get-Free "p-$d" @('blade'); $tb = Get-Free "thrust-$d" @('blade','sword'); "pvt,bg,$d,p_blade=$(F $pb),thrust_weapon=$(F $tb),diff=$(F ($pb - $tb))" }
$hd = @{}; foreach ($k in 'idle','q') { $t2 = Get-M "$k-engage" 'torso'; $ts = [Img]::Stat($t2); $tops = foreach ($fr in 0.15, 0.85) { $x = [int]($ts[3] + $fr * ($ts[4] - $ts[3])); $y = 0; while ($y -lt 720 -and -not $t2[$y*1280+$x]) { $y++ }; $y }; $hd[$k] = $tops[1] - $tops[0] }
"poseH2,q,shoulder_diff_change_from_idle=$($hd.q - $hd.idle) (<=2)"
'@
$t = $t.TrimEnd() + "`r`n" + $add + "`r`n"
[IO.File]::WriteAllText($f, $t, (New-Object Text.UTF8Encoding($false)))
'patched'
