extends RefCounted
## T589 · T590 · T591: R13d 의뢰인의 뜻(가산, 결정 5420~5425). 칸이 비면 그대로 · 종류 셋의 판정 · 돈 · 5380 견줌 / 데이터 규칙 / 화면.
## 로드한 자원은 고치지 않는다(사본을 고친다).

const DT := preload("res://scripts/duel/duel_types.gd")
const Day := preload("res://tests/day_tests.gd")
const Scripts := preload("res://tests/score_script_tests.gd")
const Twin := preload("res://tests/twin_scripts.gd")
const Session := preload("res://scripts/game_session.gd")
const Ui := preload("res://scripts/day_ui.gd")
const SelectScript := preload("res://scripts/commission/commission_select.gd")

const AR := DT.AttackResult
const SR := DT.StrikeResult
const PART := DT.Part

const Tables := preload("res://tests/story_tables.gd")

const SCHEDULE_PATH := "res://data/day_schedule.tres"
const FEATHER_PATH := "res://data/commissions/feather_cut.tres"
const FEATHER_AGAIN_PATH := "res://data/commissions/variants/feather_cut_again.tres"
const COMMISSION_DIR := "res://data/commissions"
const TRIAL_DIR := "res://data/trials"
const HAT_PATH := "res://data/trials/r13d_intent_hat.tres"
const SPREAD_PATH := "res://data/trials/r13d_intent_spread.tres"
const BIG_PATH := "res://data/trials/r13d_intent_big.tres"
const EXTRA_PATH := "res://data/trials/r10b_blood_stand.tres"
const DETAIL_WIDTH := 740.0
const DETAIL_HEIGHT := 290.0

var _tree: SceneTree
var _d := Day.new()
var _s := Scripts.new()


func list(tree: SceneTree) -> Array:
	_tree = tree
	_d.set("_tree", tree)
	return [
		{"id": "T589", "name": "가산 틀: 칸이 비면 그대로 · 종류 셋의 판정 · 돈 · 5380 견줌", "fn": t589_frame},
		{"id": "T590", "name": "가산의 데이터 규칙: 두 트리 · 한 판에 새 것 하나 · 게으른 손은 못 받음 · 값 · 반증", "fn": t590_data_rules},
		{"id": "T591", "name": "가산의 화면: 결과판 줄 · 정산 팁 이름 · 조건 글 줄 수", "fn": t591_screens},
		{"id": "T637", "name": "가산 · 첫 닿음의 하루: 같은 날 목록에 같은 종류 둘 없음 · 아는 손 쌍둥이 · 사본의 칸이 S0과 같음", "fn": t637_day_of_intent},
	]


func cleanup() -> void:
	_d.cleanup()
	_d = null
	_s = null
	_tree = null


func _expect(errs: Array[String], cond: bool, msg: String) -> void:
	if not cond:
		errs.append(msg)


func _result(errs: Array[String]) -> String:
	return "OK" if errs.is_empty() else " / ".join(errs)


# ================================================================ 도우미

func _load_copy(path: String) -> Commission:
	return (load(path) as Commission).duplicate(true) as Commission


func _intent(kind: int, tip_bonus := 10) -> CommissionIntent:
	var intent := CommissionIntent.new()
	intent.kind = kind as CommissionIntent.Kind
	intent.part = PART.HAT
	intent.tip_bonus = tip_bonus
	return intent


## 사건 열로 지은 끝난 기록. 기본은 조건으로 끝난 판.
func _rec(events: Array, reason := DT.EndReason.CONDITION) -> DuelRecord:
	return _s._record(events, events.size(), reason, 20.0)


func _grazes(parts: Array, extra := {}) -> Array:
	var out: Array = []
	var t := 3.0
	for p in parts:
		out.append(_s._attack(t, AR.GRAZE, int(p), extra))
		t += 2.0
	return out


## 스침들 뒤 모자 유효타로 끝난 기록.
func _hat_finish(parts: Array) -> DuelRecord:
	var events := _grazes(parts)
	events.append(_s._attack(20.0, AR.HIT, PART.HAT))
	return _rec(events)


func _day_of(commission: Commission, economy: EconomyRules, rep: ReputationRules = null) -> DayState:
	var list_of: Array[Commission] = [commission]
	var data := DayData.new()
	data.commissions = list_of
	return DayState.new(economy, data, null, null, rep)


func _economy(tip_bonus_percent := 0) -> EconomyRules:
	var economy: EconomyRules = _d._duel_rules(3)
	economy.tip_bonus_percent = tip_bonus_percent
	return economy


