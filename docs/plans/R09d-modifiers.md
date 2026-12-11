# R09d — 덧조건 둘: 밀착에서 끝내기 · 버릇 피하기

- 계획 번호: R09d (로드맵 `docs/plans/R09-second-bundle-roadmap.md` v2의 넷째 덧계획 — 새 조건의 첫째)
- 버전: v2.2 (2026-12-12) — **v2.1 → v2.2(위험 R1이 걸림 · 사용자 답, 선택창 "무너뜨린 뒤 붙어서 끝내기")**: C1 뒤 봇(60판씩, `-FinishReact 0.25`)에서 머묾(`*close`)은 로산나 패배 52 · 감점 판 7 / 바르톨로 패배 49 · 감점 판 8(밀착 무방비 맞음 판당 2.7 — R1의 문턱 6/60 넘음), 붙음(`*step`, 마무리 중단 찌르기 · 다리 베기)은 100점 58/60 · 60/60 · 감점 판 0 · 평균 98.1 · 74.0초. 손셈(T535 ⑨ INFO)도 붙음 중하단 0.14초 · 상단 −0.02초라 **A가 가르치는 손은 붙음 + 찌르기 · 낮은 베기 마무리**로 되돌린다(이 줄이 아래 5132 · 5139 · 시험 의뢰 글 · T535 ④ ⑨ · P2 · R09d-1의 "머묾"을 덮는다). 고침은 C2에 실린다: 사연 둘째 문단 "코앞에 붙은 채로 무너뜨려 끝내" → "무너뜨린 뒤 한 걸음 붙어 찔러 끝내"(피포) · "붙은 채로 무너뜨려 베야" → "무너뜨린 뒤 한 걸음 붙어 낮게 베야"(오타비아), T535 ④의 낱말 "붙은 채로" → "무너뜨린 뒤", ⑨의 단언을 "붙음 중하단 ≥ 0.10"으로(INFO 넷은 그대로). 판정 값 · 어김의 뜻 · 감점 30은 그대로. 판 R10의 R09d-1 물음은 "무너뜨린 뒤 붙어 끝내는 손이 급했나 · 상단으로 끝내려다 놓쳤나"로. 앞 고침(v2.1, 2026-12-11) — v2 → v2.1(라운드 2: design APPROVE · tech REVISE T2 신규 — 통과 조건이 구체적이라 메인이 그대로 반영하고 셋째 검토 없이 간다): **T2** `-FinishReact`의 문 시각을 `can_attack`(READY 또는 GUARD)이 참이 된 첫 tick · max(그 시각, 무너짐 시작)로(5141 ① · 1-6 ②), design 권고 P2 판정 줄 ④, tech 권고 — 보고서의 A 견줌에 `dist,` 줄과 "끝낸 간격" 분포를 함께 적는다. 앞 고침 — v1 → v2(라운드 1 검토 · 사용자 답): **R9d-1 답 받음 "가"**(머리 절 · 5135 · 5140 · 작업 0 ⑦ ⑧ · C2 · T537 ③ · T538 ⑤ · T490 · 확인 · P4 · R09d-4의 나 · 다 갈래를 지움). **D1** — 마무리 여유를 사람 반응 몫(문 하나 0.25초)으로 다시 셈해 "무너뜨린 뒤 W로 붙어 끝내기"의 상단 마무리가 −0.02초로 서지 않음을 확인, A가 가르치는 손을 "**코앞에 붙은 채 무너뜨려 끝내기**"(머묾, 상단 여유 0.53초)로 바꿈(5132 · 5139 · 사연 둘 · T535 ⑨ · 작업 0 ④ · 5141 봇 · 1-6 · 1-7 · C1 확인 ② · P2 · 위험 R1 · R09d-1 · 새 R09d-8 선입력 후보). **T1** — 버릇 피하기의 어김 글은 최근 사건 줄만, 받아넘김 자리 글은 HABIT에 서지 않는다(5134 · P3 · R09d-5). 권고: T535 ⑨의 식을 `core.attack_windup` 꼴로, 산드로 사연 "광장에서" → "안뜰에서"(무대 `court.tres` "안뜰").
- 개발 단계: 6단계 뒤 규칙 갈래(CLAUDE.md 9장 "진행 중 ②"). 단계를 넘지 않는다.
- 작업 나무: `C:\godot\bravi-r02b`, 가지 `R09d-modifiers`(바탕 `R09c-grim-oath` 6a6f6a4). 믿는 바탕은 R09c 끝의 `check.ps1` OK(결정 5129) — V0를 따로 돌리지 않는다.
- 근거
  - 사용자 답 5112(판 R9-0-1 가 — 새 조건 A 밀착에서 끝내기 · B 버릇 피하기, 대상은 07 굴리엘모 · 05 아고스티노 꼴만) · 5115(판 R10은 새 종류의 시험 의뢰를 묻는다). 로드맵 3절 A · B행, E1(채점만 — 판정 · 뇌 · 새 이벤트 · 새 기록 키 0), E2(`Kind` 끝에 넷째 값), E3(끝낸 순간만, 한 판에 한 번), W4(대상이 좁은 까닭 — 손이 안 서면 사용자에게), 157행(R09d 작업 줄).
  - 위임(로드맵 130행): 값 · 시험 의뢰의 의뢰인 · 상대 · 글 · 클래스 · 칸 이름은 메인이 대신 고른다. 손맛 · 값의 사람 판은 판 R10.
  - 지금 코드에서 확인한 것(이 계획을 쓸 때 읽음)
    - **덧조건 틀**: `Commission.modifiers`(`commission.gd:23`), `evaluate`는 본 조건 평균 − 감점 합(본 조건 0이면 0, 바닥 0 — `:70~84`), `describe` · `explain`은 본 조건 뒤에 잇는다. 가상 함수 `penalty` · `breach_note` · `warning_now(direction, distance)` · `forbids_retreat` · `clock_mark`(`commission_condition.gd:59~81`). 화면은 조준 덧말(`DuelHud.modifier_warning` — `duel_hud.gd:640~651`), 어김 글(`on_event` 최근 사건 "금지 어김: …" — `:667~681`, 받아넘김 자리 `duel_scene.gd:510~519`), 시간 줄(`time_text` — `:655~664`)만 읽는다. 덧조건은 코어에 넘기지 않아 판을 끝내지 않는다.
    - **`ForbidCondition`**(`forbid_condition.gd`): `enum Kind { THRUST, RETREAT, TOUCHED }`, `penalty_per` 25, `NAMES`(조건 글 · 지킴 글 · 어김 이름), 어김은 이벤트 하나씩(`_is_breach` — 키는 `.get`, 결정 2211). **`TimedCondition`**: 끝난 기록(`end_reason == CONDITION`)만 보고 한 판에 한 번(`missed`).
    - **끝낸 유효타**: 조건은 전이마다 묻고(`duel_core.gd:415`) 끝나면 `END` 이벤트(`:854`)가 마지막이다 — 판을 끝낸 공격은 기록의 마지막 `ATTACK`이다. `ATTACK`에 `distance`(판정 때의 간격) · `pressed_distance`가 실린다(`:713`). `enum Distance { FAR, ENGAGE, CLOSE }`, `DISTANCE_NAMES` "멀리 · 교전 · 밀착"(`duel_types.gd:8 · 26`).
    - **버릇의 표지**: 예비 동작마다 `TELL_START`의 `is_habit`(`duel_core.gd:461` — 모든 트리거의 반응에 참). 굴리엘모 `CLOSE_TELLS` 2(`opponent_07.tres:162~163`) — `close_tells`는 밀착에서 시작한 예비 동작마다 오르고 **반응이 나갈 때만 0**이다(`opponent_brain.gd:369~393`, 다른 곳에서 안 지움 — Grep). 교전으로 빠져도 셈이 남는다(`docs/rules/duel.md` 117행 "셈은 쌓이고 연속이 아니며"). 굴리엘모에게 뛰어들기 0 · 다가옴은 멀리 → 교전뿐(`duel_core.gd:403`) — **밀착은 내 W로만 간다**. 아고스티노 `BLOCKED_STREAK` 3 · `reset_on_touched` 참(`opponent_05.tres:149~151`) — 막힘 · 패리마다 +1(버릇 반응은 안 셈 — `:361~365`), 스침(`:312~316`) · 무너짐(`:305`) · 내가 맞음(`:187~190`)에 0, **헛침은 그대로**(`:176~180`). 쥐고 막으면(버티기) 회수 0이라 빈틈이 없다(`:182`). `opening_chance` 0.8(`opponent_05.tres:484`).
    - **엉킴과 무너짐**: 레이피어 `close_bind_time` 6초 · `step_time` 0.3 · `recover_time` 0.3 · `cut_windup` 0.35 · `high_multiplier` 2.0 · `close_windup_multiplier` 0.6(`data/weapons/rapier.tres`). 엉킴은 상대가 무너져 있는 동안 멈춘다(`docs/rules/duel.md` 55행). 01~07의 `stagger_time` 1.5. 걸음은 내가 READY면 언제든(`duel_core.gd:372~383`).
    - **게이지 자리**: 엉킴 막대는 간격 글자 옆 `Rect2(152, 17, 182, 24)`, 조건 글은 `Rect2(20, 50, 310, 74)`, 본 조건 게이지는 y 128(`duel_hud.gd:550~561`). 게이지(`live_meter`)를 내는 본 조건은 무장 해제 · 받아 주기 · 끌어내기 · 차례 · 대련 · 져 주기 — **첫 피 · 부위만 게이지가 없다**(Grep `^func live_meter`).
    - **막는 법 칸**: `CommissionSelect.help_text(opponent, attacks, no_retreat := false)`(`commission_select.gd:570~653`) — 버릇 줄은 긴 꼴(`habit.description`) → 짧은 꼴("버릇 — <반응 이름>") → 뺌, `_build_pattern_help`(`:656~664`)가 고른 의뢰의 `forbids_retreat()`를 넘긴다(5047). 한도 `HELP_LINES` 5 · 폭 830 · 글꼴 16. 카드 조건 글은 `COND_LINES` 3 · 폭 540 · 글꼴 18(`:40~43`) — 첫 피의 조건 글이 두 줄이라 **덧조건은 한 판에 하나**만 든다.
    - **테스트 자리**: T490 `ROW_COUNT` 105 · `KIND_COUNT` 10(`score_script_tests.gd:18~19`, `_kind` `:420~441`, `_attack`의 기본 `distance`는 교전 `:375~379`). T510(`modifier_tests.gd:283~318` — 시험 의뢰 전부: 같은 이름 · 같은 그림의 진짜 의뢰, 귀띔 낱말 `habit_tests.gd:595`, 카드 줄 수). T511 · T524(`practice_screen_tests.gd:710~` — 고른 뒤 찾음, 번호를 굳혀 두지 않음). T525(`overlay_tests.gd:130~153` — 걷기 기록에 덧조건 일곱의 감점 0). T75는 `data/commissions`만(`manuscript_tests.gd:248~253`). `_combo_key`(`chain_tests.gd:455~476` 등)는 덧조건을 스크립트 이름 + `kind`로 이미 가른다 — 새 클래스 · 새 종류에 고칠 줄이 없다.
    - **시험 의뢰**: 지금 아홉(`r08a` 둘 · `r08b` 둘 · `r08c` 둘 · `r08d` 셋), 연습 목록 맨 앞에 파일 이름 차례 · 한 쪽 다섯(`LIST_ROWS` 5).

