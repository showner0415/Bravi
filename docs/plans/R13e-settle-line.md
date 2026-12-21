# 계획 R13e: 정산의 한마디가 그 순간을 짚기 — 순간 열쇠 여덟 + 판마다의 줄 칸

- 계획 번호: R13e (여섯째 묶음 "의뢰 재미"의 덧계획) · 버전: v1.1 · 2026-12-21 (검토 1회차 design REVISE D1 · tech APPROVE → 메인이 고침: D1 — D5 표 spread 3번 줄을 전해 들은 꼴로 + 작업 0 ④에 "직접 본 꼴 0", design 권고 — 깃털 1번 줄 "-다면서요?", tech 권고 — 작업 6에 같은 판 사본 `first_blood_pre_gown` · 작업 5의 D3 블록은 "73행 뒤 · 74행 `else:` 앞" · 확인 ①은 `commission.gd`가 `Full`이라 통계 층까지 돈다)
- 개발 단계: CLAUDE.md 9장의 단계 밖 갈래(규칙 갈래 — 의뢰 재미 묶음). 어느 단계로도 넘어가지 않는다.
- 작업 나무: `C:\godot\bravi-r02b`, 가지 **`R13e-settle-line`**(`R13d-faithful-bonus` 490d09d 위). **이 파일의 경로는 모두 이 나무 기준**(`C:\godot\bravi`가 아니다). 믿는 바탕 키: R13d 끝의 `-Full` OK `k1-2fbb018`.
- 근거:
  - 로드맵 `docs/plans/R13-commission-play-roadmap.md` — "한눈에" 29행(R13e 줄 — 예: "정말 모자 말고는 한 군데도 안 건드리셨네요"), 2절 102행(개선안 7 — 돈은 가산, 80점 전액 기준 그대로), 4절 193행(e를 d 바로 뒤에 — 가산은 정산에서 까닭이 보여야 산다), 6절 313행(R13e 완료 기준 ①~④ · UI 장 `settle-moment` 둘), 7절 판 R17 ④("정산의 한마디가 내가 한 일을 짚었나 — 같은 100점이 길에 따라 달랐나"), 8절(결정 5405~ · T593~T594 어림, T592는 R13d가 비워 둠), 90행(이네스 져 주기의 "들킴 없이 진 장면"은 R13e), W6(한 판에 새 것 하나 — 덤 · 가산 · 첫 닿음).
  - 계획 R13d "다음 덧계획에 넘기는 것"(183행): 결과 사전 `intent_state`("done" · "missed" · "none")를 순간 열쇠로, W5의 "지켰는데 70 이하"(none) 자리, 시험 판 셋의 한마디는 진짜 판 것을 빌림. 보고서 R13d: 시험 판 ③ `r13d_intent_big`은 **이네스 × 06 베아트리체**로 바뀌었다(사용자 답 — 한마디는 `variants/sister_hat`의 것을 빌림), 가산 값 hat 13 · spread 10 · big 10.
  - 메인 메모(2026-12-21): 이 계획은 돈 · 충족도 · 평판 0줄(글만 고른다), 순간의 글은 데이터 칸(비면 지금 한마디 그대로), 말풍선에 넘치지 않게(글꼴 셈 + PNG 눈 판정).
  - 틀의 사실(이 계획이 Read · Grep으로 봄 — 2026-12-21, 이 나무):
    - 한마디를 고르는 곳은 `Settlement.reaction_words(result, tip_floor)`(`scripts/economy/settlement.gd` 49~57행) 하나 — 구간(0 이하 `fail_line` / 팁 문턱 이하 `partial_line` / 그 위 `success_line`), 비면 공통 문구. 말풍선 `Ui.add_panel(self, Rect2(410, 70, 830, 96))`(121행) + `Ui.add_wrapped(…, 20)` — `day_ui.gd` 221~231행의 여백 좌우 22 · 위아래 16이라 **안쪽 786 × 64**(20pt 두 줄).
    - 결과 사전은 `DayState.settle()`(`day_state.gd` 161~186행)이 `success_line` · `fail_line` · `partial_line`을 싣고, `finish_duel`(804행~)이 덤 블록(819~831행 — 덤만으로 팁 구간에서 내려온 판은 `partial_line`을 비움, 5352)과 가산 블록(833~845행 — `intent_state` · `intent_tip`, 칸이 빈 판은 열쇠 0)을 더한 뒤 846행 `if has_reputation():`로 간다. 결과 사전은 저장에 안 든다(R13d가 Grep).
    - 결과판 `scripts/duel/result_panel.gd`(107줄) `show_result` 63~83행: 내역 = `explain` + `intent_line`(71~73행) + "결투 시간". 내역 칸 740 × 290(43행, `intent_tests.gd` `DETAIL_WIDTH` · `DETAIL_HEIGHT`). 하루 모드는 `duel_scene.gd` 99행이 `footer_text`만 바꾼다. **연습(시험 판 포함)은 정산을 안 거친다** — 판 R17 ④를 연습에서 보려면 결과판에 손님의 말이 서야 한다.
    - 기록 `DuelRecord`(`duel_record.gd`): `ATTACK`(result · part · lunge …), `STRIKE`(result `StrikeResult { WHIFF, BLOCKED, PARRIED, GRAZE, HIT }` · situation `Situation { UNGUARDED, WRONG_GUARD, IN_ATTACK }`), `TELL_START`(attack · is_habit), `STAGGER_START`, `END`. 큰 칼질 뒤의 창 걷기는 `CommissionIntent._judge_big`(`commission_intent.gd` 84~119행)에 이미 있다.
    - 한마디의 글 규칙: T59(`client_line_tests.gd` 50~53행) `SETTLE_MAX = 56` · `FORBIDDEN`(치료비 · % · 줄바꿈 · 큰따옴표 · 역슬래시 · 숫자) — 28판 목록만 본다. `commission.gd` 33~43행: 문턱 이하의 글은 팁을 말하지 않는다, 그 구간이 될 수 있는 모든 판에서 참인 말만. T572 · T117 · T601은 사연만 본다(한마디 칸을 안 봄 — 작업 0 ③이 다시 확인).
    - 첫날 셋(`data/days/day_01.tres`): `first_blood`(에밀리오 × 01, 첫 피 — 부탁대로 아님은 얼굴 유효타) · `feather_cut`(클라라 × 01, 모자 · 스침 감점 0 — 사연에 "크게 휘두른다니, 그때를 노려도 좋고요") · `throw_match`(이네스 × 01, 져 주기 — 의심: 무방비 20 · 막다 틀림 0 · 공격 중 0).
    - T490의 져 주기 기록 도우미 `score_script_tests.gd` 619행 `_throw_events(final_t, final_ev)`(마지막 타격의 situation을 바꿔 넣을 수 있다 — 206행 꼴).
    - T591(`intent_tests.gd` 438~448행)은 결과판 줄 수를 "칸 있는 판 = 칸 없는 사본 + 1"로 단언한다 — 이 계획의 손님 말 줄이 들면 깨진다(작업 9가 고침).

