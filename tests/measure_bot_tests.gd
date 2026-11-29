extends RefCounted
## T330, T331: 계획 R06a의 봇 칸 둘 — return_fn(물러서는 봇이 돌아오는 W의 시각), throw_fn(져 주는 봇).
## 통계 쪽(tests/duel_stats.gd)은 SceneTree 스크립트라 여기서 못 돈다: 줄 쪽은 tests/verify.ps1을 건 V1 · V2의 기계 견줌이 본다.
## 상대는 core_tests의 찌르기 하나짜리 사본에 공격 하나를 직접 적은 것이다(예비 1.0초, 빈틈 · 헛친 빈틈 1.0초 — 로드한 .tres의 값에 흔들리지 않게).

const Core := preload("res://tests/core_tests.gd")
const Bot := preload("res://tests/duel_bots.gd")
const DT := preload("res://scripts/duel/duel_types.gd")

const DELTA := 1.0 / 60.0
const THROW_MATCH_PATH := "res://data/commissions/throw_match.tres"
## 시각을 견줄 때의 여유(초): tick 하나.
const EPS := 0.02
const AIM_MID_THRUST := [DT.Direction.CENTER, DT.Height.MID]

var _h := Core.new()


func list(_tree: SceneTree) -> Array:
	return [
		{"id": "T330", "name": "물러서는 봇의 칸: 돌아오는 W의 시각 · 헛침 갈래 · 누르지 않음", "fn": t330_return_fn},
		{"id": "T331", "name": "져 주는 봇의 칸: 풀린 뒤 공격 중에 맞는다", "fn": t331_throw_fn},
	]


func cleanup() -> void:
	_h.cleanup()
	_h = null


# ================================================================ 도우미

func _expect(errs: Array[String], cond: bool, msg: String) -> void:
	if not cond:
		errs.append(msg)


func _result(errs: Array[String]) -> String:
	return "OK" if errs.is_empty() else " / ".join(errs)


## 공격 하나(예비 tell초, 빈틈 recovery초)만 쓰는 상대. whiff_mult는 헛친 빈틈의 배율, approach는 멀리에서 다가오는 시간(길면 안 다가온다).
## feint가 참이면 뿌리가 헛손질이고 0.6초 뒤에 진짜 타격 하나가 이어진다.
func _opp(recovery := 1.0, whiff_mult := 1.0, approach := 1000.0, feint := false) -> OpponentData:
	var o := _h._make_opp("thrust")
	var root := AttackData.new()
	root.attack_name = "시험"
	root.direction = DT.Direction.CENTER
	root.tell_time = 1.0
	root.recovery_time = recovery
	if feint:
		root.feint = true
		root.direction = DT.Direction.LEFT
		var real := AttackData.new()
		real.attack_name = "진짜"
		real.direction = DT.Direction.CENTER
		real.tell_time = 0.6
		var steps: Array[Resource] = [real]
		root.chain = steps
	var attacks: Array[AttackData] = [root]
	o.attacks = attacks
	o.whiff_recovery_multiplier = whiff_mult
	o.approach_delay = approach
	o.use_heights = false
	return o


## cfg_fn(core) -> Dictionary로 봇을 만들고 until초까지(또는 내 ATTACK이 stop_attacks개 나올 때까지) 돌린다.
func _play(opp: OpponentData, cfg_fn: Callable, until: float, stop_attacks := 0, seed_value := 1,
		conditions: Array[CommissionCondition] = [], has_hat := false) -> DuelCore:
	var core := _h._make_core(opp, seed_value, conditions, has_hat)
	var bot := Bot.new(core, cfg_fn.call(core))
	while not core.ended and core.time < until:
		core.tick(DELTA)
		bot.update()
		if stop_attacks > 0 and core.record.of_type(DuelRecord.ATTACK).size() >= stop_attacks:
			break
	return core


func _events(core: DuelCore, type: StringName, from_t := -1.0) -> Array[Dictionary]:
	var out: Array[Dictionary] = []
	for ev in core.record.events:
		if ev["type"] == type and float(ev["t"]) >= from_t:
			out.append(ev)
	return out


