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
const PathTests := preload("res://tests/difficulty_path_tests.gd")
const PoolModTests := preload("res://tests/pool_mod_tests.gd")

const COMMISSION_DIR := "res://data/commissions"
const TRIAL_DIR := "res://data/trials"
const FIRST_BLOOD_PATH := "res://data/commissions/first_blood.tres"
const ECONOMY_PATH := "res://data/economy_rules.tres"
const R10B_BLOOD := "res://data/trials/r10b_blood_stand.tres"
const R10B_HOLD := "res://data/trials/r10b_hold_no_thrust.tres"
const FALLS_PATH := "res://data/commissions/variants/bet_falls.tres"
## R10d(5278): 덤 주문이 붙은 진짜 판과 짝. 판을 더하거나 빼면 이 표와 T490 · T562 · 판 R14를 함께 고친다.
## R11c(5353): 띠 2의 두 판 relic_1 · customs_dice — 값은 T575가 첫날의 띠로 본다.
const REAL_EXTRA := {
	"bet_falls.tres": "SPAR+TOUCHED", "washer_ledger.tres": "HOLD+THRUST",
	"relic_1.tres": "FIRST_BLOOD+TOUCHED", "customs_dice.tres": "FIRST_BLOOD+CLOSE",
}
## R11c가 더한 판 줄기. 같은 상대 · 같은 종류의 덧조건 + 덤 판은 나무 전체에서 둘 이하(T575 ⑤).
const R11C_FILES: Array[String] = ["relic_1", "customs_dice"]
## 시간 창 덤 판의 줄기 → [그날 단의 봇 평균 판 길이 L, 화면 단, 걸음](T573의 PATH_LEN 꼴). 지금 시간 창 덤은 없다.
const EXTRA_LEN := {}
const RELIC_PATH := "res://data/commissions/chains/relic_1.tres"
const DICE_PATH := "res://data/commissions/variants/customs_dice.tres"
const MONEY_FILES := {"bet_falls.tres": "falls", "washer_ledger.tres": "washer", "relic_1.tres": "relic", "customs_dice.tres": "dice"}
const WASHER_PATH := "res://data/commissions/variants/washer_ledger.tres"
const USURER_PATH := "res://data/commissions/variants/first_blood_usurer.tres"
const POOR_PATH := "res://data/commissions/variants/first_blood_poor.tres"
# T562: 말풍선 한도(BUBBLE_RECT 높이 440 · 글 바닥 494), 안쪽 글 폭 = 말풍선 폭 − 좌우 여백 44.
const BUBBLE_TALL_MAX := 440.0
const BUBBLE_BOTTOM_MAX := 494.0
const BUBBLE_TEXT_WIDTH := 786.0
# 찍기의 카드 꼴 날(ui_shots.gd) — 판 파일 이름으로 찾는다(duplicate(true) 사본은 resource_path가 빈다). 없으면 1일차 · 빈 플래그.
const CARD_DAYS := {
	"washer_ledger.tres": [6, ["tomaso_helped", "sparred_master"]],
	"bet_falls.tres": [13, []],
	"relic_1.tres": [62, []],
	"customs_dice.tres": [72, []],
}
# T562 ⑤a 반증: R10d 때의 두 줄 글과 그때 counterfit이 잰 수(5285 — counter-washer-ledger 830x459 · 글 바닥 513).
const R10D_OFFER := "덤 주문 — %s\n맡으면 %s, 팁 최대 +%d"
const R10D_ASK := "할 수 있다면 다 받은 뒤에도 찌르지는 말아 주세요."
const R10D_DONE := "세라피나가 장부를 뒤져도 찌른 데가 없대요."
const R10D_MISSED := "세라피나가 찌른 자리에 밑줄을 그었대요."
const R10D_TALL := 459.0
const R10D_BOTTOM := 513.0
const MONEY_PATHS := {"blood": R10B_BLOOD, "hold": R10B_HOLD, "falls": FALLS_PATH, "washer": WASHER_PATH, "relic": RELIC_PATH, "dice": DICE_PATH}
## 시험 둘의 돈 표(T556 ⑩, 판 R13 ④의 표): 줄 = [안 맡음 100점 · 맡음 100점 · 맡고 한 번 어김 75점 · 맡고 두 번 어김 50점]의 정산 합(보수 + 팁).
## 평판 덧붙임 0 · 업그레이드 없음 기준. 값은 규칙에서 손셈한 것 — 값을 고치면 판 R13 표도 고친다.
## falls는 세 번 넘어뜨리고 줄마다 맞은 횟수만 다르다(R11r2 5336 — 맞음 금지 덤, 점수 사다리가 같아 표는 그대로).
const MONEY := {
	"falls": {"plain": [100, 115, 102, 44], "haggle": [121, 136, 76, 46]},
	"blood": {"plain": [45, 53, 46, 19], "haggle": [54, 62, 33, 20]},
	"hold": {"plain": [60, 70, 62, 25], "haggle": [72, 82, 44, 26]},
	"washer": {"plain": [60, 70, 62, 25], "haggle": [72, 82, 44, 26]},
	# R11c 손셈(규칙: 전액 기준 80 · 팁 문턱 70 · 흥정 +30%에 전액 100): relic 보수 45 · 팁 25(+17), dice 보수 50 · 팁 25(+17). dice는 밀착 덤이라 줄이 셋이다.
	"relic": {"plain": [70, 87, 65, 23], "haggle": [84, 101, 41, 23]},
	"dice": {"plain": [75, 92, 56], "haggle": [90, 107, 42]},
}
const MONEY_SCORES: Array[int] = [100, 100, 75, 50]
## 점수 사다리가 MONEY_SCORES와 다른 시험. 맞음 금지 -30은 70 · 40, 밀착 덤 -35는 한 번뿐이라 65.
const MONEY_LADDER := {"relic": [100, 100, 70, 40], "dice": [100, 100, 65]}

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
		{"id": "T562", "name": "덤 판의 카운터 말풍선: 높이 · 글 바닥 · 덤 한 줄 (R10d의 두 줄 꼴 반증)", "fn": t562_bubble},
		{"id": "T561","name": "진짜 판의 덤 주문: 판 · 짝 · 값 · 종 · 한 번 놓쳐도 해냄 구간 · 돈 표의 짝 · 정산 줄 길이", "fn": t561_real_extra},
		{"id": "T575", "name": "덤의 띠: 진짜 판의 감점 · 팁 몫 · 돈 표의 부호가 첫날의 띠를 따름 · 같은 상대 같은 종류 둘 이하 · 반증 (R11c D6)", "fn": t575_extra_band},
		{"id": "T576", "name": "덤만으로 반쯤: 덤으로 팁 구간에서 내려온 판은 공통 문구 · 본 조건도 깎인 판과 안 맡은 판은 의뢰인의 줄 그대로 (R11c D2)", "fn": t576_extra_only_partial},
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
	_check_card(errs)
	_check_real_card(errs, FALLS_PATH)
	_check_real_card(errs, WASHER_PATH)
	_check_real_card(errs, RELIC_PATH)
	_check_real_card(errs, DICE_PATH)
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
	_expect(errs, line == "덤 주문 — " + ASK and not line.contains("\n"), "[①] ExtraLine '%s' (기대 '덤 주문 — %s' 한 줄)" % [line, ASK])
	var button := screen.find_child("ExtraOrder", true, false) as Button
	_expect(errs, button != null and not button.disabled, "[①] ExtraOrder 단추가 없거나 꺼져 있음")
	var want_help: String = CounterScript.EXTRA_HELP % [list_of[0].extra_order.modifier.describe(), day.extra_tip_gain()]
	_expect(errs, button != null and button.tooltip_text == want_help and button.tooltip_text.contains("팁 최대 +10"), "[①] 단추 도움말 '%s' (기대 '%s')" % [button.tooltip_text if button != null else "(없음)", want_help])
	_d._press(screen, "ExtraOrder")
	_expect(errs, day.extra_taken(), "[①] 단추를 눌러도 덤을 못 맡음")
	_expect(errs, button != null and button.disabled and button.text == CounterScript.EXTRA_BUTTON_TAKEN, "[①] 맡은 뒤 단추 글 '%s'" % (button.text if button != null else ""))
	_expect(errs, _d._label_text(screen, "ExtraLine").begins_with("맡은 덤 주문 — "), "[①] 맡은 뒤 ExtraLine '%s'" % _d._label_text(screen, "ExtraLine"))
	_expect(errs, button != null and button.tooltip_text == "", "[①] 맡은 뒤 단추 도움말 '%s'가 비어 있지 않음" % (button.tooltip_text if button != null else ""))
	var taken_rules := day.settle_rules()
	_expect(errs, _d._label_text(screen, "PayLine").contains("팁 최대 %d" % DayState.boosted_tip_max(35, taken_rules)), "[①] 맡은 뒤 PayLine '%s'" % _d._label_text(screen, "PayLine"))
	screen.free()
	# 흥정을 거절당한 하루: 도움말의 +n은 그때의 오르는 팁 최대를 따르고 말풍선 줄에는 팁이 없다.
	var refused_list: Array[Commission] = [_client("을", 100)]
	var refused_day := _haggle_day(refused_list)
	refused_day.haggle(99)
	var refused_screen: Node = _d._spawn_screen(Session.COUNTER_PATH, refused_day)
	var refused_button := refused_screen.find_child("ExtraOrder", true, false) as Button
	var refused_gain: int = refused_day.extra_tip_gain()
	_expect(errs, refused_button != null and refused_button.tooltip_text.ends_with("팁 최대 +%d" % refused_gain), "[①] 흥정 거절 뒤 단추 도움말 '%s'의 +n이 %d가 아님" % [refused_button.tooltip_text if refused_button != null else "(없음)", refused_gain])
	_expect(errs, not _d._label_text(refused_screen, "ExtraLine").contains("팁"), "[①] 흥정 거절 뒤 ExtraLine '%s'에 팁이 있음" % _d._label_text(refused_screen, "ExtraLine"))
	refused_screen.free()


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
	for path: String in [R10B_BLOOD, R10B_HOLD, FALLS_PATH, WASHER_PATH]:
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
		var times: Array = [40.0, 80.0, 124.0]
		var fell: DuelRecord = _d._record(DT.EndReason.CONDITION, 125.0)
		for t in times:
			fell.add({"type": DuelRecord.STAGGER_START, "t": t, "end_time": t + 3.0})
		var touches: int = [1, 0, 1, 2][line]
		for i in touches:
			fell.add({"type": DuelRecord.STRIKE, "t": 50.0 + 20.0 * i, "result": DT.StrikeResult.GRAZE, "situation": -1, "recovery": 0.0, "posture_loss": 1})
		return fell
	var record: DuelRecord = _d._record(DT.EndReason.CONDITION)
	if trial == "relic":
		var relic_touches: int = [1, 0, 1, 2][line]
		for i in relic_touches:
			record.add({"type": DuelRecord.STRIKE, "t": 3.0 + 4.0 * i, "result": DT.StrikeResult.GRAZE, "situation": -1, "recovery": 0.0, "posture_loss": 1})
		record.add(_ev_attack(20.0, DT.AttackResult.HIT, DT.Direction.LEFT))
		return record
	if trial == "dice":
		var finish := _ev_attack(12.0, DT.AttackResult.HIT, DT.Direction.LEFT)
		if line == 1:
			finish["distance"] = DT.Distance.CLOSE
			finish["pressed_distance"] = DT.Distance.CLOSE
		record.add(finish)
		return record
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
	var ladder: Array = MONEY_LADDER.get(trial, MONEY_SCORES)
	if int(result["score"]) != int(ladder[line]):
		errs.append("[⑩ %s %s 줄%d] 점수 %s (기대 %d)" % [trial, "흥정" if haggle else "그냥", line, str(result["score"]), int(ladder[line])])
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
		var pair := _cond_key(c.conditions[0]) + "+" + Meter.mod_key(extra.modifier)
		_expect(errs, pair == str(REAL_EXTRA.get(file, "")), "[② %s] 짝 %s" % [file, pair])
		var penalty := _penalty_value(extra.modifier)
		# 감점 · 팁 몫의 값은 띠 1만 여기서 고정하고 띠 2의 판은 T575가 첫날의 띠로 본다(R11c D6).
		var banded := R11C_FILES.has(file.get_basename())
		if not banded:
			_expect(errs, penalty == 25, "[③ %s] 덤 감점 %d (기대 25)" % [file, penalty])
			_expect(errs, extra.tip_bonus == ceili(c.tip_max / 2.0), "[③ %s] 팁 몫 %d (기대 %d)" % [file, extra.tip_bonus, ceili(c.tip_max / 2.0)])
		if extra.modifier is TimedCondition:
			var bell := extra.modifier as TimedCondition
			_expect(errs, bell.kind == TimedCondition.Kind.BEFORE and bell.bell_sec >= 30 and bell.bell_sec <= 120,
				"[③ %s] 종 %s · 종류 %d (기대 전에, 30~120초)" % [file, str(bell.bell_sec), bell.kind])
		_expect(errs, banded or penalty < 100 - tip_floor, "[④ %s] 덤 한 번 감점 %d가 팁 문턱 여유 %d 이상" % [file, penalty, 100 - tip_floor])
		_expect(errs, c.modifiers.is_empty() and c.partner == null,"[⑥ %s] modifiers가 비지 않았거나 partner가 있음" % file)
		var done_len := (SettlementScript.EXTRA_DONE % extra.done_line).length()
		var missed_len := (SettlementScript.EXTRA_MISSED % extra.missed_line).length()
		_expect(errs, done_len <= ClientLine.SETTLE_MAX and missed_len <= ClientLine.SETTLE_MAX, "[⑦ %s] 정산 줄 %d · %d자 (상한 %d)" % [file, done_len, missed_len, ClientLine.SETTLE_MAX])
		print("INFO T561 진짜 덤 판 %s · 짝 %s · 종 %s" % [file, pair, str(extra.modifier.get("bell_sec")) if extra.modifier is TimedCondition else "-"])
	return _result(errs)


