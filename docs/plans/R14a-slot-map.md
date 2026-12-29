# 계획 R14a: 자리 지도 — door 손의 반복 셈 · 사본 접기 · 20~30일 창

- 계획 번호: R14a (일곱째 묶음의 첫 덧계획 — 로드맵 `docs/plans/R14-seventh-bundle-roadmap.md` v2 6절 R14a 행)
- 버전: **v1.1** (2026-12-29 — 검토 1회차 design REVISE RD1 · tech REVISE T1을 메인이 반영)
  - RD1(새 판 어림 ⌈어긴 자리 / 2⌉이 20-30 창에서 낙관적): D4에 짝짓기 셈(위 한계)을 더해 `walkslotneed`가 아래 · 위 두 칸을 내고(세 창 모두), T640 ④ · 보고서 4번이 위 한계로 읽게.
  - T1(walkpin · 지도 줄은 `verify-out.log`에 없다): 확인 ① · ② · "보고서에 실을 것"의 읽을 파일을 `<LogDir>\<묶음>\storygold100.log`로, 그 파일이 없을 때의 길 둘.
  - 권고 반영: (tech) 확인 ②의 기대에 INFO 줄 · C1b에 −1 못 박음의 주석 한 줄 · D4에 "둘은 20~30일 출현만 센다" / (design) door의 `walkfrontonly` 한 줄(카운터에서 듣고 싸우지 않은 출현의 수 — 문 아님) · 보고서 5번에 "종류가 달라도 손맛이 비슷한 쌍" 한 줄.
  - v1 (2026-12-29)
- 개발 단계: CLAUDE.md 9장의 단계 밖 갈래(규칙 갈래 R — 퀘스트 다양화). 어느 단계로도 넘어가지 않는다.
- 작업 나무 · 가지: `C:\godot\bravi-r02b`, 가지 `R14a-slot-map`(바탕 `0d62ccc2` = 로드맵 v2, 그 아래 `c2b84517` = R13m 끝 = 이 컴퓨터의 `main`). 믿는 바탕: R13m의 `check.ps1 -Full -Long` OK `k1-7fc112c`(그 뒤 고침은 문서뿐).

## 근거

- 로드맵 v2: 6절 R14a 행(범위 · 완료 기준 ①~⑤ · (가)(나)(다)), 그 아래 "R14a는 쪼개지 않는다", E4(잣대 — 사본은 S0과 한 판), 9절 "코드" · "지킴 테스트" 행, "검토" 권고 ②(단골의 1~19일 마지막 출현 날 · `gap_back_min`이 세는 범위).
- 사용자 답 5563~5566(바꾸지 못한다): 30일을 고르게 · 판 R18의 답 전에는 20~30일만 · 새 의뢰를 더 깐다 · **한 의뢰는 30일에 둘까지 · 이레 띄워서**. R14a는 이 잣대를 **잴 수 있게만** 한다 — 날 목록 · 의뢰 데이터 · `scripts/` 0줄.
- `tests/story_walk.gd`: `MIX_PINS` 986~990행(1-30 `repeat_max` 7 · `repeated` 10 · `gap_min` 1, 열쇠 `"<창>|<잣대>"`), `REPEAT_WINDOWS` 979행 · `PIN_FAIL_WINDOWS` 981행, `_metas` 994행(늘 `front_meta`), `_repeat_stats` 1107행(`str(m["stem"])` — 161행 `_stem`은 파일 이름), `repeat_lines` 1138행, `_pin_row` 1210행, `mix_pin_lines` 1232행("always만"), `relay_lines` 1301행(door는 `fought_meta` — 맞붙은 셋), `walk`의 줄 묶음 384~436행(`row["built"]` = 그날 지은 목록의 이름, `front_meta` · `fought_meta`).
- `tests/story_walk_main.gd`: 골든(`story_golden`)은 손 고리 안의 `story_walk_lines` · `story_digest_lines`(166~167행 — `walk_text` · `digest`)만 담는다 — walkrepeat(222행) · walkpin(287행) · walkrelay 줄은 안 든다. 285행 T584 문은 `always_rows`에만, door는 301~309행에서 30일 따로 걷고 `relay_lines`만.
- `tests/run_story_walk.ps1` 78행: 출력 줄을 머리말 정규식으로 거른다 — **새 머리말은 여기 더하지 않으면 로그에 안 남는다.**
- `tests/verify.ps1` 140행: `storygold100` = `-Mode base -Hands always -CheckGolden -Days 100` — 이 걸음이 285행 문을 연다(R13a 보고서 3번 1행: T584 문은 `storygold100`에서도 열린다). `-Long`은 31-90 INFO를 볼 때만.
- `tests/impact.psd1` 43행 `golden-walk`: `tests/story_walk*.gd` · `run_story_walk.ps1`이 바뀌면 `storygold` · `storygold100` · `overlay_tests` · `twin_alarm_tests`를 고른다.
- `tests/story_tables.gd` 115~121행 `RECALL_COPIES`(다섯: `ines_topple_proud` → `ines_topple` · `sister_hat_topple` · `sister_hat_fair` → `sister_hat` · `first_blood_again` → `first_blood` · `feather_cut_again` → `feather_cut`), 132~141행 `DOOR_SLOTS`(넷: `milliner_hold_pre_mask` → `milliner_hold` · `first_blood_pre_gown` → `first_blood` · `first_blood_usurer_pre_exam` → `first_blood_usurer` · `bet_head_pre_hand` → `bet_head`). 90~112행 `RECURRING_STEPS`(S1 `_s1_kept` · `_s1_failed`)는 접지 않는다(E4 · 5531은 RECALL · DOOR만 — 설계 결정 D2). `story_tables.gd`는 `extends RefCounted` 상수뿐이라 preload해도 고리가 없다.
- `tests/twin_alarm_tests.gd` 228~352행 T583 — `repeat_lines` · `mix_pin_lines`의 줄을 **배열째** 견준다(299 · 301 · 306~311 · 323 · 332행). 20-30 창을 더하면 이 기대에 줄이 붙는다(작업 C1-4).
- `tests/relay_days_tests.gd` T623 · T627 · T633(214행) · T638(299~331행) — R14a는 건드리지 않는다(데이터 0줄이라 그대로).
- 보고서 R13a 1 · 2번(재는 도구의 처음), R13i 95행("단골 셋이 일곱 번씩" — R13i 때의 값).
- BACKLOG 1175행 R13k2-6(결과판 제목 빈 줄표).

