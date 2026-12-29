extends SceneTree
## 헤드리스 테스트 러너.
## 실행: powershell -ExecutionPolicy Bypass -File tests/run_tests.ps1
##   (클래스 캐시 갱신 → 이 스크립트 실행 → 아래 통과 판정을 한 번에 한다.)
## 직접 실행: <godot> --headless --path <프로젝트> --script res://tests/run_tests.gd --quit-after 6000
##   새 class_name 스크립트를 더한 뒤에는 먼저 <godot> --headless --path <프로젝트> --import 로
##   클래스 캐시(.godot/, 깃에 없음)를 갱신해야 한다. 안 하면 테스트 파일이 파스 오류로 로드되지 않는다.
## 통과 판정: 종료 코드 0, 마지막 줄 "ALL PASS n/n", 출력에 SCRIPT ERROR / ERROR: 없음.
## 오토로드 GameSession이 떠 있으면 저장을 끄고 돈다(save_path를 비운다). 실제 저장 파일을 읽지 않는다.
## 오토로드 Settings도 path를 비워 설정 파일을 적지 않고 조작을 처음 값으로 돌린다(detach_for_run, 계획 S03 결정 523).

const TEST_FILES: Array[String] = [
	"res://tests/project_tests.gd",
	"res://tests/core_tests.gd",
	"res://tests/commission_tests.gd",
	"res://tests/scene_tests.gd",
	"res://tests/flow_tests.gd",
	"res://tests/day_tests.gd",
	"res://tests/part_tests.gd",
	"res://tests/bind_tests.gd",
	"res://tests/lunge_tests.gd",
	"res://tests/reputation_tests.gd",
	"res://tests/haggle_tests.gd",
	"res://tests/save_tests.gd",
	"res://tests/client_line_tests.gd",
	"res://tests/safety_tests.gd",
	"res://tests/tidy_tests.gd",
	"res://tests/opponent_art_tests.gd",
	"res://tests/curve_check_tests.gd",
	"res://tests/stage_tests.gd",
	"res://tests/hand_tests.gd",
	"res://tests/manuscript_tests.gd",
	"res://tests/counter_art_tests.gd",
	"res://tests/second_opponent_tests.gd",
	"res://tests/third_opponent_tests.gd",
	"res://tests/pattern_tests.gd",
	"res://tests/pattern_cell_tests.gd",
	"res://tests/opening_chance_tests.gd",
	"res://tests/painted_ui_tests.gd",
	"res://tests/settings_tests.gd",
	"res://tests/pause_tests.gd",
	"res://tests/controls_tests.gd",
	"res://tests/display_tests.gd",
	"res://tests/counter_pages_tests.gd",
	"res://tests/part_effect_tests.gd",
	"res://tests/style_tests.gd",
	"res://tests/practice_screen_tests.gd",
	"res://tests/fourth_opponent_tests.gd",
	"res://tests/state_hint_tests.gd",
	"res://tests/mark_shape_tests.gd",
	"res://tests/fifth_opponent_tests.gd",
	"res://tests/spar_tests.gd",
	"res://tests/feint_tests.gd",
	"res://tests/sixth_opponent_tests.gd",
	"res://tests/withdraw_tests.gd",
	"res://tests/seventh_opponent_tests.gd",
	"res://tests/court_noble_tests.gd",
	"res://tests/pair_tests.gd",
	"res://tests/thirteenth_opponent_tests.gd",
	"res://tests/fourteenth_opponent_tests.gd",
	"res://tests/fifteenth_opponent_tests.gd",
	"res://tests/sixteenth_opponent_tests.gd",
	"res://tests/seventeenth_opponent_tests.gd",
	"res://tests/eighteenth_opponent_tests.gd",
	"res://tests/nineteenth_opponent_tests.gd",
	"res://tests/hold_tests.gd",
	"res://tests/week_tests.gd",
	"res://tests/stage6_tests.gd",
	"res://tests/cover_tests.gd",
	"res://tests/eighth_opponent_tests.gd",
	"res://tests/hit_feel_tests.gd",
	"res://tests/hit_art_tests.gd",
	"res://tests/ambient_motion_tests.gd",
	"res://tests/opponent_breath_tests.gd",
	"res://tests/stage_motion_tests.gd",
	"res://tests/contact_tests.gd",
	"res://tests/sequel_tests.gd",
	"res://tests/sequel2_tests.gd",
	"res://tests/swing_motion_tests.gd",
	"res://tests/meet_tests.gd",
	"res://tests/ninth_opponent_tests.gd",
	"res://tests/injury_tests.gd",
	"res://tests/ward_tests.gd",
	"res://tests/boar_drive_tests.gd",
	"res://tests/closing_tests.gd",
	"res://tests/tale_tests.gd",
	"res://tests/week2_frame_tests.gd",
	"res://tests/measure_bot_tests.gd",
	"res://tests/disarm_tests.gd",
	"res://tests/habit_tests.gd",
	"res://tests/story_tests.gd",
	"res://tests/story_screen_tests.gd",
	"res://tests/chapter_tests.gd",
	"res://tests/tenth_opponent_tests.gd",
	"res://tests/eleventh_opponent_tests.gd",
	"res://tests/twelfth_opponent_tests.gd",
	"res://tests/chain_tests.gd",
	"res://tests/long_frame_tests.gd",
	"res://tests/character_tests.gd",
	"res://tests/score_script_tests.gd",
	"res://tests/audio_tests.gd",
	"res://tests/text_reveal_tests.gd",
	"res://tests/murmur_tests.gd",
	"res://tests/sound_file_tests.gd",
	"res://tests/modifier_tests.gd",
	"res://tests/sequence_tests.gd",
	"res://tests/timed_tests.gd",
	"res://tests/provoke_tests.gd",
	"res://tests/close_avoid_tests.gd",
	"res://tests/flourish_tests.gd",
	"res://tests/shop_tests.gd",
	"res://tests/apprentice_tests.gd",
	"res://tests/overlay_tests.gd",
	"res://tests/swap_tests.gd",
	"res://tests/swap_mod_tests.gd",
	"res://tests/pool_mod_tests.gd",
	"res://tests/swap_main_tests.gd",
	"res://tests/meter_mod_tests.gd",
	"res://tests/extra_order_tests.gd",
	"res://tests/input_buffer_tests.gd",
	"res://tests/story_words_tests.gd",
	"res://tests/difficulty_path_tests.gd",
]

