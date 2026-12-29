# 보고서 R14a: 자리 지도 — door 손의 반복 셈 · 사본 접기 · 20~30일 창

- 날짜: 2026-12-29 · 가지 `R14a-slot-map`(로드맵 커밋 `0d62ccc2` 위) · 계획 `docs/plans/R14a-slot-map.md` v1.1 · 결정 5568~5572 · 새 테스트 T639 · T640
- 로드맵: `docs/plans/R14-seventh-bundle-roadmap.md` v2 6절 R14a 행(일곱째 묶음 "30일을 고르게"의 첫 덧계획)

## 1. 한 일

걷기 도구가 사용자의 잣대(한 의뢰는 30일에 둘까지 · 이레 띄워서 — 결정 5566)를 **잴 수 있게** 만들고 지금 값을 못 박았다. 날 목록 · 의뢰 데이터 · `scripts/` · 골든은 0줄.

| 파일 | 고침 |
|---|---|
| `tests/story_walk.gd` | `fold_stem`(기억 사본 `RECALL_COPIES` · `DOOR_SLOTS` → S0), `_repeat_stats`가 손의 셈 줄(always 앞 셋 · door 맞붙은 셋)과 접은 줄기로 셈, 20-30 창과 `gap_back_min`, `_pin_row`의 `key_prefix` · `mix_pin_lines(rows, pins, hand)`, `walk`의 `row["built_clients"]` · `row["built_meta"]`(30일차까지만), `day_file_stems` · `slot_lines`(자리 지도 줄 일곱), `MIX_PINS`에 새 열쇠 열하나 |
| `tests/story_walk_main.gd` | door 걸음 뒤에 door의 walkrepeat · walkpin과 두 손의 지도 줄을 찍고, 그 뒤에 door 못 박음의 실패(`T584 door 걷기 문`) |
| `tests/run_story_walk.ps1` | 로그에 남기는 머리말에 `walkslot` · `walkslotsum` · `walkslotneed` · `walkfrontonly` · `walkclient` · `walkclientsum` · `walkclientneed` |
| `tests/twin_alarm_tests.gd` | T583의 기대에 20-30 줄을 덧붙임(지운 단언 0), 새 T639(접기 · door · `gap_back_min` · 못 박음 · 열쇠가 다 있는지 ①~⑥) · T640(지도 줄 ①~⑥) |
| 문서 | 계획 · 이 보고서 · `docs/DECISIONS.md` 5568~5572 · `docs/BACKLOG.md`(R13k2-6 닫음 · 새 줄 R14a-1 · R14a-2) · `docs/PROGRESS.md` · `docs/HANDOFF.md` |

### 못 박은 값 (`MIX_PINS` — 지금 값의 래칫, 나빠지면 실패)

| 손 | 창 | `repeat_max` | `repeated` | `gap_min` | `gap_back_min` |
|---|---|---|---|---|---|
| always(앞 셋) | 1-30 | 7 | 10 | 1 | — |
| always | 20-30 | 4 | 5 | 1 | 1 |
| door(맞붙은 셋) | 1-30 | 9 | 10 | 1 | — |
| door | 20-30 | 5 | 5 | 1 | 1 |

- 1-30 always는 사본을 접은 뒤에도 7 · 10 · 1 그대로다(1~30일 앞 셋에 서는 사본의 S0이 앞 셋에 같이 안 섬). door에서 접힌 사본은 하나 — 21일차 `milliner_hold_pre_mask`가 `milliner_hold`로.
- `gap_back_min`이 세는 것: 20~30일 출현마다 **같은 손의 셈 줄**(always 앞 셋 · door 맞붙은 셋 — `_repeat_stats`와 같은 줄, 날 목록 전체가 아님)에서 1~그날 사이 바로 앞 출현과의 간격. 같은 날 둘이면 0, 앞 출현이 없으면 세지 않는다.
- 잣대(둘 · 이레)의 실패 문은 아직 없다 — R14d(20-30) · R14e(1-30)가 건다.

### 자리 지도 (도구의 줄에서 옮김 — `walkslot` · `walkslotsum`)

지도의 줄기 = 로드맵의 고정 넷 + 그 손의 1-30 셈 줄에서 셋 이상 선 판(5572). "첫 놓을 날" = max(20, 1~19일 마지막 출현 + 7), "놓을 수" = 20~30일에 이레 잣대로 놓을 수 있는 수(많아야 둘).

**always(늘 해냄 — 앞 셋)**

