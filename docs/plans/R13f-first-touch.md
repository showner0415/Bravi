# 계획 R13f: 첫 피의 "첫 닿음" — 여는 수의 틀 + 연습의 시험 판 둘

- 계획 번호: R13f (여섯째 묶음 "의뢰 재미"의 덧계획) · 버전: v1 · 2026-12-21
- 개발 단계: CLAUDE.md 9장의 단계 밖 갈래(규칙 갈래 — 의뢰 재미 묶음). 어느 단계로도 넘어가지 않는다.
- 작업 나무: `C:\godot\bravi-r02b`, 가지 **`R13f-first-touch`**(`R13e-settle-line` d534618 위). **이 파일의 경로는 모두 이 나무 기준**(`C:\godot\bravi`가 아니다). 믿는 바탕 키: R13e 끝의 `-Full` OK 키(작업 0이 보고서 `docs/reports/R13e-settle-line.md`에서 옮김).
- 근거:
  - 로드맵 `docs/plans/R13-commission-play-roadmap.md` — "한눈에" 30행(R13f 줄 — 첫 피는 여는 수, 지정 부위는 맺는 수, 어긋나면 75 [S2 가]), E3 229~236행(뜻 · 셈 · 75의 돈 · 첫날과 첫선 · 차례와 다름 · 사연의 말), 6절 314행(R13f 완료 기준 ①~④ · UI 장 · `-Bots`), 7절 331~334행(판 R17 ③), W6 398행(한 판에 새 것 하나 — 덤 · 가산 · 첫 닿음, 덧조건 판에는 안 얹음).
  - 계획 R13d "다음 덧계획에 넘기는 것" 184행: T590에 "첫 닿음 칸이 있는 판에는 가산 0" 한 줄. 계획 R13e 161행: 75점 판의 아쉬움은 순간 열쇠 하나(가칭 `OPENING_MISSED`, SUCCESS 구간) 또는 결과판 줄 — R13f가 고름.
  - 굳은 사용자 결정(바꾸지 않음): 어긋나면 75(S2 가 — 첫 피의 뜻을 바꿈) · 1일차 에밀리오의 첫 피는 기본 판 그대로 · 이 계획은 틀 + 연습의 시험 판까지(진짜 판 0 — R13k) · 사연만으로 조건을 전부(5297 · T572) · 한 판에 새 것 하나(W6) · 칸이 빈 판은 한 줄도 다르게 돌지 않음.
  - 틀의 사실(이 계획이 Read · Grep으로 봄 — 2026-12-21, 이 나무):
    - `scripts/commission/first_blood_condition.gd`(74줄): 칸 `clean_parts` · `risky_parts`(머리) · `clean_score` 100 · `risky_score` 40 · `risky_graze_penalty`. `evaluate`(32~39행) = 첫 유효타 부위로 100/40, 머리 스침 감점. `explain`(42~55행), `describe`(18~22행), `_first_blood`(59~64행) · `_risky_grazes`(68~74행). 귀띔 · 공격 글 함수는 없다(기반 클래스의 빈 글).
    - 기반 `commission_condition.gd`: `opening_hint(record, hand_windup)`(45행 — **상대의 회수(빈틈) 동안 상태 글자 곁**, `opponent_view.gd` 1001~1009행이 조건마다 불러 첫 비지 않은 글) · `attack_note(record)`(50행 — 방금 판정된 내 공격 자리에 뜨는 글, `duel_scene.gd` 546~552행). 두 길 모두 조건 쪽 함수만 고치면 화면 코드 0줄로 선다(30KB 넘는 `opponent_view.gd` · `duel_hud.gd` 안 건드림).
    - 기록 `ATTACK`(`duel_record.gd` 30~37행): result `AttackResult { WHIFF, BLOCKED, GRAZE, HIT }` · part · `lunge` · `spiked`(송곳에 걸림 — result BLOCKED) · `dodged`(머리를 피함 — BLOCKED) · `meet`(&"hit"이면 맞받아 찌름 — 스침) · `rash`(섣부른 공격).
    - `MomentLine`(`moment_line.gd` 85줄): enum `Moment` 여덟(7행 — `FELL_ATTACKING`이 끝, 값 7) · `holds(record, intent: Resource)`(31행) — 본 조건을 못 본다. `Commission.moment_words`(`commission.gd` 84~92행)가 `entry.holds(record, intent)`를 부른다. 정산은 `DayState.finish_duel` 846~853행이 `moment_key` · `moment_line`을 싣고(덤 놓침의 반쯤 구간은 거름), 연습 결과판은 `ResultPanel.show_client_words`일 때 「…」 한 줄(R13e D3).
    - 돈(`data/economy_rules.tres` `tip_floor = 70` · `full_pay_score = 80`): 75 > 70이라 해냄 구간 · `success` 플래그가 서고 한마디는 `success_line` 쪽 — 아쉬움은 따로 말해야 한다(로드맵 E3 233행의 셈: 보수 94% · 팁 80%).
    - 쌍둥이 대본(`tests/twin_scripts.gd`): A = 칼 든 팔 스침 P번 → 칼 쪽 위(손/모자) 유효타, B = 몸통 스침 P번 → 몸통 유효타. **A의 첫 닿음은 칼 든 팔, B는 몸통** — 첫 닿음 부위가 이 둘이 아니면 두 대본 모두 75가 된다.
    - 바르톨로(`data/opponents/opponent_01.tres`): `aim_table` 없음(기본 9칸) · `posture_max = 9` · `sword_side = 0` · 버릇 하나(`habit_big_cut`). 귀띔 낱말 `HabitTests.HINT_WORDS[1] = "막히면"`.
    - 이 나무에서 **"opening"은 빈틈**이다(`OpponentData.opening_miss_limit` · `opening_hint` · 봇의 `-Opening`). 로드맵의 가칭 `opening_parts` · `opening_miss_score`를 그대로 쓰면 헷갈린다 — D1이 이름을 바꾼다.

## 목표와 범위

**확인할 결과**

1. **틀**: `FirstBloodCondition`에 칸 둘 — `first_touch_parts`(바란 첫 닿음 부위, 비면 지금 그대로) · `first_touch_miss_score`(기본 75). 판의 **첫 닿음**(내 공격이 처음 상대에 닿은 사건 — 스침 또는 유효타, 런지 · 맞받아 찌름 포함, 막힘 · 헛침 · 송곳 · 머리 피함은 닿음이 아님)이 바란 곳이 아니면 본 점수가 75로 깎인다(머리 유효타 40과 겹치면 낮은 쪽). 끝내는 유효타는 어디든.
2. **칸이 빈 판은 같음**: 칸이 빈 첫 피(지금의 모든 판)는 `describe` · `evaluate` · `explain` · 귀띔 · 공격 글이 글자까지 같고, 이벤트 골든 · 걷기 골든(`storygold*`) · 결과 사전이 같다. UI는 기대 목록만 다르다.
3. **알리는 곳 넷**: 카드 · 결투 화면의 조건 글("첫 칼은 다리에, 어긋나면 75점까지"), 결투 중 빈틈마다 상태 글자 곁의 귀띔("첫 칼은 다리에" — 첫 닿음 전에만), 첫 닿음 순간의 공격 글("첫 칼 — 바란 대로" / "첫 칼 — 어긋남(75점까지)"), 결과판 내역 한 줄. 75점 판의 아쉬움은 **순간 열쇠 `FIRST_TOUCH_MISSED`**(정산 말풍선 · 연습 결과판의 「…」)가 말한다.
4. **연습의 시험 판 둘**(에밀리오 × 01 바르톨로, 같은 손님 · 상대에 바란 곳만 다름): `r13f_touch_legs`(첫 칼은 다리에 — 쉬운 첫선의 꼴) · `r13f_touch_hand`(첫 칼은 손등에 — 칼 쪽 윗줄). 사연만으로 "첫 칼이 어디에"를 찾는다(T572).
5. **쌍둥이를 깸**: 두 시험 판 모두 게으른 손 대본 A · B에서 만점이 아니다(A 첫 닿음 팔 · B 몸통 → 75).
6. **봇 문**(판마다 60판, 1단): 아는 손 100점 ≥ 30 · 아는 손의 첫 공격(섣부른 것 빼고)이 바란 곳에 닿은 판 ≥ 30(E3 "첫날과 첫선" ③ — 첫 빈틈에서 닿음) · 아는 손 평균 30~150초 · 게으른 손 둘(팔 · 찌르기) 100점 ≤ 10.
7. **진짜 판 0**: `data/commissions` 트리에 `first_touch_parts`가 있는 판 0(T596이 표로 박음 — R13k가 고침). 1일차 에밀리오 `first_blood`는 0줄.

