# 계획 Q02k — 차례 대기의 셈을 맞추고, `-UntilDone`의 자식을 전경 한도에서 풀기 (v1.1)

- 갈래: 도구(Q02 덧계획) · 개발 단계 표 밖의 확인 도구 · 작업 나무 `C:\godot\bravi-q02`(가지 `tools-Q02k`, 바탕 main fae9460e). 모든 경로는 이 나무 안. 게임 코드(`scripts/` · `scenes/` · `data/`) 0줄, 판정 0줄, 테스트 단언 0줄. 고치는 코드는 `tests/check.ps1`(`-UntilDone` 고리와 차례 받기 두 자리)과 시험 `tests/check_untildone_check.ps1` 둘. `tests/wait_turn.ps1` · `tests/impact.psd1`은 안 고친다. `.ps1`은 ASCII만.
- 근거: 사용자 2026-12-24 "verifier 고치기 다음 계획 ㄱㄱ"(확인 항목은 줄이지 않는다, 메모리 안전은 그대로 — Q02j-2는 안 함). BACKLOG Q02j-1(첫 실측 2026-12-24). 결정 7106(예산 시계는 차례 뒤부터) · 7114 · 7115 · 7129(전경 한도 510 — 실효 예산과 대기 상한) · 7136(바깥 고리) · 7138(차례 대기 합 60분) · 7140(verifier의 꼴, 탐침 C0: 부름이 720초까지 산다).
- 결정 번호: 7142~7145.
- 검토: tech만(도구 · 문서만, 판정 · 규칙 · 글 0). 1회차 APPROVE(차단 0) — 비차단 제안 둘(U16b · U17b 대조, C4 2 ⓑ의 프로세스 보기)을 메인이 반영해 v1.1.

## 근거 — 코드에서 본 것 (check.ps1, fae9460e)

| 본 것 | 뜻 |
|---|---|
| 106~115행: 바퀴 출력에서 `turn: still waiting after Ns`만 읽는다. 1019행이 쓰는 `turn: waited Ns`(차례를 기다렸다 받은 바퀴, 5초 이상일 때)는 안 읽는다 | 받은 바퀴의 대기가 `untildone:` 줄의 합에서 빠진다(실측 0 · 279 · 288초 — 실제 93 · 442 · 423초) |
| 126~129행: 합(`$turnSecs`)에 더하는 것도, 60분 상한(7138)을 견주는 것도 대기만 한 바퀴에서만 | 상한도 같은 빠진 합을 쓴다 — 결정 7138의 글("차례 대기 합")과 어긋남 |
| 1007~1010행: `-Budget`이 있으면 대기 상한 `twMax` = max(1, 510 − 지난 초 − 200) | 자식도 약 300초만 기다리고 `PARTIAL`(대기만 한 바퀴)로 돌아온다 → 바깥이 새 자식을 띄워 이어 기다린다 |
| 1024~1027행: 실효 예산 = min(`-Budget`, 510 − 받은 때) | 기다린 만큼 그 바퀴의 일이 준다(그림 2바퀴 `budget: effective 349s of 450s (turn at 161s)`) |
| 938행 `Test-BudgetStop`: 예산 시계 = 시작부터 − 대기(7106) | 실효 예산의 깎임이 없으면 받은 뒤 450초를 온전히 쓴다 — 기다리지 않은 바퀴(받은 때 약 26초 → min(450, 484) = 450)와 같은 길이 |
| 72행 주석 · Q02j D2: "자식은 지금의 check.ps1 그대로라 600초 한도가 바퀴마다 지금처럼 돈다" — 물려받았을 뿐, 자식에게 그 한도가 필요한 까닭은 적혀 있지 않다 | 바깥 고리는 verifier의 부름(180초에 백그라운드로 넘어가고 끝까지 산다 — 탐침 C0 720초, 실측 27분 28초)에서 돈다. 600초에 죽는 것은 바깥 전체이지 자식 하나가 아니다 → **자식의 510 한도는 아무것도 지키지 않는다**(가설 참) |
| 차례를 놓으면 표가 지워지고(`-Release`), 다음 자식은 새 시각의 표로 줄 **끝**에 선다(`wait_turn.ps1` 153~157행) | 바퀴가 하나 늘 때마다 남들 뒤에 다시 선다 + import · load를 다시 치른다 — 바퀴 수가 다툼의 값이다 |