## 지금의 값 — 골든에서 손으로 센 것 (도구가 낼 값의 맞춰 보기용)

`tests/golden/story_walk_100.txt` 1~30행(always의 앞 셋)에서 셌다. **원본은 도구의 출력**이고, 이 표는 구현 뒤 값이 어긋나면 어디가 틀렸는지 보는 맞춤표다.

- 1-30 always 셈 줄에 기억 · 문 자리 사본은 둘(7일차 `ines_topple_proud`, 27일차 `sister_hat_topple`)뿐이고 그 S0(`ines_topple` · `sister_hat`)은 1~30일 앞 셋에 안 선다 → **접어도 1-30 always는 7 · 10 · 1 그대로**일 것.
- 20-30 always(접은 뒤): `repeat_max` 4(`milliner_hold` 20 · 24 · 26 · 29, `bet_head` 20 · 22 · 25 · 28) · `repeated` 5 · `gap_min` 1(`first_blood_usurer` 28 · 29) · `gap_back_min` 1.
- 1-30 always 셋 이상: `legs_only` 7(2 · 15 · 16 · 19 · 23 · 28 · 30) · `master_sweep` 5 · `usurer_hand` 5 · `milliner_hold` 5 · `bet_head` 5 · `first_blood_usurer` 4(3 · 10 · 28 · 29) · `throw_bet` 4(2 · 4 · 8 · 14). 둘: `first_blood_poor` · `porter_splash` · `porter_bolt`.
- **로드맵 1절 2행(7 · 7 · 6 · 4)은 R13i 때의 값이다** — 지금 `first_blood_usurer`는 4, `milliner_hold`는 5이고, 같은 다섯 번 선 판이 셋 더 있다. 의뢰인으로 묶으면 대금업자 비토리오(`first_blood_usurer` + `usurer_hand`) 9 · 노름꾼 가스파로(`throw_bet` + `bet_head`) 9 · 무용 교사 오르솔라 7 · 모자 장인 클라라 5 · 검술 사범 아고스티노 5. 그래서 지도는 "단골 넷"을 고정 목록 + **셋 이상 선 판 모두**로 낸다(D5).
- 손셈 어림(always, D4의 정의): 20-30 어긴 자리 10(새 판 어림 5) · 1-19만 9(5) · 1-30 전체 23(12) — 괄호의 수는 아래 한계(⌈어긴 자리 / 2⌉)이고, 위 한계(짝짓기 — D4)는 도구가 낸다. door는 골든에 없어 도구가 처음 낸다.

## 목표와 범위

이번 작업으로 확인할 결과:

1. 걷기 도구가 **always · door 두 손**의 1-30 · 20-30 반복을 기억 사본을 S0에 접어 세고, 그 값이 `MIX_PINS`에 못 박혀 나빠지면 실패한다(래칫).
2. 20~30일에 선 출현마다 1~30일 안의 바로 앞 출현과의 간격 가운데 가장 짧은 값(`gap_back_min`)이 줄로 나오고 못 박힌다(R14d ①이 실패 문으로 바꿀 자리).
3. **자리 지도**가 도구의 줄로 나온다 — 판마다 선 날 · 손 · 자리 · 출처, 단골의 1~19일 마지막 출현 날과 20~30일에 놓을 수 있는 날, 새 판 수의 어림(20-30 몫 · 1-19 몫), 단골 의뢰인의 1~30일 판의 본 조건 종류. 보고서의 표는 이 줄을 옮긴 것이다(손셈 아님).
4. 걷기 골든 · 이벤트 골든 그대로, 바뀌는 줄은 walkrepeat · walkpin과 새 머리말뿐.
5. 결과판 제목 빈 줄표(R13k2-6)가 실제 화면의 것인지 가려 BACKLOG를 닫거나 넘긴다.

범위 밖: 날 목록 · 의뢰 데이터 · `scripts/` · 판정 · 채점(0줄), 잣대(둘 · 이레)의 실패 문(R14d · R14e), 31일 뒤 창의 잣대(뼈대 세션), `story_tables.gd`의 표 고침(읽기만).

## 설계 결정 (결정 5568~5572 — 메인이 C2에서 `docs/DECISIONS.md`에 옮긴다)

