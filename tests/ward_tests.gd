extends RefCounted
## T310~T314: 부상의 결투 감소를 막는 물건과 새 가게의 밑천(계획 R03c, 결정 1235~1261).
## 손으로 만든 규칙은 막는 수를 직접 적는다(데이터를 바꿔도 셈이 흔들리지 않게). 실제 값은 T310 · T313 · T314와 스모크가 .tres에서 읽는다.
## 화면은 붙인 뒤 글과 자리만 읽는다(동기 테스트라 줄바꿈 글은 놓이기 전이다 — 너비는 글꼴로 잰다).

const Session := preload("res://scripts/game_session.gd")
const Ui := preload("res://scripts/day_ui.gd")
const Counter := preload("res://scripts/commission/counter.gd")
const Settlement := preload("res://scripts/economy/settlement.gd")
const Closing := preload("res://scripts/economy/closing.gd")
const Inj := preload("res://tests/injury_tests.gd")

const ECONOMY_PATH := "res://data/economy_rules.tres"
const CATALOG_PATH := "res://data/upgrade_catalog.tres"
const COMMISSION_DIR := "res://data/commissions"
const DAY_PATH := "res://data/days/day_01.tres"
const REPUTATION_PATH := "res://data/reputation_rules.tres"
const WARD_PROPERTY := &"injury_duel_wards"
const EVENT_FLAG := "event.injury_duel_lost"
## 장부 패널의 글 칸 너비: 패널 830 − 좌우 여백 22 둘.
const LEDGER_TEXT_WIDTH := 786.0

var _tree: SceneTree
var _inj := Inj.new()


func list(tree: SceneTree) -> Array:
	_tree = tree
	_inj.list(tree)
	return [
		{"id": "T310", "name": "칸과 데이터: 규칙의 칸 · 잠금 칸 · 물건 · 목록의 자리 · 물건 넷 그대로 · 의뢰의 표시와 부딪히지 않음", "fn": t310_data},
		{"id": "T311", "name": "셈: 막는 수, 걸리는 부상에만, 다음 날, 산 날, 줄의 차례, 저장, 열림", "fn": t311_count},
		{"id": "T312", "name": "화면: 카운터의 세 꼴 · WardNote, 정산의 꼬리, 폐점의 새 물건 줄과 '새로 들어왔다'", "fn": t312_screens},
		{"id": "T313", "name": "실제 가게 · 일정: 1일차는 못 막고 2일차부터 막는다, 6일차 줄, 다섯을 다 가진 규칙", "fn": t313_real},
		{"id": "T314", "name": "밑천: 새 가게의 소지금, 가장 나쁜 1일차, 한 판 지고 기본 보수면 산다, 이어 하기는 그대로", "fn": t314_capital},
	]


func cleanup() -> void:
	_inj.cleanup()
	_inj = null
	_tree = null


# ================================================================ 도우미

func _ok(errs: Array[String]) -> String:
	return "OK" if errs.is_empty() else " / ".join(errs)


func _expect(errs: Array[String], cond: bool, msg: String) -> void:
	if not cond:
		errs.append(msg)


## 손으로 만든 규칙: 표 · 결투 수 · 막는 수.
func _wrules(table: Array, duels := 3, wards := 0) -> EconomyRules:
	var rules := _inj.call("_rules", table, duels) as EconomyRules
	rules.injury_duel_wards = wards
	return rules


func _fixeds(count: int) -> Array:
	return _inj.call("_fixeds", count)


func _fixed(client: String) -> Commission:
	return _inj.call("_fixed", client) as Commission


func _with(condition: CommissionCondition, client: String) -> Commission:
	return _inj.call("_with", condition, client) as Commission


func _hand_day(rules: EconomyRules, list_of: Array, catalog: UpgradeCatalog = null) -> DayState:
	return DayState.new(rules, _inj.call("_data", list_of) as DayData, catalog)


func _lost() -> DuelRecord:
	return _inj.call("_lost") as DuelRecord


func _calm() -> DuelRecord:
	return _inj.call("_calm") as DuelRecord


func _take(day: DayState, record: DuelRecord) -> bool:
	return _inj.call("_take", day, record)


func _to_closing(day: DayState, record_for_rest: DuelRecord = null) -> void:
	_inj.call("_to_closing", day, record_for_rest)


func _real_day() -> DayState:
	return _inj.call("_real_day") as DayState


func _flags_before(day_number: int) -> Array:
	return _inj.call("_flags_before", day_number)


func _stem(commission: Commission) -> String:
	return _inj.call("_stem", commission)


func _spawn(path: String, day: DayState) -> Node:
	return _inj.call("_spawn", path, day) as Node


func _label(screen: Node, node_name: String) -> Label:
	return screen.find_child(node_name, true, false) as Label


func _text_width(label: Control, text: String, font_size: int) -> float:
	return label.get_theme_font("font").get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, font_size).x


func _text_rect(node: Control) -> Rect2:
	return _inj.call("_text_rect", node)


func _boxes_ok(errs: Array[String], counter: Node, tag: String) -> void:
	_inj.call("_counter_boxes_ok", errs, counter, tag)


func _injury_label(screen: Node) -> Label:
	return _inj.call("_injury_label", screen) as Label


## 목록에서 막는 물건.
func _ward() -> UpgradeData:
	var catalog := load(CATALOG_PATH) as UpgradeCatalog
	for item in catalog.upgrades:
		if item.property == WARD_PROPERTY:
			return item
	return null


func _list_count() -> int:
	return (load(CATALOG_PATH) as UpgradeCatalog).upgrades.size()


## 잠김 칸 셋(unlock_flag · unlock_any · requires_owned)이 모두 빈 물건의 수.
func _open_count() -> int:
	var count := 0
	for item in (load(CATALOG_PATH) as UpgradeCatalog).upgrades:
		if item.unlock_flag == "" and item.unlock_any.is_empty() and item.requires_owned == &"":
			count += 1
	return count


## 부상 표시로 잠긴 물건의 id를 목록 차례로.
func _marked_ids() -> Array:
	var ids: Array = []
	for item in (load(CATALOG_PATH) as UpgradeCatalog).upgrades:
		if item.unlock_flag == EVENT_FLAG:
			ids.append(item.id)
	return ids


## 막는 물건의 양의 합.
func _ward_sum() -> int:
	var total := 0
	for item in (load(CATALOG_PATH) as UpgradeCatalog).upgrades:
		if item.property == WARD_PROPERTY:
			total += int(item.amount)
	return total


## 손으로 만든 막는 물건(양 1). unlock이 비면 늘 선다.
func _ward_item(item_id: StringName, unlock := "") -> UpgradeData:
	var item := UpgradeData.new()
	item.id = item_id
	item.display_name = "테스트 %s" % item_id
	item.description = "테스트용"
	item.price = 50
	item.target = UpgradeData.Target.ECONOMY
	item.property = WARD_PROPERTY
	item.amount = 1.0
	item.unlock_flag = unlock
	return item