## 근거 — 실측 2026-12-24 (세 가지의 `-Full -UntilDone -Budget 450`을 함께, 그림 세션의 solo 표 하나가 섞임)

| 세션 | 전체 | 바퀴 | 바퀴별 대기 → 실효 예산(≈는 받기 전 색인 26초를 그림 2바퀴에서 빌린 어림) |
|---|---|---|---|
| 규칙 | 15분 55초 | 2 | 대기 93초(어느 바퀴인지 모름) |
| 스토리 | 27분 28초 | 4 | ① 279초 → ≈205초 · ② 대기만(5분 23초) · ③ 163초 → ≈321초 · ④ OK 3분 3초 |
| 그림 | 15분 41초 | 2 | ① 288초 → ≈196초 · ② 135초 → 349초(잰 값), 그 뒤 `PARTIAL (tree changed)` |

깎인 예산: 스토리 ≈374초 · 그림 ≈355초. 스토리의 일(≈205 + 321 + 4바퀴째)은 450초 바퀴 둘에 든다 — 이 고침이면 **4바퀴 → 2바퀴**(대기만 한 바퀴는 한 자식의 대기로 합쳐지고, 줄 끝에 다시 서는 일이 한 번 준다). 셋을 합친 대기 / 전체 = 958 / 3544초 = **27%**(D3의 견줌 바탕).

## 목표와 범위

1. **D1 셈** — `untildone:` 줄의 `turn waits <w> (<s>s)`가 받은 바퀴의 대기까지 센다. 60분 상한도 그 합으로. 받은 바퀴의 `round` 줄에 그 바퀴의 대기.
2. **D2 자식은 전경 한도를 따르지 않는다** — `-UntilDone`의 자식은 받은 뒤 예산을 온전히 쓰고(깎임 없음), 한 부름 안에서 최대 900초까지 기다린다(대기만 한 바퀴가 900초마다 하나 — 실측의 모든 대기가 한 부름에 든다).
3. **D3 재는 기준** — 실은 뒤 무엇이 얼마면 Q02j-1을 닫고, 아니면 무엇을 하는지.
4. **안 넘긴 부름은 지금과 같다** — `-UntilDone` 없이 부르면(메인의 전경 `-Budget 450`) 출력 · 종료 코드 · 대기 상한 · 실효 예산이 한 글자도 다르지 않다.

안 하는 것: 우선순위(Q02-5 — 사용자 결정) · 차례 자리 수 · 동시에 띄우는 수(Q02j-2) · 메모리 문 · 기계 상한 · 풀 · 예산 450 · 예산 끝 90초 규칙 · `wait_turn.ps1`(표의 꼴이 같으니 옛 판 세션과 한 줄에 서도 안전) · `impact.psd1`(새 시험 경우는 이미 표에 있는 `check_untildone_check.ps1`에 넣는다 — 가지마다 다른 표를 안 건드림) · 바퀴 사이에 차례를 쥐는 것 · 안쪽 고리 · `-UntilDone`을 전경으로 돌리는 꼴(규칙에 없다).

## 설계 결정