## 사용자 답 받음 — R9d-1 = 가 "그대로 넣고 해 본다" (2026-12-11, 선택창)

07 굴리엘모 · 05 아고스티노 둘 다 버릇 피하기의 시험 의뢰로 넣고, 판 R10이 "07 판에서 밀착에 갈 까닭이 있었나 / 이름뿐이었나"를 다시 묻는다(R09d-4). C3 3-1이 `docs/DECISIONS.md`에 답(사용자 — 선택지 가 · 날짜)을 적는다. 아래는 물었던 내용(기록).

**R9d-1 굴리엘모의 버릇 피하기** — 로드맵은 피하는 손을 "셋째 전에 밀착에서 교전으로 한 칸 빠진다"로 적었으나 코드로는 **셈이 판 내내 쌓인다**(교전으로 빠져도 0이 안 되고 밀치기가 나가야 0 — 위 근거). 그래서 피하는 손은 "판 전체에서 밀착에서 받는 예비 동작은 두 번까지"이고, 굴리엘모에게는 밀착이 내 W로만 열리니 **밀착에 갈 까닭이 없는 판에서는 버릇을 모르는 손도 어기지 않는다**(읽기 싸움은 아니다 — 셋째 예비 동작은 밀착에 서 있을 때만 시작된다). 05 아고스티노의 손(막힘 셋이 잇기 전에 스쳐 끊거나 물러서 헛치게 함)은 선다(5136).

| 선택지 | 무엇이 달라지는가 |
|---|---|
| **가 (추천)** 07 그대로 — 손을 "밀착 예비 동작 두 번까지"로 고쳐 적고, 시험 의뢰는 버릇 피하기 하나(붙을 까닭은 사연이 말하되 채점은 안 함) | 이 계획 그대로. 판 R10이 "밀착에 갈 까닭이 있었나 / 이름뿐이었나"를 묻는다(R09d-4). R09f의 `pair_hatter`(로드맵 4절의 B 판)는 그대로 후보 |
| 나 07을 빼고 05만 | 시험 의뢰 `r09d_avoid_shove`가 빠지고(셋), 5135의 대상이 `reset_on_touched` 참인 연속 막힘 하나, T537 ②의 기대 집합이 {05}. R09f의 `pair_hatter`는 B로 못 바뀐다 — R09f 작업 0이 맞바꿈 |
| 다 07의 셈을 "밀착을 벗어나면 0"으로 고친다 | 뇌(`opponent_brain.gd`)를 고치는 판정 고침이라 E1(채점만) 밖 — 이 덧계획에서 B는 05만(나와 같음), 07은 따로 계획(07의 모든 판 · 이벤트 골든이 움직임) |

굴리엘모 판에 밀착에서 끝내기를 함께 얹어 붙을 까닭을 채점으로 만드는 길은 카드 조건 글이 넷째 줄로 넘쳐(T510 ⑤ — 첫 피 두 줄 + 덧조건 둘) 뺐다.

## 목표와 범위

이번 작업으로 확인할 결과:

1. 새 덧조건 `CloseFinishCondition`(밀착에서 끝내기)이 판을 끝낸 유효타의 간격 하나로 한 판에 한 번 깎는다. 덧조건이 없는 판의 채점 · 글이 한 줄도 다르지 않다.
2. `ForbidCondition`의 넷째 종류 `HABIT`(버릇 피하기)이 버릇 반응의 예비 동작마다 깎는다. 기존 세 종류의 값(0 · 1 · 2)과 셈이 그대로다.
3. 연습 화면의 막는 법 칸이 고른 의뢰가 버릇 피하기면 그 상대의 버릇 줄을 "피하는 법"으로 싣고, R07-1(10~14 상대의 버릇 줄이 서는가)을 단언으로 거둔다.
4. 시험 의뢰 넷(A 둘 · B 둘)이 연습 목록에 서고, 대본 채점 줄(T490)과 데이터 규칙(T537)이 지킨다. 봇 걸음으로 "모르는 손이 어기는가 · 아는 손이 사람 반응 몫(문 하나 0.25초)을 두고도 되는가"를 재서 적는다(값은 옮기지 않는다 — 판 R10). A의 아는 손이 서지 않으면 C2 앞에서 멈춘다(위험 R1).
5. 기존 의뢰 · 상대 · 날 · 일정 `.tres`와 이벤트 골든 · 걷기 골든 · 통계 층(새 인자를 안 준 줄)이 **글자까지 같다**. UI 바탕은 연습 목록 `select` 한 장 밖이 같다.

범위 밖: 기존 의뢰를 새 덧조건으로 바꾸기(R09f · g), 관중 앞에서(R09e), 상대의 버릇 셈 고치기(R9d-1 다), 결투 화면의 무너짐 귀띔에 덧조건 글을 싣기(위험 R2), 버릇 피하기의 받아넘김 자리 글(5134 — `duel_scene.gd` 0줄), 선입력(회수 · 걸음 중의 W · 클릭을 맡아 두기 — R09d-8 후보), 판정 값(`duel_rules` · 무기 · 상대 데이터 · `duel_core.gd`), 롱소드의 밀착.

## 설계 결정 (임시 — R9d-1(사용자 답 가) 밖은 모두 위임 안, "메인이 대신 고름". 번호는 작업 0이 다시 본다)

