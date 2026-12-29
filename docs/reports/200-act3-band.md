# 보고서 200: 3막의 띠 — 시험용 장 여섯으로 3막의 문을 걷고 엔딩 판의 줄 상한을 고름 (2026-12-24)

계획 `docs/plans/200-act3-band.md` v1.1 · 가지 `story-130`(작업 폴더 `C:\godot\bravi-story120d`) · 결정 3227~3231 · 테스트 T482.

## 1. 한 일

- **C1**(92dd9641): 막간 손님 판 사본 셋 `data/commissions/variants/adele_agostino_kept.tres` · `_failed.tres` · `_declined.tres`의 `excluded_flags` 끝에 `story.act.3`, `tests/story_tables.gd`의 `extra_excluded`.
- **C3**(4db9fe4b): 걷기 모드 `act3` · `act3leak` · `-Act3Gates` · 엔딩 줄 `bandfinal` · 3막 30일 창 넷 — `tests/story_fixture.gd` · `tests/story_walk.gd` · `tests/story_walk_main.gd` · `tests/run_story_walk.ps1` · `tests/long_frame_tests.gd`(T482 · T421 ④).
- **C4**(8e4e3472): 엔딩 판 찍기 `counter-ending-lines` — `tests/ui_shots.gd` · `tests/run_ui_shots.ps1`.
- **C2**(be4e1471): T236의 3막 셈 — `tests/story_tests.gd`.
- **C5**(문서, 메인이 커밋): `docs/DECISIONS.md` · `docs/BACKLOG.md` · `docs/rules/workflow.md` · `docs/HANDOFF_BOARDS.md` · `docs/plans/124-act3-roadmap.md` · `docs/PROGRESS.md` · `CLAUDE.md` · 이 보고서 · `docs/HANDOFF.md` · `docs/HANDOFF_HISTORY.md`.
- 계획 fcacffa8. `scripts/` 0줄 · 실제 장 파일 0 · 걷기 골든 0줄.
- 수: tests 506 → 507 · UI 208 → 209, 나머지 그대로(`ROW_COUNT` 434 · 의뢰 트리 266 · 상대 18 · 장 11 · `ONE_OFFS` 54 · `load_steps` 454 · `R08F_SWAPPED` 21).

## 2. 직접 실행해서 확인한 것 / 확인 못 한 것

확인한 것:

- V0 `check -Full -Long -UntilDone` `CHECK: OK` k1-9547545, `godot runs 0`(캐시 327/327 — 131 뒤 문서만 바뀜).
- V1 `check -Long` `CHECK: OK` k1-17b72ef(tests A 95 · B 101 · C 145 · D 82 PASS · UI 209 · `storygold` 42 · 100 · 500 same · `storylong` 3000 OK — 부름 둘. 앞선 첫 부름은 명령이 180초에 백그라운드로 넘어간 뒤 verifier가 보고하고 끝나면서 셸이 죽어 결과가 없었다).
- V1b(T236 덧고침) `check -Tests story_tests -NoCache` `CHECK: OK` k1-0ca39ad(423 PASS · `storygold` 42 · 100 same · UI 209 — 바뀐 것 전부가 다시 돌아 부름 넷 · 22분쯤).
- 걷기 W1 · W2 · W3 `RESULT: OK`(STORY WALK OK 3000 · 1000 · 3000, error 0 — 출력 `C:\godot\bravi-200-walk\w1-act3.txt` · `w2-leak.txt` · `w3-base.txt`, 나무 밖 · 이 컴퓨터에만).
- 찍기 W4 `run_ui_shots.ps1 -Shots C:\godot\bravi-200-ui -Filter counter-ending-lines` `RESULT: OK`(counterfit 1 lines · endingfit 6 lines · error 0).
- V3 `check -Full -Long`(C2 뒤의 트리 be4e147 — 문서 커밋 앞): `CHECK: OK` 열쇠 k1-0ca39ad · tests 507 ALL PASS(A 108 · B 140 · C 155 · D 95 · 통계 S1 5 · S2 4) · UI 209 · smoke · counter · storygold 42 · 100 · 500 · storylong 3000 · opponent · pattern OK · `tests wall` 101초 · 부름 한 번(3분 33초 — 돈 것 30 · 캐시 298).

W1 (`-Mode act3`, 손 여섯 모두 `bandact` 막 3 두 줄 · `bandfinal` OK)

| 손 | 12장 첫날 | 17장 끝 | 엔딩 판 | 12~17장이 열린 길 | 막간 손님 판이 선 날 |
|---|---|---|---|---|---|
| always | 250 | 380 | 381 | `gates` | 221 |
| half | 250 | 383 | 384 | `gates` | 224 |
| halfb | 250 | 380 | 381 | `gates` | 221 |
| declinekey | 250 | 384 | 385 | `gates` | 225 |
| fail | 310 | 456 | 457 | `latest` | 269 |
| failhurt | 310 | 456 | 457 | `latest` | 269 |

