extends RefCounted
## T300~T304: 부상 — 다치면 그날 남은 결투가 하나 준다(계획 R03, 결정 1200~1219).
## 손으로 만든 규칙은 표를 직접 적는다(데이터를 바꿔도 셈이 흔들리지 않게). 실제 값은 T300 · T304 · 스모크가 읽는다.
## 화면은 붙인 뒤 글과 자리만 읽는다(동기 테스트라 줄바꿈 글은 놓이기 전이다 — 너비는 글꼴로 잰다).

const DT := preload("res://scripts/duel/duel_types.gd")
const Session := preload("res://scripts/game_session.gd")
const Ui := preload("res://scripts/day_ui.gd")
const Counter := preload("res://scripts/commission/counter.gd")
const Settlement := preload("res://scripts/economy/settlement.gd")
const Day := preload("res://tests/day_tests.gd")

const ECONOMY_PATH := "res://data/economy_rules.tres"
const REPUTATION_PATH := "res://data/reputation_rules.tres"
const COMMISSION_DIR := "res://data/commissions"
const VARIANT_DIR := "res://data/commissions/variants/"
const FIRST_BLOOD_PATH := "res://data/commissions/first_blood.tres"
const FEATHER_PATH := "res://data/commissions/feather_cut.tres"
const THROW_PATH := "res://data/commissions/throw_match.tres"
## 장부 패널의 글 칸 너비: 패널 830 − 좌우 여백 22 둘.
const LEDGER_TEXT_WIDTH := 786.0
const SCREEN := Rect2(0, 0, 1280, 720)

var _tree: SceneTree
var _day_tests := Day.new()
var _flags_cache: Array = []


## 점수를 고정해 돌려주는 테스트용 조건.
class FixedScore extends CommissionCondition:
	func evaluate(_record: DuelRecord) -> int:
		return 50


func list(tree: SceneTree) -> Array:
	_tree = tree
	_day_tests.set("_tree", tree)
	return [
		{"id": "T300", "name": "부상의 칸: 표 읽기, 조건의 답(져 주기 · 대련 참, 받아 주기 거짓), 의뢰 전부 훑기", "fn": t300_cells},
		{"id": "T301", "name": "하루의 셈: 첫 · 둘째 · 셋째 판의 부상, 줄이지 않는 판, 끈 규칙, 다음 날, 결투 수 1 · 2 · 4", "fn": t301_day_count},
		{"id": "T302", "name": "저장: 열쇠 일곱 그대로, 다음 날의 남은 결투가 하루치", "fn": t302_save},
		{"id": "T303", "name": "화면: 카운터의 대가 줄과 이미 준 줄, 정산의 꼬리 · 분모 · 글머리, 폐점의 줄", "fn": t303_screens},
		{"id": "T304", "name": "실제 일정: 6일차 다친 날에는 못 만난다(다른 날 다시 서는 것은 R03b), 4 · 7일차의 줄이지 않는 판, 1일차의 대가, 별 1~5", "fn": t304_real_week},
	]


func cleanup() -> void:
	_tree = null
	_day_tests = null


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


## 손으로 만든 규칙. 표는 injury_duel_cost_by_day다(빈 표 = 꺼짐).
func _rules(table: Array, duels := 3) -> EconomyRules:
	var rules := EconomyRules.new()
	rules.tip_floor = 70
	rules.rent = 60
	rules.medical_fee = 20
	rules.duels_per_day = duels
	rules.injury_duel_cost_by_day = PackedInt32Array(table)
	return rules


func _fixed(client: String, decline_line := "") -> Commission:
	var condition := FixedScore.new()
	var conditions: Array[CommissionCondition] = [condition]
	var commission := Commission.new()
	commission.client_name = client
	commission.dialogue = "테스트용 사연"
	commission.conditions = conditions
	commission.base_reward = 10
	commission.tip_max = 5
	commission.decline_line = decline_line
	return commission


func _with(condition: CommissionCondition, client: String) -> Commission:
	var commission := _fixed(client)
	var conditions: Array[CommissionCondition] = [condition]
	commission.conditions = conditions
	return commission


func _data(list_of: Array) -> DayData:
	var data := DayData.new()
	var typed: Array[Commission] = []
	for c in list_of:
		typed.append(c as Commission)
	data.commissions = typed
	return data


func _fixeds(count: int) -> Array:
	var out: Array = []
	for i in count:
		out.append(_fixed("손님%d" % (i + 1)))
	return out


func _day(rules: EconomyRules, list_of: Array) -> DayState:
	return DayState.new(rules, _data(list_of))


func _lost() -> DuelRecord:
	return _record(DT.EndReason.PLAYER_DEFEATED)


func _calm() -> DuelRecord:
	return _record(DT.EndReason.TIME_UP)


## 맡아서 이 기록으로 끝낸다.
func _take(day: DayState, record: DuelRecord) -> bool:
	return day.accept() and day.finish_duel(record)


