# 계획 R13a: 재는 도구 — 쌍둥이 판 경보 · 걷기의 새 줄 넷 · 바탕 값 고정 · 12-19 다시 재기

- 계획 번호: R13a (여섯째 묶음 "의뢰 재미"의 첫 덧계획) · 버전: v1 · 2026-12-21
- 개발 단계: CLAUDE.md 9장의 단계 밖 갈래(규칙 갈래 — 의뢰 재미 묶음). 어느 단계로도 넘어가지 않는다.
- 작업 나무: `C:\godot\bravi-r02b`, 가지 `R13a-measure-tools`(`R13-roadmap` 8944002 위). **이 파일의 경로는 모두 이 나무 기준**(`C:\godot\bravi`가 아니다).
- 근거:
  - 로드맵 `docs/plans/R13-commission-play-roadmap.md` v2.1 — 한눈에(R13a 줄), 1절 끝 "이 나무와 사용자가 잰 나무가 다르다"(84행), 4절 "R13a가 맨 앞", 5절 E4(쌍둥이 경보 — 대본 둘 · 래칫 · 봇은 `-Bots`만) · E5(클라라 두 손 60판 — 잼만, 정함은 R13d) · E10(평범한 판의 뜻 — 덤 판도 평범한 판, 창 인자 T줄은 R13i), 6절 R13a 줄(309행), 8절 번호(결정 5405~ · T582~T585 어림), 9절(걷기 골든 · 지킴 테스트 · 스토리 나무 알림).
  - 사용자가 잰 수치 2026-12-19(다른 나무 · 225일 경로 — 로드맵 48행). 보고서에 이 나무 값과 나란히 놓는다(아래 "보고서의 견줌 표").
  - 틀의 사실(이 계획이 Grep으로 확인):
    - 걷기의 점수 손은 `install_hand`(`tests/story_walk.gd` 83~104행)가 닿는 의뢰의 `conditions`를 `WalkScore` 하나로 바꾸고(**원래 조건은 `WalkScore.original`**) **`modifiers`를 비운다** — 종류 · 평범한 판을 셀 때 원래 덧조건을 따로 간직해야 한다(작업 2).
    - 날 줄의 `front`는 `_front`(152~162행)가 아침의 `day.data.commissions` 앞 셋을 `<줄기>/<상대>/<단>`으로 쓴 글이다. always 손은 다 맡아 다 해내므로 앞 셋 = 치른 셋(12-19의 "앞 셋을 받아 해내는 경로"와 같은 길).
    - 골든은 `walk_line` · `digest_line`만 읽는다(`story_walk_main.gd` 160~167행 · 236~256행). 다른 줄(walkratio · walkfoe …)은 골든 밖이다 — 새 줄도 그 꼴이면 골든이 글자까지 같다.
    - 새 걷기 줄이 로그에 남으려면 `tests/run_story_walk.ps1` 76행의 거름 정규식에 이름이 들어야 한다. verify의 단계 로그(`<LogDir>\…\storylong.log` 등)는 그 거른 출력 전체다.
    - 봇: `-Counter arm`(칼 든 팔 중단) · `-Counter hand`(`[opponent.sword_side, HIGH]` — 모자 판에서는 모자, `duel_stats.gd` 542~543행) · `-Finisher top`(칼 쪽 윗줄 — 모자 또는 칼 든 손) · `-Opening 1`(1일차의 빈틈 확률 — `duel_stats.gd` 727~732행 `opening_chance_for(…, 1)`) · `-Miss 0.1`. 첫날 셋(`data/days/day_01.tres` — `first_blood` 에밀리오 · `feather_cut` 클라라 · `throw_match` 이네스)은 셋 다 상대 `opponent_01`(바르톨로) — "같은 상대"는 의뢰의 상대 그대로다(`-Opponent` 안 씀).
    - stat 줄에 이미 판 길이 · "빈틈 판당: 닿음 · 머리피함 · 늦음 · 안침" · "마무리 닿음 · 놓침" · `effects{… 머리 스침}`이, parts 줄에 부위별 스침 · 유효타가 있다(`duel_stats.gd` 756 · 821 · 840행) — E5의 까닭 줄은 **새 봇 코드 없이** 이 줄들로 쓴다.

## 목표와 범위

**확인할 결과**