func _catalog_of(items: Array) -> UpgradeCatalog:
	var typed: Array[UpgradeData] = []
	for item in items:
		typed.append(item as UpgradeData)
	var catalog := UpgradeCatalog.new()
	catalog.upgrades = typed
	return catalog


## 실제 규칙·일정·목록의 n일차 아침. 소지금은 999, 가진 것과 표시는 받은 대로다.
func _real_owning(day_number: int, flags_value: Array, owned_ids: Array, reputation := 20) -> DayState:
	var day := _real_day()
	day.restore({"version": DayState.SAVE_VERSION, "day": day_number, "money": 999, "owned": owned_ids,
		"reputation": reputation, "dice_seed": 7, "flags": flags_value})
	return day


## 맡아서 지고, 그 판이 정산의 꼬리 조건(막기 전의 대가로)과 같은 duel_bites를 싣는지 본다(⑫).
func _lose(errs: Array[String], day: DayState, tag: String) -> Dictionary:
	_expect(errs, day.accept() and day.finish_duel(_lost()), "%s 맡기 · 끝내기 실패" % tag)
	var result := day.last_result()
	var warded := int(result.get("duel_warded", 0))
	var raw := int(result.get("duel_cost", 0)) + warded
	var tail := raw > 0 and day.waiting_count() > day.duels_left() - warded
	_expect(errs, bool(result.get("duel_bites", false)) == tail,
		"⑫ %s duel_bites %s (정산의 꼬리 조건 %s)" % [tag, str(result.get("duel_bites")), str(tail)])
	return result


func _flag_of(commission: Commission, flag: String) -> Commission:
	commission.sets_flags = PackedStringArray([flag])
	return commission


# ================================================================ T310

func t310_data() -> String:
	var errs: Array[String] = []
	_expect(errs, EconomyRules.new().injury_duel_wards == 0, "스크립트 기본의 막는 수가 0이 아님")
	_expect(errs, (load(ECONOMY_PATH) as EconomyRules).injury_duel_wards == 0, "data/economy_rules.tres의 막는 수가 0이 아님(물건이 더한다)")
	_expect(errs, UpgradeData.new().unlock_flag == "", "UpgradeData의 잠금 칸 기본이 빈 글이 아님")
	var catalog := load(CATALOG_PATH) as UpgradeCatalog
	_expect(errs, catalog.upgrades.size() == 17, "목록의 물건 %d개 (기대 17)" % catalog.upgrades.size())
	var found: Array[UpgradeData] = []
	for item in catalog.upgrades:
		if item.property == WARD_PROPERTY:
			found.append(item)
	_expect(errs, found.size() == 2, "막는 물건 %d개 (기대 2 — 붕대 · 낙법)" % found.size())
	_expect(errs, catalog.upgrades.find(_ward()) == 1 and String(_ward().id) == "injury_ward", "붕대가 목록의 둘째 자리가 아님(결정 1241)")
	for ward in found:
		_expect(errs, ward.target == UpgradeData.Target.ECONOMY, "막는 물건의 대상이 경제 규칙이 아님")
		_expect(errs, ward.amount >= 1.0 and is_equal_approx(ward.amount, roundf(ward.amount)), "양 %s (1 이상의 정수여야 함)" % str(ward.amount))
		_expect(errs, ward.price > 0 and ward.display_name != "" and ward.description != "", "값 · 이름 · 설명이 비었음")
		_expect(errs, ward.resource_path.begins_with("res://data/upgrades/"), "data/upgrades/의 파일이 아님")
		_expect(errs, ward.unlock_flag == EVENT_FLAG, "잠금 칸 '%s' (기대 %s)" % [ward.unlock_flag, EVENT_FLAG])
		_expect(errs, DayState.INJURY_LOST_FLAG == EVENT_FLAG, "DayState의 표시 상수가 %s" % DayState.INJURY_LOST_FLAG)
	_expect(errs, found.size() == 2 and not found.has(catalog.upgrades.back()) and catalog.upgrades.back().resource_path.ends_with("fencing_manual.tres"),
		"목록의 끝이 검술 교본이 아님(결정 415 · 1241)")
	# 부상 표시 밖의 물건 열다섯(108이 2막 물건 넷을 더함): 부상 잠금 없음, 값과 양(옛 넷은 결정 1240 그대로)
	var want := {"medicine_box": [30, -10.0], "parlor_chair": [60, 30.0], "padded_vest": [90, 1.0], "fencing_manual": [120, 0.15],
		"master_lessons": [600, 5.0], "rent_deal": [1500, -10.0], "signboard": [3500, 10.0], "fine_rapier": [9500, 20.0], "parlor_flowers": [15, 40.0],
		"apprentice_hire": [1500, 2.0], "apprentice_drill": [1000, 20.0],
		"court_record": [15, 20.0], "shop_deed": [40000, -50.0], "apprentice_second": [2000, 1.0], "apprentice_lodging": [1500, -2.0]}
	for item in catalog.upgrades:
		if item.property == WARD_PROPERTY:
			continue
		var label := String(item.id)
		_expect(errs, item.unlock_flag == "", "[%s] 잠금 칸이 비어 있지 않음" % label)
		_expect(errs, want.has(label), "[%s] 알려진 열다섯이 아님" % label)
		if want.has(label):
			_expect(errs, item.price == int(want[label][0]) and is_equal_approx(item.amount, float(want[label][1])),
				"[%s] 값 %d · 양 %s (기대 %s)" % [label, item.price, str(item.amount), str(want[label])])
	# 의뢰의 표시와 부딪히지 않는다: event.로 시작하는 글을 쓰는 의뢰가 없다(결정 1260)
	var all := CommissionLibrary.load_tree(COMMISSION_DIR)
	_expect(errs, all.size() >= 20, "훑은 의뢰가 너무 적음 %d" % all.size())
	for commission in all:
		for flag in commission.sets_flags + commission.requires_flags + commission.excluded_flags:
			_expect(errs, not flag.begins_with("event."), "%s가 event.로 시작하는 글 %s를 씀" % [_stem(commission), flag])
	return _ok(errs)


# ================================================================ T311

