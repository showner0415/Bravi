extends RefCounted
## T700~T703: 들어서며 찌르기(계획 126). 내가 걸음으로 멀리에 물러선 뒤의 다가섬에서만 바르톨로가 그 장으로 바로 예비를 시작한다.
## 시험 상대는 opponent_01의 .duplicate(true) 사본(빈틈의 확률 1.0 · 대기 1.5초 · 방심 끔). 로드한 자원은 고치지 않는다.

const Fourth := preload("res://tests/fourth_opponent_tests.gd")
const DT := preload("res://scripts/duel/duel_types.gd")

const BARTOLO_PATH := "res://data/opponents/opponent_01.tres"
const SECOND_PATH := "res://data/opponents/opponent_02.tres"
const WEAPON_PATH := "res://data/weapons/rapier.tres"
const DELTA := 1.0 / 60.0
const EPS := 1e-4
const IDLE := 1.5
const MEET_AFTER := 0.2
const C := DT.Direction.CENTER
const MID := DT.Height.MID

var _f: Fourth = Fourth.new()


func list(_tree: SceneTree) -> Array:
	return [
		{"id": "T700", "name": "들어서며 찌르기의 부름: 판 처음 · 치고 빠지기 · 멀리에서 W를 시작한 뒤 · 런지 예비 중의 다가섬은 그냥, 내 S로 선 멀리의 다가섬은 그 장(방심이 차도)", "fn": t700_call_rules},
		{"id": "T701", "name": "쉼과 연속 막힘: 부른 찌르기 뒤에는(결말과 무관) 보통 장을 교전에서 받아 낼 때까지 그냥 다가서고, 예비가 섰다고 · 다가섬으로 · 물러서 헛치게 해서는 쉼이 풀리지 않고, 부른 찌르기의 막힘도 연속 막힘에 들어 셋째에 큰 베기", "fn": t701_rest_and_blocks},
		{"id": "T702", "name": "이르다 · 맞받음 · 늦다가 돌진과 같은 결과이고 열리는 부위는 몸통 · 팔이다", "fn": t702_meet_outcomes},
		{"id": "T703", "name": "칸의 데이터: 9단 사본은 칸을 가지고 drill() 사본은 비었고, 칸이 빈 상대(02)는 다가선 뒤 대기한다", "fn": t703_data},
	]


# ================================================================ 도우미

func _base(path := BARTOLO_PATH, alert := false) -> OpponentData:
	var opp := (load(path) as OpponentData).duplicate(true) as OpponentData
	opp.opening_chance = 1.0
	opp.opening_miss_limit = 0
	opp.idle_time_min = IDLE
	opp.idle_time_max = IDLE
	opp.complacent_time = 0.5 if alert else 0.0
	opp.step_in_rest = 1
	return opp


func _new(opp: OpponentData) -> DuelCore:
	var rng := RandomNumberGenerator.new()
	rng.seed = 1
	var weapon := (load(WEAPON_PATH) as WeaponData).duplicate() as WeaponData
	weapon.close_bind_time = 0.0
	var core := DuelCore.new()
	var none: Array[CommissionCondition] = []
	core.setup(_f._rules(), weapon, opp, rng, none, false)
	return core


func _wait_ready(core: DuelCore) -> void:
	while not core.ended and core.player_state != DT.PlayerState.READY:
		core.tick(DELTA)


func _tick_to(core: DuelCore, at: float) -> void:
	while not core.ended and core.time < at:
		core.tick(DELTA)


## 한 걸음 들어가 교전에 선다.
func _enter(core: DuelCore) -> void:
	_wait_ready(core)
	core.step(1)
	_wait_ready(core)


## 내 S로 멀리에 물러선다(부름 깃발이 선다).
func _back_off(core: DuelCore) -> void:
	_wait_ready(core)
	core.step(-1)
	_wait_ready(core)


## 상대가 멀리 · 대기에 설 때까지 몬다(예고는 그때만 선다 — 회수 · 남은 타격 중에는 빈 값).
func _settle_far(core: DuelCore) -> void:
	var limit := core.time + 10.0
	while not core.ended and core.time < limit and not (core.brain.state == DT.OpponentState.IDLE and core.distance == DT.Distance.FAR):
		core.tick(DELTA)


## 상대가 예비 동작에 들어설 때까지(또는 limit초까지) 몬다.
func _run_to_tell(core: DuelCore, limit: float) -> bool:
	while not core.ended and core.time < limit and core.brain.state != DT.OpponentState.TELL:
		core.tick(DELTA)
	return core.brain.state == DT.OpponentState.TELL


