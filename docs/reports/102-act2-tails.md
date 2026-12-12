# 계획 102 — 2막 꼬리 `tail_c1~7` · S2 ㄱ(이네스 · 가스파로 · 클라라) (2026-12-13)

가지 `story-102`(작업 폴더 `C:\godot\bravi-096e2`, `story-101` f284844에서 냄 — 공용에 안 듦 · push 안 함). 계획 `docs/plans/102-act2-tails.md` v2, 결정 2816~2824, 새 테스트 T456.
검토 2회: v1 design REVISE(D1 이네스 S2가 해냄 손에게 뒤로 감 · D2 가스파로 S2가 이네스와 같은 동기) · tech REVISE(T1 W 표의 `front` 줄을 맞출 수 없음) → v2(새 planner) design APPROVE · tech APPROVE. 최종 판정: 통과.
커밋: 계획 `ecbc7e8` · C1 `8bce121` · C1b `16842bd` · C2 `113500b` · C3(문서 — 이 커밋).

## 1. 한 일

99~518일차의 꼬리를 `data/days/tail_c1~7.tres`로 바꿨다. `tail_b`의 차례를 그대로 잇되 이네스 · 가스파로 · 클라라의 자리 일부가 **2막 문 자리**다(문 `story.act.2` — 문이 없으면 같은 판 before, 있으면 S2 사본, 2816). 로드맵 108행의 "S1 사본에 `excluded story.act.2`"는 쓰지 않았다(S1 파일이 `tail_b*`와 같이 쓰여 80일차부터 골든이 움직임).

- **새 의뢰 여섯**(`data/commissions/variants/` — 같은 판 사본, 2817): `throw_match_pre_act2` · `throw_match_s2`(이네스 — 져 주기 × 01 court, c2 · c4 · c5 · c7, 사연 278자) · `throw_bet_pre_act2` · `throw_bet_s2`(가스파로 — 져 주기 × 01 alley, c1 · c3 · c4 · c6, 252자) · `milliner_hold_pre_act2` · `milliner_hold_s2`(클라라 — 버티기 × 06 alley, c3 · c6, 217자). before 셋은 `excluded_flags ["story.act.2"]`, S2 셋은 `requires_flags ["story.act.2"]`. 이네스는 "오라버니가 아는 판"(평판 0), 가스파로는 "진다"에 몰린 판을 뒤집는 짜고 치기(궂은일), 클라라는 베아트리체 7단의 까닭.
- **일정**: `data/days/tail_c1~7.tres`(새), `data/day_schedule.tres`(ext_resource `tc_1~7` · `load_steps` 233 · 99~518번째 칸), `dance_dawn.tres`의 `requires_flags ["zanobi_met"]`(2820).
- **테스트**(2821 · 2822): `story_tables.gd`(`DOOR_SLOTS` 셋 · `TAIL_C_FROM`) · `week2_frame_tests.gd`(새 T456 · `SCHEDULE_PAIRS` · T189 · `_door_day` 막 문 · T409 셋째 세트) · `long_frame_tests.gd`(T420 ② ③ ④ · T430 ⑤ ⑥) · `character_tests.gd`(`KNOWN_SHORT` 세 줄 뺌 · `s2_same_duel_problems`) · `chain_tests.gd`(`_same_duel_base` 두 번 거침 · T428 · T429) · `stage6_tests.gd` · `score_script_tests.gd`(T490 여섯 줄 · `ROW_COUNT` 136) · `counter_art_tests.gd` · `stage_tests.gd` · `second_opponent_tests.gd` · `sixth_opponent_tests.gd` · 의뢰 트리 수 151(`provoke_tests` · `sequence_tests` · `timed_tests`) · `impact.psd1`(규칙 `hand-act2-tails`).
- **걷기 도구**(2822): `story_walk.gd`의 `ACT2_FOE_WINDOW` · `foe_lines`의 99-198 창 · 새 `foe_week_window_lines`, `story_walk_main.gd`, `run_story_walk.ps1`의 출력 거름 목록에 `walkfoeweek2`(C1b).
- **문서**: `docs/DECISIONS.md` 2816~2824 · `docs/rules/commissions.md` 76행 · `docs/rules/day-and-reputation.md` 18행 · `docs/story/characters-audit.md` 102 줄 · `docs/story/characters.md`(S2 줄 넷 · 나오는 판) · `docs/BACKLOG.md`(닫음 셋 · 글 몫 · 넘김 · 다시 잼 · 새 줄 102-1~4) · `docs/plans/097-act2-roadmap.md` 102 줄 · `docs/PROGRESS.md` · 이 보고서 · `CLAUDE.md` 9장(`docs/HANDOFF.md`는 메인이 따로).

