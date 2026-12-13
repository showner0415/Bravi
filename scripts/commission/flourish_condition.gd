class_name FlourishCondition
extends CommissionCondition
## 관중 앞에서(계획 R09e, 결정 5144~5146): 받아넘김 · 머리 스침 · 런지의 박수를 claps_needed번 받은 뒤 유효타로 끝낸다. 같은 재주는 per_kind번까지(기본 한 번 — 결정 5161).
## R09i(결정 5211~5214): recipe가 차면 그 판만의 재주(아홉 중)와 상한을 쓴다. 비면 위의 옛 셋 그대로.
## 셈의 중심은 walk 하나다 — 기록의 기존 키만 읽는다(새 이벤트 · 키 0, 로드맵 E1).

enum Clap { PARRY, HEAD, LUNGE, MEET, HABIT, FEINT, PART, SWEEP, COVER }

## recipe의 열쇠 이름(enum 차례와 같다).
const KEYS := ["parry", "head", "lunge", "meet", "habit", "feint", "part", "sweep", "cover"]
## 짧은 이름(박수 글 · 받은 박수 줄). 앞 셋은 옛 글 그대로. PART는 부위 이름으로 바꿔 쓴다.
const CLAP_NAMES := ["받아넘김", "머리 스침", "런지", "맞받아 찌름", "버릇 받아냄", "헛손질 뒤 받아넘김", "부위 스침", "휩쓸기 막음", "빈 줄 스침"]
## 조건 글 이름.
const LONG_NAMES := ["받아넘김", "큰 칼질 뒤 머리", "런지", "맞받아 찌름", "버릇 받아냄", "헛손질 뒤 받아넘김", "부위 스침", "휩쓸기 끝까지 막기", "송곳 빈 줄 스침"]

@export var claps_needed := 3
@export var per_kind := 1
@export var short_penalty := 25
## 열쇠 = 재주 이름, 값 = 박수 상한. 적힌 차례가 글의 차례다(5211).
@export var recipe: Dictionary[String, int] = {}
## "part" 재주의 부위(DuelTypes.Part). 없으면 -1.
@export var clap_part := -1
## 그 판에서 재주 이름을 덮어쓴다(조건 글 · 짧은 이름 둘 다).
@export var labels: Dictionary[String, String] = {}


## 채울 수 있는 박수의 최대(테스트의 상한 검사용).
func capacity() -> int:
	if recipe.is_empty():
		return 3 * per_kind
	var total := 0
	for key in recipe:
		total += int(recipe[key])
	return total


func describe() -> String:
	if not recipe.is_empty():
		return "관중 앞에서 — 박수 %d번 뒤 유효타. 박수는 %s. 모자라면 하나에 -%d." % [claps_needed, _recipe_text(), short_penalty]
	var each: String = "한 번만" if per_kind == 1 else "%d번까지" % per_kind
	return "관중 앞에서 — 박수 %d번 뒤 유효타. 박수는 받아넘김 · 큰 칼질 뒤 머리 · 런지, 같은 재주는 %s. 모자라면 하나에 -%d." % [claps_needed, each, short_penalty]


## 상한이 모두 1이면 "… 한 번씩", 아니면 "받아넘김 2번 · 칼 든 손 스침 1번".
func _recipe_text() -> String:
	var all_one := true
	var parts: Array[String] = []
	for key in recipe:
		var cap: int = int(recipe[key])
		all_one = all_one and cap == 1
		parts.append("%s %d번" % [_long_name(KEYS.find(key)), cap])
	if all_one:
		var names: Array[String] = []
		for key in recipe:
			names.append(_long_name(KEYS.find(key)))
		return " · ".join(names) + " 한 번씩"
	return " · ".join(parts)


## 조건 글 이름. labels가 먼저.
func _long_name(kind: int) -> String:
	if kind < 0 or kind >= KEYS.size():
		return ""
	if labels.has(KEYS[kind]):
		return labels[KEYS[kind]]
	if kind == Clap.PART:
		return _part_name()
	return LONG_NAMES[kind]


## 짧은 이름. labels가 먼저.
func clap_name(kind: int) -> String:
	if kind < 0 or kind >= KEYS.size():
		return ""
	if labels.has(KEYS[kind]):
		return labels[KEYS[kind]]
	return _base_name(kind)


