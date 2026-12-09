# R08a — 덧조건 틀 + 금지 둘

- 계획 번호: R08a (로드맵 `docs/plans/R08-quest-variety-roadmap.md` v3의 첫 덧계획)
- 버전: v2 (2026-12-09 — 1회차 검토 D1 · T1 · T2 반영, 끝의 "검토 대응" 절)
- 개발 단계: 6단계 뒤 규칙 갈래 · 퀘스트 다양화(CLAUDE.md 9장 "진행 중 ②"). 단계를 넘지 않는다.
- 작업 나무: `C:\godot\bravi-r02b`, 가지 `R08a-extra-conditions`(공용 `stage6-content` 12818c0에서 냄)
- 근거
  - 로드맵 R08 3절(R08a = 후보 1 찌르기 없이 · 2 물러서지 마라, 3 무결은 칸만), 작업 목록 244행, D1 · D2 · D4 · D5 · D6 · D7, W1 · W5 · W8, 2회차 tech 권고(`_conditions` 평균을 쓰는 곳 모두).
  - 결정 2201~2211은 이미 `docs/DECISIONS.md` 4303~4313행에 있다(작업 0이 다시 Grep) — 옮길 것 없음.
  - 판 R8-0-2 가: 어길 때마다 감점 25, 판은 이어 간다(결정 2202). 위임(로드맵 210행): 값 · 시험 의뢰의 의뢰인 · 상대 · 글 · 클래스 · 칸 이름 · 게이지 글은 메인이 대신 고른다. 손맛은 판 R8.
  - 지금 코드에서 확인한 것(이 계획을 쓸 때 읽음)
    - 찌르기: `ATTACK`의 `direction`이 `Direction.CENTER`. 런지는 누른 순간 `attack_direction = CENTER`(`duel_core.gd:331~333`)라 런지도 `CENTER`로 기록된다. 맞받음도 가운데 찌름이다.
    - 물러섬: `DISTANCE` 이벤트 `{distance, by}`(`duel_core.gd:633`). 내 걸음은 `by == "player"`(`:647` 런지 · `:658~660` 걸음 끝), 엉킴 · 밀치기는 `shove_by`, 상대는 `"opponent"` · `"dive"` · `"withdraw"`(상대의 치고 빠지기 — `:572`). 간격 값은 `FAR 0 · ENGAGE 1 · CLOSE 2`. → **"멀리로 물러섬" = `distance == FAR`이고 `by == "player"`인 `DISTANCE`**로 지금 기록에서 읽힌다. 차단 위험 없음.
    - 맞음: `STRIKE`의 `posture_loss`(깎인 내 칸), 유효타는 `result == StrikeResult.HIT`(이때 `posture_loss`는 0).
    - 코어는 `commission.conditions`만 받는다(`duel_scene.gd:144~154` → `core.conditions`). 덧조건을 코어에 넘기지 않으면 `check_end`가 불리지 않아 판을 끝내지 못한다(D2를 구조로 지킴). 받아넘김 자리의 글은 `duel_scene.gd:458~459 · 495~501`(`core.conditions`의 `attack_note`), HUD의 조건 글은 `duel_hud.gd:613~615`(`commission.describe()`), 조준 글 · 덧말은 `duel_hud.gd:690~707`, 결과는 `result_panel.gd:65~68`(`commission.evaluate` · `explain`).
    - `tests/impact.psd1`: `scripts/commission/commission.gd` · `scripts/commission/*_condition.gd` · `tests/duel_stats.gd` · `tests/verify.ps1` · `tests/impact.psd1` · `tests/run_tests.gd`는 **Full**이다(FullFast가 아님). `duel_hud.gd` · `duel_scene.gd` · `commission_select.gd`는 FullFast(`scripts/*`).
    - 연습 화면의 `_trials`는 **시험 상대**(OpponentData) 목록이다 — 시험 의뢰의 이름과 겹치지 않게 새 이름을 쓴다(아래 5004).
    - (v2) 물러섬을 권하는 글(Grep `물러서|물러나|빠져|뒤로|멀리` — `scripts/` · `data/attacks` · `data/opponents`): ① `opponent_view.gd:686` 뛰어들기 예비 동작의 상대 곁 귀띔 "멀리 물러서거나 막아라"(`tell_texts(core, dive_from_close)` 656행, static, 부르는 곳 526행 · 테스트 여럿이 두 인자로 부름, `_dive_from_close` 147 · 483행) — **결투 중 상대 곁에 서는 유일한 물러섬 권유**. ② `duel_hud.gd:38` `HELP_DIVE` · `:17` `HELP_LUNGE`("물러나 멀리에서 … 런지") · opponent_03의 버릇 `description`("… 물러서거나 막아라") — 셋 다 `help_text`로만 서고, 그것을 부르는 곳은 연습 화면 `PatternHelp`(`commission_select.gd:632~644`, **상대 줄**을 따라 `pick_opponent` · 단 고름에서만 다시 지음 — `pick_commission`은 안 건드림)와 처음 화면 도움말(`help_book.gd:229`, 모든 상대의 일반 참고)뿐이다. 결투 화면은 `help_text`를 부르지 않는다. ③ `HELP_SHOVE`(교전이면 물러서지 말라) · `HELP_SHOVE_SHORT`(밀착에서 한 칸 빠져 — 밀착 → 교전, 금지 아님) · opponent_04 `tell_hint` "물러섰다"(세는 말, 권유 아님)는 금지와 어긋나지 않는다.

## 목표와 범위

이번 작업으로 확인할 결과:

1. `Commission`에 덧조건 칸이 서고, 칸이 빈 지금 의뢰는 채점 · 글 · 이벤트 · 걷기 · 봇 `score,` 줄이 **글자까지 같다**.
2. 금지 덧조건(`ForbidCondition`) 하나가 종류 셋(찌르기 · 멀리로 물러섬 · 맞음)을 맡고, 어길 때마다 25씩 깎되 판을 끝내지 않는다. 충족도 = 본 조건 점수 − 감점의 합(바닥 0), 본 조건이 0이면 0(D2).
3. 연습 화면 의뢰 목록 맨 앞에 시험 의뢰 둘(찌르기 금지 · 물러섬 금지)이 "시험" 표시와 함께 서고, 고르면 카드 · 결투 · 결과가 선다.
4. 결투 화면에서 **누르기 전에** 금지가 보이고(W1), 어기면 그 자리에서 글이 서며, 결과의 항목에 어김이 적힌다. 물러섬 금지 판에서는 뛰어들기의 상대 곁 귀띔이 "막아라"만 남는다(5010) — 덧조건 없는 판은 0글자.
5. 봇 통계의 점수 셈이 `Commission.evaluate`를 타고, 덧조건이 있는 의뢰에는 본 조건 평균 · 감점을 따로 보이는 줄이 하나 더 선다.

범위 밖: 무결(맞음)의 시험 의뢰 · 표시(칸과 셈 · 글만 — 로드맵 3절), 기존 의뢰 124의 데이터(R08e · f), 걷기의 덧조건 처리(R08e — 결정 2211), 새 소리, 판정 · 뇌 · 새 이벤트 종류(D4), 일정 · 날 파일.

## 설계 결정 (임시 — 모두 위임 안, "메인이 대신 고름". 번호는 작업 0이 5000~5199 자리를 다시 본다)

