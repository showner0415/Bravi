class_name FlourishCondition
extends CommissionCondition
## 관중 앞에서(계획 R09e, 결정 5144~5146): 받아넘김 · 머리 스침 · 런지의 박수를 claps_needed번 받은 뒤 유효타로 끝낸다. 같은 재주는 per_kind번까지(기본 한 번 — 결정 5161).
## 셈의 중심은 walk 하나다 — 기록의 기존 키만 읽는다(새 이벤트 · 키 0, 로드맵 E1).

enum Clap { PARRY, HEAD, LUNGE }

const CLAP_NAMES := ["받아넘김", "머리 스침", "런지"]

@export var claps_needed := 3
@export var per_kind := 1
@export var short_penalty := 25


func describe() -> String:
	var each: String = "한 번만" if per_kind == 1 else "%d번까지" % per_kind
	return "관중 앞에서 — 박수 %d번 뒤 유효타. 박수는 받아넘김 · 큰 칼질 뒤 머리 · 런지, 같은 재주는 %s. 모자라면 하나에 -%d." % [claps_needed, each, short_penalty]


func check_end(record: DuelRecord) -> String:
	var w := walk(record)
	if not w["finished"]:
		return ""
	var part_name: String = DuelTypes.PART_NAMES[int(w["finish_part_hit"])]
	var claps: int = int(w["claps"])
	if claps >= claps_needed:
		return "박수 속에 %s에 유효타" % part_name
	return "%s에 유효타 — 박수 %d/%d" % [part_name, claps, claps_needed]


func evaluate(record: DuelRecord) -> int:
	var w := walk(record)
	if not w["finished"]:
		return 0
	return maxi(100 - short_penalty * _short(w), 0)


func explain(record: DuelRecord) -> Array[String]:
	var lines: Array[String] = []
	var w := walk(record)
	if not w["finished"]:
		lines.append("유효타를 넣지 못했다 — 0점")
		return lines
	lines.append("%s에 유효타 — 100점에서 시작" % DuelTypes.PART_NAMES[int(w["finish_part_hit"])])
	var claps: int = int(w["claps"])
	if claps >= claps_needed:
		lines.append("박수 %d번 — 감점 없음" % claps_needed)
	else:
		lines.append("박수 %d/%d번 — -%d x %d" % [claps, claps_needed, short_penalty, _short(w)])
	var kinds: Array = w["kinds"]
	var got: Array[String] = []
	for i in kinds.size():
		if int(kinds[i]) > 0:
			got.append("%s %d" % [CLAP_NAMES[i], int(kinds[i])])
	if not got.is_empty():
		lines.append("받은 박수: %s" % " · ".join(got))
	var over: int = int(w["over"])
	if over > 0:
		lines.append("같은 재주 되풀이 %d번 — 박수 없음" % over)
	return lines


func live_meter(record: DuelRecord) -> Dictionary:
	var w := walk(record)
	var shown: int = mini(int(w["claps"]), claps_needed)
	return {"label": "박수", "value": 100 * shown / maxi(claps_needed, 1), "pending": 0, "text": "박수 %d/%d" % [shown, claps_needed]}


func stagger_hint(record: DuelRecord) -> String:
	var w := walk(record)
	var claps: int = int(w["claps"])
	if w["finished"] or claps >= claps_needed:
		return ""
	return "치지 마라 — 박수 %d/%d" % [claps, claps_needed]


## 받아넘김 자리 글은 내 공격 뒤에만 선다(예비 동작 읽기를 가리지 않는다 — R09d 5134와 같은 쪽).
func attack_note(record: DuelRecord) -> String:
	var w := walk(record)
	if w["finished"]:
		return ""
	var kind: int = int(w["last_kind"])
	if kind < 0:
		return ""
	if not w["last_counted"]:
		return "같은 재주 — 박수 없음"
	if int(w["claps"]) > claps_needed:
		return "박수 — %s" % CLAP_NAMES[kind]
	return "박수 — %s %d/%d" % [CLAP_NAMES[kind], int(w["claps"]), claps_needed]


## 박수가 처음 찬 이벤트의 시각(통계 줄). 안 찼으면 -1.0.
func reach_time(record: DuelRecord) -> float:
	return float(walk(record)["reach_t"])


## 기록을 앞에서부터 걸어 셈 재료를 돌려준다. 끝난 뒤의 이벤트는 걷지 않는다.
## {claps, kinds: [받아넘김, 머리 스침, 런지], over, finished, finish_part_hit, reach_t, last_kind, last_counted}
func walk(record: DuelRecord) -> Dictionary:
	var kinds: Array[int] = [0, 0, 0]
	var claps := 0
	var over := 0
	var finished := false
	var finish_part_hit := -1
	var reach_t := -1.0
	var last_kind := -1
	var last_counted := false
	for ev in record.events:
		if finished:
			break
		var type: StringName = ev.get("type", &"")
		var kind := -1
		if type == DuelRecord.STRIKE:
			if int(ev.get("result", -1)) == DuelTypes.StrikeResult.PARRIED:
				kind = Clap.PARRY
		elif type == DuelRecord.ATTACK:
			var part: int = int(ev.get("part", -1))
			var result: int = int(ev.get("result", -1))
			last_kind = -1
			if result == DuelTypes.AttackResult.HIT:
				if part >= 0 and part != DuelTypes.Part.HAT:
					finished = true
					finish_part_hit = part
				continue
			if result == DuelTypes.AttackResult.GRAZE:
				if bool(ev.get("lunge", false)):
					kind = Clap.LUNGE
				# 맞받은 찌름의 머리 스침은 큰 공격 뒤가 아니라 박수가 아니다(v1.1)
				elif part == DuelTypes.Part.HEAD and ev.get("meet", &"") != &"hit":
					kind = Clap.HEAD
		if kind < 0:
			continue
		var counted := kinds[kind] < per_kind
		if counted:
			kinds[kind] += 1
			claps += 1
			if claps == claps_needed:
				reach_t = float(ev.get("t", -1.0))
		else:
			over += 1
		if type == DuelRecord.ATTACK:
			last_kind = kind
			last_counted = counted
	return {"claps": claps, "kinds": kinds, "over": over, "finished": finished, "finish_part_hit": finish_part_hit,
		"reach_t": reach_t, "last_kind": last_kind, "last_counted": last_counted}


func _short(w: Dictionary) -> int:
	return maxi(claps_needed - int(w["claps"]), 0)