| 결정 | 내용 | 까닭 | 되돌리기 |
|---|---|---|---|
| 5130 | **A `CloseFinishCondition`**(새 `scripts/commission/close_finish_condition.gd`, `class_name CloseFinishCondition extends CommissionCondition`, 덧조건). 칸 `@export var miss_penalty := 30` 하나(`kind` 칸 없음). `finish_distance(record) -> int`: 기록이 끝났고(`record.ended`) `end_reason == CONDITION`이면 기록을 뒤에서부터 걸어 처음 만나는 `ATTACK`의 `int(ev.get("distance", DuelTypes.Distance.CLOSE))`, 아니면 −1. `missed(record)` = `finish_distance` ≥ 0이고 CLOSE가 아님. `penalty` = `miss_penalty if missed else 0` | 로드맵 E3 — 끝내는 자리 하나만 묻는다(TimedCondition의 꼴). 판을 끝낸 것은 마지막 ATTACK이다(근거 — 조건은 전이마다 묻고 END가 뒤따름). 키가 없으면 어김이 아니다(2211). `pressed_distance`가 아니라 `distance`(판정 때) — 공격 중에는 걸을 수 없어 둘이 다른 것은 엉킴 · 밀치기에 밀려난 때뿐이고 그때 닿은 자리가 "끝낸 자리"다. 런지로 끝내면 멀리라 어김. 시간 끝 · 내 패배는 어김이 아니다 | 쉬움 — 새 파일 하나 |
| 5131 | **A의 글 · 화면**(빼기는 '-' U+002D): `describe` "밀착에서 끝내기 · 밖이면 -%d". `explain` — 끝나지 않았거나 CONDITION이 아니면 `[]`, 밀착 "밀착에서 끝냈다 — 감점 없음", 밖 "%s에서 끝냈다 — -%d"(`DuelTypes.DISTANCE_NAMES`). `warning_now(_direction, distance)` — 밀착이 아니면 "밀착 밖에서 끝내면 -%d", 밀착이면 "". 덮지 않는 것: `check_end` · `breach_note` · `forbids_retreat` · `clock_mark` · `live_meter` · `stagger_hint`(본 조건 자리) | 결과 줄은 시간 창 꼴. 조준 덧말이 무너뜨린 뒤 마무리를 겨누는 바로 그 자리(아래 오른쪽)에 서서 "붙어라"를 알린다 — 물러섬 금지의 "뒤로 물러서면 -25"처럼 교전 내내 선다(판 R8의 답 5048 "읽힌다"). 끝낸 순간은 판이 끝나는 순간이라 어김 글이 설 자리가 없다(시간 창과 같음) | 쉬움 — 글 |
| 5132 | **A가 가르치는 손 · 엉킴 · 게이지 판의 맞물림**(v2 — D1): ① **가르치는 손은 "머묾"** — 코앞에 붙은 채 마지막 스침(무너뜨리기)을 넣고 그 자리에서 끝낸다. 엉킴(6초, 밀착이 아니면 풀림)에 밀려나면 다시 W로 붙는다 — 자세는 그대로 남고, 밀착에서는 스침이 자세를 더 깎는다(duel.md 25행). **엉킴은 무너짐 동안 멈추니** 무너뜨린 뒤는 엉킴에 쫓기지 않는다. 사람의 문은 하나(내 회수가 끝난 뒤 클릭) ② **"붙음"(교전에서 무너뜨린 뒤 W로 붙어 끝내기)은 막지 않되 가르치지 않는다** — 문이 둘(회수 뒤 W · 걸음 뒤 클릭)이고 지금 코드에는 선입력이 없다(`duel_core.gd:373`의 `step()`은 READY가 아니면 누름을 버린다). ③ **손셈**(사람 반응 몫 `REACT` 0.25초 × 문 수, 무너짐 1.5 · 회수 0.3 · 걸음 0.3, 밀착 예비 = `core.attack_windup` — 상단 베기 0.42 · 상단 찌르기 0.24 · 중 · 하단 베기 0.21(다리면 + `legs_windup_extra` 0.05 = 0.26) · 중단 찌르기 0.12): 머묾 = 1.5 − 0.3 − 0.25 − 예비 → 상단 베기 **0.53** · 다리 베기 0.69. 붙음 = 1.5 − 0.3 − 0.25 − 0.3 − 0.25 − 예비 → 상단 베기 **−0.02**(서지 않음) · 상단 찌르기 0.16 · 다리 베기 0.14 · 중 · 하단 베기 0.19 · 중단 찌르기 0.28 — 붙음은 상단으로 끝낼 수 없고 중 · 하단도 문턱 0.30 아래라 가르치는 손이 못 된다(T535 ⑨가 둘을 다 INFO로, 머묾만 단언) ④ 마무리가 지정 부위를 빗나가면(부위 판) 무너짐이 끝난 뒤 밀착에 남아 짧은 예비 · 밀착 피격 · 엉킴을 받는다 — 이것이 A의 값이다 ⑤ 엉킴에 밀려나는 것(`by` "bind")은 A의 어김이 아니다 — A는 끝낸 자리만 본다 ⑥ R08e-5 · 5070의 "게이지"는 본 조건의 `live_meter`(y 128)이고 엉킴 막대(간격 글자 옆 y 17)와 다른 자리다. A는 게이지를 내지 않고, A · B를 얹는 본 조건을 **게이지 없는 첫 피 · 부위로만** 묶어(5133 · 5135) 게이지 판과 부딪치지 않는다 | 원칙 4 — 반응 속도 싸움이 되면 실패다(design D1: v1의 여유 0.48초는 반응 몫 0인 셈이었다). 머묾은 "붙으면 빠르지만 오래 못 버틴다"(duel.md 25행)를 엉킴과 겨루며 끝내는 자리로 묻는다 — 관찰 · 결심의 손이지 반응의 손이 아니다. 어김의 뜻(끝낸 공격의 판정 자리)은 v1 그대로 — 손만 바꿨다. 메인이 대신 고름(사용자 물음 없음 — 머묾이 봇으로 안 서면 위험 R1에서 묻는다) | 쉬움 — 글 · 테스트의 식. 선입력이 들면(R09d-8) 붙음을 다시 잴 수 있다 |
| 5133 | **A의 데이터 규칙**(T537 ①, `data/trials` · `data/commissions` 두 트리): `CloseFinishCondition`은 `modifiers`에만 · 한 의뢰에 하나까지 · `miss_penalty` > 0 · 그 의뢰의 본 조건은 모두 `FirstBloodCondition` 또는 `TargetPartCondition`. 다른 덧조건과 함께 두는 것은 막지 않되 시험 의뢰는 하나씩(카드 3줄) | 5070 · R08e-5의 줄을 규칙으로 잠근다. 무장 해제 · 차례는 게이지가 있어 뺀다 | 쉬움 — 규칙 한 줄 |
| 5134 | **B `ForbidCondition.Kind.HABIT`**: `enum Kind { THRUST, RETREAT, TOUCHED, HABIT }`(끝에 붙임 — E2, `.tres`의 `kind = 3`). 어김 = `TELL_START`이고 `bool(ev.get("is_habit", false))`(버릇 반응의 예비 동작이 시작될 때 하나). `NAMES[HABIT]` = ["버릇 피하기", "버릇을 부르지 않았다", "버릇을 부름"] → 조건 글 "버릇 피하기 · 한 번에 -25", 결과 "버릇을 부름 N번 — -25 x N" / "버릇을 부르지 않았다 — 감점 없음", 어김 글 "버릇을 부름 — -25"는 **최근 사건 줄만**("금지 어김: 버릇을 부름 — -25" — HUD `on_event`(`duel_hud.gd:667~675`)는 거름이 없어 그대로 선다). 받아넘김 자리 글은 HABIT에 서지 않는다(v2 — tech T1 (나)): `duel_scene.gd:513~515`의 `_show_breach_note`가 `ATTACK` · `DISTANCE` · `STRIKE` 밖을 거르는 줄을 그대로 둔다 — 까닭: 예비 동작이 시작되는 순간 상대 그림 위에 글이 서면 예비 동작 읽기를 가린다(원칙 4). 메인이 대신 고름. `warning_now`는 HABIT에 "" (셈은 화면에 안 보이고 사연 · 막는 법이 귀띔한다 — 버릇 셈을 HUD에 띄우면 관찰이 아니라 계기판이 된다). `penalty_per` 25 | 끌어내기(5035)와 같은 표지(`is_habit`)를 거꾸로 읽는다 — 새 이벤트 · 키 0. 반응을 막아도 피해도 이미 불렀다(트리거를 밟은 것이 어김). 25는 기존 금지와 같은 값 | 쉬움 — 종류 하나 |
| 5135 | **B의 대상 · 데이터 규칙**: 정적 함수 `ForbidCondition.avoidable(habit: HabitData) -> bool` = `trigger == CLOSE_TELLS` 또는 (`trigger == BLOCKED_STREAK` 그리고 `reset_on_touched`). T537 ②: HABIT을 가진 의뢰는 상대의 버릇이 하나 이상이고 **모두** `avoidable`, 한 의뢰에 하나까지, 본 조건은 첫 피 · 부위만(끌어내기와 함께 두지 않음이 따라 선다), 그리고 `data/opponents`의 열넷 가운데 `avoidable`인 상대가 정확히 {05, 07} | 로드맵 W4 · 5112 — 다른 트리거는 피하는 손이 없거나 기존 조건과 같은 손이다(3절 B행). 규칙을 클래스의 정적 함수로 두어 막는 법 칸(5137)과 테스트가 같은 줄을 읽는다 | 쉬움 — 함수 한 줄 |
| 5136 | **피하는 손(글과 막는 법이 말하는 것)**: 07 — 밀착에서 받는 예비 동작은 두 번까지, 교전으로 빠져도 셈은 남는다(쌓임 — 근거). 05 — 막기만 세 번 잇지 않는다: 쥐고 막지 말고(버티기는 빈틈이 없다) 다시 올려 막은 뒤 빈틈에 스쳐 셈을 끊고, 빈틈이 안 열렸으면 다음 예비 동작을 물러서 헛치게 한다(헛침은 셈을 안 올린다 — T536 ⑧이 여유를 잰다) | 코드의 셈 그대로를 말한다(로드맵의 "셋째 전에 빠진다"는 R9d-1 — 사용자 답 가 — 이 고쳤다). 05의 손은 그의 버릇 글 "막기를 뗐다 다시 올려라"와 같은 쪽이다 | — |
| 5137 | **막는 법 칸**: 가상 함수 `CommissionCondition.avoids_habit() -> bool`(기본 거짓, `ForbidCondition`은 `kind == HABIT`), `Commission.avoids_habit()`(덧조건 중 하나라도 — `forbids_retreat` 꼴). `help_text(opponent, attacks, no_retreat := false, avoid_habit := false)` — 참이고 `ForbidCondition.avoidable(habit)`인 버릇은 긴 꼴 `HELP_AVOID[habit.trigger] % habit.count`, 짧은 꼴 "버릇 피하기 — %s"(반응 이름). `HELP_AVOID := {CLOSE_TELLS: "버릇 피하기 — 밀착 예비 동작은 %d번까지(교전으로 빠져도 셈은 남는다)", BLOCKED_STREAK: "버릇 피하기 — 막기만 %d번 잇지 마라(쥐지 말고 다시 올려 빈틈에 스쳐라)"}`. 그 밖의 버릇 · 거짓이면 지금 글 그대로. `_build_pattern_help`가 고른 의뢰의 `avoids_habit()`를 넘긴다. 범위는 연습 화면뿐(5047과 같음) | 버릇 피하기 판에서 "한 칸 빠져서 받으면 열린다"(받는 법)가 서면 시험의 뜻과 거꾸로다 — 5047의 물러섬 금지와 같은 문제 · 같은 길. 줄 수는 바꿔 넣기만 | 쉬움 — 인자 하나 · 상수 하나 |
| 5138 | **R07-1 거둠**: T538 ④가 01~14 상대 × 모든 단에서 막는 법(기본 인자)에 버릇 줄("버릇 — " 또는 "버릇 피하기 — ")이 서는지 INFO로 찍고 **10~14는 단언**한다(BACKLOG R07-1의 범위). T255는 그대로 | 막는 법 칸을 건드리는 계획이 거둔다(R07-1). 01~09는 INFO만 — 빠지는 줄이 나오면 위험 R4 | 쉬움 |
| 5139 | **사연 말 규칙**(T537 ④, 시험 · 진짜 두 트리 — R09f가 따른다): A 판은 둘째 문단에 "코앞", B 판은 둘째 문단에 "부르지"가 들고, 사연에 숫자(0~9)가 없다. 버릇 귀띔은 첫 문단 그대로(T349 ④). A 판의 둘째 문단은 손도 말한다 — 가르치는 손(5132 ① 머묾) "붙은 채로 무너뜨려"(v2 — v1의 "무너뜨린 뒤 한 걸음 붙어서"는 D1로 지움) | 5057 · 5040의 꼴. 끝내는 자리 · 부르지 않음이 첫 피와 다른 손임을 글이 먼저 알린다 | 쉬움 |
| 5140 | **시험 의뢰 넷**(아래 "시험 의뢰의 글", 모두 덧조건 하나): A `r09d_close_mask`(피포 × 로산나 11 — 첫 피 + A) · A `r09d_close_legs`(오타비아 × 바르톨로 01 — 다리로 끝내기(유효타만) + A) · B `r09d_avoid_scold`(산드로 × 아고스티노 05 — 첫 피 + B) · B `r09d_avoid_shove`(조반나 × 굴리엘모 07 — 첫 피 + B, R9d-1 사용자 답 가) | A는 본 조건 둘(첫 피 · 부위)을 하나씩 — 부위 판은 "밀착에서 빗나가면 남는 값"을 보인다. 의뢰인은 그 상대와 이미 얽힌 진짜 의뢰의 사람(피포 `carnival_*` × 로산나 · 산드로 `town_gown_4` × 아고스티노 · 조반나 `wedding_3` × 굴리엘모)이고 오타비아는 앞 시험과 겹치지 않는 사람. 바르톨로는 B를 못 거는 연속 막힘 상대라 A 쪽에 둔다 | 쉬움 — 데이터만 |
| 5141 | **봇**(v2 — D1 (b)): 새 인자 둘, 둘 다 안 주면 한 줄도 다르지 않다(`cfg.has`). ① `--finish-react=<초>`(`run_duel_stats.ps1 -FinishReact <초>`, 꼬리표 `,finishreact=<초>`) — 사람 반응 몫. 준 판에서 봇은 상대가 무너진 뒤 내가 공격을 받는 상태가 된 시각(`_ready_since` — **v2.1 · T2**: READY 또는 GUARD(`duel_bots.gd` 140행의 `can_attack`)가 아니었다가 그런 상태가 된 첫 tick의 `core.time`. 막기를 쥔 봇은 `_to_ready()`가 같은 호출에서 GUARD로 넘겨 READY를 못 보니 READY만 보면 반응 몫이 0이 된다. 마무리를 걸 때의 문 시각은 max(그 시각, STAGGER_START의 `core.time`) — 무너짐이 시작될 때 이미 READY였던 판의 옛 시각을 막는다)에서 이 초가 지난 첫 tick까지 마무리 · 마무리 앞 걸음을 누르지 않는다(걸음이 끝나 다시 READY가 되면 시각을 새로 잡는다 — 문마다 한 번). `counter_delay`(받아치기)와 따로다 ② `--close-finish`(`-CloseFinish`, 꼬리표 `,closefinish`) — 상대가 무너지면 밀착이 아닐 때 마무리 전에 W 한 번(`_pending_steps = [1]` 뒤 `_pending_attack = finisher` — `duel_bots.gd:496~497`의 꼴). 걸음 아홉(`-Bots`로만, `-Stats` 목록 밖, 모두 `-Opening 3 -Nine -Runs 60`, `R` = `-FinishReact 0.25`): A 마스크 `r09dmask` · `r09dmaskclose`(+ `-Route close` R — **가르치는 손 머묾**) · `r09dmaskstep`(+ `-CloseFinish` R — 붙음, INFO), A 다리 `r09dlegs`(+ `-Finisher low`) · `r09dlegsclose`(+ `-Finisher low -Route close` R) · `r09dlegsstep`(+ `-Finisher low -CloseFinish` R), B `r09dscold`(+ `-Habits`) · `r09dshove`(+ `-Habits`) · `r09dshoveclose`(+ `-Habits -Route close`). **기대(재서 적기만 — 값은 옮기지 않는다)**: A 모르는 손 `modscore,`의 감점이 든 판 ≥ 50/60(교전에서 끝냄 — A가 손을 바꾼다), **A 머묾 둘(`*close`) 감점이 든 판 ≤ 6/60 · `stat,` 평균 판 길이 30~180초 — 밖이면 위험 R1**, A 붙음 둘(`*step`) 감점 판 수는 적기만(5132 ③ — 상단 마무리는 반응 몫을 두면 안 선다; 마스크 판의 마무리 조준이 상단이면 많이 어긴다), B 07 모르는 손 감점 판 수와 `-Route close`의 감점 판 수(≥ 30/60 기대 — 붙으면 부른다), B 05 모르는 손 감점 판 수(≤ 6/60이면 "모르는 손도 거의 안 부른다" — 판 R10 R09d-3에) | 모르는 손 바탕과 마무리를 아는 손은 싸다. 지연 0의 봇은 사람이 할 수 있다는 증거가 못 된다(D1) — 아는 손에는 반응 몫을 문마다 준다. `-Route close`는 이미 있는 "밀착에 붙어 있기"(`duel_stats.gd` 16행). 버릇 피하기를 아는 봇(막힘을 세어 물러섬)은 비싸 뺀다 — 사람 판은 판 R10 | 쉬움 — 시험 도구만 |
| 5142 | **테스트만 고치는 것**: T490 새 줄 여덟 · `KIND_COUNT` 10 → 11(`CloseFinishCondition` → "CLOSE_FINISH", HABIT은 "FORBID" 그대로), T525의 덧조건 목록에 HABIT 금지 · A를 더함(7 → 9). `_combo_key` 세 벌 · T511 · T524 · T510 · T523은 0줄(근거 — 덧조건 열쇠는 이미 스크립트 + `kind`, T511 · T524는 고른 뒤 찾음) | R08d 5046과 같은 꼴 | 쉬움 |
| 5143 | **덤**: `commission.gd`를 이 계획이 고치므로(5137) BACKLOG R09c-2의 낡은 주석(115행 `success_flags`)을 함께 고친다 — "해냈을 때만 남기는 플래그(계획 065 결정 1587). 문턱은 팁 문턱, 해냄 값이 음수인 궂은일은 충족도 > 0(R09c 5126). sets_flags와 달리 결과로 갈린다." | R09c-2가 "다음에 그 파일을 고치는 계획"을 가리켰다. 판정 0줄 | 쉬움 |

