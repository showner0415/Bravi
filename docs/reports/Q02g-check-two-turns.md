# 계획 Q02g 보고서 — 차례를 둘이 함께, 죽은 표는 바로, 긴 조각 · 봇은 나란히 (2026-12-11)

계획 `docs/plans/Q02g-check-two-turns.md` v1.2 · 결정 7117~7124 · 가지 `tools-Q02`(작업 나무 `C:\godot\bravi-q02`) · 커밋 `8062532`(C1) · `1dc41e5`(C2 · C3) · `53cb098`(C4 · C5 · 문서). 검토: tech 2회(1회차 REVISE T1 · T2 · T3 → 새 planner가 v1.1, 2회차 T1~T3 해소 · 신규 T4 → 메인이 통과 조건 그대로 v1.2, 셋째 검토 없음). design은 해당 없음(도구만).

## 1. 한 일

사용자 지시(2026-12-11): "쓸데없는 시간 소모 관련 작업 계속해줘".

메인이 다시 잰 것(12-11 00:00~12:18 세션 기록): 메인의 도구 시간 가운데 PowerShell 103번 430분이 거의 전부 `check.ps1`이고, 그 안에서 차례 대기(`turn: waited` 줄)가 63분을 넘었다. 세션 셋~넷이 동시에 일하는데 차례표는 한 번에 하나만 돌렸다.

- **C1 세션별 사용자 폴더**(`tests/check.ps1`, 결정 7117): 확인의 `user://`를 `C:\godot\.bravi-userdata\<작업 나무>`로. 모든 작업 나무가 `%APPDATA%\Godot\app_userdata\Bravi` 하나를 함께 써 온 것을 planner가 찾았다 — 차례 둘의 전제다. 기본 로그 폴더 끝에 PID, 기록 옮기기 3번 시도.
- **C2 죽은 표**(`tests/wait_turn.ps1`, 결정 7118 · 7123 — BACKLOG Q02-4): 표에 주인 PID · 시작 시각 · 모드 · 작업 나무 · `kept` 칸. 주인이 죽은 표는 바로, 자리만 쥔 표는 10분 뒤 치운다. `check.ps1`은 제 나무의 `wait_turn.ps1`을 부른다. 새 `tests/turn_queue_check.ps1`(Godot 0, 11경우).
- **C3 차례 둘**(결정 7119 · 7120): `-Shared`로 선 세션은 둘까지 함께(같은 작업 나무끼리는 아님, 칸 없는 부름 · 창 모드는 혼자). 기계 전체 테스트 Godot 상한 6, 남의 Godot 몫 500MB를 메모리 문에 예약.
- **C4 조각**(`tests/impact.psd1` · `check.ps1`, 결정 7121 — BACKLOG Q02-3): fast A~D를 다시 나누고 통계 층을 S1 · S2 둘로, job 5, fast 먼저 띄움.
- **C5 봇**(`check.ps1` · `tests/run_duel_stats.ps1` · `tests/verify.ps1`, 결정 7122): 이름 봇 묶음을 찍기와 같은 뒤 줄에서 나란히, `-Bots all`은 봇 이름마다 한 단위(249개)로 펼쳐 예산 멈춤 뒤 캐시에서 이어 감.
- **계획 밖 — 러너의 끝내기 흔들림**(`tests/run_tests.gd`, 결정 7124): `save_tests`만 한 프로세스로 돌면 폐점 화면이 미뤄 건 소리가 테스트가 끝난 뒤에야 울려 "1 resources still in use at exit"로 조각이 FAIL이 됐다(네 번 가운데 세 번). 끝내기 전에 기다린 뒤 소리를 놓고 한 번 더 기다리게 했다.
- 문서: `docs/rules/workflow.md`("확인의 고르기"에 한 항목 · "차례를 기다리는 법" 끝), `docs/DECISIONS.md` 7117~7124, `docs/BACKLOG.md`(Q02-3 · 4 닫음, Q02-2 덧말, 새 Q02-6 · 7), `docs/PROGRESS.md`, `docs/HANDOFF.md`, 이 보고서.
- `scripts/` · `scenes/` · `data/` 0줄, 기존 테스트 단언 변경 0.

