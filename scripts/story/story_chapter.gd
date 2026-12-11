class_name StoryChapter
extends Resource
## 메인 이야기의 장 하나(계획 065 결정 1582 · 1584). 문이 열리는 조건과 장의 손님을 가리킨다. 값은 전부 임시.

## 소문자 · 숫자 · 밑줄, 24자까지. 저장 표시(story.open.<id>...)에 들어간다.
@export var id: StringName = &""
@export var title := ""
## 장의 열쇠 이야기(TaleData.id). chapter_wait_days 0.
@export var key_tale: StringName = &""
## 곁 이야기(TaleData.id). chapter_wait_days 1 이상.
@export var side_tales: Array[StringName] = []
## 문의 조건: 폐점의 평판 이상.
@export var min_reputation := 0
## 앞 장이 끝난 뒤에 해낸 수(첫 장은 지금 해낸 수) 이상.
@export var min_done := 0
## 장의 첫날이 이 날 이상.
@export var min_day := 0
## 장의 첫날이 앞 장의 첫날 + 이 값 이상.
@export var gap_days := 0
## 문의 매듭: 맺은 연계가 이 수 이상(결정 2032). 0이면 보지 않는다.
@export var min_knots := 0
## 꼭 맺어야 할 연계 id(결정 2032). 크기는 min_knots 이하다.
@export var requires_knots: Array[StringName] = []
## 늦어도 이 날(첫날)에는 다른 조건이 모자라도 열린다(결정 2033). 0이면 없다.
@export var latest_day := 0
@export var requires_flags := PackedStringArray()
@export var branches: Array[StoryBranch] = []
## 5장 꼴: 열쇠를 지고도 다시 청해 오는 횟수. 0이면 한 번에 끝.
@export var retry_limit := 0
@export var retry_wait_days := 3
@export var retry_paragraphs := PackedStringArray()
@export_multiline var prologue_text := ""
@export_multiline var prologue_resume_text := ""
## 첫머리 판 아래의 작은 글(목록의 첫 장만 쓴다 — 결정 1601).
@export var prologue_sign := ""
## 조례의 형편 한마디(그 장이 지금 장인 동안 폐점 카드의 머리에 선다).
@export var mood_text := ""
## 문이 열린 폐점의 사건 글.
@export_multiline var open_text := ""
## 장이 끝난 폐점의 사건 글(끝마다 다르다).
@export_multiline var end_text_kept := ""
@export_multiline var end_text_failed := ""
@export_multiline var end_text_declined := ""
## 다시 청함이 정해진 폐점의 글. %d는 다시 오는 날로 채운다.
@export_multiline var retry_text := ""
## 장이 끝난 폐점 카드의 장 끝 글 아래에 서는 증인 줄(결정 2643). 비면 카드가 지금과 같다.
@export var cameos: Array[StoryCameo] = []
## 막(1부터). 목록에서 줄지 않고 한 번에 하나씩 오른다 — 결정 2183.
@export var act := 1
## 막의 마지막 장만 — 비면 막간이 서지 않는다(결정 2691).
@export var interlude_title := ""
@export_multiline var interlude_text_kept := ""
@export_multiline var interlude_text_failed := ""
@export_multiline var interlude_text_declined := ""
@export var interlude_sign := ""
@export var interlude_mood_kept := ""
@export var interlude_mood_failed := ""
@export var interlude_mood_declined := ""
@export var interlude_lines: Array[StoryCameo] = []
@export var unties_scabbard := false
