# Plan 079 decision 2268: day-keyed golden compare (does not run Godot). ASCII only, PowerShell 5.1.
# story_walk_*: lines starting with walk, or digest, are keyed by (kind, hand = col 2, day = col 3). tale_walk_*: lines whose col 2 is an integer are keyed by (hand = col 1, day = col 2).
# -SkipFrame: story walk, lines are compared without the frame columns (col 10 on); digest, lines stay byte for byte.
# Other lines (summaries) are compared as a multiset and only counted. Prints one golddays line per file and a final RESULT line.
param(
	[Parameter(Mandatory = $true)][string]$Before,
	[Parameter(Mandatory = $true)][string]$After,
	[int]$MinDay = 18,
	[switch]$SkipFrame
)

$ErrorActionPreference = 'Stop'
$utf8 = New-Object System.Text.UTF8Encoding($false)
$names = @('story_walk_100.txt', 'tale_walk_100.txt', 'tale_walk_100_nostory.txt', 'story_walk_500.txt')
$allOk = $true

# Returns @{ keyed = Dictionary key -> line; days = Dictionary key -> day; other = Dictionary line -> count }.
function Read-Golden([string]$path, [bool]$isStory) {
	$keyed = New-Object 'System.Collections.Generic.Dictionary[string,string]'
	$days = New-Object 'System.Collections.Generic.Dictionary[string,int]'
	$other = New-Object 'System.Collections.Generic.Dictionary[string,int]'
	foreach ($raw in [System.IO.File]::ReadAllLines($path, $utf8)) {
		$line = $raw.TrimEnd("`r")
		if ($line -eq '') { continue }
		$cols = $line.Split(',')
		$key = ''
		$day = 0
		if ($isStory) {
			if (($cols[0] -ceq 'walk' -or $cols[0] -ceq 'digest') -and $cols.Count -ge 3 -and [int]::TryParse($cols[2], [ref]$day)) {
				$key = $cols[0] + '|' + $cols[1] + '|' + $cols[2]
			}
		} else {
			if ($cols.Count -ge 2 -and [int]::TryParse($cols[1], [ref]$day)) {
				$key = $cols[0] + '|' + $cols[1]
			}
		}
		if ($key -ne '') {
			if ($SkipFrame -and $isStory -and $cols[0] -ceq 'walk' -and $cols.Count -gt 9) {
				$line = [string]::Join(',', $cols[0..8])
			}
			$keyed[$key] = $line
			$days[$key] = $day
		} else {
			if ($other.ContainsKey($line)) { $other[$line] = $other[$line] + 1 } else { $other[$line] = 1 }
		}
	}
	return @{ keyed = $keyed; days = $days; other = $other }
}

foreach ($name in $names) {
	$oldPath = Join-Path $Before $name
	$newPath = Join-Path $After $name
	if (-not (Test-Path $oldPath) -or -not (Test-Path $newPath)) {
		Write-Output "golddays,$name,first,-,last,-,keys,-1,other,-1,missing file"
		$allOk = $false
		continue
	}
	$isStory = $name.StartsWith('story_walk')
	$old = Read-Golden $oldPath $isStory
	$new = Read-Golden $newPath $isStory
	$diffKeys = 0
	$first = 0
	$last = 0
	$seen = New-Object 'System.Collections.Generic.HashSet[string]'
	foreach ($k in $old.keyed.Keys) { [void]$seen.Add($k) }
	foreach ($k in $new.keyed.Keys) { [void]$seen.Add($k) }
	foreach ($k in $seen) {
		$inOld = $old.keyed.ContainsKey($k)
		$inNew = $new.keyed.ContainsKey($k)
		$differs = (-not $inOld) -or (-not $inNew) -or ($old.keyed[$k] -cne $new.keyed[$k])
		if (-not $differs) { continue }
		$diffKeys++
		$d = if ($inNew) { $new.days[$k] } else { $old.days[$k] }
		if ($first -eq 0 -or $d -lt $first) { $first = $d }
		if ($d -gt $last) { $last = $d }
	}
	$diffOther = 0
	$lines = New-Object 'System.Collections.Generic.HashSet[string]'
	foreach ($k in $old.other.Keys) { [void]$lines.Add($k) }
	foreach ($k in $new.other.Keys) { [void]$lines.Add($k) }
	foreach ($k in $lines) {
		$a = 0
		$b = 0
		if ($old.other.ContainsKey($k)) { $a = $old.other[$k] }
		if ($new.other.ContainsKey($k)) { $b = $new.other[$k] }
		$diffOther += [Math]::Abs($a - $b)
	}
	$firstText = if ($diffKeys -eq 0) { '-' } else { "$first" }
	$lastText = if ($diffKeys -eq 0) { '-' } else { "$last" }
	Write-Output "golddays,$name,first,$firstText,last,$lastText,keys,$diffKeys,other,$diffOther"
	if ($diffKeys -gt 0 -and $first -lt $MinDay) { $allOk = $false }
}

if ($allOk) {
	Write-Output 'RESULT: OK'
	exit 0
}
Write-Output 'RESULT: EARLY'
exit 1
