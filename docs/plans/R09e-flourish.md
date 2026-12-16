# R09e — 관중 앞에서(본 조건 `FLOURISH`)

- 계획 번호: R09e (로드맵 `docs/plans/R09-second-bundle-roadmap.md`의 다섯째 덧계획 — 새 조건의 둘째, 3절 C행 · 158행)
- 버전: v1.1 (2026-12-12) — 고침: D1(design 라운드 1) — "사용자에게 물을 것" 표의 다 줄에 다일 때 달라지는 것(머리 스침 필수 · T542 바닥 0.30 · 루치아 판 상대 · R2 대비책)을 적음. **R9e-1의 답: 가**(사용자 2026-12-12 선택창 — 셋, 계획 본문 그대로)
- 개발 단계: 6단계 뒤 규칙 갈래(CLAUDE.md 9장 "진행 중 ②"). 단계를 넘지 않는다.
- 작업 나무: `C:\godot\bravi-r02b`, 가지 `R09e-flourish`(바탕 `R09d-modifiers` 787de23). 믿는 바탕은 R09d 끝의 `check.ps1` OK — V0를 따로 돌리지 않는다.

## 근거

- 사용자 답 5112(판 R9-0-1 가 — 새 조건 셋, C 관중 앞에서는 본 조건). 로드맵 3절 C행("새로 눌러 받아넘기고, 맞받음 · 런지 · 큰 공격 뒤 머리를 노린다 — 손의 꼴을 점수로 묻는 유일한 후보", 원칙 4: 박수를 받아넘김 하나에 몰지 않는다), E1(채점만 — 판정 · 뇌 · 새 이벤트 · 새 기록 키 0), E4(게이지 판 — 덧조건을 얹지 않는다, R08e-5 · 5070), W5(박수의 낱말은 기존 기록 키 서넛), 111행(막는 법 칸은 R09e가 안 건드림), 179행(새 소리 없음), 76~78행(진짜 판 갈음은 R09g 몫).
- 위임(로드맵 130행): 값(박수 수 · 감점) · 낱말의 시작 값 · 시험 의뢰의 의뢰인 · 상대 · 글 · 클래스 · 칸 이름은 메인이 대신 고른다. 손맛 · 값의 사람 판은 판 R10.
- 지금 코드에서 확인한 것(이 계획을 쓸 때 읽음)
  - **본보기** `ProvokeCondition`(`scripts/commission/provoke_condition.gd`): 상태 없는 `walk(record)` 하나가 셈 재료를 내고 `check_end` · `evaluate` · `explain` · `live_meter` · `stagger_hint`가 그 위에 선다. 끝냄 = 모자 밖 첫 유효타, 셈 `100 − 25 × 모자람`(바닥 0), 끝나지 않으면 0. 무너짐 귀띔 "치지 마라 — 버릇 n/N"이 일찍 끝내는 함정을 막는다. `HoldCondition.reach_time`이 통계 줄(`hold,`)의 꼴.
  - **기록 키**(`scripts/duel/duel_record.gd` 7~53행): 받아넘김 = `STRIKE`의 `result == StrikeResult.PARRIED`(새로 누른 막기가 타격 `parry_window` 0.18초 안 — `duel_core.gd:503~506`, 휩쓸기에는 패리가 없다). 런지 = `ATTACK`의 `lunge` 참(`duel_core.gd:716`). 머리 = `ATTACK`의 `part == Part.HEAD`. 맞받음 = `ATTACK`의 `meet == &"hit"`(맞받았을 때만 붙음 — `:723~726`). 무너진 상대에게 닿은 공격은 모두 `HIT`(`:693~694`) — 머리 스침(`GRAZE`)은 무너짐 밖에서만 난다.
  - **머리가 열리는 때**(`duel_core.gd:236~253` `head_open_at`): 01~14 모두 `guards_head` 참, 무너짐이면 늘, 회수에서는 부위별 반격이 `head_big_only`이면 **큰 공격(`root.is_big`) 뒤 회수 시작(`opponent_brain.gd:207~209` — 타격 시각)부터 `head_exposed_time` 0.9초 안**만(`data/part_effects.tres` — 06 · 13이 이것을 쓴다. 05 아고스티노는 `head_big_only` 거짓이라 패리 뒤에도). 막기를 쥔 채 공격을 누를 수 있다(`press_attack` — `duel_core.gd:327~330`). 레이피어 상단 찌르기 예비는 교전 0.40초(`thrust_windup` 0.2 × `high_multiplier` 2.0, `data/weapons/rapier.tres`), 머리 `head_windup_extra` 0.0 → **머리 스침 손셈**: 0.9 − 0.25(사람 반응 몫) − 0.40 = **0.25초**의 여유.
  - **런지**: 01~14 모두 `complacent_time` 20 · `complacent_limit` 기본 1(`opponent_*.tres`). 방심 게이지는 판 시작(또는 판정된 런지) 뒤 흐른 시각만의 함수다 — 내 공격이 되돌리지 않는다(`opponent_brain.gd:335~351`). 한 판에 닿는 런지는 하나.
  - **맞받음**은 09 멧돼지 · 13 마르치아의 길에만(`meet_after` — Grep: `opponent_09` · `opponent_13`만).
  - **큰 공격**: 01~14 모두 `is_big` 공격을 하나 이상 가진다(가방의 큰 베기 또는 버릇 반응 — `docs/rules/duel.md` 52행). 06 베아트리체는 가방의 큰 베기 무게 2(예비 1.1 · 회수 1.6초 — `opponent_06.tres:114~121`), 13 마르치아는 무게 1(`opponent_13.tres:115~122`)이라 큰 공격이 드물다. 두 상대의 큰 베기는 모두 **가운데**(`direction = 1`)라 막은 뒤 머리로 가는 조준은 세로로만 옮긴다.
  - **자세**: 01~14 `posture_max` 9 · `graze_head` 2 · `stagger_recover_posture` 4 · `stagger_time` 1.5.
  - **화면 자리**(모두 조건의 가상 함수만 읽는다 — `duel_scene.gd` · `duel_hud.gd` · `opponent_view.gd` 0줄): 게이지 `live_meter`(`duel_hud.gd:754~759`), 무너짐 귀띔 `stagger_hint`(`opponent_view.gd:588~591`), 받아넘김 자리 글 `attack_note`(`duel_scene.gd:472~473 · 526~532` — **내 `ATTACK`마다만** 부른다. `STRIKE`(받아넘김)에는 부르지 않는다). 게이지가 서는 판의 결투 화면 조건 글은 셋째 줄 안(`swap_tests.gd` T526 ④의 `COND_TEXT_LIMIT` 74 — 310px · 글꼴 16), 카드 조건 글은 `COND_LINES` 3(T510 ⑤).
  - **테스트 자리**: T490 `ROW_COUNT` 113 · `KIND_COUNT` 11 · 이름 "의뢰 마흔다섯"(`tests/score_script_tests.gd:18~24`, `_kind` `:440~463`, `_attack`의 기본 키 `lunge` 거짓 · `meet` 없음 `:395~399`). T510(`modifier_tests.gd:283~318` — 시험 의뢰 전부: 같은 이름 · 같은 그림의 진짜 의뢰, 버릇 귀띔(`habit_tests.gd:595` — 06 "챙" · 13 "되묻"), 사연 · 조건 글 줄 수, 플래그 · 평판 0). `_combo_key` 세 벌(`chain_tests.gd:455~476` · `chapter_tests.gd:575~597` · `sequel_tests.gd:218~239`)은 본 조건을 **스크립트 파일 이름**으로 가른다 — 새 클래스는 고칠 줄 없이 새 열쇠다.
  - **봇**: `duel_bots.gd`에 런지 손(`cfg["lunge"] = {height}` — 1~37행 머리 주석, 191~199행)이 이미 있으나 `duel_stats.gd` · `run_duel_stats.ps1`에 그 인자가 없다. 끌어내기의 `--provoke=on|<조준>`(`duel_stats.gd:204~207 · 404~439`)이 "본 조건 게이지(`_meter_full` `:702~707`)가 찰 때까지 끝내지 않음 · 받아치는 조준 갈음"을 이미 한다. 패리 손은 `-Guard read -Jitter <비율>`(`:395~402 · 458~460`), 받아치기는 기본 `-Delay 0.25`(타격 + 0.25초 — 사람의 늦은 손).
  - **시험 의뢰**: 지금 열셋(r08a 둘 · r08b 둘 · r08c 둘 · r08d 셋 · r09d 넷), 연습 목록 맨 앞에 파일 이름 차례 · 한 쪽 다섯. 본은 `data/trials/r08d_rival_dive.tres`(본 조건 하나 · 덧조건 없음의 꼴).