### 메인이 대신 고름 (위 표의 R9d-1 밖 모든 줄)

로드맵의 위임 그대로다. 손맛 · 값(30 · 25 · 조준 덧말 · 막는 법 글)은 판 R10이 묻는다("판 R10에 넘길 것"). v2에서 더한 고름 둘: A가 가르치는 손을 머묾으로(5132 — D1), 버릇 피하기의 어김 글은 최근 사건 줄만(5134 — T1 (나)). 둘 다 C3 3-1에 "메인이 대신 고름"으로 적는다.

## 시험 의뢰의 글 (5139 · 5140 — 구현자는 이 글을 그대로 쓰고, 글자 수 · 문단 · 귀띔 · 말 규칙은 T510 · T537이 본다)

공통: `reputation_effect = {"accept": 0, "success": 0, "fail": 0}`, `haggle_min_stars = 3`, 플래그 칸 0, `opponent_wears_hat` 거짓, 자세 칸 0 · 0, 보수 45 · 팁 25, 흥정 글 없음, `modifiers`는 하나. 본은 `data/trials/r08a_no_thrust.tres`(첫 피 + 덧조건 하나의 꼴). 첫 피는 클래스 기본값(칸을 적지 않음). 다리 판의 부위 조건은 `TargetPartCondition`에 `target_part = 5`(다리) · `graze_penalty = 0`(유효타만), `hit_penalty`는 기본 30. A는 `CloseFinishCondition` 기본값(칸을 적지 않음), B는 `ForbidCondition`에 `kind = 3`(`penalty_per`는 기본 25 — 적지 않음). 사연에 숫자(0~9)를 쓰지 않는다.

**`data/trials/r09d_close_mask.tres`** — A · 첫 피. 가면 공방 주인 피포 × 로산나(`res://data/opponents/opponent_11.tres`), 무대 `res://data/stages/piazza.tres`, 그림 `res://assets/art/clients/pippo.png`.
- 사연(두 문단, 줄바꿈 하나):
  - "가면 공방 피포입니다. 로산나 그 여자가 제 공방 가면을 쓰고 광장에서 대리 결투를 선답니다. 가면을 건드리면 그 자리에서 고쳐 쓰고 찌르러 든다지요."
  - "피는 멀찍이서 말고 코앞에서 보여 주십시오. 구경꾼들이 가면 밑을 봐야 하니까요. 코앞에 붙은 채로 무너뜨려 끝내 주시면 됩니다. 떨어져서 끝내면 그만큼 덜겠습니다."
- `success_line` "코앞에서 피를 봤군요. 구경꾼들이 가면 밑을 다 봤습니다." · `partial_line` "피는 봤는데 부탁한 그대로는 아니었습니다. 그만큼 덜겠습니다." · `fail_line` "오늘은 광장에서 피를 못 봤군요." · `decline_line` "알겠습니다. 가면은 제가 도로 거두지요."

**`data/trials/r09d_close_legs.tres`** — A · 다리로 끝내기. 야경대장 오타비아 × 바르톨로(`res://data/opponents/opponent_01.tres`), 무대 `res://data/stages/alley.tres`, 그림 `res://assets/art/clients/ottavia.png`.
- 사연:
  - "야경대장 오타비아요. 바르톨로라는 사내가 밤마다 골목에서 순찰대원들에게 칼을 들이대오. 그 사내는 칼이 막히면 크게 휘둘러 온다 하오."
  - "다리를 베어 주시오. 순찰대원들이 코앞에서 보도록 붙은 채로 무너뜨려 베야 하오. 떨어져서 벤 피는 소문이 안 나오. 다른 데를 베면 그만큼 깎겠소."
- `success_line` "코앞에서 다리를 베었군. 골목이 조용해지겠소." · `partial_line` "다리는 벴소만 부탁한 그대로는 아니었소. 그만큼 깎겠소." · `fail_line` "오늘 밤도 골목이 시끄럽겠소." · `decline_line` "알겠소. 순찰을 늘리겠소."

**`data/trials/r09d_avoid_scold.tres`** — B · 첫 피. 도제 우두머리 산드로 × 아고스티노(`res://data/opponents/opponent_05.tres`), 무대 `res://data/stages/court.tres`, 그림 `res://assets/art/clients/sandro.png`.
- 사연:
  - "도제 우두머리 산드로입니다. 아고스티노 선생이 안뜰에서 우리 도제들을 붙잡고 또 훈계를 늘어놓습니다. 그 양반은 막기만 하고 받아치지 않으면 꾸짖듯 찔러 오지요."
  - "도제들 앞에서 그 꾸중을 또 보이면 기가 죽습니다. 막기만 잇지 말고 사이사이 스쳐서, 그 찌르기는 한 번도 부르지 말아 주십시오. 그러고 피 한 방울이면 됩니다."
- `success_line` "꾸중 한 번 없이 피를 봤군요. 도제들 어깨가 펴졌습니다." · `partial_line` "피는 봤는데 부탁한 그대로는 아니었습니다. 그만큼 덜겠습니다." · `fail_line` "오늘도 도제들은 고개를 숙이고 돌아갔습니다." · `decline_line` "알겠습니다. 훈계는 오늘도 듣지요."

**`data/trials/r09d_avoid_shove.tres`** — B · 첫 피(R9d-1 사용자 답 가). 신부 어머니 조반나 × 굴리엘모(`res://data/opponents/opponent_07.tres`), 무대 `res://data/stages/alley.tres`, 그림 `res://assets/art/clients/giovanna.png`.
- 사연:
  - "신부 어머니 조반나예요. 제빵사 굴리엘모가 혼례 행렬 앞을 막고 서서 시비를 건답니다. 그 사람은 붙어 서 있으면 셋째에 밀쳐 낸다지요."
  - "하객들 앞에서 신부 집 사람이 밀려나는 꼴은 못 봐요. 붙는 건 한두 번까지만, 그 밀치기는 한 번도 부르지 마세요. 그리고 피 한 방울로 끝내 주세요."
- `success_line` "밀치기 한 번 없이 피를 봤네요. 행렬이 무사히 지나갔어요." · `partial_line` "피는 봤는데 부탁한 그대로는 아니었어요. 그만큼 덜게요." · `fail_line` "오늘 행렬은 길을 돌아가야 했어요." · `decline_line` "알겠어요. 다른 칼잡이를 찾아보죠."

한마디가 모든 판에서 참인지(`commission.gd:38~41`): 해냄(> 80)은 감점 없이 끝낸 판(100)뿐이라 "코앞에서" · "꾸중 한 번 없이" · "밀치기 한 번 없이"가 참이다(A를 어기면 70, B를 한 번 어기면 75). 부분은 그 밖의 끝낸 판(머리 · 다른 곳 유효타 · 덧조건 어김 — 5058의 꼴), 0점은 유효타 없는 판(시간 끝 · 내 패배 — 첫 피 · 부위의 셈에서 덧조건만으로 0이 되려면 B를 네 번 불러야 하고 그 판도 "부탁한 그대로가 아님"이다)이다. 첫 문단의 귀띔 낱말은 "고쳐 쓰" · "막히면" · "꾸짖" · "붙"(T349 ④), 07은 "크게 휘두"를 쓰지 않는다(`habit_tests.gd:597`). 글이 T117(280자 · 문단 둘) · T349 ④ · T510 ⑤ · T537 ④에 걸리면 구현자가 같은 뜻으로 줄이고 보고한다(귀띔 낱말 · "코앞" · "부르지" · A 판의 "붙은 채로"는 남긴다 — 가르치는 손이 머묾임을 글이 말한다, 5132 ①). 산드로 판의 "안뜰에서"는 무대 `court.tres`(`stage_name` "안뜰")에 맞춘 것이다.

## 작업 0 (구현 전 — 메인)

