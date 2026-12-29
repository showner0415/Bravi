extends RefCounted
## T6041~T6045: 소리 재생기 · 버스 · 설정 칸 · 열쇠 표(계획 A03 C1, 결정 6041~6047). T6131 · T6132(A05 C1, 6133 · 6134). T6130 · T6133 · T6134(A05 C2, 6132 · 6135). T6170~T6173(A07 C2, 6201~6209).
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
const Bot := preload("res://tests/duel_bots.gd")
const DT := preload("res://scripts/duel/duel_types.gd")
const RULES_PATH := "res://data/duel_rules.tres"
const WEAPON_PATH := "res://data/weapons/rapier.tres"
const OPPONENT_DIR := "res://data/opponents/"
const ATTACK_DIR := "res://data/attacks/"
const Session := preload("res://scripts/game_session.gd")
const DELTA := 1.0 / 60.0
## 걸음 하나의 시각 오차(초): 예약은 코어 시각이 처음 넘긴 tick에 난다.
const TICK_EPS := 0.000001
const GAME_SECONDS := 90.0
## 부록 A의 "예약 · 장면" 출처 — key_of가 아니라 DuelSounds의 예약(6049 · 6050)과 장면 순간(6051)에서 나는 열쇠.
const SCHEDULED_KEYS: Array[StringName] = [&"duel_opp_swing", &"duel_swing_thrust", &"duel_swing_cut", &"duel_begin", &"duel_disarm"]
const OPEN_KEYS: Array[StringName] = [&"duel_block", &"duel_parry", &"duel_dodge_open"]

var _tree: SceneTree
var _made: Array[Node] = []
var _bus_states := {}
var _auto: Node
var _auto_saved: Array = []


## 점수를 고정해 돌려주는 조건(T6048의 날).
class FixedScore extends CommissionCondition:
	var score := 0

	func describe() -> String:
		return "고정 %d" % score

	func evaluate(_record: DuelRecord) -> int:
		return score

	func explain(_record: DuelRecord) -> Array[String]:
		var lines: Array[String] = []
		return lines


func list(tree: SceneTree) -> Array:
	_tree = tree
	return [
		{"id": "T6041", "name": "소리 버스와 숙임", "fn": t6041_buses},
		{"id": "T6042", "name": "소리 파일 찾기와 변주", "fn": t6042_files},
		{"id": "T6043", "name": "음악 · 환경음 재생기", "fn": t6043_music},
		{"id": "T6044", "name": "설정 칸이 버스 다섯에 걸림", "fn": t6044_channels},
		{"id": "T6045", "name": "소리 열쇠 표가 바이블과 같음", "fn": t6045_table},
		{"id": "T6131", "name": "짧은 곡의 물러남 표(막 · 장 · 정산) — 두 층 · 속도 · 파일 없음", "fn": t6131_sting_dips},
		{"id": "T6132", "name": "짧은 곡 재생기 둘 · 장면 넘김의 잦아듦 · 끝남은 지금 재생기만", "fn": t6132_sting_players},
		{"id": "T6130", "name": "폐점의 큐 고르기(story_sting): 막의 첫 장은 sting_act, 그 밖은 장 · 없음", "fn": t6130_story_sting},
		{"id": "T6133", "name": "무대 환경음 칸(ambience) · place_of", "fn": t6133_stage_ambience},
		{"id": "T6134", "name": "폐점의 막: 쪽 · 막의 곡 · 장부 때", "fn": t6134_closing_act},
		{"id": "T6046", "name": "결투 사건 → 열쇠 표 · 처리 목록 · 도달 · 예비 표지 겹침", "fn": t6046_duel_keys},
		{"id": "T6047", "name": "결투 소리의 정직함(봇 14판): 열림 소리 · 때 · 끊김 · 판정 기록 그대로", "fn": t6047_honest},
		{"id": "T6048", "name": "결투 밖의 소리: 카운터 · 정산 · 폐점 · 쪽 · 판의 열쇠와 차례", "fn": t6048_outside_duel},
		{"id": "T6049", "name": "효과음 WAV 가져오기 설정(6056)", "fn": t6049_wav_import},
		{"id": "T6170", "name": "장면 안의 곡 바꾸기 · 의뢰의 곡 칸 읽기(6201 · 6205 · 6206)", "fn": t6170_set_music},
		{"id": "T6171", "name": "결투의 곡 때: 맞붙음 · 끝 · 다시 하기(6202~6204 · 6208)", "fn": t6171_duel_music_timing},
		{"id": "T6172", "name": "맞붙음과 읽기의 시간(봇 14판, 6202 · 6203)", "fn": t6172_engage_time},
		{"id": "T6173", "name": "의뢰의 곡 칸: 예외 열아홉 · 나머지 빈 칸 · 곡 파일(6201 · 6209)", "fn": t6173_commission_music_slots},
	]


func cleanup() -> void:
	_unhook_autoload()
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
		[&"duel", &"alley", &"mus_duel_frame", &"alley"],
		[&"duel", &"", &"mus_duel_frame", &""],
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


# ================================================================ T6131 · T6132 (A05)

## 막의 장면 앞에 선 짧은 곡: 곡 · 환경음의 지금 재생기가 목표 dB에 닿았는지(6133).
func _dips_of(s: Node) -> Array[float]:
	var m: AudioStreamPlayer = s.music.players[s.music.active]
	var a: AudioStreamPlayer = s.ambience.players[s.ambience.active]
	return [m.volume_db, a.volume_db]


func t6131_sting_dips() -> String:
	var errs: Array[String] = []
	var cases := [[&"sting_act", -24.0, -6.0], [&"sting_chapter", -10.0, 0.0], [&"sting_settle_part", -10.0, 0.0]]
	for row in cases:
		var s := _music_sound()
		s.enter_scene(&"closing")
		s._process(1.1)
		_expect(errs, s.sting(row[0]), "[1] %s가 거짓" % row[0])
		s._process(1.0)
		var dips := _dips_of(s)
		_expect(errs, absf(dips[0] - float(row[1])) <= 0.1, "[1] %s 곡 %.2f dB (기대 %.0f)" % [row[0], dips[0], row[1]])
		_expect(errs, absf(dips[1] - float(row[2])) <= 0.1, "[1] %s 환경음 %.2f dB (기대 %.0f)" % [row[0], dips[1], row[2]])
		s.sting_player.finished.emit()
		s._process(1.0)
		dips = _dips_of(s)
		_expect(errs, absf(dips[0]) <= 0.1 and absf(dips[1]) <= 0.1, "[2] %s 끝난 뒤 곡 %.2f · 환경음 %.2f (기대 0 · 0)" % [row[0], dips[0], dips[1]])
	# 속도는 지금과 같다(33 dB/초): 0.3초에 -10.
	var fast := _music_sound()
	fast.enter_scene(&"closing")
	fast._process(1.1)
	fast.sting(&"sting_act")
	fast._process(0.3)
	var at03 := _dips_of(fast)
	_expect(errs, absf(at03[0] + 10.0) <= 0.2, "[3] 0.3초 뒤 곡 %.2f dB (기대 -10)" % at03[0])
	# 파일 없음: 물러나지 않고 기록 한 줄.
	var bare := _sound()
	bare.stream_overrides[SoundKeys.music_path(&"mus_closing", "ogg")] = _silent()
	bare.stream_overrides[SoundKeys.ambience_path(&"counter", "ogg")] = _silent()
	bare.enter_scene(&"closing")
	_expect(errs, not bare.sting(&"sting_act"), "[4] 파일 없는 막의 곡이 참")
	_expect(errs, bare.music.dip_target == 0.0 and bare.ambience.dip_target == 0.0, "[4] 파일 없는데 물러남 %.1f · %.1f" % [bare.music.dip_target, bare.ambience.dip_target])
	var last := _last(bare)
	_expect(errs, last.get("key") == &"sting_act" and str(last.get("path", "x")) == "", "[4] 기록이 다름: %s" % str(last))
	_free_made()
	_reset_ducks()
	return _result(errs)


