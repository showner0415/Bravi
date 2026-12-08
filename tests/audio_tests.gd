extends RefCounted
## T6041~T6045: 소리 재생기 · 버스 · 설정 칸 · 열쇠 표(계획 A03 C1, 결정 6041~6047).
## 헤드리스는 소리를 들을 수 없다: Sound.record의 history와 재생기 상태를 읽고, 파일은 stream_overrides의 무음 흉내로 건다.
## Sound는 새 인스턴스를 만들어 쓴다(자동 로드와 따로). overrides_only로 진짜 파일이 들어와도 "파일 없음"이 같다.

const SoundScript := preload("res://scripts/sound.gd")
const SettingsScript := preload("res://scripts/settings.gd")
const Store := preload("res://scripts/save_store.gd")
const TEST_PATH := "user://bravi_test_audio_settings.json"
const BIBLE_PATH := "res://docs/style/SOUND_BIBLE.md"
const AUDIO_BUSES: Array[String] = ["Master", "Music", "Ambience", "Sfx", "Voice"]
const ALL_BUSES: Array[String] = ["Master", "Signal", "Action", "Ui", "Sfx", "Voice", "Music", "Ambience"]
const SENDS := {"Signal": "Sfx", "Action": "Sfx", "Ui": "Sfx", "Sfx": "Master", "Voice": "Master", "Music": "Master", "Ambience": "Master"}
## E2 축 열쇠 넷은 H2여도 변주가 없다(6043).
const E2_KEYS: Array[StringName] = [&"duel_parry", &"duel_parry_chain", &"duel_dodge_open", &"duel_stagger"]

var _tree: SceneTree
var _made: Array[Node] = []
var _bus_states := {}


func list(tree: SceneTree) -> Array:
	_tree = tree
	return [
		{"id": "T6041", "name": "소리 버스와 숙임", "fn": t6041_buses},
		{"id": "T6042", "name": "소리 파일 찾기와 변주", "fn": t6042_files},
		{"id": "T6043", "name": "음악 · 환경음 재생기", "fn": t6043_music},
		{"id": "T6044", "name": "설정 칸이 버스 다섯에 걸림", "fn": t6044_channels},
		{"id": "T6045", "name": "소리 열쇠 표가 바이블과 같음", "fn": t6045_table},
	]


func cleanup() -> void:
	_free_made()
	_restore_buses()
	_reset_ducks()
	Store.erase(TEST_PATH)
	_tree = null


# ================================================================ 도우미

func _expect(errs: Array[String], cond: bool, msg: String) -> void:
	if not cond:
		errs.append(msg)


func _result(errs: Array[String]) -> String:
	return "OK" if errs.is_empty() else " / ".join(errs)


func _free_made() -> void:
	for node in _made:
		if is_instance_valid(node):
			node.free()
	_made.clear()


## 짧은 무음(0.1초, 16비트 8 kHz). 길이가 있어야 반복 곡의 다시 틀기가 걸린다.
func _silent() -> AudioStreamWAV:
	var wav := AudioStreamWAV.new()
	wav.format = AudioStreamWAV.FORMAT_16_BITS
	wav.mix_rate = 8000
	var data := PackedByteArray()
	data.resize(1600)
	wav.data = data
	return wav


## 트리에 붙은 새 Sound. 기록을 켜고 진짜 파일을 보지 않는다.
func _sound() -> Node:
	var s: Node = SoundScript.new()
	s.record = true
	s.overrides_only = true
	_tree.root.add_child(s)
	_made.append(s)
	return s


## key의 파일 count개(`<열쇠>` · `_2` …)를 무음 흉내로 건 Sound.
func _sound_with(key: StringName, count: int, ext: String = "wav") -> Node:
	var s := _sound()
	for n in range(1, count + 1):
		s.stream_overrides[SoundKeys.sfx_path(key, ext, n)] = _silent()
	return s


func _music_sound() -> Node:
	var s := _sound()
	for cue in SoundKeys.MUSIC_LOOPS:
		s.stream_overrides[SoundKeys.music_path(cue, "ogg")] = _silent()
	for cue in SoundKeys.STINGS:
		s.stream_overrides[SoundKeys.music_path(cue, "ogg")] = _silent()
	for place in SoundKeys.AMBIENCE_PLACES:
		s.stream_overrides[SoundKeys.ambience_path(place, "ogg")] = _silent()
	return s


