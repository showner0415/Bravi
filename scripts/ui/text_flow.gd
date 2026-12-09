class_name TextFlow
extends Node
## 손님의 말을 한 자씩 흘리는 노드. Label의 자식으로 붙는다(계획 A06 C1, 결정 6070~6074).
## 신호 넷만 낸다 — 소리는 scripts/murmur.gd가 받는다(A04). Sound · SoundKeys를 쓰지 않는다(6073).
## RichTextLabel은 받지 않는다: BBCode를 쓰면 글자 세기를 get_parsed_text()로 해야 한다.

const Ui := preload("res://scripts/day_ui.gd")
const SettingsScript := preload("res://scripts/settings.gd")

const GROUP := &"text_flow"
const CPS_BY_SPEED := SettingsScript.TEXT_CPS
const BASE_CPS := 40.0
const PAUSE_COMMA := 0.08
const PAUSE_SENTENCE := 0.2
const PAUSE_ELLIPSIS := 0.3
const PAUSE_LINE := 0.2
const PAUSE_PARAGRAPH := 0.35
## 쉼 전체 배율(T6076이 10초를 넘기면 내린다 — 바이블 8.4-2).
const PAUSE_SCALE := 1.0
## 한 프레임의 delta 상한: 씬을 막 지은 첫 프레임의 긴 delta로 글이 튀지 않게.
const MAX_STEP := 0.05
const LEAD_IN := 0.0
const COMMA_CHARS := ",、—:;"
const SENTENCE_CHARS := ".?!"

## 글자가 새로 보일 때마다. index는 Label.text의 글자 자리.
signal flow_started(speaker: StringName, text: String)
signal char_shown(speaker: StringName, index: int, ch: String, voiced: bool, resumed: bool, cadence: StringName)
signal flow_finished(speaker: StringName, skipped: bool)
signal shown_at_once(speaker: StringName, text: String)

## 6071: 그날 안 같은 인물의 같은 글. 다른 범위의 열쇠가 오면 통째로 비운다.
static var _seen := {}
static var _seen_scope := ""

var speaker: StringName = &""
var cps := 0.0

var _label: Label
var _text := ""
var _key := ""
var _start := 0
var _plan := {}
var _after: Variant = null
var _held := false
var _flowing := false
var _instant_pending := false
var _started := false
var _started_msec := 0
var _prev_behavior: TextServer.VisibleCharactersBehavior = TextServer.VC_CHARS_BEFORE_SHAPING
var _clock := 0.0
var _due := LEAD_IN
var _k := 0


## cps가 음수이면 Settings의 속도를 읽는다(테스트는 자수를 직접 넣는다).
## after는 Variant: 풀려난 노드가 와도 인자 검사에 걸리지 않게(6072 기다리는 규칙).
static func attach(label: Label, speaker_name: StringName, scope: String, start_index := 0, after: Variant = null, held := false, flow_cps := -1.0) -> TextFlow:
	var flow := TextFlow.new()
	flow.name = "TextFlow"
	flow.speaker = speaker_name
	flow._label = label
	flow._text = label.text
	flow._start = clampi(start_index, 0, label.text.length())
	flow._key = "%s\u0001%s" % [String(speaker_name), label.text]
	flow.cps = flow_cps if flow_cps >= 0.0 else _settings_cps()
	if scope != _seen_scope:
		_seen.clear()
		_seen_scope = scope
	flow.add_to_group(GROUP)
	var seen := _seen.has(flow._key)
	if seen:
		flow.set_process(false)
	elif flow.cps <= 0.0:
		_seen[flow._key] = true
		flow._instant_pending = true
	else:
		flow._prepare(after, held)
	label.add_child(flow)
	return flow


## 시간표(6072). 배열은 start_index 글자부터이고 k째가 글 자리 start_index + k다.
## delays[k]는 그 글자를 보인 뒤 다음 글자까지의 초(글자 하나 1/cps + 뒤따르는 쉼).
static func plan(text: String, speed: float, start_index := 0) -> Dictionary:
	var delays: Array[float] = []
	var voiced: Array[bool] = []
	var resumed: Array[bool] = []
	var cadence: Array[StringName] = []
	var out := {"delays": delays, "voiced": voiced, "resumed": resumed, "cadence": cadence, "total": 0.0}
	if speed <= 0.0:
		return out
	var s := text.substr(maxi(start_index, 0))
	var n := s.length()
	var last_voiced := -1
	for p in n:
		var is_v := is_voiced(s[p])
		voiced.append(is_v)
		resumed.append(false)
		cadence.append(&"")
		if is_v:
			last_voiced = p
	var pauses: Array[float] = []
	pauses.resize(n)
	pauses.fill(0.0)
	var i := 0
	while i < n:
		if voiced[i] or _is_space(s[i]):
			i += 1
			continue
		var j := i
		while j + 1 < n and not voiced[j + 1] and not _is_space(s[j + 1]):
			j += 1
		var chunk := s.substr(i, j - i + 1)
		if j < last_voiced:
			pauses[j] = _chunk_pause(chunk)
		var tone := _chunk_cadence(chunk)
		if tone != &"" and i > 0 and voiced[i - 1]:
			cadence[i - 1] = tone
		i = j + 1
	var step := 1.0 / speed
	var scale := PAUSE_SCALE * BASE_CPS / speed
	var after_pause := true
	var total := 0.0
	for k in n:
		if voiced[k]:
			resumed[k] = after_pause
			after_pause = false
		if pauses[k] > 0.0:
			after_pause = true
		var delay := step + pauses[k] * scale
		delays.append(delay)
		total += delay
	out["total"] = total
	return out


