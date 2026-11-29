extends RefCounted
## T188~T191: 2주차의 틀(계획 055, 결정 1301~1307) — DaySchedule.loop_from · index_for와 그 위에서 도는 하루 · 이야기 손님.
## 시험용 일정은 DaySchedule.new() · DayData.new()로 짓고 로드한 자원(일정 · 하루 · 의뢰 · 규칙)은 고치지 않는다.
## 줄의 같음은 파일 이름 배열로 견준다(for_flags가 거르면 새 객체다). 걷기는 손님을 모두 맡아 정산한다: 이야기의 표시는 못 만난 표시 하나만 쓴다.

const Session := preload("res://scripts/game_session.gd")

const COMMISSION_DIR := "res://data/commissions/"
const VARIANT_DIR := "res://data/commissions/variants/"
const DAY_DIR := "res://data/days/"
## 끝을 남기는 1주차 이야기를 모두 닫은 아침의 플래그.
const SIX_FLAGS := ["tomaso_helped", "sparred_master", "sided_hatter", "dunned_master", "washer_done", "baker_helped"]
## 시험용 하루 일곱의 되풀이 의뢰 넷(결정 1303): A first_blood · B throw_match · C throw_bet · D legs_only.
const PERMUTATIONS := ["ABCD", "BADC", "CDAB", "DCBA", "ACDB", "BDAC", "CABD"]

var _tree: SceneTree


func list(tree: SceneTree) -> Array:
	_tree = tree
	return [
		{"id": "T188", "name": "loop_from의 셈: 기본 1, 옛 식 대조, 날 열넷 · 8, 빈 칸, 범위 밖, 끝 날, 빈 일정, day_for == filled[index_for]", "fn": t188_loop_from},
		{"id": "T189", "name": "실제 일정은 그대로다: loop_from 1, 1~30일차가 옛 식, 날 일곱", "fn": t189_real_schedule},
		{"id": "T190", "name": "되돌이를 옮긴 일정 위의 하루: 7 → 8번째 하루, 저장 · 이음, 14일차 폐점의 내일, 값 하나로 되돌아감", "fn": t190_day_on_loop},
		{"id": "T191", "name": "되돌이를 옮긴 일정 위의 이야기 손님: 제때, 못 만난 이야기가 8일차 뒤에, 끝까지 감, 둘째 바퀴의 절대 날, 표시 없는 이야기", "fn": t191_tales_on_loop},
	]


func cleanup() -> void:
	_tree = null


# ================================================================ 도우미

func _ok(errs: Array[String]) -> String:
	return "OK" if errs.is_empty() else " / ".join(errs)


func _expect(errs: Array[String], cond: bool, msg: String) -> void:
	if not cond:
		errs.append(msg)


func _record(reason: int) -> DuelRecord:
	var rec := DuelRecord.new()
	rec.ended = true
	rec.end_reason = reason
	rec.elapsed = 40.0
	return rec


func _lost() -> DuelRecord:
	return _record(DuelTypes.EndReason.PLAYER_DEFEATED)


func _calm() -> DuelRecord:
	return _record(DuelTypes.EndReason.TIME_UP)


func _real_schedule() -> DaySchedule:
	return load(Session.SCHEDULE_PATH) as DaySchedule


func _economy() -> EconomyRules:
	return load(Session.ECONOMY_PATH) as EconomyRules


## 값 하나만 다른 규칙의 사본(로드한 규칙은 고치지 않는다).
func _economy_copy(returns_per_day: int) -> EconomyRules:
	var copy := _economy().duplicate() as EconomyRules
	copy.tale_returns_per_day = returns_per_day
	return copy


func _stem(commission: Commission) -> String:
	return commission.resource_path.get_file().get_basename() if commission != null else ""


func _stems(data: DayData) -> PackedStringArray:
	var out := PackedStringArray()
	if data == null:
		return out
	for commission in data.commissions:
		out.append(_stem(commission))
	return out


## 로드한 자원의 처음 모습(고치지 않았다는 지킴이 견준다).
func _snapshot(schedule: DaySchedule) -> Array:
	return [schedule.days.size(), schedule.loop_from, schedule.days[0].commissions.size()]


## 서로 다른 빈 DayData 객체 count개.
func _distinct_days(count: int) -> Array[DayData]:
	var out: Array[DayData] = []
	for i in count:
		out.append(DayData.new())
	return out