func t6132_sting_players() -> String:
	var errs: Array[String] = []
	# ① 장면 넘김은 울리던 짧은 곡을 0.5초에 잦아들게 하고 물러남을 푼다.
	var s := _music_sound()
	s.enter_scene(&"settlement")
	_expect(errs, s.sting(&"sting_settle_full"), "[1] 정산의 짧은 곡이 거짓")
	var a: AudioStreamPlayer = s.sting_player
	s._process(0.3)
	s.enter_scene(&"closing")
	_expect(errs, s.music.dip_target == 0.0 and s.ambience.dip_target == 0.0, "[1] 넘긴 뒤 물러남 목표 %.1f · %.1f (기대 0)" % [s.music.dip_target, s.ambience.dip_target])
	s._process(0.25)
	_expect(errs, absf(db_to_linear(a.volume_db) - 0.5) <= 0.05, "[1] 0.25초 뒤 세기 %.2f (기대 0.5)" % db_to_linear(a.volume_db))
	s._process(0.3)
	_expect(errs, not a.playing or a.volume_db <= SoundScript.MIN_DB + 0.1, "[1] 0.55초 뒤에도 옛 짧은 곡이 울림 (%.1f dB)" % a.volume_db)
	# ② 넘김 바로 뒤 짧은 곡은 다른 재생기에서 선다.
	var s2 := _music_sound()
	s2.enter_scene(&"settlement")
	s2.sting(&"sting_settle_full")
	var a2: AudioStreamPlayer = s2.sting_player
	s2._process(0.3)
	s2.enter_scene(&"closing")
	_expect(errs, s2.sting(&"sting_chapter"), "[2] 장의 곡이 거짓")
	var b2: AudioStreamPlayer = s2.sting_player
	_expect(errs, b2 != a2 and absf(b2.volume_db) <= 0.1, "[2] 새 재생기 다름 %s · %.2f dB (기대 다름 · 0)" % [str(b2 != a2), b2.volume_db])
	_expect(errs, s2.music.dip_target == -10.0, "[2] 곡 목표 %.1f (기대 -10)" % s2.music.dip_target)
	# ③ 장면 넘김 없이 이어 건 짧은 곡: 앞 재생기의 끝남은 물러남을 풀지 않는다.
	var s3 := _music_sound()
	s3.enter_scene(&"closing")
	s3._process(1.1)
	var mark: int = s3.history.size()
	s3.sting(&"sting_chapter")
	var a3: AudioStreamPlayer = s3.sting_player
	s3.sting(&"sting_act")
	var b3: AudioStreamPlayer = s3.sting_player
	_expect(errs, b3 != a3, "[3] 두 짧은 곡이 같은 재생기")
	s3._process(1.0)
	_expect(errs, not a3.playing or a3.volume_db <= SoundScript.MIN_DB + 0.1, "[3] 앞 재생기가 잦아들지 않음 (%.1f dB)" % a3.volume_db)
	var carrier: AudioStreamPlayer = s3.music.players[s3.music.active]
	var amb: AudioStreamPlayer = s3.ambience.players[s3.ambience.active]
	a3.finished.emit()
	s3._process(1.0)
	_expect(errs, absf(carrier.volume_db + 24.0) <= 0.1 and absf(amb.volume_db + 6.0) <= 0.1, "[3] 앞 재생기가 끝나자 물러남이 풀림 %.2f · %.2f" % [carrier.volume_db, amb.volume_db])
	b3.finished.emit()
	s3._process(1.0)
	_expect(errs, absf(carrier.volume_db) <= 0.1 and absf(amb.volume_db) <= 0.1, "[3] 지금 재생기가 끝났는데 물러남이 남음 %.2f · %.2f" % [carrier.volume_db, amb.volume_db])
	# ④ 짧은 곡 줄은 부를 때마다 하나, 잦아듦은 줄을 남기지 않는다.
	var sting_lines := 0
	var extra_lines := 0
	for i in range(mark, s3.history.size()):
		var entry: Dictionary = s3.history[i]
		if entry.get("slot") == &"sting":
			sting_lines += 1
		elif entry.get("key") == &"sting_chapter" or entry.get("key") == &"sting_act":
			extra_lines += 1
	_expect(errs, sting_lines == 2 and extra_lines == 0, "[4] 짧은 곡 줄 %d(기대 2) · 군더더기 %d" % [sting_lines, extra_lines])
	# ⑤ 잦아드는 중인 재생기를 다시 잡으면 세기가 1로 돌아와 멈추지 않는다.
	var s4 := _music_sound()
	s4.enter_scene(&"closing")
	s4._process(1.1)
	s4.sting(&"sting_chapter")
	var p1: AudioStreamPlayer = s4.sting_player
	s4.enter_scene(&"closing")
	s4._process(0.2)
	s4.sting(&"sting_chapter")
	s4.sting(&"sting_settle_part")
	_expect(errs, s4.sting_player == p1, "[5] 준비: 같은 재생기를 다시 잡지 않음")
	s4._process(0.1)
	_expect(errs, absf(p1.volume_db) <= 0.1 and p1.playing, "[5] 다시 잡은 재생기 %.2f dB · playing %s (기대 0 · 참)" % [p1.volume_db, str(p1.playing)])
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
	_expect(errs, SoundKeys.MUSIC_LOOPS.size() == 7 and SoundKeys.STINGS.size() == 5 and SoundKeys.AMBIENCE_PLACES.size() == 4, "[1] 곡 %d · 짧은 곡 %d · 환경음 %d (기대 7 · 5 · 4)" % [SoundKeys.MUSIC_LOOPS.size(), SoundKeys.STINGS.size(), SoundKeys.AMBIENCE_PLACES.size()])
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


# ================================================================ T6130 · T6133 · T6134 (A05 C2)

## 막을 쓰는 장 다섯(6135): c1 · c2는 1막, c3 · c4는 2막, c5는 3막.
func _act_chapters() -> Array:
	var out: Array = []
	var acts: Array[int] = [1, 1, 2, 2, 3]
	for i in acts.size():
		var chapter := StoryChapter.new()
		chapter.id = StringName("c%d" % (i + 1))
		chapter.act = acts[i]
		out.append(chapter)
	return out


func t6130_story_sting() -> String:
	var errs: Array[String] = []
	var chapters := _act_chapters()
	var empty_cases: Array[Dictionary] = [{}, {"story_retry_day": 30}, {"story_ended": {}}]
	for summary in empty_cases:
		_expect(errs, SoundKeys.story_sting(chapters, summary) == &"", "[1] %s가 빈 큐가 아님" % [summary])
	var open_cases := [["c1", &"sting_chapter"], ["c2", &"sting_chapter"], ["c3", &"sting_act"], ["c4", &"sting_chapter"], ["c5", &"sting_act"]]
	for row in open_cases:
		var got := SoundKeys.story_sting(chapters, {"story_opened": row[0]})
		_expect(errs, got == row[1], "[2] 연 장 %s가 %s (기대 %s)" % [row[0], got, row[1]])
	var ended_c2 := {"chapter": "c2", "end": "kept"}
	_expect(errs, SoundKeys.story_sting(chapters, {"story_ended": ended_c2}) == &"sting_chapter", "[3] 끝난 장만이 sting_chapter가 아님")
	_expect(errs, SoundKeys.story_sting(chapters, {"story_ended": ended_c2, "story_opened": "c3"}) == &"sting_act", "[3] 끝난 c2 + 연 c3가 sting_act가 아님")
	_expect(errs, SoundKeys.story_sting(chapters, {"story_ended": {"chapter": "c3", "end": "kept"}, "story_opened": "c4"}) == &"sting_chapter", "[3] 끝난 c3 + 연 c4가 sting_chapter가 아님")
	_expect(errs, SoundKeys.story_sting(chapters, {"story_opened": "x"}) == &"sting_chapter", "[4] 목록에 없는 장이 sting_chapter가 아님")
	var none: Array = []
	_expect(errs, SoundKeys.story_sting(none, {"story_opened": "c3"}) == &"sting_chapter", "[4] 빈 목록 + 연 c3가 sting_chapter가 아님")
	var schedule: Resource = load(Session.SCHEDULE_PATH)
	if schedule == null:
		errs.append("[5] 일정을 못 읽음")
	else:
		var real: Array = schedule.chapters
		var acts_seen := 0
		for chapter in real:
			var cue := SoundKeys.story_sting(real, {"story_opened": str((chapter as StoryChapter).id)})
			_expect(errs, SoundKeys.STINGS.has(cue), "[5] 장 %s의 큐 %s가 STINGS 밖" % [(chapter as StoryChapter).id, cue])
			if cue == &"sting_act":
				acts_seen += 1
		print("  INFO T6130 실제 일정 %d장 중 sting_act가 나는 장 %d" % [real.size(), acts_seen])
	return _result(errs)


func t6133_stage_ambience() -> String:
	var errs: Array[String] = []
	var dir := "res://data/stages/"
	var names: Array[String] = []
	for file in DirAccess.get_files_at(dir):
		if file.get_extension() == "tres":
			names.append(file)
	_expect(errs, names.size() >= 3, "[1] 무대 파일이 셋보다 적음: %d" % names.size())
	for file in names:
		var stage := load(dir + file) as StageData
		if stage == null:
			errs.append("[3] %s를 무대로 못 읽음" % file)
			continue
		var base := StringName(file.get_basename())
		var place := StageData.place_of(stage)
		if stage.ambience != &"":
			_expect(errs, SoundKeys.AMBIENCE_PLACES.has(stage.ambience), "[3] %s의 ambience %s가 자리 밖" % [file, stage.ambience])
		else:
			_expect(errs, place == base, "[1] %s의 자리 %s가 파일 이름이 아님" % [file, place])
			if not SoundKeys.AMBIENCE_PLACES.has(place):
				print("  INFO T6133 환경음 없는 무대 %s" % place)
	var lent := StageData.new()
	lent.ambience = &"court"
	_expect(errs, StageData.place_of(lent) == &"court", "[2] ambience 칸이 자리가 아님")
	_expect(errs, StageData.place_of(StageData.new()) == &"", "[2] 빈 무대가 빈 자리가 아님")
	_expect(errs, StageData.place_of(null) == &"", "[2] null이 빈 자리가 아님")
	return _result(errs)


func t6134_closing_act() -> String:
	var errs: Array[String] = []
	var s := _hook_autoload()
	if s == null:
		return "자동 로드 Sound가 없음"
	_save_buses()
	var shut_day := _day_of([_fixed_commission("닫음", 0)])
	shut_day.accept()
	shut_day.finish_duel(_end_record(DT.EndReason.PLAYER_DEFEATED))
	shut_day.proceed()
	var closing := _spawn(Session.CLOSING_PATH, shut_day)
	# _ready가 건 장부 소리를 먼저 다 흘려 아래 시간선에 섞이지 않게.
	_timeline(s, s.history.size(), 1.6)
	var chapters := _act_chapters()
	var summary := {"story_opened": "c3", "rent": 60, "medical": 0, "profit": 10}
	var mark: int = s.history.size()
	closing.call("_play_sounds", summary, chapters)
	var line := _timeline(s, mark, 1.6)
	_expect(errs, _times_of(line, &"closing_chapter_page") == [0.0] and _times_of(line, &"sting_act") == [0.0], "[1] 쪽 · sting_act가 0초에 한 번씩이 아님: %s" % [line])
	_expect(errs, _times_of(line, &"sting_chapter").is_empty(), "[1] 막인데 sting_chapter가 남: %s" % [line])
	var ledger := _times_of(line, &"closing_ledger_line")
	_expect(errs, ledger.size() == 2 and _near(ledger, 0, 0.6) and _near(ledger, 1, 0.9), "[1] 장부 줄이 0.6 · 0.9초가 아님: %s" % [line])
	mark = s.history.size()
	closing.call("_play_sounds", {"story_opened": "c4", "rent": 60, "medical": 0, "profit": 10}, chapters)
	line = _timeline(s, mark, 1.6)
	_expect(errs, _times_of(line, &"sting_chapter") == [0.0] and _times_of(line, &"sting_act").is_empty(), "[2] c4가 sting_chapter 하나가 아님: %s" % [line])
	mark = s.history.size()
	closing.call("_play_sounds", {"rent": 60, "medical": 0, "profit": 10}, chapters)
	line = _timeline(s, mark, 1.6)
	_expect(errs, _times_of(line, &"closing_chapter_page").is_empty() and _times_of(line, &"sting_chapter").is_empty() and _times_of(line, &"sting_act").is_empty(), "[3] 장 사건이 없는데 쪽 · 짧은 곡이 남: %s" % [line])
	ledger = _times_of(line, &"closing_ledger_line")
	_expect(errs, ledger.size() == 2 and _near(ledger, 0, 0.0) and _near(ledger, 1, 0.3), "[3] 장부 줄이 0초부터가 아님: %s" % [line])
	mark = s.history.size()
	closing.call("_play_sounds", {"story_opened": "x", "rent": 60, "medical": 0, "profit": 10})
	line = _timeline(s, mark, 1.6)
	_expect(errs, _times_of(line, &"sting_chapter") == [0.0], "[4] 인자 하나의 부름이 sting_chapter가 아님: %s" % [line])
	closing.free()
	_unhook_autoload()
	_restore_buses()
	return _result(errs)


