class_name ClientMotion
extends Node
## G08 7406: 손님 그림의 숨 · 서기 · 까딱임 · 깜빡임. 손대는 것은 Portrait의 position.y · rotation · pivot_offset · material · texture(깜빡임 동안만)뿐이고(7393),
## 시계는 이 노드의 _process 누적 하나다(7402). 문이 닫히면 아무것도 붙이지 않는다(7389).

const Ui := preload("res://scripts/day_ui.gd")
const BREATH_SHADER := preload("res://scenes/ui/client_breath.gdshader")

var _client: Control
var _portrait: TextureRect
var _material: ShaderMaterial
var _data: AmbientMotionData
var _partner := false
## 7444: 서기 · 까딱임을 건너뜀(짝과 정산의 손님). 정산은 이미 제자리라 서기가 곧바로 내려앉힌다.
var _still := false
var _home_pos := Vector2.ZERO
var _home_rot := 0.0
var _home_pivot := Vector2.ZERO
var _home_material: Material
var _home_texture: Texture2D
var _blink_tex: Texture2D
var _blink_rng: RandomNumberGenerator
var _blink_next := 0.0
var _blink_left := 0.0
var _active := false
var _frozen := false
var _clock := 0.0
var _settle := -1.0
var _nod := -1.0
var _speaking := false
## 글 흐름의 클래스 이름을 적지 않는다 — T6075가 그 이름을 쓰는 파일 목록을 지킨다.
var _flow: Node


## 닫힌 문 · 데이터 없음 · 그림 없음이면 아무것도 붙이지 않고 null.
static func attach(client: Control, role: StringName) -> ClientMotion:
	if client == null or not AmbientMotion.on():
		return null
	var portrait := client.get_node_or_null(^"Portrait") as TextureRect
	var data := AmbientMotion.data()
	if portrait == null or data == null:
		return null
	var motion := ClientMotion.new()
	motion.name = "Motion"
	motion._client = client
	motion._portrait = portrait
	motion._data = data
	motion._partner = role == &"partner"
	motion._still = role == &"partner" or role == &"breath_only"
	motion._home_pos = portrait.position
	motion._home_rot = portrait.rotation
	motion._home_pivot = portrait.pivot_offset
	motion._home_material = portrait.material
	motion._home_texture = portrait.texture
	motion._find_blink()
	motion._material = ShaderMaterial.new()
	motion._material.shader = BREATH_SHADER
	client.add_child(motion)
	motion._engage()
	return motion


## 말이 흐르는 동안 까딱인다. 손님에 Motion이 없으면(문이 닫혔으면) 아무것도 안 한다.
static func follow(client: Node, flow: Node) -> void:
	if client == null or flow == null:
		return
	var motion := client.get_node_or_null(^"Motion") as ClientMotion
	if motion == null:
		return
	motion._flow = flow
	flow.connect(&"flow_started", motion._on_flow_started)
	flow.connect(&"flow_finished", motion._on_flow_finished)


## 녹화 도구만: 숨 시계를 t에 놓고 서기 · 까딱임은 0으로 더 흐르지 않게 한다.
func freeze_at(t: float, eyes_closed := false) -> void:
	_frozen = true
	_clock = t
	_settle = -1.0
	_nod = -1.0
	_blink_left = 0.0
	if _blink_tex != null:
		_portrait.texture = _blink_tex if eyes_closed else _home_texture
	_apply()


func has_blink() -> bool:
	return _blink_tex != null


func is_blinking() -> bool:
	return _blink_tex != null and is_instance_valid(_portrait) and _portrait.texture == _blink_tex


func advance(delta: float) -> void:
	if not is_instance_valid(_portrait):
		return
	if not AmbientMotion.on():
		if _active:
			_rest()
		return
	if not _active:
		_engage()
	if _frozen:
		_apply()
		return
	_clock += delta
	_step_blink(delta)
	if not is_instance_valid(_flow):
		_speaking = false
	if not _still:
		_step_settle(delta)
		_step_nod(delta)
	_apply()


func _process(delta: float) -> void:
	advance(delta)


func _on_flow_started(_speaker: StringName, _text: String) -> void:
	_speaking = true
	if _nod < 0.0:
		_nod = 0.0


func _on_flow_finished(_speaker: StringName, _skipped: bool) -> void:
	_speaking = false


func _engage() -> void:
	_active = true
	_portrait.material = _material
	_portrait.pivot_offset = Vector2(_portrait.size.x / 2.0, _portrait.size.y)


func _rest() -> void:
	_active = false
	_nod = -1.0
	_blink_left = 0.0
	_portrait.texture = _home_texture
	_portrait.position = _home_pos
	_portrait.rotation = _home_rot
	_portrait.pivot_offset = _home_pivot
	_portrait.material = _home_material


## 7417: 감은 눈 장은 그림 폴더의 blink/ 아래 같은 이름. 차례는 파일 이름으로 씨를 둔 정해진 차례(무작위 아님).
func _find_blink() -> void:
	if _home_texture == null or _home_texture.resource_path.is_empty():
		return
	var path := _home_texture.resource_path
	var blink_path := path.get_base_dir() + "/blink/" + path.get_file()
	if not ResourceLoader.exists(blink_path):
		return
	_blink_tex = load(blink_path) as Texture2D
	if _blink_tex == null:
		return
	_blink_rng = RandomNumberGenerator.new()
	_blink_rng.seed = path.get_file().hash()
	_blink_next = _blink_rng.randf_range(_data.blink_first_min, _data.blink_first_max)


func _step_blink(delta: float) -> void:
	if _blink_tex == null:
		return
	_blink_next -= delta
	if _blink_left > 0.0:
		_blink_left -= delta
		if _blink_left <= 0.0:
			_blink_left = 0.0
			_portrait.texture = _home_texture
	if _blink_next <= 0.0 and _blink_left <= 0.0:
		_blink_left = _data.blink_time
		_blink_next += _blink_rng.randf_range(_data.blink_every_min, _data.blink_every_max)
		_portrait.texture = _blink_tex


func _step_settle(delta: float) -> void:
	if _settle < 0.0 and _client.position.is_equal_approx(Ui.CLIENT_POS):
		_settle = 0.0
	if _settle >= 0.0:
		_settle += delta


func _step_nod(delta: float) -> void:
	if _nod < 0.0:
		return
	_nod += delta
	if _nod >= _data.nod_every:
		_nod = _nod - _data.nod_every if _speaking else -1.0


func _apply() -> void:
	var height := maxf(_portrait.size.y, 1.0)
	var t := _clock - (_data.partner_delay * _data.breath_period if _partner else 0.0)
	var amount := minf(_data.breath_stretch, _data.breath_head_px / height)
	_material.set_shader_parameter(&"lift", amount * AmbientMotion.breath(t, _data.breath_period))
	_material.set_shader_parameter(&"axis_y", _data.breath_axis_y)
	_material.set_shader_parameter(&"chest_top_y", _data.breath_chest_top_y)
	if _still:
		return
	var drop := _data.settle_px * AmbientMotion.bump(_settle, _data.settle_time) if _settle >= 0.0 else 0.0
	_portrait.position = Vector2(_home_pos.x, _home_pos.y + drop)
	var nod := _data.nod_deg * AmbientMotion.bump(_nod, _data.nod_time) if _nod >= 0.0 else 0.0
	_portrait.rotation = _home_rot + deg_to_rad(nod)
