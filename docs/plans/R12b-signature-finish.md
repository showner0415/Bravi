# 계획 R12b: 새 덧조건 "장기 뒤에 끝내기"의 틀 + 연습의 시험 판 셋

- 계획 번호: R12b (다섯째 묶음의 둘째 덧계획) · 버전: v2 · 2026-12-15
- v2(검토 1회차 design REVISE D1 · tech REVISE T1 · T2 — 셋 다 받음):
  - D1 — 작업 5 dive 사연 둘째 문단 · 해냄 한마디에서 "제 색"을 빼고 "자홍빛(장기) / 노란빛(성나서)"의 대비로(03 `attack_dive` `pose_color` (1, 0.45, 0.8) · `attack_angry_dive` (1, 0.9, 0.25) 확인), 작업 4 T581에 색 낱말 · 두 색이 다름 · "제 색" 0의 확인, 위험 W4.
  - T1 — 결정 5380의 "창을 일찍 닫는 일"에서 `SHOVE` 줄을 뺌(스침 · `spiked` 둘만), 작업 4 T577 ①의 SHOVE 경우를 "SHOVE 뒤에도 `recovery_end` 안의 스침 무너뜨림은 안"으로.
  - T2 — 작업 0에 의뢰 줄 글의 번호 셈, 작업 5 · 8 · 완료 기준 1 · C2 ① ③에 "`select`는 diff — 쪽 글 1/29 → 1/30만, 그 밖의 장이 diff면 멈춤", 판 R16의 켜는 길을 번호(작업 0이 셈) + 사연 첫마디로 찾게.
  - 권고 둘 — 작업 1 `explain`의 밖 줄에 장기 이름("… — %s 뒤였어야 — -%d"), 작업 7 런지 자리의 `_spares_topple`은 `_sig_now`를 보지 않음.
- 개발 단계: CLAUDE.md 9장의 단계 밖 갈래(규칙 갈래 R — 퀘스트 다양화). 어느 단계로도 넘어가지 않는다.
- 작업 나무: `C:\godot\bravi-r02b`, 가지 `R12b-signature-finish`(`R12a-tidy` 712b90d 위). 이 파일의 경로는 모두 이 나무 기준(`C:\godot\bravi`가 아니다).
- 근거:
  - 로드맵 `docs/plans/R12-fifth-bundle-roadmap.md` v1 — 5절 E2 ①~⑦ · E4 · E5 · E6, 6절 R12b 줄과 "검토 1회차의 권고" 줄(tech (a)(b)(c) · design 비교 길 · 판 R16 ①), 7절 판 R16, 8절 번호(결정 5377~ — R12a가 5377~5379를 씀, 테스트 T577~T600).
  - 범위 답 5373~5375(사용자 2026-12-15): S1 가 — 새 덧조건, **먼저 연습의 시험 판으로**(진짜 판은 R12c) · 덤은 판 R15 뒤 · 판 R15 앞에서 멈춤.
  - 사용자 방향 5298(상대의 패턴에 따라 같은 의뢰도 다르게) · 5297(사연만으로 조건을 전부 — T572) · 5296(날이 갈수록 어렵게 — 시험 판은 일정 밖이라 안 걸림).
  - tech 검토가 코드로 확인한 전제(다시 확인 안 함): `TELL_START`는 `duel_core.gd` 486~501행에서 뿌리에만 나고 `attack`(= `brain.current_attack`, 변주를 고르면 변주 자원 — `opponent_brain.gd` 112~115행) · `is_habit`을 싣는다. `STAGGER_START`는 `duel_core.gd` 758행 한 곳, 언제나 플레이어 `ATTACK`(스침) 판정 바로 뒤. 유효타는 STAGGER에서만(722행). 받아넘김 · 엉킴 · 밀치기 · 선입력은 무너짐을 직접 내지 않는다. → **판정 · 뇌 0줄, 새 이벤트 · 새 기록 키 0.**

## 목표와 범위

**확인할 결과**

1. 새 덧조건 `SignatureFinishCondition`이 "판을 끝낸 유효타가 든 무너짐이 그 상대의 장기 패턴 안에서 시작됐는가"를 기록만으로 가르고, 밖이면 한 번 -30을 깎는다. 대본 줄이 안 · 밖의 경계 여섯(장기 빈틈 · 기본 검술 · 버릇 반응 · 받아넘김 · 대기 중 런지 · 맞받아 찌르기)을 다 짚는다.
2. **덧조건이 빈 판은 한 줄도 다르게 돌지 않는다** — 채점 · 이벤트 골든 · 걷기 골든 · 봇 통계 · UI 바탕이 글자까지 같다(갈래의 관례 E1).
3. 연습 화면에 시험 판 셋(같은 주문 · 상대 07 굴리엘모 · 03 로렌초 · 08 코르넬리아)이 서고, 같은 상대를 **덧조건 없는 첫 피**로도 바로 이어 할 수 있다(design 권고 — 아래 결정 5386: 상대 줄의 자유 결투가 그 길).
4. 봇 문(E2 ⑥): 상대마다 모르는 손 감점 판 ≥ 30/60, 아는 손 100점 ≥ 30/60 · 평균 30~150초.
5. 판 R16의 글(꼭 볼 판 · 물음 넷 · 켜는 길)이 선다(메인이 `docs/HANDOFF_BOARDS.md`에 — 초안은 아래 "판 R16").

**범위 밖**: 진짜 판에 얹기(R12c), 덤의 종류로 쓰기(R12e — `extra_order_tests.gd`의 `_penalty_value` · `KIND_WORDS`도 그때), 게이지 판과의 짝(`meter_mod_tests.gd` `PAIRS`에 열을 더하지 않음 — E2 ②), 장기 빈도 칸(R12b2 — 조건부), 새 표지 · 새 그림 · 새 소리.

## 작업 0에서 미리 센 것

2026-12-15 이 나무에서 Grep · 읽기. 작업 0이 다시 본다.

**시험 판이 쓰는 단 = 1단.** 연습 화면에서 의뢰를 시작하면 `commission_select.gd` `_start`(854~859행)가 의뢰만 넘기고, `duel_scene.gd` `start_duel`(125~137행)은 `style_tier < 0` · 하루 모드가 아니면 `at_tier`/`for_day`를 부르지 않는다 → 상대 자원의 `attacks`(1단) 그대로. 그래서 시험 판의 데이터 규칙은 1단만 본다(진짜 판은 날의 단 — 결정 5385).

**세 상대의 1단 장기**(`OpponentData.attacks`, 가방 `attack_bag_sets = 1` — 카드 = 반올림한 무게. 회수는 뇌가 **뿌리(= 고른 변주)의 `recovery_time`**을 쓴다 — `opponent_brain.gd` 177~185행):

| 상대 | 1단 목록(무게 · 회수) | 장기 뿌리(변주) | 장기 카드 몫 | 회수 있는 길 가운데 장기 몫(모르는 손의 어림) | 손 |
|---|---|---|---|---|---|
| 07 굴리엘모(`opponent_07.tres` 526행) | 찌르기 3 · 0 / 왼 베기 1 · 0.55 / 오른 베기 1 · 0.55 / **치고 빠지기 `root_t1` 2 · 1.3**(변주 `r_rev` 1.3, 둘 다 `signature`) / 큰 베기 2 · 1.6 | 길 둘, 빈틈 1.3(받아넘김 +0.85) · `withdraw` | 2/9 = **0.22** | 2/6 = 0.33 | 치고 물러나는 한 칸을 W로 따라붙어야 빈틈에 닿는다 |
| 03 로렌초(`opponent_03.tres` 594행) | 찌르기 3 · 0 / 왼 · 오른 베기 1 · 0.55 / 큰 베기 1 · 1.6 / **뛰어드는 찌르기 `attack_dive` 3 · 1.6**(변주 없음) | 길 하나, 빈틈 1.6 | 3/9 = **0.33** | 3/6 = 0.50 | 뛰어들기를 막거나 물러선 뒤 긴 회수를 기다림. 버릇 "성난 뛰어들기"(기본 색, `signature` 없음)와 헷갈리게 생김 — W4의 시험대 |
| 08 코르넬리아(`opponent_08.tres` 667행) | 찌르기 3 · 0 / 왼 · 오른 베기 1 · 0.55 / 큰 베기 2 · 1.6 / **송곳 가림 `root_t1` 2 · 1.0**(변주 `p_b` · `p_c` 1.0, 셋 다 `signature`, 2타) | 길 셋, 빈틈 1.0 · 가린 줄 | 2/9 = **0.22** | 2/6 = 0.33 | 막은 뒤 송곳이 가린 세로줄을 피해 반격 |

