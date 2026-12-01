# 계획 077 — 메인 보강 ㄱ(바스티아노 신념형 · 니노 필경사 · 주인공의 과거 · 도시 소식 칸)

- 계획 번호: 077 · 버전 **v1** · 2026-12-02
- 개발 단계: 6단계 뒤의 메인 스토리 묶음(진행 중 ①). 로드맵 `docs/plans/074-story-expansion-roadmap.md` v3 "계획의 차례" 370줄. 메인이 대신 고르는 묶음 — 판 S-K-3(손맛 답)을 기다리지 않는다.
- 번호: 결정 **2112~2123**(2111은 옴니버스 방향), 테스트 **T411 · T412**(새 — 작업 0이 두 나무에서 겹침을 Grep, 겹치면 다음 빈 번호). 이 파일을 쓸 때 본 나무에 `StoryNews` · `news_for` · `NEWS_MAX` · `walknews` · `data/story/news` · `closing-story-news`는 0이다.

## 근거

- 범위: 로드맵 370줄(바스티아노 신념형 — 보강 1 · 결정 2016, 니노 필경사 — 3, 주인공의 과거 — 8, 도시 소식 칸 · 카드 · 첫 줄 여섯 — 6 · 결정 2017, 글은 T117, 규칙 세션 "알림 — 폐점 카드"). 결정 2015의 자리 표(243 · 245 · 248 · 250줄), 2016(252~256줄 — 피할 꼴 "조례 쪽이 그를 세웠다 · 부렸다", 고칠 곳 `edict_anselmo` 사연 · `retry_paragraphs` · `retry_text`, 3장 사건 글과 맞물림), 2017(258~260줄 — `StoryNews` 칸, 장의 첫날 + `wait_days`의 폐점에만, 사건 글이 선 날은 서지 않음, 표시 0).
- 사용자 기준: `docs/story/expansion-2026-12-01.md` 17줄(신념형 — 후원자에게 부림받는 꼴이 아니다), 53 · 55줄(보강 6 · 8), 59줄(옴니버스 — 다른 에피소드의 일은 매듭 플래그로 거른 한 줄, 2111). `docs/story/premise.md` 21~27줄(청부 · 부리는 사람에 초점 금지, 중심은 의뢰소를 연 까닭).
- BACKLOG 075c-3(713줄): 장 이야기 UI 장을 `OLD14`에서 실제 일정 · 새 날로 되돌려 다시 찍기 — 077과 함께.
- 로드맵 293 · 303줄: `OLD14`가 가리키는 장 파일의 글 · 장 의뢰를 고친 계획은 `-Old14 -Days 42`로 42일 골든 셋을 다시 쓰고 바뀐 줄이 그 자원 탓뿐인지 적는다.
- 코드 · 데이터로 확인한 것(이 파일을 쓸 때):
  - **골든에는 글이 없다**: `tests/story_walk.gd` `digest_line`(336줄)은 손 · 날 · 지은 줄 이름 · flags · 치른 수 · 소지금 · 평판만 적고, `tests/golden/`에 "조례" · "바스티아노"가 0이다. 글만 고치면 골든 다섯은 SAME이어야 한다.
  - 폐점 카드: `StoryText.closing_card(flags, chapters, day, reputation, summary, tales := [])`(`scripts/story/story_text.gd` 83~131줄) — 칸 여섯 `prior_head · prior · head · mood · body · progress`, body는 열림(`story_opened`) → 끝(`story_ended`) → 다시 청함(`story_retry_day`) → 기다림의 틀의 말(`_waiting_line`, 열린 장에만). 화면은 `scripts/economy/closing.gd` 154줄(호출) · 206~225줄(`_build_story_card`의 `rows` 표). `STORY_RECT` 480 × 500(31줄).
  - `DaySchedule`(`scripts/economy/day_schedule.gd`)의 칸은 `days` · `tales` · `loop_from` · `chapters`. `tests/old14.gd`의 `schedule()`(40줄)은 `DaySchedule.new()`로 짓는다 — 새 칸은 `OLD14`에서 비어 있다.
  - 장의 첫날: `StoryLine.state(flags, id)["first"]`(done이면 done 표시의 첫날). 다시 청하는 장(5장 `retry_limit` 2)은 진 뒤 open 표시의 첫날이 옮겨진다(188~190줄).
  - 장 열쇠: `decline_returns` 2 · `decline_wait_days` 2(`data/tales/scar_nino.tres` 등) — 돌려보내면 첫날 + 2 · + 4에 다시 온다. 장 사이 `gap_days` 6, `min_day` 5 · 20 · 33 · 46 · 60.
  - 글 한도(`StoryText` 23~30줄): 사건 글 120 · 문단 하나, 형편 40, 사연 280 · 문단 둘, 갈래 · 다시 청함 문단이 있으면 열쇠 사연은 문단 하나이고 사연 + 문단 ≤ 280(`text_problems` 151~185줄). 의뢰 사연 일반은 T117. 버릇 귀띔 낱말 T349 ④(`docs/rules/commissions.md` 10줄 — 10 바스티아노 "막히면", 08 코르넬리아 "빗금", 이야기 열쇠는 한 문단의 끝에 귀띔).
  - 지금 글(손셈 길이): `edict_anselmo` 사연 ≈ 202(갈래 `letgo` ≈ 61 — 합 264), `scar_nino` 사연 ≈ 211(갈래 `page` ≈ 48 · `base` ≈ 42), `guild_matteo` 사연 ≈ 212(문단 둘), 4장 끝 글 셋 ≈ 99 · 88 · 74, 2장 `open_text` ≈ 78, 5장 `open_text` ≈ 64.
  - "조례 쪽"이 그를 세우는 글: `edict_anselmo.tres` 21줄("조례 쪽이 도전장을 보냈소. 바스티아노를 세워"), `chapter_04.tres` 39~41줄(끝 글 셋의 "조례 쪽이 (바스티아노를 · 그를) 앞세우리라"), `chapter_05.tres` 37줄(`retry_paragraphs[0]` "조례 쪽이 도전장을 다시 보냈소"), 39줄(`open_text` "조례 쪽 이름들 아래에 바스티아노의 서명"), 40줄(`retry_text` "조례 쪽이 도전장을 다시 써"). `edict_anselmo`의 `decline_line`("조례 쪽은 … 떠들 거요")은 세운다는 뜻이 아니라 그대로 둔다.
  - 3장 사건 글(`chapter_03.tres` 40~42줄 "판을 꾸민 사람의 자리에 바스티아노")과 `scar_nino` 사연("그날의 판을 꾸민 사람이 바스티아노라더군요")은 건너편 장부 · 니노의 눈으로 본 말이다. 신념형("그는 그 판을 조례가 요구한 판을 절차대로 세운 것으로 믿는다")과 어긋나지 않고 오히려 맞선다 — **3장 파일은 고치지 않는다**(2115).
  - 니노의 얼굴: 4장 `open_text` "그날 이후 처음 보는 얼굴이었다" — 2장에서 주인공이 그의 얼굴을 보면 어긋난다. 니노의 이름은 1장 열쇠(`sheath_adele` "니노의 누이 아델레")부터 안다.
  - 장 UI 장: `tests/ui_shots.gd`의 실제 장 열(127~153줄 — 1장 10 · 2장 8 · 3장 9 · 4장 9 · 5장 11, 모두 47장)은 `_ch1_schedule()`(1463줄 — `Old14.schedule()`)과 날 상수(`CH2_FIRST_DAY` 9 · `CH3_FIRST_DAY` 11 · `CH4_FIRST_DAY` 14 · `CH5_FIRST_DAY` 17, `CH1~4_DONE_AT` — 1594~1924줄)를 쓴다. 실제 일정은 `_real_first_day()`(931줄)처럼 `load(Session.SCHEDULE_PATH)`.
  - `tests/chapter_tests.gd` 661줄의 `_res_files(CHAPTER_DIR)`가 `data/story/`의 파일을 장으로 읽는다 — 하위 폴더 `news/`가 끼지 않는지 구현자가 `_res_files`를 본다.