1. **쌍둥이 판 경보(T582)**: 상대와 무관한 "게으른 손" 대본 둘로 실제 일정에 닿는 모든 의뢰를 채점해, 대본마다 만점(충족도 100)인 판의 목록을 못 박는다. 목록이 바뀌면 실패한다(늘면 "까닭을 적고 넣어라", 줄면 "목록에서 빼 래칫을 조여라").
2. **걷기의 새 줄 넷**(골든 밖): 창별 종류 몫(`walkkind` · `walkkindspan`) · 평범한 판 몫(`walkplain`) · 같은 판 반복 수와 가장 짧은 간격(`walkrepeat` · `walkrepeatsum`) · 하루 앞 셋의 종류(`walkday3` · `walkday3d`). 창은 1-7 · 8-30 · 31-90 · 91-225(반복은 1-30 · 31-90 · 91-225).
3. **걷기 문(T584)**: always 손 · 실제 일정에서 1-7 · 8-30 · 1-30 창의 값(평범한 판 수 · 첫 피+지정 부위 수 · 쌍둥이 날 · 평범한 판 둘 이상인 날 · 한 판의 최다 반복 · 가장 짧은 간격)이 못 박은 값보다 나빠지면 걷기가 실패한다. 31-90 · 91-225는 INFO 줄로만.
4. **12-19 수치를 이 나무에서 다시 잰다**: 봇 걸음 일곱(첫날 셋 30판 · 막기 실수 10% 둘 · 클라라 두 손 60판)과 `-Long` 걷기의 새 줄로. 보고서에 나란히, 다르면 까닭.
5. **클라라 시간 손해의 까닭 줄**(E5 잼): 팔 길 대 모자 길의 판 길이 · 빈틈의 갈림(닿음 · 머리피함 · 늦음 · 안침) · 부위별 스침으로 가른 한두 줄.
6. **새 줄이 빈 걸음은 글자까지 같다**: 걷기 골든 셋(`storygold` · `storygold100` · `storygold500`) SAME, 테스트 · 봇 줄 그대로.

**범위 밖**: 값을 조이는 일(R13i — 하루 앞 셋에 평범한 판 하나까지 등), 클라라 시간 손해를 정함(R13d), 가산 · 첫 닿음 칸(R13d · R13f — 그때 `board_meta`의 "평범한 판"과 T582의 "만점"에 그 칸을 더한다), 봇 · 판정 · 일정 · 의뢰 데이터 고침(`scripts/` · `data/` 0줄), 새 봇 손(`duel_bots.gd` · `duel_stats.gd` 0줄).

## 설계 결정

- **D1 게으른 손 대본 둘**(E4 — 결정 5405 초안). 사건의 꼴은 `tests/score_script_tests.gd`의 `_attack`(605~610행) · `_strike`(612~615행) · `_stagger`(655~656행) · `_record`(664~672행)를 그대로 옮긴다. 자세 칸 P = `commission.fit_opponent(commission.opponent).posture_max`(상대가 없으면 `OpponentData` 기본 14 — 단은 보지 않는다: 단이 바꾸는 것은 패턴이지 채점 사건이 아니다), 칼 쪽 방향 S = `commission.opponent.sword_side`(없으면 `DT.Direction.RIGHT`).
  - **A "팔 스침 → 칼 쪽 위"**: i = 0..P-1마다 t = 2 + 3i에 막힘(`STRIKE` `BLOCKED`), t + 1에 스침(`ATTACK` `GRAZE` `SWORD_ARM`, 방향 S, 높이 MID). 마지막 스침 시각에 `STAGGER_START`, 0.7초 뒤 유효타(`HIT`, 방향 S, 높이 HIGH) — 부위는 `opponent_wears_hat`면 `HAT`, 아니면 `SWORD_HAND`. 12-19 봇 손의 대본판.
  - **B "몸통 찌르기"**: 같은 막힘 · 시각에 스침이 `TORSO`(방향 `CENTER`, MID), 끝 유효타도 `TORSO`(`CENTER`, MID). 게으른 손이 하나뿐이면 그 손만 피하는 판이 생겨서(E4).
  - 끝 사유 `CONDITION`, `elapsed` = 마지막 t + 1. **만점** = 그 대본으로 지은 새 기록에 `Commission.evaluate` = 100(덤을 안 맡은 판 — 덤은 고르는 것, E10). 평가마다 새 기록을 짓는다(조건이 기록에 메타를 붙여도 새지 않게 — T490과 같은 까닭).
  - 대상 = 실제 일정에 닿는 의뢰 전부(`Walk._reachable(load("res://data/day_schedule.tres"))` — 날 · 짝 · 이야기, `story_walk.gd` 107~125행). 이름은 `data/commissions/`에서의 상대 경로 줄기(`variants/guild_hat` 꼴 — 줄기가 겹쳐도 갈린다).
  - 되돌리기 쉬움: 대본 · 목록은 테스트 파일 안의 상수뿐.
