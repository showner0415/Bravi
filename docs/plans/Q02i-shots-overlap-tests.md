# 계획 Q02i — 테스트 조각과 뒤 줄(걸음 · 찍기 · 봇)을 한 풀로 겹치기 (v1.1)

- 갈래: 도구(Q02 덧계획) · 개발 단계 표 밖의 확인 도구 · 작업 나무 `C:\godot\bravi-q02`(가지 `tools-Q02`, 머리 a60d3bd) — 모든 경로는 이 나무 안. 게임 코드(`scripts/` · `scenes/` · `data/`) 0줄, 판정 0줄, 테스트 단언 0줄, 고치는 코드는 `tests/check.ps1` 하나. `.ps1`은 ASCII만.
- 근거: 사용자 2026-12-11 "쓸데없는 시간 소모 작업 계속 해줘" → Q02h 뒤 "계속해줘" · BACKLOG Q02-6 · `docs/rules/workflow.md` 29~32행 · 계획 Q02g 18행(코어 6) · 결정 7120(기계 상한) · 7121(조각 job 5) · 7113(UI 나란히) · 7129(전경 한도 510).
- 검토: tech만(도구만). 고침 v1.1(메인, 결정 7110): tech T1 — C2의 V4 줄(명령에 `BRAVI_CHECK_SESSION_CAP=8`을 더해 문 ④가 실제로 막게, 기대에 `pool: cap 8, max running ≤ 4`). 권고 셋은 C1 끝의 "검토 권고" 줄 · R1에.

## 근거 — 제약

| 본 것(check.ps1, a60d3bd) | 뜻 |
|---|---|
| 테스트 조각은 1125~1157행에서 띄우고 **1159행에서 모두 끝날 때까지 기다린 뒤** 1167~1174행에서 목록 차례로 기록. 걸음 · 찍기 · 봇은 그 뒤(1312행~) | 2026-12-11 `-Full`: import 6 · load 14 · tests wall 141 · ui wall 144 · 전체 5m19s. 테스트 동안 뒤 줄은 놀고, 뒤 줄 동안 코어는 4개(UI 3 + 걸음 1)만 쓴다 |
| 걸음(`main-smoke` 등)은 `Invoke-VerifyBatch`로 **전경에서 차례로**(1187행, 문 없음). UI · 봇 묶음만 `Start-PendingUi`(1276~1299행)가 걸음 사이(1344 · 1370 · 1381행)와 끝 고리(1395~1401행)에서 띄운다 | 걸음 사이에서만 새 일을 띄울 수 있다 — 걸음을 백그라운드로 옮기지 않고 같은 자리에서 테스트도 띄우면 고침이 가장 작다 |
| 모든 `run_*.ps1`의 Godot 명령줄에 `res://tests/`가 있다(Grep) → 걸음도 `Get-MachineGodot`(999~1034행)의 나무로 센다. 상한은 `$GodotCap` 6, 메모리 문은 `여유 − 제 몫 예약 − 남의 몫 ≥ 머리 몫 + 1536MB`(1142 · 1290행) | 걸음 자리 하나를 비워 두지 않으면 테스트 5 + UI가 6을 채운 뒤 걸음이 7번째로 뜬다 |
| 테스트 문(1142행)은 `tjItems`만, UI 문(1290행)은 `uiItems`만 예약에 넣는다 | 겹치면 두 목록을 함께 예약해야 한다(`Start-TestJob` 항목에 `Mb`가 없음 — 994행) |
| 테스트가 FAIL이어도 뒤 줄은 그대로 돈다(1173행은 `$anyFail`만 세움, 1177행 이후에 건너뛰는 갈래 없음). 요약(1425~1498행)은 기록에서 지으니 차례와 무관하고, 차례에 기대는 것은 `$failLines`(테스트 → 걸음 → 상대 → `bots.all` → 나란한 UI)뿐 — 요약은 앞 10줄만 보인다 | 겹친 뒤에도 테스트의 fail 줄이 맨 앞에 와야 요약이 같다 |
| `Test-BudgetStop`(838~851행)은 **새 단위를 띄울 때만** 본다 — 도는 단위는 끝까지 간다. 지금 테스트는 늘 맨 앞이라 예산 끝에 조각(58~132초)이 새로 뜰 일이 거의 없다 | 풀에서는 테스트가 상한 · 메모리에 밀려 늦게 뜰 수 있다 → 예산 끝 근처에 긴 조각을 띄우면 꼬리가 600초를 넘는다(510 + 132) |
| 기계: 코어 6 · 쉴 때 여유 5~6GB(Q02g 18행, Q02f 819행 주석 6.3GB), 몫 테스트 500 · UI 800 · 봇 400MB. Q02g 함께 돌기 두 `-Full`(기계 Godot 6까지)이 기록 차이 0 | 한 세션이 6을 다 써도 판정 · 기록이 흔들리지 않았다는 앞 기록이 있다. 코어보다 많이 띄우면 시간만 나눠 먹는다 → 한 세션의 상한 = 6 = `$GodotCap` |

