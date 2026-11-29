# 계획 065a: 이야기의 화면 — 첫머리의 글 판 · 폐점의 이야기 카드 · 카운터 꼬리표와 갈래 문단 · 처음 화면의 장 이름

- 버전: v2 (2026-11-30. 1회차 검토 — 디자인 APPROVE · 기술 REVISE(T1 · T2) — 의 반영과 비차단 둘의 받아들임, 그사이 R05a가 합쳐진 나무에 맞춤. 끝의 "검토 대응(1회차)"과 "v1 → v2 바뀐 것". 앞의 판: v1)
- 개발 단계: 9장의 새 단계가 아니다. 메인 스토리 묶음(나눔 `docs/plans/064-main-story-roadmap.md` v3.1)의 둘째 계획이다. 6단계(콘텐츠)의 결을 잇는다. 틀은 065(`f098073`)가 만들었고, 실제 장 · 글 · 인물은 066부터다.
- 가지: `stage6-content`(끝 `cf856bc` — 규칙 세션의 R05a가 ff로 들어온 뒤. 테스트 266(68파일, T340~T345 포함) · UI 88 · 골든 36). 번호: 결정 1600~, 테스트 T240~T243. 규칙 세션은 T340대 · 결정 1480~1519를 쓴다. **실행 전에** 두 나무 `C:\godot\bravi` · `C:\godot\bravi-r02b`에서 Grep한다. `docs/DECISIONS.md`에서는 줄 머리 `^- 16[0-2]\d\.`, `tests/`에서는 `"T24[0-3]"`를 찾아 비어 있음을 본다. 이 계획을 쓸 때(2026-11-30) 두 나무 모두 비어 있었다.
- 위임: 묶음 안의 작은 것은 메인이 대신 고른다(064 U8 · 결정 1561). 화면의 꼴 · 자리 · 틀의 글이 그것이다. 대신 고른 것은 7절의 "나중에 볼 판 S-B"에 모은다.

## 1. 근거

- 나눔 064 v3.1:
  - 차례 표의 065a 줄: 첫머리의 글 판 · 폐점의 이야기 줄(1580 (나)) · 카운터 꼬리표 · 처음 화면의 장 이름 · 갈래 문단을 끼운 사연(T117을 갈래마다) · UI 찍기 장.
  - 결정 1549(화면): 폐점 장부 쪽의 이야기 줄은 열린 날에 사건 글 한두 문장, 아닌 날에 "평판 N · 해낸 일 k/M"을 보이고, 머리에 조례 형편 한마디가 붙는다. 카운터 꼬리표는 "이야기 · N장"이다. 처음 화면 "이어서" 곁에 지금 장의 이름을 두고, 엔딩 뒤에는 "후일담"(072)이다.
  - 결정 1560(첫머리): 새 가게는 1일차 첫 손님 앞에, 카운터 위에 겹친 종이 판 하나를 띄운다. 판에는 칼집 그림 · 글 세 줄 · 버튼 "문을 연다"가 있고, 본 뒤 `story.prologue`를 적는다. 읽는 데 10초 안이다. 조작 안내 · 첫 손님의 차례 · 도움말은 그대로다. 이어 하던 가게는 `story.prologue`가 없으면 다음 아침에 `prologue_resume_text`로 띄우고, 엔딩 뒤에는 띄우지 않는다.
  - 결정 1567(조례 형편 한마디): 장마다 정하고, 숫자 셈은 없다.
  - 결정 1574(갈래 문단): 의뢰의 `dialogue`에 고른 문단을 끼운다. 끼우는 자리와 꼴은 이 계획이 정한다. 280자 · 문단 둘(T117)은 갈래마다 잰다.
  - 결정 1580 (나): 날만 막은 날에는 폐점 줄이 날의 조건도 보인다.
- 065의 결과(`docs/reports/065-story-frame.md`, 결정 1581~1597e):
  - 1589: 화면이 읽을 것은 `StoryLine.progress(flags, chapters, day, reputation)` → `{chapter, reputation, reputation_need, done, done_need, day_need, all_but_day}`, `StoryLine.paragraph(chapter, flags)`(굳힌 갈래의 문단, 다시 청한 판이면 `retry_paragraphs[진 횟수 − 1]`), 요약의 `story_opened`다. 사건 글 · 조례 형편 한마디의 칸은 065a가 더한다.
  - **1597a — 1580은 (가)+(나)로 갔다**: 늘 해내는 손의 2장 · 5장에 "평판 · 해낸 수는 찼고 날만 막은" 폐점이 이틀 있다. 그날의 폐점 줄이 날의 조건을 보여야 한다.
  - BACKLOG 065-2: 장이 꺼지면 요약에 `story_opened` 칸이 아예 없다. `get`으로 읽는다.
- 지금 코드(읽음):
  - 카운터 `scripts/commission/counter.gd`:
    - 머리 `Ui.add_panel_head(bubble, client_name + _tale_tag_text())`. 꼬리표 셋은 `DayState.tale_tag()`의 `RETURNED` · `PUT_OFF` · `LAST_DAY`다.
    - 사연 `Ui.add_wrapped(bubble, commission.dialogue, 20)`(노드 `Dialogue`). 말풍선은 `Rect2(410, 70, 830, 440)`이다.
    - 카운터는 버튼에 포커스를 두지 않고, 도착 가드는 `Ui.swallow_arrival_press`다.
  - 폐점 `scripts/economy/closing.gd`: 장부 판 `BOOK_RECT = Rect2(280, 84, 720, 500)`(노드 `BookPanel`), 평판 두 줄 `(40, 585)`, 아래 띠 버튼 `FRONT_RECT` · `SIDE_RECT`. 장부 판 오른쪽 x 1010~1248, y 84~584는 비어 있다.
  - 처음 화면 `scripts/title.gd`: `_build_continue`의 저장 정보 한 줄 `SaveInfo`(y 422, 폭 1280, 가운데, 18). 바로 아래에 `NewGame`(y 462)이 있다.
  - `DayState`(`scripts/economy/day_state.gd`):
    - 공개 읽기는 `chapter_guest_ids()`(오늘 머리에 선 열쇠)와 `closing_summary()`의 `story_opened`(장이 켜졌을 때만)다.
    - `_story_on()` · `_current_tale()` · `tale_tag()`가 있다.
    - **곁 이야기는 다시 온 이야기의 몫으로 끼워지므로 첫날에도 `_returned`에 들어 `TaleTag.RETURNED`(" · 다시 온 손님")를 받는다.** 첫날의 손님에게 그 꼬리표는 틀린 말이다(결정 1604가 고친다).
  - T117(`tests/practice_screen_tests.gd` (바)): 연습 카드의 사연은 `SelectScript.text_lines(text, STORY_FONT 16, STORY_WIDTH 780) ≤ STORY_LINES 7`(정적 함수 — `commission_select.gd`를 고치지 않고 부를 수 있다)이고, 카드의 글은 `commission.dialogue` 그대로다.
  - UI 찍기(`tests/ui_shots.gd` · `run_ui_shots.ps1`):
    - 지금 88장이다(`$count = 88`).
    - 카운터 씬의 장마다 `counterfit,` 줄이 나온다(말풍선 830×440, 글 바닥 ≤ 494, 아래 줄 겹침 0).
    - 도움말은 `helpfit,`이고, 알려진 넘침은 `$knownFit`(비어 있음)이다.
    - 해시는 `-Baseline`으로 견준다. 가져오기 직후의 첫 찍기는 견줌에 쓰지 않는다(결정 1441b).
  - 시험용 장 `tests/story_fixture.gd`: `chapters(thresholds)` · `tales()` · `schedule(base, thresholds)`. 글은 `title = "시험 N장"` · `dialogue = "시험용 사연"` · 5장 `retry_paragraphs` 둘이고, 갈래는 없다. 1593: 이 파일에는 문턱 표를 두지 않는다.
