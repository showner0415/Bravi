extends Node
const QuietExit := preload("res://tests/quiet_exit.gd")
## G11 7457: 무대 층(StageMotion)의 녹화 도구. duel.tscn의 바탕(CanvasLayer -2 → Color → Stage)만 옮겨 세우고 붙이는 길은 게임과 같은 StageMotion.attach.
## 모드 phase(무대마다 장 13: closed · 0 · k1~k8 · bright · swing- · swing+, G12 7472: 물체 층도 붙이고 freeze_at) · reel(상대 01: 대기 3초 → 찌르기 → 옆 베기 예비 동작) · probe(reel의 장면으로 켬 · 멈춤 프레임 시간).
## 실행: tests/run_motion_reel.ps1 -Scene stage. 인자(-- 뒤): --mode= --stages= --out= --seconds= --fps= --first=on|off.
## 설정은 칸에 직접 넣고 저장하지 않으며, 끝에 되돌린다.

const States := preload("res://tests/opponent_states.gd")
const BreathMeasure := preload("res://tests/breath_measure.gd")
const DT := preload("res://scripts/duel/duel_types.gd")

const VIEW_PATH := "res://scenes/duel/opponent_view.tscn"
const OPP_PATH := "res://data/opponents/opponent_01.tres"
const STAGE_FMT := "res://data/stages/%s.tres"
const ANCHOR := Vector2(640.0, 446.4)
const IDLE_SECONDS := 3.0
const TELL_GAP := 0.5
const SHOT_TAGS: Array[String] = ["closed", "0", "k1", "k2", "k3", "k4", "k5", "k6", "k7", "k8", "bright", "swing-", "swing+"]

var _mode := "phase"
var _out := ""
var _seconds := -1.0
var _fps := 30
var _first := "on"
var _stages: Array[String] = []
var _done := false
var _saved_motion: Variant = null
var _bg: CanvasLayer
var _rect: TextureRect
var _air: StageMotion
var _props: StageProps
var _view: OpponentView
var _core: DuelCore
var _opp: OpponentData
var _atk_a: AttackData
var _atk_b: AttackData
var _si := 0
var _f := 0
# probe
var _seg_i := 0
var _seg_t := 0.0
var _seg_frames := 0
var _seg_sum := 0.0
var _seg_max := 0.0
var _seg_proc := 0.0
var _seg_on := true


func _ready() -> void:
	var stage_arg := ""
	for arg in OS.get_cmdline_user_args():
		if arg.begins_with("--mode="):
			_mode = arg.trim_prefix("--mode=")
		elif arg.begins_with("--stages="):
			stage_arg = arg.trim_prefix("--stages=")
		elif arg.begins_with("--out="):
			_out = arg.trim_prefix("--out=")
		elif arg.begins_with("--seconds="):
			_seconds = float(arg.trim_prefix("--seconds="))
		elif arg.begins_with("--fps="):
			_fps = int(arg.trim_prefix("--fps="))
		elif arg.begins_with("--first="):
			_first = arg.trim_prefix("--first=")
	for part in (stage_arg if stage_arg != "" else "alley,court,piazza,dock").split(",", false):
		_stages.append(part)
	if _seconds < 0.0:
		_seconds = 10.0 if _mode == "probe" else 8.0
	if not ["phase", "reel", "probe"].has(_mode) or not ["on", "off"].has(_first):
		print("ERROR: motion_reel_stage: bad mode or first: %s %s" % [_mode, _first])
		_finish(1)
		return
	var settings := get_tree().root.get_node_or_null(^"Settings")
	if settings != null:
		settings.call("detach_for_run")
		_saved_motion = settings.get("motion_on")
		settings.set("motion_on", true)
	AmbientMotion.force_unlocked = true
	_bg = CanvasLayer.new()
	_bg.layer = -2
	add_child(_bg)
	var color := ColorRect.new()
	color.color = Color(0.2275, 0.1882, 0.1529, 1.0)
	color.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_bg.add_child(color)
	color.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	_rect = TextureRect.new()
	_rect.name = "Stage"
	_rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_rect.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	_rect.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	_bg.add_child(_rect)
	_rect.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	if _mode == "phase" and _out != "":
		DirAccess.make_dir_recursive_absolute(_out)
	if _mode == "phase":
		_run_phase.call_deferred()


