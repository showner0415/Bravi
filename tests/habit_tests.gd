extends RefCounted
## T340~T342, T344, T345: 계획 R05a C1 — 버릇의 트리거 셋(헛치게 함 · 붙어 있음), 밀치기 칸, 막는 법 한 줄, 봇 칸.
## T346~T348, T350, T351: 계획 R05b C1 — 새 트리거 스친 부위(`GRAZED_PART`), 막는 법 5줄, 도구. T349(데이터)는 C2. 새 테스트는 이 파일에 둔다(결정 1666).
## 버릇은 테스트가 만든 배열로 갈아 끼운다(덧붙이지 않는다 — 데이터에 둘째 버릇이 들어와도 셋이 되지 않게. 결정 1503).
## 통계 쪽(tests/duel_stats.gd의 --habit-dive · --habits 줄)은 SceneTree 스크립트라 여기서 못 돈다: V1 · V2의 기계 견줌이 본다(R06a 결정 1346과 같다).
## 실제 데이터의 막는 법 줄 수 · 반응의 귀띔은 C2의 T343이 본다.

const Core := preload("res://tests/core_tests.gd")
const Bot := preload("res://tests/duel_bots.gd")
const Plain := preload("res://tests/plain_opponent.gd")
const Style := preload("res://tests/style_tests.gd")
const DT := preload("res://scripts/duel/duel_types.gd")
const SelectScript := preload("res://scripts/commission/commission_select.gd")

const R := DT.StrikeResult
const DELTA := 1.0 / 60.0
const EPS := 1e-6
const PART_EFFECTS_PATH := "res://data/part_effects.tres"
const GUGLIELMO_PATH := "res://data/opponents/opponent_07.tres"
const SERAFINA_PATH := "res://data/opponents/opponent_04.tres"
const FLOOR := 0.5
const RAPIER_PATH := "res://data/weapons/rapier.tres"

var _h := Core.new()
var _s: Style = Style.new()


func list(_tree: SceneTree) -> Array:
	return [
		{"id": "T340", "name": "버릇의 셈: 헛치게 함 · 붙어 있음은 쌓이고 반응에서 0, 난수 0, 밀쳐 끝남은 셈을 건드리지 않는다", "fn": t340_counts},
		{"id": "T341", "name": "실제 코어로: 물러서면 파고들고 붙으면 밀친다, 엉킴과 같은 걸음, 이벤트 열쇠", "fn": t341_core},
		{"id": "T342", "name": "칸이 없으면 서지 않는다 · 단과 따로 · 팔 둔함 아래의 여유", "fn": t342_absent},
		{"id": "T343", "name": "데이터: 세라피나 · 굴리엘모의 제 버릇, 사연의 귀띔, 막는 법 줄 수, 반응의 귀띔", "fn": t343_data},
		{"id": "T344", "name": "막는 법의 버릇 줄 · 반응의 귀띔 · 결투 기록의 밀쳐짐 줄", "fn": t344_screen},
		{"id": "T345", "name": "봇 칸: shove_step · 밀쳐진 STRIKE 뒤 들락날락", "fn": t345_bot},
		{"id": "T346", "name": "스친 부위의 셈: 쌓임 · 부위 · 부위 모름(−1)은 안 셈 · 난수 0 · 다른 트리거 그대로", "fn": t346_grazed_count},
		{"id": "T347", "name": "실제 코어로: 다리 스침 둘이면 치켜 올리기, 셋이면 성난 뛰어들기, 부분열 셈의 반례", "fn": t347_core},
		{"id": "T348", "name": "새 트리거가 없으면 서지 않는다 · part 칸의 기본값", "fn": t348_absent},
		{"id": "T349", "name": "데이터: 상대마다 제 버릇 하나, 큰 베기는 가방의 한 장, 사연 첫 문단의 귀띔, 버릇의 길이 제 길과 다름", "fn": t349_data},
		{"id": "T350", "name": "막는 법 5줄: 연속 막힘 버릇에도 줄, 긴 꼴 → 짧은 꼴 → 뺌", "fn": t350_help_five},
		{"id": "T351", "name": "도구: habit, 줄의 grazed 칸 · 러너의 ASCII · 묶음 J의 수", "fn": t351_tools},
		{"id": "T352", "name": "식히는 연속 막힘: 스침이 셈을 0으로 · 패리 · 버티기도 셈 · 반응은 셈을 올리지 않음 · 난수 0 · 런지의 스침도", "fn": t352_cooling},
		{"id": "T353", "name": "큰 공격이 아닌 올려 막기 버릇: 쥐면 버티기 · 뗐다 올리면 열림 · 받아냄 셈 · 열쇠 · T113", "fn": t353_raised_reaction},
		{"id": "T354", "name": "옛 규칙 사본: 식히는 연속 막힘은 큰 베기의 공통 버릇으로 되살아남, 지금 데이터의 아홉은 그대로", "fn": t354_plain},
		{"id": "T355", "name": "데이터: 아고스티노 · 베아트리체 · 코르넬리아의 제 버릇과 큰 베기의 자리, 반응의 귀띔, 바스티아노 0줄, 이야기 열쇠의 글자", "fn": t355_data},
		{"id": "T356", "name": "1장을 벌하지 않는다: 쥐고만 막는 손은 맞지 않고 꾸짖음을 받아냄으로 센다, 뗐다 올리면 열린다", "fn": t356_sheath},
	]


func cleanup() -> void:
	_h.cleanup()
	_h = null
	_s = null


# ================================================================ 도우미

func _expect(errs: Array[String], cond: bool, msg: String) -> void:
	if not cond:
		errs.append(msg)


func _result(errs: Array[String]) -> String:
	return "OK" if errs.is_empty() else " / ".join(errs)


## 반응 공격 하나. 값은 테스트가 적는다(.tres에 흔들리지 않게).
func _react(attack_name: String, tell: float, recovery: float, dive := false, shove := false, big := false) -> AttackData:
	var a := AttackData.new()
	a.attack_name = attack_name
	a.direction = DT.Direction.CENTER
	a.tell_time = tell
	a.recovery_time = recovery
	a.dive = dive
	a.shove = shove
	a.is_big = big
	a.tell_hint = "귀띔 %s" % attack_name
	return a


func _habit(trigger: int, count: int, response: AttackData, description := "") -> HabitData:
	var habit := HabitData.new()
	habit.trigger = trigger as HabitData.Trigger
	habit.count = count
	habit.response = response
	habit.description = description if description != "" else "설명 %s" % response.attack_name
	return habit


func _opp(habits: Array[HabitData]) -> OpponentData:
	var o := _h._make_opp("thrust")
	o.habits = habits
	return o


func _brain(habits: Array[HabitData], seed_value := 1) -> OpponentBrain:
	var rng := RandomNumberGenerator.new()
	rng.seed = seed_value
	return OpponentBrain.new(_opp(habits), rng)


func _habits(list_in: Array) -> Array[HabitData]:
	var out: Array[HabitData] = []
	for habit: HabitData in list_in:
		out.append(habit)
	return out


## 일을 처음부터 끝까지 돌려 이벤트를 모은다. on_event(ev) · update()가 봇이고 until()이 참이 되면 멈춘다.
func _drive(core: DuelCore, on_event: Callable, update: Callable, until: Callable, max_time := 40.0) -> Array[Dictionary]:
	var evs: Array[Dictionary] = []
	core.event.connect(func(ev: Dictionary) -> void:
		evs.append(ev)
		on_event.call(ev))
	while not core.ended and core.time < max_time and not until.call():
		core.tick(DELTA)
		update.call()
	_unhook(core)
	return evs


## 코어의 신호에 건 람다 · 봇이 코어를 붙잡는 순환을 끊는다(안 끊으면 상대 그림의 텍스처가 끝에 새어 나온다).
func _unhook(core: DuelCore) -> void:
	for connection in core.event.get_connections():
		core.event.disconnect(connection["callable"])


func _of(evs: Array[Dictionary], type: StringName) -> Array[Dictionary]:
	var out: Array[Dictionary] = []
	for ev in evs:
		if ev["type"] == type:
			out.append(ev)
	return out


# ================================================================ T340 — 셈

func t340_counts() -> String:
	var errs: Array[String] = []
	var dive_r := _react("파고듦", 1.2, 1.0, true)
	var shove_r := _react("밀침", 1.5, 0.75, false, true)
	var big_r := _react("큰 베기", 1.1, 1.4, false, false, true)

	# ① WHIFFED 2: 헛침 둘 뒤 다음 예비 동작이 반응, 셈은 0으로
	var b := _brain(_habits([_habit(HabitData.Trigger.WHIFFED, 2, dive_r)]))
	for i in 2:
		b.start_tell(float(i) * 3.0, false)
		_expect(errs, b.current_attack != dive_r and not b.current_is_habit, "① 헛침 %d번 전에 반응이 나옴" % i)
		b.resolve_strike(float(i) * 3.0 + 1.0, R.WHIFF)
	_expect(errs, b.whiff_count == 2, "① 헛침 둘 뒤 셈 %d (기대 2)" % b.whiff_count)
	b.start_tell(7.0, false)
	_expect(errs, b.current_attack == dive_r and b.current_is_habit and b.current_habit_key == &"whiffed" and b.whiff_count == 0,
		"① 셋째 예비 동작이 반응이 아님: %s 셈 %d 열쇠 %s" % [b.current_attack.attack_name, b.whiff_count, b.current_habit_key])

	# ② 뛰어들기 뿌리와 버릇 반응의 헛침은 세지 않는다
	var dive_root := _react("뛰어들기", 1.2, 1.0, true)
	var opp := _opp(_habits([_habit(HabitData.Trigger.WHIFFED, 2, shove_r)]))
	var only_dive: Array[AttackData] = [dive_root]
	opp.attacks = only_dive
	var rng := RandomNumberGenerator.new()
	rng.seed = 1
	var d := OpponentBrain.new(opp, rng)
	for i in 3:
		d.start_tell(float(i) * 3.0, false)
		d.resolve_strike(float(i) * 3.0 + 1.0, R.WHIFF)
	_expect(errs, d.whiff_count == 0, "② 뛰어들기 뿌리의 헛침이 셈에 듦: %d" % d.whiff_count)
	var plain := _brain(_habits([_habit(HabitData.Trigger.WHIFFED, 2, shove_r)]))
	plain.start_tell(0.0, false)
	plain.resolve_strike(1.0, R.WHIFF)
	_expect(errs, plain.whiff_count == 1, "② 보통 공격의 헛침이 안 셈: %d" % plain.whiff_count)
	plain.whiff_count = 2
	plain.start_tell(3.0, false)
	_expect(errs, plain.current_is_habit, "② 반응이 안 나옴")
	plain.resolve_strike(4.0, R.WHIFF)
	_expect(errs, plain.whiff_count == 0, "② 버릇 반응의 헛침이 셈에 듦: %d" % plain.whiff_count)

	# ③ CLOSE_TELLS 2: 밀착 예비 둘 뒤 셋째 밀착 예비가 반응, 교전 예비는 셈을 지우지도 반응을 내지도 않는다
	var c := _brain(_habits([_habit(HabitData.Trigger.CLOSE_TELLS, 2, shove_r)]))
	var closes := [true, true, false, true]
	var fired := [false, false, false, true]
	for i in closes.size():
		c.start_tell(float(i), closes[i])
		_expect(errs, c.current_is_habit == fired[i], "③ %d번째(밀착 %s) 반응 %s (기대 %s)" % [i + 1, closes[i], c.current_is_habit, fired[i]])
		if i == 2:
			_expect(errs, c.close_tells == 2, "③ 교전 예비가 밀착의 셈을 지움: %d" % c.close_tells)
	_expect(errs, c.close_tells == 0 and c.current_habit_key == &"close", "③ 반응 뒤 셈 %d 열쇠 %s" % [c.close_tells, c.current_habit_key])

	# ④ 공통 버릇과 함께 찼을 때 목록 차례, 뒤의 셈은 남는다
	var both := _brain(_habits([_habit(HabitData.Trigger.BLOCKED_STREAK, 3, big_r), _habit(HabitData.Trigger.WHIFFED, 2, dive_r)]))
	both.blocked_streak = 3
	both.whiff_count = 2
	both.start_tell(0.0, false)
	_expect(errs, both.current_attack == big_r and both.current_habit_key == &"" and both.whiff_count == 2,
		"④ 앞의 버릇이 먼저 나가지 않음 또는 뒤의 셈이 지워짐 (셈 %d)" % both.whiff_count)
	both.start_tell(3.0, false)
	_expect(errs, both.current_attack == dive_r and both.current_habit_key == &"whiffed" and both.whiff_count == 0, "④ 남은 셈이 다음 예비 동작에 나가지 않음")

	# ⑤ 무너짐 뒤에도 셈이 남는다
	var s := _brain(_habits([_habit(HabitData.Trigger.WHIFFED, 2, dive_r), _habit(HabitData.Trigger.CLOSE_TELLS, 2, shove_r)]))
	s.whiff_count = 1
	s.close_tells = 1
	_expect(errs, s.on_grazed(5.0, s.posture) and s.whiff_count == 1 and s.close_tells == 1, "⑤ 무너짐이 셈을 지움 (%d · %d)" % [s.whiff_count, s.close_tells])

	# ⑥ 반응이 나간 _choose_attack이 rng.state를 바꾸지 않는다(새 난수 0)
	var r6 := _brain(_habits([_habit(HabitData.Trigger.WHIFFED, 2, dive_r), _habit(HabitData.Trigger.CLOSE_TELLS, 1, shove_r)]))
	r6.whiff_count = 2
	var before := r6.rng.state
	r6._choose_attack(false)
	_expect(errs, r6.current_is_habit and r6.rng.state == before, "⑥ 헛치게 함 반응이 난수를 부름")
	r6.close_tells = 1
	before = r6.rng.state
	r6._choose_attack(true)
	_expect(errs, r6.current_is_habit and r6.current_habit_key == &"close" and r6.rng.state == before, "⑥ 붙어 있음 반응이 난수를 부름")

	# ⑦ BLOCKED_STREAK만 가진 상대: 새 셈은 반응을 만들지 않고 연속 막힘의 반응은 지금과 같다
	var only := _brain(_habits([_habit(HabitData.Trigger.BLOCKED_STREAK, 3, big_r)]))
	for i in 5:
		only.start_tell(float(i), i % 2 == 0)
		only.resolve_strike(float(i) + 0.5, R.WHIFF)
		_expect(errs, not only.current_is_habit, "⑦ 연속 막힘만 가진 상대가 %d번째에 반응함" % i)
	only.blocked_streak = 3
	only.start_tell(9.0, false)
	_expect(errs, only.current_attack == big_r and only.blocked_streak == 0 and only.current_habit_key == &"", "⑦ 연속 막힘의 반응이 지금과 다름")

	# ⑧ shoved_off: BLOCKED · PARRIED 모두 회수 0, 셈과 다리 덤은 그대로
	for result: int in [R.BLOCKED, R.PARRIED]:
		var o8 := _opp(_habits([_habit(HabitData.Trigger.WHIFFED, 2, shove_r)]))
		o8.part_effects = load(PART_EFFECTS_PATH) as PartEffectData
		o8.opening_chance = 0.5
		var rng8 := RandomNumberGenerator.new()
		rng8.seed = 3
		var b8 := OpponentBrain.new(o8, rng8)
		b8.whiff_count = 2
		b8.start_tell(0.0, true)
		b8.parry_charges = 1
		b8.closed_streak = 1
		var recovery := b8.resolve_strike(1.0, result, false, true)
		_expect(errs, is_zero_approx(recovery) and b8.state == DT.OpponentState.IDLE, "⑧ 결과 %d: 회수 %.2f 상태 %d (기대 0 · 대기)" % [result, recovery, b8.state])
		_expect(errs, b8.blocked_streak == 0 and b8.closed_streak == 1 and b8.parry_charges == 1 and not b8.last_closed and b8.last_leg_bonus == &"",
			"⑧ 결과 %d: 셈이 움직임 (막힘 %d · 안 열림 %d · 덤 %d · last_closed %s · 덤 이름 %s)" % [result, b8.blocked_streak, b8.closed_streak, b8.parry_charges, b8.last_closed, b8.last_leg_bonus])
	return _result(errs)