| ID | 결정 | 까닭 | 되돌리기 |
|---|---|---|---|
| D1 (5568) | **door 손의 셈 줄은 맞붙은 셋(`fought_meta`)**, always는 앞 셋(`front_meta`). `repeat_lines` · `_repeat_stats` · 지도 줄 모두 `relay_lines` 1304행과 같은 규칙으로 손에 따라 고른다. 열쇠는 기존 `"<창>\|<잣대>"`를 always로 그대로 두고 door는 `"door\|<창>\|<잣대>"`를 더한다(줄의 창 칸도 `door\|1-30` — 칸 수가 같다) | door의 "앞 셋"은 T625(5480 · 5481)가 이미 맞붙은 셋으로 읽는다 — 같은 손의 두 문이 다른 셋을 보면 R14d가 두 값을 맞출 수 없다. door가 앞 셋을 세면 always와 거의 같은 값이 나와 새 정보가 없다 | 쉬움 — 손 → 칸 한 줄 |
| D2 (5569) | **접기는 `RECALL_COPIES` · `DOOR_SLOTS`만** — 사본 파일 이름 → S0 파일 이름(둘 다 `get_file().get_basename()`). `RECURRING_STEPS`의 S1 사본(`draper_apron_s1_kept` 등)은 접지 않는다. 접기는 `_repeat_stats`(와 그 위의 줄 · 못 박음 · 지도)에만 걸고 walkkind · walkplain · walkday3 · walkrelay는 그대로 | E4 · 5531("S0과 사본은 한 판" — 첫 문단만 다른 같은 판). S1 사본은 이야기의 다음 걸음이라 다른 부탁이다(S3 "다른 부탁"과 맞음) | 쉬움 — 접는 표 하나 |
| D3 (5570) | **20-30 창을 `REPEAT_WINDOWS`(1-30 뒤)와 `PIN_FAIL_WINDOWS`에 더한다.** 20-30 창에만 `gap_back_min`: 20~30일에 선 출현 d마다, 같은 손의 셈 줄(always 앞 셋 · door 맞붙은 셋)에서 1~d일 사이 바로 앞 출현과의 간격(같은 날이면 0) — 그 가운데 가장 작은 값, 앞 출현이 없는 출현은 세지 않고 아무 것도 없으면 −1(줄에는 `-`). **날 목록 전체가 아니라 `_repeat_stats`와 같은 셈 줄만 센다.** walkpin 차례는 `repeat_max` · `repeated` · `gap_min` · `gap_back_min`, `gap_*`는 작을수록 나쁨. R14a의 못 박음은 지금 값의 래칫이고 잣대(2 · 7)의 실패 문은 R14d · R14e | 로드맵 6절 · 권고 ② · W9(19일 전 출현과 붙어 서는 일 — 16 · 22일차) | 쉬움 — 창 한 줄 · 값 |
| D4 (5571) | **자리 지도의 어림 셈**: 줄기마다 출현을 날 차례로 보고 "앞서 남긴 출현에서 이레 이상 · 창 안에서 둘까지"를 만족하면 남기고 아니면 **어긴 자리**로 센다(가장 이른 것부터 남기는 탐욕 — 간격 제약의 최대 남김과 같다). 창 셋: **20-30**(1~19일 출현은 고정해 남긴 것으로 침 — S2), **1-19**(그 창만, 둘 · 이레), **1-30**(통째로, 둘 · 이레 — R14e의 잣대). 20-30 창의 "둘까지"는 **20~30일 출현만 센다** — 1~19일 출현은 이레 간격의 앞 자리로만 친다(둘에 세지 않음, T640 ②의 기대 2). 새 판 어림은 **두 값**이다(RD1): **아래 한계** = ⌈어긴 자리 / 2⌉, **위 한계(짝짓기)** = 그 창의 어긴 자리(모든 줄기)를 날 차례로 놓고, 가장 이른 짝 없는 자리에 **이레 이상 뒤의 가장 이른 짝 없는 자리**를 붙인다 — 판 수 = 짝 수 + 짝 없는 자리 수(새 판 하나가 두 자리를 받으려면 두 자리가 다른 날이고 이레 이상 떨어져야 한다 — 20-30 창에서는 20~23일과 27~30일만 짝이 되고 24~26일 · 같은 날 둘은 짝이 없다). 세 창 모두 같은 셈. **R14b · c는 판 수를 위 한계로 읽는다.** "뒤에만 선 판" = 그 창의 날 목록(`built`)에는 있으나 그 손의 1~30일 셈 줄에 한 번도 안 선 줄기(접은 뒤) 수 — 앞으로 당겨 쓸 수 있는 있는 판 | 로드맵 6절 ⑤ "새 판 수 어림" — 한 정의로 R14b · c · d가 같은 수를 읽게 | 쉬움 — 보고서 값일 뿐 문이 아님 |
| D5 (5572) | **지도의 단골**: 고정 넷 `SLOT_REGULARS = ["first_blood_usurer", "legs_only", "milliner_hold", "throw_bet"]`(로드맵 R14b ⑤의 이름) + 그 손의 1-30 셈 줄에서 셋 이상 선 줄기. 의뢰인 줄은 이 줄기들의 `client_name`마다, 그 의뢰인의 **1~30일 날 목록(`built`) 전체**의 판(앞 셋 밖 포함)을 줄기 · 본 조건 종류(`board_meta`의 `kind`)로 낸다. 단골 의뢰인 새 판 어림 = 그 의뢰인의 줄기들 가운데 20-30 어긴 자리가 하나 이상인 의뢰인 수(R14b · c ⑤의 b · c 합) | 지금 값(위 표)에서 고정 넷만 보면 비토리오 · 가스파로의 다른 판(`usurer_hand` · `bet_head`)과 아고스티노가 빠진다. R14b ⑤의 "그 의뢰인의 1~30일 다른 판과 본 조건 종류가 다름"은 앞 셋 밖의 판까지 봐야 참이다 | 쉬움 — 상수 · 문턱 3 |
| D6 | R13k2-6은 **찍기용 상태**로 닫는다 — 코드로 가린다(창 · 찍기 0장). `result_panel.gd` 70 · 100~108행: CONDITION으로 끝난 판의 제목 뒤는 `core.record.end_detail`. 게임에서 CONDITION을 쓰는 곳은 `duel_core.gd` 919행 `_end(End.CONDITION, reason)` 하나이고 918행 `if reason != ""` 안이라 빈 채로 끝나지 않는다. 찍기 두 장(`ui_shots.gd` 1275행 `_duel_intent_result` · 2886행 `_duel_first_touch_result`)은 `end_reason`만 손으로 넣고 `end_detail`을 안 채운다. 찍기 고침은 R14a에서 안 한다 — `ui_shots.gd`가 바뀌면 UI 찍기 묶음이 돌아(메모리 — R13m-3) R14a의 확인이 커진다. BACKLOG에 "그 두 장을 다음에 고칠 때 `core.record.end_detail`에 한 줄"을 남긴다 | 로드맵 ④ "찍기용 상태면 BACKLOG 닫음". 실제 화면은 비지 않으니 R14b 작업 0에 넘길 고침이 없다 | — |

