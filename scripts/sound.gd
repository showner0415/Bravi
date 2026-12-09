extends Node
## 자동 로드 Sound: 버스 · 효과음 재생 · 음악 · 환경음 · 숙임 · 짧은 곡(A05 6133 · 6134)(계획 A03, 결정 6041~6045).
## 소리 파일이 없으면 오류도 경고도 없이 조용하다(6042). 판정 코드는 이 노드를 읽지 않고 부르기만 한다(6040).
## 시간은 _process의 delta를 모은 _clock이다: 멈춤 아래에서도 가고(ALWAYS) 테스트가 _process로 걸을 수 있다.

## [이름, 보내는 곳]. 보내는 곳이 먼저 있어야 하는 순서가 아니다(보냄은 이름이다).
const BUS_ROUTES: Array = [
	[&"Sfx", &"Master"], [&"Signal", &"Sfx"], [&"Action", &"Sfx"], [&"Ui", &"Sfx"],
	[&"Voice", &"Master"], [&"Music", &"Master"], [&"Ambience", &"Master"],
]
const DUCK_EFFECT := "Duck"
const DUCKED_BUSES: Array[StringName] = [&"Music", &"Ambience"]

const POOL_SIZE := 12
const RNG_SEED := 6043
## 숙임(6044): 들어감 · 머묾 · 돌아옴(초)과 깊이(dB).
const DUCK_ATTACK := 0.01
const DUCK_HOLD := 0.15
const DUCK_RELEASE := 0.4
const DUCK_SIGNAL_DB := -6.0
const DUCK_VOICE_DB := -4.0
const CROSSFADE_SEC := 1.0
## 짧은 곡 동안 반복 곡이 물러나는 깊이 · 걸리는 시간(7.1절 H6).
const STING_DIP_DB := -10.0
const STING_DIP_SEC := 0.3
## 6133: 큐 → [반복 곡 dB, 환경음 dB]. 표에 없는 큐는 [STING_DIP_DB, 0]. 막은 곡이 거의 비켜 서고 환경음도 한 걸음 물러난다.
const STING_DIPS := {
	&"sting_act": [-24.0, -6.0],
	&"sting_chapter": [-10.0, 0.0],
	&"sting_settle_full": [-10.0, 0.0],
	&"sting_settle_part": [-10.0, 0.0],
	&"sting_settle_none": [-10.0, 0.0],
}
## 6134: 새 짧은 곡이 서거나 장면이 넘어갈 때 앞 짧은 곡이 잦아드는 시간(초).
const STING_FADE_SEC := 0.5
const MIN_DB := -80.0
## 목소리(6102 · 6103): 들리는 길이의 상한 · 닫는 페이드(초), 목소리 난수의 씨앗(효과음 _rng와 가른다).
const VOICE_MAX_SEC := 0.15
const VOICE_CUT_SEC := 0.03
const VOICE_RNG_SEED := 6100
const VOICE_NO_FADE := -1.0

const AMB_FROM_PLACE := &"@place"
## 6045: 장면 → [반복 곡, 환경음 자리]. 빈 이름은 없음. 결투의 환경음 자리는 enter_scene의 place.
const SCENE_CUES := {
	&"title": [&"mus_title", &""],
	&"select": [&"mus_counter", &"counter"],
	&"counter": [&"mus_counter", &"counter"],
	&"duel": [&"mus_duel_frame", AMB_FROM_PLACE],
	&"settlement": [&"", &"counter"],
	&"closing": [&"mus_closing", &"counter"],
}


## 반복 곡 또는 환경음 한 층: 재생기 둘(A/B)이 교차한다.
class Layer:
	extends RefCounted
	var players: Array[AudioStreamPlayer] = []
	## 재생기마다 지금 세기(0~1)와 그 세기가 움직이는 속도(초당).
	var level: Array[float] = [0.0, 0.0]
	var rate: Array[float] = [1.0, 1.0]
	## 지금 곡을 들고 있는 재생기. -1은 없음(곡이 없거나 잦아듦).
	var active := -1
	var cue: StringName = &""
	## 마지막으로 튼 재생기(다음 곡은 다른 쪽에).
	var last := 1
	var starts := 0
	## 짧은 곡 아래 물러남(dB, 세기와 따로 더한다).
	var dip := 0.0
	var dip_target := 0.0


