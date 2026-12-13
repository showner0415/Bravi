extends RefCounted
## T871 · T872(G11 C1 몫): 무대 층의 데이터 · 세기 · 파형 · 글자, 층의 자리 · 문 · 시계. 무대 파일(data/stage_motion/)은 있는 것만 돈다.
## C1에서는 데이터 파일이 없어 ②~⑤는 data_override(메모리 데이터 · 메모리 가림 장)로 돈다. force_unlocked · motion_on은 cleanup에서 되돌린다.

const Ambient := preload("res://tests/ambient_motion_tests.gd")
const Plain := preload("res://tests/plain_opponent.gd")

const DUEL_PATH := "res://scenes/duel/duel.tscn"
const DATA_DIR := "res://data/stage_motion/"
const STAGE_DIR := "res://data/stages/"
const MASK_DIR := "res://assets/art/stages/air/"
const GAME_FILES := [
	"res://scripts/duel/stage_motion.gd", "res://scripts/duel/stage_motion_data.gd", "res://scenes/duel/stage_air.gdshader",
]
const STEP := 1.0 / 60.0
const MASK_SIZE := Vector2i(640, 360)
const CALM_COLS := Vector2i(196, 444)
const BOUND_MAX := 12.0
const BOUND_MEAN := 7.65

var _tree: SceneTree
var _made: Array[Node] = []
var _was_motion_on := true


func list(tree: SceneTree) -> Array:
	_tree = tree
	return [
		{"id": "T871", "name": "무대 층의 데이터와 세기: 파일 · 상한 · 가운데 띠 · 세기 위 한계 · 파형 · 금지 글자", "fn": t871_data_and_bound},
		{"id": "T872", "name": "무대 층의 자리 · 문 · 시계: 닫힘 · Background 안의 자리 · 무대 바꿈 · 시계 · 재질", "fn": t872_place_door_clock},
	]


func cleanup() -> void:
	AmbientMotion.force_unlocked = false
	var settings: Node = _settings_node()
	if settings != null:
		settings.set("motion_on", _was_motion_on)
	for node in _made:
		if is_instance_valid(node):
			node.free()
	_made.clear()
	_tree = null


func _settings_node() -> Node:
	return _tree.root.get_node_or_null(^"Settings") if _tree != null else null


func _expect(errs: Array[String], cond: bool, msg: String) -> void:
	if not cond:
		errs.append(msg)


func _result(errs: Array[String]) -> String:
	return "OK" if errs.is_empty() else " / ".join(errs)


func _luma(c: Color) -> float:
	return 255.0 * (0.2126 * c.r + 0.7152 * c.g + 0.0722 * c.b)


## 원 그림 루마(0~255)를 가림 장 화소마다 블록 사방 2 원 화소 넓힌 창의 [Ymin, Ymax]로 줄인다(7455). 가로 다음 세로로 나눠 셈.
func _windows(lum: PackedFloat32Array, ow: int, oh: int, mw: int, mh: int) -> Array:
	@warning_ignore("integer_division")
	var bx: int = ow / mw
	@warning_ignore("integer_division")
	var by: int = oh / mh
	var rmin := PackedFloat32Array()
	var rmax := PackedFloat32Array()
	rmin.resize(oh * mw)
	rmax.resize(oh * mw)
	for y in oh:
		for i in mw:
			var lo: float = 1000.0
			var hi: float = -1000.0
			for x in range(maxi(0, bx * i - 2), mini(ow - 1, bx * i + bx - 1 + 2) + 1):
				var v: float = lum[y * ow + x]
				lo = minf(lo, v)
				hi = maxf(hi, v)
			rmin[y * mw + i] = lo
			rmax[y * mw + i] = hi
	var ymin := PackedFloat32Array()
	var ymax := PackedFloat32Array()
	ymin.resize(mw * mh)
	ymax.resize(mw * mh)
	for j in mh:
		for i in mw:
			var lo2: float = 1000.0
			var hi2: float = -1000.0
			for y in range(maxi(0, by * j - 2), mini(oh - 1, by * j + by - 1 + 2) + 1):
				lo2 = minf(lo2, rmin[y * mw + i])
				hi2 = maxf(hi2, rmax[y * mw + i])
			ymin[j * mw + i] = lo2
			ymax[j * mw + i] = hi2
	return [ymin, ymax]