2막 막간 연계의 마지막 판은 248일차(`debt_4`), 매듭 `fair` 246 · `debt` 248(손 여섯 같음) — 12장 250과 틈 2일.

W2 (`-Mode act3leak`, always · half): 3막 매듭 0이면 14~17장을 `latest`로만 연다 — 첫날 366 · 394 · 422 · 450. 12 · 13장은 W1과 같고(250 · 276 `gates`), `bandfinal`은 always 451 LATE · half 454 OK. 매듭 수 22는 W1과 같다(새는 것 없음).

W3 (`-Mode base -Long`): 새 창 줄을 빼면 131의 출력(`C:\godot\bravi-131-gold\v1\long.txt`)과 줄 집합이 같고(손의 차례만 다름), 1~11장의 `walkchap`은 W1과 같다. 30일 창의 바탕(3막 판 0):

| 창 | always · half · halfb · declinekey (`walkratio2` · `walkgap2`) | fail | failhurt |
|---|---|---|---|
| 241-270 | 3/90 · 22 | 7/90 · 13 | 7/60 · 13 |
| 271-390의 넷 | 0 · 30 | 0 · 30 | 0 · 30 |

W4의 `endingfit`(본문 3문단 × 110자 = 336px, 2문단 = 224px)

| 자리 | 3문단 N | 2문단 N | 한도(px) | 마지막 칸 |
|---|---|---|---|---|
| A(지금) | 0 | 1 | 332 | 784 |
| B | 0 | 2 | 372 | 784 |
| C | 1 | 6 | 372 | 528 |
| D(두 쪽) | 0 | 5 | 332 | 448 |

- `endingfit,check,784,784` — 셈 = 실제 글 높이(22 글꼴의 A만 맞춰 봤다). 마지막 칸은 본문 3문단 + 줄 여덟의 합이고 D만 둘째 쪽 줄 여덟의 높이다.
- 이미지 판정(`sonnet` 하위 에이전트, 지금 자리): 겹침은 "그날 1"부터(작은 글과), "그날 2 · 3"은 "문을 연다" 단추에 가림, "그날 4"부터 판 밖, 온전히 읽히는 줄 0. "그날" 줄 하나는 2행 · 본문 문단 하나는 4행, 칼집은 어느 글과도 안 겹침.

T236: `T236 FLAGS,110,206,2,11,554` · `T236 ACT3,1048,2048`(절반 2048의 51%).

확인 못 한 것:

- 게임 창 플레이 없음(창에서 볼 것이 없는 계획).
- 자리 B~D는 셈뿐이다 — 눈 확인은 221의 다시 찍기.

## 3. 설계 문서(계획 · 로드맵)와 다르게 한 것

1. 새 찍기를 storyfit 표에 넣지 않았고(넘침이 재려는 값) counterfit의 far edge(y) 판정을 그 장만 건너뛴다(3230).
2. `bandfinal`에 띠 칸 하나를 더했다(3227 — `bandend`와 같은 꼴).
3. 500일 골든은 SAME이다(로드맵은 "막간 손님 판 칸만 다름" — 실제 일정에 3막 장이 없어 `story.act.3`이 서지 않는다, 3229).
4. T236 ④ · ⑤가 실제 일정을 세게 고쳤다(④가 `Old14`를 세고 있던 것을 구현 중에 발견 — 승인 근거 안의 작은 차이로 메인이 고름, 3231).
5. 구현자가 정한 꼴 — `endingfit` D의 마지막 칸은 둘째 쪽 줄 여덟의 높이, `endingfit,check`의 첫 값은 본문 3문단 + 줄 여덟의 합, 3막 모드에 `-CheckGolden` · `-Gates` 금지 검사를 더함.

## 4. 사용자가 결정해야 할 것

막지 않는 알림이다.

- ⓐ 엔딩 판은 **본문 2문단 · "그날" 줄 여섯**(자리 C)으로 선다 — 로드맵 3223의 "본문 3문단 × 110자 + 줄 여덟"은 지금 판에 들지 않는다(본문 셋만으로 4px 넘침). 뒤집으면(3문단을 지키고 두 쪽으로) 221에 "다음" 단추의 코드가 들고 줄은 5다.
- ⓑ 3막 문 표는 출발값 그대로다(임시).
- ⓒ 판 S-L-6은 여전히 답을 기다린다(200은 "답 없을 때" 값).
- ⓓ 도구 갈래 알림(`docs/HANDOFF_BOARDS.md` "알림 — 걷기 · 찍기 도구의 3막 모드").

조건부 사용자 결정 둘(① 막간 손님 판을 못 만나는 손 · ② 저장 표시 상한)은 둘 다 서지 않았다.

## 5. 다음 작업 제안

- 다음은 **201**(3막 인물 노트 · 그림 명세 — `docs/plans/124-act3-roadmap.md` 차례표, 3215 ⓒ에 N = 6 → 자리 수 8).
- 221이 받을 것: 자리 C · 본문 2문단 · 줄 여섯으로 짓고 다시 찍기(BACKLOG 200-2).

검토 라운드 2 · 최종 design APPROVE · tech APPROVE.
