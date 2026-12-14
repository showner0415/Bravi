# 계획 107 — 인물을 잇는 판 ㄱ (2026-12-14)

계획 `docs/plans/107-linking-games-a.md` v2(검토 2회 — 1회차 design REVISE(D1 몰이 판이 끝나는지 확인 없음 · D2 106 판 열과 조건 겹침) · tech REVISE(T1 `pippo_law` 대련 × 12 열쇠가 `physician_1`과 겹침) → v2 2회차 둘 다 APPROVE). 가지 `story-107`(`story-106` dc334ec에서 냄), 작업 폴더 `C:\godot\bravi-096e2`. 결정 2871~2879(다음 빈 결정 2880), 새 테스트 0(다음 빈 테스트 T461).

## 1. 한 일

- **C1 · C2 a0a04c4 — 한 커밋**(C1의 고침은 `tests/impact.psd1` 글롭 한 줄뿐이라 따로 확인 · 커밋하지 않음, V0은 106 보고서의 값): 의뢰 일곱 `data/commissions/variants/`(`hatter_stairs` · `usurer_brow` · `gambler_hand` · `pippo_law` · `hive_verdict` · `boar_ribbon` · `watch_ring`), 이야기 일곱 `data/tales/`, 머리 날 일곱 `data/days/day_93 · 98 · 103 · 116 · 125 · 130 · 133.tres`, 소식 둘 `data/story/news/pippo_sign_kept` · `pippo_sign`(6장 뒤 `wait_days` 11), `data/day_schedule.tres`(`load_steps` 258 → 274). 무대: `hatter_stairs` · `gambler_hand` 뒷골목, `usurer_brow` · `hive_verdict` 안뜰, `pippo_law` · `boar_ribbon` · `watch_ring` 광장. `scripts/` 0줄.
- **고친 테스트 · 표**: `chain_tests.gd`(`ONE_OFFS` 20 · `GATED_ONE_OFFS` 9) · `character_tests.gd`(`KNOWN_SHORT` 오타비아 줄 뺌, 라파엘레 줄은 `to "116"`으로 남음) · `overlay_tests.gd`(`R08E_FILES` 12 → 15) · `swap_tests.gd`(`PLANNED_SWAPS` · `R08F_SWAPPED`에 `hatter_stairs`) · `counter_art_tests.gd`(`PORTRAITS` 일곱) · `score_script_tests.gd`(T490 열네 줄 · `ROW_COUNT` 170 → 184) · `provoke_tests.gd` · `sequence_tests.gd` · `timed_tests.gd`(의뢰 트리 171 → 178) · `stage_tests.gd` · `second_opponent_tests.gd` · `third_opponent_tests.gd` · `fifth_opponent_tests.gd` · `ninth_opponent_tests.gd`(상대별 의뢰 목록) · `boar_drive_tests.gd`(T227 ④) · `impact.psd1`. 새 테스트 0.
- **C3 — 문서**: `docs/DECISIONS.md`(2871~2879 + 실행 줄) · `docs/rules/commissions.md`(한 번뿐인 판 단락 · 덧조건 단락의 `R08E_FILES` · SEQUENCE 단락) · `docs/story/characters.md`(boar · matteo · cecilia · pippo · ottavia의 S2 · S1 · 장점이 곧 약점 〔판〕, 나오는 판 열세 곳) · `characters-audit.md` · `docs/BACKLOG.md`(107-1 · 107-2 · 107-3 · 107-5) · `docs/plans/097-act2-roadmap.md` 297행 · `docs/HANDOFF_BOARDS.md`(판 S-L-4 덧물음 (거) (너) (더)) · `docs/PROGRESS.md` · 이 보고서 · `CLAUDE.md` 9장 한 구절 · `docs/HANDOFF.md` · `docs/HANDOFF_HISTORY.md`.
- 판: `hatter_stairs` 93 차례(다리 스침 → 칼 든 팔) × 13 / `usurer_brow` 98 머리 · 유효타만 × 01 / `gambler_hand` 103 칼 든 손 · 유효타만 × 12 / `pippo_law` 116 머리 · 유효타만(가면) × 12 / `hive_verdict` 125 몸통 · 유효타만 + 종 뒤 × 03(문 `knot.appeal`) / `boar_ribbon` 130 모자(리본) 스침도 + 찌르기 금지 × 09(자세 5 · 3) / `watch_ring` 133 첫 피 + 멀리로 물러섬 금지 × 05(문 `knot.veteran`). 소식 둘은 피포 S1(`carnival_kept`로 갈림).

## 2. 확인한 것 · 확인 못 한 것

**확인한 것**