## Meter.cond_key가 게이지 없는 본 조건에 주는 빈 글을 메운다.
func _cond_key(c: CommissionCondition) -> String:
	var key := Meter.cond_key(c)
	if key != "":
		return key
	if c is FirstBloodCondition:
		return "FIRST_BLOOD"
	if c is TargetPartCondition:
		return "TARGET_PART"
	return ""


## 덤의 띠 하나의 판정 — 오류 줄들(빈 목록이 통과). plain은 MONEY[키]["plain"](줄 0 안 맡음 · 1 맡음 100점 · 2 한 번 어김).
func _band_judge(band: int, penalty: int, tip_bonus: int, tip_max: int, plain: Array) -> Array[String]:
	var out: Array[String] = []
	var low: int = [25, 30, 35, 35][band - 1]
	var high: int = [25, 35, 40, 40][band - 1]
	if penalty < low or penalty > high:
		out.append("감점 %d가 띠 %d의 범위 %d~%d 밖" % [penalty, band, low, high])
	var want_tip: int = tip_max
	if band == 1:
		want_tip = ceili(tip_max / 2.0)
	elif band == 2:
		want_tip = ceili(tip_max * 2 / 3.0)
	if tip_bonus != want_tip:
		out.append("팁 몫 %d (띠 %d의 기대 %d)" % [tip_bonus, band, want_tip])
	if plain.size() < 3:
		out.append("돈 표의 줄이 %d개뿐" % plain.size())
		return out
	var untaken: float = float(plain[0])
	var taken: float = float(plain[1])
	var missed: float = float(plain[2])
	if band == 1 and missed < untaken:
		out.append("띠 1인데 한 번 어김 %d가 안 맡음 %d보다 낮음" % [int(missed), int(untaken)])
	elif band == 2 and (missed >= untaken or taken < untaken * 1.15):
		out.append("띠 2의 부호가 깨짐 — 한 번 어김 %d · 안 맡음 %d · 맡음 %d (어김 < 안 맡음, 맡음 ≥ 안 맡음 × 1.15)" % [int(missed), int(untaken), int(taken)])
	elif band >= 3 and missed > untaken * 0.85:
		out.append("띠 %d인데 한 번 어김 %d가 안 맡음 %d의 0.85배를 넘음" % [band, int(missed), int(untaken)])
	return out


