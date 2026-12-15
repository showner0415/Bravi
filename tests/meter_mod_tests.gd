extends RefCounted
## T553: 게이지 판의 덧조건 데이터 규칙 — 짝 표(계획 R10a, 결정 5226 · 5231). 표의 원본은 이 파일의 PAIRS다.
## T554: 화면 자리(5227) — 조건 글 바닥과 게이지 · 패널을 테스트 쪽에서 따로 잰다(HUD의 셈을 거꾸로 적지 않는다).
## T555: 어김 글의 자리(5233, 메모리 판만). 로드한 자원은 사본 · 새 객체로만 쓴다.

const DT := preload("res://scripts/duel/duel_types.gd")
const SelectScript := preload("res://scripts/commission/commission_select.gd")

const SR := DT.StrikeResult
const AR := DT.AttackResult
const PART := DT.Part
const DIR := DT.Direction
const DIST := DT.Distance

const COMMISSION_DIR := "res://data/commissions"
const TRIAL_DIR := "res://data/trials"
const DUEL_PATH := "res://scenes/duel/duel.tscn"
const BAKER_PATH := "res://data/commissions/variants/close_baker.tres"
const THRUST_TRIAL := "res://data/trials/r08a_no_thrust.tres"
const R10B_HOLD := "res://data/trials/r10b_hold_no_thrust.tres"

const COLS: Array[String] = ["THRUST", "RETREAT", "TOUCHED", "HABIT", "BEFORE", "AFTER", "CLOSE"]
const ROWS: Array[String] = ["HOLD", "SEQUENCE", "PROVOKE", "SPAR", "DISARM", "THROW_UNDETECTED", "FLOURISH"]
## 열린 짝(○)만 적는다 — 적지 않은 칸은 막힘(✕). 5226 표 그대로.
const PAIRS := {
	"HOLD": ["THRUST", "RETREAT", "TOUCHED", "BEFORE", "CLOSE"],
	"SEQUENCE": ["THRUST", "RETREAT", "TOUCHED", "BEFORE", "AFTER", "CLOSE"],
	"PROVOKE": ["THRUST", "BEFORE", "AFTER", "CLOSE"],
	"SPAR": ["THRUST", "RETREAT", "TOUCHED", "BEFORE"],
	"DISARM": ["RETREAT", "TOUCHED", "BEFORE"],
	"THROW_UNDETECTED": [],
	"FLOURISH": [],
}

var _tree: SceneTree
var _live: Array[Node] = []


func list(tree: SceneTree) -> Array:
	_tree = tree
	return [
		{"id": "T553", "name": "게이지 판의 덧조건 데이터 규칙: 덧조건 하나 이하 · 짝 표의 ○ · 표 자체 · 음의 경우(두 트리)", "fn": t553_pair_rules},
		{"id": "T554", "name": "화면 자리: 덧조건이 선 게이지 판만 게이지 · 패널이 글 밑으로 내려오고 겹치지 않으며 한도 안, 다른 판은 옛 자리", "fn": t554_layout},
		{"id": "T555", "name": "어김 글의 자리: 맞음 어김은 받아넘김 자리에 안 서고 최근 사건 줄에만, 찌르기 · 물러섬은 그대로", "fn": t555_breach_slot},
	]


func cleanup() -> void:
	for node in _live:
		if is_instance_valid(node):
			if node.get_parent() != null:
				node.get_parent().remove_child(node)
			node.free()
	_live.clear()
	_tree = null


func cleanup_live() -> void:
	var keep := _tree
	cleanup()
	_tree = keep


func _expect(errs: Array[String], cond: bool, msg: String) -> void:
	if not cond:
		errs.append(msg)


func _result(errs: Array[String]) -> String:
	return "OK" if errs.is_empty() else " / ".join(errs)


# ================================================================ 짝 표

static func cond_key(c: CommissionCondition) -> String:
	if c is HoldCondition:
		return "HOLD"
	if c is SequenceCondition:
		return "SEQUENCE"
	if c is ProvokeCondition:
		return "PROVOKE"
	if c is SparCondition:
		return "SPAR"
	if c is DisarmCondition:
		return "DISARM"
	if c is ThrowUndetectedCondition:
		return "THROW_UNDETECTED"
	if c is FlourishCondition:
		return "FLOURISH"
	return ""