func _first(core: DuelCore, type: StringName) -> Dictionary:
	var found := _events(core, type)
	return found[0] if not found.is_empty() else {}


## 막기를 떼고 물러서는 길의 설정. offset이 null이 아니면 return_fn(타격 시각 + offset)을 단다. calls는 return_fn이 불린 이벤트 종류를 쌓는다.
func _cfg_retreat(_core: DuelCore, offset: Variant, calls: Array) -> Dictionary:
	var cfg := {"guard_fn": _guard_retreat, "whiff_fn": _aim_whiff, "want_distance": DT.Distance.ENGAGE}
	if offset != null:
		cfg["return_fn"] = _record_return.bind(calls, float(offset))
	return cfg


func _guard_retreat(_atk: AttackData, _index: int) -> StringName:
	return &"retreat"


func _guard_hold(_atk: AttackData, _index: int) -> StringName:
	return &"hold"


func _aim_whiff(ev: Dictionary) -> Variant:
	return AIM_MID_THRUST if float(ev["recovery"]) > 0.0 else null


func _aim_counter(ev: Dictionary) -> Variant:
	return AIM_MID_THRUST if float(ev["recovery"]) > 0.0 else null


func _record_return(ev: Dictionary, calls: Array, offset: float) -> Variant:
	calls.append(ev["type"])
	return float(ev["strike_time"]) + offset


## 지금 STEP_START의 목표 간격들(첫 TELL_START 이후).
func _step_targets(core: DuelCore, from_t: float) -> Array[int]:
	var out: Array[int] = []
	for ev in _events(core, DuelRecord.STEP_START, from_t):
		out.append(int(ev["target"]))
	return out


# ================================================================ T330

