# 계획 R13k2 — 진짜 판에 가산 · 첫 닿음 (판 R17의 답 뒤 몫)

- 계획 번호: R13k2 (로드맵 R13의 덧계획 — 같은 번호 R13이라 `/clear` 자리 아님, 200k 규칙만)
- 버전: v1 (2026-12-24)
- 개발 단계: 6단계 끝 뒤 규칙 갈래 · 퀘스트 다양화 — 여섯째 묶음 "의뢰 재미"(로드맵 `docs/plans/R13-commission-play-roadmap.md`). 단계를 넘지 않는다.
- 작업 나무: `C:\godot\bravi-r02b`, 가지 `R13k2-real-touch`(바탕 `44b77062` = R13k 끝)
- 검토: 둘 다(사연 · 갈래 · 값의 무게 — design, 시험 · 걷기 문 · 봇 걸음 — tech)
- **어긋난 점수 V = 70** ← **사용자 답 2026-12-24: "70점"**(선택창 — 72 · 60 · 75 그대로를 물리침, "사용자 결정 필요" ①은 닫힘). 값이 다시 바뀌면 **이 줄만** 고친다. 아래의 모든 "V" · "`band_for(V)`"는 이 줄을 따른다.

## 근거

- 판 R17의 답(2026-12-24, 결정 5522~5524 — `docs/DECISIONS.md` 5149~5151): R17-1 ㄱ ③ 남김(게으른 손의 운 받아들임) · R17-2 ㄱ "뜻대로" 줄 둔다 · R17-3 ㄱ +13 · +10 · +10 그대로 · R17-4 ㄱ 순간 줄 넓혀도 됨 · R17-5 ㄱ 첫 닿음을 진짜 판에 · **R17-6 ㄱ 75는 가볍다** · R17-7 상관없음(첫선 부위 — 계획이 고름) · R17-8 상관없음(귀띔 그대로) · R17-9 ㄱ 손님 말이 까닭을 알림 · R17-10 ㄷ 어긋난 적 없음(75를 겪지 않고 숫자로 판단) · R17-11 ㄴ 두 판은 "조금" 다름(부위만 바꾼 판을 여럿 깔지 않는다 — 메인의 해석) · R17-12 ㄱ(범위 밖).
- 로드맵 321행(R13k 완료 기준 ①~④), 65행(목표 2 — 평범한 판은 "가산 · 첫 닿음 없음"), E1 212~215(가산 값 ≤ 덤 띠 1의 팁 몫), E2 227(봇 문 — 게으른 손 ≤ 10 · 아는 손 ≥ 30 · 평균 30~150초), E3 231~237(75 · 흥정 판 제외 · 첫날과 첫선 ①~③ · 갈래 ㄱ ㄴ ㄷ ㄹ), W1 393(같은 날 같은 가산 종류 ✕ · 아는 손 쌍둥이), W3 395, W6 398(한 판에 새 것 하나 · 덧조건 판에 가산 · 첫 닿음 ✕), 9절 363(스토리 판은 표만).
- 계획 R13k: "가름" 27~41 · D2 표 64~93 · D5 115~126 · "R13k2에 넘기는 것" 239~251. 보고서 `docs/reports/R13k-real-boards.md` 봇 표 90~120.
- 규칙 문서 `docs/rules/commissions.md` 137 · 140 · 142(순간 줄 표) · 145~151(첫 닿음) · 161~166(1~30일 목록).
- 읽은 코드 · 데이터(2026-12-24, `44b77062`):
  - `scripts/commission/first_blood_condition.gd` 19 `@export var first_touch_miss_score := 75`(시험 판 둘은 이 칸을 안 적어 기본값을 따른다), 24 · 64 · 125행의 글이 이 값을 그대로 쓴다.
  - 돈: `DayState.payout()`(`day_state.gd` 141~149) — 보수 몫 `paid = round_div(score·100, 80)`(상한 100), `full_pay_covers_tip = true`라 팁도 `paid`로 `(paid − 70) / 30`. 해냄 · 정산 반응 · `success_flags`는 `score > tip_floor(70)`(`day_state.gd` 883 · `reputation_rules.gd` 121 · `MomentLine.band_for`). 흥정한 판은 `full_pay_score = haggle_full_pay_score = 100`(`day_state.gd` 592).
  - 순간 줄은 줄마다 `band` 칸이 있다(`moment_line.gd` 11) — 구간은 데이터. 지금 T593(`moment_tests.gd` 530)과 T596(`first_touch_tests.gd` 357~363)이 `FIRST_TOUCH_MISSED`를 SUCCESS 구간으로 못 박는다. `first_touch_tests.gd`에는 75가 날것으로 열 군데 남짓(166 · 171~173 · 194 · 207 · 241 · 242~243 `pay75` · 355~356 · 481).
  - 걷기 `tests/story_walk.gd` `board_meta`(166~199): `plain`은 가산 · 첫 닿음을 안 보고, `lazy_a` · `lazy_b`의 `Twin.perfect`에 `commission.intent`를 안 넘긴다(T582는 넘긴다 — `twin_alarm_tests.gd` 129 · 131). `LAZY_EXEMPT [1, 12]`(1262) · `RELAY_SHARE_MAX 31`(1267).
  - 문 자리 사본(`story_tables.gd` 137 · `character_tests.gd` ⑧ 902~911): `first_blood_usurer_pre_exam`(87일차)의 사연 · 한마디 · 조건 · 값은 `first_blood_usurer`와 글자까지 같아야 한다.
  - 덧조건을 지키는 시험: `dance_beat`은 `swap_mod_tests.gd` 21 · 30(R09f), `boar_drive`는 `overlay_tests.gd` 17 · 28(R11) · `score_script_tests.gd` 405~407("물러섬" 줄).
  - 날 목록(1~9일): `first_blood_poor`는 2 · 4 · 5 · 7일차, 2일차 목록에서 1일차 셋을 다 맡은 손에게 남는 손님은 `first_blood_poor` · `legs_only` · `throw_bet` · `first_blood_usurer` 넷(T627 "넷 이상"의 바닥). `return_baker`는 8일차(같은 목록에 `first_blood_usurer` · `feather_cut`). `proxy_challenge`는 9일차(이야기 — 16 · 23일차 되풀이, `week2_frame_tests.gd` 1278~1288).
  - `sequel_tests.gd` 522 · 545: 도전장을 몸통 유효타 한 번으로 100 · 평판 +18로 센다(첫 닿음을 얹으면 바뀌어야 하는 줄).