- 지금 수(076c 끝): tests 310(조각 A 84 · B 65 · C 82 · D 79) · UI 147 · 골든 다섯 SAME.

## 목표와 범위

이번 작업으로 확인할 결과:

1. 바스티아노의 동기가 신념형으로 읽힌다 — 4장 갈래 문단 · 4장 끝 글 · 5장 사연 · 5장 다시 청함 · 3~4장 사이 소식에서 그는 **조례의 이름으로 스스로 청하는 사람**이고, "조례 쪽이 그를 세웠다 · 앞세운다"로 읽히는 글은 실제 데이터에 0이다(2112).
2. 니노가 길드의 필경사로 장 사이에 비친다 — 2장 사건 글(얼굴 없이), 도시 소식 둘, 4장 곁 마테오의 사연 한 줄(2113).
3. 주인공의 과거 — 5장 사건 글 한 문장에서 바스티아노가 내 옛 버릇("먼저 들어가는 칼")을 안다(2114).
4. 도시 소식 칸이 선다 — `StoryNews` 자원 · 폐점 카드의 한 줄 · 첫 줄 여섯. 늘 해냄 손의 100일 걷기에서 여섯이 모두 선다(`walknews`), 장의 사건 글이 선 폐점에는 서지 않는다(2116~2121).
5. 장 이야기 UI 장 47장이 실제 일정 · 새 날 위에서 다시 찍히고, 소식 장 하나가 더해진다(UI 148 — BACKLOG 075c-3 닫음).
6. 글만 고쳤으므로 `OLD14` 42일 골든 셋 · 100일 골든 셋이 SAME이다(2122).