func _schedule_of(days: Array[DayData], loop_from: int) -> DaySchedule:
	var schedule := DaySchedule.new()
	schedule.days = days
	schedule.loop_from = loop_from
	return schedule


## 빈 칸을 뺀 목록.
func _filled(schedule: DaySchedule) -> Array[DayData]:
	var out: Array[DayData] = []
	for day in schedule.days:
		if day != null:
			out.append(day)
	return out


func _commission(letter: String) -> Commission:
	match letter:
		"A":
			return load(COMMISSION_DIR + "first_blood.tres") as Commission
		"B":
			return load(COMMISSION_DIR + "throw_match.tres") as Commission
		"C":
			return load(VARIANT_DIR + "throw_bet.tres") as Commission
	return load(VARIANT_DIR + "legs_only.tres") as Commission


## 결정 1303의 시험용 일정: 실제 하루 일곱 + 새로 지은 하루 일곱, 이야기는 실제 일정의 것, loop_from = 8.
func _test_schedule() -> DaySchedule:
	var real := _real_schedule()
	var days: Array[DayData] = []
	# 실제 일정이 2주차로 늘어도(059) 이 시험용 일정은 날 열넷이어야 한다: 1주차의 하루와 이야기만 싣는다.
	days.append_array(real.days.slice(0, 7))
	for perm: String in PERMUTATIONS:
		var items: Array[Commission] = []
		for letter in perm:
			items.append(_commission(letter))
		var day := DayData.new()
		day.commissions = items
		day.base_guests = 4
		days.append(day)
	var schedule := DaySchedule.new()
	schedule.days = days
	var tales: Array[TaleData] = []
	for tale in real.tales:
		if tale.from_day <= 7:
			tales.append(tale)
	schedule.tales = tales
	schedule.loop_from = 8
	return schedule


func _state(schedule: DaySchedule, rules: EconomyRules) -> DayState:
	return DayState.new(rules, load(Session.DAY_PATH) as DayData, load(Session.CATALOG_PATH) as UpgradeCatalog,
		schedule, load(Session.REPUTATION_PATH) as ReputationRules)


func _morning(day_number: int, flags_value: Array) -> Dictionary:
	return {"version": DayState.SAVE_VERSION, "day": day_number, "money": 999, "owned": [], "reputation": 20, "dice_seed": 7, "flags": flags_value}


func _opened(schedule: DaySchedule, rules: EconomyRules, day_number: int, flags_value: Array) -> DayState:
	var day := _state(schedule, rules)
	day.restore(_morning(day_number, flags_value))
	return day


## 손님을 차례로 모두 맡아 정산하고 폐점까지 민다. lose_first면 첫 판을 유효타로 진다.
func _run_day(day: DayState, lose_first := false) -> void:
	var fought := false
	var guard := 0
	while day.phase != DayState.Phase.CLOSING and guard < 60:
		guard += 1
		if day.phase == DayState.Phase.COUNTER:
			day.accept()
			day.finish_duel(_lost() if lose_first and not fought else _calm())
			fought = true
		elif day.phase == DayState.Phase.SETTLEMENT:
			day.proceed()
		else:
			break


## 폐점의 저장을 JSON에 지난 플래그.
func _saved_flags(day: DayState) -> Array:
	var saved := day.saved_state()
	var loaded: Variant = JSON.parse_string(JSON.stringify(saved))
	return (loaded as Dictionary).get("flags", []) if loaded is Dictionary else []


## 이야기 표시도 사건 표시도 아닌 플래그.
func _plain_flags(flags: PackedStringArray) -> PackedStringArray:
	var out := PackedStringArray()
	for flag in flags:
		if not flag.begins_with("tale_") and not flag.begins_with("event."):
			out.append(flag)
	return out


func _has_tale_mark(flags: PackedStringArray) -> bool:
	for flag in flags:
		if flag.begins_with("tale_"):
			return true
	return false


## 줄의 앞 duels자리에 든 이야기의 id.
func _front_tales(data: DayData, tales: Array, duels: int) -> PackedStringArray:
	var out := PackedStringArray()
	for i in mini(duels, data.commissions.size()):
		var tale := TaleLine.find(tales, data.commissions[i])
		if tale != null:
			out.append(String(tale.id))
	return out


