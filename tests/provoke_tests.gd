extends RefCounted
## T519: 끌어내기 셈(계획 R08d C1, 결정 5034~5038). 메모리의 ProvokeCondition과 손으로 지은 기록만 쓴다.
## T521: 헛치게 함의 여유 — W3(결정 5042). 로드한 자원은 읽기만 하고, 코어에 넣는 상대는 사본이다.
## T520: 끌어내기 데이터(결정 5039 · 5040). T522: 결투 화면의 게이지(결정 5037). 화면에 띄우는 의뢰는 사본이다.

const Core := preload("res://tests/core_tests.gd")
const ChainTests := preload("res://tests/chain_tests.gd")
const DT := preload("res://scripts/duel/duel_types.gd")

const R := DT.StrikeResult
const AR := DT.AttackResult
const PART := DT.Part

const DELTA := 1.0 / 60.0
const SERAFINA_PATH := "res://data/opponents/opponent_04.tres"
const BRUNO_PATH := "res://data/opponents/opponent_02.tres"
const RAPIER_PATH := "res://data/weapons/rapier.tres"
const FLOOR_SLACK := 0.30
const WIDE_SLACK := 0.5
const TRIAL_DIR := "res://data/trials"
const COMMISSION_DIR := "res://data/commissions"
const DUEL_PATH := "res://scenes/duel/duel.tscn"
const PROVOKE_TRIAL_TRIGGERS: Array[int] = [HabitData.Trigger.WHIFFED, HabitData.Trigger.CLOSE_TELLS, HabitData.Trigger.GRAZED_PART]
const PROVOKE_COUNT_WORDS := {1: "한 번", 2: "두 번", 3: "세 번"}
const ORDINALS := {2: "둘째", 3: "셋째", 4: "넷째"}
const PROVOKE_TRIALS: Array[String] = [
	"res://data/trials/r08d_baker_shove.tres",
	"res://data/trials/r08d_hive_raise.tres",
	"res://data/trials/r08d_rival_dive.tres",
]

var _h := Core.new()
var _core: DuelCore
var _st: Dictionary = {}
var _tree: SceneTree
var _live: Array[Node] = []


func list(tree: SceneTree) -> Array:
	_tree = tree
	return [
		{"id": "T545", "name": "끌어내기의 발동 조건 글(R09e2 5165 · 5166): 칸이 버릇과 맞음 · 찬 판 · 글 높이 · 글자 · 사연 말 · 모두 찬다", "fn": t545_trigger_note},
		{"id": "T520", "name": "끌어내기 데이터: 두 트리의 규칙(본 조건 하나 · 칸 범위 · 연속 막힘 상대 금지) · 시험 쪽 트리거 셋 · 사연의 말 규칙 · 의뢰 수", "fn": t520_provoke_data},
		{"id": "T522", "name": "결투 화면의 끌어내기: 시험 의뢰 셋의 조건 · 게이지 글 · 조건 칸의 줄 수", "fn": t522_duel_screen},
		{"id": "T519", "name": "끌어내기 셈: 받아냄 · 패턴 · 점수 · 부위 판 · 끝 뒤 · 글 · 게이지 · 귀띔 · 덮지 않은 것 · 조합 열쇠", "fn": t519_provoke_math},
		{"id": "T521", "name": "헛치게 함의 여유(W3): 세라피나의 여유 최솟값 · 단마다 넉넉한 공격 몫 · 코어에서 물러서 헛치게 하고 돌아오면 반응", "fn": t521_whiff_slack},
	]


func cleanup() -> void:
	cleanup_live()
	_core = null
	_h.cleanup()
	_h = null


func _expect(errs: Array[String], cond: bool, msg: String) -> void:
	if not cond:
		errs.append(msg)


func _result(errs: Array[String]) -> String:
	return "OK" if errs.is_empty() else " / ".join(errs)


# ================================================================ 기록 도우미

func _tell(t: float, habit := true) -> Dictionary:
	return {"type": DuelRecord.TELL_START, "t": t, "is_habit": habit}


func _strike(t: float, result: int, extra := {}) -> Dictionary:
	var ev := {"type": DuelRecord.STRIKE, "t": t, "result": result}
	ev.merge(extra, true)
	return ev