func _last(s: Node) -> Dictionary:
	return s.history.back() if not s.history.is_empty() else {}


func _bus_count(bus_name: String) -> int:
	var count := 0
	for i in AudioServer.bus_count:
		if AudioServer.get_bus_name(i) == bus_name:
			count += 1
	return count


func _db(bus_name: StringName) -> float:
	return AudioServer.get_bus_volume_db(AudioServer.get_bus_index(bus_name))


func _save_buses() -> void:
	_bus_states.clear()
	for bus_name in AUDIO_BUSES:
		var bus := AudioServer.get_bus_index(bus_name)
		if bus >= 0:
			_bus_states[bus_name] = [AudioServer.get_bus_volume_db(bus), AudioServer.is_bus_mute(bus)]


func _restore_buses() -> void:
	for bus_name in _bus_states:
		var bus := AudioServer.get_bus_index(bus_name)
		if bus >= 0:
			AudioServer.set_bus_volume_db(bus, float(_bus_states[bus_name][0]))
			AudioServer.set_bus_mute(bus, bool(_bus_states[bus_name][1]))
	_bus_states.clear()


## 시험이 숙임을 남기지 않게(Duck 효과는 버스에 붙어 다른 시험과 나눠 쓴다).
func _reset_ducks() -> void:
	for bus_name in SoundScript.DUCKED_BUSES:
		var bus := AudioServer.get_bus_index(bus_name)
		if bus >= 0 and AudioServer.get_bus_effect_count(bus) > 0:
			var effect := AudioServer.get_bus_effect(bus, 0) as AudioEffectAmplify
			if effect != null:
				effect.volume_db = 0.0


# ================================================================ T6041