func _to_closing(day: DayState, record_for_rest: DuelRecord = null) -> void:
	var guard := 0
	while day.phase != DayState.Phase.CLOSING and guard < 60:
		if day.phase == DayState.Phase.SETTLEMENT:
			day.proceed()
		elif day.phase == DayState.Phase.COUNTER:
			if record_for_rest != null:
				_take(day, record_for_rest)
			else:
				day.decline()
		else:
			break
		guard += 1


func _real_day() -> DayState:
	return DayState.new(load(Session.ECONOMY_PATH) as EconomyRules, load(Session.DAY_PATH) as DayData,
		load(Session.CATALOG_PATH) as UpgradeCatalog, load(Session.SCHEDULE_PATH) as DaySchedule,
		load(Session.REPUTATION_PATH) as ReputationRules)


func _morning(day_number: int, flags_value: Array, reputation := 20) -> Dictionary:
	return {"version": DayState.SAVE_VERSION, "day": day_number, "money": 999, "owned": [],
		"reputation": reputation, "dice_seed": 7, "flags": flags_value}


func _real_morning(day_number: int, flags_value: Array, reputation := 20) -> DayState:
	var day := _real_day()
	day.restore(_morning(day_number, flags_value, reputation))
	return day


func _stem(commission: Commission) -> String:
	return commission.resource_path.get_file().get_basename() if commission != null else ""


## n일차 아침의 플래그: 1일차부터 모든 손님을 맡아 시간 초과로 끝내며(다치지 않는다) 걸어 온 것.
func _flags_before(day_number: int) -> Array:
	if _flags_cache.is_empty():
		var flags_value: Array = []
		_flags_cache.append(flags_value)
		for n in range(1, 8):
			var day := _real_day()
			day.restore(_morning(n, flags_value))
			_to_closing(day, _calm())
			var loaded: Variant = JSON.parse_string(JSON.stringify(day.saved_state()))
			flags_value = (loaded as Dictionary).get("flags", []) if loaded is Dictionary else []
			_flags_cache.append(flags_value)
	return _flags_cache[day_number - 1] if day_number - 1 < _flags_cache.size() else []


func _spawn(path: String, day: DayState) -> Node:
	var screen: Node = (load(path) as PackedScene).instantiate()
	screen.set("day", day)
	_tree.root.add_child(screen)
	return screen


func _text_rect(node: Control) -> Rect2:
	if node is Label:
		return Rect2(node.position, (node as Label).get_minimum_size())
	return Rect2(node.position, node.size)


func _label(screen: Node, node_name: String) -> Label:
	return screen.find_child(node_name, true, false) as Label


func _text_width(label: Label, text: String, font_size: int) -> float:
	return label.get_theme_font("font").get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, font_size).x


# ================================================================ T300

func t300_cells() -> String:
	var errs: Array[String] = []
	# 표 읽기
	var off := EconomyRules.new()
	_expect(errs, off.injury_duel_cost_for(1) == 0 and off.injury_duel_cost_for(9) == 0, "빈 표가 0이 아님(꺼짐이어야 함)")
	_expect(errs, EconomyRules.new().injury_duel_cost_by_day.is_empty(), "스크립트 기본값이 빈 표가 아님(결정 1213)")
	var table := _rules([0, 1])
	_expect(errs, table.injury_duel_cost_for(1) == 0 and table.injury_duel_cost_for(2) == 1 and table.injury_duel_cost_for(30) == 1,
		"표 [0,1]: 1일차 %d · 2일차 %d · 30일차 %d (기대 0 · 1 · 1)" % [table.injury_duel_cost_for(1), table.injury_duel_cost_for(2), table.injury_duel_cost_for(30)])
	_expect(errs, _rules([-3]).injury_duel_cost_for(1) == 0, "음수가 0이 아님")
	_expect(errs, table.injury_duel_cost_for(0) == 0, "0일차가 첫 값이 아님")
	var real := load(ECONOMY_PATH) as EconomyRules
	_expect(errs, real.injury_duel_cost_for(1) == 1 and real.injury_duel_cost_for(2) == 1 and real.injury_duel_cost_for(8) == 1,
		"data/economy_rules.tres가 1일차부터 1이 아님(결정 1206)")
	# 조건의 답
	_expect(errs, not CommissionCondition.new().spares_injury_duel(), "기반 조건이 거짓이 아님")
	_expect(errs, ThrowUndetectedCondition.new().spares_injury_duel(), "져 주기가 참이 아님(결정 1204)")
	_expect(errs, SparCondition.new().spares_injury_duel(), "대련이 참이 아님(결정 1205)")
	_expect(errs, not HoldCondition.new().spares_injury_duel(), "받아 주기가 거짓이 아님(결정 1205)")
	_expect(errs, not FirstBloodCondition.new().spares_injury_duel() and not TargetPartCondition.new().spares_injury_duel(),
		"첫 피 · 부위 조건이 거짓이 아님")
	_expect(errs, not Commission.new().spares_injury_duel(), "조건 없는 의뢰가 거짓이 아님")
	# 의뢰 전부: 져 주기나 대련 조건을 가진 것만 참
	var all := CommissionLibrary.load_tree(COMMISSION_DIR)
	_expect(errs, all.size() >= 20, "훑은 의뢰가 너무 적음 %d" % all.size())
	var spared := 0
	for commission in all:
		var want := false
		for condition in commission.conditions:
			if condition is ThrowUndetectedCondition or condition is SparCondition:
				want = true
		_expect(errs, commission.spares_injury_duel() == want, "%s의 줄이지 않음 %s (기대 %s)" % [_stem(commission), commission.spares_injury_duel(), want])
		if commission.spares_injury_duel():
			spared += 1
	_expect(errs, spared >= 5, "줄이지 않는 의뢰가 %d뿐" % spared)
	for stem in ["throw_match", "throw_bet", "after_baker", "spar", "pair_baker"]:
		var found := false
		for commission in all:
			if _stem(commission) == stem:
				found = true
				_expect(errs, commission.spares_injury_duel(), "%s가 줄이지 않는 의뢰가 아님" % stem)
		_expect(errs, found, "%s를 못 찾음" % stem)
	return _ok(errs)


