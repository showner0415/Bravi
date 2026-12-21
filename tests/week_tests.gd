extends RefCounted
## T157~T160: 1주차 일정(계획 049, 결정 782~798). 이레의 목록, 이레 걷기, 빨래터의 판, 도움말의 안내. T229~T230은 도움말 쪽(계획 063).
## 판은 씬 없이 코어와 봇만 건다. States.put을 쓰지 않고, 화면은 붙인 뒤 advance·tick 없이 글만 읽는다(계획 043 T1).
## 하루의 목록은 객체가 아니라 파일 이름 배열로 견준다: DayData.for_flags가 거르면 새 객체다(계획 049 T1).
## 값(받아냄 수·자세 칸)은 .tres에서 읽는다: 결정 792의 사다리가 값을 옮겨도 이 파일은 그대로다.

const Bot := preload("res://tests/duel_bots.gd")
const DT := preload("res://scripts/duel/duel_types.gd")
const Session := preload("res://scripts/game_session.gd")
const Counter := preload("res://scripts/commission/counter.gd")
const Ui := preload("res://scripts/day_ui.gd")
const Title := preload("res://scripts/title.gd")
const HelpBook := preload("res://scripts/ui/help_book.gd")
const Controls := preload("res://scripts/controls.gd")

const VARIANT_DIR := "res://data/commissions/variants/"
const WASHER_PATH := VARIANT_DIR + "washer_ledger.tres"
const POOR_PATH := VARIANT_DIR + "first_blood_poor.tres"
const OPPONENT_DIR := "res://data/opponents/"
const LORENZO_PATH := OPPONENT_DIR + "opponent_03.tres"
const RULES_PATH := "res://data/duel_rules.tres"
const WEAPON_PATH := "res://data/weapons/rapier.tres"
const REPUTATION_PATH := "res://data/reputation_rules.tres"
const DAY_DIR := "res://data/days/"
const DELTA := 1.0 / 60.0
const HARD_STOP := 400.0
const TIP_FLOOR := 70
## 6일차의 평판 배율(%): 3일차부터 200이다.
const SCALE_DAY := 200
## 막는 봇과 물러서는 봇의 받아냄을 견주는 때(초). 이때까지의 STRIKE만 센다.
const HORIZON := 20.0

## 결정 788의 하루 일곱(파일 이름, 확장자 없이). day_01 · day_02는 048 뒤 그대로다.
const WEEK := [
	["first_blood", "feather_cut", "throw_match"],
	["first_blood_poor", "legs_only", "throw_bet", "feather_cut", "feather_cut_again", "first_blood", "first_blood_again", "throw_match", "first_blood_usurer"],
	["first_blood_usurer", "close_baker", "throw_match", "feather_cut", "feather_cut_again", "first_blood_poor", "throw_bet", "first_blood", "first_blood_again", "legs_only"],
	["spar", "ines_fair", "feather_cut", "feather_cut_again", "first_blood", "first_blood_again", "throw_bet", "first_blood_usurer", "throw_match", "first_blood_poor", "legs_only"],
	["court_beehive", "ines_fair", "first_blood_poor", "rival_milliner", "throw_match", "first_blood", "first_blood_again", "throw_bet", "legs_only", "first_blood_usurer"],
	["pair_hatter", "dun_master", "washer_ledger", "ines_fair", "throw_match", "first_blood", "first_blood_again", "throw_bet", "feather_cut", "feather_cut_again", "legs_only"],
	["after_hatter", "after_baker", "first_blood", "first_blood_again", "noble_baker", "ines_fair", "ines_topple", "ines_topple_proud", "first_blood_poor", "feather_cut", "feather_cut_again", "throw_bet", "first_blood_usurer", "throw_match"],
]
## 한 의뢰가 서는 날(결정 788). 그 밖의 날에는 없다.
const HOME_DAY := {
	"close_baker": 3, "spar": 4, "court_beehive": 5, "rival_milliner": 5, "pair_hatter": 6, "dun_master": 6,
	"washer_ledger": 6, "after_hatter": 7, "after_baker": 7, "noble_baker": 7,
}
const ENDED_FLAGS := ["baker_helped", "hatter_rematch", "dunned_master", "washer_done"]

var _tree: SceneTree


func list(tree: SceneTree) -> Array:
	_tree = tree
	return [
		{"id": "T157", "name": "이레의 목록: 일곱 날의 차례, 플래그 갈래마다 한날에 같은 의뢰인이 둘 없고 손님 셋 이상, 귀족 · 넬라가 셋째 안, 한 의뢰가 서는 날, 그날의 단, 스침도 보는 판 2 · 5일차뿐", "fn": t157_week_lists},
		{"id": "T158", "name": "이레 걷기: 1~8일차의 첫 손님과 목록, 플래그 셋이 목록을 바꾸고 저장 · 이어 하기를 지남, 8일차가 day_08, 토마소를 안 맡으면 넬라가 없음", "fn": t158_week_walk},
		{"id": "T159", "name": "빨래터의 판: 데이터의 칸, 뛰어들기를 막아 받는 봇이 로렌초 1단을 받아 낸 뒤 100점, 곧장 받아치면 100점 아님, 물러서면 받아냄이 적음, 정산 세 구간, 카운터", "fn": t159_washer},
		{"id": "T160", "name": "도움말의 안내: 연습 · 둘이 함께 · 여드레째 안내가 제 쪽(상대 읽기 · 의뢰 · 하루와 가게)에 있다", "fn": t160_help_guide},
		{"id": "T229", "name": "도움말 쪽의 내용: 쪽 여섯, 길 없는 줄 0, 데이터 줄이 한 번씩 제 쪽에, 손 줄에 값 없음, F1 없음, 키가 따라감, 밀착 두 줄", "fn": t229_help_pages},
		{"id": "T230", "name": "도움말 화면의 입력: 탭 여섯 · 첫 쪽 · 첫 초점 · 탭 전환 · Esc와 닫기로 닫고 Help에 초점, 저장 유무 둘", "fn": t230_help_screen},
	]


func cleanup() -> void:
	_tree = null


# ================================================================ 도우미

func _ok(errs: Array[String]) -> String:
	return "OK" if errs.is_empty() else ", ".join(errs)


func _expect(errs: Array[String], cond: bool, msg: String) -> void:
	if not cond:
		errs.append(msg)


func _economy() -> EconomyRules:
	return load(Session.ECONOMY_PATH) as EconomyRules


