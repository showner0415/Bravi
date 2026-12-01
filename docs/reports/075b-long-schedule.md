# 계획 075b 보고서 — 긴 일정의 뼈대(날 목록 15~98 · 옛 14일 fixture · 100일 골든)

계획 `docs/plans/075b-long-schedule.md` v2. 결정 2050~2063(`docs/DECISIONS.md` "2026-12-01 — 계획 075b"). 커밋: 계획 `cbcaec1`, 규칙 갈래 알림 `10aa13c`, C1 `2a9b8be`, C2 `f0e87a9`, C3(문서).

검토: 2회(1회차 디자인 APPROVE · 기술 REVISE T1 → v2, 2회차 기술 APPROVE). 최종: 실행 완료.

## 1. 한 일

- **옛 14일 fixture** 새 `tests/old14.gd`(`Old14.schedule()`): 날 열넷 · `loop_from 8` · 이야기 서른(075b 시점의 차례) · 장 다섯의 사본에 옛 문 칸(`OLD_GATES`). 불러온 자원은 고치지 않는다. T405가 그 꼴을 지킨다(1~14일차가 실제 일정과 같은 객체 — 1~14일차를 고치는 계획이 생기면 여기서 먼저 떨어진다).
- **OLD14 위로 옮긴 테스트**: 장 시나리오 T244~T262(`chapter_tests.gd`), T231 · `_base()`(`story_tests.gd`), `story_screen_tests.gd` · `chain_tests.gd`의 `_base()`, T308(`tale_tests.gd` — 새 도우미 `_old14_schedule` · `_old14_day`), `ui_shots.gd`의 `_story_schedule` · `_knot_schedule` · `_ch1_schedule`(검토 T1), 실행 중에 T244 ② · T195(결정 2060). 날 · 단언은 0줄 변경.
- **걷기 도구**(`tests/story_walk_main.gd` · `run_story_walk.ps1`): `-Old14`, `-Days` 기본 100, 골든 날 수 N(42 / 100)과 경로 규칙, `_print_firstseen`도 걷는 바탕.
- **실제 데이터**: 새 `data/days/tail_1~7.tres`(되풀이 여섯을 한 번씩 — 결정 2051의 표), `data/day_schedule.tres`의 `days` 98(1~14일차 그대로 + 15~98일차 꼬리 판 열두 바퀴), `loop_from 92`. `tales` · `chapters`는 0줄.
- **고친 테스트**: T157 ①(`week_tests.gd`), T188 ③ · T189 ①②③(새 불변식 ㉮~㉱) · T192 ① · T193 ③(`week2_frame_tests.gd`), T198 ⑩(`stage6_tests.gd`). 새 T406(15~98일차의 목록 규칙 · 머리 없는 날 · 마지막 주에 연계 판 없음).
- **골든**: 새 `tests/golden/story_walk_100.txt`(200줄) · `tale_walk_100.txt`(300줄) · `tale_walk_100_nostory.txt`(300줄). 42일 골든 셋은 OLD14의 골든으로 그대로 남았다.
- **verify**: `storygold`는 `-Old14 -Days 42`, 새 단계 `storygold100`.
- **문서**: DECISIONS "계획 075b", `docs/rules/day-and-reputation.md`(15~98일차 · `loop_from 92` · OLD14), `docs/rules/workflow.md`(걷기 골든 둘), PROGRESS, 이 보고서, CLAUDE.md 9장, HANDOFF.

## 2. 직접 실행해서 확인한 것 / 확인 못 한 것

모두 verifier(차례 `story-075b`). 메인은 테스트를 돌리지 않았다.

