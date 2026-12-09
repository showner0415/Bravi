# R08c — 시간 창 (늦게 · 빨리)

- 계획 번호: R08c (로드맵 `docs/plans/R08-quest-variety-roadmap.md` v3의 셋째 덧계획)
- 버전: v2 (2026-12-09)
- 검토 이력: v1 — design APPROVE, tech REVISE(T1 — 5031 늦게 쪽 종 옮기기의 방향). v2 — T1 대응(5031 · 2-6 · T490 새 줄 머리 · R3, 표시 "[T1]"), 비차단 반영(T516 ⑩ preload · T490 "일찍" · T518 ④ 옛 글은 INFO · BACKLOG R08c-1 물음 · playtester 덤 줄)
- 개발 단계: 6단계 뒤 규칙 갈래 · 퀘스트 다양화(CLAUDE.md 9장 "진행 중 ②"). 단계를 넘지 않는다.
- 작업 나무: `C:\godot\bravi-r02b`, 가지 `R08c-timed`(공용 `stage6-content` 68452ab에서 냄)
- 근거
  - 로드맵 2절 꼴 6(늦게 — "종이 울리기 전에 피를 보면 내기가 무효", 스침 · 무너뜨림은 허락, 받아 주기와 다름, 종은 30~120초) · 꼴 7(빨리 — 런지 · 밀착의 위험을 지는 손, 빈틈의 운은 봇 `score,` 줄로), 87행(R08c = 6 · 7, 받아 주기와 겹치지 않게), 246행(파일 · 확인), D1 · D2(덧조건은 판을 끝내지 않고 감점만), D4(판정 · 뇌 · 새 이벤트 0), D5(시험 의뢰는 `data/trials/`), D6(봇 `score,` 줄은 `Commission.evaluate`를 탄다 — "모르고 쳐도 되는 비율"), D7(조합 열쇠), W1(어김을 누르기 전에 알 수 있어야), W2(빨리와 빈틈의 운), 결정 2201 · 2209.
  - 위임(로드맵 210행 · R08a · R08b와 같음): 값 · 시험 의뢰의 의뢰인 · 상대 · 글 · 클래스 · 칸 이름은 메인이 대신 고른다(아래 표의 모든 줄). 손맛은 판 R8.
  - 지금 코드에서 확인한 것(이 계획을 쓸 때 읽음)
    - **판이 끝난 시각**: `duel_core.gd:845~854` `_end`가 `record.elapsed = time` · `record.end_reason`을 적는다. 의뢰가 있으면 판을 끝내는 것은 `_check_conditions`(`:833~842`)의 `check_end`뿐이고 사유는 `EndReason.CONDITION`(`duel_types.gd:21` — NONE · PLAYER_DEFEATED · OPPONENT_HIT · TIME_UP · CONDITION). 공격이 판정된 그 걸음에 조건을 보므로 끝낸 공격의 `t`와 `elapsed`가 같다.
    - **덧조건 틀**(R08a): `Commission.evaluate`(`commission.gd:68~82`) = 본 조건 평균 − 덧조건 `penalty` 합(바닥 0, 본 조건 0이면 그대로). 덧조건의 가상 함수 넷(`commission_condition.gd:59~76` — `penalty` · `breach_note` · `warning_now` · `forbids_retreat`). 덧조건은 코어에 가지 않는다 — `live_meter` · `stagger_hint` · `attack_note`는 본 조건(`core.conditions`)에서만 읽힌다(`duel_hud.gd:741~751`, `opponent_view.gd:588`, `duel_scene.gd:514~520`).
    - **화면이 덧조건을 읽는 자리**: 조준 덧말 `DuelHud.modifier_warning`(`duel_hud.gd:640~651` — `warning_now(direction, distance)`, 시각을 받지 않는다), 최근 사건 줄(`:657~662` — `breach_note`면 "금지 어김: …"), 받아넘김 자리(`duel_scene.gd:498~511` — ATTACK · DISTANCE · STRIKE만). END 이벤트에 덧조건 글을 세우는 자리는 없다.
    - **시간 줄**: `duel_hud.gd:709` `_time_label.text = "남은 시간 %.1f초 · 경과 %.1f초" % [maxf(core.rules.time_limit - core.time, 0.0), core.time]`. 자리 `:565` — 오른쪽 위, `Rect2(-380, 9, 360, 26)`, 글자 20, 오른쪽 맞춤(줄바꿈 없음). 결과 창은 "결투 시간 %.1f초"(`result_panel.gd:73`).
    - **연습 목록**: `commission_select.gd:22` `LIST_ROWS := 5`, 줄 단추는 지금 쪽의 것만 지어진다(`:336~338` — 이름 `CommissionPick<전체 번호>`). 시험 의뢰는 파일 이름 차례로 맨 앞(`:161 · 176`). 지금 시험 넷 → 여섯이면 **여섯째가 2쪽으로 넘어간다**. `practice_screen_tests.gd` T511(`:726~735`)은 `CommissionPick%d`를 **고르기 전에** 찾으므로 2쪽의 여섯째를 못 찾아 깨진다(고침이 C2에 든다).
    - **조합 열쇠**: `chain_tests.gd:465~473`(과 같은 꼴의 두 벌)이 덧조건 스크립트 이름에 `get("kind")`를 붙인다 → 새 덧조건이 `kind` 칸을 가지면 열쇠가 저절로 갈린다(테스트 0줄).
    - **시험 의뢰 검사**: `modifier_tests.gd` T510 — ①의 덧조건 단언은 `r08a_`만(`:297`), ②는 같은 이름 · 같은 그림의 진짜 의뢰(상대는 보지 않음), ③ 귀띔(`habit_tests.gd:595` 낱말 표 — 02 "다리", 05 "꾸짖"), ⑤ 카드의 사연 ≤ 7줄 · 조건 글 ≤ 3줄(`COND_LINES`), ⑦은 `ForbidCondition` 종류만 본다.
    - **대본 줄**: `score_script_tests.gd` `ROW_COUNT` 61 · `KIND_COUNT` 8, `_row(…, elapsed := -1.0)`(빠지면 마지막 `t` + 1), `_record`가 `elapsed` · `end_reason`을 채운다, `_kind`(`:294~311`).
    - **봇**: `tests/verify.ps1` 121행(걸음 → 스크립트), 405~410행(R08a · R08b 걸음), 466~467행(줄 거름). `-Tier last`(130행) · `-Counter arm`(163행)이 있다. `modscore,` 줄(`duel_stats.gd:598~603`)이 판 수 · 본 조건 평균 · 덧조건 감점 판당 · 감점이 든 판을 낸다.
    - 상대: 02 브루노(단 여덟 — `tier_2`~`tier_8`), 05 아고스티노(단 여섯), 둘 다 자세 9 · 무너짐 1.5초. 진짜 짝: `variants/guild_hat.tres`(길드장의 아들 마테오 × 브루노, `matteo.png`, 무대 `court`), `chains/dojo_3.tres`(대금업자 비토리오 × 아고스티노, `vittorio.png`, 무대 `piazza`) — 둘 다 로드맵 5-2가 R08e에서 시간 창으로 바꿀 판이다.
    - 봇 바탕의 판 길이(이 계획을 쓸 때 본 수): `oncehat`(브루노 7단 · 모자) 71.2초, `dojo3`(아고스티노 6단 · 몸통 · 자세 7) 45.5초. 첫 피(몸 어디든 · 자세 9 · 1단)의 봇 판 길이는 재지 않았다 — C2가 잰다.

## 목표와 범위

이번 작업으로 확인할 결과:

1. 새 덧조건 `TimedCondition`이 **판을 끝낸 시각**을 종과 견줘 감점한다 — 빨리(종 전에 끝내기)는 종을 넘겨 끝내면, 늦게(종 뒤에 끝내기)는 종 전에 끝내면 한 번 깎인다. 판정 · 뇌 · 이벤트는 0줄.
2. 결투 화면의 시간 줄이 시간 창 판에서만 "경과" 대신 **"종까지 N초" → "종 울림"**을 말한다. 덧조건 없는 판 · 금지 판의 시간 줄은 글자까지 그대로.
3. 연습 화면 의뢰 목록 맨 앞의 시험 줄이 넷에서 여섯(1쪽 다섯 · 2쪽 하나)이 되고, 고르면 카드 · 결투 · 결과가 선다. 연습 화면 코드는 0줄.
4. 빨리 판의 "모르고 쳐도 종 전에 끝나는 비율"을 1단 · 마지막 단에서 봇으로 재고, 늦게 판의 바탕(어김이 얼마나 잦은가 · 판 길이)을 잰다 — 수는 판 R8에 묻는다.
5. 시간 창 아닌 기존 의뢰 124판과 R08a · R08b 시험 의뢰 넷의 채점 · 이벤트 골든 · 걷기 골든 · 봇 줄 · UI 바탕(연습 목록 `select` 한 장 밖)이 **글자까지 같다**.

범위 밖: 기존 의뢰를 시간 창으로 바꾸기(R08e — `guild_hat` · `carnival_2` · `dojo_3` · `veteran_2`), 종이 울리는 순간의 소리 · 멈칫(사운드 갈래, 로드맵 258행), 무너짐 귀띔 · 조준 덧말에 종을 싣기(위험 R1의 되돌림 — 판 R8의 답을 본 뒤), 종을 아는 봇(BACKLOG R08c-5), 초마다 깎는 셈(결정 5025 — 판 R8의 물음).

## 설계 결정 (임시 — 모두 위임 안, "메인이 대신 고름". 번호는 작업 0이 5023~5199 자리를 다시 본다)