func _reputation() -> ReputationRules:
	return load(REPUTATION_PATH) as ReputationRules


func _commission(path: String) -> Commission:
	return load(path) as Commission


func _stem(commission: Commission) -> String:
	return commission.resource_path.get_file().get_basename()


func _stems(list_value: Array) -> PackedStringArray:
	var out := PackedStringArray()
	for item in list_value:
		out.append(_stem(item as Commission))
	return out


func _opponent(number: int) -> OpponentData:
	return load(OPPONENT_DIR + "opponent_0%d.tres" % number) as OpponentData


## 플래그의 갈래: 맡은 편 · 토마소 · 대련의 조합과 그 위에 끝난 플래그를 더한 것. 두 편이 함께 서는 갈래는 없다(pair_hatter가 둘을 막는다).
func _flag_sets() -> Array:
	var base: Array = [[], ["tomaso_helped"], ["sparred_master"], ["sided_hatter"], ["sided_baker"],
		["tomaso_helped", "sparred_master", "sided_hatter"], ["tomaso_helped", "sparred_master", "sided_baker"]]
	var all: Array = []
	for flags: Array in base:
		all.append(flags)
		all.append(flags + ENDED_FLAGS)
	for flag: String in ENDED_FLAGS:
		all.append(base[5] + [flag])
		all.append(base[6] + [flag])
	return all


# ================================================================ T157 이레의 목록

func t157_week_lists() -> String:
	var errs: Array[String] = []
	var schedule := load(Session.SCHEDULE_PATH) as DaySchedule
	_check_list_order(errs, schedule)
	_check_flag_branches(errs, schedule)
	_check_home_days(errs, schedule)
	_check_tiers(errs)
	_check_graze_days(errs, schedule)
	return _ok(errs)


## ① 일정의 앞 일곱이 day_01~day_07 차례이고 목록이 결정 788의 파일 이름 차례다. 8일차는 day_08이다(계획 059).
func _check_list_order(errs: Array[String], schedule: DaySchedule) -> void:
	_expect(errs, schedule.days.size() == 518, "[①] 일정에 날이 %d (기대 518)" % schedule.days.size())
	if schedule.days.size() < 7:
		return
	for i in 7:
		var day: DayData = schedule.days[i]
		_expect(errs, day.resource_path == DAY_DIR + "day_0%d.tres" % (i + 1), "[①] %d번째 날이 day_0%d.tres가 아님(%s)" % [i + 1, i + 1, day.resource_path])
		var got := _stems(day.commissions)
		var want := PackedStringArray(WEEK[i])
		_expect(errs, got == want, "[①] day_0%d의 목록 %s (기대 %s)" % [i + 1, str(got), str(want)])
	_expect(errs, schedule.day_for(7) == schedule.days[6], "[①] 7일차가 day_07이 아님")
	_expect(errs, schedule.day_for(8) == schedule.days[7], "[①] 8일차가 day_08이 아님")
	_expect(errs, schedule.day_for(14) == schedule.days[13], "[①] 14일차가 day_14가 아님")
	_expect(errs, schedule.day_for(15) == schedule.days[14], "[①] 15일차가 15번째 하루가 아님")
	_expect(errs, schedule.day_for(22) == schedule.days[21], "[①] 22일차가 22번째 하루가 아님")


## ② 플래그의 갈래마다 일곱 날 모두 같은 의뢰인이 둘 없고 별 1~5 모두 손님 셋 이상. ③ 귀족과 넬라가 거른 목록의 셋째 안.
func _check_flag_branches(errs: Array[String], schedule: DaySchedule) -> void:
	var rules := _reputation()
	var economy := _economy()
	for flag_value: Array in _flag_sets():
		var flags := PackedStringArray(flag_value)
		for n in range(1, 8):
			var filtered := schedule.day_for(n).for_flags(flags)
			var names := {}
			for c in filtered.commissions:
				_expect(errs, not names.has(c.client_name), "[②] day_0%d · 플래그 %s에 %s가 둘" % [n, str(flags), c.client_name])
				names[c.client_name] = true
			for star in range(1, rules.max_stars() + 1):
				var count := ReputationRules.guest_count(filtered.commissions.size(), filtered.base_guests, rules.guest_change(star), economy.duels_per_day)
				_expect(errs, count >= 3, "[②] day_0%d · 플래그 %s · 별 %d의 손님 %d (기대 3 이상)" % [n, str(flags), star, count])
		var seventh := _stems(schedule.day_for(7).for_flags(flags).commissions)
		_expect(errs, seventh.find("noble_baker") >= 0 and seventh.find("noble_baker") < 3, "[③] 플래그 %s의 7일차 목록 %s에서 귀족이 셋째 안이 아님" % [str(flags), str(seventh)])
		if flags.has("tomaso_helped") and not flags.has("washer_done"):
			var sixth := _stems(schedule.day_for(6).for_flags(flags).commissions)
			_expect(errs, sixth.find("washer_ledger") >= 0 and sixth.find("washer_ledger") < 3, "[③] 플래그 %s의 6일차 목록 %s에서 넬라가 셋째 안이 아님" % [str(flags), str(sixth)])


## ④ 한 의뢰가 서는 날과 토마소의 날(6일차에 없다).
func _check_home_days(errs: Array[String], schedule: DaySchedule) -> void:
	for n in range(1, 8):
		var stems := _stems(schedule.day_for(n).commissions)
		for stem: String in HOME_DAY:
			_expect(errs, (stems.find(stem) >= 0) == (int(HOME_DAY[stem]) == n), "[④] %s가 day_0%d에 %s (기대 %d일차에만)" % [stem, n, "있다" if stems.find(stem) >= 0 else "없다", int(HOME_DAY[stem])])
		_expect(errs, (stems.find("first_blood_poor") >= 0) == (n != 6 and n != 1), "[④] first_blood_poor가 day_0%d에 %s (기대 2 · 3 · 4 · 5 · 7일차에만)" % [n, "있다" if stems.find("first_blood_poor") >= 0 else "없다"])


