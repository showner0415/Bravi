# 계획 R13d: 가산 틀 "뜻대로 깎기" — 팁 상한을 올리는 통로 + 연습의 시험 판 셋

- 계획 번호: R13d (여섯째 묶음 "의뢰 재미"의 덧계획) · 버전: v1 · 2026-12-21 (검토 1회차 design APPROVE · tech APPROVE — 비차단 권고 셋을 작업 10 · "다음 덧계획에 넘기는 것"에 적음)
- 개발 단계: CLAUDE.md 9장의 단계 밖 갈래(규칙 갈래 — 의뢰 재미 묶음). 어느 단계로도 넘어가지 않는다.
- 작업 나무: `C:\godot\bravi-r02b`, 가지 **`R13d-faithful-bonus`**(`R13b2-graze-wide` 3d119d2 위). **이 파일의 경로는 모두 이 나무 기준**(`C:\godot\bravi`가 아니다). 믿는 바탕 키: R13b2 끝의 `-Full` OK `k1-5ed2f39`.
- 근거:
  - 사용자(2026-12-21): "가산의 방식은 확실히 괜찮다" — 감점만 늘리는 안은 내지 않는다. 잣대(로드맵 "한눈에"): 평소라면 당연히 했을 행동을 이번 손님 때문에 한 번이라도 다시 생각하게.
  - 로드맵 `docs/plans/R13-commission-play-roadmap.md` v2.1 — E1(돈의 길 · 덤과 가르기 · 알리는 곳), E2(종류 셋 · 봇 문), E5(충실한 길의 시간 손해 — 이 계획이 정함), 6절 R13d 줄(완료 기준 ①~④), 7절 판 R17 ① ②, 8절 번호(결정 5420~ · T589~T592), 10절 지킴 표, W1 · W2 · W6.
  - BACKLOG R13a-2(팔 스침 5 대 모자 스침 9의 칸) · R13b-2 · R13b2-4(시간 손해 실측) · R13b2-6(가운데 줄 찌르기가 팔에 닿음).
  - 틀의 사실(이 계획이 Grep · Read로 봄 — 2026-12-21, 이 나무):
    - `DayState.payout()`(`scripts/economy/day_state.gd` 139~147행): `full_pay_covers_tip`이면 팁도 보수에 쓰는 충족도(80이면 100)로 센다 — **80점이면 팁도 다 찬다.** 그래서 가산은 충족도를 건드리지 않고 **팁 상한을 올린다**(덤과 같은 길). `boosted_tip_max`(151행)가 덧붙임(%)을 얹는다.
    - 덤의 통로: `Commission.with_extra_order()`(`commission.gd` 166~176행 — 사본의 `tip_max`를 올림), `DayState.extra_tip_gain()`(786~791행 — 덧붙임 든 상한의 차), `finish_duel`(795~864행 — 덤을 맡은 판만 결과 사전에 `extra_tip` · `extra_state` · `extra_line`, 862행 `money += total`). 정산 화면 `settlement.gd` 156~166행이 팁 줄 괄호("덤 주문 +N")를 짓는다. 해냄 문턱 832행 `score > tip_floor`(70).
    - 결과판 `scripts/duel/result_panel.gd`(104줄) `show_result` 63~80행: `commission.explain(record)` 뒤에 "결투 시간"을 붙인다 — 연습 · 하루 둘 다 이 패널.
    - "장기 뒤에 끝내기"의 창 걷기 `SignatureFinishCondition.judge`(`signature_finish_condition.gd` 22~74행, 결정 5380): 예비 동작 시작에 종류를 정하고, 패턴 마지막 타격의 `recovery_end`까지가 창, 스침 · 송곳은 그 t에 창을 닫고, 무너뜨린 스침은 같은 t의 `STAGGER_START`가 안으로 센다. 봇의 아는 손 `duel_bots.gd` 363행 `_sig_now` · 619~626행 `_spares_topple`(`cfg.signature_finish`).
    - **R13a-2 풀림**: `data/opponents/opponent_01.tres` 651~654행 `posture_max = 9` · `graze_sword_arm = 2` · `graze_sword_hand = 2` · `graze_head = 2`, 모자는 기본 1(`opponent_data.gd` 25~30 · 112~127행 `graze_cells`). 팔 길 5번 · 모자 길 9번은 **상대 데이터의 스침 칸**에서 온다("팔 둔함"은 예비 동작을 늦추는 부위 효과 `arm_slow_tells` — 자세와 무관).
    - 바르톨로(01)의 큰 칼질: 1단 `attacks`(673행)에 `pattern_chain_three`(257행 — `is_big`), 버릇 `habit_big_cut`(601~607행 — 연속 막힘 3 → `attack_big_cut` 115행, `is_big`). 2단부터는 `pattern_chain_three`가 남거나 빠진다(612~642행).
    - 시험 판: `data/trials/` 23개, 꼴은 `r12b_sig_baker.tres`(보수 45 · 팁 25 · 평판 0 · 흥정 3 · 흥정 대답 칸 빔 · 자세 칸 0). 연습 화면은 1단(R12b 33행). T510(`modifier_tests.gd` 283~318행): 의뢰인 이름 · 그림이 진짜 의뢰와 같음 · 사연 `_hint_problems`(문단 둘 · 280자 · 첫 문단에 `HINT_WORDS[1]` "막히면") · 카드 `STORY_LINES` 7 · `COND_LINES` 3(`commission_select.gd` 41 · 45행, 조건 칸 폭 540).
    - T572(`story_words_tests.gd`): `_missing`(205~235행)이 본 조건 · 덧조건마다 `_cond_groups`(107~168행)의 낱말 묶음을 사연에서 찾는다. 귀띔 문장(첫 문단의 "막히면" 문장)은 빼고 본다(`_outside_hint` 185행) — **그 문장의 "크게 휘두"는 세지 않는다.** 숫자 글자는 실패.
    - T490(`score_script_tests.gd`): `ROW_COUNT := 207`(18행) · `KIND_COUNT := 13`(19행), `_row` · `_row_x`(78~88행), `_tell(t, sweep, chain, signature)`(652행) · `_habit_tell`(647행 — attack null) · `_sig_gap`(671행) · `_sig_finish`(676행 — 몸통 유효타로 끝).
    - 쌍둥이 경보: `twin_scripts.gd` `perfect(conditions, modifiers, events)`(112행), T582 `LAZY_A_PERFECT` 32 · `LAZY_B_PERFECT` 27(`data/commissions`의 닿는 판만 — 시험 판 안 봄).
    - 시험 판은 T523 · T526 · T559 · T404 · T582 · `STORY_PENDING`에 안 걸린다(모두 `data/commissions`만 본다 — R12b 54행과 같음). 연습 화면의 시험 줄 수를 박은 시험은 없다(`practice_screen_tests.gd` 3행 "수는 load_trials()·load_tree()에서 얻고 적지 않는다") — UI 장 `select`의 쪽 글만 바뀐다.
    - 덤 띠 1의 팁 몫 = `ceili(tip_max / 2.0)`(`extra_order_tests.gd` 903~905행 `_band_judge`).
    - 저장: `scripts/`에 결과 사전(`results`)을 저장하는 줄 0(Grep) — 결과 사전의 새 열쇠는 저장에 안 든다.
    - 새 이름 Grep(`intent|Intent`, `docs/` 밖): 0줄.