- 번호: 결정 **5525~5532**, 시험 **T637**(메인이 네 나무 Grep 0 확인). 판 번호는 R18(R13m 뒤).

## 목표와 범위

이 계획이 끝나면 확인할 결과:

1. **첫 닿음이 진짜 판에 선다**: 9일차 `proxy_challenge`(세라피나 × 04, 3단)에 "첫 칼은 다리에"(어긋나면 V). 사연만으로 찾을 수 있다(T572). 봇 60판씩 — 아는 손 first_try ≥ 30 · 100점 ≥ 30 · 평균 30~150초, 게으른 손 둘 100점 ≤ 10.
2. **첫날의 쌍둥이가 깨진다**: 1일차 `feather_cut`(+ 사본 `feather_cut_again`)에 가산 ①(모자로만 +13). 걷기의 `LAZY_EXEMPT`에서 1일차가 빠지고(`[12]`) 1-30 창의 `lazy_a_over` · `lazy_b_over` 0 그대로.
3. **첫 피 판에 가산 ②**: `first_blood_usurer`(+ 문 자리 사본 `first_blood_usurer_pre_exam`)에 ②(세 군데 +10). 봇 60판씩 E2 문.
4. **평범한 판 몫**: 걷기가 가산 · 첫 닿음 판을 평범에서 빼고(목표 2의 뜻), 1-30 창의 몫이 25 이하면 25를, 넘으면 잰 값을 실패 문으로.
5. **같은 날 같은 가산 종류 없음 · 아는 손 쌍둥이 · 사본의 칸**: 새 시험 T637.
6. **어긋난 점수 V**: 첫 닿음 판 셋(진짜 하나 · 시험 둘)이 V로, 순간 줄은 `band_for(V)` 구간에서 첫 줄이 `FIRST_TOUCH_MISSED`.
7. **갈래 표가 닫힌다**: 첫 피 판 규칙 몫 일곱 · 12일차 둘 · 1일차 깃털의 고른 갈래와 까닭(D1), 뼈대 몫 열둘은 권고만(알림).

범위 밖: 31일 뒤 판 · `STORY_PENDING` 판 · `story/` 판(0줄 — 문 자리 사본 하나는 D4의 예외, 메인이 대신 고름 ②), 새 조건 타입 · 새 화면 코드, 가산 ③을 진짜 판에(D1), 순간 줄을 안 고치는 판에 넓히기 · 무장 해제 30일 셋(R13k3 — 끝 절), 귀띔 글(R17-8 그대로).

## 설계 결정

### D1 — 갈래 표 (5525)

| 판 | 날 · 상대 | 갈래 | 까닭 |
|---|---|---|---|
| `first_blood` · `first_blood_again` · `first_blood_pre_gown` | 1~27 · 01 | **ㄴ**(박음 — T636 ①) | E3 ① |
| `feather_cut` · `feather_cut_again` | 1~8 · 01 1단 | **ㄷ ① 모자로만 +13** | 첫날의 쌍둥이를 클라라 쪽이 깸(E3 ①). ③은 바르톨로에게서 게으른 손이 46/60(BACKLOG R13d-1)이라 첫날의 깨기가 안 된다. 시험 판 `r13d_intent_hat`과 상대 · 무대 · 조건 · 값이 같아 60/0이 옮겨 온다 |
| `first_blood_poor` | 2 · 4 · 5 · 7 · 01 | **ㄴ** | ㄱ이면 2일차 목록에서 빼야 하는데(T636 ②) 그러면 2일차가 손님 셋(T627 문다) — 판을 새로 들여야 함. ㄷ은 토마소가 "가진 건 이게 전부"라 더 줄 말이 안 선다. 바르톨로의 손등은 first_try 36/60(첫 빈틈의 6할)이라 첫선에도 안 맞는다 |
| `proxy_challenge` | 9(16 · 23 되풀이) · 04 3단 | **ㄱ 첫 닿음 다리** | 1~30일 흥정 0인 첫 피 판 둘 가운데 하나(나머지 poor는 위). 첫선은 3일차 뒤 · 쉬운 부위(몸통 · 다리 — E3 ②, 몸통 하나는 T596이 막음) → 다리. 봇: 다리 60/60 · 49.6초, 손등 60/60이지만 평균 27.3초로 봇 문 30초 밑 |
| `first_blood_usurer` (+ `_pre_exam`) | 2~29 · 03 1~6단 | **ㄷ ② 세 군데 +10** | 흥정 5라 ㄱ 막힘(E3) · 2 · 3일차 목록이라 ㄱ도 T636 ②. 봇 53/60(1단 · 6단). 사연의 버릇 귀띔("칼이 세 번 스치면 성나서 뛰어든다")과 맞물려, 세 군데를 고루 스치려면 그 돌진을 받아야 한다 — 일부러 둔 긴장. 1~30일 평범한 판 반복 최대(7번)라 몫 25%의 가장 큰 열쇠 |
| `return_baker` | 8 · 02 5단 | **ㄴ** | 8일차 목록에 ①(`feather_cut`) · ②(`first_blood_usurer`)가 이미 있어 W1(T637 ①). ③은 진짜 판에 안 얹는다(아래). ㄱ은 흥정 1을 꺼야 하고 9일차 도전장과 이틀 내리 첫 닿음이 된다(R17-11). ㄴ의 조건(앞 셋에 기본 판 하나)은 걷기의 `plain_over` 문이 이미 센다 |
| `dance_beat` | 12 · 05 | **그대로**(덧조건 판 — 평범도 아님) | ㄱ · ㄷ은 덧조건(버릇 부르기 금지)을 빼야 하고 그 덧조건은 R09f의 바꿈(`swap_mod_tests.gd` 21 · 30)이 지킨다. ㄹ도 R09f를 되돌림 |
| `boar_drive` | 12 · 09 | **그대로** | 덧조건(물러섬 금지)이 R11의 바꿈(`overlay_tests.gd` 17 · 28 · `score_script_tests.gd` 407). 그래서 `LAZY_EXEMPT`에 12일차가 남는다(까닭을 주석에) |

