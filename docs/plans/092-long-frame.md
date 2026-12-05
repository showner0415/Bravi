# 계획 092 — 긴 틀(날 목록 518 · 막 표시 · 장 끝 표시 · 상한 4096 · `-Long`)

- 계획 번호 092 · **버전 v2**(2026-12-05 — 1회차 검토 대응) · 개발 단계: 6단계(콘텐츠) 안의 메인 스토리 묶음(로드맵 `docs/plans/091-long-run-roadmap.md` v3의 첫 계획). 단계를 넘지 않는다.
- **검토**: tech 하나(091 차례표 092 줄). **디자인 검토 필요 — 결정 2185(화면의 막 이름) 한 가지만.** 지금 게임 화면은 0글자 바뀐다(1막 장의 글은 그대로이고 "M막 K장"은 2막 장 데이터가 생기는 097부터 보인다). 메인이 design을 2185 절만 보게 부르거나, 그 절을 097 검토로 넘길지 고른다. → v1 1회차: design APPROVE(2185만), tech REVISE(T1 · T2) — 아래 "검토 대응(v2)".
- 결정 번호: **2182~2191**(`docs/DECISIONS.md` 끝 번호 2181 다음).
- 근거(091 v3에서 이어받는 것만):
  - 2164: 날 목록 ~520, 1~98일차 그대로, `loop_from` 92 → ~514(값은 092).
  - 2165 · 2181: `story.act.<n>` · `story.end.<장>.<kept|failed|declined>`를 1막 장에도 적는다. 읽는 접두는 점까지. 092 안에서 읽는 실제 데이터 0. 늦게 찬 플래그는 다시 온 몫으로 선다(새 코드 0, fixture로 한 번 단언).
  - 2170: T192 `_flag_sets`(`tests/week2_frame_tests.gd:680`)에 막 · 장 끝 갈래.
  - 2175: 머리 날 파일 길 A(파일을 늘림, 기본)/길 B(`from_day`로 스스로 섬) — 092가 재고 고른다. 데이터 테스트가 1.5배에 걸리면 B.
  - 2176: `DayState.FLAG_READ_LIMIT` 1024 → 4096(`scripts/economy/day_state.gd:84` 한 줄). 꽉 찬 flags의 저장 · 읽기 시간과 파일 크기를 잰다.
  - 2177: `-Long`(`-Days 500`) · `bandact` · `walkratio` 30일 창 · `story_walk_500.txt`, 기본 `verify.ps1`은 그대로. 500일 걷기 한 손의 시간, 꽉 찬 flags에서 `TaleLine.build` 한 번의 시간. 되돌이 단언 셋(`week2_frame_tests.gd:33` `SCHEDULE_PAIRS` · `day_smoke.gd:1431` · `story_tests.gd:1241`).
  - 2181: 골든 여섯을 다시 쓰고, 98일차까지 flags 칸의 두 접두만 다름을 기계로 견준다. 어긋나면 들이지 않고 멈춘다.
  - 091 완료 기준 6(저장 새 칸 0 · `SAVE_VERSION` 1) · 7(기본 `tests` 단계는 091 시점의 1.5배 안). 위험 R4(테스트 시간) · R7(다른 세션).
- 지금 수(078 끝 = 091 시점, 091은 문서만): tests 314(조각 A 84 · B 67 · C 82 · D 81) · UI 149 · 이벤트 골든 44 · 골든 다섯 SAME.

## 검토 대응(v2)

- **T1**(UI 견줌이 SKIP으로 통과): C0-4 — 두 번 찍고 둘째(`ui-before`, PNG가 폴더 바로 아래 — 단독 `run_ui_shots.ps1`은 `ui` 하위 폴더를 만들지 않는다)를 바탕으로 명시. C1 확인 — `-Baseline %TEMP%\bravi-092\ui-before`, 확인 줄 `HASH SAME 149 DIFF 0 NEW 0 GONE 0`, `HASH SKIP`은 실패. 완료 기준 1도 같은 줄로.
- **T2**(2188이 C2 · C3 두 곳): 2188 전체(fixture `story_mark_flags` · `_story_mark_flags` · `_flag_sets` 갈래)를 C3-5 한 묶음에만 둔다. C2-4에서 "`_flag_sets`는 2188"을 지우고 "C2에서는 `_flag_sets`를 건드리지 않음"으로, C2-4 확인에서 T192를 뺐다. 2188 절 머리에 "C3-5에서 한 묶음".
- tech 비차단(받음): C2-8에 `tests/week_tests.gd:136`, C1-8 후보에 `chain_tests.gd:203 · 205 · 209` · `story_tests.gd:175 · 828`(T236 ②), C3 확인 · 완료 기준 3의 긴 걷기를 W100 어림으로 나눠 부름.
- design 비차단(받음): "뒤 계획에 넘길 것" 절(새로)에 097의 막이 바뀌는 순간 한 줄.

## 목표와 범위

이 계획이 끝나면 다음을 기계로 확인할 수 있다.

1. 날 목록이 518일이고 `loop_from` 512다. **모든 n일차에서 `day_for(n)`가 옛 일정(98 · 92)과 같은 객체**라 1~100일 골든은 이 묶음에서 한 글자도 안 바뀐다(2182).
2. 장이 열리면 `story.act.<막>`, 장이 끝나면 `story.end.<장>.<끝>`이 flags에 남는다. 1막 장 다섯에도 남는다. 옛 저장도 다음 폐점에 채워진다(2184).
3. 골든 여섯을 다시 썼고, 셋은 바이트까지 같고 셋은 두 접두의 표시만 다르다(도구 `tests/golden_mark_diff.ps1`이 OK — 2186).
4. 막 표시를 거르는 장 밖 이야기는 첫날에 표시가 없으면 서지 않고, 표시가 차면 다시 온 몫(둘째 자리)으로 `until_day`까지 선다(fixture의 시험용 막 — 새 게임 코드 0).
5. `-Long`으로 500일을 걷고 `bandact` · 30일 `walkratio` 줄이 나오며, `story_walk_500.txt`가 SAME이다. 기본 `verify.ps1`의 단계 · 줄은 그대로다(2187).
6. 읽는 상한이 4096이고, 데이터에서 센 예산이 그 절반 안이다(2191).
7. 잰 값 일곱이 보고서에 있다: 기본 `tests` 시간(전 · 후), 100일 · 500일 걷기 한 손, `TaleLine.build` 한 번(지금 · 꽉 찬), flags 2048 · 4096의 저장 · 읽기 시간과 파일 크기, 머리 날 파일 300의 시험(길 A/B 고름 — 2189 · 2190).

범위 밖:
- 실제 장 · 이야기 · 사본 · 소식 · 날 파일 데이터 0줄(`data/`에서 바뀌는 것은 `data/day_schedule.tres`의 두 줄뿐 — `days` 목록과 `loop_from`).
- 막 표시를 읽는 실제 데이터(072 막간 손님 · 096 사본 · 097 2막 장)와 막간의 글 · 화면.
- 길 B의 구현(고르면 092b — 2189). `tale_line.gd` · `day_schedule.gd`의 성능 고침(넘치면 규칙 갈래에 제안 — 2190).
- 저장 도구 `MIN_DONES` 넓히기(091 2174 — 실제 장을 더하는 계획의 몫).