# ================================================================ T301

func t301_day_count() -> String:
	var errs: Array[String] = []
	var P := DayState.Phase
	# ① 첫 판 부상(손님 다섯)
	var day := _day(_rules([1]), _fixeds(5))
	var guests_before := day.commission_count()
	var tomorrow_before := day.tomorrow_guests()
	_expect(errs, _take(day, _lost()), "① 맡기 · 끝내기 실패")
	var first := day.last_result()
	_expect(errs, int(first["duel_cost"]) == 1 and first["injured"], "① duel_cost %s · 부상 %s (기대 1 · 참)" % [str(first.get("duel_cost")), str(first.get("injured"))])
	_expect(errs, day.duels_left() == 1 and day.duel_limit() == 2 and day.duels_lost() == 1,
		"① 남은 %d · 한도 %d · 잃은 %d (기대 1 · 2 · 1)" % [day.duels_left(), day.duel_limit(), day.duels_lost()])
	_expect(errs, day.commission_count() == guests_before and day.tomorrow_guests() == tomorrow_before, "⑪ 부상이 손님 수를 건드림")
	day.proceed()
	_expect(errs, day.phase == P.COUNTER and day.index == 1, "① 정산 뒤 둘째 카운터가 아님")
	_take(day, _calm())
	_expect(errs, day.duels_left() == 0, "① 둘째 판 뒤 남은 결투 %d" % day.duels_left())
	day.proceed()
	var summary := day.closing_summary()
	_expect(errs, day.phase == P.CLOSING and int(summary["duels"]) == 2 and int(summary["duels_lost"]) == 1 and int(summary["missed"]) == 3,
		"① 폐점 %s · 결투 %s · 잃은 %s · 못 만난 %s (기대 폐점 · 2 · 1 · 3)" % [day.phase, str(summary.get("duels")), str(summary.get("duels_lost")), str(summary.get("missed"))])
	# ⑨ 다음 날은 다시 하루치
	_expect(errs, day.next_day() and day.duels_left() == 3 and day.duels_lost() == 0 and day.results.is_empty(), "⑨ 다음 날 남은 결투 %d (기대 3)" % day.duels_left())
	# ② 둘째 판 부상 → 정산 뒤 폐점
	day = _day(_rules([1]), _fixeds(5))
	_take(day, _calm())
	day.proceed()
	_take(day, _lost())
	_expect(errs, int(day.last_result()["duel_cost"]) == 1 and day.duels_left() == 0, "② 둘째 판의 duel_cost %s · 남은 %d" % [str(day.last_result().get("duel_cost")), day.duels_left()])
	day.proceed()
	_expect(errs, day.phase == P.CLOSING, "② 정산 뒤 폐점이 아님")
	# ③ 셋째(마지막) 판 부상 → 치료비만
	day = _day(_rules([1]), _fixeds(5))
	for i in 2:
		_take(day, _calm())
		day.proceed()
	_take(day, _lost())
	_expect(errs, int(day.last_result()["duel_cost"]) == 0 and day.last_result()["injured"] and int(day.last_result()["medical_fee"]) == 20,
		"③ 마지막 판의 duel_cost %s · 치료비 %s (기대 0 · 20)" % [str(day.last_result().get("duel_cost")), str(day.last_result().get("medical_fee"))])
	day.proceed()
	_expect(errs, int(day.closing_summary()["duels"]) == 3 and int(day.closing_summary()["duels_lost"]) == 0 and int(day.closing_summary()["medical"]) == 20,
		"③ 폐점의 결투 · 잃은 수 · 치료비가 어긋남 %s" % str(day.closing_summary()))
	# ④ 첫 · 둘째 모두 부상 → 결투 2, 잃은 1
	day = _day(_rules([1]), _fixeds(5))
	_take(day, _lost())
	day.proceed()
	_take(day, _lost())
	day.proceed()
	_expect(errs, day.phase == P.CLOSING and int(day.closing_summary()["duels"]) == 2 and int(day.closing_summary()["duels_lost"]) == 1 and int(day.closing_summary()["injuries"]) == 2,
		"④ 둘 다 다친 날 %s" % str(day.closing_summary()))
	# ⑤ 시간 초과 · 조건 종료 → 0
	day = _day(_rules([1]), _fixeds(5))
	_take(day, _calm())
	_expect(errs, int(day.last_result()["duel_cost"]) == 0 and not day.last_result()["injured"], "⑤ 시간 초과의 duel_cost가 0이 아님")
	day.proceed()
	_take(day, _record(DT.EndReason.CONDITION))
	_expect(errs, int(day.last_result()["duel_cost"]) == 0 and not day.last_result()["injured"] and day.duels_left() == 1, "⑤ 조건 종료의 duel_cost가 0이 아님")
	# ⑥ 져 주기 · 대련의 패배 → 치료비는 내고 결투는 그대로, 셋째 손님을 만난다
	for spare_condition: CommissionCondition in [ThrowUndetectedCondition.new(), SparCondition.new()]:
		var list_of := _fixeds(5)
		list_of[0] = _with(spare_condition, "줄이지 않는 손님")
		day = _day(_rules([1]), list_of)
		_take(day, _lost())
		var spared := day.last_result()
		_expect(errs, spared["injured"] and int(spared["medical_fee"]) == 20 and int(spared["duel_cost"]) == 0,
			"⑥ %s의 패배: 부상 %s · 치료비 %s · duel_cost %s (기대 참 · 20 · 0)" % [str(spare_condition.get_script().get_global_name()), str(spared.get("injured")), str(spared.get("medical_fee")), str(spared.get("duel_cost"))])
		day.proceed()
		_take(day, _calm())
		day.proceed()
		_expect(errs, day.phase == P.COUNTER and day.index == 2 and day.accept(), "⑥ 셋째 손님을 만나지 못함")
	# ⑥′ 받아 주기의 패배 → 줄인다
	var hold_list := _fixeds(5)
	hold_list[0] = _with(HoldCondition.new(), "받아 주기 손님")
	day = _day(_rules([1]), hold_list)
	_take(day, _lost())
	_expect(errs, int(day.last_result()["duel_cost"]) == 1 and day.duels_left() == 1, "⑥′ 받아 주기의 패배가 결투를 줄이지 않음")
	# ⑦ 빈 표 = 지금과 한 줄도 다르지 않다(T31 · T38은 day_tests가 그대로 지킨다)
	day = _day(_rules([]), _fixeds(5))
	for i in 3:
		_take(day, _lost())
		_expect(errs, int(day.last_result()["duel_cost"]) == 0, "⑦ 빈 표에서 duel_cost %s" % str(day.last_result().get("duel_cost")))
		day.proceed()
	_expect(errs, day.phase == P.CLOSING and int(day.closing_summary()["duels"]) == 3 and int(day.closing_summary()["duels_lost"]) == 0
		and int(day.closing_summary()["injuries"]) == 3 and int(day.closing_summary()["medical"]) == 60 and int(day.closing_summary()["missed"]) == 2,
		"⑦ 빈 표의 하루가 옛 셈과 다름 %s" % str(day.closing_summary()))
	# ⑧ 표 [1] · [0, 1]
	day = _day(_rules([1]), _fixeds(5))
	_take(day, _lost())
	_expect(errs, int(day.last_result()["duel_cost"]) == 1, "⑧ 표 [1]의 1일차가 1이 아님")
	for rules_table in [[0, 1]]:
		day = _day(_rules(rules_table), _fixeds(5))
		_take(day, _lost())
		_expect(errs, int(day.last_result()["duel_cost"]) == 0, "⑧ 표 [0,1]의 1일차가 0이 아님")
		day.restore(_morning(2, []))
		_take(day, _lost())
		_expect(errs, int(day.last_result()["duel_cost"]) == 1, "⑧ 표 [0,1]의 2일차가 1이 아님")
	# ⑩ 다친 뒤 둘째 손님을 돌려보내면 셋째를 맡을 수 있다
	day = _day(_rules([1]), _fixeds(5))
	_take(day, _lost())
	day.proceed()
	_expect(errs, day.decline() and day.phase == P.COUNTER and day.index == 2 and day.accept(), "⑩ 둘째를 돌려보낸 뒤 셋째를 맡지 못함")
	# ⑫ 결투 수 1 · 2 · 4에서 음수가 나오지 않는다
	for duels in [1, 2, 4]:
		day = _day(_rules([1], duels), _fixeds(6))
		var guard := 0
		while day.phase != P.CLOSING and guard < 40:
			_expect(errs, day.duels_left() >= 0 and day.duel_limit() >= 0 and day.duel_limit() <= duels, "⑫ 결투 수 %d: 남은 %d · 한도 %d" % [duels, day.duels_left(), day.duel_limit()])
			if day.phase == P.COUNTER:
				_take(day, _lost())
			elif day.phase == P.SETTLEMENT:
				day.proceed()
			guard += 1
		_expect(errs, day.results.size() <= duels and day.results.size() >= 1, "⑫ 결투 수 %d인 날의 치른 결투 %d" % [duels, day.results.size()])
		for result in day.results:
			_expect(errs, int(result["duel_cost"]) >= 0, "⑫ 음수의 duel_cost")
	# ⑬ 실제 결투(입력 없는 판)의 기록으로 한 번
	var core: DuelCore = _day_tests.call("_play", load(FIRST_BLOOD_PATH))
	day = _real_morning(1, [])
	_expect(errs, day.accept(), "⑬ 1일차 첫 손님을 맡지 못함")
	day.finish_duel(core.record)
	_expect(errs, day.last_result()["injured"] and int(day.last_result()["duel_cost"]) == 1 and day.duels_left() == 1,
		"⑬ 실제 판의 부상: duel_cost %s · 남은 %d (기대 1 · 1)" % [str(day.last_result().get("duel_cost")), day.duels_left()])
	return _ok(errs)