func t311_count() -> String:
	var errs: Array[String] = []
	var P := DayState.Phase
	# ① 막는 수 1 · 첫 판 부상(손님 다섯)
	var day := _hand_day(_wrules([1], 3, 1), _fixeds(5))
	var guests := day.commission_count()
	var tomorrow := day.tomorrow_guests()
	_expect(errs, day.injury_wards_left() == 1, "① 아침의 남은 막는 수 %d (기대 1)" % day.injury_wards_left())
	var result := _lose(errs, day, "①")
	_expect(errs, bool(result["duel_bites"]) and int(result["duel_cost"]) == 0 and int(result["duel_warded"]) == 1 and bool(result["injured"]) and int(result["medical_fee"]) == 20,
		"① bites %s · cost %s · warded %s · 치료비 %s (기대 참 · 0 · 1 · 20)" % [str(result.get("duel_bites")), str(result.get("duel_cost")), str(result.get("duel_warded")), str(result.get("medical_fee"))])
	_expect(errs, day.duels_left() == 2 and day.duels_lost() == 0 and day.injury_wards_left() == 0,
		"① 남은 %d · 잃은 %d · 남은 막는 수 %d (기대 2 · 0 · 0)" % [day.duels_left(), day.duels_lost(), day.injury_wards_left()])
	_expect(errs, day.commission_count() == guests and day.tomorrow_guests() == tomorrow, "⑨ 막기가 손님 수를 건드림")
	# ② 이어서 둘째 판 부상 → 막는 수가 없어 대가가 선다
	day.proceed()
	result = _lose(errs, day, "②")
	_expect(errs, int(result["duel_cost"]) == 1 and int(result["duel_warded"]) == 0 and bool(result["duel_bites"]),
		"② 둘째 판 cost %s · warded %s (기대 1 · 0)" % [str(result.get("duel_cost")), str(result.get("duel_warded"))])
	day.proceed()
	var summary := day.closing_summary()
	_expect(errs, day.phase == P.CLOSING and int(summary["duels"]) == 2 and int(summary["duels_lost"]) == 1 and int(summary["missed"]) == 3,
		"② 폐점 결투 %s · 잃은 %s · 못 만난 %s (기대 2 · 1 · 3)" % [str(summary.get("duels")), str(summary.get("duels_lost")), str(summary.get("missed"))])
	# ③ 져 주기 · 대련의 패배와 마지막 판의 부상은 막는 수를 쓰지 않는다
	for spare_condition: CommissionCondition in [ThrowUndetectedCondition.new(), SparCondition.new()]:
		var list_of := _fixeds(5)
		list_of[0] = _with(spare_condition, "줄이지 않는 손님")
		day = _hand_day(_wrules([1], 3, 1), list_of)
		result = _lose(errs, day, "③ 줄이지 않는 판")
		_expect(errs, int(result["duel_warded"]) == 0 and int(result["duel_cost"]) == 0 and not bool(result["duel_bites"]) and day.injury_wards_left() == 1,
			"③ 줄이지 않는 판의 warded %s · cost %s · 남은 막는 수 %d (기대 0 · 0 · 1)" % [str(result.get("duel_warded")), str(result.get("duel_cost")), day.injury_wards_left()])
	day = _hand_day(_wrules([1], 3, 1), _fixeds(5))
	for i in 2:
		_take(day, _calm())
		day.proceed()
	result = _lose(errs, day, "③ 마지막 판")
	_expect(errs, int(result["duel_warded"]) == 0 and int(result["duel_cost"]) == 0 and not bool(result["duel_bites"]) and day.injury_wards_left() == 1,
		"③ 마지막 판의 warded %s · cost %s (기대 0 · 0)" % [str(result.get("duel_warded")), str(result.get("duel_cost"))])
	# ④ 막는 수 0 → T301 ①의 수 그대로
	day = _hand_day(_wrules([1]), _fixeds(5))
	result = _lose(errs, day, "④")
	_expect(errs, int(result["duel_cost"]) == 1 and int(result["duel_warded"]) == 0 and bool(result["duel_bites"]) and day.duels_left() == 1 and day.duels_lost() == 1,
		"④ 막는 수 0의 cost %s · warded %s · 남은 %d (기대 1 · 0 · 1)" % [str(result.get("duel_cost")), str(result.get("duel_warded")), day.duels_left()])
	# ⑤ 막는 수 2 · 결투 수 4 · 손님 여섯 → 두 번 막고 셋째는 대가
	day = _hand_day(_wrules([1], 4, 2), _fixeds(6))
	for i in 2:
		result = _lose(errs, day, "⑤ %d째" % (i + 1))
		_expect(errs, int(result["duel_warded"]) == 1 and int(result["duel_cost"]) == 0, "⑤ %d째 판의 warded %s · cost %s (기대 1 · 0)" % [i + 1, str(result.get("duel_warded")), str(result.get("duel_cost"))])
		day.proceed()
	_expect(errs, day.duels_left() == 2 and day.injury_wards_left() == 0, "⑤ 두 번 막은 뒤 남은 결투 %d · 막는 수 %d (기대 2 · 0)" % [day.duels_left(), day.injury_wards_left()])
	result = _lose(errs, day, "⑤ 셋째")
	_expect(errs, int(result["duel_cost"]) == 1 and int(result["duel_warded"]) == 0, "⑤ 셋째 판의 cost %s · warded %s (기대 1 · 0)" % [str(result.get("duel_cost")), str(result.get("duel_warded"))])
	# ⑥ 다음 날 다시 한 번
	day = _hand_day(_wrules([1], 3, 1), _fixeds(5))
	_lose(errs, day, "⑥ 첫날")
	_to_closing(day, _calm())
	_expect(errs, day.phase == P.CLOSING and day.next_day() and day.injury_wards_left() == 1, "⑥ 다음 날의 남은 막는 수 %d (기대 1)" % day.injury_wards_left())
	result = _lose(errs, day, "⑥ 다음 날")
	_expect(errs, int(result["duel_warded"]) == 1 and day.duels_left() == 2, "⑥ 다음 날 첫 판의 warded %s (기대 1)" % str(result.get("duel_warded")))
	# ⑦ 폐점에서 산 그날의 결과는 바뀌지 않고 다음 날의 첫 부상부터 막는다
	var item := _ward_item(&"ward_hand")
	day = _hand_day(_wrules([1]), _fixeds(5), _catalog_of([item]))
	_lose(errs, day, "⑦ 첫날")
	_to_closing(day, _calm())
	var costs_before: Array[int] = []
	for entry in day.results:
		costs_before.append(int(entry["duel_cost"]))
	day.money = 500
	_expect(errs, day.can_buy(item) and day.buy(item), "⑦ 폐점에서 물건을 사지 못함")
	var costs_after: Array[int] = []
	for entry in day.results:
		costs_after.append(int(entry["duel_cost"]))
	_expect(errs, costs_before == costs_after and costs_before[0] == 1, "⑦ 산 뒤 그날의 duel_cost가 바뀜 %s → %s" % [str(costs_before), str(costs_after)])
	_expect(errs, day.next_day() and day.injury_wards_left() == 1, "⑦ 다음 날의 남은 막는 수 %d (기대 1)" % day.injury_wards_left())
	result = _lose(errs, day, "⑦ 다음 날")
	_expect(errs, int(result["duel_warded"]) == 1 and int(result["duel_cost"]) == 0, "⑦ 산 다음 날 첫 부상이 막히지 않음")
	# ⑧ 막힌 날은 줄의 차례대로 만난다(셋째가 플래그를 남기는 고정 의뢰)
	var list_a := _fixeds(5)
	list_a[2] = _flag_of(_fixed("셋째"), "third_met")
	day = _hand_day(_wrules([1], 3, 1), list_a)
	var met: Array[String] = []
	_lose(errs, day, "⑧ A 첫 판")
	day.proceed()
	for i in 2:
		met.append(day.current_commission().client_name)
		_take(day, _calm())
		day.proceed()
	_expect(errs, met == ["손님2", "셋째"] and day.flags.has("third_met"), "⑧ 막은 날의 차례 %s · third_met %s (기대 손님2 · 셋째 · 참)" % [str(met), str(day.flags.has("third_met"))])
	var list_b := _fixeds(5)
	list_b[2] = _flag_of(_fixed("셋째"), "third_met")
	day = _hand_day(_wrules([1], 3, 1), list_b)
	_lose(errs, day, "⑧ B 첫 판")
	day.proceed()
	_lose(errs, day, "⑧ B 둘째 판")
	day.proceed()
	_expect(errs, day.phase == P.CLOSING and not day.flags.has("third_met"), "⑧ 막고도 둘째에서 또 다쳤는데 셋째를 만남")
	# ⑩ 저장: 열쇠 일곱, owned에 id, 되돌린 다음 날 막는 수가 다시 물건의 양
	var ward := _ward()
	day = _real_owning(2, [EVENT_FLAG], [String(ward.id)])
	_expect(errs, day.injury_wards_left() == int(ward.amount), "⑩ 물건을 가진 아침의 막는 수 %d (기대 %d)" % [day.injury_wards_left(), int(ward.amount)])
	_lose(errs, day, "⑩ 실제 2일차")
	_to_closing(day, _calm())
	var saved := day.saved_state()
	var keys := saved.keys()
	keys.sort()
	var want_keys := ["day", "dice_seed", "flags", "money", "owned", "reputation", "version"]
	_expect(errs, keys == want_keys, "⑩ 저장의 열쇠 %s (기대 %s)" % [str(keys), str(want_keys)])
	_expect(errs, (saved.get("owned", []) as Array).has(String(ward.id)), "⑩ owned에 물건의 id가 없음")
	var loaded: Variant = JSON.parse_string(JSON.stringify(saved))
	var next := _real_day()
	_expect(errs, loaded is Dictionary and next.restore(loaded as Dictionary), "⑩ JSON을 지난 저장을 읽지 못함")
	_expect(errs, next.owns(ward) and next.injury_wards_left() == int(ward.amount), "⑩ 되돌린 다음 날의 막는 수 %d (기대 %d)" % [next.injury_wards_left(), int(ward.amount)])
	# ⑪ 걸리지 않는 부상: 손님 셋 · 첫 손님을 돌려보낸 뒤 둘째에서 부상
	day = _hand_day(_wrules([1], 3, 1), _fixeds(3))
	day.decline()
	result = _lose(errs, day, "⑪ 손님 셋")
	_expect(errs, not bool(result["duel_bites"]) and int(result["duel_cost"]) == 1 and int(result["duel_warded"]) == 0 and day.injury_wards_left() == 1,
		"⑪ 걸리지 않는 부상: bites %s · cost %s · warded %s · 남은 막는 수 %d (기대 거짓 · 1 · 0 · 1)" % [str(result.get("duel_bites")), str(result.get("duel_cost")), str(result.get("duel_warded")), day.injury_wards_left()])
	# 결투 수 4 · 손님 넷 · 첫 손님을 돌려보낸 뒤 둘째에서 부상(쓰이지 않음) → 셋째에서 부상(막힘)
	day = _hand_day(_wrules([1], 4, 1), _fixeds(4))
	day.decline()
	result = _lose(errs, day, "⑪ 결투 넷 둘째")
	_expect(errs, not bool(result["duel_bites"]) and int(result["duel_warded"]) == 0 and int(result["duel_cost"]) == 1 and day.injury_wards_left() == 1,
		"⑪ 결투 넷의 둘째 판: bites %s · warded %s · cost %s (기대 거짓 · 0 · 1)" % [str(result.get("duel_bites")), str(result.get("duel_warded")), str(result.get("duel_cost"))])
	day.proceed()
	result = _lose(errs, day, "⑪ 결투 넷 셋째")
	_expect(errs, bool(result["duel_bites"]) and int(result["duel_warded"]) == 1 and int(result["duel_cost"]) == 0,
		"⑪ 결투 넷의 셋째 판: bites %s · warded %s · cost %s (기대 참 · 1 · 0)" % [str(result.get("duel_bites")), str(result.get("duel_warded")), str(result.get("duel_cost"))])
	# ⑬ 열림
	_check_unlock(errs)
	return _ok(errs)