| 판 | 의뢰인 | 선 날 | 1-30 | 1~19 마지막 | 20~30 첫 놓을 날 | 놓을 수 | 어긴 20-30 | 어긴 1-19 | 날 목록에 선 날 |
|---|---|---|---|---|---|---|---|---|---|
| `legs_only` | 오르솔라 | 2 · 15 · 16 · 19 · 23 · 28 · 30 | 7 | 19 | 26 | 1 | 2 | 2 | 21 |
| `bet_head` | 가스파로 | 17 · 20 · 22 · 25 · 28 | 5 | 17 | 24 | 1 | 3 | 0 | 11 |
| `master_sweep` | 아고스티노 | 9 · 14 · 18 · 21 · 24 | 5 | 18 | 25 | 1 | 2 | 1 | 10 |
| `milliner_hold` | 클라라 | 12 · 20 · 24 · 26 · 29 | 5 | 12 | 20 | 2 | 2 | 0 | 12 |
| `usurer_hand` | 비토리오 | 11 · 13 · 15 · 18 · 25 | 5 | 18 | 25 | 1 | 0 | 2 | 9 |
| `first_blood_usurer` | 비토리오 | 3 · 10 · 28 · 29 | 4 | 10 | 20 | 2 | 1 | 0 | 18 |
| `throw_bet` | 가스파로 | 2 · 4 · 8 · 14 | 4 | 14 | 21 | 2 | 0 | 2 | 13 |

둘 선 판(지도 밖): `first_blood_poor` 2 · 4, `porter_bolt` 17 · 26, `porter_splash` 11 · 13.

**door(문 — 맞붙은 셋)**

| 판 | 의뢰인 | 선 날 | 1-30 | 1~19 마지막 | 20~30 첫 놓을 날 | 놓을 수 | 어긴 20-30 | 어긴 1-19 | 날 목록에 선 날 |
|---|---|---|---|---|---|---|---|---|---|
| `legs_only` | 오르솔라 | 2 · 11 · 15 · 16 · 19 · 23 · 25 · 28 · 30 | 9 | 19 | 26 | 1 | 3 | 3 | 21 |
| `master_sweep` | 아고스티노 | 9 · 13 · 14 · 18 · 21 · 24 | 6 | 18 | 25 | 1 | 2 | 2 | 10 |
| `milliner_hold` | 클라라 | 12 · 20 · 21(사본) · 24 · 26 · 29 | 6 | 12 | 20 | 2 | 3 | 0 | 12 |
| `bet_head` | 가스파로 | 17 · 20 · 22 · 25 · 28 | 5 | 17 | 24 | 1 | 3 | 0 | 11 |
| `first_blood_usurer` | 비토리오 | 3 · 10 · 28 · 29 | 4 | 10 | 20 | 2 | 1 | 0 | 18 |
| `throw_bet` | 가스파로 | 2 · 4 · 8 · 14 | 4 | 14 | 21 | 2 | 0 | 2 | 13 |

둘 선 판: `first_blood_poor` · `porter_bolt` · `porter_splash` · `usurer_hand`(15 · 18). 출처에 `tail`은 0(T623과 맞음).

- **로드맵 1절의 단골 횟수(7 · 7 · 6 · 4)는 R13i 때 값이다.** 지금은 `legs_only` 7 · 다섯 번 서는 판 넷 · 네 번 서는 판 둘이다.
- `walkfrontonly`: always 0, **door 4** — 문 쪽 손은 1~30일에 카운터에서 듣고 싸우지 않은 지도 판이 넷이다(문 아님 — R14d가 본다).

### 새 판 수의 어림 (`walkslotneed` — 5571)

| 손 | 창 | 셈 줄 자리 | 이야기가 얹은 자리 | 어긴 자리 | 새 판 아래 한계 | **위 한계** | 뒤에만 선 판 |
|---|---|---|---|---|---|---|---|
| always | 20-30 | 33 | 4 | 10 | 5 | **7** | 1 |
| always | 1-19 | 57 | 1 | 9 | 5 | **6** | 1 |
| always | 1-30 | 90 | 5 | 23 | 12 | **15** | 1 |
| door | 20-30 | 33 | 4 | 12 | 6 | **9** | 2 |
| door | 1-19 | 57 | 1 | 10 | 5 | **7** | 1 |
| door | 1-30 | 90 | 5 | 25 | 13 | **15** | 2 |

- **R14b · R14c의 판 수는 위 한계로 읽는다**(계획 D4 · design RD1): 20~30일만 해도 **7(always) ~ 9(door)**다. 로드맵의 "새 의뢰 열 안팎(b 다섯 + c 다섯)"은 20~30일 몫에는 맞지만, 1~30일 전체(R14e까지)는 위 한계 15라 모자란다 — R14b planner가 판 수를 이 표로 다시 잡는다(4번의 알림).
- 아래 한계는 어긴 자리가 이레 이상 떨어진 다른 날에 고르게 놓였을 때만 닿는다. 위 한계의 탐욕 짝짓기는 20-30 창에서는 가장 적은 판 수이고, 1-19 · 1-30 창에서는 조금 넉넉하게 나올 수 있다(R14e가 볼 것).
- "뒤에만 선 판" = 날 목록에는 있으나 그 손의 셈 줄에 한 번도 안 선 판(앞으로 당겨 쓸 수 있는 있는 판) — always 1 · door 2.