func _tells(core: DuelCore) -> Array[Dictionary]:
	return core.record.of_type(DuelRecord.TELL_START)


func _dists(core: DuelCore, by: String) -> Array[Dictionary]:
	var out: Array[Dictionary] = []
	for ev: Dictionary in core.record.of_type(DuelRecord.DISTANCE):
		if String(ev["by"]) == by:
			out.append(ev)
	return out


func _step_in_tells(core: DuelCore) -> int:
	var count := 0
	for ev: Dictionary in _tells(core):
		if ev.has("step_in"):
			count += 1
	return count


## 물러선 뒤 들어서며 찌르기의 예비가 시작된 판.
func _to_step_in_tell(opp: OpponentData) -> DuelCore:
	var core := _new(opp)
	_enter(core)
	_back_off(core)
	_run_to_tell(core, 10.0)
	return core


func _expect(errs: Array[String], cond: bool, message: String) -> void:
	if not cond:
		errs.append(message)


func _ret(errs: Array[String]) -> String:
	return "OK" if errs.is_empty() else ", ".join(errs)


# ================================================================ T700

func t700_call_rules() -> String:
	var errs: Array[String] = []
	_t700_start(errs)
	_t700_call(errs)
	_t700_withdraw(errs)
	_t700_step_started(errs)
	_t700_alert(errs)
	_t700_lunge(errs)
	return _ret(errs)


## (가) 판 처음의 다가섬은 그냥: 깃발이 없고, 다가선 뒤 대기 시간을 거쳐 보통의 예비가 선다.
func _t700_start(errs: Array[String]) -> void:
	var core := _new(_base())
	_expect(errs, core.step_in_forecast() == &"", "[가] 판 처음의 예고가 비어 있지 않다")
	_tick_to(core, 6.0)
	var approach := _dists(core, "opponent")
	var tells := _tells(core)
	_expect(errs, not approach.is_empty() and not tells.is_empty(), "[가] 다가섬 %d · 예비 %d (기대 1 이상)" % [approach.size(), tells.size()])
	if approach.is_empty() or tells.is_empty():
		return
	_expect(errs, not approach[0].has("step_in"), "[가] 판 처음의 다가섬 이벤트에 step_in이 있다")
	_expect(errs, _step_in_tells(core) == 0, "[가] 판 처음에 들어서며 찌르기가 나갔다")
	_expect(errs, float(tells[0]["t"]) >= float(approach[0]["t"]) + IDLE - EPS, "[가] 다가선 뒤 대기를 거치지 않았다 (다가섬 %.2f · 예비 %.2f)" % [float(approach[0]["t"]), float(tells[0]["t"])])


## (나) 내 S로 멀리에 선 뒤의 다가섬: 그 장으로 바로 예비(TELL_START에 step_in, habit 없음), 같은 시각, 깃발은 내려간다.
func _t700_call(errs: Array[String]) -> void:
	var opp := _base()
	var core := _new(opp)
	_enter(core)
	_back_off(core)
	_expect(errs, core.step_in_called and core.step_in_forecast() == &"thrust", "[나] 물러선 뒤 깃발 %s · 예고 %s (기대 참 · thrust)" % [str(core.step_in_called), str(core.step_in_forecast())])
	_run_to_tell(core, 10.0)
	var tells := _tells(core)
	var approach := _dists(core, "opponent")
	_expect(errs, tells.size() == 1 and approach.size() == 1, "[나] 예비 %d · 다가섬 %d (기대 1 · 1)" % [tells.size(), approach.size()])
	if tells.is_empty() or approach.is_empty():
		return
	_expect(errs, bool(tells[0].get("step_in", false)) and not tells[0].has("habit"), "[나] 예비에 step_in이 없거나 habit이 있다")
	_expect(errs, tells[0]["attack"] == opp.step_in_attack and not bool(tells[0]["is_habit"]), "[나] 예비의 장이 들어서며 찌르기가 아니다")
	_expect(errs, absf(float(tells[0]["t"]) - float(approach[0]["t"])) < EPS, "[나] 다가선 순간에 예비가 서지 않았다 (다가섬 %.3f · 예비 %.3f)" % [float(approach[0]["t"]), float(tells[0]["t"])])
	_expect(errs, not approach[0].has("step_in"), "[나] 찌르는 다가섬의 이벤트에 쉼 열쇠가 있다")
	_expect(errs, not core.step_in_called and core.distance == DT.Distance.ENGAGE and core.brain.current_is_step_in, "[나] 다가선 뒤 깃발 %s · 간격 %d · 뇌의 표시 %s" % [str(core.step_in_called), core.distance, str(core.brain.current_is_step_in)])


