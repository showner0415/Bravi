# R13i 보고서 — 1~30일 다시 깔기

- 계획: `docs/plans/R13i-relay-days.md` **v3**(규칙 갈래 여섯째 묶음 「의뢰 재미」, 로드맵 6절 R13i 줄 · E10)
- 날짜: 2026-12-22 ~ 12-23(C2의 마지막 확인과 문서는 12-23에 이어받은 세션이 함)
- 나무 · 가지: `C:\godot\bravi-r02b` · `R13i-relay-days`(바탕 `R13h-door-preview` 9030411)
- 커밋: 계획 v2 a66c79e → C1 6ede7db → 계획 v3 0721c42 → C2 cb4d701 → 문서(이 커밋)
- 결정 5479~5488 · 시험 T623~T627
- 검토: **3회** — 1회차 design REVISE(D1 · D2) · tech REVISE(T1~T6) → v2 → 2회차 design APPROVE · tech APPROVE → C2 실행 중 표의 손셈이 여러 날 틀려 멈춤, 사용자 결정 "planner가 표를 다시 짬" → v3 → 3회차 design APPROVE · tech APPROVE(상한 2회를 사용자 결정으로 한 번 넘김)

## 1. 한 일

있는 판만으로(새 판 0) 2~30일의 손님 목록을 다시 깔아, 하루 셋이 "서로 다른 싸움"이 되게 했다.

**늘 해내는 손이 만나는 앞 셋, 1~30일**

| 잣대 | 앞(R13h 끝) | 뒤 | 문 |
|---|---|---|---|
| 평범한 판이 둘 이상인 날 | 10 | 0(1일차는 그대로 둘) | 실패 |
| 같은 본 조건 종류가 둘인 날 | 8 | 0 | 실패 |
| 게으른 손 만점 판이 둘인 날(대본 A / B) | 5 / 3 | 예외 둘뿐(1 · 12일차) | 실패 |
| 평범한 판 몫 | 43% | 32%(29/90) | INFO(목표 25%) |
| 한 판이 30일에 서는 최대 수 | 12(`first_blood_usurer`) | 7(`milliner_hold` · `first_blood_usurer` · `legs_only`) | 래칫 |
| 되풀이되는 판 수 | 12 | 9 | 래칫 |
| 1일차 셋을 다 맡은 손의 "딱 셋인 날" | 아홉 | 0(날마다 넷 이상) | 실패(T627) |

- 종류가 선 날 수: 져 주기 8 · 버티기 11 · 대련 7 · 끌어내기 13 · 편 고르기 1 · 차례 2 · 관중 앞에서 1(21일차) · 무장 해제 0.
- 문밖을 보고 평범한 단골을 돌려보내는 손(`door`)이 실제로 맞붙은 셋도 같은 문을 지난다(평범 몫 21% · 같은 본 조건 둘 0 · 져 주기 9 · 버티기 14 · 대련 7 · 편 1).
- 새 머리 날 `day_16` · `day_20` · `day_28`(기본 손님 5). 꼬리 `tail_2` · `tail_6` · `tail_7`과 31일 뒤의 날 파일 자리는 한 칸도 안 바뀌었다(지문 `LATE_SLOTS_HASH` 2169144419 — T623 ②).
- R13b가 지은 `master_sweep`(아고스티노 × 브루노, 끌어내기) · `porter_splash`(토마소 × 브루노, 져 주기)를 일정에 처음 깔았다(6 · 9일차부터). 낌새 두 줄.
- 이네스의 `throw_match`는 1 · 3일차만(돌려보낸 손의 한 번).
- 걷기 도구: 손 `door` · 1~30일의 문 `walkrelay`(T624 always · T625 door, 31일 뒤는 INFO) · 짝 판은 평범하지 않음(T626).
- `MIX_PINS` 13칸을 새 값으로 조였고, 걷기 골든 일곱을 다시 썼다(첫 차이는 2일차 뒤, 31일 뒤의 차이는 1~30일에 맡은 판 · 플래그 · 돈에서 번진 것).

**바뀐 파일**

- 데이터: `data/days/day_02~15` · `day_17~19` · `day_21~27` · `day_29` · `day_30`(26) · 새 `day_16` · `day_20` · `day_28` · `data/day_schedule.tres`(세 칸 · `load_steps` 184) · `data/commissions/variants/master_sweep.tres` · `porter_splash.tres`(`door_hint` 한 줄씩)
- 시험 · 도구: `tests/story_walk.gd` · `story_walk_main.gd` · `run_story_walk.ps1` · 새 `relay_days_tests.gd` · `twin_alarm_tests.gd` · `regulars_tests.gd` · `week_tests.gd` · `week2_frame_tests.gd` · `tale_tests.gd` · `hold_tests.gd` · `pair_tests.gd` · `story_tables.gd` · `run_tests.gd` · `impact.psd1`
- 골든: `tests/golden/tale_walk_42` · `tale_walk_42_nostory` · `story_walk_42` · `tale_walk_100` · `tale_walk_100_nostory` · `story_walk_100` · `story_walk_500`
- 문서: `docs/DECISIONS.md`(5479~5488) · `docs/rules/commissions.md`("1~30일 목록의 규칙" 문단 · `RECALL_ACCEPTED` · 꼬리 줄) · `docs/BACKLOG.md`(R13b-1 · R13g-1~3 닫음, R13i-1~8) · `docs/PROGRESS.md` · `docs/HANDOFF.md` · `docs/HANDOFF_HISTORY.md` · 이 보고서. `docs/rules/day-and-reputation.md`는 고칠 줄 없음. CLAUDE.md 요약은 R13m이 묶어서(로드맵 6절).

