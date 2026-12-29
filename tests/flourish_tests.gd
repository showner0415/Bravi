extends RefCounted
## T540: 관중 앞에서 셈(계획 R09e C1, 결정 5144~5146) — 메모리의 FlourishCondition과 손으로 지은 기록만 쓴다.
## T541: 데이터(5147 · 5148 · 5151). T542: 머리 스침 여유(5152). T543: 결투 화면(화면에 띄우는 의뢰는 사본).

const DT := preload("res://scripts/duel/duel_types.gd")
const ChainTests := preload("res://tests/chain_tests.gd")
const ChapterTests := preload("res://tests/chapter_tests.gd")
const SequelTests := preload("res://tests/sequel_tests.gd")

const AR := DT.AttackResult
const SR := DT.StrikeResult
const PART := DT.Part

const REACT := 0.25
const HEAD_FLOOR := 0.25 # 머리 스침이 100점에 꼭 든다 — 사용자가 할 만하다고 한 0.25를 바닥으로(5162)
const COND_TEXT_LIMIT := 74.0
const RULES_PATH := "res://data/duel_rules.tres"
const RAPIER_PATH := "res://data/weapons/rapier.tres"
const TRIAL_DIR := "res://data/trials"
const COMMISSION_DIR := "res://data/commissions"
const DUEL_PATH := "res://scenes/duel/duel.tscn"
const CROWD_TRIALS: Array[String] = [
	"res://data/trials/r09e_crowd_ball.tres",
	"res://data/trials/r09e_crowd_guild.tres",
]
const COUNT_WORDS := {1: "한 번", 2: "두 번", 3: "세 번", 4: "네 번"}

var _tree: SceneTree
var _live: Array[Node] = []