func _att(t: float, result: int, part: int) -> Dictionary:
	return {"type": DuelRecord.ATTACK, "t": t, "result": result, "part": part}


func _stagger(t: float) -> Dictionary:
	return {"type": DuelRecord.STAGGER_START, "t": t, "end_time": t + 3.0}


## 반응 n번을 막아 받아낸 기록 조각.
func _got(n: int) -> Array:
	var out: Array = []
	for i in n:
		out.append(_tell(1.0 + i))
		out.append(_strike(1.5 + i, R.BLOCKED))
	return out


func _rec(events: Array) -> DuelRecord:
	var rec := DuelRecord.new()
	for ev: Dictionary in events:
		rec.add(ev)
	rec.elapsed = 30.0
	rec.ended = true
	rec.end_reason = DT.EndReason.CONDITION
	return rec


func _want_walk(errs: Array[String], label: String, cond: ProvokeCondition, events: Array, want: Dictionary) -> void:
	var w: Dictionary = cond.walk(_rec(events))
	for key: String in want:
		_expect(errs, w[key] == want[key], "[%s] %s: %s (기대 %s)" % [label, key, str(w[key]), str(want[key])])


func _score(cond: ProvokeCondition, events: Array) -> int:
	return cond.evaluate(_rec(events))


# ================================================================ T519