| # | 결정 | 까닭 | 되돌리기 |
|---|---|---|---|
| 5000 | 칸 이름은 `modifiers: Array[CommissionCondition]`(로드맵 가칭 그대로), `conditions` 아래에 `@export`. `Commission.evaluate`: 본 조건 평균(지금 셈 그대로 = `base`)을 먼저 내고, `modifiers`가 비었거나 `base == 0`이면 `base`를 그대로 돌려준다. 아니면 `maxi(base − Σ modifier.penalty(record), 0)`. `describe()` · `explain()`은 본 조건 줄 뒤에 덧조건 줄을 잇는다. `spares_injury_duel()`은 본 조건만 본다(덧조건은 결투 수와 무관) | D2. 빈 칸 · 본 조건 0의 길이 옛 코드와 같은 줄을 지나야 "한 줄도 다르지 않다"가 구조로 선다 | 쉬움 — 칸과 몇 줄 |
| 5001 | `CommissionCondition`에 가상 함수 셋을 더한다(기본은 0 · 빈 글이라 지금 조건 여섯의 동작은 0줄): `penalty(record) -> int`(덧조건의 감점 합), `breach_note(ev: Dictionary) -> String`(방금 난 이벤트가 이 덧조건을 어겼으면 띄울 글), `warning_now(direction: int, distance: int) -> String`(지금 조준 · 간격에서 누르거나 걸으면 어기는가 — 누르기 전의 경고). 화면은 `commission.modifiers`에만 이 셋을 부른다 | HUD · 결투 씬이 "조건이 무엇인지 모른다"는 지금 꼴(`duel_hud.gd:717`)을 지킨다. R08c의 시간 창도 같은 셋으로 선다 | 쉬움 |
| 5002 | `ForbidCondition`(`scripts/commission/forbid_condition.gd`): `enum Kind { THRUST, RETREAT, TOUCHED }`, `@export var kind`, `@export var penalty_per := 25`. 어김의 정의 — **찌르기**: `ATTACK`이고 `direction == CENTER`(결과와 무관 — 헛침 · 막힘 · 송곳도, 런지 · 맞받음도 포함). **물러섬**: `DISTANCE`이고 `distance == FAR` · `by == "player"`(밀착 → 교전 · 엉킴 · 밀치기 · 상대의 움직임은 아님). **맞음**: `STRIKE`이고 `posture_loss > 0` 또는 `result == StrikeResult.HIT`. 키는 모두 `ev.get(...)`(결정 2211). 내부 상태 없음(기반 클래스 규칙) | "그 기술을 쓰지 않는다"가 플레이어의 말이다 — 닿은 찌르기만 세면 막힌 찌르기는 공짜라 손이 안 바뀐다. 런지는 누른 순간 찌르기로 바뀌니(`duel_core.gd:331`) 따로 경고한다(5003) | 쉬움 — 판 R8에서 "닿은 찌르기만"으로 바꾸면 조건 한 줄 |
| 5003 | 누르기 전의 경고(W1): HUD 조준 패널의 **덧말 줄**(지금 런지 · 멀리 글이 쓰는 줄, `duel_hud.gd:700~707`)에 덧조건의 `warning_now(런지면 CENTER 아니면 aim_direction, distance)`를 " · "로 잇는다. 찌르기 금지는 조준이 가운데 열이거나 런지가 나가는 때 "찌르기 금지 −25", 물러섬 금지는 간격이 교전일 때 "뒤로 물러서면 −25", 맞음은 경고 없음. 판이 끝나면 경고 없음. 덧말이 생기면 패널이 한 줄 자라는 지금 장치를 그대로 쓴다(새 칸 0) | 조준 줄 첫째는 폭(472px)이 모자라고, 간격 글(130px)은 붙일 자리가 없다. 덧말 줄은 이미 "이 누름의 결과"를 말하는 자리다 | 쉬움 |
| 5004 | 어긴 순간의 글: `duel_scene.gd`의 `_on_core_event`가 `ATTACK` · `DISTANCE` · `STRIKE`에서 `commission.modifiers`의 `breach_note(ev)`를 부르고, 빈 글이 아니면 받아넘김 자리(`_opponent_view.show_note`)에 세운다 — 같은 `ATTACK`에 본 조건의 `attack_note`가 있으면 **어김 글이 이긴다**. HUD의 최근 사건 줄에도 "금지 어김 — 찌르기 −25" 한 줄. 결과 · 정산은 `Commission.explain`이 덧조건 줄("찌르기 2번 — −25 × 2" / "찌르지 않았다 — 감점 없음")을 잇는다. 소리는 없다 | 물러섬은 공격이 아니라 `attack_note`의 자리가 없다(D2가 R08a에 맡긴 몫). 기존 `attack_note`(무장 해제)는 찌르기와 겹칠 일이 거의 없다(손은 칼 쪽 상단 베기) | 쉬움 |
| 5005 | 조건 글(`describe`)은 한 줄로 짧게: "찌르기 금지 · 한 번에 −25" / "멀리로 물러서기 금지 · 한 번에 −25" / "맞기 금지 · 한 번에 −25"(값은 `penalty_per`에서). "밀착 → 교전은 괜찮다" · "런지도 찌르기"는 사연 · 덧말 · 결과 줄이 말한다 | W5 — 연습 카드의 조건 칸은 3줄(`COND_LINES`, 폭 540 · 18pt), HUD 조건 글은 310 × 74 · 16pt. 첫 피 글이 이미 2~3줄이다 | 쉬움 |
| 5006 | 연습 화면(D5): `commission_select.gd`에 `const TRIAL_COMMISSION_DIR := "res://data/trials"`와 `static func practice_commissions() -> Array[Commission]`(= `load_tree(TRIAL_COMMISSION_DIR)` + `load_tree(COMMISSION_DIR)`, 시험이 **맨 앞**)을 두고 `_load_data`의 폴더 길이 이것을 쓴다. 시험 의뢰 수를 `_trial_commission_count`에 두고 그 줄의 글은 머리말 `"시험 · "`(`TRIAL_MARK`)을 붙인다. `use_sources`(테스트 · 찍기)의 길은 그대로 — 시험 폴더를 읽지 않는다 | 첫 쪽에 서야 판 R8 · playtester가 찾는다(124판 = 25쪽). `use_sources` 길이 그대로라 T118 · `select-*` 찍기는 안 움직인다 | 쉬움 — 폴더 지우기와 몇 줄 |
| 5007 | 시험 의뢰 둘(`data/trials/`, 본 조건은 둘 다 기본 `FirstBloodCondition` — 손이 바뀌는 까닭이 덧조건 하나이게): **`r08a_no_thrust.tres`** — 의사 타데오 × 마르치아(opponent_13, 문답: 허리 물음에 과녁 틀이 서면 맞받아 찌르는 것이 답이고 답하지 않은 물음엔 틈이 없다 → 찌르기 금지면 맞받음 한 번이 25짜리 선택이 되고, 위 · 아래 물음을 막아 받는 손으로 바뀐다). **`r08a_no_retreat.tres`** — 퇴역병 브루노 × 로렌초(opponent_03, 뛰어드는 찌르기: 물러서거나 막는 두 답 중 물러섬이 막힌다, 다리 위의 시비). 글은 아래 "시험 의뢰의 글" | 사연이 금지의 까닭을 대고(의사: 찔린 상처는 곪는다 / 퇴역병: 전열에서 물러서지 않는다), R08e가 쓸 판(에밀리오 · 실비오 · 마테오 · 체칠리아)과 사람이 겹치지 않는다. 둘 다 그림 있는 의뢰인 | 쉬움 — 데이터 두 장 |
| 5008 | 봇 통계(D6 · 2211 · 2회차 tech 권고): `tests/duel_stats.gd`에 `_commission: Commission`을 두고 점수 셈 두 곳(`:463~467` 판의 점수, `:721~725` 무장 해제의 팁 문턱 셈)을 `_commission.evaluate(record)`로 돌린다. 그 밖의 `_conditions` 쓰임(`:236` · `:475` · `:601` · `:638` · `:647` · `:660` · `:686` · `:1019`)은 **조건의 종류 찾기 · 그 조건만의 셈**이라 본 조건만 보는 것이 맞다 — 고치지 않고 `_conditions` 선언(`:48`)에 "본 조건만(덧조건은 `_commission.evaluate`가 셈한다)" 한 줄. 덧조건이 있는 의뢰에만 `score,` 줄 뒤에 `modscore,` 줄 하나: "판 N · 본 조건 평균 X · 덧조건 감점 판당 Y · 감점이 든 판 K"(덧조건이 없으면 출력 0줄 — 지금 출력 그대로). (v2) 이 줄은 거름 세 층을 지나야 보인다 — `tests/run_duel_stats.ps1:131`의 머리 거름, `tests/verify.ps1`의 걸음별 echo 거름(바탕 다섯 걸음이 든 435 · 436행, 새 걸음 둘의 새 줄), `tests/check.ps1:795`의 `$botKeep` — 세 곳에 `modscore`를 더한다(1-7 · 2-8) | 셈이 둘로 갈리면 R08c · R08e의 비율이 무너진다(D6). `modscore,`는 "모르고 쳐서 잃는 몫"을 한 판의 실행으로 보인다 — 따로 끄는 인자를 두지 않아도 된다 | 쉬움 — 통계 스크립트 몇 줄 |
| 5009 | 조합 열쇠(D7): `_combo_key` **세 벌**(`tests/chain_tests.gd:455` · `tests/chapter_tests.gd:574` · `tests/sequel_tests.gd:218` — 주석이 "같은 열쇠"라 함께)에 덧조건을 `"<스크립트 파일>:<kind>"`로 정렬해 붙인다(`kind`는 `get("kind")`가 있을 때만). 덧조건이 없으면 지금 열쇠 그대로 | 찌르기 금지와 물러섬 금지는 다른 손이다. 지금 트리에 덧조건 판이 0이라 R08a에서는 열쇠가 한 글자도 안 바뀐다(R08e의 준비) | 쉬움 |
| 5010 | (v2 — D1) 물러섬 금지 판의 상대 곁 귀띔: `CommissionCondition`에 넷째 가상 함수 `forbids_retreat() -> bool`(기본 false, `ForbidCondition`은 `kind == Kind.RETREAT`), `Commission.forbids_retreat()` = `modifiers` 중 하나라도 참. `OpponentView.tell_texts(core, dive_from_close, no_retreat := false)` — 686행을 `"막아라" if dive_from_close or no_retreat else "멀리 물러서거나 막아라"`로. 뷰는 `_no_retreat` 칸(147행 곁)과 `set_retreat_forbidden(on: bool)`을 두고 526행의 부름에 넘긴다. `duel_scene.gd`가 `_opponent_view.setup`(168행) 바로 뒤에 `set_retreat_forbidden(commission != null and commission.forbids_retreat())`. **그대로 두는 것**: `HELP_DIVE` · `HELP_LUNGE` · opponent_03 버릇 글 — 결투 화면에 서지 않고(근거 "v2 물러섬을 권하는 글" ②), 연습 화면 `PatternHelp`는 의뢰가 아니라 상대 줄의 막는 법이며 처음 화면 도움말은 모든 상대의 일반 참고다. `HELP_SHOVE` · opponent_04 "물러섰다"는 금지와 어긋나지 않는다(③) | 결정하는 순간 플레이어의 눈은 상대에 있다(원칙 4). 상대 곁 글이 금지된 답을 권하면 덧말의 −25가 지고, 5007의 "물러섬을 막아 막는 손으로" 가 흐려진다. 기본값 인자라 두 인자로 부르는 지금 테스트 · 찍기 · 덧조건 없는 판은 0글자. `opponent_view.gd`는 30KB가 넘으니 147 · 526 · 656 · 686행 둘레만 고친다 | 쉬움 — 인자 하나 · 줄 넷 |

