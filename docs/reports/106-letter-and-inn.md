# 계획 106 — 2막 연계 ㉠ 누이의 편지 · ㉡ 판관의 여관 (2026-12-14)

계획 `docs/plans/106-letter-and-inn.md` v2(검토 2회 — 1회차 design · tech 둘 다 REVISE(D1~D3 · T1~T4) → v2 2회차 둘 다 APPROVE). 가지 `story-106`(`story-105` 0cb79c4에서 냄), 작업 폴더 `C:\godot\bravi-096e2`. 결정 2855~2870(다음 빈 결정 2871), 테스트 T460(다음 빈 테스트 T461).

## 1. 한 일

- **C1 8abdaab — 걷기 줄 · 테스트 틀**(데이터 전, 바탕 견줌용): `tests/story_walk.gd` · `story_walk_main.gd` · `run_story_walk.ps1`(`walkratio2` · `walkgap2`), T430 ⑦, T408 ① `ACT2_CHAINS` · `HEAD_CHECK_END`, T420 ② · T189 ③ ㉱ · T409 범위, T460(`week2_frame_tests.gd`), T523 갈래 칸 `main` · `graze`. `check.ps1 -Long` OK(k1-b19e69c — 골든 넷 같음).
- **C2 e78ba1d — 데이터 · 표 · 골든**: 의뢰 열 `data/commissions/chains/inn_1~3` · `letter_1~4`, `data/commissions/variants/dandy_refusal` · `porter_stage` · `draper_customs`, 이야기 열 `data/tales/`, 머리 날 파일 열 `data/days/day_88 · 95 · 100 · 105 · 114 · 119 · 121 · 124 · 128 · 132`, `data/day_schedule.tres`(`load_steps` 238 → 258). 표: T490 열 줄(`ROW_COUNT` 150 → 170), 의뢰 트리 161 → 171, `R08E_FILES` 여덟 → 열둘, `story_tables.gd`(`CROSSOVER` 다섯 줄 · `CHARACTER_KINDS` pasqua → main), `counter_art_tests.gd`(`NO_PORTRAIT` 일곱 · `PORTRAITS` 셋). 골든 `tests/golden/story_walk_100.txt` · `tale_walk_100.txt` · `tale_walk_100_nostory.txt` · `story_walk_500.txt` 다시 씀. 사연 글자 수 180~252(가장 긴 것 `inn_2` 252).
- **C3 — 문서**: `docs/DECISIONS.md`(2855~2870) · `docs/rules/commissions.md`(연계 단락 · 한 번뿐인 판 단락 · 덧조건 단락의 `R08E_FILES`) · `docs/story/characters.md`(prudenza · pasqua · irene · lorenzo · giovanna · zanobi · bartolo · cornelia · rosanna · marzia · ferruccio · tomaso · emilio) · `characters-audit.md` · `docs/style/act2-faces.md` · `docs/BACKLOG.md`(106-3~5) · `docs/plans/097-act2-roadmap.md` · `docs/HANDOFF_BOARDS.md`(판 S-L-4 덧물음 (타) (파) (하)) · `docs/PROGRESS.md` · 이 보고서 · `CLAUDE.md` 9장 한 구절 · `docs/HANDOFF.md` · `docs/HANDOFF_HISTORY.md`.
- 판: `inn_1` 88 몸통 · 스침도 × 08 / `porter_stage` 95 다리 · 유효타만 × 11 / `inn_2` 100 첫 피 + 종 뒤 × 13 / `letter_1` 105 첫 피 + 찌르기 금지 × 01 / `letter_2` 114 첫 피 + 종 전 × 03 / `letter_3` 119 칼 든 팔 · 스침도 × 12 / `inn_3` 121 무장 해제 × 11(`knot.inn` · `inn_kept`) / `letter_4` 124 다리 · 스침도 + 멀리로 물러섬 금지 × 15(`knot.letter` · `letter_kept`) / `dandy_refusal` 128 차례(칼 든 팔 → 몸통) × 01 문 `knot.dojo` / `draper_customs` 132 머리 · 유효타만 × 08.
- `scripts/` 0줄.