## 지은 줄의 앞 duels자리에 들었는데 바탕의 앞 duels자리에는 없던 이야기 = 오늘 규칙이 끼운 것.
func _inserted(schedule: DaySchedule, built: DayData, day_number: int, morning: PackedStringArray, duels: int) -> PackedStringArray:
	var base := TaleLine.base_for(schedule.day_for(day_number).for_flags(morning), schedule.tales, morning, day_number)
	var in_base := _front_tales(base, schedule.tales, duels)
	var out := PackedStringArray()
	for id in _front_tales(built, schedule.tales, duels):
		if not in_base.has(id):
			out.append(id)
	return out


## 걷기: 1일차부터 days_total일차까지 날마다 저장(JSON)을 지나 다음 아침을 연다. lose_days의 날에는 첫 판을 진다.
## 돌려주는 것: rows(날마다 {day, morning, built, first_base, inserted, tags, after}) · flags(끝의 저장) · next_day.
func _walk(schedule: DaySchedule, rules: EconomyRules, days_total: int, lose_days: Array = [], start_flags: Array = [], start_day := 1) -> Dictionary:
	var duels := rules.duels_per_day
	var rows: Array[Dictionary] = []
	var flags_value: Array = start_flags
	for n in range(start_day, days_total + 1):
		var day := _opened(schedule, rules, n, flags_value)
		var morning := PackedStringArray(flags_value)
		var base := TaleLine.base_for(schedule.day_for(n).for_flags(morning), schedule.tales, morning, n)
		var tags: Array[int] = []
		var fought := false
		var guard := 0
		while day.phase != DayState.Phase.CLOSING and guard < 60:
			guard += 1
			if day.phase == DayState.Phase.COUNTER:
				tags.append(day.tale_tag())
				day.accept()
				day.finish_duel(_lost() if lose_days.has(n) and not fought else _calm())
				fought = true
			elif day.phase == DayState.Phase.SETTLEMENT:
				day.proceed()
			else:
				break
		flags_value = _saved_flags(day)
		rows.append({"day": n, "morning": morning, "built": _stems(day.data), "first_base": _stem(base.commissions[0]),
			"inserted": _inserted(schedule, day.data, n, morning, duels), "tags": tags, "after": PackedStringArray(flags_value)})
	return {"rows": rows, "flags": flags_value, "next_day": days_total + 1}


# ================================================================ T188

func t188_loop_from() -> String:
	var errs: Array[String] = []
	_expect(errs, DaySchedule.new().loop_from == 1, "[①] loop_from의 기본값이 1이 아님")
	_check_old_formula(errs)
	_check_fourteen(errs)
	_check_holes(errs)
	var cases := _all_cases()
	_check_out_of_range(errs)
	_check_last_day(errs)
	_check_empty(errs)
	_check_consistency(errs, cases)
	return _ok(errs)


## ② 옛 식 대조: loop_from = 1이면 모든 날에서 filled[posmod(n − 1, size)]와 같은 객체다.
func _check_old_formula(errs: Array[String]) -> void:
	for size in [7, 3, 1]:
		var schedule := _schedule_of(_distinct_days(size), 1)
		for n in range(-5, 31):
			var want := schedule.days[posmod(n - 1, size)]
			_expect(errs, schedule.day_for(n) == want, "[②] 날 %d · %d일차가 옛 식과 다른 하루" % [size, n])
			_expect(errs, schedule.index_for(n) == posmod(n - 1, size), "[②] 날 %d · %d일차의 index_for %d (기대 %d)" % [size, n, schedule.index_for(n), posmod(n - 1, size)])


## ③ 날 열넷 · loop_from = 8.
func _check_fourteen(errs: Array[String]) -> void:
	var schedule := _schedule_of(_distinct_days(14), 8)
	for n in range(1, 15):
		_expect(errs, schedule.day_for(n) == schedule.days[n - 1], "[③] %d일차가 제자리가 아님" % n)
	var want_order := {15: 8, 21: 14, 22: 8, 29: 8, 28: 14}
	for n: int in want_order:
		var order: int = want_order[n]
		_expect(errs, schedule.day_for(n) == schedule.days[order - 1], "[③] %d일차가 %d번째 하루가 아님 (index_for %d)" % [n, order, schedule.index_for(n)])