## 바이블 8.3 "소리 나는 글자": 한글 음절 · 낱자모 · 영문 · 숫자.
static func is_voiced(ch: String) -> bool:
	if ch.is_empty():
		return false
	var c := ch.unicode_at(0)
	return (c >= 0xAC00 and c <= 0xD7A3) or (c >= 0x3131 and c <= 0x318E) \
		or (c >= 0x41 and c <= 0x5A) or (c >= 0x61 and c <= 0x7A) or (c >= 0x30 and c <= 0x39)


## 테스트가 기억을 비운다.
static func forget() -> void:
	_seen.clear()
	_seen_scope = ""


static func seen_count() -> int:
	return _seen.size()


static func _settings_cps() -> float:
	var tree := Engine.get_main_loop() as SceneTree
	if tree == null:
		return BASE_CPS
	var settings := tree.root.get_node_or_null(^"/root/Settings")
	if settings == null:
		return BASE_CPS
	var raw: Variant = settings.get("text_speed")
	return SettingsScript.chars_per_sec(StringName(raw)) if raw != null else BASE_CPS


static func _is_space(ch: String) -> bool:
	return ch == " " or ch == "\t" or ch == "\r" or ch == "　"


## 문장부호 덩이(소리 나지 않고 띄어쓰기도 아닌 글자의 줄)에서 가장 큰 쉼 하나.
static func _chunk_pause(chunk: String) -> float:
	var best := 0.0
	var newlines := chunk.count("\n")
	if newlines >= 2:
		best = PAUSE_PARAGRAPH
	elif newlines == 1:
		best = PAUSE_LINE
	if chunk.contains("…") or chunk.contains(".."):
		best = maxf(best, PAUSE_ELLIPSIS)
	for ch in SENTENCE_CHARS:
		if chunk.contains(ch):
			best = maxf(best, PAUSE_SENTENCE)
	for ch in COMMA_CHARS:
		if chunk.contains(ch):
			best = maxf(best, PAUSE_COMMA)
	return best


static func _chunk_cadence(chunk: String) -> StringName:
	if chunk.contains("?"):
		return &"rise"
	if chunk.contains("!"):
		return &"lift"
	if chunk.contains(".") or chunk.contains("…"):
		return &"fall"
	return &""


func is_flowing() -> bool:
	return _flowing


## 웅얼거림이 음절의 때를 미리 짓는 읽기(6109). 즉시 · 다시 보는 글이면 빈 사전.
func timeline() -> Dictionary:
	return _plan


func first_index() -> int:
	return _start


## 붙들었던 흐름을 흐르게 한다(첫머리 글 판이 닫힌 때).
func resume() -> void:
	if not _held:
		return
	_held = false
	_flowing = true
	_started_msec = Time.get_ticks_msec()
	set_process(true)


## 끝까지 보인다. 끝까지 본 글은 기억한다(6071).
func finish(skipped := true) -> void:
	_end(skipped, true)


func _prepare(after: Variant, held: bool) -> void:
	_plan = plan(_text, cps, _start)
	_after = after
	_held = held
	_flowing = not held
	_started_msec = Time.get_ticks_msec()
	_prev_behavior = _label.visible_characters_behavior
	_label.visible_characters_behavior = TextServer.VC_CHARS_AFTER_SHAPING
	_label.visible_characters = _start


func _process(delta: float) -> void:
	if _instant_pending:
		_instant_pending = false
		set_process(false)
		shown_at_once.emit(speaker, _text)
		return
	if not _flowing or _held or _waiting_on_after():
		return
	if not _started:
		_started = true
		flow_started.emit(speaker, _text)
	_clock += minf(delta, MAX_STEP)
	var delays: Array = _plan["delays"]
	var voiced: Array = _plan["voiced"]
	var resumed: Array = _plan["resumed"]
	var cadence: Array = _plan["cadence"]
	while _flowing and _k < delays.size() and _clock >= _due:
		var index := _start + _k
		if is_instance_valid(_label):
			_label.visible_characters = index + 1
		char_shown.emit(speaker, index, _text[index], voiced[_k], resumed[_k], cadence[_k])
		_due += float(delays[_k])
		_k += 1
	if _flowing and _k >= delays.size() and _clock >= _due:
		_end(false, true)


## 6072: 앞 흐름이 흐르는 중일 때만 기다리고, 신호가 아니라 매 프레임 상태를 본다.
func _waiting_on_after() -> bool:
	if not is_instance_valid(_after):
		return false
	var other := _after as TextFlow
	if other != null and other.is_inside_tree() and other.is_flowing():
		return true
	_after = null
	return false


func _end(skipped: bool, remember: bool) -> void:
	if not _flowing:
		return
	_flowing = false
	if is_instance_valid(_label):
		_label.visible_characters = -1
		_label.visible_characters_behavior = _prev_behavior
	if remember:
		_seen[_key] = true
	set_process(false)
	flow_finished.emit(speaker, skipped)


func _exit_tree() -> void:
	_end(true, false)


## 6074: 입력을 먹지 않는다 — 같은 클릭이 버튼에 닿아 그 일이 곧 일어나야 한다(Esc는 멈춤을 연다).
func _input(event: InputEvent) -> void:
	if not _flowing:
		return
	if not _is_finish_press(event):
		return
	if Ui.is_arrival_press(event, _started_msec, Time.get_ticks_msec()):
		return
	finish(true)


func _is_finish_press(event: InputEvent) -> bool:
	if event is InputEventMouseButton:
		var button := event as InputEventMouseButton
		return button.pressed and button.button_index == MOUSE_BUTTON_LEFT
	return event.is_action_pressed(&"ui_accept") or event.is_action_pressed(&"ui_cancel")