### 단골 의뢰인 (`walkclient` · `walkclientsum` — R14b ⑤의 입력)

always 손, 1~30일 날 목록 전체(앞 셋 밖 포함). 칸 = 판(본 조건 종류, 앞 셋에 선 수 / 날 목록에 선 날 수).

| 의뢰인 | 앞 셋 합 | 판 · 본 조건 종류 | 어긴 20-30 | 어긴 1-19 |
|---|---|---|---|---|
| 무용 교사 오르솔라 | 10 | `legs_only`(TARGET_PART, 7 / 21) · `dance_beat`(FIRST_BLOOD, 1 / 1) · `dance_booth`(PROVOKE, 1 / 1) · `dojo_2`(FLOURISH, 1 / 1) · `dance_shove`(TARGET_PART, 0 / 3) | 2 | 2 |
| 노름꾼 가스파로 | 12 | `bet_head`(PROVOKE, 5 / 11) · `throw_bet`(THROW_UNDETECTED, 4 / 13) · `bet_falls`(SPAR, 1 / 1) · `fathers_sword_2`(FIRST_BLOOD, 1 / 1) · `fathers_sword_3`(HOLD, 1 / 1) | 3 | 2 |
| 검술 사범 아고스티노 | 7 | `master_sweep`(PROVOKE, 5 / 10) · `dojo_1`(SPAR, 1 / 1) · `spar`(SPAR, 1 / 1) | 2 | 1 |
| 모자 장인 클라라 | 7 | `milliner_hold`(HOLD, 5 / 12) · `feather_cut`(TARGET_PART, 1 / 1) · `rival_milliner`(TARGET_PART, 1 / 1) | 2 | 0 |
| 대금업자 비토리오 | 11 | `usurer_hand`(TARGET_PART, 5 / 9) · `first_blood_usurer`(FIRST_BLOOD, 4 / 18) · `dojo_3`(TARGET_PART, 1 / 1) · `dun_master`(TARGET_PART, 1 / 1) | 1 | 2 |

- `walkclientneed`: 어긴 20-30이 있는 의뢰인 **다섯**, 어긴 1-19가 있는 의뢰인 넷(두 손 같음). **R14b ⑤의 "단골 넷의 의뢰인"은 이 다섯으로 읽기를 권한다**(5572).
- 종류는 `kind`만 본다 — 종류가 달라도 손맛이 비슷한 쌍(덧조건이 같고 본 조건만 다름 · 대상 부위만 다른 지정 부위끼리)은 R14b가 따로 본다. 이미 다섯 종류를 가진 의뢰인(오르솔라 · 가스파로)에게 "본 조건 종류가 다른" 새 판을 주려면 남은 종류가 적다 — R14b의 작업 0이 셀 것.

### 결과판 제목의 빈 줄표 (BACKLOG R13k2-6)

찍기용 상태의 문제로 닫았다(코드로 가림 — 창 · 찍기 0장). 게임에서 `End.CONDITION`으로 끝나는 길은 `duel_core.gd`의 한 곳이고 `if reason != ""` 안이라 실제 화면의 제목 뒤는 비지 않는다. 빈 줄표는 찍기 두 장(`ui_shots.gd`의 `_duel_intent_result` · `_duel_first_touch_result`)이 `end_detail`을 안 채워서다. 찍기 고침은 UI 찍기 묶음을 돌리게 해 R14a에서 하지 않고 BACKLOG R14a-1로 남겼다.

## 2. 직접 실행해서 확인한 것 / 확인 못 한 것

메인(Fable 세션)은 확인을 직접 돌리지 않고 다른 모델의 verifier에게 `check.ps1 -Turn rules -Budget 300`(`BRAVI_TURN_SLOTS=1`)을 맡겨 요약과 로그의 줄만 받았다.

