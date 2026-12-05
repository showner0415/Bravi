# Golden compare that allows only added flag marks (plan 092 decision 2186). ASCII only, PowerShell 5.1.
# Per line: same line count; per comma column, pieces split by '|' lose the -Strip prefixes, then must equal the old column.
# Each stripped piece must be backed by an old piece in the same column: story.act.N <- story.open./story.done., story.end.<id>.<e> <- story.done.<id>.<first>.<e>.<n>.
param(
	[Parameter(Mandatory = $true)][string]$OldDir,
	[Parameter(Mandatory = $true)][string]$NewDir,
	[Parameter(Mandatory = $true)][string]$Files,
	[string]$Strip = 'story.act.,story.end.'
)

$ErrorActionPreference = 'Stop'
$prefixes = @($Strip -split ',' | Where-Object { $_ -ne '' })
$utf8 = New-Object System.Text.UTF8Encoding($false)
$allOk = $true

function Get-Lines([string]$path) {
	$text = [System.IO.File]::ReadAllText($path, $utf8)
	$lines = $text -split "`n"
	if ($lines.Count -gt 0 -and $lines[$lines.Count - 1] -eq '') {
		$lines = $lines[0..($lines.Count - 2)]
	}
	return @($lines | ForEach-Object { $_.TrimEnd("`r") })
}

function Test-Stripped([string]$piece) {
	foreach ($p in $prefixes) {
		if ($piece.StartsWith($p)) { return $true }
	}
	return $false
}

# Returns '' when the added piece is backed by the old column, else a reason.
function Test-Backed([string]$piece, [string[]]$oldPieces) {
	if ($oldPieces -contains $piece) { return "already in old line: $piece" }
	if ($piece.StartsWith('story.act.')) {
		foreach ($o in $oldPieces) {
			if ($o.StartsWith('story.open.') -or $o.StartsWith('story.done.')) { return '' }
		}
		return "no open/done piece for $piece"
	}
	if ($piece.StartsWith('story.end.')) {
		$tail = $piece.Substring('story.end.'.Length).Split('.')
		if ($tail.Count -ne 2) { return "bad end piece $piece" }
		foreach ($o in $oldPieces) {
			if ($o.StartsWith('story.done.')) {
				$d = $o.Substring('story.done.'.Length).Split('.')
				if ($d.Count -eq 4 -and $d[0] -eq $tail[0] -and $d[2] -eq $tail[1]) { return '' }
			}
		}
		return "no done piece for $piece"
	}
	return "unknown stripped piece $piece"
}

foreach ($name in @($Files -split ',' | Where-Object { $_ -ne '' })) {
	$oldPath = Join-Path $OldDir $name
	$newPath = Join-Path $NewDir $name
	if (-not (Test-Path $oldPath) -or -not (Test-Path $newPath)) {
		Write-Output "markbad,$name,0,missing file"
		Write-Output "markdiff,$name,0,0,0,FAIL"
		$allOk = $false
		continue
	}
	$oldBytes = [System.IO.File]::ReadAllBytes($oldPath)
	$newBytes = [System.IO.File]::ReadAllBytes($newPath)
	$same = ($oldBytes.Length -eq $newBytes.Length)
	if ($same) {
		for ($i = 0; $i -lt $oldBytes.Length; $i++) {
			if ($oldBytes[$i] -ne $newBytes[$i]) { $same = $false; break }
		}
	}
	$oldLines = Get-Lines $oldPath
	$newLines = Get-Lines $newPath
	if ($same) {
		Write-Output "markdiff,$name,$($newLines.Count),0,0,SAME"
		continue
	}
	$bad = New-Object System.Collections.ArrayList
	$changed = 0
	$first = 0
	if ($oldLines.Count -ne $newLines.Count) {
		[void]$bad.Add(@(0, "line count $($oldLines.Count) vs $($newLines.Count)"))
	} else {
		for ($n = 0; $n -lt $newLines.Count; $n++) {
			if ($oldLines[$n] -ceq $newLines[$n]) { continue }
			$changed++
			if ($first -eq 0) { $first = $n + 1 }
			$oldCols = $oldLines[$n].Split(',')
			$newCols = $newLines[$n].Split(',')
			if ($oldCols.Count -ne $newCols.Count) {
				[void]$bad.Add(@(($n + 1), "column count $($oldCols.Count) vs $($newCols.Count)"))
				continue
			}
			$reason = ''
			for ($c = 0; $c -lt $newCols.Count -and $reason -eq ''; $c++) {
				if ($oldCols[$c] -ceq $newCols[$c]) { continue }
				$oldPieces = @($oldCols[$c].Split('|'))
				$kept = New-Object System.Collections.ArrayList
				foreach ($piece in $newCols[$c].Split('|')) {
					if (Test-Stripped $piece) {
						$why = Test-Backed $piece $oldPieces
						if ($why -ne '') { $reason = "col $c " + $why; break }
					} else {
						[void]$kept.Add($piece)
					}
				}
				if ($reason -ne '') { break }
				$keptText = if ($kept.Count -eq 0) { '-' } else { $kept -join '|' }
				$oldText = if ($oldCols[$c] -eq '') { '-' } else { $oldCols[$c] }
				if ($keptText -cne $oldText -and -not ($kept.Count -eq 0 -and $oldCols[$c] -eq '')) {
					$reason = "col $c differs beyond marks"
				}
			}
			if ($reason -ne '') { [void]$bad.Add(@(($n + 1), $reason)) }
		}
	}
	if ($bad.Count -eq 0) {
		Write-Output "markdiff,$name,$($newLines.Count),$changed,$first,MARKS"
	} else {
		Write-Output "markdiff,$name,$($newLines.Count),$changed,$first,FAIL"
		$shown = 0
		foreach ($b in $bad) {
			if ($shown -ge 3) { break }
			Write-Output "markbad,$name,$($b[0]),$($b[1])"
			$shown++
		}
		$allOk = $false
	}
}

if ($allOk) {
	Write-Output 'MARKDIFF OK'
	exit 0
}
Write-Output 'MARKDIFF FAIL'
exit 1
