class_name OpponentView
extends Node2D
## 파츠 그림으로 된 상대. 표시만 한다(판정은 DuelCore).
##
## 파츠 노드의 이름·계층·원점은 아트와 리깅의 기준이다 (docs/DECISIONS.md 결정 12):
##   Legs / Torso > Head > Hat / Torso > Arm > Hand > Sword. 원점은 관절(골반, 목, 어깨, 손목).
## 그림은 파츠마다 첫 자식 Sprite2D "Art"에 건다(결정 255). 포즈는 관절에서 돌린다(결정 257·258).
## 이 스크립트는 파츠를 Node2D 이상의 타입으로 가정하지 않는다(나중에 Bone2D로 바꿀 수 있게).

const DT := preload("res://scripts/duel/duel_types.gd")
const Controls := preload("res://scripts/controls.gd")
const PART_SHADER := preload("res://scenes/duel/opponent_part.gdshader")

const PART_PATHS := {
	DT.Part.LEGS: ^"Legs",
	DT.Part.TORSO: ^"Torso",
	DT.Part.HEAD: ^"Torso/Head",
	DT.Part.HAT: ^"Torso/Head/Hat",
	DT.Part.SWORD_ARM: ^"Torso/Arm",
	DT.Part.SWORD_HAND: ^"Torso/Arm/Hand",
}
## 상태 색을 입히는 파츠. 모자와 칼은 제 색을 유지한다.
const TINTED: Array[int] = [DT.Part.LEGS, DT.Part.TORSO, DT.Part.HEAD, DT.Part.SWORD_ARM, DT.Part.SWORD_HAND]

const COLOR_STRIKE := Color(0.95, 0.2, 0.2)
const COLOR_RECOVERY := Color(0.3, 0.5, 0.95)
const COLOR_STAGGER := Color(0.65, 0.35, 0.85)
const COLOR_TOUCHED := Color(1.0, 1.0, 1.0)
## 팔 둔함이 걸린 동안 칼 든 팔 파츠의 물(계획 R02 D4).
const COLOR_ARM_SLOW := Color(0.55, 0.55, 0.58)
const TINT_AMOUNT := 0.8
const TOUCH_FLASH_TIME := 0.18
const DEFLECT_TEXT_TIME := 0.6
const COMPLACENT_TEXT := "방심"
## 조준 테두리의 굵기(파츠 단위). 텍스처 화소로는 이 값 ÷ 단위/화소.
const OUTLINE_UNITS := 5.0
const OUTLINE_COLOR := Color(1.0, 1.0, 0.4)

## 간격별 크기와 세로 이동(표시만).
const DISTANCE_SCALE: Array[float] = [0.55, 0.85, 1.1]
const DISTANCE_SHIFT: Array[float] = [-40.0, 0.0, 30.0]
const DIVE_PULL_SCALE := 0.85
const DIVE_PULL_SHIFT := -25.0
## 치고 빠지기(결정 702): 물러나는 순간의 뜀(초, px)과 고리 밑 꺾쇠(폭, 두 줄 사이, 굵기, 고리 가장자리에서의 간격).
const HOP_TIME := 0.25
const HOP_HEIGHT := 28.0
const WITHDRAW_CHEVRON_WIDTH := 24.0
const WITHDRAW_CHEVRON_GAP := 7.0
const WITHDRAW_CHEVRON_THICK := 3.0
const WITHDRAW_CHEVRON_OFFSET := 8.0

## 줄어드는 고리: 일정한 속도(px/초)로 줄어 0이 되는 순간이 타격이다.
## 패리 창에 해당하는 고정 띠(반지름 = 속도 x 패리 창)를 예비 동작 시작부터 그려 둔다.
## 위치는 상대 기준 화면 좌표(간격에 따라 커지거나 움직이지 않는다).
const RING_SPEED := 240.0
const RING_POSITION: Array[Vector2] = [Vector2(-270, -150), Vector2(0, -140), Vector2(270, -150)]
## 패턴의 번호 고리: 같은 방향이 되풀이되면 아래로 비키는 폭, 고리의 반지름, 번호의 글자 크기(결정 374).
const MARK_REPEAT_SHIFT := 36.0
const MARK_RADIUS := 26.0
const MARK_FONT_SIZE := 24
## 번호 고리의 꼴(AttackData.mark_shape). 박자 고리는 앞 타격부터의 기다림을 막대 길이로 보인다(결정 630·632).
const MARK_SHAPES: Array[StringName] = [&"beat"]
## 막대의 길이 = 그 타격 앞의 기다림(초) x 이 값(px). 막대의 바탕 높이와 흰 막대의 안쪽 여백.
const BEAT_BAR_SPEED := 60.0
const BEAT_BAR_HEIGHT := 14.0
const BEAT_BAR_INSET := 3.0
## 높이를 가진 타격의 고리 줄(상대 기준 y, 상·중·하). 화면의 윗줄·가운뎃줄·아랫줄 안에 온다(결정 388).
const RING_ROW_Y: Array[float] = [-300.0, -150.0, 80.0]
## 예비 동작 동안 높이에 따라 어깨를 옮기는 폭(표시만).
const HEIGHT_SHOULDER_SHIFT: Array[float] = [-16.0, 0.0, 12.0]
## 휩쓸기의 따라가는 점은 두 점 사이 간격의 이만큼에서 다음 점에 먼저 가 기다린다(결정 389).
const SWEEP_DOT_ARRIVE := 0.6
## 상태 글자(공격 이름, 빈틈, 무너짐)의 화면 세로 위치. 자세 칸 바로 아래.
const STATE_LABEL_Y := 62.0
## 귀띔(StateHint)과 첫 줄의 글 끝 사이의 틈. 임시(계획 041b 결정 625).
const STATE_HINT_GAP := 24.0

const COLUMN_NAMES := ["왼쪽", "가운데", "오른쪽"]

## 교전 거리 기준 위치. 결투 씬이 화면 크기에 맞춰 정한다.
var anchor := Vector2.ZERO

var _sword_side: int = DT.Direction.LEFT
var _parry_window := 0.18
## 파츠 → 그 파츠 Art의 재질. 칼에는 재질을 두지 않는다(조준할 수 없고 상태 색을 받지 않는다, 결정 241).
var _materials := {}
var _feather_material: ShaderMaterial
var _target_part := -1
var _art: OpponentArt
var _head_art: PartArt
var _shoulder_base := Vector2(-65, -180)
## 화면의 포즈와, 지금 바뀜의 시작(결정 258). _pose는 늘 새것으로 바꾸고 제자리에서 고치지 않는다.
var _pose := PoseData.new()
var _blend_from := PoseData.new()
## (상태, 방심, 시작 시각). 바뀌면 그때 화면의 포즈에서 새로 섞는다.
var _phase_key := Vector3(-1, 0, 0)
var _phase_start := 0.0
## 따로 그린 팔(결정 266·268): key -> 묶음, 부위 -> 층의 재질들, 손의 윤곽선들(보통 손 + 주먹 층).
var _arm_groups := {}
var _part_extra := {}
var _outlines: Array[Line2D] = []
var _groups_for: OpponentArt
var _groups_built := false
var _art_key := OpponentArmArt.ARM
## 바뀜이 시작될 때 나온 국면의 팔 그림. 돌아감이 끝날 때까지 남는다(견본 mixPose).
var _leave_art := OpponentArmArt.ARM
var _last_state := -1
var _last_attack: AttackData
var _last_state_end := 0.0
var _warned_arts := {}
var _dodge_k := 0.0
var _dodge_time := 0.3
var _dodge_head_deg := -20.1
## 번쩍임용 시계(실제 시간). 결투가 끝나 코어 시계가 멈춰도 번쩍임은 사라진다.
var _clock := 0.0
var idle_motion: OpponentIdle
var _touched_part := -1
## 칼 든 팔이 둔해진 동안(팔 파츠에 잿빛 물이 든다).
var _arm_slowed := false
var _touched_until := -INF
## 섣부른 공격을 받아넘겼을 때("받아넘김")나 버티기가 됐을 때("밀어붙임") 상태 글자 자리에 잠깐 띄우는 글자.
var _deflect_text := ""
var _deflect_until := -INF
var _dodge_until := -INF
## 칼을 쳐낸 끝의 모습(계획 R04 결정 1458·1473): 깃발이 선 동안 update_view가 매 장 기본 팔 · 칼 숨김 · 빈 손 포즈를 지킨다(팔 그림 묶음이 칼을 그리므로 한 번 숨기면 다음 장에 돌아온다).
const DISARM_FLY_TIME := 0.5
const DISARM_FLY_OFFSET := Vector2(110.0, -190.0)
const DISARM_SPIN_TURNS := 1.5
const DISARM_EMPTY_HAND := 1.4
var _disarmed := false
var _disarm_t0 := 0.0
var _flying_sword: Sprite2D
var _fly_from := Vector2.ZERO
var _fly_rot0 := 0.0

