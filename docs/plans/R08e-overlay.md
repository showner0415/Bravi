# R08e — 바꾸기 ㄱ: 덧조건만 얹음 (금지 넷 · 시간 창 넷)

- 계획 번호: R08e (로드맵 `docs/plans/R08-quest-variety-roadmap.md` v3의 다섯째 덧계획, 판 R8 뒤 첫 계획)
- 버전: v2 (2026-12-11)
  - v1 → v2(1회차 검토 — design APPROVE, tech REVISE T1. 차단 하나라 메인이 고침 — 결정 7110): **T1**(`select-story`는 사연 줄 수가 가장 큰 판을 골라 찍으니 진짜 판의 글이 늘면 정상으로 달라질 수 있다) → (ㄱ)을 고름: T523 ⑦ INFO(여덟 판의 `story_lines`와 `select-story`가 고르는 판)를 더하고, 목표 4 · C2 확인 1의 기대를 "고른 판이 바뀌면 `select-story`도 다르다 — sonnet 판정 뒤 바탕을 다시 잡는다"로 고침. 비차단 둘도 받음: `veteran_2`의 `fail_line`은 판결을 박지 않는 말로(design — `veteran_3`과의 이어짐), 1-2의 `pick_commission` 끝 `_build_pattern_help()`는 `_ready`처럼 `if not _trials.is_empty()`로 감쌈(tech — `commission_select.gd:140~143`).
- 개발 단계: 6단계 뒤 규칙 갈래 · 퀘스트 다양화(CLAUDE.md 9장 "진행 중 ②"). 단계를 넘지 않는다.
- 작업 나무: `C:\godot\bravi-r02b`, 가지 `R08e-overlay`(공용 `stage6-content` dfd2377에서 냄). 모든 경로는 이 폴더 기준.
- 근거
  - 로드맵 5-1~5-5(바꿀 목록 139~146행, 걸리는 것 169~179행, 스토리와 겹침 186행), 결정 2203 · 2206 · 2207 · 2208 · 2211, D8(236행), 작업 목록 R08e 줄(249행), W6(267행) · W5 · W7.
  - 판 R8의 사용자 답(2026-12-11, 물음 원문 `docs/BACKLOG.md` 884~905행) — 아래 "판 R8의 답" 표. 위임 몫은 "메인이 대신 고름".
  - 앞 덧계획의 규칙: 금지 `ForbidCondition`(R08a 5002 — 찌르기는 가운데 `ATTACK`이면 결과와 무관, 물러섬은 `DISTANCE` FAR · `by == "player"`, 키는 `get`), 시간 창 `TimedCondition`(R08c 5023~5029 — 어김 = `end_reason == CONDITION`일 때 끝낸 시각, 데이터 규칙 T517은 `data/commissions` 트리도 본다: `modifiers`에만 · 하나까지 · `bell_sec` 30~120 · 본 조건 첫 피 · 부위 · 무장 해제 · 차례만 · 둘째 문단에 "종" + 빨리 "전에" / 늦게 "뒤에"와 "스치"·"무너뜨" · 사연에 숫자 없음), 정산 한마디는 그 구간의 모든 판에서 참(`commission.gd:39~41`), 유효타만 판의 금지 말(결정 2437).
  - 지금 나무에서 확인한 것(이 계획을 쓸 때 읽음)
    - **바꿀 여덟의 본 조건은 모두 `TargetPartCondition` 유효타만**(`graze_penalty` 0 · `hit_penalty` 30) — `draper_silk` 몸통 · `saffron_hand` 칼 든 손 · `boar_drive` 모자(리본) · `hive_hireling` 다리 · `guild_hat` 모자 · `carnival_2` 칼 든 팔 · `dojo_3` 몸통 · `veteran_2` 다리. 모두 `load_steps=8`, ext id `1_commission` · `2_condition` · `3_target_part` · `4_opponent` · `5_stage` · `6_portrait`. `modifiers` 칸 꼴은 `data/trials/r08a_no_retreat.tres` 28행.
    - **걷기**(`tests/story_walk.gd`): `install_hand`(83~101행)는 `conditions`만 `WalkScore`로 갈아 끼운다. 점수 손의 가짜 기록은 `_fight` 177행 · `_record`(134~142행) — 끝 사유 `TIME_UP`(또는 `PLAYER_DEFEATED`), `ATTACK` 하나(`direction` · `distance` 키 없음), `elapsed` 40. 기록 손(calm · hurt · decline)은 유효타 없이 끝나 본 조건 0이라 `Commission.evaluate`가 덧조건을 보지도 않는다. 그래서 **지금의 덧조건 다섯 갈래는 걷기에서 감점이 0**이다(찌르기 — `direction` 없음, 물러섬 — `DISTANCE` 없음, 맞음 — `STRIKE` 없음, 시간 창 — `CONDITION` 끝이 아님). 걷기 골든은 이 계획에서 **글자까지 같아야** 한다(D8보다 좁은 통과 조건).
    - **날**: 걷기 골든(100일 always)에서 여덟은 날마다 하나 — `boar_drive` 12(1단) · `draper_silk` 19(6) · `guild_hat` 22(7) · `carnival_2` 25(2) · `dojo_3` 27(6) · `saffron_hand` 31(6) · `hive_hireling` 39(8) · `veteran_2` 41(5). 골든 여섯 파일 어디에도 여덟 가운데 둘이 한 날에 서는 줄이 없다(Grep 0 — W6 통과).
    - **봇 걸음은 이미 있다**(`tests/verify.ps1` 190 · 281~292 · 310 · 317 · 340행): `drive`(1단) · `oncesilk`(6) · `oncesaffron`(6) · `oncehat`(7) · `carn2`(2) · `dojo3`(6) · `vet2`(5) · `apiary`(8) — 그날의 단 그대로. 판 길이 바탕(보고서 · 결정의 수): `oncehat` 71.2초, `carn2` 47.3초, `dojo3` 45.5초, `vet2` 79.4초(결정 3737 둘레 · R08c 근거 22행). 덧조건은 코어에 가지 않으니 `stat,` 줄은 그대로고 `score,`가 감점을 셈하며 `modscore,` 줄이 새로 선다(R08a 5008).
    - **R08a-1의 자리**: 연습 화면 `PatternHelp`는 **고른 상대 줄**의 막는 법이다(`commission_select.gd` `_build_pattern_help` 650~667행 → `help_text(opponent, attacks)` 567~647행). 뛰어들기 줄은 614행 `DuelHud.HELP_DIVE`("…멀리까지 물러서면 헛친다…"), 로렌초(03)의 버릇 긴 꼴은 데이터 글 "…— 물러서거나 막아라"(625행이 `habit.description`을 씀). `pick_commission`(423행~)은 카드만 다시 짓고 막는 법은 안 짓는다.
    - **접수 · 결투 화면에는 같은 문제가 서지 않는다**: R08e의 물러섬 금지 두 판의 상대(바르톨로 01 · 멧돼지 09)는 뛰어들기(`dive`)가 없다(뛰어들기는 03 · 04뿐). 결투 화면의 뛰어들기 귀띔은 이미 R08a 5010이 "막아라"로 고쳤다. `DuelHud.help_text`(`HELP_DIVE` · `HELP_LUNGE`의 "물러나")는 도움말 책(`help_book.gd:229`)만 쓰는 일반 참고라 의뢰를 모른다. 카운터(`counter.gd:248`)는 조건 글(`describe`)만 싣는다.
    - **테스트가 걸리는 곳**: `tests/boar_drive_tests.gd` T186 ⑤(둘째 문단 낱말 "가슴께" · "먼저 찌르면" · "막은 뒤" · "깊은 칼" · "주저앉힌 뒤" · "리본", 첫 문단 "흠이 아닙니다" · "깊은 칼자국", 사연 · `partial_line` · 흥정 글의 "칼자국" 앞엔 늘 "깊은 "), T187(봇 판의 `c.evaluate(core.record)` == 100 · == 100 − 30 × 다른 곳 — 278~331행), T228 ④(몰이 판과 깃털 판의 기록 줄이 낱말만 다름 — 551~555행). UI 찍기 `counter-boar-drive`(`ui_shots.gd:1170`)가 진짜 `boar_drive`의 카운터다. T490 `ROW_COUNT` 72 · `KIND_COUNT` 10, 이름 "의뢰 스물여섯".
    - **노트가 인용하는 글**(`docs/story/characters.md` — 복선 · 속의 필요): `boar_drive` "비키지 말고 가슴께를 먼저 찌르면 멈춰 선다더군요"(259행) · "돼지는 멀쩡하고요", `saffron_hand` "반죽할 손이니 깊게는 마십시오"(430행), `hive_hireling` "벌치기가 이 동네에 남으려면 이웃과 등지면 안 됩니다"(308행), `veteran_2` "칼집에 손이 가면 시험은 끝이에요"(458행), `guild_hat` "아저씨가 주워 들고 자리에 앉았어요" · 거절 줄(402행), `carnival_2` "십 년을 내 뒷방에서"(첫 문단). **이 글들은 한 글자도 바꾸지 않는다.**
    - 번호 자리: `docs/DECISIONS.md`의 마지막 R08 결정은 5046, 테스트 `T52[3-9]`는 `tests/`에 0건(문서의 "남는 번호" 언급뿐).

## 목표와 범위

이번 작업으로 확인할 결과:

1. 실제 일정의 판 여덟이 **본 조건은 그대로 두고 덧조건 하나씩**을 얹는다 — 찌르기 금지 `draper_silk` · `saffron_hand`, 물러섬 금지 `boar_drive` · `hive_hireling`, 빨리 `guild_hat` · `carnival_2` · `veteran_2`, 늦게 `dojo_3`. 사연은 둘째 문단만, 정산 한마디는 부분 · 못 해냄만 고친다(판마다 전후는 "판마다 바꾸는 글").
2. 시간 창 넷의 종은 **판마다 그날 단의 봇 판 길이로 고른 값**이고(결정 5054), 봇 `score,` · `modscore,` 줄이 띠 안이거나 한 번 옮긴 뒤의 수를 보고서에 남긴다. 금지 넷은 모르고 치는 봇이 잃는 몫을 바탕으로 잰다.
3. 판 R8의 답을 결정 줄로 닫는다 — R08a-1(연습 화면의 막는 법 칸)은 고치고, 나머지는 그대로 · 위임 · 다른 덧계획(R08g)으로.
4. **목록 밖 의뢰의 채점 · 이벤트 골든 · 걷기 골든(42 · 100 · 500 · `tale_walk_42` · 100의 이야기 둘)이 글자까지 같다.** UI 찍기는 `counter-boar-drive` 한 장만 다르다(T523 ⑦의 INFO에서 `select-story`가 고르는 판이 바뀌었으면 그 장도 — 정상).
5. 덧조건 없는 부위 · 유효타만 파일 56 → 48(보고서에서 다시 셈).

범위 밖: 본 조건 갈음(R08f), 무장 해제 판의 짧은 틈(R08d-5 — R08g), 날 파일 · 이야기 · 장(일정은 그대로), 결투 화면의 새 표시(덧조건 틀 그대로 — 화면 코드는 연습 화면 막는 법 한 함수뿐).

## 판 R8의 답 (2026-12-11) — 이 계획이 결정 줄로 닫는다

| 물음 | 답 | 이 계획에서 |
|---|---|---|
| R08a-1 막는 법 칸과 물러섬 금지 카드 | "헷갈린다" | 고친다(결정 5047, C1). 범위는 연습 화면만 — 접수 · 결투 화면에는 같은 문제가 서지 않는다("근거") |
| R08a-2 금지의 엄격함 | "안 가혹하다 · 읽힌다" | 막힌 · 헛친 찌르기도 셈(5002) · "뒤로 물러서면 -25" 그대로. 패널 오르내림 · 감점 25는 답 없음 → 메인이 대신 고름: 그대로(5048) |
| R08b-1 · 2 · 3 | "괜찮다" · "조금 무겁긴 한데 나쁘진 않다" · "말 안 해도 된다" | 25 · 50 · 30, 글 그대로(5049) |
| R08c-1 늦게의 경고 | "경고 필요 없다" | `stagger_hint_of` 덧계획 안 함(5050) |
| R08d-5 무장 해제의 짧은 틈 | "좀 싱겁다" | 고칠 거리 — 판정 · 조건의 규칙 고침이라 데이터만인 이 계획에 섞지 않고 덧계획 R08g(R08f 뒤 · R07 앞)로(5051) |
| R08c-2 · 3 · 4, R08d-1 · 2, 바꿀 목록, 둘째 묶음 | 위임("알아서 정해 주거나 필요할 때 또 물어봐 달라") | 메인이 대신 고름: 시험 의뢰의 값은 모두 그대로(종 55 · 60초, 30 · 50, N 2 · 25), 시간 줄 그대로, 바꿀 목록 5-2 그대로, 둘째 묶음은 R07의 끝 물음(5052). 진짜 판의 종은 판마다 따로 고른다(5054) |

## 설계 결정 (임시 — 모두 위임 안, "메인이 대신 고름". 번호는 작업 0이 5047~5199 자리를 다시 본다)

| 결정 | 내용 | 까닭 | 되돌리기 |
|---|---|---|---|
| 5047 | **R08a-1 고침 — 연습 화면 막는 법 칸**: `CommissionSelect.help_text(opponent, attacks, no_retreat := false)`. `no_retreat`이 참이면 ① 뛰어들기 줄(614행)을 새 상수 `HELP_DIVE_HOLD := "뛰어드는 찌르기는 막아라 — 고른 의뢰가 물러섬 금지다(막으면 밀착으로 밀고 온다)"`로 ② 버릇 긴 꼴 가운데 `description`에 "물러서"가 든 것은 짧은 꼴("버릇 — <이름>")로 싣는다. `_build_pattern_help`가 고른 의뢰(`_commissions[_picked_commission]`, 목록이 비면 거짓)의 `forbids_retreat()`를 두 갈래(시험 상대 · 남는 검술) 모두에 넘기고, `pick_commission`이 카드를 다시 지은 뒤 `_build_pattern_help()`를 한 번 부른다. `DuelHud` · `OpponentView` · 카운터는 0줄 | 막는 법 칸은 상대 줄의 설명이지만 같은 화면의 카드가 물러섬을 막으면 금지된 답을 권하는 꼴이 된다(판 R8 "헷갈린다"). 줄 수를 늘리지 않으려고 바꿔 넣기만 한다(`HELP_LINES` 한도 — T524 ③). 버릇 글은 데이터라 낱말로 가린다(03 "물러서거나 막아라" · 04 "물러서서 헛치게 하는 걸" 둘 다 짧은 꼴이 되고 다른 상대는 그대로) | 쉬움 — 인자 하나 · 줄 넷 · 상수 하나. 기본값 인자라 지금 부름은 0글자 |
| 5048 | R08a-2: 막힌 · 헛친 찌르기 · 런지도 찌르기로 센다(5002) · 교전의 덧말 "뒤로 물러서면 -25" 그대로(사용자 답). 덧말이 오갈 때 패널이 한 줄 오르내리는 것 · 감점 25도 그대로(답 없음 → 메인이 대신 고름) | 사용자가 "안 가혹하다 · 읽힌다" | — |
| 5049 | R08b-1 · 2 · 3: 차례의 손 · 값 25 · 50 · 30 · 글(조건 글에 수 없음, 어김 글에 부위 이름 없음) 그대로 | 사용자 답 | — |
| 5050 | R08c-1: 늦게의 누르기 전 경고는 넣지 않는다 — R08c 위험 R1의 되돌림 길(`stagger_hint_of`가 덧조건을 보게) 덧계획은 하지 않는다 | 사용자 "경고 필요 없다" | — |
| 5051 | R08d-5(R04-3): 무장 해제 판의 짧은 틈에 손을 쳐도 대가가 없는 것은 고칠 거리. **덧계획 R08g**(R08f 뒤 · R07 앞)가 판정 · 조건 쪽에서 고르고, 이 계획은 결정 줄과 BACKLOG 줄만 | R08e는 데이터만(D8 — 판정 · 뇌 0줄)이라 판정 고침을 섞으면 "목록 밖 채점이 글자까지 같다"를 지킬 수 없고 검토 관점이 둘로 갈린다. R08f도 본 조건 갈음(조합 열쇠 · 부위 표)으로 이미 꽉 찬다 | 쉬움 — 차례만 |
| 5052 | 위임 몫(메인이 대신 고름): 시험 의뢰의 값 그대로 — 빨리 종 55초 · 늦게 60초 · 30 · 50(R08c), 끌어내기 N 2 · 25(R08d), 시간 줄 "종까지 N초" 그대로. 바꿀 목록 5-2 그대로(이 계획 여덟 · R08f 여덟). 둘째 묶음은 R07의 끝 물음으로 | 손맛 물음에 "괜찮다"가 왔고 값을 바꿀 근거(사람 판의 수)가 없다. 시험 판의 종 55초(봇 지킨 몫 17%)는 시험 판의 바닥일 뿐이고, 진짜 판의 종은 5054가 판마다 고른다 | 쉬움 — 값 칸 |
| 5053 | **걷기는 덧조건 없는 점수**(결정 2211의 "비운다"): `tests/story_walk.gd` `install_hand`가 `conditions`를 갈아 끼우는 그 고리에서 `commission.modifiers`를 빈 배열로 둔다(원래 덧조건은 잡아 두지 않는다 — 걷기 손이 점수를 정하고, 부상의 답은 본 조건만 본다). 기록 손은 그대로(본 조건 0이라 덧조건을 안 본다) | 지금 덧조건 다섯 갈래는 걷기의 가짜 기록에서 이미 감점 0이지만("근거"), 그것은 기록의 꼴(키가 없음 · 끝 사유)에 기댄 우연이다. 비우면 앞으로 기록 키를 다르게 읽는 덧조건이 와도 걷기 골든이 안 움직인다. 접기(`WalkScore`가 어김을 정함)는 걷기 대본에 손을 하나 더 들여야 하고 쓸 곳이 없다 | 쉬움 — 세 줄 |
| 5054 | **진짜 판의 종은 그날 단의 봇 판 길이 L(그 판의 봇 걸음 `stat,` 평균)로 고른다.** 빨리: `bell_sec` = L을 5초 단위로 올림 — 봇이 모르고 쳐도 절반쯤 지키는 자리. 늦게: 45 · 60 · 75 가운데 `bell_sec + L ≤ 120`인 가장 큰 값(R08c 5031 ㉠의 길이 규칙). **처음 값**(이 계획을 쓸 때의 L): `guild_hat` 75(L 71.2, 7단) · `carnival_2` 50(L 47.3, 2단) · `veteran_2` 80(L 79.4, 5단) · `dojo_3` 60(L 45.5, 6단). **띠와 한 번 옮기기**(C2 2-7): 빨리 — 지킨 몫(`1 − 감점이 든 판/판 − 0점 판/판`) 40~70%, 밖이면 ±10초 한 번(70% 위 −10, 40% 아래 +10). 늦게 — 어김 몫(감점이 든 판/판) 50% 이상 · `bell_sec + L ≤ 120`, 옮기는 길은 R08c 5031 ㉠ · ㉡ 그대로. 옮겨도 밖이면 그대로 두고 BACKLOG R08e-1 | 판 R8의 위임 · W2 · W6: 시험 판의 55초는 1단 첫 피의 바닥(17%)이라 7단 모자 · 5단 다리 판에 옮기면 거의 못 지키는 판이 된다. 한 번뿐인 판(`guild_hat`)은 다시 오지 않으니(T410) 운의 판이면 안 된다 — 봇 절반이 모르고도 지키는 종이면 아는 사람은 서두르는 손으로 넉넉히 지킨다. 5초 단위로 올리는 것은 글(조건 줄 "종(75초)")이 둥근 수로 서게 | 쉬움 — `.tres` 한 칸. T490 줄은 옮길 수 있는 모든 값에서 그대로 선다("T490 새 줄") |
| 5055 | **`veteran_2`는 늦게가 아니라 빨리**(로드맵 5-2의 "늦게"를 갈음): L 79.4라 늦게의 길이 규칙(`bell_sec + L ≤ 120`)을 45초부터 넘고, L보다 이른 종은 봇이 거의 다 지켜 손이 안 바뀐다. 시간 창 넷은 그대로(빨리 셋 · 늦게 하나). 사연은 "구경꾼이 갈수록 불어나니 브루노가 버티기 전에" 꼴 — 오타비아가 브루노에게 공정한 시험을 주려는 쪽 | 로드맵 5-1의 위임(같은 종류 안의 값 · 꼴)이 덮는 폭이다 — 파일 · 상대 · 본 조건 · 종류(시간 창)는 그대로다. 늦게 판을 하나로 줄이는 대신 원칙 1(판 길이)을 지킨다 | 쉬움 — `kind` 한 칸과 둘째 문단 한 문장. R08f · 스토리가 늦게 판을 더 원하면 2 · 3막 새 판으로 |
| 5056 | **값**: 금지 `penalty_per` 25, 빨리 `miss_penalty` 30, 늦게 50 — 시험 의뢰와 같다(5052) | 판 R8이 시험 판에서 이 값을 "괜찮다"로 받았다 | 쉬움 — 값 칸 |
| 5057 | **금지 판 사연의 말 규칙**(T523 ③ — R08a 시험 판의 글을 진짜 판의 규칙으로 굳힘): 둘째 문단이 금지를 말한다 — 찌르기 금지면 "찌르", 물러섬 금지면 "물러서"가 든다. 사연에 숫자(0~9)를 쓰지 않는다(R08c 5029 ③ · R08d 5040과 같음). 버릇 귀띔은 첫 문단 그대로(T349 ④). 시간 창 판은 T517 ③(5029)이 이미 두 트리를 본다 | 글과 셈이 양쪽으로 같게 — 조건 글("찌르기 금지 · 한 번에 -25")만 말하면 사연이 금지의 까닭을 대지 않는다(R08a 5007의 뜻) | 쉬움 — 낱말 표 하나 |
| 5058 | **정산 한마디**: 부분(`partial_line`)은 "다른 데를 벤 것 또는 덧조건 어김" 둘을 함께 덮는 말로, 못 해냄(`fail_line`)은 과녁이 맞았어도 감점이 다 깎은 판까지 덮는 말(과녁을 말하지 않음)로 고친다(`commission.gd:39~41` "그 구간의 모든 판에서 참"). 해냄 · 거절 줄과 흥정 줄은 그대로(덧조건 어김 하나면 75 · 70 · 50이라 해냄 구간에 들지 않는다). 노트가 인용하는 글("근거")은 사연 · 한마디 모두 한 글자도 바꾸지 않는다 | 지금 부분 줄은 "다른 데도 베었다"만 말해 감점만 든 판에서 거짓이 되고, 못 해냄 줄은 "멀쩡하다"라 과녁 + 감점 넷(0점)에서 거짓이 된다 | 쉬움 — 글 |
| 5059 | **커밋 차례와 겹침**: C1(걷기 · 연습 화면 · 테스트 틀, 데이터 0) → C2(여섯 판 — 06 · 07 밖) → C3(06 · 07의 `draper_silk` · `saffron_hand` — 로드맵 5-5대로 마지막 데이터 커밋) → C4(문서). 작업 0 ②의 겹침 갈림이 바꾸는 것은 C3의 판과 예비 맞바꿈뿐 | 096d2 · 095가 06 · 07과 멧돼지의 판을 고친 가지가 공용에 아직 안 들었다. 사연의 두 문단은 `.tres`에서 다른 줄이라 첫 문단(귀띔)만 고친 가지와는 줄 단위로 겹치지 않는다 | 쉬움 — 커밋 단위로 되돌림 |
| 5060 | **테스트만 고치는 것**(T187): `boar_drive_tests.gd` T187은 본 조건만 본다 — `_drive()` 대신 덧조건을 비운 얕은 사본(`_drive_main()`)의 `evaluate`(로드한 자원은 안 고침, ⑥의 지문은 원본으로). T228이 덧조건 때문에 깨지면(④의 기록 줄에 어김 글이 섬) 같은 사본으로 몰이 판을 짓는다. T186 ⑤의 낱말은 그대로 지나게 글을 썼다. T490 줄 +16(`ROW_COUNT` 72 → 84 → 88, `KIND_COUNT` 10 그대로) | T187 · T228은 리본 대 몸통 · 낱말 덮어쓰기를 보는 테스트라 덧조건 감점은 그 뜻 밖이다. 봇이 멀리로 물러서는지는 씨앗에 달려 테스트가 흔들릴 수 있다 | 쉬움 |

