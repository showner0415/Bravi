class_name CommissionIntent
extends Resource
## 의뢰인의 뜻(R13d 결정 5420) - 충족도는 그대로 두고 지켰을 때만 팁 상한이 오른다. 기록의 기존 키만 읽는다.
## Commission을 타입으로 쓰지 않는다(결정 5265 - 서로 물리면 종료 때 누수).

enum Kind { ONLY_PART, SPREAD, BIG_FINISH }

@export var kind: Kind = Kind.ONLY_PART
## ONLY_PART만 쓴다 - 스침의 과반이 닿아야 하는 부위.
@export var part: DuelTypes.Part = DuelTypes.Part.HAT
## SPREAD만 쓴다 - 스쳐야 하는 서로 다른 부위의 수.
@export var spread_parts := 3
@export var tip_bonus := 0


## ONLY_PART {grazes, on_part} / SPREAD {parts: 스친 부위 목록} / BIG_FINISH {finish: -1 판정 없음 0 밖 1 안, why}
func judge(record: DuelRecord) -> Dictionary:
	if kind == Kind.BIG_FINISH:
		return _judge_big(record)
	var grazes := 0
	var on_part := 0
	var parts: Array[int] = []
	for ev in record.events:
		if ev.get("type", &"") != DuelRecord.ATTACK:
			continue
		if int(ev.get("result", -1)) != DuelTypes.AttackResult.GRAZE:
			continue
		var p: int = int(ev.get("part", -1))
		grazes += 1
		if p == int(part):
			on_part += 1
		if not parts.has(p):
			parts.append(p)
	if kind == Kind.SPREAD:
		return {"parts": parts}
	return {"grazes": grazes, "on_part": on_part}


func kept(record: DuelRecord) -> bool:
	if not (record.ended and record.end_reason == DuelTypes.EndReason.CONDITION):
		return false
	var j: Dictionary = judge(record)
	if kind == Kind.SPREAD:
		return (j["parts"] as Array).size() >= spread_parts
	if kind == Kind.BIG_FINISH:
		return int(j["finish"]) == 1
	var grazes: int = int(j["grazes"])
	var on_part: int = int(j["on_part"])
	return grazes > 0 and on_part * 2 > grazes


func describe() -> String:
	match kind:
		Kind.SPREAD:
			return "뜻대로: 서로 다른 %d곳 이상 스치고 — 팁 더" % spread_parts
		Kind.BIG_FINISH:
			return "뜻대로: 큰 칼질 뒤에 무너뜨려 — 팁 더"
	return "뜻대로: 스침의 과반을 %s에 — 팁 더" % DuelTypes.PART_NAMES[int(part)]


## 문 밖(끝나지 않았거나 조건으로 안 끝난 판)이면 빈 글.
func result_line(record: DuelRecord) -> String:
	if not (record.ended and record.end_reason == DuelTypes.EndReason.CONDITION):
		return ""
	var ok: bool = kept(record)
	var j: Dictionary = judge(record)
	var head: String = "뜻대로" if ok else "뜻대로는 아님"
	match kind:
		Kind.SPREAD:
			var n: int = (j["parts"] as Array).size()
			if ok:
				return "뜻대로 — 스친 곳 %d" % n
			return "뜻대로는 아님 — 스친 곳 %d(%d곳이어야)" % [n, spread_parts]
		Kind.BIG_FINISH:
			if ok:
				return "뜻대로 — 큰 칼질 뒤에 무너뜨려 끝냄"
			return "뜻대로는 아님 — 큰 칼질 밖에서 무너뜨림"
	var name: String = DuelTypes.PART_NAMES[int(part)]
	var text: String = "%s — 스침 %d 가운데 %s %d" % [head, int(j["grazes"]), name, int(j["on_part"])]
	return text if ok else text + "(과반이어야)"


## 5380의 경계를 따름 - 바꾸면 T589 5번이 견준다. 분류만 is_big(버릇의 반응 포함)이고 나머지는 SignatureFinishCondition.judge와 같다.
func _judge_big(record: DuelRecord) -> Dictionary:
	var is_big_window := false
	var win_end := INF
	var last_inside := -1
	var last_why := &""
	var last_attack_result := -1
	for ev in record.events:
		var type: StringName = ev.get("type", &"")
		var t: float = float(ev.get("t", 0.0))
		if type == DuelRecord.END:
			break
		elif type == DuelRecord.TELL_START:
			var atk: Variant = ev.get("attack", null)
			is_big_window = atk is AttackData and atk.is_big
			win_end = INF
		elif type == DuelRecord.STRIKE:
			if float(ev.get("next_strike", -1.0)) < 0.0:
				win_end = float(ev.get("recovery_end", t + float(ev.get("recovery", 0.0))))
		elif type == DuelRecord.ATTACK:
			var result: int = int(ev.get("result", -1))
			last_attack_result = result
			if result == DuelTypes.AttackResult.GRAZE or bool(ev.get("spiked", false)):
				win_end = minf(win_end, t)
		elif type == DuelRecord.STAGGER_START:
			if is_big_window and t <= win_end:
				last_inside = 1
				last_why = &"big"
			else:
				last_inside = 0
				last_why = &"outside"
			is_big_window = false
	var finish := -1
	if record.ended and record.end_reason == DuelTypes.EndReason.CONDITION \
			and last_attack_result == DuelTypes.AttackResult.HIT and last_inside >= 0:
		finish = last_inside
	return {"finish": finish, "why": last_why}