- 버릇 반응(07 밀치기 · 03 성난 뛰어들기 · 08 검사필 빗금)은 셋 다 `signature`가 없고, 있어도 `is_habit`이 가른다.
- 세 상대 모두 자세 9 · 무너짐 놓치면 4칸 되찾음(`stagger_recover_posture = 4`) · `opening_chance = 0.8`.
- **어림**: 아는 손은 스침을 어디서든 넣다가 마지막 칸만 장기에 맞춘다 — 장기는 대기 · 예비 · 회수 한 바퀴(3초 안팎)마다 2/9~3/9로 나오고 빈틈은 0.8로 열리니, 마지막 칸에서 장기의 빈틈까지 평균 15~25초가 더 든다. 평균 판 길이 60~100초 어림(문 30~150초 안). 모르는 손은 회수 있는 길에서 고루 무너뜨리니 감점 판 몫이 1 − (위 표 다섯째 칸) — **07 · 08 약 2/3(문 안), 03 약 1/2(문 경계 — 위험 W1)**.
- 비교 길(design 권고): 세 상대는 모두 연습 화면의 **상대 줄**에 있다(`commission_select.gd` `load_trials()` 869행 — `close_avoid_tests.gd` 439행 · `eighth_opponent_tests.gd` 503행이 07 · 08을 거기서 찾는다). 상대 줄의 판은 의뢰가 없는 자유 결투이고 **유효타 한 번에 끝난다**(`duel_core.gd` 760~762행) — 덧조건 없는 첫 피와 같은 싸움(같은 자원 · 1단 · 자세 기본값). 시험 판이 자세 칸을 비워 두면(0) 두 길의 상대가 글자까지 같다.
- 이미 있는 시험 판(같은 상대): 07 — `r08d_baker_shove`(끌어내기) · `r09d_avoid_shove`(첫 피 + 버릇 피하기), 03 — `r08a_no_retreat`(첫 피 + 물러섬 금지) · `r10a_seq_close` · `r10b_hold_no_thrust`, 08 — 없음. 덧조건 없는 첫 피는 셋 다 없다 → 자유 결투로 잇는다(사본 셋을 만들지 않음 — 결정 5386).
- 기존 덧조건의 결투 화면 길: 덧조건은 코어에 안 넘어가서(`commission.gd` 22행) 상대 곁 귀띔(`stagger_hint` — `opponent_view.gd` 588행은 `core.conditions`만 돈다)에는 못 쓴다. 덧조건이 쓰는 화면 자리는 조준 덧말 `DuelHud.modifier_warning`(`duel_hud.gd` 663~675행 — `warning_now(direction, distance)`만 부른다, 기록을 안 받음)과 기록 줄의 `breach_note`(앞에 "금지 어김:"이 붙는다 — 696~699행, 이 덧조건에 안 맞음) · 시간 줄의 `clock_mark`. 조준 덧말은 `refresh`의 761~771행이 줄을 바꿔 붙인다. → 새 갈고리 하나(결정 5383).
- 카운터 · 카드 · 결과판의 글은 `Commission.describe()` · `describe_compact()` · `explain()`(`commission.gd` 60~114행)이 덧조건마다 `describe` · `short_describe` · `explain`을 부른다 — 클래스만 채우면 선다.
- 지킴 표에서 새 클래스가 걸릴 자리:
  - `tests/score_script_tests.gd` — `ROW_COUNT := 185`(18행) · `KIND_COUNT := 12`(19행) · `_kind`(641행~, 표에 없으면 빈 열쇠) · `_tell`(596행 — `signature` 인자 없음).
  - `tests/story_words_tests.gd` T572 — `_cond_groups(cond)`(105~162행)는 표에 없는 클래스를 "표에 줄이 없음"으로 실패시킨다(161행). 상대를 안 받는다.
  - `tests/pool_mod_tests.gd` `_mod_class`(75행~ — R12a가 바꾼 몸, 진짜 판 트리만 봄) · `tests/meter_mod_tests.gd` `mod_key`(93~101행 — `PAIRS`에 없는 열쇠는 짝 실패).
  - T523(`overlay_tests.gd` 67~68행) · T526(`swap_tests.gd` 105행)의 "표에 없는데" — **`data/commissions`만 본다** → 시험 판은 안 걸림(R12c 몫).
  - T510(`modifier_tests.gd` 283행~): 시험 판의 의뢰인 이름 · 그림이 진짜 의뢰와 같음(②), 사연 `_hint_problems`(③ — 문단 둘 · 280자 · 첫 문단 귀띔 낱말 `HINT_WORDS` 3 "스치" · 7 "붙" · 8 "빗금", `habit_tests.gd` 595행), 카드 줄 수(⑤ `STORY_LINES` · `COND_LINES`).
  - 빌린 손: `tests/borrowed_hands.gd` 8행 `BORROWERS = [opponent_10]` — 바스티아노의 길은 `signature = true`(빌린 사본)라 데이터 규칙이 이 상수로 거른다.
- 번호: 이 나무 `docs/DECISIONS.md`의 끝 5379(R12a) → **5380~**. 테스트 T577~ 두 나무 0줄(로드맵 8절, 2026-12-15 다시 Grep 0줄).

## 설계 결정 (임시)

번호는 메인이 C3에서 `docs/DECISIONS.md`에 옮긴다. 모두 되돌리기 쉬움(함수 하나 · 상수 하나 · 데이터 칸 하나).

- **5380 — 뜻과 셈(장기의 창).** 기록을 앞에서부터 걸으며 "지금 창"을 든다:
  - `TELL_START`: `is_habit`이면 창의 종류 = 버릇, 아니고 `attack is AttackData and attack.signature`이면 = 장기, 아니면(손 기록의 `attack: null` 포함) = 기본. 창의 끝 = INF.
  - `STRIKE`이고 `next_strike < 0`(그 패턴의 마지막 타격): 창의 끝 = `recovery_end`(없으면 `t + recovery`).
  - 창을 일찍 닫는 일(끝 = min(끝, t)): 스침(`ATTACK` result GRAZE이고 무너뜨리지 않음 — 한 빈틈에 한 번, `duel_core.gd` 317행 `start_idle`), 송곳에 걸림(`spiked` — 716행 `start_idle`) 둘만. `SHOVE`는 창을 건드리지 않는다(v2, T1): `cancelled_attack`은 **플레이어 자신의** 공격 예비가 끊겼다는 뜻이고(888~905행 `_shove_player` — 상대의 상태 · 타이머는 그대로), 장기 회수가 남아 있으면 엔진은 그 안의 닿음을 회수 안으로 판정한다(313행 `_verdict`). 상대의 밀치기 타격은 `recovery 0`이라 따로 닫을 까닭도 없다.
  - `STAGGER_START`(t): 그 무너짐은 **안** = (종류 == 장기 and t ≤ 창의 끝). 밖이면 까닭 = 종류(기본 · 버릇), t > 창의 끝이면 까닭 = 빈틈 밖. 그 뒤 종류 = 대기(새 `TELL_START`가 올 때까지).
  - `STAGGER_END`: 열린 무너짐 없음. `END`: 걷기를 멈춘다.
  - 판정: 기록이 끝났고(`ended`) 끝 사유가 CONDITION이고 마지막 `ATTACK`이 유효타(HIT)면, 그 유효타 앞의 마지막 `STAGGER_START`의 안 · 밖. 그 밖은 판정 없음(감점 0 · 설명 줄 0). 밖이면 `miss_penalty`(기본 30) 한 번.
  - 스침이 무너뜨리는 순간 창을 닫아도 그 `ATTACK`과 `STAGGER_START`가 같은 t라 "t ≤ 끝"이 선다(순서는 `duel_core.gd` 756 → 758행).
