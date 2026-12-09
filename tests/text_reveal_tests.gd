extends RefCounted
## T6070~T6074: 글 흐름의 시간표 · 걷기 · 끝까지 보이기 · 기억 · 설정 칸(계획 A06 C1, 결정 6070~6074).
## 흐름 노드에 set_process(false)를 걸고 _process(1/60)를 손으로만 부른다(엔진의 프레임이 끼어들지 않게).
## 설정은 새 Settings 인스턴스로 시험하고, 자동 로드의 값은 건드리지 않는다.

const TextFlowScript := preload("res://scripts/ui/text_flow.gd")
const Session := preload("res://scripts/game_session.gd")
const DT := preload("res://scripts/duel/duel_types.gd")
const Fixture := preload("res://tests/story_fixture.gd")
const Old14 := preload("res://tests/old14.gd")
const SettingsScript := preload("res://scripts/settings.gd")
const Store := preload("res://scripts/save_store.gd")
const TEST_PATH := "user://bravi_test_text_flow_settings.json"
const FLOW_PATH := "res://scripts/ui/text_flow.gd"
const DELTA := 1.0 / 60.0
const AUDIO_BUSES: Array[String] = ["Master", "Music", "Ambience", "Sfx", "Voice"]

var _tree: SceneTree
var _made: Array[Node] = []
var _bus_states := {}
var _bus_saved := false
var _chars: Array = []
var _started: Array = []
var _finished: Array = []
var _once: Array = []
var _pressed := 0


func list(tree: SceneTree) -> Array:
	_tree = tree
	return [
		{"id": "T6070", "name": "글 흐름 시간표 plan: 소리 나는 글자 · 쉼 · 억양 · resumed · 속도 비례", "fn": t6070_plan},
		{"id": "T6071", "name": "글 흐름 걷기: 글자 세기 · 줄 수 · 사건 · MAX_STEP · start_index", "fn": t6071_walk},
		{"id": "T6072", "name": "끝까지 보이기: 누름 · 붙들기 · 차례 · 기다리지 않는 다섯 · 입력을 먹지 않음", "fn": t6072_input},
		{"id": "T6073", "name": "다시 보는 글의 기억 · 즉시 · 그룹", "fn": t6073_memory},
		{"id": "T6074", "name": "설정 칸 text.speed: 읽고 쓰기 · 옛 파일 · detach", "fn": t6074_settings},
		{"id": "T6075", "name": "붙이는 곳: 소스 검사 · 카운터 · 흥정 · 짝 손님 편 바꿈 · 첫머리 판 · 정산 · 폐점", "fn": t6075_screens},
		{"id": "T6076", "name": "데이터의 사연 흐름 시간 ≤ 10초(40자/초)", "fn": t6076_data_time},
		{"id": "T6077", "name": "설정 화면 글 흐름 줄: 버튼 넷 · 한 그룹 · 눌림 · 저장 · 다른 갈래 신호", "fn": t6077_screen},
	]


func cleanup() -> void:
	_free_made()
	Store.erase(TEST_PATH)
	_restore_bus()
	TextFlowScript.forget()
	_tree = null


# ================================================================ 도우미

func _expect(errs: Array[String], cond: bool, msg: String) -> void:
	if not cond:
		errs.append(msg)


func _result(errs: Array[String]) -> String:
	return "OK" if errs.is_empty() else " / ".join(errs)


func _near(a: float, b: float) -> bool:
	return absf(a - b) < 0.000001


func _free_made() -> void:
	for node in _made:
		if is_instance_valid(node):
			node.free()
	_made.clear()


func _save_buses() -> void:
	_bus_states.clear()
	for bus_name in AUDIO_BUSES:
		var bus := AudioServer.get_bus_index(bus_name)
		if bus >= 0:
			_bus_states[bus_name] = [AudioServer.get_bus_volume_db(bus), AudioServer.is_bus_mute(bus)]
	_bus_saved = true


func _restore_bus() -> void:
	if not _bus_saved:
		return
	for bus_name in _bus_states:
		var bus := AudioServer.get_bus_index(bus_name)
		if bus >= 0:
			AudioServer.set_bus_volume_db(bus, float(_bus_states[bus_name][0]))
			AudioServer.set_bus_mute(bus, bool(_bus_states[bus_name][1]))


## 폭 160의 자동 줄바꿈 Label을 root 아래 덮개에 붙인다.
func _label(text: String) -> Label:
	var host := Control.new()
	_tree.root.add_child(host)
	_made.append(host)
	var label := Label.new()
	label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	label.custom_minimum_size = Vector2(160, 0)
	label.size = Vector2(160, 0)
	label.text = text
	host.add_child(label)
	return label


func _flow(label: Label, speaker: StringName, scope := "s", start_index := 0, after: Variant = null, held := false, flow_cps := 40.0) -> TextFlow:
	var flow: TextFlow = TextFlowScript.attach(label, speaker, scope, start_index, after, held, flow_cps)
	flow.set_process(false)
	return flow


func _reset_log() -> void:
	_chars.clear()
	_started.clear()
	_finished.clear()
	_once.clear()
	_pressed = 0


func _listen(flow: TextFlow) -> void:
	flow.char_shown.connect(_on_char)
	flow.flow_started.connect(_on_started)
	flow.flow_finished.connect(_on_finished)
	flow.shown_at_once.connect(_on_once)


func _on_char(speaker: StringName, index: int, ch: String, voiced: bool, resumed: bool, cadence: StringName) -> void:
	_chars.append([speaker, index, ch, voiced, resumed, cadence])


func _on_started(speaker: StringName, text: String) -> void:
	_started.append([speaker, text])


func _on_finished(speaker: StringName, skipped: bool) -> void:
	_finished.append([speaker, skipped])


func _on_once(speaker: StringName, text: String) -> void:
	_once.append([speaker, text])


