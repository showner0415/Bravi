# 계획 R10a — 게이지 판의 덧조건 (짝 표 · 화면 자리 · 시험 의뢰 셋)

- 계획 번호: R10a (로드맵 `docs/plans/R10-third-bundle-roadmap.md` v1.1의 6절 R10a 줄 — 셋째 묶음의 첫 덧계획, R10b 앞)
- 버전: **v2** (2026-12-14)
- v2 고침(1회차 검토 차단 둘 수용): **D1** — 맞음의 어김 글을 받아넘김 자리 대신 최근 사건 줄로만(새 결정 5233, `duel_scene.gd` 531행 거름 한 줄 — 작업 1-7, 테스트 T555, 근거 · 목표 4 · 위험 R3 · playtester 2 · 구현자 지시문 · 작업 0-3 · C1 통과 조건 · 3-1 · 3-2 · 확인 C1 뒤 · 알릴 파일 · 사용자 결정 필요의 번호 띠를 맞춤). **T1** — 줄 높이 상수 `COND_LINE_H`를 빼고 라벨을 재서 놓는다(5227 첫 줄 · 작업 0-2 · 0-4 · 1-1~1-3 · T554 ①~③ · 위험 R1). 비차단 둘: 1-3의 잼을 라벨의 `AUTOWRAP_WORD_SMART`와 같은 길로(라벨이 아직 안 쟀을 때의 길 포함), 시험 ② 사연 "판돈이 반만 돌아오오" → "판돈이 깎이오"(5228).
- 개발 단계: CLAUDE.md 9장 단계 밖 갈래(규칙 갈래 R — 진행 중 ②). 어느 단계로도 넘어가지 않는다.
- 작업 나무: `C:/godot/bravi-r02b`, 가지 `R10a-meter-modifiers`(바탕 ba5e57b). 아래 경로는 모두 이 폴더 기준. `C:/godot/bravi`는 읽지도 고치지도 않는다.
- 믿는 바탕: R09i의 `check.ps1 -Full -Long` OK 트리(열쇠 `k1-8227b31`, 결정 5220 · 커밋 e7ce258). ba5e57b까지는 문서(로드맵)만 더해졌다 — 작업 0-1.
- 검토: 조건 · 규칙 · 화면이 걸린다 — **design · tech 둘 다**.

## 근거

- **사용자 결정**(뒤집지 않는다): 5222(게이지 판의 덧조건 + 조건 협상 둘 다) · 5223(선입력 · 장기 꺾기 · "그리고"는 묶음 밖) · 5224(진짜 판은 여섯 안팎 — **R10a는 진짜 판을 바꾸지 않는다**, 시험 의뢰만) · 5225(협상은 의뢰인의 덤 주문 — R10b의 몫).
- **로드맵 R10 v1.1**: 6절 R10a 줄(대상 · 완료 확인), 5절 E1(판정 · 뇌 · 이벤트 종류 · 기록 키 0) · E2(짝 표 시작안 — ○ · △ · ✕, 게이지 판에는 덧조건 하나까지) · E4(덧조건이 있는 게이지 판에서만 화면 자리를 바꿈) · E6(시험 의뢰 `data/trials/r10a_*`, 트리 밖 — 결정 2205), 위험 W2(짝이 이름뿐) · W3(받아 주기 + 맞음 금지가 너무 엄격) · W6(화면 자리), 8절(결정 5226~ · T553~), 9절(알릴 파일).
- **셈은 이미 선다**: `Commission.evaluate`(`scripts/commission/commission.gd:86~100`) = 본 조건 평균 − 덧조건 감점 합(바닥 0, 본 조건 0이면 그대로). 덧조건은 코어에 안 간다(23행 주석). `describe_compact()`(70행)는 덧조건 하나 이하면 `describe()` 그대로.
- **막는 것 ① 화면**(`scripts/duel/duel_hud.gd`, 이 계획을 쓸 때 읽음): 위 왼쪽 패널 `_add_panel("PanelTopLeft", …, Rect2(10, 6, 330, 150))`(536행 — 돌려받는 Panel을 담지 않는다), 조건 글 `Rect2(20, 50, 310, 74)` 16pt 자동 줄바꿈(556~558행), 게이지 `_meter` `Rect2(20, 128, 310, 18)`(561행), `set_commission`(613~617행 — 615행이 `describe_compact()`를 잇는다), 게이지는 `refresh`의 754~764행이 "비어 있지 않은 첫 `live_meter`"를 그린다. 줄 높이: 글꼴 잼은 한 줄 약 19.2(T545 ③ 한도 57.5 = 셋째 줄), 화면은 R08e playtester "넷째 줄이 y 132쯤"(BACKLOG R08e-5) → 한 줄 약 20.5. 그래서 게이지 판(본 조건 글 셋째 줄 안 — T75 한도 74) + 덧조건 한 줄이면 넷째 줄이 게이지(y 128)에 닿는다. 기록 줄은 `Rect2(20, -80, …)`(왼쪽 가운데 앵커 — 화면 y 280부터), 조용한 구역은 x 433~847(`stage_tests.gd:62`) — 패널이 아래로 자랄 자리는 y 156~280에 비어 있다. `stage_tests.gd:51` T73이 패널의 기본 사각형을 본다.
- **막는 것 ② 데이터 관례**(5070 — 게이지 판에 덧조건 없음)와 그것을 굳힌 테스트: T537 ①(`tests/close_avoid_tests.gd:228~232` — 밀착에서 끝내기 판의 본 조건은 첫 피 · 부위만, 231~232행이 시험 쪽 본 조건을 `"FIRST_BLOOD" if … else "TARGET_PART"`로 적는다) · T537 ②(271행 — 버릇 피하기 판도 첫 피 · 부위만) · T517 ①(`tests/timed_tests.gd:213~214` — 시간 창 판의 본 조건은 첫 피 · 부위 · 무장 해제 · 차례만) · T541 ①(`tests/flourish_tests.gd:252` — 관중 앞에서는 덧조건 없음) · T75(`tests/manuscript_tests.gd:248~254` — `data/commissions`만, 덧조건 없음 74 · 있음 76). T533 ④(`commission_tests.gd:827`)는 져 주기 판만.
- **게이지가 서는 본 조건**(`live_meter`가 빈 기록에도 비지 않음): `HoldCondition` · `SparCondition` · `DisarmCondition` · `SequenceCondition`(단계가 있으면) · `ProvokeCondition` · `FlourishCondition` · `ThrowUndetectedCondition`. 첫 피 · 부위는 `{}`.
- **덧조건 셋의 셈**(이 계획을 쓸 때 읽음): `ForbidCondition`(`forbid_condition.gd` — `Kind { THRUST, RETREAT, TOUCHED, HABIT }`, `TOUCHED` = 2는 `STRIKE`의 `posture_loss > 0` 또는 `HIT` — 막힘 · 받아넘김은 `posture_loss` 0이라 어김이 아니다, `duel_core.gd:500~541`), `TimedCondition`(끝낸 시각 — 조건으로 끝난 판만), `CloseFinishCondition`(`finish_distance` — 조건으로 끝난 판의 **마지막 ATTACK**의 간격). 어긴 순간의 글은 `duel_scene.gd:527~540` `_show_breach_note` — `ATTACK` · `DISTANCE` · **`STRIKE`** 이벤트의 `breach_note`를 받아넘김 자리(`_opponent_view.show_note` — `opponent_view.gd:602~606`의 `_deflect_text`)에 세운다. 531행의 종류 거름이 `TELL_START`를 빼 버릇 피하기의 어김 글은 받아넘김 자리에 안 서고(5134), 최근 사건 줄은 `duel_hud.gd:667~681` `on_event`가 모든 덧조건의 `breach_note`를 "금지 어김: …"으로 따로 적는다. 맞음 금지는 쓰는 의뢰가 0이라(R09h G4) `STRIKE` 길이 처음 선다 — 5233이 그 길을 최근 사건 줄로만 돌린다(위험 R3).
- **시험 의뢰의 데이터 규칙**: T510(`tests/modifier_tests.gd:285~315` — 그림 · 상대, 같은 이름의 진짜 의뢰와 같은 그림 경로, `HabitTests._hint_problems`(`habit_tests.gd:639~668` — 문단 둘 · 280자 · 첫 문단에 `HINT_WORDS[상대]` — 02 "다리" · 03 "스치" · 14 "옛 상처"), 플래그 비움, 평판 0, 카드 사연 · 조건 줄 수, 일정이 시험 폴더를 안 가리킴). T514 ②(`sequence_tests.gd:186~191` — 시험의 차례 판끼리 첫 단계 부위가 다르다: 지금 칼 든 팔(`r08b_arm_head`) · 다리(`r08b_leg_torso`)) · ③(둘째 문단 "먼저" · "그다음" · 스침 금지 낱말). T537 ④(A 판 둘째 문단 "코앞" · "무너뜨린 뒤", 숫자 없음). T517 ③(시간 창 판 "종" · "전에"/"뒤에", 숫자 없음). 연습 화면 찍기(`ui_shots.gd`의 `select*`)는 `commission_source` = 진짜 트리라 시험 줄을 안 그린다(`practice_screen_tests.gd:742~746` ③) — 시험을 더해도 UI 바탕은 그대로.
- 지금의 시험 의뢰는 `r08a_*` · `r08b_*` · `r08c_*` · `r08d_*` · `r09d_*` · `r09e_*` 열다섯이다(R08e · R09f는 진짜 판만 바꿔 시험 파일이 없다). 꼴은 `r08c_before_feast.tres`(첫 피 + 시간 창)와 진짜 판 `variants/washer_ledger.tres`(받아 주기) · `variants/pair_baker.tres`(대련)를 따른다.
- **대본 줄**(`tests/score_script_tests.gd`): `ROW_COUNT` 139(18행) · `KIND_COUNT` 12(19행 — 클래스 단위라 그대로) · 이름 "의뢰 마흔일곱"(24행) · 줄 목록 끝 416행 `return rows` · 도우미 `_attack`(457 — 기본 교전 · 가운데) · `_strike`(464) · `_stagger`(492) · `_dist`(496) · `close` 사전(258행).
- **봇 걸음**(`tests/verify.ps1`): 걸음 → 스크립트 표 128행, 인자 표 488~495행(R09i 걸음), 거름 줄 565행 꼴. `modscore,` 줄은 덧조건이 있으면 저절로 선다(`duel_stats.gd:700~712` — 판당 감점 합 · 감점이 든 판 수). 받아 주기 손 `-Patient`(`hold,` 줄), 대련 손 `-Finisher off`, 붙음 `-CloseFinish -FinishReact 0.25`, 다리 마무리 `-Finisher low`(R09d `r09dlegsstep` 꼴). BACKLOG R09g-3(옛 걸음 `boot*` · `dojo2*` · `town3*`의 띠 글은 "다음에 `verify.ps1`을 건드리는 계획이")이 이 계획에 걸린다.
- **check의 고름**(`tests/impact.psd1`): `duel_hud.gd`는 FullFast, `tests/run_tests.gd` · `impact.psd1` · `verify.ps1`은 **Full**, `data/trials/*` 규칙 39행(Tests · Ui `select`), 새 테스트 파일은 가장 가벼운 샤드(82~87행).
- 번호 자리(쓸 때 Grep): `docs/DECISIONS.md`의 끝은 5225(4852행) — 이 계획은 **5226~**. `tests/`의 `T55[3-9]` 0건 — **T553 · T554**. 스토리 나무(`C:/godot/bravi-096e2`)의 덧조건 판은 R08e의 첫 피 · 부위 판과 `r08a` · `r08c` 시험뿐(게이지 판 0 — Grep `^modifiers = `).