- **5381 — (a) 대기 중 런지는 밖.** 장기 패턴의 마지막 타격 회수가 끝난 뒤(`recovery_end` 뒤) 방심한 상대에게 런지로 스쳐 무너뜨리면 마지막 `TELL_START`는 장기지만 창이 닫혀 있다 → 밖(까닭: 빈틈 밖). `lunge` 표지는 따로 보지 않는다 — 창의 시각 하나로 런지 · 그 밖의 대기 중 닿음을 함께 가른다(규칙이 하나). 장기의 회수 안에서 들어간 런지(드묾)는 안 — 그 빈틈을 쓴 손이다.
- **5382 — (b) 장기의 예비 동작을 맞받아 찔러 무너뜨림(`meet: &"hit"`)은 안.** 맞받음은 그 장기의 예비 동작을 읽고 그 칸을 찌른 손이라 "장기를 받아낸 손"(E2 ①)의 가장 짙은 꼴이고, 원칙 4(관찰로 이긴다)에 맞는다. 밖으로 세면 가장 잘 읽은 손을 깎는다. 맞받음은 예비 동작 안이라 창(INF)에 저절로 든다 — 셈에 따로 줄이 필요 없다. 지금 세 시험 상대에는 맞받을 길이 없다(멧돼지 · 마르치아 `q`만) — 대본 줄로만 고정한다. 되돌리기: 걷기의 한 줄(`meet` 표지면 밖).
- **5383 — 결투 화면의 덧말: 장기 밖에서 시작된 무너짐이 열려 있는 동안만** "장기 밖의 무너짐 — 끝내면 -30". 밀착 덧말(`CloseFinishCondition.warning_now`)이 "지금 누르면 어긴다"일 때만 서는 꼴 그대로다. 무너뜨리기 **전에는** 아무것도 띄우지 않는다 — "지금 빈틈이 장기의 것인가"는 제 색(T114)으로 읽는 것이 이 덧조건의 손이고(E2 ④), 무너진 뒤의 글은 이미 정해진 일을 알려 줄 뿐 다음 빈틈을 가리키지 않는다. 기존 갈고리 `warning_now(direction, distance)`는 기록을 안 받으므로 `CommissionCondition`에 새 갈고리 `finish_warning(record: DuelRecord) -> String`(기본 "")을 두고 `DuelHud.modifier_warning`(663~675행)이 `warning_now` 뒤에 부른다 — 다른 덧조건은 안 채우니 그 판의 화면은 글자까지 같다. 되돌리기: 갈고리를 빈 글로(판 R16 ③의 답이 "없어도 된다"면).
- **5384 — 장기의 이름은 데이터 칸.** 클래스의 `describe()`는 상대를 모른다 → `@export var style_note := ""`(끌어내기의 `trigger_note` 꼴)에 그 상대의 `style_name`을 적고, 데이터 규칙이 `style_note == opponent.style_name`을 지킨다(T578). 글: 조건 줄 "장기(%s)의 빈틈에서 끝내기 · 밖이면 -%d"(카드 `COND_LINES`를 넘으면 "장기(%s)에서 끝내기 · 밖이면 -%d"), 짧은 글 "장기에서 끝내기 -%d", 결과판 줄은 작업 1.
- **5385 — 데이터 규칙의 값(E2 ⑤).** 장기 몫 = (그 단 `attacks`에서 `signature`이고 회수 있는 길의 무게) ÷ (그 단 `attacks` 무게 합). 뿌리 하나의 무게는 "뿌리 + 변주" 가운데 `recovery_time > 0`인 것의 비율만큼 센다(변주는 고르게 뽑힌다 — `opponent_brain.gd` 113행). 문 **0.2**(로드맵의 어림 1/4에서 내림): 세 시험 상대의 1단이 0.22 · 0.33 · 0.22라 1/4이면 07 · 08이 떨어지는데, 판 길이의 진짜 문은 봇(E2 ⑥)이 잰다 — 데이터 규칙은 "장기의 빈틈이 아예 드문 판"(멧돼지 0 · 장기 없는 단 0)을 거르는 바닥이다. 날: 시험 판은 1단만(위 "단 = 1단"). 진짜 판(R12c가 처음 쓴다)은 `difficulty_path_tests.gd`의 `_days_of`(114행)로 찾은 날 가운데 가장 이른 날의 단부터 그 상대의 마지막 단까지 모두(되풀이 · 다시 서는 판이 뒤 날에 설 수 있어서 보수적으로) — 날을 못 찾으면 실패("R12c가 날의 셈을 더할 것"). 빌린 손(`BORROWERS`)은 실패.
- **5386 — 덧조건 없는 첫 피의 비교 길 = 상대 줄의 자유 결투.** 새 사본 셋을 만들지 않는다: 자유 결투는 유효타 한 번에 끝나는 같은 상대 · 같은 단(1단) · 같은 자세다(시험 판의 자세 칸을 0으로 두는 조건 — T581). 다른 점은 점수 · 의뢰인 글이 없는 것뿐이고, 판 R16 ①이 묻는 "상대 셋 사이의 차이"는 싸움의 손이라 점수 없이도 견줄 수 있다. 판 R16이 "점수까지 견주고 싶다"면 사본 셋(시험 판에서 덧조건만 뺀 것)은 데이터 셋 · T490 줄 셋이라 R12c 앞에 싸게 더한다.
- **5387 — 봇의 아는 손 = cfg 열쇠 `signature_finish`.** 봇이 받은 `TELL_START`로 "지금 패턴이 장기(버릇 아님)"를 들고(사람이 색을 읽는 몫), 받아치기 · 헛친 뒤 치기 · 런지를 누르기 전에 **그 조준의 스침이 상대를 무너뜨릴 때**(상대 자세 ≤ 그 부위의 `graze_cells`)이고 지금 패턴이 장기가 아니면 누르지 않는다(막기는 그대로). 무너뜨리지 않는 스침은 어디서든 넣는다. 열쇠가 없으면 부르지도 않는다(난수 · 차례 0 — 봇 통계 글자까지 같음).
- **5388 — 시험 판 셋의 짜임.** 본 조건 첫 피(머리 빼고 — 기존 시험 판 꼴) + 이 덧조건 하나(30), 자세 칸 0(기본), 보수 45 · 팁 25 · 흥정 3 · 평판 0(기존 시험 판 꼴), 의뢰인은 그 상대와 얽힌 진짜 의뢰인(T510 ②). 이름은 파일 차례로 연습 화면 의뢰 줄의 시험 판 끝에 선다.

## 작업 목록

구현은 implementer(Sonnet)가 한다 — Edit로만 고치고 고친 뒤 다시 읽지 않는다, 로드한 자원은 테스트에서 고치지 않는다(사본 · `new()`), 30KB 넘는 파일은 아래 줄 범위만 읽는다, 새 이름은 쓰기 전에 Grep, 범위 밖은 고치지 말고 보고만.

### 작업 0 — 바탕과 번호 (메인)
- 가지 `R12b-signature-finish`를 `R12a-tidy` 712b90d에서. `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn rules -Budget 450`이 바뀐 것 없이 OK(R12a의 끝 트리와 같음 — 캐시).
- Grep 다시: `docs/DECISIONS.md` 5380~ 0줄(이 나무 · 스토리 나무 `C:\godot\bravi-096e2`), `tests/` T577~T581 0줄(두 나무), 위 "세 상대의 1단 장기" 표(세 파일의 `attacks =` 줄과 장기 뿌리의 `recovery_time` · `weight` · `variants`). `git -C C:\godot\bravi-096e2 log --oneline -3 -- data/opponents/opponent_03.tres data/opponents/opponent_07.tres data/opponents/opponent_08.tres`(스토리 쪽이 세 상대의 1단을 고쳤는지 — 읽기만, 고쳤으면 보고에).
- **의뢰 줄 글의 번호(v2 T2)**: 연습 화면의 줄 글은 같은 "의뢰인 · 상대" 글이 앞에 있으면 " (n)"이 붙는다(`commission_select.gd` 172~176행 `seen`). 시험 판(`data/trials`, `CommissionLibrary.load_tree` 차례 — 진짜 판보다 앞) · 진짜 판에서 같은 글을 Grep해 새 셋이 받을 글과 뒤로 밀리는 줄을 센다. 미리 본 것: `r08d_baker_shove` = "젊은 백작 레안드로 · 굴리엘모", `r08a_no_retreat` = "퇴역병 브루노 · 로렌초"(`opponent_03`)가 이미 있어 baker · dive는 " (2)" 어림, 가스파로 · 코르넬리아의 시험 판은 없고 진짜 판 `customs_dice`가 있어 cover는 번호 없음 · 그 진짜 줄이 " (2)"로 밀림 어림. 센 글을 판 R16 초안의 켜는 길에 박는다(메인). 그리고 `tests/`에서 "1/29" · 의뢰 줄 수 144를 박은 시험을 Grep — 있으면 작업 5에서 그 수만 고친다.
- 테스트 조각: `tests/impact.psd1` 82~88행의 `TestChunks` 가운데 가장 가벼운 조각(Q02g의 시간 표가 있으면 그것, 없으면 D).
- 완료 확인: 값이 이 계획과 다르면 구현 지시문에 고친 표를 옮긴다. **셈이 이벤트만으로 안 선다고 드러나면(코어 · 뇌 · 이벤트에 칸이 필요) 고치지 말고 사용자에게 알리고 멈춘다**(로드맵 W2 — 고치는 길은 이 계획에 없다).

