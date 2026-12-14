extends RefCounted
## T556: 덤 주문의 틀 — 사본 · 맡음 · 정산의 셈(메모리 판, R10b 5238~5245).
## T557: 덤 주문의 데이터 규칙(두 트리 — 5242) · T558: 카운터 · 정산 화면(5244) · T561: 진짜 판의 덤 주문(R10d — 5278~5283).
## 통과 조건은 테스트가 직접 만든 경제 규칙 · 고정 점수 의뢰 · 덤 주문으로 본다. 로드한 자원은 고치지 않는다.

const Day := preload("res://tests/day_tests.gd")
const DT := preload("res://scripts/duel/duel_types.gd")
const Session := preload("res://scripts/game_session.gd")
const Ui := preload("res://scripts/day_ui.gd")
const Meter := preload("res://tests/meter_mod_tests.gd")
const ClientLine := preload("res://tests/client_line_tests.gd")
const Pages := preload("res://tests/counter_pages_tests.gd")
const Plain := preload("res://tests/plain_opponent.gd")
const CounterScript := preload("res://scripts/commission/counter.gd")
const SettlementScript := preload("res://scripts/economy/settlement.gd")
const SelectScript := preload("res://scripts/commission/commission_select.gd")

const COMMISSION_DIR := "res://data/commissions"
const TRIAL_DIR := "res://data/trials"
const FIRST_BLOOD_PATH := "res://data/commissions/first_blood.tres"
const ECONOMY_PATH := "res://data/economy_rules.tres"
const R10B_BLOOD := "res://data/trials/r10b_blood_stand.tres"
const R10B_HOLD := "res://data/trials/r10b_hold_no_thrust.tres"
const FALLS_PATH := "res://data/commissions/variants/bet_falls.tres"
## R10d(5278): 덤 주문이 붙은 진짜 판과 짝. 판을 더하거나 빼면 이 표와 T490 · 판 R14를 함께 고친다.
const REAL_EXTRA := {"bet_falls.tres": "SPAR+BEFORE"}
## bet_falls 덤의 종(초) — 작업 0-3의 봇 평균을 5초 단위로 올림(5283).
const FALLS_BELL := 50
const MONEY_PATHS := {"blood": R10B_BLOOD, "hold": R10B_HOLD, "falls": FALLS_PATH}
## 시험 둘의 돈 표(T556 ⑩, 판 R13 ④의 표): 줄 = [안 맡음 100점 · 맡음 100점 · 맡고 한 번 어김 75점 · 맡고 두 번 어김 50점]의 정산 합(보수 + 팁).
## 평판 덧붙임 0 · 업그레이드 없음 기준. 값은 규칙에서 손셈한 것 — 값을 고치면 판 R13 표도 고친다.
## falls의 넷째 줄은 둘만 넘어뜨리고 시간이 다 된 판(50점 — 종 덤은 조건으로 끝난 판만 깎는다).
const MONEY := {
	"falls": {"plain": [100, 115, 102, 44], "haggle": [121, 136, 76, 46]},
	"blood": {"plain": [45, 53, 46, 19], "haggle": [54, 62, 33, 20]},
	"hold": {"plain": [60, 70, 62, 25], "haggle": [72, 82, 44, 26]},
}
const MONEY_SCORES: Array[int] = [100, 100, 75, 50]

const ASK := "할 수 있다면 찌르지 말아 주십시오."
const DONE := "찌르지 않으셨군요."
const MISSED := "찌르셨군요."
## 종류마다 ask_line에 들어야 하는 낱말(5242 ⑤).
const KIND_WORDS := {
	"THRUST": ["찌르"], "RETREAT": ["물러서"], "TOUCHED": ["맞지"],
	"BEFORE": ["종", "전에"], "AFTER": ["종", "뒤에"], "CLOSE": ["코앞"],
}

var _tree: SceneTree
var _d := Day.new()
var _pages := Pages.new()


func list(tree: SceneTree) -> Array:
	_tree = tree
	_d.set("_tree", tree)
	return [
		{"id": "T556", "name": "덤 주문의 틀: 사본 · 맡음의 기억 · 정산 열쇠 · 흥정과 함께 · 짝 자리 · 저장 · 결투 화면", "fn": t556_frame},
		{"id": "T557", "name": "덤 주문의 데이터 규칙: 두 트리 · 음의 경우", "fn": t557_data_rules},
		{"id": "T558", "name": "덤 주문의 화면: 카운터 글과 단추 · 정산 줄과 팁 이름", "fn": t558_screens},
		{"id": "T561", "name": "진짜 판의 덤 주문: 판 · 짝 · 값 · 종 · 한 번 놓쳐도 해냄 구간 · 돈 표의 짝 · 정산 줄 길이", "fn": t561_real_extra},
	]


func cleanup() -> void:
	_d.cleanup()
	_d = null
	_pages = null
	_tree = null


# ================================================================ 도우미

func _expect(errs: Array[String], cond: bool, msg: String) -> void:
	if not cond:
		errs.append(msg)


func _result(errs: Array[String]) -> String:
	return "OK" if errs.is_empty() else " / ".join(errs)


func _forbid(kind: int) -> ForbidCondition:
	var forbid := ForbidCondition.new()
	forbid.kind = kind as ForbidCondition.Kind
	forbid.penalty_per = 25
	return forbid


## 찌르기 금지(감점 25)의 덤 주문. tip_bonus가 팁 상한에 더해진다.
func _extra(tip_bonus := 10) -> ExtraOrder:
	var extra := ExtraOrder.new()
	extra.modifier = _forbid(ForbidCondition.Kind.THRUST)
	extra.tip_bonus = tip_bonus
	extra.ask_line = ASK
	extra.done_line = DONE
	extra.missed_line = MISSED
	return extra


## 기본 45 · 팁 25의 고정 점수 의뢰. extra가 참이면 덤 주문이 붙는다.
func _client(client: String, score: int, extra := true) -> Commission:
	var commission: Commission = _d._fixed_commission(client, 45, 25, score)
	commission.haggle_min_stars = 3
	if extra:
		commission.extra_order = _extra()
	return commission


func _economy() -> EconomyRules:
	var economy: EconomyRules = _d._duel_rules(3)
	economy.tip_bonus_percent = 0
	return economy


## 테스트가 만든 흥정 규칙: 기준치 80, 흥정 +30(100점이어야 다 받는다), 거절은 팁 -50%.
func _haggle_rules() -> EconomyRules:
	var economy := _economy()
	economy.full_pay_score = 80
	economy.haggle_bonus_percent = 30
	economy.haggle_full_pay_score = 100
	economy.haggle_refuse_tip_cut_percent = 50
	economy.haggle_chance_met = PackedInt32Array([70, 85, 95])
	economy.haggle_chance_short = PackedInt32Array([40, 15, 5])
	return economy


func _rep_rules() -> ReputationRules:
	var rep := ReputationRules.new()
	rep.enabled = true
	rep.start = 9
	rep.min_value = 0
	rep.max_value = 20
	rep.star_thresholds = PackedInt32Array([4, 8, 12, 16])
	rep.guest_delta = PackedInt32Array([0, 0, 0, 0, 0])
	rep.perfect_bonus = 1
	return rep


