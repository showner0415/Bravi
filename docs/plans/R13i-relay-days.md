# R13i — 1~30일 다시 깔기

- 계획 번호: R13i (규칙 갈래 여섯째 묶음 「의뢰 재미」, 로드맵 `docs/plans/R13-commission-play-roadmap.md` 6절 R13i 줄)
- 버전: **v3** (2026-12-22) — C2 실행 중 6절 손셈이 여러 칸 틀려 고친 날이 W1 한도(여섯)를 넘음 → 사용자 결정 "planner가 표를 다시 짬". 검토 3회차를 한 번 더 받는다. 바뀐 것:
  - 6절 표: "새 목록"을 작업 나무의 실측 목록(check · 걷기 always 문 통과)으로, "앞 셋 새"를 실측 always 앞 셋으로. v2와 다른 날 4 · 9 · 15 · 19 · 22 · 23 · 25 · 27 + **28일차 새로 고침**(`mh` · `ms` 맞바꿈 — door의 `same_kind`). "새 표의 셈"을 실측 값으로(평범 28 → 29/90, 끌어내기 15 → 13날, `lo` · `fbu` 되풀이 7). 판단 다섯 절(새).
  - D5: 1b(실제 끼우기 규칙 — `_place`는 둘째를 차지하고 밀린 판을 넷째로, "한 칸씩 밀기"가 아님) · 7(가)(나)의 폭(앞 셋이 바뀌어도 됨 · 끼우기 허용).
  - D9: 바닥 길 수를 실측으로(19일차는 `ms`가 빠지고 문 없는 이야기 `draper_silk`로 넷, `ines.hat_taken`은 16일차부터).
  - 위험 W1: 날 수 한도를 없애고 실측으로 닫음 + 멈출 조건 여덟. W7(새 — 문이 안 보는 손의 곁 이야기 날 앞 셋). "다음 덧계획" R13m 줄에 물음 둘.
  - C2: #1 파일 수 25 → 26 · #1b(28일차) 새 · #6에 실행 중 받아들인 시험 고침 넷(T158 · T195 ① · T238 · T627) · #9 기대 값 · #10 `RECALL_ACCEPTED`(#6에서 따로 뺌) · 진행 상태 · C2 확인의 시험 목록에 T158 · T195 · T238.
  - 따라 바뀐 숫자: 목표 1 · D2 표의 몫 28/90 → 29/90. D8 (아) 첫째 줄의 4일차 손셈은 실행 값이 대신함(한 줄).
  - 검토 대응: "v3" 절(새).
- v2 (2026-12-22) — 검토 1회차(design REVISE D1 · D2, tech REVISE T1~T6) 반영. 차단마다 고친 자리:
  - D1: D3 첫 항(돌려보냄 = 첫 흐린 카드 `waiting_guests()[reachable_waiting()]`가 평범하지 않을 때) · C1 #2 · 시험 T626 ② (a)~(d).
  - D2: 목표 1 · 9(새) · D2 표의 `same_kind` 줄 · D5 2(같은 본 조건 둘 없음 · door의 넷째 칸) · 6절 표 10 · 11 · 13 · 14 · 27 · 28 · 29일차와 "새 표의 셈" · C1 #3 `same_kind` · T626 ③ 반증.
  - T1: C1 #8(`TestChunks` 샤드) · C1 확인(Full · `PARTIAL`이면 다시).
  - T2: D8 첫 항 · C2 #6(`[어김 ⑤]`을 31일 뒤 머리 날로, `[어김 ⑥]` 그대로).
  - T3: D8 (아) 네 줄의 손셈 · C2 #6 — 둘째 줄은 (나) `_meet(fifth, 2)`.
  - T4: D3 "door를 만드는 자리" · C1 #2 · #4.
  - T5: C1 #3(`board_meta`의 `lazy_a` · `lazy_b`, 새 preload 없음).
  - T6: (나) — C1 #7 · C1 확인(첫 check는 T623 ② FAIL 하나, 값은 요약의 FAIL 줄) · `walkrelay` 줄은 로그 경로.
  - 차단 밖: tech 비차단 다섯(T622 ⑨ · T586 `"placed"` · `-Old14` 문장 · 작업 0 7 넓힘 · `load_steps`)과 design 비차단 둘(`mh` 늘리지 않음 · W6을 R13i2 할 일로 굳힘)을 받음. 표를 다시 셈하다 v1의 어김 셋을 더 고침(10일차 `washer_hand · usurer_hand` 같은 틀 이웃, 11 · 14일차 `porter_splash · throw_bet` 같은 틀 이웃 — T192 ⑥ · T598) — "검토 대응" 절.
- 단계: 6단계 끝 뒤의 규칙 갈래 — 단계를 넘지 않는다(1~30일 목록과 걷기 도구만).
- 나무 · 가지: `C:\godot\bravi-r02b` · `R13i-relay-days`(바탕 `9030411` — R13h 끝, `-Full` OK `k1-5f1b196`). 스토리 나무 `C:\godot\bravi`(`story-120`)는 읽기만.
- 번호: 결정 **5479~5487**, 시험 **T623~T627**. 새 판 번호 없음(판 R18의 재료만).
- **나눔**: R13i(이 파일) = 있는 판으로 2~30일 목록을 다시 깔고, 새 머리 날 16 · 20 · 28, 걷기의 "문밖" 길, 창을 인자로 받는 T줄, 래칫 조이기, 골든. **R13i2**(다음 덧계획) = 새 판 둘(쉬운 무장 해제 · 쉬운 관중 앞에서 — 새 의뢰인, 3일차 · 9 또는 12일차)과 그 판이 들어갈 자리, 무장 해제 · 관중 앞에서 바닥을 실패로 올림. 금: "새 판을 짓느냐"(글 · 그림 · 봇 · T490 줄) — 이 파일은 새 판 0.

## 근거

- 로드맵 E10(295~301): 평범한 판의 뜻 · 하루 앞 셋에 평범한 판 하나까지 · 몫 25% 안팎 · 종류의 바닥 · 같은 판 간격 이레 · 30일 창에 둘까지 · 이네스의 같은 사연 둘까지 · 앞 셋을 두 길로 셈 · 꼬리를 안 건드리고 16 · 20 · 28일차 새 머리 날 · T줄은 창을 인자로(1~30 실패, 31일 뒤 INFO). 값은 임시이고 planner에게 맡겨짐.
- 로드맵 E4: 1~30일 하루 앞 셋에 게으른 손 만점 하나까지(R13k 앞에 되는 만큼, 못 되는 날은 세어 보고).
- 넘겨받은 것: BACKLOG R13b-1(1110) · R13g-1~3(1132~1134), R13g 계획 "넘기는 것"(R13i 줄 · W6 T598 자리 규칙 300행), R13h 계획 256~258(낌새 · 꼬리 사본 · 문밖 길은 `DayState.waiting_guests()` · `reachable_waiting()`), R13a 래칫(`tests/story_walk.gd` 952 `MIX_PINS`, `tests/twin_alarm_tests.gd` `LAZY_A_PERFECT` · `LAZY_B_PERFECT`, `tests/regulars_tests.gd` 61 `RECALL_ACCEPTED`).
- 사용자 범위 답(결정 5400~5403)은 닫힌 그대로.

## 목표와 범위

이 계획이 끝나면 다음이 확인된다(늘 해내는 손 = always, 1~30일 창).

1. 2~30일 날마다 앞 셋에 평범한 판이 **하나 이하**(1일차는 그대로 — 둘). 1~30일 평범한 판 몫 **29/90 ≈ 32%**(v3 실측 — v2 손셈 28. 지금 R13a 잰 값 약 51%).
2. 게으른 손 대본 A · B 각각 앞 셋에 만점 판 **하나 이하** — 못 되는 날 **둘**(1 · 12일차, D2).
3. 종류의 바닥: 앞 셋에 져 주기 · 버티기 · 대련 각 둘 이상, 편 고르기 하나 이상(실패). 무장 해제 · 관중 앞에서(12일차까지 첫 번)는 INFO — R13i2가 실패로 올린다.
4. 한 판의 30일 창 최대 **7번**(지금 12), 되풀이되는 판 **9**(지금 12) — `MIX_PINS`를 이 값으로 조인다. E10의 "둘까지 · 간격 이레"는 있는 판으로 못 닿아 INFO로 수를 낸다(D2).
5. 문밖을 보고 평범한 단골을 돌려보내는 둘째 길(`door` — 첫 흐린 카드가 평범하지 않으면 지금의 평범한 단골을 돌려보냄, D3)도 같은 문(T625)을 지난다.
6. 1일차 셋을 다 맡은 바닥 길에서 2~30일 목록이 **넷 이상**(R13g-3의 "정확히 셋인 날" 아홉 → 0, T627).
7. `RECALL_ACCEPTED` 여덟 줄이 비거나(닿을 수 없는 6일차 줄만 남을 수 있음 — 까닭을 표에), 새 줄 0.
8. 31~98일의 날 파일 자리(꼬리 포함)는 한 칸도 안 바뀐다(T623 ②).
9. 2~30일 날마다 앞 셋에 **같은 본 조건 종류가 둘 서지 않는다**(져 주기 · 버티기 · 대련 · 끌어내기 · 편 · 차례 · 관중 앞에서 · 무장 해제. 첫 피 · 지정 부위는 스침도 · 덧조건으로 갈리면 허용) — always · door 둘 다 0날, 예외 날 없음(`same_kind`, 판 R18의 물음 "하루 셋이 서로 다른 싸움이었나").

**범위 밖**: 새 판 · 새 글(낌새 두 줄 빼고) · 판의 값(가산 · 첫 닿음 — R13k) · 편 고르기 판(R13j) · 31일 뒤 목록(뼈대 세션) · `data/tales/`의 `from_day`(이야기 머리는 제 날 그대로).

## 설계 결정

### D1 — 평범한 판의 셈에서 짝 판을 뺀다 (5479)

`tests/story_walk.gd`의 `board_meta`가 `plain`을 정할 때 `partner != null`이면 평범하지 않다. 까닭: 편 고르기는 제 종류(E10의 "편 고르기 하나 이상" 바닥)이고, 짝 판을 평범한 판으로 세면 6일차(`pair_hatter` · `dun_master`)가 늘 둘이 된다. T585에 한 줄(T626 ①). 되돌리기 쉬움(조건 한 줄).

### D2 — R13i의 값(임시, 판 R18이 거름) (5480)

| 잣대 | 1~30일(실패) | E10 목표 | 31일 뒤 |
|---|---|---|---|
| 앞 셋의 평범한 판 | 2~30일 날마다 ≤1 | 같음 | INFO |
| 게으른 손 만점(대본마다) | 날마다 ≤1, 예외 `LAZY_EXEMPT` = {1: 1일차 그대로, 12: `boar_drive` · `dance_beat`가 둘 다 12일차 이야기 머리 — R13k} | 같음 | INFO |
| 종류의 바닥 | 져 주기 · 버티기 · 대련 ≥2, 편 고르기 ≥1 | 목표 3 | INFO |
| 같은 본 조건 둘인 날(`same_kind`) | 0날(예외 날 없음) — 열쇠는 아래 | 판 R18 "서로 다른 싸움" | INFO |
| 무장 해제 · 관중 앞에서 | INFO(지금 0 · 21일차 하나) | ≥1, 12일차까지 | INFO |
| 몫 | INFO(29/90 — v3 실측) | 25% 안팎 | INFO |
| 같은 판 | `MIX_PINS` 래칫(최대 7 · 되풀이 9 · 간격 1) | 둘까지 · 이레 | INFO |

`same_kind`의 열쇠(판마다, `board_meta`로): 짝 판은 `PAIR`, 첫 조건이 첫 피 · 지정 부위가 아니면 `kind`(져 주기 · 버티기 · 대련 · 끌어내기 · 차례 · 관중 앞에서 · 무장 해제), 첫 피 · 지정 부위는 `kind:plain:mods`(스침도 판은 plain false · mods 0, 덧조건 판은 mods ≥1이라 서로 갈린다). 한 날 앞 셋에 같은 열쇠가 둘 이상이면 그 날을 센다.

까닭: 2~30일 앞 셋 87칸 가운데 이야기 · 장의 머리가 39칸이고, 나머지 48칸을 채울 평범하지 않은 단골 판은 여섯(`throw_bet` · `legs_only` · `milliner_hold` · `bet_head` · `master_sweep` · `porter_splash`)뿐이다 — 15일 뒤에는 져 주기를 앞 셋에 못 두고(T409 ⑥), 2주차는 `legs_only`를 기준 다섯에 못 둔다(T192 ⑤). 한 판 둘까지는 새 판이 열 넘게 있어야 닿는다(R13i2 · R13j · 뼈대). 되돌리기 쉬움(상수 표).