- **V0(고치기 전)**: tests 304/304 [293초], UI 147.
- **V1(C1 뒤 — 데이터 0줄)**: 첫 실행은 시스템 메모리 부족으로 중단됐고(사용자 "다시 돌려"), 다시 돌린 결과 `VERIFY: OK` 일곱 단계, tests **305/305** [280초], `story golden SAME (84 lines)`, `nostory golden SAME`, UI 147장 **SAME 147 · DIFF 0**(S0과 기계로 견줌), `data` · `tests/golden` diff 빔.
- **V2a**: 100일 골든 셋 쓰기 `RESULT: OK` 셋.
- **V2(C2 뒤)**: 첫 실행에서 tests FAIL 2(T195 · T244 ② — 결정 2060). 나머지는 OK: smoke · opponent 57 · UI 147 · pattern 91 · counter 23, `storygold` SAME(84줄), `storygold100` SAME(200줄), OLD14 nostory SAME, UI **SAME 147 · DIFF 0**(15일차 이상의 실제 장 UI 장 포함), `tests/golden`의 새 파일은 셋뿐. 두 테스트를 OLD14로 묶은 뒤 다시 돌린 tests는 백그라운드 실행이 시스템 메모리 부족으로 한 번 더 중단돼, 조각 넷으로 나눠 전경에서 돌렸다(`run_tests.ps1 -Only`, PowerShell timeout 600000, 둘째부터 `-SkipImport` — `run_tests.gd`의 `TEST_FILES` 차례로 ① `project_tests`~`manuscript_tests` ② `counter_art_tests`~`feint_tests` ③ `sixth_opponent_tests`~`closing_tests` ④ `tale_tests`~`chain_tests`): **84 + 65 + 82 + 75 = 306/306 ALL PASS**(FAIL 0, 130 · 89 · 74 · 21초), 이어서 `verify.ps1 -Only storygold,storygold100` → `VERIFY: OK`, 두 골든 SAME(84줄 · 200줄).
- **실행 시간**: tests 단계 293초(V0) → 283초(V2 첫 실행 — 한 번에 돈 마지막 수, 상한 439초 안. 조각 넷으로 나눈 재확인은 합 약 314초). 100일 걷기 base 여섯 손 10초 · frame 여섯 손 10초.
- **100일 걷기(base — 실제 일정, 옛 문)**:

| 손 | 장 첫날(1~5) | 엔딩 · bandend | walkratio 1-98 | walkgap | walkqueue |
|---|---|---|---|---|---|
| always | 5 · 9 · 11 · 14 · 17 | 17 · EARLY | 29/294 (10%) | 1 | 1(5일차) |
| half | 7 · 11 · 13 · 16 · 19 | 19 · EARLY | 29/294 (10%) | 1 | 1(7일차) |
| halfb | 7 · 12 · 14 · 17 · — | 5장 막힘(평판 12 모자람) | 28/294 (10%) | 81(20일차부터) | 1 |
| declinekey | 5 · 11 · 17 · 24 · 30 | 34 · EARLY | 24/294 (8%) | 8(27일차부터) | 1 |
| fail · failhurt | — | 1장 막힘 | 21/294 · 21/196 | 86 | 0 · 2 |

  실제 일정의 `band` · `bandend` EARLY는 예상이다(결정 2038 — 장의 문 칸이 옛 값, 075c가 고친다). 장은 모두 `gates`로 열렸다.
- **100일 걷기(frame — 시험용 장 · 연계 위)**: always 60 · declinekey 68 · fail · failhurt 86은 075와 같다. **half 77 → 83 · halfb 76 → 80**, 둘 다 2~5장이 `gates`에서 `latest`(34 · 50 · 66 · 80일차)로 바뀌었다 — 15일차 이후 머리(이야기 손님)가 없어 해낸 수 · 평판이 덜 찬다. `bandend` 모두 OK. `walkratio 15-34`는 half · halfb 1/60(2%) — 076c의 완료 기준(30%)이 채울 자리다.
- **확인 못 한 것**: 실제 게임 창에서 15일차 이후를 걸어 보지 않았다(이 계획은 창에서 볼 것이 없다 — 데이터는 테스트 · 걷기로 본다).

