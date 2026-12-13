# 계획 103 — S2 ㄴ(에밀리오 · 오르솔라 · 비토리오의 2막 사본) · 결과로 갈리는 사람(오르솔라) (2026-12-13)

가지 `story-103`(작업 폴더 `C:\godot\bravi-096e2`, `story-102` 45d9cc2에서 냄 — 공용에 안 듦 · push 안 함). 계획 `docs/plans/103-act2-s2-second.md` v1.1, 결정 2825~2830, 새 테스트 함수 없음(T457은 비워 둠).
검토 2회: v1 design APPROVE · tech REVISE(T1 — T421 ④ `long_frame_tests.gd`의 막 · 장 끝 표시 배열 단언이 빠짐) → v1.1(메인이 직접 고침 — 권고 셋도 받음: split 놓임 어김 표본 · `legs_only_s2_kept` 첫 문장 "이 가게가 사범님께 그은 그 한 줄을 판관이 적었대요." · 알림 ⑤의 단 귀띔 구절) tech APPROVE, design 이전 승인 유지. 최종 판정: 통과.
커밋: 계획 `6dffbb4` · C1 `4355655` · C2 `cfbc270`(문서 — 이 커밋).

## 1. 한 일

에밀리오 · 오르솔라 · 비토리오의 자리를 **2막 문 자리**(문 `story.act.2` — 102의 꼴, 2816)로 바꿨다. S0 · S1 파일 · `tail_b*` · 머리 날 파일 · `data/day_schedule.tres` · `scripts/`는 0줄.

- **자리**(2825): 에밀리오 = c2 · c7의 `draper_apron` 묶음 → [`draper_apron_pre_act2` · `draper_apron_s2`](× 07 굴리엘모, c4의 S1 × 세라피나는 그대로). 오르솔라 = c1 · c2 · c4 · c7의 `legs_only` 묶음 → [`legs_only_pre_act2` · `legs_only_s2` · `legs_only_s2_kept`](× 02 브루노). 비토리오 = c5 · c6의 `first_blood_usurer` 묶음과 c3의 마르치아 문 자리 둘 → [`first_blood_usurer_pre_act2` · `first_blood_usurer_s2`](× 03 로렌초).
- **새 의뢰 일곱**(`data/commissions/variants/` — 같은 판 사본, 2826): before 셋은 `excluded_flags ["story.act.2"]`, S2는 `requires_flags ["story.act.2"]`. 동기는 서로 다르다 — 에밀리오는 굴리엘모와 마주 앉아 법정 밖에서 닫는 판(평판 0), 오르솔라는 끝을 보지 않는 칼을 구경꾼에게 보이는 판(평판 0), 비토리오는 구경 값을 셈하는 쪽(궂은일 그대로). 사연 227~253자.
- **결과로 갈리는 사람 = 오르솔라**(2827): 6장을 해낸 손(`story.end.circuit.kept`)은 `legs_only_s2_kept`, 그 밖의 2막 손은 `legs_only_s2`(`excluded ["story.end.circuit.kept"]`).
- **096d-1 · 096d2-1 글 몫**: 오르솔라 S2 첫 문단이 브루노 8단, 비토리오 S2가 로렌초 7단, 에밀리오 S2가 굴리엘모 7단의 까닭을 모든 2막 손에게 준다. **096d-2**: c3 닫음, c7은 112.
- **테스트**(2828): `tests/story_tables.gd`(`DOOR_SLOTS` 줄 셋 · `s2_end_split`) · `character_tests.gd`(T426 ⑧ 마 `s2_split_problems` · `KNOWN_SHORT`의 emilio · orsola · vittorio 줄 삭제) · `week2_frame_tests.gd`(T456 장 끝 갈래 · 어김 표본 · `_folded_copies`) · `long_frame_tests.gd`(T421 ④ 표시 배열) · `chain_tests.gd` · `stage6_tests.gd`(접기) · `score_script_tests.gd`(T490 여덟 줄 · `ROW_COUNT` 144) · `counter_art_tests.gd` · `stage_tests.gd` · `second_opponent_tests.gd` · `third_opponent_tests.gd` · `seventh_opponent_tests.gd` · `provoke_tests.gd` · `sequence_tests.gd` · `timed_tests.gd`(트리 158) · `impact.psd1`(`hand-act2-tails` 글롭) · 골든 넷(`story_walk_100` · `tale_walk_100` · `tale_walk_100_nostory` · `story_walk_500`).
- **문서**: `docs/DECISIONS.md` 2825~2830 · `docs/rules/commissions.md` 76행 · `docs/story/characters.md`(S2 줄 셋 · 나오는 판 · 상대 쪽 줄) · `docs/story/characters-audit.md`(103 줄 · 상대 셋 · 의뢰인 셋) · `docs/BACKLOG.md`(096d-1 닫음 · 096d-2 · 096d2-1 일부 · 096-2 · 085-1 다시 잼 · 102-3 · 새 줄 103-1~3) · `docs/plans/097-act2-roadmap.md` 103 줄 · `docs/PROGRESS.md` · 이 보고서 · `CLAUDE.md` 9장(`docs/HANDOFF.md`는 메인이 따로).

