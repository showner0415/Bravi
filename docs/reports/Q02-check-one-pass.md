# 계획 Q02 보고서 — 확인 한 번에 끝내기 (2026-12-11)

계획 `docs/plans/Q02-check-one-pass.md` v2.1 · 결정 7100~7106(U01c와 겹쳐 7100번대) · 가지 `tools-Q02`(작업 나무 `C:\godot\bravi-q02`, 공용 `stage6-content` `ab961f1`에서 갈림) · 구현 커밋 `a538354`. 검토: tech 2회(1회차 REVISE T1 · T2 → v2, 2회차 신규 차단 T3을 통과 조건 그대로 v2.1에 반영, 셋째 검토 없음). design은 해당 없음(도구만).

## 1. 한 일

사용자 지시(2026-12-10): "작업을 불필요하게 오래 걸리게 하는 요소를 찾아줘" → "check.ps1 PARTIAL 원인부터 쪼개 봐줘" → "고쳐줘".

- `tests/check.ps1` · `tests/run_tests.ps1` · `tests/load_check.gd`(+`.uid`) · `tests/impact.psd1`(`load_check.gd`만 `Full`에 더함, 고름 표는 그대로).
  1. fast 테스트 조각(A~D + stats)을 나란히 — `-TestJobs`(기본 4, 1이면 차례로). 프로세스마다 저장 · 설정 경로(`BRAVI_SAVE_PATH` · `BRAVI_SETTINGS_PATH`)와 Godot 로그(`--log-file`)가 따로. 메모리 문: 여유 − 예약 ≥ 500MB + 1536MB일 때만 새 프로세스를 띄움(`BRAVI_CHECK_TEST_MEM_MB`로 몫을 바꿈).
  2. 가져오기 뒤 로드 검사 `tests/load_check.gd` — scripts · scenes · tests의 모든 `.gd`를 로드, 실패면 `CHECK: FAIL (load)`로 바로 끝.
  3. 예산 시계는 차례를 받은 뒤부터(결정 7106). 5초 넘게 기다리면 `turn: waited Ns` 줄.
  4. 요약에 `tests wall: <s>s, jobs <n>, max running <k>, waits <w>, min free <MB>MB` 줄.
- 문서: `docs/rules/workflow.md` "확인의 고르기", `docs/DECISIONS.md` 7100~7106, `docs/BACKLOG.md` Q02-1~5, `docs/PROGRESS.md`, `docs/HANDOFF.md`(도구 갈래 문단을 Q02로 — Q01 문단은 `HANDOFF_HISTORY.md` 머리로), 이 보고서, 계획 파일의 결정 번호 표기.
- `scripts/` · `scenes/` · `data/` 0줄, 기존 테스트 단언 변경 0.

## 2. 직접 실행해서 확인한 것 / 못 한 것

작업 0(재기, 2026-12-10): 프로세스 하나의 봉우리 A 354MB/58s(79개) · B 458MB/110s(98) · C 427MB/132s(85) · D 430MB/114s(139) · stats 332MB/145s(9). `_console.exe`는 본체를 자식으로 띄우는 껍데기라 자손까지 합쳐 쟀다.

확인(트리 de99cdd, 2026-12-11):

- V1 고름 출력이 고치기 전과 같음. 깨끗한 트리 `load: OK (209 scripts)` 13~17초.
- V2 파스 오류 탐침 둘(없는 식별자 · 문법 오류) 모두 가져오기 + 로드 약 23초 만에 `CHECK: FAIL (load)`(전에는 약 8분 뒤).
- V3ⓐ `-Full -TestJobs 1`: tests wall 505s, 410개 ALL PASS. V3ⓑ `-Full -NoCache`: tests wall **188s**(목표 ≤ 307s), jobs 4, max running 4, waits 0, min free 6268MB, 다섯 줄 모두 `(vs prev: same)`. 같은 부름에서 스모크 · 카운터 · storygold 둘 · 상대 · 패턴 찍기까지 끝나고 UI 찍기 156장 중 92장에서 예산 멈춤(463초). V3ⓒ 같은 명령 다시 → `CHECK: OK [1m51s]`. 즉 전체 확인이 부름 2번(전에는 4~6번).
- V4 `fail: -` · 종료 코드 같음. V5 `BRAVI_CHECK_TEST_MEM_MB=999999`: `max running 1, waits 2`. V5b 몫 2014MB(여유 6571MB): `max running 2, waits 1`.
- V6 옛 코드(ab961f1)와 테스트 로그 셋 · 캐시 기록 여섯이 글자 그대로 같음(`RESULT same`).

확인 못 한 것: 메모리가 실제로 모자란 상황(여유 < 2GB)에서의 동작은 인위적 몫으로만 봤다. 네 세션이 동시에 나란히 돌리는 일은 차례표가 막으니 없다.

곁에서 알게 된 것: fast 테스트 전부를 한 프로세스로 돌리면 220초 · 626MB(조각 넷 차례 합은 414~505초) — 조각마다 Godot 띄우기 · 자원 로드가 되풀이되어서다(Q02-3).

## 3. 설계와 다르게 한 것과 까닭

- (가) 예산 시계 고침(7106)은 계획에 없던 것이고 검토를 거치지 않았다 — 차례를 489초 기다린 부름이 단위 하나만 돌고 PARTIAL이 되던 것을 막으려는 메인의 고침.
- (나) 작업 0의 "조각 셋 동시 충돌 시험"은 인자가 한 덩어리로 넘어가 못 했다. V3ⓑ · V6이 대신 증거가 됐다.
- (다) 로드 검사가 13~17초로 계획의 문턱 15초를 조금 넘는 때가 있다 — 받아들였다.
- (라) v2 검토의 차단 T3(봉우리를 껍데기에서 잼)은 3회차 검토 없이 통과 조건대로 고쳤다(v2.1).
- (마) 결정 번호를 U01c와 겹쳐 7000대 대신 7100번대로 썼다.

## 4. 사용자가 결정해야 할 것

① **고르는 표(`impact.psd1`) 좁히기** — "좁은" 고름도 중앙값 61파일이다. 좁히면 부름이 더 줄지만 의뢰 판정의 회귀를 놓칠 위험이 커진다.
② **도구 파일만 고쳤을 때의 전체 확인 줄이기** — `impact.psd1` · `run_tests.gd` · `verify.ps1` 등만 바뀌어도 전체로 간다(부름의 71%). 줄이면 도구 회귀를 놓칠 수 있다.
③ **`-Budget` 기본값과 PARTIAL 규칙** — 예산 시계 고침으로 전경 600초를 넘겨 백그라운드로 넘어가는 부름이 생길 수 있다(차례 336초 + 450초). 450초를 바꿀지 정한다.
④ **조각 다시 나누기(Q02-3)** — 한 프로세스 220초라 조각 수를 줄이면 188초보다 더 준다.
⑤ **공용 가지에 합치는 때.**

## 5. 다음 작업 제안

Q02-3(조각 다시 나누기) → Q02-1(찍기를 나란히 — 테스트가 3분이 된 지금 남은 시간은 찍기가 쥔다). 그 밖의 미룬 것은 BACKLOG Q02-2 · 4 · 5.