func _on_button() -> void:
	_pressed += 1


func _signal_total() -> int:
	return _chars.size() + _started.size() + _finished.size() + _once.size()


## 흐름이 끝날 때까지 프레임을 걷는다. 끝난 시각(초)을 돌려주고, 끝나지 않으면 -1.
func _walk(flow: TextFlow, max_frames := 2000) -> float:
	for frame in max_frames:
		flow._process(DELTA)
		if not flow.is_flowing():
			return float(frame + 1) * DELTA
	return -1.0


func _press(button_index := MOUSE_BUTTON_LEFT, pressed := true) -> InputEventMouseButton:
	var ev := InputEventMouseButton.new()
	ev.button_index = button_index
	ev.pressed = pressed
	ev.position = Vector2(20, 20)
	ev.global_position = ev.position
	return ev


func _action(name: StringName) -> InputEventAction:
	var ev := InputEventAction.new()
	ev.action = name
	ev.pressed = true
	return ev


## 도착 400 ms 보호를 지난 것으로 만든다.
func _aged(flow: TextFlow) -> void:
	flow._started_msec = Time.get_ticks_msec() - 1000


# ================================================================ T6070

func t6070_plan() -> String:
	var errs: Array[String] = []
	TextFlowScript.forget()
	for ch in ["가", "힣", "ㅋ", "ㅎ", "A", "z", "7"]:
		_expect(errs, TextFlowScript.is_voiced(ch), "소리 나야 함: %s" % ch)
	for ch in [" ", ".", ",", "?", "!", "…", "~", "—", "·", "\"", "(", "\n"]:
		_expect(errs, not TextFlowScript.is_voiced(ch), "소리 나면 안 됨: %s" % ch.c_escape())
	var step := 1.0 / 40.0
	var cases := [
		["가, 나", 1, 0.08], ["가. 나", 1, 0.2], ["가… 나", 1, 0.3], ["가... 나", 3, 0.3],
		["가?!\" 나", 3, 0.2], ["가\n\n나", 2, 0.35], ["가\n나", 1, 0.2], ["가 나", 1, 0.0], ["가.", 1, 0.0],
	]
	for c in cases:
		var p: Dictionary = TextFlowScript.plan(String(c[0]), 40.0)
		var delays: Array = p["delays"]
		_expect(errs, _near(float(delays[int(c[1])]), step + float(c[2])), "쉼 %s: %f" % [String(c[0]).c_escape(), float(delays[int(c[1])])])
	var burst: Dictionary = TextFlowScript.plan("가?!\" 나", 40.0)
	_expect(errs, _near(float((burst["delays"] as Array)[1]), step) and _near(float((burst["delays"] as Array)[2]), step), "덩이 안 다른 글자 뒤는 쉼 없음")
	var tones := [["그래요?", &"rise"], ["그래요!", &"lift"], ["그래요.", &"fall"], ["그래요…", &"fall"], ["그래요", &""], ["그래요,", &""]]
	for t in tones:
		var cad: Array = TextFlowScript.plan(String(t[0]), 40.0)["cadence"]
		_expect(errs, cad[2] == t[1], "억양 %s: %s" % [String(t[0]), String(cad[2])])
		_expect(errs, cad[0] == &"" and cad[1] == &"", "억양은 마지막 소리 글자에만: %s" % String(t[0]))
	var res: Array = TextFlowScript.plan("가, 나 다", 40.0)["resumed"]
	var want := [true, false, false, true, false, false]
	_expect(errs, res == want, "resumed: %s" % str(res))
	var long_text := "여보세요, 칼잡이 양반.\n\n부탁이 있소… 정말로?"
	var slow_total := float(TextFlowScript.plan(long_text, 40.0)["total"])
	var fast_total := float(TextFlowScript.plan(long_text, 80.0)["total"])
	_expect(errs, _near(fast_total * 2.0, slow_total), "80자/초의 total이 40자/초의 반이 아님: %f %f" % [fast_total, slow_total])
	var part: Dictionary = TextFlowScript.plan("가나다라마", 40.0, 3)
	_expect(errs, (part["delays"] as Array).size() == 2, "start_index 앞 글자는 delays에 들지 않음")
	var none: Dictionary = TextFlowScript.plan("가나", 0.0)
	_expect(errs, (none["delays"] as Array).is_empty() and float(none["total"]) == 0.0, "자수 0은 빈 시간표")
	return _result(errs)


# ================================================================ T6071