func _haggle_economy() -> EconomyRules:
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


## 점수가 고정인 손님 하나(보수 45 · 팁 25). with_intent면 모자 뜻(팁 +10)을 얹는다.
func _guest(score: int, with_intent: bool) -> Commission:
	var commission: Commission = _d._fixed_commission("갑", 45, 25, score)
	commission.haggle_min_stars = 3
	if with_intent:
		commission.intent = _intent(CommissionIntent.Kind.ONLY_PART)
	return commission


func _fight(day: DayState, record: DuelRecord) -> Dictionary:
	day.accept()
	day.finish_duel(record)
	return day.last_result()


func _intent_keys(result: Dictionary) -> int:
	var n := 0
	for key: String in result:
		if key.begins_with("intent_"):
			n += 1
	return n


# ================================================================ T589

func t589_frame() -> String:
	var errs: Array[String] = []
	_check_judge(errs)
	_check_door(errs)
	_check_empty(errs)
	_check_money(errs)
	_check_copy(errs)
	_check_signature(errs)
	return _result(errs)


## ① 종류 셋의 판정과 경계.
func _check_judge(errs: Array[String]) -> void:
	var only := _intent(CommissionIntent.Kind.ONLY_PART)
	_expect(errs, only.kept(_hat_finish([PART.HAT, PART.HAT, PART.HAT])), "[① 모자만] 모자 스침 셋이 못 지킴")
	_expect(errs, not only.kept(_hat_finish([PART.HAT, PART.SWORD_ARM, PART.HAT, PART.SWORD_ARM])), "[① 반반] 반반이 지킴")
	_expect(errs, only.kept(_hat_finish([PART.HAT, PART.HAT, PART.SWORD_ARM])), "[① 과반] 3 가운데 2가 못 지킴")
	_expect(errs, not only.kept(_hat_finish([])), "[① 스침 0] 스침이 없는데 지킴")
	# 런지 스침도 셈에 든다: 모자 1 + 팔(런지) 1은 반반이다.
	var lunge_events := _grazes([PART.HAT])
	lunge_events.append_array(_grazes([PART.SWORD_ARM], {"lunge": true}))
	lunge_events.append(_s._attack(20.0, AR.HIT, PART.HAT))
	var lunge_judge: Dictionary = only.judge(_rec(lunge_events))
	_expect(errs, int(lunge_judge["grazes"]) == 2 and int(lunge_judge["on_part"]) == 1 and not only.kept(_rec(lunge_events)), "[① 런지] 런지 스침이 셈에 안 듦")
	var spread := _intent(CommissionIntent.Kind.SPREAD)
	spread.spread_parts = 3
	_expect(errs, spread.kept(_hat_finish([PART.HEAD, PART.HAT, PART.TORSO])), "[② 머리 · 모자] 모자 · 머리가 한 곳으로 안 셈")
	_expect(errs, not spread.kept(_hat_finish([PART.HAT, PART.HAT, PART.TORSO])), "[② 같은 곳] 같은 곳 스침이 두 곳으로 셈")
	var big := _intent(CommissionIntent.Kind.BIG_FINISH)
	var big_in := _rec(_s._big_finish([_s._tell(3.0, false, 0, false, true), _s._sig_gap(4.0, SR.BLOCKED, 1.3)], 4.5))
	var big_out := _rec(_s._big_finish([_s._tell(3.0), _s._sig_gap(4.0, SR.BLOCKED, 1.3)], 4.5))
	var big_habit := _rec(_s._big_finish([_s._habit_big_tell(3.0), _s._sig_gap(4.0, SR.BLOCKED, 1.3)], 4.5))
	_expect(errs, big.kept(big_in) and not big.kept(big_out) and big.kept(big_habit), "[③] 큰 칼질 안 · 보통 · 버릇의 큰 칼질이 기대와 다름")


## 지킴의 공통 문: 조건으로 끝난 판에서만 지킬 수 있고 결과 줄도 그렇다.
func _check_door(errs: Array[String]) -> void:
	var only := _intent(CommissionIntent.Kind.ONLY_PART)
	var events := _grazes([PART.HAT, PART.HAT, PART.HAT])
	events.append(_s._attack(20.0, AR.HIT, PART.HAT))
	for reason in [DT.EndReason.TIME_UP, DT.EndReason.PLAYER_DEFEATED]:
		var record := _rec(events, reason)
		_expect(errs, not only.kept(record) and only.result_line(record) == "", "[문] 끝 사유 %d에서 지킴 또는 줄이 섬" % reason)
	_expect(errs, only.result_line(_rec(events)).begins_with("뜻대로 —"), "[문] 지킨 판의 결과 줄이 '뜻대로 —'로 안 시작")