**범위 밖**: 진짜 판에 얹기(R13k — 첫 피 판 스물 다시 보기 · 3일차 뒤 · 흥정 판 제외), 지정 부위 · 그 밖의 조건에 첫 닿음(첫 피만), 결투 코어 · 뇌 · 판정 · 돈 코드(0줄 — 돈은 충족도를 거쳐서만 바뀐다), 30KB 넘는 화면 파일(0줄), 판 R17의 글(이 계획 뒤 메인), 2막 판(스토리 나무).

## 설계 결정 (결정 번호는 초안 — 작업 0이 빈 자리를 다시 본다)

- **D1 칸 · 첫 닿음의 뜻 · 셈**(결정 5431).
  - `FirstBloodCondition`의 `risky_graze_penalty`(15행) 아래에 칸 둘(주석은 한 줄씩, 까닭만):
    - `@export var first_touch_parts: Array[DuelTypes.Part] = []` — "비면 옛 첫 피 그대로(R13f 5431). 판의 첫 닿음이 이 가운데 하나여야 만점"
    - `@export var first_touch_miss_score := 75` — "첫 닿음이 어긋난 판의 본 점수 상한(S2 가 — 사용자가 고른 값)"
  - 이름: 로드맵 가칭 `opening_*` 대신 `first_touch_*` — 이 나무의 "opening"은 빈틈(근거 마지막 줄). 열쇠도 `FIRST_TOUCH_MISSED`.
  - 새 함수 둘(공개 — `MomentLine` · 테스트 · 봇이 부름):
    - `func first_touch(record: DuelRecord) -> Dictionary` — `record.events`를 차례로 보아 `type == ATTACK`이고 `result`가 `GRAZE` 또는 `HIT`인 첫 사건(부위는 가리지 않는다 — 모자 · 머리도 닿음). 없으면 `{}`. 런지(`lunge`) · 맞받음(`meet` &"hit" — 스침)은 결과가 스침 · 유효타라 저절로 들고, 송곳(`spiked`) · 머리 피함(`dodged`)은 결과가 BLOCKED라 저절로 빠진다(새 키를 안 읽음).
    - `func first_touch_missed(record: DuelRecord) -> bool` — `first_touch_parts`가 비지 않고, `first_touch(record)`가 비지 않고, 그 부위가 `first_touch_parts`에 없으면 참.
  - `evaluate`(32~39행): 39행 `return score` 앞에 `if first_touch_missed(record): score = mini(score, first_touch_miss_score)` — 머리 유효타(40) · 머리 스침 감점과 겹치면 낮은 쪽. 피를 못 본 판(0)은 그대로 0. `check_end`는 0줄(끝나는 때는 그대로 — 첫 유효타).
  - "닿음"에 모자를 넣는 까닭: 칼이 닿은 사건이고(모자 판에서 모자부터 치면 "다리 먼저"를 어긴 것), 첫 피의 "피"(유효타)와는 따로다. 시험 판에는 모자가 없다.
  - 되돌리기 쉬움: 칸 둘 · 함수 둘 · `evaluate` 한 줄 · 글 갈래(D2). 칸이 비면 새 함수 둘은 `first_touch_missed == false`라 모든 길이 옛 그대로.

- **D2 알리는 곳 — 조건 쪽 함수만**(결정 5432). 칸이 비면 모두 옛 글 그대로(빈 글이던 곳은 빈 글).
  | 자리 | 함수 | 칸이 있을 때의 글 |
  |---|---|---|
  | 카드 · 결투 화면 조건 줄 | `describe()` | `"첫 피 — 첫 칼은 %s에, 어긋나면 %d점까지. 피는 몸통·팔·손·다리 어디든, 머리는 감점."` (`%s` = 부위 이름을 `" · "`로 이음 — 하나면 "다리") |
  | 빈틈의 상태 글자 곁 | `opening_hint(record, _hand_windup)` 새로 씀 | 칸이 비거나 `record.ended`이거나 `first_touch(record)`가 비지 않으면 `""`, 아니면 `"첫 칼은 %s에"` |
  | 내 공격 자리 | `attack_note(record)` 새로 씀 | 칸이 비면 `""`. 기록의 마지막 `ATTACK`이 곧 첫 닿음일 때만(`record.events`에서 마지막 `ATTACK`의 자리와 첫 닿음의 자리가 같은 사건 — 자리로 견줌, `t`로 견주지 않음): 바란 곳이면 `"첫 칼 — 바란 대로"`, 아니면 `"첫 칼 — 어긋남(%d점까지)"`. 그 밖 `""` |
  | 결과판 내역 | `explain(record)` | 피를 본 판에서 유효타 줄(48~51행) 뒤 · 머리 스침 줄(52~54행) 앞에 한 줄: 바란 곳이면 `"첫 칼 — %s, 바란 대로"`, 어긋나면 `"첫 칼 — %s, 바란 곳(%s)이 아니라 %d점까지"`. 피를 못 본 판(45~47행)은 그대로 |
  - 로드맵 314행의 "조준 덧말"을 **빈틈의 귀띔**(`opening_hint`)으로 받는다: 플레이어가 칠지 말지 고르는 바로 그때(상대의 회수) 서고, 화면 코드 0줄이다(30KB 파일 안 건드림). 송곳 · 따라붙기 귀띔이 서는 빈틈에서는 그 귀띔이 앞선다(`opponent_view.gd` 990~1000행 — 그대로 둠).
  - `explain`의 유효타 줄("몸통에 유효타 — 100점")은 그대로 두고 첫 닿음 줄이 "까지"로 상한을 말한다 — 덧조건 감점 줄과 같은 꼴(항목 줄 + 깎는 줄).
  - `stagger_hint` · `end_moment` · `live_meter`는 0줄(게이지가 아니다).

