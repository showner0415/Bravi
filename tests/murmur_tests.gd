extends RefCounted
## T6100 · T6101 · T6106: 목소리 표 · 목소리 재생 · 음절 파일 가져오기 설정(계획 A04 C1, 결정 6100~6103).
## 헤드리스는 소리를 못 들으니 Sound.history의 slot voice 줄과 재생기 상태를 읽는다. 시간은 Sound._process로 손수 걷는다.
## 음절 파일은 0.5초 무음 흉내(0.03초 닫음이 헤드리스에서 곧 끝나 안 보이는 것을 막는다).

const SoundScript := preload("res://scripts/sound.gd")
const BOOK_PATH := "res://data/voice_book.tres"
const STEP := 1.0 / 120.0
## T6049와 같은 옵션(6056). 파일이 들어오기 전에는 확인할 것이 없다.
const WAV_COMPRESS_KEY := "compress/mode"
const WAV_COMPRESS_OFF := 0
const WAV_LOOP_KEY := "edit/loop_mode"
const WAV_LOOP_OFF := 1

var _tree: SceneTree
var _made: Array[Node] = []


func list(tree: SceneTree) -> Array:
	_tree = tree
	return [
		{"id": "T6100", "name": "목소리 표: 줄 · 찾는 차례 · 기본 목소리(FNV-1a)", "fn": t6100_book},
		{"id": "T6101", "name": "목소리 재생: 높이 · 묶음 · 입 하나 · 상한 · 끊기 · 주인 · 난수 가름", "fn": t6101_play},
		{"id": "T6106", "name": "음절 WAV 가져오기 설정(6056)", "fn": t6106_wav_import},
	]


func cleanup() -> void:
	for node in _made:
		if is_instance_valid(node):
			node.free()
	_made.clear()
	for bus_name in SoundScript.DUCKED_BUSES:
		var bus := AudioServer.get_bus_index(bus_name)
		if bus >= 0 and AudioServer.get_bus_effect_count(bus) > 0:
			var effect := AudioServer.get_bus_effect(bus, 0) as AudioEffectAmplify
			if effect != null:
				effect.volume_db = 0.0
	_tree = null


# ================================================================ 도우미

func _expect(errs: Array[String], cond: bool, msg: String) -> void:
	if not cond:
		errs.append(msg)


func _result(errs: Array[String]) -> String:
	return "OK" if errs.is_empty() else " / ".join(errs)


## 0.5초 무음(16비트 모노 44.1 kHz).
func _half_second() -> AudioStreamWAV:
	var wav := AudioStreamWAV.new()
	wav.format = AudioStreamWAV.FORMAT_16_BITS
	wav.mix_rate = 44100
	var data := PackedByteArray()
	data.resize(44100)
	wav.data = data
	return wav


## 트리에 붙은 새 Sound. 묶음 이름 → 파일 수로 무음 흉내를 건다.
func _voice_sound(counts: Dictionary = {}, ext: String = "wav") -> Node:
	var s: Node = SoundScript.new()
	s.record = true
	s.overrides_only = true
	_tree.root.add_child(s)
	_made.append(s)
	for bank in counts:
		for n in range(1, int(counts[bank]) + 1):
			s.stream_overrides[SoundKeys.voice_path(bank, n, ext)] = _half_second()
	return s


func _walk(s: Node, steps: int) -> void:
	for i in steps:
		s._process(STEP)


func _voice_lines(s: Node) -> Array[Dictionary]:
	var out: Array[Dictionary] = []
	for line in s.history:
		if line.get("slot", &"") == &"voice" and not line.get("stop", false):
			out.append(line)
	return out


func _stop_lines(s: Node) -> int:
	var count := 0
	for line in s.history:
		if line.get("slot", &"") == &"voice" and line.get("stop", false):
			count += 1
	return count


# ================================================================ T6100