- **가산 ③은 진짜 판에 얹지 않는다**: R17-1은 ③을 "남긴다"(시험 판)였고, 게으른 손이 상대 열셋 모두에서 14~60/60을 받는다(R13d-1) — 진짜 판에서는 가산이 손을 가르지 못한다. 그래서 R13d-2(장기 판과 ③ 판의 거리)는 해당하는 판이 없어 닫는다. ③을 진짜 판에 얹는 계획이 그 T줄을 함께 세운다(R13m의 규칙 줄).
- **판의 "하나에 새 것 하나"**(W6): 넷 모두 덧조건 · 덤 · 짝 0을 지금 데이터로 확인함(T590 · T596이 문다).

### D2 — 어긋난 점수 V (5526, 사용자 답)

- `first_blood_condition.gd` 19의 기본값을 V로, `first_touch_tests.gd`에 상수 `MISS_SCORE := V` 하나를 두어 날것의 75 열 군데 남짓을 그 상수로(241행의 `success` 기대는 `MISS_SCORE > economy.tip_floor`). 판 데이터에는 값을 적지 않는다 — 진짜 판 · 시험 판 둘이 같은 값을 따른다(연습과 하루가 다른 값이 되지 않게, R17-6이 시험 판에서 나온 답).
- 순간 줄의 구간은 `MomentLine.band_for(V, tip_floor)`: V > 70이면 SUCCESS, V ≤ 70이면 PARTIAL. T593(`moment_tests.gd` 530)은 "SUCCESS 구간"을 "`band_for(그 판의 miss score)` 구간"으로, T596(`first_touch_tests.gd` 357~363)은 "첫 SUCCESS 줄"을 "그 구간의 첫 줄"로 고친다. 그러면 V가 바뀌어도 시험 코드는 그대로다.
- V ≤ 70일 때 판 데이터의 `FIRST_TOUCH_MISSED` 줄에 `band = 1`(PARTIAL) 한 줄 — 시험 판 둘 · `proxy_challenge`. V > 70이면 그 줄을 안 적는다(기본 SUCCESS). 이것은 V를 따라 저절로 정해지는 값이라 구현자가 V 줄만 보고 고른다.
- 머리 유효타와 어긋남이 겹친 판(min(40, V) — PARTIAL)은 V ≤ 70이면 `FIRST_TOUCH_MISSED` 줄이 판의 `partial_line`(얼굴 이야기)보다 먼저 선다. 결과판 내역(`explain`)이 머리 줄을 따로 내니 받아들인다(W3).
- 되돌리기 쉬움: 값 한 줄 · 상수 한 줄 · band 줄 셋.

### D3 — `feather_cut` · `feather_cut_again`의 가산 ① (5527)

- `intent`: `kind = 0`(ONLY_PART) · `part = 1`(모자) · `tip_bonus = 13`(`r13d_intent_hat`과 같은 꼴 — 13 ≤ ⌈25/2⌉). 두 판에 같은 값(T598 · T637 ③).
- 순간 줄: 지금의 ONLY_PART 줄(key 2)을 INTENT_DONE 줄(key 0)로 바꾼다 — 모자만 닿은 판은 가산을 지킨 판이라 INTENT_DONE이 늘 먼저 서서 ONLY_PART 줄은 닿을 데가 없어진다. 글은 T593을 이미 지난 시험 판의 줄을 그대로 쓴다: 「칼끝이 거의 모자에만 닿았다면서요. 그 사람 체면만 구겨졌겠네요. 약속대로 더 얹었어요.」 BIG_FINISH 줄(key 5)은 둘째로 남는다. 두 판의 줄이 같다(T598).
- 사연(둘째 문단 — 두 판 글자까지 같게, 첫 문단 0줄):
  - 전: 「칼을 쳐내거나 아주 무너뜨린 뒤에야 모자에 손이 닿을 거예요. 그 사람은 찌르기는 금방 거둬들이지만 베고 나면 한참 허우적대요.」
  - 후: 「칼을 쳐내거나 아주 무너뜨린 뒤에야 모자에 손이 닿을 거예요. 그 사람은 찌르기는 금방 거둬들이지만 베고 나면 한참 허우적대요. **칼끝이 모자만 스치게 해 주시면 더 얹어 드릴게요.**」
  - 글자 수(+29, 어림): `feather_cut` 218 → 약 247, `feather_cut_again` 227 → 약 256(≤ 280 — T117). T572: "더 얹"(BONUS) · "모자"(뜻 부위) · "만 스치"(INTENT_ONLY) — 귀띔 문장 밖.

### D4 — `first_blood_usurer` (+ `_pre_exam`)의 가산 ② (5528)

- `intent`: `kind = 1`(SPREAD) · `spread_parts = 3` · `tip_bonus = 10`(10 ≤ ⌈20/2⌉). 칸 이름은 `r13d_intent_spread.tres`를 따른다(작업 0 ①).
- 순간 줄(새 `moment_lines` 한 줄 — SUCCESS, INTENT_DONE): 「세 군데나 스쳐 망신을 줬다지? 그 꼴 좀 볼만했겠소. 약속대로 더 얹었소.」(42자 어림)
- 사연(둘째 문단 끝에 한 문장, 첫 문단 0줄):
  - 전: 「듣자니 그 멋쟁이는 한 걸음 물러섰다가 단번에 뛰어들어 찌른다더군.」
  - 후: 「듣자니 그 멋쟁이는 한 걸음 물러섰다가 단번에 뛰어들어 찌른다더군. **세 군데를 고루 스쳐 망신을 준 뒤에 끝내면 더 얹어 드리지.**」
  - 글자 수(+36, 어림): 약 165 → 약 201. T572: "더 얹" · "세 군데" · "스쳐" — 귀띔 문장("칼이 세 번 스치면…")은 첫 문단이라 셈 밖.