새 목록 전체(날마다의 차례 · 앞 셋 · door의 넷째 칸)는 계획 6절 표가 원본이다 — 그 표는 작업 나무의 실측과 같다.

## 2. 직접 실행해서 확인한 것 / 확인 못 한 것

**확인한 것**(메인은 Godot를 돌리지 않았다 — check와 걷기는 verifier가 돌리고 메인은 요약만 읽음)

- C1: 첫 check는 계획대로 T623 ② 하나만 FAIL(잰 지문을 상수로 박음) → 둘째 check OK `k1-9380837`.
- C2: `check.ps1 -Long` **OK** `k1-9cd99f6`(트리 b62712e = 커밋 cb4d701의 트리) — tests 전부 PASS(조각 A 89 · B 83 · C 133 · D 106), 걷기 골든 42 · 100 · 500 same, storylong OK(3000), UI 92장 가운데 달라진 장은 `closing-story-progress` · `closing-story-knots` · `counter-tale-putoff` 셋(계획의 기대대로 `counter-*` · `closing-*`뿐).
- 걷기의 문: 같은 열쇠(`k1-9cd99f6`)의 `storygold100.log`에서 `walkrelay,always,1-30` · `walkrelay,door,1-30` 스물네 줄이 모두 OK 또는 INFO, FAIL 0(always — 평범 넘침 0 · 게으른 손 0 · 같은 본 조건 0 · 져 주기 8 · 버티기 11 · 대련 7 · 편 1 · 몫 32, door — 0 · 0 · 0 · 9 · 14 · 7 · 1 · 몫 21, 무장 해제 0 · 관중 앞에서는 12일차까지 0으로 INFO). `walkpin` 13줄은 새 값과 같음.
- 골든 일곱의 첫 차이가 모두 2일차 뒤(1일차 줄 같음).
- 작업 0: 번호 빔 · 스토리 나무의 `day_01~30` 0줄 차이 · 브루노는 52일차까지 7단 이하(봇 다시 안 잼) · 첫날이 바뀌는 판과 꼬리 사본에 덧조건 · 덤 없음(난이도의 띠 영향 0) · 새 목록에서 낌새가 비었던 판은 계획대로 둘뿐.

**확인 못 한 것**

- 창에서 해 본 사람 없음 — 새 목록의 하루가 손에서 어떤지는 판 R18(사용자).
- C2의 `-Long` 확인은 세션이 끊긴 뒤(컴퓨터 대기 모드) 다음 날 끝났다 — 이어받은 세션이 로그 폴더의 요약과 걷기 로그를 읽어 확인했고, 다시 돌리지는 않았다.
- 문이 안 보는 손(always · door 밖의 플래그 길)의 앞 셋은 재지 않았다(BACKLOG R13i-5).
- 계획 끝의 `-Full`은 이 문서 커밋 뒤에 돌린다(아래 덧붙임).

## 3. 설계 문서(계획 v2)와 다르게 구현한 부분과 이유

계획 v2의 30일 표는 손셈이었고, 이야기 끼우기를 "뒤 판이 한 칸씩 밀린다"로 셌다. 실제 규칙(`TaleLine._place`)은 곁 이야기가 거른 줄의 **둘째를 차지하고 밀린 판을 넷째로** 보낸다. 그 밖에도 손셈이 안 본 플래그 길에서 기존 시험이 걸렸다. 고친 날이 계획의 한도(여섯)를 넘어 멈췄고, 사용자가 "planner가 표를 다시 짬"을 골라 v3이 표를 실측으로 바꿨다.

