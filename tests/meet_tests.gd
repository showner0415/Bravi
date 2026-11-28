extends RefCounted
## T179·T180: 맞받아 찌르기의 규칙과 지킴(계획 058b 결정 1012~1017 · 1023 · 1024). 데이터 opponent_09 없이 선다:
## 시험 상대는 바르톨로의 사본(빈틈의 확률 끔, 대기 1.0초)에 테스트 안에서 만든 돌진 Ⓐ(가운데 · [중단] · 예비 1.1 · meet_after 0.2 · 빈틈 0)다.
## States.put으로 놓은 코어에는 advance · tick을 부르지 않는다. 판은 처음부터 tick으로 몬다. 로드한 자원은 고치지 않는다(사본 · 새 자원만).

const Bot := preload("res://tests/duel_bots.gd")
const Fourth := preload("res://tests/fourth_opponent_tests.gd")
const Digest := preload("res://tests/event_digest.gd")
const DT := preload("res://scripts/duel/duel_types.gd")
const Summary := preload("res://scripts/duel/duel_summary.gd")

const BARTOLO_PATH := "res://data/opponents/opponent_01.tres"
const WEAPON_PATH := "res://data/weapons/rapier.tres"
## 사람 여덟(멧돼지 앞). 칸이 없어 한 줄도 다르게 돌아야 한다.
const HUMAN_PATHS: Array[String] = [
	"res://data/opponents/opponent_01.tres", "res://data/opponents/opponent_02.tres",
	"res://data/opponents/opponent_03.tres", "res://data/opponents/opponent_04.tres",
	"res://data/opponents/opponent_05.tres", "res://data/opponents/opponent_06.tres",
	"res://data/opponents/opponent_07.tres", "res://data/opponents/opponent_08.tres",
]
const DELTA := 1.0 / 60.0
const EPS := 1e-4
const TELL_TIME := 1.1
const MEET_AFTER := 0.2
## 마지막 타격 시각 뒤로 이만큼 더 몬다(다음 예비 동작은 1.0초 뒤에야 시작한다).
const TAIL := 0.2
const C := DT.Direction.CENTER
const L := DT.Direction.LEFT
const MID := DT.Height.MID
const HI := DT.Height.HIGH
const LO := DT.Height.LOW

var _f: Fourth = Fourth.new()
## meet_fn이 불린 수와 흔들림의 난수(Callable 메서드가 읽는다).
var _calls := 0
var _hand := RandomNumberGenerator.new()


func list(_tree: SceneTree) -> Array:
	return [
		{"id": "T179", "name": "맞받아 찌르기의 규칙: 창 앞은 이르다(막힘 · 대가 없음), 창 안은 닿고 돌진이 끊긴다, 창 뒤는 지금 규칙, 다른 칸 · 공격 · 멀리 · 걸음에는 없다, 훑기에 죽은 구간이 없다, 표지가 판정과 같다", "fn": t179_meet_rules},
		{"id": "T180", "name": "칸이 없으면 그대로 · 봇 · 요약: 사람 여덟의 판은 한 줄도 다르지 않고, 손이 없는 봇은 못 해내고 있는 봇은 해낸다", "fn": t180_unchanged_and_bots},
	]


# ================================================================ 도우미

func _charge(meet := MEET_AFTER, tell := TELL_TIME, recovery := 0.0) -> AttackData:
	var atk := AttackData.new()
	atk.attack_name = "돌진"
	atk.direction = C as DuelTypes.Direction
	atk.tell_time = tell
	atk.recovery_time = recovery
	atk.meet_after = meet
	atk.heights.append(MID)
	return atk


func _step_attack(direction: int, tell: float) -> AttackData:
	var atk := AttackData.new()
	atk.attack_name = "엄니"
	atk.direction = direction as DuelTypes.Direction
	atk.tell_time = tell
	atk.heights.append(MID)
	return atk


## 돌진 뒤 왼쪽 중단으로 이어지는 길 Ⓑ.
func _chain_route() -> AttackData:
	var root := _charge()
	var chain: Array[Resource] = [_step_attack(L, 0.65)]
	root.chain = chain
	return root


## 칸 없는 가운데 찌르기(Ⓐ와 칸 · 예비가 같다).
func _plain_thrust() -> AttackData:
	return _charge(0.0)


func _big_attack() -> AttackData:
	var atk := AttackData.new()
	atk.attack_name = "큰 공격"
	atk.direction = C as DuelTypes.Direction
	atk.tell_time = TELL_TIME
	atk.recovery_time = 1.6
	atk.is_big = true
	atk.needs_raised_guard = true
	return atk


func _make_posture_one(opp: OpponentData) -> void:
	opp.posture_max = 1
	opp.stagger_recover_posture = 1


func _make_posture_big(opp: OpponentData) -> void:
	opp.posture_max = 40
	opp.stagger_recover_posture = 4


func _make_flat(opp: OpponentData) -> void:
	opp.use_heights = false


## 세 번 막히면 큰 공격으로 가는 버릇을 단 사본(바르톨로의 버릇과 같은 꼴). reset이면 닿을 때 연속 막힘이 0으로 돌아간다.
func _opp_with_habit(reset: bool) -> OpponentData:
	var habit := HabitData.new()
	habit.count = 3
	habit.reset_on_touched = reset
	habit.response = _big_attack()
	var opp := _opp(_charge())
	var habits: Array[HabitData] = [habit]
	opp.habits = habits
	return opp


## meet_fn들: 부른 수를 세며 0.0을 돌려주는 것, 창의 시작에 누르는 것, 창의 시작 ± 0.25초에 누르는 것.
func _count_meet(_ev: Dictionary) -> Variant:
	_calls += 1
	return 0.0


func _start_meet(ev: Dictionary) -> Variant:
	return float(ev["t"]) + MEET_AFTER


func _shaky_meet(ev: Dictionary) -> Variant:
	return float(ev["t"]) + MEET_AFTER + _hand.randf_range(-0.25, 0.25)


func _met_five(core: DuelCore) -> bool:
	var count := 0
	for ev in core.record.of_type(DuelRecord.ATTACK):
		if _meet_key(ev) == &"hit":
			count += 1
	return count >= 5