- **D2 T582는 목록이 같아야 통과**(래칫을 "늘면 실패"보다 한 걸음 조임 — 임시 결정, 되돌리기 쉬움). 까닭: 목록이 의뢰 이름이라 줄어든 판을 지우지 않으면 경보가 거짓이 된다. 늘면 "그 판이 게으른 손으로 만점 — 까닭을 커밋에 적고 목록에 넣는다", 줄면 "줄었다 — 목록에서 빼 래칫을 조인다"로 갈라 적는다. 뒤 덧계획(R13b · d · f · g · i · k)은 이 목록을 줄이며 지나간다.
- **D3 걷기의 줄은 엔딩으로 자르지 않는다**(결정 5406 초안). `walkratio`(746~780행)는 엔딩 날로 창을 자르지만 12-19는 날 수로 잰 값이라, 새 줄은 날의 창 그대로(마지막 걸은 날 < 창 끝이면 그 창을 안 냄, 열흘 하한 `RATIO_MIN_DAYS`도 안 씀 — 1-7은 이레다). 걸음은 점수 손 전부(walkfoe 꼴), 기록 손은 안 냄.
- **D4 평범한 판**(E10 그대로 — 지금 칸으로): 본 조건이 하나이고 그것이 `FirstBloodCondition`(`risky_graze_penalty` = 0) 또는 `TargetPartCondition`(`graze_penalty` ≤ 0)이며 원래 덧조건(`modifiers`)이 빈 판. 덤(`extra_order`) · 짝(`partner`)은 평범함을 바꾸지 않는다. "첫 피+지정 부위"(12-19의 62~73%)는 본 조건이 그 둘 가운데 하나인 판 전부.
- **D5 걷기 문 T584**(결정 5407 초안): `story_walk_main.gd`가 always 손 · `-Mode base` · 실제 일정(`-Old14` · `-NoStory` · `-Gates` 아님) · 30일 이상 걸은 실행에서만 연다. 1-7 · 8-30 · 1-30은 못 박은 값보다 나쁘면(수는 늘면, 가장 짧은 간격은 줄면) FAIL, 좋아지면 `UNDER` 줄(실패 아님 — 그 덧계획이 값을 낮춘다), 31-90 · 91-225는 늘 INFO. 못 박은 값이 비면(`UNPINNED`) 실패하지 않는다 — 작업 5의 첫 실행이 값을 얻는 길. 까닭: 하루 앞 셋은 이야기 손님 · 플래그로 갈려 정적 날 목록으로는 못 센다 — always 손의 걸음에서만 선다. 31일 뒤를 INFO로 두는 것은 9절(뼈대 나무와 합치면 그 창이 처음 걸림).
- **D6 걷기가 원래 덧조건을 간직**(결정 5409 초안): `install_hand`가 처음 바꾸는 의뢰마다 `modifiers`의 사본을 정적 사전(인스턴스 id → 배열)에 둔다. 걷기의 결과(점수 · 플래그 · 골든)는 그대로 — 읽는 곳은 새 `board_meta`뿐.
- **D7 봇 걸음 일곱**(결정 5408 초안 — 판정 아님, 견줄 수): 이름 표(`$scripts`) · 인자 표(`$extra`) · 줄을 내보내는 목록에 다 넣는다. 첫날 셋은 `-Opening 1,base`(1일차 확률과 데이터 그대로 — 12-19가 어느 쪽으로 쟀는지 몰라 둘 다, 30판씩이라 싸다), 클라라 두 손은 `-Opening 1`.

## 작업 0에서 볼 것 (메인)

1. 바탕: `git -C C:\godot\bravi-r02b log -1 --format=%h` = 8944002 위의 `R13a-measure-tools`인지. `tests\check.ps1 -Turn rules -Full -Budget 450`(전경, `PARTIAL`이면 같은 명령을 다시) → `CHECK: OK`와 믿는 키를 적는다(R12b의 OK 트리 `k1-10b6a31` 뒤 묶음 `-Full`이 R11d가 마지막이라 여기서 다시 잡음).
2. 번호: 두 나무(`C:\godot\bravi-r02b` · `C:\godot\bravi-096e2`)를 `T58[2-9]` · `\b54(0[5-9]|1\d)\b`로 Grep — 비어 있으면 T582~T585 · 결정 5405~5409를 쓴다. 차 있으면 다음 빈 번호로 이 파일의 번호를 바꿔 구현자에게 넘긴다(T 넘침은 T620~ — 로드맵 8절).
3. 이름: `tests/impact.psd1` · `tests/run_tests.gd`에서 `twin` 0줄(2026-12-21 계획이 봄 — 0). 새 이름 `twin_alarm_tests`는 기존 줄기(`hand_tests` · `script_tests` 등)를 품지 않는다. **`lazy_hand_tests` 같은 이름은 `hand_tests`를 품어 표 검사가 종료 2로 막는다.**
4. 스토리 나무 견줌(읽기만) — `git -C C:\godot\bravi-096e2 log -1 --format=%h story-120`, 그 가지가 이 계획이 고치는 여섯 파일(`tests/story_walk.gd` · `story_walk_main.gd` · `run_story_walk.ps1` · `verify.ps1` · `impact.psd1` · `run_tests.gd`)을 이 나무의 바탕 뒤로 고쳤는지 `git diff --stat`으로 보고 보고서 "합칠 때"에 한 줄(이 계획의 고침은 모두 덧붙임 — 함수 · 줄 · 표 칸을 더할 뿐 기존 줄을 바꾸는 곳은 `install_hand` 한 곳과 76행 정규식).

## 작업 목록

구현은 implementer(Sonnet) 두 번 — **ㄱ**(작업 1~6, 못 박을 값은 비워 둠) → 메인이 작업 7로 값을 얻음 → **ㄴ**(작업 8, 값만 채움). 구현자는 `tests/story_walk.gd`(1100줄 남짓)를 통째로 읽지 않고 아래 줄 범위만 읽는다. `scripts/` · `data/` · `duel_bots.gd` · `duel_stats.gd` · `check.ps1`는 0줄.