## 목표와 범위

**확인할 결과**

1. **틀**: 새 자원 `CommissionIntent`(종류 · 부위 · 수 · `tip_bonus`)와 칸 `Commission.intent`. 칸이 빈 판은 한 줄도 다르게 돌지 않는다 — 정산 사전 · 결과판 · 카드 · 이벤트 골든 · 걷기 골든 · UI(쪽 글이 바뀌는 `select` 빼고) 그대로.
2. **돈**: 본 조건으로 끝났고 뜻을 지켰고 충족도가 팁 문턱(70)을 넘으면, 정산이 `tip_max + tip_bonus`로 팁을 다시 센다. 충족도 · 평판 · 해냄 플래그 · `payout()`은 0줄. 못 지켜도 안 깎인다. 정산의 팁 줄 괄호에 "뜻대로 +N", 결과판 끝에 한 줄("뜻대로 — …" / "뜻대로는 아님 — …").
3. **종류 셋**(E2): ① 그 부위로만 깎기(스침의 과반이 그 부위) · ② 고루 깎기(스친 부위 셋 이상) · ③ 큰 칼질 뒤에 끝내기(판을 끝낸 무너짐이 큰 칼질의 회수 안). 셋 다 기록의 기존 키만 읽는다(새 이벤트 0).
4. **시험 판 셋**이 연습 화면의 의뢰 줄 끝에 선다 — 모두 바르톨로(01) · 1단, 1일차의 두 쌍둥이(에밀리오 첫 피 · 클라라 깃털)를 본뜬 판이라 판 R17에서 "같은 상대 · 같은 손님인데 뜻만 다르다"를 견준다.
5. **봇 문**(시험 판마다 60판 × 두 손): 게으른 손이 가산을 받는 판 ≤ 10 · 아는 손이 받는 판(팁 문턱 넘음) ≥ 30 · 아는 손 평균 30~150초.
6. **E5를 정함**: 충실한 길의 시간 손해를 가산 값으로 치르는 규칙(D5)과 그 값을 시험 판 셋에 넣음, R13b · R13b2의 실측을 같은 표에.

**범위 밖**: 진짜 판에 얹기(R13k — 이 계획은 진짜 판 0개를 T줄로 박는다), 정산의 한마디 · 순간 열쇠(R13e — 이 계획은 결과 사전에 `intent_state`만 남긴다), 첫 닿음(R13f), 결투 화면의 게이지 · 조준 덧말, 새 소리(0 — 덤도 제 소리가 없다), 2막 판(스토리 나무).

## 설계 결정 (결정 번호는 초안 — 작업 0이 빈 자리를 다시 본다)

- **D1 틀과 돈의 길**(결정 5420).
  - `scripts/commission/commission_intent.gd` — `class_name CommissionIntent extends Resource`. 칸: `kind`(enum `Kind { ONLY_PART, SPREAD, BIG_FINISH }`), `part`(`DuelTypes.Part`, ①만 씀 — 기본 HAT), `spread_parts := 3`(②만), `tip_bonus := 0`. 함수: `judge(record) -> Dictionary`(종류마다 센 값 — ① `grazes` · `on_part`, ② `parts`(스친 부위 목록), ③ `finish` −1/0/1 · `why`), `kept(record) -> bool`, `describe() -> String`(카드 · 카운터 · 결투 화면 조건 글의 한 줄), `result_line(record) -> String`.
  - **지킴의 공통 문**: `kept`는 `record.ended` 이고 `end_reason == CONDITION`일 때만 참이 될 수 있다(시간 초과 · 진 판 · 져 주기 판은 늘 못 지킴). 결과판 줄도 같은 문 — 문 밖이면 빈 글.
  - `Commission`: `@export var intent: CommissionIntent`(덤 칸 49행 아래, 주석 한 줄 "비면 옛 길 그대로(R13d 5420)"). `describe()` 끝에 `intent.describe()` 한 줄(`describe_compact()`의 덧조건 둘 이상 갈래에도 끝에), `intent_line(record) -> String`(칸이 비면 "").
  - **돈**: `DayState.finish_duel` — 덤 블록(809~822행) 뒤, 평판 블록 앞에 `if commission.intent != null:` 블록 하나. `kept`이고 `score > tip_floor`면 `payout(score, base_reward, tip_max + tip_bonus, economy)`의 팁으로 `tip` · `tip_max`(`boosted_tip_max(tip_max + tip_bonus)`) · `total`을 다시 넣는다. 결과 사전에 `intent_state`("done" = 위 둘 다 / "missed" = 문 안인데 못 지킴 / "none" = 그 밖 — 지켰으나 70 이하 포함) · `intent_tip`(done이면 `intent_tip_gain()` = 덧붙임 든 상한의 차, 아니면 0). **칸이 빈 판은 열쇠조차 안 생긴다.** `payout()` · `settle()` · 평판 · `success` 0줄. 새 함수 `intent_tip_gain() -> int`(`extra_tip_gain` 꼴 — 지금 손님 기준, 칸이 비면 0).
  - 흥정은 그대로 섞인다(받아 줌 — 전액 기준 100이라 가산도 그만큼 늦게 참 / 거절 — 팁 덧붙임 감점이 가산에도 듦). 덤과는 한 판에 안 얹는다(D3 · T590) — 코드는 두 블록이 따로 돌고 서로 모른다.
  - 정산 화면 `settlement.gd` 161~163행 곁: `intent_tip > 0`이면 `tip_parts`에 "뜻대로 +%d". 결과판 `result_panel.gd` 70행 뒤: `commission.intent_line(record)`가 비지 않으면 `lines`에 더함(결투 시간 줄 앞).
  - 되돌리기 쉬움: 칸 하나 · 정산 블록 하나 · 화면 두 줄. 판정 · 코어 · 뇌 · 이벤트 0줄.