# ================================================================ T341 — 실제 코어

## 물러서는 손: 예비 동작마다(교전에서) 멀리로 물러선다. n번째 TELL_START에서 멈춘다.
func _whiff_run(opp: OpponentData, tells_wanted: int) -> Dictionary:
	var core: DuelCore = _h._make_core(opp, 1, [], false, _h._weapon(60.0, 9.0, 0.45))
	var texts: Array[PackedStringArray] = []
	var tells: Array[Dictionary] = []
	var on_event := func(ev: Dictionary) -> void:
		if ev["type"] == DuelRecord.TELL_START:
			tells.append(ev)
			texts.append(OpponentView.tell_texts(core, core.distance == DT.Distance.CLOSE))
			if core.distance != DT.Distance.FAR:
				core.step(-1)
	var evs := _drive(core, on_event, func() -> void: pass, func() -> bool: return tells.size() >= tells_wanted, 60.0)
	return {"core": core, "tells": tells, "texts": texts, "evs": evs}


## 밀착에 서서 막는다. mode: block · parry · none(반응만 안 막는다) · step(반응의 예비에서 S로 한 칸 빠졌다가 막는다).
## stop_after: 반응의 타격 뒤 이만큼 더 돌린다. reaction이 null이면 stop_time까지 돈다.
func _close_run(opp: OpponentData, reaction: AttackData, mode: StringName, bind_time := 60.0, stop_time := 9.0, stop_after := 1.0) -> Dictionary:
	var core: DuelCore = _h._make_core(opp, 1, [], false, _h._weapon(bind_time, 9.0, 0.45))
	var st := {"press_at": INF, "want_guard": false, "done_at": INF, "pre": {}, "snap": {}, "gauge_after": -1.0, "press_state": -1, "reaction_strike": {}}
	var on_event := func(ev: Dictionary) -> void:
		match ev["type"]:
			DuelRecord.TELL_START:
				core.set_aim(DT.Direction.CENTER, DT.Height.MID)
				var is_reaction: bool = reaction != null and ev["attack"] == reaction
				if not is_reaction:
					core.set_guard(true)
					return
				st["pre"] = {"blocked": core.brain.blocked_streak, "closed": core.brain.closed_streak, "parry": core.brain.parry_charges, "t": ev["t"], "strike_time": ev["strike_time"]}
				if mode == &"parry":
					core.brain.parry_charges = 1
					st["pre"]["parry"] = 1
					core.set_guard(false)
					st["press_at"] = float(ev["strike_time"]) - 0.1
				elif mode == &"none":
					core.set_guard(false)
				elif mode == &"step":
					core.set_guard(false)
					core.step(-1)
					st["want_guard"] = true
				else:
					core.set_guard(true)
			DuelRecord.STRIKE:
				if reaction != null and ev["attack"] == reaction:
					st["reaction_strike"] = ev
					st["done_at"] = core.time + stop_after
					st["snap"] = {"shoved": core.is_shoved(), "distance": core.distance, "state": core.player_state, "gauge": core.bind_gauge(),
							"blocked": core.brain.blocked_streak, "closed": core.brain.closed_streak, "parry": core.brain.parry_charges, "brain": core.brain.state}
					if core.is_shoved():
						core.press_attack()
						core.set_guard(true)
						st["press_state"] = core.player_state
	var update := func() -> void:
		if core.time < 0.9 and core.player_state == DT.PlayerState.READY and core.distance < DT.Distance.CLOSE:
			core.step(1)
		if core.time >= float(st["press_at"]):
			st["press_at"] = INF
			core.set_guard(true)
		if st["want_guard"] and core.player_state == DT.PlayerState.READY:
			st["want_guard"] = false
			core.set_guard(true)
		# 밀려난 걸음이 이어지는 다음 tick의 게이지(시각에 따라 차는 것은 건드린 것이 아니다).
		if not (st["snap"] as Dictionary).is_empty():
			st["after_ticks"] = int(st.get("after_ticks", 0)) + 1
			if int(st["after_ticks"]) == 2:
				st["gauge_after"] = core.bind_gauge()
	var until := func() -> bool:
		return core.time >= float(st["done_at"]) or (reaction == null and core.time >= stop_time)
	var evs := _drive(core, on_event, update, until, 60.0)
	st["core"] = core
	st["evs"] = evs
	return st


func _distance_time(evs: Array[Dictionary], distance: int) -> float:
	for ev in _of(evs, DuelRecord.DISTANCE):
		if int(ev["distance"]) == distance:
			return float(ev["t"])
	return -1.0


func t341_core() -> String:
	var errs: Array[String] = []
	var dive_r := _react("파고듦", 1.2, 1.0, true)
	var shove_r := _react("밀침", 1.5, 0.75, false, true)
	var whiff_habit := _habits([_habit(HabitData.Trigger.WHIFFED, 2, dive_r)])
	var close_habit := _habits([_habit(HabitData.Trigger.CLOSE_TELLS, 2, shove_r)])

	# ① 예비 동작마다 멀리로 물러서면 셋째가 파고드는 찌르기다
	var run1 := _whiff_run(_opp(whiff_habit), 3)
	var tells1: Array[Dictionary] = run1["tells"]
	if tells1.size() < 3:
		errs.append("① 예비 동작이 셋 나오지 않음 (%d)" % tells1.size())
	else:
		_expect(errs, not tells1[0].has("habit") and not tells1[1].has("habit"), "① 앞의 둘에 habit 열쇠가 있음")
		_expect(errs, tells1[2]["attack"] == dive_r and tells1[2]["is_habit"] and tells1[2].get("habit", &"") == &"whiffed",
			"① 셋째가 파고드는 찌르기가 아님: %s %s" % [(tells1[2]["attack"] as AttackData).attack_name, str(tells1[2].get("habit"))])
	# ② 로렌초 꼴(뿌리가 뛰어들기)에 같은 손 → 셈이 안 차 habit 열쇠 0
	var lorenzo := _opp(whiff_habit)
	var dive_root := _react("뛰어들기 뿌리", 1.2, 1.0, true)
	var only_dive: Array[AttackData] = [dive_root]
	lorenzo.attacks = only_dive
	var run2 := _whiff_run(lorenzo, 4)
	var any_habit := false
	for ev in run2["tells"] as Array[Dictionary]:
		any_habit = any_habit or ev.has("habit") or bool(ev["is_habit"])
	_expect(errs, (run2["tells"] as Array).size() == 4 and not any_habit, "② 뛰어들기 뿌리의 헛침이 반응을 불렀다 (예비 %d개)" % (run2["tells"] as Array).size())

	# ③ 붙어 있으면 셋째 밀착 예비가 밀치기: 막으면 빈틈 0 · 밀려남 · 엉킴 게이지는 그대로
	var block := _close_run(_opp(close_habit), shove_r, &"block")
	_check_shove(errs, "③ 막기", block, R.BLOCKED)
	var core3: DuelCore = block["core"]
	var tell3: Array[Dictionary] = []
	for ev in _of(block["evs"], DuelRecord.TELL_START):
		if bool(ev["is_habit"]):
			tell3.append(ev)
	_expect(errs, tell3.size() == 1 and tell3[0].get("habit", &"") == &"close" and tell3[0]["attack"] == shove_r, "③ 반응의 TELL_START가 하나가 아니거나 habit이 close가 아님")
	var shoves3 := _of(block["evs"], DuelRecord.SHOVE)
	_expect(errs, shoves3.size() == 1 and shoves3[0].get("by", "") == "shove" and shoves3[0]["cancelled_attack"] == false, "③ SHOVE 이벤트 %s" % str(shoves3))
	var arrived: Array[Dictionary] = []
	for ev in _of(block["evs"], DuelRecord.DISTANCE):
		if int(ev["distance"]) == DT.Distance.ENGAGE and ev["by"] == "shove":
			arrived.append(ev)
	_expect(errs, arrived.size() == 1, "③ 밀려난 걸음의 DISTANCE by가 shove가 아님 (교전 도착 %d개)" % arrived.size())
	_expect(errs, core3.distance == DT.Distance.ENGAGE, "③ 밀려난 뒤 교전이 아님: %d" % core3.distance)
	# 패리해도 같다(회수 0, 다리 덤을 쓰지 않음)
	var opp_parry := _opp(close_habit)
	opp_parry.part_effects = load(PART_EFFECTS_PATH) as PartEffectData
	var parry := _close_run(opp_parry, shove_r, &"parry")
	_check_shove(errs, "③ 패리", parry, R.PARRIED)

	# ④ 밀치기 예비 동안 S로 빠져 막으면 보통 타격이다
	var stepped := _close_run(_opp(close_habit), shove_r, &"step")
	var strike4: Dictionary = stepped["reaction_strike"]
	_expect(errs, not strike4.is_empty() and not strike4.has("shove") and strike4["result"] == R.BLOCKED and float(strike4["recovery"]) > 0.0,
		"④ 한 칸 빠져 받은 타격이 보통 막힘이 아님: %s" % str({"shove": strike4.get("shove"), "result": strike4.get("result"), "recovery": strike4.get("recovery")}))
	_expect(errs, _of(stepped["evs"], DuelRecord.SHOVE).is_empty(), "④ 빠졌는데 SHOVE가 남")

	# ⑤ 밀착에서 안 막으면 밀착 피격(2칸), 밀려나지 않는다
	var open_opp := _opp(close_habit)
	var hit := _close_run(open_opp, shove_r, &"none")
	var strike5: Dictionary = hit["reaction_strike"]
	_expect(errs, not strike5.is_empty() and strike5["result"] == R.GRAZE and int(strike5["posture_loss"]) == open_opp.close_hit_posture_loss and not strike5.has("shove"),
		"⑤ 밀착 피격이 아님: %s" % str({"result": strike5.get("result"), "loss": strike5.get("posture_loss"), "shove": strike5.get("shove")}))
	_expect(errs, _of(hit["evs"], DuelRecord.SHOVE).is_empty() and not (hit["snap"] as Dictionary).get("shoved", true), "⑤ 맞았는데 밀려남")

	# ⑥ 엉킴이 다 찬 밀려남의 이벤트는 지금 꼴 그대로
	var idle := _h._make_opp("thrust")
	idle.idle_time_min = 1000.0
	idle.idle_time_max = 1000.0
	idle.approach_delay = 1000.0
	var core6: DuelCore = _h._make_core(idle, 1, [], false, _h._weapon(1.0, 9.0, 0.45))
	core6.step(1)
	for i in int((core6.weapon.step_time + 0.05) / DELTA):
		core6.tick(DELTA)
	core6.step(1)
	for i in int(3.0 / DELTA):
		core6.tick(DELTA)
	var bind_shoves := core6.record.of_type(DuelRecord.SHOVE)
	var bind_arrived := _distance_time(core6.record.events, DT.Distance.ENGAGE)
	var bind_by := ""
	for ev in core6.record.of_type(DuelRecord.DISTANCE):
		if int(ev["distance"]) == DT.Distance.ENGAGE:
			bind_by = String(ev["by"])
	_expect(errs, bind_shoves.size() == 1 and not bind_shoves[0].has("by") and bind_arrived >= 0.0 and bind_by == "bind",
		"⑥ 엉킴의 밀려남이 지금 꼴이 아님: %s · 도착 by %s" % [str(bind_shoves), bind_by])

	# ⑦ 겹침: 엉킴으로 밀려나는 걸음 중에 밀치기가 판정되면 밀착 피격 / 같은 시각 가까이 엉킴이 차도 SHOVE는 하나
	var pre: Dictionary = block["pre"]
	var close_at := _distance_time(block["evs"], DT.Distance.CLOSE)
	if pre.is_empty() or close_at < 0.0:
		errs.append("⑦ 앞의 판에서 밀착 시각 · 타격 시각을 못 읽음")
	else:
		var span := float(pre["strike_time"]) - close_at
		var early := _close_run(_opp(close_habit), shove_r, &"block", span - 0.05)
		var strike_a: Dictionary = early["reaction_strike"]
		_expect(errs, not strike_a.is_empty() and strike_a["result"] == R.GRAZE and not strike_a.has("shove") and int(strike_a["posture_loss"]) == _opp(close_habit).close_hit_posture_loss,
			"⑦ 걷는 중의 밀치기가 밀착 피격이 아님: %s" % str({"result": strike_a.get("result"), "shove": strike_a.get("shove")}))
		var shoves_a := _of(early["evs"], DuelRecord.SHOVE)
		_expect(errs, shoves_a.size() == 1 and not shoves_a[0].has("by"), "⑦ 엉킴이 먼저 민 SHOVE가 하나가 아님 (%d)" % shoves_a.size())
		var tie := _close_run(_opp(close_habit), shove_r, &"block", span + 1e-9)
		var shoves_b := _of(tie["evs"], DuelRecord.SHOVE)
		_expect(errs, shoves_b.size() == 1 and shoves_b[0].get("by", "") == "shove", "⑦ 같은 시각 가까이 엉킴이 찼을 때 SHOVE가 하나가 아님: %s" % str(shoves_b))
	return _result(errs)


## 밀쳐진 판의 공통 확인: STRIKE의 열쇠 · 회수 0 · 밀려나는 동안 입력이 안 먹음 · 엉킴 게이지 · 뇌의 셈.
func _check_shove(errs: Array[String], label: String, run: Dictionary, result: int) -> void:
	var strike: Dictionary = run["reaction_strike"]
	var snap: Dictionary = run["snap"]
	var pre: Dictionary = run["pre"]
	if strike.is_empty():
		errs.append("%s: 반응의 타격이 없음" % label)
		return
	_expect(errs, strike["result"] == result and strike.get("shove", false) == true and is_zero_approx(float(strike["recovery"])),
		"%s: STRIKE %s (기대 결과 %d · shove 참 · 회수 0)" % [label, str({"result": strike["result"], "shove": strike.get("shove"), "recovery": strike["recovery"]}), result])
	_expect(errs, snap["shoved"] and snap["distance"] == DT.Distance.CLOSE and snap["state"] == DT.PlayerState.STEPPING and snap["brain"] == DT.OpponentState.IDLE,
		"%s: 밀려난 직후의 상태 %s" % [label, str(snap)])
	_expect(errs, run["press_state"] == DT.PlayerState.STEPPING, "%s: 밀려나는 동안 공격 · 막기 입력이 먹음 (상태 %s)" % [label, str(run["press_state"])])
	_expect(errs, float(snap["gauge"]) > 0.0 and float(snap["gauge"]) < 1.0 and float(run["gauge_after"]) >= float(snap["gauge"]) - EPS,
		"%s: 엉킴 게이지가 건드려짐 (%.3f → %.3f)" % [label, float(snap["gauge"]), float(run["gauge_after"])])
	_expect(errs, snap["blocked"] == pre["blocked"] and snap["closed"] == pre["closed"] and snap["parry"] == pre["parry"],
		"%s: 뇌의 셈이 움직임 (막힘 %s→%s · 안 열림 %s→%s · 덤 %s→%s)" % [label, pre["blocked"], snap["blocked"], pre["closed"], snap["closed"], pre["parry"], snap["parry"]])