## (다) 치고 빠지기로 선 멀리는 그냥: 빠지는 장을 단 사본.
func _t700_withdraw(errs: Array[String]) -> void:
	var opp := _base()
	var wd := AttackData.new()
	wd.attack_name = "빠지는 찌르기"
	wd.direction = C as DuelTypes.Direction
	wd.tell_time = 0.65
	wd.recovery_time = 1.2
	wd.withdraw = true
	wd.heights.append(MID)
	var only: Array[AttackData] = [wd]
	var none: Array[HabitData] = []
	opp.attacks = only
	opp.habits = none
	opp.attack_bag_sets = 0
	var core := _new(opp)
	_enter(core)
	while not core.ended and core.time < 10.0 and _dists(core, "withdraw").is_empty():
		core.tick(DELTA)
	_expect(errs, not _dists(core, "withdraw").is_empty(), "[다] 치고 빠지기가 일어나지 않았다")
	if _dists(core, "withdraw").is_empty():
		return
	_expect(errs, not core.step_in_called and core.step_in_forecast() == &"", "[다] 빠진 뒤에 깃발 %s · 예고 %s" % [str(core.step_in_called), str(core.step_in_forecast())])
	var before := _tells(core).size()
	while not core.ended and core.time < 14.0 and _tells(core).size() < before + 1:
		core.tick(DELTA)
	_expect(errs, _tells(core).size() > before, "[다] 빠진 뒤에 다음 예비가 서지 않았다")
	_expect(errs, _step_in_tells(core) == 0, "[다] 빠진 뒤의 다가섬에서 들어서며 찌르기가 나갔다")
	for ev in _dists(core, "opponent"):
		_expect(errs, not ev.has("step_in"), "[다] 빠진 뒤의 다가섬 이벤트에 step_in이 있다")


## (라) 멀리에서 W 걸음을 시작한 뒤(걸음 중에 다가섬이 옴)는 그냥.
func _t700_step_started(errs: Array[String]) -> void:
	var core := _new(_base())
	_enter(core)
	_back_off(core)
	_tick_to(core, core._approach_at - core.weapon.step_time * 0.5)
	core.step(1)
	_expect(errs, not core.step_in_called and core.step_in_forecast() == &"", "[라] W를 시작한 뒤 깃발 %s · 예고 %s" % [str(core.step_in_called), str(core.step_in_forecast())])
	_tick_to(core, core.time + 8.0)
	_expect(errs, not _dists(core, "opponent").is_empty() and _step_in_tells(core) == 0, "[라] 다가섬 %d · 들어서며 찌르기 %d (기대 있음 · 0)" % [_dists(core, "opponent").size(), _step_in_tells(core)])
	for ev in _dists(core, "opponent"):
		_expect(errs, not ev.has("step_in"), "[라] W 뒤의 다가섬 이벤트에 step_in이 있다")


## (마) 방심이 찬 판에서도 그 장.
func _t700_alert(errs: Array[String]) -> void:
	var core := _new(_base(BARTOLO_PATH, true))
	_enter(core)
	_back_off(core)
	_expect(errs, core.is_lunge_now() and core.step_in_forecast() == &"thrust", "[마] 방심이 찼는데 런지 %s · 예고 %s (기대 참 · thrust)" % [str(core.is_lunge_now()), str(core.step_in_forecast())])
	_run_to_tell(core, 10.0)
	_expect(errs, _step_in_tells(core) == 1, "[마] 방심이 찬 판의 들어서며 찌르기 %d (기대 1)" % _step_in_tells(core))