func t330_return_fn() -> String:
	var errs: Array[String] = []
	var none: Array = []

	# ① 바짝(타격 − 0.3 + 0.05): 물러서고, 타격은 멀리에서 헛치고, 타격 뒤에 교전에 닿아 빈틈 안에서 스친다. 걸음은 둘뿐이다.
	var core := _play(_opp(), _cfg_retreat.bind(-0.25, none), 8.0, 1)
	var t0 := float(_first(core, DuelRecord.TELL_START).get("t", -1.0))
	var strike := _first(core, DuelRecord.STRIKE)
	var attack := _first(core, DuelRecord.ATTACK)
	_expect(errs, t0 >= 0.0 and not strike.is_empty() and not attack.is_empty(), "① 예비 · 타격 · 내 공격이 다 나오지 않음")
	if not strike.is_empty() and not attack.is_empty():
		_expect(errs, _step_targets(core, t0) == [DT.Distance.FAR, DT.Distance.ENGAGE], "① 걸음 목표 %s (기대 멀리 → 교전 둘뿐)" % str(_step_targets(core, t0)))
		_expect(errs, strike["result"] == DT.StrikeResult.WHIFF, "① 타격이 헛침이 아님")
		_expect(errs, attack["result"] == DT.AttackResult.GRAZE, "① 내 공격이 빈틈 안에서 스침이 아님")
		_expect(errs, float(attack["t"]) <= float(strike["recovery_end"]) + 0.0001, "① 내 공격이 빈틈 뒤에 닿음")
		_expect(errs, int(attack["pressed_distance"]) == DT.Distance.ENGAGE, "① 내 공격을 교전이 아닌 곳에서 누름")

	# ② 늦게(타격 + 0.25): 타격 때 멀리 · 헛침, 걸음 둘, 돌아오는 W는 타격 + 0.25 뒤, 빈틈 안에서 닿음.
	core = _play(_opp(), _cfg_retreat.bind(0.25, none), 8.0, 1)
	t0 = float(_first(core, DuelRecord.TELL_START).get("t", -1.0))
	strike = _first(core, DuelRecord.STRIKE)
	attack = _first(core, DuelRecord.ATTACK)
	_expect(errs, not strike.is_empty() and not attack.is_empty(), "② 타격 · 내 공격이 나오지 않음")
	if not strike.is_empty() and not attack.is_empty():
		var steps := _events(core, DuelRecord.STEP_START, t0)
		_expect(errs, _step_targets(core, t0) == [DT.Distance.FAR, DT.Distance.ENGAGE], "② 걸음 목표 %s" % str(_step_targets(core, t0)))
		_expect(errs, strike["result"] == DT.StrikeResult.WHIFF, "② 타격이 헛침이 아님")
		_expect(errs, attack["result"] == DT.AttackResult.GRAZE, "② 내 공격이 빈틈 안에서 스침이 아님")
		_expect(errs, int(attack["pressed_distance"]) == DT.Distance.ENGAGE, "② 내 공격의 pressed_distance가 교전이 아님")
		if steps.size() == 2:
			_expect(errs, float(steps[1]["t"]) >= float(strike["t"]) + 0.25 - EPS, "② 돌아오는 걸음이 타격 + 0.25보다 일찍 나감 (%.3f)" % (float(steps[1]["t"]) - float(strike["t"])))
	# 회수 0인 사본: 타격 + 0.25 전에는 교전으로 가는 걸음이 없고, 그 뒤에 한 번 나간다.
	core = _play(_opp(1.0, 0.0), _cfg_retreat.bind(0.25, none), 3.0)
	t0 = float(_first(core, DuelRecord.TELL_START).get("t", -1.0))
	strike = _first(core, DuelRecord.STRIKE)
	_expect(errs, not strike.is_empty() and float(strike["recovery"]) == 0.0, "② 회수 0 사본의 타격이 없거나 빈틈이 있음")
	if not strike.is_empty():
		var back := 0
		for ev in _events(core, DuelRecord.STEP_START, float(strike["t"])):
			if int(ev["target"]) == DT.Distance.ENGAGE:
				back += 1
				_expect(errs, float(ev["t"]) >= float(strike["t"]) + 0.25 - EPS, "② 회수 0 사본에서 타격 + 0.25 전에 교전으로 가는 걸음")
		_expect(errs, back == 1, "② 회수 0 사본에서 돌아오는 걸음 %d번 (기대 1)" % back)

	# ③ 일찍(타격 − 0.45): 타격 때 교전이고 결과는 스침, 상황은 무방비.
	core = _play(_opp(), _cfg_retreat.bind(-0.45, none), 3.0)
	strike = _first(core, DuelRecord.STRIKE)
	_expect(errs, not strike.is_empty(), "③ 타격이 나오지 않음")
	if not strike.is_empty():
		_expect(errs, strike["result"] == DT.StrikeResult.GRAZE, "③ 타격이 스침이 아님")
		_expect(errs, int(strike["situation"]) == DT.Situation.UNGUARDED, "③ 상황이 무방비가 아님")

	# ④ 헛손질 뿌리: return_fn은 TELL_START에서 불리지 않고 진짜 타격의 PATTERN_STEP에서 한 번 불리며, 그 타격이 헛친다.
	var calls: Array = []
	core = _play(_opp(1.0, 1.0, 1000.0, true), _cfg_retreat.bind(-0.25, calls), 4.5, 1)
	strike = _first(core, DuelRecord.STRIKE)
	_expect(errs, calls == [DuelRecord.PATTERN_STEP], "④ return_fn이 불린 이벤트 %s (기대 PATTERN_STEP 하나)" % str(calls))
	_expect(errs, not strike.is_empty() and strike["result"] == DT.StrikeResult.WHIFF, "④ 진짜 타격이 헛침이 아님")

	# ⑤ 멀리에 있는 동안 상대가 다가오면(회수 0 사본, 돌아오는 시각은 그 뒤) 돌아오는 W는 걷지 않는다.
	core = _play(_opp(1.0, 0.0, 0.6), _cfg_retreat.bind(1.0, none), 3.5)
	strike = _first(core, DuelRecord.STRIKE)
	_expect(errs, not strike.is_empty(), "⑤ 타격이 나오지 않음")
	if not strike.is_empty():
		var approached := 0
		var close_moves := 0
		var walks_after := 0
		var approach_t := INF
		for ev in _events(core, DuelRecord.DISTANCE, float(strike["t"])):
			if ev["by"] == "opponent":
				approached += 1
				approach_t = float(ev["t"])
			if int(ev["distance"]) == DT.Distance.CLOSE:
				close_moves += 1
		for ev in _events(core, DuelRecord.STEP_START, float(strike["t"])):
			if float(ev["t"]) > approach_t:
				walks_after += 1
		_expect(errs, approached == 1, "⑤ 상대가 다가온 일이 %d번 (기대 1)" % approached)
		_expect(errs, close_moves == 0, "⑤ 밀착으로 넘어감")
		_expect(errs, walks_after == 0, "⑤ 다가온 뒤에 걸음 %d번" % walks_after)

	# ⑥ 늦게 · 회수 0.5초 사본: 돌아온 뒤에는 빈틈이 닫혀 내 공격을 누르지 않는다.
	core = _play(_opp(0.5), _cfg_retreat.bind(0.25, none), 3.0)
	strike = _first(core, DuelRecord.STRIKE)
	_expect(errs, not strike.is_empty() and float(strike["recovery"]) > 0.0, "⑥ 헛친 빈틈이 없음")
	_expect(errs, _events(core, DuelRecord.ATTACK).is_empty(), "⑥ 닫힌 빈틈에 내 공격을 눌렀다 (%d번)" % _events(core, DuelRecord.ATTACK).size())

	# ⑦ return_fn이 없는 같은 설정(지금의 &"retreat" + whiff_fn): 물러섬 → 헛침 → 한 걸음 → 공격.
	core = _play(_opp(), _cfg_retreat.bind(null, none), 8.0, 1)
	t0 = float(_first(core, DuelRecord.TELL_START).get("t", -1.0))
	var seq: Array[String] = []
	for ev in core.record.events:
		if float(ev["t"]) < t0:
			continue
		match ev["type"]:
			DuelRecord.STEP_START:
				seq.append("step%d" % int(ev["target"]))
			DuelRecord.STRIKE:
				seq.append("strike%d" % int(ev["result"]))
			DuelRecord.ATTACK:
				seq.append("attack")
	var want: Array[String] = ["step%d" % DT.Distance.FAR, "strike%d" % DT.StrikeResult.WHIFF, "step%d" % DT.Distance.ENGAGE, "attack"]
	_expect(errs, seq == want, "⑦ 옛 꼴의 차례 %s (기대 %s)" % [str(seq), str(want)])
	return _result(errs)