var _ring_active := false
var _ring_remaining := 0.0
## 패턴의 번호 고리와 휩쓸기의 길(pattern_marks의 결과). 단발이면 비어 있다.
var _marks: Array[Dictionary] = []
var _ring_sweep := false
## 지금 타격이 헛손질인가(결정 670): 패리의 띠를 그리지 않고 줄어드는 고리가 점선이다.
var _ring_feint := false
## 지금 타격이 빠지는 길의 마지막인가(결정 702): 지금 고리의 띠 아래에 꺾쇠를 그린다.
var _ring_withdraw := false
var _hop_start := -INF
var _height_shift := 0.0
var _dive_start := -INF
var _dive_from_close := false
## 물러섬 금지 덧조건이 있는 판: 뛰어들기 귀띔이 금지된 답을 권하지 않는다(결정 5010).
var _no_retreat := false
## 움찔(계획 H02 결정 923): 보간하는 기준 자리와 따로 들고 더한다(보간에 섞이면 뭉개지고 돌아오지 않는다).
const FLINCH_TIME := 0.18
var _base_position := Vector2.ZERO
var _base_valid := false
var _flinch_vec := Vector2.ZERO
var _flinch_core_at := 0.0
var _flinch_clock_at := 0.0
var _flinch_now := Vector2.ZERO
## 맞은 포즈·쳐내진 포즈(계획 H03 결정 934·936): 더하는 포즈, 걸림의 시작(이벤트 뒤 첫 갱신에서 잡는다 — 결정 928), 거두는 시간, 뿌리 크기.
const FEEL_PATH := "res://data/hit_feel.tres"
const SWING_PATH := "res://data/swing_motion.tres"
const HOLD_TIME := 0.10
const APPROACH_SCALE := 0.05
const APPROACH_HOLD := 0.034
const APPROACH_RETURN := 0.12
var _feel: HitFeelData
var _art_name := ""
var _root: AttackData
var _hit_delta: PoseData
var _hit_armed := false
var _hit_core0 := 0.0
var _hit_clock0 := 0.0
var _hit_return := 0.32
var _hit_root_scale := 1.0
var _hit_w := 0.0
var _hit_moment: StringName = &""
var _hit_t := 0.0
## 상대 타격의 다가옴(결정 937): 지금 쫓는 타격의 시각과 휘두름 길이, 앞 타격의 시각(돌아가는 중).
var _appr_end := -INF
var _appr_swing := 0.1
var _appr_prev_end := -INF
var _base_scale := Vector2.ONE
## 타격 포즈 붙들기(결정 937): 붙들 공격과 끝나는 코어 시각.
var _hold_attack: AttackData
var _hold_end := -INF
var _torso_x0 := 0.0
var _shake_px := 0.0
var _legs_x0 := 0.0
## 다음 갱신에서 크기와 위치를 보간 없이 맞춘다(시작, 다시 하기).
var _snap := true

@onready var _torso: Node2D = $Torso
@onready var _head: Node2D = $Torso/Head
@onready var _hat: Node2D = $Torso/Head/Hat
@onready var _arm: Node2D = $Torso/Arm
@onready var _arm_sprite: Sprite2D = $Torso/Arm/Art
@onready var _hand: Node2D = $Torso/Arm/Hand
@onready var _hand_outline: Line2D = $Torso/Arm/Hand/Outline
@onready var _sword: Node2D = $Torso/Arm/Hand/Sword
@onready var _feather: Sprite2D = $Torso/Head/Hat/Feather
@onready var _state_label: Label = $StateLabel
var _ring: Node2D
var _state_hint: Label
var _trail: Node2D
## 휘두름의 값(계획 R02c). null이면 지금의 곡선으로 돈다. 궤적의 값도 여기서 읽는다.
var swing: SwingMotionData
var _last_swung := false
var _from_unwrap := false


func _ready() -> void:
	# 유니폼이 파츠마다 다르므로 재질을 따로 만든다.
	for part in PART_PATHS:
		var mat := _new_material()
		_art_of(part).material = mat
		_materials[part] = mat
	_feather_material = _new_material()
	_feather.material = _feather_material
	_ring = Node2D.new()
	_ring.name = "Ring"
	# 고리와 상태 글자는 내 칼보다 위에 그린다.
	_ring.z_index = 10
	add_child(_ring)
	_ring.draw.connect(_draw_ring)
	_state_label.z_index = 9
	# 칼이 지나간 자리: 상대의 몸 위, 고리·글자 아래.
	_trail = Node2D.new()
	_trail.name = "Trail"
	_trail.z_index = 5
	_trail.visible = false
	add_child(_trail)
	_trail.draw.connect(_draw_trail)
	_build_state_hint()
	swing = load(SWING_PATH) as SwingMotionData
	if swing == null:
		push_warning("OpponentView: data/swing_motion.tres를 읽지 못했다 — 지금의 곡선으로 그린다")
	_feel = load(FEEL_PATH) as HitFeelData
	if _feel == null:
		push_warning("OpponentView: data/hit_feel.tres를 읽지 못했다 — 맞은 포즈 없이 그린다")
		_feel = HitFeelData.new()
	_torso_x0 = _torso.position.x
	_legs_x0 = (get_node(^"Legs") as Node2D).position.x


## has_hat: 이 판의 상대가 모자를 쓰는가. 모자는 고정 부위가 아니라 의뢰가 씌운다.
## 쓰지 않으면 모자 파츠를 숨긴다(노드는 그대로 둔다. 자식인 깃털과 글자도 함께 숨는다).
func setup(opponent: OpponentData, weapon: WeaponData, has_hat := false) -> void:
	_sword_side = opponent.sword_side
	_parry_window = weapon.parry_window
	_dodge_time = opponent.dodge_time
	_dodge_head_deg = opponent.dodge_head_deg
	_touched_until = -INF
	_deflect_until = -INF
	_disarmed = false
	_clear_flying_sword()
	_sword.visible = true
	_clear_trails()
	_last_swung = false
	_from_unwrap = false
	_dodge_until = -INF
	_hop_start = -INF
	_flinch_vec = Vector2.ZERO
	_root = null
	_hit_delta = null
	_hit_armed = false
	_hit_w = 0.0
	_hit_moment = &""
	_hit_root_scale = 1.0
	_appr_end = -INF
	_appr_prev_end = -INF
	_hold_attack = null
	_hold_end = -INF
	_art_name = opponent.art.resource_path.get_file() if opponent.art != null else ""
	set_shake(0.0)
	_ring_active = false
	_snap = true
	_dodge_k = 0.0
	_hat.visible = has_hat
	_feather.visible = true
	_apply_art(opponent.art)
	if _sword_side != DT.Direction.LEFT:
		# 그림과 포즈는 칼 팔이 왼쪽인 상대만 있다(결정 263, BACKLOG 029-1). 어깨 x만 뒤집는다.
		push_warning("OpponentView: 칼 팔이 오른쪽인 상대의 그림·포즈는 아직 없다 (%s)" % opponent.display_name)
		_shoulder_base.x = -_shoulder_base.x
	_pose = _rest(opponent.idle_pose)
	_blend_from = _pose
	_phase_key = Vector3(-1, 0, 0)
	_phase_start = 0.0
	# 쉬는 상태의 그림은 그 포즈의 arm_art다. 앞 판의 그림을 남기지 않는다(결정 285).
	_art_key = OpponentArmArt.art_of(_pose)
	_leave_art = _art_key
	_last_state = -1
	_last_attack = null
	_apply_pose(_pose, 0.0)
	_show_arm_art(_art_key)
	if _ring != null:
		_ring.queue_redraw()


## 조준 중인 부위의 테두리를 강조한다. -1이면 강조 없음. 모자를 노리면 깃털도 켠다.
func set_target(part: int) -> void:
	if part == _target_part:
		return
	_target_part = part
	_refresh_target()


# setup이 묶음을 새로 만든 뒤에도 부른다(새 윤곽선이 지금의 조준을 따르게).
func _refresh_target() -> void:
	var part := _target_part
	for p in _materials:
		# 손은 칼 위의 바깥 윤곽선으로만 보인다(결정 269): 손 몫 재질의 안쪽 테두리는 늘 끈다.
		var on: bool = p == part and p != DT.Part.SWORD_HAND
		(_materials[p] as ShaderMaterial).set_shader_parameter(&"outline_on", on)
		for mat in _part_extra.get(p, []):
			(mat as ShaderMaterial).set_shader_parameter(&"outline_on", on)
	_feather_material.set_shader_parameter(&"outline_on", part == DT.Part.HAT)
	for line in _outlines:
		line.visible = part == DT.Part.SWORD_HAND


## 움찔은 씬이 건다(DuelScene._on_core_event). 코어 시각 at과 지금의 _clock을 기억해 둘 중 먼저 닿는 쪽으로 거둔다.
func start_flinch(vector: Vector2, at: float) -> void:
	_flinch_vec = vector
	_flinch_core_at = at
	_flinch_clock_at = _clock


## 판이 끝나 코어 시각이 서도 _clock이 거두고, 다 거두면 지운다.
func _flinch_offset(display_time: float) -> Vector2:
	if _flinch_vec == Vector2.ZERO:
		return Vector2.ZERO
	var k := maxf((display_time - _flinch_core_at) / FLINCH_TIME, (_clock - _flinch_clock_at) / FLINCH_TIME)
	if k >= 1.0:
		_flinch_vec = Vector2.ZERO
		return Vector2.ZERO
	return _flinch_vec * pow(1.0 - clampf(k, 0.0, 1.0), 2.0)


func on_event(ev: Dictionary) -> void:
	match ev.get("type", &""):
		DuelRecord.TELL_START, DuelRecord.PATTERN_STEP:
			_flinch_vec = Vector2.ZERO
			_hit_delta = null
			if ev.get("type", &"") == DuelRecord.TELL_START:
				_root = ev.get("attack") as AttackData
		DuelRecord.STRIKE:
			if ev.get("braced", false):
				# 들고만 있던 막기로 표시된 공격을 버텼다: 빈틈이 없다는 것을 상태 글자 자리에 잠깐 띄운다.
				_deflect_text = "밀어붙임"
				_deflect_until = _clock + DEFLECT_TEXT_TIME
			elif ev.get("bitten", false):
				# 헛손질에 속아 막고도 빈틈이 없다(결정 671).
				_deflect_text = "속았다"
				_deflect_until = _clock + DEFLECT_TEXT_TIME
			elif ev.get("closed", false):
				# 막았는데 빈틈을 주지 않았다(결정 404). 상한에 닿았으면 다음은 열린다고 알린다.
				_deflect_text = "틈을 안 준다" + (" — 다음은 열린다" if _limit_reached(ev) else "")
				_deflect_until = _clock + DEFLECT_TEXT_TIME
		DuelRecord.DISTANCE:
			if ev.get("by", "") == "withdraw":
				_hop_start = _clock
		DuelRecord.ATTACK:
			var result: int = ev.get("result", DT.AttackResult.WHIFF)
			if result == DT.AttackResult.GRAZE or result == DT.AttackResult.HIT:
				_touched_part = ev.get("part", DT.Part.TORSO)
				_touched_until = _clock + TOUCH_FLASH_TIME
			if result == DT.AttackResult.HIT and ev.get("part", DT.Part.TORSO) == DT.Part.HAT:
				_feather.visible = false
			if ev.get("dodged", false):
				# 얼굴을 지킨다: 고개를 젖혀 피한다.
				_dodge_until = _clock + _dodge_time
			if ev.get("spiked", false):
				_deflect_text = "송곳에 걸렸다"
				_deflect_until = _clock + DEFLECT_TEXT_TIME
			elif ev.get("meet", &"") == &"hit":
				_deflect_text = "맞받았다"
				_deflect_until = _clock + DEFLECT_TEXT_TIME
			elif result == DT.AttackResult.BLOCKED and ev.get("rash", false):
				_deflect_text = "받아넘김"
				if ev.get("posture_gain", 0) > 0:
					_deflect_text += " +%d" % ev.get("posture_gain", 0)
				_deflect_until = _clock + DEFLECT_TEXT_TIME
	_arm_hit(ev)


