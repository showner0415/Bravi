# 계획 R06: 작은 고침 — 속은 헛침 · 교전 피격 칸 · 져 주기의 글과 값 · 이야기 줄의 헛표시와 빠르기

- 버전: **v2** (2026-12-09)
  - v2 변경(1회차 검토 tech T1 · 비차단 둘): 결정 2223 ⓑ의 "f를 남기는 의뢰"를 `sets_flags ∪ success_flags`로 넓힘(이야기의 의뢰와 그 짝) · 2223 "기대는 것" · 작업 0 ④ · 작업 6(고침에 두 칸 · 지우기 자리 한 줄, T506에 ⑥ `success_flags`만 남기는 앞 이야기 · (마) 두 칸 전체) · 작업 7 BACKLOG 줄(068b-3 · 070-2 · 071-4의 다시 재는 계기) · R2. 대응은 끝의 "검토 대응".
- 개발 단계: CLAUDE.md 9장의 단계 밖 갈래(규칙 갈래 R). 어느 단계로도 넘어가지 않는다. 새 규칙을 늘리지 않는 고침이 뼈대다.
- 작업 폴더: worktree `C:\godot\bravi-r02b`, 가지 `R06-fixes`(공용 `stage6-content` `c273f3c`에서 냄). 아래 파일:줄은 이 나무에서 2026-12-09에 읽은 것이다 — 작업 0이 다시 본다.
- 번호: 결정 **2216~2226**(2216~2240 가운데), 테스트 **T500~T506**(T500~T529 가운데 — 나머지는 R08a~d 몫). 새 테스트 파일 0(모두 있는 파일에 칸을 더함 → `tests/run_tests.gd` `TEST_FILES` · `tests/impact.psd1` 고침 없음).
- 근거:
  - 범위의 원본: `docs/plans/R08-quest-variety-roadmap.md` 4절 "R06의 몫"(114~119행), `docs/plans/R01-rules-audit.md` 66~74행(T3 · T4 · T5 · T8 · T9 · T11) · 164행.
  - N1: 결정 550(`docs/DECISIONS.md` 2462행) — 판 R2-1 가 "속으면 헛쳐도 빈틈 0". 규칙 글("속으면 그 패턴의 끝의 빈틈이 0이다")은 그대로, 코드가 글을 따라간다. 헛손질(`feint = true`)을 가진 상대는 `data/opponents/opponent_06.tres`(베아트리체) 하나뿐(Grep).
  - 055-1 · 059-9 · 092-2 · R06a-5 · R04-3 · 046-3 · 068b-3 · 070-2 · 071-4 · 069-1 · 065-1: `docs/BACKLOG.md`의 그 줄.
  - 이야기 규칙: `docs/rules/commissions.md` 39행 "**앞 이야기가 늦어** 그날 못 만난 이야기는 다음 날부터 … 다시 선다", 40행 "뿌리를 닫으면 그 속편도 서지 않는다".
  - 판 R5c의 답(결정 1980): 버릇을 끄는 칸 없음 · 버릇 값 그대로 — R06의 몫 없음.
  - 판 R6a-3의 답 "그대로(4)"(BACKLOG R06a-5): 져 주기 막아냄 문턱 4는 정해졌다.
  - 사용자 2026-12-09 "퀘스트 다양화와 함께 규칙 갈래 쪽 먼저" — R06은 작게.

## 사용자에게 물을 것

**없다.** 규칙이 느는 값 후보(R06a-5 · R04-3)는 판 R8의 물음 후보로, 평판 셈(046-3)은 R07의 가름으로 넘긴다(결정 2224 — 메인이 대신 고를 수 있는 폭 안). N1은 사용자가 이미 골랐다(R2-1 가).

## 목표와 범위

**확인할 결과**

1. 헛손질에 속은 패턴이 물러선 플레이어에게 헛치면 빈틈이 없다(N1). 헛손질이 없는 상대의 판은 한 줄도 다르게 돌지 않는다(이벤트 골든 같음).
2. 교전에서 맞을 때 깎이는 자세 칸이 `OpponentData`의 칸이 되고, 기본값 1이라 모든 판이 같다(T8).
3. 져 주기 정산에서 높이 틀림 · 다시 쥠으로 맞은 줄이 "막으려다 맞음"으로 읽힌다(T4, 글만). 져 주기 의뢰 일곱 파일이 조건의 값 열셋을 제 파일에 들고 있다(T9, 값 그대로). 패턴 상대의 실제 판(T5)과 멈춤 · 멈칫(T11)이 테스트 칸을 가진다.
4. 꽉 찬 flags(이야기 420 · flags 1481)에서 `TaleLine.build`가 문턱 100ms 아래로 내려온다(092-2). 줄 · 표시의 결과는 골든 그대로.
5. 영영 설 수 없는 이야기에 `tale_missed`가 적히지 않고, 앞 이야기가 늦어 못 만난 속편은 지금처럼 늦게 선다(055-1 · 059-9).
6. 값 후보 넷과 "R06 뒤에 다시 잴 것" 넷이 저마다 갈 곳으로 닫힌다(결정 2220 · 2224 · 2225).

**범위 밖**: 값 바꾸기(막아냄 문턱 · 의심 값 · 무장 해제의 짧은 틈 · 평판 셈), 버릇, 교전 피격 칸의 HUD 줄(칸을 1이 아닌 값으로 쓰는 상대가 생길 때), `Commission.allowed_by`(`commission.gd` — R08a의 파일) · `StoryLine`(스토리 갈래의 파일) 고침, 판(판 R6의 T15는 판 R8로 옮겨졌다 — 로드맵 4절).

