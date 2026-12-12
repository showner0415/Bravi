extends Node
const QuietExit := preload("res://tests/quiet_exit.gd")
## G09 7433: 결투 장면의 녹화 도구. 결투 씬 대신 상대 뷰만(opponent_view + States) 세워 뇌가 안 돌고 장 · 녹화가 늘 같다.
## 모드 phase(숨 위상 장 + 예비 동작 첫 움직임 장) · reel(--write-movie) · probe(창의 프레임 시간). 장면 duel(대기 열넷) · duel-tell(넘어감 셋의 켬 · 끔 견줌).
## 실행: tests/run_motion_reel.ps1. 인자(-- 뒤): --mode= --scene=duel|duel-tell --opponents=01,02,.. --out= --seconds= --fps=.
## 설정은 칸에 직접 넣고 저장하지 않으며(7397), 끝에 되돌린다.

const States := preload("res://tests/opponent_states.gd")
const BreathMeasure := preload("res://tests/breath_measure.gd")
const DT := preload("res://scripts/duel/duel_types.gd")

const VIEW_PATH := "res://scenes/duel/opponent_view.tscn"
const OPP_FMT := "res://data/opponents/opponent_%02d.tres"
const ANCHOR := Vector2(640.0, 446.4)
const BG := Color(0.5, 0.48, 0.45)
const PHASE_STEPS := 4
const TELL_WAIT := 2.0
const TELL_HOLD := 0.5

var _mode := "phase"
var _scene := "duel"
var _out := ""
var _seconds := -1.0
var _fps := 30
var _list: Array[int] = []
var _done := false
var _saved_motion: Variant = null
var _view: OpponentView
var _core: DuelCore
var _opp: OpponentData
var _n := 0
var _label: Label
# phase
var _oi := 0
var _shot := 0
var _hold := 0
var _shot_tag := ""
var _shot_info := ""
# reel
var _frames := 0
# tell
var _cases: Array[Array] = []
var _ci := 0
var _var := 0
var _f := 0
var _atk: AttackData
var _wait_n := 0
var _tell_n := 0
var _reach := 0.0
var _tips: Array = [[], []]
var _progress: Array[float] = []
# probe
var _seg_on := true
var _seg_t := 0.0
var _seg_frames := 0
var _seg_sum := 0.0
var _seg_max := 0.0
var _seg_proc := 0.0
var _segs_done := 0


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
		elif arg.begins_with("--opponents="):
			for part in arg.trim_prefix("--opponents=").split(",", false):
				_list.append(int(part))
	if _seconds < 0.0:
		_seconds = 10.0 if _mode == "probe" else 8.0
	if _list.is_empty():
		for i in range(1, 15):
			_list.append(i)
	var bad := not ["phase", "reel", "probe"].has(_mode) or not ["duel", "duel-tell"].has(_scene)
	if _scene == "duel-tell" and _mode != "reel":
		bad = true
	if bad:
		print("ERROR: motion_reel_duel: bad mode or scene: %s %s" % [_mode, _scene])
		_finish(1)
		return
	var settings := get_tree().root.get_node_or_null(^"Settings")
	if settings != null:
		settings.call("detach_for_run")
		_saved_motion = settings.get("motion_on")
		settings.set("motion_on", true)
	AmbientMotion.force_unlocked = true
	var bg := ColorRect.new()
	bg.color = BG
	bg.position = Vector2.ZERO
	bg.size = Vector2(1280.0, 720.0)
	add_child(bg)
	_label = Label.new()
	_label.position = Vector2(12.0, 8.0)
	_label.add_theme_font_size_override("font_size", 28)
	_label.add_theme_color_override("font_color", Color(1.0, 1.0, 1.0))
	_label.add_theme_color_override("font_outline_color", Color(0.0, 0.0, 0.0))
	_label.add_theme_constant_override("outline_size", 6)
	add_child(_label)
	if _mode == "phase" and _out != "":
		DirAccess.make_dir_recursive_absolute(_out)
	if _scene == "duel-tell":
		if not _build_cases():
			_finish(1)
			return
	elif _mode == "probe":
		_load_opponent(1)
		_label.text = ""


func _process(delta: float) -> void:
	if _done:
		return
	if _scene == "duel-tell":
		_step_tell()
	elif _mode == "phase":
		_step_phase()
	elif _mode == "reel":
		_step_reel()
	else:
		_step_probe(delta)