변경 파일(코드 · 데이터 · 테스트, 계획 `6dffbb4` 이후 C1):

- 데이터(14): `data/days/tail_c{1~7}.tres` · `data/commissions/variants/{draper_apron,legs_only,first_blood_usurer}_{pre_act2,s2}.tres` · `legs_only_s2_kept.tres`
- 테스트(명단 · 표 · 골든 포함, 위 목록). `scripts/` · `data/day_schedule.tres` · `tail_b*` · `day_*` diff 0.

## 2. 확인한 것 · 확인 못 한 것

- C1 `check.ps1 -Long` `CHECK: OK` k1-2f844d3 — fast 361 tests ALL PASS(A 88 · B 77 · C 113 · D 83) · storygold · storygold100 · storygold500 · storylong OK · UI 76 same. `INFO T424`: emilio 판 11/4 · orsola 13/4 · vittorio 12/4 모두 모자람 0 · 단계 3/3, `표가 낡음` · `표 밖 모자람` · `노트에 없는 판` 0줄, `KNOWN_SHORT` 단계 줄 0. `INFO T409` 99~105일차 앞 셋의 상대별 수: 06 7 · 07 6 · 03 2 · 01 2 · 02 1 · 14 1 · 05 1 · 13 1.
- **계획 끝의 `check.ps1 -Full -Long`**: ``check.ps1 -Full -Long` `CHECK: OK`(k1-2f844d3 — fast 428 · stats 9 · 스모크 · 카운터 · storygold 넷 · storylong · 상대 57 · 패턴 126 · UI 174)`
- **골든 날 견줌**(`golden_day_diff -MinDay 99` `RESULT: OK`): `story_walk_100` 99~100 keys 4 · `tale_walk_100` 99~100 keys 6 · `tale_walk_100_nostory` 99~100 keys 6 · `story_walk_500` 99~500 keys 747, other 0 — 99일차 앞 다름 0.
- **W 표**(102의 W0 = W와 견줌):

| 줄 | 값 |
|---|---|
| `walkfoeweek2` 최댓값 | **5** — 상대 06 굴리엘모(half · fail · failhurt 99일 창, halfb 101). 102와 같음, 6 이상 0줄 |
| `walkfoe,<손>,99-198` 손 여섯 | 07 29 · 03 28 · 04 14 · 13 14(기대 그대로: 04 29 → 14, 07 14 → 29, 13 28 → 14, 03 14 → 28), 그 밖의 상대는 102와 같음 |
| `bandact` 6장 첫날 | 80 · 95 · 98 · 115 · 115 · 82(그대로) |
| `sameopp=` | always 1 · half 1 · halfb 0 · fail 1 · failhurt 1 · declinekey 0(102와 같음) |

- **결과로 갈리는 쪽**(`-Long` 로그의 99~198일차): always · half · halfb는 `legs_only_s2_kept`만(각 230번, `legs_only_s2` 0), fail · failhurt는 `legs_only_pre_act2` 10번 뒤 `legs_only_s2` 220번, declinekey는 `legs_only_s2`만 230번. 한 손에서 kept 뒤 s2가 다시 나온 일 0.
- **always의 갈림 쪽 = kept**(골든 500): 99일차 둘째 칸 `legs_only_s2_kept/opponent_02` · 100일차 첫 칸 `draper_apron_s2/opponent_07` · 101일차 둘째 칸과 103일차 셋째 칸 `first_blood_usurer_s2/opponent_03`, `digest,always,99~105`에 새 pre_act2 0. fail 손: 100일차 첫 칸 `draper_apron_pre_act2/opponent_07` · 101일차 둘째 칸 `first_blood_usurer_pre_act2/opponent_03`.
- **확인 못 한 것**: 창에서의 눈 판정 · 손맛(새 사연 일곱은 사용자가 읽을 것), BACKLOG 101-4(저장 쓰기 셋 · 새 UI 장 눈 판정)는 그대로.

## 3. 계획과 다르게 한 것