func _d(yc: float, lo: float, hi: float) -> float:
	return maxf(absf(yc - lo), absf(yc - hi))


func _d_light(yc: float, lo: float, hi: float) -> float:
	return maxf(_d(yc, lo, hi), hi)


## 가림 장 화소마다 7455의 bound를 셈 → {max, mean, at}. mask_bytes는 RGB8.
func _bound(lum: PackedFloat32Array, ow: int, oh: int, mask_bytes: PackedByteArray, mw: int, mh: int, d: StageMotionData) -> Dictionary:
	var win: Array = _windows(lum, ow, oh, mw, mh)
	var ymin: PackedFloat32Array = win[0]
	var ymax: PackedFloat32Array = win[1]
	var y_light: float = _luma(d.light_color)
	var y_dust: float = _luma(d.dust_color)
	var y_glint: float = _luma(d.glint_color)
	var y_mist: float = _luma(d.mist_color)
	var worst: float = 0.0
	var total: float = 0.0
	var at := Vector2i.ZERO
	for p in mw * mh:
		var r: float = mask_bytes[p * 3] / 255.0
		var g: float = mask_bytes[p * 3 + 1] / 255.0
		var b: float = mask_bytes[p * 3 + 2] / 255.0
		var lo: float = ymin[p]
		var hi: float = ymax[p]
		var v: float = d.light_amp * r * _d_light(y_light, lo, hi) + d.dust_alpha * r * _d(y_dust, lo, hi) \
			+ d.glint_alpha * g * _d(y_glint, lo, hi) + d.mist_alpha * b * _d(y_mist, lo, hi)
		total += v
		if v > worst:
			worst = v
			@warning_ignore("integer_division")
			at = Vector2i(p % mw, p / mw)
	return {"max": worst, "mean": total / float(mw * mh), "at": at}


func _lum_of(img: Image) -> PackedFloat32Array:
	var rgb: Image = img.duplicate()
	rgb.convert(Image.FORMAT_RGB8)
	var bytes: PackedByteArray = rgb.get_data()
	var n: int = rgb.get_width() * rgb.get_height()
	var out := PackedFloat32Array()
	out.resize(n)
	for k in n:
		out[k] = 0.2126 * bytes[k * 3] + 0.7152 * bytes[k * 3 + 1] + 0.0722 * bytes[k * 3 + 2]
	return out


func t871_data_and_bound() -> String:
	var errs: Array[String] = []
	var started: int = Time.get_ticks_msec()
	for key in ["alley", "court", "piazza", "dock"]:
		_expect(errs, ResourceLoader.exists("%s%s.tres" % [DATA_DIR, key]), "[파일] %s.tres가 없음" % key)
	_check_files(errs)
	_check_synthetic_window(errs)
	_check_wave(errs)
	_check_banned(errs)
	print("T871 total ms,%d" % (Time.get_ticks_msec() - started))
	return _result(errs)


func _check_files(errs: Array[String]) -> void:
	var dir := DirAccess.open(DATA_DIR)
	if dir == null:
		return
	for fname in dir.get_files():
		if not fname.ends_with(".tres"):
			continue
		var key: String = fname.get_basename()
		var d := load(DATA_DIR + fname) as StageMotionData
		if d == null:
			errs.append("[파일] %s가 StageMotionData로 안 읽힘" % fname)
			continue
		_expect(errs, ResourceLoader.exists("%s%s.tres" % [STAGE_DIR, key]), "[파일] %s: 같은 이름의 무대 파일이 없음" % key)
		if d.mask == null:
			errs.append("[파일] %s: 가림 장이 없음" % key)
			continue
		_expect(errs, d.mask.resource_path == "%s%s.png" % [MASK_DIR, key], "[파일] %s: 가림 장 경로 %s" % [key, d.mask.resource_path])
		_expect(errs, d.mask.get_width() == MASK_SIZE.x and d.mask.get_height() == MASK_SIZE.y, "[파일] %s: 가림 장 크기 %dx%d" % [key, d.mask.get_width(), d.mask.get_height()])
		_check_limits(errs, key, d)
		_check_calm(errs, key, d)
		_check_bound(errs, key, d)