func t6100_book() -> String:
	var errs: Array[String] = []
	var book := load(BOOK_PATH) as VoiceBook
	_expect(errs, book != null, "[1] %s가 VoiceBook이 아님" % BOOK_PATH)
	if book == null:
		return _result(errs)
	var seen := {}
	for person in book.people:
		var problem := VoiceBook.row_error(str(person), book.people[person])
		_expect(errs, problem == "", "[1] 줄 오류 %s" % problem)
		var row: Array = book.people[person]
		var sig := "%s|%s|%s" % [row[0], row[1], row[2]]
		_expect(errs, not seen.has(sig), "[3] %s와 %s의 (묶음, 반음, 빠르기)가 같음 %s" % [person, seen.get(sig, ""), sig])
		seen[sig] = person
	print("  INFO T6100 목소리 표 %d줄" % book.people.size())

	_expect(errs, VoiceBook.person_of("바르톨로의 누이 이네스") == "이네스", "[4] person_of 직함 이름")
	_expect(errs, VoiceBook.person_of("  클라라 ") == "클라라", "[4] person_of 공백")
	_expect(errs, VoiceBook.person_of("") == "" and VoiceBook.person_of("  ") == "", "[4] person_of 빈 이름")
	_expect(errs, VoiceBook.row_error("", [&"mid", 0, 10]) != "", "[4] 빈 열쇠가 맞음")
	_expect(errs, VoiceBook.row_error("가", [&"x", 0, 10]) != "" and VoiceBook.row_error("가", [&"mid", 5, 10]) != "" and VoiceBook.row_error("가", [&"mid", 0, 15]) != "", "[4] 나쁜 줄이 맞음")

	var made := VoiceBook.new()
	made.people = {"바르톨로의 누이 이네스": [&"low", 1, 10], "이네스": [&"mid", 2, 11]}
	var full := made.voice_of("바르톨로의 누이 이네스")
	_expect(errs, full.get("source") == &"full" and full.get("bank") == &"low" and full.get("semitones") == 1 and full.get("rate") == 10, "[4] 전체 이름 줄이 먼저: %s" % str(full))
	var person := made.voice_of("길드장의 아들 이네스")
	_expect(errs, person.get("source") == &"person" and person.get("bank") == &"mid" and person.get("semitones") == 2, "[4] 제 이름 줄: %s" % str(person))
	var fallback := made.voice_of("떠돌이 마르코")
	var expected := VoiceBook.default_voice("마르코")
	_expect(errs, fallback.get("source") == &"default" and fallback.get("bank") == expected["bank"] and fallback.get("semitones") == expected["semitones"], "[4] 기본 목소리: %s" % str(fallback))
	_expect(errs, made.voice_of("").is_empty() and made.voice_of("  ").is_empty(), "[4] 빈 이름이 빈 사전이 아님")

	_expect(errs, VoiceBook.fnv1a32("a".to_utf8_buffer()) == 0xE40C292C, "[5] fnv1a32(a) = %x" % VoiceBook.fnv1a32("a".to_utf8_buffer()))
	_expect(errs, VoiceBook.fnv1a32("abc".to_utf8_buffer()) == 0x1A47E90B, "[5] fnv1a32(abc) = %x" % VoiceBook.fnv1a32("abc".to_utf8_buffer()))
	var banks := {}
	for i in 200:
		var name := "이름%d" % i
		var voice := VoiceBook.default_voice(name)
		var again := VoiceBook.default_voice(name)
		_expect(errs, voice["bank"] == again["bank"] and voice["semitones"] == again["semitones"] and voice["rate"] == again["rate"], "[5] %s의 기본 목소리가 두 번 다름" % name)
		banks[voice["bank"]] = true
		_expect(errs, int(voice["semitones"]) >= -3 and int(voice["semitones"]) <= 3, "[5] 기본 반음 %s" % str(voice["semitones"]))
		_expect(errs, int(voice["rate"]) >= 9 and int(voice["rate"]) <= 12, "[5] 기본 빠르기 %s" % str(voice["rate"]))
	_expect(errs, banks.size() == 3 and banks.has(&"low") and banks.has(&"mid") and banks.has(&"high"), "[5] 기본 묶음이 low · mid · high 셋이 아님: %s" % str(banks.keys()))

	var unknown := {}
	for commission in CommissionLibrary.load_tree("res://data/commissions"):
		var speaker := commission.client_name
		if speaker.strip_edges() != "" and book.voice_of(speaker).get("source") == &"default":
			unknown[speaker] = true
	print("  INFO T6100 표에 없는 말하는 이 %d: %s" % [unknown.size(), ", ".join(unknown.keys())])
	return _result(errs)


