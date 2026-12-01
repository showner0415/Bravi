# 계획 075 — 늘린 틀(매듭 · 늦어도의 문 · 연계 칸 · 걷기의 새 줄)

- 계획 번호: 075 · 버전 **v1** · 2026-12-01
- 개발 단계: 6단계 뒤의 메인 스토리 묶음(진행 중 ①). 로드맵 `docs/plans/074-story-expansion-roadmap.md` v3의 첫 계획. 메인이 대신 고르는 묶음(DECISIONS "메인이 대신 고름").
- 번호: 결정 **2030~2045**, 테스트 **T400~T404**(새 번호) + T236 · T238을 같은 ID로 고쳐 씀. 두 나무(`C:\godot\bravi` · `C:\godot\bravi-r02b`)와 `bravi-r05b`의 `docs/`에 `^(- )?20[3-9]\d\.` · "결정 20[3-9]\d"가 0, `tests/` · `docs/`에 `T3[6-9]\d` · `T4\d\d`가 0이다(이 파일을 쓸 때 Grep). 규칙 갈래는 T352~T359를 잡았고 R06이 T360부터 쓸 수 있어 T400으로 띄웠다. 작업 0이 다시 본다.

## 근거

- 로드맵 074 "계획의 차례" 표의 075 줄(362줄)이 범위다. 결정 2002(연계의 꼴 · 판의 표시) · 2003(매듭의 셈) · 2004(문 칸 셋 · 늦어도 · 띠) · 2009(T238 → 까닭 목록) · 2010(조합 둘까지) · 2019(상한 1024 · 데이터에서 센 예산) · 2020(걷기의 075 줄 — 273~284줄) · 2024(규칙 세션 파일 · `tales := []`).
- 제약:
  - **실제 데이터 0줄 — 골든 셋 SAME**(`tale_walk_42.txt` · `tale_walk_42_nostory.txt` · `story_walk_42.txt`). 기존 `walk,` · `digest,` · `walksum,` · `walkchap,` 줄의 칸은 하나도 바꾸지 않는다. 새 칸은 새 머리의 줄로만(2020 v2 T2).
  - `-Days` 기본 42 그대로. `-CheckGolden`은 지금처럼 `walk,` · `digest,`만 견준다(이미 그렇다 — `story_walk_main.gd:161~178`).
  - 규칙 세션의 파일: `tale_data.gd` 한 줄 · `day_state.gd` 두 줄(84 · 878) · `closing.gd:154` 한 줄(2024) — 시작 전 알림.
- 코드로 확인한 것(이 파일을 쓸 때):
  - `StoryLine`(`scripts/story/story_line.gd`)은 상태 없는 순수 함수다. 문은 `_gates_pass`(241줄), 진행은 `progress`(182줄), 여는 곳은 `on_close`(129줄). `TaleLine`을 부르지 않는다(14줄 주석) — 매듭 ③의 "안 했다"도 `TaleLine` 없이 읽는다.
  - 호출처: `on_close` — `day_state.gd:878`, `progress` — `story_text.gd:118` · `story_walk.gd:487 · 640`, `closing_card` — `closing.gd:154`. 테스트의 옛 호출(`story_tests` · `chapter_tests` · `story_screen_tests`)은 인자 넷 그대로 둔다(기본 인자).
  - 걷기의 `band,` 줄은 골든이 아니고 판정에도 안 걸린다(`BANDS` · `band_lines`를 읽는 곳은 `story_walk.gd` · `story_walk_main.gd`뿐 — Grep). 그래서 띠를 바꾸면 실제 일정의 `band` 판정이 075c까지 EARLY로 보이는 것은 예상이다(결정 2038).
  - 조합 검사는 넷: `sequel_tests.gd` T168 ③(232~246줄 — 전체에서 `OLD_PAIRS` 둘만 겹침 허용), `stage6_tests.gd` T198 ②(195~202줄), `chapter_tests.gd` ④ · ⑤(648 · 750 · 844 · 1204줄 — 장 의뢰는 누구와도 다름).
  - 예산 테스트는 이미 T236(`story_tests.gd:736~848`)이다.

## 목표와 범위

이번 작업으로 확인할 결과:

1. 장의 문이 **매듭**(`min_knots` · `requires_knots`)과 **늦어도의 날**(`latest_day`)을 본다 — 시험용 데이터로 열리고 막히며, 실제 장 다섯(칸 모두 0)은 한 줄도 다르게 돌지 않는다(골든 SAME).
2. `TaleData.chain`과 매듭의 셈(`StoryLine.knotted` · `knots`)이 결정 2003의 세 갈래를 센다.
3. 폐점 카드가 매듭이 걸린 장에서만 "매듭 k/M"을 보인다(UI 장 하나, 나머지 146장 SAME).
4. 저장 표시의 읽는 상한이 1024이고, 예산은 데이터에서 센다(T236).
5. 걷기 도구가 새 머리 줄 여덟을 내고, 시험용 연계 둘을 든 frame 걷기가 새 문을 100일 걷는다. 100일 걷기의 실행 시간을 잰다.
6. 까닭 목록(T238)과 조합 둘까지(T404)의 테스트가 연계 계획(076~)을 받을 자리를 갖는다.

범위 밖: 날 목록 15~98(075b), 실제 장의 문 칸(075c), `-Old14` · `OLD14` fixture(075b), 골든 다시 쓰기, 연계의 실제 판(076~).

## 설계 결정