func _data_of(list_of: Array[Commission]) -> DayData:
	var data := DayData.new()
	data.commissions = list_of
	return data


func _day_of(list_of: Array[Commission]) -> DayState:
	return DayState.new(_economy(), _data_of(list_of))


func _haggle_day(list_of: Array[Commission]) -> DayState:
	return DayState.new(_haggle_rules(), _data_of(list_of), null, null, _rep_rules())


## 감점 없는 끝난 기록.
func _clean_record() -> DuelRecord:
	return _d._record(DT.EndReason.CONDITION)


## 가운데 찌르기 하나가 든 기록(찌르기 금지를 한 번 어긴다).
func _thrust_record() -> DuelRecord:
	var record: DuelRecord = _d._record(DT.EndReason.CONDITION)
	record.add({"type": DuelRecord.ATTACK, "t": 1.0, "part": DT.Part.TORSO, "direction": DT.Direction.CENTER,
		"height": DT.Height.MID, "distance": DT.Distance.ENGAGE, "pressed_distance": DT.Distance.ENGAGE, "lunge": false})
	return record


## 지금 손님을 (덤 주문을 맡든 말든) 맡아 그 기록으로 끝내고 결과를 돌려준다.
func _fight(day: DayState, record: DuelRecord, take_extra := false) -> Dictionary:
	if take_extra:
		day.take_extra()
	day.accept()
	day.finish_duel(record)
	return day.last_result()


func _extra_keys(result: Dictionary) -> int:
	var n := 0
	for key: String in result:
		if key.begins_with("extra_"):
			n += 1
	return n


# ================================================================ T556 틀

func t556_frame() -> String:
	var errs: Array[String] = []
	_check_copy(errs)
	_check_plain_day(errs)
	_check_taking(errs)
	_check_settle(errs)
	_check_memory(errs)
	_check_haggle_and_pair(errs)
	_check_save_and_scene(errs)
	_check_trial_copy(errs)
	_check_money(errs)
	_check_timed_done(errs)
	return _result(errs)


## ① 사본: 덤이 없으면 같은 객체, 있으면 새 객체 · 새 배열 · 원본은 그대로.
func _check_copy(errs: Array[String]) -> void:
	var plain := _client("민자", 100, false)
	_expect(errs, is_same(plain.with_extra_order(), plain), "[①] 덤 없는 판의 with_extra_order가 같은 객체가 아님")
	var empty_extra := _client("빈 덤", 100)
	empty_extra.extra_order.modifier = null
	_expect(errs, is_same(empty_extra.with_extra_order(), empty_extra), "[①] 덧조건이 빈 덤이 같은 객체가 아님")
	var source := _client("덤", 100)
	var mods_before := source.modifiers.size()
	var tip_before := source.tip_max
	var extra_before := source.extra_order
	var copy := source.with_extra_order()
	_expect(errs, not is_same(copy, source), "[①] 덤 판의 사본이 같은 객체")
	_expect(errs, copy.modifiers.size() == mods_before + 1 and is_same(copy.modifiers[copy.modifiers.size() - 1], source.extra_order.modifier),
		"[①] 사본의 modifiers 끝이 덤의 modifier가 아님")
	_expect(errs, copy.tip_max == tip_before + 10 and copy.extra_order == null, "[①] 사본의 tip_max %d · extra_order %s" % [copy.tip_max, str(copy.extra_order)])
	_expect(errs, source.modifiers.size() == mods_before and source.tip_max == tip_before and is_same(source.extra_order, extra_before),
		"[①] 원본이 바뀜")
	_expect(errs, is_same(copy.with_extra_order(), copy), "[①] 사본에 다시 덤을 이음")


## ② 덤 칸이 빈 하루: 아무 길도 달라지지 않는다.
func _check_plain_day(errs: Array[String]) -> void:
	var guests: Array[Commission] = [_client("갑", 100, false), _client("을", 80, false), _client("병", 0, false)]
	var day := _day_of(guests)
	for i in 3:
		if day.phase != DayState.Phase.COUNTER:
			errs.append("[②] 손님 %d의 카운터가 아님" % i)
			break
		_expect(errs, day.offered_extra() == null and not day.can_take_extra() and not day.take_extra() and not day.extra_taken() and day.extra_tip_gain() == 0,
			"[②] 덤 칸이 빈 손님 %d에서 덤이 보임" % i)
		_expect(errs, is_same(day.duel_commission(), day.current_commission()), "[②] 카운터의 duel_commission이 current_commission과 다름(%d)" % i)
		day.accept()
		_expect(errs, is_same(day.duel_commission(), day.current_commission()), "[②] 결투의 duel_commission이 current_commission과 다름(%d)" % i)
		day.finish_duel(_clean_record())
		_expect(errs, _extra_keys(day.last_result()) == 0, "[②] 덤 칸이 빈 판의 결과에 extra_ 열쇠가 있음(%d)" % i)
		day.proceed()


## ③ 맡음: 한 번만, 되돌릴 수 없고, 결투 단계에서도 선다.
func _check_taking(errs: Array[String]) -> void:
	var guests: Array[Commission] = [_client("갑", 100), _client("을", 100, false)]
	var day := _day_of(guests)
	_expect(errs, day.offered_extra() != null and day.can_take_extra() and not day.extra_taken(), "[③] 첫 손님의 덤이 안 보임")
	_expect(errs, is_same(day.duel_commission(), day.current_commission()), "[③] 맡기 전 duel_commission이 사본")
	_expect(errs, day.take_extra() and not day.can_take_extra() and not day.take_extra() and day.extra_taken(), "[③] 맡음이 한 번으로 안 닫힘")
	_expect(errs, day.extra_tip_gain() == 10, "[③] extra_tip_gain %d (기대 10)" % day.extra_tip_gain())
	day.accept()
	_expect(errs, day.extra_taken() and not day.can_take_extra(), "[③] 결투 단계에서 맡음이 풀림")
	var commission := day.duel_commission()
	_expect(errs, commission.modifiers.size() == 1 and commission.tip_max == 35, "[③] 결투 의뢰의 modifiers %d · tip_max %d (기대 1 · 35)" % [commission.modifiers.size(), commission.tip_max])
	_expect(errs, not is_same(commission, day.current_commission()), "[③] 맡은 판의 duel_commission이 원본 객체")