func _check_limits(errs: Array[String], key: String, d: StageMotionData) -> void:
	_expect(errs, d.light_hz_a <= 3.0 and d.light_hz_b <= 3.0 and d.glint_hz <= 3.0 and d.dust_sway_hz <= 3.0, "[상한] %s: 박자 3Hz 넘음" % key)
	_expect(errs, d.mist_wave_px > 0.0 and d.mist_drift_px / d.mist_wave_px <= 0.5, "[상한] %s: 안개 박자 %s / %s" % [key, d.mist_drift_px, d.mist_wave_px])
	_expect(errs, d.dust_count >= 0 and d.dust_count <= 40 and d.glint_count >= 0 and d.glint_count <= 40, "[상한] %s: 씨 수 %d · %d" % [key, d.dust_count, d.glint_count])
	_expect(errs, d.fade_in > 0.0, "[상한] %s: fade_in %s" % [key, d.fade_in])
	_expect(errs, d.light_color.a == 1.0 and d.dust_color.a == 1.0 and d.glint_color.a == 1.0 and d.mist_color.a == 1.0, "[상한] %s: 색이 불투명이 아님" % key)
	var screen := Rect2(0, 0, 1280, 720)
	_expect(errs, d.dust_box == Rect2() or screen.encloses(d.dust_box), "[상한] %s: dust_box가 화면 밖 %s" % [key, d.dust_box])
	_expect(errs, d.glint_box == Rect2() or screen.encloses(d.glint_box), "[상한] %s: glint_box가 화면 밖 %s" % [key, d.glint_box])
	_expect(errs, d.glint_len_px <= 24.0, "[상한] %s: glint_len_px %s" % [key, d.glint_len_px])
	_expect(errs, d.dust_size_px <= 3.0, "[상한] %s: dust_size_px %s" % [key, d.dust_size_px])


func _check_calm(errs: Array[String], key: String, d: StageMotionData) -> void:
	var img: Image = d.mask.get_image()
	img.convert(Image.FORMAT_RGB8)
	var bad: int = 0
	for y in img.get_height():
		for x in range(CALM_COLS.x, CALM_COLS.y + 1):
			var c: Color = img.get_pixel(x, y)
			if c.r8 != 0 or c.g8 != 0 or c.b8 != 0:
				bad += 1
	_expect(errs, bad == 0, "[가운데] %s: 열 %d~%d에 0이 아닌 화소 %d" % [key, CALM_COLS.x, CALM_COLS.y, bad])


func _check_bound(errs: Array[String], key: String, d: StageMotionData) -> void:
	var stage := load("%s%s.tres" % [STAGE_DIR, key]) as StageData
	if stage == null or stage.texture == null:
		errs.append("[세기] %s: 무대 그림이 없음" % key)
		return
	var src: Image = stage.texture.get_image()
	var mask_img: Image = d.mask.get_image()
	mask_img.convert(Image.FORMAT_RGB8)
	var mw: int = mask_img.get_width()
	var mh: int = mask_img.get_height()
	if src.get_width() % mw != 0 or src.get_height() % mh != 0:
		errs.append("[세기] %s: 원 그림 %dx%d이 가림 장의 정수배가 아님" % [key, src.get_width(), src.get_height()])
		return
	var started: int = Time.get_ticks_msec()
	var r: Dictionary = _bound(_lum_of(src), src.get_width(), src.get_height(), mask_img.get_data(), mw, mh, d)
	var at: Vector2i = r["at"]
	print("T871 bound,%s,%.2f,%.3f,at=%d,%d,%d ms" % [key, r["max"], r["mean"], at.x, at.y, Time.get_ticks_msec() - started])
	_expect(errs, float(r["max"]) <= BOUND_MAX, "[세기] %s: max %.2f > %.1f (가림 장 %d,%d)" % [key, r["max"], BOUND_MAX, at.x, at.y])
	_expect(errs, float(r["mean"]) <= BOUND_MEAN, "[세기] %s: mean %.3f > %.2f" % [key, r["mean"], BOUND_MEAN])


