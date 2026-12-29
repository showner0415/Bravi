class_name HitFeelData
extends Resource
## 맞은 포즈·쳐내진 포즈의 값(계획 H03 결정 929·934·936). 포즈는 맞기 전의 포즈에 더하는 값이다. 값은 전부 임시다.
## 베기 값은 왼쪽 베기(s = +1)와 칼 든 팔이 왼쪽인 그림을 기준으로 적고, 부호는 pose_for가 뒤집는다.

const DT := preload("res://scripts/duel/duel_types.gd")

@export var torso: PoseData
@export var head: PoseData
@export var sword_arm: PoseData
@export var sword_hand: PoseData
@export var legs: PoseData
@export var hat: PoseData
## 찌르기에서 베기와 다른 부위의 값(팔·손은 베기의 것을 쓴다).
@export var torso_thrust: PoseData
@export var head_thrust: PoseData
@export var legs_thrust: PoseData
@export var hat_thrust: PoseData
@export var parried: PoseData
## 찌르기에 몸통을 맞으면 뿌리의 크기가 이만큼으로 줄어든다(뒤로 밀림).
@export var torso_thrust_scale := 0.96
@export var cells2_scale := 1.4
@export var hit_scale := 1.8
@export var return_time := 0.32
@export var parried_return := 0.45
## 열린 패리의 튕김 · 머묾 · 흔들림(계획 G06h 결정 8481~8482). 칸이 비면(null · 0) 지금 동작 그대로다.
@export var parried_kick: PoseData
@export var parried_kick_time := 0.0
@export var parried_hold := 0.0
@export var parried_sway: PoseData
@export var parried_sway_hz := 0.0
## 눈 판정에 걸려 움직임을 걸지 않는 상대의 그림 파일 이름(8494).
@export var parried_skip_arts: Array[String] = []
## 판이 끝난 뒤에도 맞은 포즈가 이 아래로 거둬지지 않는다.
@export var end_floor := 0.6
## 상대 그림 데이터의 파일 이름(예: "bartolo_art.tres") -> 배율. 없으면 1.0.
@export var scale_by_art := {}


## 맞은 부위·방향에 더할 포즈. direction은 내 공격의 방향이고 가운데면 찌르기다.
func pose_for(part: int, direction: int, sword_side: int, strength: float) -> PoseData:
	var thrust := direction == DT.Direction.CENTER
	var s := 1.0 if direction == DT.Direction.LEFT else -1.0
	var src := _slash_of(part)
	if thrust:
		var own := _thrust_of(part)
		src = own if own != null else src
		s = 1.0 if own != null else 0.0
	var out := 1.0 if sword_side == DT.Direction.LEFT else -1.0
	var r := PoseData.new()
	if src == null:
		return r
	r.arm_deg = src.arm_deg * out * strength
	r.sword_deg = src.sword_deg * out * strength
	r.lean_deg = src.lean_deg * s * strength
	r.head_deg = src.head_deg * s * strength
	r.shoulder = src.shoulder * strength
	return r


func parried_pose(sword_side: int, strength: float) -> PoseData:
	var out := 1.0 if sword_side == DT.Direction.LEFT else -1.0
	var r := PoseData.new()
	if parried == null:
		return r
	r.arm_deg = parried.arm_deg * out * strength
	r.sword_deg = parried.sword_deg * out * strength
	r.lean_deg = parried.lean_deg * out * strength
	r.head_deg = parried.head_deg * out * strength
	r.shoulder = parried.shoulder * strength
	return r


## 쳐내진 포즈가 가라앉아 사라지는 끝 시각 T = kt + h + r(8481).
func parried_end() -> float:
	return parried_kick_time + parried_hold + parried_return


## 쳐내진 포즈의 무게: kt = h = 0이면 지금 식과 비트까지 같다(T876 가).
func parried_weight(t: float) -> float:
	return pow(1.0 - clampf((t - parried_kick_time - parried_hold) / maxf(parried_return, 0.001), 0.0, 1.0), 2.0)


func _kick_stands() -> bool:
	return parried_kick != null and parried_kick_time > 0.0 and parried_hold > 0.0


