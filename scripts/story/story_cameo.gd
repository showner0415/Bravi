class_name StoryCameo
extends Resource
## 장이 끝난 폐점 카드의 장 끝 글 아래에 서는 증인 줄 하나(계획 088 결정 2643). 저장 표시 없이 그 폐점에만 선다.

## 폐점의 플래그에 이 표시가 있어야 선다(하나 — 2018). 데이터가 남기는 표시이거나 앞 장의 끝 표시 story.end.<장>.<끝>.
@export var flag := ""
## 60자 안, 문단 하나(StoryText.CAMEO_MAX).
@export var text := ""
## 비면 장의 아무 끝. 아니면 kept · failed · declined 가운데 — 5장을 돌려보낸 끝에는 광장의 판이 없고 2장의 줄은 끝마다 글이 다르다.
@export var ends := PackedStringArray()
