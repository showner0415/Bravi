# 계획 R10b — 조건 협상 ㄱ: 의뢰인의 덤 주문 (틀 · 카운터 · 정산 · 시험)

- 계획 번호: R10b (로드맵 `docs/plans/R10-third-bundle-roadmap.md` 6절 R10b 줄 — 셋째 묶음의 둘째 덧계획, R10a 뒤 · 판 R13 앞)
- 버전: **v1.1** (2026-12-14) — 1회차: tech APPROVE · design REVISE(D1). 메인이 고침(결정 7110): D1 → C3 3-5에 판 R13의 돈 표와 ④의 머리말 · 테스트 T556 ⑩, design 제안 → 시험 ①의 덤 글("멀찍이"), tech 제안 → `extra_tip_gain()`을 사본에서 끌어옴(1-3 (ㄷ) 덧말)
- 개발 단계: CLAUDE.md 9장 단계 밖 갈래(규칙 갈래 R — 진행 중 ②). 어느 단계로도 넘어가지 않는다.
- 작업 나무: `C:/godot/bravi-r02b`, 새 가지 `R10b-extra-order`(바탕 `047ce11` — R10a 끝, 가지 `R10a-meter-modifiers`의 머리). 아래 경로는 모두 이 폴더 기준. `C:/godot/bravi`는 읽지도 고치지도 않는다. 스토리 나무 `C:/godot/bravi-096e2`는 읽기만(작업 0-2).
- 검토: 조건 · 정산 · 카운터가 걸린다 — **design · tech 둘 다**.

## 근거

- **사용자 결정**(뒤집지 않는다): 5225(협상의 꼴은 의뢰인의 덤 주문 — "할 수 있다면 …" 하나, 맡으면 덧조건이 얹히고 팁 상한이 오른다, 의뢰인은 늘 받아 준다). 5222(게이지 판의 덧조건 + 조건 협상 둘 다). 5224(진짜 판은 R10c · R10d — **이 계획은 진짜 판을 고치지 않는다**).
- **로드맵 R10**: 5절 E1(새 일은 채점과 카운터만 — 판정 · 뇌 · 이벤트 종류 · 기록 키 0), E2(게이지 판에는 짝 표 ○ 하나까지), E3(덤 주문 칸 하나 = 덧조건 하나 · 팁 몫 · 의뢰인의 한 줄, 정산은 그대로의 셈(본 조건 − 감점)에 오른 팁 상한, 흥정과 함께인지는 R10b가 정함, 칸이 비면 카운터 · 정산 · 저장이 글자까지 같다, 맡은 덤 주문은 그날 안에서만 산다), E6(시험은 `data/trials/r10b_*`, 카운터를 지나는 시험의 길은 R10b가 고름). 6절 R10b 줄(완료 기준 · 작업 0 · 로드한 자원의 `modifiers`를 고치지 않음 · 해냄/놓침의 한 줄), 7절 판 R13 물음 ③ ④, 9절 · 위험 W1(경제 · 카운터 파일의 겹침).
- **R10a**(결정 5226~5237): 짝 표의 원본 `tests/meter_mod_tests.gd` `PAIRS`(○ 스물둘), `pair_ok` · `cond_key` · `mod_key`(74~105행), `_judge`(109~121행), T553(155~221행) · T554 ③(377~394행 — 시험 `r10a_` 판을 띄워 게이지 · 패널 자리를 잰다). HUD는 `set_commission`에서 "덧조건이 있고 게이지가 서는 판"이면 게이지를 글 밑으로 내린다 — 받은 `Commission` 객체의 `modifiers`만 본다.
- **흥정이 가장 가까운 본**(이 계획을 쓸 때 읽음):
  - `scripts/economy/day_state.gd`: 흥정 상태는 `_haggle` · `_haggle_index`(68~69행 — 손님 순번으로 기억, 순번이 다르면 없는 것), `_begin_day`가 지움(855~856행), 저장하지 않음(`saved_state` 636~648행은 아침만). `settle_rules()`(547행) · `_rules_with_haggle`(564~572행)은 사본. `finish_duel`(747~802행) — 750행 `var commission := current_commission()`, 752~753행 `settle(commission, record, economy)`, 758 · 760행이 흥정 열쇠를 싣는다. 정적 `settle`(158~183행)은 `commission.evaluate` · `tip_max`만 읽는다. `boosted_tip_max`(148행). `current_commission()`(401~407행)은 로드한 자원 그대로를 돌려준다.
  - `scripts/commission/counter.gd`: 버튼 자리 — 편 바꾸기 `Rect2(40, 588, 330, 50)`(282~283행, 짝 손님에만) · 흥정 (410, 600) · 돌려보냄 (640, 600) · 맡는다 (900, 590) · 오늘은 그만 (40, 650)(318행). 말풍선 `BUBBLE_RECT` 830×440(71행), 조건 글은 248행 `Ui.add_wrapped(bubble, describe_compact, 18, Ui.ACCENT)`, 쪽으로 듣는 동안 숨기는 노드는 `bubble_hold_from`(247행) · `self_hold_from`(271행) ~ `self_hold_to`(316행) 사이에 만든 것. `_refresh_haggle()`(609~651행)이 버튼 · 성향 줄 · 보수 줄(`PAY_LINE`, 642~643행 · 거절 꼬리 636행이 `commission.tip_max`)을 채운다.
  - `scripts/economy/settlement.gd`: 반응 말풍선 `Rect2(410, 70, 830, 96)`(두 줄), 장부 `Rect2(410, 186, 830, 324)`, 팁 줄 149~153행(`"팁  (흥정 거절 %+d%%)"`), 평판 줄 (432, 514, 808×28), 맡는다 (900, 590), 못 만난 손님 줄 (410, 604). **y 546~586은 비어 있다.**
  - `scripts/duel/duel_scene.gd` 96행: 하루 모드의 결투는 `day.current_commission()`을 받는다(그 객체가 HUD · 조준 덧말 · 어김 글 · 결과판 · `evaluate`에 쓰인다). 연습은 `GameSession.commission`(101~102행), 연습 카드는 `commission_select.gd` `_start(commission)`(831~836행), 카드의 시작 단추 762~770행(`START_WIDTH` 240, 조건 칸 `COND_LINES` 3 · `COND_WIDTH` 540).
- **셈**: `Commission.evaluate`(86~100행) = 본 조건 평균 − 덧조건 감점(바닥 0, 본 조건 0이면 0). 덧조건 클래스는 `penalty(record)`를 가진다. 경제(`data/economy_rules.tres`): 팁 문턱 70 · 전액 기준치 80 · `full_pay_covers_tip` 참 · 흥정 +30%(100점이어야 다 받음) · 거절 팁 −50%.
- **말 규칙의 본**: `tests/client_line_tests.gd` `SETTLE_MAX` 56 · `HAGGLE_MAX` 44 · `FORBIDDEN`(53행 — 숫자 · `%` · 줄바꿈 · 따옴표 · "치료비"). 덧조건 판 사연의 낱말(5057 "찌르" · "물러서", 5231 "맞지", T517 ③ "종" + "전에"/"뒤에", T537 ④ "코앞"). 밀착에서 끝내기는 상단 과녁(모자 · 칼 든 손)에 얹지 않는다(5178 · 5183).
- **대본 줄**(`tests/score_script_tests.gd`): `ROW_COUNT` 147(18행) · `KIND_COUNT` 12 · 이름 "의뢰 쉰"(24행) · 고리 37~60행(40행이 `load(path)`) · `_row`(72~75행) · 줄 끝 438행 `return rows` · `_attack`(479행 — 기본 가운데 = 찌르기) · `_strike` · `_dist`(518행).
- **check의 고름**(`tests/impact.psd1`): `scripts/commission/commission.gd`가 **Full**(21행), `commissions` 규칙 38행 · `trials` 규칙 39행(Tests · Ui), 샤드 82~87행. 새 테스트 파일은 `run_tests.gd`(106행 `meter_mod_tests` 뒤)와 샤드 하나에.
- 번호 자리(쓸 때 Grep): `docs/DECISIONS.md`의 끝은 5237 — 이 계획은 **5238~**. `tests/`의 `T55[6-9]` 0건 — **T556 · T557 · T558**. `ExtraOrder` · `extra_order` · `with_extra_order` · `duel_commission` 0건(`*.gd` · `*.tres` · `*.ps1` · `*.psd1`).
- **스토리 나무의 겹침**(메인이 잰 작업 0의 결과, 2026-12-14): 갈림 `2c67248` 뒤 스토리 나무가 고친 것은 `scripts/economy/day_state.gd` +136/−7뿐(`counter.gd` · `settlement.gd` · `commission.gd` · `commission_select.gd` 0줄), `docs/rules/day-and-reputation.md` +5/−3. 이 계획을 쓰며 그 나무의 `day_state.gd`를 읽어 견줬다: `finish_duel`(그쪽 796~851행)은 818행 주석 한 줄만 다르고 799행 `var commission := current_commission()`은 같다. `_begin_day`(901행~)는 `_guest_count` 줄 **뒤**에 `_open_morning_any` 줄들을 더했고 `_haggle_index = -1` → `day_start_reputation` 두 줄은 같다. 필드는 `_unlocked_today` **뒤**에 `_open_morning_any`(75~76행)를 더했다. → 이 계획의 삽입 자리(아래 1-3)는 그쪽 덩이와 닿지 않는다(사이에 손대지 않은 줄이 하나 이상).

## 목표와 범위

이번 작업으로 확인할 결과:

