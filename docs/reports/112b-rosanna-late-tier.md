# 보고서 112b — 로산나의 첫 늦은 단 "새 가면"과 c7 문 자리 다시 짜기

- 2026-12-15 · 계획 `docs/plans/112b-rosanna-late-tier.md` v1.1(검토 2회 — design APPROVE · tech REVISE T1 → v1.1 APPROVE) · 가지 `story-112`(작업 폴더 `C:\godot\bravi-096e2`) · 커밋 C1 16e07d5 · C3 866395d · C2(사다리) 없음 · C4 문서. 결정 2937~2949. `scripts/` 0줄.

## 1. 한 일

**C1 — 단 · 까닭 · 소식**
- `data/opponents/opponent_11.tres`: `tier_6`(122일차 = `inn_3` 121 + 1). 새 sub_resource 넷 — `sl6`(휩쓸기: 왼 아래 → 가운데 아래 → 오른 아래 → 오른 허리, 1.0 + 0.6 × 3 = 2.8초) · `cl6`(이어 베기: 왼 아래 → 가운데 허리 → 오른 허리 → 왼 위, 1.0 + 0.65 × 3 = 2.95초) · 뿌리 `sp6`(길 여섯) · `tier_6`. 예비 1.0초 · 같은 가면 포즈 · 이름 "가면 놀이" 그대로, 새 걸음 · 포즈 · 막는 법 줄 0. 읽을 양 어림 +18.
- 까닭: `chains/inn_3.tres` 정산 한마디 셋(53 · 49 · 53자 — "로산나는 놀이를 새로 짜겠대요"), `chains/marketday_2.tres` 첫 문단 한 문장("요즘은 놀이를 새로 짜서 칼을 낮게 들고 시작하기도 한답니다." — 사연 259자 · 첫 문단 177자), 소식 둘 `data/story/news/rosanna_face.tres`(52자, `knot.carnival` · `carnival_kept`) · `rosanna_mask.tres`(40자, `carnival_kept` 없는 손) — 7장 `purse` 뒤 `wait_days` 15(작업 0f: 넬라가 다시 오는 날 +2 · +4와 안 겹침). `data/day_schedule.tres` `load_steps` 297.
- 테스트 · 도구: `tests/story_tables.gd` `LATE_TIERS` 한 줄, `tests/eleventh_opponent_tests.gd`(단 여섯 · 122일차 · 6단 표본 `TELL_COUNT_SIX` 120 · 6단만 시드 24), `tests/verify.ps1`(`rosamask*` · `awning*`를 단 5로 고정).
- 골든: `tests/golden/story_walk_500.txt`(처음 다른 날 150 — `marketday_2/opponent_11/5 → /6` 한 칸), `tests/golden/event_digest.txt`(로산나 네 줄, `OK 68 skipped 0`).

**C3 — c7 문 자리**
- 새 의뢰 셋(`data/commissions/variants/`): 막 사본 `milliner_hold_s2_pre_mask.tres`(requires `story.act.2` · excluded `knot.carnival`) · `first_blood_usurer_s2_pre_exam.tres`(requires `story.act.2` · excluded `knot.masterpiece`), 로산나 판의 2막 사본 `clara_mask_s2.tres`(requires `knot.carnival` · `knot.inn`, 사연 189자 · 한마디 27 · 30 · 38 · 22자).
- excluded 한 칸씩: `milliner_hold_pre_mask` · `first_blood_usurer_pre_exam`(+ `story.act.2`), `clara_mask` · `clara_mask_s1_kept` · `clara_mask_s1_failed`(+ `knot.inn`).
- 놓임: `data/days/tail_c7.tres`(셋) · `day_105` · `day_119`(막 사본 둘) · `day_133` · `140` · `154` · `168`(셋). **2949로 넓힘**: 막간 목록 여덟 `day_80` · `83` · `87` · `90` · `98` · `tail_b3` · `tail_b6` · `tail_b7`에도 막 사본을 같은 자리에(3번).
- 테스트: `story_tables.gd` `DOOR_SLOTS` 칸 다섯(`act_gate` · `act_copy` · `act_same_as` · `late_gate` · `late_copy`), `character_tests.gd`(⑧ 가 나 갈래 · ⑧ 바 · ⑧ 사 · 놓임 · 어김 단언 둘), `week2_frame_tests.gd`(`_flag_sets` · `_flags_stand` · `_door_slot_of` · 새 `_door_gate_of` · `_folded_copies`), `chain_tests.gd` · `stage6_tests.gd`(같은 판 등록), 이름 표(`second_` · `third_` · `sixth_opponent_tests` · `counter_art_tests` · `stage_tests` · `audio_tests` T6173), `score_script_tests.gd`(T490 두 줄 · `ROW_COUNT` 208), 의뢰 트리 수 192(`provoke_tests` · `sequence_tests` · `timed_tests`).
- 노트 `docs/story/characters.md`: 로산나 S1 · S2 〔판〕 · 칼과 사연 · 나오는 판, 클라라 S2 · 비토리오 S2의 c7 줄.
- 골든: `story_walk_500.txt`(처음 다른 날 126 · 54줄 — flags 칸의 `clara_mask` → `clara_mask_s2`뿐). 이벤트 골든 그대로.

