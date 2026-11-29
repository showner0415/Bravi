# 계획 065: 이야기의 틀 — 장 데이터 · 문의 래치 · 장의 손님이 서는 자리 · 걷기 도구

- 버전: v2 (2026-11-30. 1회차 검토 — 디자인 APPROVE · 기술 REVISE(T1 · T2) — 의 반영과 비차단 둘의 받아들임. 끝의 "검토 대응(1회차)"과 "v1 → v2 바뀐 것". 앞의 판: v1)
- 개발 단계: 9장의 새 단계가 아니다. 메인 스토리 묶음(계획 064 v3.1, 커밋 `ff35a66` — 6단계의 결을 잇는 콘텐츠 묶음)의 첫 계획이다. 화면은 065a, 실제 장 다섯의 이야기 · 의뢰 · 인물은 066부터다.
- 가지: `stage6-content`(끝 `ff35a66`). 번호: 결정 1581~1599, 테스트 T231~T239(T229 · T230은 063, 규칙 세션은 T340대 · 결정 1480~1519). **실행 전에** 두 나무 `C:\godot\bravi` · `C:\godot\bravi-r02b`의 `docs/DECISIONS.md`(줄 머리 `^158[1-9]\.|^159\d\.`)와 `tests/`(`"T23[1-9]"`)를 Grep해 비어 있음을 확인한다(이 나무는 2026-11-30에 둘 다 비어 있음을 봤다).
- 위임: 묶음 안의 작은 것은 메인이 대신 고른다(사용자 답 U8). 이 계획에서 메인이 고를 것은 문턱 값(결정 1570)과 결정 1580의 (가) · (나)이고, 작업 6의 걷기 표로 고른다(결정 1593).

## 1. 근거

- 나눔: `docs/plans/064-main-story-roadmap.md` v3.1 — 차례 표의 065 줄, 결정 1543(문의 래치) · 1544(장의 손님의 자리) · 1545(거절의 길) · 1546(`success_flags`) · 1547(평판 + 해낸 수) · 1549(화면 — 065a) · 1550(저장의 새 칸 0) · 1570(목표 띠 · 먼저 만난다) · 1571(5장의 다시 청함) · 1573(표시 예산 83 · 읽는 상한 256 · 길이 · 글자 규칙) · 1574(갈래는 문이 열릴 때 굳는다) · 1575(뜸 2일 · 장의 손님이 선 날 · 같은 상대) · 1577(이야기 목록 하나 · 첫날 셈) · 1579(곁 이야기의 첫날과 자리) · 1580(조건이 찼는데 `min_day`가 막는 날). 사용자의 기준 글은 `docs/story/premise.md`(진행 조건 = 평판 + 해낸 의뢰의 수).
- 원칙(2장): 5 데이터 주도 — 장은 `.tres` 하나와 목록 한 줄로 는다. 1 · 4는 이 계획이 건드리지 않는다(결투 0줄).
- 읽은 코드(이 계획의 전제):
  - `TaleLine`(`scripts/economy/tale_line.gd`): `from_day`를 읽는 곳은 `is_unfinished`(67 · 73행) · `on_close`(150) · `waiting`(167) · `_candidates`(277 · 287의 차례) 다섯이다. 첫날의 자리는 그날의 목록이 정한다(목록에 없는 이야기는 첫날에 서지 못한다). `build(base, tales, flags, day, duels, per_day)`는 다시 온 이야기를 하루 `per_day`(지금 1)까지, 마감 날의 이야기는 따로 끼운다. 끼운 이야기는 `_place`가 둘째~셋째의 지키지 않는 자리에 넣고 밀린 손님을 결투 수 자리 뒤로 보낸다(손님 수는 그 꼴로 늘거나 그대로다).
  - `DayState`(`scripts/economy/day_state.gd`): `finish_duel`(634~) — `sets_flags` → `TaleLine.on_settle`; `decline`(600~) — `TaleLine.on_decline`; `_enter_closing`(754~) — `_mark_injury_lost` → `TaleLine.on_close` → 요약. 저장은 폐점의 `saved_state()`(`flags` 포함)이고 `_clean_flags`가 **64개까지** 읽는다(568행). `_line_for`가 `TaleLine.build`를 부른다. `tip_floor`는 70(`data/economy_rules.tres`), "해냄"은 충족도 > `tip_floor`(`ReputationRules.settle_items` 114행과 같은 셈).
  - `DaySchedule`(`scripts/economy/day_schedule.gd`): `days` · `tales` · `loop_from`.
  - `Commission`(`scripts/commission/commission.gd`): `evaluate`는 조건의 평균, `spares_injury_duel`은 조건에 묻는다. `success_flags`는 없다.
  - 64를 박은 테스트 셋: `tests/pair_tests.gd:503`(70개 → 64), `tests/tale_tests.gd:284` · `tests/week2_frame_tests.gd:940`(가능한 플래그 수 ≤ 64).
  - 기존 걷기: `tests/tale_tests.gd`의 `_walk` · `_play`(T308)는 `TIME_UP` · `PLAYER_DEFEATED` 기록으로 실제 조건이 채점한다 — 점수를 손이 고르지 못한다.
- **R05a 합침을 기다리지 않는다**(결정 1581 — 064의 "065는 R05a 합침 뒤"(결정 1551 · 차례 표)와 다른 메인의 판단): R05a(가지 `r05a-habits`)가 고치는 것은 `scripts/ai` · `scripts/duel` · `commission_select` · `duel_hud` · `tests/duel_stats.gd` · `duel_bots.gd` · `feel_shots` · `habit_tests` · `run_tests.gd` · `style_tests.gd`이고, 이 계획이 고치는 `scripts/economy` · `day_state` · `commission.gd` · `save_store`(고치지 않음)와 겹치지 않는다. 겹치는 파일은 `tests/run_tests.gd`의 목록 줄 하나이고, 걷기 도구는 `duel_stats.gd`를 고치지 않고 새 파일로 둔다. 또 이 계획의 걷기는 손이 점수를 정해 주므로(결정 1591) 결투의 난이도 — R05a의 버릇 — 에 기대지 않는다. 장의 의뢰 값(066~071)을 R05a 나무에서 재고 RM으로 다시 재는 것(결정 1551 · 1576)은 그대로다.

## 2. 목표와 범위

확인할 결과:

1. **틀이 선다**: `StoryChapter`(`.tres`)와 `DaySchedule.chapters` 한 줄로 장을 더하면, 폐점에 조건(평판 · 해낸 수 · 날 · 앞 장)을 보고 문이 열리고, 다음 아침 그 장의 열쇠 손님이 줄의 머리에 서고, 맡아 정산하거나 끝내 돌려보내면 장이 끝나고, 5장 꼴(`retry_limit`)은 진 판 뒤 다시 청해 온다. 표시는 `flags`의 글뿐이다(저장의 새 칸 0, `SAVE_VERSION` 1).
2. **지금 게임은 글자까지 그대로다**: 실제 `data/day_schedule.tres`의 `chapters`는 비어 있고, 이야기 스물둘은 `chapter`가 비어 있다. 기존 테스트 251개 · 스모크 · 이벤트 골든 36줄 · UI 찍기 88장의 해시가 같고, 실제 일정을 42일 걸은 줄 다이제스트(결정 1592)가 코드 앞과 같다.
3. **걷기 표가 문턱을 정한다**: 시험용 장 다섯(곁 이야기 셋)으로 손 넷(늘 해냄 · 반반 · 늘 못 해냄 · 열쇠를 늘 거절)이 42일을, 5장 손 셋이 5장만을 걷고, 장이 열리는 날을 결정 1570의 띠에 견준다. 메인이 그 표로 문턱 값과 결정 1580의 (가) · (나)를 고르고 결정으로 남긴다(066~071이 장 파일에 옮긴다).
4. **데이터 규칙이 테스트로 선다**: 먼저 만난다(1570) · 인물 겹침(1559) · 길이와 글자(1573) · 장 이야기의 칸(결정 1596) · 최악 표시 예산의 왕복(1573).

