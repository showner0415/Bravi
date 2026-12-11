extends RefCounted
## T535: 밀착에서 끝내기 셈(계획 R09d C1, 결정 5130 · 5131 · 5132). 메모리의 CloseFinishCondition과 손으로 지은 기록만 쓴다.
## T537: 덧조건 둘의 데이터(결정 5133 · 5139) - 이 파일에는 A 쪽만. 로드한 자원은 읽기만 하고, 코어에 넣는 상대는 사본이다.

const DT := preload("res://scripts/duel/duel_types.gd")

const AR := DT.AttackResult
const PART := DT.Part

const REACT := 0.25
const FLOOR_SLACK := 0.30
const RULES_PATH := "res://data/duel_rules.tres"
const RAPIER_PATH := "res://data/weapons/rapier.tres"
const TRIAL_DIR := "res://data/trials"
const COMMISSION_DIR := "res://data/commissions"
const OPPONENT_DIR := "res://data/opponents/"


func list(_tree: SceneTree) -> Array:
	return [
		{"id": "T535", "name": "밀착에서 끝내기 셈: 끝낸 자리 · 마지막 ATTACK만 · 키 없음 · 글 · 덮지 않은 것 · 값 · 마무리 여유(머묾)", "fn": t535_close_finish_math},
		{"id": "T537", "name": "덧조건 둘의 데이터(A 쪽): 두 트리의 규칙(덧조건에만 · 하나까지 · 값 · 본 조건) · 시험 쪽 · 사연의 말 규칙", "fn": t537_modifier_data},
	]


func cleanup() -> void:
	pass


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


func _score(close: CloseFinishCondition, events: Array, reason: int) -> int:
	var c := Commission.new()
	var conditions: Array[CommissionCondition] = [FirstBloodCondition.new()]
	var modifiers: Array[CommissionCondition] = [close]
	c.conditions = conditions
	c.modifiers = modifiers
	return c.evaluate(_rec(events, reason))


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
				_expect(errs, float(margin["stay_hi"]) >= FLOOR_SLACK - 0.0001, "[⑨] %s %d단 머묾 상단 여유 %.3f초 (기대 %.2f 이상)" % [base.display_name, tier + 1, margin["stay_hi"], FLOOR_SLACK])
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
			for cond in c.conditions:
				_expect(errs, not (cond is CloseFinishCondition), "[① %s] 본 조건 칸에 밀착에서 끝내기가 든다" % name)
			for mod in c.modifiers:
				if mod is CloseFinishCondition:
					mine += 1
					_expect(errs, (mod as CloseFinishCondition).miss_penalty > 0, "[① %s] miss_penalty %d" % [name, (mod as CloseFinishCondition).miss_penalty])
			if mine == 0:
				continue
			a_count += 1
			_expect(errs, mine == 1, "[① %s] 밀착에서 끝내기가 %d개" % [name, mine])
			for cond in c.conditions:
				var ok := cond is FirstBloodCondition or cond is TargetPartCondition
				_expect(errs, ok, "[① %s] 본 조건이 첫 피 · 부위가 아니다" % name)
				if tree_path == TRIAL_DIR:
					trial_kinds["FIRST_BLOOD" if cond is FirstBloodCondition else "TARGET_PART"] = true
			if tree_path == TRIAL_DIR:
				trial_a += 1
			# ④ 사연의 말 규칙
			var paragraphs := c.dialogue.split("\n", false)
			var second: String = paragraphs[1] if paragraphs.size() >= 2 else ""
			_expect(errs, second.contains("코앞"), "[④ %s] 둘째 문단에 '코앞'이 없다" % name)
			_expect(errs, second.contains("붙은 채로"), "[④ %s] 둘째 문단에 '붙은 채로'가 없다(가르치는 손)" % name)
			for i in c.dialogue.length():
				var code := c.dialogue.unicode_at(i)
				_expect(errs, code < 48 or code > 57, "[④ %s] 사연에 숫자가 있다" % name)
		if tree_path == COMMISSION_DIR:
			print("INFO T537 ⑤ 의뢰 트리의 밀착에서 끝내기 판 %d" % a_count)
	# ③ 시험 쪽: A 판 둘 이상, 본 조건이 첫 피 · 부위를 하나씩 덮는다
	_expect(errs, trial_a >= 2, "[③] 시험 쪽 A 판 %d (기대 2 이상)" % trial_a)
	_expect(errs, trial_kinds.has("FIRST_BLOOD") and trial_kinds.has("TARGET_PART"), "[③] 시험 쪽 A 판의 본 조건이 첫 피 · 부위를 다 덮지 않는다: %s" % str(trial_kinds.keys()))
	return _result(errs)
