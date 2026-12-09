extends Node
## 웅얼거림(계획 A04 C2, 결정 6104~6106). 글 흐름을 듣기만 한다 — 흐름의 동작 · 차례 · 입력을 바꾸지 않는다.
## class_name 없음: 자동 로드 이름 Murmur와 겹치면 엔진이 막는다(테스트는 preload).

const CADENCE_MIN_GAP := 0.06
const CADENCE_SHIFT := {&"rise": 2, &"lift": 1, &"fall": -1}
const JITTER := 1.0
const INSTANT_FEW := 3
const INSTANT_MANY := 4
const INSTANT_MANY_FROM := 40
const RNG_SEED := 6101
const BOOK_PATH := "res://data/voice_book.tres"
const EPS := 1e-6

## 테스트가 시험 Sound · 표를 넣고 listen을 끈다.
var sound: Node = null
var listen := true
var book: VoiceBook = null

var _rng := RandomNumberGenerator.new()
var _active := 0
var _voice := {}
var _slots := {}
var _clock := 0.0
var _instant_end := -INF
var _instant_runs := {}


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	_rng.seed = RNG_SEED
	if listen:
		get_tree().node_added.connect(_on_node_added)


func _process(delta: float) -> void:
	_clock += delta


## 시간표 timeline(TextFlow.plan의 결과)에서 음절의 때를 미리 짓는다. 항목 {index, t, shift}.
static func schedule(timeline: Dictionary, start: int, rate: float) -> Array[Dictionary]:
	var out: Array[Dictionary] = []
	var delays: Array = timeline.get("delays", [])
	var voiced: Array = timeline.get("voiced", [])
	var resumed: Array = timeline.get("resumed", [])
	var cadence: Array = timeline.get("cadence", [])
	if rate <= 0.0 or delays.is_empty():
		return out
	var p := 1.0 / rate
	var due := -INF
	var last_t := -INF
	var t := 0.0
	for k in delays.size():
		if voiced[k]:
			var tone: int = int(CADENCE_SHIFT.get(StringName(cadence[k]), 0))
			if resumed[k] or t >= due - EPS:
				out.append({"index": start + k, "t": t, "shift": tone})
				if resumed[k] or due == -INF or t - due >= p:
					due = t + p
				else:
					due = maxf(due + p, t + p / 2.0)
				last_t = t
			elif tone != 0:
				if t - last_t >= CADENCE_MIN_GAP:
					out.append({"index": start + k, "t": t, "shift": tone})
					due = t + p
					last_t = t
				elif not out.is_empty():
					out[out.size() - 1]["shift"] = tone
		t += float(delays[k])
	return out


## 글로 바로 부르는 감싸개(A02의 듣기 판이 쓴다).
static func schedule_text(text: String, cps: float, rate: float, start := 0) -> Array[Dictionary]:
	return schedule(TextFlow.plan(text, cps, start), start, rate)


func watch(flow: TextFlow) -> void:
	flow.flow_started.connect(_on_flow_started.bind(flow))
	flow.char_shown.connect(_on_char_shown.bind(flow))
	flow.flow_finished.connect(_on_flow_finished.bind(flow))
	flow.shown_at_once.connect(_on_shown_at_once.bind(flow))
	flow.tree_exiting.connect(_on_flow_exiting.bind(flow))


func _on_node_added(node: Node) -> void:
	if node is TextFlow:
		watch(node as TextFlow)


func _sound() -> Node:
	if sound == null and is_inside_tree():
		sound = get_node_or_null(^"/root/Sound")
	return sound


func _voice_of(speaker: StringName) -> Dictionary:
	if book == null:
		book = _load_book()
	return book.voice_of(String(speaker))


func _load_book() -> VoiceBook:
	if ResourceLoader.exists(BOOK_PATH):
		var loaded := load(BOOK_PATH) as VoiceBook
		if loaded != null:
			return loaded
	return VoiceBook.new()


func _on_flow_started(speaker: StringName, _text: String, flow: TextFlow) -> void:
	var voice := _voice_of(speaker)
	if voice.is_empty() or _sound() == null:
		return
	_active = flow.get_instance_id()
	_voice = voice
	_slots.clear()
	for entry in schedule(flow.timeline(), flow.first_index(), float(voice["rate"])):
		_slots[int(entry["index"])] = entry


func _on_char_shown(_speaker: StringName, index: int, _ch: String, _voiced: bool, _resumed: bool, _cadence: StringName, flow: TextFlow) -> void:
	if flow.get_instance_id() != _active or not _slots.has(index):
		return
	var s := _sound()
	if s == null:
		return
	var semitones := float(_voice["semitones"]) + _rng.randf_range(-JITTER, JITTER) + float(_slots[index]["shift"])
	s.play_voice(_voice["bank"], semitones, true, _active)


## 지금 흐름이 아닌 끝은 무시한다 — 붙든 · 기다리던 흐름이 시작 없이 끝나도 다른 흐름의 소리를 끊지 않는다(A06-2).
func _on_flow_finished(_speaker: StringName, skipped: bool, flow: TextFlow) -> void:
	if flow.get_instance_id() != _active:
		return
	_active = 0
	_slots.clear()
	var s := _sound()
	if skipped and s != null:
		s.stop_voice()


func _on_shown_at_once(speaker: StringName, text: String, flow: TextFlow) -> void:
	var voice := _voice_of(speaker)
	var s := _sound()
	if voice.is_empty() or s == null:
		return
	var voiced := 0
	for i in text.length():
		if TextFlow.is_voiced(text[i]):
			voiced += 1
	var n := mini(voiced, INSTANT_FEW if voiced < INSTANT_MANY_FROM else INSTANT_MANY)
	if n <= 0:
		return
	for key in _instant_runs.keys():
		if float(_instant_runs[key]) < _clock:
			_instant_runs.erase(key)
	var p := 1.0 / float(voice["rate"])
	var base := 0.0
	if _instant_end >= _clock:
		base = _instant_end - _clock + p
	var id := flow.get_instance_id()
	for i in n:
		var semitones := float(voice["semitones"]) + _rng.randf_range(-JITTER, JITTER)
		var at := base + i * p
		if at <= 0.0:
			s.play_voice(voice["bank"], semitones, true, id)
		else:
			s.play_voice_after(at, voice["bank"], semitones, id)
	_instant_end = _clock + base + (n - 1) * p
	_instant_runs[id] = _instant_end


## 즉시 흐름은 떠나도 flow_finished가 없어 이 길이 따로 있다.
func _on_flow_exiting(flow: TextFlow) -> void:
	var id := flow.get_instance_id()
	if not _instant_runs.has(id):
		return
	var end := float(_instant_runs[id])
	_instant_runs.erase(id)
	var s := _sound()
	if end >= _clock and s != null:
		s.cancel_voice(id)