범위 밖: 화면 전부(첫머리 글 판 · 폐점의 이야기 줄 · 카운터 꼬리표 · 처음 화면의 장 이름 · 갈래 문단을 끼운 사연 · `story.prologue`를 적는 일 — 065a), 실제 장 · 의뢰 · 인물 · 그림(066~), 궂은일 둘의 `success_flags`(068), 결투 · AI · 조건 스크립트(0줄), `closing.gd` · `counter.gd` · `title.gd` · `save_store.gd`(0줄).

## 3. 설계 결정

**1581. 시작 나무**: 1절 끝 줄. 실행 전 메인이 `C:\godot\bravi-r02b`에서 `git diff --stat stage6-content...r05a-habits`로 이 계획이 고칠 파일(4절 표)이 R05a에 없음을 다시 본다. 겹치면(예상: `tests/run_tests.gd` 한 줄) 보고에 적고 합칠 때 메인이 손으로 잇는다.

**1582. 자리와 꺼짐**:
- 새 스크립트는 `scripts/story/`에 셋 — `story_chapter.gd`(`class_name StoryChapter`, Resource) · `story_branch.gd`(`class_name StoryBranch`, Resource) · `story_line.gd`(`class_name StoryLine`, RefCounted, 정적 함수만 — `TaleLine`의 꼴). 이름 셋은 `scripts/`에 없음을 Grep했다. 장 파일의 자리는 `data/story/chapter_NN.tres`(066부터).
- 장의 목록은 **`DaySchedule.chapters: Array[StoryChapter]`**(이야기 목록과 같은 자원 — 결정 1577의 "목록 하나"를 장에도). 목록의 차례가 장의 차례다.
- 이야기가 켜져 있고(`_tales_on()` — 이야기 목록이 있고 `tale_returns_per_day > 0`) `chapters`가 비지 않았을 때만 장이 돈다(`DayState._story_on()`). 꺼져 있으면 `story.` 표시를 하나도 적지 않는다 — 실제 데이터는 이 계획 내내 꺼져 있다(목표 2). 되돌리기: 목록을 비우면 꺼진다.

**1583. 표시의 꼴**(1543 · 1550 · 1573을 잇고, done의 꼬리 하나를 더한다):
- 열림: `story.open.<장 id>.<첫날>.<갈래>` · 다시 청한 뒤 `story.open.<장 id>.<첫날>.<갈래>.<진 횟수>`(1 이상).
- 끝남: `story.done.<장 id>.<첫날>.<끝>.<해낸 수>` — 끝은 `kept` · `failed` · `declined`, **끝의 꼬리 `<해낸 수>`는 064에 없던 것**이다(그 장이 끝난 순간의 해낸 수 — 결정 1584의 "앞 장 끝 뒤에 해낸 수"를 셀 자리). 장마다 표시는 늘 하나(open을 done으로 바꿔 적는다).
- 해낸 수: `story.tally.<n>` 하나(바꿔 적는다, 9999에서 멈춘다). 없으면 0.
- 가장 긴 꼴: `story.done.<24>.<9999>.declined.<9999>` 54자 · `story.open.<24>.<9999>.<8>.<9>` 51자 — 64 안. 글자 규칙: 장 id · 갈래 id · 이야기 id는 `[a-z0-9_]`(점 없음).
- 읽는 쪽은 `StoryLine`의 파서 하나다(`state(flags, chapter_id)` → `{state, first, branch, losses, end, done_at}`). 같은 장의 표시가 둘 이상이면(손으로 고친 저장) done을 믿고 open은 버리고 읽는다 — T232.

**1584. 문의 셈**(1547 · 1568 · 1570을 셈으로 정함. `StoryLine.on_close(flags, chapters, day, reputation)`):
- 폐점에 들어설 때 한 번, 목록의 차례로 **아직 열리지 않은 첫 장 하나만** 본다(그 앞 장이 모두 done일 때만. 첫 장은 앞 장이 없다). 한 폐점에 문은 많아야 하나다.
- 그 장의 조건이 모두 차면 `story.open.<id>.<day + 1>.<갈래>`를 적는다. 조건(장의 칸):
  - `min_reputation`: 폐점의 지금 평판(그날의 정산이 다 든 값) 이상.
  - `min_done`: **앞 장이 끝난 뒤에 해낸 수**(= 지금 해낸 수 − 앞 장 done의 `<해낸 수>`. 첫 장은 지금 해낸 수) 이상. 064의 초안 "해낸 일 +5"가 이 뜻이다. 절대 누적으로 두면 반반 손이 장마다 두 배씩 늦어 띠(1570)를 못 맞춘다 — 그래서 상대 셈이고, 그 값을 남기려고 done에 꼬리를 둔다.
  - `min_day`: 첫날(`day + 1`)이 이 날 이상. 값은 "먼저 만난다"가 정한다(1570).
  - `gap_days`: 첫날이 **앞 장의 첫날 + `gap_days`** 이상(앞 장 done 표시의 첫날 — 끝난 날은 표시에 없다). 문은 앞 장이 끝난 날의 폐점보다 먼저 보지 않으니, 첫날은 늘 앞 장이 끝난 다음 날 이후다.
  - `requires_flags`: 모두 있어야 한다(지금 쓰는 장 없음 — 칸만).
- 갈래(1574): `branches`의 차례로 처음 맞는 하나의 `id`. `StoryBranch`의 칸 — `id`(8자 안) · `requires_flags`(모두 있어야) · `after_chapter` + `after_end`(그 장의 done의 끝이 이것이어야, 빈 `after_end`는 아무 끝) · `paragraph`(글). 입력(플래그 수 + 앞 장 하나)은 둘까지, 갈래는 셋까지(T239). 아무것도 맞지 않거나 `branches`가 비면 갈래 id `base`.
- 되돌리기 쉽다: 셈은 `StoryLine` 한 함수이고 값은 장 파일의 칸이다.