## ④ 빈 칸: loop_from는 days의 자리가 아니라 빈 칸을 뺀 자리다.
func _check_holes(errs: Array[String]) -> void:
	var d := _distinct_days(4)
	var days: Array[DayData] = [d[0], null, d[1], d[2], null, d[3]]
	var schedule := _schedule_of(days, 3)
	_expect(errs, _filled(schedule).size() == 4, "[④] 빈 칸을 뺀 하루가 %d (기대 4)" % _filled(schedule).size())
	_expect(errs, schedule.days[2] == d[1] and schedule.days[2] != d[2], "[④] 시험의 짜임: days의 셋째는 d2여야 함")
	_expect(errs, schedule.day_for(4) == d[3], "[④] 4일차가 d4가 아님")
	_expect(errs, schedule.day_for(5) == d[2], "[④] 5일차가 d3가 아님(loop_from가 days의 자리로 읽혔다면 d2다)")
	_expect(errs, schedule.day_for(6) == d[3], "[④] 6일차가 d4가 아님")
	_expect(errs, schedule.day_for(7) == d[2], "[④] 7일차가 d3가 아님")


## ⑤ 범위 밖의 loop_from는 1과 같다. ⑧에서도 쓰는 (일정 · 값) 목록을 만든다.
func _all_cases() -> Array[DaySchedule]:
	var out: Array[DaySchedule] = []
	for size in [7, 14]:
		var days := _distinct_days(size)
		for value in [1, 3, size, 0, -1, size + 1, 1000]:
			out.append(_schedule_of(days, value))
	out.append(_test_schedule())
	var d := _distinct_days(4)
	var holes: Array[DayData] = [d[0], null, d[1], d[2], null, d[3]]
	out.append(_schedule_of(holes, 3))
	return out


func _check_out_of_range(errs: Array[String]) -> void:
	for size in [7, 14]:
		var days := _distinct_days(size)
		var base := _schedule_of(days, 1)
		for value in [0, -1, size + 1, 1000]:
			var schedule := _schedule_of(days, value)
			for n in range(1, 31):
				_expect(errs, schedule.day_for(n) == base.day_for(n), "[⑤] 날 %d · loop_from %d · %d일차가 loop_from 1과 다름" % [size, value, n])


## ⑥ loop_from = size: size + 1일차부터 늘 끝 날.
func _check_last_day(errs: Array[String]) -> void:
	for size in [7, 14]:
		var schedule := _schedule_of(_distinct_days(size), size)
		for n in range(size + 1, size + 31):
			_expect(errs, schedule.day_for(n) == schedule.days[size - 1], "[⑥] 날 %d · %d일차가 끝 날이 아님" % [size, n])


## ⑦ 빈 일정 · 빈 칸뿐인 일정.
func _check_empty(errs: Array[String]) -> void:
	var holes: Array[DayData] = [null, null]
	for schedule in [_schedule_of(_distinct_days(0), 1), _schedule_of(holes, 1), _schedule_of(holes, 5)]:
		for n in [-3, 0, 1, 2, 9]:
			_expect(errs, schedule.day_for(n) == null, "[⑦] 쓸 날이 없는 일정의 %d일차가 null이 아님" % n)
			_expect(errs, schedule.index_for(n) == -1, "[⑦] 쓸 날이 없는 일정의 %d일차 index_for가 %d (기대 -1)" % [n, schedule.index_for(n)])


## ⑧ 모든 갈래에서 day_for(n) == filled[index_for(n)]이고 자리는 [0, size) 안이다.
func _check_consistency(errs: Array[String], cases: Array[DaySchedule]) -> void:
	for case_index in cases.size():
		var schedule := cases[case_index]
		var filled := _filled(schedule)
		for n in range(-5, 41):
			var index := schedule.index_for(n)
			_expect(errs, index >= 0 and index < filled.size(), "[⑧] 갈래 %d · %d일차의 자리 %d가 [0, %d) 밖" % [case_index, n, index, filled.size()])
			if index >= 0 and index < filled.size():
				_expect(errs, schedule.day_for(n) == filled[index], "[⑧] 갈래 %d · %d일차의 day_for가 filled[index_for]와 다름" % [case_index, n])


# ================================================================ T189

func t189_real_schedule() -> String:
	var errs: Array[String] = []
	var schedule := _real_schedule()
	_expect(errs, schedule.loop_from == 1, "[①] 실제 일정의 loop_from가 %d (기대 1 — 켜기는 059의 일)" % schedule.loop_from)  # 059가 뒤집는다
	var size := schedule.days.size()
	for n in range(1, 31):
		_expect(errs, schedule.day_for(n) == schedule.days[posmod(n - 1, size)], "[②] %d일차가 옛 식의 하루가 아님" % n)  # 059가 뒤집는다
	var count := 0
	var dir := DirAccess.open(DAY_DIR)
	if dir == null:
		errs.append("[③] data/days/를 열지 못함")
	else:
		for file in dir.get_files():
			if file.get_extension() == "tres":
				count += 1
		_expect(errs, count == 7 and size == 7, "[③] data/days/의 .tres %d · 일정의 날 %d (기대 둘 다 7)" % [count, size])  # 059가 뒤집는다
	return _ok(errs)