- **문 자리 사본 `first_blood_usurer_pre_exam`**(87일차): `character_tests.gd` ⑧이 사연 · 한마디 · 조건 · 값을 S0과 글자까지 같게 요구하므로 **같은 문장 · 같은 `intent` · 같은 `moment_lines`**를 넣는다. 31일 뒤 판이지만 "뼈대 자리 · 규칙 값"(R13k D2) — 선례는 `first_blood_pre_gown`이 `first_blood`의 순간 줄을 따른 것(R13e · `moment_tests.gd` 401~407). 메인이 대신 고름 ②.
- `first_blood_usurer_s1_kept` · `s1_failed`(34~, 뼈대)는 0줄 — 알림에 권고.

### D5 — `proxy_challenge`의 첫 닿음 (5529)

- 조건: `first_touch_parts = Array[int]([5])`(다리). `first_touch_miss_score`는 적지 않는다(D2). 흥정 0 · 덧조건 · 덤 · 짝 0 그대로.
- 순간 줄(새 `moment_lines` 한 줄, key 8 `FIRST_TOUCH_MISSED`, 구간 `band_for(V)`):
  - V ≤ 70(PARTIAL): 「이기긴 하셨지요. 허나 첫 칼이 다리를 비껴갔으니 반쯤만 이긴 걸로 적겠습니다.」(45자 어림)
  - V > 70(SUCCESS): 「이기셨군요. 허나 첫 칼은 다리가 아니었지요. 그 대목도 장부에 적겠습니다.」(40자 어림)
- 사연(둘째 문단, 첫 문단 0줄):
  - 전: 「저는 한 기둥에서 높이만 바꿔 찌릅니다. 숨길 것도 없지요. 얼굴은 서로 두기로 하지요. 기록해 두겠습니다.」
  - 후: 「저는 한 기둥에서 높이만 바꿔 찌릅니다. 얼굴은 서로 두기로 하지요. **첫 칼은 제 다리에 대 보시지요. 못 대시면 주머니를 덜겠습니다.** 기록해 두겠습니다.」
  - 글자 수: 약 241 → 약 266(−11 "숨길 것도 없지요." · +36). 세라피나는 상대이자 의뢰인이라 "제 다리". T572: "첫 칼"(FIRST_TOUCH) · "다리에"(부위) · 머리 말 "얼굴" 그대로. 280을 넘으면 「못 대시면 주머니를 덜겠습니다.」 → 「못 대면 덜 드립니다.」(−7).
- 시험 줄: `first_touch_tests.gd` `REAL_TOUCH_TABLE = ["variants/proxy_challenge"]`. `sequel_tests.gd` 522 · 545의 도전장 기록을 `[[H, DT.Part.LEGS]]`로(첫 칼이 다리 · 유효타 — 100 · 평판 +18 그대로), 머리 줄(40)은 그대로.
- 귀띔 `opening_hint`("첫 칼은 다리에")는 그대로 선다(R17-8).

### D6 — 걷기: 평범 · 쌍둥이가 가산 · 첫 닿음을 본다 (5530)

- `story_walk.gd` `board_meta`: ① `plain`에 "`commission.intent == null`이고 본 조건의 `first_touch_parts`가 빔"을 더한다(로드맵 65행 — 목표 2의 평범한 판은 가산 · 첫 닿음 없음) ② `lazy_a` · `lazy_b`의 `Twin.perfect`에 `commission.intent`를 넷째 인자로(T582와 같은 셈 — 로드맵 64행 "만점 = 100 + 가산까지").
- `LAZY_EXEMPT = [12]`. 주석: "12일차는 boar_drive · dance_beat가 둘 다 이야기 머리이고 덧조건 판(R09f · R11 바꿈 — 가산 · 첫 닿음을 못 얹음, R13k2 5530)".
- 몫 문: 확인 ②가 잰 1-30 창 `share`(always · door 가운데 큰 값) S가 **S ≤ 25면 `RELAY_SHARE_MAX = 25`**(로드맵 목표 — 실패 문), **S > 25면 `RELAY_SHARE_MAX = S`**(래칫 — 25까지는 R13k3 · R13m). 어림: always 31%에서 깃털(1일차) · 도전장(9일차) · 대금업자(앞 셋 반복 최대 7) 몫이 빠지면 약 21%.
- T626(`twin_alarm_tests.gd`)에 `board_meta` 반증 셋: 평범한 첫 피 사본 → `plain` 참 · 같은 사본에 `intent`(②) → `plain` 거짓 · `first_touch_parts = [LEGS]` → `plain` 거짓 · `feather_cut` 사본(①) → `lazy_a` 거짓.
- `MIX_PINS`의 평범 · 반복 핀이 내려가면 잰 값으로 맞춘다(래칫 — 올라가는 쪽은 실패 그대로).

### D7 — T637: 가산 · 첫 닿음의 하루 (5531)

새 시험 **T637**(`tests/intent_tests.gd`, "가산 · 첫 닿음의 하루: 같은 날 목록에 같은 종류 둘 없음 · 아는 손 쌍둥이 · 사본 · 문 자리 사본의 칸이 S0과 같음"):