static func mod_key(m: CommissionCondition) -> String:
	if m is ForbidCondition:
		var names: Array[String] = ["THRUST", "RETREAT", "TOUCHED", "HABIT"]
		return names[int((m as ForbidCondition).kind)]
	if m is TimedCondition:
		return "BEFORE" if (m as TimedCondition).kind == TimedCondition.Kind.BEFORE else "AFTER"
	if m is CloseFinishCondition:
		return "CLOSE"
	if m is SignatureFinishCondition:
		return "SIGNATURE"
	return ""


static func pair_ok(c: CommissionCondition, m: CommissionCondition) -> bool:
	var open: Array = PAIRS.get(cond_key(c), [])
	return open.has(mod_key(m))


## 게이지 판(metered)이면 덧조건 하나 이하 · 짝 표의 ○인지 보고 어긴 글을 돌려준다.
func _judge(c: Commission, metered: bool, name: String) -> Array[String]:
	var out: Array[String] = []
	if not metered:
		return out
	if c.modifiers.size() > 1:
		out.append("[① %s] 게이지 판의 덧조건이 %d개" % [name, c.modifiers.size()])
	for cond in c.conditions:
		if cond_key(cond) == "":
			continue
		for mod in c.modifiers:
			if not pair_ok(cond, mod):
				out.append("[② %s] %s × %s은 짝 표의 ✕" % [name, cond_key(cond), mod_key(mod)])
	return out


func _mem(cond: CommissionCondition, mods: Array) -> Commission:
	var c := Commission.new()
	c.conditions.append(cond)
	for m in mods:
		c.modifiers.append(m)
	return c


func _forbid(kind: int) -> ForbidCondition:
	var f := ForbidCondition.new()
	f.kind = kind as ForbidCondition.Kind
	f.penalty_per = 25
	return f


func _timed(kind: int) -> TimedCondition:
	var t := TimedCondition.new()
	t.kind = kind as TimedCondition.Kind
	t.bell_sec = 120
	t.miss_penalty = 50
	return t


func _close() -> CloseFinishCondition:
	var c := CloseFinishCondition.new()
	c.miss_penalty = 30
	return c


# ================================================================ T553