결정은 위 넷(5568~5571)과 D5(5572)로 다섯. D6은 번호 없이 BACKLOG 줄로(사실 확인).

## 새 줄의 꼴 (모두 `story_walk_main.gd`의 문 자리 — 골든 비교 뒤에 찍는다)

- 기존 `walkrepeatsum` · `walkrepeat`: 꼴 그대로, 창에 `20-30`이 더해진다(손 고리 안의 모든 점수 손 — INFO). door는 문 자리에서 `repeat_lines("door", door_rows)`로 한 번.
- 기존 `walkpin`: 꼴 그대로. always에 `20-30` 넷, door는 창 칸이 `door|1-30` · `door|20-30`인 반복 줄만(평범 · 쌍둥이 줄은 door에 안 낸다 — walkrelay가 이미 본다).
- 새 `walkslot,<손>,<줄기>,<날>,<자리>,<출처>,<이름>` — 1~30일, 지도의 줄기(D5 — 둘 이상 선 줄기 + 고정 넷) 출현마다. 자리 = 그날 `built`의 몇째(1부터, 같은 이름이 둘이면 앞에서부터 안 쓴 것). 출처 = `copy`(이름 ≠ 줄기 — 접힌 사본) · `day`(그날 날 파일 `schedule.day_for(n)`의 목록에 있음) · `tail`(그날의 날 파일이 꼬리 파일 — 1~30일엔 0이어야, T623) · `story`(날 파일에 없음 — 이야기 · 장이 얹음). 차례: 줄기는 `_count_order`(수 내림 · 이름 오름), 그 안은 날 · 자리.
- 새 `walkslotsum,<손>,<줄기>,<1-30 수>,<1-19 수>,<1-19 마지막 날|->,<20-30 수>,<1-30 gap_min|->,<20-30 gap_back|->,<20~30 첫 놓을 날|->,<20-30 놓을 수 있는 수>,<어긴 20-30>,<어긴 1-19>,<어긴 1-30>,<날 목록에 선 날 수>,<의뢰인>` — 지도의 줄기마다. 첫 놓을 날 = max(20, 1-19 마지막 날 + 7)(1~19일 출현이 없으면 20), 30을 넘으면 `-`. 놓을 수 있는 수 = 첫 놓을 날이 없으면 0, 첫 놓을 날 + 7 ≤ 30이면 2, 아니면 1. 어긴 수는 D4.
- 새 `walkslotneed,<손>,<창>,<셈 줄 자리 수>,<story 자리>,<어긴 자리>,<새 판 아래 한계>,<새 판 위 한계>,<뒤에만 선 판 수>` — 창 `20-30` · `1-19` · `1-30` 셋(D4 — 아래 ⌈어긴 / 2⌉, 위 짝짓기). 어긴 자리는 모든 줄기(지도 밖 포함)의 합.
- 새 `walkfrontonly,<손>,<수>` — 손마다 한 줄(`walkslotneed` 뒤). 1~30일에 그날 `front_meta`에는 있는데 그 손의 셈 줄(D1)에는 없는 출현(접은 줄기로 견줌)의 수 — door에서 "카운터에서 듣고 싸우지 않은 판". 셈 단위는 **날 · 접은 줄기마다 (앞 셋의 수 − 셈 줄의 수)를 0 아래로 안 내려가게 한 값의 합**이다(같은 날 같은 줄기가 앞 셋에 둘 · 맞붙은 셋에 하나면 1). always는 셈 줄이 앞 셋이라 늘 0. 문이 아니다(R14d가 0이 아니면 본다 — design 권고 ①).
- 새 `walkclient,<손>,<의뢰인>,<줄기>,<본 조건 종류>,<셈 줄 1-30 수>,<날 목록 1-30 선 날 수>` + `walkclientsum,<손>,<의뢰인>,<셈 줄 1-30 수>,<줄기 수>,<종류 수>,<어긴 20-30 합>,<어긴 1-19 합>` — D5의 의뢰인마다. `walkclientsum` 뒤에 손마다 한 줄 `walkclientneed,<손>,<어긴 20-30이 있는 의뢰인 수>,<어긴 1-19가 있는 의뢰인 수>`.

## 작업 목록

### 작업 0 (메인, 코드 0줄)

| 볼 것 | 확인 |
|---|---|
| 바탕 · 가지 | `git -C C:\godot\bravi-r02b log -1 --format=%h` = `0d62ccc2`, 가지 `R14a-slot-map` |
| 번호 자리 | 이 나무 `docs/DECISIONS.md` 끝 5566(5567 비움), 테스트 끝 T638 — 2026-12-29 planner가 Grep: `C:\godot\bravi-story120d`의 `DECISIONS.md`에 `^- 55[6-9][0-9]\.` 없음, 그 나무 `tests/`에 T639~T649 없음. 메인이 같은 Grep을 한 번 더 |
| 뼈대 나무의 걷기 도구 | `Grep -n "MIX_PINS" C:\godot\bravi-story120d\tests\story_walk.gd` → **없음**(planner 2026-12-29 — 그 나무는 R13a의 걷기 줄을 아직 안 받았다, 로드맵 9절 "R13 · R14 블록을 한 번에"). 열쇠 꼴의 부딪침은 없고, 합칠 때 R13a의 `MIX_PINS`와 R14a의 door 열쇠 · 접기가 함께 들어간다 — 알림 글(아래 "스토리 갈래에 알릴 것") |
| 골든이 안 바뀌는 구조 | `story_walk_main.gd` 250~252행: `story_golden` = `story_walk_lines` + `story_digest_lines`뿐 — 새 줄은 285행 블록(골든 견줌 270행 뒤)과 손 고리의 `repeat_lines`(222행 — `story_walk_lines`에 안 듦)에만 생긴다. door 걸음(301행)의 구조는 그대로 두고 그 뒤에 줄을 더하므로 **R14a2는 없다**. 구현 중 이 전제가 깨지면(골든 줄이 바뀌어야 하면) 구현자는 멈추고 메인이 (가)만 R14a2로 뗀다(로드맵 6절 아래 줄) |