## ⑬: 잠긴 손 물건의 열림. 규칙은 표 [1], 물건은 막는 양 1이고 잠금 글은 표시다.
func _check_unlock(errs: Array[String]) -> void:
	var locked := _ward_item(&"ward_locked", EVENT_FLAG)
	var never := _ward_item(&"ward_never", "other.never")
	var open := _ward_item(&"ward_open")
	var catalog := _catalog_of([open, locked, never])
	# 표시가 없는 날: 잠긴 것은 보이지 않고 살 수 없다
	var day := _hand_day(_wrules([1]), _fixeds(5), catalog)
	_expect(errs, day.is_unlocked(open) and not day.is_unlocked(locked) and not day.is_unlocked(never), "⑬ 시작의 열림: 빈 잠금 참 · 나머지 거짓이어야 함")
	_expect(errs, day.shop_upgrades() == [open], "⑬ 시작의 가게가 열린 물건 하나가 아님")
	_to_closing(day, _calm())
	day.money = 999
	_expect(errs, not day.flags.has(EVENT_FLAG) and not day.is_unlocked(locked) and not day.can_buy(locked) and day.can_buy(open),
		"⑬ 다치지 않은 날의 폐점에 표시 %s · 잠긴 물건을 살 수 있음 %s" % [str(day.flags.has(EVENT_FLAG)), str(day.can_buy(locked))])
	# 걸리는 부상으로 결투를 잃은 날의 폐점에서 선다
	day = _hand_day(_wrules([1]), _fixeds(5), catalog)
	_lose(errs, day, "⑬ 걸린 날")
	_to_closing(day, _calm())
	day.money = 999
	_expect(errs, day.flags.has(EVENT_FLAG) and day.is_unlocked(locked) and day.unlocked_today() == [&"ward_locked"] and day.can_buy(locked) and not day.can_buy(never),
		"⑬ 걸린 날의 폐점: 표시 %s · 오늘 열린 %s · 살 수 있음 %s" % [str(day.flags.has(EVENT_FLAG)), str(day.unlocked_today()), str(day.can_buy(locked))])
	_expect(errs, day.shop_upgrades() == [open, locked], "⑬ 걸린 날의 가게의 차례 %s" % str(day.shop_upgrades()))
	# 저장을 지나도 열려 있다(열쇠 일곱)
	var saved := day.saved_state()
	var keys := saved.keys()
	keys.sort()
	_expect(errs, keys == ["day", "dice_seed", "flags", "money", "owned", "reputation", "version"], "⑬ 저장의 열쇠 %s" % str(keys))
	var loaded: Variant = JSON.parse_string(JSON.stringify(saved))
	var restored := _hand_day(_wrules([1]), _fixeds(5), catalog)
	_expect(errs, loaded is Dictionary and restored.restore(loaded as Dictionary) and restored.is_unlocked(locked), "⑬ 되돌린 뒤 열려 있지 않음")
	# 다음 날의 폐점: 오늘 열린 것은 비고 여전히 열려 있다
	day.next_day()
	_to_closing(day, _calm())
	_expect(errs, day.unlocked_today().is_empty() and day.is_unlocked(locked) and day.shop_upgrades() == [open, locked],
		"⑬ 다음 날의 폐점: 오늘 열린 %s · 열림 %s" % [str(day.unlocked_today()), str(day.is_unlocked(locked))])
	# 손님을 못 만나지는 않았지만 걸린 날(손님 셋 · 첫 판 부상 · 둘째를 돌려보내고 셋째를 맡음)
	day = _hand_day(_wrules([1]), _fixeds(3), catalog)
	_lose(errs, day, "⑬ 못 만나지 않은 걸린 날")
	day.proceed()
	day.decline()
	_take(day, _calm())
	day.proceed()
	_expect(errs, day.phase == DayState.Phase.CLOSING and int(day.closing_summary()["missed"]) == 0 and day.flags.has(EVENT_FLAG),
		"⑬ 손님을 다 만난 걸린 날에 표시가 서지 않음 (못 만난 %s)" % str(day.closing_summary().get("missed")))
	# 표시가 서지 않는 날: 걸리지 않는 부상 · 져 주기 · 물건이 막은 날 · 끈 표
	day = _hand_day(_wrules([1]), _fixeds(3), catalog)
	day.decline()
	_lose(errs, day, "⑬ 걸리지 않는 부상")
	_to_closing(day, _calm())
	_expect(errs, not day.flags.has(EVENT_FLAG), "⑬ 걸리지 않는 부상만 있던 날에 표시가 섬")
	var spared_list := _fixeds(5)
	spared_list[0] = _with(ThrowUndetectedCondition.new(), "져 주기 손님")
	day = _hand_day(_wrules([1]), spared_list, catalog)
	_lose(errs, day, "⑬ 져 주기")
	_to_closing(day, _calm())
	_expect(errs, not day.flags.has(EVENT_FLAG), "⑬ 져 주기로만 다친 날에 표시가 섬")
	day = _hand_day(_wrules([1], 3, 1), _fixeds(5), catalog)
	_lose(errs, day, "⑬ 막은 날")
	_to_closing(day, _calm())
	_expect(errs, not day.flags.has(EVENT_FLAG), "⑬ 물건이 막은 날에 표시가 섬")
	day = _hand_day(_wrules([]), _fixeds(5), catalog)
	for i in 3:
		_lose(errs, day, "⑬ 끈 표")
		day.proceed()
	_expect(errs, not day.flags.has(EVENT_FLAG), "⑬ 끈 표의 날에 표시가 섬")
	# 잠금이 빈 물건은 늘 열려 있고, 잠긴 물건을 이미 가진 저장을 되돌리면 그 효과가 난다
	var held := _hand_day(_wrules([1]), _fixeds(5), catalog)
	_expect(errs, held.restore({"version": DayState.SAVE_VERSION, "day": 3, "money": 0, "owned": ["ward_locked"], "reputation": 0, "dice_seed": 1, "flags": []}),
		"⑬ 잠긴 물건을 가진 저장을 읽지 못함")
	_expect(errs, held.owns(locked) and not held.is_unlocked(locked) and held.injury_wards_left() == 1, "⑬ 잠긴 채 가진 물건의 효과 %d (기대 1)" % held.injury_wards_left())