- **D3 75점 판의 아쉬움 — 순간 열쇠 하나**(결정 5433).
  - `MomentLine.Moment`의 **끝에** `FIRST_TOUCH_MISSED`(값 8 — `.tres`의 정수 열쇠가 안 밀림). enum 이름은 그대로 `Moment`(엔진 전역 이름 `Key` 등을 피한 R13e의 이름).
  - `holds`에 셋째 인자 `conditions: Array = []`(기본값 — 기존 부름 · T592의 두 인자 부름이 그대로 돈다). `match`에 갈래 하나: 조건 가운데 `FirstBloodCondition`이 있고 `first_touch_missed(record)`가 참이면 참. 빈 기록은 31~33행이 이미 거짓.
  - `Commission.moment_words`(90행)의 `entry.holds(record, intent)` → `entry.holds(record, intent, conditions)`. 다른 줄 0.
  - 쓰는 구간은 **SUCCESS만**: 첫 닿음이 어긋난 판은 75 아니면 그 아래(머리 40 — 반쯤 구간은 판의 `partial_line`이 머리를 말한다). 75 > 팁 문턱 70이라 해냄 구간이다.
  - 결과판 줄만으로 하지 않는 까닭: 하루 모드의 결과판에는 손님 말이 안 서고(R13e D3) 정산 말풍선은 `success_line`("깔끔하오…")이라, 열쇠가 없으면 75점 판의 한마디가 칭찬이 된다(W1 참이 아닌 말).
  - 타입: `MomentLine`의 새 갈래는 `FirstBloodCondition`을 `is`로만 본다(결정 5265 — `Commission` · `MomentLine`을 함수 타입에 안 씀은 그대로, `conditions`는 `Array`).

- **D4 데이터 규칙**(결정 5434 — T596 · T572 · T593 · T590).
  - 칸이 있는 판(두 트리 `data/commissions` · `data/trials`): 본 조건이 `FirstBloodCondition` 하나 · `risky_graze_penalty == 0` · 덧조건 0 · 덤 0 · 가산(`intent`) 0 · 짝 0이고 남의 짝도 아님(W6 — 한 판에 새 것 하나) · `first_touch_parts`가 비지 않고 머리 · 모자 없음(E3 — 머리 지키기, 모자는 피가 아님) · `first_touch_miss_score == 75`(1~30일 값 — 31일 뒤를 바꿀지는 R13k) · 쌍둥이 대본 A · B가 만점 아님(`Twin.perfect` 거짓) · `moment_lines`의 첫 SUCCESS 줄이 `FIRST_TOUCH_MISSED`(D3 — 75점 판이 칭찬을 안 받게).
  - 쌍둥이 줄의 결과: 첫 닿음 부위가 칼 든 팔 하나(A) · 몸통 하나(B)인 판은 저절로 걸린다 — 시험 판이 다리 · 손등인 까닭. R13k에 넘김(아래).
  - **진짜 판 표**: `data/commissions`의 칸 있는 판 = `[]`(T596 상수 `REAL_TOUCH_TABLE` — R13k가 고침). 1일차 `first_blood`는 칸 0(첫날과 첫선 ①).
  - 사연(T572): `_cond_groups`의 첫 피 갈래에, 칸이 있으면 묶음 둘 — "첫 칼"(`FIRST_TOUCH_WORDS := ["첫 칼", "처음 닿", "처음 대"]`) · "첫 닿음 부위"(부위마다 `_part_words(part)` — 지정 부위와 같은 꼴, 거짓 낱말 걸러냄). 귀띔 문장 밖이어야 한다(기존 `_outside_hint`).
  - 순간 줄(T593 `_key_pairing`): `FIRST_TOUCH_MISSED`는 그 판에 칸 있는 `FirstBloodCondition`이 있어야 · SUCCESS 구간이어야. 돈 말("더 얹" 등) 금지는 기존 줄이 저절로 본다(INTENT_DONE 밖).
  - 가산(T590 `_rule_problems`, R13d 184행): 가산 판의 본 조건이 칸 있는 첫 피면 걸린다.

- **D5 시험 판 둘 · 봇 문**(결정 5435).
  - 같은 손님 · 같은 상대 · 같은 돈(에밀리오 × 01 바르톨로, `base_reward 45` · `tip_max 25` — `r13d_intent_spread`와 같은 바탕)에 **바란 곳만** 다르다 — 판 R17이 "부위가 생각을 바꿨나"를 깨끗이 견준다. 상대의 자세 칸 · 단은 데이터 그대로(1단 · 9칸).
  - 다리(`r13f_touch_legs`): 로드맵 E3 ②의 "쉬운 부위" 꼴 — 가운데 아랫줄. 손등(`r13f_touch_hand`): 칼 쪽 윗줄(모자 없는 상대 — CLAUDE.md 12장 "칼 든 손은 모자 없는 상대의 칼 쪽 상단 베기"). 몸통 · 칼 든 팔은 쌍둥이 B · A가 저절로 지켜 못 쓴다(D4).
  - 사연(문단 둘, 문단마다 110자 안 · 합 280자 안, 첫 문단은 `r13d_intent_spread`의 첫 문단 그대로 — 피 · 얼굴 · 귀띔 "막히면"):
    - 첫 문단(두 판 같음): `바르톨로 그 작자가 장터에서 내 이름을 더럽혔소. 피 한 방울이면 족하오. 얼굴은 건드리지 마시오. 공격이 자꾸 막히면 크게 휘두른다 하오.`
    - 다리 둘째 문단: `그자는 장터에서 제 걸음을 자랑하오. 첫 칼은 그 다리에 대 주시오. 피는 어디서 봐도 좋소만, 첫 칼이 딴 데 닿으면 값을 덜 치르겠소.`
    - 손등 둘째 문단: `그자는 장터에서 손가락질로 나를 놀렸소. 첫 칼은 그 손등에 대 주시오. 피는 어디서 봐도 좋소만, 첫 칼이 딴 데 닿으면 값을 덜 치르겠소.`
    - "피는 어디서 봐도 좋소만"이 여는 수(첫 칼)와 맺는 수(피)를 가른다(E3 "차례와 다르다" — 끝 부위를 두지 않음). "값을 덜 치르겠소"는 75의 돈(보수 94% · 팁 80%)에 참.
  - 한마디: `success_line` · `decline_line` · `fail_line` · `partial_line`은 `r13d_intent_spread.tres` 53~56행 그대로(`partial_line`은 머리 유효타 — 첫 닿음이 어긋나도 40은 머리뿐이라 참). 순간 줄 하나(SUCCESS · `FIRST_TOUCH_MISSED`):
    - 다리: `피는 봤다더군. 허나 첫 칼이 다리가 아니었다니, 그 대목만은 아쉽소.`
    - 손등: `피는 봤다더군. 허나 첫 칼이 손등이 아니었다니, 그 대목만은 아쉽소.`
    - 전해 들은 꼴("봤다더군" — R13e design D1), 숫자 · 돈 말 · "뜻대로" 없음. SUCCESS 구간의 어긋남은 늘 몸(머리 밖) 유효타로 끝난 75라 "피는 봤다"가 참.
  - 그 밖의 칸: `haggle_min_stars` · `reputation_effect`는 `r13d_intent_spread`와 같게(연습은 흥정 · 평판이 안 돈다). `intent` · `extra_order` · `modifiers` 없음.
  - **봇 문**(판마다 60판 × 손 셋, 모두 `-Opening 3 -Nine -Runs 60 -Early 0.2`, `-Tier` 없음 = 1단 — R13d 걸음과 같은 셈):
    | 이름 | 의뢰 | 손 | 문 |
    |---|---|---|---|
    | `r13flegs` | `res://data/trials/r13f_touch_legs.tres` | `-Counter low -Finisher low`(아는 손) | `touch` full ≥ 30 · first_try ≥ 30 · 평균 30~150초 |
    | `r13flegsarm` | 같음 | `-Counter arm -Finisher top`(대본 A의 손) | full ≤ 10 |
    | `r13flegsthrust` | 같음 | `-Counter thrust`(대본 B의 손) | full ≤ 10 |
    | `r13fhand` | `res://data/trials/r13f_touch_hand.tres` | `-Counter hand -Finisher top`(아는 손) | full ≥ 30 · first_try ≥ 30 · 평균 30~150초 |
    | `r13fhandarm` | 같음 | `-Counter arm -Finisher top` | full ≤ 10 |
    | `r13fhandthrust` | 같음 | `-Counter thrust` | full ≤ 10 |
  - `first_try`의 뜻: 그 판에서 **섣부른 공격(`rash`)이 아닌 첫 `ATTACK`**이 스침 · 유효타이고 그 부위가 바란 곳 — 바란 곳이 그 상대 · 단의 첫 빈틈에서 닿는다는 증거(E3 ③). 빈틈의 확률로 닫힌 빈틈에 막힌 판도 빠지니 문(≥ 30/60)은 그 몫을 품는다.
  - **문을 못 넘으면**(위임 — 사용자 지시): 값 · 판정 · 문을 바꿔 맞추지 않는다. 메인이 그 판의 바란 곳을 닿게 하는 상대를 `data/opponents`에서 훑어(가운데 아랫줄 · 칼 쪽 윗줄을 막는 `aim_table` · 가림 · 머리 지키기가 없는 상대 — 봇 걸음 하나씩 더) 후보 표를 만들어 **멈추고 사용자에게 가져간다**. 한 판만 못 넘으면 넘은 판 하나로 판 R17을 열어도 되는지도 함께 묻는다.