### C1 — 걷기 도구 · 테스트 (구현자 Sonnet, Godot · 커밋 안 함)

| # | 대상(읽을 범위) | 할 일 | 완료 확인 |
|---|---|---|---|
| C1-1 | `tests/story_walk.gd` 1~12행(preload 자리), 978~1160행(상수 · `_metas` · `_repeat_stats` · `repeat_lines`) | ① `const Tables := preload("res://tests/story_tables.gd")`. ② `static func fold_stem(stem: String) -> String` — `RECALL_COPIES`의 copy → base, `DOOR_SLOTS`의 before → same_as를 파일 이름으로 한 사전(정적 변수에 한 번 지음), 없으면 그대로(D2). ③ `REPEAT_WINDOWS`에 `["20-30", 20, 30]`을 1-30 바로 뒤에, `PIN_FAIL_WINDOWS`에 `"20-30"`. ④ `_metas(row, key := "front_meta")`, `static func _meta_key(hand) -> String`("door"면 `fought_meta`). ⑤ `_repeat_stats(rows, from_day, to_day, meta_key := "front_meta", back_from := -1)`: 줄기 = `fold_stem(str(m["stem"]))`, 기존 반환 열쇠 그대로, `back_from`이 1 이상이고 `from_day`보다 작으면 `back_from`~`to_day`의 출현으로 D3의 `gap_back`(−1 가능)과 줄기별 `gaps_back`을 더한다. ⑥ `repeat_lines(hand, rows)`는 `_meta_key(hand)`로 센다(꼴 그대로) | T583 · T639가 통과(C1-4 · C1-5). 줄 머리 주석은 바뀐 뜻만 한 줄씩(결정 번호) |
| C1-2 | 같은 파일 1210~1260행(`_pin_row` · `mix_pin_lines`), 986~990행(`MIX_PINS`) | ① `_pin_row`에 `key_prefix := ""` — 열쇠 · 줄의 창 칸은 `key_prefix + label`, 실패 창 판단은 `label`로. ② `mix_pin_lines(rows, pins := MIX_PINS, hand := "always")`: always는 지금 그대로 + 20-30 창(`back_from` 1)에서 `gap_back_min` 줄(`gap_min` 뒤, 작을수록 나쁨). door는 `MIX_WINDOWS` 부분을 건너뛰고 반복 창만 `key_prefix "door|"`로, 셈 줄은 `fought_meta`. 실패 글 머리에 손(`door 1-30 repeat_max …`). ③ `MIX_PINS`의 새 열쇠(always `20-30|…` 넷, door `door|1-30|…` 셋 · `door|20-30|…` 넷)는 **C1에서는 비워 둔다**(UNPINNED — 실패 안 함). 값은 C1b | T639 ④ |
| C1-3 | 같은 파일 384~436행(`walk`), 1260행 뒤(새 함수 자리 — `RELAY_GATE_ON` 앞) | ① `walk`: `built_names` 옆에 `built_clients`(`client_name`)와 `built_meta`(`board_meta` — 메모가 있어 값이 싸다)를 지어 `row["built_clients"]` · `row["built_meta"]`에. `board_meta`의 사전은 **고치지 않는다**(T585). ② `static func day_file_stems(schedule: DaySchedule, last_day: int) -> Dictionary` — 날 → `{"stems": PackedStringArray, "tail": bool}`(`day_for(n)`, 꼬리는 `resource_path`에 `/tail`). ③ `const SLOT_REGULARS` · `const SLOT_MIN := 3`. ④ `slot_lines(hand, rows, day_files) -> PackedStringArray` — `walkslot` · `walkslotsum` · `walkslotneed` · `walkfrontonly` · `walkclient` · `walkclientsum` · `walkclientneed`(꼴은 위 "새 줄의 꼴", 셈은 D3 · D4 · D5). 30일이 안 닿은 걸음은 빈 결과 | T640 |
| C1-4 | `tests/twin_alarm_tests.gd` 294~352행(T583 ⑤ ⑦) | **기존 단언은 지우지 않고 20-30 줄만 덧붙인다**: 299 · 301 · 306~308 · 311행의 기대 배열 끝에 `"walkrepeatsum,h,20-30,0,0,0,-"`(네 고정 걸음 모두 20일 앞에만 서므로), 323행 `size() == 13` → `17`(`[12]`는 그대로 1-30 `gap_min`), 332행 상태 배열 끝에 `"UNPINNED"` 넷(20-30 `repeat_max` · `repeated` · `gap_min` · `gap_back_min`). 272 · 343~351행은 그대로 통과해야 한다(12일 걸음엔 20-30이 안 남 · `has()` 견줌 · 실패 수 1 · 31-90 INFO) | T583 통과, `git diff`에서 T583의 지운 줄은 바뀐 두 숫자 줄뿐 |
| C1-5 | 같은 파일 40~48행(등록), 352행 뒤 | **T639**(걷기 반복의 접기 · door · `gap_back_min` · 못 박음 — 손으로 지은 줄, `_meta` · `_rows` 재사용, door 줄은 `fought_meta` 칸을 따로 채움): ① `fold_stem`이 `RECALL_COPIES` 다섯 · `DOOR_SLOTS` 넷을 표대로 S0에(표를 돌며 견줌), 모르는 이름 · `draper_apron_s1_kept`는 그대로 ② 1일 `first_blood` + 9일 `first_blood_again` → `walkrepeat,h,1-30,first_blood,2,8,1\|9`, 1일 `draper_apron` + 9일 `draper_apron_s1_kept` → 반복 없음 ③ door: `front_meta`와 `fought_meta`가 다른 걸음에서 `repeat_lines("door")`는 맞붙은 셋, `repeat_lines("always")`는 앞 셋을 센다 ④ `gap_back_min`: 15 · 22일 → 7, 16 · 22일 → 6, 22일 같은 날 둘 → 0, 25일 하나뿐(앞 없음) → `-`, 앞 출현이 20-30 안(21 · 24)이어도 셈 ⑤ `mix_pin_lines(rows, pins, "door")`: 줄의 창 칸이 `door\|1-30` · `door\|20-30`뿐(평범 · 쌍둥이 줄 0), always 열쇠 `"1-30\|repeat_max": 1`은 door를 실패시키지 않고 `"door\|1-30\|repeat_max": 1`은 실패시킨다(글에 door), `gap_back_min` 못 박음보다 작으면 OVER (⑥은 C1b가 더한다). **T640**(자리 지도 줄): 30일 걸음을 손으로 지어(`built` · `built_clients` · `built_meta` · `front_meta` 칸과 `day_files` 사전) ① `walkslot`의 자리 · 출처 넷(`copy` · `day` · `tail` · `story`) ② `walkslotsum`의 1-19 마지막 날 · 첫 놓을 날(마지막 19 → 26, 놓을 수 1; 마지막 12 → 20, 2; 마지막 25 이상 → `-`, 0; 1~19일 없음 → 20) · 어긴 수(D4 — 20 · 24 · 26 · 29일에 1~19 마지막 12 → 어긴 20-30 2) ③ 지도의 줄기: 셋 이상 · 고정 넷(한 번만 선 `throw_bet`도 줄이 남)이 들고 둘 선 지도 밖 줄기는 `walkslot`에만 ④ `walkslotneed`의 아래 한계 ⌈어긴 / 2⌉ · 위 한계(짝짓기 — 20-30 창의 어긴 자리가 20 · 24 · 25 · 25 · 29일이면 아래 3 · 위 4: 20과 29가 짝, 24 · 25 · 25는 짝 없음. 어긴 자리 20 · 27이면 아래 1 · 위 1, 24 · 26이면 아래 1 · 위 2)와 뒤에만 선 판, `walkfrontonly`(door 걸음에서 `front_meta`에만 있는 출현 하나 → `walkfrontonly,door,1`, always → 0) ⑤ `walkclient`가 앞 셋 밖(`built`에만 있는) 판의 종류까지 내고 `walkclientneed` 수 ⑥ 29일 걸음 → 빈 결과 | T639 ①~⑤ · T640 통과, T583 · T585 · T626 그대로 |
| C1-6 | `tests/story_walk_main.gd` 284~311행 | 309행(door의 relay 실패 검사) 뒤, 311행 `_print_firstseen` 앞에: ① `repeat_lines("door", door_rows)` 찍기 ② `mix_pin_lines(door_rows, Walk.MIX_PINS, "door")`의 줄 찍기 ③ `var day_files := Walk.day_file_stems(built, 30)` · `slot_lines("always", always_rows, day_files)` · `slot_lines("door", door_rows, day_files)` 찍기 ④ 그 뒤에야 ②의 실패를 `_fail("T584 door 걷기 문: …")`로(실패해도 지도 줄은 로그에 남게). always 쪽 286~292행은 그대로(20-30 줄은 `mix_pin_lines`가 알아서 낸다). 9행 머리 주석에 한 줄(R14a: door 반복 · 지도 줄) | 아래 "확인" ② |
| C1-7 | `tests/run_story_walk.ps1` 78행 | 머리말 정규식에 `walkslot\|walkslotsum\|walkslotneed\|walkfrontonly\|walkclient\|walkclientsum\|walkclientneed`를 더함(기존 차례 뒤). 18행 사용법 주석에 한 줄 | 아래 "확인" ② — 로그에 새 머리말이 있다 |

