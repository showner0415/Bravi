extends RefCounted
## T513: 차례 셈(계획 R08b C1, 결정 5011~5019). 메모리의 SequenceCondition과 손으로 지은 기록만 쓴다(로드한 자원 0).
## T514 · T515(C2): 시험 의뢰 둘의 데이터 규칙과 결투 화면의 글. 로드한 자원은 사본으로만 쓴다.

const DT := preload("res://scripts/duel/duel_types.gd")
const ChainTests := preload("res://tests/chain_tests.gd")
const SequelTests := preload("res://tests/sequel_tests.gd")
const ChapterTests := preload("res://tests/chapter_tests.gd")

const AR := DT.AttackResult
const PART := DT.Part

const G := AR.GRAZE
const H := AR.HIT


const TRIAL_DIR := "res://data/trials"
const COMMISSION_DIR := "res://data/commissions"
const ARM_TRIAL := "res://data/trials/r08b_arm_head.tres"
const LEG_TRIAL := "res://data/trials/r08b_leg_torso.tres"
const DUEL_PATH := "res://scenes/duel/duel.tscn"
# 5021 ②: 뒤 단계 부위의 스침까지 금하는 낱말. 사연 둘째 문단에 하나는 있어야 한다.
const SEQ_GRAZE_BAN_WORDS := ["칼끝도", "스치지도", "스쳐도"]
const METER_FONT_SIZE := 14
const METER_WIDTH := 190.0

var _tree: SceneTree
var _live: Array[Node] = []