## 설계 결정

- **2216. N1 — 속은 패턴의 헛침도 빈틈 0.** `opponent_brain.gd:191~194`의 조건 `feint_bitten and (BLOCKED or PARRIED) and recovery > 0.0`에 `WHIFF`를 더한다. 헛친 뛰어들기(뿌리 `dive`)도 이 줄이 196행의 굴림보다 앞이라 굴리지 않고 0이다(속은 막힘과 같은 꼴 — 결정 671 "확률보다 앞이라 '안 열림'이 아니다"). `_opens_with_legs`는 난수를 부르지 않으니 난수 줄은 밀리지 않는다. `last_bitten = true`도 같이 서서 `duel_core.gd:536`의 `_closed_until`과 STRIKE의 `bitten`이 붙는다. `whiff_count`(버릇 "헛치게 함"의 셈, 179~180행)는 그대로 센다 — 플레이어가 헛치게 한 것은 맞고, 베아트리체의 버릇은 "스친 부위"라 지금 닿는 판이 없다. 되돌리기 쉽다(조건 한 낱말).
  - 화면 글: `duel_hud.gd:819~820`의 STRIKE · `bitten` 글이 결과를 "패리 / 막음" 둘로만 가른다 → 헛침이면 "헛침 — 속아서 틈이 없다"(815~817행 `closed` 줄과 같은 셋 가름). `opponent_view.gd:346~349`("속았다") · `duel_summary.gd:83`("잃은 빈틈") · `feel_fx` · `hit_feel` · `player_sword_view`는 결과를 가리지 않아 그대로 맞다.
