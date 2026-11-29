class_name StoryBranch
extends Resource
## 장의 갈래 하나(계획 065 결정 1584). 문이 열릴 때 처음 맞는 갈래가 굳는다.

## 소문자 · 숫자 · 밑줄, 8자까지(저장 표시에 든다).
@export var id: StringName = &""
## 이 플래그가 모두 있어야 맞는다.
@export var requires_flags := PackedStringArray()
## 이 장이 끝나 있어야 맞는다(빈 글이면 따지지 않는다).
@export var after_chapter: StringName = &""
## after_chapter의 끝(kept · failed · declined). 비면 아무 끝.
@export var after_end := ""
## 이 갈래일 때 사연에 끼우는 글.
@export_multiline var paragraph := ""