**C4 — 문서**: DECISIONS(2937~2949 · 실행 줄), `docs/rules/duel.md` · `commissions.md` 한 구절씩, 자리 표, BACKLOG, 볼 거리(HANDOFF_BOARDS), 로드맵 097, PROGRESS, CLAUDE.md 9장, HANDOFF · HANDOFF_HISTORY, 이 보고서.

## 2. 확인한 것 · 확인 못 한 것

**확인한 것**
- 작업 0: HEAD 7e503ff 깨끗, 공용 `main`과 데이터 겹침 0(테스트 파일만 겹침 — 합치지 않음), 새 이름 0건(`_act_copy_diff` · `_act_copy_errors`는 함수 이름이라 다른 것).
- 확인 ①(C1, `check.ps1 -Long -Bots …`, k1-0123df4): tests A 102 · B 104 · C 121 · D 90 ALL PASS, smoke · counter · storygold · storygold100 · storylong OK, 상대 찍기 57 · 패턴 154 · UI 185 same, `fail:`은 `storygold500`뿐(다시 쓰기 전).
- 확인 ②(C3, `check.ps1 -Long`, k1-c8a9ec2): 같은 꼴 — tests ALL PASS, `fail:`은 `storygold500`뿐.
- 확인 ③(마지막 트리, `-Full -Long`): 아래 "마지막 확인" 줄.
- 걷기(긴 걷기 여섯 손의 `walkfoe` · `band` · `walkchain` · `walkknot` 719줄): V0 = C1 뒤 = C3 뒤, 다름 0.
- 완료 기준 1: T413 · T414 ①~⑤ · T427 · T409 ④ OK. T414 ⑤ INFO — 6단 고유 예비 120번의 길별 수 [18, 18, 23, 19, 24, 18](바닥 10.0 · 어긋남 0).
- 완료 기준 3: ⑧ 가~사 · T409 ① ⑤ · T456 · T406 OK, 어김 단언 둘이 잡음. OLD14 · 100일 골든 그대로.
- P1(눈 판정, sonnet): ㉠ 이어 베기 새 길의 고리 넷이 예비 시작에 다 보임 · 상태 글 "가면 놀이 (1/4) · 왼쪽 하단 박마다 받아라" OK ㉡ 휩쓸기 새 길의 점선이 첫 장부터 보이고 "!!" · 점선으로 이어 베기와 갈림 OK ㉢ 위쪽 HUD 가림 0, 가까이 선 장에서 왼 아래 고리 1과 점선이 "내 자세" 패널 · 조준 패널 윗부분에 걸침 — 5단의 기존 길도 같은 정도(읽기를 막지 않음, BACKLOG 112b-3) ㉣ 포개진 고리 0. 패턴 찍기 6단 28장 · 5단 22장, hint overlaps 0.

**V2 — 봇(V0 = 5단, 새 = 6단)**

| 단계 | 줄 | 평균 길이 | 시간 초과 | 100점 | 띠 |
|---|---|---|---|---|---|
| `tierclean`(11, 20판) | 5단 → 6단 | 92.7 → 99.4초 | 1 → 1 | − | 안 |
| `tierwrong`(11, 20판) | 5단 → 6단 | 65.3 → 67.3초 | 0 → 0(패배 14 → 17) | − | 안 |
| `rosamask` · `rosamaskwrong` · `rosamaskread` · `awning` · `awningwrong` | 단 5 고정 | V0과 같음(79.6 · 59.2 · 26.4 · 79.4 · 59.1초) | 같음 | 같음 | 같음 |

**V2b — 한 번 재기(60판, ㉰는 40판)**

| 판 | 5단 | 6단 | 띠 |
|---|---|---|---|
| ㉮ `inn_3`(무장 해제 손) | 25.9초 · 100점 53 | 25.9초 · 100점 53 | 안 — 판이 짧아 수는 같고 `routes,` 줄은 다름(6단에만 "왼하>중중>오중>왼상" 23 · "왼하>중하>오하>오중" 18) |
| ㉯ `marketday_2`(`-Counter arm -Finisher arm`) | 150.0초 · 시간 초과 60 · 100점 0 | 같음 | 봇 손의 틈(5단도 같음 — BACKLOG 112b-4) |
| ㉰ 읽는 손 | 33.5초 · 승 37 | 32.5초 · 승 35 | 안 — 새 길 "왼하>중중>오중>왼상" 21번 |
| ㉱ `clara_mask_s2` | 79.6초 · 100점 60 | 81.2초 · 100점 60 | 안 |

**c7의 손 넷**(자리 ② — 비토리오 · 마르치아 문 / 자리 ④ — 클라라 · 사육제 문)

| 손 | 자리 ② | 자리 ④ |
|---|---|---|
| 문 없음 · 막 없음 | `first_blood_usurer_pre_exam` | `milliner_hold_pre_mask` |
| 문 없음 · 막 있음 | `first_blood_usurer_s2_pre_exam` | `milliner_hold_s2_pre_mask` |
| 문 있음 | `usurer_exam` | `clara_mask` 묶음(S0 · S1 사본) |
| 사육제 문 + 여관 매듭(122일차~) | — | `clara_mask_s2` |