func list(tree: SceneTree) -> Array:
	_tree = tree
	return [
		{"id": "T540", "name": "관중 앞에서 셈: 박수 셋 · 상한 · 박수 아닌 것 · 끝 뒤 · 키 없음 · 시각 · 글 · 게이지 · 귀띔 · 덮지 않은 것 · 의뢰 점수 · 기본 한 번까지", "fn": t540_flourish_math},
		{"id": "T541", "name": "관중 앞에서 데이터: 두 트리의 규칙 · 상대 규칙 · 시험 쪽 · 사연의 말 규칙 · 조합 열쇠", "fn": t541_flourish_data},
		{"id": "T542", "name": "머리 스침 여유: 시험 상대 · 진짜 판 상대 × 모든 단의 머리 열림 − (반응 + 예비)", "fn": t542_head_slack},
		{"id": "T543", "name": "결투 화면의 관중 앞에서: 조건 칸 · 게이지 글 · 무너짐 귀띔", "fn": t543_duel_screen},
		{"id": "T544", "name": "박수 소리(R09e2 5164): 새 박수마다 한 번 · 되풀이 · 찬 뒤 · 다른 조건 · 새 판", "fn": t544_clap_sound},
		{"id": "T550", "name": "관중 앞에서 새 재주 여섯의 셈(R09i 5212~5214): 빈 판 불변 · 재주마다 하나 · 가름 차례 · off · 키 꼴 · 상한", "fn": t550_recipe_math},
			{"id": "T551", "name": "관중 앞에서 판마다 재주의 데이터(R09i 5215 · 5216): 규칙 · 위주 규칙 · 상대가 할 수 있나 · 말 규칙 · 판 여섯의 값 · 빈 판", "fn": t551_recipe_data},
			{"id": "T552", "name": "결투 화면의 판마다 재주(R09i): 조건 칸 · 게이지 · 그 판만의 재주 뒤 · 없는 재주의 off 글 · 박수 소리", "fn": t552_recipe_screen},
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

func _p(t: float) -> Dictionary:
	return {"type": DuelRecord.STRIKE, "t": t, "result": SR.PARRIED}


func _b(t: float) -> Dictionary:
	return {"type": DuelRecord.STRIKE, "t": t, "result": SR.BLOCKED}


func _att(t: float, result: int, part: int, extra := {}) -> Dictionary:
	var ev := {"type": DuelRecord.ATTACK, "t": t, "result": result, "part": part, "direction": DT.Direction.CENTER, "height": DT.Height.MID,
		"distance": DT.Distance.ENGAGE, "pressed_distance": DT.Distance.ENGAGE, "lunge": false}
	ev.merge(extra, true)
	return ev


func _h(t: float) -> Dictionary:
	return _att(t, AR.GRAZE, PART.HEAD)


func _lunge(t: float, result: int = AR.GRAZE, part: int = PART.TORSO) -> Dictionary:
	return _att(t, result, part, {"lunge": true, "pressed_distance": DT.Distance.FAR})


func _a(t: float, part: int = PART.TORSO) -> Dictionary:
	return _att(t, AR.HIT, part)


func _s(t: float) -> Dictionary:
	return {"type": DuelRecord.STAGGER_START, "t": t, "end_time": t + 3.0}


func _rec(events: Array, reason: int = DT.EndReason.NONE) -> DuelRecord:
	var rec := DuelRecord.new()
	for ev: Dictionary in events:
		rec.add(ev)
	rec.elapsed = float((events[events.size() - 1] as Dictionary)["t"]) + 1.0
	if reason != DT.EndReason.NONE:
		rec.ended = true
		rec.end_reason = reason
	return rec


func _win(events: Array) -> DuelRecord:
	return _rec(events, DT.EndReason.CONDITION)


# ================================================================ T540

func t540_flourish_math() -> String:
	var errs: Array[String] = []
	var fl := FlourishCondition.new()
	fl.per_kind = 2 # ①~⑫는 상한의 셈을 두 번까지로 본다 — 기본값은 ⑬
	# ① 셈
	var full := _win([_p(4.0), _p(8.0), _h(12.0), _a(20.0)])
	var w: Dictionary = fl.walk(full)
	_expect(errs, int(w["claps"]) == 3 and w["kinds"] == [2, 1, 0] and int(w["over"]) == 0, "[①] 박수 셋 기록: %s" % str(w))
	_expect(errs, fl.evaluate(full) == 100, "[①] 박수 3 점수 %d" % fl.evaluate(full))
	_expect(errs, fl.evaluate(_win([_p(4.0), _a(8.0)])) == 50, "[①] 박수 1 점수")
	_expect(errs, fl.evaluate(_win([_a(8.0)])) == 25, "[①] 박수 0 점수")
	var four := _win([_p(4.0), _p(8.0), _p(12.0), _p(16.0), _a(20.0)])
	w = fl.walk(four)
	_expect(errs, int(w["claps"]) == 2 and int(w["over"]) == 2 and fl.evaluate(four) == 75, "[①] 같은 재주 되풀이: %s / %d" % [str(w), fl.evaluate(four)])
	var mix := _win([_h(4.0), _h(8.0), _h(12.0), _lunge(16.0), _a(20.0)])
	w = fl.walk(mix)
	_expect(errs, w["kinds"] == [0, 2, 1] and int(w["over"]) == 1 and fl.evaluate(mix) == 100, "[①] 머리 셋 + 런지: %s / %d" % [str(w), fl.evaluate(mix)])
	# ② 끝나지 않은 기록
	var open := _rec([_p(4.0), _p(8.0), _h(12.0)])
	_expect(errs, fl.evaluate(open) == 0 and fl.check_end(open) == "", "[②] 끝나지 않았는데 %d / '%s'" % [fl.evaluate(open), fl.check_end(open)])
	# ③ 박수가 아닌 것
	var not_claps := {
		"막힘": [_b(4.0), _a(8.0)],
		"머리 피함": [_att(4.0, AR.BLOCKED, PART.HEAD, {"dodged": true}), _a(8.0)],
		"막힌 런지": [_lunge(4.0, AR.BLOCKED), _a(8.0)],
		"몸통 스침": [_att(4.0, AR.GRAZE, PART.TORSO), _a(8.0)],
		"모자 유효타": [_a(4.0, PART.HAT), _a(8.0)],
		"무너진 머리": [_a(4.0, PART.HEAD)],
		"맞받은 머리 스침": [_att(4.0, AR.GRAZE, PART.HEAD, {"meet": &"hit"}), _a(8.0)],
	}
	for key: String in not_claps.keys():
		var nw: Dictionary = fl.walk(_win(not_claps[key]))
		_expect(errs, int(nw["claps"]) == 0, "[③ %s] 박수가 셌다: %s" % [key, str(nw)])
	_expect(errs, not bool(fl.walk(_rec([_a(4.0, PART.HAT)]))["finished"]), "[③] 모자 유효타가 판을 끝냈다")
	_expect(errs, bool(fl.walk(_win([_a(4.0, PART.HEAD)]))["finished"]), "[③] 무너진 머리가 판을 안 끝냈다")
	var lh: Dictionary = fl.walk(_win([_lunge(4.0, AR.GRAZE, PART.HEAD), _a(8.0)]))
	_expect(errs, lh["kinds"] == [0, 0, 1], "[③] 런지로 머리를 스치면 런지 하나: %s" % str(lh["kinds"]))
	# ④ 끝난 뒤는 안 센다
	var after := _win([_a(4.0), _p(8.0), _h(12.0)])
	_expect(errs, int(fl.walk(after)["claps"]) == 0 and fl.evaluate(after) == 25, "[④] 끝난 뒤를 셌다")
	# ⑤ 키 없음
	var bare_strike := {"type": DuelRecord.STRIKE, "t": 3.0}
	var bare_head := {"type": DuelRecord.ATTACK, "t": 6.0, "result": AR.GRAZE, "part": PART.HEAD}
	var bare := _win([bare_strike, bare_head, _a(9.0)])
	_expect(errs, int(fl.walk(bare)["claps"]) == 1 and (fl.walk(bare)["kinds"] as Array)[1] == 1, "[⑤] 키 없는 이벤트: %s" % str(fl.walk(bare)))
	# ⑥ reach_time
	_expect(errs, is_equal_approx(fl.reach_time(_win([_p(4.0), _p(8.0), _h(12.0), _a(20.0)])), 12.0), "[⑥] 박수가 찬 시각")
	_expect(errs, is_equal_approx(fl.reach_time(_win([_p(4.0), _a(8.0)])), -1.0), "[⑥] 안 찼는데 시각")
	# ⑦ 글
	var want := "관중 앞에서 — 박수 3번 뒤 유효타. 박수는 받아넘김 · 큰 칼질 뒤 머리 · 런지, 같은 재주는 2번까지. 모자라면 하나에 -25."
	_expect(errs, fl.describe() == want, "[⑦] describe: %s" % fl.describe())
	var body: Font = ThemeDB.get_project_theme().default_font
	for spec in [[3, 2, 25], [4, 2, 25], [2, 1, 30], [3, 1, 25]]:
		var mem := FlourishCondition.new()
		mem.claps_needed = spec[0]
		mem.per_kind = spec[1]
		mem.short_penalty = spec[2]
		var height := body.get_multiline_string_size(mem.describe(), HORIZONTAL_ALIGNMENT_LEFT, 310, 16).y
		print("INFO T540 ⑦ %s 조건 글 높이 %.0f" % [str(spec), height])
		_expect(errs, height <= COND_TEXT_LIMIT, "[⑦ %s] 조건 글 높이 %.0f (%.0f 안이어야 함)" % [str(spec), height, COND_TEXT_LIMIT])
	_expect(errs, fl.check_end(full) == "박수 속에 몸통에 유효타", "[⑦] check_end 찬: %s" % fl.check_end(full))
	var one := _win([_p(4.0), _a(8.0)])
	_expect(errs, fl.check_end(one) == "몸통에 유효타 — 박수 1/3", "[⑦] check_end 모자람: %s" % fl.check_end(one))
	_expect(errs, fl.explain(full) == ["몸통에 유효타 — 100점에서 시작", "박수 3번 — 감점 없음", "받은 박수: 받아넘김 2 · 머리 스침 1"], "[⑦] explain 찬: %s" % str(fl.explain(full)))
	_expect(errs, fl.explain(four) == ["몸통에 유효타 — 100점에서 시작", "박수 2/3번 — -25 x 1", "받은 박수: 받아넘김 2", "같은 재주 되풀이 2번 — 박수 없음"], "[⑦] explain 되풀이: %s" % str(fl.explain(four)))
	_expect(errs, fl.explain(open) == ["유효타를 넣지 못했다 — 0점"], "[⑦] explain 안 끝남: %s" % str(fl.explain(open)))
	# ⑧ live_meter
	var m0: Dictionary = fl.live_meter(_rec([_s(1.0)]))
	_expect(errs, m0 == {"label": "박수", "value": 0, "pending": 0, "text": "박수 0/3"}, "[⑧] 빈 게이지: %s" % str(m0))
	var m4: Dictionary = fl.live_meter(_rec([_p(1.0), _p(2.0), _h(3.0), _lunge(4.0)]))
	_expect(errs, int(m4["value"]) == 100 and m4["text"] == "박수 3/3", "[⑧] 넷째는 min: %s" % str(m4))
	# ⑨ stagger_hint
	_expect(errs, fl.stagger_hint(_rec([_p(1.0), _s(2.0)])) == "치지 마라 — 박수 1/3", "[⑨] 귀띔 1/3")
	_expect(errs, fl.stagger_hint(_rec([_p(1.0), _p(2.0), _h(3.0), _s(4.0)])) == "", "[⑨] 찬 뒤 귀띔")
	_expect(errs, fl.stagger_hint(full) == "", "[⑨] 끝난 기록 귀띔")
	# ⑩ attack_note
	_expect(errs, fl.attack_note(_rec([_p(1.0), _h(2.0)])) == "박수 — 머리 스침 2/3", "[⑩] %s" % fl.attack_note(_rec([_p(1.0), _h(2.0)])))
	_expect(errs, fl.attack_note(_rec([_h(1.0), _h(2.0), _h(3.0)])) == "같은 재주 — 박수 없음", "[⑩] 되풀이 글")
	_expect(errs, fl.attack_note(_rec([_p(1.0), _p(2.0), _h(3.0), _lunge(4.0)])) == "박수 — 런지", "[⑩] 넘친 글")
	_expect(errs, fl.attack_note(_rec([_p(1.0), _att(2.0, AR.GRAZE, PART.TORSO)])) == "", "[⑩] 박수 아닌 ATTACK")
	_expect(errs, fl.attack_note(_rec([_p(1.0), _a(2.0)])) == "", "[⑩] 끝난 뒤 글")
	# ⑪ 덮지 않은 것
	_expect(errs, fl.opening_hint(open, 0.3) == "" and fl.end_moment(open) == &"" and not fl.spares_injury_duel(), "[⑪] 귀띔 · 끝 순간 · 부상")
	_expect(errs, fl.penalty(open) == 0 and fl.breach_note({}) == "" and fl.warning_now(DT.Direction.CENTER, DT.Distance.ENGAGE) == "", "[⑪] 덧조건 함수")
	_expect(errs, not fl.forbids_retreat() and not fl.avoids_habit() and fl.clock_mark(10.0) == "", "[⑪] 덧조건 함수 둘")
	# ⑫ 의뢰 점수
	var c := Commission.new()
	var conds: Array[CommissionCondition] = [fl]
	c.conditions = conds
	_expect(errs, c.evaluate(four) == fl.evaluate(four) and c.evaluate(full) == fl.evaluate(full), "[⑫] 의뢰 점수 %d / %d" % [c.evaluate(four), fl.evaluate(four)])
	# ⑬ 기본값(5161)
	var dflt := FlourishCondition.new()
	_expect(errs, dflt.per_kind == 1, "[⑬] 기본 per_kind %d" % dflt.per_kind)
	var dflt_want := "관중 앞에서 — 박수 3번 뒤 유효타. 박수는 받아넘김 · 큰 칼질 뒤 머리 · 런지, 같은 재주는 한 번만. 모자라면 하나에 -25."
	_expect(errs, dflt.describe() == dflt_want, "[⑬] describe: %s" % dflt.describe())
	var d_pp := _win([_p(4.0), _p(8.0), _h(12.0), _a(20.0)])
	var dw: Dictionary = dflt.walk(d_pp)
	_expect(errs, int(dw["claps"]) == 2 and int(dw["over"]) == 1 and dflt.evaluate(d_pp) == 75, "[⑬] 받아넘김 둘: %s / %d" % [str(dw), dflt.evaluate(d_pp)])
	var d_all := _win([_p(4.0), _h(8.0), _lunge(12.0), _a(20.0)])
	dw = dflt.walk(d_all)
	_expect(errs, dw["kinds"] == [1, 1, 1] and dflt.evaluate(d_all) == 100, "[⑬] 셋 하나씩: %s / %d" % [str(dw), dflt.evaluate(d_all)])
	var d_hh := _win([_h(4.0), _h(8.0), _a(12.0)])
	_expect(errs, int(dflt.walk(d_hh)["claps"]) == 1 and dflt.evaluate(d_hh) == 50, "[⑬] 머리 둘: %d" % dflt.evaluate(d_hh))
	_expect(errs, dflt.attack_note(_rec([_h(1.0), _h(2.0)])) == "같은 재주 — 박수 없음", "[⑬] 되풀이 글: %s" % dflt.attack_note(_rec([_h(1.0), _h(2.0)])))
	_expect(errs, dflt.stagger_hint(_rec([_p(1.0), _h(2.0), _s(3.0)])) == "치지 마라 — 박수 2/3", "[⑬] 귀띔: %s" % dflt.stagger_hint(_rec([_p(1.0), _h(2.0), _s(3.0)])))
	return _result(errs)


# ================================================================ T541

func t541_flourish_data() -> String:
	var errs: Array[String] = []
	var trials: Array[Commission] = CommissionLibrary.load_tree(TRIAL_DIR)
	var real: Array[Commission] = CommissionLibrary.load_tree(COMMISSION_DIR)
	var trial_flourish: Array[Commission] = []
	var real_count := 0
	for tree: Array[Commission] in [trials, real]:
		for c: Commission in tree:
			var name := c.resource_path.get_file()
			for mod in c.modifiers:
				_expect(errs, not (mod is FlourishCondition), "[① %s] 덧조건 칸에 관중 앞에서가 든다" % name)
			var fl: FlourishCondition = null
			var count := 0
			for cond in c.conditions:
				if cond is FlourishCondition:
					count += 1
					fl = cond as FlourishCondition
			if count == 0:
				continue
			if tree == trials:
				trial_flourish.append(c)
			else:
				real_count += 1
			_expect(errs, count == 1, "[① %s] 관중 앞에서가 %d개" % [name, count])
			_expect(errs, c.modifiers.is_empty(), "[① %s] 덧조건이 있다" % name)
			_expect(errs, fl.per_kind >= 1, "[① %s] per_kind %d" % [name, fl.per_kind])
			_expect(errs, fl.claps_needed >= 1 and fl.claps_needed <= fl.capacity(), "[① %s] claps_needed %d (세 재주로 못 채움)" % [name, fl.claps_needed])
			_expect(errs, fl.short_penalty > 0, "[① %s] short_penalty %d" % [name, fl.short_penalty])
			_expect(errs, fl.short_penalty * fl.claps_needed < 100, "[① %s] 박수 0이 0점이 된다" % name)
			# ② ④는 recipe가 빈 판만(옛 셋) — 찬 판은 T551이 본다
			if not fl.recipe.is_empty():
				continue
			# ② 상대
			_expect(errs, c.opponent != null and c.opponent.complacent_time > 0.0, "[② %s] 상대가 방심하지 않는다" % name)
			if c.opponent != null:
				for t in c.opponent.tier_count():
					var tiered := c.opponent.at_tier(t)
					var big := false
					for atk: AttackData in tiered.attacks:
						big = big or (atk != null and atk.is_big)
					for habit: HabitData in tiered.habits:
						big = big or (habit != null and habit.response != null and habit.response.is_big)
					_expect(errs, big, "[② %s] %d단에 큰 공격이 없다" % [name, t + 1])
			# ④ 사연 말 규칙
			var paragraphs := c.dialogue.split("\n", false)
			var second: String = paragraphs[1] if paragraphs.size() >= 2 else ""
			for word in ["구경", "박수", "받아넘기", "머리", "뛰어들"]:
				_expect(errs, second.contains(word), "[④ %s] 둘째 문단에 '%s'이 없다" % [name, word])
			var need: String = "박수를 %s" % COUNT_WORDS.get(fl.claps_needed, "?")
			var each: String = "%s까지" % COUNT_WORDS.get(fl.per_kind, "?")
			_expect(errs, second.contains(need), "[④ %s] 둘째 문단에 '%s'이 없다" % [name, need])
			_expect(errs, second.contains(each), "[④ %s] 둘째 문단에 '%s'이 없다" % [name, each])
			for i in c.dialogue.length():
				var code := c.dialogue.unicode_at(i)
				_expect(errs, code < 48 or code > 57, "[④ %s] 사연에 숫자가 있다" % name)
	# ③ 시험 쪽
	var opponents := {}
	for c in trial_flourish:
		opponents[c.opponent.resource_path] = true
	_expect(errs, trial_flourish.size() >= 2 and opponents.size() == trial_flourish.size(), "[③] 시험 쪽 판 %d · 상대 %d" % [trial_flourish.size(), opponents.size()])
	# ⑤ 의뢰 트리
	print("INFO T541 ⑤ 의뢰 트리의 관중 앞에서 판 %d" % real_count)
	# ⑥ 조합 열쇠(5151) - 본 조건의 스크립트 파일 이름이 열쇠라 새 클래스는 저절로 새 열쇠다
	var guild := load(CROWD_TRIALS[1]) as Commission
	var swapped := guild.duplicate(true) as Commission
	var swapped_conds: Array[CommissionCondition] = [ProvokeCondition.new()]
	swapped.conditions = swapped_conds
	var chain := ChainTests.new()
	var chapter := ChapterTests.new()
	var sequel := SequelTests.new()
	var keys: Array[Array] = [
		[chain._combo_key(guild), chain._combo_key(swapped)],
		[chapter._combo_key(guild), chapter._combo_key(swapped)],
		[sequel._combo_key(guild), sequel._combo_key(swapped)],
	]
	for pair in keys:
		_expect(errs, pair[0] != pair[1], "[⑥] 열쇠가 같다: %s" % pair[0])
		_expect(errs, String(pair[0]).contains("flourish_condition.gd"), "[⑥] 열쇠에 관중 앞에서가 없다: %s" % pair[0])
	return _result(errs)


# ================================================================ T542

func t542_head_slack() -> String:
	var errs: Array[String] = []
	var seen := {}
	var boards: Array[Commission] = []
	for path in CROWD_TRIALS:
		boards.append(load(path) as Commission)
	for real: Commission in CommissionLibrary.load_tree(COMMISSION_DIR):
		if real.conditions.size() == 1 and real.conditions[0] is FlourishCondition:
			boards.append(real)
	for c: Commission in boards:
		var base := c.opponent
		if base == null or seen.has(base.resource_path):
			continue
		seen[base.resource_path] = true
		for tier in base.tier_count():
			var opponent := base.at_tier(tier).duplicate() as OpponentData
			var weapon := (load(RAPIER_PATH) as WeaponData).duplicate() as WeaponData
			var core := DuelCore.new()
			var rng := RandomNumberGenerator.new()
			rng.seed = 1
			core.setup(load(RULES_PATH), weapon, opponent, rng, [], false)
			core.distance = DT.Distance.ENGAGE
			var windup := core.attack_windup(DT.Direction.CENTER, DT.Height.HIGH)
			var fx := opponent.part_effects
			if fx == null or not fx.head_big_only:
				print("INFO T542 %s %d단 패리 뒤에도 머리가 열림" % [base.display_name, tier + 1])
				continue
			var slack := fx.head_exposed_time - (REACT + windup)
			print("INFO T542 %s %d단 머리 여유 %.2f초 (W %.2f · 열림 %.2f)" % [base.display_name, tier + 1, slack, windup, fx.head_exposed_time])
			_expect(errs, slack >= HEAD_FLOOR - 0.0001, "[%s %d단] 머리 여유 %.3f초 (기대 %.2f 이상)" % [base.display_name, tier + 1, slack, HEAD_FLOOR])
	return _result(errs)


# ================================================================ T543

func t543_duel_screen() -> String:
	var errs: Array[String] = []
	for path in CROWD_TRIALS:
		var c := (load(path) as Commission).duplicate(true) as Commission
		var name := path.get_file()
		var duel := _spawn(c)
		duel.call("advance", 1.0 / 60.0)
		var core := duel.get("core") as DuelCore
		var hud := duel.get_node("HUD")
		# ① 조건 칸
		var cond_label: Label = hud.get("_condition_label")
		var lines := cond_label.get_line_count()
		if lines > 0:
			_expect(errs, lines <= cond_label.get_visible_line_count(), "[① %s] 조건 칸 %d줄, 보이는 줄 %d" % [name, lines, cond_label.get_visible_line_count()])
		else:
			var lf: Font = cond_label.get_theme_default_font()
			var fs := cond_label.get_theme_font_size("font_size")
			var h := lf.get_multiline_string_size(cond_label.text, HORIZONTAL_ALIGNMENT_LEFT, cond_label.size.x, fs, -1, TextServer.BREAK_WORD_BOUND | TextServer.BREAK_MANDATORY).y
			_expect(errs, h <= cond_label.size.y, "[① %s] 조건 글 높이 %d, 칸 %d" % [name, int(h), int(cond_label.size.y)])
		# ② 게이지 글
		var meter: Control = hud.get("_meter")
		_expect(errs, meter != null and meter.visible and str(meter.get("text")).contains("박수 0/3"), "[② %s] 게이지 글: %s" % [name, str(meter.get("text")) if meter != null else "없음"])
		# ③ 받아넘김 하나 뒤
		core.record.add(_p(core.time))
		duel.call("advance", 1.0 / 60.0)
		_expect(errs, meter != null and str(meter.get("text")).contains("박수 1/3"), "[③ %s] 게이지 글: %s" % [name, str(meter.get("text")) if meter != null else "없음"])
		# ④ 무너짐 귀띔
		_expect(errs, OpponentView.stagger_hint_of(core) == "치지 마라 — 박수 1/3", "[④ %s] 귀띔 '%s'" % [name, OpponentView.stagger_hint_of(core)])
		_free_live()
	return _result(errs)


# ================================================================ T544

## 파일이 있는 길로 걸리게 박수 열쇠에 무음 흉내를 건 새 Sound(자동 로드와 따로). _live에 넣어 cleanup에서 지운다.
func _clap_sound() -> Node:
	var s: Node = preload("res://scripts/sound.gd").new()
	s.record = true
	s.overrides_only = true
	_tree.root.add_child(s)
	_live.append(s)
	var wav := AudioStreamWAV.new()
	wav.format = AudioStreamWAV.FORMAT_16_BITS
	wav.mix_rate = 8000
	var data := PackedByteArray()
	data.resize(1600)
	wav.data = data
	s.stream_overrides[SoundKeys.sfx_path(DuelSounds.CLAP_KEY)] = wav
	return s


func _claps_heard(s: Node) -> int:
	var n := 0
	for entry in s.history:
		if entry["key"] == DuelSounds.CLAP_KEY:
			n += 1
	return n


func _clap(duel: Node, ev: Dictionary) -> void:
	(duel.get("core") as DuelCore).record.add(ev)
	duel.call("_clap_if_new", ev)


func t544_clap_sound() -> String:
	var errs: Array[String] = []
	var ball := (load(CROWD_TRIALS[0]) as Commission).duplicate(true) as Commission
	var duel := _spawn(ball)
	var s := _clap_sound()
	(duel.get("_sounds") as DuelSounds).sound = s
	duel.call("advance", 1.0 / 60.0)
	_clap(duel, _p(1.0))
	_expect(errs, _claps_heard(s) == 1, "[① 받아넘김] 박수 %d번 (기대 1)" % _claps_heard(s))
	_clap(duel, _p(2.0))
	_expect(errs, _claps_heard(s) == 1, "[② 되풀이] 박수 %d번 (기대 1)" % _claps_heard(s))
	_clap(duel, _h(3.0))
	_expect(errs, _claps_heard(s) == 2, "[③ 머리 스침] 박수 %d번 (기대 2)" % _claps_heard(s))
	_clap(duel, _b(4.0))
	_clap(duel, _att(4.5, AR.GRAZE, PART.TORSO))
	_expect(errs, _claps_heard(s) == 2, "[④ 막힘 · 몸통 스침] 박수 %d번 (기대 2)" % _claps_heard(s))
	_clap(duel, _lunge(5.0))
	_expect(errs, _claps_heard(s) == 3, "[⑤ 런지] 박수 %d번 (기대 3)" % _claps_heard(s))
	_clap(duel, _h(6.0))
	_expect(errs, _claps_heard(s) == 3, "[⑥ 찬 뒤] 박수 %d번 (기대 3)" % _claps_heard(s))
	# ⑦ 새 판: start_duel이 core를 새로 만든다
	duel.call("start_duel")
	duel.call("advance", 1.0 / 60.0)
	var before := _claps_heard(s)
	_clap(duel, _p(1.0))
	_expect(errs, _claps_heard(s) == before + 1, "[⑦ 새 판] 박수 %d번 (기대 %d)" % [_claps_heard(s), before + 1])
	_free_live()
	# ⑧ 끌어내기 의뢰에는 박수가 없다
	var dive := (load("res://data/trials/r08d_rival_dive.tres") as Commission).duplicate(true) as Commission
	var duel2 := _spawn(dive)
	var s2 := _clap_sound()
	(duel2.get("_sounds") as DuelSounds).sound = s2
	duel2.call("advance", 1.0 / 60.0)
	_clap(duel2, _p(1.0))
	_expect(errs, _claps_heard(s2) == 0, "[⑧ 다른 조건] 박수 %d번 (기대 0)" % _claps_heard(s2))
	_free_live()
	return _result(errs)


# ================================================================ T550

const CL := FlourishCondition.Clap


func _mk(recipe: Dictionary, part: int = -1, labels: Dictionary = {}, needed: int = 3) -> FlourishCondition:
	var fl := FlourishCondition.new()
	fl.claps_needed = needed
	fl.clap_part = part
	for key in recipe:
		fl.recipe[key] = int(recipe[key])
	for key in labels:
		fl.labels[key] = str(labels[key])
	return fl


func _sweep_attack(sweep: bool = true) -> AttackData:
	var a := AttackData.new()
	a.sweep = sweep
	if sweep:
		a.chain = [AttackData.new(), AttackData.new()]
	return a


func _tell(t: float, habit: bool = false, atk: Variant = null) -> Dictionary:
	return {"type": DuelRecord.TELL_START, "t": t, "attack": atk, "is_habit": habit}


func _strike(t: float, result: int, next_strike: float = -1.0, extra: Dictionary = {}) -> Dictionary:
	var ev := {"type": DuelRecord.STRIKE, "t": t, "result": result, "next_strike": next_strike}
	ev.merge(extra, true)
	return ev


func _feint(t: float, bitten: bool = false) -> Dictionary:
	return {"type": DuelRecord.FEINT, "t": t, "bitten": bitten, "next_strike": t + 0.6}


func _sweep_events(t: float, broken: bool) -> Array:
	var second := _strike(t + 1.2, SR.GRAZE if broken else SR.BLOCKED, t + 1.8, {"guard_miss": &"regrip"} if broken else {})
	return [_tell(t, false, _sweep_attack()), _strike(t + 0.6, SR.BLOCKED, t + 1.2), second, _strike(t + 1.8, SR.BLOCKED)]


func _all_arr(fl: FlourishCondition, events: Array) -> Array:
	return fl.walk(_rec(events))["kinds_all"]


func t550_recipe_math() -> String:
	var errs: Array[String] = []
	var meet_torso := _att(1.0, AR.GRAZE, PART.TORSO, {"meet": &"hit"})
	# ① 빈 판 불변 — 새 사건은 박수도 off도 아니고, 반응 · 헛손질 뒤 받아넘김은 받아넘김이다
	var base: Array = [meet_torso, _att(2.0, AR.GRAZE, PART.SWORD_HAND)]
	base.append_array(_sweep_events(3.0, false))
	base.append_array([_p(8.0), _h(12.0), _lunge(22.0), _a(30.0)])
	var empty := FlourishCondition.new()
	var w: Dictionary = empty.walk(_win(base))
	_expect(errs, int(w["claps"]) == 3 and w["kinds"] == [1, 1, 1] and int(w["over"]) == 0 and int(w["off"]) == 0, "[① 빈 판] %s" % str(w))
	_expect(errs, empty.evaluate(_win(base)) == 100, "[① 빈 판] 점수")
	var react: Array = [_tell(1.0, true), _strike(2.0, SR.PARRIED), _a(5.0)]
	_expect(errs, empty.walk(_win(react))["kinds"] == [1, 0, 0], "[① 빈 판] 반응의 받아넘김은 받아넘김")
	var feint_then: Array = [_tell(1.0), _feint(1.5), _strike(2.0, SR.PARRIED), _a(5.0)]
	_expect(errs, empty.walk(_win(feint_then))["kinds"] == [1, 0, 0], "[① 빈 판] 헛손질 뒤 받아넘김은 받아넘김")
	_expect(errs, empty.attack_note(_rec([_att(1.0, AR.GRAZE, PART.SWORD_HAND)])) == "", "[① 빈 판] 손 스침은 글 없음")
	# ② 명시한 기본 셋은 빈 판과 점수가 같다 — 맞받은 몸통 스침과 휩쓸기는 off
	var basic := _mk({"parry": 1, "head": 1, "lunge": 1})
	var wb: Dictionary = basic.walk(_win(base))
	_expect(errs, int(wb["claps"]) == 3 and basic.evaluate(_win(base)) == 100 and int(wb["off"]) == 2, "[②] %s" % str(wb))
	# ③ 재주마다 하나씩
	var six := _mk({"meet": 1, "habit": 1, "feint": 1, "part": 1, "sweep": 1, "cover": 1}, PART.SWORD_HAND, {}, 6)
	var ev6: Array = [meet_torso]
	ev6.append_array([_tell(2.0, true), _strike(2.6, SR.BLOCKED, 3.0), _strike(3.0, SR.BLOCKED)])
	ev6.append_array([_tell(4.0), _feint(4.5), _strike(5.0, SR.PARRIED)])
	ev6.append_array([_att(8.0, AR.GRAZE, PART.SWORD_HAND)])
	ev6.append_array(_sweep_events(9.0, false))
	ev6.append_array([_strike(13.0, SR.BLOCKED, -1.0, {"cover": [0]}), _att(13.5, AR.GRAZE, PART.TORSO), _a(20.0)])
	var w6: Dictionary = six.walk(_win(ev6))
	_expect(errs, w6["kinds_all"] == [0, 0, 0, 1, 1, 1, 1, 1, 1] and int(w6["claps"]) == 6 and int(w6["off"]) == 0 and int(w6["over"]) == 0, "[③ 여섯] %s" % str(w6))
	_expect(errs, six.evaluate(_win(ev6)) == 100, "[③ 여섯] 점수")
	var neg_shove: Array = [_tell(1.0, true), _strike(2.0, SR.BLOCKED, -1.0, {"shove": true})]
	_expect(errs, _all_arr(six, neg_shove)[CL.HABIT] == 0, "[③ 버릇] 밀침은 안 셈")
	var neg_whiff: Array = [_tell(1.0, true), _strike(2.0, SR.WHIFF)]
	_expect(errs, _all_arr(six, neg_whiff)[CL.HABIT] == 0, "[③ 버릇] 헛침은 안 셈")
	var neg_mid: Array = [_tell(1.0, true), _strike(2.0, SR.PARRIED, 2.6)]
	_expect(errs, _all_arr(six, neg_mid)[CL.HABIT] == 0, "[③ 버릇] 중간 타격은 안 셈")
	var neg_stag: Array = [_tell(1.0, true), _s(1.5), _strike(2.0, SR.PARRIED)]
	_expect(errs, _all_arr(six, neg_stag)[CL.HABIT] == 0, "[③ 버릇] 무너짐이 끊음")
	var neg_bitten: Array = [_tell(1.0), _feint(1.5, true), _strike(2.0, SR.PARRIED, -1.0, {"bitten": true})]
	_expect(errs, _all_arr(six, neg_bitten)[CL.FEINT] == 0, "[③ 헛손질] bitten은 안 셈")
	var neg_old_feint: Array = [_tell(1.0), _feint(1.5), _tell(3.0), _strike(4.0, SR.PARRIED)]
	_expect(errs, _all_arr(six, neg_old_feint)[CL.FEINT] == 0, "[③ 헛손질] 앞 패턴의 헛손질은 안 셈")
	_expect(errs, _all_arr(six, _sweep_events(1.0, true))[CL.SWEEP] == 0, "[③ 휩쓸기] 뚫리면 안 셈")
	var sweep_stag: Array = [_tell(1.0, false, _sweep_attack()), _strike(1.6, SR.BLOCKED, 2.2), _s(2.0), _strike(2.2, SR.BLOCKED), _strike(2.8, SR.BLOCKED)]
	_expect(errs, _all_arr(six, sweep_stag)[CL.SWEEP] == 0, "[③ 휩쓸기] 무너짐이 끊음")
	var sweep_habit: Array = _sweep_events(1.0, false)
	sweep_habit[0] = _tell(1.0, true, _sweep_attack())
	_expect(errs, _all_arr(six, sweep_habit)[CL.SWEEP] == 0, "[③ 휩쓸기] 버릇의 휩쓸기는 안 셈")
	var sweep_plain: Array = _sweep_events(1.0, false)
	sweep_plain[0] = _tell(1.0, false, _sweep_attack(false))
	_expect(errs, _all_arr(six, sweep_plain)[CL.SWEEP] == 0, "[③ 휩쓸기] sweep 거짓인 길은 안 셈")
	var cover_tell: Array = [_strike(1.0, SR.BLOCKED, -1.0, {"cover": [0]}), _tell(2.0), _att(2.5, AR.GRAZE, PART.TORSO)]
	_expect(errs, _all_arr(six, cover_tell)[CL.COVER] == 0, "[③ 빈 줄] 사이에 예비 동작이면 안 셈")
	var cover_none: Array = [_strike(1.0, SR.BLOCKED), _att(2.5, AR.GRAZE, PART.TORSO)]
	_expect(errs, _all_arr(six, cover_none)[CL.COVER] == 0, "[③ 빈 줄] cover 없는 빈틈은 안 셈")
	# ④ 가름 차례
	var rp := _mk({"habit": 1, "parry": 1})
	var react2: Array = [_tell(1.0, true), _strike(2.0, SR.PARRIED), _tell(3.0, true), _strike(4.0, SR.PARRIED), _tell(5.0, true), _strike(6.0, SR.PARRIED)]
	var a2: Array = _all_arr(rp, react2)
	_expect(errs, a2[CL.HABIT] == 1 and a2[CL.PARRY] == 1 and int(rp.walk(_rec(react2))["over"]) == 1, "[④] 버릇 칸 → 받아넘김 칸 → 되풀이")
	var only_parry := _mk({"parry": 1})
	_expect(errs, _all_arr(only_parry, [_tell(1.0, true), _strike(2.0, SR.PARRIED)])[CL.PARRY] == 1, "[④] 버릇 칸 없음 → 받아넘김")
	var feint_only := _mk({"feint": 1})
	_expect(errs, int(feint_only.walk(_rec([_p(2.0)]))["off"]) == 1, "[④] 헛손질 없는 받아넘김은 off")
	var head_only := _mk({"head": 1})
	var wm: Dictionary = head_only.walk(_rec([_att(1.0, AR.GRAZE, PART.HEAD, {"meet": &"hit"})]))
	_expect(errs, int(wm["claps"]) == 0 and int(wm["off"]) == 1, "[④] 맞받은 머리 스침은 머리가 아님 %s" % str(wm))
	var lunge_head := _mk({"lunge": 1, "head": 1})
	_expect(errs, _all_arr(lunge_head, [_lunge(1.0, AR.GRAZE, PART.HEAD)])[CL.LUNGE] == 1, "[④] 런지로 머리 스침은 런지")
	var hand_cover := _mk({"part": 1, "cover": 1}, PART.SWORD_HAND)
	var hc: Array = [_strike(1.0, SR.BLOCKED, -1.0, {"cover": [0]}), _att(2.0, AR.GRAZE, PART.SWORD_HAND), _att(3.0, AR.GRAZE, PART.SWORD_HAND), _att(4.0, AR.GRAZE, PART.SWORD_HAND)]
	var whc: Dictionary = hand_cover.walk(_rec(hc))
	_expect(errs, whc["kinds_all"][CL.PART] == 1 and whc["kinds_all"][CL.COVER] == 1 and int(whc["over"]) == 1, "[④] 손 → 빈 줄 → 되풀이 %s" % str(whc))
	# ⑤ off 글 · labels
	var lg := _mk({"parry": 1, "lunge": 1})
	_expect(errs, lg.attack_note(_rec([_h(5.0)])) == "박수 없음", "[⑤] off 글 '%s'" % lg.attack_note(_rec([_h(5.0)])))
	var off_rec := _win([_h(5.0), _a(9.0)])
	_expect(errs, "박수 없음: 머리 스침 1" in lg.explain(off_rec), "[⑤] off 줄 %s" % str(lg.explain(off_rec)))
	_expect(errs, int(lg.live_meter(off_rec)["value"]) == 0 and lg.stagger_hint(_rec([_h(5.0)])) == "치지 마라 — 박수 0/3", "[⑤] off는 게이지를 안 움직임")
	var lb := _mk({"habit": 1, "parry": 1}, -1, {"habit": "가면 찌름 받아냄"})
	var lb_rec := _win([_tell(1.0, true), _strike(2.0, SR.PARRIED), _a(5.0)])
	_expect(errs, "받은 박수: 가면 찌름 받아냄 1" in lb.explain(lb_rec), "[⑤] labels %s" % str(lb.explain(lb_rec)))
	# ⑤-2 키 꼴
	for fl in [empty, six, lb]:
		var wk: Dictionary = fl.walk(_win(base))
		var ka: Array = wk["kinds_all"]
		_expect(errs, (wk["kinds"] as Array).size() == 3 and ka.size() == FlourishCondition.CLAP_NAMES.size() and ka.size() == CL.size(), "[⑤-2] 키 꼴")
		_expect(errs, ka.slice(0, 3) == wk["kinds"], "[⑤-2] kinds_all 앞 세 칸")
	var null_tell: Array = [_tell(1.0, false, null), _strike(2.0, SR.BLOCKED), _a(3.0)]
	_expect(errs, int(six.walk(_win(null_tell))["claps"]) == 0, "[⑤-2] attack: null은 건너뜀")
	# ⑥ 상한 · 글
	var cap2 := FlourishCondition.new()
	cap2.per_kind = 2
	_expect(errs, cap2.capacity() == 6 and six.capacity() == 6 and basic.capacity() == 3, "[⑥] capacity")
	var mixed := _mk({"part": 2, "cover": 1, "lunge": 1}, PART.SWORD_HAND)
	_expect(errs, mixed.describe() == "관중 앞에서 — 박수 3번 뒤 유효타. 박수는 칼 든 손 스침 2번 · 송곳 빈 줄 스침 1번 · 런지 1번. 모자라면 하나에 -25.", "[⑥] 상한 2 글 '%s'" % mixed.describe())
	var ones := _mk({"part": 1, "cover": 1, "lunge": 1}, PART.SWORD_HAND)
	_expect(errs, ones.describe() == "관중 앞에서 — 박수 3번 뒤 유효타. 박수는 칼 든 손 스침 · 송곳 빈 줄 스침 · 런지 한 번씩. 모자라면 하나에 -25.", "[⑥] 한 번씩 글 '%s'" % ones.describe())
	return _result(errs)


# ================================================================ T551

## 판 표(계획 R09i)의 값. part는 DuelTypes.Part의 값(3 칼 든 팔 · 4 칼 든 손). 열쇠 차례가 글의 차례다.
const R09I_RECIPES := {
	"res://data/commissions/chains/town_gown_3.tres": {"recipe": {"part": 1, "cover": 1, "lunge": 1}, "part": 4, "labels": {}},
	"res://data/commissions/chains/relic_3.tres": {"recipe": {"sweep": 1, "head": 1, "habit": 1}, "part": -1, "labels": {"habit": "가면 찌름 받아냄"}},
	"res://data/commissions/chains/dojo_2.tres": {"recipe": {"feint": 1, "habit": 1, "head": 1}, "part": -1, "labels": {"habit": "챙 베기 받아냄"}},
	"res://data/trials/r09e_crowd_guild.tres": {"recipe": {"meet": 1, "habit": 1, "parry": 1}, "part": -1, "labels": {"habit": "되묻기 받아냄"}},
	"res://data/commissions/variants/busker_song.tres": {"recipe": {"feint": 2}, "part": -1, "labels": {}, "claps": 2},
	"res://data/commissions/variants/straw_stall.tres": {"recipe": {"cover": 1, "habit": 1}, "part": -1, "labels": {"habit": "빗금 받아냄"}, "claps": 2},
	"res://data/commissions/variants/master_show.tres": {"recipe": {"part": 1, "habit": 1}, "part": 3, "labels": {"habit": "파고듦 받아냄"}, "claps": 2},
	"res://data/commissions/variants/bet_crowd.tres": {"recipe": {"part": 1, "habit": 1}, "part": 4, "labels": {"habit": "큰 베기 받아냄"}, "claps": 2},
}
const COMMON_KEYS: Array[String] = ["parry", "head", "lunge"]
const KIND_WORDS := {"parry": "받아넘기", "head": "머리", "lunge": "뛰어들", "meet": "맞받아", "habit": "받아내", "feint": "헛손질", "sweep": "휩쓸", "cover": "빈 줄"}
const PART_WORDS := {2: "허리", 3: "소매", 4: "손", 5: "다리"}


func _flourish_of(c: Commission) -> FlourishCondition:
	for cond in c.conditions:
		if cond is FlourishCondition:
			return cond as FlourishCondition
	return null


## 그 단에서 길(뿌리 · 변주)이 그 재주를 낼 수 있나.
func _roots_can(tiered: OpponentData, key: String) -> bool:
	var roots: Array[AttackData] = []
	for atk: AttackData in tiered.attacks:
		if atk == null:
			continue
		roots.append(atk)
		for v in atk.variants:
			if v is AttackData:
				roots.append(v as AttackData)
	for root in roots:
		match key:
			"head":
				if root.is_big:
					return true
			"meet":
				if root.meet_after > 0.0:
					return true
			"sweep":
				if root.sweep:
					return true
			"cover":
				if not root.cover_columns.is_empty():
					return true
			"feint":
				if root.feint:
					return true
				for step in root.chain:
					if step is AttackData and (step as AttackData).feint:
						return true
	if key == "head":
		for habit: HabitData in tiered.habits:
			if habit != null and habit.response != null and habit.response.is_big:
				return true
	return false


func _tier_can(c: Commission, tiered: OpponentData, key: String, cap: int) -> bool:
	match key:
		"parry":
			return true
		"lunge":
			return tiered.complacent_time > 0.0 and cap <= tiered.complacent_limit
		"habit":
			return not tiered.habits.is_empty()
		"part":
			return true
	return _roots_can(tiered, key)


func _check_recipe(errs: Array[String], c: Commission, fl: FlourishCondition) -> void:
	var name := c.resource_path.get_file()
	var common := 0
	var own := 0
	for key: String in fl.recipe:
		var cap: int = int(fl.recipe[key])
		_expect(errs, FlourishCondition.KEYS.has(key), "[① %s] 모르는 재주 '%s'" % [name, key])
		_expect(errs, cap >= 1, "[① %s] %s 상한 %d" % [name, key, cap])
		if COMMON_KEYS.has(key):
			common += cap
		else:
			own += cap
	_expect(errs, fl.claps_needed >= 1 and fl.claps_needed <= fl.capacity(), "[① %s] claps_needed %d · capacity %d" % [name, fl.claps_needed, fl.capacity()])
	_expect(errs, fl.per_kind == 1, "[① %s] recipe가 찬 판의 per_kind %d" % [name, fl.per_kind])
	if fl.recipe.has("part"):
		_expect(errs, [PART.TORSO, PART.SWORD_ARM, PART.SWORD_HAND, PART.LEGS].has(fl.clap_part), "[① %s] clap_part %d" % [name, fl.clap_part])
		_expect(errs, not (fl.clap_part == PART.SWORD_HAND and c.opponent_wears_hat), "[⑤ %s] 모자 쓴 상대에 칼 든 손 스침" % name)
	else:
		_expect(errs, fl.clap_part == -1, "[① %s] part 없는데 clap_part %d" % [name, fl.clap_part])
	for key: String in fl.labels:
		_expect(errs, fl.recipe.has(key), "[① %s] labels '%s'가 recipe에 없다" % [name, key])
		var n: int = String(fl.labels[key]).length()
		_expect(errs, n >= 1 and n <= 10, "[① %s] labels '%s' %d자" % [name, key, n])
	_expect(errs, common <= 1 and own >= 2, "[② %s] 위주 규칙: 공통 %d · 그 판만 %d" % [name, common, own])
	# ③ 상대가 그 재주를 할 수 있나(모든 단)
	if c.opponent != null:
		for t in c.opponent.tier_count():
			var tiered := c.opponent.at_tier(t)
			for key: String in fl.recipe:
				_expect(errs, _tier_can(c, tiered, key, int(fl.recipe[key])), "[③ %s] %d단에서 '%s'를 못 한다" % [name, t + 1, key])
	# ④ 말 규칙
	var paragraphs := c.dialogue.split("\n", false)
	var second: String = paragraphs[1] if paragraphs.size() >= 2 else ""
	for word in ["구경", "박수", "박수를 %s" % COUNT_WORDS.get(fl.claps_needed, "?")]:
		_expect(errs, second.contains(word), "[④ %s] 둘째 문단에 '%s'이 없다" % [name, word])
	var all_one := true
	for key: String in fl.recipe:
		var cap: int = int(fl.recipe[key])
		all_one = all_one and cap == 1
		var word: String = PART_WORDS.get(fl.clap_part, "?") if key == "part" else KIND_WORDS.get(key, "?")
		_expect(errs, second.contains(word), "[④ %s] 둘째 문단에 '%s'(%s)이 없다" % [name, word, key])
		if cap >= 2:
			_expect(errs, second.contains(COUNT_WORDS.get(cap, "?")), "[④ %s] 둘째 문단에 상한 %d의 수가 없다" % [name, cap])
	if all_one:
		_expect(errs, second.contains("한 번까지"), "[④ %s] 둘째 문단에 '한 번까지'가 없다" % name)
	for key in ["head", "lunge"]:
		if not fl.recipe.has(key):
			_expect(errs, not second.contains(KIND_WORDS[key]), "[④ %s] recipe에 없는 %s의 말 '%s'이 둘째 문단에 있다" % [name, key, KIND_WORDS[key]])
	for i in c.dialogue.length():
		var code := c.dialogue.unicode_at(i)
		_expect(errs, code < 48 or code > 57, "[④ %s] 사연에 숫자가 있다" % name)


func t551_recipe_data() -> String:
	var errs: Array[String] = []
	var boards: Array[Commission] = []
	boards.append_array(CommissionLibrary.load_tree(TRIAL_DIR))
	boards.append_array(CommissionLibrary.load_tree(COMMISSION_DIR))
	var filled := {}
	var blank_trial := 0
	for c: Commission in boards:
		var fl := _flourish_of(c)
		if fl == null:
			continue
		if fl.recipe.is_empty():
			if c.resource_path.begins_with(TRIAL_DIR):
				blank_trial += 1
			continue
		filled[c.resource_path] = true
		_check_recipe(errs, c, fl)
	# ⑤ 판 여섯의 값(판 표)
	for path: String in R09I_RECIPES:
		var want: Dictionary = R09I_RECIPES[path]
		var fl := _flourish_of(load(path) as Commission)
		_expect(errs, fl != null, "[⑤ %s] 관중 앞에서가 없다" % path.get_file())
		if fl == null:
			continue
		var want_recipe: Dictionary = want["recipe"]
		var got_keys: Array = fl.recipe.keys()
		_expect(errs, got_keys == want_recipe.keys(), "[⑤ %s] recipe 열쇠 %s (기대 %s)" % [path.get_file(), str(got_keys), str(want_recipe.keys())])
		for key in want_recipe:
			_expect(errs, int(fl.recipe.get(key, 0)) == int(want_recipe[key]), "[⑤ %s] %s 상한" % [path.get_file(), key])
		_expect(errs, fl.clap_part == int(want["part"]), "[⑤ %s] clap_part %d" % [path.get_file(), fl.clap_part])
		var want_labels: Dictionary = want["labels"]
		_expect(errs, fl.labels.size() == want_labels.size(), "[⑤ %s] labels %s" % [path.get_file(), str(fl.labels)])
		for key in want_labels:
			_expect(errs, str(fl.labels.get(key, "")) == str(want_labels[key]), "[⑤ %s] labels %s" % [path.get_file(), key])
		_expect(errs, fl.claps_needed == int(want.get("claps", 3)) and fl.per_kind == 1 and fl.short_penalty == 25, "[⑤ %s] 기본값이 바뀜" % path.get_file())
		_expect(errs, filled.has(path), "[⑤ %s] 규칙 순회에 안 걸렸다" % path.get_file())
	_expect(errs, filled.size() == R09I_RECIPES.size(), "[⑤] recipe가 찬 판 %d (기대 %d)" % [filled.size(), R09I_RECIPES.size()])
	# ⑥ 연습 ball은 기본 셋의 판으로 남는다
	var ball := _flourish_of(load(CROWD_TRIALS[0]) as Commission)
	_expect(errs, ball != null and ball.recipe.is_empty() and ball.labels.is_empty() and ball.clap_part == -1, "[⑥] ball의 recipe가 비어 있지 않다")
	_expect(errs, blank_trial >= 1, "[⑥] 시험 쪽에 빈 판이 없다")
	return _result(errs)


# ================================================================ T552

func _own_events(file: String, t: float) -> Array:
	match file:
		"town_gown_3.tres":
			return [_att(t, AR.GRAZE, PART.SWORD_HAND)]
		"relic_3.tres":
			return _sweep_events(t, false)
		"dojo_2.tres", "busker_song.tres":
			return [_tell(t), _feint(t + 0.2), _strike(t + 0.4, SR.PARRIED)]
		"straw_stall.tres":
			return [_tell(t, true), _strike(t + 0.6, SR.BLOCKED)]
		"master_show.tres":
			return [_att(t, AR.GRAZE, PART.SWORD_ARM)]
		"bet_crowd.tres":
			return [_att(t, AR.GRAZE, PART.SWORD_HAND)]
	return [_att(t, AR.GRAZE, PART.TORSO, {"meet": &"hit"})]


## 그 판에 없는 공통 재주(머리 · 런지)의 공격과 그 off 글.
func _off_event(file: String, t: float) -> Dictionary:
	if file == "relic_3.tres" or file == "dojo_2.tres" or file == "busker_song.tres":
		return _lunge(t)
	return _h(t)


func t552_recipe_screen() -> String:
	var errs: Array[String] = []
	for path: String in R09I_RECIPES:
		var file := path.get_file()
		var c := (load(path) as Commission).duplicate(true) as Commission
		var need := _flourish_of(c).claps_needed
		var duel := _spawn(c)
		duel.call("advance", 1.0 / 60.0)
		var core := duel.get("core") as DuelCore
		var hud := duel.get_node("HUD")
		# ① 조건 칸
		var cond_label: Label = hud.get("_condition_label")
		var lines := cond_label.get_line_count()
		if lines > 0:
			_expect(errs, lines <= cond_label.get_visible_line_count(), "[① %s] 조건 칸 %d줄, 보이는 줄 %d" % [file, lines, cond_label.get_visible_line_count()])
		else:
			var lf: Font = cond_label.get_theme_default_font()
			var fs := cond_label.get_theme_font_size("font_size")
			var h := lf.get_multiline_string_size(cond_label.text, HORIZONTAL_ALIGNMENT_LEFT, cond_label.size.x, fs, -1, TextServer.BREAK_WORD_BOUND | TextServer.BREAK_MANDATORY).y
			_expect(errs, h <= cond_label.size.y, "[① %s] 조건 글 높이 %d, 칸 %d" % [file, int(h), int(cond_label.size.y)])
		# ② 게이지 글
		var meter: Control = hud.get("_meter")
		_expect(errs, meter != null and meter.visible and str(meter.get("text")).contains("박수 0/%d" % need), "[② %s] 게이지 글: %s" % [file, str(meter.get("text")) if meter != null else "없음"])
		# ③ 그 판만의 재주 하나 뒤
		for ev in _own_events(file, core.time):
			core.record.add(ev)
		duel.call("advance", 1.0 / 60.0)
		_expect(errs, meter != null and str(meter.get("text")).contains("박수 1/%d" % need), "[③ %s] 게이지 글: %s" % [file, str(meter.get("text")) if meter != null else "없음"])
		var fl := _flourish_of(c)
		if file == "town_gown_3.tres" or file == "r09e_crowd_guild.tres":
			_expect(errs, fl.attack_note(core.record).begins_with("박수 — "), "[③ %s] 공격 글 '%s'" % [file, fl.attack_note(core.record)])
		_free_live()
		# ④ 그 판에 없는 공통 재주 — off 글, 게이지는 그대로
		var c2 := (load(path) as Commission).duplicate(true) as Commission
		var duel2 := _spawn(c2)
		duel2.call("advance", 1.0 / 60.0)
		var core2 := duel2.get("core") as DuelCore
		core2.record.add(_off_event(file, core2.time))
		duel2.call("advance", 1.0 / 60.0)
		var meter2: Control = duel2.get_node("HUD").get("_meter")
		var want_note: String = "박수 없음"
		var got_note: String = _flourish_of(c2).attack_note(core2.record)
		_expect(errs, got_note == want_note, "[④ %s] 공격 글 '%s' (기대 '%s')" % [file, got_note, want_note])
		_expect(errs, meter2 != null and str(meter2.get("text")).contains("박수 0/%d" % need), "[④ %s] 게이지 글: %s" % [file, str(meter2.get("text")) if meter2 != null else "없음"])
		_free_live()
	# ⑤ 박수 소리 — 새 재주의 박수에도 한 번
	var guild := (load(CROWD_TRIALS[1]) as Commission).duplicate(true) as Commission
	var duel3 := _spawn(guild)
	var s := _clap_sound()
	(duel3.get("_sounds") as DuelSounds).sound = s
	duel3.call("advance", 1.0 / 60.0)
	_clap(duel3, _att(1.0, AR.GRAZE, PART.TORSO, {"meet": &"hit"}))
	_expect(errs, _claps_heard(s) == 1, "[⑤ 맞받아 찌름] 박수 %d번 (기대 1)" % _claps_heard(s))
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