2030. **075의 자리**: 코드 · 테스트 · 도구만 바꾸고 `data/` 0줄, `tests/golden/` 0줄. 완료 확인의 첫 줄은 `git diff --stat -- data tests/golden`이 비었음이다.

2031. **매듭의 셈의 세부**(2003을 코드로):
- `StoryLine.knotted(flags, tales, day) -> PackedStringArray`: `tales`에 있는 연계 id(`TaleData.chain`이 빈 글이 아닌 것)마다 아래 셋 가운데 하나면 든다. 정렬해 돌려준다. `knots(flags, tales, day) -> int`는 그 크기.
  - ① `knot.<c>`가 flags에 있다.
  - ② c의 판 하나가 `tale_closed.<id>`(이미 있는 `TALE_CLOSED_PREFIX`).
  - ③ c의 판 하나가 `until_day > 0`이고 `day >= until_day`이며 **끝 표시가 없다** — 끝 표시 = 그 판의 의뢰(또는 짝)의 `sets_flags`가 비지 않았고 모두 flags에 있음. `day`는 폐점하는 날이다(마감 날의 폐점이 지나면 그 판은 다시 서지 않는다 — `TaleLine.is_unfinished`의 `day > until_day`와 같은 경계).
- `tales`에 없는 연계의 `knot.` 표시는 세지 않는다(데이터에서 연계를 빼면 매듭도 준다).
- 결과로 가른 사본(2002)은 같은 끝 표시를 남기므로 ③에서 하나로 읽힌다(T403이 데이터 규칙으로 지킨다).
- 되돌리기 쉽다: 순수 함수 하나.

2032. **문의 매듭 — 유효 매듭 k와 M**:
- R = `requires_knots`, M = `max(min_knots, R.size())`. k = (R 가운데 맺은 수) + `min`(R 밖에서 맺은 수, M − R.size()). 문은 `k >= M`.
- 이 k는 "R이 모두 맺었고 전체가 M 이상"과 같고(R.size() ≤ M일 때), 카드의 "매듭 k/M"이 그대로 문을 말한다 — 꼭 끝나야 할 연계가 남았으면 다른 매듭이 많아도 k < M이다.
- 데이터 규칙: `requires_knots.size() <= min_knots`(T403). 되돌리기 쉽다.

2033. **늦어도의 문**(2004):
- `StoryLine.open_via(flags, chapters, day, reputation, tales := []) -> String`: 다음 장(`_next_index`)이 아직 안 열렸고 ① 지금의 문(평판 · 앞 장 뒤 해낸 수 · 날 · 플래그 + 2032의 매듭)이 다 차면 `"gates"` ② 아니고 `latest_day > 0`이며 `day + 1 >= max(latest_day, 앞 장 첫날 + gap_days)`(첫 장은 `latest_day`)이면 `"latest"` ③ 아니면 `""`.
- `on_close`는 `open_via(...) != ""`일 때 연다(갈래는 지금처럼 `pick_branch`로 굳힌다 — 1574). 앞 장이 열려 있으면 지금처럼 보지 않는다.
- 늦어도는 평판 · 해낸 수 · 매듭 · `requires_flags`를 모두 건너뛴다(2004 "모자라도 연다"). `min_day`는 데이터 규칙 `latest_day == 0 or latest_day >= min_day`(T403)로 지킨다.
- `latest_day == 0`이면 지금의 문 그대로다.

2034. **`tales` 인자**(2024): `on_close` · `progress` · `open_via` · `StoryText.closing_card`에 마지막 인자 `tales := []`. 빈 목록이면 매듭 0으로 센다 — M = 0인 장(지금의 실제 장 다섯 · 모든 시험용 표)은 같은 답이다. `DayState`(878줄)는 `schedule.tales`, `closing.gd:154`는 `day.schedule.tales`, 걷기는 제 일정의 `tales`를 넘긴다. 빈 인자가 M > 0인 장을 조용히 막는 것은 T402의 DayState 경로가 잡는다.

2035. **진행과 카드의 글**:
- `progress`의 사전에 칸 셋을 더한다: `knots`(k) · `knots_need`(M) · `latest_need`(늦어도로 열릴 첫날, 없으면 0 — 카드에 쓰지 않는다, 걷기 · 테스트용). `all_but_day`는 매듭까지 찼고 날만 막을 때 참.
- 카드(`StoryText`): M > 0일 때만 숫자 줄 끝에 `PROGRESS_KNOT_FMT` = `" · 매듭 %d/%d"`를 붙이고, `all_but_day`면 `PROGRESS_DAY_KNOT_FMT` = `"평판 · 해낸 일 · 매듭은 찼다 — 다음 장은 빠르면 %d일차부터"`. M = 0이면 지금 글 그대로. 늦어도의 날은 보이지 않는다(2004). 글은 임시이고 값만 바꾸면 된다.

2036. **저장 표시의 상한 1024와 T236**(2019): `DayState.FLAG_READ_LIMIT` 256 → 1024(84줄 한 줄. 쓰는 쪽 · 64자 · `SAVE_VERSION` 그대로). T236을 같은 ID로 고쳐 쓴다: ① 최악 무리 + 아무 표시로 상한(1024)까지 채운 왕복이 같은 집합 ② 장 표시가 든 꽉 찬 무리에서 `StoryLine`이 같은 상태를 읽음(지금 그대로) ③ 1025째가 버려짐 ④ **데이터에서 센 예산** = 이야기 수 × 2 + 모든 의뢰의 `sets_flags` · `success_flags`의 서로 다른 글 수 + 물건의 `unlock_flag` 수(지금 ④가 세는 것 — 빼면 지금보다 느슨해진다) + 장 수 + `story.*` 고정 넷 + `event.` 하나 ≤ 상한의 절반(512). 메시지의 "256개" · "257째"는 상수로 짓는다. `FLAG_BUDGET_MARGIN`(64) 천장은 그대로 둔다.

