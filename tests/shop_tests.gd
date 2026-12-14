extends RefCounted
## T443: 하루치 물건 — owned에 든 채 저장되고 다음 폐점에 들어설 때 빠진다(계획 089 결정 2667 · 2669).
## 사본 목록으로만 돌린다(data/를 읽지 않는다): D는 하루치(경제 팁 +40, 값 15), L은 오래 가는 물건(값 큼).

const DT := preload("res://scripts/duel/duel_types.gd")
const Walk := preload("res://tests/story_walk.gd")

const Closing := preload("res://scripts/economy/closing.gd")
const CATALOG_PATH := "res://data/upgrade_catalog.tres"
const ECONOMY_PATH := "res://data/economy_rules.tres"
const UPGRADE_DIR := "res://data/upgrades"

const D_ID := &"d"
const L_ID := &"l"

var _tree: SceneTree


func list(tree: SceneTree) -> Array:
	_tree = tree
	return [
		{"id": "T443", "name": "하루치 물건: 폐점에 들어설 때 빠짐, 저장, 앞 버튼 셈", "fn": t443_daily},
		{"id": "T444", "name": "실제 목록: 움직이면 안 되는 속성 0 · 판정 물건은 조끼 · 교본뿐 · 하루치는 임대료 이하 · 탭의 줄 상한 · 파일과 목록", "fn": t444_catalog},
		{"id": "T461", "name": "실제 2막 물건 넷: 꼴 · 차례 · 잠긴 글 · 열림(표시 · 가진 것) · 새로 들어왔다 · 하루치 둘 · 임대료 바닥", "fn": t461_act2_items},
		{"id": "T462", "name": "걷기 도구(사본): daily:<id> 정책 · 2막 물건 고르기 · walkshopact · 2막 끝 날 · walkapp2", "fn": t462_walk_tools},
	]


func cleanup() -> void:
	_tree = null


func _expect(errs: Array[String], cond: bool, msg: String) -> void:
	if not cond:
		errs.append(msg)


func _item(id: StringName, price: int, amount: float, daily: bool) -> UpgradeData:
	var upgrade := UpgradeData.new()
	upgrade.id = id
	upgrade.display_name = "테스트 %s" % id
	upgrade.description = "테스트용"
	upgrade.price = price
	upgrade.target = UpgradeData.Target.ECONOMY
	upgrade.property = &"tip_bonus_percent"
	upgrade.amount = amount
	upgrade.daily = daily
	return upgrade


func _catalog() -> UpgradeCatalog:
	var list_of: Array[UpgradeData] = [_item(D_ID, 15, 40.0, true), _item(L_ID, 9000, 10.0, false)]
	var catalog := UpgradeCatalog.new()
	catalog.upgrades = list_of
	return catalog


func _rules(starting_money: int) -> EconomyRules:
	var rules := EconomyRules.new()
	rules.tip_floor = 70
	rules.rent = 60
	rules.medical_fee = 20
	rules.starting_money = starting_money
	return rules


func _commission(base_reward: int, tip_max: int, score: int) -> Commission:
	var condition := FixedScore.new()
	condition.score = score
	var conditions: Array[CommissionCondition] = [condition]
	var commission := Commission.new()
	commission.client_name = "테스트"
	commission.dialogue = "테스트용 사연"
	commission.conditions = conditions
	commission.base_reward = base_reward
	commission.tip_max = tip_max
	return commission


## day_tests의 고정 하루와 같은 꼴(보수 30 · 45 · 40, 팁 15 · 25 · 30, 충족도 100 · 90 · 85).
func _three_fixed() -> DayData:
	var commissions: Array[Commission] = [_commission(30, 15, 100), _commission(45, 25, 90), _commission(40, 30, 85)]
	var data := DayData.new()
	data.commissions = commissions
	return data


class FixedScore extends CommissionCondition:
	var score := 0

	func describe() -> String:
		return "테스트용 고정 점수 %d" % score

	func evaluate(_record: DuelRecord) -> int:
		return score

	func explain(_record: DuelRecord) -> Array[String]:
		var lines: Array[String] = ["고정 점수 %d" % score]
		return lines


func _record(end_reason: int) -> DuelRecord:
	var record := DuelRecord.new()
	record.ended = true
	record.end_reason = end_reason
	record.elapsed = 40.0
	return record


