class_name SwingMotion
extends RefCounted
## 휘두름의 순수 함수(계획 R02c 결정 992~996): 값(SwingStyle)과 (공격, 진행)만으로 포즈·팔 그림·칼끝을 셈한다.
## 받은 자원을 고치지 않는다. 판정에 쓰지 않는다.

const THRUST := &"thrust"
const CUT := &"cut"
const BIG := &"big"
const ARM_UP := &"armUp"


## 판정 데이터에 칸을 더하지 않으려고 이미 있는 값(팔 그림·방향)으로 가른다.
static func kind_of(atk: AttackData) -> StringName:
	if OpponentArmArt.art_of(atk.tell_pose) == ARM_UP:
		return BIG
	if atk.direction == DuelTypes.Direction.CENTER:
		return THRUST
	return CUT


## 몸 기울기·어깨 x에 곱하는 부호(H03 결정 934의 s와 같은 셈).
static func sign_of(atk: AttackData) -> float:
	return -1.0 if atk.direction == DuelTypes.Direction.RIGHT else 1.0


## u'(시간을 휘어 낸 뒤)에서의 (팔의 진행, 손목의 진행). 열쇠 사이는 ease_in_out이다.
static func progress_at(style: SwingStyle, u: float) -> Vector2:
	var x := pow(clampf(u, 0.0, 1.0), style.ease_power)
	var prev := Vector3.ZERO
	for key in style.keys:
		if key.x <= 0.0 or key.x >= 1.0:
			continue
		if x <= key.x:
			return _segment(prev, key, x)
		prev = key
	return _segment(prev, Vector3.ONE, x)


static func _segment(a: Vector3, b: Vector3, x: float) -> Vector2:
	var e := OpponentMotion.ease_in_out(clampf((x - a.x) / maxf(b.x - a.x, 0.000001), 0.0, 1.0))
	return Vector2(lerpf(a.y, b.y, e), lerpf(a.z, b.z, e))


## 휘두름의 진행 u(0~1)에서의 포즈. u 0은 멈칫의 끝(hold), u 1은 strike_pose다(칼 각은 360° 법으로 hold와 같다, 결정 994b).
static func swing_pose(atk: AttackData, style: SwingStyle, u: float, sign: float) -> PoseData:
	var uu := clampf(u, 0.0, 1.0)
	var hold := OpponentMotion.hold_of(atk)
	var strike := OpponentMotion._or_rest(atk.strike_pose)
	var pr := progress_at(style, uu)
	var a := pr.x
	var bump := sin(PI * uu)
	var r := PoseData.new()
	r.arm_deg = lerpf(hold.arm_deg, strike.arm_deg, a)
	r.head_deg = lerpf(hold.head_deg, strike.head_deg, a)
	r.lean_deg = lerpf(hold.lean_deg, strike.lean_deg, a) + style.lean_add * sign * bump
	r.shoulder = hold.shoulder.lerp(strike.shoulder, a) + Vector2(style.shoulder_add.x * sign, style.shoulder_add.y) * bump
	var wrist_hold := hold.sword_deg - hold.arm_deg - hold.lean_deg
	var wrist_strike := strike.sword_deg - strike.arm_deg - strike.lean_deg
	var delta := wrist_strike - wrist_hold
	if style.wrist_short:
		delta = wrapf(delta, -180.0, 180.0)
	r.sword_deg = r.arm_deg + r.lean_deg + (wrist_strike - delta * (1.0 - pr.y))
	r.arm_art = hold.arm_art
	return r


## 진행 p(예비 동작 전체의 0~1)에서 그릴 팔 그림. 읽는 구간(hold_end 앞)은 늘 tell_pose의 그림이다.
static func art_at(atk: AttackData, style: SwingStyle, p: float, hold_end: float) -> StringName:
	var tell_art := OpponentArmArt.art_of(atk.tell_pose)
	if style == null or style.art_switch_at >= 1.0 or hold_end >= 1.0 or p < hold_end:
		return tell_art
	var u := (p - hold_end) / (1.0 - hold_end)
	return OpponentArmArt.art_of(atk.strike_pose) if u >= style.art_switch_at else tell_art


## art_key의 따로 그린 팔. 보통 팔이거나 그림에 없으면 null.
static func arm_art_of(art: OpponentArt, art_key: StringName) -> ArmArt:
	if art == null or art_key == OpponentArmArt.ARM:
		return null
	for arm_art in art.arm_arts:
		if arm_art.key == art_key:
			return arm_art
	return null