# ================================================================ T342 — 칸이 없으면 서지 않는다

func t342_absent() -> String:
	var errs: Array[String] = []
	var big_r := _react("큰 베기", 1.1, 1.4, false, false, true)
	var shove_r := _react("밀침", 1.5, 0.75, false, true)
	# ① 한 번의 실행 안에서 칸 하나씩: shove 거짓인 단발을 밀착에서 막으면 shove 열쇠도 SHOVE도 걸음도 없다
	var run := _close_run(_opp(_habits([_habit(HabitData.Trigger.BLOCKED_STREAK, 2, big_r)])), null, &"block", 60.0, 9.0)
	var evs: Array[Dictionary] = run["evs"]
	var strikes := _of(evs, DuelRecord.STRIKE)
	_expect(errs, strikes.size() >= 3, "① 판이 짧아 타격이 %d개뿐" % strikes.size())
	var shove_keys := false
	for ev in strikes:
		shove_keys = shove_keys or ev.has("shove")
	var shove_steps := false
	for ev in _of(evs, DuelRecord.DISTANCE):
		shove_steps = shove_steps or ev["by"] == "shove"
	_expect(errs, not shove_keys and _of(evs, DuelRecord.SHOVE).is_empty() and not shove_steps, "① shove 칸이 없는데 STRIKE · SHOVE · 걸음에 흔적이 있음")
	var habit_seen := false
	var common_reaction := false
	for ev in _of(evs, DuelRecord.TELL_START):
		habit_seen = habit_seen or ev.has("habit")
		common_reaction = common_reaction or bool(ev["is_habit"])
	_expect(errs, not habit_seen and common_reaction, "① 공통 버릇의 TELL_START에 habit 열쇠가 있거나 공통 버릇이 안 나옴")

	# ② 두 상대의 모든 단에서 habits의 원소가 1단과 같은 자원이다(버릇은 단과 따로 한 벌)
	for path: String in [SERAFINA_PATH, GUGLIELMO_PATH]:
		var opp := load(path) as OpponentData
		for tier in opp.tier_count():
			var at := opp.at_tier(tier)
			var same := at.habits.size() == opp.habits.size()
			for i in mini(at.habits.size(), opp.habits.size()):
				same = same and at.habits[i] == opp.habits[i]
			_expect(errs, same, "② %s %d단의 habits가 1단과 같은 자원이 아님" % [opp.display_name, tier + 1])

	# ③ 팔 둔함이 선 예비 동작이 2.6의 바닥 위다
	var weapon: WeaponData = _h._weapon(60.0, 9.0, 0.45)
	var dive_r := _react("파고듦", 1.2, 1.0, true)
	for case: Array in [["파고들기", HabitData.Trigger.WHIFFED, dive_r, false], ["밀치기", HabitData.Trigger.CLOSE_TELLS, shove_r, true]]:
		var o := _opp(_habits([_habit(case[1], 2, case[2])]))
		o.part_effects = load(PART_EFFECTS_PATH) as PartEffectData
		var rng := RandomNumberGenerator.new()
		rng.seed = 1
		var b := OpponentBrain.new(o, rng)
		b.slow_tells_left = 1
		b.whiff_count = 2
		b.close_tells = 2
		b.start_tell(0.0, case[3])
		_expect(errs, b.current_is_habit and b.pattern_slowed, "③ %s: 둔한 예비의 반응이 안 나옴" % case[0])
		_expect(errs, b.tell_duration - weapon.step_time >= FLOOR - EPS, "③ %s: 둔한 예비 %.2f초가 바닥(물러설 여유 %.1f) 아래" % [case[0], b.tell_duration, FLOOR])
	return _result(errs)


# ================================================================ T343 — 데이터 (C2)

const OPPONENT_DIR := "res://data/opponents/opponent_0%d.tres"
const VARIANT_DIR := "res://data/commissions/variants/%s.tres"
const THRUST_COLOR := Color(1, 0.9, 0.25)
const BIG_COLOR := Color(1, 0.5, 0.1)


func t343_data() -> String:
	var errs: Array[String] = []
	var sera := load(SERAFINA_PATH) as OpponentData
	var gul := load(GUGLIELMO_PATH) as OpponentData

	# ① 제 버릇의 칸 · 반응의 칸 · 색(공통 버릇은 걷혔다 — 계획 R05b)
	for opp in [sera, gul]:
		_expect(errs, opp.habits.size() == 1, "① %s: 버릇이 하나가 아님 (%d개)" % [opp.display_name, opp.habits.size()])
	if sera.habits.size() == 1:
		var h := sera.habits[0]
		var r := h.response
		_expect(errs, h.trigger == HabitData.Trigger.WHIFFED and h.count == 1 and r.dive and not r.shove and not r.signature and r.direction == DT.Direction.CENTER,
			"① 세라피나의 둘째 버릇의 칸이 다름")
		_expect(errs, r.heights == ([0, 1, 2] as Array[int]) and is_equal_approx(r.tell_time, 1.2) and is_equal_approx(r.recovery_time, 1.0), "① 파고드는 찌르기의 높이 · 예비 · 회수가 다름")
		_expect(errs, r.pose_color.is_equal_approx(THRUST_COLOR), "① 파고드는 찌르기의 색이 기본 찌르기 색이 아님")
	if gul.habits.size() == 1:
		var h := gul.habits[0]
		var r := h.response
		_expect(errs, h.trigger == HabitData.Trigger.CLOSE_TELLS and h.count == 2 and r.shove and not r.dive and not r.is_big and not r.signature and r.direction == DT.Direction.CENTER,
			"① 굴리엘모의 둘째 버릇의 칸이 다름")
		_expect(errs, r.heights == ([1] as Array[int]) and is_equal_approx(r.tell_time, 1.5) and is_equal_approx(r.recovery_time, 0.6), "① 밀치기의 높이 · 예비 · 회수가 다름")
		_expect(errs, r.pose_color.is_equal_approx(THRUST_COLOR) and not r.pose_color.is_equal_approx(BIG_COLOR), "① 밀치기의 색이 기본 찌르기 색이 아니거나 큰 공격의 색임")
	# ② 설명과 귀띔
	for opp in [sera, gul]:
		if opp.habits.size() == 1:
			_expect(errs, opp.habits[0].description != "" and opp.habits[0].response.tell_hint != "" and opp.habits[0].response.attack_name != "", "② %s: 제 버릇의 설명 · 귀띔 · 이름이 빔" % opp.display_name)

	# ③ 사연 여섯에 귀띔 낱말
	for row: Array in [["court_beehive", "물러"], ["proxy_challenge", "물러"], ["noble_ledger", "물러"], ["pair_hatter", "붙"], ["noble_baker", "붙"], ["bet_falls", "붙"]]:
		var c := load(VARIANT_DIR % row[0]) as Commission
		_expect(errs, c != null and c.dialogue.contains(row[1]) and c.dialogue.length() <= 280 and c.dialogue.count("\n") == 1,
			"③ %s: 사연에 '%s'가 없거나 280자 · 문단 둘을 넘음" % [row[0], row[1]])

	# ④ 아홉 상대 모두 버릇이 하나다 — 그 값은 T349 ①이 본다
	for n in range(1, 10):
		var o := load(OPPONENT_DIR % n) as OpponentData
		_expect(errs, o.habits.size() == 1, "④ 상대 %d의 버릇이 하나가 아님 (%d개)" % [n, o.habits.size()])

	# ⑤ 연습의 막는 법: 아홉 상대 × 모든 단에서 한도 이하, 버릇 줄은 짧은 꼴이 다 들어갈 때만 선다(잰 같음 — 데이터가 바뀌어도 참이다. 계획 R05b)
	for n in range(1, 10):
		var opp := load(OPPONENT_DIR % n) as OpponentData
		for tier in opp.tier_count():
			var at := opp.at_tier(tier)
			var text := SelectScript.help_text(at, at.attacks)
			var plain := at.duplicate() as OpponentData
			plain.habits = _habits([])
			var plain_text := SelectScript.help_text(plain, plain.attacks)
			var shorts := plain_text
			for habit: HabitData in at.habits:
				if habit != null and habit.response != null:
					shorts += "\n버릇 — " + habit.response.attack_name
			var has_line := text.contains("버릇 —")
			_expect(errs, SelectScript.help_lines(text) <= SelectScript.HELP_LINES, "⑤ 상대 %d %d단: %d줄 (한도 %d)" % [n, tier + 1, SelectScript.help_lines(text), SelectScript.HELP_LINES])
			_expect(errs, has_line == (shorts != plain_text and SelectScript.help_lines(shorts) <= SelectScript.HELP_LINES),
				"⑤ 상대 %d %d단: 버릇 줄 %s (바탕 %d줄 · 짧은 꼴을 다 더하면 %d줄)" % [n, tier + 1, has_line, SelectScript.help_lines(plain_text), SelectScript.help_lines(shorts)])

	# ⑥ 반응의 예비 동작의 글: 첫 줄에 반응의 이름, 귀띔
	for case: Array in [[SERAFINA_PATH, 1, false, ["물러섰다", "멀리 물러서거나 막아라"]], [SERAFINA_PATH, 1, true, ["물러섰다", "막아라"]],
			[GUGLIELMO_PATH, 2, true, ["붙었다 — 빠져라"]]]:
		var opp := load(case[0]) as OpponentData
		if opp.habits.is_empty():
			continue
		var react := opp.habits[0].response
		var core: DuelCore = _h._make_core(opp, 1, [], false, _h._weapon(60.0, 9.0, 0.45))
		core.brain.current_attack = react
		core.brain.pattern_root = react
		var heights: Array[int] = [react.heights[0]]
		core.brain.strike_heights = heights
		core.brain.state = DT.OpponentState.TELL
		var texts := OpponentView.tell_texts(core, case[2])
		_expect(errs, texts[0].begins_with(react.attack_name), "⑥ 첫 줄이 반응의 이름이 아님: %s" % texts[0])
		for piece: String in case[3]:
			_expect(errs, texts[1].contains(piece), "⑥ 귀띔에 '%s'가 없음: %s" % [piece, texts[1]])
		if case[2] and react.dive:
			_expect(errs, texts[1].ends_with("막아라") and not texts[1].contains("멀리"), "⑥ 밀착에서 시작한 파고들기의 귀띔 끝이 '막아라'가 아님: %s" % texts[1])
	return _result(errs)


# ================================================================ T349 — 데이터 (계획 R05b C2)

const CUT_COLOR := Color(1, 0.75, 0.2)
## 상대 번호 → 그 상대의 의뢰 첫 문단에 있어야 할 낱말(결정 1957). 09 멧돼지는 "뺌" — 몰이 의뢰는 버릇이 아니라 맞받음을 귀띔한다(1654). 10 바스티아노의 버릇은 바르톨로의 것이다.
## 표에 없는 상대의 의뢰는 실패다 — 새 상대를 넣는 계획이 줄을 더한다(결정 1969).
const HINT_WORDS := {1: "막히면", 2: "다리", 3: "스치", 4: "물러", 5: "꾸짖", 6: "챙", 7: "붙", 8: "빗금", 9: "뺌", 10: "막히면", 11: "고쳐 쓰", 12: "첫 장", 13: "되묻", 14: "옛 상처", 15: "다시 든", 16: "한 걸음", 17: "받아친", 18: "내리찍", 19: "끝을 청", 20: "한 바퀴"}
## 공통 버릇의 귀띔("크게 휘두")이 남아 있으면 안 되는 상대(결정 1969 — 05 · 06 · 08은 처음부터 없었고 아델레의 "크게 휘두를 땐"은 가방의 큰 베기를 말한다).
const NO_COMMON_HINT := [2, 3, 4, 7]
const SCHEDULE_PATH := "res://data/day_schedule.tres"
const STORY_DIR := "res://data/commissions"


func _raised_cards(list_in: Array) -> int:
	var n := 0
	for atk: AttackData in list_in:
		if atk.needs_raised_guard:
			n += 1
	return n


## 큰 베기(is_big · needs_raised_guard)의 장 수. 버릇의 올려 막기 찌르기(is_big 거짓)는 세지 않는다(결정 1968).
func _big_cards(list_in: Array) -> int:
	var n := 0
	for atk: AttackData in list_in:
		if atk.is_big and atk.needs_raised_guard:
			n += 1
	return n


func _opponent_number(opp: OpponentData) -> int:
	if opp == null:
		return 0
	for n in range(1, 21):
		if opp.resource_path == "res://data/opponents/opponent_%02d.tres" % n:
			return n
	return 0


## 이야기 열쇠 의뢰의 경로 → 그 장. 열쇠의 사연은 한 문단이고 갈래 문단을 붙여 StoryText의 한도 안이어야 한다.
func _key_chapters(schedule: DaySchedule) -> Dictionary:
	var out := {}
	for chapter in schedule.chapters:
		for tale in schedule.tales:
			if tale != null and tale.id == chapter.key_tale and tale.commission != null:
				out[tale.commission.resource_path] = chapter
	return out


## 한 의뢰의 사연이 귀띔 검사를 지나는가. 문제의 글 목록(빈 목록이 통과).
func _hint_problems(c: Commission, keys: Dictionary) -> Array[String]:
	var out: Array[String] = []
	var n := _opponent_number(c.opponent)
	if n == 0 or not HINT_WORDS.has(n):
		out.append("표에 줄이 없다")
		return out
	var paragraphs := c.dialogue.split("\n")
	if keys.has(c.resource_path):
		var chapter := keys[c.resource_path] as StoryChapter
		if paragraphs.size() != 1:
			out.append("열쇠의 사연은 한 문단이어야 한다 (%d)" % paragraphs.size())
		var extras: Array[String] = []
		for branch in chapter.branches:
			extras.append(branch.paragraph)
		for text in chapter.retry_paragraphs:
			extras.append(text)
		for text in extras:
			var joined := StoryText.compose_dialogue(c.dialogue, text)
			if joined.length() > StoryText.DIALOGUE_MAX:
				out.append("갈래 문단을 붙이면 %d자 (한도 %d)" % [joined.length(), StoryText.DIALOGUE_MAX])
		if c.dialogue.length() > StoryText.DIALOGUE_MAX:
			out.append("사연이 %d자" % c.dialogue.length())
	else:
		if paragraphs.size() != 2 or c.dialogue.length() > 280:
			out.append("문단 %d · %d자 (기대 둘 · 280자 이하)" % [paragraphs.size(), c.dialogue.length()])
	if n != 9 and not paragraphs[0].contains(String(HINT_WORDS[n])):
		out.append("첫 문단에 '%s'가 없음" % HINT_WORDS[n])
	if NO_COMMON_HINT.has(n) and c.dialogue.contains("크게 휘두"):
		out.append("공통 버릇의 귀띔이 남음")
	return out


