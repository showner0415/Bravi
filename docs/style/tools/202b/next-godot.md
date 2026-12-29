# 202b S0 — 고친 견본의 Godot 확인

**두 번째 탐침(2026-12-29)까지 끝.** 값은 `measure-S0.txt` "Godot 탐침 2" 절. 걸린 것은 가슴 종이 넓이 하나(0.984% > 0.61%).

## 남은 것
- 종이 넓이: 종이 설정을 줄여 다시 굽고 `mVest.ps1`(스케치를 고치는 일 — 메인이 정함).
- 1단 고리 ⑲: 모형뿐. 실측은 S4(그림이 데이터에 든 뒤 패턴 장).
- 눈 판정: `%TEMP%\eye4\`(열쇠 `%TEMP%\bravi-style\202b\s0\eye4-key.txt`), 사용자 판은 `%TEMP%\bravi-202b\s0-show.html`.

## 명령
```powershell
# 1. 차례(백그라운드, TURN 알림). 끝나면(실패해도) -Release
powershell -ExecutionPolicy Bypass -File C:\godot\bravi\tests\wait_turn.ps1 -Name art202b -MaxWaitSec 0
# 2. 조각이 %TEMP%에 없으면 S0-STATE.md "굽기 · 자르기"부터.
# 3. 탐침 (창이 뜬다 — --headless 안 됨. .gdignore 폴더의 스크립트가 --script로 그대로 돈다)
Set-Location C:\godot\bravi-arttools
. .\tests\godot_path.ps1; $godot = Find-Godot ''
$s0 = "$env:TEMP\bravi-style\202b\s0"
& $godot --path C:\godot\bravi-arttools --script C:\godot\bravi-arttools\docs\style\tools\202b\probe_v0.gd -- --out="$s0\probe" --art="$s0\gemma_art_sketch.json" --bow-head=22
# 4. 재기 ($s0\v는 빈 폴더 — 패턴 장이 없으면 ring 줄이 빈다)
powershell -ExecutionPolicy Bypass -File docs\style\tools\202b\measure-v0.ps1 -V "$s0\v" -ProbeDir "$s0\probe" -SwordPng "$s0\pieces\sword.png" -SwordJointTip 'joint=36/299,tip=36/4.4' > "$s0\measure-probe.txt"
powershell -ExecutionPolicy Bypass -File docs\style\tools\202b\mReach.ps1 -Art "$s0\gemma_art_sketch.json" -Meta "$s0\probe\meta.json"
```

`thrust_rec`의 칼끝 x(⑭ᵍⓔ②)는 `measure-v0.ps1`이 내지 않아 `meta.json`의 `tip`에서 읽었다.