## (바) 런지 예비 중의 다가섬은 그냥이고 런지가 닿는다.
func _t700_lunge(errs: Array[String]) -> void:
	var core := _new(_base(BARTOLO_PATH, true))
	_enter(core)
	_back_off(core)
	_tick_to(core, core._approach_at - core.weapon.lunge_windup * 0.5)
	core.set_aim(C, MID)
	core.press_attack()
	_expect(errs, core.attack_lunge, "[바] 런지가 시작되지 않았다")
	_expect(errs, core.step_in_forecast() == &"", "[바] 런지 예비 중의 예고가 비어 있지 않다 (%s)" % str(core.step_in_forecast()))
	_tick_to(core, core.time + 1.0)
	_expect(errs, _step_in_tells(core) == 0 and _tells(core).is_empty(), "[바] 런지 예비 중의 다가섬에서 예비가 섰다 (예비 %d)" % _tells(core).size())
	var attacks := core.record.of_type(DuelRecord.ATTACK)
	_expect(errs, not attacks.is_empty() and bool(attacks[0]["lunge"]) and int(attacks[0]["result"]) == DT.AttackResult.GRAZE, "[바] 런지가 닿지 않았다 (판정 %d개)" % attacks.size())
	for ev in _dists(core, "opponent"):
		_expect(errs, not ev.has("step_in"), "[바] 런지 중의 다가섬 이벤트에 step_in이 있다")


# ================================================================ T701

func t701_rest_and_blocks() -> String:
	var errs: Array[String] = []
	_t701_rest(errs)
	_t701_block_and_parry(errs)
	_t701_dodge(errs)
	_t701_streak(errs)
	return _ret(errs)


## 창 안(시작 + 0.3)에 가운데 중단을 찌른다.
func _meet_now(core: DuelCore) -> void:
	_tick_to(core, core.brain.state_start + 0.3)
	core.set_aim(C, MID)
	core.press_attack()


## (가) 맞받은 뒤 한 번은 그냥 다가서고(DISTANCE에 step_in rest), 그다음 다시 그 장.
func _t701_rest(errs: Array[String]) -> void:
	var core := _to_step_in_tell(_base())
	_expect(errs, _step_in_tells(core) == 1, "[가] 첫 들어서며 찌르기가 서지 않았다")
	_expect(errs, core.brain.step_in_rest_left == 1 and not core.brain.step_in_rest_due, "[가] 예비가 서자마자 쉼 %d (기대 1 · 표 거짓)" % core.brain.step_in_rest_left)
	_meet_now(core)
	_wait_ready(core)
	var attacks := core.record.of_type(DuelRecord.ATTACK)
	_expect(errs, not attacks.is_empty() and StringName(attacks[0].get("meet", &"")) == &"hit", "[가] 맞받지 못했다")
	_expect(errs, core.brain.step_in_rest_left == 1, "[가] 맞받은 뒤 쉼 %d (기대 1)" % core.brain.step_in_rest_left)
	_back_off(core)
	_expect(errs, core.step_in_called, "[가] 다시 물러섰는데 깃발이 서지 않았다")
	while not core.ended and core.time < 30.0 and not (core.brain.state == DT.OpponentState.IDLE and core.distance == DT.Distance.FAR):
		core.tick(DELTA)
	_expect(errs, core.step_in_forecast() == &"rest", "[가] 쉼의 예고 %s (기대 rest)" % str(core.step_in_forecast()))
	var count := _dists(core, "opponent").size()
	while not core.ended and core.time < 30.0 and _dists(core, "opponent").size() == count:
		core.tick(DELTA)
	var ev: Dictionary = _dists(core, "opponent").back()
	_expect(errs, StringName(ev.get("step_in", &"")) == &"rest", "[가] 쉬며 다가선 이벤트에 step_in rest가 없다")
	_expect(errs, _tells(core).size() == 1 and core.brain.state == DT.OpponentState.IDLE, "[가] 쉬는 다가섬에서 바로 예비가 섰다 (예비 %d)" % _tells(core).size())
	_expect(errs, core.brain.step_in_rest_left == 1 and not core.step_in_called, "[가] 쉼 다가섬 뒤 쉼 %d · 깃발 %s (기대 1 · 거짓)" % [core.brain.step_in_rest_left, str(core.step_in_called)])
	# 쉼은 다가섬으로 풀리지 않는다: 곧바로 다시 물러서도 둘째 쉼 다가섬이다.
	_back_off(core)
	_expect(errs, core.step_in_forecast() == &"rest", "[가] 곧바로 다시 물러선 뒤 예고 %s (기대 rest)" % str(core.step_in_forecast()))
	count = _dists(core, "opponent").size()
	while not core.ended and core.time < 60.0 and _dists(core, "opponent").size() == count:
		core.tick(DELTA)
	_expect(errs, StringName(_dists(core, "opponent").back().get("step_in", &"")) == &"rest" and core.brain.step_in_rest_left == 1, "[가] 둘째 다가섬이 쉼이 아니거나 쉼 %d (기대 rest · 1)" % core.brain.step_in_rest_left)
	# 보통 예비가 서도 쉼은 그대로이고, 그 장의 첫 타격을 막으면 풀린다.
	var before := _tells(core).size()
	while not core.ended and core.time < 90.0 and _tells(core).size() == before:
		core.tick(DELTA)
	_expect(errs, _step_in_tells(core) == 1 and core.brain.step_in_rest_left == 1, "[가] 보통 예비가 선 순간 들어서며 찌르기 %d · 쉼 %d (기대 1 · 1)" % [_step_in_tells(core), core.brain.step_in_rest_left])
	_block_first_strike(core)
	_expect(errs, core.brain.step_in_rest_left == 0, "[가] 보통 장의 첫 타격을 막은 뒤 쉼 %d (기대 0)" % core.brain.step_in_rest_left)
	core.set_guard(false)
	_back_off(core)
	_settle_far(core)
	_expect(errs, core.step_in_forecast() == &"thrust", "[가] 쉼이 끝난 뒤 예고 %s (기대 thrust)" % str(core.step_in_forecast()))
	while not core.ended and core.time < 150.0 and _step_in_tells(core) < 2:
		core.tick(DELTA)
	_expect(errs, _step_in_tells(core) == 2, "[가] 쉼 다음에 다시 그 장이 서지 않았다 (들어서며 찌르기 %d)" % _step_in_tells(core))


