extends RefCounted
## T535: 밀착에서 끝내기 셈(계획 R09d C1, 결정 5130 · 5131 · 5132). 메모리의 CloseFinishCondition과 손으로 지은 기록만 쓴다.
## T536 · T538 · T539: 버릇 피하기 셈 · 막는 법의 버릇 줄 · 결투 화면(결정 5134 ~ 5138).
## T537: 덧조건 둘의 데이터(결정 5133 · 5135 · 5139). 로드한 자원은 읽기만 하고, 코어에 넣는 상대는 사본이다.

const DT := preload("res://scripts/duel/duel_types.gd")
const SelectScript := preload("res://scripts/commission/commission_select.gd")
const Session := preload("res://scripts/game_session.gd")
const MeterMod := preload("res://tests/meter_mod_tests.gd")

const AR := DT.AttackResult
const PART := DT.Part

const REACT := 0.25
const FLOOR_SLACK := 0.10 # 봇(-FinishReact 0.25)이 붙음으로 58~60/60을 해냈다(결정 5132, v2.2)
const RULES_PATH := "res://data/duel_rules.tres"
const RAPIER_PATH := "res://data/weapons/rapier.tres"
const TRIAL_DIR := "res://data/trials"
const COMMISSION_DIR := "res://data/commissions"
const OPPONENT_DIR := "res://data/opponents/"
const DUEL_PATH := "res://scenes/duel/duel.tscn"
const SR := DT.StrikeResult
# R9d-1 사용자 답 가: 시험 의뢰의 B 둘이 이 두 트리거를 덮는다.
const AVOID_TRIAL_TRIGGERS := [HabitData.Trigger.CLOSE_TELLS, HabitData.Trigger.BLOCKED_STREAK]

var _tree: SceneTree
var _live: Array[Node] = []


func list(tree: SceneTree) -> Array:
	_tree = tree
	return [
		{"id": "T535", "name": "밀착에서 끝내기 셈: 끝낸 자리 · 마지막 ATTACK만 · 키 없음 · 글 · 덮지 않은 것 · 값 · 마무리 여유(붙음 중하단)", "fn": t535_close_finish_math},
		{"id": "T537", "name": "덧조건 둘의 데이터(A 쪽): 두 트리의 규칙(덧조건에만 · 하나까지 · 값 · 본 조건) · 시험 쪽 · 사연의 말 규칙", "fn": t537_modifier_data},
		{"id": "T536", "name": "버릇 피하기 셈: 어김 · 감점 · 글 · 경고 없음 · Kind 값 · avoids_habit · avoidable · 물러서 헛치게 할 여유 · 의뢰 점수", "fn": t536_habit_math},
		{"id": "T538", "name": "막는 법의 버릇 줄: 기본 인자 그대로 · 05 · 07의 피하기 글 · 줄 수 한도 · 10~14의 버릇 줄 · 진짜 화면", "fn": t538_help_habit},
		{"id": "T539", "name": "결투 화면의 덧조건 둘: 조건 칸 줄 수 · 조준 덧말 · 최근 사건 글", "fn": t539_duel_screen},
	]


func cleanup() -> void:
	_free_live()


func _free_live() -> void:
	for node in _live:
		if is_instance_valid(node):
			if node.get_parent() != null:
				node.get_parent().remove_child(node)
			node.free()
	_live.clear()


func _expect(errs: Array[String], cond: bool, msg: String) -> void:
	if not cond:
		errs.append(msg)


func _result(errs: Array[String]) -> String:
	return "OK" if errs.is_empty() else " / ".join(errs)


# ================================================================ 기록 도우미

func _att(t: float, result: int, part: int, distance := DT.Distance.ENGAGE, extra := {}) -> Dictionary:
	var ev := {"type": DuelRecord.ATTACK, "t": t, "result": result, "part": part, "direction": DT.Direction.CENTER, "height": DT.Height.MID,
		"distance": distance, "pressed_distance": distance, "lunge": false}
	ev.merge(extra, true)
	return ev


func _rec(events: Array, reason: int) -> DuelRecord:
	var rec := DuelRecord.new()
	for ev: Dictionary in events:
		rec.add(ev)
	rec.elapsed = float((events[events.size() - 1] as Dictionary)["t"]) + 1.0
	if reason != DT.EndReason.NONE:
		rec.ended = true
		rec.end_reason = reason
	return rec


func _score(close: CommissionCondition, events: Array, reason: int) -> int:
	var c := Commission.new()
	var conditions: Array[CommissionCondition] = [FirstBloodCondition.new()]
	var modifiers: Array[CommissionCondition] = [close]
	c.conditions = conditions
	c.modifiers = modifiers
	return c.evaluate(_rec(events, reason))