func t349_data() -> String:
	var errs: Array[String] = []
	var opps := {}
	for n in range(1, 10):
		opps[n] = load(OPPONENT_DIR % n) as OpponentData

	# ① 아홉의 버릇 (05 · 06 · 08의 값은 T355 ①)
	for n in [1, 9]:
		var o: OpponentData = opps[n]
		_expect(errs, o.habits.size() == 1 and o.habits[0].trigger == HabitData.Trigger.BLOCKED_STREAK and o.habits[0].count == 3 and not o.habits[0].reset_on_touched, "① 상대 %d의 버릇이 식히지 않는 연속 막힘 3 하나가 아님" % n)
	var agostino: OpponentData = opps[5]
	_expect(errs, agostino.habits.size() == 1 and agostino.habits[0].trigger == HabitData.Trigger.BLOCKED_STREAK and agostino.habits[0].count == 3 and agostino.habits[0].reset_on_touched,
		"① 아고스티노의 버릇이 식히는 연속 막힘 3 하나가 아님")
	for row: Array in [[6, DT.Part.SWORD_ARM, 2], [8, DT.Part.TORSO, 3]]:
		var o: OpponentData = opps[row[0]]
		_expect(errs, o.habits.size() == 1 and o.habits[0].trigger == HabitData.Trigger.GRAZED_PART and o.habits[0].part == row[1] and o.habits[0].count == row[2],
			"① 상대 %d의 버릇이 스친 부위 %d × %d 하나가 아님" % [row[0], row[1], row[2]])
	var bruno: OpponentData = opps[2]
	if bruno.habits.size() == 1:
		var h := bruno.habits[0]
		_expect(errs, h.trigger == HabitData.Trigger.GRAZED_PART and h.part == DT.Part.LEGS and h.count == 2 and h.response.chain.size() == 1, "① 브루노의 버릇이 다리 2 → 두 타격이 아님")
		var r := h.response
		_expect(errs, r.direction == DT.Direction.LEFT and r.heights == _ints([DT.Height.LOW]) and (r.chain[0] as AttackData).direction == DT.Direction.LEFT \
				and (r.chain[0] as AttackData).heights == _ints([DT.Height.HIGH]), "① 치켜 올리기의 칸이 왼 하단 → 왼 상단이 아님")
		_expect(errs, is_equal_approx(r.tell_time, 1.0) and is_equal_approx((r.chain[0] as AttackData).tell_time, 0.7) and is_equal_approx(r.recovery_time, 0.9), "① 치켜 올리기의 예비 · 타격 사이 · 회수가 다름")
	var lorenzo: OpponentData = opps[3]
	if lorenzo.habits.size() == 1:
		var h := lorenzo.habits[0]
		_expect(errs, h.trigger == HabitData.Trigger.GRAZED_PART and h.part == -1 and h.count == 3 and h.response.dive, "① 로렌초의 버릇이 어디든 3 → 뛰어들기가 아님")
		var r := h.response
		_expect(errs, r.heights == _ints([0, 1, 2]) and is_equal_approx(r.tell_time, 1.2) and is_equal_approx(r.recovery_time, 1.6), "① 성난 뛰어들기의 높이 · 예비 · 회수가 다름")
	_expect(errs, (opps[4] as OpponentData).habits.size() == 1 and (opps[4] as OpponentData).habits[0].trigger == HabitData.Trigger.WHIFFED, "① 세라피나의 버릇이 헛치게 함 하나가 아님")
	_expect(errs, (opps[7] as OpponentData).habits.size() == 1 and (opps[7] as OpponentData).habits[0].trigger == HabitData.Trigger.CLOSE_TELLS, "① 굴리엘모의 버릇이 붙어 있음 하나가 아님")

	# ② 큰 베기: 02 · 03 · 04 · 07 · 05 · 06 · 08은 attacks와 모든 단의 목록에 한 장씩(버릇의 반응은 큰 베기가 아니다 — 05의 꾸짖는 찌르기는 올려 막기이되 is_big 거짓), 01 · 09의 목록에는 없다
	for n in [2, 3, 4, 7, 5, 6, 8]:
		var o: OpponentData = opps[n]
		_expect(errs, _big_cards(o.attacks) == 1 and _raised_cards(o.attacks) == 1, "② 상대 %d의 attacks에 큰 베기가 한 장이 아님" % n)
		for tier in o.tiers.size():
			_expect(errs, _big_cards(o.tiers[tier].attacks) == 1 and _raised_cards(o.tiers[tier].attacks) == 1, "② 상대 %d %d단의 목록에 큰 베기가 한 장이 아님" % [n, tier + 2])
		for habit: HabitData in o.habits:
			_expect(errs, not habit.response.is_big and (n == 5 or not habit.response.needs_raised_guard), "② 상대 %d의 버릇에 큰 베기가 남음" % n)
	for n in [1, 9]:
		var o: OpponentData = opps[n]
		var any_raised := _raised_cards(o.attacks) > 0
		for tier in o.tiers:
			any_raised = any_raised or _raised_cards(tier.attacks) > 0
		_expect(errs, not any_raised, "② 상대 %d의 목록에 큰 베기가 있음" % n)

	# ③ 새 반응의 색 · 고유 아님 · 설명 · 귀띔 (05의 꾸짖는 찌르기는 주황 — 올려 막기 공격의 색)
	for n in [2, 3, 5, 6, 8]:
		var h: HabitData = (opps[n] as OpponentData).habits[0]
		var r: AttackData = h.response
		var base_color: bool = r.pose_color.is_equal_approx(CUT_COLOR) or r.pose_color.is_equal_approx(THRUST_COLOR) or (n == 5 and r.pose_color.is_equal_approx(BIG_COLOR))
		_expect(errs, base_color and not r.signature and h.description != "" and r.tell_hint != "" and r.attack_name != "", "③ 상대 %d의 새 반응이 기본 색 · 비고유 · 설명 · 귀띔을 갖추지 못함" % n)

	# ④ 사연: data/commissions 아래 모든 의뢰(하위 폴더까지)를 상대별 낱말 표로 본다. 표에 없는 상대는 실패, 이야기 열쇠는 한 문단 · 갈래 문단까지 StoryText 한도
	var schedule := load(SCHEDULE_PATH) as DaySchedule
	var keys := _key_chapters(schedule)
	var all := CommissionLibrary.load_tree(STORY_DIR)
	_expect(errs, all.size() >= 30 and keys.size() >= 2, "④ 의뢰 %d · 열쇠 %d — 목록이 비었음" % [all.size(), keys.size()])
	for c in all:
		for problem in _hint_problems(c, keys):
			errs.append("④ %s: %s" % [c.resource_path.get_file(), problem])
	# 반례: 표에 없는 상대 · 낱말이 빠진 사연은 실패해야 한다
	if not all.is_empty():
		var bogus := all[0].duplicate() as Commission
		bogus.opponent = OpponentData.new()
		_expect(errs, _hint_problems(bogus, keys).has("표에 줄이 없다"), "④ 표에 없는 상대가 통과함")
		var spar := load("res://data/commissions/spar.tres") as Commission
		var worded := spar.duplicate() as Commission
		worded.dialogue = worded.dialogue.replace("꾸짖", "")
		_expect(errs, not _hint_problems(worded, keys).is_empty() and _hint_problems(spar, keys).is_empty(), "④ 낱말이 빠진 사연이 통과하거나 대련이 실패함")

	# ⑤ 새 반응의 예비 동작의 글
	for case: Array in [[2, false, ["다리를 건드렸다"]], [3, false, ["성났다", "멀리 물러서거나 막아라"]], [3, true, ["성났다", "막아라"]],
			[5, false, ["꾸짖는다"]], [6, false, ["소매를 건드렸다"]], [8, false, ["제복을 건드렸다"]]]:
		var o: OpponentData = opps[case[0]]
		var react := o.habits[0].response
		var core: DuelCore = _h._make_core(o, 1, [], false, _h._weapon(60.0, 9.0, 0.45))
		core.brain.current_attack = react
		core.brain.pattern_root = react
		var heights: Array[int] = [react.heights[0]]
		core.brain.strike_heights = heights
		core.brain.state = DT.OpponentState.TELL
		var texts := OpponentView.tell_texts(core, case[1])
		_expect(errs, texts[0].begins_with(react.attack_name), "⑤ 상대 %d: 첫 줄이 반응의 이름이 아님: %s" % [case[0], texts[0]])
		for piece: String in case[2]:
			_expect(errs, texts.size() > 1 and texts[1].contains(piece), "⑤ 상대 %d: 귀띔에 '%s'가 없음: %s" % [case[0], piece, str(texts)])
		if case[1]:
			_expect(errs, texts.size() > 1 and not texts[1].contains("멀리"), "⑤ 밀착에서 시작한 성난 뛰어들기의 귀띔에 '멀리'가 있음")

	# ⑥ 막는 법: 아홉 × 모든 단이 한도 이하이고 모두 '버릇 —' 줄이 있다(굴리엘모 2~6단 포함 — 결정 1509)
	for n in range(1, 10):
		var opp: OpponentData = opps[n]
		for tier in opp.tier_count():
			var at := opp.at_tier(tier)
			var text := SelectScript.help_text(at, at.attacks)
			_expect(errs, SelectScript.help_lines(text) <= SelectScript.HELP_LINES and text.contains("버릇 —"),
				"⑥ 상대 %d %d단: %d줄 (한도 %d) · 버릇 줄 %s" % [n, tier + 1, SelectScript.help_lines(text), SelectScript.HELP_LINES, text.contains("버릇 —")])

	# ⑦ 버릇의 길은 그 상대의 어느 길의 순서 있는 부분열도 아니다(결정 1656a)
	for n in range(1, 10):
		var opp: OpponentData = opps[n]
		for habit: HabitData in opp.habits:
			if habit.response != null and not habit.response.chain.is_empty():
				_expect(errs, not route_overlaps_own(habit.response, opp), "⑦ 상대 %d의 버릇 '%s'의 길이 그 상대의 어느 길의 부분열임" % [n, habit.response.attack_name])
	return _result(errs)


# ================================================================ T344 — 화면

func t344_screen() -> String:
	var errs: Array[String] = []
	var dive_r := _react("파고듦", 1.2, 1.0, true)
	var shove_r := _react("밀침", 1.5, 0.75, false, true)
	var big_r := _react("큰 베기", 1.1, 1.4, false, false, true)

	# ① 막는 법: 갈아 끼운 사본에 "버릇 —" 줄이 서고 한도 이하, 공통 버릇만인 사본에도 선다(결정 1660)
	var short_desc := "짧은 설명"
	var long_desc := "아주 긴 설명이 한 줄을 넘어서 두 줄이 되고 세 줄이 되도록 이어지는 글이다 — " + "더 길게 이어 붙여서 한 줄의 폭을 확실히 넘긴다 ".repeat(6)
	var base := _opp(_habits([]))
	var with_new := _opp(_habits([_habit(HabitData.Trigger.WHIFFED, 2, dive_r, short_desc), _habit(HabitData.Trigger.CLOSE_TELLS, 2, shove_r, short_desc)]))
	var common_only := _opp(_habits([_habit(HabitData.Trigger.BLOCKED_STREAK, 3, big_r, short_desc)]))
	var text_new := SelectScript.help_text(with_new, with_new.attacks)
	_expect(errs, text_new.contains("버릇 — %s" % short_desc) and SelectScript.help_lines(text_new) <= SelectScript.HELP_LINES,
		"① 새 트리거의 사본에 버릇 줄이 없거나 한도를 넘음 (%d줄 · 한도 %d)" % [SelectScript.help_lines(text_new), SelectScript.HELP_LINES])
	var text_common := SelectScript.help_text(common_only, common_only.attacks)
	var text_base := SelectScript.help_text(base, base.attacks)
	_expect(errs, text_common.contains("버릇 — %s" % short_desc), "① 공통 버릇만인 사본에도 버릇 줄이 서야 함")
	_expect(errs, text_common == text_base + "\n버릇 — %s" % short_desc, "① 공통 버릇만인 사본의 글이 버릇 없는 사본과 그 한 줄만 달라야 함")
	# 길이에 따라 긴 꼴 → 짧은 꼴 → 뺌. 굴리엘모의 1~2단의 갈아 끼운 사본으로 본다.
	var guglielmo := load(GUGLIELMO_PATH) as OpponentData
	for tier in 2:
		var t := guglielmo.at_tier(tier).duplicate() as OpponentData
		t.habits = _habits([_habit(HabitData.Trigger.CLOSE_TELLS, 2, shove_r, long_desc)])
		var plain_t := t.duplicate() as OpponentData
		plain_t.habits = _habits([])
		var plain_text := SelectScript.help_text(plain_t, plain_t.attacks)
		var base_lines := SelectScript.help_lines(plain_text)
		var text := SelectScript.help_text(t, t.attacks)
		var long_fits := SelectScript.help_lines(plain_text + "\n버릇 — " + long_desc) <= SelectScript.HELP_LINES
		var short_fits := SelectScript.help_lines(plain_text + "\n버릇 — " + shove_r.attack_name) <= SelectScript.HELP_LINES
		_expect(errs, SelectScript.help_lines(text) <= SelectScript.HELP_LINES, "① 굴리엘모 %d단 사본이 한도를 넘음 (%d줄)" % [tier + 1, SelectScript.help_lines(text)])
		if long_fits:
			_expect(errs, text.contains("버릇 — " + long_desc), "① %d단: 긴 꼴이 들어가는데 안 섬" % (tier + 1))
		elif short_fits:
			_expect(errs, text.contains("버릇 — %s" % shove_r.attack_name) and not text.contains(long_desc), "① %d단: 긴 꼴이 넘치는데 짧은 꼴로 안 바뀜 (바탕 %d줄)" % [tier + 1, base_lines])
		else:
			_expect(errs, not text.contains("버릇 —") and text == plain_text, "① %d단: 이미 한도인데 버릇 줄이 섬 (바탕 %d줄)" % [tier + 1, base_lines])

	# ② 반응의 예비 동작: 첫 줄에 반응의 이름, 귀띔에 tell_hint
	var run := _whiff_run(_opp(_habits([_habit(HabitData.Trigger.WHIFFED, 2, dive_r)])), 3)
	var texts: Array[PackedStringArray] = run["texts"]
	if texts.size() < 3:
		errs.append("② 예비 동작이 셋 나오지 않음")
	else:
		_expect(errs, texts[2][0].begins_with(dive_r.attack_name), "② 첫 줄이 반응의 이름이 아님: %s" % texts[2][0])
		_expect(errs, texts[2].size() > 1 and texts[2][1].contains(dive_r.tell_hint), "② 귀띔에 tell_hint가 없음: %s" % str(texts[2]))

	# ③ 결투 기록의 SHOVE 줄이 by에 따라 갈린다
	var hud := DuelHud.new()
	var pushed := hud._describe({"type": DuelRecord.SHOVE, "by": "shove"})
	var tangled := hud._describe({"type": DuelRecord.SHOVE})
	hud.free()
	_expect(errs, pushed.contains("밀쳐졌다") and not pushed.contains("엉켜"), "③ 밀치기의 줄: %s" % pushed)
	_expect(errs, tangled == "칼이 엉켜 밀려났다 — 그동안 막을 수 없다", "③ 엉킴의 줄이 지금 꼴이 아님: %s" % tangled)
	return _result(errs)