## 작은 합성 장: 원 15x9 · 가림 5x3, 가림 화소 (2, 1)의 블록은 원 x 6~8 · y 3~5.
func _check_synthetic_window(errs: Array[String]) -> void:
	var lum_in := PackedFloat32Array()
	lum_in.resize(15 * 9)
	lum_in.fill(100.0)
	lum_in[4 * 15 + 4] = 220.0
	var win_in: Array = _windows(lum_in, 15, 9, 5, 3)
	var hi_in: PackedFloat32Array = win_in[1]
	var lo_in: PackedFloat32Array = win_in[0]
	_expect(errs, hi_in[1 * 5 + 2] == 220.0, "[합성] 블록에서 2칸 밖의 220이 창에 안 들어감: %s" % hi_in[7])
	_expect(errs, _d_light(_luma(Color(1, 0.82, 0.55)), lo_in[7], hi_in[7]) >= 220.0, "[합성] D_light가 220을 못 넣음")
	var lum_out := PackedFloat32Array()
	lum_out.resize(15 * 9)
	lum_out.fill(100.0)
	lum_out[4 * 15 + 3] = 220.0
	var win_out: Array = _windows(lum_out, 15, 9, 5, 3)
	var hi_out: PackedFloat32Array = win_out[1]
	_expect(errs, hi_out[1 * 5 + 2] == 100.0, "[합성] 블록에서 3칸 밖의 220이 창에 들어감: %s" % hi_out[7])


func _check_wave(errs: Array[String]) -> void:
	_expect(errs, StageMotion.fade(0.0, 1.5) == 0.0, "[파형] fade(0)이 0이 아님")
	_expect(errs, StageMotion.light_wave(0.0, 0.4, 1.1, 0.6) == 0.0, "[파형] light_wave(0)이 0이 아님")
	_expect(errs, StageMotion.glint_level(0.0, 0.5, 0.0) == 0.0, "[파형] glint_level(0)이 0이 아님")
	var worst: float = 0.0
	for i in range(0, int(10.0 / STEP) + 1):
		worst = maxf(worst, absf(StageMotion.light_wave(i * STEP, 0.4, 1.1, 0.6)))
	_expect(errs, worst <= 1.0 + 0.0001, "[파형] |light_wave| 최대 %s" % worst)


func _check_banned(errs: Array[String]) -> void:
	for path in GAME_FILES:
		var text: String = FileAccess.get_file_as_string(path)
		_expect(errs, text != "", "[글자] %s를 못 읽음" % path)
		for word in Ambient.BANNED:
			_expect(errs, not text.contains(word), "[글자] %s에 %s" % [path, word])
	var motion_text: String = FileAccess.get_file_as_string("res://scripts/duel/stage_motion.gd")
	_expect(errs, not motion_text.contains("func _process"), "[글자] stage_motion.gd에 _process")


func _spawn_duel() -> Node:
	var duel: Node = (load(DUEL_PATH) as PackedScene).instantiate()
	duel.set("practice_opponent", Plain.of(load(DuelScene.DEFAULT_OPPONENT_PATH) as OpponentData))
	duel.set("mouse_aim_enabled", false)
	duel.set("rng_seed", 1)
	_tree.root.add_child(duel)
	duel.set_process(false)
	duel.set_physics_process(false)
	_made.append(duel)
	return duel