**1585. 장 이야기의 첫날 — 이야기의 칸 둘**(1577 · 1579를 잇고 자리를 바꾼다):
- `TaleData`에 `chapter: StringName`(장 id)과 **`chapter_wait_days: int`**(0이면 열쇠 — 장의 첫날, 1 이상이면 곁 이야기 — 장의 첫날 + 이 값)를 둔다. 064는 곁의 뜸을 `StoryChapter.side_wait_days`에 두었지만, 이야기에 두면 `TaleLine`이 **장 목록 없이 `flags`와 이야기만으로** 첫날을 센다 — `is_unfinished` · `on_decline` · `waiting` 등 지금 함수의 꼴과 부르는 곳(DayState · 테스트)이 그대로다(장 목록을 실을 인자가 늘지 않는다). 시험용 장과 066~의 곁 이야기는 2(임시)를 쓴다.
- `TaleLine.first_day(tale, flags) -> int`: `chapter`가 비면 `from_day`. 있으면 `StoryLine.chapter_first_day(flags, chapter)`(open 또는 done의 첫날, 없으면 0) + `chapter_wait_days`, 장 표시가 없으면 **0(서지 않음)**. 다섯 곳(1절)의 `from_day`를 이 함수로 바꾼다. 0이면 `is_unfinished`가 거짓이다.
- `StoryChapter.key_tale` · `side_tales`(이야기 id)는 그대로 두고(장이 제 이야기를 안다 — 065a · 072가 읽는다), 두 쪽이 맞는지는 T239가 본다.
- `chapter`가 빈 이야기 스물둘은 `first_day == from_day`라 0줄 다르게 돈다(T231 · 기존 tale_tests 전부).

**1586. 줄의 자리**(1544 · 1555 · 1575 · 1579를 `TaleLine.build`의 차례로):
1. 지금처럼 바탕을 거르고(`base_for`), 후보를 고른다(`_candidates`).
2. **열쇠의 첫날**(열쇠 이야기 — `chapter_wait_days == 0` — 의 `first_day == day`이고 아직 안 한 이야기)이 있으면 그날을 "장의 손님이 선 날"로 친다. 그날은 다시 온 이야기의 몫(`per_day`)을 0으로 보고(마감 날의 이야기는 그대로 끼운다), 후보를 지금처럼 끼운 뒤 마지막에 열쇠를 줄의 **머리**에 넣는다. 다만 그때 줄의 머리가 **오늘이 마감인 이야기**면 둘째에 넣는다.
3. 열쇠를 넣을 때 같은 의뢰인의 다른 자리(되풀이 손님이든 아직 안 한 이야기든)는 그날 줄에서 뺀다(1555 "장의 손님이 먼저"). 뺀 이야기는 지금 규칙으로 다른 날 선다(첫날이면 `on_close`가 `tale_missed`).
4. 열쇠가 머리에 들어가 결투 수 자리 밖으로 밀린 목록의 이야기는 지금 규칙대로 다시 선다(새 규칙 없음 — 1544).
5. **곁 이야기**(1 이상)와 열쇠의 다시 옴(거절 뒤 · 첫날을 못 만남)은 장의 손님이 아니라 다시 온 이야기의 몫이다. `_candidates`가 곁 이야기는 `day >= first_day`(첫날 포함), 열쇠 · 목록의 이야기는 지금처럼 `day > first_day`로 받는다. 차례 열쇠의 첫 칸을 셋으로 — 0 마감 날 · 1 첫날의 곁 이야기 · 2 그 밖(지금의 1) — 나눈다(목록의 이야기들끼리의 차례는 그대로).
6. `build`의 돌려주는 사전에 `"chapter": PackedStringArray`(오늘 머리에 선 열쇠의 이야기 id)를 더한다. DayState는 그것을 `chapter_guest_ids()`로 읽게 둔다(065a의 꼬리표가 쓴다).
- 손님 수: 끼운 손님과 같은 꼴이다 — 기준 손님 수가 있는 날은 그대로(줄 끝의 되풀이 손님 하나가 빠진다), 목록이 다 오는 날은 +1. T308의 불변식(`count ≤ base + 1`)과 같다.

**1587. 해냄과 결과의 표시**(1546 · 1547): `finish_duel`에서 `success := int(result["score"]) > settle_rules().tip_floor`(평판의 "해냄"과 같은 셈). 차례: `sets_flags` → `success`면 `Commission.success_flags`(새 칸, 비면 0줄 — 장이 꺼져 있어도 선다) → 장이 켜져 있고 `success`면 해낸 수 +1 → `TaleLine.on_settle` → `StoryLine.on_settle`. 돌려보내기 · 못 해냄은 세지 않는다. 결과 사전에 `"success": bool`을 싣는다(화면은 아직 읽지 않는다).

**1588. 장이 끝나는 때**(1543 · 1545 · 1571):
- `StoryLine.on_settle(flags, chapters, tale_id, success, day)`: 열린 장의 열쇠를 정산했으면 — 해냄이면 `kept`, 못 해냄이고 진 횟수 < `retry_limit`이면 `story.open.<id>.<day + retry_wait_days>.<같은 갈래>.<진 횟수 + 1>`(장은 열린 채), 그 밖이면 `failed`. done에는 그때의 해낸 수(이 판의 +1이 든 값)를 꼬리에 적는다. 곁 이야기 · 장 밖 이야기는 아무것도 하지 않는다.
- `StoryLine.on_decline(flags, chapters, tale_id)`: `TaleLine.on_decline` 뒤에 부른다. 열린 장의 열쇠가 그 돌려보냄으로 `tale_closed`가 됐으면 `declined`. 아직 더 찾아오면(`tale_later`) 장은 열린 채다.
- 다시 청한 판의 첫날에 열쇠는 다시 "장의 손님"으로 머리에 선다(1586의 2). `TaleLine.on_settle`이 `tale_later`를 지웠으니 "두 번 더 온다"가 다시 선다(1571의 의도).
- `StoryLine.finished(flags, chapters)`(마지막 장이 done)와 `ending(flags, chapters)`(그 끝)는 072가 쓰고, 이 계획은 걷기 표의 "엔딩 날"에만 쓴다.

**1589. 화면에 넘길 읽기**(065a가 쓴다 — 이 계획은 만들고 테스트만 한다): `StoryLine.progress(flags, chapters, day, reputation)` → 다음 장의 `{chapter, reputation, reputation_need, done, done_need, day_need, all_but_day}`(평판 · 해낸 수는 찼고 날 · 뜸만 막으면 `all_but_day` 참 — 결정 1580의 셈) 또는 빈 사전, `StoryLine.paragraph(chapter, flags)`(굳힌 갈래의 문단, 다시 청한 판이면 `retry_paragraphs[진 횟수 − 1]`), `closing_summary()["story_opened"]`(그 폐점에 열린 장 id, 없으면 빈 글). `StoryChapter`의 글 칸은 `title` · `prologue_text` · `prologue_resume_text`(064 차례 표의 칸 — 목록의 첫 장만 쓴다, T239)이고, 사건 글 · 조례 형편 한마디의 칸은 065a가 더한다.

**1590. 읽는 상한 256**(1573): `DayState`에 `const FLAG_READ_LIMIT := 256`(한 표시 64자는 그대로), `_clean_flags`가 그것을 쓴다. 64를 박은 테스트 셋(1절)을 고친다 — `pair_tests.gd:503`은 300개 → 256, 두 예산 테스트의 개수 상한은 `DayState.FLAG_READ_LIMIT`(길이 64는 그대로). 내려간 빌드가 새 저장을 읽으면 뒤 표시를 잃는다 — 받아들인다(보고서에 적는다).