2037. **걷기의 새 머리 줄**(2020 — 점수 손만, 기록 손은 내지 않는다. 기존 줄의 칸 · 차례는 그대로):

| 줄 | 낼 때 | 뜻 |
|---|---|---|
| `bandend,<손>,<끝난 날>,60-<위>,OK\|EARLY\|LATE\|NEVER` | 손의 `band,…,end` 줄 바로 뒤 | 엔딩의 아래 한도 60(`END_LOWER`) — 위는 `END_LIMITS` |
| `walkknot,<손>,<날>,<매듭 수>` | 폐점 뒤 매듭 수가 전날과 다른 날마다 + 걷기의 마지막 날 한 줄(겹치면 하나) | `knots(폐점 뒤 flags, tales, 날)` |
| `walkvia,<손>,<장 id>,gates\|latest` | 장이 열린 폐점마다 | 2033의 `open_via`를 그날 폐점 뒤 flags에서 그 장의 `story.open.<id>.` 표시를 뺀 것으로 부른다 |
| `walkratio,<손>,<창>,<손으로 짠 결투>,<결투>,<%>` | 창마다 한 줄(아래 규칙) | 손으로 짠 = 치른 판의 의뢰가 일정의 `tales`에 있음(2008), % = 정수 반올림 |
| `walkgap,<손>,<최대 연속 일수>,<시작 날>` | 손마다 한 줄 | 손으로 짠 판을 치르지 않은 날이 이어진 최대(1일차 ~ 엔딩 또는 마지막 날). 없으면 `0,0` |
| `walkqueue,<손>,<최댓값>,<그날>` | 손마다 한 줄 | 폐점 뒤 `TaleLine.waiting(tales, flags, 날)`의 최대와 그 첫날 |
| `walkchain,<손>,<연계>,<첫 판의 날>,<매듭의 날>` | 일정의 연계마다(id 차례) | 그 연계의 판이 카운터에 처음 선 날 · 처음 맺은 날(없으면 0) |
| `walkmoney,<손>,<날>,<소지금>` | 7 · 14 · 21 …일차 | 그날 폐점 뒤 저장의 `money` |

- 창(`walkratio`): `1-end` · `1-98` · `15-34` · `35-54` · `55-74` · `75-end`. E = 엔딩 날(마지막 장이 끝난 날, 없으면 없음), L = 걸은 마지막 날. `1-98`을 뺀 창의 끝은 `min(b, E)`(`*-end`의 b는 E — E가 없으면 그 창은 없다), `1-98`의 끝은 98. 끝 ≤ L이고 창의 날 수가 10 이상인 창만 낸다(2008 "엔딩에서 끊긴 창은 열흘 이상"). `<창>`은 이름 그대로 적는다.
- 걷기의 줄 사전에 칸을 더한다(기존 칸 그대로): `made`(그날 치른 손으로 짠 판) · `queue` · `knots` · `stood_tales`(그날 카운터에 선 이야기 id) · frame이면 `f["via"]`. `walk_line` · `digest_line`은 이 칸을 읽지 않는다.
- `story_walk.gd`의 `_frame_close`(487줄) · `blocked`(640줄)는 `progress`에 일정의 `tales`를 넘긴다. `blocked`의 모자람에 "매듭 n 모자람"을 더한다(M > 0일 때만 — 실제 일정에서는 서지 않는다).

2038. **새 띠**(2004의 표 — `story_walk.gd` 16~22줄):
- `BANDS`: always ch1 [8,10] · ch2 [20,23] · ch3 [33,36] · ch4 [46,50] · ch5 [60,63]; half ch1 [10,14] · ch2 [26,32] · ch3 [40,48] · ch4 [54,64] · ch5 [68,78]; declinekey ch1 [8,10] · ch2 [20,26] · ch3 [33,40] · ch4 [46,54] · ch5 [60,68]; **fail**(새 열쇠 — `fail` · `failhurt`) ch1 [1,16] · ch2 [1,34] · ch3 [1,50] · ch4 [1,66] · ch5 [1,80](2004의 "늦어도 안").
- `END_LIMITS`: always 66 · half 85 · declinekey 72 · fail 100. `END_LOWER := 60`(`bandend`).
- `band,` 줄의 꼴은 그대로다. 줄 수는 늘 수 있다(declinekey ch2~5 · fail 손). **실제 일정의 `band` 판정은 075c 전까지 EARLY가 예상이다** — 실제 장의 문 칸이 옛 값(1장 5일차)이라서다. 075c가 문 칸을 옮긴 뒤 OK를 본다.
- 되돌리기 쉽다: 표 값만.