- **2217. T8 — 교전 피격 칸.** `OpponentData`에 `@export var engage_hit_posture_loss := 1`(`close_hit_posture_loss` 바로 위, 같은 꼴의 한 줄 주석 "1보다 작은 값은 1로 본다"). `duel_core.gd:522` `var loss := 1` → `var loss := maxi(opponent_data.engage_hit_posture_loss, 1)`. 상대 `.tres`는 하나도 고치지 않는다(기본값이 지금 값). 이벤트 골든의 `data_sha`는 파일 해시라(`tests/event_digest.gd:148~156`) 스크립트에 칸을 더해도 움직이지 않는다. HUD의 "밀착에서 맞으면 자세 %d칸" 줄(`duel_hud.gd:176~177`)의 짝은 만들지 않는다 — 이 칸을 쓰는 상대가 생기는 계획이 더한다(BACKLOG R06-1).
- **2218. T4 — 글만.** `DuelTypes.SITUATION_NAMES`(`duel_types.gd:30`)는 고치지 않는다: HUD(`duel_hud.gd:791~797`)와 결투 요약(`duel_summary.gd:173~180`)은 `guard_miss`로 이미 "높이가 틀린 막기" · "떼었다 다시 누른 막기"를 가른다. 틀리는 곳은 져 주기 정산 한 곳(`throw_undetected_condition.gd:156` "%s 상태로 맞음")뿐이고 이 조건은 `guard_miss`를 세지 않는다. 그래서 조건에 `const TAKEN_LABELS := ["무방비 상태로 맞음", "막으려다 맞음", "공격 중 상태로 맞음"]`을 두고 156행이 `"%s %d회" % [TAKEN_LABELS[situation], n]`을 쓴다 — 첫째 · 셋째 줄의 글자는 지금과 같다. 의심 값(5 · 20 · 0)은 그대로(R01 T4 "의심 5짜리 길은 뜻에 맞아 둔다"). 정산 글을 읽어 가르는 `tests/duel_stats.gd:1005`의 `DT.SITUATION_NAMES[1]`은 `ThrowUndetectedCondition.TAKEN_LABELS[1]`로 바꾼다(1003행의 "무방비"와 `tests/measure_bot_tests.gd:357`은 그대로 맞다).
- **2219. T9 — 값을 파일에.** `ThrowUndetectedCondition`을 쓰는 `.tres` **일곱**(Grep `throw_undetected_condition` — `commissions/throw_match` · `variants/throw_bet` · `variants/after_baker` · 사본 `throw_match_s1_late` · `throw_match_s1_failed` · `throw_bet_s1_kept` · `throw_bet_s1_failed`)의 `condition_throw` sub_resource에 `@export` 열셋(`unguarded_suspicion` 20 · `wrong_guard_suspicion` 5 · `in_attack_suspicion` 0 · `idle_period` 6.0 · `idle_suspicion` 15 · `far_allowance` 8.0 · `far_suspicion_per_second` 5.0 · `min_duration` 30.0 · `early_loss_suspicion` 30 · `min_blocks` 4 · `few_blocks_suspicion` 20 · `min_touches` 2 · `few_touches_suspicion` 15)을 `script = ExtResource(...)` 줄 아래에 지금 기본값 그대로 적는다. 사본도 같은 값(T426 ④의 사본 같음이 그대로 선다). 편집기로 다시 저장하면 기본값과 같은 줄이 지워질 수 있다 — T503이 글자로 지킨다. 스크립트의 기본값은 그대로 둔다(테스트의 `ThrowUndetectedCondition.new()` 열 군데가 기대는 값).
- **2220. T3 닫음 — 값 그대로.** 막아냄 문턱 4는 판 R6a-3의 답 "그대로(4)"로 정해졌다. 셈의 단위는 "타격마다"(R01 T3 · 결정 768)로 한결같다. R06에서 할 것은 T9로 그 값을 파일에 적는 것뿐이다.
- **2221. T5 · T11 · R06a-5의 자료점.** T5는 실제 패턴 상대 둘(바르톨로 `throw_match` · 베아트리체 `after_baker`)의 판을 대본 손으로 돌리는 칸(T502), T11은 멈춤 · 멈칫 동안 의심이 움직이지 않는 칸(T504)이다. T502의 "정석 손"(막고 빈틈에만 받아친다 · 섣부른 공격 0)은 제 의심과 "공격 없이" 횟수를 `INFO T502` 줄로 남긴다 — R06a-5(정석 손에도 "공격 없이"가 붙는가)의 사람 손 쪽 자료점이고 단언하지 않는다(값을 바꿀지는 판 R8 후보 — 2224).
- **2222. 092-2 — 한 번 훑는 표, 공개 함수는 그대로.** `tale_line.gd`의 공개 정적 함수(`back_day` · `declines` · `is_unfinished` · `first_day` · `is_closed` 등 — DayState · 카운터 · 테스트가 낱으로 부른다)는 몸통 · 서명 그대로 둔다. 무거운 네 입구(`build` · `on_close` · `waiting` · `base_for`)만 처음에 flags를 한 번 훑어 표를 만들고 안쪽 함수(`_candidates` · `_place` · `_is_keeper` · `_chapter_key` · `_put_key_head` · `_still_in` 둘레)가 표를 읽는다. 표: ① 글자 집합(`Dictionary` flag → true — `flags.has`의 갈음) ② `tale_later.` 표시의 id별 `[다시 올 날의 최대, 돌려보낸 횟수의 최대, 표시 있음]`(꼬리 셈은 `_later_tail` · `back_day` · `declines`와 같은 규칙) ③ 장 id별 `StoryLine.chapter_first_day`의 캐시(한 부름 안에서만). `allowed_by` · `_missing_end_flag` · `_excluded_by`의 집합판은 `tale_line.gd` 안의 비공개 함수로 둔다(`commission.gd` 0줄). 표의 id 뽑기는 "이야기 id에 점이 없다"에 기댄다 — T505가 지킨다. 같음은 T505(공개 함수와 표 길의 답을 흩은 flags에서 견줌)와 골든 그대로(C2a)가 지킨다. 되돌리기 쉽다(입구 넷의 첫 줄과 안쪽 서명).
- **2223. 055-1 · 059-9 — "영영 못 서는" 이야기만 거른다.** `on_close`(165~178행)의 거름 `_excluded_by(tale.commission, out)`을 `_never_stands(tale, tales, marks, day)`로 넓힌다. 참이 되는 것은 둘: ⓐ `excluded_flags` 가운데 하나가 이미 있다(지금 그대로 — flags의 이 표시들은 지워지지 않는다) ⓑ `requires_flags` 가운데 아직 없는 플래그 f가 있고, **f를 남기는 이야기**(`tales` 가운데 의뢰 또는 짝의 `sets_flags ∪ success_flags`에 f가 있는 것 — `DayState`가 플래그를 남기는 길이 이 둘이다, `day_state.gd:760~766` · 결정 1587)가 **하나 이상 있으며 모두 끝났다**(닫힘 `tale_closed` · 제 `excluded_flags`에 걸림 · `until_day > 0`이고 `day >= until_day`). f를 남기는 이야기가 `tales`에 없으면(장 · 연계 · 되풀이 의뢰가 남기는 플래그) 지금처럼 적는다.
  - **단순 `allowed_by`를 버린 까닭**: 첫날에 앞 플래그가 없다고 표시를 안 적으면, 앞 이야기를 늦게 만나 플래그가 뒤에 생긴 가게에서 속편이 영영 서지 않는다(`is_unfinished` 92행은 첫날 · `tale_missed` · `tale_later` 셋 가운데 하나로만 선다). 이것은 `commissions.md` 39행의 "앞 이야기가 늦어 못 만난 이야기는 다시 선다"를 깬다. 예: 10일차의 `washer_hand`(requires `washer_done`)는 `washer_ledger`(6일차, `washer_done`을 남김)를 11일차에 만난 가게에서 지금은 12일차부터 다시 선다 — 이 길은 남긴다.
  - **이미 적힌 헛표시도 지운다**: 같은 폐점에서 `tale_missed.<id>`가 있는 이야기가 ⓐ · ⓑ로 영영 못 서면 그 표시를 지운다(첫날에 남길 이야기가 아직 열려 있어 적었는데 뒤에 그 이야기를 돌려보낸 가게 · 옛 저장). `on_close`의 머리 주석(163~164행)을 한 줄로 고친다.
  - 기대는 것: 끝 없는 이야기의 `requires_flags` 가운데 이야기가 남기는 플래그는 이야기 아닌 의뢰(장 · 연계 · 되풀이 · 사본)가 `sets_flags`로도 `success_flags`로도 남기지 않는다(지금 `sided_hatter` ← `pair_hatter` · `sided_baker` ← `pair_baker`(`pair_hatter`의 짝) · `washer_done` ← `washer_ledger`뿐, 셋 다 `sets_flags` — Grep). 이 기댐이 깨지면(이야기 P와 이야기 아닌 Q가 같은 f를 남김) P가 닫혀도 Q가 뒤에 f를 남길 수 있는데 ⓑ가 표시를 안 적어 속편이 영영 서지 않는다 — 그래서 런타임에서 `data/commissions/` 전체를 훑지 않고(092-2의 빠르기), T506 (마)가 데이터로 막는다: 그런 데이터를 넣는 계획은 테스트가 깨져 알게 되고, 그때 그 계획이 `tale_line.gd`에 ⓑ가 보지 않을 플래그의 이름 목록(상수 한 줄 — 그 f는 지금처럼 적힘)을 더하거나 데이터를 바꾼다.