- 원칙(2장): 4 관찰로 이긴다 — 결투 0줄이라 닿지 않는다. 5 데이터 주도 — 화면의 글은 모두 장 파일(`StoryChapter`)의 칸이다. 틀의 말(꼬리표 · 진행 줄의 꼴)만 코드 상수다.
- 7장(아트): 이 단계에서는 애셋을 만들지 않는다. 칼집 그림은 067이 그린다. 이 계획은 코드로 그린 색 도형 자리(`ScabbardSlot`)만 둔다(파일 애셋 0 · `MANIFEST` 0줄). 큰 판은 필사본 UI의 판(`Ui.add_panel`) 그대로다.

## 2. 목표와 범위

이번 작업으로 확인할 결과:

1. **장이 켜진 하루에서 이야기가 화면에 선다**(시험용 장을 얹은 하루로):
   - 새 가게의 1일차 첫 손님 앞에 첫머리의 글 판이 선다. "문을 연다"를 누르면 `story.prologue`가 적히고 다시 서지 않는다.
   - 이어 하던 가게(그 표시가 없는 9일차 저장)의 첫 아침에는 이어 하는 글로 한 번 선다.
   - 열쇠 손님의 카운터에 꼬리표 " · 이야기 N장"과, 사연에 끼운 갈래 문단이 선다.
   - 폐점 장부 쪽에 이야기 카드(조례 형편 한마디 · 사건 글 · 다음 장까지의 숫자 · 날만 막은 날의 "빠르면 N일차부터")가 선다.
   - 처음 화면의 저장 정보 줄에 지금 장의 이름이 선다.
2. **장이 꺼진 실제 하루는 글자 · 해시까지 그대로다**:
   - 기존 테스트 266개 · 스모크 · 이벤트 골든 36줄 · 줄 골든 T231이 같다.
   - UI 찍기 88장이 코드 전 바탕과 `HASH SAME 88 DIFF 0`이다(새 장은 NEW로만 나온다).
   - 새 코드 길은 모두 `day.story_on()`(장이 켜져 있음) 뒤에서만 돈다.
3. **틀의 자리와 넘침이 정해진다**:
   - 장 파일의 글 칸마다 글자 한도가 있다(결정 1606). 한도 끝까지 채운 자리표시 글로 찍은 새 장 열 장이 넘침 판정(`storyfit,` · `counterfit,`)을 지난다.
   - 갈래마다 끼운 사연이 T117의 기준(280자 · 문단 둘 · 카드 7줄)을 지킨다(T243).
   - 실제 글은 066부터 쓴다.

범위 밖:
- 실제 장 · 글 · 의뢰 · 인물(066~), 칼집 그림(067).
- 엔딩 화면과 "후일담"(072). 마지막 장이 끝난 뒤의 카드 · 처음 화면은 아무것도 더하지 않는다. 다만 그 장이 끝난 그 폐점의 끝 글은 보인다.
- 연습 화면의 사연 카드(`commission_select.gd`는 R05a가 고친다). 장의 의뢰를 연습에 세우면 카드는 끼우지 않은 `dialogue` 그대로다. 066이 정한다(BACKLOG 줄).
- 정산 화면 · 결투 · AI · 조건 0줄.

## 3. 설계 결정

**1600. 새 자리와 꺼짐**:
- 새 스크립트는 둘이다. `scripts/story/story_text.gd`(`class_name StoryText`, RefCounted, 정적 함수만)는 화면에 올릴 글을 짓는 순수 함수이고 글자 한도의 상수도 둔다. `scripts/story/prologue_panel.gd`(`class_name ProloguePanel`, Control)는 첫머리의 글 판이다.
- 카운터 · 폐점 · 처음 화면은 `StoryText`가 돌려준 글을 노드에 올리기만 한다.
- `DayState`에 공개 읽기 `story_on() -> bool`(`_story_on()`의 감쌈)을 둔다. 화면의 새 길은 모두 이것이 참일 때만 노드를 만들거나 글을 바꾼다. 거짓이면 노드 · 글 · 자리 · 요약의 열쇠 집합이 지금과 같다(목표 2).
- 되돌리기 쉽다: 화면 셋의 `story_on()` 갈래를 지우면 된다.

**1601. 장 파일의 새 글 칸**(`StoryChapter`, 모두 빈 기본값 — 실제 `.tres` 0줄, `chapter_sample.tres`도 그대로):
- `prologue_sign`: 첫머리 판 아래의 작은 글("첫 피까지. 그 너머는 건너편 가게로." — 결정 1560의 간판 줄). 목록의 첫 장만 쓴다.
- `mood_text`: 조례의 형편 한마디(1567). 그 장이 지금 장인 동안 폐점 카드의 머리에 선다.
- `open_text`: 문이 열린 폐점의 사건 글(1549).
- `end_text_kept` · `end_text_failed` · `end_text_declined`: 장이 끝난 그 폐점의 사건 글이다. 끝마다 다르다. 064 완료 기준 4의 "장마다 사건 글(폐점)"이 이 칸이다.
- `retry_text`: 5장 꼴에서 지고 다시 청함이 정해진 폐점의 글이다. 글에 `%d`가 있으면 다시 오는 날로 채운다.
- 065가 둔 `title` · `prologue_text` · `prologue_resume_text`는 그대로 쓴다.

**1602. 첫머리의 글 판**(1560):
- **설 때**: 장이 켜져 있다 · `StoryLine.finished`가 거짓이다 · `flags`에 `story.prologue`가 없다 · 그날의 첫 카운터다(`index == 0`, 결과도 돌려보냄도 없음 — 카운터의 `first_counter`와 같은 셈). 그 셈은 `DayState.prologue_text() -> String` 하나다.
  - 1일차면 첫 장의 `prologue_text`, 아니면 `prologue_resume_text`다(이어 하던 가게).
  - 글이 비면 빈 글이고, 판은 서지 않는다.
- **판**: 카운터의 다른 노드를 다 지은 뒤 맨 위에 붙인다.
  - 화면 전체를 덮는 어두운 바탕(`ColorRect` 검정 α 0.55, 마우스를 막음) 위에 종이 판 하나(노드 `ProloguePanel`, `Rect2(240, 90, 800, 520)`, `Ui.add_panel`)를 둔다.
  - 판 왼쪽에 칼집 자리 `ScabbardSlot`(140×400을 코드로 그림 — 짙은 고동 칼집 하나와 끈 세 겹, 화풍의 선 색. 067이 같은 이름의 그림으로 바꾼다)을 둔다.
  - 오른쪽에 글 `PrologueText`(22)와 작은 글 `PrologueSign`(18, `Ui.DIM` — 1일차의 판에만)을 둔다.
  - 아래 오른쪽에 버튼 `PrologueGo` "문을 연다"(28, 주 버튼, 280×64)를 둔다.
