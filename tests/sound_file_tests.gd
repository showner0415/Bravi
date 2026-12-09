extends RefCounted
## T6160~T6164: 넣는 표 `tools/sound/audio_table.txt`와 assets/audio의 파일(계획 A02b C1, 결정 6184~6195).
## 표의 줄이 pending이면 파일이 아직 없는 것 — 파일 0개일 때 T6161~T6164는 INFO 한 줄로 통과한다(T6049와 같은 꼴).

const TABLE_PATH := "res://tools/sound/audio_table.txt"
const MANIFEST_PATH := "res://assets/MANIFEST.md"
const AUDIO_ROOT := "res://assets/audio"
const FIELDS := 11
const MID_COUNT := 8
const KINDS: Array[String] = ["sfx", "voice", "loop", "sting", "amb"]
const STATES: Array[String] = ["in", "pending"]
## C3에서 참으로: 표의 모든 줄이 in이어야 한다.
const ALL_IN := false
const PEAK_TOLERANCE_DB := 0.3
const LEAD_MAX_MS := 5.0
const LONG_CLOSING: Array[String] = ["closing_chapter_page", "closing_next_day"]
const LIMIT_LOOP_SEC := 180.0
const LIMIT_STING_SEC := 15.0
const LIMIT_AMB_SEC := 60.0
const VOICE_MIN_SEC := 0.06
const VOICE_MAX_SEC := 0.15

var _tree: SceneTree


func list(tree: SceneTree) -> Array:
	_tree = tree
	return [
		{"id": "T6160", "name": "넣는 표와 파일: 이름 전부 · 이름 규칙 · in은 파일이 있음 · 표 밖 파일 없음", "fn": t6160_table},
		{"id": "T6161", "name": "넣은 파일의 형식: WAV 16비트 · 44.1 kHz · 모노, OGG 반복", "fn": t6161_format},
		{"id": "T6162", "name": "넣은 파일의 길이 상한(9.4)", "fn": t6162_length},
		{"id": "T6163", "name": "넣은 파일의 앞 무음 · 봉우리 · OGG .import", "fn": t6163_peak_import},
		{"id": "T6164", "name": "넣은 파일마다 MANIFEST에 한 줄", "fn": t6164_manifest},
	]


func cleanup() -> void:
	_tree = null


# ================================================================ 도우미

func _expect(errs: Array[String], cond: bool, msg: String) -> void:
	if not cond:
		errs.append(msg)


func _result(errs: Array[String]) -> String:
	return "OK" if errs.is_empty() else " / ".join(errs)


## 표를 칸 이름의 사전 줄로 읽는다. 머리 줄과 빈 줄은 건너뛴다.
func _rows(errs: Array[String]) -> Array:
	var rows: Array = []
	var file := FileAccess.open(TABLE_PATH, FileAccess.READ)
	if file == null:
		errs.append("%s를 열지 못함(%d)" % [TABLE_PATH, FileAccess.get_open_error()])
		return rows
	var line_no := 0
	while not file.eof_reached():
		var line: String = file.get_line().trim_suffix("\r")
		line_no += 1
		if line_no == 1 or line.strip_edges() == "":
			continue
		var f: PackedStringArray = line.split("\t", true)
		if f.size() != FIELDS:
			errs.append("표 %d행의 칸이 %d (기대 %d)" % [line_no, f.size(), FIELDS])
			continue
		rows.append({
			"out": f[0], "kind": f[1], "src": f[2], "axis": f[3], "target": f[4], "len_ms": f[5],
			"fade_ms": f[6], "xfade_ms": f[7], "in_s": f[8], "out_s": f[9], "state": f[10],
		})
	return rows


func _in_rows(rows: Array) -> Array:
	var made: Array = []
	for row in rows:
		var r: Dictionary = row
		if str(r["state"]) == "in":
			made.append(r)
	return made


## 효과음 줄의 열쇠: `<열쇠>` 또는 `<열쇠>_<n>`. 아니면 빈 이름.
func _key_of(out: String) -> StringName:
	var stem: String = out.get_file().get_basename()
	if SoundKeys.KEYS.has(StringName(stem)):
		return StringName(stem)
	var cut: int = stem.rfind("_")
	if cut > 0 and stem.substr(cut + 1).is_valid_int() and SoundKeys.KEYS.has(StringName(stem.substr(0, cut))):
		return StringName(stem.substr(0, cut))
	return &""


