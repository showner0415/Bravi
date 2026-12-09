# R08d — 버릇 끌어내기

- 계획 번호: R08d (로드맵 `docs/plans/R08-quest-variety-roadmap.md` v3의 넷째 덧계획 — 첫 묶음의 끝)
- 버전: v2 (2026-12-09 — 1회차 검토 design D1: 받아냄에서 헛침을 뺌. 끝의 "검토 대응(v2)")
- 개발 단계: 6단계 뒤 규칙 갈래 · 퀘스트 다양화(CLAUDE.md 9장 "진행 중 ②"). 단계를 넘지 않는다.
- 작업 나무: `C:\godot\bravi-r02b`, 가지 `R08d-provoke`(공용 `stage6-content` 8cb756e에서 냄). 믿는 바탕은 8cb756e의 `-Full` OK — V0를 따로 돌리지 않는다.
- 근거
  - 로드맵 2절 꼴 10(67행 — "그 버릇을 세 번 끌어내 받아낸 뒤 이겨라", 사연이 귀띔한 트리거를 **일부러** 밟는다), 88행(R08d = 10, 채점만), 110~113행(차례 · R08d가 공용에 든 뒤 스토리 096d2 재개 — 결정 2208), 171행(R08f는 새 종류의 말 규칙을 R08d가 정한 대로), 222행(결정 2209 — 끄는 칸 없음, 끌어내기 수는 지금 버릇 값으로), 247행(R08d 작업 줄 — 원본), 250행(R08f — 끌어내기 넷은 봇 `habit,` 줄로 문턱만큼 나오는지), D1 · D2(덧조건은 판을 끝내지 않는다), D4(판정 · 뇌 · 새 이벤트 0), D5(시험 의뢰는 `data/trials/`), D7(끌어내기의 조합 열쇠 = 제 스크립트 + 첫 지정 부위), W3(264행 — 연속 막힘은 받아 주기와 겹쳐 뺌, 헛치게 함은 일부러 밟는 여유를 재서 근거로), 275행(판 R8). BACKLOG 874행(R06a-5 · R04-3을 판 R8의 물음으로 실을지 R08d가 정함 — 결정 5045).
  - 위임(로드맵 210행 · R08a~c와 같음): 값 · 시험 의뢰의 의뢰인 · 상대 · 글 · 클래스 · 칸 이름 · 봇 띠는 메인이 대신 고른다. 손맛은 판 R8.
  - 지금 코드에서 확인한 것(이 계획을 쓸 때 읽음)
    - **반응의 표지**: `duel_core.gd:452~472` — 예비 동작마다 `TELL_START`에 `is_habit`(= `brain.current_is_habit`), 새 트리거의 반응에만 `habit`(&"whiffed" · &"close" · &"grazed"). 고르는 자리는 `opponent_brain.gd:367~404` `_choose_attack` 하나(버릇 차례대로, 셈은 쌓이고 반응이 나가면 0).
    - **반응의 끝 = 그 패턴의 마지막 STRIKE**: 패턴은 막힘 · 패리에서만 다음 타격으로 이어진다(`opponent_brain.gd:167`). 헛침 · 스침(내 자세가 깎임) · 유효타(내 패배)는 그 자리에서 패턴을 끝낸다. `STRIKE`의 `next_strike`가 −1이면 마지막 타격(`duel_core.gd:542`). 결과는 `StrikeResult { WHIFF, BLOCKED, PARRIED, GRAZE, HIT }`(`duel_types.gd:16`) — GRAZE는 "내가 스침을 맞음", HIT는 내 패배(`:573~574`).
    - **밀치기**: 밀착에서 막히거나 패리되면 `STRIKE`에 `shove: true`, 회수 0, 나를 밀어낸다(`duel_core.gd:530~532 · 551~559`). 교전에서 받으면 보통 타격이다.
    - **헛침**: 타격 시각에 간격이 멀리면 WHIFF(`duel_core.gd:501~502`). 걸음은 끝날 때 간격이 바뀐다 — 레이피어 `step_time` 0.3초(`data/weapons/rapier.tres:14`), 패리 창 0.18초(`:12`). 멀리면 상대는 예비 동작을 시작하지 않고 기다린다(`duel_core.gd:455~456`). 헛침 셈은 뛰어들기 뿌리 · 버릇 반응을 세지 않는다(`opponent_brain.gd:176~180`).
    - **봇의 같은 읽기**: `tests/duel_stats.gd:1211~1253` `_tally_habits`가 반응의 마지막 STRIKE로 결과를 가른다(막힘 · 패리 · 헛침 · 밀쳐짐 · 빠져서 받음 · 맞음). 받아 주기 봇(`:380`)은 `_meter_full`(`:664~669` — 본 조건의 `live_meter.value >= 100`)을 읽는다. 마무리는 `tests/duel_bots.gd:245~247`(`STAGGER_START`에 `cfg["finisher"]`).
    - **화면이 본 조건을 읽는 자리**: HUD 게이지(`live_meter`) · 무너짐 귀띔(`stagger_hint` — `opponent_view.gd:588`) · 받아넘김 자리(`attack_note` — 내 ATTACK에만)는 `core.conditions`(본 조건)에서만 읽힌다. 덧조건은 판을 끝내지 못한다(D2).
    - **상대**(버릇 · 자세): 02 브루노 스친 부위 · 다리 2(`opponent_02.tres:942~944`) · 04 세라피나 헛치게 함 1(`opponent_04.tres:119~120` — 반응은 파고드는 찌르기, 뛰어들기 칸) · 07 굴리엘모 붙어 있음 2(`opponent_07.tres:162~163` — 셋째가 밀치기). 셋 다 자세 9 · 무너진 뒤 4. 세라피나 파일의 모든 `tell_time`은 0.6 이상이고 1단의 가장 짧은 뿌리는 찌르기 0.65(`opponent_04.tres:75`). 연속 막힘 상대: 01 · 05 · 09 · 10.
    - **시험 의뢰**: 지금 여섯(상대 03 · 13 · 06 · 14 · 02 · 05, 의뢰인 브루노 · 타데오 · 굴리엘모 · 베네데토 · 비토리오 · 마테오). 연습 목록은 파일 이름 차례로 맨 앞, `LIST_ROWS` 5(`commission_select.gd:22`) — 1쪽 다섯 · 2쪽 하나. `r08d_*`는 2쪽으로 간다. T511은 R08c가 "고른 뒤 찾기"로 고쳐 2쪽도 찾는다. T510(`modifier_tests.gd:283~318`)은 ② 같은 이름 · 같은 그림의 진짜 의뢰, ③ 귀띔 낱말(`habit_tests.gd:595` — 02 "다리", 04 "물러", 07 "붙", 그리고 `:597` 02 · 04 · 07은 "크게 휘두" 금지), ⑤ 카드 사연 ≤ 7줄 · 조건 글 ≤ 3줄을 본다.
    - **대본 줄**: `score_script_tests.gd` `ROW_COUNT` 65 · `KIND_COUNT` 9(`:18~19`), 줄은 `:234`에서 끝난다, `_kind`(`:303~322`), `_strike`는 `next_strike`가 없으면 마지막 타격으로 읽힌다(`ev.get(..., -1.0)`).
    - **조합 열쇠**: `chain_tests.gd:455~474` · `chapter_tests.gd:574~594` · `sequel_tests.gd:218~237`이 `SequenceCondition`에 첫 부위를 붙인다. 새 본 조건은 스크립트 이름만으로 열쇠가 갈린다.
    - **봇 걸음**: `tests/verify.ps1` 121행(걸음 → 스크립트), 411~415행(R08c 걸음), 471~472행(줄 거름). `run_duel_stats.ps1`의 인자 블록 47~74행 · `$userArgs` 109~123행. `-Opponent`는 쉼표로 여럿(36행).

## 목표와 범위

이번 작업으로 확인할 결과:

1. 새 본 조건 `ProvokeCondition`이 "버릇의 반응을 N번 **받아낸** 뒤 유효타"를 채점한다 — 받아냄 = 반응의 마지막 타격이 막힘 · 패리이고 밀려나지 않음(헛침 — 물러서 피함 — 은 어느 버릇에서도 세지 않는다, 5035). 세 시험 판 어느 것도 물러서기만 하는 손으로 100점이 나지 않는다. 모자라게 끝내면 하나에 감점. 판정 · 뇌 · 이벤트 · 화면 코드는 0줄(게이지 · 무너짐 귀띔은 본 조건 자리를 그대로 탄다).
2. 시험 의뢰 셋(트리거가 다른 상대 — 스친 부위 브루노 · 붙어 있음 굴리엘모 · 헛치게 함 세라피나)이 연습 목록 2쪽에 서고, 고르면 카드 · 결투 · 결과가 선다. 연습 화면 코드는 0줄.
3. W3 — 세라피나의 헛치게 함을 일부러 밟는 여유를 데이터와 코어로 재서(T521) 반응 싸움이 아님을 근거로 적는다.
4. 끌어내기 수 N(시작 2)을 봇 `habit,` · `score,` 줄로 정한다 — 모르는 손으로는 잘 안 되고, 트리거를 밟는 손으로는 150초 안에 되는 수.
5. 기존 의뢰 124판과 시험 의뢰 여섯의 채점 · 이벤트 골든 · 걷기 골든 · 봇 줄(새 인자를 안 준 줄) · UI 바탕(연습 목록 `select` 한 장 밖)이 **글자까지 같다**.
6. 끝나면 공용에 합치고 스토리 갈래에 알린다(결정 2208 — 096d2를 다시 열 수 있다).

범위 밖: 기존 의뢰를 끌어내기로 바꾸기(R08f — `after_hatter` · `dance_booth` · `dance_shove` · `masterpiece_1`), 반응을 받아낸 순간의 소리 · 받아넘김 자리 글(위험 R1), 의뢰가 버릇을 끄는 칸(결정 1980 · 2209), 연속 막힘 상대의 끌어내기(W3).

## 설계 결정 (임시 — 모두 위임 안, "메인이 대신 고름". 번호는 작업 0이 5034~5199 자리를 다시 본다)