func list(tree: SceneTree) -> Array:
	_tree = tree
	return [
		{"id": "T513", "name": "차례 셈: 단계 채움 · 어김 · 건너뜀 · 다른 곳 유효타 · 끝 · 글 · 게이지 · 받아넘김 글 · 조합 열쇠", "fn": t513_sequence_math},
		{"id": "T514", "name": "차례 데이터: 단계 규칙(부위 서로 다름 · 마지막은 유효타 · 모자 · 감점) · 시험 둘의 첫 부위 · 사연 둘째 문단의 먼저 · 그다음 · 칼끝도 · 시험이 의뢰 트리에 새지 않음", "fn": t514_sequence_data},
		{"id": "T515", "name": "결투 화면의 차례: 게이지 첫 글 · 게이지 글의 글자와 폭 · 받아넘김 글의 글자 · 조건 칸의 줄 수", "fn": t515_duel_screen},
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


func t513_sequence_math() -> String:
	var errs: Array[String] = []
	var a := _cond([[PART.SWORD_ARM, false], [PART.HEAD, true]])
	var b := _cond([[PART.LEGS, true], [PART.TORSO, true]])
	var c := _cond([[PART.TORSO, false], [PART.LEGS, false], [PART.HEAD, true]])
	# ① 대본 여섯(계획 T490 새 줄의 손셈) — 점수와 check_end가 처음 서는 자리
	_script(errs, "①해냄A", a, [[G, PART.TORSO], [G, PART.SWORD_ARM], [H, PART.HEAD]], 100, 2)
	_script(errs, "①거꾸로A", a, [[G, PART.HEAD], [G, PART.SWORD_ARM], [H, PART.HEAD]], 75, 2)
	_script(errs, "①빠짐A", a, [[G, PART.TORSO], [H, PART.HEAD]], 50, 1)
	_script(errs, "①해냄B", b, [[G, PART.LEGS], [H, PART.LEGS], [H, PART.TORSO]], 100, 2)
	_script(errs, "①거꾸로B", b, [[G, PART.TORSO], [H, PART.LEGS], [H, PART.TORSO]], 75, 2)
	_script(errs, "①빠짐B", b, [[G, PART.LEGS], [H, PART.TORSO]], 50, 1)
	# ② 다른 곳 유효타
	_script(errs, "②", a, [[G, PART.SWORD_ARM], [H, PART.TORSO], [H, PART.HEAD]], 70, 2)
	# ③ 같은 단계 두 번
	_script(errs, "③스침", a, [[G, PART.SWORD_ARM], [G, PART.SWORD_ARM], [H, PART.HEAD]], 100, 2)
	_script(errs, "③유효타", a, [[G, PART.SWORD_ARM], [H, PART.SWORD_ARM], [H, PART.HEAD]], 70, 2)
	# ④ 유효타 단계의 스침은 못 채움
	_script(errs, "④", b, [[G, PART.LEGS], [H, PART.TORSO]], 50, 1)
	var rec4 := _rec([[G, PART.LEGS], [H, PART.TORSO]], DT.EndReason.CONDITION)
	_expect(errs, b.check_end(rec4) == "몸통에 유효타 — 차례를 건너뜀", "[④] 끝 글: %s" % b.check_end(rec4))
	# ⑤ 안 끝남
	var rec5 := _rec([[G, PART.SWORD_ARM]], DT.EndReason.TIME_UP)
	_expect(errs, a.evaluate(rec5) == 0 and a.check_end(rec5) == "", "[⑤] 팔 스침만: %d / %s" % [a.evaluate(rec5), a.check_end(rec5)])
	_expect(errs, a.check_end(_rec([[G, PART.HEAD]], DT.EndReason.NONE)) == "", "[⑤] 머리 스침은 끝내지 않는다")
	# ⑥ 끝난 뒤는 안 센다
	_script(errs, "⑥", a, [[G, PART.SWORD_ARM], [H, PART.HEAD], [H, PART.TORSO]], 100, 1)
	# ⑦ 바닥
	var floor_events: Array = []
	for i in 5:
		floor_events.append([G, PART.HEAD])
	floor_events.append_array([[G, PART.SWORD_ARM], [H, PART.HEAD]])
	_script(errs, "⑦", a, floor_events, 0, 6)
	# ⑧ 세 단계
	_script(errs, "⑧어김", c, [[G, PART.LEGS], [G, PART.TORSO], [G, PART.LEGS], [H, PART.HEAD]], 75, 3)
	_script(errs, "⑧하나 건너뜀", c, [[G, PART.TORSO], [H, PART.HEAD]], 50, 1)
	_script(errs, "⑧둘 건너뜀", c, [[H, PART.HEAD]], 0, 0)
	_script(errs, "⑧머리 어김", c, [[G, PART.HEAD], [G, PART.TORSO], [G, PART.LEGS], [H, PART.HEAD]], 75, 3)
	# ⑨ 조합 열쇠
	var keyed := _commission(a)
	var other := _commission(_cond([[PART.HEAD, false], [PART.SWORD_ARM, true]]))
	var ck := ChainTests.new()
	var sk := SequelTests.new()
	var hk := ChapterTests.new()
	var key_pairs := [
		[ck._combo_key(keyed), ck._combo_key(other)],
		[sk._combo_key(keyed), sk._combo_key(other)],
		[hk._combo_key(keyed), hk._combo_key(other)],
	]
	for i in key_pairs.size():
		var pair: Array = key_pairs[i]
		_expect(errs, str(pair[0]) != str(pair[1]), "[⑨ %d] 앞 부위가 다른 두 판의 열쇠가 같다: %s" % [i, str(pair[0])])
	_expect(errs, str(key_pairs[0][0]).contains("sequence_condition.gd:%d" % PART.SWORD_ARM), "[⑨] chain 열쇠: %s" % str(key_pairs[0][0]))
	_expect(errs, str(key_pairs[1][0]).contains("sequence_condition.gd:%d" % PART.SWORD_ARM), "[⑨] sequel 열쇠: %s" % str(key_pairs[1][0]))
	_expect(errs, str(key_pairs[2][0]).contains("sequence_condition.gd") and str(key_pairs[2][0]).contains("|%d|" % PART.SWORD_ARM), "[⑨] chapter 열쇠: %s" % str(key_pairs[2][0]))
	# ⑩ 키 빠진 이벤트 · 다른 종류 · 막힘 · 헛침
	var odd := DuelRecord.new()
	odd.add({"type": DuelRecord.ATTACK, "t": 1.0})
	odd.add({"type": DuelRecord.STRIKE, "t": 2.0, "result": DT.StrikeResult.HIT, "part": PART.HEAD})
	odd.add({"type": DuelRecord.ATTACK, "t": 3.0, "result": AR.BLOCKED, "part": PART.HEAD})
	odd.add({"type": DuelRecord.ATTACK, "t": 4.0, "result": AR.WHIFF, "part": PART.HEAD})
	var w10: Dictionary = a.walk(odd)
	_expect(errs, int(w10["next"]) == 0 and int(w10["breaches"]) == 0 and int(w10["skipped"]) == 0 and int(w10["strays"]) == 0 and not w10["finished"], "[⑩] 걸으면 안 되는 이벤트가 셈에 들었다: %s" % str(w10))
	# ⑪ 기본값
	var rec0 := _rec([], DT.EndReason.TIME_UP)
	_expect(errs, a.penalty(rec0) == 0 and a.breach_note({}) == "" and a.warning_now(DT.Direction.CENTER, DT.Distance.ENGAGE) == "", "[⑪] 덧조건 함수 기본값")
	_expect(errs, not a.forbids_retreat() and not a.spares_injury_duel(), "[⑪] forbids_retreat · spares_injury_duel 기본값")
	_expect(errs, a.stagger_hint(rec0) == "" and a.opening_hint(rec0, 0.3) == "" and a.end_moment(rec0) == &"", "[⑪] 귀띔 · end_moment 기본값")
	# ⑫ 글
	var want_describe := "차례 — 칼 든 팔 스침, 그다음 머리 유효타. 뒤 부위는 먼저 스쳐도 감점, 건너뛰어도 감점."
	_expect(errs, a.describe() == want_describe, "[⑫] describe: %s" % a.describe())
	var clean := _rec([[G, PART.SWORD_ARM], [H, PART.HEAD]], DT.EndReason.CONDITION)
	_expect(errs, a.explain(clean) == ["머리에 유효타 — 100점에서 시작", "차례를 지켰다 — 감점 없음"], "[⑫] explain 깨끗: %s" % str(a.explain(clean)))
	var stray := _rec([[G, PART.SWORD_ARM], [H, PART.TORSO], [H, PART.HEAD]], DT.EndReason.CONDITION)
	_expect(errs, a.explain(stray) == ["머리에 유효타 — 100점에서 시작", "다른 곳 유효타 1회 — -30"], "[⑫] explain 다른 곳: %s" % str(a.explain(stray)))
	var breached := _rec([[G, PART.HEAD], [G, PART.HEAD], [G, PART.SWORD_ARM], [H, PART.HEAD]], DT.EndReason.CONDITION)
	_expect(errs, a.explain(breached) == ["머리에 유효타 — 100점에서 시작", "차례 어김 2번 — -25 x 2"], "[⑫] explain 어김: %s" % str(a.explain(breached)))
	_expect(errs, b.explain(rec4) == ["몸통에 유효타 — 100점에서 시작", "건너뛴 단계 1 — -50"], "[⑫] explain 건너뜀: %s" % str(b.explain(rec4)))
	_expect(errs, a.explain(rec5) == ["머리에 유효타를 넣지 못했다 — 0점"], "[⑫] explain 못 끝냄: %s" % str(a.explain(rec5)))
	_meter(errs, a, rec0, 0, "0/2 다음 칼 든 팔 스침")
	_meter(errs, a, _rec([[G, PART.SWORD_ARM]], DT.EndReason.NONE), 50, "1/2 다음 머리 유효타")
	_meter(errs, a, clean, 100, "2/2")
	_meter(errs, a, _rec([[G, PART.TORSO], [H, PART.HEAD]], DT.EndReason.CONDITION), 0, "0/2")
	_note(errs, a, [[G, PART.SWORD_ARM]], "차례 1/2 — 다음 머리")
	_note(errs, a, [[G, PART.HEAD]], "차례 어김 — -25")
	_note(errs, a, [[G, PART.TORSO]], "")
	_note(errs, a, [[G, PART.SWORD_ARM], [H, PART.TORSO]], "")
	_note(errs, a, [[G, PART.SWORD_ARM], [H, PART.HEAD]], "")
	_note(errs, a, [[G, PART.SWORD_ARM], [AR.WHIFF, PART.SWORD_ARM]], "")
	return "OK" if errs.is_empty() else " / ".join(errs)


func t514_sequence_data() -> String:
	var errs: Array[String] = []
	var seq_count := 0
	var trial_firsts: Array[int] = []
	var trial_seqs := 0
	var all_trials: Array[Commission] = CommissionLibrary.load_tree(TRIAL_DIR)
	var all_real: Array[Commission] = CommissionLibrary.load_tree(COMMISSION_DIR)
	for dir_index in 2:
		var list_now: Array[Commission] = all_trials if dir_index == 0 else all_real
		for c in list_now:
			var name := c.resource_path.get_file()
			for condition in c.conditions:
				if not condition is SequenceCondition:
					continue
				var seq := condition as SequenceCondition
				seq_count += 1
				_expect(errs, seq.steps.size() >= 2, "[① %s] 단계가 둘 미만이다 (%d)" % [name, seq.steps.size()])
				var seen := {}
				for step in seq.steps:
					_expect(errs, not seen.has(int(step.part)), "[① %s] 단계의 부위가 겹친다 (%d)" % [name, int(step.part)])
					seen[int(step.part)] = true
					if step.part == DT.Part.HAT:
						_expect(errs, c.opponent_wears_hat, "[① %s] 모자 단계인데 opponent_wears_hat이 거짓이다" % name)
				if not seq.steps.is_empty():
					_expect(errs, seq.steps[seq.steps.size() - 1].need_hit, "[① %s] 마지막 단계가 유효타 단계가 아니다" % name)
				_expect(errs, seq.order_penalty > 0 and seq.skip_penalty > 0 and seq.hit_penalty > 0, "[① %s] 감점 칸이 0 이하다" % name)
				# ③ 사연 둘째 문단: 먼저 · 그다음 · 스침까지 금하는 낱말
				var paragraphs := c.dialogue.split("\n")
				# 갈래 있는 장의 열쇠 사연은 한 문단이다(story_text.gd 360행 · 계획 118 3076) — draft_nino만 그 문단에서 본다
				var second: String = paragraphs[1] if paragraphs.size() >= 2 else (paragraphs[0] if name == "draft_nino.tres" else "")
				_expect(errs, second.contains("먼저"), "[③ %s] 둘째 문단에 '먼저'가 없다" % name)
				_expect(errs, second.contains("그다음"), "[③ %s] 둘째 문단에 '그다음'이 없다" % name)
				var banned := false
				for word: String in SEQ_GRAZE_BAN_WORDS:
					if second.contains(word):
						banned = true
				_expect(errs, banned, "[③ %s] 둘째 문단에 금지 낱말(%s)이 없다" % [name, " / ".join(PackedStringArray(SEQ_GRAZE_BAN_WORDS))])
				if dir_index == 0 and not seq.steps.is_empty():
					trial_seqs += 1
					trial_firsts.append(int(seq.steps[0].part))
	print("INFO T514 차례 판 %d (시험 %d)" % [seq_count, trial_seqs])
	# ② 시험의 차례 판은 둘 이상이고 첫 단계 부위가 서로 다르다
	_expect(errs, trial_seqs >= 2, "[②] 시험의 차례 판이 둘 미만이다 (%d)" % trial_seqs)
	var firsts := {}
	for p in trial_firsts:
		firsts[p] = true
	_expect(errs, firsts.size() == trial_firsts.size(), "[②] 시험의 첫 단계 부위가 겹친다: %s" % str(trial_firsts))
	# ④ 시험 의뢰가 의뢰 트리에 새지 않는다
	_expect(errs, all_real.size() == 251, "[④] 의뢰 트리의 수 %d, 기대 251" % all_real.size())
	return "OK" if errs.is_empty() else " / ".join(errs)


func t515_duel_screen() -> String:
	var errs: Array[String] = []
	var arm := load(ARM_TRIAL).duplicate(true) as Commission
	var leg := load(LEG_TRIAL).duplicate(true) as Commission
	# ① 게이지와 첫 글
	var duel := _spawn(arm)
	var core := duel.get("core") as DuelCore
	var seq_count := 0
	for condition in core.conditions:
		if condition is SequenceCondition:
			seq_count += 1
	_expect(errs, core.conditions.size() == 1 and seq_count == 1, "[①] 코어의 조건이 SequenceCondition 하나가 아니다 (%d)" % core.conditions.size())
	duel.call("advance", 1.0 / 60.0)
	var hud := duel.get_node("HUD")
	var meter: Control = hud.get("_meter")
	_expect(errs, meter.visible, "[①] 게이지가 보이지 않는다")
	_expect(errs, meter.call("shown_text") == "0/2 다음 칼 든 팔 스침", "[①] 게이지 글: %s" % str(meter.call("shown_text")))
	# ② 게이지 글: 글자 · 폭
	var font: Font = meter.get_theme_default_font()
	var texts: Array[String] = []
	for n in [2, 3]:
		for idx in n:
			for p in 6:
				for kind in 2:
					var cond := _cond_with(n, idx, p, kind == 1)
					var events: Array = []
					for i in idx:
						events.append([H, int(cond.steps[i].part)])
					texts.append(str(cond.live_meter(_rec(events, DT.EndReason.NONE)).get("text", "")))
	for text in texts:
		_expect(errs, _chars_ok(font, text), "[②] 게이지 글에 글꼴에 없는 글자: %s" % text)
		var width := font.get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, METER_FONT_SIZE).x
		_expect(errs, width <= METER_WIDTH, "[②] 게이지 글이 %dpx(한도 %d): %s" % [int(width), int(METER_WIDTH), text])
	# ③ 받아넘김 글
	for text: String in ["차례 3/3 — 다음 칼 든 팔", "차례 어김 — -25"]:
		_expect(errs, _chars_ok(font, text), "[③] 받아넘김 글에 글꼴에 없는 글자: %s" % text)
	_free_live_nodes()
	# ④ 조건 칸의 줄 수(두 시험 모두)
	for c: Commission in [arm, leg]:
		var d := _spawn(c)
		d.call("advance", 1.0 / 60.0)
		var label: Label = d.get_node("HUD").get("_condition_label")
		var lines := label.get_line_count()
		if lines > 0:
			_expect(errs, lines <= label.get_visible_line_count(), "[④ %s] 조건 칸 %d줄, 보이는 줄 %d" % [c.resource_path.get_file(), lines, label.get_visible_line_count()])
		else:
			# 헤드리스에서 줄 배치가 아직 없으면 폭으로 센다.
			var lf: Font = label.get_theme_default_font()
			var fs := label.get_theme_font_size("font_size")
			var h := lf.get_multiline_string_size(label.text, HORIZONTAL_ALIGNMENT_LEFT, label.size.x, fs, -1, TextServer.BREAK_WORD_BOUND | TextServer.BREAK_MANDATORY).y
			_expect(errs, h <= label.size.y, "[④ %s] 조건 글 높이 %d, 칸 %d" % [c.resource_path.get_file(), int(h), int(label.size.y)])
		_free_live_nodes()
	return "OK" if errs.is_empty() else " / ".join(errs)