## assets/audio 아래의 파일(.import 뺌)을 "assets/..." 꼴로.
func _walk(dir_path: String, found: Array[String]) -> void:
	if not DirAccess.dir_exists_absolute(dir_path):
		return
	for file_name in DirAccess.get_files_at(dir_path):
		if not file_name.ends_with(".import"):
			found.append(dir_path.path_join(file_name).trim_prefix("res://"))
	for sub in DirAccess.get_directories_at(dir_path):
		_walk(dir_path.path_join(sub), found)


func _wav_seconds(wav: AudioStreamWAV) -> float:
	return float(wav.data.size()) / 2.0 / float(wav.mix_rate)


## 코드가 아는 이름 전부(① 용 — 변주 파일은 빠짐).
func _expected_outs() -> Array[String]:
	var names: Array[String] = []
	for key in SoundKeys.KEYS:
		names.append(SoundKeys.sfx_path(key, "wav", 1).trim_prefix("res://"))
	for cue in SoundKeys.MUSIC_LOOPS:
		names.append(SoundKeys.music_path(cue, "ogg").trim_prefix("res://"))
	for cue in SoundKeys.STINGS:
		names.append(SoundKeys.music_path(cue, "ogg").trim_prefix("res://"))
	for place in SoundKeys.AMBIENCE_PLACES:
		names.append(SoundKeys.ambience_path(place, "ogg").trim_prefix("res://"))
	for n in range(1, MID_COUNT + 1):
		names.append(SoundKeys.voice_path(&"mid", n, "wav").trim_prefix("res://"))
	return names


# ================================================================ T6160

func t6160_table() -> String:
	var errs: Array[String] = []
	var rows: Array = _rows(errs)
	_expect(errs, not rows.is_empty(), "[0] 표에 줄이 없음")
	var count_of := {}
	var pending := 0
	for row in rows:
		var r: Dictionary = row
		var out: String = str(r["out"])
		count_of[out] = int(count_of.get(out, 0)) + 1
		_expect(errs, KINDS.has(str(r["kind"])), "[2] %s의 kind가 %s" % [out, str(r["kind"])])
		_expect(errs, STATES.has(str(r["state"])), "[2] %s의 state가 %s" % [out, str(r["state"])])
		_expect(errs, str(r["target"]).is_valid_float(), "[2] %s의 target이 수가 아님" % out)
		_expect(errs, str(r["src"]) != "" and str(r["axis"]) != "", "[2] %s의 src · axis가 빔" % out)
		if str(r["state"]) == "pending":
			pending += 1
		errs.append_array(_name_errors(r))
	# ① 이름 전부를 한 번씩
	var expected: Array[String] = _expected_outs()
	for name in expected:
		var n: int = int(count_of.get(name, 0))
		_expect(errs, n == 1, "[1] %s가 표에 %d번 (기대 1)" % [name, n])
	for out_name in count_of:
		_expect(errs, int(count_of[out_name]) == 1, "[1] %s가 표에 %d번 겹침" % [str(out_name), int(count_of[out_name])])
	# ③ in은 파일이 있고, pending은 센다
	for row in _in_rows(rows):
		var r2: Dictionary = row
		_expect(errs, FileAccess.file_exists("res://" + str(r2["out"])), "[3] in인 %s의 파일이 없음" % str(r2["out"]))
	print("  INFO T6160 표 %d줄 · in %d · pending %d" % [rows.size(), rows.size() - pending, pending])
	if ALL_IN:
		_expect(errs, pending == 0, "[3] pending이 %d줄 남음" % pending)
	# ④ 표 밖 파일 없음 · mp3 없음
	var in_table := {}
	for row in rows:
		in_table[str((row as Dictionary)["out"])] = true
	var files: Array[String] = []
	_walk(AUDIO_ROOT, files)
	for path in files:
		_expect(errs, in_table.has(path), "[4] %s가 표에 없음" % path)
		_expect(errs, not path.ends_with(".mp3"), "[4] mp3 원본이 게임 폴더에 들어옴: %s" % path)
	return _result(errs)