- **2224. 값 후보의 갈 곳(메인이 대신 고름).** R06은 값을 바꾸지 않는다. **R06a-5**(정석 손의 "공격 없이")와 **R04-3**(무장 해제의 읽기가 점수로 보상되지 않음)은 의심 셈 · 무장 해제 채점에 규칙을 더하는 고침이라 **판 R8의 물음 후보**로 넘긴다 — R08d의 planner가 판 R8에 싣을지 정하고, 싣지 않으면 BACKLOG에 그대로 선다. R06a-5에는 T502의 `INFO` 줄을 자료로 붙인다. **046-3**(평판의 "해냈다"가 점수 문턱을 따름)은 결투의 손맛이 아니라 평판 셈의 규칙이라 연습 화면의 판 R8에 맞지 않는다 → **R07의 가름**(남은 것을 BACKLOG로 · 사용자에게 물을 것으로). 되돌리기 쉽다(BACKLOG 줄의 "→" 칸).
- **2225. "R06 뒤에 다시 잴 것"을 바뀐 것 0으로 닫는다.** 068b-3(`amendsrash` — 세라피나) · 070-2(`nino4`) · 071-4(`edict5`) · 069-1(바스티아노 `basti*`)의 판은 R06이 판정을 바꾸지 않는다: N1은 헛손질을 가진 06 베아트리체에서만 서고(다른 상대에게는 `feint_bitten`이 늘 거짓), T8은 기본값이 지금 값이다. 이벤트 골든 전부(모든 상대 · 단 1 · last · 봇 둘 `first_blood` · `parry`)가 같음이 그 증거다. 봇 단계는 다시 돌리지 않는다. 069-1의 남은 몫(바스티아노 막는 법의 버릇 줄)은 R06의 것이 아니라 BACKLOG에 그대로 둔다(R07이 가름).
- **2226. 커밋 나눔과 골든 차례.** C1(결투 · 조건 · 데이터 — 골든 같음) → C2a(092-2 표 — 골든 같음이 같음의 증거) → C2b(055-1 — 걷기 골든을 다시 씀) → C3(문서). C2a와 C2b를 나누는 까닭: 표가 결과를 바꾸지 않음을 골든이 따로 증명하게 하고, C2b에서 움직인 골든 줄은 055-1의 몫으로만 읽히게.

## 작업 목록

구현은 Sonnet 구현자가 한다(작업 1~4를 한 구현자, 5를 한 구현자, 6을 한 구현자 — 작업마다 새로 부름). 지시문에 늘 옮길 것: Edit로만 고치고 고친 뒤 다시 읽지 않는다 · 30KB 넘는 파일(`duel_core.gd` · `duel_hud.gd` · `opponent_view.gd`)은 적힌 줄 범위만 읽는다 · 새 이름은 쓰기 전에 Grep(0건이어야) · 로드한 자원을 고치지 않는다 · 범위 밖에서 본 것은 고치지 말고 보고 · 코드 주석은 "왜"만 한 줄(결정 번호).

### 작업 0 — 나무 다시 보기 (메인, 코드 0줄)

- ① `git log c273f3c..stage6-content --name-only`로 공용에 새 커밋이 R06의 파일(아래 "공용 파일" 절)을 건드렸는지 본다 — 건드렸으면 그 파일:줄을 다시 읽고 이 계획의 줄 번호를 고쳐 지시문에 옮긴다.
- ② 새 이름 Grep 0건: `engage_hit_posture_loss` · `TAKEN_LABELS` · `_never_stands` · `"T50[0-6]"`.
- ③ 수: `throw_undetected_condition` 을 싣는 `.tres` = 7, `^feint = true`를 가진 데이터 = `opponent_06.tres` 하나, 이야기 id(`data/tales/*.tres`의 `id = &"…"`)에 점 0.
- ④ 2223의 기댐: 끝 없는 이야기(의뢰 · 짝 모두 `sets_flags` 빔)의 `requires_flags`를 모아, 그 플래그를 `sets_flags` **또는 `success_flags`**로 가진 의뢰를 `data/commissions/` 전체(하위 폴더 포함)에서 두 칸 다 Grep — 이야기의 의뢰(또는 그 짝 — 짝은 그 이야기의 몫으로 센다)만 남기는지. 아니면 그 플래그 이름을 작업 6 지시문에 적는다(`_never_stands`의 ⓑ가 그 f를 보지 않는 이름 목록 상수에 넣어 지금처럼 적히게 하고, T506 (마)는 그 목록의 이름을 빼고 센다).
- 완료 확인: 넷의 결과를 메인의 작업 메모에 적는다(계획은 고치지 않는다 — 줄 번호가 밀렸으면 지시문에만).