1. **틀이 선다** — `Commission`에 덤 주문 칸 하나(`extra_order: ExtraOrder` — 덧조건 하나 · 팁 몫 · 의뢰인의 "할 수 있다면 …" · 해냄/놓침의 한 줄). 맡으면 결투 · 채점 · 정산이 **사본**(`with_extra_order()` — 덧조건 끝에 덤 주문의 덧조건, 팁 상한 + 몫)을 쓰고 로드한 자원은 한 글자도 안 바뀐다(T556 ①).
2. **카운터** — 덤 주문이 있는 판의 말풍선에 "덤 주문 — 할 수 있다면 …"과 "맡으면 ⟨덧조건⟩, 팁 최대 +N"이 서고, 왼쪽 아래 단추 "덤 주문도 맡는다"를 누르면(되돌릴 수 없음, 의뢰인은 늘 받아 줌) 보수 줄의 팁 최대가 오른다. 흥정과 함께 쓸 수 있고 차례가 결과를 안 바꾼다(5240, T556 ⑧).
3. **정산** — 맡은 판만 팁 줄에 "덤 주문 +N"이 붙고, 덤 덧조건을 지켰는지에 따라 "덤 주문을 해냈다 — ⟨의뢰인의 한 줄⟩" / "덤 주문을 놓쳤다 — …"가 평판 줄 밑에 선다(5245). 셈은 그대로(본 조건 − 감점, 오른 팁 상한). 평판 · 해낸 일 · 플래그는 충족도 그대로.
4. **시험 둘**(5247, `data/trials/r10b_*`) — 게이지 없는 판(첫 피 + 덤 물러섬 금지)과 게이지 판(받아 주기 + 덤 찌르기 금지). 연습 카드의 둘째 단추 "덤 주문까지 맡는다"로 창에서 결투를 해 보고, 카운터 · 정산은 헤드리스 하루 픽스처(T558)와 UI 장 셋으로 본다(5246). 대본 줄 147 → **154**(맡음 · 안 맡음이 같은 대본에서 갈린다).
5. **바뀌지 않음**: 덤 주문 칸이 빈 판(지금 두 트리의 모든 판 + 시험 열여덟)의 카운터 · 정산 · 저장 · 결과 사전이 글자까지 같다. 판정 · 뇌 · 이벤트 종류 · 기록 키 0줄(E1 — `duel_scene.gd`는 96행의 부름 하나만 바꾼다). 이벤트 골든 · 걷기 골든 · 통계 층 · UI 찍기 바탕이 그대로(새 장 셋만 NEW). 걷기 · 봇은 덤 주문을 고르지 않는다(Grep 0).

범위 밖: 진짜 판(`data/commissions/`)에 덤 주문을 붙이기(R10d), 덤 주문으로 버릇 피하기(5242 — R10d가 필요하면 연다), 덤 주문 둘 · 덤 주문을 고르는 차림표, 짝 손님 자리의 덤 주문(5241), 새 소리 열쇠(단추는 기본 딸깍), 진짜 하루에서 고르는 시험 날(5246), 봇 걸음(5247 — 시험의 본 조건 판 길이는 같은 상대 · 같은 칸의 진짜 판에서 이미 잰 띠를 물려받는다), CLAUDE.md(요약 줄 고침은 R10e가 제안).

## 설계 결정 (임시 — 모두 "메인이 대신 고름"의 폭 안. 번호는 작업 0-1이 다시 본다)

### 5238 덤 주문의 틀 — 자원 하나 · 칸 하나 · 사본 함수 하나

- 새 `scripts/commission/extra_order.gd` — `class_name ExtraOrder extends Resource`: `@export var modifier: CommissionCondition`(덧조건 하나 — `ForbidCondition` · `TimedCondition` · `CloseFinishCondition`), `@export var tip_bonus := 0`(팁 상한 `tip_max`에 더하는 돈 — 덧붙임 % 앞의 값), `@export var ask_line := ""`(카운터에서 의뢰인이 내미는 한 줄, "할 수 있다면"으로 시작), `@export var done_line := ""` · `@export var missed_line := ""`(정산의 한 줄 — 비면 공통 문구).
- `Commission`에 `@export var extra_order: ExtraOrder` 한 칸(비면 null — 지금 모든 `.tres`는 이 줄이 없어 null이다).
- `Commission.with_extra_order() -> Commission`: `extra_order`(또는 그 `modifier`)가 null이면 **`self`**(같은 객체 — 옛 길이 한 줄도 다르게 돌지 않는다). 아니면 `duplicate(false)` 사본에 **새 배열**로 `modifiers` = 원래 덧조건 + `extra_order.modifier`, `tip_max` = 원래 + `maxi(tip_bonus, 0)`, 사본의 `extra_order` = null(두 번 잇지 않게). 로드한 자원은 고치지 않는다(로드맵 R10b 줄 · tech 1회차 제안). 덧조건 객체는 같은 것을 가리킨다(덧조건 클래스는 기록만 읽어 상태가 없다).
- 까닭: 결투 · HUD · 조준 덧말 · 어김 글 · 결과판 · `evaluate` · 정산이 모두 `Commission` 하나의 `modifiers` · `tip_max`를 읽는다 — 사본 하나를 넘기면 그 길들을 한 줄도 안 고치고 덤 주문이 선다(E1). 되돌리기 쉬움(칸 · 함수를 빼면 끝).

### 5239 맡음의 기억 — 흥정 꼴(손님 순번 · 편), 저장 안 함

- `DayState`에 `_extra_index := -1` · `_extra_side := -1`(맡은 손님의 순번 · 편). 맡음은 **그 손님 · 그 편**에서만 산다 — 다음 손님 · 다른 편이면 없는 것. `_begin_day`가 둘을 -1로(흥정의 855~856행 바로 뒤). 저장 0줄(저장은 아침뿐 — E3).
- 새 함수: `offered_extra() -> ExtraOrder`(지금 손님의 덤 주문 — 손님이 없거나 짝 자리거나 `modifier`가 비면 null), `can_take_extra() -> bool`(카운터 · `offered_extra()` 있음 · 아직 안 맡음), `take_extra() -> bool`(못 맡으면 아무것도 안 바꾸고 false — **되돌릴 수 없다**, 흥정과 같은 단추 꼴), `extra_taken() -> bool`, `duel_commission() -> Commission`(맡았으면 `current_commission().with_extra_order()`, 아니면 `current_commission()` **그 객체**), `extra_tip_gain() -> int`(`boosted_tip_max(tip_max + tip_bonus, settle_rules()) − boosted_tip_max(tip_max, settle_rules())` — 안 내밀면 0. 카운터 글과 정산 열쇠가 같은 셈).
- 바뀐 부름 둘(기존 줄을 고치는 것은 이 둘뿐): `day_state.gd` 750행 `current_commission()` → `duel_commission()`, `duel_scene.gd` 96행 `day.current_commission()` → `day.duel_commission()`. 안 맡은 판에서는 같은 객체라 글자까지 같다.

### 5240 흥정과 함께 — 둘 다 되고, 차례가 결과를 안 바꾼다

흥정은 기본 보수 · 전액 기준치를, 덤 주문은 조건 · 팁 상한을 바꾼다 — 다른 축이라 막지 않는다. `settle_rules()`(흥정)과 사본의 `tip_max`(덤 주문)가 따로 들어가 곱해지니 누른 차례와 상관없이 같은 정산이다(T556 ⑧). 받아 준 흥정 + 덤 주문은 "100점이어야 다 받는다" 위에 감점이 얹히는 가장 센 판이다 — 고르는 맛으로 두고 판 R13 ③(이 계획의 ④)이 거른다. 거절당한 흥정은 팁 덧붙임을 깎으니 "팁 최대 +N"의 N도 같이 줄고 카운터 글이 그 값을 보인다. 되돌리기 쉬움(막으려면 `can_take_extra`에 `haggle_state() == NONE` 한 줄).

### 5241 짝 손님 자리에는 덤 주문이 없다

`offered_extra()`가 `partner_commission() != null`이면 null, 데이터 규칙(T557 ③)이 `partner`가 있는 판과 누군가의 `partner`인 판에 `extra_order`를 막는다. 까닭: 단추 자리(왼쪽 아래 `Rect2(40, 588, 330, 50)`)가 편 바꾸기 단추와 같고, 편 바꾸기가 맡은 덤 주문의 주인을 바꾼다(흥정은 편을 굳힌다 — 결정 750). 되돌리기 쉬움.

### 5242 덤 주문의 데이터 규칙(T557 — 두 트리)

1. 덤 주문은 **제 `modifiers`가 빈 판에만** — 덤 주문을 맡아도 덧조건은 하나(게이지 판의 "하나까지" E2와 같은 쪽, 덧조건 둘의 짝 규칙 5172를 덤 주문 칸에 끌어오지 않는다).
2. `modifier`의 종류: 찌르기 · 물러섬 · 맞음 금지, 종 전에 · 종 뒤에, 밀착에서 끝내기. **버릇 피하기는 ✕**(피하는 손이 있는 상대 · 07의 짝 규칙이 사연 쪽 테스트(T537 · T547)에 묶여 있다 — R10d가 쓰고 싶으면 그 규칙을 이 칸까지 넓히고 연다).
3. 게이지 판이면 `with_extra_order()` 사본이 짝 표 ○(T553이 사본까지 본다). 게이지 없는 판(첫 피 · 부위): 밀착에서 끝내기는 과녁이 모자 · 칼 든 손인 판에 ✕(5178 · 5183), 시간 창은 `bell_sec` 30~120 · `miss_penalty` > 0(T517과 같은 값 띠).
4. `tip_bonus`는 1 이상 `tip_max` 이하. `modifier`의 감점 값은 0보다 크다.
5. **말 규칙**: `ask_line`은 "할 수 있다면"으로 시작하고 34자 이하 · `FORBIDDEN` 없음 · 종류의 낱말(찌르기 "찌르", 물러섬 "물러서", 맞음 "맞지", 종 전에 "종" + "전에", 종 뒤에 "종" + "뒤에", 밀착 "코앞")이 든다. `done_line` · `missed_line`은 비거나 30자 이하 · `FORBIDDEN` 없음. 사연 쪽(5057 · 5231)의 낱말 규칙은 덤 주문 판의 **사연에는 걸지 않는다** — 덤은 사연이 아니라 한 줄이 말한다(사연이 이미 같은 것을 요구하면 "덤"이 아니다 — 그 거름은 design 검토 · R10d 작업 0의 몫).
6. 덤 주문 판의 `partial_line` · `fail_line`은 덤 덧조건 어김으로 깎인 판에도 참이어야 한다(5058 꼴 — 시험 둘은 "부탁한 그대로는 아니었소" 꼴로 쓴다). 자동 검사는 없다(뜻의 규칙).