### 작업 1 — 덧조건 클래스 (`scripts/commission/signature_finish_condition.gd` 새 파일, implementer)
- `class_name SignatureFinishCondition extends CommissionCondition`. 칸: `@export var miss_penalty := 30`, `@export var style_note := ""`(5384). 내부 상태 없음(기반 클래스 머리 주석 — 기록에서만 읽는다).
- `judge(record: DuelRecord) -> Dictionary`: 5380의 걷기 하나(판정 · 열린 무너짐을 한 번에). 돌려줌 `{finish: -1 판정 없음 / 0 밖 / 1 안, why: &"sig" / &"basic" / &"habit" / &"idle", open: 열린 무너짐의 안 · 밖(-1 없음 / 0 / 1)}`. 이벤트 키는 모두 `.get`(결정 2211 — `close_finish_condition.gd` 4행 꼴), 본보기는 `flourish_condition.gd` `walk`(201~270행)의 `TELL_START` · `STAGGER_START` 가지.
- `describe()` / `short_describe()`: 5384의 글. `penalty(record)`: 판정이 0이면 `miss_penalty`, 아니면 0.
- `explain(record)`: 판정 없음이면 빈 배열. 안 → "%s의 빈틈에서 끝냈다 — 감점 없음"(`style_note`, 비면 "장기"), 밖 → 까닭마다 "기본 검술의 빈틈에서 끝냈다 — %s 뒤였어야 — -%d" / "버릇의 반응에서 끝냈다 — %s 뒤였어야 — -%d" / "빈틈 밖(런지 등)에서 끝냈다 — %s 뒤였어야 — -%d"(`%s` = `style_note`, 비면 "장기" — design 권고 v2: 끝난 뒤의 글이라 5383의 "무너뜨리기 전 표지 없음"과 안 부딪친다). 글 길이: 결과판 `result_panel.gd` 45행이 `AUTOWRAP_WORD_SMART`로 감고, 설명 줄의 길이 시험은 없다(`SETTLE_MAX`는 한마디만 — `client_line_tests.gd` 50행) → 새 상한을 두지 않는다. 가장 긴 글은 로렌초(`style_note` "뛰어드는 찌르기") 줄이다.
- `finish_warning(record)`(작업 2의 새 갈고리): 기록이 안 끝났고 열린 무너짐이 밖이면 "장기 밖의 무너짐 — 끝내면 -%d", 아니면 "".
- `warning_now` · `breach_note` · `clock_mark`는 채우지 않는다(기본값).
- 완료 확인: T577(작업 4) 통과.

### 작업 2 — 갈고리 하나와 결투 화면 (implementer)
- `scripts/commission/commission_condition.gd`: `warning_now`(74~76행) 아래에 `## 덧조건만 쓴다. 기록으로만 아는 경고(지금 열린 무너짐 등 — R12b 결정 5383). 비면 없다.` + `func finish_warning(_record: DuelRecord) -> String: return ""`.
- `scripts/duel/duel_hud.gd` **`modifier_warning`(663~675행)만**: 루프 안에서 `warning_now` 글이 비면 `modifier.finish_warning(core.record)`를 같은 `out`에 더한다. 그 밖의 줄은 읽지도 고치지도 않는다(30KB 넘음 — 이 범위만 Read). 조준 패널이 한 줄 자라는 것은 761~771행이 이미 한다.
- 완료 확인: 기존 `close_avoid_tests.gd` 502행(`DuelHud.modifier_warning` 시험)이 그대로 PASS, T577 ⑤.

### 작업 3 — 지킴 표에 새 종류 (implementer)
- `tests/score_script_tests.gd`: `_kind`에 `SignatureFinishCondition` → `"SIGNATURE_FINISH"`. `_tell`(596행)에 인자 `signature := false`(기본값이라 기존 줄 글자 그대로)를 더하거나 `_sig_tell(t)` 새 함수. `ROW_COUNT` · `KIND_COUNT`는 작업 6에서(줄이 생길 때).
- `tests/story_words_tests.gd` T572: `_cond_groups`에 이 클래스 가지 — 묶음 "장기" `["장기"]`와 "장기 말" `SIG_WORDS[상대 파일 이름]`. 새 상수 `SIG_WORDS := {"opponent_07": ["치고 빠지", "치고 물러"], "opponent_03": ["뛰어드는 찌르기"], "opponent_08": ["송곳"]}` — 표에 없는 상대는 빈 묶음(실패 — 다음 판이 줄을 더하게). 상대를 넘기려면 `_cond_groups`에 선택 인자(`opp: OpponentData = null`)를 더하고 부르는 자리(Grep `_cond_groups(`)에서 `c.opponent`를 넘긴다. 03의 말은 "뛰어드는 찌르기" 통째 — "뛰어드"만이면 버릇 귀띔("성나서 뛰어든다")으로 거짓 통과한다(W4).
- `tests/pool_mod_tests.gd` `_mod_class`: 이 클래스 → `"장기"`(T559 ⑥ · T575 ⑤가 함께 씀 — R12c · R12e가 같은 상대에 쌓을 때를 위해).
- `tests/meter_mod_tests.gd` `mod_key`: 이 클래스 → `"SIGNATURE"`. `PAIRS`에는 열을 더하지 않는다(게이지 판과의 짝은 닫힘 — E2 ②, 실패 글이 열쇠 이름을 보이게만).
- 완료 확인: check의 tests 전부 PASS(아직 이 덧조건을 가진 판 0 — 넷 다 글자 그대로 지남).

