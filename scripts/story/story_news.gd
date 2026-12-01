class_name StoryNews
extends Resource
## 폐점 카드에 서는 도시 소식 한 줄(계획 077 결정 2116). 장의 첫날 + wait_days의 폐점에만 서고 저장 표시는 없다.

## 소문자 · 숫자 · 밑줄, 24자까지.
@export var id: StringName = &""
## 60자 안, 문단 하나(StoryText.NEWS_MAX).
@export var text := ""
## 이 장이 열렸거나 끝난 뒤의 소식이다.
@export var after_chapter: StringName = &""
## 그 장의 첫날로부터 며칠 뒤 폐점에 서는가.
@export var wait_days := 1
## 3장의 이름을 말하는 소식이 3장 열쇠를 미룬 손에게 장부보다 먼저 서면 안 되어 더한 칸(결정 2116).
## "" = 열렸거나 끝났으면 됨, "done" = 아무 끝, "kept" · "failed" · "declined" = 그 끝이어야 함.
@export var needs_end := ""
@export var requires_flags := PackedStringArray()
@export var excluded_flags := PackedStringArray()