# ================================================================ T312

## 카운터가 선 뒤의 AcceptNote 글. 없으면 빈 글.
func _accept_text(counter: Node) -> String:
	var note := _label(counter, "AcceptNote")
	return note.text if note != null else ""


func t312_screens() -> String:
	var errs: Array[String] = []
	var risk: String = Counter.INJURY_RISK_NOTE
	var spared: String = Counter.INJURY_SPARED_NOTE
	var warded_note: String = Counter.INJURY_WARDED_NOTE
	var reputation := load(REPUTATION_PATH) as ReputationRules
	# 가진 날의 첫 카운터: 막아 준다
	var day := _hand_day(_wrules([1], 3, 1), _fixeds(5))
	var counter := _spawn(Session.COUNTER_PATH, day)
	_expect(errs, _accept_text(counter) == warded_note, "가진 날의 AcceptNote '%s'" % _accept_text(counter))
	var accept := _label(counter, "AcceptNote")
	_expect(errs, accept != null and accept.get_theme_color("font_color") == Ui.ON_WOOD, "AcceptNote가 양피지 색이 아님")
	_boxes_ok(errs, counter, "[가진 날 첫 카운터]")
	_expect(errs, _label(counter, "WardNote") == null, "첫 카운터에 WardNote가 있음")
	counter.free()
	# 줄이지 않는 의뢰가 첫 손님: R03의 글 그대로
	var spare_list := _fixeds(5)
	spare_list[0] = _with(ThrowUndetectedCondition.new(), "줄이지 않는 손님")
	counter = _spawn(Session.COUNTER_PATH, _hand_day(_wrules([1], 3, 1), spare_list))
	_expect(errs, _accept_text(counter) == spared, "줄이지 않는 의뢰의 AcceptNote '%s'" % _accept_text(counter))
	counter.free()
	# 물건 없는 날: R03의 글, 새 글 0
	counter = _spawn(Session.COUNTER_PATH, _hand_day(_wrules([1]), _fixeds(5)))
	_expect(errs, _accept_text(counter) == risk and _label(counter, "WardNote") == null, "물건 없는 날의 AcceptNote '%s' (기대 R03의 글)" % _accept_text(counter))
	counter.free()
	# 첫 판을 막은 뒤: WardNote(남은 막는 수 0이면 줄표 뒤가 붙는다), AcceptNote는 R03의 글로 돌아온다
	day = DayState.new(_wrules([1], 3, 1), _inj.call("_data", _fixeds(5)) as DayData, null, null, reputation)
	_take(day, _lost())
	var after_lost := day.last_result()
	_expect(errs, int(after_lost["duel_warded"]) == 1, "WardNote 전제: 첫 판이 막히지 않음")
	day.proceed()
	counter = _spawn(Session.COUNTER_PATH, day)
	var ward_note := _label(counter, "WardNote")
	_expect(errs, ward_note != null and ward_note.text == Counter.WARD_USED_NOTE + Counter.WARD_USED_TAIL, "쓴 뒤의 WardNote '%s'" % (ward_note.text if ward_note != null else "없음"))
	_expect(errs, _accept_text(counter) == risk, "쓴 뒤의 AcceptNote '%s' (기대 R03의 글)" % _accept_text(counter))
	_expect(errs, _label(counter, "InjuryNote") == null, "막은 날에 InjuryNote가 있음")
	_expect(errs, _label(counter, "Header") != null and _label(counter, "Header").text.contains("오늘 남은 결투 2"), "머리 줄의 남은 결투가 2가 아님")
	_boxes_ok(errs, counter, "[막은 뒤 카운터]")
	var rep_label := _label(counter, "ReputationLabel")
	_expect(errs, rep_label != null and ward_note != null and not _text_rect(ward_note).intersects(_text_rect(rep_label)), "④ WardNote가 평판 줄과 겹침")
	counter.free()
	# 막는 수가 남았으면 줄표 뒤를 뺀다
	day = _hand_day(_wrules([1], 3, 2), _fixeds(5))
	_take(day, _lost())
	day.proceed()
	counter = _spawn(Session.COUNTER_PATH, day)
	ward_note = _label(counter, "WardNote")
	_expect(errs, ward_note != null and ward_note.text == Counter.WARD_USED_NOTE, "막는 수가 남은 날의 WardNote '%s'" % (ward_note.text if ward_note != null else "없음"))
	_expect(errs, _accept_text(counter) == warded_note, "막는 수가 남은 날의 AcceptNote '%s'" % _accept_text(counter))
	counter.free()
	# 다른 줄이 있으면 WardNote는 숨는다: InjuryNote(둘째에서 또 다침) · 돌려보낸 손님의 한마디
	day = _hand_day(_wrules([1], 4, 1), _fixeds(6))
	_take(day, _lost())
	day.proceed()
	_take(day, _lost())
	day.proceed()
	counter = _spawn(Session.COUNTER_PATH, day)
	_expect(errs, _label(counter, "InjuryNote") != null and _label(counter, "WardNote") == null, "InjuryNote와 WardNote가 함께 서거나 InjuryNote가 없음")
	counter.free()
	var talk_list := _fixeds(5)
	talk_list[1] = _inj.call("_fixed", "말하는 손님", "다음에 또 오겠소")
	day = _hand_day(_wrules([1], 3, 1), talk_list)
	_take(day, _lost())
	day.proceed()
	day.decline()
	counter = _spawn(Session.COUNTER_PATH, day)
	_expect(errs, _label(counter, "DeclinedLine") != null and _label(counter, "WardNote") == null, "한마디가 있는데 WardNote가 섬")
	counter.free()
	# 걸리지 않는 부상(T311 ⑪의 첫 자리): 정산에 꼬리가 없고 다음 카운터에 WardNote가 없다
	day = _hand_day(_wrules([1], 3, 1), _fixeds(3))
	day.decline()
	_take(day, _lost())
	var settlement := _spawn(Session.SETTLEMENT_PATH, day)
	var label := _injury_label(settlement)
	_expect(errs, label != null and not label.text.ends_with(Settlement.WARD_TAIL) and not label.text.ends_with(Settlement.INJURY_TAIL),
		"걸리지 않는 부상의 정산에 꼬리가 있음 '%s'" % (label.text if label != null else "없음"))
	settlement.free()
	day.proceed()
	counter = _spawn(Session.COUNTER_PATH, day)
	_expect(errs, _label(counter, "WardNote") == null, "걸리지 않는 부상 뒤의 카운터에 WardNote가 있음")
	counter.free()
	# 정산: 막은 판에만 꼬리, 분모 1/3, MissedNote 없음, '치료비'는 부상 줄에만
	day = _hand_day(_wrules([1], 3, 1), _fixeds(5))
	_take(day, _lost())
	settlement = _spawn(Session.SETTLEMENT_PATH, day)
	label = _injury_label(settlement)
	_expect(errs, label != null and label.text.ends_with(Settlement.WARD_TAIL) and not label.text.ends_with(Settlement.INJURY_TAIL),
		"막은 판의 정산 꼬리 '%s'" % (label.text if label != null else "없음"))
	_expect(errs, Ui.all_text(settlement).contains("오늘의 결투 1/3 정산"), "막은 판 정산 머리 줄의 분모가 1/3이 아님")
	_expect(errs, _label(settlement, "MissedNote") == null, "막은 판의 정산에 MissedNote가 있음")
	_expect(errs, not Ui.all_text(settlement).replace(label.text if label != null else "", "").contains("치료비"), "정산의 새 글에 '치료비'가 더 있음(조건 ⑥)")
	# 조건 ③: 꼬리가 붙은 줄은 장부 패널의 글 칸 안에 한 줄로 든다(치료비가 세 자리여도)
	if label != null:
		for fee in [20, 99, 999]:
			var wide := "유효타를 맞았다 — 치료비 %d (가게를 닫을 때 낸다)%s" % [fee, Settlement.WARD_TAIL]
			_expect(errs, _text_width(label, wide, 18) <= LEDGER_TEXT_WIDTH, "치료비 %d의 막은 줄이 패널보다 넓다(%.0f > %.0f)" % [fee, _text_width(label, wide, 18), LEDGER_TEXT_WIDTH])
	settlement.free()
	# 물건 없는 날의 정산에는 막은 꼬리가 없다(조건 ⑤)
	day = _hand_day(_wrules([1]), _fixeds(5))
	_take(day, _lost())
	settlement = _spawn(Session.SETTLEMENT_PATH, day)
	var plain_text := Ui.all_text(settlement)
	_expect(errs, not plain_text.contains(Settlement.WARD_TAIL) and not plain_text.contains(Counter.WARD_USED_NOTE), "물건 없는 날의 정산에 새 글이 있음")
	settlement.free()
	_check_closing_screens(errs)
	return _ok(errs)


