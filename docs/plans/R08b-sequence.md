# R08b — 차례 맞히기

- 계획 번호: R08b (로드맵 `docs/plans/R08-quest-variety-roadmap.md` v3의 둘째 덧계획)
- 버전: v2 (2026-12-09 — 1회차 검토 tech APPROVE · design REVISE(D1) 반영)
- 개발 단계: 6단계 뒤 규칙 갈래 · 퀘스트 다양화(CLAUDE.md 9장 "진행 중 ②"). 단계를 넘지 않는다.
- 작업 나무: `C:\godot\bravi-r02b`, 가지 `R08b-sequence`(공용 `stage6-content` b3af7f8에서 냄)
- 근거
  - 로드맵 3절 4번(차례 — 두 단계 이상, 이웃 단계의 부위가 다르다, 채점만), 86행(부위별 반격이 처음으로 점수와 만난다), 171행(R08f의 사연은 R08b가 정한 말 규칙대로), 작업 목록 245행, D4(판정 · 뇌 · 새 이벤트 0), D5(시험 의뢰는 `data/trials/`), D6(봇은 바탕), D7(조합 열쇠 = 제 스크립트 이름 + 첫 지정 부위), 결정 2210.
  - 위임(로드맵 210행 · R08a와 같음): 값 · 시험 의뢰의 의뢰인 · 상대 · 글 · 클래스 · 칸 이름 · 게이지 글은 메인이 대신 고른다. 손맛은 판 R8.
  - 지금 코드에서 확인한 것(이 계획을 쓸 때 읽음)
    - **유효타는 의뢰가 있으면 판을 끝내지 않는다**: `duel_core.gd:731~733` — `result == HIT and conditions.is_empty()`일 때만 `_end`. 의뢰가 있으면 `_check_conditions`(`:833~842`)의 `check_end`만 판을 끝낸다. 그래서 **앞 단계도 유효타일 수 있다**(지금도 `TargetPartCondition`의 다른 부위 유효타가 판을 잇는다).
    - 유효타 뒤의 상대: 무너짐(`STAGGER`)은 유효타로 끝나지 않고 `stagger_time` 1.5초(상대 14 모두)가 지나야 `end_stagger`(`opponent_brain.gd:321` — 자세가 `stagger_recover_posture` 4로 돌아옴)다. 무너진 동안의 공격은 모두 `REACH → HIT`(`duel_core.gd:692~694`)이고 머리도 열려 있다(`head_open_at` `:244`). 한 무너짐 안에 공격 둘이 들어갈 수 있다(레이피어 예비 0.2 · 0.35 + 회수 0.3).
    - 스침이 자세를 0으로 만든 공격의 결과는 `GRAZE`이다(`:698~701` — 그 공격은 스침, 무너짐은 그 뒤에 선다).
    - 상대 14 모두 자세 9, 스침 칸: 머리 · 칼 든 팔 · 칼 든 손 2, 몸통 · 다리 1. 칼 든 팔 스침 = 팔 둔함(다음 예비 3회 길어짐), 다리 스침 = 다음 패리 덤(`docs/rules/duel.md` 73행).
    - 화면은 조건의 가상 함수로만 조건을 본다: 게이지 = 비어 있지 않은 첫 `live_meter`(`duel_hud.gd:741~751`, `Meter` 막대 110px + 글은 x 120부터, 폭 310, 글자 14 — 글 자리 190px), 받아넘김 자리의 글 = `attack_note`(`duel_scene.gd:514~520`), HUD 조건 글 = `commission.describe()`(`duel_hud.gd` `_condition_label` 310×74, 글자 16). 조건 타입을 이름으로 보는 곳은 `duel_hud.gd:280`(`TargetPartCondition`의 부위 이름 덮기) · `duel_scene.gd:492`(`SparCondition`) 둘뿐 → **새 조건은 HUD · 장면 0줄로 선다.**
    - `tests/modifier_tests.gd` T510 ①(296행)이 모든 시험 의뢰에 `not c.modifiers.is_empty()`를 단언한다 → 덧조건 없는 차례 시험 의뢰를 넣으면 깨진다(고침이 C2에 든다). ⑦(310행)은 `kinds.has(...)` 꼴이라 시험 의뢰가 늘어도 선다. ②(298행)는 같은 이름 · 같은 그림의 진짜 의뢰를 요구한다.
    - `tests/practice_screen_tests.gd` T511은 시험 의뢰 수를 `load_tree(TRIAL_COMMISSION_DIR)`에서 얻고(712행) ②의 덧조건 줄 검사는 `modifiers`를 도는 고리(733행)라 덧조건 없는 시험 의뢰에서 빈 고리다 → **고치지 않는다**(+2가 저절로 든다).
    - `tests/score_script_tests.gd`: `ROW_COUNT` 55 · `KIND_COUNT` 7, `_kind`(281~296행), 시험 경로 상수 `TRIALS`.
    - `_combo_key` 세 벌(`chain_tests.gd:455` · `chapter_tests.gd:574` · `sequel_tests.gd:218`)은 `TargetPartCondition`에만 부위를 붙인다.
    - 시험 의뢰 둘(R08a)의 꼴: 본 조건 · 덧조건을 `Array[ExtResource("2_condition")]([SubResource(...)])`로 적고, 보수 45/25 · 40/20, 평판 0, 흥정 3, 사연 두 문단 · 첫 문단 귀띔(T349 ④ 낱말 표 `habit_tests.gd:595` — 06 "챙", 14 "옛 상처").
    - 조준과 부위(`docs/rules/duel.md` 30행): 중단은 몸통(찌르기 · 반대쪽 베기)과 칼 든 팔(칼 쪽 베기), 하단은 전부 다리. 그래서 B에서 몸통을 피하려면 가운데 찌르기와 반대쪽 중단 베기를 쓰지 않고 무너뜨려야 한다(v2 — D1).

## 검토 대응 (1회차)

| ID | 고친 자리 |
|---|---|
| D1 (design — B의 셈이 사연보다 엄함, 뒤 단계 부위의 스침이 매번 −25인데 글이 말하지 않음) | 메인이 대신 고름 (가) — 셈(5015 ③)은 그대로, 글을 셈에 맞춤. 결정 5018(조건 글 끝 구절을 "뒤 부위는 먼저 스쳐도 감점, 건너뛰어도 감점."으로) · 5021(말 규칙에 "뒤 단계 부위는 스침도 어김이니 사연이 '칼끝도 대지 마라' 꼴로 말한다" + 낱말 표) · 5020(B가 "몸통을 건드리지 않고 무너뜨리는 판"이 됨, 되돌림 한 줄) · "시험 의뢰의 글"(A · B 둘째 문단) · T513 ⑫(describe 예 글) · T514 ③(낱말 표 검사) · 위험 R1(몸통 스침 금지가 답답하면의 되돌림) · R4(줄인 글) · C3 3-5 ①(판 R8 물음) · playtester P4 |

## 목표와 범위

이번 작업으로 확인할 결과:

1. 새 본 조건 `SequenceCondition`이 단계 목록(부위 · 스침/유효타)을 차례대로 채점한다 — 차례대로 100, 뒤 단계를 먼저 건드림 · 앞 단계를 건너뜀 · 다른 곳 유효타는 감점, 마지막 단계의 부위에 유효타가 들어가면 판이 끝난다.
2. 연습 화면 의뢰 목록 맨 앞(R08a의 자리)에 차례 시험 의뢰 둘이 더 서고(앞 부위가 서로 다름 — 칼 든 팔 / 다리), 고르면 카드 · 결투 · 결과가 선다. 연습 화면 · HUD · 결투 장면 코드는 0줄.
3. 결투 중 게이지가 지금 단계를 말한다("1/2 다음 머리 유효타"), 단계를 넘기면 · 차례를 어기면 상대 곁에 글이 선다.
4. 차례 아닌 기존 의뢰 124판과 R08a 시험 의뢰 둘의 채점 · 이벤트 골든 · 걷기 골든 · 봇 줄이 **글자까지 같다**.

범위 밖: 기존 의뢰를 차례로 바꾸기(R08f), 단계 부위의 이름 덮기(`target_label` 같은 칸 — R08f가 `draper_gown`의 "가운 소매 · 손등"에 필요하면 그때 `SequenceStep`에 칸 하나를 더한다, 데이터와 맞물려 되돌리기 쉬움), 조준 패널의 부위 이름 덮기(`duel_hud.gd:280`), 판정 · 뇌 · 새 이벤트 종류(D4), 일정 · 날 파일, 걷기(`story_walk.gd` — 차례 판이 일정에 없다).

## 설계 결정 (임시 — 모두 위임 안, "메인이 대신 고름". 번호는 작업 0이 5011~5199 자리를 다시 본다)