# ================================================================ T302

func t302_save() -> String:
	var errs: Array[String] = []
	var day := _real_morning(1, [])
	var guard := 0
	while day.phase != DayState.Phase.CLOSING and guard < 40:
		if day.phase == DayState.Phase.COUNTER:
			_take(day, _lost())
		elif day.phase == DayState.Phase.SETTLEMENT:
			day.proceed()
		guard += 1
	_expect(errs, day.duels_lost() >= 1, "다친 날이 결투를 잃지 않음")
	var saved := day.saved_state()
	var keys := saved.keys()
	keys.sort()
	var want := ["day", "dice_seed", "flags", "money", "owned", "reputation", "version"]
	_expect(errs, keys == want, "저장의 열쇠 %s (기대 %s)" % [str(keys), str(want)])
	_expect(errs, DayState.SAVE_VERSION == 1, "SAVE_VERSION이 1이 아님")
	var loaded: Variant = JSON.parse_string(JSON.stringify(saved))
	var next := _real_day()
	_expect(errs, loaded is Dictionary and next.restore(loaded as Dictionary), "JSON을 지난 저장을 읽지 못함")
	_expect(errs, next.day_number == 2 and next.duels_left() == (load(Session.ECONOMY_PATH) as EconomyRules).duels_per_day and next.duels_lost() == 0,
		"되돌린 다음 날의 남은 결투 %d · 잃은 %d" % [next.duels_left(), next.duels_lost()])
	return _ok(errs)


