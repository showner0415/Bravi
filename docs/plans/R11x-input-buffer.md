# 계획 R11x — 선입력 (회수 · 걸음 중의 W · S · 좌클릭을 맡아 READY에 한 번)

- 계획 번호: R11x (로드맵 `docs/plans/R11-fourth-bundle-roadmap.md` — 5절 E1(189행) · **E8**(196행), 6절 R11x 줄(209행), 7절 ⑤(234행), 9절 R11x 줄(256행), 위험 W5(273행). 넷째 묶음의 셋째 덧계획 — 판 R14 뒤 · R11r 앞(5304))
- 버전: **v1.1** (2026-12-15)
- 고침(v1 → v1.1, 검토 1회차 design APPROVE · tech REVISE — 메인이 통과 조건대로 고침): **T1**(봇 `early` 손의 꺼내기 · 막기 — 5325 ③~⑤ · 1-6 · T571 ④ ⑤) · **T2**(T569의 B는 칸 0 사본 + 단언 셋). 비차단 둘도 받음: tech — 쏘는 자리를 "그 시각의 전이를 다 다룬 뒤"로(5323 · R3), design — 문 ⓐ의 1차 견줌을 같은 손의 켜짐 · 끔 짝으로.
- 개발 단계: CLAUDE.md 9장 단계 밖 갈래(규칙 갈래 R — 진행 중 ②). 어느 단계로도 넘어가지 않는다.
- 작업 나무: `C:/godot/bravi-r02b`, 가지 `R11x-input-buffer`(바탕 `2bc8e06` — R11b 끝). 아래 경로는 모두 이 폴더 기준. `C:/godot/bravi`는 읽지도 고치지도 않는다. 스토리 나무 `C:/godot/bravi-096e2`는 읽기만(작업 0-1).
- 검토: 판정 코드 — **design · tech 둘 다**(로드맵 6절 R11x 줄).

## 사용자 결정 필요

없음 — 넣기는 5300(사용자), 자리는 5304, 문 넷은 E8이 정했고 E8이 덧계획에 맡긴 것(버리는 때 · 예비 동작 시작의 처리 · 상한 값 · 끄는 칸의 기본값)은 아래 5319~5323에서 메인이 대신 고른다. E8을 고쳐야 하는 일은 없다. 아래는 **터질 때만** 메인이 선택창 하나로 묻는다:

- ① 작업 0 · C1이 E8 ①~④와 부딪는 꼴을 찾으면(T113 · T213~T220이 깨짐, 우클릭 쪽 판정이 바뀜 등) — 멈추고 묻는다. 막기를 쥔 채 누른 좌클릭이 GUARD에서 곧바로 나가는 길(324~330행)은 선입력이 아니라 옛 그대로라 부딪지 않는다.
- ② C2의 문 ⓐ에서 섣부른 공격 비율이 줄면 — 비껴가는 길이 있다는 뜻일 수 있어, 메인이 판정 줄을 가른 뒤 (가) C1을 되돌림 / (나) 버리는 때를 더함(E8 ② 재고)을 묻는다.

## 근거

(이 절은 쓰기 전에 Grep · 읽은 것 — 줄 번호는 `2bc8e06` 기준)

- **사용자 결정**(뒤집지 않는다): 5300(선입력을 넣는다 — S1 나), 5304(판 R14 뒤 · R11r 앞), 판 R14 닫힘(5295~5299). 5296 · 5297 · 5298(날이 갈수록 어렵게 · 사연만으로 조건 전부 등)은 **R11r의 몫 — 이 계획은 0줄**.
- **E8의 문 넷**(로드맵 196행): ① 맡는 입력은 W(· S) · 좌클릭뿐, 우클릭(막기 · 패리)은 안 맡음 ② 버리는 때 — 적어도 막기(우클릭 누름) · 판 끝 · 상한 시간, 예비 동작의 시작은 덧계획이 고름, 칸 하나(새 입력이 옛것을 갈음) · READY에서 한 번 ③ 잴 것 — 버려진 입력 수(맡기 전 · 뒤, 모르는 손 60판) · 상단 밀착 마무리 봇 문 · 섣부른 공격 수가 줄지 않음 ④ 예비 동작 길이 · 타격 시각 · 빈틈 길이 그대로(T113 · T213~T220 바탕 글자까지). E1(189행): R11x는 "판정 · 뇌 · 새 이벤트 0"의 예외지만, 끄는 칸이 꺼지면 옛 그대로가 갈래의 관례.
- **코어의 지금 꼴**(`scripts/duel/duel_core.gd`, 35KB — 아래 범위만 읽음):
  - 상태: `PlayerState { READY, WINDUP, RECOVER, GUARD, STEPPING }`(`scripts/duel/duel_types.gd` 13행). "회수" = RECOVER, "걸음" = STEPPING(엉킴 · 밀치기의 밀려남도 STEPPING — `_shove_player()` 813행), "예비 동작 중"(내 것) = WINDUP.
  - `press_attack()`(324행): READY · GUARD가 아니면 **버림**(327~328행). GUARD면 막기를 떼고 곧바로 친다(329~330행 — 선입력 아님, 옛 그대로). 런지 · 조준 · 부위 · 맞받음 · **섣부름은 누른 순간에 정해진다**(331~339행 — `is_lunge_now()` 232 · `meet_thrust_now()` 214 · `is_rash_now()` 175행).
  - `set_guard()`(355행): 누름은 READY이고 쿨다운이 끝났을 때만 GUARD로(362행), 나머지 상태에서는 `guard_held`만 켜고 `_to_ready()`가 넣는다(740행).
  - `step()`(372행): READY가 아니면 **버림**(373행) — GUARD에서도 버림. 대상 간격 검사는 376행.
  - 시간: `tick()`(388행)이 전이를 시각 차례로, **같은 시각이면 `_Ev` 차례**(42행 `NONE, OPPONENT, APPROACH, PLAYER, …`) — 상대의 전이가 내 전이보다 먼저다.
  - 상대 예비 동작의 시작: `_on_opponent_state_end()`의 IDLE 갈래 한 자리뿐(458행 `start_tell` → 472행 `TELL_START`). 패턴의 다음 타격은 `PATTERN_STEP`(561 · 591행) — 모든 타격의 자리는 첫 예비 동작에 다 보인다(T113).
  - 넘김: `_on_player_state_end()`(642행) — WINDUP → 판정 → RECOVER(`recover_time` 또는 `lunge_recover`), RECOVER → `_to_ready()`, STEPPING → 간격을 바꾼 뒤 `_to_ready()`. `_to_ready()`(736행)는 READY로 두고, 막기를 쥐고 있고 쿨다운이 끝났으면 GUARD로.
  - 끝: `_end()`(845행). 기록: `_emit()`(857행 — tick 안에서는 큐, 흘림은 tick 끝).