## ④ 해냄 · ⑤ 놓침 · ⑥ 없음.
func _check_settle(errs: Array[String]) -> void:
	# ④ 해냄
	var guests: Array[Commission] = [_client("갑", 100)]
	var day := _day_of(guests)
	var rules := day.settle_rules()
	var result := _fight(day, _clean_record(), true)
	var pay := DayState.payout(100, 45, 35, rules)
	_expect(errs, int(result["score"]) == 100 and int(result["tip_max"]) == DayState.boosted_tip_max(35, rules), "[④] score %s · tip_max %s" % [str(result["score"]), str(result["tip_max"])])
	_expect(errs, int(result.get("extra_tip", -1)) == 10 and day.extra_tip_gain() == 10, "[④] extra_tip %s (기대 10)" % str(result.get("extra_tip")))
	_expect(errs, str(result.get("extra_state", "")) == "done" and str(result.get("extra_line", "")) == DONE, "[④] extra_state '%s' · extra_line '%s'" % [str(result.get("extra_state")), str(result.get("extra_line"))])
	_expect(errs, int(result["total"]) == int(pay["base"]) + int(pay["tip"]), "[④] total %s != payout 합 %d" % [str(result["total"]), int(pay["base"]) + int(pay["tip"])])
	# ⑤ 놓침: 같은 기록을 덤 안 맡은 하루에 넣으면 100점(덤이 셈에만 들어간다)
	var missed_list: Array[Commission] = [_client("갑", 100)]
	var missed_day := _day_of(missed_list)
	var missed_rules := missed_day.settle_rules()
	var missed := _fight(missed_day, _thrust_record(), true)
	var missed_pay := DayState.payout(75, 45, 35, missed_rules)
	_expect(errs, int(missed["score"]) == 75 and str(missed.get("extra_state", "")) == "missed" and str(missed.get("extra_line", "")) == MISSED,
		"[⑤] score %s · state '%s' · line '%s'" % [str(missed["score"]), str(missed.get("extra_state")), str(missed.get("extra_line"))])
	_expect(errs, int(missed["total"]) == int(missed_pay["base"]) + int(missed_pay["tip"]), "[⑤] 놓친 판의 돈 %s" % str(missed["total"]))
	var untaken_list: Array[Commission] = [_client("갑", 100)]
	var untaken_day := _day_of(untaken_list)
	var untaken := _fight(untaken_day, _thrust_record(), false)
	_expect(errs, int(untaken["score"]) == 100 and _extra_keys(untaken) == 0, "[⑤] 안 맡은 하루가 덤의 감점을 받음 score %s" % str(untaken["score"]))
	# ⑥ 없음: 본 조건 0점이면 놓침이 아니다
	var zero_list: Array[Commission] = [_client("갑", 0)]
	var zero_day := _day_of(zero_list)
	var zero := _fight(zero_day, _clean_record(), true)
	_expect(errs, str(zero.get("extra_state", "")) == "none", "[⑥] 0점 판의 extra_state '%s' (기대 none)" % str(zero.get("extra_state")))


## ⑦ 맡음은 그 손님 · 그 편 · 그 날에서만 산다.
func _check_memory(errs: Array[String]) -> void:
	var sent_guests: Array[Commission] = [_client("갑", 100), _client("을", 100)]
	var sent := _day_of(sent_guests)
	sent.take_extra()
	sent.decline()
	_expect(errs, sent.phase == DayState.Phase.COUNTER and sent.index == 1 and not sent.extra_taken() and sent.can_take_extra(), "[⑦] 돌려보낸 뒤 둘째 손님에서 맡음이 남음")
	var days_guests: Array[Commission] = [_client("갑", 100), _client("을", 100), _client("병", 100)]
	var day := _day_of(days_guests)
	_fight(day, _clean_record(), true)
	day.proceed()
	_expect(errs, day.phase == DayState.Phase.COUNTER and day.index == 1 and not day.extra_taken() and day.can_take_extra(), "[⑦] 끝낸 뒤 다음 손님에서 맡음이 남음")
	_fight(day, _clean_record())
	day.proceed()
	_fight(day, _clean_record())
	day.proceed()
	_expect(errs, day.phase == DayState.Phase.CLOSING, "[⑦] 하루가 폐점에 안 닿음")
	day.next_day()
	_expect(errs, day.phase == DayState.Phase.COUNTER and day.index == 0 and not day.extra_taken() and day.can_take_extra(), "[⑦] 다음 날 첫 손님에서 맡음이 남음")


## ⑧ 흥정과 함께(차례가 결과를 안 바꾼다) · 거절 · 짝 자리.
func _check_haggle_and_pair(errs: Array[String]) -> void:
	var results: Array[Dictionary] = []
	for haggle_first in [true, false]:
		var guests: Array[Commission] = [_client("갑", 100)]
		var day := _haggle_day(guests)
		if haggle_first:
			day.haggle(0)
			day.take_extra()
		else:
			day.take_extra()
			day.haggle(0)
		_expect(errs, day.haggle_state() == DayState.Haggle.AGREED and day.extra_taken(), "[⑧] 흥정 + 덤을 둘 다 못 맡음(%s)" % str(haggle_first))
		results.append(_fight(day, _clean_record()))
	for key in ["base", "tip", "tip_max", "total", "haggle_percent", "extra_tip"]:
		_expect(errs, results[0].get(key) == results[1].get(key), "[⑧] 차례에 따라 %s가 다름: %s / %s" % [key, str(results[0].get(key)), str(results[1].get(key))])
	var refuse_guests: Array[Commission] = [_client("갑", 100)]
	var refused_day := _haggle_day(refuse_guests)
	refused_day.haggle(99)
	var refused_rules := refused_day.haggle_refused_rules()
	var refused := _fight(refused_day, _clean_record(), true)
	var want_gain := DayState.boosted_tip_max(35, refused_rules) - DayState.boosted_tip_max(25, refused_rules)
	_expect(errs, int(refused.get("extra_tip", -1)) == want_gain, "[⑧] 거절당한 판의 extra_tip %s (기대 %d)" % [str(refused.get("extra_tip")), want_gain])
	# 짝 판: 덤이 없다 · 편 바꾸기는 옛 값
	var paired := _client("갑", 100)
	paired.partner = _client("짝", 100, false)
	var twin := _client("갑", 100, false)
	twin.partner = _client("짝", 100, false)
	var paired_list: Array[Commission] = [paired]
	var twin_list: Array[Commission] = [twin]
	var paired_day := _day_of(paired_list)
	var twin_day := _day_of(twin_list)
	_expect(errs, paired_day.offered_extra() == null and not paired_day.take_extra() and not paired_day.can_take_extra(), "[⑧] 짝 판에 덤이 보임")
	_expect(errs, paired_day.can_switch_side() == twin_day.can_switch_side() and paired_day.can_switch_side(), "[⑧] 덤이 편 바꾸기를 바꿈")


