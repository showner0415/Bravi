# 보고서 R07b: 궂은일의 평판 셈

- 계획 `docs/plans/R07b-grim-reputation.md` v1 · 결정 5105~5107 · 새 테스트 T532 · 가지 `R07b-grim-rep`(바탕 R07 끝 `1243c8f`), 커밋 계획 `73485be` · C1 `bca1429` · C2(문서).
- 검토: v1 — design APPROVE · tech APPROVE. 라운드 1, 차단 없음.

## 1. 한 일

- 사용자의 답 "궂은일만 떼기"(결정 5103)를 구현했다: 해냄 값이 음수인 의뢰(`noble_baker` · `noble_ledger` · `dun_master`)는 충족도가 0을 넘으면 "궂은일을 해냈다"로 친다. 전에는 70점을 넘어야 해서, 부탁하지 않은 부위를 더 베어 70점에 멈추면 평판 손해를 피할 수 있었다.
- 바꾼 파일: `scripts/economy/reputation_rules.gd`(문턱 한 줄 · 주석) · `scripts/economy/day_state.gd`(주석 한 줄) · `tests/court_noble_tests.gd`(T532) · `tests/sequel2_tests.gd`(T175 ②의 값 하나) · `docs/rules/day-and-reputation.md`(두 마디) · `docs/BACKLOG.md` · `docs/DECISIONS.md` · `docs/PROGRESS.md` · `docs/HANDOFF.md` · 계획 · 이 보고서.
- 결투 판정 · 채점 · 돈 셈 · 데이터 · 골든 0줄.

## 2. 직접 실행해서 확인한 것 / 못 한 것

- `tests\check.ps1 -Turn r07b -Budget 450`(C1 트리): `CHECK: OK [7m08s]` — 테스트 A~D 411 모두 통과(C만 바탕과 다름 — 새 T532와 T175의 값), 스모크 · 카운터 23 · 걷기 골든 42 · 100 · 상대 찍기 57 · 패턴 125 · UI 156이 모두 바탕과 같다.
- 첫 부름은 표 검사에서 멈췄다(새 테스트가 `res://` 경로를 지어 붙임) — 경로를 통째로 적어 고쳤다.
- 못 한 것: 창에서 정산 화면을 보지 않았다(항목 글은 T532 ③이 글로 본다). 손맛은 판 R9에서.

## 3. 설계 문서와 다르게 한 것

- 계획의 `docs/rules/commissions.md` 19행 고침은 하지 않았다 — 그 파일에 "궂은일을 해냈다" 구절이 없다(규칙은 `day-and-reputation.md`에만 적혀 있다).
- T532 ③은 감점 상수를 손으로 쓰지 않고 의뢰의 `hit_penalty`에서 개수를 셈한다(tech 검토의 제안).
- T532 ④의 경로는 지어 붙이지 않고 통째로 적었다(check.ps1의 표 검사).

## 4. 사용자가 결정해야 할 것

- (막지 않음 — 판 R9의 물음으로 싣는다) 궂은일을 반쯤(1~70점) 해낸 판에도 3장 갈래 `story.oath_bent`와 해낸 일 수를 셀지. 지금은 "아니오"(임시 결정 5106 — 평판만 깎이고 맹세는 굽지 않는다).

## 5. 다음 작업 제안

- 손맛 판 R9 짓기(BACKLOG R08e-4의 목록 — R07b의 물음 둘 포함) → 사용자가 직접 해 보고 답 → 둘째 묶음(R09) / 닫음.
