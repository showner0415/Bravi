class_name PlayerSwordView
extends Node2D
## 화면 아래의 내 손과 칼. 표시만 한다(판정은 DuelCore).

const DT := preload("res://scripts/duel/duel_types.gd")

const COLOR_READY := Color(0.85, 0.85, 0.9)
const COLOR_WINDUP := Color(1.0, 0.9, 0.3)
const COLOR_RECOVER := Color(0.45, 0.45, 0.5)
const COLOR_GUARD := Color(0.3, 0.85, 0.45)
const COLOR_GUARD_FRESH := Color(0.4, 0.95, 1.0)
const COLOR_STEPPING := Color(0.6, 0.75, 0.95)
const COLOR_PARRY := Color(1.0, 0.85, 0.2)
const COLOR_BLOCK := Color(1.0, 1.0, 1.0)
const COLOR_GRAZED := Color(0.95, 0.25, 0.25)
## 엉킴 경고의 테두리 색. 칼의 색(상태)은 바꾸지 않고 테두리만 두른다.
const COLOR_BIND := Color(1.0, 0.45, 0.2)
## 칼 선(폭 2.9) 바깥으로 지금과 같은 폭 3.5가 보이게 넓혔다(결정 306).
const BIND_OUTLINE_WIDTH := 10.0
const OUTLINE_COLOR := Color("3B2A1E")
const OUTLINE_WIDTH := 2.9
## 엉킴 경고의 깜박임(1초에 몇 번). 깜박임은 테두리의 투명도로 한다(visible은 경고의 켜짐·꺼짐이다).
const BIND_BLINK_RATE := 3.0

## 방향별 가로 위치(화면 너비 비율)와 칼 기울기(라디안).
const DIRECTION_X: Array[float] = [0.3, 0.5, 0.7]
const DIRECTION_TILT: Array[float] = [-0.4, 0.0, 0.4]
## 높이별 세로 이동(px). 상단은 칼을 높이 든다.
const HEIGHT_SHIFT: Array[float] = [-70.0, 0.0, 45.0]
## 공격 때 칼이 앞으로(화면 위로) 나가는 거리.
const LUNGE := 150.0

var _flash_color := Color.WHITE
var _flash_until := -INF
var _snap := true
## 번쩍임용 시계(실제 시간).
var _clock := 0.0

## 손 그림. 비면 자리 표시(Hand·Label)가 보인다(결정 302).
@export var hand_art: PartArt
## 칼 그림(레이피어). 비면 씬의 여덟 점 다각형과 선이다(결정 328).
@export var sword_art: PartArt

## 상대의 상태 색 셰이더를 내 칼 그림에 쓴다: 칠만 상태 색이 되고 짙은 선은 남는다(결정 327).
const TINT_SHADER := preload("res://scenes/duel/opponent_part.gdshader")
## 칼에는 남길 고유 색이 없어 상태 색을 다 얹는다(상대는 80%).
const TINT_AMOUNT := 1.0
## 칼 둘레에 한 겹 더 두르는 짙은 테(바깥으로 보이는 폭). 상대가 내 칼과 같은 색일 때도 칼날의 윤곽이 남는다(판 P2-2).
const RIM_WIDTH := 2.5
## 엉킴 테두리는 그 테 바깥으로 3.5가 보인다(결정 330): (2.5 + 3.5) × 2.
const BIND_ART_WIDTH := 12.0
const GUARD_WIDTH := 1.8
## 막기 때 그림 뒤에 보이는 넓은 색 면의 불투명도(사용자가 고른 시안의 값, 결정 329).
const GUARD_PLATE_ALPHA := 0.784
## 휩쓸기를 끌며 막을 때의 떨림(초, Hz). 폭은 값 사전의 tremble이다.
const TREMBLE_SEC := 0.12
const TREMBLE_HZ := 30.0

var _sword_material: ShaderMaterial

## 타격감(계획 H01, 결정 817). 꺼져 있으면 그린 자리는 보간한 자리 그대로다.
var feel_enabled := true
var feel: FeelData
var _fx_t := 0.0
var _base_pos := Vector2.ZERO
var _base_rot := 0.0
var _world_off := Vector2.ZERO
var _kick_vec := Vector2.ZERO
var _kick_rot := 0.0
var _kick_t0 := -INF
var _kick_tscale := 1.0
var _tremble_px := 0.0
var _tremble_t0 := -INF
var _windup_mult := 1.0
var _spark: Node2D
var _spark_t0 := -INF
var _spark_radius := 0.0