func _habit_tell(t: float, is_habit := true) -> Dictionary:
	return {"type": DuelRecord.TELL_START, "t": t, "is_habit": is_habit, "attack": null, "strike_time": t + 1.0, "duration": 1.0, "height": -1, "heights": []}


func _strike(t: float, result: int) -> Dictionary:
	return {"type": DuelRecord.STRIKE, "t": t, "result": result, "situation": -1, "recovery": 0.0}


func _forbid(kind: int) -> ForbidCondition:
	var f := ForbidCondition.new()
	f.kind = kind as ForbidCondition.Kind
	return f


# ================================================================ T535

func t535_close_finish_math() -> String:
	var errs: Array[String] = []
	var win := DT.EndReason.CONDITION
	var cf := CloseFinishCondition.new()
	var close := DT.Distance.CLOSE
	# ① 밀착에서 끝냄은 0, 교전 · 멀리(런지)는 한 번 -30
	var close_end: Array = [_att(5.0, AR.GRAZE, PART.TORSO, close), _att(9.0, AR.HIT, PART.TORSO, close)]
	_expect(errs, not cf.missed(_rec(close_end, win)) and cf.penalty(_rec(close_end, win)) == 0, "[①] 밀착에서 끝냈는데 어김")
	_expect(errs, _score(cf, close_end, win) == 100, "[①] 밀착 끝 의뢰 점수 %d (기대 100)" % _score(cf, close_end, win))
	var engage_end: Array = [_att(5.0, AR.GRAZE, PART.TORSO, close), _att(9.0, AR.HIT, PART.TORSO)]
	_expect(errs, cf.penalty(_rec(engage_end, win)) == 30 and _score(cf, engage_end, win) == 70, "[①] 교전 끝 감점 %d 점수 %d (기대 30 · 70)" % [cf.penalty(_rec(engage_end, win)), _score(cf, engage_end, win)])
	var far_end: Array = [_att(5.0, AR.GRAZE, PART.TORSO, close), _att(9.0, AR.HIT, PART.TORSO, DT.Distance.FAR, {"lunge": true})]
	_expect(errs, cf.penalty(_rec(far_end, win)) == 30, "[①] 멀리(런지) 끝 감점 %d (기대 30)" % cf.penalty(_rec(far_end, win)))
	# ② 끝나지 않음 · 시간 끝 · 내 패배는 어김이 아니다
	for reason: int in [DT.EndReason.NONE, DT.EndReason.TIME_UP, DT.EndReason.PLAYER_DEFEATED]:
		var rec := _rec(engage_end, reason)
		_expect(errs, cf.finish_distance(rec) == -1 and cf.penalty(rec) == 0 and not cf.missed(rec), "[② 사유 %d] 어김 %d" % [reason, cf.penalty(rec)])
		_expect(errs, cf.explain(rec).is_empty(), "[② 사유 %d] 결과 글이 선다" % reason)
	# ③ 마지막 ATTACK만 본다
	var last_out: Array = [_att(5.0, AR.HIT, PART.TORSO, close), _att(9.0, AR.HIT, PART.LEGS)]
	_expect(errs, cf.missed(_rec(last_out, win)), "[③] 앞이 밀착이어도 마지막이 교전이면 어김이어야 한다")
	var last_in: Array = [_att(5.0, AR.HIT, PART.TORSO), _att(9.0, AR.HIT, PART.LEGS, close)]
	_expect(errs, not cf.missed(_rec(last_in, win)), "[③] 마지막이 밀착이면 앞이 교전이어도 어김이 아니어야 한다")
	# ④ distance 키가 없는 마지막 ATTACK은 어김이 아니다(결정 2211)
	var keyless := _att(9.0, AR.HIT, PART.TORSO)
	keyless.erase("distance")
	var keyless_rec := _rec([keyless], win)
	_expect(errs, not cf.missed(keyless_rec) and cf.penalty(keyless_rec) == 0, "[④] distance 키가 없는데 어김")
	# ⑤ 글자까지
	_expect(errs, cf.describe() == "밀착에서 끝내기 · 밖이면 -30", "[⑤] describe '%s'" % cf.describe())
	_expect(errs, cf.explain(_rec(close_end, win)) == ["밀착에서 끝냈다 — 감점 없음"], "[⑤] 밀착 explain %s" % str(cf.explain(_rec(close_end, win))))
	_expect(errs, cf.explain(_rec(engage_end, win)) == ["교전에서 끝냈다 — -30"], "[⑤] 교전 explain %s" % str(cf.explain(_rec(engage_end, win))))
	_expect(errs, cf.explain(_rec(far_end, win)) == ["멀리에서 끝냈다 — -30"], "[⑤] 멀리 explain %s" % str(cf.explain(_rec(far_end, win))))
	# ⑥ 누르기 전의 경고
	_expect(errs, cf.warning_now(DT.Direction.CENTER, DT.Distance.ENGAGE) == "밀착 밖에서 끝내면 -30", "[⑥] 교전 경고 '%s'" % cf.warning_now(DT.Direction.CENTER, DT.Distance.ENGAGE))
	_expect(errs, cf.warning_now(DT.Direction.LEFT, DT.Distance.FAR) == "밀착 밖에서 끝내면 -30", "[⑥] 멀리 경고 '%s'" % cf.warning_now(DT.Direction.LEFT, DT.Distance.FAR))
	_expect(errs, cf.warning_now(DT.Direction.CENTER, DT.Distance.CLOSE) == "", "[⑥] 밀착인데 경고가 선다")
	# ⑦ 덮지 않은 것
	var any_rec := _rec(close_end, win)
	_expect(errs, cf.check_end(any_rec) == "", "[⑦] check_end가 선다")
	_expect(errs, cf.breach_note(_att(9.0, AR.HIT, PART.TORSO)) == "", "[⑦] breach_note가 선다")
	_expect(errs, not cf.forbids_retreat(), "[⑦] forbids_retreat가 참")
	_expect(errs, cf.clock_mark(10.0) == "", "[⑦] clock_mark가 선다")
	_expect(errs, cf.live_meter(any_rec).is_empty(), "[⑦] live_meter가 선다")
	_expect(errs, cf.stagger_hint(any_rec) == "", "[⑦] stagger_hint가 선다")
	# ⑧ 값은 칸에서 읽는다 · 본 조건 0이면 의뢰 0
	var heavy := CloseFinishCondition.new()
	heavy.miss_penalty = 50
	_expect(errs, heavy.penalty(_rec(engage_end, win)) == 50, "[⑧] miss_penalty 50이 아니다")
	_expect(errs, heavy.describe() == "밀착에서 끝내기 · 밖이면 -50", "[⑧] describe '%s'" % heavy.describe())
	var no_hit: Array = [_att(5.0, AR.GRAZE, PART.TORSO), _att(9.0, AR.GRAZE, PART.TORSO)]
	_expect(errs, _score(cf, no_hit, win) == 0, "[⑧] 유효타 없는 판의 점수 %d (기대 0)" % _score(cf, no_hit, win))
	# ⑨ 마무리 여유(결정 5132 ③): 데이터에서 읽는다 - 사람 반응 몫 REACT는 문마다
	var close_cfg_opponents: Dictionary = {}
	for tree: Array[Commission] in [CommissionLibrary.load_tree(TRIAL_DIR), CommissionLibrary.load_tree(COMMISSION_DIR)]:
		for c: Commission in tree:
			for mod in c.modifiers:
				if mod is CloseFinishCondition and c.opponent != null:
					close_cfg_opponents[c.opponent.resource_path] = c.opponent_wears_hat
	for i in range(1, 15):
		var path := "%sopponent_%02d.tres" % [OPPONENT_DIR, i]
		var base := load(path) as OpponentData
		if base == null:
			errs.append("[⑨] %s를 읽지 못했다" % path)
			continue
		var asserted := close_cfg_opponents.has(path)
		for tier in base.tier_count():
			var margin := _margins(base, tier, bool(close_cfg_opponents.get(path, false)))
			print("INFO T535 ⑨ %s %d단 머묾 상단 %.2f · 중하단 %.2f / 붙음 상단 %.2f · 중하단 %.2f초" % [
				base.display_name, tier + 1, margin["stay_hi"], margin["stay_lo"], margin["step_hi"], margin["step_lo"]])
			if asserted:
				_expect(errs, float(margin["step_lo"]) >= FLOOR_SLACK - 0.0001, "[⑨] %s %d단 붙음 중하단 여유 %.3f초 (기대 %.2f 이상)" % [base.display_name, tier + 1, margin["step_lo"], FLOOR_SLACK])
	_expect(errs, not close_cfg_opponents.is_empty(), "[⑨] 밀착에서 끝내기를 가진 의뢰가 없다")
	return _result(errs)