func t519_provoke_math() -> String:
	var errs: Array[String] = []
	var p := ProvokeCondition.new()
	var pl := ProvokeCondition.new()
	pl.finish_part = PART.LEGS
	var torso := _att(9.0, AR.HIT, PART.TORSO)
	# ① 받아냄
	_want_walk(errs, "①막힘", p, [_tell(1.0), _strike(2.0, R.BLOCKED)], {"received": 1, "drawn": 1})
	_want_walk(errs, "①패리", p, [_tell(1.0), _strike(2.0, R.PARRIED)], {"received": 1})
	_want_walk(errs, "①헛침", p, [_tell(1.0), _strike(2.0, R.WHIFF)], {"received": 0, "dodged": 1, "spoiled": 0})
	var flee: Array = [_tell(1.0), _strike(2.0, R.WHIFF), _tell(3.0), _strike(4.0, R.WHIFF), torso]
	_want_walk(errs, "①물러서기만", p, flee, {"received": 0, "dodged": 2})
	_expect(errs, _score(p, flee) == 50, "[①] 물러서기만 점수 %d" % _score(p, flee))
	_want_walk(errs, "①스침", p, [_tell(1.0), _strike(2.0, R.GRAZE)], {"received": 0, "spoiled": 1})
	_want_walk(errs, "①맞음", p, [_tell(1.0), _strike(2.0, R.HIT)], {"received": 0, "spoiled": 1})
	_want_walk(errs, "①밀려남", p, [_tell(1.0), _strike(2.0, R.BLOCKED, {"shove": true})], {"received": 0, "spoiled": 1})
	# ② 패턴
	_want_walk(errs, "②이어 막음", p, [_tell(1.0), _strike(2.0, R.BLOCKED, {"next_strike": 2.0}), _strike(3.0, R.BLOCKED)], {"received": 1})
	_want_walk(errs, "②뒤가 스침", p, [_tell(1.0), _strike(2.0, R.BLOCKED, {"next_strike": 2.0}), _strike(3.0, R.GRAZE)], {"received": 0, "spoiled": 1})
	_want_walk(errs, "②보통 공격", p, [_tell(1.0, false), _strike(2.0, R.BLOCKED)], {"drawn": 0, "received": 0})
	_want_walk(errs, "②끊긴 반응", p, [_tell(1.0), _tell(2.0, false), _strike(3.0, R.BLOCKED)], {"drawn": 1, "received": 0})
	_want_walk(errs, "②무너짐", p, [_tell(1.0), _stagger(1.5), _strike(2.0, R.BLOCKED)], {"received": 0})
	# ③ 점수
	var scores: Array[int] = [50, 75, 100, 100]
	for n in 4:
		var events: Array = _got(n)
		events.append(torso)
		_expect(errs, _score(p, events) == scores[n], "[③] 받아냄 %d: %d" % [n, _score(p, events)])
	_expect(errs, _score(p, []) == 0, "[③] 유효타 없음")
	var hat_only: Array = _got(2)
	hat_only.append(_att(9.0, AR.HIT, PART.HAT))
	_expect(errs, _score(p, hat_only) == 0 and p.check_end(_rec(hat_only)) == "", "[③] 모자 유효타는 끝내지 않음")
	var head: Array = _got(2)
	head.append(_att(9.0, AR.HIT, PART.HEAD))
	_expect(errs, _score(p, head) == 100, "[③] 머리 유효타 %d" % _score(p, head))
	var head_none: Array = [_att(9.0, AR.HIT, PART.HEAD)]
	_expect(errs, _score(p, head_none) == 50 and p.check_end(_rec(head_none)) != "", "[③] 머리 유효타는 끝냄")
	var p3 := ProvokeCondition.new()
	p3.count = 3
	var one_of_three: Array = _got(1)
	one_of_three.append(torso)
	_expect(errs, _score(p3, one_of_three) == 50, "[③] N 3 · 받아냄 1: %d" % _score(p3, one_of_three))
	var p60 := ProvokeCondition.new()
	p60.short_penalty = 60
	_expect(errs, _score(p60, [torso]) == 0, "[③] 바닥")
	# ④ 부위 판
	var stray_run: Array = _got(2)
	stray_run.append(torso)
	stray_run.append(_att(10.0, AR.HIT, PART.LEGS))
	_want_walk(errs, "④", pl, stray_run, {"strays": 1, "finished": true, "finish_part_hit": PART.LEGS})
	_expect(errs, _score(pl, stray_run) == 70, "[④] 점수 %d" % _score(pl, stray_run))
	var torso_only: Array = _got(2)
	torso_only.append(torso)
	_expect(errs, pl.check_end(_rec(torso_only)) == "", "[④] 다른 곳은 끝내지 않음")
	# ⑤ 끝 뒤는 걷지 않음
	var after_end: Array = [torso, _tell(10.0), _strike(11.0, R.BLOCKED)]
	_want_walk(errs, "⑤", p, after_end, {"received": 0})
	_expect(errs, _score(p, after_end) == 50, "[⑤] 점수")
	# ⑥ describe
	_expect(errs, p.describe() == "버릇 끌어내기 — 버릇의 반응을 2번 막거나 받아넘긴 뒤 유효타. 피하거나 밀려나면 세지 않고, 모자라면 하나에 -25.", "[⑥] P 글: %s" % p.describe())
	_expect(errs, pl.describe() == "버릇 끌어내기 — 버릇의 반응을 2번 막거나 받아넘긴 뒤 다리에 유효타. 모자라면 하나에 -25, 다른 곳 유효타는 -30.", "[⑥] PL 글: %s" % pl.describe())
	# ⑦ check_end · explain
	_expect(errs, p.check_end(_rec(torso_only)) == "버릇을 받아낸 뒤 몸통에 유효타", "[⑦] 끝 글 a: %s" % p.check_end(_rec(torso_only)))
	_expect(errs, " | ".join(p.explain(_rec(torso_only))) == "몸통에 유효타 — 100점에서 시작 | 버릇을 2번 받아냈다 — 감점 없음", "[⑦] 줄 a: %s" % " | ".join(p.explain(_rec(torso_only))))
	var spoiled_run: Array = _got(1)
	spoiled_run.append_array([_tell(5.0), _strike(6.0, R.HIT), _att(9.0, AR.HIT, PART.LEGS)])
	_expect(errs, p.check_end(_rec(spoiled_run)) == "다리에 유효타 — 버릇 1/2", "[⑦] 끝 글 b: %s" % p.check_end(_rec(spoiled_run)))
	_expect(errs, " | ".join(p.explain(_rec(spoiled_run))) == "다리에 유효타 — 100점에서 시작 | 버릇을 1/2번 받아냈다 — -25 x 1 | 받다가 맞거나 밀려난 반응 1 — 세지 않음", "[⑦] 줄 b: %s" % " | ".join(p.explain(_rec(spoiled_run))))
	var dodged_run: Array = _got(1)
	dodged_run.append_array([_tell(5.0), _strike(6.0, R.WHIFF), torso])
	_expect(errs, " | ".join(p.explain(_rec(dodged_run))) == "몸통에 유효타 — 100점에서 시작 | 버릇을 1/2번 받아냈다 — -25 x 1 | 물러서 헛치게 한 반응 1 — 세지 않음", "[⑦] 줄 c: %s" % " | ".join(p.explain(_rec(dodged_run))))
	_expect(errs, " | ".join(pl.explain(_rec(stray_run))) == "다리에 유효타 — 100점에서 시작 | 버릇을 2번 받아냈다 — 감점 없음 | 다른 곳 유효타 1회 — -30", "[⑦] 줄 PL: %s" % " | ".join(pl.explain(_rec(stray_run))))
	_expect(errs, " | ".join(p.explain(_rec([]))) == "유효타를 넣지 못했다 — 0점", "[⑦] 끝냄 없음")
	# ⑧ live_meter
	var m1: Dictionary = p.live_meter(_rec(_got(1)))
	_expect(errs, m1.get("label") == "버릇" and m1.get("value") == 50 and m1.get("text") == "버릇 받아냄 1/2", "[⑧] 하나: %s" % str(m1))
	var m3: Dictionary = p.live_meter(_rec(_got(3)))
	_expect(errs, m3.get("value") == 100 and m3.get("text") == "버릇 받아냄 2/2", "[⑧] 셋: %s" % str(m3))
	# ⑨ stagger_hint
	_expect(errs, p.stagger_hint(_rec(_got(1))) == "치지 마라 — 버릇 1/2", "[⑨] 하나: %s" % p.stagger_hint(_rec(_got(1))))
	_expect(errs, p.stagger_hint(_rec(_got(2))) == "", "[⑨] 둘")
	_expect(errs, p.stagger_hint(_rec([torso])) == "", "[⑨] 끝난 기록")
	# ⑩ 덮지 않은 것
	var any := _rec(_got(1))
	_expect(errs, p.opening_hint(any, 0.7) == "" and p.attack_note(any) == "" and p.end_moment(any) == &"", "[⑩] 빈 귀띔")
	_expect(errs, not p.spares_injury_duel() and p.penalty(any) == 0 and p.clock_mark(10.0) == "", "[⑩] 덧조건 함수")
	# ⑪ 의뢰와 조합 열쇠
	var conds: Array[CommissionCondition] = [p]
	var plconds: Array[CommissionCondition] = [pl]
	var c := Commission.new()
	c.conditions = conds
	c.opponent = load(BRUNO_PATH)
	var cl := Commission.new()
	cl.conditions = plconds
	cl.opponent = load(BRUNO_PATH)
	var run75: DuelRecord = _rec(_got(1) + [torso])
	_expect(errs, c.evaluate(run75) == p.evaluate(run75), "[⑪] 의뢰 점수 %d / %d" % [c.evaluate(run75), p.evaluate(run75)])
	var chain := ChainTests.new()
	var key: String = chain._combo_key(c)
	var key_l: String = chain._combo_key(cl)
	_expect(errs, key != key_l, "[⑪] 열쇠가 같다: %s" % key)
	_expect(errs, key.begins_with("provoke_condition.gd | ") and key_l.begins_with("provoke_condition.gd:5 | "), "[⑪] 열쇠 꼴: %s / %s" % [key, key_l])
	return _result(errs)