### 메인이 대신 고름 (위 표의 모든 줄)

로드맵 210행 · 5-1의 위임과 판 R8의 위임 답 그대로다. 사용자에게 물을 것은 없다. 5055(`veteran_2`를 빨리로)는 위임 폭 안이지만 로드맵 표의 글을 바꾸므로 보고서 4번에 한 줄로 알린다.

## 판마다 바꾸는 글 (5055 · 5057 · 5058 — 구현자는 이 글을 그대로 쓴다)

**공통**(`.tres` 꼴 — `data/trials/r08a_no_retreat.tres` 6 · 14~17 · 28행을 본뜸):
- ext 한 줄을 `6_portrait` 뒤에 더한다 — 금지 판 `[ext_resource type="Script" path="res://scripts/commission/forbid_condition.gd" id="7_forbid"]`, 시간 창 판 `[ext_resource type="Script" path="res://scripts/commission/timed_condition.gd" id="7_timed"]`. 기존 id는 고치지 않는다.
- 기존 `[sub_resource …]` 블록 뒤에 `[sub_resource type="Resource" id="modifier_x"]` + `script = ExtResource("7_forbid")`(또는 `"7_timed"`) + 아래 표의 칸. `conditions = …` 줄 바로 뒤에 `modifiers = Array[ExtResource("2_condition")]([SubResource("modifier_x")])`. `load_steps=8` → `10`.
- **첫 문단 · 해냄 · 거절 · 흥정 · 플래그 · 값 · 무대 · 자세 칸은 한 글자도 바꾸지 않는다.** 사연은 둘째 문단 줄(`.tres`의 둘째 줄)만 갈아 끼운다.
- 글자 수는 셈이 아니라 테스트(T117 · 사연 280자 · `SETTLE_MAX` 56)가 본다. 넘으면 그 판의 "넘으면" 칸대로만 줄인다.

| 판 | 덧조건 칸 | 이 계획을 쓸 때 어림한 사연 길이 |
|---|---|---|
| `variants/draper_silk` | `7_forbid` · `kind = 0`(THRUST) · `penalty_per = 25` | 191 → 약 225 |
| `variants/saffron_hand` | `7_forbid` · `kind = 0` · `penalty_per = 25` | 196 → 약 227 |
| `variants/boar_drive` | `7_forbid` · `kind = 1`(RETREAT) · `penalty_per = 25` | 265 → 약 274 |
| `variants/hive_hireling` | `7_forbid` · `kind = 1` · `penalty_per = 25` | 219 → 약 267 |
| `variants/guild_hat` | `7_timed` · `kind = 0`(BEFORE) · `bell_sec = 75` · `miss_penalty = 30` | 192 → 약 217 |
| `chains/carnival_2` | `7_timed` · `kind = 0` · `bell_sec = 50` · `miss_penalty = 30` | 210 → 약 251 |
| `chains/dojo_3` | `7_timed` · `kind = 1`(AFTER) · `bell_sec = 60` · `miss_penalty = 50` | 205 → 약 267 |
| `chains/veteran_2` | `7_timed` · `kind = 0` · `bell_sec = 80` · `miss_penalty = 30` | 224 → 약 260 |