- **누르면**: `DayState.mark_prologue_seen()`이 `story.prologue`를 한 번 적고(`StoryLine.PROLOGUE_FLAG`), 판과 바탕을 지운다. 씬은 다시 열지 않는다. 의뢰인이 미끄러져 들어오는 트윈 · 말풍선 · 버튼 · 첫 손님의 차례는 판 아래에 그대로다.
- **포커스**: "문을 연다"가 판의 유일한 버튼이라 판이 설 때 포커스를 준다. 키보드로도 닫힌다. 처음 화면에서 넘어온 누름은 카운터의 도착 가드(`_input`)가 삼킨다.
- **Esc**: 지금처럼 멈춤 창이 열린다. 판은 그대로 남는다.
- **저장**: 저장은 폐점에서만 한다. 그날 판을 닫고 하루 중에 그만두면 표시가 남지 않아 다음에 다시 선다. 받아들인다(같은 날 아침부터 잇는 규칙 그대로).
- 되돌리기 쉽다: 판은 한 스크립트이고 카운터의 부름은 한 곳이다.

**1603. 갈래 문단을 끼우는 꼴**(1574):
- **꼴**: 장의 열쇠 의뢰의 `dialogue`는 **한 문단**으로 쓴다. 고른 문단은 그 뒤에 **둘째 문단으로 붙는다**. `StoryText.compose_dialogue(dialogue, paragraph)`: 문단이 비면 `dialogue` 그대로, 아니면 `dialogue + 문단 사이 + paragraph`다.
  - 문단 사이 글은 지금 두 문단짜리 사연(예: `data/commissions/spar.tres`)이 쓰는 줄바꿈과 같게 한다. 구현자가 그 파일을 읽어 상수 `PARAGRAPH_GAP`으로 둔다.
  - 끼우는 자리를 글 안의 표지(`{branch}` 따위)로 고르는 길은 쓰지 않는다. 자리가 하나라 T243이 단순하고, 첫 문단은 언제나 같은 사람의 같은 말이다.
- **읽기**: `DayState.current_dialogue() -> String`. 장이 켜져 있고, 지금 손님이 장의 열쇠 이야기(`chapter_wait_days == 0`)이면 `compose_dialogue(current_commission().dialogue, StoryLine.paragraph(장, flags))`다. 그 밖에는 `current_commission().dialogue` 그대로다.
  - 다시 청한 판은 `paragraph`가 `retry_paragraphs`를 돌려준다(065 1589).
  - 갈래가 `base`(맞는 갈래 없음)면 문단이 빈 글이라 사연은 한 문단이다.
- 카운터의 `Dialogue` 노드가 이 글을 쓴다. 장이 꺼져 있으면 지금과 같은 글이다.

**1604. 카운터의 꼬리표**(1549):
- **열쇠 손님**: 장이 켜져 있고 지금 손님이 장의 열쇠 이야기이면, 머리 줄의 이름 뒤에 `StoryText.chapter_tag(장의 자리)` = **" · 이야기 N장"**(N은 `chapters`의 자리 + 1)을 먼저 붙이고 지금의 꼬리표를 그 뒤에 붙인다.
  - 예: "아델레 · 이야기 1장", 거절 뒤 다시 오면 "아델레 · 이야기 1장 · 다시 온 손님 — 지난번에 돌려보냈다".
  - 064의 꼴 "이야기 · N장"을 이 꼴로 고친 까닭: 이름 뒤에 가운뎃점이 셋 겹치지 않게.
- **다시 청한 첫날**: 5장 꼴에서 오늘이 open 표시의 첫날이고 진 횟수가 1 이상이면 꼬리 " · 다시 청해 왔다"를 더한다(`StoryText.RETRY_TAG`).
- **곁 이야기의 첫날**: `tale_tag()`가 오늘이 그 이야기의 첫날(`TaleLine.first_day(tale, flags) == day_number`)이면 `RETURNED`를 주지 않는다.
  - 곁 이야기는 다시 온 이야기의 몫으로 끼워지지만 첫날에는 다시 온 손님이 아니다.
  - 장 밖의 이야기는 끼워지는 날이 늘 `from_day` 뒤라(`_candidates`의 `day > first_day`) 이 갈래를 타지 않는다. 0줄 다르게 돈다 — T231 · T305~T309가 지킨다.
  - 곁 이야기에는 장의 꼬리표를 붙이지 않는다. 곁은 그 장의 도시 형편을 보이는 보통 손님이다(1568).
- 돌려보내기 아래의 글(`TaleNote`)은 지금 규칙 그대로다. 열쇠의 거절 셈은 `decline_returns` 2라 "앞으로 n번"이 맞게 선다.

**1605. 폐점의 이야기 카드**(1549 · 1567 · 1580 (나)):
- **자리**: 장이 켜져 있을 때만 장부 쪽(`ResultPage`)에 판 하나 `StoryPanel`(`STORY_RECT = Rect2(768, 84, 480, 500)`)이 선다.
  - 그때 장부 판은 `BOOK_RECT_STORY = Rect2(32, 84, 720, 500)`로 옮긴다(크기 그대로).
  - 꺼져 있으면 `BOOK_RECT` 그대로이고 카드가 없다.
  - 064의 "이야기 줄 하나"를 카드로 고친 까닭: 사건 글 한두 문장 · 조례 형편 · 숫자를 한 줄에 담을 수 없다. 장부 판 안에 넣으면 결과 · 돌려보냄 · 못 만남 · 다시 올 손님이 다 선 날에 판 바닥(584)을 넘는다. 오른쪽 빈 자리(238 폭)는 사건 글을 담기에 좁다.
  - 되돌리기 쉽다: 상수 둘이다.