## 지금 서 있는 예비의 첫 타격 방향 · 높이로 막기를 쥐고 그 STRIKE가 날 때까지 몬다.
func _block_first_strike(core: DuelCore) -> void:
	var before := core.record.of_type(DuelRecord.STRIKE).size()
	var atk := core.brain.current_attack
	core.set_aim(atk.direction as DT.Direction, core.brain.strike_heights[0] as DT.Height)
	core.set_guard(true)
	var limit := core.time + 4.0
	while not core.ended and core.time < limit and core.record.of_type(DuelRecord.STRIKE).size() == before:
		core.tick(DELTA)


## (나) 막힘과 패리도 쉬게 한다 — 들어서며 찌르기 자신의 판정은 쉼을 줄이지 않는다.
func _t701_block_and_parry(errs: Array[String]) -> void:
	var blocked := _to_step_in_tell(_base())
	blocked.set_aim(C, MID)
	blocked.set_guard(true)
	_tick_to(blocked, blocked.brain.state_end + 0.3)
	var strikes := blocked.record.of_type(DuelRecord.STRIKE)
	_expect(errs, not strikes.is_empty() and int(strikes[0]["result"]) == DT.StrikeResult.BLOCKED, "[나] 막기가 막힘이 아니다")
	_expect(errs, blocked.brain.step_in_rest_left == 1 and blocked.brain.blocked_streak == 1, "[나] 막힌 뒤 쉼 %d · 연속 막힘 %d (기대 1 · 1)" % [blocked.brain.step_in_rest_left, blocked.brain.blocked_streak])
	var parried := _to_step_in_tell(_base())
	parried.set_aim(C, MID)
	_tick_to(parried, parried.brain.state_end - parried.weapon.parry_window * 0.5)
	parried.set_guard(true)
	_tick_to(parried, parried.brain.state_end + 0.3)
	var pstrikes := parried.record.of_type(DuelRecord.STRIKE)
	_expect(errs, not pstrikes.is_empty() and int(pstrikes[0]["result"]) != DT.StrikeResult.GRAZE and int(pstrikes[0]["result"]) != DT.StrikeResult.HIT, "[나] 패리 시도가 맞았다")
	_expect(errs, parried.brain.step_in_rest_left == 1, "[나] 패리 뒤 쉼 %d (기대 1)" % parried.brain.step_in_rest_left)
	# 맞음(막지 않음)과 헛침(그 예비 중 S로 멀리)도 쉼 1이다.
	var hit := _to_step_in_tell(_base())
	_tick_to(hit, hit.brain.state_end + 0.3)
	_expect(errs, hit.brain.step_in_rest_left == 1, "[나] 맞은 뒤 쉼 %d (기대 1)" % hit.brain.step_in_rest_left)
	var whiff := _to_step_in_tell(_base())
	whiff.step(-1)
	_tick_to(whiff, whiff.brain.state_end + 0.3)
	_expect(errs, whiff.brain.step_in_rest_left == 1, "[나] 헛침 뒤 쉼 %d (기대 1)" % whiff.brain.step_in_rest_left)
	for c: DuelCore in [blocked, parried, hit]:
		# 막기를 쥔 채면 READY가 오지 않아 걸음이 서지 않는다.
		c.set_guard(false)
		_back_off(c)
	_wait_ready(whiff)
	for c: DuelCore in [blocked, parried, hit, whiff]:
		_settle_far(c)
		_expect(errs, c.step_in_forecast() == &"rest", "[나] 쉼 1 뒤 물러선 예고 %s (기대 rest)" % str(c.step_in_forecast()))