| 결정 | 내용 | 까닭 | 되돌리기 |
|---|---|---|---|
| 5034 | **본 조건 `ProvokeCondition`**(`scripts/commission/provoke_condition.gd`, `class_name ProvokeCondition extends CommissionCondition`) — 덧조건이 아니다. 칸: `@export var count := 2`(받아낼 반응 수, 1~3), `@export var short_penalty := 25`(모자란 반응 하나마다), `@export var finish_part := -1`(−1이면 모자 밖 어느 부위의 유효타든 판을 끝낸다. 0 이상이면 그 부위의 유효타만 — R08f가 부위 판을 갈음할 때), `@export var hit_penalty := 30`(`finish_part`가 있을 때 다른 곳 유효타 하나마다 — `TargetPartCondition`과 같은 값). 상태는 두지 않고 셈의 중심은 `walk(record)` 하나(R08b `SequenceCondition`의 꼴) | ① "받아낸 뒤 **이겨라**"는 판을 끝내는 조건이다 — 덧조건은 `check_end`가 없다(D2). ② 로드맵 R08f가 `TargetPartCondition`을 끌어내기로 **갈음**한다(165 · 250행) — 본 조건이어야 갈음이 선다. ③ HUD 게이지 · 무너짐 귀띔("아직 치지 마라")이 본 조건에서만 읽힌다 — 끌어내기의 함정(일찍 끝냄)을 막는 글이 화면 코드 0줄로 선다. ④ 받아 주기 봇의 `_meter_full`도 본 조건을 읽어 봇 도구가 싸다(5043) | 쉬움 — 새 파일 하나, 쓰는 데이터는 시험 의뢰 셋 |
| 5035 | **받아냄의 정의**(`walk`): 기록을 앞에서부터 걷는다. `TELL_START`에서 "반응 중"을 `bool(ev["is_habit"])`로 새로 세우고(참이면 `drawn` +1), 반응 중에 `next_strike`가 −1인(`float(ev.get("next_strike", -1.0)) < 0.0`) `STRIKE`가 오면 그 반응이 끝난다 — 결과가 BLOCKED · PARRIED이고 `ev.get("shove", false)`가 거짓이면 `received` +1, WHIFF면 `dodged` +1(물러서 피함), 그 밖(맞음 · 스침 · 밀려남)은 `spoiled` +1. 헛침을 빼는 것은 **모든 버릇의 반응에서 같다**(트리거로 가르지 않는다 — `walk`는 상대 데이터를 읽지 않는다). `STAGGER_START`는 "반응 중"을 지운다. 끊긴 반응(맞받음 · 엉킴으로 STRIKE 없이 다음 TELL_START)은 `drawn`에만 든다. 판을 끝내는 유효타 뒤의 이벤트는 걷지 않는다. 키는 `get`으로 읽는다(결정 2211) | 패턴은 막힘 · 패리에서만 이어지니 반응의 결과는 마지막 타격 하나로 가려진다(근거). 봇의 `_tally_habits`와 같은 읽기라 봇 수와 점수가 어긋나지 않는다. **밀려남을 빼는 것**은 굴리엘모의 버릇이 "한 칸 빠져서 받으면 열린다"(duel.md 버릇 절)로 설계된 손이고, 사연이 "빠져서 받게"를 말하므로 글과 셈이 같게(R08b 5021의 뜻). **헛침을 빼는 까닭(v2 — D1)**: ① 세라피나(헛치게 함) — 헛침을 세면 "예비 동작마다 S, 돌아와 또 S"만으로 트리거와 받아냄이 다 선다. 그녀의 버릇은 "높이를 읽고 막으면 열리고, 또 물러서면 짧고 확률이 걸린 빈틈"(duel.md 버릇 절)이라 막는 손이 설계된 답이다 ② 브루노(스친 부위) — 트리거는 치는 손이 밟지만 반응(왼 하단 → 왼 상단)을 물러서 헛치게 하면 "아래를 막고 같은 쪽 위로 올리는 손"(결정 1656a)이 빠진다 ③ 굴리엘모(붙어 있음) — 설계된 답 "한 칸 빠져서 받는다"는 교전에서 막는 것이라(`duel_bots.gd:298~301` `shove_step` — 빠진 뒤 다시 막음, `_tally_habits`의 "빠져서 받음"은 BLOCKED) 그대로 세어지고, 두 칸 달아나 헛치게 하면 안 센다 ④ 트리거별로 가르면 `walk`가 상대를 알아야 하고, 사연의 "받아내"(5040 ②)가 판마다 뜻이 갈린다. 그래서 세 판 모두 "물러서기만"으로는 받아낸 수가 0이다(브루노 · 굴리엘모는 물러서기만으로 트리거부터 서지 않는다). 로렌초의 "물러서거나 막는다"(성난 뛰어들기)는 R08f가 다시 정한다("넘기는 것") | 쉬움 — `walk`의 한 줄. 헛침을 다시 세려면 `dodged`를 `received`에 더하는 한 줄 |
| 5036 | **끝냄과 셈**: `check_end` — `walk`가 끝냄을 찾으면(ATTACK · HIT · 부위가 모자 아님, `finish_part` ≥ 0이면 그 부위만) 글, 아니면 "". `finish_part` ≥ 0일 때 다른 곳의 유효타는 판을 끝내지 않고 `strays` +1. `evaluate` = 끝냄이 없으면 0, 있으면 `max(100 − short_penalty × max(count − received, 0) − hit_penalty × strays, 0)`. 머리 유효타도 끝냄이고 감점이 없다(첫 피의 `risky_parts`를 들이지 않음). **값(시작 값 — 판 R8)**: N 2 · 모자람 하나에 25 → 받아낸 수 0 · 1 · 2가 50 · 75 · 100(전액 문턱 80은 다 받아내야 넘는다) | 25는 금지 · 차례 어김과 같은 값이고, N 2에서 "버릇을 보지 않고 첫 피만 낸 판"이 50 — 차례의 건너뜀 · 늦게의 일찍 끝냄과 같은 자리다(부분 보수). 머리 감점은 끌어내기의 손과 무관하고 머리는 큰 공격 뒤에만 닿아 칸만 는다 | 쉬움 — 값 칸 |
| 5037 | **화면은 본 조건 자리를 그대로**: `live_meter` = `{"label": "버릇", "value": int(100 × min(received, count) / max(count, 1)), "pending": 0, "text": "버릇 받아냄 %d/%d" % [min(received, count), count]}`. `stagger_hint` = 판이 끝났거나 `received >= count`이면 "", 아니면 `"치지 마라 — 버릇 %d/%d"`. 덮지 않는 것: `opening_hint` · `attack_note` · `end_moment` · `spares_injury_duel`과 덧조건 함수 다섯(`penalty` · `breach_note` · `warning_now` · `forbids_retreat` · `clock_mark`) | 받아 주기의 "받아냄 n/m · 아직"과 겹치지 않게 머리말 "버릇"을 붙인다. 받아낸 순간은 내 ATTACK이 아니라 상대의 STRIKE라 `attack_note`에 설 자리가 없다 — 게이지 글이 바뀌는 것이 알림이다(위험 R1). 무너짐 귀띔은 `DisarmCondition`의 "치지 마라 — 피를 본다"와 같은 꼴 | 쉬움 — 함수 둘 |
| 5038 | **글**(빼기는 '-'(U+002D), '−' · '→' 안 씀 — T75): `describe` — `finish_part` < 0: `"버릇 끌어내기 — 버릇의 반응을 %d번 막거나 받아넘긴 뒤 유효타. 피하거나 밀려나면 세지 않고, 모자라면 하나에 -%d."`, ≥ 0: `"버릇 끌어내기 — 버릇의 반응을 %d번 막거나 받아넘긴 뒤 %s에 유효타. 모자라면 하나에 -%d, 다른 곳 유효타는 -%d."`(부위 이름 `DuelTypes.PART_NAMES`). `check_end` — `received >= count`: `"버릇을 받아낸 뒤 %s에 유효타"`, 아니면 `"%s에 유효타 — 버릇 %d/%d"`(끝낸 부위 · min(received, count) · count). `explain` — 끝냄 없음: `["유효타를 넣지 못했다 — 0점"]`. 끝냄: ① `"%s에 유효타 — 100점에서 시작"` ② `received >= count`면 `"버릇을 %d번 받아냈다 — 감점 없음" % count`, 아니면 `"버릇을 %d/%d번 받아냈다 — -%d x %d" % [received, count, short_penalty, 모자란 수]` ③ `spoiled` > 0이면 `"받다가 맞거나 밀려난 반응 %d — 세지 않음"` ④ `dodged` > 0이면 `"물러서 헛치게 한 반응 %d — 세지 않음"` ⑤ `strays` > 0이면 `"다른 곳 유효타 %d회 — -%d" % [strays, strays × hit_penalty]` | 차례 · 금지의 결과 줄 꼴("… — 감점 없음", "-25 x 2")을 따른다. 맞거나 밀려난 반응과 피한 반응을 따로 알려 "왜 안 셌나"를 결과가 말한다. 카드 글이 "막거나 받아넘긴"(받아넘김 = 패리 — R04의 말)과 "피하거나"로 헛침을 안 셈을 먼저 말한다(v2) | 쉬움 — 글 |
| 5039 | **데이터 규칙**(T520 — `data/trials` · `data/commissions` 두 트리의 모든 의뢰): `ProvokeCondition`은 `conditions`에만(덧조건 칸에 들면 실패), 든 의뢰는 본 조건이 그것 하나, `count` 1~3, `short_penalty` > 0, `hit_penalty` > 0, `finish_part`는 −1이거나 0~5이고 모자(1)면 `opponent_wears_hat` 참. 상대는 버릇을 하나 이상 가지고 **연속 막힘(`BLOCKED_STREAK`) 버릇이 없다**(W3 — 바르톨로 · 아고스티노 · 멧돼지 · 바스티아노는 받아 주기와 같은 손이 된다). 시험 쪽 끌어내기 판의 상대 트리거가 `WHIFFED` · `CLOSE_TELLS` · `GRAZED_PART`를 하나씩 이상 덮는다 | W3를 테스트로 잠근다 — R08f가 바꿀 넷(로렌초 · 코르넬리아 · 굴리엘모 · 마르치아)은 모두 지난다 | 쉬움 — 넓히려면 규칙 한 줄 |
| 5040 | **끌어내기 판의 사연 말 규칙**(R08f가 따른다): ① 둘째 문단이 반응 수를 우리말 수로 말한다 — 낱말 표 `PROVOKE_COUNT_WORDS = {1: "한 번", 2: "두 번", 3: "세 번"}`의 `count` 줄. ② 둘째 문단에 **"받아내"**가 든다(받아내 · 받아낸 — 끌어내기 판이 첫 피 판과 다른 손임을 글이 알린다). ③ 사연에 숫자(0~9)를 쓰지 않는다(R08c 5029 ③과 같음 — N을 봇으로 옮기면 ①의 낱말만 고친다). 버릇 귀띔은 첫 문단 그대로(T349 ④). T520 ③이 ①~③을 본다. ④(v2 — 글로만 지키고 테스트는 보지 않는다) 트리거가 물러섬이거나 반응을 물러서 피하기 쉬운 판은 둘째 문단이 "피하지 말고" · "달아나면 안 넣는다"처럼 피한 반응을 안 셈을 말한다(5035) | 받아 주기의 "막아내"와 갈리는 낱말 하나를 둔다. N은 글과 셈이 같아야 한다(R08b 5021의 뜻) | 쉬움 — 글과 표 하나 |
| 5041 | **시험 의뢰 셋**(아래 "시험 의뢰의 글"): 스친 부위 `r08d_hive_raise` — 양봉가 체칠리아 × 브루노(opponent_02, 다리 2). 붙어 있음 `r08d_baker_shove` — 젊은 백작 레안드로 × 굴리엘모(opponent_07, 밀착 2 → 셋째 밀치기). 헛치게 함 `r08d_rival_dive` — 노름꾼 가스파로 × 세라피나(opponent_04, 헛침 1 → 파고드는 찌르기). 셋 다 `ProvokeCondition` 칸 기본값(N 2 · 25 · 부위 −1), 덧조건 없음. 세 판의 설계된 손(v2): 브루노 — 다리를 노려 스치고 치켜 올리기를 아래 → 위로 막는다, 굴리엘모 — 밀착에 붙어 있다가 셋째에 한 칸 빠져 막는다, 세라피나 — 예비 동작에 물러서 헛치게 하고 돌아와 파고드는 찌르기의 높이를 읽어 막는다 | 붙어 있음 · 헛치게 함은 그 트리거의 상대가 하나뿐이다. 스친 부위는 **트리거 부위가 모르는 손의 받아치기(가운데 중단 = 몸통)와 겹치지 않는 상대**를 골랐다 — 몸통(코르넬리아 · 마르치아) · 어디든(로렌초)은 모르고 쳐도 끌어내져 "일부러"가 서지 않는다(그 셋의 자연 끌어냄은 `r08dnatural`로 재서 R08f에 넘긴다 — 5044). 브루노 다리는 로드맵 67행의 본보기("브루노는 다리를")이고, 손(페루초) · 머리(로산나)는 가림 · 큰 공격 뒤에만 닿아 판이 길어진다. 브루노는 R08c 시험과 상대가 겹치나 의뢰인 · 종류가 다르다. 의뢰인은 그 상대와 이미 얽힌 진짜 의뢰의 사람(체칠리아 `hive_pipe` · 레안드로 `noble_baker`)과 R08f 쪽과 겹치지 않는 사람(가스파로) | 쉬움 — 데이터만. 스친 부위 판을 페루초(손 2)로 바꾸는 길은 위험 R4 |
| 5042 | **W3 — 헛치게 함을 일부러 밟는 여유**(T521): 여유 = 물러섬을 눌러도 되는 예비 동작 안의 시간 = 그 공격의 `tell_time` − `step_time`(걸음이 타격 시각 전에 끝나야 멀리). 세라피나의 모든 단 · 모든 비뛰어들기 뿌리(변주 포함)에서 가장 작은 값이 **0.35초**(1단 찌르기 0.65 − 0.30, 파일의 모든 `tell_time`이 0.6 이상이라 어느 단도 0.30 아래가 없다). 문턱 0.30초(가장 짧은 예비 동작에서도 보고 누를 바닥). **반응 싸움이 아닌 까닭(v2)**: 트리거는 헛침 한 번이면 되니 플레이어가 긴 예비 동작을 골라 물러설 수 있다 — 짧은 것은 막고 넘기면 된다. 그래서 최솟값보다 "여유가 넉넉한 공격이 단마다 얼마나 섞이는가"가 근거이고, T521 ①이 단마다 여유 0.5초 이상인 공격의 수와 가중치(`AttackData.weight`) 몫을 INFO로 찍는다. 돌아오는 W에는 시간 압박이 없다(멀리면 상대가 기다린다 — 근거). 로드맵의 "여유 약 0.1초"(결정 19 · R01 N2)는 물러서 **헛친 빈틈을 바짝 받아치려고** 돌아오는 손(`tight`)의 여유였다 — R06a 보고서도 `late`(첫 tick에 물러서 늦게 돌아옴)가 모든 예비 동작을 헛치게 했다고 적었다. **판단: 반응 싸움이 아니다 — 세라피나를 쓴다** | 원칙 4. 반응을 끌어내는 데 필요한 것은 헛침뿐이고 받아치기는 필요 없다(반응은 돌아온 뒤의 다음 예비 동작). 반응 자체는 물러서지 않고 막아야 센다(5035) — 관찰은 반응의 높이 읽기에 남는다 | 쉬움 — T521이 0.30 아래를 내거나 어느 단에 여유 0.5초 이상인 공격이 하나도 없으면 C2 앞에서 위험 R4 ㉯의 길 |
| 5043 | **봇 도구 `--provoke=<조준|on>`**(`tests/duel_stats.gd` · `tests/duel_bots.gd` · `tests/run_duel_stats.ps1`의 `-Provoke`): 준 판에서 ① 본 조건 게이지가 100이 되기 전에는 무너진 상대를 치지 않는다(`cfg["finish_gate"]` — `duel_bots.gd`의 `STAGGER_START`가 마무리를 걸기 전에 부른다) ② 값이 `on`이 아니면(`same` · `mid` · `thrust` · `arm` · `low` · `head` · `hand`) 게이지가 차기 전의 받아치는 조준을 그 값으로(차면 `-Counter`로 돌아감). 꼬리표 `,provoke=<값>`이 `stat,` 등 줄에 붙는다. 안 주면 한 줄도 다르지 않다(`cfg.has` — 결정 1493의 관례) | 끌어내기를 아는 손의 최소: 트리거를 밟고(조준 · 길), 다 받아낼 때까지 끝내지 않는다. 받아 주기 봇(`--patient`)은 받아치지 않아 스친 부위 트리거를 못 밟는다 | 쉬움 — 시험 도구만 |
| 5044 | **봇 걸음과 띠**(`-Bots`로만, `-Stats` 목록 밖, 모두 `-Opening 3 -Nine -Runs 60 -Habits`): 모르는 손 `r08dleg` · `r08dshove` · `r08ddive`(시험 의뢰 그대로), 아는 손 `r08dlegwise`(+ `-Provoke low` — 가운데 하단 = 다리) · `r08dshovewise`(+ `-Route close -ShoveStep -Provoke on`) · `r08ddivewise`(+ `-Route late -Provoke on` — 보통 예비 동작에서는 물러서고, 반응(파고드는 찌르기 — 뛰어들기 칸)은 막는다: `_route_guard`(`duel_stats.gd:819~823`)가 뛰어들기 뿌리를 기본 손에 넘기고 기본 `--dive=block`(117행 · 367~375행)이 쥐어 막는다. `-HabitDive`는 주지 않는다 — 새 셈에 맞는 손이 이미 이 꼴이라 봇 코드 0줄(v2)), 물러서기만 `r08ddiveflee`(v2 — + `-Route late -HabitDive retreat -Provoke on`: 반응에서도 물러서는 손. D1의 손이 새 셈에서 서지 않음을 수로 남긴다), 재기 `r08dnatural`(`-Opponent` 03 · 08 · 13 — 몸통 · 어디든 트리거의 자연 끌어냄, R08f 몫). **띠(시작 값)**: 모르는 손 `score,`의 100점 ≤ 20/60, 아는 손 100점 ≥ 36/60 · `stat,` 평균 판 길이 ≤ 120초, 물러서기만 `r08ddiveflee` 100점 ≤ 20/60이고 `habit,`의 헛침이 막힘 · 패리보다 많다(밀착에서 시작한 반응은 `_route_guard`가 물러서지 않아 막힐 수 있다 — 띠 밖이면 그 막힘이 밀착에서 왔는지 보고서에 적고 N은 옮기지 않는다, 막은 손이라 D1의 손이 아니다). `r08ddiveflee`는 N 옮기기의 근거가 아니다. **N 옮기기는 판마다 한 번**(두 걸음을 다시 잰다): 아는 손이 띠 밖이면 N 1로, 아는 손 100점 ≥ 54/60 · 평균 ≤ 60초 · 모르는 손 ≤ 6/60이면 N 3으로("세 번" — 로드맵 67행). 다시 잰 뒤 두 띠 안이면 남기고, 아니면 2로 되돌려 보고서 · BACKLOG R08d-2로. 옮기면 `.tres`의 `count`와 사연 둘째 문단의 수 낱말("한 번" · "세 번")을 함께 고친다(T520 ③) — T490 새 줄은 N 1~3 어디서나 서게 지었다 | 모르는 손으로 잘 되면 "일부러"가 없고(원칙 2), 아는 손으로 150초 안에 안 되면 원칙 1 밖이다. 120초는 사람 손의 여유. 봇은 사연을 모른다 — 수는 바닥과 천장이고 사람 손은 판 R8 | 쉬움 — 걸음 지우기, N은 `.tres` 한 칸 + 낱말 하나 |
| 5045 | **R06a-5 · R04-3**(BACKLOG 874행 — 결정 2224): **R04-3만 판 R8의 물음으로 싣는다**(R08d-5 — 무장 해제 판 한 판에서 "짧은 틈에 손을 쳐도 대가가 없는 것"이 싱거운가, 한 줄). R06a-5는 싣지 않는다 — R06-3(대본 정석 손이 충족도 0)의 뜯어보기가 먼저라 판에 물을 꼴이 서지 않았다. R07(점검)이 다시 본다 | 판 R8은 새 넷의 손맛이 중심이다. R04-3은 이미 있는 판으로 한 줄에 묻는다. R06a-5는 답할 거리가 아직 없다 | 쉬움 — BACKLOG 줄 |
| 5046 | **테스트만 고치는 것**: 조합 열쇠 세 벌(`chain_tests` · `chapter_tests` · `sequel_tests`의 `_combo_key`)에 `ProvokeCondition`이고 `finish_part` ≥ 0이면 `":%d" % finish_part`를 붙이는 한 갈래(D7 — 트리에 끌어내기 판이 0이라 지금 열쇠는 그대로, R08f가 쓴다). `practice_screen_tests.gd` T511 · `modifier_tests.gd` T510은 0줄(T511은 고른 뒤 찾고, 아홉째 뒤의 `after` 줄도 같은 2쪽 — 작업 0 ⑤가 확인). 연습 화면 코드 0줄 | R08c 5033과 같다 | 쉬움 |