### 5243 팁 몫의 시작 값 — 팁 상한의 절반(올림)

경제(전액 기준치 80 · 팁 문턱 70 · 전액이 팁까지)로 센 덤 주문 판(감점 25)의 손익: 깨끗이 지키면 +몫, 한 번 어기면(75점 → 보수 비율 94) 본전 근처(시험 ② 기본 40 · 팁 20 · 몫 10: 안 맡고 100점 60 / 맡고 한 번 어김 62), 두 번 어기면(50점 → 팁 0) 크게 잃는다(25 — −35). "한 번은 봐주고 두 번이면 아프다" — 판 R13 ③(이 계획의 ④)의 "늘 맡는 정석 / 아무도 안 맡음 / 고를 만함"이 거른다. 값은 시험 `.tres` 칸이라 되돌리기 쉬움.

### 5244 화면 자리

- **카운터**: 말풍선의 조건 글(248행) 바로 뒤에 `ExtraLine`(18pt, 흰색 — 본 조건 글의 강조색과 갈라 덤임을 보인다). 맡기 전 두 줄 `"덤 주문 — %s\n맡으면 %s, 팁 최대 +%d"`(`ask_line` · `modifier.describe()` · `extra_tip_gain()`), 맡은 뒤 한 줄 `"맡은 덤 주문 — %s, 팁 최대 +%d"`. 단추 `ExtraOrder` `Rect2(40, 588, 330, 50)`(편 바꾸기 자리 — 5241로 함께 서지 않는다) "덤 주문도 맡는다" → 맡은 뒤 "덤 주문을 맡았다"(꺼짐, `HaggledButton` 꼴). 둘 다 쪽으로 듣는 동안 숨는 범위 안에 만든다(마지막 쪽과 함께 선다). 보수 줄(`PayLine`)과 흥정 거절 꼬리의 팁 최대는 `duel_commission().tip_max`로 — 맡은 뒤에만 값이 오른다.
- **정산**: 팁 줄 이름의 괄호를 조각 목록으로(`흥정 거절 -50%` · `덤 주문 +N`을 " · "로 — 조각이 흥정 거절 하나면 옛 글 그대로). 평판 줄 밑 `ExtraOrderLine` `Rect2(432, 548, 808, 28)` 18pt — 해냄 `"덤 주문을 해냈다 — %s"`(흰색) · 놓침 `"덤 주문을 놓쳤다 — %s"`(강조색), `%s`는 의뢰인의 한 줄(비면 공통 문구 "덤으로 부탁드린 것까지 들어주셨군요." / "덤으로 부탁드린 것은 어긋났네요."). 의뢰인의 말이라 접두 뒤부터 흐른다(6075 — 카운터 172~173행의 `TextFlow.attach(label, 화자, 범위, 앞머리 길이)` 꼴, 범위는 정산 120행과 같은 것).
- **연습 카드**(`commission_select.gd` `_build_card`): 덤 주문이 있는 카드만 시작 단추 자리를 세로 상자 `CommissionStarts`로 바꿔 옛 단추 밑에 둘째 단추 `CommissionStartExtra` "덤 주문까지 맡는다"(16pt, 폭 `START_WIDTH`, 말풍선 도움말 `"%s\n%s · 팁 최대 +%d"` — `ask_line` · `modifier.describe()` · `tip_bonus`), 누르면 `_start(commission.with_extra_order())`. 덤 주문이 없는 카드는 노드 나무가 지금 그대로.
- 결투 화면은 고치지 않는다 — 사본의 `modifiers`라 조건 글 · 조준 덧말 · 어김 글 · 게이지 자리(R10a 5227)가 저절로 선다.

### 5245 정산의 해냄 · 놓침

맡은 판만 결과 사전에 열쇠 셋을 더한다(안 맡은 판의 사전은 글자까지 그대로): `extra_tip`(= `extra_tip_gain()`), `extra_state` — **놓침** = 덤 덧조건의 `penalty(record) > 0` · **해냄** = 감점 0이고 충족도 > 0 · **없음** = 감점 0이고 충족도 0(본 조건을 못 해낸 판 — 줄을 세우지 않는다, 반응 말풍선이 이미 말한다), `extra_line`(놓침이면 `missed_line`, 아니면 `done_line`). 해냄 · 놓침은 표시만이고 돈 · 평판 · 플래그 · 해낸 일 수는 충족도의 셈 그대로(덤 주문이 셈을 따로 갖지 않는다 — E3 "그대로의 셈"). 의뢰인의 한 줄은 이 계획에서 세운다(로드맵이 R10d로 넘겨도 된다고 했지만 판 R13 물음 ④ "결과 줄에서 사연과 이어져 읽혔나"의 재료라 앞당김).

### 5246 시험의 길(E6) — 연습 카드의 단추 + 헤드리스 하루 + UI 장

- 창: 연습 카드의 둘째 단추(5244)로 덤 주문을 맡은 결투를 해 본다(결과판이 덤 덧조건의 줄을 보인다). 돈은 안 보인다.
- 카운터 · 정산: 테스트가 시험 `.tres`를 넣은 메모리 하루(`DayData`)를 지어 카운터 화면에서 단추를 누르고 정산 화면까지 간다(T558 — `tests/day_tests.gd`의 `_spawn_screen` · `_press` · `_label_text`). 사람 눈에는 UI 장 셋(`counter-extra` · `counter-extra-taken` · `settle-extra`)으로.
- **시험 날(진짜 하루를 시험 판으로 여는 길)은 두지 않는다** — 하루는 폐점에서 저장 슬롯 하나를 쓰고(사용자의 가게를 덮을 수 있다), 일정 · 세션 파일을 고쳐야 한다. 진짜 하루에서 고르는 손맛은 R10d 뒤 판 R14가 본다. 되돌리기 쉬움(필요하면 R10d 앞에 따로).

### 5247 시험 둘(`data/trials/`, 본 조건 판 길이는 물려받음 — 봇 걸음 없음)

| 파일 | 의뢰인 × 상대 | 본 조건 · 칸(물려받은 판) | 덤 주문 | 팁 몫 |
|---|---|---|---|---|
| `r10b_blood_stand.tres` | 양봉가 체칠리아(`cecilia.png`) × 01 바르톨로 | 첫 피, 자세 칸 그대로(`first_blood.tres`와 같은 상대 · 같은 칸), 광장, 기본 30 · 팁 15 · 흥정 3 | 물러섬 금지(`kind` 1, `penalty_per` 25) | 8 |
| `r10b_hold_no_thrust.tres` | 세관 검사관 코르넬리아(`cornelia.png`) × 03 로렌초 | 받아 주기 `blocks_needed` 8 · `early_touch_penalty` 35 · 자세 7 · 3(`variants/washer_ledger.tres`와 같은 상대 · 같은 칸), 광장, 기본 40 · 팁 20 · 흥정 2 | 찌르기 금지(`kind` 0, `penalty_per` 25) | 10 |

- 까닭: 게이지 없는 판 하나 · 게이지 판 하나(짝 표 ○ 받아 주기 × 찌르기)로 두 갈래(T553 사본 · R10a 화면 자리)를 다 지난다. 바르톨로의 버릇은 막히면 크게 휘두르기라 물러서 피하는 손이 자연스럽고 덤이 그것을 막는다(올려 막기로 받기 — 다른 손). 받아 주기는 다 받은 뒤 한 칼로 끝내니 찌르기 금지가 마무리를 베기로 바꾼다. 앞 시험의 의뢰인(오타비아 · 가스파로 · 넬라 · 타데오)과 겹치지 않는다.
- 봇 걸음을 안 두는 까닭: 봇은 덧조건을 모르고 쳐서 판 길이 · 본 조건 띠는 덤과 상관없다 — 같은 상대 · 같은 칸의 진짜 판(`first_blood` · `washer_ledger`)이 이미 잰 띠를 그대로 갖는다. 받아 주기 × 찌르기 짝이 이름뿐인지(봇 `modscore,`)는 R10c · R10d가 진짜 판에 쓸 때 재고(로드맵 R10c 줄), 판 R13 ①이 손으로 거른다(위험 R4).
- **글(초안 — design 검토가 말투를 본다. 말투는 체칠리아 `variants/court_beehive.tres`의 "~습니다", 코르넬리아 `variants/customs_boots.tres`의 "~소")**:
  - ① 사연: "양봉가 체칠리아입니다. 바르톨로 나리 댁 하인들이 지나가며 제 벌통을 걷어찼습니다. 따졌더니 나리가 칼로 가리자 하십니다. 그분은 공격이 막히면 성을 못 이기고 크게 휘두르신답니다.⏎피 한 방울이면 사과를 받기로 했습니다. 벌은 한 번 쏘고 맙니다. 칼도 한 번이면 됩니다." · 덤 "할 수 있다면 멀찍이 물러서지는 말아 주십시오." · 해냄 "멀찍이 안 물러서셨지요. 벌치기들이 다 봤습니다."(v1.1 — design 제안: 판정은 멀리로 물러설 때만 감점하니 "한 걸음도"는 판정보다 넓었다) · 놓침 "물러서신 걸 하인들이 웃더군요. 그래도 고맙습니다." · 해냄(정산) "사과를 받았습니다. 걷어찬 벌통은 하인들이 다시 세워 놓았습니다." · 부분 "피는 봤습니다만 부탁드린 그대로는 아니었습니다. 조금 덜겠습니다." · 못 해냄 "사과는 못 받았습니다. 벌통은 제가 다시 세우지요." · 돌려보냄 "알겠습니다. 벌통은 제가 지키지요."
  - ② 사연: "세관의 코르넬리아요. 멋쟁이 로렌초가 또 짐 검사를 마다하고 칼을 뽑았소. 그자는 칼이 세 번 스치면 성나서 뛰어드오.⏎항구 법에 검사관 쪽은 먼저 칼을 댈 수 없소. 그자의 칼을 여러 번 받아 준 다음에 이기시오. 다 받기 전에 먼저 대면 법을 어긴 것이 되오." · 받아 주기 귀띔 `early_hint` "아직이오" · `ready_text` "이제 치시오" · 덤 "할 수 있다면 끝낼 때도 찌르지 말고 베어 주시오." · 해냄 "벤 자리라 서류엔 칼부림으로만 적겠소. 깔끔하오." · 놓침 "찌른 자리는 서류에 흉기로 남소. 번거롭게 됐소." · 해냄(정산) "그자 짐에서 신고 안 한 레이스가 나왔소. 규정대로 수당이오." · 부분 "받기는 받았는데 부탁한 그대로는 아니었소. 그만큼 덜겠소." · 못 해냄 "법대로 되지 않았소. 수당은 없소." · 돌려보냄 "알겠소. 짐 검사는 다음 배에서 하겠소."
  - 첫 문단의 귀띔: 01 "막히면" · 03 "스치"(T510 `HINT_WORDS`). 사연은 280자 · 문단 둘 안, 숫자 없음, 덤의 요구(물러서지 말 것 · 찌르지 말 것)를 사연이 미리 말하지 않는다. 평판 0 · 플래그 비움(T510).