## 설계 결정

**2182. 날 목록 518 · `loop_from` 512 — 꼬리 판을 같은 차례로 이어 붙인다**(메인이 대신 고름 · 되돌리기 쉬움)
- `data/day_schedule.tres`의 `days`(107행) 끝에 `ExtResource("tl_1")` … `ExtResource("tl_7")`을 60바퀴(420칸) 더한다. 99일차 칸이 `tl_1`이고 518일차 칸이 `tl_7`이다. `loop_from = 92`(109행) → `512`. ext_resource · `load_steps`는 그대로다(새 파일 0).
- 까닭: 지금 99일차부터의 되돌이는 `days[91 + posmod(n − 92, 7)]` = `tail_((n − 92) mod 7 + 1)`이다. 같은 차례로 이어 붙이면 n ≤ 518은 제 칸, 519일차부터는 512일차(`tl_1`)로 돌아 **모든 n에서 같은 객체**다. 그래서 99일차부터의 골든도 바뀌지 않는다(2181의 "99일차부터는 다를 수 있다"보다 좁힌다 — 다르면 멈춘다).
- 518: 띠 (나)의 못 해냄 손 엔딩 495 안을 덮고, 7의 배수 바퀴(98 + 7 × 60)라 마지막 주가 512~518이다. 2164의 "~520 · ~514"와 같은 뜻이다.
- 뒤의 판 계획(길 A)은 `days`의 그 칸을 제 머리 날 파일로 바꾼다. 그 칸 밖은 계속 꼬리다.
- 되돌리기: 두 줄을 옛 값으로.

**2183. `StoryChapter.act` — 장의 막**
- `scripts/story/story_chapter.gd`에 `@export var act := 1`(주석: "막(1부터). 목록에서 줄지 않고 한 번에 하나씩 오른다 — 결정 2183"). 실제 장 `.tres` 다섯은 고치지 않는다(기본 1).
- 규칙 `StoryLine.act_problems(chapters) -> PackedStringArray`: 첫 장의 막 1, 목록 차례로 줄지 않음, 한 번에 1보다 크게 오르지 않음, 1 미만 없음. 비면 통과.
- 복사 도우미(`tests/old14.gd:48` · `tests/story_walk.gd:681` · `tests/chain_tests.gd:925`)는 `duplicate()`라 칸이 따라간다. 칸을 하나씩 옮기는 `story_fixture.gd:31` · `chain_tests.gd:74`는 기본 1로 산다.

**2184. 막 표시 · 장 끝 표시를 쓰는 자리**(`scripts/story/story_line.gd`만)
- 상수 `ACT_PREFIX := "story.act."` · `END_PREFIX := "story.end."`, 짓기 `act_flag(act: int) -> String` · `end_flag(chapter_id: String, end: String) -> String`.
- **장 끝 표시**: `_closed()`(349행)가 done 표시를 적을 때 `end_flag(id, end)`를 함께 적는다(없을 때만). 그래서 정산 · 돌려보냄의 그 순간에 들고, 그날 폐점의 flags(골든의 `digest,` 줄)에 done 표시와 같은 줄로 보인다. 다시 청함(`on_settle`의 retry 길)은 장이 안 끝났으니 적지 않는다.
- **막 표시와 옛 저장의 채움**: 새 `static func with_marks(flags, chapters) -> PackedStringArray` — 상태가 `none`이 아닌 장마다 `story.act.<maxi(act, 1)>`, 상태가 `done`인 장마다 `story.end.<id>.<end>`가 없으면 더한다(있으면 그대로, 같은 표시 둘 없음). `on_close()`(168행)는 두 길 모두에서 돌려주기 직전에 이 함수를 거친다(문이 안 열리는 early return 포함). 그래서 막 표시는 장이 열린 그 폐점에 들고, 092 전의 저장은 처음 맞는 폐점에 채워진다.
- 읽는 쪽은 0줄이다: `state()` · `tally()` · `_without_prefix(OPEN_PREFIX …)`는 `story.act.` · `story.end.`을 보지 않는다(`"story.ending.kept".begins_with("story.end.")`는 거짓 — 접두가 점까지).
- 길이: `story.end.` 10 + id 24 + `.declined` 9 = 43 ≤ 64(`FLAG_TEXT_LIMIT`).
- 예산: 장마다 open 또는 done 하나(done이 open을 지운다) + end 하나 = 둘. 2176의 "장 19 × 셋"은 × 둘이라 어림 ~1640은 ~1620으로 줄 뿐이다(상한 그대로).
- 저장 도구 `tests/story_save.gd`의 `chapter_flags()`(50행) · `finished_flags()`(59행)도 같은 표시를 넣는다: 장이 하나라도 끝났거나 2장 이상을 여는 아침이면 `story.act.1`, 끝난 장마다 `story.end.<id>.<kept|failed>`. 놀이 도구(`tools/play-story-ch1.ps1`)의 저장이 실제 걷기와 같은 꼴이 된다.

**2185. 화면의 막 이름 — 1막은 지금 글 그대로, 2막부터 "M막 K장"**(디자인 검토 필요)
- 1막 장의 글은 한 글자도 바뀌지 않는다: " · 이야기 3장", "이야기 — 3장 「…」", "3장 「…」", "%d일차에 3장의 손님이 온다".
- 막 2 이상의 장은 "2막 1장"(K는 그 막 안의 차례, 1부터)이다: " · 이야기 2막 1장", "이야기 — 2막 1장 「…」", "1막"이라는 말은 화면에 쓰지 않는다.
- 까닭: 1막 다섯 장은 이미 "1~5장"으로 판 S-K · 보고서 · 골든에 박혀 있다. 고치면 UI 장 149의 견줌이 다 갈린다. "6장"으로 이어 세면 2 · 3막이 19장까지 가서 이야기의 마디가 화면에 안 보인다. 버린 길: 늘 "M막 K장"(1막 글이 바뀜) · 이어 세기(마디가 안 보임).
- 되돌리기 쉬움: 글 짓기가 함수 하나(`StoryText.chapter_label`)에 모인다.
- 고칠 곳(`scripts/story/story_text.gd`): 새 `static func chapter_label(chapters: Array, index: int) -> String` — 막 1 이하는 `"%d장" % (index + 1)`, 막 m ≥ 2는 `"%d막 %d장" % [m, 같은 막에서 index 앞의 장 수 + 1]`. 상수 `CHAPTER_TAG_FMT`(9행) · `TITLE_FMT`(10) · `CARD_HEAD_FMT`(12) · `PRIOR_HEAD_FMT`(13) · `WAIT_DAY_FMT`(18) · `WAIT_BACK_FMT`(19) · `WAIT_NOW_FMT`(20)의 `%d장`을 `%s`로 바꾸고, 쓰는 곳 70 · 109 · 111 · 186 · 189 · 190행이 `chapter_label`을 넣는다. `chapter_tag(index)`(49행)는 `chapter_tag(index: int, chapters := []) -> String` — 목록이 비면 옛 글. 부르는 곳 `scripts/commission/counter.gd:295`는 `StoryText.chapter_tag(int(info["index"]), day.schedule.chapters)`(한 줄).
- 글자 한도(`TITLE_MAX` 12)는 장 이름 칸만 보므로 그대로다. "2막 1장"은 "1장"보다 세 글자 길다 — 카운터 머리 줄 · 처음 화면 정보 줄의 넘침은 097이 실제 장을 넣을 때 UI 장으로 본다(092의 UI 장은 1막 글뿐).