**1591. 걷기 도구는 새 파일 셋이고 따로 도는 프로세스다**:
- `tests/story_walk.gd`(도우미 — `extends RefCounted`, 정적 함수: 날을 걷기 · 줄 다이제스트 · 처음 서는 날 셈 · 손), `tests/story_walk_main.gd`(`extends SceneTree` 러너), `tests/run_story_walk.ps1`(인자 `-Mode base|frame|only5`, `-Hands always,half,…`, `-Days 42`, `-WriteGolden`, `-Godot`. 줄 `walk,` · `walkchap,` · `walksum,` · `band,` · `firstseen,`과 끝 줄 `RESULT: OK`). `duel_stats.gd` · `duel_bots.gd` · `run_duel_stats.ps1`은 건드리지 않는다. `verify.ps1`에 단계를 더하지 않는다(재는 도구 — 메인이 필요할 때 verifier에게 맡긴다).
- **점수를 손이 정한다**: 러너만 `StoryWalk.install_hand(hand)`를 불러, 걷기에 닿는 모든 의뢰(일정의 날 목록 · 짝 · 이야기 · 시험용 장)의 `conditions`를 `WalkScore` 하나로 바꿔 끼운다. `WalkScore.evaluate`는 손이 그 판 앞에 정한 점수를, `spares_injury_duel`은 원래 조건의 답을 돌려준다(부상의 셈이 그대로이게), `explain`은 빈 목록. 불러온 자원을 고치는 일이라 **러너의 프로세스에서만** 한다 — 테스트(T231 등)는 부르지 않는다(함수 머리 주석 한 줄과 인자로 러너의 토큰 `&"runner"`를 받지 않으면 아무것도 하지 않는다).
- **기록 손과 점수 손은 같은 프로세스에서 돌지 않는다**(기술 T1의 (가)): 기록 손(`calm` · `hurt` · `decline` — 1592)은 실제 조건으로 채점되어야 하므로, 기록 손을 걷는 실행은 `install_hand`를 한 번도 부르지 않는다. 러너는 `-Hands`에 기록 손과 점수 손이 섞이면 걷지 않고 `RESULT: FAIL (record and score hands in one run)`로 끝난다. `-WriteGolden`은 기록 손만 받는다(`-Hands`를 주지 않으면 기록 손 셋, 점수 손을 주면 같은 FAIL). 점수 손은 따로 부른 실행에서 돈다(작업 1 · 6의 명령이 둘로 갈린다).
- **원래 조건은 한 번만 잡는다**: `install_hand`는 처음 부를 때 의뢰마다 원래 `conditions`를 도우미 안의 사전(의뢰의 `get_instance_id()` → 원래 배열의 사본)에 한 번 잡아 두고 `WalkScore` 하나로 바꾼다. 같은 프로세스에서 손을 바꿔 다시 부르면 이미 잡힌 의뢰는 다시 잡지 않고, 끼워 둔 `WalkScore`의 손만 바꾼다 — `WalkScore`를 `WalkScore`로 겹쳐 싸는 일이 없다. `WalkScore.spares_injury_duel`은 늘 잡아 둔 원래 배열에 묻는다(어느 손 뒤에도 원래 답). 러너가 손마다 새 `DayState`로 1일차부터 걸으므로 손 사이에 남는 상태는 이 사전뿐이다.
- 손: `always`(맡는 판마다 100점 · 기록에 내 공격 HIT 하나 — 이김), `half`(정산마다 번갈아 90점 + HIT / 0점 — 해냄으로 시작), `halfb`(같은 번갈음을 못 해냄으로 시작 — 디자인 비차단: 열쇠가 0점 차례에 걸리는지가 앞의 정산 수로 갈리므로 시작만 다른 둘을 걷는다), `fail`(0점, `TIME_UP`), `failhurt`(0점, `PLAYER_DEFEATED`), `declinekey`(열쇠를 만날 때마다 돌려보내고 나머지는 `always`), 5장의 셋 — `ch5lose`(열쇠를 맡아 늘 0점), `ch5losedecline`(첫 판을 지고 그 뒤 열쇠를 늘 돌려보냄), `ch5worst`(열린 때마다 두 번 돌려보내고 셋째에 맡아 짐 — 1571의 18일 위 한도). 열쇠 밖의 이야기 · 되풀이 손님은 이 손들 모두 맡는다(5장 손은 `always`처럼).
- 날마다 `saved_state()` → JSON 글 → 새 `DayState.restore`로 다음 아침을 연다(T308의 꼴 — 표시의 왕복을 늘 지난다).
- 기록 꼴: `tests/hold_tests.gd`의 `_record(events)`를 본다(HIT 하나 · `elapsed` 40).

**1592. 줄 다이제스트의 골든**: `tests/golden/tale_walk_42.txt` — 실제 일정을 기록 손 셋(`calm` 늘 `TIME_UP` · `hurt` 날마다 첫 판 `PLAYER_DEFEATED` · `decline` 아직 안 한 이야기는 늘 돌려보냄 — T308의 길 셋, 점수 바꿔 끼우기 없음)으로 42일 걸은 줄 `<손>,<날>,<지은 줄의 이름 |>,<폐점 뒤 flags 정렬 |>,<치른 수>,<소지금>,<평판>`. 쓰는 실행은 기록 손만 걷고 `install_hand`를 부르지 않는다(1591). **코드 앞(작업 1)에 쓰고** 그 뒤 커밋은 다시 쓰지 않는다. T231이 견준다. 점수는 실제 조건이 매기므로, 규칙 세션이 조건 스크립트를 고친 것(R06의 져 주기 등)이 합쳐지면 그때 `-WriteGolden`으로 다시 쓰고 보고에 한 줄 남긴다(BACKLOG 줄).

**1593. 문턱 고르기와 1580의 고름**(메인이 대신 고름 — 작업 6):
- **문턱 표는 둘이다**(기술 T2): 걷기의 표 `WALK_THRESHOLDS`는 `tests/story_walk.gd`에 두고 작업 6이 고친다. 테스트의 표 `TEST_THRESHOLDS`는 `tests/story_tests.gd`에 두고 테스트가 스스로 적는다. 두 표는 서로를 읽지 않는다. `tests/story_fixture.gd`에는 표가 없다 — 장 · 이야기 · 의뢰를 짓는 함수 `chapters(thresholds: Dictionary)`만 있고, 부르는 쪽이 제 표를 넘긴다. 그래서 작업 6이 문턱을 몇 번 고쳐도 T234 · T235 · T237 · T239가 기대하는 날은 움직이지 않는다. `TEST_THRESHOLDS`의 값은 작업 2가 아래 출발값으로 한 번 적고 그 뒤 바꾸지 않는다.
- 시험용 장 다섯(출발값 — `WALK_THRESHOLDS`와 `TEST_THRESHOLDS`가 같은 수로 시작한다. 064 결정 1568의 초안을 상대 셈으로 옮겼다): 1장 평판 24 · 해낸 3 · 날 5 · 뜸 0 / 2장 26 · 5 · 9 · 2 / 3장 28 · 5 · 6 · 2 / 4장 30 · 5 · 13 · 2 / 5장 32 · 6 · 13 · 2. 열쇠는 `decline_returns` 2 · `decline_wait_days` 2, 5장 `retry_limit` 2 · `retry_wait_days` 3, 곁 이야기는 2 · 3 · 4장에 하나씩 `chapter_wait_days` 2 · `decline_returns` 0. 상대는 1장 아고스티노 · 2장 코르넬리아 · 3장 세라피나 · 4 · 5장은 이름만 있는 `OpponentData.new()`(바스티아노 자리 — 같은 상대의 날을 0으로 센다).
- 고르는 잣대(차례대로): ① `min_day`는 "먼저 만난다"의 바닥 그대로(1570 — 띠로 올리지 않는다), ② 늘 해냄 · 반반 · 늘 거절의 장 첫날이 띠(1570의 표) 안 — 반반은 `half` · `halfb` 둘 다 띠 안일 때만 OK, ③ 늘 해냄 손의 "평판 · 해낸 수는 찼고 날만 막은 날"(`all_but_day`인 폐점의 수)이 장마다 하루 이하 — 1580 (가), ④ 엔딩이 띠 안. 고치는 값은 `min_done` · `gap_days` · `min_reputation`뿐이다.
- 1580의 고름: ③을 ②를 깨지 않고 채우면 **(가)만**, 채우지 못하면 ②를 지키는 값에서 멈추고 **(가) + (나)**(남은 날은 065a의 폐점 줄이 날의 조건을 보인다 — 065a에 넘김). 걷기는 여섯 번까지 돌리고, 그래도 띠 밖인 장은 띠를 고친 까닭(어느 손의 어느 장이 왜)을 결정에 적는다.
- 같은 상대의 날(장의 손님과 같은 상대가 그날 결투 셋 안에 또 섬)이 한 손의 다섯 장 동안 셋을 넘으면 1575(c)대로 메인이 그 장의 `min_day`로 피할지 BACKLOG 줄로 미룰지 고른다.
- 고른 값은 `WALK_THRESHOLDS`에 남기고 결정 줄(1597)로 적는다(`TEST_THRESHOLDS`는 그대로). 066~071이 장 파일에 옮기고, 실제 장이 서면 071 · 073이 이 도구의 `frame` 꼴을 실제 일정으로 다시 걷는다.