## 목표와 범위

**확인할 결과**

1. **틀**: 새 자원 `MomentLine`(열쇠 · 구간 · 부위 · 수 · 글)과 칸 `Commission.moment_lines`. 정산은 칸의 줄을 차례로 보아 **그 판의 구간에 맞고 열쇠가 참인 첫 줄**을 한마디로 쓴다 — 없으면 지금 한마디 그대로. 칸이 빈 판은 결과 사전 · 정산 화면 · 결과판 · 이벤트 골든 · 걷기 골든이 글자까지 같다.
2. **열쇠 여덟**은 기록의 기존 키와 가산의 판정만 읽는다(새 이벤트 0, 코어 · 뇌 · 판정 0줄).
3. **돈 0줄**: 보수 · 팁 · 합 · 충족도 · 평판 · 해냄 플래그가 칸 있는 판과 칸을 지운 사본에서 같다.
4. **같은 100점, 다른 한마디**(로드맵 완료 기준 ③): 깃털(모자만 스침 / 팔 스침 / 큰 칼질 뒤), 져 주기(막다가 맞음 / 공격하다 맞음), 첫 피(안 맞음 / 받아넘김 / 그 밖), 시험 판 hat(뜻대로 / 팔 스침)이 각각 다른 말.
5. **가산의 까닭을 알림**: 가산이 있는 판은 "뜻대로 해냄" 줄이 맨 앞 해냄 줄이고 그 줄만 "더 얹었어요" 꼴의 돈 말을 쓴다 — 팁 줄 괄호 "뜻대로 +N"(R13d)과 한마디가 한 화면에서 짝을 이룬다.
6. **연습에서도 보임**: 연습의 결과판에 순간 줄이 섰을 때만 손님의 말 한 줄(「…」)이 내역 끝 "결투 시간" 앞에 선다 — 판 R17 ④를 연습에서 볼 수 있다. 하루 모드의 결과판에는 안 선다(정산이 말한다).
7. **줄을 얹는 판**: 시험 판 셋(`r13d_intent_hat` · `_spread` · `_big`)과 첫날 셋(`first_blood` · `feather_cut` · `throw_match`) — 로드맵 6절 R13e 줄 그대로. 그 밖의 진짜 판은 0(T593이 표로 박는다 — R13g · R13k가 넓힌다).
8. **길이**: 모든 줄이 56자 안 · 금지 글자 없음 · 정산 말풍선 안쪽(786 × 64, 20pt)에 두 줄로 들고, 연습 결과판 내역(740 × 290)이 넘치지 않는다 — 글꼴 셈 + PNG 눈 판정.

**범위 밖**: 실패 구간(0점)의 순간 줄(`fail_line` 그대로), 진짜 판 넓히기(R13g · R13k), 판 R17의 글(R13f 뒤 메인), 새 소리 · 그림(0), 봇 걸음(판정이 안 바뀜 — 열쇠가 실제 손에서 얼마나 서는지는 판 R17이 본다), 2막 판(스토리 나무).

## 설계 결정 (결정 번호는 초안 — 작업 0이 빈 자리를 다시 본다)

- **D1 틀 · 고르는 길**(결정 5426).
  - 새 `scripts/commission/moment_line.gd` — `class_name MomentLine extends Resource`. 칸: `key`(enum `Key { INTENT_DONE, INTENT_KEPT_LOW, ONLY_PART, UNTOUCHED, PARRIED, BIG_FINISH, FELL_GUARDING, FELL_ATTACKING }`), `band`(enum `Band { SUCCESS, PARTIAL }`, 기본 SUCCESS), `part`(`DuelTypes.Part`, 기본 HAT — ONLY_PART만), `count := 1`(UNTOUCHED · PARRIED만), `line := ""`. 함수: `static func band_for(score: int, tip_floor: int) -> int`(0 이하 −1 / 문턱 이하 PARTIAL / 그 위 SUCCESS — `reaction_words`의 구간과 같음), `func holds(record: DuelRecord, intent: Resource) -> bool`, `func key_name() -> String`(소문자 열쇠 이름 — 결과 사전 · INFO 줄용). **`Commission`도 `MomentLine`도 제 함수의 타입에 쓰지 않는다**(결정 5265 · R10c-3 — `intent`는 `Resource`로 받아 `kept`를 부른다).
  - `Commission`: `intent` 칸(51행) 아래 `@export var moment_lines: Array[MomentLine] = []`(주석 한 줄 "비면 옛 한마디 그대로(R13e 5426)"), `intent_line`(76~79행) 뒤에 `func moment_words(record: DuelRecord, score: int, tip_floor: int) -> Dictionary` — 구간이 −1이면 `{}`, 아니면 칸의 줄을 차례로 보아 `entry != null and entry.line != "" and entry.band == 구간 and entry.holds(record, intent)`인 첫 줄의 `{"key": key_name(), "line": line}`, 없으면 `{}`.
  - 정산: `DayState.finish_duel` 가산 블록 뒤(845행 뒤 · 846행 `if has_reputation():` 앞)에 `if not commission.moment_lines.is_empty():` 블록 — `moment_words(record, int(result["score"]), economy.tip_floor)`가 비지 않으면 `result["moment_key"]` · `result["moment_line"]`. **덤을 놓쳐 반쯤 구간이 된 판**(`result.get("extra_state") == "missed"`이고 충족도 ≤ 팁 문턱)은 싣지 않는다(5352와 같은 까닭 — 덤 놓침의 공통 줄이 말한다). 칸이 빈 판은 열쇠 0.
  - `Settlement.reaction_words`(49행~) 맨 앞: `result`의 `moment_line`이 비지 않으면 그것. 나머지 0줄(구간 고르기 · 공통 문구 그대로).
  - 되돌리기 쉬움: 칸 하나 · 정산 블록 하나 · 고르는 줄 셋 · 결과판 블록 하나. 돈 · 판정 · 코어 · 이벤트 0줄.