# ================================================================ T6046

func _e(type: StringName, extra: Dictionary = {}) -> Dictionary:
	var ev := {"type": type, "t": 1.0}
	ev.merge(extra, true)
	return ev


func _marked(mark: StringName) -> AttackData:
	var a := AttackData.new()
	match mark:
		&"shove":
			a.shove = true
		&"charge":
			a.meet_after = 0.3
		&"dive":
			a.dive = true
		&"heavy":
			a.needs_raised_guard = true
	return a


## 부록 A의 줄마다 손으로 지은 사건 하나: [사건, 순간, 대련의 맞힘, 기대하는 열쇠].
func _key_rows() -> Array:
	var sr := DT.StrikeResult
	var ar := DT.AttackResult
	var none := &""
	return [
		[_e(DuelRecord.TELL_START, {"attack": _marked(&"shove")}), none, false, &"duel_tell_shove"],
		[_e(DuelRecord.TELL_START, {"attack": _marked(&"charge")}), none, false, &"duel_tell_charge"],
		[_e(DuelRecord.TELL_START, {"attack": _marked(&"dive")}), none, false, &"duel_tell_dive"],
		[_e(DuelRecord.TELL_START, {"attack": _marked(&"heavy")}), none, false, &"duel_tell_heavy"],
		[_e(DuelRecord.TELL_START, {"attack": _marked(&"")}), none, false, &"duel_tell"],
		[_e(DuelRecord.PATTERN_STEP, {"attack": _marked(&"")}), none, false, none],
		[_e(DuelRecord.FEINT, {"bitten": true}), none, false, &"duel_bitten"],
		[_e(DuelRecord.FEINT, {"bitten": false}), none, false, &"duel_feint"],
		[_e(DuelRecord.STRIKE, {"result": sr.BLOCKED, "shove": true}), none, false, none],
		[_e(DuelRecord.STRIKE, {"result": sr.BLOCKED, "closed": true}), none, false, &"duel_block_closed"],
		[_e(DuelRecord.STRIKE, {"result": sr.PARRIED, "braced": true}), none, false, &"duel_block_closed"],
		[_e(DuelRecord.STRIKE, {"result": sr.BLOCKED, "bitten": true}), none, false, &"duel_block_closed"],
		[_e(DuelRecord.STRIKE, {"result": sr.PARRIED, "next_strike": 1.5}), none, false, &"duel_parry_chain"],
		[_e(DuelRecord.STRIKE, {"result": sr.PARRIED, "next_strike": -1.0, "recovery": 0.6}), none, false, &"duel_parry"],
		[_e(DuelRecord.STRIKE, {"result": sr.BLOCKED, "next_strike": 1.5}), none, false, &"duel_block_closed"],
		[_e(DuelRecord.STRIKE, {"result": sr.BLOCKED, "next_strike": -1.0, "recovery": 0.6}), none, false, &"duel_block"],
		[_e(DuelRecord.STRIKE, {"result": sr.BLOCKED, "next_strike": -1.0, "recovery": 0.6}), HitFeel.SWEEP_OPEN, false, &"duel_block"],
		[_e(DuelRecord.STRIKE, {"result": sr.BLOCKED, "next_strike": -1.0, "recovery": 0.0}), none, false, &"duel_block_closed"],
		[_e(DuelRecord.STRIKE, {"result": sr.PARRIED, "next_strike": -1.0, "recovery": 0.0}), none, false, &"duel_block_closed"],
		[_e(DuelRecord.STRIKE, {"result": sr.WHIFF}), HitFeel.DIVE_WHIFF, false, &"duel_dodge_open"],
		[_e(DuelRecord.STRIKE, {"result": sr.WHIFF}), none, false, none],
		[_e(DuelRecord.STRIKE, {"result": sr.GRAZE}), none, false, &"duel_graze_taken"],
		[_e(DuelRecord.STRIKE, {"result": sr.HIT}), none, false, &"duel_hit_taken"],
		[_e(DuelRecord.ATTACK_START, {"lunge": true}), none, false, &"duel_lunge"],
		[_e(DuelRecord.ATTACK_START, {"lunge": false}), none, false, &"duel_press"],
		[_e(DuelRecord.ATTACK, {"result": ar.HIT}), none, true, &"duel_hit_forbidden"],
		[_e(DuelRecord.ATTACK, {"result": ar.BLOCKED, "spiked": true}), none, false, &"duel_spike"],
		[_e(DuelRecord.ATTACK, {"result": ar.GRAZE, "meet": &"hit"}), none, false, &"duel_meet"],
		[_e(DuelRecord.ATTACK, {"result": ar.HIT}), none, false, &"duel_hit_dealt"],
		[_e(DuelRecord.ATTACK, {"result": ar.GRAZE}), none, false, &"duel_graze_dealt"],
		[_e(DuelRecord.ATTACK, {"result": ar.WHIFF}), none, false, &"duel_whiff"],
		[_e(DuelRecord.ATTACK, {"result": ar.BLOCKED, "dodged": true}), none, false, &"duel_whiff"],
		[_e(DuelRecord.ATTACK, {"result": ar.BLOCKED}), none, false, &"duel_my_blocked"],
		[_e(DuelRecord.SHOVE), none, false, &"duel_pushed_back"],
		[_e(DuelRecord.DISTANCE, {"by": "withdraw"}), none, false, &"duel_withdraw"],
		[_e(DuelRecord.DISTANCE, {"by": "player"}), none, false, none],
		[_e(DuelRecord.STAGGER_START), none, false, &"duel_stagger"],
		[_e(DuelRecord.STAGGER_END), none, false, &"duel_recover"],
		[_e(DuelRecord.GUARD_START, {"fresh": true}), none, false, &"duel_guard_up"],
		[_e(DuelRecord.GUARD_START, {"fresh": false}), none, false, none],
		[_e(DuelRecord.GUARD_END), none, false, none],
		[_e(DuelRecord.STEP_START), none, false, &"duel_step"],
		[_e(DuelRecord.END, {"reason": DT.EndReason.TIME_UP}), none, false, &"duel_time_up"],
		[_e(DuelRecord.END, {"reason": DT.EndReason.OPPONENT_HIT}), none, false, none],
	]


func t6046_duel_keys() -> String:
	var errs: Array[String] = []
	# ① 부록 A의 줄 → 열쇠.
	var reached := {}
	for row: Array in _key_rows():
		var ev: Dictionary = row[0]
		var key := DuelSounds.key_of(ev, row[1], row[2])
		_expect(errs, key == row[3], "[①] %s → '%s' (기대 '%s')" % [ev["type"], key, row[3]])
		if key != &"":
			reached[key] = true
	# ② DuelRecord의 사건 종류 전부를 다룬다 — 새 종류가 생기면 소리 표에 줄을 더하라는 알림이다.
	var script: GDScript = load("res://scripts/duel/duel_record.gd")
	var kinds := 0
	var consts := script.get_script_constant_map()
	for const_name in consts:
		if typeof(consts[const_name]) == TYPE_STRING_NAME:
			kinds += 1
			_expect(errs, DuelSounds.HANDLED.has(consts[const_name]), "[②] DuelRecord.%s가 DuelSounds.HANDLED에 없다 — 계획 A03 부록 A에 줄을 더하라" % const_name)
	_expect(errs, kinds == DuelSounds.HANDLED.size(), "[②] 사건 종류 %d개 · HANDLED %d개" % [kinds, DuelSounds.HANDLED.size()])
	# ③ 결투 35열쇠가 key_of · 예약 · 장면 순간의 어느 길로든 나온다.
	for key in SCHEDULED_KEYS:
		reached[key] = true
	var duel_keys := 0
	for key in SoundKeys.KEYS:
		if String(key).begins_with("duel_"):
			duel_keys += 1
			_expect(errs, reached.has(key), "[③] %s에 닿는 길이 없다" % key)
	for key in reached:
		_expect(errs, SoundKeys.KEYS.has(key), "[③] 열쇠 표에 없는 열쇠 %s를 낸다" % key)
	_expect(errs, duel_keys == 35, "[③] 결투 열쇠 %d개 (기대 35)" % duel_keys)
	# ④ 예비 동작 표지는 공격 하나에 둘 이상 켜지지 않는다 — 부록 A가 처음 맞는 줄을 고르니, 겹치면 정답이 반대인 소리가 조용히 난다.
	var checked := _check_marks(errs)
	print("  INFO 예비 표지 겹침 검사: 공격 %d개" % checked)
	return _result(errs)


func _attack_marks(a: AttackData) -> Array[String]:
	var marks: Array[String] = []
	if a.shove:
		marks.append("shove")
	if a.meet_after > 0.0:
		marks.append("meet_after")
	if a.dive:
		marks.append("dive")
	if a.needs_raised_guard:
		marks.append("needs_raised_guard")
	return marks