# ================================================================ T346~T348 — 스친 부위 (계획 R05b C1)

func _grazed(count: int, part: int, response: AttackData, description := "") -> HabitData:
	var habit := _habit(HabitData.Trigger.GRAZED_PART, count, response, description)
	habit.part = part
	return habit


## 자세가 넉넉해 스침으로 무너지지 않는 뇌.
func _wide_brain(habits: Array[HabitData], seed_value := 1) -> OpponentBrain:
	var o := _opp(habits)
	o.posture_max = 20
	var rng := RandomNumberGenerator.new()
	rng.seed = seed_value
	return OpponentBrain.new(o, rng)


## 왼 하단 → 왼 상단의 두 번 베기(치켜 올리기의 꼴). 값은 테스트가 적는다.
func _raise_route(second_dir := DT.Direction.LEFT, second_height := DT.Height.HIGH) -> AttackData:
	var root := _react("치켜 올리기", 1.0, 0.9)
	root.direction = DT.Direction.LEFT
	root.heights = _ints([DT.Height.LOW])
	var step := _react("치켜 올리기 둘째", 0.7, 0.0)
	step.direction = second_dir
	step.heights = _ints([second_height])
	var chain: Array[Resource] = []
	chain.append(step)
	root.chain = chain
	return root


func _ints(list_in: Array) -> Array[int]:
	var out: Array[int] = []
	for v in list_in:
		out.append(int(v))
	return out


func t346_grazed_count() -> String:
	var errs: Array[String] = []
	var chain_r := _raise_route()
	var dive_r := _react("성난 뛰어들기", 1.2, 1.6, true)
	var big_r := _react("큰 베기", 1.1, 1.4, false, false, true)
	var shove_r := _react("밀침", 1.5, 0.75, false, true)

	# ① 다리 2: 다리 스침 둘 뒤 다음 예비 동작이 반응, 셈 0
	var b := _wide_brain(_habits([_grazed(2, DT.Part.LEGS, chain_r)]))
	b.on_grazed(1.0, 1, DT.Part.LEGS)
	b.start_tell(2.0, false)
	_expect(errs, not b.current_is_habit and b.graze_count == 1, "① 스침 하나 뒤에 반응이 나옴 (셈 %d)" % b.graze_count)
	b.resolve_strike(3.0, R.WHIFF)
	b.on_grazed(4.0, 1, DT.Part.LEGS)
	_expect(errs, b.graze_count == 2, "① 다리 스침 둘 뒤 셈 %d (기대 2 — 쌓임)" % b.graze_count)
	b.start_tell(5.0, false)
	_expect(errs, b.current_attack == chain_r and b.current_is_habit and b.current_habit_key == &"grazed" and b.graze_count == 0,
		"① 셋째 예비 동작이 반응이 아님: %s 셈 %d 열쇠 %s" % [b.current_attack.attack_name, b.graze_count, b.current_habit_key])

	# ② 다른 부위 · 막힘 · 패리는 세지 않는다
	var o2 := _wide_brain(_habits([_grazed(2, DT.Part.LEGS, chain_r)]))
	for part: int in [DT.Part.HEAD, DT.Part.TORSO, DT.Part.SWORD_ARM, DT.Part.SWORD_HAND]:
		o2.on_grazed(1.0, 1, part)
	_expect(errs, o2.graze_count == 0, "② 다리가 아닌 부위가 셈에 듦: %d" % o2.graze_count)
	for result: int in [R.BLOCKED, R.PARRIED]:
		o2.start_tell(2.0, false)
		o2.resolve_strike(3.0, result)
	_expect(errs, o2.graze_count == 0, "② 막힘 · 패리가 셈에 듦: %d" % o2.graze_count)

	# ③ 버릇의 부위 −1은 인자로 넘긴 어느 부위(0 이상)든 센다
	var any := _wide_brain(_habits([_grazed(3, -1, dive_r)]))
	for part: int in [DT.Part.HEAD, DT.Part.TORSO, DT.Part.LEGS]:
		any.on_grazed(1.0, 1, part)
	_expect(errs, any.graze_count == 3, "③ 어느 부위든 세는 버릇의 셈 %d (기대 3)" % any.graze_count)
	any.start_tell(2.0, false)
	_expect(errs, any.current_attack == dive_r and any.current_habit_key == &"grazed", "③ 셋 뒤 반응이 안 나옴")

	# ④ 스침으로 무너져도 그 스침을 세고, 무너짐 뒤에도 셈이 남는다
	var o4 := _opp(_habits([_grazed(3, DT.Part.LEGS, chain_r)]))
	o4.posture_max = 2
	var rng4 := RandomNumberGenerator.new()
	rng4.seed = 1
	var c := OpponentBrain.new(o4, rng4)
	c.on_grazed(1.0, 1, DT.Part.LEGS)
	var collapsed := c.on_grazed(2.0, 1, DT.Part.LEGS)
	_expect(errs, collapsed and c.state == DT.OpponentState.STAGGER and c.graze_count == 2, "④ 무너뜨린 스침이 셈에 안 듦 또는 무너지지 않음 (셈 %d)" % c.graze_count)
	c.end_stagger(5.0)
	_expect(errs, c.graze_count == 2, "④ 무너짐이 셈을 지움: %d" % c.graze_count)

	# ⑤ 반응을 고른 _choose_attack이 rng.state를 바꾸지 않는다
	var r5 := _wide_brain(_habits([_grazed(1, DT.Part.LEGS, chain_r)]))
	r5.on_grazed(1.0, 1, DT.Part.LEGS)
	var before := r5.rng.state
	r5._choose_attack(false)
	_expect(errs, r5.current_is_habit and r5.rng.state == before, "⑤ 스친 부위 반응이 난수를 부름")

	# ⑥ 부위 모름(끝 인자 없음 = −1)은 버릇의 부위가 다리여도 −1이어도 세지 않는다(결정 1669)
	for habit_part: int in [DT.Part.LEGS, -1]:
		var o6 := _wide_brain(_habits([_grazed(1, habit_part, chain_r)]))
		o6.on_grazed(1.0, 1)
		o6.on_grazed(2.0)
		_expect(errs, o6.graze_count == 0, "⑥ 부위 모름이 셈에 듦 (버릇 부위 %d · 셈 %d)" % [habit_part, o6.graze_count])

	# ⑦ 다른 트리거 셋의 셈 · 반응은 그대로
	var o7 := _wide_brain(_habits([_habit(HabitData.Trigger.BLOCKED_STREAK, 3, big_r), _habit(HabitData.Trigger.WHIFFED, 2, dive_r),
			_habit(HabitData.Trigger.CLOSE_TELLS, 2, shove_r), _grazed(2, DT.Part.LEGS, chain_r)]))
	o7.on_grazed(1.0, 1, DT.Part.LEGS)
	o7.on_grazed(2.0, 1, DT.Part.LEGS)
	_expect(errs, o7.whiff_count == 0 and o7.close_tells == 0 and o7.blocked_streak == 0 and o7.graze_count == 2, "⑦ 스침이 다른 셈을 건드림")
	o7.blocked_streak = 3
	o7.start_tell(3.0, false)
	_expect(errs, o7.current_attack == big_r and o7.current_habit_key == &"" and o7.graze_count == 2, "⑦ 앞의 버릇이 먼저 나가지 않거나 뒤의 셈이 지워짐")
	o7.start_tell(6.0, false)
	_expect(errs, o7.current_attack == chain_r and o7.current_habit_key == &"grazed", "⑦ 남은 스침의 셈이 다음 예비 동작에 나가지 않음")
	return _result(errs)


## 막고 그 빈틈에 aim 높이로 치는 손으로 tells_wanted번째 예비 동작까지 돌린다. guard_fn이 없으면 늘 막는다.
## strike_of가 있으면 그 공격의 타격 판정까지 더 돌린다(결과를 보려고).
func _graze_run(opp: OpponentData, aim_height: int, tells_wanted: int, guard_fn: Variant = null, strike_of: AttackData = null, max_time := 60.0) -> Dictionary:
	opp.opening_chance = 1.0
	# 바르톨로의 찌르기는 막혀도 빈틈이 0이라 받아칠 틈이 없다 — 빈틈이 있는 단발로 갈아 끼운다.
	var gap_attack := _react("베기", 0.75, 0.8)
	var only: Array[AttackData] = [gap_attack]
	opp.attacks = only
	var core: DuelCore = _h._make_core(opp, 1, [], false, _h._weapon(60.0, 9.0, 0.45))
	var aim := [DT.Direction.CENTER, aim_height]
	var cfg := {"counter_fn": func(ev: Dictionary) -> Variant: return aim if float(ev["recovery"]) > 0.0 else null}
	if guard_fn != null:
		cfg["guard_fn"] = guard_fn
	var bot := Bot.new(core, cfg)
	var tells: Array[Dictionary] = []
	var strikes: Array[Dictionary] = []
	var on_event := func(ev: Dictionary) -> void:
		if ev["type"] == DuelRecord.TELL_START:
			tells.append(ev)
		elif ev["type"] == DuelRecord.STRIKE and strike_of != null and ev["attack"] == strike_of:
			strikes.append(ev)
	var until := func() -> bool:
		return tells.size() >= tells_wanted and (strike_of == null or not strikes.is_empty())
	var evs := _drive(core, on_event, func() -> void: bot.update(), until, max_time)
	return {"core": core, "tells": tells, "evs": evs, "strikes": strikes}


func t347_core() -> String:
	var errs: Array[String] = []
	var chain_r := _raise_route()
	var dive_r := _react("성난 뛰어들기", 1.2, 1.6, true)
	dive_r.heights = _ints([0, 1, 2])

	# ① 브루노 사본: 다리를 두 번 스치면 셋째 예비 동작이 왼 하단 → 왼 상단
	var bruno := _opp(_habits([_grazed(2, DT.Part.LEGS, chain_r)]))
	bruno.posture_max = 20
	bruno.use_heights = true
	var run1 := _graze_run(bruno, DT.Height.LOW, 3)
	var tells1: Array[Dictionary] = run1["tells"]
	if tells1.size() < 3:
		errs.append("① 예비 동작이 셋 나오지 않음 (%d)" % tells1.size())
	else:
		_expect(errs, not tells1[0].has("habit") and not tells1[1].has("habit"), "① 앞의 둘에 habit 열쇠가 있음")
		_expect(errs, tells1[2]["attack"] == chain_r and tells1[2]["is_habit"] and tells1[2].get("habit", &"") == &"grazed",
			"① 셋째가 치켜 올리기가 아님: %s %s" % [(tells1[2]["attack"] as AttackData).attack_name, str(tells1[2].get("habit"))])
		_expect(errs, tells1[2]["heights"] == [DT.Height.LOW, DT.Height.HIGH], "① 번호 고리의 높이가 하단 → 상단이 아님: %s" % str(tells1[2]["heights"]))

	# ② 몸통을 스쳐서는 서지 않는다
	var torso := _opp(_habits([_grazed(2, DT.Part.LEGS, chain_r)]))
	torso.posture_max = 20
	var run2 := _graze_run(torso, DT.Height.MID, 5)
	var any_habit := false
	for ev in run2["tells"] as Array[Dictionary]:
		any_habit = any_habit or ev.has("habit") or bool(ev["is_habit"])
	_expect(errs, (run2["tells"] as Array).size() == 5 and not any_habit, "② 몸통 스침이 반응을 불렀다 (예비 %d개)" % (run2["tells"] as Array).size())

	# ③ 로렌초 사본: 어디든 세 번 스치면 성난 뛰어들기 — 물러서면 헛치고, 막으면 밀착
	for retreat in [true, false]:
		var lorenzo := _opp(_habits([_grazed(3, -1, dive_r)]))
		lorenzo.posture_max = 20
		var guard_fn := func(a: AttackData, _i: int) -> StringName: return &"retreat" if (retreat and a.dive) else &"hold"
		var run3 := _graze_run(lorenzo, DT.Height.MID, 4, guard_fn, dive_r)
		var tells3: Array[Dictionary] = run3["tells"]
		if tells3.size() < 4:
			errs.append("③ 예비 동작이 넷 나오지 않음 (%d · 물러섬 %s)" % [tells3.size(), retreat])
			continue
		_expect(errs, tells3[3]["attack"] == dive_r and tells3[3].get("habit", &"") == &"grazed" and not tells3[2].has("habit"),
			"③ 넷째가 성난 뛰어들기가 아님 (물러섬 %s)" % retreat)
		var strikes3: Array[Dictionary] = run3["strikes"]
		if strikes3.is_empty():
			errs.append("③ 성난 뛰어들기의 타격이 안 나옴 (물러섬 %s)" % retreat)
		else:
			var want := int(R.WHIFF) if retreat else int(R.BLOCKED)
			_expect(errs, int(strikes3[0]["result"]) == want, "③ 성난 뛰어들기의 결과 %s (기대 %s · 물러섬 %s)" % [strikes3[0]["result"], want, retreat])

	# ④ 버릇이 하나(스친 부위)뿐인 사본에서 연속 막힘이 아무것도 부르지 않는다
	var only := _opp(_habits([_grazed(2, DT.Part.LEGS, chain_r)]))
	only.posture_max = 20
	var run4 := _graze_run(only, DT.Height.MID, 6, null)
	var called := false
	for ev in run4["tells"] as Array[Dictionary]:
		called = called or bool(ev["is_habit"])
	_expect(errs, not called, "④ 연속 막힘이 버릇 반응을 불렀다")

	# ⑤ 부분열 셈의 반례: (왼 하단 → 오 하단)은 바닥 휩쓸기의 부분열이고 (왼 하단 → 왼 상단)은 아니다
	var sweep_low := _react("바닥 휩쓸기", 0.6, 0.0)
	sweep_low.direction = DT.Direction.LEFT
	sweep_low.heights = _ints([DT.Height.LOW])
	sweep_low.sweep = true
	var steps: Array[Resource] = []
	for dir: int in [DT.Direction.CENTER, DT.Direction.RIGHT]:
		var s := _react("바닥 휩쓸기", 0.6, 0.0)
		s.direction = dir
		s.heights = _ints([DT.Height.LOW])
		steps.append(s)
	sweep_low.chain = steps
	var own := _opp(_habits([]))
	var own_attacks: Array[AttackData] = [sweep_low]
	own.attacks = own_attacks
	var cross := _raise_route(DT.Direction.RIGHT, DT.Height.LOW)
	_expect(errs, route_is_subsequence(cross, sweep_low), "⑤ (왼 하단 → 오 하단)을 바닥 휩쓸기의 부분열로 못 잡음")
	_expect(errs, not route_is_subsequence(chain_r, sweep_low), "⑤ (왼 하단 → 왼 상단)을 부분열로 잡음")
	_expect(errs, route_overlaps_own(cross, own) and not route_overlaps_own(chain_r, own), "⑤ 상대의 길 목록에 견주는 함수가 어긋남")
	return _result(errs)