1. `data/day_schedule.tres`의 1~30번째 날 목록(플래그로 거르기 전 전부 — 문밖까지 보이니 앞 셋보다 엄하게)마다, 가산이 있는 판의 종류(`kind`, ①은 부위까지)와 "첫 닿음" 판이 둘 이상이 아니다.
2. 아는 손 쌍둥이(로드맵 W1): 같은 날 목록에 함께 서는 가산 · 첫 닿음 판 X · Y마다 X의 아는 손 대본이 Y를 만점(`Twin.perfect(..., Y.intent)`)으로 만들지 않는다. 대본(`twin_scripts.gd`의 events 꼴): ① 부위 p — p 스침 × 자세 칸, p 유효타 / ② n — 칼 든 팔 · 다리 · 몸통 · 칼 든 손 가운데 앞 n곳을 돌며 스침 × 자세 칸, 몸통 유효타 / 첫 닿음 p — p 스침 하나, 칼 든 팔 스침 × (자세 칸 − 1), 몸통 유효타.
3. 기억 사본(T598의 `RECALL_COPIES`)과 문 자리 사본(`DOOR_SLOTS`의 `before`)은 S0과 `intent`(종류 · 부위 · 곳 수 · 값)와 `first_touch_parts` · `first_touch_miss_score`가 같다.
4. 반증(사본만): 8일차 목록에 ① 판을 하나 더 넣은 가짜 목록 → ①이 문다 · `feather_cut` 사본의 `tip_bonus = 12` → ③이 문다 · `first_blood_usurer` 사본에 ①(모자)을 얹고 같은 날 `feather_cut`과 둠 → ②가 문다(모자만의 대본이 모자 판을 만점으로 — 단 첫 피 판이 모자 유효타를 피로 치는지는 구현자가 보고, 안 치면 이 반증을 `feather_cut` 둘로 바꾼다). 바탕(지금 목록)은 어김 0을 먼저 단언.
- 도우미는 날 목록을 인자로 받는 순수 함수(`_day_problems(day_n: int, boards: Array[Commission]) -> Array[String]`)로 본 줄과 반증이 같은 길을 탄다(T636 꼴).

### D8 — 봇 60판 (5532)

걸음 열(모두 `-Opening 3 -Nine -Runs 60 -Early 0.2`, 판 데이터 그대로 — `-AddIntent` · `-AddTouch` 없음). `verify.ps1`의 걸음 표(548~589 꼴)와 출력 거름(701~705 꼴 — `^(stat|score|parts|intent|touch|moment),`)에 한 줄씩.

| 걸음 | 판 | 인자 | 문 |
|---|---|---|---|
| `r13k2feather` | `feather_cut.tres` | `-Tier 1 -Moments -Counter hand -Finisher top` | `intent` kept ≥ 30 · 평균 30~150초 · `moment` fired `intent_done` ≥ 30 |
| `r13k2feather5` | 같음 | `-Tier 5` 나머지 같음(7 · 8일차 목록의 단) | kept ≥ 30 · 평균 30~150초 |
| `r13k2featherlazy` | 같음 | `-Tier 1 -Moments -Counter arm -Finisher top` | kept ≤ 10 · `moment` 줄은 적기만(R13k-4) |
| `r13k2usurer1` | `variants/first_blood_usurer.tres` | `-Tier 1 -Moments -Counter spread` | kept ≥ 30 · 평균 30~150초 |
| `r13k2usurer6` | 같음 | `-Tier 6` 나머지 같음(29일차) | kept ≥ 30 · 평균 30~150초 |
| `r13k2usurerlazy` | 같음 | `-Tier 1 -Moments -Counter arm -Finisher top` | kept ≤ 10 |
| `r13k2proxylegs` | `variants/proxy_challenge.tres` | `-Tier 3 -Moments -Counter low -Finisher low` | `touch` full ≥ 30 · first_try ≥ 30 · 평균 30~150초 |
| `r13k2proxyarm` | 같음 | `-Tier 3 -Moments -Counter arm -Finisher top` | full ≤ 10 · `moment` fired `first_touch_missed` 적음(R13k-4) |
| `r13k2proxythrust` | 같음 | `-Tier 3 -Counter thrust` | full ≤ 10 |
| `r13k2proxylate` | 같음 | `-Tier <23일차의 단>` · 다리 손(작업 0 ③이 04의 `tiers` `from_day`로 고름 — 3과 같으면 이 걸음은 뺀다) | `r13k2proxylegs`와 같음 |

- 못 넘는 판: 그 판의 칸(가산 · 첫 닿음)을 되돌리고(데이터 · 사연 · 순간 줄 · T582 줄) 보고서에 수, 메인이 사용자에게 묻는다(R13f D5 선례). 다른 판은 그대로 커밋.

## 작업 목록

| # | 대상 | 할 일 | 완료 확인 |
|---|---|---|---|
| 0 | 읽기만 | ① `data/trials/r13d_intent_spread.tres`에서 ②의 칸 이름(`spread_parts` 등) ② `twin_scripts.gd`의 events 꼴 · `RECALL_COPIES`가 있는 파일 ③ `opponent_04.tres` `tiers`의 `from_day` — 9 · 16 · 23일차의 단 ④ `first_touch_tests.gd` · `moment_tests.gd`에서 75 · "SUCCESS 구간"이 박힌 줄 전부를 Grep | 보고서 "작업 0"에 네 줄 |
| 1 | `scripts/commission/first_blood_condition.gd` 19 · `tests/first_touch_tests.gd` | 기본값 V(D2) · 상수 `MISS_SCORE` · 날것의 75 전부 · 241행 기대 · 357~363 "구간의 첫 줄" | T595 · T596 PASS |
| 2 | `data/trials/r13f_touch_legs.tres` · `_hand.tres` | V ≤ 70이면 `moment_1`에 `band = 1`(D2) | T593 · T596 PASS |
| 3 | `data/commissions/feather_cut.tres` · `variants/feather_cut_again.tres` | D3(intent · 순간 줄 · 둘째 문단) | T572 · T590 · T593 · T598 · T117 PASS, 글자 수 보고 |
| 4 | `variants/first_blood_usurer.tres` · `variants/first_blood_usurer_pre_exam.tres` | D4(intent · 순간 줄 · 둘째 문단 — 두 판 같게) | T572 · T590 · T593 · `character_tests` ⑧ PASS |
| 5 | `variants/proxy_challenge.tres` · `tests/first_touch_tests.gd` 34 · `tests/sequel_tests.gd` 522 · 545 | D5 | T596(표 하나) · T636 ②③(INFO가 실제 단언으로) · T572 · sequel PASS |
| 6 | `tests/moment_tests.gd` | `REAL_TABLE`에 `first_blood_usurer` · `first_blood_usurer_pre_exam` · `proxy_challenge`, 530행 구간(D2) | T593 PASS |
| 7 | `tests/twin_alarm_tests.gd` | T582 목록에서 A: `feather_cut` · `variants/feather_cut_again` · `variants/first_blood_usurer` · `variants/first_blood_usurer_pre_exam` · `variants/proxy_challenge`, B: 뒤의 셋을 뺌(실패 글이 내는 목록과 대조) · T626 반증 셋(D6) | T582 · T626 PASS |
| 8 | `tests/intent_tests.gd` | T637(D7) | T637 PASS · 반증 셋이 문다 |
| — | **커밋 C1**(데이터 · 값 · 시험) — 확인 ① 뒤. 여기서 끊을 수 있다(C2는 C1 위에서만) | | |
| 9 | `tests/story_walk.gd` | D6(`board_meta` 둘 · `LAZY_EXEMPT [12]` · 주석) | 확인 ②의 walkrelay 줄 |
| 10 | `tests/story_walk.gd` 1267 · `MIX_PINS` | 확인 ②의 `share` S로 D6의 규칙대로 · 내려간 핀 맞춤 | 확인 ③ OK |
| 11 | `tests/verify.ps1` | D8 걸음 열(또는 아홉) · 거름 한 줄 | 확인 ②에 걸음마다 줄 |
| 12 | 골든 | 걷기 · 이벤트 골든이 diff면 까닭(가산의 팁 — 1일차 · 대금업자 날)을 확인하고 다시 씀(R13i의 다시 쓰기 차례) | 확인 ③ same |
| — | **커밋 C2**(걷기 · 봇 · 골든) | | |
| 13 | 문서 | 아래 "문서" | — |
| — | **커밋 C3**(문서 — 메인) | | |

