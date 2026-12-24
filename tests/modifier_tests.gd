extends RefCounted
## T507~T509: 덧조건(계획 R08a C1, 결정 5000~5010). 덧조건이 없는 셈은 옛 셈 그대로(뜻이 있는 판은 뜻 줄 하나가 더 붙는다 — R13k2), 금지 클래스의 셈, 덧조건이 있는 의뢰의 점수.
## 기록은 손으로 짓는다. 로드한 자원은 고치지 않는다(사본 · 새 객체에만 대입).

const DT := preload("res://scripts/duel/duel_types.gd")
const ChainTests := preload("res://tests/chain_tests.gd")

const AR := DT.AttackResult
const SR := DT.StrikeResult
const PART := DT.Part
const DIR := DT.Direction
const DIST := DT.Distance

const HabitTests := preload("res://tests/habit_tests.gd")
const SelectScript := preload("res://scripts/commission/commission_select.gd")

const COMMISSION_DIR := "res://data/commissions"
const TRIAL_DIR := "res://data/trials"
const DUEL_PATH := "res://scenes/duel/duel.tscn"
const THRUST_TRIAL := "res://data/trials/r08a_no_thrust.tres"
const RETREAT_TRIAL := "res://data/trials/r08a_no_retreat.tres"

var _tree: SceneTree
var _live: Array[Node] = []