func _spawn(commission: Commission) -> Node:
	var duel: Node = (load(DUEL_PATH) as PackedScene).instantiate()
	duel.set("commission", commission)
	duel.set("mouse_aim_enabled", false)
	duel.set("rng_seed", 1)
	_tree.root.add_child(duel)
	_live.append(duel)
	return duel


func _free_live_nodes() -> void:
	cleanup()


func _chars_ok(font: Font, text: String) -> bool:
	for i in text.length():
		if not font.has_char(text.unicode_at(i)):
			return false
	return true


## n단계 조건에서 idx번째 단계가 (부위 p, 유효타 단계 hit)이고 나머지는 p를 뺀 부위로 채운다. 마지막은 늘 유효타 단계.
func _cond_with(n: int, idx: int, p: int, hit: bool) -> SequenceCondition:
	var others: Array[int] = []
	for q in 6:
		if q != p:
			others.append(q)
	var parts: Array = []
	var next_other := 0
	for i in n:
		if i == idx:
			parts.append([p, hit or i == n - 1])
		else:
			parts.append([others[next_other], i == n - 1])
			next_other += 1
	return _cond(parts)


## 대본 하나: 마지막까지의 점수와, check_end가 처음 서는 이벤트의 자리(end_index, 서지 않으면 -1).
func _script(errs: Array[String], label: String, cond: SequenceCondition, events: Array, want_score: int, end_index: int) -> void:
	var rec := _rec(events, DT.EndReason.CONDITION)
	_expect(errs, cond.evaluate(rec) == want_score, "[%s] 점수 %d, 기대 %d" % [label, cond.evaluate(rec), want_score])
	var first := -1
	for i in events.size():
		if cond.check_end(_rec(events.slice(0, i + 1), DT.EndReason.NONE)) != "":
			first = i
			break
	_expect(errs, first == end_index, "[%s] check_end가 처음 서는 자리 %d, 기대 %d" % [label, first, end_index])