1. 번호 자리: `docs/DECISIONS.md`에서 `^- 51(3\d|4\d)\.`가 0건, `tests/`에서 `T53[5-9]`가 0건(이 계획을 쓸 때 둘 다 0).
2. 새 이름이 나무에 없는지 Grep(`*.gd` · `*.tres` · `*.ps1` · `*.psd1`): `CloseFinishCondition` · `close_finish` · `r09d_` · `avoids_habit` · `avoidable` · `HELP_AVOID` · `close_avoid_tests` · `close-finish` · `CloseFinish`(이 계획을 쓸 때 0). `HABIT`은 맨 낱말로 찾지 않는다(`fourteenth_opponent_tests.gd`의 `HABIT_*` 상수가 있다 — 겹치지 않음).
3. 그림 · 이름 짝(T510 ②): "가면 공방 주인 피포"(`chains/carnival_*`) · "야경대장 오타비아"(`chains/veteran_2` · `_4`) · "도제 우두머리 산드로"(`chains/town_gown_*`) · "신부 어머니 조반나"(`chains/wedding_*`)의 모든 진짜 의뢰가 `pippo.png` · `ottavia.png` · `sandro.png` · `giovanna.png`를 쓰는지 Grep(쓸 때 `_1` · `_2` 파일에서 확인).
4. 마무리 여유의 셈(T535 ⑨): 내 공격 예비는 `core.attack_windup(direction, height)`(`duel_core.gd:276~282` — `weapon.windup_for(direction, height, distance)` + `part_effects.windup_extra(aim_part(…))`, 바닥 `PartEffectData.MIN_WINDUP`)이다(v2 계획을 쓸 때 읽음). `duel_core.gd`에서 `recover_time` · `step_time`을 Grep해 공격 뒤 회수가 `recover_time`이고 걸음이 `step_time` 동안 READY가 아닌지, 무너짐(`opponent_brain.gd:304` `state_end = now + data.stagger_time`)의 시작이 무너뜨린 공격의 판정 시각과 같은지 그 줄 둘레만 읽어 확인한다. 다르면 5132 ③의 손셈과 T535 ⑨의 식을 코드의 식으로 고쳐 구현자 지시문에 옮긴다(문턱 0.30 · `REACT` 0.25는 그대로). 고친 손셈에서 머묾의 상단 여유가 0.30 아래면 구현 전에 위험 R1로 멈춘다.
5. `score_script_tests.gd`의 `_row` 인자(마지막 `elapsed`의 기본값)와 T490 이름의 의뢰 수 낱말("마흔하나")이 대본 줄의 의뢰 수인지 확인(넷 늘면 "마흔다섯").
6. 봇: `run_duel_stats.ps1`의 `-Finisher low`가 다리 마무리(`duel_stats.gd` 11행)이고, `verify.ps1`의 걸음 표(128행 둘레)와 R09b 걸음(`r09bthrow1` Grep)의 자리 · 거름 줄(501행 둘레)을 적어 구현자에게 넘긴다.
7. 연습 목록: 시험 열셋이면 1쪽 다섯(r08a 둘 · r08b 둘 · `r08c_after_bell`) · 2쪽 다섯(`r08c_before_feast` · r08d 셋 · `r09d_avoid_scold`) · 3쪽 셋(`r09d_avoid_shove` · `r09d_close_legs` · `r09d_close_mask`) + 진짜 의뢰 둘. `practice_screen_tests.gd`에서 쪽 수 · 쪽 글("n/m")을 굳혀 둔 줄이 없는지 Grep(`CommissionPage` · `/%d`).
8. (v2 — 끝남) R9d-1은 사용자가 가로 답했다(2026-12-11). 답을 `docs/DECISIONS.md`에 적는 것은 C3.

## 작업 목록

새 테스트 파일은 `tests/close_avoid_tests.gd` 하나(T535~T539). `tests/run_tests.gd`의 `TEST_FILES`(99행 `provoke_tests.gd` 다음 줄), `tests/impact.psd1`의 `TestChunks`(`provoke_tests`가 든 조각의 끝 — Grep)와 39행 `trials` 규칙의 `Tests`에 `'close_avoid_tests'`.

구현자 지시문에 옮길 것(C1 · C2 공통): Edit로만 고치고 다시 읽지 않는다, 로드한 자원을 고치지 않는다(테스트는 `.new()` 또는 `.duplicate(true)`), 새 이름이 나무에 없는지 Grep(작업 0 ②), 글의 빼기는 '-'(U+002D)이고 '−'(U+2212) · '→'를 쓰지 않는다, 이벤트 키는 `ev.get(...)`(결정 2211), 주석은 "왜"만 한 줄, 새 봇 칸은 `cfg.has(...)`로 막는다, `duel_core.gd` · `duel_hud.gd` · `opponent_view.gd`는 30KB 넘으니 고치지 않고 읽을 일이 있으면 Grep으로 그 함수만, 세션 폴더 밖(`C:\godot\bravi-r02b`)의 파일은 고칠 범위를 한 번 Read한 뒤 Edit.

### C1 — 밀착에서 끝내기(A)

| # | 대상 | 할 일 | 완료 확인 |
|---|---|---|---|
| 1-1 | 새 `scripts/commission/close_finish_condition.gd` | 5130 · 5131: 칸 하나, `finish_distance` · `missed` · `penalty` · `describe` · `explain` · `warning_now`. 머리 주석 두 줄(덧조건 — 판을 끝낸 유효타의 간격이 밀착이 아니면 한 번 깎는다(R09d 결정 5130) / 판을 끝낸 공격은 기록의 마지막 ATTACK이다 — 조건은 전이마다 묻는다) | T535 |
| 1-2 | 새 `data/trials/r09d_close_mask.tres` · `r09d_close_legs.tres` | "시험 의뢰의 글". `load_steps`는 ext · sub 자원 수에 맞춘다 | T510 · T537 ① · ④ · T490 새 줄 |
| 1-3 | `tests/score_script_tests.gd` | 대본 줄 넷(아래 "T490 새 줄"의 A), `ROW_COUNT` 105 → 109, `KIND_COUNT` 10 → 11, `_kind`에 `CloseFinishCondition` → `"CLOSE_FINISH"`(`ProvokeCondition` 줄 뒤 · `ForbidCondition` 줄 앞), 248행 꼴의 머리 주석 한 줄(5130 — "끝낸 유효타의 간격만 — 앞의 밀착 유효타는 구하지 않는다"), 이름의 수 낱말(작업 0 ⑤) | T490 |
| 1-4 | `tests/overlay_tests.gd` T525 | 덧조건 목록에 `CloseFinishCondition.new()` 하나, 기대 수 7 → 8 | T525 |
| 1-5 | 새 `tests/close_avoid_tests.gd`, `tests/run_tests.gd`, `tests/impact.psd1` | T535 · T537의 A 쪽(①과 ④의 A, ③의 A 수). 파일 머리에 `const DT := preload("res://scripts/duel/duel_types.gd")`, 기록 짓기는 `score_script_tests.gd`의 `_attack` · `_strike` · `_habit_tell` · `_dist` · `_record` 꼴을 옮긴다 | check.ps1의 표 검사 OK |
| 1-6 | `tests/duel_stats.gd`, `tests/duel_bots.gd`, `tests/run_duel_stats.ps1` | 5141: ① `duel_stats.gd` — 머리 주석 절에 `## 밀착 마무리(계획 R09d 결정 5141): --close-finish · --finish-react=<초> …` 한 줄, 인자 고리(`--provoke=` 읽는 자리 둘레)에 `--close-finish` · `--finish-react=`(float, 0 이하 · 숫자 아님은 `stat,…,모르는 값` 꼴로 알리고 0), `cfg`를 짓는 자리(`finish_gate`를 넣는 자리 — Grep) 뒤에 `if _close_finish: cfg["close_finish"] = true` · `if _finish_react > 0.0: cfg["finish_react"] = _finish_react`, 꼬리표는 `,provoke=`를 붙이는 자리와 같은 곳에 `",closefinish"` · `",finishreact=%.2f"` ② `duel_bots.gd` — 마무리를 거는 갈래(245~247행) 안에서 `if cfg.has("close_finish") and core.distance != DT.Distance.CLOSE: _pending_steps = [1]`을 `_pending_attack = cfg["finisher"]` 앞에. `cfg.has("finish_react")`이면 새 칸 `_ready_since`(**v2.1 · T2**: `can_attack`(READY 또는 GUARD — 140행)이 거짓이었다가 참이 된 첫 tick의 `core.time` — 걸음이 끝나도 새로 잡힘. 문 시각은 max(`_ready_since`, STAGGER_START를 본 `core.time` — 새 칸 `_stagger_at`))를 적고, 아래 식의 `_ready_since`는 이 문 시각으로 읽는다. 무너뜨린 뒤의 `_pending_steps`(169~171행) · `_pending_attack`(마무리)을 `core.time < _ready_since + finish_react`인 동안 누르지 않는다. 받아치기 · 다른 걸음의 길은 0줄(무너짐 밖에서는 지연을 걸지 않는다 — 판단은 "마무리를 건 뒤인가" 한 칸, 예: `_finishing`). 주석 한 줄 — "사람 반응 몫: 문마다(회수 뒤 · 걸음 뒤) 한 번 기다린다 — 선입력이 없어서(R09d 결정 5141, design D1)" ③ `run_duel_stats.ps1` — 인자 블록에 `[switch]$CloseFinish` · `[double]$FinishReact = 0`, 128행 뒤 `if ($CloseFinish) { $userArgs += " --close-finish" }` · `if ($FinishReact -gt 0) { $userArgs += " --finish-react=$FinishReact" }`(소수점은 `[Globalization.CultureInfo]::InvariantCulture`로 — 기존 float 인자 줄의 꼴을 Grep해 따른다), 머리 주석 두 줄(영어 — `# -CloseFinish (plan R09d decision 5141): when the opponent staggers, step in to close before the finisher.` / `# -FinishReact <sec> (plan R09d decision 5141): human reaction per gate before the finisher and its step. Not given, lines are as before.`) | C1 확인 ①의 통계 층(새 인자 없는 줄이 바탕과 같음) |
| 1-7 | `tests/verify.ps1` | 5141: 걸음 → 스크립트 표(작업 0 ⑥)에 A 여섯(`r09dmask` · `r09dmaskclose` · `r09dmaskstep` · `r09dlegs` · `r09dlegsclose` · `r09dlegsstep`), 배열 여섯(`-Commission`은 `res://data/trials/r09d_close_mask.tres` · `r09d_close_legs.tres`, 공통 `'-Opening', '3', '-Nine', '-Runs', '60'`, `*close`는 `'-Route', 'close', '-FinishReact', '0.25'`, `*step`은 `'-CloseFinish', '-FinishReact', '0.25'`, 다리 셋은 `'-Finisher', 'low'`) 앞에 주석 `# Plan R09d decision 5141: close-finish trials - plain bot, the taught hand (stay close, -Route close) and stepping in on stagger (-CloseFinish), both with a 0.25 s human reaction per gate (run with -Bots ...; not in the -Stats list).`, 거름 줄 하나 `'^(stat|score|modscore|dist),'` | C1 확인 ② |

`scenes/`는 0줄, `scripts/`는 1-1의 새 파일 하나.

### C2 — 버릇 피하기(B) · 막는 법 칸 · 결투 화면