- **확인 ①(C1 뒤 — 새 열쇠를 비운 채)**: 네 바퀴(PARTIAL → 메모리로 꺼짐 → PARTIAL → OK). `CHECK: OK` `k1-93ec348`, tests A 14 · B 36 · C 18 · D 31 ALL PASS, storygold · storygold100 OK(error lines 0, `vs base: same`). 걸음이 실제로 돈 바퀴의 `main-storygold100\storygold100.log`에서 새 walkpin 줄(UNPINNED 열하나)과 지도 줄을 읽어 손셈(계획 "지금의 값")과 맞음을 봤다 — always 1-30 7 · 10 · 1, 20-30 4 · 5 · 1 · 1, 어긴 자리 10 · 9 · 23.
- **확인 ②(C1b 뒤 — 값을 못 박은 뒤)**: 세 바퀴(차례 대기로 PARTIAL 둘 → OK). **`CHECK: OK` `k1-9714b48`**, tests A 14 · B 36 · C 18 · D 31 ALL PASS(godot runs 10, reused 0), **storygold · storygold100 `ran` · OK · `vs base: same`**(걷기 골든 그대로), `STORY WALK OK 100`, 오류 줄 0. 로그 `…\bravi-check\20261229-122731-24912\main-storygold100\storygold100.log`에서: 새 walkpin 열한 줄이 모두 `SAME`(always 20-30 넷 · door 1-30 셋 · door 20-30 넷 — UNPINNED 0 · OVER 0, 31-90은 INFO), `walkslotsum` 13줄 · `walkslotneed` 6줄 · `walkfrontonly` 2줄 · `walkclientneed` 2줄이 있고 값이 확인 ①과 같음, `walkslot`의 출처 `tail` 0. 단위 시험 로그에 `PASS T639` · `PASS T640`.
- tests D의 `vs base: diff 4`는 바탕(`7a58e7a`)과의 차이다 — 새 시험 T639 · T640이 든 파일(`twin_alarm_tests.gd`)이 D에 있어서다(넷의 낱낱은 가려 보지 않았다, 실패 0).
- 이벤트 골든은 고를 것이 없었다(게임 코드 0줄 — check가 `golden-walk` 규칙과 시험 파일만 골랐다).

- 확인 못 한 것: 묶음의 `-Full -Long`(R14m에 한 번), 31-90 · 91-225 창의 접은 뒤 INFO 값(`-Long` — 실패 문이 아님), 창 손맛(해당 없음 — 플레이 변화 0), playtester 안 돌림.

## 3. 설계 문서와 다르게 구현한 부분과 이유

- `walk()`는 `built_clients` · `built_meta`를 **30일차까지만** 짓는다(계획은 날을 안 가림) — 지도가 1~30일만 읽고, 100 · 500일 걷기에서 날 목록 전체에 `board_meta`를 돌리는 값을 피하려고. 31일 뒤가 필요해지면 `SLOT_LAST_DAY`를 올린다.
- `walkslot`은 "둘 이상 선 줄기 + 고정 넷", `walkslotsum` · `walkclient*`는 "셋 이상 + 고정 넷"으로 냈다(계획의 "새 줄의 꼴"과 T640 ③을 따름 — D5의 글은 "셋 이상"만 말한다).
- 계획 T640 ②의 "1~19일 마지막 25 이상 → `-`, 놓을 수 0"은 정의상 나올 수 없어(1~19일의 마지막 날은 많아야 19 → 첫 놓을 날은 많아야 26) 시험에서 뺐다. 코드의 그 가지는 남겼다.
- 의뢰인 줄의 차례는 지도 줄기의 차례에서 처음 나온 순서, 의뢰인이 빈 줄기는 `walkslotsum`에 `-`로만 낸다(계획에 차례가 없어 구현자가 정함).
- 확인의 `-Budget`은 450이 아니라 300으로 돌렸다(이 컴퓨터의 메모리 — 같은 명령을 다시 돌려 캐시에서 이어 감).

## 4. 사용자가 결정해야 할 것

- 없음(이 계획). 판 R15 · R16 · R18은 열린 채다 — 해 보시면 그때 묻는다.
- **알림**: 새 의뢰의 수가 로드맵의 어림("열 안팎")보다 많이 든다 — 20~30일만 7~9, 1~30일 전체는 15. R14b · R14c가 20~30일 몫(위 한계 9 안팎)을 먼저 짓고, 1~19일 몫은 R14e(판 R18의 답 뒤)에서 더 지어야 한다. 묶음이 한두 덧계획 길어질 수 있다. 잣대(둘 · 이레)나 줄기를 바꾸실 뜻이 있으면 R14b 앞에서 말씀해 주시면 된다 — 말씀이 없으면 답하신 잣대 그대로 간다.

## 5. 다음 작업 제안

- **R14b(새 판 ㄱ)** — planner부터, 검토 둘 다. 입력: 위 "새 판 수의 어림"(20-30 위 한계 7~9) · "단골 의뢰인" 표(다섯 의뢰인 · 가진 본 조건 종류) · 지도의 "20~30 첫 놓을 날". 같은 번호의 덧계획이라 `/clear` 없이 잇되 컨텍스트가 크면 끊는다.
- BACKLOG R14a-1(찍기 두 장의 `end_detail`) · R14a-2(로드맵 1절 2행의 옛 횟수 — R14m이 문서에서 고침).