## 2. 직접 실행해서 확인한 것 / 못 한 것

작업 0(재기 — 재기 스크립트 `q02g_probe.ps1`은 스크래치패드, 둘째 나무 `C:\godot\bravi-q02b`):

| 본 것 | 값 |
|---|---|
| ⓪-2 `XDG_DATA_HOME` | 안 먹음(Godot 6번 뜸 · 폴더 안 생김) |
| ⓪-2 `APPDATA` | 먹음(`CHECK: OK` · `…\bravi-q02b\Godot\app_userdata\Bravi` 생김 · 부른 셸의 환경 그대로) |
| ② 옛 코드로 두 나무 `-Full -NoCache` 함께(`-TestJobs 3 -UiJobs 2`) | 둘 다 `CHECK: OK`(7m45s · 7m55s), 견줌 diff 0 · n/a 0 · same 12씩, 벽시계 478초(차례로면 352 × 2 = 704초 + 대기), min free 4088MB, Godot 하나의 봉우리 458MB |
| ⑤ 봇 넷(r08dshove · r08ddive · r08dnatural · r08dlegwise) 차례로 | 41초, 봉우리 205MB |

- **C1**: 폴더를 지우고 `-Tests save_tests,settings_tests -Steps counter -Ui select-ugo -NoCache` → `userdata: C:\godot\.bravi-userdata\bravi-q02` 줄, 폴더가 새로 생김, 부른 셸의 `APPDATA` 그대로, `logs:` 끝에 PID, counter · UI · settings_tests `(vs base: same)`. `save_tests`는 러너 고침(7124) 뒤 단독 3번 연속 `ALL PASS`(고치기 전 4번 가운데 3번 FAIL — `--verbose`로 남은 자원이 `closing_coin_out.wav`의 재생임을 확인).
- **C2 · C3 ①**: `turn_queue_check.ps1` → `turnq: PASS 11/11`. `check.ps1 -DryRun` 표 검사 OK.
- **C3 ②**(새 코드로 두 나무 `-Full -NoCache` 함께, 각자 `-Turn`으로 스크래치 줄에 섬): 둘 다 한 부름에 `CHECK: OK`(7m26s · 7m48s), B의 요약에 `turn: shared with q02g-a`, diff 0 · n/a 0 · same 12씩, 벽시계 476초, min free 3811MB, `cap waits` 1 · 2, 두 나무의 사용자 폴더 둘 다 생김.
- **C4**: 통계 먼저 띄우는 꼴(계획대로)에서 `-Full -NoCache`가 `CHECK: OK` · 전부 `(vs base: same)`이었으나 `tests wall: 198s`(job 5)와 197s(job 4) — 전 186초보다 김. fast 먼저 + 파일 다섯 옮긴 뒤 `tests wall: 151s, jobs 5, max running 5, waits 0, min free 4067MB`(A 120 · B 132 · C 78 · D 140 · S1 84 · S2 66초), 전부 `(vs base: same)`.
- **C5**: `-DryRun -Full -Bots all -Budget 450` → `bots: all -> 249 units`, `-Budget 0`이면 `bots(all)` 한 단위(구현자가 돌림).
- **V-끝**(`-Full -Budget 450`, 진짜 줄): 커밋 트리 4dcabd1의 `-NoCache` 부름은 차례 대기 355초 뒤 실효 예산 211초로 `PARTIAL`(`tests wall: 148s` · 테스트 전부와 UI 129장 `same`, 10m08s — 전경 600초를 8초 넘겨 백그라운드로 넘어감). 이어 부른 것은 이 보고서 파일(추적 안 된 새 파일)로 트리가 052b1ad로 바뀌어 처음부터 다시 돌았고 한 부름에 `CHECK: OK [6m06s]`(차례 대기 51초 — 일 315초, Q02f 때 352초): `tests wall: 145s, jobs 5, max running 5, waits 0, min free 3821MB`, `ui wall: 142s, jobs 3`, 테스트 410개 · 걸음 넷 · 상대 57 · 패턴 125 · UI 156장 모두 `(vs base: same)`, `cap waits` 없음.