- **레이피어의 시간**(`data/weapons/rapier.tres`): `thrust_windup` 0.2 · `cut_windup` 0.35 · `close_windup_multiplier` 0.6 · `recover_time` **0.3** · `step_time` **0.3** · `guard_cooldown` 0.2 · `lunge_windup` 0.5 · `lunge_recover` 0.45 · `close_shove_time` 0.45.
- **규칙 Resource**: `scripts/duel/duel_rules.gd`(`@export` 칸 아홉 — `time_limit` · `player_posture_max` · `opening_grace` · 빈틈의 확률 묶음 · `parry_opening_bonus` · `closed_counter_grace` · `stage_day`), `data/duel_rules.tres`(값 일곱 줄, 7~13행).
- **장면**: `scripts/duel/duel_scene.gd` 420~433행이 좌클릭 · 우클릭 · W · S를 **거르지 않고** 코어에 넘긴다(막기 쥠의 맞춤 280 · 295행). 거름은 코어에만 있다 → 장면은 0줄.
- **이벤트 골든**(`tests/event_digest.gd`): 상대 14 × 단 {1, 마지막} × 봇 {first_blood, parry} = 56줄, 씨앗 7 × 60초. 줄의 `data_sha`에 **`data/duel_rules.tres`의 해시가 든다**(150행) — `.tres`를 한 바이트라도 고치면 모든 줄이 "데이터가 바뀌어 건너뜀"이 되고 `check()`가 "모두 건너뛰어졌다"로 실패한다(108~116행). 그러니 칸을 `.tres`에 적는 한 **골든은 어느 갈림이든 한 번 다시 쓴다** — 불변의 증명은 `digest` · `count` 두 칸(`check_stripped()` 123행 꼴)으로 한다. T134(`tests/feint_tests.gd`)가 `digest_row()`를 함께 부른다.
- **봇이 READY 밖에서 누르는가**(Grep, `tests/duel_bots.gd`): `update()`는 걸음을 READY에서만(187 · 210 · 235행), 공격을 READY · GUARD에서만(146 · 151 · 167 · 171 · 198 · 222행) 낸다 — 주석 176행 "이동은 READY에서만, 공격은 READY와 GUARD에서". **거르지 않는 자리 둘**: ⓐ 162~164행 `_timed_attack_at`(cfg `attack_at` · `attack_before_strike` — 쓰는 곳은 시험뿐: `core_tests.gd` 591 · 604 · 621 · 890행, `fifth_opponent_tests.gd` 544행, `meet_tests.gd` 642행), ⓑ 508행 `_on_strike()`의 받아치기(막음 · 패리 뒤 — 보통 GUARD라 곧바로 나감, 다만 밀치기 타격을 막아 STEPPING이면 지금은 버려진다). 골든의 `first_blood_cfg()`(119~123행)는 `recovery` 0인 타격(밀치기 · 빈틈 없는 막힘)에 받아치지 않으므로 ⓑ도 안 탄다. ⓑ가 다른 손(통계)에서 타도 누른 시각이 밀쳐짐 시작 + 1 tick 안이라 READY까지 0.45 − 1/60초 > 상한 0.3초 → 맡아도 쓰기 전에 낡는다(5319).
- **걷기 · 대본 채점**: `tests/story_walk.gd`는 기록을 손으로 짓고(`_record()` 137행, 손 168~181행) `DuelCore`를 안 쓴다, `tests/score_script_tests.gd`는 이벤트를 직접 넣는다(603행) → 입력이 없으니 걷기 골든(42 · 100 · 500 · `tale_walk_*`)과 대본 줄은 **어느 갈림이든 움직일 수 없다**(움직이면 다른 탓 — 멈춤).
- **단위 테스트**: `data/duel_rules.tres`를 읽는 테스트 32파일, `press_attack()` · `step()` · `set_guard()`를 직접 부르는 테스트 39파일(187곳). READY 밖에서 부르는 곳이 있으면 칸이 켜진 `.tres`로 결과가 바뀐다 — 작업 0-3이 가른다.
- **지키는 시험**: T113(`tests/style_tests.gd` 57행 — 단의 한계), T213~T216(`tests/contact_tests.gd` 35~38행), T217~T220(`tests/hit_feel_tests.gd` — 26~28행에 T218~T220). 이 파일들은 0줄 고침.
- **사람 반응 몫의 봇 모형**(`tests/duel_bots.gd` 273~277행 `_finish_gate_closed()` — "문마다(회수 뒤 · 걸음 뒤) 한 번 기다린다 — **선입력이 없어서**(R09d 5141)"): `-FinishReact 0.25`는 무너짐 뒤 · READY 뒤마다 0.25초를 낸다. R11b 근거 23행의 붙음 여유 ≈ 0.19초(중하단)도 반응 둘로 센 것, 상단은 −0.02초(R09d-8 — BACKLOG 1006행 "문이 하나로 줄어 상단 마무리도 설 수 있는지 다시 잰다").
- **봇 띠의 지금 값**(R11b 보고): `r11blace`(모르는 손) 밀착 감점 판 60/60 · 평균 충족도 52.5 · 평균 66.0초, `r11blacestep`(아는 손) 100점 60/60 · 48.3초. 걸음 인자: `washx` 511행 · `betx` 509행 · `r11blace` 514행 · `r11blacestep` 515행 · `pairhat` 150행 · `ugobet` 390행(`tests/verify.ps1`), 거름 588 · 589행.
- **상단 밀착 마무리**(BACKLOG R09f-2 977행): `variants/pair_hatter`(07 모자) · `variants/bet_hand`(14 칼 든 손)은 늦게 붙기로도 봇 문 밖(감점 판 44 · 37/60 — 문 ≤ 30, 34 · 36/60 — 문 ≤ 6)이라 덧조건을 뺐다. 진짜 차례 판 넷 = `chains/dyers_2` · `variants/easter_feud` · `variants/hive_pipe` · `variants/draper_gown`(끝 부위 모두 상단 — 5268, Grep `SequenceCondition` — 다섯째는 R11b의 `lace_1`). 이 판들은 밀착 덧조건이 없어 R09f는 `.tres`를 잠깐 고쳐 쟀다 — `tests/duel_stats.gd`에는 덧조건을 얹는 인자가 없다(인자 목록 163~258행).
- **번호 자리**: 결정 **5319~**(이 나무 `docs/DECISIONS.md` `^- 53(19|2\d)\.` 0건), 테스트 **T564~**(이 나무 `tests/`에 T564~T600 0건). 작업 0-1이 두 나무에서 다시 본다.

## 목표와 범위

이번 작업으로 확인할 결과:

1. **회수 · 걸음 중에 누른 W · S · 좌클릭이 씹히지 않는다** — 상한 0.3초 안에 누른 것은 READY가 된 그 시각에 한 번 나간다(T564). 봇의 선입력 손(`early`)이 칸이 꺼진 판에서 버리던 입력을 켜진 판에서 쓴다 — 버려진 수(맡기 전 · 뒤)를 잰다(C2).
2. **관찰로 이기는 손이 그대로다**(원칙 4 · E8 ② · ④) — 상대 예비 동작이 시작되면 맡은 것이 사라지고(T566), 맡은 입력은 "READY가 된 그 시각에 새로 누른 것"과 이벤트가 글자까지 같다(T569 — 섣부름 · 맞받음 · 런지를 비껴가는 길 0). 상대 쪽 시각(예비 길이 · 타격 · 빈틈)은 한 줄도 안 움직인다(T113 · T213~T220 파일 0줄 · PASS). 봇의 섣부른 공격 비율이 줄지 않는다.
3. **끄는 칸이 꺼지면 옛 그대로**(E1 관례) — `input_buffer_time = 0`이면 모든 이벤트가 옛 코드와 같다(T570). 칸이 켜진 지금의 게임에서도 옛 봇 · 걷기 · 대본은 READY 밖에서 누르지 않으니(근거) 이벤트 골든의 `digest` · `count`, 걷기 골든, 옛 봇 걸음의 줄이 글자까지 같다(작업 0의 갈림 가 — 아니면 갈림 나의 기준).
4. **다시 잰 띠를 남긴다** — R11a · R11b의 띠(`washx` · `betx` · `r11blace` · `r11blacestep`), 상단 밀착 마무리의 봇 문(`pair_hatter` · `bet_hand` · 진짜 차례 판 넷 — R09f-2), 선입력 손의 판 길이 옮김을 보고서 · BACKLOG · 스토리 알림에.

범위 밖: 우클릭(막기 · 패리)의 선입력(E8 ① — 넣으려면 사용자에게), HUD · 결투 장면의 새 표시(5324), 상대 뇌 · 패턴 · 데이터(`data/opponents/` 0줄), 의뢰 · 판 데이터(`data/commissions/` 0줄 — 상단 판에 밀착 덧조건을 얹을지는 값만 재서 BACKLOG로), 설정 화면의 켜고 끄기, 판 R14의 답(R11r), T535 ⑨의 붙음 여유 셈(반응 둘 — 그대로 두고 BACKLOG로).

## 설계 결정 (임시 — "메인이 대신 고름"은 E8 ②가 덧계획에 맡긴 고름 · 값 · 테스트 이름 · 봇 손. E8의 문 넷을 바꾸는 고침은 위임 밖. 번호는 작업 0-1이 다시 본다)