func t553_pair_rules() -> String:
	var errs: Array[String] = []
	# ①②: 두 트리
	for tree_path: String in [COMMISSION_DIR, TRIAL_DIR]:
		var n := 0
		for c: Commission in CommissionLibrary.load_tree(tree_path):
			var metered := DuelHud.has_meter(c)
			if metered and not c.modifiers.is_empty():
				n += 1
			errs.append_array(_judge(c, metered, c.resource_path.get_file()))
			if c.extra_order != null:
				var with_extra := c.with_extra_order()
				errs.append_array(_judge(with_extra, DuelHud.has_meter(with_extra), c.resource_path.get_file() + " + 덤 주문"))
		print("INFO T553 ② %s 게이지 + 덧조건 판 %d" % [tree_path, n])
	# ③: 표 자체
	var keys: Array = PAIRS.keys()
	keys.sort()
	var want: Array = ROWS.duplicate()
	want.sort()
	_expect(errs, keys == want, "[③] PAIRS의 열쇠가 줄 일곱과 다르다: %s" % str(keys))
	var total := 0
	for key: String in PAIRS:
		var open: Array = PAIRS[key]
		total += open.size()
		for col in open:
			_expect(errs, COLS.has(col), "[③] %s 줄에 열 이름이 아닌 %s" % [key, str(col)])
		_expect(errs, not open.has("HABIT"), "[③] %s 줄에 HABIT(5226 a — 버릇 피하기 열은 모두 ✕)" % key)
	_expect(errs, total == 22, "[③] ○ %d개 (기대 22)" % total)
	_expect(errs, (PAIRS["THROW_UNDETECTED"] as Array).is_empty() and (PAIRS["FLOURISH"] as Array).is_empty(), "[③] 져 주기 · 관중 앞에서 줄이 비지 않았다")
	# ④: 음의 경우(메모리)
	var neg := {
		"받아 주기 + 늦게": _mem(HoldCondition.new(), [_timed(TimedCondition.Kind.AFTER)]),
		"대련 + 밀착": _mem(SparCondition.new(), [_close()]),
		"끌어내기 + 맞음 금지": _mem(ProvokeCondition.new(), [_forbid(ForbidCondition.Kind.TOUCHED)]),
		"무장 해제 + 찌르기 금지": _mem(DisarmCondition.new(), [_forbid(ForbidCondition.Kind.THRUST)]),
	}
	for label: String in neg:
		var got := _judge(neg[label] as Commission, true, label)
		_expect(errs, got.size() == 1 and got[0].begins_with("[②"), "[④ %s] ②의 실패 글이 안 난다: %s" % [label, str(got)])
	var two := _mem(HoldCondition.new(), [_forbid(ForbidCondition.Kind.TOUCHED), _forbid(ForbidCondition.Kind.THRUST)])
	var got_two := _judge(two, true, "받아 주기 + 둘")
	_expect(errs, not got_two.is_empty() and got_two[0].begins_with("[①"), "[④ 둘] ①의 실패 글이 안 난다: %s" % str(got_two))
	var ok_pair := _judge(_mem(HoldCondition.new(), [_forbid(ForbidCondition.Kind.TOUCHED)]), true, "받아 주기 + 맞음")
	_expect(errs, ok_pair.is_empty(), "[④] ○ 짝에서 글이 났다: %s" % str(ok_pair))
	# ⑤: 맞음 금지 판의 말 규칙(5231)
	for tree_path: String in [COMMISSION_DIR, TRIAL_DIR]:
		for c: Commission in CommissionLibrary.load_tree(tree_path):
			var touched := false
			for mod in c.modifiers:
				if mod is ForbidCondition and int((mod as ForbidCondition).kind) == ForbidCondition.Kind.TOUCHED:
					touched = true
			if not touched:
				continue
			var paras := c.dialogue.split("\n")
			_expect(errs, paras.size() >= 2 and paras[1].contains("맞지"), "[⑤ %s] 둘째 문단에 '맞지'가 없다" % c.resource_path.get_file())
			for i in c.dialogue.length():
				if c.dialogue[i] >= "0" and c.dialogue[i] <= "9":
					errs.append("[⑤ %s] 사연에 숫자 %s" % [c.resource_path.get_file(), c.dialogue[i]])
					break
	# ⑥: 시험 셋
	var r10a: Array[String] = []
	for c: Commission in CommissionLibrary.load_tree(TRIAL_DIR):
		if not c.resource_path.get_file().begins_with("r10a_"):
			continue
		for cond in c.conditions:
			for mod in c.modifiers:
				r10a.append(cond_key(cond) + "+" + mod_key(mod))
	r10a.sort()
	_expect(errs, r10a == ["HOLD+TOUCHED", "SEQUENCE+CLOSE", "SPAR+BEFORE"], "[⑥] 시험 r10a_ 판의 짝이 %s" % str(r10a))
	return _result(errs)


# ================================================================ T554

## 조건 글 라벨이 잰 줄 수(x)와 한 줄 높이(y). 라벨이 안 쟀으면 기본 글꼴로 대신 잰다(T547 ④와 같은 길).
func _measure(label: Label) -> Vector2:
	var lines := label.get_line_count()
	if lines > 0:
		return Vector2(lines, label.get_line_height() + label.get_theme_constant("line_spacing"))
	var font: Font = label.get_theme_default_font()
	var fs := label.get_theme_font_size("font_size")
	var width: float = label.size.x if label.size.x > 0.0 else 310.0
	var h := font.get_multiline_string_size(label.text, HORIZONTAL_ALIGNMENT_LEFT, width, fs, -1, TextServer.BREAK_WORD_BOUND | TextServer.BREAK_MANDATORY).y
	var n := label.text.count("\n") + 1
	return Vector2(n, h / maxf(float(n), 1.0) + label.get_theme_constant("line_spacing"))


func _measure_via(label: Label) -> String:
	return "라벨" if label.get_line_count() > 0 else "글꼴"