2039. **시험용 문턱과 시험용 연계 둘**(frame 모드 · UI 장 · 테스트):
- `WALK_THRESHOLDS`(`story_walk.gd` 29~35줄)를 2004의 문턱 초안 + 매듭 · 늦어도로: ch1 평판 20 · 해낸 12 · 날 8 · 뜸 0 · 늦어도 16; ch2 20 · 24 · 20 · 6 · 34; ch3 20 · 24 · 33 · 6 · 50 · `min_knots` 2 · `requires_knots` [`tbound`]; ch4 20 · 24 · 46 · 6 · 66 · 매듭 2; ch5 20 · 24 · 60 · 6 · 80 · 매듭 2. `story_tests`의 `TEST_THRESHOLDS` · `ui_shots`의 `SHOT_THRESHOLDS`는 그대로다(서로 읽지 않는다 — 1593).
- `story_fixture.gd`:
  - `chapters()`가 표의 `min_knots` · `requires_knots`(글 배열) · `latest_day`도 읽는다(없으면 0 · 빔 — 지금의 표는 같은 장을 짓는다).
  - 새 `with_chains(built: DaySchedule) -> DaySchedule`(받은 사본만 고친다 — 지은 장 · 새 자원만, 불러온 자원은 건드리지 않는다):
    - `tfixed`(고정 날): 판1 `from_day` 9, 판2 `from_day` 14 · `until_day` 20 · `requires_flags` [`chain.tfixed.1`]. `built.days`의 9 · 14일차 자리를 **새 `DayData`**(그 판의 의뢰를 머리에 + 원래 날의 의뢰들, `base_guests` 그대로)로 바꾼다.
    - `tbound`(장 묶음): 2장(`ch2`)의 곁으로 판 둘(`chapter_wait_days` 3 · 7), `ch2.side_tales`에 더한다. 판2 `requires_flags` [`chain.tbound.1`].
    - 의뢰: `FixedScore`, `sets_flags`는 판1 `chain.<c>.1` · 마지막 판 `knot.<c>`, `excluded_flags`는 제 끝 표시(되돌이로 그날이 다시 와도 다시 서지 않게), `decline_returns` 0, 의뢰인 이름은 "연계 손님 F1"처럼 되풀이와 겹치지 않는 글, 상대는 없음(`OpponentData.new()`).
  - `Fixture.schedule()`은 연계를 넣지 않는다 — 지금 그것을 쓰는 테스트가 그대로 돌게. frame 모드만 `with_chains(Fixture.schedule(base, WALK_THRESHOLDS))`를 쓴다.

2040. **까닭 목록 — T238을 고쳐 씀**(2009): 새 파일 `tests/story_tables.gd`(연계 계획이 줄을 더하는 표 둘의 자리)의 `CROSSOVER := {}` — 이야기 id → `{"who": [의뢰인 이름 또는 상대 파일 이름], "decision": 결정 번호}`. T238 "장 · 연계 이야기에 선 되풀이 인물은 까닭 목록에 있다": 대상은 `chapter` 또는 `chain`이 빈 글이 아닌 이야기, 되풀이와 겹치는 인물이 그 이야기의 `who`에 없으면 떨어진다. `_overlap_errors(schedule, crossover)`로 표를 인자로 받는다. ① [실제] 0 ② [시험용] 0 ③ [어김] 의뢰인 · 상대가 겹치면 잡는다(지금 그대로) ④ [연계] `chain`만 있는 시험용 이야기의 겹침도 잡는다 ⑤ [허용] 같은 겹침을 표에 넣은 사본이 지난다 ⑥ [표] `CROSSOVER`의 이야기마다 실제 일정에 있고 적은 인물이 실제로 겹친다(낡은 줄을 잡는다 — 075에서는 표가 비어 서지 않는다).

2041. **조합 둘까지 — T404**(2010): `tests/story_tables.gd`의 `PAIRED := [[["first_blood.tres", "first_blood_poor.tres"], 813], [["throw_bet.tres", "throw_match.tres"], 813]]`(파일 이름 쌍은 정렬, 결정 번호). 단위 = 의뢰 파일, 단 `chain.*` · `knot.*` 끝 표시가 같은 파일들은 한 단위(결과로 가른 사본 — 2002 "사본은 의뢰 수에 세지 않는다"). 조합 열쇠는 T168의 `_combo_key`와 같은 꼴(조건 스크립트 이름 정렬 + 지정 부위 + 상대 파일). ① 한 열쇠에 단위 둘까지 ② 둘이면 그 쌍이 `PAIRED`에 있다 ③ 같은 연계의 단위끼리는 열쇠가 다르다(연계는 실제 일정의 `tales`에서 의뢰 경로 → `chain`). `_combo_errors(commissions, tales, paired)`로 받아 시험용 목록으로 ①②③의 어김과 사본 묶음을 본다.
- T168 ③은 전체 겹침의 판정(239~244줄의 `errs`)을 T404에 넘기고 INFO 줄과 네 의뢰의 단언(245~246줄)만 남긴다. T198 ②는 `PAIRED`에 있는 쌍을 건너뛴다. `chapter_tests`의 ④ · ⑤(장 의뢰 여덟은 누구와도 다름)는 **그대로** — 장의 얼굴 판은 짝을 두지 않는다(메인이 고름. 되돌리기 쉽다).

2042. **연계 · 문 칸의 데이터 규칙 — T403**: 실제 일정에서 ① `chain`은 빈 글이거나 `StoryLine.id_ok(chain, 24)` ② 연계의 판마다 의뢰의 `sets_flags`에 제 끝 표시가 정확히 하나(`chain.<c>.<n>` 또는 `knot.<c>`, c = 제 `chain`)이고 64자 안 ③ 연계마다 `knot.<c>`를 남기는 판(사본 포함)이 있다 ④ 장마다 `requires_knots`의 id가 일정의 연계 id이고 `requires_knots.size() <= min_knots`, `latest_day == 0 or latest_day >= min_day`, `min_knots >= 0`. 075의 실제 데이터에서는 ①~③이 서지 않고 ④는 다섯 장이 모두 0 · 빔으로 지난다. 시험용 사본으로 ①~④의 어김을 하나씩 잡는지 본다(검사가 빈 검사가 아님).