**걸릴 수 있는 시험**(R13j-4 — 미리): T117 · T572 · T582 · T590 · T593 · T595 · T596 · T598 · T626 · T636 · `character_tests` ⑧ · `sequel_tests`(도전장 줄) · `client_line_tests`(31 · 38 — 한마디 길이) · `day_tests` 1004 · 1491(한마디 · 돈 INFO) · `score_script_tests` T490(깃털 · 대금업자 줄의 팁) · `reputation_tests` 34 · `chapter_tests` 703 · `week2_frame_tests` 1278~1288(도전장 되풀이) · UI 찍기(아래).

## 확인 (verifier — 메인은 요약만 받는다)

| # | 언제 | 명령(한 줄) | 기대 요약 |
|---|---|---|---|
| ① | 작업 1~8 뒤 | `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-r02b\tests\check.ps1 -Turn rules -Budget 240 -TestJobs 2` | `CHECK: OK`(`PARTIAL`이면 같은 명령 다시). tests ALL PASS. UI는 DIFF가 아래 목록 안이면 기대 |
| ② | 작업 9 · 11 뒤 | `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-r02b\tests\check.ps1 -Turn rules -Budget 240 -TestJobs 2 -Long -Bots r13k2feather,r13k2feather5,r13k2featherlazy,r13k2usurer1,r13k2usurer6,r13k2usurerlazy,r13k2proxylegs,r13k2proxyarm,r13k2proxythrust,r13k2proxylate` | 걸음마다 OK. verifier는 `touch,` · `intent,` · `moment,` 줄을 **그 걸음이 실제로 돈 실행의 `logs:` 폴더에서 Grep**해 D8의 문과 함께 전한다(캐시에는 안 남음 — BACKLOG R13k-2). 걷기: `walkrelay,always,1-30,lazy_exempt,-,INFO`(1일차 없음) · `lazy_a_over,0` · `lazy_b_over,0` · `share,<S>` 두 손. `RELAY_SHARE_MAX`가 아직 31이라 몫은 OK |
| ③ | 작업 10 · 12 뒤 | ②와 같은 명령에서 `-Bots` 뺌 | `CHECK: OK` · storygold · storylong same(다시 쓴 뒤) · `share` OK(새 한도) |

- **UI DIFF 기대 목록**: `feather_cut`을 쓰는 결투 · 결과판 장(조건 글에 "뜻대로: …" 줄 — `ui_shots.gd` 800~863), `first_blood_usurer` · `feather_cut`이 든 카드 장, `counter-proxy-challenge`(사연 266자 · 조건 글). 목록 밖 DIFF는 멈춤. 목록 안 장은 메인이 새 `sonnet` 하위 에이전트에게 "말풍선 · 카드 3줄 · 조건 글이 넘치는가"만 묻는다(R13k-3의 일부를 닫음).
- 못 넘으면: 봇 문은 D8 끝, 걷기 문은 W2.

## 문서 (C3 — 메인)

- `docs/DECISIONS.md` 5525~5532(D1~D8 — 잰 값으로: 글자 수 · S · 봇 표 · 23일차의 단).
- `docs/rules/commissions.md`: 137행 `FIRST_TOUCH_MISSED`의 구간을 "`band_for(miss score)`", 142행 줄 얹은 판에 `first_blood_usurer` · `_pre_exam` · `proxy_challenge`, 146 · 149행 75 → V, 151행 진짜 판 `proxy_challenge`(다리 · 9일차), 162행 "예외 1 · 12일차" → "예외 12일차(덧조건 판 둘 — R13k2)", 165~166행 몫(25 실패 문 또는 S 래칫).
- 로드맵 E3 232 · 233행의 75 → V(돈 줄은 아래 표의 V 줄로).
- `docs/BACKLOG.md`: R13d-2 · R13f-2 · R13f-4 · R13e-3 · R13i-1 · R13i-3 · R13j-3 · R13k-1 · R13k-4에 아래 표의 끝맺음 한 줄씩.
- `docs/PROGRESS.md` 끝 · 보고서 `docs/reports/R13k2-real-touch.md`(갈래 표 · 봇 표 · S · 글자 수) · `docs/HANDOFF.md` 규칙 갈래 문단(다음은 R13k3 또는 R13m — 끝 절) · 스토리 알림 블록(아래 절). CLAUDE.md 0줄(R13m).

## R13k가 넘긴 것 · BACKLOG의 이 계획 몫

