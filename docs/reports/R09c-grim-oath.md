# 보고서 R09c — 궂은일 반쯤의 맹세 (2026-12-11)

계획 `docs/plans/R09c-grim-oath.md` v1(라운드 1 — design APPROVE · tech APPROVE). 가지 `R09c-grim-oath`(작업 폴더 `C:\godot\bravi-r02b`, 바탕 `R09b-throw-idle` abf9095).

## 1. 한 일

- `scripts/economy/reputation_rules.gd` — 정적 함수 `success_floor(effect, tip_floor)`(해냄 값이 음수면 0, 아니면 팁 문턱). 평판의 `settle_items`가 이 함수를 쓴다(동작 같음).
- `scripts/economy/day_state.gd` `finish_duel` — `success_flags`만 같은 함수의 문턱으로 떼어 냈다. 해낸 일 수 · `result["success"]` · `StoryLine.on_settle`은 팁 문턱 그대로.
- 테스트: `tests/chapter_tests.gd`(T258 ⑧ 뒤집음 · 새 T534), `tests/court_noble_tests.gd`(T532 ③ 메시지).
- 문서: DECISIONS 5126~5129, `docs/rules/day-and-reputation.md` 28행, `docs/rules/commissions.md` 60행, BACKLOG R09c-1 · R09c-2, PROGRESS, HANDOFF.
- 작업 0: 해냄 값이 음수인 의뢰는 셋(`noble_baker` · `noble_ledger` · `dun_master`)이고 사본은 없다. `success_flags`를 가진 것은 앞의 둘뿐이라 움직이는 판은 그 둘이다. 스토리 가지 story-090의 `day_state.gd`는 `finish_duel`을 고치지 않았다(겹치는 줄 없음, 줄 번호만 밀림).

## 2. 확인한 것 / 못 한 것

- `tests/check.ps1 -Turn r09c -Budget 450` — `CHECK: OK`(열쇠 k1-c08886b, PARTIAL 두 번 뒤 이어서 — 첫 번은 차례 대기만): 테스트 413개 통과(A 99 · B 107 · C 116 · D 91), 걷기 골든 42 · 100 same, 스모크 · 카운터 · 상대 57 · 패턴 125 · UI 156장 same. 조각 B의 바탕과 다른 줄 3은 T258 · T532 메시지와 새 T534다.
- T534가 본 것: 70점 궂은일이면 `story.oath_bent`가 서고 해낸 일 수는 그대로, 그 뒤 3장 갈래가 `bent`를 고른다, `dun_master`에는 맹세가 없다, 해냄 값이 음수인 의뢰는 셋이다.
- 못 한 것: 창에서 70점 궂은일 뒤 3장 문단이 어떻게 읽히는지 — 판 R10에서 사용자가.

## 3. 설계 문서와 다르게 한 것

- 로드맵 W6의 "3장 갈래의 걷기 한 판"은 걷기 손에 70점이 없어 T534의 갈래 고르기 단언으로 갈음했다.
- 로드맵이 고칠 곳으로 적은 `tests/story_tests.gd:304`는 데이터 칸만 보는 줄이라 그대로 뒀다.
- T534 ⑤(해냄 값 ≥ 0 의뢰의 회귀 막이)는 70점 기록을 만들기 어려워 `sister_sword` 0점 한 판으로 갈음했다(문턱 값 자체는 ④와 `success_floor` 표가 본다).
- `scripts/commission/commission.gd:115`의 주석이 낡았으나 고치지 않았다(그 파일은 전체 확인을 부른다 — BACKLOG R09c-2).

## 4. 사용자가 결정해야 할 것

- 지금은 없음. 판 R10에서 물을 것(BACKLOG R09c-1): 궂은일을 반쯤 해낸 판으로 3장의 백작 댁 문단이 열리는 것이 자연스러운가, 정산은 "궂은일을 해냈다"인데 해낸 일 수는 안 오르는 것이 어색한가.

## 5. 다음 작업 제안

- R09d — 덧조건 둘(밀착에서 끝내기 · 버릇 피하기).