### 메인이 대신 고름 (위 표의 모든 줄)

로드맵의 위임 그대로다. 값 · 꼴 · 글 · 띠의 손맛은 판 R8이 묻는다(C3 3-5의 BACKLOG 물음).

## 시험 의뢰의 글 (5040 · 5041 — 구현자는 이 글을 그대로 쓰고, 글자 수 · 문단 · 귀띔 · 말 규칙은 T510 · T520이 본다)

공통: `reputation_effect = {"accept": 0, "success": 0, "fail": 0}`, `haggle_min_stars = 3`, 플래그 칸 0, `opponent_wears_hat` 거짓, 자세 칸 0 · 0, 보수 45 · 팁 25, 흥정 글 없음. `conditions`는 `ProvokeCondition` 하나(칸은 기본값 — `.tres`에 적지 않는다), `modifiers`는 비운다. 본은 `data/trials/r08b_arm_head.tres`(본 조건 하나 · 덧조건 없음의 꼴 — 배열은 `Array[ExtResource("<commission_condition.gd id>")]([SubResource(...)])`). 사연에 숫자(0~9)를 쓰지 않는다(5040 ③).

**`data/trials/r08d_hive_raise.tres`** — 스친 부위. 양봉가 체칠리아 × 브루노(`res://data/opponents/opponent_02.tres`), 무대 `res://data/stages/court.tres`, 그림 `res://assets/art/clients/cecilia.png`.
- 사연(두 문단, 줄바꿈 하나):
  - "퇴역병 브루노 양반이 또 제 벌통 언덕에서 담뱃대를 피웁니다. 이번엔 언덕 사람들 앞에서 자기 칼은 아무도 못 받는다고 큰소리를 쳤지요. 그 양반은 다리를 두 번 스치면 다리를 베고 위로 치켜 올립니다."
  - "다리를 일부러 스쳐서, 그 치켜 올리는 칼을 물러서 피하지 말고 두 번 받아내 주십시오. 그다음에 피 한 방울이면 됩니다. 그 전에 피를 보면 큰소리가 덜 꺾입니다."
