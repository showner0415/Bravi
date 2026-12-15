# 계획 R11c — 덤 늘리기: 띠 2의 덤 둘(62 · 72일차)

- 계획 번호: R11c(넷째 묶음의 덧계획 — R11r3 뒤 · R11d 앞. 로드맵 `docs/plans/R11-fourth-bundle-roadmap.md` 53행 #5 · 195행 E7 · 258행 · 275 · 276행 W7 · W8)
- 버전: **v2** (2026-12-15) — 검토 1회차 차단 셋 반영: D1 → 설계 결정 D4(두 `missed_line`) · T1 → 작업 1 문턱(길 가 — `counterfit` 글 바닥) · C2 `extra_order_tests.gd` 완료 확인 · T2 → C2 `extra_order_tests.gd` · `score_script_tests.gd`(밀착 ATTACK 꼴). 비차단 ① C2 · 스토리 알림의 `extra_order =` 자리 ② 확인 ① Full ③ U1 · BACKLOG R11c-2 물음 ④ U1 머리. 끝의 "검토 대응".
- 개발 단계: CLAUDE.md 9장 단계 밖 갈래(규칙 갈래 R — 진행 중 ②). 어느 단계로도 넘어가지 않는다.
- 작업 나무: `C:/godot/bravi-r02b`, 가지 `R11c-extra-more`(바탕 `d8a1903`). 경로는 모두 이 폴더 기준이다. `C:/godot/bravi`는 읽지도 고치지도 않는다. 스토리 가지 `story-113`은 작업 0에서 `git` 명령으로 읽기만 한다.
- 검토: **design · tech 둘 다**(덤의 값 · 한 줄 글 · 정산 반응 한 줄의 코드 + 시험 · 봇 걸음 · UI 장).
- 번호 자리: 결정 5351~5359, 테스트 T575 · T576.

## 사용자 물음 — 막지 않음(메인 결정 v2: 지금 묻지 않고 기본값 ① 그대로 진행, 판 R15의 물음으로 넘긴다 — BACKLOG R11c-4 · HANDOFF_BOARDS 판 R15)

**U1. 띠 2 덤을 한 번 놓치면 그 판이 "부탁대로는 아니었다" 구간이 된다 — 이대로 둘까?** 덤의 틀(5343)의 띠 2 감점 30~35는 한 번 놓치면 충족도가 팁 문턱 70 이하로 내려가게 정한 값이다. 그 구간은 돈만이 아니라 평판 · 해낸 일 수 · `success_flags`도 "해내지 못함" 쪽으로 센다(`day_state.gd` 827행 — 결정 5167 · 5245 "덤은 표시만, 돈 · 평판 · 플래그 · 해낸 일 수는 충족도의 셈 그대로"). 5343은 돈 표만 말했고 이 몫은 적지 않았다. 이 계획의 두 판(`relic_1` · `customs_dice`)에는 `success_flags`가 없으니 실제로 걸리는 것은 평판의 해냄 몫과 해낸 일 수(막 · 장의 문 셈) 하나씩이다.

| 답 | 무엇이 달라지나 |
|---|---|
| **가(추천 · 기본값)** 그대로 — 덤을 놓치면 판 전체가 무거워진다 | 이 계획 그대로. 사용자 방향 5296 ④("진짜 어려워서 맡을지 고민하게")에 가장 가깝다 |
| 나. 덤의 감점은 돈에만 — 평판 · 해낸 일 수 · 플래그는 덤을 뺀 충족도로 센다 | C1에 `day_state.gd` `finish_duel`의 몇 줄과 T556 기대 몇 줄이 더해진다(5245를 고침). 띠 1 금지 덤을 두 번 어긴 판(50점)도 같이 바뀐다 |
| 다. 띠 2 덤도 감점 25 — 한 번 놓쳐도 팁 문턱 위 | C2의 감점 두 값만 25로, T575의 띠 2 감점 칸 · 돈 표 부호 칸을 고친다. 5343 띠 2의 "한 번이면 손해"를 버리고 어려움은 팁 몫과 봇 문으로만 둔다 |

선택창에 옮길 꼴: "띠 2 덤(62 · 72일차)을 한 번 놓치면 판이 '반쯤'으로 내려가 평판 · 해낸 일 수도 깎입니다." — ① 그대로(추천) ② 덤은 돈에만 ③ 띠 2도 감점 25.

판 R15에서 물을 때 함께 묻는다(design 비차단 ③): "덤을 놓치면 평판 · 해낸 일 수까지 깎인다는 것을 맡기 전에 아는가 — 덤 단추 도움말은 팁만 말한다."

## 근거

- **사용자 결정**(뒤집지 않는다): 5299(R14-10 ㄴ — 덤을 늘린다) · 5296 ④(덤은 나중에 진짜 어려워서 맡을지 고민하게) · 5297(사연 글만으로 조건을 전부) · 5225(덤 주문의 틀).
- **덤의 틀**(5343, `docs/rules/commissions.md` 87~95행): 띠 2 = 감점 30~35 · 팁 몫 = 팁 상한의 2/3 올림 · 돈 표 "한 번 어김 < 안 맡음 · 맡음 100점 ≥ 안 맡음 × 1.15" · 봇 문(60판) 아는 손 감점 판 ≤ 15, 모르는 손 ≥ 30. 띠는 판의 첫날로(1~60 / 61~150 / …, 5340). T561 ④는 띠 1에만(95행).
- **덤의 데이터 규칙**(5242, T557): ① 제 `modifiers`가 빈 판에만 ② 버릇 피하기 ✕ ③ 게이지 없는 판의 밀착은 과녁이 모자 · 칼 든 손이면 ✕ ⑤ `ask_line` "할 수 있다면"으로 시작 · 34자 이하 · 종류 낱말(맞지 · 코앞 …), `done_line` · `missed_line` 30자 이하 ⑥ `partial_line` · `fail_line`은 덤 어김으로 깎인 판에도 참(자동 검사 없음).
- **반쯤 줄**(`scripts/economy/settlement.gd` 49~57행): 충족도가 0보다 크고 팁 문턱(70, `data/economy_rules.tres`) 이하면 의뢰인의 `partial_line`. 후보 여섯의 `partial_line`은 모두 본 조건의 실수만 말한다(예: `relic_1` "얼굴에서 피를 봤답니다") — 덤 어김만으로 이 구간에 들면 거짓이 된다. 띠 1 감점 25는 한 번이면 75라 안 걸리고, 띠 2 감점 30~35는 한 번에 걸린다. 5278이 `rival_milliner`의 금지 덤을 뺀 까닭(두 번 어김 50점)과 같은 뿌리다.
- **지킴 시험의 자리**: T561(`tests/extra_order_tests.gd` 810~840행 — `REAL_EXTRA` 표 · ③ 감점 25 · 팁 절반 고정 · ④ 한 번 어겨도 팁 구간 · ⑥ `modifiers` 빈 판) · T556 ⑩ 돈 표(47~56행 `MONEY` · `MONEY_SCORES`, 733~775행 `_money_record` · `_money`) · T562 ①(859행 — 덤 판마다 카드 꼴 카운터 말풍선을 글꼴로 잰다, `CARD_DAYS` 35행) · T558 ④(507 · 508행 `_check_real_card`) · T490(`tests/score_script_tests.gd` `ROW_COUNT` 178, 509~523행이 덤 줄의 꼴 `_row_x`).
- **덤을 보지 않는 시험**(고칠 것 없음 — 읽어서 확인함): T523(`overlay_tests.gd`) · T526(`swap_tests.gd`) · T559 ⑥(`pool_mod_tests.gd` 154~178행)은 `modifiers`만 센다. T573(`difficulty_path_tests.gd` 137행)도 `modifiers`의 시간 창만 본다(5342 "덤 · 시험 판은 셈 밖"). T572(`story_words_tests.gd` 197행)는 조건 · `modifiers`만 사연에서 찾는다. 다만 T572 ③(301행)은 `REAL_EXTRA`의 줄기를 "A 판"으로 세어 면제 목록 `STORY_PENDING`(18~25행)에 못 들게 한다 — **`rival_milliner` · `lace_3`은 그 목록에 있다.**
- **같은 상대 · 같은 덧조건 종류 둘까지**(E7 "사본까지"): T559 ⑥을 덤까지 세게 넓히면 지금 나무가 실패한다 — 07 굴리엘모의 금지가 `veteran_1` · `saffron_hand`(덧조건) + `bet_falls`(덤)로 셋이다. 그래서 이 계획의 새 판만 T575 ⑤가 센다(D6).
- **상대의 단**: 14 우고 `from_day` 65 · 68 · 71 · 74 → 62일차 화면 단 1(골든 `story_walk_100.txt` 62행 `relic_1/opponent_14/1`). 08 코르넬리아 → 72일차 화면 단 6(같은 골든 72행).
- **카운터 말풍선**: 한도 830x440 · 글 바닥 494(T562), 덤 줄은 한 줄(R11a 5305 · 5306). 두 줄 꼴 459 → 한 줄 꼴 435라 덤 한 줄은 약 24px다(R11a 보고 23행). 넬라 판(사연 280자 가까이) 여유 5px.

## 판 고름

| 판 | 날 · 띠 | 상대 | 본 조건 | 고름 | 까닭 |
|---|---|---|---|---|---|
| `chains/relic_1` | 62 · 2 | 14 우고 | 첫 피 | **덤 맞음 금지 30** | 우고의 첫 얼굴 판이다. 서두르기(종)를 얹으면 처음 보는 상대에 반응 싸움이 되고(R11r3 표 32행, 원칙 4) 이틀 뒤 64일차 `physician_1`(대련 + 종 전에)과 같은 손이 잇단다(R10d-3 → 5336의 까닭). 맞음 금지는 "처음 보는 칼을 끝까지 읽어라"라 원칙 4 쪽이다. 13일차 덤(맞음 금지 25)과 같은 종류가 띠 2 값으로 다시 서서 **같은 덤이 날이 가며 무거워지는 것**을 손으로 견줄 수 있다(5296). 순례자가 함 앞에서 피를 보이기 싫다는 까닭이 사연 첫 문단의 "함"에 이미 있다. 14의 금지는 두 나무 모두 0 → 1 |
| `variants/customs_dice` | 72 · 2 | 08 코르넬리아 | 첫 피 | **덤 밀착에서 끝내기 35** | 08은 뛰어들지 않는 상대라 밀착 끝내기가 손으로 선다(R11b `lace_1` 5315 · 5318). 08의 시간 창은 합치면 둘로 찼다(`veteran_3` · `marketday_4`). 노름꾼 가스파로의 "곁판"(13일차 덤 글)이 이어진다. 08의 밀착은 `lace_1` 하나 → 둘(story-113의 밀착 판은 02 · 07뿐) |
| `variants/draper_awning` | 63 · 2 | 11 로산나 | 첫 피 | 뺌 — R11c2 후보 · 작업 1의 갈음 판 | 62일차와 잇단 날이고 62 · 63 · 64일차가 모두 손이 무거운 판이 된다. 11의 시간 창은 찼다. 사연이 짧아 말풍선 자리가 넉넉하니 `relic_1`이 넘치면 이 판이 갈음한다(같은 덤 — 11의 금지 수는 작업 0-2) |
| `variants/rival_milliner` | 5 · 1 | 06 | 부위 | 뺌 — 스토리 갈래가 글을 고친 뒤 R11c2 | `STORY_PENDING`에 있어 덤을 얹으면 T572 ③이 실패한다. 풀려면 사연을 고쳐야 하는데(5297 ①) 그 글은 스토리 갈래의 몫이다(5297 ②). 5 · 6일차 잇달음(W7)도 이 때문에 안 생긴다 |
| `chains/lace_3` | 50 · 1 | 03 로렌초 | 부위 | 뺌 — 같음 | `STORY_PENDING` + 스토리가 고친 글(story-113 diff 6). 03은 시간 창이 합치면 셋(T559 ⑥ 밖)이고 밀착은 뛰어드는 상대라 ✕ — 남는 것은 금지뿐 |
| `variants/bet_hand` | 꼬리 79~ | 14 우고 | 칼 든 손 | 뺌 | 꼬리(`tail_b2` · `tail_b5`)에 되풀이로 서서 긴 일정(518일)에서는 띠 둘 이상에 걸친다 — 덤의 띠 값을 하나로 못 정한다. 칼 든 손 과녁이라 밀착 ✕(5242 ③) |

- 결과: 진짜 판의 덤이 6 · 13(띠 1) · 62 · 72(띠 2)일차에 선다. 14~61일차의 빈자리는 `lace_3`(50)이 메울 자리라 R11c2(스토리 갈래가 글을 고친 뒤)에 남긴다(BACKLOG R11c-1).
- 같은 날 앞 셋에 덤 판 둘 이상: 62 · 72일차 날 파일의 목록에 다른 덤 판이 없다(Grep으로 확인함 — `washer_ledger` · `bet_falls`는 `day_06` · `day_13`에만). 이야기 손님이 다시 서서 겹치는 드문 경우는 위험 R4.

## 목표와 범위

- 62일차 `relic_1`과 72일차 `customs_dice`의 카운터에 덤 주문이 서고, 값이 덤의 틀 띠 2(감점 30~35 · 팁 몫 2/3)를 따르며, 봇 문(아는 손 ≤ 15 · 모르는 손 ≥ 30)과 돈 표(한 번 어김 < 안 맡음 · 맡음 100점 ≥ 안 맡음 × 1.15)로 잰 값이 시험에 못 박힌다 — 띠 1(6 · 13일차)보다 무겁다.
- 덤만으로 반쯤 구간에 든 판은 의뢰인의 `partial_line` 대신 공통 문구가 나온다(5242 ⑥이 덤의 종류 · 띠와 상관없이 참이 된다).
- 덤의 띠 값이 시험으로 선다(T575) — 다음 덤 판(R11c2 · 2막)도 같은 표로 걸린다.
- 범위 밖: 띠 1 판의 새 덤(R11c2 — 스토리 갈래의 글 뒤), 2막 판, 덤 주문의 버릇 피하기(R10b-2), 사연 · 본 조건 · 값 · 일정 · 상대 · 골든.

## 설계 결정

- **D1 판 둘 · 덤 종류**(5351): 위 "판 고름". 되돌리기 쉬움(판마다 `.tres` 덧붙인 블록과 시험 표의 한 줄).
- **D2 반쯤 줄 — 덤만으로 내려온 판은 공통 문구**(5352, `scripts/` 코드 약 4줄): `DayState.finish_duel`의 덤 블록(810~817행)에서 덤이 어겨졌고(`missed`) 충족도가 0보다 크고 팁 문턱 이하인데 **충족도 + 덤 감점이 팁 문턱 위**이면(= 덤이 없었으면 팁 구간) 결과의 `partial_line`을 빈 글로 둔다 → `Settlement.reaction_words`가 공통 문구 `REACTION_PARTIAL`("부탁드린 대로는 아니었지만, 애써 주신 만큼은 쳐 드릴게요.")을 낸다. 덤의 어김은 바로 아래 `ExtraOrderLine`("덤 주문을 놓쳤다 — …")이 말한다. 본 조건도 깎인 판(충족도 + 덤 감점 ≤ 문턱)은 의뢰인의 줄 그대로(그 줄이 참). 안 맡은 판 · 덤을 지킨 판은 결과 사전이 글자까지 그대로(5245). 까닭: ① 데이터로 풀면(판마다 `partial_line`을 뭉뚱그리기) 안 맡은 판의 글도 바뀌고(5238 "맡지 않으면 글자까지 옛 그대로"를 어김) 스토리 갈래의 한마디와 부딪친다 ② 띠 2 · 3의 모든 덤 판이 같은 문제를 만난다 — 한 번 고치면 끝난다 ③ 띠 1 금지 덤을 두 번 어긴 판(`bet_falls` · `washer_ledger` 50점)도 같이 참이 된다(지금은 그 판들의 반쯤 줄이 본 조건 실수를 말한다). 되돌리기 쉬움(조건 한 덩이).
- **D3 값**(5353, 띠 2 · 임시 — 판 R15가 거른다):

  | 판 | 덤 | 감점 | 팁 몫(`tip_max` 25의 2/3 올림) |
  |---|---|---|---|
  | `relic_1` | `ForbidCondition` `kind = 2`(맞음) | `penalty_per = 30`(띠 2의 아래 끝 — 여러 번 어길 수 있는 종류) | 17 |
  | `customs_dice` | `CloseFinishCondition` | `miss_penalty = 35`(띠 2의 위 끝 — 한 번만 어길 수 있는 종류이고 열흘 뒤 판) | 17 |

  돈 표의 값은 T556 ⑩이 규칙에서 센 값을 C2에서 못 박는다(손셈 — 작업 2). 부호는 T575 ③이 따로 본다.
- **D4 한 줄 글**(5353, 시작 글 — design 검토 · 구현자가 길이를 재며 다듬는다. `ask_line` ≤ 34자 · 낱말, `done_line` · `missed_line` ≤ 30자이고 `EXTRA_DONE` · `EXTRA_MISSED`를 붙인 정산 줄 ≤ `ClientLine.SETTLE_MAX` — T557 ⑤ · T561 ⑦):
  - `relic_1`(베네데토, "-ㅂ니다" 말씨): ask "할 수 있다면 한 대도 맞지 마십시오. 함 앞입니다." · done "한 대도 안 맞으셨군요. 함 앞이 깨끗합니다." · missed "함 앞에서 칼을 맞으셨군요. 마음이 무겁습니다."
  - `customs_dice`(가스파로, "-오" 말씨 · 13일차 덤 글의 "곁판"을 잇는다): ask "할 수 있다면 코앞에서 끝내 주시오. 곁판이 걸렸소." · done "코앞에서 끝났소. 곁판도 내 차지요." · missed "한 걸음 떨어져 끝나는 바람에 곁판은 날렸소."
  - missed는 덤을 어긴 모든 꼴에 참이어야 한다(5242 ⑥) — `relic_1`은 스침(`forbid_condition.gd` 90행대 `posture_loss > 0`도 맞음으로 셈)에도, `customs_dice`는 교전에서 끝낸 판에도 참이다("멀찍이"는 5249에서 멀리 간격의 낱말이라 피함). 구현자가 다듬을 때도 이 한 줄을 지킨다.
- **D5 사연 0줄 — 덤의 조건은 `ask_line`이 말한다**(5357): T572는 덤을 보지 않고(197행), 이 계획도 T572를 넓히지 않는다. 5297(사연만으로 조건을 전부)은 덤에 대해 이렇게 지켜진다 — 덤은 맡기 전에는 조건이 아니고, 맡을 때의 조건은 의뢰인이 카운터에서 하는 말(`ask_line` — 갈색 조건 글이 아니라 의뢰인의 대사, T557 ⑤가 종류 낱말을 강제)에 다 있다. 사연이 미리 같은 것을 요구하면 덤이 아니다(5242 ⑤). E7의 "실마리 한 마디"는 필요 없다 — 두 판 모두 까닭이 사연에 이미 있다(`relic_1` 첫 문단의 "함", `customs_dice` 둘째 문단의 "판돈 셈"). 그래서 사연 문단 길이(T601 · R10c-7 · W8)도 그대로다.
- **D6 시험**(5355):
  - **T561 고침**: ① `REAL_EXTRA`에 `"relic_1.tres": "FIRST_BLOOD+TOUCHED"` · `"customs_dice.tres": "FIRST_BLOOD+CLOSE"`(② 짝 키 — `Meter.cond_key`가 게이지 없는 본 조건에 빈 글을 주니 `FirstBloodCondition` → `"FIRST_BLOOD"`, `TargetPartCondition` → `"TARGET_PART"`로 메우는 작은 함수를 파일 안에) ③ 감점 25 · 팁 절반 고정 두 줄을 빼고 T575로 옮긴다(시간 창 덤의 종 30~120 · 빨리 줄은 그대로) ④ 판의 띠가 1일 때만.
  - **새 T575 "덤의 띠"**(`tests/extra_order_tests.gd` 안): `REAL_EXTRA`의 판마다 첫날의 띠(`tests/difficulty_path_tests.gd`의 `_days_of` · `_band`를 preload한 인스턴스로 — 날 파일 + 장 밖 이야기 `from_day`, 두 띠면 실패)로 ① 감점이 띠의 범위(띠 1: 25 · 2: 30~35 · 3~4: 35~40 — `ForbidCondition.penalty_per` 또는 `miss_penalty`) ② 팁 몫(띠 1 `ceili(tip_max / 2.0)` · 2 `ceili(tip_max * 2 / 3.0)` · 3~4 `tip_max`) ③ 돈 표의 부호 — `MONEY[<키>]["plain"]`으로(띠 1: 한 번 어김 ≥ 안 맡음 · 2: 한 번 어김 < 안 맡음 그리고 맡음 100점 ≥ 안 맡음 × 1.15 · 3~4: 한 번 어김 ≤ 안 맡음 × 0.85). 모든 `REAL_EXTRA` 판이 `MONEY`에 줄을 가져야 한다(파일 → 키 표 `MONEY_FILES`) ④ 시간 창 덤이면 표 `EXTRA_LEN`(줄기 → [L, 화면 단, 걸음] — `PATH_LEN` 꼴, 지금은 빈 표)에 줄이 있고 띠 1이면 종 = 5초 단위 올림(L), 띠 2~이면 0.70 ≤ 종 / L ≤ `BEFORE_CEIL[띠 − 1]` − 0.10 ⑤ `R11C_FILES`(두 줄기)의 판마다 나무 전체에서 같은 상대 · 같은 종류(금지 · 시간 창 · 밀착 — `pool_mod_tests.gd`의 `_mod_class`)의 덧조건 + 덤 판이 둘 이하(07의 셋은 R11c 앞의 일이라 INFO 한 줄) ⑥ 반증 — 판정을 순수 함수 `_band_judge(band, penalty, tip_bonus, tip_max, money_plain)`로 두고 지어낸 값 넷이 실패하는지: 띠 2에 감점 25 · 띠 1에 팁 2/3 · 띠 2에 한 번 어김 ≥ 안 맡음 · 띠 3에 한 번 어김 = 안 맡음 × 0.9. 통제: 띠 2의 올바른 값이 통과.
  - **새 T576 "덤만으로 반쯤"**(같은 파일, D2): 메모리 하루로 ① 첫 피 + 덤 맞음 금지 30을 맡고 한 번 맞고 깨끗한 첫 피 → 점수 70 · 결과 `partial_line` 빈 글 · `Settlement.reaction_words`가 `REACTION_PARTIAL` ② 같은 판에 얼굴 첫 피(본 조건도 깎임) + 한 번 맞음 → 의뢰인의 `partial_line` 그대로 ③ 안 맡은 같은 판 · 덤을 지킨 판 → `partial_line`이 판의 글 그대로 ④ 띠 1 꼴(금지 25) 두 번 어김 50점 → 빈 글 ⑤ 반증: D2의 조건을 뺀 셈(결과 사전에 손대지 않은 사본)이 ①에서 의뢰인의 줄을 내는지 — 고침 전의 꼴이 실제로 거짓 줄을 냈음을 보인다.
- **D7 봇 걸음**(5354): 넷, `run_duel_stats.ps1`, `-Bots`로만(보통 check에서 안 돈다). 손은 R11r2의 `r11xbet` · `r11r2betwrong`(맞음 금지) · R11b의 `r11blace` · `r11blacestep`(밀착) 꼴.
  - `r11crelic`(아는 손): `-Commission res://data/commissions/chains/relic_1.tres -Opening 3 -Nine -Runs 60 -Tier 1 -Extra -Early 0.2`
  - `r11crelicwrong`(모르는 손): 위 + `-Miss 0.1`
  - `r11cdice`(아는 손): `-Commission res://data/commissions/variants/customs_dice.tres -Opening 3 -Nine -Runs 60 -Tier 6 -Extra -Early 0.2 -CloseFinish -FinishReact 0.25`
  - `r11cdicewrong`(모르는 손): `-CloseFinish -FinishReact 0.25`를 뺀 것
  - 문(5343 띠 2): 아는 손 감점이 든 판(`modscore,` 줄) ≤ 15/60 · 100점 판 ≥ 30/60, 모르는 손 감점이 든 판 ≥ 30/60, 두 손 평균 판 길이 ≤ 150초(원칙 1).
- **D8 띠 2 덤의 무게는 5245 그대로**(5356 — U1의 기본값 가): 덤 감점은 충족도에 들어 평판 · 해낸 일 수 · 플래그까지 간다. U1이 나 · 다면 그 표대로 고친다.

## 작업 목록

### 작업 0 — 겹침 확인(읽기만, 고침 0)

| # | 할 일 | 완료 확인 |
|---|---|---|
| 0-1 | `git -C C:/godot/bravi-r02b diff --stat $(git -C C:/godot/bravi-r02b merge-base R11c-extra-more story-113) story-113 -- data/commissions/chains/relic_1.tres data/commissions/variants/customs_dice.tres data/tales/relic_1.tres data/tales/customs_dice.tres scripts/economy/day_state.gd scripts/economy/settlement.gd tests/extra_order_tests.gd` | 기대: `customs_dice.tres`만(사연 첫 문단에 한 문장 — "요즘은 검사한 줄에 송곳을 대기도 한다더군." 꼴, `partial_line`은 같음). `day_state.gd` · `settlement.gd`가 나오면 `finish_duel` 덤 블록(810~817행) 근처인지 보고 겹치면 멈추고 메인에게. 결과 줄을 보고서에 |
| 0-2 | 같은 상대 · 같은 종류의 셈(두 나무): 이 나무는 `Grep forbid_condition` · `close_finish_condition`(`data/commissions`) → 판마다 `opponents/opponent_NN`, story-113은 `git -C … grep -l <낱말> story-113 -- data/commissions` → `git show story-113:<경로>`의 상대 줄 | 기대(계획이 센 값): 14의 금지 0 · 08의 밀착 1(`lace_1`) · story-113의 밀착은 02 `draper_tent` · 03 `dyers_1` · 07 `veteran_1` · `pippo_smoke`, story-113에 14의 덧조건 0. 다르면 표를 고쳐 보고서에, 14 금지나 08 밀착이 이미 둘이면 멈추고 메인에게. 갈음 판 `draper_awning`을 위해 11의 금지 수도 적는다 |
| 0-3 | story-113의 `customs_dice` 사연이 이 나무보다 몇 자 긴지(`git show story-113:data/commissions/variants/customs_dice.tres`의 `dialogue` 첫 문단 길이 − 이 나무의 것) | 글자 수를 적는다 — 작업 1의 `customs_dice` 문턱에 쓴다(말풍선 한 줄 ≈ 40자 어림) |
| 0-4 | Grep: `tests/`에서 `relic_1` · `customs_dice`의 `partial_line` · 정산 반응을 못 박은 곳, `REACTION_PARTIAL` · `partial_line`을 기대하는 시험(`Grep "partial_line" tests/` · `Grep "REACTION_PARTIAL" tests/`) | D2로 기대가 바뀌는 줄(덤을 맡고 어긴 판의 반응)을 적는다 — 있으면 C1에서 그 줄을 함께 고치고 보고서 3번에. 없으면 "0" |

### C1 — 반쯤 줄 · T576 · 재는 걸음 · UI 장 둘(데이터 0줄)

| 대상 | 고칠 것 | 완료 확인 |
|---|---|---|
| `scripts/economy/day_state.gd` | `finish_duel` 813행의 `extra.modifier.penalty(record)`를 지역 변수(`extra_cut`)로 받고, 817행 뒤에 D2의 조건 한 덩이(`missed and score > 0 and score <= economy.tip_floor and score + extra_cut > economy.tip_floor` → `result["partial_line"] = ""`)와 까닭 주석 한 줄(5242 ⑥ · 5352). 다른 줄 0 | `git diff --stat`이 이 파일 몇 줄 |
| `tests/extra_order_tests.gd` | T576(D6) — `list()`에 한 줄, 새 함수. 0-4에서 나온 기대 줄이 있으면 함께 | 확인 ①에서 T576 PASS |
| `tests/verify.ps1` | D7의 걸음 넷을 세 자리에: ① `$scripts` 해시(128행 `r11r2len*` 꼴)에 `r11crelic = 'run_duel_stats.ps1'` 등 넷 ② 537행 뒤에 `$extra['r11crelic'] = @(…)` 넷(`r11crelicwrong` · `r11cdicewrong`은 앞 줄에 `+ @('-Miss', '0.1')` 꼴로 이어도 된다 — 그때는 아는 손 줄 뒤에) ③ 617행 출력 거름 목록(`^(stat|score|modscore|buffer|dist),`)에 네 이름 | 확인 ①의 `-DryRun`에 `unknown step`이 없다(걸음은 C2 전에는 "덤 주문 없음"을 찍고 끝나는 것이 기대 — 돌리지 않는다) |
| `tests/ui_shots.gd` · `tests/run_ui_shots.ps1` · `tests/impact.psd1` | UI 장 둘을 `counter-phys3-bell` 꼴(`_counter_sequel(<경로 상수>, <날>, [], "<머리 글>")`, 등록 188행)로: `counter-relic-extra`(`relic_1`, 62일차) · `counter-dice-extra`(`customs_dice`, 72일차). 등록은 목록 끝. `run_ui_shots.ps1` 91행 `$count` 164 → 166(장 수를 적은 다른 자리는 Grep `164`로 찾아 함께 — 136행 등). `impact.psd1` 38행 `commissions` 규칙의 `Ui` 목록에 두 이름 | `check.ps1 -Turn r11c -DryRun`의 고른 UI 장에 두 이름이 뜬다 · 표 검사 종료 2가 아님 |

- C1 완료 확인: 확인 ① OK 뒤 커밋. `day_state.gd`가 바뀌어 고르는 시험이 넓다 — `-DryRun`에 `extra_order_tests` · 걷기 골든이 드는지 보고, 안 들면 `impact.psd1`에 한 줄 더하고 보고서 3번.

### 작업 1 — 카운터 말풍선 재기(고침 0)

- 확인 ①에 `-Shots <스크래치패드 폴더>`를 붙여 받은 두 장(덤이 아직 없는 꼴)의 로그 `counterfit` 줄에서 **다섯째 칸(글 바닥, `_labels_bottom`)** B를 적는다. 높이 칸(`panel.size.y`, `tests/ui_shots.gd` 2607행)은 쓰지 않는다 — 넘치지 않는 카운터는 `run_ui_shots.ps1` 316행이 830x440으로 맞춰 늘 440이라 잴 수 없다(T1).
- 문턱(길 가): **`relic_1`: B ≤ 470**. **`customs_dice`: B + 24 × ⌈0-3의 글자 수 / 40⌉ ≤ 470**(스토리 문장이 합쳐진 뒤에도 들어가게). 마지막 문은 C2 뒤 T562 ① INFO의 "여유"(`_bubble_need`의 글꼴 셈 — 두 판 ≥ 0)다.
- 넘치면: `relic_1` → 갈음 판 `draper_awning`(63일차 · 11 · 화면 단은 `tier_for_day(63) + 1`)에 같은 덤(맞음 금지 30 · 팁 17)과 D4 꼴의 에밀리오 말씨 글로, 걸음 · 장 이름을 그 판으로(0-2의 11 금지 수가 둘 미만일 때만 — 아니면 `relic_1`을 빼고 판 하나로). `customs_dice` → 이 나무에서는 들어가지만 합친 뒤 넘칠 수 있으면 그대로 진행하고 스토리 알림에 "사연 문장을 더하면 T562가 본다"를 굵게. 둘 다 메인에게 한 줄로 알린다.

### C2 — 덤 두 판 · 시험

| 대상 | 고칠 것 | 완료 확인 |
|---|---|---|
| `data/commissions/chains/relic_1.tres` · `data/commissions/variants/customs_dice.tres` | `bet_falls.tres` 꼴(9 · 10행 · 19~30행 · `extra_order =` 줄) — **덧붙이기만**(5284): 마지막 `ext_resource` 뒤에 `forbid_condition.gd`(`relic_1`) 또는 `close_finish_condition.gd`(`customs_dice`)와 `extra_order.gd` 두 줄, 마지막 `sub_resource` 뒤 · `[resource]` 앞에 `extra_modifier` · `extra_order` 두 블록(D3 값 · D4 글), `[resource]`의 `conditions =` 줄 바로 뒤에 `extra_order = SubResource("extra_order")`(`bet_falls.tres` 43행 자리 — 파일 끝 한마디 줄을 story-113이 건드려도 안 부딪친다, tech 비차단 ①), 머리 `load_steps` 8 → 12(ext 8 + sub 3 + 1 — `bet_falls`와 같은 셈). 사연 · 한마디 · 조건 · 플래그 0줄 | `git diff`가 덧붙인 줄 + `load_steps` 한 줄뿐 · Godot가 두 파일을 로드(확인 ②의 시험 PASS) |
| `tests/extra_order_tests.gd` | T561 고침 · T575(D6). `MONEY`에 `"relic"` · `"dice"` 줄(`plain` · `haggle` 넷씩 — 작업 2의 손셈), `MONEY_PATHS`에 두 경로, 판마다 점수 사다리(`relic` [100, 100, 70, 40] · `dice` [100, 100, 65] — 밀착은 한 번만 어길 수 있어 셋째 줄까지, 없는 칸은 돌리지 않는다)를 `MONEY_SCORES` 대신 판별 표로, `_money_record`에 두 판의 기록(`relic`: 깨끗한 첫 피 + 줄마다 맞은 횟수 [1, 0, 1, 2] — `falls`의 `STRIKE` · `GRAZE` 꼴 / `dice`: 줄 1은 첫 피 ATTACK 이벤트에 `"distance": CLOSE, "pressed_distance": CLOSE`를 싣고(`score_script_tests.gd` 276행 `close` 꼴), 줄 0 · 2는 `_ev_attack` 그대로(719~721행 — ENGAGE 고정). 따로 DISTANCE 이벤트로 밀착을 만들지 않는다 — `CloseFinishCondition.finish_distance`(`close_finish_condition.gd` 18~25행)는 마지막 ATTACK의 `"distance"` 칸만 읽는다(T2)). `CARD_DAYS`에 `"relic_1.tres": [62, []]` · `"customs_dice.tres": [72, []]`. T558 507 · 508행 뒤에 `_check_real_card` 두 줄. `R11C_FILES` · `EXTRA_LEN`(빈 표) 상수 | 확인 ②에서 T556 · T557 · T558 · T561 · T562 · T575 · T576 PASS · INFO `T556 ⑩` 두 판 줄 · `T562 ①` 두 판 여유 — `relic_1` ≥ 0, `customs_dice` ≥ 24 × ⌈0-3의 글자 수 / 40⌉(작업 1의 문턱과 같은 몫) · `T575` 판마다 띠(6 · 13일차 판 띠 1, 두 새 판 띠 2) |
| `tests/score_script_tests.gd` | 덤 줄 일곱(509~515행 `bet_falls` 꼴): `relic_1` — 한 번 맞고 깨끗한 첫 피(덤 안 맡음) 100 · `_row_x` 안 맞고 100 · 한 번 맞고 70 · 두 번 맞고 40 / `customs_dice` — 교전에서 첫 피(덤 안 맡음) 100 · `_row_x` 밀착에서 100 · 교전에서 65(밀착 줄은 첫 피 ATTACK에 `"distance": CLOSE, "pressed_distance": CLOSE` — 276행 `close` 꼴, T2). 기존 155~157행(두 판의 "해냄" · "실수")은 그대로 100 · 40이 기대. `ROW_COUNT` 178 → 185 | T490 PASS · 줄 185 |
| `tests/story_words_tests.gd` · `tests/pool_mod_tests.gd` · `tests/difficulty_path_tests.gd` · `tests/overlay_tests.gd` · `tests/swap_tests.gd` | 고칠 것 없음이 기대(두 판은 `STORY_PENDING` 밖 — T572 ③ 통과, 덤은 `modifiers`가 아니라 T523 · T526 · T559 · T573 · T574 밖) | 확인 ②에서 T572 · T523 · T526 · T559 · T573 · T574 PASS · T572 INFO의 A 판 수만 둘 늘고 B 판 수 그대로 |
| `docs/story/characters.md` | 0줄 — 덤 한 줄은 노트의 성격(가스파로의 곁판 · 베네데토의 함)을 따를 뿐 새 사실을 세우지 않는다. 노트가 인용한 한마디(91행 `customs_dice` 부분 한마디)는 안 바뀐다 | — |

- C2 완료 확인: 확인 ② OK + 작업 2의 문 통과 뒤 커밋.

### 작업 2 — 봇 문과 돈 표(고침은 값 · 표만)

- 돈 표: `relic` · `dice`의 `plain` · `haggle` 넷씩을 `economy_rules.tres`(전액 기준 80 · 팁 문턱 70 · 흥정 값)와 두 판의 보수 · 팁 상한으로 손셈해 C2의 `MONEY`에 적고, T556 ⑩ INFO의 셈과 같은지 본다. 다르면 손셈을 다시 보고(셈이 맞으면 시험이 옳다) 보고서 3번. T575 ③의 부호가 깨지면(띠 2인데 맡음 100점 < 안 맡음 × 1.15) 멈추고 메인에게 — 팁 몫을 바꿀지는 메인이 정한다.
- 봇: 확인 ③으로 걸음 넷을 돌려 판마다 `stat,` 줄(100점 판 · 평균 판 길이)과 `modscore,` 줄(감점이 든 판 · 판당 감점)을 적는다. D7의 문.
- 멈춤 줄(메인에게 보고, 값 0줄): ⓐ 아는 손 100점 판 < 30/60 — 그 손이 상대를 못 읽는다: `relic_1`은 `-Counter arm`을 더해 한 번만 다시(걸음 줄을 고치고), 그래도 밖이면 멈춤 ⓑ 아는 손 감점 판 > 15 — 덤이 운의 판이다: 멈춤(`relic_1`이면 판을 빼고 `customs_dice` 하나로 갈지 메인이 정한다) ⓒ 모르는 손 감점 판 < 30 — 덤이 띠 2에 비해 거저다: 멈춤(종류를 바꿀지 메인이 정한다) ⓓ 평균 판 길이 > 150초.

### C3 — 문서

| 대상 | 고칠 것 |
|---|---|
| `docs/DECISIONS.md` | 5351(판 고름 · 뺀 판의 까닭) · 5352(D2 반쯤 줄) · 5353(D3 값 · D4 글 — 실제 글) · 5354(D7 걸음과 잰 수) · 5355(T575 · T576 · T561 고침) · 5356(D8 · U1의 답 — 묻지 않았으면 "기본값 가, 판 R15에 물음") · 5357(D5 덤과 5297) · 5358(R11c2에 남긴 판) · 5359(확인 · 닫음) — 차례로 |
| `docs/rules/commissions.md` | 71행 덤 주문 단락: 진짜 판 넷(62일차 베네데토 `relic_1` 첫 피 + 덤 맞음 금지 30 · 팁 +17 · 72일차 가스파로 `customs_dice` 첫 피 + 덤 밀착 35 · 팁 +17, 계획 R11c 5351 · 5353), 79행 규칙 ⑥ 끝에 "덤만으로 반쯤 구간에 든 판은 공통 문구(5352)", 95행 "R11c가 바꾼다" → "바꿨다(T561 ④ 띠 1만 · 띠 값은 T575)" |
| `docs/rules/day-and-reputation.md` | 덤 주문의 진짜 판 줄(Grep `washer_ledger`)에 62 · 72일차 |
| `docs/BACKLOG.md` | R10d-1 · R11r3-2 줄에 "→ R11c(5351)", 새 **R11c-1**(R11c2 후보: `lace_3`(50 · 띠 1 — 03은 금지만)·`rival_milliner`(5 · 06) — 스토리 갈래가 사연을 고쳐 `STORY_PENDING`에서 빠진 뒤, `draper_awning`(63 · 11) — 62일차와 잇달음을 판 R15가 본 뒤) · **R11c-2**(판 R15 물음: 62 · 72일차 덤을 맡았나 · 13일차 같은 맞음 금지보다 무겁게 느껴졌나 · 늘 맡는 정석인가 — 로드맵 7절 ④) · **R11c-3**(07 굴리엘모의 금지가 덧조건 + 덤으로 셋 — `veteran_1` · `saffron_hand` · `bet_falls`, R11c 앞의 일, T559 ⑥을 덤까지 넓히려면 먼저 푼다) · **R11c-4**(U1 — 판 R15에서, 메인 결정 v2로 지금 묻지 않음. "덤을 놓치면 평판 · 해낸 일 수까지 깎인다는 것을 맡기 전에 아는가 — 단추 도움말은 팁만 말한다"를 함께) |
| `docs/HANDOFF_BOARDS.md` | 판 R15의 덤 물음(④) 자리에 62 · 72일차 판과 U1(묻지 않았을 때) 한 줄 |
| `docs/PROGRESS.md` 끝 · `docs/reports/R11c-extra-more.md` · `docs/HANDOFF.md`(규칙 갈래 문단 · 스토리 갈래 알림 블록 — 아래 절) · CLAUDE.md 9장 ② 한 줄(R11c 끝) | 관례대로 |

- C3 완료 확인: 문서 커밋 뒤 `check.ps1 -Turn r11c -Budget 450`이 `godot runs 0`.

## 확인

명령은 모두 `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-r02b\tests\check.ps1 -Turn r11c -Budget 450 …`을 **전경**으로, `PARTIAL`이면 같은 명령을 다시.

| # | 때 | 덧인자 | 기대 요약 |
|---|---|---|---|
| ① | C1 고친 뒤 | 먼저 `-DryRun`, 그다음 `-Full -Shots <스크래치패드>\r11c-c1`(C1이 `impact.psd1` · `verify.ps1`을 고치니 Full로 — tech 비차단 ②, `PARTIAL`이면 다시) | `CHECK: OK` · tests 전부 PASS(T576 PASS · T556 · T558 · T562 그대로) · 걷기 골든 same(걷기는 덤을 안 맡는다) · UI는 새 장 둘(`counter-relic-extra` · `counter-dice-extra`, 바탕 없음)만 새로, 나머지 same(UI 166) — `settle-extra`도 same이 기대(시험 판을 한 번 어긴 75점이면 D2에 안 걸린다. 다르면 그 장이 몇 점의 판을 찍는지 읽고 반응 줄만 바뀐 것인지 보고서 3번에). 두 장의 `counterfit` 다섯째 칸(글 바닥) → 작업 1 |
| ② | C2 고친 뒤 | `-Shots <스크래치패드>\r11c-c2` | `CHECK: OK` · T556(⑩ INFO 판 넷 + 시험 둘) · T557(INFO 덤 판 수 +2) · T558 · T561(INFO 진짜 덤 판 넷) · T562(① 두 판 여유) · T575(판 넷의 띠 · 반증 넷 · 통제) · T576 · T490(185줄) · T572 · T559 · T573 PASS · 걷기 골든 same · UI는 두 장만 바뀜(덤 줄이 섬) — 메인이 두 PNG를 새 `sonnet` 하위 에이전트에게 눈 판정(덤 줄 한 줄 · 말풍선 안 · 사연 끝까지 · 단추와 안 겹침, R10d · R11a의 판정 꼴) |
| ③ | ② 뒤 | `-Bots r11crelic,r11crelicwrong,r11cdice,r11cdicewrong` | 네 걸음이 `unknown step` 없이 `stat,` · `modscore,` 줄 — 작업 2의 문(아는 손 감점 판 ≤ 15 · 100점 ≥ 30, 모르는 손 감점 판 ≥ 30, 평균 ≤ 150초) |
| ④ | C3 커밋 뒤 | (없음) | `godot runs 0` |

- 덧계획이라 `-Full -Long`은 R11d(묶음의 끝)가 돈다.
- 원칙 1: 첫 피 판이라 판 길이가 짧다(③의 평균으로 본다). 원칙 2: 덤은 충족도의 감점이고 승패가 아니다. 원칙 4: 맞음 금지는 읽기를, 밀착은 붙을 때 고르기를 요구한다 — 반응 속도가 아니다(③의 아는 손이 지키면 읽는 손으로 된다는 뜻).
- 손맛 · 창: 없음 — 판 R15(BACKLOG R11c-2).

## 위험

- **R1 `relic_1` 말풍선 넘침**: 사연이 260자 남짓이라 넬라 판처럼 여유가 몇 px일 수 있다. 작업 1이 먼저 재고 갈음 판(`draper_awning`)으로 간다.
- **R2 합칠 때 `customs_dice` 말풍선**: 스토리 가지가 첫 문단에 한 문장을 더했다. 작업 1의 문턱이 그 몫을 미리 남기고, 그래도 합친 나무의 T562가 마지막 문이다 — 알림에 적는다. 쪽 나눔(`is_paging`)으로 넘어가면 T562 ①이 "덤 줄이 숨음"으로 잡는다.
- **R3 D2가 띠 1 판의 정산 글을 바꾼다**: `bet_falls` · `washer_ledger`를 맡고 두 번 어긴 판(50점)의 반응이 의뢰인의 반쯤 줄에서 공통 문구로 바뀐다. 의도한 고침(그 줄이 거짓이었다)이지만 보고서 3번과 판 R15 물음에 적는다.
- **R4 이야기 손님이 다시 설 때**: `relic_1` · `customs_dice`는 이야기라 못 만나면 다시 선다. 6 · 13일차 덤 판도 이야기라 드물게 같은 날 둘이 설 수 있다 — 지금 시험은 날 파일만 센다. 드문 일이라 막지 않고 BACKLOG R11c-1에 한 마디.
- **R5 `-Tier 1`의 우고**: 62일차 우고는 1단이라 아는 손이 쉽게 안 맞을 수 있다(13일차의 아는 손은 0/60 — 5338). 문 ⓒ(모르는 손 ≥ 30)가 거저인지 본다. 아는 손 0은 문 안이다 — "읽으면 지키고 서두르면 크게 잃는" 꼴(5338)이 띠 2에서도 같다는 뜻이라 막지 않는다.

## 스토리 갈래에 알릴 것(보고 · HANDOFF 알림 블록)

- 고친 의뢰 둘: `data/commissions/chains/relic_1.tres` · `data/commissions/variants/customs_dice.tres` — `ext_resource` 두 줄 · `sub_resource` 두 블록 · `conditions =` 바로 뒤 `extra_order =` 한 줄(파일 끝 한마디 줄과 안 부딪침) · `load_steps`(8 → 12). 사연 · 한마디 · 조건 · 플래그 0줄. 작업 1에서 `draper_awning`으로 갈음하면 그 판.
- **`customs_dice`의 사연을 더 늘리면 카운터 말풍선에 덤 한 줄이 함께 선다 — T562가 잰다.** 스토리 가지가 더한 첫 문단 한 문장은 작업 1의 문턱에 넣어 두었다.
- 코드: `scripts/economy/day_state.gd` `finish_duel` 덤 블록에 몇 줄(덤만으로 반쯤 구간 → 공통 문구). 덤을 안 맡은 판은 한 글자도 안 바뀐다.
- 시험: `tests/extra_order_tests.gd`(T561 고침 · T575 · T576 · `MONEY` · `CARD_DAYS`), `tests/score_script_tests.gd`(덤 줄 일곱, `ROW_COUNT` 185), `tests/verify.ps1`(걸음 넷 세 자리), `tests/ui_shots.gd` · `tests/run_ui_shots.ps1`(장 수 166) · `tests/impact.psd1`(UI 장 둘).
- 덤을 얹을 수 없게 된 자리: 14 우고의 금지는 이제 하나(`relic_1` 덤), 08 코르넬리아의 밀착은 둘(`lace_1` · `customs_dice` 덤)로 찼다 — T575 ⑤가 이 계획의 판만 센다.
- 스토리 갈래가 `rival_milliner` · `lace_3`의 사연을 고쳐 `STORY_PENDING`에서 빼면 규칙 갈래가 R11c2로 덤을 얹을 수 있다(BACKLOG R11c-1).

## 검토 대응(1회차 → v2)

- **D1**: 설계 결정 D4 — `relic_1` missed "함 앞에서 칼을 맞으셨군요. 마음이 무겁습니다."(26자, 스침에도 참) · `customs_dice` missed "한 걸음 떨어져 끝나는 바람에 곁판은 날렸소."(25자, 교전 끝냄에도 참), "missed는 스침 · 교전 끝냄에도 참" 한 줄.
- **T1**: 길 가 — 작업 1을 `counterfit` 다섯째 칸(글 바닥) B로: `relic_1` B ≤ 470 · `customs_dice` B + 24 × ⌈글자 수 / 40⌉ ≤ 470. C2 완료 확인의 T562 ① 여유를 같은 몫으로, 확인 ①의 "높이"를 "다섯째 칸"으로. 넘칠 때의 갈음 길은 그대로.
- **T2**: C2 `extra_order_tests.gd` `_money_record` `dice` 줄 1 · `score_script_tests.gd` `customs_dice` 밀착 줄 — 첫 피 ATTACK에 `"distance": CLOSE, "pressed_distance": CLOSE`(276행 `close` 꼴).
- 비차단 ①(C2 · 스토리 알림 — `extra_order =`를 `conditions =` 뒤로) · ②(확인 ① `-Full`) · ③(U1 절 끝 · 문서 표 BACKLOG R11c-4에 물음 하나) · ④(사용자 물음 머리 — 기본값 ①, 판 R15로) 모두 받음.
