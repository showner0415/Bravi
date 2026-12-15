# 보고서 R12a — 다듬기: 같은 상대 같은 종류의 셈 · 낱말 표의 거짓 통과 (2026-12-15)

계획 `docs/plans/R12a-tidy.md` v1 · 가지 `R12a-tidy`(`R12-roadmap` fcd67aa 위) · 결정 5373~5375(범위 답) · 5377~5379

## 1. 한 일

시험 둘만 고쳤다. 데이터 · `scripts/` 0줄, 새 테스트 ID 없음.

- `tests/pool_mod_tests.gd` — `_mod_class` 몸(금지:kind · 시간 창:kind · 밀착), 도우미 `_board_of` · `_kind_keys` · `_kind_boards` · `_kind_overflow`, ⑥을 덤까지, 반증 ⓐ ⓑ, `INFO T559 ⑥ 찬 자리` 출력.
- `tests/story_words_tests.gd` — `PART_FALSE` · `_strip_false`(부위 묶음 넷에만), 반증 (h)(i)(j), `STORY_PENDING`에 `town_gown_1`.
- `tests/extra_order_tests.gd`는 0줄(T575 ⑤는 `_mod_class`를 함께 따름).
- 문서: `docs/DECISIONS.md`(5373~5375 · 5377~5379) · `docs/rules/commissions.md` 43행 · `docs/BACKLOG.md`(R11c-3 · R11r-2 닫음, R12a-1) · `docs/PROGRESS.md` · `docs/HANDOFF.md`.

## 2. 확인한 것 / 못 한 것

- `tests\check.ps1 -Turn rules -Budget 450` → `CHECK: OK [1m35s]`, 열쇠 `k1-52c0150`, tests fast 5 files · steps none, A~D ALL PASS(T559 · T572 · T575 PASS).
- 찬 자리(둘) 넷: 11 시간 창:0(`carnival_2` · `veteran_2`) · 02 시간 창:0(`fathers_sword_1` · `guild_hat`) · 08 밀착(`customs_dice` · `lace_1`) · 06 금지:0(`draper_silk` · `lace_2`). 07 굴리엘모는 열쇠마다 한 판(`veteran_1` 밀착 · 금지:3, `saffron_hand` 금지:0, `bet_falls` 덤 금지:2). T572 줄 `빠진 판 A 0 · T 0 · B 51 / 144판`.
- `-Full` · `-Long`은 안 돌림(묶음의 것은 R12f).

## 3. 계획과 다르게 한 것

- 반증 ⓐ는 셋째만 덤으로 지었다(계획의 문구대로 읽으면 같은 꼴).
- 판 집합 도우미 `_kind_boards`를 더했다 — 넘침 셈과 INFO를 한 곳에서(tech 권고).

## 4. 사용자가 결정할 것

없음. 메인이 대신 고른 것: `town_gown_1`을 `STORY_PENDING`에(5379 — 사연의 머리 말이 "도제 우두머리"뿐인 진짜 빠짐). 스토리 갈래에 알릴 것은 계획의 알림 절.

## 5. 다음 작업 제안

R12b — "장기 뒤에 끝내기" 틀 + 시험 판 셋(planner부터, 검토 둘 다).

검토 라운드: 계획 v1 tech 1회차 APPROVE(design은 로드맵 E8에서 승인 — 해당 없음).