func t6041_buses() -> String:
	var errs: Array[String] = []
	SoundScript.ensure_buses()
	var count_before := AudioServer.bus_count
	SoundScript.ensure_buses()
	_expect(errs, AudioServer.bus_count == count_before, "[1] ensure_buses를 다시 불렀더니 버스가 %d → %d" % [count_before, AudioServer.bus_count])
	for bus_name in ALL_BUSES:
		_expect(errs, _bus_count(bus_name) == 1, "[1] 버스 %s가 %d개 (기대 1)" % [bus_name, _bus_count(bus_name)])
	for bus_name in SENDS:
		var idx := AudioServer.get_bus_index(bus_name)
		_expect(errs, idx >= 0 and String(AudioServer.get_bus_send(idx)) == SENDS[bus_name], "[1] %s의 보내는 곳이 '%s' (기대 %s)" % [bus_name, str(AudioServer.get_bus_send(idx)) if idx >= 0 else "없음", SENDS[bus_name]])
	for bus_name in ["Music", "Ambience"]:
		var idx := AudioServer.get_bus_index(bus_name)
		var first: AudioEffect = AudioServer.get_bus_effect(idx, 0) if AudioServer.get_bus_effect_count(idx) > 0 else null
		_expect(errs, first is AudioEffectAmplify and first.resource_name == "Duck", "[1] %s의 0번 효과가 Duck이 아님" % bus_name)
		_expect(errs, absf(SoundScript.duck_db(bus_name)) <= 0.001, "[1] 처음 %s의 숙임 %.2f dB (기대 0)" % [bus_name, SoundScript.duck_db(bus_name)])

	# 숙임: 파일이 있는 H1은 Music · Ambience를 -6 dB로, 머묾 0.15 + 돌아옴 0.4초 뒤 0으로.
	var s := _sound_with(&"duel_tell", 1)
	_expect(errs, s.play(&"duel_tell"), "[2] 파일이 있는 duel_tell이 거짓")
	s._process(0.02)
	_expect(errs, absf(SoundScript.duck_db(&"Music") + 6.0) <= 0.01 and absf(SoundScript.duck_db(&"Ambience") + 6.0) <= 0.01,
		"[2] 낸 뒤 숙임 Music %.2f·Ambience %.2f dB (기대 -6)" % [SoundScript.duck_db(&"Music"), SoundScript.duck_db(&"Ambience")])
	s._process(0.15)
	_expect(errs, SoundScript.duck_db(&"Music") < -5.0, "[2] 머문 뒤 0.17초에 이미 풀림 %.2f dB" % SoundScript.duck_db(&"Music"))
	s._process(0.4)
	_expect(errs, absf(SoundScript.duck_db(&"Music")) <= 0.001 and absf(SoundScript.duck_db(&"Ambience")) <= 0.001,
		"[2] 0.57초 뒤에도 숙임 Music %.2f·Ambience %.2f dB (기대 0)" % [SoundScript.duck_db(&"Music"), SoundScript.duck_db(&"Ambience")])

	# Voice는 Music만 -4 dB.
	s.duck_from(&"Voice")
	s._process(0.02)
	_expect(errs, absf(SoundScript.duck_db(&"Music") + 4.0) <= 0.01 and absf(SoundScript.duck_db(&"Ambience")) <= 0.001,
		"[3] Voice 숙임 Music %.2f·Ambience %.2f dB (기대 -4·0)" % [SoundScript.duck_db(&"Music"), SoundScript.duck_db(&"Ambience")])
	s._process(0.6)
	_expect(errs, absf(SoundScript.duck_db(&"Music")) <= 0.001, "[3] Voice 숙임이 풀리지 않음 %.2f dB" % SoundScript.duck_db(&"Music"))

	# 파일이 없는 H1은 숙이지 않는다. 숙이지 말라고 부른 소리(미리 듣기)도 마찬가지.
	var empty := _sound()
	_expect(errs, not empty.play(&"duel_tell"), "[4] 파일 없는 duel_tell이 참")
	empty._process(0.02)
	_expect(errs, absf(SoundScript.duck_db(&"Music")) <= 0.001, "[4] 파일이 없는데 숙임 %.2f dB" % SoundScript.duck_db(&"Music"))
	_expect(errs, s.play(&"duel_tell", &"", false), "[4] 숙임 끈 duel_tell이 거짓")
	s._process(0.02)
	_expect(errs, absf(SoundScript.duck_db(&"Music")) <= 0.001, "[4] 숙임을 껐는데 숙임 %.2f dB" % SoundScript.duck_db(&"Music"))
	_free_made()
	_reset_ducks()
	return _result(errs)


# ================================================================ T6042