# ================================================================ T303

## 카운터의 글 상자들이 서로 겹치지 않고 화면 안인가.
func _counter_boxes_ok(errs: Array[String], counter: Node, tag: String) -> void:
	var boxes: Dictionary = {}
	for node_name in ["AcceptNote", "DeclineNote", "QuitNote", "Proceed", "Decline", "Quit", "Haggle"]:
		var node := counter.find_child(node_name, true, false) as Control
		if node != null:
			boxes[node_name] = _text_rect(node)
	var names := boxes.keys()
	for i in names.size():
		var rect: Rect2 = boxes[names[i]]
		_expect(errs, SCREEN.encloses(rect), "%s %s의 상자 %s가 화면 밖" % [tag, names[i], str(rect)])
		for j in range(i + 1, names.size()):
			_expect(errs, not rect.intersects(boxes[names[j]]), "%s %s %s와 %s %s가 겹침" % [tag, names[i], str(rect), names[j], str(boxes[names[j]])])


func _counter_of(day: DayState) -> Node:
	return _spawn(Session.COUNTER_PATH, day)


func t303_screens() -> String:
	var errs: Array[String] = []
	var risk_text: String = Counter.INJURY_RISK_NOTE
	var spared_text: String = Counter.INJURY_SPARED_NOTE
	# 실제 1일차의 첫 카운터: 줄 둘이 함께, 글 상자는 겹치지 않는다
	var real := _real_morning(1, [])
	var counter := _counter_of(real)
	var accept := _label(counter, "AcceptNote")
	_expect(errs, accept != null and accept.text == risk_text, "1일차 첫 카운터의 AcceptNote %s" % (accept.text if accept != null else "없음"))
	_expect(errs, _label(counter, "DeclineNote") != null, "1일차 첫 카운터에 DeclineNote가 없음")
	_expect(errs, accept != null and accept.get_theme_color("font_color") == Ui.ON_WOOD, "AcceptNote가 양피지 색이 아님(조건 ④)")
	_counter_boxes_ok(errs, counter, "[1일차 첫 카운터]")
	_expect(errs, _label(counter, "InjuryNote") == null, "첫 카운터에 InjuryNote가 있음")
	counter.free()
	# 줄이지 않는 의뢰가 첫 손님인 손님 셋의 날
	var throw := load(THROW_PATH) as Commission
	var day := _day(load(ECONOMY_PATH) as EconomyRules, [throw, load(FEATHER_PATH), load(FIRST_BLOOD_PATH)])
	counter = _counter_of(day)
	accept = _label(counter, "AcceptNote")
	_expect(errs, accept != null and accept.text == spared_text, "져 주기 첫 손님의 AcceptNote %s" % (accept.text if accept != null else "없음"))
	_counter_boxes_ok(errs, counter, "[져 주기 첫 카운터]")
	counter.free()
	# 없음 넷: 끈 규칙 · 마지막 결투 · 문밖 0 · 다쳐도 다 만나는 자리
	counter = _counter_of(_day(_rules([]), _fixeds(3)))
	_expect(errs, _label(counter, "AcceptNote") == null and _label(counter, "InjuryNote") == null, "끈 규칙에 새 줄이 섬")
	counter.free()
	day = _day(_rules([1]), _fixeds(3))
	_take(day, _calm())
	day.proceed()
	_take(day, _calm())
	day.proceed()
	counter = _counter_of(day)
	_expect(errs, _label(counter, "AcceptNote") == null, "마지막 결투의 카운터에 AcceptNote가 있음")
	counter.free()
	counter = _counter_of(_day(_rules([1]), _fixeds(1)))
	_expect(errs, _label(counter, "AcceptNote") == null, "문밖 0인 카운터에 AcceptNote가 있음")
	counter.free()
	var walk := _real_morning(1, [])
	walk.decline()
	_expect(errs, walk.waiting_count() == 1 and walk.duels_left() == 3, "실제 1일차 둘째 카운터의 문밖 %d · 남은 결투 %d (기대 1 · 3)" % [walk.waiting_count(), walk.duels_left()])
	counter = _counter_of(walk)
	_expect(errs, _label(counter, "AcceptNote") == null, "다쳐도 다 만나는 자리(1일차 둘째 카운터)에 AcceptNote가 있음")
	counter.free()
	# InjuryNote: 걸릴 때만, 한마디가 있으면 숨음
	var five := _fixeds(5)
	day = _day(_rules([1]), five)
	_take(day, _lost())
	day.proceed()
	counter = _counter_of(day)
	var injury := _label(counter, "InjuryNote")
	_expect(errs, injury != null and injury.text == Counter.INJURY_DONE_NOTE % 1, "다친 뒤 카운터의 InjuryNote %s" % (injury.text if injury != null else "없음"))
	_expect(errs, _label(counter, "Header") != null and _label(counter, "Header").text.contains("오늘 남은 결투 1"), "머리 줄의 남은 결투가 1이 아님")
	_counter_boxes_ok(errs, counter, "[다친 뒤 카운터]")
	var rep := _label(counter, "ReputationLabel")
	_expect(errs, injury == null or rep == null or not _text_rect(injury).intersects(_text_rect(rep)), "InjuryNote가 평판 줄과 겹침")
	counter.free()
	# 한마디가 있으면 숨고, 한마디가 빈 글이면 선다(DeclinedLine을 만드는 기준)
	five = _fixeds(5)
	five[1] = _fixed("말하는 손님", "다음에 또 오겠소")
	day = _day(_rules([1]), five)
	_take(day, _lost())
	day.proceed()
	day.decline()
	counter = _counter_of(day)
	_expect(errs, _label(counter, "DeclinedLine") != null and _label(counter, "InjuryNote") == null, "한마디가 있는데 InjuryNote가 섬")
	counter.free()
	five = _fixeds(5)
	day = _day(_rules([1]), five)
	_take(day, _lost())
	day.proceed()
	day.decline()
	_expect(errs, not day.last_declined.is_empty(), "돌려보낸 기록이 비어 있음(한마디 없는 손님의 검사 전제)")
	counter = _counter_of(day)
	_expect(errs, _label(counter, "DeclinedLine") == null and _label(counter, "InjuryNote") != null, "한마디가 빈 글인데 InjuryNote가 없음")
	counter.free()
	# 다친 뒤 손님을 돌려보내 문밖이 남은 결투보다 적어지면 없다
	day = _day(_rules([1]), _fixeds(3))
	_take(day, _lost())
	day.proceed()
	day.decline()
	_expect(errs, day.waiting_count() == 0 and day.duels_left() == 1, "InjuryNote 없음 전제: 문밖 %d · 남은 %d" % [day.waiting_count(), day.duels_left()])
	counter = _counter_of(day)
	_expect(errs, _label(counter, "InjuryNote") == null, "문밖이 남은 결투보다 적은데 InjuryNote가 섬")
	counter.free()
	# 정산: 손님 셋 가운데 첫 판 부상 — 꼬리 · 분모 "1/2"
	day = _day(_rules([1]), _fixeds(3))
	_take(day, _lost())
	var settlement := _spawn(Session.SETTLEMENT_PATH, day)
	var settle_text := Ui.all_text(settlement)
	var injury_label := _injury_label(settlement)
	_expect(errs, injury_label != null and injury_label.text.ends_with(Settlement.INJURY_TAIL), "첫 판 부상 정산에 꼬리가 없음")
	_expect(errs, settle_text.contains("오늘의 결투 1/2 정산"), "정산 머리 줄의 분모가 1/2가 아님")
	_expect(errs, _label(settlement, "MissedNote") == null, "남은 결투가 있는데 MissedNote가 섬")
	settlement.free()
	# 첫 손님을 돌려보내고 둘째에서 다친 정산에는 꼬리가 없다
	day = _day(_rules([1]), _fixeds(3))
	day.decline()
	_take(day, _lost())
	settlement = _spawn(Session.SETTLEMENT_PATH, day)
	injury_label = _injury_label(settlement)
	_expect(errs, int(day.last_result()["duel_cost"]) == 1 and injury_label != null and not injury_label.text.ends_with(Settlement.INJURY_TAIL),
		"문밖의 손님을 다 만나는 정산에 꼬리가 있음")
	settlement.free()
	# 둘째 판 부상으로 닫히는 정산: 글머리 · 분모 · 버튼
	day = _day(_rules([1]), _fixeds(3))
	_take(day, _calm())
	day.proceed()
	_take(day, _lost())
	settlement = _spawn(Session.SETTLEMENT_PATH, day)
	var missed := _label(settlement, "MissedNote")
	_expect(errs, missed != null and missed.text == Settlement.MISSED_NOTE_INJURED % 1, "닫히는 정산의 MissedNote %s" % (missed.text if missed != null else "없음"))
	_expect(errs, Ui.all_text(settlement).contains("오늘의 결투 2/2 정산"), "닫히는 정산의 분모가 2/2가 아님")
	injury_label = _injury_label(settlement)
	_expect(errs, injury_label != null and injury_label.text.ends_with(Settlement.INJURY_TAIL), "닫히는 정산에 꼬리가 없음")
	_expect(errs, not Ui.all_text(settlement).replace(injury_label.text if injury_label != null else "", "").contains("치료비"), "정산의 새 글에 '치료비'가 더 있음(조건 ⑥)")
	# 조건 ③: 꼬리가 붙은 줄은 장부 패널의 글 칸 안에 한 줄로 든다(치료비가 세 자리여도)
	if injury_label != null:
		for fee in [20, 99, 999]:
			var wide := "유효타를 맞았다 — 치료비 %d (가게를 닫을 때 낸다)%s" % [fee, Settlement.INJURY_TAIL]
			_expect(errs, _text_width(injury_label, wide, 18) <= LEDGER_TEXT_WIDTH, "치료비 %d의 부상 줄이 패널보다 넓다(%.0f > %.0f)" % [fee, _text_width(injury_label, wide, 18), LEDGER_TEXT_WIDTH])
	settlement.free()
	# 폐점
	day.proceed()
	var closing := _spawn(Session.CLOSING_PATH, day)
	var missed_line := _label(closing, "MissedLine")
	_expect(errs, missed_line != null and missed_line.text == "만나지 못한 손님 1명 — 다쳐서 결투가 1 줄었다", "폐점의 MissedLine %s" % (missed_line.text if missed_line != null else "없음"))
	closing.free()
	# 끈 규칙의 정산과 폐점에는 새 글이 없다
	day = _day(_rules([]), _fixeds(5))
	for i in 3:
		_take(day, _lost())
		if i == 2:
			var plain_settle := _spawn(Session.SETTLEMENT_PATH, day)
			var plain_text := Ui.all_text(plain_settle)
			_expect(errs, not plain_text.contains("결투가 하나 준다") and not plain_text.contains("다쳐서"), "끈 규칙의 정산에 새 글이 있음")
			_expect(errs, _label(plain_settle, "MissedNote") != null and _label(plain_settle, "MissedNote").text == Settlement.MISSED_NOTE % 2, "끈 규칙의 MissedNote가 옛 글이 아님")
			plain_settle.free()
		day.proceed()
	var plain_closing := _spawn(Session.CLOSING_PATH, day)
	_expect(errs, _label(plain_closing, "MissedLine") != null and _label(plain_closing, "MissedLine").text == "만나지 못한 손님 2명", "끈 규칙의 MissedLine이 옛 글이 아님")
	plain_closing.free()
	return _ok(errs)