# ================================================================ T520

## T545: 끌어내기의 발동 조건 글(R09e2 5165 · 5166). 글의 꼴은 꼴 B(구현자 어림 — 높이는 ③이 잰다, 넘으면 꼴 C로).
func t545_trigger_note() -> String:
	var errs: Array[String] = []
	var filled: Array[String] = []
	var empty: Array[String] = []
	var trees: Array[Commission] = CommissionLibrary.load_tree(COMMISSION_DIR)
	trees.append_array(CommissionLibrary.load_tree(TRIAL_DIR))
	var body: Font = ThemeDB.get_project_theme().default_font
	for c in trees:
		for cond in c.conditions:
			var pc := cond as ProvokeCondition
			if pc == null:
				continue
			var stem := c.resource_path.get_file()
			if pc.trigger_note == "":
				print("INFO T545 ② 빈 판 %s" % stem)
				empty.append(stem)
				continue
			filled.append(stem)
			var habit: HabitData = c.opponent.habits[0] if c.opponent != null and not c.opponent.habits.is_empty() else null
			if habit == null:
				errs.append("[① %s] 상대에 버릇이 없다" % stem)
				continue
			var note := pc.trigger_note
			_expect(errs, note.contains("%d번" % habit.count), "[① %s] 칸 '%s'에 '%d번'이 없다" % [stem, note, habit.count])
			if habit.trigger == HabitData.Trigger.GRAZED_PART:
				var want := "어디든" if habit.part < 0 else String(DuelTypes.PART_NAMES[habit.part])
				_expect(errs, note.contains("스치") and note.contains(want), "[① %s] 스친 부위 버릇인데 칸 '%s'에 '스치' · '%s'가 없다" % [stem, note, want])
			elif habit.trigger == HabitData.Trigger.WHIFFED:
				_expect(errs, note.contains("헛치") or note.contains("물러"), "[① %s] 헛치게 함 버릇인데 칸 '%s'에 말이 없다" % [stem, note])
			elif habit.trigger == HabitData.Trigger.CLOSE_TELLS:
				_expect(errs, note.contains("붙"), "[① %s] 붙어 있음 버릇인데 칸 '%s'에 '붙'이 없다" % [stem, note])
			var height := body.get_multiline_string_size(pc.describe(), HORIZONTAL_ALIGNMENT_LEFT, 310, 16).y
			print("INFO T545 ③ %s 조건 글 높이 %.0f" % [stem, height])
			_expect(errs, height <= 57.5, "[③ %s] 조건 글 높이 %.0f (57.5 안이어야 함 — 넘으면 꼴 C로)" % [stem, height])
			var paras := c.dialogue.split("\n")
			# 붙어 있음은 귀띔이 처음부터 '셋째에 밀친다'였다 — 첫 문단을 안 건드린다(R09g 5192)
			var first_word: String = String(ORDINALS.get(habit.count + 1, "?")) if habit.trigger == HabitData.Trigger.CLOSE_TELLS else String(PROVOKE_COUNT_WORDS.get(habit.count, "네 번"))
			# 갈래 있는 장 열쇠는 사연이 한 문단이다(story_text.gd 360행 · 계획 203 결정 3254 — 3076의 꼴)
			var one_para := stem == "posted_nino.tres"
			_expect(errs, (one_para or paras.size() >= 2) and String(paras[0]).contains(first_word), "[⑤ %s] 첫 문단에 버릇 수의 말이 없다" % stem)
			_expect(errs, (String(paras[0]) if one_para else (String(paras[1]) if paras.size() >= 2 else "")).contains("일부러"), "[⑤ %s] 둘째 문단에 '일부러'가 없다" % stem)
	filled.sort()
	print("INFO T545 ② 찬 판 %s" % str(filled))
	print("INFO T545 ② 찬 판 %s" % str(filled))
	_expect(errs, empty.is_empty(), "[②] 칸이 빈 끌어내기 판 %s — 끌어내기 판은 모두 발동 조건을 말한다(R09g 5192)" % str(empty))
	# ④ 글자
	var mem := ProvokeCondition.new()
	mem.trigger_note = "상대를 어디든 3번 스치면"
	mem.finish_part = DuelTypes.Part.SWORD_HAND
	_expect(errs, mem.describe() == "버릇 끌어내기 — 상대를 어디든 3번 스치면 나오는 반응을 2번 막거나 받아넘긴 뒤 %s에 유효타. 모자라면 -25씩, 다른 곳 -30." % DuelTypes.PART_NAMES[DuelTypes.Part.SWORD_HAND], "[④] finish_part 글 %s" % mem.describe())
	mem.finish_part = -1
	_expect(errs, mem.describe() == "버릇 끌어내기 — 상대를 어디든 3번 스치면 나오는 반응을 2번 막거나 받아넘긴 뒤 유효타. 모자라면 -25씩, 피하면 안 셈.", "[④] 끝 부위 −1의 글 %s" % mem.describe())
	mem.trigger_note = ""
	_expect(errs, mem.describe() == "버릇 끌어내기 — 버릇의 반응을 2번 막거나 받아넘긴 뒤 유효타. 피하거나 밀려나면 세지 않고, 모자라면 하나에 -25.", "[④] 빈 칸의 옛 글(−1) %s" % mem.describe())
	mem.finish_part = DuelTypes.Part.SWORD_HAND
	_expect(errs, mem.describe() == "버릇 끌어내기 — 버릇의 반응을 2번 막거나 받아넘긴 뒤 %s에 유효타. 모자라면 하나에 -25, 다른 곳 유효타는 -30." % DuelTypes.PART_NAMES[DuelTypes.Part.SWORD_HAND], "[④] 빈 칸의 옛 글 %s" % mem.describe())
	return _result(errs)