| # | 대상 | 할 일 | 완료 확인 |
|---|---|---|---|
| 1 | `tests/twin_scripts.gd`(새 도우미 — `extends RefCounted`, 정적 함수만) | `kind_name(condition) -> String`(`score_script_tests.gd` 683~710행의 표를 옮김) · `posture_of(commission)` · `side_of(commission)` · `events_a(posture, side, hat)` · `events_b(posture)` · `record_of(events)` · `perfect(conditions, modifiers, events) -> bool`(`Commission.new()`에 타입 있는 배열로 옮겨 담아 `evaluate` = 100 — 로드한 자원은 고치지 않는다). 꼴은 D1 | check의 `load:` 줄 OK, T582 · T585가 쓴다 |
| 2 | `tests/story_walk.gd` — 덧조건 간직 · 판의 뜻 | ① 정적 `_orig_modifiers := {}` · `_meta_memo := {}`. `install_hand`(83~104행)의 `if not _installed.has(key):` 안에서 덧조건 사본을 간직(D6) ② `board_meta(commission) -> Dictionary` — 키 `stem`(`_stem`, 148~149행 — `front`와 같은 줄기) · `kind`(본 조건 첫째의 `kind_name`, 둘 이상이면 `"A+B"`) · `plain`(D4) · `fbtp`(첫 피 · 지정 부위) · `mods`(원래 덧조건 수) · `extra` · `pair` · `lazy_a` · `lazy_b`(D1). 본 조건이 `WalkScore` 하나면 `.original`, 덧조건은 `_orig_modifiers`에서(없으면 그 의뢰의 것). 인스턴스 id로 기억 ③ `walk()`의 `front`를 만드는 곳(301행) 곁에서 `row["front_meta"]` = `_front`와 같은 앞 셋의 `board_meta` 배열(`walk_line` · `digest_line`은 이 칸을 안 읽는다 — 333행 주석의 관례) | T585 · 걷기 골든 SAME(작업 7) |
| 3 | `tests/story_walk.gd` — 새 줄 · 문 | `foe_sum_lines`(868~883행) 뒤에 상수 `MIX_WINDOWS`(1-7 · 8-30 · 31-90 · 91-225) · `REPEAT_WINDOWS`(1-30 · 31-90 · 91-225) · `PIN_FAIL_WINDOWS`(1-7 · 8-30 · 1-30) · `MIX_PINS := {}`과 함수 다섯 — 꼴은 아래 "줄의 꼴". 창은 D3(마지막 걸은 날 < 창 끝이면 안 냄, 엔딩 안 봄, 열흘 하한 없음). 같은 판의 셈은 `front_meta`의 `stem` | T583 |
| 4 | `tests/story_walk_main.gd` | ① 점수 손 줄의 끝(207~213행 `foe_sum_lines` 뒤)에 새 줄 다섯 함수를 찍는다 ② always 손의 `rows`를 쥐어 두고, D5의 조건(`mode == "base"` · `not old14` · `not no_story` · `gates == ""` · `days >= 30` · always가 손에 듦)일 때 **골든 견줌 · 쓰기(239~269행) 뒤, `_print_firstseen()`(270행) 앞**에서 `mix_pin_lines`를 찍고 FAIL 줄이 있으면 `_fail("T584 걷기 문: <창> <잣대> 지금 n > 못 박음 m …")`. 머리 주석(1~8행)에 한 줄 | 작업 7의 `walkpin` 줄 · 문이 빈 값에 실패하지 않음 |
| 5 | `tests/run_story_walk.ps1` | 76행 정규식에 `walkkind|walkkindspan|walkplain|walkrepeat|walkrepeatsum|walkday3|walkday3d|walkpin` · 15행 곁 사용 주석 한 줄(ASCII만 — 파일 머리의 규칙) | 단계 로그에 새 줄이 남음 |
| 6 | `tests/twin_alarm_tests.gd`(새) · `tests/run_tests.gd` · `tests/impact.psd1` · `tests/verify.ps1` | ① 새 시험 파일 — T582 · T583 · T585(아래 "시험의 꼴"). `TEST_FILES`(12행~)에 한 줄 ② `impact.psd1`: `TestChunks`(83행~)의 A~D 가운데 이름 수가 가장 적은 조각에 `twin_alarm_tests` · `golden-walk` 규칙(43행) `Glob`에 `'tests/twin_scripts.gd'`(도우미가 바뀌면 걷기 골든과 문이 다시 돌게) · `schedule` 규칙(40행) `Tests`에 `'twin_alarm_tests'`(날 · 이야기가 바뀌면 닿는 의뢰가 바뀜). 시험 파일 안에 글자 그대로 `"res://data/day_schedule.tres"` · `"res://data/commissions/"`를 둔다(뒤 색인이 의뢰 고침을 잡게) ③ `verify.ps1`: 걸음 일곱(아래 "봇 걸음") — 이름 표(129행 줄 끝)와 인자 표(`$extra`, 523행 r12b 줄 뒤 — 주석 `# Plan R13a decision 5408: …` 한 줄), 그리고 594행 꼴로 `@('r13aemilio', …) -contains $step`이면 `'^(stat|score|parts),'` 줄을 내보내는 줄 하나 | `tests\check.ps1 -DryRun`이 표 검사 OK(종료 0) |
| 7 | (메인) 값 얻기 | "확인" ①~③을 돌려 T582가 낸 지금 목록 둘, `-Long`의 `walkpin … UNPINNED` 줄(창 · 잣대 · 지금 값), 봇 줄을 얻는다 | 보고서 초안의 견줌 표가 다 참 |
| 8 | 구현자 ㄴ — 값 채우기 | `twin_alarm_tests.gd`의 `LAZY_A_PERFECT` · `LAZY_B_PERFECT`(정렬된 줄기 배열)와 `story_walk.gd`의 `MIX_PINS`에 메인이 넘긴 값을 그대로. 다른 줄 0 | "확인" ④⑤에서 T582 OK · `walkpin` 줄이 다 `SAME` |