## 테스트가 켠다. 낸 요청마다 {key, bus, path, pitch, slot}, 칸이 울리다 끊기면 {key: &"", slot, stop: true}.
var record := false
var history: Array[Dictionary] = []
## 경로 → 메모리의 스트림. 파일이 있는 길을 흉내 낸다. 바꾼 뒤 다음 부름에서 캐시가 스스로 비워진다.
var stream_overrides: Dictionary = {}
## 켜면 파일을 stream_overrides에서만 찾는다(테스트 — 진짜 소리 파일이 들어온 뒤에도 "파일 없음"이 같게).
var overrides_only := false
var music := Layer.new()
var ambience := Layer.new()
## 지금 짧은 곡의 재생기(번갈아 쓰는 둘 중 하나, 6134).
var sting_player: AudioStreamPlayer
var _sting_players: Array[AudioStreamPlayer] = []
var _sting_cur := 0
## 재생기마다 세기(0~1) · 목표 · 속도(초당).
var _sting_level: Array[float] = [0.0, 0.0]
var _sting_target: Array[float] = [0.0, 0.0]
var _sting_rate: Array[float] = [1.0, 1.0]

var _clock := 0.0
var _rng := RandomNumberGenerator.new()
var _pool: Array[AudioStreamPlayer] = []
var _pool_next := 0
var _slot_players := {}
var _slot_open := {}
var _last_file := {}
var _sfx_cache := {}
var _loop_cache := {}
var _overrides_hash := 0
var _delayed: Array[Dictionary] = []
var _ducks: Array[Dictionary] = []
var _duck_live := false
var _voice_rng := RandomNumberGenerator.new()
var _voice_players: Array[AudioStreamPlayer] = []
## 지금 재생기의 번호 · 열림 표지 · 낸 시각 · 주인(6103). 밀려난 재생기는 표지를 건드리지 않는다.
var _voice_cur := 0
var _voice_open := false
var _voice_started := 0.0
var _voice_owner := 0
## 재생기마다 페이드가 시작된 시각(VOICE_NO_FADE면 안 닫히는 중).
var _voice_fade: Array[float] = [VOICE_NO_FADE, VOICE_NO_FADE]
var _voice_cache := {}
## 묶음 → 바로 앞에 낸 파일 번호들(앞 두 파일을 피한다).
var _voice_recent := {}


## 임시(사용자 2026-12-09, 결정 6182): F8로 환경음 켜고 끄기 — 넣을지 정할 때까지, 저장하지 않는다.
func _input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo and event.physical_keycode == KEY_F8:
		var idx := AudioServer.get_bus_index(&"Ambience")
		if idx == -1:
			return
		AudioServer.set_bus_mute(idx, not AudioServer.is_bus_mute(idx))
		get_viewport().set_input_as_handled()


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	ensure_buses()
	_rng.seed = RNG_SEED
	_voice_rng.seed = VOICE_RNG_SEED
	for i in POOL_SIZE:
		_pool.append(_make_player(&"Sfx"))
	for i in 2:
		var voice := _make_player(&"Voice")
		voice.finished.connect(_on_voice_finished.bind(i))
		_voice_players.append(voice)
	_make_layer(music, &"Music")
	_make_layer(ambience, &"Ambience")
	for i in 2:
		var sp := _make_player(&"Music")
		sp.finished.connect(_on_sting_finished.bind(i))
		_sting_players.append(sp)
	sting_player = _sting_players[_sting_cur]


func _exit_tree() -> void:
	_sfx_cache.clear()
	_loop_cache.clear()
	_last_file.clear()
	_voice_cache.clear()


## 없는 버스만 짓는다(두 번 불러도 같다). Settings가 걸기 전에도 부른다.
static func ensure_buses() -> void:
	for route in BUS_ROUTES:
		var bus_name: StringName = route[0]
		var idx := AudioServer.get_bus_index(bus_name)
		if idx < 0:
			AudioServer.add_bus()
			idx = AudioServer.bus_count - 1
			AudioServer.set_bus_name(idx, bus_name)
		AudioServer.set_bus_send(idx, route[1])
		if DUCKED_BUSES.has(bus_name) and not _has_duck(idx):
			var amp := AudioEffectAmplify.new()
			amp.resource_name = DUCK_EFFECT
			AudioServer.add_bus_effect(idx, amp, 0)