## 맞은 포즈·쳐내진 포즈를 건다(결정 934·936). 시작은 이 이벤트 뒤 첫 갱신이다(결정 928). 안 열린 막기·속음·버티기는 moment가 비어 걸리지 않는다.
func _arm_hit(ev: Dictionary) -> void:
	var moment := HitFeel.moment_of(ev, _root)
	var part := int(ev.get("part", DT.Part.TORSO))
	var direction := int(ev.get("direction", DT.Direction.CENTER))
	var art_scale := float(_feel.scale_by_art.get(_art_name, 1.0))
	match moment:
		HitFeel.GRAZE_DEALT, HitFeel.HIT_DEALT:
			var strength := _feel.strength_for(ev, _art_name)
			_hit_delta = _feel.pose_for(part, direction, _sword_side, strength)
			_hit_root_scale = _feel.root_scale(part, direction, strength)
			_hit_return = _feel.return_time
		HitFeel.PARRY_OPEN, HitFeel.SWEEP_OPEN, HitFeel.DIVE_OPEN:
			_hit_delta = _feel.parried_pose(_sword_side, (1.0 if moment == HitFeel.PARRY_OPEN else 0.6) * art_scale)
			_hit_root_scale = 1.0
			_hit_return = _feel.parried_return
		_:
			return
	_hit_moment = moment
	_hit_armed = true


## 맞은 포즈의 무게 w = (1 - k)^2, k는 코어 시각과 _clock 가운데 더 흐른 쪽의 흐름 / 거두는 시간(결정 934).
## 예비 동작 동안은 늘 0이고(결정 947-1), 판이 끝났으면 end_floor 아래로 내려가지 않는다.
func _hit_weight(core: DuelCore, display_time: float) -> float:
	if _hit_delta == null:
		return 0.0
	if core.brain.state == DT.OpponentState.TELL:
		_hit_delta = null
		_hit_armed = false
		return 0.0
	if _hit_armed:
		_hit_armed = false
		_hit_core0 = display_time
		_hit_clock0 = _clock
	_hit_t = maxf(display_time - _hit_core0, _clock - _hit_clock0)  # 열린 패리의 튕김 · 머묾(G06h 8481) — 칸이 비면 지금 식
	var parried := _hit_moment == HitFeel.PARRY_OPEN and _feel.parried_moves_for(_art)
	var k := _hit_t / maxf(_feel.parried_end() if parried else _hit_return, 0.001)
	var w := _feel.parried_weight(_hit_t) if parried else pow(1.0 - clampf(k, 0.0, 1.0), 2.0)
	if core.ended:
		return maxf(w, _feel.end_floor)
	if k >= 1.0:
		_hit_delta = null
	return w


## 상대 타격의 다가옴(결정 937): 마지막 휘두름 구간에 ×1.00 → ×1.05, 타격 뒤 2 tick 머문 뒤 0.12초에 돌아온다. 자리는 옮기지 않는다.
func _approach_scale(core: DuelCore, display_time: float) -> float:
	var brain := core.brain
	var atk := brain.current_attack
	var earned := 0.0
	if brain.state == DT.OpponentState.TELL and atk != null:
		if atk.feint or (brain.is_sweep() and brain.step_index > 0):
			earned = approach_after(display_time - _appr_end)
		else:
			if brain.state_end != _appr_end:
				_appr_prev_end = _appr_end if display_time >= _appr_end else -INF
				_appr_end = brain.state_end
				_appr_swing = maxf(OpponentMotion.swing_time(brain.tell_duration, _parry_window, core.opponent_data), 0.001)
			earned = OpponentMotion.ease_in(clampf((display_time - (_appr_end - _appr_swing)) / _appr_swing, 0.0, 1.0))
			earned = maxf(earned, approach_after(display_time - _appr_prev_end))
	elif _appr_end > -INF:
		if display_time < _appr_end:
			_appr_end = -INF
		else:
			earned = approach_after(display_time - _appr_end)
	return 1.0 + APPROACH_SCALE * earned


## 타격 t초 뒤의 다가옴(0~1): 머문 뒤 돌아간다. 타격 전(t < 0)은 0이다.
static func approach_after(t: float) -> float:
	if t < 0.0:
		return 0.0
	if t <= APPROACH_HOLD:
		return 1.0
	return 1.0 - OpponentMotion.ease_in_out(clampf((t - APPROACH_HOLD) / APPROACH_RETURN, 0.0, 1.0))


func _hold_pose(atk: AttackData) -> PoseData:
	return OpponentMotion.blend(_rest(atk.strike_pose), _rest(atk.strike_pose), 0.0)


## 멈칫 동안의 떨림(결정 935): Torso·Legs의 x만 민다(고리·글자·꼬리표는 뿌리의 다른 자식이라 안 떤다). 화면 px를 뿌리 크기로 나눠 넣는다.
func set_shake(x: float) -> void:
	_shake_px = x
	var local := x / maxf(scale.x, 0.01)
	_torso.position.x = _torso_x0 + local
	(get_node(^"Legs") as Node2D).position.x = _legs_x0 + local


## display_time은 표시용 시각(코어 시계 + 물리 보간). delta는 부드러운 이동과 번쩍임에만 쓴다.
func update_view(core: DuelCore, display_time: float, delta: float) -> void:
	var brain := core.brain
	_clock += delta
	var smooth := 1.0 - exp(-14.0 * delta) if delta > 0.0 else 0.0
	if _snap:
		smooth = 1.0
		_snap = false

	# --- 간격: 크기와 세로 위치 (표시만 보간)
	# 뛰어들기의 예비 동작은 들어서기만큼 물러서고 타격까지 둔다(결정 454). 들어선 순간의 간격은 글자를 위해 잡아 둔다.
	var dive_pull := 0.0
	if brain.state == DT.OpponentState.TELL and brain.current_attack != null and brain.current_attack.dive:
		if brain.state_start != _dive_start:
			_dive_start = brain.state_start
			_dive_from_close = core.distance == DT.Distance.CLOSE
		dive_pull = OpponentMotion.ease_out(clampf((display_time - brain.state_start) / maxf(brain.tell_duration * core.opponent_data.tell_in, 0.001), 0.0, 1.0))
	var target_scale := DISTANCE_SCALE[core.distance] * lerpf(1.0, DIVE_PULL_SCALE, dive_pull)
	var target_pos := anchor + Vector2(0, DISTANCE_SHIFT[core.distance] + DIVE_PULL_SHIFT * dive_pull)
	var hop_k := (_clock - _hop_start) / HOP_TIME
	if hop_k >= 0.0 and hop_k < 1.0:
		target_pos.y -= 4.0 * hop_k * (1.0 - hop_k) * HOP_HEIGHT
	_base_scale = _base_scale.lerp(Vector2.ONE * target_scale, smooth)
	_hit_w = _hit_weight(core, display_time)
	scale = _base_scale * _approach_scale(core, display_time) * lerpf(1.0, _hit_root_scale, _hit_w)
	set_shake(_shake_px)
	if not _base_valid:
		_base_position = position
		_base_valid = true
	_base_position = _base_position.lerp(target_pos, smooth)
	_flinch_now = _flinch_offset(display_time)
	position = _base_position + _flinch_now
	var inverse := 1.0 / maxf(scale.x, 0.01)

	# --- 상태별 색과 글자. 포즈는 _pose_for가 정한다(결정 258).
	var tint: Variant = null
	var text := ""
	var hint := ""
	_ring_active = false
	_marks = []
	_ring_sweep = false
	_ring_feint = false
	_ring_withdraw = false
	# 머리를 지키는 상대의 머리는 크게 열린 회수에서만 빈틈 색으로 물든다("파랗게 물든 부위가 열린 부위").
	var head_closed := false
	var head_art: PartArt = _art.head if _art != null else null

	# 방심했고 대기 중이면 칼끝을 내린다. 예비 동작·회수·무너짐 중에는 그 상태의 표시가 우선이다.
	var complacent := brain.state == DT.OpponentState.IDLE and core.has_lunge() and core.complacency() >= 1.0

	match brain.state:
		DT.OpponentState.TELL:
			var atk := brain.current_attack
			tint = atk.pose_color
			_marks = pattern_marks(brain, display_time)
			_ring_sweep = brain.is_sweep()
			_ring_feint = atk.feint
			_ring_withdraw = ring_withdraw_of(brain)
			var tell_parts := tell_texts(core, _dive_from_close, _no_retreat)
			text = tell_parts[0]
			hint = tell_parts[1]
			_ring_active = true
			_ring_remaining = maxf(brain.state_end - display_time, 0.0)
			_ring.position = _now_mark_position(atk, brain) * inverse
		DT.OpponentState.RECOVERY:
			tint = COLOR_RECOVERY
			text = "빈틈"
			hint = recovery_hint_of(core)
			if _art != null:
				head_art = _art.head_oops
			if core.opponent_data.guards_head:
				if core.head_open_at(core.time):
					text = "머리가 열렸다!" if core.opponent_data.part_effects != null else "크게 열림!"
				else:
					head_closed = true
		DT.OpponentState.STAGGER:
			tint = COLOR_STAGGER
			text = "무너짐!"
			hint = stagger_hint_of(core)
			if _art != null:
				head_art = _art.head_dizzy

	if _art != null:  # 맞은 머리(결정 7372) — 칸이 비면 그대로
		head_art = _art.head_for_hit(head_art, _hit_moment, _hit_w)
	# 피하기는 회수 중에 일어나지만 얼굴을 지켜 낸 것이라 미소 머리다(결정 260).
	if _clock < _dodge_until and _art != null:
		head_art = _art.head
	_pose = _pose_for(core, display_time, complacent)
	# 피하기의 고개는 지금처럼 부드럽게 젖혔다 돌아온다(포즈의 고개 위에 얹는다).
	_dodge_k = lerpf(_dodge_k, 1.0 if _clock < _dodge_until else 0.0, smooth)
	var shift_height := brain.current_height() if brain.state == DT.OpponentState.TELL else -1
	_height_shift = lerpf(_height_shift, HEIGHT_SHOULDER_SHIFT[shift_height] if shift_height >= 0 else 0.0, smooth)
	var shown_pose: PoseData = OpponentMotion.add(_pose, _hit_delta, _hit_w) if _hit_delta != null and _hit_w > 0.0 else _pose
	if _hit_moment == HitFeel.PARRY_OPEN and _hit_delta != null and _feel.parried_moves_for(_art):
		shown_pose = OpponentMotion.add(shown_pose, _feel.parried_extra(_hit_t, _sword_side, float(_feel.scale_by_art.get(_art_name, 1.0))), 1.0)
	if _disarmed:
		_art_key = OpponentArmArt.ARM
		shown_pose = OpponentMotion.add(_pose, _feel.parried_pose(_sword_side, DISARM_EMPTY_HAND * float(_feel.scale_by_art.get(_art_name, 1.0))), 1.0)
	_apply_pose(shown_pose, _dodge_k)
	_show_arm_art(_art.arm_key_for_hit(_art_key, _hit_moment, _hit_w, _disarmed) if _art != null else _art_key)
	if _disarmed:
		_sword.visible = false
		_tick_flying_sword()
	if _art != null:
		_set_head(head_art)

	# --- 색: 상태 색, 닿은 부위의 흰 번쩍임. 타격 순간에도 몸의 칠·테두리는 상태대로다(칼이 지나간 자리가 대신 알린다. 결정 901).
	_arm_slowed = brain.slow_tells_left > 0 or brain.pattern_slowed
	var mask := core.counter_parts() if brain.state in [DT.OpponentState.RECOVERY, DT.OpponentState.STAGGER] else 0
	if mask and (core.distance == DT.Distance.FAR or core.ended):
		tint = null
	_apply_colors(tint, head_closed, mask)
	_update_trail(core, display_time)

	# 받아넘김 글자는 상태 글자가 비어 있을 때만 보인다(예비 동작에 들어가면 공격 이름이 우선).
	if text == "" and _clock < _deflect_until:
		text = _deflect_text
	# 방심: 대기 중이고 다른 글자가 없을 때만 보인다. 빈틈의 색은 쓰지 않는다(파란색은 "보통 공격이 닿는다"는 뜻이다).
	if text == "" and complacent:
		text = COMPLACENT_TEXT

	_place_labels(text, hint, inverse)