func t6042_files() -> String:
	var errs: Array[String] = []
	# 없는 열쇠 · 없는 파일은 조용히 거짓.
	var s := _sound()
	_expect(errs, not s.play(&"duel_tell") and _last(s).get("path", "x") == "" and s.history.size() == 1, "[1] 파일 없는 열쇠가 거짓이 아니거나 기록의 path가 빈 글이 아님: %s" % str(s.history))
	_expect(errs, not s.play(&"not_a_key"), "[1] 표에 없는 열쇠가 참")

	# 형식 차례: wav가 없고 ogg만 있으면 ogg, 둘 다 있으면 wav.
	var ogg_only := _sound()
	var ogg_path := SoundKeys.sfx_path(&"duel_tell", "ogg")
	ogg_only.stream_overrides[ogg_path] = _silent()
	_expect(errs, ogg_only.play(&"duel_tell") and _last(ogg_only)["path"] == ogg_path, "[2] ogg만 있을 때 고른 파일 %s (기대 %s)" % [str(_last(ogg_only).get("path")), ogg_path])
	var both := _sound()
	both.stream_overrides[ogg_path] = _silent()
	both.stream_overrides[SoundKeys.sfx_path(&"duel_tell", "wav")] = _silent()
	_expect(errs, both.play(&"duel_tell") and _last(both)["path"] == SoundKeys.sfx_path(&"duel_tell", "wav"), "[2] wav · ogg가 함께 있을 때 wav가 아님: %s" % str(_last(both).get("path")))

	# H2 파일 변주: 셋 다 나오고 연달아 같은 것 0, 높이 1.0.
	var whiff := _sound_with(&"duel_whiff", 3)
	var seen := {}
	var repeats := 0
	var bent := 0
	var previous := ""
	for i in 100:
		whiff.play(&"duel_whiff")
		var entry := _last(whiff)
		seen[entry["path"]] = true
		if entry["path"] == previous:
			repeats += 1
		previous = entry["path"]
		if absf(float(entry["pitch"]) - 1.0) > 0.000001:
			bent += 1
	_expect(errs, seen.size() == 3, "[3] duel_whiff 100번에 나온 파일 %d가지 (기대 3)" % seen.size())
	_expect(errs, repeats == 0, "[3] duel_whiff가 연달아 같은 파일을 %d번 고름" % repeats)
	_expect(errs, bent == 0, "[3] H2 duel_whiff의 높이가 흔들림 (%d번)" % bent)

	# H5: 높이 흔들기 ±0.4반음, 1.0만은 아님.
	var button := _sound_with(&"ui_button", 1)
	var low := pow(2.0, -SoundKeys.PITCH_SEMITONES / 12.0) - 0.000001
	var high := pow(2.0, SoundKeys.PITCH_SEMITONES / 12.0) + 0.000001
	var outside := 0
	var moved := 0
	for i in 40:
		button.play(&"ui_button")
		var pitch := float(_last(button)["pitch"])
		if pitch < low or pitch > high:
			outside += 1
		if absf(pitch - 1.0) > 0.000001:
			moved += 1
	_expect(errs, outside == 0 and moved > 0, "[4] ui_button 높이: 범위 밖 %d번, 1.0이 아닌 것 %d번 (기대 0·1 이상)" % [outside, moved])

	# H1과 E2 축은 파일이 둘이어도 첫 파일 · 높이 1.0.
	for key in [&"duel_tell", &"duel_parry"]:
		var fixed := _sound_with(key, 2)
		var wrong := 0
		for i in 20:
			fixed.play(key)
			var entry := _last(fixed)
			if entry["path"] != SoundKeys.sfx_path(key) or absf(float(entry["pitch"]) - 1.0) > 0.000001:
				wrong += 1
		_expect(errs, wrong == 0, "[5] %s가 첫 파일 · 높이 1.0이 아닌 적이 %d번" % [key, wrong])

	# 칸: 울리는 중에 끊으면 stop 줄 하나, 다시 끊으면 더 없음.
	var slotted := _sound_with(&"duel_swing_cut", 1)
	slotted.play(&"duel_swing_cut", &"my_swing")
	_expect(errs, slotted.slot_open(&"my_swing"), "[6] 칸에 건 소리 뒤 slot_open이 거짓")
	slotted.stop_slot(&"my_swing")
	var stops := 0
	for entry in slotted.history:
		if entry.get("stop", false):
			stops += 1
	_expect(errs, stops == 1 and not slotted.slot_open(&"my_swing"), "[6] stop_slot 뒤 stop 줄 %d개 · slot_open %s (기대 1 · 거짓)" % [stops, str(slotted.slot_open(&"my_swing"))])
	slotted.stop_slot(&"my_swing")
	_expect(errs, slotted.history.size() == 2, "[6] 이미 끊은 칸을 다시 끊었더니 기록이 %d줄 (기대 2)" % slotted.history.size())
	_free_made()
	return _result(errs)


# ================================================================ T6043