func _opp(route: AttackData, mutate := Callable()) -> OpponentData:
	var opp := _f._drill_opp(load(BARTOLO_PATH) as OpponentData, route)
	opp.opening_miss_limit = 0
	if mutate.is_valid():
		mutate.call(opp)
	return opp


## 판을 차린다. steps번 들어가 교전(1) 또는 밀착(2)에서 시작한다(엉킴은 끈다).
func _new(opp: OpponentData, steps := 1) -> DuelCore:
	var rng := RandomNumberGenerator.new()
	rng.seed = 1
	var weapon := (load(WEAPON_PATH) as WeaponData).duplicate() as WeaponData
	weapon.close_bind_time = 0.0
	var core := DuelCore.new()
	var none: Array[CommissionCondition] = []
	core.setup(_f._rules(), weapon, opp, rng, none, false)
	for i in steps:
		core.step(1)
		while core.player_state != DT.PlayerState.READY and not core.ended:
			core.tick(DELTA)
	return core


## 첫 예비 동작이 시작된 틱의 끝까지 몬다.
func _to_tell(core: DuelCore) -> bool:
	while not core.ended and core.time < 10.0 and core.brain.state != DT.OpponentState.TELL:
		core.tick(DELTA)
	return core.brain.state == DT.OpponentState.TELL


func _tick_to(core: DuelCore, at: float) -> void:
	while not core.ended and core.time < at:
		core.tick(DELTA)


func _press(core: DuelCore, cell: Vector2i) -> void:
	core.set_aim(cell.x, cell.y)
	core.press_attack()


## 판 하나: 첫 예비 동작이 시작되고 offsets(예비 시작 기준 초)마다 cell을 찌른다. guard면 가운데 중단을 쥐고 기다린다.
## 마지막 타격 시각 + TAIL까지 몬다.
func _probe(opp: OpponentData, offsets: Array, cell := Vector2i(C, MID), guard := false, steps := 1) -> Dictionary:
	var core := _new(opp, steps)
	_to_tell(core)
	var start := core.brain.state_start
	var strike := core.brain.state_end
	var meet_cell := core.meet_cell()
	if guard:
		core.set_aim(C, MID)
		core.set_guard(true)
	for offset: float in offsets:
		_tick_to(core, start + offset)
		_press(core, cell)
	_tick_to(core, strike + TAIL)
	return {"core": core, "start": start, "strike": strike, "cell": meet_cell}


func _of(core: DuelCore, type: StringName) -> Array[Dictionary]:
	return core.record.of_type(type)


func _expect(errs: Array[String], cond: bool, message: String) -> void:
	if not cond:
		errs.append(message)


func _meet_key(ev: Dictionary) -> StringName:
	return ev.get("meet", &"")


## 코어가 지금 그 칸을 누르면 무엇이 되는지를 표지(MeetMarks)가 말하는 대로 읽는다: &"none" · &"early" · &"live".
func _marks_kind(core: DuelCore) -> StringName:
	var marks := MeetMarks.meet_marks_of(core)
	if marks.is_empty():
		return &"none"
	return &"live" if bool(marks["live"]) else &"early"


## 봇을 붙여 cond가 참이 될 때까지(또는 limit초까지) 몬다.
func _drive(core: DuelCore, bot: Bot, cond: Callable, limit: float) -> bool:
	while not core.ended and core.time < limit:
		core.tick(DELTA)
		bot.update()
		if cond.call(core):
			return true
	return false


# ================================================================ T179

func t179_meet_rules() -> String:
	var errs: Array[String] = []
	_t179_inside(errs)
	_t179_early(errs)
	_t179_late(errs)
	_t179_other_cells(errs)
	_t179_other_attacks(errs)
	_t179_far(errs)
	_t179_stagger(errs)
	_t179_chain(errs)
	_t179_habit(errs)
	_t179_flat(errs)
	_t179_sweep(errs, false)
	_t179_sweep(errs, true)
	_t179_marks(errs)
	_t179_mixed(errs)
	return "OK" if errs.is_empty() else ", ".join(errs)


## (가) 창 안(시작 + 0.3): 닿고 돌진이 끊긴다. 곧바로 한 번 더 누르면 섣부른 공격이다.
func _t179_inside(errs: Array[String]) -> void:
	var run := _probe(_opp(_charge()), [0.3, 0.85])
	var core: DuelCore = run["core"]
	var starts := _of(core, DuelRecord.ATTACK_START)
	var attacks := _of(core, DuelRecord.ATTACK)
	_expect(errs, starts.size() == 2 and attacks.size() == 2, "[가] 공격 %d번 · 판정 %d번 (기대 2 · 2)" % [starts.size(), attacks.size()])
	if starts.size() < 2 or attacks.size() < 2:
		return
	_expect(errs, not bool(starts[0]["rash"]) and _meet_key(starts[0]) == &"live", "[가] 시작이 rash %s · meet %s (기대 거짓 · live)" % [str(starts[0]["rash"]), str(_meet_key(starts[0]))])
	var hit := attacks[0]
	_expect(errs, int(hit["result"]) == DT.AttackResult.GRAZE and int(hit["part"]) == DT.Part.TORSO and int(hit["cells"]) == 1, "[가] 판정 결과 %d · 부위 %d · 칸 %d (기대 스침 · 몸통 · 1)" % [int(hit["result"]), int(hit["part"]), int(hit["cells"])])
	_expect(errs, _meet_key(hit) == &"hit" and int(hit["posture_gain"]) == 0, "[가] 판정의 meet %s · 되찾음 %d (기대 hit · 0)" % [str(_meet_key(hit)), int(hit["posture_gain"])])
	_expect(errs, _of(core, DuelRecord.STRIKE).is_empty(), "[가] 끊긴 예비 동작의 STRIKE가 있다 %d" % _of(core, DuelRecord.STRIKE).size())
	_expect(errs, _of(core, DuelRecord.PATTERN_STEP).is_empty(), "[가] 끊긴 예비 동작에 PATTERN_STEP이 있다")
	_expect(errs, core.player_posture == _f._rules().player_posture_max, "[가] 내 자세가 깎였다 %d" % core.player_posture)
	var after := attacks[1]
	_expect(errs, bool(starts[1]["rash"]) and _meet_key(starts[1]) == &"", "[가] 덧공격이 섣부른 공격이 아니다 (rash %s · meet %s)" % [str(starts[1]["rash"]), str(_meet_key(starts[1]))])
	_expect(errs, int(after["result"]) == DT.AttackResult.BLOCKED and int(after["posture_gain"]) == 1, "[가] 덧공격 결과 %d · 되찾음 %d (기대 막힘 · 1)" % [int(after["result"]), int(after["posture_gain"])])