- **D2 열쇠 여덟의 뜻**(결정 5427 — 기록의 기존 키와 `CommissionIntent`만, 빈 기록에서는 모두 거짓).
  | 열쇠 | 참일 때 | 쓰는 구간 |
  |---|---|---|
  | `INTENT_DONE` | `intent != null and intent.kept(record)` — SUCCESS 구간이면 `intent_state == "done"`과 같다(T592 ②가 견줌) | SUCCESS만 |
  | `INTENT_KEPT_LOW` | 위와 같은 지킴 — PARTIAL 구간(R13d W5의 "지켰는데 70 이하") | PARTIAL만 |
  | `ONLY_PART` | 내 `ATTACK` 가운데 `GRAZE`가 하나 이상이고, `GRAZE` · `HIT`인 모든 `ATTACK`의 `part == entry.part`("그 부위 말고는 한 군데도") | 둘 다 |
  | `UNTOUCHED` | 상대 `STRIKE`가 `entry.count` 이상이고 그 가운데 `GRAZE` · `HIT`가 0 | 둘 다 |
  | `PARRIED` | `STRIKE`의 `result == PARRIED`가 `entry.count` 이상 | 둘 다 |
  | `BIG_FINISH` | `CommissionIntent.new()`(kind `BIG_FINISH`)의 `judge(record)["finish"] == 1` — 걷기를 새로 쓰지 않는다(5380 · 5421의 경계 그대로) | 둘 다 |
  | `FELL_GUARDING` | 마지막 `STRIKE`(result `HIT`)의 `situation == WRONG_GUARD`("막다가 맞음") | 둘 다 |
  | `FELL_ATTACKING` | 마지막 `STRIKE`(result `HIT`)의 `situation == IN_ATTACK`("공격하다 맞음") | 둘 다 |
  - "들킴 없이 짐"(로드맵 예)은 져 주기의 해냄 구간 자체라 열쇠로 두지 않고, 그 안의 두 길(막다가 / 공격하다)로 가른다 — 의심 칸이 둘 다 0인 상황이라 같은 100점이 길에 따라 갈린다.
  - `UNTOUCHED`가 `count`를 받는 까닭: 테스트 · UI 장의 도우미 기록(`_d._record`)은 `STRIKE`가 없다 — 빈 기록에서 서면 기존 장 · 시험이 흔들린다. 데이터는 3을 쓴다.

- **D3 연습의 결과판에 손님의 말**(결정 5428).
  - `ResultPanel`에 `var show_client_words := true`(주석 "하루 모드는 정산이 말한다 — duel_scene이 끔(R13e 5428)"). `show_result`의 `intent_line` 블록(71~73행) 뒤, 같은 `if commission != null:` 안에서: `show_client_words`이고 `commission.moment_lines`가 비지 않으면 `commission.moment_words(record, clampi(shown_score, 0, 100), 팁 문턱)`이 비지 않을 때만 `"「%s」" % line` 한 줄. 순간 줄이 안 서면 아무것도 안 더한다(연습 결과판이 지금보다 길어지는 판을 줄임).
  - 팁 문턱: `res://data/economy_rules.tres`(`game_session.gd` 5행 `ECONOMY_PATH`와 같은 파일)를 불러 `tip_floor`, 못 불러오면 `EconomyRules.new().tip_floor`. 연습에는 업그레이드 덧붙임이 없다.
  - `duel_scene.gd` 99행(`_result_panel.footer_text = DAY_FOOTER`) 뒤에 `_result_panel.show_client_words = false`.