func _sway_stands() -> bool:
	return parried_sway != null and parried_sway_hz > 0.0


## 서지 않는 쪽은 비운 것으로 센다(값이 반만 찬 데이터가 튀지 않게).
func parried_moves() -> bool:
	return _kick_stands() or _sway_stands()


## 움직임은 쳐내진 팔 그림이 있는 상대에만, 그 그림과 같은 순간에 건다(8490).
func parried_moves_for(art: OpponentArt) -> bool:
	if art == null or art.arm_knocked == null:
		return false
	if parried_skip_arts.has(art.resource_path.get_file()):
		return false
	return parried_moves()


## 쳐내진 팔 그림이 보이는 끝: 움직임이 서면 knocked_art_end, 아니면 칸을 비운 지금 식의 끝(8490).
func knocked_art_end_for(art: OpponentArt, min_w: float) -> float:
	if parried_moves_for(art):
		return knocked_art_end(min_w)
	return parried_return * (1.0 - sqrt(min_w))


## 쳐내진 포즈에 더하는 튕김 + 흔들림(8481). 칼 쪽 부호와 세기는 parried_pose와 같다.
func parried_extra(t: float, sword_side: int, strength: float) -> PoseData:
	var out := 1.0 if sword_side == DT.Direction.LEFT else -1.0
	var r := PoseData.new()
	if _kick_stands():
		var b := 0.0
		if t < parried_kick_time:
			b = OpponentMotion.ease_out(t / parried_kick_time)
		elif t < parried_kick_time + parried_hold:
			b = 1.0 - OpponentMotion.ease_in_out((t - parried_kick_time) / parried_hold)
		_add_scaled(r, parried_kick, b, out, strength)
	if _sway_stands():
		var s := sin(TAU * parried_sway_hz * t) * (1.0 - clampf(t / maxf(parried_end(), 0.001), 0.0, 1.0))
		_add_scaled(r, parried_sway, s, out, strength)
	return r


func _add_scaled(r: PoseData, src: PoseData, k: float, out: float, strength: float) -> void:
	r.arm_deg += src.arm_deg * k * out * strength
	r.sword_deg += src.sword_deg * k * out * strength
	r.lean_deg += src.lean_deg * k * out * strength
	r.head_deg += src.head_deg * k * out * strength
	r.shoulder += src.shoulder * k * strength


## 쳐내진 팔 그림이 보이는 마지막 시각: 무게가 min_w 아래로 내려가는 때(8482).
func knocked_art_end(min_w: float) -> float:
	return parried_kick_time + parried_hold + parried_return * (1.0 - sqrt(min_w))


## 뿌리의 크기 배율(1.0이면 그대로). 찌르기에 몸통을 맞았을 때만 줄어든다.
func root_scale(part: int, direction: int, strength: float) -> float:
	if direction == DT.Direction.CENTER and part == DT.Part.TORSO:
		return lerpf(1.0, torso_thrust_scale, strength)
	return 1.0


## 세기: 1칸 1.0, 2칸 cells2_scale, 유효타 hit_scale, 그 위에 그림별 배율.
func strength_for(ev: Dictionary, art_name: String) -> float:
	var base := 1.0
	if int(ev.get("result", DT.AttackResult.GRAZE)) == DT.AttackResult.HIT:
		base = hit_scale
	elif int(ev.get("cells", 1)) >= 2:
		base = cells2_scale
	return base * float(scale_by_art.get(art_name, 1.0))


func _slash_of(part: int) -> PoseData:
	match part:
		DT.Part.TORSO:
			return torso
		DT.Part.HEAD:
			return head
		DT.Part.SWORD_ARM:
			return sword_arm
		DT.Part.SWORD_HAND:
			return sword_hand
		DT.Part.LEGS:
			return legs
		DT.Part.HAT:
			return hat
	return null


func _thrust_of(part: int) -> PoseData:
	match part:
		DT.Part.TORSO:
			return torso_thrust
		DT.Part.HEAD:
			return head_thrust
		DT.Part.LEGS:
			return legs_thrust
		DT.Part.HAT:
			return hat_thrust
	return null