## 조건이 무너짐 동안 띄우길 원하는 귀띔(비어 있지 않은 첫 것). 의뢰·조건이 없는 판은 빈 글이다(계획 043 결정 660).
static func stagger_hint_of(core: DuelCore) -> String:
	for condition in core.conditions:
		if condition != null:
			var hint_text := condition.stagger_hint(core.record)
			if hint_text != "":
				return hint_text
	return ""


func set_retreat_forbidden(on: bool) -> void:
	_no_retreat = on


## 조건이 낸 글을 받아넘김 자리에 잠깐 띄운다(계획 R04 결정 1461). "속았다" · "맞받았다"와 같은 자리 · 같은 꼴이다.
func show_note(text: String) -> void:
	if text == "":
		return
	_deflect_text = text
	_deflect_until = _clock + DEFLECT_TEXT_TIME


## 칼을 쳐낸 끝의 모습을 시작한다(계획 R04 결정 1458). 칼 노드의 지금 자리에서 같은 그림이 날아간다. 깃발은 setup()이 지운다.
func start_disarm() -> void:
	_clear_flying_sword()
	_disarmed = true
	_disarm_t0 = _clock
	var art := _sword.get_node(^"Art") as Sprite2D
	if art == null or art.texture == null:
		return
	var fly := Sprite2D.new()
	fly.name = "FlyingSword"
	fly.texture = art.texture
	fly.centered = art.centered
	fly.offset = art.offset
	fly.z_index = 6
	add_child(fly)
	fly.global_transform = art.global_transform
	_fly_from = fly.position
	_fly_rot0 = fly.rotation
	_flying_sword = fly


func is_disarmed() -> bool:
	return _disarmed


func flying_sword() -> Sprite2D:
	return _flying_sword


func _clear_flying_sword() -> void:
	if _flying_sword != null and is_instance_valid(_flying_sword):
		remove_child(_flying_sword)
		_flying_sword.free()
	_flying_sword = null


## 뷰의 시계(_clock)로 칼 쪽 위로 날며 돌고 옅어진 뒤 지운다. 판이 끝나 코어 시각이 서도 흐른다.
func _tick_flying_sword() -> void:
	if _flying_sword == null:
		return
	var k := (_clock - _disarm_t0) / DISARM_FLY_TIME
	if k >= 1.0:
		_clear_flying_sword()
		return
	var side := -1.0 if _sword_side == DT.Direction.LEFT else 1.0
	var eased := 1.0 - pow(1.0 - clampf(k, 0.0, 1.0), 2.0)
	_flying_sword.position = _fly_from + Vector2(DISARM_FLY_OFFSET.x * side, DISARM_FLY_OFFSET.y) * eased
	_flying_sword.rotation = _fly_rot0 + side * TAU * DISARM_SPIN_TURNS * eased
	_flying_sword.modulate.a = 1.0 if k < 0.5 else 1.0 - (k - 0.5) / 0.5


## 예비 동작의 글을 [첫 줄, 귀띔]으로 가른다. 상태 글자는 늘 한 줄이고 귀띔은 StateHint가 맡는다(결정 624·625).
## 귀띔이 둘 이상이면 " · "로 한 줄로 잇는다.
static func tell_texts(core: DuelCore, dive_from_close: bool, no_retreat := false) -> PackedStringArray:
	var brain := core.brain
	var atk := brain.current_attack
	var text := atk.attack_name + ("!!" if atk.is_big else "")
	if brain.pattern_count() > 1:
		# 패턴은 뿌리의 이름과 몇째 타격인지를 보인다(결정 374).
		var root := brain.pattern_root
		text = "%s (%d/%d)%s" % [root.attack_name, brain.step_index + 1, brain.pattern_count(), "!!" if root.is_big else ""]
	# 높이를 가진 타격은 막을 칸의 이름을 붙인다(결정 388).
	var tell_height := brain.current_height()
	if tell_height >= 0:
		text += " · %s %s" % [DT.GUARD_NAMES[atk.direction], DT.HEIGHT_NAMES[tell_height]]
	# 헛손질은 칸 이름 대신 알린다(결정 670).
	if atk.feint:
		text = text.get_slice(" · ", 0) + " · 헛손질"
	if brain.pattern_slowed:
		text += " (둔함)"
	var hints := PackedStringArray()
	# 맞받음의 귀띔(결정 1016): 이른 찌름의 예비·회수 동안은 "이르다"가 앞선다. 칸이 없으면 둘 다 서지 않는다.
	var attack_state := core.player_state
	if core.attack_meet == DuelCore.MEET_EARLY and (attack_state == DT.PlayerState.WINDUP or attack_state == DT.PlayerState.RECOVER):
		hints.append("이르다")
	elif core.meet_window() == DuelCore.MEET_LIVE:
		hints.append("찔러 맞받아라")
	# 데이터의 세는 말은 귀띔의 맨 앞이고 패턴 내내 같은 글이다(결정 633).
	if brain.pattern_root != null and brain.pattern_root.tell_hint != "":
		hints.append(brain.pattern_root.tell_hint)
	if brain.is_sweep():
		hints.append("쥐고 끌어라")
	if atk.dive:
		hints.append("막아라" if dive_from_close or no_retreat else "멀리 물러서거나 막아라")
	# 표시된 공격은 예비 동작 내내, 지금의 막기가 버티기만 되는지 받아내는지 알려 준다.
	if brain.step_index == 0 and atk.needs_raised_guard and core.player_state == DT.PlayerState.GUARD:
		hints.append("막기를 뗐다 다시 올려라" if core.would_brace_now() else "받아낼 준비")
	return PackedStringArray([text, " · ".join(hints)])


## 귀띔의 왼쪽 끝(화면 x): 가운데 정렬된 첫 줄의 글 끝 + 틈.
static func hint_left(line_width: float, center_x: float) -> float:
	return center_x + line_width * 0.5 + STATE_HINT_GAP


# 상태 글자와 고리는 간격에 따라 커지거나 움직이지 않게 한다.
func _place_labels(text: String, hint: String, inverse: float) -> void:
	_state_label.text = text
	_state_label.scale = Vector2.ONE * inverse
	_state_label.position = (Vector2(anchor.x - _state_label.size.x * 0.5, STATE_LABEL_Y) - position) * inverse
	# 글이 바뀐 그 호출에서 새 폭을 얻으려고 reset_size를 부른다(귀띔의 자리가 첫 줄의 글 폭을 따른다).
	if _state_hint.text != hint:
		_state_hint.text = hint
		_state_hint.reset_size()
	_state_hint.visible = hint != ""
	_state_hint.scale = Vector2.ONE * inverse
	_state_hint.position = (Vector2(hint_left(_state_label.get_minimum_size().x, anchor.x), STATE_LABEL_Y) - position) * inverse
	_ring.scale = Vector2.ONE * inverse
	_ring.queue_redraw()