### D3 — 걷기의 둘째 길 `door` (5481)

- 손 이름 `door`. always와 같되, 카운터에서 지금 손님이 **평범한 단골 판**이고 **첫 흐린 카드** `waiting_guests()[reachable_waiting()]`가 있고 그 판이 평범하지 않으면(`board_meta.plain == false`) 돌려보낸다. 그 밖은 맡아 해낸다. 까닭(D1 검토): `reachable_waiting()`은 지금 손님과 그 뒤를 다 맡을 때 만나는 문밖 손님 수라 그 안의 손님은 흐리지 않은 카드이고 돌려보내지 않아도 만난다 — 돌려보냈을 때 새로 닿는 손님은 첫 흐린 카드 하나뿐이다. 그래서 마지막 결투(닿음 0)에서도 흐린 칸이 평범하지 않으면 돌려보내고(R13h가 보여 주려던 고름), 이미 만날 손님을 핑계로 돌려보내지 않는다. 흐린 칸이 없으면(문밖 손님 수 ≤ 닿음) 맡는다.
- "평범한 단골 판" = `board_meta.plain` 이고, 이야기 · 장의 판(`TaleLine.find(schedule.tales, c) != null`) · 1일차 판과 그 사본(줄기 `first_blood` · `feather_cut` · `throw_match` · `first_blood_again` · `feather_cut_again`) · 이네스의 판(줄기가 `ines_` · `sister_hat`로 시작)이 **아닌** 판. 줄기 목록은 `story_walk.gd`의 지역 상수 `DOOR_KEEP_STEMS` · `DOOR_KEEP_PREFIXES`로 둔다(시험 파일을 preload하지 않는다). 이야기를 돌려보내면 닫혀 플래그 길이 갈리고, 이네스의 판은 돌려보냄이 사다리를 바꾸기 때문. 1~30일에서 실제로 걸리는 판은 `first_blood_usurer` · `usurer_hand` · `draper_apron` · `draper_apron_s1_kept`(모두 `sets_flags` 없음 — 돌려보내도 플래그 길이 always와 같다).
- 셈: 그 손이 실제로 맞붙은 셋이 "앞 셋". always와 같은 잣대(`same_kind` 포함)로 T625.
- **door를 만드는 자리**(T4): ① `_fight`(story_walk.gd 228~236행)의 `hand == "always" or hand == "declinekey"`에 `door`를 더해 `WIN_SCORE`. ② `_play`(278행~)의 카운터 갈래에서 `hand == "door"`이고 `tale == null`이면 `door_declines(listed, day.waiting_guests(), day.reachable_waiting(), schedule)`로 돌려보냄을 정한다 — 이야기(`tale != null`)는 always처럼 맡는다(`_declines_now`는 그대로). ③ `_play`가 맡을 때마다 `book["fought_meta"]`에 `board_meta(listed)`를 더하고, `walk()`가 `row["fought_meta"]`로 옮긴다(`front_meta`는 그대로). `relay_lines`는 손이 `door`면 `fought_meta`를, 아니면 `front_meta`를 읽는다. ④ `door`는 `SCORE_HANDS`에 넣지 않는다(기본 손 목록 · storylong이 안 바뀜). ⑤ `install_hand`는 **다시 부르지 않는다** — always가 이미 깐 WalkScore가 그대로이고 door의 점수는 ①이 정한다.
- 돌리는 자리: 새 check 단계를 만들지 않는다. `tests/story_walk_main.gd` 284행 T584 문과 같은 조건(always · base · 실제 일정 · 30일 이상)에서, always 걷기 뒤 **같은 과정 안에서** `Walk.walk("door", 30, errs)`로 30일 따로 걷고 그 줄은 `walkrelay,door,1-30,…`로만 찍는다(골든 줄 0 — 골든 쓰기 · 견줌이 끝난 뒤라 `story_walk_*.txt`의 줄 수가 그대로. storygold100 · storygold500 둘 다에서 돈다). 걷기 상태가 손 사이에 남아 다시 걷기가 안 되면 멈추고 메인에게(planner가 새 단계 길로 고침).
- 잣대 밖 INFO(실패 아님): door가 평범한 단골 대신 맞붙는 첫 흐린 카드 때문에 door의 앞 셋에 같은 상대 둘이 서는 날이 있다(손셈 — 3일차 `close_baker` · `legs_only`(02 둘), 10일차 `washer_hand` · `throw_bet`(01 둘), 11일차 `porter_splash` · `legs_only`, 13일차 `porter_splash` · `master_sweep`(02 둘)). D5 2의 "브루노 둘 없음"은 always의 앞 셋 규칙이고 door에는 걸지 않는다 — 판 R18이 거른다.

### D4 — 이네스의 `throw_match`는 1 · 3일차만 (5482)

E10 "1일차 + 돌려보낸 손의 한 번". 3일차를 고른 까닭: 2가(7~9) · 2나(4~7)의 사다리 창 앞이고, 3일차 목록에서 `throw_match`가 앞 셋 안(셋째)이라 돌려보낸 손이 꼭 만난다. `THROW_DAYS` = [1, 3]. 맡은 손은 지금대로 `ines_fair` · `ines_topple*` · `sister_hat*`로 넘어간다(그 날들은 그대로).

### D5 — 목록을 까는 규칙 (5483)

각 날 파일의 차례는 아래 규칙으로 정했다. 6절 표는 **실측으로 시험과 걷기의 문을 지난 목록**이다(v3 — 손셈은 참값이 아니다). 표가 시험에 걸리면 7의 (가) → (나) 차례로 고치고, 멈출 때는 W1.

1. 이야기 머리는 제 날 앞자리 그대로(장 열쇠 · 곁 이야기는 `TaleLine`이 넣는다).
1b. **끼우기 규칙**(v3 — `scripts/economy/tale_line.gd`의 `build` 238~270 · `_place` 575~630 · `_put_key_head` 482~495. 목록을 손으로 셀 때 이대로 센다):
   - 다시 오는 이야기 · 곁 이야기(마감 날 아님): 플래그로 거른 줄의 1..duels−1 자리(둘째 · 셋째) 가운데 첫 **지키지 않는 자리**(아직 안 끝난 이야기 판이 아닌 자리 — 보통 둘째)를 **차지**하고, 거기 있던 판은 `min(duels, 줄 길이)` 자리(**넷째**)로 간다. 셋째 판은 셋째에 그대로 — "뒤 판이 한 칸씩 밀린다"가 아니다. 둘째 · 셋째가 다 지키는 자리면 그날은 못 끼운다. 그 이야기가 이미 앞 셋 안이면 그대로.
   - 마감 날 이야기: 둘째를 차지(밀린 판은 넷째로). 둘째가 지키는 자리면 머리에 선다(이때는 모두 한 칸 뒤로).
   - 같은 의뢰인의 되풀이 판은 줄에서 빠진다(그 판이 첫째거나 지키는 자리면 이야기가 기다린다).
   - 장의 열쇠 첫날(`_put_key_head`): 열쇠가 머리(머리가 마감 이야기면 둘째)에 **끼워지고**(나머지는 한 칸씩 뒤로) 같은 의뢰인의 판은 빠지며, 그날 다시 온 이야기의 몫은 0(마감 날은 그대로).
   - 그래서 곁 이야기가 끼는 날(22 · 23 · 27일차)에는 거른 줄의 **둘째에 넷째로 밀려도 되는 판**을, 셋째에 앞 셋에 남길 판을 둔다(22 `uh` · 23 `da*` · 27 `bh`가 넷째로 감).
2. always의 앞 셋 = 머리 + 6절 표의 단골. 앞 셋에 평범한 판 하나까지, 2주차에 `legs_only`는 8일차만, 15일 뒤 져 주기 없음, 15일 뒤 앞 셋의 상대가 모두 다름, **한 날 앞 셋에 브루노(02) 둘 없음**, **한 날 앞 셋에 같은 본 조건 종류 둘 없음**(D2 `same_kind`의 열쇠). door 길도 지킨다: 앞 셋에 평범한 단골(`first_blood_usurer` · `usurer_hand` · `draper_apron*`)이 서는 날은 always가 거른 목록의 넷째(첫 흐린 카드)가 평범하거나, 평범하지 않으면 그 열쇠가 앞 셋의 남는 둘과 달라야 한다(6절 표의 "door" 줄이 손셈).
2b. 앞 셋과 그 뒤의 이웃: 8일차부터 거른 목록에서 같은 틀(첫 조건 클래스, 지정 부위는 부위까지 — `regulars_tests._class_key`)이 이웃하지 않는다(T192 ⑥ · T598). 이 갈래의 같은 틀: 져 주기 `throw_bet` · `porter_splash`, 끌어내기 `master_sweep` · `bet_head` · `customs_boots`, 손(부위 4) `usurer_hand` · `washer_hand` · `noble_ledger`.
3. 같은 의뢰인 한 목록에 하나(클라라의 `milliner_hold` 날에는 `feather_cut` 묶음을, 에밀리오의 `draper_*` 날에는 `first_blood` 묶음을, 가스파로의 `bet_head` · 그의 이야기 날에는 `throw_bet`을 뺀다).
4. 8일차부터 첫 피 판 둘이 이웃하지 않게 — 첫 피 묶음 사이에 늘 서는 첫 피 아닌 단골(`throw_bet` · `legs_only` · `master_sweep` · `porter_splash` · `bet_head` · `milliner_hold`) 하나를 끼운다.
5. 사본은 S0 바로 뒤(T598): `first_blood, first_blood_again` · `feather_cut, feather_cut_again` · `sister_hat, sister_hat_topple, sister_hat_fair` · `ines_topple, ines_topple_proud`. 사다리 닻(4 · 5 · 6 · 7 · 8 · 9일차) 바로 뒤 `ines_fair` · `ines_topple` 차례 그대로.
6. 1주차 · 2주차의 기준 다섯(빈 플래그로 거른 앞 다섯)에 스침도 보는 판은 2 · 5일차 · 8일차(+10일차 `washer_done`)만 — `legs_only`는 앞 셋 밖의 날에 1일차 판(always에게는 걸러짐)들 뒤에 둔다.
7. (가) **차례 바꿈** — 시험이 어느 날 · 어느 플래그 길에서 걸리면 그날 목록 안의 차례를 바꾼다. always 앞 셋 뒤를 먼저 본다. 앞 셋이 바뀌어도 되나(v3 — 15 · 22 · 23일차) 바뀐 앞 셋이 2 · 2b를 지켜야 하고 6절 "앞 셋 새"를 실측(`walkday3d`)으로 고친다. (나) **빼기 · 바꾸기 · 끼우기** — 그래도 걸리면 그날 목록의 단골 판 하나를 빼거나, 규칙 3 · 4를 지키는 다른 단골로 바꾸거나, 같은 틀 이웃을 가르려 1~30일에 이미 서는 단골 하나를 끼운다(9일차 `lo`) — 바닥 길 넷(T627)을 지킬 때만. 고친 날 · 걸린 시험 · 고침은 보고서 3번에. 날 수는 세지 않는다 — 멈출 조건은 W1.

### D6 — 새 머리 날 16 · 20 · 28 (5484)

`data/days/day_16.tres` · `day_20.tres` · `day_28.tres`를 새로 만들고 `data/day_schedule.tres`의 `days` 16 · 20 · 28째(0부터 15 · 19 · 27) 칸만 그 파일로 바꾼다. 꼬리 `tail_2` · `tail_6` · `tail_7`은 파일도 31일 뒤 자리도 그대로(E10). 기본 손님 5, 이야기 · 장 열쇠는 넣지 않는다(20일차 `hearing_anselmo`는 장이 앞에 넣는다). 꼬리에 있던 S1 사본(`*_s1_*`)은 1~30일에서 빠진다 — 그 사본들의 `done_from_day`가 31 뒤(`draper_apron`의 19만 예외 — 그 사본은 21 · 23 · 25 · 28 · 29 · 30일차 머리 날에 있음)라 1~30일에는 서지 않던 것들이다.

### D7 — 새 판 둘의 자리 (5485, R13b-1)