## (다) D1 고리: 예비를 보고 물러서 헛치게 해도 쉼은 풀리지 않고, 받아 내야 풀린다.
func _t701_dodge(errs: Array[String]) -> void:
	var core := _to_step_in_tell(_base())
	core.set_aim(C, MID)
	core.set_guard(true)
	_tick_to(core, core.brain.state_end + 0.3)
	core.set_guard(false)
	_wait_ready(core)
	_expect(errs, core.brain.step_in_rest_left == 1, "[고리] 부른 찌르기를 막은 뒤 쉼 %d (기대 1)" % core.brain.step_in_rest_left)
	var before := _tells(core).size()
	while not core.ended and core.time < 60.0 and _tells(core).size() == before:
		core.tick(DELTA)
	_expect(errs, _tells(core).size() > before and not _tells(core).back().has("step_in") and core.brain.step_in_rest_left == 1, "[고리] 보통 예비가 선 순간 쉼 %d (기대 1 · step_in 없음)" % core.brain.step_in_rest_left)
	var strikes := core.record.of_type(DuelRecord.STRIKE).size()
	core.step(-1)
	_wait_ready(core)
	_expect(errs, core.step_in_called and core.distance == DT.Distance.FAR, "[고리] 예비 중 물러선 뒤 깃발 %s · 간격 %d (기대 참 · 멀리)" % [str(core.step_in_called), core.distance])
	var rest_changes := 0
	while not core.ended and core.time < 90.0 and not (core.brain.state == DT.OpponentState.IDLE and core.distance == DT.Distance.FAR):
		if core.brain.step_in_rest_left != 1:
			rest_changes += 1
		core.tick(DELTA)
	var new_strikes := core.record.of_type(DuelRecord.STRIKE)
	_expect(errs, new_strikes.size() == strikes + 1 and int(new_strikes.back()["result"]) == DT.StrikeResult.WHIFF, "[고리] 물러선 뒤 그 장의 타격이 헛침이 아니다 (타격 %d → %d) — 걸음이 예비보다 길면 보고" % [strikes, new_strikes.size()])
	_expect(errs, core.brain.step_in_rest_left == 1 and rest_changes == 0 and core.step_in_forecast() == &"rest", "[고리] 헛침 뒤 쉼 %d · 변한 틱 %d · 예고 %s (기대 1 · 0 · rest)" % [core.brain.step_in_rest_left, rest_changes, str(core.step_in_forecast())])
	var count := _dists(core, "opponent").size()
	var step_ins := _step_in_tells(core)
	while not core.ended and core.time < 120.0 and _dists(core, "opponent").size() == count:
		if core.brain.step_in_rest_left != 1:
			rest_changes += 1
		core.tick(DELTA)
	_expect(errs, StringName(_dists(core, "opponent").back().get("step_in", &"")) == &"rest" and rest_changes == 0, "[고리] 헛친 뒤의 다가섬이 쉼 다가섬이 아니다 (쉼이 변한 틱 %d)" % rest_changes)
	before = _tells(core).size()
	while not core.ended and core.time < 150.0 and _tells(core).size() == before:
		core.tick(DELTA)
	_expect(errs, _step_in_tells(core) == step_ins and core.brain.step_in_rest_left == 1, "[고리] 쉼 다가섬 뒤의 예비에 step_in이 붙었다")
	_block_first_strike(core)
	_expect(errs, core.brain.step_in_rest_left == 0, "[고리] 받아 낸 뒤 쉼 %d (기대 0)" % core.brain.step_in_rest_left)
	core.set_guard(false)
	_back_off(core)
	_settle_far(core)
	_expect(errs, core.step_in_forecast() == &"thrust", "[고리] 받아 낸 뒤 예고 %s (기대 thrust)" % str(core.step_in_forecast()))
	while not core.ended and core.time < 200.0 and _step_in_tells(core) == step_ins:
		core.tick(DELTA)
	_expect(errs, _step_in_tells(core) == step_ins + 1, "[고리] 받아 낸 뒤 다시 부른 찌르기가 서지 않았다")