## 목표와 범위

1. **D1 한 풀**: `-Budget` > 0 · 창 아님 · `-TestJobs` ≠ 1이면 테스트 조각을 "다 끝날 때까지 기다리기" 대신 UI · 봇 묶음과 같은 백그라운드 풀에 넣고, 걸음은 그 곁에서 지금처럼 전경으로 돈다. 로드 검사가 OK가 되기 전에는 아무것도 띄우지 않는 차례(파스 오류면 `CHECK: FAIL (load)`)는 그대로.
2. **D2 상한과 몫**: 한 세션의 Godot(풀 + 전경 걸음) ≤ `$SessionCap`(기본 `$GodotCap` = 6), 남의 나무가 있으면 제 몫은 그 절반(3).
3. **D3 예산 끝의 테스트**: 겹친 꼴에서 테스트 조각은 예산의 마지막 90초에 새로 띄우지 않는다(PARTIAL로 넘김).
4. **효과 재기와 되돌리는 문**: 같은 트리에서 겹치기 끔 / 켬의 `-Full -NoCache`를 견줘 남기거나 되돌린다(작업 C2).

범위 밖: 걸음을 백그라운드로 옮기기 · `-Budget 0` · `-Shots`(창) · `-TestJobs 1`(모두 지금 차례 그대로) · Q02-2 · Q02-5 · Q02-7 · `CLAUDE.md`.

## 설계 결정

- **D1 풀**(결정 7130): `$overlap = ($Budget -gt 0) -and (-not $Shots) -and ($tjCap -gt 1) -and ($env:BRAVI_CHECK_OVERLAP -ne '0')`. 켜지면 테스트 블록은 `$tjList`를 짓기만 하고(1106~1124행 그대로) 띄우기 · 기다리기 · 기록(1125~1175행)은 건너뛴다. 묶음을 지은 뒤(1337행 자리) `$tjQueue`에 `$tjList`를 담고 `Start-PendingBg $false`. 걸음 사이의 세 자리(1344 · 1370 · 1381행)와 끝 고리는 `Start-PendingUi` 대신 `Start-PendingBg`. 끝 고리는 `$overlap -or $uiParallel`이면 돌고, 두 줄이 비고 제 Godot가 0이면 끝. 그 뒤 **테스트를 목록 차례로 기록**(1167~1174행의 몸 그대로)하고 UI · 봇 기록(1402~1412행)을 잇는다.
  - `Start-PendingBg($force)`: 머리를 고른다 — `$tjQueue`가 있고 제 테스트 수 < `$tjCap`이면 테스트, 아니면 `$uiQueue`가 있고 제 UI · 봇 수 < `$uiCap`이면 그것, 둘 다 아니면 돌아감. 문 — 제 풀 수(테스트 + UI + 봇)가 0이면 문 없이 띄움(늘 하나는 나아감 — 지금 1135행의 규칙). 아니면 ① `$fgRes` = 아직 전경 묶음이 남았으면 1, 아니면 0 ② 몫 = `$SessionCap`, `Get-MachineGodot`의 `ForeignTrees` > 0이면 ⌈`$SessionCap`/2⌉ ③ 제 풀 수 + `$fgRes` ≥ 몫 → 돌아감(몫이 줄어서 막혔으면 `$shareWaits` 셈) ④ 기계 나무 + `$fgRes` ≥ `$GodotCap` → `$capWaits`(지금 셈과 같음) ⑤ 메모리: `여유 − Get-JobReserveMB(제 풀의 도는 항목 전부, 항목의 Mb) − 남의 몫 ≥ 머리 몫 + 1536` 아니면 `$tjWaits` 또는 `$uiWaits` 셈. 통과하면 꺼내어 예산을 보고(테스트는 D3의 앞당김) 띄운다. CIM을 덜 부르려고 문 셈은 2초에 한 번(그 사이 제 일이 끝났으면 바로) — 끝 고리의 200ms 돌기에서 CIM 세 번을 매번 부르지 않게.
  - 끄기: `BRAVI_CHECK_OVERLAP=0`이면 지금 코드 길 그대로(`Start-PendingUi` · 1125~1175행). 되돌리기 쉬움 — 한 줄.