| 결정 | 내용 | 까닭 | 되돌리기 |
|---|---|---|---|
| 5319 | **끄는 칸 · 상한 값**(메인이 대신 고름): `DuelRules`에 `@export var input_buffer_time := 0.0`(초 — 0 이하면 선입력 없음, **클래스 기본값은 꺼짐**), `data/duel_rules.tres`에 `input_buffer_time = 0.3`(**게임은 켜짐**). 칸 하나가 스위치와 상한을 함께 한다 | 0.3 = 레이피어 `recover_time` · `step_time`(회수 · 걸음 하나를 통째로 맡음 — E8 ② "회수 · 걸음 길이 안팎"). 내 예비 동작 중의 누름은 예비(밀착 찌르기 0.12 ~ 베기 0.35) + 회수 0.3 = 0.42초 이상 앞이라 낡는다 — **공격을 연타해 다음 공격을 미리 걸어 두는 길이 없다**. 런지 회수(0.45) · 밀쳐짐(0.45) 시작의 누름도 낡는다. 클래스 기본을 꺼짐으로 두면 `DuelRules.new()`로 짓는 테스트(규칙 파일을 안 읽는 것)가 한 줄도 안 바뀐다 | 값 한 줄(`0.0`이면 옛 게임) |
| 5320 | **맡는 입력 · 칸**(E8 ①): `press_attack()`이 WINDUP · RECOVER · STEPPING에서, `step(±1)`이 WINDUP · RECOVER · STEPPING에서 불리면 버리는 대신 칸 하나에 {공격 / 걸음 방향, 누른 시각}을 둔다. 새 누름이 옛것을 갈음. 우클릭은 맡지 않는다. GUARD에서의 `step()`은 옛 그대로 버린다(막기를 쥔 손 — 5321 ⓐ), GUARD에서의 좌클릭은 옛 그대로 곧바로 나간다(맡음이 아님). 조준은 맡지 않는다(5323) | 지금 버리는 두 자리(327 · 373행)를 "맡음"으로 바꾸는 일 — E8 196행의 까닭 그대로. GUARD의 두 꼴은 지금도 판정이 서 있는 길이라 건드리지 않는다 | 판정 한 자리 |
| 5321 | **버리는 때**(E8 ② — 메인이 대신 고름): ⓐ 우클릭을 누름(`set_guard(true)`) — 맡은 것을 버리고, 막기를 쥐고 있는 동안의 누름은 맡지 않는다(지금처럼 버림). ⓑ **상대 예비 동작의 시작**(`TELL_START`, 458~472행 한 자리) — 버림(5322). ⓒ 판 끝(`_end()`). ⓓ 상한 — READY가 된 시각 − 누른 시각 > `input_buffer_time`이면 쓰지 않고 버림(같으면 씀). ⓔ 쓰면 비움(READY에서 한 번 — 쓴 걸음이 대상 검사 376행에서 안 나가도 비움). **버리지 않는 때**: 내가 맞음(회수는 그대로 흐름), 엉킴 · 밀치기의 밀려남(상한이 거른다 — 0.45 > 0.3), Esc 멈춤 · 멈칫(코어 시간이 안 흐르니 상한도 멈춤) | ⓐ 막기는 상대를 보고 고른 다른 손이다 — 그 뒤에 먼저 눌러 둔 공격이 튀어나가면 손이 둘이 되고, 패리의 "새로 누름"(E8 ①)과 섞인다. ⓒ ⓓ ⓔ는 E8 ②의 글 그대로. 버림을 더 늘리지 않는 까닭: 맡은 입력의 결과는 늘 "READY 그 시각의 새 누름"과 같아서(5323) 다른 버림이 막을 비껴감이 없다 — 버림이 늘면 "왜 안 나갔지"만 는다 | 줄 단위 |
| 5322 | **예비 동작의 시작에는 버린다**(쏘고 섣부름을 받지 않는다 — E8 ②의 고름, 메인이 대신 고름). 예비 동작이 **시작된 뒤** 누른 것은 맡고, 쏠 때 그 순간의 함수로 판정한다 | 원칙 4("관찰로 이긴다 — 반응 속도 싸움이 되면 실패"): 예비 동작이 보이기 전에 한 누름은 그 예비 동작에 대한 답이 아니다. 쏘게 두면 둘 중 하나다 — (가) 섣부른 공격으로 벌: 아직 안 보인 것에 벌을 받으니 "미리 누르면 손해"가 되어 다시 READY 순간을 노리는 **반응 싸움**으로 돌아간다(선입력의 뜻이 거꾸로) (나) 조준이 맞받을 칸이면 **맞받아 찌르기(보상)**가 된다 — 예비 동작을 읽지 않고 얻는 보상 = 관찰을 비껴가는 길. 버리면 READY에서 플레이어는 이미 보이는 예비 동작 앞에서 막기 · 패리 · 맞받음 · 물러섬을 새로 고른다 — 옛 손과 같다(옛날엔 그 누름이 어차피 버려졌다). 시작된 뒤의 누름은 예비 동작을 보고 고른 손이라 섣부름의 벌 · 맞받음의 보상이 정당하다. 같은 시각의 예비 시작과 READY는 `_Ev` 차례(OPPONENT가 먼저 — 42행)로 버림이 먼저다(T566 ③) | 한 줄(버림 호출) — 쏘는 쪽으로 바꾸려면 사용자에게(E8 ② 재고) |
| 5323 | **쏠 때 · 기록**: `_to_ready()`는 "쏠 차례"만 표시하고(막기로 들어갔으면 표시 안 함), 쏘기는 **그 시각의 전이를 다 다룬 뒤**(`tick()` 반복의 끝, 415행 `_check_conditions()` 뒤에서 `_next_event(target)`의 시각이 `time`보다 뒤이거나 NONE일 때 — 같은 시각의 막기 쿨다운 · 엉킴 가득 · 시간 끝까지 끝난 뒤, `ended`면 안 쏨 — v1.1, tech 비차단)에서 한다 — 칸을 비우고, 상한 안이면 `press_attack()` / `step(dir)`을 **그대로 부른다**(같은 시각의 새 누름은 이 갱신 · 검사 뒤에 들어오므로 그 자리와 맞춘다 — T569) — 섣부름 · 맞받음 · 런지 · 조준 · 부위 · 예비 길이가 쏘는 순간의 함수(지금 조준 · 지금 상대 상태 · 지금 간격). 이벤트 · 기록 키는 새로 만들지 않는다(쏜 시각에 옛 꼴의 `ATTACK_START` · `STEP_START`). 셈은 코어의 칸 `input_buffer_counts`(기록 밖 Dictionary — `kept` · `used` · `replaced` · `expired` · `tell` · `guard` · `ended` · `refused`(맡지 않고 버림: 칸이 꺼짐 · 막기를 쥠 · GUARD의 W))와 `has_buffered_input()`만 — 봇 줄 · 테스트가 읽는다 | **비껴가는 길이 없음의 증명**: 맡은 입력이 낳는 것은 "READY가 된 그 시각에 새로 누른 것"과 글자까지 같다 — 사람이 그 시각에 정확히 누를 수 있었던 결과밖에 안 나온다(T569). 누른 순간의 조준을 맡지 않는 까닭: 판정과 표시가 한 함수를 쓰는 관례(175행 주석), READY에 보이는 조준이 나가는 조준이다. 기록 키가 없으니 저장 · 걷기 · 대본 · 골든의 꼴이 그대로(E1) | 판정 한 자리 |
| 5324 | **HUD · 장면 0줄**(메인이 대신 고름): 맡은 입력을 보이는 새 표시를 안 더한다. `duel_scene.gd` · `duel_hud.gd` · 그림 쪽 0줄 | 0.3초 안에 나가므로 누름과 나감이 한 박자로 붙는다. 표시를 더하면 결투 화면에 읽을 것이 늘어난다(원칙 1 — 깊게 키우지 않음, 상대 읽기를 가리지 않음). 판 R15 ⑤가 "늦게 / 제멋대로 나간 것 같았나"를 묻고, 그렇다면 내 칼 그림 쪽에 한 박 표시를 더하는 덧계획(상대 쪽 표시는 안 건드림) | 쉬움 |
| 5325 | **봇의 선입력 손**(메인이 대신 고름 — "씹히지 않음"을 무엇으로 재나): 옛 봇은 READY에서만 누르니 칸이 켜져도 띠가 안 움직인다(근거) — 그대로 두면 아무것도 안 잰다. 새 cfg 열쇠 `early`(초): 있으면 ① 기다리는 걸음 · 공격(`_pending_steps` · `_pending_attack` — 마무리 · 따라붙기 · 이어치기 · 들락날락 · 돌아오는 W)을 RECOVER · STEPPING이고 `player_state_end − time ≤ early`이며 막기를 안 쥐고 `has_buffered_input()`이 거짓일 때 **미리 하나씩** 누른다(둘을 한 회수에 누르면 갈음된다) ② `_finish_gate_closed()`가 **문 하나** — `time < _stagger_at + finish_react`(사람이 회수 · 걸음 중에 미리 누르므로 READY 뒤의 반응을 안 냄 — 273행 주석의 "선입력이 없어서"가 풀림). ③ **칸은 코어가 받았을 때만 꺼낸다**(v1.1 T1): 미리 누른 직후 `has_buffered_input()`이 참이면 `_pending_*`에서 꺼내고, 거짓(`refused` — 칸이 꺼짐 등)이면 남겨 옛 READY 길이 누르게 둔다. 맡은 것이 쓰이지 않고 비면(`input_buffer_counts`의 `tell` · `guard` · `expired`가 오르거나 READY에 `STEP_START` · `ATTACK_START`가 없으면) 꺼낸 것을 `_pending_*` 머리에 되살린다 — `--no-buffer` 걸음에서도 봇이 끝까지 간다 ④ `early` 길에서는 `_guard_after_step`의 `set_guard(true)`를 그 걸음의 `STEP_START`를 본 뒤로 미룬다(곧바로 쥐면 5321 ⓐ가 방금 맡은 걸음을 버린다) ⑤ **미리 누르기 전에 `set_guard(false)`로 막기를 놓는다**(메인이 대신 고름 — 사람이 우클릭을 떼고 W를 누르는 손, 182~185행 `close_finish`가 READY에서 하는 일을 앞당김. 받아치기 뒤 `_leave_guard()`가 `guard_held`를 안 꺼서, 놓지 않으면 주된 흐름 받아치기 → 무너짐 → 밀착 마무리에서 미리 누름이 한 번도 안 나간다). 받아치기(막음 직후 GUARD — 곧바로) · 맞받음 · 져 주기 · 런지 · `attack_at`은 옛 그대로. **열쇠가 없으면 봇은 한 줄도 다르게 돌지 않는다**. 값 `early = 0.2`(상한 안 — 회수 끝 무렵의 누름, 임시). 통계 인자 `--early=<초>` · `--no-buffer`(읽은 규칙의 **사본**에서 `input_buffer_time = 0` — 맡기 전) · `--add-close`(읽은 의뢰의 **사본** `modifiers`에 `CloseFinishCondition` `miss_penalty` 30 하나 — 디스크 0줄, R09f가 `.tres`를 잠깐 고친 것을 갈음), 새 줄 `buffer,`(`--early` · `--no-buffer` 중 하나가 있을 때만 — 60판 합의 `input_buffer_counts` 여덟 칸 · `ATTACK_START` 수 · 그중 `rash` 수) | 사람의 "미리 누름"을 봇이 흉내 내야 띠가 움직인다. 같은 손을 칸 켜짐 · 꺼짐(`--no-buffer`)으로 돌리면 버려진 수의 "맡기 전 · 뒤"가 한 걸음 짝으로 선다. 옛 걸음의 인자는 안 건드린다(새 걸음 이름) | 봇 열쇠 · 인자 · 걸음 단위 |
| 5326 | **단위 테스트의 갈림**(작업 0-3 · C1 1-3): 칸이 켜진 `.tres`를 읽는 테스트가 READY 밖에서 눌러 결과가 바뀌면 — 그 테스트의 규칙 **사본**(`duplicate()` — 로드한 자원은 안 고침)에 `input_buffer_time = 0.0` 한 줄 + 주석 한 줄("옛 손 — READY 밖 누름의 버림을 전제, 켜짐은 T564~T570 — 5326"). **기대값은 한 글자도 안 고친다**. T113 · T213~T220 파일은 고치지 않는다 — 그쪽이 깨지면 E8 ④ 위반이라 멈춤 | 옛 테스트의 뜻(그 규칙을 옛 손으로 잼)을 지키고, 켜짐 쪽은 새 테스트가 맡는다 | 테스트 단위 |
| 5327 | (C3) **확인 기록** — 작업 0의 갈림(가 / 나와 바뀐 줄), 고친 테스트 목록, check 요약, C2의 봇 수 · 문, 스토리 알림의 옮김 크기 | 기록 | — |

