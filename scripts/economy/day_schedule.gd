class_name DaySchedule
extends Resource
## 날의 순서. N일차의 손님은 days의 N번째 하루이고, 끝까지 가면 loop_from번째 하루로 돌아간다.
## day_01만 남기면 날마다 같은 손님이 오는 하루다.

@export var days: Array[DayData] = []
## 그날 못 만난 이야기가 다른 날 다시 서게 하는 목록(계획 R03b 결정 1221). 비면 지금과 같다.
@export var tales: Array[TaleData] = []
## 끝까지 간 뒤 다시 도는 자리(빈 칸을 뺀 자리, 1부터). 범위 밖이면 1 — 052 결정 814
@export var loop_from := 1
## 메인 이야기의 장(계획 065 결정 1582). 목록의 차례가 장의 차례다. 비면 장이 돌지 않는다.
@export var chapters: Array[StoryChapter] = []
## 폐점 카드의 도시 소식(계획 077 결정 2116). 비면 지금과 같다.
@export var news: Array[StoryNews] = []


## N일차(1부터)의 하루. 빈 칸은 건너뛰고 센다. 쓸 날이 없으면 null.
func day_for(day_number: int) -> DayData:
	var index := index_for(day_number)
	if index < 0:
		return null
	return _filled()[index]


## N일차의 하루가 빈 칸을 뺀 목록의 몇 번째인지(0부터). 쓸 날이 없으면 -1.
func index_for(day_number: int) -> int:
	var size := _filled().size()
	if size == 0:
		return -1
	var start := loop_from if loop_from >= 1 and loop_from <= size else 1
	var i := day_number - 1
	if i >= 0 and i < size:
		return i
	return (start - 1) + posmod(i - size, size - start + 1)


func _filled() -> Array[DayData]:
	var filled: Array[DayData] = []
	for day in days:
		if day != null:
			filled.append(day)
	return filled