### 줄의 꼴 (작업 3 — 모두 `<손>` 다음에 `<창>`)

- `walkkind,<손>,<창>,<종류>,<수>,<앞 셋 합>,<%>` — 본 조건의 종류마다(수 내림 · 이름 오름), 이어서 `+mod`(원래 덧조건 있음) · `+extra`(덤 칸 있음) · `+pair`(짝 있음)를 같은 꼴로(합에 안 듦). `%`는 `roundi`.
- `walkkindspan,<손>,1-<L>,<종류>,<수>,<처음 날>,<마지막 날>` — L = min(225, 마지막 걸은 날). 종류마다 + `+extra` · `+pair`(12-19의 "져 주기 8회 · 마지막 14일차, 무장 해제 16회 · 처음 37일차, 덤 4 · 편 고르기 1"을 이 줄로 읽는다).
- `walkplain,<손>,<창>,<첫 피+지정 부위>,<평범한 판>,<앞 셋 합>,<첫 피+지정 부위 %>,<평범한 %>`.
- `walkrepeatsum,<손>,<창>,<다른 판 수>,<둘 이상 선 판 수>,<한 판의 최다>,<가장 짧은 간격 | ->` 하나 + `walkrepeat,<손>,<창>,<줄기>,<수>,<가장 짧은 간격>,<선 날 |>`를 둘 이상 선 판의 위 다섯(수 내림 · 줄기 오름). 간격 = 같은 줄기가 선 이웃한 두 날의 차(같은 날 둘이면 0).
- `walkday3,<손>,<창>,<날 수>,<앞 셋의 종류가 다 다른 날>,<평범한 판 둘 이상인 날>,<A 만점 둘 이상인 날>,<B 만점 둘 이상인 날>,<하루 평범한 판 최다>` + 1~30일만 날마다 `walkday3d,<손>,<날>,<종류|종류|종류>,<평범한 수>,<A 만점 수>,<B 만점 수>`.
- `walkpin,<창>,<잣대>,<지금>,<못 박음 | ->,SAME|OVER|UNDER|UNPINNED|INFO` — always만. 잣대: 1-7 · 8-30(그리고 INFO로 31-90 · 91-225)에 `plain` · `fbtp` · `plain2`(평범한 판 둘 이상인 날) · `twin_a` · `twin_b`, 1-30(INFO로 31-90 · 91-225)에 `repeat_max` · `repeated`(둘 이상 선 판 수) · `gap_min`(작을수록 나쁨 — 반복이 없으면 `-`이고 비교 안 함). `PIN_FAIL_WINDOWS` 밖의 창은 늘 `INFO`. `mix_pin_lines(rows) -> {"lines": PackedStringArray, "fail": PackedStringArray}`.

### 시험의 꼴 (작업 6 ① — `twin_alarm_tests.gd`, `score_script_tests.gd`의 `list` · `_expect` 꼴)