# ================================================================ T331

## 시각 from_t 뒤의 예비 동작부터 타격 0.25초 앞을 돌려준다. 헛손질에는 null이다(판정이 없어 맞을 수 없다).
func _throw_when(ev: Dictionary, from_t: float) -> Variant:
	if (ev["attack"] as AttackData).feint or float(ev["t"]) < from_t:
		return null
	return float(ev["strike_time"]) - 0.25


## 의뢰 게이지의 pending이 0이 된 뒤부터 풀린다(통계 쪽의 ready와 같은 셈). 한 번 풀리면 끝까지 풀린 채다.
func _throw_ready(ev: Dictionary, core: DuelCore, conditions: Array[CommissionCondition], state: Dictionary) -> Variant:
	if (ev["attack"] as AttackData).feint:
		return null
	if not state["on"]:
		for condition in conditions:
			var meter := condition.live_meter(core.record)
			if not meter.is_empty() and int(meter["pending"]) == 0:
				state["on"] = true
		if not state["on"]:
			return null
	return float(ev["strike_time"]) - 0.25


func _cfg_throw(_core: DuelCore, from_t: float) -> Dictionary:
	return {"guard_fn": _guard_hold, "throw_fn": _throw_when.bind(from_t), "want_distance": DT.Distance.ENGAGE}