- **D2 상한 · 몫**(결정 7131): `$SessionCap` 기본 = `$GodotCap`(6, 환경 `BRAVI_CHECK_SESSION_CAP`). 까닭: 코어 6에 CPU를 쥐는 headless Godot 하나가 코어 하나 — 혼자 돌 때 테스트 5 + 걸음 1 = 6, 테스트가 빠지면 UI가 그 자리를 채운다. 메모리는 문이 막는다(가장 무거운 꼴 테스트 3 + UI 3 = 3900MB 예약 + 1536 — 쉴 때 여유 5~6GB에서 문이 한둘을 기다리게 할 수 있음, 요약의 waits로 봄). 종류별 상한 `$tjCap` 5 · `$uiCap` 3은 그대로. **함께 돌 때 굶기지 않기**: 남의 테스트 Godot 나무가 하나라도 보이면 제 몫(풀 + 전경 자리)을 3으로 줄인다 — 앞 세션은 제 조각이 끝나는 대로 자리를 내주고(도는 것은 죽이지 않음), 뒤 세션은 "제 풀 0이면 문 없이 하나"로 늘 나아간다. 칸 없는 옛 판 세션(몫을 모름)과는 지금처럼 기계 상한만.
- **D3 예산 끝의 테스트**(결정 7132): `Test-BudgetStop($ids, $lead = 0)` — `$elapsed -ge $effBudget - $lead`이면 건너뜀. 풀의 테스트 머리는 `$lead = $TestLateSec`(90, 환경 `BRAVI_CHECK_TEST_LATE_SEC`), 나머지는 0. 꼬리의 셈: 늦어도 510 − 90 = 420초에 뜬 조각 + 겹친 꼴의 가장 긴 조각(어림 ≤ 160초) = 580 < 600. 끄기 꼴에서는 부르지 않으니 지금과 같다.
- **D4 fail 줄의 차례**: 끝 고리 뒤 테스트를 기록하기 전에 그때까지의 `$failLines`(걸음 · 상대 · `bots.all`)를 떼어 두고 비운 뒤 테스트를 기록하고, 떼어 둔 줄을 다시 붙이고, 그다음 UI · 봇 기록 — 끄기 꼴과 같은 차례. `Complete-TestRun`의 30줄 셈(1093행)도 테스트만 센 수라 같다.
- **D5 요약**: 줄 꼴 그대로, 한 줄 더 — 풀이 돌았으면 `ui wall` 줄 뒤에 `pool: cap <몫 기본>, max running <k>, share waits <s>`(k = 제 풀 + 도는 전경 걸음의 봉우리). 겹친 꼴의 `tests wall`은 첫 조각이 뜬 때부터 마지막 조각이 끝난 때까지(항목의 `T0 + Secs` 가운데 가장 늦은 것 − 첫 `T0`).

## 작업 목록(구현은 implementer(Sonnet), 확인 · 커밋은 메인. 줄 번호는 a60d3bd 기준)

### 작업 0 — 바탕 확인(메인, Godot 0)
`check.ps1 -DryRun` → 첫 줄의 `base <x> (trusted)`를 적는다. `base none`이면 옛 코드 그대로 `check.ps1 -Turn q02i -Full -Budget 450`을 OK까지(V1의 "옛 기록과 같다"의 견줄 거리).