## (나) 이르다(시작 + 0.05, 막기를 쥔 채): 막힘 · 대가 없음 · 타격은 막힌다. 같은 예비에서 회수 뒤 다시 누르면 맞받는다.
func _t179_early(errs: Array[String]) -> void:
	var opp := _opp(_charge())
	var alone := _probe(opp, [0.05], Vector2i(C, MID), true)
	var core: DuelCore = alone["core"]
	var starts := _of(core, DuelRecord.ATTACK_START)
	var attacks := _of(core, DuelRecord.ATTACK)
	var strikes := _of(core, DuelRecord.STRIKE)
	_expect(errs, starts.size() == 1 and attacks.size() == 1 and strikes.size() == 1, "[나] 공격 %d · 판정 %d · 타격 %d (기대 1 · 1 · 1)" % [starts.size(), attacks.size(), strikes.size()])
	if starts.is_empty() or attacks.is_empty() or strikes.is_empty():
		return
	_expect(errs, not bool(starts[0]["rash"]) and _meet_key(starts[0]) == &"early", "[나] 시작이 rash %s · meet %s (기대 거짓 · early)" % [str(starts[0]["rash"]), str(_meet_key(starts[0]))])
	var ev := attacks[0]
	_expect(errs, int(ev["result"]) == DT.AttackResult.BLOCKED and _meet_key(ev) == &"early", "[나] 판정 결과 %d · meet %s (기대 막힘 · early)" % [int(ev["result"]), str(_meet_key(ev))])
	_expect(errs, int(ev["posture_gain"]) == 0 and int(ev["opponent_posture"]) == opp.posture_max, "[나] 상대 자세가 움직였다 (되찾음 %d · 자세 %d)" % [int(ev["posture_gain"]), int(ev["opponent_posture"])])
	_expect(errs, int(ev["opponent_state"]) == DT.OpponentState.TELL, "[나] 이른 찌름 뒤 상대가 예비 중이 아니다 (%d)" % int(ev["opponent_state"]))
	_expect(errs, int(strikes[0]["result"]) == DT.StrikeResult.BLOCKED and core.player_posture == _f._rules().player_posture_max, "[나] 타격이 막히지 않았다 (결과 %d)" % int(strikes[0]["result"]))
	var twice := _probe(opp, [0.05, 0.6], Vector2i(C, MID), true)
	var again: DuelCore = twice["core"]
	var again_starts := _of(again, DuelRecord.ATTACK_START)
	var again_attacks := _of(again, DuelRecord.ATTACK)
	_expect(errs, again_starts.size() == 2 and again_attacks.size() == 2, "[나] 두 번 찌르기가 %d · %d번" % [again_starts.size(), again_attacks.size()])
	if again_starts.size() == 2 and again_attacks.size() == 2:
		_expect(errs, _meet_key(again_starts[1]) == &"live" and _meet_key(again_attacks[1]) == &"hit", "[나] 회수 뒤 다시 누른 찌름이 맞받지 않았다 (meet %s · %s)" % [str(_meet_key(again_starts[1])), str(_meet_key(again_attacks[1]))])
		_expect(errs, _of(again, DuelRecord.STRIKE).is_empty(), "[나] 맞받은 예비 동작의 STRIKE가 있다")


## (다) 늦다(타격 − 0.1): 맞받음이 아니다 — 섣부른 공격이고 타격에 맞는다(공격 중).
func _t179_late(errs: Array[String]) -> void:
	var run := _probe(_opp(_charge()), [TELL_TIME - 0.1])
	var core: DuelCore = run["core"]
	var starts := _of(core, DuelRecord.ATTACK_START)
	var strikes := _of(core, DuelRecord.STRIKE)
	_expect(errs, starts.size() == 1 and strikes.size() == 1, "[다] 공격 %d · 타격 %d (기대 1 · 1)" % [starts.size(), strikes.size()])
	if starts.is_empty() or strikes.is_empty():
		return
	_expect(errs, bool(starts[0]["rash"]) and not starts[0].has("meet"), "[다] 시작이 rash %s · meet %s (기대 참 · 없음)" % [str(starts[0]["rash"]), str(_meet_key(starts[0]))])
	_expect(errs, int(strikes[0]["result"]) == DT.StrikeResult.GRAZE and int(strikes[0]["situation"]) == DT.Situation.IN_ATTACK, "[다] 타격 결과 %d · 상황 %d (기대 맞음 · 공격 중)" % [int(strikes[0]["result"]), int(strikes[0]["situation"])])
	for ev in _of(core, DuelRecord.ATTACK):
		_expect(errs, not ev.has("meet"), "[다] 늦은 판정에 meet 열쇠가 있다")


## (라) 다른 칸(창 안의 시각에 왼쪽 중단 · 가운데 상단 · 가운데 하단): 섣부른 공격, meet 없음.
func _t179_other_cells(errs: Array[String]) -> void:
	for cell: Vector2i in [Vector2i(L, MID), Vector2i(C, HI), Vector2i(C, LO)]:
		var run := _probe(_opp(_charge()), [0.3], cell)
		var core: DuelCore = run["core"]
		var starts := _of(core, DuelRecord.ATTACK_START)
		if starts.is_empty():
			errs.append("[라] 칸 %s: 공격이 시작되지 않았다" % str(cell))
			continue
		_expect(errs, bool(starts[0]["rash"]) and not starts[0].has("meet"), "[라] 칸 %s: rash %s · meet %s (기대 참 · 없음)" % [str(cell), str(starts[0]["rash"]), str(_meet_key(starts[0]))])
		for ev in _of(core, DuelRecord.ATTACK):
			_expect(errs, not ev.has("meet"), "[라] 칸 %s: 판정에 meet 열쇠가 있다" % str(cell))
		_expect(errs, _of(core, DuelRecord.STRIKE).size() == 1, "[라] 칸 %s: 돌진이 끊겼다(타격 %d)" % [str(cell), _of(core, DuelRecord.STRIKE).size()])


