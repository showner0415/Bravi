extends RefCounted
## T516: 시간 창 셈(계획 R08c C1, 결정 5023~5027). 메모리의 TimedCondition과 손으로 지은 기록만 쓴다(로드한 자원은 읽기만).
## T518: 결투 화면의 시간 줄(①~④). 로드한 자원은 사본으로만 쓴다.

const DT := preload("res://scripts/duel/duel_types.gd")
const ChainTests := preload("res://tests/chain_tests.gd")

const AR := DT.AttackResult
const PART := DT.Part

const G := AR.GRAZE
const H := AR.HIT

const DUEL_PATH := "res://scenes/duel/duel.tscn"
const THRUST_TRIAL := "res://data/trials/r08a_no_thrust.tres"
const OPPONENT_PATH := "res://data/opponents/opponent_02.tres"
const TIME_FONT_SIZE := 20
const TIME_WIDTH := 360.0

var _tree: SceneTree
var _live: Array[Node] = []


func list(tree: SceneTree) -> Array:
	_tree = tree
	return [
		{"id": "T516", "name": "시간 창 셈: 대본 · 경계 · 끝 사유 · 바닥과 합 · 덮지 않은 것 · 글 · 종 글 · 기반의 빈 종 글 · 조합 열쇠", "fn": t516_timed_math},
		{"id": "T518", "name": "결투 화면의 시간 줄: 종 글 · 종 울림 · 덧조건 없는 판은 옛 글 그대로 · 새 글의 글자와 폭", "fn": t518_duel_screen},
	]


func cleanup() -> void:
	for node in _live:
		if is_instance_valid(node):
			if node.get_parent() != null:
				node.get_parent().remove_child(node)
			node.free()
	_live.clear()


func _expect(errs: Array[String], cond: bool, msg: String) -> void:
	if not cond:
		errs.append(msg)