func _injury_label(screen: Node) -> Label:
	for child in screen.find_children("*", "Label", true, false):
		if (child as Label).text.begins_with("유효타를 맞았다"):
			return child
	return null


# ================================================================ T304

func t304_real_week() -> String:
	var errs: Array[String] = []
	var P := DayState.Phase
	# (가) 6일차 — 첫 판에서 지고 앞의 둘을 맡으면 washer_ledger를 못 만나고 washer_done이 없다.
	# 다친 날에는 못 만난다. 다른 날 다시 서는 것은 R03b(다시 오는 이야기 손님)(결정 1207).
	var flags6 := _flags_before(6)
	var day := _real_morning(6, flags6)
	var stems: Array[String] = []
	var guard := 0
	var first_pass := true
	while day.phase != P.CLOSING and guard < 30:
		if day.phase == P.COUNTER:
			stems.append(_stem(day.current_commission()))
			_take(day, _lost() if first_pass else _calm())
			first_pass = false
		elif day.phase == P.SETTLEMENT:
			day.proceed()
		guard += 1
	var after: Variant = JSON.parse_string(JSON.stringify(day.saved_state()))
	var after_flags: Array = (after as Dictionary).get("flags", []) if after is Dictionary else []
	_expect(errs, stems == ["pair_hatter", "dun_master"], "(가) 6일차에 만난 손님 %s (기대 pair_hatter · dun_master)" % str(stems))
	_expect(errs, not after_flags.has("washer_done"), "(가) washer_done이 남음(다친 날에는 못 만난다 — 다른 날 다시 서는 것은 R03b) %s" % str(after_flags))
	# (나) 6일차 — 지고 둘째를 돌려보내면 washer_ledger를 맡고 washer_done이 남는다
	day = _real_morning(6, flags6)
	_take(day, _lost())
	day.proceed()
	_expect(errs, day.decline() and _stem(day.current_commission()) == "washer_ledger", "(나) 둘째를 돌려보낸 뒤의 손님 %s" % _stem(day.current_commission()))
	_take(day, _calm())
	day.proceed()
	after = JSON.parse_string(JSON.stringify(day.saved_state()))
	after_flags = (after as Dictionary).get("flags", []) if after is Dictionary else []
	_expect(errs, after_flags.has("washer_done"), "(나) washer_done이 안 남음 %s" % str(after_flags))
	# (다) 7일차 sided_baker 갈래 — after_baker에서 져도 셋째까지 간다
	var baker_flags: Array = []
	for flag in _flags_before(7):
		if flag != "sided_hatter":
			baker_flags.append(flag)
	baker_flags.append("sided_baker")
	day = _real_morning(7, baker_flags)
	_expect(errs, _stem(day.current_commission()) == "after_baker", "(다) 7일차 첫 손님 %s (기대 after_baker)" % _stem(day.current_commission()))
	_take(day, _lost())
	_expect(errs, day.last_result()["injured"] and int(day.last_result()["duel_cost"]) == 0, "(다) after_baker의 패배가 결투를 줄임")
	day.proceed()
	_take(day, _calm())
	day.proceed()
	_expect(errs, day.phase == P.COUNTER and day.accept(), "(다) 셋째 손님까지 가지 못함")
	# (라) 4일차 — 대련에서 져도 그날의 결투가 셋이다
	day = _real_morning(4, _flags_before(4))
	_expect(errs, _stem(day.current_commission()) == "spar", "(라) 4일차 첫 손님 %s (기대 spar)" % _stem(day.current_commission()))
	_take(day, _lost())
	_expect(errs, int(day.last_result()["duel_cost"]) == 0, "(라) 대련의 패배가 결투를 줄임")
	_to_closing(day, _calm())
	_expect(errs, day.results.size() == 3, "(라) 4일차의 결투 %d (기대 3)" % day.results.size())
	# (마) 1일차 — 첫 피에서 지고 깃털을 맡으면 져 주기 손님을 못 만난다
	day = _real_morning(1, [])
	var met: Array[String] = []
	guard = 0
	first_pass = true
	while day.phase != P.CLOSING and guard < 20:
		if day.phase == P.COUNTER:
			met.append(_stem(day.current_commission()))
			_take(day, _lost() if first_pass else _calm())
			first_pass = false
		elif day.phase == P.SETTLEMENT:
			day.proceed()
		guard += 1
	_expect(errs, met == ["first_blood", "feather_cut"], "(마) 1일차에 만난 손님 %s (기대 first_blood · feather_cut)" % str(met))
	_expect(errs, int(day.closing_summary()["missed"]) == 1 and int(day.closing_summary()["duels_lost"]) == 1, "(마) 폐점의 못 만난 손님 %s · 잃은 %s (기대 1 · 1)" % [str(day.closing_summary().get("missed")), str(day.closing_summary().get("duels_lost"))])
	# (바) 별 1~5, 모든 날 — 다친 날의 결투가 2 이상
	var rules := load(REPUTATION_PATH) as ReputationRules
	for stars in range(1, rules.max_stars() + 1):
		var rep := -1
		for value in range(0, 60):
			if rules.stars(rules.clamp_value(value)) == stars:
				rep = rules.clamp_value(value)
				break
		if rep < 0:
			continue
		for n in range(1, 8):
			day = _real_morning(n, _flags_before(n), rep)
			guard = 0
			while day.phase != P.CLOSING and guard < 40:
				if day.phase == P.COUNTER:
					_take(day, _lost())
				elif day.phase == P.SETTLEMENT:
					day.proceed()
				guard += 1
			_expect(errs, day.results.size() >= 2, "(바) 별 %d · %d일차에 다치는 날의 결투가 %d" % [stars, n, day.results.size()])
	return _ok(errs)