## (사) 같은 판의 다른 공격(칸 없는 가운데 찌르기 · 큰 공격)의 예비에 가운데 중단: 섣부른 공격.
func _t179_other_attacks(errs: Array[String]) -> void:
	for route: AttackData in [_plain_thrust(), _big_attack()]:
		var run := _probe(_opp(route), [0.3])
		var core: DuelCore = run["core"]
		var starts := _of(core, DuelRecord.ATTACK_START)
		if starts.is_empty():
			errs.append("[사] %s: 공격이 시작되지 않았다" % route.attack_name)
			continue
		_expect(errs, bool(starts[0]["rash"]) and not starts[0].has("meet"), "[사] %s: rash %s · meet %s (기대 참 · 없음)" % [route.attack_name, str(starts[0]["rash"]), str(_meet_key(starts[0]))])
		_expect(errs, core.attack_meet == DuelCore.MEET_NONE, "[사] %s: attack_meet %d" % [route.attack_name, core.attack_meet])


## (아) 예비 중에 물러나 멀리에서 누름: 헛침이고 meet 없음, 멀리라 섣부른 공격도 아니다.
func _t179_far(errs: Array[String]) -> void:
	var core := _new(_opp(_charge()))
	_to_tell(core)
	var start := core.brain.state_start
	core.step(-1)
	_tick_to(core, start + 0.5)
	_expect(errs, core.distance == DT.Distance.FAR and core.meet_window() == DuelCore.MEET_NONE, "[아] 물러난 뒤 간격 %d · 창 %d (기대 멀리 · 없음)" % [core.distance, core.meet_window()])
	_press(core, Vector2i(C, MID))
	_tick_to(core, core.brain.state_end + TAIL)
	var starts := _of(core, DuelRecord.ATTACK_START)
	var attacks := _of(core, DuelRecord.ATTACK)
	_expect(errs, starts.size() == 1 and attacks.size() == 1, "[아] 공격 %d · 판정 %d" % [starts.size(), attacks.size()])
	if starts.is_empty() or attacks.is_empty():
		return
	_expect(errs, not starts[0].has("meet") and int(attacks[0]["result"]) == DT.AttackResult.WHIFF and not attacks[0].has("meet"), "[아] 멀리의 찌름이 헛침이 아니다 (결과 %d · meet %s)" % [int(attacks[0]["result"]), str(_meet_key(attacks[0]))])


## (바) 자세 1의 사본: 맞받음 → 무너짐 → 다음 찌름이 유효타.
func _t179_stagger(errs: Array[String]) -> void:
	var run := _probe(_opp(_charge(), _make_posture_one), [0.3, 0.85])
	var core: DuelCore = run["core"]
	var attacks := _of(core, DuelRecord.ATTACK)
	_expect(errs, _of(core, DuelRecord.STAGGER_START).size() == 1, "[바] 무너짐 %d번 (기대 1)" % _of(core, DuelRecord.STAGGER_START).size())
	_expect(errs, attacks.size() == 2 and _meet_key(attacks[0]) == &"hit", "[바] 판정 %d번 · 첫 meet %s" % [attacks.size(), str(_meet_key(attacks[0])) if not attacks.is_empty() else "-"])
	if attacks.size() == 2:
		_expect(errs, int(attacks[1]["result"]) == DT.AttackResult.HIT and core.ended, "[바] 다음 찌름 결과 %d · 끝남 %s (기대 유효타 · 참)" % [int(attacks[1]["result"]), str(core.ended)])


## (자) 이어지는 길 Ⓑ: 맞받으면 PATTERN_STEP · STRIKE가 없다. 걸음의 예비에 가운데 중단은 섣부른 공격이다. 다 막으면 빈틈 0.
func _t179_chain(errs: Array[String]) -> void:
	var cut := _probe(_opp(_chain_route()), [0.3])
	var core: DuelCore = cut["core"]
	_expect(errs, _of(core, DuelRecord.STRIKE).is_empty() and _of(core, DuelRecord.PATTERN_STEP).is_empty(), "[자] 맞받은 길에 STRIKE %d · PATTERN_STEP %d (기대 0 · 0)" % [_of(core, DuelRecord.STRIKE).size(), _of(core, DuelRecord.PATTERN_STEP).size()])
	_expect(errs, _meet_key(_of(core, DuelRecord.ATTACK)[0]) == &"hit" if not _of(core, DuelRecord.ATTACK).is_empty() else false, "[자] 맞받지 못했다")
	# 걸음의 예비 동작: 첫 타격을 막은 뒤 가운데 중단을 찌른다.
	var step_core := _new(_opp(_chain_route()))
	var step_bot := Bot.new(step_core, {})
	var stepped := _drive(step_core, step_bot, func(c: DuelCore) -> bool: return not c.record.of_type(DuelRecord.PATTERN_STEP).is_empty(), 10.0)
	_expect(errs, stepped, "[자] 걸음의 예비 동작이 오지 않았다")
	if stepped:
		var step_start := step_core.brain.state_start
		_expect(errs, step_core.meet_cell() == Vector2i(-1, -1) and step_core.meet_window() == DuelCore.MEET_NONE, "[자] 걸음의 예비에 맞받음의 칸이 있다")
		_tick_to(step_core, step_start + 0.2)
		_press(step_core, Vector2i(C, MID))
		var starts := _of(step_core, DuelRecord.ATTACK_START)
		_expect(errs, not starts.is_empty() and bool(starts.back()["rash"]) and not starts.back().has("meet"), "[자] 걸음의 예비에 누른 찌름이 섣부른 공격이 아니다")
	# 다 막으면 빈틈 0.
	var blocked := _new(_opp(_chain_route()))
	var blocker := Bot.new(blocked, {})
	_drive(blocked, blocker, func(c: DuelCore) -> bool: return c.record.of_type(DuelRecord.STRIKE).size() >= 2, 10.0)
	var strikes := _of(blocked, DuelRecord.STRIKE)
	_expect(errs, strikes.size() == 2, "[자] 다 막은 타격 %d번 (기대 2)" % strikes.size())
	for ev in strikes:
		_expect(errs, int(ev["result"]) == DT.StrikeResult.BLOCKED and is_zero_approx(float(ev["recovery"])), "[자] 막은 타격 결과 %d · 빈틈 %.2f (기대 막힘 · 0)" % [int(ev["result"]), float(ev["recovery"])])


