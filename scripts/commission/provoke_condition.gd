class_name ProvokeCondition
extends CommissionCondition
## 버릇 끌어내기(계획 R08d, 결정 5034~5038): 상대 버릇의 반응을 count번 막거나 받아넘긴 뒤 유효타로 끝낸다.
## 셈의 중심은 walk 하나다. 나머지는 모두 그 위에 선다(상태는 두지 않는다).

@export var count := 2
@export var short_penalty := 25
@export var finish_part := -1
@export var hit_penalty := 30
## 버릇의 발동 조건을 조건 글에 싣는 말(결정 5165). 비우면 옛 글. 그 상대 버릇의 트리거 · 수와 맞아야 한다(T545).
@export var trigger_note := ""


func describe() -> String:
	if trigger_note != "":
		if finish_part < 0:
			return "버릇 끌어내기 — %s 나오는 반응을 %d번 막거나 받아넘긴 뒤 유효타. 모자라면 -%d씩, 피하면 안 셈." % [trigger_note, count, short_penalty]
		return "버릇 끌어내기 — %s 나오는 반응을 %d번 막거나 받아넘긴 뒤 %s에 유효타. 모자라면 -%d씩, 다른 곳 -%d." % [trigger_note, count, DuelTypes.PART_NAMES[finish_part], short_penalty, hit_penalty]
	if finish_part < 0:
		return "버릇 끌어내기 — 버릇의 반응을 %d번 막거나 받아넘긴 뒤 유효타. 피하거나 밀려나면 세지 않고, 모자라면 하나에 -%d." % [count, short_penalty]
	return "버릇 끌어내기 — 버릇의 반응을 %d번 막거나 받아넘긴 뒤 %s에 유효타. 모자라면 하나에 -%d, 다른 곳 유효타는 -%d." % [count, DuelTypes.PART_NAMES[finish_part], short_penalty, hit_penalty]


func check_end(record: DuelRecord) -> String:
	var w := walk(record)
	if not w["finished"]:
		return ""
	var part_name: String = DuelTypes.PART_NAMES[int(w["finish_part_hit"])]
	var received: int = int(w["received"])
	if received >= count:
		return "버릇을 받아낸 뒤 %s에 유효타" % part_name
	return "%s에 유효타 — 버릇 %d/%d" % [part_name, received, count]


func evaluate(record: DuelRecord) -> int:
	var w := walk(record)
	if not w["finished"]:
		return 0
	var lost: int = short_penalty * _short(w) + hit_penalty * int(w["strays"])
	return maxi(100 - lost, 0)


func explain(record: DuelRecord) -> Array[String]:
	var lines: Array[String] = []
	var w := walk(record)
	if not w["finished"]:
		lines.append("유효타를 넣지 못했다 — 0점")
		return lines
	lines.append("%s에 유효타 — 100점에서 시작" % DuelTypes.PART_NAMES[int(w["finish_part_hit"])])
	var received: int = int(w["received"])
	var short := _short(w)
	if received >= count:
		lines.append("버릇을 %d번 받아냈다 — 감점 없음" % count)
	else:
		lines.append("버릇을 %d/%d번 받아냈다 — -%d x %d" % [received, count, short_penalty, short])
	var spoiled: int = int(w["spoiled"])
	var dodged: int = int(w["dodged"])
	var strays: int = int(w["strays"])
	if spoiled > 0:
		lines.append("받다가 맞거나 밀려난 반응 %d — 세지 않음" % spoiled)
	if dodged > 0:
		lines.append("물러서 헛치게 한 반응 %d — 세지 않음" % dodged)
	if strays > 0:
		lines.append("다른 곳 유효타 %d회 — -%d" % [strays, strays * hit_penalty])
	return lines


func live_meter(record: DuelRecord) -> Dictionary:
	var w := walk(record)
	var shown: int = mini(int(w["received"]), count)
	return {"label": "버릇", "value": 100 * shown / maxi(count, 1), "pending": 0, "text": "버릇 받아냄 %d/%d" % [shown, count]}


func stagger_hint(record: DuelRecord) -> String:
	var w := walk(record)
	var received: int = int(w["received"])
	if w["finished"] or received >= count:
		return ""
	return "치지 마라 — 버릇 %d/%d" % [received, count]


## 기록을 앞에서부터 걸어 셈 재료를 돌려준다(결정 5035). 끝난 뒤의 이벤트는 걷지 않는다.
## {drawn: 끌어낸 반응 수, received, spoiled, dodged, strays, finished, finish_part_hit}
func walk(record: DuelRecord) -> Dictionary:
	var drawn := 0
	var received := 0
	var spoiled := 0
	var dodged := 0
	var strays := 0
	var finished := false
	var finish_part_hit := -1
	var reacting := false
	for ev in record.events:
		if finished:
			break
		var type: StringName = ev.get("type", &"")
		if type == DuelRecord.TELL_START:
			reacting = bool(ev.get("is_habit", false))
			if reacting:
				drawn += 1
		elif type == DuelRecord.STAGGER_START:
			reacting = false
		elif type == DuelRecord.STRIKE:
			# 반응의 결과는 그 패턴의 마지막 STRIKE 하나다 — 패턴은 막힘 · 패리에서만 이어진다(결정 5035)
			if not reacting or float(ev.get("next_strike", -1.0)) >= 0.0:
				continue
			reacting = false
			var result: int = int(ev.get("result", -1))
			if result == DuelTypes.StrikeResult.WHIFF:
				dodged += 1
			elif (result == DuelTypes.StrikeResult.BLOCKED or result == DuelTypes.StrikeResult.PARRIED) and not bool(ev.get("shove", false)):
				received += 1
			else:
				spoiled += 1
		elif type == DuelRecord.ATTACK:
			var part: int = int(ev.get("part", -1))
			if int(ev.get("result", -1)) != DuelTypes.AttackResult.HIT or part < 0:
				continue
			if finish_part >= 0 and part == finish_part:
				finished = true
				finish_part_hit = part
			elif part == DuelTypes.Part.HAT:
				continue
			elif finish_part >= 0:
				strays += 1
			else:
				finished = true
				finish_part_hit = part
	return {"drawn": drawn, "received": received, "spoiled": spoiled, "dodged": dodged, "strays": strays, "finished": finished, "finish_part_hit": finish_part_hit}


func _short(w: Dictionary) -> int:
	return maxi(count - int(w["received"]), 0)