2043. **UI 장 `closing-story-knots`**: `ui_shots.gd`의 목록 끝에 하나. 일정은 `Fixture.with_chains(Fixture.with_texts(Fixture.schedule(실제, KNOT_SHOT_THRESHOLDS)))` — `KNOT_SHOT_THRESHOLDS`는 `SHOT_THRESHOLDS` 사본에 ch1 `min_knots` 2. 3일차 · 평판 20 · flags에 `knot.tfixed` → 폐점 카드가 "다음 장까지 — 평판 20/24 · 해낸 일 n/3 · 매듭 1/2". `run_ui_shots.ps1`: `$count` 146 → 147, `$storyShots`(wearhit)와 `$storyKinds`(`closing`)에 더한다. 다른 146장은 해시 SAME.

2044. **다른 세션과 겹침 · 알릴 것**(실행 전에 메인이 알림 — HANDOFF 1번과 보고서에, 070 · 071의 꼴):
- **규칙 세션의 파일**: `scripts/economy/tale_data.gd`(칸 `chain` 하나) · `scripts/economy/day_state.gd`(84줄 상한 · 878줄 `tales`) · `scripts/economy/closing.gd`(154줄 `tales`). 규칙 갈래가 그 줄을 고치고 있으면 메인이 먼저 묻고 차례를 맞춘다.
- **함께 쓰는 테스트 · 도구**: `tests/run_tests.gd`(목록 한 줄) · `tests/verify.ps1`(storygold 인자 한 줄) · `tests/ui_shots.gd` · `tests/run_ui_shots.ps1`(장 하나 — 수 147) · `tests/story_tests.gd`(T236 · T238) · `tests/sequel_tests.gd`(T168 ③) · `tests/stage6_tests.gd`(T198 ②). 규칙 갈래가 같은 파일에 덧붙이면 합칠 때 두 쪽 줄을 다 둔다.
- **규칙에 닿는 것**: 장의 문이 매듭 · 늦어도를 볼 수 있게 됐다(실제 값은 0 — 075c부터 움직인다). 저장 읽는 상한 1024. `StoryLine` · `TaleLine`의 판정은 그대로(`tale_line.gd` 0줄).
- R06(져 주기)과 파일이 겹치지 않는다. 결정 번호 2030~2045 · 테스트 T400~T404는 규칙 갈래의 1950~1999 · T352~T359와 겹치지 않는다.

2045. **커밋**: C0 계획(이 파일), C1 엔진(문 · 매듭 · 카드 · 상한) + T400~T402 · T236, C2 표와 데이터 규칙 테스트(T403 · T404 · T238 · T168 ③ · T198 ②), C3 걷기 도구, C4 UI 장, C5 문서. 커밋마다 verify의 해당 단계가 지나야 다음으로 간다.

## 새 테스트와 고쳐 쓰는 테스트

새 파일 `tests/chain_tests.gd`(T400~T404)를 `tests/run_tests.gd`의 목록(80~84줄) 끝에 더한다. 장 · 이야기 · 의뢰는 코드로 짓는다(`story_tests`의 `_chapters()` 꼴 또는 `Fixture`). 로드한 자원은 고치지 않는다(사본만).

| 번호 | 보는 것 | 커밋 |
|---|---|---|
| T400 | **매듭의 셈**(2031): 연계 둘 · 판 둘씩의 시험용 `tales`로 ① `knot.a`만 → `["a"]` ② 판 하나 `tale_closed.` → 그 연계 ③ `until_day` 10인 판1(끝 표시 `chain.a.1`): 9일 폐점 0, 10일 폐점에 끝 표시가 없으면 1, 있으면 0 ④ 결과로 가른 사본 둘이 같은 끝 표시를 남기면 한쪽만 있어도 "했다" ⑤ `chain`이 빈 이야기 · `tales`에 없는 연계의 `knot.x`는 세지 않음 ⑥ 받은 flags를 고치지 않음 · `knots == knotted().size()` · 정렬 | C1 |
| T401 | **문**(2032 · 2033 · 2034): ① M = 0이면 `tales` 있음 · 없음의 `on_close` · `progress`가 같은 답(`story_tests`의 `_chapters()` 꼴 장 다섯으로) ② `min_knots` 2 · R 없음: k 1 닫힘, 2 열림 ③ `min_knots` 2 · R [`b`]: a · c 맺음(k 1) 닫힘, a · b 맺음 열림 ④ `latest_day` 16: 15일 폐점(첫날 16)에 평판 · 해낸 · 매듭 · 플래그가 모두 모자라도 열림 · 14일 폐점 닫힘 ⑤ 2장 `latest_day` 30 · `gap_days` 6 · 1장 첫날 28: 29일 폐점(첫날 30) 닫힘, 33일 폐점(첫날 34) 열림 ⑥ 앞 장이 열려 있으면 늦어도도 안 엶 ⑦ `open_via`가 `gates` · `latest` · `""`를 돌려줌, 문이 차면 늦어도 날이어도 `gates` ⑧ 늦어도 열림도 `pick_branch`의 갈래로 굳음 ⑨ `progress`의 `knots` · `knots_need` · `latest_need`와, 매듭만 모자라면 `all_but_day` 거짓 · 날만 막으면 참 | C1 |
| T402 | **카드와 DayState 경로**(2034 · 2035): ① M > 0: 카드의 `progress`가 `PROGRESS_FMT % […] + PROGRESS_KNOT_FMT % [k, M]`, `all_but_day`면 `PROGRESS_DAY_KNOT_FMT` ② M = 0: 지금 글 그대로(`tales`를 넘겨도) ③ **DayState**: `Fixture.with_chains`가 든 일정에 ch1 `min_knots` 1(그 밖 문 0)을 두고 flags에 `knot.tfixed` · 하루를 폐점까지 → `story.open.ch1.`이 적힘(878줄이 `tales`를 넘기지 않으면 떨어진다) ④ 같은 일정에서 `knot` 없이 → 안 열림 | C1 |
| T403 | **연계 · 문 칸의 데이터 규칙**(2042) ①~④, 시험용 사본으로 어김 넷을 잡음 | C2 |
| T404 | **조합 둘까지**(2041) ①~③ + 사본 묶음, 실제 데이터 통과 · 시험용 목록으로 어김 셋을 잡음 · INFO로 둘인 열쇠의 수 | C2 |
| T236 | 같은 ID로 고쳐 씀(2036) | C1 |
| T238 | 같은 ID로 고쳐 씀(2040) — 이름 "인물 겹침: 장 · 연계 이야기의 되풀이 인물은 까닭 목록에 있다" | C2 |