| 날 | 걸린 것 | 고침 |
|---|---|---|
| 4 | T308 (나) · T158 — 지는 손이 4일차에 `first_blood_again`을 만나야 함 | `throw_bet · first_blood_poor`를 첫 피 묶음 뒤로(앞 셋 그대로) |
| 9 | T599 ⑥ — `throw_bet` · `porter_splash`(져 주기) 이웃 | 사이에 `legs_only` |
| 15 | T409 ④(`bet_head`는 굴리엘모의 끝 단 16일차 전에 못 섬) · T406 ④ · T588 ⑥ · T599 ⑥ | `bet_head` 뺌 · `legs_only`를 둘째로 · 모자 묶음과 깃털 묶음 사이에 `throw_bet` |
| 19 | T599 ⑥ — `bet_head` · `master_sweep`(끌어내기) 이웃 | 끝의 `master_sweep` 뺌(바닥 길은 문 없는 이야기 `draper_silk`로 넷) |
| 22 | 곁 이야기 `market_silvio`가 둘째를 차지 — 앞 셋에 평범 둘 | 둘째 · 셋째 맞바꿈 |
| 23 | 곁 이야기 `dyers_1` — 앞 셋에 평범 둘 | 둘째 · 셋째 묶음 맞바꿈 |
| 25 | T406 ③ — 어느 갈래의 앞 셋에 굴리엘모 둘 | `legs_only`를 `usurer_hand` 바로 뒤로 |
| 27 | T429(아고스티노가 앞 셋의 의뢰인이자 `dojo_3`의 상대) · T406 ① · T588 ⑥ | 둘째 `master_sweep` → `bet_head` · `throw_bet` 뺌 · 끝에 `master_sweep` |
| 28 | door의 `same_kind` — 평범한 판을 돌려보내면 끌어내기 둘 | `master_sweep` · `milliner_hold` 맞바꿈 |

그 결과 계획 v2의 숫자와 달라진 것: 평범한 판 28 → **29**/90, `first_blood_usurer` 6 → **7**번, 끌어내기 15 → 13날, 날 파일 25 → 26(계획의 셈 실수).

**실행 중 받아들인 시험 고침**(단언을 지우거나 넓히지 않음 — 더 생기면 멈추기로 함)

- T158 · T308 (나): 4일차 기대를 새 목록으로.
- T195 ①: 새 12일차는 `dance_beat`가 둘째라 "못 만난 이야기" 장면이 실제 목록에서 안 생긴다 — 12일차의 둘째 · 셋째를 바꾼 사본 일정으로 같은 뜻을 잰다(실제 12일차는 T192 ② `WEEK2`와 골든이 지킴).
- T238 `CROSSOVER`: 까닭 표에 아고스티노(`dojo_1` · `dojo_4`) · 토마소(`dyers_2`) 줄을 더함 — 이 계획이 둘을 1~30일의 되풀이 의뢰인으로 만들었다.
- T627: 바닥 길의 `ines.hat_taken` 문턱을 16일차부터로(모자 판의 첫날이 15 — 메인이 지시문에 잘못 옮긴 것을 바로잡음).
- 그 밖의 기대 값 맞춤: T151 · T154 · T155(`hold_tests` · `pair_tests` · `story_tables`) · T195 ④.
- T626의 가짜 판 경로를 `res://…%d` 꼴에서 `user://`로(check의 표 검사가 손 규칙 줄을 요구해 첫 check가 시험까지 못 감).

**그대로 둔 판단 다섯**(계획 6절 "판단 다섯" — 3회차 검토가 받음): 27일차 끝의 `master_sweep` · 19일차 바닥 길이 `draper_silk`를 셈 · 6일차의 `dun_master`와 `master_sweep` · T238 · T195 ①.

**tech 2회차 권고**: `week2_frame_tests.gd`의 `_with_recall_copies(expected) if n <= 30` 갈래가 안 쓰이는 갈래가 됐는지는 확인하지 않았다(BACKLOG R13i-7).

## 4. 사용자가 결정해야 할 것

지금 막는 것은 없다. 판 R18에서 해 보실 때 물을 것(BACKLOG R13i-4 — 글은 R13m이 짓는다):

1. 같은 단골 판이 자주 보이나 — `milliner_hold` · `first_blood_usurer` · `legs_only`가 30일에 일곱 번씩 선다(목표는 둘까지인데 있는 판으로는 못 닿았다).
2. 2~4일차가 단조로운가 — 사흘 내리 `throw_bet`(R13i2가 3일차를 새 쉬운 무장 해제로 바꿀 예정).
3. 그날의 상대였던 사람이 문밖 의뢰인으로 서는 게 거슬리나 — 6 · 27일차의 아고스티노(앞 셋 밖).
4. 문밖을 보고 돌려보낸 날 같은 상대가 하루 두 번이었나.

이어서 열린 채인 것: 판 R15 · R16 · R17, R13g 보고서 4번(2가의 자세 2 · 1 · 넬라가 8일차로 · 흐린 이야기 손님의 표시).

## 5. 다음 작업 제안

- **R13i2**(같은 번호의 덧계획 — planner부터 · 검토 둘 다): 새 판 둘 — 쉬운 무장 해제(3일차의 `throw_bet` 자리) · 쉬운 관중 앞에서(박수 둘, 9 또는 12일차의 `milliner_hold` 칸). 무장 해제 · 관중 앞에서의 바닥을 INFO에서 실패로. 넘기는 것은 계획 "다음 덧계획에 넘기는 것"과 BACKLOG R13i-2.
- 그 뒤 로드맵대로 R13j(편 고르기) → 판 R17 기다림 → R13k(가산 · 첫 닿음 — `LAZY_EXEMPT` 풀기) → R13m(점검 · 판 R18의 글).
- 스토리 갈래와 합칠 때는 BACKLOG R13i-6과 HANDOFF의 알림 블록.