func t6043_music() -> String:
	var errs: Array[String] = []
	# 장면 표.
	var rows := [
		[&"title", &"", &"mus_title", &""],
		[&"select", &"", &"mus_counter", &"counter"],
		[&"counter", &"", &"mus_counter", &"counter"],
		[&"duel", &"alley", &"mus_duel", &"alley"],
		[&"duel", &"", &"mus_duel", &""],
		[&"settlement", &"", &"", &"counter"],
		[&"closing", &"", &"mus_closing", &"counter"],
	]
	for row in rows:
		var table := _music_sound()
		table.enter_scene(row[0], row[1])
		_expect(errs, table.music.cue == row[2] and (table.music.active >= 0) == (row[2] != &""), "[1] %s의 반복 곡 %s·active %d (기대 %s)" % [row[0], table.music.cue, table.music.active, row[2]])
		_expect(errs, table.ambience.cue == row[3] and (table.ambience.active >= 0) == (row[3] != &""), "[1] %s(%s)의 환경음 %s·active %d (기대 %s)" % [row[0], row[1], table.ambience.cue, table.ambience.active, row[3]])

	# 같은 큐로 다시 들어가면 새로 틀지 않는다.
	var s := _music_sound()
	s.enter_scene(&"select")
	var music_starts: int = s.music.starts
	var ambience_starts: int = s.ambience.starts
	s._process(0.5)
	s.enter_scene(&"counter")
	_expect(errs, s.music.starts == music_starts and s.ambience.starts == ambience_starts, "[2] 같은 큐로 다시 들어갔더니 새로 틂 (곡 %d→%d · 환경음 %d→%d)" % [music_starts, s.music.starts, ambience_starts, s.ambience.starts])
	s._process(0.5)

	# 다른 큐면 1.0초 교차.
	var old: int = s.music.active
	s.enter_scene(&"closing")
	var fresh: int = s.music.active
	_expect(errs, fresh >= 0 and fresh != old, "[3] 다른 큐인데 같은 재생기를 씀 (%d → %d)" % [old, fresh])
	s._process(0.5)
	_expect(errs, absf(float(s.music.level[old]) - 0.5) <= 0.01 and absf(float(s.music.level[fresh]) - 0.5) <= 0.01, "[3] 0.5초 뒤 옛 %.2f·새 %.2f (기대 0.5 · 0.5)" % [s.music.level[old], s.music.level[fresh]])
	s._process(0.5)
	_expect(errs, float(s.music.level[old]) <= 0.001 and absf(float(s.music.level[fresh]) - 1.0) <= 0.001, "[3] 1.0초 뒤 옛 %.2f·새 %.2f (기대 0 · 1)" % [s.music.level[old], s.music.level[fresh]])
	_expect(errs, not s.music.players[old].playing, "[3] 교차가 끝난 옛 재생기가 아직 울림")

	# fade_music(2.0): 반복 곡만 멈추고 환경음은 그대로. 같은 큐로 다시 들어가면(다시 하기) 다시 난다.
	var amb_level := float(s.ambience.level[s.ambience.active])
	s.fade_music(2.0)
	s._process(1.0)
	_expect(errs, absf(float(s.music.level[fresh]) - 0.5) <= 0.01, "[4] 잦아드는 1초 뒤 세기 %.2f (기대 0.5)" % s.music.level[fresh])
	s._process(1.0)
	_expect(errs, s.music.active == -1 and not s.music.players[fresh].playing, "[4] 2초 뒤 반복 곡이 멈추지 않음")
	_expect(errs, s.ambience.active >= 0 and absf(float(s.ambience.level[s.ambience.active]) - amb_level) <= 0.001, "[4] 환경음이 달라짐")
	var before_restart: int = s.music.starts
	var amb_before: int = s.ambience.starts
	s.enter_scene(&"closing")
	_expect(errs, s.music.starts == before_restart + 1 and s.music.active >= 0 and s.ambience.starts == amb_before, "[4] 잦아든 뒤 같은 큐로 들어갔는데 곡 %d→%d · 환경음 %d→%d" % [before_restart, s.music.starts, amb_before, s.ambience.starts])
	s._process(1.0)

	# 짧은 곡 동안 반복 곡이 -10 dB로 물러났다 돌아온다.
	_expect(errs, s.sting(&"sting_settle_full"), "[5] 파일 있는 짧은 곡이 거짓")
	_expect(errs, _last(s).get("key") == &"sting_settle_full" and str(_last(s).get("path", "")).ends_with(".ogg"), "[5] 짧은 곡의 기록이 다름: %s" % str(_last(s)))
	s._process(0.3)
	var carrier: AudioStreamPlayer = s.music.players[s.music.active]
	_expect(errs, absf(carrier.volume_db + 10.0) <= 0.1, "[5] 짧은 곡 동안 반복 곡 %.2f dB (기대 -10)" % carrier.volume_db)
	s.sting_player.finished.emit()
	s._process(0.3)
	_expect(errs, absf(carrier.volume_db) <= 0.1, "[5] 짧은 곡이 끝난 뒤 반복 곡 %.2f dB (기대 0)" % carrier.volume_db)
	var none := _sound()
	_expect(errs, not none.sting(&"sting_chapter") and none.music.dip_target == 0.0, "[5] 파일 없는 짧은 곡이 거짓이 아니거나 반복 곡이 물러남")
	_expect(errs, not s.sting(&"mus_title"), "[5] 짧은 곡 목록에 없는 큐가 참")

	# 반복이 꺼진 파일은 finished에서 처음부터 다시 난다.
	carrier.stop()
	_expect(errs, not carrier.playing, "[6] stop 뒤에도 울림(시험 준비)")
	carrier.finished.emit()
	_expect(errs, carrier.playing, "[6] 반복이 꺼진 파일이 finished 뒤 다시 나지 않음")

	# 장면에 들어서면 늦춘 소리와 칸을 지운다.
	var scene := _music_sound()
	scene.stream_overrides[SoundKeys.sfx_path(&"ui_button")] = _silent()
	scene.play_after(5.0, &"ui_button")
	scene.play(&"ui_button", &"held")
	_expect(errs, scene.delayed_count() == 1 and scene.slot_open(&"held"), "[7] 준비: 예약 %d·칸 %s" % [scene.delayed_count(), str(scene.slot_open(&"held"))])
	scene.enter_scene(&"title")
	_expect(errs, scene.delayed_count() == 0 and not scene.slot_open(&"held"), "[7] enter_scene 뒤 예약 %d·칸 %s (기대 0·거짓)" % [scene.delayed_count(), str(scene.slot_open(&"held"))])
	# 늦춘 소리는 때가 되면 난다.
	var later := _sound_with(&"ui_page", 1)
	later.play_after(0.5, &"ui_page")
	later._process(0.4)
	_expect(errs, later.history.is_empty(), "[7] 0.4초에 이미 난 늦춘 소리")
	later._process(0.2)
	_expect(errs, later.history.size() == 1 and later.history[0]["key"] == &"ui_page" and later.delayed_count() == 0, "[7] 0.6초에 늦춘 소리가 안 남: %s" % str(later.history))
	_free_made()
	_reset_ducks()
	return _result(errs)