## 작업 0에서 볼 것 (메인)

1. 바탕: `git -C C:\godot\bravi-r02b log -1 --format=%h R13f-first-touch`가 d534618(또는 그 위의 계획 커밋)인지. R13e 보고서에서 `-Full` OK 키를 옮겨 이 파일 머리에 적는다.
2. 번호: 두 나무(`C:\godot\bravi-r02b` · `C:\godot\bravi-096e2`)의 `docs` · `tests` · `scripts`를 `\b543[1-5]\b` · `\bT59[5-7]\b`로 Grep — 결정 번호 · 시험 번호로 쓰인 줄 0이면 이 계획은 **5431~5435 · T595 · T596 · T597**. 먼저 쓰였으면 다음 빈 번호로 이 파일과 지시문을 바꾼다(T588은 R13g 몫이라 쓰지 않는다).
3. 새 이름 0줄 Grep(두 나무, `docs/` 밖): `first_touch` · `FIRST_TOUCH` · `first_touch_tests` · `r13f_touch` · `REAL_TOUCH_TABLE` · 봇 걸음 이름 `r13f`(`verify.ps1`) · 봇 줄머리 `touch,`(`duel_stats.gd` · `verify.ps1`) · UI 장 이름 `duel-first-touch`. 그리고 `tests/impact.psd1`에 `touch`가 든 줄기 0(새 파일 이름 `first_touch_tests`가 표 검사에 안 걸림 — 2026-12-21 Grep 0).
4. 기존 시험의 걸림: ① `tests/moment_tests.gd`가 열쇠 수를 박는지(`Moment.keys().size()` · `Moment.size()` · `== 8` · "여덟" Grep) — 박으면 그 줄을 9로 · 이름을 "열쇠 아홉"으로 바꾸는 한 줄을 작업 6에 더한다. ② `FirstBloodCondition.new()`의 `describe()` · `explain` 글을 문자열로 단언하는 시험(`"첫 피 — 유효타만 본다"` · `"에 유효타 — "` Grep) — 칸이 빈 판이라 그대로여야 한다(바뀌면 D1 · D2 구현이 틀림). ③ `disarm_tests.gd` 272행의 "[⑫] 다른 조건의 opening_hint · attack_note가 빈 값" 목록에 `FirstBloodCondition`이 있는지 — 칸이 빈 인스턴스면 빈 글이라 그대로 통과.
5. 돈: `scripts/economy/day_state.gd`의 `payout`(139~147행만 Read)으로 `payout(75, 45, 25)`를 셈해 적는다(어림 — 보수 42 · 팁 20). `haggle_min_stars`의 뜻(`commission.gd` 31~32행)을 보아 시험 판에 `r13d_intent_spread`의 값(3)을 그대로 둬도 연습에 영향이 없는지(연습은 흥정을 안 돈다 — `practice` 길에서 `haggle` Grep).
6. 닿는가(E3 ③의 미리 보기): 바르톨로 1단의 공격이 가운데 아랫줄 · 칼 쪽 윗줄을 송곳 가림(`cover`) · 머리 지키기로 막는지 — `opponent_01.tres`에서 `cover` · `spike` · `head` Grep, 그리고 9칸 → 부위 기본 표(`scripts/duel/`에서 `func part_at` 또는 `aim_table` 쓰는 함수 Grep)에서 가운데 아래 = 다리 · 칼 쪽(`sword_side = 0`) 위 = 칼 든 손인지. 막는 것이 보이면 봇을 돌리기 전에 그 판의 상대를 바꿀 후보를 적어 둔다(D5 "못 넘으면").
7. 글: D5의 문단 넷 · 순간 줄 둘의 글자 수를 센다 — 문단 ≤ 110(T601 평균 넘김의 여유가 0이라 넘기면 실패한다), 사연 ≤ 280, 순간 줄 ≤ 56. 귀띔 문장(첫 문단의 "막히면" 문장) **밖에** "피" · "얼굴" · "첫 칼" · 부위 낱말("다리에" / "손등")이 있는지, `PART_FALSE`(`story_words_tests.gd` 46행)에 걸리는 낱말("다리를 건너" 등)이 없는지. "손가락질"이 `PART_WORDS[4]`에 안 걸림(손등 판은 "손등"으로 듦)을 손으로 맞춘다.
8. UI 장의 기대: 시험 판 목록을 쓰는 장(`tests/ui_shots.gd`에서 `TRIAL` · `load_trials` · `_select` Grep — R13d는 시험 판 셋을 더했을 때 `select` 하나만 달랐다)을 보아 바뀔 장의 목록을 정한다. 기대는 **`select` 하나 + 새 장 둘(NEW)**. 다른 장이 바뀔 공산이 보이면 까닭과 함께 목록에 더한다.
9. 스토리 나무 견줌(읽기만): `git -C C:\godot\bravi-096e2 log --oneline -3 -- scripts/commission/first_blood_condition.gd scripts/commission/moment_line.gd scripts/commission/commission.gd tests/story_words_tests.gd tests/moment_tests.gd tests/intent_tests.gd tests/score_script_tests.gd tests/duel_stats.gd tests/verify.ps1 tests/ui_shots.gd tests/run_tests.gd tests/impact.psd1` — 그쪽이 갈림점 뒤로 고친 파일을 보고서 "합칠 때"에 한 줄(이쪽은 칸 · 갈래 · 줄 더하기라 줄 단위로 합침).

## 작업 목록