- **D2 종류 셋의 판정**(결정 5421 — 로드맵 E2, 기록의 기존 키만).
  - ① `ONLY_PART`: 모든 `ATTACK` 가운데 `result == GRAZE`(런지 · 맞받아 찌름 포함)를 센다. `on_part`(부위 == `part`) ≥ 1이고 `on_part × 2 > grazes`면 지킴(반반은 못 지킴, 스침 0은 못 지킴).
  - ② `SPREAD`: 스친 부위(`part`)의 가짓수 ≥ `spread_parts`. 모자 · 머리도 한 부위.
  - ③ `BIG_FINISH`: `SignatureFinishCondition.judge`의 창 걷기를 **그대로 옮기되 분류만 바꾼다** — 예비 동작의 `attack.is_big`이면 "큰"(버릇의 반응이라도 `is_big`이면 큰 칼질 — 바르톨로의 "크게 휘두른다"가 버릇이다), 아니면 "보통". 창은 패턴 마지막 타격의 `recovery_end`까지, 스침 · 송곳이 그 t에 닫고, 무너뜨린 스침은 안. 판을 끝낸 유효타가 든 무너짐이 큰 창 안이면 지킴. 런지 · 방심에서의 무너짐은 밖. 옮긴 걷기는 함수 머리 주석에 "5380의 경계를 따름 — 바꾸면 T589 ⑤가 견준다" 한 줄. 5380 파일은 0줄(칸 없는 판을 건드리지 않는다).
  - "안 맞고 끝내기"는 넣지 않는다(로드맵 E2 — 덤의 맞음 금지와 같은 손이라 덤과 가산이 섞인다). 메인 메모의 "안 맞기"는 이 까닭으로 ③으로 갈음했다.
  - `describe()`(카드 한 줄 — 28자 안, 숫자는 안 씀: 덧붙임(%)으로 정산 값이 달라지므로): ① "뜻대로: 스침의 과반을 %s에 — 팁 더" ② "뜻대로: 서로 다른 %d곳 이상 스치고 — 팁 더"(수는 칸 값) ③ "뜻대로: 큰 칼질 뒤에 무너뜨려 — 팁 더". `result_line`: ① "뜻대로 — 스침 %d 가운데 %s %d" / "뜻대로는 아님 — 스침 %d 가운데 %s %d(과반이어야)" ② "뜻대로 — 스친 곳 %d(%s)" / "뜻대로는 아님 — 스친 곳 %d(%d곳이어야)" ③ "뜻대로 — 큰 칼질 뒤에 무너뜨려 끝냄" / "뜻대로는 아님 — 큰 칼질 밖에서 무너뜨림". 결과판에 "뜻대로"가 섰는데 충족도가 70 이하(다른 곳 유효타 등)면 정산에 괄호가 없다 — 드묾, R13e의 한마디가 메운다(보고서에 적음).

- **D3 데이터 규칙 · 한 판에 새 것 하나**(결정 5422 — W6, T590).
  - 칸이 있는 판(두 트리): 덧조건 0 · 덤 0 · 짝(`partner`) 0이고 남의 짝도 아님 · 본 조건 하나. 종류마다 짝: ① `TargetPartCondition`이고 `graze_penalty == 0`(스침 감점 판에서는 ①이 덤 없는 공짜가 된다) · `part == target_part` / ② `FirstBloodCondition`(`risky_graze_penalty == 0`) 또는 `TargetPartCondition`(`graze_penalty == 0`) / ③ 첫 피 또는 지정 부위, 그 상대 · 그 단(시험 판 = 1단)에 `is_big` 공격이나 `is_big` 버릇 반응이 하나 이상(INFO 줄로 1단의 큰 칼질 몫을 찍음 — 잦기는 봇 문이 본다).
  - **게으른 손은 못 받음**: 쌍둥이 대본 A · B(`twin_scripts.gd` — 그 판의 자세 칸으로)로 만든 기록에서 `kept`가 거짓. 이것이 "① 몸통 · 칼 든 팔 판 금지"를 일반 규칙으로 막는다(팔 판은 A가, 몸통 판은 B가 저절로 지킨다).
  - **값**: `0 < tip_bonus ≤ ceili(tip_max / 2.0)`(덤 띠 1의 팁 몫 이하 — E1, 로드맵 완료 기준 ③). 값을 고르는 규칙은 D5.
  - **이 계획에서 진짜 판은 0개**: `data/commissions` 트리의 `intent`는 모두 비어야 한다(T589 ②). R13k가 얹을 때 이 줄을 "표의 판만"으로 바꾼다.
  - 첫 닿음(R13f)과 한 판에 안 얹기는 R13f가 이 T줄에 더한다(로드맵 E3 — 이 계획은 칸이 없으니 못 씀).