func _process(delta: float) -> void:
	if _done or _mode == "phase":
		return
	if _si >= _stages.size():
		_finish(0)
		return
	if _mode == "reel":
		_step_reel()
	else:
		_step_probe(delta)


func _stage_data(stage_name: String) -> StageData:
	var path := STAGE_FMT % stage_name
	if not ResourceLoader.exists(path):
		print("ERROR: motion_reel_stage: no stage file %s" % path)
		return null
	return load(path) as StageData


func _run_phase() -> void:
	for stage_name in _stages:
		var stage := _stage_data(stage_name)
		if stage == null:
			_finish(1)
			return
		_rect.texture = stage.texture
		var d: StageMotionData = StageMotion.data_for(stage)
		# 문을 닫은 장이 먼저: 잠김이면 attach가 아무것도 안 붙이고 null.
		AmbientMotion.force_unlocked = false
		_air = StageMotion.attach(_rect, stage)
		_props = StageProps.attach(_rect, stage)
		if _air != null or _props != null:
			print("ERROR: motion_reel_stage: attach with the door closed gave a layer (%s)" % stage_name)
			_finish(1)
			return
		await _draw_frames()
		_save_shot(stage_name, "closed", 0.0)
		AmbientMotion.force_unlocked = true
		_air = StageMotion.attach(_rect, stage)
		if _air == null:
			print("ERROR: motion_reel_stage: no layers for stage %s" % stage_name)
			_finish(1)
			return
		_props = StageProps.attach(_rect, stage)
		for tag in SHOT_TAGS:
			if tag == "closed":
				continue
			var t := _phase_time(tag, d)
			_air.freeze_at(t)
			_air.advance(0.0)
			if _props != null:
				_props.freeze_at(t)
				_props.advance(0.0)
			await _draw_frames()
			_save_shot(stage_name, tag, t)
	_finish(0)


func _phase_time(tag: String, d: StageMotionData) -> float:
	if tag == "0":
		return 0.0
	if tag == "bright":
		var best_t := d.fade_in
		var best_v := -2.0
		var n := int(round(20.0 * 60.0))
		for i in n + 1:
			var t := d.fade_in + float(i) / 60.0
			var v := StageMotion.light_wave(t, d.light_hz_a, d.light_hz_b, d.light_mix)
			if v > best_v:
				best_v = v
				best_t = t
		return best_t
	if tag == "swing-" or tag == "swing+":
		if d.props.is_empty():
			return d.fade_in
		var best_t := d.fade_in
		var best_v := 0.0
		for i in int(20.0 * 60.0) + 1:
			var t := d.fade_in + float(i) / 60.0
			var v := StageProps.angle_at(t, d.props[0], d.fade_in)
			if (tag == "swing-" and v < best_v) or (tag == "swing+" and v > best_v):
				best_v = v
				best_t = t
		return best_t
	return d.fade_in + float(int(tag.trim_prefix("k")) - 1)


func _draw_frames() -> void:
	await get_tree().process_frame
	await get_tree().process_frame
	if DisplayServer.get_name() != "headless":
		await RenderingServer.frame_post_draw


func _save_shot(stage_name: String, tag: String, t: float) -> void:
	var file := "phase-stage-%s-%s.png" % [stage_name, tag]
	if _out != "" and DisplayServer.get_name() != "headless":
		get_viewport().get_texture().get_image().save_png(_out.path_join(file))
	print("phase,stage-%s,%s,%.3f,%s" % [stage_name, tag, t, file])


func _begin_stage() -> bool:
	var stage_name := _stages[_si]
	var stage := _stage_data(stage_name)
	if stage == null:
		return false
	_rect.texture = stage.texture
	_air = StageMotion.attach(_rect, stage)
	_props = StageProps.attach(_rect, stage)
	if _air == null:
		print("ERROR: motion_reel_stage: no layers for stage %s" % stage_name)
		return false
	_opp = load(OPP_PATH) as OpponentData
	_atk_a = _find_attack(_opp, "thrust")
	_atk_b = _find_attack(_opp, "side")
	if _atk_b == null:
		_atk_b = _find_attack(_opp, "big")
	if _atk_a == null or _atk_b == null:
		print("ERROR: motion_reel_stage: no thrust or side/big attack for opponent 01")
		return false
	_core = States.make_core(false, OPP_PATH)
	if is_instance_valid(_view):
		_view.free()
	_view = (load(VIEW_PATH) as PackedScene).instantiate() as OpponentView
	add_child(_view)
	_view.anchor = ANCHOR
	_view.setup(_opp, load(States.WEAPON_PATH) as WeaponData, false)
	_view.idle_motion = OpponentIdle.for_duel(_opp.art)
	_view.set("_clock", 0.0)
	return true