- **① 노트의 사본 이름**: `docs/story/characters.md` bruno · guglielmo · lorenzo의 S1 줄 끝 구절에 사본 이름을 백틱 낱말로 적었더니 T425(백틱 플래그 고아)가 떨어져 경로(`data/commissions/variants/….tres`)로 바꿨다.
- **② T456 어김 표본 ④**(구현자): `[act.1, act.2]`에 split만 선 꼴로 "끝 표시 없는 split" 규칙에 걸리게 했고, `_act_line_errors`의 기존 before · step_base 검사는 그대로 둔 채 split 규칙을 뒤에 더했다.
- **③ T6173 곡 예외**: 그대로 열아홉 — 새 셋의 S0에 곡 칸이 없다.

## 4. 사용자가 결정해야 할 것

막는 것 없음(메인이 대신 골랐다 — 알림).

- **알림 ① 골든**: 걷기 골든 넷이 **99일차부터** 다르다(100일 골든은 99 · 100일차). OLD14 · 이벤트 골든은 그대로.
- **알림 ② 결과로 갈리는 사람은 오르솔라(2827)**: 6장 「지켜보는 사람」을 해낸 손(`story.end.circuit.kept`)과 그 밖의 손(아직 열림 · 못 해냄 · 돌려보냄)이 서로 다른 S2 글을 본다. 판(다리 × 브루노)은 같다 — 글만 갈린다. 글의 차가 읽히는지는 판 S-L-5(BACKLOG 103-1).
- **알림 ③ c3의 마르치아 문 자리를 2막 문 자리로(2825)**: 096d-2를 c3에서 닫는다. 대신 `knot.masterpiece` 손은 2막 꼬리에서 마르치아(`usurer_exam`)를 c7에서만 만난다(99~198일차 걷기 13: 28 → 14, 03: 14 → 28). c7의 문 자리(문 둘 — `knot.masterpiece` · `story.act.2`)는 102가 넘긴 c7 클라라 자리(102-3)와 함께 112로(103-2).
- **알림 ④ 에밀리오 S2는 굴리엘모 쪽 판이고 c2 · c7에만(2825)**: c4의 S1 사본(× 세라피나)은 남긴다. 2막 창에서 세라피나가 반으로 준다(04: 29 → 14, 07: 14 → 29) — BACKLOG 096-2(세라피나의 빈도)의 고름은 113 그대로(103-3).
- **알림 ⑤ 99~115일차의 2막 전 손**(102 알림 ③과 같은 꼴): 바뀐 자리에서 같은 판의 S0 글을 본다(S1 글이 그 열엿새만 빠진다 — S1을 보던 손은 S1에 든 8단 · 7단 귀띔도 그 기간 잃는다. 로렌초 S0 귀띔에는 둘째 찌르기가 없다). 에밀리오 c2 · c7에서 `draper_silk_done` 손은 그 기간 세라피나 대신 굴리엘모를 만난다.
- **이어진 것**(그대로 열림): BACKLOG 101-4 · 판 S-L-3 · 판 S-L-2 · 095c-2(76일차 판의 자리).

## 5. 다음 작업 제안

- **104**(새 상대 엘비라 16 — 곁 104b).
- **곁 세션 101b**(아델레 바뀜 그림) · **100b**(자노비의 그림): 시작 가능.
- 번호: 다음 빈 결정 2831, 다음 빈 테스트 T457.

## 112 · 113에 넘기는 것

- **112**: c7의 `first_blood_usurer_pre_exam` · `milliner_hold_pre_mask` 문 자리(문 둘 겹침 틀 — 103-2 · 102-3), 로산나의 `clara_mask` 둘째 사본.
- **113**: 빈도 줄(096-2 · 085-1 · 080-4 · 080c-7 · 083-2)의 고름 · 103-3(에밀리오 c4의 S1) · 103-1(결과로 갈리는 사람이 하나뿐) · 102-1 · 102-2.

## 규칙 갈래에 알릴 파일

규칙 갈래(R09 — 작업 폴더 `bravi-r02b`)가 이 가지를 받을 때 부딪칠 곳.

- **데이터**: `data/days/tail_c1~7.tres`(자리 바꿈), 새 의뢰 일곱(same_as `draper_apron` · `legs_only` · `first_blood_usurer`가 규칙 갈래에서 바뀌면 before · S2의 판 칸도 같이 — T426 ⑧이 잡는다).
- **표**: `tests/story_tables.gd`(`DOOR_SLOTS` 셋 줄 · `s2_end_split`), `tests/score_script_tests.gd`(T490 여덟 줄 · `ROW_COUNT` 144), 의뢰 트리 수 158, `character_tests.gd`(⑧ 마 · `KNOWN_SHORT`), `week2_frame_tests.gd`(T456 · `_folded_copies`), `long_frame_tests.gd`(T421 ④), `chain_tests.gd` · `stage6_tests.gd`(접기).
- **골든**: 걷기 골든 넷(99일차~).