- **D4 시험 판 셋**(결정 5424). 모두 상대 01 바르톨로 · 1단 · 자세 칸 0 · 보수 45 · 팁 25 · 평판 0 · 흥정 3 · 흥정 대답 빔 · 플래그 0, 파일 차례로 연습 화면 의뢰 줄 끝(r12b 뒤).

  | 파일 | 의뢰인(그림) · 무대 | 본 조건 | 뜻 | 모자 |
  |---|---|---|---|---|
  | `data/trials/r13d_intent_hat.tres` | 모자 장인 클라라(`clara.png`) · `alley` | 지정 부위 모자(`target_part = 1` · `graze_penalty = 0`) | ① `part = 1` | 씀 |
  | `data/trials/r13d_intent_spread.tres` | 포목상 에밀리오(`emilio.png`) · `piazza` | 첫 피 | ② `spread_parts = 3` | 안 씀 |
  | `data/trials/r13d_intent_big.tres` | 모자 장인 클라라 · `alley` | 지정 부위 모자(위와 같음) | ③ | 씀 |

  - ①과 ③은 의뢰 · 상대 · 손님이 같고 **뜻만 다르다** — 판 R17 ①("손을 바꾸게 한 것 / 그저 귀찮은 것")의 견줌이 깨끗하다. 게으른 손(팔 스침 → 모자)은 셋 모두에서 100점이다.
  - 사연 초안(작업 0 ④가 센다 — 문단 110자 안 · 280자 · 문단 둘, 첫 문단에 "막히면" 문장, 숫자 0. 넘치면 메인이 줄여 지시문에):
    - hat: 「바르톨로가 쓰고 다니는 그 모자, 값도 안 치른 제 물건이에요. 깃털만 잘라 주세요. 공격이 자꾸 막히면 성질을 못 이기고 크게 휘두른대요.」 / 「다른 데를 베면 값을 깎을게요. 칼끝이 모자만 스쳐서 무너뜨리면 그 사람 체면만 구겨지죠. 그렇게 해 주시면 더 얹어 드릴게요.」
    - spread: 「바르톨로 그 작자가 장터에서 내 이름을 더럽혔소. 피 한 방울이면 족하오. 얼굴은 건드리지 마시오. 공격이 자꾸 막히면 크게 휘두른다 하오.」 / 「구경꾼 앞이니 솜씨도 보여 주시오. 피를 내기 전에 칼끝으로 세 군데를 스쳐 보이면 값을 더 쳐 드리리다.」
    - big: 「바르톨로가 제 모자를 값도 안 치르고 가져갔어요. 깃털만 잘라 주세요. 공격이 자꾸 막히면 성질을 못 이기고 크게 휘두른대요.」 / 「그 큰 칼질 뒤엔 한참 허우적댄대요. 그 빈틈을 아껴 두었다가 거기서 무너뜨려 주세요. 다른 데를 베면 값을 깎을게요. 그렇게 끝내 주시면 더 얹어 드릴게요.」
    - "다른 데를 베면 값을 깎을게요"는 벌만 말하는 꼴이라 R13b2 잣대(5415 — 해를 대면 스침 감점을 켬)에 안 걸린다. ③의 큰 칼질 말은 둘째 문단(귀띔 문장 밖)에 둔다.
  - 한마디 줄: hat · big은 `feather_cut.tres` 29~32행, spread는 `first_blood.tres` 26~29행을 그대로(정산의 한마디는 R13e가 손봄 — 시험 판은 정산을 안 거친다).
  - `tip_bonus`: 작업 ㄱ에서 10(D5의 기본), ㄴ에서 D5대로.
  - **봇 문을 못 넘으면**(R12b 5와 같은 꼴, 위임): 한 판이면 — ③은 상대를 07 굴리엘모(의뢰인 젊은 백작 레안드로, 첫 피 — `NO_COMMON_HINT`라 사연에 "크게 휘두" 금지, "큰 칼질"로) → 05 순으로, ②는 봇 손의 돌림을 [팔 · 아래 · 가운데]로 바꿔 한 번 더 잰 뒤 안 되면 상대를 07로. 바꾼 판은 T510 · T572 · T590을 다시 지나야 한다. **둘 이상**이면 바꾸지 않고 멈춰 메인이 사용자에게 알린다(그 종류를 판 R17에서 빼고 둘로 갈지). 가산 값 · 판정을 바꿔 맞추지 않는다.

- **D5 충실한 길의 시간 손해(E5)를 정함**(결정 5423).
  - **잼**: 가산이 있는 판마다 같은 판 · 같은 단 · 60판 · `-Early 0.2`로 아는 손(L_know)과 게으른 손(L_lazy — 대본 A의 손: 팔 스침 → 모자/손, 지정 부위가 몸통이면 B의 손)을 함께 재어 손해 Δ = L_know − L_lazy, 비 r = L_know / L_lazy.
  - **왜 자세 칸으로 비를 못 맞추나**: 비는 상대 데이터의 부위별 스침 칸에서 온다(바르톨로 팔 2 · 모자 1 — R13a-2 풀림). 판의 `opponent_posture_max`를 낮추면 두 손이 함께 짧아져 비는 그대로다. 스침 칸(상대 자원)을 바꾸면 그 상대의 모든 판이 바뀐다 — 범위 밖. 그래서 로드맵 E5의 "1.3배를 넘으면 자세 칸을 낮추거나 가산 값으로 치른다"를 이렇게 나눈다:
    - **값으로 치름**: r ≤ 1.3이면 `tip_bonus = ceili(tip_max × 0.4)`(팁 25 → 10), r > 1.3이면 `tip_bonus = ceili(tip_max / 2.0)`(덤 띠 1의 몫 — 상한, 팁 25 → 13).
    - **자세 칸은 지루함만 막는다**: L_know > 90초면 그 판의 `opponent_posture_max`를 한 칸씩 낮춰 다시 재어 90초 안으로(판정 · 머리 지키기 · 스침 칸은 그대로). 90은 원칙 1의 상한 180의 절반 — 하루 셋 가운데 한 판이 "느린 숙제"가 되지 않을 선. R13b의 `guild_hat` 83.7초가 그 아래.
  - **지금의 실측을 같은 표에**(보고서 · `commissions.md` — R13k가 판을 고를 때 씀): 클라라 `feather_cut` 1일차 39.1 → 69.3초(r 1.77 — 13), `guild_hat` 71.2 → 83.7초(1.18 — 10), `saffron_hand` 48.6 → 48.2초(0.99), `usurer_hand_s1_done` 41.5 → 45.1초(1.09), 팔 판 둘(`dance_shove_s1_done` · `lace_2`) 0, `veteran_2` 79.4 → 52.4초(0.66 — 충실한 길이 빠름: 다리 스침이 다리 효과로 빈틈을 늘리는 상대). 이 넷은 스침 감점 판이라 D3로 ①은 못 얹고 ② · ③만 R13k 후보 — 그때는 ②③의 아는 손으로 다시 잰다.
  - **R13b2-6(가운데 줄 찌르기가 팔에 닿음)**: ①은 몸통 판에 못 얹으므로(D3 — 대본 B가 저절로 지킴) 그 새는 것이 ①의 셈을 흐리지 않는다. 다만 메모대로 **먼저 잰다**: 봇 걸음 `r13dtorsoappeal`(`appeal_2` · 몸통 찌르는 손 · `-AddIntent only:2`)과 `r13dtorsospread`(같은 손 · `-AddIntent spread:3`) — 기대는 ① 받는 판 ≥ 50/60(대본 B처럼 몸통 손이 저절로 지킴 → D3 규칙의 실측 근거) · ② 받는 판 0(팔에 새도 두 부위뿐). 다르면 보고서에 까닭 줄을 적고 D3를 다시 본다(메인).
  - 봇 문(E2)의 "아는 손 평균 30~150초"는 그대로 문이고, 90초는 그 안의 데이터 손질 선이다.