## ⑨ 저장은 덤과 상관없고, 결투 화면은 사본을 쥔다.
func _check_save_and_scene(errs: Array[String]) -> void:
	var guests: Array[Commission] = [_client("갑", 100)]
	var day := _day_of(guests)
	var before := day.saved_state()
	day.take_extra()
	_expect(errs, not before.is_empty() and before == day.saved_state(), "[⑨] 덤을 맡기 전후의 saved_state가 다름")
	# 실제 첫 피 의뢰에 덤을 붙인 하루로 결투 씬을 띄운다
	var source := load(FIRST_BLOOD_PATH) as Commission
	for take in [true, false]:
		var copy := source.duplicate() as Commission
		copy.opponent = Plain.of(source.opponent)
		copy.extra_order = _extra()
		var list_of: Array[Commission] = [copy]
		var scene_day := DayState.new(load(ECONOMY_PATH) as EconomyRules, _data_of(list_of))
		if take:
			scene_day.take_extra()
		scene_day.accept()
		var duel: Node = (load(Session.DUEL_PATH) as PackedScene).instantiate()
		duel.set("day", scene_day)
		duel.set("mouse_aim_enabled", false)
		duel.set("rng_seed", 1)
		_tree.root.add_child(duel)
		var shown: Commission = duel.get("commission")
		if take:
			_expect(errs, shown != null and shown.modifiers.size() == copy.modifiers.size() + 1, "[⑨] 맡은 판의 결투 의뢰에 덧조건이 안 얹힘")
		else:
			_expect(errs, is_same(shown, scene_day.current_commission()), "[⑨] 안 맡은 판의 결투 의뢰가 current_commission이 아님")
		duel.free()


# ================================================================ T557 데이터 규칙

func t557_data_rules() -> String:
	var errs: Array[String] = []
	for tree_path: String in [COMMISSION_DIR, TRIAL_DIR]:
		var all: Array[Commission] = CommissionLibrary.load_tree(tree_path)
		var partnered: Array[Commission] = []
		for c in all:
			if c.partner != null:
				partnered.append(c.partner)
		var n := 0
		for c in all:
			if c.extra_order == null:
				continue
			n += 1
			errs.append_array(_extra_problems(c, partnered.has(c)))
		print("INFO T557 덤 주문 판 %d (%s)" % [n, tree_path])
	# 음의 경우: 같은 검사 함수가 실패 글을 낸다
	var good := _client("바른", 100)
	_expect(errs, _extra_problems(good).is_empty(), "[음] 바른 덤이 실패: %s" % str(_extra_problems(good)))
	var own_mod := _client("제 덧조건", 100)
	own_mod.modifiers.append(_forbid(ForbidCondition.Kind.RETREAT))
	_expect(errs, not _extra_problems(own_mod).is_empty(), "[음] 제 덧조건이 있는 판이 통과함")
	var habit := _client("버릇", 100)
	habit.extra_order.modifier = _forbid(ForbidCondition.Kind.HABIT)
	_expect(errs, not _extra_problems(habit).is_empty(), "[음] 버릇 피하기 덤이 통과함")
	var hat := _client("모자", 100)
	var hat_target := TargetPartCondition.new()
	hat_target.target_part = DT.Part.HAT
	var hat_conditions: Array[CommissionCondition] = [hat_target]
	hat.conditions = hat_conditions
	var close := CloseFinishCondition.new()
	close.miss_penalty = 30
	hat.extra_order.modifier = close
	hat.extra_order.ask_line = "할 수 있다면 코앞에서 끝내 주십시오."
	_expect(errs, not _extra_problems(hat).is_empty(), "[음] 모자 판 + 밀착 덤이 통과함")
	var no_word := _client("낱말", 100)
	no_word.extra_order.ask_line = "할 수 있다면 조심해 주십시오."
	_expect(errs, not _extra_problems(no_word).is_empty(), "[음] 종류의 낱말이 빠진 ask_line이 통과함")
	_expect(errs, not _extra_problems(good, true).is_empty(), "[음] 누군가의 짝인 판의 덤이 통과함")
	_check_trial_pairs(errs)
	return _result(errs)


static func _penalty_value(modifier: CommissionCondition) -> int:
	if modifier is ForbidCondition:
		return (modifier as ForbidCondition).penalty_per
	if modifier is TimedCondition:
		return (modifier as TimedCondition).miss_penalty
	if modifier is CloseFinishCondition:
		return (modifier as CloseFinishCondition).miss_penalty
	return 0


## 덤 주문 하나의 데이터 규칙(5242)을 어긴 글. 두 트리와 음의 경우가 같은 함수를 쓴다. partnered는 누군가의 partner인 판이다.
func _extra_problems(c: Commission, partnered := false) -> Array[String]:
	var out: Array[String] = []
	var extra := c.extra_order
	if extra == null:
		return out
	var who := c.resource_path.get_file() if c.resource_path != "" else c.client_name
	if not c.modifiers.is_empty():
		out.append("[① %s] 제 modifiers가 비어 있지 않다" % who)
	var modifier := extra.modifier
	if modifier == null:
		out.append("[① %s] 덤의 modifier가 비었다" % who)
		return out
	var key := Meter.mod_key(modifier)
	if key == "":
		out.append("[① %s] 덧조건 클래스가 아니다" % who)
		return out
	if key == "HABIT":
		out.append("[① %s] 버릇 피하기는 덤이 될 수 없다" % who)
	if extra.tip_bonus < 1 or extra.tip_bonus > c.tip_max:
		out.append("[① %s] tip_bonus %d (1..%d 안이어야 함)" % [who, extra.tip_bonus, c.tip_max])
	if _penalty_value(modifier) <= 0:
		out.append("[① %s] 덤 덧조건의 감점 값이 0 이하" % who)
	if not DuelHud.has_meter(c):
		if key == "CLOSE":
			for condition in c.conditions:
				if condition is TargetPartCondition:
					var part := (condition as TargetPartCondition).target_part
					if part == DT.Part.HAT or part == DT.Part.SWORD_HAND:
						out.append("[② %s] 모자 · 칼 든 손 과녁에 밀착에서 끝내기" % who)
		if modifier is TimedCondition:
			var timed := modifier as TimedCondition
			if timed.bell_sec < 30 or timed.bell_sec > 120 or timed.miss_penalty <= 0:
				out.append("[② %s] 시간 창 bell_sec %d · miss_penalty %d" % [who, timed.bell_sec, timed.miss_penalty])
	if c.partner != null or partnered:
		out.append("[③ %s] 짝이 있는 판 · 누군가의 짝인 판에 덤이 있다" % who)
	if not extra.ask_line.begins_with("할 수 있다면") or extra.ask_line.length() > 34:
		out.append("[④ %s] ask_line '%s'는 '할 수 있다면'으로 시작하고 34자 이하여야 한다" % [who, extra.ask_line])
	for word: String in KIND_WORDS.get(key, []):
		if not extra.ask_line.contains(word):
			out.append("[④ %s] ask_line에 '%s'이 없다" % [who, word])
	for line: String in [extra.ask_line, extra.done_line, extra.missed_line]:
		for bad: String in ClientLine.FORBIDDEN:
			if line.contains(bad):
				out.append("[④ %s] '%s'에 쓰지 않는 글자 '%s'" % [who, line, bad])
	for line: String in [extra.done_line, extra.missed_line]:
		if line != "" and line.length() > 30:
			out.append("[④ %s] '%s'가 30자를 넘는다" % [who, line])
	return out


# ================================================================ T558 화면

func t558_screens() -> String:
	var errs: Array[String] = []
	_check_counter(errs)
	_check_paged(errs)
	_check_settlement(errs)
	_check_bubble(errs)
	_check_card(errs)
	_check_real_card(errs, FALLS_PATH)
	return _result(errs)