## ② 칸이 빈 판은 그대로: 진짜 판 트리 · 결과 사전 · 글. 뜻이 있는 진짜 판은 다섯(R13k2 · R14b).
func _check_empty(errs: Array[String]) -> void:
	var with_intent: Array[String] = ["feather_cut.tres", "feather_cut_again.tres", "first_blood_usurer.tres", "first_blood_usurer_pre_exam.tres", "milliner_master.tres"]
	for c: Commission in CommissionLibrary.load_tree(COMMISSION_DIR):
		_expect(errs, (c.intent != null) == with_intent.has(c.resource_path.get_file()), "[② 트리] %s의 뜻 칸이 목록과 다르다(R13k2 5527 · 5528 · R14b 5574 — 진짜 판 다섯)" % c.resource_path.get_file())
	var plain_day := _day_of(_guest(100, false), _economy())
	var plain := _fight(plain_day, _hat_finish([PART.HAT]))
	_expect(errs, _intent_keys(plain) == 0, "[② 열쇠] 칸이 빈 판의 결과 사전에 intent_ 열쇠가 있다")
	var hat := _load_copy(HAT_PATH)
	var with_lines: Array = hat.describe()
	var bare := hat.duplicate() as Commission
	bare.intent = null
	var bare_lines: Array = bare.describe()
	_expect(errs, with_lines.size() == bare_lines.size() + 1 and String(with_lines[with_lines.size() - 1]) == hat.intent.describe(), "[② 글] describe의 끝 한 줄이 뜻의 한 줄이 아니다")
	_expect(errs, bare.intent_line(_hat_finish([PART.HAT])) == "", "[② 글] 칸이 빈 판의 intent_line이 비지 않다")


## ③ 돈.
func _check_money(errs: Array[String]) -> void:
	var economy := _economy()
	var floor_score: int = economy.tip_floor
	var kept_record := _hat_finish([PART.HAT, PART.HAT, PART.HAT])
	var missed_record := _hat_finish([PART.SWORD_ARM, PART.SWORD_ARM, PART.SWORD_ARM])
	# 지킴 100 · 못 지킴 100 · 지킴 floor+5 · 지킴 floor
	var day := _day_of(_guest(100, true), economy)
	var rules := day.settle_rules()
	var before := day.money
	var done := _fight(day, kept_record)
	var want_max := DayState.boosted_tip_max(35, rules)
	_expect(errs, str(done.get("intent_state")) == "done" and int(done["tip"]) == int(DayState.payout(100, 45, 35, rules)["tip"]), "[③ 지킴 100] 팁 %s 상태 %s" % [str(done.get("tip")), str(done.get("intent_state"))])
	_expect(errs, int(done["tip_max"]) == want_max and int(done["intent_tip"]) == want_max - DayState.boosted_tip_max(25, rules), "[③ 지킴 100] tip_max · intent_tip이 덧붙임 든 차가 아님")
	_expect(errs, int(done["total"]) == int(done["base"]) + int(done["tip"]) and day.money - before == int(done["total"]), "[③ 지킴 100] total · 소지금이 안 맞음")
	var miss_day := _day_of(_guest(100, true), economy)
	var missed := _fight(miss_day, missed_record)
	_expect(errs, str(missed.get("intent_state")) == "missed" and int(missed["intent_tip"]) == 0 and int(missed["tip"]) == int(DayState.payout(100, 45, 25, rules)["tip"]), "[③ 못 지킴] 상태 %s 팁 %s" % [str(missed.get("intent_state")), str(missed.get("tip"))])
	var mid_score := mini(floor_score + 5, 100)
	var mid := _fight(_day_of(_guest(mid_score, true), economy), kept_record)
	_expect(errs, str(mid.get("intent_state")) == "done" and int(mid["tip"]) == int(DayState.payout(mid_score, 45, 35, rules)["tip"]), "[③ 지킴 floor+5] 팁이 payout과 다름")
	var low := _fight(_day_of(_guest(floor_score, true), economy), kept_record)
	_expect(errs, str(low.get("intent_state")) == "none" and int(low["tip"]) == 0 and int(low["intent_tip"]) == 0, "[③ 지킴 floor] 팁 문턱 이하인데 상태 %s 팁 %s" % [str(low.get("intent_state")), str(low.get("tip"))])
	# 흥정: 받아 줌 · 거절은 그 규칙으로 섞인다
	for roll in [0, 99]:
		var haggle_day := _day_of(_guest(90, true), _haggle_economy(), _rep_rules())
		haggle_day.haggle(roll)
		var haggle_rules := haggle_day.settle_rules()
		var haggled := _fight(haggle_day, kept_record)
		_expect(errs, int(haggled["tip"]) == int(DayState.payout(90, 45, 35, haggle_rules)["tip"]) and int(haggled["intent_tip"]) == DayState.boosted_tip_max(35, haggle_rules) - DayState.boosted_tip_max(25, haggle_rules),
			"[③ 흥정 %d] 팁 %s intent_tip %s가 그 규칙의 셈과 다름" % [roll, str(haggled.get("tip")), str(haggled.get("intent_tip"))])
	# 업그레이드 팁 덧붙임 +10%: intent_tip은 덧붙임 든 차
	var boost_day := _day_of(_guest(100, true), _economy(10))
	var boost_rules := boost_day.settle_rules()
	var boosted := _fight(boost_day, kept_record)
	_expect(errs, boost_rules.tip_bonus_percent == 10 and int(boosted["intent_tip"]) == DayState.boosted_tip_max(35, boost_rules) - DayState.boosted_tip_max(25, boost_rules), "[③ 덧붙임] intent_tip이 덧붙임 든 차가 아님")
	# 평판 · 충족도 · success는 칸 없는 사본과 같다
	var with_day := _day_of(_guest(100, true), _economy(), _rep_rules())
	var without_day := _day_of(_guest(100, false), _economy(), _rep_rules())
	var with_result := _fight(with_day, kept_record)
	var without_result := _fight(without_day, kept_record)
	for key in ["score", "base", "success", "reputation_before", "reputation_after", "won"]:
		_expect(errs, with_result.get(key) == without_result.get(key), "[③ 같음] %s가 칸 없는 사본과 다름: %s / %s" % [key, str(with_result.get(key)), str(without_result.get(key))])
	_expect(errs, with_day.reputation == without_day.reputation, "[③ 같음] 평판이 칸 없는 사본과 다름")