### 작업 1 — N1 속은 헛침 (C1)

- 대상: `scripts/ai/opponent_brain.gd` 191~194행(주석 한 줄 포함), `scripts/duel/duel_hud.gd` 819~820행(`_describe`의 STRIKE · `bitten` 줄 — 805~830행만 읽는다), `tests/feint_tests.gd`(T500 칸).
- 고침: 결정 2216. 조건은 `feint_bitten and (result == R.BLOCKED or result == R.PARRIED or result == R.WHIFF) and recovery > 0.0`. 주석은 "속은 패턴은 막아도 헛쳐도 빈틈이 없다(결정 671 · 2216)". HUD 글은 `"%s — 속아서 틈이 없다" % ("헛침" if WHIFF else "패리" if PARRIED else "막음")`.
- T500(`feint_tests.gd`, T135 옆 — `_route_a` · `_cfg` · `_run` · `_strikes_of` · `_expect_strike`를 쓴다): ① 교전에서 헛손질의 칸을 막아 속은 뒤(`FEINT.bitten` 참) 진짜 타격 전에 멀리로 물러나 헛치게 하면 STRIKE가 `WHIFF` · `recovery` 0 · `bitten` 참이고 상대가 곧바로 대기다 ② 같은 길에서 속지 않고(헛손질의 칸을 막지 않고) 물러나면 지금처럼 `recovery = 뿌리 recovery_time × whiff_recovery_multiplier`(> 0) · `bitten` 없음 ③ 뿌리가 `dive`인 길에서 속고 헛치게 하면 굴림 없이 0(`closed` 없음 — "안 열림"이 아니다) ④ `_describe`의 글이 "헛침 — 속아서 틈이 없다". 진짜 타격의 tell은 물러섬이 끝날 만큼 길게 짓는다(`_strike`의 tell 칸). T135의 다른 단언은 그대로 서야 한다.
- 완료 확인: 작업 4 뒤의 C1 확인(아래 "확인" ①)에서 T500 · T135 OK, 이벤트 골든 OK.

### 작업 2 — T8 교전 피격 칸 (C1)

- 대상: `scripts/ai/opponent_data.gd` 18~19행 위, `scripts/duel/duel_core.gd` 520~526행(이 범위만 읽는다), `tests/core_tests.gd`(T501 칸 — `_add(…, "T501", …)` 꼴, 213행 둘레 `close_hit_posture_loss`를 쓰는 26번 칸들을 본뜬다).
- 고침: 결정 2217. 상대 `.tres` 0줄, HUD 0줄.
- T501: ① 새 `OpponentData`의 `engage_hit_posture_loss`가 1 ② 값 2인 상대에게 교전에서 무방비로 맞으면 STRIKE `posture_loss` 2(남은 자세가 1이면 1) · 밀착에서는 `close_hit_posture_loss` 값 그대로 ③ 값 0은 1로 본다 ④ `data/opponents/*.tres` 가운데 이 칸을 적은 파일 0(기본값이 판을 정함을 지킴).
- 완료 확인: C1 확인에서 T501 · T26 둘레 칸 OK, `scene_tests`의 144행 둘레 칸 OK.

### 작업 3 — T4 글 · T9 값 · T5 실제 판 (C1)

- 대상: `scripts/commission/throw_undetected_condition.gd`(150~157행과 머리에 상수), `tests/duel_stats.gd` 1005행, 져 주기 `.tres` 일곱(결정 2219의 목록), `tests/commission_tests.gd`(T502 · T503 칸 — 466~ `_throw_duel`과 486행 둘레를 본뜬다).
- 고침: 결정 2218 · 2219. `.tres`는 sub_resource `condition_throw`의 `script = …` 줄 아래 열세 줄만 더하고 다른 줄 · `load_steps`는 건드리지 않는다(sub_resource 수가 같다).
- T502(T5 · T4): ① 바르톨로(`throw_match`, 1단)와 베아트리체(`after_baker`, 1단)를 `_throw_duel`로 대본 손에 돌린다 — 손은 35초 동안 맞는 방향 · 높이로 막고 빈틈에만 받아친 뒤 막기를 놓고 맞아 진다(시드 고정). 둘 다 `PLAYER_DEFEATED`, 조건이 센 막아냄 수 = 기록의 STRIKE 가운데 `BLOCKED` · `PARRIED` 수(타격마다 — T3의 단위, 속은 막힘도 막힘으로 셈), `evaluate` = 100 − `explain` 끝 줄의 의심도, 30초 넘게 버텼으니 "초도 안 되어" 줄 없음 ② 손으로 만든 기록(`pair_tests.gd:175` `_throw_rec` 꼴)에 `situation` WRONG_GUARD · `guard_miss` `height`인 STRIKE 하나 → `explain`에 "막으려다 맞음 1회 — 의심 +5", "틀린 방향 막기" 0 ③ 무방비 · 공격 중 줄의 글자는 바뀌지 않음("무방비 상태로 맞음 1회" · "공격 중 상태로 맞음 1회") ④ `INFO T502 정석 손 <상대> 충족도 <n> · 공격 없이 <k>번` 두 줄(단언 없음 — 결정 2221).
- T503(T9): `data/` 아래 `.tres` 가운데 `throw_undetected_condition.gd`를 싣는 파일 전부(지금 일곱 — 수를 단언하지 않고 다 돈다)에서 ① 그 sub_resource 글자에 열세 칸의 이름이 다 있다 ② 읽은 조건의 값이 `ThrowUndetectedCondition.new()`의 값과 같다.
- 완료 확인: C1 확인에서 T502 · T503 · T426 · 기존 져 주기 칸(`commission_tests` · `pair_tests` · `lunge_tests` · `part_effect_tests` · `score_script_tests` T490) OK. UI 장이 바뀌면 그 장이 져 주기 결과 장이고 바뀐 줄이 "막으려다 맞음"뿐이어야 한다.