# ================================================================ T190

func t190_day_on_loop() -> String:
	var errs: Array[String] = []
	var before := _snapshot(_real_schedule())
	var schedule := _test_schedule()
	var rules := _economy_copy(0)
	_check_fourteen_distinct(errs, schedule)
	var eighth := _stems(schedule.days[7])
	_expect(errs, eighth != _stems(schedule.days[0]), "[시험의 짜임] 8번째 하루가 실제 day_01과 같다")
	_check_seven_to_eight(errs, schedule, rules, eighth)
	_check_restored_days(errs, schedule, rules)
	_check_after_loop(errs, schedule, rules)
	_check_tomorrow(errs, schedule, rules, eighth)
	_check_flags_survive(errs, schedule, rules)
	_check_back_to_one(errs, schedule, rules)
	_expect(errs, _snapshot(_real_schedule()) == before, "실제 일정이 바뀌었다 (처음 %s · 지금 %s)" % [str(before), str(_snapshot(_real_schedule()))])
	return _ok(errs)


## T190 머리: 열네 하루의 파일 이름 배열이 짝마다 서로 다르다(주기가 없어 13 → 8, 14 → 9로 접는 구현이 걸린다).
func _check_fourteen_distinct(errs: Array[String], schedule: DaySchedule) -> void:
	_expect(errs, schedule.days.size() == 14, "[머리] 시험용 일정의 날 %d (기대 14)" % schedule.days.size())
	for i in schedule.days.size():
		for j in range(i + 1, schedule.days.size()):
			_expect(errs, _stems(schedule.days[i]) != _stems(schedule.days[j]), "[머리] %d번째와 %d번째 하루의 줄이 같다 %s" % [i + 1, j + 1, str(_stems(schedule.days[i]))])


## ① 7일차 아침을 열어 폐점까지 민 뒤 내일과 next_day의 줄이 8번째 하루다.
func _check_seven_to_eight(errs: Array[String], schedule: DaySchedule, rules: EconomyRules, eighth: PackedStringArray) -> void:
	var day := _opened(schedule, rules, 7, [])
	_run_day(day)
	_expect(errs, day.phase == DayState.Phase.CLOSING, "[①] 7일차가 폐점에 닿지 않음")
	_expect(errs, _stems(day.tomorrow_data()) == eighth, "[①] 7일차 폐점의 내일 %s (기대 8번째 하루 %s)" % [str(_stems(day.tomorrow_data())), str(eighth)])
	_expect(errs, day.next_day() and day.day_number == 8, "[①] next_day 뒤 %d일차 (기대 8)" % day.day_number)
	_expect(errs, _stems(day.data) == eighth, "[①] 8일차의 줄 %s (기대 8번째 하루 %s)" % [str(_stems(day.data)), str(eighth)])
	_expect(errs, _stems(day.data) != _stems(schedule.days[0]), "[①] 8일차의 줄이 실제 day_01의 셋이다")


## ② 저장(JSON을 지난다) → restore: 9 · 13 · 14일차는 그 번째 하루.
func _check_restored_days(errs: Array[String], schedule: DaySchedule, rules: EconomyRules) -> void:
	for n in [9, 13, 14]:
		var saved: Variant = JSON.parse_string(JSON.stringify(_morning(n, [])))
		var day := _state(schedule, rules)
		_expect(errs, saved is Dictionary and day.restore(saved), "[②] %d일차의 저장을 읽지 못함" % n)
		_expect(errs, day.day_number == n and _stems(day.data) == _stems(schedule.days[n - 1]), "[②] %d일차 아침의 줄 %s (기대 %d번째 하루)" % [n, str(_stems(day.data)), n])


