class_name StageProps
extends Control
## G12 7467~7469: 바탕 그림에서 오려 낸 물체(간판 · 등)를 Background의 마지막 자식 층(노드 이름 StageProps)으로 얹어 걸린 축에서 흔든다.
## 시계는 advance 누적 하나(DuelScene._update_views가 부름). t = 0이면 각 0이고, 움직임을 끄면 층을 숨기고 원 그림을 되건다(메운 바탕에 간판이 없어지니).

var _stage_rect: TextureRect
var _orig_texture: Texture2D
var _base: Texture2D
var _data: StageMotionData
var _nodes: Array[TextureRect] = []
var _clock := 0.0
var _frozen := false


static func attach(stage_rect: TextureRect, stage: StageData, data_override: StageMotionData = null) -> StageProps:
	if stage_rect == null:
		return null
	var host: Node = stage_rect.get_parent()
	var old: Node = host.get_node_or_null(^"StageProps") if host != null else null
	if old != null:
		if old is StageProps and stage_rect.texture == (old as StageProps)._base:
			stage_rect.texture = (old as StageProps)._orig_texture
		host.remove_child(old)
		old.queue_free()
	if host == null or stage == null or not AmbientMotion.on():
		return null
	var data: StageMotionData = data_override if data_override != null else StageMotion.data_for(stage)
	if data == null or data.base == null or data.props.is_empty():
		return null
	var layer := StageProps.new()
	layer.name = "StageProps"
	layer.mouse_filter = Control.MOUSE_FILTER_IGNORE
	layer.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	layer._stage_rect = stage_rect
	layer._orig_texture = stage_rect.texture
	layer._base = data.base
	layer._data = data
	var s: float = float(ProjectSettings.get_setting("display/window/size/viewport_width", 1280)) / float(data.base.get_width())
	for p in data.props:
		var node := TextureRect.new()
		node.mouse_filter = Control.MOUSE_FILTER_IGNORE
		node.texture = p.texture
		node.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		node.stretch_mode = TextureRect.STRETCH_SCALE
		node.position = Vector2(p.origin_px) * s
		node.size = Vector2(p.texture.get_size()) * s
		node.pivot_offset = (p.pivot_px - Vector2(p.origin_px)) * s
		node.rotation = 0.0
		node.name = p.texture.resource_path.get_file().get_basename() if p.texture.resource_path != "" else "Prop%d" % layer._nodes.size()
		layer.add_child(node)
		layer._nodes.append(node)
	stage_rect.texture = data.base
	host.add_child(layer)
	return layer


## 도. θ(t) = swing_deg × fade × 박자의 합, t = 0이면 0이고 |θ| ≤ swing_deg.
static func angle_at(t: float, p: StagePropData, fade_in: float) -> float:
	return p.swing_deg * StageMotion.fade(t, fade_in) * StageMotion.light_wave(t, p.hz_a, p.hz_b, p.mix)


## 녹화 도구만: 시계를 t에 놓고 더 흐르지 않게 한다.
func freeze_at(t: float) -> void:
	_frozen = true
	_clock = t
	_apply()


func advance(delta: float) -> void:
	if not AmbientMotion.on():
		visible = false
		if _stage_rect.texture == _base:
			_stage_rect.texture = _orig_texture
		return
	visible = true
	if _stage_rect.texture != _base:
		_stage_rect.texture = _base
	if _frozen:
		return
	_clock += delta
	_apply()


func _apply() -> void:
	for i in _nodes.size():
		_nodes[i].rotation = deg_to_rad(angle_at(_clock, _data.props[i], _data.fade_in))