| 결정 | 내용 | 까닭 | 되돌리기 |
|---|---|---|---|
| 5011 | **본 조건 `SequenceCondition`**(`scripts/commission/sequence_condition.gd`, `class_name SequenceCondition extends CommissionCondition`)과 단계 자원 **`SequenceStep`**(`scripts/commission/sequence_step.gd`, `class_name SequenceStep extends Resource`, 칸 `part: DuelTypes.Part`(기본 `TORSO`) · `need_hit: bool`(기본 false)). 조건의 칸: `steps: Array[SequenceStep]`, `order_penalty := 25`, `skip_penalty := 50`, `hit_penalty := 30`. 덧조건 아님 — `commission.conditions`에 든다(코어가 `check_end`를 부른다) | 차례는 판을 끝내는 손이라 본 조건이어야 한다(로드맵 71행 "차례는 4가 본 조건 안에서"). 단계를 자원으로 두면 `.tres`에서 부위가 이름으로 읽히고(같은 길 — `conditions`의 하위 자원), 평행 배열(부위 · 종류 두 줄)의 길이 어긋남이 없다 | 쉬움 — 새 파일 둘, 쓰는 데이터는 시험 의뢰 둘 |
| 5012 | **단계를 채우는 것**: `need_hit` 거짓(스침 단계) = 그 부위에 스침 **또는 유효타**, 참(유효타 단계) = 그 부위에 유효타만. **마지막 단계는 늘 유효타 단계**(데이터 규칙 — T514). 앞 단계는 둘 다 된다 | 위 "근거"의 첫 줄 — 의뢰가 있으면 유효타가 판을 끝내지 않으니 앞 단계에 유효타를 둘 수 있다. 스침 단계를 유효타도 채우게 한 것은, 스침이 자세를 0으로 만든 뒤(무너짐)에는 무엇을 쳐도 유효타라 "팔을 먼저"를 무너짐 안에서 이을 길이 그것뿐이어서다. 마지막을 유효타로 묶는 것은 "유효타가 판을 끝낸다"는 지금 모든 의뢰의 손을 지키기 위해서다(스침으로 끝나는 판은 없다) | 쉬움 — 셈 함수 한 곳 |
| 5013 | **판의 끝**: 마지막 단계의 부위에 유효타가 들어가면 **차례와 상관없이** 끝난다(`check_end` — 차례대로면 "차례대로 {부위}에 유효타", 앞 단계가 남았으면 "{부위}에 유효타 — 차례를 건너뜀"). 그 밖에는 끝나지 않는다(시간 · 내 패배는 코어가) | `TARGET_PART`와 같은 손 — 지정 부위에 유효타면 끝난다. "건너뛰면 판이 이어진다"로 두면 머리에 유효타를 넣고도 판이 안 끝나 읽기가 흐려진다 | 쉬움 |
| 5014 | **셈**: 끝나지 않았으면 0. 끝났으면 `max(100 − order_penalty × 어김 − skip_penalty × 건너뛴 단계 − hit_penalty × 다른 곳 유효타, 0)`. 시작 값 25 · 50 · 30, 판 R8에서 다시 잰다(결정 2202의 꼴). 한 번 어기면 75 — 전액 문턱 80 아래(금지 하나 어김과 같은 자리) | 어김 25는 금지(R08a 5002)와 같은 값, 다른 곳 유효타 30은 `TargetPartCondition.hit_penalty`의 기본값과 같은 값이라 손이 같은 것끼리 값이 같다. 건너뜀 50은 "앞 단계를 아예 안 함"이 한 번 순서를 흘린 것보다 무겁게 — 두 단계 판에서 머리만 친 판은 부탁의 절반 | 쉬움 — 칸 셋 |
| 5015 | **어김의 정의**(기록을 앞에서부터 걷는다, ATTACK의 결과가 스침 · 유효타인 것만, 키는 `get`으로 — 결정 2211): 지금 단계를 `k`라 할 때 닿은 부위 `p` · 결과 `r`이 ① `p`가 단계 `k`의 부위이고 그 단계를 채우면 → 단계 넘김(`k += 1`, 마지막이면 끝) ② `p`가 마지막 단계의 부위이고 `r`이 유효타이면 → 끝 + 건너뛴 단계 `마지막 − k` ③ `p`가 `k`보다 뒤 단계의 부위이면 → **어김 1**(스침이든 유효타든) ④ 그 밖에 `r`이 유효타이면 → **다른 곳 유효타 1**(단계에 없는 부위, 이미 지난 단계의 부위를 다시 유효타로) ⑤ 그 밖(다른 곳 스침, 지난 단계 부위의 스침, 유효타 단계 부위의 스침)은 **공짜**. 끝난 뒤의 이벤트는 세지 않는다 | "뒤 부위를 먼저"만 차례의 어김이다. 다른 곳의 스침까지 깎으면 스침도 보는 부위 판(`graze_penalty`)과 손이 같아진다(결정 2210의 뜻). 지난 단계 부위의 유효타는 `TARGET_PART`의 다른 부위 유효타와 같은 값 — "같은 단계를 두 번"은 스침이면 공짜, 유효타면 −30 | 쉬움 |
| 5016 | **데이터 규칙**(T514가 `data/trials`와 `data/commissions` 트리의 모든 `SequenceCondition`에): 단계 둘 이상 · **단계의 부위가 모두 다르다** · 마지막 단계는 `need_hit` 참 · 모자 단계는 `opponent_wears_hat` 참 · 감점 칸 셋이 0보다 크다. 시험 의뢰의 차례 판은 둘 이상이고 첫 단계 부위가 서로 다르다 | 결정 2210은 "이웃 단계가 다르다"이고 이것은 그보다 좁다 — 같은 부위가 두 번 나오면 ③의 "뒤 단계의 부위"와 ①의 "지금 단계의 부위"가 겹쳐 어김의 뜻이 둘이 된다. 로드맵의 R08f 네 판(몸통 → 머리 · 소매 → 손등 · 팔 → 머리 ×2)은 모두 이 규칙 안이다 | 쉬움 — 필요해지면 R08f가 넓힌다 |
| 5017 | **화면은 조건의 가상 함수만**(HUD · 장면 0줄): `live_meter` = `{label "차례", value 100 × 넘긴 단계 / 단계 수, pending 0, text}`, 글은 끝나기 전 `"%d/%d 다음 %s %s"`(넘긴 수 · 단계 수 · 부위 이름 · "스침"/"유효타" — 예 "0/2 다음 칼 든 팔 스침"), 끝난 뒤 `"%d/%d"`. `attack_note`(방금 판정된 ATTACK) = 단계 넘김이고 마지막이 아니면 `"차례 %d/%d — 다음 %s"`, 어김이면 `"차례 어김 — -%d"`, 그 밖은 "". `stagger_hint` · `opening_hint` · `end_moment`는 덮지 않는다. **새 글자 없음** — 화살표(→) 대신 "다음" · "그다음"(T75 — 빼기는 '-', 곱하기는 'x'). 게이지 글은 190px 안(T515가 잰다) | 게이지 자리는 이미 "조건이 무엇인지 모른다"(`duel_hud.gd:741`)로 짜여 있다 — `DisarmCondition`의 "칼 쳐냄 1/2" 꼴. 다른 곳 유효타에 글을 안 세우는 것은 `TargetPartCondition`과 같다 | 쉬움 |
| 5018 | **조건 글**(`describe`): `"차례 — %s. 뒤 부위는 먼저 스쳐도 감점, 건너뛰어도 감점."`, 단계는 `"{부위} {스침|유효타}"`를 `", 그다음 "`으로 잇는다(예 "차례 — 칼 든 팔 스침, 그다음 머리 유효타. 뒤 부위는 먼저 스쳐도 감점, 건너뛰어도 감점."). 끝 구절이 **스침까지** 말하는 것은 5015 ③(뒤 단계 부위는 스침도 어김)을 글이 셈만큼 말하게 하려는 것이다(v2 — D1). 이 글은 HUD 조건 칸에 결투 내내 서므로 판 중의 읽기도 이것이 맡는다. **게이지 글에는 "아직 건드리면 안 되는 부위"를 넣지 않는다** — 190px(글자 14, 한글 열세 자 안팎)에 "0/2 다음 다리 유효타"가 이미 차서 "· 몸통 X" 한 구절이 들지 않는다. `attack_note`의 어김 글도 그대로(부위 이름을 넣으면 받아넘김 자리 글이 길어진다 — 판 R8이 "어느 손이 어김이었는지 몰랐다"를 말하면 그때). 수는 글에 두지 않는다(받아넘김 자리 글 · 결과 줄이 말한다). `explain`: 끝나지 않았으면 `"{마지막 부위}에 유효타를 넣지 못했다 — 0점"`, 끝났으면 `"{마지막 부위}에 유효타 — 100점에서 시작"` 다음에 0이 아닌 것만 `"차례 어김 %d번 — -%d x %d"` · `"건너뛴 단계 %d — -%d"` · `"다른 곳 유효타 %d회 — -%d"`, 셋 다 0이면 `"차례를 지켰다 — 감점 없음"` | HUD 조건 칸(310×74, 글자 16 — 세 줄 남짓)과 카드 조건 칸(`COND_LINES` 3)에 들게. 금지(5005)는 수를 글에 두었으나 차례는 감점이 셋이라 수까지 쓰면 넘친다(R08a R3과 같은 위험) | 쉬움 — 글 |
| 5019 | **조합 열쇠**(D7): 세 벌 모두 `SequenceCondition`이면 `TargetPartCondition`처럼 `":%d" % 첫 단계의 부위`를 붙인다(`chapter_tests`는 `part` 칸에 첫 단계의 부위). 차례 판이 트리에 0이니 지금 열쇠는 0글자 바뀐다 | 같은 상대에 앞 부위가 다른 차례 판은 다른 손 | 쉬움 — 테스트 세 함수 |
| 5020 | **시험 의뢰 둘**(아래 "시험 의뢰의 글"): A `r08b_arm_head` — 제빵사 굴리엘모 × 베아트리체(opponent_06), 칼 든 팔 스침 → 머리 유효타(사용자 예시 그대로. 팔 둔함이 차례에 뜻을 주고, 베아트리체의 버릇 "소매를 두 번 스치면 챙 베기"가 첫 단계와 맞물린다). B `r08b_leg_torso` — 순례자 베네데토 × 우고(opponent_14), **다리 유효타 → 몸통 유효타**(앞 단계도 유효타인 꼴 — 한 무너짐 안에 두 군데를 넣거나, 다리 뒤 다시 무너뜨려 몸통). 두 판의 앞 부위(칼 든 팔 · 다리)도 끝 부위(머리 · 몸통)도 꼴(스침 → 유효타 · 유효타 → 유효타)도 다르다. 5015 ③으로 B는 **"몸통을 건드리지 않고 무너뜨리는 판"**이다 — 가운데 찌르기 · 반대쪽 중단 베기가 몸통이라(`duel.md` 30행) 칼 쪽 중단(팔) · 하단(다리) · 위로 자세를 깎는다. A는 머리가 큰 공격 뒤에만 스쳐지니(R3) 같은 규칙이 거의 걸리지 않고, 두 판의 손이 그만큼 더 달라진다(v2 — D1). 상대의 자세 칸은 의뢰가 덮지 않는다(0 · 0) | 판 R8이 "다른 손인가"를 물으려면 두 꼴을 다 봐야 한다. R08a(마르치아 · 로렌초)와 상대가 겹치지 않는다. 의뢰인은 T510 ②(같은 이름 · 같은 그림의 진짜 의뢰)를 지키는 이름 — `variants/easter_feud.tres`(제빵사 굴리엘모 × 베아트리체 — 같은 짝), `chains/relic_1.tres`(순례자 베네데토 × 우고 — 같은 짝) | 쉬움 — 데이터만. B가 길거나 답답하면(위험 R1) 자세 칸 하나 또는 B의 첫 단계를 스침으로 |
| 5021 | **차례 판의 사연 말 규칙**(R08f가 따른다 — 로드맵 171행): ① 둘째 문단에 모든 단계를 차례대로 **"먼저 … 그다음 …"**으로 말한다. 스침 단계는 "스치다" 류, 유효타 단계는 "유효타 · 긋다 · 베다" 류. ② **뒤 단계의 부위는 스침도 어김이니(5015 ③) 둘째 문단이 그렇게 말한다** — "{앞 부위}보다 먼저 {뒤 부위}엔 칼끝도 대지 마라" 꼴, 스침까지 금하는 낱말(낱말 표 `SEQ_GRAZE_BAN_WORDS = ["칼끝도", "스치지도", "스쳐도"]` 가운데 하나)이 든다. 세 단계 이상이면 둘째 이후 모든 단계의 부위를 이 말이 덮는다("팔과 머리엔 칼끝도" 꼴로 묶어도 된다). ③ "다른 데는 건드리지 마라" 꼴의 말은 쓰지 않는다(단계에 없는 부위의 스침은 공짜 — 5015 ⑤). ②의 금지는 뒤 단계 부위에만 건다. 버릇 귀띔은 첫 문단 그대로(T349 ④). T514 ③이 둘째 문단에 "먼저" · "그다음"과 낱말 표의 한 낱말이 있는지 본다 | 글과 셈이 **양쪽으로** 같다 — 글이 셈보다 엄하지 않고(③, 유효타만 판의 금지 말 규칙 결정 2437과 같은 뜻), 셈도 글보다 엄하지 않다(②, v2 — D1: 몸통 스침이 매번 −25인데 사연이 "몸통부터 베면"만 말해 플레이어가 첫 감점 뒤에야 알던 것). 부위 이름은 사연에서 "팔" 같은 입말로 줄어 기계로 짝짓기 어렵다 — 그래서 낱말 표는 "스침까지 금함"만 보고, 그 말이 어느 부위에 걸리는지는 design 검토와 판 R8이 본다 | 쉬움 — 글과 표 하나 |
| 5022 | **봇은 바탕만**(D6): 봇 걸음 둘 `r08barm` · `r08bleg`(`-Bots`로만). 봇은 차례를 모르고 친다 — `score,` 줄은 "모르고 쳐도 되는 비율"이고 문턱 · 값의 근거로 쓰지 않는다(수는 판 R8에서 사람이). 덧조건이 없으니 `modscore,` 줄은 안 선다 | 로드맵 245행 | 쉬움 — 걸음 둘 지우기 |