# ================================================================ T6101

func t6101_play() -> String:
	var errs: Array[String] = []

	# ① 파일 없음: 줄은 적고(높이는 실제로 걸 값) 거짓, 숙임 없음.
	var empty := _voice_sound()
	_expect(errs, not empty.play_voice(&"high", 3.0), "[1] 파일 없는데 참")
	var lines := _voice_lines(empty)
	_expect(errs, lines.size() == 1, "[1] 줄 %d개" % lines.size())
	if lines.size() == 1:
		var line := lines[0]
		_expect(errs, line["key"] == &"high" and line["bus"] == &"Voice" and line["path"] == "" and line["slot"] == &"voice" and line["semitones"] == 3.0, "[1] 줄 꼴 %s" % str(line))
		_expect(errs, absf(float(line["pitch"]) - pow(2.0, 3.0 / 12.0)) <= 0.000001, "[1] pitch %s" % str(line["pitch"]))
	_expect(errs, not empty.voice_open(), "[1] 파일 없는데 열림")
	empty._process(0.05)
	_expect(errs, absf(SoundScript.duck_db(&"Music")) <= 0.001, "[1] 파일 없는데 숙임 %.2f" % SoundScript.duck_db(&"Music"))

	# ② mid 파일 여덟: 숙임, 앞 두 파일 피하기.
	var eight := _voice_sound({&"mid": 8})
	_expect(errs, eight.play_voice(&"mid", 0.0), "[2] 파일 있는데 거짓")
	eight._process(0.05)
	_expect(errs, absf(SoundScript.duck_db(&"Music") + 4.0) <= 0.01 and absf(SoundScript.duck_db(&"Ambience")) <= 0.001,
		"[2] 낸 뒤 숙임 Music %.2f · Ambience %.2f (기대 -4 · 0)" % [SoundScript.duck_db(&"Music"), SoundScript.duck_db(&"Ambience")])
	_walk(eight, 72)
	_expect(errs, absf(SoundScript.duck_db(&"Music")) <= 0.001, "[2] 숙임이 안 풀림 %.2f" % SoundScript.duck_db(&"Music"))
	eight.play_voice(&"mid", 0.0, false)
	eight._process(0.05)
	_expect(errs, absf(SoundScript.duck_db(&"Music")) <= 0.001, "[2] duck 거짓인데 숙임 %.2f" % SoundScript.duck_db(&"Music"))
	for i in 200:
		eight.play_voice(&"mid", 0.0, false)
	var picked := _voice_lines(eight)
	var distinct := {}
	var valid := {}
	for n in range(1, 9):
		valid[SoundKeys.voice_path(&"mid", n)] = true
	for i in picked.size():
		var path: String = picked[i]["path"]
		distinct[path] = true
		_expect(errs, valid.has(path), "[2] 경로 %s가 voice_path가 아님" % path)
		if i >= 1:
			_expect(errs, path != picked[i - 1]["path"], "[2] %d번째가 바로 앞과 같은 파일" % i)
		if i >= 2:
			_expect(errs, path != picked[i - 2]["path"], "[2] %d번째가 앞 둘째와 같은 파일" % i)
	_expect(errs, distinct.size() == 8, "[2] 나온 파일 %d개 (기대 8)" % distinct.size())

	# ③ 빈 묶음은 mid의 파일로, ④ ogg만 있으면 ogg.
	var fallback := _voice_sound({&"mid": 3})
	_expect(errs, fallback.play_voice(&"low", 0.0, false), "[3] low 없고 mid 있는데 거짓")
	var fl := _voice_lines(fallback)
	var mid_paths: Array[String] = [SoundKeys.voice_path(&"mid", 1), SoundKeys.voice_path(&"mid", 2), SoundKeys.voice_path(&"mid", 3)]
	_expect(errs, fl.size() == 1 and fl[0]["key"] == &"low" and mid_paths.has(fl[0]["path"]), "[3] 줄 %s" % str(fl))
	var ogg := _voice_sound({&"mid": 2}, "ogg")
	ogg.play_voice(&"mid", 0.0, false)
	var ol := _voice_lines(ogg)
	_expect(errs, ol.size() == 1 and (ol[0]["path"] == SoundKeys.voice_path(&"mid", 1, "ogg") or ol[0]["path"] == SoundKeys.voice_path(&"mid", 2, "ogg")), "[4] ogg 경로 %s" % str(ol))

	# ⑤ 입은 하나: 앞 재생기는 0.03초 안에 멈추고 끊김 줄은 없고, 열림은 지금 재생기의 것.
	var mouth := _voice_sound({&"mid": 4})
	mouth.play_voice(&"mid", 0.0, false)
	_walk(mouth, 6)
	var prev: int = mouth._voice_cur
	mouth.play_voice(&"mid", 0.0, false)
	_walk(mouth, 4)
	var alive := 0
	for player in mouth._voice_players:
		if player.playing:
			alive += 1
	_expect(errs, not mouth._voice_players[prev].playing, "[5] 앞 재생기가 0.03초 안에 안 멈춤")
	_expect(errs, alive <= 1, "[5] 울리는 재생기 %d개" % alive)
	_expect(errs, _stop_lines(mouth) == 0, "[5] 밀려난 앞 음절에 끊김 줄이 적힘")
	_walk(mouth, 6)
	_expect(errs, mouth.voice_open(), "[5] 앞 재생기의 페이드가 끝난 걸음(0.08초)에 열림이 꺼짐")
	mouth.stop_voice()
	_expect(errs, _stop_lines(mouth) == 1, "[5] 끊김 줄 %d개 (기대 1)" % _stop_lines(mouth))

	# ⑥ 상한: −6반음으로 낸 음절은 시계로 0.15초에 닫힌다.
	var cap := _voice_sound({&"mid": 2})
	cap.play_voice(&"mid", -6.0, false)
	_walk(cap, 13)
	_expect(errs, cap.voice_open(), "[6] 0.11초에 닫힘")
	_walk(cap, 5)
	_expect(errs, not cap.voice_open(), "[6] 0.15초에도 열림")
	_expect(errs, _stop_lines(cap) == 0, "[6] 상한에 끊김 줄이 적힘")

	# ⑦ stop_voice · cancel_voice(주인).
	var stopper := _voice_sound({&"mid": 3})
	stopper.play_voice(&"mid", 0.0, false)
	stopper.stop_voice()
	_expect(errs, _stop_lines(stopper) == 1 and not stopper.voice_open(), "[7] stop_voice 줄 %d" % _stop_lines(stopper))
	var stop_line: Dictionary = stopper.history.back()
	_expect(errs, stop_line == {"key": &"", "slot": &"voice", "stop": true}, "[7] 끊김 줄 꼴 %s" % str(stop_line))
	stopper.stop_voice()
	_expect(errs, _stop_lines(stopper) == 1, "[7] 닫힌 뒤 stop_voice가 줄을 더함")
	stopper.play_voice_after(0.2, &"mid", 0.0)
	stopper.cancel_voice()
	var before := _voice_lines(stopper).size()
	_walk(stopper, 36)
	_expect(errs, _voice_lines(stopper).size() == before, "[7] cancel_voice 뒤 새 줄")
	var owners := _voice_sound({&"mid": 3, &"high": 3})
	owners.play_voice_after(0.1, &"mid", 1.0, 1)
	owners.play_voice_after(0.2, &"high", 2.0, 2)
	owners.cancel_voice(1)
	_walk(owners, 36)
	var ow := _voice_lines(owners)
	_expect(errs, ow.size() == 1 and ow[0]["key"] == &"high", "[7] 주인 1을 지웠는데 줄 %s" % str(ow))
	var held := _voice_sound({&"mid": 3})
	held.play_voice(&"mid", 0.0, false, 2)
	held.cancel_voice(1)
	_expect(errs, _stop_lines(held) == 0 and held.voice_open(), "[7] 남의 주인 cancel이 열린 음절을 끊음")
	held.cancel_voice(2)
	_expect(errs, _stop_lines(held) == 1, "[7] 제 주인 cancel의 끊김 줄 %d" % _stop_lines(held))

	# ⑧ enter_scene은 늦춘 음절을 지우고 열린 음절에 끊김 줄을 적는다.
	var scene := _voice_sound({&"mid": 3})
	scene.play_voice(&"mid", 0.0, false)
	scene.play_voice_after(0.2, &"mid", 0.0)
	scene.enter_scene(&"duel")
	_expect(errs, scene.delayed_count() == 0 and _stop_lines(scene) == 1 and not scene.voice_open(), "[8] enter_scene 뒤 늦춘 %d · 끊김 %d" % [scene.delayed_count(), _stop_lines(scene)])
	var scene_before := _voice_lines(scene).size()
	_walk(scene, 36)
	_expect(errs, _voice_lines(scene).size() == scene_before, "[8] 장면 뒤 새 음절")

	# ⑨ 난수 가름: 목소리를 끼워도 효과음 변주의 차례는 같다.
	var plain := _voice_sound()
	var mixed := _voice_sound({&"mid": 5})
	for s in [plain, mixed]:
		for n in range(1, 4):
			s.stream_overrides[SoundKeys.sfx_path(&"duel_whiff", "wav", n)] = _half_second()
	for i in 50:
		plain.play(&"duel_whiff")
		mixed.play_voice(&"mid", 0.0, false)
		mixed.play(&"duel_whiff")
	var plain_paths: Array[String] = []
	var mixed_paths: Array[String] = []
	for line in plain.history:
		plain_paths.append(str(line["path"]))
	for line in mixed.history:
		if line.get("slot", &"") != &"voice":
			mixed_paths.append(str(line["path"]))
	_expect(errs, plain_paths == mixed_paths, "[9] 목소리를 끼웠더니 효과음 변주의 차례가 달라짐")

	# ⑩ 미리 듣기: mid 0반음, 숙이지 않음.
	var preview := _voice_sound({&"mid": 2})
	preview.preview_voice()
	preview._process(0.05)
	var pl := _voice_lines(preview)
	_expect(errs, pl.size() == 1 and pl[0]["key"] == &"mid" and pl[0]["semitones"] == 0.0, "[10] 미리 듣기 줄 %s" % str(pl))
	_expect(errs, absf(SoundScript.duck_db(&"Music")) <= 0.001, "[10] 미리 듣기가 숙임 %.2f" % SoundScript.duck_db(&"Music"))
	return _result(errs)