### C1 — 풀(`tests/check.ps1`만)
- 머리 주석 23~24행 뒤: D1~D3 한 단락(`-Budget` > 0 · 창 아님 · `-TestJobs` > 1이면 테스트 조각도 UI · 봇과 한 풀, 끄기 `BRAVI_CHECK_OVERLAP=0`, `BRAVI_CHECK_SESSION_CAP` · `BRAVI_CHECK_TEST_LATE_SEC`).
- 816~837행(값): `$SessionCap`(D2) · `$TestLateSec`(D3) · `$overlap = $false` · `$tjQueue`(List) · `$shareWaits = 0` · `$poolMaxRun = 0` · `$fgActive = $false` · `$gateAt`(마지막 문 셈 때).
- 838~851행 `Test-BudgetStop`: 둘째 인자 `[int]$lead = 0`, 비교를 `$elapsed -ge ($effBudget - $lead)`로. 다른 호출은 그대로.
- 994행 `Start-TestJob`의 항목에 `Mb = $TestJobMB`(끄기 꼴의 `Get-JobReserveMB $running $TestJobMB`는 같은 값이라 그대로).
- 1033행 `Get-MachineGodot`: `ForeignTrees`(제 자손이 아닌 나무 수 — 1021행 `continue` 뒤에서 셈)를 돌려줌. 기존 두 호출자는 안 씀.
- 1125~1127행: `$tjCap`을 `if` 앞으로 빼고 `$overlap`을 D1 식으로 정함. `$overlap`이면 1128~1175행을 건너뛴다(`$tjRan = $true`, `$swTests`는 풀이 첫 조각을 띄울 때).
- 1276~1299행 `Start-PendingUi` 뒤에 새 함수 `Start-PendingBg([bool]$force)`(D1의 머리 고르기 · 문 ①~⑤ · 2초 셈 · 띄움). 테스트를 띄울 때는 1152~1156행의 몸(`Test-BudgetStop … $TestLateSec` · `$ranCount` · `$d.Item = Start-TestJob …` · `$tjStarted.Add`), UI · 봇은 1296~1297행의 몸. `$poolMaxRun`은 제 풀 수 + (`$fgActive`이면 1)로.
- 1333~1341행: `$overlap`이면 `$uiQueue`를 지금처럼 채우고(그 조건 `$uiParallel`일 때만) `$tjQueue`에 `$tjList`, `$fgActive = $true`, `Start-PendingBg $false`. 1344 · 1370 · 1381행: `$overlap`이면 `Start-PendingBg $false`, 아니면 지금 그대로. 1344행의 `continue`(UI 묶음 건너뜀)는 `$uiParallel`에만 매인 그대로.
- 1393행 뒤: `$fgActive = $false`. 1395~1413행: 조건을 `$overlap -or $uiParallel`로, `$overlap`이면 고리 안이 `Start-PendingBg $true` · 두 줄 빔 · `Update-TestJobs + Update-UiJobs` 0이면 끝. 고리 뒤 `$overlap`이면 D4(떼어 둠 → 1167~1174행의 몸 → 다시 붙임)와 `$tjWall`(D5), 그다음 지금의 UI · 봇 기록.
- 1445~1447행: `$overlap`이고 풀이 하나라도 띄웠으면 1447행 뒤에 D5의 `pool:` 줄.
- **검토 권고(v1.1 — 셋 다 넣는다)**: ① 항목의 `Secs`는 `$it.Proc.ExitTime - $it.T0`로 셈한다(전경 걸음 동안 `Update-TestJobs`가 안 불려 부풀지 않게 — `tests wall` · R4의 가장 긴 조각 초). ② `$tjMinFree`의 첫 값은 풀이 첫 조각을 띄울 때 `Get-FreeMB`로 넣는다(837행의 0이 남으면 `min free 0MB`). ③ 겹친 꼴에서도 조각이 끝나는 대로 `Write-Record`만 먼저 한다(부름이 비정상으로 죽어도 끝난 조각의 캐시가 남게) — `$failLines` · 요약 줄의 차례는 D4대로 끝에서 맞춘다.
- **확인 ①(Godot 0)**: `check.ps1 -DryRun` → 종료 0 · 표 오류 없음(파스 확인). 그 뒤 C2의 V1~V4.