## 작업 0 (코드를 고치기 전의 가름 — 메인, 깨끗한 나무에서)

**갈림의 뜻**: 칸이 켜져도 결과가 바뀌는 것은 "READY 밖(내 WINDUP · RECOVER · STEPPING)에서 `press_attack()` · `step()`이 불리고, 그 누름이 상한 안이며, 그 사이 예비 동작이 시작되지 않은" 판뿐이다. 그런 누름이 골든 · 봇 · 걷기 · 대본에 **없으면 갈림 가**, 있으면 **갈림 나**.

| # | 할 일 | 기록 |
|---|---|---|
| 0-1 | **번호 · 겹침**: `git -C C:/godot/bravi-r02b log --oneline -1`이 `2bc8e06`(또는 그 위 이 계획 파일의 커밋), 가지 `R11x-input-buffer`. `docs/DECISIONS.md`에 `^- 53(19\|2[0-7])\.` 0건, `tests/`에 `T56[4-9]\|T57[01]` 0건 — 스토리 나무 `C:/godot/bravi-096e2`의 `docs/DECISIONS.md` · `tests/`도 같은 Grep 0건. 새 이름 Grep 0건(`*.gd` · `*.ps1` · `*.psd1`): `input_buffer_time` · `input_buffer_counts` · `has_buffered_input` · `_buffer_offer` · `_buffer_clear` · `input_buffer_tests` · `"early"` · `--early` · `--no-buffer` · `--add-close` · `r11x`. 스토리 나무가 `scripts/duel/duel_core.gd` · `scripts/duel/duel_rules.gd` · `data/duel_rules.tres` · `tests/duel_bots.gd` · `tests/duel_stats.gd` · `tests/event_digest.gd`를 고쳤는지(`git -C C:/godot/bravi-096e2 diff <갈림> HEAD --stat -- <그 여섯>` — 갈림은 `merge-base HEAD <이 나무의 main>`) — 고쳤으면 그 줄을 알림 절에 적는다(합칠 때 손으로) | 보고서 1번 |
| 0-2 | **Grep 가름**(Godot 없이 — 근거 절의 것을 다시 확인): ① `tests/duel_bots.gd`의 `press_attack` · `core.step(` · `_attack(` · `_chase(` 자리마다 READY · GUARD 거름이 있는지 — 거르지 않는 자리가 근거의 둘(162~164행 `_timed_attack_at`, 508행 받아치기)뿐인지. ② `_timed_attack_at`을 켜는 cfg(`attack_at` · `attack_before_strike`)가 `tests/event_digest.gd` · `tests/duel_stats.gd` · `tests/verify.ps1`에 0건인지(시험 파일에만). ③ `first_blood_cfg()`(119행)의 받아치기가 `recovery` 0에 `null`인지, `tests/duel_stats.gd`의 받아치기 함수(`counter_fn` — 487 · 498행 근처)가 밀치기 타격(`shove`)을 막은 뒤에 누르는지 — 누르면 그 시각과 `close_shove_time` 0.45를 견줘 상한(0.3) 밖임을 적는다. ④ `tests/story_walk.gd` · `tests/story_walk_main.gd` · `tests/score_script_tests.gd`에 `DuelCore` 0건(걷기 · 대본은 입력 없음). ⑤ `scripts/` 아래 `press_attack` · `.step(` 호출이 `duel_scene.gd` · `duel_core.gd` 밖에 0건(연습 · 하루 장면이 코어를 다르게 부르지 않음) | 보고서 1번 — 갈림의 **예상**(가 / 나와 그 자리) |
| 0-3 | **단위 테스트 미리 보기**(Grep): `data/duel_rules.tres`를 읽는 32파일 ∩ `press_attack\(\|\.step\(`를 부르는 파일을 적고, 그 안에서 누른 뒤 같은 줄기에서 다시 누르는 꼴(`press_attack()` 뒤 `tick(` 몇 번 뒤 다시 `press_attack()` · `step(` — 회수 · 걸음 중의 누름일 수 있음)을 후보로 적는다. 판정은 C1 1-3의 실행이 한다(5326) | 보고서 1번 — 후보 목록 |
| 0-4 | **상단 판의 봇 인자 표**(C2 2-3이 쓴다): 여섯 판(`variants/pair_hatter` · `variants/bet_hand` · `chains/dyers_2` · `variants/easter_feud` · `variants/hive_pipe` · `variants/draper_gown`)마다 ① 기존 걸음이 있으면 그 인자(`tests/verify.ps1` Grep — `pairhat` 150행 · `ugobet` 390행 등) ② 없으면 일정 골든(`tests/golden/story_walk_100.txt` · `_500.txt` always 줄)의 첫 단, ③ 끝 부위 → `-Finisher`(모자 · 머리 · 칼 든 손은 상단 — `top` 또는 그 판 걸음의 값), 차례 판은 첫 단계 부위 → `-Counter`(R11b 5315 꼴 — 봇은 차례를 모른다). 다섯째 `lace_1`은 `r11blacestep`이 이미 잰다 | 보고서 2번 — 인자 표 |
| 0-5 | **바탕**: `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn r11x -Budget 450 -Bots washx,betx,r11blace,r11blacestep,pairhat,ugobet`(전경, `PARTIAL`이면 다시). 기대 `CHECK: OK`(R11b 끝 트리). 여섯 걸음의 `stat,` · `score,` · `modscore,` 줄을 **그대로** 적는다(C2 2-1의 견줌). 이벤트 골든의 `digest` · `count` 칸을 스크래치패드에 뽑아 둔다(아래 "확인" 절의 견줌 명령 ①) | 보고서 2번 |