## 의뢰를 HUD에 얹고 한 프레임 돌려 잰다. 한도 단언은 하지 않고 잰 값만 돌려준다.
func _measure_case(duel: Node, c: Commission) -> Dictionary:
	var hud: Node = duel.get_node("HUD")
	hud.call("set_commission", c)
	duel.call("advance", 1.0 / 60.0)
	var label: Label = hud.get("_condition_label")
	var meter: Control = hud.get("_meter")
	var panel: Control = hud.get("_top_left_panel")
	var m := _measure(label)
	return {
		"lines": int(m.x), "bottom": 50.0 + m.x * m.y, "line_h": m.y,
		"meter_y": meter.position.y, "meter_bottom": meter.position.y + meter.size.y,
		"panel_bottom": panel.position.y + panel.size.y, "panel_h": panel.size.y,
		"via": _measure_via(label),
	}


func _check_case(errs: Array[String], r: Dictionary, tag: String) -> void:
	_expect(errs, int(r["lines"]) <= DuelHud.COND_LINES_MAX, "[② %s] 조건 %d줄 (한도 %d)" % [tag, int(r["lines"]), DuelHud.COND_LINES_MAX])
	_expect(errs, float(r["bottom"]) + DuelHud.METER_GAP <= float(r["meter_y"]), "[② %s] 글 바닥 %.1f + 틈이 게이지 y %.1f에 닿는다" % [tag, float(r["bottom"]), float(r["meter_y"])])
	_expect(errs, float(r["meter_bottom"]) <= float(r["panel_bottom"]), "[② %s] 게이지 바닥 %.1f이 패널 바닥 %.1f 밖" % [tag, float(r["meter_bottom"]), float(r["panel_bottom"])])
	_expect(errs, float(r["panel_bottom"]) <= DuelHud.TOP_LEFT_BOTTOM_MAX, "[② %s] 패널 바닥 %.1f > %.0f" % [tag, float(r["panel_bottom"]), DuelHud.TOP_LEFT_BOTTOM_MAX])


func _make_mod(key: String) -> CommissionCondition:
	match key:
		"THRUST":
			return _forbid(ForbidCondition.Kind.THRUST)
		"RETREAT":
			return _forbid(ForbidCondition.Kind.RETREAT)
		"TOUCHED":
			return _forbid(ForbidCondition.Kind.TOUCHED)
		"BEFORE":
			return _timed(TimedCondition.Kind.BEFORE)
		"AFTER":
			return _timed(TimedCondition.Kind.AFTER)
		"CLOSE":
			return _close()
	return null


func _old_rects(hud: Node) -> bool:
	var meter: Control = hud.get("_meter")
	var panel: Control = hud.get("_top_left_panel")
	return Rect2(meter.position, meter.size).is_equal_approx(Rect2(20, 128, 310, 18)) and Rect2(panel.position, panel.size).is_equal_approx(Rect2(10, 6, 330, 150))


func _plain_baker() -> Commission:
	var c := (load(BAKER_PATH) as Commission).duplicate(true) as Commission
	c.modifiers.clear()
	return c