## (차) 버릇이 있는 사본: 두 번 막힌 뒤 맞받으면 연속 막힘이 0이다(reset_on_touched). 끄면 그대로 2다.
func _t179_habit(errs: Array[String]) -> void:
	for reset in [true, false]:
		var core := _new(_opp_with_habit(reset))
		var bot := Bot.new(core, {})
		_drive(core, bot, func(c: DuelCore) -> bool: return c.record.of_type(DuelRecord.STRIKE).size() >= 2, 10.0)
		_expect(errs, core.brain.blocked_streak == 2, "[차] 두 번 막은 뒤 연속 막힘 %d (기대 2)" % core.brain.blocked_streak)
		_to_tell(core)
		_tick_to(core, core.brain.state_start + 0.3)
		_press(core, Vector2i(C, MID))
		_tick_to(core, core.time + 0.3)
		var attacks := _of(core, DuelRecord.ATTACK)
		_expect(errs, not attacks.is_empty() and _meet_key(attacks.back()) == &"hit", "[차] 세 번째 돌진을 맞받지 못했다 (reset %s)" % str(reset))
		var want := 0 if reset else 2
		_expect(errs, core.brain.blocked_streak == want, "[차] 맞받은 뒤 연속 막힘 %d (reset %s, 기대 %d)" % [core.brain.blocked_streak, str(reset), want])


## (타) 높이를 끈 사본: 가운데 중단이 칸이다.
func _t179_flat(errs: Array[String]) -> void:
	var run := _probe(_opp(_charge(), _make_flat), [0.3])
	var core: DuelCore = run["core"]
	_expect(errs, run["cell"] == Vector2i(C, MID), "[타] 높이를 끈 사본의 칸 %s (기대 가운데 중단)" % str(run["cell"]))
	var attacks := _of(core, DuelRecord.ATTACK)
	_expect(errs, not attacks.is_empty() and _meet_key(attacks[0]) == &"hit", "[타] 높이를 끈 사본에서 맞받지 못했다")


## (마) 훑기: 누르는 때를 예비 시작부터 타격까지 한 틱씩 옮긴 판들. 이르다 → 창 안 → 늦다로 이어지고 경계가 식의 값 ± 한 틱이며
## 창 안이 0.5초 이상이고, 이른 찌름 뒤 맞음 0(죽은 구간 0), 그 틱의 표지 = 그 틱에 누른 판정이다.
func _t179_sweep(errs: Array[String], close: bool) -> void:
	var label := "밀착" if close else "교전"
	var weapon := load(WEAPON_PATH) as WeaponData
	var distance := DT.Distance.CLOSE if close else DT.Distance.ENGAGE
	var w := weapon.windup_for(C, MID, distance)
	var kinds: Array[StringName] = []
	var times: Array[float] = []
	var live_count := 0
	var tell_length := 0.0
	var k := 0
	while k < 200:
		var core := _new(_opp(_charge()), 2 if close else 1)
		_to_tell(core)
		var start := core.brain.state_start
		var strike := core.brain.state_end
		tell_length = strike - start
		core.set_aim(C, MID)
		core.set_guard(true)
		_tick_to(core, start + k * DELTA)
		if core.time >= strike:
			break
		var marks := _marks_kind(core)
		var at := core.time - start
		core.press_attack()
		_tick_to(core, strike + TAIL)
		var starts := _of(core, DuelRecord.ATTACK_START)
		var strikes := _of(core, DuelRecord.STRIKE)
		var kind: StringName = &"late"
		if not starts.is_empty() and _meet_key(starts[0]) == &"early":
			kind = &"early"
		elif not starts.is_empty() and _meet_key(starts[0]) == &"live":
			kind = &"live"
		var shown: StringName = &"late" if marks == &"none" else marks
		_expect(errs, shown == kind, "[마·%s] %.3f초: 표지 %s · 누른 판정 %s" % [label, at, str(marks), str(kind)])
		match kind:
			&"early":
				_expect(errs, strikes.size() == 1 and int(strikes[0]["result"]) == DT.StrikeResult.BLOCKED, "[마·%s] %.3f초 이른 찌름 뒤 타격이 막히지 않았다(죽은 구간)" % [label, at])
			&"live":
				live_count += 1
				_expect(errs, strikes.is_empty(), "[마·%s] %.3f초 맞받았는데 타격이 왔다" % [label, at])
			_:
				_expect(errs, strikes.size() == 1 and int(strikes[0]["result"]) == DT.StrikeResult.GRAZE and int(strikes[0]["situation"]) == DT.Situation.IN_ATTACK, "[마·%s] %.3f초 늦은 찌름의 타격이 공격 중에 맞지 않았다" % [label, at])
		kinds.append(kind)
		times.append(at)
		k += 1
	_expect(errs, kinds.size() > 10, "[마·%s] 훑은 판이 %d개뿐이다" % [label, kinds.size()])
	if kinds.size() <= 10:
		return
	# 이르다 → 창 안 → 늦다의 차례. 세 구간이 모두 있다.
	var rank := {&"early": 0, &"live": 1, &"late": 2}
	var first_live := -1.0
	var first_late := -1.0
	for i in kinds.size():
		if i > 0 and int(rank[kinds[i]]) < int(rank[kinds[i - 1]]):
			errs.append("[마·%s] %.3f초에서 구간의 차례가 거꾸로다 (%s 뒤 %s)" % [label, times[i], str(kinds[i - 1]), str(kinds[i])])
			break
		if kinds[i] == &"live" and first_live < 0.0:
			first_live = times[i]
		if kinds[i] == &"late" and first_late < 0.0:
			first_late = times[i]
	_expect(errs, first_live >= 0.0 and first_late >= 0.0 and kinds[0] == &"early", "[마·%s] 세 구간이 다 있지 않다 (창 안 %.3f · 늦음 %.3f)" % [label, first_live, first_late])
	_expect(errs, first_live >= MEET_AFTER - EPS and first_live <= MEET_AFTER + DELTA + EPS, "[마·%s] 창이 열리는 때 %.3f초 (식 %.2f ± 한 틱)" % [label, first_live, MEET_AFTER])
	var closes := tell_length - w
	_expect(errs, first_late >= closes - EPS and first_late <= closes + DELTA + EPS, "[마·%s] 창이 닫히는 때 %.3f초 (식 %.3f ± 한 틱)" % [label, first_late, closes])
	_expect(errs, live_count * DELTA >= 0.5 - EPS, "[마·%s] 창 안이 %.2f초 (0.5 이상)" % [label, live_count * DELTA])
	print("  INFO 맞받음의 창 %s: 예비 %.2f초 · 열림 %.2f · 닫힘 %.2f · 창 안 %.2f초" % [label, tell_length, first_live, first_late, live_count * DELTA])