- **D4 데이터 · 말 규칙**(결정 5429 — T593).
  - 줄마다: 비지 않음 · 56자 이하(T59 `SETTLE_MAX`) · T59 `FORBIDDEN` 없음 · "뜻대로" 낱말 없음(결과판 · 팁 줄의 표지와 헷갈리지 않게) · 정산 말풍선 안쪽 786 폭 · 20pt 셈 높이 ≤ 64(두 줄) · 연습 결과판 줄(「」 포함) 740 폭 셈 두 줄 이하.
  - 열쇠의 짝: `INTENT_*`는 그 판에 `intent`가 있어야 · `INTENT_DONE`은 SUCCESS · `INTENT_KEPT_LOW`는 PARTIAL · `ONLY_PART`의 `part`는 그 판의 `TargetPartCondition.target_part`와 같아야 · `BIG_FINISH`는 상대(1단)에 `is_big` 공격이나 `is_big` 버릇 반응이 있어야 · `FELL_*`는 본 조건이 `ThrowUndetectedCondition`인 판만 · 한 판에 (열쇠, 구간, 부위)가 겹치지 않음.
  - **돈 말**: `INTENT_DONE` 줄은 R13d D6의 "더 줌" 낱말(`더 얹` · `더 드리` · `더 드릴` · `더 쳐 드` · `더 주겠` · `더 줄게`) 하나를 **꼭** 쓰고, 그 밖의 열쇠 줄은 **쓰지 않는다**(가산이 안 섰는데 더 준다고 말하는 판을 막음). PARTIAL 줄은 "팁"을 안 쓴다(`commission.gd` 40~41행).
  - **가산 판은 까닭을 말한다**: `intent`가 있는 판(두 트리)은 `moment_lines`의 첫 SUCCESS 줄이 `INTENT_DONE`이어야 한다 — 시험 판 셋이 지금 따르고, R13k가 진짜 판에 가산을 얹을 때 이 줄도 함께 쓴다.
  - **칸이 있는 진짜 판**(`data/commissions`): 이 계획은 첫날 셋만 — T593의 표(R13g · R13k가 표를 고친다).
  - 덤 · 덧조건 판: 순간 줄은 제약이 아니라 보답이라 W6의 "새 것 하나"에 안 든다(덤 · 가산 · 첫 닿음만 센다). 다만 이 계획에서 얹는 여섯 판은 덤 · 덧조건 0이고, 덤 놓침의 반쯤 구간은 D1이 거른다.

- **D5 여섯 판의 줄**(결정 5430 — 초안, 작업 0 ④가 글자를 센다. 넘치면 메인이 줄여 지시문에).
  | 판 | 차례 | 열쇠 · 구간 | 글 |
  |---|---|---|---|
  | `feather_cut`(클라라) | 1 | ONLY_PART(모자) · 해냄 | 정말 모자 말고는 한 군데도 안 건드리셨다면서요? 그 사람 체면만 구겨졌겠어요. |
  | | 2 | BIG_FINISH · 해냄 | 크게 휘두른 틈에 깃털을 잘랐다면서요? 그때를 노리라던 말, 들어 주셨네요. |
  | `first_blood`(에밀리오) | 1 | UNTOUCHED(3) · 해냄 | 그자 칼이 당신 옷깃 하나 못 스쳤다더군. 그런 솜씨면 장날에 또 부르겠소. |
  | | 2 | PARRIED(1) · 해냄 | 그자 칼을 받아넘기는 걸 장터 사람들이 봤다더군. 한동안 그 얘기뿐이겠소. |
  | `throw_match`(이네스) | 1 | FELL_GUARDING · 해냄 | 막다가 밀려 맞으신 걸로 다들 봤대요. 오라버니는 제 힘으로 이긴 줄 알아요. |
  | | 2 | FELL_ATTACKING · 해냄 | 같이 칼을 내다 한발 늦으신 걸로 보였대요. 오라버니는 그 얘기만 해요. |
  | `r13d_intent_hat`(클라라) | 1 | INTENT_DONE · 해냄 | 칼끝이 거의 모자에만 닿았다면서요. 그 사람 체면만 구겨졌겠네요. 약속대로 더 얹었어요. |
  | | 2 | BIG_FINISH · 해냄 | 크게 휘두른 틈에 깃털을 잘랐다면서요? 그 사람 얼굴이 볼만했겠어요. |
  | `r13d_intent_spread`(에밀리오) | 1 | INTENT_DONE · 해냄 | 세 군데를 스치고서야 피를 냈다더군. 구경꾼들이 혀를 내둘렀소. 약속대로 더 쳐 드렸소. |
  | | 2 | UNTOUCHED(3) · 해냄 | 그자 칼끝이 옷깃 하나 못 건드리고 피만 흘렸다더군. 깔끔하오. |
  | | 3 | INTENT_KEPT_LOW · 반쯤 | 세 군데를 스쳤다는 얘긴 들었소. 허나 얼굴은 건드리지 말랬잖소. 값은 깎겠소. |
  | `r13d_intent_big`(이네스 × 베아트리체) | 1 | INTENT_DONE · 해냄 | 그 큰 칼질이 헛돈 틈에 무너뜨리셨다고요. 아껴 두라던 대로예요. 더 얹었어요. |
  - 참인가: 깃털 · hat의 해냄은 모자 유효타로만 끝나고, 첫 피 · spread의 반쯤은 얼굴 유효타뿐(그 판의 `partial_line`과 같은 까닭 — 작업 0 ⑤가 `first_blood_condition.gd`로 확인), 져 주기의 해냄은 의심 0에 가까운 판(막다 틀림 · 공격 중은 의심 0). big 판 줄은 상대 이름을 안 쓴다(빌린 이네스와 베아트리체의 사이를 지어내지 않음).
  - 1단계 기준과의 관계: 첫날 깃털의 게으른 손(팔 스침 → 모자)은 지금 한마디, 아는 손(모자만)은 1번 줄 — 점수는 같고 말이 갈린다. 쌍둥이 깨기의 몫은 여전히 R13k(가산)다.

## 작업 0에서 볼 것 (메인)