- **T582 쌍둥이 판 경보(대본 둘 · 래칫)**: 닿는 의뢰마다 `perfect`를 A · B로. ① A 만점 목록 = `LAZY_A_PERFECT`, B 만점 목록 = `LAZY_B_PERFECT`(D2 — 다르면 늘어난 줄기 · 빠진 줄기를 따로 적고, 지금 목록 전체를 한 줄로 덧붙인다: 작업 7이 그 줄을 옮긴다). 상수가 빈 동안은 늘 실패한다(첫 실행이 목록을 얻는 길). ② 1일차의 둘 — `first_blood` · `feather_cut`이 A 목록에 듦(12-19의 쌍둥이 — R13d · R13k가 이 줄을 뒤집으면 그때 고침), `throw_match`는 A · B 어느 쪽도 아님. ③ 대본의 맞음: A 기록의 스침 수 = 그 판의 P, 끝 유효타가 하나, 모자 판은 `HAT` · 아니면 `SWORD_HAND`. ④ 통과면 `"OK"`만 돌려준다(닿는 의뢰 수 · 목록 크기는 실패 글에만).
- **T583 새 걷기 줄(손으로 지은 줄)**: T430(`long_frame_tests.gd` 279~316행)의 꼴 — `{"day", "front_meta": [...]}`만 든 줄로. ① 빈 줄이면 다섯 함수 모두 빈 결과 ② 12일만 걸은 줄 → 1-7은 나고 8-30 · 31-90은 안 남(D3) ③ 종류 · `+mod` · `+extra` · `+pair`의 수와 차례 ④ 평범한 판 · 첫 피+지정 부위의 수와 % ⑤ 반복: 같은 날 둘 → 간격 0, 1 · 3 · 8 · 11 · 12 · 14일차의 한 판 → `walkrepeat …,6,1,1|3|8|11|12|14`(12-19의 이네스 꼴), 다섯 넘는 판은 위 다섯만 ⑥ `walkday3` · `walkday3d`의 셈 ⑦ `mix_pin_lines`: 같음 → SAME, 늘어남 → OVER · fail 목록에 듦, 줄어듦 → UNDER · 실패 아님, `gap_min`은 거꾸로, 빈 `MIX_PINS` → UNPINNED · 실패 아님, 31-90은 INFO.
- **T585 판의 뜻(`board_meta`)**: 손으로 지은 `Commission` 여섯 — 첫 피(`risky_graze_penalty` 0 → 평범 · A · B 만점), 첫 피(`risky_graze_penalty` 10 → 평범 아님, 머리를 안 스치니 A · B 만점), 지정 부위 모자 + `opponent_wears_hat`(`graze_penalty` 0 → 평범 · A 만점 · B 아님), 지정 부위 몸통(`graze_penalty` 10 → 평범 아님 · B 만점 · A 아님), 덧조건 하나 있는 첫 피(평범 아님, `mods` 1), 덤 칸 있는 첫 피(평범 · `extra`). 그리고 그 첫째를 `Walk.WalkScore`로 감싸고 덧조건을 비운 사본(원래 덧조건은 간직 함수로 넣음)이 감싸기 전과 같은 뜻을 냄(D6). 상대는 `res://data/opponents/opponent_01.tres`를 읽기만.

### 봇 걸음 (작업 6 ③ — `run_duel_stats.ps1`, 공통 `-Commission <경로> -Nine -Tier 1 -Counter arm -Finisher top`)

| 이름 | 의뢰 | 다른 인자 | 12-19에서 견줄 값 |
|---|---|---|---|
| `r13aemilio` | `res://data/commissions/first_blood.tres` | `-Opening 1,base -Runs 30` | 100점 30/30 · 29.7초 |
| `r13aclara` | `res://data/commissions/feather_cut.tres` | `-Opening 1,base -Runs 30` | 100점 30/30 · 29.7초 |
| `r13aines` | `res://data/commissions/throw_match.tres` | `-Opening 1,base -Runs 30` | 0점 30/30 |
| `r13aemiliomiss` · `r13aclaramiss` | 위 둘 | `-Opening 1,base -Runs 30 -Miss 0.1` | 두 판 똑같이 16승 14패 · 70.8초 |
| `r13aclaraarm` | `feather_cut` | `-Opening 1 -Runs 60` | 팔 9번 스침 뒤 깃털 29.7초 |
| `r13aclarahat` | `feather_cut` | `-Opening 1 -Runs 60 -Counter hand`(공통의 `arm` 대신 — 모자 판의 칼 쪽 윗줄 = 모자) | 모자만 9번 스침 뒤 깃털 45.1초 |

- T584(걷기 문)는 `run_tests`의 시험이 아니라 걷기 러너 안의 문이다(번호는 실패 글 · 결정 줄에서 찾게). 단위 셈은 T583 ⑦이 지킨다.

## 확인 (메인 — 모두 `C:\godot\bravi-r02b`에서 전경, `PARTIAL`이면 같은 명령을 다시)

| # | 명령 | 기대 요약 |
|---|---|---|
| ① | `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-r02b\tests\check.ps1 -Turn rules -Base HEAD -Head HEAD -Tests twin_alarm -Budget 450` (ㄱ 뒤 — 새 `.gd` 둘의 가져오기 먼저) | `import: OK` · `load: OK`, T583 · T585 PASS, **T582 FAIL**(빈 목록 — 실패 글의 "지금 목록" 두 줄을 적는다) |
| ② | `… check.ps1 -Turn rules -Long -Budget 450 -LogDir C:\godot\.bravi-r13a-log1` | `storygold` · `storygold100` · `storygold500` 모두 `story golden SAME`, `storylong` OK, 단계 로그에 `walkpin … UNPINNED`(always) · 새 줄 여섯 이름. 테스트는 T582만 FAIL(① 그대로). 메인은 로그를 `^walk(kind|kindspan|plain|repeat|repeatsum|day3|day3d|pin),always,`로 Grep해 읽는다(통째로 안 읽음) |
| ③ | `… check.ps1 -Turn rules -Bots r13aemilio,r13aclara,r13aines,r13aemiliomiss,r13aclaramiss -Budget 450` 그리고 `… -Bots r13aclaraarm,r13aclarahat -Budget 450` | 걸음마다 OK, `stat,` · `score,` · `parts,` 줄(판정 아님 — 견줄 수) |
| ④ | ㄴ 뒤 `… check.ps1 -Turn rules -Budget 450` | `CHECK: OK` — T582 · T583 · T585 PASS, `storygold` · `storygold100` SAME, 문 FAIL 없음 |
| ⑤ | `… check.ps1 -Turn rules -Long -Budget 450 -LogDir C:\godot\.bravi-r13a-log2` | `CHECK: OK`, `walkpin` 줄이 1-7 · 8-30 · 1-30에서 다 `SAME`, 31-90 · 91-225는 `INFO` |
| ⑥ | 문서 커밋 앞 `… check.ps1 -Turn rules -Full -Budget 450` | `CHECK: OK`(묶음의 믿는 키를 새로 — 다음 덧계획의 바탕) |