**확인 못 한 것**: 손맛(`docs/HANDOFF_BOARDS.md` "계획 112b의 볼 거리"), playtester 0. V0 걷기는 계획의 `-Mode act2 -Long` 대신 긴 걷기(`base -Long`, 여섯 손 3000일) 로그로 견줬다(3번).

## 3. 설계 문서와 다르게 구현한 부분과 이유

1. **2949 — 막 사본을 막간 목록 여덟에도**(메인이 대신 고름): 계획 2942는 "1막 · 막간 목록은 99일차 전이라 막 문이 없다"고 했지만 6장의 `min_day`가 80이라 80~98일차에도 `story.act.2`가 선다. 그 손은 옛 판이 빠지기만 해 손님이 5에서 4로 준다(T406 ⑤가 84 · 87 · 90 · 91일차에서 잡음). 옛 판이 실린 막간 목록 여덟에 막 사본을 같은 자리로 넣었다. 1막 목록(79일차까지)은 그대로. 골든의 늘 해냄 손은 처음 다른 날이 126이라 이 넓힘에 닿지 않는다.
2. **해냄 한마디**: 정본이 57자라 계획 표의 짧은 꼴("칼은 올랐어요. …", 53자)을 썼다.
3. **`sl6`의 방향**: 구현자가 오른쪽(`sq4`의 꼴)으로 넣어 T414 ②가 떨어졌다 — 메인이 계획대로 왼쪽(`sp4`의 꼴: 방향 0 · 왼 베기 포즈 · 회수 팔 10.8)으로 고쳤다.
4. **6단 표본의 시드**: 120번을 채우려 6단만 시드를 8 → 24로(HANDOFF의 덧붙임 ②가 허용).
5. **V0 걷기 · 차례**: 차례를 기다리던 백그라운드 셸이 메모리 부족으로 꺼져, 걷기 바탕은 전경 `check.ps1 -Long -Steps storylong`의 로그로, verifier 묶음의 차례는 `-MaxWaitSec 1` 한 번 부름으로 받았다.
6. 소식은 걷기 골든 줄에 실리지 않아 견줌 ②의 소식 칸은 0이었다(T411 · T412가 지킨다).

## 4. 사용자가 결정해야 할 것(모두 막지 않음 — 권고안으로 갔다)

1. **2949**: 80~98일차에 2막을 연 손이 막간 목록에서 2막 글의 막 사본을 본다. 되돌리려면 막간 목록 여덟의 줄을 지우고 옛 판의 excluded `story.act.2`를 c7 전용 사본으로 옮겨야 한다(권고: 그대로).
2. `knot.carnival`은 있고 `knot.inn`이 없는 손은 2막 내내 c7 자리 ④에서 1막 · 막간 글을 본다 — 102-3은 그 손에게 부분 닫음(BACKLOG 112b-1).
3. 소식의 자리(7장 뒤 15일)를 9장이 서면 8장 뒤로 옮길지(BACKLOG 112b-2).
4. P1 ㉢의 가벼운 겹침을 뷰 BACKLOG로(112b-3).

## 5. 다음 작업 제안

- 113(로드맵 097) — `/clear` 뒤. 넘기는 줄: 종 값(`letter_2` · `inn_2` — BACKLOG 111-4), 봇 손의 틈(112-5 · 112b-4: 칼 든 손 · 다리 스침도 판을 재는 손).
- 117: 베아트리체 S2 판 · 콘체타 줄. 120: 02 · 06 · 07의 늦은 단(궤적 판 뒤).
- 곁: 111b · 109b2 등은 곁 갈래.

## 규칙 갈래에 알릴 파일

계획의 같은 이름 절 그대로 + 2949의 날 파일 여덟(`data/days/day_80` · `83` · `87` · `90` · `98` · `tail_b3` · `tail_b6` · `tail_b7`). 수: 의뢰 트리 192 · T490 `ROW_COUNT` 208 · `day_schedule.tres` `load_steps` 297(합칠 때 다시 셈). `scripts/` 0줄.

라운드: 계획 검토 2회(실행 중 추가 검토 없음 — 2949는 통과 조건이 구체적이라 메인이 고름). 최종 판정: 완료 기준 1~7 충족(7의 `-Full -Long`은 아래 줄).

마지막 확인: `check.ps1 -Turn story-112 -Budget 450 -Full -Long` → `CHECK: OK`(k1-71264d3 — 문서까지 고친 마지막 트리, PARTIAL 한 번 뒤 이어 돌림. tests A 105 · B 112 · C 127 · D 94 · S1 5 · S2 4 ALL PASS, smoke · counter · storygold · storygold100 · storygold500 · storylong OK, 상대 찍기 57 · 패턴 154 · UI 185 same). 자리 표의 `INFO T424` 수 칸은 로그에서 줄을 찾지 못해 채우지 않았다(113이 다음 확인에서).