func t6071_walk() -> String:
	var errs: Array[String] = []
	var text := "여보세요, 칼잡이 양반.\n\n부탁이 있소."
	var spk := &"노인"
	TextFlowScript.forget()
	_reset_log()
	var label := _label(text)
	var behavior_before := label.visible_characters_behavior
	_expect(errs, label.get_total_character_count() == text.length(), "글자 세기가 text.length()와 다름: %d / %d" % [label.get_total_character_count(), text.length()])
	var size_full := label.get_minimum_size()
	var lines_full := label.get_line_count()
	var flow := _flow(label, spk)
	_listen(flow)
	var p: Dictionary = TextFlowScript.plan(text, 40.0)
	_expect(errs, label.visible_characters == 0, "붙인 직후 visible_characters가 0이 아님")
	_expect(errs, label.get_minimum_size() == size_full and label.get_line_count() == lines_full, "붙인 직후 크기 · 줄 수가 다 보인 글과 다름")
	var prev := 0
	var done_at := -1.0
	for frame in 1000:
		flow._process(DELTA)
		var shown := label.visible_characters
		if shown == -1:
			done_at = float(frame + 1) * DELTA
			break
		if shown < prev:
			errs.append("visible_characters가 줄었음")
			break
		prev = shown
		if label.get_minimum_size() != size_full or label.get_line_count() != lines_full:
			errs.append("흐르는 중 크기 · 줄 수가 달라짐(프레임 %d)" % frame)
			break
	_expect(errs, done_at >= 0.0 and absf(done_at - float(p["total"])) <= DELTA * 1.5, "끝난 시각 %f / total %f" % [done_at, float(p["total"])])
	_expect(errs, label.visible_characters_behavior == behavior_before, "끝난 뒤 behavior가 바탕 값이 아님")
	_expect(errs, _chars.size() == text.length(), "char_shown 수 %d" % _chars.size())
	var voiced_count := 0
	for i in text.length():
		if TextFlowScript.is_voiced(text[i]):
			voiced_count += 1
	var seen_voiced := 0
	for rec in _chars:
		if bool(rec[3]):
			seen_voiced += 1
	_expect(errs, seen_voiced == voiced_count, "voiced 수 %d / %d" % [seen_voiced, voiced_count])
	if not _chars.is_empty():
		var first: Array = _chars[0]
		_expect(errs, first[0] == spk and int(first[1]) == 0 and String(first[2]) == "여" and bool(first[3]) and bool(first[4]), "첫 char_shown 인자: %s" % str(first))
	_expect(errs, _started.size() == 1 and _finished.size() == 1, "flow_started · flow_finished는 한 번씩")
	if _finished.size() == 1:
		_expect(errs, _finished[0][0] == spk and _finished[0][1] == false, "저절로 끝남은 skipped 거짓")
	# MAX_STEP
	TextFlowScript.forget()
	_reset_log()
	var big_label := _label(text)
	var big := _flow(big_label, spk)
	_listen(big)
	big._process(1.0)
	var delays: Array = p["delays"]
	var expect_count := 0
	var at := 0.0
	for d in delays:
		if at > TextFlowScript.MAX_STEP:
			break
		expect_count += 1
		at += float(d)
	_expect(errs, _chars.size() == expect_count and _chars.size() < text.length(), "delta 1.0에서 보인 글자 %d (기대 %d)" % [_chars.size(), expect_count])
	# start_index
	TextFlowScript.forget()
	_reset_log()
	var tail_label := _label(text)
	var tail := _flow(tail_label, spk, "s", 5)
	_listen(tail)
	_expect(errs, tail_label.visible_characters == 5, "start_index 5의 처음 visible_characters")
	_walk(tail)
	_expect(errs, _chars.size() == text.length() - 5 and int(_chars[0][1]) == 5, "start_index부터만 char_shown")
	return _result(errs)


# ================================================================ T6072

func t6072_input() -> String:
	var errs: Array[String] = []
	var spk := &"노인"
	var text := "여보세요, 칼잡이 양반."
	# 끝내는 입력 셋
	var ends: Array = [_press(), _action(&"ui_accept"), _action(&"ui_cancel")]
	for ev in ends:
		TextFlowScript.forget()
		_reset_log()
		var label := _label(text)
		var flow := _flow(label, spk)
		_listen(flow)
		flow._process(DELTA)
		_aged(flow)
		flow._input(ev)
		_expect(errs, label.visible_characters == -1 and not flow.is_flowing(), "끝까지 보이기 실패: %s" % str(ev))
		_expect(errs, _finished.size() == 1 and _finished[0][1] == true, "클릭으로 끝남은 skipped 참")
	# 끝내지 않는 입력
	TextFlowScript.forget()
	var keep_label := _label(text)
	var keep := _flow(keep_label, spk)
	keep._process(DELTA)
	_aged(keep)
	var echo := InputEventKey.new()
	echo.keycode = KEY_ENTER
	echo.pressed = true
	echo.echo = true
	var keeps: Array = [_press(MOUSE_BUTTON_LEFT, false), echo, _press(MOUSE_BUTTON_RIGHT), _press(MOUSE_BUTTON_WHEEL_UP)]
	for ev in keeps:
		keep._input(ev)
	_expect(errs, keep.is_flowing() and keep_label.visible_characters != -1, "끝내면 안 되는 입력에 끝남")
	keep._started_msec = Time.get_ticks_msec()
	keep._input(_press())
	_expect(errs, keep.is_flowing(), "도착 400 ms 안의 누름에 끝남")
	# 붙들기
	TextFlowScript.forget()
	_reset_log()
	var held_label := _label(text)
	var held := _flow(held_label, spk, "s", 0, null, true)
	_listen(held)
	held._started_msec = Time.get_ticks_msec() - 1000
	held._input(_press())
	held._process(DELTA)
	_expect(errs, not held.is_flowing() and held_label.visible_characters == 0 and _signal_total() == 0, "붙든 흐름이 입력 · 프레임에 움직임")
	held.resume()
	_aged(held)
	held._process(DELTA)
	_expect(errs, held.is_flowing() and held_label.visible_characters >= 1 and _started.size() == 1, "resume 뒤에 흐르지 않음")
	# 입력을 먹지 않음 (가)
	var source := FileAccess.get_file_as_string(FLOW_PATH)
	_expect(errs, not source.contains("set_input_as_handled") and not source.contains("accept_event"), "text_flow.gd가 입력을 먹음")
	# (나) 같은 입력이 버튼에 닿는가. 헤드리스에서 GUI 누름이 닿지 않으면 건너뛴다.
	TextFlowScript.forget()
	_reset_log()
	var bl := _label(text)
	var host := bl.get_parent() as Control
	var button := Button.new()
	button.action_mode = BaseButton.ACTION_MODE_BUTTON_PRESS
	button.position = Vector2(10, 10)
	button.size = Vector2(100, 40)
	button.pressed.connect(_on_button)
	host.add_child(button)
	var bf := _flow(bl, spk)
	_listen(bf)
	bf._process(DELTA)
	_aged(bf)
	_tree.root.push_input(_press())
	if _pressed > 0:
		_expect(errs, not bf.is_flowing(), "버튼은 눌렸는데 흐름이 끝나지 않음")
	# 차례
	TextFlowScript.forget()
	_reset_log()
	var la := _label("가나다라마바사아")
	var lb := _label("자차카타파하")
	var fa := _flow(la, &"a")
	var fb := _flow(lb, &"b", "s", 0, fa)
	_listen(fb)
	var early := false
	var b_started_after := false
	for frame in 600:
		fb._process(DELTA)
		fa._process(DELTA)
		if fa.is_flowing() and lb.visible_characters != 0:
			early = true
		if not fa.is_flowing():
			fb._process(DELTA)
			b_started_after = lb.visible_characters >= 1
			break
	_expect(errs, not early and b_started_after, "둘째 흐름이 첫째를 기다리지 않았거나 끝난 뒤에도 흐르지 않음")
	_expect(errs, fb.is_flowing() or lb.visible_characters == -1, "기다리는 흐름은 is_flowing 참")
	var lc := _label("가나다라마바사아")
	var ld := _label("자차카타파하")
	var fc := _flow(lc, &"c")
	var fd := _flow(ld, &"d", "s", 0, fc)
	fc._process(DELTA)
	fd._process(DELTA)
	_expect(errs, fd.is_flowing() and ld.visible_characters == 0, "기다리는 중 상태")
	_aged(fc)
	_aged(fd)
	var click := _press()
	fc._input(click)
	fd._input(click)
	_expect(errs, lc.visible_characters == -1 and ld.visible_characters == -1, "누름 하나에 둘 다 끝까지 보여야 함")
	# 기다리지 않음 다섯
	_check_no_wait(errs, "ⓐ 다시 보는 글")
	_check_no_wait(errs, "ⓑ 즉시")
	_check_no_wait(errs, "ⓒ 이미 끝남")
	_check_no_wait(errs, "ⓓ 트리에서 뗌")
	_check_no_wait(errs, "ⓔ 풀려남")
	# 흐르는 중 트리에서 뗌
	TextFlowScript.forget()
	_reset_log()
	var le := _label(text)
	var fe := _flow(le, spk)
	_listen(fe)
	fe._process(DELTA)
	le.remove_child(fe)
	_made.append(fe)
	_expect(errs, _finished.size() == 1 and _finished[0][1] == true and not fe.is_flowing(), "흐르는 중 떼면 flow_finished(skipped 참)")
	return _result(errs)