구현은 implementer(Sonnet) 세 번: **ㄱ1**(틀 — 조건 · 열쇠 · 한 줄) → 메인 가져오기 → **ㄱ2**(시험 판 · 테스트) → **ㄱ3**(봇 도구 · UI 장) → 메인 확인 ①~③. 지시문에 **"어느 줄 뒤 · 몇 탭"을 그대로** 옮긴다(R13d에서 새 블록이 한 칸 깊어 파스 오류). 30KB 넘는 파일은 읽지 않는다(`ui_shots.gd`는 아래 줄 범위만, `day_state.gd`는 작업 0 ⑤의 139~147행만 — 메인).

지시문에 함께 넘길 것(겪은 것):
- ① GDScript enum 이름은 엔진 전역 이름(`Key` · `Error` · `Side` 등)을 피한다 — 이 계획은 새 enum이 없고 `Moment`의 끝에 값 하나만 더한다.
- ② 제 클래스 이름 · `Commission` · `MomentLine`을 함수의 인자 · 반환 타입에 쓰지 않는다(결정 5265 — `holds`의 새 인자는 `Array`).
- ③ 새 테스트가 "상태가 안 만들어지면 통과"하는 조건부 단언을 쓰지 않는다 — 단언할 상태(빈틈 상태 · 첫 닿음이 있음 · 사본에 규칙 어김이 0)를 **먼저 단언**하고 그 위에서 본다.
- ④ `class_name`이 없는 스크립트(`settlement.gd` 등)는 `preload` 상수로 쓴다(`moment_tests.gd` 머리의 꼴).
- ⑤ 로드한 자원은 고치지 않는다 — 사본(`duplicate`)에 칸을 넣는다(`moment_tests.gd`의 `_load_copy` 꼴).
- ⑥ 새 이름은 쓰기 전에 Grep(작업 0 ③과 같은 목록).