## T575 덤의 띠(R11c D3 · D6, 5353 · 5355): 진짜 판의 덤 값이 그 판 첫날의 띠를 따르는가.
func t575_extra_band() -> String:
	var errs: Array[String] = []
	var schedule := load(Session.SCHEDULE_PATH) as DaySchedule
	var path_tests := PathTests.new()
	var pool_mod := PoolModTests.new()
	var all := CommissionLibrary.load_tree(COMMISSION_DIR)
	var seen := 0
	for c: Commission in all:
		var file := c.resource_path.get_file()
		if c.extra_order == null or not REAL_EXTRA.has(file):
			continue
		seen += 1
		var stem := file.get_basename()
		var days: Array = path_tests._days_of(c, schedule)
		if days.is_empty():
			errs.append("[① %s] 첫날을 못 찾음" % file)
			continue
		var first := int(days[0])
		var bands := {}
		for d in days:
			first = mini(first, int(d))
			bands[path_tests._band(int(d))] = true
		_expect(errs, bands.size() == 1, "[① %s] 두 띠에 걸쳐 섬 %s" % [file, str(bands.keys())])
		var band: int = path_tests._band(first)
		var key: String = MONEY_FILES.get(file, "")
		var plain: Array = []
		if MONEY.has(key):
			plain = (MONEY[key] as Dictionary)["plain"]
		else:
			errs.append("[③ %s] MONEY_FILES · MONEY에 줄이 없음" % file)
		for line in _band_judge(band, _penalty_value(c.extra_order.modifier), c.extra_order.tip_bonus, c.tip_max, plain):
			errs.append("[①②③ %s] %s" % [file, line])
		if c.extra_order.modifier is TimedCondition:
			var bell := (c.extra_order.modifier as TimedCondition).bell_sec
			if not EXTRA_LEN.has(stem):
				errs.append("[④ %s] EXTRA_LEN에 줄이 없음" % file)
			else:
				var length: float = float((EXTRA_LEN[stem] as Array)[0])
				if band == 1:
					_expect(errs, bell == int(ceilf(length / 5.0)) * 5, "[④ %s] 띠 1 종 %d (기대 %d)" % [file, bell, int(ceilf(length / 5.0)) * 5])
				else:
					var q := float(bell) / length
					var ceil_q: float = PathTests.BEFORE_CEIL[band - 1] - 0.10
					_expect(errs, q >= 0.70 - PathTests.EPS and q <= ceil_q + PathTests.EPS, "[④ %s] q %.2f가 0.70~%.2f 밖" % [file, q, ceil_q])
		if R11C_FILES.has(stem):
			var kind := pool_mod._mod_class(c.extra_order.modifier)
			var same := 0
			for other: Commission in all:
				if other.opponent == null or c.opponent == null or other.opponent.resource_path != c.opponent.resource_path:
					continue
				var counted := other.extra_order != null and other.extra_order.modifier != null and pool_mod._mod_class(other.extra_order.modifier) == kind
				for m: CommissionCondition in other.modifiers:
					if pool_mod._mod_class(m) == kind:
						counted = true
				if counted:
					same += 1
			_expect(errs, same <= 2, "[⑤ %s] 같은 상대 · 같은 종류(%s)의 덧조건 + 덤 판이 %d (상한 2)" % [file, kind, same])
		print("INFO T575 %s 첫날 %d · 띠 %d · 감점 %d · 팁 몫 %d · 돈 표 %s" % [file, first, band, _penalty_value(c.extra_order.modifier), c.extra_order.tip_bonus, str(plain)])
	_expect(errs, seen == REAL_EXTRA.size(), "[①] 덤 판 %d (기대 %d)" % [seen, REAL_EXTRA.size()])
	# ⑥ 반증 — 지어낸 값이 실패하는지
	var good_two: Array = [70, 87, 65, 23]
	_expect(errs, not _band_judge(2, 25, 17, 25, good_two).is_empty(), "[⑥ ⓐ] 띠 2에 감점 25가 통과함")
	_expect(errs, not _band_judge(1, 25, 17, 25, [100, 115, 102, 44]).is_empty(), "[⑥ ⓑ] 띠 1에 팁 2/3이 통과함")
	_expect(errs, not _band_judge(2, 30, 17, 25, [70, 87, 70, 23]).is_empty(), "[⑥ ⓒ] 띠 2에 한 번 어김 ≥ 안 맡음이 통과함")
	_expect(errs, not _band_judge(3, 35, 25, 25, [100, 120, 90, 40]).is_empty(), "[⑥ ⓓ] 띠 3에 한 번 어김 = 안 맡음 × 0.9가 통과함")
	_expect(errs, _band_judge(2, 30, 17, 25, good_two).is_empty(), "[⑥ 통제] 띠 2의 올바른 값이 실패함")
	return _result(errs)


