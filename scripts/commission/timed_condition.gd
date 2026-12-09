class_name TimedCondition
extends CommissionCondition
## 덧조건: 종(bell_sec) 앞 · 뒤에 판을 끝낸다(R08c 결정 5023). 판을 끝내지 않고 점수는 penalty로만 낸다.
## 어김은 끝낸 시각 하나로 센다 — 조건으로 끝난 판만, 한 판에 한 번(결정 5024).

enum Kind { BEFORE, AFTER }

@export var kind: Kind = Kind.BEFORE
@export var bell_sec := 60
@export var miss_penalty := 30


func describe() -> String:
	if kind == Kind.BEFORE:
		return "종(%d초) 전에 끝내기 · 넘기면 -%d" % [bell_sec, miss_penalty]
	return "종(%d초) 뒤에 끝내기 · 앞서면 -%d" % [bell_sec, miss_penalty]


## 끝난 기록이 종의 어느 쪽에서 끝났는가. 시간 끝 · 내 패배 · 끝나지 않은 기록은 어김이 아니다.
func missed(record: DuelRecord) -> bool:
	if not record.ended or record.end_reason != DuelTypes.EndReason.CONDITION:
		return false
	if kind == Kind.BEFORE:
		return record.elapsed > bell_sec
	return record.elapsed < bell_sec


func penalty(record: DuelRecord) -> int:
	return miss_penalty if missed(record) else 0


func explain(record: DuelRecord) -> Array[String]:
	var out: Array[String] = []
	if not record.ended or record.end_reason != DuelTypes.EndReason.CONDITION:
		return out
	if kind == Kind.BEFORE:
		if missed(record):
			out.append("종 뒤에 끝냈다 — %.1f초 · -%d" % [record.elapsed, miss_penalty])
		else:
			out.append("종(%d초) 전에 끝냈다 — 감점 없음" % bell_sec)
	else:
		if missed(record):
			out.append("종 전에 끝냈다 — %.1f초 · -%d" % [record.elapsed, miss_penalty])
		else:
			out.append("종(%d초) 뒤에 끝냈다 — 감점 없음" % bell_sec)
	return out


func clock_mark(time: float) -> String:
	if time < bell_sec:
		return "종까지 %.1f초" % (bell_sec - time)
	return "종 울림"