func _cfg_throw_retreat(_core: DuelCore, from_t: float) -> Dictionary:
	return {
		"guard_fn": _guard_retreat, "whiff_fn": _aim_whiff, "want_distance": DT.Distance.ENGAGE,
		"return_fn": _record_return.bind([], -0.25), "throw_fn": _throw_when.bind(from_t),
	}


func _cfg_throw_real(core: DuelCore, conditions: Array[CommissionCondition]) -> Dictionary:
	return {
		"guard_fn": _guard_hold, "counter_fn": _aim_counter, "counter_delay": 0.25,
		"throw_fn": _throw_ready.bind(core, conditions, {"on": false}), "want_distance": DT.Distance.ENGAGE,
	}


func _cfg_null_throw(core: DuelCore) -> Dictionary:
	var cfg := _cfg_plain(core)
	cfg["throw_fn"] = _throw_never
	return cfg


## 시험 상대는 멀리에서 다가오지 않으니(approach 1000) 봇이 걸어 들어가야 판이 선다.
func _cfg_plain(_core: DuelCore) -> Dictionary:
	var cfg := Bot.first_blood_cfg()
	cfg["want_distance"] = DT.Distance.ENGAGE
	return cfg


func _throw_never(_ev: Dictionary) -> Variant:
	return null


## 풀린 뒤의 타격은 모두 공격 중에 맞은 것이어야 하고, 막기를 새로 누르지도 물러서지도 않는다.
func _check_after(errs: Array[String], core: DuelCore, from_t: float, tag: String) -> void:
	var unlock := INF
	for ev in _events(core, DuelRecord.TELL_START, from_t):
		unlock = float(ev["t"])
		break
	_expect(errs, unlock < INF, "%s 풀린 뒤의 예비 동작이 없음" % tag)
	if unlock == INF:
		return
	_expect(errs, _events(core, DuelRecord.GUARD_START, unlock).is_empty(), "%s 풀린 뒤에 막기를 눌렀다" % tag)
	var hits := 0
	for ev in _events(core, DuelRecord.STRIKE, unlock):
		var result := int(ev["result"])
		if result == DT.StrikeResult.GRAZE or result == DT.StrikeResult.HIT:
			hits += 1
			_expect(errs, int(ev["situation"]) == DT.Situation.IN_ATTACK, "%s 맞은 상황 %d (기대 공격 중)" % [tag, int(ev["situation"])])
		else:
			_expect(errs, false, "%s 풀린 뒤에 막힘이나 헛침 (%d)" % [tag, result])
	_expect(errs, hits > 0, "%s 풀린 뒤에 맞은 타격이 없음" % tag)