## 작업 0 (구현 전, 메인 — 그때의 나무에서 다시 본다)

| # | 할 일 | 기록 |
|---|---|---|
| 0-1 | `git -C C:/godot/bravi-r02b log --oneline -3`이 `R10a-meter-modifiers`의 `047ce11`(또는 그 위 이 계획의 C0 커밋)인지 보고 그 위에 가지 `R10b-extra-order`를 낸다. 번호 자리: `docs/DECISIONS.md`의 `^- 52(3[89]|4\d)\.` 0건, `tests/`의 `T55[6-9]` 0건. 모자라면 다음 빈 띠를 Grep으로 | 보고서 1번 |
| 0-2 | **스토리 나무 겹침(W1)**: `git -C C:/godot/bravi-096e2 diff 2c67248 HEAD -- scripts/economy/day_state.gd`를 다시 보고, 이 계획의 다섯 자리 — (ㄱ) 필드: 69행 `_haggle_index` 바로 뒤, (ㄴ) `_begin_day`: 856행 `_haggle_index = -1` 바로 뒤, (ㄷ) 새 함수 덩이: 743행 `haggle()` 끝 뒤(746행 `finish_duel` 머리 주석 앞), (ㄹ) 750행 한 줄, (ㅁ) 760행 뒤 덩이 — 가 그쪽 덩이와 겹치거나 맞닿지 않는지(사이에 손대지 않은 줄 하나 이상) 적는다. 같은 명령에 `--stat`으로 `scripts/commission scripts/economy/settlement.gd scripts/duel/duel_scene.gd docs/rules/commissions.md docs/rules/day-and-reputation.md tests/meter_mod_tests.gd tests/manuscript_tests.gd tests/score_script_tests.gd tests/ui_shots.gd tests/run_tests.gd tests/impact.psd1`(0이 아니면 그 줄을 알림 줄에). 겹치면 그 자리만 옮겨 지시문에 적는다(기존 줄을 다시 쓰지 않는 원칙은 그대로). 이 계획은 그 나무를 고치지 않는다 | 지시문 · HANDOFF 알림 |
| 0-3 | 새 이름이 나무에 없는지 Grep(`*.gd` · `*.tres` · `*.ps1` · `*.psd1`): `ExtraOrder` · `extra_order` · `with_extra_order` · `duel_commission` · `offered_extra` · `can_take_extra` · `take_extra` · `extra_taken` · `extra_tip_gain` · `_extra_index` · `_extra_side` · `_extra_button` · `_extra_line` · `_refresh_extra` · `_on_take_extra` · `ExtraLine` · `ExtraOrderLine` · `CommissionStarts` · `CommissionStartExtra` · `extra_order_tests` · `r10b_` · `counter-extra` · `settle-extra` · `EXTRA_` | 보고서 1번 |
| 0-4 | 근거의 파일:줄 다시 확인: `day_state.gd` 68~69 · 148 · 158~183 · 547 · 564~572 · 636~648 · 736~743 · 747~760 · 855~856, `counter.gd` 247~248 · 271 · 280~285 · 316~318 · 609~651, `settlement.gd` 114~122 · 149~153 · 168~172, `duel_scene.gd` 96, `commission.gd` 23 · 47 · 155~159, `commission_select.gd` 762~770 · 831~836, `meter_mod_tests.gd` 155~165 · 377~402, `manuscript_tests.gd` 248~257, `score_script_tests.gd` 18 · 24 · 37~49 · 72~75 · 438, `ui_shots.gd` 40 · 180~181, `impact.psd1` 38 · 39 · 82~87, `run_tests.gd` 106. 옮겨졌으면 지시문의 줄 번호를 고쳐 넘긴다 | 지시문 |
| 0-5 | 걷기 · 봇이 덤 주문을 안 고르는지: `take_extra\|extra_order` Grep이 `tests/story_walk.gd` · `tests/*walk*.gd` · `tests/duel_stats.gd` · `tests/duel_bots.gd`에서 0건(C1 뒤 다시 — 0건이어야) | 보고서 2번 |
| 0-6 | 새 테스트 파일이 들 샤드: `impact.psd1` 82~87행 가운데 마지막 `-Full` 기록에서 가장 가벼운 쪽(없으면 `haggle_tests`가 든 B) | 1-9 |

**구현자 지시문에 옮길 것(모든 C 공통)**: Edit로만 고치고 다시 읽지 않는다. 세션 폴더 밖(`C:/godot/bravi-r02b`)의 파일은 고칠 범위를 offset · limit으로 한 번 Read한 뒤 Edit(새 파일 Write는 그대로). `ui_shots.gd`처럼 긴 파일은 작업 목록의 줄 범위만 읽는다. 로드한 자원을 고치지 않는다(테스트는 `.duplicate(true)` · `.new()` · `with_extra_order()`). 주석은 "왜"만 한 줄. **고치는 기존 줄은 작업 목록에 적은 것뿐**: `day_state.gd` 750행 한 줄, `duel_scene.gd` 96행 한 줄, `counter.gd` 636 · 643행의 `commission.tip_max` 둘, `settlement.gd` 149~152행(팁 이름), `commission_select.gd` 770행(`row.add_child(button)`), `meter_mod_tests.gd` 380~382행, `score_script_tests.gd` 18 · 24 · 40행 둘레 — 그 밖은 새 줄 · 새 함수만. `duel_core.gd` · `opponent_brain.gd` · `scripts/ai/*` · `duel_hud.gd` · `opponent_view.gd` · `*_condition.gd` · `data/commissions/` · `data/days/` · `data/tales/` · `data/story/`는 0줄(고쳐야 할 것처럼 보이면 멈추고 보고). 범위 밖은 보고만. Godot는 돌리지 않는다.

## 작업 목록

### C1 — 틀 · 카운터 · 정산 · 연습 카드 · 테스트 (코드 + 테스트, 데이터 0 — 구현자)

