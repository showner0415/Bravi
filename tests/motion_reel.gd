extends Node
const QuietExit := preload("res://tests/quiet_exit.gd")
## G08 7409: 움직임의 녹화 도구. 모드 셋 — phase(숨 위상 고정 장 넷), reel(--write-movie로 녹화), probe(창의 프레임 시간, 켬 · 멈춤 각 구간).
## 실행: tests/run_motion_reel.ps1. 인자(-- 뒤): --mode=phase|reel|probe --scene=counter|counter-pair --out=<폴더> --seconds=<n> --fps=<n> --first=on|off (probe의 처음 구간).
## 설정은 칸에 직접 넣고 저장하지 않으며(7397), 끝에 force_unlocked를 되돌린다.

const Session := preload("res://scripts/game_session.gd")
const Ui := preload("res://scripts/day_ui.gd")

const SCENES := {
	"counter": "res://data/commissions/chains/carnival_1.tres",
	"counter-pair": "res://data/commissions/variants/pair_hatter.tres",
}
## phase: 서기가 끝난 뒤 얹는 여유.
const SETTLE_EXTRA := 0.1
const PHASE_STEPS := 4

var _mode := "phase"
var _scene := "counter"
var _out := ""
var _seconds := -1.0
var _fps := 30
var _counter: Node
var _data: AmbientMotionData
var _elapsed := 0.0
var _frames := 0
var _stage := 0
var _k := 0
var _hold := 0
var _since_arrive := 0.0
var _seg_on := true
var _seg_frames := 0
var _seg_sum := 0.0
var _seg_max := 0.0
var _seg_proc := 0.0
var _done := false
var _first_on := true
var _segs_done := 0
var _probe_started := false
var _was_blinking := false
var _blinks := 0


func _ready() -> void:
	for arg in OS.get_cmdline_user_args():
		if arg.begins_with("--mode="):
			_mode = arg.trim_prefix("--mode=")
		elif arg.begins_with("--scene="):
			_scene = arg.trim_prefix("--scene=")
		elif arg.begins_with("--out="):
			_out = arg.trim_prefix("--out=")
		elif arg.begins_with("--seconds="):
			_seconds = float(arg.trim_prefix("--seconds="))
		elif arg.begins_with("--fps="):
			_fps = int(arg.trim_prefix("--fps="))
		elif arg.begins_with("--first="):
			_first_on = arg.trim_prefix("--first=") != "off"
	if _seconds < 0.0:
		_seconds = 10.0 if _mode == "probe" else 8.0
	if not SCENES.has(_scene) or not ["phase", "reel", "probe"].has(_mode):
		print("ERROR: motion_reel: bad mode or scene: %s %s" % [_mode, _scene])
		_finish(1)
		return
	var settings := get_tree().root.get_node_or_null(^"Settings")
	if settings != null:
		settings.call("detach_for_run")
		settings.set("text_speed", &"normal")
		settings.set("motion_on", true)
	AmbientMotion.force_unlocked = true
	_data = AmbientMotion.data()
	if _mode == "phase" and _out != "":
		DirAccess.make_dir_recursive_absolute(_out)
	var data := DayData.new()
	var commissions: Array[Commission] = [load(String(SCENES[_scene])) as Commission]
	data.commissions = commissions
	var day := DayState.new(load(Session.ECONOMY_PATH), data, load(Session.CATALOG_PATH), null, load(Session.REPUTATION_PATH))
	_counter = (load(Session.COUNTER_PATH) as PackedScene).instantiate()
	_counter.set("day", day)
	add_child(_counter)


func _process(delta: float) -> void:
	if _done:
		return
	match _mode:
		"phase":
			_step_phase(delta)
		"reel":
			_step_reel(delta)
		"probe":
			_step_probe(delta)