## ① 카운터: 덤 칸이 빈 판은 옛 그대로, 덤 판은 글과 단추.
func _check_counter(errs: Array[String]) -> void:
	var plain_list: Array[Commission] = [_client("갑", 100, false)]
	var plain_day := _day_of(plain_list)
	var plain_rules := plain_day.settle_rules()
	var plain_screen: Node = _d._spawn_screen(Session.COUNTER_PATH, plain_day)
	_expect(errs, not _d._has_node(plain_screen, "ExtraLine") and not _d._has_node(plain_screen, "ExtraOrder"), "[①] 덤 없는 카운터에 덤 노드가 있음")
	var want_pay: String = CounterScript.PAY_LINE % [DayState.boosted_base_max(45, plain_rules), DayState.boosted_tip_max(25, plain_rules)]
	_expect(errs, _d._label_text(plain_screen, "PayLine") == want_pay, "[①] 덤 없는 판의 PayLine '%s' (기대 '%s')" % [_d._label_text(plain_screen, "PayLine"), want_pay])
	plain_screen.free()
	var list_of: Array[Commission] = [_client("갑", 100)]
	var day := _day_of(list_of)
	var screen: Node = _d._spawn_screen(Session.COUNTER_PATH, day)
	var line: String = _d._label_text(screen, "ExtraLine")
	_expect(errs, line.begins_with("덤 주문 — ") and line.contains(ASK) and line.contains("팁 최대 +10"), "[①] ExtraLine '%s'" % line)
	var button := screen.find_child("ExtraOrder", true, false) as Button
	_expect(errs, button != null and not button.disabled, "[①] ExtraOrder 단추가 없거나 꺼져 있음")
	_d._press(screen, "ExtraOrder")
	_expect(errs, day.extra_taken(), "[①] 단추를 눌러도 덤을 못 맡음")
	_expect(errs, button != null and button.disabled and button.text == CounterScript.EXTRA_BUTTON_TAKEN, "[①] 맡은 뒤 단추 글 '%s'" % (button.text if button != null else ""))
	_expect(errs, _d._label_text(screen, "ExtraLine").begins_with("맡은 덤 주문 — "), "[①] 맡은 뒤 ExtraLine '%s'" % _d._label_text(screen, "ExtraLine"))
	var taken_rules := day.settle_rules()
	_expect(errs, _d._label_text(screen, "PayLine").contains("팁 최대 %d" % DayState.boosted_tip_max(35, taken_rules)), "[①] 맡은 뒤 PayLine '%s'" % _d._label_text(screen, "PayLine"))
	screen.free()


## ① 쪽으로 듣는 길: 덤 노드는 마지막 쪽 전에 숨어 있다.
func _check_paged(errs: Array[String]) -> void:
	var text: String = _pages._three_page_text()
	_expect(errs, DialoguePages.page_ends(text).size() == 3, "[①] 만든 사연이 3쪽이 아님")
	var commission := _client("쪽 손님", 100)
	commission.dialogue = text
	var list_of: Array[Commission] = [commission]
	var day := _day_of(list_of)
	var screen := (load(Session.COUNTER_PATH) as PackedScene).instantiate() as Control
	screen.set("day", day)
	screen.set("page_mode", DialoguePages.Mode.PAGED)
	_tree.root.add_child(screen)
	_expect(errs, bool(screen.call("is_paging")), "[①] 쪽으로 듣는 중이 아님")
	for node_name in ["ExtraLine", "ExtraOrder"]:
		var node := screen.find_child(node_name, true, false) as CanvasItem
		_expect(errs, node != null and not node.is_visible_in_tree(), "[①] 쪽을 듣는 중인데 %s가 보임" % node_name)
	screen.free()


## ③ 정산: 줄 · 팁 이름.
func _check_settlement(errs: Array[String]) -> void:
	# 거절당한 흥정만(덤 칸이 빈 판): 옛 글, 덤 줄 없음
	var plain_list: Array[Commission] = [_client("갑", 100, false)]
	var plain_day := _haggle_day(plain_list)
	plain_day.haggle(99)
	_fight(plain_day, _clean_record())
	var plain_screen: Node = _d._spawn_screen(Session.SETTLEMENT_PATH, plain_day)
	_expect(errs, Ui.all_text(plain_screen).contains("팁  (흥정 거절 -50%)") and not _d._has_node(plain_screen, "ExtraOrderLine") and not _d._has_node(plain_screen, "ExtraOrderNote"),"[③] 덤 칸이 빈 정산의 팁 이름이 옛 글이 아님")
	plain_screen.free()
	# 해냄 · 놓침 · 없음 · 공통 문구
	var cases := [
		{"score": 100, "record": "clean", "done": DONE, "want": "덤 주문을 해냈다 — " + DONE},
		{"score": 100, "record": "clean", "done": "", "want": "덤 주문을 해냈다 — " + SettlementScript.EXTRA_DONE_WORDS},
		{"score": 100, "record": "thrust", "done": DONE, "want": "덤 주문을 놓쳤다 — " + MISSED},
		{"score": 0, "record": "clean", "done": DONE, "want": ""},
	]
	for case: Dictionary in cases:
		var commission := _client("갑", int(case["score"]))
		commission.extra_order.done_line = String(case["done"])
		var list_of: Array[Commission] = [commission]
		var day := _day_of(list_of)
		_fight(day, _thrust_record() if case["record"] == "thrust" else _clean_record(), true)
		var screen: Node = _d._spawn_screen(Session.SETTLEMENT_PATH, day)
		var label := screen.find_child("ExtraOrderLine", true, false) as Label
		if String(case["want"]) == "":
			_expect(errs, label == null, "[③] 0점 판에 ExtraOrderLine이 있음")
		else:
			_expect(errs, label != null and label.text == case["want"], "[③] ExtraOrderLine '%s' (기대 '%s')" % [label.text if label != null else "(없음)", case["want"]])
			var note := screen.find_child("ExtraOrderNote", true, false) as Control
			_expect(errs, note != null and label != null and note.is_ancestor_of(label), "[③] ExtraOrderNote가 없거나 ExtraOrderLine의 조상이 아님")
			if note != null:
				var nr := note.get_global_rect()
				_expect(errs, nr.position.y >= 542.0 and nr.end.y <= 590.0 and nr.position.x >= 410.0 and nr.end.x <= 1240.0, "[③] ExtraOrderNote의 자리 %s가 평판 줄 아래 · 단추 위 · x 410~1240 안이 아님" % str(nr))
		screen.free()
	# 놓침 + 거절: 팁 이름의 조각 둘
	var both := _client("갑", 100)
	var both_list: Array[Commission] = [both]
	var both_day := _haggle_day(both_list)
	both_day.haggle(99)
	var both_result := _fight(both_day, _thrust_record(), true)
	var both_screen: Node = _d._spawn_screen(Session.SETTLEMENT_PATH, both_day)
	var want_name := "팁  (흥정 거절 -50%% · 덤 주문 +%d)" % int(both_result.get("extra_tip", 0))
	_expect(errs, int(both_result.get("extra_tip", 0)) > 0 and Ui.all_text(both_screen).contains(want_name), "[③] 놓침 + 거절의 팁 이름이 '%s'가 아님" % want_name)
	both_screen.free()