func _run_fixed_day(day: DayState) -> void:
	var ends := [DT.EndReason.CONDITION, DT.EndReason.CONDITION, DT.EndReason.PLAYER_DEFEATED]
	for end_reason in ends:
		day.accept()
		day.finish_duel(_record(end_reason))
		day.proceed()


func _tip_sum(day: DayState) -> int:
	var total := 0
	for result in day.results:
		total += int(result["tip"])
	return total


func _owned_text(day: DayState) -> Array:
	return day.saved_state().get("owned", [])


## T444: 실제 목록이 물건이 움직이면 안 되는 속성을 안 움직이고, 판정에 닿는 물건은 조끼 · 교본뿐이며, 탭이 넘치지 않는다(결정 2670 · 2671).
## 품삯(apprentice_wage)은 내리기만 허용하고 합이 1 이상(108 2882).
func t444_catalog() -> String:
	var errs: Array[String] = []
	var catalog := load(CATALOG_PATH) as UpgradeCatalog
	if catalog == null:
		return "목록을 읽지 못함"
	var economy_blocked: Array[String] = ["duels_per_day", "tip_floor", "full_pay_score", "haggle_full_pay_score", "haggle_bonus_percent",
		"tale_returns_per_day", "tale_decline_wait_days", "starting_money", "injury_duel_cost_by_day", "apprentice_pay_percent"]
	var duel_blocked: Array[String] = ["time_limit", "stage_day", "opening_day_scale", "opening_chance_floor", "opening_grace", "closed_counter_grace"]
	var duel_ids: Array[String] = []
	var rows_by_branch := {}
	var rent := (load(ECONOMY_PATH) as EconomyRules).rent
	var wage_sum := (load(ECONOMY_PATH) as EconomyRules).apprentice_wage
	for item in catalog.upgrades:
		var label := String(item.id)
		var prop := String(item.property)
		if item.target == UpgradeData.Target.ECONOMY and prop == "apprentice_wage":
			_expect(errs, item.amount < 0.0, "⑤ [%s] 품삯을 움직이는 물건은 양이 음수여야 함 (108 2882)" % label)
			wage_sum += int(item.amount)
		if item.target == UpgradeData.Target.ECONOMY:
			_expect(errs, not economy_blocked.has(prop), "① [%s] 물건이 움직이면 안 되는 경제 속성 %s" % [label, prop])
		else:
			duel_ids.append(label)
			_expect(errs, not duel_blocked.has(prop), "① [%s] 물건이 움직이면 안 되는 판정 속성 %s" % [label, prop])
		_expect(errs, prop != "opening_chance_bonus" or label == "fencing_manual", "① [%s] 빈틈의 확률을 올리는 물건은 교본 하나(415)" % label)
		if item.daily:
			_expect(errs, item.target == UpgradeData.Target.ECONOMY and item.price <= rent, "② [%s] 하루치가 경제 대상이 아니거나 값 %d가 임대료 %d보다 큼" % [label, item.price, rent])
		_expect(errs, [UpgradeData.Branch.GEAR, UpgradeData.Branch.TRAINING, UpgradeData.Branch.INTERIOR, UpgradeData.Branch.APPRENTICE].has(item.branch), "③ [%s] 갈래 %d가 장비 · 훈련 · 가게 · 견습이 아님" % [label, item.branch])
		_expect(errs, prop.begins_with("apprentice_") == (item.branch == UpgradeData.Branch.APPRENTICE) and not (item.branch == UpgradeData.Branch.APPRENTICE and item.daily),
			"③ [%s] apprentice_ 속성과 견습 갈래가 맞지 않거나 견습 물건이 하루치임" % label)
		rows_by_branch[item.branch] = int(rows_by_branch.get(item.branch, 0)) + 1
	duel_ids.sort()
	_expect(errs, duel_ids == ["fencing_manual", "padded_vest"], "① 판정에 닿는 물건 %s (기대 조끼 · 교본 둘뿐 — 2670)" % str(duel_ids))
	for branch in rows_by_branch:
		_expect(errs, int(rows_by_branch[branch]) <= Closing.SHOP_TAB_ROWS - 1, "③ 갈래 %d의 줄 %d개 (최대 %d)" % [branch, int(rows_by_branch[branch]), Closing.SHOP_TAB_ROWS - 1])
	_expect(errs, wage_sum >= 1, "⑤ 기본 품삯 + 품삯 물건의 합 %d가 1보다 작음 (품삯 0은 공짜 일손 — 090 F)" % wage_sum)
	# ④ 파일과 목록이 하나씩 맞는다
	var files := 0
	for file_name in DirAccess.get_files_at(UPGRADE_DIR):
		if not file_name.ends_with(".tres"):
			continue
		files += 1
		var loaded := load("%s/%s" % [UPGRADE_DIR, file_name]) as UpgradeData
		_expect(errs, loaded != null and catalog.upgrades.has(loaded), "④ %s 가 목록에 없음" % file_name)
	_expect(errs, files == catalog.upgrades.size(), "④ 파일 %d개 · 목록 %d개" % [files, catalog.upgrades.size()])
	return "OK" if errs.is_empty() else " / ".join(errs)