func _gather_attacks(value: Variant, seen: Dictionary, out: Array[AttackData]) -> void:
	if value is Array:
		for item: Variant in value:
			_gather_attacks(item, seen, out)
	elif value is Dictionary:
		for item: Variant in (value as Dictionary).values():
			_gather_attacks(item, seen, out)
	elif value is Resource:
		var res: Resource = value
		# 내장 자원(그림 · 글꼴)은 안 따라간다: 우리 스크립트가 붙은 자원만.
		if seen.has(res) or res.get_script() == null:
			return
		seen[res] = true
		if res is AttackData:
			out.append(res as AttackData)
		for prop in res.get_property_list():
			if int(prop["usage"]) & PROPERTY_USAGE_STORAGE != 0 and prop["name"] != "script":
				_gather_attacks(res.get(prop["name"]), seen, out)


func _check_marks(errs: Array[String]) -> int:
	var seen := {}
	var attacks: Array[AttackData] = []
	for dir in [OPPONENT_DIR, ATTACK_DIR]:
		if not DirAccess.dir_exists_absolute(dir):
			continue
		for file in DirAccess.get_files_at(dir):
			if file.ends_with(".tres"):
				var res := load(dir + file)
				if res is OpponentData or res is AttackData:
					_gather_attacks(res, seen, attacks)
	for a in attacks:
		var marks := _attack_marks(a)
		_expect(errs, marks.size() <= 1, "[④] %s에 예비 표지가 둘 이상: %s" % [a.resource_path, ", ".join(marks)])
	return attacks.size()


# ================================================================ T6047

## 결투 열쇠 35개 모두에 무음 흉내를 건 Sound(파일 있는 길로 걸리게).
func _duel_sound() -> Node:
	var s := _sound()
	var wav := _silent()
	for key in SoundKeys.KEYS:
		if String(key).begins_with("duel_"):
			s.stream_overrides[SoundKeys.sfx_path(key)] = wav
	return s


func _guard_a03(_atk: AttackData, index: int) -> StringName:
	match index % 3:
		0:
			return &"parry"
		1:
			return &"hold"
	return &"none"


## 받아칠 때마다 찌르기 가운데 중단과 왼 베기 중단을 번갈아 낸다.
func _alternate_aim(_ev: Dictionary, state: Dictionary) -> Variant:
	state["n"] = int(state["n"]) + 1
	if int(state["n"]) % 2 == 1:
		return [DT.Direction.CENTER, DT.Height.MID]
	return [DT.Direction.LEFT, DT.Height.MID]


## A03_BOT: 계획 A03 T6047의 입력.
func _a03_bot(core: DuelCore) -> Bot:
	var state := {"n": 0}
	return Bot.new(core, {
		"guard_fn": _guard_a03,
		"counter_fn": _alternate_aim.bind(state),
		"whiff_fn": _alternate_aim.bind(state),
		"finisher": [DT.Direction.CENTER, DT.Height.MID],
		"max_counters": -1,
	})


func _new_core(path: String, seed_value: int) -> DuelCore:
	var rng := RandomNumberGenerator.new()
	rng.seed = seed_value
	var no_conditions: Array[CommissionCondition] = []
	var core := DuelCore.new()
	core.setup(load(RULES_PATH), load(WEAPON_PATH), load(path), rng, no_conditions, false)
	return core


## 장면이 하는 대로: 예비 동작의 뿌리를 따라가며 순간을 셈해 DuelSounds에 넘긴다.
func _feed_sounds(ev: Dictionary, ctx: Dictionary) -> void:
	if ev["type"] == DuelRecord.TELL_START:
		ctx["root"] = ev.get("attack")
	var moment := HitFeel.moment_of(ev, ctx["root"] as AttackData)
	(ctx["sounds"] as DuelSounds).on_event(ev, moment, false)


func _record_sig(core: DuelCore) -> String:
	var rows := PackedStringArray()
	for ev in core.record.events:
		var keys := ev.keys()
		keys.sort()
		var cells := PackedStringArray()
		for k in keys:
			var v: Variant = ev[k]
			if v is Resource:
				cells.append("%s=%s#%s" % [k, (v as Resource).resource_path, (v as Resource).get_class()])
			else:
				cells.append("%s=%s" % [k, str(v)])
		rows.append(",".join(cells))
	return "\n".join(rows)


## 한 판을 돈다. s가 null이면 소리 없이(같은 시드 · 같은 봇), 아니면 DuelSounds를 붙여 틱마다 {time, events, entries}를 모은다.
func _play_game(path: String, seed_value: int, s: Node, music: StringName = &"") -> Dictionary:
	var core := _new_core(path, seed_value)
	var sounds: DuelSounds = null
	if s != null:
		s.history.clear()
		sounds = DuelSounds.new()
		sounds.sound = s
		sounds.bind(core)
		_made.append(sounds)
		if music != &"":
			sounds.begin(&"alley", music)
		core.event.connect(_feed_sounds.bind({"sounds": sounds, "root": null}))
	var bot := _a03_bot(core)
	var ticks: Array[Dictionary] = []
	var ev_n := 0
	var h_n := 0
	var slot_bad := 0
	while not core.ended and core.time < GAME_SECONDS:
		core.tick(DELTA)
		if sounds != null:
			sounds.advance_to(core.time)
			var new_events: Array = core.record.events.slice(ev_n)
			ticks.append({"time": core.time, "events": new_events, "entries": s.history.slice(h_n), "cue": s.music.cue})
			ev_n = core.record.events.size()
			h_n = s.history.size()
			for ev: Dictionary in new_events:
				# 내 판정이 난 틱에는 휘두름 칸이 이미 멈췄다(바이블 29 · 30).
				if ev["type"] == DuelRecord.ATTACK and s.slot_open(DuelSounds.SLOT_MY):
					slot_bad += 1
		bot.update()
	return {"core": core, "ticks": ticks, "slot_bad": slot_bad, "sig": _record_sig(core)}


## 코어 시각 time에 난 duel_opp_swing를 설명하는 TELL_START · PATTERN_STEP(6049): 때가 한 tick 안이고 그 뒤 첫 STRIKE보다 앞.
func _opp_swing_explained(events: Array, core: DuelCore, time: float) -> bool:
	for i in events.size():
		var ev: Dictionary = events[i]
		if ev["type"] != DuelRecord.TELL_START and ev["type"] != DuelRecord.PATTERN_STEP:
			continue
		var attack := ev.get("attack") as AttackData
		if attack == null or attack.feint or float(ev["t"]) > time + TICK_EPS:
			continue
		var root := ev.get("root") as AttackData
		var at := float(ev["t"])
		if not (ev["type"] == DuelRecord.PATTERN_STEP and root != null and root.sweep):
			var duration := float(ev["duration"])
			at += OpponentMotion.hold_end(duration, core.weapon.parry_window, core.opponent_data) * duration
		if at > time + TICK_EPS or at <= time - DELTA - TICK_EPS:
			continue
		var before_strike := true
		for j in range(i + 1, events.size()):
			if events[j]["type"] == DuelRecord.STRIKE:
				before_strike = float(events[j]["t"]) + TICK_EPS >= at
				break
		if before_strike:
			return true
	return false


## 코어 시각 time에 난 내 휘두름 key를 설명하는 ATTACK_START(6050): judge_time − min(0.12, 0.45w).
func _swing_explained(events: Array, key: StringName, time: float) -> bool:
	for ev: Dictionary in events:
		if ev["type"] != DuelRecord.ATTACK_START or ev.get("lunge", false):
			continue
		var want: StringName = &"duel_swing_thrust" if ev["direction"] == DT.Direction.CENTER else &"duel_swing_cut"
		var judge := float(ev["judge_time"])
		var at := judge - minf(0.12, 0.45 * (judge - float(ev["t"])))
		if want == key and at <= time + TICK_EPS and at > time - DELTA - TICK_EPS:
			return true
	return false


func _count_key(s: Node, key: StringName) -> int:
	var n := 0
	for e: Dictionary in s.history:
		if e["key"] == key and e["path"] != "":
			n += 1
	return n


func t6047_honest() -> String:
	var errs: Array[String] = []
	var s := _duel_sound()
	var totals := {"open": 0, "closed": 0, "thrust": 0, "cut": 0, "opp_swing": 0, "opp_stop": 0, "my_stop": 0, "ticks": 0}
	for n in range(1, 15):
		var path := "%sopponent_%02d.tres" % [OPPONENT_DIR, n]
		var game := _play_game(path, 6047 + n, s)
		var silent := _play_game(path, 6047 + n, null)
		var core: DuelCore = game["core"]
		var events: Array = core.record.events
		_expect(errs, game["sig"] == silent["sig"], "[판 %02d] 소리를 붙인 판의 기록이 소리 없는 같은 판과 다르다(%d줄 · %d줄)" % [n, events.size(), (silent["core"] as DuelCore).record.events.size()])
		_expect(errs, game["slot_bad"] == 0, "[판 %02d] 내 판정이 난 틱에 휘두름 칸이 열려 있던 적 %d번" % [n, game["slot_bad"]])
		for tick: Dictionary in game["ticks"]:
			totals["ticks"] += 1
			_check_tick(errs, n, tick, core, events, totals)
	print("  INFO T6047 14판 합계(%d틱): 열림 소리(block · parry) %d · block_closed %d · swing_thrust %d · swing_cut %d · opp_swing %d · opp_swing 끊김 %d · my_swing 끊김 %d" % [
			totals["ticks"], totals["open"], totals["closed"], totals["thrust"], totals["cut"], totals["opp_swing"], totals["opp_stop"], totals["my_stop"]])
	# 비어 있는 통과를 막는다: 어느 줄이 0이면 단언을 낮추지 말고 A03_BOT의 설정을 고친다.
	for row in [["duel_block 또는 duel_parry", "open"], ["duel_block_closed", "closed"], ["duel_swing_thrust", "thrust"], ["duel_swing_cut", "cut"],
			["duel_opp_swing", "opp_swing"], ["칸 opp_swing의 끊김", "opp_stop"], ["칸 my_swing의 끊김", "my_stop"]]:
		_expect(errs, int(totals[row[1]]) >= 1, "[건수] %s가 14판 합계 0 — 봇의 설정을 고쳐라" % row[0])
	_check_cut(errs, s)
	return _result(errs)