확인 못 한 것: 봇을 나란히 띄운 실제 실행(C5의 `bots wall:` 줄)과 `-Bots all`의 펼친 실행은 돌리지 않았다(차례표가 오후 내내 막혀 있었다 — 3절). 기계 상한이 세게 걸리는 길(세 세션 이상)과 진짜 줄에서 다른 세션의 새 `check.ps1`과 함께 도는 것은 다른 가지가 공용을 받은 뒤에야 볼 수 있다. 계획의 목표 `tests wall` ≤ 150초는 151 · 148 · 145초로 턱걸이다.

## 3. 설계와 다르게 한 것과 까닭

- (가) **`XDG_DATA_HOME` 대신 `APPDATA`**(계획의 물러설 길 그대로). `check.ps1`의 아이 프로세스(git · powershell)도 바뀐 `APPDATA`를 물려받는다 — 가져오기 · 테스트 · 찍기 모두 OK였다.
- (나) **조각을 띄우는 차례를 뒤집음**(계획은 통계 먼저): 단위 여섯에 job 5면 여섯째가 첫 단위가 끝난 뒤에야 떠서, 통계 먼저면 가장 긴 fast 조각이 늦게 시작한다. fast 먼저로 바꾸고, 재 보니 치우쳐 있던 무게(시간표에 파일 로드 시간이 없다)를 파일 다섯 옮겨 맞췄다. 이 둘은 메인이 직접 고쳤다(node 스크립트로 줄을 옮김 — 규칙은 Edit).
- (다) **C2와 C3, C4와 C5를 한 커밋씩으로 묶음** — 구현자 한 번 · 확인 한 번으로 줄이려고.
- (라) **2회차 신규 차단 T4를 메인이 반영하고 셋째 검토 없이 감**(통과 조건이 인자 하나).
- (마) **러너 고침(7124)은 계획에 없던 것**이고 검토를 거치지 않았다. 판정 · 기록은 그대로, 프로세스마다 1초가 는다.
- (바) **남의 표 둘을 지움**(사용자 승인): `story088c`(53분) · `R08f`(20분)가 프로세스 없이 줄 머리를 막았다. 백그라운드 대기 셸이 메모리 부족으로 꺼지면 표만 남는다 — 이번 고침(7118)이 못 잡는 경우라 BACKLOG Q02-7로 남겼다.
- (사) 메인이 `check.ps1`을 한 명령에 세 번 이어 부르거나(save_tests 되풀이) 차례 대기 뒤 600초를 넘겨 백그라운드로 넘어간 부름이 셋 있었다.

## 4. 사용자가 결정해야 할 것

① **공용에 합치기 · 다른 작업 나무에 싣기**: 고친 `check.ps1` · `wait_turn.ps1`은 `bravi-q02`에만 있다. 차례 둘은 **두 세션 모두 새 판일 때만** 함께 돈다(옛 판의 표는 혼자로 읽힌다) — 공용 `stage6-content`에 합치고 일하는 가지들(`story-088` · `R08f-swap` · `story-095b` · `story-096e2`)이 받아야 효과가 난다. Q02f 때처럼 메인이 합칠지.
② **Q02-7**(주인 모르는 표): 백그라운드 대기 표에 주인을 적고 칸 없는 표의 시한을 180 → 30분쯤으로 줄일지.
③ **Q02-5**(차례의 우선순위)는 그대로 사용자 몫.
⑤ **실효 예산의 끝 여유**: 차례를 370초 기다린 뒤 받으면 실효 예산이 211초인데, 멈춘 뒤 돌던 단위가 끝나기까지 30초쯤 더 걸려 600초를 넘긴다(V-끝 10m08s). 대기 상한을 570 − 200에서 570 − 240쯤으로 줄일지(메인이 다음 덧계획에서 고쳐도 되는 값).
④ push.

## 5. 다음 작업 제안

공용에 합친 뒤 새 세션들의 기록으로 효과 재기(`turn: waited` 합 · `turn: shared with` 수 · `cap waits` · 백그라운드로 넘어간 부름 수). 그 수치로 Q02-6(찍기를 테스트와 겹치기) · Q02-7을 정한다.