static func _has_duck(idx: int) -> bool:
	return AudioServer.get_bus_effect_count(idx) > 0 and AudioServer.get_bus_effect(idx, 0).resource_name == DUCK_EFFECT


## 지금 숙임의 깊이(dB, 0이면 안 숙임). 테스트용.
static func duck_db(bus: StringName) -> float:
	var idx := AudioServer.get_bus_index(bus)
	if idx < 0 or not _has_duck(idx):
		return 0.0
	return (AudioServer.get_bus_effect(idx, 0) as AudioEffectAmplify).volume_db


func _make_player(bus: StringName) -> AudioStreamPlayer:
	var player := AudioStreamPlayer.new()
	player.bus = bus
	add_child(player)
	return player


func _make_layer(layer: Layer, bus: StringName) -> void:
	for i in 2:
		var player := _make_player(bus)
		player.volume_db = MIN_DB
		player.finished.connect(_on_layer_finished.bind(layer, i))
		layer.players.append(player)


## 효과음 하나. 파일이 없으면 거짓이고 아무것도 안 낸다. slot이 있으면 그 칸의 소리를 바꿔 문다(stop_slot으로 끊는다).
## duck를 끄면 숙이지 않는다(설정의 미리 듣기). 멈춤 아래에서도 숙이지 않는다(6044).
func play(key: StringName, slot: StringName = &"", duck: bool = true) -> bool:
	_sync_cache()
	var row: Array = SoundKeys.KEYS.get(key, [])
	var files: Array = _sfx_files(key) if not row.is_empty() else []
	if files.is_empty():
		_note({"key": key, "bus": &"", "path": "", "pitch": 1.0, "slot": slot})
		return false
	var bus: StringName = row[0]
	var variation: int = row[2]
	var index := 0
	if variation != SoundKeys.Variation.NONE and files.size() > 1:
		index = _pick_other(key, files.size())
	_last_file[key] = index
	var pitch := 1.0
	if variation == SoundKeys.Variation.FILES_PITCH:
		pitch = pow(2.0, _rng.randf_range(-SoundKeys.PITCH_SEMITONES, SoundKeys.PITCH_SEMITONES) / 12.0)
	var player := _slot_player(slot) if slot != &"" else _take_pool_player()
	player.stop()
	player.bus = bus
	player.stream = files[index]["stream"]
	player.pitch_scale = pitch
	player.volume_db = 0.0
	player.play()
	if slot != &"":
		_slot_open[slot] = true
	_note({"key": key, "bus": bus, "path": files[index]["path"], "pitch": pitch, "slot": slot})
	if duck and not get_tree().paused:
		duck_from(bus)
	return true


## sec초 뒤에 낸다(장면이 바뀌면 enter_scene이 지운다).
func play_after(sec: float, key: StringName) -> void:
	_delayed.append({"at": _clock + sec, "key": key})


func delayed_count() -> int:
	return _delayed.size()


# ---------------------------------------------------------------- 목소리(A04, 6102 · 6103)

## 음절 하나. 입은 하나라 앞 음절이 열려 있으면 30 ms에 닫고 다른 재생기로 낸다(끊김 줄 없음).
## 파일이 없어도 줄은 적는다(pitch · semitones는 실제로 걸 값). 묶음이 비면 mid의 파일을 대신 쓴다.
func play_voice(bank: StringName, semitones: float, duck: bool = true, owner: int = 0) -> bool:
	_sync_cache()
	var used := bank
	var files := _voice_files(used)
	if files.is_empty() and bank != SoundKeys.VOICE_FALLBACK_BANK:
		used = SoundKeys.VOICE_FALLBACK_BANK
		files = _voice_files(used)
	var pitch := pow(2.0, semitones / 12.0)
	if files.is_empty():
		_note({"key": bank, "bus": &"Voice", "path": "", "pitch": pitch, "slot": &"voice", "semitones": semitones})
		return false
	var index := _pick_voice(used, files.size())
	if _voice_open:
		_begin_voice_fade(_voice_cur, _clock)
	_voice_cur = 1 - _voice_cur
	var player := _voice_players[_voice_cur]
	player.stop()
	player.stream = files[index]["stream"]
	player.pitch_scale = pitch
	player.volume_db = 0.0
	player.play()
	_voice_fade[_voice_cur] = VOICE_NO_FADE
	_voice_open = true
	_voice_started = _clock
	_voice_owner = owner
	_note({"key": bank, "bus": &"Voice", "path": files[index]["path"], "pitch": pitch, "slot": &"voice", "semitones": semitones})
	if duck and not get_tree().paused:
		duck_from(&"Voice")
	return true