| # | 대상 | 할 일 | 완료 확인 |
|---|---|---|---|
| 1 (ㄱ1) | `scripts/commission/first_blood_condition.gd` | D1 · D2: 15행 뒤에 빈 줄 없이 칸 둘(주석 한 줄씩, **0탭**). `describe`(18~22행) 첫 줄에 `if not first_touch_parts.is_empty():`(1탭) — 몸 2탭, D2 표의 글을 돌려줌. `evaluate` 39행 `return score`(1탭) 앞에 D1의 두 줄(1탭 · 2탭). `explain` 51행(`lines.append(... clean_score ...)`, 2탭) 뒤 · 52행(`var grazes`, 1탭) 앞에 D2의 첫 닿음 줄 블록(`if` 1탭, 안쪽 2~3탭). 64행(`_first_blood` 끝 `return {}`) 뒤 빈 줄 둘 다음에 `first_touch` · `first_touch_missed` · `opening_hint` · `attack_note`(함수 몸 1탭, 루프 몸 2탭, if 몸 3탭). 부위 이름은 `DuelTypes.PART_NAMES`, 여럿이면 `" · ".join(...)`(작은 도우미 하나 — 파일 끝, 0탭). 머리 주석 3~4행은 고치지 않는다 | 가져오기 OK(아래) |
| 2 (ㄱ1) | `scripts/commission/moment_line.gd` | 7행 enum 끝에 `, FIRST_TOUCH_MISSED`(한 줄 그대로 — 값 8). 31행 `func holds(record: DuelRecord, intent: Resource) -> bool:` → `func holds(record: DuelRecord, intent: Resource, conditions: Array = []) -> bool:`. 61행(`return _last_hit_situation(...) == ... IN_ATTACK`, 3탭) 뒤 · 62행(`return false`, 1탭) 앞에 갈래(`Moment.FIRST_TOUCH_MISSED:` **2탭**, 몸 3탭 — `for c in conditions:` · `if c is FirstBloodCondition and (c as FirstBloodCondition).first_touch_missed(record):` · `return true` 4~5탭, 루프 뒤 `return false` 3탭). 3행 머리 주석 끝에 " · R13f 5433" | 가져오기 OK |
| 3 (ㄱ1) | `scripts/commission/commission.gd` | 90행의 `entry.holds(record, intent)` → `entry.holds(record, intent, conditions)`. 다른 줄 0 | 가져오기 OK |
| — | 메인 | `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-r02b\tests\check.ps1 -Turn rules -Base HEAD -Head HEAD -Tests moment_tests -Budget 450` | `CHECK: OK`(enum 끝 · 셋째 인자가 가져와지고 T592~T594 그대로) |
| 4 (ㄱ2) | 새 `data/trials/r13f_touch_legs.tres` · `r13f_touch_hand.tres` | `r13d_intent_spread.tres`(57줄)를 바탕으로: `4_intent` ext_resource · `intent_spread` sub_resource · `intent = …` 줄을 뺌, 조건 sub_resource에 `first_touch_parts = Array[int]([5])`(손등 판은 `[4]`) — `first_touch_miss_score`는 기본이라 안 적음, 순간 줄 셋을 D5의 하나로(`key = 8`, `band`는 기본 SUCCESS라 안 적음), `dialogue`를 D5의 두 문단으로(줄바꿈 하나), `load_steps`를 ext · sub 수에 맞춤. 한마디 넷 · 돈 · 상대 · 무대 · 초상은 그대로 | T596 · T572 · T593 PASS |
| 5 (ㄱ2) | `tests/story_words_tests.gd` | ① 65행 뒤에 `const FIRST_TOUCH_WORDS := ["첫 칼", "처음 닿", "처음 대"]`(0탭, 주석 한 줄 "첫 닿음(R13f 5434)") ② `_cond_groups`의 첫 피 갈래 119행 뒤(118~119행 `if … risky_graze_penalty`와 같은 깊이 **2탭**): `var ft := (cond as FirstBloodCondition).first_touch_parts` · `if not ft.is_empty():` → `out.append(_group("첫 칼", FIRST_TOUCH_WORDS))` · 부위마다 `out.append(_group("첫 닿음 부위", _part_words(int(p)), false, true))` ③ 반증 (m): 406행 뒤 · 407행 `return` 앞(1탭) — `r13f_touch_legs`에서 "첫 칼" 문장을 `_drop_sentences`로 뺀 글이 `"첫 칼"`로 걸림(바탕 판이 없으면 `errs.append` 후 돌아감 — 400~402행 꼴). 이름 줄(73행)의 "반증 열"은 그대로 | T572 PASS(빠진 판 수 그대로 + 시험 둘 0) |
| 6 (ㄱ2) | `tests/moment_tests.gd` · `tests/intent_tests.gd` | moment: `_key_pairing`의 519행(`out.append("%s: 져 주기 판이 아니다" % tag)`, 4탭) 뒤에 갈래 `MomentLine.Moment.FIRST_TOUCH_MISSED:`(**2탭**) — 칸 있는 `FirstBloodCondition`이 없으면 "%s: 첫 닿음 판이 아니다", `band != SUCCESS`면 "%s: FIRST_TOUCH_MISSED는 SUCCESS 구간". 반증 425행 뒤(1탭): 깃털 사본에 FIRST_TOUCH_MISSED 줄 → 걸림. 작업 0 ④ ①이 열쇠 수 단언을 찾았으면 그 줄을 9로. intent: `_rule_problems`의 362행(`var cond: …`, 1탭) 뒤에 두 줄(1탭 · 2탭) — 칸 있는 첫 피면 `"첫 닿음 판에 가산을 얹었다(W6)"`. 반증 343행 뒤(1탭): `_load_copy(SPREAD_PATH)`의 사본이 `_rule_problems` 0임을 **먼저 단언**한 뒤, 조건을 `first_touch_parts = [LEGS]`인 새 `FirstBloodCondition` 하나로 바꾼 사본이 걸림 | T590 · T593 PASS |
| 7 (ㄱ2) | `tests/score_script_tests.gd` | 614행(마지막 `rows.append(_row_i(intent_big, …))`, 1탭) 뒤 · 615행 `return rows` 앞에 주석 한 줄 + 줄 다섯(모두 `win`, `_row`): legs "다리 먼저"(다리 스침 둘 → 몸통 유효타, 100) · "팔 먼저"(팔 스침 → 다리 스침 → 몸통 유효타, 75) · "다리 먼저 머리로"(다리 스침 → 머리 유효타, 40) / hand "손등 먼저"(손 스침 → 몸통 유효타, 100) · "몸통 먼저"(몸통 스침 → 손 스침 → 몸통 유효타, 75). 18행 `ROW_COUNT` 215 → **220**, `KIND_COUNT` 그대로 | T490 PASS |
| 8 (ㄱ2) | 새 `tests/first_touch_tests.gd` | **T595 틀**(이름 "첫 닿음: 칸이 비면 그대로 · 첫 닿음의 뜻 · 셈 · 글 · 순간 열쇠 · 돈"): ① 칸이 빔 — 기본 `FirstBloodCondition`의 `describe()`가 옛 글(`"첫 피 — 유효타만 본다. 상대의 몸통·팔·손·다리에 유효타 한 번. 머리를 치면 감점."`), 아래 ②의 기록 가운데 여섯(다리 먼저 · 팔 먼저 · 런지 먼저 · 팔 먼저 → 머리 · 닿음 없음 · 모자 먼저)에서 기본 인스턴스의 `evaluate` · `explain`이 옛 셈 그대로(100 · 100 · 100 · 40 · 0 · 100과 옛 줄 — 기대 값을 글로 박음), `opening_hint` · `attack_note` 빈 글, `first_touch_missed` 거짓 ② 뜻 — 칸 `[LEGS]` 사본으로 대본 기록: 다리 스침 → 몸통 HIT 100 · 팔 스침 먼저 75 · 막힘(팔) → 다리 스침 100 · 송곳 걸림(`spiked`, BLOCKED) → 다리 100 · 머리 피함(`dodged`, BLOCKED) → 다리 100 · 헛침 → 다리 100 · 런지 스침(팔, `lunge`) 먼저 75 · 맞받음(`meet` &"hit", 몸통 스침) 먼저 75 · 모자 스침 먼저 75 · 팔 먼저 → 머리 HIT 40 · 다리 먼저 → 머리 HIT 40 · 닿음 없이 시간 초과 0 · 첫 닿음이 곧 다리 HIT 100 · `first_touch_miss_score = 60` 사본에서 팔 먼저 60 ③ 글 — `explain` 줄(바란 대로 / 바란 곳(다리)이 아니라 75점까지), `describe`, `opening_hint`(첫 닿음 전 "첫 칼은 다리에" · 뒤 "" · 끝난 기록 ""), `attack_note`(첫 닿음 사건 직후의 기록 / 둘째 ATTACK 뒤 "" — `record.events.slice(0, i + 1)` 꼴, `disarm_tests.gd` 838행) ④ 순간 열쇠 — `MomentLine`(FIRST_TOUCH_MISSED)의 `holds`: 어긋난 기록 + 시험 판 조건 → 참, 바란 대로 → 거짓, 셋째 인자 없음 → 거짓, 빈 기록 → 거짓 ⑤ 돈 — 메모리 `DayState`에 시험 판 사본(`moment_tests.gd`의 `_day_of` · `_economy` · `_fight` 꼴): 팔 먼저 → 몸통 기록의 결과 사전 `score == 75` · `success` 참 · 보수 · 팁이 `payout(75, 45, 25)`와 같음 · `moment_key == "first_touch_missed"` · `Settlement.reaction_words`가 D5의 줄 / 다리 먼저 기록은 100 · `moment_key` 없음 · `success_line`. **T596 데이터 규칙**(두 트리): D4 전부 — 칸 있는 판마다 규칙 어김 0, 진짜 판 표 `REAL_TOUCH_TABLE: Array[String] = []`와 같음, 시험 판 ≥ 2, 쌍둥이 대본 A · B(`Twin.perfect(c.conditions, c.modifiers, events, c.intent)` — `twin_alarm_tests.gd` 184행 꼴) 만점 아님 + 아는 손 대본(바란 곳 스침 P번 → 바란 곳 유효타)은 만점(**먼저 단언** — 시험 판이 해낼 수 있는 판), INFO 줄 판마다(부위 · 75 · A/B 점수). 반증 다섯이 걸림: 덧조건을 얹은 사본 · 가산을 얹은 사본 · 머리를 바란 사본 · 순간 줄을 뺀 사본 · `first_touch_miss_score = 70` 사본. **T597 화면**: ① 연습 결과판(`intent_tests.gd` 438~448행 · `moment_tests.gd` 601~616행 꼴) — 다리 판 어긋난 기록: 내역에 첫 닿음 줄과 「순간 줄」, 셈 높이 ≤ 290(폭 740) / 바란 대로 기록: 첫 닿음 줄만, 「」 없음 ② 카드 — 두 시험 판의 `SelectScript.condition_lines(c) <= SelectScript.COND_LINES`(`intent_tests.gd` 415행 꼴) ③ 빈틈의 귀띔 — 시험 판 코어를 회수 상태로 두고(`disarm_tests.gd` 680~690행의 코어 짓기 꼴 · `opponent_states.gd` `put`) **`core.brain.state == RECOVERY`를 먼저 단언**한 뒤 `OpponentView.recovery_hint_of(core) == "첫 칼은 다리에"`, 기록에 다리 스침 ATTACK을 더하면 `""`, 진짜 `first_blood`로 지은 같은 꼴의 코어는 `""` | T595 · T596 · T597 PASS |
| 9 (ㄱ2) | `tests/run_tests.gd` · `tests/impact.psd1` | `TEST_FILES` 115행(`"res://tests/moment_tests.gd",`) 뒤에 `"res://tests/first_touch_tests.gd",`(1탭). `TestChunks` D(87행) 끝 `'moment_tests'` 뒤에 `'first_touch_tests'`. Rules의 `commissions`(38행) · `trials`(39행) 두 줄의 `Tests` 끝에 `'first_touch_tests'`(새 줄을 만들지 않는다), `trials`의 `Ui` 끝에 `'duel-first-touch-hint', 'duel-first-touch-result'` | `check.ps1`이 새 파일을 고름 |
| 10 (ㄱ3) | `tests/duel_stats.gd` · `tests/run_duel_stats.ps1` | `touch,` 줄(D5): 84행 뒤에 셈 칸(`_ft_runs` · `_ft_on` · `_ft_first_try` · `_ft_missed` · `_ft_full` · `_ft_score_sum`, 0탭). 477행(`_int_score_all = 0`)과 같은 깊이로 그 뒤에 0으로 되돌림. 699~707행(가산 블록)과 같은 깊이(2탭)로 707행 뒤 · 708행(`_topples.append`) 앞에 블록: `_conditions`에서 칸 있는 `FirstBloodCondition`을 찾으면 판마다 셈(첫 닿음이 바란 곳 · `rash`가 아닌 첫 `ATTACK`이 스침/유효타이고 바란 곳 · `first_touch_missed` · `score == 100` · 점수 합). `_print_intent` 끝(903행) 뒤 빈 줄 둘 다음에 `_print_touch(name, kind, opening, tag)`(0탭 — 칸 있는 첫 피가 없으면 아무것도 안 찍음): `touch,<name>,<kind>,opening=<label><tag>,parts=<부위 번호 · >,runs=..,on=..,first_try=..,missed=..,full=..,mean=..`. 512행(`_print_intent(…)`) 뒤에 같은 깊이로 `_print_touch(name_tag, variant[0], label, comm_tag + tail_tag)`. 머리 주석 22행 뒤에 한 줄. `run_duel_stats.ps1` 39행 뒤에 ASCII 주석 한 줄(`# plan R13f: a commission whose first-blood condition has first touch parts also prints one "touch," line ...; not given, lines are as before.`). 칸 없는 의뢰의 줄은 모두 옛 그대로 | `-DryRun` OK, 옛 걸음 줄 그대로 |
| 11 (ㄱ3) | `tests/verify.ps1` | 걸음 여섯(D5 표) — 이름 표(121행 줄 끝, 지금 마지막 이름 뒤) · 인자 표(556행 `r13b2lace2 = …` 뒤 · 557행 `}` 앞, 주석 한 줄 `# Plan R13f decision 5435: first touch trials (knowing hand, lazy arm / thrust hands); not in the -Stats list.`) · 출력 줄(668행 뒤, 같은 꼴로 `'^(stat|score|touch),'`) | `-DryRun` OK |
| 12 (ㄱ3) | `tests/ui_shots.gd` | 55행 뒤에 상수 하나(`const R13F_LEGS := "res://data/trials/r13f_touch_legs.tres"`, 0탭). 204행(`["settle-moment-feather", …]`, 2탭) 뒤 · 205행 `]` 앞에 주석 한 줄 + `["duel-first-touch-hint", _duel_first_touch_hint], ["duel-first-touch-result", _duel_first_touch_result],`(2탭). 함수 둘은 파일 끝(0탭): hint — `_duel(R13F_LEGS)` · `States.put(core, DT.OpponentState.RECOVERY, <상대의 첫 공격>, 0.3, DT.Distance.ENGAGE)` · `_display_time` · `_update_views`(1156~1163행 `_duel_sig_out` 꼴), 상태 글자 곁 "첫 칼은 다리에" / result — `_duel_intent_result`(1218~1228행) 꼴로 팔 스침 → 다리 스침 … → 몸통 유효타 기록(75)을 `show_result(core, load(R13F_LEGS))` | UI 장 PNG 둘이 섬 |