## 이름 규칙(9.5): 폴더 · 머리말 · 확장자 · 변주 번호.
func _name_errors(r: Dictionary) -> Array[String]:
	var errs: Array[String] = []
	var out: String = str(r["out"])
	var kind: String = str(r["kind"])
	var stem: String = out.get_file().get_basename()
	var ext: String = out.get_extension()
	match kind:
		"sfx":
			_expect(errs, out.begins_with("assets/audio/sfx/") and ext == "wav", "[2] 효과음 %s의 폴더 · 확장자" % out)
			var key: StringName = _key_of(out)
			_expect(errs, key != &"", "[2] %s가 소리 열쇠 이름이 아님" % out)
			if key != &"":
				if stem != String(key):
					var n: int = int(stem.substr(String(key).length() + 1))
					_expect(errs, SoundKeys.variation_of(key) != SoundKeys.Variation.NONE, "[2] 변주 없는 열쇠에 번호 파일 %s" % out)
					_expect(errs, n >= 2 and n <= SoundKeys.MAX_FILES, "[2] %s의 변주 번호가 2~%d 밖" % [out, SoundKeys.MAX_FILES])
		"voice":
			var ok := false
			for bank in SoundKeys.VOICE_BANKS:
				var head: String = "assets/audio/voice/%s/%s_" % [bank, bank]
				if out.begins_with(head) and ext == "wav":
					var n2: String = stem.substr(String(bank).length() + 1)
					ok = n2.length() == 2 and n2.is_valid_int() and int(n2) >= 1 and int(n2) <= SoundKeys.VOICE_MAX_FILES
			_expect(errs, ok, "[2] 음절 %s의 이름 규칙" % out)
		"loop":
			_expect(errs, out.begins_with("assets/audio/music/") and ext == "ogg" and SoundKeys.MUSIC_LOOPS.has(StringName(stem)), "[2] 반복 곡 %s의 이름 규칙" % out)
		"sting":
			_expect(errs, out.begins_with("assets/audio/music/") and ext == "ogg" and SoundKeys.STINGS.has(StringName(stem)), "[2] 짧은 곡 %s의 이름 규칙" % out)
		"amb":
			var place: String = stem.trim_prefix("amb_")
			_expect(errs, out.begins_with("assets/audio/ambience/amb_") and ext == "ogg" and SoundKeys.AMBIENCE_PLACES.has(StringName(place)), "[2] 환경음 %s의 이름 규칙" % out)
	return errs


# ================================================================ T6161

func t6161_format() -> String:
	var errs: Array[String] = []
	var rows: Array = _in_rows(_rows(errs))
	if rows.is_empty():
		print("  INFO T6161 넣은 파일 0개")
		return _result(errs)
	for row in rows:
		var r: Dictionary = row
		var out: String = str(r["out"])
		var kind: String = str(r["kind"])
		var res: Resource = load("res://" + out)
		if kind == "sfx" or kind == "voice":
			var wav := res as AudioStreamWAV
			_expect(errs, wav != null, "[1] %s가 AudioStreamWAV가 아님" % out)
			if wav == null:
				continue
			_expect(errs, wav.format == AudioStreamWAV.FORMAT_16_BITS, "[1] %s의 형식이 16비트가 아님(%d)" % [out, wav.format])
			_expect(errs, wav.mix_rate == 44100, "[1] %s의 mix_rate가 %d" % [out, wav.mix_rate])
			_expect(errs, not wav.stereo, "[1] %s가 모노가 아님" % out)
		else:
			var ogg := res as AudioStreamOggVorbis
			_expect(errs, ogg != null, "[1] %s가 AudioStreamOggVorbis가 아님" % out)
			if ogg == null:
				continue
			_expect(errs, ogg.get_length() > 0.0, "[1] %s의 길이가 0" % out)
			if kind == "sting":
				_expect(errs, not ogg.loop, "[1] 짧은 곡 %s가 반복함" % out)
			else:
				_expect(errs, ogg.loop and is_zero_approx(ogg.loop_offset), "[1] %s의 반복(loop %s · offset %.3f)" % [out, str(ogg.loop), ogg.loop_offset])
	return _result(errs)


# ================================================================ T6162