## 양옆만 칠한 메모리 가림 장(가운데 띠는 0).
func _make_data() -> StageMotionData:
	var img := Image.create(MASK_SIZE.x, MASK_SIZE.y, false, Image.FORMAT_RGB8)
	for y in MASK_SIZE.y:
		for x in range(0, 150):
			img.set_pixel(x, y, Color(1, 0, 0))
		for x in range(500, MASK_SIZE.x):
			img.set_pixel(x, y, Color(1, 0, 0))
	var d := StageMotionData.new()
	d.mask = ImageTexture.create_from_image(img)
	d.light_amp = 0.02
	return d


func t872_place_door_clock() -> String:
	var errs: Array[String] = []
	var settings: Node = _settings_node()
	if settings == null:
		return "Settings가 없음"
	_was_motion_on = bool(settings.get("motion_on"))
	_check_door_closed(errs, settings)
	AmbientMotion.force_unlocked = true
	settings.set("motion_on", true)
	var duel: Node = _spawn_duel()
	var rect: TextureRect = duel.get("_stage") as TextureRect
	var bg: Node = rect.get_parent()
	var layer: StageMotion = StageMotion.attach(rect, StageData.new(), _make_data())
	duel.set("_stage_air", layer)
	_check_place(errs, duel, bg, rect, layer)
	if layer != null:
		_check_swap(errs, duel, bg)
		_check_clock(errs, duel, bg, settings, rect)
	_free_duels()
	AmbientMotion.force_unlocked = false
	settings.set("motion_on", _was_motion_on)
	return _result(errs)


func _free_duels() -> void:
	for node in _made:
		if is_instance_valid(node):
			node.free()
	_made.clear()


func _check_door_closed(errs: Array[String], settings: Node) -> void:
	var cases: Array = [[false, true, "잠김"], [true, false, "잠김을 풀고 움직임 멈춤"]]
	for c in cases:
		AmbientMotion.force_unlocked = c[0]
		settings.set("motion_on", c[1])
		var duel: Node = _spawn_duel()
		var rect: TextureRect = duel.get("_stage") as TextureRect
		var got: StageMotion = StageMotion.attach(rect, StageData.new(), _make_data())
		_expect(errs, got == null, "[닫힘] %s에서 층이 붙음" % c[2])
		_expect(errs, duel.get("_stage_air") == null, "[닫힘] %s에서 _stage_air가 있음" % c[2])
		var bg: Node = rect.get_parent()
		_expect(errs, bg.get_child_count() == 2 and bg.get_node_or_null(^"Color") != null and bg.get_node_or_null(^"Stage") != null, "[닫힘] %s에서 Background의 자식이 %d개" % [c[2], bg.get_child_count()])
		_free_duels()
	AmbientMotion.force_unlocked = false
	settings.set("motion_on", _was_motion_on)


func _check_place(errs: Array[String], duel: Node, bg: Node, rect: TextureRect, layer: StageMotion) -> void:
	_expect(errs, layer != null, "[자리] 문을 열었는데 층이 안 붙음")
	if layer == null:
		return
	_expect(errs, bg.find_children("StageAir", "", false, false).size() == 1, "[자리] StageAir가 하나가 아님")
	_expect(errs, layer.get_parent() == bg, "[자리] 부모가 Background가 아님")
	_expect(errs, layer.get_index() == rect.get_index() + 1, "[자리] Stage 바로 다음이 아님: %d / %d" % [layer.get_index(), rect.get_index()])
	_expect(errs, bg is CanvasLayer and (bg as CanvasLayer).layer == -2, "[자리] Background가 layer -2가 아님")
	for child in duel.get_children():
		if child is CanvasLayer and child != bg:
			_expect(errs, (child as CanvasLayer).layer > -2, "[자리] %s의 layer가 -2 이하" % child.name)
	for sibling in ["OpponentView", "HUD"]:
		var node: Node = duel.get_node_or_null(NodePath(sibling))
		_expect(errs, node != null and not bg.is_ancestor_of(node), "[자리] %s가 Background 아래에 있음" % sibling)
	_expect(errs, layer.mouse_filter == Control.MOUSE_FILTER_IGNORE, "[자리] mouse_filter가 IGNORE가 아님")
	var mat := layer.material as ShaderMaterial
	_expect(errs, mat != null, "[자리] 재질이 ShaderMaterial이 아님")
	if mat != null:
		_expect(errs, float(mat.get_shader_parameter(&"t_now")) == 0.0, "[자리] 붙을 때 t_now가 0이 아님")