- `success_line` "치켜 올리는 칼을 다 받아내고 피를 봤지요. 언덕이 조용해졌습니다."
- `partial_line` "피는 봤는데 부탁한 그대로는 아니었습니다. 그만큼 덜겠습니다."
- `fail_line` "오늘도 언덕에서 담배 연기가 걷히지 않았습니다."
- `decline_line` "알겠습니다. 벌들에게는 제가 미안하다고 하지요."

**`data/trials/r08d_baker_shove.tres`** — 붙어 있음. 젊은 백작 레안드로 × 굴리엘모(`res://data/opponents/opponent_07.tres`), 무대 `res://data/stages/alley.tres`, 그림 `res://assets/art/clients/leandro.png`.
- 사연:
  - "자네 가게에 또 왔네. 그 제빵사 굴리엘모가 아직도 내 저택 앞에서 빵을 나눠 주네. 하인들은 그 사내 힘이 장사라며 겁을 먹었지. 붙어 서면 셋째에 밀치는 사내라네."
  - "그 밀치기를 두 번 받아내 보이게. 밀려나거나 달아나면 셈에 안 넣네, 한 칸만 빠져서 받게. 하인들이 보고 나면 피 한 방울로 끝내게. 그 전에 피를 보면 값을 깎겠네."
- `success_line` "밀치기를 다 받아내고 피를 봤군. 하인들이 이제 그 사내를 비웃네."
- `partial_line` "피는 봤네만 부탁한 그대로는 아니었지. 그만큼 깎겠네."
- `fail_line` "그 사내가 오늘도 빵 바구니를 들고 문 앞에 서 있네."
- `decline_line` "흥, 다른 칼잡이는 얼마든 있네."

**`data/trials/r08d_rival_dive.tres`** — 헛치게 함. 노름꾼 가스파로 × 세라피나(`res://data/opponents/opponent_04.tres`), 무대 `res://data/stages/piazza.tres`, 그림 `res://assets/art/clients/gasparo.png`.
- 사연:
  - "노름꾼 가스파로요. 건너편 의뢰소 세라피나가 광장 내기판에 대리로 선다기에 판돈을 걸었소. 그 여자는 물러서는 손을 한 번 보면 다음엔 파고든다 하오."
  - "일부러 물러서서 그 여자가 파고들게 하고, 그 칼은 피하지 말고 두 번 받아내 주시오. 그걸 봐야 그 여자 편에 건 놈들이 판돈을 토하오. 그 전에 피를 보면 내 몫이 줄어드오."
- `success_line` "파고드는 칼을 다 받아내고 피를 봤소. 판돈은 내 쪽으로 왔소."
- `partial_line` "피는 봤는데 부탁한 그대로는 아니었소. 그만큼 깎겠소."
- `fail_line` "오늘 판돈은 그 여자 편으로 넘어갔소."
- `decline_line` "알겠소. 판은 다음 장날로 미루겠소."

한마디가 모든 판에서 참인지(`commission.gd:38~39`): 해냄(> 80)은 N을 다 받아내고 유효타로 끝낸 판(100)뿐이라 "다 받아내고 피를 봤" 이 참이다(수를 말하지 않아 N을 옮겨도 그대로). 부분(1~80)은 모자라게 끝낸 판뿐이고, 0점은 유효타가 없는 판(시간 끝 · 내 패배)이라 세 `fail_line`이 참이다. 첫 문단의 귀띔 낱말은 "다리" · "붙" · "물러"(T349 ④), 02 · 04 · 07은 "크게 휘두"를 쓰지 않는다(`habit_tests.gd:597`). 글이 T117(280자 · 문단 둘) · T349 ④ · T510 ⑤ · T520 ③에 걸리면 구현자가 같은 뜻으로 줄이고 보고한다(5040의 수 낱말 · "받아내" · 피한 반응을 안 센다는 구절(5040 ④)과 귀띔 낱말은 남긴다). 카드의 조건 글(5038 `describe`, v2에서 세 자 늘었다)이 T510 ⑤의 3줄을 넘으면 "피하거나 밀려나면 세지 않고, "를 남기고 앞 구절을 줄인다.

## 작업 0 (구현 전 — 메인)

1. 번호 자리: `docs/DECISIONS.md`에서 `^- 50(3[4-9]|[4-9]\d)\.`가 0건인지, `tests/`에서 `T519|T52\d`가 0건인지 Grep(이 계획을 쓸 때 둘 다 문서 밖 0).
2. 공용 가지 `stage6-content`에 8cb756e 뒤 새 커밋이 있으면 `scripts/commission/` · `tests/score_script_tests.gd` · `tests/chain_tests.gd` · `tests/chapter_tests.gd` · `tests/sequel_tests.gd` · `tests/duel_stats.gd` · `tests/duel_bots.gd` · `tests/run_duel_stats.ps1` · `tests/verify.ps1` · `tests/run_tests.gd` · `tests/impact.psd1` · `data/trials/` 겹침만 본다.
3. 새 이름이 나무에 없는지 Grep: `ProvokeCondition` · `provoke_condition` · `provoke_tests` · `r08d_` · `--provoke` · `finish_gate` · `PROVOKE_COUNT_WORDS`(이 계획을 쓸 때 문서 밖 0).
4. 그림 · 이름 짝(T510 ②): `cecilia.png` · `leandro.png` · `gasparo.png`가 있고, 진짜 의뢰에서 "양봉가 체칠리아" · "젊은 백작 레안드로" · "노름꾼 가스파로"의 `client_portrait`가 모두 그 경로인지(이 계획을 쓸 때 `hive_pipe` · `noble_baker` · `customs_dice`에서 확인 — 같은 이름의 다른 판이 다른 그림을 쓰면 T510 ②가 떨어진다, 한 번 더 Grep).
5. 연습 목록: 시험 아홉이면 1쪽 다섯(r08a 둘 · r08b 둘 · `r08c_after_bell`) · 2쪽 넷(`r08c_before_feast` · `r08d_baker_shove` · `r08d_hive_raise` · `r08d_rival_dive`) + 진짜 첫 줄. T511의 `after`(`CommissionPick9`)가 아홉째와 같은 2쪽인지 `practice_screen_tests.gd:712~750`을 읽어 확인한다(다르면 C2 2-3에서 그 한 줄만 고침). 쪽 수는 26 → 27이라 UI `select` 한 장이 쪽 표시로 달라질 수 있다 — R08c C2의 길(새 `sonnet` 하위 에이전트 판정 → 바탕 다시 잡기).

## 작업 목록

새 테스트 파일은 `tests/provoke_tests.gd` 하나(T519~T522), `tests/run_tests.gd`의 `TEST_FILES`(94행 `timed_tests.gd` 다음 줄)와 `tests/impact.psd1`의 `TestChunks.D`(83행 끝)에 더하고, `impact.psd1` 36행 `trials` 규칙의 `Tests`에 `'provoke_tests'`를 더한다.

구현자 지시문에 옮길 것(C1 · C2 공통): Edit로만 고치고 다시 읽지 않는다, 로드한 자원을 고치지 않는다(테스트는 `.duplicate(true)` 또는 `.new()`로 메모리 객체 — 상대의 공격 목록을 바꿀 때는 `duplicate()`한 사본에 새 배열), 새 이름이 나무에 없는지 Grep(작업 0 ③), 글의 빼기는 '-'(U+002D)이고 '−'(U+2212) · '→'를 쓰지 않는다, 주석은 "왜"만 한 줄, 새 봇 칸은 `cfg.has(...)`로 막는다, `duel_core.gd` · `duel_hud.gd` · `opponent_view.gd`는 30KB 넘으니 고치지 않고 읽을 일이 있으면 Grep으로 그 함수만.

### C1 — 본 조건 클래스 · 셈 테스트 · W3 재기 (데이터 0)