1. 바탕: `git -C C:\godot\bravi-r02b log -1 --format=%h R13e-settle-line`이 490d09d(또는 그 위의 계획 커밋)인지.
2. 번호: 두 나무(`C:\godot\bravi-r02b` · `C:\godot\bravi-096e2`)의 `docs` · `tests` · `scripts`를 `\b542[6-9]\b|\b5430\b` · `\bT59[2-4]\b`로 Grep — 결정 번호 · 시험 번호로 쓰인 줄 0이면 이 계획은 **5426~5430 · T592 · T593 · T594**. 먼저 쓰였으면 다음 빈 번호로 이 파일과 지시문을 바꾼다(T595~T597은 R13f 몫이라 넘기지 않는다 — 넘치면 T620~ 대신 로드맵 8절의 넘침 자리를 본다).
3. 새 이름 0줄 Grep(두 나무, `docs/` 밖): `MomentLine` · `moment_line` · `moment_lines` · `moment_key` · `moment_words` · `show_client_words` · `moment_tests` · `INTENT_KEPT_LOW` · `FELL_GUARDING` · `FELL_ATTACKING` · UI 장 이름 `settle-moment`(이 조각이 든 기존 장 0 — 아래 확인 ②의 고름이 새 장 둘만 잡는지). 그리고 `tests/`에서 한마디 칸을 보는 문체 지킴이 있는지 `success_line|partial_line|reaction_words|"Reaction"` Grep — 이 나무 2026-12-21 기준 길이 · 금지 글자는 T59(28판 목록)만, T572 · T117 · T601은 사연만 본다. 여섯 판의 한마디를 단언하는 시험이 T591 밖에 있으면 작업 9에 더한다.
4. D5 줄 열둘의 글자 수를 세어 적는다(어림 37~49 — 56 넘는 줄 0), 숫자 · 큰따옴표 · "뜻대로" 0, **의뢰인이 직접 본 꼴("봤소" · "보았" · "봤어요" — 제3자가 봤다는 "다들 봤대요" · "사람들이 봤다더군"은 빼고) 0**(design D1), 돈 말이 `INTENT_DONE` 셋에만 있음을 손으로 맞춘다.
5. 참인가: `scripts/commission/first_blood_condition.gd`에서 반쯤 구간(0 < 점수 ≤ 70)이 얼굴(머리) 유효타뿐인지, `target_part_condition.gd`에서 `graze_penalty = 0`인 모자 판의 해냄이 모자 유효타뿐인지 Read — 아니면 D5의 그 줄을 참인 말로 고쳐 지시문에.
6. UI 장의 기대: `tests/ui_shots.gd`에서 여섯 판을 쓰는 장(2026-12-21 Grep: 20행 `FEATHER_PATH` · 55행 `R13D_HAT` · 827행 `_result`(깃털 시간 초과) · 1225행 `duel-intent-result` · 1356~1410행 · 1528행 · 1675 · 1683행)이 쓰는 기록이 열쇠를 세우는지 본다 — `day_tests.gd`의 `_record(reason)`에 `STRIKE` · `GRAZE`가 없으면 그 장들은 SAME. 바뀌는 장의 기대 목록은 **`settle-intent`(말풍선이 hat의 INTENT_DONE 줄로) · `duel-intent-result`(내역 끝에 「…」 한 줄)**과 새 장 둘(NEW). 다른 장이 바뀔 공산이 보이면 이 목록에 까닭과 함께 더한다.
7. 스토리 나무 견줌(읽기만): `git -C C:\godot\bravi-096e2 log --oneline -3 -- scripts/commission/commission.gd scripts/economy/day_state.gd scripts/economy/settlement.gd scripts/duel/result_panel.gd scripts/duel/duel_scene.gd data/commissions/first_blood.tres data/commissions/feather_cut.tres data/commissions/throw_match.tres tests/intent_tests.gd tests/ui_shots.gd tests/run_tests.gd tests/impact.psd1` — 그쪽이 갈림점 뒤로 고친 파일을 보고서 "합칠 때"에 한 줄(이쪽은 칸 · 블록 · 줄 더하기라 줄 단위로 합침). 첫날 셋 `.tres`를 그쪽이 고쳤으면 그 줄을 적는다(합칠 때 이쪽 `moment_lines`를 그쪽 글 위에 얹음).

## 작업 목록

구현은 implementer(Sonnet) 두 번: **ㄱ1**(틀 — 새 클래스와 칸만) → 메인 가져오기 → **ㄱ2**(정산 · 화면 · 데이터 · 테스트 · UI 장). 30KB 넘는 파일은 `day_state.gd`(지정 범위 830~850행만)와 `ui_shots.gd`(아래 줄 범위만) — 나머지도 적은 범위만 읽는다. 지시문에 **"어느 줄 뒤 · 어느 깊이(탭 수)"를 그대로** 옮긴다(R13d에서 봇 도구의 새 블록 넷이 한 칸 깊게 들어가 파스 오류가 났다).