| 결정 | 내용 | 까닭 | 되돌리기 |
|---|---|---|---|
| 5023 | **덧조건 `TimedCondition`**(`scripts/commission/timed_condition.gd`, `class_name TimedCondition extends CommissionCondition`). 칸: `enum Kind { BEFORE, AFTER }`(BEFORE = 빨리 — 종 전에 끝내기, AFTER = 늦게 — 종 뒤에 끝내기), `@export var kind: Kind = Kind.BEFORE`, `@export var bell_sec := 60`(정수 초 — 글에 정수로 서게), `@export var miss_penalty := 30`. 한 클래스가 두 꼴을 맡는다(로드맵 64행 "6과 같은 클래스"). `commission.modifiers`에 든다 — 코어에 가지 않고 판을 끝내지 않는다(D2) | 칸 이름을 `kind`로 둔 것은 조합 열쇠 세 벌이 `get("kind")`를 이미 붙여서(위 "근거") 빨리 · 늦게가 테스트 0줄로 다른 열쇠가 되게 하려는 것이다. 값 칸을 `penalty`로 하지 않은 것은 기반의 `penalty()` 함수와 이름이 겹쳐서다 | 쉬움 — 새 파일 하나, 쓰는 데이터는 시험 의뢰 둘 |
| 5024 | **어김의 정의 — 판을 끝낸 시각**: `missed(record)` = 기록이 끝났고 `end_reason == CONDITION`일 때만, BEFORE는 `record.elapsed > bell_sec`, AFTER는 `record.elapsed < bell_sec`. 종과 같은 시각은 지킴. **한 판에 한 번**만 깎는다(`penalty` = `miss_penalty` 또는 0). 시간 끝 · 내 패배 · 끝나지 않은 기록은 어김이 아니다(본 조건이 0이면 `Commission.evaluate`가 감점을 보지도 않는다). 늦게에서 판을 끝내지 않는 종 전의 유효타(부위 판의 다른 곳 유효타 등)는 세지 않는다 — 본 조건이 이미 센다 | 꼴 6의 "종 전에 피를 보면 무효"를 첫 피 판에 그대로 옮기면 "종 전에 판을 끝냄"과 같다(첫 유효타가 판을 끝낸다). 끝낸 시각으로 정의하면 무장 해제 · 차례 · 부위 판에도 같은 뜻으로 서고, 이벤트를 걷지 않아 셈이 한 줄이다. 끝을 CONDITION으로 묶는 것은 받아 주기 · 대련 · 져 주기처럼 시간 끝이 해냄일 수 있는 판을 데이터 규칙(5028)과 함께 막는 이중 자물쇠다 | 쉬움 — 함수 하나 |
| 5025 | **값(시작 값 — 판 R8에서 다시 잰다)**: 기본 `miss_penalty` 30, 시험 의뢰는 **빨리 30 · 늦게 50**(늦게만 `.tres`에 적는다). 한 번의 감점이고 초마다 깎지 않는다 | 빨리는 빈틈의 운(W2)이 끼니 가볍게 — 30은 부위 판의 다른 곳 유효타 · 차례의 다른 곳 유효타와 같은 값(100 → 70, 전액 문턱 80 아래). 늦게는 플레이어가 기다리기만 하면 늘 지킬 수 있는 어김이라("무너뜨려도 참는다") 무겁게 — 50은 "내기가 무효"의 사연과 맞고 차례의 건너뜀과 같은 값. 초마다 깎는 셈(종 뒤 10초마다 −10 꼴)은 칸이 하나 늘고 근거가 없어 판 R8의 물음으로 둔다 | 쉬움 — 값 칸 |
| 5026 | **화면의 유일한 고침 — 시간 줄**: 기반에 다섯째 가상 함수 `clock_mark(_time: float) -> String`(덧조건만, 기본 ""). `DuelHud`에 정적 함수 `time_text(commission: Commission, core: DuelCore) -> String` — 덧조건을 차례로 보고 처음 비지 않은 `clock_mark(core.time)`가 있으면 `"남은 시간 %.1f초 · %s"`, 없으면 지금 글 `"남은 시간 %.1f초 · 경과 %.1f초"` 그대로(같은 `maxf(...)`). `duel_hud.gd:709`가 이 함수를 부른다. `breach_note` · `warning_now`는 덮지 않는다(""): 어김은 판의 끝 그 자체라 받아넘김 자리 · 최근 사건 줄에 세울 순간이 없고(결과 창이 바로 선다), 조준 덧말은 시각을 받지 않는다. 무너짐 귀띔(`stagger_hint`)도 덧조건에서는 안 읽히니 덮지 않는다 | 로드맵 246행 "경과 시간 옆에 종의 초". "종 60초"를 덧붙이면 최악 글(남은 150.0 · 경과 150.0)이 360px를 넘는다(글자 20 — 한글 약 20px · 숫자 약 11px로 어림 370px). "경과"를 "종까지 N초"로 갈음하면 약 310px이고 빼기를 플레이어가 하지 않아도 된다. 함수 하나를 기반에 더하는 것은 HUD가 "덧조건이 무엇인지 모른다"는 꼴(`modifier_warning`)을 지키려는 것이다 | 쉬움 — 기반 한 함수 · HUD 한 줄 + 정적 함수 하나. 지우면 시간 줄이 지금 글로 돌아오고 셈 · 데이터는 그대로 |
| 5027 | **글**(새 글자 없음 — 빼기는 '-'(U+002D), '−' · '→' 안 씀, T75): `describe` BEFORE `"종(%d초) 전에 끝내기 · 넘기면 -%d"`, AFTER `"종(%d초) 뒤에 끝내기 · 앞서면 -%d"`(R08a 금지 줄 "찌르기 금지 · 한 번에 -25"의 꼴 · 길이). `explain`: CONDITION으로 끝나지 않았으면 빈 배열, 지켰으면 BEFORE `"종(%d초) 전에 끝냈다 — 감점 없음"` · AFTER `"종(%d초) 뒤에 끝냈다 — 감점 없음"`, 어겼으면 BEFORE `"종 뒤에 끝냈다 — %.1f초 · -%d"` · AFTER `"종 전에 끝냈다 — %.1f초 · -%d"`(시각은 `record.elapsed`). `clock_mark(time)`: `time < bell_sec`이면 `"종까지 %.1f초" % (bell_sec - time)`, 아니면 `"종 울림"`(두 꼴 같음) | 결과 줄은 금지의 "… — 감점 없음" 꼴을 따른다. 시간 줄은 두 꼴이 같은 글이어야 "종"이 한 낱말로 읽힌다 — 빨리 · 늦게의 뜻은 조건 칸이 말한다 | 쉬움 — 글 |
| 5028 | **데이터 규칙**(T517 — `data/trials` · `data/commissions` 두 트리의 모든 의뢰): `TimedCondition`은 `modifiers`에만(본 조건 칸에 들면 실패), 한 의뢰에 하나까지, `bell_sec` 30~120(원칙 1 · 로드맵 63행 — 제한 150초), `miss_penalty` > 0, 그 의뢰의 본 조건은 **첫 피 · 부위 · 무장 해제 · 차례만**(받아 주기 · 대련 · 져 주기와 함께 두지 않는다). 시험 쪽에 BEFORE · AFTER가 하나씩 이상 | 받아 주기와 겹치지 않게(로드맵 87행) — 늦게 + 받아 주기는 "기다렸다 친다"가 두 겹이 된다. 대련 · 져 주기는 판의 끝이 시간 끝 · 패배라 5024의 어김이 서지 않는다 | 쉬움 — R08e가 다른 본 조건에 얹을 까닭이 생기면 넓힌다 |
| 5029 | **시간 창 판의 사연 말 규칙**(R08e가 따른다): ① 둘째 문단이 **"종"**을 말한다(종이 무엇인지 — 연회 · 광장 · 미사 — 는 판마다). BEFORE는 "전에", AFTER는 "뒤에"가 든다. ② **AFTER는 스침 · 무너뜨림이 괜찮다고 말한다**(낱말 표 `TIMED_ALLOW_WORDS = ["스치", "무너뜨"]` 가운데 하나) — 받아 주기(먼저 댄 칼이 감점)와 다른 손임을 글이 알린다. ③ 사연에 **숫자를 쓰지 않는다**(0~9 — 의뢰인은 초를 세지 않는다. 초는 조건 칸 · 시간 줄이 말하고, 봇 수로 종을 옮겨도 사연을 다시 쓰지 않는다). 버릇 귀띔은 첫 문단 그대로(T349 ④). T517 ③이 본다 | 글과 셈이 양쪽으로 같게(R08b 5021의 뜻): 늦게의 셈은 스침을 깎지 않으니 사연이 "참아라"만 말하면 플레이어가 받아 주기처럼 손을 묶는다. 빨리는 셈이 끝낸 시각 하나라 "전에"로 충분하다 | 쉬움 — 글과 표 하나 |
| 5030 | **시험 의뢰 둘**(아래 "시험 의뢰의 글"): 빨리 `r08c_before_feast` — 길드장의 아들 마테오 × 브루노(opponent_02), 첫 피, 종 45초 · 감점 30. 늦게 `r08c_after_bell` — 대금업자 비토리오 × 아고스티노(opponent_05), 첫 피, 종 60초 · 감점 50. 본 조건을 첫 피로 둔 것은 R08a 시험과 같은 까닭(덧조건의 손만 보이게 — 결정 5007). 두 짝은 R08e가 시간 창으로 바꿀 진짜 판(`guild_hat` 빨리 · `dojo_3` 늦게)의 짝이라 여기서 잰 봇 수가 R08e의 근거가 된다 | R08a(로렌초 · 마르치아) · R08b(베아트리체 · 우고)와 상대가 겹치지 않는다. 종 45초는 첫 피 봇 판 길이의 가운데쯤으로 어림한 값(위 "근거"의 71.2초 · 45.5초는 더 좁은 과녁 · 늦은 단의 값 — 1단 · 몸 어디든이면 더 짧다), 60초는 "구경꾼이 판이 식었다고 할 만큼" — 둘 다 C2의 봇 재기(5031)가 한 번 옮길 수 있다 | 쉬움 — 데이터만 |
| 5031 | **봇 걸음과 띠**(`-Bots`로만, `-Stats` 목록 밖): `r08cfast`(빨리 · 1단) · `r08cfastlast`(빨리 · 마지막 단) · `r08cslow`(늦게 · 1단), 모두 `-Opening 3 -Nine -Runs 60`. 봇은 종을 모른다 — 빨리의 "종 전에 끝낸 몫"은 `1 − 감점이 든 판 / 판 − 0점 판 / 판`(`modscore,` · `score,` 줄)으로 읽는 **바닥**이다. **띠(시작 값)**: 빨리 1단 40~70%, 마지막 단 20% 이상 / 늦게 1단의 어김 몫(감점이 든 판 / 판) 50% 이상 · `stat,`의 평균 판 길이 L이 `bell_sec + L ≤ 120`. 띠 밖이면 메인이 **한 번만** 종을 옮긴다: 빨리 1단 > 70% → −10초, 마지막 단 < 20% → +10초(1단이 40% 아래로 안 가는 쪽만). **[T1] 늦게**(어김 = `elapsed < bell_sec` — 종을 당기면 어김이 줄고 늦추면 는다): ㉠ `60 + L > 120`이면 **이 규칙이 앞선다**(원칙 1 — 판 길이) — 종을 늦추지 않고, `45 + L ≤ 120`이 설 때만 45초로 당긴다(어김 몫은 더 떨어지니 띠 밖으로 두고 적는다), 서지 않으면 옮기지 않는다. ㉡ ㉠이 아니고 어김 < 50%면 종을 **75초로 늦추되** `75 + L ≤ 120`(L ≤ 45)이 설 때만 — 어김 < 50%는 봇이 대개 60초 뒤에 끝낸다는 뜻이라 L이 45를 넘기 쉽고, 그러면 옮기지 않는다. 옮기지 않았거나 옮긴 뒤 한 번 더 재도 밖이면 그대로 두고 보고서 · BACKLOG R08c-2로. 옮길 수 있는 값은 빨리 35 · 55, 늦게 45 · 75뿐이고 모두 T517의 30~120 안 · T490 새 줄의 시각이 그대로 선다("T490 새 줄" 머리) | 로드맵 246행 "1단 · 마지막 단에서 해낼 수 있는 비율을 재고 띠를 판 R8에 묻는다". 빨리가 모르고 쳐도 거의 지켜지면 손이 안 바뀌고(70% 위), 마지막 단에서 거의 못 지키면 운의 판이다(W2). 늦게는 봇이 종 전에 끝내는 일이 잦아야 종이 이빨이 있고, 종 뒤 한 번 더 무너뜨릴 여유(30초)가 150초 안에 남아야 원칙 1 안이다. 종을 아는 봇이 없으니 사람 손의 수는 판 R8 | 쉬움 — 걸음 지우기, 종은 `.tres` 한 칸. T490 줄은 종이 21~99초(빨리) · 21~124초(늦게) 어디여도 그대로 서게 시각을 골랐다 |
| 5032 | **R08a-4 재기 한 걸음**: `r08athrustarm` = `r08a_no_thrust`에 `-Counter arm`(베기로 받아치는 손). `modscore,` 줄의 감점 판당 · `stat,`의 판 길이를 보고서에 적는다 — 통과 조건이 아니고, 감점이 0이 아니면(마무리 · 런지가 가운데로 가는 봇) 그 까닭만 적어 BACKLOG R08a-4에 붙인다 | R08b 보고서 "넘기는 것" — 시간 창이 판 길이를 다시 재는 김에 한 번 | 쉬움 — 걸음 하나 |
| 5033 | **테스트만 고치는 둘**: 조합 열쇠 0줄(5023의 `kind`), `practice_screen_tests.gd` T511의 고리를 **고른 뒤 찾기**로(`pick_commission(i)`가 그 쪽으로 넘기므로 2쪽의 시험 줄도 찾는다). 연습 화면 코드(`commission_select.gd`)는 0줄 — 시험 줄이 2쪽으로 넘는 것은 받아들인다 | 시험 의뢰는 판 R8까지 아홉으로 는다(R08d +3). 쪽 넘김은 이미 있는 손이고, 시험 줄을 한 쪽에 묶는 고침은 판 R8의 목록 물음과 함께 | 쉬움 — 테스트 두 줄 맞바꿈 |