| # | 대상 | 할 일 | 완료 확인 |
|---|---|---|---|
| 1-1 | 새 `scripts/commission/provoke_condition.gd` | 5034~5038: 칸 넷, `walk(record) -> Dictionary`(돌려주는 키: `drawn` · `received` · `spoiled` · `dodged` · `strays` · `finished`(bool) · `finish_part_hit`(끝낸 유효타의 부위, 없으면 −1) — 셈의 중심, 주석 한 줄 "반응의 결과는 그 패턴의 마지막 STRIKE 하나다 — 패턴은 막힘 · 패리에서만 이어진다(결정 5035)"), `describe` · `check_end` · `evaluate` · `explain` · `live_meter` · `stagger_hint`. 이벤트 키는 `ev.get(...)`으로 읽는다(`type` · `is_habit` · `next_strike` · `result` · `shove` · `part`). 덮지 않는 것은 5037 | T519 |
| 1-2 | `tests/chain_tests.gd:459~462` · `tests/sequel_tests.gd:222~225`의 `_combo_key` | 5046: `elif condition is SequenceCondition …` 갈래 뒤에 `elif condition is ProvokeCondition and (condition as ProvokeCondition).finish_part >= 0: script_path += ":%d" % (condition as ProvokeCondition).finish_part` | T519 ⑪, T404 등 그대로 |
| 1-3 | `tests/chapter_tests.gd:580~583`의 `_combo_key` | 5046: 같은 갈래를 그 함수의 꼴로 — `elif condition is ProvokeCondition and (condition as ProvokeCondition).finish_part >= 0: part = str((condition as ProvokeCondition).finish_part)` | 그대로 |
| 1-4 | 새 `tests/provoke_tests.gd`, `tests/run_tests.gd`, `tests/impact.psd1`(TestChunks D · `trials` 규칙의 Tests) | T519 · T521(아래 "테스트"). T520 · T522는 C2에서 같은 파일에 더한다. 파일 머리에 `const Core := preload("res://tests/core_tests.gd")` · `var _h := Core.new()`(코어 짓기 — `habit_tests.gd:24`와 같은 꼴), `const ChainTests := preload("res://tests/chain_tests.gd")` | check.ps1의 표 검사 OK |

### C2 — 시험 의뢰 · 대본 줄 · 데이터 · 화면 테스트 · 봇 도구 · 봇 걸음

| # | 대상 | 할 일 | 완료 확인 |
|---|---|---|---|
| 2-1 | 새 `data/trials/r08d_baker_shove.tres` · `r08d_hive_raise.tres` · `r08d_rival_dive.tres` | 5041 · "시험 의뢰의 글". `load_steps`는 ext · sub 자원 수에 맞춘다 | T510 · T520 · T490 새 줄 |
| 2-2 | `tests/score_script_tests.gd` | 대본 줄 일곱(아래 "T490 새 줄"), 이벤트 짓기 절에 `_habit_tell(t: float) -> Dictionary`(`{"type": DuelRecord.TELL_START, "t": t, "is_habit": true, "attack": null, "strike_time": t + 1.0, "duration": 1.0, "height": -1, "heights": []}`), `ROW_COUNT` 65 → 72, `KIND_COUNT` 9 → 10, `_kind`에 `ProvokeCondition` → `"PROVOKE"`(`TimedCondition` 줄 뒤), 테스트 이름(24행)을 "대본 채점: 의뢰 스물여섯 × (해냄 · 실수 · 차례 어김 · 종의 앞뒤 · 버릇 받아냄) — 점수 띠와 판이 끝나는 이벤트, 조건 타입 열"로, 225행 꼴의 머리 주석 한 줄(결정 5035 · 5036 — "받아낸 수가 N 1~3 어디서나 띠 안에 서게 지었다") | T490 |
| 2-3 | `tests/practice_screen_tests.gd` | 작업 0 ⑤가 `after` 줄이 다른 쪽이라고 하면 그 한 줄만 고른 뒤 찾기로. 아니면 0줄 | T511 OK(시험 아홉 — 2쪽에 넷) |
| 2-4 | `tests/provoke_tests.gd` | T520 · T522 | — |
| 2-5 | `tests/duel_stats.gd`, `tests/duel_bots.gd`, `tests/run_duel_stats.ps1` | 5043: ① `duel_stats.gd` — 변수 `var _provoke := ""`(머리 주석 절 19행 뒤에 `## 끌어내기(계획 R08d 결정 5043): --provoke=on|<조준> …` 한 줄), 인자 고리(193~196행 둘레)에 `--provoke=` 읽기, 값이 `on` · `same` · `mid` · `thrust` · `arm` · `low` · `head` · `hand`가 아니면 `print("stat,%s,모르는 끌어내기 조준" % 값)` · `quit(1)`. `aim` 람다(376~401행)에서 `_aim_last` 갈래 뒤 `match counter:`를 `match aim_counter:`로 — `var aim_counter := counter`, `_provoke`가 비지 않고 `on`이 아니며 `not _meter_full(core.record)`이면 `aim_counter = _provoke`. `cfg`(402~405행) 뒤에 `if _provoke != "": cfg["finish_gate"] = func() -> bool: return _meter_full(core.record)`. 꼬리표: `",patient"`를 붙이는 자리(Grep)와 같은 자리에 `_provoke`가 있으면 `",provoke=%s" % _provoke` ② `duel_bots.gd:245~247` — `if cfg.has("finisher") and (not cfg.has("finish_gate") or bool((cfg["finish_gate"] as Callable).call())):` ③ `run_duel_stats.ps1` — 인자 블록(47~74행)에 `[string]$Provoke = ''`, 123행 뒤 `if ($Provoke) { $userArgs += " --provoke=$Provoke" }`, 머리 주석에 `# -Provoke on|<counter> (plan R08d decision 5043): until the main condition meter is full the bot does not finish a staggered opponent; a counter value also replaces -Counter until then. Not given, lines are as before.` | C2 확인 ①의 통계 층(새 인자 없는 줄이 바탕과 같음) · ② |
| 2-6 | `tests/verify.ps1` | 5044: 121행 줄 끝에 `; r08dleg = 'run_duel_stats.ps1'; r08dlegwise = 'run_duel_stats.ps1'; r08dshove = 'run_duel_stats.ps1'; r08dshovewise = 'run_duel_stats.ps1'; r08ddive = 'run_duel_stats.ps1'; r08ddivewise = 'run_duel_stats.ps1'; r08ddiveflee = 'run_duel_stats.ps1'; r08dnatural = 'run_duel_stats.ps1'`. 415행 뒤에 주석 `# Plan R08d decision 5044: provoke trials — plain bot (does not know the habit) and the bot that steps on the trigger and waits (-Provoke); r08ddiveflee is the bot that also backs away from the reaction (dodges never count); r08dnatural measures natural draws for R08f (run with -Bots ...; not in the -Stats list).`과 여덟 배열 — 공통 `$c = '-Opening', '3', '-Nine', '-Runs', '60', '-Habits'`의 뜻으로 풀어 적는다: `r08dleg = @('-Commission', 'res://data/trials/r08d_hive_raise.tres', <공통>)` · `r08dlegwise = @(같은 것 + '-Provoke', 'low')` · `r08dshove = @('-Commission', 'res://data/trials/r08d_baker_shove.tres', <공통>)` · `r08dshovewise = @(같은 것 + '-Route', 'close', '-ShoveStep', '-Provoke', 'on')` · `r08ddive = @('-Commission', 'res://data/trials/r08d_rival_dive.tres', <공통>)` · `r08ddivewise = @(같은 것 + '-Route', 'late', '-Provoke', 'on')` · `r08ddiveflee = @(같은 것 + '-Route', 'late', '-HabitDive', 'retreat', '-Provoke', 'on')` · `r08dnatural = @('-Opponent', 'res://data/opponents/opponent_03.tres,res://data/opponents/opponent_08.tres,res://data/opponents/opponent_13.tres', <공통>)`. 472행 뒤 거름 두 줄: 일곱 시험 걸음은 `'^(stat|score|habit|dist),'`, `r08dnatural`은 `'^(stat|habit),'` | C2 확인 ② |
| 2-7 | (메인) N 옮기기 | 5044의 규칙대로 판마다 한 번. 옮기면 그 `.tres`의 `count` 한 칸과 사연 둘째 문단의 수 낱말 하나만 고치고 C2 확인 ①(규칙 `trials`만 고름) · ②의 그 판 두 걸음을 다시. T490 새 줄은 그대로 선다("T490 새 줄" 머리) | 보고서에 옮기기 전후의 수(옮기지 않았으면 그 까닭) |

`scripts/` · `scenes/`는 C2에서 0줄이다. 고쳐야 할 것처럼 보이면 고치지 말고 보고한다.

### C3 — 문서 · 합치기 (메인)

| # | 대상 | 할 일 |
|---|---|---|
| 3-1 | `docs/DECISIONS.md` | 5034~5046 한 줄씩(이 계획 표의 "내용" 칸을 줄여서, "메인이 대신 고름" 표시), 2-7에서 N을 옮겼으면 5036 · 5044 줄에 옮긴 값 |
| 3-2 | `docs/rules/commissions.md` 조건 타입 절 | `PROVOKE` 단락: `ProvokeCondition`(본 조건 — 버릇의 반응을 N번 받아낸 뒤 유효타) · 받아냄의 정의(5035 — 막힘 · 패리만, 피함 · 밀려남은 안 셈) · 셈과 값(5036) · 화면(게이지 "버릇 받아냄 n/N" · 무너짐 귀띔 — 5037) · 데이터 규칙(5039 — 연속 막힘 상대 금지) · 사연 말 규칙(5040) · 시험 의뢰 셋. `docs/rules/duel.md`는 0줄(버릇 규칙은 그대로) |
| 3-3 | `CLAUDE.md` 4장 조건 타입 줄 · 9장 진행 중 ② | 4장 조건 타입 나열에 `PROVOKE`(끌어내기 — 버릇의 반응을 받아낸 뒤 유효타) 한 구절, 9장은 "R08d 끝 · 다음은 판 R8(사용자 직접)" |
| 3-4 | `docs/reports/R08d-provoke.md`, `docs/PROGRESS.md` 끝, `docs/HANDOFF.md`(규칙 갈래 문단 — 다음은 판 R8, 앞 문단은 `HANDOFF_HISTORY.md` 머리로) | 보고서에 T521의 INFO 줄(여유의 최소와 그 공격), 봇 여덟의 `stat,` · `score,` · `habit,` 줄(5044의 띠와 견줌, 옮겼으면 전후), playtester 판정, "스토리 갈래에 알릴 파일" |
| 3-5 | `docs/BACKLOG.md` | 판 R8에 붙일 물음 · 재기(아래 "판 R8에 넘길 것" R08d-1~6), 874행 줄 끝에 5045의 답 한 구절("R04-3 → R08d-5로 판 R8에, R06a-5는 R07로") |
| 3-6 | 공용에 합치기(결정 2208) | 계획 끝 `-Full` OK 뒤 메인이 `R08d-provoke`를 공용 `stage6-content`에 합친다(push는 사용자가 시킬 때만). HANDOFF의 스토리 갈래 문단에 알림 줄: "096d2를 다시 열 수 있다 + 아래 '스토리 갈래에 알릴 파일' + R08e · f가 고칠 기존 의뢰 열일곱(로드맵 256행 목록)". 계획 번호가 바뀌므로(R08d → 판 R8) 그 커밋 뒤 `/clear`를 청한다 |