func t6162_length() -> String:
	var errs: Array[String] = []
	var rows: Array = _in_rows(_rows(errs))
	if rows.is_empty():
		print("  INFO T6162 넣은 파일 0개")
		return _result(errs)
	var voice_max: float = VOICE_MAX_SEC * pow(2.0, float(SoundKeys.VOICE_SEMITONE_MIN) / 12.0)
	for row in rows:
		var r: Dictionary = row
		var out: String = str(r["out"])
		var kind: String = str(r["kind"])
		var res: Resource = load("res://" + out)
		if kind == "sfx":
			var wav := res as AudioStreamWAV
			if wav == null:
				errs.append("[1] %s를 못 읽음" % out)
				continue
			var key: StringName = _key_of(out)
			var limit := 0.6
			if SoundKeys.slot_of(key) <= 3:
				limit = 1.0
			elif LONG_CLOSING.has(String(key)):
				limit = 0.8
			var sec: float = _wav_seconds(wav)
			_expect(errs, sec <= limit + 0.001, "[1] %s가 %.3f초(상한 %.1f)" % [out, sec, limit])
		elif kind == "voice":
			var vwav := res as AudioStreamWAV
			if vwav == null:
				errs.append("[2] %s를 못 읽음" % out)
				continue
			var vsec: float = _wav_seconds(vwav)
			_expect(errs, vsec >= VOICE_MIN_SEC and vsec <= voice_max, "[2] 음절 %s가 %.3f초(%.2f~%.3f)" % [out, vsec, VOICE_MIN_SEC, voice_max])
		else:
			var ogg := res as AudioStreamOggVorbis
			if ogg == null:
				errs.append("[3] %s를 못 읽음" % out)
				continue
			var limit_sec := LIMIT_LOOP_SEC
			if kind == "sting":
				limit_sec = LIMIT_STING_SEC
			elif kind == "amb":
				limit_sec = LIMIT_AMB_SEC
			_expect(errs, ogg.get_length() <= limit_sec, "[3] %s가 %.1f초(상한 %.0f)" % [out, ogg.get_length(), limit_sec])
	return _result(errs)


# ================================================================ T6163

func t6163_peak_import() -> String:
	var errs: Array[String] = []
	var rows: Array = _in_rows(_rows(errs))
	if rows.is_empty():
		print("  INFO T6163 넣은 파일 0개")
		return _result(errs)
	for row in rows:
		var r: Dictionary = row
		var out: String = str(r["out"])
		var kind: String = str(r["kind"])
		if kind == "sfx" or kind == "voice":
			var wav := load("res://" + out) as AudioStreamWAV
			if wav == null:
				errs.append("[1] %s를 못 읽음" % out)
				continue
			var peak := 0
			var count: int = wav.data.size() / 2
			for i in count:
				var v: int = absi(wav.data.decode_s16(i * 2))
				if v > peak:
					peak = v
			if peak == 0:
				errs.append("[1] %s가 무음" % out)
				continue
			var peak_db: float = linear_to_db(float(peak) / 32768.0)
			var target: float = float(str(r["target"]))
			_expect(errs, absf(peak_db - target) <= PEAK_TOLERANCE_DB, "[1] %s의 봉우리 %.2f dB (표 %.1f)" % [out, peak_db, target])
			var slot: int = 0
			if kind == "sfx":
				slot = SoundKeys.slot_of(_key_of(out))
			if kind == "voice" or slot == 1 or slot == 2:
				var thr: float = float(peak) * 0.01
				var first := -1
				for j in count:
					if absf(float(wav.data.decode_s16(j * 2))) >= thr:
						first = j
						break
				var lead_ms: float = float(first) * 1000.0 / float(wav.mix_rate)
				_expect(errs, first >= 0 and lead_ms <= LEAD_MAX_MS, "[2] %s의 앞 무음 %.2f ms (상한 %.0f)" % [out, lead_ms, LEAD_MAX_MS])
		else:
			var cfg := ConfigFile.new()
			var err: int = cfg.load("res://" + out + ".import")
			_expect(errs, err == OK, "[3] %s.import를 읽지 못함(%d)" % [out, err])
			if err != OK:
				continue
			var want_loop: bool = kind != "sting"
			var loop: Variant = cfg.get_value("params", "loop", null)
			_expect(errs, loop != null and bool(loop) == want_loop, "[3] %s.import의 loop가 %s (기대 %s)" % [out, str(loop), str(want_loop)])
			if want_loop:
				var offset: Variant = cfg.get_value("params", "loop_offset", null)
				_expect(errs, offset != null and is_zero_approx(float(offset)), "[3] %s.import의 loop_offset이 %s (기대 0)" % [out, str(offset)])
	return _result(errs)


# ================================================================ T6164

func t6164_manifest() -> String:
	var errs: Array[String] = []
	var files: Array[String] = []
	_walk(AUDIO_ROOT, files)
	if files.is_empty():
		print("  INFO T6164 audio 파일 0개")
		return _result(errs)
	var text: String = FileAccess.get_file_as_string(MANIFEST_PATH)
	_expect(errs, text != "", "[0] %s를 읽지 못함" % MANIFEST_PATH)
	var lines: PackedStringArray = text.split("\n")
	for path in files:
		var needle: String = "| `%s` |" % path.trim_prefix("assets/")
		var n := 0
		for line in lines:
			if line.begins_with(needle):
				n += 1
		_expect(errs, n == 1, "[1] %s의 MANIFEST 줄이 %d (기대 1)" % [path, n])
	return _result(errs)