func _meter(errs: Array[String], cond: SequenceCondition, rec: DuelRecord, value: int, text: String) -> void:
	var m := cond.live_meter(rec)
	_expect(errs, int(m.get("value", -1)) == value and str(m.get("text", "")) == text, "[⑫ live_meter] %s" % str(m))


func _note(errs: Array[String], cond: SequenceCondition, events: Array, want: String) -> void:
	var got := cond.attack_note(_rec(events, DT.EndReason.NONE))
	_expect(errs, got == want, "[⑫ attack_note] '%s', 기대 '%s'" % [got, want])


## parts는 [부위, 유효타 단계인가] 쌍의 배열.
func _cond(parts: Array) -> SequenceCondition:
	var cond := SequenceCondition.new()
	for pair: Array in parts:
		var step := SequenceStep.new()
		step.part = pair[0] as DT.Part
		step.need_hit = bool(pair[1])
		cond.steps.append(step)
	return cond


func _commission(cond: SequenceCondition) -> Commission:
	var commission := Commission.new()
	commission.conditions.append(cond)
	return commission


## events는 [결과, 부위] 쌍의 배열(ATTACK만).
func _rec(events: Array, reason: int) -> DuelRecord:
	var rec := DuelRecord.new()
	var t := 1.0
	for pair: Array in events:
		rec.add({"type": DuelRecord.ATTACK, "t": t, "result": pair[0], "part": pair[1], "direction": DT.Direction.CENTER, "height": DT.Height.MID,
			"distance": DT.Distance.ENGAGE, "pressed_distance": DT.Distance.ENGAGE, "lunge": false})
		t += 1.0
	rec.elapsed = t
	if reason != DT.EndReason.NONE:
		rec.ended = true
		rec.end_reason = reason
	return rec