func _find_attack(opp: OpponentData, kind: String) -> AttackData:
	for atk in BreathMeasure.roots(opp):
		if kind == "thrust" and atk.direction == DT.Direction.CENTER and not atk.is_big and not atk.dive and atk.chain.is_empty():
			return atk
		if kind == "side" and atk.direction != DT.Direction.CENTER and not atk.is_big and not atk.dive and atk.chain.is_empty():
			return atk
		if kind == "big" and atk.is_big and atk.chain.is_empty():
			return atk
	return null


## 시각 t의 장면: 대기 3초 → 찌르기 예비 동작 → 잠깐 대기 → 옆 베기 예비 동작 → 그 끝에서 붙듦.
func _apply_timeline(t: float, dt: float) -> void:
	_air.advance(dt)
	if _props != null: _props.advance(dt)
	var end_a := IDLE_SECONDS + _atk_a.tell_time
	var start_b := end_a + TELL_GAP
	var end_b := start_b + _atk_b.tell_time
	var st := DT.OpponentState.IDLE
	var atk: AttackData = null
	var p := 0.0
	if t >= IDLE_SECONDS and t < end_a:
		st = DT.OpponentState.TELL
		atk = _atk_a
		p = (t - IDLE_SECONDS) / _atk_a.tell_time
	elif t >= start_b:
		st = DT.OpponentState.TELL
		atk = _atk_b
		p = (t - start_b) / _atk_b.tell_time
	var ts := States.put(_core, st, atk, clampf(p, 0.0, 0.999), DT.Distance.ENGAGE)
	_view.update_view(_core, ts, dt)


func _step_reel() -> void:
	var want := int(roundf(_seconds * float(_fps)))
	if _f == 0 and not _begin_stage():
		_finish(1)
		return
	var dt := 1.0 / float(_fps)
	_apply_timeline(float(_f) * dt, dt)
	_f += 1
	if _f >= want:
		print("reel,stage-%s,%d" % [_stages[_si], _f])
		_f = 0
		_si += 1


func _step_probe(delta: float) -> void:
	if _seg_i == 0 and _seg_frames == 0 and _seg_t == 0.0:
		if not _begin_stage():
			_finish(1)
			return
	if _seg_frames == 0:
		_seg_on = (_first == "on") == (_seg_i == 0)
		var settings := get_tree().root.get_node_or_null(^"Settings")
		if settings != null:
			settings.set("motion_on", _seg_on)
	_seg_t += delta
	_seg_frames += 1
	_seg_sum += delta * 1000.0
	_seg_max = maxf(_seg_max, delta * 1000.0)
	_seg_proc += Performance.get_monitor(Performance.TIME_PROCESS) * 1000.0
	_apply_timeline(_seg_t, delta)
	if _seg_t < _seconds:
		return
	var n := float(maxi(_seg_frames, 1))
	print("probe,stage-%s,%s,%d,%.3f,%.3f,%.3f" % [_stages[_si], "on" if _seg_on else "off", _seg_frames, _seg_sum / n, _seg_max, _seg_proc / n])
	_seg_t = 0.0
	_seg_frames = 0
	_seg_sum = 0.0
	_seg_max = 0.0
	_seg_proc = 0.0
	_seg_i += 1
	if _seg_i >= 2:
		_seg_i = 0
		_si += 1
		var settings2 := get_tree().root.get_node_or_null(^"Settings")
		if settings2 != null:
			settings2.set("motion_on", true)


func _finish(code: int) -> void:
	_done = true
	if is_instance_valid(_view):
		_view.free()
	if is_instance_valid(_bg):
		_bg.free()
	AmbientMotion.force_unlocked = false
	var settings := get_tree().root.get_node_or_null(^"Settings")
	if settings != null and _saved_motion != null:
		settings.set("motion_on", _saved_motion)
	QuietExit.finish(get_tree(), code)