- 문의 실패 길(OVER → `_fail`)은 T583 ⑦이 지킨다 — 값을 일부러 바꿔 걷기를 돌리는 확인은 하지 않는다.
- ②의 `CHECK`는 T582 하나 때문에 FAIL로 끝나는 것이 기대다(걷기 단계는 그대로 돈다). 로그 폴더는 나무 밖(`C:\godot\.bravi-r13a-log1` · `-log2`)에 둔다.

## 완료 기준

1. 12-19 수치를 이 나무에서 다시 재어 보고서에 나란히 — 아래 표의 "이 나무" 칸이 다 참, 다르면 까닭 한 줄씩(1-30 앞 셋의 차이는 날 목록 · 이야기 손님의 차, 91-225는 "2막 날이 없어 꼬리가 도는 값").
2. 지금 값이 T582(목록 둘)와 걷기 문 T584(`MIX_PINS`)에 못 박힘 — ④⑤ 통과.
3. 클라라 시간 손해의 까닭 줄 — `r13aclaraarm` · `r13aclarahat`의 판 길이 · 빈틈 판당(닿음 · 머리피함 · 늦음 · 안침) · `parts` 줄의 부위별 스침을 견주어 "모자 길이 왜 길었나"를 한두 줄로. 지금 줄로 갈라지지 않으면 "가를 수 없음 — R13d가 봇 줄을 더함"으로 적는다(이 계획에서 봇 코드를 고치지 않는다).
4. 새 줄이 빈 걸음은 글자까지 같음 — 걷기 골든 셋 SAME(②⑤), T490 · 이벤트 골든 손 안 댐, 기존 봇 걸음 인자 0줄 바뀜.
5. `scripts/` · `data/` 0줄(`git diff --stat 8944002 -- scripts data`가 빔).

## 보고서의 견줌 표 (`docs/reports/R13a-measure-tools.md` — 메인이 채움)

| 잰 것 | 12-19(다른 나무) | 이 나무 | 다르면 까닭 |
|---|---|---|---|
| 1일차 에밀리오 · 같은 손 30판 | 100점 30/30 · 29.7초 | `r13aemilio` score · stat(1 · base) | |
| 1일차 클라라 · 같은 손 30판 | 100점 30/30 · 29.7초 | `r13aclara` | |
| 1일차 이네스 · 같은 손 30판 | 0점 30/30 | `r13aines` | |
| 막기 실수 10% | 둘 다 16승 14패 · 70.8초 | `r13aemiliomiss` · `r13aclaramiss` | |
| 클라라 팔 길 / 모자 길 | 29.7초 / 45.1초, 둘 다 만점 | `r13aclaraarm` · `r13aclarahat`(60판) | + 까닭 줄(완료 기준 3) |
| 첫 피+지정 부위 몫 1-7 · 8-30 · 31-90 · 91-225 | 13/21 · 47/69 · 132/180 · 293/405 | `walkplain,always` 넷 | 91-225는 "이 나무의 값" |
| 평범한 판 1-225 | 357/675(53%) | 네 창의 `walkplain` 합 | |
| 져 주기 · 무장 해제 · 관중 앞에서 · 덤 · 편 고르기(1-225) | 8(마지막 14) · 16(처음 37) · 4 · 4 · 1 | `walkkindspan,always,1-225` | |
| 한 판의 최다 반복(91-225) | 오르솔라의 다리 판 47번 | `walkrepeat,always,91-225` 첫 줄 | |
| 이네스의 같은 사연 | 1 · 3 · 8 · 11 · 12 · 14일차(여섯) | `walkrepeat,always,1-30`의 `throw_match` | |
| 쌍둥이 — 게으른 손 A · B 만점 판 수 | (새로 잼) | T582 목록 크기 · `walkday3,always`의 쌍둥이 날 | |

보고서의 "합칠 때"에 작업 0 ④의 한 줄과 스토리 알림 글: "걷기 문 T584가 1-30을 always 손으로 문다 — 합친 뒤 1-30 앞 셋이 바뀌면 `MIX_PINS`를 그 값으로 다시(까닭을 커밋에), 31일 뒤는 INFO".

## 커밋 (가지 `R13a-measure-tools`)

