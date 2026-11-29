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