# 꼴은 상태 글자의 값을 읽어 온다(새 색·크기를 쓰지 않는다. 결정 625).
func _build_state_hint() -> void:
	_state_hint = Label.new()
	_state_hint.name = "StateHint"
	_state_hint.visible = false
	_state_hint.z_index = 9
	_state_hint.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_state_hint.add_theme_font_override(&"font", _state_label.get_theme_font(&"font"))
	_state_hint.add_theme_font_size_override(&"font_size", _state_label.get_theme_font_size(&"font_size"))
	_state_hint.add_theme_color_override(&"font_color", _state_label.get_theme_color(&"font_color"))
	_state_hint.add_theme_color_override(&"font_outline_color", _state_label.get_theme_color(&"font_outline_color"))
	_state_hint.add_theme_constant_override(&"outline_size", _state_label.get_theme_constant(&"outline_size"))
	add_child(_state_hint)


## 부위의 화면 상자. 그림이 있으면 그 그림의 상자, 팔·손(따로 그린 그림으로 바뀐다)과 그림 없는 부위는 관절 둘레의 작은 상자다.
func _part_screen_rect(part: int) -> Rect2:
	var node := get_node(PART_PATHS[part]) as Node2D
	var sprite := _art_of(part)
	if sprite.texture != null and part != DT.Part.SWORD_ARM and part != DT.Part.SWORD_HAND:
		return sprite.get_global_transform() * sprite.get_rect()
	var joint := node.global_position
	return Rect2(joint - Vector2(30.0, 30.0) * scale.x, Vector2(60.0, 60.0) * scale.x)


## 내 칼끝이 닿는 자리(화면 좌표): 그 장에 그려진 부위를 가리킨다(계획 H03 결정 930). 칼 든 팔은 어깨와 손목의 가운데, 손은 손목.
func contact_point(part: int) -> Vector2:
	if part == DT.Part.SWORD_ARM:
		return (_arm.global_position + _hand.global_position) * 0.5
	if part == DT.Part.SWORD_HAND:
		return _hand.global_position
	return _part_screen_rect(part).get_center()


## 접촉점이 속한 부위의 화면 상자. 닿지 않는 공격의 칼끝이 이 밖에 서게 하려고 넘긴다.
func contact_rect(part: int) -> Rect2:
	if part == DT.Part.SWORD_ARM:
		return Rect2(_arm.global_position, Vector2.ZERO).expand(_hand.global_position).grow(30.0 * scale.x)
	return _part_screen_rect(part)


## 이 공격에 걸 휘두름의 값. 고른 곡선(hold_curve 거짓)이나 값 파일이 없으면 null이다(지금의 곡선).
func style_of(atk: AttackData, opp: OpponentData) -> SwingStyle:
	if swing == null or not opp.hold_curve:
		return null
	return swing.style_for(SwingMotion.kind_of(atk), _art_name)


## 지금 화면에 둘 포즈. 바뀜의 시작 시각은 알아챈 프레임이 아니라 데이터에서 센다(결정 258, 계획 029 T1).
func _pose_for(core: DuelCore, display_time: float, complacent: bool) -> PoseData:
	var brain := core.brain
	var opp := core.opponent_data
	var start := brain.state_start
	if brain.state == DT.OpponentState.IDLE:
		# 방심은 상태가 아니라 시각의 함수다: 들 때는 게이지가 1에 닿은 시각, 풀릴 때는 경계를 다시 세운 시각.
		if complacent:
			start = maxf(brain.state_start, brain.alert_since + opp.complacent_time)
		else:
			start = maxf(brain.state_start, brain.alert_since)
	var key := Vector3(brain.state, 1.0 if complacent else 0.0, start)
	var was_swung := _last_swung
	_last_swung = false
	if key != _phase_key:
		_leave_art = OpponentArmArt.leaving(_last_state, _last_attack, _last_state_end, start, _art_key)
		_phase_key = key
		_phase_start = start
		_blend_from = _pose
		_from_unwrap = was_swung
		# 새 휘두름이 끝까지 간 공격 뒤의 출발은 타격 포즈다(결정 994b). 그렇지 않은 잡힌 포즈는 목표 쪽으로 편다.
		if was_swung and _last_state == DT.OpponentState.TELL and _last_attack != null and start >= _last_state_end - 0.0001:
			_blend_from = _hold_pose(_last_attack)
			_from_unwrap = false
		if _last_state != DT.OpponentState.IDLE or brain.state != DT.OpponentState.IDLE:
			_hold_attack = null
		# 타격 뒤 곧장 대기로 간 것(막힘·패리·안 열림): 타격 포즈를 0.10초 붙든다(결정 937).
		if _last_state == DT.OpponentState.TELL and brain.state == DT.OpponentState.IDLE and _last_attack != null \
				and not _last_attack.feint and start >= _last_state_end - 0.0001:
			_hold_attack = _last_attack
			_hold_end = _last_state_end + HOLD_TIME
			_blend_from = _hold_pose(_last_attack)
	_last_state = brain.state
	_last_attack = brain.current_attack
	_last_state_end = brain.state_end
	var atk := brain.current_attack
	if brain.state == DT.OpponentState.TELL and atk != null:
		var p := (display_time - start) / maxf(brain.tell_duration, 0.001)
		if brain.is_sweep() and brain.step_index > 0:
			# 휩쓸기의 걸음은 멈칫 없이 앞 점에서 이 점으로 곧게 간다(결정 374).
			var root := brain.pattern_root
			var prev: AttackData = root if brain.step_index == 1 else (root.chain[brain.step_index - 2] as AttackData)
			_art_key = OpponentArmArt.art_of(atk.strike_pose)
			return OpponentMotion.sweep_pose(prev, atk, p)
		_art_key = OpponentArmArt.art_of(atk.tell_pose)
		var style := style_of(atk, opp)
		if style != null:
			_art_key = SwingMotion.art_at(atk, style, p, OpponentMotion.hold_end(brain.tell_duration, _parry_window, opp))
			_last_swung = true
		if _from_unwrap:
			_blend_from = OpponentMotion.unwrap_toward(_blend_from, _rest(atk.tell_pose))
			_from_unwrap = false
		var pose := OpponentMotion.tell_pose(atk, _blend_from, p, brain.tell_duration, _parry_window, opp, style)
		# 첫 예고를 읽는 동안만 보정하고 휘두르기 전 원래 궤적으로 돌아간다.
		var height := brain.current_height()
		if brain.step_index == 0 and height >= 0 and brain.pose_openings():
			var hold := OpponentMotion.hold_end(brain.tell_duration, _parry_window, opp)
			var weight := smoothstep(0.0, 0.16, p) * (1.0 - smoothstep(hold * 0.8, hold, p))
			var lift: float = [1.0, -1.0, -1.5][height]
			# 상단은 기존 어깨 이동도 있으므로 몸 쪽으로 붙여 팔이 떨어지지 않게 한다.
			if height == DT.Height.HIGH:
				pose.shoulder.x += (9.0 if _sword_side == DT.Direction.LEFT else -9.0) * weight
			else:
				pose.shoulder.y -= 13.0 * lift * weight
			pose.arm_deg += 6.0 * signf(pose.arm_deg) * lift * weight
			if height != DT.Height.HIGH:
				pose.lean_deg += (5.0 if atk.direction == DT.Direction.RIGHT else -5.0) * weight
		return pose
	if brain.state == DT.OpponentState.RECOVERY and atk != null:
		_art_key = OpponentArmArt.art_of(atk.strike_pose)
		var q := (display_time - start) / maxf(brain.state_end - start, 0.001)
		return OpponentMotion.recover_pose(atk, q)
	var target := _rest(opp.idle_pose)
	if brain.state == DT.OpponentState.STAGGER:
		target = _rest(opp.stagger_pose)
	elif complacent:
		target = _rest(opp.complacent_pose)
	if _from_unwrap:
		_blend_from = OpponentMotion.unwrap_toward(_blend_from, target)
		_from_unwrap = false
	var shift := 0.0
	if _hold_attack != null and brain.state == DT.OpponentState.IDLE:
		if display_time < _hold_end:
			_art_key = OpponentArmArt.art_of(_hold_attack.strike_pose)
			return _hold_pose(_hold_attack)
		shift = maxf(_hold_end - start, 0.0)
	# 숨은 대기 · 방심의 목표에만(G09 7428) — 예비 동작이 _blend_from으로 받아 tell_in 안에 거둔다.
	if idle_motion != null and brain.state == DT.OpponentState.IDLE and AmbientMotion.on():
		target = OpponentMotion.add(target, OpponentIdle.delta(idle_motion, _clock), 1.0)
	# 돌아감은 빠르게(결정 236): 그때 화면의 포즈에서 return_time초.
	var k := clampf((display_time - start - shift) / maxf(opp.return_time, 0.001), 0.0, 1.0)
	# 섞는 동안은 나온 국면의 그림(결정 268), 끝나면 그 상태 포즈의 그림(결정 285). 거짓이면 섞는 동안도 그 상태의 그림(판 F의 갈래).
	_art_key = _leave_art if k < 1.0 and opp.strike_art_on_return else OpponentArmArt.art_of(target)
	return OpponentMotion.blend(_blend_from, target, OpponentMotion.ease_in_out(k))


## 따로 그린 팔이 보이는 동안 Arm의 그림과 Hand(칼·윤곽선까지)를 감춘다(결정 237).
func _show_arm_art(key: StringName) -> void:
	if key != OpponentArmArt.ARM and not _arm_groups.has(key):
		if not _warned_arts.has(key):
			_warned_arts[key] = true
			push_warning("OpponentView: 그림에 없는 팔 그림 '%s' — 보통 팔로 그린다" % key)
		key = OpponentArmArt.ARM
	var plain := key == OpponentArmArt.ARM
	_arm_sprite.visible = plain
	_hand.visible = plain
	for k in _arm_groups:
		(_arm_groups[k] as Node2D).visible = k == key


