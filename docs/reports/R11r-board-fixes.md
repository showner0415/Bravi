# R11r 보고 — 판 R14의 고침 ㄱ: 사연만으로 조건을

계획 `docs/plans/R11r-board-fixes.md` v1.1 · 가지 `R11r-board-fixes` · 결정 5328~5334 · 2026-12-15 · 검토 2회(design REVISE D1 → APPROVE, tech APPROVE)

## 1. 한 일

- 판 R14의 고침을 둘로 나눴다(5328): R11r은 글(5297)만, 값 · 판(5296 난이도의 길 · 5298 13 · 15일차 가르기)은 R11r2.
- 새 시험 T572(`tests/story_words_tests.gd`): 모든 의뢰와 시험 판의 사연이 조건 · 덧조건의 말을 담는지 낱말 표로 본다. 첫 문단의 버릇 귀띔 문장은 빼고 찾는다. 면제 목록 `STORY_PENDING`(스토리 갈래의 판만), 반증 일곱.
- 훑기 결과: 144판 가운데 빠진 판 일흔여덟(규칙 갈래 20 · 시험 8 · 스토리 갈래 50).
- 사연 고침 스물아홉(`dialogue` 줄만):
  - 무장 해제 판(`lace_4` · `relic_4` · `town_gown_2` · `wedding_1` · `silvio_scale` · `sister_sword`) — "받아넘겨 세 번 떨어뜨려", "피는 안 됩니다".
  - 부위 판(`appeal_2` · `lace_2` · `veteran_2` · `boar_drive` · `hive_hireling` · `raffaele_pond`) — "다른 데는 건드리지 마시오" 꼴. `veteran_3` · `customs_boots` · `draper_silk`는 부위 말.
  - 첫 피 판(`veteran_1`과 시험 판 일곱) — "머리는 피해 / 빼고".
  - 받아 주기 판(`masterpiece_2` · `washer_ledger`, 시험 판 둘) — "여덟 번" · "여섯 번", 먼저 칼 대지 않기.
  - 지기 판(`throw_match` · `after_baker`) — "막는 척하다".
- 스토리 갈래의 쉰 판은 면제 목록에 두고 HANDOFF 알림 블록에 적었다.
- 문서: `docs/rules/commissions.md` 사연 줄(사연 말 규칙), DECISIONS 5328~5334, BACKLOG(R11b-1 닫음 · R11b-2 → R11r2 · 새 줄 R11r-1~3), PROGRESS, HANDOFF · HANDOFF_HISTORY, CLAUDE.md 9장 ② 한 마디.
- 파일: `tests/story_words_tests.gd`(새) · `tests/run_tests.gd` · `tests/impact.psd1` · `data/commissions/` 스물 · `data/trials/` 아홉 · 위 문서.

## 2. 확인한 것 / 못 한 것

- C1 뒤 `check.ps1` OK `k1-5e439e8`, C2 뒤 OK `k1-406150e`, `-Full` OK 같은 열쇠(tests 전부 PASS · 통계 층 PASS · 걷기 골든 same · UI 162 · counter 23 · 상대 57 · 패턴 125).
- T572: 규칙 갈래 0 · 시험 0 · 스토리 갈래 50(면제).
- 데이터 diff에서 `dialogue` 줄 말고 바뀐 칸 0줄(Grep).
- 쪽 수 `pagestat` 46 · 153 · 43 · 평균 1.988 — 고치기 전과 같다.
- `-Long` · `-Bots`는 안 돌렸다(값 · 조건 0줄).
- 못 본 것: 고친 사연이 읽기에 자연스러운가, 갈색 글을 가리고 사연만으로 조건을 다 찾을 수 있는가 — 판 R15에서 사용자가 본다.

## 3. 계획과 다르게 한 것

- C1 · C2를 한 커밋으로 묶었다(C1 확인 뒤 커밋 전에 C2가 같은 시험 파일을 고쳐서). 확인은 각각 돌렸다.
- 구현자가 맞대어 읽다가 시험을 지나던 판 하나(`trials/r09d_avoid_scold` — "우두머리"의 "머리"로 지나감)를 더 고쳤다. 낱말 표의 이 틈은 BACKLOG R11r-2.
- 첫 문단을 건드린 판은 `washer_ledger` 하나("먼저 찌르면" → "먼저 칼 대면" — 280자를 지키려고, 귀띔 문장 밖).

## 4. 사용자가 결정할 것

- 없음(지금). 판 R15에서 물을 것 둘이 더해졌다:
  - 갈색 글을 가리고 사연만으로 조건을 다 찾았나.
  - 사연이 종의 초 · 감점 크기를 말하지 않아도 되는가(5329 — 메인이 대신 고름. 결투 안 게이지가 알린다).

## 5. 다음 작업

- R11r2(난이도의 길 · 13 · 15일차 가르기 — planner부터, 검토 둘 다, `-Bots` · `-Long`) → R11c → R11d → 판 R15.
- 스토리 갈래: 면제 목록의 쉰 판 고치기(BACKLOG R11r-1), 2막 새 판은 T572를 지나게.