### 갈림 둘의 완료 기준

- **갈림 가**(기대 — 0-2가 거르지 않는 자리를 시험 cfg와 상한 밖 한 자리로만 찾음): ① 이벤트 골든 56줄의 `digest` · `count`가 바탕과 **글자까지 같다** — `data/duel_rules.tres`가 바뀌어 `data_sha` 칸만 갈리므로 골든을 **한 번** `-Write`로 다시 쓰고, 견줌 명령 ①이 빈 출력(다섯 칸이 같음)인 것이 증명이다. ② 걷기 골든(42 · 100 · 500 · `tale_walk_*`) · 대본 줄 · UI 장이 글자까지 같다. ③ 0-5의 여섯 걸음 줄이 글자까지 같다. ④ 새 시험 T564~T571 PASS. ⑤ 1-3에서 고친 단위 테스트는 0개가 기대 — 있으면 목록과 까닭(5326).
- **갈림 나**(0-2나 C1 뒤의 견줌이 바뀐 줄을 냄): ① 이벤트 골든을 **한 번만** 다시 쓴다. 바뀐 줄이 "입력 시각 탓뿐"인지를 이렇게 가른다 — `digest_row()`가 그 줄 일곱 판의 `input_buffer_counts["used"]` 합을 돌려주고 `event_digest.gd`가 0이 아닌 줄만 `INFO buffer <경로> <단> <봇> used=<n>`을 찍는다(0이면 안 찍음 — 갈림 가의 출력은 그대로). **바뀐 줄의 집합 = `used > 0`인 줄의 집합**이어야 하고, 칸을 끈 셈(`digest_row(..., buffer_off = true)`)이 56줄 모두 옛 골든의 `digest` · `count`와 같아야 한다(T570 ③ — 옛 골든을 `tests/golden/event_digest_nobuffer.txt`로 남겨 견줌. 갈림 가에서는 이 파일을 안 만들고 같은 골든과 견준다). ② 걷기 골든은 갈림 나에서도 **움직이면 안 된다**(걷기는 `DuelCore`를 안 쓴다 — 근거). 움직이면 `tests/golden_day_diff.ps1`로 그 날 줄을 가르고 멈춘다(입력 시각 탓일 수 없다). ③ 바뀐 봇 걸음은 C2가 띠로 다시 잰다(옛 줄과 새 줄을 보고서에 나란히). ④ 스토리 알림에 "골든이 움직임 — 두 나무가 각자 다시 쓰고 공용에 나중에 드는 쪽이 제 나무에서 다시 만든다"(로드맵 9절 R11x 줄).

## 작업 목록

### C1 — 코드 + 시험 (커밋 하나)

| # | 대상 | 할 일 | 완료 확인 |
|---|---|---|---|
| 1-1 | `scripts/duel/duel_rules.gd`, `data/duel_rules.tres` | `@export var input_buffer_time := 0.0` 한 칸(주석 한 줄 — "회수 · 걸음 중의 W · S · 좌클릭을 맡는 상한 초, 0이면 끔 — 5319"). `.tres`에 `input_buffer_time = 0.3` 한 줄을 **끝에 덧붙임**(다른 줄 0) | `git diff --stat`이 두 파일 · 각 2줄 안 |
| 1-2 | `scripts/duel/duel_core.gd`(35KB — **324~420 · 452~475 · 640~662 · 736~742 · 845~855행과 변수 머리(60~75행 근처)만** 읽는다) | 칸 변수(종류 · 걸음 방향 · 누른 시각)와 `input_buffer_counts`(5323의 여덟 열쇠, `setup()`에서 0으로), `has_buffered_input() -> bool`, `_buffer_offer(kind, dir)`(칸이 꺼졌거나 `guard_held`면 `refused` +1 하고 끝, 아니면 칸을 갈음 — 있던 것이면 `replaced` +1 — 하고 `kept` +1), `_buffer_clear(reason)`. 이을 자리: 327~328행(READY · GUARD 밖 → `_buffer_offer(공격)` 뒤 return — `ended`면 옛 그대로 return), 373행(`ended`면 return, READY가 아니면 GUARD는 `refused`로 버림 · 그 밖은 `_buffer_offer(걸음, direction)` 뒤 return), `set_guard()`의 `held` 갈래 첫 줄(`_buffer_clear("guard")`), 472행 `TELL_START` 앞(`_buffer_clear("tell")`), `_end()`(`_buffer_clear("ended")`), `_to_ready()`의 끝(GUARD로 들어갔으면 아무것도 안 함 — 칸은 이미 ⓐ로 비었다. 아니면 칸이 있을 때 "쏠 차례" 표시만), `tick()` 반복 안 415행 `_check_conditions()` 뒤(표시가 있고 `ended`가 아니면 표시를 지우고 칸을 비운 뒤 `time − 누른 시각 ≤ input_buffer_time`이면 `used` +1 하고 `press_attack()` / `step(dir)`, 넘으면 `expired` +1 — 5323. `tick()` 밖에서 `_to_ready()`가 불리는 길이 있으면(Grep) 그 자리에서도 같은 순서로). 상대 뇌(`brain`) · 판정 함수 · `_emit` 꼴은 0줄. 주석은 까닭 한 줄씩(5321 ⓑ · 5322의 결정 번호) | 1-3 · 1-4의 시험. `git diff`에 `brain.` 줄의 바뀜 0 |
| 1-3 | 테스트 전부(실행으로 가름 — 5326) | `check.ps1`(확인 "C1 뒤 ①")이 낸 실패를 하나씩: READY 밖 누름의 버림을 전제한 옛 테스트면 그 규칙 **사본**에 `input_buffer_time = 0.0` + 주석 한 줄. 기대값은 안 고친다. T113(`style_tests.gd`) · T213~T220(`contact_tests.gd` · `hit_feel_tests.gd`)이 실패하면 고치지 말고 멈춤(E8 ④) | 고친 파일 · 테스트 ID 목록(보고서 1번). 갈림 가의 기대는 0개 |
| 1-4 | 새 `tests/input_buffer_tests.gd`(+ 그 테스트 파일을 돌리는 목록 · `tests/impact.psd1`의 조각 · 줄기 — `core_tests`가 등록된 자리를 Grep해 같은 꼴로) | 아래 "새 시험" T564~T570. 규칙은 `data/duel_rules.tres`를 `duplicate()`해 값을 정하고, 상대는 시각이 정해진 데이터(`opponent_01` 1단 꼴 — 씨앗 고정)로 | `check.ps1`의 tests FAIL 0, 표 검사(stems · shards) OK |
| 1-5 | `tests/event_digest.gd` | `digest_row(path, tier, bot, strip := false, buffer_off := false)` — `buffer_off`면 이 함수가 `CACHE_MODE_IGNORE`로 읽은 규칙에 `input_buffer_time = 0.0`. 돌려줌에 `buffer_used`(일곱 판의 `used` 합). `_initialize()`의 줄마다 `buffer_used > 0`이면 `INFO buffer …` 한 줄(0이면 출력 그대로). 그다음 골든을 `-Write`로 **한 번** 다시 쓴다(갈림 나면 그 전에 옛 골든을 `tests/golden/event_digest_nobuffer.txt`로 복사) | 견줌 명령 ① 빈 출력(갈림 가) / 바뀐 줄 = `INFO buffer` 줄(갈림 나). `run_event_digest.ps1` OK · T134 PASS |
| 1-6 | `tests/duel_bots.gd` | cfg 열쇠 `early`(5325 ①~⑤ — 받았을 때만 꺼냄 · 안 쓰이면 되살림 · 걸음 뒤 막기는 `STEP_START` 뒤 · 누르기 전에 막기를 놓음) — 머리 주석의 열쇠 목록(22~26행 꼴)에 한 줄. 열쇠가 없을 때의 길은 0줄 바뀜(새 갈래는 `if cfg.has("early")` 안에만) | T571 |