func t554_layout() -> String:
	var errs: Array[String] = []
	# ① 순수 셈
	for b in [70.0, 110.0, 190.0]:
		var d := DuelHud.cond_layout(b, false)
		_expect(errs, float(d["meter_y"]) == 128.0 and float(d["panel_h"]) == 150.0, "[① %.0f] 안 옮기는 판의 자리가 옛 자리가 아니다" % b)
	var d110 := DuelHud.cond_layout(110.0, true)
	_expect(errs, float(d110["meter_y"]) == 128.0 and float(d110["panel_h"]) == 150.0, "[①] 110에서 움직였다")
	var d132 := DuelHud.cond_layout(132.0, true)
	_expect(errs, float(d132["meter_y"]) == 136.0 and float(d132["panel_h"]) == 158.0, "[①] 132 → %s" % str(d132))
	_expect(errs, float(DuelHud.cond_layout(132.4, true)["meter_y"]) == 137.0, "[①] 132.4가 137로 올림되지 않는다")
	var lab := Label.new()
	lab.size = Vector2(310, 74)
	lab.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	lab.add_theme_font_size_override("font_size", 16)
	lab.text = "야경대장이 새 순찰대원들 앞에서 칼 받는 시범을 서 달라 한다. 여러 번 받아 준 다음에 이겨라.\n한 번도 맞지 말고 깨끗이 받아야 한다. 다 받기 전에 먼저 칼을 대도 안 된다."
	var ll := DuelHud.label_lines(lab)
	_expect(errs, ll.x >= 2.0 and ll.y > 0.0, "[①] 트리 밖 라벨의 줄 수 %.0f · 높이 %.1f (대신 길이 0을 돌려줌)" % [ll.x, ll.y])
	lab.free()

	# ② 높이: 한 씬의 HUD에 의뢰를 차례로 얹는다
	var duel_a := _spawn(_plain_baker())
	duel_a.call("advance", 1.0 / 60.0)
	var all_trees: Array[Commission] = []
	all_trees.append_array(CommissionLibrary.load_tree(COMMISSION_DIR))
	all_trees.append_array(CommissionLibrary.load_tree(TRIAL_DIR))
	var real_n := 0
	var extra_n := 0
	for c: Commission in all_trees:
		if DuelHud.has_meter(c) and not c.modifiers.is_empty():
			real_n += 1
			var rr := _measure_case(duel_a, c.duplicate(true) as Commission)
			_check_case(errs, rr, "진짜 " + c.resource_path.get_file())
			# ⑤ 카드
			_expect(errs, SelectScript.condition_lines(c) <= SelectScript.COND_LINES, "[⑤ %s] 카드 조건 %d줄" % [c.resource_path.get_file(), SelectScript.condition_lines(c)])
		elif DuelHud.has_meter(c) and c.modifiers.is_empty() and c.extra_order != null:
			extra_n += 1
			_check_case(errs, _measure_case(duel_a, c.with_extra_order().duplicate(true) as Commission), "진짜 덤 " + c.resource_path.get_file())
	print("INFO T554 ② 진짜 게이지 + 덧조건 판 %d" % real_n)
	print("INFO T554 ② 게이지 + 덤 사본 %d" % extra_n)
	for key: String in ROWS:
		var open: Array = PAIRS[key]
		if open.is_empty():
			continue
		var best: Commission = null
		var best_len := -1
		for c: Commission in all_trees:
			for cond in c.conditions:
				if cond_key(cond) == key and "\n".join(c.describe()).length() > best_len:
					best = c
					best_len = "\n".join(c.describe()).length()
		if best == null:
			errs.append("[② 합성] %s 본 조건의 판이 두 트리에 없다" % key)
			continue
		for col in open:
			var synth := best.duplicate(true) as Commission
			synth.modifiers.clear()
			synth.modifiers.append(_make_mod(col))
			var rs := _measure_case(duel_a, synth)
			_check_case(errs, rs, "합성 %s × %s" % [key, col])
			print("INFO T554 ② 합성 %s × %s — 줄 %d · 바닥 %.1f · 게이지 y %.0f · 패널 바닥 %.0f · 길 %s · 카드 %d줄" % [
				key, col, int(rs["lines"]), float(rs["bottom"]), float(rs["meter_y"]), float(rs["panel_bottom"]), str(rs["via"]), SelectScript.condition_lines(synth)])
	cleanup_live()

	# ③ 씬: 맞음 금지를 얹은 close_baker 사본
	var baker := _plain_baker()
	baker.modifiers.append(_forbid(ForbidCondition.Kind.TOUCHED))
	var duel := _spawn(baker)
	duel.call("advance", 1.0 / 60.0)
	var hud: Node = duel.get_node("HUD")
	var meter: Control = hud.get("_meter")
	var panel: Control = hud.get("_top_left_panel")
	var label: Label = hud.get("_condition_label")
	var m := _measure(label)
	var bottom := 50.0 + m.x * m.y
	_expect(errs, meter.visible, "[③] 받아 주기 게이지가 안 보인다")
	_expect(errs, bottom + DuelHud.METER_GAP <= meter.position.y, "[③] 글 바닥 %.1f + 틈이 게이지 y %.1f에 닿는다" % [bottom, meter.position.y])
	_expect(errs, meter.position.y + meter.size.y <= panel.position.y + panel.size.y, "[③] 게이지가 패널 밖")
	_expect(errs, is_equal_approx(panel.size.y, meter.position.y + 22.0), "[③] 패널 높이 %.1f != 게이지 y + 22" % panel.size.y)
	_expect(errs, panel.position.y + panel.size.y <= DuelHud.TOP_LEFT_BOTTOM_MAX, "[③] 패널 바닥 %.1f > 200" % (panel.position.y + panel.size.y))
	print("INFO T554 ③ 잰 줄 %d · 줄 높이 %.1f · 바닥 %.1f · 게이지 y %.0f · 길 %s" % [int(m.x), m.y, bottom, meter.position.y, _measure_via(label)])
	# ④ 다시 놓기: 덧조건 없는 판이 오면 옛 사각형으로
	hud.call("set_commission", _plain_baker())
	duel.call("advance", 1.0 / 60.0)
	_expect(errs, _old_rects(hud) and not bool(hud.get("_layout_moved")), "[④] 덧조건 없는 판으로 바꿔도 옛 자리로 안 돌아온다")
	cleanup_live()
	# ③ C2: 시험 셋(진짜 의뢰는 trial 폴더의 r10a_ 판)
	for tc: Commission in CommissionLibrary.load_tree(TRIAL_DIR):
		var tname := tc.resource_path.get_file()
		var is_extra_trial := tname.begins_with("r10b_") and DuelHud.has_meter(tc)
		if not tname.begins_with("r10a_") and not is_extra_trial:
			continue
		var shown_tc := tc.with_extra_order() if is_extra_trial else tc
		var duel_t := _spawn(shown_tc.duplicate(true) as Commission)
		duel_t.call("advance", 1.0 / 60.0)
		var hud_t: Node = duel_t.get_node("HUD")
		var meter_t: Control = hud_t.get("_meter")
		var panel_t: Control = hud_t.get("_top_left_panel")
		var m_t := _measure(hud_t.get("_condition_label") as Label)
		var bottom_t := 50.0 + m_t.x * m_t.y
		_expect(errs, meter_t.visible, "[③ %s] 게이지가 안 보인다" % tname)
		_expect(errs, bottom_t + DuelHud.METER_GAP <= meter_t.position.y, "[③ %s] 글 바닥 %.1f + 틈이 게이지 y %.1f에 닿는다" % [tname, bottom_t, meter_t.position.y])
		_expect(errs, meter_t.position.y + meter_t.size.y <= panel_t.position.y + panel_t.size.y, "[③ %s] 게이지가 패널 밖" % tname)
		_expect(errs, is_equal_approx(panel_t.size.y, meter_t.position.y + 22.0), "[③ %s] 패널 높이 %.1f != 게이지 y + 22" % [tname, panel_t.size.y])
		_expect(errs, panel_t.position.y + panel_t.size.y <= DuelHud.TOP_LEFT_BOTTOM_MAX, "[③ %s] 패널 바닥 %.1f > 200" % [tname, panel_t.position.y + panel_t.size.y])
		cleanup_live()
	# 옛 자리 그대로: 덧조건 없음 · 게이지 없음 · 자유 결투
	var thrust_copy := (load(THRUST_TRIAL) as Commission).duplicate(true) as Commission
	var olds := {"덧조건 없음": _plain_baker(), "게이지 없음": thrust_copy, "덤 안 맡음": (load(R10B_HOLD) as Commission).duplicate(true), "자유 결투": null}
	for tag: String in olds:
		var duel_o := _spawn(olds[tag] as Commission)
		duel_o.call("advance", 1.0 / 60.0)
		_expect(errs, _old_rects(duel_o.get_node("HUD")), "[③ %s] 옛 자리가 아니다" % tag)
		cleanup_live()
	return _result(errs)