## (라) 부른 찌르기의 막힘이 연속 막힘에 들어 보통 장을 막아 가면 버릇의 큰 베기가 선다.
func _t701_streak(errs: Array[String]) -> void:
	var core := _to_step_in_tell(_base())
	core.set_aim(C, MID)
	core.set_guard(true)
	_tick_to(core, core.brain.state_end + 0.3)
	_expect(errs, core.brain.blocked_streak == 1 and core.brain.step_in_rest_left == 1, "[다] 부른 찌르기 막힘 뒤 연속 막힘 %d · 쉼 %d (기대 1 · 1)" % [core.brain.blocked_streak, core.brain.step_in_rest_left])
	var seen := _tells(core).size()
	var habit: Dictionary = {}
	# 버릇이 서는 순간 연속 막힘은 0으로 돌아가니 가장 높았던 값을 본다.
	var peak := core.brain.blocked_streak
	while not core.ended and core.time < 120.0 and habit.is_empty():
		peak = maxi(peak, core.brain.blocked_streak)
		if core.brain.state == DT.OpponentState.TELL:
			var atk := core.brain.current_attack
			var idx := mini(core.brain.step_index, core.brain.strike_heights.size() - 1)
			core.set_aim(atk.direction as DT.Direction, core.brain.strike_heights[idx] as DT.Height)
		core.tick(DELTA)
		var tells := _tells(core)
		if tells.size() > seen:
			seen = tells.size()
			if bool(tells.back()["is_habit"]):
				habit = tells.back()
			elif tells.size() == 2:
				_expect(errs, core.brain.step_in_rest_left == 1 and not tells.back().has("step_in"), "[다] 첫 보통 예비가 선 순간 쉼 %d (기대 1)" % core.brain.step_in_rest_left)
	_expect(errs, not habit.is_empty(), "[다] 막아 가도 버릇의 큰 베기가 서지 않았다")
	if not habit.is_empty():
		var big := habit["attack"] as AttackData
		_expect(errs, big != null and big.is_big and not habit.has("step_in"), "[다] 버릇의 예비가 큰 베기가 아니다")
		_expect(errs, peak >= 3, "[다] 부른 찌르기 막힘 1을 포함해 3 이상이어야 하는데 가장 높은 연속 막힘 %d" % peak)
		_expect(errs, core.brain.step_in_rest_left == 0, "[다] 보통 장을 막은 뒤 쉼 %d (기대 0)" % core.brain.step_in_rest_left)


# ================================================================ T702

func t702_meet_outcomes() -> String:
	var errs: Array[String] = []
	var opp := _base()
	# 이르다(시작 + 0.05, 막기를 쥔 채): 막힘 · 대가 없음.
	var early := _to_step_in_tell(opp)
	_expect(errs, early.brain.pose_openings() == ((1 << DT.Part.TORSO) | (1 << DT.Part.SWORD_ARM)), "[열림] 열리는 부위 표지 %d (기대 몸통 · 칼 든 팔)" % early.brain.pose_openings())
	early.set_aim(C, MID)
	early.set_guard(true)
	_tick_to(early, early.brain.state_start + 0.05)
	early.press_attack()
	_tick_to(early, early.brain.state_end + 0.2)
	var e_attacks := early.record.of_type(DuelRecord.ATTACK)
	var e_strikes := early.record.of_type(DuelRecord.STRIKE)
	_expect(errs, e_attacks.size() == 1 and e_strikes.size() == 1, "[이름] 이른 찌름의 판정 %d · 타격 %d (기대 1 · 1)" % [e_attacks.size(), e_strikes.size()])
	if e_attacks.size() == 1 and e_strikes.size() == 1:
		_expect(errs, int(e_attacks[0]["result"]) == DT.AttackResult.BLOCKED and StringName(e_attacks[0].get("meet", &"")) == &"early" and int(e_attacks[0]["posture_gain"]) == 0, "[이름] 이른 찌름이 막힘 · early · 대가 없음이 아니다")
		_expect(errs, int(e_strikes[0]["result"]) == DT.StrikeResult.BLOCKED, "[이름] 이른 찌름 뒤 타격이 막히지 않았다")
	# 맞받음(시작 + 0.3): 스침 · 몸통 · 상대의 예비가 끊긴다.
	var live := _to_step_in_tell(opp)
	_meet_now(live)
	_tick_to(live, live.brain.state_end + 0.2)
	var l_attacks := live.record.of_type(DuelRecord.ATTACK)
	_expect(errs, not l_attacks.is_empty(), "[맞받] 판정이 없다")
	if not l_attacks.is_empty():
		var hit := l_attacks[0]
		_expect(errs, int(hit["result"]) == DT.AttackResult.GRAZE and int(hit["part"]) == DT.Part.TORSO and StringName(hit.get("meet", &"")) == &"hit", "[맞받] 결과 %d · 부위 %d · meet %s (기대 스침 · 몸통 · hit)" % [int(hit["result"]), int(hit["part"]), str(hit.get("meet", &""))])
		_expect(errs, live.record.of_type(DuelRecord.STRIKE).is_empty(), "[맞받] 끊긴 예비의 STRIKE가 있다")
	# 늦다(타격 - 0.1): 섣부른 공격이고 타격에 맞는다.
	var late := _to_step_in_tell(opp)
	_tick_to(late, late.brain.state_end - 0.1)
	late.set_aim(C, MID)
	late.press_attack()
	_tick_to(late, late.brain.state_end + 0.3)
	var starts := late.record.of_type(DuelRecord.ATTACK_START)
	var strikes := late.record.of_type(DuelRecord.STRIKE)
	_expect(errs, starts.size() == 1 and strikes.size() == 1, "[늦다] 공격 %d · 타격 %d (기대 1 · 1)" % [starts.size(), strikes.size()])
	if starts.size() == 1 and strikes.size() == 1:
		_expect(errs, bool(starts[0]["rash"]) and not starts[0].has("meet"), "[늦다] 시작이 섣부른 공격이 아니다")
		_expect(errs, int(strikes[0]["result"]) == DT.StrikeResult.GRAZE and int(strikes[0]["situation"]) == DT.Situation.IN_ATTACK, "[늦다] 타격 결과 %d · 상황 %d (기대 맞음 · 공격 중)" % [int(strikes[0]["result"]), int(strikes[0]["situation"])])
	return _ret(errs)