## labels를 안 보는 기본 이름("안 치는 재주" 줄).
func _base_name(kind: int) -> String:
	if kind == Clap.PART:
		return _part_name()
	return CLAP_NAMES[kind]


func _part_name() -> String:
	if clap_part < 0 or clap_part >= DuelTypes.PART_NAMES.size():
		return CLAP_NAMES[Clap.PART]
	return "%s 스침" % DuelTypes.PART_NAMES[clap_part]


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
	var got: Array[String] = []
	if recipe.is_empty():
		var kinds: Array = w["kinds"]
		for i in kinds.size():
			if int(kinds[i]) > 0:
				got.append("%s %d" % [CLAP_NAMES[i], int(kinds[i])])
	else:
		var kinds_all: Array = w["kinds_all"]
		for key in recipe:
			var k: int = KEYS.find(key)
			if k >= 0 and int(kinds_all[k]) > 0:
				got.append("%s %d" % [clap_name(k), int(kinds_all[k])])
	if not got.is_empty():
		lines.append("받은 박수: %s" % " · ".join(got))
	var over: int = int(w["over"])
	if over > 0:
		lines.append("같은 재주 되풀이 %d번 — 박수 없음" % over)
	if int(w["off"]) > 0:
		var off_names: Array[String] = []
		var off_kinds: Array = w["off_kinds"]
		for k in off_kinds.size():
			if int(off_kinds[k]) > 0:
				off_names.append("%s %d" % [_base_name(k), int(off_kinds[k])])
		lines.append("이 관중이 안 치는 재주: %s" % " · ".join(off_names))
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
	if w["last_off"]:
		return "%s엔 박수 없음" % clap_name(kind)
	if not w["last_counted"]:
		return "같은 재주 — 박수 없음"
	if int(w["claps"]) > claps_needed:
		return "박수 — %s" % clap_name(kind)
	return "박수 — %s %d/%d" % [clap_name(kind), int(w["claps"]), claps_needed]


## 박수가 처음 찬 이벤트의 시각(통계 줄). 안 찼으면 -1.0.
func reach_time(record: DuelRecord) -> float:
	return float(walk(record)["reach_t"])


## 이 재주가 이 판의 박수인가 / 상한. recipe가 비면 옛 셋과 per_kind.
func _in_recipe(kind: int) -> bool:
	if recipe.is_empty():
		return kind < 3
	return recipe.has(KEYS[kind])


func _cap(kind: int) -> int:
	if recipe.is_empty():
		return per_kind
	return int(recipe.get(KEYS[kind], 0))