### `draper_silk` — 포목상 에밀리오 × 베아트리체, 찌르기 금지 (C3)
- 둘째 문단 전: 내 비단으로 지은 그 앞섶에 한 줄이면 족하오. 값을 치르기 전에는 새 옷을 못 짓겠지. 다른 데를 베면 값을 깎겠소.
- 둘째 문단 후: 내 비단으로 지은 그 앞섶에 한 줄이면 족하오. **다만 찌르지는 마시오. 비단에 난 구멍은 기워도 티가 나오.** 값을 치르기 전에는 새 옷을 못 짓겠지. 다른 데를 베면 값을 깎겠소.
- `partial_line` 전 "앞섶에 긋긴 했는데 딴 데도 베었다지. 그만큼 깎겠소." → 후 "앞섶에 긋긴 했는데 칼끝을 썼거나 딴 데를 베었다지. 그만큼 깎겠소."
- `fail_line` 전 "앞섶이 멀쩡하더군. 값은 못 받았으니 나도 못 드리오." → 후 "부탁한 대로는 안 됐다더군. 값은 못 받았으니 나도 못 드리오."
- 손이 바뀌는 곳: 과녁이 몸통이라 지금은 가운데 중단 찌르기가 가장 곧은 길이다 — 금지면 반대쪽 중단 베기(duel.md 30행)로만 몸통에 닿는다. `success_flags draper_silk_kept`는 그대로(해낼 확률만 준다 → `draper_apron` S1 kept / failed — 로드맵 5-4).

### `saffron_hand` — 향신료 상인 실비오 × 굴리엘모, 찌르기 금지 (C3)
- 둘째 문단 전: 사프란을 움켜쥔 그 손이 칼도 쥡니다. 그 손등에 한 줄이면 됩니다. 반죽할 손이니 깊게는 마십시오. 다른 데를 베면 저까지 시장에서 쫓겨납니다.
- 둘째 문단 후: 사프란을 움켜쥔 그 손이 칼도 쥡니다. 그 손등에 한 줄이면 됩니다. 반죽할 손이니 깊게는 마십시오. **찌르지도 마십시오. 빗나간 칼끝도 그 손을 꿰뚫습니다.** 다른 데를 베면 저까지 시장에서 쫓겨납니다.
- `partial_line` 전 "손에 긋긴 했는데 딴 데도 베었다더군요. 그만큼 덜겠습니다." → 후 "손에 긋긴 했는데 칼끝을 썼거나 딴 데를 베었다더군요. 그만큼 덜겠습니다."
- `fail_line` 전 "손이 멀쩡하더군요. 사프란은 돌아오지 않았습니다." → 후 "부탁한 대로는 안 됐다더군요. 사프란은 돌아오지 않았습니다."
- "빗나간 칼끝도"가 막힌 · 헛친 찌르기까지 세는 셈(5002)의 까닭을 댄다. 과녁(칼 쪽 상단 베기)은 원래 찌르기가 아니니, 바뀌는 손은 자세를 깎는 찌르기를 버리는 것이다.

### `boar_drive` — 길드장의 아들 마테오 × 멧돼지, 물러섬 금지 (C2)
- 둘째 문단 전: 앞발을 들고 콧김을 뿜으면 달려듭니다. 비키지 말고 가슴께를 먼저 찌르면 멈춰 선다더군요. 엄니를 옆으로 휘두를 땐 먼저 찌르지 말고, 막은 뒤에 치세요. 깊은 칼은 주저앉힌 뒤에, 리본에만 넣으세요.
- 둘째 문단 후: 앞발을 들고 콧김을 뿜으면 달려듭니다. 비키지 말고 가슴께를 먼저 찌르면 멈춰 선다더군요. **멀리 물러서도 깎여요.** 엄니를 휘두를 땐 먼저 찌르지 말고, 막은 뒤에 치세요. 깊은 칼은 주저앉힌 뒤에, 리본에만 넣으세요.
- 넘으면(280자): 첫 문장의 "앞발을 들고 "(7자)를 뺀다. 인용 문장 "비키지 말고 가슴께를 먼저 찌르면 멈춰 선다더군요"와 T186 ⑤의 낱말은 건드리지 않는다. "옆으로 "를 뺀 것은 글자 수 때문이다(엄니 좌우는 예비 동작이 보인다).
- `partial_line` 전 "리본은 끊겼는데 돼지 옆구리에 깊은 칼자국이 났다면서요? 길드가 값을 깎았습니다." → 후 "리본은 끊겼는데 깊은 칼자국이 났거나 멀리 물러섰다면서요? 길드가 값을 깎았습니다."("칼자국" 앞 "깊은 " — T186 ⑤)
- `fail_line` 전 "리본이 아직 그 정수리에 있잖아요. 올해는 몰이꾼이 없답니다. 값은 못 드려요." → 후 "올해는 몰이꾼이 없답니다. 길드가 몰이를 인정하지 않았어요. 값은 못 드려요."
- "멀리 물러서도"의 "도"는 첫 문단 "길드가 값을 깎아요"(깊은 칼자국)에 잇는다. 밀착 → 교전이 괜찮다는 말은 자리가 없어 넣지 않았다(덧말 "뒤로 물러서면 -25"가 교전에서만 서니 밀착에서는 경고가 없다 — R08a 5003).

### `hive_hireling` — 양봉가 체칠리아 × 바르톨로, 물러섬 금지 (C2)
- 둘째 문단 전: 벌치기가 이 동네에 남으려면 이웃과 등지면 안 됩니다. 이기면 벌통은 그 자리에 두고, 포도밭 쪽으로 덮개를 하나 더 치겠습니다. 다리에 한 줄만 부탁합니다.
- 둘째 문단 후: 벌치기가 이 동네에 남으려면 이웃과 등지면 안 됩니다. **칼을 맞대서도 멀리 물러서지는 말아 주세요. 붙었다가 한 칸 떨어지는 건 괜찮습니다.** 이기면 벌통은 그 자리에 두고, 포도밭 쪽으로 덮개를 하나 더 치겠습니다. 다리에 한 줄만 부탁합니다.
- `partial_line` 전 "줄은 났는데 다른 데도 베였답니다. 포도밭 주인이 더 성이 났습니다. 덜겠습니다." → 후 "줄은 났는데 다른 데도 베였거나 멀리 물러섰답니다. 포도밭 주인 말이 많습니다. 덜겠습니다."
- `fail_line` 전 "다리는 멀쩡하답니다. 벌통 절반을 포도밭에서 멀리 옮깁니다. 드릴 게 없습니다." → 후 "부탁대로 되지 않았답니다. 벌통 절반을 포도밭에서 멀리 옮깁니다. 드릴 게 없습니다."
- 바르톨로는 방심(런지)이 있는 상대다 — 물러섬 금지면 멀리로 물러나 런지를 노리는 길이 닫힌다(그것이 바뀌는 손).

### `guild_hat` — 길드장의 아들 마테오 × 브루노, 빨리 · 종 75초 (C2)
- 둘째 문단 전: 그 군모만 떨어뜨려 주세요. 군모 말고 다른 데를 베면 길드가 퇴역병을 벤 꼴이 돼요. 연회 전에 끝내 주시면 덤을 얹을게요.
- 둘째 문단 후: 그 군모만 떨어뜨려 주세요. 군모 말고 다른 데를 베면 길드가 퇴역병을 벤 꼴이 돼요. **연회를 알리는 종이 울리기 전에 끝내 주세요. 종이 울린 뒤에 끝나면 덜어 낼게요.**
- `partial_line` 전 "군모는 떨어졌는데 다른 데도 베셨대요. 그만큼은 덜어 낼게요." → 후 "군모는 떨어졌는데 다른 데도 베셨거나 종이 먼저 울렸대요. 그만큼 덜어 낼게요."
- `fail_line` 전 "군모가 그대로래요. 연회가 어색하게 끝났어요." → 후 "연회가 어색하게 끝났어요. 길드 체면이 말이 아니래요."
- 지금 글의 "덤을 얹을게요"는 감점 셈(덤이 아니라 깎임)과 어긋나 바꾼다.

### `carnival_2` — 가면 공방 주인 피포 × 로산나, 빨리 · 종 50초 (C2)
- 둘째 문단 전: 사육제 법에는 칼 든 팔에 줄이 선 쪽이 길을 내준다고 되어 있네. 그 팔에 한 줄만 긋게. 다른 데를 베면 행렬이 판을 싸움으로 보네.
- 둘째 문단 후: (앞 세 문장 그대로) **행렬은 성당 종이 울리면 그 골목에 닿네. 종이 울리기 전에 끝내 주게.**
- `partial_line` 전 "팔에 줄은 섰는데 다른 데도 베었다더군. 그만큼은 덜겠네." → 후 "팔에 줄은 섰는데 다른 데도 베었거나 행렬이 먼저 닿았다더군. 덜겠네."
- `fail_line` 전 "그 아이 팔은 멀쩡하네. 행렬이 막혀 섰으니 값은 없네." → 후 "행렬이 그 골목에서 막혀 섰네. 값은 없네."
- 첫 문단의 "조합 행렬이 지나는 골목을 막고"가 종의 까닭이 된다(W7 — `carnival_1` · `carnival_3`의 글과 어긋나지 않음, design 검토가 셋을 함께 읽는다).

### `dojo_3` — 대금업자 비토리오 × 아고스티노, 늦게 · 종 60초 (C2)
- 둘째 문단 전: 상대는 당신이오. 몸통에 한 줄로만 깔끔히 끝내시오. 다른 데를 베면 늙은이 체면이 상하고 판이 식소.
- 둘째 문단 후: 상대는 당신이오. **몸통에 한 줄로만 끝내되, 정오 종이 울린 뒤에 끝내시오. 구경 값은 시합이 길어야 나오오. 그 전에는 스치고 무너뜨려도 좋으나 끝내지는 마시오.** 다른 데를 베면 늙은이 체면이 상하고 판이 식소.
- 넘으면(280자): "정오 "(3자)를 뺀다.
- `partial_line` 전 "몸통은 맞혔으나 다른 데도 건드렸소. 체면 값을 덜겠소." → 후 "몸통은 맞혔으나 다른 데도 베었거나 판이 너무 일찍 끝났소. 덜겠소."(유효타만 판이라 "건드렸"을 "베었"으로 — 결정 2437)
- `fail_line` 전 "몸통에 한 줄이 아니었소. 구경 값이 안 나와 값은 못 드리오." → 후 "구경 값이 안 나왔소. 값은 못 드리오."
- 5029 ②("스치" · "무너뜨")와 ①("종" · "뒤에")이 한 문장씩. 첫 문단의 "구경 값으로 빚을 갚기로"가 늦게의 까닭이 된다.