## T461 (계획 108 2880~2884): 실제 데이터의 2막 물건 넷. 하루는 실제 목록 + 사본 규칙으로만 돌린다.
func t461_act2_items() -> String:
	var errs: Array[String] = []
	var catalog := load(CATALOG_PATH) as UpgradeCatalog
	if catalog == null:
		return "목록을 읽지 못함"
	var flag := StoryLine.act_flag(2)
	var by_id := {}
	var order: Array[StringName] = []
	for item in catalog.upgrades:
		by_id[item.id] = item
		order.append(item.id)
	# ① 꼴: [갈래, 속성, 양, 하루치, 요구]
	var want := {
		&"court_record": [UpgradeData.Branch.GEAR, "base_bonus_percent", 20.0, true, &""],
		&"shop_deed": [UpgradeData.Branch.INTERIOR, "rent", -50.0, false, &""],
		&"apprentice_second": [UpgradeData.Branch.APPRENTICE, "apprentice_jobs", 1.0, false, &"apprentice_drill"],
		&"apprentice_lodging": [UpgradeData.Branch.APPRENTICE, "apprentice_wage", -2.0, false, &"apprentice_second"],
	}
	for id in want:
		var item: UpgradeData = by_id.get(id)
		if item == null:
			errs.append("① [%s]가 목록에 없음" % id)
			continue
		var row: Array = want[id]
		_expect(errs, item.branch == row[0] and String(item.property) == row[1] and is_equal_approx(item.amount, float(row[2])) and item.daily == bool(row[3]) and item.requires_owned == row[4],
			"① [%s] 꼴이 2880 표와 다름" % id)
		_expect(errs, item.target == UpgradeData.Target.ECONOMY and item.unlock_flag == "" and Array(item.unlock_any) == [flag],
			"① [%s] 대상이 경제가 아니거나 unlock_flag가 있거나 unlock_any가 [%s]가 아님" % [id, flag])
		# ② 잠긴 글
		_expect(errs, item.lock_note != "", "② [%s] 잠긴 글이 빔" % id)
		for word in ["다치", "부상", "결투", "1막", "2막", "5장", "6장"]:
			_expect(errs, not item.lock_note.contains(word), "② [%s] 잠긴 글에 '%s'가 있음" % [id, word])
	_expect(errs, by_id.has(&"shop_deed") and (by_id[&"shop_deed"] as UpgradeData).price == 40000, "① 가게 건물의 값이 40000이 아님(V0)")
	_expect(errs, by_id.has(&"court_record") and (by_id[&"court_record"] as UpgradeData).price == 15, "① 판 기록지의 값이 15가 아님")
	_expect(errs, by_id.has(&"apprentice_second") and (by_id[&"apprentice_second"] as UpgradeData).price == 2000, "① 둘째 견습의 값이 2000이 아님")
	_expect(errs, by_id.has(&"apprentice_lodging") and (by_id[&"apprentice_lodging"] as UpgradeData).price == 1500, "① 견습 숙소의 값이 1500이 아님")
	if errs.size() > 0 and not (by_id.has(&"court_record") and by_id.has(&"shop_deed") and by_id.has(&"apprentice_second") and by_id.has(&"apprentice_lodging")):
		return " / ".join(errs)
	# ① 차례
	_expect(errs, order.find(&"court_record") == order.find(&"fine_rapier") + 1, "① 판 기록지가 보수 좋은 칼 바로 뒤가 아님")
	_expect(errs, order.find(&"shop_deed") == order.find(&"signboard") + 1, "① 가게 건물이 간판 바로 뒤가 아님")
	var at_hire := order.find(&"apprentice_hire")
	_expect(errs, order.find(&"apprentice_drill") == at_hire + 1 and order.find(&"apprentice_second") == at_hire + 2 and order.find(&"apprentice_lodging") == at_hire + 3
		and order.back() == &"fencing_manual" and at_hire + 4 == order.size() - 1, "① 견습의 차례가 들이기 → 수련 → 둘째 → 숙소 → 교본(끝)이 아님")
	# ③ 열림: 표시 없음 → 잠김, 1막 끝 표시 → 잠김, 2막 표시 → 기록지 · 건물, 둘째는 수련 뒤, 숙소는 둘째 뒤
	var day := DayState.new(_rules(5000), _three_fixed(), catalog)
	var record: UpgradeData = by_id[&"court_record"]
	var deed: UpgradeData = by_id[&"shop_deed"]
	var second: UpgradeData = by_id[&"apprentice_second"]
	var lodging: UpgradeData = by_id[&"apprentice_lodging"]
	_expect(errs, not day.is_unlocked(record) and not day.is_unlocked(deed) and not day.is_unlocked(second) and not day.is_unlocked(lodging), "③ 표시 없이 열린 것이 있음")
	day.flags.append(StoryLine.end_flag("edict", "kept"))
	_expect(errs, not day.is_unlocked(record) and not day.is_unlocked(deed) and not day.is_unlocked(second) and not day.is_unlocked(lodging), "③ 1막 끝 표시로 열린 것이 있음")
	day.flags.append(flag)
	_expect(errs, day.is_unlocked(record) and day.is_unlocked(deed) and not day.is_unlocked(second) and not day.is_unlocked(lodging), "③ 2막 표시: 기록지 · 건물만 열려야 함")
	day.owned.append(&"apprentice_hire")
	day.owned.append(&"apprentice_drill")
	_expect(errs, day.is_unlocked(second) and not day.is_unlocked(lodging), "③ 수련을 가진 뒤 둘째만 열려야 함")
	day.owned.append(&"apprentice_second")
	_expect(errs, day.is_unlocked(lodging), "③ 둘째를 가진 뒤 숙소가 열려야 함")
	# ④ 새로 들어왔다: 아침에 표시 없고 낮에 표시가 서면 그 폐점에 셋, 다음 날 폐점은 비어 있음
	var fresh := DayState.new(_rules(5000), _three_fixed(), catalog)
	fresh.owned.append(&"apprentice_hire")
	fresh.owned.append(&"apprentice_drill")
	fresh.flags.append(flag)
	_run_fixed_day(fresh)
	_expect(errs, fresh.phase == DayState.Phase.CLOSING and fresh.unlocked_today() == [&"court_record", &"shop_deed", &"apprentice_second"],
		"④ 새로 들어온 것 %s (기대 기록지 · 건물 · 둘째)" % str(fresh.unlocked_today()))
	fresh.next_day()
	_run_fixed_day(fresh)
	_expect(errs, fresh.unlocked_today().is_empty(), "④ 아침부터 열려 있던 것이 새로 들어왔다고 셈 %s" % str(fresh.unlocked_today()))
	# ⑥ 하루치는 기록지 · 꽃 둘뿐, 둘 다 값 ≤ 임대료
	var economy := load(ECONOMY_PATH) as EconomyRules
	var dailies: Array[String] = []
	var rent_sum := economy.rent
	for item in catalog.upgrades:
		if item.daily:
			dailies.append(String(item.id))
			_expect(errs, item.price <= economy.rent, "⑥ [%s] 하루치 값 %d가 임대료 %d보다 큼" % [item.id, item.price, economy.rent])
		if item.target == UpgradeData.Target.ECONOMY and String(item.property) == "rent":
			rent_sum += int(item.amount)
	dailies.sort()
	_expect(errs, dailies == ["court_record", "parlor_flowers"], "⑥ 하루치 %s (기대 기록지 · 꽃 둘뿐)" % str(dailies))
	# ⑦ 다 사도 임대료가 음수가 되지 않는다
	_expect(errs, rent_sum >= 0, "⑦ 기본 임대료 + 목록의 임대료 양의 합 %d가 음수" % rent_sum)
	return "OK" if errs.is_empty() else " / ".join(errs)