## 폐점: 열리기 전 넷 · 열린 폐점 다섯과 새 글 · 다음 날의 폐점 다섯과 새 글 없음.
func _check_closing_screens(errs: Array[String]) -> void:
	var catalog := load(CATALOG_PATH) as UpgradeCatalog
	var ward := _ward()
	var tail := Closing.NEW_ITEM_TAIL
	# 열리기 전
	var day := _real_owning(1, [], [])
	_to_closing(day, _calm())
	var closing := _spawn(Session.CLOSING_PATH, day)
	var buttons := closing.find_children("Buy_*", "Button", true, false)
	# R03d 결정 1270: 잠긴 물건도 줄로 서므로 목록 전부이고, 새 물건의 버튼은 꺼져 있고 잠긴 꼬리로 끝난다.
	var locked_button := closing.find_child("Buy_%s" % ward.id, true, false) as Button
	_expect(errs, buttons.size() == _list_count() and locked_button != null and locked_button.disabled and (closing.find_child("Desc_%s" % ward.id, true, false) as Label).text.begins_with(Closing.LOCKED_PREFIX),
		"열리기 전 가게의 Buy_ 버튼 %d개 · 새 물건의 버튼 %s (기대 목록 전부 · 꺼진 잠긴 줄)" % [buttons.size(), locked_button.text if locked_button != null else "없음"])
	closing.free()
	# 열린 폐점: 걸리는 부상으로 결투를 잃은 날
	day = _real_owning(1, [], [])
	_take(day, _lost())
	_to_closing(day, _calm())
	closing = _spawn(Session.CLOSING_PATH, day)
	buttons = closing.find_children("Buy_*", "Button", true, false)
	var names: Array[String] = []
	for button in buttons:
		names.append(String(button.name))
	var want_names: Array[String] = []
	# 탭의 VBox가 갈래마다 나뉘어 트리 차례는 갈래 차례 · 탭 안은 목록 차례다(결정 2668).
	for branch_key in Closing.BRANCH_TABS:
		for item in catalog.upgrades:
			if item.branch == branch_key:
				want_names.append("Buy_%s" % item.id)
	_expect(errs, names == want_names, "열린 폐점의 버튼 차례 %s (기대 %s)" % [str(names), str(want_names)])
	var ward_button := closing.find_child("Buy_%s" % ward.id, true, false) as Button
	_expect(errs, ward_button != null and ward_button.text.ends_with(tail) and ward_button.text.contains("값 %d" % ward.price), "새 물건의 글 '%s'" % (ward_button.text if ward_button != null else "없음"))
	# 같은 표시로 열리는 낙법 수련도 오늘 열린 물건이라 붙는다(결정 2666) — 그 밖의 물건에만 안 붙는다.
	var fresh_ids: Array = day.unlocked_today()
	var others_clean := true
	for button in buttons:
		var button_id := StringName(String(button.name).trim_prefix("Buy_"))
		if not fresh_ids.has(button_id) and (button as Button).text.contains(tail):
			others_clean = false
	_expect(errs, others_clean and fresh_ids.has(ward.id), "오늘 열린 물건 밖의 글에 '새로 들어왔다'가 붙음")
	# 조건 ⑦ · 설명 다섯이 한 줄(글꼴로 잰 너비)
	if ward_button != null:
		_expect(errs, ward_button.get_combined_minimum_size().x <= Closing.BUY_BUTTON_WIDTH, "새 물건의 버튼 글이 버튼보다 넓다(%.0f > %.0f)" % [ward_button.get_combined_minimum_size().x, Closing.BUY_BUTTON_WIDTH])
	var probe := _label(closing, "Money")
	for item in catalog.upgrades:
		if probe != null:
			_expect(errs, _text_width(probe, item.description, Closing.DESC_FONT_SIZE) <= Closing.DESC_WIDTH, "[%s] 설명이 한 줄보다 넓다(%.0f > %.0f)" % [item.id, _text_width(probe, item.description, Closing.DESC_FONT_SIZE), Closing.DESC_WIDTH])
	closing.free()
	# 다음 날의 폐점: 다섯 · 새 글 없음
	day.next_day()
	_to_closing(day, _calm())
	closing = _spawn(Session.CLOSING_PATH, day)
	buttons = closing.find_children("Buy_*", "Button", true, false)
	var any_tail := false
	for button in buttons:
		if (button as Button).text.contains(tail):
			any_tail = true
	_expect(errs, buttons.size() == _list_count() and not any_tail, "다음 날의 폐점: 버튼 %d개 · 새 글 %s (기대 목록 전부 · 없음)" % [buttons.size(), str(any_tail)])
	closing.free()