### 작업 4 — T11 멈춤 · 멈칫과 의심의 시계 (C1)

- 대상: `tests/pause_tests.gd`(T504 칸 — T98의 `_physics_process` 걸음과 `hit_feel_tests.gd` T211의 멈칫 세우는 길을 본뜬다). 게임 코드 0줄.
- T504: 져 주기 의뢰(`throw_match`)로 결투 장면을 엔진 걸음(`_physics_process`)으로 돌린다. ① 교전에서 `pause()` 뒤 10초 어치 tick을 흘려도 `core.time`과 조건의 `live_meter`(value · pending)가 그대로이고 "공격 없이" 횟수가 늘지 않는다(idle_period 6초를 넘는 길이) ② 스침을 맞아 멈칫이 선 tick들 동안 `live_meter`가 그대로 ③ 같은 입력을 `advance`로만 걸은 판과 끝의 `evaluate`가 같다.
- 완료 확인: C1 확인에서 T504 · T98 · T211 OK.

### 작업 5 — 092-2 한 번 훑는 표 (C2a)

- 대상: `scripts/economy/tale_line.gd`(끝까지 — 30KB 아래라 다 읽어도 된다), `tests/tale_tests.gd`(T505 칸).
- 고침: 결정 2222. 공개 함수의 몸통 · 서명 0줄. 입구 넷(`build` 215~246 · `on_close` 165~178 · `waiting` 182~188 · `base_for` 193~209)의 첫머리에서 표를 한 번 만들고, 안쪽 함수(298행부터 끝까지)는 flags 대신 표를 받는다. `StoryLine` · `Commission` 0줄.
- T505: ① `data/tales/`의 모든 이야기 id에 점이 없다 ② 실제 일정의 이야기 목록(`DaySchedule.tales`)과 흩은 flags 몇 벌(빈 것 · `tale_later.` 꼬리 하나 · 꼬리 둘 · 숫자 아닌 꼬리 · 앞머리만 같은 id · `tale_closed` · `tale_missed` · 장 표시) × 날 몇에서, 표 길의 답(`back_day` · `declines` · `_has_later_mark` · `is_unfinished` · `first_day`의 표 판)이 공개 함수의 답과 같다. `build`의 결과가 같음은 새로 찍지 않고 골든(C2a의 SAME)이 지킨다.
- 완료 확인: C2a 확인(아래 ②) — 걷기 골든 · 줄 골든 모두 SAME, 그리고 verifier가 `tests/run_frame_probe.ps1`의 `probe,build_full,<ms>`가 **100 아래**(바탕 243 — 결정 2190), `build_now`가 바탕(1.5ms)의 두 배 안.

### 작업 6 — 055-1 헛표시 (C2b)

- 대상: `scripts/economy/tale_line.gd` `on_close`(163~178행)와 새 비공개 `_never_stands`, `tests/tale_tests.gd`(T506 칸 · T308 (마) 1502~1510행 둘레의 `stray_missed`), `tests/week2_frame_tests.gd:1099`의 주석 한 줄(헛표시가 사라졌다는 뜻으로 — 셈 0줄).
- 고침: 결정 2223(ⓐ · ⓑ · 이미 적힌 표시 지우기). 작업 5의 표를 쓴다. ⓑ의 "f를 남기는 이야기"는 이야기의 의뢰와 그 짝의 `sets_flags`와 `success_flags`를 함께 본다. 이미 적힌 표시 지우기는 `tale_line.gd` 169행의 `first_day(tale, out) != day` 거름보다 앞에서, 모든 끝 없는 이야기에 대해 돈다(첫날이 지난 이야기의 옛 표시도 지우도록).
- T506: 손으로 만든 이야기 셋(앞 이야기 P가 플래그 f를 남김 · 속편 S가 f를 requires · 끝 없음 · 첫날 d)으로 ① P가 닫힌 가게의 d일 폐점 → S의 `tale_missed` 없음 ② P가 아직 열린 가게 → 적힌다(지금 그대로), 그 뒤 P를 정산해 f가 생기면 d+2일 줄에 S가 다시 선다(`build`의 `returned`에 S — 늦게 선 속편의 지킴) ③ ②의 가게가 P를 돌려보내 닫으면 그날 폐점이 S의 표시를 지운다 ④ f를 남기는 이야기가 목록에 없으면 적힌다(지금 그대로) ⑤ `excluded_flags`에 걸리면 적히지 않는다(지금 그대로) ⑥ ①의 변형 — P가 f를 `sets_flags`가 아니라 `success_flags`로만 남겨도 같은 답(P가 열려 있으면 적힘 · 닫히면 안 적힘) (마) 실제 데이터: `data/commissions/` 전체(하위 폴더 포함)의 `.tres`를 읽어 두 칸(`sets_flags` · `success_flags`)을 다 훑고, 끝 없는 이야기의 `requires_flags` 가운데 이야기(의뢰 또는 짝 — 짝은 그 이야기의 몫)가 남기는 플래그를 이야기 아닌 의뢰가 어느 칸으로도 남기지 않음(작업 0 ④가 목록에 넣은 이름은 뺀다).
- T308 (마): 끝의 `stray_missed`를 "allowed_by인 것만"이 아니라 **장 밖 이야기의 `tale_missed` 전부**로 세어 0을 단언한다(그 걷기는 돌려보내기를 거듭하니 앞 이야기가 다 닫힌다 — 0이 아니면 그 id와 까닭을 보고하고 멈춘다).
- 완료 확인: C2b 확인(아래 ③)과 골든 다시 쓰기.