| # | 대상 | 할 일 | 완료 확인 |
|---|---|---|---|
| 1 (ㄱ1) | 새 `scripts/commission/moment_line.gd` | D1 · D2의 클래스 — enum 둘 · 칸 다섯 · `band_for`(static) · `holds` · `key_name`. `holds`의 `BIG_FINISH`는 `CommissionIntent.new()`에 `kind = CommissionIntent.Kind.BIG_FINISH`를 넣고 `judge`. 타입에 `MomentLine` · `Commission`을 안 씀(`intent`는 `Resource`). 주석은 까닭만(5426 · 5427 · 5265) | 가져오기 OK(아래) |
| 2 (ㄱ1) | `scripts/commission/commission.gd` | 51행(`@export var intent`) 뒤에 칸 한 줄 + 주석 한 줄(**들여쓰기 0**), 79행(`intent_line` 끝 `return …`) 뒤 빈 줄 둘 다음에 `moment_words`(D1 — **함수 몸 1탭, 루프 몸 2탭, if 몸 3탭**) | 가져오기 OK |
| — | 메인 | `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-r02b\tests\check.ps1 -Turn rules -Base HEAD -Head HEAD -Tests intent_tests -Budget 450` | `CHECK: OK`(새 `class_name`이 가져와지고 T589~T591 그대로) |
| 3 (ㄱ2) | `scripts/economy/day_state.gd` | **845행**(`result["intent_tip"] = intent_tip_gain()`, 3탭) 뒤 · **846행**(`if has_reputation():`, 1탭) 앞에 D1의 블록 — `if` 줄은 **1탭**, 몸은 2탭, 안쪽 if 몸 3탭. 주석 한 줄 "칸이 빈 판의 결과 사전은 글자까지 그대로(R13e 5426) · 덤 놓침의 반쯤 구간은 싣지 않음(5352)". 다른 줄 0 | T592 ① ④ PASS, T589 · T556 · T575 PASS |
| 4 (ㄱ2) | `scripts/economy/settlement.gd` | `reaction_words`의 50행(`var score := …`, 1탭) **앞**에 두 줄(1탭 · 2탭): `moment_line`이 비지 않으면 돌려줌. 47~48행 문서 주석 끝에 "순간 줄(moment_line)이 있으면 그것이 먼저(R13e)" 한 줄 | T59 ⑵ 줄 아홉 그대로 PASS, T592 ④ |
| 5 (ㄱ2) | `scripts/duel/result_panel.gd` · `scripts/duel/duel_scene.gd` | `result_panel.gd`: 16행 뒤에 `show_client_words`(0탭 + 주석), 73행(`lines.append(intent_text)`, 3탭) 뒤에 D3 블록 — `if` 줄 **2탭**(71행 `var intent_text`와 같은 깊이). 팁 문턱을 읽는 작은 함수 하나는 파일 끝(0탭). `duel_scene.gd` 89~100행만 Read — 99행 뒤에 한 줄(**2탭**) | T594 ② ③ PASS |
| 6 (ㄱ2) | `data/commissions/feather_cut.tres` · `first_blood.tres` · `throw_match.tres` · `data/trials/r13d_intent_hat.tres` · `r13d_intent_spread.tres` · `r13d_intent_big.tres` | D5의 줄: `[ext_resource type="Script" path="res://scripts/commission/moment_line.gd" id="…_moment"]` 한 줄, 줄마다 `[sub_resource]`(`key` · `band`(PARTIAL만 적음) · `part`(ONLY_PART만) · `count`(1이 아니면) · `line`), `[resource]` 끝에 `moment_lines = Array[ExtResource("…_moment")]([SubResource(…), …])` — 차례는 D5 표대로. `load_steps`를 ext · sub 수에 맞춰 올림. 다른 줄 0(사연 · 한마디 · 조건 · 값 그대로). **같은 판 사본 `data/commissions/variants/first_blood_pre_gown.tres`(`story_tables.gd` 120행 `DOOR_SLOTS`가 `first_blood`와 같은 판으로 묶음)에도 `first_blood`와 같은 줄 둘을 같은 차례로 넣고 T593의 표에 더한다**(tech 1회차 권고 — 같은 결투의 정산 말이 사본이냐로 갈리지 않게) | T593 PASS, T59 · T490 · T510 · T572 · T589 · T590 PASS |
| 7 (ㄱ2) | 새 `tests/moment_tests.gd` | **T592 틀**(이름 "순간의 한마디: 칸이 비면 그대로 · 열쇠 여덟 · 같은 100점 다른 말 · 돈 0줄"): ① 칸이 빔 — 여섯 판마다 같은 기록으로 `DayState.finish_duel`을 두 번(칸 있는 사본 / `moment_lines = []` 사본): 결과 사전이 `moment_key` · `moment_line` 두 열쇠 말고 같음(보수 · 팁 · 합 · 충족도 · 평판 · `success` · 플래그), 칸 없는 사본에는 두 열쇠가 없음 ② 열쇠마다 참 · 거짓과 경계 — ONLY_PART(스침 0 · 다른 곳 유효타 · 런지 스침이 듦), UNTOUCHED(타격 0 → 거짓 · count 3에 둘 → 거짓 · 스침 하나 → 거짓), PARRIED, BIG_FINISH(`CommissionIntent` BIG_FINISH의 `kept`와 같은 기록 다섯에서 같음 — T589 ⑤의 대본을 빌림), FELL_*(마지막 HIT의 situation 셋), `INTENT_DONE` ⇔ 같은 판의 `intent_state == "done"`(hat · spread · big에서 지킴 · 못 지킴 · 지킴 70), 빈 `DuelRecord`에서 여덟 모두 거짓 ③ **같은 100점 다른 말**(DayState → `Settlement.reaction_words`): 깃털 — 모자만(1번 줄) · 팔 스침 → 모자(`success_line`) · 팔 스침 → 큰 칼질 창 안 모자(2번 줄), 져 주기 — `_throw_events(31, …WRONG_GUARD)`(1번) · `IN_ATTACK`(2번) · `UNGUARDED` 아닌 다른 해냄이 없으면 둘만, 첫 피 — 막기 셋 → 몸통(1번) · 받아넘김 하나 + 스침 하나 맞음 → 몸통(2번) · 맞고 → 몸통(`success_line`), hat — 모자 셋(1번) · 팔 셋(`success_line`), 모두 충족도가 같음(100 또는 그 판의 같은 값)을 함께 단언 ④ 구간 — 0점은 `fail_line`, spread 세 곳 스침 → 얼굴 유효타(반쯤)는 3번 줄, 덤 놓침으로 반쯤이 된 판(시험 판 `r10b_blood_stand` 사본에 PARTIAL 줄 하나를 얹어)은 `moment_line` 없음, `reaction_words` 줄 셋(`moment_line`이 있으면 그것 · 빈 글이면 옛 길 · 0점에 실려도 — D1상 안 실리지만 함수는 그대로 돌려줌을 적음). 도우미: `score_script_tests.gd`(`_throw_events` · `_strike` · `_tell`), `intent_tests.gd`의 hat 기록 꼴 | T592 PASS |
| 7b | 같은 파일 | **T593 데이터 · 말 규칙**(두 트리 `data/commissions` · `data/trials`): D4 전부 — 글 규칙, 열쇠의 짝, 돈 말, 가산 판의 첫 SUCCESS 줄 = INTENT_DONE, 칸 있는 진짜 판 = 표 `{first_blood, feather_cut, throw_match}`(R13g · R13k가 고침). 높이는 정산 화면을 띄워 `Reaction` 라벨의 글꼴로 `get_multiline_string_size(line, LEFT, 786, 20).y ≤ 64`(헤드리스의 Label 크기는 안 믿음). 반증 넷이 걸림: 세 줄짜리 글 · UNTOUCHED 줄에 "더 얹" · 깃털 판에 FELL_GUARDING · 가산 판의 첫 줄이 BIG_FINISH. INFO 줄 판마다(열쇠 차례 · 가장 긴 줄의 글자 수 · 셈 높이) | T593 PASS |
| 7c | 같은 파일 | **T594 화면**: ① 정산 화면 — 깃털 모자만 판의 `Reaction` 글이 1번 줄, 칸 지운 사본은 `success_line`, hat 지킴 판은 말풍선 INTENT_DONE 줄과 팁 줄 "뜻대로 +13"이 함께 ② 연습 결과판 — hat 모자 셋 기록: 내역에 「INTENT_DONE 줄」 한 줄, 셈 높이 ≤ `DETAIL_HEIGHT`(290, 폭 740), `show_client_words = false`면 그 줄 없음, 칸 지운 사본은 R13d의 줄 수 그대로 ③ 여섯 판마다 T592 ③의 기록 가운데 내역이 가장 긴 것(져 주기는 의심 항목이 가장 많이 남는 해냄 기록)으로 높이 ≤ 290 ④ 하루 모드: 있는 도우미로 하루 모드 결투 씬을 띄울 수 있으면 `show_client_words == false`(없으면 이 단언은 빼고 보고서에 한 줄) | T594 PASS |
| 8 (ㄱ2) | `tests/run_tests.gd` · `tests/impact.psd1` | `TEST_FILES`에 `res://tests/moment_tests.gd`, `TestChunks` D 끝(`'intent_tests'` 뒤)에 `'moment_tests'`, Rules의 `commissions`(38행) · `trials`(39행) 두 줄의 `Tests` 끝에 `'moment_tests'`(Rules에 새 줄을 만들지 않는다 — 31~34행 `FullFast` 목록에는 `Tests` 칸이 없고 `scripts/*`는 저절로 전부를 고른다), `commissions`의 `Ui` 끝에 `'settle-moment-feather', 'settle-moment-first'` | `check.ps1`이 새 파일을 고름 |
| 9 (ㄱ2) | `tests/intent_tests.gd` | `_check_result_panel`(438~448행)의 `hat := _load_copy(HAT_PATH)` 뒤에 `hat.moment_lines = []` 한 줄(1탭) + 주석 "손님의 말 줄은 T594가 본다(R13e)" — T591은 R13d의 줄만 본다. 다른 줄 0 | T591 PASS |
| 10 (ㄱ2) | `tests/ui_shots.gd` | 장 둘을 목록 끝에(R13d의 `settle-intent` 꼴 — 그 함수 1185~1215행 둘레만 Read): `settle-moment-feather`(메모리 `DayState`에 진짜 `feather_cut`, 모자 스침 셋 → 모자 유효타 · 조건 끝 기록으로 `finish_duel` → 정산 화면) · `settle-moment-first`(진짜 `first_blood`, 상대 타격 막힘 셋 → 몸통 유효타 · 조건 끝). 이름은 이 둘 그대로 | UI 장 PNG 둘이 섬 |