## 장면의 commission이 null이면 기본 무대로 떨어지니 무대는 늘 Commission.new()로 바꾼다(T5).
func _check_swap(errs: Array[String], duel: Node, bg: Node) -> void:
	var c := Commission.new()
	c.stage = StageData.new()
	duel.set("commission", c)
	duel.call("_apply_stage")
	_expect(errs, bg.find_children("StageAir", "", false, false).size() == 0, "[바꿈] 경로 없는 무대로 바꿨는데 StageAir가 남음")
	_expect(errs, duel.get("_stage_air") == null, "[바꿈] _stage_air가 null이 아님")
	var real := Commission.new()
	real.stage = load("res://data/stages/court.tres") as StageData
	duel.set("commission", real)
	duel.call("_apply_stage")
	duel.call("_apply_stage")
	_expect(errs, bg.find_children("StageAir", "", false, false).size() == 1, "[court] _apply_stage 두 번 뒤 StageAir가 하나가 아님")
	var air: StageMotion = duel.get("_stage_air") as StageMotion
	var air_mat: ShaderMaterial = null if air == null else air.material as ShaderMaterial
	var air_mask: Texture2D = null if air_mat == null else air_mat.get_shader_parameter(&"mask") as Texture2D
	_expect(errs, air_mask != null and air_mask.resource_path == MASK_DIR + "court.png", "[court] 재질의 mask 경로가 court.png가 아님")


func _check_clock(errs: Array[String], duel: Node, bg: Node, settings: Node, rect: TextureRect) -> void:
	var a: StageMotion = StageMotion.attach(rect, StageData.new(), _make_data())
	duel.set("_stage_air", a)
	if a == null:
		errs.append("[시계] 층이 안 붙음")
		return
	var mat := a.material as ShaderMaterial
	for i in 60:
		duel.call("_update_views", STEP)
	var t_on: float = float(mat.get_shader_parameter(&"t_now"))
	_expect(errs, absf(t_on - 1.0) <= STEP * 1.5, "[시계] 1초 뒤 t_now %s" % t_on)
	duel.set("paused", true)
	for i in 30:
		duel.call("_process", STEP)
	_expect(errs, float(mat.get_shader_parameter(&"t_now")) == t_on, "[시계] 멈춤에서 시계가 감")
	duel.set("paused", false)
	settings.set("motion_on", false)
	a.advance(STEP)
	_expect(errs, not a.visible, "[시계] 움직임을 꺼도 보임")
	for i in 30:
		a.advance(STEP)
	_expect(errs, float(mat.get_shader_parameter(&"t_now")) == t_on, "[시계] 꺼진 동안 시계가 감")
	settings.set("motion_on", true)
	a.advance(STEP)
	_expect(errs, a.visible, "[시계] 켜도 안 보임")
	_expect(errs, float(mat.get_shader_parameter(&"t_now")) > t_on, "[시계] 켠 뒤 시계가 이어 가지 않음")
	var b: StageMotion = StageMotion.attach(rect, StageData.new(), _make_data())
	duel.set("_stage_air", b)
	_expect(errs, b != null and b.material != mat, "[재질] 두 번 붙인 층이 재질을 나눠 씀")
	_expect(errs, bg.find_children("StageAir", "", false, false).size() == 1, "[재질] 다시 붙인 뒤 StageAir가 하나가 아님")