# ================================================================ T703

func t703_data() -> String:
	var errs: Array[String] = []
	var bartolo := load(BARTOLO_PATH) as OpponentData
	_expect(errs, bartolo.step_in_attack != null and bartolo.step_in_rest == 1 and bartolo.step_in_attack.meet_after > 0.0, "[칸] 바르톨로가 칸을 가지지 않았다")
	_expect(errs, not bartolo.attacks.has(bartolo.step_in_attack), "[칸] 들어서며 찌르기가 가방에 들었다")
	var nine := bartolo.at_tier(8)
	_expect(errs, nine != bartolo and nine.step_in_attack == bartolo.step_in_attack and nine.step_in_rest == 1, "[칸] 9단 사본이 칸을 물려받지 않았다")
	var drilled := bartolo.drill(bartolo.attacks[0] as AttackData)
	_expect(errs, drilled.step_in_attack == null and bartolo.step_in_attack != null, "[칸] drill() 사본의 칸이 비지 않았거나 원본이 바뀌었다")
	var second := load(SECOND_PATH) as OpponentData
	_expect(errs, second.step_in_attack == null, "[칸] 02가 칸을 가졌다")
	var core := _new(_base(SECOND_PATH))
	_enter(core)
	_back_off(core)
	_expect(errs, core.step_in_called and core.step_in_forecast() == &"", "[칸] 칸이 빈 상대의 예고 %s (기대 비어 있음)" % str(core.step_in_forecast()))
	_run_to_tell(core, 15.0)
	var approach := _dists(core, "opponent")
	var tells := _tells(core)
	_expect(errs, not approach.is_empty() and not tells.is_empty(), "[칸] 02의 다가섬 %d · 예비 %d" % [approach.size(), tells.size()])
	if not approach.is_empty() and not tells.is_empty():
		_expect(errs, float(tells[0]["t"]) >= float(approach[0]["t"]) + IDLE - EPS and not tells[0].has("step_in"), "[칸] 02가 다가선 뒤 대기를 거치지 않았다")
	_expect(errs, core.brain.step_in_rest_left == 0 and not core.brain.step_in_rest_due, "[칸] 02의 예비가 선 순간 쉼 %d · 표 %s (기대 0 · 거짓)" % [core.brain.step_in_rest_left, str(core.brain.step_in_rest_due)])
	_block_first_strike(core)
	_expect(errs, core.brain.step_in_rest_left == 0 and not core.brain.step_in_rest_due, "[칸] 02의 보통 장을 막은 뒤 쉼 %d · 표 %s (기대 0 · 거짓)" % [core.brain.step_in_rest_left, str(core.brain.step_in_rest_due)])
	return _ret(errs)