- 첫 check에서 T72(`hatter_stairs` 무대가 광장으로 들어가 뒷골목으로 고침) · T227 ④(`boar_drive_tests.gd` — 리본 이름표가 붙은 의뢰가 `boar_drive` 하나라는 단언에 `boar_ribbon`을 더함) 두 줄이 떨어져 고침.
- `check.ps1 -Long` OK k1-60ea1de(fast 365 ALL PASS · 걸음 · UI 79 — UI DIFF 0). INFO: T410 한 번뿐인 판 20 · 문 달린 판 9, T404 둘인 열쇠 15(짝 표 15줄 — 그대로), T514 차례 판 8, T517 시간 창 판 7, T411 소식 32줄(장마다 2/2/11/13/0/4/0), T527 10판, T424 ottavia 4/4 모자람 0.
- 골든 넷(`story_walk_100` · `tale_walk_100` · `tale_walk_100_nostory` · `story_walk_500`): 넷 모두 첫 다름 93일차(계획의 어림 91보다 늦음), 91일차 앞 다름 0. `golddays` keys 11 · 12 · 12 · 416.
- T490 새 줄: 해냄 모두 100. 실수 — `hatter_stairs` "팔 먼저" 75 · `usurer_brow` 70 · `pippo_law` 70 · `gambler_hand` 70 · `hive_verdict` "일찍" 50(해냄 대본의 끝 시각 125초 — 종 60초 뒤 · 30~180초 띠 안) · `boar_ribbon` "찌름" 75 · `watch_ring` "물러섬" 75.
- 몰이 판 봇(`boar_ribbon`, 자세 5 · 3 그대로 — 사다리 안 탐, 60판씩): ⓖ 막는 손 100점 59 · 시간 초과 1 · 평균 84.4초(띠 시간 초과 ≤ 6 · 평균 ≤ 120 안), ⓗ 받아넘기는 손 100점 60 · 평균 29.4초(띠 100점 ≥ 54 · 평균 ≤ 90 안 — 평균이 30초 띠의 아래 끝에 닿음, 사람 손은 더 길 것으로 보고 그대로 둠 · 판 S-L-4 (거)).
- 걷기 W(창 88~135):

| 줄 | 값 |
|---|---|
| `walkgap2` | always 4 → **3**(시작 111일차 — 목표 3 이하 통과) · declinekey 4 → 4(시작 106 — BACKLOG 107-1) · half 8 → 8 · halfb 8 → 8 · fail 19 → 11 · failhurt 19 → 11 |
| `walkratio2` | always 13/144 9% → 20/144 14% · declinekey 12 → 19(13%) · half 15 → 22(15%) · halfb 15 → 22(15%) · fail 16 → 23(16%) · failhurt 16/96 → 23/96(24%) |
| `walkchap`(6 · 7장 첫날) | always 80 · 108, declinekey 82 · 108, half 95 · 117, halfb 98 · 120, fail · failhurt 115 · 142(걷기 골든의 93일차 앞 다름 0 · 장 첫날 그대로) |
| `walkqueue` | 최대 4(손 여섯 모두) |
| `walkfoeweek2` | 최댓값 5(06, ≤ 6) — 12는 4 · 05는 3 · 03은 3 · 01은 2 · 13은 2 · 09는 1 |
| `bandact` | 같음 |

- 창 88~135의 머리 판 셈(2874): 스침도 머리 판 넷(`inn_1` · `letter_3` · `letter_4` · `boar_ribbon`), 머리 · 유효타만 셋(98 · 116 · 132), 차례 둘(93 · 128), 받아 주기 0(BACKLOG 107-5).

**끝 확인**: `check.ps1 -Full -Long` OK(k1-34d5969 — fast 432 ALL PASS · stats 9 ALL PASS · smoke · counter · 걷기 골든 셋 · storylong · 상대 찍기 57 · 패턴 찍기 139 · UI 178, 문서 뒤 트리에서 한 부름 5분 27초). T424의 "노트에 없는 판" · "표가 낡음" INFO 0.

**확인 못 한 것**

- 손맛(판 S-L-4 덧물음 (거) (너) (더)), 창의 흐름(playtester 안 부름).

## 3. 계획과 다르게 한 것

- ① **C1을 따로 커밋하지 않았다**(2879): C1의 고침은 `tests/impact.psd1` 글롭 한 줄뿐이라 C2와 한 커밋 a0a04c4로 묶었다.
- ② **T227 ④**(`boar_drive_tests.gd`): 리본 이름표가 붙은 의뢰가 `boar_drive` 하나라는 단언에 `boar_ribbon`을 더했다 — 계획이 놓친 표.
- 검토 2회차의 비차단 둘 반영: `swap_tests.gd`의 `PLANNED_SWAPS` · `R08F_SWAPPED`에 `hatter_stairs`(tech), `pippo_law` 귀띔 문장을 "가면 속에서도 교본을 외는 학생이라, 칼 든 손을 두 번 스치면 첫 장으로 돌아간다네"로(design).
- 골든 첫 다름이 계획의 어림(91일차)보다 늦은 93일차였다(91일차 앞 다름 0이라 기준은 지킴).

## 4. 사용자가 결정해야 할 것(모두 막지 않음 — 메인이 대신 골랐다)

