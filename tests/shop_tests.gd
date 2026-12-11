extends RefCounted
## T443: 하루치 물건 — owned에 든 채 저장되고 다음 폐점에 들어설 때 빠진다(계획 089 결정 2667 · 2669).
## 사본 목록으로만 돌린다(data/를 읽지 않는다): D는 하루치(경제 팁 +40, 값 15), L은 오래 가는 물건(값 큼).

const DT := preload("res://scripts/duel/duel_types.gd")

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
func t444_catalog() -> String:
	var errs: Array[String] = []
	var catalog := load(CATALOG_PATH) as UpgradeCatalog
	if catalog == null:
		return "목록을 읽지 못함"
	var economy_blocked: Array[String] = ["duels_per_day", "tip_floor", "full_pay_score", "haggle_full_pay_score", "haggle_bonus_percent",
		"tale_returns_per_day", "tale_decline_wait_days", "starting_money", "injury_duel_cost_by_day", "apprentice_pay_percent", "apprentice_wage"]
	var duel_blocked: Array[String] = ["time_limit", "stage_day", "opening_day_scale", "opening_chance_floor", "opening_grace", "closed_counter_grace"]
	var duel_ids: Array[String] = []
	var rows_by_branch := {}
	var rent := (load(ECONOMY_PATH) as EconomyRules).rent
	for item in catalog.upgrades:
		var label := String(item.id)
		var prop := String(item.property)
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