## 통계 층: 봇이 판을 여러 번 치르는 테스트(계획 Q01 D5). --layer=fast|stats가 있을 때만 가른다. 없으면 전부 돈다.
const STATS_IDS: PackedStringArray = ["T13", "T20", "T90", "T43", "T46", "T48", "T50", "T226", "T205"]

var _started := false
var _finished := false
var _suites: Array = []
var _exit_code := 0
var _quit_at_msec := 0
var _hushed := false

## 테스트가 끝난 뒤 종료까지 기다리는 실제 시간(밀리초).
## 비프음 재생 객체는 오디오 스레드가 놓아 준다. 바로 끝내면 가끔 누수 경고가 찍힌다.
## 진짜 소리 파일이 든 뒤로는 300으로 모자랐다(조각 B에서 자원 1개가 남음 — A02b C2, 선례는 part_counter_shots의 1초).
const QUIT_DELAY_MSEC := 1000


func _process(_delta: float) -> bool:
	if _started:
		if not _finished:
			# 첫 호출이 런타임 오류로 중단됐다. 그대로 두면 --quit-after가 종료 코드 0으로 끝낸다.
			_finished = true
			print("FAILED (러너가 런타임 오류로 중단됨)")
			quit(1)
			return true
		if Time.get_ticks_msec() < _quit_at_msec:
			return false
		if not _hushed:
			# 마지막 테스트의 화면이 미뤄 건 소리(폐점의 장부 줄 · 동전)는 테스트가 끝난 뒤의 프레임에야 울린다 — 다 울리기 시작한 뒤에 놓고 한 번 더 기다린다(save_tests만 돌 때 "resources still in use at exit", Q02g).
			_hushed = true
			preload("res://tests/quiet_exit.gd").hush(root)
			_quit_at_msec = Time.get_ticks_msec() + QUIT_DELAY_MSEC
			return false
		quit(_exit_code)
		return true
	_started = true

	# 오토로드 GameSession이 떠 있으면 저장을 끈다. 테스트가 붙인 처음 화면이 실제 저장 파일을 읽지 않게 한다
	# (스모크와 같은 장치). --script 실행에 오토로드가 뜨는지에 기대지 않는다: 없으면 할 일이 없다.
	var session := root.get_node_or_null(^"GameSession")
	if session == null:
		print("RUNNER 저장: 오토로드 GameSession 없음")
	else:
		print("RUNNER 저장: 오토로드 GameSession 있음, save_path '%s'를 비움" % str(session.get("save_path")))
		session.set("save_path", "")

	# 자동 로드 Settings도 쓰기를 끈다(path가 빈 글이면 save()가 적지 않는다. 계획 S01 결정 500).
	var settings := root.get_node_or_null(^"Settings")
	if settings == null:
		print("RUNNER 설정: 오토로드 Settings 없음")
	else:
		print("RUNNER 설정: 오토로드 Settings 있음, path '%s'를 비우고 조작을 처음 값으로" % str(settings.get("path")))
		if settings.has_method("detach_for_run"):
			settings.call("detach_for_run")
		else:
			settings.set("path", "")

	var only := _only_tokens()
	var layer := _layer_arg()
	if layer != "" and layer != "fast" and layer != "stats":
		print("FAIL (--layer는 fast 또는 stats) '%s'" % layer)
		print("FAILED 1/1")
		_finished = true
		quit(1)
		return true
	var layer_kept := 0
	var layer_dropped := 0
	var kept_ids: PackedStringArray = []
	var tests: Array = []
	for path in TEST_FILES:
		if not only.is_empty() and not _matches(path, only):
			continue
		if not ResourceLoader.exists(path):
			continue
		var script: GDScript = load(path)
		# 파스 오류가 난 스크립트는 null이 아니라 인스턴스를 만들 수 없는 GDScript로 돌아온다.
		if script == null or not script.can_instantiate():
			print("FAIL (로드 실패) %s" % path)
			print("FAILED 1/1")
			_finished = true
			quit(1)
			return true
		var suite: Object = script.new()
		_suites.append(suite)  # 테스트 Callable이 살아 있도록 붙잡아 둔다
		var listed: Array = suite.call("list", self)
		if layer != "":
			var kept: Array = []
			for entry in listed:
				var id := String(entry["id"])
				if STATS_IDS.has(id) == (layer == "stats"):
					kept.append(entry)
					kept_ids.append(id)
				else:
					layer_dropped += 1
			layer_kept += kept.size()
			print("FILE,%s,%d" % [path.get_file().get_basename(), kept.size()])
			listed = kept
		tests.append_array(listed)

	if layer != "":
		print("LAYER,%s,%d,%d" % [layer, layer_kept, layer_dropped])
		if layer == "stats" and only.is_empty():
			var mismatch := _stats_mismatch(kept_ids)
			if mismatch != "":
				print("FAIL (통계 층의 id가 STATS_IDS와 다르다) %s" % mismatch)
				print("FAILED 1/1")
				_finished = true
				quit(1)
				return true

	var failed := 0
	# 계획 092 C0-1: 느린 테스트를 찾기 위한 시간 줄. 변수가 없으면 출력은 그대로다.
	var print_times: bool = OS.get_environment("BRAVI_TEST_TIMES") == "1"
	for t in tests:
		var t_start_us: int = Time.get_ticks_usec()
		var result: Variant = t["fn"].call()
		if print_times:
			print("time,%s,%.1f" % [t["id"], float(Time.get_ticks_usec() - t_start_us) / 1000.0])
		# 통과는 "OK"다. 런타임 오류로 중단된 함수는 ""나 null을 돌려주므로 실패로 본다.
		if result is String and result == "OK":
			print("PASS %s %s" % [t["id"], t["name"]])
		else:
			failed += 1
			var msg := "런타임 오류 (테스트 함수가 끝까지 실행되지 않음)"
			if result is String and result != "":
				msg = result
			print("FAIL %s %s: %s" % [t["id"], t["name"], msg])

	var total := tests.size()
	# 종료 때 누수 경고가 나오지 않도록 테스트가 붙잡은 참조를 놓는다.
	tests.clear()
	for suite in _suites:
		if suite.has_method("cleanup"):
			suite.call("cleanup")
	_suites.clear()
	# 진짜 소리 파일이 든 뒤로 재생기가 스트림을 쥔 채 끝나 "resources still in use" ERROR — A02b C2
	for n in root.find_children("*", "", true, false):
		if n is AudioStreamPlayer or n is AudioStreamPlayer2D:
			n.call("stop")
			n.set("stream", null)
	var snd: Node = root.get_node_or_null("Sound")
	if snd != null:
		snd.call("_exit_tree")

	_finished = true
	if failed == 0:
		print("ALL PASS %d/%d" % [total, total])
		_exit_code = 0
	else:
		print("FAILED %d/%d" % [failed, total])
		_exit_code = 1
	# 종료는 다음 _process 호출들이 한다(위의 QUIT_DELAY_MSEC 참고).
	_quit_at_msec = Time.get_ticks_msec() + QUIT_DELAY_MSEC
	return false