- **D6 알리는 곳**(결정 5425 — 로드맵 E1).
  - 사연(5297): 길 · 더 준다는 말 둘 다 사연 글에서 읽혀야 한다 — T572에 줄(작업 6). 낱말: 공통 "더 줌"(`더 얹` · `더 드리` · `더 드릴` · `더 쳐 드` · `더 주겠` · `더 줄게`), ① 그 부위 낱말(`PART_WORDS`) + "만 스침"(`만 스치` · `만 스쳐`), ② "군데"(칸 값 3 → `세 군데` · `세 곳`, 4 → `네 군데` · `네 곳`) + "스침"(`스치` · `스쳐`), ③ "큰 칼질"(`크게 휘두` · `큰 칼질` · `크게 내리` — 귀띔 문장 밖이어야 함). R13m이 볼 "② 사연에 수가 읽히게"도 이 줄이 맡는다.
  - 카운터 · 카드 · 결투 화면 조건 글: `describe()` 한 줄(로드맵 E1의 기본 "둔다" — 판 R17 ②가 물음, 지우면 `Commission.describe()`의 두 줄만 뺀다). 게이지 · 조준 덧말은 없다.
  - 결과판 끝 한 줄(`result_line`)과 정산 팁 줄 괄호 "뜻대로 +N". 정산의 한마디는 R13e — 이 계획은 결과 사전에 `intent_state` · `intent_tip`만 둔다.

## 작업 0에서 볼 것 (메인)

1. 바탕: `git -C C:\godot\bravi-r02b log -1 --format=%h R13d-faithful-bonus`가 3d119d2(또는 그 위의 계획 커밋)인지.
2. 번호: 두 나무(`C:\godot\bravi-r02b` · `C:\godot\bravi-096e2`)의 `docs` · `tests` · `scripts`를 `\b542[0-9]\b` · `\bT589\b|\bT59[0-9]\b`로 Grep(2026-12-21 이 나무: 결정 번호로 쓰인 줄 0 — `HANDOFF_BOARDS.md` 768행 · `081-midpoint-check.md` 52행 · 걷기 골든의 숫자는 결정 번호가 아님). 이 계획은 결정 **5420~5425** · **T589 · T590 · T591**을 쓴다(T592는 안 씀 — R13e가 받을 수 있다). 다른 덧계획이 먼저 썼으면 다음 빈 번호로 이 파일과 지시문을 바꾼다.
3. 새 이름 0줄 Grep(두 나무, `docs/` 밖): `CommissionIntent` · `commission_intent` · `intent_tests` · `r13d_intent` · `intent_line` · `intent_tip` · `intent_state` · `big_finish` · `BigFinish` · `add_intent` · `AddIntent` · `"spread"`(`tests/duel_stats.gd` · `duel_bots.gd`) · UI 장 이름 `settle-intent` · `duel-intent-result` · 봇 걸음 이름 `r13d*`(`verify.ps1`).
4. 사연 셋(D4)의 문단 글자 수 · 전체 글자 수를 세어 적는다(어림: hat 78 · 71, spread 74 · 57, big 70 · 88). 110을 넘는 문단이 없음을 적는다. D6의 낱말 묶음을 손으로 맞춰 본다(귀띔 문장 밖에 있는지).
5. 스토리 나무 견줌(읽기만): `git -C C:\godot\bravi-096e2 log --oneline -3 -- scripts/commission/commission.gd scripts/economy/day_state.gd scripts/economy/settlement.gd scripts/duel/result_panel.gd tests/story_words_tests.gd tests/score_script_tests.gd tests/twin_scripts.gd tests/duel_stats.gd tests/duel_bots.gd tests/run_duel_stats.ps1 tests/verify.ps1 tests/ui_shots.gd tests/run_tests.gd tests/impact.psd1` — 그쪽이 갈림점 뒤로 고친 파일을 보고서 "합칠 때"에 한 줄(이쪽은 칸 · 블록 더하기라 줄 단위로 합침).

## 작업 목록

구현은 implementer(Sonnet) 네 번: **ㄱ1**(틀 — 새 클래스와 칸만) → 메인 가져오기 → **ㄱ2**(판정 · 돈 · 화면 · 시험 판 · 테스트) · **ㄱ3**(봇 도구 · UI 장)은 한 지시문으로 차례로 또는 두 번 → 메인 확인 ①~③ → **ㄴ**(잰 값). 30KB 넘는 파일은 `day_state.gd`(지정 범위 795~864행 · 786~791행만) — 나머지는 아래 줄 범위만 읽는다. 판정 · 경제 코드가 바뀌어 check가 전부를 고르므로 ㄱ2 · ㄱ3을 다 한 뒤 check를 한 번 돌린다.