## 사용자에게 물을 것 (선택창 — 작업 0 ⑦에서 메인이 묻는다)

**R9e-1 박수의 낱말** — 로드맵 W5 · 130행: 낱말은 덧계획이 사용자 한 물음으로 굳힐 수 있고, 답 전의 시작 값은 메인이 고른다. 답이 없으면 **가로 시작하고 판 R10에서 다시 묻는다**(묶음을 멈추지 않는다).

> 물음: "관중 앞에서" 판에서 구경꾼이 박수를 치는 재주를 무엇으로 할까요? (박수 세 번을 받은 뒤 끝내야 전액, 같은 재주는 두 번까지만 박수)

| 선택지 | 쉬운 말 | 답에 따라 달라지는 것 |
|---|---|---|
| **가 (추천)** 셋 | 받아넘기기 · 큰 공격 뒤 머리 스치기 · 런지. 아무 둘이나 섞으면 박수 셋이 찬다 | 이 계획 그대로(5145) |
| 나 넷 | 가 + 맞받아 찌르기. 맞받기는 멧돼지 · 마르치아에게만 된다 | `Clap`에 `MEET`(끝), 셈의 첫 갈래 `meet == &"hit"`(5144), 조건 글 · 사연(마르치아 판 둘째 문단)에 "맞받"이 들고, T540 · T490에 맞받음 줄, 봇 `r09eguildwise`에 `-Meet mid -MeetJitter 0.25`. 조건 글이 셋째 줄을 넘으면 5146의 줄인 글로 |
| 다 둘 | 머리 스치기 · 런지만. 받아넘기기는 타이밍이 빡빡해(0.18초) 뺀다 | 런지는 판에 하나라 박수 셋 = 머리 둘 + 런지 하나 한 길뿐 — `per_kind`를 3으로 올리고(5144 데이터 규칙의 상한도), 패리 봇 둘(`*wise` · `*parry`)을 `-Lunge mid -Provoke bighead` 꼴로 바꾼다. 사연에서 "받아넘기" 말을 뺀다. **다를 고르면 머리 스치기가 반드시 필요해지고(못 하면 75점 위로 못 간다), 큰 공격이 드문 마르치아 판은 어려워진다**(D1 — "나머지 둘로 3이 찬다"는 근거가 사라진다). 그래서 다일 때는 T542 바닥을 0.20 → 0.30으로 올리고, 루치아 판의 상대를 큰 공격이 모든 단에서 잦은 상대로 바꾸며(작업 0 ⑨의 후보 꼴 — 의뢰인 · 귀띔 낱말을 함께), 위험 R2의 대비책은 "머리 스침을 빼고 둘로"가 아니라 "판 R10에서 다시 묻는다"다 |

추천의 까닭: 셋이면 어느 하나를 못 해도 나머지 둘로 채운다 — 패리를 못 하는 손은 런지 + 머리 둘, 머리를 못 노리는 손은 패리 둘 + 런지(원칙 4 — 반응이 빡빡한 재주 하나에 판이 몰리지 않는다). 맞받음은 두 상대에게만 서서 글이 대부분의 판에서 헛말이 된다.

## 목표와 범위

이번 작업으로 확인할 결과:

1. 새 본 조건 `FlourishCondition`(관중 앞에서)이 기록의 기존 키만 읽어 **박수**(받아넘김 · 머리 스침 · 런지, 같은 재주는 두 번까지)를 세고, 박수 셋을 받은 뒤의 유효타를 100점으로, 모자라면 하나에 25를 깎는다. 게이지 "박수 n/3" · 무너짐 귀띔 "치지 마라 — 박수 n/3" · 받아넘김 자리 글 "박수 — 머리 스침 n/3"이 조건의 가상 함수만으로 선다.
2. 시험 의뢰 둘(`data/trials/r09e_*.tres`)이 연습 목록에 서고(시험 열셋 → 열다섯), 대본 채점 줄(T490 — 박수 참 · 모자람 · 한 손만 되풀이)과 데이터 규칙(T541)이 지킨다.
3. 봇 걸음으로 "모르는 손은 박수를 거의 못 받는가 · 아는 손(받아넘김 + 런지 / 머리 + 런지)이 사람 반응 몫(받아치기 0.25초)을 두고 박수를 채우는가 · 판 길이가 30~180초(원칙 1)인가 · 한 손만 되풀이하면 75에 머무는가"를 재서 적는다(값은 옮기지 않는다 — 판 R10). 아는 손이 서지 않으면 C3 앞에서 멈춘다(위험 R1).
4. 기존 의뢰 · 상대 · 날 · 일정 `.tres`와 이벤트 골든 · 걷기 골든 · 통계 층(새 인자를 안 준 줄)이 **글자까지 같다**. UI 바탕은 연습 목록 `select` 한 장 밖이 같다.

범위 밖: 기존 의뢰를 관중 앞에서로 바꾸기(R09g — `town_gown_3` · `relic_3` · `dojo_2`), 덧조건 얹기(E4), 막는 법 칸(로드맵 111행), 받아넘김의 박수 글(받아넘김 자리 · 최근 사건 — `duel_scene.gd`가 `STRIKE`에 조건 글을 부르지 않는다, 위험 R5), 박수 소리(179행), 판정 값(`duel_rules` · 무기 · 상대 데이터 · `duel_core.gd`), 맞받음(R9e-1 나일 때만 든다).

## 설계 결정 (임시 — R9e-1 밖은 모두 위임 안, "메인이 대신 고름". 번호는 작업 0이 다시 본다)