## sec초 뒤에 낸다(장면이 바뀌면 enter_scene이 지운다).
func play_voice_after(sec: float, bank: StringName, semitones: float, owner: int = 0) -> void:
	_delayed.append({"at": _clock + sec, "voice": true, "bank": bank, "semitones": semitones, "owner": owner})


## 열린 음절을 30 ms에 닫고 끊김 줄을 적는다(안 열렸으면 아무것도 안 함).
func stop_voice() -> void:
	if not _voice_open:
		return
	_voice_open = false
	_voice_owner = 0
	_begin_voice_fade(_voice_cur, _clock)
	_note({"key": &"", "slot": &"voice", "stop": true})


## 늦춘 음절을 지우고 열린 음절을 그친다. owner가 0이 아니면 그 주인의 것만(6106).
func cancel_voice(owner: int = 0) -> void:
	var rest: Array[Dictionary] = []
	for entry in _delayed:
		var mine: bool = entry.get("voice", false) and (owner == 0 or int(entry["owner"]) == owner)
		if not mine:
			rest.append(entry)
	_delayed = rest
	if owner == 0 or (_voice_open and _voice_owner == owner):
		stop_voice()


## 설정의 목소리 미리 듣기(6108): mid 0반음 한 음절, 숙이지 않는다.
func preview_voice() -> bool:
	return play_voice(&"mid", 0.0, false)


func voice_open() -> bool:
	return _voice_open


func _begin_voice_fade(idx: int, t0: float) -> void:
	if _voice_fade[idx] == VOICE_NO_FADE:
		_voice_fade[idx] = t0


## 상한(0.15초)은 재생 위치가 아니라 시계로 잰다 — 헤드리스에서도 같게 돈다(6102).
func _step_voice() -> void:
	if _voice_open and _voice_fade[_voice_cur] == VOICE_NO_FADE and _clock >= _voice_started + VOICE_MAX_SEC - VOICE_CUT_SEC:
		_begin_voice_fade(_voice_cur, _voice_started + VOICE_MAX_SEC - VOICE_CUT_SEC)
	for i in 2:
		if _voice_fade[i] == VOICE_NO_FADE:
			continue
		var elapsed := _clock - float(_voice_fade[i])
		if elapsed >= VOICE_CUT_SEC - 0.000001:
			_voice_players[i].stop()
			_voice_players[i].volume_db = 0.0
			_voice_fade[i] = VOICE_NO_FADE
			if i == _voice_cur:
				_voice_open = false
				_voice_owner = 0
		else:
			_voice_players[i].volume_db = linear_to_db(maxf(1.0 - elapsed / VOICE_CUT_SEC, 0.0001))


func _on_voice_finished(idx: int) -> void:
	if idx == _voice_cur and _voice_fade[idx] == VOICE_NO_FADE:
		_voice_open = false
		_voice_owner = 0


## 같은 묶음의 바로 앞 두 파일을 빼고(파일이 셋 미만이면 뺄 수 있는 만큼) 고른 칸.
func _pick_voice(bank: StringName, count: int) -> int:
	var recent: Array = _voice_recent.get(bank, [])
	var banned: Array[int] = []
	var take := mini(2, count - 1)
	for k in take:
		banned.append(int(recent[recent.size() - 1 - k]) if recent.size() > k else -1)
	var choices: Array[int] = []
	for i in count:
		if not banned.has(i):
			choices.append(i)
	var index: int = choices[_voice_rng.randi_range(0, choices.size() - 1)] if choices.size() > 1 else choices[0]
	recent.append(index)
	if recent.size() > 2:
		recent = recent.slice(recent.size() - 2)
	_voice_recent[bank] = recent
	return index


## 그 칸에 끊을 수 있는 소리가 있는가.
func slot_open(slot: StringName) -> bool:
	return _slot_open.has(slot)


## 칸이 울리는 중이면 끊고 기록한다.
func stop_slot(slot: StringName) -> void:
	_close_slot(slot, true)