## 작업 목록

구현은 Sonnet 구현자(커밋 묶음마다 새로). 지시문에 각 작업의 파일 · 함수 · 줄을 옮긴다. Edit로 작게, 고친 뒤 다시 읽지 않는다. 확인은 verifier(`tests/wait_turn.ps1 -Name story075`의 차례를 메인이 먼저 백그라운드로 받고 넘긴다 — 끝나면 `-Release`). 메인은 테스트를 직접 돌리지 않는다. playtester 걸음은 두지 않는다(창에서만 볼 것이 없다 — 카드는 UI 장이 본다).

**작업 0. 시작 전(C0 뒤, 코드 0줄)**
- 메인: 2044의 알림을 HANDOFF 1번에 적어 규칙 갈래에 알린다(`tale_data.gd` · `day_state.gd` · `closing.gd` · 함께 쓰는 테스트 일곱).
- 메인: 번호 다시 Grep(두 나무 `docs/` · `tests/`의 `20[3-4]\d\.` · `T40[0-4]`) — 차 있으면 위로 옮기고 이 계획의 번호를 고친다.
- verifier V0(지금 나무 — 견줄 바탕): ① `run_story_walk.ps1 -Mode base -Hands always,half,halfb,fail,failhurt -Days 42` ② `-Mode base -Hands declinekey -Days 42` — 출력을 스크래치의 `v0-score.txt` · `v0-decline.txt`(UTF-8)로 ③ `run_ui_shots.ps1 -Shots <스크래치>\ui075base`(146장 바탕) ④ `verify.ps1 -Only tests`의 `[Ns]`(tests 단계 초).
- 완료 확인: 파일 넷이 있고 ①②의 `RESULT: OK`, ③의 `UI SHOTS OK 146`.

**작업 1. 엔진(C1)** — 2031~2036
- `scripts/story/story_chapter.gd`: `gap_days`(19줄) 뒤에 `@export var min_knots := 0` · `@export var requires_knots: Array[StringName] = []` · `@export var latest_day := 0`(한 줄 주석씩 — 결정 2032 · 2033).
- `scripts/economy/tale_data.gd`: 끝(20줄 뒤)에 `@export var chain: StringName = &""`(연계 id, 24자 · `[a-z0-9_]` — 2002).
- `scripts/story/story_line.gd`:
  - 새 상수 `KNOT_PREFIX := "knot."` · `CHAIN_PREFIX := "chain."`.
  - 새 공개 함수 `knotted(flags, tales, day)` · `knots(flags, tales, day)`(2031), `open_via(flags, chapters, day, reputation, tales := [])`(2033) — "문 · 끝 · 읽기" 절(111줄 아래).
  - `on_close`(129줄) · `progress`(182줄)에 `tales := []`. `on_close`는 `open_via(...) != ""`로, `progress`는 2035의 칸 셋과 매듭이 든 `all_but_day`.
  - 안쪽: `_knots_toward(chapter, knotted) -> Vector2i(k, M)`(2032), `_latest_need(flags, chapters, at) -> int`, `_gates_pass`(241줄)에 `tales`를 받아 매듭을 더함, `_tale_done(tale, flags)`(③의 끝 표시 — 의뢰와 짝의 `sets_flags`).
- `scripts/economy/day_state.gd`: 84줄 `FLAG_READ_LIMIT := 1024`, 878줄 `StoryLine.on_close(flags, schedule.chapters, day_number, reputation, schedule.tales)`. 그 밖 0줄.
- `scripts/story/story_text.gd`: 14 · 15줄 아래에 `PROGRESS_KNOT_FMT` · `PROGRESS_DAY_KNOT_FMT`, `closing_card`(81줄)에 `tales := []`, 118~124줄이 `progress(..., tales)`와 2035의 글.
- `scripts/economy/closing.gd`: 154줄 끝에 `day.schedule.tales`.
- `tests/chain_tests.gd`(새 — T400~T402) · `tests/run_tests.gd`(목록 끝 한 줄) · `tests/story_tests.gd` T236(736~848줄, 2036).
- 완료 확인(verifier V1): `verify.ps1 -Only tests,storygold`가 OK(`story golden SAME`), `run_story_walk.ps1 -Mode base -NoStory -Hands calm,hurt,decline`이 `nostory golden SAME`. 메인이 `git diff --stat -- data tests/golden`이 비었음을 본다. `scripts/`의 호출처 Grep(`StoryLine.on_close(` · `closing_card(` · `StoryLine.progress(`)이 위의 셋뿐임을 구현자가 보고.