## 테스트 (T519~T522, 남는 번호 T523~T529)

메모리 객체: P = `ProvokeCondition.new()`(기본 — N 2 · 25 · 부위 −1 · 30), PL = 같은 것에 `finish_part = DuelTypes.Part.LEGS`. 기록은 `score_script_tests.gd`의 `_attack` · `_strike` · `_record` 꼴과 2-2의 `_habit_tell`을 옮겨 쓴다(T = 반응 TELL_START, N = `is_habit` 거짓인 TELL_START, S(결과, 덧) = STRIKE — `next_strike`를 주지 않으면 마지막 타격, A(결과, 부위) = ATTACK).

- **T519 끌어내기 셈**(C1): ① 받아냄: [T · S(BLOCKED)] · [T · S(PARRIED)] 각각 `walk.received` 1. [T · S(WHIFF)]는 `received` 0 · `dodged` 1 · `spoiled` 0(v2 — D1), [T · S(WHIFF) · T · S(WHIFF) · A(HIT, 몸통)](물러서기만 한 판)은 `received` 0 · 50. [T · S(GRAZE)] · [T · S(HIT)] · [T · S(BLOCKED, `shove` 참)]은 `received` 0 · `spoiled` 1 ② 패턴: [T · S(BLOCKED, `next_strike` 2.0) · S(BLOCKED)]는 1, [T · S(BLOCKED, `next_strike` 2.0) · S(GRAZE)]는 0 · `spoiled` 1, [N · S(BLOCKED)]는 `drawn` 0 · `received` 0, [T · N · S(BLOCKED)](끊긴 반응 뒤 보통 공격)는 `drawn` 1 · `received` 0, [T · STAGGER_START · S(BLOCKED)]는 0 ③ 점수(P, 끝은 몸통 유효타): 받아낸 수 0 · 1 · 2 · 3 → 50 · 75 · 100 · 100, 유효타 없음(시간 끝) → 0, 모자(`HAT`) 유효타는 끝내지 않음, 머리 유효타는 끝냄 · 감점 없음, `count` 3 · 받아낸 1 → 50, `short_penalty` 60 · 받아낸 0 → 0(바닥) ④ PL: [받아냄 둘 · A(HIT, 몸통) · A(HIT, 다리)] → 70 · `strays` 1, [받아냄 둘 · A(HIT, 몸통)]은 `check_end` "" ⑤ 끝 뒤는 걷지 않음: [A(HIT, 몸통) · T · S(BLOCKED)] → `received` 0 · 50 ⑥ `describe` 글자까지: P "버릇 끌어내기 — 버릇의 반응을 2번 막거나 받아넘긴 뒤 유효타. 피하거나 밀려나면 세지 않고, 모자라면 하나에 -25.", PL "버릇 끌어내기 — 버릇의 반응을 2번 막거나 받아넘긴 뒤 다리에 유효타. 모자라면 하나에 -25, 다른 곳 유효타는 -30." ⑦ `check_end` · `explain` 글자까지(5038): 받아냄 둘 + 몸통 → "버릇을 받아낸 뒤 몸통에 유효타" · ["몸통에 유효타 — 100점에서 시작", "버릇을 2번 받아냈다 — 감점 없음"], 받아냄 하나 + 밀려남 하나 + 다리 → "다리에 유효타 — 버릇 1/2" · ["다리에 유효타 — 100점에서 시작", "버릇을 1/2번 받아냈다 — -25 x 1", "받다가 맞거나 밀려난 반응 1 — 세지 않음"], 받아냄 하나 + 헛침 하나 + 몸통 → ["몸통에 유효타 — 100점에서 시작", "버릇을 1/2번 받아냈다 — -25 x 1", "물러서 헛치게 한 반응 1 — 세지 않음"], PL ④의 첫 기록 → 줄 끝에 "다른 곳 유효타 1회 — -30", 끝냄 없음 → ["유효타를 넣지 못했다 — 0점"] ⑧ `live_meter`: 받아냄 1 → `label` "버릇" · `value` 50 · `text` "버릇 받아냄 1/2", 받아냄 3 → 100 · "버릇 받아냄 2/2" ⑨ `stagger_hint`: 받아냄 1 · 끝나지 않음 → "치지 마라 — 버릇 1/2", 받아냄 2 → "", 끝난 기록 → "" ⑩ 덮지 않은 것: `opening_hint(rec, 0.7)` "" · `attack_note` "" · `end_moment` &"" · `spares_injury_duel()` 거짓 · `penalty` 0 · `clock_mark(10.0)` "" ⑪ `Commission.new()`에 `conditions = [P]`의 `evaluate`가 P의 `evaluate`와 같고, `ChainTests.new()._combo_key`가 P 의뢰 · PL 의뢰에 서로 다른 열쇠(PL만 `provoke_condition.gd:5`)를 낸다(상대는 `load("res://data/opponents/opponent_02.tres")` 읽기만).
- **T520 끌어내기 데이터**(C2): ① `load_tree("res://data/trials")` · `load_tree("res://data/commissions")`의 모든 의뢰가 5039를 지킨다(`modifiers`에 `ProvokeCondition` 없음, 든 의뢰는 `conditions.size() == 1`, 칸 범위, 상대의 버릇 ≥ 1 · `BLOCKED_STREAK` 없음 — 트리 쪽 끌어내기 판 수는 `print("INFO T520 …")`, 지금 0) ② 시험 쪽 끌어내기 판들의 상대 트리거가 테스트 파일 머리의 상수 `PROVOKE_TRIAL_TRIGGERS`(`[WHIFFED, CLOSE_TELLS, GRAZED_PART]`)를 모두 덮는다(위험 R4 ㉯로 갈음하면 이 상수에서 `WHIFFED` 한 칸을 빼고 ①에 `WHIFFED` 금지를 더한다) ③ ①의 모든 끌어내기 판의 사연이 5040을 지킨다: 둘째 문단(T117과 같은 길로 가른 둘째 조각)에 `PROVOKE_COUNT_WORDS[count]`(테스트 파일 머리의 상수)와 "받아내", 사연 전체에 숫자 0~9 없음. 실패 메시지에 파일 이름과 빠진 낱말 ④ `load_tree("res://data/commissions")`의 수가 124 그대로.
- **T521 헛치게 함의 여유 — W3**(C1, 5042): ① 데이터: `opponent_04.tres`의 단 0 ~ `tier_count() - 1`(`at_tier(i)`)마다 `attacks`의 모든 공격과 그 `variants` 가운데 `dive`가 아닌 것의 `tell_time - 레이피어 step_time`의 최솟값 — `print("INFO T521 세라피나 헛치게 함의 여유 최소 %.2f초 (%d단 %s)")`, 단언 ≥ 0.30 − 0.0001. 단마다 한 줄 더(v2): `print("INFO T521 %d단 여유 0.5초 이상 %d/%d · 가중치 몫 %.0f%%")` — 그 단의 비뛰어들기 공격(변주는 뿌리의 무게를 나눠 갖지 않고 뿌리 하나로 센다 — 변주의 여유는 최솟값에만 든다) 가운데 여유 ≥ 0.5인 수 / 전체 수, 그 공격들의 `weight` 합 / 전체 `weight` 합. 이 줄은 단언하지 않는다 — C1 확인 ①이 옮겨 적고, 어느 단이 0이면 5042 되돌리기(위험 R4 ㉯)를 메인이 고른다 ② 코어: `opponent_04`의 `duplicate()` 사본에 `attacks = [1단의 가장 짧은 비뛰어들기 공격]` · `attack_bag_sets = 0`(버릇은 그대로)을 넣고 `_h._make_core(사본, 1, [], false)`로 짓는다. 운전은 `habit_tests.gd`의 `_drive` · `_whiff_run`(247~258행) 꼴을 옮긴다. 판 ㉠: 교전에서 처음 선 `TELL_START`의 `strike_time` St를 적고, 매 tick `core.time >= St - step_time - 0.05`이면 한 번 `core.step(-1)` → 첫 `STRIKE`가 WHIFF, 그 뒤 `core.step(1)`로 돌아오면 다음 `TELL_START`가 `is_habit` 참 · `habit` == &"whiffed" ③ 판 ㉡: 같은 짓기에서 `St - step_time + 0.05`에 누르면 첫 `STRIKE`가 WHIFF가 아니다(여유의 경계가 `tell_time - step_time`임을 코어로 확인) ④ ②의 `TELL_START`의 `duration`이 ①이 쓴 그 공격의 `tell_time`과 같다(교전 · 팔 둔함 없음).
- **T522 결투 화면의 끌어내기**(C2. `timed_tests.gd` T518 ⑤ · `modifier_tests.gd` T512의 `_spawn` 꼴): 세 시험 의뢰로 띄운 판마다 ① `core.conditions`가 `ProvokeCondition` 하나 ② HUD 게이지의 글(`duel_hud.gd`에서 `live_meter`를 Grep — 741행 둘레의 그리는 자리만 읽는다)에 "버릇 받아냄 0/2"가 든다(2-7로 N을 옮긴 판은 그 N) ③ HUD 조건 칸(`_condition_label`)의 줄 수가 보이는 줄 수를 넘지 않는다(T518 ⑤와 같은 길).

### T490 새 줄 (`tests/score_script_tests.gd`, 경로는 `TRIALS` 상수)

받아낸 수가 3 또는 0이 되게 지었다 — 3이면 N 1~3 어디서나 100, 0이면 100 − 25N(N 1 · 2 · 3 → 75 · 50 · 25)이 띠 [25, 75] 안이라 2-7이 N을 옮겨도 줄이 그대로 선다. 헛침은 받아냄이 아니다(5035 — v2). `ends`는 일곱 모두 참(`check_end`가 마지막 유효타에서 처음 선다 — 그 앞에 유효타가 없다), `reason`은 `win`. 표의 T = `_habit_tell`, S = `_strike`(덧이 없으면 마지막 타격), G = 스침 `_attack(…, AR.GRAZE, …)`, A = 유효타 `_attack(…, AR.HIT, …)`.