변경 파일(코드 · 데이터 · 테스트 — 계획 `ecbc7e8` 이후 C1~C2):

- 데이터(15): `data/day_schedule.tres` · `data/days/tail_c{1~7}.tres` · `data/commissions/variants/{throw_match,throw_bet,milliner_hold}_{pre_act2,s2}.tres` · `dance_dawn.tres`
- 테스트 · 도구(26): `tests/story_walk.gd` · `story_walk_main.gd` · `run_story_walk.ps1` · `long_frame_tests.gd` · `story_tables.gd` · `week2_frame_tests.gd` · `character_tests.gd` · `chain_tests.gd` · `stage6_tests.gd` · `score_script_tests.gd` · `counter_art_tests.gd` · `stage_tests.gd` · `second_opponent_tests.gd` · `sixth_opponent_tests.gd` · `provoke_tests.gd` · `sequence_tests.gd` · `timed_tests.gd` · `audio_tests.gd` · `impact.psd1` · `golden/story_walk_100.txt` · `story_walk_500.txt` · `tale_walk_100.txt` · `tale_walk_100_nostory.txt`
- `scripts/` diff 0 · `data/days/tail_b*` · `day_*` diff 0.

## 2. 확인한 것 · 확인 못 한 것

- C1 `check.ps1` OK(k1-56eb31c) · C2 `check.ps1 -Long` OK(k1-ee3e29d — fast 361 ALL PASS(A 88 · B 77 · C 113 · D 83), storygold · storygold100 · storygold500 · storylong OK, UI 76장 OK). `INFO T424`: clara · gasparo · ines `단계 3/3`, `표가 낡음` · `표 밖 모자람` · `노트에 없는 판` 0줄. `INFO T409` 세 세트(99~105일차 앞 셋: 06 6 · 07 5 · 01 2 · 03 2 · 04 2 · 02 1 · 05 1 · 13 1 · 14 1).
- **계획 끝의 `check.ps1 -Full -Long`**: `CHECK: OK`(k1-8be825f — fast 428 ALL PASS(A 103 · B 108 · C 123 · D 94) · stats 9 · 스모크 · 카운터 · storygold 넷 · storylong · 상대 찍기 57 · 패턴 126 · UI 174 same, 부름 두 번 — 첫 부름은 PARTIAL). 첫 `-Full`에서 스모크가 한 번 떨어졌다: `tests/day_smoke.gd`의 긴 일정 다리가 99일차를 92일차와 같은 객체로 견주던 줄(이제 `tail_b` / `tail_c`라 다름) — 106일차와 견주도록 고쳤다(계획에 없던 고침 셋째, 좁은 check는 스모크를 고르지 않아 `-Full`에서야 보였다).
- **골든 날 견줌**: `golden_day_diff -MinDay 99` → `story_walk_100` first 99 last 100 keys 2 · `tale_walk_100` 99~100 keys 6 · `tale_walk_100_nostory` 99~100 keys 6 · `story_walk_500` 99~500 keys 460, other 0, `RESULT: OK`(99일차 앞 다름 0). OLD14 · 이벤트 골든은 그대로. 첫 시도는 verifier가 상대 경로로 `C:\godot\bravi`(main)의 스크립트를 돌려 헛돌았다(main의 골든은 같은 내용으로 다시 쓰여 `git status` 깨끗) — 절대 경로로 다시 함(BACKLOG 102-4).
- **W0(tail_b 바탕, 손 여섯 500일) = W(tail_c)** — 수가 글자까지 같다:

| 줄 | 값 |
|---|---|
| `walkfoeweek2` 최댓값 | **5** — 상대 06 굴리엘모(always · half · fail · failhurt · declinekey는 첫날 99, halfb는 101). 6 이상 0줄 |
| `walkfoe,<손>,99-198` always · half · declinekey | 06 72 · 02 58 · 04 29 · 12 29 · 05 28 · 13 28 · 01 14 · 03 14 · 07 14 · 14 14 |
| `walkfoe,halfb,99-198` | 06 71 · … · 15 1(나머지 위와 같음) |
| `walkfoe,fail · failhurt,99-198` | 01 13 · 15 1(나머지 같음) |
| 08 · 11 | 2막 창의 앞 셋에 0 |
| `sameopp=` | always 1 · half 1 · halfb 0 · fail 1 · failhurt 1 · declinekey 0 |
| `bandact` 6장 첫날 | 80 · 95 · 98 · 115 · 115 · 82(101과 같음 — R3 이상 없음) |

- **빈도 줄의 2막 창 수**(BACKLOG에 적음 · 고름은 113): 096-2(04) 29 · 080-4(08) 0 · 080c-7(01) 14(fail 13) · 083-2(12) 29 · 085-1(13) 28 · 068b-5 `sameopp` 위 · 070-4 해당 없음.
- **확인 못 한 것**: 창에서의 눈 판정 · 손맛(새 사연 셋은 사용자가 읽을 것). 101에서 넘어온 BACKLOG 101-4(저장 쓰기 셋 · 새 UI 장 눈 판정)는 그대로 남음.

## 3. 계획과 다르게 한 것

- **① `tests/audio_tests.gd` T6173**: `throw_bet`의 같은 판 사본 둘(`throw_bet_pre_act2` · `throw_bet_s2`)이 곡 `mus_duel_sly`를 그대로 가져 예외 목록에 더함(열일곱 → 열아홉). `throw_match_*`는 same_as가 빈 칸이라 빈 칸.
- **② T456의 어김 표본 ②**: 거른 목록은 before를 이미 빼서 표본이 잡히지 않았다. `_act_copy_errors`에서 `_act_line_errors`(목록을 받음)를 갈라 거르지 않은 목록으로 본다.
- **③ `tests/run_story_walk.ps1`**(C1b): 출력 거름 목록에 `walkfoeweek2`를 더함 — W0 첫 걷기에서 줄이 0이었다(계획에 없던 고침).
- **④ 골든 쓰기**: 첫 시도가 상대 경로 탓에 main에서 헛돌아 절대 경로로 다시 함(BACKLOG 102-4).

## 4. 사용자가 결정해야 할 것

막는 것 없음(메인이 대신 골랐다 — 알림).