func _check_no_wait(errs: Array[String], kind: String) -> void:
	TextFlowScript.forget()
	_reset_log()
	var la := _label("가나다라마바사아")
	var lb := _label("자차카타파하")
	var prior: Variant
	if kind.begins_with("ⓐ"):
		var first := _flow(_label("가나다라마바사아"), &"a")
		first.finish(false)
		var again := _flow(la, &"a")
		_listen(again)
		again._process(DELTA)
		_expect(errs, _signal_total() == 0 and not again.is_flowing(), "%s: 다시 보는 글은 신호 0" % kind)
		prior = again
	elif kind.begins_with("ⓑ"):
		var instant := _flow(la, &"a", "s", 0, null, false, 0.0)
		_listen(instant)
		instant._process(DELTA)
		_expect(errs, _once.size() == 1 and _finished.is_empty() and _started.is_empty(), "%s: shown_at_once만" % kind)
		prior = instant
	else:
		var live := _flow(la, &"a")
		prior = live
		if kind.begins_with("ⓒ"):
			live.finish()
		elif kind.begins_with("ⓓ"):
			live._process(DELTA)
			la.remove_child(live)
			_made.append(live)
		else:
			live._process(DELTA)
			live.free()
	_reset_log()
	var follower := _flow(lb, &"b", "s", 0, prior)
	_listen(follower)
	follower._process(DELTA)
	_expect(errs, lb.visible_characters >= 1 and _started.size() == 1, "%s: 뒤 흐름이 바로 흐르지 않음" % kind)


# ================================================================ T6073