**새 시험**(`tests/input_buffer_tests.gd` — 규칙 사본의 칸 0.3, 다른 말이 없으면 교전 · 상대 대기 중):

| ID | 이름(요지) | 단언 |
|---|---|---|
| T564 | 한 번만 씀 | ① 회수 중 좌클릭 → READY가 된 시각(`t` 같음)에 `ATTACK_START` 하나, 그 뒤 READY 동안 둘째 없음 ② 걸음 중 W → READY 시각에 `STEP_START`(S도) ③ 한 회수에 W 뒤 좌클릭 → 공격만(`replaced` 1) ④ 같은 회수에 좌클릭 두 번 → 하나 ⑤ 맡은 W가 대상 검사에 걸리면(밀착에서 W) 아무것도 안 나가고 칸이 빈다 |
| T565 | 상한 | ① 누른 시각 = READY − 0.29 → 나감, READY − 0.31 → 안 나감(`expired` 1) ② 내 예비 동작 첫 tick의 누름(찌르기 · 베기 · 밀착 찌르기) → 안 나감 ③ 밀쳐짐(`_shove_player` — 엉킴) 첫 tick의 누름 → 안 나감 ④ 런지 회수 첫 tick의 누름 → 안 나감 |
| T566 | 예비 동작의 시작 | ① 회수 중 누름 → 그 사이 `TELL_START` → READY에 `ATTACK_START` 없음(`tell` 1) ② `TELL_START` 뒤 회수 중 누름 → READY에 나가고 그 `rash`가 그 시각의 `is_rash_now()`와 같음 ③ 예비 시작과 READY가 같은 시각 → 안 나감(OPPONENT가 먼저) |
| T567 | 우클릭이 맡은 것을 버림 | ① 회수 중 맡음 → `set_guard(true)` → READY에 공격 없음(`guard` 1), 막기로 들어감(옛 그대로 `guard_fresh` 거짓) ② 막기를 쥔 채 회수 중 누름 → 맡지 않음(`refused` 1) ③ 뗀 뒤(아직 회수) 새로 누름 → 맡음 ④ GUARD에서 W → 버림(옛 그대로) ⑤ GUARD에서 좌클릭 → 곧바로 `ATTACK_START`(옛 그대로) |
| T568 | 판 끝 | 회수 중 맡은 뒤 조건 끝 · 시간 끝 → `END` 뒤 이벤트 0, `ended` 1, 칸 빔 |
| T569 | 새 누름과 같음(섣부름 · 맞받음 · 런지를 비껴가지 않음) | 같은 씨앗 · 같은 상대의 코어 둘 — A는 회수 중 누르고, B는 **`input_buffer_time = 0.0`인 규칙 사본**으로 지어 READY 시각까지 tick한 뒤 그 시각에 누름(v1.1 T2 — 누르기 직전 `player_state == READY`를 단언, 누른 뒤 B의 `input_buffer_counts["kept"] == 0` · `["refused"] == 0`을 단언: tick이 1ulp 모자라 B도 맡는 길로 가면 같은 코드를 견주게 된다). **READY 뒤 이벤트 줄이 `event_digest.gd`의 `event_text()`로 글자까지 같다**. 상황 격자: 상대 대기(섣부름 참) · 회수의 빈틈 안 · 무너짐 · 예비 동작 뒤 누름(섣부름 / 맞받을 칸이면 `meet` early · live) · 멀리 방심(런지 — 걸음으로 멀리에 닿으며 맡은 좌클릭) × 교전 · 밀착. 각 칸에서 A의 `rash` 수 = B의 `rash` 수 |
| T570 | 끄는 칸 | ① 칸 0 → 회수 · 걸음 중 누름이 모두 버려진다(`refused`만 오름) — 같은 입력 열에서 READY 밖 누름만 뺀 판과 이벤트 줄이 같다 ② `DuelRules.new().input_buffer_time == 0.0`, `data/duel_rules.tres`의 값이 `0 < v ≤ max(recover_time, step_time)`(레이피어 — 넘으면 예비 + 회수를 건너 연타가 걸린다, 5319) ③ 골든 56줄마다 `digest_row(…, buffer_off = true)`의 `digest` · `count`가 옛 골든(갈림 가: `event_digest.txt`, 갈림 나: `event_digest_nobuffer.txt`)과 같다 — 무거우면 단 1 · `first_blood`의 14줄로 줄이고 이름에 적는다 |
| T571 | 봇의 선입력 손 | ① `early`가 없는 cfg — 칸 0.3 · 0의 두 코어가 상대 셋(01 · 07 · 14, 단 1, `first_blood_cfg()`)에서 이벤트 줄이 같다 ② `early` 0.2 + 밀착 마무리 cfg — 칸 0.3이면 `used` > 0 · `refused` 0, 칸 0이면 `refused` > 0 ③ `early`가 있으면 마무리 문이 하나(무너짐 + `finish_react` 뒤 READY를 안 기다리고 회수 중에 W를 누름) ④ `early` 0.2 + 밀착 마무리 cfg에서 **칸 0인 코어도 판이 끝까지 간다** — 무너짐 뒤 `STEP_START` · `ATTACK_START`가 READY에 나가고, 시간 끝 판 수가 `early` 없는 판 이하(v1.1 T1) ⑤ 칸 0.3인 코어에서 무너짐 뒤의 W가 회수 중에 맡겨져 `used`로 셈된다(받아치기 뒤 막기를 놓음 — 5325 ⑤) |

### C2 — 봇 도구 + 다시 재기 (커밋 하나)

| # | 대상 | 할 일 | 완료 확인 |
|---|---|---|---|
| 2-1 | (실행만) | 0-5의 여섯 걸음을 C1 위에서 다시 — **옛 걸음의 인자는 안 고친다** | 갈림 가: `stat,` · `score,` · `modscore,` 줄이 0-5와 글자까지 같다. 다르면 갈림 나 — 새 줄을 옛 줄 옆에 적고 아래 문으로 |
| 2-2 | `tests/duel_stats.gd`(인자 목록 163~258행 · cfg 짓기 509행 근처 · 줄 찍기 677행 근처), `tests/verify.ps1`(걸음 표 · 걸음 이름 표 128행 · 거름 588~589행 꼴), `tests/impact.psd1`(새 걸음이 `STATS_IDS` 등 표 검사에 걸리면 등록) | 인자 `--early=<초>` · `--no-buffer` · `--add-close`(5325), 줄 `buffer,`. 이 인자가 없으면 줄 · 꼬리표가 옛 그대로(옛 걸음 2-1이 증명). 줄에 꼬리표 `,early=0.20` · `,nobuffer` · `,addclose` | `check.ps1 -DryRun`의 표 검사 OK, 2-1 그대로 |
| 2-3 | `tests/verify.ps1` — 새 걸음(모두 `-Bots`에서만, `-Stats` 목록 밖 — R09f 5178 꼴), 거름 `stat\|score\|modscore\|buffer\|dist` | **모르는 손 · 버려진 수**: `r11xlace0` = `r11blace` + `-NoBuffer`(옛 손 — 섣부름 바탕, `refused` 0 기대), `r11xlace` = `r11blace` + `-Early 0.2`, `r11xlaceoff` = `r11xlace` + `-NoBuffer`(맡기 전), 같은 셋을 `washx` 위에 `r11xwash0` · `r11xwash` · `r11xwashoff`. **아는 손**: `r11xlacestep` = `r11blacestep` + `-Early 0.2`(문 하나). **덤의 종**: `r11xbet` = `betx` + `-Early 0.2`. **상단 밀착 마무리 문**(0-4의 인자 표 — 여섯 판 × 둘): `r11xc<판>` = 판 인자 + `-AddClose -CloseFinish -FinishReact 0.25`(옛 두 문), `r11xc<판>buf` = 그 위 `-Early 0.2`(문 하나). 판 이름 줄임: `hat` · `hand` · `dyers2` · `easter` · `hive` · `gown` | 아래 문 |