### 메인이 대신 고름 (위 표의 모든 줄)

모두 로드맵 210행의 위임 안(값 · 시험 의뢰의 사람과 글 · 클래스 · 칸 이름 · 게이지 글)이다. 5002의 "막힌 · 헛친 찌르기도 센다"와 "런지도 찌르기"는 판 R8의 물음에 한 줄로 붙인다(손맛이 가혹하면 "닿은 찌르기만"으로 — 조건 한 줄).

## 시험 의뢰의 글 (5007 — 구현자는 이 글을 그대로 쓰고, 글자 수 · 문단 · 귀띔은 T510이 본다)

공통: `client_portrait`는 같은 이름의 의뢰(`data/commissions/chains/physician_1.tres` · `chains/veteran_1.tres`)의 그림 경로를 그대로 쓴다(T167 "이름 하나에 그림 하나"). `base_reward` · `tip_max` · `haggle_min_stars`는 그 의뢰의 값을 베낀다(연습은 정산하지 않으나 카드에 보인다). `reputation_effect`는 모두 0, 플래그 칸은 모두 비운다(일정 밖). `opponent_wears_hat` 거짓, 자세 칸 0. `characters.md`에는 줄을 넣지 않는다 — 일정 밖 시험 판이라 인물의 궤적이 아니다.

**`data/trials/r08a_no_thrust.tres`** — 의사 타데오 × 마르치아(opponent_13). 본 조건 `FirstBloodCondition`(기본값), 덧조건 `ForbidCondition` THRUST 25.
- 사연(문단 둘, 첫 문단에 귀띔 낱말 "되묻"):
  > 견직 길드 시험관 마르치아가 회관 앞 약방 자리를 두고 칼로 묻겠다더군. 그 여자는 허리를 두 번 스치면 되묻는다오 — 맞힌 답도 한 번 더 의심하는 손이지.
  > 부탁은 하나요. 찌르지는 마시오. 찔린 상처는 속에서 곪소, 역병 한 해에 그런 상처는 다 봤소. 벤 상처라면 피 한 줄, 내가 꿰매겠소.
- 해냄: "벤 자리는 꿰맸소. 사흘이면 아물 거요." / 부탁대로는 아님(문턱 이하): "피는 봤소. 다만 부탁한 그대로는 아니었소." / 못 해냄(0 — 피를 못 봤거나 감점이 다 깎음): "오늘 일로는 약방 자리를 못 지키겠소." / 돌려보냄: "그럼 간판은 내가 들고 서 있겠소."

**`data/trials/r08a_no_retreat.tres`** — 퇴역병 브루노 × 로렌초(opponent_03). 본 조건 `FirstBloodCondition`(기본값), 덧조건 `ForbidCondition` RETREAT 25.
- 사연(첫 문단에 귀띔 낱말 "스치"):
  > 다리 위에서 멋쟁이 로렌초가 우리 퇴역병들을 뒷걸음질 부대라 놀렸소. 그 친구는 칼이 세 번 스치면 성나서 뛰어든다오.
  > 피 한 줄이면 되오. 다만 멀리로 물러서지는 마시오 — 우리는 전열에서 한 발도 안 물러섰소. 붙었다가 한 칸 떨어지는 것까지는 괜찮소.