### 메인이 대신 고름 (위 표의 모든 줄)

로드맵의 위임 그대로다. 사용자에게 물을 것은 없다 — 값 · 꼴 · 글 · 띠의 손맛은 판 R8이 묻는다(C3 3-5의 BACKLOG 물음).

## 시험 의뢰의 글 (5029 · 5030 — 구현자는 이 글을 그대로 쓰고, 글자 수 · 문단 · 귀띔 · 말 규칙은 T510 · T517이 본다)

공통: `reputation_effect = {"accept": 0, "success": 0, "fail": 0}`, `haggle_min_stars = 3`, 플래그 칸 0, `opponent_wears_hat` 거짓, 자세 칸 0 · 0. `conditions`는 `FirstBloodCondition` 하나(칸은 기본값 — `.tres`에 적지 않는다), `modifiers`는 `TimedCondition` 하나. 두 배열은 R08a `.tres`의 꼴(`Array[ExtResource("<commission_condition.gd id>")]([SubResource(...)])`)로 적는다 — 구현자는 `data/trials/r08a_no_thrust.tres`를 본으로 연다. 사연에 숫자(0~9)를 쓰지 않는다(5029 ③).

**`data/trials/r08c_before_feast.tres`** — 빨리. 길드장의 아들 마테오 × 브루노(`res://data/opponents/opponent_02.tres`), 무대 `res://data/stages/court.tres`, 그림 `res://assets/art/clients/matteo.png`, 보수 40 · 팁 20. 덧조건 `kind = 0`(BEFORE), `bell_sec = 45`(`miss_penalty`는 기본 30 — 적지 않는다).
- 사연(두 문단, 줄바꿈 하나):
  - "길드 회관 연회 날이에요. 퇴역병 브루노 아저씨가 또 낡은 군모를 쓴 채 상석에 버티고 앉았어요. 그 아저씨는 다리를 두 번 스치면 다리를 베고 위로 치켜 올려요."
  - "연회 종이 울리기 전에 피 한 방울만 보여 주세요. 종이 울리면 손님들이 들어오니, 그 뒤엔 이겨도 소동으로만 남아요. 머리는 치지 마시고요."
- `success_line` "종 전에 끝났어요. 아저씨가 군모를 벗고 연회장을 나갔어요."
- `partial_line` "피는 봤는데 부탁한 그대로는 아니었어요. 그만큼 덜게요."
- `fail_line` "오늘은 아저씨가 연회 내내 버텼어요."
- `decline_line` "알겠어요. 군모 얘기는 아버지께 제가 다시 해 볼게요."

**`data/trials/r08c_after_bell.tres`** — 늦게. 대금업자 비토리오 × 아고스티노(`res://data/opponents/opponent_05.tres`), 무대 `res://data/stages/piazza.tres`, 그림 `res://assets/art/clients/vittorio.png`, 보수 45 · 팁 25. 덧조건 `kind = 1`(AFTER), `bell_sec = 60`, `miss_penalty = 50`.
- 사연(두 문단):
  - "대금업자 비토리오요. 아고스티노 늙은이가 빚을 갚겠다고 광장에서 공개 시합을 또 연다오. 그 늙은이는 막기만 하면 꾸짖듯 찌르니 막기를 다시 올리시오."
  - "구경꾼은 종이 울린 뒤에야 판돈을 거오. 종 전에 피를 보면 내기가 무효라 빚도 그대로요. 스치고 무너뜨리는 건 얼마든 좋으니, 피는 종이 울린 뒤에 보여 주시오."
- `success_line` "종 뒤에 피를 봤소. 판돈이 다 걷혔으니 빚 한 귀퉁이는 갚았소."
- `partial_line` "피는 봤는데 부탁한 그대로는 아니었소. 그만큼 깎겠소."
- `fail_line` "오늘 판으로는 빚을 한 푼도 못 갚겠소."
- `decline_line` "알겠소. 공개 시합은 다른 칼잡이를 찾아보겠소."

한마디가 모든 판에서 참인지(`commission.gd:38~39`의 규칙): 해냄(> 80)은 몸 유효타 · 종을 지킨 판뿐(종을 어기면 70 · 50, 머리면 40)이라 "종 전에 끝났어요" · "종 뒤에 피를 봤소"가 참. 부분은 머리 · 종 어김 어느 것이어도 참인 말. 0점은 피를 못 본 판(시간 끝 · 패배)과 늦게의 머리 + 종 전(40 − 50 → 0)인데, 둘 다 "빚을 못 갚겠소"가 참이고 빨리의 0점(피를 못 봄)은 "버텼어요"가 참(빨리의 머리 + 늦음은 10점 — 부분). 글이 T117 · T349 ④ · T510 ⑤ · T517 ③에 걸리면 구현자가 같은 뜻으로 줄이고 보고한다(5029의 낱말 "종" · "전에"/"뒤에" · "스치"/"무너뜨"는 남긴다).

## 작업 0 (구현 전 — 메인)

1. 번호 자리: `docs/DECISIONS.md`에서 `^- 50(2[3-9]|3\d)\.`가 0건인지, `tests/`에서 `T51[6-9]|T52\d`가 0건인지 Grep(이 계획을 쓸 때 둘 다 0 — 문서의 "남는 번호" 언급뿐).
2. 공용 가지 `stage6-content`에 68452ab 뒤 새 커밋이 있으면 `scripts/commission/` · `scripts/duel/duel_hud.gd` · `tests/score_script_tests.gd` · `tests/practice_screen_tests.gd` · `tests/run_tests.gd` · `tests/impact.psd1` · `tests/verify.ps1` · `data/trials/` 겹침만 본다.
3. 새 이름이 나무에 없는지 Grep: `TimedCondition` · `timed_condition` · `timed_tests` · `clock_mark` · `time_text` · `r08c_`(이 계획을 쓸 때 문서 밖 0).
4. `matteo.png` · `vittorio.png`가 있고 `guild_hat.tres` · `dojo_3.tres`의 `client_name`이 "길드장의 아들 마테오" · "대금업자 비토리오"인지(T510 ②의 짝 — 이 계획을 쓸 때 확인함, 한 번 더 Grep).
5. UI 찍기 `select`는 C2 뒤 다시 달라진다(1쪽이 시험 다섯 줄). R08b C2의 길(새 `sonnet` 하위 에이전트 판정 → 바탕 다시 잡기)을 그대로 쓴다.

## 작업 목록

새 테스트 파일은 `tests/timed_tests.gd` 하나(T516~T518), `tests/run_tests.gd`의 `TEST_FILES`(93행 `sequence_tests.gd` 다음 줄)와 `tests/impact.psd1`의 `TestChunks.D`(83행 끝)에 더하고, `impact.psd1` 36행 `trials` 규칙의 `Tests`에 `'timed_tests'`를 더한다.