- `master_sweep`(아고스티노 × 브루노, 끌어내기 둘): 첫 목록 **6일차**(바닥 길의 넷째 손님 — always의 앞 셋에는 9일차부터). 4일차 `spar`로 아고스티노가 먼저 나온 뒤.
- `porter_splash`(토마소 × 브루노, 져 주기): 첫 목록 **9일차**(always의 앞 셋에는 11일차). **플래그 문은 달지 않는다**(R13b-1의 물음 "tomaso_helped 뒤로"의 답): 2일차 `first_blood_poor`를 돌려보낸 손에게 토마소가 5일차에 다시 서므로(뜸 3) 그 앞에 두면 한 목록에 토마소가 둘이 된다 — 9일차는 그 뒤라 문 없이 겹치지 않는다. 데이터 줄 0(낌새 한 줄 빼고).
- 둘 다 낌새 한 줄(R13h 넘김 — T621): `master_sweep` "목검을 어깨에 메고 혀를 찬다"(16자) · `porter_splash` "흙 묻은 짐 끈을 만지작거린다"(16자). D4 규칙(8~20자 · 끝 "다" · 따옴표 · 숫자 없음 · 금지 낱말 0) 손셈으로 맞춤. `client_name =` 줄 바로 아래.
- 봇: R13b가 브루노 단 7에서 60/60 · 45.5초 / 60/60 · 39.6초. 1~30일(두 판이 앞 셋에 서는 날 9 · 11 · 13 · 14 · 18 · 21 · 24 · 27일차 포함)의 브루노 단이 7 이하면(작업 0) 더 낮은 단이라 다시 재지 않는다.

### D8 — 시험의 바뀐 자리 (5486)

- T409 ⑤(머리 날 파일 = 머리 + 꼬리 − 머리 의뢰인)는 **31~98일만** 본다 — 1~30일은 E10이 다시 깔았다. 그 시험의 반증 `[어김 ⑤]`(week2_frame_tests.gd 1704~1710 — 30일차 목록의 1 · 2번째를 바꾼 가짜)은 ⑤가 30일차를 안 보면 못 잡으니, 바꿀 날을 **31일 뒤의 첫 머리 날**(꼬리 파일이 아닌 날 — 예: 31일차 `day_31`)로 옮긴다. 맞는 날인지 보는 법: `schedule.day_for(n).resource_path`가 `tails[(n - 15) % 7].resource_path`와 다르고 목록이 셋 이상이며 1 · 2번째 판이 다름. 변수 이름 `day_30`도 그 날로. `[어김 ⑥]`(17일차 — 1712~1715)은 ⑥이 15일부터 그대로라 바꾸지 않는다.
- T598 자리 단언(`regulars_tests.gd` 341행): 사본이 서도 되는 파일 = 1~30일 자리의 파일 **∪ 31일 뒤에만 쓰이는 꼬리 `tail_2` · `tail_6` · `tail_7`**(R13g D11이 받아들인 31일 뒤 사본 — 뼈대 몫). 상수 `RECALL_TAIL_OK`로, 주석 한 줄(5486 · R13g D11).
- T586 ②: `R13B_BOARDS`의 `master_sweep` · `porter_splash` "new" → 셋째 종류 **`"placed"`**(R13b-1). 지금 `else` 갈래(twin_alarm_tests.gd 189~192행)는 `TargetPartCondition` · `graze_penalty 10`을 단언해 끌어내기 · 져 주기 판이 못 지나므로, `"placed"`는 ① 그대로 · ② 뒤집음(`reach_stems.has` — 일정에 닿음) · ③ 그대로(연습 목록에 있음)만 보고 ④의 부위 단언은 하지 않는다. `"graze"`(guild_hat)는 그대로. 뜻 줄(26행 주석)도 "placed = 날에 깐 새 판(R13i)"으로.
- 글자로 박힌 기대(6절 표가 값): T157 `WEEK`(1~7일 목록), T192 ② `WEEK2`(8~14일 — v2의 10 · 11 · 13 · 14일차 목록), T193 ② 8일차 앞 셋 `[spice_armband, 편, throw_bet]`, `THROW_DAYS` = [1, 3], `HAT_DAYS` = [15, 20, 22, 24, 27, 28, 29], 주(week) ④의 `first_blood_poor` 날이 [2, 4, 5, 7]이면 기대를 맞춤.
- **`tale_tests.gd` (아) 네 줄의 손셈**(`_real_morning` = 실제 일정. 거름: `fair` · `tp` · `tpp`는 이네스 플래그를 요구해 빠지고, `fc2` · `fb2`는 `clara.feather_taken` · `emilio.first_taken`을 요구해 빠짐. 이야기 끼움: 이 네 아침에는 후보 0 — 끝 플래그 없는 이야기는 첫날 · 못 만남 표시 · 기다림 표시가 있을 때만 후보이고, `first_blood_poor`는 앞 duels자리 안이거나 기다리는 중):
  - 첫째 줄 — 1728행을 **4일차**로(`_real_morning(4, waiting_flags)`, 주석 "2일차에 토마소를 돌려보낸 4일차 — 3일차 목록에는 토마소가 없어 4일차에서 봄"). `day_04` = `spar fair tb poor fc fc2 fb fb2 fbu lo` → `poor`는 다시 올 날 5 > 4라 `TaleLine.base_for`가 뺌 → 기대 앞 다섯 `[spar, throw_bet, feather_cut, first_blood, first_blood_usurer]`, "줄에 first_blood_poor 없음" 단언 그대로(변수 이름 `third`도 `fourth`로). **v3**: 4일차 목록이 `spar fair fc fc2 fb fb2 tb poor fbu lo`로 바뀌어(6절) 이 손셈 대신 실행 값을 앞 다섯으로 둔다(C2에서 통과 — 토마소 "없음" 단언은 그대로).
  - 둘째 줄 — 5일차(`waiting_flags + ["sparred_master"]`). **길 (나)를 고른다**: `day_05` = `court_beehive fair rival_milliner poor fb fb2 tb lo fbu` → 기대 앞 다섯 `[court_beehive, rival_milliner, first_blood_poor, first_blood, throw_bet]`(poor는 앞 셋 안이라 끌어올리지 않음 — tale_line.gd 522~524행). 1736행 `_meet(fifth, 1)` → **`_meet(fifth, 2)`**, 주석 한 줄 "R13i: 토마소는 셋째 자리(0부터 2) — 앞 둘을 맡아 그 앞에 선다". 1737행 단언(토마소 · PUT_OFF · −1 · 0)은 그대로. (가)를 버린 까닭: `day_05`를 `court_beehive fair poor rival_milliner …`로 되돌리면 always는 2일차에 토마소를 맡았어도 이야기가 닫히지 않아(`on_settle`은 `tale_closed`를 적지 않는다) 5일차 앞 셋이 `sheath_adele · court_beehive · poor`가 되고, `court_beehive`(B 만점) · `poor`(A · B 만점)로 게으른 손 B가 둘인 날이 생긴다.
  - 셋째 줄 — 9일차(`ninth_flags` 그대로). `day_09` = `proxy_challenge tp tpp ms mh fbu tb fb fb2 ps` → 기대 앞 다섯 **`[proxy_challenge, master_sweep, milliner_hold, first_blood_usurer, throw_bet]`**. "첫 손님 꼬리표 없음 · 토마소 없음" 단언 그대로. 주석의 "9일차는 day_09라 …" 그대로.
  - 제때의 6일차 — `["tomaso_helped", "sparred_master"]`. `day_06` = `pair_hatter dun_master washer_ledger fair fb fb2 tb mh ms` → 기대 앞 다섯 **`[pair_hatter, dun_master, washer_ledger, first_blood, throw_bet]`**.
  - 넷 다 실행 값이 손셈과 다르면 구현자는 다른 자리와 까닭(어느 판이 걸러지거나 끼었나)을 보고서 3번에 적고 앞 다섯만 실행 값으로 맞춘다. 토마소 단언 셋(첫째 줄 "없음" · 둘째 줄 셋째 자리의 PUT_OFF · 셋째 줄 "없음")은 바꾸지 않는다 — 어긋나면 멈춤.
- `tale_tests.gd` T308 (나)(1527~1537행, `-Old14`가 실제 `day_01~14`를 읽는 걷기): 손셈은 **그대로** — 7일차 목록은 끝의 `tm` 하나만 빠져 바탕 앞 다섯 `[after_hatter, noble_baker, first_blood_poor, throw_bet, first_blood_usurer]` · 지은 앞 다섯(넬라 셋째) 그대로, 8일차는 `return_baker`가 `sided_hatter`로 빠져 앞 셋 `[spice_armband, return_hatter, washer_ledger]` 그대로. 1~6일차 목록이 바뀌어 그 걷기가 사본(`fb2` · `fc2`)을 맡는 날이 달라지면 7일차 바탕이 달라질 수 있다 — W1.
- `door_preview_tests.gd` T622 ⑨(말풍선 높이, 395~402행 `window_set`): `master_sweep` · `porter_splash`가 1~30일 창에 들어와 이 둘을 새로 본다 — 낌새 한 줄(D7)이 8~20자라 높이 안이어야 PASS.

### D9 — 바닥 길 넷 (5487, R13g-3)

T627: R13g 계획 "하루 손님 셋" 절의 바닥 길(1일차 셋을 다 맡음 · 플래그 문 있는 이야기와 `chains/` 판 없음)로 2~30일 목록을 거르면 **넷 이상**. 6 · 30일차는 넷을 채우려 always 앞 셋 뒤에 `master_sweep`을 더했다(6절 표). 19일차는 v3에서 `ms`를 뺐다(T599 ⑥) — 문 없는 이야기 `draper_silk`가 바닥 길에도 서므로 넷(6절 "판단 다섯" ②). 10일차는 딱 넷(`swarm_customs` · `first_blood_usurer` · `throw_bet` · `legs_only` — `washer_hand`는 `washer_done`을 요구해 빠짐). `ines.hat_taken`은 바닥 길에서 **16일차부터** 선다(모자 판의 첫날이 15 — 시험의 문턱 `day_number > 15`).
**실측(v3, 2026-12-22 작업 나무)**: `2:4 3:4 4:5 5:6 6:4 7:5 8:5 9:8 10:4 11:5 12:5 13:5 14:7 15:4 16:5 17:4 18:5 19:4 20:4 21:5 22:4 23:5 24:4 25:4 26:5 27:4 28:6 29:5 30:4` — 22 · 23 · 28일차의 뒤 고침은 차례만 바꿔 이 수가 그대로다(T627은 목록의 집합을 셈). 넷인 날(2 · 3 · 6 · 10 · 15 · 17 · 19 · 20 · 22 · 24 · 25 · 27 · 30)에서 판을 빼야 하면 W1 멈춤 ⑥.

## 6절 — 30일 표 (지금 → 새)