## ⑤ 그날의 단(style_label). 1단은 이름만, 2단부터 숫자가 붙는다.
func _check_tiers(errs: Array[String]) -> void:
	var rows: Array = [
		[3, 2, "브루노 · 휩쓸기"], [3, 3, "로렌초 · 뛰어드는 찌르기"],
		[4, 5, "아고스티노 · 엇박 찌르기"], [4, 1, "바르톨로 · 이어 베기 2단"],
		[5, 4, "세라피나 · 층층 찌르기"], [5, 6, "베아트리체 · 속임 베기"],
		[6, 7, "굴리엘모 · 치고 빠지기"], [6, 3, "로렌초 · 뛰어드는 찌르기"], [6, 5, "아고스티노 · 엇박 찌르기 2단"],
		[7, 3, "로렌초 · 뛰어드는 찌르기 2단"], [7, 6, "베아트리체 · 속임 베기 2단"], [7, 7, "굴리엘모 · 치고 빠지기"], [7, 1, "바르톨로 · 이어 베기 5단"],
		[8, 1, "바르톨로 · 이어 베기 5단"],
	]
	for row: Array in rows:
		var label := _opponent(int(row[1])).style_label(int(row[0]))
		_expect(errs, label == String(row[2]), "[⑤ %d일차] '%s' (기대 '%s')" % [int(row[0]), label, String(row[2])])


## ⑥ 기준 다섯 안에 스침도 보는 의뢰가 서는 날은 2일차와 5일차뿐(플래그 없음). ⑦ 한날의 기준 다섯에 새 상대 다섯을 거는 의뢰가 상대마다 하나까지(모든 갈래).
func _check_graze_days(errs: Array[String], schedule: DaySchedule) -> void:
	var days_with: Array[int] = []
	for n in range(1, 8):
		# 빈 플래그로 거른 목록 — 기억 판은 요구 플래그가 있어 빠진다(R13g 5451).
		for c in _base_five(schedule.day_for(n).for_flags(PackedStringArray())):
			for condition in c.conditions:
				if condition is TargetPartCondition and (condition as TargetPartCondition).graze_penalty > 0 and not days_with.has(n):
					days_with.append(n)
	_expect(errs, str(days_with) == "[2, 5]", "[⑥] 기준 다섯 안에 스침도 보는 의뢰가 서는 날 %s (기대 [2, 5])" % str(days_with))
	var named := [3, 4, 5, 6, 7]
	for flag_value: Array in _flag_sets():
		var flags := PackedStringArray(flag_value)
		for n in range(1, 8):
			var counts := {}
			for c in _base_five(schedule.day_for(n).for_flags(flags)):
				if c.opponent == null:
					continue
				var path := c.opponent.resource_path
				for number: int in named:
					if path == OPPONENT_DIR + "opponent_0%d.tres" % number:
						counts[number] = int(counts.get(number, 0)) + 1
			for number: int in counts:
				_expect(errs, int(counts[number]) <= 1, "[⑦] day_0%d · 플래그 %s의 기준 다섯에 opponent_0%d를 거는 의뢰가 %d" % [n, str(flags), number, int(counts[number])])


## 하루의 기준 다섯(기준 손님 수가 0이면 목록 전부).
func _base_five(day: DayData) -> Array[Commission]:
	var out: Array[Commission] = []
	var limit := day.base_guests if day.base_guests > 0 else day.commissions.size()
	for i in mini(limit, day.commissions.size()):
		out.append(day.commissions[i])
	return out


# ================================================================ T158 이레 걷기

func _saved_morning(day_number: int, flags_value: Array) -> Dictionary:
	return {"version": DayState.SAVE_VERSION, "day": day_number, "money": 999, "owned": [], "reputation": 20, "dice_seed": 7, "flags": flags_value}


func _real_day() -> DayState:
	return DayState.new(_economy(), load(Session.DAY_PATH) as DayData, load(Session.CATALOG_PATH) as UpgradeCatalog,
		load(Session.SCHEDULE_PATH) as DaySchedule, _reputation())


func _end_record(reason: int) -> DuelRecord:
	var rec := DuelRecord.new()
	rec.ended = true
	rec.end_reason = reason
	rec.elapsed = 90.0
	return rec


## 1일차 아침에서 8일차 아침까지: 날마다 현재 손님을 맡아 0점 기록(시간 초과)으로 정산하고, 결투 셋을 채우거나 손님이 다 하면 폐점,
## 저장(JSON을 지난다) 뒤 다음 날 아침을 이어 연다. skip_poor면 현재 손님이 first_blood_poor일 때 돌려보낸다.
func _walk(skip_poor: bool) -> Array:
	var schedule := load(Session.SCHEDULE_PATH) as DaySchedule
	var rows: Array = []
	var flags_value: Array = []
	for n in range(1, 9):
		var day := _real_day()
		var readable := day.restore(_saved_morning(n, flags_value))
		var morning := PackedStringArray(flags_value)
		var current := day.current_commission()
		var taken := PackedStringArray()
		var after := PackedStringArray()
		if n < 8 and readable:
			var guard := 0
			while day.phase != DayState.Phase.CLOSING and guard < 60:
				if day.phase == DayState.Phase.COUNTER:
					var now := day.current_commission()
					if skip_poor and now != null and _stem(now) == "first_blood_poor":
						day.decline()
					else:
						taken.append(_stem(now))
						day.accept()
				elif day.phase == DayState.Phase.DUEL:
					day.finish_duel(_end_record(DT.EndReason.TIME_UP))
				elif day.phase == DayState.Phase.SETTLEMENT:
					day.proceed()
				else:
					break
				guard += 1
			var loaded: Variant = JSON.parse_string(JSON.stringify(day.saved_state()))
			flags_value = (loaded as Dictionary).get("flags", []) if loaded is Dictionary else []
			after = PackedStringArray(flags_value)
		rows.append({"day": n, "readable": readable, "morning": morning, "after": after, "taken": taken,
			"first": _stem(current) if current != null else "",
			"list": _stems(day.data.commissions) if day.data != null else PackedStringArray(),
			"want": _stems(schedule.day_for(n).for_flags(morning).commissions)})
	return rows