## ② 시험 둘을 넣은 하루의 카운터: 말풍선 판이 제 칸(BUBBLE_RECT)보다 커지지 않는다 — 맡기 전 · 맡은 뒤.
func _check_bubble(errs: Array[String]) -> void:
	for entry: Array in [[R10B_BLOOD, 0, []], [R10B_HOLD, 0, []], [FALLS_PATH, 13, []]]:
		var path: String = entry[0]
		var list_of: Array[Commission] = [load(path) as Commission]
		var day := DayState.new(load(ECONOMY_PATH) as EconomyRules, _data_of(list_of))
		if int(entry[1]) > 0:
			day.day_number = int(entry[1])
			day.flags = PackedStringArray(entry[2] as Array)
		var screen: Node = _d._spawn_screen(Session.COUNTER_PATH, day)
		# 맡기 전의 두 줄 글은 글꼴로 잰다 — 헤드리스에서는 줄바꿈 라벨의 높이가 폭이 서기 전 값으로 남는다(counter_pages_tests 933행의 길).
		var untaken := screen.find_child("ExtraLine", true, false) as Label
		var untaken_text := untaken.text if untaken != null else ""
		# 맡기 전에도 한 번 배치해 둔다 — 그래야 맡은 뒤의 한 줄 글이 제 높이로 선다.
		_pages._layout_now(screen)
		_pages._layout_now(screen)
		for taken in [true]:
			_d._press(screen, "ExtraOrder")
			_pages._layout_now(screen)
			_pages._layout_now(screen)
			var dialogue := screen.find_child("Dialogue", true, false) as Control
			if dialogue == null:
				errs.append("[② %s] Dialogue 노드가 없음" % path.get_file())
				break
			# 찍기 러너의 counterfit과 같은 길: 판의 높이와 글 바닥을 잰다(줄바꿈 라벨의 최소 크기는 폭이 서기 전 값이라 못 쓴다).
			var walk: Node = dialogue
			while walk != null and not (walk is PanelContainer):
				walk = walk.get_parent()
			var bubble := walk as Control
			if bubble == null:
				errs.append("[② %s] 말풍선 판이 없음" % path.get_file())
				break
			var tall := bubble.size.y
			var text_bottom := 0.0
			for label in bubble.find_children("*", "Label", true, false):
				if (label as Label).is_visible_in_tree():
					text_bottom = maxf(text_bottom, (label as Label).get_global_rect().end.y)
			var panel_bottom := bubble.get_global_rect().end.y
			print("INFO T558 ② %s 말풍선 %.0f / %.0f · 글 바닥 %.0f / %.0f (%s)" % [path.get_file(), tall, CounterScript.BUBBLE_RECT.size.y, text_bottom, panel_bottom, "맡은 뒤" if taken else "맡기 전"])
			_expect(errs, tall <= CounterScript.BUBBLE_RECT.size.y, "[②] %s 말풍선 높이 %.0f가 %.0f보다 큼(%s)" % [path.get_file(), tall, CounterScript.BUBBLE_RECT.size.y, str(taken)])
			_expect(errs, text_bottom <= panel_bottom, "[②] %s 글 바닥 %.0f가 판 바닥 %.0f를 넘음(%s)" % [path.get_file(), text_bottom, panel_bottom, str(taken)])
			# 맡기 전: 한 줄에서 늘어나는 높이가 덤 줄 밑의 빈자리 안이어야 한다.
			var extra := bubble.find_child("ExtraLine", true, false) as Label
			var below := bubble.find_child("HaggleLine", true, false) as Control
			if below == null or not below.is_visible_in_tree():
				below = bubble.find_child("PayLine", true, false) as Control
			if extra == null or below == null or untaken_text == "":
				errs.append("[② %s] 덤 줄 · 그 밑 줄을 못 찾음" % path.get_file())
				break
			var font: Font = extra.get_theme_font("font")
			var need := font.get_multiline_string_size(untaken_text, HORIZONTAL_ALIGNMENT_LEFT, extra.size.x, extra.get_theme_font_size("font_size")).y
			var room := below.get_global_rect().position.y - extra.get_global_rect().end.y
			print("INFO T558 ② %s 맡기 전 덤 글 높이 %.0f(한 줄 %.0f) · 빈자리 %.0f" % [path.get_file(), need, extra.size.y, room])
			_expect(errs, need - extra.size.y <= room, "[②] %s 맡기 전 덤 글이 %.0f 늘어 빈자리 %.0f를 넘음" % [path.get_file(), need - extra.size.y, room])
		screen.free()


## 시작 단추의 pressed에 묶인 Commission. 없으면 null.
func _bound_commission(button: Button) -> Commission:
	for connection in button.pressed.get_connections():
		var args: Array = (connection["callable"] as Callable).get_bound_arguments()
		if not args.is_empty() and args[0] is Commission:
			return args[0] as Commission
	return null


## ④ 연습 카드: 덤 판만 둘째 단추 · 세로 상자, 덤 없는 판은 옛 노드 나무.
func _check_card(errs: Array[String]) -> void:
	var no_trials: Array[OpponentData] = []
	var no_spare: Array[AttackData] = []
	var sources: Array[Commission] = [load(R10B_HOLD) as Commission, load(FIRST_BLOOD_PATH) as Commission]
	var select: Node = (load(Session.SELECT_PATH) as PackedScene).instantiate()
	select.set("trial_source", no_trials)
	select.set("spare_source", no_spare)
	select.set("commission_source", sources)
	select.set("use_sources", true)
	_tree.root.add_child(select)
	select.call("pick_commission", 0)
	var extra_button := select.find_child("CommissionStartExtra", true, false) as Button
	var bound: Commission = _bound_commission(extra_button) if extra_button != null else null
	_expect(errs, extra_button != null and extra_button.tooltip_text.contains(sources[0].extra_order.ask_line), "[④] 덤 판 카드에 CommissionStartExtra가 없거나 도움말에 ask_line이 없음")
	_expect(errs, bound != null and bound.modifiers.size() == 1, "[④] 둘째 단추가 modifiers 1인 사본을 못 넘김")
	var margin := select.find_child("ScreenMargin", true, false) as Control
	var tall := margin.get_combined_minimum_size().y if margin != null else -1.0
	print("INFO T558 ④ 덤 판 카드 ScreenMargin 높이 %.0f / 720" % tall)
	_expect(errs, tall > 0.0 and tall <= 720.0, "[④] 덤 판 카드의 ScreenMargin 최소 높이 %.0f" % tall)
	select.call("pick_commission", 1)
	var start := select.find_child("CommissionStart", true, false) as Button
	_expect(errs, select.find_child("CommissionStartExtra", true, false) == null and select.find_child("CommissionStarts", true, false) == null, "[④] 덤 없는 카드에 덤 노드가 있음")
	_expect(errs, start != null and start.get_parent() is HBoxContainer, "[④] 덤 없는 카드의 CommissionStart 부모가 HBoxContainer가 아님")
	select.get_parent().remove_child(select)
	select.free()
	SelectScript._opening_day = 1
	SelectScript._style_tier = 0
	SelectScript._picked_opponent = 0
	SelectScript._picked_commission = 0