**2186. 골든 견줌 도구 `tests/golden_mark_diff.ps1`**(일회용이 아니라 남긴다 — 072 · 096이 표시를 더할 때 다시 쓴다)
- `-OldDir <폴더> -NewDir <폴더> -Files <쉼표 목록> -Strip 'story.act.,story.end.'`. ASCII만(PowerShell 5.1).
- 줄마다: 줄 수가 같아야 한다. 쉼표로 나눈 칸마다, `|`로 나눈 조각에서 `-Strip` 접두로 시작하는 것을 뺀 뒤(빈 칸이면 `-`) 옛 칸과 글자까지 같아야 한다. 뺀 조각(더해진 표시)은 **같은 칸의 옛 조각**과 맞아야 한다: `story.act.1` ⇔ 그 칸에 `story.open.` 또는 `story.done.` 조각이 하나 이상, `story.end.<id>.<e>` ⇔ 그 칸에 `story.done.<id>.<첫날>.<e>.<수>`. 더해진 조각이 옛 줄에 이미 있었으면 어긋남이다.
- 출력: 파일마다 `markdiff,<파일>,<줄>,<바뀐 줄>,<첫 바뀐 줄>,SAME|MARKS|FAIL`(SAME = 바이트까지 같음, MARKS = 위 규칙으로만 다름), 실패면 어긋난 줄 셋까지 `markbad,<파일>,<줄 번호>,<까닭>`, 끝줄 `MARKDIFF OK|FAIL`. 종료 코드 0/1.
- 98일차까지만이 아니라 100일 전부에 같은 규칙을 건다(2182 덕분).

**2187. `-Long` · `bandact` · 30일 창 · 500일 골든**
- `tests/run_story_walk.ps1`: 새 스위치 `-Long` = `--days=500 --long`(함께 준 `-Days`가 500이 아니면 `RESULT: FAIL`). 주석 머리에 한 줄.
- `tests/story_walk_main.gd`: `--long` 읽기, `const LONG_GOLDEN_DAYS := 500`, `golden_days`(54행)는 `-Old14`면 42, `days == 500`이면 500, 아니면 100. 500일의 `-WriteGolden` · `-CheckGolden`은 `-Mode base -Hands always`만(기록 손의 500 골든은 없다 — 그 밖은 `_fail`). `-Long`의 기본 손은 지금 base의 기본(`SCORE_HANDS` + `FRAME_HANDS` — 손 여섯)이고, `-Mode only5`(`FIVE_HANDS` — "막 마지막 장 손 셋")도 받는다. 2 · 3막의 마지막 장 손은 그 막의 계획이 더한다.
- `tests/story_walk.gd`:
  - `const ACT_BANDS`(값은 2163 (나) 표 — 임시, 막 로드맵이 고친다). 손 열쇠는 `band_key()`와 같다. 1막 끝은 지금 `bandend`의 값(`END_LOWER` 60 · `END_LIMITS`)을 그대로 쓴다.
    - `always`: 2막 첫 장 78~86 · 2막 끝 220~240 · 3막 첫 장 240~258 · 3막 끝 380~420
    - `half`: 78~105 · 220~270 · 240~290 · 380~470
    - `declinekey`: 78~92 · 220~250 · 240~270 · 380~435
    - `fail`: 78~115 · 220~290 · 240~310 · 380~495
  - `static func bandact_lines(hand: String, summary: Array[Dictionary], chapters: Array) -> PackedStringArray`: 일정의 장에 있는 막마다 — 막 2 이상은 첫 장 줄 `bandact,<손>,<막>,<첫 장 id>,<첫날>,<아래>-<위>,OK|EARLY|LATE|NEVER`, 모든 막은 끝 줄 `bandact,<손>,<막>,<마지막 장 id>,<끝난 날>,<아래>-<위>,…`. 판정은 `band_verdict()`. 띠가 없는 손 · 장이 없는 걷기 · 장이 없는 막은 줄이 없다. 2177의 꼴에 `<아래>-<위>` 칸 하나를 더했다(`band` · `bandend` 줄과 같은 꼴).
  - `ratio_lines()`(695행)에 `long := false` 인자: 참이면 `RATIO_WINDOWS` 뒤에 1일차부터 30일씩(`1-30`, `31-60`, …) 창을 더한다. 자르기 · 열흘 미만 규칙은 지금 그대로.
  - 이 새 줄들은 `walk_line` · `digest_line` 밖이라 골든에 들지 않는다(075 2037의 관례). `run_story_walk.ps1` 68행의 거르기에 `bandact`를 더한다.
- `tests/verify.ps1`: 새 스위치 `-Long`이 단계 둘을 끝에 더한다 — `storygold500`(`-Mode base -Hands always -CheckGolden -Long`) · `storylong`(`-Mode base -Long`, 기본 손 여섯 — 골든 없이 줄만, `bandact,` · `walkratio,` 줄을 찍는다). **`-Long`이 없으면 단계 · 출력이 한 글자도 안 바뀐다.** 머리 주석에 한 줄.
- 새 골든 `tests/golden/story_walk_500.txt`(늘 해냄 손).

**2188. T192 `_flag_sets` — 데이터가 쓰는 막 · 장 끝 표시로 갈래를 더한다**(전부 C3-5 한 커밋 묶음 — fixture 함수가 C3에서 생기므로 C2는 `_flag_sets`를 건드리지 않는다)
- `tests/week2_frame_tests.gd`에 `func _story_mark_flags() -> PackedStringArray`: 실제 의뢰 트리(`CommissionLibrary.load_tree`)와 실제 일정의 이야기 · 소식의 `requires_flags` · `excluded_flags`에서 `story.act.` · `story.end.`로 시작하는 표시를 모은다(정렬, 겹침 없음).
- `_flag_sets()`(680행) 끝에: 모은 표시마다 `base[5] + [표시]` · `base[6] + [표시]`, 그리고 모은 `story.act.<n>`이 있으면 `story.act.1`~`<n>`을 모두 든 누적 갈래를 `base[5]` · `base[6]`에 하나씩.
- 지금 데이터는 이 표시를 안 쓰므로 더해지는 갈래는 0이고 T192의 시간도 그대로다. 사본 계획(096~)이 표시를 쓰면 손대지 않아도 걸린다. 모으는 함수는 T420이 시험용 의뢰로 단언한다.