| 결정 | 내용 | 까닭 | 되돌리기 |
|---|---|---|---|
| 5144 | **`FlourishCondition`**(새 `scripts/commission/flourish_condition.gd`, `class_name FlourishCondition extends CommissionCondition`, 본 조건). 칸 `@export var claps_needed := 3` · `per_kind := 2` · `short_penalty := 25`. `enum Clap { PARRY, HEAD, LUNGE }`, `const CLAP_NAMES := ["받아넘김", "머리 스침", "런지"]`. **`walk(record) -> Dictionary`**(상태 없음 — 끝난 뒤의 이벤트는 걷지 않는다): 이벤트마다 ① `STRIKE`이고 `int(ev.get("result", -1)) == PARRIED` → PARRY ② `ATTACK`이고 결과 `HIT` · `part` ≥ 0 · `part != HAT` → 끝냄(`finished` · `finish_part_hit`, 박수 아님) ③ `ATTACK`이고 결과 `GRAZE`: `bool(ev.get("lunge", false))`이면 LUNGE, 아니면 `part == HEAD`이면 HEAD(한 이벤트는 박수 하나 — 런지로 머리를 스쳐도 런지). 박수를 셀 때 그 재주의 수가 `per_kind` 아래면 `kinds[k] += 1` · `claps += 1`, 아니면 `over += 1`. `claps`가 `claps_needed`에 처음 닿은 이벤트의 `t`를 `reach_t`(없으면 −1.0). 마지막 `ATTACK`이 박수 재주였으면 `last_kind`(아니면 −1) · `last_counted`. 돌려주는 것 `{claps, kinds: [p, h, l], over, finished, finish_part_hit, reach_t, last_kind, last_counted}`. **셈**: 끝나지 않으면 0, 끝나면 `maxi(100 − short_penalty × maxi(claps_needed − claps, 0), 0)` — 박수 3 · 2 · 1 · 0이 100 · 75 · 50 · 25. `reach_time(record) -> float`는 `walk`의 `reach_t`(통계 줄 — `HoldCondition.reach_time`의 꼴) | 로드맵 E1 — 키는 다 있다(PARRIED · `lunge` · `part`). 끌어내기(5035)와 같은 뼈대라 화면 · 결과 줄이 같은 자리에 선다. 모자 유효타 무시도 끌어내기와 같다. 박수가 하나도 없어도 이기면 25 — "졌다"와 "구경거리가 못 됐다"를 가른다(원칙 2). 되풀이는 깎지 않고 세지 않기만 한다(박수가 안 날 뿐 — 벌이 아니라 구경꾼의 싫증) | 쉬움 — 새 파일 하나 |
| 5145 | **박수의 낱말 셋**(R9e-1 시작 값 가): 받아넘김 · 머리 스침 · 런지, 같은 재주 두 번까지. 맞받음은 넣지 않는다(R9e-1 나에서만) | 원칙 4: 받아넘김은 창이 0.18초라 박수를 거기 몰면 타이밍 싸움이 된다 — 상한 2가 셋째 박수를 다른 재주에서 오게 한다. 머리 스침은 큰 공격의 예비 동작을 읽고 올려 막은 뒤 머리(여유 0.25초 — 근거 손셈, T542), 런지는 방심을 기다리는 관찰의 손(판에 하나). 어느 하나를 못 해도 나머지 둘로 3이 찬다. W5(서넛) 안이고, 맞받음은 두 상대에게만 서 글이 헛말이 된다 | 쉬움 — enum 한 값 · 글 |
| 5146 | **글 · 화면**(빼기는 '-' U+002D): `describe` "관중 앞에서 — 박수 %d번 뒤 유효타. 박수는 받아넘김 · 머리 스침 · 런지, 같은 재주는 %d번까지. 모자라면 하나에 -%d." (T540 ⑦이 310px · 글꼴 16에서 74 넘으면 구현자가 "모자라면 -%d씩."으로 줄이고 보고). `check_end` — 끝났으면 박수가 찼을 때 "박수 속에 %s에 유효타", 아니면 "%s에 유효타 — 박수 %d/%d", 안 끝났으면 "". `explain` — 안 끝났으면 ["유효타를 넣지 못했다 — 0점"], 끝났으면 "%s에 유효타 — 100점에서 시작", 찼으면 "박수 %d번 — 감점 없음" / 아니면 "박수 %d/%d번 — -%d x %d", 받은 박수가 있으면 "받은 박수: 받아넘김 2 · 머리 스침 1"(0인 재주는 뺌, 차례는 enum), `over` > 0이면 "같은 재주 되풀이 %d번 — 박수 없음". `live_meter` — `{"label": "박수", "value": 100 × min(claps, N) / max(N, 1), "pending": 0, "text": "박수 %d/%d"}`(min). `stagger_hint` — 끝났거나 찼으면 "", 아니면 "치지 마라 — 박수 %d/%d". `attack_note` — 끝났으면 "", `last_kind` < 0이면 "", 셌으면 "박수 — %s %d/%d"(이 박수로 `claps`가 N을 넘었으면 "박수 — %s"), 안 셌으면 "같은 재주 — 박수 없음". 덮지 않는 것: `opening_hint` · `end_moment` · `spares_injury_duel` · 덧조건 함수 모두 | 끌어내기(5036)의 글 꼴. 무너짐 귀띔이 "일찍 끝내는 함정"을 막는다. 받아넘김 자리 글은 **내 공격 뒤**(상대가 회수 · 무너짐)에만 서 예비 동작 읽기를 가리지 않는다(R09d 5134의 까닭과 같은 쪽). 받아넘김의 박수는 `STRIKE`라 글 자리가 없어 게이지 숫자만 오른다(위험 R5) | 쉬움 — 글 |
| 5147 | **데이터 규칙**(T541, `data/trials` · `data/commissions` 두 트리): `FlourishCondition`은 `conditions`에만(덧조건 칸에 들면 실패) · 한 의뢰에 하나 · 그 의뢰의 `modifiers`는 비어 있다(E4) · `1 ≤ claps_needed ≤ 2 × per_kind`(두 재주로 채울 수 있다 — 런지 없이도) · `per_kind ≥ 1` · `short_penalty > 0` · `short_penalty × claps_needed < 100`(박수 0으로 이긴 판이 0점 = 못 해냄과 갈린다). 상대는 `complacent_time > 0`이고 모든 단(`at_tier`)에서 `is_big` 공격(가방 또는 버릇 반응)을 하나 이상 가진다(머리 스침 · 런지가 서는 상대) | 5070 · R08e-5 · E4의 줄을 규칙으로 잠근다. 박수 셋을 못 채울 상대를 막는다 | 쉬움 |
| 5148 | **사연 말 규칙**(T541 ④, 두 트리 — R09g가 따른다): 둘째 문단에 "구경", "박수", 재주 셋의 말("받아넘기" · "머리" · "뛰어들")과 수의 우리말("박수를 세 번" — `claps_needed`, "두 번까지" — `per_kind`)이 들고, 사연에 숫자(0~9)가 없다. 버릇 귀띔은 첫 문단 그대로(T349 ④ — 06 "챙" · 13 "되묻") | 5139 · 5040의 꼴. 무엇이 박수를 부르는지를 글이 먼저 알린다 — 조건 글만으로는 "머리 스침"이 큰 공격 뒤라는 것을 모른다 | 쉬움 |
| 5149 | **시험 의뢰 둘**(아래 "시험 의뢰의 글"): `r09e_crowd_ball`(무용 교사 오르솔라 × 베아트리체 06, 안뜰) · `r09e_crowd_guild`(견직 길드 도제 루치아 × 마르치아 13, 광장) | 두 상대가 서로 다른 섞음을 권한다 — 06은 큰 베기 무게 2라 머리 스침이 자주 열리고, 13은 큰 공격이 드물고 패턴이 많아 받아넘김 + 런지 쪽. 의뢰인은 그 상대와 이미 얽힌 진짜 의뢰의 사람(`chains/dojo_2` · `masterpiece_*`). R09g의 갈음 판(`dojo_2`)과 의뢰인이 겹치나 글 · 무대가 다르다(R09d의 피포 × 로산나와 같은 꼴) | 쉬움 — 데이터만 |
| 5150 | **봇**(시험 도구만, 둘 다 안 주면 한 줄도 다르지 않다 — `cfg.has` · 빈 값): ① `--lunge=mid` 또는 `high`(`run_duel_stats.ps1 -Lunge`, 꼬리표 `,lunge=mid`) → `cfg["lunge"] = {"height": …}`(`duel_bots.gd`의 이미 있는 런지 손 — 0줄) ② `--provoke=bighead` — 끌어내기 조준 목록에 값 하나: 게이지가 찰 때까지 받아치는 조준을 "`core.head_open_at(core.time)`이 참이면 가운데 상단, 아니면 받아치지 않음(null)"으로(찬 뒤에는 `-Counter` 그대로, 끝냄 막기는 `--provoke`의 것 그대로) ③ 새 줄 `flourish,` — 본 조건에 `FlourishCondition`이 있을 때만(`hold,` 줄의 꼴): "판 %d · 박수를 채운 판 %d · 채운 시각 평균 %.1f초 · 판당 박수 받아넘김 %.2f · 머리 스침 %.2f · 런지 %.2f · 되풀이 %.2f". **걸음 여덟**(`-Bots`로만, 모두 `-Commission <시험> -Opening 3 -Nine -Runs 60`, 받아치기는 기본 `-Delay 0.25`): 의뢰마다 `*`(모르는 손 — 쥐고 막기 · 중단 받아치기) · `*wise`(+ `-Guard read -Jitter 0.15 -Lunge mid -Provoke on` — 받아넘김 + 런지) · `*head`(+ `-Lunge mid -Provoke bighead` — 패리 없이 머리 + 런지) · `*parry`(+ `-Guard read -Jitter 0.15` — 한 손만). 이름 `r09eball` · `r09eballwise` · `r09eballhead` · `r09eballparry` · `r09eguild` · `r09eguildwise` · `r09eguildhead` · `r09eguildparry`. **기대(재서 적기만)**: 모르는 손 100점 ≤ 6/60(박수 재주를 안 쓴다 — 거의 25점), **아는 손 `*wise` 100점 ≥ 30/60 · `stat,` 평균 판 길이 30~180초 — 밖이면 위험 R1**(C3 앞에서 멈춤), `*head` 100점 판 수는 적기만(13은 큰 공격이 드물어 낮을 수 있다 — 위험 R2), `*parry` 100점 0/60 · 대부분 75(박수 2 — 0이 아니면 셈을 의심) | 모르는 손 바탕 · 아는 손 둘 · 한 손만이 대본 줄 셋의 봇 짝이다. 받아치기 지연 0.25(기본)가 머리 스침의 사람 반응 몫이다. 패리 봇의 흔들림 0.15는 기다린 시간의 비율이라 박자 싸움을 사람보다 쉽게 보지 않으려는 값 — 판 R10이 사람 손으로 다시 본다 | 쉬움 — 시험 도구만 |
| 5151 | **테스트만 고치는 것**: T490 새 줄 여섯 · `ROW_COUNT` 113 → 119 · `KIND_COUNT` 11 → 12(`FlourishCondition` → "FLOURISH") · 이름 "의뢰 마흔다섯" → "의뢰 마흔일곱" · 이름의 괄호에 "· 박수". `_combo_key` 세 벌은 **0줄** — 본 조건의 열쇠가 스크립트 파일 이름이라 새 클래스는 저절로 새 열쇠이고, 칸(박수 수)으로 가를 판은 같은 손이라 한 열쇠가 맞다(T404의 뜻). T541 ⑥이 그것을 단언한다. T525 · T510 · T511 · T524 · T523은 0줄 | R08d 5046 · R09d 5142와 같은 꼴 | 쉬움 |
| 5152 | **머리 스침 여유의 바닥**(T542): 머리 여유 = `head_exposed_time` − (`REACT` 0.25 + `core.attack_windup(CENTER, HIGH)` 교전). 시험 의뢰의 상대 × 모든 단 INFO, **단언 ≥ 0.20**(지금 06 · 13 모두 0.25). `head_big_only` 거짓인 상대는 "패리 뒤에도 열림"으로 INFO만 | R09d의 0.30(가르치는 손 하나가 반드시 서야 했다)보다 낮은 까닭: 머리 스침은 셋 가운데 하나이고 다른 둘로 3이 찬다(5145 · 5147). 0.20 아래면 반응 싸움 — 멈춘다(위험 R2) | 쉬움 |