## 그 상대(단)가 무너졌을 때 밀착에서 내 마무리가 나가고 남는 여유. 머묾 = 무너짐 - (회수 + 반응 + 예비), 붙음 = 무너짐 - (회수 + 반응 + 걸음 + 반응 + 예비).
func _margins(base: OpponentData, tier: int, has_hat: bool) -> Dictionary:
	var opponent := base.at_tier(tier).duplicate() as OpponentData
	var weapon := (load(RAPIER_PATH) as WeaponData).duplicate() as WeaponData
	var core := DuelCore.new()
	var rng := RandomNumberGenerator.new()
	rng.seed = 1
	core.setup(load(RULES_PATH), weapon, opponent, rng, [], has_hat)
	core.distance = DT.Distance.CLOSE
	var hi := 0.0
	var lo := 0.0
	for direction in [DT.Direction.LEFT, DT.Direction.CENTER, DT.Direction.RIGHT]:
		for height in [DT.Height.HIGH, DT.Height.MID, DT.Height.LOW]:
			var windup := core.attack_windup(direction, height)
			if height == DT.Height.HIGH:
				hi = maxf(hi, windup)
			else:
				lo = maxf(lo, windup)
	var open := opponent.stagger_time - (weapon.recover_time + REACT)
	var after_step := open - (weapon.step_time + REACT)
	return {"stay_hi": open - hi, "stay_lo": open - lo, "step_hi": after_step - hi, "step_lo": after_step - lo}