## (카) 표지: 판을 몰며 매 틱 meet_marks_of를 읽는다 — 창 앞은 점선, 시작 + 0.2부터 실선, 창이 닫힌 뒤와 대기 · 회수에서는 빈 사전.
func _t179_marks(errs: Array[String]) -> void:
	var core := _new(_opp(_charge()))
	var bot := Bot.new(core, {})
	var weapon := load(WEAPON_PATH) as WeaponData
	var w := weapon.windup_for(C, MID, DT.Distance.ENGAGE)
	var in_window := 0
	var broken := 0
	var mismatched := 0
	while not core.ended and core.time < 6.0:
		core.tick(DELTA)
		bot.update()
		var marks := MeetMarks.meet_marks_of(core)
		var brain := core.brain
		if brain.state == DT.OpponentState.TELL and brain.step_index == 0 and core.distance != DT.Distance.FAR and core.time + w < brain.state_end:
			in_window += 1
			if marks.is_empty() or marks["cell"] != Vector2i(C, MID):
				broken += 1
			elif bool(marks["live"]) != (core.time >= brain.state_start + MEET_AFTER):
				mismatched += 1
		elif not marks.is_empty():
			broken += 1
	_expect(errs, in_window > 60, "[카] 창 안의 틱이 %d개뿐이다" % in_window)
	_expect(errs, broken == 0, "[카] 표지가 끊기거나 창 밖에 선 틱 %d개" % broken)
	_expect(errs, mismatched == 0, "[카] 점선 · 실선이 시작 + %.1f초와 어긋난 틱 %d개" % [MEET_AFTER, mismatched])


## (파) 섞인 경우의 기록(검토 줄 ①): 밀착에서 시작한 예비 동작 중에 교전으로 물러선 판. 창의 길이를 INFO로 내고 이른 찌름 뒤 맞음이 0인 것만 단언한다.
func _t179_mixed(errs: Array[String]) -> void:
	var weapon := load(WEAPON_PATH) as WeaponData
	var base_opp := _opp(_charge())
	var close_tell := TELL_TIME * base_opp.close_tell_multiplier
	var formula := close_tell - weapon.windup_for(C, MID, DT.Distance.ENGAGE) - MEET_AFTER
	var live_count := 0
	var early_count := 0
	var early_hit := 0
	var k := 0
	while k < 200:
		var core := _new(_opp(_charge()), 2)
		_to_tell(core)
		var start := core.brain.state_start
		var strike := core.brain.state_end
		core.set_aim(C, MID)
		core.step(-1)
		core.set_guard(true)
		_tick_to(core, start + k * DELTA)
		if core.time >= strike:
			break
		if core.player_state != DT.PlayerState.READY and core.player_state != DT.PlayerState.GUARD:
			k += 1
			continue
		var marks := _marks_kind(core)
		core.press_attack()
		_tick_to(core, strike + TAIL)
		var starts := _of(core, DuelRecord.ATTACK_START)
		var strikes := _of(core, DuelRecord.STRIKE)
		var kind: StringName = &""
		if not starts.is_empty():
			kind = _meet_key(starts[0])
		_expect(errs, (kind == &"" and marks == &"none") or kind == marks, "[파] %.3f초: 표지 %s · 누른 판정 %s" % [k * DELTA, str(marks), str(kind)])
		if kind == &"live":
			live_count += 1
			_expect(errs, strikes.is_empty(), "[파] %.3f초 맞받았는데 타격이 왔다" % (k * DELTA))
		elif kind == &"early":
			early_count += 1
			if not strikes.is_empty() and int(strikes[0]["result"]) != DT.StrikeResult.BLOCKED:
				early_hit += 1
		k += 1
	_expect(errs, early_hit == 0, "[파] 섞인 경우에 이른 찌름 뒤 맞음 %d번 (기대 0)" % early_hit)
	print("  INFO 맞받음의 섞인 창: 식 %.2f초 · 걸음이 끝난 뒤 눌러 닿은 창 안 %.2f초 · 이른 찌름 %d번" % [formula, live_count * DELTA, early_count])


# ================================================================ T180

func t180_unchanged_and_bots() -> String:
	var errs: Array[String] = []
	var weapon := load(WEAPON_PATH) as WeaponData
	var bartolo := load(BARTOLO_PATH) as OpponentData
	var before := _fingerprint(bartolo, weapon)
	_t180_zero(errs)
	_t180_humans(errs)
	var summaries := _t180_bartolo(errs)
	_t180_contrast(errs)
	_t180_jitter(errs, summaries)
	_t180_summary(errs, summaries)
	# ⑦ 로드한 자원이 그대로다.
	_expect(errs, _fingerprint(bartolo, weapon) == before, "[⑦] 로드한 자원이 달라졌다")
	return "OK" if errs.is_empty() else ", ".join(errs)


## 로드한 자원의 값 몇 개와 모든 공격의 meet_after를 글로 접는다.
func _fingerprint(opp: OpponentData, weapon: WeaponData) -> String:
	var parts: PackedStringArray = [str(opp.opening_chance), str(opp.idle_time_min), str(opp.idle_time_max), str(opp.posture_max),
		str(opp.attack_bag_sets), str(opp.use_heights), str(opp.habits.size()), str(weapon.close_bind_time), str(weapon.recover_time)]
	for atk in opp.attacks:
		parts.append("%s:%.3f:%d:%d" % [atk.attack_name, atk.meet_after, atk.variants.size(), atk.chain.size()])
	return "|".join(parts)


