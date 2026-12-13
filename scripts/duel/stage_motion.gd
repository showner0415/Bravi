class_name StageMotion
extends ColorRect
## G11 7451: 무대 그림 바로 위의 빛 · 먼지 · 물결 · 안개 한 층(노드 이름 StageAir). 시계는 advance 누적 하나이고
## 그것을 DuelScene._update_views가 부른다(멈춤에 함께 선다 — 7388). 문이 닫히거나 데이터가 없으면 아무것도 붙이지 않는다(7389).

const AIR_SHADER := preload("res://scenes/duel/stage_air.gdshader")
const DATA_DIR := "res://data/stage_motion/"
const SEED_SLOTS := 40

var _material: ShaderMaterial
var _clock := 0.0
var _frozen := false


## 열쇠는 무대 파일의 이름이다 — StageData.place_of는 부두를 광장으로 돌려 쓰면 안 된다(7452).
static func data_for(stage: StageData) -> StageMotionData:
	if stage == null or stage.resource_path == "":
		return null
	var path := DATA_DIR + stage.resource_path.get_file().get_basename() + ".tres"
	if not ResourceLoader.exists(path):
		return null
	return load(path) as StageMotionData


static func has_layers(d: StageMotionData) -> bool:
	if d == null or d.mask == null:
		return false
	return d.light_amp > 0.0 \
		or (d.dust_alpha > 0.0 and d.dust_count > 0) \
		or (d.glint_alpha > 0.0 and d.glint_count > 0) \
		or d.mist_alpha > 0.0


static func attach(stage_rect: TextureRect, stage: StageData, data_override: StageMotionData = null) -> StageMotion:
	if stage_rect == null:
		return null
	var host: Node = stage_rect.get_parent()
	var old: Node = host.get_node_or_null(^"StageAir") if host != null else null
	if old != null:
		host.remove_child(old)
		old.queue_free()
	if host == null or stage == null or not AmbientMotion.on():
		return null
	var data: StageMotionData = data_override if data_override != null else data_for(stage)
	if not has_layers(data):
		return null
	var layer := StageMotion.new()
	layer.name = "StageAir"
	layer.mouse_filter = Control.MOUSE_FILTER_IGNORE
	layer.color = Color.WHITE
	layer.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	var mat := ShaderMaterial.new()
	mat.shader = AIR_SHADER
	mat.set_shader_parameter(&"t_now", 0.0)
	mat.set_shader_parameter(&"fade_in", data.fade_in)
	mat.set_shader_parameter(&"mask", data.mask)
	var lc := data.light_color
	mat.set_shader_parameter(&"light_color", Vector3(lc.r, lc.g, lc.b))
	mat.set_shader_parameter(&"light_amp", data.light_amp)
	mat.set_shader_parameter(&"light_hz_a", data.light_hz_a)
	mat.set_shader_parameter(&"light_hz_b", data.light_hz_b)
	mat.set_shader_parameter(&"light_mix", data.light_mix)
	var dust_n := clampi(data.dust_count, 0, SEED_SLOTS)
	var dust_seeds := PackedVector2Array()
	dust_seeds.resize(SEED_SLOTS)
	var rng := RandomNumberGenerator.new()
	rng.seed = hash(&"stage_dust")
	for i in dust_n:
		dust_seeds[i] = Vector2(rng.randf(), rng.randf())
	mat.set_shader_parameter(&"dust_seeds", dust_seeds)
	mat.set_shader_parameter(&"dust_n", dust_n)
	var db := data.dust_box
	mat.set_shader_parameter(&"dust_box", Vector4(db.position.x, db.position.y, db.size.x, db.size.y))
	mat.set_shader_parameter(&"dust_alpha", data.dust_alpha)
	mat.set_shader_parameter(&"dust_size", data.dust_size_px)
	mat.set_shader_parameter(&"dust_rise", data.dust_rise_px)
	mat.set_shader_parameter(&"dust_sway", data.dust_sway_px)
	mat.set_shader_parameter(&"dust_sway_hz", data.dust_sway_hz)
	var dc := data.dust_color
	mat.set_shader_parameter(&"dust_color", Vector3(dc.r, dc.g, dc.b))
	var glint_n := clampi(data.glint_count, 0, SEED_SLOTS)
	var glint_seeds := PackedVector2Array()
	glint_seeds.resize(SEED_SLOTS)
	var glint_phase := PackedFloat32Array()
	glint_phase.resize(SEED_SLOTS)
	rng.seed = hash(&"stage_glint")
	for i in glint_n:
		glint_seeds[i] = Vector2(rng.randf(), rng.randf())
		glint_phase[i] = rng.randf() * TAU
	mat.set_shader_parameter(&"glint_seeds", glint_seeds)
	mat.set_shader_parameter(&"glint_phase", glint_phase)
	mat.set_shader_parameter(&"glint_n", glint_n)
	var gb := data.glint_box
	mat.set_shader_parameter(&"glint_box", Vector4(gb.position.x, gb.position.y, gb.size.x, gb.size.y))
	mat.set_shader_parameter(&"glint_alpha", data.glint_alpha)
	mat.set_shader_parameter(&"glint_len", data.glint_len_px)
	mat.set_shader_parameter(&"glint_hz", data.glint_hz)
	var gc := data.glint_color
	mat.set_shader_parameter(&"glint_color", Vector3(gc.r, gc.g, gc.b))
	mat.set_shader_parameter(&"mist_alpha", data.mist_alpha)
	var mc := data.mist_color
	mat.set_shader_parameter(&"mist_color", Vector3(mc.r, mc.g, mc.b))
	mat.set_shader_parameter(&"mist_wave", data.mist_wave_px)
	mat.set_shader_parameter(&"mist_drift", data.mist_drift_px)
	layer._material = mat
	layer.material = mat
	stage_rect.add_sibling(layer)
	return layer


## −1~1, f(0) = 0. 셰이더와 같은 식.
static func light_wave(t: float, hz_a: float, hz_b: float, mix: float) -> float:
	return mix * sin(TAU * hz_a * t) + (1.0 - mix) * sin(TAU * hz_b * t)


## 0~1, f(0) = 0. 셰이더의 들어옴과 같은 식.
static func fade(t: float, fade_in: float) -> float:
	return smoothstep(0.0, fade_in, t)


## 0~1. 셰이더의 획 밝기와 같은 식(위상 0이면 f(0) = 0).
static func glint_level(t: float, hz: float, phase: float) -> float:
	var s := maxf(0.0, sin(TAU * hz * t + phase))
	return s * s


## 녹화 도구만: 시계를 t에 놓고 더 흐르지 않게 한다.
func freeze_at(t: float) -> void:
	_frozen = true
	_clock = t
	_material.set_shader_parameter(&"t_now", _clock)


func advance(delta: float) -> void:
	if not AmbientMotion.on():
		visible = false
		return
	visible = true
	if _frozen:
		return
	_clock += delta
	_material.set_shader_parameter(&"t_now", _clock)