범위 밖: 아델레 · 세라피나의 매듭 · 증인 칸(088), 엔딩(072), 장 문 칸(고치지 않음 — `tests/story_save.gd` `MIN_DONES` · T407 그대로), 상대 · 판정 · 봇 판(0줄), 새 그림(0).

## 설계 결정

2112. **바스티아노 — 신념형의 글**(2016을 글로. 메인이 대신 고름 — 아래 초안). 그가 "조례의 이름으로 스스로 청했다"를 주어로 쓴다. 고치는 칸과 초안은 아래 "글의 초안" ①~⑥. `edict_anselmo`의 `decline_line`(조례 쪽이 떠든다)은 무리의 말이지 그를 세우는 말이 아니라 그대로 둔다. 되돌리기 쉬움(글 칸만).

2113. **니노 — 길드의 필경사**: 2장 `open_text`는 얼굴 없이 쪽지의 떨리는 글씨로만 비친다(4장 "그날 이후 처음 보는 얼굴"을 지킨다). 이름은 도시 소식(2장 첫날 + 1)이 처음 말하고, 4장 곁 마테오의 둘째 문단이 "아버지 곁의 필경사 니노"를 말한다. 5장 `letgo` 갈래의 "니노가 길드에 다녀갔소"는 길드에서 일하는 사람에게 어색해 "필경을 하다 말고 내게 왔소"로 고친다. `scar_nino` 사연은 그대로("이 손은 이제 펜까지는 쥐어요").

2114. **주인공의 과거 — "먼저 들어가는 칼"**: 첫머리 글(`chapter_01.tres` 45줄 "먼저 들어간 칼이었고")의 그 버릇을 바스티아노가 안다. 5장 `open_text`의 도전장 끝 한 줄 "그날처럼 먼저 들어오시오. 당신 칼은 늘 그랬소." — 그날의 판을 세운 사람이라 그날 주인공의 칼을 봤다. 막고 받아넘기는 지금의 손(섣부른 공격이 벌을 받는 규칙)과 이야기가 맞물린다. 열린 폐점의 글이라 모든 손이 본다.

2115. **3장은 그대로**: "판을 꾸민 사람"(장부 · 니노의 눈)과 "조례가 요구한 판을 절차대로 세웠다"(그의 믿음)는 맞서는 두 말로 둔다. 4장 `page` 갈래가 그 맞섬을 한 줄로 잇는다("그는 그 판도 조례대로 세웠을 뿐이라 해요"). 고칠 글이 장 파일 밖에 없어 BACKLOG 0줄.

2116. **`StoryNews` 자원**(2017의 꼴 + 칸 하나): `scripts/story/story_news.gd`(`class_name StoryNews extends Resource`) — `id: StringName`(24자 `[a-z0-9_]`) · `text: String`(60자 · 문단 하나 — `StoryText.NEWS_MAX` 60) · `after_chapter: StringName` · `wait_days: int` · `needs_end: String` · `requires_flags: PackedStringArray` · `excluded_flags: PackedStringArray`. **`needs_end`는 2017에 더한 칸**: `""` = 그 장이 열렸거나 끝났으면 됨, `"done"` = 끝났어야 함(아무 끝), `"kept"` · `"failed"` · `"declined"` = 그 끝이어야 함. 까닭: 3장의 이름(바스티아노)을 말하는 소식이 3장 열쇠를 미룬 손에게 장부보다 먼저 서면 안 된다. 목록은 `DaySchedule.news: Array[StoryNews]`(새 칸 — 비면 지금과 같다. `OLD14`는 비어 있다). 파일은 `data/story/news/<id>.tres`.

2117. **표시 규칙**(2017 그대로, 함수로 적음): `StoryText.news_for(flags, chapters, news, day, event) -> StoryNews` — 목록 차례로 처음 맞는 하나. 맞음 = `after_chapter`의 상태가 none이 아니고, 그 첫날 + `wait_days` == `day`(폐점하는 날), `needs_end`가 맞고, `requires_flags`가 모두 있고 `excluded_flags`가 하나도 없고, `event`가 거짓. `closing_card`에 마지막 인자 `news := []`를 더하고, 카드가 서는 날에만 `event` = (`opened_chapter` · `ended_chapter`가 있음 또는 `retry_day` > 0)으로 불러 맞으면 `card["news"]` = 그 글. 저장 표시 0(날로 정해져 다시 보이지 않는다). 빈 `news`면 카드가 한 글자도 다르지 않다(T412 ⑧).