## 확인 (메인 — 모두 `C:\godot\bravi-r02b`에서 전경, `PARTIAL`이면 같은 명령을 다시)

| # | 명령 | 기대 요약 |
|---|---|---|
| ① | ㄱ2 · ㄱ3 뒤 `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-r02b\tests\check.ps1 -Turn rules -Budget 450` | `CHECK: OK`(`scripts/*`가 바뀌어 전부를 고른다) — T595 · T596 · T597 · T490(220줄) · T572 · T590 · T592 · T593 · T594 · T582(그대로 32 · 27 — 진짜 판 0줄) · T601 · T117 PASS, 이벤트 골든 · `storygold` · `storygold100` SAME(판정 코어 0줄 · 진짜 판 0줄), UI는 **`select` 하나만 다름**(작업 0 ⑧의 목록) · 새 장 둘 NEW. 목록 밖의 장이 다르면 FAIL로 보고 까닭을 본다. UI의 글 기록은 결과판 내역 · 말풍선 글이 바뀌어도 SAME일 수 있다 — 화면은 ②가 본다 |
| ② | `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-r02b\tests\check.ps1 -Turn rules -Base HEAD -Head HEAD -Ui duel-first-touch-hint,duel-first-touch-result,select -Shots C:\godot\.bravi-r13f-shots -Budget 450` | PNG를 새 sonnet 에이전트에게 경로와 볼 것을 주고 판정 줄만 받는다(`select`는 이름에 든 장을 다 고르니 `select` 장 하나만 넘긴다): "빈틈의 상태 글자 곁 '첫 칼은 다리에'가 잘리지 않고 다른 글과 안 겹침 · 결과판의 '첫 칼 — 칼 든 팔, 바란 곳(다리)이 아니라 75점까지' 줄과 「…」 줄이 패널 안이고 '결투 시간' 앞 · 연습 목록에 에밀리오 판 둘이 더 섬(조건 글이 칸 안)" |
| ③ | `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-r02b\tests\check.ps1 -Turn rules -Base HEAD -Head HEAD -Bots r13flegs,r13flegsarm,r13flegsthrust,r13fhand,r13fhandarm,r13fhandthrust -Budget 450` | 걸음마다 OK, `touch,` · `score,` · `stat,` 줄로 D5의 봇 문(아는 손 full ≥ 30 · first_try ≥ 30 · 평균 30~150초 / 게으른 손 full ≤ 10). 못 넘는 판은 D5 "못 넘으면"(멈추고 사용자에게) |
| ④ | 문서 커밋 앞 `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-r02b\tests\check.ps1 -Turn rules -Full -Budget 450` | `CHECK: OK`(R13g의 믿는 바탕 키) |

- `-Long`은 안 돈다(날 목록 · 진짜 판 0줄 — 걷기 골든은 ①의 `storygold*`가 본다).
- 로그 · 찍기 폴더는 나무 밖. 커밋은 계획 · 코드/데이터/테스트(ㄱ1~ㄱ3 한 커밋) · 문서로 나눈다.
- 문서 커밋(메인): `docs/DECISIONS.md` 5431~5435, `docs/rules/commissions.md` — 첫 피 절에 "첫 닿음"(칸 둘 · 뜻 · 75 · 알리는 곳 넷 · 순간 열쇠 · 데이터 규칙 D4 · 시험 판 둘 · 봇 문 · 진짜 판 0 — R13k), 필드 표에 칸 한 줄, "순간의 한마디" 절의 열쇠 표에 `FIRST_TOUCH_MISSED` 한 줄, `docs/PROGRESS.md`, 보고서 `docs/reports/R13f-first-touch.md`(봇 표 · 글자 수 · 75의 돈 셈 · 합칠 때 · 판 R17에 넘길 것), HANDOFF(다음은 R13g · 판 R17은 메인이 지어 열어 둠).

## 완료 기준

1. 칸이 빈 판은 같음: 이벤트 골든 · `storygold*` SAME, UI는 `select`만 다름, T595 ① PASS, 판정 · 뇌 · 코어 · 돈 · 화면 코드 0줄(diff로 `scripts/duel/` · `scripts/ai/` · `scripts/economy/` 0줄).
2. 첫 닿음의 뜻(E3)을 대본으로 못 박음 — 런지 · 맞받음 · 막힘 · 송곳 · 머리 피함 · 모자 · 머리 유효타와 겹침(T595 ②), 75점 판이 정산 · 연습 결과판에서 아쉬움을 말함(T595 ⑤ · T597 ①).
3. 데이터 규칙 T596 PASS — 진짜 판 0, 시험 판 둘이 쌍둥이 대본 A · B를 깸(만점 아님), 아는 손 대본은 만점. T572(사연에 "첫 칼" · 부위) · T590(가산과 안 쌓임) · T593(순간 줄의 짝) PASS.
4. 봇 문(확인 ③): 판마다 아는 손 100점 ≥ 30/60 · 첫 공격이 바란 곳에 닿은 판 ≥ 30/60 · 평균 30~150초, 게으른 손 둘 100점 ≤ 10/60 — 또는 D5 "못 넘으면"대로 멈추고 사용자에게 넘김.
5. 화면: 확인 ②의 눈 판정 통과(귀띔 · 결과판 · 연습 목록).
6. `-Full` OK.