func _load_opponent(n: int) -> void:
	_n = n
	_opp = load(OPP_FMT % n) as OpponentData
	_core = States.make_core(false, OPP_FMT % n)
	if is_instance_valid(_view):
		_view.free()
	_view = (load(VIEW_PATH) as PackedScene).instantiate() as OpponentView
	add_child(_view)
	_view.anchor = ANCHOR
	_view.setup(_opp, load(States.WEAPON_PATH) as WeaponData, false)
	_view.idle_motion = OpponentIdle.for_duel(_opp.art)
	_view.set("_clock", 0.0)


func _resetup(idle: OpponentIdle) -> void:
	_view.setup(_opp, load(States.WEAPON_PATH) as WeaponData, false)
	_view.idle_motion = idle


func _step_phase() -> void:
	if _oi >= _list.size():
		_finish(0)
		return
	if _hold == 0:
		_prep_phase_shot()
		_hold = 1
		return
	if _hold < 3:
		_hold += 1
		return
	var file := "phase-duel-%02d-%s.png" % [_n, _shot_tag]
	if _out != "" and DisplayServer.get_name() != "headless":
		get_viewport().get_texture().get_image().save_png(_out.path_join(file))
	var pts: Array[Vector2] = BreathMeasure.points(_view, _opp.art)
	print("phase,duel-%02d,%s,%s,%.1f,%.1f,%.1f,%.1f,%.1f,%.1f,%s" % [_n, _shot_tag, _shot_info, pts[0].x, pts[0].y, pts[1].x, pts[1].y, pts[2].x, pts[2].y, file])
	_hold = 0
	_shot += 1
	if _shot > PHASE_STEPS:
		_shot = 0
		_oi += 1


func _prep_phase_shot() -> void:
	if _shot == 0:
		_load_opponent(_list[_oi])
		_label.text = "%02d %s" % [_n, _opp.display_name]
	if _shot < PHASE_STEPS:
		var idle: OpponentIdle = _view.idle_motion
		var period := idle.period if idle != null else 3.6
		var clock := float(_shot) * period / float(PHASE_STEPS)
		var t := States.put(_core, DT.OpponentState.IDLE, null, 0.0, DT.Distance.ENGAGE)
		_view.set("_clock", clock)
		_view.update_view(_core, t, 0.0)
		_shot_tag = str(_shot)
		_shot_info = str(snappedf(clock, 0.001))
		return
	var best: Dictionary = BreathMeasure.tell_reach(_view, _core, _opp)
	var atk: AttackData = best["attack"]
	_resetup(null)
	var t0 := States.put(_core, DT.OpponentState.IDLE, null, 0.0, DT.Distance.ENGAGE)
	_view.update_view(_core, t0, 0.0)
	_shot_tag = "tell"
	_shot_info = "none"
	if atk != null:
		var t1 := States.put(_core, DT.OpponentState.TELL, atk, _opp.tell_in, DT.Distance.ENGAGE)
		_view.update_view(_core, t1, 0.0)
		_shot_info = atk.attack_name


func _step_reel() -> void:
	if _oi >= _list.size():
		_finish(0)
		return
	var want := int(roundf(_seconds * float(_fps)))
	if _frames == 0:
		_load_opponent(_list[_oi])
		_label.text = "%02d %s" % [_n, _opp.display_name]
	var t := States.put(_core, DT.OpponentState.IDLE, null, 0.0, DT.Distance.ENGAGE)
	_view.update_view(_core, t, 1.0 / float(_fps))
	_frames += 1
	if _frames >= want:
		print("reel,duel-%02d,%d" % [_n, _frames])
		_frames = 0
		_oi += 1


func _find_attack(opp: OpponentData, kind: String) -> AttackData:
	for atk in BreathMeasure.roots(opp):
		if kind == "thrust" and atk.direction == DT.Direction.CENTER and not atk.is_big and not atk.dive and atk.chain.is_empty():
			return atk
		if kind == "big" and atk.is_big and atk.chain.is_empty():
			return atk
		if kind == "name" and atk.attack_name == "돌진":
			return atk
	return null


func _build_cases() -> bool:
	# 바르톨로의 큰 베기는 모두 사슬이라 단발 큰 베기는 아고스티노에게서(G09 7436).
	for spec: Array in [[1, "thrust"], [5, "big"], [9, "name"]]:
		var opp := load(OPP_FMT % int(spec[0])) as OpponentData
		var atk := _find_attack(opp, String(spec[1]))
		if atk == null:
			print("ERROR: motion_reel_duel: no attack for %02d %s" % [int(spec[0]), String(spec[1])])
			return false
		_cases.append([int(spec[0]), atk])
	return true