**2189. 머리 날 파일 300의 시험과 길 A/B**(메인이 대신 고름)
- 기준: C0에서 잰 기본 `tests` 단계(조각 넷의 합) 시간 T0.
- 시험(작업 트리에서만, 커밋하지 않음): `data/days/tail_K.tres`를 `data/days/probe_NNN.tres`(NNN = 99~398일차, K = (NNN − 92) mod 7 + 1) 300개로 베끼고, `day_schedule.tres`에 ext_resource 300과 그 칸을 바꿔 넣는다. 가져오기 뒤 기본 `tests` 단계를 재서 T_A.
- 고름: T_A ≤ 1.5 × T0이면 **길 A**(지금 꼴 그대로 — 코드 0). 넘치면 `BRAVI_TEST_TIMES` 줄(작업 C0-1)로 늘어난 테스트를 찾아 보고서에 적고, **길 B는 092b**(097 앞 — 머리 날 파일이 99일차 뒤에 처음 서는 계획 앞)로 넘긴다. 092b는 시작 전에 규칙 갈래에 `tale_line.gd` · `day_state.gd`를 알린다.
- 길 B의 코드 크기는 092가 읽어서 어림만 적는다(바뀔 함수 · 줄 수 — `tale_line.gd` `build` · `_candidates`, `day_state.gd`의 하루 짓기, T192).
- 끝나면 `git checkout -- data/day_schedule.tres`, `probe_*.tres`와 `.import`를 지우고 `git status --short`가 빈 줄인지 본다.

**2190. 꽉 찬 flags의 재기 — 넘침의 문턱**
- 새 도구 `tests/long_frame_probe.gd`(SceneTree 스크립트) + `tests/run_frame_probe.ps1`(ASCII, `run_story_walk.ps1`의 머리를 본뜸, 판정 `FRAME PROBE OK`). 줄 `probe,<이름>,<값>,<단위>`.
  - `build_now`: 실제 일정 · 이야기 48 · 늘 해냄 손 98일차 꼴의 flags(약 40)로 `TaleLine.build(day_for(98), tales, flags, 98, 3, 1)` 스무 번의 한 번 평균(ms).
  - `build_full`: 실제 이야기를 `duplicate()`해 id만 바꾼 이야기 420(커밋되는 데이터 아님 — 메모리 안), flags 1640(이야기마다 `tale_missed.<id>` · `tale_later.<id>.9999.2`, `pad.<i>` 600, 장 표시 40, `story.tally.400`)으로 같은 재기.
  - `save_2048` · `save_4096`: 그 수의 64자 표시로 `DayState.saved_state()` → `JSON.stringify` → `parse_string` → `restore()` 한 번의 시간(ms)과 JSON 글의 바이트 수.
- 문턱: `build_full`이 100ms를 넘거나, 500 × (`build_full` − `build_now`)가 500일 걷기 한 손 시간(작업 C3)의 0.5배를 넘으면 **넘침**이다. 넘침이면 092는 고치지 않고 보고서 4번 · `docs/BACKLOG.md`에 적고 규칙 갈래에 제안한다(`tale_line.gd`의 `back_day` · `_has_later_mark` · `declines`가 이야기마다 flags를 훑는 것). 안 넘치면 줄만 적는다.

**2191. 읽는 상한 4096과 예산의 셈**
- `scripts/economy/day_state.gd:84` `const FLAG_READ_LIMIT := 1024` → `4096`(이 파일의 다른 줄 0).
- `tests/story_tests.gd` T236(798~854행):
  - ①의 `marks`(803~806행)에 가장 긴 꼴의 장 끝 표시 다섯(`story.end.<24자 id>.declined`)과 `story.act.3`을 더한다.
  - ④의 셈(849행) `schedule.chapters.size()` → `schedule.chapters.size() * 2 + <일정의 서로 다른 막 수>`(장마다 open|done + end, 막마다 act). `print("T236 FLAGS …")`의 칸은 그대로.
  - `_same_set()`(789행)은 4096 × 4096 훑기라 `Dictionary`로 바꾼다(뜻 같음 — 시간만).
- 상한을 그대로 읽는 단언(`pair_tests.gd:507-511` · `tale_tests.gd:290` · `week2_frame_tests.gd:987`)은 상수를 읽으므로 고치지 않는다.

## 작업 목록(커밋 묶음)