## ③ 15 · 22 · 29일차는 8번째 하루, 16일차는 9번째.
func _check_after_loop(errs: Array[String], schedule: DaySchedule, rules: EconomyRules) -> void:
	var want := {15: 8, 22: 8, 29: 8, 16: 9}
	for n: int in want:
		var order: int = want[n]
		var saved: Variant = JSON.parse_string(JSON.stringify(_morning(n, [])))
		var day := _state(schedule, rules)
		_expect(errs, saved is Dictionary and day.restore(saved), "[③] %d일차의 저장을 읽지 못함" % n)
		_expect(errs, _stems(day.data) == _stems(schedule.days[order - 1]), "[③] %d일차 아침의 줄 %s (기대 %d번째 하루)" % [n, str(_stems(day.data)), order])


## ④ 14일차 폐점의 내일은 8번째 하루이고 tomorrow_guests가 next_day 뒤의 commission_count와 같다.
func _check_tomorrow(errs: Array[String], schedule: DaySchedule, rules: EconomyRules, eighth: PackedStringArray) -> void:
	var day := _opened(schedule, rules, 14, [])
	_run_day(day)
	_expect(errs, day.phase == DayState.Phase.CLOSING, "[④] 14일차가 폐점에 닿지 않음")
	_expect(errs, _stems(day.tomorrow_data()) == eighth, "[④] 14일차 폐점의 내일 %s (기대 8번째 하루 %s)" % [str(_stems(day.tomorrow_data())), str(eighth)])
	var guests := day.tomorrow_guests()
	day.next_day()
	_expect(errs, day.day_number == 15 and day.commission_count() == guests, "[④] 15일차 손님 수 %d · 내일의 손님 수 %d" % [day.commission_count(), guests])


## ⑤ 플래그를 실은 13일차의 저장이 폐점 · JSON · 14일차 restore를 지나 그대로다.
func _check_flags_survive(errs: Array[String], schedule: DaySchedule, rules: EconomyRules) -> void:
	var flags_value := ["sided_hatter", "sparred_master"]
	var day := _opened(schedule, rules, 13, flags_value)
	_run_day(day)
	var carried := _saved_flags(day)
	_expect(errs, _plain_flags(PackedStringArray(carried)) == PackedStringArray(flags_value), "[⑤] 13일차 폐점의 저장 플래그 %s (기대 %s)" % [str(carried), str(flags_value)])
	var next := _opened(schedule, rules, 14, carried)
	_expect(errs, next.day_number == 14 and _plain_flags(next.flags) == PackedStringArray(flags_value), "[⑤] 14일차 아침의 플래그 %s (기대 %s)" % [str(next.flags), str(flags_value)])
	_expect(errs, _stems(next.data) == _stems(schedule.days[13]), "[⑤] 14일차 아침의 줄 %s" % str(_stems(next.data)))


## ⑥ 같은 DayState에 loop_from = 1인 사본 일정을 주면 끝(14일차) 뒤가 첫째 하루로 돌아간다. 8일차는 날 열넷의 제자리다.
func _check_back_to_one(errs: Array[String], schedule: DaySchedule, rules: EconomyRules) -> void:
	var copy := _schedule_of(schedule.days.duplicate(), 1)
	copy.tales = schedule.tales.duplicate()
	var day := _state(schedule, rules)
	day.schedule = copy
	day.restore(_morning(8, []))
	_expect(errs, _stems(day.data) == _stems(schedule.days[7]), "[⑥] loop_from 1의 8일차 줄 %s (기대 8번째 하루 %s)" % [str(_stems(day.data)), str(_stems(schedule.days[7]))])
	day.restore(_morning(15, []))
	_expect(errs, _stems(day.data) == _stems(schedule.days[0]), "[⑥] loop_from 1의 15일차 줄이 첫째 하루가 아님 %s" % str(_stems(day.data)))


# ================================================================ T191

func t191_tales_on_loop() -> String:
	var errs: Array[String] = []
	var before := _snapshot(_real_schedule())
	var schedule := _test_schedule()
	var rules := _economy()
	_expect(errs, rules.tale_returns_per_day > 0, "[시작] 규칙의 tale_returns_per_day가 0이라 이야기 줄을 재지 못함")
	_check_on_time(errs, schedule, rules)
	_check_missed_returns(errs, schedule, rules)
	_check_to_the_end(errs, schedule, rules)
	_check_second_lap(errs, schedule, rules)
	_check_unmarked(errs, schedule, rules)
	_expect(errs, _snapshot(_real_schedule()) == before, "실제 일정이 바뀌었다 (처음 %s · 지금 %s)" % [str(before), str(_snapshot(_real_schedule()))])
	return _ok(errs)