### 메인이 대신 고름 (위 표의 모든 줄)

로드맵의 위임 그대로다. 사용자에게 물을 것은 없다 — 값 · 꼴 · 글의 손맛은 판 R8이 묻는다(C3 3-5의 BACKLOG 물음).

## 시험 의뢰의 글 (5020 · 5021 — 구현자는 이 글을 그대로 쓰고, 글자 수 · 문단 · 귀띔은 T510 · T514가 본다)

공통: `reputation_effect = {"accept": 0, "success": 0, "fail": 0}`, `haggle_min_stars = 3`, 플래그 칸 0, `opponent_wears_hat` 거짓, 자세 칸 0 · 0, `modifiers` 없음. `conditions`는 `SequenceCondition` 하나(감점 칸은 기본값 — `.tres`에 적지 않는다), 그 `steps`는 `SequenceStep` 하위 자원 둘을 `Array[ExtResource("<step 스크립트 id>")]([SubResource(...), SubResource(...)])`로(R08a `.tres`의 `conditions` 직렬화 꼴). **`.tres` 안에서 `SequenceStep` 하위 자원 둘을 `SequenceCondition` 하위 자원보다 위에 적는다**(참조되는 하위 자원이 먼저 — tech 비차단 제안). 둘째 문단의 "칼끝도"는 5021 ②의 낱말 — 줄여 고칠 때도 낱말 표의 한 낱말을 남긴다.

**`data/trials/r08b_arm_head.tres`** — 제빵사 굴리엘모 × 베아트리체(`res://data/opponents/opponent_06.tres`), 무대 `res://data/stages/alley.tres`, 그림 `res://assets/art/clients/guglielmo.png`, 보수 45 · 팁 25. 단계: `SWORD_ARM` 스침 → `HEAD` 유효타.
- 사연(두 문단, 줄바꿈 하나):
  - "모자 가게 베아트리체가 장 서는 날 아침에 또 간판을 제 굴뚝 앞으로 옮겼습죠. 그 여자는 소매를 두 번 스치면 챙 베기로 위를 두 번 벱죠."
  - "먼저 칼 든 팔을 스쳐 손을 무겁게 해 놓고, 그다음 머리에 한 줄 그어 주십쇼. 팔보다 먼저 머리엔 칼끝도 대지 마십쇼. 머리부터 그으면 동네에선 운이 좋았다고만 합죠."
- `success_line` "팔부터, 그다음 머리. 동네가 다 봤습죠. 간판은 내려갔습니다."
- `partial_line` "머리에 긋긴 했는데 부탁한 그대로는 아니었습죠. 그만큼 깎습죠."
- `fail_line` "오늘 일로는 간판을 못 내리겠습죠."
- `decline_line` "그럽죠. 간판은 제가 사다리 놓고 돌려 달겠습죠."

**`data/trials/r08b_leg_torso.tres`** — 순례자 베네데토 × 우고(`res://data/opponents/opponent_14.tres`), 무대 `res://data/stages/alley.tres`, 그림 `res://assets/art/clients/benedetto.png`, 보수 40 · 팁 20. 단계: `LEGS` 유효타 → `TORSO` 유효타.
- 사연(두 문단):
  - "베네데토입니다. 성지에서 돌아오는 길에 또 그 길목입니다. 우고 어른은 칼 팔을 세 번 스치면 옛 상처를 감싸고 발목을 벤답니다."
  - "이번엔 길목의 옛 법도대로 하랍니다. 먼저 다리에 유효타를 넣어 길잡이를 주저앉히고, 그다음 몸통에 유효타. 다리보다 먼저 몸통엔 칼끝도 대지 말라더군요. 가운데로 찌르면 그게 몸통이니 조심하십시오."
- `success_line` "다리, 그다음 몸통. 법도대로라며 길을 비켜 주더군요."
- `partial_line` "길은 열렸는데 법도대로는 아니었다는군요. 덜겠습니다."
- `fail_line` "오늘은 길목을 못 지났습니다. 다른 길을 찾아보지요."
- `decline_line` "알겠습니다. 함은 지고 다른 길을 찾아보지요."

`fail_line`은 0점의 모든 판(마지막 부위에 유효타 없음 · 감점으로 바닥)에서 참, `partial_line`은 어김 · 건너뜀 · 다른 곳 유효타 어느 것으로 깎여도 참인 말로 골랐다(`commission.gd:38~39`의 규칙). 글이 T117 · T349 ④ · T510 ⑤ · T514에 걸리면 구현자가 같은 뜻으로 줄이고 보고한다.

## 작업 0 (구현 전 — 메인)