# ================================================================ T537

func t537_modifier_data() -> String:
	var errs: Array[String] = []
	var trial_a := 0
	var trial_kinds := {}
	for tree_path: String in [TRIAL_DIR, COMMISSION_DIR]:
		var tree: Array[Commission] = CommissionLibrary.load_tree(tree_path)
		var a_count := 0
		for c: Commission in tree:
			var name := c.resource_path.get_file()
			var mine := 0
			var a_mod: CommissionCondition = null
			for cond in c.conditions:
				_expect(errs, not (cond is CloseFinishCondition), "[① %s] 본 조건 칸에 밀착에서 끝내기가 든다" % name)
			for mod in c.modifiers:
				if mod is CloseFinishCondition:
					a_mod = mod
					mine += 1
					_expect(errs, (mod as CloseFinishCondition).miss_penalty > 0, "[① %s] miss_penalty %d" % [name, (mod as CloseFinishCondition).miss_penalty])
			if mine == 0:
				continue
			a_count += 1
			_expect(errs, mine == 1, "[① %s] 밀착에서 끝내기가 %d개" % [name, mine])
			for cond in c.conditions:
				var plain: bool = cond is FirstBloodCondition or cond is TargetPartCondition
				var ok: bool = plain or MeterMod.pair_ok(cond, a_mod)
				_expect(errs, ok, "[① %s] 본 조건이 첫 피 · 부위가 아니다" % name)
				if tree_path == TRIAL_DIR and plain:
					trial_kinds["FIRST_BLOOD" if cond is FirstBloodCondition else "TARGET_PART"] = true
			if tree_path == TRIAL_DIR:
				trial_a += 1
			# ④ 사연의 말 규칙
			var paragraphs := c.dialogue.split("\n", false)
			var second: String = paragraphs[1] if paragraphs.size() >= 2 else ""
			_expect(errs, second.contains("코앞"), "[④ %s] 둘째 문단에 '코앞'이 없다" % name)
			_expect(errs, second.contains("무너뜨린 뒤"), "[④ %s] 둘째 문단에 '무너뜨린 뒤'가 없다(가르치는 손)" % name)
			for i in c.dialogue.length():
				var code := c.dialogue.unicode_at(i)
				_expect(errs, code < 48 or code > 57, "[④ %s] 사연에 숫자가 있다" % name)
		if tree_path == COMMISSION_DIR:
			print("INFO T537 ⑤ 의뢰 트리의 밀착에서 끝내기 판 %d" % a_count)
	# ③ 시험 쪽: A 판 둘 이상, 본 조건이 첫 피 · 부위를 하나씩 덮는다
	_expect(errs, trial_a >= 2, "[③] 시험 쪽 A 판 %d (기대 2 이상)" % trial_a)
	_expect(errs, trial_kinds.has("FIRST_BLOOD") and trial_kinds.has("TARGET_PART"), "[③] 시험 쪽 A 판의 본 조건이 첫 피 · 부위를 다 덮지 않는다: %s" % str(trial_kinds.keys()))
	_t537_avoid_data(errs)
	return _result(errs)