- 해냄: "한 발도 안 물러섰다지. 다리 위 사람들이 다 봤소." / 부탁대로는 아님: "피는 봤소. 다리 위 사람들 말은 좀 갈리겠지만." / 못 해냄: "다리는 그 친구 차지가 됐군." / 돌려보냄: "전열은 우리끼리 서지."

부탁대로는 아님 · 못 해냄의 글은 그 구간이 될 수 있는 모든 판에서 참이어야 한다(`commission.gd:35~38`) — 첫 피의 머리 유효타(40점)와 감점 둘 다를 덮게 썼다. 글이 280자 · 문단 둘을 넘으면 둘째 문단을 줄인다(첫 문단의 귀띔은 그대로).

## 작업 0 (구현 전 — 메인)

1. 번호 자리: `docs/DECISIONS.md`에서 `^- 5[01]\d\d\.`가 0건인지, `tests/`에서 `T50[7-9]|T51\d|T52\d`가 0건인지 Grep(이 계획을 쓸 때 둘 다 0). 결정 2201~2211이 `DECISIONS.md`에 있는지(4303~4313행) 한 번 더.
2. 공용 가지 `stage6-content`에 12818c0 뒤 새 커밋이 있으면 `data/commissions/` · `tests/chain_tests.gd` · `tests/score_script_tests.gd` · `scripts/commission/` 겹침만 본다(W4).
3. **봇 바탕 줄**: 고치기 전 깨끗한 나무에서 `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn r08a -Bots spar,court,hold,market,father4 -Budget 450`. 다섯 걸음은 본 조건이 대련 · 부위 · 받아 주기 · 첫 피 · 무장 해제(팁 문턱 셈 `:721~725`를 타는 걸음)다. `score,` · `disarm` 줄이 요약에 안 나오면 check.ps1이 걸음의 줄을 남기는 자리(`Write-Record`의 `Lines`)를 찾아 그 줄들을 스크래치패드 파일로 떼어 둔다 — 찾지 못하면 이 견줌은 verifier 한 번(C1 확인 ③)으로 넘긴다.
4. `tests/verify.ps1`의 봇 걸음 표(133행 둘레)에서 `-Bots`로만 도는 걸음의 등록 꼴(기본 · `-Stats` 목록에 끼지 않는지)을 본다 — C2의 새 걸음 둘이 그 꼴을 따른다.
5. UI 찍기 `select`(`tests/ui_shots.gd:464` — 진짜 데이터의 연습 화면)는 C2 뒤 달라진다(목록 첫 쪽 · 카드 · 쪽 수). check.ps1이 UI 바탕을 견주고 다시 잡는 길을 확인해 둔다.

## 작업 목록

새 테스트 파일은 `tests/modifier_tests.gd` 하나(T507~T512 중 그 파일 몫), `tests/run_tests.gd`의 `TEST_FILES`와 `tests/impact.psd1`의 `TestChunks.D`에 더한다.

### C1 — 틀 · 금지 클래스 · 통계 셈 (데이터 0, 화면 0)

| # | 대상 | 할 일 | 완료 확인 |
|---|---|---|---|
| 1-1 | `scripts/commission/commission.gd` | 5000: `modifiers` 칸(`conditions` 바로 아래, 주석 한 줄 "본 조건에 얹는 감점 조건. 코어에 넘기지 않는다 — 판을 끝내지 않는다(D2)"), `evaluate` · `describe` · `explain`. `spares_injury_duel` · `fit_opponent` · 플래그 함수는 0줄 | T507 · T509 |
| 1-2 | `scripts/commission/commission_condition.gd` · `commission.gd` | 5001: `penalty` · `breach_note` · `warning_now` 기본 구현(0 · "" · ""), (v2) 5010의 `forbids_retreat`(false)와 `Commission.forbids_retreat()`. 주석은 "덧조건만 쓴다 — 본 조건은 기본값" 한 줄씩 | T507(본 조건 여섯이 기본값을 돌려준다 — 넷 모두) |
| 1-3 | 새 `scripts/commission/forbid_condition.gd` | 5002 · 5003 · 5004 · 5005: `class_name ForbidCondition`, `breaches(record) -> Array[Dictionary]`(어긴 이벤트, 기록 차례), `penalty` = `penalty_per × breaches.size()`, `describe`(5005), `explain`(어김 0이면 "찌르지 않았다 — 감점 없음" 꼴, 아니면 "찌르기 N번 — −25 × N" 꼴, 종류마다), `breach_note(ev)`("찌르기 — −25" · "물러섬 — −25" · "맞음 — −25"), `warning_now`(5003), (v2) `forbids_retreat`(5010). `check_end` · `evaluate`는 덮지 않는다(기반의 "" · 0 — 덧조건의 점수는 `penalty`로만) | T508 |
| 1-4 | `tests/duel_stats.gd` | 5008: `_commission` 칸, `:463~467` · `:721~725`의 셈을 `_commission.evaluate`로, `_conditions` 선언 주석 한 줄, `modscore,` 줄(덧조건 있을 때만 — 쌓는 칸은 `_scores`를 비우는 자리에서 함께 비운다). 파일 머리의 사용법 주석(11행)에 `modscore,` 한 구절 | T507 ⑤(아래), C1 확인 ③ |
| 1-5 | `tests/chain_tests.gd` · `tests/chapter_tests.gd` · `tests/sequel_tests.gd`의 `_combo_key` | 5009. 주석 "T168의 `_combo_key`와 같은 열쇠"가 세 벌 모두에서 참이게 | T404 · T168 · 장 테스트가 그대로 OK(열쇠 0글자 바뀜), T509 ⑥ |
| 1-6 | 새 `tests/modifier_tests.gd`, `tests/run_tests.gd`, `tests/impact.psd1`(TestChunks D) | T507 · T508 · T509 (아래 "테스트") | check.ps1의 표 검사 OK |
| 1-7 | (v2 — T1) `tests/run_duel_stats.ps1:131` · `tests/verify.ps1:435 · 436` · `tests/check.ps1:795` | `modscore,` 줄이 세 층의 거름을 지나게: ① 131행의 머리 거름 `'^(stat|routes|score|…|habit),'`에 `modscore` ② `verify.ps1` 435행(spar · court · hold · market … 의 `'^(stat|score|parts|hold|meet),'`)과 436행(father4 … 의 `'^(stat|score|parts|disarm),'`)에 `modscore` — 바탕 다섯 걸음이 이 두 줄에 든다 ③ `$botKeep`에 `modscore`. 1-4와 **같은 커밋**(세 파일 모두 Full). 덧조건 판이 없으니 지금 출력은 0줄 바뀐다 | C1 확인 ①(Full OK) · ③(`modscore,` 줄 0이 거름을 지난 뒤의 0) |

### C2 — 연습 화면 · 시험 의뢰 · 결투 화면