2118. **소식 데이터의 규칙**(T411이 지킴): ① id 규칙 · 겹침 없음, ② 글 1~60자 · 문단 하나, ③ `after_chapter`가 일정의 장이고 마지막 장이 아니며 `retry_limit` 0(첫날이 옮겨지지 않는 장), ④ `1 ≤ wait_days ≤ 다음 장 min_day − 그 장 min_day − 2`(늘 해냄 손에서 다음 장이 열리는 폐점과 겹치지 않음)이고 그 장 열쇠의 다시 오는 날(`k × decline_wait_days`, k = 1..`decline_returns`)이 아니다, ⑤ `needs_end` ∈ {"", done, kept, failed, declined}, ⑥ `requires_flags` · `excluded_flags`의 표시는 데이터가 남기는 것(모든 의뢰의 `sets_flags` · `success_flags`)이고 한 줄 안에서 겹치지 않는다, ⑦ 같은 자리(장 · `wait_days`)의 두 줄은 서로 배타적이다(`needs_end`가 서로 다른 끝이거나 한쪽의 `requires_flags`가 다른 쪽의 `excluded_flags`에 있음), ⑧ `data/story/news/`의 파일과 `DaySchedule.news`가 같은 집합(고아 0). 늦게 열린 손에서 다음 장이 그 폐점에 열리면 소식은 서지 않는다(받아들임 — `walknews`가 보인다).

2119. **첫 줄 여섯**(메인이 대신 고름 — 아래 "글의 초안" ⑩): 1장 + 3 간판의 낙서, 2장 + 1 니노 필경사, 2장 + 3 건너편 간판의 쪽지, 3장 + 3 바스티아노의 술집 말(`needs_end` done), 4장 + 1 니노의 장부 한 줄(`needs_end` kept), 4장 + 3 길드 투표. 매듭 플래그로 거른 줄은 077에 없다 — 연계 계획(079~)이 제 줄을 더할 때 `requires_flags`(`knot.<연계>`)로 거른다(2111).

2120. **화면**: `closing.gd` `_build_story_card`의 `rows`에 `["news", "StoryNews", 18, Color.WHITE, true]`를 `mood` 다음 · `body` 앞에. 머리말 없이 글만(임시 — 손맛에서 바꾸기 쉬움). 찍기 장 `closing-story-news`(목록 끝 — 실제 일정, 3장이 끝난 뒤 36일차 폐점에 바스티아노 줄)를 더한다. 장 이야기 UI 장 47장을 실제 일정 · 새 날로 옮긴다(BACKLOG 075c-3 — 작업 C3).

2121. **걷기 줄 `walknews,<손>,<날>,<id>`**: 새 머리 줄(기존 `walk` · `digest` 줄의 칸 0 변경). `story_walk.gd` `_frame_close`(491줄~)가 열림 · 끝 · 다시 청함을 이미 아는 만큼 `event`를 짓고 `StoryText.news_for(after_flags, schedule.chapters, schedule.news, n, event)`를 부른다. `tests/run_story_walk.ps1`의 줄 거름 정규식(68줄 근처 — `walkgapwin`이 든 줄)에 `walknews`를 더한다.

2122. **골든**: 글 칸 · 사연만 고치고 걷기의 손은 글을 읽지 않으며 골든에 글이 없으므로 `OLD14` 42일 셋 · 100일 셋 · nostory 모두 **SAME이 기대**다. 로드맵 293줄의 "다시 쓰기"는 비교로 갈음한다 — SAME이면 다시 쓰지 않고(같은 파일이 된다) 보고서에 "장 글 · 장 의뢰의 글을 고쳤으나 골든에 글이 없어 SAME" 한 줄. DIFF면 멈추고 메인이 까닭을 본다(글 밖의 변경이 섞인 것).

2123. **커밋 차례**: 작업 0 → C1(글) → C2(소식 칸 · 테스트 · 걷기) → C3(UI 장) → C4(문서).

## 글의 초안

길이는 손셈(±3)이다. 한도는 T117 · `text_problems` · T349 ④가 잰다 — 넘거나 떨어지면 구현자는 글을 줄이지 말고 보고하고 메인이 고친다. 버릇 귀띔은 제 자리 그대로다(바스티아노 "공격이 막히면 크게 휘두르오/휘둘러요"는 열쇠 사연 한 문단의 끝, 코르넬리아 "빗금"은 마테오의 첫 문단).

**4장 `data/story/chapter_04.tres`**
- ① 갈래 `page`(12줄, ≈ 47 — 사연 + 문단 ≈ 259): "세라피나의 장부 한 쪽을 받아 내셨다지요. 그는 그 판도 조례대로 세웠을 뿐이라 해요."
- ② 갈래 `base`(20줄, ≈ 42 — 합 ≈ 254): "그 이름은 건너 건너 들었어요. 조례가 자기 손을 지켰다고 믿는 사람이래요."
- ③ 끝 글 셋(39~41줄)의 마지막 문장만 바꾼다:
  - `end_text_kept` · `end_text_failed`: "조례 쪽이 바스티아노를 앞세우리라는 말이 돈다." → "바스티아노가 조례의 이름으로 끝을 보는 판을 청하리라는 말이 돈다."(≈ 110 · 99)
  - `end_text_declined`: "조례 쪽이 그를 앞세우리라는 말이 돈다." → "그가 조례의 이름으로 끝을 보는 판을 청하리라는 말이 돈다."(≈ 85)