func t520_provoke_data() -> String:
	var errs: Array[String] = []
	var trial_triggers := {}
	var provoke_real := 0
	var trials: Array[Commission] = CommissionLibrary.load_tree(TRIAL_DIR)
	var real: Array[Commission] = CommissionLibrary.load_tree(COMMISSION_DIR)
	for tree: Array[Commission] in [trials, real]:
		for c: Commission in tree:
			var name := c.resource_path.get_file()
			for mod in c.modifiers:
				_expect(errs, not (mod is ProvokeCondition), "[① %s] 덧조건 칸에 끌어내기가 든다" % name)
			var provoke: ProvokeCondition = null
			var count := 0
			for cond in c.conditions:
				if cond is ProvokeCondition:
					count += 1
					provoke = cond as ProvokeCondition
			if count == 0:
				continue
			_expect(errs, count == 1 and c.conditions.size() == 1, "[① %s] 본 조건이 끌어내기 하나가 아니다(끌어내기 %d, 전체 %d)" % [name, count, c.conditions.size()])
			_expect(errs, provoke.count >= 1 and provoke.count <= 3, "[① %s] 받아낼 수 %d가 1~3 밖" % [name, provoke.count])
			_expect(errs, provoke.short_penalty > 0, "[① %s] 모자람 감점 %d" % [name, provoke.short_penalty])
			_expect(errs, provoke.hit_penalty > 0, "[① %s] 다른 곳 감점 %d" % [name, provoke.hit_penalty])
			_expect(errs, provoke.finish_part == -1 or (provoke.finish_part >= 0 and provoke.finish_part <= 5), "[① %s] 끝낼 부위 %d" % [name, provoke.finish_part])
			if provoke.finish_part == PART.HAT:
				_expect(errs, c.opponent_wears_hat, "[① %s] 모자를 끝낼 부위로 골랐는데 상대가 모자를 안 쓴다" % name)
			_expect(errs, c.opponent != null and c.opponent.habits.size() >= 1, "[① %s] 상대에게 버릇이 없다" % name)
			if c.opponent != null:
				for habit in c.opponent.habits:
					_expect(errs, habit.trigger != HabitData.Trigger.BLOCKED_STREAK, "[① %s] 연속 막힘 버릇의 상대" % name)
					if tree == trials:
						trial_triggers[int(habit.trigger)] = true
			if tree == real:
				provoke_real += 1
			# ③ 사연의 말 규칙
			var paragraphs := c.dialogue.split("\n", false)
			# 갈래 있는 장 열쇠는 사연이 한 문단이다(story_text.gd 360행 · 계획 203 결정 3254 — 3076의 꼴)
			var second: String = paragraphs[1] if paragraphs.size() >= 2 else (paragraphs[0] if name == "posted_nino.tres" else "")
			var word: String = PROVOKE_COUNT_WORDS.get(provoke.count, "")
			_expect(errs, word != "" and second.contains(word), "[③ %s] 둘째 문단에 '%s'이 없다" % [name, word])
			_expect(errs, second.contains("받아내"), "[③ %s] 둘째 문단에 '받아내'가 없다" % name)
			for i in c.dialogue.length():
				var code := c.dialogue.unicode_at(i)
				_expect(errs, code < 48 or code > 57, "[③ %s] 사연에 숫자가 있다" % name)
	print("INFO T520 의뢰 트리의 끌어내기 판 %d" % provoke_real)
	# ② 시험 쪽 트리거
	for trigger: int in PROVOKE_TRIAL_TRIGGERS:
		_expect(errs, trial_triggers.has(trigger), "[②] 시험 쪽 끌어내기 판의 상대가 트리거 %d를 덮지 않는다" % trigger)
	# ④ 의뢰 트리의 수
	_expect(errs, real.size() == 306, "[④] 의뢰 트리의 수 %d, 기대 306" % real.size())
	return _result(errs)