## 기록을 앞에서부터 걸어 셈 재료를 돌려준다. 끝난 뒤의 이벤트는 걷지 않는다.
## {claps, kinds: [받아넘김, 머리 스침, 런지](언제나 세 칸), kinds_all: enum 아홉 칸, over, off, off_kinds, finished, finish_part_hit, reach_t, last_kind, last_counted, last_off}
func walk(record: DuelRecord) -> Dictionary:
	var kinds_all: Array[int] = []
	var off_kinds: Array[int] = []
	for i in KEYS.size():
		kinds_all.append(0)
		off_kinds.append(0)
	var claps := 0
	var over := 0
	var off := 0
	var finished := false
	var finish_part_hit := -1
	var reach_t := -1.0
	var last_kind := -1
	var last_counted := false
	var last_off := false
	# 걸으며 드는 상태(결정 5213): 지금 반응이 버릇 · 이 패턴에 헛손질 · 휩쓸기 패턴의 타격 수와 막은 수 · 송곳 빈틈
	var in_habit := false
	var pat_feint := false
	var sweep_need := 0
	var sweep_blocked := 0
	var sweep_ok := false
	var cover_open := false
	for ev in record.events:
		if finished:
			break
		var type: StringName = ev.get("type", &"")
		var cands: Array[int] = []
		if type == DuelRecord.TELL_START:
			in_habit = bool(ev.get("is_habit", false))
			pat_feint = false
			cover_open = false
			sweep_need = 0
			sweep_blocked = 0
			sweep_ok = false
			var atk: Variant = ev.get("attack", null)
			# 손 기록은 attack: null을 싣는다(T490). 휩쓸기는 opponent_brain.is_sweep()와 같은 꼴
			if not in_habit and atk is AttackData and atk.sweep and not atk.chain.is_empty():
				sweep_need = atk.chain.size() + 1
				sweep_ok = true
			continue
		elif type == DuelRecord.STAGGER_START:
			in_habit = false
			pat_feint = false
			cover_open = false
			sweep_need = 0
			continue
		elif type == DuelRecord.FEINT:
			pat_feint = true
			continue
		elif type == DuelRecord.STRIKE:
			var result: int = int(ev.get("result", -1))
			var is_last: bool = float(ev.get("next_strike", -1.0)) < 0.0
			var cv: Variant = ev.get("cover", null)
			cover_open = cv != null and not cv.is_empty()
			if sweep_need > 0:
				if result == DuelTypes.StrikeResult.BLOCKED:
					sweep_blocked += 1
				else:
					sweep_ok = false
			var parried: bool = result == DuelTypes.StrikeResult.PARRIED
			if in_habit and is_last and not bool(ev.get("shove", false)) \
					and (result == DuelTypes.StrikeResult.BLOCKED or parried):
				cands.append(Clap.HABIT)
			if sweep_need > 0 and is_last and sweep_ok and sweep_blocked == sweep_need:
				cands.append(Clap.SWEEP)
			if parried and not bool(ev.get("bitten", false)) and pat_feint:
				cands.append(Clap.FEINT)
			if parried:
				cands.append(Clap.PARRY)
			if is_last:
				sweep_need = 0
		elif type == DuelRecord.ATTACK:
			var part: int = int(ev.get("part", -1))
			var result: int = int(ev.get("result", -1))
			last_kind = -1
			last_off = false
			if result == DuelTypes.AttackResult.HIT:
				if part >= 0 and part != DuelTypes.Part.HAT:
					finished = true
					finish_part_hit = part
				continue
			if result == DuelTypes.AttackResult.GRAZE:
				if bool(ev.get("lunge", false)):
					cands.append(Clap.LUNGE)
				# 맞받은 찌름의 머리 스침은 큰 공격 뒤가 아니라 박수가 아니다(v1.1)
				elif ev.get("meet", &"") == &"hit":
					cands.append(Clap.MEET)
				else:
					if part == DuelTypes.Part.HEAD:
						cands.append(Clap.HEAD)
					if clap_part >= 0 and part == clap_part:
						cands.append(Clap.PART)
					if cover_open:
						cands.append(Clap.COVER)
		# recipe가 비면 새 재주 여섯을 뺀다 — 옛 줄과 한 줄도 다르지 않게(결정 5213)
		if recipe.is_empty():
			var base: Array[int] = []
			for c in cands:
				if c < 3:
					base.append(c)
			cands = base
		if cands.is_empty():
			continue
		var kind := -1
		var first_in := -1
		for c in cands:
			if not _in_recipe(c):
				continue
			if first_in < 0:
				first_in = c
			if kinds_all[c] < _cap(c):
				kind = c
				break
		var counted := kind >= 0
		var is_off := first_in < 0
		if counted:
			kinds_all[kind] += 1
			claps += 1
			if claps == claps_needed:
				reach_t = float(ev.get("t", -1.0))
		elif is_off:
			off += 1
			off_kinds[cands[0]] += 1
		else:
			over += 1
		if type == DuelRecord.ATTACK:
			last_kind = kind if counted else (cands[0] if is_off else first_in)
			last_counted = counted
			last_off = is_off
	var kinds: Array[int] = [kinds_all[0], kinds_all[1], kinds_all[2]]
	return {"claps": claps, "kinds": kinds, "kinds_all": kinds_all, "over": over, "off": off, "off_kinds": off_kinds,
		"finished": finished, "finish_part_hit": finish_part_hit,
		"reach_t": reach_t, "last_kind": last_kind, "last_counted": last_counted, "last_off": last_off}


func _short(w: Dictionary) -> int:
	return maxi(claps_needed - int(w["claps"]), 0)