- ① **라파엘레 · 실비오 · 산드로는 099 결정 2783 · 2788대로 116 · 111로**(로드맵 297행과 다름): `KNOWN_SHORT`에서는 오타비아 줄만 빠지고 라파엘레 줄(`to "116"`)이 남는다. 다르게 하려면 라파엘레 판 하나를 이 계획에 더하고 두 줄을 다 지운다.
- ② **피포 S1은 판이 아니라 소식 둘**(2873): 099 표 117행의 "갈린 첫 문단"과 다름 — 한 번뿐인 판이 갈린 사본 둘을 못 세운다(T410). 다르게 하려면 테스트에 갈림 사본 표를 새로 두는 덧계획(BACKLOG 107-2).
- ③ **몰이의 "칼 없이 리본만" = 리본 스침도 + 찌르기 금지**(2872): 답답하면 금지를 시간 창 종 전으로 바꾼다(판 S-L-4 (거)).
- ④ **덧판 셋의 의뢰인 = 그림 있는 되풀이 의뢰인**(클라라 · 비토리오 · 가스파로 — 2874): "이름 없는 손님 위주"(2765) 대신 106 2858의 꼴을 이었다.
- 손맛 물음은 판 S-L-4(108이 지음)의 덧물음 (거) (너) (더).

## 5. 다음 작업 제안

- 108(2막의 가게 — 물건 2~3 · 되풀이해 쓰는 곳 하나 · 견습 둘째, 경제 파일을 건드리니 규칙 갈래에 알림, 판 S-L-4를 짓는다 — 로드맵 097 298행, 가지 `story-107`에서 `story-108`을 냄).
- 곁 세션: 106b · 104b · 101b · 100b 시작 가능.

## 규칙 갈래에 알릴 파일

규칙 갈래(R09 · R10 — 작업 폴더 `bravi-r02b`)가 이 가지를 받을 때(또는 이 가지가 공용을 받을 때) 부딪칠 곳.

- **골든**: `tests/golden/story_walk_100.txt` · `tale_walk_100.txt` · `tale_walk_100_nostory.txt` · `story_walk_500.txt`(모두 93일차부터 달라짐 — 91일차 앞 같음).
- **표 · 테스트**: `tests/score_script_tests.gd`(T490 열네 줄 · `ROW_COUNT` 184 — 합칠 때 수를 더한다), 의뢰 트리 178(`provoke_tests.gd` · `sequence_tests.gd` · `timed_tests.gd`), `tests/overlay_tests.gd`(`R08E_FILES` 열다섯 — 규칙 갈래가 표에 줄을 더했으면 손으로 합침), `tests/chain_tests.gd`(`ONE_OFFS` 스물 · `GATED_ONE_OFFS` 아홉), `tests/character_tests.gd`(`KNOWN_SHORT` 한 줄), `tests/counter_art_tests.gd`(`PORTRAITS`), `tests/swap_tests.gd`(`hatter_stairs`), `tests/boar_drive_tests.gd`(T227 ④), `stage_tests.gd` · `second_opponent_tests.gd` · `third_opponent_tests.gd` · `fifth_opponent_tests.gd` · `ninth_opponent_tests.gd`(의뢰 목록), `tests/impact.psd1`.
- **데이터**: `data/day_schedule.tres`(날 일곱 자리 · 이야기 일곱 · 소식 둘 — 손으로 합침), 새 날 파일 일곱(`data/days/day_93 … day_133`), 소식 둘(`data/story/news/pippo_sign*`).
- **조합 · 덧조건**: 이 계획이 쓴 덧조건은 금지 찌르기 × 09(모자 스침도 위) · 금지 멀리로 물러섬 × 05(첫 피 위) · 시간 창 종 뒤 × 03(몸통 유효타만 위), 본 조건 차례 × 13(다리 → 칼 든 팔) · 머리 × 01 · 머리 × 12 · 칼 든 손 × 12. 새 조건 타입 · `scripts/`는 0줄. 규칙 갈래의 "버릇을 부름 금지" · "밀착에서 끝내기" · 관중 앞에서가 이 가지에 들어오면 `boar_ribbon`의 금지를 그쪽으로 바꿀지는 판 S-L-4 (거)의 답을 본다.

## 넘기는 것

- **108**(2막의 가게): 이 계획은 경제 파일을 건드리지 않았다.
- **111**(㉢ ㉣): 실비오 · 산드로의 S1 · S2(099 2783). `ACT2_CHAIN_WINDOWS`에 125~175 창을 더할 때 107의 116 · 125 · 130 · 133일차 머리 날을 피한다.
- **116**(㉤ ㉥): 라파엘레 S2와 `KNOWN_SHORT` 라파엘레 줄.
- **117**(인물을 잇는 판 ㄴ): 브루노 S2 — `watch_ring`의 "브루노가 선 줄"과 어긋나지 않게. 루치아 S1 · 놀라움.
- **112**(로산나 S2 "놀이냐 결투냐"): `pippo_law`가 같은 칙령의 물음을 피포 쪽에서 먼저 말했다 — 로산나 쪽 판은 같은 낱말을 되풀이하지 않게.
- **3막 로드맵**: 문 달린 판을 못 받은 손의 체칠리아 · 오타비아 S2(BACKLOG 107-3), 피포 S1을 의뢰 판으로 세울지(107-2), 창 88~135의 받아 주기 머리 판(107-5).