구현자 지시: 위 줄 범위만 읽는다(`story_walk.gd`는 30KB가 넘는다 — 함수 이름으로 Grep해 그 범위만). `scripts/` · `data/` · `story_tables.gd` · 골든 파일은 열지도 고치지도 않는다. Godot를 돌리지 않고 커밋하지 않는다.

### 확인 ① — 값 재기 (메인 → verifier, 다른 모델)

- `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-r02b\tests\check.ps1 -Turn rules -Budget 450`(전경, `PARTIAL`이면 같은 명령을 다시 — 캐시에서 이어 감. 메모리가 모자라면 `$env:BRAVI_TURN_SLOTS = '1'`). 고르는 것: `golden-walk` 규칙 → `storygold` · `storygold100` · `twin_alarm_tests` · `overlay_tests`. **`-Long`은 필요 없다** — always 100일 걸음과 door 30일 걸음, walkpin · 지도 줄은 `storygold100` 한 걸음에서 모두 나온다(31-90 INFO만 `-Long`).
- 이 바퀴의 기대: 요약 OK(새 열쇠는 UNPINNED라 실패 안 함), `story golden SAME` 둘. 만약 1-30 always가 OVER면(접기로 값이 바뀜 — 손셈으로는 안 바뀐다) always 줄은 찍힌 뒤 멈추므로 door · 지도 줄이 없다 — 그 값을 C1b에 그대로 넘기고 다시 돌린다.
- 값을 읽는 곳(T1): 요약 끝의 `logs: <LogDir>` 줄이 가리키는 그 바퀴의 **`<LogDir>\<묶음 이름>\storygold100.log`** — 걸음의 전체 출력이다(`verify.ps1` 702행이 쓴다). `verify-out.log`에는 단계 결과 한 줄과 `story golden` 줄뿐이라 walkpin · 지도 줄이 없다. 묶음 이름을 모르면 `<LogDir>` 아래에서 `**\storygold100.log`를 Glob으로 찾는다. storygold100이 캐시에서 넘어가 그 파일이 없으면 **걸음이 실제로 돈 바퀴의 LogDir**를 쓰고(R13m의 배움 — 캐시는 `story golden` 줄만 남긴다), 그것도 없으면 차례를 받고 `tests\run_story_walk.ps1 -Mode base -Hands always -CheckGolden -Days 100`을 한 번 돌려 그 출력에서 읽는다. verifier가 돌려줄 것: `walkpin,` 줄 전부, `walkrepeatsum,door,` · `walkrepeatsum,always,20-30` 줄, `walkslotsum,` · `walkslotneed,` · `walkfrontonly,` · `walkclientsum,` · `walkclientneed,` 줄 전부, `walkslot,` · `walkclient,` 줄 수(손마다). 손셈 표(위 "지금의 값")와 always 값이 다르면 그 줄을 짚는다.