## --only=a,b: 파일 이름에 그 조각이 든 테스트 파일만 돈다(메모리가 모자랄 때 나눠 돌리려고. 없으면 전부).
func _only_tokens() -> PackedStringArray:
	for arg in OS.get_cmdline_user_args():
		if arg.begins_with("--only="):
			return arg.trim_prefix("--only=").split(",", false)
	return PackedStringArray()


## --layer=fast|stats: 통계 층(STATS_IDS)만 / 그것만 뺀 나머지. 없으면 빈 글(전부).
func _layer_arg() -> String:
	for arg in OS.get_cmdline_user_args():
		if arg.begins_with("--layer="):
			return arg.trim_prefix("--layer=")
	return ""


## 통계 층으로 남은 id 집합이 STATS_IDS와 같은지. 같으면 빈 글.
func _stats_mismatch(kept_ids: PackedStringArray) -> String:
	var missing: PackedStringArray = []
	for id in STATS_IDS:
		if not kept_ids.has(id):
			missing.append(id)
	var extra: PackedStringArray = []
	for id in kept_ids:
		if not STATS_IDS.has(id):
			extra.append(id)
	if missing.is_empty() and extra.is_empty() and kept_ids.size() == STATS_IDS.size():
		return ""
	return "빠진 id [%s] 남은 수 %d / %d" % [",".join(missing), kept_ids.size(), STATS_IDS.size()]


func _matches(path: String, tokens: PackedStringArray) -> bool:
	for token in tokens:
		if path.get_file().contains(token):
			return true
	return false