## 목표와 범위

이번 작업으로 확인할 결과:

1. **짝 표가 선다** — 게이지 판 일곱 종류 × 덧조건 일곱 칸이 모두 ○ 또는 ✕(△ 0)이고(5226), 두 트리(`data/commissions` · `data/trials`)의 모든 게이지 판이 덧조건 하나까지 · ○ 짝만 쓴다(T553). ✕ 짝을 얹은 메모리 판은 T553이 실패로 잡는다.
2. **화면 자리** — 덧조건이 선 게이지 판에서만 게이지와 위 왼쪽 패널이 조건 글 밑으로 내려가 겹치지 않는다(높이를 숫자로 — T554). 덧조건 없는 판 · 게이지 없는 판 · 자유 결투는 게이지 `Rect2(20, 128, 310, 18)` · 패널 `Rect2(10, 6, 330, 150)` 그대로이고 UI 찍기 바탕이 모두 같다(새 장 하나만 NEW).
3. **시험 의뢰 셋**(5228) — `r10a_hold_untouched`(받아 주기 + **맞음 금지**) · `r10a_spar_bell`(대련 + 종 전에) · `r10a_seq_close`(차례 + 밀착에서 끝내기). 덧조건 세 종류(금지 · 시간 창 · 밀착)가 게이지 판 세 종류에 하나씩 선다. 대본 채점 줄(T490 — 짝마다 지킴 · 어김, 139 → 147)과 봇 띠(판 길이 30~180초, 짝이 이름뿐이 아님 — 5229).
4. **바뀌지 않음**: 판정 · 뇌 · 이벤트 종류 · 기록 키 0줄(E1 — `duel_scene.gd`는 표시 거름 한 줄뿐, 5233), 진짜 판 · 날 · 일정 파일 0줄. 채점 · 이벤트 골든 · 걷기 골든(`story_walk_*` · `tale_walk_*`) · 통계 층(기존 걸음의 `stat,` 줄) · UI 찍기 바탕이 글자까지 같다.
5. BACKLOG R08e-5가 닫히고(게이지 판에 덧조건을 얹을 화면 자리), R09g-3(옛 걸음의 띠 글)이 주석 셋으로 닫힌다.

범위 밖: 진짜 판에 덧조건을 얹기(R10c), 덤 주문(R10b · R10d), 게이지 판에 덧조건 **둘**(veteran_1 꼴 — E2), 새 덧조건 종류 · 새 감점 셈, 결투 화면의 다른 자리(조준 패널 · 받아넘김 자리 · 시간 줄), 카드(`commission_select.gd`) · 카운터(`counter.gd`)의 글 — 덧조건 하나는 이미 한 줄로 선다, CLAUDE.md(4장 요약이 그대로 참이라 0줄).

## 설계 결정 (임시 — 모두 "메인이 대신 고름"의 폭 안. 번호는 작업 0-1이 다시 본다)

### 5226 짝 표 (E2의 최종 꼴 — △ 0)

○ 연다 · ✕ 막음. **게이지 판에는 덧조건 하나까지**(둘은 첫 피 · 부위의 5172 꼴만). 게이지 없는 본 조건(첫 피 · 부위)은 이 표를 보지 않는다 — 지금 규칙(T523 · T537 · T546 · T547) 그대로.

| 본 조건 \ 덧조건 | 찌르기 금지 | 물러섬 금지 | 맞음 금지 | 버릇 피하기 | 종 전에 | 종 뒤에 | 밀착에서 끝내기 |
|---|---|---|---|---|---|---|---|
| 받아 주기 `HOLD` | ○ | ○ | **○ 시험 ①** | ✕ a | ○ | ✕ b | ○ |
| 차례 `SEQUENCE` | ○ | ○ | ○ | ✕ a | ○ | ○ | **○ 시험 ③** |
| 끌어내기 `PROVOKE` | ○ | ✕ c | ✕ d | ✕ e | ○ | ○ | ○ |
| 대련 `SPAR` | ○ | ○ | ○ | ✕ a | **○ 시험 ②** | ✕ f | ✕ g |
| 무장 해제 `DISARM` | ✕ h | ○ | ○ i | ✕ a | ○ | ✕ f | ✕ j |
| 져 주기 `THROW_UNDETECTED` | ✕ | ✕ | ✕ | ✕ | ✕ | ✕ | ✕ k |
| 관중 앞에서 `FLOURISH` | ✕ | ✕ | ✕ | ✕ | ✕ | ✕ | ✕ l |

○ 스물둘(받아 주기 5 · 차례 6 · 끌어내기 4 · 대련 4 · 무장 해제 3). △를 가른 근거(로드맵 시작안과 달라진 칸은 ★):

- a **버릇 피하기 열 전부 ✕** — 피할 수 있는 버릇은 07(붙어 있음)과 05(연속 막힘 · `reset_on_touched`)뿐이다(`ForbidCondition.avoidable`). 07은 5160 · 5172로 밀착에서 끝내기와 **묶어서만** 쓰니 게이지 판의 "하나까지"와 부딪힌다. 05의 피하는 손은 "빈틈에 스쳐 셈을 끊기"(5136)인데 받아 주기는 그 스침을 먼저 댄 칼로 깎고(★ 받아 주기 △ → ✕ — 본 조건과 덧조건이 같은 스침을 서로 반대로 셈), 대련 · 차례 · 무장 해제는 늘 스치거나 받아넘김 뒤 손을 쳐 셈이 저절로 끊긴다(이름뿐 — W2). 되돌리기 쉬움(칸).
- b 받아 주기 + 종 뒤에 ✕ — 받아 채우기가 이미 "늦게 끝내기"의 손이다(`commissions.md` 47행 "늦게는 스침 · 무너뜨림이 공짜다(받아 주기와 다른 손)"의 거울). 종을 받아 채우기 뒤로 두면 기다리기만 는다.
- c 끌어내기 + 물러섬 금지 ✕ — 시작안 그대로(사연이 이미 "피하지 말고", 피한 반응은 안 셈).
- d ★ 끌어내기 + 맞음 금지 △ → ✕ — 반응을 맞거나 스치면 끌어내기가 이미 그 반응을 안 센다(`commissions.md` 37행). 같은 실수를 두 번 깎는다.
- e 끌어내기 + 버릇 피하기 ✕ — 시작안 그대로(거울).
- f 대련 · 무장 해제 + 종 뒤에 ✕ — 대련은 셋째 무너짐에서, 무장 해제는 정한 수의 칼을 쳐내면 **저절로** 끝나(`check_end`) 늦추는 손이 "치지 않고 기다리기"뿐이다. 수동의 기다림은 재미 쪽이 아니다(원칙 1의 "기분 좋은 손맛").
- g ★ 대련 + 밀착에서 끝내기 △ → ✕ — 대련의 끝은 무너짐 그 자체(마지막 스침)라 A의 가르치는 손 "무너뜨린 뒤 한 걸음 붙어 끝내기"(5132 · T537 ④)가 서지 않고, 무너뜨리는 스침을 밀착에서 넣는 손은 봇도 사람도 잰 적이 없다. 열려면 새 봇 손이 필요 — R10c가 원하면 그때.
- h ★ 무장 해제 + 찌르기 금지 ○ → ✕ — 무장 해제의 손은 받아넘긴 뒤 칼 쪽 상단 베기 하나이고 다른 공격은 셈에 쓸 데가 없다(`graze_penalty` 0, 무너진 상대를 치면 −40). 찌르기를 막아도 손이 그대로 — 이름뿐(W2).
- i 무장 해제 + 맞음 금지 △ → ○ — 받아넘길 틈을 기다리며 받는 동안 맞지 않기는 "피를 보면 감점"(내 유효타)과 다른 축이다. 판이 길어 W3과 같은 걱정이 있으니 R10c가 이 짝을 쓰면 봇 띠를 잰다(그 계획의 몫).
- j ★ 무장 해제 + 밀착에서 끝내기 △ → ✕ — 끝내는 공격이 칼 든 손(상단)이라 R09f ④(상단 과녁의 A는 안 섬 — 5132 · 5178 · 5183)에 걸리고, "무너뜨린 뒤"가 아니다.
- k · l 져 주기 · 관중 앞에서 ✕ — 시작안 그대로(지는 판 · 판마다의 재주가 손을 정함 — R09 E4).