### 작업 4 — 새 시험 파일 `tests/signature_finish_tests.gd` (implementer)
기록은 손으로 지은 메모리 기록(`score_script_tests.gd` 576~630행의 짓기 꼴), 의뢰는 `Commission.new()` 또는 로드한 판의 `duplicate(true)`.
- **T577 셈 단위**: ① 5380의 경우마다 판정 · 까닭 — 장기 회수 중 스침 무너뜨림(안), 장기를 받아넘긴(PARRIED) 뒤 스침(안), 기본 검술(밖 · basic), 버릇 반응(밖 · habit), (a) 장기 패턴 뒤 `recovery_end` 넘어 런지(밖 · idle), (b) 장기 예비 중 맞받음 `meet: &"hit"`(안), 장기 무너짐을 놓치고(`STAGGER_END`) 기본 검술에서 다시 무너뜨려 끝냄(밖), 스침은 밖에서 여럿 · 마지막 무너뜨림만 장기(안), 장기 회수 중 스침이 무너뜨리지 않고 회수가 끝난 뒤 다시 닿음(창 닫힘 — 밖), 장기 회수 중 `SHOVE`(`cancelled_attack` 참) 뒤에도 `recovery_end` 안에서 스쳐 무너뜨림(**안** — SHOVE는 창을 안 닫음, v2 T1. 대기 중 닿음이 밖인 것은 `recovery_end` 줄이 이미 고정). ② 판정 없음: 안 끝난 기록 · TIME_UP · 마지막 ATTACK이 유효타가 아님 · `ATTACK` 없음 → 감점 0 · 설명 줄 0. ③ 키 없음: `recovery_end` · `next_strike` · `is_habit` 없는 이벤트, `attack: null`에서 죽지 않고 기본으로. ④ `Commission.evaluate`: 첫 피 + 이 덧조건에서 안 100 · 밖 70, 첫 피 0이면 0(감점이 바닥 아래로 안 감 — 결정 5000). 같은 기록을 덧조건 없는 사본으로 채점하면 덧조건 있는 판의 안 점수와 같다. ⑤ `finish_warning`: 열린 밖 무너짐 → 글, 열린 안 무너짐 · `STAGGER_END` 뒤 · 끝난 기록 → "". `DuelHud.modifier_warning`을 덧조건 없는 의뢰 · 밀착 덧조건 의뢰로 불러 이 갈고리가 글을 바꾸지 않음(기존 꼴 — `close_avoid_tests.gd` 502행처럼 코어를 세워서). ⑥ 글: `describe` · `short_describe` · `explain`의 다섯 꼴(값 30 · `style_note` "치고 빠지기"로 글자 그대로 견줌 — 밖 줄 셋에 "치고 빠지기 뒤였어야"가 든다), `style_note`가 빈 사본의 밖 줄은 "장기 뒤였어야".
- **T578 데이터 규칙(E2 ⑤ · 5385)**: `data/trials` · `data/commissions` 두 트리에서 이 덧조건을 가진 판마다 — 덧조건 칸에만 하나, `miss_penalty > 0`, 본 조건은 첫 피 · 부위만(E2 ②), 상대가 있고 `BORROWERS`(`tests/borrowed_hands.gd`) 밖, `style_note == opponent.style_name`, 그 판의 단마다 장기 몫 ≥ `SIG_SHARE_MIN := 0.2`(시험 판 = 1단, 진짜 판 = 5385의 날 셈). 판정 함수는 `_sig_problems(c: Commission, tiers: Array[int]) -> Array[String]` 하나로 두고 T580이 같은 함수를 쓴다. INFO 줄로 판마다 단 · 몫을 찍는다(봇 문과 견주게).
- **T579 변주의 장기 표지(tech (c))**: `data/opponents/opponent_*.tres` 모든 상대의 `attacks` · 모든 `tiers[*].attacks`의 뿌리마다 `variants`의 `signature`가 뿌리와 같다. 지금 데이터가 걸리면 데이터를 고치지 않는다 — 그 (상대 · 뿌리)를 `SIG_VARIANT_EXEMPT` 상수(까닭 한 줄)로 빼고 보고에 적는다(상대 파일은 스토리 갈래와 겹침). `eleventh_opponent_tests.gd` 228행 · `fourteenth_opponent_tests.gd` 261행의 부분 확인은 그대로 둔다.
- **T580 반증**: 같은 `_sig_problems`가 실패를 잡는다 — 멧돼지(`opponent_09`, 모든 단 — 장기 길이 모두 회수 0), 장기 없는 단(07의 `duplicate()` 사본에 `attacks`를 장기 아닌 것만 넣은 새 배열 — 로드한 자원은 안 고침), 바스티아노(`opponent_10` — 빌린 손), `style_note`가 다른 사본, 본 조건이 대련인 사본, 덧조건이 둘인 사본. 그리고 5385의 몫 셈이 마르치아(`opponent_13`) 1단에서 맞받을 길 `q`(회수 0)를 빼고 받을 길(`qh` · `ql`, 회수 1.0)만 센다 — 값이 0보다 크고, `q`의 회수가 있다고 친 사본의 몫보다 작다(뿌리 · 변주의 짜임은 구현이 그 파일에서 읽는다).
- **T581 시험 판 셋의 데이터(E5 · 5388)**: `r12b_sig_baker` · `r12b_sig_dive` · `r12b_sig_cover`가 있고 상대가 각각 07 · 03 · 08, 본 조건 `FirstBloodCondition` 하나 + 이 덧조건 하나(30), 자세 칸 둘 다 0(5386), 사연 문단 둘 · 280자 이하 · 문단마다 110자 이하(T601 평균 상한 — R10c-7), 둘째 문단에 "장기" · 그 상대의 `SIG_WORDS` · "빈틈"(가르치는 손 — T537 ④ "무너뜨린 뒤"의 꼴), 사연에 숫자 없음(T537 ④ 꼴), 첫 문단의 귀띔은 T510 ③이 본다. **색 낱말(v2, D1)**: 새 상수 `SIG_COLOR_WORDS := {"opponent_03": ["자홍"]}` — 그 상대의 판이면 둘째 문단에 그 낱말이 있다(장기와 버릇 반응이 같은 동작이라 색만 가른다 — W4). 같은 자리에서 데이터가 사연을 받치는지 본다: 03의 1단 장기 뿌리(`signature` 참)의 `pose_color`와 버릇 반응(`habits[*].response`)의 `pose_color`가 다르다(같아지면 사연이 거짓이 된다 — 실패). 그리고 셋 모두 사연 · 한마디 네 줄에 개발 용어 "제 색"이 없다(D1 ③).
- 등록: `tests/run_tests.gd` `TEST_FILES`(110행 근처)에 경로, `tests/impact.psd1` — `TestChunks`(작업 0이 고른 조각), Rules의 `commissions`(38행) · `trials`(39행) · `hand-opponents`(52행)의 `Tests`에 `signature_finish_tests`(디렉터리를 훑어 상대 · 판을 읽으니 역색인이 못 본다).
- 완료 확인: check의 tests 전부 PASS, T578 INFO 줄에 세 판의 몫(0.22 · 0.33 · 0.22 어림).

### 작업 5 — 시험 판 셋 `data/trials/r12b_*.tres` (implementer — 글은 아래 초안 그대로, 넘치면 메인에게)
꼴은 `data/trials/r09d_close_mask.tres`(첫 피 + 덧조건 하나)를 따른다: `[sub_resource]` 첫 피 하나 · 이 덧조건 하나(`miss_penalty = 30` · `style_note`), `conditions` · `modifiers` 배열, 보수 45 · 팁 25 · 평판 0 · 흥정 3, 흥정 대답 칸은 비움.

| 파일 | 상대 · 무대 | 의뢰인(그림) | `style_note` |
|---|---|---|---|
| `r12b_sig_baker.tres` | `opponent_07` · `alley` | 젊은 백작 레안드로(`assets/art/clients/leandro.png`) | 치고 빠지기 |
| `r12b_sig_dive.tres` | `opponent_03` · `alley` | 퇴역병 브루노(`bruno.png`) | 뛰어드는 찌르기 |
| `r12b_sig_cover.tres` | `opponent_08` · `piazza` | 노름꾼 가스파로(`gasparo.png`) | 송곳 가림 |

사연(문단 사이는 줄바꿈 하나 — 기존 `.tres`의 꼴):
- baker: "또 왔네. 제빵사 굴리엘모가 내 저택 앞 골목에 빵 수레를 세워 두고 비키질 않네. 붙어 서 있으면 셋째에 밀쳐 내는 사내라네.\n그 사내 장기는 치고 빠지기라지. 한 번 치고 물러설 때 따라붙어, 그 빈틈에서 무너뜨리게. 피는 머리 말고 한 방울이면 되네. 다른 데서 무너뜨려 끝내면 덜 주겠네."
- dive: "퇴역병 브루노요. 멋쟁이 로렌초가 다리 위에서 또 우리 전우회 깃발을 비웃었소. 그 친구는 칼이 세 번 스치면 성나서 뛰어든다오.\n그 친구 장기는 자홍빛으로 뛰어드는 찌르기요. 성나서 뛰어들 땐 노란빛이니 속지 마시오. 자홍빛 뛰어들기 뒤의 긴 빈틈에서 무너뜨리고, 피는 머리 빼고 한 줄. 딴 데서 끝내면 덜 드리겠소."(v2 D1 — 둘째 문단 106자 · 사연 179자(줄바꿈 포함) 어림. 자홍 = 03 `attack_dive` `pose_color` (1, 0.45, 0.8), 노랑 = 버릇 반응 `attack_angry_dive` (1, 0.9, 0.25) — 기본 찌르기와 같은 색, 데이터의 낱말 꼴은 `opponent_13.tres` 199행 "노란". "뛰어드는 찌르기"는 통째로 남아 `SIG_WORDS`가 잡고, 성난 쪽 글은 "뛰어들 땐"이라 안 잡힌다.)
- cover: "노름꾼 가스파로요. 세관 검사관 코르넬리아가 내 주사위 자루를 또 묶었소. 그 여자는 제복을 세 번 스치면 검사필 빗금을 긋는다 하오.\n그 여자 장기는 송곳 가림이오. 막고 나면 송곳이 가리는 줄을 피해, 그 빈틈에서 무너뜨리시오. 머리는 빼고 피 한 방울이면 되오. 딴 데서 끝내면 판돈을 덜 주겠소."

한마디(해냄 · 부탁대로는 아님 · 못 함 · 돌려보냄 — 부탁대로는 아님은 첫 피 + 밖(70)뿐이라 "부탁한 자리"만 말하고 팁을 말하지 않는다):
- baker: "물러설 때 따라붙어 끝냈군. 그 사내가 수레를 끌고 갔네." / "피는 봤네만 부탁한 빈틈은 아니었지. 그만큼 덜겠네." / "수레가 오늘도 골목을 막고 있네." / "흥, 다른 칼잡이는 얼마든 있네."
- dive: "자홍빛 뛰어들기 뒤에서 끝내셨구려. 전우회가 깃발을 다시 걸었소." / "피는 봤소만 부탁한 자리는 아니었소. 그만큼 덜겠소." / "다리 위 깃발이 아직 처져 있소." / "알겠소. 전우회끼리 다시 궁리하리다."
- cover: "송곳을 피해 끝냈구려. 자루 끈이 풀렸소." / "피는 봤소만 부탁한 빈틈은 아니었소. 판돈을 덜겠소." / "자루는 아직 세관 창고에 있소." / "판은 다음에 벌이지."