## 확인 (메인 — 모두 `C:\godot\bravi-r02b`에서 전경, `PARTIAL`이면 같은 명령을 다시)

| # | 명령 | 기대 요약 |
|---|---|---|
| ① | ㄱ2 뒤 `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-r02b\tests\check.ps1 -Turn rules -Budget 450` | `CHECK: OK`(`scripts/*`가 바뀌어 전부를 고른다) — T592 · T593 · T594 · T59 · T589 · T590 · T591 · T490 · T510 · T572 · T556 · T575 · T582 PASS, 이벤트 골든 · `storygold` · `storygold100` SAME(걷기는 점수만 읽고 돈 0줄), UI는 **`settle-intent` · `duel-intent-result` 둘만 다름**(작업 0 ⑥의 목록) · 새 장 둘 NEW. 목록 밖의 장이 다르면 FAIL로 보고 까닭을 본다 |
| ② | `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-r02b\tests\check.ps1 -Turn rules -Base HEAD -Head HEAD -Ui settle-moment-feather,settle-moment-first,settle-intent,duel-intent-result -Shots C:\godot\.bravi-r13e-shots -Budget 450` | PNG 넷(이름이 온전해 다른 장을 함께 안 고름 — `settle-intent`가 `settle-intent*`를 더 잡으면 넷째 장 밖은 눈 판정에 안 넘김). 새 sonnet 에이전트에게 경로와 볼 것을 주고 판정 줄만 받는다: "정산 말풍선의 한마디가 두 줄 안이고 장부 판(186행~)에 안 겹침 · 모자만 판은 '정말 모자 말고는…' · 첫 피는 '옷깃 하나…' · hat 정산은 말풍선 '약속대로 더 얹었어요'와 팁 줄 '뜻대로 +13'이 함께 · 결과판 끝 「…」 줄이 패널 안이고 '결투 시간' 앞" |
| ③ | 문서 커밋 앞 `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-r02b\tests\check.ps1 -Turn rules -Full -Budget 450` | `CHECK: OK`(R13f의 믿는 바탕 키) |

- 봇 걸음 · `-Long`은 안 돈다(판정 · 날 목록 · 돈 0줄 — 걷기 골든은 ①의 `storygold*`가 본다).
- 로그 · 찍기 폴더는 나무 밖. 커밋은 계획 · 코드/데이터/테스트(ㄱ1 · ㄱ2 한 커밋) · 문서로 나눈다.
- 문서 커밋(메인): `docs/DECISIONS.md` 5426~5430, `docs/rules/commissions.md` — 필드 표(20행 곁)에 `moment_lines` 한 줄, "뜻대로(가산)" 절(98행~) 뒤에 "순간의 한마디" 절(틀 · 열쇠 여덟 · 구간 · 말 규칙 D4 · 연습 결과판 · 여섯 판), `docs/PROGRESS.md`, 보고서 `docs/reports/R13e-settle-line.md`(D5 표의 글자 수 · 셈 높이 · 합칠 때 · 판 R17에 넘길 것), HANDOFF(다음은 R13f).