## 길의 칸 줄: 뿌리와 걸음마다 (방향, 높이들). 높이가 비면 어느 높이든이다.
func route_cells(route: AttackData) -> Array:
	var cells: Array = [[int(route.direction), route.heights]]
	for step: Resource in route.chain:
		var s := step as AttackData
		cells.append([int(s.direction), s.heights])
	return cells


func _cell_matches(query: Array, cell: Array) -> bool:
	if int(query[0]) != int(cell[0]):
		return false
	var qh: Array = query[1]
	var ch: Array = cell[1]
	if qh.is_empty() or ch.is_empty():
		return true
	for h in qh:
		if ch.has(h):
			return true
	return false


## 계획 R05b 1656a: query의 칸 줄이 route의 칸 줄의 순서 있는 부분열인가(높이가 여럿인 칸은 그 가운데 아무거나).
func route_is_subsequence(query: AttackData, route: AttackData) -> bool:
	var q := route_cells(query)
	var r := route_cells(route)
	var at := 0
	for cell in r:
		if at < q.size() and _cell_matches(q[at], cell):
			at += 1
	return at == q.size()


## query가 그 상대의 어느 길(attacks · 변주 · 모든 단의 목록)의 부분열이면 참.
func route_overlaps_own(query: AttackData, opp: OpponentData) -> bool:
	var lists: Array = [opp.attacks]
	for tier in opp.tiers:
		lists.append(tier.attacks)
	for list: Array in lists:
		for atk: AttackData in list:
			if route_is_subsequence(query, atk):
				return true
			for variant in atk.variants:
				if route_is_subsequence(query, variant as AttackData):
					return true
	return false


func t348_absent() -> String:
	var errs: Array[String] = []
	var big_r := _react("큰 베기", 1.1, 1.4, false, false, true)
	# ① 새 트리거가 없는 사본의 모든 TELL_START에 habit 열쇠가 없다(다리를 계속 스쳐도)
	var plain := _opp(_habits([_habit(HabitData.Trigger.BLOCKED_STREAK, 3, big_r)]))
	plain.posture_max = 20
	var run := _graze_run(plain, DT.Height.LOW, 7)
	var keyed := false
	for ev in run["tells"] as Array[Dictionary]:
		keyed = keyed or ev.has("habit")
	_expect(errs, (run["tells"] as Array).size() == 7 and not keyed, "① 새 트리거가 없는데 TELL_START에 habit 열쇠가 있음 (예비 %d개)" % (run["tells"] as Array).size())
	# ② 칸의 기본값은 −1이고 스친 부위가 아닌 버릇은 그 칸을 적지 않는다
	_expect(errs, HabitData.new().part == -1, "② HabitData.part의 기본값이 −1이 아님")
	for n in range(1, 10):
		var opp := load(OPPONENT_DIR % n) as OpponentData
		for habit: HabitData in opp.habits:
			if habit.trigger != HabitData.Trigger.GRAZED_PART:
				_expect(errs, habit.part == -1, "② 상대 %d의 버릇이 part 칸을 적음: %d" % [n, habit.part])
	return _result(errs)


# ================================================================ T350 · T351 — 막는 법 5줄 · 도구 (계획 R05b C1)

func t350_help_five() -> String:
	var errs: Array[String] = []
	_expect(errs, SelectScript.HELP_LINES == 5, "① 막는 법 한도가 5가 아님: %d" % SelectScript.HELP_LINES)
	var big_r := _react("큰 베기", 1.1, 1.4, false, false, true)
	var long_desc := "아주 긴 설명이 한 줄을 넘어서 두 줄이 되고 세 줄이 되도록 이어지는 글이다 — " + "더 길게 이어 붙여서 한 줄의 폭을 확실히 넘긴다 ".repeat(6)
	# ① 연속 막힘 버릇의 사본에도 줄이 서고(짧은 설명이 들어갈 때), 긴 꼴 → 짧은 꼴 → 뺌은 한도 5로 가른다
	var short_opp := _opp(_habits([_habit(HabitData.Trigger.BLOCKED_STREAK, 3, big_r, "짧은 설명")]))
	_expect(errs, SelectScript.help_text(short_opp, short_opp.attacks).contains("버릇 — 짧은 설명"), "① 연속 막힘 버릇의 줄이 안 섬")
	for n in range(1, 10):
		var opp := load(OPPONENT_DIR % n) as OpponentData
		for tier in opp.tier_count():
			var t := opp.at_tier(tier).duplicate() as OpponentData
			t.habits = _habits([_habit(HabitData.Trigger.BLOCKED_STREAK, 3, big_r, long_desc)])
			var plain_t := t.duplicate() as OpponentData
			plain_t.habits = _habits([])
			var plain_text := SelectScript.help_text(plain_t, plain_t.attacks)
			var text := SelectScript.help_text(t, t.attacks)
			var long_fits := SelectScript.help_lines(plain_text + "\n버릇 — " + long_desc) <= SelectScript.HELP_LINES
			var short_fits := SelectScript.help_lines(plain_text + "\n버릇 — " + big_r.attack_name) <= SelectScript.HELP_LINES
			_expect(errs, SelectScript.help_lines(text) <= SelectScript.HELP_LINES, "① 상대 %d %d단이 한도를 넘음 (%d줄)" % [n, tier + 1, SelectScript.help_lines(text)])
			if long_fits:
				_expect(errs, text.contains("버릇 — " + long_desc), "① 상대 %d %d단: 긴 꼴이 들어가는데 안 섬" % [n, tier + 1])
			elif short_fits:
				_expect(errs, text.contains("버릇 — %s" % big_r.attack_name) and not text.contains(long_desc), "① 상대 %d %d단: 짧은 꼴로 안 바뀜" % [n, tier + 1])
			else:
				_expect(errs, text == plain_text, "① 상대 %d %d단: 한도인데 버릇 줄이 섬" % [n, tier + 1])
	return _result(errs)


func t351_tools() -> String:
	var errs: Array[String] = []
	var stats := FileAccess.get_file_as_string("res://tests/duel_stats.gd")
	_expect(errs, stats.contains("\"grazed\": 0") and stats.contains("_hab[\"grazed\"]"), "① habit, 줄에 grazed 칸이 없음")
	_expect(errs, stats.contains("--habits"), "② -Habits를 줄 때만 서는 줄이라는 문이 없어짐")
	for path: String in ["res://tests/run_duel_stats.ps1", "res://tests/run_feel_shots.ps1"]:
		var bytes := FileAccess.get_file_as_bytes(path)
		var ascii := true
		for b in bytes:
			if b > 127:
				ascii = false
				break
		_expect(errs, ascii, "③ %s에 ASCII 밖 글자가 있음" % path)
	_expect(errs, FileAccess.get_file_as_string("res://tests/run_duel_stats.ps1").contains("plan R05b"), "④ 러너 머리에 plan R05b 줄이 없음")
	_expect(errs, FileAccess.get_file_as_string("res://tests/run_feel_shots.ps1").contains("J = 4"), "⑤ 찍기 러너에 묶음 J의 수가 없음")
	return _result(errs)


# ================================================================ T345 — 봇 칸

func t345_bot() -> String:
	var errs: Array[String] = []
	var shove_r := _react("밀침", 1.5, 0.75, false, true)
	var close_habit := _habits([_habit(HabitData.Trigger.CLOSE_TELLS, 2, shove_r)])
	var hold := func(_a: AttackData, _i: int) -> StringName: return &"hold"

	# shove_step: 밀치기의 예비가 밀착에서 시작하면 S로 한 칸 빠지고 그 타격을 막는다 / 안 주면 밀려난다
	for stepping in [true, false]:
		var core: DuelCore = _h._make_core(_opp(close_habit), 1, [], false, _h._weapon(60.0, 9.0, 0.45))
		var cfg := {"guard_fn": hold, "want_distance": DT.Distance.CLOSE}
		if stepping:
			cfg["shove_step"] = true
		var bot := Bot.new(core, cfg)
		var got := {}
		core.event.connect(func(ev: Dictionary) -> void:
			if ev["type"] == DuelRecord.STRIKE and ev["attack"] == shove_r:
				got["strike"] = ev)
		while not core.ended and core.time < 20.0 and got.is_empty():
			core.tick(DELTA)
			bot.update()
		_unhook(core)
		var strike: Dictionary = got.get("strike", {})
		var steps_out := 0
		for ev in core.record.of_type(DuelRecord.STEP_START):
			if int(ev["target"]) == DT.Distance.ENGAGE and float(ev["t"]) > 1.0:
				steps_out += 1
		if strike.is_empty():
			errs.append("shove_step %s: 반응의 타격이 안 나옴" % stepping)
		elif stepping:
			_expect(errs, not strike.has("shove") and strike["result"] == R.BLOCKED and float(strike["recovery"]) > 0.0 and steps_out == 1,
				"shove_step 참: 빠져서 받지 못함 (shove %s · 결과 %s · 회수 %s · 빠짐 %d)" % [strike.get("shove"), strike["result"], strike["recovery"], steps_out])
		else:
			_expect(errs, strike.get("shove", false) == true and steps_out == 0, "shove_step 없음: 밀쳐지지 않았거나 빠짐 (%s · %d)" % [strike.get("shove"), steps_out])

	# 들락날락 봇은 밀쳐진 STRIKE 뒤에 걸음을 예약하지 않는다(밀착 · 게이지 문턱 0이라 거르지 않으면 -1 걸음이 선다)
	var core2: DuelCore = _h._make_core(_opp(close_habit), 1, [], false, _h._weapon(60.0, 9.0, 0.45))
	var bot2 := Bot.new(core2, {"guard_fn": hold, "want_distance": DT.Distance.CLOSE, "in_out": {"enter": -1.0, "leave": 0.0}})
	var seen := {"shoved": false, "pending": -1}
	core2.event.connect(func(ev: Dictionary) -> void:
		if ev["type"] == DuelRecord.STRIKE and ev.get("shove", false):
			seen["shoved"] = true
			seen["pending"] = bot2._pending_steps.size())
	while not core2.ended and core2.time < 20.0 and not seen["shoved"]:
		core2.tick(DELTA)
		bot2.update()
	_unhook(core2)
	_expect(errs, seen["shoved"] and seen["pending"] == 0, "밀쳐진 STRIKE 뒤에 들락날락이 걸음을 예약함 (밀쳐짐 %s · 예약 %s)" % [seen["shoved"], seen["pending"]])
	return _result(errs)


# ================================================================ T352~T354 — 식히는 연속 막힘 (계획 R05c C1)

## 연속 막힘 버릇. reset_on_touched를 테스트가 직접 적는다(결정 1950).
func _cooling(count: int, response: AttackData, reset := true) -> HabitData:
	var habit := _habit(HabitData.Trigger.BLOCKED_STREAK, count, response)
	habit.reset_on_touched = reset
	return habit


## 가운데 중단 올려 막기 찌르기. 큰 공격이 아니다(결정 1951).
func _scold_react() -> AttackData:
	var a := _react("꾸짖는 찌르기", 1.1, 1.2)
	a.needs_raised_guard = true
	return a


## 예비 하나를 열고 결과로 닫는다(뇌만).
func _tell_and_resolve(b: OpponentBrain, now: float, result: int, braced := false) -> void:
	b.start_tell(now, false)
	b.resolve_strike(now + 0.5, result, braced)


func t352_cooling() -> String:
	var errs: Array[String] = []
	var react := _scold_react()

	# ① 막힘 둘 → 스침 → 막힘 셋: 스침이 셈을 0으로 해서 셋째 막힘 뒤에야 반응
	var b := _wide_brain(_habits([_cooling(3, react)]))
	_tell_and_resolve(b, 0.0, R.BLOCKED)
	_tell_and_resolve(b, 2.0, R.BLOCKED)
	_expect(errs, b.blocked_streak == 2, "① 막힘 둘 뒤 셈 %d" % b.blocked_streak)
	b.on_grazed(4.0, 1, DT.Part.TORSO)
	_expect(errs, b.blocked_streak == 0, "① 스침 뒤 셈 %d (기대 0)" % b.blocked_streak)
	_tell_and_resolve(b, 5.0, R.BLOCKED)
	_tell_and_resolve(b, 7.0, R.BLOCKED)
	b.start_tell(9.0, false)
	_expect(errs, not b.current_is_habit and b.blocked_streak == 2, "① 스침 뒤 막힘 둘인데 반응이 나옴")
	b.resolve_strike(9.5, R.BLOCKED)
	b.start_tell(11.0, false)
	_expect(errs, b.current_attack == react and b.current_is_habit and b.current_habit_key == &"" and b.blocked_streak == 0,
		"① 스침 뒤 막힘 셋의 다음 예비가 반응이 아님 (셈 %d)" % b.blocked_streak)

	# ② 패리 · 버티기도 막힘으로 센다
	var p := _wide_brain(_habits([_cooling(3, react)]))
	_tell_and_resolve(p, 0.0, R.BLOCKED)
	_tell_and_resolve(p, 2.0, R.PARRIED)
	_tell_and_resolve(p, 4.0, R.BLOCKED, true)
	_expect(errs, p.blocked_streak == 3, "② 막힘 · 패리 · 버티기 셋 뒤 셈 %d" % p.blocked_streak)
	p.start_tell(6.0, false)
	_expect(errs, p.current_attack == react, "② 셋 뒤 반응이 아님")

	# ③ 내가 맞으면 0, 무너지면 0
	var hit := _wide_brain(_habits([_cooling(3, react)]))
	for result: int in [R.GRAZE, R.HIT]:
		_tell_and_resolve(hit, 0.0, R.BLOCKED)
		_tell_and_resolve(hit, 2.0, R.BLOCKED)
		_tell_and_resolve(hit, 4.0, result)
		_expect(errs, hit.blocked_streak == 0, "③ 내가 맞은 뒤(결과 %d) 셈 %d (기대 0)" % [result, hit.blocked_streak])
	var down := _brain(_habits([_cooling(3, react)]))
	down.blocked_streak = 2
	_expect(errs, down.on_grazed(5.0, down.posture) and down.blocked_streak == 0, "③ 무너짐 뒤 셈이 0이 아님")

	# ④ 반응은 셈을 올리지 않는다: 반응 뒤 셋이 다시 쌓여야 한다
	var c := _wide_brain(_habits([_cooling(3, react)]))
	c.blocked_streak = 3
	c.start_tell(0.0, false)
	_expect(errs, c.current_attack == react, "④ 반응이 안 나옴")
	c.resolve_strike(0.5, R.BLOCKED)
	_expect(errs, c.blocked_streak == 0, "④ 반응이 막혀 셈이 올랐다: %d" % c.blocked_streak)
	_tell_and_resolve(c, 2.0, R.BLOCKED)
	_tell_and_resolve(c, 4.0, R.BLOCKED)
	c.start_tell(6.0, false)
	_expect(errs, not c.current_is_habit, "④ 반응 뒤 막힘 둘에 반응이 또 나옴")
	c.resolve_strike(6.5, R.BLOCKED)
	c.start_tell(8.0, false)
	_expect(errs, c.current_attack == react, "④ 반응 뒤 막힘 셋에 반응이 안 나옴")

	# ⑤ reset_on_touched 거짓이면 스침 뒤에도 셋째 막힘에서 반응(지금의 공통 버릇)
	var keep := _wide_brain(_habits([_cooling(3, react, false)]))
	_tell_and_resolve(keep, 0.0, R.BLOCKED)
	_tell_and_resolve(keep, 2.0, R.BLOCKED)
	keep.on_grazed(4.0, 1, DT.Part.TORSO)
	_expect(errs, keep.blocked_streak == 2, "⑤ 식히지 않는 버릇의 셈이 스침에 지워짐: %d" % keep.blocked_streak)
	_tell_and_resolve(keep, 5.0, R.BLOCKED)
	keep.start_tell(7.0, false)
	_expect(errs, keep.current_attack == react, "⑤ 식히지 않는 버릇이 스침 뒤 셋째 막힘에서 안 나옴")

	# ⑥ 반응을 고른 _choose_attack이 rng.state를 바꾸지 않는다
	var r6 := _wide_brain(_habits([_cooling(3, react)]))
	r6.blocked_streak = 3
	var before := r6.rng.state
	r6._choose_attack(false)
	_expect(errs, r6.current_is_habit and r6.current_attack == react and r6.rng.state == before, "⑥ 식히는 버릇의 반응이 난수를 부름")

	# ⑦ 런지의 스침도 셈을 0으로(코어가 같은 on_grazed를 부른다). 식히지 않는 사본은 그대로
	for reset in [true, false]:
		var lunge_opp: OpponentData = _h._make_opp("thrust", false, 9)
		lunge_opp.idle_time_min = 1000.0
		lunge_opp.idle_time_max = 1000.0
		lunge_opp.approach_delay = 1000.0
		lunge_opp.complacent_time = 20.0
		lunge_opp.complacent_limit = 1
		lunge_opp.habits = _habits([_cooling(3, react, reset)])
		var weapon: WeaponData = _h._weapon()
		weapon.lunge_windup = 0.5
		weapon.lunge_recover = 0.45
		var core: DuelCore = _h._make_core(lunge_opp, 1, [], false, weapon)
		core.brain.blocked_streak = 2
		while core.time < 20.1 and not core.ended:
			core.tick(DELTA)
		core.set_aim(DT.Direction.LEFT, DT.Height.MID)
		core.press_attack()
		var guard := 0
		while core.record.of_type(DuelRecord.ATTACK).is_empty() and guard < 240:
			core.tick(DELTA)
			guard += 1
		var judged := core.record.of_type(DuelRecord.ATTACK)
		if judged.is_empty() or judged[0]["result"] != DT.AttackResult.GRAZE or judged[0]["lunge"] != true:
			errs.append("⑦ 런지가 스침으로 닿지 않음 (식히기 %s)" % reset)
			continue
		var want := 0 if reset else 2
		_expect(errs, core.brain.blocked_streak == want, "⑦ 런지 스침 뒤 셈 %d (식히기 %s · 기대 %d)" % [core.brain.blocked_streak, reset, want])
	return _result(errs)


