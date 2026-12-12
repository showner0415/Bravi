class_name RoomMotion
extends ColorRect
## G08b 7419: 방의 빛 웅덩이와 먼지 한 층(노드 이름 RoomLight). 시계는 이 노드의 _process 누적 하나(7388 · 7402)이고,
## 문이 닫히거나 데이터가 없으면 아무것도 붙이지 않는다(7389).

const LIGHT_SHADER := preload("res://scenes/ui/room_light.gdshader")
const SCREEN := Rect2(0, 0, 1280, 720)
const SEED_SLOTS := 40

var _material: ShaderMaterial
var _clock := 0.0
var _frozen := false


static func attach(parent: Control) -> RoomMotion:
	if parent == null or not AmbientMotion.on():
		return null
	var data := AmbientMotion.data()
	if data == null:
		return null
	var reach := Vector2(data.room_light_radius, data.room_light_radius)
	var box := Rect2(data.room_light_center - reach, reach * 2.0).intersection(SCREEN)
	if not box.has_area():
		return null
	var layer := RoomMotion.new()
	layer.name = "RoomLight"
	layer.mouse_filter = Control.MOUSE_FILTER_IGNORE
	layer.color = Color.WHITE
	layer.position = box.position
	layer.size = box.size
	# 같은 이름이면 같은 자리 — 셰이더의 sin 해시는 카드마다 달라 GDScript가 정한다.
	var rng := RandomNumberGenerator.new()
	rng.seed = hash(&"room_dust")
	var count := clampi(data.dust_count, 0, SEED_SLOTS)
	var seeds := PackedVector2Array()
	seeds.resize(SEED_SLOTS)
	for i in count:
		seeds[i] = Vector2(rng.randf(), rng.randf())
	var mat := ShaderMaterial.new()
	mat.shader = LIGHT_SHADER
	mat.set_shader_parameter(&"box_size", box.size)
	mat.set_shader_parameter(&"light_center", data.room_light_center - box.position)
	mat.set_shader_parameter(&"light_radius", data.room_light_radius)
	var lc := data.room_light_color
	mat.set_shader_parameter(&"light_color", Vector3(lc.r, lc.g, lc.b))
	mat.set_shader_parameter(&"amp", data.room_light_amp)
	mat.set_shader_parameter(&"hz_a", data.room_light_hz_a)
	mat.set_shader_parameter(&"hz_b", data.room_light_hz_b)
	mat.set_shader_parameter(&"light_mix", data.room_light_mix)
	mat.set_shader_parameter(&"dust_seeds", seeds)
	mat.set_shader_parameter(&"dust_n", count)
	var dc := data.dust_color
	mat.set_shader_parameter(&"dust_color", Vector3(dc.r, dc.g, dc.b))
	mat.set_shader_parameter(&"dust_alpha", data.dust_alpha)
	mat.set_shader_parameter(&"dust_size", data.dust_size_px)
	mat.set_shader_parameter(&"dust_rise", data.dust_rise_px)
	mat.set_shader_parameter(&"dust_sway", data.dust_sway_px)
	mat.set_shader_parameter(&"dust_sway_hz", data.dust_sway_hz)
	mat.set_shader_parameter(&"dust_fade", data.dust_fade_in)
	mat.set_shader_parameter(&"t_now", 0.0)
	layer._material = mat
	layer.material = mat
	parent.add_child(layer)
	return layer


## −1~1, f(0) = 0. 셰이더와 같은 식.
static func flicker(t: float, hz_a: float, hz_b: float, mix: float) -> float:
	return mix * sin(TAU * hz_a * t) + (1.0 - mix) * sin(TAU * hz_b * t)


## 0~1, f(0) = 0. 셰이더와 같은 식.
static func dust_env(t: float, fade: float) -> float:
	return smoothstep(0.0, fade, t)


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


func _process(delta: float) -> void:
	advance(delta)