func t516_timed_math() -> String:
	var errs: Array[String] = []
	var f := _timed(TimedCondition.Kind.BEFORE, 45, 30)
	var s := _timed(TimedCondition.Kind.AFTER, 60, 50)
	var fc := _commission([FirstBloodCondition.new()], f)
	var sc := _commission([FirstBloodCondition.new()], s)
	var torso := [_attack(10.0, H, PART.TORSO)]
	# ① T490 새 줄의 네 대본
	_expect(errs, fc.evaluate(_record(torso, DT.EndReason.CONDITION, 20.0)) == 100, "[①] F 20초")
	_expect(errs, fc.evaluate(_record(torso, DT.EndReason.CONDITION, 100.0)) == 70, "[①] F 100초")
	_expect(errs, sc.evaluate(_record(torso, DT.EndReason.CONDITION, 125.0)) == 100, "[①] S 125초")
	_expect(errs, sc.evaluate(_record(torso, DT.EndReason.CONDITION, 20.0)) == 50, "[①] S 20초")
	# ② 경계: 종과 같은 시각은 지킴
	_expect(errs, fc.evaluate(_record(torso, DT.EndReason.CONDITION, 45.0)) == 100, "[②] F 45.0")
	_expect(errs, fc.evaluate(_record(torso, DT.EndReason.CONDITION, 45.1)) == 70, "[②] F 45.1")
	_expect(errs, sc.evaluate(_record(torso, DT.EndReason.CONDITION, 60.0)) == 100, "[②] S 60.0")
	_expect(errs, sc.evaluate(_record(torso, DT.EndReason.CONDITION, 59.9)) == 50, "[②] S 59.9")
	# ③ 끝 사유
	var graze := [_attack(10.0, G, PART.TORSO)]
	var time_up := _record(graze, DT.EndReason.TIME_UP, 150.0)
	_expect(errs, fc.evaluate(time_up) == 0 and f.penalty(time_up) == 0 and f.explain(time_up).is_empty(), "[③] 시간 끝: %d / %d" % [fc.evaluate(time_up), f.penalty(time_up)])
	var defeated := _record(torso, DT.EndReason.PLAYER_DEFEATED, 20.0)
	_expect(errs, s.penalty(defeated) == 0, "[③] 내 패배의 감점 %d" % s.penalty(defeated))
	var open := _record(torso, DT.EndReason.NONE, 100.0)
	_expect(errs, f.penalty(open) == 0, "[③] 끝나지 않은 기록의 감점 %d" % f.penalty(open))
	# ④ 바닥과 합
	var head := [_attack(10.0, H, PART.HEAD)]
	_expect(errs, fc.evaluate(_record(head, DT.EndReason.CONDITION, 100.0)) == 10, "[④] 머리 F")
	_expect(errs, sc.evaluate(_record(head, DT.EndReason.CONDITION, 20.0)) == 0, "[④] 머리 S 바닥")
	var forbid := ForbidCondition.new()
	forbid.kind = ForbidCondition.Kind.THRUST
	var both := _commission([FirstBloodCondition.new()], f)
	both.modifiers.append(forbid)
	_expect(errs, both.evaluate(_record(torso, DT.EndReason.CONDITION, 100.0)) == 45, "[④] 금지 + 시간 창 합 %d" % both.evaluate(_record(torso, DT.EndReason.CONDITION, 100.0)))
	# ⑤ 덮지 않은 것
	var ended := _record(torso, DT.EndReason.CONDITION, 20.0)
	_expect(errs, f.breach_note(torso[0] as Dictionary) == "", "[⑤] breach_note")
	_expect(errs, f.warning_now(DT.Direction.CENTER, DT.Distance.ENGAGE) == "", "[⑤] warning_now")
	_expect(errs, not f.forbids_retreat(), "[⑤] forbids_retreat")
	_expect(errs, f.check_end(ended) == "", "[⑤] check_end")
	_expect(errs, f.live_meter(ended).is_empty(), "[⑤] live_meter")
	_expect(errs, f.stagger_hint(ended) == "", "[⑤] stagger_hint")
	_expect(errs, f.attack_note(ended) == "", "[⑤] attack_note")
	_expect(errs, f.end_moment(ended) == &"", "[⑤] end_moment")
	_expect(errs, not f.spares_injury_duel(), "[⑤] spares_injury_duel")
	# ⑥ describe
	_expect(errs, f.describe() == "종(45초) 전에 끝내기 · 넘기면 -30", "[⑥] F: %s" % f.describe())
	_expect(errs, s.describe() == "종(60초) 뒤에 끝내기 · 앞서면 -50", "[⑥] S: %s" % s.describe())
	# ⑦ explain
	_lines(errs, "⑦ F 20", f.explain(_record(torso, DT.EndReason.CONDITION, 20.0)), ["종(45초) 전에 끝냈다 — 감점 없음"])
	_lines(errs, "⑦ F 100", f.explain(_record(torso, DT.EndReason.CONDITION, 100.0)), ["종 뒤에 끝냈다 — 100.0초 · -30"])
	_lines(errs, "⑦ S 125", s.explain(_record(torso, DT.EndReason.CONDITION, 125.0)), ["종(60초) 뒤에 끝냈다 — 감점 없음"])
	_lines(errs, "⑦ S 20", s.explain(_record(torso, DT.EndReason.CONDITION, 20.0)), ["종 전에 끝냈다 — 20.0초 · -50"])
	var whole := fc.explain(_record(torso, DT.EndReason.CONDITION, 100.0))
	_expect(errs, whole.size() == 2 and whole[1] == "종 뒤에 끝냈다 — 100.0초 · -30", "[⑦] 의뢰 explain: %s" % str(whole))
	# ⑧ clock_mark
	_expect(errs, f.clock_mark(0.0) == "종까지 45.0초", "[⑧] 0.0: %s" % f.clock_mark(0.0))
	_expect(errs, f.clock_mark(12.34) == "종까지 32.7초", "[⑧] 12.34: %s" % f.clock_mark(12.34))
	_expect(errs, f.clock_mark(45.0) == "종 울림", "[⑧] 45.0: %s" % f.clock_mark(45.0))
	_expect(errs, f.clock_mark(80.0) == "종 울림", "[⑧] 80.0: %s" % f.clock_mark(80.0))
	_expect(errs, s.clock_mark(59.0) == "종까지 1.0초", "[⑧] S 59.0: %s" % s.clock_mark(59.0))
	# ⑨ 기반
	_expect(errs, CommissionCondition.new().clock_mark(10.0) == "", "[⑨] 기반")
	_expect(errs, ForbidCondition.new().clock_mark(10.0) == "", "[⑨] 금지")
	# ⑩ 조합 열쇠
	var chain := ChainTests.new()
	var fk: String = chain._combo_key(fc)
	var sk: String = chain._combo_key(sc)
	_expect(errs, fk != sk, "[⑩] 빨리 · 늦게의 열쇠가 같다: %s" % fk)
	_expect(errs, fk.contains("timed_condition.gd:0"), "[⑩] 빨리 열쇠: %s" % fk)
	_expect(errs, sk.contains("timed_condition.gd:1"), "[⑩] 늦게 열쇠: %s" % sk)
	return "OK" if errs.is_empty() else " / ".join(errs)