| # | 대상 | 할 일 | 완료 확인 |
|---|---|---|---|
| 2-1 | 새 `data/trials/r08a_no_thrust.tres` · `r08a_no_retreat.tres` | 5007 · "시험 의뢰의 글". `modifiers`의 직렬화는 기존 `.tres`의 `conditions = Array[ExtResource(...)]([SubResource(...)])` 꼴을 따른다 | T510, T490 새 줄 |
| 2-2 | `scripts/commission/commission_select.gd` | 5006: `TRIAL_COMMISSION_DIR` · `TRIAL_MARK` · `practice_commissions()` · `_trial_commission_count`, `_load_data`의 폴더 길(157행)과 `_commission_texts`의 머리말(160~164행). 빈 목록일 때의 글(317 · 667행 "의뢰가 없습니다 (%s)")은 그대로 | T511, T117 |
| 2-3 | `scripts/duel/duel_hud.gd` | 5003: `refresh`의 덧말(700~707행)에 `_commission.modifiers`의 `warning_now`를 " · "로 잇기. 5004: `on_event`에서 덧조건의 `breach_note(ev)`가 있으면 최근 사건 줄에 "금지 어김 — " + 글. `_commission == null`(자유 결투)이면 둘 다 0줄 | T512 |
| 2-4 | `scripts/duel/duel_scene.gd` | 5004: `_on_core_event`의 `ATTACK` 분기(458~459행) 둘레에 `_show_breach_note(ev)`(`ATTACK` · `DISTANCE` · `STRIKE`) — 글이 서면 같은 `ATTACK`의 `_show_attack_note`는 건너뛴다. `commission == null`이면 0줄. 코어에 넘기는 `conditions`(144~154행)는 그대로. (v2) 5010: `_opponent_view.setup`(168행) 바로 뒤 `set_retreat_forbidden(...)` 한 줄 | T512 |
| 2-4b | (v2 — D1) `scripts/duel/opponent_view.gd` — **147 · 483 · 526 · 656 · 686행 둘레만 읽고 고친다**(30KB 넘음) | 5010: `_no_retreat` 칸 · `set_retreat_forbidden`, `tell_texts`의 셋째 인자(기본 false), 526행의 부름이 넘김, 686행의 고름. 두 인자로 부르는 테스트(`state_hint_tests` · `habit_tests` · `ninth_opponent_tests` 등)와 `feel_shots.gd:1296`은 고치지 않는다 | T512 ⑦ · ⑧, C2 확인 ①(UI · 찍기 바탕이 `select` 밖 0장 다름) |
| 2-5 | `tests/practice_screen_tests.gd` | (v2 — T2) T117의 `real_all`(272행)은 **`load_tree(COMMISSION_DIR)` 그대로** 두고 `load_all` 견줌(273~276행)도 그대로. 진짜 화면의 줄을 번호로 고르는 두 고리 — `CommissionPick` 고리(289~293행)와 (바)의 고리(434행 `for i in real_all.size()` · 435행 `real_all[i]`) — 만 따로 둔 `var real_practice := SelectScript.practice_commissions()`를 돈다(화면의 줄 차례 = 시험이 맨 앞. (바)의 사연 · 조건 줄 수가 시험 의뢰까지 본다 — W5 · W8). 새 T511 | T117 · T511 |
| 2-6 | `tests/score_script_tests.gd` | 시험 의뢰 줄 다섯(아래 "T490 새 줄"), `ROW_COUNT` 50 → 55, `KIND_COUNT` 6 → 7(`t490`의 종류 셈이 `commission.modifiers`도 돌고 `_kind`에 `ForbidCondition` → `"FORBID"`), 머리 주석 · 테스트 이름의 "열일곱 · 여섯"을 "열아홉 · 일곱"으로 | T490 |
| 2-7 | `tests/modifier_tests.gd` | T510 · T512 | — |
| 2-8 | `tests/verify.ps1` | 봇 걸음 둘(`-Bots`로만 — 작업 0 ④의 꼴): `r08athrust` = `-Commission res://data/trials/r08a_no_thrust.tres -Opening 3 -Nine -Runs 60 -Counter thrust`, `r08aretreat` = `-Commission res://data/trials/r08a_no_retreat.tres -Opening 3 -Nine -Runs 60 -Dive retreat`. 주석 한 줄(계획 R08a 5008 — 봇은 덧조건을 모르고 친다, `modscore,` 줄을 본다). (v2 — T1) 두 걸음의 echo 거름 줄 하나를 462행 꼴로 더한다: 걸음 `r08athrust` · `r08aretreat`에서 `'^(stat|score|modscore|meet|dist),'`를 지나는 줄을 들여 쓴다 | C2 확인 ② |
| 2-9 | `tests/impact.psd1` | `Rules`에 `@{ Name = 'trials'; Glob = @('data/trials/*'); Tests = @('modifier_tests', 'practice_screen_tests', 'score_script_tests'); Steps = @(); Ui = @('select'); Sim = $false }` 꼴 한 줄(이름 · `Ui` 조각의 꼴은 이웃 줄을 따른다 — `select`가 `select-*` 모두를 고르는 조각이면 그대로 둔다) | check.ps1 표 검사 OK, `data/trials/*`만 바꾼 나무에서 고름이 Full이 아님 |

### C3 — 문서 (메인)

| # | 대상 | 할 일 |
|---|---|---|
| 3-1 | `docs/DECISIONS.md` | 5000~5010 한 줄씩(이 계획 표의 "결정" 칸을 줄여서, "메인이 대신 고름" 표시). 2201~2211은 이미 있다 |
| 3-2 | `docs/rules/commissions.md` 조건 타입 절(25행 둘레) | 덧조건 단락: `modifiers` · 충족도 셈(D2) · `ForbidCondition`의 종류 셋과 어김의 정의(5002) · 판을 끝내지 않음 · 화면의 세 자리(5003 · 5004) · 물러섬 금지 판의 뛰어들기 귀띔(5010) · 시험 의뢰는 `data/trials/`(일정 밖, 연습 화면 맨 앞) |
| 3-3 | `CLAUDE.md` 4장 조건 타입 줄 · 9장 진행 중 ② | 4장에 한 구절 "덧조건 `modifiers`(금지 — 찌르기 · 멀리로 물러섬 · 맞음, 어길 때마다 감점)", 9장은 "R08a 끝 · 다음은 R08b" |
| 3-4 | `docs/reports/R08a-extra-conditions.md`, `docs/PROGRESS.md` 끝, `docs/HANDOFF.md`(규칙 갈래 문단 — 다음은 R08b, 앞 문단은 `HANDOFF_HISTORY.md` 머리로) | 보고서에 봇 다섯 걸음의 `score,` 견줌 결과 · `r08a*` 두 걸음의 `modscore,` 줄 · playtester 판정 · "스토리 갈래에 알릴 파일" |
| 3-5 | `docs/BACKLOG.md` | 판 R8에 붙일 물음 셋(5002 "막힌 찌르기도 센다 · 런지도 찌르기", 5003 덧말 줄이 가운데 열을 오갈 때 패널이 들썩이는지 — playtester 판정이 "거슬림"이면, (v2 design 권고) 교전 내내 서 있는 물러섬 경고 "뒤로 물러서면 −25"가 읽히는가 / 늘 서 있어 무시되는가) |

## 테스트 (T507~T512, 남는 번호 T513~T529는 R08b~d 몫)

`tests/modifier_tests.gd`:

- **T507 덧조건 없는 셈은 그대로**(C1): ① `load_tree(COMMISSION_DIR)` 가운데 **`modifiers`가 빈 의뢰만** 골라 견준다(INFO로 고른 판 수 · 덧조건 판 수 — 지금 124 · 0. 수도 "모두 비었다"도 단언하지 않는다: 스토리 갈래가 판을 더하고 R08e가 덧조건을 단다 — v2 tech 권고) ② 고른 의뢰 × 기록 여럿(빈 기록의 시간 끝 · 첫 피 한 번 · 머리 유효타 · 스침 셋 + 유효타 · 무너뜨림 셋 · 내 유효타 맞음 · 가운데 찌르기와 멀리로 물러섬이 섞인 기록)에서 `evaluate`가 옛 셈(본 조건 평균 — 테스트 안에 옛 코드 그대로 적은 함수)과 같다 ③ `describe()` · `explain()`이 본 조건만 이은 것과 같다 ④ 본 조건 클래스 여섯의 새 가상 함수 셋이 기본값(0 · "" · "")이다 ⑤ 봇 통계 셈의 동치: 조건 하나뿐인 의뢰에서 `Commission.evaluate`와 `roundi(float(Σ)/n)`가 같다(②가 덮음 — 5008의 근거를 테스트 이름에 적는다).
- **T508 금지 셈**(C1): 손으로 지은 기록으로 — 찌르기: 가운데 `ATTACK`의 결과 넷(헛침 · 막힘 · 스침 · 유효타) · 런지(`lunge` 참) · 맞받음(`meet`)이 모두 하나씩, 왼 · 오른 `ATTACK`과 `ATTACK_START`만 있는 가운데 누름은 0. 물러섬: `DISTANCE` FAR · `player`는 하나, FAR · `withdraw` / `opponent` · ENGAGE · `player`(밀착 → 교전) · ENGAGE · `shove`/엉킴은 0. 맞음: `STRIKE` `posture_loss` 2는 하나, 0은 0, `result` HIT는 하나. 키가 빠진 이벤트(`direction` · `by` · `posture_loss` 없음)에서 오류 없이 0(결정 2211). `penalty` = 25 × 수, `penalty_per`를 10으로 바꾼 사본은 10 × 수. `describe` 한 줄 · 값이 글에 든다, `explain`의 0 · N 꼴, `breach_note`가 어긴 이벤트에만, `warning_now`(THRUST: CENTER만 · RETREAT: ENGAGE만 · TOUCHED: 늘 "").
- **T509 덧조건 있는 의뢰의 셈**(C1, 메모리의 의뢰): ① 첫 피 100 + 찌르기 둘 → 50 ② 찌르기 다섯 → 0(바닥) ③ 본 조건 0(피 없음) + 찌르기 하나 → 0 ④ 덧조건 둘(찌르기 · 물러섬)의 감점이 더해진다 ⑤ `describe` · `explain`이 본 조건 줄 뒤에 덧조건 줄 ⑥ `_combo_key`의 꼴: 같은 본 조건 · 상대에 덧조건 THRUST · RETREAT · 없음이 서로 다른 열쇠, 덧조건 없는 의뢰는 옛 열쇠와 같은 글(세 벌 중 `chain_tests`의 것을 부르거나 같은 식을 테스트에 적는다) ⑦ `ForbidCondition.check_end`가 어떤 기록에서도 "".
- **T510 시험 의뢰 데이터**(C2, W8): `load_tree("res://data/trials")`의 모든 의뢰가 ① 상대 · 그림 · 본 조건 하나 이상 · 덧조건 하나 이상 ② `client_name`이 `data/commissions/` 트리의 어느 의뢰의 이름과 같고 그림 경로도 같다(T167 · T422의 몫을 이 꼴로) ③ 사연이 `habit_tests.gd`의 `_hint_problems`(문단 둘 · 280자 · 첫 문단 귀띔 — `HINT_WORDS` 표)를 지난다(그 함수를 부를 수 없으면 같은 검사를 옮겨 적고 표는 preload로 읽는다) ④ 플래그 칸 넷이 모두 비었다 · `reputation_effect`가 0 ⑤ 연습 카드의 사연 · 조건 줄 수가 한도 안(`story_lines` · `condition_lines`) ⑥ 경로가 `res://data/commissions/` 밖이고 `data/days/` · `data/tales/` · `data/day_schedule.tres`가 `data/trials`를 가리키지 않는다(Grep 꼴의 문자열 검사) ⑦ R08a의 둘이 THRUST · RETREAT 하나씩.
- **T512 결투 화면의 금지**(C2): `lunge_tests.gd`의 `_aim_text` 꼴(결투 씬을 띄워 `set_aim` → `advance` → `_aim_label`)로 — ① 찌르기 시험 의뢰, 교전 · 가운데 → 조준 글에 "찌르기 금지", 왼쪽 → 없음 ② 같은 상대 · 덧조건 없는 사본 의뢰의 왼쪽 조준 글과 ①의 왼쪽 글이 글자까지 같다 ③ 물러섬 시험 의뢰, 교전 → "물러서면", 밀착 · 멀리 → 없음 ④ 가운데로 한 번 눌러 `ATTACK`이 난 뒤 HUD 최근 사건 글에 "금지 어김"이 있고 판이 끝나지 않았다 ⑤ `core.conditions`의 수가 `commission.conditions`의 수와 같다(덧조건이 코어에 안 듦) ⑥ 자유 결투(의뢰 없음)의 조준 글이 이 계획 전과 같은 꼴(덧말 없음). ⑦ (v2 — D1, 5010) 로렌초의 뛰어들기 예비 동작을 교전에서 세운 코어로 `OpponentView.tell_texts(core, false)[1]` · `tell_texts(core, false, false)[1]`이 글자까지 같고 "멀리 물러서거나 막아라"를 품는다(덧조건 없는 판 0글자), `tell_texts(core, false, true)[1]`은 "막아라"를 품고 "물러서"를 품지 않는다, `tell_texts(core, true, true)`는 `(core, true)`와 같다 ⑧ 결투 씬: 물러섬 시험 의뢰로 띄우면 `_opponent_view`의 `_no_retreat`가 참, 찌르기 시험 의뢰 · 덧조건 없는 사본 · 자유 결투는 거짓. `HELP_DIVE`를 쓰는 길(`help_text`)은 고치지 않는다 — `DuelHud.help_text(lorenzo)`가 `HELP_DIVE`를 그대로 품는 것은 `third_opponent_tests:334`가 이미 본다.

`tests/practice_screen_tests.gd`:

- **T511 연습 목록의 시험 의뢰**(C2): ① 진짜 화면의 `CommissionPick0..k-1`(k = `load_tree(TRIAL_COMMISSION_DIR)`의 수)의 글이 `TRIAL_MARK`로 시작하고 그 뒤의 줄은 아니다 ② 시험 줄을 고르면 카드의 조건 글에 덧조건 줄이 있다 ③ `use_sources`로 띄운 화면은 시험 의뢰를 읽지 않는다(줄 수 = `commission_source` 수) ④ `practice_commissions()`의 뒤쪽이 `load_tree(COMMISSION_DIR)`와 차례째 같다.

### T490 새 줄 (`tests/score_script_tests.gd`, 경로는 `"res://data/trials/"` 상수)

`_attack`의 기본 방향이 가운데(222행)이니 "찌르지 않음"의 줄은 `{"direction": DT.Direction.LEFT}` 같은 덧값을 준다.