| # | 대상 | 할 일 | 완료 확인 |
|---|---|---|---|
| 2-1 | `scripts/commission/forbid_condition.gd` | 5134 · 5135: `Kind`에 `HABIT`(끝), `NAMES`에 줄, `_is_breach`에 `Kind.HABIT: return type == DuelRecord.TELL_START and bool(ev.get("is_habit", false))`, `warning_now`는 그대로(HABIT은 `match`에 없어 ""), `static func avoidable(habit: HabitData) -> bool`, `func avoids_habit() -> bool: return kind == Kind.HABIT`. 머리 주석 첫 줄 끝에 "버릇 피하기는 R09d 결정 5134" 한 구절 | T536 |
| 2-2 | `scripts/commission/commission_condition.gd`, `scripts/commission/commission.gd` | 5137: 가상 함수 `avoids_habit() -> bool`(기본 거짓, 주석 "덧조건만 쓴다. 버릇을 부르지 말라는 덧조건이면 참(연습 화면의 막는 법이 피하는 법을 싣게 — R09d 결정 5137)."), `Commission.avoids_habit()`(`forbids_retreat` 아래, 같은 꼴). 5143: 115행 주석 | T536 ⑥ |
| 2-3 | `scripts/commission/commission_select.gd` | 5137: `const HELP_AVOID`(`HELP_DIVE_HOLD` 아래), `help_text`의 넷째 인자 `avoid_habit := false`와 버릇 고리(624~631행)의 갈래 — `avoid_habit and ForbidCondition.avoidable(habit)`이면 긴 꼴 · 짧은 꼴을 5137의 글로, 아니면 지금 그대로. `_build_pattern_help`(659행)에 `var avoid := … .avoids_habit()`(no_retreat과 같은 꼴)을 두고 두 `help_text` 호출에 넘긴다. 한도 고리(632~652행)는 0줄 | T538 |
| 2-4 | 새 `data/trials/r09d_avoid_scold.tres` · `r09d_avoid_shove.tres` | "시험 의뢰의 글" | T510 · T537 · T490 |
| 2-5 | `tests/score_script_tests.gd` | 대본 줄 넷, `ROW_COUNT` 109 → 113, 이름의 수 낱말 | T490 |
| 2-6 | `tests/overlay_tests.gd` T525 | 덧조건 목록에 `kind = HABIT`인 금지 하나, 기대 수 8 → 9 | T525 |
| 2-7 | `tests/close_avoid_tests.gd` | T536 · T537 나머지 · T538 · T539 | — |
| 2-8 | `tests/verify.ps1` | B 걸음 셋(`r09dscold` · `r09dshove` · `r09dshoveclose`), 거름 `'^(stat|score|modscore|habit),'`, 주석 `# Plan R09d decision 5141: habit-avoid trials - plain bot; r09dshoveclose camps in close (-Route close).` | C2 확인 ② |
| 2-9 | (위험 R4가 서면만) `scripts/commission/commission_select.gd` | T538 ④가 10~14 가운데 버릇 줄이 빠지는 상대 · 단을 내면 메인이 고른다 — 기본안: 밀치기 줄이 없는 상대에도 버릇 줄이 들 때까지 빠지기 · 맞받음 줄을 짧은 꼴로 줄이는 고리(632~642행의 꼴)를 넓힌다. 그 상대의 막는 법 글이 바뀌므로 UI 바탕은 그 장만 다시 잡는다 | T538 ④ |

C2에서 `scripts/`는 2-1 · 2-2 · 2-3(과 2-9)뿐이다 — `scripts/duel/duel_scene.gd`는 0줄(5134 — 받아넘김 자리 글은 HABIT에 서지 않는다). 그 밖을 고쳐야 할 것처럼 보이면 고치지 말고 보고한다.

### C3 — 문서 (메인)

| # | 대상 | 할 일 |
|---|---|---|
| 3-1 | `docs/DECISIONS.md` | R9d-1의 답(사용자 2026-12-11 선택창 — 가 "그대로 넣고 해 본다", 07 · 05 둘 다 시험 의뢰, 판 R10에서 다시 묻는다), 5130~5143 한 줄씩(표의 "내용"을 줄여서, "메인이 대신 고름" 표시 — 5132의 머묾 · 5134의 최근 사건 줄만 포함), 봇 수 한 줄(머묾 · 붙음의 반응 몫 0.25 포함) |
| 3-2 | `docs/rules/commissions.md` 덧조건 단락(39~44행) | `ForbidCondition` 줄에 넷째 종류 **버릇 부름**(5134 · 5135 — 대상 규칙 · 피하는 손 5136), 새 줄 `CloseFinishCondition`(5130~5133 — 끝낸 유효타의 간격, 한 판에 한 번, 본 조건은 첫 피 · 부위만, 엉킴과의 맞물림 · 가르치는 손은 붙은 채 끝내기(5132 — 선입력이 없어 무너뜨린 뒤 붙는 손은 상단으로 못 끝낸다) 한 구절), 40행 ⑥ 뒤에 막는 법의 버릇 피하기(5137), 사연 말 규칙(5139), 시험 의뢰 넷. `docs/rules/duel.md`는 0줄 |
| 3-3 | `CLAUDE.md` 4장 덧조건 구절 · 9장 진행 중 ② | 4장: "금지 — 찌르기 · 멀리로 물러섬 · 맞음 · 버릇 부름, … · 시간 창 — 종 전 · 종 뒤에 끝내기 · 밀착에서 끝내기". 9장: "R09d 끝 · 다음은 R09e" |
| 3-4 | `docs/BACKLOG.md` | R07-1 닫음(5138), R09c-2 닫음(5143), 판 R10의 물음 R09d-1~7과 후보 R09d-8(아래), R08e-5는 열어 둠 |
| 3-5 | `docs/reports/R09d-modifiers.md`, `docs/PROGRESS.md` 끝, `docs/HANDOFF.md`(규칙 갈래 문단 — 다음은 R09e, 앞 문단은 `HANDOFF_HISTORY.md` 머리로) | 보고서에 T535 ⑨ · T536 ⑧의 INFO 줄, T538 ④의 버릇 줄 표, 봇 아홉의 `stat,` · `score,` · `modscore,` · `dist,` · `habit,` 줄과 5141의 기대 견줌, 5132 ③의 손셈과 T535 ⑨ INFO의 견줌, playtester 판정, "스토리 갈래에 알릴 파일". R09e가 같은 번호라 `/clear`는 청하지 않는다(11장 — 200k 이상이면 이 커밋 자리에서 끊는다) |

## 테스트 (T535~T539, `tests/close_avoid_tests.gd`)

메모리 객체: FB = `FirstBloodCondition.new()`, CF = `CloseFinishCondition.new()`(30), FH = `ForbidCondition.new()`에 `kind = Kind.HABIT`(25). 기록은 손으로 짓는다(G = 스침 ATTACK, A = 유효타 ATTACK — 간격을 안 주면 교전, A밀 = `distance` · `pressed_distance` 밀착, G밀 = 같은 키가 밀착인 스침, T = `is_habit` 참인 TELL_START, N = 거짓인 TELL_START, S = STRIKE, D = DISTANCE). "끝냄" = `ended` 참 · `end_reason` CONDITION.

- **T535 밀착에서 끝내기 셈**(C1): ① [G 몸통 5 · A밀 몸통 9] 끝냄 → `missed` 거짓 · `penalty` 0, `conditions=[FB]` · `modifiers=[CF]` 의뢰의 `evaluate` 100. 같은 기록의 마지막이 교전 A → 30 · 70, 멀리 A(`lunge` 참) → 30 ② 같은 기록이 끝나지 않음 · TIME_UP · PLAYER_DEFEATED → `finish_distance` −1 · `penalty` 0 ③ 마지막 ATTACK만: [A밀 몸통 · A 다리] 끝냄 → 어김, [A 몸통 · A밀 다리] → 어김 아님 ④ `distance` 키가 없는 마지막 ATTACK → 어김 아님(2211) ⑤ 글자까지(5131): `describe` "밀착에서 끝내기 · 밖이면 -30", `explain` ["밀착에서 끝냈다 — 감점 없음"] · ["교전에서 끝냈다 — -30"] · ["멀리에서 끝냈다 — -30"] · 끝나지 않음 [] ⑥ `warning_now(CENTER, ENGAGE)` · `(LEFT, FAR)` = "밀착 밖에서 끝내면 -30", `(CENTER, CLOSE)` = "" ⑦ 덮지 않은 것: `check_end` "" · `breach_note`(A) "" · `forbids_retreat()` 거짓 · `clock_mark(10.0)` "" · `live_meter` {} · `stagger_hint` "" ⑧ `miss_penalty` 50이면 50, 본 조건 0(유효타 없는 FB)이면 의뢰 0 ⑨ **마무리 여유**(5132 ③, 식은 작업 0 ④ — v2): 파일 머리 상수 `REACT := 0.25`(사람 반응 몫, 문 하나 — design D1). 상대 01~14 × 모든 단(`at_tier`)마다 그 상대 데이터로 코어를 지어(`core_tests.gd:1625~1650`의 꼴 — 로드한 자원은 읽기만) `distance`를 밀착으로 두고, 조준 아홉 칸의 `core.attack_windup(direction, height)`(부위별 `windup_extra` 포함)을 높이로 묶어 상단 셋의 최댓값 `W_hi` · 중단 · 하단 여섯의 최댓값 `W_lo`를 얻는다. 머묾 = `stagger_time − (recover_time + REACT + W)`, 붙음 = `stagger_time − (recover_time + REACT + step_time + REACT + W)`. `print("INFO T535 ⑨ %s %d단 머묾 상단 %.2f · 중하단 %.2f / 붙음 상단 %.2f · 중하단 %.2f초")`. 단언: 두 트리에서 A를 가진 의뢰의 상대는 **머묾 상단 ≥ 0.30 − 0.0001**(지금 01 · 11 — 1.5 − 0.3 − 0.25 − 0.42 = 0.53). 붙음은 단언하지 않는다(지금 상단 −0.02 · 중하단 0.14 — 다리 `legs_windup_extra` 0.05 포함). `REACT`를 0으로 바꾸는 줄은 두지 않는다.
- **T536 버릇 피하기 셈**(C2): ① `breaches`: [T] 1 · [N] 0 · `is_habit` 키 없는 TELL_START 0 · [A · S(BLOCKED)] 0 ② [T · S(BLOCKED) · T · S(PARRIED)] → `penalty` 50, `explain` ["버릇을 부름 2번 — -25 x 2"], 어김 없음 → ["버릇을 부르지 않았다 — 감점 없음"] ③ `describe` "버릇 피하기 · 한 번에 -25", `breach_note`(T) "버릇을 부름 — -25", `breach_note`(N) "" ④ HABIT의 `warning_now` — (CENTER, ENGAGE) · (CENTER, CLOSE) · (LEFT, FAR) 모두 "", `forbids_retreat()` 거짓 ⑤ `Kind.THRUST` · `RETREAT` · `TOUCHED` · `HABIT`의 값 0 · 1 · 2 · 3, 기존 셋의 `describe`가 "찌르기 금지 · 한 번에 -25" · "멀리로 물러서기 금지 · 한 번에 -25" · "맞기 금지 · 한 번에 -25" ⑥ `avoids_habit()`: FH 참, THRUST 금지 · CF · `CommissionCondition.new()` 거짓, `Commission.avoids_habit()` — 덧조건 [] 거짓 · [THRUST] 거짓 · [THRUST, FH] 참 ⑦ `ForbidCondition.avoidable`: `opponent_05` · `opponent_07`의 버릇 참, `01`(연속 막힘 · 식힘 없음) · `02`(스친 부위) · `04`(헛치게 함) 거짓, `HabitData.new()`(연속 막힘 · `reset_on_touched` 거짓) 거짓 · 참으로 바꾼 것 참(로드한 자원은 읽기만) ⑧ **물러서 헛치게 할 여유**(5136): `opponent_05`의 모든 단 · 뛰어들기 아닌 공격과 `variants`의 `tell_time − step_time` 최솟값 `print("INFO T536 ⑧ 아고스티노 물러섬 여유 최소 %.2f초 (%d단 %s) · 빈틈 확률 %.2f")`, 단언 ≥ 0.30 − 0.0001 ⑨ `conditions=[FB]` · `modifiers=[FH]`의 [T · S(BLOCKED) · A 몸통] 끝냄 → 75.
- **T537 덧조건 둘의 데이터**(A 쪽 C1, 나머지 C2 — `load_tree("res://data/trials")` · `load_tree("res://data/commissions")`): ① 5133(A) ② 5135(B) — 그리고 `res://data/opponents/opponent_01~14.tres` 가운데 버릇이 모두 `avoidable`인 상대가 정확히 {05, 07} ③ 시험 쪽: A 판 ≥ 2이고 본 조건이 첫 피 · 부위를 하나씩 이상 덮는다, B 판 상대의 트리거가 파일 머리 상수 `AVOID_TRIAL_TRIGGERS` = `[CLOSE_TELLS, BLOCKED_STREAK]`(R9d-1 답 가)를 덮는다 ④ 두 트리의 A · B 판 사연이 5139를 지킨다(둘째 문단은 `provoke_tests.gd` T520 ③과 같은 길로 가른다): A "코앞", B "부르지", 숫자 0~9 없음 — 실패 메시지에 파일 이름과 빠진 낱말 ⑤ `data/commissions`의 A · B 판 수 `print("INFO T537 ⑤ …")`, 단언 0(R09f가 표로 바꾼다).
- **T538 막는 법의 버릇 줄**(C2, 5137 · 5138): ① 모든 상대(`SelectScript.load_trials()`) × 모든 단: `help_text(op, attacks)` == `help_text(op, attacks, false, false)` ② 05 · 07의 모든 단: `(false, true)`에 "버릇 피하기 — "가 들고 그 버릇의 `description`이 없다. 01 · 02 · 04: `(false, true)` == `(false, false)` ③ 모든 상대 × 단 × 인자 `(F, F)` · `(T, F)` · `(F, T)`: `help_lines` ≤ `HELP_LINES` ④ R07-1: 모든 상대 × 단의 `(F, F)`에 `print("INFO T538 ④ %s %d단 버릇 줄 %s · %d줄")`, **10~14는 버릇 줄("버릇 — ")이 선다**를 단언, 05 · 07은 `(F, T)`에 "버릇 피하기 — "가 선다를 단언 ⑤ 진짜 화면(`practice_screen_tests.gd` T524 ④의 꼴 — 상대 · 의뢰를 파일 이름으로 찾음): 상대 07 · 의뢰 `r09d_avoid_shove`를 고르면 `PatternHelp`에 "버릇 피하기 — ", 이어서 `r08a_no_thrust`를 고르면 "버릇 피하기 — "가 없고 "버릇 — "가 있다.
- **T539 결투 화면의 덧조건 둘**(C2, `modifier_tests.gd` T512의 `_spawn` 꼴 — Grep `func _spawn`): r09d 시험 의뢰마다 ① HUD 조건 칸(`_condition_label`)의 줄 수가 보이는 줄 수를 넘지 않는다(`timed_tests.gd` T518 ⑤와 같은 길) ② A 판: 시작 간격(밀착 아님)에서 `DuelHud.modifier_warning(c, core, false)`에 "밀착 밖에서 끝내면 -30", B 판: "" ③ B 판: HUD `on_event`에 T 이벤트를 넣으면 최근 사건 글에 "금지 어김: 버릇을 부름 — -25", A 판: 교전 A 이벤트를 넣어도 "금지 어김"이 없다.