| # | 대상 | 할 일 | 완료 확인 |
|---|---|---|---|
| 1 (ㄱ1) | 새 `scripts/commission/commission_intent.gd` | D1 · D2의 클래스 — 칸 넷 · `judge` · `kept` · `describe` · `result_line`. ③의 걷기는 `signature_finish_condition.gd` 22~74행을 옮기고 분류만 `is_big`(버릇 포함)으로. 주석은 까닭만(결정 번호 5420 · 5421 · 5380) | 가져오기 OK(아래) |
| 2 (ㄱ1) | `scripts/commission/commission.gd` | 49행 아래 `@export var intent: CommissionIntent`(주석 한 줄), `describe()`(60~68행) 끝 · `describe_compact()`(72~84행)의 덧조건 둘 이상 갈래 끝에 `intent.describe()`, 새 `intent_line(record) -> String`(칸이 비면 "") | 가져오기 OK |
| — | 메인 | `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-r02b\tests\check.ps1 -Turn rules -Base HEAD -Head HEAD -Tests commission_tests -Budget 450` | `CHECK: OK`(새 `class_name`이 가져와짐) |
| 3 (ㄱ2) | `scripts/economy/day_state.gd` | 786~791행 뒤에 `intent_tip_gain()`(D1), `finish_duel`의 822행(덤 블록 끝) 뒤 · 823행(평판) 앞에 가산 블록(D1 — 칸이 빈 판은 열쇠 0). 다른 줄 0 | T589 ③ PASS, T556 · T561 · T575 PASS(덤 그대로) |
| 4 (ㄱ2) | `scripts/economy/settlement.gd` · `scripts/duel/result_panel.gd` | 161~163행 곁에 "뜻대로 +%d"(`intent_tip > 0`), `result_panel.gd` 70행 뒤에 `intent_line` 한 줄(비면 안 더함) | T591 PASS |
| 5 (ㄱ2) | 새 `data/trials/r13d_intent_hat.tres` · `r13d_intent_spread.tres` · `r13d_intent_big.tres` | D4의 표 · 사연 · 한마디, `[sub_resource]` 조건 하나 + `CommissionIntent` 하나(`tip_bonus = 10`). 꼴은 `r12b_sig_baker.tres`(덧조건 칸 빼고) | T510 · T511 · T572 · T590 PASS |
| 6 (ㄱ2) | `tests/story_words_tests.gd` | ① 상수 D6의 낱말 묶음(`INTENT_*` · `BONUS_WORDS`) ② `_intent_groups(intent) -> Array`(`_cond_groups` 꼴, 종류가 표에 없으면 빈 묶음으로 실패) ③ `_missing`(213~214행 뒤)에 `if c.intent != null:` 그 묶음 ④ 반증(④ 블록 끝): (f) `r13d_intent_hat`에서 "더 얹" 문장을 뺀 글이 "더 줌"으로 걸림, (g) `r13d_intent_big`에서 "큰 칼질" 문장을 뺀 글이 "큰 칼질"로 걸림 | T572 PASS(빠진 판 수 그대로 + 시험 셋 0) |
| 7 (ㄱ2) | `tests/score_script_tests.gd` | ① `_tell`(652행)에 `big := false` 인자(→ `atk.is_big`), `_habit_big_tell(t)`(버릇 · `is_big` 공격) ② `_row_i(..., kept: bool)`(row에 `"intent"`) · `t490`의 루프에 `row.has("intent")`면 `commission.intent.kept(record) == row["intent"]` 단언 ③ 줄 여덟(시험 판 셋, 모두 `win`): hat "모자만 스침"(모자 스침 셋 → 모자 유효타, 100, 지킴) · "팔 스침"(팔 셋 → 모자, 100, 못 지킴) · "반반"(모자 둘 · 팔 둘 → 모자, 100, 못 지킴) / spread "세 곳"(팔 · 다리 · 손 스침 → 몸통 유효타, 100, 지킴) · "팔만"(팔 셋 → 몸통, 100, 못 지킴) / big "큰 칼질 뒤"(큰 예비 동작 → 마지막 타격 · 회수 → 창 안 스침 무너뜨림 → 모자, 100, 지킴) · "보통 칼질 뒤"(100, 못 지킴) · "버릇의 큰 칼질 뒤"(100, 지킴) ④ `ROW_COUNT` 207 → **215**. `KIND_COUNT` 13 그대로 | T490 PASS |
| 8 (ㄱ2) | `tests/twin_scripts.gd` · `tests/twin_alarm_tests.gd` | `perfect(conditions, modifiers, events, intent: Resource = null)` — intent가 있으면 100이고 `kept`여야 만점(E4 "가산이 있는 판은 가산까지"). `twin_alarm_tests.gd`의 `perfect` 부름(128 · 130행 등 — Grep)에 `commission.intent`를 넘김 | T582 그대로 32 · 27, T586 · T587 PASS |
| 9 (ㄱ2) | 새 `tests/intent_tests.gd` | **T589 틀**(이름 "가산 틀: 칸이 비면 그대로 · 종류 셋의 판정 · 돈 · 5380 견줌"): ① 판정 — 대본 기록으로 종류마다 지킴/못 지킴과 경계(① 반반 · 스침 0 · 런지 스침이 셈에 듦 ② 모자 · 머리도 한 곳 ③ 스침이 창을 닫음 · 런지 무너짐은 밖 · 버릇의 큰 칼질은 안) · 문(시간 초과 · 진 판이면 늘 못 지킴, 결과 줄 빔) ② 칸이 빔 — `data/commissions` 트리의 `intent`가 모두 null(R13d — R13k가 바꿈), 칸을 지운 시험 판 사본의 `DayState` 결과 사전에 `intent_*` 열쇠 0 · `describe()` · 결과판 줄이 옛 글과 같음 ③ 돈 — 메모리의 `DayState`로 hat 판: 지킴 100 → 팁 = `boosted_tip_max(25 + bonus)` · `intent_tip` = 그 차 · 소지금, 못 지킴 100 → 팁 25 · 열쇠 "missed", 지킴 75 → `payout(75, 45, 25 + bonus)`의 팁, 지킴 70 → 팁 0 · "none", 흥정 받아 줌 지킴 90 · 거절 지킴 100, 업그레이드 팁 덧붙임 +10%에서 `intent_tip`이 덧붙임 든 차, 평판 · `success`가 칸 없는 사본과 같음 ④ `with_extra_order()` 사본이 칸을 그대로 지님 ⑤ **5380 견줌**: 같은 기록에서 큰/장기 표지만 바꿔 ③의 `judge.finish`와 `SignatureFinishCondition.judge.finish`가 같음(대본 다섯 — 장기 안 · 기본 · 버릇 · 런지 · 스침으로 닫힘). **T590 데이터 규칙**(두 트리, D3 전부 + INFO 줄 판마다 종류 · 값 · 1단 큰 칼질 몫) — 반증 셋(덧조건을 얹은 사본 · 값 14 · ①을 스침 감점 판에)이 걸림. **T591 화면**: 결과판에 hat 판 지킴 기록 → 줄 "뜻대로 — 스침 …", 칸 없는 사본 → 줄 수 그대로, 정산 화면 `Tip` 행 글에 "뜻대로 +N", 못 지킴이면 없음, 시험 셋의 `condition_lines` ≤ `COND_LINES` | T589 · T590 · T591 PASS |
| 10 (ㄱ2) | `tests/run_tests.gd` · `tests/impact.psd1` | `TEST_FILES`에 `res://tests/intent_tests.gd`, `TestChunks` D에 `intent_tests`, Rules의 `commissions`(38행) · `trials`(39행) 두 줄의 `Tests`에만 `intent_tests`(tech 1회차 권고 — 33행은 `FullFast` 목록이라 `Tests` 칸이 없고 경제 코드는 저절로 전부를 고른다, Rules에 새 줄을 만들지 않는다), `trials`의 `Ui`에 `'settle-intent', 'duel-intent-result'` | `check.ps1`이 새 파일을 고름 |
| 11 (ㄱ3) | `tests/duel_stats.gd` · `tests/duel_bots.gd` · `tests/run_duel_stats.ps1` | ① `-Counter spread`: 받아치기마다 [칼 든 팔 중단 · 가운데 아랫줄 · 칼 쪽 윗줄]을 돌림 ② `-BigFinish`: `cfg.big_finish` — `_sig_now`를 `is_big`(버릇 포함)으로 셈하는 갈래, 나머지는 `-SigFinish`와 같은 문(`_spares_topple`), 줄 꼬리 ",bigfinish" ③ `-AddIntent only:<부위>|spread:<n>|big`: 의뢰 사본에 `CommissionIntent`를 얹음(`-AddClose` 꼴 — 로드한 자원 안 고침) ④ 의뢰에 칸이 있으면(얹은 것 포함) 걸음마다 `intent,` 줄 하나 — `intent,<꼬리표>,kind=..,runs=..,kept=..,kept_tip=..(충족도 > 70),mean_kept=..,mean_all=..`. 주지 않으면 모든 줄이 옛 그대로(ps1 머리 주석에 한 줄씩) | `-DryRun` OK, 옛 걸음 줄 그대로 |
| 12 (ㄱ3) | `tests/verify.ps1` | 걸음 여덟(아래) — 이름 표(121행 줄 끝, `r13b2lace2` 뒤) · 인자 표(547행 뒤, 주석 한 줄 `# Plan R13d decision 5423 · 5424: intent trials (knowing / lazy hands) and the torso check of R13b2-6; not in the -Stats list.`) · 출력 줄(658행 뒤에 같은 꼴, `'^(stat|score|parts|intent),'`) | `-DryRun` OK |
| 13 (ㄱ3) | `tests/ui_shots.gd` | 장 둘을 목록 끝에: `settle-intent`(메모리 `DayState`에 hat 판, 지킴 100 기록으로 `finish_duel` → 정산 화면 — `settle-extra` 꼴) · `duel-intent-result`(hat 판 결투 → 결과판에 "뜻대로" 줄 — R12b `duel-sig-out` 꼴로 기록을 넣고 `show_result`) | UI 장 PNG 둘이 섬 |
| 14 (ㄴ) | 시험 판 셋 · `tests/intent_tests.gd`의 값 표 | 확인 ③의 봇 표로 D5: 판마다 `tip_bonus`(10 또는 13), L_know > 90이면 `opponent_posture_max`(+ T490 · T589 값 줄). D4의 "못 넘으면"은 메인이 고른 뒤 그 판만. 다른 줄 0 | 확인 ④ |