## 쥐는 손(&"keep")이나 뗐다 다시 누르는 손(&"hold") · 패리(&"parry")로 막으며 반응의 타격 판정까지 돌린다.
## 첫 예비(보통 찌르기)가 막혀 셈 1이 되면 둘째 예비가 반응이다(count 1).
func _scold_run(mode: StringName, head_big_only := true, reset := true) -> Dictionary:
	var react := _scold_react()
	var opp := _opp(_habits([_cooling(1, react, reset)]))
	opp.opening_chance = 1.0
	opp.guards_head = true
	var fx := (load(PART_EFFECTS_PATH) as PartEffectData).duplicate() as PartEffectData
	fx.head_big_only = head_big_only
	opp.part_effects = fx
	var core: DuelCore = _h._make_core(opp, 1, [], false, _h._weapon(60.0, 9.0, 0.45))
	var guard_fn := func(_a: AttackData, _i: int) -> StringName: return mode
	var bot := Bot.new(core, {"guard_fn": guard_fn})
	var ctx := {"react": react, "tell": null, "texts": PackedStringArray(), "strike": null, "pending": false}
	var evs := _drive(core, Callable(self, "_scold_event").bind(ctx), Callable(self, "_scold_update").bind(bot, core, ctx), Callable(self, "_scold_done").bind(ctx))
	return {"core": core, "ctx": ctx, "evs": evs, "react": react}


func _scold_event(ev: Dictionary, ctx: Dictionary) -> void:
	if ev["type"] == DuelRecord.TELL_START and ev["attack"] == ctx["react"]:
		ctx["tell"] = ev
		ctx["pending"] = true
	elif ev["type"] == DuelRecord.STRIKE and ev["attack"] == ctx["react"] and ctx["strike"] == null:
		ctx["strike"] = ev


## 귀띔은 이벤트가 아니라 그 다음 걸음에서 읽는다(뇌의 상태가 예비로 선 뒤).
func _scold_update(bot: Variant, core: DuelCore, ctx: Dictionary) -> void:
	bot.update()
	if ctx["pending"]:
		ctx["pending"] = false
		ctx["texts"] = OpponentView.tell_texts(core, false)


func _scold_done(ctx: Dictionary) -> bool:
	return ctx["strike"] != null


func t353_raised_reaction() -> String:
	var errs: Array[String] = []
	var hold := HoldCondition.new()

	# ① 예비 전부터 쥔 막기 → 버티기(막힘 · 회수 0 · 맞지 않음), 귀띔
	var keep := _scold_run(&"keep")
	var k_ctx: Dictionary = keep["ctx"]
	var k_core: DuelCore = keep["core"]
	if k_ctx["strike"] == null or k_ctx["tell"] == null:
		errs.append("① 반응의 예비 · 타격이 안 나옴")
	else:
		var s: Dictionary = k_ctx["strike"]
		_expect(errs, s["result"] == R.BLOCKED and s["braced"] == true and is_zero_approx(float(s["recovery"])),
			"① 쥔 막기가 버티기가 아님 (결과 %s · 버팀 %s · 회수 %s)" % [s["result"], s["braced"], s["recovery"]])
		var texts: PackedStringArray = k_ctx["texts"]
		_expect(errs, texts.size() > 1 and texts[1].contains("막기를 뗐다 다시 올려라"), "① 귀띔에 '막기를 뗐다 다시 올려라'가 없음: %s" % str(texts))
		var hurt := 0
		for ev in k_core.record.of_type(DuelRecord.STRIKE):
			if ev["result"] == R.GRAZE or ev["result"] == R.HIT:
				hurt += 1
		_expect(errs, hurt == 0, "① 쥔 막기인데 맞음 %d번" % hurt)
		# ④ TELL_START: is_habit 참 · habit 열쇠 없음(결정 1488)
		var t: Dictionary = k_ctx["tell"]
		_expect(errs, t["is_habit"] == true and not t.has("habit"), "④ 연속 막힘 반응의 TELL_START가 is_habit 참 · habit 열쇠 없음이 아님: %s" % str(t))

	# ② 예비 뒤에 다시 누른 막기 → 열림. 머리는 큰 공격 뒤에만(head_big_only) — 이 반응은 큰 공격이 아니라 닫힌 채
	var raise := _scold_run(&"hold", true)
	var r_ctx: Dictionary = raise["ctx"]
	var r_core: DuelCore = raise["core"]
	if r_ctx["strike"] == null:
		errs.append("② 반응의 타격이 안 나옴")
	else:
		var s2: Dictionary = r_ctx["strike"]
		_expect(errs, s2["result"] == R.BLOCKED and s2["braced"] == false and is_equal_approx(float(s2["recovery"]), (raise["react"] as AttackData).recovery_time),
			"② 다시 올린 막기가 열리지 않음 (결과 %s · 버팀 %s · 회수 %s)" % [s2["result"], s2["braced"], s2["recovery"]])
		_expect(errs, not r_core.brain.big_open and not r_core.head_open_at(r_core.time), "② head_big_only인데 큰 공격이 아닌 반응의 빈틈에 머리가 열림")
		var wide := _scold_run(&"hold", false)
		var w_core: DuelCore = wide["core"]
		_expect(errs, not w_core.head_open_at(w_core.time), "② head_big_only가 아니어도 막힘(패리 아님)의 빈틈은 머리가 닫혀 있어야 함")
		var parry := _scold_run(&"parry", false)
		var p_core: DuelCore = parry["core"]
		var p_strike: Variant = (parry["ctx"] as Dictionary)["strike"]
		if p_strike == null or p_strike["result"] != R.PARRIED:
			errs.append("② 패리 사본에서 반응이 패리되지 않음: %s" % str(p_strike))
		else:
			_expect(errs, p_core.head_open_at(p_core.time), "② head_big_only가 아닌 상대의 패리 빈틈에 머리가 안 열림")
			var parry_big := _scold_run(&"parry", true)
			var pb_core: DuelCore = parry_big["core"]
			_expect(errs, not pb_core.head_open_at(pb_core.time), "② head_big_only 상대는 큰 공격이 아닌 반응의 패리 뒤에도 머리가 닫혀야 함")

	# ③ 받아냄 셈이 ①②를 둘 다 센다
	for run: Dictionary in [keep, raise]:
		var core: DuelCore = run["core"]
		var counted := hold.counted_blocks(core.record)
		var by_hand := 0
		for ev in core.record.of_type(DuelRecord.STRIKE):
			if ev["result"] == R.BLOCKED or ev["result"] == R.PARRIED:
				by_hand += 1
		_expect(errs, counted == by_hand and counted >= 2, "③ counted_blocks %d (직접 센 %d · 기대 ≥ 2: 첫 찌르기와 반응)" % [counted, by_hand])

	# ⑤ T113 _check_habit이 단발 반응은 지나고, 같은 반응을 길(걸음 하나)로 만들면 올려 막기 뿌리로 걸린다
	var weapon := load(RAPIER_PATH) as WeaponData
	var gap := maxf(Style.MIN_GAP, weapon.guard_cooldown + weapon.parry_window)
	var single := _scold_react()
	var single_opp := _opp(_habits([_cooling(3, single)]))
	var clean: Array[String] = []
	_s._check_habit(clean, single_opp, single_opp.habits[0], gap, weapon)
	_expect(errs, clean.is_empty(), "⑤ 단발 반응이 T113 _check_habit에 걸림: %s" % str(clean))
	var routed := _scold_react()
	var step := _react("꾸짖는 찌르기 둘째", 0.8, 0.0)
	var steps: Array[Resource] = [step]
	routed.chain = steps
	var routed_opp := _opp(_habits([_cooling(3, routed)]))
	var caught: Array[String] = []
	_s._check_habit(caught, routed_opp, routed_opp.habits[0], gap, weapon)
	var found := false
	for line in caught:
		found = found or line.contains("패턴의 뿌리가 올려 막기")
	_expect(errs, found, "⑤ 길로 만든 올려 막기 반응이 '패턴의 뿌리가 올려 막기'로 안 걸림: %s" % str(caught))
	return _result(errs)


func t354_plain() -> String:
	var errs: Array[String] = []
	var scold := _scold_react()
	var big := _react("큰 베기", 1.1, 1.4, false, false, true)
	big.needs_raised_guard = true
	var single := _react("찌르기", 0.75, 0.0)

	# ① [식히는 연속 막힘 → 올려 막기 찌르기] + attacks에 큰 베기 → [공통 버릇(그 큰 베기)] 하나, attacks에 큰 베기 없음
	var o1 := _opp(_habits([_cooling(3, scold)]))
	var attacks1: Array[AttackData] = [single, big]
	o1.attacks = attacks1
	var p1 := Plain.of(o1)
	_expect(errs, p1.habits.size() == 1, "① 옛 규칙 사본의 버릇이 하나가 아님 (%d개)" % p1.habits.size())
	if p1.habits.size() == 1:
		var h: HabitData = p1.habits[0]
		_expect(errs, h.trigger == HabitData.Trigger.BLOCKED_STREAK and h.count == 3 and not h.reset_on_touched and h.response == big and h.description == Plain.COMMON_DESCRIPTION,
			"① 되살아난 공통 버릇의 꼴이 다름 (트리거 %d · 셈 %d · 식힘 %s · 설명 %s)" % [h.trigger, h.count, h.reset_on_touched, h.description])
	var names1: Array = []
	for a in p1.attacks:
		names1.append(a.attack_name)
		_expect(errs, not a.needs_raised_guard and not a.is_big, "① 사본의 attacks에 올려 막기 · 큰 공격 '%s'가 남음" % a.attack_name)
	_expect(errs, names1 == ["찌르기"], "① 사본의 attacks 이름 %s" % str(names1))
	_expect(errs, o1.habits.size() == 1 and o1.habits[0].reset_on_touched and o1.attacks.size() == 2, "① 원본이 고쳐졌다")

	# ② 스친 부위 버릇은 지금처럼 빠진다(식히는 버릇과 함께여도 공통 버릇 하나만)
	var o2 := _opp(_habits([_grazed(2, DT.Part.LEGS, _raise_route()), _cooling(3, scold)]))
	o2.attacks = attacks1
	var p2 := Plain.of(o2)
	_expect(errs, p2.habits.size() == 1 and p2.habits[0].response == big and p2.habits[0].trigger == HabitData.Trigger.BLOCKED_STREAK,
		"② 스친 부위 + 식히는 버릇이 공통 버릇 하나로 정리되지 않음 (%d개)" % p2.habits.size())
	var o2b := _opp(_habits([_grazed(2, DT.Part.LEGS, _raise_route())]))
	var p2b := Plain.of(o2b)
	_expect(errs, p2b.habits.is_empty(), "② 스친 부위 버릇만 가진 사본의 옛 규칙이 비지 않음 (%d개)" % p2b.habits.size())
	# 큰 베기가 attacks에 없으면 식히는 버릇은 빠지고 되살릴 것이 없다
	var o2c := _opp(_habits([_cooling(3, scold)]))
	var p2c := Plain.of(o2c)
	_expect(errs, p2c.habits.is_empty(), "② 큰 베기가 없는 사본에서 식히는 버릇이 남거나 공통 버릇이 생김 (%d개)" % p2c.habits.size())
	# 식히지 않는 연속 막힘 버릇은 옛 규칙 그대로 남는다
	var o2d := _opp(_habits([_cooling(3, big, false)]))
	var p2d := Plain.of(o2d)
	_expect(errs, p2d.habits.size() == 1 and p2d.habits[0].response == big, "② 식히지 않는 연속 막힘 버릇이 바뀜")

	# ③ 지금 데이터의 아홉: Plain의 attacks · habits 줄(C1 전에 손으로 적은 표 — C2 뒤에도 같아야 한다)
	var BS := HabitData.Trigger.BLOCKED_STREAK
	var human := ["찌르기", "왼쪽 베기", "오른쪽 베기"]
	var table := {
		1: [human, [[BS, 3, "큰 베기"]]],
		2: [human, [[BS, 3, "큰 베기"]]],
		3: [human, [[BS, 3, "큰 베기"]]],
		4: [["찌르기"], [[BS, 3, "큰 베기"], [HabitData.Trigger.WHIFFED, 1, "파고드는 찌르기"]]],
		5: [human, [[BS, 3, "큰 베기"]]],
		6: [human, [[BS, 3, "큰 베기"]]],
		7: [["찌르기", "왼쪽 베기", "오른쪽 베기", "치고 빠지기"], [[BS, 3, "큰 베기"], [HabitData.Trigger.CLOSE_TELLS, 2, "밀치기"]]],
		8: [human, [[BS, 3, "큰 베기"]]],
		9: [["돌진", "엄니 왼", "엄니 오"], [[BS, 3, "크게 치받기"]]],
	}
	for n in range(1, 10):
		var plain := Plain.of(load(OPPONENT_DIR % n) as OpponentData)
		var got_attacks: Array = []
		for a in plain.attacks:
			got_attacks.append(a.attack_name)
		var got_habits: Array = []
		for habit in plain.habits:
			got_habits.append([int(habit.trigger), habit.count, habit.response.attack_name])
		var want_habits: Array = []
		for row: Array in (table[n] as Array)[1]:
			want_habits.append([int(row[0]), row[1], row[2]])
		_expect(errs, got_attacks == (table[n] as Array)[0], "③ 상대 %d의 Plain attacks %s (기대 %s)" % [n, str(got_attacks), str((table[n] as Array)[0])])
		_expect(errs, got_habits == want_habits, "③ 상대 %d의 Plain habits %s (기대 %s)" % [n, str(got_habits), str(want_habits)])
	return _result(errs)