## ④ 덤 사본이 칸을 그대로 지닌다.
func _check_copy(errs: Array[String]) -> void:
	var c := _load_copy(EXTRA_PATH)
	if c.extra_order == null:
		errs.append("[④] %s에 덤 칸이 없다" % EXTRA_PATH)
		return
	c.intent = _intent(CommissionIntent.Kind.SPREAD)
	_expect(errs, c.with_extra_order().intent == c.intent, "[④] with_extra_order 사본이 뜻을 잃음")


## ⑤ 5380 견줌: 큰/장기 표지만 바꾼 같은 기록에서 판정이 같아야 한다.
func _check_signature(errs: Array[String]) -> void:
	var big := _intent(CommissionIntent.Kind.BIG_FINISH)
	var sig := SignatureFinishCondition.new()
	var cases := {
		"장기(큰) 안": [_window(true, 4.5, false), 1],
		"기본 칼질": [_window(false, 4.5, false), 0],
		"런지 무너짐": [_window(true, 9.0, false), 0],
		"스침이 창을 닫음": [_window(true, 5.0, true), 0],
		"버릇(표지 없음)": [_s._big_finish([_s._habit_tell(3.0), _s._sig_gap(4.0, SR.BLOCKED, 1.3)], 4.5), 0],
	}
	for label: String in cases:
		var record := _rec(cases[label][0])
		var want: int = cases[label][1]
		var got_big: int = int(big.judge(record)["finish"])
		var got_sig: int = int(sig.judge(record)["finish"])
		_expect(errs, got_big == want and got_sig == want, "[⑤ %s] 뜻 %d · 5380 %d (기대 %d)" % [label, got_big, got_sig, want])
	var habit_big := _rec(_s._big_finish([_s._habit_big_tell(3.0), _s._sig_gap(4.0, SR.BLOCKED, 1.3)], 4.5))
	_expect(errs, int(big.judge(habit_big)["finish"]) == 1, "[⑤ 버릇의 큰 칼질] 안으로 안 셈")