**5장 `data/commissions/story/edict_anselmo.tres` `dialogue`(문단 하나, ≈ 203 — `letgo` 합 ≈ 272)**
- ④ "길드장 안셀모요. 바스티아노가 조례의 이름으로 도전장을 냈소. 옛 조례대로 끝을 보는 결투요. 젊어서 조례 덕에 칼 든 손을 지킨 사람이라, 조례를 칼의 끈이라 믿소. 길드가 공증하니 이 판이 피 없이 끝나면 조례를 고치기로 했소. 그를 베지 말고 받아넘긴 틈에 칼 쥔 쪽 위를 쳐 칼만 떨구시오. 한 번에는 놓지 않을 거요. 그는 공격이 막히면 크게 휘두르오."
  - 뺀 것: "아들 녀석이 광장에서 이 가게 이야기를 듣고 왔더군"(4장 곁 마테오를 잇던 줄 — 마테오의 사연이 길드 쪽을 이미 잇는다).

**5장 `data/story/chapter_05.tres`**
- ⑤ `letgo`(12줄, ≈ 68): "니노가 필경을 하다 말고 내게 왔소. 바스티아노의 손등에 난 줄을 보았다더군. 이 판도 그렇게 끝나면 자기도 놓겠다 했소."
- ⑥ `retry_paragraphs[0]`(37줄, ≈ 55): "바스티아노가 도전장을 다시 냈소. 지난 판의 소문에 기세가 올랐더군. 길드는 공증을 거두지 않았소." · `[1]`은 그대로.
- ⑦ `retry_text`(40줄, ≈ 49): "바스티아노는 칼을 거두지 않았다. 제 손으로 도전장을 다시 써 %d일차에 보낸다고 한다."
- ⑧ `open_text`(39줄, ≈ 108): "길드의 사환이 봉한 도전장을 두고 갔다. 바스티아노가 제 이름으로 쓴 것이었다. 끝에 한 줄이 덧붙어 있었다. \"그날처럼 먼저 들어오시오. 당신 칼은 늘 그랬소.\" 벽의 칼집은 끈을 맨 그대로다."

**2장 `data/story/chapter_02.tres`**
- ⑨ `open_text`(29줄, ≈ 105): 지금 글 끝에 " 쪽지의 글씨는 또박또박했지만 획 끝마다 떨렸다."를 더한다.

**4장 곁 `data/commissions/story/guild_matteo.tres` `dialogue` 둘째 문단 끝(≈ 249)**
- ⑨b " 아버지 곁에서 장부를 적는 필경사 니노가 이 가게를 일러 줬어요."를 더한다.

**도시 소식 `data/story/news/`(⑩ — 2119, 차례가 곧 `DaySchedule.news`의 차례)**

| 파일 · id | `after_chapter` | `wait_days` | `needs_end` | 글(≤ 60) |
|---|---|---|---|---|
| `sign_scrawl` | `sheath` | 3 | "" | 문을 닫으며 보니 간판의 '첫 피까지' 아래에 누가 숯으로 '겁쟁이'라고 써 두었다. |
| `nino_scribe` | `hearing` | 1 | "" | 길드에 새 필경사가 들었다. 니노라는 젊은이인데, 오른손으로 펜을 천천히 쥔다고 한다. |
| `cross_notice` | `hearing` | 3 | "" | 건너편 의뢰소 간판 아래에 '첫 피까지도 받음'이라는 쪽지가 붙었다가 이튿날 떨어졌다. |
| `bastiano_tavern` | `ledger` | 3 | done | 바스티아노가 술집에서 말했다고 한다. 젊은 날 조례가 아니었으면 제 칼 든 손은 골목에 남았을 거라고. |
| `nino_ledger` | `scar` | 1 | kept | 니노가 길드 장부 끝에 이 가게의 판을 적어 넣었다고 한다. 첫 피까지, 라고. |
| `guild_vote` | `scar` | 3 | "" | 길드가 조례를 고칠 안을 두고 표를 모았다. 한 표가 모자라 공증에 맡기기로 했다고 한다. |

- 늘 해냄 손의 날: 8 · 21 · 23 · 36 · 47 · 49일차. 모두 2118 ④ 안(다음 장까지 15 · 13 · 13 · 14일, 다시 오는 날 2 · 4 피함).
- `cross_notice`는 088(세라피나의 매듭 — 건너편이 간판을 고친다)의 앞 그림자다. 088은 이 줄과 어긋나지 않게 쓴다(쪽지는 붙었다 떨어졌을 뿐).
- `guild_vote`(4장 + 3)는 마테오(4장 + 2 — "안을 길드에 올린다는 소문")의 다음 날이고 5장 사연("길드가 공증하니")으로 잇는다.

## 작업 목록

구현은 Sonnet 구현자(worktree `C:\godot\bravi-076`에 새 가지 `story-077` — 076c처럼, 공용 `stage6-content`에 빨리 감기로 넣는다)가 하고, Godot를 돌리는 확인은 모두 verifier(Haiku)의 V 단계다. 메인 · 구현자는 테스트 · Godot를 직접 돌리지 않는다(구현자는 고친 파일과 diff 요약만 돌려준다).