# ================================================================ T355 · T356 — 데이터와 1장 (계획 R05c C2)

const SHEATH_PATH := "res://data/commissions/story/sheath_adele.tres"
const BASTIANO_PATH := "res://data/opponents/opponent_10.tres"


func t355_data() -> String:
	var errs: Array[String] = []
	var agostino := load(OPPONENT_DIR % 5) as OpponentData
	var beatrice := load(OPPONENT_DIR % 6) as OpponentData
	var cornelia := load(OPPONENT_DIR % 8) as OpponentData

	# ① 제 버릇 하나씩 — 트리거 · 셈 · 식힘 · 부위 · 반응의 칸 · 예비 · 타격 사이 · 회수 · 색 · 고유 아님 · 설명 · 귀띔
	_expect(errs, agostino.habits.size() == 1 and beatrice.habits.size() == 1 and cornelia.habits.size() == 1, "① 세 상대의 버릇이 하나씩이 아님")
	if agostino.habits.size() == 1:
		var h := agostino.habits[0]
		var r := h.response
		_expect(errs, h.trigger == HabitData.Trigger.BLOCKED_STREAK and h.count == 3 and h.reset_on_touched and h.part == -1, "① 아고스티노의 셈이 식히는 연속 막힘 3이 아님")
		_expect(errs, r.attack_name == "꾸짖는 찌르기" and r.direction == DT.Direction.CENTER and r.heights == _ints([DT.Height.MID]) and r.chain.is_empty(), "① 꾸짖는 찌르기의 이름 · 칸이 다름")
		_expect(errs, r.needs_raised_guard and not r.is_big and not r.signature and not r.feint and not r.shove and not r.dive, "① 꾸짖는 찌르기가 큰 공격이 아닌 올려 막기 단발이 아님")
		_expect(errs, is_equal_approx(r.tell_time, 1.1) and is_equal_approx(r.recovery_time, 1.2) and r.pose_color.is_equal_approx(BIG_COLOR), "① 꾸짖는 찌르기의 예비 · 회수 · 색(주황)이 다름")
		_expect(errs, r.tell_hint == "꾸짖는다" and h.description != "" and h.description.contains("다시 올려라"), "① 꾸짖는 찌르기의 귀띔 · 설명이 다름")
		_expect(errs, r.tell_pose != null and r.strike_pose != null, "① 꾸짖는 찌르기의 포즈가 빔")
	# 칸: [뿌리 방향, 뿌리 높이, 걸음 방향, 걸음 높이] — 귀띔 상자가 오른 상단 패리 띠와 겹쳐(T124 ③) 두 반응 모두 오른 상단을 피한다(결정 1970)
	var routes := [[beatrice, DT.Part.SWORD_ARM, 2, "챙 베기", [DT.Direction.LEFT, DT.Height.HIGH, DT.Direction.LEFT, DT.Height.HIGH], "소매를 건드렸다"],
			[cornelia, DT.Part.TORSO, 3, "검사필 빗금", [DT.Direction.LEFT, DT.Height.LOW, DT.Direction.CENTER, DT.Height.HIGH], "제복을 건드렸다"]]
	for row: Array in routes:
		var opp: OpponentData = row[0]
		if opp.habits.size() != 1:
			continue
		var h := opp.habits[0]
		var r := h.response
		var label: String = row[3]
		_expect(errs, h.trigger == HabitData.Trigger.GRAZED_PART and h.part == row[1] and h.count == row[2] and not h.reset_on_touched, "① %s: 트리거 · 부위 · 셈이 다름" % label)
		_expect(errs, r.attack_name == label and r.chain.size() == 1 and not r.needs_raised_guard and not r.is_big and not r.signature and not r.feint and r.cover_columns.is_empty(), "① %s: 이름 · 길의 꼴이 다름" % label)
		var step := r.chain[0] as AttackData
		var cells: Array = row[4]
		_expect(errs, r.direction == cells[0] and r.heights == _ints([cells[1]]) and step.direction == cells[2] and step.heights == _ints([cells[3]]) and not step.feint,
			"① %s: 칸이 기대(%s)와 다름" % [label, str(cells)])
		_expect(errs, is_equal_approx(r.tell_time, 1.0) and is_equal_approx(step.tell_time, 0.7) and is_equal_approx(r.recovery_time, 0.9) and is_zero_approx(step.recovery_time), "① %s: 예비 · 타격 사이 · 회수가 다름" % label)
		_expect(errs, r.pose_color.is_equal_approx(CUT_COLOR) and (step.pose_color.is_equal_approx(CUT_COLOR) or step.pose_color.is_equal_approx(THRUST_COLOR)), "① %s: 색이 기본 베기 색이 아님" % label)
		_expect(errs, r.tell_hint == row[5] and h.description != "", "① %s: 귀띔 · 설명이 다름" % label)
		_expect(errs, r.tell_pose != null and r.strike_pose != null and step.tell_pose != null and step.strike_pose != null, "① %s: 포즈가 빔" % label)

	# ② 큰 베기는 단발 셋 바로 뒤(인덱스 3), 무게 1(05) · 2(06 · 08 — 결정 1960), 모든 단 · 버릇의 반응은 큰 베기가 아님
	for opp: OpponentData in [agostino, beatrice, cornelia]:
		var want_w: float = 1.0 if opp == agostino else 2.0
		var lists: Array = [opp.attacks]
		for tier in opp.tiers:
			lists.append(tier.attacks)
		for list_in: Array in lists:
			var big: AttackData = list_in[3] if list_in.size() > 3 else null
			_expect(errs, big != null and big.attack_name == "큰 베기" and big.is_big and big.needs_raised_guard and is_equal_approx(big.weight, want_w) and _big_cards(list_in) == 1,
				"② %s: 큰 베기가 인덱스 3에 한 장(무게 %.0f)이 아님" % [opp.display_name, want_w])
			for i in 3:
				_expect(errs, not (list_in[i] as AttackData).is_big and (list_in[i] as AttackData).chain.is_empty(), "② %s: 앞의 셋이 단발이 아님" % opp.display_name)
		_expect(errs, opp.attack_bag_sets == 1 and not opp.habits[0].response.is_big, "② %s: 가방 벌 수 · 반응이 다름" % opp.display_name)

	# ③ 실제 반응의 예비 동작의 글 — 꾸짖는 찌르기는 쥔 막기면 "막기를 뗐다 다시 올려라"도
	for row: Array in [[agostino, false, ["꾸짖는다"], []], [agostino, true, ["꾸짖는다", "막기를 뗐다 다시 올려라"], []], [beatrice, false, ["소매를 건드렸다"], ["막기를 뗐다"]], [cornelia, false, ["제복을 건드렸다"], ["막기를 뗐다"]]]:
		var opp: OpponentData = row[0]
		var react := opp.habits[0].response
		var core: DuelCore = _h._make_core(opp, 1, [], false, _h._weapon(60.0, 9.0, 0.45))
		core.brain.current_attack = react
		core.brain.pattern_root = react
		var heights: Array[int] = [react.heights[0]]
		core.brain.strike_heights = heights
		core.brain.state = DT.OpponentState.TELL
		if row[1]:
			core.set_guard(true)
			core.brain.state_start = core.time + 1.0
			_expect(errs, core.would_brace_now(), "③ 설정: 쥔 막기인데 버티기가 아님")
		var texts := OpponentView.tell_texts(core, false)
		_expect(errs, texts[0].begins_with(react.attack_name), "③ %s: 첫 줄이 반응의 이름이 아님: %s" % [opp.display_name, texts[0]])
		for piece: String in row[2]:
			_expect(errs, texts.size() > 1 and texts[1].contains(piece), "③ %s: 귀띔에 '%s'가 없음: %s" % [opp.display_name, piece, str(texts)])
		for piece: String in row[3]:
			_expect(errs, texts.size() > 1 and not texts[1].contains(piece), "③ %s: 귀띔에 '%s'가 있음" % [opp.display_name, piece])

	# ④ 바스티아노는 0줄: 주인 셋을 가리키지 않고 버릇은 [연속 막힘 3 → 큰 베기] 하나
	var text := FileAccess.get_file_as_string(BASTIANO_PATH)
	for n in [5, 6, 8]:
		_expect(errs, not text.contains("opponent_0%d" % n), "④ 바스티아노의 파일이 opponent_0%d를 가리킴" % n)
	var bastiano := load(BASTIANO_PATH) as OpponentData
	_expect(errs, bastiano.habits.size() == 1 and bastiano.habits[0].trigger == HabitData.Trigger.BLOCKED_STREAK and bastiano.habits[0].count == 3 \
			and not bastiano.habits[0].reset_on_touched and bastiano.habits[0].response.is_big, "④ 바스티아노의 버릇이 연속 막힘 3 → 큰 베기 하나가 아님")

	# ⑤ 이야기 열쇠 둘: 사연 + 가장 긴 갈래 문단이 StoryText의 한도 안(한도 검사 전체가 비어야 한다)
	var schedule := load(SCHEDULE_PATH) as DaySchedule
	var problems := StoryText.text_problems(schedule.chapters, schedule.tales)
	_expect(errs, problems.is_empty(), "⑤ 이야기의 글 한도: %s" % str(problems))
	var keys := _key_chapters(schedule)
	for path: String in [SHEATH_PATH, "res://data/commissions/story/hearing_anselmo.tres"]:
		var c := load(path) as Commission
		_expect(errs, keys.has(path), "⑤ %s가 이야기 열쇠가 아님" % path.get_file())
		if c == null or not keys.has(path):
			continue
		var longest := 0
		for branch in (keys[path] as StoryChapter).branches:
			longest = maxi(longest, StoryText.compose_dialogue(c.dialogue, branch.paragraph).length())
		_expect(errs, longest > 0 and longest <= StoryText.DIALOGUE_MAX, "⑤ %s: 갈래 문단을 붙여 %d자 (한도 %d)" % [path.get_file(), longest, StoryText.DIALOGUE_MAX])
	return _result(errs)


## 1장 열쇠(아델레의 받아 주기 × 아고스티노 2단)를 실제 데이터로 돈다. guard_fn은 꾸짖는 찌르기에서만 다르다.
func _sheath_run(seed_value: int, scold_mode: StringName) -> Dictionary:
	var c := load(SHEATH_PATH) as Commission
	var opp := c.fit_opponent(c.opponent.at_tier(1))
	var hold: HoldCondition = null
	for cond in c.conditions:
		if cond is HoldCondition:
			hold = cond
	var core: DuelCore = _h._make_core(opp, seed_value, c.conditions, false, load(RAPIER_PATH) as WeaponData)
	var guard_fn := func(atk: AttackData, _i: int) -> StringName:
		return scold_mode if atk.attack_name == "꾸짖는 찌르기" else &"keep"
	var step_fn := func(_atk: AttackData, _i: int) -> StringName: return &"keep"
	var bot := Bot.new(core, {"guard_fn": guard_fn, "step_fn": step_fn, "want_distance": DT.Distance.ENGAGE})
	var ctx := {"blocked": 0, "need": hold.blocks_needed}
	var on_event := func(ev: Dictionary) -> void:
		if ev["type"] == DuelRecord.STRIKE and (ev["result"] == R.BLOCKED or ev["result"] == R.PARRIED):
			ctx["blocked"] += 1
	var update := func() -> void: bot.update()
	var until := func() -> bool: return ctx["blocked"] >= ctx["need"]
	var evs := _drive(core, on_event, update, until, 150.0)
	return {"core": core, "evs": evs, "hold": hold}


func t356_sheath() -> String:
	var errs: Array[String] = []
	var opened := 0
	for seed_value in [1, 2, 3]:
		# 한 번도 떼지 않는 손(결정 1951): 맞지 않고, 반응이 서고 모두 버티기, 받아냄이 찬다
		var keep := _sheath_run(seed_value, &"keep")
		var k_core: DuelCore = keep["core"]
		var hurt := 0
		var scolds := 0
		for ev in keep["evs"]:
			if ev["type"] != DuelRecord.STRIKE:
				continue
			if ev["result"] == R.GRAZE or ev["result"] == R.HIT:
				hurt += 1
			if (ev["attack"] as AttackData).attack_name == "꾸짖는 찌르기":
				scolds += 1
				_expect(errs, ev["result"] == R.BLOCKED and ev["braced"] == true and is_zero_approx(float(ev["recovery"])), "② 시드 %d: 쥔 막기의 꾸짖음이 버티기가 아님 (%s · 버팀 %s)" % [seed_value, ev["result"], ev["braced"]])
		_expect(errs, hurt == 0, "① 시드 %d: 쥐고만 막았는데 맞음 %d번" % [seed_value, hurt])
		_expect(errs, scolds >= 1, "② 시드 %d: 받아냄 열 번 안에 꾸짖음이 한 번도 안 섬" % seed_value)
		var counted := (keep["hold"] as HoldCondition).counted_blocks(k_core.record)
		_expect(errs, counted >= (keep["hold"] as HoldCondition).blocks_needed, "③ 시드 %d: 받아냄 %d (기대 ≥ %d, 판 %.1f초)" % [seed_value, counted, (keep["hold"] as HoldCondition).blocks_needed, k_core.time])
		# ④ 같은 판을 꾸짖음마다 뗐다 다시 누르는 손으로 — 열리면 회수가 생긴다(확률이라 시드 셋을 모아 본다)
		var raise := _sheath_run(seed_value, &"hold")
		for ev in raise["evs"]:
			if ev["type"] == DuelRecord.STRIKE and (ev["attack"] as AttackData).attack_name == "꾸짖는 찌르기" and (ev["result"] == R.BLOCKED or ev["result"] == R.PARRIED) \
					and ev["braced"] == false and float(ev["recovery"]) > 0.0:
				opened += 1
	_expect(errs, opened >= 1, "④ 뗐다 다시 올린 꾸짖음이 시드 셋에서 한 번도 열리지 않음")
	return _result(errs)