| # | 대상 | 할 일 | 확인 |
|---|---|---|---|
| 1-1 | 새 `scripts/commission/extra_order.gd` | 5238의 `class_name ExtraOrder extends Resource` — 칸 다섯(`modifier` · `tip_bonus` · `ask_line` · `done_line` · `missed_line`), 머리 주석 한 줄 "의뢰인이 내미는 덤 주문 하나 — 맡으면 덧조건이 얹히고 팁 상한이 오른다(R10b 5238, 사용자 5225)". 함수 없음 | T556 ① |
| 1-2 | `scripts/commission/commission.gd` 47행 뒤 · 파일 끝(159행 뒤) | 47행 뒤에 주석 한 줄 + `@export var extra_order: ExtraOrder`. 파일 끝에 `func with_extra_order() -> Commission`(5238 그대로 — `self` 길, `duplicate(false)` + 새 `Array[CommissionCondition]` 배열 + `tip_max` + 사본의 `extra_order = null`). 주석 "맡은 덤 주문의 사본 — 로드한 자원은 고치지 않는다, 덤 주문이 없으면 같은 객체(R10b 5238)" | T556 ① |
| 1-3 | `scripts/economy/day_state.gd` (ㄱ)~(ㅁ) — 작업 0-2의 자리 | (ㄱ) 69행 뒤: 주석 "덤 주문을 맡은 손님의 순번 · 편. 다르면 맡지 않은 것(R10b 5239 — 흥정 꼴, 저장 안 함)" + `var _extra_index := -1` · `var _extra_side := -1`. (ㄴ) 856행 뒤: `_extra_index = -1` · `_extra_side = -1`. (ㄷ) 743행 뒤(빈 줄 둘을 지키고): 5239의 함수 여섯 `offered_extra` · `can_take_extra` · `take_extra` · `extra_taken` · `duel_commission` · `extra_tip_gain`(각 `##` 한 줄). **(v1.1 — tech 제안)** `extra_tip_gain()`은 날것의 `tip_bonus`가 아니라 사본에서 끌어온다: `boosted_tip_max(current_commission().with_extra_order().tip_max) - boosted_tip_max(current_commission().tip_max)`(인자 꼴은 지금의 `boosted_tip_max` 부름을 따른다) — 카운터의 "팁 최대 +N" · 정산 열쇠 `extra_tip` · 실제 정산이 한 셈에서 나온다. `extra_taken()` = `offered_extra() != null and _extra_index == index and _extra_side == _side`. (ㄹ) 750행 `var commission := current_commission()` → `var commission := duel_commission()`. (ㅁ) 760행 뒤: 주석 "덤 주문을 맡은 판만 — 안 맡은 판의 결과 사전은 글자까지 그대로(R10b 5245)" + `if extra_taken():` 덩이 — `result["extra_tip"] = extra_tip_gain()`, `var missed := offered_extra().modifier.penalty(record) > 0`, `result["extra_state"] = "missed" if missed else ("done" if int(result["score"]) > 0 else "none")`, `result["extra_line"] = offered_extra().missed_line if missed else offered_extra().done_line`. `can_switch_side` · `haggle` · `saved_state` · `restore` · `current_commission` 0줄 | T556 ②~⑨ |
| 1-4 | `scripts/duel/duel_scene.gd` 96행 | `commission = day.current_commission()` → `commission = day.duel_commission()`. 위 주석 한 줄 "맡은 덤 주문은 사본으로 — HUD · 덧말 · 어김 글 · 결과판이 그 덧조건을 본다(R10b 5239)". 다른 줄 0 | 이벤트 골든 same · T556 ⑩ |
| 1-5 | `scripts/commission/counter.gd` 상수 곁(57행 앞) · 필드(91행 곁) · 248행 뒤 · 284행 뒤 · 636 · 643행 · 651행 뒤 · 새 함수 둘 | 상수: `EXTRA_OFFER := "덤 주문 — %s\n맡으면 %s, 팁 최대 +%d"` · `EXTRA_TAKEN := "맡은 덤 주문 — %s, 팁 최대 +%d"` · `EXTRA_BUTTON := "덤 주문도 맡는다"` · `EXTRA_BUTTON_TAKEN := "덤 주문을 맡았다"` · `EXTRA_BUTTON_RECT := Rect2(40, 588, 330, 50)`(주석 "편 바꾸기 단추 자리 — 짝 손님에는 덤 주문이 없다(5241)"). 필드 `var _extra_button: Button` · `var _extra_line: Label`. 248행 뒤: `if day.offered_extra() != null:` → `_extra_line = Ui.add_wrapped(bubble, "", 18, Color.WHITE)`, 이름 `ExtraLine`. 284행 뒤(편 바꾸기 덩이 뒤, `_refresh_haggle()` 앞): `if day.offered_extra() != null:` → `Ui.add_button(self, EXTRA_BUTTON, 18, "ExtraOrder")`, 자리 · 크기 `EXTRA_BUTTON_RECT`, `pressed` → `_on_take_extra`. 636 · 643행의 `commission.tip_max` → `day.duel_commission().tip_max`(안 맡은 판은 같은 객체). `_refresh_haggle()` 끝(651행 뒤)에 `_refresh_extra()` 한 줄. 새 `func _refresh_extra()` — 둘 다 null이면 곧 돌아감, 맡았으면 단추 꺼짐 · `EXTRA_BUTTON_TAKEN` · `theme_type_variation = &"HaggledButton"` · 글 `EXTRA_TAKEN`, 아니면 `EXTRA_OFFER`(5244의 인자). 새 `func _on_take_extra()` — `day.take_extra()`가 거짓이면 돌아감, `_refresh_haggle()`, 단추 `release_focus()`(흥정 665~666행 꼴, 소리는 단추의 기본) | T558 ① ② |
| 1-6 | `scripts/economy/settlement.gd` 상수 곁(21행 뒤) · 149~152행 · 172행 뒤 | 상수 `EXTRA_DONE := "덤 주문을 해냈다 — %s"` · `EXTRA_MISSED := "덤 주문을 놓쳤다 — %s"` · `EXTRA_DONE_WORDS := "덤으로 부탁드린 것까지 들어주셨군요."` · `EXTRA_MISSED_WORDS := "덤으로 부탁드린 것은 어긋났네요."` · `EXTRA_LINE_RECT := Rect2(432, 548, 808, 28)`(주석 "평판 줄과 단추 사이의 빈자리 — 덤 주문을 맡은 판만(R10b 5244)"). 149~152행: `tip_parts: Array[String]`에 거절이면 `"흥정 거절 %+d%%" % [-tip_cut]`, `extra_tip > 0`이면 `"덤 주문 +%d" % extra_tip`, 비지 않으면 `tip_name += "  (%s)" % " · ".join(PackedStringArray(tip_parts))` — 거절 하나면 옛 글과 글자까지 같다. 172행 뒤(평판 줄 덩이 뒤): `extra_state`가 `"done"` · `"missed"`일 때만 `ExtraOrderLine`(18pt, 해냄 흰색 · 놓침 `Ui.ACCENT`, 글은 접두 % (`extra_line` 또는 공통 문구)), `TextFlow.attach(label, 화자, 120행과 같은 범위, 접두 길이)` | T558 ③ |
| 1-7 | `scripts/commission/commission_select.gd` 762~770행 | `var holder: Container = row` — `commission.extra_order != null`이면 `VBoxContainer`(이름 `CommissionStarts`, 사이 6)를 `row`에 붙여 `holder`로. 옛 `button`은 그대로 만들어 `holder.add_child(button)`(770행 `row.add_child(button)`을 바꿈). 덤 주문 카드만 둘째 단추 `CommissionStartExtra`(5244 — 글 · 16pt · 폭 `START_WIDTH` · 도움말, `Ui.hook_sound`, `pressed` → `_start.bind(commission.with_extra_order())`). 덤 없는 카드의 노드 나무는 지금과 같다 | T558 ④ · UI `select*` 같음 |
| 1-8 | 새 `tests/extra_order_tests.gd` | **T556 · T557 · T558**(아래 "테스트" — C1에서는 T557 ⑤ · T558 ② ④의 시험 판 줄을 빼고 쓴다. C2가 더한다). 도우미는 `tests/haggle_tests.gd`의 꼴(`Day := preload("res://tests/day_tests.gd")`, `_d._fixed_commission` · `_d._record` · `_d._spawn_screen` · `_d._press` · `_d._label_text` · `_d.cleanup`) | T556 · T557 · T558 OK |
| 1-9 | `tests/run_tests.gd` 106행 뒤 · `tests/impact.psd1` 38 · 39행 Tests · 82~87행 샤드 | `"res://tests/extra_order_tests.gd"`, `commissions` · `trials` 규칙 Tests에 `'extra_order_tests'`, 샤드는 작업 0-6이 고른 쪽 끝에 | check 표 점검 OK |
| 1-10 | `tests/meter_mod_tests.gd` 160~164행 · 380~382행 · 395~397행 | T553 ①②: 고리 안에 `if c.extra_order != null: errs.append_array(_judge(c.with_extra_order(), metered, c.resource_path.get_file() + " + 덤 주문"))`(덤 주문 판은 제 덧조건이 비어 있다 — 5242 ①). T554 ③: `r10a_` 거름을 "`r10a_`이거나, `r10b_`이면서 `DuelHud.has_meter(tc)`"로 넓히고 `r10b_`이면 `tc.with_extra_order()`를 띄운다(C1에서는 그런 판이 0 — 빈 고리). 옛 자리 목록(397행)에 `"덤 안 맡음"` — `r10b_hold_no_thrust`가 있으면 그 `.duplicate(true)`(덤 칸이 있어도 맡지 않으면 옛 자리)는 C2에서 더한다 | T553 · T554 OK |
| 1-11 | `tests/manuscript_tests.gd` 249~257행(T75) | 고리 끝에 덤 주문 판이면 그 사본도 같은 셈(사본이 게이지 + 덧조건이면 251행처럼 건너뜀, 아니면 덧조건 판의 한도 76) — 실패 글 앞에 "덤 주문 사본 · ". 지금 `data/commissions`의 덤 주문 판 0 → R10d가 판을 붙일 때 서는 문 | T75 OK |

**C1의 통과 조건**: `check.ps1` `CHECK: OK` — T556 · T557(①~④) · T558(① ③ — 메모리 판) · T553 · T554 · T75 · T55(흥정) · T33 · T39 OK, 다른 테스트 전부 PASS, 골든(이벤트 · 걷기) same, 통계 층 same, **UI `SAME` 전부(`DIFF 0 · NEW 0`)** — 한 장이라도 다르면 멈춤(덤 칸이 빈 판에서 카운터 · 정산 · 연습 카드의 "옛 길 그대로"가 샌 것). 작업 0-5의 Grep 0건.

### C2 — 시험 둘 · 대본 줄 · 화면 시험 · UI 장 셋 (데이터 + 테스트 — 구현자)

| # | 대상 | 할 일 | 확인 |
|---|---|---|---|
| 2-1 | 새 `data/trials/r10b_blood_stand.tres` · `r10b_hold_no_thrust.tres` | 5247의 표 · 글 그대로. 꼴: ① 머리 · 첫 피 칸은 `data/trials/r08a_no_thrust.tres`, ② 받아 주기 칸 · 자세 칸은 `variants/washer_ledger.tres` 10~15 · 23~24행. 덤 주문은 sub_resource 둘 — 덧조건(`forbid_condition.gd`, `kind` · `penalty_per`)과 `ExtraOrder`(`extra_order.gd`, `modifier = SubResource(...)` · `tip_bonus` · 글 셋), `[resource]`에 `extra_order = SubResource(...)`. **`modifiers` 줄은 쓰지 않는다**(5242 ①). 새 uid 없이(ext_resource에 uid를 안 붙인 꼴), `load_steps`는 ext + sub 수 + 1 | T510 · T553 · T557 OK |
| 2-2 | `tests/extra_order_tests.gd` | T557 ⑤, T558 ② ④의 시험 판 줄(아래 "테스트") | T557 · T558 OK |
| 2-3 | `tests/meter_mod_tests.gd` 397행 | 옛 자리 목록에 `"덤 안 맡음": (load(R10B_HOLD) as Commission).duplicate(true)`(상수 `R10B_HOLD := "res://data/trials/r10b_hold_no_thrust.tres"`를 19행 곁에) | T554 ③ OK · INFO에 r10b 한 판 |
| 2-4 | `tests/score_script_tests.gd` 37~49행 · 72~75행 뒤 · 438행 앞 · 18 · 24행 | 새 `_row_x(...)` = `_row(...)`에 `"extra": true`. 고리: 40행 `load` 뒤 `if bool(row.get("extra", false)):` — `extra_order`가 null이면 `"[%s] 덤 주문 칸이 없다"` 오류 + `continue`, 아니면 `commission = commission.with_extra_order()`, 이름표 끝에 " · 덤". 아래 "T490 새 줄" 일곱(주석 한 줄 "R10b 덤 주문(5247): 같은 대본이 맡음 · 안 맡음으로 갈린다 — 사본의 셈"). `ROW_COUNT` 147 → **154**, 이름의 의뢰 수는 `_rows()`의 다른 경로 수로 다시 셈(어림 쉰 + 둘 = "쉰둘") | T490 OK |
| 2-5 | `tests/ui_shots.gd` 40행 곁 · 180행 뒤 · 파일 끝 | `const R10B_HOLD_PATH := "res://data/trials/r10b_hold_no_thrust.tres"`. `_plan` 끝(180행 `duel-hold-untouched` 뒤)에 주석 `# 계획 R10b C2: 덤 주문 — 카운터(맡기 전 · 맡은 뒤)와 정산(놓침). 앞 장의 상태를 건드리지 않게 목록 끝에 둔다.` + `["counter-extra", _counter_extra]` · `["counter-extra-taken", _counter_extra_taken]` · `["settle-extra", _settle_extra]`. 함수 셋은 `_counter_washer_ledger`(1096~1102행) 꼴: `_new_day([load(R10B_HOLD_PATH), load(USURER_PATH), load(POOR_PATH)])`, 둘째는 `day.take_extra()` 뒤 `_screen`, 셋째는 `take_extra()` · `accept()` · `finish_duel(기록)` — 기록은 막힘 여덟(`STRIKE` `result` 막힘, 3 · 5 · … · 17초) + 20초 가운데 찌르기 유효타(몸통), `end_reason` 조건 → 75점 · 놓침. 돌려줄 글: "카운터: 덤 주문 — 맡기 전(코르넬리아 · 받아 주기 + 찌르기 금지)" · "… 맡은 뒤" · "정산: 덤 주문을 놓침 — 75점, 팁 최대 30" | UI: SAME 전부 + NEW 3 |
| 2-6 | `tests/impact.psd1` 39행 `trials` 규칙 Ui | `'counter-extra'`, `'counter-extra-taken'`, `'settle-extra'`를 더한다 | check 3 OK |

