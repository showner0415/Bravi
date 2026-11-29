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
@export var requires_flags := PackedStringArray()
@export var branches: Array[StoryBranch] = []
## 5장 꼴: 열쇠를 지고도 다시 청해 오는 횟수. 0이면 한 번에 끝.
@export var retry_limit := 0
@export var retry_wait_days := 3
@export var retry_paragraphs := PackedStringArray()
@export_multiline var prologue_text := ""
@export_multiline var prologue_resume_text := ""