func list(tree: SceneTree) -> Array:
	_tree = tree
	return [
		{"id": "T510", "name": "시험 의뢰 데이터: 상대 · 그림 · 덧조건 · 같은 이름의 그림 · 사연 검사 · 플래그 비움 · 카드 줄 수 · 일정이 가리키지 않음", "fn": t510_trial_data},
		{"id": "T512", "name": "결투 화면의 금지: 조준 글의 경고 · 어긴 뒤의 최근 사건 글 · 코어의 조건 수 · 뛰어들기 귀띔과 _no_retreat", "fn": t512_duel_screen},
		{"id": "T507", "name": "덧조건 없는 셈은 그대로: 덧조건이 빈 의뢰의 evaluate · describe · explain이 옛 셈과 같고, 본 조건 여섯의 새 가상 함수는 기본값 (봇 통계 셈 5008의 근거)", "fn": t507_unchanged},
		{"id": "T508", "name": "금지 셈: ForbidCondition 셋(찌르기 · 물러섬 · 맞음)의 어김 · 감점 · 글 · 경고, 키가 빠진 이벤트는 0", "fn": t508_forbid},
		{"id": "T509", "name": "덧조건 있는 의뢰의 셈: 본 조건 − 감점(바닥 0 · 본 조건 0이면 그대로), describe · explain 줄 차례, 조합 열쇠, check_end", "fn": t509_commission_with_modifiers},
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


# ================================================================ T507

func t507_unchanged() -> String:
	var errs: Array[String] = []
	var records := _sample_records()
	var picked := 0
	var with_modifiers := 0
	for commission in CommissionLibrary.load_tree(COMMISSION_DIR):
		if not commission.modifiers.is_empty():
			with_modifiers += 1
			continue
		picked += 1
		var name := commission.resource_path.get_file()
		for i in records.size():
			var rec := records[i] as DuelRecord
			_expect(errs, commission.evaluate(rec) == _old_evaluate(commission, rec), "[② %s · 기록 %d] evaluate %d, 옛 셈 %d" % [name, i, commission.evaluate(rec), _old_evaluate(commission, rec)])
			if commission.conditions.size() == 1:
				# ⑤ 봇 통계의 옛 셈 roundi(float(Σ)/n)와 같은 수다(결정 5008 — 조건 하나뿐인 의뢰).
				var only := commission.conditions[0].evaluate(rec)
				_expect(errs, commission.evaluate(rec) == roundi(float(only) / 1), "[⑤ %s · 기록 %d] 조건 하나 셈 불일치" % [name, i])
		var want_lines := _old_describe(commission)
		if commission.intent != null:
			want_lines.append(commission.intent.describe())
		_expect(errs, commission.describe() == want_lines, "[③ %s] describe가 본 조건(+ 뜻 줄)만 이은 것과 다름" % name)
		_expect(errs, commission.explain(records[1] as DuelRecord) == _old_explain(commission, records[1] as DuelRecord), "[③ %s] explain이 본 조건만 이은 것과 다름" % name)
		_expect(errs, not commission.forbids_retreat(), "[④ %s] 덧조건이 없는데 물러섬 금지" % name)
	print("INFO T507 고른 판 %d · 덧조건 판 %d" % [picked, with_modifiers])
	_expect(errs, picked > 0, "[①] 고른 의뢰가 없다")
	var bases: Array[CommissionCondition] = [FirstBloodCondition.new(), TargetPartCondition.new(), DisarmCondition.new(), ThrowUndetectedCondition.new(), SparCondition.new(), HoldCondition.new()]
	var rec0 := records[0] as DuelRecord
	for condition in bases:
		var label := (condition.get_script() as Script).resource_path.get_file()
		_expect(errs, condition.penalty(rec0) == 0, "[④ %s] penalty 기본값이 0이 아니다" % label)
		_expect(errs, condition.breach_note({}) == "", "[④ %s] breach_note 기본값이 빈 글이 아니다" % label)
		_expect(errs, condition.warning_now(DIR.CENTER, DIST.ENGAGE) == "", "[④ %s] warning_now 기본값이 빈 글이 아니다" % label)
		_expect(errs, not condition.forbids_retreat(), "[④ %s] forbids_retreat 기본값이 참이다" % label)
	return "OK" if errs.is_empty() else " / ".join(errs)


## 옛 Commission.evaluate 그대로(덧조건 칸이 없던 때).
func _old_evaluate(commission: Commission, record: DuelRecord) -> int:
	var total := 0
	var count := 0
	for condition in commission.conditions:
		if condition != null:
			total += condition.evaluate(record)
			count += 1
	return roundi(float(total) / count) if count > 0 else 0


func _old_describe(commission: Commission) -> Array[String]:
	var lines: Array[String] = []
	for condition in commission.conditions:
		if condition != null:
			lines.append(condition.describe())
	return lines


func _old_explain(commission: Commission, record: DuelRecord) -> Array[String]:
	var lines: Array[String] = []
	for condition in commission.conditions:
		if condition != null:
			lines.append_array(condition.explain(record))
	return lines


func _sample_records() -> Array[DuelRecord]:
	var out: Array[DuelRecord] = []
	out.append(_record([], DT.EndReason.TIME_UP, 150.0))
	out.append(_record([_attack(5.0, AR.HIT, PART.TORSO)], DT.EndReason.CONDITION, 6.0))
	out.append(_record([_attack(5.0, AR.HIT, PART.HEAD)], DT.EndReason.CONDITION, 6.0))
	out.append(_record([_attack(3.0, AR.GRAZE, PART.TORSO), _attack(5.0, AR.GRAZE, PART.HEAD), _attack(7.0, AR.GRAZE, PART.SWORD_ARM), _attack(9.0, AR.HIT, PART.TORSO)], DT.EndReason.CONDITION, 10.0))
	out.append(_record([_stagger(4.0), _stagger(9.0), _stagger(14.0)], DT.EndReason.CONDITION, 15.0))
	out.append(_record([_strike(4.0, SR.HIT, {"posture_loss": 0})], DT.EndReason.CONDITION, 5.0))
	out.append(_record([_attack(2.0, AR.WHIFF, PART.TORSO), _dist(3.0, DIST.FAR, "player"), _attack(4.0, AR.BLOCKED, PART.TORSO), _attack(8.0, AR.HIT, PART.SWORD_HAND)], DT.EndReason.CONDITION, 9.0))
	return out


# ================================================================ T508

func t508_forbid() -> String:
	var errs: Array[String] = []
	var thrust := _forbid(ForbidCondition.Kind.THRUST)
	var retreat := _forbid(ForbidCondition.Kind.RETREAT)
	var touched := _forbid(ForbidCondition.Kind.TOUCHED)

	# 찌르기: 가운데 ATTACK은 결과와 상관없이 하나씩(런지 · 맞받음도)
	var thrusts: Array = []
	for result: int in [AR.WHIFF, AR.BLOCKED, AR.GRAZE, AR.HIT]:
		thrusts.append(_attack(1.0, result, PART.TORSO))
	thrusts.append(_attack(2.0, AR.HIT, PART.TORSO, {"lunge": true}))
	thrusts.append(_attack(3.0, AR.GRAZE, PART.TORSO, {"meet": &"hit"}))
	var not_thrusts: Array = [
		_attack(4.0, AR.HIT, PART.TORSO, {"direction": DIR.LEFT}),
		_attack(5.0, AR.HIT, PART.TORSO, {"direction": DIR.RIGHT}),
		{"type": DuelRecord.ATTACK_START, "t": 6.0, "direction": DIR.CENTER},
	]
	_expect(errs, thrust.breaches(_record(thrusts, DT.EndReason.NONE, 7.0)).size() == 6, "[찌르기] 어김 6이어야 함")
	_expect(errs, thrust.breaches(_record(not_thrusts, DT.EndReason.NONE, 7.0)).size() == 0, "[찌르기] 왼 · 오른 · ATTACK_START는 0이어야 함")
	_expect(errs, thrust.penalty(_record(thrusts + not_thrusts, DT.EndReason.NONE, 7.0)) == 150, "[찌르기] 감점 25 × 6")

	# 물러섬: 플레이어가 멀리로 물러선 것만
	var back: Array = [_dist(1.0, DIST.FAR, "player")]
	var not_back: Array = [
		_dist(2.0, DIST.FAR, "withdraw"), _dist(3.0, DIST.FAR, "opponent"), _dist(4.0, DIST.ENGAGE, "player"),
		_dist(5.0, DIST.ENGAGE, "shove"), _dist(6.0, DIST.ENGAGE, "bind"),
	]
	_expect(errs, retreat.breaches(_record(back, DT.EndReason.NONE, 7.0)).size() == 1, "[물러섬] FAR · player는 하나")
	_expect(errs, retreat.breaches(_record(not_back, DT.EndReason.NONE, 7.0)).size() == 0, "[물러섬] withdraw · opponent · 밀착→교전 · 밀치기 · 엉킴은 0")

	# 맞음: 자세 칸이 깎였거나 유효타
	var hurt: Array = [_strike(1.0, SR.GRAZE, {"posture_loss": 2}), _strike(2.0, SR.HIT, {"posture_loss": 0})]
	var safe: Array = [_strike(3.0, SR.BLOCKED, {"posture_loss": 0}), _strike(4.0, SR.WHIFF, {"posture_loss": 0})]
	_expect(errs, touched.breaches(_record(hurt, DT.EndReason.NONE, 5.0)).size() == 2, "[맞음] posture_loss 2 · HIT 둘이 어김")
	_expect(errs, touched.breaches(_record(safe, DT.EndReason.NONE, 5.0)).size() == 0, "[맞음] 막음 · 헛침은 0")

	# 키가 빠진 이벤트(결정 2211): 오류 없이 0
	var bare := _record([{"type": DuelRecord.ATTACK, "t": 1.0}, {"type": DuelRecord.DISTANCE, "t": 2.0}, {"type": DuelRecord.STRIKE, "t": 3.0}, {"t": 4.0}], DT.EndReason.NONE, 5.0)
	for f in [thrust, retreat, touched]:
		_expect(errs, (f as ForbidCondition).penalty(bare) == 0, "[키 없음 · kind %d] 감점이 0이 아니다" % (f as ForbidCondition).kind)

	# 감점 값
	var cheap := _forbid(ForbidCondition.Kind.THRUST, 10)
	_expect(errs, cheap.penalty(_record(thrusts, DT.EndReason.NONE, 7.0)) == 60, "[penalty_per 10] 10 × 6")

	# 글
	_expect(errs, thrust.describe().contains("25") and thrust.describe().contains("찌르기"), "[describe] 찌르기 · 값이 글에 든다: %s" % thrust.describe())
	_expect(errs, cheap.describe().contains("10"), "[describe] penalty_per 10이 글에 든다: %s" % cheap.describe())
	_expect(errs, retreat.describe().contains("물러서기"), "[describe] 물러섬 글: %s" % retreat.describe())
	_expect(errs, touched.describe().contains("맞기"), "[describe] 맞음 글: %s" % touched.describe())
	var zero_lines := thrust.explain(_record(not_thrusts, DT.EndReason.NONE, 7.0))
	_expect(errs, zero_lines.size() == 1 and zero_lines[0] == "찌르지 않았다 — 감점 없음", "[explain 0] %s" % str(zero_lines))
	var n_lines := thrust.explain(_record(thrusts, DT.EndReason.NONE, 7.0))
	_expect(errs, n_lines.size() == 1 and n_lines[0] == "찌르기 6번 — -25 x 6", "[explain N] %s" % str(n_lines))
	_expect(errs, retreat.explain(_record(not_back, DT.EndReason.NONE, 7.0))[0].contains("감점 없음"), "[explain 물러섬 0]")
	_expect(errs, touched.explain(_record(hurt, DT.EndReason.NONE, 5.0))[0] == "맞음 2번 — -25 x 2", "[explain 맞음 N] %s" % str(touched.explain(_record(hurt, DT.EndReason.NONE, 5.0))))

	# breach_note: 어긴 이벤트에만
	_expect(errs, thrust.breach_note(thrusts[0] as Dictionary) == "찌르기 — -25", "[breach_note 찌르기] %s" % thrust.breach_note(thrusts[0] as Dictionary))
	_expect(errs, thrust.breach_note(not_thrusts[0] as Dictionary) == "", "[breach_note 찌르기 아님]")
	_expect(errs, retreat.breach_note(back[0] as Dictionary) == "멀리로 물러섬 — -25", "[breach_note 물러섬] %s" % retreat.breach_note(back[0] as Dictionary))
	_expect(errs, retreat.breach_note(not_back[0] as Dictionary) == "", "[breach_note 물러섬 아님]")
	_expect(errs, touched.breach_note(hurt[0] as Dictionary) == "맞음 — -25", "[breach_note 맞음] %s" % touched.breach_note(hurt[0] as Dictionary))
	_expect(errs, touched.breach_note(safe[0] as Dictionary) == "", "[breach_note 맞음 아님]")

	# warning_now
	_expect(errs, thrust.warning_now(DIR.CENTER, DIST.FAR) != "", "[경고 찌르기] 가운데는 경고")
	_expect(errs, thrust.warning_now(DIR.LEFT, DIST.ENGAGE) == "" and thrust.warning_now(DIR.RIGHT, DIST.ENGAGE) == "", "[경고 찌르기] 왼 · 오른은 없음")
	_expect(errs, retreat.warning_now(DIR.CENTER, DIST.ENGAGE) != "", "[경고 물러섬] 교전은 경고")
	_expect(errs, retreat.warning_now(DIR.CENTER, DIST.FAR) == "" and retreat.warning_now(DIR.CENTER, DIST.CLOSE) == "", "[경고 물러섬] 멀리 · 밀착은 없음")
	for d: int in [DIR.LEFT, DIR.CENTER, DIR.RIGHT]:
		for s: int in [DIST.FAR, DIST.ENGAGE, DIST.CLOSE]:
			_expect(errs, touched.warning_now(d, s) == "", "[경고 맞음] 늘 빈 글")
	_expect(errs, retreat.forbids_retreat() and not thrust.forbids_retreat() and not touched.forbids_retreat(), "[forbids_retreat] 물러섬만 참")
	return "OK" if errs.is_empty() else " / ".join(errs)


# ================================================================ T509

func t509_commission_with_modifiers() -> String:
	var errs: Array[String] = []
	var hit_left := _attack(1.0, AR.HIT, PART.TORSO, {"direction": DIR.LEFT})
	var whiff := _attack(2.0, AR.WHIFF, PART.TORSO)

	# ① 첫 피 100 + 찌르기 둘 → 50
	var c1 := _commission([ForbidCondition.Kind.THRUST])
	_expect(errs, c1.evaluate(_record([hit_left, whiff, _attack(3.0, AR.BLOCKED, PART.TORSO)], DT.EndReason.CONDITION, 4.0)) == 50, "[①] 100 − 50")
	# ② 찌르기 다섯 → 바닥 0
	var five: Array = [hit_left]
	for i in 5:
		five.append(_attack(2.0 + i, AR.WHIFF, PART.TORSO))
	_expect(errs, c1.evaluate(_record(five, DT.EndReason.CONDITION, 8.0)) == 0, "[②] 바닥 0")
	# ③ 본 조건 0 + 찌르기 하나 → 0
	_expect(errs, c1.evaluate(_record([whiff], DT.EndReason.TIME_UP, 150.0)) == 0, "[③] 본 조건 0이면 0")
	# ④ 덧조건 둘의 감점이 더해진다
	var c2 := _commission([ForbidCondition.Kind.THRUST, ForbidCondition.Kind.RETREAT])
	var both: Array = [hit_left, whiff, _attack(3.0, AR.WHIFF, PART.TORSO), _dist(3.5, DIST.FAR, "player")]
	_expect(errs, c2.evaluate(_record(both, DT.EndReason.CONDITION, 4.0)) == 25, "[④] 100 − 50 − 25")
	_expect(errs, c2.forbids_retreat() and not c1.forbids_retreat(), "[④] Commission.forbids_retreat")
	# ⑤ describe · explain: 본 조건 줄 뒤에 덧조건 줄
	var rec := _record(both, DT.EndReason.CONDITION, 4.0)
	var desc := c2.describe()
	_expect(errs, desc.size() == 3 and desc[0] == c2.conditions[0].describe() and desc[1] == c2.modifiers[0].describe() and desc[2] == c2.modifiers[1].describe(), "[⑤] describe 차례: %s" % str(desc))
	var expl := c2.explain(rec)
	var want: Array[String] = []
	want.append_array(c2.conditions[0].explain(rec))
	want.append_array(c2.modifiers[0].explain(rec))
	want.append_array(c2.modifiers[1].explain(rec))
	_expect(errs, expl == want, "[⑤] explain 차례: %s" % str(expl))
	_expect(errs, c2.spares_injury_duel() == c2.conditions[0].spares_injury_duel(), "[⑤] spares_injury_duel은 본 조건만")
	# ⑥ 조합 열쇠
	var chain := ChainTests.new()
	var plain := _commission([])
	var k_none := chain._combo_key(plain) as String
	var k_thrust := chain._combo_key(c1) as String
	var k_retreat := chain._combo_key(_commission([ForbidCondition.Kind.RETREAT])) as String
	_expect(errs, k_none == "first_blood_condition.gd | (없음)", "[⑥] 덧조건 없는 열쇠가 옛 글과 다름: %s" % k_none)
	_expect(errs, k_none != k_thrust and k_none != k_retreat and k_thrust != k_retreat, "[⑥] 열쇠 셋이 달라야 함: %s / %s / %s" % [k_none, k_thrust, k_retreat])
	# ⑦ check_end는 어떤 기록에서도 ""
	for r: DuelRecord in _sample_records_with_forbidden():
		for modifier in c2.modifiers:
			_expect(errs, modifier.check_end(r) == "", "[⑦] check_end가 빈 글이 아니다")
	return "OK" if errs.is_empty() else " / ".join(errs)


func _sample_records_with_forbidden() -> Array[DuelRecord]:
	var out: Array[DuelRecord] = []
	out.append(_record([], DT.EndReason.TIME_UP, 150.0))
	out.append(_record([_attack(1.0, AR.HIT, PART.TORSO), _dist(2.0, DIST.FAR, "player"), _strike(3.0, SR.HIT, {"posture_loss": 2})], DT.EndReason.CONDITION, 4.0))
	return out


## 첫 피 본 조건 하나에 덧조건(kinds의 종류마다 하나)을 단 의뢰. 새 객체라 로드한 자원이 아니다.
func _commission(kinds: Array) -> Commission:
	var c := Commission.new()
	c.conditions.append(FirstBloodCondition.new())
	for kind: int in kinds:
		c.modifiers.append(_forbid(kind))
	return c


func _forbid(kind: int, per := 25) -> ForbidCondition:
	var f := ForbidCondition.new()
	f.kind = kind as ForbidCondition.Kind
	f.penalty_per = per
	return f


# ================================================================ T510 시험 의뢰 데이터 (계획 R08a C2, 결정 5007)

func t510_trial_data() -> String:
	var errs: Array[String] = []
	var trials: Array[Commission] = CommissionLibrary.load_tree(TRIAL_DIR)
	_expect(errs, trials.size() >= 2, "시험 의뢰가 둘 미만이다 (%d)" % trials.size())
	var portraits := {}
	for real in CommissionLibrary.load_tree(COMMISSION_DIR):
		if real.client_portrait != null:
			portraits[real.client_name] = real.client_portrait.resource_path
	var habit: RefCounted = HabitTests.new()
	var kinds: Array[int] = []
	for c in trials:
		var name := c.resource_path.get_file()
		_expect(errs, c.opponent != null and c.client_portrait != null, "[① %s] 상대 또는 그림이 없다" % name)
		_expect(errs, not c.conditions.is_empty(), "[① %s] 본 조건이 없다" % name)
		if name.begins_with("r08a_"):
			_expect(errs, not c.modifiers.is_empty(), "[① %s] 덧조건이 없다" % name)
		_expect(errs, c.resource_path.begins_with(TRIAL_DIR + "/") and not c.resource_path.begins_with(COMMISSION_DIR), "[⑥ %s] 경로가 시험 폴더가 아니다" % name)
		_expect(errs, portraits.has(c.client_name), "[② %s] 같은 이름의 진짜 의뢰가 없다 (%s)" % [name, c.client_name])
		if portraits.has(c.client_name) and c.client_portrait != null:
			_expect(errs, portraits[c.client_name] == c.client_portrait.resource_path, "[② %s] 그림 경로가 진짜 의뢰와 다르다" % name)
		var problems: Array = habit.call("_hint_problems", c, {})
		_expect(errs, problems.is_empty(), "[③ %s] 사연: %s" % [name, ", ".join(PackedStringArray(problems))])
		_expect(errs, c.sets_flags.is_empty() and c.requires_flags.is_empty() and c.excluded_flags.is_empty() and c.success_flags.is_empty(), "[④ %s] 플래그 칸이 비어 있지 않다" % name)
		_expect(errs, c.reputation_effect.values().all(func(v: Variant) -> bool: return int(v) == 0), "[④ %s] reputation_effect가 0이 아니다" % name)
		_expect(errs, SelectScript.story_lines(c) <= SelectScript.STORY_LINES, "[⑤ %s] 사연 %d줄 (한도 %d)" % [name, SelectScript.story_lines(c), SelectScript.STORY_LINES])
		_expect(errs, SelectScript.condition_lines(c) <= SelectScript.COND_LINES, "[⑤ %s] 조건 글 %d줄 (한도 %d)" % [name, SelectScript.condition_lines(c), SelectScript.COND_LINES])
		for modifier in c.modifiers:
			if modifier is ForbidCondition:
				kinds.append(int((modifier as ForbidCondition).kind))
	_expect(errs, kinds.has(ForbidCondition.Kind.THRUST) and kinds.has(ForbidCondition.Kind.RETREAT), "[⑦] R08a의 THRUST · RETREAT 하나씩이 없다 (%s)" % str(kinds))
	for dir in ["res://data/days", "res://data/tales", "res://data/story"]:
		for path in _tres_mentioning(dir, "data/trials"):
			errs.append("[⑥] %s가 data/trials를 가리킨다" % path)
	if FileAccess.file_exists("res://data/day_schedule.tres"):
		_expect(errs, not FileAccess.get_file_as_string("res://data/day_schedule.tres").contains("data/trials"), "[⑥] day_schedule.tres가 data/trials를 가리킨다")
	return "OK" if errs.is_empty() else " / ".join(errs)


func _tres_mentioning(dir_path: String, needle: String) -> Array[String]:
	var out: Array[String] = []
	var dir := DirAccess.open(dir_path)
	if dir == null:
		return out
	for sub in dir.get_directories():
		out.append_array(_tres_mentioning(dir_path + "/" + sub, needle))
	for file in dir.get_files():
		if file.ends_with(".tres") and FileAccess.get_file_as_string(dir_path + "/" + file).contains(needle):
			out.append(dir_path + "/" + file)
	return out


# ================================================================ T512 결투 화면의 금지 (계획 R08a C2, 결정 5003 · 5004 · 5010)

func t512_duel_screen() -> String:
	var errs: Array[String] = []
	var thrust := load(THRUST_TRIAL).duplicate(true) as Commission
	var retreat := load(RETREAT_TRIAL).duplicate(true) as Commission
	# ① 교전 · 가운데는 경고, 왼쪽은 없다.
	var duel := _spawn(thrust)
	var core := duel.get("core") as DuelCore
	var center_text := _aim_text(duel, DIR.CENTER, DT.Height.MID)
	_expect(errs, center_text.contains("찌르기 금지"), "[①] 가운데 조준 글에 '찌르기 금지'가 없다: %s" % center_text)
	var left_text := _aim_text(duel, DIR.LEFT, DT.Height.MID)
	_expect(errs, not left_text.contains("찌르기 금지"), "[①] 왼쪽 조준 글에 '찌르기 금지'가 있다: %s" % left_text)
	# ⑤ 덧조건이 코어의 conditions에 들지 않는다.
	_expect(errs, core.conditions.size() == thrust.conditions.size(), "[⑤] 코어의 조건 수 %d (의뢰 %d)" % [core.conditions.size(), thrust.conditions.size()])
	# ⑧ 거짓: 찌르기 시험
	_expect(errs, not bool((duel.get("_opponent_view") as Node).get("_no_retreat")), "[⑧] 찌르기 시험에서 _no_retreat가 참")
	# ④ 가운데로 한 번 눌러 ATTACK이 난 뒤 최근 사건 글에 "금지 어김".
	core.set_aim(DIR.CENTER, DT.Height.MID)
	core.press_attack()
	_advance_until(duel, Callable(self, "_has_attack").bind(core))
	duel.call("advance", 1.0 / 60.0)
	var log_text := (duel.get_node("HUD").get("_log_label") as Label).text
	_expect(errs, log_text.contains("금지 어김"), "[④] 최근 사건 글에 '금지 어김'이 없다: %s" % log_text)
	_expect(errs, not core.ended, "[④] 찌르기 한 번에 판이 끝났다")
	_free_live()
	# ② 덧조건 없는 사본: 왼쪽 글이 ①의 왼쪽 글과 글자까지 같다.
	var plain := thrust.duplicate(true) as Commission
	var no_mods: Array[CommissionCondition] = []
	plain.modifiers = no_mods
	var plain_duel := _spawn(plain)
	var plain_left := _aim_text(plain_duel, DIR.LEFT, DT.Height.MID)
	_expect(errs, plain_left == left_text, "[②] 덧조건 없는 사본의 왼쪽 글이 다르다: '%s' / '%s'" % [plain_left, left_text])
	_expect(errs, not bool((plain_duel.get("_opponent_view") as Node).get("_no_retreat")), "[⑧] 덧조건 없는 사본에서 _no_retreat가 참")
	_free_live()
	# ③ 물러섬 시험: 교전은 경고, 밀착 · 멀리는 없다. ⑧ _no_retreat 참.
	var r_duel := _spawn(retreat)
	var r_core := r_duel.get("core") as DuelCore
	r_core.distance = DIST.ENGAGE
	var engage_text := _aim_text(r_duel, DIR.LEFT, DT.Height.MID)
	_expect(errs, engage_text.contains("물러서면"), "[③] 교전의 조준 글에 '물러서면'이 없다: %s" % engage_text)
	r_core.distance = DIST.CLOSE
	_expect(errs, not _aim_text(r_duel, DIR.LEFT, DT.Height.MID).contains("물러서면"), "[③] 밀착의 조준 글에 '물러서면'이 있다")
	r_core.distance = DIST.FAR
	_expect(errs, not _aim_text(r_duel, DIR.LEFT, DT.Height.MID).contains("물러서면"), "[③] 멀리의 조준 글에 '물러서면'이 있다")
	_expect(errs, bool((r_duel.get("_opponent_view") as Node).get("_no_retreat")), "[⑧] 물러섬 시험에서 _no_retreat가 거짓")
	_free_live()
	# ⑦ 뛰어들기 예비 동작의 귀띔.
	var dive_duel := _spawn(retreat)
	var dive_core := dive_duel.get("core") as DuelCore
	var found := _advance_until(dive_duel, Callable(self, "_in_dive_tell").bind(dive_core), 5400)
	if found:
		var plain_hint := OpponentView.tell_texts(dive_core, false)[1]
		_expect(errs, plain_hint == OpponentView.tell_texts(dive_core, false, false)[1], "[⑦] 두 인자와 세 인자(false)의 귀띔이 다르다")
		_expect(errs, plain_hint.contains("멀리 물러서거나 막아라"), "[⑦] 기본 귀띔에 '멀리 물러서거나 막아라'가 없다: %s" % plain_hint)
		var held := OpponentView.tell_texts(dive_core, false, true)[1]
		_expect(errs, held.contains("막아라") and not held.contains("물러서"), "[⑦] 금지 판의 귀띔이 금지된 답을 권한다: %s" % held)
		_expect(errs, OpponentView.tell_texts(dive_core, true, true)[1] == OpponentView.tell_texts(dive_core, true)[1], "[⑦] 밀착에서 시작한 귀띔이 금지 여부로 달라진다")
	else:
		errs.append("[⑦] 로렌초의 뛰어들기 예비 동작에 닿지 못했다")
	_free_live()
	# ⑥ 자유 결투: 덧말이 없다.
	var free_duel := _spawn(null)
	var free_text := _aim_text(free_duel, DIR.CENTER, DT.Height.MID)
	_expect(errs, not free_text.contains("금지") and not free_text.contains("물러서면"), "[⑥] 자유 결투의 조준 글이 달라졌다: %s" % free_text)
	_expect(errs, not bool((free_duel.get("_opponent_view") as Node).get("_no_retreat")), "[⑧] 자유 결투에서 _no_retreat가 참")
	_free_live()
	return "OK" if errs.is_empty() else " / ".join(errs)


func _spawn(commission: Commission) -> Node:
	var duel: Node = (load(DUEL_PATH) as PackedScene).instantiate()
	duel.set("commission", commission)
	duel.set("mouse_aim_enabled", false)
	duel.set("rng_seed", 1)
	_tree.root.add_child(duel)
	_live.append(duel)
	return duel


func _aim_text(duel: Node, direction: int, height: int) -> String:
	(duel.get("core") as DuelCore).set_aim(direction, height)
	duel.call("advance", 1.0 / 60.0)
	return (duel.get_node("HUD").get("_aim_label") as Label).text


func _advance_until(duel: Node, cond: Callable, max_frames := 1800) -> bool:
	var frames := 0
	while not cond.call():
		if (duel.get("core") as DuelCore).ended or frames >= max_frames:
			return false
		duel.call("advance", 1.0 / 60.0)
		frames += 1
	return true


func _has_attack(core: DuelCore) -> bool:
	return not core.record.of_type(DuelRecord.ATTACK).is_empty()


func _in_dive_tell(core: DuelCore) -> bool:
	return core.brain.state == DT.OpponentState.TELL and core.brain.current_attack != null and core.brain.current_attack.dive


# ================================================================ 이벤트 짓기

func _attack(t: float, result: int, part: int, extra := {}) -> Dictionary:
	var ev := {"type": DuelRecord.ATTACK, "t": t, "result": result, "part": part, "direction": DIR.CENTER, "height": DT.Height.MID,
		"distance": DIST.ENGAGE, "pressed_distance": DIST.ENGAGE, "lunge": false}
	ev.merge(extra, true)
	return ev


func _strike(t: float, result: int, extra := {}) -> Dictionary:
	var ev := {"type": DuelRecord.STRIKE, "t": t, "result": result, "situation": -1, "recovery": 0.0}
	ev.merge(extra, true)
	return ev


func _stagger(t: float) -> Dictionary:
	return {"type": DuelRecord.STAGGER_START, "t": t, "end_time": t + 3.0}


func _dist(t: float, distance: int, by: String) -> Dictionary:
	return {"type": DuelRecord.DISTANCE, "t": t, "distance": distance, "by": by}


func _record(events: Array, reason: int, elapsed: float) -> DuelRecord:
	var rec := DuelRecord.new()
	for ev in events:
		rec.add(ev as Dictionary)
	rec.elapsed = elapsed
	if reason != DT.EndReason.NONE:
		rec.ended = true
		rec.end_reason = reason
	return rec