## ② B 쪽(결정 5135 · 5139): 버릇 피하기를 가진 의뢰의 상대 · 본 조건 · 개수 · 사연, 그리고 열넷 가운데 피할 수 있는 상대.
func _t537_avoid_data(errs: Array[String]) -> void:
	var trial_b := 0
	var triggers := {}
	for tree_path: String in [TRIAL_DIR, COMMISSION_DIR]:
		var b_count := 0
		for c: Commission in CommissionLibrary.load_tree(tree_path):
			var name := c.resource_path.get_file()
			var mine := 0
			for cond in c.conditions:
				_expect(errs, not (cond is ForbidCondition and (cond as ForbidCondition).kind == ForbidCondition.Kind.HABIT), "[② %s] 본 조건 칸에 버릇 피하기가 든다" % name)
			for mod in c.modifiers:
				if mod is ForbidCondition and (mod as ForbidCondition).kind == ForbidCondition.Kind.HABIT:
					mine += 1
			if mine == 0:
				continue
			b_count += 1
			_expect(errs, mine == 1, "[② %s] 버릇 피하기가 %d개" % [name, mine])
			for cond in c.conditions:
				_expect(errs, cond is FirstBloodCondition or cond is TargetPartCondition, "[② %s] 본 조건이 첫 피 · 부위가 아니다" % name)
			_expect(errs, c.opponent != null and not c.opponent.habits.is_empty(), "[② %s] 상대의 버릇이 없다" % name)
			if c.opponent != null:
				for habit: HabitData in c.opponent.habits:
					_expect(errs, ForbidCondition.avoidable(habit), "[② %s] 피할 수 없는 버릇(트리거 %d)이 든다" % [name, int(habit.trigger)])
					triggers[int(habit.trigger)] = true
			if tree_path == TRIAL_DIR:
				trial_b += 1
			var paragraphs := c.dialogue.split("\n", false)
			var second: String = paragraphs[1] if paragraphs.size() >= 2 else ""
			_expect(errs, second.contains("부르지"), "[④ %s] 둘째 문단에 '부르지'가 없다" % name)
			for i in c.dialogue.length():
				var code := c.dialogue.unicode_at(i)
				_expect(errs, code < 48 or code > 57, "[④ %s] 사연에 숫자가 있다" % name)
		if tree_path == COMMISSION_DIR:
			print("INFO T537 ⑤ 의뢰 트리의 버릇 피하기 판 %d" % b_count)
	_expect(errs, trial_b >= 2, "[③] 시험 쪽 B 판 %d (기대 2 이상)" % trial_b)
	for trigger: int in AVOID_TRIAL_TRIGGERS:
		_expect(errs, triggers.has(trigger), "[③] 시험 쪽 B 판이 트리거 %d를 덮지 않는다" % trigger)
	var avoidable_ops: Array[String] = []
	for i in range(1, 15):
		var op := load("%sopponent_%02d.tres" % [OPPONENT_DIR, i]) as OpponentData
		if op == null or op.habits.is_empty():
			continue
		var all_avoidable := true
		for habit: HabitData in op.habits:
			all_avoidable = all_avoidable and ForbidCondition.avoidable(habit)
		if all_avoidable:
			avoidable_ops.append("%02d" % i)
	_expect(errs, avoidable_ops == ["05", "07"], "[②] 피할 수 있는 상대가 %s (기대 05 · 07)" % str(avoidable_ops))


# ================================================================ T536