## ⑩ 돈 표: 시험 둘 × 흥정 둘 × 줄 넷의 정산 합을 상수 표 MONEY와 견준다.
func _check_money(errs: Array[String]) -> void:
	for trial: String in MONEY:
		for key: String in ["plain", "haggle"]:
			var want: Array = (MONEY[trial] as Dictionary)[key]
			var got: Array[int] = []
			for line in want.size():
				got.append(_money(errs, trial, key == "haggle", line))
			print("INFO T556 ⑩ %s %s 합 %s (표 %s)" % [trial, key, str(got), str(want)])
			for line in want.size():
				_expect(errs, got[line] == int(want[line]), "[⑩ %s %s 줄%d] 정산 합 %d (표 %d)" % [trial, key, line, got[line], int(want[line])])


# ================================================================ T562 말풍선 규칙

## 덤 판마다 카드 꼴의 카운터 말풍선을 글꼴로 세어 한도 안인지 본다(5306). 반증 ⑤a가 R10d의 두 줄 꼴을 실패로 잡는지 가른다.
func t562_bubble() -> String:
	var errs: Array[String] = []
	var seen := 0
	for dir_path: String in [COMMISSION_DIR, TRIAL_DIR]:
		for c: Commission in CommissionLibrary.load_tree(dir_path):
			if c.extra_order == null:
				continue
			seen += 1
			_check_bubble_card(errs, c)
	_expect(errs, seen >= 3, "[③] 덤 판이 %d개뿐 — 시험 둘 + bet_falls가 서야 함(판을 못 찾음)" % seen)
	var washer := load(WASHER_PATH) as Commission
	if washer == null or washer.extra_order == null:
		print("INFO T562 ② 넬라 덤 없음 — 건너뜀")
	else:
		for real: Array in REAL_DAYS:
			_check_bubble_real(errs, int(real[0]), real[1] as Array, int(real[2]))
		_check_refutation_real(errs)
	_check_refutation(errs)
	return _result(errs)