func t331_throw_fn() -> String:
	var errs: Array[String] = []

	# ① 5초 뒤부터 풀린다: 앞에는 막힘이 있고, 뒤에는 막기 없이 공격 중에 맞아 판이 패배로 끝난다.
	var core := _play(_opp(), _cfg_throw.bind(5.0), 60.0)
	var blocked_before := 0
	for ev in _events(core, DuelRecord.STRIKE):
		if float(ev["t"]) < 5.0 and (ev["result"] == DT.StrikeResult.BLOCKED or ev["result"] == DT.StrikeResult.PARRIED):
			blocked_before += 1
	_expect(errs, blocked_before > 0, "① 5초 앞에 막힘이 없음")
	_check_after(errs, core, 5.0, "①")
	_expect(errs, core.end_reason == DT.EndReason.PLAYER_DEFEATED, "① 판이 패배로 끝나지 않음 (%d)" % core.end_reason)

	# ② 헛손질 뿌리: 헛손질의 이벤트에서는 누르지 않고 진짜 타격에서 눌러 공격 중에 맞는다.
	core = _play(_opp(1.0, 1.0, 1000.0, true), _cfg_throw.bind(0.0), 4.5)
	var step := _first(core, DuelRecord.PATTERN_STEP)
	var attack := _first(core, DuelRecord.ATTACK)
	var strike := _first(core, DuelRecord.STRIKE)
	_expect(errs, not step.is_empty() and not attack.is_empty() and not strike.is_empty(), "② 걸음 · 내 공격 · 타격이 다 나오지 않음")
	if not step.is_empty() and not attack.is_empty() and not strike.is_empty():
		_expect(errs, float(attack["t"]) >= float(step["t"]), "② 헛손질의 시각에 눌렀다")
		_expect(errs, strike["result"] == DT.StrikeResult.GRAZE and int(strike["situation"]) == DT.Situation.IN_ATTACK, "② 진짜 타격이 공격 중에 맞은 스침이 아님")

	# ③ 실제 의뢰 throw_match의 조건과 pending 0 규칙: 한 판은 풀린 뒤 공격 중에 맞고, 여러 시드 가운데 점수가 0보다 큰 판이 있다.
	var commission := load(THROW_MATCH_PATH) as Commission
	_expect(errs, commission != null and commission.opponent != null, "③ 의뢰를 읽지 못함")
	if commission != null and commission.opponent != null:
		var conditions: Array[CommissionCondition] = []
		conditions.assign(commission.conditions)
		var best := 0
		var clean := 0
		for seed_value in range(1, 6):
			var played := commission.fit_opponent(commission.opponent)
			core = _play(played, _cfg_throw_real.bind(conditions), 100.0, 0, seed_value, conditions, commission.opponent_wears_hat)
			var score := 0
			var unguarded := false
			for condition in conditions:
				score += condition.evaluate(core.record)
				for line in condition.explain(core.record):
					unguarded = unguarded or line.begins_with(DT.SITUATION_NAMES[DT.Situation.UNGUARDED])
			score = int(score / maxi(conditions.size(), 1))
			best = maxi(best, score)
			# 풀린 뒤에는 공격 중에 맞으니 무방비 의심이 없는 판이 있어야 한다(막기 · 풀리기 전의 판은 시드에 따라 흔들린다).
			if score > 0 and not unguarded:
				clean += 1
		_expect(errs, best > 0, "③ 다섯 시드 모두 충족도 0")
		_expect(errs, clean > 0, "③ 점수가 있는 판 가운데 의심 항목에 무방비가 없는 판이 없음")

	# ④ 물러서는 길(guard_fn &"retreat" + return_fn)과 함께: 풀린 뒤에는 멀리로 가는 걸음이 없고 공격 중에 맞는다.
	core = _play(_opp(), _cfg_throw_retreat.bind(3.0), 60.0)
	var unlock := INF
	for ev in _events(core, DuelRecord.TELL_START, 3.0):
		unlock = float(ev["t"])
		break
	_expect(errs, unlock < INF, "④ 풀린 뒤의 예비 동작이 없음")
	if unlock < INF:
		for ev in _events(core, DuelRecord.STEP_START, unlock):
			_expect(errs, int(ev["target"]) != DT.Distance.FAR, "④ 풀린 뒤에 멀리로 물러섬")
		_check_after(errs, core, 3.0, "④")

	# ⑤ throw_fn이 늘 null이면 없는 것과 같은 기록이다.
	var plain := _play(_opp(), _cfg_plain, 20.0)
	var nulled := _play(_opp(), _cfg_null_throw, 20.0)
	var a := _signature(plain)
	var b := _signature(nulled)
	_expect(errs, a.size() > 10, "⑤ 기록이 너무 짧음 (%d)" % a.size())
	_expect(errs, a == b, "⑤ throw_fn이 null이어도 기록이 다름 (%d줄 대 %d줄)" % [a.size(), b.size()])
	return _result(errs)


## 이벤트의 종류와 시각(밀리초)의 차례.
func _signature(core: DuelCore) -> Array[String]:
	var out: Array[String] = []
	for ev in core.record.events:
		out.append("%s@%d" % [str(ev["type"]), roundi(float(ev["t"]) * 1000.0)])
	return out