func t158_week_walk() -> String:
	var errs: Array[String] = []
	var schedule := load(Session.SCHEDULE_PATH) as DaySchedule
	# ①②③④ 모든 손님을 맡는 걷기.
	var rows := _walk(false)
	for row: Dictionary in rows:
		var n := int(row["day"])
		_expect(errs, bool(row["readable"]), "[①] %d일차 아침의 저장을 읽지 못함" % n)
		_expect(errs, String(row["first"]) != "", "[①] %d일차에 첫 손님이 없다" % n)
		_expect(errs, row["list"] == row["want"], "[①] %d일차의 목록 %s (기대 일정을 플래그로 거른 %s)" % [n, str(row["list"]), str(row["want"])])
	if rows.size() < 8:
		return _ok(errs)
	_expect(errs, String(rows[1]["first"]) == "first_blood_poor", "[②] 2일차 첫 손님 '%s' (기대 first_blood_poor)" % rows[1]["first"])
	_expect(errs, (rows[2]["morning"] as PackedStringArray).has("tomaso_helped"), "[②] 3일차 아침에 tomaso_helped가 없다 %s" % str(rows[2]["morning"]))
	_expect(errs, String(rows[3]["first"]) == "spar" and (rows[4]["morning"] as PackedStringArray).has("sparred_master"), "[②] 4일차 첫 손님 '%s' · 5일차 아침 %s (기대 spar · sparred_master)" % [rows[3]["first"], str(rows[4]["morning"])])
	_expect(errs, rows[5]["taken"] == PackedStringArray(["pair_hatter", "dun_master", "washer_ledger"]), "[②] 6일차의 앞 셋 %s (기대 pair_hatter · dun_master · washer_ledger)" % str(rows[5]["taken"]))
	for flag: String in ["sided_hatter", "dunned_master", "washer_done"]:
		_expect(errs, (rows[5]["after"] as PackedStringArray).has(flag), "[②] 6일차를 마친 뒤 %s가 없다 %s" % [flag, str(rows[5]["after"])])
	# R13g — 1일차에 맡은 first_blood는 다시 안 선다.
	_expect(errs, rows[6]["taken"] == PackedStringArray(["after_hatter", "noble_baker", "first_blood_poor"]), "[③] 7일차의 앞 셋 %s (기대 after_hatter · noble_baker · first_blood_poor)" % str(rows[6]["taken"]))
	_expect(errs, rows[7]["list"] == _stems(schedule.days[7].for_flags(rows[7]["morning"]).commissions), "[④] 8일차의 목록 %s (기대 day_08을 그 아침의 플래그로 거른 것)" % str(rows[7]["list"]))
	_expect(errs, String(rows[7]["first"]) == "spice_armband", "[④] 8일차 첫 손님 '%s' (기대 spice_armband)" % rows[7]["first"])
	# ⑤ 토마소를 맡지 않는 걷기.
	var skipped := _walk(true)
	for row: Dictionary in skipped:
		var n := int(row["day"])
		_expect(errs, not (row["morning"] as PackedStringArray).has("tomaso_helped") and not (row["after"] as PackedStringArray).has("tomaso_helped"), "[⑤] %d일차에 tomaso_helped가 있다" % n)
		_expect(errs, (row["list"] as PackedStringArray).find("washer_ledger") < 0, "[⑤] %d일차의 목록에 washer_ledger가 있다" % n)
		_expect(errs, not (row["taken"] as PackedStringArray).has("first_blood_poor"), "[⑤] %d일차에 토마소를 맡았다(돌려보내야 한다)" % n)
	if skipped.size() >= 6:
		# R13g — 1일차에 맡은 throw_match는 다시 안 선다.
		_expect(errs, skipped[5]["taken"] == PackedStringArray(["pair_hatter", "dun_master", "throw_bet"]), "[⑤] 토마소를 안 맡은 6일차의 앞 셋 %s (기대 pair_hatter · dun_master · throw_bet)" % str(skipped[5]["taken"]))
	return _ok(errs)


# ================================================================ T159 빨래터의 판

## 의뢰의 조건 · 모자 · 상대(빈틈 1.0 + 의뢰의 자세 칸)로 판 하나를 끝까지 돌린다. ctx["core"]에 코어를 실어 봇의 함수가 기록을 읽게 한다.
func _duel(commission: Commission, opponent: OpponentData, cfg: Dictionary, seed_value: int, ctx: Dictionary) -> Dictionary:
	var fitted := commission.fit_opponent(opponent.with_opening(1.0))
	var rng := RandomNumberGenerator.new()
	rng.seed = seed_value
	var core := DuelCore.new()
	core.setup(load(RULES_PATH), load(WEAPON_PATH), fitted, rng, commission.conditions, commission.opponent_wears_hat)
	ctx["core"] = core
	var bot := Bot.new(core, cfg)
	while not core.ended and core.time < HARD_STOP:
		core.tick(DELTA)
		bot.update()
	var early := (commission.conditions[0] as HoldCondition).early_touches(core.record)
	return {"reason": core.record.end_reason, "score": commission.evaluate(core.record), "time": core.time, "early": early, "record": core.record}


## 막고(쥐고), 빈틈에 가운데 중단으로 받아치고, 무너지면 가운데 중단으로 끝내는 봇. cond가 있으면(참는 봇) 받아냄이 다 찰 때까지 받아치지 않는다.
## retreat면 뛰어드는 찌르기에 막기를 떼고 물러선다. in_out이면 엉킴이 차오르면(0.6) 밀착에서 교전으로 한 걸음 뺀다(들어가지는 않는다).
func _cfg(cond: HoldCondition, ctx: Dictionary, retreat := false, in_out := false) -> Dictionary:
	var guard := func(atk: AttackData, _index: int) -> StringName:
		if retreat and atk.dive:
			return &"retreat"
		return &"hold"
	var aim := func(ev: Dictionary) -> Variant:
		if float(ev["recovery"]) <= 0.0:
			return null
		if cond != null and cond.counted_blocks((ctx["core"] as DuelCore).record) < cond.blocks_needed:
			return null
		return [DT.Direction.CENTER, DT.Height.MID]
	var cfg := {"guard_fn": guard, "step_fn": guard, "counter_fn": aim, "counter_delay": 0.25,
		"finisher": [DT.Direction.CENTER, DT.Height.MID], "want_distance": DT.Distance.ENGAGE}
	if retreat:
		cfg["whiff_fn"] = aim
	if in_out:
		cfg["in_out"] = {"enter": -1.0, "leave": 0.6}
	return cfg


## horizon초까지의 STRIKE만 담은 기록으로 센 받아냄(물러선 헛침은 세지 않는다).
func _blocks_by(record: DuelRecord, cond: HoldCondition, horizon: float) -> int:
	var cut := DuelRecord.new()
	for ev: Dictionary in record.events:
		if float(ev.get("t", 0.0)) <= horizon:
			cut.add(ev)
	return cond.counted_blocks(cut)


func t159_washer() -> String:
	var errs: Array[String] = []
	var washer := _commission(WASHER_PATH)
	if washer == null:
		return "washer_ledger.tres가 Commission으로 로드되지 않는다"
	_check_washer_data(errs, washer)
	_check_washer_duels(errs, washer)
	_check_washer_settle(errs, washer)
	_check_washer_counter(errs, washer)
	return _ok(errs)