# ================================================================ T522

func t522_duel_screen() -> String:
	var errs: Array[String] = []
	for path: String in PROVOKE_TRIALS:
		var trial := (load(path) as Commission).duplicate(true) as Commission
		var duel: Node = (load(DUEL_PATH) as PackedScene).instantiate()
		duel.set("commission", trial)
		duel.set("mouse_aim_enabled", false)
		duel.set("rng_seed", 1)
		_tree.root.add_child(duel)
		_live.append(duel)
		var name := path.get_file()
		var core := duel.get("core") as DuelCore
		# ① 조건
		_expect(errs, core.conditions.size() == 1 and core.conditions[0] is ProvokeCondition, "[① %s] 코어의 조건이 끌어내기 하나가 아니다" % name)
		duel.call("advance", 1.0 / 60.0)
		var hud := duel.get_node("HUD")
		# ② 게이지 글
		var want := "버릇 받아냄 0/%d" % (trial.conditions[0] as ProvokeCondition).count
		var meter: Control = hud.get("_meter")
		_expect(errs, meter != null and meter.visible and str(meter.get("text")).contains(want), "[② %s] 게이지 글: %s (기대 %s)" % [name, str(meter.get("text")) if meter != null else "없음", want])
		# ③ 조건 칸
		var cond_label: Label = hud.get("_condition_label")
		var lines := cond_label.get_line_count()
		if lines > 0:
			_expect(errs, lines <= cond_label.get_visible_line_count(), "[③ %s] 조건 칸 %d줄, 보이는 줄 %d" % [name, lines, cond_label.get_visible_line_count()])
		else:
			var lf: Font = cond_label.get_theme_default_font()
			var fs := cond_label.get_theme_font_size("font_size")
			var h := lf.get_multiline_string_size(cond_label.text, HORIZONTAL_ALIGNMENT_LEFT, cond_label.size.x, fs, -1, TextServer.BREAK_WORD_BOUND | TextServer.BREAK_MANDATORY).y
			_expect(errs, h <= cond_label.size.y, "[③ %s] 조건 글 높이 %d, 칸 %d" % [name, int(h), int(cond_label.size.y)])
		cleanup_live()
	return _result(errs)