## 2. 확인한 것 · 확인 못 한 것

**확인한 것**

- C1 `check.ps1 -Long` OK(k1-b19e69c — 골든 넷 같음).
- C2 첫 check에서 T233 · T426 · T409 셋 FAIL → 고침(결정 2868~2870) → tests ALL PASS, 골든 다시 쓴 뒤 `check.ps1 -Long` OK(k1-9467423 — fast A 88 · B 79 · C 115 · D 83 = 365 ALL PASS, 걸음 넷 OK, UI 79장 OK).
- 골든 날 견줌(`golden_day_diff -MinDay 88 -SkipFrame`) RESULT OK: `story_walk_100` 88~100 · `tale_walk_100` 95~100 · `tale_walk_100_nostory` 95~100 · `story_walk_500` 88~500, 88일차 앞 다름 0.
- 걷기 W(바탕 → 뒤):

| 줄 | 값 |
|---|---|
| `walkgap2`(88~135 창의 손으로 짠 판 없는 최장 연속) | always 25 → **4** · declinekey 25 → **4**(목표 4 이하 — 통과, BACKLOG 106-1 없음) · half 19 → 8 · halfb 19 → 8 · fail 24 → 19 · failhurt 24 → 19(보고만) |
| `walkratio2`(손으로 짠 판 / 결투) | always 3/144 2% → 13/144 9% · half 5 → 15(10%) · halfb 5 → 15(10%) · fail 6 → 16(11%) · failhurt 6/96 → 16/96(17%) · declinekey 2 → 12(8%) |
| `walkknot` | 손 여섯 모두 121일차 13 · 124일차 14(끝 12 → 14) |
| `walkchap` · `walkqueue` | 손 여섯 모두 바탕과 같음(6 · 7장 첫날 · 곁 첫날 그대로 — BACKLOG 106-2 없음) |
| `walkfoeweek2` | 최댓값 5(≤ 6), 늚: 01 1 → 2 · 03 2 → 3 · 12 2 → 3 · 13 1 → 2, 새로 08 1 · 11 1 · 15 1 |
| `walksum` | half · halfb의 `delayed` 1 → 2 · `deferred` 0 → 1(보고만) |
| `bandact` · `bandend` | 같음 |

- T490 실수 줄 값: `inn_1` 50 · `letter_3` 50 · `inn_2` 50(일찍 끝냄) · `letter_2` 70(늦음) · `letter_1` 75(찌름) · `inn_3` 20(시간 초과) · `letter_4` 75(물러섬) · `dandy_refusal` 75(몸통 먼저) · `porter_stage` 70 · `draper_customs` 70, 해냄은 모두 100. `inn_2` 해냄 대본의 끝 시각 125초(종 60초 뒤 · 30~180초 띠 안).

**확인 못 한 것**

- 손맛(판 S-L-4 덧물음 (타) (파) (하)), 창의 흐름, 그림(106b까지 프루덴차 · 파스콰의 의뢰 일곱은 색 도형).

**끝 확인**: `check.ps1 -Full -Long` OK(k1-bdfdf3f — fast 432 ALL PASS(A 103 · B 110 · C 125 · D 94) · stats 9 ALL PASS · smoke · counter · 걷기 골든 넷 같음 · 상대 찍기 57 · 패턴 찍기 139 · UI 178(같음 79 · 견줄 바탕 없음 99), 6분 5초). C3 문서(`characters.md` 포함)를 고친 트리에서 돌렸다 — T422~T425 통과.

## 3. 계획과 다르게 한 것