func _check_washer_data(errs: Array[String], washer: Commission) -> void:
	_expect(errs, washer.client_name == "세탁부 넬라", "[①] 이름 '%s'" % washer.client_name)
	_expect(errs, washer.opponent != null and washer.opponent.resource_path == LORENZO_PATH, "[①] 상대가 로렌초(opponent_03)가 아님")
	_expect(errs, washer.stage != null and washer.stage.resource_path.get_file() == "piazza.tres", "[①] 무대가 광장이 아님")
	_expect(errs, washer.client_portrait != null and washer.client_portrait.resource_path.get_file() == "nella.png" and not washer.opponent_wears_hat, "[①] 그림이 nella.png가 아니거나 모자를 쓴다")
	_expect(errs, washer.conditions.size() == 1 and washer.conditions[0] is HoldCondition, "[①] 조건이 받아 주기 하나가 아님")
	if washer.conditions.size() == 1 and washer.conditions[0] is HoldCondition:
		var hold := washer.conditions[0] as HoldCondition
		_expect(errs, hold.blocks_needed >= 1 and hold.early_touch_penalty == 35, "[①] 받아냄 %d · 먼저 댄 칼 %d (기대 1 이상 · 35)" % [hold.blocks_needed, hold.early_touch_penalty])
		_expect(errs, hold.early_hint == "아직이에요" and hold.ready_text == "이제 쳐요", "[①] 게이지 글 '%s' · '%s'" % [hold.early_hint, hold.ready_text])
		_expect(errs, hold.describe().begins_with("받아 주기") and not hold.describe().contains("접전"), "[①] describe '%s'" % hold.describe())
	var posture := washer.opponent_posture_max
	var recover := washer.opponent_recover_posture
	_expect(errs, (posture == 0 and recover == 0) or (recover >= 1 and recover <= posture and posture <= 9), "[①] 자세 칸 %d · %d (기대 0 · 0 또는 1 ≤ 되찾는 ≤ 자세 ≤ 9)" % [posture, recover])
	_expect(errs, washer.base_reward == 40 and washer.tip_max == 20 and washer.haggle_min_stars == 2, "[①] 보수 %d · 팁 %d · 눈높이 %d" % [washer.base_reward, washer.tip_max, washer.haggle_min_stars])
	_expect(errs, washer.reputation_effect == {"accept": 1, "success": 3, "fail": -1, "win": 1}, "[①] 평판 %s" % str(washer.reputation_effect))
	_expect(errs, washer.requires_flags == PackedStringArray(["tomaso_helped"]) and washer.excluded_flags == PackedStringArray(["washer_done"]) and washer.sets_flags == PackedStringArray(["washer_done"]) and washer.partner == null,
		"[①] 플래그 칸 %s · %s · %s" % [str(washer.requires_flags), str(washer.excluded_flags), str(washer.sets_flags)])
	var paragraphs := washer.dialogue.split("\n")
	_expect(errs, paragraphs.size() == 2 and washer.dialogue.length() <= 280, "[①] 사연이 문단 %d · %d자 (기대 둘 · 280자 안)" % [paragraphs.size(), washer.dialogue.length()])
	for word: String in ["로렌초", "세라피나", "토마소", "물러서지"]:
		_expect(errs, washer.dialogue.contains(word), "[①] 사연에 '%s'가 없다" % word)
	for line: String in [washer.success_line, washer.partial_line, washer.fail_line, washer.decline_line, washer.haggle_agree_line, washer.haggle_refuse_line]:
		_expect(errs, line != "", "[①] 한마디 글이 비어 있다")
	var poor := _commission(POOR_PATH)
	_expect(errs, poor.sets_flags == PackedStringArray(["tomaso_helped"]) and poor.requires_flags.is_empty() and poor.excluded_flags.is_empty() and poor.partner == null,
		"[①] first_blood_poor의 플래그 칸 %s" % str(poor.sets_flags))


## ② 판. 로렌초 1단(for_day(6))에 엉킴이 켜진 게임의 레이피어.
func _check_washer_duels(errs: Array[String], washer: Commission) -> void:
	var hold := washer.conditions[0] as HoldCondition
	var lorenzo := washer.opponent.for_day(6)
	var done := 0
	for seed_value in range(1, 6):
		for in_out: bool in [false, true]:
			var ctx := {}
			var r := _duel(washer, lorenzo, _cfg(hold, ctx, false, in_out), seed_value, ctx)
			print("  INFO 넬라 막는 참는 봇%s 씨앗 %d: %.1f초 끝 %d 점수 %d 먼저 댄 칼 %d" % [" (엉킴 전에 빼기)" if in_out else "", seed_value, r["time"], r["reason"], r["score"], r["early"]])
			if int(r["reason"]) == DT.EndReason.CONDITION and int(r["score"]) == 100:
				done += 1
	_expect(errs, done >= 1, "[②] 막는 참는 봇이 씨앗 1~5(제자리 · 엉킴 전에 빼기)에서 100점으로 끝낸 판이 없다")
	for seed_value in range(1, 4):
		var ctx := {}
		var r := _duel(washer, lorenzo, _cfg(null, ctx), seed_value, ctx)
		print("  INFO 넬라 곧장 받아치는 봇 씨앗 %d: %.1f초 끝 %d 점수 %d 먼저 댄 칼 %d" % [seed_value, r["time"], r["reason"], r["score"], r["early"]])
		_expect(errs, int(r["score"]) != 100, "[② 씨앗 %d] 곧장 받아치는 봇이 100점(먼저 댄 칼 %d)" % [seed_value, r["early"]])
	var block_sum := 0
	var retreat_sum := 0
	for seed_value in range(1, 4):
		var ctx_block := {}
		var block := _duel(washer, lorenzo, _cfg(hold, ctx_block), seed_value, ctx_block)
		var ctx_retreat := {}
		var retreat := _duel(washer, lorenzo, _cfg(hold, ctx_retreat, true), seed_value, ctx_retreat)
		var block_count := _blocks_by(block["record"] as DuelRecord, hold, HORIZON)
		var retreat_count := _blocks_by(retreat["record"] as DuelRecord, hold, HORIZON)
		print("  INFO 넬라 %.0f초까지의 받아냄 씨앗 %d: 막는 봇 %d · 물러서는 봇 %d" % [HORIZON, seed_value, block_count, retreat_count])
		block_sum += block_count
		retreat_sum += retreat_count
	_expect(errs, retreat_sum < block_sum, "[②] 물러서는 봇의 받아냄 합 %d가 막는 봇의 합 %d보다 적지 않다(물러선 헛침은 세지 않는다)" % [retreat_sum, block_sum])