func cleanup_live() -> void:
	for node in _live:
		if is_instance_valid(node):
			if node.get_parent() != null:
				node.get_parent().remove_child(node)
			node.free()
	_live.clear()


# ================================================================ T521 — W3

## 비뛰어들기 뿌리와 그 변주를 모은다. 변주는 뿌리와 따로 센다(최솟값용).
func _non_dive(attacks: Array[AttackData], with_variants: bool) -> Array[AttackData]:
	var out: Array[AttackData] = []
	for a in attacks:
		if a == null or a.dive:
			continue
		out.append(a)
		if with_variants:
			for v in a.variants:
				var va := v as AttackData
				if va != null and not va.dive:
					out.append(va)
	return out


func t521_whiff_slack() -> String:
	var errs: Array[String] = []
	var opp := load(SERAFINA_PATH) as OpponentData
	var weapon := load(RAPIER_PATH) as WeaponData
	var step_time: float = weapon.step_time
	# ① 데이터
	var min_slack := INF
	var min_tier := 0
	var min_name := ""
	for i in opp.tier_count():
		var tier := opp.at_tier(i)
		for a in _non_dive(tier.attacks, true):
			var slack: float = a.tell_time - step_time
			if slack < min_slack:
				min_slack = slack
				min_tier = i + 1
				min_name = a.attack_name
		var roots := _non_dive(tier.attacks, false)
		var wide := 0
		var wide_weight := 0.0
		var total_weight := 0.0
		for a in roots:
			total_weight += a.weight
			if a.tell_time - step_time >= WIDE_SLACK:
				wide += 1
				wide_weight += a.weight
		print("INFO T521 %d단 여유 0.5초 이상 %d/%d · 가중치 몫 %.0f%%" % [i + 1, wide, roots.size(), 100.0 * wide_weight / maxf(total_weight, 0.0001)])
	print("INFO T521 세라피나 헛치게 함의 여유 최소 %.2f초 (%d단 %s)" % [min_slack, min_tier, min_name])
	_expect(errs, min_slack >= FLOOR_SLACK - 0.0001, "[①] 여유 최소 %.3f초" % min_slack)
	# ② ③ 코어
	var shortest: AttackData = null
	for a in _non_dive(opp.at_tier(0).attacks, false):
		if shortest == null or a.tell_time < shortest.tell_time:
			shortest = a
	if shortest == null:
		errs.append("[②] 1단에 비뛰어들기 공격이 없다")
		return _result(errs)
	var press_early := _slack_run(opp, shortest, step_time, -0.05)
	_expect(errs, press_early.has("strike"), "[②] 첫 타격이 나오지 않았다")
	if press_early.has("strike"):
		_expect(errs, int(press_early["strike"].get("result", -1)) == R.WHIFF, "[②] 여유 안에서 눌렀는데 헛침이 아니다: %s" % str(press_early["strike"].get("result")))
	_expect(errs, press_early.has("tell2"), "[②] 돌아온 뒤 다음 예비 동작이 없다")
	if press_early.has("tell2"):
		var t2: Dictionary = press_early["tell2"]
		_expect(errs, bool(t2.get("is_habit", false)) and t2.get("habit", &"") == &"whiffed", "[②] 반응이 아니다: %s" % str(t2.get("habit")))
	var press_late := _slack_run(opp, shortest, step_time, 0.05)
	_expect(errs, press_late.has("strike"), "[③] 첫 타격이 나오지 않았다")
	if press_late.has("strike"):
		_expect(errs, int(press_late["strike"].get("result", -1)) != R.WHIFF, "[③] 여유 밖에서 눌렀는데 헛쳤다")
	# ④ 예비 동작의 길이
	if press_early.has("tell"):
		var duration: float = float(press_early["tell"].get("duration", -1.0))
		_expect(errs, absf(duration - shortest.tell_time) < 0.0001, "[④] 예비 동작 %.3f / 공격 %.3f" % [duration, shortest.tell_time])
	else:
		errs.append("[④] 첫 예비 동작이 없다")
	return _result(errs)