func t6073_memory() -> String:
	var errs: Array[String] = []
	var text := "여보세요 칼잡이"
	TextFlowScript.forget()
	_reset_log()
	var l1 := _label(text)
	var f1 := _flow(l1, &"a", "d1")
	_walk(f1)
	_expect(errs, TextFlowScript.seen_count() == 1, "끝까지 본 글이 기억되지 않음")
	var l2 := _label(text)
	var behavior := l2.visible_characters_behavior
	var f2 := _flow(l2, &"a", "d1")
	_listen(f2)
	for i in 5:
		f2._process(DELTA)
	_expect(errs, l2.visible_characters == -1 and l2.visible_characters_behavior == behavior and _signal_total() == 0 and not f2.is_flowing(), "다시 보는 글이 그대로 보이고 신호 0이어야 함")
	_expect(errs, f2.is_in_group(&"text_flow"), "다시 보는 글의 노드도 그룹에 듦")
	var l3 := _label(text)
	var f3 := _flow(l3, &"b", "d1")
	_expect(errs, f3.is_flowing() and l3.visible_characters == 0, "말하는 이가 다르면 흐름")
	_walk(f3)
	_expect(errs, TextFlowScript.seen_count() == 2, "같은 범위의 두 글")
	var l4 := _label(text)
	var f4 := _flow(l4, &"a", "d2")
	_expect(errs, f4.is_flowing() and l4.visible_characters == 0, "범위가 다르면 흐름")
	_walk(f4)
	_expect(errs, TextFlowScript.seen_count() == 1, "범위가 바뀌면 앞 범위를 비움: %d" % TextFlowScript.seen_count())
	# 떼어 낸 글은 기억하지 않고 클릭으로 끝낸 글은 기억함
	TextFlowScript.forget()
	var l5 := _label(text)
	var f5 := _flow(l5, &"a", "d1")
	f5._process(DELTA)
	l5.remove_child(f5)
	_made.append(f5)
	_expect(errs, TextFlowScript.seen_count() == 0, "떼어 낸 글을 기억함")
	var l6 := _label(text)
	var f6 := _flow(l6, &"a", "d1")
	_expect(errs, f6.is_flowing(), "떼어 낸 글은 다시 흘러야 함")
	f6._process(DELTA)
	_aged(f6)
	f6._input(_press())
	_expect(errs, TextFlowScript.seen_count() == 1, "클릭으로 끝낸 글은 기억함")
	var l7 := _label(text)
	var f7 := _flow(l7, &"a", "d1")
	_expect(errs, not f7.is_flowing(), "클릭으로 본 글은 다시 흐르지 않음")
	# 즉시 · 처음 보는 글
	TextFlowScript.forget()
	_reset_log()
	var l8 := _label(text)
	var behavior8 := l8.visible_characters_behavior
	var f8 := _flow(l8, &"a", "d1", 0, null, false, 0.0)
	_listen(f8)
	_expect(errs, l8.visible_characters == -1 and l8.visible_characters_behavior == behavior8 and not f8.is_flowing(), "즉시는 Label을 건드리지 않음")
	for i in 3:
		f8._process(DELTA)
	_expect(errs, _once.size() == 1 and _chars.is_empty() and TextFlowScript.seen_count() == 1, "즉시: shown_at_once 한 번 · char_shown 0 · 기억")
	_expect(errs, f8.is_in_group(&"text_flow"), "즉시의 노드도 그룹에 듦")
	_reset_log()
	var l9 := _label(text)
	var f9 := _flow(l9, &"a", "d1", 0, null, false, 0.0)
	_listen(f9)
	f9._process(DELTA)
	_expect(errs, _signal_total() == 0 and f9.is_in_group(&"text_flow"), "즉시 · 다시 보는 글은 신호 0")
	return _result(errs)


# ================================================================ T6074

func _make(path: String) -> Node:
	var settings: Node = SettingsScript.new()
	settings.path = path
	_tree.root.add_child(settings)
	_made.append(settings)
	return settings


func _write_file(text: String) -> void:
	var file := FileAccess.open(TEST_PATH, FileAccess.WRITE)
	if file != null:
		file.store_string(text)
		file.close()


func _read_json() -> Dictionary:
	var parsed: Variant = JSON.parse_string(FileAccess.get_file_as_string(TEST_PATH))
	return parsed as Dictionary if parsed is Dictionary else {}


func t6074_settings() -> String:
	var errs: Array[String] = []
	_save_buses()
	Store.erase(TEST_PATH)
	var m := _make(TEST_PATH)
	_expect(errs, m.text_speed == &"normal", "처음 값이 normal이 아님")
	var cps := {&"slow": 30.0, &"normal": 40.0, &"fast": 80.0, &"instant": 0.0}
	for key in cps:
		_expect(errs, _near(SettingsScript.chars_per_sec(key), float(cps[key])), "chars_per_sec %s" % String(key))
	for key in [&"slow", &"normal", &"fast", &"instant"]:
		m.set_text_speed(key)
		_expect(errs, m.save(), "저장 실패: %s" % String(key))
		var again := _make(TEST_PATH)
		_expect(errs, again.text_speed == key, "읽은 값이 다름: %s / %s" % [String(key), String(again.text_speed)])
	m.set_text_speed(&"warp")
	_expect(errs, m.text_speed == &"instant", "모르는 값을 받음")
	var broken := ['{"version":1,"text":{"speed":"warp"}}', '{"text":{"speed":3}}', '{"text":5}', '{"text":[1]}']
	for raw in broken:
		_write_file(raw)
		_expect(errs, _make(TEST_PATH).text_speed == &"normal", "깨진 text가 normal이 아님: %s" % raw)
	_write_file('{"version":1,"audio":{"master":50,"music":100,"sfx":100,"voice":100,"muted":false}}')
	var old := _make(TEST_PATH)
	_expect(errs, old.text_speed == &"normal", "text 없는 옛 파일이 normal이 아님")
	old.set_channel(&"master", 30)
	_expect(errs, old.save(), "옛 파일 저장 실패")
	var saved := _read_json()
	_expect(errs, not saved.has("text") and int(saved.get("version", 0)) == 1, "음량만 바꿨는데 text가 적힘 / version 바뀜")
	_write_file('{"version":1,"text":{"speed":"fast","extra":7},"zzz":{"k":1}}')
	var kept := _make(TEST_PATH)
	_expect(errs, kept.text_speed == &"fast", "text가 있던 파일을 못 읽음")
	kept.set_channel(&"master", 30)
	_expect(errs, kept.save(), "text 있던 파일 저장 실패")
	var kept_raw := _read_json()
	var kept_text: Dictionary = kept_raw.get("text", {}) as Dictionary
	var kept_zzz: Dictionary = kept_raw.get("zzz", {}) as Dictionary
	_expect(errs, kept_text.get("speed") == "fast" and int(kept_text.get("extra", 0)) == 7 and kept_zzz.has("k"), "text · 모르는 칸이 남지 않음")
	kept.detach_for_run()
	_expect(errs, kept.text_speed == &"instant", "detach_for_run 뒤 instant가 아님")
	kept.set_channel(&"master", 20)
	_expect(errs, not kept.save(), "detach 뒤 save가 참")
	var auto := _tree.root.get_node_or_null(^"/root/Settings")
	if auto != null:
		_expect(errs, auto.text_speed == &"instant", "자동 로드 Settings가 instant가 아님(러너가 detach_for_run을 부름)")
	return _result(errs)


# ================================================================ T6077

func _open_screen(settings: Node) -> SettingsScreen:
	var parent := Control.new()
	parent.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	_tree.root.add_child(parent)
	_made.append(parent)
	var screen := SettingsScreen.open(parent, settings)
	_layout_now(screen)
	return screen