1. 번호 자리: `docs/DECISIONS.md`에서 `^- 50(1[1-9]|2\d)\.`가 0건인지(5000~5010은 R08a), `tests/`에서 `T51[3-9]|T52\d`가 0건인지 Grep.
2. 공용 가지 `stage6-content`에 b3af7f8 뒤 새 커밋이 있으면 `scripts/commission/` · `tests/chain_tests.gd` · `tests/chapter_tests.gd` · `tests/sequel_tests.gd` · `tests/score_script_tests.gd` · `tests/modifier_tests.gd` · `tests/verify.ps1` · `data/trials/` 겹침만 본다.
3. `assets/art/clients/guglielmo.png` · `benedetto.png`가 있고 `easter_feud.tres` · `relic_1.tres`의 `client_name`이 위 글과 같은지(T510 ②의 짝 — 이 계획을 쓸 때 둘 다 확인함, 한 번 더 Grep).
4. UI 찍기 `select`(진짜 데이터의 연습 화면)는 C2 뒤 다시 달라진다(시험 줄 넷 · 쪽 수). R08a C2의 길(새 `sonnet` 하위 에이전트 판정 → 바탕 다시 잡기)을 그대로 쓴다.

## 작업 목록

새 테스트 파일은 `tests/sequence_tests.gd` 하나(T513~T515), `tests/run_tests.gd`의 `TEST_FILES`(92행 `modifier_tests.gd` 다음 줄)와 `tests/impact.psd1`의 `TestChunks.D`(83행 끝)에 더하고, `impact.psd1` 36행 `trials` 규칙의 `Tests`에 `'sequence_tests'`를 더한다.

### C1 — 조건 클래스 · 셈 · 조합 열쇠 (데이터 0, 화면 0)

구현자 지시문에 옮길 것: Edit로만 고치고 다시 읽지 않는다, 로드한 자원을 고치지 않는다(테스트는 `.new()`로 메모리 객체), 새 이름(`SequenceCondition` · `SequenceStep` · `sequence_tests`)이 나무에 없는지 Grep, 이벤트 키는 `get`으로 읽는다(결정 2211), 감점 · 게이지 글의 빼기는 '-'(U+002D)이고 '−'(U+2212)와 '→'를 쓰지 않는다, 주석은 "왜"만 한 줄.

| # | 대상 | 할 일 | 완료 확인 |
|---|---|---|---|
| 1-1 | 새 `scripts/commission/sequence_step.gd` | 5011: `class_name SequenceStep extends Resource`, `@export var part: DuelTypes.Part = DuelTypes.Part.TORSO`, `@export var need_hit := false`(주석 한 줄 "거짓이면 스침이나 유효타가 이 단계를 채운다(결정 5012)") | T513 |
| 1-2 | 새 `scripts/commission/sequence_condition.gd` | 5011~5018: 칸 넷(`steps` · `order_penalty` · `skip_penalty` · `hit_penalty`). 셈의 중심은 **`walk(record) -> Dictionary`** 하나 — 기록을 5015대로 걸어 `{next: int(넘긴 단계 수), breaches, skipped, strays, finished: bool, last: StringName(마지막으로 판정된 ATTACK의 갈래 — &"advance" · &"finish" · &"skip_finish" · &"breach" · &"stray" · &"free", ATTACK이 없으면 &"")}`를 돌려준다. 끝난 뒤의 이벤트는 걷지 않는다(`last`도 끝의 갈래로 남는다). `check_end`(5013) · `evaluate`(5014) · `describe` · `explain`(5018) · `live_meter` · `attack_note`(5017)는 모두 `walk` 위에. 부위 이름은 `DuelTypes.PART_NAMES`. 덮지 않는 것: `stagger_hint` · `opening_hint` · `end_moment` · `spares_injury_duel` · 덧조건 넷(`penalty` · `breach_note` · `warning_now` · `forbids_retreat` — 기본값) | T513 |
| 1-3 | `tests/chain_tests.gd:455` · `tests/sequel_tests.gd:218` · `tests/chapter_tests.gd:574`의 `_combo_key` | 5019: 앞 둘은 `elif condition is SequenceCondition and not steps.is_empty(): script_path += ":%d" % 첫 단계 part`, `chapter_tests`는 같은 경우 `part = str(int(첫 단계 part))`. 덧조건 꼬리 · 나머지 글은 그대로 | T404 · T168 · 장 테스트 그대로 OK(트리에 차례 판 0 — 열쇠 0글자 바뀜), T513 ⑨ |
| 1-4 | 새 `tests/sequence_tests.gd`, `tests/run_tests.gd`, `tests/impact.psd1`(TestChunks D · `trials` 규칙의 Tests) | T513(아래 "테스트"). T514 · T515는 C2에서 같은 파일에 더한다 | check.ps1의 표 검사 OK |

### C2 — 시험 의뢰 · 대본 줄 · 데이터 · 화면 테스트 · 봇 걸음

| # | 대상 | 할 일 | 완료 확인 |
|---|---|---|---|
| 2-1 | 새 `data/trials/r08b_arm_head.tres` · `r08b_leg_torso.tres` | 5020 · "시험 의뢰의 글". `load_steps`는 ext · sub 자원 수에 맞춘다. 구현자 지시문에 한 줄: "`SequenceStep` 하위 자원 둘을 `SequenceCondition` 하위 자원보다 위에 적는다" | T510 · T514 · T490 새 줄 |
| 2-2 | `tests/modifier_tests.gd` T510 | ①(296행)을 둘로 가른다: 모든 시험 의뢰는 `not c.conditions.is_empty()`, **덧조건 시험(파일 이름이 `r08a_`로 시작)만** `not c.modifiers.is_empty()`. 메시지 · ⑦은 그대로. 테스트 이름(30행)의 "덧조건"은 그대로 둔다 | T510 OK(시험 넷) |
| 2-3 | `tests/score_script_tests.gd` | 대본 줄 여섯(아래 "T490 새 줄"), `ROW_COUNT` 55 → 61, `KIND_COUNT` 7 → 8, `_kind`에 `SequenceCondition` → `"SEQUENCE"`(`ForbidCondition` 줄 앞), 테스트 이름(24행)의 "의뢰 열아홉 × (해냄 · 실수) … 조건 타입 일곱"을 "의뢰 스물하나 × (해냄 · 실수 · 차례 어김) … 조건 타입 여덟"으로, 머리 주석에 같은 수가 있으면 함께 | T490 |
| 2-4 | `tests/sequence_tests.gd` | T514 · T515 | — |
| 2-5 | `tests/verify.ps1` | 5022: 걸음 둘을 R08a 꼴로 — 121행 줄 끝에 `; r08barm = 'run_duel_stats.ps1'; r08bleg = 'run_duel_stats.ps1'`, 407행 뒤에 주석 한 줄(`# Plan R08b decision 5022: the bot does not know the order; the "score," line is a baseline only (run with -Bots r08barm,r08bleg; not in the -Stats list).`)과 `r08barm = @('-Commission', 'res://data/trials/r08b_arm_head.tres', '-Opening', '3', '-Nine', '-Runs', '60')` · `r08bleg = @('-Commission', 'res://data/trials/r08b_leg_torso.tres', '-Opening', '3', '-Nine', '-Runs', '60')`, 463행 뒤에 `if (@('r08barm', 'r08bleg') -contains $step) { $out \| Where-Object { $_ -match '^(stat\|score\|meet\|dist),' } \| ForEach-Object { Write-Output "  $_" } }`(463행 꼴 그대로 — 표 안이라 `\|`로 적었다) | C2 확인 ② |