## ④ 진짜 판의 연습 카드: 덤 단추 · 도움말의 ask_line · 사본의 덧조건 하나 · 카드 높이.
func _check_real_card(errs: Array[String], path: String) -> void:
	var no_trials: Array[OpponentData] = []
	var no_spare: Array[AttackData] = []
	var sources: Array[Commission] = [load(path) as Commission]
	var select: Node = (load(Session.SELECT_PATH) as PackedScene).instantiate()
	select.set("trial_source", no_trials)
	select.set("spare_source", no_spare)
	select.set("commission_source", sources)
	select.set("use_sources", true)
	_tree.root.add_child(select)
	select.call("pick_commission", 0)
	var extra_button := select.find_child("CommissionStartExtra", true, false) as Button
	var bound: Commission = _bound_commission(extra_button) if extra_button != null else null
	_expect(errs, extra_button != null and extra_button.tooltip_text.contains(sources[0].extra_order.ask_line), "[④ %s] 카드에 CommissionStartExtra가 없거나 도움말에 ask_line이 없음" % path.get_file())
	_expect(errs, bound != null and bound.modifiers.size() == 1, "[④ %s] 둘째 단추가 modifiers 1인 사본을 못 넘김" % path.get_file())
	var margin := select.find_child("ScreenMargin", true, false) as Control
	var tall := margin.get_combined_minimum_size().y if margin != null else -1.0
	print("INFO T558 ④ %s 카드 ScreenMargin 높이 %.0f / 720" % [path.get_file(), tall])
	_expect(errs, tall > 0.0 and tall <= 720.0, "[④ %s] 카드의 ScreenMargin 최소 높이 %.0f" % [path.get_file(), tall])
	select.get_parent().remove_child(select)
	select.free()
	SelectScript._opening_day = 1
	SelectScript._style_tier = 0
	SelectScript._picked_opponent = 0
	SelectScript._picked_commission = 0


# ================================================================ C2: 시험 둘

## T556 ① C2: 시험 `.tres`로 사본을 만든 뒤 다시 load해도 원본이 그대로(캐시의 같은 객체).
func _check_trial_copy(errs: Array[String]) -> void:
	for path: String in [R10B_BLOOD, R10B_HOLD, FALLS_PATH]:
		var source := load(path) as Commission
		var mods := source.modifiers.size()
		var tip := source.tip_max
		var extra := source.extra_order
		var copy := source.with_extra_order()
		_expect(errs, not is_same(copy, source) and copy.modifiers.size() == mods + 1 and copy.tip_max == tip + extra.tip_bonus, "[① %s] 사본의 modifiers · tip_max가 맞지 않음" % path.get_file())
		var again := load(path) as Commission
		_expect(errs, is_same(again, source) and again.modifiers.size() == mods and again.tip_max == tip and is_same(again.extra_order, extra), "[① %s] 사본을 만든 뒤 원본이 바뀜" % path.get_file())


## T557 ⑤: 시험 r10b_ 판이 둘이고 짝이 정해진 그대로.
func _check_trial_pairs(errs: Array[String]) -> void:
	var pairs: Array[String] = []
	for c: Commission in CommissionLibrary.load_tree(TRIAL_DIR):
		if not c.resource_path.get_file().begins_with("r10b_"):
			continue
		if c.extra_order == null:
			errs.append("[⑤ %s] extra_order가 비었다" % c.resource_path.get_file())
			continue
		for cond in c.conditions:
			var key := Meter.cond_key(cond)
			if key == "" and cond is FirstBloodCondition:
				key = "FIRST_BLOOD"
			pairs.append(key + "+" + Meter.mod_key(c.extra_order.modifier))
	pairs.sort()
	_expect(errs, pairs == ["FIRST_BLOOD+RETREAT", "HOLD+THRUST"], "[⑤] 시험 r10b_ 판의 짝이 %s" % str(pairs))


func _ev_attack(t: float, result: int, direction: int) -> Dictionary:
	return {"type": DuelRecord.ATTACK, "t": t, "result": result, "part": DT.Part.TORSO, "direction": direction, "height": DT.Height.MID,
		"distance": DT.Distance.ENGAGE, "pressed_distance": DT.Distance.ENGAGE, "lunge": false}


func _ev_block(t: float) -> Dictionary:
	return {"type": DuelRecord.STRIKE, "t": t, "result": DT.StrikeResult.BLOCKED, "situation": -1, "recovery": 0.0}


func _ev_distance(t: float, distance: int) -> Dictionary:
	return {"type": DuelRecord.DISTANCE, "t": t, "distance": distance, "by": "player"}


## 돈 표의 줄(0 안 맡음 · 1 깨끗 · 2 한 번 어김 · 3 두 번 어김)에 맞는 기록. 줄 0은 어긴 길을 걷지만 안 맡았으니 100점이다.
func _money_record(trial: String, line: int) -> DuelRecord:
	if trial == "falls":
		var times: Array = [[40.0, 80.0, 124.0], [5.0, 12.0, 19.0], [40.0, 80.0, 124.0], [40.0, 80.0]][line]
		var fell: DuelRecord = _d._record(DT.EndReason.TIME_UP if line == 3 else DT.EndReason.CONDITION, times[times.size() - 1] + 1.0)
		if line == 3:
			fell.elapsed = 150.0
		for t in times:
			fell.add({"type": DuelRecord.STAGGER_START, "t": t, "end_time": t + 3.0})
		return fell
	var record: DuelRecord = _d._record(DT.EndReason.CONDITION)
	if trial == "blood":
		var retreats: int = [1, 0, 1, 2][line]
		for i in retreats:
			record.add(_ev_distance(3.0 + 4.0 * i, DT.Distance.FAR))
			record.add(_ev_distance(5.0 + 4.0 * i, DT.Distance.ENGAGE))
		record.add(_ev_attack(12.0, DT.AttackResult.HIT, DT.Direction.LEFT))
		return record
	for i in 8:
		record.add(_ev_block(3.0 + 2.0 * i))
	if line == 3:
		record.add(_ev_attack(19.0, DT.AttackResult.GRAZE, DT.Direction.CENTER))
	record.add(_ev_attack(20.0, DT.AttackResult.HIT, DT.Direction.LEFT if line == 1 else DT.Direction.CENTER))
	return record