**1594. "먼저 만난다"의 셈**(1570): 상대의 "처음 서는 날" = 일정의 첫 바퀴(1~`days.size()`일차)에서 그날 목록을 **`requires_flags`가 빈 의뢰만** 남겨(어느 가게에나 서는 자리) 앞 셋에 그 상대(짝의 상대 포함)가 처음 드는 날. 장마다 `min_day ≥` 열쇠 상대의 처음 서는 날 + 1, 그리고 테스트의 표 `BORROWED`(장 id → 빌린 손 주인의 상대 경로들 — 지금 빈 표, 069가 더한다)의 모든 주인에 대해서도. 이름만 있는 상대(경로 없음)는 건너뛴다. 걷기 도구의 `firstseen,` 줄이 상대마다 그 날을 찍는다 — 064 근거의 목록(아고스티노 4 · 세라피나 5 · 베아트리체 5 · 굴리엘모 6 · 코르넬리아 8 · 멧돼지 12 · 로렌초 3 · 바르톨로 1 · 브루노 2)과 다르면 보고에 적는다(셈이 다른지 064의 손 셈이 틀렸는지).

**1595. 인물 겹침의 셈**(1559): 되풀이 의뢰 = 일정의 어느 날 목록(짝 포함)에 서고 `schedule.tales`의 어느 이야기의 의뢰도 아닌 의뢰. 그 의뢰인 이름과 상대(경로)의 모임을 짓고, `chapter`가 있는 이야기의 의뢰(짝 없음 — 1596)의 `client_name`과 상대가 거기 들지 않아야 한다.

**1596. 장 이야기의 데이터 규칙**(T239): `chapter`가 있는 이야기는 ① 있는 장을 가리키고 그 장의 `key_tale` 또는 `side_tales`에 있다(거꾸로도 — 장이 가리키는 id는 `schedule.tales`에 있고 `chapter`가 그 장이다), ② 열쇠는 `chapter_wait_days` 0 · 곁은 1 이상, ③ 의뢰에 `sets_flags` · `partner`가 없다(끝 플래그로 끝나는 이야기의 갈래 — `leaves_end` — 를 장 이야기에 섞지 않는다), ④ `until_day` 0, ⑤ `retry_limit > 0`인 장에는 곁 이야기가 없다(1579), ⑥ 장 id · 갈래 id · 이야기 id가 길이 · 글자 규칙 안(1583), ⑦ 갈래는 셋까지 · 갈래마다 입력 둘까지, ⑧ 서장 글 칸은 목록의 첫 장만, ⑨ 장 id가 겹치지 않는다, ⑩ `chapter`가 있는 이야기의 의뢰(와 짝)가 일정의 어느 날 목록에도 없다(기술 비차단 — 날 목록에 들면 문이 열리기 전에는 되풀이 손님처럼 서고, 문이 열린 첫날에는 목록의 자리와 머리 자리가 겹친다). 실제 데이터에는 지금 장이 없어 ①~⑩이 비어 통과하고, 같은 검사를 시험용 장과 일부러 어긴 장(규칙마다 하나)에 돌려 검사가 잡는지를 함께 본다.

## 4. 고칠 파일

| 파일 | 무엇 | 작업 |
|---|---|---|
| `scripts/story/story_chapter.gd` · `story_branch.gd` · `story_line.gd`(새) | 장 · 갈래 Resource, 순수 함수 | 2 |
| `scripts/economy/tale_data.gd` | 칸 `chapter` · `chapter_wait_days` | 2 |
| `scripts/economy/day_schedule.gd` | 칸 `chapters` | 2 |
| `scripts/commission/commission.gd` | 칸 `success_flags` | 2 |
| `scripts/economy/tale_line.gd` | `first_day` · 다섯 곳 · 열쇠의 머리 · 곁의 후보 · `"chapter"` | 3 |
| `scripts/economy/day_state.gd` | 장의 켜짐 · 정산 · 돌려보냄 · 폐점 · 상한 256 · 읽기 둘 | 4 |
| `tests/story_walk.gd` · `story_walk_main.gd` · `run_story_walk.ps1` · `story_fixture.gd` · `story_tests.gd`(새), `tests/golden/tale_walk_42.txt`(새), `tests/fixtures/story/chapter_sample.tres`(새) | 걷기 · 시험용 장 · T231~T239. 작업 6은 `story_walk.gd` · `story_walk_main.gd` · `run_story_walk.ps1`만 고친다(1593) | 1 · 2 · 5 · 6 |
| `tests/run_tests.gd` | 목록 한 줄(`story_tests.gd`) — R05a와 겹치는 줄 | 1 |
| `tests/pair_tests.gd` · `tale_tests.gd` · `week2_frame_tests.gd` | 64를 박은 줄 셋 | 4 |

## 5. 작업 목록 (커밋 단위)

각 커밋의 확인은 verifier가 한다: 첫 명령 앞에 `tests/wait_turn.ps1 -Name 065`로 차례를 받고 끝에 `-Release`(실패해도). 구현은 Sonnet 하위 에이전트, 메인은 diff를 본다. 구현자 지시에 넣을 것: 고친 자리를 다시 읽기, `cfg.has`, 불러온 자원을 고치지 않기(1591의 러너만 예외), 새 이름(클래스 · 상수 · 파일)을 Grep으로 비어 있음 확인, 타입 있는 배열에 삼항 · `+` 배열 리터럴 금지, `:=`의 오른쪽이 Variant면 타입을 적기, 범위 밖은 보고만.

### 작업 0 — 겹침과 바탕 (메인, 커밋 없음)