`scripts/` · `scenes/`는 C2에서 0줄이다(연습 화면 · HUD · 장면 — 5017). 고쳐야 할 것처럼 보이면 고치지 말고 보고한다.

### C3 — 문서 (메인)

| # | 대상 | 할 일 |
|---|---|---|
| 3-1 | `docs/DECISIONS.md` | 5011~5022 한 줄씩(이 계획 표의 "내용" 칸을 줄여서, "메인이 대신 고름" 표시) |
| 3-2 | `docs/rules/commissions.md` 조건 타입 절 | 차례 단락: `SEQUENCE`(`SequenceCondition` · `SequenceStep`) · 단계를 채우는 것(5012) · 끝(5013) · 셈과 값(5014) · 어김의 정의(5015) · 데이터 규칙(5016) · 화면의 세 자리(게이지 · 받아넘김 자리 · 결과 — 5017 · 5018) · 사연 말 규칙(5021) · 시험 의뢰 둘 |
| 3-3 | `CLAUDE.md` 4장 조건 타입 줄 · 9장 진행 중 ② | 4장의 조건 타입 목록에 "`SEQUENCE`(차례 — 앞 단계를 먼저, 마지막 부위의 유효타로 끝)" 한 구절, 9장은 "R08b 끝 · 다음은 R08c" |
| 3-4 | `docs/reports/R08b-sequence.md`, `docs/PROGRESS.md` 끝, `docs/HANDOFF.md`(규칙 갈래 문단 — 다음은 R08c, 앞 문단은 `HANDOFF_HISTORY.md` 머리로) | 보고서에 `r08barm` · `r08bleg`의 `score,` 줄(바탕 — 문턱의 근거 아님) · 판 길이 · playtester 판정 · "스토리 갈래에 알릴 파일" |
| 3-5 | `docs/BACKLOG.md` | 판 R8에 붙일 물음: ① 두 꼴(스침 → 유효타 · 유효타 → 유효타)이 부위 판과 다른 손으로 느껴지는가, B가 길거나 답답한가(R1), **B에서 몸통 스침의 어김(5015 ③)이 판의 손을 바꾸는가 — 찌르기를 버리고 칼 쪽 · 하단으로 무너뜨리는 판이 되는가, 사연의 "칼끝도 대지 말라"를 결투 전에 읽었는가**(v2 — D1) ② 25 · 50 · 30이 맞는가 — 특히 머리가 무너짐마다 열려 "건너뜀(머리 먼저)"이 가장 흔한 실수일 텐데 50이 너무 무거운가 ③ 조건 글에 수를 안 둔 것(5018)으로 어김의 값을 결투 전에 몰라도 되는가 |

## 테스트 (T513~T515, 남는 번호 T516~T529는 R08c · d 몫)

- **T513 차례 셈**(C1, 메모리의 `SequenceCondition` — 두 꼴 A = [칼 든 팔 스침, 머리 유효타], B = [다리 유효타, 몸통 유효타], 셋째 C = [몸통 스침, 다리 스침, 머리 유효타]; 기록은 `score_script_tests.gd`의 `_attack` · `_record` 꼴을 옮겨 쓴다): ① "T490 새 줄"의 여섯 대본이 같은 점수 · 같은 `check_end` 자리 ② 다른 곳 유효타: A [팔 스침, 몸통 유효타, 머리 유효타] → 70 ③ 같은 단계 두 번: A [팔 스침, 팔 스침, 머리 유효타] → 100, A [팔 스침, 팔 유효타, 머리 유효타] → 70 ④ 유효타 단계의 스침은 못 채움: B [다리 스침, 몸통 유효타] → 50(건너뜀), 끝 글 "몸통에 유효타 — 차례를 건너뜀" ⑤ 안 끝남: A [팔 스침] + 시간 끝(`TIME_UP`) → 0, `check_end` "", A [머리 스침] → `check_end` ""(스침은 끝내지 않음) ⑥ 끝난 뒤는 안 셈: A [팔 스침, 머리 유효타, 몸통 유효타] → 100 ⑦ 바닥: A [머리 스침 ×5, 팔 스침, 머리 유효타] → 0 ⑧ 세 단계: C [다리 스침(어김), 몸통 스침, 다리 스침, 머리 유효타] → 75, C [몸통 스침, 머리 유효타] → 50, C [머리 유효타] → 0(건너뜀 둘), C [머리 스침(어김), 몸통 스침, 다리 스침, 머리 유효타] → 75 ⑨ 조합 열쇠: `ChainTests.new()._combo_key` · `SequelTests` · `ChapterTests`의 같은 함수가 A와 같은 상대의 `[머리 스침, 팔 유효타]` 판에 서로 다른 열쇠를 내고, A의 열쇠에 `sequence_condition.gd`와 첫 부위 번호가 든다 ⑩ 키 빠진 이벤트(`{"type": ATTACK, "t": 1.0}`) · ATTACK 아닌 이벤트 · 막힘 · 헛침은 걷지 않는다 ⑪ 기본값: `penalty` 0 · `breach_note({})` "" · `warning_now` "" · `forbids_retreat` 거짓 · `spares_injury_duel` 거짓 · `stagger_hint` "" · `end_moment` &"" ⑫ 글: `describe`(5018의 v2 예 글 "차례 — 칼 든 팔 스침, 그다음 머리 유효타. 뒤 부위는 먼저 스쳐도 감점, 건너뛰어도 감점."과 글자까지 같음 — A), `explain`(①의 셋 · ②의 줄이 5018의 꼴, 감점 없음 줄), `live_meter`(A 빈 기록 `{value 0, text "0/2 다음 칼 든 팔 스침"}`, 팔 스침 뒤 `{50, "1/2 다음 머리 유효타"}`, 끝난 뒤 `{100, "2/2"}`, 건너뛰어 끝나면 `{0, "0/2"}`), `attack_note`(팔 스침 직후 "차례 1/2 — 다음 머리", 머리 스침 직후 "차례 어김 — -25", 몸통 스침 직후 "", 다른 곳 유효타 직후 "", 끝낸 유효타 직후 "").
- **T514 차례 데이터**(C2): ① `load_tree("res://data/trials")`와 `load_tree("res://data/commissions")`의 모든 `SequenceCondition`이 5016의 규칙을 지킨다(트리 쪽은 지금 0 — 수를 `print("INFO T514 …")`로 남긴다) ② 시험 쪽 차례 판이 둘 이상이고 첫 단계 부위가 서로 다르다 ③ ①의 모든 차례 판(두 트리 — 지금은 시험 둘)의 사연 둘째 문단(`dialogue`를 T117과 같은 길로 문단으로 가른 둘째 조각)에 "먼저"와 "그다음"이 있고, 낱말 표 `SEQ_GRAZE_BAN_WORDS`(5021 ② — `["칼끝도", "스치지도", "스쳐도"]`, 테스트 파일 머리의 상수) 가운데 한 낱말이 있다. 실패 메시지에 파일 이름과 빠진 낱말을 적는다 ④ `load_tree("res://data/commissions")`의 수가 124 그대로(시험 의뢰가 트리에 새지 않음).
- **T515 결투 화면의 차례**(C2, `modifier_tests.gd` T512의 `_spawn` 꼴 — 그 함수를 옮겨 쓰거나 `ModifierTests`를 preload해 부른다): ① `r08b_arm_head` 사본으로 띄운 판의 `core.conditions`가 `SequenceCondition` 하나, HUD의 `_meter`가 보이고 `shown_text()`가 "0/2 다음 칼 든 팔 스침" ② `_meter.get_theme_default_font()`에 대해, 부위 여섯(모자 포함) × 종류 둘 × 단계 수 2 · 3의 모든 게이지 글이 글꼴에 있는 글자로만 되어 있고(`has_char`) 글자 14의 폭이 190px 이하 ③ 같은 글꼴로 `attack_note`의 꼴("차례 3/3 — 다음 칼 든 팔" · "차례 어김 — -25")이 글꼴에 있는 글자 ④ HUD 조건 칸(`_condition_label`)의 줄 수가 보이는 줄 수를 넘지 않는다(두 시험 의뢰 모두 — `get_line_count() <= get_visible_line_count()`. 이 판단이 헤드리스에서 서지 않으면 구현자가 폭으로 줄 수를 세는 길로 바꾸고 보고한다 — R08a R3의 위험을 테스트로 당겨 오는 줄).