**C2의 통과 조건**: `CHECK: OK`, T556~T558 · T553(INFO에 `+ 덤 주문` 판 둘이 오류 없이 지남) · T554 ③(INFO에 `r10b_hold_no_thrust` 한 판 · 옛 자리 "덤 안 맡음") · T490(154줄) · T510 · T75 · `practice_screen_tests` · `habit_tests` OK, 골든 same, 통계 층 same, **UI `SAME` 전부 + `NEW 3`**. 새 장 셋은 메인이 화면에 띄우지 말고 그림 판정 하위 에이전트(`sonnet`, 새로)에게 경로와 볼 것 — 카운터: "`ExtraLine` 두 줄이 조건 글 밑 · 소문/흥정/상대/보수 줄 위에서 안 겹치고 말풍선 안 · 단추 `덤 주문도 맡는다`가 의뢰인 그림 · `오늘은 그만`과 안 겹침 · 맡은 뒤 단추가 꺼진 꼴이고 보수 줄의 팁 최대가 30", 정산: "`덤 주문을 놓쳤다 — …` 줄이 평판 줄 밑 · 단추 위에서 안 잘림 · 팁 줄 `팁  (덤 주문 +10)`" — 을 주고 판정 줄만 받는다. 통과면 바탕에 올린다(`tests/run_ui_shots.ps1` 머리 주석의 `-Baseline`).

### C3 — 문서 (메인)

| # | 대상 | 할 일 |
|---|---|---|
| 3-1 | `docs/rules/commissions.md` 66행 뒤 | 새 단락 "**덤 주문**(계획 R10b, 결정 5238~5247 · 사용자 5225)": 칸(`Commission.extra_order` — `ExtraOrder`의 다섯 칸), 사본(`with_extra_order` — 로드한 자원 안 고침), 셈(본 조건 − 감점, 오른 팁 상한 — 따로 셈 없음), 흥정과 함께(5240), 짝 자리 없음(5241), 데이터 규칙 여섯(5242 — T557), 팁 몫의 시작 값(5243), 화면 셋(5244), 해냄 · 놓침(5245), 시험의 길(5246), 시험 둘(5247). 40행 덧조건 단락 끝에 "덤 주문으로도 얹힌다(아래 단락)" 한 구절 |
| 3-2 | `docs/rules/day-and-reputation.md` 8행 · 14행 뒤 | 8행 "흥정(값만 — 조건 협상은 아직 없다, BACKLOG R01-5)" → "흥정(값) · 덤 주문(조건 — 의뢰인이 내미는 "할 수 있다면 …" 하나를 맡으면 덧조건이 얹히고 팁 상한이 오른다, 계획 R10b)". 14행 뒤에 한 줄 단락: 카운터의 단추 자리 · 흥정과 함께 · 정산의 팁 줄과 해냄/놓침 줄 · 저장 안 함. 16행(긴 줄)은 건드리지 않는다(스토리 나무가 고친 줄 — 작업 0-2) |
| 3-3 | `docs/DECISIONS.md` 끝 | 5238~5247(위 설계 결정 한 줄씩) + 고친 값 · 그림 판정의 결과가 있으면 5248~ |
| 3-4 | `docs/BACKLOG.md` | R01-5(조건 협상)를 "틀은 R10b — 진짜 판은 R10d"로 반쯤 닫음. 새 줄 R10b-N: ① 받아 주기 × 찌르기 짝의 봇 띠(R10c · R10d가 진짜 판에 쓸 때), ② 덤 주문의 버릇 피하기(5242 ② — 쓰고 싶어지면), ③ 진짜 하루에서 고르는 손맛은 판 R14(5246), ④ 팁 몫 · 감점 값은 판 R13이 거른다(BACKLOG R07-5 보류 값 목록에 "덤 주문 팁 몫 = 팁 상한의 절반") |
| 3-5 | `docs/HANDOFF_BOARDS.md` "판 R13"(356행~) | 머리말의 "아직 열지 않았다 — R10b …"를 "연다"로. 표에 ④ `r10b_blood_stand`(체칠리아 × 01 바르톨로 · 첫 피 + 덤 물러섬 금지 −25 · 팁 +8) · ⑤ `r10b_hold_no_thrust`(코르넬리아 × 03 로렌초 · 받아 주기 8 + 덤 찌르기 금지 −25 · 팁 +10), 봇의 수 칸은 "물려받음(`first_blood` · `washer_ledger`)". 켜는 길: 연습 → 시험 카드 → **"덤 주문까지 맡는다"**(한 판은 안 맡고, 한 판은 맡고). 카운터 · 정산은 창에서 못 가니 UI 장 셋(`counter-extra` · `counter-extra-taken` · `settle-extra`)을 메인이 `start`로 띄운다. 물음(로드맵 7절 ③ ④를 이 판의 번호로): **④** 덤 주문을 맡을 까닭이 있었나 — 팁 몫이 위험에 맞나(늘 맡는 정석 / 아무도 안 맡음 / 고를 만함), 흥정과 겹치면 어떤가. **⑤** 맡은 덤 주문이 결투 화면 · 결과 줄 · 정산의 한 줄에서 사연과 이어져 읽혔나. 값(팁 몫 8 · 10, 감점 25)도 이 판이 거른다. **(v1.1 — D1) 돈 표**: 시험 둘마다 표 하나 — 줄 넷(안 맡음 100점 · 맡음 100점 · 맡고 한 번 어김 · 맡고 두 번 어김) × 칸 둘(흥정 없음 · 받아 준 흥정), 칸의 값은 그 판의 정산 합(보수 + 팁, `payout`의 합 — 덧붙임 0인 규칙). 값은 손으로 적지 않고 T556 ⑩가 단언하는 수를 옮긴다(테스트가 표를 못 박는다 — 값을 고치면 표도). ④의 글 머리에 "**연습 결투에는 돈 · 흥정이 안 보인다 — ④는 결투의 손 + 이 돈 표로 답한다. 카운터에서 실제로 고르는 손맛은 판 R14(진짜 판 — R10d 뒤)의 몫이다**"를 적는다 |
| 3-6 | `docs/PROGRESS.md` 끝 · `docs/reports/R10b-extra-order.md` · `docs/HANDOFF.md` 규칙 갈래 문단 | 보고서(CLAUDE.md 10장 다섯 칸, 2번에 C1 · C2의 check 요약과 작업 0-2 · 0-5의 결과), PROGRESS 한 문단, HANDOFF 규칙 갈래 문단 → "다음은 판 R13(사용자 직접 — 열렸다, `docs/HANDOFF_BOARDS.md`). 답이 오면 R10c" + 스토리 알림 줄(아래 절). 같은 번호 R10의 덧계획 사이라 `/clear` 없음(200k 넘으면 이 커밋 자리에서 끊음) |

## 테스트 (`tests/extra_order_tests.gd` — 메모리 판은 `Commission.new()` · `_d._fixed_commission`, 덤은 `ExtraOrder.new()` + 찌르기 금지 `ForbidCondition`(`kind` 0 · `penalty_per` 25) · `tip_bonus` 10)

**T556 틀 — 사본 · 맡음 · 정산의 셈(메모리, C1)**