### C1b — 못 박기 (구현자, 새로 부름 · 짧게)

| 대상 | 할 일 | 완료 확인 |
|---|---|---|
| `tests/story_walk.gd` 980~990행 | 확인 ①의 `walkpin` 줄에서 always `20-30` 넷 · door `door|1-30` 셋 · `door|20-30` 넷의 "지금" 값을 `MIX_PINS`에(값이 `-`면 −1). 1-30 always 7 · 10 · 1이 바뀌었으면 그 값으로 바꾸고 주석 한 줄(어느 사본이 접혔나 — 출처는 `walkslot`의 `copy` 줄). 983~985행 꼴로 `# R14a(5570): …` 한 줄. −1로 박은 줄이 있으면 주석 한 줄 더: "−1(반복 없음)로 박은 `gap_*`는 뒤에 반복이 생겨도 UNDER라 실패하지 않는다 — 그때는 같은 창의 `repeat_max` · `repeated`가 OVER로 잡는다" | 확인 ② |
| `tests/twin_alarm_tests.gd`의 T639 | ⑥ `MIX_PINS`가 always의 실패 창 × 잣대(1-7 · 8-30 다섯씩, 1-30 셋, 20-30 넷)와 door의 반복 창 × 잣대(1-30 셋, 20-30 넷)의 열쇠를 **다 가진다**(못 박음이 빠지면 UNPINNED로 조용히 넘어가는 구멍을 막음) | 확인 ② |

### 확인 ② — 못 박은 뒤 (메인 → verifier)

같은 `check.ps1 -Turn rules -Budget 450`. 기대: 요약 OK, `story golden SAME`(storygold · storygold100), T583 · T585 · T626 · T639 · T640 OK, `<LogDir>\<묶음>\storygold100.log`(확인 ①과 같은 길 — `verify-out.log`가 아니다)의 새 walkpin 줄이 모두 `SAME`이거나, 지금 값이 `-`이고 못 박음이 −1인 줄은 `INFO`(`_pin_row` 1221행의 동작) — UNPINNED 0 · OVER 0, 로그에 `walkslotsum,always,` · `walkslotsum,door,` · `walkslotneed,` · `walkfrontonly,` · `walkclientneed,`가 있다, `walkslot,` 줄의 출처에 `tail` 0(T623과 맞음).

### C1 커밋 · C2 문서 (메인)

| 커밋 | 내용 |
|---|---|
| C0 | 이 계획 파일(검토 통과 뒤) |
| C1 | 코드 · 테스트 · 못 박음 한 커밋(`story_walk.gd` · `story_walk_main.gd` · `run_story_walk.ps1` · `twin_alarm_tests.gd`) — door 값과 접은 값을 같은 커밋에(로드맵 6절 아래 줄). 확인 ② OK 뒤 |
| C2 | 보고서 `docs/reports/R14a-slot-map.md` · `docs/DECISIONS.md` 5568~5572 · BACKLOG(R13k2-6 닫음 + 찍기 두 장의 `end_detail` 한 줄 — D6) · `docs/PROGRESS.md` 끝 · `docs/HANDOFF.md`(규칙 갈래 문단 + 스토리 알림 블록에 한 줄) |

## 보고서에 실을 것 (확인 ②의 `<LogDir>\<묶음>\storygold100.log`의 줄을 옮긴다 — 손셈 금지)

1. **지도 표** — 손마다 지도의 줄기: 날(자리 · 출처) · 1-30 수 · 날 목록에 선 날 수 · 의뢰인(`walkslot` · `walkslotsum`). 로드맵 완료 기준 ①.
2. **단골의 1~19일 마지막 출현 날 표**(권고 ②) — 고정 넷 + 셋 이상 줄기, always · door 두 칸: 마지막 날 · 20~30일 첫 놓을 날 · 놓을 수 있는 수. `gap_back_min`이 무엇을 세는지 한 줄(D3 — 셈 줄만, 날 목록 전체 아님).
3. **못 박은 값** — always · door × 1-30 · 20-30의 `repeat_max` · `repeated` · `gap_min`(+ 20-30 `gap_back_min`). 1-30 always가 7 · 10 · 1에서 바뀌었으면 바뀐 값과 접힌 사본. 로드맵 ②.
4. **새 판 수 어림** — `walkslotneed` 세 창(20-30 = R14d, 1-19 = R14e, 1-30 = R14e의 잣대 전체)의 아래 · 위 한계와 뒤에만 선 판 수, `walkfrontonly`(door). 위 한계의 탐욕 짝짓기는 20-30 창에서는 가장 적은 판 수를 내지만, 14일 넘게 걸친 1-19 · 1-30 창에서는 조금 넉넉하게 나올 수 있다(1 · 8 · 10 · 15일 → 탐욕 3판, 1-10 · 8-15로 짝지으면 2판) — R14e가 그 값을 판 수로 쓸 때 이 줄을 본다(design 2회차 권고). **R14b · c의 판 수는 위 한계로 읽는다**(RD1 — 아래 한계는 어긴 자리가 이레 이상 떨어진 다른 날에 고르게 놓였을 때만 닿는다). 로드맵 ⑤.
5. **단골 의뢰인 표** — `walkclient` 줄(의뢰인 · 줄기 · 본 조건 종류 · 앞 셋 수 · 날 목록 수)과 `walkclientneed`(R14b · c ⑤의 b · c 합의 어림). 로드맵 D1 · R14b ⑤의 입력. 지금 값으로 "단골 넷"이 어긋남(위 "지금의 값")을 한 줄 — R14b planner가 ⑤를 D5의 의뢰인 목록으로 읽기를 권함. `walkclient`의 종류는 `kind`만 본다 — 종류가 달라도 손맛이 비슷한 쌍(덧조건이 같고 본 조건만 다름 · 대상 부위만 다른 지정 부위끼리)은 R14b가 따로 본다(design 권고 ②).
6. R13k2-6: 찍기용 상태(D6의 코드 근거 한 줄), 실제 화면 고침 없음.
7. 골든 · 이벤트 골든 그대로(③): `story golden SAME` 둘, 게임 코드 0줄이라 이벤트 골든은 고를 것 없음.