## 3. 설계 문서와 다르게 구현한 부분과 이유

- **T195를 OLD14로**(계획 목록 밖, 위험 W3): 2주차의 둘째 바퀴(15~23일차가 8일차부터 되돌아옴)를 보는 테스트라 옛 14일의 뜻이다. 날 · 단언 0줄 변경.
- **T244 ②**: 계획(2052)은 T244 전체를 OLD14로 보았는데 C1 구현에서 ②의 `Walk.walk` 한 자리가 일정을 넘기지 않아 C2 뒤에 실제 일정을 걸었다 — 넘기게 고쳤다.
- **날 목록 105 → 98**: C2 구현자가 꼬리를 13바퀴 넣은 것을 메인이 diff의 기계 대조로 찾아 고쳤다(결정 2059).
- `SCHEDULE_PAIRS` 상수로 T189와 T192의 쌍 목록을 함께 쓴다(계획에 없던 정리). T193 ③은 의뢰 파일 줄기로 견준다.

## 4. 사용자가 결정해야 할 것

없다. 메인이 대신 고른 것: 2051(꼬리 판 일곱의 짜임과 차례 — 임시, 076b가 섞는다), 2052의 넓힘(시험용 장의 바탕 · 실제 장 UI 장의 바탕도 OLD14), 2053(`-Days` 기본 100 · 골든 날 수의 규칙), 2054(`storygold`는 OLD14, 새 `storygold100`).

알림(막지 않음):
- 076c 전까지 실제 게임의 15일차 이후에는 되풀이 여섯과 다시 서는 이야기 · 장만 선다(머리 없는 날이 84일). 1~5장의 문은 옛 값이라 지금처럼 17일차 무렵 끝난다. 손맛 판은 076c 끝이다(결정 2027).
- 075b~076b 사이에 실제 게임의 18일차 이후를 해 보는 것은 페이스 판단의 근거가 되지 않는다(꼬리 판의 짜임은 임시이고 076b가 섞는다).
- 15일차 이상의 개발용 옛 저장은 새 목록의 그날(꼬리 판)로 이어진다(결정 2057).
- **075c에 넘김**: 2052의 "날 · 단언 0줄 변경"은 일정의 바탕만 지킨다. 장 데이터 테스트(T249 ① · T257 ① · T259 ① 등)는 장 파일을 직접 읽어 문턱을 단언하고, ⑥ · ⑤의 `each.min_day + chapter_wait_days`는 실제 장 파일의 값과 OLD14의 `_first_seen_day`를 섞는다. 075c가 문 칸을 바꾸면 함께 떨어진다 — 그 자리를 `OLD_GATES`로 읽을지 새 값으로 고쳐 쓸지 075c가 정한다. frame 100일의 half · halfb가 `latest`로 열리는 것(2063)도 075c의 문 칸 고르기에서 본다.
- **규칙 갈래**: 꼬리 판이 `throw_match` · `throw_bet`을 담는다 — R06이 져 주기 의뢰를 고치면 100일 골든 셋과 OLD14 42일 골든 셋을 그 계획이 다시 쓴다(HANDOFF의 알림 줄).

## 5. 다음 작업 제안

- **075c 장을 새 띠로**(같은 번호의 덧계획 — `/clear` 없이 잇는다): 1~5장의 문 칸을 새 띠로(걷기로 고름), 1장 5~7일차의 길, 실제 문 칸 테스트, 장 의뢰 여덟 다시 재기 + R05c-1 · R05c-2, 100일 골든 다시 씀, 장 의뢰를 고쳤으면 `-Old14 -Days 42`로 42일 골든 셋도 다시 씀, 저장 도구의 날 · 스모크 30 · 60 · 98일차.
- worktree `.claude/worktrees/agent-a111b2c3e74b7b8e5`(C1 · C2 구현)는 다 옮겼다 — 지워도 된다(075의 `agent-a5b30208249e75d87`도).