구현자 지시문에 옮길 것(C1 · C2 공통): Edit로만 고치고 다시 읽지 않는다, 로드한 자원을 고치지 않는다(테스트는 `.duplicate(true)` 또는 `.new()`로 메모리 객체), 새 이름이 나무에 없는지 Grep(작업 0 ③), 감점 · 시간 줄 글의 빼기는 '-'(U+002D)이고 '−'(U+2212) · '→'를 쓰지 않는다, 주석은 "왜"만 한 줄, `duel_hud.gd`는 30KB 넘으니 Grep으로 `modifier_warning`(639행 둘레) · `_time_label.text`(709행)만 찾아 그 범위만 읽는다.

### C1 — 덧조건 클래스 · 시간 줄 (데이터 0)

| # | 대상 | 할 일 | 완료 확인 |
|---|---|---|---|
| 1-1 | 새 `scripts/commission/timed_condition.gd` | 5023 · 5024 · 5027: 칸 셋(`kind` · `bell_sec` · `miss_penalty`), `missed(record) -> bool`(5024 — 키를 걷지 않고 `record.ended` · `end_reason` · `elapsed`만), `penalty`(= `miss_penalty if missed(record) else 0`), `describe` · `explain` · `clock_mark`(5027). 덮지 않는 것: `check_end` · `evaluate` · `live_meter` · `stagger_hint` · `opening_hint` · `attack_note` · `end_moment` · `spares_injury_duel` · `breach_note` · `warning_now` · `forbids_retreat`(5026) | T516 |
| 1-2 | `scripts/commission/commission_condition.gd` | 5026: `forbids_retreat` 뒤에 `func clock_mark(_time: float) -> String: return ""`, 주석 한 줄 "덧조건만 쓴다. 결투 화면 시간 줄의 '경과' 자리에 대신 설 글(R08c 결정 5026). 비면 '경과'가 그대로다." | T516 ⑨ |
| 1-3 | `scripts/duel/duel_hud.gd` | 5026: `modifier_warning` 뒤에 `static func time_text(commission: Commission, core: DuelCore) -> String`(덧조건이 없거나 모두 ""이면 **지금 글과 글자까지 같은** `"남은 시간 %.1f초 · 경과 %.1f초" % [maxf(core.rules.time_limit - core.time, 0.0), core.time]`, 아니면 `"남은 시간 %.1f초 · %s" % [같은 maxf, 그 글]`). 709행을 `_time_label.text = time_text(_commission, core)`로. 그 밖 0줄 | T518, UI 바탕 152장 같음 |
| 1-4 | 새 `tests/timed_tests.gd`, `tests/run_tests.gd`, `tests/impact.psd1`(TestChunks D · `trials` 규칙의 Tests) | T516 · T518 ①~④(아래 "테스트"). T517 · T518 ⑤는 C2에서 같은 파일에 더한다 | check.ps1의 표 검사 OK |

### C2 — 시험 의뢰 · 대본 줄 · 데이터 · 연습 목록 테스트 · 봇 걸음

| # | 대상 | 할 일 | 완료 확인 |
|---|---|---|---|
| 2-1 | 새 `data/trials/r08c_before_feast.tres` · `r08c_after_bell.tres` | 5030 · "시험 의뢰의 글". `load_steps`는 ext · sub 자원 수에 맞춘다 | T510 · T517 · T490 새 줄 |
| 2-2 | `tests/score_script_tests.gd` | 대본 줄 넷(아래 "T490 새 줄" — 네 줄 모두 `elapsed`를 마지막 `t`로 직접 준다), `ROW_COUNT` 61 → 65, `KIND_COUNT` 8 → 9, `_kind`에 `TimedCondition` → `"TIMED"`(`ForbidCondition` 줄 앞), 테스트 이름(24행)을 "대본 채점: 의뢰 스물셋 × (해냄 · 실수 · 차례 어김 · 종의 앞뒤) — 점수 띠와 판이 끝나는 이벤트, 조건 타입 아홉"으로, 196 · 212행 꼴의 머리 주석 한 줄(결정 5024 · 5025) | T490 |
| 2-3 | `tests/practice_screen_tests.gd` T511 | 5033: 726~735행 고리에서 `screen.call("pick_commission", i)`를 `_find(screen, "CommissionPick%d" % i)` **앞**으로 옮긴다(① · ②의 단언 · 메시지는 그대로). 736행 `after`는 그대로(여섯째를 고른 뒤라 2쪽에서 찾는다) | T511 OK(시험 여섯, 여섯째가 2쪽) |
| 2-4 | `tests/timed_tests.gd` | T517 · T518 ⑤ | — |
| 2-5 | `tests/verify.ps1` | 5031 · 5032: 121행 줄 끝에 `; r08cfast = 'run_duel_stats.ps1'; r08cfastlast = 'run_duel_stats.ps1'; r08cslow = 'run_duel_stats.ps1'; r08athrustarm = 'run_duel_stats.ps1'`. 410행 뒤에 주석 한 줄(`# Plan R08c decisions 5031 / 5032: the bot does not know the bell; read "modscore," and "score," as the floor (run with -Bots r08cfast,r08cfastlast,r08cslow,r08athrustarm; not in the -Stats list).`)과 `r08cfast = @('-Commission', 'res://data/trials/r08c_before_feast.tres', '-Opening', '3', '-Nine', '-Runs', '60')` · `r08cfastlast = @(같은 것 + '-Tier', 'last')` · `r08cslow = @('-Commission', 'res://data/trials/r08c_after_bell.tres', '-Opening', '3', '-Nine', '-Runs', '60')` · `r08athrustarm = @('-Commission', 'res://data/trials/r08a_no_thrust.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Counter', 'arm')`. 466행의 `@('r08athrust', 'r08aretreat')`에 넷을 더한다(같은 거름 — `stat|score|modscore|meet|dist`). `-Tier last`가 `-Commission`과 함께 서지 않으면 `'-Tier', '8'`(브루노 `tier_2`~`tier_8`)로 바꾸고 보고한다 | C2 확인 ② |
| 2-6 | (메인) 종 옮기기 | 5031의 띠 밖이면 2-1의 `bell_sec` 한 칸만 고치고 C2 확인 ①(규칙 `trials`만 고름) · ②를 한 번 더. **[T1]** 늦게는 5031 ㉠이 ㉡보다 앞서고, 옮길 값의 `새 bell_sec + L ≤ 120`이 서지 않으면 옮기지 않는다(L은 `r08cslow`의 `stat,` 평균 판 길이 — 보고서에 그 셈 한 줄). 사연 · T490 줄은 그대로(5029 ③ · 5031). 옮겼으면 playtester P1 · P3의 "종(…초)" 글은 옮긴 값으로 읽는다 | 보고서에 옮기기 전후의 수(옮기지 않았으면 그 까닭 — 서지 않은 부등식) |

`scripts/` · `scenes/`는 C2에서 0줄이다. 고쳐야 할 것처럼 보이면 고치지 말고 보고한다.

### C3 — 문서 (메인)

| # | 대상 | 할 일 |
|---|---|---|
| 3-1 | `docs/DECISIONS.md` | 5023~5033 한 줄씩(이 계획 표의 "내용" 칸을 줄여서, "메인이 대신 고름" 표시), 2-6에서 종을 옮겼으면 5030 · 5031 줄에 옮긴 값 |
| 3-2 | `docs/rules/commissions.md` 조건 타입 절(덧조건 단락) | 시간 창 단락: `TimedCondition`(빨리 BEFORE · 늦게 AFTER) · 어김 = 판을 끝낸 시각(5024) · 값(5025) · 화면(시간 줄의 "종까지 N초 / 종 울림", 결과 줄 — 5026 · 5027) · 데이터 규칙(5028) · 사연 말 규칙(5029) · 시험 의뢰 둘 |
| 3-3 | `CLAUDE.md` 4장 조건 타입 줄 · 9장 진행 중 ② | 4장의 덧조건 괄호에 "시간 창 — 종 전 · 종 뒤에 끝내기" 한 구절, 9장은 "R08c 끝 · 다음은 R08d" |
| 3-4 | `docs/reports/R08c-timed.md`, `docs/PROGRESS.md` 끝, `docs/HANDOFF.md`(규칙 갈래 문단 — 다음은 R08d, 앞 문단은 `HANDOFF_HISTORY.md` 머리로) | 보고서에 봇 넷의 `stat,` · `score,` · `modscore,` 줄(바탕 — 5031의 띠와 견줌, 옮겼으면 전후) · playtester 판정 · "스토리 갈래에 알릴 파일" |
| 3-5 | `docs/BACKLOG.md` | 판 R8에 붙일 물음 · 재기(아래 "판 R8에 넘길 것" R08c-1~6), R08a-4에 5032의 수 한 줄 |