func _apply_pose(pose: PoseData, dodge_k: float) -> void:
	_torso.rotation_degrees = pose.lean_deg
	_arm.position = _shoulder_base + pose.shoulder + Vector2(0, _height_shift)
	_arm.rotation_degrees = pose.arm_deg
	# 칼은 Arm > Hand의 자식이라 지역 각 = 화면 각 - 팔 각 - 몸 기울기(견본 026 rotParams).
	_sword.rotation_degrees = pose.sword_deg - pose.arm_deg - pose.lean_deg
	_head.rotation_degrees = lerpf(pose.head_deg, _dodge_head_deg, dodge_k)


func _rest(pose: PoseData) -> PoseData:
	return pose if pose != null else PoseData.new()


func _apply_colors(tint: Variant, head_closed: bool, mask := 0) -> void:
	for part in _materials:
		var color := Color.WHITE
		var amount := 0.0
		if part == _touched_part and _clock < _touched_until:
			# 흰 번쩍임도 칠에만: 선이 남아 무엇이 닿았는지 읽힌다(결정 259).
			color = COLOR_TOUCHED
			amount = 1.0
		elif mask != 0 and tint != null and (mask & (1 << part)):
			color = tint as Color
			amount = TINT_AMOUNT
		elif part == DT.Part.SWORD_ARM and _arm_slowed:
			color = COLOR_ARM_SLOW
			amount = TINT_AMOUNT
		elif part == DT.Part.HEAD and head_closed:
			amount = 0.0
		elif mask == 0 and tint != null and TINTED.has(part):
			color = tint as Color
			amount = TINT_AMOUNT
		_set_tint(_materials[part], color, amount)
		for mat in _part_extra.get(part, []):
			_set_tint(mat, color, amount)
		if part == DT.Part.HAT:
			_set_tint(_feather_material, color, amount)


func _set_tint(mat: ShaderMaterial, color: Color, amount: float) -> void:
	mat.set_shader_parameter(&"tint_color", Vector3(color.r, color.g, color.b))
	mat.set_shader_parameter(&"tint_amount", amount)


## 그림을 파츠에 걸고 관절 자리를 노드 위치로 준다. 그림이 없으면 텍스처 없이(관절은 기본값) 돈다(결정 256).
func _apply_art(art: OpponentArt) -> void:
	_art = art
	var joints: OpponentArt = art if art != null else OpponentArt.new()
	_head.position = joints.neck
	_hat.position = joints.hat_at
	_hand.position = joints.hand_at
	_sword.position = joints.sword_at
	_shoulder_base = joints.shoulder
	_set_art(_art_of(DT.Part.LEGS), joints.legs, _materials[DT.Part.LEGS])
	_set_art(_art_of(DT.Part.TORSO), joints.torso, _materials[DT.Part.TORSO])
	_set_art(_art_of(DT.Part.HAT), joints.hat, _materials[DT.Part.HAT])
	_set_art(_art_of(DT.Part.SWORD_ARM), joints.arm, _materials[DT.Part.SWORD_ARM])
	_set_art(_art_of(DT.Part.SWORD_HAND), joints.hand, _materials[DT.Part.SWORD_HAND])
	_set_art(_sword.get_node(^"Art") as Sprite2D, joints.sword, null)
	_set_art(_feather, joints.feather, _feather_material)
	_head_art = joints.head
	_set_art(_art_of(DT.Part.HEAD), joints.head, _materials[DT.Part.HEAD])
	_hand_outline.width = OUTLINE_UNITS
	_hand_outline.default_color = OUTLINE_COLOR
	_hand_outline.points = OpponentArmArt.outline_points(joints.hand, OUTLINE_UNITS)
	_build_arm_groups(art)
	_refresh_target()


## 같은 그림이면 다시 만들지 않는다(찍기 씬이 장마다 setup을 부른다). 다른 그림이면 옛 묶음을 떼어 지운다.
func _build_arm_groups(art: OpponentArt) -> void:
	if _groups_built and art == _groups_for:
		return
	_groups_built = true
	for old: Node2D in _arm_groups.values():
		_arm.remove_child(old)
		old.queue_free()
	_arm_groups.clear()
	_part_extra.clear()
	_outlines.assign([_hand_outline])
	_groups_for = art
	if art == null:
		return
	var at := _arm_sprite.get_index() + 1
	for arm_art in art.all_arm_arts():
		var group := OpponentArmArt.build_group(arm_art, _new_material, OUTLINE_UNITS, OUTLINE_COLOR,
				_part_extra, _outlines)
		_arm.add_child(group)
		_arm.move_child(group, at)
		at += 1
		_arm_groups[arm_art.key] = group


## 머리 셋은 관절이 반 화소씩 달라 텍스처와 함께 offset도 바꾼다(결정 260, MANIFEST 7~9행).
func _set_head(pa: PartArt) -> void:
	if pa == _head_art:
		return
	_head_art = pa
	_set_art(_art_of(DT.Part.HEAD), pa, _materials[DT.Part.HEAD])


func _set_art(sprite: Sprite2D, pa: PartArt, mat: ShaderMaterial) -> void:
	sprite.texture = pa.texture if pa != null else null
	if pa == null:
		return
	sprite.offset = -pa.joint
	sprite.scale = pa.units_per_px
	if mat != null:
		mat.set_shader_parameter(&"outline_texels", Vector2(OUTLINE_UNITS / pa.units_per_px.x, OUTLINE_UNITS / pa.units_per_px.y))


func _art_of(part: int) -> Sprite2D:
	return get_node(PART_PATHS[part]).get_node(^"Art") as Sprite2D


func _new_material() -> ShaderMaterial:
	var mat := ShaderMaterial.new()
	mat.shader = PART_SHADER
	mat.set_shader_parameter(&"outline_color", OUTLINE_COLOR)
	return mat


## 지금 타격이 빠지는 길의 마지막 타격인가(결정 702). 단발이면 그 타격이다.
static func ring_withdraw_of(brain: OpponentBrain) -> bool:
	if brain.state != DT.OpponentState.TELL or brain.current_attack == null:
		return false
	var root := brain.pattern_root if brain.pattern_root != null else brain.current_attack
	return root.withdraw and brain.step_index == brain.pattern_count() - 1


## 물러난 판정에서 시작된 멀리의 빈틈이면 따라붙는 길의 귀띔, 아니면 빈 글(결정 702).
static func recovery_hint_of(core: DuelCore) -> String:
	var brain := core.brain
	if brain.state == DT.OpponentState.RECOVERY and core.distance == DT.Distance.FAR and core.withdrew_at == brain.state_start:
		return "막기 떼고 %s" % Controls.help_name(&"step_forward")
	if core.spike_live():
		var open: Array[String] = []
		for column in 3:
			if not core.covered_dirs.has(column):
				open.append(COLUMN_NAMES[column])
		# 가운데 상단은 머리라 머리가 닫힌 빈틈에서는 막기만으로 닿지 않는다.
		var tail := "(머리 말고)" if open.size() == 1 and core.covered_dirs.has(0) and core.covered_dirs.has(2) \
				and not core.head_open_at(core.time) else ""
		return "송곳 — 빈 줄: %s%s" % [" · ".join(open), tail]
	# 조건의 귀띔(계획 R04 결정 1457). 의뢰 없는 판 · 다른 조건은 빈 글이라 지금과 같다.
	var hand_windup := -1.0
	for condition in core.conditions:
		if condition != null:
			if hand_windup < 0.0:
				hand_windup = core.attack_windup(core.opponent_data.sword_side, DT.Height.HIGH)
			var note: String = condition.opening_hint(core.record, hand_windup)
			if note != "":
				return note
	return ""


## 패턴의 표시 목록(결정 374). 타격마다 {"role": &"now"·&"next"·&"later", "number", "pos", "time"}이고,
## 휩쓸기면 끝에 {"role": &"path", "points", "dot"}가 붙는다. 자리는 RING_POSITION의 좌표다(같은 방향이 되풀이되면 아래로 비킨다).
## 지난 타격은 넣지 않는다. 패턴이 아니거나 예비 동작 중이 아니면 빈 배열이다.
static func pattern_marks(brain: OpponentBrain, display_time: float) -> Array[Dictionary]:
	var marks: Array[Dictionary] = []
	if brain.state != DT.OpponentState.TELL or brain.pattern_root == null or brain.pattern_count() < 2:
		return marks
	var root := brain.pattern_root
	var times := brain.pattern_strike_times()
	var seen := {}
	var points := PackedVector2Array()
	for i in times.size():
		var atk: AttackData = root if i == 0 else (root.chain[i - 1] as AttackData)
		var height := brain.strike_heights[i] if i < brain.strike_heights.size() else -1
		# 같은 칸(방향과 높이)이 되풀이될 때만 아래로 비킨다. 높이가 없으면 방향으로 센다.
		var cell := Vector2i(atk.direction, height)
		var repeats := int(seen.get(cell, 0))
		seen[cell] = repeats + 1
		var pos: Vector2 = ring_position(atk.direction, height) + Vector2(0, MARK_REPEAT_SHIFT * repeats)
		points.append(pos)
		if i < brain.step_index:
			continue
		var role := &"now" if i == brain.step_index else (&"next" if i == brain.step_index + 1 else &"later")
		var mark := {"role": role, "number": i + 1, "pos": pos, "time": times[i]}
		if atk.feint:
			mark["feint"] = true
		if root.withdraw and i == times.size() - 1:
			mark["withdraw"] = true
		if root.mark_shape != &"":
			# 막대는 칼 든 팔의 반대쪽으로 뻗는다(예비 동작을 보이는 팔과 칼을 가리지 않게. 결정 632).
			mark["shape"] = root.mark_shape
			mark["wait"] = times[i] - times[i - 1] if i > 0 else 0.0
			mark["side"] = 1 if brain.data.sword_side == DT.Direction.LEFT else -1
		marks.append(mark)
	if brain.is_sweep():
		# 따라가는 점: 첫 점의 시각까지 첫 자리에서 기다리고, 그 뒤 닿는 시각마다 그 점에 오도록 고르게 간다.
		var dot := points[0]
		for i in range(1, times.size()):
			if display_time >= times[i - 1]:
				var k := clampf((display_time - times[i - 1]) / maxf((times[i] - times[i - 1]) * SWEEP_DOT_ARRIVE, 0.001), 0.0, 1.0)
				dot = points[i - 1].lerp(points[i], k)
		marks.append({"role": &"path", "points": points, "dot": dot})
	return marks