### 메인이 대신 고름 (위 표의 모든 줄 — R9e-1에 답이 오면 5145만 답으로)

로드맵 130행의 위임 그대로다. 값(3 · 2 · 25)과 낱말의 손맛은 판 R10이 묻는다("판 R10에 넘길 것"). C3 3-1에 "메인이 대신 고름"으로 적는다.

## 시험 의뢰의 글 (5148 · 5149 — 구현자는 이 글을 그대로 쓰고, 글자 수 · 문단 · 귀띔 · 말 규칙은 T510 · T541이 본다)

공통: 본은 `data/trials/r08d_rival_dive.tres`(본 조건 하나 · 덧조건 칸 없음 — `modifiers` 줄을 적지 않는다). `FlourishCondition`은 기본값(칸을 적지 않음), `reputation_effect = {"accept": 0, "success": 0, "fail": 0}`, `haggle_min_stars = 3`, 플래그 칸 0, `opponent_wears_hat` 거짓, 자세 칸 0 · 0(상대 데이터 그대로 — 자세 9에 박수 재주가 깎는 것은 머리 2 · 2 · 런지 1이라 박수 셋 전에 무너지지 않는다), 보수 45 · 팁 25, 흥정 글 없음. `load_steps`는 ext · sub 자원 수에 맞춘다. 사연에 숫자(0~9)를 쓰지 않는다.

**`data/trials/r09e_crowd_ball.tres`** — 무용 교사 오르솔라 × 베아트리체(`res://data/opponents/opponent_06.tres`), 무대 `res://data/stages/court.tres`(안뜰), 그림 `res://assets/art/clients/orsola.png`.
- 사연(두 문단, 줄바꿈 하나):
  - "무용 교사 오르솔라예요. 무도회 안뜰에서 모자 가게 베아트리체와 대리 결투가 서요. 그 여자는 소매를 두 번 스치면 챙 베기로 위를 두 번 베요."
  - "구경꾼이 안뜰을 빙 둘러설 거예요. 칼을 받아넘기거나, 큰 칼질 뒤에 머리를 스치거나, 멀리서 뛰어들어 찌르면 박수가 나와요. 같은 재주는 두 번까지만 쳐 줘요. 박수를 세 번 받은 뒤에 끝내 주세요."
- `success_line` "박수 소리가 안뜰을 메웠어요. 다음 무도회는 제 차지예요." · `partial_line` "이기긴 했는데 박수가 모자랐어요. 그만큼 덜게요." · `fail_line` "오늘 안뜰은 조용히 끝났어요." · `decline_line` "알겠어요. 무도회는 다음에 열죠."

**`data/trials/r09e_crowd_guild.tres`** — 견직 길드 도제 루치아 × 마르치아(`res://data/opponents/opponent_13.tres`), 무대 `res://data/stages/piazza.tres`(광장), 그림 `res://assets/art/clients/lucia.png`.
- 사연:
  - "견직 길드 도제 루치아예요. 시험관 마르치아가 광장에서 공개 문답을 연대요. 그 시험관은 허리를 두 번 스치면 같은 자리로 되묻는대요."
  - "길드 사람들이 다 구경하러 나와요. 받아넘기는 솜씨, 큰 칼질 뒤에 머리를 스치는 칼, 멀리서 뛰어드는 찌르기에 박수를 쳐요. 같은 재주는 두 번까지만요. 박수를 세 번 받고 나서 끝내 주세요."
- `success_line` "광장이 박수로 떠나갔어요. 이제 명부가 저를 모른 척 못 해요." · `partial_line` "이기긴 했는데 박수가 모자랐어요. 그만큼 덜게요." · `fail_line` "오늘 광장은 조용히 흩어졌어요." · `decline_line` "알겠어요. 문답은 다음에 받죠."

한마디가 모든 판에서 참인지(`commission.gd:33~43`): 해냄(> 80)은 박수를 채우고 끝낸 판(100)뿐이고, 부분(25~75)은 끝냈으나 박수가 모자란 판 — "이기긴 했는데 박수가 모자랐어요"가 참이다. 0점은 유효타 없이 끝난 판(시간 끝 · 내 패배)뿐이다(5147 — 박수 0으로 이겨도 25). 첫 문단의 귀띔 낱말은 "챙" · "되묻"(T349 ④). 글이 T117(280자 · 문단 둘) · T510 ⑤(카드 사연 줄 수) · T541 ④에 걸리면 구현자가 같은 뜻으로 줄이고 보고한다(귀띔 낱말 · "구경" · "박수" · "받아넘기" · "머리" · "뛰어들" · "두 번까지" · "세 번"은 남긴다). R9e-1이 나면 마르치아 판 둘째 문단의 재주 목록에 "맞받아 찌르는 칼"을 더하고, 다면 두 판에서 "받아넘기" 구절을 빼고 "두 번까지"를 "세 번까지"로.

## 작업 0 (구현 전 — 메인)

1. 번호 자리: `docs/DECISIONS.md`에서 `^- 51(4[4-9]|5\d)\.`가 0건, `tests/`에서 `T54\d`가 0건(이 계획을 쓸 때 둘 다 0).
2. 새 이름이 나무에 없는지 Grep(`*.gd` · `*.tres` · `*.ps1` · `*.psd1`): `FlourishCondition` · `flourish` · `r09e_` · `bighead` · `--lunge` · `$Lunge` · `Clap`(맨 낱말 — enum 이름)(이 계획을 쓸 때 앞의 여섯은 0).
3. 그림 · 이름 짝(T510 ②): "무용 교사 오르솔라"(`chains/dojo_2` 외 — Grep `client_name = "무용 교사 오르솔라"`)와 "견직 길드 도제 루치아"(`chains/masterpiece_*`)의 모든 진짜 의뢰가 `orsola.png` · `lucia.png`를 쓰는지(이 계획을 쓸 때 이름 Grep 12파일 = 그림 Grep 12파일 — 같은 집합).
4. 머리 스침 손셈(5152): 근거의 셈(0.9 − 0.25 − 0.40 = 0.25)을 `core.attack_windup(DT.Direction.CENTER, DT.Height.HIGH)`(교전)이 0.40을 내는지로 확인할 길만 구현자에게 넘긴다 — 코드는 이 계획을 쓸 때 읽었다(`head_open_at` · `press_attack` · `opponent_brain.gd:207~209`).
5. `score_script_tests.gd` 이름의 의뢰 수 낱말("마흔다섯")이 대본 줄의 의뢰 수인지 확인(둘 늘면 "마흔일곱").
6. 봇: `verify.ps1`의 걸음 → 스크립트 표(128행)와 R09d 걸음의 자리(444~454행) · 거름 줄(512~514행)을 구현자에게 넘긴다. `duel_stats.gd`의 `_tally_hold` · `_print_hold`를 부르는 자리를 Grep해 함께 넘긴다.
7. **R9e-1을 선택창으로 묻는다**("사용자에게 물을 것"의 물음 · 선택지 그대로). 답이 가가 아니면 그 줄의 "달라지는 것"을 구현자 지시문에 옮기고, 답이 없으면 가로 간다(5145 — 판 R10에서 다시 묻는다). 답은 C3 3-1이 `docs/DECISIONS.md`에 적는다.
8. 연습 목록: 시험 열다섯이면 1쪽 다섯(r08a 둘 · r08b 둘 · `r08c_after_bell`) · 2쪽 다섯(`r08c_before_feast` · r08d 셋 · `r09d_avoid_scold`) · 3쪽 다섯(`r09d_avoid_shove` · `r09d_close_legs` · `r09d_close_mask` · `r09e_crowd_ball` · `r09e_crowd_guild`) — 진짜 의뢰는 4쪽부터.
9. 상대 규칙(5147 · T541 ②)을 미리 본다: `opponent_06.tres` · `opponent_13.tres`의 1단 `attacks`와 `tiers`의 모든 목록에 `is_big` 공격(같은 sub_resource를 가리키는지)이 드는지 Grep. (이 계획을 쓸 때 13은 `attack_big_cut` 참조 다섯 = 1단 + 단 넷으로 확인, 06은 Grep 수가 sub_resource 머리와 섞여 다시 센다.) 어느 단에 없으면 그 시험 의뢰의 상대를 큰 공격이 모든 단에 있는 상대로 바꾼다(메인이 고름 — 후보 02 브루노 · 07 굴리엘모 · 08 코르넬리아, 의뢰인 · 귀띔 낱말을 함께).