- **D1 셈**(결정 7142):
  - 106~115행 고리에 `elseif ($line -match '^turn: waited (\d+)s') { $waited = [int]$Matches[1] }`를 더한다(`still waiting` 줄과 겹치지 않음).
  - 126~129행: 합에 더하기를 `isWait` 가지 밖으로 — 바퀴의 결과를 고르기(123행) **앞**에 `if ($isWait -or $waited -gt 0) { $turnWaits++; $turnSecs += $waited }`. `isWait` 가지에는 상한 견줌만 남긴다(`if ($turnSecs -ge ($waitCap * 60)) {…PARTIAL (turn wait cap)…} else { $goOn = $true }`). 상한은 지금처럼 대기만 한 바퀴 뒤에만 멈춘다 — 받은 바퀴는 일을 했으니 이어 간다.
  - `<w>` = 대기가 있던 바퀴 수(대기만 한 바퀴 + 5초 넘게 기다렸다 받은 바퀴), `<s>` = 그 초의 합. 줄 꼴은 그대로(U4의 `turn waits 2 (10s)`가 그대로 참).
  - 120행 `round` 줄: 대기만 한 바퀴가 아니고 `$waited -gt 0`이면 `[<경과>]` 앞에 ` | wait <W>s`. 대기만 한 바퀴의 줄은 그대로.
  - 되돌리기 쉬움(한 블록).
- **D2 자식은 전경 한도를 따르지 않는다**(결정 7143):
  - 바깥(99행 고리, 자식을 띄우기 직전): `$env:BRAVI_CHECK_UNTIL_WAIT_SEC = [string][math]::Max(1, [math]::Min(900, $waitCap * 60 - $turnSecs))`. 들어올 때의 값을 쥐고 145행 `finally`에서 `BRAVI_CHECK_REUSE_SINCE`와 같이 되돌린다.
  - 자식(한 부름 쪽): 999행 뒤에 `$untilWait = 0; if ($env:BRAVI_CHECK_UNTIL_WAIT_SEC -match '^\d+$') { $untilWait = [int]$env:BRAVI_CHECK_UNTIL_WAIT_SEC }`.
    - 1009행: `if ($untilWait -gt 0) { $twMax = $untilWait } elseif ($Budget -gt 0) { <지금 식> }`.
    - 1024행: `if ($Budget -gt 0 -and $untilWait -eq 0) { <지금 블록> }` — 자식의 실효 예산은 `-Budget` 그대로, `budget: effective` 줄이 없다.
    - 환경이 없거나 `0`이면 두 자리 모두 지금 식 그대로(목표 4).
  - 까닭: 근거 표 — 자식의 510 한도는 지키는 것이 없고, 대기가 예산을 먹어 바퀴가 늘고 바퀴마다 줄 끝에 다시 선다. 바퀴가 차례를 쥐는 길이는 **지금 기다리지 않은 바퀴와 같다**(450 + 돌던 단위의 꼬리) — 남이 한 바퀴 동안 기다리는 최댓값은 늘지 않고, 바퀴 수 · import · load가 준다.
  - 900초 묶음의 까닭: 바깥 셸이 꺼져 자식만 남으면(고아) 그 자식이 줄에 머무는 시간을 15분으로 묶는다(지금은 약 5분, 자리만 쥔 표 시한은 10분). 같은 이름으로 다시 건 부름이 그 표를 함께 쓰는 틈이 그만큼만 열린다(위험 ②). 실측 대기(바퀴당 최대 ≈463초 이어짐)는 모두 한 묶음에 든다.
  - 60분 상한과의 이음: 자식의 대기 ≤ 남은 상한이니, 남은 상한을 다 쓰고 못 받은 자식은 `still waiting`으로 돌아오고 바깥은 D1의 합으로 `PARTIAL (turn wait cap)`. 남은 상한이 0 이하이면 1초 — 한 번 보고 곧바로 멈춘다.
  - 되돌리기 쉬움(바깥 한 줄 + 되돌림 한 줄, 자식 세 줄). 환경 이름은 새로 Grep해 겹치지 않음을 확인.