# T562 ②: 진짜 하루 꼴 — 넬라가 서는 날(6일차 셋째 · 7일차 둘째)과 그 날의 플래그 · 앞서 치를 손님 수(ui_shots의 counter-tale-first · -return과 같다).
const REAL_DAYS := [
	[6, ["tomaso_helped", "sparred_master"], 2],
	[7, ["tomaso_helped", "sparred_master", "sided_hatter", "dunned_master"], 1],
]


## 진짜 일정 · 평판 규칙의 하루 아침에서 before명을 치르고 다음 손님의 카운터에 선 DayState(ui_shots의 _tale_morning · _tale_meet).
func _real_day(day_number: int, flags_value: Array, before: int) -> DayState:
	var day := DayState.new(load(Session.ECONOMY_PATH), load(Session.DAY_PATH), load(Session.CATALOG_PATH), load(Session.SCHEDULE_PATH), load(Session.REPUTATION_PATH))
	day.restore({"version": DayState.SAVE_VERSION, "day": day_number, "money": 999, "owned": [],
		"reputation": 20, "dice_seed": 7, "flags": flags_value + ["story.prologue"]})
	for step in before:
		day.accept()
		day.finish_duel(_d._record(DT.EndReason.CONDITION))
		day.proceed()
	return day


func _check_bubble_real(errs: Array[String], day_number: int, flags_value: Array, before: int) -> void:
	var day := _real_day(day_number, flags_value, before)
	var tag := "② %d일차" % day_number
	var current := day.current_commission()
	if current == null or current.resource_path.get_file() != "washer_ledger.tres":
		errs.append("[%s] 선 손님이 넬라가 아님(%s) — 일정이 바뀜, 찍기의 counter-tale-first · -return도 함께 볼 것" % [tag, current.client_name if current != null else "없음"])
		return
	var screen: Node = _d._spawn_screen(Session.COUNTER_PATH, day)
	var first := _bubble_need(screen)
	_d._press(screen, "ExtraOrder")
	var after := _bubble_need(screen)
	_expect_bubble(errs, "%s 맡기 전" % tag, first)
	_expect_bubble(errs, "%s 맡은 뒤" % tag, after)
	if not first.is_empty() and not after.is_empty():
		print("INFO T562 ② %d일차 맡기 전 %.0f/%.0f · 맡은 뒤 %.0f/%.0f · 여유 %.0f" % [day_number, float(first["tall"]), float(first["bottom"]), float(after["tall"]), float(after["bottom"]), BUBBLE_TALL_MAX - maxf(float(first["tall"]), float(after["tall"]))])
	screen.free()