## 표지(marked)가 장기이면서 큰 칼질인 예비 동작 · 회수 · stagger_t에 스침으로 무너뜨림 · 모자 유효타.
func _window(marked: bool, stagger_t: float, pre_graze: bool) -> Array:
	var mid: Array = [_s._tell(3.0, false, 0, marked, marked), _s._sig_gap(4.0, SR.BLOCKED, 1.3)]
	if pre_graze:
		mid.append(_s._attack(4.5, AR.GRAZE, PART.SWORD_ARM))
	return _s._big_finish(mid, stagger_t)


# ================================================================ T637

func t637_day_of_intent() -> String:
	var errs: Array[String] = []
	var schedule := load(SCHEDULE_PATH) as DaySchedule
	for n in range(1, 31):
		var day: DayData = schedule.day_for(n)
		if day == null:
			continue
		var boards: Array[Commission] = []
		for c in day.commissions:
			if c != null:
				boards.append(c)
		errs.append_array(_day_problems(n, boards))
	for row: Dictionary in Tables.RECALL_COPIES:
		errs.append_array(_copy_problems(load(String(row["copy"])) as Commission, load(String(row["base"])) as Commission))
	for row: Dictionary in Tables.DOOR_SLOTS:
		errs.append_array(_copy_problems(load(String(row["before"])) as Commission, load(String(row["same_as"])) as Commission))
	# 반증: 사본만 고쳐 규칙이 실제로 문다(바탕은 위에서 어김 0이 이미 단언됨)
	var feather := load(FEATHER_PATH) as Commission
	var again := load(FEATHER_AGAIN_PATH) as Commission
	var same_pair: Array[Commission] = [feather, again]
	_expect(errs, _day_problems(8, same_pair).is_empty(), "[반증 ⓓ] 같은 판의 사본 둘이 한 날에 서면 어김 0이어야 함")
	var fake := _load_copy(FEATHER_PATH)
	fake.resource_path = "res://tests/fake/feather_twin.tres"
	var with_fake: Array[Commission] = [feather, fake]
	var fake_problems := _day_problems(8, with_fake)
	_expect(errs, _has_prefix(fake_problems, "①"), "[반증 ⓐ] 같은 날 모자 ① 판 둘이 ①에 안 걸림")
	_expect(errs, _has_prefix(fake_problems, "②"), "[반증 ⓑ] 모자 ① 판 둘이 ②(아는 손 쌍둥이)에 안 걸림")
	var rich := _load_copy(FEATHER_AGAIN_PATH)
	rich.intent.tip_bonus = 12
	_expect(errs, _has_prefix(_copy_problems(rich, feather), "③"), "[반증 ⓒ] 값이 다른 사본이 ③에 안 걸림")
	return _result(errs)


func _has_prefix(lines: Array[String], prefix: String) -> bool:
	for line in lines:
		if line.begins_with(prefix):
			return true
	return false


## 사본이면 S0의 경로, 아니면 제 경로 — S0과 그 사본은 한 판으로 친다(RECALL_COPIES · DOOR_SLOTS).
func _board_key(c: Commission) -> String:
	for row: Dictionary in Tables.RECALL_COPIES:
		if String(row["copy"]) == c.resource_path:
			return String(row["base"])
	for row: Dictionary in Tables.DOOR_SLOTS:
		if String(row["before"]) == c.resource_path:
			return String(row["same_as"])
	return c.resource_path


## 가산 종류(①은 부위까지) 또는 "첫닿음". 둘 다 없으면 빈 글.
func _kind_of(c: Commission) -> String:
	if c.intent != null:
		match c.intent.kind:
			CommissionIntent.Kind.ONLY_PART:
				return "①:%d" % int(c.intent.part)
			CommissionIntent.Kind.SPREAD:
				return "②"
		return "③"
	var cond: FirstBloodCondition = null
	if not c.conditions.is_empty():
		cond = c.conditions[0] as FirstBloodCondition
	if cond != null and not cond.first_touch_parts.is_empty():
		return "첫닿음"
	return ""