func _prep_tell_seg() -> void:
	var spec: Array = _cases[_ci]
	_atk = spec[1]
	if _var == 0:
		_load_opponent(int(spec[0]))
		_label.text = ""
		var idle_on: OpponentIdle = _view.idle_motion
		_reach = BreathMeasure.breath_reach(_view, _core, _opp, idle_on, DT.Distance.ENGAGE)[0]
		_resetup(idle_on)
		_tips = [[], []]
		_progress = []
	else:
		_resetup(null)
	_view.set("_clock", 0.0)
	if _var == 0 and _view.idle_motion != null:
		# 예비 동작이 숨의 꼭대기에서 시작하는 가장 나쁜 때.
		_view.set("_clock", 1.5 * _view.idle_motion.period - TELL_WAIT)
	elif _var == 1:
		_view.set("_clock", 1.5 * float(_cases_period()) - TELL_WAIT)
	var duration := _atk.tell_time
	_wait_n = int(roundf(TELL_WAIT * float(_fps)))
	_tell_n = maxi(int(ceilf(duration * float(_fps))), 1)


func _cases_period() -> float:
	var idle: OpponentIdle = OpponentIdle.for_duel(_opp.art)
	return idle.period if idle != null else 3.6


func _step_tell() -> void:
	if _ci >= _cases.size():
		_finish(0)
		return
	if _f == 0:
		_prep_tell_seg()
	var hold_n := int(roundf(TELL_HOLD * float(_fps)))
	var dt := 1.0 / float(_fps)
	var p := -1.0
	var t := 0.0
	if _f < _wait_n:
		t = States.put(_core, DT.OpponentState.IDLE, null, 0.0, DT.Distance.ENGAGE)
	else:
		p = minf(float(_f - _wait_n + 1) / float(_tell_n), 0.999)
		t = States.put(_core, DT.OpponentState.TELL, _atk, p, DT.Distance.ENGAGE)
	_view.update_view(_core, t, dt)
	if p >= 0.0:
		var pts: Array[Vector2] = BreathMeasure.points(_view, _opp.art)
		var list: Array = _tips[_var]
		list.append(pts[0])
		if _var == 0:
			_progress.append(p)
	_f += 1
	if _f < _wait_n + _tell_n + hold_n:
		return
	_f = 0
	_var += 1
	if _var < 2:
		return
	_var = 0
	_print_cmp()
	_ci += 1


func _print_cmp() -> void:
	var inside := 0.0
	var after := 0.0
	var on: Array = _tips[0]
	var off: Array = _tips[1]
	for i in mini(on.size(), off.size()):
		var d: float = (on[i] as Vector2).distance_to(off[i] as Vector2)
		var pr: float = _progress[i]
		if pr < _opp.tell_in:
			inside = maxf(inside, d)
		else:
			after = maxf(after, d)
	print("cmp,duel-tell,%02d,%s,%.3f,%.3f,%.3f" % [_n, _atk.attack_name, inside, after, _reach])


func _step_probe(delta: float) -> void:
	_seg_t += delta
	_seg_frames += 1
	_seg_sum += delta * 1000.0
	_seg_max = maxf(_seg_max, delta * 1000.0)
	_seg_proc += Performance.get_monitor(Performance.TIME_PROCESS) * 1000.0
	var t := States.put(_core, DT.OpponentState.IDLE, null, 0.0, DT.Distance.ENGAGE)
	_view.update_view(_core, t, delta)
	if _seg_t < _seconds:
		return
	var n := float(maxi(_seg_frames, 1))
	print("probe,duel,%s,%d,%.3f,%.3f,%.3f" % ["on" if _seg_on else "off", _seg_frames, _seg_sum / n, _seg_max, _seg_proc / n])
	_segs_done += 1
	if _segs_done >= 2:
		_finish(0)
		return
	_seg_on = false
	_seg_t = 0.0
	_seg_frames = 0
	_seg_sum = 0.0
	_seg_max = 0.0
	_seg_proc = 0.0
	var settings := get_tree().root.get_node_or_null(^"Settings")
	if settings != null:
		settings.set("motion_on", false)
	_view.idle_motion = OpponentIdle.for_duel(_opp.art)


func _finish(code: int) -> void:
	_done = true
	if is_instance_valid(_view):
		_view.free()
	AmbientMotion.force_unlocked = false
	var settings := get_tree().root.get_node_or_null(^"Settings")
	if settings != null and _saved_motion != null:
		settings.set("motion_on", _saved_motion)
	QuietExit.finish(get_tree(), code)