# ================================================================ T6106

func t6106_wav_import() -> String:
	var errs: Array[String] = []
	var imports: Array[String] = []
	if DirAccess.dir_exists_absolute(SoundKeys.VOICE_DIR):
		for dir_name in DirAccess.get_directories_at(SoundKeys.VOICE_DIR):
			var dir_path := SoundKeys.VOICE_DIR.path_join(dir_name)
			for file_name in DirAccess.get_files_at(dir_path):
				if file_name.ends_with(".wav.import"):
					imports.append(dir_path.path_join(file_name))
	print("  INFO T6106 음절 .import %d개" % imports.size())
	for path in imports:
		var cfg := ConfigFile.new()
		var err: int = cfg.load(path)
		_expect(errs, err == OK, "%s를 읽지 못함(%d)" % [path, err])
		if err != OK:
			continue
		var compress: Variant = cfg.get_value("params", WAV_COMPRESS_KEY, null)
		_expect(errs, compress != null and int(compress) == WAV_COMPRESS_OFF, "%s의 %s가 %s (기대 %d)" % [path, WAV_COMPRESS_KEY, str(compress), WAV_COMPRESS_OFF])
		var loop: Variant = cfg.get_value("params", WAV_LOOP_KEY, null)
		_expect(errs, loop != null and int(loop) == WAV_LOOP_OFF, "%s의 %s가 %s (기대 %d)" % [path, WAV_LOOP_KEY, str(loop), WAV_LOOP_OFF])
	return _result(errs)