- **D1의 권고안 "끌어내기 × 01"을 쓰지 않았다**(2857): `docs/rules/commissions.md` 37행 · T520이 연속 막힘 버릇의 상대(바르톨로)를 끌어내기 판에 못 서게 한다. `letter_1`은 첫 피 + 찌르기 금지(디자인 검토자가 받아들임).
- **`dandy_refusal`을 `R08F_SWAPPED` · `PLANNED_SWAPS`에 더했다**(2868): T526 ①(`tests/swap_tests.gd`)이 차례 · 끌어내기 판의 집합을 `R08F_SWAPPED`와 견주고 예외가 없다(seq, 칼 든 팔 스침 → 몸통 유효타. 2회차 tech 검토의 권고를 작업 0에서 확인).
- **T409 ⑤ · T426 ⑤ 라**(2869): `week2_frame_tests.gd` `_door_slot_of`가 `DOOR_SLOTS`의 `s2_end_split.path`(`legs_only_s2_kept`)도 문 자리의 판으로 알아본다(꼬리 c2 · c7에 서 있는데 기대 목록에서 빠지던 틈). `character_tests.gd` `late_placement_problems`는 막간 창(79~98일차)의 머리 날 파일(`day_88` · `day_95`)도 tail_b로 친다 — 어김 표본 둘 더함.
- **C2b가 찾아 고친 표**(2870): `story_tests.gd` `kept_marks`(`inn_3` → `inn_kept` · `letter_4` → `letter_kept`), `tests/impact.psd1` `hand-act2-link-window` 글롭에 `day_88*` · `day_95*`, `stage_tests.gd` 무대 배정 열 줄, `second_opponent_tests.gd` 상대 표, `eighth_opponent_tests.gd` · `third_opponent_tests.gd` 의뢰 목록, `disarm_tests.gd` T530 목록에 `inn_3`, `story_tables.gd` `CROSSOVER` 다섯 줄(`inn_2` · `inn_3` · `letter_1` · `letter_2` · `letter_3`)과 `CHARACTER_KINDS` pasqua → main.
- 반영 안 한 비차단 권고: 바르톨로 귀띔 문장이 `letter_1`과 `dandy_refusal`에서 거의 같다(디자인 2회차) — BACKLOG 106-4.
- 낡은 글(고치지 않음 — BACKLOG 106-5): `overlay_tests.gd` 40행 T525 이름 "덧조건 일곱", `stage_tests.gd` 80행 이름 "의뢰 스물여덟".

## 4. 사용자가 결정해야 할 것(모두 막지 않음 — 기본값으로 갔다)

- ① **㉠ 끝 판의 상대 = 자노비**(2857 · 2861): 누이가 제 이름으로 동생과 "집안의 판"을 청한다. 기본값으로 감 — 다르게 하려면(페루초 · 코르넬리아 같은 맞은편 집의 칼) `letter_4` 한 파일 · T490 두 줄 · T523 `R08E_FILES` 한 줄 · 노트 두 사람(프루덴차 · 자노비)을 고친다.
- ② **㉡ 끝 판의 "떠돌이 칼잡이" = 로산나(가면 놀이패의 칼)**(2856): 기본값으로 감 — 다르게 하려면 `inn_3` 한 파일 · 파스콰 노트 한 줄.
- ③ **문 달린 첫 판에 마감을 두지 않음**(2860): 기본값으로 감 — 2757 · 2777은 `until_day`를 두라 했으나 T408 ②가 `until_day 0`을 요구한다(079). 마감 없이 다시 온 몫으로 기다린다 — 느슨할 뿐 손이 잃는 판은 없다.
- 손맛 물음은 판 S-L-4(108이 지음)의 덧물음 (타) (파) (하).

## 5. 다음 작업 제안

- 107(인물을 잇는 판 ㄱ — 로드맵 097 297행, 가지 `story-106`에서 `story-107`을 냄) — 2막 창의 비율(`walkratio2`)이 9~11%이고 `walkgap2`가 4라 한 번뿐인 판 3~4를 더 놓을 자리가 있다.
- 곁 세션: 106b(프루덴차 · 파스콰 그림) · 104b · 101b · 100b 시작 가능.

## 규칙 갈래에 알릴 파일

규칙 갈래(R09 — 작업 폴더 `bravi-r02b`)가 이 가지를 받을 때(또는 이 가지가 공용을 받을 때) 부딪칠 곳.