### C2 — 재기와 견줌(메인, 코드 0줄)
모두 같은 트리(C1 고친 뒤 — 새 열쇠)에서, 전경 · `-Budget 450`, PARTIAL이면 같은 명령. 각 부름의 `CHECK: … [시간]`에서 `turn: waited`를 뺀 초를 적는다.

| | 명령 | 기대 |
|---|---|---|
| V1 끄기(차례) | `$env:BRAVI_CHECK_OVERLAP='0'; powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn q02i -Full -NoCache -Budget 450; Remove-Item Env:BRAVI_CHECK_OVERLAP` | `CHECK: OK`, 모든 줄 `(vs base: same)`(새 열쇠라 바탕과 견줌 — 끄기 길이 옛 코드와 같다), `pool:` 줄 없음. 시간 = T0(어림 5m19s) |
| V2 켬 | `check.ps1 -Turn q02i -Full -NoCache -Budget 450` | `CHECK: OK`, 테스트 · 걸음 · 상대 · 패턴 · UI 모두 `(vs prev: same)`(prev = V1 — **차례 실행과 글자까지 같음**), `pool: cap 6, max running 5~6`, `fail: -`. 시간 T1 |
| V3 켬 다시 | V2와 같은 명령 | V2와 같은 기대(겹친 꼴끼리의 흔들림 없음). 시간 T2 |
| V4 상한 압박 | `$env:BRAVI_CHECK_SESSION_CAP='8'; $env:BRAVI_CHECK_GODOT_CAP='4'; …check.ps1 -Turn q02i -Full -NoCache -Budget 450; Remove-Item Env:BRAVI_CHECK_SESSION_CAP, Env:BRAVI_CHECK_GODOT_CAP` | `CHECK: OK`, `cap waits` ≥ 1, `pool: cap 8, max running ≤ 4`, `(vs prev: same)` — 몫(8)이 아니라 기계 상한(4, 문 ④)에 막혀 차례가 바뀌어도 기록이 같다(v1.1 T1: 몫 기본 = 기계 상한이면 문 ③이 늘 먼저 걸려 `cap waits`가 0이다) |