| 의뢰 | 대본 | 이벤트 | 끝 | 띠 |
|---|---|---|---|---|
| no_thrust | 해냄 | 왼 스침(몸통) → 오른 유효타(팔) | 조건, 끝남 | 100 |
| no_thrust | 실수 | 가운데 막힘 → 가운데 헛침(런지) → 왼 유효타 | 조건, 끝남 | 50 |
| no_thrust | 바닥 | 가운데 스침 다섯 → 왼 유효타 | 조건, 끝남 | 0 |
| no_retreat | 해냄 | 밀착(`player`) → 교전(`player`, 밀착에서 물러섬) → 멀리(`withdraw`) → 교전 → 유효타 | 조건, 끝남 | 100 |
| no_retreat | 실수 | 멀리(`player`) → 교전(`player`) → 유효타 | 조건, 끝남 | 75 |

`_dist`(238행)는 `by`를 늘 `"player"`로 두니 `by`를 받는 인자 하나를 더한다(기본 `"player"` — 지금 줄의 이벤트는 그대로).

## 확인

믿는 바탕: 12818c0의 트리(`-Full` OK · `-Long` OK). 모든 명령은 `C:\godot\bravi-r02b`에서 메인이 **전경으로**, `PARTIAL`이면 같은 명령을 다시.

**C1 뒤**
1. `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn r08a -Budget 450`
   - 고름: **Full**(까닭 full — `scripts/commission/commission.gd` · `scripts/commission/forbid_condition.gd` · `tests/duel_stats.gd` · `tests/run_tests.gd` · `tests/impact.psd1`, (v2) `tests/run_duel_stats.ps1` · `tests/verify.ps1` · `tests/check.ps1`). 화면 파일은 C1에 없다.
   - 기대 요약: `OK` — 테스트 네 조각 + 통계 층 OK(새 T507~T509 포함, T404 · T168 · T490 그대로), 스모크 OK, 이벤트 골든 같음, 걷기 골든(42 · 100) SAME, 찍기 · UI 바탕과 같음(152). 하나라도 다르면 C1이 판정 · 글을 건드린 것이다 — 고치고 다시.
2. `git diff --stat 12818c0 -- data/commissions data/days data/tales data/story` 가 빈 줄(판 124 · 일정 0줄).
3. 봇 견줌: `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn r08a -Bots spar,court,hold,market,father4 -Budget 450` → 작업 0 ③에서 떼어 둔 줄과 `score,` · `disarm` 줄이 **글자까지 같음**, `modscore,` 줄 0(덧조건 판이 없으니 — 1-7로 세 층의 거름이 `modscore,`를 통과시킨 뒤라 이 0이 뜻을 가진다). 줄을 요약 · 기록에서 뗄 수 없으면 verifier로 넘긴다(차례는 메인이 `wait_turn.ps1 -Name r08a`로 먼저 — `CLAUDE.md` 11장): 작업 0 ③ 자리에서 고치기 전에 다섯 걸음의 출력을 UTF-8 파일로 떠 두고, C1 뒤 같은 걸음의 출력과 `score,` · `disarm` 줄을 기계로 견준다. 그래서 작업 0 ③에서 줄을 못 떼었으면 **고치기 전에** verifier로 바탕부터 뜬다.

**C2 뒤**
1. `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn r08a -Budget 450`
   - 고름: **Full**(`tests/verify.ps1` · `tests/impact.psd1`가 Full). 그 밖에 FullFast 몫(`duel_hud.gd` · `duel_scene.gd` · `commission_select.gd` · (v2) `opponent_view.gd`)과 새 규칙 `trials`.
   - 기대 요약: `OK`, 테스트 T490(55줄 · 종류 7) · T117 · T511 · T510 · T512(⑦ · ⑧ 포함) OK, 상태 글 테스트(`state_hint_tests` · `habit_tests` 등 두 인자 `tell_texts`) 그대로 OK, 걷기 골든 SAME, 이벤트 골든 같음, 찍기(`feel_shots`) 바탕과 같음. **UI는 `select` 한 장만 다르다**(목록 첫 쪽의 시험 두 줄 · 카드 · 쪽 수 "1/26") — 그 밖의 장이 다르면 화면 고침이 새어 나간 것이다. `select` 한 장은 새 하위 에이전트(`sonnet`)에게 "목록 맨 위 두 줄이 '시험 · '로 시작하고 카드에 조건 줄 셋 안에 '찌르기 금지 · 한 번에 −25'가 보이는가 · 잘리거나 겹친 글이 없는가"로 판정을 받고 바탕을 다시 잡는다(작업 0 ⑤의 길).
2. `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn r08a -Bots r08athrust,r08aretreat -Budget 450` → 두 걸음 모두 `score,` 줄 뒤에 `modscore,` 줄이 서고, **감점 판당 > 0이며 `score,`의 평균 충족도 < `modscore,`의 본 조건 평균**(= 덧조건 감점이 `score,` 줄에 든다 — 로드맵 244행 "한 판"). `r08aretreat`의 감점이 0이면 봇의 `-Dive retreat`가 멀리까지 물러서지 않는 것이다 — 셈은 T508 · T490이 지키니 고치지 않고 보고서에 적는다.

**playtester**(창에서만 보이는 것 — C2 뒤 한 번, 차례는 메인이 `wait_turn.ps1 -Name r08a` 백그라운드로 먼저): 연습 화면 → 의뢰 목록 첫 쪽.
- P1 목록 맨 위 두 줄이 "시험 · 의사 타데오 · 마르치아" · "시험 · 퇴역병 브루노 · 로렌초"로 서고, 고르면 카드의 사연 · 조건(덧조건 줄 포함)이 잘리지 않는다. (v2 — R5) 상대 줄을 로렌초로 두고 물러섬 시험 의뢰를 골랐을 때 막는 법 칸의 물러섬 글과 카드의 금지가 함께 보여 헷갈리는가 한 줄.
- P2 찌르기 시험: 교전에서 마우스를 가운데 열로 옮기면 조준 패널 덧말에 "찌르기 금지 −25"가 서고 옆 열에서 사라진다. 멀리에서 방심한 상대에 런지가 나갈 때도 덧말에 경고가 붙는다. 패널이 오르내리는 것이 거슬리는지 한 줄.
- P3 가운데로 한 번 누르면 상대 곁에 "찌르기 — −25"가 서고 최근 사건에 "금지 어김" 줄, 판은 이어진다. 결과 화면에 "찌르기 1번 — −25 × 1"과 점수(첫 피 100이면 75).
- P4 물러섬 시험: 교전에서 덧말 "뒤로 물러서면 −25", 밀착에서는 없음. 밀착 → 교전으로 S는 감점 없음, 교전 → 멀리로 S는 "물러섬 — −25" · 결과 줄. (v2 — D1) 로렌초가 교전에서 뛰어들기 예비 동작을 세우면 상대 곁 귀띔이 "막아라"만 서고(물러서라는 말 없음) 덧말의 −25와 어긋나 헷갈리지 않는가 한 줄. 같은 장면을 덧조건 없는 로렌초 의뢰(연습 목록의 브루노 · 로렌초 판)로 한 번 — "멀리 물러서거나 막아라"가 그대로 서는가.
- P5 HUD 왼쪽 위 조건 글(첫 피 글 + 덧조건 한 줄)이 패널 밖으로 넘치거나 아래 게이지 자리와 겹치지 않는다(W5).
손맛(금지가 손을 바꾸는가 · 25가 맞는가)은 묻지 않는다 — 판 R8.