# ================================================================ T313

func t313_real() -> String:
	var errs: Array[String] = []
	var P := DayState.Phase
	var ward := _ward()
	# ① 새 가게의 1일차: 가진 것 0, 가게에 설 물건 넷, 첫 판 부상은 못 막는다
	var day := _real_day()
	_expect(errs, day.owned.is_empty() and day.shop_upgrades().size() == _open_count() and not day.flags.has(EVENT_FLAG),
		"① 새 가게의 가진 것 %d · 가게의 물건 %d · 표시 %s (기대 0 · %d · 없음)" % [day.owned.size(), day.shop_upgrades().size(), str(day.flags.has(EVENT_FLAG)), _open_count()])
	_take(day, _lost())
	_expect(errs, int(day.last_result()["duel_cost"]) == 1 and int(day.last_result()["duel_warded"]) == 0,
		"① 1일차 첫 판의 cost %s · warded %s (기대 1 · 0)" % [str(day.last_result().get("duel_cost")), str(day.last_result().get("duel_warded"))])
	# ② 그 1일차의 폐점: 표시가 서고 가게에 다섯
	_to_closing(day, _calm())
	_expect(errs, day.phase == P.CLOSING and day.flags.has(EVENT_FLAG) and day.shop_upgrades().size() == _open_count() + _marked_ids().size() and day.unlocked_today() == _marked_ids(),
		"② 폐점 표시 %s · 가게의 물건 %d · 오늘 열린 %s (기대 참 · 잠김 없는 것 + 표시로 잠긴 것 · 표시로 잠긴 것)" % [str(day.flags.has(EVENT_FLAG)), day.shop_upgrades().size(), str(day.unlocked_today())])
	_expect(errs, day.can_buy(ward) == (day.money >= ward.price), "② can_buy %s · 소지금 %d · 값 %d" % [str(day.can_buy(ward)), day.money, ward.price])
	day.money = ward.price
	_expect(errs, day.can_buy(ward), "② 소지금이 값이면 살 수 있어야 함")
	# ③ 물건을 가진 2일차 아침: 첫 판에서 져도 결투가 둘 남고 셋을 치른다
	day = _real_owning(2, [EVENT_FLAG], [String(ward.id)])
	var first := day.current_commission()
	var spares := first.spares_injury_duel()
	_take(day, _lost())
	_expect(errs, day.duels_left() == 2 and int(day.last_result()["duel_warded"]) == (0 if spares else 1) and int(day.last_result()["duel_cost"]) == 0,
		"③ 2일차 첫 판 뒤 남은 결투 %d · warded %s · cost %s (기대 2 · %d · 0)" % [day.duels_left(), str(day.last_result().get("duel_warded")), str(day.last_result().get("duel_cost")), 0 if spares else 1])
	_to_closing(day, _calm())
	_expect(errs, day.results.size() == 3, "③ 2일차에 치른 결투 %d (기대 3)" % day.results.size())
	# ④ 물건을 가진 6일차: 첫 판에서 지고 차례로 맡으면 셋을 만나 washer_done이 남는다
	var flags6 := _flags_before(6)
	var owned_flags := flags6.duplicate()
	owned_flags.append(EVENT_FLAG)
	day = _real_owning(6, owned_flags, [String(ward.id)])
	var stems: Array[String] = []
	var first_pass := true
	var guard := 0
	while day.phase != P.CLOSING and guard < 30:
		if day.phase == P.COUNTER:
			stems.append(_stem(day.current_commission()))
			_take(day, _lost() if first_pass else _calm())
			first_pass = false
		elif day.phase == P.SETTLEMENT:
			day.proceed()
		guard += 1
	_expect(errs, stems == ["pair_hatter", "dun_master", "washer_ledger"], "④ 6일차에 만난 손님 %s (기대 pair_hatter · dun_master · washer_ledger)" % str(stems))
	var after: Variant = JSON.parse_string(JSON.stringify(day.saved_state()))
	var after_flags: Array = (after as Dictionary).get("flags", []) if after is Dictionary else []
	_expect(errs, after_flags.has("washer_done"), "④ washer_done이 안 남음 %s" % str(after_flags))
	# ⑤ 다섯을 다 가진 규칙: 막는 수가 물건의 양
	var catalog := load(CATALOG_PATH) as UpgradeCatalog
	var all_rules := UpgradeData.applied(load(ECONOMY_PATH), UpgradeData.Target.ECONOMY, catalog.upgrades) as EconomyRules
	_expect(errs, all_rules.injury_duel_wards == _ward_sum(), "⑤ 다 가진 규칙의 막는 수 %d (기대 %d)" % [all_rules.injury_duel_wards, _ward_sum()])
	var ids: Array[String] = []
	for item in catalog.upgrades:
		ids.append(String(item.id))
	day = _real_owning(2, [EVENT_FLAG], ids)
	_expect(errs, day.injury_wards_left() == _ward_sum() and day.owned.size() == _list_count(), "⑤ 다 가진 아침의 막는 수 %d · 가진 것 %d" % [day.injury_wards_left(), day.owned.size()])
	# ⑥ 다치지 않고 마친 1일차: 표시 없음, 가게 넷
	day = _real_day()
	_to_closing(day, _calm())
	_expect(errs, day.phase == P.CLOSING and not day.flags.has(EVENT_FLAG) and day.shop_upgrades().size() == _open_count() and day.unlocked_today().is_empty(),
		"⑥ 다치지 않은 1일차의 표시 %s · 가게의 물건 %d (기대 없음 · %d)" % [str(day.flags.has(EVENT_FLAG)), day.shop_upgrades().size(), _open_count()])
	return _ok(errs)