- **알림 ① 골든**: 걷기 골든 넷(`story_walk_100` · `tale_walk_100` · `tale_walk_100_nostory` · `story_walk_500`)이 **99일차부터** 다르다. OLD14 · 이벤트 골든은 그대로.
- **알림 ② 머리 날 단언(BACKLOG 092-5 닫음)**: T420 · T189 · T192가 99일차 뒤의 칸을 "`day_` 파일이면 건너뛰고 아니면 `tail_cK`"로 본다. 뒤 계획이 99일차 뒤에 머리 날 파일을 넣어도 이 셋은 안 깨진다.
- **알림 ③ S2가 서는 날(2816)**: 6장이 80일차에 열려도 2막 손은 98일차까지 `tail_b*`의 S1을 보고 S2는 99일차 `tail_c*`부터 선다. 99~115일차에 아직 2막이 아닌 손(걷기에서는 fail · failhurt)은 S2 자리에서 같은 판의 S0 글을 본다(S1 글이 그 열엿새만 빠짐). 이네스 해냄 손(`sister_sword_kept`)이 그 기간 2막 전이면 대련(`throw_match_s1_kept`) 대신 늦은 사본의 져 주기(`throw_match_pre_act2`)를 본다 — 2막에 들면 S2가 "오라버니가 아는 판"으로 잇는다.
- **알림 ④ 가스파로 S2는 같은 판(져 주기)이다(2819)**: (대련, 바르톨로)가 T404에서 이미 둘이라 바뀜은 글로만 선다("진다"에 몰린 판을, 제 돈은 한 푼도 안 걸고 뒤집는 짜고 치기 — 거래 문구는 이네스에게만). "결과로 갈리는 사람"은 103. 손맛 판(113의 S-L-5)에서 "또 져 주기"가 거슬리면 103b 또는 113이 조건을 바꾼다(BACKLOG 102-2).
- **101에서 이어진 것**(그대로 열림): 열쇠 조합 ①(BACKLOG 101-2) · 판 S-L-3 · 판 S-L-2 · `fathers_sword_1`의 말씨 · BACKLOG 095c-2(76일차 판의 자리).

## 5. 다음 작업 제안

- **103**(S2 ㄴ — 에밀리오 · 오르솔라 · 비토리오, 같은 꼴 2816 · 결과로 갈리는 사람 하나 · 096d-1 · 096d-2).
- **곁 세션 101b**(아델레 바뀜 그림) · **100b**(자노비의 그림): 시작 가능.
- 번호: 다음 빈 결정 2825, 다음 빈 테스트 T457.

## 103 · 112 · 113에 넘기는 것

- **103**: 같은 꼴(문 `story.act.2` 문 자리 · 같은 판 S2 · `s2_same_duel`)로 에밀리오 · 오르솔라 · 비토리오. 096d-1(02 브루노 · 03 로렌초의 까닭), 096d-2(`first_blood_usurer_pre_exam` 문 자리), 결과로 갈리는 사람 하나(2819 — `story.end.circuit.*`). `tail_c`의 자리 표는 계획 2817.
- **112**: c7의 `milliner_hold_pre_mask` 문 자리(096d2-2의 남은 반)와 로산나의 `clara_mask` 둘째 사본(096e3-1 ㉠) — `tail_c`에서 로산나 판은 c7 하나(2818 · BACKLOG 102-3).
- **113**: `dance_dawn`의 꼬리 자리(2820 · 102-1), 둘째 세트 `tail_c2*`, 빈도 줄 일곱의 고름, 가스파로 S2의 조건 바꿈 후보(102-2).

## 규칙 갈래에 알릴 파일

규칙 갈래(R09 — 작업 폴더 `bravi-r02b`)가 이 가지를 받을 때 부딪칠 곳.

- **데이터**: `data/day_schedule.tres`(99~518칸 · ext_resource 일곱), `data/days/tail_c1~7.tres`(새 — 규칙 갈래가 `tail_b*`의 판에 덧조건을 얹으면 `tail_c*`의 같은 판에도), 새 의뢰 여섯(same_as가 규칙 갈래에서 바뀌면 before · S2의 판 칸도 같이 — T426 ⑧이 잡는다), `dance_dawn.tres`의 문.
- **표**: `tests/story_tables.gd`(`DOOR_SLOTS` 셋 줄 · `TAIL_C_FROM`), `tests/score_script_tests.gd`(T490 여섯 줄 · `ROW_COUNT` 136), 의뢰 트리 수 151, `week2_frame_tests.gd`(`SCHEDULE_PAIRS` · T456), `long_frame_tests.gd`(T420), `story_walk.gd`(2막 창), `tests/audio_tests.gd`(곡 예외 열아홉).
- **골든**: 걷기 골든 넷(99일차~).