## 판 하나를 찍기와 같은 하루(경제 · 카탈로그 · 평판 규칙, 뒤에 고리대금 · 가난한 손님)의 첫 손님으로 세운다.
func _card_day(c: Commission, day_number: int, flags: Array) -> DayState:
	var list_of: Array[Commission] = [c, load(USURER_PATH) as Commission, load(POOR_PATH) as Commission]
	var day := DayState.new(load(ECONOMY_PATH) as EconomyRules, _data_of(list_of), load(Session.CATALOG_PATH) as UpgradeCatalog, null, load(Session.REPUTATION_PATH) as ReputationRules)
	day.day_number = day_number
	day.flags = PackedStringArray(flags)
	return day


func _check_bubble_card(errs: Array[String], c: Commission) -> void:
	var file := c.resource_path.get_file()
	var card: Array = CARD_DAYS.get(file, [1, []])
	var screen: Node = _d._spawn_screen(Session.COUNTER_PATH, _card_day(c, int(card[0]), card[1] as Array))
	if bool(screen.call("is_paging")):
		errs.append("[① %s] 쪽으로 듣는 중이라 덤 줄이 숨음 — 사연이 쪽으로 갈림" % file)
		screen.free()
		return
	var before := _bubble_need(screen)
	_d._press(screen, "ExtraOrder")
	var after := _bubble_need(screen)
	_expect_bubble(errs, "① %s 맡기 전" % file, before)
	_expect_bubble(errs, "① %s 맡은 뒤" % file, after)
	if not before.is_empty() and not after.is_empty():
		var worst := maxf(float(before["tall"]), float(after["tall"]))
		print("INFO T562 ① %s 맡기 전 %.0f/%.0f · 맡은 뒤 %.0f/%.0f · 여유 %.0f" % [file, float(before["tall"]), float(before["bottom"]), float(after["tall"]), float(after["bottom"]), BUBBLE_TALL_MAX - worst])
	screen.free()


## 한도(높이 440 · 글 바닥 494)와 덤 한 줄을 본다.
func _expect_bubble(errs: Array[String], tag: String, need: Dictionary) -> void:
	if need.is_empty():
		errs.append("[%s] 말풍선 상자를 못 찾음" % tag)
		return
	_expect(errs, float(need["tall"]) <= BUBBLE_TALL_MAX, "[%s] 말풍선 필요 높이 %.0f가 %.0f보다 큼" % [tag, float(need["tall"]), BUBBLE_TALL_MAX])
	_expect(errs, float(need["bottom"]) <= BUBBLE_BOTTOM_MAX, "[%s] 글 바닥 %.0f가 %.0f보다 큼" % [tag, float(need["bottom"]), BUBBLE_BOTTOM_MAX])
	_expect(errs, int(need["extra_lines"]) == 1, "[%s] 덤 글이 %d줄(한 줄이어야 함)" % [tag, int(need["extra_lines"])])


## 말풍선 상자의 보이는 자식 높이 합으로 필요 높이(tall)와 글 바닥(bottom)을 센다. 헤드리스에서는 줄바꿈 라벨의 높이가 폭이 서기 전 값이라 글꼴로 센다(counter_pages_tests 933행의 길).
func _bubble_need(screen: Node) -> Dictionary:
	_pages._layout_now(screen)
	_pages._layout_now(screen)
	var dialogue := screen.find_child("Dialogue", true, false) as Control
	if dialogue == null:
		return {}
	var box := dialogue.get_parent() as BoxContainer
	var panel: Node = box
	while panel != null and not (panel is PanelContainer):
		panel = panel.get_parent()
	if box == null or panel == null:
		return {}
	var shown := 0
	var height := 0.0
	for child in box.get_children():
		var control := child as Control
		if control == null or not control.visible:
			continue
		shown += 1
		var label := control as Label
		if label != null and label.autowrap_mode != TextServer.AUTOWRAP_OFF:
			height += _wrapped_height(label, BUBBLE_TEXT_WIDTH)
		else:
			height += control.get_combined_minimum_size().y
	if shown > 1:
		height += float(box.get_theme_constant("separation")) * float(shown - 1)
	var extra_lines := 0
	var extra := box.find_child("ExtraLine", true, false) as Label
	if extra != null and extra.visible:
		extra_lines = _line_count(extra, BUBBLE_TEXT_WIDTH)
	# 상자 둘레는 크기 차로 재지 않는다 — 헤드리스의 box.size.y는 줄바꿈 전의 묵은 값이라 맡기 전 꼴에서 음수가 났다.
	var pad := 0.0
	var margin := box.get_parent() as MarginContainer
	if margin != null:
		pad += float(margin.get_theme_constant("margin_top") + margin.get_theme_constant("margin_bottom"))
	var panel_style := (panel as Control).get_theme_stylebox("panel")
	if panel_style != null:
		pad += panel_style.get_minimum_size().y
	return {
		"tall": height + pad,
		"bottom": box.get_global_rect().position.y + height,
		"extra_lines": extra_lines,
	}