- ① 사본: 덤 없는 판의 `with_extra_order()`는 `is_same(self)`. 덤 판: 다른 객체, `modifiers.size()` +1이고 끝이 덤의 `modifier` 그 객체, `tip_max` +10, 사본의 `extra_order` null. **원본은 그대로**(`modifiers.size()` · `tip_max` · `extra_order` 비교). C2에서 시험 `.tres` 하나를 `load`해 같은 셈 뒤 다시 `load`한 것(캐시의 같은 객체)도 그대로인지.
- ② 덤 칸이 빈 하루(손님 셋 — 고정 점수 100 · 80 · 0): 손님마다 `offered_extra()` null · `can_take_extra()` 거짓 · `take_extra()` 거짓, `duel_commission()`이 `current_commission()`과 `is_same`(카운터 · 결투 둘 다), 끝낸 판의 결과 사전 열쇠에 `extra_` 0개.
- ③ 덤 하루(첫 손님 = 고정 점수 100 + 덤, 둘째 = 덤 없음): 카운터에서 `can_take_extra()` 참 → `take_extra()` 참 → 다시 `can_take_extra()` 거짓 · `take_extra()` 거짓 · `extra_taken()` 참. `accept()` 뒤 결투 단계에서도 `extra_taken()` 참 · `duel_commission().modifiers.size()` 1 · `tip_max` +10, `can_take_extra()` 거짓.
- ④ 해냄: 감점 없는 기록 → 결과 `score` 100 · `tip_max` = `boosted_tip_max(원래 + 10, 규칙)` · `extra_tip` = `extra_tip_gain()` = 10(덧붙임 0인 규칙) · `extra_state` "done" · `extra_line` = `done_line` · `total` = `payout(100, 기본, 원래 + 10, 규칙)`의 합.
- ⑤ 놓침: 가운데 찌르기 `ATTACK` 하나(유효타 · 몸통 — `score_script_tests.gd` `_attack`의 열쇠 꼴) → `score` 75 · `extra_state` "missed" · `extra_line` = `missed_line` · 돈 = `payout(75, 기본, 원래 + 10, 규칙)`. 같은 기록을 덤 안 맡은 하루에 넣으면 `score` 100(덤이 셈에만 들어감).
- ⑥ 없음: 고정 점수 0 + 감점 없는 기록 → `extra_state` "none"(놓침이 아님).
- ⑦ 순번 · 날: 첫 손님에서 맡고 돌려보내면 둘째(덤 있음으로 바꾼 메모리 판)에서 `extra_taken()` 거짓. 맡고 끝낸 뒤 `proceed()` → 다음 손님 거짓. 하루를 폐점까지 돌리고 `next_day()` → 첫 손님(같은 순번 0)에서 거짓(`_begin_day`가 지움).
- ⑧ 흥정과 함께: 흥정 규칙(`haggle_tests.gd` `_haggle_rules` 꼴)의 두 하루 — (가) `haggle(0)` 뒤 `take_extra()`, (나) `take_extra()` 뒤 `haggle(0)` → 같은 기록의 결과에서 `base` · `tip` · `tip_max` · `total` · `haggle_percent` · `extra_tip`이 같다. 거절(`haggle(99)`)이면 `extra_tip` = 거절 규칙의 `boosted_tip_max(원래 + 10) − boosted_tip_max(원래)`. 짝 판(메모리 `partner` 있음) + 덤 → `offered_extra()` null · `take_extra()` 거짓, `can_switch_side()`는 덤과 상관없이 옛 값.
- ⑨ 저장 · 결투 화면: 아침 첫 카운터에서 `saved_state()`가 `take_extra()` 앞뒤로 같은 사전. 덤을 맡고 `accept()`한 하루로 결투 씬(`res://scenes/duel/duel.tscn`)을 띄우면 그 `commission`의 `modifiers.size()`가 1(96행의 부름), 안 맡은 하루는 `is_same(day.current_commission())`.
- ⑩ (C2, v1.1 — D1) 돈 표: 시험 둘(`r10b_blood_stand` · `r10b_hold_no_thrust`)마다 여덟 칸 — {안 맡음 100점 · 맡음 100점 · 맡고 한 번 어김(75점) · 맡고 두 번 어김(50점)} × {흥정 없음 · 받아 준 흥정(`haggle(0)` — ⑧의 규칙 꼴이 아니라 진짜 `data/` 규칙)} — 의 `total`을 실제 하루(`take_extra()` · `finish_duel`)로 내어 상수 표 `MONEY := {...}`(손셈으로 적은 정수 열여섯)와 견준다. 이 열여섯이 판 R13의 돈 표다(C3 3-5가 그대로 옮긴다). 흥정을 받아 줄지에 운이 끼면 받아 주는 값으로 고정하는 기존 길(`haggle_tests.gd`의 꼴)을 쓴다. 하루를 세우는 꼴(tech 2회차 제안 — 손셈과 같은 전제): `DayState.new(load("res://data/economy_rules.tres"), day_data)` — 카탈로그 · 평판 규칙 없이(평판 덧붙임 0 · 업그레이드 없음 · 흥정 확률 100), `finish_duel` 앞에 `haggle_state() == AGREED`를 단언. 판 R13의 돈 표에는 "평판 덧붙임 0 · 업그레이드 없음 기준"이라고 적는다. 손셈이 어긋나면 구현자는 값을 테스트에 맞추지 말고 메인에게 어긋난 칸을 보고한다.

**T557 데이터 규칙 — 두 트리(`data/commissions` · `data/trials`)의 `extra_order`(5242, C1 ①~④ · C2 ⑤)**

- ① 제 `modifiers`가 비었다 · `modifier`가 덧조건 클래스(`MeterMod.mod_key` ≠ "") · 버릇 피하기(`HABIT`)가 아님 · `tip_bonus` 1..`tip_max` · 감점 값 > 0.
- ② 게이지 없는 판: 밀착이면 본 조건 과녁이 모자 · 칼 든 손이 아님, 시간 창이면 `bell_sec` 30~120. (게이지 판의 짝은 T553이 사본으로 본다.)
- ③ `partner`가 있는 판 · 누군가의 `partner`인 판에 `extra_order` 없음.
- ④ 말 규칙(`ClientLine := preload("res://tests/client_line_tests.gd")`의 `FORBIDDEN`): `ask_line` "할 수 있다면"으로 시작 · 34자 이하 · 종류의 낱말 · `FORBIDDEN` 없음, `done_line` · `missed_line` 비거나 30자 이하 · `FORBIDDEN` 없음. **음의 경우**(메모리 덤 넷 — 제 덧조건이 있는 판 · 버릇 피하기 · 모자 판 + 밀착 · 낱말 빠진 `ask_line`)가 각각 실패 글을 낸다(검사 함수를 `_extra_problems(c: Commission) -> Array[String]`로 두고 두 트리와 음의 경우가 같은 함수를 쓴다). INFO `T557 덤 주문 판 %d`(트리마다).
- ⑤ (C2) 시험 `r10b_` 판이 둘이고 짝이 `["FIRST_BLOOD+RETREAT", "HOLD+THRUST"]`(본 조건 이름은 `MeterMod.cond_key`, 비면 `FirstBloodCondition` → "FIRST_BLOOD").

**T558 화면 — 카운터 · 정산 · 연습 카드(C1 ① ③ · C2 ② ④)**

- ① 덤 칸이 빈 판의 카운터: `ExtraLine` · `ExtraOrder` 노드가 없다, `PayLine` 글이 같은 규칙의 `PAY_LINE`(+ 흥정 꼬리)과 같다. 메모리 덤 판의 카운터: `ExtraLine`이 "덤 주문 — "으로 시작해 `ask_line`과 "팁 최대 +10"을 담고, `ExtraOrder` 단추가 켜져 있다. `_d._press(screen, "ExtraOrder")` 뒤 `day.extra_taken()` 참 · 단추 꺼짐 · 글 `EXTRA_BUTTON_TAKEN` · `ExtraLine`이 "맡은 덤 주문 — "으로 시작 · `PayLine`에 "팁 최대 (원래 + 10)". 쪽으로 듣는 길(쪽 모드)에서는 두 노드가 마지막 쪽 전에 숨어 있다(`counter_pages_tests.gd` 650행의 숨은 노드 검사 꼴).
- ③ 정산: 덤 칸이 빈 판(거절당한 흥정 하나 포함)의 `Tip` 줄 이름이 옛 글과 같고 `ExtraOrderLine`이 없다. 덤 해냄 → `ExtraOrderLine`이 "덤 주문을 해냈다 — " + `done_line`(비면 `EXTRA_DONE_WORDS`), 놓침 → "덤 주문을 놓쳤다 — " + …, 없음(0점) → 노드 없음. 놓침 + 거절 → 팁 이름 "팁  (흥정 거절 -50% · 덤 주문 +N)". 줄의 사각형이 평판 줄(514~542)과 단추(590~) 사이.
- ② (C2) 시험 둘을 넣은 하루의 카운터(한 번에 다 보는 길): 말풍선 판의 최소 높이(`get_combined_minimum_size().y`)가 `Counter.BUBBLE_RECT.size.y` 이하 — 맡기 전 · 맡은 뒤 둘 다. INFO `T558 ② %s 말풍선 %.0f / 440`.
- ④ (C2) 연습 카드(`commission_source` = [`r10b_hold_no_thrust` 로드, `first_blood.tres` 로드]): 덤 판을 고르면 `CommissionStartExtra`가 있고 도움말에 `ask_line`, 그 `pressed` 연결의 묶인 인자가 `modifiers.size()` 1인 `Commission`(누르지 않는다 — 씬이 바뀐다). 덤 없는 판을 고르면 `CommissionStartExtra` · `CommissionStarts` 없음 · `CommissionStart`의 부모가 조건 글과 같은 줄(`HBoxContainer`). 덤 판 카드에서 화면 여백(`ScreenMargin`)의 최소 높이가 720 이하(`practice_screen_tests.gd` 251행 꼴).

**T490 새 줄**(2-4 — 이벤트는 `score_script_tests.gd`의 도우미, 끝은 조건 · `ends` 참):

| 판 | 대본 | 덤 | 이벤트 | 띠 |
|---|---|---|---|---|
| `r10b_blood_stand` | 물러섰다 붙어 피 | 안 맡음 | `_dist(3, 멀리)` · `_dist(5, 교전)` · `_attack(8, 유효타, 몸통)` | 100 |
| `r10b_blood_stand` | 버텨서 피 | 맡음 | `_attack(5, 유효타, 몸통, {"direction": 왼쪽})` | 100 |
| `r10b_blood_stand` | 한 번 물러섬 | 맡음 | 첫 줄과 같은 이벤트 | 75 |
| `r10b_blood_stand` | 두 번 물러섬 | 맡음 | `_dist(3, 멀리)` · `_dist(5, 교전)` · `_dist(7, 멀리)` · `_dist(9, 교전)` · `_attack(12, 유효타, 몸통)` | 50 |
| `r10b_hold_no_thrust` | 받고 찔러 끝냄 | 안 맡음 | `_strike(3 + 2i, 막힘)` × 8 · `_attack(20, 유효타, 몸통)` | 100 |
| `r10b_hold_no_thrust` | 받고 베어 끝냄 | 맡음 | 막힘 × 8 · `_attack(20, 유효타, 몸통, {"direction": 왼쪽})` | 100 |
| `r10b_hold_no_thrust` | 받고 찔러 끝냄 | 맡음 | 다섯째 줄과 같은 이벤트 | 75 |