**작업 2. 표와 데이터 규칙 테스트(C2)** — 2040 · 2041 · 2042
- `tests/story_tables.gd`(새 — `extends RefCounted`, `CROSSOVER` · `PAIRED`, 한 줄 주석: 연계 계획이 줄을 더하는 자리 · 결정 2009 · 2010).
- `tests/story_tests.gd`: T238(46줄 이름, 970~1010줄) — `_overlap_errors(schedule, crossover)`와 ①~⑥.
- `tests/chain_tests.gd`: T403 · T404.
- `tests/sequel_tests.gd`: 239~244줄의 겹침 판정을 지우고(INFO 줄은 둔다) 주석 한 줄 "전체의 겹침은 T404(결정 2041)", `OLD_PAIRS`(37줄)는 `story_tables.gd`의 `PAIRED`로 옮겼으니 지운다.
- `tests/stage6_tests.gd`: T198 ②(198~202줄)에서 `PAIRED`의 쌍을 건너뜀.
- 완료 확인(V2): `verify.ps1 -Only tests` OK, T403 · T404 · T238의 INFO 줄(둘인 열쇠의 수 = 2, 까닭 표 0줄)을 보고에 옮김.

**작업 3. 걷기 도구(C3)** — 2037 · 2038 · 2039
- `tests/story_fixture.gd`: `chapters()`(26~46줄)가 세 칸을 읽음, 새 `with_chains()`(2039).
- `tests/story_walk.gd`: `BANDS` · `END_LIMITS` · 새 `END_LOWER`(16~22줄), `WALK_THRESHOLDS`(29~35줄), `band_key`(548줄)에 `fail` · `failhurt` → `fail`, `frame_schedule`(373줄)이 `Fixture.with_chains(...)`, `_play`(209줄)이 `book`에 손으로 짠 판의 수와 선 이야기 id를 적음, `walk`(247~317줄)의 줄 사전에 2037의 칸, `_frame_close`(476줄)에 `via`와 `progress(..., schedule.tales)`, `blocked`(629줄)에 `tales`와 매듭 모자람, 새 함수 `bandend_lines` · `knot_lines` · `via_lines` · `ratio_lines` · `gap_line` · `queue_line` · `chain_lines` · `money_lines`.
- `tests/story_walk_main.gd`: 점수 손마다(125~138줄) `band_lines` 뒤에 `bandend_lines`, `walksum` 뒤에 나머지 일곱을 `print`. `story_walk_lines` · `story_digest_lines`(골든)에는 넣지 않는다. `half_pair_lines`의 엔딩 한도는 새 `END_LIMITS["half"]`.
- `tests/run_story_walk.ps1`: 59줄 거름을 `'^(walk|walksum|walkchap|band|bandend|walkknot|walkvia|walkratio|walkgap|walkqueue|walkchain|walkmoney|firstseen|digest|INFO),|…'`로, 머리 주석에 새 줄 · frame `-Days 100` 한 줄(ASCII만).
- `tests/verify.ps1`: 93줄 `storygold = @('-Mode', 'base', '-Hands', 'always', '-CheckGolden', '-Days', '42')`, 92줄 주석에 "(plan 075: -Days 42 explicit; 075b moves the default)".
- 완료 확인(V3):
  1. `verify.ps1 -Only storygold` → `story golden SAME`. `-Mode base -NoStory -Hands calm,hurt,decline` → `nostory golden SAME`.
  2. 작업 0의 ① · ②를 다시 돌려 `v3-score.txt` · `v3-decline.txt`. **기계로 견줌**(Compare-Object): `walk,` · `walksum,` · `walkchap,` · `firstseen,` 줄이 V0과 같다. `band,` 줄은 칸 수(쉼표 수)가 같고 값만 다르다(2038 — 실제 일정은 EARLY가 예상). 새 머리 줄은 V3에만 있다.
  3. `run_story_walk.ps1 -Mode frame -Days 100 -Hands always,half,halfb,fail,failhurt,declinekey` → `RESULT: OK`. 손마다 `walkchain`이 `tbound` · `tfixed` 둘, `walkmoney` 열넷, `walkgap` · `walkqueue` 하나, 열린 장마다 `walkvia` 하나, `bandend` 줄이 band 손마다 하나. 기대(어긋나면 줄을 보고서에 옮기고 까닭 — 문의 셈은 T401이 지킨다): always의 마지막 `walkknot`이 2이고 `walkvia`가 모두 `gates`, fail의 `walkvia`에 `latest`가 하나 이상, 어느 손도 3장이 `tbound`의 매듭 날 앞에 열리지 않음(`walkchain`의 매듭 날 < `walkchap`의 ch3 첫날).
  4. **실행 시간**(로드맵 303줄): 아래 넷을 따로 돌려 초를 잰다(`Measure-Command` 또는 앞뒤 시각) — ⓐ `-Mode base -Days 100 -Hands always,half,halfb,fail,failhurt` ⓑ `-Mode base -Days 100 -Hands declinekey` ⓒ `-Mode only5 -Days 100 -Hands ch5lose,ch5losedecline,ch5worst` ⓓ 3번의 frame. 초와 각 `RESULT`를 보고서에 표로. 판정이 아니라 075b가 verify에 무엇을 넣을지 고르는 근거다.