func _line_count(label: Label, width: float) -> int:
	var paragraph := TextParagraph.new()
	paragraph.add_string(label.text, label.get_theme_font("font"), label.get_theme_font_size("font_size"))
	paragraph.width = width
	return maxi(paragraph.get_line_count(), 1)


## 줄 수 × 글꼴 줄 높이 + 줄 사이 + 바탕 여백. 라벨이 스스로 아는 최소 높이보다 작게 세지 않는다.
func _wrapped_height(label: Label, width: float) -> float:
	var lines := _line_count(label, width)
	var font := label.get_theme_font("font")
	var size := label.get_theme_font_size("font_size")
	var counted := float(lines) * font.get_height(size) + float(lines - 1) * float(label.get_theme_constant("line_spacing"))
	var style := label.get_theme_stylebox("normal")
	if style != null:
		counted += style.get_minimum_size().y
	return maxf(label.get_minimum_size().y, counted)


## ⑤a 반증: 넬라의 카드 꼴 사본에 R10d의 두 줄 덤 글을 얹으면 규칙이 실패를 내고 그 수가 counterfit의 459 · 513 근처여야 한다.
func _check_refutation(errs: Array[String]) -> void:
	var washer := (load(WASHER_PATH) as Commission).duplicate(true) as Commission
	var extra := ExtraOrder.new()
	extra.modifier = _forbid(ForbidCondition.Kind.THRUST)
	extra.tip_bonus = 10
	extra.ask_line = R10D_ASK
	extra.done_line = R10D_DONE
	extra.missed_line = R10D_MISSED
	washer.extra_order = extra
	var card: Array = CARD_DAYS["washer_ledger.tres"]
	var day := _card_day(washer, int(card[0]), card[1] as Array)
	var screen: Node = _d._spawn_screen(Session.COUNTER_PATH, day)
	var line := screen.find_child("ExtraLine", true, false) as Label
	if line == null:
		errs.append("[⑤a] 사본의 카운터에 ExtraLine이 없음")
		screen.free()
		return
	line.text = R10D_OFFER % [extra.ask_line, extra.modifier.describe(), day.extra_tip_gain()]
	var need := _bubble_need(screen)
	screen.free()
	if need.is_empty():
		errs.append("[⑤a] 말풍선 상자를 못 찾음")
		return
	var tall := float(need["tall"])
	var bottom := float(need["bottom"])
	print("INFO T562 ⑤a 셈 %.0f/%.0f · 기준 %.0f/%.0f" % [tall, bottom, R10D_TALL, R10D_BOTTOM])
	_expect(errs, tall > BUBBLE_TALL_MAX or bottom > BUBBLE_BOTTOM_MAX, "[⑤a] 규칙이 R10d의 두 줄 꼴을 못 잡음(%.0f/%.0f)" % [tall, bottom])
	_expect(errs, absf(tall - R10D_TALL) <= 6.0, "[⑤a] 셈 높이 %.0f가 기준 %.0f에서 6보다 멀다" % [tall, R10D_TALL])
	_expect(errs, absf(bottom - R10D_BOTTOM) <= 6.0, "[⑤a] 셈 글 바닥 %.0f가 기준 %.0f에서 6보다 멀다" % [bottom, R10D_BOTTOM])


