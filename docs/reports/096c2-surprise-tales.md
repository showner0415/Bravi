# 보고서 096c2 — 되풀이 입체화 ㄷ 둘째: 놀라움 이야기 둘 (2026-12-09)

계획 `docs/plans/096c2-surprise-tales.md` v1, 결정 2568~2578. 가지 `story-096c2`(096c 끝 위). 커밋: 계획 v1 `b5afad8` · 작업 0c `6b295ad` · C1 `71fd095` · C3(이 문서).
검토 1라운드: design 1회 APPROVE(비차단 — `dance_hall` 무대 안뜰 ↔ 사연 마루 → 사연 첫 문단을 "제 무도회장 안뜰을 내드렸어요"로 받음) · tech 1회 APPROVE(비차단 — V1 ③ 멈춤 조건을 `EARLY` · 새 이름 밖 둘로 → 받음). 최종 APPROVE/APPROVE.

## 1. 한 일

- **놀라움 이야기 둘**(새 `data/commissions/variants/draper_belt.tres` · `dance_hall.tres`, 이야기 `data/tales/draper_belt.tres`(87일차부터) · `dance_hall.tres`(90일차부터)):
  - `draper_belt` — 포목상 에밀리오 × 01 바르톨로, 몸통 유효타만, 광장, 문 `knot.fathers_sword`. 아버지 칼을 찾아 들뜬 바르톨로가 그의 가게 앞에 결투장을 내밀자 칼띠 감을 외상으로 대 준다(판의 결과와 상관없이).
  - `dance_hall` — 무용 교사 오르솔라 × 05 아고스티노, 대련(3 · 3), 안뜰, 문 `knot.dojo`. 제 무도회장 마루를 사범의 공개 시합 자리로 내준다.
- **머리 날 파일 둘**(새 `data/days/day_87.tres` = `draper_belt` + `tail_b3` − `first_blood`, `day_90.tres` = `dance_hall` + `tail_b6` − 오르솔라 판 둘). `data/day_schedule.tres`: ext 넷, `load_steps` 181, 87 · 90번째 칸이 머리 날 파일, `tales` 끝 둘, 다른 칸 0.
- **문의 고름**(2569): `knot.fathers_sword` · `knot.dojo`. `_gate_errors`를 넓히지 않았다. 까닭 — 규칙 문서와 지금의 모든 문(`GATED_ONE_OFFS` · `NEW_FACES` · `DOOR_SLOTS`)이 `knot.<연계>` 꼴이고, `knot.fathers_sword`는 sister_sword의 결과와 상관없이 서서 노트의 "결과는 묻지 않는다"가 그대로 참이며, 테스트 함수 0줄로 끝난다. 잃는 손은 칼을 되찾았으나 끝 판을 거절했거나 못 만난 손뿐이고 그 손은 `throw_match_s1_late`를 받는 매듭 없는 손이라 갈림과 맞다.
- **표 · 명단**(테스트 함수 0줄 · `scripts/` 0줄 · 상대 파일 0줄): `tests/chain_tests.gd` `GATED_ONE_OFFS` 셋, `tests/story_tables.gd` `PAIRED`(dance_hall ↔ spar), `tests/score_script_tests.gd` T490 46줄, 명단 `PORTRAITS` · `ASSIGNED` · 05 · second.
- **노트 넷**(`docs/story/characters.md`): 에밀리오 · 오르솔라 놀라움 〔판〕, 오르솔라 장점이 곧 약점 〔판〕, 바르톨로 · 아고스티노 나오는 판.
- **골든**: `story_walk_100` · `tale_walk_100` · `tale_walk_100_nostory` · `story_walk_500` 다시 씀.
- **문서(C3)**: `docs/DECISIONS.md`(계획 096c2 절), `docs/story/characters-audit.md`(`INFO T424` — 에밀리오 9 · 오르솔라 7 · 바르톨로 7 · 아고스티노 11, 096 배정 줄), `docs/rules/commissions.md`(`GATED_ONE_OFFS` 세 줄 · 놀라움 두 판), `docs/rules/day-and-reputation.md`(87 · 90일차는 머리 날 파일), `docs/BACKLOG.md`(096-1 닫음, 096c2-1 새로), `docs/HANDOFF_BOARDS.md`(볼 거리), `docs/plans/091-long-run-roadmap.md`, `docs/PROGRESS.md`, `CLAUDE.md` 9장, `docs/HANDOFF.md` · `docs/HANDOFF_HISTORY.md`.