## 박자 고리의 기다림 막대(바탕) 상자. mark["pos"]와 같은 좌표(상대 기준)이고, 고리의 가장자리에서 side 쪽으로 wait x BEAT_BAR_SPEED px 뻗는다.
static func beat_bar_rect(mark: Dictionary) -> Rect2:
	var pos: Vector2 = mark["pos"]
	var length: float = float(mark["wait"]) * BEAT_BAR_SPEED
	var side: int = mark["side"]
	var left := pos.x + MARK_RADIUS if side > 0 else pos.x - MARK_RADIUS - length
	return Rect2(left, pos.y - BEAT_BAR_HEIGHT * 0.5, length, BEAT_BAR_HEIGHT)


## 지금 타격의 고리 자리. 패턴이면 번호 고리의 자리(되풀이 방향의 비킴 포함)다.
func _now_mark_position(atk: AttackData, brain: OpponentBrain) -> Vector2:
	for mark in _marks:
		if mark["role"] == &"now":
			return mark["pos"]
	return ring_position(atk.direction, brain.current_height())


## 칼이 지나간 자리(계획 R02c 결정 997·998). 칼끝이 실제로 지나간 길을 휘두름과 함께 긋는다.
## 길은 (공격, 진행)의 순수 함수로 다시 셈한다. 수명은 이벤트가 아니라 상태에서 읽는다. 그리는 좌표는 뿌리 지역 좌표다.
const TRAIL_EPS := 0.0001
const TRAIL_DASH_FILL := 0.55
const TRAIL_DASH_SUB := 4
const TRAIL_KEEP := 2

var _tr_on := false
var _tr_atk: AttackData
var _tr_prev: AttackData
var _tr_opp: OpponentData
var _tr_style: SwingStyle
var _tr_start := 0.0
var _tr_end := 0.0
var _tr_dur := 0.1
var _tr_swing := 0.0
var _tr_cell := Vector2.ZERO
var _tr_done_start := NAN
var _tr_live := {}
var _tr_frozen: Array[Dictionary] = []
var _tr_defaults: SwingMotionData


func _clear_trails() -> void:
	_tr_on = false
	_tr_done_start = NAN
	_tr_live = {}
	_tr_frozen.clear()
	if _trail != null:
		_trail.visible = false
		_trail.queue_redraw()


func _trail_values() -> SwingMotionData:
	if swing != null:
		return swing
	if _tr_defaults == null:
		_tr_defaults = SwingMotionData.new()
	return _tr_defaults


## 지금 장의 칼끝(화면 좌표). 따로 그린 팔이 보이면 그 날 층, 아니면 칼 그림이다(결정 996).
func sword_tip_global() -> Vector2:
	var group := SwingMotion.arm_art_of(_art, _art_key)
	if group != null and _arm_groups.has(_art_key):
		var node := _arm_groups[_art_key] as Node2D
		var layer := SwingMotion.tip_layer(group)
		if layer == null:
			return node.global_position
		return node.to_global((layer.tip - layer.joint) * layer.units_per_px)
	if SwingMotion.head_tipped(_art):
		var head_off: Vector2 = (_art.head.tip - _art.head.joint) * _art.head.units_per_px
		head_off.x *= SwingMotion.tip_side(_tr_atk)
		return _head.to_global(head_off)
	var sword: PartArt = _art.sword if _art != null else null
	var off := Vector2.ZERO
	if sword != null and sword.tip.x >= 0.0:
		off = (sword.tip - sword.joint) * sword.units_per_px
	return _sword.to_global(off)


func trail_live() -> Dictionary:
	return _tr_live


func trail_frozen() -> Array[Dictionary]:
	return _tr_frozen


func _tr_tip_at(t: float) -> Vector2:
	var p := (t - _tr_start) / maxf(_tr_dur, 0.001)
	var pose: PoseData
	var key: StringName
	if _tr_prev != null:
		pose = OpponentMotion.sweep_pose(_tr_prev, _tr_atk, p)
		key = OpponentArmArt.art_of(_tr_atk.strike_pose)
	else:
		pose = OpponentMotion.tell_pose(_tr_atk, _rest(_tr_atk.tell_pose), p, _tr_dur, _parry_window, _tr_opp, _tr_style)
		key = OpponentArmArt.art_of(_tr_atk.tell_pose)
		if _tr_style != null:
			key = SwingMotion.art_at(_tr_atk, _tr_style, p, OpponentMotion.hold_end(_tr_dur, _parry_window, _tr_opp))
	return SwingMotion.tip_local(_art, pose, key, _shoulder_base, _height_shift, _torso.position, SwingMotion.tip_side(_tr_atk))


func _tr_grip_at(t: float) -> Vector2:
	var p := (t - _tr_start) / maxf(_tr_dur, 0.001)
	var pose := OpponentMotion.tell_pose(_tr_atk, _rest(_tr_atk.tell_pose), p, _tr_dur, _parry_window, _tr_opp, _tr_style)
	var key := SwingMotion.art_at(_tr_atk, _tr_style, p, OpponentMotion.hold_end(_tr_dur, _parry_window, _tr_opp))
	return SwingMotion.grip_local(_art, pose, key, _shoulder_base, _height_shift, _torso.position, SwingMotion.tip_side(_tr_atk))


func _update_trail(core: DuelCore, display_time: float) -> void:
	var brain := core.brain
	if _tr_on:
		var same := brain.state == DT.OpponentState.TELL and brain.current_attack == _tr_atk and brain.state_start == _tr_start
		if not same:
			# 다음 국면이 타격 뒤에 시작했을 때만 얼린다. 그보다 앞의 바뀜(끊김·다시 put)은 곧바로 지운다.
			if brain.state_start >= _tr_end - TRAIL_EPS:
				_freeze_trail()
			_tr_on = false
			_tr_live = {}
		elif display_time > _tr_end:
			_freeze_trail()
			_tr_on = false
			_tr_live = {}
	if not _tr_on and brain.state == DT.OpponentState.TELL and brain.current_attack != null \
			and brain.state_start != _tr_done_start:
		_begin_trail(core, display_time)
	if _tr_on:
		var d := _trail_values()
		var head := minf(display_time, _tr_end)
		if head >= _tr_swing:
			_tr_live = _make_trail(maxf(_tr_swing, head - d.trail_span), head, d)
		else:
			_tr_live = {}
	var d2 := _trail_values()
	for i in range(_tr_frozen.size() - 1, -1, -1):
		if _clock - float(_tr_frozen[i]["born"]) >= d2.trail_fade:
			_tr_frozen.remove_at(i)
	var shown := not _tr_live.is_empty() or not _tr_frozen.is_empty()
	if not shown and not _trail.visible:
		return
	_trail.visible = shown
	_trail.queue_redraw()


func _begin_trail(core: DuelCore, display_time: float) -> void:
	var brain := core.brain
	var atk := brain.current_attack
	var opp := core.opponent_data
	var sweep_step := brain.is_sweep() and brain.step_index > 0
	_tr_atk = atk
	_tr_prev = null
	if sweep_step:
		var root := brain.pattern_root
		_tr_prev = root if brain.step_index == 1 else (root.chain[brain.step_index - 2] as AttackData)
	_tr_opp = opp
	_tr_style = style_of(atk, opp)
	_tr_start = brain.state_start
	_tr_end = brain.state_end
	_tr_dur = brain.tell_duration
	_tr_swing = _tr_start if sweep_step else _tr_start + OpponentMotion.hold_end(_tr_dur, _parry_window, opp) * _tr_dur
	if display_time > _tr_end:
		return
	_tr_cell = _now_mark_position(atk, brain)
	_tr_on = true


func _freeze_trail() -> void:
	var d := _trail_values()
	var rec := _make_trail(maxf(_tr_swing, _tr_end - d.trail_span), _tr_end, d, true)
	if rec.is_empty():
		_tr_done_start = _tr_start
		return
	rec["born"] = _clock
	_tr_frozen.append(rec)
	while _tr_frozen.size() > TRAIL_KEEP:
		_tr_frozen.remove_at(0)
	_tr_done_start = _tr_start