**C2의 문**(벗어나면 멈추는 것만 굵게 — 나머지는 보고서 · BACKLOG에 수만):

- ⓐ **섣부른 공격이 줄지 않는다**(E8 ③): `r11xlace`의 `buffer,` 줄 "공격당 섣부름 비율"(`rash` ÷ `ATTACK_START`) ≥ **같은 손의 끔 짝** `r11xlaceoff`의 비율 − 0.02, `r11xwash` ≥ `r11xwashoff` − 0.02(v1.1, design 비차단 — 1차 견줌은 같은 `early` 손의 켜짐 · 끔. 옛 손 `r11xlace0` · `r11xwash0`과의 견줌은 참고 줄로만 적는다 — 손의 차이가 섞인다). **밖이면 멈춤 — 사용자 결정 ②**(판정 줄을 하나씩 보는 일이 먼저: T569가 PASS인데 줄었다면 손의 차이인지 비껴감인지를 메인이 가른 뒤 묻는다).
- ⓑ **판 길이**(원칙 1): 새 걸음 모두 평균 판 길이 30~180초, 시간 끝 판 ≤ 6/60. 밖이면 멈추고 보고.
- ⓒ **R11b의 띠를 다시**: `r11xlace`의 밀착 감점이 든 판 ≥ 30/60(5236 — 선입력이 모르는 손을 우연히 붙이지 않음), `r11xlacestep`의 감점 판 ≤ 6/60 · `100점` ≥ `r11blacestep`의 `100점` − 6. 밖이면 보고서 4번에 적고 **R11r에 값 고침으로 넘긴다**(로드맵 6절 — 멈추지 않음).
- ⓓ **R11a · R10d의 띠를 다시**: `r11xwash` · `r11xbet`의 감점이 든 판 수 · 판 길이를 `washx` · `betx`와 나란히. `betx`의 종(50초 전)을 지킨 몫이 띠(40~70% — 로드맵 E7)를 벗어나면 R11r에 넘김.
- ⓔ **버려진 수**(E8 ③): `r11xlaceoff` · `r11xwashoff`의 `refused`(맡기 전 — 씹힌 누름) 대 `r11xlace` · `r11xwash`의 `expired + tell + guard + refused`(맡은 뒤에도 버려진 것)를 판당으로. 맡은 뒤의 버림 가운데 `tell`이 큰 몫이면 판 R15 ⑤의 물음에 "예비 동작이 시작되어 미리 누른 게 사라진 것이 억울했나"를 굵게.
- ⓕ **상단 문**(R09f-2): 여섯 판의 `r11xc<판>` · `r11xc<판>buf` 감점 판 · `100점` · 판 길이. 문(R09f의 그것 — 모르는 손 ≥ 30은 이 계획이 안 잼, 아는 손 ≤ 6/60)을 넘는 판을 목록으로 — **얹을지는 이 계획 밖**(BACKLOG R09f-2의 값을 갈고 R11c · 판 R15에 넘김).

### C3 — 문서 (커밋 하나 — 메인)

| # | 대상 | 할 일 |
|---|---|---|
| 3-1 | `docs/DECISIONS.md` | 5319~5327 한 줄씩(날짜 2026-12-15 꼴, 5322에 원칙 4의 까닭 한 줄) |
| 3-2 | `docs/rules/duel.md` "조작"(5행 절) | 선입력 한 단락: 회수 · 걸음 중의 W · S · 좌클릭은 0.3초까지 맡아 READY에 한 번, 새 것이 옛것을 갈음, 우클릭을 누르거나 상대 예비 동작이 시작되거나 판이 끝나면 버림, 우클릭은 맡지 않음, 나간 공격의 판정은 나간 순간의 것(섣부름 그대로). 값은 `data/duel_rules.tres`의 `input_buffer_time` |
| 3-3 | `CLAUDE.md` 3장 "조작" 요약(메인 — 요약이 달라지므로 한 마디만) | "회수 · 걸음 중에 누른 W · S · 좌클릭은 맡아 두었다가 쓴다(상대 예비 동작이 시작되면 버림 — R11x)" 꼴로 |
| 3-4 | `docs/BACKLOG.md` | R09d-8 취소선 · "닫음(R11x, 5319~)". R09f-2에 C2 ⓕ의 값 · 서는 판 목록. 새 줄: R11x-1 T535 ⑨의 붙음 여유를 문 하나로 셀지(지금 반응 둘 — 보수적이라 그대로), R11x-2 HUD 표시(판 R15 ⑤의 답에 따라 — 5324), R11x-3 우클릭의 선입력(E8 ① — 사용자가 청할 때만), C2 ⓒ · ⓓ에서 R11r로 넘긴 값 |
| 3-5 | `docs/PROGRESS.md` 끝, 보고서 `docs/reports/R11x-input-buffer.md`, `docs/HANDOFF.md`(규칙 갈래 문단 — 다음은 R11r, 스토리 알림 블록에 아래 "알릴 것" 한 문단) | 보고서 4번에 판 R15 ⑤의 물음(아래)과 C2의 넘김 |

### 고칠 파일 (모두)

- 코드: `scripts/duel/duel_rules.gd` · `scripts/duel/duel_core.gd`(C1). 데이터: `data/duel_rules.tres`(한 줄). **0줄**: `scripts/duel/duel_scene.gd` · `duel_hud.gd` · `opponent_view.gd` · 그림 쪽 · 뇌(`scripts/ai/`) · `data/opponents/` · `data/commissions/` · `data/weapons/`.
- 테스트: 새 `tests/input_buffer_tests.gd`, `tests/event_digest.gd`, `tests/golden/event_digest.txt`(한 번 다시 씀 — 갈림 나면 `tests/golden/event_digest_nobuffer.txt` 더함), `tests/duel_bots.gd`, 1-3에서 가른 옛 테스트(갈림 가의 기대는 0), 테스트 목록 · `tests/impact.psd1`(새 파일 등록) — C1. `tests/duel_stats.gd` · `tests/verify.ps1`(· 표 검사가 요구하면 `tests/impact.psd1`) — C2.
- 문서: C3 표.

## 확인

메인이 차례대로 돈다. 자동 확인은 `tests\check.ps1`을 **전경**으로, `PARTIAL`이면 같은 명령을 다시(캐시에서 이어 감). 요약 25줄만 읽고, 수는 요약의 `logs:` 폴더에서 `^buffer,\|^stat,\|^score,\|^modscore,\|INFO buffer\|T56[4-9]\|T57[01]`을 Grep해 적는다. `duel_core.gd`가 바뀌므로 **C1부터 Full로 골린다**(판정 코드 — 통계 층까지, `PARTIAL`이 여러 번). 골든 `-Write`는 Godot 개별 실행이라 verifier(Haiku)에게 맡긴다 — 메인이 먼저 `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-r02b\tests\wait_turn.ps1 -Name r11x -MaxWaitSec 0`을 **백그라운드로** 걸어 "TURN"을 받고, 같은 이름을 넘기고, 끝나면(실패해도) `-Release`. 절대 경로로(다른 작업 나무).

**견줌 명령 ①**(메인, Godot 없음 — 골든의 다섯 칸 견줌, 빈 출력이면 같음):

```powershell
$c = { param($l) $f = $l.Split(','); '{0},{1},{2},{3},{4}' -f $f[0],$f[1],$f[2],$f[4],$f[5] }
$old = git -C C:/godot/bravi-r02b show 2bc8e06:tests/golden/event_digest.txt | Where-Object { $_.Trim() } | ForEach-Object { & $c $_ }
$new = Get-Content C:/godot/bravi-r02b/tests/golden/event_digest.txt | Where-Object { $_.Trim() } | ForEach-Object { & $c $_ }
Compare-Object $old $new
```