- **D3 재는 기준**(결정 7144 — C4의 잼이 채운다):
  - 잴 것(세션마다 `-UntilDone` 한 부름): 전체 W, 바퀴 R, 대기 합 S(`untildone:` 줄), 대기만 한 바퀴 수, 바퀴의 고정 값 F = 바퀴 폴더 `r<k>\summary.txt`의 `import: … [Ns]` + `load: … [Ns]`, 자식 요약의 `budget: effective` 줄 수.
  - 고침이 맞게 도는가: `budget: effective` 0 · 대기만 한 바퀴는 한 묶음(900초)을 넘긴 대기에서만 · S = 바퀴 폴더들의 `turn: waited` · `turn: still waiting after` 초의 합.
  - 효과의 문(같은 꼴 — 셋 이상이 `-Full -UntilDone`을 함께): ① Σ S / Σ W ≤ 20%이고 세션마다 R ≤ 3이면 Q02j-1을 닫는다. ② 20% 넘고 Σ F × (R − 1) ≥ 180초이면 다음 덧계획은 바퀴의 고정 값 줄이기(가장 큰 몫부터 — 대개 import). ③ 20% 넘고 ②가 아니면 남은 대기는 일 자체가 겹친 몫(코어 6 · 자리 2)이다 — 길은 Q02-5(우선순위) · Q02j-2(수 늘리기)뿐이라 사용자에게 넘기고 도구 쪽은 멈춘다.
  - 바탕(2026-12-24): 27% · R 2 / 4 / 2. 트리와 일의 양이 바퀴마다 달라 절대 초가 아니라 비율로 견준다.

## 작업 목록

| 작업 | 대상 | 내용 | 확인 |
|---|---|---|---|
| C1 | `tests/check.ps1` 106~129행 · 120행 | D1 | V1a |
| C1 | `tests/check_untildone_check.ps1` | U13 · U14(아래) | V1a |
| C2 | `tests/check.ps1` 99~103행 곁 · 143~145행 · 999~1010행 · 1024행 | D2 | V1b · V3 |
| C2 | `tests/check.ps1` 머리 18 · 20 · 21 · 27행, 72행 주석 | 한 줄씩: 20 · 21행 끝에 "(not in an -UntilDone child: full budget after the turn, wait up to min(900, wait cap left) s — Q02k)", 27행에 "turn waits count granted rounds too", 72행 "600s limit" 구절을 "budget and turn as one call; the foreground limit does not apply (Q02k)"로 | 눈 |
| C2 | `tests/check_untildone_check.ps1` | 가짜 자식이 부를 때마다 `$env:BRAVI_CHECK_UNTIL_WAIT_SEC`를 `"$f.waitenv"`에 한 줄 더한다(`"$f.calls"` 줄은 그대로 — U8의 `since=\d+$` 단언을 안 건드림). `$envNames`에 `BRAVI_CHECK_UNTIL_WAIT_SEC` · `BRAVI_CHECK_FG_SEC` · `BRAVI_TURN_QUEUE` · `BRAVI_TURN_FAKE_PROCS` · `BRAVI_CHECK_USERDATA`. U15~U17 · U16b · U17b(아래). 머리 주석에 "U16 · U17: the real check.ps1 up to the turn — fake Godot (.cmd), scratch queue and cache, no Godot" | V1b |
| C3 | 문서 | `docs/rules/workflow.md` 32행 ③ 끝에 한 구절("`-UntilDone`의 자식은 이 한도를 따르지 않는다 — 받은 뒤 예산 그대로, 한 부름에 900초까지 기다림(Q02k, 결정 7143)"), 35행의 `PARTIAL (turn wait cap)` 괄호를 "(차례 대기 합 60분 — 받은 바퀴의 대기도 셈)"으로. `docs/DECISIONS.md` 7142~7144. `docs/BACKLOG.md` Q02j-1에 "셈 고침 · 자식 풀기 끝(Q02k) — D3의 문으로 다시 잰다". `docs/PROGRESS.md` 끝 · `docs/reports/Q02k-turn-waits.md` · `docs/HANDOFF.md` 도구 문단 | 눈 |
| C4 | main · 일하는 가지 셋 | 실음(아래 "실음과 잼") + D3의 잼, 결정 7145 | M |