공통:
- 구현은 Sonnet 하위 에이전트, 메인이 고른 구현 worktree(아래 `<WT>` — 예 `C:\godot\bravi-076`, 가지 `story-092`)에서. Edit로만 고치고 다시 읽지 않는다. 새 이름은 Grep으로 겹침을 본다. 범위 밖은 고치지 않고 보고만.
- 새 테스트 번호 T415~T420: 시작 전에 공용 가지와 규칙 갈래의 가지에서 `T41[5-9]|T420`을 Grep해 비었는지 본다(겹치면 다음 빈 번호로 밀고 보고서에 적는다).
- 새 테스트 파일 `tests/long_frame_tests.gd`(T415~T420)는 `tests/run_tests.gd`의 `TEST_FILES`에 등록하고, 메인의 조각 목록(`%TEMP%\bravi-078\shardA~D.txt`를 `%TEMP%\bravi-092\`로 베낀 것) 가운데 가장 작은 조각 B에 더한다.
- 확인은 verifier(Haiku). 메인이 먼저 `wait_turn.ps1 -Name <세션 이름> -MaxWaitSec 0`을 백그라운드로 걸어 TURN을 받고 그 이름을 넘긴다. Godot는 한 번에 하나, 작업 트리 경로를 굵게. tests는 조각 넷을 하나씩 전경(timeout 600000)으로 `powershell -ExecutionPolicy Bypass -File <WT>\tests\run_tests.ps1 -Only <조각의 파일 이름들>`, 시간은 `Measure-Command { … }`의 `TotalSeconds`. 출력은 UTF-8 파일로 돌리고 판정 줄만 받는다. 아래 "tests 넷"은 이 꼴이다.

### C0 — 기준 재기(커밋: 테스트 시간 줄 한 가지)

| # | 할 일 | 파일 | 확인 |
|---|---|---|---|
| 0-1 | `tests/run_tests.gd`: 환경 변수 `BRAVI_TEST_TIMES`가 `1`이면 테스트마다 `time,<id>,<ms>`를 찍는다(153~163행의 고리, `Time.get_ticks_usec()`). 없으면 출력 0 변경. `run_tests.ps1`이 출력을 거르면 `^time,`을 통과시킨다 | `tests/run_tests.gd`(+ 필요하면 `run_tests.ps1`) | 변수 없이 tests 넷의 `ALL PASS 84/67/82/81` |
| 0-2 | **바탕 베끼기**: 지금 `tests/golden/` 일곱 파일을 `%TEMP%\bravi-092\golden-before\`로 | — | 파일 일곱 |
| 0-3 | **T0**: `BRAVI_TEST_TIMES=1`로 tests 넷 — 조각마다 초와 `time,` 줄을 `%TEMP%\bravi-092\t0-<조각>.txt`로 | — | 네 초의 합 = T0 |
| 0-4 | UI 바탕(계획 062 관례 — 가져오기 직후의 첫 찍기는 버린다): ① `run_ui_shots.ps1 -Shots %TEMP%\bravi-092\ui-discard` ② `run_ui_shots.ps1 -Shots %TEMP%\bravi-092\ui-before` — **둘째가 바탕**. 단독 `run_ui_shots.ps1`은 PNG를 `-Shots` 폴더 바로 아래 둔다(`ui` 하위 폴더는 `verify.ps1`을 거칠 때만) | — | `ui-before` 바로 아래 PNG 149 |
| 0-5 | 100일 걷기 한 손 시간: `Measure-Command { run_story_walk.ps1 -Mode base -Hands always -SkipImport }` | — | 초 W100 |

### C1 — 막 표시 · 장 끝 표시 · 막 이름 · 골든 다시 쓰기

시작 전(R7): 메인이 `docs/HANDOFF.md`의 규칙 갈래 문단을 보고 그쪽 골든 변경이 공용에 들었으면 그 위로 가지를 다시 세운다. 안 들었으면(지금 — 판 R5c 대기) 그대로 간다.

| # | 할 일 | 파일 · 자리 | 확인 |
|---|---|---|---|
| 1-1 | `act` 칸(2183) | `scripts/story/story_chapter.gd` 끝 | T418 |
| 1-2 | 상수 둘 · `act_flag` · `end_flag` · `with_marks` · `act_problems`, `_closed()`(349행)에 end 표시, `on_close()`(168~174행) 두 길 모두 `with_marks`를 거쳐 돌려줌(2184). 파일 머리 4행의 표시 목록에 둘을 더한다 | `scripts/story/story_line.gd` | T415 |
| 1-3 | `chapter_label` · FMT 일곱 · 쓰는 곳 여섯 · `chapter_tag(index, chapters := [])`(2185) | `scripts/story/story_text.gd` 9~20 · 49~50 · 70 · 109 · 111 · 186~190행 | T417 |
| 1-4 | `chapter_tag` 부르는 줄 | `scripts/commission/counter.gd:295` | T417 · UI 견줌 |
| 1-5 | 저장 도구의 표시(2184 끝) | `tests/story_save.gd` 45~64행 | T407 · 스모크 |
| 1-6 | fixture: `static func with_acts(built: DaySchedule, acts: Array[int]) -> DaySchedule` — 지은 장(새 자원)에만 `act`를 넣는다(불러온 장은 고치지 않음) | `tests/story_fixture.gd` | T415 · T417 |
| 1-7 | 새 테스트(아래 "새 테스트" T415 · T417 · T418) | `tests/long_frame_tests.gd`, `tests/run_tests.gd` `TEST_FILES` | tests 넷 |
| 1-8 | 깨진 단언 고치기: tests 넷을 돌려 FAIL을 모은다. 후보(091 2181): `tests/chapter_tests.gd` T246 · T250 · T258 · T260 · T262, `tests/tale_tests.gd` T308의 불변식, `tests/chain_tests.gd:335`(`story.open.` 셈), `tests/story_tests.gd:765` · T407, `tests/story_screen_tests.gd`, 그리고 `on_close(x) == x` 꼴로 견주는 자리 `tests/chain_tests.gd:203` · 205 · 209, `tests/story_tests.gd:175` · 828(T236 ②). **고치는 법**: 장이 열리거나 닫힌 뒤의 flags를 통째로 견주는 기대값에는 새 표시를 넣는다(거르지 않는다). 셈 · 접두 거르기는 그대로 산다. `tests/pair_tests.gd:471` · 479 · 495(T244 — `story.` 접두를 이미 거름)는 확인만. 고친 단언은 파일:줄로 보고서에 | 그 파일들 | tests 넷 모두 PASS |
| 1-9 | 견줌 도구(2186) | 새 `tests/golden_mark_diff.ps1` | 아래 1-10 |
| 1-10 | 골든 여섯 다시 쓰기 — `<WT>\tests\run_story_walk.ps1`로 차례로: ① `-Mode base -Old14 -Days 42 -WriteGolden` ② `-Mode base -Old14 -Days 42 -NoStory -WriteGolden` ③ `-Mode base -Old14 -Days 42 -Hands always -WriteGolden` ④ `-Mode base -Days 100 -WriteGolden` ⑤ `-Mode base -Days 100 -NoStory -WriteGolden` ⑥ `-Mode base -Days 100 -Hands always -WriteGolden`. 그 뒤 `golden_mark_diff.ps1 -OldDir %TEMP%\bravi-092\golden-before -NewDir <WT>\tests\golden -Files tale_walk_42.txt,tale_walk_42_nostory.txt,story_walk_42.txt,tale_walk_100.txt,tale_walk_100_nostory.txt,story_walk_100.txt -Strip 'story.act.,story.end.'` | `tests/golden/` 여섯 | **기대**: `tale_walk_42` · `tale_walk_42_nostory` · `tale_walk_100_nostory` SAME, `story_walk_42` · `story_walk_100` · `tale_walk_100` MARKS, `MARKDIFF OK`. 다른 판정이 하나라도 나오면 `git checkout -- tests/golden`, 멈추고 메인에 보고(2181) |
| 1-11 | 첫 표시의 날을 적는다: 세 MARKS 파일에서 `story.act.1`이 처음 든 줄(기대: `story_walk_42` 4일차 — 091 2165) | 보고서 | 줄 번호 |

C1 확인(verifier): tests 넷 ALL PASS(조각 B는 +3), `verify.ps1 -Only smoke,storygold,storygold100` → `VERIFY: OK`, `run_ui_shots.ps1 -Shots %TEMP%\bravi-092\ui-c1 -Baseline %TEMP%\bravi-092\ui-before` → `HASH SAME 149 DIFF 0 NEW 0 GONE 0`(C1의 가져오기 직후라 C0-4처럼 첫 찍기 `ui-c1-discard`를 버리고 둘째로 견준다). **`HASH SKIP`(바탕 폴더를 못 찾음)은 `RESULT: OK`여도 실패**로 보고 경로를 고쳐 다시 찍는다.

### C2 — 날 목록 518 · 상한 4096 · 되돌이 단언

| # | 할 일 | 파일 · 자리 | 확인 |
|---|---|---|---|
| 2-1 | `days` 끝에 `ExtResource("tl_1")`~`("tl_7")` 60바퀴, `loop_from = 512`(2182). 긴 한 줄이라 PowerShell로 붙일 글을 짓고 Edit로 넣는다(Bash의 python은 쓰지 않는다). 칸 수는 T419가 센다 | `data/day_schedule.tres` 107 · 109행 | T419 |
| 2-2 | `FLAG_READ_LIMIT` 4096(2191) | `scripts/economy/day_state.gd:84` 한 줄 | T236 |
| 2-3 | T236 셋(2191) | `tests/story_tests.gd` 789 · 803~806 · 849행 | T236 |
| 2-4 | `SCHEDULE_PAIRS`(33행)에 이음매 넷 `[518, 517], [519, 511], [525, 517], [526, 511]`을 더하고 주석을 "loop_from 512 · 날 518의 이음매(092 2182) — 옛 이음매(99 · 105 · 106)는 같은 객체라 그대로 참"으로. T189(415행) `92` → `512`와 글, 421행 고리를 1~120에 더해 505~530도. `_check_week2_order`(762행) `98 · 92` → `518 · 512`와 글. `_flag_sets`(680행)는 **C2에서 건드리지 않는다**(2188은 C3-5) | `tests/week2_frame_tests.gd` | T188 · T189 · T405 |
| 2-5 | `n == 98` 다리의 단언: `_schedule.day_for(99) != _schedule.days[91]` → `_schedule.day_for(99) != _schedule.day_for(92)`, 글 "99일차가 92일차의 하루와 같은 객체가 아님" | `tests/day_smoke.gd:1431-1432` | smoke |
| 2-6 | `SCHEDULE_DAYS_LIMIT` → `ACT1_WINDOW_END`(값 98 그대로, 주석 "1막의 손으로 짠 창의 끝 — 날 목록의 길이가 아니다(092 2182)"), 1271행도 | `tests/story_tests.gd:1241` · 1271 | T407 |
| 2-7 | 새 테스트 T419 | `tests/long_frame_tests.gd` | tests 넷 |
| 2-8 | 다른 깨짐: tests 넷 · smoke의 FAIL을 모아 고친다. `98` · `days.size()`를 박은 단언(Grep `days.size\(\)` · `\b98\b` — `tests/*.gd`)이 후보다. 이미 아는 것: `tests/week_tests.gd:136`(`_check_list_order`, `days.size() == 98` — 목록의 끝이므로 기대 518 · 글 "(기대 518)", 뒤의 순서 검사가 마지막 칸을 기준으로 보면 1막 창 `ACT1_WINDOW_END`로 묶는다). 뜻이 "1막의 창"이면 `ACT1_WINDOW_END`로, "목록의 끝"이면 `days.size()`로 | `tests/` | tests 넷 · smoke |
| 2-9 | **시간**: `BRAVI_TEST_TIMES=1`로 tests 넷 → T2. T2 > 1.5 × T0이면 `time,` 줄을 C0과 견줘 늘어난 테스트를 찾고, **테스트 쪽에서만** 줄인다 — 날 번호를 안 보는 검사는 서로 다른 객체로 한 번씩(`days`의 같은 객체를 다시 보지 않음), 첫 바퀴를 훑는 검사(`story_walk.gd:371` `first_head_day` 꼴)는 `day_for(n)`를 부르는 대신 빈 칸이 없으면 `days[n − 1]`. 게임 코드(`day_schedule.gd`의 `_filled()` 매번 짓기)를 고쳐야 줄면 고치지 말고 멈춰 메인에 보고(규칙 갈래에 먼저 알린다) | `tests/` | T2 ≤ 1.5 × T0 |

C2 확인(verifier): tests 넷 ALL PASS(조각 B는 +4), `verify.ps1 -Only smoke,storygold,storygold100` OK, 그리고 ④ · ⑤(`-Days 100 -WriteGolden` · `-NoStory -WriteGolden`)를 다시 쓴 뒤 `git -C <WT> diff --exit-code -- tests/golden`이 0(**2182 — 날 목록이 1~100일을 한 글자도 안 바꿈**). 0이 아니면 되돌리고 멈춘다.

### C3 — `-Long` · `bandact` · 500일 골든 · 늦게 찬 표시

| # | 할 일 | 파일 · 자리 | 확인 |
|---|---|---|---|
| 3-1 | `-Long` 스위치 · 거르기에 `bandact`(2187) | `tests/run_story_walk.ps1` 23~35 · 59~68행 | 아래 |
| 3-2 | `--long` · `LONG_GOLDEN_DAYS` · 54행 · 96~107행의 거절 규칙 · `-Long`일 때 `bandact_lines` 찍기(166~168행 곁) · `ratio_lines(…, long)` | `tests/story_walk_main.gd` | 아래 |
| 3-3 | `ACT_BANDS` · `bandact_lines` · `ratio_lines`의 `long`(2187) | `tests/story_walk.gd` 16~26 · 582~595 · 695~724행 곁 | T420 |
| 3-4 | `-Long` 스위치 · 단계 `storygold500` · `storylong`(2187) | `tests/verify.ps1` 34~40 · 57~58 · 80 · 97~99행 | `-Long` 없이 `verify.ps1 -Only storygold` 출력이 C2와 같음 |
| 3-5 | fixture: `static func act_tale(id: StringName, from_day: int, until_day: int, requires: PackedStringArray) -> TaleData` — 장 밖 이야기(`chapter` 빈 것), 의뢰는 `_tale()`(233행)의 꼴에 `requires_flags = requires`, `decline_returns` 0. `story_mark_flags(commissions: Array, tales: Array, news: Array) -> PackedStringArray`(2188의 모으는 함수 — `week2_frame_tests.gd`의 `_story_mark_flags`가 실제 데이터로 이것을 부른다). **2188 전체를 이 행에서 한 번에**: fixture 함수 · `week2_frame_tests.gd`의 `_story_mark_flags` · `_flag_sets`(680행) 끝의 갈래 | `tests/story_fixture.gd`, `tests/week2_frame_tests.gd` `_story_mark_flags` · `_flag_sets` | T416 · T420 · T192 |
| 3-6 | 새 테스트 T416 · T420 | `tests/long_frame_tests.gd` | tests 넷 |
| 3-7 | 500일 골든: `run_story_walk.ps1 -Mode base -Long -Hands always -WriteGolden` → `tests/golden/story_walk_500.txt`, 이어서 `-CheckGolden` 두 번 | 새 골든 | `story golden SAME` 두 번 |
| 3-8 | **W500**: `Measure-Command { run_story_walk.ps1 -Mode base -Long -Hands always -SkipImport }` 초. 그리고 `-Mode base -Long`(손 여섯)의 `bandact,` · `walkratio,` 줄 | 보고서 | 1막 끝 `bandact` 줄 여섯(손마다 하나) |

C3 확인(verifier): tests 넷 ALL PASS(조각 B는 +6 — T415~T420), `verify.ps1 -Only smoke,storygold,storygold100` OK(기본 단계의 출력이 C2와 같음 — 줄 수를 견줌), 그리고 긴 걷기 — verifier 도구 상한(600000ms)을 넘지 않게 **나눠 부른다**. 어림: 한 손 500일 W500ₑ = 5 × W100(C0-5). ① `verify.ps1 -Only storygold500 -Long` → `VERIFY: OK`(손 하나). ② `storylong`(손 여섯): 6 × W500ₑ ≤ 480초면 `verify.ps1 -Only storylong -Long` 한 번, 넘으면 손마다 `run_story_walk.ps1 -Mode base -Long -Hands <손> -SkipImport`(always · half · halfb · fail · failhurt · declinekey 여섯 번 따로, 각 `RESULT: OK`). ③ `-Mode only5 -Long`(손 셋)도 3 × W500ₑ ≤ 480초면 한 번, 넘으면 손마다 따로 — 각 `RESULT: OK`. 어림과 고른 꼴을 보고서에 적는다.

### C4 — 재기 · 길 A/B

| # | 할 일 | 파일 | 확인 |
|---|---|---|---|
| 4-1 | 재기 도구(2190) | 새 `tests/long_frame_probe.gd` · `tests/run_frame_probe.ps1` | `FRAME PROBE OK`, `probe,` 줄 여섯(`build_now` · `build_full` · `save_2048` ms · 바이트 · `save_4096` ms · 바이트) |
| 4-2 | 넘침 판정(2190): `build_full` > 100ms, 또는 500 × (`build_full` − `build_now`) > 0.5 × W500 | 보고서 4번 · `docs/BACKLOG.md`(넘치면) | 판정 한 줄 |
| 4-3 | 머리 날 파일 300 시험(2189 — 커밋 안 함): 베낌 → 가져오기 → tests 넷 → T_A → 되돌림 → `git -C <WT> status --short` 빈 줄 | 작업 트리만 | T_A, 고른 길 한 줄 |
| 4-4 | 길 B의 어림(읽어서): 바뀔 함수 · 줄 수 | 보고서 | 표 한 줄 |

C4 확인(verifier): `run_frame_probe.ps1` OK, 되돌린 뒤 tests 넷 ALL PASS(320).

### C5 — 문서(메인)

| # | 할 일 | 파일 |
|---|---|---|
| 5-1 | 결정 2182~2191 줄 열 · 실행 줄 | `docs/DECISIONS.md` |
| 5-2 | 날 목록 줄 고침(아래 "규칙 갈래에 알릴 파일"의 줄 그대로) | `docs/rules/day-and-reputation.md:16` |
| 5-3 | 이야기 손님 절에 한 줄 | `docs/rules/commissions.md` 42행 뒤 |
| 5-4 | 화면의 장 이름 규칙 한 줄(2185 — "1막 장은 N장, 2막부터 M막 K장") | `docs/rules/commissions.md` 「장의 손님」 절(46행 곁) |
| 5-5 | 보고서 `docs/reports/092-long-frame.md`(잰 값 일곱 · 첫 표시의 날 · 고친 단언 목록 · 길 A/B), PROGRESS 끝, BACKLOG(092-1 `ui_shots.gd`의 손으로 지은 flags에 막 · 장 끝 표시가 없음 — 072가 그 표시를 읽는 장을 찍을 때 넣는다. 넘침이면 092-2), 로드맵 091 차례표의 092 끝 표시, CLAUDE.md 9장 진행 중 ① 줄, HANDOFF "다음은 093" | 각 파일 |

## 새 테스트(`tests/long_frame_tests.gd`)

- **T415 막 표시 · 장 끝 표시 쓰기**: fixture 일정(`StoryFixture.schedule` + `with_acts([1, 1, 1, 2, 2])`) 위 순수 함수로 — ① 1장이 열린 `on_close`의 결과에 `story.act.1` 하나, 2장이 열려도 둘이 되지 않음 ② 4장이 열리면 `story.act.2` ③ `on_settle` 해냄 → `story.done.ch1.*`와 `story.end.ch1.kept` ④ 5장(`retry_limit` 2) 짐 → 다시 청함 동안 `story.end.ch5.*` 없음, 마지막 짐 → `story.end.ch5.failed` ⑤ `on_decline`으로 닫힌 열쇠 → `story.end.<장>.declined` ⑥ 옛 저장: `story.done.ch1.5.kept.3` · `story.open.ch2.9.base`만 든 flags에 `on_close`(문이 안 열리는 날) → `story.act.1` · `story.end.ch1.kept`가 하나씩 더해지고 다시 불러도 같음 ⑦ 24자 id의 `story.end.<id>.declined` ≤ 64자 ⑧ `state()` · `tally()` · `finished()`가 표시를 더하기 전과 같은 값.
- **T416 늦게 찬 막 표시**(2165, 새 게임 코드 0): 실제 일정의 바탕 하루 + fixture 이야기 `act_tale(&"tact", 20, 40, ["story.act.2"])`로 `TaleLine` 순수 함수만 — ① 20일차 flags에 표시 없음 → `build(…, 20, 3, 1)`의 줄에 `tact` 없음, `on_close(…, [], 20)`가 `tale_missed.tact`를 적음 ② 25일차 flags에 `story.act.2` · `tale_missed.tact` → `returned`에 `tact`, 줄의 둘째 자리(인덱스 1) ③ 41일차 → 없음(`until_day`) ④ 같은 이야기가 `excluded_flags ["story.act.2"]`면 표시가 든 날에 `tale_missed`를 적지 않음(`on_close` 173행).
- **T417 화면의 막 이름**(2185): ① 실제 장 다섯 — `chapter_tag(i, chapters)` == `" · 이야기 %d장" % (i + 1)`, `chapter_tag(i)`(목록 없이)도 같음 ② 실제 장으로 지은 `title_name` · `closing_card`의 `head` · `prior_head` · 기다림 세 줄이 옛 상수(`"%d장"` 꼴로 손으로 짠 기대 글)와 글자까지 같음 ③ fixture `with_acts([1, 1, 1, 2, 2])`: 3장 "3장", 4장 "2막 1장", 5장 "2막 2장", `closing_card`의 머리 "이야기 — 2막 1장 「시험 4장」".
- **T418 막의 규칙**(2183): 실제 일정 `act_problems` 빈 목록 · 모든 실제 장의 `act` 1, fixture `[2, …]`(첫 장 2) · `[1, 2, 1, …]`(줄어듦) · `[1, 3, …]`(건너뜀) · `[0, …]` 각각 문제 하나 이상.
- **T419 날 목록**(2182): ① `days.size()` 518 · `loop_from` 512 · 빈 칸 0 ② k = 0~426에서 `days[91 + k].resource_path` == `res://data/days/tail_%d.tres` % (k % 7 + 1) ③ n = 1~1100에서 `day_for(n)`가 옛 식(n ≤ 98이면 `days[n − 1]`, 아니면 `days[91 + posmod(n − 92, 7)]`)과 같은 객체 ④ 서로 다른 날 파일 수가 C2 전과 같음(꼬리 일곱 + 제 파일 — `used.size()`를 상수로 박지 않고 `days[0..97]`의 서로 다른 파일 수와 같음으로).
- **T420 걷기의 새 줄과 표시 모으기**(2187 · 2188): ① 손으로 지은 summary(막 1의 장 둘 · 막 2의 장 둘)로 `bandact_lines` — always 손 줄 셋(1막 끝 · 2막 첫 장 · 2막 끝), 띠 안 OK · 밖 EARLY/LATE · 끝나지 않은 장 NEVER, 장 없는 일정 0줄 ② `ratio_lines(…, true)`가 `1-30` 창을 내고 `false`면 옛 줄과 같음 ③ `story_mark_flags`: `requires_flags ["story.act.2"]` · `excluded_flags ["story.end.ch1.kept"]` · `["knot.x"]`인 시험 의뢰 셋 → 두 표시만, 정렬 ④ 실제 데이터의 `story_mark_flags`가 빈 목록(092 시점 — 097 · 096이 이 단언을 고친다고 주석).

## 완료 기준(기계로 센다)

1. tests 320/320(314 + 6) ALL PASS, `verify.ps1`(기본 단계 그대로) `VERIFY: OK`, UI 장 149 가운데 바뀐 장 0(C0-4 둘째 찍기 바탕과 해시 견줌 — `HASH SAME 149 DIFF 0 NEW 0 GONE 0`, `HASH SKIP`은 실패), 이벤트 골든 44 그대로.
2. `golden_mark_diff.ps1` `MARKDIFF OK` — SAME 셋 · MARKS 셋(C1-10). C2 뒤 `git diff --exit-code -- tests/golden` 0.
3. C3 확인의 긴 걷기(`storygold500` · `storylong` — 나눠 부른 꼴) 모두 OK, `story_walk_500.txt` SAME 두 번, `bandact,` 1막 끝 줄 여섯.
4. T2(C2 뒤) · C4 뒤의 tests 시간 ≤ 1.5 × T0.
5. 공용 파일의 줄 수: `git diff --stat <C0 앞> -- scripts/economy/day_state.gd`가 1 insertion · 1 deletion, `scripts/economy/tale_line.gd` · `scripts/economy/day_schedule.gd` 0, `data/`는 `day_schedule.tres` 하나(2 insertions · 2 deletions), 새 `data/` 파일 0. `SAVE_VERSION` 1 그대로(Grep).
6. 보고서에 잰 값 일곱(T0 · T2 · W100 · W500 · `build_now`/`build_full` · `save_2048`/`save_4096`(ms · 바이트) · T_A)과 길 A/B 한 줄, 넘침 판정 한 줄.

## 위험

- **R1 테스트 시간(091 R4)**: 518칸을 훑는 테스트 스물 남짓(`for … in schedule.days` · `first_head_day`)이 `day_for`의 `_filled()` 매번 짓기로 첫 바퀴를 O(n²)으로 돈다. C2-9가 재고 테스트 쪽에서만 줄인다. 게임 코드가 필요하면 멈춘다.
- **R2 골든 견줌의 거짓 통과**: 도구가 빼는 것은 두 접두의 조각뿐이고 더해진 조각마다 옛 줄의 장 표시와 맞춘다. 다른 칸 · 다른 줄은 글자까지 같아야 한다. C2의 `git diff --exit-code`가 날 목록을 따로 막는다.
- **R3 옛 저장의 채움**: `with_marks`가 폐점마다 장 다섯의 상태를 읽는다(`state()` 두 번 × 장 수 — 지금 `open_via`가 이미 하는 일의 몇 배 안). 저장 칸 0, 사용자의 저장은 다음 폐점에 표시가 든다.
- **R4 `TaleLine.build`**: 꽉 찬 flags에서 수십 배가 될 수 있다. 092는 재기만 하고 고침은 규칙 갈래에 제안한다(2190).
- **R5 다른 세션(091 R7)**: 골든 여섯 · `day_schedule.tres` · `day_state.gd`가 겹친다. C1 시작 전에 규칙 갈래의 골든 변경을 확인하고, 아래 절을 HANDOFF로 알린다.
- **R6 500일 골든의 크기**: 늘 해냄 손 500일의 walk · digest 줄 ~1000. 엔딩 뒤 꼬리만 돌아 flags가 고정이라 줄은 길어도 뜻은 단순하다. `-Long`에서만 견준다.

## 뒤 계획에 넘길 것

- **097**(design 1회차 제안): 2막 첫 장이 열리는 순간을 따로 보여 주는 것을 검토 항목에 넣는다(예: 2막 첫 장 카드 머리에 막 이름 「칼 없는 법」을 한 번, 또는 1막 마지막 장 `closing_card`를 '1막 끝'으로). 없으면 '5장' 다음에 갑자기 '2막 1장'이 나와 플레이어가 '1막'이란 말을 못 본 채 막이 바뀐다. 097의 UI 장에서 '2막 1장'으로 카운터 머리 줄이 넘치는지 볼 때 함께 본다.

## 사용자 결정 필요

없음 — 메인이 대신 고름(2182 · 2185 · 2189가 "메인이 대신 고름"). 다음 단계로 넘어가는 결정이 아니다. 2185(화면의 막 이름)는 design 검토로 볼 것을 메인이 고른다(머리 참조).

## 규칙 갈래에 알릴 파일(다른 세션 — R06 · R07)

- `scripts/economy/day_state.gd:84` — `const FLAG_READ_LIMIT := 1024` → `4096`. 이 파일의 다른 줄 0.
- `data/day_schedule.tres:107` — `days` 목록 끝에 `ExtResource("tl_1")`~`("tl_7")` 60바퀴(98 → 518칸, ext_resource 0 변경). `:109` — `loop_from = 92` → `512`. 모든 n일차의 하루는 같은 객체다(1~100일 골든 0 변경).
- `docs/rules/day-and-reputation.md:16` — "99일차부터 92일차로 돌아온다(`loop_from 92` — 계획 075b)" → "99~518일차는 꼬리 판 일곱이 같은 차례로 잇고 519일차부터 512일차로 돌아온다(`loop_from 512` — 계획 092, 뒤의 판 계획이 그 칸을 제 머리 날 파일로 바꾼다)".
- `docs/rules/commissions.md` 42행 뒤 한 줄 — "막 표시 `story.act.<n>`(막의 첫 장이 열린 폐점) · 장 끝 표시 `story.end.<장>.<kept|failed|declined>`(장이 끝날 때 done 표시와 함께) — 이야기 · 사본 · 소식의 `requires_flags` · `excluded_flags`로 거른다(읽는 접두는 점까지). 첫날에 표시가 없으면 그날은 서지 않고, 차면 다시 온 몫(둘째 자리, 하루 하나)으로 `until_day`까지 선다(계획 092)".
- `docs/rules/commissions.md` 「장의 손님」 절(46행 곁) 한 줄 — "화면의 장 이름: 1막 장은 'N장' 그대로, 막 2 이상의 장은 'M막 K장'(K는 막 안의 차례 — `StoryChapter.act`, 계획 092)".
- `scripts/commission/counter.gd:295` — `StoryText.chapter_tag(int(info["index"]))` → `StoryText.chapter_tag(int(info["index"]), day.schedule.chapters)`(한 줄, 1막 글 그대로).
- `tests/golden/`: `story_walk_42.txt` · `story_walk_100.txt` · `tale_walk_100.txt`를 다시 씀(flags 칸에 `story.act.*` · `story.end.*`만 더해짐), `tale_walk_42.txt` · `tale_walk_42_nostory.txt` · `tale_walk_100_nostory.txt`는 다시 써도 바이트가 같음, 새 `story_walk_500.txt`. **규칙 갈래가 골든을 다시 쓰면**: 장이 든 걷기의 flags 칸에 두 표시가 든 꼴이 이제 바탕이다.
- 공용 테스트 · 도구: `tests/week2_frame_tests.gd`(33 `SCHEDULE_PAIRS` · 415 · 421 · 680 `_flag_sets` · 762), `tests/day_smoke.gd:1431-1432`, `tests/story_tests.gd`(789 · 803~806 · 849 T236, 1241 · 1271 `ACT1_WINDOW_END`), `tests/run_tests.gd`(`TEST_FILES` + `BRAVI_TEST_TIMES`), `tests/verify.ps1`(`-Long` 스위치 — 기본 단계 0 변경), `tests/run_story_walk.ps1` · `story_walk_main.gd` · `story_walk.gd`, `tests/story_save.gd`, `tests/story_fixture.gd`, C1-8 · C2-8에서 고친 단언(보고서의 파일:줄 목록). 새 `tests/long_frame_tests.gd` · `golden_mark_diff.ps1` · `long_frame_probe.gd` · `run_frame_probe.ps1`.
- 0줄: `scripts/economy/tale_line.gd`, `scripts/economy/day_schedule.gd`, 평판 · 판정 · 상대 파일. 길 B를 고르면 092b가 시작 전에 `tale_line.gd` · `day_state.gd`를 따로 알린다(2189).
- 같은 줄(verify 단계 목록 · `TEST_FILES` 끝)은 먼저 든 쪽 뒤에 붙인다.