| 의뢰 | 대본 | 이벤트 | 손셈 | 띠 |
|---|---|---|---|---|
| r08d_hive_raise | 해냄 | G 다리 3 · G 다리 5 · T 6 · S(BLOCKED, `next_strike` 7.7) 7 · S(BLOCKED) 7.7 · G 다리 11 · G 다리 13 · T 14 · S(PARRIED) 15 · G 다리 19 · G 다리 21 · T 22 · S(BLOCKED) 23 · A 몸통 27 | 받아냄 3 → 100 | 100 |
| r08d_hive_raise | 일찍 | G 다리 3 · G 다리 5 · A 다리 8 | 받아냄 0 → 100 − 25N | 25~75 |
| r08d_baker_shove | 해냄 | T 4 · S(BLOCKED, `shove` 참) 5 · T 9 · S(BLOCKED) 10 · T 14 · S(PARRIED) 15 · T 19 · S(BLOCKED) 20 · A 칼 든 팔 24 | 받아냄 3(밀려남 1은 안 셈) → 100 | 100 |
| r08d_baker_shove | 밀려남 | T 4 · S(BLOCKED, `shove` 참) 5 · T 9 · S(BLOCKED, `shove` 참) 10 · A 몸통 14 | 받아냄 0 → 100 − 25N | 25~75 |
| r08d_rival_dive | 해냄 | T 4 · S(BLOCKED) 5 · T 9 · S(PARRIED) 10 · T 14 · S(BLOCKED) 15 · A 몸통 19 | 받아냄 3 → 100 | 100 |
| r08d_rival_dive | 물러서기만(v2 — D1의 손) | T 4 · S(WHIFF) 5 · T 9 · S(WHIFF) 10 · T 14 · S(WHIFF) 15 · A 몸통 19 | 받아냄 0(헛침 3은 안 셈) → 100 − 25N | 25~75 |
| r08d_rival_dive | 맞음 | T 4 · S(GRAZE) 5 · A 몸통 9 | 받아냄 0 → 100 − 25N | 25~75 |

## 확인

믿는 바탕: 8cb756e의 트리(`-Full` OK). 모든 명령은 `C:\godot\bravi-r02b`에서 메인이 **전경으로**, `PARTIAL`이면 같은 명령을 다시.

**C1 뒤**
1. `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn r08d -Budget 450`
   - 고름: **Full**(까닭 — `scripts/commission/provoke_condition.gd`(`*_condition.gd`) · `tests/run_tests.gd` · `tests/impact.psd1`).
   - 기대 요약: `OK` — 테스트 네 조각 + 통계 층 OK(새 T519 · T521 포함, T490(65줄 · 종류 9) · T404 · T507~T518 그대로), 스모크 OK, 이벤트 골든 같음, 걷기 골든(42 · 100) SAME, 찍기 · **UI 152장이 바탕과 같음**(끌어내기 데이터가 아직 없다). T521 ①의 INFO 줄(여유 최소와 단마다의 여유 0.5초 이상 수 · 가중치 몫)을 요약 또는 로그에서 옮겨 둔다 — 최소가 0.30 아래이거나 어느 단의 수가 0이면 C2 앞에서 위험 R4 ㉯의 길.
2. `git diff --stat 8cb756e -- data scenes` 가 빈 줄, `git diff --stat 8cb756e -- scripts`가 `provoke_condition.gd`(새) 하나뿐.

**C2 뒤**
1. `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn r08d -Budget 450`
   - 고름: **Full**(`tests/verify.ps1` · `tests/duel_stats.gd`) + 규칙 `trials`(`modifier_tests` · `practice_screen_tests` · `score_script_tests` · `sequence_tests` · `timed_tests` · `provoke_tests`, UI `select`).
   - 기대 요약: `OK`, T490(72줄 · 종류 10) · T510(시험 아홉) · T511(시험 아홉 — 2쪽에 넷) · T117 · T512 · T513~T522 OK, 걷기 골든 SAME, 이벤트 골든 같음, **통계 층이 바탕과 같음**(새 인자 `--provoke`를 안 준 줄 — 5043), 찍기 바탕과 같음. **UI는 `select` 한 장까지만 다를 수 있다**(쪽 표시 26 → 27) — 그 밖의 장이 다르면 새어 나간 것. 다르면 새 하위 에이전트(`sonnet`)에게 "목록 다섯 줄이 모두 '시험 · '로 시작하는가 · 잘리거나 겹친 글이 없는가 · 쪽 표시가 서는가"로 판정을 받고 바탕을 다시 잡는다(작업 0 ⑤).
2. `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn r08d -Bots r08dleg,r08dlegwise,r08dshove,r08dshovewise,r08ddive,r08ddivewise,r08ddiveflee,r08dnatural -Budget 450` → 일곱 시험 걸음에 `stat,` · `score,` · `habit,` 줄(아는 손 셋은 `,provoke=…` 꼬리표), `r08dnatural`에 상대 셋의 `stat,` · `habit,` 줄이 선다. 5044의 띠와 견주고, 밖이면 2-7(판마다 한 번). **기대 띠**: 모르는 손 `score,` 100점 ≤ 20/60(브루노 · 세라피나는 트리거를 안 밟아 0 가까이, 굴리엘모는 뛰어들기 · 밀착으로 저절로 붙는 몫만), 아는 손 100점 ≥ 36/60 · 평균 ≤ 120초, `habit,`의 "맞음"이 아는 손의 반응 수보다 작고 아는 손 셋의 받아냄(막힘 + 패리 + 빠져서 받음)이 헛침보다 많다, `r08ddiveflee` 100점 ≤ 20/60 · 헛침 > 막힘 + 패리(5044). `r08dnatural`은 띠가 없다 — 판당 스친 부위 반응 수를 보고서와 BACKLOG R08d-3에.
3. `git diff --stat 8cb756e -- data/commissions data/days data/tales data/story data/opponents scripts scenes` 가 C1의 한 파일뿐.

**playtester**(창에서만 보이는 것 — C2 뒤 한 번, 2-7을 했으면 그 뒤. 차례는 메인이 `wait_turn.ps1 -Name r08d` 백그라운드로 먼저): 연습 화면 → 의뢰 목록.
- P1 2쪽 첫 넷이 "시험 · 길드장의 아들 마테오 · 브루노", "시험 · 젊은 백작 레안드로 · 굴리엘모", "시험 · 양봉가 체칠리아 · 브루노", "시험 · 노름꾼 가스파로 · 세라피나"이고 다섯째에 시험 머리말이 없다. 세 카드의 사연 · 조건 글("버릇 끌어내기 — 버릇의 반응을 2번 막거나 받아넘긴 뒤 유효타. …")이 잘리지 않는다.
- P2 체칠리아 × 브루노: HUD 게이지 "버릇 받아냄 0/2". 다리(가운데 아래)를 두 번 스치면 치켜 올리기(왼 아래 → 왼 위)가 오고, 둘 다 막으면 게이지가 "1/2"로 바뀐다. 다 받아내기 전에 상대가 무너지면 상태 곁에 "치지 마라 — 버릇 1/2". 다 받아낸 뒤 유효타면 결과에 "버릇을 2번 받아냈다 — 감점 없음".
- P3 가스파로 × 세라피나: 예비 동작이 보이면 S로 물러서 헛치게 하고 W로 돌아오면 다음 예비 동작이 파고드는 찌르기다 — 막으면 게이지가 오르고, 그 찌르기에도 물러서 헛치게 하면 오르지 않으며 결과에 "물러서 헛치게 한 반응 1 — 세지 않음"이 선다(v2). 물러섬을 누르는 데 쫓기는 느낌이 있었는지 한 줄(W3).
- P4 레안드로 × 굴리엘모: 밀착에 붙어 있다가 셋째 예비 동작(밀치기)을 밀착에서 막으면 밀려나고 게이지가 오르지 않으며, 한 칸 빠져서 막으면 오른다. 결과에 "받다가 맞거나 밀려난 반응 1 — 세지 않음"(밀려난 판에서).
- P5 아무 판에서 다 받아내기 전에 유효타로 끝내면 결과가 부분 점수이고 "버릇을 0/2번 받아냈다 — -25 x 2".
- 덤 한 줄: 받아낸 순간을 알아챘는가(게이지 글만 바뀐다 — 위험 R1) · 무너짐 귀띔이 일찍 끝내는 것을 막았는가 · 세 판의 손이 서로 달랐는가(느낌 한 줄).
손맛(끌어내기가 손을 바꾸는가 · N · 25)은 묻지 않는다 — 판 R8.

**계획 끝**(C3 커밋 앞, 공용에 합치기 앞): `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn r08d -Full -Budget 450` → `OK`.

## 스토리 갈래에 알릴 파일 (`C:\godot\bravi`, 096d2에서 멈춤 — 3-6에서 HANDOFF 알림 줄로. 이 계획이 공용에 들면 096d2를 다시 열 수 있다 — 결정 2208)

- 새 `scripts/commission/provoke_condition.gd`(본 조건 — 쓰는 데이터는 `data/trials/`뿐이라 스토리의 셈에 안 듦).
- 새 `data/trials/r08d_baker_shove.tres` · `r08d_hive_raise.tres` · `r08d_rival_dive.tres` — 연습 목록 맨 앞 시험 줄이 여섯에서 아홉(1쪽 다섯 · 2쪽 넷). 진짜 의뢰의 첫 줄이 2쪽 둘째에서 2쪽 다섯째로, `CommissionPick` 번호가 셋 더 밀린다 — 스토리 테스트가 번호나 "몇 쪽 몇째"로 고르면 걸린다.
- `tests/score_script_tests.gd`(`ROW_COUNT` 72 · `KIND_COUNT` 10), `tests/chain_tests.gd` · `chapter_tests.gd` · `sequel_tests.gd`(`_combo_key`의 끌어내기 갈래 — 트리에 끌어내기 판이 없으면 열쇠 그대로), 새 `tests/provoke_tests.gd`, `tests/run_tests.gd`, `tests/impact.psd1`, `tests/duel_stats.gd` · `duel_bots.gd` · `run_duel_stats.ps1`(`-Provoke` — 안 주면 줄 그대로), `tests/verify.ps1`(걸음 여덟).
- UI 바탕 `select` 한 장(달라졌을 때만).
- `docs/rules/commissions.md` 조건 타입 절(`PROVOKE`), `CLAUDE.md` 4장 한 구절. 끌어내기 판 사연의 말 규칙(5040)과 데이터 규칙(5039 — 연속 막힘 상대 금지)은 R08f와 스토리가 새 끌어내기 판을 쓸 때 따른다.
- R08e · f가 고칠 기존 의뢰 열일곱(로드맵 256행) — 스토리가 이 파일을 고치려면 먼저 알릴 것.

## 넘기는 것 (R08f가 끌어내기를 진짜 의뢰에 넣을 때)