### `veteran_2` — 야경대장 오타비아 × 로산나, 빨리 · 종 80초 (C2 — 5055)
- 둘째 문단 전: 야경대는 시민에게 먼저 칼을 들 수 없어요. 그래서 대리인을 사요. 다리에 한 줄을 그어 계단에서 내려오게 해 주세요. 그동안 브루노는 구경꾼 줄을 지켜요. 칼집에 손이 가면 시험은 끝이에요.
- 둘째 문단 후: (다섯 문장 그대로) **구경꾼은 갈수록 불어나니, 저녁 종이 울리기 전에 끝내 주세요.**
- `partial_line` 전 "다리는 그었는데 다른 데도 베었대요. 그만큼 깎을게요." → 후 "다리는 그었는데 다른 데도 베었거나 종이 먼저 울렸대요. 깎을게요."
- `fail_line` 전 "다리는 멀쩡해요. 계단의 구경판도 그대로고요. 값은 못 드려요." → 후 "구경판이 엉망이 됐대요. 브루노 시험은 다음으로 미뤄졌어요. 값은 못 드려요."(v2 — 다음 판 `veteran_3`에서 브루노가 입대 문서를 그대로 이어 가니 "시의회가 인정하지 않는다"는 판결을 박지 않는다. `SETTLE_MAX`를 넘으면 "구경판이 엉망이 됐대요. "를 뺀다)

## 작업 0 (구현 전 — 메인)

1. 번호 자리: `docs/DECISIONS.md`에서 `^- 50(4[7-9]|[5-9]\d)\.`가 0건, `tests/`에서 `T52[3-9]`가 0건인지 Grep(이 계획을 쓸 때 둘 다 0).
2. 공용 `stage6-content`에 dfd2377 뒤 새 커밋이 있으면 바꿀 여덟 · `tests/story_walk.gd` · `score_script_tests.gd` · `boar_drive_tests.gd` · `practice_screen_tests.gd` · `scripts/commission/commission_select.gd` · `tests/run_tests.gd` · `tests/impact.psd1` 겹침만 본다.
3. **스토리 가지 겹침**(5059 · 로드맵 5-5): `git -C C:\godot\bravi-r02b branch --list "story-*"`로 가지를 보고, `story-088`과 `story-095b` 가운데 있는 것마다
   `git -C C:\godot\bravi-r02b diff --stat stage6-content...<가지> -- data/commissions/variants/draper_silk.tres data/commissions/variants/saffron_hand.tres data/commissions/variants/draper_apron.tres data/commissions/variants/draper_apron_s1_kept.tres data/commissions/variants/draper_apron_s1_failed.tres data/commissions/variants/boar_drive.tres data/commissions/variants/hive_hireling.tres data/commissions/variants/guild_hat.tres data/commissions/chains/carnival_2.tres data/commissions/chains/dojo_3.tres data/commissions/chains/veteran_2.tres tests/boar_drive_tests.gd tests/story_walk.gd tests/score_script_tests.gd tests/practice_screen_tests.gd scripts/commission/commission_select.gd data/opponents/opponent_01.tres data/opponents/opponent_02.tres data/opponents/opponent_05.tres data/opponents/opponent_06.tres data/opponents/opponent_07.tres data/opponents/opponent_09.tres data/opponents/opponent_11.tres`
   (점 셋 — 가지가 갈라진 뒤 가지 쪽에서 바뀐 것만). 판 파일이 나오면 그 파일만 `git diff stage6-content...<가지> -- <파일>`로 바뀐 줄을 본다. 갈림:
   - (가) 여덟 판 파일 0줄 → 계획 그대로.
   - (나) 판 파일이 바뀌었으나 바뀐 줄이 첫 문단 · 플래그 · 값 · 사본 칸뿐(둘째 문단 줄 · `partial_line` · `fail_line`을 안 건드림) → 그 판을 C3로 옮기고(06 · 07은 이미 C3) 계획 그대로 쓴다. 합칠 때 `load_steps` · ext 줄이 겹친다고 "스토리 갈래에 알릴 파일"에 적는다. 095가 `boar_drive`에 해냄 플래그와 T186 ④ 단언을 더했다면 이 갈래다(우리는 플래그 칸 · T186을 안 고친다).
   - (다) 둘째 문단 줄이나 부분 · 못 해냄 줄을 고쳤으면 → 그 판을 이 계획에서 빼고, 같은 종류 예비(금지: `chains/appeal_2` 12 물러섬 · `spice_armband` 08 — 스침도라 쏠림 수는 그대로 / 시간 창: `chains/wedding_3` — 매듭 판이라 비용이 커서 빼는 쪽이 먼저)와 바꾸거나 7판으로 간다(5-1 수 14~18 안 — 메인이 대신 고름). 예비를 쓰면 메인이 "판마다 바꾸는 글"에 그 판의 절을 더하고 design 검토 1회.
   - (라) 상대 파일만 바뀐 가지 → 계획 그대로. 그 상대의 시간 창 판 종(5054)은 공용 기준이라고 BACKLOG R08e-2에 "가지가 공용에 든 뒤 그 걸음을 다시 잰다" 한 줄.
4. 새 이름이 나무에 없는지 Grep: `overlay_tests` · `HELP_DIVE_HOLD` · `R08E_FILES` · `_drive_main` · `id="modifier_x"`(`data/commissions` 안). 이 계획을 쓸 때 문서 밖 0.
5. 5047의 범위 다시 보기: `data/opponents`에서 `^dive = true`가 03 · 04뿐인지, `DuelHud.help_text(`를 부르는 곳이 `help_book.gd`뿐인지 Grep. 달라졌으면 메인이 범위(접수 · 결투 화면)를 다시 정하고 보고.
6. `docs/story/characters.md`에서 바꿀 여덟의 줄이 그 판의 조건(어느 부위 · 무엇을 하지 말 것)을 말하는 곳을 Grep으로 본다 — 이 계획을 쓸 때 0(인용은 모두 그대로 남는 글). 있으면 C4 4-7이 그 구절만 고친다.
7. UI 바탕을 다시 잡는 길은 R08c 작업 0 ⑤와 같다(새 `sonnet` 하위 에이전트의 판정 줄 → 바탕 다시 잡기).

## 작업 목록

새 테스트 파일은 `tests/overlay_tests.gd` 하나(T523 · T525). T524는 `tests/practice_screen_tests.gd`에 더한다.

구현자 지시문에 옮길 것(C1 · C2 · C3 공통): Edit로만 고치고 다시 읽지 않는다, 로드한 자원을 고치지 않는다(테스트는 `.duplicate()`나 `.new()`의 메모리 객체), 새 이름은 작업 0 ④로 Grep했다, `.tres`의 사연은 이 계획의 글을 글자 그대로(첫 문단 줄은 건드리지 않음), 빼기는 '-'(U+002D), 주석은 "왜"만 한 줄, `duel_hud.gd` · `opponent_view.gd`는 이 계획에서 0줄. `commission_select.gd`는 30KB 아래지만 아래 줄 번호 둘레만 읽는다.

### C1 — 걷기 · 연습 화면 막는 법 · 테스트 틀 (데이터 0)

| # | 대상 | 할 일 | 완료 확인 |
|---|---|---|---|
| 1-1 | `tests/story_walk.gd` `install_hand`(83~101행) | 5053: 98~99행 `commission.conditions = current` 바로 뒤에 `var none: Array[CommissionCondition] = []`와 `commission.modifiers = none`, 그 위 주석 한 줄 "걷기는 덧조건 없는 점수다 — 손이 점수를 정한다(결정 2211 · R08e 5053)". 81행 머리 주석의 "조건을 WalkScore 하나로 바꾸고"를 "조건을 WalkScore 하나로 바꾸고 덧조건을 비우고"로 | 걷기 골든 SAME(C1 확인 ①) |
| 1-2 | `scripts/commission/commission_select.gd` | 5047: 상수 `HELP_DIVE_HOLD`(다른 상수 곁). `help_text`(567행)에 셋째 인자 `no_retreat := false`. 614행을 `lines.append(HELP_DIVE_HOLD if no_retreat else DuelHud.HELP_DIVE.trim_prefix(" · "))`로. 버릇 고리(621~625행)에서 `no_retreat`이고 `habit.description.contains("물러서")`면 `habit_long`에 짧은 꼴(`habit_short`의 마지막)을 넣는다. `_build_pattern_help`(650행)가 `var no_retreat := not _commissions.is_empty() and _picked_commission < _commissions.size() and _commissions[_picked_commission].forbids_retreat()`를 654 · 657행의 두 부름에 넘긴다. `pick_commission`(423행~)이 카드를 다시 지은 줄 뒤에 `if not _trials.is_empty(): _build_pattern_help()`(v2 — `_ready` 140~143행과 같은 지킴: 상대 0명 화면에서 `_trials[0]`이 터지지 않게). 그 밖 0줄 | T524 · T117 OK, UI `select*` 바탕과 같음 |
| 1-3 | `tests/practice_screen_tests.gd` | T524(아래 "테스트") — 파일의 테스트 표에 한 줄 | T524 |
| 1-4 | 새 `tests/overlay_tests.gd`, `tests/run_tests.gd`, `tests/impact.psd1` | T523(`R08E_FILES`는 빈 표 — C2 · C3가 채움) · T525. `run_tests.gd` `TEST_FILES`의 `provoke_tests.gd`(99행) 다음 줄, `impact.psd1` `TestChunks.D`(84행) 끝. `impact.psd1`의 규칙 `commissions`(35행) `Tests`에 `'overlay_tests', 'score_script_tests', 'timed_tests'`, 규칙 `golden-walk`(40행) `Tests`에 `'overlay_tests'` | check.ps1의 표 검사 OK |