| R13k "넘기는 것"(239~251) / BACKLOG | 이 계획 |
|---|---|
| 1일차 `feather_cut` ① 또는 ③ · 사본 · INTENT_DONE 줄 · 사연 | **한다** ①(D3) |
| 첫 피 판 ②(`first_blood_usurer` · `return_baker`) · W1 | **한다** 대금업자 ②(D4) · W1은 T637 / 제빵사는 ㄴ(D1) |
| 첫 닿음을 진짜 판에 · `REAL_TOUCH_TABLE` · poor를 2일차에서 뺄지 | **한다** 도전장 다리(D5) / poor는 ㄴ · 2일차 그대로(D1) · 귀띔 그대로(R17-8) · 75 → V(D2) |
| 흥정 판에 첫 닿음을 주려 흥정을 끌지(R13k-1 ⓐ) | **안 함** — 흥정 0인 도전장으로 충분, 흥정을 끄면 손님 값이 바뀐다 |
| `dance_beat` · `boar_drive`(R13k-1 ⓑ) | **안 함 — 그대로**(D1, 덧조건은 R09f · R11의 바꿈) |
| `LAZY_EXEMPT` 1 · 몫 25% · 무장 해제 30일 셋(R13i-1 · R13i-3 · R13j-3) | **한다** 1일차 풀기 · 몫 문(D6) / 12일차는 남김(까닭 주석) / 무장 해제 셋은 **R13k3**(새 판 또는 ㄹ — 바르톨로는 T404가 꽉 참) |
| R13d-2 | **닫음** — ③을 진짜 판에 안 얹어 해당 판 0(D1) |
| 진짜 판에 순간 줄 넓히기(R17-4) · R13e-3 · R13k-4 | **바꾸는 판만**(깃털 둘 · 대금업자 둘 · 도전장) 줄과 빈도(게으른 손 포함 — D8). 다른 1~30일 판은 **R13k3** |
| 완료 기준 ① ③ · 갈래 표의 빈칸 | **한다**(목표 2 · 4 · D1 · D8) |
| R13f-2(몸통 · 팔 하나 · 모자 판 · 흥정 줄 · 31일 뒤 점수) | 닫음 — 몸통 · 팔 하나와 모자는 T596이 그대로 막음, 흥정 줄은 T636 ③, 31일 뒤는 같은 V(클래스 기본값) · 흥정 판 비권고(알림) |
| R13f-4 | 닫음 — 진짜 판 도전장 3단(+ 23일차 단)을 잼 |

## 위험

- **W1 봇 문 미달**(특히 `r13k2usurer6` — 로렌초 6단, `r13k2feather5` — 바르톨로 5단): D8 끝 — 그 판만 되돌리고 묻는다. 깃털이 되돌려지면 `LAZY_EXEMPT` 1도 되돌린다(D6은 그대로 — 셈이 맞아질 뿐).
- **W2 걷기 문**: 1일차 풀기 뒤 다른 날 `lazy_*_over`가 1 이상이면(가산을 넘겨서 생기는 일은 없어야 함 — 넘김은 만점을 줄이기만 한다) 원인 날을 보고하고 멈춤. `share` 문은 확인 ②의 값으로만 정하니 어긋남이 없다.
- **W3 V ≤ 70의 줄 겹침**: 머리 + 어긋남 판에서 순간 줄이 얼굴 대신 첫 칼을 말한다(D2). design이 막으면 도전장 · 시험 판의 PARTIAL 줄을 "첫 칼도 어긋나고 …" 꼴로 둘을 다 품게 고친다(데이터만).
- **W4 문 자리 사본을 고침**(87일차 판): 스토리 나무의 같은 파일과 합칠 때 겹친다 — 알림에 적음. 메인이 "31일 뒤 0줄"을 엄하게 지키면 D4 전체를 ㄴ으로 바꾸고(대금업자 0줄), 몫 문은 래칫만(약 29% 어림).
- **W5 골든 · UI가 여러 장 바뀜**: 까닭이 가산의 팁 · "뜻대로" 줄 · 사연뿐인지 diff로 본 뒤 다시 씀(커밋에 까닭).
- **W6 봇 시간**(이 컴퓨터 — BACKLOG R13i2-4): 걸음 열 × 60판. 줄이려면 `r13k2feather5` · `r13k2proxylate`를 먼저 뺀다(같은 판의 다른 단).

## R13k3에 넘길 것 (이 계획이 크면 여기서 끊는다)

- 순간 줄을 고치지 않은 1~30일 판에 넓히기(R17-4 — 판마다 열쇠 · 빈도, R13k-4의 나머지).
- 무장 해제 30일 셋(R13i-1 · R13j-3) — 바르톨로는 T404가 꽉 차 다른 상대의 판 또는 ㄹ(예: 8일차 `return_baker` → 무장 해제 — "쥔 칼을 놓지 마십쇼"의 말이 이미 있음).
- `share`가 25를 넘었으면 남은 몫.

## 스토리 나무에 알릴 것 (메인이 HANDOFF 스토리 알림 블록에)

