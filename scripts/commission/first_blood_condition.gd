class_name FirstBloodCondition
extends CommissionCondition
## 첫 피: 상대의 몸에 유효타 한 번이면 끝난다. 머리는 피를 보지만 감점이다.
## 스침은 점수에 영향이 없고(risky_graze_penalty를 켜지 않는 한), 모자(깃털)는 피가 아니라 세지 않는다.

## 유효타가 들어가면 만점인 부위.
@export var clean_parts: Array[DuelTypes.Part] = [
	DuelTypes.Part.TORSO, DuelTypes.Part.SWORD_ARM, DuelTypes.Part.SWORD_HAND, DuelTypes.Part.LEGS,
]
## 유효타가 들어가면 결투는 끝나지만 감점인 부위.
@export var risky_parts: Array[DuelTypes.Part] = [DuelTypes.Part.HEAD]
@export var clean_score := 100
@export var risky_score := 40
## 위험 부위를 스칠 때마다 깎는 점수. 0이면 스침을 채점하지 않는다(기본).
@export var risky_graze_penalty := 0
## 비면 옛 첫 피 그대로(R13f 5431). 판의 첫 닿음이 이 가운데 하나여야 만점.
@export var first_touch_parts: Array[DuelTypes.Part] = []
## 첫 닿음이 어긋난 판의 본 점수 상한(S2 가 — 사용자가 고른 값).
@export var first_touch_miss_score := 70


func describe() -> String:
	if not first_touch_parts.is_empty():
		return "첫 피 — 첫 칼은 %s에, 어긋나면 %d점까지. 피는 몸통·팔·손·다리 어디든, 머리는 감점." % [_part_list(first_touch_parts), first_touch_miss_score]
	var body := "상대의 몸통·팔·손·다리에 유효타 한 번. 머리를 치면 감점."
	if risky_graze_penalty > 0:
		return "첫 피 — %s 머리는 스치기만 해도 감점." % body
	return "첫 피 — 유효타만 본다. %s" % body


func check_end(record: DuelRecord) -> String:
	var hit := _first_blood(record)
	if hit.is_empty():
		return ""
	return "첫 피 — %s" % DuelTypes.PART_NAMES[hit["part"]]


func evaluate(record: DuelRecord) -> int:
	var hit := _first_blood(record)
	if hit.is_empty():
		return 0
	var score := risky_score if risky_parts.has(hit["part"]) else clean_score
	if risky_graze_penalty > 0:
		score = maxi(score - risky_graze_penalty * _risky_grazes(record), 0)
	if first_touch_missed(record):
		score = mini(score, first_touch_miss_score)
	return score


func explain(record: DuelRecord) -> Array[String]:
	var lines: Array[String] = []
	var hit := _first_blood(record)
	if hit.is_empty():
		lines.append("피를 보지 못했다 — 0점")
		return lines
	if risky_parts.has(hit["part"]):
		lines.append("%s에 유효타 — 위험한 곳이라 %d점" % [DuelTypes.PART_NAMES[hit["part"]], risky_score])
	else:
		lines.append("%s에 유효타 — %d점" % [DuelTypes.PART_NAMES[hit["part"]], clean_score])
	if not first_touch_parts.is_empty():
		var touch := first_touch(record)
		var touch_name: String = DuelTypes.PART_NAMES[touch["part"]]
		if first_touch_missed(record):
			lines.append("첫 칼 — %s, 바란 곳(%s)이 아니라 %d점까지" % [touch_name, _part_list(first_touch_parts), first_touch_miss_score])
		else:
			lines.append("첫 칼 — %s, 바란 대로" % touch_name)
	var grazes := _risky_grazes(record)
	if risky_graze_penalty > 0 and grazes > 0:
		lines.append("머리 스침 %d회 — -%d x %d" % [grazes, risky_graze_penalty, grazes])
	return lines


## 피를 본 첫 유효타. 없으면 빈 Dictionary.
func _first_blood(record: DuelRecord) -> Dictionary:
	for ev in record.events:
		if ev["type"] == DuelRecord.ATTACK and ev["result"] == DuelTypes.AttackResult.HIT \
				and (clean_parts.has(ev["part"]) or risky_parts.has(ev["part"])):
			return ev
	return {}


## 판의 첫 닿음(스침 · 유효타, 부위 불문 — 모자도 닿음). 없으면 빈 Dictionary.
func first_touch(record: DuelRecord) -> Dictionary:
	for ev in record.events:
		if ev["type"] == DuelRecord.ATTACK \
				and (ev["result"] == DuelTypes.AttackResult.GRAZE or ev["result"] == DuelTypes.AttackResult.HIT):
			return ev
	return {}


## 칸이 차 있고 첫 닿음이 그 부위 밖이면 참.
func first_touch_missed(record: DuelRecord) -> bool:
	if first_touch_parts.is_empty():
		return false
	var touch := first_touch(record)
	if touch.is_empty():
		return false
	return not first_touch_parts.has(touch["part"])


## 어긋남이 이 조건의 점수를 정했을 때만 참 — 다른 감점이 V 밑으로 끌었으면 거짓(R13k2 5526).
func first_touch_capped(record: DuelRecord) -> bool:
	return first_touch_missed(record) and evaluate(record) == first_touch_miss_score


func opening_hint(record: DuelRecord, _hand_windup: float) -> String:
	if first_touch_parts.is_empty() or record.ended or not first_touch(record).is_empty():
		return ""
	return "첫 칼은 %s에" % _part_list(first_touch_parts)


func attack_note(record: DuelRecord) -> String:
	if first_touch_parts.is_empty():
		return ""
	var touch := first_touch(record)
	if touch.is_empty():
		return ""
	# 자리로 견준다: 첫 닿음이 기록의 마지막 ATTACK일 때만.
	var last_attack: int = -1
	var touch_index: int = -1
	for i in record.events.size():
		var ev: Dictionary = record.events[i]
		if ev["type"] == DuelRecord.ATTACK:
			last_attack = i
		if touch_index < 0 and is_same(ev, touch):
			touch_index = i
	if last_attack < 0 or last_attack != touch_index:
		return ""
	if first_touch_missed(record):
		return "첫 칼 — 어긋남(%d점까지)" % first_touch_miss_score
	return "첫 칼 — 바란 대로"


## 위험 부위를 스친 횟수.
func _risky_grazes(record: DuelRecord) -> int:
	var count := 0
	for ev in record.events:
		if ev["type"] == DuelRecord.ATTACK and ev["result"] == DuelTypes.AttackResult.GRAZE \
				and risky_parts.has(ev["part"]):
			count += 1
	return count


func _part_list(parts: Array) -> String:
	var names: Array[String] = []
	for p in parts:
		names.append(DuelTypes.PART_NAMES[p])
	return " · ".join(names)