### C2 — 여섯 판 (06 · 07 밖) · 대본 줄 · 봇

| # | 대상 | 할 일 | 완료 확인 |
|---|---|---|---|
| 2-1 | `data/commissions/variants/boar_drive.tres` · `hive_hireling.tres` · `guild_hat.tres`, `data/commissions/chains/carnival_2.tres` · `dojo_3.tres` · `veteran_2.tres` | "판마다 바꾸는 글"의 공통 꼴 + 그 판의 절 | T523 · T517 · T117 · T186 · T490 |
| 2-2 | `tests/score_script_tests.gd` | "T490 새 줄"의 C2 열둘(셋째 열 C2), `ROW_COUNT` 72 → 84, 24행 이름 "의뢰 스물여섯" → "의뢰 서른둘"(나머지 글 그대로), 줄 묶음 머리 주석 한 줄(196 · 225행 꼴 — "R08e의 진짜 판(결정 5054 · 5056): 본 조건은 유효타만 부위 그대로, 금지 -25 · 빨리 -30 · 늦게 -50"). `KIND_COUNT` 10 그대로 | T490 |
| 2-3 | `tests/overlay_tests.gd` | `R08E_FILES`에 여섯 줄(아래 T523 ①의 꼴) | T523 |
| 2-4 | `tests/boar_drive_tests.gd` | 5060: `_drive_main() -> Commission`(= `_drive().duplicate()`의 `modifiers`에 빈 타입 배열을 **대입** — 얕은 사본은 원본과 같은 배열을 쥐니 `.clear()`는 원본을 비운다)을 두고 T187의 `_check_ribbon` · `_check_chest` · `_check_grazes`(278 · 297 · 322행)의 `c.evaluate(core.record)`를 `main.evaluate(core.record)`로(`main`은 t187_duels가 한 번 지어 넘김 — 판을 도는 `c`와 ⑥의 지문은 원본 그대로). T228이 깨지면(④ 기록 줄에 어김 글) 몰이 판을 `_drive_main()`으로 짓는 한 줄을 더하고 보고. T186은 0줄 | T186 · T187 · T227 · T228 OK |
| 2-5 | (메인) 봇 | `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn r08e -Bots drive,apiary,oncehat,carn2,dojo3,vet2 -Budget 450`. 여섯 모두 `stat,` · `score,` · `modscore,` 줄. `stat,`은 바탕(덧조건이 코어에 안 가니 L은 옛 수와 같은 꼴)이다 | 보고서에 여섯의 줄 |
| 2-6 | (메인) 종 견줌 | 5054의 띠와 견준다: `oncehat` · `carn2` · `vet2`의 지킨 몫, `dojo3`의 어김 몫과 `60 + L`. 새 L의 5초 올림이 처음 값과 10초 넘게 다르면 그것도 띠 밖으로 친다 | 보고서에 판마다 L · 몫 · 판단 한 줄 |
| 2-7 | (메인) 종 옮기기 | 띠 밖인 판만 그 `.tres`의 `bell_sec` 한 칸을 5054대로 한 번 옮기고, 그 판의 걸음만 다시(`-Bots <그 걸음>`). 사연 · T490 줄은 그대로(사연에 숫자 없음 · 줄의 시각은 옮길 수 있는 모든 값에서 선다). 옮겨도 밖이면 그대로 두고 BACKLOG R08e-1 | 보고서에 옮기기 전후 |

`scripts/` · `scenes/`는 C2에서 0줄이다. 고쳐야 할 것처럼 보이면 고치지 말고 보고한다. 목록 밖 의뢰가 덧조건 때문에 깨지는 테스트가 있으면(본 조건만 보는 테스트) 그 테스트가 덧조건을 비운 사본을 쓰게 하고 보고한다 — 데이터를 되돌리지 않는다.

### C3 — 06 · 07의 두 판 (마지막 데이터 커밋)

| # | 대상 | 할 일 | 완료 확인 |
|---|---|---|---|
| 3-1 | `data/commissions/variants/draper_silk.tres` · `saffron_hand.tres` | "판마다 바꾸는 글" — 작업 0 ③이 (나)로 옮긴 판이 있으면 그것도 여기 | T523 · T117 · T349 |
| 3-2 | `tests/score_script_tests.gd` | C3 넷, `ROW_COUNT` 84 → 88, 이름 "의뢰 서른둘" → "의뢰 서른넷" | T490 |
| 3-3 | `tests/overlay_tests.gd` | `R08E_FILES` 여덟 | T523 |
| 3-4 | (메인) 봇 | `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn r08e -Bots oncesilk,oncesaffron -Budget 450` | 보고서에 두 줄 |

### C4 — 문서 (메인)

| # | 대상 | 할 일 |
|---|---|---|
| 4-1 | `docs/DECISIONS.md` | 5047~5060 한 줄씩("내용" 칸을 줄여서, "메인이 대신 고름"), 2-7에서 종을 옮겼으면 5054 줄에 옮긴 값 |
| 4-2 | `docs/rules/commissions.md` 덧조건 단락 | 진짜 판 여덟(이름 · 종류 · 값 · 종), 진짜 판의 종을 고르는 법(5054), 금지 판 사연 말 규칙(5057), 정산 한마디의 덮는 말(5058), 걷기는 덧조건을 비운다(5053), 연습 화면 막는 법이 물러섬 금지 의뢰를 따른다(5047) |
| 4-3 | `CLAUDE.md` 9장 진행 중 ② | "판 R8 닫음 · R08e 끝 · 다음은 R08f"와 차례 "→ R08e · f → R08g → R07". 4장은 그대로 |
| 4-4 | `docs/plans/R08-quest-variety-roadmap.md` | v4: 작업 목록에 R08g 줄(R08d-5 — 판정 · 조건 고침, R08f 뒤 · R07 앞, 5051), 5-2 표 `veteran_2`의 "늦게" → "빨리(R08e 5055)", 판 R8 줄 "닫음(2026-12-11)" |
| 4-5 | `docs/reports/R08e-overlay.md`, `docs/PROGRESS.md` 끝, `docs/HANDOFF.md`(규칙 갈래 문단 — 다음은 R08f, 앞 문단은 `HANDOFF_HISTORY.md` 머리로), `docs/HANDOFF_BOARDS.md`(판 R8 닫음) | 보고서에 봇 여덟의 `stat,` · `score,` · `modscore,` 줄과 종의 판단(2-6 · 2-7), 덧조건 없는 부위 · 유효타만 파일 56 → 48의 다시 셈, 작업 0 ③의 갈림, "스토리 갈래에 알릴 파일" |
| 4-6 | `docs/BACKLOG.md` | R08a-1 닫음(5047 고침), R08a-2 · R08b-1~3 · R08c-1~4 · R08d-1 · 2 닫음(5048~5052), R08d-5 → R08g(5051). 새 줄은 생긴 것만: R08e-1(띠 밖 종), R08e-2(가지의 상대가 바뀜), R08e-3 **[재기]** 금지를 지키는 봇이 없다(금지 넷의 수는 모르고 치는 바닥) |
| 4-7 | `docs/story/characters.md` | 작업 0 ⑥이 0이면 0줄 |

## 테스트 (T523~T525, 남는 번호 T526~T529는 R08f 몫)