(멀리 · 교전 · 왼쪽은 `DT.Distance` · `DT.Direction`의 이름 — `duel_types.gd`에서 확인. 띠는 `[lo, hi]` 같은 값.)

## 확인

믿는 바탕: R10a 끝(`047ce11`)의 마지막 check OK 트리. 모든 명령은 `C:/godot/bravi-r02b`에서 메인이 **전경으로**, `PARTIAL`이면 같은 명령을 다시(캐시에서 이어 감).

```
powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn r10b -Budget 450
```

- **C1 뒤**: 고름이 Full(`commission.gd` · `run_tests.gd` · `impact.psd1`) — `PARTIAL`이 두셋 날 수 있다. 기대 요약: `CHECK: OK`, 테스트 전부 PASS(T556 · T557 ①~④ · T558 ① ③ · T553 · T554 · T75 · T55 · T33 · T39 · T117 포함 — 고름에 없으면 같은 명령에 `-Tests extra_order,meter_mod,manuscript,haggle,day,practice_screen`), 이벤트 골든 · 걷기 골든 **same**, 통계 층 **same**, **UI `SAME` 전부(`DIFF 0 · NEW 0`)**. 한 장이라도 다르면 멈춤. 작업 0-5의 Grep을 다시(0건).
- **C2 뒤**: 같은 명령. 기대: `CHECK: OK`, T556~T558 전부 · T553(INFO `+ 덤 주문` 둘) · T554 ③ · T490(154줄) · T510 · T75 · `habit_tests` · `practice_screen_tests` OK, 골든 same, 통계 층 same, **UI `SAME` 전부 + `NEW 3`**(`counter-extra` · `counter-extra-taken` · `settle-extra`) — 새 장은 C2 통과 조건의 그림 판정으로. T558 ②의 INFO(말풍선 높이)를 보고서에.
- **C3 뒤**: 문서만이라 `check.ps1`이 Godot 0회로 OK. 묶음의 `-Full -Long`은 로드맵대로 R10e 끝.

**창에서만 보이는 것 — playtester에게 맡길 목록**(메인은 사용자가 청할 때만 띄운다. 카운터 · 정산은 T558과 UI 장 · 그림 판정이 보니 이것 없이도 닫는다):

1. 연습 → 시험 `r10b_blood_stand` 카드: 단추 둘이 조건 글 곁에 잘림 없이 서고, "덤 주문까지 맡는다"의 도움말에 "할 수 있다면 …"이 보인다.
2. 그 단추로 연 결투: 조건 글에 "뒤로 물러서면" 줄이 더 서고, 교전에서 조준 덧말 "뒤로 물러서면 -25"가 선다. 일부러 멀리로 물러서면 받아넘김 자리 · 최근 사건 줄에 어김 글, 결과판에 "물러섬 1번 — -25 x 1".
3. `r10b_hold_no_thrust`를 덤으로 연 결투: 게이지 "받아냄 k/8"이 조건 글 밑으로 내려와 겹치지 않는다(R10a 5227이 사본에도 선다), 가운데 열에서 "찌르기 금지 -25" 덧말. 덤 없이 연 결투는 게이지가 옛 자리.

손맛(덤을 맡을 까닭 · 사연과 이어져 읽히나)은 판 R13 ④ ⑤의 몫 — 이 계획은 묻지 않는다.

## 스토리 갈래에 알릴 파일 (`C:/godot/bravi-096e2` — 읽기만 했다, 메인이 HANDOFF 알림 줄로)

- **가장 큰 겹침(W1)** — `scripts/economy/day_state.gd`: 필드 둘(69행 뒤) · `_begin_day` 두 줄(856행 뒤) · 새 함수 여섯(`haggle()` 뒤) · `finish_duel`의 750행 한 줄(`duel_commission()`)과 760행 뒤 덩이. 그쪽이 같은 자리를 고치려면 먼저 알려 달라. 합칠 때는 그쪽의 `_open_morning_any` 덩이와 나란히 둔다(겹치는 줄 0 — 작업 0-2).
- `scripts/commission/commission.gd`(칸 하나 · 함수 하나) · 새 `extra_order.gd` · `counter.gd`(상수 다섯 · 필드 둘 · 새 노드 둘 · 함수 둘 · 636 · 643행의 `tip_max` 둘) · `settlement.gd`(상수 다섯 · 팁 이름 · 새 줄) · `commission_select.gd`(카드의 시작 단추 자리) · `duel_scene.gd` 96행 — 덤 주문 칸이 빈 판에서는 한 줄도 다르게 돌지 않는다.
- **규칙**: 2막의 새 판에 덤 주문을 붙이려면 T557(`tests/extra_order_tests.gd`)의 데이터 규칙 — 제 덧조건이 빈 판만, 짝 손님 아님, 게이지 판은 짝 표 ○, 버릇 피하기 없음, `ask_line`의 말 규칙. 걷기(`story_walk.gd`)는 덤 주문을 고르지 않는다(맡지 않은 판은 옛 셈 그대로라 골든이 안 움직인다).
- `tests/score_script_tests.gd`(`ROW_COUNT` 147 → 154 · 이름의 수 · 고리의 `extra` 열쇠) · `tests/meter_mod_tests.gd`(T553 고리 한 줄 · T554 ③ 거름 · 옛 자리 하나) · `tests/manuscript_tests.gd`(T75 덤 사본) · `tests/run_tests.gd`(목록 한 줄) · `tests/impact.psd1`(규칙 둘의 Tests · Ui, 샤드 한 줄) · `tests/ui_shots.gd`(장 셋 · 상수 하나) — 합칠 때 행 수 · 목록의 합으로 푼다(R08g-2).
- `docs/rules/day-and-reputation.md` 8행 · 14행 뒤(16행의 긴 줄은 안 건드림), `docs/rules/commissions.md` 40행 끝 · 66행 뒤.

## 위험

- **R1 말풍선 넘침** — `ExtraLine` 두 줄(약 60px)이 긴 사연(280자) + 소문 · 흥정 · 상대 · 보수 줄과 함께 830×440을 넘을 수 있다. T558 ②가 시험 둘로 재고(INFO), 넘으면 (가) 시험 사연을 줄이고 (나) 그래도 넘으면 둘째 줄("맡으면 …")을 단추의 도움말로 옮겨 한 줄로 — (나)는 5244를 고치는 것이라 보고서 3번. R10d가 긴 사연의 진짜 판에 붙일 때도 T558 ②의 셈을 그 판으로 넓힌다(R10d 작업 0).
- **R2 `duplicate(false)`의 배열** — Godot 판에 따라 배열 칸이 얕게 같이 쓰일 수 있어 새 배열을 만들어 넣는다(5238). T556 ①이 원본(같은 캐시 객체)의 `modifiers` 수를 본다.
- **R3 스토리 나무와의 합침(W1)** — 작업 0-2가 자리를 다시 보고, 고침을 새 칸 · 새 함수 · 두 줄의 부름으로 좁혔다. 그쪽이 그사이 `finish_duel`을 더 고쳤으면 760행 뒤 덩이만 옮긴다(덩이는 결과 사전에 열쇠를 더할 뿐이라 자리가 자유롭다 — `results.append` 앞이면 된다).
- **R4 이름뿐인 짝** — 받아 주기 × 찌르기는 봇으로 재지 않았다(5247). 마무리 한 칼이 찌르기냐 베기냐라 "다른 손"이 작을 수 있다 — 판 R13 ①이 거르고, 진짜 판에 쓸 때(R10c · R10d) 봇 띠를 잰다(BACKLOG R10b-N ①).
- **R5 흥정 + 덤의 겹침이 너무 아프다** — 받아 준 흥정(100점이어야 다 받음) 위의 감점 25는 팁을 크게 지운다(5240). 고르는 맛으로 두고 판 R13 ④가 거른다. 막는 것은 한 줄(되돌리기 쉬움).
- **R6 정산의 두 흐름** — 반응 말풍선과 `ExtraOrderLine`이 함께 흐른다. UI 장의 찍는 때(`SETTLE_MSEC`)에 글이 덜 흘러 장이 흔들리면 그 줄은 흐름 없이 한 번에(6075의 예외로 보고서 3번).
- **R7 Full 고름** — C1이 Full 파일을 고쳐 check가 길다(`-Budget 450`에서 `PARTIAL` 두셋). 캐시로 이어 가면 된다.

## 사용자 결정 필요

없음. 덤 주문의 꼴(사용자 5225) 안에서 칸 · 함수 이름, 흥정과 함께(5240), 짝 자리 제외(5241), 데이터 규칙(5242), 팁 몫의 시작 값(5243), 화면 자리(5244), 해냄 · 놓침의 줄(5245), 시험의 길(5246 — 로드맵 E6이 이 계획에 맡김), 시험 둘의 의뢰인 · 상대 · 글(5247)은 위임 안에서 정했다. 큰 갈림(덤을 놓치면 본 보수까지 깎이는가)은 로드맵 E3의 "그대로의 셈"을 따랐다 — 감점이 충족도를 깎으니 기본 보수도 그만큼 준다(새 셈 없음).

알림(묻지 않음 — 보고서 4번에 한 줄씩):

- C3 뒤 **판 R13이 열린다**(사용자가 직접 — R10a 시험 셋 + R10b 시험 둘, 물음 ①~⑤). 판의 답(특히 ① 짝이 다른 손이었나)이 R10c의 고를 판을 바꾸니 R10c는 판 R13의 답 뒤에 연다(로드맵 7절). 메인은 판을 대신 고르지 않는다.
- 덤 주문의 카운터 · 정산은 창에서 직접 고를 길이 없다(시험 날 없음 — 5246). 판 R13에서는 연습의 단추로 결투를, UI 장 셋으로 카운터 · 정산을 본다. 진짜 하루에서 고르는 맛은 R10d 뒤 판 R14.

## 커밋

C0(이 계획 — 검토 통과 뒤) → C1(통과 조건 뒤) → C2(그림 판정 통과 뒤) → C3. 같은 번호 R10 안이라 계획 끝의 `-Full`은 없어도 되지만 C1이 `commission.gd` · `run_tests.gd` · `impact.psd1`을 고쳐 고름이 이미 Full이다.
