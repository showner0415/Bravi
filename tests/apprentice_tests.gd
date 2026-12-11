extends RefCounted
## T446: 견습의 하루 — 줄 끝에서 돌아간 되풀이 손님을 화면 밖에서 맡는다(계획 090 결정 2677~2682).
## 사본 규칙 · 사본 목록 · 사본 하루로만 돌린다(data/를 읽지 않는다).

const DT := preload("res://scripts/duel/duel_types.gd")

const H_ID := &"h"
const R_ID := &"r"
const I_ID := &"i"

var _tree: SceneTree


func list(tree: SceneTree) -> Array:
	_tree = tree
	return [
		{"id": "T446", "name": "견습의 하루: 맡는 손님 · 몫과 품삯 · 줄이 안 갈림 · 저장 · 열림 · 기본값", "fn": t446_apprentice},
	]


func cleanup() -> void:
	_tree = null


func _expect(errs: Array[String], cond: bool, msg: String) -> void:
	if not cond:
		errs.append(msg)


class FixedScore extends CommissionCondition:
	var score := 100

	func describe() -> String:
		return "테스트용 고정 점수 %d" % score

	func evaluate(_record: DuelRecord) -> int:
		return score

	func explain(_record: DuelRecord) -> Array[String]:
		var lines: Array[String] = ["고정 점수 %d" % score]
		return lines


func _commission(index: int, base_reward: int) -> Commission:
	var conditions: Array[CommissionCondition] = [FixedScore.new()]
	var commission := Commission.new()
	commission.client_name = "c%d" % index
	commission.dialogue = "테스트용 사연"
	commission.conditions = conditions
	commission.base_reward = base_reward
	commission.tip_max = 10
	return commission


## 의뢰 여섯 c0~c5(기본 보수 50). base_guests 0이라 목록 전부가 온다.
func _six(base_guests := 0) -> DayData:
	var commissions: Array[Commission] = []
	for i in 6:
		commissions.append(_commission(i, 50))
	var data := DayData.new()
	data.commissions = commissions
	data.base_guests = base_guests
	return data


func _item(id: StringName, price: int, property: StringName, amount: float, branch: UpgradeData.Branch) -> UpgradeData:
	var upgrade := UpgradeData.new()
	upgrade.id = id
	upgrade.display_name = "테스트 %s" % id
	upgrade.description = "테스트용"
	upgrade.price = price
	upgrade.branch = branch
	upgrade.target = UpgradeData.Target.ECONOMY
	upgrade.property = property
	upgrade.amount = amount
	return upgrade


func _catalog() -> UpgradeCatalog:
	var h := _item(H_ID, 100, &"apprentice_jobs", 2.0, UpgradeData.Branch.APPRENTICE)
	h.unlock_any = PackedStringArray(["t.open"])
	var r := _item(R_ID, 50, &"apprentice_skill", 40.0, UpgradeData.Branch.APPRENTICE)
	r.requires_owned = H_ID
	var i := _item(I_ID, 10, &"tip_bonus_percent", 0.0, UpgradeData.Branch.INTERIOR)
	var list_of: Array[UpgradeData] = [h, r, i]
	var catalog := UpgradeCatalog.new()
	catalog.upgrades = list_of
	return catalog


func _rules(skill: int, starting_money := 1000) -> EconomyRules:
	var rules := EconomyRules.new()
	rules.tip_floor = 70
	rules.rent = 60
	rules.medical_fee = 20
	rules.starting_money = starting_money
	rules.apprentice_skill = skill
	rules.apprentice_pay_percent = 80
	rules.apprentice_wage = 8
	return rules


func _record(end_reason: int) -> DuelRecord:
	var record := DuelRecord.new()
	record.ended = true
	record.end_reason = end_reason
	record.elapsed = 40.0
	return record


## "p" = 맡아 치르고 정산을 넘김, "d" = 돌려보냄. 폐점이면 멈춘다.
func _play(day: DayState, steps: String) -> void:
	for step in steps:
		if day.phase != DayState.Phase.COUNTER:
			return
		if step == "d":
			day.decline()
		else:
			day.accept()
			day.finish_duel(_record(DT.EndReason.CONDITION))
			day.proceed()


func _day(skill: int, with_h: bool, seed_value := 7, data: DayData = null, catalog_on := true) -> DayState:
	var day := DayState.new(_rules(skill), data if data != null else _six(), _catalog() if catalog_on else null)
	day.dice_seed = seed_value
	if with_h:
		day.owned.append(H_ID)
	return day


func _names(day: DayState) -> Array:
	var out: Array = []
	var summary: Dictionary = day.closing_summary().get("apprentice", {})
	for job in summary.get("jobs", []):
		out.append(str(job["client_name"]))
	return out