### 봇 걸음 (작업 12 — 모두 `-Opening 3 -Nine -Runs 60 -Early 0.2`, `-Tier` 없음 = 1단 — R12b 시험 판 걸음과 같은 셈)

| 이름 | 의뢰 | 다른 인자 | 문 |
|---|---|---|---|
| `r13dhat` | `res://data/trials/r13d_intent_hat.tres` | `-Counter hand -Finisher top`(모자만 스침) | `intent` kept_tip ≥ 30 · 평균 30~150초 |
| `r13dhatlazy` | 같음 | `-Counter arm -Finisher top`(대본 A의 손) | kept ≤ 10 · 평균 = L_lazy |
| `r13dspread` | `res://data/trials/r13d_intent_spread.tres` | `-Counter spread` | kept_tip ≥ 30 · 30~150초 · `parts` 줄로 세 곳이 닿나 |
| `r13dspreadlazy` | 같음 | `-Counter arm` | kept ≤ 10 |
| `r13dbig` | `res://data/trials/r13d_intent_big.tres` | `-Counter arm -Finisher top -BigFinish -FinishReact 0.25` | kept_tip ≥ 30 · 30~150초 |
| `r13dbiglazy` | 같음 | `-Counter arm -Finisher top` | kept ≤ 10 |
| `r13dtorsoappeal` | `res://data/commissions/chains/appeal_2.tres` | `-Tier 2 -Counter thrust -AddIntent only:2` | 문 없음 — kept ≥ 50 기대(D5 끝) |
| `r13dtorsospread` | 같음 | `-Tier 2 -Counter thrust -AddIntent spread:3` | 문 없음 — kept 0 기대 |

## 확인 (메인 — 모두 `C:\godot\bravi-r02b`에서 전경, `PARTIAL`이면 같은 명령을 다시)

| # | 명령 | 기대 요약 |
|---|---|---|
| ① | ㄱ2 · ㄱ3 뒤 `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-r02b\tests\check.ps1 -Turn rules -Budget 450` | `CHECK: OK`(판정 · 경제 코드가 바뀌어 전부를 고른다) — T589 · T590 · T591 · T490(215줄) · T510 · T511 · T556 · T561 · T572 · T575 · T582(32 · 27) · T586 · T587 PASS, 이벤트 골든 · `storygold` · `storygold100` SAME, UI는 **`select` 하나만 다름**(시험 줄 셋 — 쪽 글)이 기대 · 새 장 둘은 NEW. 다른 장이 다르면 FAIL로 본다 |
| ② | `… check.ps1 -Turn rules -Base HEAD -Head HEAD -Ui settle-intent,duel-intent-result,select -Shots C:\godot\.bravi-r13d-shots -Budget 450` | PNG 셋. 새 sonnet 에이전트에게 경로와 볼 것("정산 팁 줄의 괄호 '뜻대로 +N'이 잘리지 않음 · 결과판 끝 줄이 패널 안 · 연습 의뢰 줄에 클라라 둘 · 에밀리오 하나가 섬")을 주고 판정 줄만 받는다 |
| ③ | `… check.ps1 -Turn rules -Base HEAD -Head HEAD -Bots r13dhat,r13dhatlazy,r13dspread,r13dspreadlazy,r13dbig,r13dbiglazy,r13dtorsoappeal,r13dtorsospread -Budget 450` | 걸음마다 OK, `intent,` · `score,` · `parts,` · `stat,` 줄로 봇 문(위 표)과 D5의 L_know · L_lazy · r. 못 넘는 판은 D4 "못 넘으면" |
| ④ | ㄴ 뒤 `… check.ps1 -Turn rules -Budget 450` (값만 바뀌었으면 고른 시험만) | `CHECK: OK` — T589 · T590(값 규칙) · T490 PASS |
| ⑤ | 문서 커밋 앞 `… check.ps1 -Turn rules -Full -Budget 450` | `CHECK: OK`(다음 덧계획의 바탕 키) |

- 로그 · 찍기 폴더는 나무 밖. 커밋은 계획 · 코드/데이터(ㄱ과 ㄴ을 한 커밋으로 둬도 됨 — check를 적게) · 문서로 나눈다. `-Long`은 안 돈다(날 목록 · 진짜 판 0줄 — 걷기 골든은 ①의 `storygold*`가 본다).
- 문서 커밋(메인): `docs/DECISIONS.md` 5420~5425, `docs/rules/commissions.md`에 "뜻대로(가산)" 절(틀 · 돈 · 종류 셋 · D3 데이터 규칙 · D5 값 규칙과 실측 표 · 시험 판 셋 · 말 규칙 D6 · 봇 문), `docs/BACKLOG.md`의 R13a-2 · R13b-2 · R13b2-4 · R13b2-6 거둠(취소선 + 한 줄 결과), `docs/PROGRESS.md`, 보고서 `docs/reports/R13d-faithful-bonus.md`(봇 표 · D5 표 · 합칠 때 · 판 R17에 넘길 것), HANDOFF(다음은 R13e).