## 작업 목록

새 테스트 파일은 `tests/flourish_tests.gd` 하나(T540~T543). `tests/run_tests.gd`의 `TEST_FILES`(`close_avoid_tests.gd` 다음 줄), `tests/impact.psd1`의 `TestChunks`(`close_avoid_tests`가 든 조각의 끝 — Grep)와 `trials` 규칙의 `Tests`에 `'flourish_tests'`.

구현자 지시문에 옮길 것(C1 · C2 공통): Edit로만 고치고 다시 읽지 않는다, 로드한 자원을 고치지 않는다(테스트는 `.new()` 또는 `.duplicate(true)`), 새 이름이 나무에 없는지 Grep(작업 0 ②), 글의 빼기는 '-'(U+002D)이고 '−'(U+2212) · '→'를 쓰지 않는다, 이벤트 키는 `ev.get(...)`(결정 2211), 주석은 "왜"만 한 줄, 새 봇 칸은 `cfg.has(...)` · 빈 값으로 막는다, `duel_core.gd` · `duel_hud.gd` · `opponent_view.gd`는 30KB 넘으니 고치지 않고 읽을 일이 있으면 Grep으로 그 함수만, 세션 폴더 밖(`C:\godot\bravi-r02b`)의 파일은 고칠 범위를 한 번 Read한 뒤 Edit. 작업 0 ⑦의 R9e-1 답(가가 아니면 그 줄).

**v1.1 덧붙임(라운드 1의 비차단 제안 — 메인이 대신 고름, 구현자 지시문에 옮긴다)**:
- **맞받은 찌름의 머리 스침은 박수가 아니다**(tech 제안 — 13 마르치아의 맞받음 길은 머리 지킴을 건너뛰어 큰 공격 없이도 가운데 상단 `GRAZE`가 난다, `duel_core.gd:678~680`. R9e-1의 답이 가라 맞받음은 낱말 밖이고, 사연의 "큰 칼질 뒤에 머리를" · T542의 손과 맞춘다): 5144의 머리 스침 갈래에 `ev.get("meet", &"") == &"hit"`이면 세지 않는 한 줄, T540 ③에 그 단언 한 줄(맞받은 머리 스침 → 박수 0). C3 3-1의 5144 줄에 까닭을 적는다.
- **조건 글에 "큰 칼질 뒤 머리"**(design 제안): 5146의 `describe` 글이 74자 · 셋째 줄 안(T540 ⑦)에 들면 머리 스침을 "큰 칼질 뒤 머리"로 적고, 넘치면 글은 그대로 두고 BACKLOG R09e-4에 함께 묻는다(구현자가 어느 쪽이었는지 보고).
- 2-3의 거름 줄에는 걸러 낼 걸음 이름 여덟(`r09e*`)을 줄에 함께 적는다.

### C1 — 조건 · 시험 의뢰 · 테스트

| # | 대상 | 할 일 | 완료 확인 |
|---|---|---|---|
| 1-1 | 새 `scripts/commission/flourish_condition.gd` | 5144 · 5146: 칸 셋, `Clap` · `CLAP_NAMES`, `walk` · `reach_time` · `describe` · `check_end` · `evaluate` · `explain` · `live_meter` · `stagger_hint` · `attack_note`, 내부 `_short(w)`(끌어내기의 꼴). 머리 주석 두 줄(관중 앞에서(계획 R09e, 결정 5144~5146): 받아넘김 · 머리 스침 · 런지의 박수를 claps_needed번 받은 뒤 유효타로 끝낸다. 같은 재주는 per_kind번까지 / 셈의 중심은 walk 하나다 — 기록의 기존 키만 읽는다(새 이벤트 · 키 0, 로드맵 E1)) | T540 |
| 1-2 | 새 `data/trials/r09e_crowd_ball.tres` · `r09e_crowd_guild.tres` | "시험 의뢰의 글" | T510 · T541 · T490 새 줄 |
| 1-3 | `tests/score_script_tests.gd` | 대본 줄 여섯(아래 "T490 새 줄"), `ROW_COUNT` 113 → 119, `KIND_COUNT` 11 → 12, `_kind`에 `FlourishCondition` → `"FLOURISH"`(`CloseFinishCondition` 줄 뒤 · `ForbidCondition` 줄 앞), 266행 꼴의 머리 주석 한 줄("R09e의 관중 앞에서 판 둘(결정 5144): 받아넘김 · 머리 스침 · 런지 박수, 같은 재주는 두 번까지, 모자라면 -25. 머리 '피함'(BLOCKED · dodged)과 막힌 런지는 박수가 아니다."), 이름 "마흔다섯" → "마흔일곱" · 괄호 끝에 " · 박수" | T490 |
| 1-4 | 새 `tests/flourish_tests.gd`, `tests/run_tests.gd`, `tests/impact.psd1` | T540~T543. 파일 머리에 `const DT := preload("res://scripts/duel/duel_types.gd")`, 기록 짓기는 `score_script_tests.gd`의 `_attack` · `_strike` · `_stagger` · `_record` 꼴을 옮긴다. 결투 화면 띄우기는 `close_avoid_tests.gd` T539(또는 `modifier_tests.gd` T512)의 `_spawn` 꼴 — Grep `func _spawn` | check.ps1의 표 검사 OK |

C1에서 `scripts/`는 1-1의 새 파일 하나 — `scripts/duel/*` · `commission_select.gd` · `commission.gd`는 0줄. 그 밖을 고쳐야 할 것처럼 보이면 고치지 말고 보고한다.

### C2 — 봇

| # | 대상 | 할 일 | 완료 확인 |
|---|---|---|---|
| 2-1 | `tests/duel_stats.gd` | 5150: ① 머리 주석 절에 `## 관중 앞에서(계획 R09e 결정 5150): --lunge=mid 또는 high 방심한 상대에게 런지(duel_bots의 lunge 손), --provoke=bighead 게이지가 찰 때까지 머리가 열린 빈틈에만 가운데 상단으로 받아친다. 관중 앞에서 의뢰는 "flourish," 줄이 하나 더 선다. 안 주면 줄이 옛 그대로다.` ② 인자 고리(`--provoke=` 읽는 자리 둘레)에 `--lunge=`(`mid` · `high`만 — 그 밖은 `stat,%s,모르는 런지 높이` 꼴로 알리고 무시), `--provoke=`의 허용 목록에 `"bighead"` ③ `cfg`를 짓는 자리(`close_finish`를 넣는 줄 둘레)에 `if _lunge_height >= 0: cfg["lunge"] = {"height": _lunge_height}` ④ 받아치는 조준(`aim` 람다의 `match aim_counter`)에 `"bighead": return [DT.Direction.CENTER, DT.Height.HIGH] if core.head_open_at(core.time) else null` ⑤ 꼬리표는 `,provoke=`를 붙이는 자리에 `",lunge=%s"` ⑥ `_tally_flourish(record)` · `_print_flourish(...)`를 `_tally_hold` · `_print_hold`의 꼴과 같은 자리에서 부른다(설정마다 비우는 합 칸 넷 — 채운 판 · 채운 시각 합 · 재주별 박수 합 · 되풀이 합) | C2 확인 ①의 통계 층(새 인자 없는 줄이 바탕과 같음) |
| 2-2 | `tests/run_duel_stats.ps1` | 인자 블록에 `[string]$Lunge = ''`(`$FinishReact` 뒤), 134행 뒤 `if ($Lunge) { $userArgs += " --lunge=$Lunge" }`, 머리 주석 두 줄(영어 — `# -Lunge mid or high (plan R09e decision 5150): the bot steps back and lunges once the opponent is complacent (the duel_bots lunge hand). Not given, lines are as before.` / `# -Provoke bighead (plan R09e decision 5150): until the main condition meter is full, counter only openings where the head is open, at the centre high cell. A flourish commission also prints one "flourish," line.`) | C2 확인 ② |
| 2-3 | `tests/verify.ps1` | 걸음 → 스크립트 표(128행)에 여덟, 배열 여덟(5150 — 454행 뒤): 주석 `# Plan R09e decision 5150: flourish trials - plain bot, the parry + lunge hand (-Guard read -Lunge mid -Provoke on), the head + lunge hand (-Lunge mid -Provoke bighead) and parry only (run with -Bots ...; not in the -Stats list).`, 거름 줄 하나(514행 뒤) `'^(stat\|score\|flourish),'`(표 안이라 `\|` — 파일에는 `|`) | C2 확인 ② |