- **차례**: V 단계마다 메인이 먼저 `powershell -ExecutionPolicy Bypass -File C:\godot\bravi\tests\wait_turn.ps1 -Name story-077 -MaxWaitSec 0`을 백그라운드로 걸어 "TURN" 알림을 받고 같은 이름을 verifier에게 넘긴다(verifier는 한 번만 부르고 기다리지 않는다). 끝나면(실패해도) `-Release`. 폴링 · `sleep` 금지.
- **tests는 조각 넷을 전경으로**(결정 2061, 076c 계획 224줄의 꼴): `tests/run_tests.ps1 -Only <조각 파일 이름 전부>`, PowerShell timeout 600000, 둘째부터 `-SkipImport`, 조각 목록은 `%TEMP%\bravi-076c\shardA~D.txt`(새 테스트는 기존 파일 `story_screen_tests.gd`에 들어 조각 목록이 그대로다). 조각마다 PASS 수를 적는다. 메모리 부족으로 꺼지면 그 단계를 전경 · 한 단계씩 다시 돌고 실패로 세지 않는다.
- verifier의 출력은 UTF-8 파일(`%TEMP%\bravi-077\`)로 받고 판정 줄만 돌려받는다.
- 구현자에게: 불러온 자원은 고치지 않는다(사본), 새 이름을 Grep해 겹치지 않게, `.tres`의 `load_steps`와 ext_resource id를 맞춘다, **편집은 파일 하나 · 칸 하나씩 작게**, 떨어진 단언은 고치지 말고 보고(메인이 고른다), 기존 `walk` · `digest` 줄의 칸 0 변경, 글은 위 초안을 글자 그대로(바꾸고 싶으면 보고).

### 작업 0 — 바탕(메인)
- `git status`가 깨끗하고 HEAD가 `74cc556` 또는 그 뒤.
- 두 나무(`C:\godot\bravi` · `C:\godot\bravi-r02b`)에서 결정 2112~2123 · `T411` · `T412` · 새 이름(`StoryNews` · `news_for` · `NEWS_MAX` · `walknews` · `closing-story-news` · `data/story/news`)이 0인지 Grep.
- 아래 "규칙 갈래에 알릴 파일"을 `docs/HANDOFF.md`의 알림 줄로 커밋.
- **V0**(verifier): `tests/verify.ps1 -Only ui -Shots <S0>` → UI 147장(바탕).

### C1 — 글(데이터만)

| # | 파일 | 할 일 | 확인 |
|---|---|---|---|
| ① | `data/story/chapter_04.tres` | 초안 ① ② ③ | `text_problems` · T117 |
| ② | `data/commissions/story/edict_anselmo.tres` | 초안 ④ | T117 · T349 ④ · `text_problems` |
| ③ | `data/story/chapter_05.tres` | 초안 ⑤ ⑥ ⑦ ⑧ | `text_problems` |
| ④ | `data/story/chapter_02.tres` | 초안 ⑨ | `text_problems` |
| ⑤ | `data/commissions/story/guild_matteo.tres` | 초안 ⑨b | T117 · T349 ④ |
| ⑥ | (보고) | 구현자가 `data/`에서 "조례 쪽이" · "세워" · "앞세우"를 Grep해 `edict_anselmo`의 `decline_line` 밖에 0인지 | 목표 1 |

- **V1**(verifier, 차례 `story-077`): ① tests 조각 넷 → **310** ALL PASS. ② `tests/verify.ps1 -Only storygold` → `OLD14` 42일 SAME, `tests/run_story_walk.ps1 -Mode base -Old14 -Days 42 -NoStory -Hands calm,hurt,decline` → nostory SAME. ③ `tests/verify.ps1 -Only storygold100` → SAME.
- 커밋 C1.

### C2 — 도시 소식 칸 · 테스트 · 걷기

구현자는 두 걸음으로 나눈다 — **C2a**(①~⑦) → 메인이 diff를 보고 → **C2b**(새 구현자에게 경로 · 계획 버전 · C2a의 diff 요약을 넘김, ⑧~⑩).

| # | 파일 | 할 일 | 확인 |
|---|---|---|---|
| ① | `scripts/story/story_news.gd`(새) | 2116의 칸, 칸마다 한 줄 주석(까닭만) | T411 |
| ② | `scripts/economy/day_schedule.gd` | `@export var news: Array[StoryNews] = []`(주석 한 줄 — 비면 지금과 같다, 결정 2116) | T412 ⑧ |
| ③ | `scripts/story/story_text.gd` | `NEWS_MAX := 60`, `news_for`(2117), `closing_card`에 `news := []`(마지막 인자) · `card["news"]`, 데이터 검사 `news_problems(news, chapters, tales, all_flags) -> PackedStringArray`(2118 ①~⑦ — 순수 함수, T411이 부름) | T411 · T412 |
| ④ | `scripts/economy/closing.gd` | 154줄 호출에 `day.schedule.news`, `rows`에 2120의 줄 | T412 ⑨ |
| ⑤ | `data/story/news/*.tres` 여섯 | ⑩ 표(파일 하나씩) | T411 |
| ⑥ | `data/day_schedule.tres` | `news` 목록(⑩ 표의 차례) | T411 ⑧ |
| ⑦ | `tests/chapter_tests.gd` | 661줄 `_res_files(CHAPTER_DIR)`가 하위 폴더를 읽으면 `StoryChapter`가 아닌 것을 건너뛰는지 확인(이미 `continue` — 보고만) | V2 ① |
| ⑧ | `tests/story_screen_tests.gd` | **T411**(실제 데이터 — `news_problems`가 빔, ⑧ 고아 0, INFO "소식 N줄 · 장마다 a/b/c/d") · **T412**(시험용 장 — ① 첫날 + wait 그날만 서고 앞뒤 날은 없음 ② 장이 none이면 없음 ③ 열림 · 끝 · 다시 청함의 날은 없음 ④ `needs_end` 다섯 값 ⑤ requires · excluded ⑥ 같은 날 둘이면 목록의 처음 ⑦ 마지막 장이 끝난 뒤 카드가 없으면 없음 ⑧ `news` 빈 목록이면 `str(card)`가 인자 없는 호출과 같음 ⑨ 폐점 씬의 `StoryNews` 칸 — 521줄의 짝 표에 `["StoryNews", "news"]`, 소식이 없는 날은 칸 없음 ⑩ `news_problems`가 어김 일곱(2118 ①~⑦)을 각각 잡음) | T411 · T412 |
| ⑨ | `tests/story_walk.gd` · `tests/story_walk_main.gd` · `tests/run_story_walk.ps1` | `walknews`(2121) | V2 ③ |
| ⑩ | (보고) | 구현자가 `closing_card(` 호출처를 Grep해 `closing.gd` 밖(테스트 · `ui_shots.gd`)은 인자 그대로 두었음을 적는다 | — |

- **V2**(verifier, 차례 `story-077`): ① tests 조각 넷 → **312** ALL PASS, T411 INFO 줄. ② `tests/verify.ps1 -Only storygold` → SAME, nostory 명령(V1 ②) → SAME. ③ `tests/run_story_walk.ps1 -Mode base -Hands always,half,halfb,declinekey,fail,failhurt` → `walknews` 줄 전부와 `band` · `bandend` · `walkvia` 줄을 파일로(완료 기준: `walknews,always`가 여섯 id를 8 · 21 · 23 · 36 · 47 · 49일차에 하나씩). ④ `tests/verify.ps1 -Only storygold100` → SAME. ⑤ `tests/verify.ps1 -Only smoke` → OK.
- 커밋 C2.

### C3 — 장 이야기 UI 장을 실제 일정으로 · 소식 장(BACKLOG 075c-3)

| # | 파일 | 할 일 | 확인 |
|---|---|---|---|
| ① | `tests/ui_shots.gd` | `_ch1_schedule()`(1463줄)을 `load(Session.SCHEDULE_PATH)`로, `CH2~5_FIRST_DAY`를 20 · 33 · 46 · 60으로, `CH1~4_DONE_AT`과 각 장 함수의 날 · 평판 · 해낸 수를 실제 문(평판 · 해낸 일 · 날 · 뜸 · 매듭 — 3장 `knot.dyers`, 4장 매듭 2 = `knot.dojo` · `knot.fathers_sword`)에 맞춤. `closing-chN-open`의 기존 오류 줄(열림 확인)이 그대로 지킨다 | V3 ① 오류 0 |
| ② | `tests/ui_shots.gd` | 목록 끝(157줄 다음)에 `closing-story-news`(2120 — 실제 일정, 1~3장 done(3장 kept, 첫날 5 · 20 · 33), 36일차 폐점, 결투 셋. `StoryNews` 칸의 글이 `bastiano_tavern`의 글과 다르거나 그날 `story_opened` · `story_ended`가 있으면 `push_error`) | V3 ① |
| ③ | (보고) | 구현자가 47장 가운데 소식 날에 떨어지는 장(예: 3장 진행 = 2장 첫날 + 1의 `nino_scribe`, 5장 진행 = 4장 첫날 + 1의 `nino_ledger`)을 적는다 — 소식이 서는 것은 그대로 둔다 | 메인이 V3 판정에 씀 |

- `OLD14`를 쓰는 다른 찍기(`_story_sched` · `_knot_sched` — 시험용 장 열)는 그대로다.
- 장이 커지면(① diff가 400줄을 넘으면) 메인이 C3를 077b로 가른다(같은 번호라 `/clear` 없이 잇는다).
- **V3**(verifier, 차례 `story-077`): ① `tests/verify.ps1 -Only ui -Shots <S1>` → **148**, 오류 줄 0, S0과 기계로 견줌 → 기대: DIFF = 장 이야기 47장(127~153줄의 이름)뿐, 새 장 하나, 나머지 100장 SAME. (C3는 테스트가 읽는 파일을 고치지 않아 tests는 다시 돌지 않는다 — 구현자가 `ui_shots.gd` 밖을 고쳤으면 V2 ①을 다시.)
- **눈 판정**(새 하위 에이전트 `sonnet`, 메인은 장을 Read하지 않는다): `closing-story-news` · `counter-ch5-letgo` · `counter-ch4-base` · `counter-ch4-side` · `closing-ch5-open` — 볼 것: 글이 잘리지 않음, 소식 줄이 형편 줄 아래 · 진행 줄 위, 카드가 장부와 겹치지 않음. 판정 줄만 받는다.
- 커밋 C3.

### C4 — 문서(메인)
- `docs/DECISIONS.md` 2112~2123 한 줄씩.
- `docs/rules/commissions.md` 46줄: 5장 "조례 쪽의 도전장" → "바스티아노가 조례의 이름으로 낸 도전장", 화면 끝에 "폐점 카드의 형편 줄 아래 도시 소식 한 줄(`StoryNews` · `DaySchedule.news` — 장의 첫날 + `wait_days`의 폐점, 사건 글이 선 날은 없음, 결정 2116~2118)". `docs/rules/day-and-reputation.md`는 폐점의 카드를 세부로 말하지 않으므로 0줄.
- BACKLOG 075c-3 닫음. 로드맵 074 370줄에 "끝(…)". `docs/PROGRESS.md` 끝, 보고서 `docs/reports/077-main-story-reinforce-a.md`(V 결과 · 2122의 골든 한 줄 · `walknews` 늘 해냄 · 반반 줄 · UI DIFF 목록 · 로드맵 304줄의 `walkratio` · `walkgap` · `walkqueue`는 연계 판을 더하지 않았으므로 "076c와 같음" 한 줄).
- `CLAUDE.md` 9장의 진행 중 ① 줄(077 끝, 다음은 078). `docs/HANDOFF.md` 1번 "다음은 /clear 뒤 078"(11장 — 계획 번호가 바뀐다).
- `docs/HANDOFF_BOARDS.md`에 읽기 판 한 줄(아래 "나중에 모아 볼 것").

## 규칙 갈래에 알릴 파일

`scripts/economy/closing.gd`(154줄 인자 · `rows` 한 줄), `scripts/economy/day_schedule.gd`(칸 하나), `data/day_schedule.tres`(`news` 목록), `scripts/story/story_text.gd`, `tests/ui_shots.gd`(장 이야기 열 · 목록 끝 한 장), `tests/story_screen_tests.gd`, `tests/story_walk.gd` · `tests/run_story_walk.ps1`. 상대 · 판정 · 봇 파일은 0줄. 규칙 갈래가 UI 장을 더하면 목록 끝 차례가 겹치니 먼저 든 쪽 뒤에 붙인다.

## 위험

- R1 글 길이: 초안은 손셈이다. 한도를 넘으면 T117 · `text_problems`가 떨어진다 — 메인이 줄인다(되돌리기 쉬움).
- R2 소식이 사라지는 손: 장 열쇠를 미룬 손(다시 오는 날은 피했지만 못 만남 다음 날 · 늦게 열린 다음 장)은 소식 하나를 못 볼 수 있다. 덤인 줄이라 받아들이고 `walknews`의 반반 · 늘 못 해냄 줄로 보고서에 적는다. 바스티아노 줄(`needs_end` done)은 3장 열쇠를 넷째 날까지 미룬 손에게는 서지 않는다.
- R3 UI 47장 DIFF: 장의 날이 바뀌어 카운터의 그날 손님 · 진행 줄 수가 모두 달라진다. 기계 견줌은 "그 이름들만 DIFF"까지만 보고, 잘림은 러너의 counterfit과 눈 판정이 본다.

## 메인이 대신 고름

- 초안의 글 전부(2112~2114 · 2119), `needs_end` 칸을 더한 것(2116), 소식의 색 · 머리말 없음(2120), 3장 그대로(2115), 골든을 다시 쓰지 않고 비교로 갈음(2122). 모두 되돌리기 쉽다(글 · 데이터 칸).

## 사용자에게 물을 것

- 없음(막지 않음).

## 나중에 모아 볼 것(판 — 막지 않음)

- **077 글 읽기**: 바스티아노의 신념(4장 갈래 · 5장 사연 · 술집 소식), 니노 필경사(2장 쪽지 · 소식 둘 · 마테오), "그날처럼 먼저 들어오시오"(5장 열림). 사용자가 원하면 `tools/play-story-ch1.ps1 -Chapter 4`(또는 `5`) 저장으로 게임에서 읽는다. 답에 따라 글 칸만 바뀐다.