## ① 칸이 0인 사본: (가)의 누름이 섣부른 공격이고 meet 열쇠가 한 번도 없다. meet_fn을 줘도 부르지 않는다.
func _t180_zero(errs: Array[String]) -> void:
	var run := _probe(_opp(_charge(0.0)), [0.3])
	var core: DuelCore = run["core"]
	var starts := _of(core, DuelRecord.ATTACK_START)
	_expect(errs, starts.size() == 1 and bool(starts[0]["rash"]), "[①] 칸이 0인 사본의 찌름이 섣부른 공격이 아니다")
	var keys := 0
	for ev in core.record.events:
		if ev.has("meet"):
			keys += 1
	_expect(errs, keys == 0, "[①] 칸이 0인 사본에 meet 열쇠 %d개" % keys)
	_expect(errs, run["cell"] == Vector2i(-1, -1), "[①] 칸이 0인 사본의 meet_cell %s" % str(run["cell"]))
	_calls = 0
	var bot_core := _new(_opp(_charge(0.0)))
	var cfg := Bot.first_blood_cfg()
	cfg["meet_fn"] = _count_meet
	var bot := Bot.new(bot_core, cfg)
	_drive(bot_core, bot, func(_c: DuelCore) -> bool: return false, 10.0)
	_expect(errs, _calls == 0, "[①] 칸이 0인 사본에서 meet_fn이 %d번 불렸다" % _calls)


## ② 사람 여덟 × 단 {1, 마지막}: 모든 길 · 걸음의 meet_after가 0이고 봇 판 20초 동안 표지가 빈 사전이며 attack_meet이 0이다.
func _t180_humans(errs: Array[String]) -> void:
	for path in HUMAN_PATHS:
		var original := load(path) as OpponentData
		var lists: Array = [original.attacks]
		for tier in original.tiers:
			lists.append(tier.attacks)
		for habit in original.habits:
			lists.append([habit.response])
		for attacks: Array in lists:
			for atk: AttackData in attacks:
				var routes: Array[AttackData] = [atk]
				for variant: AttackData in atk.variants:
					routes.append(variant)
				for route: AttackData in routes:
					_expect(errs, route.meet_after == 0.0, "[②] %s %s의 meet_after %.2f" % [original.display_name, route.attack_name, route.meet_after])
					for step: AttackData in route.chain:
						_expect(errs, step.meet_after == 0.0, "[②] %s %s의 걸음 meet_after %.2f" % [original.display_name, step.attack_name, step.meet_after])
		for tier_number in [1, original.tier_count()]:
			var opp := original.at_tier(tier_number - 1)
			var rng := RandomNumberGenerator.new()
			rng.seed = 5
			var core := DuelCore.new()
			var none: Array[CommissionCondition] = []
			core.setup(_f._rules(), load(WEAPON_PATH) as WeaponData, opp, rng, none, false)
			var cfg := Bot.first_blood_cfg()
			cfg["want_distance"] = DT.Distance.ENGAGE
			cfg["attack_before_strike"] = {"index": 1, "lead": 0.4, "aim": [C, MID]}
			var bot := Bot.new(core, cfg)
			var shown := 0
			var armed := 0
			while not core.ended and core.time < 20.0:
				core.tick(DELTA)
				bot.update()
				if not MeetMarks.meet_marks_of(core).is_empty():
					shown += 1
				if core.attack_meet != DuelCore.MEET_NONE:
					armed += 1
			_expect(errs, shown == 0 and armed == 0, "[②] %s %d단 20초: 표지 틱 %d · attack_meet 틱 %d (기대 0 · 0)" % [original.display_name, tier_number, shown, armed])
			_expect(errs, core.record.of_type(DuelRecord.ATTACK_START).size() >= 1, "[②] %s %d단: 봇이 한 번도 찌르지 않았다(시험이 비었다)" % [original.display_name, tier_number])


## 바르톨로로 60초 도는 판. extra를 봇의 설정에 더한다.
func _bartolo_run(extra: Dictionary, seed_value := 3) -> DuelCore:
	var rng := RandomNumberGenerator.new()
	rng.seed = seed_value
	var core := DuelCore.new()
	var none: Array[CommissionCondition] = []
	core.setup(_f._rules(), load(WEAPON_PATH) as WeaponData, load(BARTOLO_PATH) as OpponentData, rng, none, false)
	var cfg := Bot.first_blood_cfg()
	cfg["want_distance"] = DT.Distance.ENGAGE
	for key in extra:
		cfg[key] = extra[key]
	var bot := Bot.new(core, cfg)
	while not core.ended and core.time < 60.0:
		core.tick(DELTA)
		bot.update()
	return core


func _lines(core: DuelCore) -> String:
	var parts: PackedStringArray = []
	for ev in core.record.events:
		parts.append(Digest.event_text(ev))
	return "\n".join(parts)


## ③ meet_fn · meet_follow를 준 봇과 안 준 봇을 바르톨로 사본에 60초: 이벤트 줄이 같고 meet_fn이 불린 수가 0이다. 두 판의 요약을 돌려준다.
func _t180_bartolo(errs: Array[String]) -> Array[Dictionary]:
	var plain := _bartolo_run({})
	_calls = 0
	var armed := _bartolo_run({"meet_fn": _count_meet, "meet_follow": true})
	_expect(errs, _lines(plain) == _lines(armed), "[③] meet_fn · meet_follow를 준 봇의 이벤트 줄이 다르다")
	_expect(errs, _calls == 0, "[③] 바르톨로에서 meet_fn이 %d번 불렸다" % _calls)
	_expect(errs, plain.record.events.size() > 100, "[③] 바르톨로 판의 이벤트가 %d개뿐이다(시험이 비었다)" % plain.record.events.size())
	var out: Array[Dictionary] = []
	out.append(Summary.summarize(plain.record))
	out.append(Summary.summarize(armed.record))
	return out