## 스토리 갈래에 알릴 것 (HANDOFF 스토리 알림 블록 — 메인)

"R14a(규칙 갈래): 공용 걷기 도구 `tests/story_walk.gd` · `story_walk_main.gd` · `run_story_walk.ps1`을 고쳤다 — 반복 셈이 기억 · 문 자리 사본(`story_tables.gd`의 `RECALL_COPIES` · `DOOR_SLOTS` — 읽기만, 표는 그대로)을 S0으로 접어 세고, door 손(맞붙은 셋)에도 걸리고, 20-30 창과 지도 줄(`walkslot*` · `walkclient*`)이 더해졌다. 그 나무에는 아직 R13a의 `MIX_PINS`가 없으니 합칠 때 R13 블록과 함께 들어간다(열쇠 꼴 부딪침 없음 — door는 `door|<창>|<잣대>`를 덧붙일 뿐). 합친 뒤 31-90 · 91-225 창의 walkrepeat INFO 값이 접기로 달라 보일 수 있다(31일 뒤에 `*_pre_mask` 같은 문 자리 사본이 선다). 걷기 골든 · 이벤트 골든은 그대로."

## 위험

- **W1 door 값이 크게 나옴** — door는 앞을 돌려보내고 뒤의 단골과 맞붙을 수 있어 `repeat_max`가 always보다 클 수 있다. R14a는 그 값을 래칫으로 박을 뿐이고, R14d가 20-30을 다시 깔 때 두 손을 같이 맞춘다. 값이 터무니없으면(예: 한 판 15번) 보고서 4번에 적고 R14d 작업 0의 입력으로.
- **W2 T583 기대를 고치다 약하게 만듦** — 덧붙임만 허락(C1-4 완료 확인: 지운 줄은 숫자 두 줄뿐). 
- **W3 새 머리말이 로그에서 빠짐** — `run_story_walk.ps1` 78행을 잊으면 단위 시험은 통과하고 로그엔 없다. 확인 ②가 로그에서 머리말을 찾는다.
- **W4 어림이 뒤 계획을 묶음** — D4의 탐욕 셈은 "있는 판을 옮기지 않을 때"의 어림이다. 뒤에만 선 판을 앞으로 당기면 새 판이 덜 든다. R14b · c는 이 수를 상한이 아니라 출발점으로 읽고, R14d가 실제 깔기로 다시 센다.
- **W5 판 R18의 답** — 1-19 · 1-30 어림은 R18의 답이 1~19일을 바꾸면 다시 센다(R14e 작업 0이 지도 줄을 다시 돌린다). R14a는 날을 안 바꾸니 판 R18의 "꼭 볼 날"에 닿지 않는다.
- **W6 확인이 메모리로 꺼짐**(R13m-3) — `summary.txt`가 없으면 같은 명령을 다시. 두 바퀴(확인 ① · ②)가 같은 묶음이라 둘째는 `story_walk.gd`의 못 박음 줄만 바뀌어도 storygold100을 다시 돈다(몇 분).

## 사용자 결정 필요

없음. (판 R15 · R16 · R18은 열린 채 — 로드맵 그대로.)

## 검토

- **1회차(v1, 2026-12-29)**: design REVISE RD1(새 판 어림 ⌈어긴 자리 / 2⌉이 20-30 창에서 낙관적 — 짝짓기 셈을) / tech REVISE T1(walkpin · 지도 줄은 `verify-out.log`가 아니라 `<LogDir>\<묶음>\storygold100.log`에 있다). D1(door = 맞붙은 셋) · D2(기억 사본 접기) · D5(단골 넓히기)는 design이 맞다고 봄. 차단 둘이라 메인이 v1.1로.
- **구현 뒤 바로잡음(2026-12-29)**: C1-5 T640 ②의 "마지막 25 이상 → `-`, 0"은 정의상 나올 수 없다(1~19일의 마지막 날은 많아야 19 → 첫 놓을 날은 많아야 26) — 시험은 나올 수 있는 세 경우만 본다(보고서 3번). `walk`의 `built_clients` · `built_meta`는 30일차까지만 짓는다(`SLOT_LAST_DAY`).
- **2회차(v1.1, 2026-12-29)**: design APPROVE(RD1 풀림 — 예 셋을 손으로 세어 맞음) / tech APPROVE(T1 풀림 · 짝짓기 정의와 `walkfrontonly`가 `rows`만으로 섬 · `walkslotneed`를 읽는 다른 곳 없음). 2회차 권고 둘은 반영함(보고서 4번의 1-19 · 1-30 넉넉함 줄 · `walkfrontonly`의 셈 단위).

## 보고서 · HANDOFF 요지

- 보고서 1번: 위 "C1 커밋"의 네 파일, 2번: 확인 ① · ②의 요약과 로그에서 옮긴 지도 표, 3번: 설계와 다른 것(없으면 없음 — door = 맞붙은 셋은 D1), 4번: 없음, 5번: 다음은 R14b(새 판 ㄱ — 지도의 단골 의뢰인 목록 · 새 판 어림을 받음).
- HANDOFF 규칙 갈래 문단: "R14a 끝(가지 `R14a-slot-map`, C1 `<해시>`), 다음은 R14b — 같은 번호라 `/clear` 없음(컨텍스트 200k 이상이면 끊음). 가지는 R14a 끝 위로 `R14b-…`."