## 코드로 만든 컨테이너는 프레임 없이 자리를 잡지 않는다: 위에서부터 한 번 앉힌다(display_tests의 꼴).
func _layout_now(node: Node) -> void:
	if node is Container:
		node.notification(Container.NOTIFICATION_SORT_CHILDREN)
	for child in node.get_children():
		_layout_now(child)


func _speed_on(screen: Node, speed: String) -> bool:
	var button := screen.find_child("TextSpeed_" + speed, true, false) as Button
	return button != null and button.button_pressed


func t6077_screen() -> String:
	var errs: Array[String] = []
	_save_buses()
	Store.erase(TEST_PATH)
	var m := _make(TEST_PATH)
	var screen := _open_screen(m)
	var tab := screen.find_child("TabDisplay", true, false) as Button
	if tab != null:
		tab.pressed.emit()
	_layout_now(screen)
	var names := ["slow", "normal", "fast", "instant"]
	var group: ButtonGroup = null
	for speed in names:
		var button := screen.find_child("TextSpeed_" + speed, true, false) as Button
		_expect(errs, button != null, "TextSpeed_%s 없음" % speed)
		if button == null:
			return _result(errs)
		if group == null:
			group = button.button_group
		_expect(errs, button.toggle_mode and button.button_group != null and button.button_group == group, "TextSpeed_%s가 한 그룹이 아님" % speed)
	_expect(errs, screen.find_children("TextSpeed_*", "Button", true, false).size() == 4, "TextSpeed_ 버튼이 넷이 아님")
	_expect(errs, _speed_on(screen, "normal") and not _speed_on(screen, "slow") and not _speed_on(screen, "fast") and not _speed_on(screen, "instant"), "처음 눌림이 normal 하나가 아님")
	var fast := screen.find_child("TextSpeed_fast", true, false) as Button
	fast.pressed.emit()
	_expect(errs, m.text_speed == &"fast", "fast를 눌러도 text_speed가 안 바뀜")
	_expect(errs, _speed_on(screen, "fast") and not _speed_on(screen, "normal"), "fast를 누른 뒤 눌림이 따라오지 않음")
	var text: Dictionary = _read_json().get("text", {}) as Dictionary
	_expect(errs, text.get("speed") == "fast", "파일에 text.speed fast가 없음")
	m.set_text_speed(&"slow")
	_expect(errs, _speed_on(screen, "slow") and not _speed_on(screen, "fast"), "다른 갈래 신호로 눌림이 바뀌지 않음")
	return _result(errs)


# ================================================================ T6075

## 장 문턱 표(story_screen_tests의 SCREEN_THRESHOLDS와 같은 값 — 서로 읽지 않는다).
const STORY_THRESHOLDS := {
	"ch1": {"min_reputation": 24, "min_done": 3, "min_day": 5, "gap_days": 0},
	"ch2": {"min_reputation": 26, "min_done": 5, "min_day": 9, "gap_days": 2},
	"ch3": {"min_reputation": 28, "min_done": 5, "min_day": 6, "gap_days": 2},
	"ch4": {"min_reputation": 30, "min_done": 5, "min_day": 13, "gap_days": 2},
	"ch5": {"min_reputation": 32, "min_done": 6, "min_day": 13, "gap_days": 2},
}
## murmur.gd는 붙이지 않고 듣기만 한다(A04 6105).
const FLOW_USERS := "commission/counter.gd,economy/closing.gd,economy/settlement.gd,murmur.gd,ui/text_flow.gd"


func _gd_files(dir_path: String, out: Array[String]) -> void:
	var dir := DirAccess.open(dir_path)
	if dir == null:
		return
	for sub in dir.get_directories():
		_gd_files(dir_path.path_join(sub), out)
	for file_name in dir.get_files():
		if file_name.ends_with(".gd"):
			out.append(dir_path.path_join(file_name))


## 주석 줄을 뺀 코드.
func _code_of(path: String) -> String:
	var kept := PackedStringArray()
	for line: String in FileAccess.get_file_as_string(path).split("\n"):
		if not line.strip_edges().begins_with("#"):
			kept.append(line)
	return "\n".join(kept)


func _flows(node: Node) -> Array[TextFlow]:
	var out: Array[TextFlow] = []
	_collect_flows(node, out)
	return out


func _collect_flows(node: Node, out: Array[TextFlow]) -> void:
	for child in node.get_children():
		if child is TextFlow:
			out.append(child)
		_collect_flows(child, out)


## 붙은 Label의 이름이 label_name인 흐름 노드. 없으면 null.
func _flow_of(screen: Node, label_name: String) -> TextFlow:
	for flow in _flows(screen):
		if String(flow.get_parent().name) == label_name:
			return flow
	return null


func _guest(client_name: String, dialogue: String, decline: String, partner: Commission = null) -> Commission:
	var c := Commission.new()
	c.client_name = client_name
	c.dialogue = dialogue
	c.decline_line = decline
	c.base_reward = 10
	c.tip_max = 5
	c.haggle_min_stars = 3
	c.partner = partner
	return c


func _economy_rules(haggle: bool) -> EconomyRules:
	var rules := (load(Session.ECONOMY_PATH) as EconomyRules).duplicate() as EconomyRules
	if haggle:
		rules.haggle_bonus_percent = 30
		rules.haggle_chance_met = PackedInt32Array([100])
		rules.haggle_chance_short = PackedInt32Array([100])
	return rules


func _day_of(list_of: Array[Commission], rules: EconomyRules) -> DayState:
	var data := DayData.new()
	data.commissions = list_of
	var day := DayState.new(rules, data, null, null, null)
	day.day_number = 6
	return day