## 2. 확인한 것 / 못 한 것

- **글자 수**: 사연 `draper_belt` 213(117 / 95), `dance_hall` 211(103 / 107) — T117(280자 · 문단 둘) 안. 한마디 모두 45자 이하.
- **확인 ①**(C1b 뒤, 트리 `e161d06`): `check.ps1 -Steps storygold500` → 빠른 층 272 PASS(A 40 · B 73 · C 77 · D 82), storygold OK, UI 71 OK. 떨어진 것은 `storygold100` · `storygold500`(87째 줄 — 골든 쓰기 전, 기대대로)뿐.
- **V1 걷기**(verifier): `always,half,halfb` RESULT OK 300. 096c 바탕과 다른 줄은 `walkfoe` 1-98의 01 · 05뿐 — always 01 52 → 53 · 05 23 → 22, half 01 50 → 51 · 05 21 → 20, halfb 01 49 → 50 · 05 21 → 20. 1-end · 15-34 · 35-54 · 55-74 · band · walkchain · walkknot 다름 0(계획은 1-end도 다를 수 있다고 했으나 0).
- **V1 골든**: 넷 다시 씀 RESULT OK, `golden_day_diff -MinDay 87` OK. 처음 다른 날 87(넷 모두), 바뀐 키 story_walk_100 16 · tale_walk_100 18 · tale_walk_100_nostory 18 · story_walk_500 416, 다른 골든 0. 새 이름은 `draper_belt` · `dance_hall`뿐(줄 수 story_100 2 · 2, tale 둘 16 · 13, story_500 2 · 2).
- **확인 ②**(트리 `dbbf9e9`): `CHECK: OK`(PARTIAL 두 번 뒤 캐시로 이어 감) — storygold · storygold100 · storygold500 OK, UI 71 OK.
- **`INFO T424`**: emilio recurring_client 판 9/4 단계 2/3, orsola recurring_client 판 7/4 단계 2/3, bartolo recurring_opponent 판 7/4, agostino main 판 11/4.
- **못 한 것**: 손맛(87 · 90일차 판 — 사용자가 직접), playtester 0(새 화면 0), W3(못 해냄 · 다친 손의 5장 · 엔딩 날 — 096e 뒤 `-Full`).

## 3. 설계 문서와 다르게 한 것

- `dance_hall` 사연을 design 비차단에 따라 "안뜰"로 받음(계획 초안은 "마루").
- 두 의뢰에 흥정 한마디 둘(`haggle_agree_line` · `haggle_refuse_line`)을 2574의 열에서 옮겨 넣음(원본 판에는 없던 칸).
- `dance_hall` 값 칸은 `dance_shove_s1_done`의 것(35 · 20), 조건 · 자세 칸만 `spar`의 것. `sets_flags` · `success_flags` 0.
- 걷기에서 1-end 창이 다를 수 있다고 했으나 다름 0.
- T490 이름 칸의 "열일곱"이 실제 수와 어긋남 — 범위 밖이라 두고 BACKLOG 096c2-1로.

## 4. 사용자가 결정할 것

- 없음(묶음 범위 안, 모두 메인이 대신 고름 · 임시). 손맛 판은 `docs/HANDOFF_BOARDS.md`의 볼 거리 한 줄(저장 도구로 87 · 90일차를 켜 두 놀라움이 읽히는가, 몸통 × 8단 바르톨로 · 대련 × 05의 손맛)에 얹었다.

## 5. 다음

- **096d**: 늦은 단 ㄱ — 되풀이 상대 넷(02 브루노 · 03 로렌초 · 06 베아트리체 · 07 굴리엘모)의 상대 파일에 늦은 단을 더하고 그 까닭의 정산 귀띔 · 사본 첫 문단, 봇 판 다시 재기, 이벤트 골든(범위의 원본 `docs/plans/096-recurring-depth.md` 58행 · 151행). 상대 파일이 바뀌는 첫 덧계획이라 시작 전에 규칙 갈래의 진행을 읽는다.
- 그 뒤 096e(05 · 08 · 11 · 12 · 13 · 14), 096e의 문서 커밋 앞에 `-Full`.