@onready var _sword: Polygon2D = $Sword
## 엉킴 경고: 칼의 테두리. 칼 뒤에 그려 칼의 상태 색이 그대로 보인다.
var _bind_warning: Line2D


func _ready() -> void:
	# 엉킴 테두리가 바뀐 다각형을 따르게 맨 먼저 한다.
	var has_sword_art := _apply_sword_art()
	_bind_warning = Line2D.new()
	_bind_warning.name = "BindWarning"
	_bind_warning.points = _sword.polygon
	_bind_warning.closed = true
	_bind_warning.width = BIND_ART_WIDTH if has_sword_art else BIND_OUTLINE_WIDTH
	_bind_warning.default_color = COLOR_BIND
	_bind_warning.joint_mode = Line2D.LINE_JOINT_ROUND
	_bind_warning.show_behind_parent = true
	_bind_warning.visible = false
	_sword.add_child(_bind_warning)
	# 그림에는 선이 들어 있다. 따로 긋는 선은 그림이 없을 때만 쓴다.
	if not has_sword_art:
		var outline := Line2D.new()
		outline.name = "Outline"
		outline.points = _sword.polygon
		outline.closed = true
		outline.width = OUTLINE_WIDTH
		outline.default_color = OUTLINE_COLOR
		outline.joint_mode = Line2D.LINE_JOINT_ROUND
		_sword.add_child(outline)
	_spark = ImpactFx.make_spark()
	add_child(_spark)
	_apply_hand_art()


## 칼 그림을 건다. Sword(다각형)는 그림의 실루엣 꼴이 되어 막기 때만 보이는 신호 판으로 남는다(결정 328).
func _apply_sword_art() -> bool:
	var art: Sprite2D = $Sword/Art
	var has_art := sword_art != null and sword_art.texture != null and sword_art.outline.size() >= 3
	art.visible = has_art
	if not has_art:
		return false
	var points := PackedVector2Array()
	for point in sword_art.outline:
		points.append((point - sword_art.joint) * sword_art.units_per_px)
	_sword.polygon = points
	art.texture = sword_art.texture
	art.offset = -sword_art.joint
	art.scale = sword_art.units_per_px
	_sword_material = ShaderMaterial.new()
	_sword_material.shader = TINT_SHADER
	_sword_material.set_shader_parameter(&"tint_amount", TINT_AMOUNT)
	art.material = _sword_material
	# 그림의 자식이라 막기에서도 늘지 않고 그림을 따라간다. 좌표는 텍스처 화소다.
	var rim := Line2D.new()
	rim.name = "Rim"
	for point in sword_art.outline:
		rim.add_point(point - sword_art.joint)
	rim.closed = true
	rim.width = 2.0 * RIM_WIDTH / sword_art.units_per_px.x
	rim.default_color = OUTLINE_COLOR
	rim.joint_mode = Line2D.LINE_JOINT_ROUND
	rim.show_behind_parent = true
	art.add_child(rim)
	return true


func _apply_hand_art() -> void:
	var art: Sprite2D = $HandArt
	var has_art := hand_art != null and hand_art.texture != null
	art.visible = has_art
	$Hand.visible = not has_art
	$Label.visible = not has_art
	if has_art:
		art.texture = hand_art.texture
		art.offset = -hand_art.joint
		art.scale = hand_art.units_per_px


func setup() -> void:
	_flash_until = -INF
	_snap = true
	reset_fx()


func on_event(ev: Dictionary) -> void:
	if ev["type"] == DuelRecord.ATTACK_START:
		_windup_mult = 1.0
	if ev["type"] != DuelRecord.STRIKE:
		return
	match ev["result"]:
		DT.StrikeResult.PARRIED:
			_flash_color = COLOR_PARRY
			_flash_until = _clock + 0.25
		DT.StrikeResult.BLOCKED:
			_flash_color = COLOR_BLOCK
			_flash_until = _clock + 0.12
		DT.StrikeResult.GRAZE, DT.StrikeResult.HIT:
			_flash_color = COLOR_GRAZED
			_flash_until = _clock + 0.25