## 화면을 열고 흐름 노드의 엔진 프레임을 끈다(손으로만 걷는다).
func _spawn(path: String, day: DayState) -> Node:
	var screen: Node = (load(path) as PackedScene).instantiate()
	screen.set("day", day)
	_tree.root.add_child(screen)
	_made.append(screen)
	_quiet(screen)
	return screen


func _quiet(screen: Node) -> void:
	for flow in _flows(screen):
		flow.set_process(false)


func _timeup_record() -> DuelRecord:
	var rec := DuelRecord.new()
	rec.ended = true
	rec.end_reason = DT.EndReason.TIME_UP
	rec.elapsed = 90.0
	return rec


func t6075_screens() -> String:
	var errs: Array[String] = []
	TextFlowScript.forget()
	_check_sources(errs)
	var auto := _tree.root.get_node_or_null(^"/root/Settings")
	if auto != null:
		auto.set_text_speed(&"normal")
	_check_counter_flows(errs)
	_check_pair_switch_flows(errs)
	_check_prologue_hold(errs)
	_check_settlement_closing_flows(errs)
	if auto != null:
		auto.detach_for_run()
	TextFlowScript.forget()
	return _result(errs)


func _check_sources(errs: Array[String]) -> void:
	var files: Array[String] = []
	_gd_files("res://scripts", files)
	var users: Array[String] = []
	for path in files:
		var code := _code_of(path)
		if code.contains("TextFlow"):
			users.append(path.trim_prefix("res://scripts/"))
		if path.begins_with("res://scripts/duel/") and code.contains("TextFlow"):
			errs.append("[소스] scripts/duel 아래 %s가 TextFlow를 씀" % path)
	users.sort()
	_expect(errs, ",".join(users) == FLOW_USERS, "[소스] TextFlow를 쓰는 파일 %s (기대 %s)" % [",".join(users), FLOW_USERS])
	var flow_code := _code_of(FLOW_PATH)
	_expect(errs, not flow_code.contains("SoundKeys") and not flow_code.contains("Sound."), "[소스] text_flow.gd가 SoundKeys · Sound를 씀")


func _check_counter_flows(errs: Array[String]) -> void:
	var listed: Array[Commission] = [_guest("가", "첫 손님의 사연이다.", "다음에 오시오"), _guest("나", "둘째 손님의 사연이다, 들어 보시오.", "다음에 오시오"), _guest("다", "셋째.", "")]
	var day := _day_of(listed, _economy_rules(true))
	day.decline()
	var screen := _spawn(Session.COUNTER_PATH, day)
	_expect(errs, _flows(screen).size() == 2, "[카운터] 흐름 노드가 둘이 아님 (%d)" % _flows(screen).size())
	var declined := _flow_of(screen, "DeclinedLine")
	var talk := _flow_of(screen, "Dialogue")
	if declined == null or talk == null:
		errs.append("[카운터] DeclinedLine · Dialogue에 흐름이 없음")
		return
	_expect(errs, declined.speaker == &"가" and talk.speaker == &"나", "[카운터] 말하는 이가 돌려보낸 손님 · 지금 손님이 아님")
	_expect(errs, talk._after == declined and talk.is_flowing(), "[카운터] Dialogue의 흐름이 DeclinedLine 뒤 차례가 아님")
	var line := declined.get_parent() as Label
	var prefix := line.text.length() - "다음에 오시오".length()
	declined._process(DELTA)
	_expect(errs, line.visible_characters >= prefix and line.visible_characters != 0, "[카운터] DeclinedLine의 앞머리가 처음부터 보이지 않음 (%d)" % line.visible_characters)
	_expect(errs, _flow_of(screen, "HaggleLine") == null, "[카운터] 흥정 전에 HaggleLine에 흐름이 있음")
	screen.call("_on_haggle")
	_quiet(screen)
	_expect(errs, day.haggle_state() != DayState.Haggle.NONE, "[카운터] 흥정이 서지 않음")
	var haggle_flow := _flow_of(screen, "HaggleLine")
	_expect(errs, haggle_flow != null and haggle_flow.speaker == &"나" and _flows(screen).size() == 3, "[카운터] 흥정 뒤 HaggleLine에 흐름이 하나 더 붙지 않음")


func _check_pair_switch_flows(errs: Array[String]) -> void:
	var q := _guest("짝", "짝의 사연이오, 들어 주시오.", "")
	var p := _guest("목록", "목록의 사연이오, 들어 주시오.", "", q)
	var listed: Array[Commission] = [_guest("앞", "앞 손님.", "돌려보냈소"), p, _guest("홀로", "홀로의 사연.", "")]
	var day := _day_of(listed, _economy_rules(false))
	day.decline()
	var first := _spawn(Session.COUNTER_PATH, day)
	for flow in _flows(first):
		flow.finish()
	first.free()
	_expect(errs, day.switch_side(), "[짝] 편을 바꾸지 못함")
	var second := _spawn(Session.COUNTER_PATH, day)
	var d2 := _flow_of(second, "DeclinedLine")
	var t2 := _flow_of(second, "Dialogue")
	if d2 == null or t2 == null:
		errs.append("[짝] 편을 바꾼 카운터에 흐름이 없음")
		return
	_reset_log()
	_listen(d2)
	_listen(t2)
	d2._process(DELTA)
	t2._process(DELTA)
	_expect(errs, not d2.is_flowing(), "[짝] 다시 보는 DeclinedLine이 흐름")
	_expect(errs, (t2.get_parent() as Label).visible_characters >= 1, "[짝] 새 Dialogue가 첫 _process에서 흐르기 시작하지 않음 (%d)" % (t2.get_parent() as Label).visible_characters)
	_expect(errs, _started.size() == 1 and _started[0][0] == &"짝", "[짝] flow_started가 새 손님의 한 번이 아님")
	var from_declined := 0
	for row: Array in _chars:
		if row[0] == &"앞":
			from_declined += 1
	_expect(errs, from_declined == 0 and _finished.is_empty() and _once.is_empty(), "[짝] 다시 보는 DeclinedLine이 신호를 냄")
	second.free()
	_expect(errs, day.switch_side(), "[짝] 처음 손님으로 돌아가지 못함")
	var third := _spawn(Session.COUNTER_PATH, day)
	_reset_log()
	for flow in _flows(third):
		_listen(flow)
		flow._process(DELTA)
		_expect(errs, not flow.is_flowing(), "[짝] 처음 손님으로 돌아온 카운터의 %s가 흐름" % flow.get_parent().name)
	_expect(errs, _signal_total() == 0, "[짝] 돌아온 카운터가 신호를 냄")