- 글이 T510 ③ · ⑤(카드 줄 수) · T572 · T581 · T601에서 걸리면 implementer는 고치지 말고 걸린 글과 수를 메인에게 — 메인이 낱말을 바꾼다(뜻 · 귀띔 · 장기 말은 그대로).
- 완료 확인: T510 · T572 · T578 · T581 · T601 PASS, 연습 화면의 의뢰 줄에 셋이 선다(`practice_screen_tests` · UI 장 `select` — 이 장은 쪽 글 1/29 → 1/30으로 diff가 난다, v2 T2. 작업 0이 찾은 쪽 수 · 줄 수를 박은 시험이 있으면 그 수만 고친다).

### 작업 6 — 대본 채점 줄 (T490, `tests/score_script_tests.gd`, implementer)
`_rows()` 끝(537행 `return rows` 앞)에 줄 열둘. 이벤트는 짓기 함수로(장기 예비 = 작업 3의 `signature` 예비, 회수 있는 막힘 = `_strike(t, SR.BLOCKED, {"recovery": r, "recovery_end": t + r})`, 마지막 타격은 `next_strike` 없음 = 마지막). 모두 `win` · 끝남 참(마지막 이벤트의 유효타에서 첫 피가 선다).

| 판 | 대본 | 이벤트 줄기 | 띠 |
|---|---|---|---|
| baker | 장기 빈틈에서 | 장기 예비 3 → 막힘 4(회수 1.3) → 스침 4.5 → 무너짐 4.5 → 유효타 5.2 | 100 |
| baker | 기본 검술에서 | 기본 예비 → 막힘(0.55) → 스침 → 무너짐 → 유효타 | 70 |
| baker | 버릇 반응에서 | `_habit_tell` → 막힘(0.6) → 스침 → 무너짐 → 유효타 | 70 |
| baker | 장기를 받아넘겨 | 장기 예비 → `PARRIED`(회수 2.15) → 스침 → 무너짐 → 유효타 | 100 |
| baker | 장기 뒤 대기 중 런지 (a) | 장기 예비 3 → 막힘 4(회수 1.3, 끝 5.3) → 런지 스침 9.0(`lunge` 참 · `pressed_distance` 멀리) → 무너짐 9.0 → 유효타 9.8 | 70 |
| baker | 장기 예비를 맞받아 (b) | 장기 예비 3 → 스침 3.5(`meet: &"hit"`) → 무너짐 3.5 → 유효타 4.2 | 100 |
| baker | 스침은 밖 · 마지막만 장기 | 기본 예비 → 막힘 → 스침(무너짐 없음) → 장기 예비 → 막힘 → 스침 → 무너짐 → 유효타 | 100 |
| baker | 장기 무너짐을 놓치고 밖에서 | 장기 → 스침 → 무너짐 → `STAGGER_END` → 기본 예비 → 막힘 → 스침 → 무너짐 → 유효타 | 70 |
| dive | 장기 빈틈에서 | baker 첫 줄 꼴(회수 1.6) | 100 |
| dive | 성난 뛰어들기에서 | `_habit_tell` 꼴(버릇 — W4) | 70 |
| cover | 장기 빈틈에서 | baker 첫 줄 꼴(회수 1.0) | 100 |
| cover | 기본 검술에서 | baker 둘째 줄 꼴 | 70 |

- `ROW_COUNT` 185 → **197**, `KIND_COUNT` 12 → **13**(`SIGNATURE_FINISH`). 줄의 차례는 기존 줄 뒤 — 스토리 나무와 합칠 때는 행 수의 합으로 푼다(R08g-2).
- 완료 확인: T490 PASS(띠 [100,100] · [70,70]).

### 작업 7 — 봇의 아는 손과 걸음 여섯 (implementer)
- `tests/duel_bots.gd`: 머리 주석의 cfg 목록(9~65행)에 `signature_finish: bool` 한 줄(5387의 뜻). 상태 `_sig_now := false`. `_on_tell`(360행~)의 첫머리에서 `_sig_now = not bool(ev.get("is_habit", false)) and ev.get("attack") is AttackData and (ev["attack"] as AttackData).signature`. 함수 `_spares_topple(aim: Array) -> bool` — `cfg.has("signature_finish")`이고 `not _sig_now`이고 `core.brain.posture <= core.opponent_data.graze_cells(DuelCore.aim_part(aim[0], aim[1], core.opponent_data.sword_side, core.opponent_has_hat, core.opponent_data.aim_table))`면 참. 참이면 누르지 않는 자리: `_on_strike`의 받아치기(568~571행 — `aim`을 정한 뒤 `counters_done += 1` 앞), 헛친 뒤 치기(595~598행 뒤), 런지(211~212행 — 런지는 가운데 세로줄 `[CENTER, 높이]`로 센다). **런지 자리는 `_sig_now`를 보지 않는다**(tech 권고 v2): `_sig_now`는 `TELL_START`에서만 바뀌어 장기 패턴 뒤 대기 중에도 참으로 남는데 대기 중 런지는 밖이다(5381) — 런지 자리는 "그 스침이 무너뜨리면 누르지 않음"만(`_spares_topple(aim, true)` 같은 선택 인자로 `_sig_now` 검사를 건너뜀). 걸음은 여섯 그대로. 열쇠가 없으면 `_spares_topple`은 처음 줄에서 거짓 — 기존 판의 차례 · 난수 그대로.
- `tests/duel_stats.gd`: `--sig-finish` → `_sig_finish := true`(244행 `--close-finish` 꼴), 줄 꼬리 `,sigfinish`(391행 꼴), cfg `"signature_finish": true`(551행 꼴). 머리 주석(11행 근처)에 한 줄.
- `tests/run_duel_stats.ps1`: `[switch]$SigFinish`(84행 꼴) → `--sig-finish`(145행 꼴), 머리 주석 한 줄(36행 꼴).
- `tests/verify.ps1`: 걸음 인자 표(514행 `r11blace` 뒤 근처, R11 줄들 뒤)에 주석 한 줄 + 여섯 줄, **걸음 이름 표**(110~128행의 `= 'run_duel_stats.ps1'` 줄들)에도 여섯 이름. -Stats 목록에는 넣지 않는다.
  ```
  # Plan R12b decision 5387: signature-finish trials - plain bot (the unknowing hand) and the knowing hand (-SigFinish: the toppling graze only inside the signature pattern) with a 0.25 s human reaction; run with -Bots ...; not in the -Stats list.
  r12bbaker = @('-Commission', 'res://data/trials/r12b_sig_baker.tres', '-Opening', '3', '-Nine', '-Runs', '60')
  r12bbakersig = @('-Commission', 'res://data/trials/r12b_sig_baker.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-SigFinish', '-FinishReact', '0.25')
  r12bdive / r12bdivesig = 같은 꼴(r12b_sig_dive.tres), r12bcover / r12bcoversig = 같은 꼴(r12b_sig_cover.tres)
  ```
- 완료 확인: 기존 봇 통계 · 걸음이 글자까지 같다(check의 Full이 본다), 아래 "확인과 커밋 묶음" C2의 봇 문.

### 작업 8 — UI 장 둘 (`tests/ui_shots.gd`, implementer)
- 목록(186~191행) 끝에 주석 한 줄 + `["counter-sig-trial", _counter_sig_trial]` · `["duel-sig-out", _duel_sig_out]`(앞 장의 상태를 안 건드리게 끝에).
- `_counter_sig_trial`: `_new_day([load(R12B_DIVE), load(USURER_PATH), load(POOR_PATH)])`를 카운터로(`_counter_spar` 915~918행 꼴). 로렌초 판 — 장기 이름이 가장 길다(조건 줄 폭).
- `_duel_sig_out`: `_duel(R12B_DIVE)` 뒤 `States.put(core, STAGGER, …)`(`_duel_spar_stagger` 921~928행 꼴), 기록에 버릇 `TELL_START`(`is_habit` 참) 하나 → `STAGGER_START` 하나를 더해 조준 패널에 "장기 밖의 무너짐 — 끝내면 -30"이 서게. 설명 글 "로렌초 시험 판 · 성난 뛰어들기에서 무너뜨림 · 덧말 '장기 밖의 무너짐'".
- `tests/impact.psd1` Rules `trials`(39행)의 `Ui`에 `'counter-sig-trial', 'duel-sig-out'`.
- 완료 확인: UI 걸음에 새 장 둘, `select`는 diff(쪽 글 1/29 → 1/30만 — v2 T2), 나머지 same. 메인이 PNG를 sonnet 하위 에이전트에게 눈 판정(말풍선 넘침 · 조건 줄 넘침 · 덧말 줄이 패널 안) — 메인 컨텍스트에 장을 넣지 않는다.