### 작업 7 — 문서 (C3, 메인)

- `docs/DECISIONS.md`: "계획 R06" 절 — 결정 2216~2226과 실행 줄(확인 결과 · 골든 다시 쓴 범위 · 프로브 수 · T502 INFO 두 줄).
- `docs/BACKLOG.md`: 055-1 · 059-9 · 092-2 · 065-1(이번 다시 쓰기 기록) 닫음, R06a-5 · R04-3에 "→ 판 R8 물음 후보(결정 2224, T502 INFO)", 046-3에 "→ R07 가름", 068b-3 · 070-2 · 071-4의 "→" 칸에 "R06 몫 닫음(바뀐 것 0, 2225) → 판 R8이 R04-3 · R06a-5의 값을 바꾸면 그 계획이 다시 잰다", 069-1에 "R06 몫 닫음, 버릇 줄은 남음", 새 줄 R06-1(교전 피격 칸의 HUD 줄 — 칸을 쓰는 상대가 생길 때).
- `docs/rules/duel.md` 53행 둘레(밀착 피격) 한 구절: 교전 피격도 상대의 칸(`engage_hit_posture_loss`, 기본 1). 3장 헛손질 글은 그대로(결정 550).
- `docs/rules/commissions.md` 42행 한 구절: "`tale_missed`는 영영 설 수 없는 이야기(막는 표시가 있거나 앞 플래그를 남길 이야기가 다 끝남)에는 적지 않고 지운다".
- `docs/plans/R01-rules-audit.md`는 고치지 않는다(끝난 계획). `docs/PROGRESS.md` 끝 · `docs/HANDOFF.md` 규칙 갈래 문단("다음은 R08a") · 보고서 `docs/reports/R06-fixes.md` · CLAUDE.md 9장의 "진행 중 ②" 한 구절(R06 끝 · 다음은 R08a).
- 완료 확인: 문서 커밋 앞에 아래 "확인" ④(`-Full`)가 OK.

## 확인

모두 메인이 전경으로 `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn r06 -Budget 450`(PARTIAL이면 같은 명령을 다시). 봇 단계(`-Bots`)는 돌리지 않는다(결정 2225) — 아래 ①의 예외 하나만.

- **① C1 커밋 앞**(작업 1~4): 판정 코드(`opponent_brain.gd` · `duel_core.gd`)가 바뀌어 통계 층까지 고른다. 기대: `CHECK: OK` · T500~T504 OK · 이벤트 골든 OK(skipped 0, **움직인 줄 0** — 헛손질은 06뿐이고 골든의 봇 `first_blood` · `parry`는 속은 패턴 동안 멀리로 물러서지 않는다고 본다) · 통계 층 띠 안 · UI 장 같음(바뀌면 작업 3의 기준). 06의 골든 줄이 움직이면: 그 줄의 이벤트를 바탕과 견줘 다른 것이 "속은 패턴의 헛침 recovery 0 · bitten"에서만 비롯되는지 verifier(차례 `r06`, `wait_turn.ps1`을 메인이 백그라운드로)가 가린 뒤 그 줄만 다시 쓰고, `-Bots pairspar,pairsparclean`(베아트리체 · 속는 봇 / 안 속는 봇)으로 띠를 본다 — `pairsparclean`은 바탕과 같아야 한다. 다른 상대의 줄이 움직이면 멈추고 보고.
- **② C2a 커밋 앞**(작업 5): 기대 `CHECK: OK` · T505 · tale 칸 전부 OK · 걷기 골든(`storygold` · `storygold100` · T231 `tale_walk_42`)이 **모두 SAME**. 하나라도 움직이면 표의 결함이다 — 골든을 다시 쓰지 않고 고친다. 그 뒤 verifier(차례 `r06`)가 `tests/run_frame_probe.ps1` 한 번: `build_full` < 100ms · `build_now` ≤ 3ms를 보고. 넘으면 어느 셈이 남았는지(예: `StoryLine.state`)를 재어 보고하고, 스토리 파일이면 고치지 않고 BACKLOG 092-2에 남긴다.
- **③ C2b 커밋 앞**(작업 6): 첫 실행은 걷기 골든에서 FAIL을 예상한다 — 돌려보내는 손(`decline`)의 줄에서 앞 이야기를 닫은 뒤의 `tale_missed.return_hatter` · `return_baker`가 빠진다(예: `tests/golden/tale_walk_100.txt` 208행부터 — 8일차에 `tale_closed.pair_hatter`와 함께 서 있다), `washer_hand`는 `washer_ledger`가 닫힌 날부터만 빠진다. verifier(차례 `r06`)가 새 걷기를 찍어 바탕 골든과 줄마다 견주고 **다른 것이 flags 칸(과 그 수 칸)에서 `tale_missed.<id>`가 빠진 것뿐**인지 보고한다 — 그렇다면 `tests/run_story_walk.ps1`로 다시 쓴다: `-Mode base -Old14 -Days 42 -WriteGolden` · `-Mode base -Old14 -Days 42 -NoStory -WriteGolden` · `-Mode base -WriteGolden` · `-Mode base -NoStory -WriteGolden`(그 머리 3~22행의 쓰는 법). 늘 해냄 손의 골든(`story_walk_42` · `_100` · `_500`)은 SAME을 기대하고, 움직이면 같은 기준으로 가린 뒤 `-Hands always -WriteGolden`(42 · 100) · `-Long -Hands always -WriteGolden`(500). 다른 칸(날 · 줄의 의뢰 · 평판 · 돈 · 장)이 움직이면 멈추고 보고. 다시 쓴 뒤 check.ps1 → `CHECK: OK`.
- **④ 문서 커밋 앞**(계획 번호가 R06 → R08a로 바뀐다): `check.ps1 -Turn r06 -Full -Budget 450`을 OK까지. 그 트리가 R08a의 믿는 바탕이다.