## 시험 하나 · 줄 하나를 진짜 경제 규칙의 하루로 끝내고 정산 합을 돌려준다(점수가 안 맞으면 -1).
func _money(errs: Array[String], trial: String, haggle: bool, line: int) -> int:
	var source := load(MONEY_PATHS[trial]) as Commission
	var list_of: Array[Commission] = [source]
	var day := DayState.new(load(ECONOMY_PATH) as EconomyRules, _data_of(list_of))
	if haggle:
		day.haggle(0)
		_expect(errs, day.haggle_state() == DayState.Haggle.AGREED, "[⑩ %s] 흥정이 받아들여지지 않음" % trial)
	if line > 0:
		day.take_extra()
	day.accept()
	day.finish_duel(_money_record(trial, line))
	var result := day.last_result()
	if int(result["score"]) != MONEY_SCORES[line]:
		errs.append("[⑩ %s %s 줄%d] 점수 %s (기대 %d)" % [trial, "흥정" if haggle else "그냥", line, str(result["score"]), MONEY_SCORES[line]])
		return -1
	return int(result["total"])


## ⑪ 시간 창 덤의 해냄 가름(R10d 5280): 조건으로 끝난 판만 해냄, 시간이 다 된 판은 "none", 금지 덤은 옛 그대로.
func _check_timed_done(errs: Array[String]) -> void:
	var bell := TimedCondition.new()
	bell.kind = TimedCondition.Kind.BEFORE
	bell.bell_sec = 30
	bell.miss_penalty = 25
	var timed_a := _client("종", 100)
	timed_a.extra_order.modifier = bell
	var record_a: DuelRecord = _d._record(DT.EndReason.CONDITION, 20.0)
	var result_a := _fight(_day_of([timed_a]), record_a, true)
	_expect(errs, str(result_a.get("extra_state")) == "done" and int(result_a["score"]) == 100,
		"[⑪ 가] 종 전에 조건으로 끝났는데 %s · 점수 %s" % [str(result_a.get("extra_state")), str(result_a.get("score"))])
	var timed_b := _client("종", 100)
	timed_b.extra_order.modifier = bell
	var record_b: DuelRecord = _d._record(DT.EndReason.CONDITION, 40.0)
	var result_b := _fight(_day_of([timed_b]), record_b, true)
	_expect(errs, str(result_b.get("extra_state")) == "missed" and int(result_b["score"]) == 75 and str(result_b.get("extra_line")) == MISSED,
		"[⑪ 나] 종 뒤 40초: %s · 점수 %s" % [str(result_b.get("extra_state")), str(result_b.get("score"))])
	var timed_c := _client("종", 50)
	timed_c.extra_order.modifier = bell
	var record_c: DuelRecord = _d._record(DT.EndReason.TIME_UP, 150.0)
	var result_c := _fight(_day_of([timed_c]), record_c, true)
	_expect(errs, str(result_c.get("extra_state")) == "none" and int(result_c["score"]) == 50,
		"[⑪ 다] 시간이 다 된 판: %s · 점수 %s" % [str(result_c.get("extra_state")), str(result_c.get("score"))])
	var forbid_d := _client("금지", 50)
	var record_d: DuelRecord = _d._record(DT.EndReason.TIME_UP, 150.0)
	var result_d := _fight(_day_of([forbid_d]), record_d, true)
	_expect(errs, str(result_d.get("extra_state")) == "done",
		"[⑪ 라] 금지 덤은 시간이 다 된 판도 옛 그대로 done이어야 함: %s" % str(result_d.get("extra_state")))


## T561 진짜 판의 덤 주문(R10d 5278~5283): 판 · 짝 · 값 · 종 · 해냄 구간 · 돈 표의 짝 · 정산 줄 길이.
func t561_real_extra() -> String:
	var errs: Array[String] = []
	var found: Dictionary = {}
	for c: Commission in CommissionLibrary.load_tree(COMMISSION_DIR):
		if c.extra_order != null:
			found[c.resource_path.get_file()] = c
	var names: Array = found.keys()
	names.sort()
	var want_names: Array = REAL_EXTRA.keys()
	want_names.sort()
	_expect(errs, names == want_names, "[①] 덤 주문이 붙은 진짜 판 %s (기대 %s)" % [str(names), str(want_names)])
	var tip_floor: int = (load(ECONOMY_PATH) as EconomyRules).tip_floor
	for file: String in names:
		var c: Commission = found[file]
		var extra: ExtraOrder = c.extra_order
		var pair := Meter.cond_key(c.conditions[0]) + "+" + Meter.mod_key(extra.modifier)
		_expect(errs, pair == str(REAL_EXTRA.get(file, "")), "[② %s] 짝 %s" % [file, pair])
		var penalty := _penalty_value(extra.modifier)
		_expect(errs, penalty == 25, "[③ %s] 덤 감점 %d (기대 25)" % [file, penalty])
		_expect(errs, extra.tip_bonus == ceili(c.tip_max / 2.0), "[③ %s] 팁 몫 %d (기대 %d)" % [file, extra.tip_bonus, ceili(c.tip_max / 2.0)])
		if extra.modifier is TimedCondition:
			var bell := extra.modifier as TimedCondition
			_expect(errs, bell.kind == TimedCondition.Kind.BEFORE and bell.bell_sec == FALLS_BELL and bell.bell_sec >= 30 and bell.bell_sec <= 120,
				"[③ %s] 종 %s · 종류 %d (기대 전에 %d)" % [file, str(bell.bell_sec), bell.kind, FALLS_BELL])
		_expect(errs, penalty < 100 - tip_floor, "[④ %s] 덤 한 번 감점 %d가 팁 문턱 여유 %d 이상" % [file, penalty, 100 - tip_floor])
		_expect(errs, c.modifiers.is_empty() and c.partner == null,"[⑥ %s] modifiers가 비지 않았거나 partner가 있음" % file)
		var done_len := (SettlementScript.EXTRA_DONE % extra.done_line).length()
		var missed_len := (SettlementScript.EXTRA_MISSED % extra.missed_line).length()
		_expect(errs, done_len <= ClientLine.SETTLE_MAX and missed_len <= ClientLine.SETTLE_MAX, "[⑦ %s] 정산 줄 %d · %d자 (상한 %d)" % [file, done_len, missed_len, ClientLine.SETTLE_MAX])
		print("INFO T561 진짜 덤 판 %s · 짝 %s · 종 %s" % [file, pair, str(extra.modifier.get("bell_sec")) if extra.modifier is TimedCondition else "-"])
	return _result(errs)


## ⑩ 돈 표: 시험 둘 × 흥정 둘 × 줄 넷의 정산 합을 상수 표 MONEY와 견준다.
func _check_money(errs: Array[String]) -> void:
	for trial: String in MONEY:
		for key: String in ["plain", "haggle"]:
			var want: Array = (MONEY[trial] as Dictionary)[key]
			var got: Array[int] = []
			for line in 4:
				got.append(_money(errs, trial, key == "haggle", line))
			print("INFO T556 ⑩ %s %s 합 %s (표 %s)" % [trial, key, str(got), str(want)])
			for line in 4:
				_expect(errs, got[line] == int(want[line]), "[⑩ %s %s 줄%d] 정산 합 %d (표 %d)" % [trial, key, line, got[line], int(want[line])])