## 위험

- **W1 귀띔이 안 보임**: 빈틈의 귀띔은 송곳 · 따라붙기 귀띔이 서는 빈틈에서는 밀린다(D2). 바르톨로 1단에는 송곳이 없어(작업 0 ⑥) 시험 판에서는 늘 선다. 진짜 판에서 송곳 상대에 얹을 때는 R13k가 본다(카드 · 조건 글 · 사연이 따로 말하므로 귀띔이 밀려도 조건은 찾는다).
- **W2 손등 판이 문을 못 넘음**: 손 노림은 칼 쪽 윗줄이고 손의 예비가 길어(`hand_windup`) 첫 빈틈에서 늦을 수 있다. 값 · 문을 바꾸지 않고 D5 "못 넘으면"으로 — 다리 판 하나로 판 R17을 열지 사용자에게 묻는다.
- **W3 기존 시험이 흔들림**: 기본 인스턴스는 모든 길이 옛 그대로라야 한다(T595 ①). `holds`의 셋째 인자는 기본값이라 T592의 두 인자 부름이 그대로 돈다. 열쇠 수를 박은 시험은 작업 0 ④가 찾는다.
- **W4 모자를 닿음으로 셈**: 모자 판에 첫 닿음을 얹으면 모자부터 친 판이 어긋남이 된다 — 지금은 T596이 "모자 판(`opponent_wears_hat`)에 첫 닿음"을 막지 않는다. 진짜 판 0이라 이 계획에서는 일이 없고, R13k가 모자 판에 얹을 때 고른다(다음에 넘김).
- **W5 합칠 때**: `first_blood_condition.gd` · `moment_line.gd` · `commission.gd` · 테스트 표 · `verify.ps1` · `duel_stats.gd`는 스토리 나무에도 있다(작업 0 ⑨). 칸 · 갈래 · 줄 더하기라 줄 단위로 합친다.

## 사용자 결정 필요

- **없음.** 75 · 첫날 · 범위(틀 + 시험 판)는 굳은 결정이고, 이름(`first_touch_*`) · 순간 열쇠 · 시험 판 둘의 부위와 사연 · 봇 문은 로드맵 E3 · 6절 R13f 줄과 메인 위임 안에서 정했다. 봇 문을 못 넘으면 그때 멈추고 상대 후보 표와 함께 묻는다(D5).
- 결정 번호 초안: 5431 칸 · 첫 닿음의 뜻 · 셈(D1) / 5432 알리는 곳 — 조건 쪽 함수만(D2) / 5433 순간 열쇠 FIRST_TOUCH_MISSED(D3) / 5434 데이터 규칙(D4) / 5435 시험 판 둘 · 봇 문(D5).
- 다음 단계로 넘어가는 결정은 없다.

## 스토리 갈래에게 (알림 — 이 계획은 스토리 나무를 고치지 않는다)

- 새 칸 `FirstBloodCondition.first_touch_parts` · `first_touch_miss_score`(첫 닿음 — 어긋나면 75)는 비면 아무것도 안 바뀐다. 이 나무의 T596은 칸 있는 진짜 판을 `[]`로 박으니 **R13k 전에 2막 판에 얹으면 실패한다** — R13k 뒤에 D4(본 조건 첫 피 하나 · 덧조건 · 덤 · 가산 · 짝 0 · 머리 · 모자 아님 · 75 · 쌍둥이 A · B 깸 · 순간 줄 FIRST_TOUCH_MISSED가 첫 해냄 줄)와 T572의 "첫 칼" · 부위 낱말을 지킨다.
- `MomentLine.Moment`에 끝 값 하나(8)가 늘었다 — 그쪽 `.tres`의 정수 열쇠 0~7은 그대로.
- 합칠 때 `first_touch_tests.gd` · `impact.psd1` 세 줄 · `verify.ps1`의 걸음 여섯을 줄 단위로.

## 다음 덧계획에 넘기는 것

- **R13g**: T588은 R13g 몫(이 계획은 T595~T597). `throw_match` · 단골 사다리는 이 계획과 안 겹친다.
- **R13k**(진짜 판에 첫 닿음):
  - 첫 피 판 스물을 E3의 표로 다시 보며 얹을 판을 고르고 `REAL_TOUCH_TABLE`(T596)을 고친다. 1일차 `first_blood`는 칸 0(첫날과 첫선 ①), 첫선은 3일차 뒤 쉬운 부위, 1~30일은 흥정 판에 안 얹음(흥정의 `haggle_full_pay_score = 100`이면 75 → 보수 75% · 팁 17% — T596에 흥정 줄을 더할지 R13k가 고름), 판마다 첫 빈틈에서 닿음을 봇 `touch,` 줄의 `first_try`로.
  - **몸통 · 칼 든 팔 하나만 바란 판은 T596의 쌍둥이 줄(B · A)이 막는다** — 로드맵 E3 ②의 "쉬운 부위(몸통 · 다리)" 가운데 몸통은 홀로 못 쓴다. 몸통을 쓰려면 쌍둥이 줄을 판 단위로 풀지(그 판은 쌍둥이 깨기의 몫이 아님을 표에 적고) R13k가 고른다.
  - 모자 판(`opponent_wears_hat`)에 첫 닿음을 얹을지 — 모자도 닿음으로 센다(D1, W4).
  - 첫 피 판의 기존 순간 줄(`first_blood`의 UNTOUCHED · PARRIED)과 함께 둘 때 `FIRST_TOUCH_MISSED`가 첫 해냄 줄이어야 한다(T596).
  - 31일 뒤 판의 `first_touch_miss_score`를 75 밖으로 둘지(T596이 지금 75만 받음).
- **판 R17**(이 계획 뒤 메인이 `docs/HANDOFF_BOARDS.md`에 짓는다 — 열어 두고 멈추지 않는다, 다음은 R13g). 첫 닿음 물음 후보(선택창에 옮길 수 있게):
  - 볼 판: 연습의 "첫 칼은 다리에"(에밀리오 × 바르톨로)와 "첫 칼은 손등에"(같은 손님 · 상대) — 같은 판을 일부러 팔부터 쳐 보고, 다리(손등)부터 쳐 본다.
  - ⓐ "첫 칼을 어디에 댈지"를 결투 전에 생각하게 됐나요? — 그렇다 / 조금 / 아니다(그냥 귀찮았다)
  - ⓑ 첫 칼이 어긋났을 때 75점(보수 94% · 팁 80%)의 무게는? — 가볍다 / 맞다 / 무겁다
  - ⓒ 다리 판과 손등 판 가운데 진짜 하루에 먼저 나와도 좋을 것은? — 다리 / 손등 / 둘 다 / 둘 다 아니다
  - ⓓ 빈틈마다 뜨는 "첫 칼은 다리에" 귀띔은? — 도움이 됐다 / 거슬렸다 / 못 봤다
  - ⓔ 어긋난 뒤 결과판의 손님 말(「피는 봤다더군. 허나 첫 칼이…」)이 왜 덜 받는지 알려 줬나요? — 그렇다 / 아니다
  - 봇 문을 한 판만 넘었으면 그 판만 싣고 물음 ⓒ를 뺀다.
