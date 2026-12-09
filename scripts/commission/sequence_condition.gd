class_name SequenceCondition
extends CommissionCondition
## 차례(계획 R08b, 결정 5011~5018): 단계를 앞에서부터 채우고, 마지막 단계 부위의 유효타로 끝난다.
## 셈의 중심은 walk 하나다. 나머지는 모두 그 위에 선다(상태는 두지 않는다).

@export var steps: Array[SequenceStep] = []
@export var order_penalty := 25
@export var skip_penalty := 50
@export var hit_penalty := 30


func describe() -> String:
	var names: Array[String] = []
	for step in steps:
		names.append("%s %s" % [DuelTypes.PART_NAMES[step.part], _kind_word(step)])
	return "차례 — %s. 뒤 부위는 먼저 스쳐도 감점, 건너뛰어도 감점." % ", 그다음 ".join(names)


func check_end(record: DuelRecord) -> String:
	var w := walk(record)
	if not w["finished"]:
		return ""
	if int(w["skipped"]) == 0:
		return "차례대로 %s에 유효타" % _last_name()
	return "%s에 유효타 — 차례를 건너뜀" % _last_name()


func evaluate(record: DuelRecord) -> int:
	var w := walk(record)
	if not w["finished"]:
		return 0
	var lost: int = order_penalty * int(w["breaches"]) + skip_penalty * int(w["skipped"]) + hit_penalty * int(w["strays"])
	return maxi(100 - lost, 0)


func explain(record: DuelRecord) -> Array[String]:
	var lines: Array[String] = []
	var w := walk(record)
	if not w["finished"]:
		lines.append("%s에 유효타를 넣지 못했다 — 0점" % _last_name())
		return lines
	lines.append("%s에 유효타 — 100점에서 시작" % _last_name())
	var breaches: int = int(w["breaches"])
	var skipped: int = int(w["skipped"])
	var strays: int = int(w["strays"])
	if breaches > 0:
		lines.append("차례 어김 %d번 — -%d x %d" % [breaches, order_penalty, breaches])
	if skipped > 0:
		lines.append("건너뛴 단계 %d — -%d" % [skipped, skipped * skip_penalty])
	if strays > 0:
		lines.append("다른 곳 유효타 %d회 — -%d" % [strays, strays * hit_penalty])
	if breaches == 0 and skipped == 0 and strays == 0:
		lines.append("차례를 지켰다 — 감점 없음")
	return lines


func live_meter(record: DuelRecord) -> Dictionary:
	if steps.is_empty():
		return {}
	var w := walk(record)
	var done: int = int(w["next"])
	var total := steps.size()
	var text := "%d/%d" % [done, total]
	if not w["finished"]:
		var step := steps[done]
		text = "%d/%d 다음 %s %s" % [done, total, DuelTypes.PART_NAMES[step.part], _kind_word(step)]
	return {"label": "차례", "value": 100 * done / total, "pending": 0, "text": text}


func attack_note(record: DuelRecord) -> String:
	var w := walk(record)
	var last: StringName = w["last"]
	if last == &"advance":
		var done: int = int(w["next"])
		return "차례 %d/%d — 다음 %s" % [done, steps.size(), DuelTypes.PART_NAMES[steps[done].part]]
	if last == &"breach":
		return "차례 어김 — -%d" % order_penalty
	return ""


## 기록을 앞에서부터 걸어 셈 재료를 돌려준다(결정 5015). 끝난 뒤의 이벤트는 걷지 않는다.
## {next: 넘긴 단계 수, breaches, skipped, strays, finished, last: 마지막 ATTACK의 갈래}
func walk(record: DuelRecord) -> Dictionary:
	var next := 0
	var breaches := 0
	var skipped := 0
	var strays := 0
	var finished := false
	var last: StringName = &""
	var count := steps.size()
	if count == 0:
		return {"next": 0, "breaches": 0, "skipped": 0, "strays": 0, "finished": false, "last": last}
	var final_part: int = steps[count - 1].part
	for ev in record.events:
		if finished:
			break
		if ev.get("type") != DuelRecord.ATTACK:
			continue
		last = &"free"
		var result: int = int(ev.get("result", -1))
		var part: int = int(ev.get("part", -1))
		if part < 0 or (result != DuelTypes.AttackResult.GRAZE and result != DuelTypes.AttackResult.HIT):
			continue
		var is_hit := result == DuelTypes.AttackResult.HIT
		var current := steps[next]
		if part == current.part and (is_hit or not current.need_hit):
			next += 1
			if next == count:
				finished = true
				last = &"finish"
			else:
				last = &"advance"
		elif part == final_part and is_hit:
			skipped = count - 1 - next
			finished = true
			last = &"skip_finish"
		elif _step_index(part) > next:
			breaches += 1
			last = &"breach"
		elif is_hit:
			strays += 1
			last = &"stray"
	return {"next": next, "breaches": breaches, "skipped": skipped, "strays": strays, "finished": finished, "last": last}


func _step_index(part: int) -> int:
	for i in steps.size():
		if steps[i].part == part:
			return i
	return -1


func _last_name() -> String:
	return DuelTypes.PART_NAMES[steps[steps.size() - 1].part] if not steps.is_empty() else ""


func _kind_word(step: SequenceStep) -> String:
	return "유효타" if step.need_hit else "스침"