까닭: 손이 달라지는 짝만 연다. 근거가 남지 않는 칸은 ✕로 닫아 두고(되돌리기 쉬움 — 표의 칸 하나 · T553 ③의 기대 수), 판 R13 ①이 ○ 짝의 "다른 손"을 마지막으로 거른다. 표는 `tests/meter_mod_tests.gd`의 상수 하나가 원본이고 문서(`commissions.md`)는 그것을 옮긴다.

### 5227 화면 자리 (E4)

- **덧조건이 하나 이상이고 게이지가 서는 판만** 위 왼쪽의 게이지와 패널을 글 밑으로 내린다: 게이지 y = `max(128, ceil(글 바닥 + METER_GAP))`, 글 바닥 = 50 + 잰 줄 수 × 잰 한 줄 높이, 패널 높이 = 게이지 y + 22(지금 128 → 150과 같은 셈 — 게이지 바닥 아래 10px). `METER_GAP` 4. **줄 높이 상수는 두지 않는다**(v2 — 어림 상수로 놓고 같은 상수로 재면 겹침을 못 잡는다, T1): 줄 수와 한 줄 높이는 조건 라벨이 잰 값(`get_line_count()` · `get_line_height()` + `line_spacing`)이고, 라벨이 아직 안 쟀으면(0 · 트리 밖) 라벨의 글꼴 · 크기 · 폭으로 `AUTOWRAP_WORD_SMART`와 같은 줄바꿈 플래그(`BREAK_MANDATORY | BREAK_WORD_BOUND | BREAK_ADAPTIVE`)의 높이를 대신 쓴다(작업 1-2 `label_lines`). 화면 실측의 어림은 한 줄 약 20.5(R08e playtester "넷째 줄 y 132" · R09f T547 ④ "다섯 줄 바닥 152.5").
- 그 밖의 판(덧조건 없음 · 게이지 없음 · 자유 결투)은 **옮기지 않는다** — 지금 자리를 다시 놓지도 않는다(옮겨 둔 HUD에 다른 판이 오면 그때만 기본 자리로 되돌린다). 그래서 지금의 모든 판 · 모든 UI 장이 한 픽셀도 다르지 않다(두 트리에 게이지 + 덧조건 판이 0이다).
- 한도: 조건 칸 **다섯 줄까지**, 패널 바닥(6 + 높이) **≤ 200**(기록 줄 y 280보다 넉넉히 위, 조용한 구역 x 433 밖). 게이지 판의 본 조건 글은 셋째 줄 안(T75 74)이고 덧조건 글은 한두 줄이라 보통 넷째 줄 — 게이지 y 136 · 패널 바닥 164.
- 글은 바꾸지 않는다 — 덧조건 줄은 카드 · 카운터와 같은 `describe()`(덧조건 하나면 `describe_compact()`가 그대로). 짧은 글로 줄이는 길(E4의 다른 안)은 카드와 화면의 글이 갈라져 버렸다.
- 까닭: 모든 판의 자리를 옮기면 UI 바탕이 다 움직이는데 겹침(R08e-5) 말고는 고칠 까닭이 없다(W6). 되돌리기 쉬움(함수 하나 · `set_commission` 몇 줄).

### 5228 시험 의뢰 셋 (E6 — 받아 주기 + 맞음 금지는 꼭)