## 끝난 기록: 받아냄 n개를 넣고, 먼저 댄 스침 g개를 앞에, 유효타를 뒤에.
func _hold_rec(blocks: int, grazes: int, hit: bool, end_reason: int) -> DuelRecord:
	var rec := DuelRecord.new()
	var t := 1.0
	for i in grazes:
		rec.add({"type": DuelRecord.ATTACK, "t": t, "result": DT.AttackResult.GRAZE, "part": DT.Part.TORSO, "lunge": false})
		t += 0.2
	for i in blocks:
		rec.add({"type": DuelRecord.STRIKE, "t": t, "result": DT.StrikeResult.BLOCKED, "braced": false})
		t += 1.0
	if hit:
		rec.add({"type": DuelRecord.ATTACK, "t": t, "result": DT.AttackResult.HIT, "part": DT.Part.TORSO, "lunge": false})
	rec.ended = true
	rec.end_reason = end_reason
	rec.elapsed = 60.0
	return rec


## 평판 규칙을 실은 하루로 정산한다. 점수 · 항목 · 정산 화면의 한마디.
func _settle(commission: Commission, record: DuelRecord, day_number: int) -> Dictionary:
	var data := DayData.new()
	var one: Array[Commission] = [commission]
	data.commissions = one
	var day := DayState.new(_economy(), data, null, null, _reputation())
	day.day_number = day_number
	day.accept()
	day.finish_duel(record)
	var result := day.last_result()
	var settlement: Node = (load(Session.SETTLEMENT_PATH) as PackedScene).instantiate()
	settlement.set("day", day)
	_tree.root.add_child(settlement)
	var reaction := settlement.find_child("Reaction", true, false) as Label
	var out := {"score": int(result["score"]), "items": result.get("reputation_items", []), "won": bool(result["won"]),
		"reaction": reaction.text if reaction != null else "(없음)"}
	settlement.free()
	return out


## ③ 정산의 세 구간(100 · 먼저 하나 · 0은 패배 · 시간 초과 · 먼저 댄 칼 셋)과 평판 항목(6일차 배율 200).
func _check_washer_settle(errs: Array[String], washer: Commission) -> void:
	var rep := _reputation()
	_expect(errs, rep.scale_for_day(6) == SCALE_DAY, "[③] 6일차의 배율이 200이 아님")
	var n := (washer.conditions[0] as HoldCondition).blocks_needed
	var C := DT.EndReason.CONDITION
	var sections: Array = [
		[washer.success_line, [_hold_rec(n, 0, true, C)]],
		[washer.partial_line, [_hold_rec(n, 1, true, C)]],
		[washer.fail_line, [_hold_rec(n, 0, false, DT.EndReason.PLAYER_DEFEATED), _hold_rec(n, 0, false, DT.EndReason.TIME_UP), _hold_rec(n, 3, true, C)]],
	]
	var names := ["해냄", "부분", "못 해냄"]
	for k in 3:
		for record: DuelRecord in sections[k][1]:
			var r := _settle(washer, record, 6)
			var score := int(r["score"])
			_expect(errs, r["reaction"] == sections[k][0], "[③ %s] 한마디 '%s' (기대 그 구간의 글)" % [names[k], r["reaction"]])
			if k == 0:
				_expect(errs, score > TIP_FLOOR, "[③] 해냄 구간의 점수 %d가 팁 문턱 이하" % score)
			elif k == 1:
				_expect(errs, score > 0 and score <= TIP_FLOOR, "[③] 부분 구간의 점수 %d가 1~70이 아님" % score)
			else:
				_expect(errs, score == 0, "[③] 못 해냄 구간의 점수 %d가 0이 아님" % score)
			var want_items := rep.settle_items(washer.reputation_effect, score, TIP_FLOOR, bool(r["won"]), SCALE_DAY)
			_expect(errs, r["items"] == want_items, "[③ %s] 평판 항목 %s (기대 reputation_effect × 2 → %s)" % [names[k], str(r["items"]), str(want_items)])


## ④ 카운터(6일차, 플래그 tomaso_helped): 붙인 뒤 advance·tick 없이 글만 읽는다.
func _check_washer_counter(errs: Array[String], washer: Commission) -> void:
	var data := DayData.new()
	var one: Array[Commission] = [washer]
	data.commissions = one
	var day := DayState.new(_economy(), data, load(Session.CATALOG_PATH) as UpgradeCatalog, null, _reputation())
	day.day_number = 6
	day.flags = PackedStringArray(["tomaso_helped"])
	var counter: Node = (load(Session.COUNTER_PATH) as PackedScene).instantiate()
	counter.set("day", day)
	_tree.root.add_child(counter)
	var text := Ui.all_text(counter)
	counter.free()
	var hold := washer.conditions[0] as HoldCondition
	_expect(errs, text.contains(washer.client_name), "[④] 카운터에 의뢰인 이름이 없다")
	_expect(errs, text.contains("상대: 로렌초 · 뛰어드는 찌르기"), "[④] 카운터에 '상대: 로렌초 · 뛰어드는 찌르기'가 없다")
	_expect(errs, text.contains("받아 주기 —") and text.contains("%d번" % hold.blocks_needed), "[④] 카운터의 조건 글에 '받아 주기 — … %d번'이 없다" % hold.blocks_needed)
	_expect(errs, text.contains(Counter.HINT_GOOD), "[④] 카운터에 소문 줄(오를 일)이 없다")


# ================================================================ T160 도움말의 안내

## 뜻: 안내 셋(연습에서 막는 법 · 둘이 함께 · 여드레째)이 제 쪽에 있다(계획 063 — 옛 묶음 수 · 차례의 기대는 걷었다).
func t160_help_guide() -> String:
	var errs: Array[String] = []
	var pages := HelpBook.default_pages()
	_expect(errs, _page_has(pages, &"read", "연습", "막는 법"), "[①] read 쪽에 '연습' · '막는 법'을 가진 줄이 없다")
	_expect(errs, _page_has(pages, &"work", "둘이 함께", ""), "[②] work 쪽에 '둘이 함께'가 없다")
	_expect(errs, _page_has(pages, &"shop", "여드레째", ""), "[③] shop 쪽에 여드레째 줄이 없다")
	return _ok(errs)