### 새 시험 경우 (`check_untildone_check.ps1`)

가짜 자식 경우(Godot 0 · 차례표 0):

- **U13 받은 바퀴의 대기를 센다**: 바퀴 ① `4` + `turn: still waiting after 5s (place kept) -- …` ② `4` + `turn: waited 7s` + left 4 ③ `0` OK + `turn: waited 6s` → 종료 0, `turn waits 3 (18s)`, 둘째 `round` 줄에 `| wait 7s`. (C2 뒤) `waitenv` 세 줄 모두 `900`(상한 60분 − 합 < 3600이라 900).
- **U14 상한이 받은 바퀴의 대기도 쓴다**: `BRAVI_CHECK_UNTIL_WAIT_MIN=1`, 바퀴 ① `4` + `turn: waited 58s` + left 5 ② `4` + `still waiting after 5s` ③ `0` OK → `PARTIAL (turn wait cap)` 종료 4, 부름 2(고치기 전 코드는 부름 3 · OK — 이 경우가 고침을 가른다).
- **U15 자식에게 남은 상한을 넘긴다**(C2): `BRAVI_CHECK_UNTIL_WAIT_MIN=1`, 바퀴 ① `4` + `still waiting after 20s` ② `4` + `turn: waited 10s` + left 3 ③ `0` OK → `waitenv`가 `60` · `40` · `30`, 종료 0.

진짜 check.ps1을 차례까지(C2 — Godot 0: 가짜 Godot는 `.cmd` 하나 — `--version`이면 `4.7.2.fake`를 찍고 0, 그 밖에는 제 폴더의 `ran.txt`에 인자를 더하고 `ERROR: fake godot`을 찍고 1. 환경: `BRAVI_CHECK_CACHE` · `BRAVI_TURN_QUEUE`는 스크래치, `BRAVI_TURN_FAKE_PROCS`는 빈 파일(남의 진짜 Godot에 막히지 않게), `BRAVI_CHECK_USERDATA=0`. 부름: `check.ps1 -Turn untilq-<guid 8자> -Tests bind_tests -Budget 450 -Godot <가짜> -LogDir <스크래치>` — `-UntilDone` 없이, 환경으로 자식인 체):

- **U16 대기 상한을 환경에서**: `turn_queue_check.ps1`의 `New-Standin` · `Add-Ticket` 꼴로 앞에 solo 표 하나(주인 = 산 대역 PID:시작 ticks, kept 0). `BRAVI_CHECK_FG_SEC=205`(지금 식이면 상한 1초 → 대기 약 10초) · `BRAVI_CHECK_UNTIL_WAIT_SEC=25` → 종료 4, `turn: still waiting after (\d+)s`의 N이 24~45, `ran.txt` 없음(차례 전에는 Godot를 안 띄움). 대역은 끝에 죽인다.
- **U17 실효 예산을 안 깎는다**: 빈 줄. `BRAVI_CHECK_FG_SEC=60`(지금 식이면 min(450, 60 − 받은 때) < 450이라 `budget: effective` 줄이 반드시 뜬다) · `BRAVI_CHECK_UNTIL_WAIT_SEC=600` → `^budget: effective` 줄 없음, `ran.txt` 있음(차례를 지나 import까지 감), 마지막 줄 `CHECK: FAIL (import)…` 종료 1, 끝난 뒤 스크래치 줄에 `.ticket` 0(놓았음).
- **U16b · U17b(대조 — 안 넘긴 부름은 지금 식 그대로, 목표 4)**: U16 · U17과 같은 꼴에서 `BRAVI_CHECK_UNTIL_WAIT_SEC`만 없앤다. U16b → 종료 4, `still waiting after N`의 N ≤ 15. U17b → `^budget: effective` 줄이 **있음**.
- 진짜 check.ps1을 부르는 경우(U11 · U12 · U16 · U16b · U17 · U17b)는 서로 기대지 않으니 경우마다 제 차례표 · 캐시 · 로그 폴더를 주고 함께 띄워 전체를 1분 안팎으로 둔다(환경 변수는 자식 프로세스마다 따로 — 부모의 환경을 겹쳐 바꾸지 않는다). 대기 초를 재는 U16 · U16b가 겹침 때문에 흔들리면 그 둘만 떼어 돌린다.
- 구현자는 `bind_tests`가 차례 전에 Godot를 띄우는 길(`-ListBots` 등)을 타지 않는지, 가짜 `.cmd`가 1032행 `cmd /c`와 386행 `& $Godot --version`에서 도는지 확인해 구현 보고에 한 줄. U16 · U17 둘의 걸린 초를 보고에(목표 합 90초 안팎 — 넘으면 초만 적고 막지 않는다).