func _check_tick(errs: Array[String], n: int, tick: Dictionary, core: DuelCore, events: Array, totals: Dictionary) -> void:
	var time: float = tick["time"]
	var strikes: Array = []
	for ev: Dictionary in tick["events"]:
		if ev["type"] == DuelRecord.STRIKE:
			strikes.append(ev)
	var opened := false
	for e: Dictionary in tick["entries"]:
		var key: StringName = e["key"]
		if e.get("stop", false):
			totals["opp_stop"] += 1 if e["slot"] == DuelSounds.SLOT_OPP else 0
			totals["my_stop"] += 1 if e["slot"] == DuelSounds.SLOT_MY else 0
			continue
		if key == &"":
			continue
		if SoundKeys.slot_of(key) == 1 and e["path"] != "":
			_expect(errs, is_equal_approx(float(e["pitch"]), 1.0), "[판 %02d] H1 열쇠 %s의 높이 %.3f (기대 1.0)" % [n, key, e["pitch"]])
		if OPEN_KEYS.has(key):
			opened = true
			if key != &"duel_dodge_open":
				totals["open"] += 1
		match key:
			&"duel_block_closed":
				totals["closed"] += 1
			&"duel_swing_thrust":
				totals["thrust"] += 1
				_expect(errs, _swing_explained(events, key, time), "[판 %02d] %.3f초의 %s가 ATTACK_START의 6050 때와 맞지 않는다" % [n, time, key])
			&"duel_swing_cut":
				totals["cut"] += 1
				_expect(errs, _swing_explained(events, key, time), "[판 %02d] %.3f초의 %s가 ATTACK_START의 6050 때와 맞지 않는다" % [n, time, key])
			&"duel_opp_swing":
				totals["opp_swing"] += 1
				_expect(errs, _opp_swing_explained(events, core, time), "[판 %02d] %.3f초의 duel_opp_swing가 6049의 때(예비 동작의 휘두름 장 · 타격 앞)와 맞지 않는다" % [n, time])
	if opened:
		_expect(errs, not strikes.is_empty() and float(strikes[0].get("recovery", 0.0)) > 0.0, "[판 %02d] %.3f초: 빈틈이 없는 판정(또는 타격 없는 틱)에 열림의 소리" % [n, time])
	for st: Dictionary in strikes:
		var result: int = st.get("result", -1)
		var guarded := result == DT.StrikeResult.BLOCKED or result == DT.StrikeResult.PARRIED
		var unopened: bool = guarded and (st.get("closed", false) or st.get("braced", false) or st.get("bitten", false) or float(st.get("next_strike", -1.0)) >= 0.0 or (float(st.get("next_strike", -1.0)) < 0.0 and float(st.get("recovery", 0.0)) <= 0.0))
		if unopened:
			for e: Dictionary in tick["entries"]:
				if e["key"] == &"duel_block" or e["key"] == &"duel_parry":
					errs.append("[판 %02d] %.3f초: 안 열린 판정(막힘 · 버팀 · 속음 · 패턴 가운데)에 열림의 소리 %s" % [n, time, e["key"]])


## 맞받아 끊긴 예비 동작의 휘두름은 나지 않는다(6049): 봇에 맞받음이 없으니 손으로 뇌를 끊어 견준다.
func _check_cut(errs: Array[String], s: Node) -> void:
	var core := _new_core("%sopponent_01.tres" % OPPONENT_DIR, 6047)
	var box := {"ev": {}}
	core.event.connect(_capture_tell.bind(box))
	var bot := _a03_bot(core)
	for i in 6000:
		if core.ended or not (box["ev"] as Dictionary).is_empty():
			break
		core.tick(DELTA)
		bot.update()
	var ev: Dictionary = box["ev"]
	_expect(errs, not ev.is_empty() and core.brain.state == DT.OpponentState.TELL, "[끊김] 예비 동작이 서 있는 첫 TELL_START를 못 얻었다")
	if ev.is_empty():
		return
	s.history.clear()
	var control := DuelSounds.new()
	var cut := DuelSounds.new()
	for sounds in [control, cut]:
		sounds.sound = s
		sounds.bind(core)
		sounds.on_event(ev)
		_made.append(sounds)
	control.advance_to(INF)
	_expect(errs, _count_key(s, &"duel_opp_swing") == 1, "[끊김] 예비 동작이 그대로면 duel_opp_swing 하나 (%d번)" % _count_key(s, &"duel_opp_swing"))
	core.brain.state = DT.OpponentState.RECOVERY
	cut.advance_to(INF)
	_expect(errs, _count_key(s, &"duel_opp_swing") == 1, "[끊김] 뇌가 예비 동작을 떠난 뒤에도 duel_opp_swing가 났다(%d번)" % _count_key(s, &"duel_opp_swing"))


func _capture_tell(ev: Dictionary, box: Dictionary) -> void:
	var attack := ev.get("attack") as AttackData
	if ev["type"] == DuelRecord.TELL_START and attack != null and not attack.feint and (box["ev"] as Dictionary).is_empty():
		box["ev"] = ev


# ================================================================ T6170 · T6171 · T6172 (A07)

## 결투 열쇠 · 곡 · 환경음에 모두 무음 흉내를 건 Sound.
func _duel_music_sound() -> Node:
	var s := _music_sound()
	var wav := _silent()
	for key in SoundKeys.KEYS:
		if String(key).begins_with("duel_"):
			s.stream_overrides[SoundKeys.sfx_path(key)] = wav
	return s


func t6170_set_music() -> String:
	var errs: Array[String] = []
	var scene_cues: Array = SoundScript.SCENE_CUES[&"duel"]
	_expect(errs, scene_cues[0] == SoundKeys.DUEL_FRAME_MUSIC, "[1] 장면 표의 결투 곡 %s (기대 %s)" % [scene_cues[0], SoundKeys.DUEL_FRAME_MUSIC])
	var loops: Array[StringName] = [SoundKeys.DUEL_FRAME_MUSIC, SoundKeys.DUEL_MUSIC_DEFAULT]
	loops.append_array(SoundKeys.DUEL_MUSIC_CHOICES)
	for cue in loops:
		_expect(errs, SoundKeys.MUSIC_LOOPS.has(cue), "[1] MUSIC_LOOPS에 %s 없음" % cue)

	var s := _music_sound()
	s.enter_scene(&"duel", &"alley")
	s._process(1.0)
	_expect(errs, s.music.cue == &"mus_duel_frame" and s.music.active >= 0, "[2] 결투에 들어선 곡 %s·active %d" % [s.music.cue, s.music.active])
	s.music.dip_target = -10.0
	var old: int = s.music.active
	var amb_starts: int = s.ambience.starts
	var history_size: int = s.history.size()
	s.set_music(&"mus_duel_sly", 0.8)
	var fresh: int = s.music.active
	_expect(errs, s.music.cue == &"mus_duel_sly" and fresh >= 0 and fresh != old, "[2] set_music 뒤 곡 %s · 재생기 %d → %d" % [s.music.cue, old, fresh])
	s._process(0.4)
	_expect(errs, absf(float(s.music.level[old]) - 0.5) <= 0.01 and absf(float(s.music.level[fresh]) - 0.5) <= 0.01, "[2] 0.4초 뒤 옛 %.2f·새 %.2f (기대 0.5 · 0.5)" % [s.music.level[old], s.music.level[fresh]])
	s._process(0.4)
	_expect(errs, float(s.music.level[old]) <= 0.001 and absf(float(s.music.level[fresh]) - 1.0) <= 0.01 and not s.music.players[old].playing, "[2] 0.8초 뒤 옛 %.2f·새 %.2f (기대 0 · 1)" % [s.music.level[old], s.music.level[fresh]])
	_expect(errs, s.ambience.cue == &"alley" and s.ambience.starts == amb_starts, "[2] 환경음이 달라짐 (%s · %d→%d)" % [s.ambience.cue, amb_starts, s.ambience.starts])
	_expect(errs, absf(float(s.music.dip_target) + 10.0) <= 0.001, "[2] 물러남 목표가 달라짐: %.2f" % s.music.dip_target)
	_expect(errs, s.history.size() == history_size, "[2] set_music이 history에 줄을 적음 (%d→%d)" % [history_size, s.history.size()])

	var starts: int = s.music.starts
	s.set_music(&"mus_duel_sly", 0.8)
	_expect(errs, s.music.starts == starts, "[3] 같은 큐로 set_music했더니 새로 틂 (%d→%d)" % [starts, s.music.starts])

	var bare := _sound()
	bare.stream_overrides[SoundKeys.music_path(&"mus_duel_frame", "ogg")] = _silent()
	bare.enter_scene(&"duel", &"alley")
	bare._process(1.0)
	var before: int = bare.music.active
	bare.set_music(&"mus_duel", 0.8)
	_expect(errs, bare.music.cue == &"mus_duel" and bare.music.active == -1, "[4] 파일 없는 곡: 큐 %s·active %d (기대 mus_duel · -1)" % [bare.music.cue, bare.music.active])
	bare._process(0.8)
	_expect(errs, before >= 0 and not bare.music.players[before].playing, "[4] 0.8초 뒤 앞 재생기가 멈추지 않음")

	var plain := Commission.new()
	var wrong := Commission.new()
	wrong.duel_music = &"mus_duel"
	var typo := Commission.new()
	typo.duel_music = &"mus_typo"
	var framed := Commission.new()
	framed.duel_music = &"mus_duel_frame"
	for c: Commission in [null, plain, wrong, typo, framed]:
		_expect(errs, SoundKeys.duel_music_of(c) == &"mus_duel", "[5] 평소 곡이어야 할 의뢰가 %s" % SoundKeys.duel_music_of(c))
	for cue in SoundKeys.DUEL_MUSIC_CHOICES:
		var picked := Commission.new()
		picked.duel_music = cue
		_expect(errs, SoundKeys.duel_music_of(picked) == cue, "[5] %s를 적었는데 %s" % [cue, SoundKeys.duel_music_of(picked)])
	_free_made()
	_reset_ducks()
	return _result(errs)