- 함께 돌기의 몫(D2의 `share waits`)은 다른 세션이 그 시각에 `turn: shared with`로 돌 때만 보인다 — V2~V4 가운데 하나에 그 줄이 있으면 `share waits`와 두 세션의 시간을 보고에, 없으면 "미확인 — 다음 shared 기록에서"로.
- **남기기 / 되돌리기의 문**(결정 7133 — 메인이 수치로 정함):
  - **남김**: T0 − 중앙값(T1, T2) ≥ 40초 **그리고** V2~V4 모두 `same` · FAIL 0.
  - **되돌림**: 줄어든 것이 40초 미만이면 C1을 `git revert`(코드 0줄로 돌아감), 문서에 "재어서 닫음 — T0 · T1 · T2"로 Q02-6을 닫는다.
  - **기록이 다름(diff) 또는 겹친 꼴에서만 FAIL**: 같은 명령을 한 번 더(V3') — 다시 나면 `BRAVI_CHECK_SESSION_CAP=5`로 V2를 한 번. 그래도 나면 되돌림(위와 같음)하고 다른 단위 · 줄을 보고에. 5에서 사라지면 기본을 5로 고쳐(C1에 한 줄) V2 · V3을 다시 재고 위의 40초 문을 그 수치로 본다.
- 남기면 C1 커밋(코드만 — 커밋 트리 = V2~V4를 돈 트리).

### C3 — 문서(코드 0줄)

| 파일 | 고침 |
|---|---|
| `docs/rules/workflow.md` 29행 | 전부 돌리기 한 부름의 수치를 V2의 값으로(겹친 꼴: 테스트 · 걸음 · 찍기가 한 풀) |
| 같은 파일 30행 | 조각 줄 끝에 "계획 Q02i(결정 7130)부터 `-Budget` > 0 · 창 아님이면 조각도 UI · 봇과 한 풀 — 테스트가 다 끝나기 전에 걸음 · 찍기가 돈다" |
| 같은 파일 32행 | ⑦ 한 풀(7130 · 7131 · 7132): 세션 상한 6(`BRAVI_CHECK_SESSION_CAP`) · 걸음 자리 하나 · 남이 있으면 몫 3 · 예산 마지막 90초에는 테스트 안 띄움 · 끄기 `BRAVI_CHECK_OVERLAP=0` · 요약 `pool:` 줄 |
| `docs/DECISIONS.md` | 7130~7133 한 줄씩(7133은 재기 수치와 남김 / 되돌림) |
| `docs/BACKLOG.md` 959행 | Q02-6 `~~ ~~ **닫음(Q02i, 결정 7130 · 7133 — <수치>)**`(되돌렸으면 "재어서 안 함") |
| `docs/reports/Q02i-shots-overlap-tests.md` | 10장 꼴 다섯 절, V1~V4의 수치(T0 · T1 · T2 · tests / ui wall · pool 줄 · cap waits) |
| `docs/PROGRESS.md` 끝 · `docs/HANDOFF.md` 도구 갈래 문단 | 경위 · 다음(Q02-7 남은 절반은 가지들이 Q02h를 받은 뒤) |

**V-끝**: C3 커밋 뒤 `check.ps1 -Turn q02i -Full -Budget 450` → `cache: hit N/N | godot runs 0` · `CHECK: OK`(문서만 고친 트리 — 결정 7125). 되돌렸으면 revert 트리의 열쇠가 바탕과 같아 같은 결과.

## 차례와 어림

작업 0(10초) → C1(구현 · 확인 ① 1분) → C2(V1 약 5.5분 · V2 · V3 각 약 4분 · V4 약 5분) → C3 → V-끝(1분 안). 계획 하나로 끝낸다.

## 위험

- **R1 시간에 기대는 단위** — 테스트 러너는 시뮬레이션 시간(시드 고정)이라 판정이 CPU와 무관하다(`core_tests` · `lunge_tests`의 `timeouts`는 판 안의 시간 초과, `run_tests.gd`의 `get_ticks_msec`은 끝내기 지연뿐). 흔들릴 수 있는 것은 실제 시간의 타이머를 쓰는 찍기 · 걸음 장면(`create_timer` · `get_ticks_msec` — `day_smoke` · `ui_shots` · `pattern_shots` · `part_counter_shots` 등)이다. 앞 증거: Q02f(UI 3 + 걸음)와 Q02g(두 세션 기계 6)에서 차이 0. 막는 것: V2 · V3 · V4 세 번의 `same`, 나면 C2의 문(상한 5 → 되돌림). (v1.1 권고: 실제 시계에 기대는 테스트가 둘 있다 — `tests/controls_tests.gd:528` · `tests/text_reveal_tests.gd:332`가 `Time.get_ticks_msec()`로 400ms 창을 잡는다. V2~V4에서 이 둘이 FAIL이면 CPU 굶음이 원인이다.)
- **R2 걸음 자리의 덧셈** — 전경 걸음은 문 없이 뜬다. `$fgRes`로 자리 하나를 비우지만 메모리는 걸음 몫을 따로 예약하지 않는다(지금도 같음). 걸음 Godot는 테스트보다 가볍다(smoke · storygold) — `min free`를 V2에서 보고 1536 아래로 내려가면 보고.
- **R3 CIM 셈의 값** — 끝 고리가 200ms마다 문을 세면 `Get-CimInstance Win32_Process`가 코어를 먹는다. 2초에 한 번(제 일이 끝난 직후는 바로)으로 묶는다.
- **R4 예산 꼬리** — 테스트는 마지막 90초에 안 띄우고, UI · 봇 묶음의 꼬리는 지금처럼 40~70초. 겹친 꼴의 가장 긴 조각 초가 160을 넘으면(V2의 로그 `tests-*.log` 시각 또는 항목 Secs) 보고하고 `BRAVI_CHECK_TEST_LATE_SEC`를 그만큼 올린다.
- **R5 함께 돌 때 둘 다 느려짐** — 몫 3끼리면 각 세션의 `-Full`은 혼자일 때보다 길다. 합(기계 6)은 지금과 같고, 앞 세션이 자리를 다 쥐고 뒤 세션이 하나로만 도는 꼴은 줄어든다. 수치는 다음 shared 기록에서.