## 쪽 key의 줄 가운데 first와 second(빈 글이면 건너뜀)를 모두 가진 것이 있는가.
func _page_has(pages: Array, key: StringName, first: String, second: String) -> bool:
	for item in _page_items(pages, key):
		if item.contains(first) and (second == "" or item.contains(second)):
			return true
	return false


func _page_items(pages: Array, key: StringName) -> Array[String]:
	var out: Array[String] = []
	for page: Dictionary in pages:
		if page["key"] != key:
			continue
		for section: Dictionary in page["sections"]:
			for item: String in section["items"]:
				out.append(item)
	return out


# ================================================================ T229~T230 도움말 쪽(계획 063)

## T229 도움말 쪽의 내용: 쪽 여섯, 길 없는 줄 0, 데이터 줄이 한 번씩 제 쪽에, 손 줄에 값 없음, F1 없음, 키가 따라간다.
func t229_help_pages() -> String:
	var errs: Array[String] = []
	var bartolo := _opponent(1)
	var bruno := _opponent(2)
	var weapon := load(DuelScene.WEAPON_PATH) as WeaponData
	var pages := HelpBook.default_pages()

	# ① 쪽 여섯이 차례대로, 쪽마다 절 하나 이상 · 항목 셋 이상.
	_expect(errs, pages.size() == HelpBook.PAGES.size(), "[①] 쪽 %d개 (기대 %d)" % [pages.size(), HelpBook.PAGES.size()])
	for i in mini(pages.size(), HelpBook.PAGES.size()):
		var page: Dictionary = pages[i]
		var expected_key: StringName = HelpBook.PAGES[i][0]
		_expect(errs, page["key"] == expected_key, "[①] %d번째 쪽 '%s' (기대 %s)" % [i + 1, page["key"], expected_key])
		var sections: Array = page["sections"]
		_expect(errs, sections.size() >= 1, "[①] %s 쪽의 절이 없다" % expected_key)
		_expect(errs, _page_items(pages, expected_key).size() >= 3, "[①] %s 쪽의 항목 %d개 (기대 3 이상)" % [expected_key, _page_items(pages, expected_key).size()])

	# ② 길 없는 데이터 줄 0.
	var both: Array = [bartolo, bruno]
	for entry: Array in HelpBook.routed_items(both, weapon):
		_expect(errs, entry[1] != &"", "[②] 길이 없는 데이터 줄: %s" % entry[0])

	# ③ 바르톨로의 둘째 줄부터의 항목이 모든 쪽을 통틀어 한 번, 길 표가 말한 쪽에.
	var lines := DuelHud.help_text(bartolo, false, false, weapon).split("\n")
	var lunge_second: String = DuelHud.HELP_LUNGE.get_slice(" · ", 1)
	for line_index in range(1, lines.size()):
		for item in HelpBook._split_items(lines[line_index]):
			var found_in: Array[StringName] = []
			for page: Dictionary in pages:
				for section: Dictionary in page["sections"]:
					for shown: String in section["items"]:
						if shown == item:
							found_in.append(page["key"])
			_expect(errs, found_in.size() == 1, "[③] 항목 '%s'가 쪽에 %d번 실렸다" % [item, found_in.size()])
			var route: Array = HelpBook._route_of(item)
			_expect(errs, not route.is_empty(), "[③] 길이 없는 항목: %s" % item)
			if found_in.size() == 1 and not route.is_empty():
				_expect(errs, found_in[0] == route[0], "[③] 항목 '%s'가 %s 쪽 (길은 %s)" % [item, found_in[0], route[0]])
			if lunge_second != "" and item.begins_with(lunge_second) and found_in.size() == 1:
				_expect(errs, found_in[0] == &"range", "[③] 뛰어들지 않는다는 줄이 %s 쪽에 있다 (기대 range)" % found_in[0])

	# ④ 브루노의 휩쓸기 줄이 read 쪽에 하나.
	var sweep_key: String = HelpBook._key(DuelHud.HELP_SWEEP)
	var sweep_count := 0
	for item in _page_items(pages, &"read"):
		if item.begins_with(sweep_key):
			sweep_count += 1
	_expect(errs, sweep_count == 1, "[④] read 쪽의 휩쓸기 줄 %d개 (기대 1)" % sweep_count)

	# ⑤ 손 줄에 값(숫자)이 없다. 키 이름 F11은 값이 아니다(결정 1523).
	var digits := RegEx.new()
	digits.compile("\\d")
	for key: StringName in HelpBook.HAND:
		for hand: Array in HelpBook.HAND[key]:
			for line: String in hand[1]:
				if line == HelpBook.DATA_MARK:
					continue
				_expect(errs, digits.search(line.replace("F11", "")) == null, "[⑤] 손 줄에 숫자가 있다: %s" % line)

	# ⑥ F1 디버그 줄은 어느 쪽에도 없다(결정 906). "F11 전체 화면"은 서 있다.
	var debug_item := DuelHud.HELP_DEBUG.trim_prefix(" · ")
	for page: Dictionary in pages:
		for item in _page_items(pages, page["key"]):
			_expect(errs, not item.contains(debug_item), "[⑥] %s 쪽에 F1 디버그 줄이 있다: %s" % [page["key"], item])

	# ⑦ 처음 값의 조작 쪽.
	Controls.apply_codes(Controls.default_codes())
	var controls_text := "\n".join(PackedStringArray(_page_items(HelpBook.default_pages(), &"controls")))
	_expect(errs, controls_text.contains("좌클릭 공격"), "[⑦] 조작 쪽에 '좌클릭 공격'이 없다")
	for action: StringName in [&"guard", &"step_forward", &"step_back"]:
		_expect(errs, controls_text.contains(Controls.help_name(action)), "[⑦] 조작 쪽에 '%s'가 없다" % Controls.help_name(action))
	_expect(errs, controls_text.contains("연습 결투에서만"), "[⑦] 조작 쪽에 '연습 결투에서만'이 없다")

	# ⑧ 키를 바꾸면 조작 쪽이 따라간다(끝에 처음 값으로).
	Controls.apply_codes({&"attack": "key:%d" % KEY_J, &"guard": "mouse:2", &"step_forward": "key:%d" % KEY_UP, &"step_back": "key:%d" % KEY_K})
	var changed_text := "\n".join(PackedStringArray(_page_items(HelpBook.default_pages(), &"controls")))
	Controls.apply_codes(Controls.default_codes())
	_expect(errs, changed_text.contains("J 공격") and changed_text.contains("Up/K"), "[⑧] 바꾼 키가 조작 쪽에 없다")

	# ⑨ 밀착의 두 줄이 갈려 있다(C3).
	var range_items := _page_items(pages, &"range")
	var hit_index := -1
	var tangle_index := -1
	for i in range_items.size():
		if hit_index < 0 and range_items[i].begins_with("밀착에서 맞으면"):
			hit_index = i
		if tangle_index < 0 and range_items[i].begins_with("밀착은 엉킴"):
			tangle_index = i
	_expect(errs, hit_index >= 0 and tangle_index >= 0 and hit_index != tangle_index, "[⑨] 밀착의 두 줄이 갈려 있지 않다(맞으면 %d · 엉킴 %d)" % [hit_index, tangle_index])
	return _ok(errs)