## 테스트 (T516~T518, 남는 번호 T519~T529는 R08d 몫)

메모리 객체: F = `TimedCondition`(BEFORE · 종 45 · 감점 30), S = (AFTER · 종 60 · 감점 50). 의뢰는 `Commission.new()`에 `conditions = [FirstBloodCondition.new()]` · `modifiers = [F 또는 S]`, 상대는 `load("res://data/opponents/opponent_02.tres")`(읽기만). 기록은 `score_script_tests.gd`의 `_attack` · `_record` 꼴을 옮겨 쓴다(`_record(events, n, reason, elapsed)` — 끝 사유가 NONE이 아니면 `ended` 참).

- **T516 시간 창 셈**(C1): ① "T490 새 줄"의 네 대본이 메모리 의뢰로 같은 점수(F 20초 → 100, 100초 → 70 / S 125초 → 100, 20초 → 50) ② 경계: F `elapsed` 45.0 → 100, 45.1 → 70 / S 60.0 → 100, 59.9 → 50 ③ 끝 사유: F [몸통 스침(10)] + `TIME_UP` · 150.0 → 0 · `F.penalty` 0 · `F.explain` 빈 배열, S [몸통 유효타(20)] + `PLAYER_DEFEATED` · 20.0 → `S.penalty` 0, 끝나지 않은 기록(NONE) · 100.0 → `F.penalty` 0 ④ 바닥과 합: [머리 유효타(100)] F → 10(40 − 30), [머리 유효타(20)] S → 0(40 − 50, 바닥), `ForbidCondition`(THRUST) + F를 함께 단 의뢰에 [가운데 몸통 유효타(100)] → 45(100 − 25 − 30) ⑤ 덮지 않은 것: F의 `breach_note(<ATTACK 이벤트>)` "" · `warning_now(CENTER, ENGAGE)` "" · `forbids_retreat()` 거짓 · `check_end(<끝난 기록>)` "" · `live_meter` 빈 사전 · `stagger_hint` "" · `attack_note` "" · `end_moment` &"" · `spares_injury_duel()` 거짓 ⑥ `describe` 글자까지: F "종(45초) 전에 끝내기 · 넘기면 -30", S "종(60초) 뒤에 끝내기 · 앞서면 -50" ⑦ `explain` 글자까지: F 20초 ["종(45초) 전에 끝냈다 — 감점 없음"], F 100초 ["종 뒤에 끝냈다 — 100.0초 · -30"], S 125초 ["종(60초) 뒤에 끝냈다 — 감점 없음"], S 20초 ["종 전에 끝냈다 — 20.0초 · -50"], F 의뢰의 `Commission.explain`(100초)은 첫 피 줄 다음에 그 줄 ⑧ `clock_mark` 글자까지: F 0.0 → "종까지 45.0초", 12.34 → "종까지 32.7초", 45.0 → "종 울림", 80.0 → "종 울림" / S 59.0 → "종까지 1.0초" ⑨ 기반 `CommissionCondition.new().clock_mark(10.0)`와 `ForbidCondition.new().clock_mark(10.0)`가 "" ⑩ 조합 열쇠: `chain_tests.gd`에는 `class_name`이 없으니 파일 머리에 `const ChainTests := preload("res://tests/chain_tests.gd")`(`modifier_tests.gd:6` · `sequence_tests.gd:6`과 같은 꼴)를 두고, `ChainTests.new()._combo_key`가 F 의뢰와 S 의뢰에 서로 다른 열쇠를 내고 각각 `timed_condition.gd:0` · `timed_condition.gd:1`이 든다(5023 · 5033).
- **T517 시간 창 데이터**(C2): ① `load_tree("res://data/trials")`와 `load_tree("res://data/commissions")`의 모든 의뢰가 5028을 지킨다 — `conditions`에 `TimedCondition` 없음, `modifiers`의 `TimedCondition` 하나까지, `bell_sec` 30~120, `miss_penalty` > 0, 본 조건은 모두 `FirstBloodCondition` · `TargetPartCondition` · `DisarmCondition` · `SequenceCondition` 가운데 하나(트리 쪽 시간 창 판 수는 `print("INFO T517 …")` — 지금 0) ② 시험 쪽에 BEFORE · AFTER가 하나씩 이상 ③ ①의 모든 시간 창 판(두 트리 — 지금은 시험 둘)의 사연이 5029를 지킨다: 둘째 문단(`dialogue`를 T117과 같은 길로 문단으로 가른 둘째 조각)에 "종", BEFORE면 "전에", AFTER면 "뒤에"와 낱말 표 `TIMED_ALLOW_WORDS = ["스치", "무너뜨"]`(테스트 파일 머리의 상수) 가운데 하나, 사연 전체에 숫자 0~9 없음. 실패 메시지에 파일 이름과 빠진 낱말 ④ `load_tree("res://data/commissions")`의 수가 124 그대로.
- **T518 결투 화면의 시간 줄**(① ~ ④는 C1, ⑤는 C2. `modifier_tests.gd` T512의 `_spawn` 꼴 — 그 함수를 옮겨 쓰거나 `ModifierTests`를 preload해 부른다): ① `r08a_no_thrust`의 사본에서 `modifiers`를 [F]로 갈아 띄운 판 — 한 걸음 뒤 HUD `_time_label.text`가 "남은 시간 "으로 시작하고 "종까지 "가 들며 "경과"가 없다 ② 같은 판에서 `core.time = 50.0` 뒤 HUD의 `refresh(core)`를 직접 부르면 글이 "남은 시간 100.0초 · 종 울림" ③ 그대로인 것: `r08a_no_thrust` 그대로(금지 덧조건만)의 판과 자유 결투(의뢰 없음)의 시간 줄이 `"남은 시간 %.1f초 · 경과 %.1f초" % [maxf(core.rules.time_limit - core.time, 0.0), core.time]`와 글자까지 같고, `DuelHud.time_text(null, core)`도 같은 글 ④ `_time_label`의 글꼴(`get_theme_font("font")`) · 글자 20으로 새 글 "남은 시간 150.0초 · 종까지 120.0초" · "남은 시간 150.0초 · 종 울림"이 모두 `has_char`이고 폭 360px 이하. 옛 글 "남은 시간 150.0초 · 경과 150.0초"는 단언하지 않고 폭만 `print("INFO T518 …")`(이 계획이 고치지 않는 글이라 넘쳐도 고칠 수 없는 실패가 된다) ⑤ 두 시험 의뢰로 띄운 판: 시간 줄에 "종까지 "가 들고, HUD 조건 칸(`_condition_label`)의 줄 수가 보이는 줄 수를 넘지 않는다(`get_line_count() <= get_visible_line_count()` — R08b T515 ④와 같은 길, 헤드리스에서 서지 않으면 같은 대체 길).

### T490 새 줄 (`tests/score_script_tests.gd`, 경로는 `TRIALS` 상수)