func t6171_duel_music_timing() -> String:
	var errs: Array[String] = []
	var s := _duel_music_sound()
	var core := _new_core("%sopponent_01.tres" % OPPONENT_DIR, 6171)
	var ds := DuelSounds.new()
	ds.sound = s
	ds.bind(core)
	_made.append(ds)
	var far := {"type": DuelRecord.DISTANCE, "t": 1.0, "distance": DT.Distance.FAR, "by": "withdraw"}
	var engage := {"type": DuelRecord.DISTANCE, "t": 2.0, "distance": DT.Distance.ENGAGE, "by": "opponent"}
	var end := {"type": DuelRecord.END, "t": 9.0, "reason": -1}
	var grave := &"mus_duel_grave"

	ds.begin(&"alley", grave)
	s._process(1.0)
	_expect(errs, s.music.cue == &"mus_duel_frame", "[1] 판의 시작 곡 %s" % s.music.cue)
	ds.on_event(far)
	_expect(errs, s.music.cue == &"mus_duel_frame", "[1] 멀리에서 곡이 바뀜: %s" % s.music.cue)

	var old: int = s.music.active
	ds.on_event(engage)
	var fresh: int = s.music.active
	_expect(errs, s.music.cue == grave and fresh != old, "[2] 맞붙은 뒤 곡 %s" % s.music.cue)
	s._process(0.8)
	_expect(errs, absf(float(s.music.level[fresh]) - 1.0) <= 0.01 and not s.music.players[old].playing, "[2] 0.8초 뒤 새 %.2f · 앞 재생 %s" % [s.music.level[fresh], str(s.music.players[old].playing)])

	var starts: int = s.music.starts
	ds.on_event(far)
	ds.on_event(engage)
	_expect(errs, s.music.cue == grave and s.music.starts == starts, "[3] 한 판에 한 번이 아님: 곡 %s · starts %d→%d" % [s.music.cue, starts, s.music.starts])

	var ended_from: int = s.music.active
	ds.on_event(end)
	_expect(errs, s.music.cue == &"mus_duel_frame", "[4] 끝난 뒤 곡 %s" % s.music.cue)
	s._process(1.0)
	var framed: int = s.music.active
	_expect(errs, framed != ended_from and absf(float(s.music.level[ended_from]) - 0.5) <= 0.01 and absf(float(s.music.level[framed]) - 0.5) <= 0.01, "[4] 1초 뒤 옛 %.2f·새 %.2f (기대 0.5 · 0.5)" % [s.music.level[ended_from], s.music.level[framed]])
	s._process(1.0)
	_expect(errs, absf(float(s.music.level[framed]) - 1.0) <= 0.01 and not s.music.players[ended_from].playing, "[4] 2초 뒤 새 %.2f · 앞 재생 %s" % [s.music.level[framed], str(s.music.players[ended_from].playing)])

	starts = s.music.starts
	ds.begin(&"alley", grave)
	_expect(errs, s.music.cue == &"mus_duel_frame" and s.music.starts == starts, "[5] 다시 하기에서 M1-D가 이어지지 않음 (starts %d→%d)" % [starts, s.music.starts])
	ds.on_event(engage)
	_expect(errs, s.music.cue == grave, "[5] 다시 하기 뒤 맞붙었는데 곡 %s" % s.music.cue)

	starts = s.music.starts
	ds.begin(&"alley", grave)
	_expect(errs, s.music.cue == &"mus_duel_frame" and s.music.starts == starts + 1, "[6] 판 도중 다시 하기: 곡 %s · starts %d→%d (기대 frame · +1)" % [s.music.cue, starts, s.music.starts])

	ds.begin(&"alley")
	ds.on_event({"type": DuelRecord.TELL_START, "t": 3.0, "attack": null})
	_expect(errs, s.music.cue == &"mus_duel", "[7] 곡 인자 없는 begin 뒤 TELL_START의 곡 %s (기대 mus_duel)" % s.music.cue)

	var yes: Array[Dictionary] = [{"type": DuelRecord.TELL_START}, engage, {"type": DuelRecord.DISTANCE, "distance": DT.Distance.CLOSE}]
	for ev in yes:
		_expect(errs, DuelSounds.engages(ev), "[8] 맞붙음이어야 할 사건이 거짓: %s" % str(ev))
	var no: Array[Dictionary] = [far, {"type": DuelRecord.ATTACK_START}, {"type": DuelRecord.STRIKE}, end]
	for ev in no:
		_expect(errs, not DuelSounds.engages(ev), "[8] 맞붙음이 아니어야 할 사건이 참: %s" % str(ev))
	_free_made()
	_reset_ducks()
	return _result(errs)


func t6172_engage_time() -> String:
	var errs: Array[String] = []
	var s := _duel_music_sound()
	var gap_min := 1000.0
	var engage_sum := 0.0
	var engage_n := 0
	for n in range(1, 15):
		var path := "%sopponent_%02d.tres" % [OPPONENT_DIR, n]
		var data := load(path) as OpponentData
		_expect(errs, data.idle_time_min > DuelSounds.ENGAGE_FADE_SEC, "[판 %02d] idle_time_min %.2f가 ENGAGE_FADE_SEC %.2f 이하" % [n, data.idle_time_min, DuelSounds.ENGAGE_FADE_SEC])
		var game := _play_game(path, 6172 + n, s, &"mus_duel_sly")
		var ticks: Array = game["ticks"]
		var engage_tick := -1
		var engage_t := 0.0
		var tell_t := -1.0
		var end_tick := -1
		for i in ticks.size():
			for ev: Dictionary in ticks[i]["events"]:
				if engage_tick < 0 and ev["type"] == DuelRecord.DISTANCE and int(ev.get("distance", DT.Distance.FAR)) != DT.Distance.FAR:
					engage_tick = i
					engage_t = float(ev["t"])
				if tell_t < 0.0 and ev["type"] == DuelRecord.TELL_START:
					tell_t = float(ev["t"])
				if end_tick < 0 and ev["type"] == DuelRecord.END:
					end_tick = i
		if engage_tick < 0:
			errs.append("[판 %02d] 맞붙은 틱이 없음" % n)
			continue
		var changes: Array[int] = []
		var previous := &"mus_duel_frame"
		var last_before_end := ticks.size() if end_tick < 0 else end_tick
		for i in last_before_end:
			var cue: StringName = ticks[i]["cue"]
			if cue != previous:
				changes.append(i)
				previous = cue
		_expect(errs, changes == [engage_tick], "[판 %02d] 곡이 바뀐 틱 %s (기대 맞붙은 틱 %d만)" % [n, str(changes), engage_tick])
		_expect(errs, previous == &"mus_duel_sly", "[판 %02d] 맞붙은 뒤 곡 %s" % [n, previous])
		_expect(errs, tell_t < 0.0 or tell_t - engage_t >= DuelSounds.ENGAGE_FADE_SEC, "[판 %02d] 맞붙은 뒤 첫 예비 동작까지 %.2f초 (기대 %.2f 이상)" % [n, tell_t - engage_t, DuelSounds.ENGAGE_FADE_SEC])
		if end_tick >= 0:
			_expect(errs, ticks[end_tick]["cue"] == &"mus_duel_frame", "[판 %02d] 끝난 틱의 곡 %s" % [n, ticks[end_tick]["cue"]])
		engage_sum += engage_t
		engage_n += 1
		if tell_t >= 0.0:
			gap_min = minf(gap_min, tell_t - engage_t)
	print("  INFO T6172 %d판의 맞붙은 시각 평균 %.2f초 · 첫 예비 동작까지의 최소 간격 %.2f초" % [engage_n, engage_sum / maxf(float(engage_n), 1.0), gap_min])
	_free_made()
	_reset_ducks()
	return _result(errs)


func t6173_commission_music_slots() -> String:
	var errs: Array[String] = []
	# 6209: 경로는 완전한 글자 그대로(표 검사가 잇기를 막는다).
	var grave: Array[String] = [
		"res://data/commissions/story/sheath_adele.tres",
		"res://data/commissions/story/hearing_anselmo.tres",
		"res://data/commissions/story/scar_nino.tres",
		"res://data/commissions/story/edict_anselmo.tres",
		"res://data/commissions/story/circuit_adele.tres",
		"res://data/commissions/story/purse_nella.tres",
		"res://data/commissions/story/league_serafina.tres",
		"res://data/commissions/story/rite_anselmo.tres",
		"res://data/commissions/story/draft_nino.tres",
		"res://data/commissions/story/posted_nino.tres",
		"res://data/commissions/story/unended_zanobi.tres",
		"res://data/commissions/story/signs_modesto.tres",
		"res://data/commissions/variants/sister_sword.tres",
	]
	var sly: Array[String] = [
		"res://data/commissions/throw_match.tres",
		"res://data/commissions/variants/throw_bet.tres",
		# 102 2817: 같은 판 사본이라 곡도 같다.
		"res://data/commissions/variants/throw_bet_pre_act2.tres",
		"res://data/commissions/variants/throw_bet_s2.tres",
		"res://data/commissions/variants/throw_bet_s3.tres",
		"res://data/commissions/variants/after_baker.tres",
		"res://data/commissions/variants/throw_match_s1_kept.tres",
		"res://data/commissions/variants/throw_match_s1_failed.tres",
		"res://data/commissions/variants/clara_mask.tres",
		"res://data/commissions/variants/clara_mask_s1_kept.tres",
		"res://data/commissions/variants/clara_mask_s1_failed.tres",
		# 112b 2943: 같은 판 사본이라 곡도 같다.
		"res://data/commissions/variants/clara_mask_s2.tres",
		"res://data/commissions/variants/clara_mask_s3.tres",
		"res://data/commissions/chains/carnival_1.tres",
		"res://data/commissions/chains/carnival_2.tres",
		"res://data/commissions/chains/carnival_3.tres",
	]
	var all := CommissionLibrary.load_tree("res://data/commissions")
	var seen: Array[String] = []
	var blank := 0
	for c in all:
		var path := c.resource_path
		seen.append(path)
		var music: StringName = c.duel_music
		_expect(errs, music == &"" or SoundKeys.DUEL_MUSIC_CHOICES.has(music), "[%s] duel_music %s가 목록 밖(평소 곡은 빈 칸)" % [path, music])
		var want: StringName = &""
		if grave.has(path):
			want = &"mus_duel_grave"
		elif sly.has(path):
			want = &"mus_duel_sly"
		else:
			blank += 1
		_expect(errs, music == want, "[%s] duel_music %s (기대 %s)" % [path, music, want])
	for path in grave + sly:
		_expect(errs, seen.has(path), "목록의 %s가 의뢰 폴더에 없음" % path)
	var serafina := load("res://data/commissions/story/ledger_serafina.tres") as Commission
	_expect(errs, serafina != null and serafina.duel_music == &"", "ledger_serafina의 duel_music이 빈 칸이 아님")
	var cues: Array[StringName] = [SoundKeys.DUEL_FRAME_MUSIC, SoundKeys.DUEL_MUSIC_DEFAULT]
	cues.append_array(SoundKeys.DUEL_MUSIC_CHOICES)
	for cue in cues:
		_expect(errs, ResourceLoader.exists(SoundKeys.music_path(cue, "ogg")), "곡 파일 없음: %s" % SoundKeys.music_path(cue, "ogg"))
	print("  INFO T6173 B %d · D %d · 빈 칸 %d" % [grave.size(), sly.size(), blank])
	return _result(errs)