func t536_habit_math() -> String:
	var errs: Array[String] = []
	var win := DT.EndReason.CONDITION
	var fh := _forbid(ForbidCondition.Kind.HABIT)
	# ① breaches
	var keyless := {"type": DuelRecord.TELL_START, "t": 1.0}
	_expect(errs, fh.breaches(_rec([_habit_tell(1.0)], win)).size() == 1, "[①] 버릇의 예비 동작이 어김이 아니다")
	_expect(errs, fh.breaches(_rec([_habit_tell(1.0, false)], win)).is_empty(), "[①] 버릇이 아닌 예비 동작이 어김이다")
	_expect(errs, fh.breaches(_rec([keyless], win)).is_empty(), "[①] is_habit 키가 없는 예비 동작이 어김이다")
	_expect(errs, fh.breaches(_rec([_att(1.0, AR.HIT, PART.TORSO), _strike(2.0, SR.BLOCKED)], win)).is_empty(), "[①] 공격 · 막음이 어김이다")
	# ② 감점과 글
	var two: Array = [_habit_tell(1.0), _strike(2.0, SR.BLOCKED), _habit_tell(5.0), _strike(6.0, SR.PARRIED)]
	_expect(errs, fh.penalty(_rec(two, win)) == 50, "[②] 감점 %d (기대 50)" % fh.penalty(_rec(two, win)))
	_expect(errs, fh.explain(_rec(two, win)) == ["버릇을 부름 2번 — -25 x 2"], "[②] explain %s" % str(fh.explain(_rec(two, win))))
	var none: Array = [_strike(2.0, SR.BLOCKED), _att(5.0, AR.HIT, PART.TORSO)]
	_expect(errs, fh.explain(_rec(none, win)) == ["버릇을 부르지 않았다 — 감점 없음"], "[②] 없음 explain %s" % str(fh.explain(_rec(none, win))))
	# ③ 글
	_expect(errs, fh.describe() == "버릇 피하기 · 한 번에 -25", "[③] describe '%s'" % fh.describe())
	_expect(errs, fh.breach_note(_habit_tell(1.0)) == "버릇을 부름 — -25", "[③] breach_note '%s'" % fh.breach_note(_habit_tell(1.0)))
	_expect(errs, fh.breach_note(_habit_tell(1.0, false)) == "", "[③] 버릇 아닌 예비 동작에 어김 글")
	# ④ 경고 없음
	for pair in [[DT.Direction.CENTER, DT.Distance.ENGAGE], [DT.Direction.CENTER, DT.Distance.CLOSE], [DT.Direction.LEFT, DT.Distance.FAR]]:
		_expect(errs, fh.warning_now(pair[0], pair[1]) == "", "[④] 경고가 선다 %s" % str(pair))
	_expect(errs, not fh.forbids_retreat(), "[④] forbids_retreat가 참")
	# ⑤ 값은 밀리지 않는다
	_expect(errs, int(ForbidCondition.Kind.THRUST) == 0 and int(ForbidCondition.Kind.RETREAT) == 1 and int(ForbidCondition.Kind.TOUCHED) == 2 and int(ForbidCondition.Kind.HABIT) == 3, "[⑤] Kind 값이 밀렸다")
	var old_texts := {ForbidCondition.Kind.THRUST: "찌르기 금지 · 한 번에 -25", ForbidCondition.Kind.RETREAT: "멀리로 물러서기 금지 · 한 번에 -25", ForbidCondition.Kind.TOUCHED: "맞기 금지 · 한 번에 -25"}
	for kind: int in old_texts.keys():
		_expect(errs, _forbid(kind).describe() == old_texts[kind], "[⑤] describe '%s'" % _forbid(kind).describe())
	# ⑥ avoids_habit
	_expect(errs, fh.avoids_habit(), "[⑥] HABIT 금지가 avoids_habit이 아니다")
	_expect(errs, not _forbid(ForbidCondition.Kind.THRUST).avoids_habit(), "[⑥] THRUST가 avoids_habit이다")
	_expect(errs, not CloseFinishCondition.new().avoids_habit() and not CommissionCondition.new().avoids_habit(), "[⑥] 기본값이 참")
	var c := Commission.new()
	var none_mods: Array[CommissionCondition] = []
	c.modifiers = none_mods
	_expect(errs, not c.avoids_habit(), "[⑥] 덧조건 없는 의뢰가 참")
	var thrust_only: Array[CommissionCondition] = [_forbid(ForbidCondition.Kind.THRUST)]
	c.modifiers = thrust_only
	_expect(errs, not c.avoids_habit(), "[⑥] THRUST만 있는 의뢰가 참")
	var both: Array[CommissionCondition] = [_forbid(ForbidCondition.Kind.THRUST), fh]
	c.modifiers = both
	_expect(errs, c.avoids_habit(), "[⑥] HABIT이 든 의뢰가 거짓")
	# ⑦ avoidable
	for i in [5, 7]:
		var op := load("%sopponent_%02d.tres" % [OPPONENT_DIR, i]) as OpponentData
		_expect(errs, op != null and not op.habits.is_empty() and ForbidCondition.avoidable(op.habits[0]), "[⑦] %02d의 버릇이 피할 수 있는 것이 아니다" % i)
	for i in [1, 2, 4]:
		var op2 := load("%sopponent_%02d.tres" % [OPPONENT_DIR, i]) as OpponentData
		_expect(errs, op2 != null and not op2.habits.is_empty() and not ForbidCondition.avoidable(op2.habits[0]), "[⑦] %02d의 버릇이 피할 수 있는 것이다" % i)
	var plain := HabitData.new()
	_expect(errs, not ForbidCondition.avoidable(plain), "[⑦] 기본 HabitData가 피할 수 있다")
	plain.reset_on_touched = true
	_expect(errs, ForbidCondition.avoidable(plain), "[⑦] 스치면 끊기는 연속 막힘이 피할 수 없다")
	# ⑧ 물러서 헛치게 할 여유(5136)
	var base05 := load("%sopponent_05.tres" % OPPONENT_DIR) as OpponentData
	var weapon := load(RAPIER_PATH) as WeaponData
	var slack := 99.0
	var slack_tier := 0
	var slack_name := ""
	for tier in base05.tier_count():
		var op5 := base05.at_tier(tier)
		for atk: AttackData in op5.attacks:
			var pool: Array[AttackData] = [atk]
			for variant in atk.variants:
				if variant is AttackData:
					pool.append(variant as AttackData)
			for a in pool:
				if a.dive:
					continue
				if a.tell_time - weapon.step_time < slack:
					slack = a.tell_time - weapon.step_time
					slack_tier = tier
					slack_name = a.attack_name
	print("INFO T536 ⑧ 아고스티노 물러섬 여유 최소 %.2f초 (%d단 %s) · 빈틈 확률 %.2f" % [slack, slack_tier + 1, slack_name, base05.opening_chance])
	_expect(errs, slack >= 0.30 - 0.0001, "[⑧] 물러섬 여유 %.3f초 (기대 0.30 이상)" % slack)
	# ⑨ 의뢰 점수
	var scored: Array = [_habit_tell(3.0), _strike(4.0, SR.BLOCKED), _att(9.0, AR.HIT, PART.TORSO)]
	_expect(errs, _score(fh, scored, win) == 75, "[⑨] 점수 %d (기대 75)" % _score(fh, scored, win))
	return _result(errs)