| 파일 | 의뢰인 × 상대 · 무대 | 본 조건 | 덧조건 | 고른 까닭 |
|---|---|---|---|---|
| `data/trials/r10a_hold_untouched.tres` | 야경대장 오타비아(`ottavia.png`) × 02 브루노 · `court` | 받아 주기 `blocks_needed` 6 · `early_touch_penalty` 35 · `early_hint` "아직이오" · `ready_text` "이제 치시오" | 맞음 금지 `kind = 2` · `penalty_per` 25 | 맞음 금지가 처음 서는 판(로드맵 #5 "무결의 첫 판"). 브루노는 다리를 두 번 스쳐야 버릇이 나와 받아 채우는 동안 버릇이 끼지 않고, 받아 채운 뒤 무너뜨리러 다리를 스치면 낮게 베어 오니 "다 받은 뒤에도 맞지 말라"가 이어진다. 받아냄 6은 진짜 판(8~10)보다 짧게 — W3 |
| `data/trials/r10a_spar_bell.tres` | 노름꾼 가스파로(`gasparo.png`) × 14 우고 · `alley` | 대련 `topples_needed` 3 · `partial_scores` (0, 25, 50) · `hold_hint` "건드리지 마시오", 자세 칸 `opponent_posture_max` 3 · `opponent_recover_posture` 1(`pair_baker` 꼴) | 종 전에 `kind = 0` · `bell_sec` 60(시작 값 — 5229가 고침) · `miss_penalty` 30 | 대련은 보통 느긋하게 깎는 판(`-Finisher off`)이라 종이 서두름의 손을 더한다. 노름꾼의 내기와 종이 사연으로 이어진다 |
| `data/trials/r10a_seq_close.tres` | 세탁부 넬라(`nella.png`) × 03 로렌초 · `piazza` | 차례 — 몸통 스침(`need_hit` 거짓) → 다리 유효타(참), 감점 칸 기본(25 · 50 · 30) | 밀착에서 끝내기 `miss_penalty` 30 | 끝 부위가 하단(다리)이라 붙음이 선다(5177 · `r09d_close_legs`). 첫 단계 몸통은 시험의 다른 차례 판(칼 든 팔 · 다리)과 겹치지 않는다(T514 ②) |

공통: `base_reward` 40 · `tip_max` 20 · `reputation_effect` 모두 0 · `haggle_min_stars` 2 · 흥정 줄 없음 · 플래그 없음 · 무대 · 그림은 위 표. 사연은 문단 둘 · 280자 안 · 첫 문단에 그 상대의 귀띔 말(02 "다리" · 03 "스치" · 14 "옛 상처" — 같은 상대의 기존 의뢰 `r08c_before_feast` · `washer_ledger` · `r08b_leg_torso`의 귀띔을 어미만 바꿔), 숫자(0~9) 없음. 사연의 초안(구현자가 말 규칙 안에서 다듬는다):

- ① 첫 문단 "야경대장 오타비아요. 퇴역병 브루노가 새로 든 순찰대원들 앞에서 칼 받는 시범을 서 달라 하오. 그 노인은 다리를 두 번 스치면 다리를 베고 위로 치켜 올린다오." / 둘째 문단 "노인의 칼을 여러 번 받아 준 다음에 이기시오. 대원들이 보고 배우게 한 번도 맞지 말고 깨끗이 받아야 하오. 다 받기 전에 먼저 칼을 대도 안 되오."
- ② 첫 문단 "노름꾼 가스파로요. 골목 내기판에서 우고 어른과 대련 한 판에 판돈이 걸렸소. 그 어른은 칼 팔을 세 번 스치면 옛 상처를 감싸고 발목을 벤다 하오." / 둘째 문단 "다치게 하지 말고 스치기만 해서 세 번 넘어뜨리시오. 내기는 종이 울리기 전에 끝나야 내 몫이오. 종 뒤에 넘어뜨리면 판돈이 깎이오."(v2 — "반만"은 실제 셈 `miss_penalty` 30과 어긋났다)
- ③ 첫 문단 "세탁부 넬라예요. 멋쟁이 로렌초가 또 빨래터 다리를 막고 서서 빨래 통을 못 지나가게 해요. 그 멋쟁이는 세 번 스치면 성나 뛰어든대요." / 둘째 문단 "먼저 몸통을 살짝 그어 주세요. 그다음이 다리예요. 다리는 그 전엔 칼끝도 대지 말고요. 마지막엔 무너뜨린 뒤 코앞까지 다가가 다리를 베어야 다리 위 사람들이 다 봐요."

한마디(`success_line` · `decline_line` · `fail_line` · `partial_line`): 5058 · 5175의 꼴 — 해냄은 흠 없음을 단정하지 않고, 부분은 "본 조건의 감점 또는 덧조건 어김"을 함께 덮고(①은 먼저 댄 칼 · 맞음, ②는 넘어뜨린 수 · 종, ③은 차례 · 끝낸 자리), 못 해냄은 감점이 다 깎은 0점까지 덮는다(과녁을 말하지 않음). 숫자 · 팁을 말하지 않는다.

### 5229 값과 봇 띠 (W2 · W3 — 시험이라 띠 밖이어도 막지 않고 고침 한 번 · BACKLOG)

- **받아 주기 + 맞음 금지**: 걸음 `r10ahold`(`-Patient`) · `r10aholdwrong`(`-Patient -Miss 0.1`). 띠: 두 걸음 평균 판 길이 30~180초, `r10ahold` 100점 판 ≥ 30/60, `r10aholdwrong` 감점이 든 판 ≥ 6/60(짝이 이름뿐이 아님). `r10ahold`가 밖이면 `penalty_per` 25 → **15** 한 번(두 걸음 다시) — 그래도 밖이면 15로 두고 BACKLOG · 판 R13 물음. `r10aholdwrong`이 6 아래면 INFO(봇의 막기가 사람보다 곧다 — 짝은 ○ 그대로, 판 R13 ①이 거름).
- **대련 + 종 전에**: 걸음 `r10aspar`(`-Finisher off`) · `r10asparwrong`(`-Finisher off -Miss 0.1`). 종은 5054 그대로 — `r10aspar` 평균 판 길이 L을 5초 단위로 올림(30~120 안), 띠는 지킨 몫(1 − 감점이 든 판/60) 40~70%, 밖이면 ±10초 한 번, 그래도 밖이면 그대로 BACKLOG. 두 걸음 평균 판 길이 30~180초.
- **차례 + 밀착에서 끝내기**: 걸음 `r10aseq`(`-Finisher low` — 모르는 손, 교전에서 끝냄) · `r10aseqstep`(`-Finisher low -CloseFinish -FinishReact 0.25` — 붙음). 띠: 두 걸음 평균 판 길이 30~180초, `r10aseqstep` 감점이 든 판 ≤ 6/60(R09f A 판의 문), `r10aseq` 감점이 든 판 ≥ 30/60(손이 갈림). 봇은 차례를 모른다(`r08barm` 꼴) — 본 조건 평균은 바닥일 뿐이고 문은 덧조건 감점만 본다. **`r10aseqstep`이 문 밖이면 멈춤** → 메인이 고른다(위임): (가) 차례 × 밀착을 ✕로 돌리고 시험 ③의 덧조건을 물러섬 금지로(둘째 문단 · 한마디 고침, T537 ④ 대신 T523 ③ 꼴 "물러서") / (나) 그대로 두고 판 R13에 묻기.
- 값은 클래스 기본값(25 · 30) — 판 R9 · R10 · R13의 거름을 기다린다(BACKLOG R07-5의 보류 값 목록에 맞음 금지 25를 더한다).

### 5230 테스트 넓힘 (지금 단언의 뜻을 짝 표로 옮김)

- T537 ①(`close_avoid_tests.gd:229`): 밀착에서 끝내기 판의 본 조건 = 첫 피 · 부위 **또는 짝 표 ○**. 231~232행은 첫 피 · 부위일 때만 `trial_kinds`에 적는다(차례가 "TARGET_PART"로 잘못 적히지 않게). ③(246~247행)은 그대로.
- T537 ②(271행)는 **그대로** — 버릇 피하기 열은 모두 ✕(5226 a).
- T517 ①(`timed_tests.gd:214`): 본 조건 = 첫 피 · 부위 **또는 짝 표 ○**(지금 허용하던 무장 해제 + 종 뒤에는 ✕가 된다 — 두 트리에 그런 판 0).
- T75(`manuscript_tests.gd:251~254`): 게이지 + 덧조건 판은 건너뛴다(T554 ②가 그 판의 높이를 본다). 252행 주석을 "게이지 판의 덧조건은 T554(R10a 5227)" 꼴로. 지금 트리에 그런 판이 0이라 셈은 그대로.
- T541 ①(관중 앞에서 덧조건 없음)은 그대로 — 짝 표의 ✕ 줄과 같은 뜻.

### 5231 맞음 금지 판의 말 규칙

맞음 금지를 가진 판(두 트리)은 둘째 문단에 "맞지"가 들고 사연에 숫자(0~9)가 없다(T553 ⑤ — 5057 · 5139 꼴). 까닭: 금지마다 의뢰인이 그 까닭을 댄다(R08a 5007의 뜻).

### 5232 옛 걸음의 띠 글 (BACKLOG R09g-3 닫음)

`tests/verify.ps1` 인자 표의 `boot`(185행) · `dojo2`(250행) · `town3`(370행) 줄 바로 위에 영어 주석 한 줄씩: `# R09g-3 (plan R10a decision 5232): this commission was swapped to <provoke|flourish> in R09g; the step stays as a flow baseline (its stat line), the old band was for the target-part condition and is not judged.` 출력 0줄 변화.

### 5233 맞음의 어김 글은 최근 사건 줄로만 (v2 — D1, 5134를 따름)

- `scripts/duel/duel_scene.gd` `_show_breach_note`의 종류 거름(531행)에서 `STRIKE`를 뺀다 — 받아넘김 자리에는 `ATTACK` · `DISTANCE`의 어김 글만 선다. 맞음의 어김 글("금지 어김: 맞음 — -25")은 `duel_hud.gd` `on_event`(670~675행, 0줄)가 지금처럼 최근 사건 줄에 적는다.
- 까닭: 맞은 직후는 이어 베기 · 휩쓸기의 다음 타격(0.55초 뒤 — T113)을 읽는 때라 받아넘김 자리의 글이 그 읽기를 가린다(원칙 4). 버릇 피하기의 어김 글을 같은 걱정으로 최근 사건 줄로만 보낸 5134와 같은 쪽. 내 공격(`ATTACK`) · 내 물러섬(`DISTANCE`)의 글은 내가 움직인 뒤라 그대로 둔다.
- 판정 · 뇌 · 이벤트 종류 · 기록 키 · 셈 0줄(E1과 안 부딪힘 — 표시만). 지금 두 트리에 맞음 금지 판이 0이라 이벤트 골든 · UI 바탕이 그대로다. 되돌리기 쉬움(조건 하나를 다시 넣음).

### 메인이 대신 고름

위 모두 로드맵 5절 · 6절의 위임 폭(시작 값 · 시험 의뢰의 의뢰인 · 상대 · 글 · 클래스 이름 · 짝 표 안의 맞바꿈) 안이다. 시작안의 △ 열하나를 ○ 하나(무장 해제 · 맞음) · ✕ 열로 갈랐고 ○ 하나(무장 해제 · 찌르기)를 ✕로 돌렸다 — 판정 · 셈을 바꾸지 않는 데이터 규칙의 칸이라 묻지 않고, ★ 칸 다섯(받아 주기 · 버릇, 끌어내기 · 맞음, 대련 · 밀착, 무장 해제 · 찌르기, 무장 해제 · 밀착)을 보고서 4번에 알림으로 적는다. 5233은 표시 자리만 바꾸고 5134의 앞선 답을 따르니 위임 안이다.

## 작업 0 (구현 전, 메인 — 그때의 나무에서 다시 본다)

| # | 할 일 | 기록 |
|---|---|---|
| 0-1 | `git -C C:/godot/bravi-r02b log --oneline -3`이 가지 `R10a-meter-modifiers`의 ba5e57b(또는 그 뒤 이 계획의 문서 커밋)인지, ba5e57b와 e7ce258 사이가 문서뿐인지(`git diff --stat e7ce258 ba5e57b`). 번호 자리: `docs/DECISIONS.md`의 `^- 52(2[6-9]|3\d)\.` 0건, `tests/`의 `T55[3-9]` 0건. 모자라면 다음 빈 띠를 Grep으로 | 보고서 1번 |
| 0-2 | 새 이름이 나무에 없는지 Grep(`*.gd` · `*.tres` · `*.ps1` · `*.psd1`): `meter_mod_tests` · `MeterMod` · `PAIRS` · `pair_ok` · `has_meter` · `cond_layout` · `label_lines` · `_apply_cond_layout` · `_layout_pending` · `METER_GAP` · `_top_left_panel` · `_layout_moved` · `r10a_` · `r10ahold` · `r10aspar` · `r10aseq` · `duel-hold-untouched` | 보고서 1번 |
| 0-3 | 근거의 파일:줄을 다시 확인: `duel_hud.gd` 536 · 556~561 · 613~617 · 667~681 · 754~764, `duel_scene.gd` 468~477 · 527~540, `opponent_view.gd` 602~606, `swap_mod_tests.gd` 216~237, `close_avoid_tests.gd` 228~232 · 246~247 · 271, `timed_tests.gd` 213~214, `manuscript_tests.gd` 248~254, `score_script_tests.gd` 18 · 19 · 24 · 258 · 416 · 457~497, `verify.ps1` 128 · 185 · 250 · 370 · 488~495 · 565, `impact.psd1` 38 · 39 · 82~87, `run_tests.gd` 96~105, `ui_shots.gd` 29 · 176~177 · 1075~1080, `docs/rules/commissions.md` 35 · 37 · 38 · 40~48. 줄이 옮겨졌으면 지시문의 줄 번호를 고쳐 넘긴다 | 지시문 |
| 0-4 | 줄 높이의 견줌(v2 — 상수가 없어 값을 고르지 않는다): 마지막 check 기록에서 `INFO T547 ④ 결투 화면 조건 %d줄 · 바닥 %.1f`(R09f — 다섯 줄 · 바닥 약 152.5)를 찾아 (바닥 − 50) ÷ 줄 수를 적고, C1 check 뒤 T554 ③의 INFO(잰 줄 높이 · 잰 길)와 나란히 보고서에 둔다. 0.5 넘게 다르면 보고만 | 5227 · 보고서 2번 |
| 0-5 | 스토리 나무 겹침: `git -C C:/godot/bravi-096e2 log --oneline -3 -- scripts/duel/duel_hud.gd tests/manuscript_tests.gd tests/close_avoid_tests.gd tests/timed_tests.gd tests/score_script_tests.gd tests/verify.ps1 tests/ui_shots.gd tests/impact.psd1 tests/run_tests.gd docs/rules/commissions.md`. 그쪽이 같은 줄을 고쳤으면 HANDOFF 알림 줄에 적는다(합칠 때 행 수 · 목록의 합으로 푼다 — R08g-2). 이 계획은 그 나무를 고치지 않는다 | HANDOFF 알림 |
| 0-6 | T535 ⑨(`close_avoid_tests.gd:160~178`)가 시험 판의 A 상대를 단언에 넣는지 본다 — 넣으면 03 로렌초의 "붙음 중하단"이 마지막 check 기록의 `INFO T535 ⑨`에서 0.10 이상인지(R09f 0-7에서 0.14) | 보고서 2번 |
| 0-7 | `impact.psd1` 82~87행의 샤드 가운데 새 테스트 파일이 들 가장 가벼운 쪽(마지막 `-Full` 기록의 샤드 시간, 없으면 R09 파일들 곁의 C) | 1-6 |

구현자 지시문에 옮길 것(모든 C 공통): Edit로만 고치고 다시 읽지 않는다, 세션 폴더 밖(`C:/godot/bravi-r02b`)의 파일은 고칠 범위를 offset · limit으로 한 번 Read한 뒤 Edit(새 파일 Write는 그대로), `duel_hud.gd`는 30KB가 넘으니 작업 목록에 적은 줄 범위만 읽는다, 로드한 자원을 고치지 않는다(테스트는 `.duplicate(true)` 또는 `.new()`), 이벤트 키는 `ev.get(...)`, 주석은 "왜"만 한 줄, **`duel_core.gd` · `opponent_brain.gd` · `scripts/ai/*` · `scripts/commission/*` · `opponent_view.gd`는 고치지 않고, `duel_scene.gd`는 작업 1-7의 한 줄(과 주석 한 줄)만**(판정 · 뇌 · 셈 0줄 — 고쳐야 할 것처럼 보이면 멈추고 보고), `data/commissions/` · `data/days/` · `data/tales/` · `data/story/`는 0줄, 범위 밖은 보고만. Godot는 돌리지 않는다.

## 작업 목록

### C1 — 화면 자리 · 짝 표 · 테스트 넓힘 (코드 + 테스트, 데이터 0 — 구현자)

| # | 대상 | 할 일 | 확인 |
|---|---|---|---|
| 1-1 | `scripts/duel/duel_hud.gd` 505~525행(필드) · 536행 | `var _top_left_panel: Panel` · `var _layout_moved := false` · `var _layout_pending := false`를 필드 곁에 두고 536행의 `_add_panel(...)` 돌려받은 값을 `_top_left_panel`에 담는다(인자 · 사각형 그대로). 상수 `METER_GAP := 4.0` · `COND_LINES_MAX := 5` · `TOP_LEFT_BOTTOM_MAX := 200.0`을 다른 상수 곁에(Grep `const BIND_WARN_TEXT`) | T73 · T554 ① |
| 1-2 | `duel_hud.gd` 정적 함수 둘(`_place` 둘레, 975행 앞) | `static func has_meter(commission: Commission) -> bool` — `commission`이 null이 아니고 본 조건 가운데 `live_meter(DuelRecord.new())`가 비지 않은 것이 있으면 참. `static func cond_layout(text_bottom: float, moved: bool) -> Dictionary` — `moved`가 거짓이면 `{"meter_y": 128.0, "panel_h": 150.0}`, 참이면 `meter_y = maxf(128.0, ceilf(text_bottom + METER_GAP))` · `panel_h = meter_y + 22.0`. 머리 주석 한 줄: "덧조건이 선 게이지 판만 게이지와 위 왼쪽 패널을 조건 글 밑으로 내린다 — 다른 판은 옛 자리 그대로(R10a 5227, R08e-5)". 셋째 `static func label_lines(label: Label) -> Vector2`(x 줄 수 · y 한 줄 높이) — 라벨이 트리 안이고 `get_line_count() > 0`이면 `(get_line_count(), get_line_height() + get_theme_constant("line_spacing"))`, 아니면(트리 밖 · 0 — 아직 한 프레임도 안 지났거나 폭이 0) 대신 길: 글꼴 `label.get_theme_font("font")` · 크기 `get_theme_font_size("font_size")` · 폭 `label.size.x`(0이면 310) · 플래그 `TextServer.BREAK_MANDATORY \| TextServer.BREAK_WORD_BOUND \| TextServer.BREAK_ADAPTIVE`(라벨의 `AUTOWRAP_WORD_SMART`와 같은 줄바꿈 — v1의 `BREAK_WORD_BOUND \| BREAK_MANDATORY`는 달랐다)의 `get_multiline_string_size(...).y` ÷ `font.get_height(크기)`를 올림(0.01 깎고, 최소 1), 한 줄 높이 = `font.get_height(크기)` + `line_spacing`. 주석 한 줄: "라벨이 아직 안 쟀을 때만 글꼴로 대신 잰다 — 같은 줄바꿈 플래그(R10a 5227)" | T554 ① ② ③ |
| 1-3 | `duel_hud.gd` `set_commission`(613~617행) | 615행 뒤: `var moved := commission != null and not commission.modifiers.is_empty() and has_meter(commission)`. `moved`면 `_apply_cond_layout()`을 부르고 `_layout_pending = true`. 새 `func _apply_cond_layout() -> void` — `var m := label_lines(_condition_label)`, `cond_layout(50.0 + m.x * m.y, true)`의 값으로 `_place(_meter, Vector2.ZERO, Rect2(20, meter_y, 310, 18))` · `_place(_top_left_panel, Vector2.ZERO, Rect2(10, 6, 330, panel_h))`, `_layout_moved = true`. `moved`가 아니고 `_layout_moved`가 참일 때만 두 칸을 옛 사각형(128 · 150)으로 되돌리고 `_layout_moved` · `_layout_pending` 거짓으로. **셋 다 아니면 아무것도 놓지 않는다**(옛 판은 한 줄도 다르게 돌지 않는다). 616행 `_meter.visible = false` 그대로. `refresh`(705행 머리) 한 줄: `if _layout_pending: _layout_pending = false; _apply_cond_layout()` — `set_commission` 때 라벨이 아직 안 쟀으면(대신 길) 첫 화면 갱신(`duel_scene.gd` 456행 `_hud.refresh(core)` — `advance`에서 불림)에서 라벨이 잰 값으로 한 번 다시 놓는다. 옮기는 판에서만 참이라 옛 판은 그대로. 754~764행 게이지 그리기 0줄 | T554 ③ ④ · UI 같음 |
| 1-4 | 새 `tests/meter_mod_tests.gd` | 머리: `const PAIRS := {...}` — 열쇠는 본 조건 이름("HOLD" · "SEQUENCE" · "PROVOKE" · "SPAR" · "DISARM" · "THROW_UNDETECTED" · "FLOURISH"), 값은 ○ 덧조건 열쇠의 배열("THRUST" · "RETREAT" · "TOUCHED" · "HABIT" · "BEFORE" · "AFTER" · "CLOSE") — 5226 표 그대로(✕는 배열에 없음). `static func cond_key(c: CommissionCondition) -> String`(클래스 → 줄 이름, 게이지 없는 본 조건은 ""), `static func mod_key(m: CommissionCondition) -> String`(`ForbidCondition.kind` 0~3 → THRUST · RETREAT · TOUCHED · HABIT, `TimedCondition.kind` 0 · 1 → BEFORE · AFTER, `CloseFinishCondition` → CLOSE), `static func pair_ok(c, m) -> bool`(`PAIRS.get(cond_key(c), []).has(mod_key(m))`). **T553 · T554 · T555**(아래 "테스트" — C1에서는 T553 ⑤ · ⑥과 T554 ③의 시험 판 줄을 빼고 쓴다. C2가 더한다) | T553 · T554 · T555 OK |
| 1-5 | `tests/close_avoid_tests.gd` 228~232행 · `tests/timed_tests.gd` 213~214행 · `tests/manuscript_tests.gd` 250~254행 | 5230 그대로: `const MeterMod := preload("res://tests/meter_mod_tests.gd")`를 각 파일 머리 const 곁에. T537 ① `ok := … or MeterMod.pair_ok(cond, mod)`(그 판의 A `mod`를 넘긴다 — 220~223행 고리에서 담아 둠), 231~232행은 `cond is FirstBloodCondition or cond is TargetPartCondition`일 때만 적음. T517 ① 같은 꼴로 `bell`을 넘김. T75는 `DuelHud.has_meter(commission) and not commission.modifiers.is_empty()`면 `continue`(주석 고침). 실패 글은 그대로 | T537 · T517 · T75 OK |
| 1-6 | `tests/run_tests.gd` 105행 뒤 · `tests/impact.psd1` 38 · 39행 Tests · 82~87행 샤드 | `"res://tests/meter_mod_tests.gd"`를 목록 끝에. `commissions` · `trials` 규칙 Tests에 `'meter_mod_tests'`, 샤드는 작업 0-7이 고른 쪽 끝에 | check 표 점검 OK |
| 1-7 | `scripts/duel/duel_scene.gd` 531행(`_show_breach_note`) | 5233: `if type != DuelRecord.ATTACK and type != DuelRecord.DISTANCE and type != DuelRecord.STRIKE:` → `if type != DuelRecord.ATTACK and type != DuelRecord.DISTANCE:`. 바로 위 주석 한 줄: "맞음(STRIKE) 어김은 받아넘김 자리에 세우지 않는다 — 다음 타격을 읽는 때라 최근 사건 줄로만(R10a 5233, 5134와 같은 쪽)". 다른 줄 0(474행 `_show_attack_note` 길 · `duel_hud.gd` `on_event` 그대로) | T555 · 이벤트 골든 same · UI 같음 |

**C1의 통과 조건**: `check.ps1` `CHECK: OK` — T553(①~④) · T554(①②④ · ③의 메모리 판) · T555 · T537 · T517 · T75 · T73 OK, 다른 테스트 전부 PASS, 골든(이벤트 · 걷기) same, 통계 층 same, **UI SAME 전부**(게이지 + 덧조건 판이 아직 0 — 한 장이라도 다르면 멈춤: 1-3의 "아무것도 놓지 않음"이 샌 것).

### C2 — 시험 의뢰 셋 · 대본 줄 · 찍기 · 봇 걸음 (데이터 + 테스트 — 구현자, 잰 값은 메인)

| # | 대상 | 할 일 | 확인 |
|---|---|---|---|
| 2-1 | 새 `data/trials/r10a_hold_untouched.tres` · `r10a_spar_bell.tres` · `r10a_seq_close.tres` | 5228의 표 · 초안 그대로. 꼴은 `data/trials/r08c_before_feast.tres`(머리 · ext_resource · sub_resource · `modifiers = Array[ExtResource("2_condition")]([...])`), 받아 주기 칸은 `variants/washer_ledger.tres` 10~15행, 대련 칸 · 자세 칸은 `variants/pair_baker.tres` 10~15 · 23~24행, 차례 단계는 `data/trials/r08b_leg_torso.tres`의 `SequenceStep` sub_resource 꼴. 새 uid 없이(ext_resource에 uid를 안 붙인 줄 꼴) | T510 · T514 · T517 · T537 · T553 ⑤⑥ OK |
| 2-2 | `tests/meter_mod_tests.gd` | T553 ⑤ · ⑥, T554 ③의 시험 판 줄(아래 "테스트") | T553 · T554 OK |
| 2-3 | `tests/score_script_tests.gd` 416행 앞 · 18 · 24행 | 아래 "T490 새 줄" 여덟 — 주석 한 줄 "R10a의 게이지 판 덧조건(5228): 본 조건 셈 − 덧조건 감점". `ROW_COUNT` 139 → **147**, 이름의 의뢰 수는 `_rows()`의 다른 경로 수로 다시 셈(어림 마흔일곱 + 셋 = "쉰") | T490 OK |
| 2-4 | `tests/ui_shots.gd` 29행 곁 · 177행 뒤 · 1102~1105행 곁 | `const R10A_HOLD_PATH := "res://data/trials/r10a_hold_untouched.tres"`, `_plan` 끝에 `# 계획 R10a C2: 게이지 판의 덧조건 — 게이지와 패널이 조건 글 밑으로 내려간 결투 화면(결정 5227). 앞 장의 상태를 건드리지 않게 목록 끝에 둔다.` + `["duel-hold-untouched", _duel_hold_untouched]`. 함수는 `_hold_screen(4, R10A_HOLD_PATH)` · 돌려줄 글 "받아 주기 + 맞음 금지의 결투 · 받아냄 4/6 · 조건 넷째 줄 밑의 게이지" | UI: SAME 전부 + NEW 1 |
| 2-5 | `tests/impact.psd1` 39행 `trials` 규칙 Ui | `'duel-hold-untouched'`를 더한다 | check 3 OK |
| 2-6 | `tests/verify.ps1` 128행 · 495행 뒤 · 565행 뒤 · 185 · 250 · 370행 위 | 걸음 → 스크립트 표(128행 끝)에 여섯 `r10ahold` · `r10aholdwrong` · `r10aspar` · `r10asparwrong` · `r10aseq` · `r10aseqstep`. 인자 표(495행 뒤) — 모두 `-Commission <그 판> -Opening 3 -Nine -Runs 60`에 5229의 손. 위에 주석 `# Plan R10a decision 5229: trial gauge boards with one modifier (hold + no touch, spar + before the bell, sequence + close finish); run with -Bots ...; not in the -Stats list.` 거름 줄(565행 뒤) 하나: `@('r10ahold', 'r10aholdwrong', 'r10aspar', 'r10asparwrong', 'r10aseq', 'r10aseqstep') -contains $step` → `'^(stat\|score\|modscore\|hold\|dist),'`. 5232의 주석 셋 | 통계 층 같음 |

**C2 check 뒤 메인의 재기**(문을 지나야 C2 커밋): `check.ps1 -Turn r10a -Bots r10ahold,r10aholdwrong,r10aspar,r10asparwrong,r10aseq,r10aseqstep -Budget 450`. 5229의 띠를 본다 → 종(`bell_sec`)과 맞음 금지의 `penalty_per`는 그 규칙대로 **한 번만** 고치고(구현자에게 `.tres` 한 칸 · T490 줄은 띠가 시각 · 값에 안 묶이게 지었으니 0줄) 같은 명령을 다시. `r10aseqstep`이 문 밖이면 멈춰 (가) / (나)를 메인이 고른다(5229). 잰 수는 C3 보고서 2번.

### C3 — 문서 (메인)

| # | 대상 | 할 일 |
|---|---|---|
| 3-1 | `docs/rules/commissions.md` | 덧조건 단락(40행) 뒤에 새 단락 "**게이지 판의 덧조건**(계획 R10a, 결정 5226~5233)": 짝 표(5226 — 표째로 옮기고 원본은 `tests/meter_mod_tests.gd` `PAIRS`라고 적음), 게이지 판에는 하나까지, 화면 자리(5227), 시험 셋, 맞음 금지의 말 규칙(5231), 맞음의 어김 글은 최근 사건 줄로만(5233 — 버릇 피하기 5134와 같은 쪽). 옛 관례를 고침: 35행 차례 "게이지가 서는 판이라 덧조건을 얹지 않는다(5070 …)" · 37행 끌어내기 "게이지 판이라 덧조건 없음(5070)" · 38행 관중 앞에서 "`modifiers`는 비움(게이지 판 — 5070과 같은 줄)" → "짝 표를 따른다(R10a 5226 — 관중 앞에서는 ✕ 줄)", 43행 맞음 "(칸만 있고 쓰는 의뢰는 아직 없다)" → "시험 `r10a_hold_untouched`가 처음 쓴다 — 진짜 판 0", 44행 밀착에서 끝내기 "본 조건은 게이지 없는 첫 피 · 부위만" → "첫 피 · 부위와 짝 표의 ○", 47행 시간 창 "본 조건은 첫 피 · 부위 · 무장 해제 · 차례만(받아 주기 · 대련 · 져 주기와 함께 두지 않는다)" → "첫 피 · 부위와 짝 표의 ○". 5070은 "R10a 5226이 짝 표로 갈음"이라고만 |
| 3-2 | `docs/DECISIONS.md` 끝 | 5226~5233(위 설계 결정 한 줄씩) + 잰 수 · 고친 값 · ★ 칸의 결정 줄(5234~) |
| 3-3 | `docs/BACKLOG.md` | R08e-5 · R09g-3 닫음(취소선 + "R10a 5227 · 5232"). 새 줄 R10a-N: 판 R13의 재료(시험 셋 — 물음 ①②), T554 ⑤ INFO의 카드 넷째 줄이 되는 ○ 합성 짝(R10c가 고를 때 봄), 띠 밖으로 남은 값(있으면), R07-5 보류 값 목록에 맞음 금지 25(또는 15) |
| 3-4 | `docs/PROGRESS.md` 끝 · `docs/reports/R10a-meter-modifiers.md` · `docs/HANDOFF.md` 규칙 갈래 문단 | 보고서(CLAUDE.md 10장 다섯 칸, 2번에 C1 · C2의 check 요약과 봇 수), PROGRESS 한 문단, HANDOFF 규칙 갈래 문단 → "다음은 R10b(조건 협상 ㄱ — 덤 주문의 틀)" + 스토리 알림 줄(아래 절). R10b는 같은 번호 R10의 덧계획이라 `/clear` 없음(200k 넘으면 이 커밋 자리에서 끊음) |

커밋: C0(이 계획 — 검토 통과 뒤) → C1 → C2(재기의 문을 지난 뒤) → C3. R10a → R10b는 같은 번호라 계획 끝의 `-Full`은 없어도 되지만, C1 · C2가 `run_tests.gd` · `impact.psd1` · `verify.ps1`을 고쳐 고름이 이미 Full이다(5229의 봇 걸음은 `-Bots`로만).

## 테스트 (`tests/meter_mod_tests.gd` — T553 · T554 · T555, 남는 번호 T556~)

**T553 — 게이지 판의 덧조건 데이터 규칙(두 트리, 5226 · 5231)**

- ① 두 트리(`CommissionLibrary.load_tree` — `res://data/commissions` · `res://data/trials`)의 판 가운데 `DuelHud.has_meter(c)`가 참인 판은 덧조건 ≤ 1.
- ② 그 덧조건이 있으면 `pair_ok(본 조건, 덧조건)` — 실패 글 "[② <파일>] <본 조건> × <덧조건>은 짝 표의 ✕". INFO 줄: 두 트리 각각의 게이지 + 덧조건 판 수(진짜 트리 0, 시험 3 — C1에선 0).
- ③ 표 자체: `PAIRS`의 열쇠가 줄 일곱과 같고, 값이 열 이름 안에 있고, ○ 수 == **22**, `THROW_UNDETECTED` · `FLOURISH` 줄은 빈 배열, 어느 줄에도 "HABIT"이 없다(5226 a — 표가 몰래 바뀌면 여기서 걸린다).
- ④ 음의 경우(메모리, `.new()`만): `HoldCondition` + `TimedCondition` 늦게, `SparCondition` + `CloseFinishCondition`, `ProvokeCondition` + 맞음 금지, `DisarmCondition` + 찌르기 금지를 얹은 판 넷 — 각각 ②의 판정 함수(①②를 판 하나에 하는 도우미로 뽑는다)가 실패 글을 낸다. 같은 꼴로 `HoldCondition` + 맞음 금지 + 찌르기 금지(둘)는 ①이 실패 글을 낸다. ○ 짝 하나(`HoldCondition` + 맞음 금지)는 글 0.
- ⑤ (C2) 맞음 금지를 가진 판(두 트리)은 둘째 문단에 "맞지", 사연에 숫자 없음.
- ⑥ (C2) 시험 쪽 `r10a_` 판이 셋이고, 본 조건이 받아 주기 · 대련 · 차례 하나씩, 덧조건 열쇠가 금지(TOUCHED) · 시간 창(BEFORE) · CLOSE 하나씩.

**T554 — 화면 자리(5227)**

**잼**(②③ 공통, v2 — T1): 테스트 쪽 함수 `_measure(label: Label) -> Vector2`(x 줄 수 · y 한 줄 높이)를 `tests/swap_mod_tests.gd` 221~230행(T547 ④)과 **같은 길로** 따로 쓴다 — `get_line_count()`가 0보다 크면 `get_line_height() + line_spacing`, 0이면 `get_theme_default_font().get_multiline_string_size(...)`의 높이를 줄 수로 나누고 `line_spacing`을 더한다. HUD의 `label_lines` · `cond_layout`의 상수를 쓰지 않는다(같은 식을 거꾸로 적는 단언은 늘 참이다). 잰 바닥 = 50 + x × y. INFO에 잰 길(라벨 / 글꼴)을 함께 적는다.

- ① 순수 셈: `DuelHud.cond_layout(b, false)` == `{meter_y 128, panel_h 150}`(b = 70 · 110 · 190 모두), `cond_layout(110.0, true)` == 128 · 150(셋째 줄 바닥 어림까지는 안 움직임), `cond_layout(132.0, true)` == 136 · 158, `cond_layout(132.4, true).meter_y` == 137(올림). `label_lines`는 트리 밖 라벨(`Label.new()`, 폭 310, 16pt, `AUTOWRAP_WORD_SMART`, 두 문단 글)에서 x ≥ 2 · y > 0(대신 길이 0을 안 돌려줌).
- ② 높이(씬에서 잼 — 판마다 씬을 새로 띄우지 않고 ③의 C1 씬 하나의 HUD에 `set_commission(c)`을 차례로 하고 판마다 `advance(1.0 / 60.0)` 한 번 뒤 `_measure(_condition_label)`): ⓐ 두 트리의 게이지 + 덧조건 판 전부와 ⓑ **○ 짝마다의 합성 판**(메모리 — 본 조건은 그 클래스의 두 트리 판 가운데 `describe()`가 가장 긴 것의 `.duplicate(true)`, 덧조건은 그 열에서 글이 가장 긴 꼴: 금지는 그 `kind` · `penalty_per` 25, 시간 창은 `bell_sec` 120 · `miss_penalty` 50, 밀착은 30). 각 판: 잰 줄 수 ≤ `COND_LINES_MAX`(5), **잰 바닥 + `METER_GAP` ≤ `_meter.position.y`**, **`_meter` 바닥(`position.y + size.y`) ≤ 패널 바닥(`_top_left_panel.position.y + size.y`)**, 패널 바닥 ≤ `TOP_LEFT_BOTTOM_MAX`(200). INFO: 합성 판마다 잰 줄 수 · 잰 바닥 · 게이지 y · 패널 바닥 · 잰 길. 다 돌면 그 HUD는 버린다(`cleanup_live` — ③의 단언과 섞지 않게 ③은 씬을 새로 띄운다).
- ③ 씬(`_spawn` 꼴 — `swap_mod_tests.gd:217~218` 그대로, `advance(1.0 / 60.0)` 한 번): **C1** — `variants/close_baker.tres` 사본 + 맞음 금지(메모리)를 띄우면 게이지가 보이고, `_measure(_condition_label)`로 잰 바닥 + `METER_GAP` ≤ `_meter.position.y`, `_meter` 바닥 ≤ 패널 `PanelTopLeft`(`_top_left_panel`) 바닥, 패널 `size.y` == `_meter.position.y` + 22, 패널 바닥 ≤ 200. INFO `T554 ③ 잰 줄 %d · 줄 높이 %.1f · 바닥 %.1f · 게이지 y %.0f · 길 %s`(작업 0-4가 T547 ④와 견줌). **옛 자리 그대로**: `close_baker` 사본(덧조건 없음) · `data/trials/r08a_no_thrust.tres` 사본(게이지 없음) · 자유 결투(null)에서 `_meter` 사각형 == `Rect2(20, 128, 310, 18)`, 패널 == `Rect2(10, 6, 330, 150)`. **C2** — 시험 셋을 띄워 같은 단언.
- ④ 다시 놓기: 한 HUD에 ③의 덧조건 판 → 덧조건 없는 판 차례로 `set_commission`하면 둘째 뒤 옛 사각형으로 돌아온다(`_layout_moved` 거짓).
- ⑤ 카드(INFO + 문): 두 트리의 게이지 + 덧조건 판은 `SelectScript.condition_lines(c) <= SelectScript.COND_LINES`(문 — 시험 셋은 T510 ⑤도 본다). ②ⓑ의 합성 판은 줄 수만 INFO(넷째 줄이 되는 ○ 짝을 R10c가 고를 때 본다 — BACKLOG R10a-N).

②ⓑ가 ○ 짝 하나라도 다섯 줄 · 바닥 200을 넘으면 C1을 멈추고 보고 — 메인이 그 칸을 ✕로 돌리거나(위임, 5226의 칸) 한도를 고른다.

**T555 — 어김 글의 자리(5233, C1 — 메모리 판만)**

씬 하나(`_spawn` 꼴): `data/trials/r08a_no_thrust.tres`의 `.duplicate(true)`에 모자란 덧조건만 `.new()`로 더해(이미 있는 찌르기 금지는 그대로) 금지 셋(찌르기 · 멀리로 물러섬 · 맞음, `penalty_per` 25)을 갖게 하고 `advance(1.0 / 60.0)` 한 번. 받아넘김 자리 글은 `duel.get("_opponent_view")`의 `_deflect_text`(`opponent_view.gd:605`)로 보고, 매 경우 앞에 `""`로 비운다. 이벤트 사전은 `tests/modifier_tests.gd`의 `_attack` · `_strike` 도우미 꼴(또는 `score_script_tests.gd` 457 · 464행)로 만들고, `duel_hud.gd` `_describe`가 읽는 키가 모자라 오류가 나면 `duel_core.gd`가 그 이벤트에 싣는 키(Grep `DuelRecord.STRIKE` — 500~541행 둘레)를 더한다.
- ① 맞음: `STRIKE`(`result` HIT, `posture_loss` 1) — 맞음 금지의 `breach_note(ev)`가 비지 않음(거름이 까닭임을 못 박음), `duel.call("_show_breach_note", ev)`가 **거짓**, `_deflect_text`가 `""` 그대로. 같은 이벤트로 `hud.call("on_event", ev)` 뒤 `hud.get("_log")`의 마지막이 `"금지 어김: " + breach_note(ev)`(최근 사건 줄에는 선다).
- ② 찌르기: `ATTACK`(`direction` CENTER) — `_show_breach_note`가 **참**, `_deflect_text` == 찌르기 금지의 `breach_note(ev)`(지금 글 그대로).
- ③ 물러섬: `DISTANCE`(`distance` FAR, `by` "player") — 참, `_deflect_text` == 물러섬 금지의 `breach_note(ev)`.
- ④ 막힌 맞음: `STRIKE`(`result` BLOCKED, `posture_loss` 0) — 어김이 아님, 거짓 · `_deflect_text` `""`.

**T490 새 줄**(`tests/score_script_tests.gd`, `close`는 258행의 것, 시간은 띠가 종 · 값의 고침에 안 묶이게 고름)

| 판 | 대본 | 이벤트 | 끝 | 띠 |
|---|---|---|---|---|
| `r10a_hold_untouched` | 해냄 | `_strike(BLOCKED)` 여섯(3.0 + 2.0 × i) → `_attack(16.0, HIT, TORSO)` | 조건 · 마지막에 끝 | 100 · 100 |
| 〃 | 한 번 맞음 | 막힘 셋 → `_strike(9.0, SR.GRAZE, {"posture_loss": 1})` → 막힘 셋 → `_attack(18.0, HIT, TORSO)` | 〃 | 100 − p(p = 그때의 `penalty_per`) → `[75, 85]` |
| 〃 | 먼저 대고 맞음 | 막힘 → `_attack(4.0, GRAZE, TORSO)` → 막힘 둘 → `_strike(10.0, SR.GRAZE, {"posture_loss": 1})` → 막힘 셋 → `_attack(20.0, HIT, TORSO)` | 〃 | 65 − p → `[40, 50]` |
| `r10a_spar_bell` | 창 안 | `_attack(2.0, GRAZE, TORSO)` · `_stagger(5.0)` · `_stagger(12.0)` · `_stagger(19.0)`, elapsed 20.0 | 〃 | 100 · 100(종은 30 이상) |
| 〃 | 늦음 | `_stagger(40.0)` · `_stagger(80.0)` · `_stagger(124.0)`, elapsed 125.0 | 〃 | 70 · 70(종은 120 이하) |
| `r10a_seq_close` | 해냄 | `_attack(4.0, GRAZE, TORSO)` · `_dist(6.0, CLOSE)` · `_attack(8.0, HIT, LEGS, close)` | 〃 | 100 · 100 |
| 〃 | 교전 | `_attack(4.0, GRAZE, TORSO)` · `_attack(8.0, HIT, LEGS)` | 〃 | 70 · 70 |
| 〃 | 차례 어김 + 교전 | `_attack(3.0, GRAZE, LEGS)` · `_attack(5.0, GRAZE, TORSO)` · `_attack(8.0, HIT, LEGS)` | 〃 | 45 · 45(75 − 30) |

(받아 주기 줄의 띠를 넓힌 까닭: 5229가 `penalty_per`를 25 → 15로 한 번 옮길 수 있다 — 옮긴 뒤 띠를 좁혀 `[75, 75]` · `[40, 40]` 또는 `[85, 85]` · `[50, 50]`으로 C2 안에서 고친다.)

## 확인

믿는 바탕: `k1-8227b31`(R09i 끝의 `-Full -Long` OK — 결정 5220). 모든 명령은 `C:/godot/bravi-r02b`에서 메인이 **전경으로**, `PARTIAL`이면 같은 명령을 다시(캐시에서 이어 감).

```
powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn r10a -Budget 450
```

- **C1 뒤**: 고름이 Full(`run_tests.gd` · `impact.psd1`) — `PARTIAL`이 한두 번 날 수 있다. 기대 요약: `CHECK: OK`, 테스트 전부 PASS(T553 ①~④ · T554 ①②③④ · T555 · T537 · T517 · T75 · T73 · T510 · T541 포함 — 고름에 없으면 같은 명령에 `-Tests meter_mod,close_avoid,timed,manuscript,stage,modifier,flourish`), 이벤트 골든 · 걷기 골든 **same**, 통계 층 **same**, **UI `SAME` 전부(`DIFF 0 · NEW 0`)**. UI가 한 장이라도 다르면 멈춤(5227의 "옛 판은 아무것도 놓지 않음"이 샌 것 — 또는 5233의 거름이 지금 판의 `ATTACK` · `DISTANCE` 글을 건드린 것). T554 ②의 INFO 줄(합성 ○ 짝의 줄 수 · 바닥 · 잰 길)과 ③의 INFO를 보고서에 옮긴다.
- **C2 뒤**: 같은 명령. 기대: `CHECK: OK`, T553 ⑤⑥ · T554 ③(시험 셋) · T490(147줄) · T510 · T514 · T517 · T537 · T541 · `habit_tests`(`_hint_problems`) · `practice_screen_tests` OK, 골든 same, 통계 층 same(새 걸음은 `-Stats` 밖), **UI `SAME` 전부 + `NEW 1`(`duel-hold-untouched`)**. 새 장은 메인이 화면에 띄우지 말고 그림 판정 하위 에이전트(`sonnet`, 새로)에게 경로와 볼 것 — "조건 글 넷째 줄(맞기 금지 · 한 번에 -25)과 '받아냄 4/6' 게이지가 겹치지 않는다 · 게이지가 패널 안 · 패널 바닥이 기록 줄 위 · 글 잘림 없음" — 을 주고 판정 줄만 받는다. 통과면 그 장을 바탕에 올린다(그때의 바탕 쓰기 길 — `tests/run_ui_shots.ps1` 머리 주석 27~28행의 `-Baseline`).
- **C2 재기**: `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn r10a -Bots r10ahold,r10aholdwrong,r10aspar,r10asparwrong,r10aseq,r10aseqstep -Budget 450` — 5229의 띠(줄: `stat,` 평균 판 길이 · `score,` 100점 판 · `modscore,` 감점이 든 판 · `hold,` · `dist,`). 값을 고쳤으면 같은 명령과 기본 명령을 다시.
- **C3 뒤**: 문서만이라 `check.ps1`이 Godot 0회(Ignore)로 OK. 묶음의 `-Full -Long`은 로드맵대로 R10e 끝.

**창에서만 보이는 것 — playtester에게 맡길 목록**(메인은 사용자가 청할 때만 띄운다. 높이는 T554가 숫자로 재고 새 장은 그림 판정이 보니 이것 없이도 닫는다):

1. `r10a_hold_untouched`를 연습 화면에서 고른 결투: 조건 글 넷째 줄과 게이지 · 자란 패널이 겹치지 않고 상대 그림을 가리지 않는다.
2. 같은 판에서 일부러 한 번 맞는다: 받아넘김 자리에는 글이 서지 않고 왼쪽 최근 사건 줄에 "금지 어김: 맞음 — -25"가 선다(5233 — T555가 헤드리스로 이미 본다. 창에서는 그 줄이 눈에 띄는지만).
3. `r10a_spar_bell`: 시간 줄의 "종까지 N초"와 "무너뜨림 k/3" 게이지가 함께 읽힌다.
4. `r10a_seq_close`: 조준 덧말 "밀착 밖에서 끝내면 -30"과 차례 게이지 글("0/2 다음 몸통 스침")이 함께 선다.

손맛(짝마다 "다른 손"인가 · 덧조건을 결투 중에 잊나)은 판 R13 ① ②의 몫 — 이 계획은 묻지 않는다.

## 스토리 갈래에 알릴 파일 (`C:/godot/bravi-096e2` — 읽기만 했다, 메인이 HANDOFF 알림 줄로)

- **규칙**: 2막의 새 판이 게이지 판(받아 주기 · 차례 · 끌어내기 · 대련 · 무장 해제)에 덧조건을 얹으려면 짝 표(`tests/meter_mod_tests.gd` `PAIRS` — `docs/rules/commissions.md` 새 단락)의 ○만, 하나까지. 져 주기 · 관중 앞에서는 덧조건 없음 그대로. T553이 두 트리를 본다 — 공용에 들면 그쪽 판도 걸린다(지금 그쪽 덧조건 판은 첫 피 · 부위뿐이라 0건).
- `scripts/duel/duel_hud.gd` — 필드 셋 · 상수 셋 · 정적 함수 셋 · `_apply_cond_layout` · `set_commission` 몇 줄 · `refresh` 머리 한 줄(덧조건이 선 게이지 판이 없으면 한 줄도 다르게 돌지 않는다). 그림 갈래(G — `opponent_view.gd`)와는 겹치지 않는다.
- `scripts/duel/duel_scene.gd` 531행 — 맞음의 어김 글은 최근 사건 줄로만(5233). 2막에서 맞음 금지를 쓰는 판도 받아넘김 자리에 글이 안 선다.
- `tests/score_script_tests.gd`(`ROW_COUNT` 139 → 147 · 이름의 수) · `tests/verify.ps1`(걸음 여섯 · 거름 줄 하나 · 주석 넷) · `tests/run_tests.gd`(목록 한 줄) · `tests/impact.psd1`(규칙 둘의 Tests · Ui, 샤드 한 줄) · `tests/ui_shots.gd`(장 하나 · 상수 하나) — 합칠 때 행 수 · 목록의 합으로 푼다(R08g-2).
- `tests/close_avoid_tests.gd`(T537 ①) · `tests/timed_tests.gd`(T517 ①) · `tests/manuscript_tests.gd`(T75) — 단언이 짝 표만큼 넓어졌다. 그쪽이 같은 줄을 고쳤으면 넓힌 꼴 위에서 다시 맞춘다.
- `docs/rules/commissions.md` 35 · 37 · 38 · 40~47행 둘레.

## 위험

- **R1 줄 높이** — v2는 어림 상수를 두지 않고 라벨이 잰 값으로 놓으며, T554 ② ③은 T547 ④와 같은 길(테스트 쪽 따로 쓴 잼)로 실제 바닥과 게이지 y를 견준다. 남는 위험 둘: (ㄱ) 헤드리스에서 라벨이 0을 돌려주면 HUD와 테스트 둘 다 글꼴 대신 길로 재는데 두 길의 줄 수 셈이 다르다(HUD는 높이 ÷ 글꼴 높이, T547 ④ 꼴은 줄바꿈 수 — 바닥은 둘 다 높이 기준이라 크게 안 갈린다). INFO의 잰 길이 "글꼴"이면 보고서에 적고, 창의 실제 배치는 C2의 새 UI 장과 그림 판정 하위 에이전트가 본다(창의 확인은 playtester 목록 1). (ㄴ) `set_commission` 때 대신 길로 놓은 자리가 첫 `refresh`에서 한 번 더 바뀐다(`_layout_pending`) — 옮기는 판에서만, 첫 프레임 안이라 눈에 안 띈다.
- **R2 받아 주기 + 맞음 금지가 너무 엄격(W3)** — 받아 채우는 동안 맞음마다 −25면 70점 아래로 몰릴 수 있다. 받아냄 6(진짜 판보다 짧게)으로 시작하고, 깨끗한 손 봇의 100점 판이 30/60 아래면 15로 한 번 옮긴다(5229). 시험이라 그래도 밖이면 막지 않고 판 R13에 묻는다.
- **R3 맞음의 어김 글이 읽기를 가림(원칙 4)** — 맞음 금지는 처음 쓰여 `_show_breach_note`의 `STRIKE` 길이 처음 선다: 맞는 순간 받아넘김 자리에 "맞음 — -25"가 서고, 이어 베기 · 휩쓸기면 0.55초 뒤 다음 타격이 온다(T113 — 자리는 예비 동작 시작에 다 보였지만 글이 그 위에 앉을 수 있다). 버릇 피하기는 같은 걱정으로 어김 글을 최근 사건 줄로만 보냈다(5134). **v2는 이 계획 안에서 같은 답을 쓴다**(5233 — 작업 1-7, `_show_breach_note`의 종류 거름에서 `STRIKE`를 뺌, 표시만이라 E1과 안 부딪힘, T555가 지킴). 남는 것: 맞음의 어김을 최근 사건 줄만으로 알아채는지(덧조건을 결투 중에 잊나)는 판 R13 ②가 본다 — 못 알아채면 그때 받아넘김 자리 밖의 다른 자리를 고른다.
- **R4 이름뿐인 짝(W2)** — ○ 스물둘 가운데 봇으로 잰 것은 시험 셋뿐이다. 나머지는 근거 글로 열었고 R10c가 진짜 판에 쓸 때 그 짝의 봇 띠를 잰다(로드맵 R10c 줄 "게이지 판의 새 짝은 봇 띠"). 판 R13 ①이 마지막 거름.
- **R5 차례 + 밀착의 봇 문** — 봇이 차례를 몰라 다리를 먼저 스치거나 일찍 다리 유효타로 끝낼 수 있다. 문은 덧조건 감점만 보니 본 조건 바닥과 상관없지만, `r10aseqstep`이 문 밖이면 멈춰 메인이 고른다(5229 (가) / (나)).
- **R6 Full 고름** — C1 · C2가 Full 파일을 고쳐 check가 길다(`-Budget 450`에서 `PARTIAL` 두셋). 캐시로 이어 가면 된다.

## 사용자 결정 필요

없음. 시작 값 · 시험 의뢰의 의뢰인 · 상대 · 글 · 클래스 이름 · 짝 표 안의 맞바꿈 · 맞음의 어김 글 자리는 위임 안에서 정했다(5226~5233).

알림(묻지 않음 — 보고서 4번에 한 줄씩):
- 짝 표의 ★ 칸 다섯: 받아 주기 × 버릇 피하기, 끌어내기 × 맞음 금지, 대련 × 밀착에서 끝내기, 무장 해제 × 밀착에서 끝내기는 △ → ✕, 무장 해제 × 찌르기 금지는 ○ → ✕(이름뿐). 판 R13의 답으로 다시 열 수 있다.
- 판 R13(사용자 직접)의 꼭 볼 판에 이 계획의 시험 셋이 든다 — R10b의 덤 주문 시험과 함께(로드맵 7절). `r10a_hold_untouched`에서는 맞아도 받아넘김 자리에 글이 안 서고 왼쪽 최근 사건 줄에만 선다(5233) — 판 R13 ②에서 그 줄로 어김을 알아채는지 함께 본다.