- 1581의 `git diff --stat`, 번호 Grep(머리의 줄).
- verifier: `tests/verify.ps1`(가져오기 겸 — 251/251 · 스모크 OK를 바탕으로 적는다), 이어서 `tests/run_ui_shots.ps1 -SkipImport -Shots %TEMP%\bravi-065-ui-base`(가져오기 직후의 첫 찍기가 아니다 — 결정 1441b), 이벤트 골든 `tests/run_event_digest.ps1 -SkipImport`(쓰기 없이 — 36줄 같음).
- 완료 확인 V0: 보고에 겹침 한 줄 · 번호가 비었음 · 바탕의 수 셋.

### 작업 1 — 걷기 도구 1부와 줄 골든 (커밋 C1, 게임 코드 0줄)

- `tests/story_walk.gd`: 실제 일정으로 날을 걷는 함수(기록 손 `calm` · `hurt` · `decline`과 점수 손 — 1591), 다이제스트 한 줄의 꼴(1592), `first_head_day(schedule, opponent)`(1594), `WalkScore`와 `install_hand`(러너 토큰).
- `tests/story_walk_main.gd` · `tests/run_story_walk.ps1`: `-Mode base`(장 없음). 실행 둘로 갈린다(1591 — 한 프로세스에 기록 손과 점수 손을 섞지 않는다):
  - `-Mode base -WriteGolden`: 기록 손 셋만 걷고 `install_hand`를 부르지 않는다. 다이제스트를 `tests/golden/tale_walk_42.txt`에 쓰고 `firstseen,` 줄을 찍는다.
  - `-Mode base -Hands always,half,halfb,fail,failhurt`: 점수 손마다 날의 `walk,` 줄(날 · 평판 · 별 · 그날 해낸 수 · 해낸 수 누적 · 손님 수 · 앞 셋의 의뢰/상대/단).
  - 섞어 부르면 `RESULT: FAIL`(1591). `install_hand`가 원래 조건을 한 번만 잡는 꼴도 이 커밋에서 든다.
- `tests/story_tests.gd`(새 묶음) + `tests/run_tests.gd` 한 줄: **T231** — 기록 손 셋으로 42일을 걸은 다이제스트가 골든과 줄마다 같다(다르면 첫 다른 줄을 찍는다).
- 완료 확인 V1: ① `run_story_walk.ps1 -Mode base -WriteGolden`이 `RESULT: OK`이고 골든 126줄(3 × 42)이 생긴다, ② `verify.ps1` — 252/252(T231 OK) · 스모크 OK, ③ 따로 부른 `run_story_walk.ps1 -Mode base -Hands always,half,halfb,fail,failhurt`가 `RESULT: OK`, `-Mode base -WriteGolden -Hands always`가 `RESULT: FAIL (record and score hands in one run)`, 손 둘을 한 실행에서 거푸 건 `failhurt`의 부상 판 수가 그 손만 건 실행과 같다(원래 조건을 한 번만 잡음 — `spares_injury_duel`이 원래에 닿는다), ④ `walk,` 줄의 늘 해냄 · 반반의 평판 · 해낸 수 곡선과 `firstseen,` 줄을 메인이 보고에 옮긴다(작업 6의 출발값을 볼 첫 자료).

### 작업 2 — 장의 자원과 순수 함수 (커밋 C2, 게임에 걸지 않음)

- `StoryChapter`: `id` · `title` · `key_tale` · `side_tales: Array[StringName]` · `min_reputation` · `min_done` · `min_day` · `gap_days` · `requires_flags` · `branches: Array[StoryBranch]` · `retry_limit`(0) · `retry_wait_days`(3) · `retry_paragraphs: PackedStringArray` · `prologue_text` · `prologue_resume_text`. `StoryBranch`: `id` · `requires_flags` · `after_chapter` · `after_end` · `paragraph`.
- `StoryLine`(1583 · 1584 · 1588 · 1589): 표시의 파서와 짓기, `tally` · `with_tally`, `chapter_first_day`, `find` · `chapter_of_tale`, `pick_branch`, `on_close` · `on_settle` · `on_decline`, `progress`, `paragraph`, `finished` · `ending`, 길이 · 글자 검사 `id_ok(text, max_len)`. 받은 `flags`는 고치지 않고 새 배열을 돌려준다.
- `TaleData.chapter` · `chapter_wait_days`, `DaySchedule.chapters`, `Commission.success_flags` — 모두 빈 기본값(실제 `.tres` 0줄).
- `tests/story_fixture.gd`(1593의 시험용 장 · 이야기 · 의뢰를 코드로 짓는다 — 문턱은 받은 표로, 표는 두지 않는다. 고정 점수 조건, 상대 경로는 Grep으로: 아고스티노 · 코르넬리아 · 세라피나의 `opponent_0N.tres`), `tests/fixtures/story/chapter_sample.tres`(갈래 둘을 가진 장 하나 — 자원이 저장 · 불러오기로 선다). 표 둘을 1593의 출발값으로 적는다 — `TEST_THRESHOLDS`는 `tests/story_tests.gd`에, `WALK_THRESHOLDS`는 `tests/story_walk.gd`에. `res://` 전체를 훑는 테스트가 `tests/fixtures/`의 `.tres`를 잡는지 Grep으로 보고, 잡으면 보고하고 그 자리를 따른다.
- **T232** StoryLine 순수 함수: 표시의 왕복(짓기 → 파서) · 겹친 표시는 done을 믿음 · 문의 조건 다섯이 하나씩 막음(평판 · 앞 장 뒤의 해낸 수 · 날 · 뜸 · 플래그) · 한 폐점에 문 하나 · 앞 장이 안 끝나면 안 봄 · 갈래의 첫 맞음과 `base`, 굳힌 갈래가 뒤의 플래그에 흔들리지 않음 · `on_settle` 해냄 / 못 해냄 / 다시 청함 두 번 뒤 `failed` · `on_decline` 닫힐 때만 `declined` · done 꼬리의 해낸 수 · `progress`의 `all_but_day` · `paragraph`(갈래 · 다시 청한 판). **T233** 자원: `chapter_sample.tres`를 불러 칸이 다 읽히고 `ResourceSaver`로 `user://`에 썼다 다시 읽어 같다, 실제 일정의 `chapters`가 비었고 이야기 스물둘의 `chapter`가 비었다, 실제 의뢰 서른의 `success_flags`가 비었다.
- 완료 확인 V2: `verify.ps1` — 254/254(T231 그대로 OK) · 스모크 OK.

### 작업 3 — 첫날 셈과 장의 손님의 자리 (커밋 C3)