### T490 새 줄 (`tests/score_script_tests.gd`, 경로는 `TRIALS` 상수)

`_attack`의 기본 방향이 가운데라 방향은 셈과 무관하다(덧조건 없음). 손셈은 5014 · 5015로.

| 의뢰 | 대본 | 이벤트 | 끝 | 손셈 | 띠 |
|---|---|---|---|---|---|
| r08b_arm_head | 해냄(차례대로) | 몸통 스침(4) → 칼 든 팔 스침(8) → 머리 유효타(12) | 조건, 셋째에서 | 몸통 스침 공짜 · 팔 넘김 · 머리 끝 → 100 | 100 |
| r08b_arm_head | 거꾸로 | 머리 스침(4) → 칼 든 팔 스침(8) → 머리 유효타(12) | 조건, 셋째에서 | 머리 스침 = 뒤 단계 부위(어김 1) → 100 − 25 | 75 |
| r08b_arm_head | 앞 단계 빠짐 | 몸통 스침(4) → 머리 유효타(8) | 조건, 둘째에서 | 마지막 부위 유효타 · 넘긴 0 → 건너뜀 1 → 100 − 50 | 50 |
| r08b_leg_torso | 해냄(차례대로) | 다리 스침(4) → 다리 유효타(8) → 몸통 유효타(9) | 조건, 셋째에서 | 다리 스침 = 유효타 단계의 스침(공짜) · 다리 유효타 넘김 · 몸통 끝 → 100 | 100 |
| r08b_leg_torso | 거꾸로 | 몸통 스침(4) → 다리 유효타(8) → 몸통 유효타(9) | 조건, 셋째에서 | 몸통 스침 = 뒤 단계 부위(어김 1) → 75 | 75 |
| r08b_leg_torso | 앞 단계 빠짐 | 다리 스침(4) → 몸통 유효타(8) | 조건, 둘째에서 | 건너뜀 1 → 50 | 50 |

`ends`는 여섯 모두 참(`check_end`가 마지막 이벤트에서 처음 선다 — 앞의 스침 · 넘김에서는 ""). `reason`은 `win`(= `EndReason.CONDITION`).

## 확인

믿는 바탕: b3af7f8의 트리(`-Full` OK). 모든 명령은 `C:\godot\bravi-r02b`에서 메인이 **전경으로**, `PARTIAL`이면 같은 명령을 다시.

**C1 뒤**
1. `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn r08b -Budget 450`
   - 고름: **Full**(까닭 full — `scripts/commission/sequence_condition.gd`(`*_condition.gd`) · `tests/run_tests.gd` · `tests/impact.psd1`).
   - 기대 요약: `OK` — 테스트 네 조각 + 통계 층 OK(새 T513 포함, T404 · T168 · 장 테스트 · T490(55줄 · 종류 7) · T507~T512 그대로), 스모크 OK, 이벤트 골든 같음, 걷기 골든(42 · 100) SAME, 찍기 · UI 바탕과 같음. 하나라도 다르면 C1이 쓰는 데이터 · 화면을 건드린 것이다(C1은 쓰는 곳이 0이어야 한다) — 고치고 다시.
2. `git diff --stat b3af7f8 -- data scripts/duel scripts/ui scenes` 가 빈 줄.

**C2 뒤**
1. `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn r08b -Budget 450`
   - 고름: **Full**(`tests/verify.ps1`) + 규칙 `trials`(`modifier_tests` · `practice_screen_tests` · `score_script_tests` · `sequence_tests`, UI `select`).
   - 기대 요약: `OK`, T490(61줄 · 종류 8) · T510(시험 넷) · T511(시험 줄 넷이 맨 앞) · T117 · T512 · T513~T515 OK, 걷기 골든 SAME, 이벤트 골든 같음, 찍기 바탕과 같음. **UI는 `select` 한 장만 다르다**(목록 첫 쪽에 시험 줄 넷) — 그 밖의 장이 다르면 새어 나간 것. `select` 한 장은 새 하위 에이전트(`sonnet`)에게 "목록 맨 위 네 줄이 '시험 · '로 시작하는가 · 잘리거나 겹친 글이 없는가"로 판정을 받고 바탕을 다시 잡는다(작업 0 ④).
2. `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn r08b -Bots r08barm,r08bleg -Budget 450` → 두 걸음 모두 `stat,` · `score,` 줄이 서고 `modscore,` 줄은 없다. 수는 보고서에 바탕으로만 적는다(5022). 판의 절반 넘게 시간 끝이면 위험 R1로.
3. `git diff --stat b3af7f8 -- data/commissions data/days data/tales data/story scripts scenes` 가 C1의 새 파일 둘(`scripts/commission/sequence_*.gd`)뿐.