# ================================================================ T538

func t538_help_habit() -> String:
	var errs: Array[String] = []
	var trials := SelectScript.load_trials()
	# ① 기본 인자는 거짓 · 거짓과 같다
	for opponent in trials:
		for t in opponent.tier_count():
			var tiered := opponent.at_tier(t)
			if SelectScript.help_text(tiered, tiered.attacks) != SelectScript.help_text(tiered, tiered.attacks, false, false):
				errs.append("[①] %s %d단: 기본 인자가 거짓 · 거짓과 다르다" % [opponent.display_name, t + 1])
	# ② 05 · 07은 피하기 글, 01 · 02 · 04는 그대로
	for opponent in trials:
		var file := opponent.resource_path.get_file()
		for t in opponent.tier_count():
			var tiered := opponent.at_tier(t)
			var avoid := SelectScript.help_text(tiered, tiered.attacks, false, true)
			if file == "opponent_05.tres" or file == "opponent_07.tres":
				_expect(errs, avoid.contains("버릇 피하기 — "), "[②] %s %d단: 피하기 줄이 없다" % [file, t + 1])
				for habit in tiered.habits:
					if habit != null and habit.description != "":
						_expect(errs, not avoid.contains(habit.description), "[②] %s %d단: 옛 버릇 글이 남았다" % [file, t + 1])
			elif file == "opponent_01.tres" or file == "opponent_02.tres" or file == "opponent_04.tres":
				_expect(errs, avoid == SelectScript.help_text(tiered, tiered.attacks, false, false), "[②] %s %d단: 피할 수 없는 버릇인데 글이 달라졌다" % [file, t + 1])
	# ③ 줄 수 한도
	for opponent in trials:
		for t in opponent.tier_count():
			var tiered := opponent.at_tier(t)
			for args in [[false, false], [true, false], [false, true]]:
				var lines := SelectScript.help_lines(SelectScript.help_text(tiered, tiered.attacks, args[0], args[1]))
				_expect(errs, lines <= SelectScript.HELP_LINES, "[③] %s %d단 %s: %d줄 (한도 %d)" % [opponent.display_name, t + 1, str(args), lines, SelectScript.HELP_LINES])
	# ④ R07-1: 모든 상대 · 단의 버릇 줄(10~14는 단언, 01~09는 INFO)
	for opponent in trials:
		var file := opponent.resource_path.get_file()
		var late := false
		for n in range(10, 15):
			late = late or file == "opponent_%02d.tres" % n
		for t in opponent.tier_count():
			var tiered := opponent.at_tier(t)
			var text := SelectScript.help_text(tiered, tiered.attacks)
			var has_line := text.contains("버릇 — ")
			print("INFO T538 ④ %s %d단 버릇 줄 %s · %d줄" % [opponent.display_name, t + 1, "있음" if has_line else "없음", SelectScript.help_lines(text)])
			if late:
				_expect(errs, has_line, "[④] %s %d단: 버릇 줄이 빠졌다" % [file, t + 1])
			if file == "opponent_05.tres" or file == "opponent_07.tres":
				_expect(errs, SelectScript.help_text(tiered, tiered.attacks, false, true).contains("버릇 피하기 — "), "[④] %s %d단: 피하기 줄이 빠졌다" % [file, t + 1])
	# ⑤ 진짜 화면
	var op_index := -1
	for i in trials.size():
		if trials[i].resource_path.get_file() == "opponent_07.tres":
			op_index = i
	var practice := SelectScript.practice_commissions()
	var avoid_index := -1
	var thrust_index := -1
	for i in practice.size():
		var pf := practice[i].resource_path.get_file()
		if pf == "r09d_avoid_shove.tres":
			avoid_index = i
		elif pf == "r08a_no_thrust.tres":
			thrust_index = i
	if op_index < 0 or avoid_index < 0 or thrust_index < 0:
		errs.append("[⑤] 상대 07 또는 시험 의뢰를 찾지 못했다 (%d · %d · %d)" % [op_index, avoid_index, thrust_index])
		return _result(errs)
	var screen: Node = (load(Session.SELECT_PATH) as PackedScene).instantiate()
	_tree.root.add_child(screen)
	_live.append(screen)
	screen.call("pick_opponent", op_index)
	screen.call("pick_commission", avoid_index)
	var shown := _label_text(screen, "PatternHelp")
	_expect(errs, shown.contains("버릇 피하기 — "), "[⑤] r09d_avoid_shove를 고른 뒤 막는 법에 피하기 줄이 없다: %s" % shown)
	screen.call("pick_commission", thrust_index)
	shown = _label_text(screen, "PatternHelp")
	_expect(errs, not shown.contains("버릇 피하기 — ") and shown.contains("버릇 — "), "[⑤] r08a_no_thrust를 고른 뒤 막는 법이 옛 버릇 줄이 아니다: %s" % shown)
	_free_live()
	SelectScript._picked_opponent = 0
	SelectScript._picked_commission = 0
	return _result(errs)