## 확인

시험 이름은 `q02k`, 출력은 스크래치패드의 UTF-8 파일.

- **V0(고치기 전)**: 깨끗한 트리에서 `check.ps1 -DryRun` → 요약 첫 줄의 바탕이 `(trusted)`인지. 아니면 `workflow.md` "믿는 바탕 세우기" ①(깨끗한 트리의 `-Full`을 OK까지) 먼저.
- **V1a(C1 뒤, Godot 0)**: `tests\check_untildone_check.ps1` → `untilq: PASS 15/15`(지금 13 + U13 · U14, U13의 `waitenv` 단언은 C2에서 켬). 이어 C1 커밋.
- **V1b(C2 뒤, Godot 0)**: 같은 스크립트 → `untilq: PASS 20/20`, 스크립트 전체의 걸린 초를 적는다. `tests\turn_queue_check.ps1` → 지금의 PASS 수 그대로(안 고쳤음의 확인). V1a · V1b는 verifier 하나(차례 안 받음 — 스크래치 줄 · Godot 0), V1b는 마지막 답 뒤 5분 안이면 SendMessage. 이어 C2 커밋.
- **V3(진짜 끝까지, C2 커밋 트리)**: 메인이 verifier에게 결정 7140의 꼴 한 번 — `C:\godot\bravi-q02\tests\check.ps1 -Turn q02k -Full -UntilDone -Budget 450`. 기대: `CHECK: OK`, 바퀴 폴더 `r<k>\summary.txt` 어디에도 `^budget: effective` 없음, `untildone:` 줄의 초 = 바퀴 폴더들의 `turn: waited` · `turn: still waiting after` 초의 합(기계로 견줌 — 줄이 없으면 0 = 0), 차례표에 `q02k` 표가 남지 않음(`wait_turn.ps1 -Status`). 이 OK가 계획 번호가 바뀌는 커밋 앞의 `-Full`을 맡는다.
- **V4(안 넘긴 부름)**: 메인이 전경으로 `check.ps1 -Turn q02k -Full -Budget 450` → `godot runs 0`(V3의 기록). 안 넘긴 부름의 대기 상한 · 실효 예산이 그대로임은 U16b · U17b(환경 없음 = 지금 식)로.

**완료 기준**: V0 trusted · V1a 15/15 · V1b 20/20 · turnq 그대로 · V3 OK에 기대 셋 · V4 `godot runs 0` · `.ps1` ASCII · C3 문서.

## 실음과 잼 (C4 — V3 · C3 뒤, 사용자 답에 따라)