func _walk_row(day: int, flags: Array, money: int, owned: Array, open: Array, app: Dictionary = {}) -> Dictionary:
	return {"day": day, "flags": flags, "money": money, "owned_ids": owned, "open_ids": open, "app": app}


func _bought_ids(day: DayState, policy: String) -> Array[String]:
	var ids: Array[String] = []
	for entry in Walk._shop(day, policy):
		ids.append(str(entry["id"]))
	return ids


## T462 (계획 108 작업 1): 걷기 도구가 사본만으로 맞다 — data/를 읽지 않는다.
func t462_walk_tools() -> String:
	var errs: Array[String] = []
	var flag := StoryLine.act_flag(2)
	# ① daily:<id>는 그 하루치 하나만 산다.
	var list_of: Array[UpgradeData] = [_item(&"d1", 15, 40.0, true), _item(&"d2", 20, 40.0, true), _item(&"l", 9000, 10.0, false)]
	var catalog := UpgradeCatalog.new()
	catalog.upgrades = list_of
	var expect_by_policy := {"daily:d2": ["d2"], "daily": ["d1", "d2"], "lasting": ["l"], "daily:zz": []}
	for policy in expect_by_policy:
		var day := DayState.new(_rules(20000), _three_fixed(), catalog)
		_run_fixed_day(day)
		var got := _bought_ids(day, String(policy))
		_expect(errs, got == expect_by_policy[policy], "① 정책 %s가 산 것 %s (기대 %s)" % [policy, str(got), str(expect_by_policy[policy])])
	# ② 2막 물건: unlock_any나 unlock_flag에 2막 깃발이 든 것만, 목록 차례.
	var a := _item(&"a", 100, 1.0, false)
	a.unlock_flag = flag
	var b := _item(&"b", 300, 1.0, false)
	b.unlock_any = PackedStringArray(["other", flag])
	var c := _item(&"c", 200, 1.0, false)
	c.unlock_flag = "other"
	var e := _item(&"e", 50, 1.0, false)
	var act_list: Array[UpgradeData] = [e, a, c, b]
	var act_catalog := UpgradeCatalog.new()
	act_catalog.upgrades = act_list
	_expect(errs, Walk.act2_item_ids(act_catalog) == ["a", "b"], "② 2막 물건 %s (기대 a · b)" % str(Walk.act2_item_ids(act_catalog)))
	_expect(errs, Walk.act2_item_ids(null).is_empty(), "② 목록이 없으면 빈 목록이어야 함")
	# ③ walkshopact: a(100) · b(300 — 가장 비쌈) · r(200)를 2막 물건으로 하는 사본.
	var r := _item(&"r", 200, 1.0, false)
	r.unlock_flag = flag
	var shop_list: Array[UpgradeData] = [a, b, r]
	var shop_catalog := UpgradeCatalog.new()
	shop_catalog.upgrades = shop_list
	var rows: Array[Dictionary] = [
		_walk_row(1, [], 50, [], []),
		_walk_row(2, [], 80, [], []),
		_walk_row(3, [flag], 400, [], ["a", "b", "r"]),
		_walk_row(4, [flag], 300, ["a"], ["a", "b", "r"]),
		_walk_row(5, [flag], 700, ["a"], ["a", "b", "r"]),
		_walk_row(6, [flag], 90, ["a", "r"], ["a", "b", "r"]),
	]
	var want := "walkshopact,always,lasting,3,5,2,500,4,6,-,700"
	var line := Walk.shop_act_line("always", "lasting", rows, 5, shop_catalog)
	_expect(errs, line == want, "③ walkshopact %s (기대 %s)" % [line, want])
	want = "walkshopact,always,lasting,3,-,-,-,4,6,-,-"
	line = Walk.shop_act_line("always", "lasting", rows, 0, shop_catalog)
	_expect(errs, line == want, "③ 2막 끝 0일 때 %s (기대 %s)" % [line, want])
	# ③ 2막 끝 날: 막을 가리는 새 함수, 기존 _end_day_of는 그대로.
	var summary: Array[Dictionary] = [
		{"id": "c1", "act": 1, "end_day": 30}, {"id": "c2", "act": 1, "end_day": 66},
		{"id": "c3", "act": 2, "end_day": 100}, {"id": "c4", "act": 2, "end_day": 150},
	]
	_expect(errs, Walk._act_end_day_of(summary, 2) == 150, "③ 2막 끝 날이 150이 아님")
	_expect(errs, Walk._act_end_day_of(summary, 1) == 66, "③ 1막 끝 날이 66이 아님")
	_expect(errs, Walk._act_end_day_of(summary, 3) == 0, "③ 없는 막은 0이어야 함")
	_expect(errs, Walk._end_day_of(summary) == 66, "③ 기존 _end_day_of의 뜻이 바뀜")
	var open_summary: Array[Dictionary] = [{"id": "c1", "act": 1, "end_day": 66}, {"id": "c3", "act": 2, "end_day": 100}, {"id": "c4", "act": 2, "end_day": 0}]
	_expect(errs, Walk._act_end_day_of(open_summary, 2) == 0, "③ 끝나지 않은 마지막 2막 장은 0이어야 함")
	# ④ walkapp2: 둘째를 3일차에 들인 rows.
	var jobs_two := {"jobs": [1, 2], "pay": 20, "wage": 10}
	var app_rows: Array[Dictionary] = [
		_walk_row(1, [], 0, [], [], {"jobs": [1, 2], "pay": 10, "wage": 5}),
		_walk_row(2, [], 0, [], [], {"jobs": [1], "pay": 5, "wage": 5}),
		_walk_row(3, [], 0, ["apprentice_second"], []),
		_walk_row(4, [], 0, ["apprentice_second"], [], {"jobs": [1, 2, 3], "pay": 30, "wage": 10}),
		_walk_row(5, [], 0, ["apprentice_second", "apprentice_lodging"], [], jobs_two),
		_walk_row(6, [], 0, ["apprentice_second", "apprentice_lodging"], [], {"jobs": [1, 2, 3], "pay": 40, "wage": 10}),
	]
	want = "walkapp2,always,3,5,3,8,2,90,30,200"
	line = Walk.apprentice_second_line("always", app_rows)
	_expect(errs, line == want, "④ walkapp2 %s (기대 %s)" % [line, want])
	want = "walkapp2,half,-,-,0,0,0,0,0,-"
	line = Walk.apprentice_second_line("half", rows)
	_expect(errs, line == want, "④ 둘째가 없을 때 %s (기대 %s)" % [line, want])
	return "OK" if errs.is_empty() else " / ".join(errs)