1. 계획 — 이 파일(검토 대응이 있으면 그 버전까지).
2. 도구 · 시험 — 작업 1~6 · 8의 여섯 파일 + 새 둘(ㄴ의 값이 든 뒤 ④⑤ OK에서 한 번). 커밋 글에 믿는 키 · 걷기 골든 SAME · 못 박은 값의 요약.
3. 문서 — `docs/DECISIONS.md`에 로드맵 139~144행의 초안 5400~5403(5404는 비워 둠 — 초안 145행) 그리고 아래 5405~5409, `docs/reports/R13a-measure-tools.md`, `docs/PROGRESS.md` 끝, `docs/HANDOFF.md` 규칙 갈래 문단(다음은 R13b) · 스토리 알림 블록, 로드맵 6절 R13a 줄의 끝 표시. 결정 줄은 Grep으로 5391의 자리를 찾아 그 뒤에 덧붙인다(통째로 안 읽음).

## 위험

- **W1 걷기 문이 뒤 덧계획을 막음** — 의도한 래칫이다. 실패 글이 창 · 잣대 · 지금 · 못 박음을 다 적어, 나아진 값은 `UNDER`(실패 아님)로 보이고 나빠진 값만 까닭과 함께 올린다. 1-30 앞 셋을 바꾸는 R13g · R13i · R13j · R13k는 계획에 "`MIX_PINS` 다시"를 적는다.
- **W2 `install_hand` 고침이 걷기를 바꿈** — 사본을 간직할 뿐 대입은 그대로라 골든 셋 SAME(②)이 지킨다. DIFF면 멈추고 그 줄을 되돌린다.
- **W3 의뢰 데이터만 바뀌면 문이 안 돎** — `data/commissions/`만 고친 커밋은 T582(뒤 색인)는 돌지만 걷기 단계는 `-Full` · `-Long`에서만 돈다. R13b(데이터 · 사연)는 계획에 `-Long`을 적는다(로드맵 6절 R13b 확인의 길에 덧붙일 것 — 메인이 R13b 지시문에).
- **W4 12-19와 봇 값이 다름** — 12-19의 빈틈 설정 · 단을 모른다. `-Opening 1,base` 둘을 다 내고 가까운 쪽을 적되, 이 나무의 바탕은 `-Opening 1`(게임의 1일차)로 삼는다.
- **W5 `storylong` 시간** — 새 줄 셈은 날마다 앞 셋의 기억된 뜻을 읽을 뿐이라 늘어남이 작다. `-Budget 450`에서 `PARTIAL`이면 같은 명령을 다시.

## 결정 줄 초안 (문서 커밋이 `docs/DECISIONS.md`에 — 번호는 작업 0 ②가 확정)

- 5405 — 2026-12-21 R13a 쌍둥이 판 경보: 게으른 손 대본 둘(A 막기 → 칼 든 팔 스침 × 자세 칸 → 칼 쪽 위 유효타(모자 판은 모자, 아니면 칼 든 손) · B 몸통 찌르기 스침 → 몸통 유효타)을 실제 일정에 닿는 모든 의뢰(날 · 짝 · 이야기)에 대본 채점해 충족도 100인 판의 목록을 T582에 못 박는다. 덤은 안 맡은 판으로, 목록은 같아야 통과(늘면 까닭 · 줄면 래칫을 조임).
- 5406 — 2026-12-21 R13a 걷기의 새 줄(골든 밖): `walkkind` · `walkkindspan` · `walkplain` · `walkrepeat(sum)` · `walkday3(d)`. 창 1-7 · 8-30 · 31-90 · 91-225(반복 1-30 · 31-90 · 91-225), 엔딩으로 자르지 않음(12-19와 같은 날 셈). 평범한 판 = 본 조건 하나가 스침을 안 보는 첫 피 · 지정 부위이고 원래 덧조건이 빈 판(덤 · 짝은 상관없음 — E10).
- 5407 — 2026-12-21 R13a 걷기 문 T584: always 손 · 실제 일정 base에서 1-7 · 8-30 · 1-30의 평범한 판 · 첫 피+지정 부위 · 평범 둘 이상인 날 · 쌍둥이 날(A · B) · 한 판의 최다 · 반복된 판 수가 못 박은 값보다 늘거나 가장 짧은 간격이 줄면 걷기 실패. 나아지면 UNDER(실패 아님), 31일 뒤는 INFO — 뼈대 나무와 합친 뒤 맞춰 올린다.
- 5408 — 2026-12-21 R13a 봇 걸음 일곱(`r13aemilio` · `r13aclara` · `r13aines` · `r13aemiliomiss` · `r13aclaramiss` · `r13aclaraarm` · `r13aclarahat`): 12-19의 실험을 이 나무에서 다시 — 판정이 아니라 견줄 수, `-Stats` 목록 밖.
- 5409 — 2026-12-21 R13a 걷기가 원래 덧조건을 간직: `install_hand`가 덧조건을 비우기 전에 사본을 두고 `board_meta`만 읽는다(걷기의 점수 · 플래그 · 골든은 그대로).

## 사용자 결정 필요

없음. (값을 조이는 것은 R13i, 판 R17 · R18은 로드맵대로.)