## 완료 기준

1. 칸이 빈 판은 같음: 이벤트 골든 · `storygold*` SAME, UI는 기대 목록의 둘만 다름, T592 ① PASS.
2. 열쇠 여덟이 기록의 기존 키만 읽음(새 이벤트 · 코어 · 판정 0줄 — diff로 `scripts/duel/duel_core.gd` · `scripts/ai/` · `*_condition.gd` 0줄), T592 ② PASS.
3. 같은 판의 같은 점수가 길에 따라 다른 한마디(T592 ③ — 깃털 셋 · 져 주기 둘 · 첫 피 셋 · hat 둘).
4. 길이 · 말 규칙 T593 PASS, 정산 말풍선 · 연습 결과판이 PNG 눈 판정 통과(확인 ②).
5. 돈 0줄: T592 ①의 돈 · 평판 · 해냄 견줌 PASS, T556 · T575 · T589 그대로.
6. `-Full` OK.

## 위험

- **W1 참이 아닌 말**: 줄이 그 판의 모든 길에서 참이어야 한다. 열쇠가 사실(기록)만 보고, 돈 말은 INTENT_DONE에만(T593), 반쯤 줄은 그 판의 반쯤 까닭이 하나일 때만(작업 0 ⑤).
- **W2 연습 결과판이 넘침**: 져 주기의 내역은 의심 항목이 많을 때 열 줄쯤이다(43행 주석). 순간 줄이 설 때만 더하고(D3), T594 ③이 해냄 기록의 가장 긴 내역으로 잰다. 넘치면 그 판의 줄을 한 줄(740 폭 — 어림 36자)로 줄인다(데이터, 메인이 지시문에) — 코드로 맞추지 않는다.
- **W3 기존 시험 · 장이 흔들림**: 도우미 기록은 `STRIKE`가 없어 열쇠가 안 선다(D2 `count`, 작업 0 ⑥). T591만 고친다(작업 9). 다른 시험이 첫날 셋의 한마디를 단언하면 작업 0 ③이 찾아 그 시험에 `moment_lines = []` 사본을 쓰게 한다.
- **W4 R13g가 `throw_match`를 고침**: 이네스 사다리(E7a)가 `throw_match`에 플래그 칸을 단다 — 이 계획의 `moment_lines`는 그대로 두고, 해냄 · 못 함으로 갈리는 "지난번" 말은 R13g 몫. T593의 표는 R13g가 고친다.
- **W5 합칠 때**: `commission.gd` · `day_state.gd` · `settlement.gd` · `result_panel.gd` · `duel_scene.gd` · 첫날 셋 `.tres` · 테스트 표는 스토리 나무에도 있다(작업 0 ⑦). 칸 · 블록 · 줄 더하기라 줄 단위로 합친다.

## 사용자 결정 필요

- **없음.** 열쇠 여덟 · 구간 · 연습 결과판의 손님 말 · 여섯 판의 글은 로드맵 6절 R13e 줄과 메인 위임 안에서 정했다. 줄이 손을 짚었는지는 판 R17 ④(R13f 뒤, 대신 고르지 않음).
- 결정 번호 초안: 5426 틀 · 고르는 길(D1) / 5427 열쇠 여덟(D2) / 5428 연습 결과판의 손님 말(D3) / 5429 데이터 · 말 규칙(D4) / 5430 여섯 판의 줄(D5).
- 다음 단계로 넘어가는 결정은 없다.

## 스토리 갈래에게 (알림 — 이 계획은 스토리 나무를 고치지 않는다)

- 새 칸 `Commission.moment_lines`(`MomentLine` — 열쇠 · 구간 · 글)는 비면 아무것도 안 바뀐다. 2막 판에 얹으려면 D4(56자 · 두 줄 · 돈 말은 가산 해냄 줄에만 · 열쇠의 짝)를 지킨다. 이 나무의 T593은 칸 있는 진짜 판을 표로 박으니 R13m의 합침 뒤에 그쪽 판을 표에 더한다.
- 합칠 때 `moment_tests.gd`의 표와 `impact.psd1` 두 줄을 줄 단위로.

## 다음 덧계획에 넘기는 것

- R13f: T595~T597(이 계획이 T592~T594를 씀). 첫 닿음이 어긋난 75점 판의 아쉬움(로드맵 E3 — "정산 반응은 좋음 쪽이라 아쉬움은 순간 열쇠 또는 결과판 줄이")은 이 틀에 열쇠 하나(가칭 `OPENING_MISSED`, SUCCESS 구간)를 더하는 길이 있다 — R13f가 고른다.
- R13g: `throw_match`의 `moment_lines`를 지킴, 단골 사다리의 "지난번에는…"은 순간 줄이 아니라 판 · 사본의 글. T593 표에 새 판.
- R13k: 진짜 판에 가산을 얹을 때 **INTENT_DONE 줄을 첫 해냄 줄로 함께 쓴다**(T593 — 안 쓰면 실패). 첫 피 판 스물을 다시 볼 때 순간 줄을 둘지도 함께 고른다.
- 판 R17 ④의 견줌(R13f가 글을 씀): 연습에서 첫날 깃털을 ① 모자만 스쳐 ② 팔을 스쳐 ③ 큰 칼질 틈에 끝내 보고 결과판 끝 「…」 줄이 갈리는지, hat 시험 판에서 뜻대로 해냈을 때 그 줄이 "왜 더 받는지"를 알렸는지. 순간 줄이 안 서는 길은 결과판에 손님 말이 없다(D3) — 물음 글에 적는다.
