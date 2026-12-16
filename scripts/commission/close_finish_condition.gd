class_name CloseFinishCondition
extends CommissionCondition
## 덧조건: 판을 끝낸 유효타의 간격이 밀착이 아니면 한 번 깎는다(R09d 결정 5130). 판을 끝내지 않고 점수는 penalty로만 낸다.
## 판을 끝낸 공격은 기록의 마지막 ATTACK이다 - 조건은 전이마다 묻고 END가 뒤따른다. 이벤트 키는 .get으로 읽는다(결정 2211).

@export var miss_penalty := 30


func describe() -> String:
	return "밀착에서 끝내기 · 밖이면 -%d" % miss_penalty


func short_describe() -> String:
	return "밀착에서 끝내기 -%d" % miss_penalty


## 판을 끝낸 공격의 간격. 조건으로 끝난 판이 아니거나 마지막 ATTACK이 없으면 -1.
func finish_distance(record: DuelRecord) -> int:
	if not record.ended or record.end_reason != DuelTypes.EndReason.CONDITION:
		return -1
	for i in range(record.events.size() - 1, -1, -1):
		var ev: Dictionary = record.events[i]
		if ev.get("type", &"") == DuelRecord.ATTACK:
			return int(ev.get("distance", DuelTypes.Distance.CLOSE))
	return -1


func missed(record: DuelRecord) -> bool:
	var d := finish_distance(record)
	return d >= 0 and d != DuelTypes.Distance.CLOSE


func penalty(record: DuelRecord) -> int:
	return miss_penalty if missed(record) else 0


func explain(record: DuelRecord) -> Array[String]:
	var out: Array[String] = []
	var d := finish_distance(record)
	if d < 0:
		return out
	if d == DuelTypes.Distance.CLOSE:
		out.append("밀착에서 끝냈다 — 감점 없음")
	else:
		out.append("%s에서 끝냈다 — -%d" % [DuelTypes.DISTANCE_NAMES[d], miss_penalty])
	return out


func warning_now(_direction: int, distance: int) -> String:
	if distance == DuelTypes.Distance.CLOSE:
		return ""
	return "밀착 밖에서 끝내면 -%d" % miss_penalty