"지금 목록"은 `data/days/` 파일을 그대로 옮긴 것(2026-12-22 `9030411`), "앞 셋 지금"은 `tests/golden/story_walk_100.txt`의 always 줄. **"새 목록"은 v3 — C2 작업 나무의 목록(2026-12-22 메인 실측: check는 골든 · T231 · T244만 FAIL, 걷기 always 1-30 문 모두 OK)에 28일차 고침(C2 #1b)을 더한 것.** "앞 셋 새"는 그 걷기의 always 앞 셋 실측(손의 플래그: 1일차 셋 완벽 · 2일차 `tomaso_helped` · 4일차 `sparred_master` · 6일차 `sided_hatter` · `washer_done` · `dunned_master` · 7일차 `baker_helped` · 별 다섯) — 골든을 쓰기 전 `walkday3d` 줄과 같아야 한다. 날 칸의 **†** = v2 표와 다른 날(까닭은 아래 "v3에서 바뀐 날").

**줄임말**: `fb` first_blood · `fb2` first_blood_again · `fc` feather_cut · `fc2` feather_cut_again · `tm` throw_match · `tb` throw_bet · `lo` legs_only · `poor` first_blood_poor · `fbu` first_blood_usurer · `uh` usurer_hand · `mh` milliner_hold · `mhp` milliner_hold_pre_mask · `bh` bet_head · `ms` master_sweep · `ps` porter_splash · `ds` dance_shove · `da` draper_apron · `da·k` · `da·f` draper_apron_s1_kept · _s1_failed · `sh` sister_hat · `sh·t` · `sh·f` sister_hat_topple · _fair · `fair` ines_fair · `tp` · `tpp` ines_topple · _proud · `cm` clara_mask · `X_s1…` 꼬리의 S1 사본. 이야기 · 장 판은 줄기 그대로, `[장]`은 `TaleLine`이 넣는 판.
**종**: 피 첫 피 · 부 지정 부위(유효타만) · 부스 지정 부위(스침도) · 지 져 주기 · 버 버티기 · 대 대련 · 끌 끌어내기 · 차 차례 · 관 관중 앞에서 · 편 편 고르기, `+금` 금지 · `+시` 시간 창 · `+밀` 밀착에서 끝내기. 상대는 `opponent_NN`의 NN, **P** = 평범한 판(D1). `[곁]` = `TaleLine._place`가 끼우는 곁 이야기(D5 1b — 둘째를 차지하고 밀린 판은 넷째로).

| 날 | 지금 목록 | 새 목록 | 앞 셋 지금 | 앞 셋 새 (종 · 상대 · P) |
|---|---|---|---|---|
| 1 | fb fc tm | 그대로 | fb · fc · tm | fb 피01 P · fc 부01 P · tm 지01 |
| 2 | poor lo tb fc fc2 fb fb2 tm fbu | poor lo tb fc fc2 fb fb2 fbu | poor · lo · tb | poor 피01 P · lo 부스02 · tb 지01 |
| 3 | fbu close_baker tm fc fc2 poor tb fb fb2 lo | close_baker fbu tm fc fc2 fb fb2 tb lo | fbu · close_baker · poor | close_baker 버02 · fbu 피03 P · tb 지01 |
| 4† | spar fair fc fc2 fb fb2 tb fbu tm poor lo | spar fair fc fc2 fb fb2 tb poor fbu lo | spar · tb · fbu | spar 대05 · tb 지01 · poor 피01 P |
| 5 | court_beehive fair poor rival_milliner tm fb fb2 tb lo fbu | court_beehive fair rival_milliner poor fb fb2 tb lo fbu | sheath_adele · court_beehive · poor | [장]sheath_adele 버05 · court_beehive 부스04 · rival_milliner 부06 P |
| 6 | pair_hatter dun_master washer_ledger fair tm fb fb2 tb fc fc2 lo | pair_hatter dun_master washer_ledger fair fb fb2 tb mh ms | pair_hatter · dun_master · washer_ledger | pair_hatter 편07 · dun_master 부05 P · washer_ledger 버03+금 |
| 7 | after_hatter after_baker fb fb2 noble_baker fair tp tpp poor fc fc2 tb fbu tm | after_hatter after_baker fb fb2 noble_baker fair tp tpp poor fc fc2 tb fbu | after_hatter · noble_baker · rival_milliner | after_hatter 끌03 · noble_baker 부07 P · tpp 대01 |
| 8 | spice_armband return_hatter return_baker tm fb fb2 fc fc2 fbu tp tpp tb | spice_armband return_hatter return_baker tb fbu tp tpp lo fb fb2 fc fc2 | spice_armband · return_hatter · fbu | spice_armband 부스08 · return_hatter 대02 · tb 지01 |
| 9† | proxy_challenge tp tpp tb fc fc2 fb fb2 tm fbu | proxy_challenge tp tpp ms mh fbu tb fb fb2 lo ps | proxy · tpp · tb | proxy_challenge 피04 P · ms 끌02 · mh 버06 |
| 10 | swarm_customs washer_hand fbu tm fc fc2 fb fb2 tb | swarm_customs washer_hand fbu tb fc fc2 fb fb2 lo | swarm · washer_hand · fbu | swarm_customs 대08 · washer_hand 부스01 · fbu 피03 P |
| 11 | customs_boots tm fc fc2 fb fb2 tb lo | customs_boots ps uh fc fc2 fb fb2 lo tb | customs_boots · tb · lo | customs_boots 끌03 · ps 지02 · uh 부06 P |
| 12 | boar_drive tm dance_beat fc fc2 fb fb2 tb fbu | boar_drive dance_beat mh fb fb2 ps fbu | boar_drive · dance_beat · tb | boar_drive 부09+금 · dance_beat 피05+금 · mh 버06 |
| 13 | bet_falls fb fb2 fc fc2 tm fbu lo | bet_falls ps uh fc fc2 ms fb fb2 lo | bet_falls · fbu · lo | bet_falls 대07+금 · ps 지02 · uh 부06 P |
| 14 | noble_ledger tm fbu fc fc2 fb fb2 lo tb | noble_ledger ms tb mh fbu ps fb fb2 lo | noble_ledger · fbu · lo | noble_ledger 부04 P · ms 끌02 · tb 지01 |
| 15† | dojo_1 uh fb fb2 lo sh sh·t sh·f tb fc fc2 | dojo_1 lo uh fb fb2 sh sh·t sh·f tb fc fc2 | dojo_1 · uh · lo | dojo_1 대03+시 · lo 부스02 · uh 부06 P |
| 16 | `tail_2`: da da·k da·f uh uh_s1_done lo lo_s1_kept lo_s1_failed bh tm tm_s1_kept tm_s1_failed fc fc2 | **`day_16`(새)**: mh lo da uh tb | da · uh · lo | mh 버06 · lo 부스02 · da 부07 P |
| 17 | fathers_sword_1 mh fbu ds tb fb fb2 | fathers_sword_1 bh fbu mh ds fb fb2 | fathers_sword_1 · mh · fbu | fathers_sword_1 부02+시 · bh 끌07 · fbu 피03 P |
| 18 | carnival_1 uh da lo tb fc fc2 tm | carnival_1 ms uh da lo fc fc2 tb | carnival_1 · uh · da | carnival_1 대11 · ms 끌02 · uh 부06 P |
| 19† | draper_silk bh fc fc2 fbu ds tm | draper_silk lo fbu bh fc fc2 | draper_silk · bh · fbu | draper_silk 부06+금 · lo 부스02 · fbu 피03 P |
| 20 | `tail_6`: ds ds_s1_done fb fb2 sh sh_s1_kept sh_s1_failed sh·t sh·f fbu fbu_s1_kept fbu_s1_failed tb tb_s1_kept tb_s1_failed mhp cm cm_s1_kept cm_s1_failed | **`day_20`(새)**: mh bh fbu lo fb fb2 sh sh·t sh·f | hearing_anselmo · ds · sh·t | [장]hearing_anselmo 부08 P · mh 버06 · bh 끌07 |
| 21 | dojo_2 bh fbu mhp tm da da·k da·f | dojo_2 ms da da·k da·f mhp bh fbu | dojo_2 · bh · fbu | dojo_2 관06 · ms 끌02 · da·k 부04 P |
| 22† | guild_hat uh fb fb2 lo sh sh·t sh·f tb fc fc2 | guild_hat uh bh fc fc2 fb fb2 lo sh sh·t sh·f | guild_hat · market_silvio · lo | guild_hat 부스02+시 · [곁]market_silvio 피06 P · bh 끌07 (`uh`는 넷째로) |
| 23† | count_toll da da·k da·f uh lo bh tm fc fc2 | count_toll da da·k da·f lo uh bh fc fc2 | count_toll · dyers_1 · uh | count_toll 피08 P · [곁]dyers_1 부03+밀 · lo 부스02 (`da*`는 넷째로) |
| 24 | fathers_sword_2 mh fbu ds fb fb2 sh sh·t sh·f | fathers_sword_2 mh ms fbu ds fb fb2 sh sh·t sh·f | fathers_sword_2 · mh · fbu | fathers_sword_2 피07 P · mh 버06 · ms 끌02 |
| 25† | carnival_2 uh da da·k da·f lo tb fc fc2 tm | carnival_2 bh uh lo da da·k da·f fc fc2 | carnival_2 · uh · da·k | carnival_2 부11+시 · bh 끌07 · uh 부06 P |
| 26 | hive_pipe bh fc fc2 fbu ds tm fb fb2 | hive_pipe mh fbu bh ds fb fb2 | hive_pipe · bh · fbu | hive_pipe 차02 · mh 버06 · fbu 피03 P |
| 27† | dojo_3 ds fb fb2 sh sh·t sh·f tb mhp | dojo_3 bh fb fb2 sh sh·t sh·f lo mhp ms | dojo_3 · dyers_2 · tb | dojo_3 부05+시 · [곁]dyers_2 차03 · sh·t 부06 P (`bh`는 넷째로) |
| 28† | `tail_7`: bh fbu fbu_s1_kept fbu_s1_failed lo lo_s1_kept lo_s1_failed mhp cm cm_s1_kept cm_s1_failed tm tm_s1_kept tm_s1_failed da da·k da·f | **`day_28`(새)**: lo bh sh sh·t sh·f fbu **mh ms** da da·k da·f | bh · fbu · lo | lo 부스02 · bh 끌07 · fbu 피03 P |
| 29 | dance_booth uh fb fb2 sh sh·t sh·f tb fc fc2 | dance_booth mh fbu da da·k da·f bh sh sh·t sh·f | dance_booth · uh · tb | dance_booth 끌08 · mh 버06 · fbu 피03 P |
| 30 | fathers_sword_3 carnival_3 da da·k da·f uh lo tm fc fc2 | fathers_sword_3 carnival_3 lo da da·k da·f uh fc fc2 ms | fathers_sword_3 · carnival_3 · da·k | fathers_sword_3 버01 · carnival_3 부11 P · lo 부스02 |

**v3에서 바뀐 날**(v2 표 → 지금, 모두 D5 7 안 — 걸린 시험은 메인 실측):

| 날 | 고침 | 걸린 것 |
|---|---|---|
| 4 | (가) `tb poor`를 `fb fb2` 뒤로(바탕 차례). always 앞 셋 그대로 | T308 (나) · T158 — 지는 손이 4일차에 `first_blood_again`을 만나야 함 |
| 9 | (나) `fb2`와 `ps` 사이에 `lo`를 끼움. 앞 셋 그대로 | T599 ⑥ — `fb` 묶음이 걸러지는 갈래에서 `tb` · `ps`(져 주기 같은 틀) 이웃 |
| 15 | (나) `bh` 뺌 · `lo`를 둘째로 · 모자 묶음과 `fc` 사이에 `tb`. 앞 셋 `bh` → `lo` | T409 ④(`bet_head`는 07의 마지막 단 — 16일차 — 전에 못 섬) · T406 ④ · T588 ⑥ · T599 ⑥(`sh*`와 `fc*` 같은 틀 이웃) |
| 19 | (나) 끝의 `ms` 뺌. 앞 셋 그대로 | T599 ⑥ — `fc` 묶음이 걸러지는 갈래에서 `bh` · `ms`(끌어내기 같은 틀) 이웃. 바닥 길은 `draper_silk`로 넷(판단 ②) |
| 22 | (가) 둘째 · 셋째 맞바꿈(`bh uh` → `uh bh`) | 곁 이야기 `market_silvio`가 둘째를 차지해(D5 1b) v2 차례로는 앞 셋 `guild_hat · market_silvio · uh` — 평범 둘 |
| 23 | (가) 둘째 · 셋째 묶음 맞바꿈(`lo da*` → `da* lo`) | 곁 이야기 `dyers_1` — v2 차례로는 `lo`가 넷째로 가고 평범한 `da*` · `uh`가 앞 셋에 |
| 25 | (가) `lo`를 `uh` 바로 뒤로. 앞 셋 그대로 | T406 ③ — 어느 갈래의 앞 셋에 opponent_07 둘 |
| 27 | (가)(나) 둘째 `ms` → `bh` · `tb` 뺌 · `lo`를 모자 묶음 바로 뒤로 · 끝에 `ms`. 앞 셋 `ms` → `sh·t`(평범 하나 — 곁 이야기 `dyers_2`가 `bh`를 넷째로 보냄) | T429(아고스티노가 앞 셋의 의뢰인이자 `dojo_3`의 상대) · T406 ①(가스파로 `bh` · `tb` 둘) · T588 ⑥(사다리 갈래의 앞 셋에 01 둘) |
| 28 | (가) `ms` · `mh` 맞바꿈(**v3 새 — 아직 안 잼**, C2 #1b). always 앞 셋 그대로 | door `same_kind` — door가 셋째 `fbu`를 돌려보내면 첫 흐린 카드 `ms`가 와 `bh` · `ms` 끌어내기 둘. 고친 뒤 door는 `mh`(버06)를 만나 `lo` 부스02 · `bh` 끌07 · `mh` 버06 |

28일차 고침의 손셈(플래그 갈래마다 — 바뀐 자리는 바탕의 일곱째 · 여덟째뿐): 앞 셋은 어느 갈래에서도 `lo` · `bh` · (`sh*` 하나 또는 `fbu`)라 T406 ① · ③ · T588 ⑥ · T429 · always의 문이 안 바뀐다. 이웃은 `fbu`(첫 피) – `mh`(버티기) – `ms`(끌어내기) – `da*`(부위 2)로 같은 틀 0이고, `mh`가 걸러지는 갈래는 `fbu` – `ms`(v2와 같음). T627 · walkpin(always 앞 셋)은 집합 · 앞 셋이 그대로라 같다. door의 게으른 손: `lo` · `mh`는 16일차, `mh` · `bh`는 20일차, `lo` · `bh`는 28일차 always 앞 셋에서 이미 둘씩 함께 서고 문을 지났으므로 셋이 함께여도 대본마다 만점 하나 이하. **잰 뒤 어느 문이든 걸리면** 다른 길 `lo bh sh sh·t sh·f fbu mh da da·k da·f ms`(`ms`를 끝으로 — door는 같은 `mh`를 만남)를 한 번, 그것도 걸리면 W1 ⑦.

**새 표의 셈**(앞 셋, always — 2026-12-22 실측, 28일차 고침은 always 앞 셋을 안 바꿈):

판의 종류 · 상대 · 의뢰인 · 부위는 데이터 파일에서 읽음(`throw_bet` · `porter_splash` = 져 주기, `master_sweep` · `bet_head` · `customs_boots` = 끌어내기, `milliner_hold` = 버티기, `legs_only` = 지정 부위 다리 · 스침 감점 기본값 10, `usurer_hand` · `noble_ledger` · `washer_hand` = 지정 부위 손, `draper_apron*` = 부위 2).

- 평범한 판: 1일차 2 + 2~30일 27 = **29/90(32%)** — 걷기의 `share 32`. 0인 날 8 · 12(v2의 27일차는 `sh·t`로 1). 창별 1-7 = 8, 8-30 = 21(walkpin과 같음).
- `walkrelay,always,1-30`: plain_over 0 · lazy_a_over 0 · lazy_b_over 0 · lazy_exempt 1 · 12 · same_kind 0 · floor throw 8 · hold 11 · spar 7 · pair 1 — 모두 OK.
- 단골의 되풀이: mh 7(9 · 12 · 16 · 20 · 24 · 26 · 29) · fbu 7(3 · 10 · 17 · 19 · 26 · 28 · 29) · lo 7(2 · 15 · 16 · 19 · 23 · 28 · 30) · ms 5(9 · 14 · 18 · 21 · 24) · bh 5(17 · 20 · 22 · 25 · 28) · tb 5(2 · 3 · 4 · 8 · 14) · uh 5(11 · 13 · 15 · 18 · 25) · ps 2(11 · 13) · poor 2(2 · 4) — 최대 7(셋), 되풀이 판 9, 가장 짧은 간격 1(walkpin `repeat_max 7 · repeated 9 · gap_min 1`).
- 종류(날 수): 져 주기 8(1 · 2 · 3 · 4 · 8 · 11 · 13 · 14) · 버티기 11(3 · 5 · 6 · 9 · 12 · 16 · 20 · 24 · 26 · 29 · 30) · 대련 7(4 · 7 · 8 · 10 · 13 · 15 · 18) · 끌어내기 13(7 · 9 · 11 · 14 · 17 · 18 · 20 · 21 · 22 · 24 · 25 · 28 · 29) · 편 1(6) · 차례 2(26 · 27) · 관중 앞에서 1(21) · 무장 해제 0.
- 같은 본 조건 둘인 날 0. 지정 부위 둘이 선 날은 스침도 · 덧조건으로 갈림: 5 · 15 · 16 · 19 · 23 · 25 · 27 · 30. 브루노(02)가 한 날 앞 셋에 둘인 날 0. 15일 뒤 앞 셋에 져 주기 0.
- **door 손**: 1-30 plain_over 0 · lazy 0 · floor throw 9 · hold 13 · spar 7 · pair 1 OK, same_kind 1(28일차) FAIL → 28일차 고침 뒤 0 기대(C2 #1b가 잼).
- 1일차 판(`fb` · `fc` · `tm`)과 사본은 always에게 걸러진다 — 목록 안 자리는 실패한 손 · 빈 플래그의 기준 다섯(D5 6)을 위한 것.
- `RECALL_ACCEPTED`: 시험이 내는 줄로 다시(C2 #10). 새 줄이 생기면 D5 7.

**바닥 길(T627)**: D9의 실측 — 2~30일 모두 넷 이상(최소 4).

### 6절 — 판단 다섯 (v3)

1. **27일차 끝의 `ms`(아고스티노가 그날 `dojo_3`의 상대인데 의뢰인으로 목록 끝)** — **그대로 둔다.** T429의 경계는 "그날 만나는 앞 셋"이고, `ms`는 아홉째라 여섯을 돌려보낸 손만 만나며, 빼면 27일차 바닥 길(실측 4)이 셋으로 떨어질 수 있다. 판 R18 물음으로 넘김(아래 R13m 줄).
2. **19일차 바닥 길 넷이 문 없는 이야기 `draper_silk`를 셈** — **그대로 둔다.** 플래그 문 없는 이야기는 제 첫날 바닥 길 손에게도 실제로 서는 손님이고, T627의 정의(R13g "하루 손님 셋" — 문 있는 이야기와 `chains/`만 뺌)가 그렇게 센다. 그 이야기가 31일 뒤처럼 옮겨지면 T627이 잡는다.
3. **6일차에 `dun_master`(상대 아고스티노)와 `ms`(의뢰인 아고스티노)가 같은 날** — **그대로 둔다.** `ms`는 아홉째(always · 바닥 길의 앞 셋 밖 — T429 경계 밖)이고 6일차는 D7이 정한 `ms`의 첫 자리이며 6일차 바닥 길 4는 `ms`로 채운 수라 빼면 셋이다. 27일차와 함께 판 R18 물음으로.
4. **T238 `CROSSOVER` 까닭 표에 아고스티노(`dojo_1` · `dojo_4`) · 토마소(`dyers_2`)를 더한 것** — **그대로 둔다(받아들임).** D7이 둘을 1~30일의 되풀이 의뢰인으로 만든 것이 이 계획의 결정이라, 이야기 판의 의뢰인과 겹치는 것을 까닭 표에 적는 것이 그 시험의 뜻 그대로다(단언을 넓힌 것이 아니라 줄을 더함). 결정 5485에 한 구절.
5. **T195 ①을 "12일차의 둘째 · 셋째를 바꾼 사본 일정"으로 잼** — **그대로 둔다(받아들임).** ①은 이야기 규칙(못 만난 이야기는 다음 날 둘째)을 보는 시험인데 새 12일차는 `dance_beat`가 둘째라 첫 판을 져도 만나 그 상황이 실제 목록에서 안 생긴다 — 사본으로 같은 뜻을 재는 것이 맞고, 실제 12일차 목록은 T192 ② `WEEK2`와 골든이 지킨다.

## 작업 목록

구현자는 Godot를 돌리지 않는다 — check · 골든 쓰기는 메인(골든은 `wait_turn.ps1 -Name rules`를 백그라운드로 걸어 "TURN"을 받은 뒤, 끝나면 `-Release`).
**check 명령**(모든 묶음): `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-r02b\tests\check.ps1 -Turn rules -Budget 450`(전경, `PARTIAL`이면 같은 명령). C2는 끝에 `-Long`을 붙인다.

### 작업 0 — 바탕과 번호 (메인, 코드 0줄)

1. 가지 `R13i-relay-days`가 `9030411` 위이고 나무가 깨끗한지(이 계획 파일만 새로).
2. 두 나무(`C:\godot\bravi-r02b` · `C:\godot\bravi`)의 `docs` · `tests` · `scripts`를 `\bT62[3-7]\b` · `\b54(79|8[0-7])\b`로 Grep — 0이면 이 번호, 차 있으면 다음 빈 번호로 이 파일과 지시문을 바꾼다.
3. 스토리 나무: `git -C C:\godot\bravi diff --stat 7a712c1 -- data/days data/day_schedule.tres`로 `day_01~30` 0줄인지. `data/day_schedule.tres`의 `days = [...]`가 한 줄인지 여러 줄인지 — 알림 표(합칠 때)의 문장을 그에 맞춘다.
4. 관중 앞에서 위주 규칙(T541 · T551)이 박수 셋을 전제로 하는지 Grep(`claps_needed` · `per_kind` · T541 · T551의 단언) — **R13i2 몫의 기록만**(보고서 "넘기는 것"에 한 줄: 박수 둘에 맞음 / 고칠 줄).
5. 브루노(`opponent_02`)의 단이 `master_sweep` · `porter_splash`가 서는 1~30일(늦은 날 30일차까지) 내내 7 이하인지(`OpponentData.tiers`의 날 문턱) — 7 이하면 D7대로 봇을 다시 재지 않는다. 넘으면 R13b의 봇 걸음 `r13bsweep` · `r13bsplash`를 그 단으로 한 번(60판 — 100점 ≥ 30/60 · 평균 30~150초, 결정 2081 · 5467 선례).
6. 바닥 길의 플래그: `first_blood` · `feather_cut` · `throw_match`를 "맡아 지킨" 결과가 세우는 플래그 이름(R13g 계획 124~163 "하루 손님 셋" 절의 바닥 길) — T627의 `FLOOR_FLAGS`로 지시문에 옮긴다.
7. **첫날이 바뀌는 모든 판**(1~30일 목록에서 앞당겨지는 `milliner_hold` 17 → 6 · `bet_head` 16 → 15 · `usurer_hand` 15 → 11 · `master_sweep` 없음 → 6 · `porter_splash` 없음 → 9 · `draper_apron_s1_*` 16 → 21, 그리고 꼬리 `tail_2` · `tail_6` · `tail_7`이 16 · 20 · 28일차에서 빠져 첫날이 31일 뒤로 밀리는 꼬리 사본 `*_s1_*` 모두)에 `modifiers` · `extra_order`가 있는지 Grep — 있으면 난이도의 길(판의 첫날 띠)이 바뀌는지 보고 기대 줄(`difficulty_path_tests`)에 적는다. 없으면 "띠 영향 0".
8. 새 목록의 모든 판에 `door_hint`가 있는지 Grep — `master_sweep` · `porter_splash` 둘만 비어야 한다(D7). 더 있으면 멈추고 planner에게 글을.

### C1 — 걷기 도구 · 문(꺼진 채) · 31일 뒤 자리의 지문 (구현자 Sonnet)

| # | 대상 | 할 일 | 완료 확인 |
|---|---|---|---|
| 1 | `tests/story_walk.gd` `board_meta` | `plain`에 `partner == null` 조건(D1) | T585 · T626 ① |
| 2 | `tests/story_walk.gd` | ① `door_declines(c: Commission, waiting: Array[Commission], reachable: int, schedule: DaySchedule) -> bool` — `c`가 "평범한 단골 판"(D3 — 이야기 · 장 판(`TaleLine.find`) · `DOOR_KEEP_STEMS` · `DOOR_KEEP_PREFIXES`는 false)이고 `reachable < waiting.size()`이며 `board_meta(waiting[reachable]).plain == false`이면 true. ② `_fight`의 `always` · `declinekey` 갈래에 `door`(WIN_SCORE). ③ `_play` 카운터 갈래: `_declines_now(…)`가 false이고 `hand == "door" and tale == null`이면 `door_declines(listed, day.waiting_guests(), day.reachable_waiting(), schedule)`로 돌려보냄. ④ `_play`가 맡을 때마다 `book["fought_meta"]`에 `board_meta(listed)`, `walk()`가 `row["fought_meta"]`로 옮김. ⑤ `SCORE_HANDS`에 넣지 않음 · `install_hand`를 door 앞에 다시 부르지 않음(D3) | T626 ② |
| 3 | `tests/story_walk.gd` | `relay_lines(rows, hand) -> {"lines", "fail"}` — 줄 `walkrelay,<손>,<창>,<잣대>,<지금>,<한도>,OK\|FAIL\|INFO`. 앞 셋은 손이 `door`면 `row["fought_meta"]`, 아니면 `row["front_meta"]`. 잣대: `plain_over`(평범한 판 둘 이상인 날 수, 1일차 빼고) · `lazy_a_over` · `lazy_b_over`(만점 둘 이상인 날 수, `LAZY_EXEMPT` 빼고 — 예외 날은 `lazy_exempt` INFO 줄로 날 번호) · **`same_kind`(D2의 열쇠가 둘 이상 겹친 날 수, 한도 0 — FAIL 글에 날 번호)** · `floor_<종류>`(throw · hold · spar · pair 날 수) · `info_<종류>`(disarm · flourish — 12일차까지 날 수와 1~30 날 수) · `share`(평범한 판 몫). 창 1-30만 실패, 31-60 · 61-90은 INFO. 상수 `RELAY_GATE_ON := false`(C2가 켬 — 꺼져 있으면 1-30도 INFO). 게으른 손 만점은 **`board_meta`의 `lazy_a` · `lazy_b`**(195~196행, `Twin.perfect`)를 센다 — `story_walk.gd`에 새 preload를 넣지 않는다(`twin_alarm_tests.gd`가 이미 `story_walk.gd`를 preload해 서로 부르게 됨 — T5) | T626 ③ |
| 4 | `tests/story_walk_main.gd` | 284행 T584 문 뒤에 (가) always의 `relay_lines(always_rows, "always")` (나) `Walk.walk("door", 30, errs)`로 door를 걷고 `relay_lines(door_rows, "door")` — 줄은 `print`, 실패면 `_fail("T624 …")` · `_fail("T625 …")`. 골든 쓰기 · 견줌 뒤라 골든 줄 0 | `storygold100.log`에 `walkrelay` 줄(아래 C1 확인), 골든 SAME |
| 5 | `tests/run_story_walk.ps1` | 77행 걸러 내기에 `walkrelay` · 머리 주석에 한 줄(`door` 손은 따로 부르지 않음 — D3) | 줄이 로그에 보임 |
| 6 | `tests/twin_alarm_tests.gd` | T585에 짝 판 한 줄(D1) · T626(아래 시험 절) | 둘 PASS |
| 7 | `tests/relay_days_tests.gd`(새) | T623 ②만 먼저: 31일째부터 끝까지 날 파일 경로를 이은 문자열의 `hash()`를 `LATE_SLOTS_HASH`와 견줌. **"0이면 통과" 갈래를 두지 않는다**(T6 (나)): 다르면 실패 글 "[T623 ②] 31일 뒤 자리 지문 <잰 값> (기대 LATE_SLOTS_HASH <박은 값>)"을 돌려준다. C1에서 상수는 0으로 두어 **첫 check에서 일부러 FAIL** — 메인이 요약의 `fail:` 줄에서 잰 값을 읽어 상수로 박고 다시 check | T623 ② FAIL(값 보임) → 박은 뒤 PASS |
| 8 | `tests/run_tests.gd` · `tests/impact.psd1` | 새 시험 파일 등록 — ① `run_tests.gd`의 `TEST_FILES`에 `relay_days_tests` ② `impact.psd1` **`TestChunks`의 샤드 하나**(`twin_alarm_tests` · `regulars_tests`가 있는 87행 샤드)에 `relay_days_tests`를 더함(check.ps1 235~237행이 `TEST_FILES`의 줄기마다 샤드 정확히 하나를 요구 — 빠지면 "check 1: TEST_FILES stem 'relay_days_tests' is in 0 shards"로 멈춤) ③ 규칙 `schedule`(40행)의 `Tests`에 `relay_days_tests` ④ `golden-walk`(43행)의 `Tests`에 `twin_alarm_tests`가 없으면 더함 | check의 표 검사 통과 |

**C1 확인**: check 명령. `tests/run_tests.gd` · `tests/impact.psd1`이 `Full` 목록(impact.psd1 24행)에 있어 **C1 check는 봇 · stats까지 도는 Full**이다 — 길어서 `PARTIAL`이 나기 쉬우니 `PARTIAL`이면 같은 명령을 다시(캐시에서 이어 감).
- 첫 check의 기대 요약: tests는 **T623 ② FAIL 하나**(요약의 `fail:` 줄에 잰 지문 값이 보임) · 나머지 PASS(T585 · T626) · storygold · storygold100 **same** · ui same. 다른 FAIL이 있으면 멈춘다. check가 tests FAIL 뒤의 단계를 건너뛰면 storygold · ui · `walkrelay`는 값을 박은 뒤의 둘째 check에서 본다(아래 로그 경로도 그 check의 것).
- `walkrelay` 줄은 요약에 오르지 않는다(verify가 storygold 단계에서 `story golden` 줄만 올림 — verify.ps1 643행). 메인이 요약 끝 `logs:` 줄의 폴더에서 `<LogDir>\<묶음>\storygold100.log`를 `walkrelay`로 Grep해 `walkrelay,always,1-30,…,INFO` · `walkrelay,door,1-30,…,INFO` 줄을 본다(문 꺼짐 — 지금 목록이라 `plain_over` · `same_kind`가 큼). `PARTIAL` 뒤 다시 돌린 check의 로그에는 캐시된 단계가 다시 찍히지 않으니 **첫 check의 `logs:` 폴더**에서 찾는다(없으면 그 단계가 돈 check의 폴더).
- D1로 골든의 걷기 줄(평범 칸)이 6일차 짝 판에서만 달라지면 메인이 story 골든 셋(42 · 100 · 500)을 C2의 명령으로 다시 쓰고 까닭 줄 "R13i C1: 짝 판은 평범한 판이 아님(5479)" — 다른 줄이 다르면 멈춘다.
- 차례(못 박음): 메인이 `LATE_SLOTS_HASH`에 값을 박음 → 한 번 더 check(기대: tests 전부 PASS — T623 ② 포함) → **그 check OK 뒤에만** 커밋 C1. FAIL이 남은 채로 커밋하지 않는다.
커밋 C1: "R13i C1: 걷기 — 짝 판은 평범 아님 · door 손 · walkrelay 문(꺼짐) · T626 · 31일 뒤 자리 지문(T623 ②)".

### C2 — 2~30일 목록 · 새 머리 날 · 기대 · 문 켬 · 골든 (구현자 Sonnet → 메인)

**v3 시점의 상태**(작업 나무, 커밋 전): #1~#7 끝(#6은 `RECALL_ACCEPTED`만 남음 — #10으로 뺌). 남은 차례: **#1b → check → #8 → #9 → #10 → C2 확인 → 커밋**.

| # | 대상 | 할 일 | 완료 확인 |
|---|---|---|---|
| 1 | `data/days/day_02~15` · `day_17~19` · `day_21~27` · `day_29` · `day_30`(**26 파일** — v2의 "25"는 셈이 틀림) | `commissions`를 6절 표의 "새 목록" 차례 그대로. 안 쓰게 된 `ext_resource`는 지우고 `load_steps`를 맞춤. `base_guests` 그대로 | `git diff --stat data/days` 26 파일 + 새 셋 (끝) |
| 1b | `data/days/day_28.tres` (v3 새 — 메인이 바로 고쳐도 됨, 한 파일의 차례 두 칸) | `commissions`의 `master_sweep` · `milliner_hold` 자리만 맞바꿈 → `lo bh sh sh·t sh·f fbu mh ms da da·k da·f`. 다른 줄 0 | check(골든 · T231 · T244 말고 FAIL 0) + `storygold100.log`의 `walkrelay,door,1-30,same_kind` **OK**와 다른 `walkrelay,*,1-30` 줄 OK. 걸리면 6절 "28일차 고침의 손셈"의 다른 길을 한 번, 그래도면 W1 ⑦ |
| 2 | `data/days/day_16.tres` · `day_20.tres` · `day_28.tres`(새) | 6절 표의 새 목록, `base_guests = 5`, 꼴은 `day_17.tres`를 본뜸(D6) | T623 ①⑤ |
| 3 | `data/day_schedule.tres` | `ext_resource` 셋 더함 · 머리의 `load_steps=181`을 **184**로 · `days`의 16 · 20 · 28째 칸만 새 파일로. 다른 줄 0 | T623 ①② |
| 4 | `variants/master_sweep.tres` · `variants/porter_splash.tres` | `client_name =` 줄 바로 아래 `door_hint` 한 줄(D7 글 그대로) | `git diff --numstat`가 파일마다 `1 0` · T621 |
| 5 | `tests/relay_days_tests.gd` | T623 ①③④⑤ · T627(아래) | PASS |
| 6 | 기대 고침(D8) | `regulars_tests.gd`: `THROW_DAYS` = [1, 3] · `HAT_DAYS` = [15, 20, 22, 24, 27, 28, 29] · T598 자리에 `RECALL_TAIL_OK` · `RECALL_ACCEPTED`는 시험이 내는 줄로 다시(기대: 빔, 또는 닿을 수 없는 6일차 줄 하나 — 새 줄이 생기면 D5 (가) (나)). `week_tests.gd`: T157 `WEEK` · ④의 날. `week2_frame_tests.gd`: `WEEK2` · T193 ② 8일차 `[spice_armband, 편, throw_bet]` · T409 ⑤를 31~98일로 **+ 반증 `[어김 ⑤]`(1704~1710)의 바꿀 날을 31일 뒤의 첫 머리 날(꼬리 파일이 아닌 날 — 예: 31일차 `day_31`, 보는 법은 D8 첫 항)로 옮김. `[어김 ⑥]`(17일차)은 ⑥이 15일부터 그대로라 그대로**. `tale_tests.gd` (아) 네 줄: D8 "(아) 네 줄의 손셈" 그대로 — 첫째 줄 4일차 `[spar, throw_bet, feather_cut, first_blood, first_blood_usurer]` · 둘째 줄 5일차 `[court_beehive, rival_milliner, first_blood_poor, first_blood, throw_bet]`과 `_meet(fifth, 2)`(길 (나) · 주석 한 줄) · 셋째 줄 9일차 `[proxy_challenge, master_sweep, milliner_hold, first_blood_usurer, throw_bet]` · 제때의 6일차 `[pair_hatter, dun_master, washer_ledger, first_blood, throw_bet]`. `twin_alarm_tests.gd` `R13B_BOARDS`의 두 "new"를 **`"placed"`**로 — `t586_r13b_boards`에 `elif kind == "placed"` 갈래(① 그대로 · `[②]`를 `reach_stems.has`로 뒤집음 · `[③]` 연습 목록 그대로 · 부위 단언 없음), 26행 뜻 줄 고침(D8). **실행 중 받아들인 시험 고침(v3, W1 ⑤의 예외 — 보고서 3번에)**: T158 · T308 (나)의 4일차 기대(4일차 목록 바뀜) · T195 ① 12일차 사본 일정(6절 판단 ⑤) · T238 `CROSSOVER`에 아고스티노 · 토마소(판단 ④) · T627의 `ines.hat_taken` 문턱 `day_number > 15`(D9) | 모두 PASS (끝 — `RECALL_ACCEPTED`는 #10). (아)가 손셈과 다르면 D8 마지막 줄대로(앞 다섯만 실행 값, 토마소 단언 셋은 그대로 — 어긋나면 멈춤) |
| 7 | `tests/story_walk.gd` | `RELAY_GATE_ON := true` | `storygold100.log`의 `walkrelay,*,1-30` 줄 OK(로그 경로는 C1 확인) |
| 8 | (메인) 골든 일곱 | 아래 "골든" 절 | 일곱 SAME |
| 9 | (구현자 · 메인이 값만 넘김) `tests/story_walk.gd` `MIX_PINS` | #8 뒤 storygold100의 `walkpin,*` "지금" 값으로 13칸을 다시. 각 값은 옛 값 **이하**(`gap_min`은 이상) — 기대(v3 실측, 28일차 고침은 always 앞 셋을 안 바꿔 그대로일 것): 1-7 plain 8 · fbtp 11 · plain2 1 · twin_a 1 · twin_b 0, 8-30 plain 21 · fbtp 37 · plain2 0 · twin_a 1 · twin_b 0, 1-30 repeat_max 7 · repeated 9 · gap_min 1. 다시 잰 값이 이와 다르면 다시 잰 값을 박고 보고서에. 옛 값보다 나쁜 칸이 있으면 멈춤(W1 ⑧) | walkpin 13줄 SAME |
| 10 | `tests/regulars_tests.gd` `RECALL_ACCEPTED` | 시험이 내는 줄로 다시(기대: 빔, 또는 닿을 수 없는 6일차 줄 하나). 새 줄이 생기면 D5 7 | T598 계열 PASS |

**C2 확인**: check 명령에 `-Long`. 기대 요약: tests 전부 PASS(T623 · T627 · T598 · T588 · T599 · T157 · T192 · T193 · T405 · T406 · T409 · T586 · T621 · T622 · (아) · T308 (나) · T158 · T195 · T238) · storygold · storygold100 · storygold500 **same**(다시 쓴 뒤) · `walkpin` OVER 0 · 로그(`<LogDir>\<묶음>\storygold100.log` · `storygold500.log` — C1 확인의 찾는 법)의 `walkrelay,always,1-30` · `walkrelay,door,1-30` 모두 OK(`same_kind` 0 · `lazy_exempt` INFO 1 · 12) · 이벤트 골든이 걸리면 same · ui DIFF는 **`counter-*` 장(문밖 손님이 바뀐 날)과 `closing-*`(놓친 손님 수)뿐** — `select-` · `settle-` · `duel-` · `title-` 장에 DIFF가 있으면 멈추고 까닭을 본다.
커밋 C2: "R13i C2: 2~30일 목록 다시 깔기 · 새 머리 날 16 · 20 · 28 · 낌새 둘 · T623 · T627 · 기대 고침 · 문 켬 · MIX_PINS 조임 · 골든 일곱".

### C3 — 문서 (메인, 코드 0줄)

- `docs/DECISIONS.md` 5479~5487(D1~D9, 잰 값으로).
- `docs/rules/commissions.md` "단골의 기억" 절 아래 — 1~30일 목록 규칙 한 문단(D4 · D5 요약 · 새 머리 날 D6). `docs/rules/day-and-reputation.md`는 고칠 줄이 없으면 0.
- `docs/BACKLOG.md`: R13b-1 · R13g-1 · R13g-2 · R13g-3 닫음(어디서 · 남은 것), 새 줄은 "다음 덧계획에 넘기는 것"의 미룬 것.
- `docs/PROGRESS.md` · 보고서 `docs/reports/R13i-relay-days.md`(6절 표의 잰 값 · 못 닿은 E10 값의 수 · `LAZY_EXEMPT` 둘 · 작업 0 4번의 기록) · HANDOFF(다음은 R13i2 — 같은 번호 R13이라 `/clear` 자리 아님, 200k 규칙만) · 스토리 알림 블록에 아래 절.
- CLAUDE.md 요약 줄은 R13m이 묶어서(로드맵 6절).

## 시험

- **T623 1~30일 자리**(`tests/relay_days_tests.gd`, run_tests): ① 일정의 16 · 20 · 28일차가 `day_16` · `day_20` · `day_28`, 1~30일에 `tail_` 파일 0 ② 31일째부터 끝까지 날 파일 경로의 지문 = `LATE_SLOTS_HASH`(C1 #7 — 다르면 잰 값을 담은 실패 글, "0이면 통과" 갈래 없음) ③ `throw_match`가 1~30일 목록에 서는 날 = [1, 3] ④ `master_sweep`의 첫 날 6 · `porter_splash`의 첫 날 9, 둘 다 1~30일에 세 날 이상 ⑤ 새 머리 날 셋의 `base_guests` 5 · 이야기(`schedule.tales`) · `story/` 판 0. 반증 하나: ③에 5일차 `throw_match`를 더한 가짜 목록이 걸림.
- **T624 always의 문 · T625 door의 문**(`tests/story_walk_main.gd` 안 — T584와 같은 자리 · 같은 조건, run_tests의 시험이 아님): C1 #3의 잣대를 창 1-30에서 실패로(`RELAY_GATE_ON`), 31-60 · 61-90은 INFO. 앞 셋 = always는 `row["front_meta"]`(`day.data`의 앞 셋), door는 `row["fought_meta"]`(그 손이 실제로 맞붙은 셋 — C1 #2 ④). 종류는 `board_meta`(져 주기 `THROW_UNDETECTED` · 버티기 `HOLD` · 대련 `SPAR` · 편 = 짝 판 · 무장 해제 `DISARM` · 관중 앞에서 `FLOURISH`), `same_kind`의 열쇠는 D2. 줄은 요약이 아니라 `storygold100.log` · `storygold500.log`에 남는다(C1 확인).
- **T626 걷기의 새 셈**(`tests/twin_alarm_tests.gd`, run_tests, 가짜 데이터): ① `board_meta(pair_hatter).plain == false` · `dun_master`는 true ② `door_declines`(지금 손님 = 평범한 단골, "칸"은 `waiting`의 자리 — 0부터) — (a) 닿음 0이고 0칸이 평범하지 않음 → **true** (b) 닿음 1이고 0칸이 평범하지 않은데 1칸(첫 흐린 카드)이 평범 → **false** (c) 닿음 1이고 1칸이 평범하지 않음 → **true** (d) 흐린 칸이 없음(`waiting.size() <= reachable` — 예: 닿음 2 · 문밖 둘) → **false**. 지금 손님이 이야기 · `first_blood` · `first_blood_again` · `sister_hat_topple`이면 (a)의 문밖이어도 → false ③ `relay_lines` — 5일차 평범 둘: 문 켜면 1-30 FAIL · 꺼지면 INFO · 31-60이면 INFO / 12일차 게으른 A 둘은 `lazy_exempt` INFO / 져 주기 한 날뿐이면 `floor_throw` FAIL / **`same_kind` 반증: 한 날 앞 셋에 `THROW_UNDETECTED` 둘(가짜 메타)이면 문 켜면 1-30 FAIL, 같은 날을 지정 부위 둘로 바꾸되 하나는 스침도(plain false · mods 0) · 하나는 평범이면 셈 안 함(OK)** / 같은 잣대를 `fought_meta`에 걸면(손 `door`) 같은 결과.
- **T627 바닥 길 넷**(`tests/relay_days_tests.gd`): 2~30일마다 `day.for_flags(FLOOR_FLAGS)`로 거른 목록에서 `chains/` 판과 플래그 문이 있는 이야기 판(`schedule.tales`의 판이고 `requires_flags`가 비지 않음)을 뺀 수가 넷 이상(R13g "하루 손님 셋" 절의 바닥 길). INFO 줄 하나(날마다의 수). 반증: 셋인 가짜 날이 걸림.

## 골든 (C2 #8 — 메인, TURN 받은 뒤)

차례대로 쓴다(명령 앞머리 `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-r02b\tests\run_story_walk.ps1`):

1. `-Mode base -Old14 -Days 42 -WriteGolden` → `tale_walk_42.txt`
2. `-Mode base -Old14 -Days 42 -NoStory -WriteGolden` → `tale_walk_42_nostory.txt`
3. `-Mode base -Old14 -Days 42 -Hands always -WriteGolden` → `story_walk_42.txt`
4. `-Mode base -Days 100 -WriteGolden` → `tale_walk_100.txt`
5. `-Mode base -Days 100 -NoStory -WriteGolden` → `tale_walk_100_nostory.txt`
6. `-Mode base -Days 100 -Hands always -WriteGolden` → `story_walk_100.txt`
7. `-Mode base -Long -Hands always -WriteGolden` → `story_walk_500.txt`

- 쓰기 전 확인: 각 골든의 첫 차이가 **2일차 이후**이고(1일차 줄이 같음), `story_walk_100`의 2~30일 always 앞 셋이 6절 "앞 셋 새"와 같다(`walkday3d` 줄). 다르면 쓰지 않고 멈춘다.
- 까닭 줄(커밋 · 보고서): "R13i: 2~30일 목록과 16 · 20 · 28 새 머리 날 — always 앞 셋이 6절 표대로. 31일 뒤 차이는 1~30일에 맡은 판 · 플래그 · 돈에서 번짐(31일 뒤 날 파일 자리 0 — T623 ②)". `-Old14`는 실제 `day_01~14.tres`를 읽으므로(old14.gd 6~9행) 42일 골든 셋(1~3)도 이번 목록 변경을 그대로 받아 **바뀌는 것이 맞다** — 1~3의 첫 차이도 2일차 이후여야 하고, 1~3이 그대로면 무엇이 목록을 안 읽었는지 보고 멈춘다. 같은 까닭으로 `tale_tests` T308 (나)도 새 목록을 받는다(기대는 D8 손셈 — 그대로).
- 이벤트 골든(`run_event_digest.ps1`): 일정이 들어가지 않아 **같아야** 한다(R13g 선례) — check 요약에서 걸리면 same, DIFF면 멈춘다.

## 위험

- **W1 손셈 밖 플래그 길 — 실측으로 닫는다(v3)**: T588 ⑥ · T599 ⑤ ⑥ · T406 · T409 ④ · T429 · T192 ④ ⑥ · T157 ⑦ · T158 · T308 (나) · T622 ⑨가 6절이 안 센 길(실패한 손 · 빈 플래그 · 사다리 손)에서 걸릴 수 있고, 곁 이야기 · 장 열쇠의 끼움(D5 1b)이 앞 셋을 바꾼다. 표의 참값은 손셈이 아니라 시험과 걷기의 문이다. **메인이 D5 7의 (가) · (나) 안에서 고치고, 그 check에서 tests FAIL이 골든을 읽는 것(골든 견줌 · T231 · T244)뿐이며 `walkrelay,always,1-30` · `walkrelay,door,1-30` 줄이 모두 OK이면 고친 날 수를 세지 않고 이어 간다**(날마다 걸린 시험 · 고침을 보고서 3번에, 6절 표 · "앞 셋 새"를 실측으로 — 골든 전 `walkday3d`와 견줌). 고칠 때도 D5 2 · 2b를 지킨다. **멈추고 planner에게** 넘기는 때:
  ① 새 판 · 새 의뢰 파일, 또는 판의 값(조건 · 덧조건 · 덤 · 보수 · 자세 칸 · 낌새 글 — D7 둘 빼고)을 바꿔야 할 때.
  ② 규칙 · 코드(`TaleLine`의 끼우기 · `DayData` 거름) · 이야기의 `from_day` · 장의 날 · 플래그 문을 바꿔야 할 때.
  ③ 문의 값(D2 한도 · `LAZY_EXEMPT` · `same_kind` 열쇠 · `FLOOR_FLAGS` · `RELAY_GATE_ON`)을 풀어야 할 때.
  ④ 31일 뒤 자리(T623 ② 지문) · 꼬리 파일 · 1일차 목록 · `day_schedule.tres`를 더 건드려야 할 때.
  ⑤ 시험의 단언을 지우거나 경계를 넓혀야 할 때. 예외(이어 가되 보고서 3번에): 기대 값을 새 목록에 맞춤(D8) · 실제 목록에서 그 상황이 안 생겨 사본 일정으로 같은 뜻을 잼(T195 ①) · 까닭 표에 이 계획이 만든 되풀이 의뢰인 줄을 더함(T238) · 시험의 날 문턱을 데이터의 첫날에 맞춤(T627). 뒤 셋은 **이미 받아들인 그 건들만**이다 — #1b 뒤에 새로 그런 고침이 필요해지면 멈춘다(3회차 tech 권고). 기대 값 맞춤(D8)만 종류로 남는다.
  ⑥ 어느 날을 D5 2 · 2b를 지키며 1~30일에 이미 서는 단골로 채울 수 없을 때(평범 둘 · 같은 본 조건 둘 · 브루노 둘이 남음, 또는 바닥 길이 넷 아래로 — D9의 넷인 날).
  ⑦ 같은 날 · 같은 시험을 (가) · (나)로 두 번 고쳐도 걸리거나, 한 날을 고치면 다른 날의 시험이 걸려 맞고침이 돌 때.
  ⑧ `MIX_PINS`의 새 값에 옛 값보다 나쁜 칸이 있을 때(C2 #9).
- **W2 31일 뒤의 번짐**: 500일 골든 · 31일 뒤 `walkpin` INFO가 크게 달라진다. 자리는 T623 ②가 지키고, INFO의 나빠짐은 실패가 아니다 — 보고서에 수.
- **W3 스토리 가지와 합칠 때**: `day_schedule.tres`(그쪽이 +245줄)와 `LATE_SLOTS_HASH`(그쪽 31일 뒤가 달라 다시 박음) — 알림 절.
- **W4 door 손**: 한 과정에서 두 손을 걸을 수 없으면 D3의 새 단계 길 — 메인이 멈추고 planner.
- **W7 문이 안 보는 손의 앞 셋(v3)**: 끼움(D5 1b)은 거른 줄의 둘째를 넷째로 보내므로, always와 다른 플래그 길(예: 23일차에 `da*` 사본이 걸러지는 손)에서는 곁 이야기 날의 앞 셋에 평범한 판이 둘 설 수 있다. 문(T624 · T625)은 always · door만 본다 — 실패가 아니고 판 R18이 거른다(보고서에 한 줄).
- **W5 E10 목표에 못 닿음**(둘까지 · 이레 · 25%): D2의 INFO 수로 보고, 판 R18이 "같은 단골이 자주 보이나"로 거른다.
- **W6 2~4일차의 `throw_bet` 셋 잇달아**: 그 사흘에 평범하지 않은 단골이 `throw_bet` · `legs_only`뿐(`milliner_hold`는 클라라 이야기 5일차 뒤, `master_sweep`은 4일차 뒤, `porter_splash`는 9일차 뒤)이고 3일차에 `legs_only`를 두면 브루노가 둘(`close_baker`)이 된다. 1~4일차 나흘이 내리 01 상대 져 주기인 것은 판 R18의 첫인상에 걸린다 — **R13i2의 할 일로 굳힌다**: 3일차의 `tb`를 R13i2의 새 쉬운 무장 해제로 바꾼다(못 하면 R13i2 보고서에 까닭).

## 사용자 결정 필요

없음 — E10의 값은 planner에게 맡겨졌고(D2), 바뀐 기대는 모두 로드맵 범위 안이다.

## 받은 것 대응

| 받은 것 | 이 계획 |
|---|---|
| R13b-1 ① T586 ② 뒤집기 | C2 #6 — 셋째 종류 `"placed"`(D8) |
| R13b-1 ② `porter_splash`를 `tomaso_helped` 뒤로? | 문 없이 9일차부터(D7) |
| R13b-1 ③ 굴리엘모 "버릇을 부르지 마라" 판의 자리 | **R13i2에 넘김** — 새 판이라 이 파일(새 판 0) 밖. R13i2 작업 0이 R13i2 / R12c를 고름 |
| R13g-1 `RECALL_ACCEPTED` 여덟 줄 | 8 · 9 · 20일차(이웃한 첫 피)는 D5 4, 22 · 27 · 29일차(앞 셋 같은 상대)는 앞 셋을 늘 서는 판으로(6절), 6일차는 시험이 다시 내는 대로 — C2 #6 |
| R13g-2 `first_blood_usurer` 열두 번 | 6번(6절), `MIX_PINS` repeat_max 12 → 7 |
| R13g-3 정확히 셋인 날 아홉 | T627 넷 이상(D9) |
| R13g W6 T598 자리 규칙 | D5 5 · D8 `RECALL_TAIL_OK` |
| R13g 범위 밖 "돌려보낸 손의 `throw_match` 되풀이" | D4 |
| R13h 낌새 · 꼬리 사본 · 문밖 길 | D7 둘 · 작업 0 8 · D6(꼬리 사본은 T621 집합에서 빠짐 — 31일 뒤 INFO) · D3 |
| R13a 래칫 | `MIX_PINS` 조임(C2 #9), `LAZY_*_PERFECT`는 판 값이 안 바뀌어 그대로(R13k) — 대신 앞 셋 셈 T624 |

## 검토 대응 (1회차 → v2)

| ID | 고친 자리 |
|---|---|
| D1 | D3 첫 항(첫 흐린 카드 `waiting_guests()[reachable_waiting()]`가 평범하지 않으면 돌려보냄 · 흐린 칸 없으면 맡음) · C1 #2 ① · T626 ② (a)~(d). |
| D2 | (1) 6절 표 10 · 11 · 13 · 14 · 27 · 28 · 29일차를 다시 깔아 always · door 모두 같은 본 조건 둘인 날 0(예외 날 없음 — "새 표의 셈"과 "door 손의 손셈"). `mh`는 늘리지 않음(7 그대로). (2) D2 표 · C1 #3에 `same_kind`(1-30 한도 0, door는 `fought_meta`로 같은 잣대). (3) T626 ③ 반증. D5 2에 규칙으로. |
| T1 | C1 #8 ②(`TestChunks` 87행 샤드) · C1 확인 첫 문단(Full · `PARTIAL`이면 다시). |
| T2 | D8 첫 항 · C2 #6(`[어김 ⑤]` → 31일 뒤 첫 머리 날, 보는 법 `(n-15)%7` 꼬리와 파일이 다름 · `[어김 ⑥]` 그대로). |
| T3 | D8 "(아) 네 줄의 손셈"(4 · 5 · 9 · 6일차 앞 다섯을 새 표로 손셈) · C2 #6. 둘째 줄은 (나) `_meet(fifth, 2)` + 주석 — (가)는 always의 5일차에 `poor`가 다시 서 게으른 손 B가 둘이 됨. |
| T4 | D3 "door를 만드는 자리" ①~⑤ · C1 #2 ②~⑤ · #4(`Walk.walk("door", 30, errs)`) · T624/T625의 `fought_meta`. `install_hand`는 다시 부르지 않음으로 못 박음. |
| T5 | C1 #3 — `board_meta`의 `lazy_a` · `lazy_b`, 새 preload 0. D3의 1일차 · 이네스 줄기도 지역 상수(시험 파일 preload 0). |
| T6 | (나) — C1 #7(상수 0이면 잰 값을 담은 FAIL, "0이면 통과" 갈래 없음) · C1 확인(첫 check는 T623 ② FAIL 하나 → 값을 박고 check OK 뒤에만 커밋) · `walkrelay` 줄은 `<LogDir>\<묶음>\storygold100.log` · `storygold500.log`를 Grep(C1 확인 · C2 #7 · C2 확인 · T624/T625). |
| tech 비차단 | T622 ⑨를 C2 확인 · W1 · D8에 · T586 `"placed"`(D8 · C2 #6) · `-Old14` 문장을 "바뀌는 것이 맞다"로(골든 절) + T308 (나) 손셈(D8 — 그대로) · 작업 0 7을 "첫날이 바뀌는 모든 판"으로 · C2 #3 `load_steps` 181 → 184. |
| design 비차단 | `mh` 7 그대로(D2를 고치며 늘리지 않음) · W6 · R13i2 줄을 "3일차의 `tb`를 새 쉬운 무장 해제로(못 하면 까닭)"로 굳힘. |
| 차단 밖 | 표를 데이터로 다시 세다 v1의 어김 셋을 고침: 10일차 `washer_hand`(손) · `usurer_hand`(손) 이웃 → `fbu`로, 11 · 14일차 `porter_splash` · `throw_bet` 이웃(같은 틀) → 자리 바꿈(T192 ⑥ · T598). D5 2b로 규칙화. 그 결과 평범한 판 27 → 28(11일차 0 → 1), `usurer_hand` 첫날 10 → 11. |

## 검토 대응 (v3 — 실행 중 발견, 사용자 2026-12-22 "planner가 표를 다시 짬")

차단 ID 없음(검토 2회차 뒤 C2 실행 중 발견). 3회차 검토는 아래만 본다.

| 발견 | 고친 자리 |
|---|---|
| 끼우기는 "한 칸씩 밀기"가 아님(`_place`: 둘째 차지 · 밀린 판은 넷째) — 22 · 23일차 앞 셋 평범 둘 | D5 1b(새) · 6절 22 · 23 · 27일차 · W7(새) |
| 6절 손셈이 여러 날 시험에 걸림 — 고친 날 여덟이 W1 한도(여섯)를 넘음 | 6절 "새 목록" · "앞 셋 새"를 실측으로 · "v3에서 바뀐 날" 표 · D5 7 (가)(나)의 폭 · W1을 실측 문 + 멈춤 여덟로 |
| door `same_kind` 28일차 FAIL | 6절 28일차 · "28일차 고침의 손셈" · C2 #1b |
| 바닥 길 19일차 `ms` 빠짐 · `ines.hat_taken` 16일차부터 | D9 실측 줄 · 판단 ② |
| 날 파일 25 → 26 | C2 #1 |
| 실행 중 고친 시험 넷(T158 · T195 ① · T238 · T627) | C2 #6 · W1 ⑤ 예외 · 판단 ④ ⑤ |
| 실측 값(몫 29/90 · 되풀이 · 종류 날 수 · walkpin) | 목표 1 · D2 표 · 6절 "새 표의 셈" · C2 #9 |

## 스토리 갈래에 알릴 파일 (HANDOFF 스토리 알림 블록에 메인이 옮긴다)

| 파일 | 바뀜 | 합칠 때 |
|---|---|---|
| `data/days/day_02~15` · `day_17~19` · `day_21~27` · `day_29` · `day_30` | 목록(6절) | 그쪽 0줄 — 이쪽 그대로 |
| `data/days/day_16` · `day_20` · `day_28`(새) | 새 머리 날 | 그대로 |
| `data/day_schedule.tres` | `ext_resource` 셋 · `days`의 16 · 20 · 28째 칸 | 그쪽의 31일 뒤(+245줄)와 이쪽 세 칸을 함께 — `days`가 한 줄이면 손으로(작업 0 3). 뒤에 `LATE_SLOTS_HASH`를 그 나무의 INFO 값으로 다시 |
| `variants/master_sweep` · `porter_splash` | `door_hint` 한 줄 | `client_name` 바로 아래 |
| `tests/regulars_tests.gd` · `week_tests.gd` · `week2_frame_tests.gd` · `tale_tests.gd` · `twin_alarm_tests.gd` · `story_walk.gd` · `story_walk_main.gd` · `run_story_walk.ps1` · `relay_days_tests.gd`(새) · `run_tests.gd` · `impact.psd1` | D8의 기대 · 걷기 도구 · T623~T627 | 줄 단위로. T409 ⑤는 31~98일만, T598은 꼬리 `tail_2` · `_6` · `_7`의 사본을 받아들임 — 31일 뒤 꼬리를 다시 깔 때 이 두 줄을 본다 |
| `tests/golden/` 걷기 골든 일곱 · `MIX_PINS` | 다시 씀 | 합친 뒤 그 나무에서 한 번 더 쓰고 `MIX_PINS`도 그 나무 값으로(R13g 선례) |

뜻: 1~30일 목록은 규칙 갈래가 가진다. 꼬리 `tail_*`와 31일 뒤 자리는 그대로 — 그쪽이 31일 뒤를 다시 깔 때 `walkrelay`의 31-60 · 61-90 INFO 수를 보고 실패로 올릴 수 있다(E10 · 로드맵 9절).

## 다음 덧계획에 넘기는 것

- **R13i2**(새 판 둘): 쉬운 무장 해제(무장 해제 수 2 · 쉬운 상대 · 3일차 — W6) · 쉬운 관중 앞에서(박수 둘 · 그 판만의 재주 하나 · 12일차까지) — 새 의뢰인(그림 · T510 · T167), 사연 280자 · 두 문단(T117 · T601) · 사연만으로 조건(T572) · 첫 문단에 버릇 귀띔 · 낌새(T621) · T490 줄 · 인물 노트 "나오는 판"(T423 · T425) · 봇(100점 ≥ 30/60 · 30~150초). 자리: **3일차의 `tb`를 새 쉬운 무장 해제로 바꾼다(못 하면 까닭 — W6)**, 쉬운 관중 앞에서는 `mh` 칸 하나(후보 9 · 12일차 — `mh` 일곱 번을 줄임)에. `info_disarm` · `info_flourish`를 실패로 올린다. 바꾼 날도 D5 2(같은 본 조건 둘 없음 · door의 넷째 칸)를 지킨다. 작업 0 4번의 박수 규칙 기록을 받는다. R13b-1 ③의 고름.
- **R13j**(편 고르기): 짝 판은 평범하지 않다(D1) — 1~30일에 새 짝 판이 들어오면 `floor_pair`를 둘로 올릴지.
- **R13k**(가산 · 첫 닿음): `LAZY_EXEMPT`(1 · 12일차)를 판 값으로 풀고 지운다. 몫 25%를 실패로 올릴지.
- **R13m**(점검): 판 R18 물음에 "같은 단골 판이 자주 보이나(`milliner_hold` · `first_blood_usurer` · `legs_only` 일곱씩 · 가스파로)" · "2~4일차가 단조로운가" · "그날의 상대였던 사람이 문밖 의뢰인으로 서는 게 거슬리나(6일차 `dun_master` · 27일차 `dojo_3` × `master_sweep` — 앞 셋 밖, 판단 ① ③)" · "곁 이야기 날 다른 손의 앞 셋(W7)". 규칙 문서 · CLAUDE.md 4장 요약.
- **뼈대(스토리 세션)**: 31일 뒤 `walkrelay` INFO를 맞춘 뒤 실패로, T409 ⑤ · T598 `RECALL_TAIL_OK`의 꼬리.