### 작업 9 — 문서 (메인, 목록만)
- `docs/rules/commissions.md`: 덧조건 목록에 "장기 뒤에 끝내기"(뜻 · 안 · 밖의 경계 다섯 · 짝은 첫 피 · 부위 · -30 · 데이터 규칙 · 시험 판 셋), 끝낸 자리 갈래 줄.
- `docs/rules/duel.md` 106행 근처: "장기 = 그 상대의 고유 검술(`signature` 뿌리 · 변주, 버릇 반응은 아님) — 의뢰의 덧조건이 과녁으로 삼는다(R12b)" 한 줄.
- `docs/DECISIONS.md` 5380~5388(+ 실행 중 생긴 것), `docs/BACKLOG.md`(R12b-N — 비교용 첫 피 사본 · 덤 종류 · 게이지 짝 · `SIG_VARIANT_EXEMPT`가 생기면 그 줄), `docs/PROGRESS.md` 끝, 보고서 `docs/reports/R12b.md`, `docs/HANDOFF.md`(규칙 갈래 문단 — 다음은 판 R16 · R15 앞에서 멈춤, 스토리 알림 블록에 아래 줄), **판 R16의 글**(`docs/HANDOFF_BOARDS.md` — 아래 초안).
- CLAUDE.md 4장의 덧조건 요약 줄(`modifiers`)에 "장기 뒤에 끝내기" — 요약이 달라지므로 한 줄만(메인, R12f까지 미뤄도 됨).

## 완료 기준

1. **덧조건이 빈 판은 그대로**: check의 걷기 골든 same · 이벤트 골든 same · UI 바탕 same(새 장 둘과 `select`의 쪽 글 1/29 → 1/30 말고 — v2 T2) · 봇 통계(Full의 stats 걸음) same. 판정 · 뇌 · 이벤트 파일(`duel_core.gd` · `opponent_brain.gd` · `duel_record.gd`) 0줄.
2. T490 197줄 PASS — 안 · 밖의 경계 여섯이 줄로 고정(작업 6).
3. T577~T581 PASS, T510 · T572 · T601 · T537 · T559 · T553 PASS(새 판 셋이 들어도).
4. 봇 문(E2 ⑥ — 상대마다): 모르는 손(`r12bbaker` · `r12bdive` · `r12bcover`)의 `modscore,` 줄 "감점이 든 판" ≥ 30/60, 아는 손(`…sig`)의 `score,` 줄 "100점" ≥ 30/60 · `stat,` 줄 "평균" 30~150초. `score,`의 수는 덧조건 감점을 뺀 값이라 첫 피를 낸 판은 "100점 + 부분"으로 센다(부분 = 밖에서 끝낸 70). 아는 손의 감점 판 수도 보고에 적는다(봇이 엇나간 판).
5. 못 지나는 상대가 **하나**면 시험 판의 상대를 바꾼다(메인 위임 — 후보 05 아고스티노 · 01 바르톨로 · 12 페루초 순, 바꾼 상대가 T578 · T572 `SIG_WORDS` · 사연 귀띔을 다시 지나야 함). **둘 이상**이면 바꾸지 않고 멈춰 메인이 사용자에게 R12b2(장기 빈도 칸 — 로드맵 E6)를 세울지 알린다. 감점을 줄여 맞추지 않는다(로드맵 W3).
6. UI 장 둘의 눈 판정 통과(말풍선 · 조건 줄 · 덧말이 칸 안).
7. 판 R16의 글이 `docs/HANDOFF_BOARDS.md`에 선다(메인).

## 확인과 커밋 묶음

모든 명령은 `C:\godot\bravi-r02b`에서, 전경으로, `PARTIAL`이면 같은 명령을 다시. `scripts/commission/*_condition.gd` · `tests/duel_bots.gd`가 Full이라 C1 · C2의 check는 저절로 Full로 돈다(`tests/impact.psd1` 21 · 25행). 묶음의 `-Full -Long`은 R12f에서.

| 커밋 | 든 것 | 확인 | 기대 요약 |
|---|---|---|---|
| **C1 틀** | 작업 1 · 2 · 3 · 4의 T577 · T578(판 0이라 비어 지남) · T579 · T580, `run_tests.gd` · `impact.psd1`(TestChunks · Rules Tests) | `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn rules -Budget 450` | `OK` — tests 전부 PASS(새 넷 포함), 걷기 골든 same, UI same, 봇 통계 same |
| **C2 시험 판 · 봇 · 장** | 작업 5 · 6 · 7 · 8, 작업 4의 T581 | ① 같은 check → ② `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn rules -Budget 450 -Bots r12bbaker,r12bbakersig,r12bdive,r12bdivesig,r12bcover,r12bcoversig` → ③ `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Base HEAD -Head HEAD -Ui counter-sig-trial,duel-sig-out,select -Shots <스크래치패드 폴더>` 뒤 PNG 눈 판정(sonnet 하위 에이전트) | ① tests PASS(T490 197줄), UI 새 장 둘, **`select`는 diff — 의뢰 쪽 글 1/29 → 1/30만 달라짐**(시험 20 + 진짜 124 = 144줄 → 147줄, `LIST_ROWS 5` — `commission_select.gd` 22 · 167~176행), 그 밖의 UI 장 same, 걷기 same, 봇 통계 same ② 여섯 걸음의 `stat,` · `score,` · `modscore,` 줄이 완료 기준 4 ③ 장 둘 생김 · `select`는 쪽 글 말고 달라진 곳이 없음(눈 판정에 넣음) |
| **C3 문서** | 작업 9 (메인) | 없음(문서만 — check는 캐시 키를 안 바꾼다) | — |

- C2 ②에서 문이 안 서면 완료 기준 5대로. 상대를 바꾸면 C2 ①부터 다시.
- **C2 ①에서 `select` 말고 다른 UI 장이 diff면 멈춘다**(R11a 153행 꼴 — v2 T2). `select`가 diff여도 장의 설명 줄 · ③의 눈 판정이 "쪽 글만"이 아니면(줄 글 · 칸이 달라짐) 멈춘다. check 요약이 UI diff 때문에 `OK`가 아니면 그 줄이 `select` 하나인지만 보고 넘어간다.
- `counterfit` 줄은 헤드리스에서 못 잰다(BACKLOG R11c-5) — 말풍선은 T601의 쪽 나눔과 ③의 눈 판정이 본다.

## 판 R16 (메인이 `docs/HANDOFF_BOARDS.md`에 쓸 초안)

- **무엇을 보나**: 같은 주문("그 사람 장기를 받아낸 빈틈에서 무너뜨려 끝내라")이 상대 셋에서 다른 싸움이 되는가(5298). 연습만, 어림 15~20분. 판 R15와 같은 연습 화면이라 한자리에서 이어 해도 된다(로드맵 E4 — 물음은 R15 → R16 차례로).
- **켜는 길**: `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-r02b\play.ps1` → 처음 화면의 연습 → 
  1. **상대 줄**에서 굴리엘모 · "검술 1단"을 골라 한 판(의뢰 없는 자유 결투 = 덧조건 없는 첫 피, 유효타 한 번에 끝남), 이어서 **의뢰 줄**의 "시험 · 젊은 백작 레안드로 · 굴리엘모 (2)"(덧조건 있음 — 번호는 작업 0이 센 값으로 메인이 고쳐 박는다. 같은 글의 번호 없는 줄은 옛 시험 판 R08d이니, 고른 뒤 사연 첫마디가 "또 왔네. 제빵사 굴리엘모가 … 빵 수레"인지 본다).
  2. 같은 꼴로 로렌초(상대 줄 1단 → "시험 · 퇴역병 브루노 · 로렌초 (2)", 사연 첫마디 "퇴역병 브루노요. 멋쟁이 로렌초가 다리 위에서 … 깃발").
  3. 같은 꼴로 코르넬리아(상대 줄 1단 → "시험 · 노름꾼 가스파로 · 코르넬리아", 사연 첫마디 "노름꾼 가스파로요. 세관 검사관 코르넬리아가 … 주사위 자루").
  - 사연을 먼저 읽고(갈색 조건 글은 그 뒤에), 결과판의 줄("…의 빈틈에서 끝냈다 — 감점 없음" / "버릇의 반응에서 끝냈다 — 뛰어드는 찌르기 뒤였어야 — -30")을 본다.