# ================================================================ T6044

func t6044_channels() -> String:
	var errs: Array[String] = []
	_save_buses()
	Store.erase(TEST_PATH)
	var settings: Node = SettingsScript.new()
	settings.path = TEST_PATH
	_tree.root.add_child(settings)
	_made.append(settings)
	settings.set_channel(&"master", 40)
	settings.set_channel(&"music", 60)
	settings.set_channel(&"sfx", 20)
	settings.set_channel(&"voice", 80)
	var want := {
		&"Master": 40, &"Music": 60, &"Ambience": 60, &"Sfx": 20, &"Voice": 80,
	}
	for bus_name in want:
		var expected := linear_to_db(pow(float(want[bus_name]) / 100.0, 2.0))
		_expect(errs, absf(_db(bus_name) - expected) <= 0.01, "[1] %s %.2f dB (기대 %.2f)" % [bus_name, _db(bus_name), expected])
	_expect(errs, absf(_db(&"Master") - linear_to_db(0.16)) <= 0.01, "[1] 전체 40이 linear_to_db(0.16)이 아님: %.2f" % _db(&"Master"))
	_expect(errs, absf(SettingsScript.curve_db(50) - linear_to_db(0.25)) <= 0.001 and SettingsScript.curve_db(0) <= -80.0, "[1] 곡선: 50 → %.2f dB · 0 → %.2f dB" % [SettingsScript.curve_db(50), SettingsScript.curve_db(0)])
	settings.set_muted(true)
	var muted_ok := AudioServer.is_bus_mute(AudioServer.get_bus_index("Master"))
	for bus_name in ["Music", "Ambience", "Sfx", "Voice"]:
		muted_ok = muted_ok and not AudioServer.is_bus_mute(AudioServer.get_bus_index(bus_name))
	_expect(errs, muted_ok, "[2] 음소거가 Master에만 걸려야 함")
	settings.set_channel(&"sfx", 0)
	_expect(errs, _db(&"Sfx") <= -80.0, "[3] 효과음 0의 버스 %.2f dB (기대 -80 이하)" % _db(&"Sfx"))
	settings.set_channel(&"unknown", 50)
	_expect(errs, settings.master == 40, "[3] 모르는 칸이 값을 바꿈")
	_free_made()
	_restore_buses()
	Store.erase(TEST_PATH)
	return _result(errs)