## 장면이 들어설 때(6045): 앞 장면의 늦춘 소리와 칸을 멈추고 표대로 곡과 환경음을 잇는다. 같은 큐면 이어 간다.
func enter_scene(scene: StringName, place: StringName = &"") -> void:
	_sync_cache()
	_delayed.clear()
	cancel_voice()
	for slot in _slot_players.keys():
		_close_slot(slot, false)
	_fade_sting(_sting_cur)
	music.dip_target = 0.0
	ambience.dip_target = 0.0
	var row: Array = SCENE_CUES.get(scene, [])
	if row.is_empty():
		return
	var amb: StringName = row[1]
	if amb == AMB_FROM_PLACE:
		amb = place
	_enter_layer(music, row[0], true)
	_enter_layer(ambience, amb, false)


## 반복 곡을 sec초에 걸쳐 잦아들게 한다(환경음은 그대로).
func fade_music(sec: float) -> void:
	for i in 2:
		music.rate[i] = 1.0 / maxf(sec, 0.01)
	music.active = -1


## 6205: 장면 안에서 반복 곡만 바꾼다(환경음 · 짧은 곡 · 물러남은 그대로). 결투의 맞붙음 · 끝이 부른다.
func set_music(cue: StringName, sec: float) -> void:
	_sync_cache()
	_enter_layer(music, cue, true, sec)


## 짧은 곡. 나는 동안 반복 곡이 물러난다. 파일이 없으면 거짓이고 물러나지 않는다.
func sting(cue: StringName) -> bool:
	_sync_cache()
	var stream: AudioStream = _loop_stream(cue, true) if SoundKeys.STINGS.has(cue) else null
	_note({"key": cue, "bus": &"Music", "path": _loop_path(cue, true) if stream != null else "", "pitch": 1.0, "slot": &"sting"})
	if stream == null:
		return false
	_fade_sting(_sting_cur)
	_sting_cur = 1 - _sting_cur
	sting_player = _sting_players[_sting_cur]
	# 아직 잦아드는 중인 재생기를 다시 잡을 수 있으니 세기와 페이드를 "지금"으로 되돌린다.
	_sting_level[_sting_cur] = 1.0
	_sting_target[_sting_cur] = 1.0
	sting_player.volume_db = 0.0
	sting_player.stream = stream
	sting_player.play()
	var dips: Array = STING_DIPS.get(cue, [STING_DIP_DB, 0.0])
	music.dip_target = float(dips[0])
	ambience.dip_target = float(dips[1])
	return true


func _fade_sting(idx: int) -> void:
	_sting_target[idx] = 0.0
	_sting_rate[idx] = 1.0 / STING_FADE_SEC


## source 버스의 소리가 났을 때 숙임을 건다(6044). Voice는 play_voice가 부른다(A04).
func duck_from(source: StringName) -> void:
	if source == &"Signal":
		_ducks.append({"bus": &"Music", "db": DUCK_SIGNAL_DB, "t0": _clock})
		_ducks.append({"bus": &"Ambience", "db": DUCK_SIGNAL_DB, "t0": _clock})
	elif source == &"Voice":
		_ducks.append({"bus": &"Music", "db": DUCK_VOICE_DB, "t0": _clock})
	else:
		return
	_update_ducks()


func _process(delta: float) -> void:
	_clock += delta
	_fire_delayed()
	_step_voice()
	_update_ducks()
	_step_layer(music, delta)
	_step_layer(ambience, delta)
	_step_stings(delta)


func _note(entry: Dictionary) -> void:
	if record:
		history.append(entry)


## 같은 열쇠의 바로 앞 파일과 다른 칸(파일이 둘 이상일 때만 부른다).
func _pick_other(key: StringName, count: int) -> int:
	var last := int(_last_file.get(key, -1))
	if last < 0 or last >= count:
		return _rng.randi_range(0, count - 1)
	var index := _rng.randi_range(0, count - 2)
	return index + 1 if index >= last else index


func _take_pool_player() -> AudioStreamPlayer:
	for i in POOL_SIZE:
		var at := (_pool_next + i) % POOL_SIZE
		if not _pool[at].playing:
			_pool_next = (at + 1) % POOL_SIZE
			return _pool[at]
	var stolen := _pool[_pool_next]
	_pool_next = (_pool_next + 1) % POOL_SIZE
	return stolen