func _step_phase(delta: float) -> void:
	var client := _counter.get_node_or_null(^"Client") as Control
	if _data == null or client == null or client.get_node_or_null(^"Motion") == null:
		print("ERROR: motion_reel: no Motion on Client")
		_finish(1)
		return
	if _stage == 0:
		if client.position.is_equal_approx(Ui.CLIENT_POS):
			_since_arrive += delta
		if _since_arrive >= _data.settle_time + SETTLE_EXTRA:
			_stage = 1
			_freeze(_k)
		return
	_hold += 1
	if _hold < 2:
		return
	var blink_shot := _k >= PHASE_STEPS
	var t := (0.25 if blink_shot else float(_k) / float(PHASE_STEPS)) * _data.breath_period
	var tag := "blink" if blink_shot else str(_k)
	var file := "phase-%s-%s.png" % [_scene, tag]
	if _out != "" and DisplayServer.get_name() != "headless":
		get_viewport().get_texture().get_image().save_png(_out.path_join(file))
	print("phase,%s,%s,%s,%s" % [_scene, tag, str(snappedf(t, 0.001)), file])
	_k += 1
	_hold = 0
	if blink_shot:
		_freeze(1)  # 감은 눈 장을 쥔 채 끝나면 "resources still in use at exit"가 난다
		_finish(0)
	elif _k < PHASE_STEPS:
		_freeze(_k)
	else:
		var motion := _counter.get_node_or_null(^"Client/Motion") as ClientMotion
		if motion != null and motion.has_blink():
			_freeze(1, true)
		else:
			print("phase,%s,blink,none" % _scene)
			_finish(0)


func _freeze(k: int, eyes_closed := false) -> void:
	var t := k * _data.breath_period / float(PHASE_STEPS)
	for who: String in ["Client", "Partner"]:
		var motion := _counter.get_node_or_null(NodePath("%s/Motion" % who)) as ClientMotion
		if motion != null:
			motion.freeze_at(t, eyes_closed and who == "Client")
	var light := _counter.get_node_or_null(^"RoomLight") as RoomMotion
	if light != null:
		light.freeze_at(t)


func _step_reel(delta: float) -> void:
	_frames += 1
	_elapsed += delta
	var motion := _counter.get_node_or_null(^"Client/Motion") as ClientMotion
	var now := motion != null and motion.is_blinking()
	if now and not _was_blinking:
		_blinks += 1
	_was_blinking = now
	if _elapsed >= _seconds - 0.0001:
		print("reel,%s,%d,%d" % [_scene, _frames, _blinks])
		_finish(0)


func _step_probe(delta: float) -> void:
	if not _probe_started:
		_probe_started = true
		_seg_on = _first_on
		if not _first_on:
			_set_motion(false)
	_elapsed += delta
	_seg_frames += 1
	_seg_sum += delta * 1000.0
	_seg_max = maxf(_seg_max, delta * 1000.0)
	_seg_proc += Performance.get_monitor(Performance.TIME_PROCESS) * 1000.0
	if _elapsed < _seconds:
		return
	_print_probe()
	_segs_done += 1
	if _segs_done >= 2:
		_finish(0)
		return
	_seg_on = not _seg_on
	_elapsed = 0.0
	_seg_frames = 0
	_seg_sum = 0.0
	_seg_max = 0.0
	_seg_proc = 0.0
	_set_motion(_seg_on)


## off로 시작할 때도 카운터는 켠 채 만들어졌다 — 꺼진 채 열면 노드가 안 붙는다(7406).
func _set_motion(on: bool) -> void:
	var settings := get_tree().root.get_node_or_null(^"Settings")
	if settings != null:
		settings.set("motion_on", on)


func _print_probe() -> void:
	var n := float(maxi(_seg_frames, 1))
	print("probe,%s,%s,%d,%.3f,%.3f,%.3f" % [_scene, "on" if _seg_on else "off", _seg_frames, _seg_sum / n, _seg_max, _seg_proc / n])


func _finish(code: int) -> void:
	_done = true
	if is_instance_valid(_counter):
		_counter.queue_free()  # QuietExit의 1초 기다림 동안 장면(재질 · 감은 눈 장)이 놓인다
	AmbientMotion.force_unlocked = false
	QuietExit.finish(get_tree(), code)