**작업 4. UI 장(C4)** — 2043
- `tests/ui_shots.gd`: `KNOT_SHOT_THRESHOLDS`(1284줄 `SHOT_THRESHOLDS` 아래), 새 `_closing_story_knots()`(1395줄 `_closing_story_progress` 꼴 — 일정만 2043의 것, 카드 글이 "매듭 1/2"를 담지 않으면 `push_error`), 목록 끝(150줄 뒤)에 `["closing-story-knots", _closing_story_knots]`.
- `tests/run_ui_shots.ps1`: 78줄 `$count = 147`, 12줄 아래 머리 주석 한 줄(147 shots), `$storyShots`(215~220줄) · `$storyKinds`(281~296줄)에 한 줄씩.
- 완료 확인(V4): `run_ui_shots.ps1 -Shots <스크래치>\ui075 -Baseline <스크래치>\ui075base` → `RESULT: OK (UI SHOTS OK 147 …)`, `HASH SAME 146 DIFF 0 NEW 1 GONE 0`. 새 장의 눈 판정(글이 판 안 · 줄바꿈 · 잘림 없음)은 `storyfit` 줄이 기계로 본다. 메인은 장을 Read하지 않는다 — 사용자에게 보여 줄 때만 `start`.

**작업 5. 문서 · 전체 확인(C5)**
- verifier V5: `verify.ps1`(기본 단계 전부) → `VERIFY: OK`, 단계별 초를 V0의 tests 초와 함께 보고.
- `docs/DECISIONS.md` 끝에 "계획 075" 절(2030~2045 요약 + 실행 줄), `docs/rules/commissions.md` 46줄 근처(장의 문 조건에 매듭 · 늦어도 · 연계 칸 `chain`과 끝 표시 — 2002 · 2031~2033), `docs/rules/workflow.md` 25줄 근처 확인 도구 표(걷기의 새 머리 줄 여덟 · frame `-Days 100` · storygold `-Days 42`), `docs/PROGRESS.md` 끝, 보고서 `docs/reports/075-story-frame.md`(실행 시간 표 · V3의 견줌 · 기대와 다른 줄), `docs/HANDOFF.md` 1번 "다음은 075b"(같은 번호의 덧계획 — 컨텍스트가 200k 이상이면 이 커밋 자리에서 끊고 `/clear`를 청한다).
- 완료 확인: 위 파일이 커밋에 들고, 보고서에 10장 형식 다섯 칸.

## 위험

- **R1 빈 `tales`가 매듭 장을 조용히 막는다**(2034): 기본 인자라 넘기는 것을 잊어도 컴파일이 된다. T402 ③이 DayState 경로를, 작업 1의 호출처 Grep이 `scripts/`를 본다. 걷기는 작업 3이 넘긴다.
- **R2 띠를 바꾸면 실제 일정의 `band` 판정이 EARLY로 보인다**(2038): 예상이다. 보고서 첫머리에 적어 075c 전의 걷기 줄을 잘못 읽지 않게 한다.
- **R3 조합 검사를 T404로 옮기며 느슨해진다**(2041): T168 ③ · T198 ②가 받던 것을 T404의 `PAIRED`가 같은 세기로 받는다(표 밖의 겹침은 여전히 떨어진다). V2에서 T404의 실제 데이터 INFO(둘인 열쇠 2 = `PAIRED` 둘)로 확인한다.
- **R4 규칙 세션과의 겹침**(2044): 세 파일이 한두 줄씩. 커밋 경계마다 공용 나무에 규칙 갈래의 변경이 들었는지 보고, 들었으면 V1 · V2를 다시 받는다.
- **R5 100일 걷기가 길다**: 작업 3의 4번이 잰다. verify에는 넣지 않는다(075b가 고른다).

## 사용자에게 물을 것

없음. 카드의 글(2035)과 새 띠의 fail 열쇠(2038)는 메인이 대신 고르는 범위이고 값만 바꾸면 되돌린다.

## 검토

- 판정 · 규칙(장의 문 · 늦어도 · 매듭의 셈)과 일정의 띠가 걸린다 — **design · tech 둘 다**.
- design에 볼 것: 2032의 k/M가 카드에서 읽히는가, 2033 늦어도가 모든 문을 건너뛰는 것, 2035의 글, 2041의 "장 의뢰는 짝 없음".
- tech에 볼 것: 골든 SAME의 근거(기존 줄의 칸 0 변경 — 2037의 칸은 사전에만), 2034의 기본 인자, T402 ③의 판별력, 작업 3의 견줌 방법, 2039 fixture가 불러온 자원을 고치지 않음.
- **검토 1회차(v1)**: design APPROVE · tech APPROVE, 차단 없음. 비차단(실행에 옮김): tech — `with_chains()`는 지은 TaleData 넷을 `built.tales`에 append한다(`tbound` 둘은 `chapter = &"ch2"` · `chapter_wait_days` 3 · 7), `ui_shots.gd`의 `_story_day`(1305줄)가 `_story_schedule()`에 묶여 있어 2043의 장은 일정을 받는 인자나 도우미가 필요, V3 2번의 `band,` 줄은 짝 견줌 아닌 꼴(쉼표 수)만, 100일 실행은 timeout 600000. design — `requires_knots`가 남으면 카드가 "1/2"로 보이는 경우의 귀띔 줄은 실제 장에 R을 처음 넣는 연계 계획(076~)이 카드 글과 함께 정한다.