## 규칙 갈래가 건드릴 공용 파일 (스토리 갈래에 알릴 것)

메인이 작업 0 뒤 `docs/HANDOFF.md`의 규칙 갈래 알림 줄로 남긴다.

| 파일 | 고침 | 스토리 쪽에 미치는 것 |
|---|---|---|
| `scripts/ai/opponent_brain.gd` 191~194 | 조건에 WHIFF | 06 베아트리체의 판에서 속은 뒤 물러서면 빈틈 없음 — 06 봇 판의 띠가 조금 움직일 수 있다 |
| `scripts/ai/opponent_data.gd` · `scripts/duel/duel_core.gd` 522 | 새 칸 `engage_hit_posture_loss`(기본 1) | 없음. 새 상대가 교전 피격 2칸을 쓰려면 이 칸 |
| `scripts/duel/duel_hud.gd` 819~820 | 속은 헛침의 글 | 없음 |
| `scripts/commission/throw_undetected_condition.gd` · `tests/duel_stats.gd` 1005 | 정산 줄 "막으려다 맞음" | 져 주기 결과 장의 글 |
| `data/commissions/throw_match.tres` · `variants/throw_bet` · `after_baker` · `throw_match_s1_late` · `_s1_failed` · `throw_bet_s1_kept` · `_s1_failed` | 조건 sub_resource에 값 열셋 | 이 파일의 사연 · 플래그를 고치는 계획은 열세 줄을 지운 채 다시 저장하지 않는다(T503). 새 져 주기 사본도 열세 줄을 든다 |
| `scripts/economy/tale_line.gd` | 표(092-2) · `on_close`(055-1) | 이야기를 늘리는 계획의 바탕. 헛표시가 사라져 `tale_walk_42` · `_100` · `_nostory`(그리고 움직였으면 늘 해냄 골든)를 R06이 다시 쓴다 — 스토리가 같은 골든을 다시 쓰는 계획은 R06의 커밋 위에서 |
| `tests/feint_tests.gd` · `core_tests.gd` · `commission_tests.gd` · `pause_tests.gd` · `tale_tests.gd` · `week2_frame_tests.gd`(주석) | T500~T506 · T308 (마) | 테스트 번호 T500~T506은 규칙 갈래 몫 |

## 위험

- **R1 표의 결함**(작업 5): 같음은 T505와 골든 SAME이 지킨다. C2a에서 골든이 움직이면 고칠 것이지 다시 쓸 것이 아니다(확인 ②).
- **R2 2223의 셈이 남길 이야기를 놓침**: 앞 이야기의 앞 이야기(사슬)는 한 단만 본다 — 놓치면 지금처럼 표시가 남을 뿐(해 없음, 보수적). 반대쪽 위험(이야기 아닌 의뢰가 같은 f를 `success_flags`로 남기는데 ⓑ가 표시를 안 적음 — 속편이 영영 안 섬)은 작업 0 ④와 T506 (마)가 `data/commissions/` 전체의 두 칸으로 막는다.
- **R3 편집기의 다시 저장**: 기본값과 같은 열세 줄이 지워질 수 있다 → T503.
- **R4 프로브가 100ms를 못 넘음**: 남은 셈이 `StoryLine`(스토리 파일)이면 고치지 않고 보고(확인 ②). 092-2는 그 몫만 열어 둔다.
- **R5 스토리 갈래와 겹침**: 스토리는 096d2 앞에서 멈춰 있다. 작업 0 ①이 공용의 새 커밋을 본다.

## 미룬 것

- R06a-5 · R04-3 → 판 R8 물음 후보, 046-3 → R07(결정 2224).
- 교전 피격 칸의 HUD 줄 → BACKLOG R06-1(결정 2217).
- 069-1의 남은 몫(바스티아노 막는 법의 버릇 줄) → BACKLOG 그대로(결정 2225).

## 검토 대응

- v2 · tech T1: 넓힘으로 풀었다 — 결정 2223 ⓑ(`sets_flags ∪ success_flags`, 의뢰와 짝) · 2223 "기대는 것"(이야기 아닌 의뢰가 같은 f를 남기면 깨지는 까닭과 그때의 처리) · 작업 0 ④(두 칸 · 전체 · 짝은 이야기 몫) · 작업 6 고침과 T506 ⑥ · (마) · R2.