- R08f의 넷 가운데 셋(`after_hatter` 로렌초 어디든 3 · `dance_booth` 코르넬리아 몸통 3 · `masterpiece_1` 마르치아 몸통 2)은 트리거 부위가 모르는 손의 받아치기와 겹친다 — `r08dnatural`의 판당 자연 끌어냄을 보고, N을 그 위로 두거나(5044의 "모르는 손 ≤ 1/3") `finish_part`를 갈음 전 부위로 두어 손을 바꾼다. 수가 넘치면 예비(`customs_boots` · `lace_3` — 둘 다 로렌초라 같은 문제)가 아니라 다른 트리거 판을 찾는다(BACKLOG R08d-3).
- `dance_shove`(굴리엘모)는 이 계획의 `r08dshovewise` 수가 근거다. 걷기(`tests/story_walk.gd`의 `install_hand`)의 가짜 기록에 `TELL_START` · `STRIKE`가 없으면 끌어내기 판의 걷기 점수는 늘 "받아냄 0"이다 — R08f 작업 0이 걷기 손이 그 판을 어떻게 채점하는지 본다(결정 2211과 함께).
- 갈음할 때 `finish_part`는 그 판의 옛 `target_part`(부위 판의 말을 살림), 사연 둘째 문단은 5040 ①~④.
- (v2 — D1) 받아냄은 막힘 · 패리뿐이다(5035). 로렌초의 성난 뛰어들기는 버릇 설계가 "물러서거나 막는다"라 `after_hatter`에서 물러선 반응은 세지 않는다 — R08f가 그대로 둘지(사연이 "막아서 받아라"를 말함), 그 판에만 헛침을 세는 칸을 둘지 정한다. 칸을 더하면 기본값에서 지금 셈이 한 줄도 다르지 않게.
- (tech 비차단) R08f 작업 0이 `is TargetPartCondition` 자리를 다시 본다 — 지금은 `duel_hud.gd:280` 하나(`label_for` — 결정 1446). 부위 판을 끌어내기로 갈음하면 그 판의 HUD 이름표가 달라질 수 있다.

## 판 R8에 넘길 것 (C3 3-5 — `docs/BACKLOG.md` R08d-N)

- R08d-1 **[판 R8의 물음] 끌어내기의 손맛** — 첫 피 · 부위 판과 다른 손으로 느껴지는가, 세 트리거(다리를 노림 · 붙어 있음 · 물러섬) 가운데 "일부러 밟는다"가 선 것과 안 선 것, 받아낸 순간을 알아챘는가(게이지 글만 — 위험 R1), 무너짐 귀띔 "치지 마라 — 버릇 n/N"이 일찍 끝내는 것을 막았는가.
- R08d-2 **[판 R8의 물음] 값** — N(2, 2-7로 옮겼으면 전후와 봇 수), 모자람 하나에 25, 밀려난 반응을 안 세는 것(굴리엘모), 물러서 피한 반응을 안 세는 것(세 판 모두 — v2, 세라피나의 "물러서서 끌어내고 막아서 받는" 손이 섰는가), 머리 유효타에 감점이 없는 것.
- R08d-3 **[재기 → R08f] 자연 끌어냄** — `r08dnatural`의 로렌초 · 코르넬리아 · 마르치아 판당 반응 수. R08f의 N · 부위가 그 위에 서야 한다("넘기는 것" 첫 줄).
- R08d-4 **[재기] 사람 손의 판 길이** — 봇은 사연을 모른다. 아는 손 봇의 평균 판 길이와 사람 판의 길이(P2 ~ P4의 걸린 시간 한 줄)를 판 R8에서 견준다(원칙 1).
- R08d-5 **[판 R8의 물음] R04-3** — 무장 해제 판 한 판: 짧은 틈에도 손을 쳐서 날려도 대가가 없는 것이 싱거운가(결정 5045).
- R08d-6 **[확인] 창에서 못 본 것** — playtester가 P2 ~ P5의 줄에 닿지 못하면(반응을 못 끌어냄 · 빈틈에 공격을 못 넣음 — R08b-4 · R08c-6과 같은 일) 그 줄을 적는다. T519 · T522 · T490이 글 · 셈을 지킨다.

## 위험

- **R1 받아낸 순간이 조용하다** — 받아냄은 상대의 STRIKE라 받아넘김 자리 글(`attack_note` — 내 ATTACK에만)이 서지 않고 게이지 글만 바뀐다(5037). 판 R8 R08d-1이 "몰랐다"를 말하면 되돌림 길은 한 덧계획: 받아넘김 자리가 본 조건의 STRIKE 글도 읽게(`duel_scene.gd`의 받아넘김 자리 — 덧조건 `breach_note`가 STRIKE를 읽는 길과 같은 꼴) 하고 `ProvokeCondition`이 "버릇 받아냄 n/N"을 내는 것. 사운드 갈래의 주문서 한 줄은 그 뒤.
- **R2 일찍 끝내는 함정(W1)** — 무너진 상대를 치면 판이 끝난다. 무너짐 귀띔 "치지 마라 — 버릇 n/N"이 막는 글이다(5037). 스침으로 무너뜨린 뒤 기다리면 자세 4로 돌아와 다시 끌어낼 수 있다.
- **R3 굴리엘모의 밀착 셈** — 밀착에 오래 있으면 엉킴이 교전으로 밀어낸다. 셈은 쌓이고 연속이 아니라(duel.md 버릇 절) 드나들어도 되나, `r08dshovewise`가 띠 밖이면 2-7(N 1)이 먼저이고 그래도 밖이면 보고서 · R08d-2로.
- **R4 갈음 길 둘**(v2 — 두 경우를 가름. 갈음 상대는 페루초(12, 칼 든 손 2 — 의뢰인 "도제 우두머리 산드로", `sandro.png`, 귀띔 낱말 "첫 장"))
  - ㉮ 브루노 판의 모르는 손이 띠를 넘으면 `r08d_hive_raise`를 페루초로 바꾼다. 트리거가 같은 스친 부위라 상대 · 의뢰인 · 첫 문단만 바뀌고 셈 · 테스트는 그대로(T520 ②는 그대로 선다).
  - ㉯ T521이 세라피나의 여유 최소를 0.30 아래로 내거나 어느 단의 여유 0.5초 이상 공격이 0이면 헛치게 함 끌어내기는 반응 싸움이다 — `r08d_rival_dive`를 페루초 판으로 바꾸고(스친 부위가 둘이 된다), T520 ②의 `PROVOKE_TRIAL_TRIGGERS`에서 `WHIFFED`를 빼며, 5039 · T520 ①에 "상대에 `WHIFFED` 버릇이 없다"를 연속 막힘과 같은 꼴로 더한다(R08f도 헛치게 함 판을 갈음하지 않는다). T490의 세라피나 줄 셋은 같은 꼴로 페루초 판 줄이 된다(T 앞에 스침 손 둘). 보고서와 BACKLOG R08d-2에 적는다.
- **R5 봇의 아는 손이 좁다** — `-Provoke`는 트리거를 밟고 끝내기를 미룰 뿐 사연을 읽지 않는다(세라피나는 `late` 길로 보통 예비 동작에서 물러서고 반응만 막는다 — 5044). 수는 "되는가"의 근거일 뿐 사람의 손맛은 판 R8.
- **R6 시험 줄이 두 쪽** — 1쪽은 모두 시험, 2쪽 넷이 시험이다. 판 R8의 목록 물음(R08c 위험 R6)과 함께 — 이 계획은 연습 화면 코드 0줄.

## 사용자 결정 필요

없음 — 값 · 꼴 · 글 · 띠는 위임(메인이 대신 고름), 손맛은 판 R8(C3 3-5). 이 계획이 끝나면 다음 차례는 **판 R8(사용자가 직접 — 연습 화면의 시험 의뢰 아홉)**이다: 메인은 BACKLOG R08a-1 · 2, R08b-1~3, R08c-1~4, R08d-1 · 2 · 5와 R01 T15를 판으로 묶어 묻는다. 공용에 합치고 스토리 096d2를 다시 여는 것은 결정 2208로 이미 정해졌다.

## 검토 대응(v2)

1회차: tech APPROVE(차단 0), design REVISE(D1). 메인의 고름(위임) — D1의 (가).

- **D1**(물러서기만으로 세라피나 판 100점) — (가): 받아냄을 막힘 · 패리로만 센다, 모든 버릇의 반응에서 같다. 고친 자리: 목표 1, 결정 5035(정의 · `dodged` 키 · 헛침을 빼는 까닭 ①~④ — 브루노 · 굴리엘모 · 세라피나 · 트리거로 가르지 않는 까닭), 5038(`describe` "막거나 받아넘긴 … 피하거나 밀려나면", `explain` ④ "물러서 헛치게 한 반응 n — 세지 않음"), 5040 ④(글로만 — 피한 반응을 안 셈을 말함), 5041(세 판의 설계된 손), 5044(`r08ddivewise`는 이미 반응을 막는 손임을 근거와 함께 적음 · 물러서기만 걸음 `r08ddiveflee`와 그 띠), "시험 의뢰의 글"(둘째 문단 셋 — "피하지 말고" · "달아나면"), 1-1(`dodged`), 2-2 · T490 새 줄(세라피나 해냄 줄의 WHIFF를 BLOCKED로, 물러서기만 줄 하나 더 — 72줄), 2-6 · C2 확인 ②(걸음 여덟), T519 ① · ⑥ · ⑦, playtester P1 · P3, R08d-2, 위험 R5, "넘기는 것"(로렌초는 R08f), "스토리 갈래에 알릴 파일".
- **D1 덧붙임**(R4와 T520 ②의 부딪침) — 위험 R4를 ㉮(브루노 → 페루초, T520 ② 그대로) · ㉯(세라피나가 반응 싸움으로 나오면 페루초로 갈음, T520 ②의 상수 `PROVOKE_TRIAL_TRIGGERS`에서 `WHIFFED`를 빼고 5039 · T520 ①에 `WHIFFED` 금지를 더함)로 가름. T520 ②를 상수로 고침.
- design 비차단(5042 근거) — 5042의 근거를 "트리거는 헛침 한 번이면 되니 긴 예비 동작을 골라 물러설 수 있다"로, "패리 창의 1.5배"를 뺌. T521 ①에 단마다 여유 0.5초 이상 공격의 수 · 가중치 몫 INFO(단언 없음 — C1 확인 ①이 읽음).
- tech 비차단 — "넘기는 것"에 R08f 작업 0이 `duel_hud.gd:280` `label_for`(결정 1446)의 `is TargetPartCondition` 자리를 다시 본다는 줄.