"R13k2가 진짜 판에 가산 · 첫 닿음을 얹었다(판 R17의 답 뒤) — ① 어긋난 첫 닿음의 점수가 75 → V(`FirstBloodCondition.first_touch_miss_score`의 기본값). 그쪽 2막 판에 첫 닿음을 얹으면 같은 V를 따르고, 흥정 판이면 V% · 팁 0(전액 기준 100)이라 **흥정 판에는 얹지 않기를 권한다**. 순간 줄 `FIRST_TOUCH_MISSED`는 `band_for(V)` 구간(V ≤ 70이면 PARTIAL). ② 고친 파일(합칠 때 겹침): `scripts/commission/first_blood_condition.gd` 한 줄 · `data/commissions/feather_cut.tres` · `variants/feather_cut_again.tres` · `variants/first_blood_usurer.tres` · **`variants/first_blood_usurer_pre_exam.tres`(87일차 문 자리 — S0을 따름, `character_tests` ⑧)** · `variants/proxy_challenge.tres` · `data/trials/r13f_touch_*` · 시험 `first_touch_tests` · `intent_tests`(T637) · `moment_tests` · `twin_alarm_tests`(T582 목록에서 다섯 줄 뺌) · `sequel_tests` · `story_walk.gd`(`board_meta` — 가산 · 첫 닿음 판은 평범 아님 · 쌍둥이가 가산을 봄, `LAZY_EXEMPT [12]`, `RELAY_SHARE_MAX`) · `verify.ps1` · 골든. ③ 새 T637 — 1~30일 같은 날 목록에 같은 가산 종류 · 첫 닿음 둘 없음, 기억 · 문 자리 사본의 칸이 S0과 같음. 그쪽이 1~30일 판에 가산을 얹으면 문다. ④ `first_blood_usurer`에 가산 ② — S1 사본 `first_blood_usurer_s1_kept` · `s1_failed`(34~)는 그쪽 글이라 0줄(권고: ㄴ — 같은 가산이 되풀이되면 아는 손이 굳는다, W1). ⑤ 첫 피 판 가운데 그쪽 몫 열둘의 권고: `count_toll`(23 · 흥정 2) ㄴ · `fathers_sword_2`(24 · 연계) ㄴ · `first_blood_usurer_s1_kept` · `s1_failed` ㄴ · `veteran_1`(36 · 덧조건) 그대로 · `town_gown_1`(38) ㄴ(ㄱ은 흥정을 끌 때만) · `wedding_2`(61) ㄷ ②(그날 목록에 ②가 없으면 — T637) 또는 ㄴ · `relic_1`(62 · 덤) ㄴ · `draper_awning`(63) ㄷ ② 또는 ㄴ · `customs_dice`(72 · 덤) ㄴ · `physician_3`(74 · 덧조건) 그대로 · `story/market_silvio` ㄴ. ③(큰 칼질)은 진짜 판에 얹지 않기를 권한다(게으른 손이 상대 열셋에서 14~60/60). ⑥ 합친 뒤 걷기 골든 · `run_event_digest.ps1 -Write`를 한 번(가산의 팁으로 돈 줄이 바뀜)."

## 사용자 결정 필요

**① 어긋난 첫 닿음의 점수 V**(R17-6 "가볍다" — 메인이 검토 앞에 묻는다. 답은 이 파일 머리의 V 줄 하나만 바꾼다). 돈은 전액 기준 80 · 팁 문턱 70(`payout()` 어림), 평판 예는 9일차 도전장(해냄 5 · 이김 2, 그날 배율 200% — `sequel_tests.gd` 548의 +18).

| V | 보수 | 팁 | 도전장(보수 50 · 팁 25)의 돈 | 해냄(평판 · 기억 플래그 · 해낸 수) | 정산 반응 · 순간 줄 | 도전장 평판 | 흥정한 판(31일 뒤 참고) |
|---|---|---|---|---|---|---|---|
| 100(바란 곳) | 100% | 100% | 75 | ✓ + 흠 없이 | 좋음 | +18 | 100% · 100% |
| 75(지금) | 94% | 80% | 67 | ✓ | 좋음 · SUCCESS 줄 | +14 | 75% · 17% |
| **ㄱ 72** | 90% | 67% | 62 | ✓ | 좋음 · SUCCESS 줄 | +14 | 72% · 7% |
| **ㄴ 70**(권고) | 88% | 60% | 59 | ✗(이김만 남음) | 아쉬움 · PARTIAL 줄 | +4 | 70% · 0% |
| **ㄷ 60** | 75% | 17% | 42 | ✗ | 아쉬움 · PARTIAL 줄 | +4 | 60% · 0% |

- ㄱ 72: 돈만 조금 무거워지고 "해낸 일"은 그대로 — 고칠 곳이 값 둘뿐. 숫자로 "가볍다"였다면 여전히 가벼울 수 있다.
- **ㄴ 70(권고)**: 팁 문턱에 붙여 "첫 칼이 어긋나면 손님은 해냈다고 치지 않는다(피는 봤으니 값은 대부분)". 이 게임에서 손님의 말 하나를 어긴 값이 대개 30이라(지정 부위 판 `hit_penalty 30` · 덧조건 감점 25~30) 같은 무게로 읽힌다. 무게는 돈보다 평판(도전장 +14 → +4)과 반응에서 온다. 더 할 일은 band 줄 셋과 시험의 구간 셈(D2) — 데이터만.
- ㄷ 60: 흥정한 판의 75와 같은 무게. 머리 유효타(40)와 끝 칼 하나의 차이가 줄어 첫 칼 하나가 판을 거의 가른다 — 무겁다.
- 시험 판 둘(`r13f_touch_legs` · `_hand`)도 **함께 바뀐다**(판에 값을 안 적어 기본값을 따름 — 권고: 연습과 하루가 같은 값). 따로 두려면 두 판에 `first_touch_miss_score = 75` 한 줄씩.

**메인이 대신 고른 것**(묶음 규칙 — 답에 따라 달라지는 것):

- ② **문 자리 사본 `first_blood_usurer_pre_exam`을 S0을 따라 고침**(D4): 가(권고) 따른다 — `character_tests` ⑧이 요구, 선례 `first_blood_pre_gown` / 나: "31일 뒤 0줄"을 엄하게 — 대금업자를 ㄴ으로(D4 · T582의 두 줄 · D8 걸음 셋을 뺌), 몫은 래칫만(W4).
- ③ **갈래 표 D1**(poor · 제빵사 ㄴ, 12일차 그대로, ③ 진짜 판 0): 나면 그 판의 줄만 고친다.
- ④ **W1의 넓이 = 날 목록 전부**(D7 ①): 나(앞 셋만)면 T637 ①을 걷기의 `front_meta`로 옮긴다(가산 종류 칸을 meta에 더함).
- ⑤ **몫 문 = 25 또는 잰 값**(D6): 나(INFO 그대로)면 작업 10을 뺀다.
- ⑥ **R13k3로 넘김**(순간 줄 넓히기 · 무장 해제 셋): 나(이 계획에)면 C2 뒤에 C2b를 더한다 — 판마다 계획을 다시 쓴다.