**T523 진짜 판의 덧조건 데이터**(`overlay_tests.gd`, 5054 · 5056 · 5057 · 5058). `R08E_FILES`: 파일 이름 → `{"part": DT.Part.…, "mod": "forbid"|"timed", "kind": int}` — `draper_silk` 몸통 · forbid · THRUST, `saffron_hand` 칼 든 손 · forbid · THRUST, `boar_drive` 모자 · forbid · RETREAT, `hive_hireling` 다리 · forbid · RETREAT, `guild_hat` 모자 · timed · BEFORE, `carnival_2` 칼 든 팔 · timed · BEFORE, `dojo_3` 몸통 · timed · AFTER, `veteran_2` 다리 · timed · BEFORE. `PRESERVED`: 파일 이름 → 노트가 인용하는 글 목록("근거" — `boar_drive` "비키지 말고 가슴께를 먼저 찌르면 멈춰 선다더군요" · "돼지는 멀쩡하고요", `saffron_hand` "반죽할 손이니 깊게는 마십시오", `hive_hireling` "벌치기가 이 동네에 남으려면 이웃과 등지면 안 됩니다", `veteran_2` "칼집에 손이 가면 시험은 끝이에요", `guild_hat` "아저씨가 주워 들고 자리에 앉았어요", `carnival_2` "십 년을 내 뒷방에서").
- ① `CommissionLibrary.load_tree("res://data/commissions")`에서 `modifiers`가 빈 것이 아닌 판의 파일 이름 집합 == `R08E_FILES`의 열쇠 집합(C1 빈 표 · C2 여섯 · C3 여덟).
- ② 표의 판마다: 본 조건 하나 · `TargetPartCondition` · `graze_penalty` 0 · `hit_penalty` 30 · `target_part` == 표의 부위(본 조건 그대로). 덧조건 하나 · 표의 클래스 · `kind`. 값: `ForbidCondition.penalty_per` 25, `TimedCondition.miss_penalty` BEFORE 30 · AFTER 50, `bell_sec` 30~120(정확한 초는 5054가 옮기니 보지 않는다).
- ③ 금지 판: 둘째 문단(`dialogue.split("\n")[1]`)에 THRUST면 "찌르", RETREAT면 "물러서". 표의 모든 판: 사연에 '0'~'9' 없음.
- ④ 표의 판마다 `SelectScript.condition_lines(c) <= SelectScript.COND_LINES`(연습 카드 — W5).
- ⑤ INFO: 결투 화면 조건 글(310px · 16pt — `duel_hud.gd:556`)의 줄 수를 `commission_select.gd`의 `text_lines`(798행 둘레의 정의를 Grep해 인자 꼴을 맞춤)로 재서 판마다 "INFO T523 ⑤ <파일> 결투 조건 글 N줄". 인자 꼴이 맞지 않으면(글꼴 객체 등) 이 줄을 빼고 보고. 단언은 하지 않는다.
- ⑥ `PRESERVED`의 글이 그 판의 `dialogue` 또는 `success_line`에 그대로 든다.
- ⑦ INFO(v2 — T1): `R08E_FILES`의 판마다 `SelectScript.story_lines` 값을 "INFO T523 ⑦ <파일> 사연 N줄"로, 그리고 `tests/ui_shots.gd:664~672`의 `_select_story`와 같은 규칙(`CommissionLibrary.load_tree`의 차례에서 `story_lines`가 처음으로 가장 큰 판 — `>` 비교)으로 고른 파일을 "INFO T523 ⑦ select-story 고른 판 <파일> N줄"로 찍는다. C1(빈 표)에서도 고른 판 줄은 찍혀 바꾸기 전의 판을 남긴다. 단언은 하지 않는다.

**T524 연습 화면 막는 법과 물러섬 금지**(`practice_screen_tests.gd`, 5047).
- ① 상대 01 · 03 · 04(`data/opponents/opponent_0N.tres`)의 `attacks`로 `help_text(op, attacks)` == `help_text(op, attacks, false)`(기본 그대로).
- ② 03 · `true`: `HELP_DIVE_HOLD`가 들고 `DuelHud.HELP_DIVE.trim_prefix(" · ")`와 "물러서거나 막아라"가 없다. 04 · `true`: "물러서서 헛치게 하는 걸"이 없고 "버릇 — "이 든다. 01 · `true` == 01 · `false`(뛰어들기 · "물러서" 버릇이 없는 상대는 그대로).
- ③ `data/opponents`의 모든 상대 × T117이 도는 단(그 테스트의 고리 꼴을 따름)에서 `true`의 `help_lines(...) <= HELP_LINES`.
- ④ 진짜 데이터의 연습 화면(T511 · `ui_shots.gd` `_select`의 꼴): 상대 줄에서 opponent_03을 고르고(`pick_opponent` — 번호는 화면의 상대 목록에서 `resource_path`로 찾음) `pick_commission(<r08a_no_retreat의 번호>)` 뒤 `PatternHelp`의 `text`에 `HELP_DIVE_HOLD`, `pick_commission(<r08a_no_thrust의 번호>)` 뒤 `HELP_DIVE`(앞 " · " 뺀 꼴). 끝에 연습 화면의 static 값을 처음으로(`ui_shots.gd` `_reset_select` 꼴).

**T525 걷기의 가짜 기록과 덧조건**(`overlay_tests.gd`, 5053 — 걷기 골든이 같은 까닭을 적어 둠). `const StoryWalk := preload("res://tests/story_walk.gd")`의 `StoryWalk._record(reason, hit)`로 넷(`TIME_UP` · `PLAYER_DEFEATED` × 유효타 있음 · 없음)을 짓고, 메모리 덧조건 일곱(`ForbidCondition` THRUST · RETREAT · TOUCHED 25, `TimedCondition` BEFORE · AFTER × `bell_sec` 30 · 120)의 `penalty(rec)`가 모두 0. `install_hand`는 부르지 않는다(러너 토큰 · 로드한 자원을 고친다).

### T490 새 줄 (`tests/score_script_tests.gd`, 경로는 `VARIANTS` · `CHAINS` 상수)

`left` · `right`는 196행 둘레의 사전(방향 칸)을 쓰고, 방향을 안 준 `_attack`은 가운데(찌르기)다. 시간 창 줄은 `elapsed`를 마지막 `t`로 직접 준다. 시각은 옮길 수 있는 모든 종에서 그대로 선다: 빨리 종 40~90초(처음 값 ±10) — 20초는 종 전, 100초는 종 뒤. 늦게 종 45~75초 — 20초는 종 전, 125초는 종 뒤(150초 안).

| 커밋 | 의뢰 | 대본 | 이벤트 | 끝 | 손셈 | 띠 |
|---|---|---|---|---|---|---|
| C2 | variants/boar_drive | 해냄 | `_dist(3, ENGAGE)` → `_dist(5, FAR, "withdraw")` → `_dist(7, ENGAGE)` → 모자 유효타(9, 가운데) | 조건, 마지막 | 리본 100 · 상대가 민 멀리는 안 셈 | 100 |
| C2 | variants/boar_drive | 물러섬 | `_dist(3, FAR)` → `_dist(5, ENGAGE)` → `_dist(7, FAR)` → `_dist(8, ENGAGE)` → 모자 유효타(11) | 조건, 마지막 | 100 − 25 × 2 | 50 |
| C2 | variants/hive_hireling | 해냄 | `_dist(2, CLOSE)` → `_dist(4, ENGAGE)` → 다리 유효타(8, left) | 조건, 마지막 | 밀착 → 교전은 안 셈 | 100 |
| C2 | variants/hive_hireling | 물러섬 | `_dist(2, FAR)` → `_dist(4, ENGAGE)` → 다리 유효타(8) | 조건, 마지막 | 100 − 25 | 75 |
| C2 | variants/guild_hat | 창 안 | 몸통 스침(8) → 모자 유효타(20) | 조건, `elapsed` 20.0 | 100 | 100 |
| C2 | variants/guild_hat | 늦음 | 몸통 스침(8) → 모자 유효타(100) | 조건, `elapsed` 100.0 | 100 − 30 | 70 |
| C2 | chains/carnival_2 | 창 안 | 몸통 스침(8) → 칼 든 팔 유효타(20, right) | 조건, `elapsed` 20.0 | 100 | 100 |
| C2 | chains/carnival_2 | 늦음 | 몸통 스침(8) → 칼 든 팔 유효타(100, right) | 조건, `elapsed` 100.0 | 100 − 30 | 70 |
| C2 | chains/dojo_3 | 창 안 | 몸통 스침(10) → 몸통 유효타(125) | 조건, `elapsed` 125.0 | 100 | 100 |
| C2 | chains/dojo_3 | 일찍 | 몸통 스침(10) → 몸통 유효타(20) | 조건, `elapsed` 20.0 | 100 − 50 | 50 |
| C2 | chains/veteran_2 | 창 안 | 몸통 스침(8) → 다리 유효타(20) | 조건, `elapsed` 20.0 | 100 | 100 |
| C2 | chains/veteran_2 | 늦음 | 몸통 스침(8) → 다리 유효타(100) | 조건, `elapsed` 100.0 | 100 − 30 | 70 |
| C3 | variants/draper_silk | 해냄 | 몸통 스침(5, left) → 몸통 유효타(9, right) | 조건, 마지막 | 100 | 100 |
| C3 | variants/draper_silk | 찌름 | 몸통 막힘(4, 가운데) → 몸통 유효타(9, left) | 조건, 마지막 | 막힌 찌르기도 셈 — 100 − 25 | 75 |
| C3 | variants/saffron_hand | 해냄 | 칼 든 팔 스침(5, left) → 칼 든 손 유효타(9, right) | 조건, 마지막 | 100 | 100 |
| C3 | variants/saffron_hand | 찌름 | 몸통 헛침(4, 가운데) → 몸통 막힘(6, 가운데) → 칼 든 손 유효타(9, right) | 조건, 마지막 | 100 − 25 × 2 | 50 |

`ends`는 모두 참(`check_end`가 마지막 이벤트에서 처음 선다 — 스침 · 막힘 · 헛침 · 거리 이벤트는 유효타만 판을 끝내지 않는다). `reason`은 `win`(= `EndReason.CONDITION`). `_dist`(301행)의 셋째 인자는 기본 `"player"`다.

## 확인

믿는 바탕: dfd2377의 트리(공용 `stage6-content`). 모든 명령은 `C:\godot\bravi-r02b`에서 메인이 **전경으로**, `PARTIAL`이면 같은 명령을 다시.

**C1 뒤**
1. `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn r08e -Budget 450`
   - 고름: **Full**(`tests/run_tests.gd` · `tests/impact.psd1` — R08c C1과 같은 까닭) + 규칙 `golden-walk`(storygold · storygold100).
   - 기대 요약: `OK` — 새 T523(덧조건 판 0 = 빈 표) · T524 · T525, T117 · T490(72줄 · 종류 10) · T507~T522 그대로, 이벤트 골든 같음, **걷기 골든(42 · 100) SAME**, **UI 모두 바탕과 같음**(`select`의 상대 줄 0은 바르톨로 — 뛰어들기 · "물러서" 버릇이 없어 막는 법이 그대로. 다르면 5047의 기본값 길이 새어 나간 것 — 고치고 다시).