## [t0, t1]의 칼끝 길을 그릴 토막으로 만든다. 헛손질은 흰 점선·엷게, 진짜는 빨강이다. 끌어당김은 언 궤적에만 건다(도는 머리는 칼끝에 붙는다).
func _make_trail(t0: float, t1: float, d: SwingMotionData, frozen := false) -> Dictionary:
	var line := _tr_style != null and _tr_style.trail_line and _tr_prev == null
	var pts: PackedVector2Array
	if line:
		var tip0 := _tr_tip_at(_tr_swing)
		var to := _tr_cell / maxf(scale.x, 0.01)
		var axis := tip0 - _tr_grip_at(_tr_swing)
		if axis.length() < 0.001:
			axis = to - tip0
		if axis.length() < 0.001:
			return {}
		var sx := maxf(scale.x, 0.01)
		var from := to - axis.normalized() * maxf(tip0.distance_to(to) * sx, d.trail_line_min) / sx
		var f := clampf((t1 - _tr_swing) / maxf(_tr_end - _tr_swing, 0.001), 0.0, 1.0)
		var head := from.lerp(to, f * f)
		for i in d.trail_steps + 1:
			pts.append(from.lerp(head, float(i) / d.trail_steps))
	else:
		pts = SwingMotion.tip_path(t0, t1, d.trail_steps, _tr_tip_at)
	var pull := clampf(d.trail_cell_pull if _tr_style == null or _tr_style.trail_cell_pull < 0.0 else _tr_style.trail_cell_pull, 0.0, 1.0)
	if frozen and not line and pull > 0.0 and pts.size() > 1:
		var cell := _tr_cell / maxf(scale.x, 0.01)
		var shift := cell - _tr_tip_at(_tr_end)
		for i in pts.size():
			pts[i] += shift * pull * (float(i) / (pts.size() - 1))
	var feint := _tr_atk.feint
	var rec := {"pts": pts, "feint": feint, "big": _tr_atk.is_big, "born": _clock,
			"color": Color.WHITE if feint else COLOR_STRIKE,
			"head_alpha": d.trail_feint_alpha if feint else d.trail_head_alpha,
			"head_width": d.trail_width_big if _tr_atk.is_big else d.trail_width}
	var a := PackedVector2Array()
	var b := PackedVector2Array()
	var k := PackedFloat32Array()
	var runs := 0
	var n := pts.size() - 1
	if feint and d.trail_dashes > 0:
		var cum := PackedFloat32Array([0.0])
		for i in n:
			cum.append(cum[i] + pts[i].distance_to(pts[i + 1]))
		var total := cum[n]
		if total > 0.0:
			for j in d.trail_dashes:
				var l0 := total * j / d.trail_dashes
				var l1 := l0 + total * TRAIL_DASH_FILL / d.trail_dashes
				runs += 1
				for s in TRAIL_DASH_SUB:
					var la := lerpf(l0, l1, float(s) / TRAIL_DASH_SUB)
					var lb := lerpf(l0, l1, float(s + 1) / TRAIL_DASH_SUB)
					a.append(_point_along(pts, cum, la))
					b.append(_point_along(pts, cum, lb))
					k.append(lb / total)
	else:
		for i in n:
			a.append(pts[i])
			b.append(pts[i + 1])
			k.append(float(i + 1) / n)
		runs = 1 if n > 0 else 0
	rec["a"] = a
	rec["b"] = b
	rec["k"] = k
	rec["runs"] = runs
	return rec


static func _point_along(pts: PackedVector2Array, cum: PackedFloat32Array, l: float) -> Vector2:
	for i in range(1, pts.size()):
		if l <= cum[i] or i == pts.size() - 1:
			var span := maxf(cum[i] - cum[i - 1], 0.000001)
			return pts[i - 1].lerp(pts[i], clampf((l - cum[i - 1]) / span, 0.0, 1.0))
	return pts[0]


func _draw_trail() -> void:
	var d := _trail_values()
	var px := 1.0 / maxf(scale.x, 0.01)
	for rec in _tr_frozen:
		_draw_trail_record(rec, 1.0 - (_clock - float(rec["born"])) / maxf(d.trail_fade, 0.001), d, px)
	if not _tr_live.is_empty():
		_draw_trail_record(_tr_live, 1.0, d, px)


func _draw_trail_record(rec: Dictionary, fade: float, d: SwingMotionData, px: float) -> void:
	if fade <= 0.0:
		return
	var a: PackedVector2Array = rec["a"]
	var b: PackedVector2Array = rec["b"]
	var k: PackedFloat32Array = rec["k"]
	var color: Color = rec["color"]
	for i in a.size():
		var c := Color(color, float(rec["head_alpha"]) * k[i] * fade)
		_trail.draw_line(a[i], b[i], c, lerpf(d.trail_tail_width, float(rec["head_width"]), k[i]) * px, true)


## 고리의 자리(상대 기준). 높이가 없으면(-1) 지금의 세 자리, 있으면 그 줄이다(결정 388).
static func ring_position(direction: int, height: int) -> Vector2:
	if height < 0 or height >= RING_ROW_Y.size():
		return RING_POSITION[direction]
	return Vector2(RING_POSITION[direction].x, RING_ROW_Y[height])


## 번호 고리와 휩쓸기의 길. 고리 노드의 원점이 지금 타격의 자리라 그 차로 그린다.
func _draw_marks() -> void:
	var origin := Vector2.ZERO
	for mark in _marks:
		if mark["role"] == &"now":
			origin = mark["pos"]
	var font := ThemeDB.fallback_font
	for mark in _marks:
		if mark["role"] == &"path":
			var line := PackedVector2Array()
			for point: Vector2 in mark["points"]:
				line.append(point - origin)
			_ring.draw_polyline(line, Color(1.0, 1.0, 1.0, 0.55), 10.0, true)
			var dot: Vector2 = mark["dot"]
			_ring.draw_circle(dot - origin, 13.0, Color(0.3, 1.0, 0.5, 0.95))
			_ring.draw_arc(dot - origin, 13.0, 0.0, TAU, 32, Color(1.0, 1.0, 1.0, 0.95), 3.0)
			continue
		var at: Vector2 = mark["pos"] - origin
		var alpha := 0.95 if mark["role"] == &"now" else (0.8 if mark["role"] == &"next" else 0.4)
		if mark["role"] != &"now":
			if mark.get("feint", false):
				# 헛손질은 빈 고리: 어두운 바탕 없이 점선 테두리(결정 670).
				_draw_dashed_circle(at, MARK_RADIUS, Color(1.0, 1.0, 1.0, alpha), 3.0)
			else:
				_ring.draw_circle(at, MARK_RADIUS, Color(0.12, 0.1, 0.08, 0.55 * alpha))
				_ring.draw_arc(at, MARK_RADIUS, 0.0, TAU, 40, Color(1.0, 1.0, 1.0, alpha), 3.0)
			if mark.has("shape") and MARK_SHAPES.has(mark["shape"]) and float(mark["wait"]) > 0.0:
				var bar := beat_bar_rect(mark)
				bar.position -= origin
				_ring.draw_rect(bar, Color(0.12, 0.1, 0.08, 0.55 * alpha))
				_ring.draw_rect(bar.grow(-BEAT_BAR_INSET), Color(1.0, 1.0, 1.0, alpha))
			if mark.get("withdraw", false):
				_draw_chevrons(at + Vector2(0, MARK_RADIUS + WITHDRAW_CHEVRON_OFFSET), alpha)
		var label := str(mark["number"])
		var width := font.get_string_size(label, HORIZONTAL_ALIGNMENT_LEFT, -1, MARK_FONT_SIZE).x
		var base := at + Vector2(-width * 0.5, -MARK_RADIUS - 8.0)
		# 번호가 내 칼이나 상대의 몸에 묻히지 않게 어두운 바탕을 깐다(결정 389).
		_ring.draw_circle(at + Vector2(0, -MARK_RADIUS - 16.0), 15.0, Color(0.12, 0.1, 0.08, 0.75 * alpha))
		_ring.draw_string_outline(font, base, label, HORIZONTAL_ALIGNMENT_LEFT, -1, MARK_FONT_SIZE, 6, Color(0, 0, 0, alpha))
		_ring.draw_string(font, base, label, HORIZONTAL_ALIGNMENT_LEFT, -1, MARK_FONT_SIZE, Color(1, 1, 1, alpha))


## 위로 향한 겹 꺾쇠(︽): 치고 빠지는 길의 표지(결정 702). top은 윗꺾쇠의 가운데 위 끝이다.
func _draw_chevrons(top: Vector2, alpha: float) -> void:
	var half := WITHDRAW_CHEVRON_WIDTH * 0.5
	for k in 2:
		var tip := top + Vector2(0, WITHDRAW_CHEVRON_GAP * k)
		var line := PackedVector2Array([tip + Vector2(-half, half * 0.5), tip, tip + Vector2(half, half * 0.5)])
		_ring.draw_polyline(line, Color(0.12, 0.1, 0.08, alpha), WITHDRAW_CHEVRON_THICK + 3.0, true)
		_ring.draw_polyline(line, Color(1.0, 1.0, 1.0, alpha), WITHDRAW_CHEVRON_THICK, true)


## 점선 원: 짧은 호 열둘(결정 670).
func _draw_dashed_circle(center: Vector2, radius: float, color: Color, width: float) -> void:
	var step := TAU / 12.0
	for k in 12:
		_ring.draw_arc(center, radius, step * k, step * k + step * 0.5, 8, color, width)


func _draw_ring() -> void:
	if not _ring_active:
		return
	_draw_marks()
	var band := RING_SPEED * _parry_window
	# 고정 띠(목표 고리): 줄어드는 고리가 이 안에 들어와 있을 때 새로 누르면 패리다. 휩쓸기에는 패리가 없어 그리지 않는다.
	# 헛손질에도 그리지 않는다: 받아낼 것이 없다(결정 670).
	if not _ring_sweep and not _ring_feint:
		_ring.draw_circle(Vector2.ZERO, band, Color(0.3, 1.0, 0.5, 0.22))
		_ring.draw_arc(Vector2.ZERO, band, 0.0, TAU, 48, Color(0.3, 1.0, 0.5, 0.95), 3.0)
	if _ring_withdraw:
		_draw_chevrons(Vector2(0, maxf(band, MARK_RADIUS) + WITHDRAW_CHEVRON_OFFSET), 0.95)
	# 줄어드는 고리: 0이 되는 순간이 타격.
	var radius := _ring_remaining * RING_SPEED
	if radius > 1.0:
		if _ring_feint:
			_draw_dashed_circle(Vector2.ZERO, radius, Color(1.0, 1.0, 1.0, 0.95), 5.0)
		else:
			_ring.draw_arc(Vector2.ZERO, radius, 0.0, TAU, 64, Color(1.0, 1.0, 1.0, 0.95), 5.0)
	_ring.draw_circle(Vector2.ZERO, 4.0, Color(1.0, 1.0, 1.0, 0.9))


## 안 열린 타격으로 연속 상한에 닿았는가(다음 막기는 반드시 열린다. 결정 401).
static func _limit_reached(ev: Dictionary) -> bool:
	return int(ev.get("miss_limit", 0)) > 0 and int(ev.get("closed_streak", 0)) >= int(ev.get("miss_limit", 0))