| 때 | 명령 | 기대 |
|---|---|---|
| 작업 0-5 | `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn r11x -Budget 450 -Bots washx,betx,r11blace,r11blacestep,pairhat,ugobet` | `CHECK: OK`, 여섯 걸음의 `stat,` · `score,` · `modscore,` 줄을 적음 |
| C1 1-5 골든 | verifier: `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-r02b\tests\run_event_digest.ps1 -Write`(출력은 UTF-8 파일로) → 메인이 견줌 명령 ① | `RESULT: OK (EVENT DIGEST WRITTEN 56 …)`. 견줌 ① 빈 출력 · `INFO buffer` 줄 0 = **갈림 가**. 아니면 갈림 나 — 바뀐 줄 = `INFO buffer` 줄인지 보고, `git show 2bc8e06:tests/golden/event_digest.txt`를 `event_digest_nobuffer.txt`로 둠 |
| C1 뒤 ① | `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn r11x -Budget 450` | `CHECK: OK` — tests FAIL 0(T564~T571 · T134 · T113 · T213~T220 · 1-3에서 가른 것), 이벤트 골든 same(다시 쓴 것과), UI 장 same(장면 0줄이라 바뀜 0), load OK. Full로 골려 통계 층까지 — `-Stats` 걸음의 줄도 바탕과 같음(갈림 가) |
| C1 뒤 ② | `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn r11x -Budget 450 -Long` | `CHECK: OK` — 걷기 골든(42 · 100 · 500 · `tale_walk_*`) same, `storylong` OK. diff가 나면 멈추고 `tests\golden_day_diff.ps1`로 날 줄을 가른다(걷기는 입력이 없으니 선입력 탓일 수 없다) |
| C2 뒤 ① | `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn r11x -Budget 450 -Bots washx,betx,r11blace,r11blacestep,pairhat,ugobet` | `CHECK: OK`, 줄이 0-5와 글자까지 같음(2-1) |
| C2 뒤 ② | `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn r11x -Budget 450 -Bots r11xlace0,r11xlace,r11xlaceoff,r11xwash0,r11xwash,r11xwashoff,r11xlacestep,r11xbet` | `CHECK: OK`, C2의 문 ⓐ ~ ⓔ |
| C2 뒤 ③ | `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn r11x -Budget 450 -Bots r11xchat,r11xchatbuf,r11xchand,r11xchandbuf,r11xcdyers2,r11xcdyers2buf,r11xceaster,r11xceasterbuf,r11xchive,r11xchivebuf,r11xcgown,r11xcgownbuf` | `CHECK: OK`, C2의 문 ⓑ · ⓕ |
| 묶음 커밋 앞(계획 번호가 R11r로 바뀜) | `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn r11x -Budget 450 -Full -Long` | `CHECK: OK` |

창 확인(playtester)은 하지 않는다 — 장면 0줄, 손맛은 판 R15 ⑤(사용자).

## 위험

- **R1 갈림 나** — 0-2가 못 본 자리에서 옛 봇이 READY 밖에서 누르면 골든 · 옛 걸음 줄이 움직인다. 갈림 나의 기준(바뀐 줄 = `used > 0`인 줄 · 칸을 끈 셈은 옛 골든과 같음)으로 가르고, 그 밖의 바뀜이 있으면 멈춘다.
- **R2 옛 단위 테스트가 많이 깨짐** — 규칙 파일을 읽고 회수 중에 누르는 테스트가 많으면 1-3의 한 줄 끄기가 늘어난다. 기대값은 안 고치므로 뜻은 지켜진다. 열 파일을 넘으면 보고서에 목록만 길게 — 클래스 기본값(꺼짐)은 바꾸지 않는다. T113 · T213~T220이 깨지면 E8 ④ 위반이라 멈춤.
- **R3 같은 시각의 겹침** — (v1.1: 쏘기를 "그 시각의 전이를 다 다룬 뒤"로 옮겨 아래 겹침 — 시간 끝 · 엉킴 가득(`BIND_FULL`의 `SHOVE cancelled_attack`) — 이 없어진다. T569 격자에 READY와 같은 시각의 엉킴 가득 칸 하나를 더해 A · B가 같음을 본다. 아래는 v1의 글.) 쏘기를 반복의 끝(5323)에 두어도 같은 시각의 뒤 전이(막기 쿨다운 · 엉킴 가득 · 시간 끝 — `_Ev` 차례로 PLAYER 뒤)는 쏜 뒤에 다뤄진다. 새 누름(B)이면 그 전이 뒤에 들어온다 — 시간 끝과 겹치면 A에만 `ATTACK_START`가 하나 더 선다. 판정에는 닿지 않는다(끝난 판). T569의 격자는 이 겹침을 피하고, 보고서 3번에 적는다.
- **R4 봇의 `early`가 사람과 다름** — 봇은 상한 안 0.2초에 정확히 누른다. 값은 임시이고 손맛의 마지막 판정은 판 R15. `early`가 판 길이를 옮긴 크기만 알림에 적는다.
- **R5 예비 동작의 시작에 버림이 "씹힘"으로 느껴짐** — 회수가 끝나기 직전 상대가 예비 동작을 시작하면 미리 누른 공격이 사라진다. 원칙 4가 고른 쪽이다(5322). C2 ⓔ의 `tell` 몫이 크면 판 R15 ⑤에서 굵게 묻고, 바꾸려면 E8 ②를 다시 보는 것이라 사용자에게.

## 스토리 갈래에 알릴 것 (로드맵 9절 R11x 줄 — HANDOFF 스토리 알림 모음에 한 문단)

- **겹칠 파일**: `scripts/duel/duel_core.gd`(`press_attack()` · `step()` · `set_guard()` · `tick()` · `_to_ready()` · `_end()` · TELL_START 자리 — 판정 한 자리), `scripts/duel/duel_rules.gd` · `data/duel_rules.tres`(칸 하나), `tests/event_digest.gd` · `tests/golden/event_digest.txt`(`data_sha` 칸이 모든 줄에서 갈림 — 규칙 파일의 해시), `tests/duel_bots.gd`(`early`), `tests/duel_stats.gd` · `tests/verify.ps1`(새 인자 · 걸음).
- **알릴 것**: 골든은 그쪽에서도 **`data_sha` 칸 때문에 한 번 다시 써야 한다**(`digest` · `count`는 갈림 가면 같음) — 두 나무가 각자 다시 쓰고, 공용에 나중에 드는 쪽이 제 나무에서 다시 만든다. 그쪽 상대 15~17(자노비 · 디아만테 · 람베르토)을 골든 목록에 넣었으면 그 줄도. 옛 봇은 READY 밖에서 누르지 않으니 **그쪽 봇 띠는 옛 걸음 그대로면 안 움직인다** — 다만 선입력 손(`-Early 0.2`)으로 이 나무가 잰 옮김(C2 ⓒ · ⓓ — 판 길이 · 감점 판 수 · 종을 지킨 몫의 차이)을 적어 두니, 시간 창 덤 · 덧조건의 종(봇 평균 판 길이에서 낸 값)과 밀착 마무리 문은 합칠 때 그쪽이 `-Early` 걸음으로 다시 잰다. `-AddClose`는 그쪽의 2막 차례 판에 밀착 덧조건을 얹을지 미리 잴 때 쓸 수 있다(디스크 0줄).

## 판 R15에 넘길 손맛 물음 (로드맵 7절 ⑤ — R11d가 판에 적는다)

- ⑤ 선입력: ㄱ. 회수 끝 · 걸음 중에 누른 W · 좌클릭이 씹히지 않았나(판 R14 때와 견주어). ㄴ. 예비 동작을 보고 기다리는 손이 그대로였나 — 미리 눌러 두는 버릇이 섣부른 공격을 늘렸나. ㄷ. 상대가 예비 동작을 시작해 미리 누른 것이 사라졌을 때 억울했나 / 알아챘나(5322). ㄹ. 미리 누른 공격이 늦게 · 제멋대로 나간 것처럼 느낀 적이 있나 — 있으면 내 칼 쪽 한 박 표시(5324, BACKLOG R11x-2). ㅁ. 무너뜨린 뒤 붙어 끝내기가 한 손으로 이어졌나(R09d-8 — 상단 판도 붙을 만했나, C2 ⓕ의 수와 함께).