## ① 제때: 모든 손님을 맡는 걷기 1~21일차 — 1~7일차의 줄은 실제 일정으로 걸은 줄과 같고 8~21일차에는 끼운 이야기 · 꼬리표 · tale_ 표시가 없다.
func _check_on_time(errs: Array[String], schedule: DaySchedule, rules: EconomyRules) -> void:
	var walked := _walk(schedule, rules, 21)
	var real := _walk(_real_schedule(), rules, 7)
	var rows: Array = walked["rows"]
	_expect(errs, rows.size() == 21, "[①] 걸은 날 %d (기대 21)" % rows.size())
	for row: Dictionary in rows:
		var n := int(row["day"])
		if n <= 7:
			var real_row: Dictionary = (real["rows"] as Array)[n - 1]
			_expect(errs, row["built"] == real_row["built"], "[①] %d일차 줄 %s (기대 실제 일정의 %s)" % [n, str(row["built"]), str(real_row["built"])])
			continue
		_expect(errs, (row["inserted"] as PackedStringArray).is_empty(), "[①] %d일차에 끼운 이야기 %s" % [n, str(row["inserted"])])
		_expect(errs, not _has_tale_mark(row["morning"]) and not _has_tale_mark(row["after"]), "[①] %d일차의 플래그에 tale_ 표시 %s" % [n, str(row["after"])])
		for tag: int in row["tags"]:
			_expect(errs, tag == DayState.TaleTag.NONE, "[①] %d일차 꼬리표 %d (기대 없음)" % [n, tag])
	_expect(errs, rows.size() < 7 or _walk_first_slots_ok(rows), "[⑥] 첫째 자리가 바탕의 첫째와 다른 날이 있다")


## ⑥ 걷기 전체에서 첫째 자리가 바탕의 첫째와 같다(마감 있는 이야기가 없으므로 예외 0).
func _walk_first_slots_ok(rows: Array) -> bool:
	for row: Dictionary in rows:
		if (row["built"] as PackedStringArray)[0] != String(row["first_base"]):
			return false
	return true


## ② 1주차에 못 만난 이야기가 8일차 뒤에 선다: 7일차에 첫 판을 져 귀족을 못 만난 걷기.
func _check_missed_returns(errs: Array[String], schedule: DaySchedule, rules: EconomyRules) -> void:
	var walked := _walk(schedule, rules, 7, [7])
	var flags := PackedStringArray(walked["flags"])
	_expect(errs, flags.has("tale_missed.noble_baker"), "[②] 7일차 폐점에 tale_missed.noble_baker가 없다 %s" % str(flags))
	var day := _opened(schedule, rules, 8, flags)
	_expect(errs, _stems(day.data).size() > 1 and _stems(day.data)[1] == "noble_baker", "[②] 8일차의 줄 %s (기대 둘째가 noble_baker)" % str(_stems(day.data)))
	_expect(errs, _stems(day.data).size() == 0 or _stems(day.data)[0] == _stems(schedule.days[7])[0], "[②] 8일차의 첫째가 8번째 하루의 첫째가 아님")
	_expect(errs, day.phase == DayState.Phase.COUNTER, "[②] 8일차 아침이 카운터가 아님")
	day.accept()
	day.finish_duel(_calm())
	day.proceed()
	_expect(errs, _stem(day.current_commission()) == "noble_baker", "[②] 둘째 손님이 noble_baker가 아님 (%s)" % _stem(day.current_commission()))
	_expect(errs, day.tale_tag() == DayState.TaleTag.RETURNED, "[②] 둘째 손님의 꼬리표 %d (기대 RETURNED)" % day.tale_tag())
	day.accept()
	day.finish_duel(_calm())
	_expect(errs, not day.flags.has("tale_missed.noble_baker"), "[②] 맡아 정산했는데 tale_missed.noble_baker가 남음 %s" % str(day.flags))
	# ③ 번호는 비워 둔다(R03e로 돌려보냄의 규칙이 없어졌다).


## ④ 끝까지 간다: 날마다 첫 판을 유효타로 지는 걷기를 35일차까지 — 걸은 끝에 설 수 있는 아직 안 한 이야기가 0이다.
func _check_to_the_end(errs: Array[String], schedule: DaySchedule, rules: EconomyRules) -> void:
	var lose_days: Array = range(1, 36)
	var walked := _walk(schedule, rules, 35, lose_days)
	var flags := PackedStringArray(walked["flags"])
	var remaining := PackedStringArray()
	for tale in schedule.tales:
		if TaleLine.is_unfinished(tale, flags, int(walked["next_day"])):
			remaining.append(String(tale.id))
	if not remaining.is_empty():
		var rows: Array = walked["rows"]
		var last: Dictionary = rows[rows.size() - 1]
		errs.append("[④] 35일차까지 걸어도 아직 안 한 이야기 %s (그날의 줄 %s · 끝의 플래그 %s)" % [str(remaining), str(last["built"]), str(flags)])


