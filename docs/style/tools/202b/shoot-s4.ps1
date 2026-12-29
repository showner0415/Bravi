param([string]$Batch)
Set-Location C:\godot\bravi-arttools
$v = "$env:TEMP\bravi-202b\s4"
New-Item -ItemType Directory -Force "$v\logs" | Out-Null
$o19 = 'res://data/opponents/opponent_19.tres'
$o04 = 'res://data/opponents/opponent_04.tres'
$o01 = 'res://data/opponents/opponent_01.tres'
function Invoke-Shot([string]$Name, [string]$Script, [hashtable]$P) {
	$sw = [Diagnostics.Stopwatch]::StartNew()
	& powershell -NoProfile -ExecutionPolicy Bypass -File "tests\$Script" @(
		$P.GetEnumerator() | ForEach-Object { if ($_.Value -is [bool]) { "-$($_.Key)" } else { "-$($_.Key)"; "$($_.Value)" } }
	) -SkipImport -Shots "$v\$Name" *>&1 | Out-File -Encoding utf8 "$v\logs\$Name.log"
	$log = Get-Content "$v\logs\$Name.log"
	$png = @(Get-ChildItem "$v\$Name" -Filter *.png -Recurse)
	$png | Sort-Object FullName | ForEach-Object { "{0}  {1}" -f (Get-FileHash -LiteralPath $_.FullName -Algorithm SHA256).Hash, $_.Name } | Set-Content -Encoding ASCII "$v\logs\$Name.sha256"
	"$Name png=$($png.Count) sec=$([int]$sw.Elapsed.TotalSeconds) :: " + (($log | Where-Object { $_ -match 'SHOTS OK|^RESULT|^ui-only' }) -join ' | ')
}
switch ($Batch) {
	'opp' {
		Invoke-Shot 'opp-gemma' 'run_opponent_shots.ps1' @{ Opponent = $o19 }
		Invoke-Shot 'opp-gemma-sil' 'run_opponent_shots.ps1' @{ Opponent = $o19; Sil = $true }
		Invoke-Shot 'opp-gemma-stages' 'run_opponent_shots.ps1' @{ Opponent = $o19; Stages = $true }
		Invoke-Shot 'opp-serafina' 'run_opponent_shots.ps1' @{ Opponent = $o04 }
		Invoke-Shot 'opp-bartolo' 'run_opponent_shots.ps1' @{ Opponent = $o01 }
	}
	'pat1' {
		foreach ($t in 1, 4, 5) { Invoke-Shot "pat-gemma-t$t" 'run_pattern_shots.ps1' @{ Only = 'opponent_19'; Tier = "$t" } }
	}
	'pat2' {
		foreach ($s in 'piazza', 'alley', 'court') { Invoke-Shot "pat-gemma-t1-$s" 'run_pattern_shots.ps1' @{ Only = 'opponent_19'; Tier = '1'; Stage = $s } }
	}
	'ui' { Invoke-Shot 'ui-gemma' 'run_ui_shots.ps1' @{ Filter = 'select-gemma' } }
	'feel' { Invoke-Shot 'feel-M' 'run_feel_shots.ps1' @{ Group = 'M' } }
	'patall' { Invoke-Shot 'pat-all' 'run_pattern_shots.ps1' @{} }
}