## 그 판의 아는 손 대본(R13k2 D7). 가산 ③은 대본이 없다.
func _knowing_events(c: Commission) -> Array:
	var posture := Twin.posture_of(c)
	if c.intent != null:
		match c.intent.kind:
			CommissionIntent.Kind.ONLY_PART:
				return Twin._script(posture, int(c.intent.part), DT.Direction.CENTER, int(c.intent.part), DT.Direction.CENTER, DT.Height.MID)
			CommissionIntent.Kind.SPREAD:
				var order: Array[int] = [PART.SWORD_ARM, PART.LEGS, PART.TORSO, PART.SWORD_HAND]
				var picked: Array[int] = []
				for i in maxi(c.intent.spread_parts, 1):
					picked.append(order[i % order.size()])
				var events: Array = []
				var t := 0.0
				for i in posture:
					t = 2.0 + 3.0 * i
					events.append(Twin._attack(t, AR.GRAZE, picked[i % picked.size()], DT.Direction.CENTER, DT.Height.MID))
				events.append(Twin._stagger(t))
				events.append(Twin._attack(t + 0.7, AR.HIT, PART.TORSO, DT.Direction.CENTER, DT.Height.MID))
				return events
		return []
	var cond := c.conditions[0] as FirstBloodCondition
	var events2: Array = [Twin._attack(2.0, AR.GRAZE, int(cond.first_touch_parts[0]), DT.Direction.CENTER, DT.Height.MID)]
	var t2 := 2.0
	for i in maxi(posture - 1, 0):
		t2 = 5.0 + 3.0 * i
		events2.append(Twin._attack(t2, AR.GRAZE, PART.SWORD_ARM, DT.Direction.CENTER, DT.Height.MID))
	events2.append(Twin._stagger(t2))
	events2.append(Twin._attack(t2 + 0.7, AR.HIT, PART.TORSO, DT.Direction.CENTER, DT.Height.MID))
	return events2


## 한 날 목록(플래그로 거르기 전 전부)의 어김: ① 같은 종류 둘 · ② 아는 손 쌍둥이.
func _day_problems(day_n: int, boards: Array[Commission]) -> Array[String]:
	var out: Array[String] = []
	for i in boards.size():
		var x := boards[i]
		var kind_x := _kind_of(x)
		if kind_x == "":
			continue
		for j in boards.size():
			if i == j:
				continue
			var y := boards[j]
			var kind_y := _kind_of(y)
			if kind_y == "" or _board_key(x) == _board_key(y):
				continue
			if j > i and kind_x == kind_y:
				out.append("① %d일차: %s · %s가 같은 종류(%s)" % [day_n, x.resource_path.get_file(), y.resource_path.get_file(), kind_x])
			var events := _knowing_events(x)
			if not events.is_empty() and Twin.perfect(y.conditions, y.modifiers, events, y.intent):
				out.append("② %d일차: %s의 아는 손 대본이 %s를 만점으로 만든다" % [day_n, x.resource_path.get_file(), y.resource_path.get_file()])
	return out


## 가산 · 첫 닿음 칸의 지문(종류 · 부위 · 곳 수 · 값 · 바란 곳 · 어긋난 점수).
func _slot_signature(c: Commission) -> String:
	var intent_part := "-"
	if c.intent != null:
		intent_part = "%d/%d/%d/%d" % [int(c.intent.kind), int(c.intent.part), c.intent.spread_parts, c.intent.tip_bonus]
	var touch_part := "-"
	var cond: FirstBloodCondition = null
	if not c.conditions.is_empty():
		cond = c.conditions[0] as FirstBloodCondition
	if cond != null:
		touch_part = "%s/%d" % [str(cond.first_touch_parts), cond.first_touch_miss_score]
	return "%s|%s" % [intent_part, touch_part]


## ③ 사본(기억 사본 · 문 자리 사본)의 칸이 S0과 같다.
func _copy_problems(copy: Commission, base: Commission) -> Array[String]:
	var out: Array[String] = []
	if _slot_signature(copy) != _slot_signature(base):
		out.append("③ %s의 칸(%s)이 %s(%s)와 다르다" % [copy.resource_path.get_file(), _slot_signature(copy), base.resource_path.get_file(), _slot_signature(base)])
	return out


# ================================================================ T590