func _check_prologue_hold(errs: Array[String]) -> void:
	TextFlowScript.forget()
	var sched := Fixture.with_texts(Fixture.schedule(Old14.schedule(), STORY_THRESHOLDS))
	var fresh := DayState.new(load(Session.ECONOMY_PATH) as EconomyRules, load(Session.DAY_PATH) as DayData,
		load(Session.CATALOG_PATH) as UpgradeCatalog, sched, load(Session.REPUTATION_PATH) as ReputationRules)
	_expect(errs, fresh.story_on() and fresh.prologue_text() != "", "[판] 새 가게 1일차에 첫머리 판이 서지 않음(시험 준비)")
	var screen := _spawn(Session.COUNTER_PATH, fresh)
	var talk := _flow_of(screen, "Dialogue")
	if talk == null:
		errs.append("[판] Dialogue에 흐름이 없음")
		return
	_reset_log()
	_listen(talk)
	for i in 30:
		talk._process(DELTA)
	_expect(errs, not talk.is_flowing() and _started.is_empty(), "[판] 판이 서 있는데 사연이 흐름")
	var go := screen.find_child("PrologueGo", true, false) as Button
	_expect(errs, go != null, "[판] PrologueGo가 없음")
	if go == null:
		return
	go.pressed.emit()
	talk._process(DELTA)
	_expect(errs, _started.size() == 1, "[판] 판이 닫힌 뒤 사연이 흐르지 않음")


func _check_settlement_closing_flows(errs: Array[String]) -> void:
	var listed: Array[Commission] = [_guest("가", "정산의 사연이다.", "돌려보냄")]
	var day := _day_of(listed, _economy_rules(false))
	day.accept()
	day.finish_duel(_timeup_record())
	_expect(errs, day.phase == DayState.Phase.SETTLEMENT, "[정산] 정산 단계가 아님(시험 준비)")
	var settlement := _spawn(Session.SETTLEMENT_PATH, day)
	var flows := _flows(settlement)
	_expect(errs, flows.size() == 1 and String(flows[0].get_parent().name) == "Reaction" and flows[0].speaker == &"가", "[정산] 흐름이 Reaction 하나가 아님 (%d)" % flows.size())
	var other: Array[Commission] = [_guest("나", "폐점의 사연이다.", "돌려보냈소")]
	var closing_day := _day_of(other, _economy_rules(false))
	closing_day.decline()
	_expect(errs, closing_day.phase == DayState.Phase.CLOSING, "[폐점] 폐점 단계가 아님(시험 준비)")
	var closing := _spawn(Session.CLOSING_PATH, closing_day)
	var closing_flows := _flows(closing)
	_expect(errs, closing_flows.size() == 1 and String(closing_flows[0].get_parent().name) == "DeclinedLine" and closing_flows[0].speaker == &"나",
		"[폐점] 흐름이 DeclinedLine 하나가 아님 (%d)" % closing_flows.size())


# ================================================================ T6076

func t6076_data_time() -> String:
	var errs: Array[String] = []
	var all := CommissionLibrary.load_tree("res://data/commissions")
	_expect(errs, all.size() > 0, "의뢰가 하나도 로드되지 않음")
	var fast_rows: Array = []
	var slow_rows: Array = []
	var other_rows: Array = []
	for c in all:
		var tag := c.resource_path.get_file()
		if c.dialogue != "":
			fast_rows.append([float(TextFlowScript.plan(c.dialogue, 40.0)["total"]), tag, c.dialogue.length()])
			slow_rows.append([float(TextFlowScript.plan(c.dialogue, 30.0)["total"]), tag, c.dialogue.length()])
		for line: String in [c.decline_line, c.haggle_agree_line, c.haggle_refuse_line, c.success_line, c.partial_line, c.fail_line]:
			if line != "":
				other_rows.append([float(TextFlowScript.plan(line, 40.0)["total"]), tag, line.length()])
	fast_rows.sort_custom(_by_total_desc)
	slow_rows.sort_custom(_by_total_desc)
	other_rows.sort_custom(_by_total_desc)
	for k in mini(3, fast_rows.size()):
		print("T6076 40자/초 최장 %d: %s %d자 %.2f초" % [k + 1, fast_rows[k][1], fast_rows[k][2], fast_rows[k][0]])
	for k in mini(3, slow_rows.size()):
		print("T6076 느리게(30) 최장 %d: %s %d자 %.2f초" % [k + 1, slow_rows[k][1], slow_rows[k][2], slow_rows[k][0]])
	if not other_rows.is_empty():
		print("T6076 그 밖 한마디 최장: %s %d자 %.2f초" % [other_rows[0][1], other_rows[0][2], other_rows[0][0]])
	if not fast_rows.is_empty():
		_expect(errs, float(fast_rows[0][0]) <= 10.0, "가장 긴 사연 %s가 %.2f초(> 10초)" % [fast_rows[0][1], fast_rows[0][0]])
	return _result(errs)


func _by_total_desc(a: Array, b: Array) -> bool:
	return float(a[0]) > float(b[0])