1. main을 `tools-Q02k`로 빨리 감기(`git -C C:\godot\bravi merge --ff-only tools-Q02k` — main이 fae9460e에서 안 움직였을 때만, 거부되면 멈추고 보고). 세션 폴더의 스테이징된 파일 하나(`C…digest_write.txt`)는 건드리지 않는다. push 안 함.
2. 일하는 가지 셋(R13k-real-boards · story-129 · art-G06e)마다: `git worktree list`로 나무를 찾고 ⓐ 그 나무의 `tests/check.ps1`이 fae9460e의 것과 같은지(`git -C <나무> diff --quiet fae9460e -- tests/check.ps1`, 작업 트리 포함) ⓑ 그 세션이 지금 check를 돌리지 않는지(`wait_turn.ps1 -Status`에 그 나무의 표 · Godot 없음, 그리고 `Win32_Process` 명령줄에 `<나무>\tests\check.ps1`이 없음 — 바퀴 사이 · 색인 중에는 표가 안 보인다)를 본다. 둘 다 참이면 `tests/check.ps1` **한 파일만** 옮겨 그 가지에 커밋("Q02k 실음: tests/check.ps1만", 7141과 같은 꼴 — 시험 스크립트는 안 옮김, 그 가지의 `impact.psd1`을 안 건드리게). ⓐ가 거짓이면 그 가지는 건너뛰고 보고, ⓑ가 거짓이면 끝날 때까지 미룬다(돌던 부름이 `PARTIAL (tree changed)`가 되지 않게). `wait_turn.ps1`은 같으니 옮기지 않는다 — 옛 판 · 새 판 세션이 한 줄에 서도 표의 꼴이 같다.
3. 옮긴 `check.ps1`은 `Full` 목록이라 그 가지들의 다음 check가 전부다 — 이 세 `-Full -UntilDone`을 함께 걸어(verifier 셋, 결정 7140의 꼴) **D3의 잼**으로 쓴다(바탕과 같은 꼴). 결과를 D3의 문에 대어 BACKLOG Q02j-1을 닫거나 다음 길을 적는다(결정 7145 — 실은 범위 · 잰 값 · 문의 결과).

## 위험과 되돌리기

| 위험 | 대응 · 되돌리기 |
|---|---|
| ① 바퀴가 길어져 남이 한 바퀴 동안 더 기다림 | 길이는 지금 기다리지 않은 바퀴와 같다(450 + 꼬리) — 최댓값은 늘지 않고 바퀴 수가 준다. D3 ③이면 사용자에게 |
| ② 바깥 셸이 꺼져 자식만 남음(고아) — 줄에 최대 900초 머묾, 그 사이 같은 이름으로 다시 건 부름이 같은 표를 함께 씀 | 지금도 약 300초 동안 같은 틈이 있다. 같은 나무 두 부름은 남의 테스트 Godot가 보이면 서로 기다린다(`wait_turn.ps1` 170 · 194행). 묶음 900초가 틈의 상한 |
| ③ 60분 상한이 받은 바퀴의 대기도 세어 바쁜 날 더 일찍 `PARTIAL (turn wait cap)` | 7138의 글 그대로가 된 것. 실측 최대 합 442초. 올리려면 `BRAVI_CHECK_UNTIL_WAIT_MIN` |
| ④ `-UntilDone`을 전경(600초)으로 돌리면 첫 바퀴에서도 600초를 넘길 수 있음 | 규칙에 없는 꼴(메인의 전경은 안 넘긴 부름, 35 · 36행). 지금도 둘째 바퀴에서 넘는다 |
| ⑤ 옮긴 `check.ps1`이 세 가지에서 `-Full`을 부름 | 7141과 같다 — 그 `-Full`을 잼으로 쓴다. 돌던 세션은 미룬다(C4 2 ⓑ) |
| 되돌리기 | C1 · C2가 따로 커밋이라 `git revert` 하나씩. C2만 되돌리면 바깥이 환경을 안 넘기고 자식은 지금 식 — 한 묶음으로 같이 되돌릴 필요 없음 |

## 사용자 결정 필요

- **실을 범위**(C4 앞, Q02j 때와 같은 물음): main만 / main + 일하는 가지 셋(권장 — D3의 잼이 셋을 함께 돌린 꼴이어야 바탕 27%와 견줄 수 있다). main만이면 C4 2 · 3은 그 가지들이 공용을 받을 때로 미루고 Q02j-1은 열어 둔다.