func t446_apprentice() -> String:
	var errs: Array[String] = []

	# ⑨ 기본값.
	var fresh := UpgradeData.new()
	_expect(errs, fresh.unlock_any.is_empty() and fresh.requires_owned == &"", "⑨ UpgradeData의 새 칸 기본이 비어 있지 않음")
	var base_rules := EconomyRules.new()
	_expect(errs, base_rules.apprentice_jobs == 0 and base_rules.apprentice_skill == 0
		and base_rules.apprentice_pay_percent == 0 and base_rules.apprentice_wage == 0, "⑨ EconomyRules의 견습 칸이 0이 아님")

	# ① H를 안 가진 하루: 요약에 apprentice 없음, 목록 없이 돌린 하루와 같다.
	var plain := _day(100, false)
	_play(plain, "ppp")
	var no_list := _day(100, false, 7, null, false)
	_play(no_list, "ppp")
	_expect(errs, plain.phase == DayState.Phase.CLOSING and not plain.closing_summary().has("apprentice"), "① H 없는 하루의 요약에 apprentice가 섬")
	_expect(errs, var_to_str(plain.closing_summary()) == var_to_str(no_list.closing_summary()), "① 목록 없는 하루와 요약이 다름")

	# ② H를 가진 하루 · skill 100: c3 · c4만(둘까지) 맡는다.
	var day := _day(100, true)
	_play(day, "ppp")
	var summary: Dictionary = day.closing_summary()
	var app: Dictionary = summary.get("apprentice", {})
	_expect(errs, _names(day) == ["c3", "c4"], "② 맡은 손님이 c3 · c4가 아님: %s" % [_names(day)])
	_expect(errs, int(app.get("pay", -1)) == 80 and int(app.get("wage", -1)) == 16, "② 몫 · 품삯이 80 · 16이 아님: %s" % [app])
	_expect(errs, int(summary["money_after"]) == int(summary["money_before"]) - int(summary["expenses"]) + 64, "② money_after가 맞지 않음")
	_expect(errs, int(summary["profit"]) == int(summary["income"]) - int(summary["expenses"]) + 64, "② profit이 맞지 않음")
	_expect(errs, int(summary["missed"]) == 3, "② missed가 3이 아님")

	# ③ apprentice_takes.
	var tales: Array = []
	var plain_c := _commission(0, 50)
	var paired := _commission(1, 50)
	paired.partner = _commission(9, 50)
	var dirty := _commission(2, 50)
	dirty.reputation_effect = {"accept": 0, "success": -4, "fail": 0}
	var tale_c := _commission(3, 50)
	var tale := TaleData.new()
	tale.id = &"t"
	tale.commission = tale_c
	var tale_list: Array = [tale]
	var free := _commission(4, 0)
	var bare := _commission(5, 50)
	bare.reputation_effect = {}
	_expect(errs, DayState.apprentice_takes(plain_c, tales) and DayState.apprentice_takes(bare, tales), "③ 맨 의뢰(열쇠 빠진 것 포함)는 참이어야 함")
	_expect(errs, not DayState.apprentice_takes(null, tales), "③ null은 거짓이어야 함")
	_expect(errs, not DayState.apprentice_takes(paired, tales), "③ 짝 자리는 거짓이어야 함")
	_expect(errs, not DayState.apprentice_takes(dirty, tales), "③ 궂은일은 거짓이어야 함")
	_expect(errs, not DayState.apprentice_takes(tale_c, tale_list) and DayState.apprentice_takes(tale_c, tales), "③ 이야기 손님은 거짓이어야 함")
	_expect(errs, not DayState.apprentice_takes(free, tales), "③ 기본 보수 0은 거짓이어야 함")
	var skip_data := _six()
	skip_data.commissions[3].partner = _commission(8, 50)
	skip_data.commissions[4].reputation_effect = {"accept": 0, "success": -4, "fail": 0}
	var skipped := _day(100, true, 7, skip_data)
	_play(skipped, "ppp")
	_expect(errs, _names(skipped) == ["c5"], "③ c3 짝 · c4 궂은일이면 c5만 맡아야 함: %s" % [_names(skipped)])

	# ④ 돌려보낸 손님은 맡지 않는다.
	var turned := _day(100, true)
	_play(turned, "ppdp")
	_expect(errs, turned.phase == DayState.Phase.CLOSING and _names(turned) == ["c4", "c5"], "④ 돌려보낸 날 맡은 손님이 c4 · c5가 아님: %s" % [_names(turned)])

	# ⑤ skill 0: 모두 놓침 · 몫 0 · 품삯 16. 같은 씨앗의 두 하루는 같다.
	var weak := _day(0, true)
	_play(weak, "ppp")
	var weak_app: Dictionary = weak.closing_summary().get("apprentice", {})
	_expect(errs, int(weak_app.get("pay", -1)) == 0 and int(weak_app.get("wage", -1)) == 16, "⑤ skill 0의 몫 · 품삯이 0 · 16이 아님")
	_expect(errs, int(weak.closing_summary()["profit"]) == int(weak.closing_summary()["income"]) - int(weak.closing_summary()["expenses"]) - 16, "⑤ 순이 −16이 아님")
	var twin_a := _day(50, true, 11)
	var twin_b := _day(50, true, 11)
	_play(twin_a, "ppp")
	_play(twin_b, "ppp")
	_expect(errs, var_to_str(twin_a.closing_summary().get("apprentice")) == var_to_str(twin_b.closing_summary().get("apprentice")), "⑤ 같은 씨앗 · 날의 견습 요약이 다름")

	# ⑥ 줄이 안 갈림: H 있음 · 없음의 flags · reputation · results · tomorrow_guests · money 밖의 저장 칸이 같다.
	var data_a := _six()
	data_a.commissions[3].sets_flags = PackedStringArray(["t.seq"])
	data_a.commissions[3].success_flags = PackedStringArray(["t.win"])
	var data_b := _six()
	data_b.commissions[3].sets_flags = PackedStringArray(["t.seq"])
	data_b.commissions[3].success_flags = PackedStringArray(["t.win"])
	var with_h := _day(100, true, 5, data_a)
	var without_h := _day(100, false, 5, data_b)
	_play(with_h, "ppp")
	_play(without_h, "ppp")
	_expect(errs, with_h.closing_summary().has("apprentice") and not with_h.flags.has("t.seq") and not with_h.flags.has("t.win"), "⑥ 견습이 맡은 뒤 표시가 섰음")
	_expect(errs, with_h.flags == without_h.flags and with_h.reputation == without_h.reputation, "⑥ flags · reputation이 갈림")
	_expect(errs, var_to_str(with_h.results) == var_to_str(without_h.results), "⑥ results가 갈림")
	_expect(errs, with_h.tomorrow_guests() == without_h.tomorrow_guests(), "⑥ tomorrow_guests가 갈림")
	var save_a: Dictionary = with_h.saved_state()
	var save_b: Dictionary = without_h.saved_state()
	for key in ["money", "owned"]:
		save_a.erase(key)
		save_b.erase(key)
	_expect(errs, var_to_str(save_a) == var_to_str(save_b), "⑥ money · owned 밖의 저장 칸이 갈림")

	# ⑦ 저장: 열쇠 일곱 그대로, owned에 h, JSON 왕복 뒤 다음 날에도 견습이 일한다.
	var saved: Dictionary = day.saved_state()
	var keys: Array = saved.keys()
	keys.sort()
	_expect(errs, keys == ["day", "dice_seed", "flags", "money", "owned", "reputation", "version"], "⑦ 저장의 열쇠 집합이 지금의 일곱이 아님: %s" % [keys])
	_expect(errs, saved.get("owned", []) == ["h"], "⑦ 저장의 owned가 [h]가 아님: %s" % [saved.get("owned")])
	var parsed: Variant = JSON.parse_string(JSON.stringify(saved))
	var again := DayState.new(_rules(100, 0), _six(), _catalog())
	_expect(errs, parsed is Dictionary and again.restore(parsed), "⑦ 저장을 읽지 못함")
	_play(again, "ppp")
	_expect(errs, again.phase == DayState.Phase.CLOSING and _names(again).size() == 2, "⑦ 이어 한 날에 견습이 일하지 않음")

	# ⑧ 열림: H는 표시 전 잠김, 낮에 표시가 서면 그 폐점에 새로 열림, 아침부터면 아님. R은 H를 산 뒤 열림.
	var gate := _day(0, false)
	var h: UpgradeData = gate.catalog.upgrades[0]
	var r: UpgradeData = gate.catalog.upgrades[1]
	_expect(errs, not gate.is_unlocked(h) and not gate.is_unlocked(r), "⑧ 표시 전 H · R이 열려 있음")
	gate.flags.append("t.open")
	_play(gate, "ppp")
	_expect(errs, gate.unlocked_today().has(H_ID) and gate.is_unlocked(h), "⑧ 낮에 선 표시로 열린 H가 unlocked_today에 없음")
	_expect(errs, not gate.can_buy(r), "⑧ H를 사기 전에 R을 살 수 있음")
	_expect(errs, gate.buy(h) and gate.can_buy(r), "⑧ H를 산 뒤 R을 살 수 없음")
	gate.next_day()
	_play(gate, "ppp")
	_expect(errs, not gate.unlocked_today().has(H_ID), "⑧ 아침부터 열려 있던 H가 unlocked_today에 듦")

	# ⑩ 손님 수 밖: base_guests 4면 넷이 오고 c3 하나만 맡는다.
	var narrow := _day(100, true, 7, _six(4))
	_play(narrow, "ppp")
	_expect(errs, narrow.commission_count() == 4 and _names(narrow) == ["c3"], "⑩ 손님 수 밖은 맡지 않아야 함: %s" % [_names(narrow)])

	return "OK" if errs.is_empty() else " / ".join(errs)