- **물음**(선택창, 한 물음에 하나):
  - **R16-1** 덧조건이 있을 때와 없을 때를 견주면, 상대 셋 사이의 차이가 — ㄱ 커졌다(상대마다 다른 손을 썼다) / ㄴ 조금 커졌다 / ㄷ 그대로다(덧조건이 있으나 없으나 셋이 비슷했다).
  - **R16-2** 마지막 칸을 장기의 빈틈까지 아껴 두는 동안 — ㄱ 색을 읽고 기다리는 재미였다 / ㄴ 기다림이 길어 지루했다(→ R12b2 장기 빈도 칸) / ㄷ 기다리지 않고 밖에서 끝내고 -30을 받았다(감점이 가볍다).
  - **R16-3** 어디서 끝내야 하는지 — ㄱ 사연만 읽고 알았다 / ㄴ 갈색 조건 글을 보고 알았다 / ㄷ 무너진 뒤의 덧말("장기 밖의 무너짐")을 보고서야 알았다 / ㄹ 로렌초의 성난 뛰어들기를 장기로 헷갈렸다.
  - **R16-4** 진짜 하루에 얹는다면 — ㄱ 앞 날(13 · 15일차 근처) / ㄴ 뒤 날(띠 2 이상 — 날이 갈수록 어렵게) / ㄷ 아직 연습만.
- **답 → 가는 곳**: R16-1 ㄷ이면 R12c를 세우지 않고 메인이 사용자에게 길 나 · 다(로드맵 E2)를 다시 묻는다. R16-2 ㄴ → R12b2(E6), ㄷ → 감점 값(30 → 40)을 R12c에서. R16-3 ㄴ · ㄹ → R12c 앞에 사연 글 고침(5297 · W4), ㄷ → 5383의 덧말을 남김(그 밖이면 그대로). R16-4 → R12c의 판 고름(E2 ⑦ — R15-3과 함께). 답의 자리는 그때의 다음 빈 결정 번호(로드맵 8절). **판은 대신 고르지 않는다.** R12c는 판 R15 · R16 둘 다 와야 선다.

## 스토리 갈래에 알릴 것

메인이 HANDOFF의 스토리 알림 블록에 더한다(스토리 나무 `C:\godot\bravi-096e2`는 읽기만).

| 파일 | 알릴 것 |
|---|---|
| `scripts/commission/signature_finish_condition.gd`(새) · `commission_condition.gd`(`finish_warning` 갈고리) · `scripts/duel/duel_hud.gd`(`modifier_warning` 663~675행만) | 덧조건이 빈 판은 글자까지 같다. 2막의 새 판에 이 덧조건을 쓸 수 있다(짝은 첫 피 · 부위, `style_note`는 그 상대의 `style_name`) — 다만 진짜 판은 T578이 날의 단을 세고(5385), T572 `SIG_WORDS`에 그 상대 줄이 있어야 한다 |
| `tests/score_script_tests.gd` | `ROW_COUNT` 185 → 197 · `KIND_COUNT` 12 → 13 — 합칠 때 행 수의 합으로 푼다(R08g-2) |
| `tests/story_words_tests.gd` | `_cond_groups`에 선택 인자 · 새 상수 `SIG_WORDS` |
| `tests/run_tests.gd` · `tests/impact.psd1` | 새 시험 파일 `signature_finish_tests`(TestChunks · Rules 셋의 Tests) · `trials`의 Ui 둘 |
| `tests/verify.ps1` · `tests/duel_bots.gd` · `tests/duel_stats.gd` · `tests/run_duel_stats.ps1` | 새 cfg 열쇠 `signature_finish` · 걸음 여섯 — 열쇠가 없으면 봇의 차례 · 난수 그대로 |
| `tests/ui_shots.gd` | 목록 끝에 장 둘 |
| `tests/pool_mod_tests.gd` · `tests/meter_mod_tests.gd` | 새 종류 열쇠 "장기" · "SIGNATURE"(짝 표 열은 없음) |
| 상대 파일 | **고치지 않는다.** T579(변주의 장기 표지)가 모든 상대를 본다 — 그쪽이 새 상대(15~18)나 늦은 단을 더할 때 변주의 `signature`가 뿌리와 다르면 합칠 때 실패한다. T578은 이 덧조건이 든 판의 상대만 본다 |

## 위험

- **W1 03 로렌초의 모르는 손 문이 경계** — 1단의 회수 있는 길 가운데 장기 몫이 1/2이라 모르는 손의 감점 판이 30/60 언저리다. 못 지나면 "덧조건이 손을 바꾸지 않는 상대"라는 뜻이므로 완료 기준 5대로 상대를 바꾼다(후보 05 · 01 · 12). 문을 내려 맞추지 않는다.
- **W2 07 굴리엘모의 따라붙기** — 장기의 빈틈은 한 칸 물러난 상대를 W로 쫓아야 닿는다. 봇의 따라붙기(`chase_fn` 기본 참)가 아는 손에서도 서는지 C2 ②의 `stat,` 줄 "빈틈 … 닿음"으로 본다. 아는 손이 150초 문을 넘으면 W1과 같은 처리.
- **W3 덧말이 "새 표지"로 읽힘(5383)** — 무너진 뒤에만 서는 글이지만, 판 R16-3이 ㄷ이 아니면 사람에게 필요 없을 수 있다. 되돌리기는 갈고리를 빈 글로 하나. 무너뜨리기 전의 표지(지금 빈틈이 장기인가)는 어떤 경우에도 두지 않는다(E2 ④).
- **W4 장기 · 버릇의 헷갈림** — 로렌초의 버릇 반응 "성난 뛰어들기"(기본 색)와 장기 "뛰어드는 찌르기"(자홍). 무너뜨리기 전의 표지를 두지 않으니(5383) 이 구분은 사연이 혼자 진다 — 사연 둘째 문단이 화면에서 보이는 색으로 "자홍빛으로 뛰어드는 찌르기 / 성나서 뛰어들 땐 노란빛"을 말하고(v2 D1 — 개발 용어 "제 색"은 쓰지 않는다), T581이 색 낱말 "자홍"과 두 `pose_color`가 다름을, T572가 03 장기 말을 통째("뛰어드는 찌르기")로 잡는다. 판 R16-3 ㄹ로 본다.
- **W5 몫의 문 0.2가 너그러움(5385)** — 진짜 판(R12c)의 늦은 단에서 08은 2/11 = 0.18로 떨어지고, 03은 0.27 안팎이다. 문은 바닥이고 판 길이는 봇이 정한다 — R12c가 판을 고를 때 이 INFO 줄과 봇을 함께 본다.
- **W6 T579가 지금 데이터에서 걸림** — 변주와 뿌리의 표지가 다른 상대가 있으면 상대 파일을 고치지 않고 예외 상수로 빼고 보고한다(스토리 갈래와 겹치는 파일). 이 덧조건을 그 상대에 쓰는 일은 예외가 풀릴 때까지 없다.

## 사용자 · 메인 결정 필요

- **사용자**: 없음(범위 답 5373~5375로 섬). 판 R16은 R12b가 끝난 뒤 사용자가 직접 — 판 R15와 함께 메인이 물을 때 R15 → R16 차례. 대신 고르지 않는다.
- **메인 위임(지시문에 미리 정함)**: ① 봇 문을 못 지나는 상대가 하나면 상대 바꿈(완료 기준 5의 후보 차례), 둘 이상이면 멈추고 사용자에게 R12b2 여부를 알림. ② 글이 T510 · T572 · T601 · 카드 줄 수에 걸리면 낱말만 바꿈(뜻 · 귀띔 · 장기 말은 그대로). ③ 조건 줄이 카드 `COND_LINES`를 넘으면 5384의 짧은 글로.
- **알리고 멈춤**: 작업 0 또는 실행 중 셈이 이벤트만으로 안 선다고 드러나면(코어 · 뇌 · 이벤트에 칸이 필요) — 고치는 길을 세우지 않고 사용자에게 알린다(로드맵 W2).