func t518_duel_screen() -> String:
	var errs: Array[String] = []
	var f := _timed(TimedCondition.Kind.BEFORE, 45, 30)
	var trial := load(THRUST_TRIAL).duplicate(true) as Commission
	var timed := trial.duplicate(true) as Commission
	var mods: Array[CommissionCondition] = [f]
	timed.modifiers = mods
	# ① 종 글
	var duel := _spawn(timed)
	var core := duel.get("core") as DuelCore
	duel.call("advance", 1.0 / 60.0)
	var hud := duel.get_node("HUD")
	var label: Label = hud.get("_time_label")
	_expect(errs, label.text.begins_with("남은 시간 ") and label.text.contains("종까지 ") and not label.text.contains("경과"), "[①] 시간 줄: %s" % label.text)
	# ② 종 울림
	core.time = 50.0
	hud.call("refresh", core)
	_expect(errs, label.text == "남은 시간 100.0초 · 종 울림", "[②] 종 울림 글: %s" % label.text)
	_free_live()
	# ③ 그대로인 것
	var plain := _spawn(trial)
	plain.call("advance", 1.0 / 60.0)
	var plain_core := plain.get("core") as DuelCore
	_expect(errs, (plain.get_node("HUD").get("_time_label") as Label).text == _old_text(plain_core), "[③] 금지 덧조건 판의 시간 줄이 바뀌었다")
	_expect(errs, DuelHud.time_text(null, plain_core) == _old_text(plain_core), "[③] time_text(null)")
	_free_live()
	var free_duel := _spawn(null)
	free_duel.call("advance", 1.0 / 60.0)
	_expect(errs, (free_duel.get_node("HUD").get("_time_label") as Label).text == _old_text(free_duel.get("core") as DuelCore), "[③] 자유 결투의 시간 줄이 바뀌었다")
	_free_live()
	# ④ 글자와 폭
	var probe := _spawn(timed)
	probe.call("advance", 1.0 / 60.0)
	var probe_label: Label = probe.get_node("HUD").get("_time_label")
	var font: Font = probe_label.get_theme_font("font")
	var texts: Array[String] = ["남은 시간 150.0초 · 종까지 120.0초", "남은 시간 150.0초 · 종 울림"]
	for text in texts:
		for i in text.length():
			_expect(errs, font.has_char(text.unicode_at(i)), "[④] 글꼴에 없는 글자 '%s': %s" % [text.substr(i, 1), text])
		var width := font.get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, TIME_FONT_SIZE).x
		_expect(errs, width <= TIME_WIDTH, "[④] 글이 %dpx(한도 %d): %s" % [int(width), int(TIME_WIDTH), text])
	var old_width := font.get_string_size("남은 시간 150.0초 · 경과 150.0초", HORIZONTAL_ALIGNMENT_LEFT, -1, TIME_FONT_SIZE).x
	print("INFO T518 옛 글의 폭 %dpx" % int(old_width))
	_free_live()
	return "OK" if errs.is_empty() else " / ".join(errs)


func _old_text(core: DuelCore) -> String:
	return "남은 시간 %.1f초 · 경과 %.1f초" % [maxf(core.rules.time_limit - core.time, 0.0), core.time]


func _lines(errs: Array[String], label: String, got: Array[String], want: Array[String]) -> void:
	_expect(errs, got == want, "[%s] %s, 기대 %s" % [label, str(got), str(want)])


func _timed(kind: TimedCondition.Kind, bell: int, penalty: int) -> TimedCondition:
	var cond := TimedCondition.new()
	cond.kind = kind
	cond.bell_sec = bell
	cond.miss_penalty = penalty
	return cond


func _commission(conditions: Array[CommissionCondition], modifier: CommissionCondition) -> Commission:
	var commission := Commission.new()
	commission.conditions = conditions
	commission.modifiers.append(modifier)
	commission.opponent = load(OPPONENT_PATH)
	return commission


func _spawn(commission: Commission) -> Node:
	var duel: Node = (load(DUEL_PATH) as PackedScene).instantiate()
	duel.set("commission", commission)
	duel.set("mouse_aim_enabled", false)
	duel.set("rng_seed", 1)
	_tree.root.add_child(duel)
	_live.append(duel)
	return duel


func _free_live() -> void:
	cleanup()


func _attack(t: float, result: int, part: int) -> Dictionary:
	return {"type": DuelRecord.ATTACK, "t": t, "result": result, "part": part, "direction": DT.Direction.CENTER, "height": DT.Height.MID,
		"distance": DT.Distance.ENGAGE, "pressed_distance": DT.Distance.ENGAGE, "lunge": false}


func _record(events: Array, reason: int, elapsed: float) -> DuelRecord:
	var rec := DuelRecord.new()
	for ev: Dictionary in events:
		rec.add(ev)
	rec.elapsed = elapsed
	if reason != DT.EndReason.NONE:
		rec.ended = true
		rec.end_reason = reason
	return rec