- **골든**: `tests/golden/story_walk_100.txt` · `tale_walk_100.txt` · `tale_walk_100_nostory.txt` · `story_walk_500.txt`(모두 88일차부터).
- **표 · 테스트**: `tests/score_script_tests.gd`(T490 스무 줄 · `ROW_COUNT` 170 — 합칠 때 수를 더한다), 의뢰 트리 171(`provoke_tests.gd` · `sequence_tests.gd` · `timed_tests.gd`), `tests/chain_tests.gd`(`CHAIN_DAYS` · `CHAIN_KEPT` · `ACT2_CHAINS` · `ONE_OFFS` · `GATED_ONE_OFFS` · T408 ① 막별 범위 · `HEAD_CHECK_END`), `tests/week2_frame_tests.gd`(T456 몸을 뗀 `_act2_days_errors` · T460 · T409 ⑤ `_door_slot_of`), `tests/long_frame_tests.gd`(T430 ⑦), `tests/counter_art_tests.gd`(`NO_PORTRAIT` 여덟 · `PORTRAITS`), `tests/story_tables.gd`(`CHARACTER_KINDS` · `CROSSOVER`), `tests/swap_tests.gd`(`R08F_SWAPPED` · `PLANNED_SWAPS`에 `dandy_refusal`), `tests/character_tests.gd`(`late_placement_problems`), `tests/story_tests.gd`(`kept_marks`), `tests/stage_tests.gd` · `second_opponent_tests.gd` · `eighth_opponent_tests.gd` · `third_opponent_tests.gd` · `disarm_tests.gd`(의뢰 목록 · 표 끝).
- **도구**: `tests/story_walk.gd` · `story_walk_main.gd` · `run_story_walk.ps1`(`walkratio2` · `walkgap2` — 기존 줄의 꼴은 그대로), `tests/impact.psd1`(`hand-act2-link-window`).
- **데이터**: `data/day_schedule.tres`(날 열 자리 · 이야기 열 — 손으로 합침), 새 날 파일 열(`data/days/day_88 … day_132`).
- **조합 · 덧조건**: 이 계획이 쓴 덧조건은 시간 창 둘(종 전 × 03 · 종 뒤 × 13) · 금지 멀리로 물러섬 × 15 · 금지 찌르기 × 01(첫 피 위), 본 조건 차례 × 01. `tests/overlay_tests.gd`(T523 `R08E_FILES` 열둘 · ② 갈래 칸 `main` · `graze` — 규칙 갈래가 표에 줄을 더했으면 손으로 합침), `long_frame_tests.gd` T420 ② · `week2_frame_tests.gd` T189 ③ ㉱ · T409(2862). 규칙 갈래의 덧조건 "버릇을 부름 금지" · "밀착에서 끝내기"가 들어오면 `letter_4`의 금지를 그쪽으로 바꿀지는 판 S-L-4 (타)의 답을 본다.

## 넘기는 것

- **106b**(곁 세션 — 프루덴차 · 파스콰 그림): `NO_PORTRAIT` 여덟(`circuit_prudenza` · `letter_1~4` · `inn_1~3`)의 `client_portrait`를 채우고 `PORTRAITS`로 옮김. `letter_4`의 이름 칸은 "프루덴차"(같은 그림).
- **107**: 2막 창의 비율(`walkratio2`) — 106 뒤의 값에서 한 번뿐인 판 3~4를 놓는다. `walkgap2` 창이 맞다.
- **110**(8장): `requires_knots ["letter"]` · `min_knots 1`(2865). ㉠은 늘 해냄 124일차에 맺는다(8장 136 앞 12일).
- **115**(9장): `["letter", "inn"]` · `2`. 로렌초의 "`knot.dojo` 없는 손에서 자노비 쪽에 섬", 바르톨로가 자노비 판에 이름을 넣는지(`letter_1`의 해냄 한마디는 열어 둠).
- **111**: `ACT2_CHAIN_WINDOWS`에 ㉢ ㉣의 창(125~175)을 더한다. 2777의 몫을 다시 셀 때 106의 문 달린 첫 판 둘을 넣는다.
- **121**(11장): 프루덴차 증인 줄은 `letter_kept`로 갈림. 자노비의 놀라움은 `letter_4`가 건드리지 않음(2857).