### T490 새 줄 (`tests/score_script_tests.gd`, 경로는 `TRIALS` 상수 — `ends`는 모두 참, `reason`은 `win`)

| 의뢰 | 대본 | 이벤트 | 손셈 | 띠 |
|---|---|---|---|---|
| r09d_close_mask | 해냄 | D 밀착 3 · G밀 몸통 5 · A밀 몸통 7 | 100 | 100 |
| r09d_close_mask | 교전 | G 몸통 5 · A 몸통 9 | 100 − 30 | 70 |
| r09d_close_legs | 해냄 | D 밀착 2 · G밀 몸통 4 · A밀 다리 6 | 100 | 100 |
| r09d_close_legs | 밀착 헛방 | D 밀착 3 · A밀 몸통 5 · D 교전(`by` "bind") 7 · A 다리 10 | 100 − 30(다른 곳 유효타) − 30(교전에서 끝냄) — 앞의 밀착 유효타는 구하지 않는다 | 40 |
| r09d_avoid_scold | 해냄 | S(BLOCKED) 3 · S(BLOCKED) 6 · G 몸통 8 · S(BLOCKED) 11 · S(PARRIED) 14 · A 몸통 18 | 100 | 100 |
| r09d_avoid_scold | 막기만 | S(BLOCKED) 3 · 6 · 9 · T 11 · S(BLOCKED) 12 · S(BLOCKED) 15 · 18 · 21 · T 23 · S(PARRIED) 24 · A 몸통 28 | 100 − 25 × 2 | 50 |
| r09d_avoid_shove | 해냄 | G 몸통 5 · A 몸통 9 | 100 | 100 |
| r09d_avoid_shove | 붙어 있음 | D 밀착 2 · T 8 · S(BLOCKED, `shove` 참) 9 · A 몸통 14 | 100 − 25 | 75 |

위 넷은 C1, 아래 넷은 C2. A의 "해냄" 두 줄은 가르치는 손(머묾 — 5132 ①)의 꼴이다(v2). 채점은 끝낸 자리만 보니 붙음의 꼴(G 교전 · D 밀착 · A밀)도 100이다 — T535 ①이 지킨다. 대본은 뇌를 흉내 내지 않는다 — 셈이 읽는 키만 싣는다(T490의 관례).

## 확인

믿는 바탕: 6a6f6a4(R09c 끝, 5129의 check OK). 모든 명령은 `C:\godot\bravi-r02b`에서 메인이 **전경으로**, `PARTIAL`이면 같은 명령을 다시.

**C1 뒤**
1. `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn r09d -Budget 450`
   - 고름: **Full**(까닭 — 새 `scripts/commission/close_finish_condition.gd`(`*_condition.gd`) · `tests/run_tests.gd` · `tests/impact.psd1` · `tests/duel_stats.gd` · `duel_bots.gd`). 여러 번 `PARTIAL`이 날 수 있다.
   - 기대 요약: `OK` — 테스트 조각 + 통계 층 OK(새 T535 · T537, T490(109줄 · 종류 11) · T525(8) · T510(시험 열하나) · T511 · T117 · T404 · T507~T534 그대로), 스모크 OK, 이벤트 골든 같음, 걷기 골든(42 · 100) SAME, 통계 층이 바탕과 같음(`--close-finish` · `--finish-react`를 안 준 줄), 찍기 같음, **UI는 `select` 한 장까지만 다를 수 있다**(쪽 표시). 다르면 새 하위 에이전트(`sonnet`)에게 "목록 다섯 줄이 모두 '시험 · '로 시작하는가 · 잘리거나 겹친 글이 없는가 · 쪽 표시가 서는가"로 판정을 받고 바탕을 다시 잡는다. T535 ⑨의 INFO 줄을 옮겨 둔다.
2. `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn r09d -Bots r09dmask,r09dmaskclose,r09dmaskstep,r09dlegs,r09dlegsclose,r09dlegsstep -Budget 450` → 여섯에 `stat,` · `score,` · `modscore,` 줄(`*close`는 `,route=close` · `,finishreact=0.25`와 `dist,` 줄, `*step`은 `,closefinish` · `,finishreact=0.25` 꼬리표). 5141의 A 기대와 견준다 — **머묾 둘(`*close`)의 감점 판이 6/60을 넘거나 판 길이가 30~180초 밖이면 위험 R1**(C2 앞에서 멈추고 보고). 붙음 둘은 적기만. T535 ⑨ INFO(5132 ③의 손셈)와 함께 보고서에 옮긴다.
3. `git diff --stat 6a6f6a4 -- data/commissions data/days data/tales data/story data/opponents scenes` 가 빈 줄, `-- scripts`가 `close_finish_condition.gd`(새) 하나.

**C2 뒤**
1. 같은 `check.ps1 -Turn r09d -Budget 450` → **Full**. 기대: `OK`, T536~T539 · T490(113줄 · 종류 11) · T525(9) · T510 · T511(시험 열셋) · T524 · T255 OK, 골든 · 통계 층 같음, UI `select` 한 장까지(2-9를 했으면 그 상대의 연습 화면 장도 — 같은 판정 길).
2. `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn r09d -Bots r09dscold,r09dshove,r09dshoveclose -Budget 450` → `modscore,`의 감점 판 수 · `habit,` 줄을 5141의 B 기대와 견준다(적기만).
3. `git diff --stat 6a6f6a4 -- data/commissions data/days data/tales data/story data/opponents scenes` 빈 줄, `-- scripts`가 `close_finish_condition.gd` · `forbid_condition.gd` · `commission_condition.gd` · `commission.gd` · `commission_select.gd`뿐.