`_attack`의 기본 방향이 가운데라 셈과 무관하다(금지 덧조건 없음). 네 줄 모두 `elapsed`를 마지막 `t`로 직접 준다(코어에서 끝낸 공격의 `t`와 `elapsed`가 같다 — "근거"). 시각은 빨리 20 · 100초, 늦게 20 · 125초. **[T1]** 2-6이 옮길 수 있는 값에서도 손셈 · 띠가 그대로다: 빨리 종 35 · 45 · 55 — 20초는 종 전(100), 100초는 종 뒤(70). 늦게 종 45 · 60 · 75 — 20초는 종 전(50), 125초는 종 뒤(100). T517 ①의 30~120도 다섯 값 모두 선다. 아래 표의 "종 45 · 종 60"은 지금 값이다.

| 의뢰 | 대본 | 이벤트 | 끝 | 손셈 | 띠 |
|---|---|---|---|---|---|
| r08c_before_feast | 창 안 | 몸통 스침(8) → 칼 든 팔 유효타(20) | 조건, 둘째에서, `elapsed` 20.0 | 첫 피 100 · 종 45 전 → 100 | 100 |
| r08c_before_feast | 늦음 | 몸통 스침(8) → 몸통 유효타(100) | 조건, 둘째에서, `elapsed` 100.0 | 100 − 30 | 70 |
| r08c_after_bell | 창 안 | 몸통 스침(10) → 다리 유효타(125) | 조건, 둘째에서, `elapsed` 125.0 | 첫 피 100 · 종 60 뒤 → 100 | 100 |
| r08c_after_bell | 일찍 | 몸통 스침(10) → 몸통 유효타(20) | 조건, 둘째에서, `elapsed` 20.0 | 100 − 50 | 50 |

`ends`는 넷 모두 참(`check_end`가 마지막 이벤트에서 처음 선다 — 덧조건은 `check_end`를 바꾸지 않는다). `reason`은 `win`(= `EndReason.CONDITION`).

## 확인

믿는 바탕: 68452ab의 트리(f6bfc91 계열 `-Full` OK). 모든 명령은 `C:\godot\bravi-r02b`에서 메인이 **전경으로**, `PARTIAL`이면 같은 명령을 다시.

**C1 뒤**
1. `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn r08c -Budget 450`
   - 고름: **Full**(까닭 full — `scripts/commission/timed_condition.gd` · `commission_condition.gd`(`*_condition.gd`) · `tests/run_tests.gd` · `tests/impact.psd1`, `duel_hud.gd`는 FullFast).
   - 기대 요약: `OK` — 테스트 네 조각 + 통계 층 OK(새 T516 · T518 ①~④ 포함, T490(61줄 · 종류 8) · T507~T515 그대로), 스모크 OK, 이벤트 골든 같음, 걷기 골든(42 · 100) SAME, 찍기 · **UI 152장이 바탕과 같음**(시간 창 데이터가 아직 없으니 시간 줄이 어느 장에서도 바뀌지 않는다 — 5026의 "지금 글과 글자까지 같음"의 근거). 하나라도 다르면 `time_text`의 옛 글이 어긋난 것이다 — 고치고 다시.
2. `git diff --stat 68452ab -- data scenes` 가 빈 줄, `git diff --stat 68452ab -- scripts`가 `timed_condition.gd`(새) · `commission_condition.gd` · `duel_hud.gd` 셋뿐.

**C2 뒤**
1. `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn r08c -Budget 450`
   - 고름: **Full**(`tests/verify.ps1`) + 규칙 `trials`(`modifier_tests` · `practice_screen_tests` · `score_script_tests` · `sequence_tests` · `timed_tests`, UI `select`).
   - 기대 요약: `OK`, T490(65줄 · 종류 9) · T510(시험 여섯) · T511(시험 여섯 — 여섯째가 2쪽) · T117 · T512 · T513~T518 OK, 걷기 골든 SAME, 이벤트 골든 같음, 찍기 바탕과 같음. **UI는 `select` 한 장만 다르다**(1쪽 다섯 줄이 모두 시험 줄) — 그 밖의 장이 다르면 새어 나간 것. `select` 한 장은 새 하위 에이전트(`sonnet`)에게 "목록 다섯 줄이 모두 '시험 · '로 시작하는가 · 잘리거나 겹친 글이 없는가 · 쪽 표시가 서는가"로 판정을 받고 바탕을 다시 잡는다(작업 0 ⑤).
2. `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn r08c -Bots r08cfast,r08cfastlast,r08cslow,r08athrustarm -Budget 450` → 넷 모두 `stat,` · `score,` · `modscore,` 줄이 선다. 5031의 띠와 견주고, 밖이면 2-6(한 번만). 수는 보고서에 바탕으로 적는다.
3. `git diff --stat 68452ab -- data/commissions data/days data/tales data/story data/opponents scripts scenes` 가 C1의 세 파일뿐.

**playtester**(창에서만 보이는 것 — 시간 줄이 새로 들었으니 C2 뒤 한 번, 2-6을 했으면 그 뒤. 차례는 메인이 `wait_turn.ps1 -Name r08c` 백그라운드로 먼저): 연습 화면 → 의뢰 목록.
- P1 1쪽 다섯 줄이 모두 "시험 · …"이고 다섯째가 "시험 · 대금업자 비토리오 · 아고스티노", 2쪽 첫 줄이 "시험 · 길드장의 아들 마테오 · 브루노", 둘째 줄부터 시험 머리말이 없다. 두 카드의 사연 · 조건 글(둘째 줄 "종(…초) 전에 끝내기 · 넘기면 -30" / "종(60초) 뒤에 끝내기 · 앞서면 -50")이 잘리지 않는다.
- P2 빨리 판: 오른쪽 위 시간 줄이 "남은 시간 150.0초 · 종까지 45.0초" 꼴로 서고 잘리거나 왼쪽 패널과 겹치지 않으며 줄어든다. 종 시각을 넘기면 "종 울림"으로 바뀐다. 종 뒤에 첫 피를 넣으면 결과에 "종 뒤에 끝냈다 — …초 · -30".
- P3 늦게 판: 종 전에 무너진 상대에 유효타를 넣으면 판이 끝나고 결과에 "종 전에 끝냈다 — …초 · -50"(점수 50). 다시 한 판: 종 뒤에 끝내면 "종(60초) 뒤에 끝냈다 — 감점 없음", 걸린 시간 한 줄.
- P4 금지 시험 판(`r08a_no_thrust`) 하나와 자유 결투: 시간 줄이 "남은 시간 … · 경과 …초" 그대로.
- 덤 한 줄: 무너짐 앞에서 종을 보려고 오른쪽 위로 눈이 갔는가 · "종 울림"으로 바뀐 순간을 알아챘는가 · 늦게 판에서 종 전에 무엇을 했는가(막기만 하며 기다렸는가, 자세를 깎아 두었는가)(위험 R1 · R4, BACKLOG R08c-1 — 수가 아니라 느낌 한 줄).
손맛(시간 창이 손을 바꾸는가 · 값 · 띠)은 묻지 않는다 — 판 R8.

**계획 끝**(C3 커밋 앞, HANDOFF "다음은 R08d" 앞): `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn r08c -Full -Budget 450` → `OK`.

## 스토리 갈래에 알릴 파일 (`C:\godot\bravi`, 096d2에서 멈춤 — R08c가 공용에 들 때 HANDOFF 알림 줄로)