- **글**: `StoryText.closing_card(flags, chapters, day, reputation, summary) -> Dictionary`가 짓고, 비면 카드가 없다. 칸은 여섯이고 이 차례로 선다.
  - `prior_head` · `prior`(18 · `Ui.DIM` / 18): **한 폐점에 장 N이 끝나고 장 N+1이 같이 열린 날**(요약의 `story_ended`의 장 ≠ 지금 장 — 기술 T2)에만 선다. "N장 「제목」"과 N의 끝 글(`end_text_*`)이다. 그 아래로 N+1의 머리 · 형편 · `open_text`가 이어진다. 그래서 둘 다 그날 보이고, N+1의 `open_text`가 묻히지 않는다.
    - 까닭: 지금 걷기 표(앞 장 뒤 해낸 수 2 이상 · 뜸 2~3 · 하루 결투 셋)에서는 닿지 않는다. 그러나 `StoryLine`에 이를 막는 규칙이 없다 — 열쇠를 정산한 날의 폐점 `on_close`가 다음 장을 본다. 그래서 `min_done` 1 이하 · 결투 수 증가 · 066 이후의 표 고침 가운데 하나만 있어도 닿는다. 값이 전부 임시라 데이터 규칙으로 막는 길(둘째 장부터 `min_done ≥` 하루 결투 수)은 쉽게 깨진다. 그래서 화면이 받는다.
  - `head`(20, `Ui.DIM`): "이야기"이고, 지금 장이 있으면 "이야기 — N장 「제목」". **지금 장** = 열렸거나 끝난 장 가운데 목록의 가장 뒤(`StoryText.current_index`).
  - `mood`(18, `Ui.DIM`): 지금 장의 `mood_text`. 비면 없다.
  - `body`(18): 먼저 맞는 하나다.
    - ① 오늘 열린 장의 `open_text`: 요약의 `story_opened`, `get`으로 읽는다. 같은 날 앞 장이 끝났으면 그 끝 글은 위의 `prior`에 선다(v1의 "끝 글이 열림을 이긴다" 차례를 고쳤다 — T2).
    - ② 오늘 끝난 장(= 지금 장)의 끝 글: 요약의 `story_ended` — `kept` · `failed` · `declined` → `end_text_*`.
    - ③ 오늘 다시 청함이 정해짐: `story_retry_day` > 0 → `retry_text`(`%d` = 그 날).
    - ④ 그 밖에 장이 열린 채 기다리는 날(디자인 비차단 — 1580이 막으려던 "진행이 멈춘 것처럼 보이는 날"과 같은 꼴이라 틀의 말 한 줄을 둔다). 지금 장의 열쇠(`key_tale`)로 고른다.
      - open 표시의 첫날 > 오늘이면(다시 청한 뒤): **"%d일차에 N장의 손님이 온다"**.
      - 열쇠를 돌려보내 더 찾아오면(`TaleLine.back_day(flags, key_tale)` > 0): **"N장의 손님이 %d일차에 다시 온다"**.
      - 그 밖(첫날을 못 만나 다시 설 차례): **"N장 — 그 손님을 기다린다"**.
      - `StoryText`는 `TaleLine`의 정적 읽기만 부른다. `StoryLine`이 `TaleLine`을 부르지 않는 규칙은 그대로다.
  - `progress`(18, `Ui.ACCENT`): `StoryLine.progress`가 비지 않을 때(다음 장이 아직 안 열림)만 선다.
    - 보통: **"다음 장까지 — 평판 %d/%d · 해낸 일 %d/%d"**.
    - `all_but_day`가 참이면: **"평판 · 해낸 일은 찼다 — 다음 장은 빠르면 %d일차부터"**(`day_need`). "빠르면"인 까닭: 문은 그 전날 폐점에 다시 보고, 그사이 평판이 떨어지면 기다린다(1543). 1580 (나) · 1597a가 이 줄이다.
- `prior`가 선 날에는 N+1이 열렸으니 `progress`가 비어 서지 않는다.
- **카드가 없는 날**: 마지막 장이 끝났고(`StoryLine.finished`) 오늘 끝난 장도 없으면 카드가 없다(엔딩 · 후일담은 072).
- 1장이 열리기 전에도 카드가 선다. 머리 "이야기"와 1장까지의 숫자다(1일차의 폐점부터 — 진행이 숫자로 보인다).

**1606. 글자 한도**(`StoryText`의 상수 — 화면이 담을 수 있게 고른 값이다. 1607의 장들이 그 끝까지 채운 글로 넘치지 않음을 보이고, T243이 실제 장 파일을 그 한도로 잰다. 값은 임시):

| 칸 | 한도 |
|---|---|
| `title` | 12자 |
| `prologue_text` · `prologue_resume_text` | 160자 · 문단 셋까지 |
| `prologue_sign` | 30자 · 한 줄 |
| `mood_text` | 40자 · 한 줄(줄바꿈 없음) |
| `open_text` · `end_text_*` · `retry_text` | 120자 · 문단 하나 |
| 열쇠의 `dialogue` + 갈래 문단(갈래마다 · `retry_paragraphs`마다) | 280자 · 문단 둘, 연습 카드의 `text_lines ≤ 7`(T117의 셈) |
| 갈래가 있는 열쇠의 `dialogue` | 문단 하나 |

**1607. 시험용 글과 새 UI 장**:
- `tests/story_fixture.gd`에 함수 하나 `with_texts(built: DaySchedule)`를 더한다. 이 함수는 `schedule()`이 지은 새 장 · 이야기 · 의뢰(불러온 자원이 아니다)에 1606의 한도 끝까지 채운 자리표시 글을 넣는다.
  - 자리표시 글: 글마다 "[자리표시 · 066이 쓴다]"로 시작하는 한국어 문장을 한도 글자 수까지 채운다.
  - 1장에 갈래 셋(`requires_flags`로 가름)과 문단을 둔다. 가장 긴 문단 + `dialogue`가 280자다.
  - 5장의 `retry_paragraphs`는 길게 바꾼다.
  - `chapters()` · `tales()` · `schedule()`은 그대로다 — T231~T239와 걷기 도구는 이 함수를 부르지 않는다. 1593의 "fixture에는 표가 없다"도 그대로다.
  - **C1에서 만든다**(기술 T1): 테스트 전용이라 화면에 기대지 않는다. T241이 이것을 써서 글 판 · 이어 하는 글 · 갈래 문단의 기대 글이 비지 않은 채로 잰다.
- 새 UI 장 열(`tests/ui_shots.gd`의 목록 끝, `run_ui_shots.ps1`의 `$count` 88 → **98**)은 일정 사본 `with_texts(schedule(실제 일정, SHOT_THRESHOLDS))`을 쓴다. `SHOT_THRESHOLDS`는 `ui_shots.gd`의 상수다(1593처럼 쓰는 쪽이 제 표를 가진다). 장의 상태는 `flags`를 손으로 적어 맞춘다.
  - `counter-story-prologue`: 새 가게 1일차, 글 판(첫머리 글 + 간판 줄).
  - `counter-story-resume`: 9일차, `story.prologue` 없음, 이어 하는 글.
  - `counter-story-key`: 1장의 첫날, 열쇠가 머리, 꼬리표, 가장 긴 갈래 문단을 끼운 사연.
  - `counter-story-putoff`: 열쇠가 거절 뒤 다시 옴, 가장 긴 머리 줄, `TaleNote` "앞으로 n번".
  - `counter-story-side`: 곁 이야기의 첫날, " · 다시 온 손님"이 없음.
  - `title-story`: 저장 정보 줄 "… · 이야기 3장 「…12자」".
  - `closing-story-progress`: 1장 전, 숫자 줄.
  - `closing-story-wait`: `all_but_day`, "빠르면 N일차부터".
  - `closing-story-open`: 2장이 열린 폐점, 형편 + `open_text`.
  - `closing-story-end`: **1장이 끝나고 2장이 같이 열린 폐점**(T2) — `prior_head` · 1장의 끝 글 · 2장의 머리 · 형편 · `open_text`. 가장 긴 카드이고, 장부에는 결과 셋 · 돌려보냄 · 못 만남을 다 세운다. `SHOT_THRESHOLDS`의 2장은 이 경우가 닿게 고른다(앞 장 뒤 해낸 수 1 · 뜸 0 · 날 0 — 열쇠를 해낸 그 폐점에 2장이 열린다). 넘치면 1606의 한도를 줄인다(판정을 느슨하게 하지 않는다).