func _slot_player(slot: StringName) -> AudioStreamPlayer:
	if not _slot_players.has(slot):
		var player := _make_player(&"Sfx")
		player.finished.connect(_on_slot_finished.bind(slot))
		_slot_players[slot] = player
	return _slot_players[slot]


func _on_slot_finished(slot: StringName) -> void:
	_slot_open.erase(slot)


func _close_slot(slot: StringName, noted: bool) -> void:
	var player: AudioStreamPlayer = _slot_players.get(slot)
	if player != null and player.playing:
		player.stop()
	if _slot_open.has(slot):
		_slot_open.erase(slot)
		if noted:
			_note({"key": &"", "slot": slot, "stop": true})


func _fire_delayed() -> void:
	if _delayed.is_empty():
		return
	var due: Array[Dictionary] = []
	var rest: Array[Dictionary] = []
	for entry in _delayed:
		if float(entry["at"]) <= _clock:
			due.append(entry)
		else:
			rest.append(entry)
	_delayed = rest
	for entry in due:
		if entry.get("voice", false):
			play_voice(entry["bank"], entry["semitones"], true, entry["owner"])
		else:
			play(entry["key"])


func _update_ducks() -> void:
	if _ducks.is_empty() and not _duck_live:
		return
	var depth := {&"Music": 0.0, &"Ambience": 0.0}
	var keep: Array[Dictionary] = []
	var total := DUCK_ATTACK + DUCK_HOLD + DUCK_RELEASE
	for duck in _ducks:
		var elapsed := _clock - float(duck["t0"])
		if elapsed >= total:
			continue
		keep.append(duck)
		var level := 1.0
		if elapsed < DUCK_ATTACK:
			level = elapsed / DUCK_ATTACK
		elif elapsed > DUCK_ATTACK + DUCK_HOLD:
			level = 1.0 - (elapsed - DUCK_ATTACK - DUCK_HOLD) / DUCK_RELEASE
		var bus: StringName = duck["bus"]
		depth[bus] = minf(float(depth[bus]), float(duck["db"]) * level)
	_ducks = keep
	_duck_live = not keep.is_empty()
	for bus in depth:
		var idx := AudioServer.get_bus_index(bus)
		if idx >= 0 and _has_duck(idx):
			(AudioServer.get_bus_effect(idx, 0) as AudioEffectAmplify).volume_db = float(depth[bus])


# ---------------------------------------------------------------- 파일 찾기

## 캐시는 stream_overrides가 바뀌면 비운다(없는 파일의 빈 결과도 캐시라서).
func _sync_cache() -> void:
	var stamp := [stream_overrides.hash(), overrides_only].hash()
	if stamp != _overrides_hash:
		_overrides_hash = stamp
		_sfx_cache.clear()
		_loop_cache.clear()
		_voice_cache.clear()


func _exists(path: String) -> bool:
	return stream_overrides.has(path) or (not overrides_only and ResourceLoader.exists(path))


func _load_stream(path: String) -> AudioStream:
	if stream_overrides.has(path):
		return stream_overrides[path] as AudioStream
	return load(path) as AudioStream


## [{path, stream}] — `<열쇠>` · `_2` · `_3` · `_4` 각각 형식 차례(wav → ogg → mp3)의 첫 것. 없으면 빈 배열.
func _sfx_files(key: StringName) -> Array:
	if _sfx_cache.has(key):
		return _sfx_cache[key]
	var found: Array = []
	for n in range(1, SoundKeys.MAX_FILES + 1):
		for ext in SoundKeys.SFX_EXTS:
			var path := SoundKeys.sfx_path(key, ext, n)
			if _exists(path):
				var stream := _load_stream(path)
				if stream != null:
					found.append({"path": path, "stream": stream})
					break
	_sfx_cache[key] = found
	return found


## [{path, stream}] — 번호 1~VOICE_MAX_FILES 가운데 있는 것만(빈 번호는 건너뜀), 번호마다 형식 차례의 첫 것.
func _voice_files(bank: StringName) -> Array:
	if _voice_cache.has(bank):
		return _voice_cache[bank]
	var found: Array = []
	for n in range(1, SoundKeys.VOICE_MAX_FILES + 1):
		for ext in SoundKeys.SFX_EXTS:
			var path := SoundKeys.voice_path(bank, n, ext)
			if _exists(path):
				var stream := _load_stream(path)
				if stream != null:
					found.append({"path": path, "stream": stream})
					break
	_voice_cache[bank] = found
	return found