## ⑤b 반증: 진짜 하루 6일차 꼴(counter-tale-first)에 R10d의 두 줄 글을 얹으면 같은 기준 수(459 · 513 — 그때 counterfit이 잰 두 장이 같았다, 5285)에 닿는다.
func _check_refutation_real(errs: Array[String]) -> void:
	var real: Array = REAL_DAYS[0]
	var day := _real_day(int(real[0]), real[1] as Array, int(real[2]))
	var current := day.current_commission()
	if current == null or current.extra_order == null:
		errs.append("[⑤b] 진짜 6일차 셋째 손님에 덤이 없음")
		return
	var screen: Node = _d._spawn_screen(Session.COUNTER_PATH, day)
	var line := screen.find_child("ExtraLine", true, false) as Label
	if line == null:
		errs.append("[⑤b] 진짜 하루의 카운터에 ExtraLine이 없음")
		screen.free()
		return
	line.text = R10D_OFFER % [current.extra_order.ask_line, current.extra_order.modifier.describe(), day.extra_tip_gain()]
	var need := _bubble_need(screen)
	screen.free()
	if need.is_empty():
		errs.append("[⑤b] 말풍선 상자를 못 찾음")
		return
	var tall := float(need["tall"])
	var bottom := float(need["bottom"])
	print("INFO T562 ⑤b 셈 %.0f/%.0f · 기준 %.0f/%.0f" % [tall, bottom, R10D_TALL, R10D_BOTTOM])
	_expect(errs, tall > BUBBLE_TALL_MAX or bottom > BUBBLE_BOTTOM_MAX, "[⑤b] 규칙이 R10d의 두 줄 꼴을 못 잡음(%.0f/%.0f)" % [tall, bottom])
	_expect(errs, absf(tall - R10D_TALL) <= 6.0, "[⑤b] 셈 높이 %.0f가 기준 %.0f에서 6보다 멀다" % [tall, R10D_TALL])
	_expect(errs, absf(bottom - R10D_BOTTOM) <= 6.0, "[⑤b] 셈 글 바닥 %.0f가 기준 %.0f에서 6보다 멀다" % [bottom, R10D_BOTTOM])



# ================================================================ T576 덤만으로 반쯤 (R11c D2)

const OWN_PARTIAL := "의뢰인의 반쯤 줄"


## 기본 점수 base_score · 덤 감점 cut · 어긴 횟수 hits · 맡음 여부로 한 판을 돌린 결과.
func _partial_case(base_score: int, cut: int, hits: int, take: bool) -> Dictionary:
	var commission := _client("갑", base_score)
	commission.partial_line = OWN_PARTIAL
	(commission.extra_order.modifier as ForbidCondition).penalty_per = cut
	var guests: Array[Commission] = [commission]
	var day := _day_of(guests)
	var record := _clean_record()
	for i in hits:
		record.add({"type": DuelRecord.ATTACK, "t": 1.0 + i, "part": DT.Part.TORSO, "direction": DT.Direction.CENTER,
			"height": DT.Height.MID, "distance": DT.Distance.ENGAGE, "pressed_distance": DT.Distance.ENGAGE, "lunge": false})
	var result := _fight(day, record, take)
	result["_floor"] = day.settle_rules().tip_floor
	return result


func _partial_words(result: Dictionary) -> String:
	return SettlementScript.reaction_words(result, int(result["_floor"]))


func t576_extra_only_partial() -> String:
	var errs: Array[String] = []
	# ① 덤만으로 팁 문턱(70)으로 내려옴: 100 - 30 = 70
	var only := _partial_case(100, 30, 1, true)
	_expect(errs, int(only["score"]) == 70 and str(only["partial_line"]) == "" and _partial_words(only) == SettlementScript.REACTION_PARTIAL,
		"[①] score %s · partial_line '%s' · 반응 '%s'" % [str(only["score"]), str(only["partial_line"]), _partial_words(only)])
	# ② 본 조건도 깎인 판(65 - 30 = 35, 덤이 없어도 65): 의뢰인의 줄 그대로
	var both := _partial_case(65, 30, 1, true)
	_expect(errs, int(both["score"]) == 35 and str(both["partial_line"]) == OWN_PARTIAL and _partial_words(both) == OWN_PARTIAL,
		"[②] score %s · partial_line '%s'" % [str(both["score"]), str(both["partial_line"])])
	# ③ 안 맡은 판 · 덤을 지킨 판
	var untaken := _partial_case(70, 30, 1, false)
	var kept := _partial_case(70, 30, 0, true)
	_expect(errs, str(untaken["partial_line"]) == OWN_PARTIAL and str(kept["partial_line"]) == OWN_PARTIAL,
		"[③] 안 맡은 '%s' · 지킨 '%s'" % [str(untaken["partial_line"]), str(kept["partial_line"])])
	# ④ 띠 1 꼴(금지 25)을 두 번 어김: 100 - 50 = 50
	var twice := _partial_case(100, 25, 2, true)
	_expect(errs, int(twice["score"]) == 50 and str(twice["partial_line"]) == "" and _partial_words(twice) == SettlementScript.REACTION_PARTIAL,
		"[④] score %s · partial_line '%s'" % [str(twice["score"]), str(twice["partial_line"])])
	# ⑤ 반증: D2가 없던 셈(결과 사전의 줄을 그대로 둠)은 ①에서 의뢰인의 줄을 낸다
	var before: Dictionary = only.duplicate()
	before["partial_line"] = OWN_PARTIAL
	_expect(errs, _partial_words(before) == OWN_PARTIAL and _partial_words(before) != _partial_words(only), "[⑤] D2 없는 셈이 ①과 같은 반응을 냄")
	return _result(errs)