## 맞받는 봇의 판(Ⓐ만 내는 사본): meet_fn이 창의 시작 + offset에 누르게 한다.
func _charge_run(extra: Dictionary, limit: float, mutate := Callable(), seed_value := 1) -> DuelCore:
	var rng := RandomNumberGenerator.new()
	rng.seed = seed_value
	var weapon := (load(WEAPON_PATH) as WeaponData).duplicate() as WeaponData
	weapon.close_bind_time = 0.0
	var core := DuelCore.new()
	var none: Array[CommissionCondition] = []
	core.setup(_f._rules(), weapon, _opp(_charge(), mutate), rng, none, false)
	var cfg := Bot.first_blood_cfg()
	cfg["want_distance"] = DT.Distance.ENGAGE
	for key in extra:
		cfg[key] = extra[key]
	var bot := Bot.new(core, cfg)
	while not core.ended and core.time < limit:
		core.tick(DELTA)
		bot.update()
	return core


## ④ 대조: Ⓐ만 내는 사본 60초 — meet_fn이 없는 봇은 상대 자세를 한 칸도 못 깎고, 있는 봇(창의 시작)은 무너뜨린다.
func _t180_contrast(errs: Array[String]) -> void:
	var without := _charge_run({}, 60.0)
	var opp_max := _opp(_charge()).posture_max
	_expect(errs, without.brain.posture == opp_max and _of(without, DuelRecord.STAGGER_START).is_empty(), "[④] meet_fn이 없는 봇이 상대 자세를 깎았다 (자세 %d/%d)" % [without.brain.posture, opp_max])
	_expect(errs, _of(without, DuelRecord.ATTACK).is_empty(), "[④] meet_fn이 없는 봇이 한 번이라도 닿았다")
	_expect(errs, _of(without, DuelRecord.TELL_START).size() >= 10, "[④] 대조 판의 돌진이 %d번뿐이다(시험이 비었다)" % _of(without, DuelRecord.TELL_START).size())
	var with_hand := _charge_run({"meet_fn": _start_meet}, 60.0)
	_expect(errs, not _of(with_hand, DuelRecord.STAGGER_START).is_empty(), "[④] meet_fn이 있는 봇이 상대를 무너뜨리지 못했다 (자세 %d/%d)" % [with_hand.brain.posture, opp_max])
	var met := 0
	for ev in _of(with_hand, DuelRecord.ATTACK):
		if _meet_key(ev) == &"hit":
			met += 1
	_expect(errs, met >= opp_max, "[④] 맞받음 %d번 (자세 %d칸을 깎으려면 그 이상)" % [met, opp_max])


## ⑤ 흔들린 봇(창의 시작 ± 0.25, 씨앗 넷): 이른 찌름이 한 번 이상 있고 그 돌진들에 맞은 수가 0이다. 요약 넷을 더해 돌려준다.
func _t180_jitter(errs: Array[String], summaries: Array[Dictionary]) -> void:
	var early := 0
	var early_hit := 0
	var hits_taken := 0
	var last: Dictionary = {}
	for seed_value in [11, 12, 13, 14]:
		_hand.seed = 6000 + seed_value
		var core := _charge_run({"meet_fn": _shaky_meet}, 30.0, Callable(), seed_value)
		var summary := Summary.summarize(core.record)
		var meets: Dictionary = summary.get("meets", {})
		early += int(meets.get("이른 찌름", 0))
		early_hit += int(meets.get("이른 찌름 뒤 맞음", 0))
		for ev in _of(core, DuelRecord.STRIKE):
			if int(ev["result"]) == DT.StrikeResult.GRAZE or int(ev["result"]) == DT.StrikeResult.HIT:
				hits_taken += 1
		last = summary
	_expect(errs, early >= 1, "[⑤] 흔들린 봇의 이른 찌름이 %d번 (기대 1 이상)" % early)
	_expect(errs, early_hit == 0 and hits_taken == 0, "[⑤] 이른 찌름 뒤 맞음 %d · 맞은 수 %d (기대 0 · 0)" % [early_hit, hits_taken])
	summaries.append(last)


## ⑥ 요약: 맞받음이 없는 판에는 meets 열쇠가 없고 있는 판에는 다섯 수가 있다. meet_follow의 판에서 "맞받은 뒤 섣부른 공격"이 맞받음의 수와 같다.
func _t180_summary(errs: Array[String], summaries: Array[Dictionary]) -> void:
	_expect(errs, not summaries[0].has("meets") and not summaries[1].has("meets"), "[⑥] 맞받음이 없는 판의 요약에 meets가 있다")
	var shaky: Dictionary = summaries[2]
	_expect(errs, shaky.has("meets"), "[⑥] 맞받음이 있는 판의 요약에 meets가 없다")
	if shaky.has("meets"):
		for key in ["돌진", "맞받음", "이른 찌름", "이른 찌름 뒤 맞음", "맞받은 뒤 섣부른 공격"]:
			_expect(errs, (shaky["meets"] as Dictionary).has(key), "[⑥] meets에 '%s'가 없다" % key)
	# 자세를 크게 늘려 무너지지 않게 한 뒤 다섯 번 맞받을 때까지 몰고, 다음 예비 동작 앞까지 더 흘린다.
	var rng := RandomNumberGenerator.new()
	rng.seed = 2
	var core := DuelCore.new()
	var none: Array[CommissionCondition] = []
	var opp := _opp(_charge(), _make_posture_big)
	core.setup(_f._rules(), load(WEAPON_PATH) as WeaponData, opp, rng, none, false)
	var cfg := Bot.first_blood_cfg()
	cfg["want_distance"] = DT.Distance.ENGAGE
	cfg["meet_fn"] = _start_meet
	cfg["meet_follow"] = true
	var bot := Bot.new(core, cfg)
	_drive(core, bot, _met_five, 60.0)
	var until := core.time + 0.8
	while not core.ended and core.time < until:
		core.tick(DELTA)
		bot.update()
	var meets: Dictionary = Summary.summarize(core.record).get("meets", {})
	_expect(errs, int(meets.get("맞받음", 0)) >= 5, "[⑥] meet_follow 판의 맞받음 %d번 (기대 5 이상)" % int(meets.get("맞받음", 0)))
	_expect(errs, int(meets.get("맞받은 뒤 섣부른 공격", -1)) == int(meets.get("맞받음", 0)), "[⑥] 맞받은 뒤 섣부른 공격 %d · 맞받음 %d (기대 같다)" % [int(meets.get("맞받은 뒤 섣부른 공격", -1)), int(meets.get("맞받음", 0))])