`duel_bots.gd`는 0줄(런지 손이 이미 있다). `scripts/`는 0줄.

### C3 — 문서 (메인)

| # | 대상 | 할 일 |
|---|---|---|
| 3-1 | `docs/DECISIONS.md` | R9e-1의 답(사용자 선택창 — 날짜 · 선택지, 답이 없었으면 "가로 시작, 판 R10에서 다시"), 5144~5152 한 줄씩(표의 "내용"을 줄여서, "메인이 대신 고름" 표시), 봇 수 한 줄 |
| 3-2 | `docs/rules/commissions.md` 조건 타입 절 | 26행 머리 "본 조건 여덟" → "아홉 … R09e에 `FLOURISH`", `PROVOKE` 단락 뒤에 `FLOURISH` 단락(5144~5148 — 박수 재주 셋 · 상한 · 셈 · 화면 · 데이터 규칙 · 사연 말 규칙 · 시험 의뢰 둘 · 봇 걸음 여덟). `docs/rules/duel.md`는 0줄 |
| 3-3 | `CLAUDE.md` 4장 조건 타입 줄 · 9장 진행 중 ② | 4장: `PROVOKE`(…) 뒤에 "· `FLOURISH`(관중 앞에서 — 받아넘김 · 머리 스침 · 런지로 박수를 받은 뒤 유효타)". 9장: "R09e 끝 · 다음은 판 R10(사용자가 직접)" |
| 3-4 | `docs/BACKLOG.md` | 판 R10의 물음 R09e-1~6(아래), R08e-5는 열어 둠 |
| 3-5 | `docs/reports/R09e-flourish.md`, `docs/PROGRESS.md` 끝, `docs/HANDOFF.md`(규칙 갈래 문단 — 다음은 판 R10, 앞 문단은 `HANDOFF_HISTORY.md` 머리로) | 보고서에 T540 ⑦ · T542의 INFO 줄, 봇 여덟의 `stat,` · `score,` · `flourish,` 줄과 5150의 기대 견줌, playtester 판정, "스토리 갈래에 알릴 파일". 판 R10이 사용자 판이라 `/clear`는 청하지 않는다(같은 R09 — 11장, 200k 이상이면 이 커밋 자리에서 끊는다) |

## 테스트 (T540~T543, `tests/flourish_tests.gd` — 모두 C1)

메모리 객체: FL = `FlourishCondition.new()`(3 · 2 · 25). 기록은 손으로 짓는다(P = `STRIKE` PARRIED, B = `STRIKE` BLOCKED, H = 머리 `GRAZE` ATTACK, Hd = 머리 `BLOCKED` · `dodged` 참 ATTACK, L = `GRAZE` · `lunge` 참 · `pressed_distance` 멀리 ATTACK(부위 몸통), LH = 같은 런지의 부위 머리, Lb = `BLOCKED` 런지, G = 몸통 `GRAZE`, A = 몸통 `HIT`, AH = 머리 `HIT`, AT = 모자 `HIT`, S = `STAGGER_START`). "끝냄" = 기록에 A가 있음.

- **T540 셈 · 글**: ① [P · P · H · A] → `claps` 3 · `kinds` [2, 1, 0] · `evaluate` 100, [P · A] 50, [A] 25, [P · P · P · P · A] → `claps` 2 · `over` 2 · 75, [H · H · H · L · A] → [0, 2, 1] · `over` 1 · 100 ② 끝나지 않은 기록(A 없음 — [P · P · H]) → `evaluate` 0 · `check_end` "" ③ 박수가 아닌 것: B · Hd · Lb · G · AT(모자 유효타 — 끝냄도 아님) 모두 0, LH는 LUNGE 하나(HEAD 아님), AH(무너진 머리 — 끝냄, 박수 아님) ④ 끝난 뒤는 안 센다: [A · P · H] → `claps` 0 · 25 ⑤ `ev.get`: `result` 키가 없는 STRIKE · `lunge` 키가 없는 머리 GRAZE(→ HEAD) 에서 오류가 없다 ⑥ `reach_time`: [P(4) · P(8) · H(12) · A(20)] → 12.0, [P · A] → −1.0 ⑦ **글자까지**(5146): `describe` == "관중 앞에서 — 박수 3번 뒤 유효타. 박수는 받아넘김 · 머리 스침 · 런지, 같은 재주는 2번까지. 모자라면 하나에 -25."(줄였으면 줄인 글), 그리고 그 글의 높이(`ThemeDB.get_project_theme().default_font`, 폭 310 · 글꼴 16 — `swap_tests.gd` T526 ④의 길)를 `print("INFO T540 ⑦ …")`하고 ≤ 74 단언(칸 4 · 2 · 25와 2 · 1 · 30도 같은 단언). `check_end` — [P · P · H · A] "박수 속에 몸통에 유효타", [P · A] "몸통에 유효타 — 박수 1/3". `explain` — [P · P · H · A] ["몸통에 유효타 — 100점에서 시작", "박수 3번 — 감점 없음", "받은 박수: 받아넘김 2 · 머리 스침 1"], [P · P · P · P · A] [..., "박수 2/3번 — -25 x 1", "받은 박수: 받아넘김 2", "같은 재주 되풀이 2번 — 박수 없음"], 끝나지 않음 ["유효타를 넣지 못했다 — 0점"] ⑧ `live_meter` — [] {"label": "박수", "value": 0, "pending": 0, "text": "박수 0/3"}, [P · P · H · L] value 100 · "박수 3/3"(넷째는 min) ⑨ `stagger_hint` — [P · S] "치지 마라 — 박수 1/3", [P · P · H · S] "", 끝난 기록 "" ⑩ `attack_note`(기록의 마지막 ATTACK 기준) — [P · H] "박수 — 머리 스침 2/3", [H · H · H] "같은 재주 — 박수 없음", [P · P · H · L] "박수 — 런지", [P · G] "", [P · A] "" ⑪ 덮지 않은 것: `opening_hint(rec, 0.3)` "" · `end_moment` &"" · `spares_injury_duel()` 거짓 · `penalty` 0 · `breach_note` "" · `warning_now` "" · `forbids_retreat()` · `avoids_habit()` 거짓 · `clock_mark(10.0)` "" ⑫ `conditions=[FL]` 의뢰의 `Commission.evaluate`가 FL과 같다(덧조건 없음).
- **T541 데이터**(`CommissionLibrary.load_tree("res://data/trials")` · `("res://data/commissions")`): ① 5147의 칸 규칙 — `FlourishCondition`이 `modifiers`에 들면 실패, 한 의뢰에 하나, 그 의뢰의 `modifiers` 빔, `1 ≤ claps_needed ≤ 2 × per_kind`, `per_kind ≥ 1`, `short_penalty > 0`, `short_penalty × claps_needed < 100` ② 5147의 상대 규칙 — `complacent_time > 0`이고 `at_tier(i)`(i = 0 … `tier_count() − 1`)마다 `attacks` 또는 `habits[].response` 가운데 `is_big`이 하나 이상(실패 메시지에 파일 · 단) ③ 시험 쪽: 관중 앞에서 판 ≥ 2이고 상대가 서로 다르다 ④ 5148 사연 말 규칙(둘째 문단은 `provoke_tests.gd` T520 ③과 같은 길로 가른다): "구경" · "박수" · "받아넘기" · "머리" · "뛰어들", `claps_needed`의 우리말("한 번" · "두 번" · "세 번" · "네 번" 표) + 앞에 "박수를", `per_kind`의 우리말 + "까지", 숫자 0~9 없음 — 실패 메시지에 파일 이름과 빠진 낱말(R9e-1 다면 "받아넘기"를 표에서 뺀다) ⑤ `data/commissions`의 관중 앞에서 판 수 `print("INFO T541 ⑤ …")`, 단언 0(R09g가 표로 바꾼다) ⑥ `_combo_key`(5151): `chain_tests.gd` · `chapter_tests.gd` · `sequel_tests.gd`의 `_combo_key`(`preload(...).new()`로 부른다 — 함수가 인스턴스 함수)가 `r09e_crowd_guild`와, 같은 의뢰의 사본(`duplicate(true)`)에서 본 조건만 `ProvokeCondition.new()`로 바꾼 것에서 서로 다르다.
- **T542 머리 스침 여유**(5152): 파일 머리 상수 `REACT := 0.25`. 시험 의뢰 둘의 상대 × 모든 단(`at_tier`)마다 그 상대로 코어를 지어(`core_tests.gd:1625~1650`의 꼴 — R09d T535 ⑨와 같은 길, 로드한 자원은 읽기만) 간격 교전에서 `core.attack_windup(DT.Direction.CENTER, DT.Height.HIGH)` = W. `part_effects`가 있고 `head_big_only`면 여유 = `head_exposed_time − (REACT + W)`, `print("INFO T542 %s %d단 머리 여유 %.2f초 (W %.2f · 열림 %.2f)")`, **단언 ≥ 0.20 − 0.0001**. `head_big_only` 거짓 · `part_effects` 없음은 `print("INFO T542 %s 패리 뒤에도 머리가 열림")`만.
- **T543 결투 화면**(`close_avoid_tests.gd` T539의 `_spawn` 꼴): r09e 시험 의뢰마다 ① HUD 조건 칸(`_condition_label`)의 줄 수가 보이는 줄 수를 넘지 않는다(T539 ①과 같은 길) ② 판 시작에 HUD 게이지 글이 "박수 0/3"(게이지 노드의 글을 읽는 길은 `hold`/`provoke` 게이지를 보는 기존 테스트를 Grep — 예: "받아냄 " 또는 "버릇 받아냄"을 읽는 줄) ③ 코어 기록에 P 이벤트를 넣고(`core.record.add`) HUD를 한 번 갱신하면 게이지 글이 "박수 1/3" ④ 상대를 무너뜨린 상태에서 `OpponentView.stagger_hint_of(core)`가 "치지 마라 — 박수 1/3"(T539 · 끌어내기 화면 테스트 가운데 무너짐 귀띔을 보는 줄의 꼴을 Grep). ②~④ 가운데 화면에서 읽는 길이 서지 않는 줄은 조건 함수 단언(T540 ⑧ · ⑨)으로 갈음하고 보고한다 — `duel_hud.gd` · `opponent_view.gd`를 테스트를 위해 고치지 않는다.