# ================================================================ T314

func t314_capital() -> String:
	var errs: Array[String] = []
	var ward := _ward()
	var real := load(ECONOMY_PATH) as EconomyRules
	# ① 스크립트 기본 0 · .tres가 0보다 큼 · 새 하루의 소지금
	_expect(errs, EconomyRules.new().starting_money == 0, "스크립트 기본의 밑천이 0이 아님")
	_expect(errs, real.starting_money > 0, "data/economy_rules.tres의 밑천이 0 이하")
	_expect(errs, _real_day().money == real.starting_money, "새 하루의 소지금 %d (기대 %d)" % [_real_day().money, real.starting_money])
	# ② 가장 나쁜 1일차(두 판 다 다침)도 빚지지 않는다
	_expect(errs, real.starting_money >= real.rent + 2 * real.medical_fee, "밑천 %d < 임대료 %d + 치료비 %d × 2" % [real.starting_money, real.rent, real.medical_fee])
	# ③ 한 판 지고 가장 작은 기본 보수 하나면 물건을 산다
	var day_one := load(DAY_PATH) as DayData
	var cheapest := -1
	for commission in day_one.commissions:
		if not commission.spares_injury_duel() and (cheapest < 0 or commission.base_reward < cheapest):
			cheapest = commission.base_reward
	_expect(errs, cheapest >= 0 and real.starting_money + cheapest - real.rent - real.medical_fee >= ward.price,
		"③ 밑천 %d + 기본 보수 %d − 임대료 %d − 치료비 %d < 값 %d" % [real.starting_money, cheapest, real.rent, real.medical_fee, ward.price])
	# ④ 실제 1일차를 두 판 다 진 기록으로 닫는다
	var day := _real_day()
	_take(day, _lost())
	day.proceed()
	_take(day, _lost())
	day.proceed()
	_expect(errs, day.phase == DayState.Phase.CLOSING and day.money >= 0 and day.flags.has(EVENT_FLAG) and day.unlocked_today() == _marked_ids(),
		"④ 두 판 다 진 1일차: 소지금 %d · 표시 %s · 오늘 열린 %s (기대 0 이상 · 참 · 표시로 잠긴 것)" % [day.money, str(day.flags.has(EVENT_FLAG)), str(day.unlocked_today())])
	_expect(errs, day.can_buy(ward) == (day.money >= ward.price), "④ can_buy %s · 소지금 %d · 값 %d" % [str(day.can_buy(ward)), day.money, ward.price])
	# ⑦ 요약의 money_start가 밑천
	_expect(errs, int(day.closing_summary()["money_start"]) == real.starting_money, "⑦ money_start %s (기대 %d)" % [str(day.closing_summary().get("money_start")), real.starting_money])
	# ⑤ 첫 판을 지고 둘째를 100점짜리 고정 점수 의뢰(깃털의 실제 보수)로 끝낸 폐점에서 산다
	var feather := load("res://data/commissions/feather_cut.tres") as Commission
	var fixed: Commission = _inj.get("_day_tests").call("_fixed_commission", feather.client_name, feather.base_reward, feather.tip_max, 100)
	var list_of: Array = [day_one.commissions[0], fixed, day_one.commissions[2]]
	var capital_day := DayState.new(load(ECONOMY_PATH) as EconomyRules, _inj.call("_data", list_of) as DayData,
		load(CATALOG_PATH) as UpgradeCatalog, null, load(REPUTATION_PATH) as ReputationRules)
	_take(capital_day, _lost())
	capital_day.proceed()
	_take(capital_day, _calm())
	capital_day.proceed()
	_expect(errs, capital_day.phase == DayState.Phase.CLOSING and capital_day.can_buy(ward),
		"⑤ 한 판 지고 한 판 해낸 폐점에서 살 수 없음 (소지금 %d, 값 %d)" % [capital_day.money, ward.price])
	var before := capital_day.money
	_expect(errs, capital_day.buy(ward) and capital_day.money == before - ward.price and capital_day.next_day() and capital_day.injury_wards_left() == int(ward.amount),
		"⑤ 산 뒤 다음 날의 막는 수 %d (기대 %d)" % [capital_day.injury_wards_left(), int(ward.amount)])
	# ⑥ 저장을 되돌린 가게의 소지금은 저장의 값이다
	var restored := _real_owning(2, [], [])
	_expect(errs, restored.money == 999, "⑥ 되돌린 가게의 소지금 %d (기대 저장의 999)" % restored.money)
	return _ok(errs)