- **넘침 판정 `storyfit,`**: `ui_shots.gd`가 찍고 러너가 판정한다. 꼴은 `helpfit,`이고, `$knownFit`에 `<장>:storyfit`을 올릴 수 있다(비워 둔다).
  - 글 판 장 둘: 판이 1280×720 안, 글 바닥 ≤ 버튼 위 − 8, 칼집 자리와 글이 겹치지 않음.
  - 폐점 장 넷: `StoryPanel`의 글 바닥 ≤ 판 바닥, 판 바닥 ≤ 584(평판 줄 585 위), 판 오른끝 ≤ 1248, `BookPanel` 오른끝 < `StoryPanel` 왼끝.
  - 처음 화면 장 하나: `SaveInfo`의 글 폭 ≤ 1216, 글 바닥 ≤ `NewGame` 위.
  - 러너는 `storyfit,` 줄 수가 그 일곱 장과 같은지도 본다.
- **헤진 가장자리 `wearhit` 0**(기술 비차단 — 받아들임): `ProloguePanel`(800×520)과 `StoryPanel`(480×500)은 헤진 가장자리를 고를 수 있는 큰 판이다. 새 장 열을 러너의 `wearhit` 0 판정 목록(`$storyShots` — R03d의 `$r03dShots`와 같은 꼴)에 넣는다. 깎인 자리가 글 · 버튼에 닿으면 실패다.
- 카운터 장 다섯은 지금처럼 `counterfit,`이 따라 나온다(말풍선 글 바닥 ≤ 494).

**1608. 처음 화면의 장 이름**(1549):
- 장이 켜진 저장이고 `StoryText.title_name(flags, chapters)`가 비지 않으면, `SaveInfo` 줄 끝에 **" · 이야기 N장 「제목」"**을 붙인다.
  - 지금 장(1605의 셈)이 없으면(1장 전) 또는 마지막 장이 끝났으면 빈 글이다. 끝난 뒤의 "후일담"은 072가 이 함수에 더한다.
- 줄 하나에 붙이는 까닭: "이어서 한다" 버튼 · 정보 줄 · "새로 시작한다"의 자리가 그대로라 처음 화면의 배치가 움직이지 않는다.

**1609. 하루의 기록 둘**(카드의 `prior` · ② · ③을 셀 자리 — `DayState`, 하루의 변수이고 저장하지 않는다):
- `finish_duel`의 `StoryLine.on_settle` 앞뒤와 `decline`의 `StoryLine.on_decline` 앞뒤로 장의 상태를 견준다.
  - open → done이면 `_story_ended = {"chapter": id, "end": 끝}`.
  - open → open으로 진 횟수가 늘면 `_story_retry_day = 새 첫날`.
- `_begin_day`에서 비운다.
- `_enter_closing`의 요약에 `story_opened` 곁으로 `story_ended`(사전, 없으면 빈 사전) · `story_retry_day`(0)를 싣는다. **장이 켜져 있을 때만** 싣는다 — 꺼지면 요약의 열쇠 집합이 그대로다.
- 한 날에 열쇠는 많아야 하나라(열린 장은 하나뿐 — 1584) 칸 하나로 넉넉하다. 그날 폐점에 다음 장이 열리면 `story_ended`(장 N)와 `story_opened`(장 N+1)가 함께 서고, 카드가 둘 다 보인다(1605의 `prior`).

**1610. 이 계획이 고르지 않는 것**: 실제 글(066~), 연습 카드에 갈래를 보일지(066), 장이 켜진 뒤 기존 UI 장 · 스모크의 첫 카운터에 글 판이 서는 일(066 — 위험 R1).

## 4. 고칠 파일

| 파일 | 무엇 | 작업 |
|---|---|---|
| `scripts/story/story_text.gd`(새) · `scripts/story/prologue_panel.gd`(새) | 글 짓기 · 한도 · 글 판 | 1 · 2 |
| `scripts/story/story_chapter.gd` | 글 칸 일곱(1601) | 1 |
| `scripts/story/story_line.gd` | 상수 `PROLOGUE_FLAG := "story.prologue"` 한 줄 | 1 |
| `scripts/economy/day_state.gd` | `story_on` · `prologue_text` · `mark_prologue_seen` · `current_dialogue` · `current_chapter_info` · `tale_tag`의 첫날 갈래 · 하루의 기록 둘 · 요약 두 칸 | 1 |
| `scripts/commission/counter.gd` | 글 판 · 꼬리표 · 사연 | 2 |
| `scripts/economy/closing.gd` | 이야기 카드 · 장부 판의 자리 | 2 |
| `scripts/title.gd` | 저장 정보 줄의 장 이름 | 2 |
| `tests/story_fixture.gd` | `with_texts` 하나 | 1 |
| `tests/story_screen_tests.gd`(새) · `tests/run_tests.gd`(목록 한 줄) | T240~T243 | 1 · 2 · 3 |
| `tests/ui_shots.gd` · `tests/run_ui_shots.ps1` | 새 장 열 · `storyfit,` · `wearhit` 0의 목록 `$storyShots` · `$count` 98 | 3 |

`day_ui.gd` · `commission_select.gd` · `settlement` · 결투 · `scripts/ai` · `tale_line.gd` · 데이터 `.tres`는 0줄이다.

## 5. 작업 목록 (커밋 단위)

- **확인**: 각 커밋의 확인은 verifier가 한다.
  - 메인이 먼저 `tests/wait_turn.ps1 -Name 065a`로 차례를 받고, 끝에 `-Release`(실패해도)로 반납한다.
  - 명령은 `tests/verify.ps1`이다. 메모리가 빠듯하면 `run_tests.ps1 -SkipImport -Only`로 조각 넷을 돈다(HANDOFF 1번 — 새 파일 `story_screen_tests`는 `story_tests`가 든 마지막 조각에 더하고, 조각 표의 이름 수 = `TEST_FILES` 줄 수).
- **구현**: Sonnet 하위 에이전트가 하고, 메인은 diff를 본다. 구현자 지시에 넣을 것:
  - 고친 자리를 다시 읽는다.
  - `cfg.has`를 쓴다.
  - 불러온 자원을 고치지 않는다(`with_texts`는 지은 새 자원만 고친다).
  - 새 이름(`StoryText` · `ProloguePanel` · 칸 이름 · 노드 이름 · 파일)이 비어 있음을 Grep으로 본다.
  - 타입 있는 배열에 삼항 · `+` 배열 리터럴을 쓰지 않는다.
  - `:=`의 오른쪽이 Variant면 타입을 적는다.
  - 화면의 새 길은 모두 `day.story_on()` 뒤에 둔다.
  - 범위 밖은 보고만 한다.

### 작업 0 — 겹침과 바탕 (메인, 커밋 없음)