func t590_data_rules() -> String:
	var errs: Array[String] = []
	var all: Array[Commission] = []
	all.append_array(CommissionLibrary.load_tree(COMMISSION_DIR))
	all.append_array(CommissionLibrary.load_tree(TRIAL_DIR))
	var partner_paths := {}
	for c in all:
		if c.partner != null and c.partner.resource_path != "":
			partner_paths[c.partner.resource_path] = true
	var seen := 0
	for c in all:
		if c.intent == null:
			continue
		seen += 1
		var stem := c.resource_path.get_file().get_basename()
		var problems := _rule_problems(c, partner_paths)
		for p in problems:
			errs.append("[%s] %s" % [stem, p])
		var posture := Twin.posture_of(c)
		var side := Twin.side_of(c)
		_expect(errs, not c.intent.kept(Twin.record_of(Twin.events_a(posture, side, c.opponent_wears_hat))), "[%s] 게으른 손 대본 A가 뜻을 지킨다" % stem)
		_expect(errs, not c.intent.kept(Twin.record_of(Twin.events_b(posture))), "[%s] 게으른 손 대본 B가 뜻을 지킨다" % stem)
		print("INFO T590 %s 종류 %d 값 %d 큰 칼질 %d" % [stem, int(c.intent.kind), c.intent.tip_bonus, _big_count(c.opponent)])
	_expect(errs, seen >= 3, "[판] 뜻 판이 %d개뿐(시험 셋이 서야 함)" % seen)
	# 반증: 규칙이 실제로 걸리는가
	var hat := _load_copy(HAT_PATH)
	var with_mod := hat.duplicate() as Commission
	var mods: Array[CommissionCondition] = [ForbidCondition.new()]
	with_mod.modifiers = mods
	_expect(errs, not _rule_problems(with_mod, partner_paths).is_empty(), "[반증] 덧조건을 얹은 사본이 안 걸림")
	var high := hat.duplicate() as Commission
	var high_intent := hat.intent.duplicate() as CommissionIntent
	high_intent.tip_bonus = 14
	high.intent = high_intent
	_expect(errs, not _rule_problems(high, partner_paths).is_empty(), "[반증] 값 14가 안 걸림")
	var graze := hat.duplicate() as Commission
	var tp := TargetPartCondition.new()
	tp.target_part = int(PART.HAT)
	tp.graze_penalty = 10
	var conds: Array[CommissionCondition] = [tp]
	graze.conditions = conds
	_expect(errs, not _rule_problems(graze, partner_paths).is_empty(), "[반증] 스침 감점 판의 ①이 안 걸림")
	var spread := _load_copy(SPREAD_PATH)
	_expect(errs, _rule_problems(spread, partner_paths).is_empty(), "[반증] 바탕 판(r13d_intent_spread)이 이미 규칙을 어김")
	var touch_cond := FirstBloodCondition.new()
	touch_cond.first_touch_parts = [PART.LEGS]
	var touch_conds: Array[CommissionCondition] = [touch_cond]
	spread.conditions = touch_conds
	_expect(errs, not _rule_problems(spread, partner_paths).is_empty(), "[반증] 첫 닿음 판에 얹은 가산이 안 걸림")
	return _result(errs)


## D3의 규칙 어김 목록(빈 목록이 통과).
func _rule_problems(c: Commission, partner_paths: Dictionary) -> Array[String]:
	var out: Array[String] = []
	var intent := c.intent
	if not c.modifiers.is_empty():
		out.append("덧조건이 있다")
	if c.extra_order != null:
		out.append("덤이 있다")
	if c.partner != null:
		out.append("짝이 있다")
	if partner_paths.has(c.resource_path):
		out.append("남의 짝이다")
	if c.conditions.size() != 1:
		out.append("본 조건이 %d개" % c.conditions.size())
		return out
	var cond: CommissionCondition = c.conditions[0]
	if cond is FirstBloodCondition and not (cond as FirstBloodCondition).first_touch_parts.is_empty():
		out.append("첫 닿음 판에 가산을 얹었다(W6)")
	match intent.kind:
		CommissionIntent.Kind.ONLY_PART:
			var tp := cond as TargetPartCondition
			if tp == null or tp.graze_penalty != 0 or tp.target_part != int(intent.part):
				out.append("①은 스침 감점 0인 지정 부위 판이고 부위가 같아야 한다")
		CommissionIntent.Kind.SPREAD:
			var fb := cond as FirstBloodCondition
			var tp2 := cond as TargetPartCondition
			if not ((fb != null and fb.risky_graze_penalty == 0) or (tp2 != null and tp2.graze_penalty == 0)):
				out.append("②는 스침 감점 0인 첫 피 또는 지정 부위 판이어야 한다")
		CommissionIntent.Kind.BIG_FINISH:
			var fb3 := cond as FirstBloodCondition
			var tp3 := cond as TargetPartCondition
			if fb3 == null and tp3 == null:
				out.append("③은 첫 피 또는 지정 부위 판이어야 한다")
			if _big_count(c.opponent) < 1:
				out.append("③의 상대에게 큰 칼질이 없다")
	if intent.tip_bonus <= 0 or intent.tip_bonus > ceili(c.tip_max / 2.0):
		out.append("값 %d가 0 초과 %d 이하가 아니다" % [intent.tip_bonus, ceili(c.tip_max / 2.0)])
	return out