**playtester**(창에서만 보이는 것 — C2 뒤 한 번, 차례는 메인이 `wait_turn.ps1 -Name r08b` 백그라운드로 먼저): 연습 화면 → 의뢰 목록 첫 쪽.
- P1 목록 맨 위 네 줄 가운데 "시험 · 제빵사 굴리엘모 · 베아트리체" · "시험 · 순례자 베네데토 · 우고"가 서고, 고르면 카드의 사연 · 조건 글이 잘리지 않는다.
- P2 A 판: HUD 조건 칸의 차례 글이 넘치지 않고 아래 게이지와 겹치지 않는다. 게이지 글이 "0/2 다음 칼 든 팔 스침"으로 서고, 팔을 스치면 상대 곁에 "차례 1/2 — 다음 머리"가 서며 게이지가 "1/2 다음 머리 유효타"로 바뀐다. 무너진 상대의 머리에 유효타를 넣으면 판이 끝나고 결과에 "머리에 유효타 — 100점에서 시작" · "차례를 지켰다 — 감점 없음".
- P3 A를 다시: 팔 전에 무너진 상대의 머리를 바로 치면 판이 끝나고 결과에 "건너뛴 단계 1 — -50", 점수 50.
- P4 B 판 한 판: 카드의 조건 글 끝 구절 "뒤 부위는 먼저 스쳐도 감점, 건너뛰어도 감점."이 잘리지 않는다. 몸통(가운데 찌르기 · 반대쪽 중단)을 피해 칼 쪽 중단 · 하단으로 무너뜨리고, 다리 유효타 뒤 판이 이어지고(무너짐이 남아 있으면 몸통에 바로, 아니면 다시 무너뜨려) 몸통 유효타로 끝난다. 끝까지 걸린 시간 · 몸통을 잘못 스친 수 · "답답했는가" 한 줄(위험 R1).
손맛(차례가 손을 바꾸는가 · 값이 맞는가)은 묻지 않는다 — 판 R8.

**계획 끝**(C3 커밋 앞, HANDOFF "다음은 R08c" 앞): `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn r08b -Full -Budget 450` → `OK`.

## 스토리 갈래에 알릴 파일 (`C:\godot\bravi`, 096d2에서 멈춤 — R08b가 공용에 들 때 HANDOFF 알림 줄로)

- 새 `scripts/commission/sequence_condition.gd` · `sequence_step.gd`(쓰는 데이터는 `data/trials/`뿐 — 스토리의 셈에 안 듦).
- 새 `data/trials/r08b_arm_head.tres` · `r08b_leg_torso.tres` — 연습 목록 맨 앞 시험 줄이 둘에서 넷(진짜 데이터 화면의 `CommissionPick` 번호가 둘 더 밀린다 — 스토리 테스트가 번호로 고르면 걸린다).
- `tests/chain_tests.gd` · `tests/chapter_tests.gd` · `tests/sequel_tests.gd`의 `_combo_key`(차례 판에 첫 부위 — 차례 판이 없으면 0글자).
- `tests/score_script_tests.gd`(`ROW_COUNT` 61 · `KIND_COUNT` 8), `tests/modifier_tests.gd` T510 ①, 새 `tests/sequence_tests.gd`, `tests/run_tests.gd`, `tests/impact.psd1`(TestChunks D · `trials` 규칙), `tests/verify.ps1`(걸음 둘).
- UI 바탕 `select` 한 장.
- `docs/rules/commissions.md` 조건 타입 절, `CLAUDE.md` 4장 한 구절. 차례 판 사연의 말 규칙(5021)은 R08f와 스토리가 새 차례 판을 쓸 때 따른다.

## 넘기는 것 (R08e · R08f가 차례 판을 일정 · 진짜 의뢰에 넣을 때)

- 조합 열쇠가 더 있다: `tests/stage6_tests.gd:214` · `tests/week2_frame_tests.gd:846`(지금은 `data/commissions`만 보고 차례 판이 0이라 영향 0 — 차례 판이 트리에 들면 5019처럼 첫 단계 부위를 붙일지 본다. tech 1회차 비차단 제안).
- 진짜 의뢰의 차례 판 사연은 5021 ①~③을 따른다(특히 ② "칼끝도" — 뒤 단계 부위의 스침 금지를 말함). T514 ①~③은 `data/commissions` 트리도 이미 본다.

## 위험

- **R1 B(유효타 → 유효타)가 길거나 답답하다** — 다리 유효타 뒤 한 무너짐(1.5초) 안에 몸통을 못 넣으면 자세 4에서 다시 무너뜨려야 한다(몸통 · 다리 스침 1칸씩). 우고는 치고 빠지기 · 길목 지키기라 빈틈이 드물 수 있다. playtester P4 · 봇 `r08bleg`의 판 길이(봇은 차례를 모르지만 몸통 유효타로 끝나는 판의 길이는 본다)에서 150초 안에 끝나기 어려워 보이면(시간 끝이 절반을 넘으면) 메인이 고른다: B의 `opponent_posture_max`를 6으로(`recover`는 그대로 — 데이터 한 줄, T490 손셈 그대로), 그래도 길면 B의 첫 단계를 스침으로(꼴이 A와 같아져 판 R8에 묻는 것이 하나 준다 — 보고서에 적는다). v2(D1)로 B는 몸통 스침도 −25라 찌르기를 버리고 무너뜨려야 해 더 길어질 수 있다 — **몸통 스침 금지 때문에 답답하면**(P4가 "찌를 데가 없다"류를 말하거나 봇이 아닌 사람 판에서 바닥 0이 잦으면) 되돌림은 데이터 · 값만: B의 `order_penalty`를 `.tres`에서 10으로 낮추거나(셈 · 글은 그대로, 사연의 "칼끝도"는 "감점이 작다"로도 참), B의 끝 단계를 칼 든 팔 유효타로 바꿔 몸통을 단계 밖(스침 공짜)으로 뺀다(사연 둘째 문단을 같은 규칙으로 다시 씀). 5015 ③ 자체는 바꾸지 않는다(A · R08f 판의 차례의 이빨).
- **R2 머리 먼저(건너뜀)가 가장 흔한 실수다** — 무너짐마다 머리가 열리니 A에서 팔 전에 무너뜨리면 손이 머리로 간다. 게이지 글 "다음 칼 든 팔"이 그 순간 읽히는가는 P2 · P3, 값 50이 무거운가는 판 R8(3-5 ②). 팔 스침이 2칸이라 팔로 무너뜨리는 판이 많으면 이 위험은 작다.
- **R3 A의 "거꾸로"(머리 스침)는 드물다** — 머리는 큰 공격 뒤 0.9초에만 스친다(부위별 반격). 대본 줄은 셈을 지키는 것이고 판에서 어김이 드문 것은 의도(차례의 어김은 "뒤 부위에 먼저 손이 감"이고 그 길이 좁은 것이 A의 손) — 판 R8 ①에서 함께 본다.
- **R4 HUD 조건 칸 넘침** — 5018로 수를 뺐다. T515 ④가 먼저 보고 P2가 창에서 본다. 넘치면 "뒤 부위는 먼저 스쳐도 감점, 건너뛰어도 감점."을 "뒤 부위는 스쳐도 감점."으로 줄인다(T513 ⑫의 글을 함께). 스침을 말하는 구절은 남긴다(5021 ② — D1), 건너뜀은 "먼저 … 그다음"이 이미 말한다.
- **R5 UI 바탕 `select`** — 의도한 차이다. 다른 장이 다르면 새어 나간 것(C2 확인 ①).

## 사용자 결정 필요

없음. 값 · 꼴 · 글은 위임(메인이 대신 고름), 손맛은 판 R8(C3 3-5).