# ================================================================ T555

func _forbid_of(c: Commission, kind: int) -> ForbidCondition:
	for m in c.modifiers:
		if m is ForbidCondition and int((m as ForbidCondition).kind) == kind:
			return m as ForbidCondition
	return null


func t555_breach_slot() -> String:
	var errs: Array[String] = []
	var c := (load(THRUST_TRIAL) as Commission).duplicate(true) as Commission
	for k: int in [ForbidCondition.Kind.THRUST, ForbidCondition.Kind.RETREAT, ForbidCondition.Kind.TOUCHED]:
		if _forbid_of(c, k) == null:
			c.modifiers.append(_forbid(k))
	var duel := _spawn(c)
	duel.call("advance", 1.0 / 60.0)
	var hud: Node = duel.get_node("HUD")
	var view: Object = duel.get("_opponent_view")
	# ① 맞음
	var f_touch := _forbid_of(c, ForbidCondition.Kind.TOUCHED)
	var ev1 := _strike(10.0, SR.HIT, {"posture_loss": 1, "situation": 0})
	_expect(errs, f_touch.breach_note(ev1) != "", "[①] 맞음 금지가 맞음을 어김으로 안 본다")
	view.set("_deflect_text", "")
	var shown1: bool = duel.call("_show_breach_note", ev1)
	_expect(errs, not shown1, "[①] 맞음 어김이 받아넘김 자리에 섰다")
	_expect(errs, str(view.get("_deflect_text")) == "", "[①] 받아넘김 자리 글이 %s" % str(view.get("_deflect_text")))
	hud.call("on_event", ev1)
	var log_lines: Array = hud.get("_log")
	var last := str(log_lines[log_lines.size() - 1]) if not log_lines.is_empty() else ""
	_expect(errs, last == "금지 어김: " + f_touch.breach_note(ev1), "[①] 최근 사건 줄의 마지막이 '%s'" % last)
	# ② 찌르기
	var f_thrust := _forbid_of(c, ForbidCondition.Kind.THRUST)
	var ev2 := _attack(12.0, AR.GRAZE, PART.TORSO)
	view.set("_deflect_text", "")
	var shown2: bool = duel.call("_show_breach_note", ev2)
	_expect(errs, shown2, "[②] 찌르기 어김이 안 섰다")
	_expect(errs, str(view.get("_deflect_text")) == f_thrust.breach_note(ev2), "[②] 받아넘김 자리 글이 '%s'" % str(view.get("_deflect_text")))
	# ③ 물러섬
	var f_retreat := _forbid_of(c, ForbidCondition.Kind.RETREAT)
	var ev3 := _dist(14.0, DIST.FAR, "player")
	view.set("_deflect_text", "")
	var shown3: bool = duel.call("_show_breach_note", ev3)
	_expect(errs, shown3, "[③] 물러섬 어김이 안 섰다")
	_expect(errs, str(view.get("_deflect_text")) == f_retreat.breach_note(ev3), "[③] 받아넘김 자리 글이 '%s'" % str(view.get("_deflect_text")))
	# ④ 막힌 맞음
	var ev4 := _strike(16.0, SR.BLOCKED, {"posture_loss": 0})
	view.set("_deflect_text", "")
	var shown4: bool = duel.call("_show_breach_note", ev4)
	_expect(errs, not shown4 and f_touch.breach_note(ev4) == "" and str(view.get("_deflect_text")) == "", "[④] 막힌 맞음이 어김으로 읽혔다")
	cleanup_live()
	return _result(errs)


# ================================================================ 도우미

func _spawn(commission: Commission) -> Node:
	var duel: Node = (load(DUEL_PATH) as PackedScene).instantiate()
	duel.set("commission", commission)
	duel.set("mouse_aim_enabled", false)
	duel.set("rng_seed", 1)
	_tree.root.add_child(duel)
	_live.append(duel)
	return duel


func _attack(t: float, result: int, part: int, extra := {}) -> Dictionary:
	var ev := {"type": DuelRecord.ATTACK, "t": t, "result": result, "part": part, "direction": DIR.CENTER, "height": DT.Height.MID,
		"distance": DIST.ENGAGE, "pressed_distance": DIST.ENGAGE, "lunge": false}
	ev.merge(extra, true)
	return ev


func _strike(t: float, result: int, extra := {}) -> Dictionary:
	var ev := {"type": DuelRecord.STRIKE, "t": t, "result": result, "situation": -1, "recovery": 0.0}
	ev.merge(extra, true)
	return ev


func _dist(t: float, distance: int, by: String) -> Dictionary:
	return {"type": DuelRecord.DISTANCE, "t": t, "distance": distance, "by": by}