## 완료 기준

1. 칸이 빈 판은 같음: 이벤트 골든 · `storygold*` SAME, UI는 `select`만 다름, `data/commissions`의 `intent` 0개(T589 ②).
2. 시험 판 셋이 연습 화면에 서고 T510 · T572 · T590 PASS, 결과판 · 정산 화면의 줄이 장 둘에서 보임(확인 ②).
3. 봇 문: 시험 판마다 게으른 손 kept ≤ 10/60 · 아는 손 kept_tip ≥ 30/60 · 아는 손 평균 30~150초(또는 D4 "못 넘으면"대로 바꾼 판이 문을 넘음).
4. 돈 표: 모든 칸 있는 판의 `tip_bonus` ≤ `ceili(tip_max / 2.0)`이고 D5의 규칙대로(T590) — 보고서에 시험 판 셋의 r · 값 · 판 하나의 정산(지킴 100 / 못 지킴 100)을 나란히.
5. D5 실측 표(이 계획의 셋 + R13a · R13b · R13b2의 일곱)와 `r13dtorso*`의 두 줄이 보고서에.
6. T490(215줄) · T582(32 · 27) PASS, `-Full` OK.

## 위험

- **W1 ③의 게으른 손이 운으로 받음**: 바르톨로는 1단에도 큰 칼질이 둘(세 번 잇기 · 버릇)이고 막기를 쥔 손은 버릇을 자주 부른다 — 게으른 손이 > 10/60일 공산이 있다. D4 "못 넘으면"(07 → 05)이 길. 감점 · 값을 바꿔 맞추지 않는다.
- **W2 ②의 손이 세 곳에 못 닿음**: 바르톨로의 아랫줄 · 칼 쪽 윗줄이 빈틈마다 열리는지 잰 적이 없다(R13b2 W2와 같은 물음) — `parts` 줄이 본다. 안 되면 돌림을 [팔 · 아래 · 가운데]로(D4).
- **W3 카드 조건 줄 3줄 한도**: 지정 부위(스침 안 봄)의 조건 글이 두 줄이라 가산 한 줄이 들면 꼭 3줄이다. 넘으면 `describe()` 글을 줄인다(메인이 지시문에) — 판 셋 중 둘이 같은 꼴이라 T510 ⑤가 바로 문다.
- **W4 ③ 걷기의 복사**: 5380의 걷기를 옮겨 쓴 것이 나중에 갈라질 수 있다 — T589 ⑤가 같은 기록으로 두 판정을 견준다. 5380 파일을 고치지 않는 것은 칸 없는 판을 건드리지 않기 위함(일부러).
- **W5 결과판의 "뜻대로"와 정산의 괄호가 어긋나는 판**: 지켰는데 다른 곳 유효타로 70 이하 — 정산에 괄호가 없다. 드묾 · 시험 판은 정산을 안 거침. R13e의 한마디가 "뜻대로였는데…"를 말할 자리(`intent_state` "none").
- **W6 합칠 때**: `commission.gd` · `day_state.gd` · `settlement.gd` · 테스트 표는 스토리 나무에도 있다(작업 0 ⑤). 칸 · 블록 더하기라 줄 단위로 합친다.

## 사용자 결정 필요

- **없음.** 종류 셋 · 값 규칙 · 시험 판의 꼴은 로드맵 E1 · E2 · E5와 메인 위임 안에서 정했다. 판 R17(가산 셋을 둘로 · 카운터 조건 줄을 둘지)은 R13f 뒤에 연다(로드맵 7절 — 대신 고르지 않는다).
- 결정 번호 초안: 5420 틀 · 돈의 길(D1) / 5421 종류 셋의 판정(D2) / 5422 데이터 규칙 · 한 판에 새 것 하나(D3) / 5423 시간 손해와 값의 규칙(D5) / 5424 시험 판 셋 · 봇 문 · 못 넘으면(D4) / 5425 알리는 곳(D6).
- 다음 단계로 넘어가는 결정은 없다.

## 스토리 갈래에게 (알림 — 이 계획은 스토리 나무를 고치지 않는다)

- 새 칸 `Commission.intent`(`CommissionIntent` — ① 그 부위로만 · ② 고루 · ③ 큰 칼질 뒤)는 비면 아무것도 안 바뀐다. 2막 판에 얹으려면 D3(덧조건 · 덤 · 짝 0, 대본 A · B로 못 받음, 값 ≤ 팁 상한의 절반 올림) · D5(값 규칙) · D6(T572 낱말)을 지키고 봇 두 손(60판씩)을 잰다. 이 나무의 T589 ②는 "진짜 판 0개"라 R13k가 풀기 전에 그쪽이 얹으면 실패한다 — R13k 뒤에.
- 합칠 때 `story_words_tests.gd`(낱말 상수 · `_missing` 한 줄) · `score_script_tests.gd`(`ROW_COUNT` — 행 수의 합으로) · `twin_scripts.gd`(인자 하나)를 줄 단위로.

## 다음 덧계획에 넘기는 것

- R13e: 결과 사전의 `intent_state`("done" · "missed" · "none") · `intent_tip`을 순간 열쇠로 쓴다(W5의 "none" 포함). 시험 판 셋의 한마디는 지금 진짜 판 것을 빌렸다.
- R13f: T590에 "첫 닿음 칸이 있는 판에는 가산 0"(로드맵 E3 · W6) 한 줄.
- R13k: T589 ②를 "표의 판만"으로 · D5 규칙으로 판마다 값 · 같은 날 같은 종류 금지(W1) · `twin_scripts.perfect`가 이미 가산을 셈 · ①은 대본 A · B가 저절로 지키는 부위(팔 · 몸통)에 못 얹음(T590).
- 판 R17의 물음 ①의 견줌: hat · big은 의뢰 · 상대 · 손님이 같고 뜻만 다르다(D4) — 물음 글에 그대로 쓸 수 있다. ③은 "버릇의 큰 칼질"이라고 짚어 R12b 시험 판(`r12b_sig_*`)과 견주지 않게 한다(design 1회차 권고).
- R13k(design 1회차 권고): 장기와 큰 칼질이 같은 공격에 걸리는 상대(바르톨로 1단 `pattern_chain_three`)에게는 "장기 뒤에 끝내기" 덧조건 판과 가산 ③ 판을 가까운 날에 나란히 두지 않는다 — T줄이나 고름 표에.
- 확인 ②의 `-Ui …,select`는 이름에 `select`가 든 장을 다 고른다 — 눈 판정에는 `select` 장 하나만 넘긴다(tech 1회차 권고).