## 묶음에서 칼끝이 있는 층(칼·날 층 가운데 마지막). 없으면 null.
static func tip_layer(group: ArmArt) -> ArmLayer:
	for i in range(group.layers.size() - 1, -1, -1):
		var layer := group.layers[i]
		if layer.part < 0 and layer.tip.x >= 0.0:
			return layer
	return null


## 결정 1039: 칼 파츠가 없고 머리 파츠에 tip이 있는 그림은 칼끝이 머리(엄니 끝)를 따른다.
static func head_tipped(art: OpponentArt) -> bool:
	return art != null and art.sword == null and art.head != null and art.head.tip.x >= 0.0


## 왼쪽 +1, 가운데 0, 오른쪽 -1. 공격이 없으면 0.
static func tip_side(atk: AttackData) -> float:
	if atk == null:
		return 0.0
	match atk.direction:
		DuelTypes.Direction.LEFT:
			return 1.0
		DuelTypes.Direction.RIGHT:
			return -1.0
	return 0.0


## 머리 파츠의 tip(보는 쪽 왼 엄니)을 쪽에 따라 뒤집은 점. 뿌리 지역 좌표.
static func head_tip_local(art: OpponentArt, pose: PoseData, torso_pos: Vector2, side: float) -> Vector2:
	var off: Vector2 = (art.head.tip - art.head.joint) * art.head.units_per_px
	off.x *= side
	return torso_pos + (art.neck + off.rotated(deg_to_rad(pose.head_deg))).rotated(deg_to_rad(pose.lean_deg))


## 포즈와 팔 그림에서 쥔 점(손)의 자리. 칼끝과 같은 좌표다.
static func grip_local(art: OpponentArt, pose: PoseData, art_key: StringName, shoulder_base: Vector2,
		height_shift: float, torso_pos := Vector2.ZERO, side := 0.0) -> Vector2:
	if head_tipped(art) and arm_art_of(art, art_key) == null:
		return head_tip_local(art, pose, torso_pos, side)
	var joints: OpponentArt = art if art != null else OpponentArt.new()
	var arm_at := shoulder_base + pose.shoulder + Vector2(0, height_shift)
	var in_arm := Vector2.ZERO if arm_art_of(art, art_key) != null else joints.hand_at + joints.sword_at
	return torso_pos + (arm_at + in_arm.rotated(deg_to_rad(pose.arm_deg))).rotated(deg_to_rad(pose.lean_deg))


## 포즈와 팔 그림에서 칼끝의 자리(뿌리 지역 좌표). torso_pos는 Torso 노드의 위치다.
static func tip_local(art: OpponentArt, pose: PoseData, art_key: StringName, shoulder_base: Vector2,
		height_shift: float, torso_pos := Vector2.ZERO, side := 0.0) -> Vector2:
	if head_tipped(art) and arm_art_of(art, art_key) == null:
		return head_tip_local(art, pose, torso_pos, side)
	var joints: OpponentArt = art if art != null else OpponentArt.new()
	var arm_at := shoulder_base + pose.shoulder + Vector2(0, height_shift)
	var group := arm_art_of(art, art_key)
	var in_arm := Vector2.ZERO
	var extra := Vector2.ZERO
	if group != null:
		var layer := tip_layer(group)
		if layer != null:
			in_arm = ((layer.tip - layer.joint) * layer.units_per_px).rotated(deg_to_rad(group.rotation_deg))
	else:
		var sword := joints.sword
		var off := Vector2.ZERO
		if sword != null and sword.tip.x >= 0.0:
			off = (sword.tip - sword.joint) * sword.units_per_px
		in_arm = joints.hand_at + joints.sword_at
		# 칼 노드의 전역 각이 곧 sword_deg라 몸 기울기를 다시 걸지 않는다.
		extra = off.rotated(deg_to_rad(pose.sword_deg))
	var at := arm_at + in_arm.rotated(deg_to_rad(pose.arm_deg))
	return torso_pos + at.rotated(deg_to_rad(pose.lean_deg)) + extra


## [t0, t1]를 steps 토막으로 나눠 sample(t) -> Vector2로 칼끝을 셈한다. 프레임 표본이 아니라 다시 셈한다(결정 997).
static func tip_path(t0: float, t1: float, steps: int, sample: Callable) -> PackedVector2Array:
	var pts := PackedVector2Array()
	var n := maxi(steps, 1)
	for i in n + 1:
		pts.append(sample.call(lerpf(t0, t1, float(i) / n)))
	return pts