- R05a는 이미 `stage6-content`에 들어왔다(`cf856bc`). 시작 나무가 `cf856bc` 또는 그 뒤인지 `git log -1`로 본다.
- `C:\godot\bravi-r02b`에서 규칙 세션의 다음 가지(R05b)를 본다: `git -C C:\godot\bravi-r02b diff --stat stage6-content...HEAD`. 4절의 파일과 겹치는지 본다. 그 세션은 R05b가 의뢰 사연과 연습 카드를 고친다고 알렸다. 예상 겹침은 `tests/run_tests.gd`의 목록 한 줄과 UI 장 몇의 해시다.
  - 겹치면 보고에 적고, 합칠 때 메인이 손으로 잇는다.
  - `day_state.gd` · `counter.gd` · `closing.gd` · `title.gd`가 겹치면 멈추고 그 세션에 묻는다.
- 머리의 번호 Grep, 새 이름 Grep.
- verifier가 바탕을 받는다.
  - `verify.ps1`(가져오기 겸 — 266/266 · 스모크 OK).
  - `run_ui_shots.ps1 -SkipImport -Shots %TEMP%\bravi-065a-ui-base`. 가져오기 직후의 첫 찍기가 아니어야 한다(1441b).
  - `run_event_digest.ps1 -SkipImport`(쓰지 않고 36줄 같음).
- 완료 확인 V0: 보고에 겹침 한 줄 · 번호가 비었음 · 바탕의 수 셋 · 바탕을 받은 커밋 해시를 적는다(위험 R6).

### 작업 1 — 글 칸 · 글 짓기 · 하루의 읽기 · 시험용 글 (커밋 C1, 화면 0줄)

- `StoryChapter`의 칸 일곱(1601), `StoryLine.PROLOGUE_FLAG`.
- `tests/story_fixture.gd`의 `with_texts`(1607 — 기술 T1로 C2에서 옮겼다).
- `StoryText`:
  - `compose_dialogue` · `chapter_tag` · `RETRY_TAG` · `current_index` · `title_name` · `closing_card`(1605의 칸 여섯과 차례, ④의 틀의 말 셋).
  - 틀의 말 상수(진행 줄 둘 · 머리의 꼴).
  - 1606의 한도 상수와 검사 `text_problems(chapters, tales) -> PackedStringArray`(빈 목록이면 통과 — T243이 부른다).
- `DayState`:
  - `story_on()` · `prologue_text()` · `mark_prologue_seen()` · `current_dialogue()`.
  - `current_chapter_info() -> Dictionary`(`{index, is_key, retry_today}`, 장 손님이 아니면 빈 사전).
  - `tale_tag()`의 첫날 갈래(1604).
  - 하루의 기록 둘과 요약 두 칸(1609).
- **T240 StoryText 순수 함수**(장 · 표시는 `with_texts`의 시험용 장과 손으로 적은 `flags`):
  - 빈 장 목록이면 모든 함수가 빈 글 · 빈 사전이다.
  - `compose_dialogue`: 빈 문단이면 그대로, 있으면 문단 둘이다.
  - `chapter_tag`의 N.
  - `current_index`: 장 전 −1 · 열림 · 끝남 · 다음 장이 열림.
  - `title_name`: 장 전 빈 글 · 지금 장 · 다 끝남 빈 글.
  - `closing_card`:
    - ① 열림 · ② 끝 셋 · ③ 다시 청함의 `%d`.
    - **같은 폐점에 장 N이 끝나고 N+1이 열림**(T2): `prior_head`가 N, `prior`가 N의 끝 글, `head` · `mood` · `body`가 N+1의 것(`open_text`), `progress`가 빔.
    - ④ 기다리는 날의 셋: 다시 청한 뒤의 첫날 앞 · 거절 뒤 다시 올 날 · 그 밖.
    - 진행의 두 꼴(`all_but_day`의 날), 1장 전의 머리, 다 끝난 뒤 빈 사전, 다 끝난 그날은 끝 글만이고 진행 없음, 형편이 빈 장.
- **T241 하루의 읽기**(`story_fixture.with_texts(story_fixture.schedule(실제 일정, SCREEN_THRESHOLDS))` — 표는 `story_screen_tests.gd`의 상수. 기술 T1: **ⓑ · ⓒ · ⓓ는 먼저 기대 글이 비지 않았음을 단언한다** — 첫 장의 `prologue_text` · `prologue_resume_text`, 굳힌 갈래의 문단, `retry_paragraphs`가 빈 글이면 그 칸은 실패다):
  - ⓐ 장이 꺼진 실제 일정: 1~14일차 첫 손님의 `current_dialogue()`가 `dialogue`와 글자까지 같다. `prologue_text()`는 빈 글이다. `mark_prologue_seen()`은 `flags`를 바꾸지 않는다(꺼지면 적지 않음). 요약에 `story_ended` · `story_retry_day` 칸이 없다.
  - ⓑ 새 가게 1일차: `prologue_text()`가 첫 장의 `prologue_text`다. `mark_prologue_seen()` 뒤 빈 글이다. 둘째 손님 앞에서도 빈 글이다. 1일차 손님 줄(의뢰의 차례)이 장이 꺼진 하루와 같다.
  - ⓒ `story.prologue`가 없는 9일차 저장을 `restore`하면 `prologue_resume_text`다. 본 뒤 저장 → JSON → `restore`해도 표시가 남는다. 마지막 장이 done이면 빈 글이다.
  - ⓓ 열쇠 첫날의 `current_dialogue()`가 굳힌 갈래의 문단을 끼운 글이다. 갈래는 `requires_flags`로 가른 둘 이상에서 고르고, 플래그를 달리한 두 하루가 서로 다른 문단을 끼우는지도 본다(`base`가 아닌 갈래가 굳었는지 표시의 갈래 id로 먼저 본다). 다시 청한 판은 `retry_paragraphs`다. 곁 이야기 · 장 밖 손님은 `dialogue` 그대로다.
  - ⓔ `tale_tag()`: 곁 이야기의 첫날 `NONE`, 그 첫날을 못 만나 다음 날 다시 서면 `RETURNED`, 열쇠의 거절 뒤 `PUT_OFF`.
  - ⓕ 요약: 열쇠를 해냄 · 못 해냄 · 끝내 거절로 끝낸 날의 `story_ended`, 5장 꼴에서 진 날의 `story_retry_day`, 아무 일 없는 날의 빈 칸. 열쇠를 해낸 그 폐점에 다음 장이 열리도록 문턱을 둔 일정 사본에서는 `story_ended`와 `story_opened`가 함께 선다(T2).
- 완료 확인 V1: `verify.ps1` — 268/268(바탕 266 + T240 · T241, T231 OK) · 스모크 OK.

### 작업 2 — 화면 셋 (커밋 C2)