func update_view(core: DuelCore, display_time: float, viewport_size: Vector2, delta: float) -> void:
	_clock += delta
	var state := core.player_state
	var attacking := state == DT.PlayerState.WINDUP or state == DT.PlayerState.RECOVER
	# 공격 중에는 좌클릭 순간에 고정된 조준을 보여 준다.
	var direction := core.attack_direction if attacking else core.aim_direction
	var height := core.attack_height if attacking else core.aim_height

	var target := Vector2(viewport_size.x * DIRECTION_X[direction],
		viewport_size.y - 70.0 + HEIGHT_SHIFT[height])
	var tilt := DIRECTION_TILT[direction]
	var color := COLOR_READY
	var blade_width := 1.0

	var span := maxf(core.player_state_end - core.player_state_start, 0.001)
	var progress := clampf((display_time - core.player_state_start) / span, 0.0, 1.0)
	match state:
		DT.PlayerState.WINDUP:
			target.y += attack_offset_y(true, progress, feel if feel_enabled else null, _windup_mult)
			color = COLOR_WINDUP
		DT.PlayerState.RECOVER:
			target.y += attack_offset_y(false, progress, feel if feel_enabled else null)
			color = COLOR_RECOVER
		DT.PlayerState.GUARD:
			target.y -= 25.0
			blade_width = GUARD_WIDTH
			var in_parry_window := display_time - core.guard_enter_time <= core.weapon.parry_window
			color = COLOR_GUARD_FRESH if (core.guard_fresh and in_parry_window) else COLOR_GUARD
		DT.PlayerState.STEPPING:
			color = COLOR_STEPPING

	if _clock < _flash_until:
		color = _flash_color

	var smooth := 1.0 - exp(-22.0 * delta) if delta > 0.0 else 0.0
	if _snap:
		smooth = 1.0
		_snap = false
	_base_pos = _base_pos.lerp(target, smooth)
	_base_rot = lerpf(_base_rot, tilt, smooth)
	_apply_fx()
	_sword.color = color
	_sword.scale = Vector2(blade_width, 1.0)
	if _sword_material != null:
		_sword_material.set_shader_parameter(&"tint_color", Vector3(color.r, color.g, color.b))
		# 그림은 늘이지 않는다: 판의 가로 배율을 되돌린다(결정 329).
		($Sword/Art as Sprite2D).scale.x = sword_art.units_per_px.x / blade_width
		_sword.self_modulate.a = GUARD_PLATE_ALPHA if state == DT.PlayerState.GUARD else 0.0
	# 엉킴 경고는 칼의 색을 덮지 않는다(막기·패리 창의 색이 그대로 보여야 한다). 테두리만 켠다.
	_bind_warning.visible = DuelHud.bind_warning_now(core)
	if _bind_warning.visible:
		_bind_warning.default_color.a = 0.55 + 0.45 * absf(sin(_clock * PI * BIND_BLINK_RATE))


# ---------------------------------------------------------------- 타격감(계획 H01, 결정 817)

## 공격의 세로 자리(음수가 위). feel이 없으면 지금의 곡선이다. 판정 시각(진행 1.0)에는 어느 쪽이든 같은 자리다.
## WINDUP: 처음 windup_pull_frac 동안 아래로 당겼다가 ease-in으로 뻗는다. RECOVER: ease-out으로 천천히 거둔다.
static func attack_offset_y(windup: bool, progress: float, feel: FeelData, mult := 1.0) -> float:
	if feel == null:
		return -LUNGE * progress if windup else -LUNGE * (1.0 - progress)
	if not windup:
		return -LUNGE * pow(1.0 - progress, feel.recover_ease)
	var pull := feel.windup_pull_px * mult
	if progress < feel.windup_pull_frac:
		return pull * progress / feel.windup_pull_frac
	var q := (progress - feel.windup_pull_frac) / maxf(1.0 - feel.windup_pull_frac, 0.001)
	return pull + (-LUNGE - pull) * pow(q, feel.windup_ease)


func set_fx_time(t: float) -> void:
	_fx_t = t
	_apply_fx()


func set_world_offset(v: Vector2) -> void:
	_world_off = v if feel_enabled else Vector2.ZERO
	_apply_fx()