## 상대의 공격 · 버릇 반응 가운데 is_big인 것의 수.
func _big_count(opponent: OpponentData) -> int:
	if opponent == null:
		return 0
	var n := 0
	for atk in opponent.attacks:
		if atk != null and atk.is_big:
			n += 1
	for habit in opponent.habits:
		if habit == null:
			continue
		for prop: Dictionary in habit.get_property_list():
			var value: Variant = habit.get(String(prop["name"]))
			if value is AttackData and value.is_big:
				n += 1
			elif value is Array:
				for item: Variant in value:
					if item is AttackData and item.is_big:
						n += 1
	return n


# ================================================================ T591

func t591_screens() -> String:
	var errs: Array[String] = []
	_check_result_panel(errs)
	_check_settlement(errs)
	for path in [HAT_PATH, SPREAD_PATH, BIG_PATH]:
		var c := load(path) as Commission
		_expect(errs, SelectScript.condition_lines(c) <= SelectScript.COND_LINES, "[카드] %s 조건 글 %d줄 (한도 %d)" % [path.get_file(), SelectScript.condition_lines(c), SelectScript.COND_LINES])
	return _result(errs)


func _details_of(panel: ResultPanel) -> Label:
	return panel.get("_details") as Label


func _show(commission: Commission, record: DuelRecord) -> Dictionary:
	var core := DuelCore.new()
	core.record = record
	core.end_reason = DT.EndReason.OPPONENT_HIT
	var panel := ResultPanel.new()
	_tree.root.add_child(panel)
	panel.show_result(core, commission)
	var label := _details_of(panel)
	var text := label.text
	var font := label.get_theme_font("font")
	var height := font.get_multiline_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, DETAIL_WIDTH, 20).y
	panel.free()
	return {"text": text, "lines": text.split("\n").size(), "height": height}


func _check_result_panel(errs: Array[String]) -> void:
	var hat := _load_copy(HAT_PATH)
	hat.moment_lines = [] # 손님의 말 줄은 T594가 본다(R13e)
	var kept := _show(hat, _hat_finish([PART.HAT, PART.HAT, PART.HAT]))
	_expect(errs, String(kept["text"]).contains("뜻대로 — 스침 3 가운데 모자 3"), "[결과판] 지킨 판의 줄이 없음: %s" % String(kept["text"]).replace("\n", " / "))
	_expect(errs, float(kept["height"]) <= DETAIL_HEIGHT, "[결과판] 내역 높이 %.0f가 %.0f를 넘음" % [float(kept["height"]), DETAIL_HEIGHT])
	var missed := _show(hat, _hat_finish([PART.SWORD_ARM, PART.SWORD_ARM, PART.SWORD_ARM]))
	_expect(errs, String(missed["text"]).contains("뜻대로는 아님"), "[결과판] 못 지킨 판의 줄이 없음")
	var bare := hat.duplicate() as Commission
	bare.intent = null
	var plain := _show(bare, _hat_finish([PART.HAT, PART.HAT, PART.HAT]))
	_expect(errs, int(kept["lines"]) == int(plain["lines"]) + 1 and not String(plain["text"]).contains("뜻대로"), "[결과판] 칸 없는 사본의 줄 수가 한 줄 적지 않음(%d / %d)" % [int(kept["lines"]), int(plain["lines"])])


func _check_settlement(errs: Array[String]) -> void:
	var day := _day_of(_guest(100, true), _economy())
	var result := _fight(day, _hat_finish([PART.HAT, PART.HAT, PART.HAT]))
	var screen: Node = _d._spawn_screen(Session.SETTLEMENT_PATH, day)
	_expect(errs, int(result["intent_tip"]) > 0 and Ui.all_text(screen).contains("뜻대로 +%d" % int(result["intent_tip"])), "[정산] 팁 이름에 '뜻대로 +N'이 없음")
	screen.free()
	var miss_day := _day_of(_guest(100, true), _economy())
	_fight(miss_day, _hat_finish([PART.SWORD_ARM, PART.SWORD_ARM, PART.SWORD_ARM]))
	var miss_screen: Node = _d._spawn_screen(Session.SETTLEMENT_PATH, miss_day)
	_expect(errs, not Ui.all_text(miss_screen).contains("뜻대로"), "[정산] 못 지킨 판에 '뜻대로'가 보임")
	miss_screen.free()