## 스토리 갈래에 알릴 파일 (`C:\godot\bravi`, 096d2에서 멈춤 — R08a가 공용에 들 때 HANDOFF 알림 줄로)

- `scripts/commission/commission.gd` — 새 칸 `modifiers`(빈 칸이면 지금과 같다), `evaluate` · `describe` · `explain`이 덧조건을 잇는다.
- `scripts/commission/commission_condition.gd` — 가상 함수 셋(`penalty` · `breach_note` · `warning_now`, 기본값).
- 새 `scripts/commission/forbid_condition.gd`, 새 폴더 `data/trials/`(일정 · 트리 밖 — 스토리의 셈에 안 듦).
- `scripts/commission/commission_select.gd` — 연습 목록 맨 앞에 시험 의뢰(진짜 데이터 화면의 `CommissionPick` 번호가 둘 밀린다 — 스토리 테스트가 번호로 고르면 걸린다).
- `scripts/duel/duel_hud.gd` · `scripts/duel/duel_scene.gd` — 덧조건이 있을 때만 서는 덧말 · 어김 글.
- (v2) `scripts/duel/opponent_view.gd` — `tell_texts`의 셋째 인자(기본 false — 두 인자 부름은 그대로) · `set_retreat_forbidden`. `tests/run_duel_stats.ps1` · `tests/check.ps1`(`$botKeep`) · `tests/verify.ps1` 435 · 436행의 거름에 `modscore`.
- `tests/chain_tests.gd` · `tests/chapter_tests.gd` · `tests/sequel_tests.gd`의 `_combo_key`(덧조건 꼬리 — 덧조건 없는 판은 0글자), `tests/score_script_tests.gd`(`ROW_COUNT` 55 · `KIND_COUNT` 7), `tests/practice_screen_tests.gd`(T117의 목록 원천), `tests/duel_stats.gd`(점수 셈 · `modscore,`), `tests/verify.ps1`(걸음 둘), `tests/impact.psd1`(`trials` 규칙 · 새 테스트 파일), 새 `tests/modifier_tests.gd`.
- UI 바탕 `select` 한 장.
- `docs/rules/commissions.md` 조건 타입 절, `CLAUDE.md` 4장 한 구절.

## 위험

- **W1 (로드맵) 어김을 누르기 전에 아는가** — 5003의 덧말 줄로 답한다. 판정은 playtester P2 · P4. 덧말이 안 읽히면(작은 글 · 오른쪽 아래) 다음 수는 상대 그림 위 가운데 열의 표시(`opponent_view.gd`)지만 새 그림 칸이라 R08a에서는 하지 않고 BACKLOG에 올린다. (v2) 상대 곁 글이 금지된 답을 권하는 혼선은 5010이 막는다(R08a가 그 파일에서 고치는 것은 귀띔 한 줄의 고름뿐).
- **R5 (v2) 그대로 둔 물러섬 권유 글** — 연습 화면 `PatternHelp`(상대 줄이 로렌초면 `HELP_DIVE` · 버릇 글 "물러서거나 막아라")가 물러섬 시험 의뢰의 카드와 같은 화면에 설 수 있다. 막는 법 칸은 의뢰가 아니라 상대 줄의 설명이라 두었다(5010). playtester P1에서 "카드의 '멀리로 물러서기 금지'와 막는 법 칸의 물러섬 글이 함께 보여 헷갈리는가" 한 줄. 헷갈리면 메인이 고른다: `_build_pattern_help`가 고른 의뢰의 `forbids_retreat()`이면 `HELP_DIVE` 줄을 "뛰어드는 찌르기는 막으면 밀착으로 밀고 온다" 꼴로 바꾸고 `pick_commission`이 막는 법을 다시 짓는다(연습 화면 FullFast · UI `select` 한 장 — 이 계획 안에서 되돌리기 쉬움).
- **R1 덧말 줄의 들썩임** — 가운데 열을 오갈 때 패널이 한 줄씩 자랐다 준다(런지 · 멀리 글과 같은 장치). 거슬리면 판 R8 물음에 붙인다(3-5).
- **R2 마르치아는 찌르기 없이 이기기 어렵다** — 허리 물음은 맞받아 찔러야 틈이 열린다. 위 · 아래 물음 · 가방의 큰 베기 · 버릇 "되묻기"는 막고 받는 손으로 열리니 이길 수는 있으나 판이 길어질 수 있다. `r08athrust`의 `modscore,` 본 조건 평균 · 판 길이를 보고 150초 안에 끝나기 어려워 보이면(시간 끝이 절반을 넘으면) 상대를 코르넬리아(opponent_08, 귀띔 "빗금")로 바꾸고 사연 첫 문단만 고친다 — 메인이 대신 고름.
- **R3 (W5) HUD 조건 글 넘침** — 첫 피 글(310px에 약 3줄) + 덧조건 한 줄. playtester P5. 넘치면 5005의 글을 더 줄인다("찌르기 금지 −25").
- **R4 UI 바탕 `select`** — 의도한 차이다. 다른 장이 다르면 새어 나간 것(C2 확인 ①).
- **W4 (로드맵) 파일 겹침** — 작업 0 ②.

## 사용자 결정 필요

- 없음. 이 계획의 결정은 모두 로드맵 210행의 위임 안이라 메인이 대신 고른다(5000~5010). 손맛 · 감점 값 · "막힌 찌르기도 세는가"는 판 R8(R08d 뒤, 사용자 직접)에 묶는다.

## 검토 대응 (v2 — 1회차)

- **D1** → (가). 결정 5010 새 줄(가상 함수 `forbids_retreat` · `tell_texts` 셋째 인자 · `set_retreat_forbidden`), 근거 "v2 물러섬을 권하는 글"(Grep 결과 — 결투 화면의 권유는 686행 하나, `HELP_DIVE` · `HELP_LUNGE` · 로렌초 버릇 글은 결투 화면에 서지 않아 그대로, 까닭은 5010), 목표 4, 작업 1-2 · 1-3 · 2-4 · 새 2-4b, T512 ⑦ · ⑧(덧조건 없는 판 0글자 포함), C2 확인 ①, playtester P1 · P4, 위험 W1 · 새 R5(연습 화면 막는 법 칸 — 헷갈리면 메인이 고치는 되돌림), 3-1 · 3-2, 스토리 갈래에 알릴 파일.
- **T1** → 새 작업 1-7(`run_duel_stats.ps1:131` · `verify.ps1` 435 · 436 · `check.ps1:795`에 `modscore`, 1-4와 같은 커밋), 2-8에 새 걸음 둘의 echo 거름 줄, 5008 끝 한 구절, C1 확인 ① 고름의 파일 · ③의 "0"의 뜻, 스토리 갈래에 알릴 파일.
- **T2** → 작업 2-5: `real_all`(272) · 273~276 견줌은 `load_tree(COMMISSION_DIR)` 그대로, 화면 줄을 번호로 고르는 고리 둘(289~293, (바) 434~435)만 `real_practice := practice_commissions()`.
- 비차단 받아 적음: T507 ①을 "modifiers가 빈 의뢰만 견줌"으로(tech), 3-5 판 R8 물음에 "교전 내내 서 있는 물러섬 경고가 읽히는가 / 무시되는가"(design).