func t443_daily() -> String:
	var errs: Array[String] = []
	var P := DayState.Phase
	var catalog := _catalog()
	var d: UpgradeData = catalog.upgrades[0]
	var l: UpgradeData = catalog.upgrades[1]

	# ⑧ 기본은 하루치가 아니다.
	_expect(errs, UpgradeData.new().daily == false, "UpgradeData의 daily 기본이 거짓이 아님")

	# 1일차 폐점: 돈 1000, 하루치만 살 수 있다.
	var day := DayState.new(_rules(1000), _three_fixed(), catalog)
	_run_fixed_day(day)
	_expect(errs, day.phase == P.CLOSING, "1일차가 폐점이 아님")
	# ① 하루치만 살 수 있을 때: 셈에는 들고 앞 버튼 셈에는 안 든다.
	_expect(errs, day.can_buy(d) and not day.can_buy(l), "1일차 폐점: D만 살 수 있어야 함")
	_expect(errs, day.has_buyable() and not day.has_buyable(false), "① has_buyable()은 참 · has_buyable(false)는 거짓이어야 함")

	# ② 산 뒤 저장 · JSON 왕복 · 이어 하기.
	_expect(errs, day.buy(d), "D를 못 샀다")
	var saved := day.saved_state()
	_expect(errs, saved.get("owned", []) == ["d"], "② 저장의 owned가 [d]가 아님: %s" % [saved.get("owned")])
	var keys: Array = saved.keys()
	keys.sort()
	_expect(errs, keys == ["day", "dice_seed", "flags", "money", "owned", "reputation", "version"],
		"⑥ 저장의 열쇠 집합이 지금의 일곱이 아님: %s" % [keys])
	var parsed: Variant = JSON.parse_string(JSON.stringify(saved))
	var again := DayState.new(_rules(0), _three_fixed(), _catalog())
	_expect(errs, parsed is Dictionary and again.restore(parsed), "② 저장을 읽지 못함")
	_expect(errs, again.day_number == 2 and again.owns(again.catalog.upgrades[0]), "② 이어 한 2일차에 D가 없음")
	_expect(errs, again.effective_rules().tip_bonus_percent == 40, "② 2일차 팁 덧붙임이 40이 아님: %d" % again.effective_rules().tip_bonus_percent)
	_expect(errs, _owned_text(again) == ["d"], "② 그 아침의 저장 owned에 d가 없음")

	# ③ 2일차를 폐점까지: 팁이 덧붙고, 폐점에서 D가 빠져 다시 살 수 있다.
	_expect(errs, day.next_day() and day.day_number == 2, "2일차를 못 엶")
	_expect(errs, day.effective_rules().tip_bonus_percent == 40, "③ 2일차 팁 덧붙임이 40이 아님")
	var boosted := _rules(0)
	boosted.tip_bonus_percent = 40
	var plain := _rules(0)
	var expect_boosted := 0
	var expect_plain := 0
	for row in [[100, 30, 15], [90, 45, 25], [85, 40, 30]]:
		expect_boosted += int(DayState.payout(row[0], row[1], row[2], boosted)["tip"])
		expect_plain += int(DayState.payout(row[0], row[1], row[2], plain)["tip"])
	_run_fixed_day(day)
	_expect(errs, day.phase == P.CLOSING, "③ 2일차가 폐점이 아님")
	_expect(errs, _tip_sum(day) == expect_boosted and expect_boosted > expect_plain,
		"③ 2일차 팁 합 %d (기대 %d, 덧붙임 없이는 %d)" % [_tip_sum(day), expect_boosted, expect_plain])
	_expect(errs, not day.owns(d) and day.can_buy(d), "③ 폐점에서 D가 아직 가진 것이거나 다시 살 수 없음")
	_expect(errs, not _owned_text(day).has("d"), "③ 폐점 저장의 owned에 d가 남음")

	# ④ 사지 않고 3일차 — 덧붙임 0.
	_expect(errs, day.next_day() and day.effective_rules().tip_bonus_percent == 0, "④ 사지 않은 3일차에 덧붙임이 남음")

	# ⑤ 오래 가는 물건은 날을 넘어 남는다.
	var rich := DayState.new(_rules(20000), _three_fixed(), _catalog())
	_run_fixed_day(rich)
	_expect(errs, rich.buy(rich.catalog.upgrades[1]) and rich.buy(rich.catalog.upgrades[0]), "⑤ 둘을 못 샀다")
	rich.next_day()
	_run_fixed_day(rich)
	_expect(errs, rich.owns(rich.catalog.upgrades[1]) and not rich.owns(rich.catalog.upgrades[0]), "⑤ L은 남고 D는 빠져야 함")
	_expect(errs, _owned_text(rich) == ["l"], "⑤ 폐점 저장의 owned가 [l]이 아님")

	# ⑥ 옛 저장(목록에 없는 옛 id 다섯)이 읽히고 목록의 id만 남는다.
	var old := DayState.new(_rules(0), _three_fixed(), _catalog())
	var old_save := {"version": 1, "day": 3, "money": 100, "owned": ["l", "o1", "o2", "o3", "o4", "o5"],
		"reputation": 0, "dice_seed": 7, "flags": []}
	_expect(errs, old.restore(old_save) and old.owned == [L_ID], "⑥ 옛 저장을 못 읽거나 owned가 [l]이 아님")

	# ⑦ 손님 없는 하루: _begin_day가 곧바로 폐점해 D가 쓰이지 않고 빠진다.
	var empty := DayState.new(_rules(1000), DayData.new(), _catalog())
	_expect(errs, empty.phase == P.CLOSING, "⑦ 손님 없는 하루가 곧바로 폐점이 아님")
	# can_buy는 제 목록의 물건만 받는다(_catalog()는 부를 때마다 새 사본).
	_expect(errs, empty.buy(empty.catalog.upgrades[0]) and empty.owns(d), "⑦ 빈 하루 폐점에서 D를 못 샀다")
	_expect(errs, empty.next_day() and empty.phase == P.CLOSING and not empty.owns(d), "⑦ 빈 하루에 D가 빠지지 않음")
	return "OK" if errs.is_empty() else " / ".join(errs)