# ================================================================ T6049

## 첫 파일의 .import로 맞춤(A02b C2, `duel_block.wav.import`). Godot 4 ResourceImporterWAV: compress/mode 0 = Disabled(PCM 16비트), edit/loop_mode 1 = Disabled(0은 Detect From WAV라 파일의 반복 점을 따른다).
const WAV_COMPRESS_KEY := "compress/mode"
const WAV_COMPRESS_OFF := 0
const WAV_LOOP_KEY := "edit/loop_mode"
const WAV_LOOP_OFF := 1


func t6049_wav_import() -> String:
	var errs: Array[String] = []
	var imports: Array[String] = []
	if DirAccess.dir_exists_absolute(SoundKeys.SFX_DIR):
		for file_name in DirAccess.get_files_at(SoundKeys.SFX_DIR):
			if file_name.ends_with(".wav.import"):
				imports.append(file_name)
	if imports.is_empty():
		print("  INFO T6049 효과음 .import 0개")
		return _result(errs)
	for file_name in imports:
		var cfg := ConfigFile.new()
		var err: int = cfg.load(SoundKeys.SFX_DIR.path_join(file_name))
		_expect(errs, err == OK, "%s를 읽지 못함(%d)" % [file_name, err])
		if err != OK:
			continue
		var compress: Variant = cfg.get_value("params", WAV_COMPRESS_KEY, null)
		_expect(errs, compress != null and int(compress) == WAV_COMPRESS_OFF, "%s의 %s가 %s (기대 %d)" % [file_name, WAV_COMPRESS_KEY, str(compress), WAV_COMPRESS_OFF])
		var loop: Variant = cfg.get_value("params", WAV_LOOP_KEY, null)
		_expect(errs, loop != null and int(loop) == WAV_LOOP_OFF, "%s의 %s가 %s (기대 %d)" % [file_name, WAV_LOOP_KEY, str(loop), WAV_LOOP_OFF])
	return _result(errs)


# ================================================================ T6048

## 장면 코드는 자동 로드 Sound를 부르니 그것을 기록 · 무음 흉내로 걸고 cleanup이 되돌린다.
func _hook_autoload() -> Node:
	_auto = _tree.root.get_node_or_null(^"Sound")
	if _auto == null:
		return null
	_auto_saved = [_auto.record, _auto.overrides_only, _auto.stream_overrides]
	var wav := _silent()
	var overrides := {}
	for key in SoundKeys.KEYS:
		overrides[SoundKeys.sfx_path(key)] = wav
	for cue in SoundKeys.MUSIC_LOOPS:
		overrides[SoundKeys.music_path(cue, "ogg")] = wav
	for cue in SoundKeys.STINGS:
		overrides[SoundKeys.music_path(cue, "ogg")] = wav
	for place in SoundKeys.AMBIENCE_PLACES:
		overrides[SoundKeys.ambience_path(place, "ogg")] = wav
	_auto.record = true
	_auto.overrides_only = true
	_auto.stream_overrides = overrides
	_auto.enter_scene(&"none")
	_auto.history.clear()
	return _auto


func _unhook_autoload() -> void:
	if _auto != null and is_instance_valid(_auto) and not _auto_saved.is_empty():
		_auto.enter_scene(&"none")
		_auto.record = _auto_saved[0]
		_auto.overrides_only = _auto_saved[1]
		_auto.stream_overrides = _auto_saved[2]
		_auto.history.clear()
	_auto = null
	_auto_saved = []


## mark 뒤에 쌓인 열쇠(끊김 줄 빼고).
func _keys_since(s: Node, mark: int) -> Array[StringName]:
	var out: Array[StringName] = []
	for i in range(mark, s.history.size()):
		var key: StringName = s.history[i]["key"]
		if key != &"" and s.history[i].get("slot", &"") != &"voice":
			out.append(key)
	return out


## mark 뒤를 sec초 동안 0.05초씩 걸으며 [시각, 열쇠]를 모은다(바로 난 것은 0초).
func _timeline(s: Node, mark: int, sec: float) -> Array:
	var out: Array = []
	var seen := mark
	var t := 0.0
	while true:
		for i in range(seen, s.history.size()):
			var key: StringName = s.history[i]["key"]
			if key != &"":
				out.append([t, key])
		seen = s.history.size()
		if t >= sec:
			break
		s._process(0.05)
		t += 0.05
	return out


func _times_of(line: Array, key: StringName) -> Array[float]:
	var out: Array[float] = []
	for entry in line:
		if entry[1] == key:
			out.append(float(entry[0]))
	return out


func _near(times: Array[float], index: int, want: float) -> bool:
	return index < times.size() and absf(times[index] - want) <= 0.06


func _fixed_commission(client: String, score: int, haggle_stars: int = 0) -> Commission:
	var condition := FixedScore.new()
	condition.score = score
	var conditions: Array[CommissionCondition] = [condition]
	var commission := Commission.new()
	commission.client_name = client
	commission.dialogue = "테스트"
	commission.conditions = conditions
	commission.base_reward = 40
	commission.tip_max = 20
	commission.haggle_min_stars = haggle_stars
	return commission


func _day_of(commissions: Array, reputation: ReputationRules = null, start_rep: int = 20) -> DayState:
	var rules := EconomyRules.new()
	rules.haggle_bonus_percent = 10
	rules.rent = 60
	rules.medical_fee = 20
	var data := DayData.new()
	data.commissions.assign(commissions)
	if reputation != null:
		reputation.start = start_rep
	return DayState.new(rules, data, null, null, reputation)


func _spawn(path: String, day: DayState) -> Node:
	var screen: Node = (load(path) as PackedScene).instantiate()
	if day != null:
		screen.set("day", day)
	_tree.root.add_child(screen)
	_made.append(screen)
	return screen


func _end_record(end_reason: int) -> DuelRecord:
	var record := DuelRecord.new()
	record.ended = true
	record.end_reason = end_reason
	record.elapsed = 40.0
	return record


func _press(screen: Node, button_name: String) -> bool:
	var button := screen.find_child(button_name, true, false) as Button
	if button == null:
		return false
	button.pressed.emit()
	return true


## 맡고 그 끝으로 정산까지 간 하루와 그 정산 화면.
func _settled(commission: Commission, end_reason: int, reputation: ReputationRules = null, start_rep: int = 20) -> Array:
	var day := _day_of([commission], reputation, start_rep)
	day.accept()
	day.finish_duel(_end_record(end_reason))
	return [day, _spawn(Session.SETTLEMENT_PATH, day)]