- `TaleLine.first_day`와 다섯 곳(1585), `build`의 열쇠 머리 · 몫 0 · 같은 의뢰인 · 곁의 후보와 차례 · `"chapter"`(1586).
- **T234** 줄(순수 함수, 손으로 만든 줄과 시험용 장): ① 장 표시가 없으면 장 이야기가 어디에도 서지 않음 ② 열쇠의 첫날에 머리 · 그날 다시 온 이야기가 서지 않고 다음 날 섬 ③ 마감 날과 겹치면 마감이 머리 · 열쇠가 둘째 ④ 머리 셋이 다 아직 안 한 이야기인 날(6일차 꼴) — 셋째가 결투 자리 밖으로 밀리고 폐점 뒤 `tale_missed`로 다음 날 다시 섬 ⑤ 같은 의뢰인이 줄에 있으면 그 자리가 빠짐 ⑥ 곁 이야기가 첫날(열쇠 첫날 + 2)에 다시 온 이야기의 몫으로 섬 · 차례가 마감 다음 · 다른 다시 온 이야기 앞 ⑦ 1579의 칸 — 열쇠를 첫날에 정산해 done이 된 뒤에도 곁의 첫날이 done에서 읽히고, 첫날에 못 만난 곁 이야기가 다음 날부터 섬, (가) 장이 거절로 끝난 경우 (나) 곁의 첫날에 다른 다시 온 이야기가 있는 경우 (다) 곁의 첫날에 열쇠가 거절 뒤 다시 오는 경우, 떠도는 표시(`tale_missed`인데 첫날 셈이 0) 0 ⑧ 다시 청한 첫날에 열쇠가 다시 머리 ⑨ 손님 수가 끼운 손님의 꼴(기준 손님 수가 있는 날 그대로 · 없는 날 +1).
- 완료 확인 V3: `verify.ps1` — 255/255, 기존 `tale_tests`(T305~T309) · `week2_frame_tests` · T231이 고치지 않은 채 OK, 스모크 OK.

### 작업 4 — DayState에 잇기 (커밋 C4)

- `_story_on()`(1582), `finish_duel`(1587의 차례, `"success"`), `decline`(1588), `_enter_closing`(`TaleLine.on_close` 다음에 `StoryLine.on_close`, 요약의 `"story_opened"`), `chapter_guest_ids()`, `FLAG_READ_LIMIT` 256(1590)과 테스트 세 줄.
- **T235** 하루의 셈(시험용 장을 얹은 일정 사본 — 실제 일정의 `days` · `tales`에 시험용 이야기를 더한 새 `DaySchedule`): 폐점에 문이 열리고 저장 · 불러오기 뒤 다음 아침 열쇠가 첫 손님 · 해낸 수는 해냄에만 · `success_flags`는 해냄에만(장이 꺼져도) · 열쇠를 세 번 돌려보내면(2일 뜸) `declined`이고 다음 장의 문이 그 뒤 폐점부터 · 5장 꼴의 진 판 둘 뒤 셋째 판까지(사흘 뒤 · 다시 청한 판의 "두 번 더") · 장이 꺼지면(`chapters` 빔 / `tale_returns_per_day` 0) `story.` 표시 0 · **옛 저장**: `story.` 없는 9일차 저장(기존 플래그 몇 개)을 불러 그 폐점부터 해낸 수를 0에서 세고 조건이 차면 문이 열림. **T236** 표시 예산(1573): ① 예산 표의 무리(기존 이야기 × 둘 · `sets_flags` · `event.` · 새 이야기 열 × 둘 · 장 표시 다섯 · `story.` 넷 · `oath_bent`)를 가장 긴 꼴로 채운 83개 + 아무 표시로 256개 → `saved_state` → JSON 글 → `restore`가 같은 집합 ② 그 뒤 `StoryLine`이 같은 장 상태를 읽음(끝난 장이 다시 열리지 않고 `finished`가 참) ③ 257째는 버려짐 ④ 실제 데이터의 가능한 표시 수(기존 두 예산 테스트의 셈 + 장 표시 + `story.` 넷)가 256 안.
- 완료 확인 V4: `verify.ps1` — 257/257 · 스모크 OK, T231 OK(실제 일정은 장이 꺼져 있다).

### 작업 5 — 데이터 규칙 (커밋 C5)

- **T237** 먼저 만난다(1594): 실제 일정의 장(지금 0)이 통과하고, 시험용 장이 통과하고, 열쇠 상대가 처음 서는 날과 같은 날로 `min_day`를 둔 장을 검사가 잡는다. 상대마다 처음 서는 날을 실패 글이 아닌 출력 줄로 찍는다. **T238** 인물 겹침(1595): 실제(지금 0) · 시험용 장 통과, 의뢰인을 "에밀리오"로 · 상대를 바르톨로로 바꾼 장을 각각 잡는다. **T239** 장 이야기의 데이터 규칙(1596) ①~⑩(⑩은 열쇠 의뢰를 하루 목록에 넣은 일정 사본으로 잡는다): 실제 통과, 시험용 장 통과, 규칙마다 일부러 어긴 장 하나씩을 잡는다.
- 완료 확인 V5: `verify.ps1` — 260/260 · 스모크 OK.

### 작업 6 — 걷기 도구 2부와 문턱 고르기 (커밋 C6, 게임 코드 0줄)

- 러너 `-Mode frame`(실제 일정 + 시험용 장 다섯) · `-Mode only5`(5장 하나, 조건을 비워 2일차에 열림): 날의 `walk,` 줄에 장의 상태 · 그날 열린 장 · 머리에 선 열쇠 · 다시 온 이야기 · 밀린 이야기(같은 아침을 장 없는 사본으로 지은 줄의 앞 셋에 있고 장 있는 줄의 앞 셋에 없는 이야기) · 미뤄진 다시 온 이야기 · 같은 상대의 날 · 곁 이야기의 첫날 / 선 날 / 못 만난 날 · `all_but_day` · 마감 날 겹침을 더한다. 손마다 `walkchap,<손>,<장>,<첫날>,<끝>,<끝난 날>`, `band,<손>,<장>,<첫날>,<띠>,OK|EARLY|LATE|NEVER`(띠는 1570의 표를 러너의 상수로), `walksum,`(밀린 날 · 같은 상대의 날 · 장마다 `all_but_day` 날 · 엔딩 날 · 늘 못 해냄 손의 막힌 장과 모자란 조건 — "평판 N 모자람" · "해낸 일 k 모자람").
- 메인이 1593대로 `WALK_THRESHOLDS`를 고치며 `-Mode frame -Hands always,half,halfb,fail,failhurt,declinekey`를 여섯 번까지 돌리고, `-Mode only5 -Hands ch5lose,ch5losedecline,ch5worst`를 한 번 돌린다. 이 커밋이 고치는 파일은 `tests/story_walk.gd` · `tests/story_walk_main.gd` · `tests/run_story_walk.ps1`뿐이다(`story_fixture.gd` · `story_tests.gd` · 다른 테스트 0줄).
- 완료 확인 V6: ① 마지막 걷기의 `band,` 줄 — 늘 해냄 · 반반(`half` · `halfb` 둘 다) · 늘 거절이 띠 안(밖이면 1593의 까닭이 결정 1597에), ② 늘 해냄의 `all_but_day` 날이 장마다 하루 이하이거나 (나)를 고름, ③ 5장 손 셋 — `ch5lose`는 판 셋 · 사흘 뒤 다시 청함 둘 · `failed`, `ch5losedecline`은 `declined`, `ch5worst`는 5장의 첫날부터 끝까지 18일 안 · 장의 손님이 선 날 아홉 번 안, ④ 늘 못 해냄 · 다쳐서 못 해냄의 막힌 자리와 돌아올 길이 `walksum,`에, ⑤ `git diff --stat C5..C6`에 나오는 파일이 위의 셋뿐이고(테스트 파일 · `story_fixture.gd` 0줄 — T234 · T235 · T237 · T239는 `TEST_THRESHOLDS`로 돌아 작업 6의 값에 기대지 않는다, 1593), `verify.ps1` 260/260.

### 작업 7 — 문서와 마지막 확인 (커밋 C7, 메인)