func _label_text(node: Node, node_name: String) -> String:
	var found := node.find_child(node_name, true, false)
	return (found as Label).text if found is Label else ""


# ================================================================ T539

func t539_duel_screen() -> String:
	var errs: Array[String] = []
	var paths: Array[String] = []
	for stem in ["r09d_close_mask", "r09d_close_legs", "r09d_avoid_scold", "r09d_avoid_shove"]:
		paths.append("%s/%s.tres" % [TRIAL_DIR, stem])
	for path in paths:
		var c := load(path).duplicate(true) as Commission
		var is_a := path.contains("close_")
		var duel := _spawn(c)
		duel.call("advance", 1.0 / 60.0)
		var core := duel.get("core") as DuelCore
		var hud := duel.get_node("HUD")
		# ① 조건 칸의 줄 수
		var cond_label: Label = hud.get("_condition_label")
		var lines := cond_label.get_line_count()
		if lines > 0:
			# 덧조건 판은 넷째 줄까지다(T75의 76 · R08e-5 - 칸 밖으로 한 줄 내려와도 게이지 없는 판이라 겹치지 않는다).
			_expect(errs, lines <= 4, "[① %s] 조건 칸 %d줄 (덧조건 판은 넷째 줄까지)" % [path.get_file(), lines])
		else:
			var lf: Font = cond_label.get_theme_default_font()
			var fs := cond_label.get_theme_font_size("font_size")
			var h := lf.get_multiline_string_size(cond_label.text, HORIZONTAL_ALIGNMENT_LEFT, cond_label.size.x, fs, -1, TextServer.BREAK_WORD_BOUND | TextServer.BREAK_MANDATORY).y
			_expect(errs, h <= cond_label.size.y, "[① %s] 조건 글 높이 %d, 칸 %d" % [path.get_file(), int(h), int(cond_label.size.y)])
		# ② 조준 덧말
		core.distance = DT.Distance.ENGAGE
		var warn := DuelHud.modifier_warning(c, core, false)
		if is_a:
			_expect(errs, warn.contains("밀착 밖에서 끝내면 -30"), "[② %s] 조준 덧말: '%s'" % [path.get_file(), warn])
		else:
			_expect(errs, warn == "", "[② %s] B 판에 조준 덧말이 선다: '%s'" % [path.get_file(), warn])
		# ③ 최근 사건 글
		if is_a:
			hud.call("on_event", _att(5.0, AR.WHIFF, PART.TORSO))
		else:
			hud.call("on_event", _habit_tell(5.0))
		var log_text := (hud.get("_log_label") as Label).text
		if is_a:
			_expect(errs, not log_text.contains("금지 어김"), "[③ %s] A 판에 '금지 어김'이 선다: %s" % [path.get_file(), log_text])
		else:
			_expect(errs, log_text.contains("금지 어김: 버릇을 부름 — -25"), "[③ %s] 최근 사건 글: %s" % [path.get_file(), log_text])
		_free_live()
	return _result(errs)


func _spawn(commission: Commission) -> Node:
	var duel: Node = (load(DUEL_PATH) as PackedScene).instantiate()
	duel.set("commission", commission)
	duel.set("mouse_aim_enabled", false)
	duel.set("rng_seed", 1)
	_tree.root.add_child(duel)
	_live.append(duel)
	return duel