func t6048_outside_duel() -> String:
	var errs: Array[String] = []
	var s := _hook_autoload()
	if s == null:
		return "자동 로드 Sound가 없음"
	_save_buses()
	var won := DT.EndReason.CONDITION
	var lost := DT.EndReason.PLAYER_DEFEATED

	# 처음 화면: 곡 · 환경음 없음 · 도움말 열기는 열림 소리 하나(버튼 소리와 겹치지 않음)
	var title := (load(Session.TITLE_PATH) as PackedScene).instantiate()
	title.set("save_unreadable", true)
	_tree.root.add_child(title)
	_made.append(title)
	_expect(errs, s.music.cue == &"mus_title" and s.ambience.cue == &"", "처음 화면의 곡 · 환경음이 표와 다름: %s / %s" % [s.music.cue, s.ambience.cue])
	var mark: int = s.history.size()
	_expect(errs, _press(title, "Help"), "처음 화면에 Help 버튼이 없음")
	_expect(errs, _keys_since(s, mark) == [&"ui_panel_open"], "도움말을 여는 소리가 ui_panel_open 하나가 아님: %s" % [_keys_since(s, mark)])
	var help := title.find_child("HelpScreen", true, false)
	if help != null:
		mark = s.history.size()
		(help.get("_tabs") as Array)[1].pressed.emit()
		_expect(errs, _keys_since(s, mark) == [&"ui_page"], "도움말 쪽 탭이 ui_page 하나가 아님: %s" % [_keys_since(s, mark)])
		mark = s.history.size()
		_expect(errs, _press(help, "HelpClose"), "HelpClose가 없음")
		_expect(errs, _keys_since(s, mark) == [&"ui_panel_close"], "도움말을 닫는 소리가 ui_panel_close 하나가 아님: %s" % [_keys_since(s, mark)])
	else:
		errs.append("도움말 덮개가 안 열림")

	# 설정: 탭 · 닫기
	var settings: Node = SettingsScript.new()
	settings.path = TEST_PATH
	_tree.root.add_child(settings)
	_made.append(settings)
	mark = s.history.size()
	var screen := SettingsScreen.open(title as Control, settings)
	_expect(errs, _keys_since(s, mark) == [&"ui_panel_open"], "설정을 여는 소리가 ui_panel_open 하나가 아님: %s" % [_keys_since(s, mark)])
	mark = s.history.size()
	((screen.get("_tabs") as Array)[1] as Button).pressed.emit()
	_expect(errs, _keys_since(s, mark) == [&"ui_page"], "설정 탭이 ui_page 하나가 아님: %s" % [_keys_since(s, mark)])
	mark = s.history.size()
	_expect(errs, _press(screen, "SettingsClose"), "SettingsClose가 없음")
	_expect(errs, _keys_since(s, mark) == [&"ui_panel_close"], "설정을 닫는 소리가 ui_panel_close 하나가 아님: %s" % [_keys_since(s, mark)])
	title.free()
	Store.erase(TEST_PATH)

	# 의뢰 고르기: 카운터와 같은 곡
	var select := (load(Session.SELECT_PATH) as PackedScene).instantiate()
	_tree.root.add_child(select)
	_made.append(select)
	_expect(errs, s.music.cue == &"mus_counter" and s.ambience.cue == &"counter", "의뢰 고르기의 곡 · 환경음이 표와 다름")
	select.free()

	# 카운터: 서는 소리 · 흥정 받음 · 맡는다(버튼 소리 없음)
	var day := _day_of([_fixed_commission("가", 100, 1), _fixed_commission("나", 0)])
	mark = s.history.size()
	var counter := _spawn(Session.COUNTER_PATH, day)
	_expect(errs, _keys_since(s, mark) == [&"counter_enter"], "손님이 서는 소리가 counter_enter 하나가 아님: %s" % [_keys_since(s, mark)])
	_expect(errs, s.music.cue == &"mus_counter" and s.ambience.cue == &"counter", "카운터의 곡 · 환경음이 표와 다름")
	mark = s.history.size()
	_press(counter, "Haggle")
	_expect(errs, _keys_since(s, mark) == [&"counter_haggle_agreed"], "흥정 받음이 그 소리 하나가 아님(ui_button이 겹침?): %s" % [_keys_since(s, mark)])
	mark = s.history.size()
	_press(counter, "Proceed")
	_expect(errs, _keys_since(s, mark) == [&"counter_accept"], "맡는다가 counter_accept 하나가 아님: %s" % [_keys_since(s, mark)])
	counter.free()

	# 흥정 거절: 평판이 있고 손님의 문턱이 높다
	var rep_day := _day_of([_fixed_commission("다", 100, 5)], ReputationRules.new())
	counter = _spawn(Session.COUNTER_PATH, rep_day)
	mark = s.history.size()
	_press(counter, "Haggle")
	_expect(errs, _keys_since(s, mark) == [&"counter_haggle_refused"], "흥정 거절이 그 소리 하나가 아님: %s" % [_keys_since(s, mark)])
	counter.free()

	# 돌려보낸다
	var refuse_day := _day_of([_fixed_commission("라", 100), _fixed_commission("마", 100)])
	counter = _spawn(Session.COUNTER_PATH, refuse_day)
	mark = s.history.size()
	_press(counter, "Decline")
	_expect(errs, _keys_since(s, mark) == [&"counter_refuse"], "돌려보낸다가 counter_refuse 하나가 아님: %s" % [_keys_since(s, mark)])
	counter.free()

	# 정산: 띠 셋의 짧은 곡
	var bands := [[100, won, &"sting_settle_full"], [50, won, &"sting_settle_part"], [0, won, &"sting_settle_none"]]
	for band: Array in bands:
		mark = s.history.size()
		var made := _settled(_fixed_commission("띠", int(band[0])), int(band[1]))
		var keys := _keys_since(s, mark)
		_expect(errs, not keys.is_empty() and keys[0] == band[2], "충족도 %d의 짧은 곡이 %s가 아님: %s" % [band[0], band[2], keys])
		(made[1] as Node).free()

	# 정산의 차례: 부상 · 평판(별이 바뀜) — 0 · 0.4 · 0.9 · 1.4초
	mark = s.history.size()
	var hurt := _settled(_fixed_commission("다침", 0), lost)
	var line := _timeline(s, mark, 1.6)
	_expect(errs, _times_of(line, &"sting_settle_none").size() == 1 and _times_of(line, &"settle_coin").is_empty(), "받은 돈 0인 판의 곡 · 코인이 다름: %s" % [line])
	_expect(errs, _near(_times_of(line, &"settle_injury"), 0, 1.4), "부상 소리가 1.4초가 아님: %s" % [line])
	(hurt[1] as Node).free()
	# 의뢰의 reputation_effect가 비면 평판이 안 움직이니 해냄 값을 준다: 23 + 3 + 흠 없이 2 = 28(별 4 → 별 넘김), 17 + 1 + 2 = 20(별 3 그대로)
	var climb_cases := [[23, 3, &"settle_star_up"], [17, 1, &"settle_rep_up"]]
	for climb_case: Array in climb_cases:
		mark = s.history.size()
		var climb_commission := _fixed_commission("오름", 100)
		climb_commission.reputation_effect = {"accept": 0, "success": int(climb_case[1]), "fail": 0}
		var climb := _settled(climb_commission, won, ReputationRules.new(), int(climb_case[0]))
		var climb_day: DayState = climb[0]
		line = _timeline(s, mark, 1.6)
		var result := climb_day.last_result()
		var before := int(result.get("reputation_before", 0))
		var after := int(result.get("reputation_after", before))
		var star_delta: int = climb_day.reputation_rules.stars(after) - climb_day.reputation_rules.stars(before)
		var rep_key: StringName = &""
		if star_delta != 0:
			rep_key = &"settle_star_up" if star_delta > 0 else &"settle_star_down"
		elif after != before:
			rep_key = &"settle_rep_up" if after > before else &"settle_rep_down"
		_expect(errs, rep_key == climb_case[2], "평판 %d의 판이 %s가 아님: %s(%d → %d)" % [climb_case[0], climb_case[2], rep_key, before, after])
		_expect(errs, _near(_times_of(line, &"sting_settle_full"), 0, 0.0), "전액 곡이 0초가 아님: %s" % [line])
		_expect(errs, _near(_times_of(line, &"settle_coin"), 0, 0.4), "코인이 0.4초가 아님: %s" % [line])
		_expect(errs, _near(_times_of(line, rep_key), 0, 0.9), "평판 소리 %s가 0.9초가 아님: %s" % [rep_key, line])
		_expect(errs, _times_of(line, &"settle_star_up").size() + _times_of(line, &"settle_rep_up").size() <= 1, "별 소리와 평판 소리가 함께 남(별 넘김이 평판 줄을 갈음해야 함): %s" % [line])
		(climb[1] as Node).free()

	# 폐점: 장부 줄 셋까지 → 나간 돈, 다음 날
	var shut_day := _day_of([_fixed_commission("닫음", 0)])
	shut_day.accept()
	shut_day.finish_duel(_end_record(lost))
	shut_day.proceed()
	mark = s.history.size()
	var closing := _spawn(Session.CLOSING_PATH, shut_day)
	line = _timeline(s, mark, 1.6)
	var ledger := _times_of(line, &"closing_ledger_line")
	_expect(errs, ledger.size() == 3 and _near(ledger, 0, 0.0) and _near(ledger, 1, 0.3) and _near(ledger, 2, 0.6), "장부 줄 소리가 0 · 0.3 · 0.6초 셋이 아님: %s" % [line])
	_expect(errs, _near(_times_of(line, &"closing_coin_out"), 0, 0.9), "나간 돈이 마지막 줄 0.3초 뒤가 아님: %s" % [line])
	_expect(errs, s.music.cue == &"mus_closing" and s.ambience.cue == &"counter", "폐점의 곡 · 환경음이 표와 다름")
	# 장의 쪽: 쪽 소리와 짧은 곡 먼저, 장부는 0.6초부터
	mark = s.history.size()
	closing.call("_play_sounds", {"story_opened": "x", "rent": 60, "medical": 0, "profit": 10})
	line = _timeline(s, mark, 1.6)
	_expect(errs, _times_of(line, &"closing_chapter_page") == [0.0] and _times_of(line, &"sting_chapter") == [0.0], "장의 쪽 소리 · 짧은 곡이 0초에 한 번씩이 아님: %s" % [line])
	ledger = _times_of(line, &"closing_ledger_line")
	_expect(errs, ledger.size() == 2 and _near(ledger, 0, 0.6) and _near(ledger, 1, 0.9), "장이 있을 때 장부 줄이 0.6초부터가 아님: %s" % [line])
	# 쪽 · 사기 · 다음 날
	mark = s.history.size()
	_press(closing, "ToShop")
	_expect(errs, not _keys_since(s, mark).has(&"ui_button") and _keys_since(s, mark).has(&"ui_page"), "가게 쪽 넘김이 ui_page가 아님: %s" % [_keys_since(s, mark)])
	mark = s.history.size()
	_press(closing, "Proceed")
	_expect(errs, _keys_since(s, mark) == [&"closing_next_day"], "다음 날이 closing_next_day 하나가 아님: %s" % [_keys_since(s, mark)])
	closing.free()
	var catalog := load(Session.CATALOG_PATH) as UpgradeCatalog
	var rich_rules := EconomyRules.new()
	rich_rules.starting_money = 100000
	var shop_data := DayData.new()
	var shop_list: Array[Commission] = [_fixed_commission("가게", 100)]
	shop_data.commissions = shop_list
	var shop_day := DayState.new(rich_rules, shop_data, catalog)
	shop_day.accept()
	shop_day.finish_duel(_end_record(won))
	shop_day.proceed()
	var shop := _spawn(Session.CLOSING_PATH, shop_day)
	for upgrade in catalog.upgrades:
		if upgrade != null and shop_day.can_buy(upgrade):
			mark = s.history.size()
			_press(shop, "Buy_%s" % upgrade.id)
			_expect(errs, _keys_since(s, mark) == [&"shop_buy"], "사기가 shop_buy 하나가 아님: %s" % [_keys_since(s, mark)])
			break
	shop.free()

	_unhook_autoload()
	_restore_buses()
	return _result(errs)