func reset_fx() -> void:
	_kick_vec = Vector2.ZERO
	_kick_rot = 0.0
	_kick_t0 = -INF
	_tremble_px = 0.0
	_tremble_t0 = -INF
	_windup_mult = 1.0
	_world_off = Vector2.ZERO
	_spark_t0 = -INF
	if _spark != null:
		_spark.visible = false
		_apply_fx()


func on_impact(moment: StringName, ev: Dictionary, values: Dictionary) -> void:
	if not feel_enabled or feel == null:
		return
	var type: StringName = ev.get("type", &"")
	if moment == &"lunge_start":
		_windup_mult = float(values.get("windup_mult", 1.0))
	var kick: Vector2 = values.get("kick", Vector2.ZERO)
	var rot := float(values.get("kick_rot", 0.0))
	if moment == &"parry":
		# 쳐내기: 상대 타격 방향의 바깥으로 튀고 그쪽으로 기운다.
		var side := _side_of(ev.get("attack"))
		kick = Vector2(kick.length() * side, 0.0) if side != 0 else Vector2(0.0, -kick.length())
		rot *= side if side != 0 else 1.0
	elif type == DuelRecord.ATTACK:
		kick.x *= _side_of_direction(int(ev.get("direction", DT.Direction.CENTER)))
	if kick != Vector2.ZERO or rot != 0.0:
		_kick_vec = kick
		_kick_rot = rot
		_kick_t0 = _fx_t
		_kick_tscale = feel.parry_return_sec / (feel.heavy_return_sec if values.get("kick_heavy", false) else feel.parry_return_sec)
	var cell := float(values.get("kick_cell", 0.0))
	if cell > 0.0:
		var side := _side_of(ev.get("attack"))
		_kick_vec = Vector2(cell * side, 0.0) if side != 0 else Vector2(0.0, -cell)
		_kick_rot = 0.0
		_kick_t0 = _fx_t
		_kick_tscale = 1.0
	var tremble := float(values.get("tremble", 0.0))
	if tremble > 0.0:
		_tremble_px = tremble
		_tremble_t0 = _fx_t
	var level := int(values.get("spark", 0))
	if level > 0 and type == DuelRecord.STRIKE:
		var poly := _sword.polygon
		if poly.size() >= 3:
			var lo := INF
			var hi := -INF
			var left := INF
			var right := -INF
			for p in poly:
				lo = minf(lo, p.y)
				hi = maxf(hi, p.y)
				left = minf(left, p.x)
				right = maxf(right, p.x)
			_spark.position = _sword.position + Vector2((left + right) * 0.5, lo + (hi - lo) / 6.0)
		_spark_radius = ImpactFx.spark_radius(level, feel)
		_spark_t0 = _fx_t
		_update_spark()


## 타격 방향의 쪽: 왼쪽 -1, 오른쪽 +1, 가운데 0.
static func _side_of_direction(direction: int) -> float:
	return float(direction - 1)


func _side_of(attack: Variant) -> float:
	return _side_of_direction(attack.direction) if attack is AttackData else 0.0


func _apply_fx() -> void:
	# 첫 걸음(setup 뒤)은 update_view가 자리를 맞춘다: 그 전에 자리를 쓰면 처음 위치를 지운다.
	if _snap:
		return
	var off := Vector2.ZERO
	var rot := 0.0
	if feel_enabled and feel != null:
		off = _world_off
		var s := _fx_t - _kick_t0
		if s >= 0.0 and s < 1.0:
			var k := ImpactFx.spring_k(s * _kick_tscale, feel)
			off += _kick_vec * k
			rot += _kick_rot * k
		var ts := _fx_t - _tremble_t0
		if ts >= 0.0 and ts < TREMBLE_SEC:
			off.x += _tremble_px * sin(TAU * TREMBLE_HZ * ts) * (1.0 - ts / TREMBLE_SEC)
	position = _base_pos + off
	rotation = _base_rot + rot
	_update_spark()


func _update_spark() -> void:
	if _spark == null:
		return
	var age := _fx_t - _spark_t0
	if not feel_enabled or feel == null or age < 0.0 or age >= feel.spark_sec:
		_spark.visible = false
		return
	_spark.visible = true
	_spark.scale = Vector2.ONE * _spark_radius
	_spark.modulate.a = 1.0 - age / feel.spark_sec