2. `git diff --stat dfd2377 -- data scenes`가 빈 줄, `git diff --stat dfd2377 -- scripts`가 `commission_select.gd` 하나.

**C2 뒤**
1. `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn r08e -Budget 450`
   - 고름: 규칙 `commissions`(이제 `overlay_tests` · `score_script_tests` · `timed_tests` + storygold · storygold100 · UI `select-many` · `select-story` · `select-posture`) · `hand-variants` · `hand-character-notes` + 되짚는 색인(`boar_drive.tres`를 읽는 테스트 · `counter-boar-drive`) + 바뀐 테스트 파일 둘.
   - 기대 요약: `OK`, T523(여섯) · T517(진짜 판 넷의 사연 말 규칙 · 30~120 · 본 조건) · T490(84줄) · T186 · T187 · T227 · T228 · T404 · T349 OK, 걷기 골든 SAME, 이벤트 골든 같음. **UI는 `counter-boar-drive` 한 장만 다르다** — 새 하위 에이전트(`sonnet`)에게 그 장의 경로를 주고 "사연이 말풍선 안에서 잘리거나 넘치지 않는가 · 조건 줄 둘('리본으로 끝내기 — …' · '멀리로 물러서기 금지 · 한 번에 -25')이 다 보이는가 · 글이 겹치지 않는가"의 판정 줄만 받아 바탕을 다시 잡는다(작업 0 ⑦). **`select-story`는 T523 ⑦의 "고른 판"이 C1의 줄과 달라졌거나 고른 판이 `R08E_FILES` 안이면 함께 다르다(정상 — v2 T1)**: 같은 sonnet 판정("사연이 칸 안에 들고 스크롤이 없는가" · `story,select-story` 줄 OK) 뒤 바탕을 다시 잡는다. C3 뒤에도 같다. 고른 판이 그대로인데 `select-story`가 다르거나, 이 둘 밖의 장이 다르면 새어 나간 것.
   - 요약의 고름 줄에 `overlay_tests` · `score_script_tests` · `boar_drive_tests` · `timed_tests` · `chain_tests` · `habit_tests` 가운데 빠진 것이 있으면 `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn r08e -Tests <빠진 것들을 쉼표로> -Budget 450`을 한 번 더.
2. 작업 2-5 ~ 2-7(봇 · 종).
3. `git diff --stat <C1 커밋> -- scripts scenes data/days data/tales data/story data/opponents data/trials`가 빈 줄.
4. T523 ⑤의 INFO에서 결투 조건 글이 4줄 이상인 판이 있으면 **playtester** 한 번(차례는 메인이 `wait_turn.ps1 -Name r08e` 백그라운드로 먼저): 연습 화면 의뢰 목록에서 그 판을 골라 결투를 열고 왼쪽 위 조건 글이 패널 밖으로 넘치거나 조준 패널 · 시간 줄과 겹치는지 한 줄. 3줄 이하면 부르지 않는다.

**C3 뒤**
1. `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn r08e -Budget 450` → `OK`, T523(여덟) · T490(88줄) · T349(06 · 07 귀띔 그대로), UI 바탕과 같음(06 · 07은 찍기 장이 없다). C2 1의 빠진 테스트 규칙을 그대로.
2. 작업 3-4(봇 둘).

**계획 끝**(C4 커밋 앞, HANDOFF "다음은 R08f" 앞): `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn r08e -Full -Long -Budget 450` → `OK`, **걷기 골든 500(`storygold500`)도 SAME**(D8 — 500일 골든은 `-Long`에서만 돈다).

손맛(금지 · 종이 진짜 판의 손을 바꾸는가)은 이 계획에서 묻지 않는다 — 판 R8에서 시험 판으로 받았고, 진짜 판의 느낌은 R07 끝의 물음이나 다음 손맛 판에 싣는다(보고서 5번).

## 스토리 갈래에 알릴 파일 (`C:\godot\bravi` · `bravi-096e2` · `bravi-095` — R08e가 공용에 들 때 HANDOFF 알림 줄로)

- 판 여덟: `data/commissions/variants/draper_silk.tres` · `saffron_hand.tres` · `boar_drive.tres` · `hive_hireling.tres` · `guild_hat.tres`, `data/commissions/chains/carnival_2.tres` · `dojo_3.tres` · `veteran_2.tres` — ext 한 줄 · 덧조건 블록 · `modifiers` 줄 · `load_steps` 10 · 사연 둘째 문단 줄 · `partial_line` · `fail_line`. 첫 문단 · 플래그 · 해냄 줄은 그대로라, 첫 문단(귀띔)이나 플래그를 고친 가지와는 `load_steps` · ext 줄만 겹친다(손으로 둘 다 살림 — `load_steps`는 ext · sub 수에 맞춤).
- `draper_silk`의 해낼 확률이 준다(찌르기 금지) → `draper_apron` S1의 `failed` 사본이 더 자주 선다. 걷기 골든은 안 움직인다(걷기 손이 점수를 정함).
- `veteran_2`는 빨리(종 80초 — 5055)다. 오타비아의 노트(458행 "칼집에 손이 가면")는 그대로 맞다.
- `tests/story_walk.gd` `install_hand`가 덧조건을 비운다(5053) — 스토리가 덧조건 판을 새로 써도 걷기 골든은 덧조건 감점을 안 본다.
- `scripts/commission/commission_select.gd`(`help_text`의 셋째 인자 · `HELP_DIVE_HOLD` · `pick_commission`이 막는 법을 다시 지음), `tests/practice_screen_tests.gd`(T524), 새 `tests/overlay_tests.gd`(T523 — **`data/commissions`에서 덧조건이 있는 판은 `R08E_FILES` 여덟뿐이어야 한다**: 스토리가 새 판에 덧조건을 얹으면 그 표에 한 줄을 더한다), `tests/score_script_tests.gd`(`ROW_COUNT` 88), `tests/boar_drive_tests.gd`(T187), `tests/run_tests.gd`, `tests/impact.psd1`(규칙 `commissions` · `golden-walk`의 Tests).
- UI 바탕 `counter-boar-drive` 한 장.
- 새 판에 금지를 얹는 스토리 글은 5057(둘째 문단에 "찌르" / "물러서", 숫자 없음)과 5058(부분 · 못 해냄 한마디가 어김을 덮음)을 따른다.

## 넘기는 것

- **R08f**: 걷기는 이미 덧조건을 비운다(본 조건 갈음은 `WalkScore`가 덮으니 걷기 점수는 안 움직인다). T523 ①은 "덧조건 판 = `R08E_FILES`"라 R08f가 덧조건을 얹지 않으면 0줄. `ROW_COUNT` 88에서 시작. 테스트 번호는 T526~T529.
- **R08g**(5051): 무장 해제 판에서 짧은 틈에 손을 쳐 날려도 대가가 없는 것(BACKLOG R08d-5 · R04-3 · 결정 5045). 판정 · 조건의 규칙 고침이라 로드맵 v4의 새 줄로 planner가 그때의 나무에서 쓴다.

## 위험

- **R1 한 번뿐인 판이 금지로 어려워짐(W6)** — `draper_silk`(19) · `saffron_hand`(31) · `hive_hireling`(39) · `guild_hat`(22)는 다시 오지 않는다. 한 날에 바꾼 판이 둘 서는 날은 골든 여섯에 없다("근거"). 금지를 지키는 봇은 없어 금지 넷의 봇 수는 바닥일 뿐이다(BACKLOG R08e-3) — 사람 판의 수는 다음 손맛 판.
- **R2 `boar_drive` 사연이 280자에 가깝다**(어림 274) — 셈이 틀려 넘으면 그 절의 "넘으면"대로만 줄인다. 다른 문장을 줄이면 T186 ⑤ · 노트 인용이 깨질 수 있다.
- **R3 가지와 합칠 때의 겹침** — 작업 0 ③의 갈림. 095가 `boar_drive`에 플래그 · T186을 더했으면 `boar_drive_tests.gd`도 두 가지가 고친다(우리는 T187 · 필요하면 T228만 — 다른 함수).
- **R4 `veteran_2`를 빨리로 바꾼 것(5055)** — design 검토가 연계 ④의 말(오타비아의 시험)과 어긋난다고 보면 되돌림 길: 늦게 45초(`45 + 79.4 > 120` — 원칙 1의 여유를 4초 깎음, 봇 어김 몫은 낮을 것) 또는 이 판을 빼고 7판(5-1 폭). 메인이 고르고 보고.
- **R5 봇 L이 옛 수와 크게 다름** — R06(뇌 N1) · 다른 단 고침 뒤 처음 재는 수일 수 있다. 2-6이 "10초 넘게 다르면 띠 밖"으로 한 번 옮긴다.
- **R6 데이터만 바뀐 커밋의 고름이 얇음** — C1이 규칙 `commissions`에 데이터 규칙 테스트 셋을 더하고, C2 확인 1의 "빠진 테스트" 줄과 계획 끝 `-Full -Long`이 받친다.
- **R7 연습 화면 막는 법이 의뢰를 고를 때마다 다시 지어짐**(5047) — 화면 깜박임 · 초점이 바뀌면 T511 · T117 · UI `select*`가 잡는다. 바뀐 글은 물러섬 금지 의뢰를 고른 때만 선다.

## 사용자 결정 필요

없음. 판 R8의 답은 위 표대로 닫고, 값 · 종 · 글 · 범위는 위임(메인이 대신 고름). R08g의 범위(무장 해제의 짧은 틈을 어떻게 고칠지)는 그 계획이 판정 쪽 선택지를 사용자에게 물을 수 있다.