- `ProloguePanel`(1602)과 카운터의 부름 · 꼬리표(1604) · 사연(1603). 폐점의 카드(칸 여섯)와 장부 판의 자리(1605). 처음 화면의 줄(1608).
- **T242 화면의 노드**(씬을 붙여 노드로 본다):
  - 카운터:
    - 시험용 장의 1일차 첫 카운터에 `ProloguePanel` · `PrologueText`(글 = 첫 장의 `prologue_text`) · `PrologueSign` · `ScabbardSlot` · `PrologueGo`가 있고, 포커스는 `PrologueGo`에 있다.
    - `PrologueGo.pressed.emit()` 뒤 판이 사라지고 `story.prologue`가 적히고 `Proceed`가 그대로 있다.
    - 9일차 저장의 판은 이어 하는 글이고 `PrologueSign`이 없다.
    - 열쇠 첫날의 머리가 "의뢰인 1 · 이야기 1장"으로 시작하고, `Dialogue`의 글 = `current_dialogue()`다.
    - 장이 꺼진 카운터에는 `Prologue`로 시작하는 노드가 없고, 머리 · `Dialogue`의 글이 지금과 같다.
  - 폐점: 켜지면 `StoryPanel`이 있고 `BookPanel`이 `BOOK_RECT_STORY`에 있으며 카드의 글이 `closing_card`와 같다. 꺼지면 `StoryPanel`이 없고 `BookPanel`이 `BOOK_RECT`에 있다.
  - 처음 화면: 켜진 저장의 `SaveInfo` 끝이 `title_name`이다. 꺼진 저장은 지금 글 그대로다.
- 완료 확인 V2:
  - `verify.ps1` — 269/269 · 스모크 OK.
  - `run_ui_shots.ps1 -SkipImport -Shots %TEMP%\bravi-065a-ui-c2 -Baseline %TEMP%\bravi-065a-ui-base` — `HASH SAME 88 DIFF 0`(장이 꺼진 하루가 그대로다. 새 장은 아직 없다).

### 작업 3 — 새 UI 장 · 넘침 판정 · 글의 한도 (커밋 C3)

- `ui_shots.gd`의 장 열과 `storyfit,` 줄, `run_ui_shots.ps1`의 `$count` 98 · `storyfit` 판정 · 새 장 열의 `wearhit` 0 판정(`$storyShots`, 1607).
- **T243 글의 한도**(`StoryText.text_problems`):
  - 실제 일정의 장(지금 0)이 통과하고, `with_texts`의 시험용 장이 통과한다.
  - 칸마다 하나씩 한 글자 넘긴 장 · 갈래 문단을 끼우면 281자인 장 · 문단이 셋이 되는 장 · 갈래가 있는데 `dialogue`가 두 문단인 장 · 첫 장 밖의 `prologue_sign` · 줄바꿈 있는 `mood_text`를 검사가 하나씩 잡는다.
  - 끼운 사연은 `SelectScript.text_lines(글, STORY_FONT, STORY_WIDTH) ≤ STORY_LINES`로도 잰다 — T117의 셈을 갈래마다.
- 완료 확인 V3:
  - `verify.ps1` — 270/270 · 스모크 OK.
  - `run_ui_shots.ps1 -SkipImport -Shots %TEMP%\bravi-065a-ui-c3 -Baseline %TEMP%\bravi-065a-ui-base` — `UI SHOTS OK 98`, `HASH SAME 88 DIFF 0 NEW 10 GONE 0`, `storyfit` 일곱 줄 판정 통과(`closing-story-end`는 끝 글 + 열림의 가장 긴 카드), 새 장 열의 `wearhit` 0, 새 카운터 장 다섯의 `counterfit` 통과, `$knownFit` 비어 있음.
  - 메인이 새 장 열을 읽는다. 볼 것:
    - 글 판이 첫 손님을 가리되 그 뒤의 카운터가 그대로 보이는가.
    - 꼬리표가 이름 줄에 드는가.
    - 갈래 문단이 둘째 문단으로 읽히는가.
    - 카드의 칸이 위계로 읽히는가(머리 · 형편은 흐리고 숫자는 강조색). 끝 글과 열림이 같이 선 카드에서 두 장이 갈려 읽히는가.
    - 옮긴 장부 판이 카드와 맞서 어색하지 않은가.

### 작업 4 — 문서와 마지막 확인 (커밋 C4, 메인)

- `docs/DECISIONS.md`에 1600~1610을 적는다. 실행 중 바뀐 것은 1610a~ 꼴로 둔다.
- `CLAUDE.md`:
  - 4장 "장의 손님" 묶음에 화면 한 줄: 글 판 · 꼬리표 · 끼운 문단 · 폐점 카드 · 처음 화면의 줄, 모두 장이 켜질 때만.
  - 8장 `scripts/story/`의 새 둘.
  - 9장 065a 줄.
- `docs/BACKLOG.md`:
  - 065-2를 닫는다(카드의 진행 줄).
  - 새 줄 — 066이 장을 켜면 기존 UI 장 · 스모크 · 첫 카운터를 보는 테스트에 글 판이 서고, 폐점 장의 장부 판이 옮겨 해시가 바뀐다(R1).
  - 새 줄 — 연습 카드는 끼우지 않은 사연이다(1610).
  - 새 줄 — `requires_flags`만 막는 장은 진행 줄이 "찬 숫자"로 보인다(지금 쓰는 장 없음).
- `docs/HANDOFF.md`(1번 · 3번 판 S-B)와 보고서도 쓴다.
- 완료 확인 V4: verifier가 본다.
  - `verify.ps1`(270/270 · 스모크 OK).
  - `run_ui_shots.ps1 -SkipImport -Shots %TEMP%\bravi-065a-ui-after -Baseline %TEMP%\bravi-065a-ui-base`(SAME 88 · NEW 10).
  - `run_event_digest.ps1 -SkipImport`(36줄 같음).

## 6. 위험

- **R1 장을 켜는 066이 기존 확인을 흔든다**:
  - 실제 일정에 장이 생기면 `story.prologue`가 없는 모든 하루의 첫 카운터에 글 판이 서고, 폐점의 장부 판이 옮는다.
  - UI 장의 해시 · 첫 카운터의 노드를 보는 테스트 · 스모크(버튼을 신호로 누르면 판에 막히지 않지만 마우스 입력을 흉내 내는 길은 막힌다)가 걸린다.
  - 066이 찍기 · 테스트의 차림에 `story.prologue`를 넣을지, 바뀐 장의 목록을 받아들일지 고른다. BACKLOG 줄로 넘긴다.