## T230 도움말 화면의 입력: 탭 여섯 · 첫 쪽 · 초점 · 탭 전환 · Esc와 닫기로 닫고 Help에 초점이 돌아간다.
func t230_help_screen() -> String:
	var errs: Array[String] = []
	var pages := HelpBook.default_pages()
	var controls_items := _page_items(pages, &"controls")
	for has_save in [false, true]:
		var label := "저장 있음" if has_save else "저장 없음"
		var title: Node = (load(Session.TITLE_PATH) as PackedScene).instantiate()
		if has_save:
			title.set("saved", _real_day())
		else:
			# 세션의 실제 저장을 읽지 않게 읽을 수 없는 저장의 처음 화면으로 짓는다(버튼은 같다).
			title.set("save_unreadable", true)
		_tree.root.add_child(title)
		var help := title.find_child("Help", true, false) as Button
		_expect(errs, help != null, "[%s] Help 버튼이 없다" % label)
		if help == null:
			title.free()
			continue
		_expect(errs, title.find_child("HelpScreen", true, false) == null, "[%s] 열기 전인데 HelpScreen이 있다" % label)
		help.pressed.emit()
		var screens := title.find_children("HelpScreen", "", true, false)
		_expect(errs, screens.size() == 1, "[%s] HelpScreen %d개" % [label, screens.size()])
		if screens.size() != 1:
			title.free()
			continue
		var screen := screens[0] as Control
		_expect(errs, screen.mouse_filter == Control.MOUSE_FILTER_STOP, "[%s] HelpScreen이 클릭을 막지 않는다" % label)
		var tabs := screen.find_children("HelpTab*", "Button", true, false)
		_expect(errs, tabs.size() == pages.size(), "[%s] 탭 %d개 (기대 %d)" % [label, tabs.size(), pages.size()])
		var pressed_count := 0
		for tab in tabs:
			var button := tab as Button
			_expect(errs, button.focus_mode == Control.FOCUS_ALL, "[%s] 탭 %s가 초점을 받지 못한다" % [label, button.name])
			if button.button_pressed:
				pressed_count += 1
		_expect(errs, pressed_count == 1 and tabs.size() > 0 and (tabs[0] as Button).button_pressed, "[%s] 첫 탭 하나만 눌려 있지 않다(%d개)" % [label, pressed_count])
		var close := screen.find_child("HelpClose", true, false) as Button
		_expect(errs, close != null and close.has_focus(), "[%s] 첫 초점이 HelpClose가 아니다" % label)
		var first_bullets := _body_bullets(screen)
		_expect(errs, not first_bullets.is_empty() and not controls_items.is_empty() and first_bullets[0] == "· " + controls_items[0],
			"[%s] 몸의 첫 줄이 조작 쪽의 첫 줄이 아니다" % label)
		# 탭 전환: 상대 읽기 쪽.
		var read_tab := screen.find_child("HelpTabRead", true, false) as Button
		_expect(errs, read_tab != null, "[%s] HelpTabRead가 없다" % label)
		if read_tab != null:
			read_tab.pressed.emit()
			var now_pressed: Array[String] = []
			for tab in tabs:
				if (tab as Button).button_pressed:
					now_pressed.append(String(tab.name))
			_expect(errs, now_pressed.size() == 1 and now_pressed[0] == "HelpTabRead", "[%s] 눌린 탭 %s (기대 HelpTabRead 하나)" % [label, now_pressed])
			var read_expected: Array[String] = []
			for item in _page_items(pages, &"read"):
				read_expected.append("· " + item)
			var read_shown := _body_bullets(screen)
			_expect(errs, read_shown == read_expected, "[%s] 몸의 글이 read 쪽과 다르다(%d줄 · 기대 %d줄)" % [label, read_shown.size(), read_expected.size()])
			_expect(errs, not controls_items.is_empty() and not read_shown.has("· " + controls_items[0]), "[%s] read 쪽 몸에 조작 쪽의 줄이 남았다" % label)
		# Esc로 닫는다.
		var cancel := InputEventAction.new()
		cancel.action = &"ui_cancel"
		cancel.pressed = true
		screen._unhandled_input(cancel)
		_expect(errs, title.find_child("HelpScreen", true, false) == null, "[%s] Esc로 HelpScreen이 닫히지 않는다" % label)
		_expect(errs, help.has_focus(), "[%s] Esc 뒤 Help에 초점이 없다" % label)
		# 다시 열면 첫 쪽, 닫기 버튼으로 닫는다.
		help.pressed.emit()
		screen = title.find_child("HelpScreen", true, false) as Control
		_expect(errs, screen != null, "[%s] 다시 열리지 않는다" % label)
		if screen != null:
			var again := _body_bullets(screen)
			_expect(errs, not again.is_empty() and not controls_items.is_empty() and again[0] == "· " + controls_items[0], "[%s] 다시 열면 첫 쪽이 아니다" % label)
			(screen.find_child("HelpClose", true, false) as Button).pressed.emit()
			_expect(errs, title.find_child("HelpScreen", true, false) == null, "[%s] HelpClose로 닫히지 않는다" % label)
			_expect(errs, help.has_focus(), "[%s] HelpClose 뒤 Help에 초점이 없다" % label)
		title.free()
	return _ok(errs)


## 몸(HelpBody)의 "· "로 시작하는 줄들.
func _body_bullets(screen: Node) -> Array[String]:
	var out: Array[String] = []
	var body := screen.find_child("HelpBody", true, false)
	if body == null:
		return out
	for label in body.find_children("*", "Label", true, false):
		var text := (label as Label).text
		if text.begins_with("· "):
			out.append(text)
	return out