# ================================================================ T6045

func t6045_table() -> String:
	var errs: Array[String] = []
	_expect(errs, SoundKeys.KEYS.size() == 56, "[1] 열쇠가 %d개 (기대 56)" % SoundKeys.KEYS.size())
	_expect(errs, SoundKeys.MUSIC_LOOPS.size() == 4 and SoundKeys.STINGS.size() == 5 and SoundKeys.AMBIENCE_PLACES.size() == 4, "[1] 곡 %d · 짧은 곡 %d · 환경음 %d (기대 4 · 5 · 4)" % [SoundKeys.MUSIC_LOOPS.size(), SoundKeys.STINGS.size(), SoundKeys.AMBIENCE_PLACES.size()])
	_expect(errs, SoundKeys.sfx_path(&"duel_tell", "wav", 2).ends_with("/duel_tell_2.wav") and SoundKeys.sfx_path(&"duel_tell").ends_with("/duel_tell.wav"), "[1] sfx_path가 `<열쇠>`·`<열쇠>_2` 꼴이 아님")

	# 이름 규칙(9.5절 머리말)과 버스 · 변주.
	var prefixes := ["duel_", "counter_", "settle_", "closing_", "shop_", "ui_"]
	var buses := {1: &"Signal", 2: &"Signal", 3: &"Action", 5: &"Ui"}
	for key in SoundKeys.KEYS:
		var named := false
		for prefix in prefixes:
			named = named or String(key).begins_with(prefix)
		_expect(errs, named, "[2] %s가 머리말 규칙(duel_ · counter_ · settle_ · closing_ · shop_ · ui_)에 없음" % key)
		var slot := SoundKeys.slot_of(key)
		_expect(errs, buses.has(slot) and SoundKeys.bus_of(key) == buses[slot], "[2] %s의 칸 %d · 버스 %s가 위계와 맞지 않음" % [key, slot, SoundKeys.bus_of(key)])
		var want := SoundKeys.Variation.FILES_PITCH
		if slot == 1 or E2_KEYS.has(key):
			want = SoundKeys.Variation.NONE
		elif slot == 2:
			want = SoundKeys.Variation.FILES
		_expect(errs, SoundKeys.variation_of(key) == want, "[2] %s의 변주 %d (기대 %d)" % [key, SoundKeys.variation_of(key), want])

	# 바이블 10.1 표: 열쇠 집합과 위계 칸.
	var text := FileAccess.get_file_as_string(BIBLE_PATH)
	_expect(errs, text != "", "[3] 바이블을 읽지 못함: %s" % BIBLE_PATH)
	var row_re := RegEx.new()
	row_re.compile("^\\|\\s*\\d+\\s*\\|\\s*`([a-z0-9_]+)`\\s*\\|")
	var slot_re := RegEx.new()
	slot_re.compile("\\|\\s*H(\\d)\\s")
	var found := {}
	for line in text.split("\n"):
		var m := row_re.search(line)
		if m == null:
			continue
		var key := StringName(m.get_string(1))
		var s_match := slot_re.search(line)
		found[key] = int(s_match.get_string(1)) if s_match != null else 0
	_expect(errs, found.size() == 56, "[3] 바이블 표의 열쇠 %d개 (기대 56)" % found.size())
	for key in found:
		_expect(errs, SoundKeys.KEYS.has(key), "[3] 바이블에 있고 SoundKeys에 없는 열쇠: %s" % key)
		if SoundKeys.KEYS.has(key):
			_expect(errs, SoundKeys.slot_of(key) == int(found[key]), "[3] %s의 칸 %d (바이블 H%d)" % [key, SoundKeys.slot_of(key), found[key]])
	for key in SoundKeys.KEYS:
		_expect(errs, found.has(key), "[3] SoundKeys에 있고 바이블에 없는 열쇠: %s" % key)
	return _result(errs)