**playtester**(새 표시가 든다 — C2 뒤 한 번. 차례는 메인이 `wait_turn.ps1 -Name r09d` 백그라운드로 먼저): 연습 화면.
- P1 의뢰 목록 2쪽 다섯째가 "시험 · 도제 우두머리 산드로 · 아고스티노", 3쪽 첫 셋이 조반나 · 오타비아 · 피포의 시험 줄이고 넷째에 시험 머리말이 없다. 네 카드의 사연 · 조건 글이 잘리지 않는다.
- P2 피포 × 로산나: 교전에서 조준 패널에 "밀착 밖에서 끝내면 -30"이 서고 W로 붙으면 사라진다. 코앞에 붙은 채 무너뜨려 끝내면(머묾) 결과에 "밀착에서 끝냈다 — 감점 없음", 교전에서 끝내면 "교전에서 끝냈다 — -30". 판정 줄 셋(예 / 아니오 + 한 줄): ① 머묾 — 무너뜨린 뒤 내 회수가 끝나고 상단으로 마무리할 시간이 남았는가 ② 붙음 — 교전에서 무너뜨린 뒤 W로 붙어 중 · 하단으로 끝낼 수 있었는가, 상단으로는(5132 ③ — 안 서는 것이 기대) ③ **회수 중 · 걸음 중에 미리 누른 W · 클릭이 먹지 않은 적이 있는가**(있으면 몇 번 중 몇 번 — R09d-8의 근거) ④ 밀착에 머무는 동안 상대 예비 동작을 읽고 막을 수 있었는가(못 막았으면 몇 번 — 라운드 2 design 권고, R1이 걸렸을 때 원인을 가른다).
- P3 산드로 × 아고스티노: 상대 줄에서 아고스티노를 고르고 이 의뢰를 고르면 막는 법에 "버릇 피하기 — 막기만 3번 …"이 선다. 쥐고 막기만 세 번 하면 넷째 예비 동작이 시작될 때 최근 사건 "금지 어김: 버릇을 부름 — -25"가 서고 **상대 그림 위(받아넘김 자리)에는 글이 서지 않는다**(5134 v2), 결과 "버릇을 부름 1번 — -25 x 1".
- P4 조반나 × 굴리엘모: 밀착에서 예비 동작 둘을 받은 뒤 교전으로 빠졌다가 다시 붙으면 첫 예비 동작이 밀치기이고 최근 사건 줄에 어김 글이 선다(쌓임).
- 덤 한 줄: 조준 덧말이 늘 서 있는 것이 거슬리는가 · 버릇 피하기의 어김 순간을 알아챘는가.
손맛 · 값은 묻지 않는다 — 판 R10. 창에서 못 닿은 줄은 R09d-6.

**계획 끝**: `-Full` 없음(R09e가 같은 번호 — 로드맵의 계획 번호가 바뀌는 커밋 앞에서 돈다).

## 스토리 갈래에 알릴 파일 (`C:\godot\bravi-096e2`, 가지 story-090 — 읽기만 했다. C3 3-5에서 HANDOFF 알림 줄로)

- **두 갈래가 함께 고치는 것**: `tests/score_script_tests.gd`(이 나무 `ROW_COUNT` 105 → 113 · `KIND_COUNT` 11, 스토리 나무는 82 · 10 — 합칠 때 둘을 더한다), `tests/run_tests.gd`(두 갈래 모두 99행 `provoke_tests.gd` 뒤에 줄을 더한다 — 스토리는 `shop_tests` · `apprentice_tests`), `tests/impact.psd1`(`TestChunks` · 규칙).
- 이 갈래만 고치는 공용 파일: 새 `scripts/commission/close_finish_condition.gd`, `forbid_condition.gd`(`Kind` 끝에 `HABIT` — 기존 `kind` 값 그대로), `commission_condition.gd` · `commission.gd`(`avoids_habit` · 115행 주석), `commission_select.gd`(`help_text` 넷째 인자 — 스토리 나무에는 R08e의 셋째 인자도 아직 없다), `tests/overlay_tests.gd`(T525), `tests/verify.ps1` · `duel_stats.gd` · `duel_bots.gd` · `run_duel_stats.ps1`(`-CloseFinish` — 안 주면 줄 그대로), 새 `tests/close_avoid_tests.gd`.
- 새 `data/trials/r09d_*.tres` 넷 — 연습 목록 맨 앞 시험 줄이 아홉에서 열셋, 진짜 의뢰의 `CommissionPick` 번호가 넷 더 밀린다(스토리 테스트가 번호 · "몇 쪽 몇째"로 고르면 걸린다).
- 규칙: `docs/rules/commissions.md` 덧조건 단락 · CLAUDE.md 4장 한 구절. 새 판이 A · B를 쓸 때 따를 것 — 본 조건은 첫 피 · 부위만(5133 · 5135), B는 05 · 07에게만(5135), 사연 말 규칙(5139).

## 판 R10에 넘길 것 (C3 3-4 — `docs/BACKLOG.md` R09d-N)

- R09d-1 **[판 R10의 물음] 밀착에서 끝내기의 손맛** — 첫 피 · 부위와 다른 손으로 느껴지는가, "코앞에 붙은 채 무너뜨려 끝내기"(머묾)가 사연으로 읽혔는가 / 엉킴과 겨루는 것이 즐거웠나 지쳤나, 무너뜨린 뒤 붙는 손을 해 보다 반응 싸움으로 느꼈는가(5132 ③), 다리 판에서 밀착 마무리가 빗나간 뒤가 거칠었는가.
- R09d-2 **[판 R10의 물음] A의 값과 표시** — 감점 30(한 번이면 70 — 전액 아래), 조준 덧말 "밀착 밖에서 끝내면 -30"이 교전 내내 서는 것(패널 한 줄 — R08a-2 ②와 같은 일), 무너짐 동안 귀띔이 없는 것(위험 R2).
- R09d-3 **[판 R10의 물음] 아고스티노의 버릇 피하기** — "막힘을 세며 스쳐 끊기"가 다른 손으로 느껴지는가, 모르는 손 봇의 감점 판 수(5141)와 견줘 이름뿐이었나.
- R09d-4 **[판 R10의 물음] 굴리엘모의 버릇 피하기**(R9d-1 사용자 답 가 — 해 보고 다시 묻기로 함) — **07 판이 이름뿐이었나**: 밀착에 갈 까닭이 있었나(붙지 않으면 모르는 손도 안 어긴다 — 머리 절), 모르는 손 봇 `r09dshove`의 감점 판 수와 견줘, "교전으로 빠져도 셈이 남는다"가 사연 · 막는 법으로 읽혔나. 이름뿐이면 R9d-1의 나(07을 시험에서 뺌)나 다(셈 고치기 — 따로 계획)로.
- R09d-5 **[판 R10의 물음] B의 값과 글** — 감점 25, 막는 법의 "버릇 피하기 — …" 두 글, 어김 글 "버릇을 부름 — -25"가 최근 사건 줄에만 서는 것(5134 v2 — 어김 순간을 알아챘나, 받아넘김 자리에 없어 아쉬웠나).
- R09d-6 **[확인] 창에서 못 본 것** — playtester가 P2~P4에 닿지 못한 줄. T535~T539 · T490이 글 · 셈을 지킨다.
- R09d-7 **[재기] 봇 수** — 5141의 아홉 걸음 수와 기대의 견줌, 5132 ③의 손셈(보고서에서 옮김).
- R09d-8 **[후보] 선입력** — 회수 · 걸음 중에 누른 W · 클릭을 맡아 두었다가 READY가 되면 쓰기(지금 `duel_core.gd:373`의 `step()`은 READY가 아니면 버림). 판정 고침이라 이 덧계획 밖. 들면 "무너뜨린 뒤 붙어 끝내기"의 문이 하나로 줄어 5132 ③을 다시 잰다. 근거는 P2 ③ · 판 R10 R09d-1.

## 위험

- **R1 가르치는 손(머묾)이 서지 않음**(v2) — 손셈(5132 ③)으로 붙음은 이미 가르치는 손에서 뺐다. 머묾은 T535 ⑨(상단 여유 ≥ 0.30, 반응 몫 포함)와 봇 `r09dmaskclose` · `r09dlegsclose`(반응 몫 0.25)가 본다. 감점 판 > 6/60이거나 판 길이가 30~180초 밖이면 원인(엉킴에 밀려난 사이 무너짐 · 밀착 피격으로 짐 · 마무리 조준의 예비)을 `stat,` · `dist,` · 로그로 가르고 **C2 앞에서 멈춰 사용자에게 묻는다** — 무너짐 시간 · 걸음 · 엉킴은 판정 값이라 이 덧계획에서 고치지 않는다. 선택지(추천 가): **가** A의 시험 의뢰를 중 · 하단 마무리로 묶는다(마스크 판을 "몸통으로 끝내기"의 부위 판으로 — 붙음 중하단 0.14~0.28, 머묾 0.6 남짓) / 나 A를 이 덧계획에서 빼고(시험 의뢰 둘 · T490 넷 · 봇 여섯을 뺌) B만 잇는다 — A는 선입력(R09d-8) 덧계획 뒤로 / 다 판정 덧계획(선입력 또는 `stagger_time`)을 먼저 세운다.
- **R2 무너짐 동안 알림 없음** — 무너짐 귀띔(`stagger_hint`)은 본 조건 자리만 읽혀 A의 "붙어라"는 조준 덧말뿐이다. 판 R10이 "몰랐다"면 되돌림 길은 한 덧계획: `opponent_view.gd`의 무너짐 귀띔 자리가 덧조건의 글도 읽게.
- **R3 아고스티노 B가 이름뿐** — 빈틈마다 받아치는 손은 셈이 끊겨 거의 안 부른다(5136). 모르는 손 봇 수(R09d-3)가 근거, 값은 옮기지 않는다.
- **R4 R07-1이 빠지는 버릇 줄을 찾음** — 10~14의 어느 단에서 버릇 줄이 한도로 빠지면 2-9(메인이 고름 — 기본안은 짧은 꼴 고리를 넓힘). 그 상대의 연습 화면 글이 바뀐다.
- **R5 연습 목록 세 쪽** — 시험이 열셋이라 1 · 2쪽이 모두 시험이다(R08c R6 · R08d R6의 물음과 함께 판 R10 — 연습 화면 코드 0줄).
- **R6 덧조건이 하나뿐** — 카드 3줄 한도로 A · B를 한 판에 못 얹는다(R9d-1의 표 아래). 스토리 · R09f가 둘을 함께 쓰려면 카드 조건 칸의 줄 수부터(R08e-5와 같은 갈래).

## 검토 대응

라운드 1(v1 → v2):
- **D1**(design) — (a) 손셈을 계획에서 먼저 함: 반응 몫 0.25 × 문 2를 넣으면 붙음의 상단 마무리 여유 −0.02초(중 · 하단 0.14~0.28 — 모두 문턱 0.30 아래) → 구현 전에 이미 (c)의 갈림이라 가르치는 손을 머묾(문 하나, 상단 0.53초)으로 바꿈(5132 ① ~ ③). T535 ⑨를 `REACT` 상수 · 높이별 INFO · 머묾 상단 단언으로(테스트). (b) `--finish-react` · `-FinishReact 0.25`를 머묾 · 붙음 봇에 줌, A 아는 손 기대를 머묾 봇으로 견줌(5141 · 1-6 · 1-7 · C1 확인 ②). (c) 5139 · 사연 둘의 "무너뜨린 뒤 한 걸음 붙어서" → "붙은 채로 무너뜨려", 머묾도 안 서면 C2 앞에서 묻는 선택지를 위험 R1에. (d) P2 ③. 선입력은 R09d-8 후보.
- **T1**(tech) — (나)를 메인이 고름: 받아넘김 자리 글은 HABIT에 서지 않는다(5134 · P3 · R09d-5 · 범위 밖 · C2 끝 줄 — `duel_scene.gd` 0줄).
- 권고 반영: T535 ⑨의 식을 `core.attack_windup` 꼴로(작업 0 ④ · T535 ⑨), 산드로 사연 "안뜰에서"(무대 `court.tres`). design의 R9d-1 의견(07 빼기)은 사용자 답 가로 반영하지 않음 — R09d-4에 "07 판이 이름뿐이었나"를 또렷이.