### T490 새 줄 (`tests/score_script_tests.gd`, 경로는 `TRIALS` 상수 — `ends`는 모두 참, `reason`은 `win`)

| 의뢰 | 대본 | 이벤트 | 손셈 | 띠 |
|---|---|---|---|---|
| r09e_crowd_ball | 박수 참 | P 4 · P 8 · H 12 · G 15 · A 몸통 20 | 박수 3 → 100 | 100 |
| r09e_crowd_ball | 모자람 | P 4 · G 6 · A 몸통 12 | 박수 1 → 100 − 25 × 2 | 50 |
| r09e_crowd_ball | 한 손만 | P 4 · P 8 · P 12 · P 16 · P 20 · A 몸통 25 | 박수 2(되풀이 3) → 75 | 75 |
| r09e_crowd_guild | 박수 참 | L 22 · H 30 · H 40 · A 다리 50 | 박수 3 → 100 | 100 |
| r09e_crowd_guild | 모자람 | Hd 10 · Lb 22 · P 25 · A 몸통 30 | 피함 · 막힌 런지는 박수 아님, 박수 1 → 50 | 50 |
| r09e_crowd_guild | 한 손만 | H 10 · H 20 · H 30 · A 몸통 40 | 박수 2(되풀이 1) → 75 | 75 |

P = `_strike(t, SR.PARRIED)`, H = `_attack(t, AR.GRAZE, PART.HEAD, {"height": DT.Height.HIGH})`, Hd = `_attack(t, AR.BLOCKED, PART.HEAD, {"height": DT.Height.HIGH, "dodged": true})`, L = `_attack(t, AR.GRAZE, PART.TORSO, {"lunge": true, "pressed_distance": DT.Distance.FAR})`, Lb = 같은 꼴의 `AR.BLOCKED`, G = `_attack(t, AR.GRAZE, PART.TORSO)`. 대본은 뇌를 흉내 내지 않는다 — 셈이 읽는 키만 싣는다(T490의 관례). 위 셋이 사용자의 "박수 참 · 모자람 · 한 손만 되풀이"이고, 아래 셋은 런지 · 머리 쪽의 같은 셋이다.

## 확인

믿는 바탕: 787de23(R09d 끝). 모든 명령은 `C:\godot\bravi-r02b`에서 메인이 **전경으로**, `PARTIAL`이면 같은 명령을 다시.

**C1 뒤**
1. `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn r09e -Budget 450`
   - 고름: **Full**(까닭 — 새 `scripts/commission/flourish_condition.gd`(`*_condition.gd`) · `tests/run_tests.gd` · `tests/impact.psd1`). 여러 번 `PARTIAL`이 날 수 있다.
   - 기대 요약: `CHECK: OK` — 테스트 조각 OK(새 T540~T543, T490(119줄 · 종류 12) · T510(시험 열다섯) · T511 · T524 · T117 · T349 · T404 · T535~T539 그대로), 스모크 OK, 이벤트 골든 같음, 걷기 골든(42 · 100) SAME, 통계 층이 바탕과 같음, 찍기 같음, **UI는 `select` 한 장까지만 다를 수 있다**(쪽 표시). 다르면 새 하위 에이전트(`sonnet`)에게 "목록 다섯 줄이 모두 '시험 · '로 시작하는가 · 잘리거나 겹친 글이 없는가 · 쪽 표시가 서는가"로 판정을 받고 바탕을 다시 잡는다. T540 ⑦ · T542의 INFO 줄을 옮겨 둔다.
2. `git diff --stat 787de23 -- data/commissions data/days data/tales data/story data/opponents scenes` 가 빈 줄, `-- scripts`가 `flourish_condition.gd`(새) 하나.

**C2 뒤**
1. 같은 `check.ps1 -Turn r09e -Budget 450` → 고름은 통계 층을 포함(`duel_stats.gd` · `run_duel_stats.ps1` · `verify.ps1`). 기대: `CHECK: OK`, 통계 층이 바탕과 같음(`--lunge` · `--provoke=bighead`를 안 준 줄 — 5150), 나머지는 C1 뒤와 같음.
2. `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn r09e -Bots r09eball,r09eballwise,r09eballhead,r09eballparry,r09eguild,r09eguildwise,r09eguildhead,r09eguildparry -Budget 450` → 여덟에 `stat,` · `score,` · `flourish,` 줄(`*wise`는 `,guard=read,jitter=0.15` · `,provoke=on` · `,lunge=mid`, `*head`는 `,provoke=bighead` · `,lunge=mid` 꼬리표). 5150의 기대와 견준다 — **`*wise` 둘 가운데 하나라도 100점 < 30/60이거나 평균 판 길이가 30~180초 밖이면 위험 R1**(C3 앞에서 멈추고 보고). `*parry`의 100점이 0이 아니면 셈을 의심하고 기록을 뜯어본다(멈춤). 나머지는 적기만.
3. `git diff --stat 787de23 -- data/commissions data/days data/tales data/story data/opponents scenes scripts` 가 `scripts/commission/flourish_condition.gd`(새) 하나뿐.