- **R2 첫 날의 길잡이를 가린다**(064 R4): 판은 글 160자 · 버튼 하나다. 누르면 카운터가 그대로이고(T242), 첫 손님의 차례는 같다(T241 ⓑ). 066이 실제 글을 쓰면 판 S-B가 "10초 안"을 본다.
- **R3 꼬리표의 첫날 갈래가 장 밖 이야기에 샌다**(1604): 장 밖 이야기는 첫날에 끼워지지 않아 이 갈래를 타지 않는다. T231(42일 줄 골든)과 T305~T309가 그대로여야 하고, T241 ⓔ가 곁 · 열쇠의 갈래를 본다.
- **R4 장부 판을 옮겨 장이 켜진 폐점의 꼴이 바뀐다**(1605): 꺼진 동안은 0줄이다(V2 · V3의 SAME 88). 켜진 뒤의 꼴은 판 S-B가 보고, 되돌리기는 상수 둘이다.
- **R5 규칙 세션과 겹친다**: `day_state.gd`는 R03b · R03e의 주인인 규칙 세션의 파일이다(065가 이미 고쳤다). 작업 0이 R05b의 가지를 보고, C4 뒤 그 세션에 "065a가 `day_state.gd`에 공개 읽기 다섯과 `tale_tag`의 첫날 갈래 · 하루의 기록 둘을 더했다"를 알린다.
- **R6 R05b가 중간에 합쳐져 해시 견줌이 흐려진다**: R05b가 곧 의뢰 사연 · 연습 카드를 고쳐 UI 장 몇의 해시가 바뀔 예정이다. **065a의 해시 견줌(SAME 88)은 V0 바탕과 같은 나무에서 끝낸다.** V0의 보고에 바탕을 받은 커밋 해시를 적고, V2 · V3 · V4 앞에 `git log`로 그 사이에 R05b의 커밋이 들었는지 본다. R05b가 중간에 합쳐지면 그 나무에서 V0(가져오기 뒤 `-SkipImport`로 거푸 찍은 UI 바탕 · 테스트 수)을 다시 받고 견준다. 그때 테스트 수의 기대(268 · 269 · 270)는 R05b가 더한 수만큼 올린다.

## 7. 나중에 사용자가 볼 판 S-B (HANDOFF 3번 — 계획을 막지 않는다)

메인이 대신 고른 것이다. 장은 V3의 열 장에서 고른다.

- 첫머리의 글 판: 어두운 바탕 위 종이 판 하나, 칼집 자리 왼쪽, 버튼 "문을 연다". 1일차에만 간판 줄이 붙는다(1602).
- 꼬리표 " · 이야기 N장"(064의 "이야기 · N장"을 고침)과 다시 청한 날의 " · 다시 청해 왔다", 곁 이야기의 첫날에는 꼬리표가 없음(1604).
- 갈래 문단은 사연의 둘째 문단 자리 하나다(1603).
- 폐점의 이야기 카드: 장부 판을 왼쪽으로 옮기고 오른쪽에 카드를 둔다(064의 "줄 하나"를 고침). 칸의 차례와 진행 줄의 두 꼴 — "다음 장까지 — 평판 a/b · 해낸 일 c/d" · "평판 · 해낸 일은 찼다 — 다음 장은 빠르면 N일차부터"(1605).
  - 같은 폐점에 한 장이 끝나고 다음 장이 열리면 앞 장의 끝 글 위에 다음 장의 글이 이어진다.
  - 장이 열린 채 기다리는 날의 틀의 말 셋: "N일차에 N장의 손님이 온다" · "N장의 손님이 N일차에 다시 온다" · "N장 — 그 손님을 기다린다".
- 처음 화면은 저장 정보 줄 끝의 " · 이야기 N장 「제목」"이다(1608).
- 글자 한도 표(1606).

## 8. 사용자 결정 필요

없다. 화면의 꼴 · 자리 · 틀의 말은 위임(U8 · 결정 1561)대로 메인이 고르고 판 S-B에 모은다. 줄거리의 큰 갈래를 바꾸는 것은 이 계획에 없다.

## 검토 대응(1회차 — v1)

- 디자인 APPROVE.
- **T1**(T241이 빈 글끼리 견줘 늘 통과): (가)를 골랐다. `with_texts`를 C1로 옮겼다(1607 끝 줄 · 4절 표 · 작업 1 · 작업 2). T241은 `with_texts`를 얹은 일정으로 돌고, ⓑ · ⓒ · ⓓ는 기대 글(첫 장의 `prologue_text` · `prologue_resume_text` · 굳힌 갈래의 문단 · `retry_paragraphs`)이 비지 않았음을 먼저 단언한다. ⓓ는 `requires_flags`로 가른 갈래 둘 이상에서 `base`가 아닌 갈래가 굳고, 플래그가 다른 두 하루가 다른 문단을 끼우는지 본다(작업 1의 T241 머리 · ⓓ). T240도 `with_texts`의 장을 쓴다.
- **T2**(한 폐점에 장 N이 끝나고 N+1이 열리는 날): (가)를 골랐다 — 둘 다 보인다. 1605에 `prior_head` · `prior`를 더해 N의 끝 글 아래에 N+1의 머리 · 형편 · `open_text`가 잇게 했고, body의 차례를 열림 → 끝 → 다시 청함 → 기다림으로 고쳤다. (나)를 버린 까닭(문턱이 전부 임시라 데이터 규칙이 066 이후의 표 고침에 쉽게 깨진다)은 1605에 적었다. 1609의 끝 줄, T240의 `closing_card` 목록, T241 ⓕ, 1607의 `closing-story-end`(가장 긴 카드를 이 경우로 다시 잡고 `SHOT_THRESHOLDS`가 닿게 함), V3.
- 비차단(기술, 받아들임): 새 장 열을 `wearhit` 0 판정(`$storyShots`)에 넣었다 — 1607, 4절 표, 작업 3, V3.
- 비차단(디자인, 받아들임): 장이 열린 채 기다리는 날의 틀의 말 셋 — 1605 body ④, T240, 판 S-B.

## v1 → v2 바뀐 것

- 머리: 버전 v2, 가지의 끝 `f098073` → `cf856bc`(R05a가 합쳐짐 · 테스트 266).
- 목표 2: 기존 테스트 260 → 266.
- 1605: 칸 넷 → 여섯(`prior_head` · `prior` 더함), body의 차례(v1 ① 끝 > ② 다시 청함 > ③ 열림 > ④ 빈 몸 → v2 ① 열림 > ② 끝 > ③ 다시 청함 > ④ 기다림의 틀의 말 셋), `prior`가 선 날 진행 줄 없음.
- 1607: `with_texts`를 C1에서 만든다. `closing-story-end`는 "1장이 끝난 폐점 + 숫자"에서 "1장이 끝나고 2장이 같이 열린 폐점"으로 바꾸고, 넘치면 한도를 줄인다. `wearhit` 0 판정을 더했다.
- 1609: 카드가 셀 자리의 이름, 끝남과 열림이 함께 서는 날.
- 4절 표: `story_fixture.gd`가 작업 2 → 1, `run_ui_shots.ps1`에 `$storyShots`.
- 작업 0: R05a 겹침 보기 → R05b 가지의 겹침 보기, 바탕 260 → 266, V0에 바탕의 커밋 해시.
- 작업 1: `with_texts`를 더함, T240에 끝 + 열림 · 기다림 셋, T241은 `with_texts`로 돌고 ⓑ · ⓒ · ⓓ에 비지 않음의 단언, ⓓ의 갈래 둘, ⓕ의 끝 + 열림. V1 262 → 268.
- 작업 2: `with_texts`를 뺌. V2 263 → 269.
- 작업 3 · 4: V3 · V4 264 → 270, V3에 `wearhit` 0과 가장 긴 카드, 읽을 것에 두 장이 갈려 읽히는지.
- 위험: R5는 R05b를 본다, R6(R05b가 중간에 합쳐지면 V0을 다시 받는다)을 더했다.
- 판 S-B: 끝 + 열림의 카드, 기다리는 날의 틀의 말 셋.