## 음악 큐(곡 · 짧은 곡)면 music_path, 환경음이면 ambience_path 차례(ogg → mp3 → wav)의 첫 파일 경로. 없으면 "".
func _loop_path(cue: StringName, is_music: bool) -> String:
	for ext in SoundKeys.MUSIC_EXTS:
		var path := SoundKeys.music_path(cue, ext) if is_music else SoundKeys.ambience_path(cue, ext)
		if _exists(path):
			return path
	return ""


func _loop_stream(cue: StringName, is_music: bool) -> AudioStream:
	var cache_key := "%s:%s" % ["m" if is_music else "a", cue]
	if _loop_cache.has(cache_key):
		return _loop_cache[cache_key]
	var path := _loop_path(cue, is_music)
	var stream: AudioStream = _load_stream(path) if path != "" else null
	_loop_cache[cache_key] = stream
	return stream


# ---------------------------------------------------------------- 음악 · 환경음

func _enter_layer(layer: Layer, cue: StringName, is_music: bool, sec: float = CROSSFADE_SEC) -> void:
	if cue == &"":
		layer.cue = &""
		_fade_layer(layer, sec)
		return
	if cue == layer.cue and layer.active >= 0:
		return
	var stream := _loop_stream(cue, is_music)
	layer.cue = cue
	_fade_layer(layer, sec)
	if stream == null:
		return
	var idx := 1 - layer.last
	layer.last = idx
	var player := layer.players[idx]
	layer.level[idx] = 0.0
	player.volume_db = MIN_DB
	player.stream = stream
	player.play()
	layer.active = idx
	layer.starts += 1


## 지금 곡을 sec초에 걸쳐 내린다(새 곡은 이 뒤에 active를 잡는다).
func _fade_layer(layer: Layer, sec: float) -> void:
	for i in 2:
		layer.rate[i] = 1.0 / maxf(sec, 0.01)
	layer.active = -1


func _step_layer(layer: Layer, delta: float) -> void:
	layer.dip = move_toward(layer.dip, layer.dip_target, absf(STING_DIP_DB) / STING_DIP_SEC * delta)
	for i in 2:
		var target := 1.0 if i == layer.active else 0.0
		layer.level[i] = move_toward(layer.level[i], target, layer.rate[i] * delta)
		var player := layer.players[i]
		if layer.level[i] <= 0.0 and target == 0.0:
			if player.playing:
				player.stop()
			player.volume_db = MIN_DB
		else:
			player.volume_db = linear_to_db(maxf(layer.level[i], 0.0001)) + layer.dip


## 반복이 꺼진 파일은 끝나면 처음부터 다시 튼다(로드한 자원은 고치지 않는다, 6045). 길이 0인 흉내 파일은 다시 틀지 않는다(프레임마다 도는 것을 막음).
func _on_layer_finished(layer: Layer, idx: int) -> void:
	if idx != layer.active:
		return
	var player := layer.players[idx]
	if player.stream == null or player.stream.get_length() <= 0.0:
		return
	player.play()


## 잦아드는 재생기만 세기를 옮긴다(지금 재생기는 목표 1이라 그대로). Godot 4의 stop()은 finished를 내지 않으니 페이드 끝의 멈춤이 물러남을 풀지 않는다.
func _step_stings(delta: float) -> void:
	for i in 2:
		if _sting_level[i] == _sting_target[i]:
			continue
		_sting_level[i] = move_toward(_sting_level[i], _sting_target[i], _sting_rate[i] * delta)
		var player: AudioStreamPlayer = _sting_players[i]
		if _sting_level[i] <= 0.0:
			if player.playing:
				player.stop()
			player.volume_db = MIN_DB
		else:
			player.volume_db = linear_to_db(_sting_level[i])


## 지금 재생기의 끝남만 물러남을 푼다(6134) — 잦아드는 옛 곡이 끝나도 새 곡의 물러남은 남는다.
func _on_sting_finished(idx: int) -> void:
	if idx != _sting_cur:
		return
	music.dip_target = 0.0
	ambience.dip_target = 0.0