- 새 `scripts/commission/timed_condition.gd`(쓰는 데이터는 `data/trials/`뿐 — 스토리의 셈에 안 듦), `scripts/commission/commission_condition.gd`(가상 함수 `clock_mark` 하나 — 기본 "").
- `scripts/duel/duel_hud.gd`(새 정적 함수 `time_text` · 709행 한 줄 — 시간 창 덧조건이 없으면 시간 줄이 글자까지 그대로).
- 새 `data/trials/r08c_after_bell.tres` · `r08c_before_feast.tres` — 연습 목록 맨 앞 시험 줄이 넷에서 여섯, **여섯째가 2쪽으로 넘는다**(진짜 데이터 화면의 `CommissionPick` 번호가 둘 더 밀리고, 진짜 의뢰의 첫 줄이 1쪽에서 2쪽 둘째 줄로 간다 — 스토리 테스트가 번호나 "1쪽 다섯째"로 고르면 걸린다).
- `tests/score_script_tests.gd`(`ROW_COUNT` 65 · `KIND_COUNT` 9), `tests/practice_screen_tests.gd` T511(고른 뒤 찾기), 새 `tests/timed_tests.gd`, `tests/run_tests.gd`, `tests/impact.psd1`(TestChunks D · `trials` 규칙), `tests/verify.ps1`(걸음 넷).
- UI 바탕 `select` 한 장.
- `docs/rules/commissions.md` 덧조건 단락, `CLAUDE.md` 4장 한 구절. 시간 창 판 사연의 말 규칙(5029)은 R08e와 스토리가 새 시간 창 판을 쓸 때 따른다.

## 넘기는 것 (R08e가 시간 창을 진짜 의뢰에 넣을 때)

- 걷기(`tests/story_walk.gd` `install_hand`)의 가짜 기록에 `elapsed` · `end_reason`이 어떻게 서는지 — 5024는 끝낸 시각만 보므로 걷기 골든의 그 판 점수는 걷기 기록의 `elapsed`에 달린다(로드맵 5-4 "골든" · 결정 2211과 함께 R08e 작업 0이 본다).
- `guild_hat`(본 조건 모자 · 22일차 · 7단)과 `carnival_2`(로산나)의 빨리는 이 계획의 띠(5031)를 그날의 단에서 다시 잰다(로드맵 W6). `dojo_3`(본 조건 몸통 · 6단 · 자세 7)과 `veteran_2`의 늦게는 5031의 `bell_sec + L ≤ 120`을 그 판의 L로.
- 진짜 의뢰의 사연은 5029 ①~③을 따른다(T517 ①~③은 `data/commissions` 트리도 이미 본다). 사연에 숫자를 쓰지 않으니 이미 선 사연의 "연회 전에" 같은 말이 그대로 쓰인다.

## 판 R8에 넘길 것 (C3 3-5 — `docs/BACKLOG.md` R08c-N)

- R08c-1 **[판 R8의 물음] 늦게의 손맛** — 받아 주기와 다른 손으로 느껴지는가(스침 · 무너뜨림은 공짜), 종 전에 무너진 상대 앞에서 참는 것이 재미인가 함정인가(위험 R1), 누르기 전 경고(무너짐 귀띔 · 조준 덧말에 "종 전")가 필요한가, 종 전에 막기만 하며 기다리는 손이 가장 쉬웠는가 · 깎아 두고 기다리는 손을 썼는가(앞의 것이면 받아 주기와 겹친다).
- R08c-2 **[판 R8의 물음] 시간 창의 띠** — 늦게: 어김 몫 · L과 5031 ㉠ · ㉡에서 옮기지 못했거나 옮겨도 밖인 까닭(서지 않은 부등식 — [T1]). 빨리: 봇의 바닥(1단 · 마지막 단, 5031 — 옮겼으면 전후)을 보고 종 45초가 맞는가, 종을 알고 친 판에서 런지 · 밀착을 실제로 쓰게 되는가, 마지막 단에서 운의 판인가(W2).
- R08c-3 **[판 R8의 물음] 값** — 빨리 30 · 늦게 50, 한 번 깎기 대 초마다 깎기(5025).
- R08c-4 **[판 R8의 물음] 시간 줄** — "종까지 N초"가 읽히는가, 시간 창 판에서 "경과"가 빠진 것, 종이 울리는 순간을 알아챘는가(글뿐 — 소리 · 멈칫은 사운드 갈래, 위험 R4).
- R08c-5 **[재기] 종을 아는 봇이 없다** — 봇 셋은 모르고 친다. 늦게를 지키는 손의 판 길이(150초 안인가)와 빨리를 서두르는 손의 해낼 수 있는 비율은 사람 판에서.
- R08c-6 **[확인] 창에서 못 본 것** — playtester가 P2 · P3의 결과 줄에 닿지 못하면(빈틈에 공격을 못 넣음 — R08b-4와 같은 일) 그 줄을 적는다. T516 · T518 · T490이 글 · 셈을 지킨다.

## 위험

- **R1 늦게가 "점수만 깎는 함정"으로 느껴짐(W1)** — 어김의 순간(종 전에 무너진 상대를 침)에 화면이 "참아라"를 말하지 않는다: 무너짐 귀띔은 본 조건에서만 읽히고(`opponent_view.gd:588`) 조준 덧말은 시각을 받지 않는다. 지금 읽을 자리는 조건 칸("종(60초) 뒤에 끝내기 · 앞서면 -50" — 결투 내내 섬)과 시간 줄("종까지 N초") 둘이다. P3 · 덤 한 줄이 "모르고 쳤다"를 말하면 메인은 고치지 않고 BACKLOG R08c-1에 적는다 — 되돌림 길은 판 R8 뒤 한 덧계획: `stagger_hint_of`가 덧조건도 보게(`DuelScene`이 의뢰를 넘김) 하고 `TimedCondition`이 종 전에 "종 전 — 참아라"를 내는 것(화면 두 파일 · 덧조건 한 함수).
- **R2 빨리의 운(W2)** — 5031의 띠와 한 번 옮기기. 마지막 단에서 20% 아래로 남으면 판 R8 R08c-2가 "운의 판인가"를 본다. 버리는 결정(꼴 7을 빼기)은 판 R8의 답으로만.
- **R3 늦게가 길다** — 종 60 + 종 뒤에 다시 무너뜨리는 시간. 5031의 `bell_sec + L ≤ 120`이 봇의 첫 무너짐 시간으로 어림하고, 어김 띠와 부딪히면 이 규칙이 앞선다([T1] — 5031 ㉠)(종 뒤 무너뜨림은 자세 4에서 시작해 더 짧다). 사람 판의 길이는 P3의 "걸린 시간" 한 줄과 판 R8.
- **R4 "종 울림"의 순간이 조용하다** — 시간 줄 글만 바뀐다(소리 · 받아넘김 자리 글 없음 — D4가 새 이벤트를 막고, 덧조건은 END 말고는 순간을 갖지 않는다). 빨리에서는 종이 지난 뒤 서두를 까닭이 사라지고, 늦게에서는 "이제 쳐도 된다"를 놓칠 수 있다. 사운드 갈래의 주문서 한 줄(로드맵 258행 "종")은 판 R8의 답 뒤에.
- **R5 시간 줄 폭** — 어림 약 310px / 360px. T518 ④가 글꼴로 재고 P2가 창에서 본다. 넘치면 "남은 시간"을 "남은"으로(시간 창 판에서만 — `time_text`의 둘째 글) 줄이고 T518 ①의 시작 글을 함께 고친다.
- **R6 시험 줄이 2쪽으로 넘음** — 연습 목록 1쪽이 모두 시험 줄이 되어 진짜 의뢰를 찾으려면 한 쪽 넘겨야 한다. R08d 뒤 아홉이면 두 쪽 가까이. 판 R8의 목록 물음(시험 줄을 접는 칸 · 머리말)과 함께 — 이 계획은 연습 화면 코드 0줄.
- **R7 UI 바탕 `select`** — 의도한 차이다. 다른 장이 다르면 새어 나간 것(C2 확인 ①). C1 뒤에 UI가 한 장이라도 다르면 `time_text`의 옛 글이 어긋난 것(C1 확인 ①).

## 사용자 결정 필요

없음. 값 · 꼴 · 글 · 띠는 위임(메인이 대신 고름), 손맛은 판 R8(C3 3-5).