## ⑤ 둘째 바퀴에서도 절대 날: 여섯 플래그 + tale_missed.close_baker의 15일차 · 22일차 아침.
func _check_second_lap(errs: Array[String], schedule: DaySchedule, rules: EconomyRules) -> void:
	var flags_value: Array = SIX_FLAGS + ["tale_missed.close_baker"]
	var duels := rules.duels_per_day
	var day := _opened(schedule, rules, 15, flags_value)
	var inserted := _inserted(schedule, day.data, 15, PackedStringArray(flags_value), duels)
	_expect(errs, inserted == PackedStringArray(["close_baker"]), "[⑤] 15일차에 끼운 이야기 %s (기대 close_baker 하나)" % str(inserted))
	_expect(errs, _stems(day.data).size() > 1 and _stems(day.data)[1] == "close_baker", "[⑤] 15일차의 줄 %s (기대 둘째가 close_baker)" % str(_stems(day.data)))
	_expect(errs, _stems(day.data).slice(0, 1) == _stems(schedule.days[7]).slice(0, 1), "[⑤] 15일차의 첫째가 8번째 하루의 첫째가 아님")
	day.accept()
	day.finish_duel(_calm())
	day.proceed()
	_expect(errs, day.tale_tag() == DayState.TaleTag.RETURNED, "[⑤] 15일차 둘째 손님의 꼬리표 %d (기대 RETURNED)" % day.tale_tag())
	day.accept()
	day.finish_duel(_calm())
	_expect(errs, not day.flags.has("tale_missed.close_baker"), "[⑤] 맡아 정산했는데 tale_missed.close_baker가 남음 %s" % str(day.flags))
	day.proceed()
	_run_day(day)
	var carried := _saved_flags(day)
	var next := _opened(schedule, rules, 16, carried)
	var next_inserted := _inserted(schedule, next.data, 16, PackedStringArray(carried), duels)
	_expect(errs, next_inserted.is_empty(), "[⑤] 16일차 아침에 끼운 이야기 %s (기대 0)" % str(next_inserted))
	var again := _opened(schedule, rules, 22, flags_value)
	var again_inserted := _inserted(schedule, again.data, 22, PackedStringArray(flags_value), duels)
	_expect(errs, again_inserted == PackedStringArray(["close_baker"]) and _stems(again.data).size() > 1 and _stems(again.data)[1] == "close_baker", "[⑤] 22일차의 줄 %s · 끼운 이야기 %s (기대 둘째가 close_baker)" % [str(_stems(again.data)), str(again_inserted)])


## ⑦ 표시 없는 끝 없는 이야기는 규칙이 세우지 않는다(지금 꼴을 박는다). 표시를 더하면 선다는 대조.
func _check_unmarked(errs: Array[String], schedule: DaySchedule, rules: EconomyRules) -> void:
	var duels := rules.duels_per_day
	var four := ["close_baker", "court_beehive", "rival_milliner", "noble_baker"]
	for n in range(8, 15):  # 059가 뒤집는다 — 059가 옛 저장의 구멍을 고르는 길에 따라
		var day := _opened(schedule, rules, n, SIX_FLAGS)
		var inserted := _inserted(schedule, day.data, n, PackedStringArray(SIX_FLAGS), duels)
		_expect(errs, inserted.is_empty(), "[⑦] %d일차에 표시 없이 끼운 이야기 %s" % [n, str(inserted)])
		for stem in _stems(day.data):
			_expect(errs, not four.has(stem), "[⑦] %d일차의 줄에 표시 없는 이야기의 의뢰 %s가 있다" % [n, stem])
	var marked := _opened(schedule, rules, 8, SIX_FLAGS + ["tale_missed.noble_baker"])
	_expect(errs, _stems(marked.data).size() > 1 and _stems(marked.data)[1] == "noble_baker", "[⑦] 표시를 더한 8일차의 줄 %s (기대 둘째가 noble_baker)" % str(_stems(marked.data)))