## 가장 짧은 비뛰어들기 공격 하나만 하는 세라피나 사본으로, 첫 타격 시각 + offset - step_time에 한 번 물러선다.
## offset이 음이면 걸음이 타격 전에 끝나 헛치고, 그러면 돌아와 다음 예비 동작(반응)까지 본다.
func _slack_run(opp: OpponentData, attack: AttackData, step_time: float, offset: float) -> Dictionary:
	var copy := opp.duplicate() as OpponentData
	var only: Array[AttackData] = [attack]
	copy.attacks = only
	copy.attack_bag_sets = 0
	_core = _h._make_core(copy, 1, [], false)
	_st = {"pressed": false, "returned": false, "press_after": offset - step_time}
	var evs_hook := Callable(self, "_on_event")
	_core.event.connect(evs_hook)
	while not _core.ended and _core.time < 40.0 and not _slack_done():
		_core.tick(DELTA)
		_slack_update()
	_unhook(_core)
	var out := _st.duplicate()
	_core = null
	return out


func _on_event(ev: Dictionary) -> void:
	var type: StringName = ev.get("type", &"")
	if type == DuelRecord.TELL_START:
		if not _st.has("tell"):
			_st["tell"] = ev
			_st["strike_time"] = float(ev.get("strike_time", 0.0))
		elif _st.has("strike") and not _st.has("tell2"):
			_st["tell2"] = ev
	elif type == DuelRecord.STRIKE and _st.has("tell") and not _st.has("strike"):
		_st["strike"] = ev


func _slack_update() -> void:
	if _st.has("tell") and not _st["pressed"] and _core.time >= float(_st["strike_time"]) + float(_st["press_after"]):
		_core.step(-1)
		_st["pressed"] = true
	if _st.has("strike") and not _st["returned"] and int(_st["strike"].get("result", -1)) == R.WHIFF:
		_core.step(1)
		_st["returned"] = true


func _slack_done() -> bool:
	if not _st.has("strike"):
		return false
	return _st.has("tell2") or int(_st["strike"].get("result", -1)) != R.WHIFF


func _unhook(core: DuelCore) -> void:
	for connection in core.event.get_connections():
		core.event.disconnect(connection["callable"])