- `docs/DECISIONS.md`에 1581~1597(1597 = 고른 문턱 표 · 1580의 고름 · 띠를 고쳤으면 그 까닭 · 같은 상대의 날의 수), CLAUDE.md 4장(이야기 손님 절에 "장의 손님" 한 묶음 — 문 · 표시 · 자리 · 끝남), 8장(`scripts/story/` · `data/story/`), 9장(065 줄), `docs/BACKLOG.md`(1592의 골든 다시 쓰기 · 064-R2c 표시 예산 다시 셈 · 065a에 넘긴 것), `docs/HANDOFF.md`, 보고서. 보고서에 적을 것: 내려간 빌드의 표시 손실(1590), 옛 저장은 해낸 수 0에서(064 R9), 064와 다르게 한 것 셋(1581 · 1583의 꼬리 · 1585의 칸 자리).
- 완료 확인 V7: verifier — `verify.ps1`(260/260 · 스모크 OK), `run_ui_shots.ps1 -SkipImport -Shots %TEMP%\bravi-065-ui-after -Baseline %TEMP%\bravi-065-ui-base`(88장 해시 같음), `run_event_digest.ps1 -SkipImport`(36줄 같음).

## 6. 위험

- **R1 규칙 세션의 파일**: `tale_line.gd` · `day_state.gd`는 R03b · R03e의 주인인 규칙 세션의 파일이다. R05a는 닿지 않지만 R05b · R06 · R07이 닿을 수 있다 — 메인이 시작할 때와 C7 뒤에 그 세션에 "065가 `tale_line.gd`의 `from_day` 다섯 곳과 `build`, `day_state.gd`의 정산 · 돌려보냄 · 폐점 · `_clean_flags`를 고쳤다"를 알린다.
- **R2 줄 골든이 조건 채점에 기댄다**(1592): R06 등이 조건을 고치면 T231이 깨진다 — 깨지면 게임이 아니라 골든이 낡은 것인지 `calm` 손의 점수 줄로 가린 뒤 다시 쓴다(BACKLOG 줄).
- **R3 점수 바꿔 끼우기가 새어 나감**(1591): 러너 밖에서 부르면 같은 프로세스의 다른 테스트가 바뀐 조건을 읽는다. 토큰 인자로 막고, `run_tests.gd` 목록에 러너를 넣지 않는다. 러너 안에서도 기록 손과 점수 손을 한 실행에 섞지 않고(섞으면 FAIL), 원래 조건은 한 번만 잡는다 — 골든은 실제 조건으로만 쓰인다.
- **R4 머리에 넣기가 지금의 줄을 흔든다**(1586): 장이 꺼진 일정에서는 열쇠가 없어 갈래가 타지 않는다 — T231(42일 × 셋)과 기존 T305~T309가 지킨다.
- **R5 문턱이 띠에 안 든다**: 평판은 빨리 천장에 닿고 해낸 수는 손마다 두 배 차이가 난다(064 R2). 1593이 여섯 번 안에서 고르고, 못 고르면 띠를 고친 까닭을 남긴다 — 실제 장(066~)이 서면 071 · 073이 다시 걷는다.
- **R6 064와 다르게 한 것**(1581 · 1583 · 1585): 셋 다 검토자가 볼 거리다. 되돌리기는 모두 쉽다 — 꼬리는 파서 한 곳, 곁의 뜸은 칸의 자리만.

## 7. 나중에 사용자가 볼 판 (HANDOFF 3번 — 계획을 막지 않는다)

- 판 S-A에 더한다: 결정 1597(고른 문턱 표 · 1580의 고름 · 띠와 어긋난 장의 까닭), 1584의 "해낸 일은 앞 장이 끝난 뒤부터 센다".

## 8. 사용자 결정 필요

없다. 문턱 값과 결정 1580의 (가) · (나)는 작업 6의 걷기 표로 메인이 대신 고른다(U8의 위임 — 결정 1593). 줄거리의 큰 갈래를 바꾸는 것은 이 계획에 없다.

## 검토 대응(1회차 — v1)

- 디자인 APPROVE.
- **T1**(골든을 쓰는 실행과 점수 바꿔 끼우기가 한 프로세스): (가)를 골랐다. 고친 곳은 결정 1591(두 손을 한 실행에 섞지 않음 · 섞으면 FAIL · `-WriteGolden`은 기록 손만 걷고 `install_hand`를 부르지 않음 · 원래 조건을 한 번만 잡고 `WalkScore`를 겹쳐 싸지 않음 · `spares_injury_duel`은 늘 원래에 묻는다), 1592의 쓰는 실행 한 줄, 작업 1(실행 둘)과 V1 ③(섞음은 FAIL · 거푸 건 손의 부상 판 수가 같음), 위험 R3.
- **T2**(작업 6이 바꿀 값에 앞 작업의 테스트가 기댐): 표를 둘로 뗐다. 걷기의 `WALK_THRESHOLDS`는 `story_walk.gd`, 테스트의 `TEST_THRESHOLDS`는 `story_tests.gd`에 두고, `story_fixture.gd`는 표 없이 짓는 함수만 둔다. 고친 곳은 결정 1593(문턱 표는 둘), 4절 표, 작업 2 · 작업 6(고치는 파일 셋뿐), V6 ⑤(`git diff --stat C5..C6`의 파일이 셋뿐 — 테스트 파일 0줄이 근거).
- 비차단(기술, 받아들임): 결정 1596 ⑩ — 장 이야기의 의뢰(와 짝)가 어느 날 목록에도 없다. 작업 5의 T239에서 일부러 어긴 일정 사본으로 잡는다.
- 비차단(디자인, 받아들임): 반반을 시작 차례만 다른 둘(`half` 해냄으로 시작 · `halfb` 못 해냄으로 시작)로 걷고, 둘 다 띠 안일 때만 OK로 친다. 고친 곳은 결정 1591의 손, 1593 ②, 작업 1 · 6의 손 목록, V6 ①.

## v1 → v2 바뀐 것

- 머리: 버전 v2.
- 결정 1591: 기록 손과 점수 손을 한 실행에 섞지 않는다(섞으면 FAIL, `-WriteGolden`은 기록 손만). 원래 조건은 한 번만 잡고 겹쳐 싸지 않는다. 손에 `halfb`를 더했다.
- 결정 1592: 골든을 쓰는 실행은 `install_hand`를 부르지 않는다.
- 결정 1593: 문턱 표가 `THRESHOLDS` 하나에서 `WALK_THRESHOLDS`(걷기)와 `TEST_THRESHOLDS`(테스트) 둘로 바뀌었다. 잣대 ②의 반반은 둘 다 띠 안이어야 한다.
- 결정 1596: ⑩을 더했다(장 이야기의 의뢰가 날 목록에 없다).
- 4절 표: 작업 6이 고치는 파일을 셋으로 못 박았다.
- 작업 1: 실행 둘(`-WriteGolden` · `-Hands`). V1에 ③(섞음은 FAIL · 거푸 건 손)을 더해 ③ → ④로 밀었다.
- 작업 2: `story_fixture.gd`는 표를 두지 않고, 표 둘을 출발값으로 적는다.
- 작업 5: T239에 ⑩.
- 작업 6: `WALK_THRESHOLDS`만 고친다, 손에 `halfb`. V6 ①은 반반 둘, ⑤는 diff의 파일이 셋뿐인지를 본다.
- 위험 R3: 섞지 않음과 한 번만 잡음.