**playtester**(새 표시가 든다 — C2 뒤 한 번. 차례는 메인이 `wait_turn.ps1 -Name r09e` 백그라운드로 먼저): 연습 화면.
- P1 의뢰 목록 3쪽이 시험 다섯(조반나 · 오타비아 · 피포 · 오르솔라 · 루치아)이고 4쪽 첫 줄에 시험 머리말이 없다. 두 카드의 사연 · 조건 글이 잘리지 않는다.
- P2 오르솔라 × 베아트리체: 결투 화면 조건 칸의 글이 잘리지 않고 게이지가 "박수 0/3"으로 선다. 새로 눌러 받아넘기면 게이지가 "박수 1/3"으로 오른다. 큰 베기를 올려 막고 곧바로 가운데 상단을 찌르면 상대 위에 "박수 — 머리 스침 n/3", 같은 재주 셋째에는 "같은 재주 — 박수 없음". 박수가 차기 전에 무너뜨리면 "치지 마라 — 박수 n/3". 결과 줄이 5146 그대로.
- P3 루치아 × 마르치아: 판 시작에 멀리로 물러서 20초 남짓 기다린 뒤(방심) 런지를 넣으면 "박수 — 런지 1/3".
- 판정 줄(예 / 아니오 + 한 줄): ① 받아넘김의 박수를 게이지 숫자만으로 알아챘는가(위험 R5) ② 큰 공격을 막은 뒤 가운데 상단으로 옮겨 찌를 시간이 있었는가 — 몇 번 중 몇 번(위험 R2 · T542 0.25초) ③ 무너짐 귀띔이 박수가 차기 전에 끝내는 것을 막았는가 ④ 런지를 기다리는 20초가 지루했는가.
- 손맛 · 값은 묻지 않는다 — 판 R10. 창에서 못 닿은 줄은 R09e-5.

**계획 끝**: C1 뒤 check가 Full을 고르므로 따로 `-Full`은 없다(C2는 시험 도구만). 다음은 판 R10(사용자 판 — 같은 R09 번호라 `/clear` 없음).

## 스토리 갈래에 알릴 파일 (`C:\godot\bravi-096e2` — 읽기만 했다. C3 3-5에서 HANDOFF 알림 줄로)

- **두 갈래가 함께 고치는 것**: `tests/score_script_tests.gd`(이 나무 `ROW_COUNT` 113 → 119 · `KIND_COUNT` 12 · 이름 "마흔일곱" — 합칠 때 두 갈래의 줄 수를 더한다, R08g-2), `tests/run_tests.gd`(`close_avoid_tests.gd` 뒤 한 줄), `tests/impact.psd1`(`TestChunks` · `trials` 규칙).
- 이 갈래만 고치는 공용 파일: 새 `scripts/commission/flourish_condition.gd`, `tests/verify.ps1` · `duel_stats.gd` · `run_duel_stats.ps1`(`-Lunge` · `--provoke=bighead` · `flourish,` 줄 — 안 주면 줄 그대로), 새 `tests/flourish_tests.gd`.
- 새 `data/trials/r09e_*.tres` 둘 — 연습 목록 맨 앞 시험 줄이 열셋에서 열다섯(1~3쪽이 모두 시험), 진짜 의뢰의 `CommissionPick` 번호가 둘 더 밀린다(스토리 테스트가 번호 · "몇 쪽 몇째"로 고르면 걸린다).
- 규칙: `docs/rules/commissions.md` 조건 타입 절 · CLAUDE.md 4장 한 구절. 새 판이 관중 앞에서를 쓸 때 따를 것 — 본 조건에만 · 덧조건 없음(5147), 상대는 방심이 있고 모든 단에 큰 공격(5147), 사연 말 규칙(5148). R09g가 `chains/town_gown_3` · `relic_3` · `dojo_2`를 갈음할 후보다 — 스토리가 그 파일을 고치려면 먼저 알릴 것(로드맵 5절).

## 판 R10에 넘길 것 (C3 3-4 — `docs/BACKLOG.md` R09e-N)

- R09e-1 **[판 R10의 물음] 관중 앞에서의 손맛** — 첫 피 · 끌어내기 · 받아 주기와 다른 손으로 느껴지는가("어떻게 이겼나"를 묻는 판), 재주를 섞는 것이 즐거웠나 귀찮았나. R9e-1을 가로 시작했으면 낱말(셋 / 넷 / 둘)을 여기서 다시 묻는다.
- R09e-2 **[판 R10의 물음] 값** — 박수 셋 · 같은 재주 두 번까지 · 모자람 -25(박수 0으로 이기면 25), 봇 수(5150)와 견줘.
- R09e-3 **[판 R10의 물음] 머리 스침이 반응 싸움이었나** — 큰 공격을 막은 뒤 가운데 상단으로 옮겨 찌르기(여유 0.25초 — T542), `*head` 봇 수와 견줘(위험 R2).
- R09e-4 **[판 R10의 물음] 박수의 알림** — 받아넘김의 박수가 게이지 숫자로만 오르는 것, 소리가 없는 것(위험 R5 — 고칠 길은 한 덧계획: `duel_scene.gd`가 `STRIKE`에도 조건 글을 부르게, 소리는 사운드 갈래 주문서 한 줄).
- R09e-5 **[확인] 창에서 못 본 것** — playtester가 P2 · P3에 닿지 못한 줄. T540~T543 · T490이 글 · 셈을 지킨다.
- R09e-6 **[재기] 봇 수** — 5150의 여덟 걸음 수와 기대의 견줌, T542 INFO.

## 위험

- **R1 아는 손이 박수를 못 채움 · 판이 김** — `*wise`(받아넘김 + 런지)가 100점 < 30/60이거나 평균 판 길이가 30~180초 밖이면 원인(패리 성공률 · 런지가 안 남 · 박수가 찬 뒤 무너뜨리는 데 걸린 시간)을 `stat,` · `flourish,` · 로그로 가르고 **C3 앞에서 멈춰 사용자에게 묻는다**(선택창, 추천 가): **가** 박수 수를 2로(시험 의뢰 두 파일 · 사연 "두 번" · T490 띠 · T541 ④) / 나 같은 재주를 세 번까지로(`per_kind` 3 — 한 재주 쏠림이 다시 열린다) / 다 그대로 두고 판 R10에서 사람 손으로 본다. 판 길이만 길면 시험 의뢰의 자세 칸(`opponent_posture_max`)을 줄이는 것은 메인이 대신 고른다(박수 재주가 깎는 칸 5 아래로는 내리지 않는다 — 박수 전에 무너지면 "치지 마라"가 잦아진다).
- **R2 머리 스침이 반응 싸움** — 여유 0.25초(T542)에 막은 칸에서 가운데 상단으로 조준을 옮기는 손이 더 든다(시험 의뢰 둘은 큰 베기가 가운데라 세로로만 — R09g의 진짜 판은 상대마다 다시 본다). T542 단언(≥ 0.20)이 실패하면 구현 전에 멈추고 묻는다(머리 스침을 빼고 둘로 — R9e-1 다의 거울). `*head` 봇의 100점이 두 의뢰 모두 < 10/60이면 보고에 적고 판 R10 R09e-3에 싣는다(멈추지 않는다 — 다른 두 재주로 3이 찬다).
- **R3 받아넘김 쏠림** — 상한 2가 막지만, 패리를 잘하는 손에게는 런지 하나만 더하면 되는 판이라 "받아넘김 + 런지"가 정석으로 굳을 수 있다. 판 R10 R09e-1의 답으로 본다(값은 그대로).
- **R4 런지 기다림** — 방심은 판 시작 20초 뒤라 런지를 쓰려면 판 앞머리에 기다린다. 판 길이(원칙 1)에는 걸리지 않으나 지루할 수 있다(P 판정 ④ · 판 R10).
- **R5 받아넘김의 박수 알림이 약함** — 결투 화면이 `STRIKE`에 조건 글을 부르지 않아 게이지 숫자만 오른다(5146). 이 덧계획은 `duel_scene.gd` 0줄을 지킨다(E1 · "새 칸이 없으면 한 줄도 다르게"). 판 R10이 "몰랐다"면 한 덧계획으로.
- **R6 연습 목록 세 쪽이 모두 시험** — 진짜 의뢰가 4쪽부터다(R09d R5와 같은 물음, 연습 화면 코드 0줄 — 판 R10).
- **R7 파일 겹침** — `score_script_tests.gd`의 줄 수 · `run_tests.gd` · `impact.psd1`(스토리 갈래에 알릴 파일).
