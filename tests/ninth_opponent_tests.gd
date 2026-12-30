extends RefCounted
## T181~T183: 아홉째 상대 멧돼지(계획 058b, 결정 1016~1022). 데이터의 틀·돌진의 길 표·단·가방·그림 데이터, 돌진의 판, 표시와 연습 화면.
## 값(길의 칸·간격·단·가방·읽을 양)은 결정 1019·1020의 표를 손으로 적은 기대다. 로드한 자원은 고치지 않는다(사본만).
## States.put으로 놓은 코어에는 advance · tick을 부르지 않는다. 판은 처음부터 tick(씬은 advance)으로 몰고, 표시의 정적 함수는 tick 없이 부른다.

const Fourth := preload("res://tests/fourth_opponent_tests.gd")
const Meet := preload("res://tests/meet_tests.gd")
const Bot := preload("res://tests/duel_bots.gd")
const Digest := preload("res://tests/event_digest.gd")
const DT := preload("res://scripts/duel/duel_types.gd")
const SelectScript := preload("res://scripts/commission/commission_select.gd")
const Session := preload("res://scripts/game_session.gd")

const BOAR_PATH := "res://data/opponents/opponent_09.tres"
const BOAR_ART_PATH := "res://data/opponents/boar_art.tres"
const BOAR_ART_DIR := "res://assets/art/opponents/boar/"
const BARTOLO_PATH := "res://data/opponents/opponent_01.tres"
const PART_EFFECTS_PATH := "res://data/part_effects.tres"
const WEAPON_PATH := "res://data/weapons/rapier.tres"
const MANIFEST_PATH := "res://assets/MANIFEST.md"
const COMMISSION_DIR := "res://data/commissions"
const STYLE_NAME := "돌진"
const DELTA := 1.0 / 60.0
const TIME_TOL := 2.0 / 60.0 + 0.001
const ROOT_TELL := 1.1
const MEET_AFTER := 0.2
## 고유 색(결정 1018 · 1045): 밝힌 먹빛. 기본 색은 호박과 주황이다.
const SIG_COLOR := Color(0.34, 0.30, 0.24, 1.0)
const TUSK_COLOR := Color(1.0, 0.75, 0.2, 1.0)
const BIG_COLOR := Color(1.0, 0.5, 0.1, 1.0)
const FROM_DAYS: Array[int] = [15, 19, 21]
## 가방(결정 1021)과 단마다의 읽을 양(결정 1020의 표 — style_tests의 식으로 다시 셈한 값).
const BAG_SIZES: Array[int] = [4, 4, 5, 5]
const READING: Array[int] = [11, 21, 28, 42]
## 표본의 표(T178과 같다).
const BOAR_TABLE := [
	DT.Part.HEAD, DT.Part.HEAD, DT.Part.HEAD,
	DT.Part.TORSO, DT.Part.TORSO, DT.Part.TORSO,
	DT.Part.LEGS, DT.Part.LEGS, DT.Part.LEGS,
]
## 돌진의 길(결정 1020). 이름표 -> 타격마다 [방향, 높이, 앞의 간격]. 방향 0 왼 · 1 가 · 2 오, 높이 0 상 · 1 중 · 2 하.
const ROUTE_SPECS := {
	"A": [[1, 1, 1.1]],
	"B": [[1, 1, 1.1], [0, 1, 0.65]],
	"C": [[1, 1, 1.1], [2, 2, 0.65]],
	"D": [[1, 1, 1.1], [0, 2, 0.65], [2, 1, 0.6]],
	"E": [[1, 1, 1.1], [2, 1, 0.65], [0, 2, 0.6]],
}
const TIER_ROUTES := [["A"], ["A", "B", "C"], ["A", "B", "C"], ["A", "B", "C", "D", "E"]]
const TIER_NAMES := [
	["돌진", "엄니 왼", "엄니 오"],
	["돌진", "엄니 왼", "엄니 오"],
	["돌진", "엄니 왼", "엄니 오", "엄니 좌우"],
	["돌진", "엄니 왼", "엄니 오", "엄니 좌우"],
]
const ART_KEYS := ["legs", "torso", "head", "head_oops", "head_dizzy", "hat", "arm"]
const C := DT.Direction.CENTER
const MID := DT.Height.MID
## 이 틱 수 안쪽의 경계 틱은 글 시험에서 가르지 않는다(판정의 틱과 화면의 틱이 한 칸 어긋날 수 있다).
const EDGE_TICKS := 2.0

var _tree: SceneTree
var _f: Fourth = Fourth.new()
var _select: Node = null
var _scene: Node = null
var _cycle := 0


func list(tree: SceneTree) -> Array:
	_tree = tree
	return [
		{"id": "T181", "name": "아홉째 상대: 판정 값이 바르톨로와 같다, 1단의 셋, 돌진의 길 표 · 단 · 가방 · 읽을 양, 고유 색 하나, 하루에는 서지 않는다, 갈래 글, 그림 데이터 = 리그, 포즈의 팔 그림", "fn": t181_ninth_opponent},
		{"id": "T182", "name": "돌진의 판: 맞받는 봇은 맞받고 STRIKE가 없다, 맞받지 않는 봇은 다 막고 빈틈이 0이다, 타격의 시각, 같은 씨앗, 실제 멧돼지의 판, 부위는 머리 · 몸통 · 다리뿐", "fn": t182_charge_duel},
		{"id": "T183", "name": "표시와 연습 화면: 과녁 틀의 예고, 노드 차례, 연습의 둘째 쪽과 막는 법, 도움말의 맞받음 줄, 2칸 부위 줄, 글 셋을 화면 라벨로", "fn": t183_marks_and_practice},
		{"id": "T184", "name": "엄니의 궤적: 칼 파츠 없음 · 머리 tip이면 칼끝이 머리를 따르고(쪽에 따라 x가 뒤집힘), 사람 여덟 · 그림 없음 · 머리 tip 없음 · 따로 그린 팔은 옛 셈과 같다", "fn": t184_tusk_track},
		{"id": "T185", "name": "멧돼지의 그림 데이터: 파츠 일곱 · 머리 셋의 관절 · 빈 칸 넷 · 머리 tip이 그림 안 · 조각마다 불투명 비 · 상자 중심 · MANIFEST generated · 다른 여덟의 그림 데이터 그대로", "fn": t185_boar_art},
	]


## 테스트 안에서 만든 그림: 칼 파츠 없음 · 머리 파츠에 tip(계획 058c 결정 1039). with_tip이 거짓이면 머리 tip이 없다.
func _tusk_art(with_tip: bool) -> OpponentArt:
	var art := OpponentArt.new()
	art.neck = Vector2(4.0, -190.0)
	art.shoulder = Vector2(-60.0, -170.0)
	art.head = PartArt.new()
	art.head.joint = Vector2(50.0, 80.0)
	art.head.units_per_px = Vector2(1.5, 1.25)
	if with_tip:
		art.head.tip = Vector2(10.0, 20.0)
	return art


func _pose(arm: float, head: float, lean: float, sword: float) -> PoseData:
	var pose := PoseData.new()
	pose.arm_deg = arm
	pose.head_deg = head
	pose.lean_deg = lean
	pose.sword_deg = sword
	pose.shoulder = Vector2(3.0, -4.0)
	return pose


## 결정 1039 전의 셈(git HEAD의 swing_motion.gd에서 옮겼다): 칼끝.
func _old_tip(art: OpponentArt, pose: PoseData, art_key: StringName, shoulder_base: Vector2, height_shift: float, torso_pos: Vector2) -> Vector2:
	var joints: OpponentArt = art if art != null else OpponentArt.new()
	var arm_at := shoulder_base + pose.shoulder + Vector2(0, height_shift)
	var group := SwingMotion.arm_art_of(art, art_key)
	var in_arm := Vector2.ZERO
	var extra := Vector2.ZERO
	if group != null:
		var layer := SwingMotion.tip_layer(group)
		if layer != null:
			in_arm = ((layer.tip - layer.joint) * layer.units_per_px).rotated(deg_to_rad(group.rotation_deg))
	else:
		var sword := joints.sword
		var off := Vector2.ZERO
		if sword != null and sword.tip.x >= 0.0:
			off = (sword.tip - sword.joint) * sword.units_per_px
		in_arm = joints.hand_at + joints.sword_at
		extra = off.rotated(deg_to_rad(pose.sword_deg))
	var at := arm_at + in_arm.rotated(deg_to_rad(pose.arm_deg))
	return torso_pos + at.rotated(deg_to_rad(pose.lean_deg)) + extra


## 결정 1039 전의 셈: 쥔 점.
func _old_grip(art: OpponentArt, pose: PoseData, art_key: StringName, shoulder_base: Vector2, height_shift: float, torso_pos: Vector2) -> Vector2:
	var joints: OpponentArt = art if art != null else OpponentArt.new()
	var arm_at := shoulder_base + pose.shoulder + Vector2(0, height_shift)
	var in_arm := Vector2.ZERO if SwingMotion.arm_art_of(art, art_key) != null else joints.hand_at + joints.sword_at
	return torso_pos + (arm_at + in_arm.rotated(deg_to_rad(pose.arm_deg))).rotated(deg_to_rad(pose.lean_deg))


## 새 셈의 tip_local · grip_local이 옛 셈과 같은지: 쪽 인자를 안 주거나 +1 · 0 · −1을 줘도.
func _same_as_old(errs: Array[String], label: String, art: OpponentArt, pose: PoseData, art_key: StringName) -> void:
	var base: Vector2 = art.shoulder if art != null else Vector2(-65, -180)
	for shift in [0.0, 12.0]:
		var torso := Vector2(3.0, -5.0)
		var want_tip := _old_tip(art, pose, art_key, base, shift, torso)
		var want_grip := _old_grip(art, pose, art_key, base, shift, torso)
		var got: Array[Vector2] = [
			SwingMotion.tip_local(art, pose, art_key, base, shift, torso),
			SwingMotion.tip_local(art, pose, art_key, base, shift, torso, 1.0),
			SwingMotion.tip_local(art, pose, art_key, base, shift, torso, -1.0),
		]
		var got_grip: Array[Vector2] = [
			SwingMotion.grip_local(art, pose, art_key, base, shift, torso),
			SwingMotion.grip_local(art, pose, art_key, base, shift, torso, 1.0),
			SwingMotion.grip_local(art, pose, art_key, base, shift, torso, -1.0),
		]
		for i in 3:
			_expect(errs, got[i].is_equal_approx(want_tip), "[%s] tip_local %s (옛 셈 %s, 쪽 인자 %d번째)" % [label, str(got[i]), str(want_tip), i])
			_expect(errs, got_grip[i].is_equal_approx(want_grip), "[%s] grip_local %s (옛 셈 %s, 쪽 인자 %d번째)" % [label, str(got_grip[i]), str(want_grip), i])


## 로드한 사람 여덟의 그림 값을 글로 접는다(끝에 "그대로"를 본다).
func _human_art_print() -> String:
	var parts := PackedStringArray()
	for path in Meet.HUMAN_PATHS:
		var art := (load(path) as OpponentData).art
		if art == null:
			parts.append("null")
			continue
		parts.append("%s:%s:%s:%s:%d:%s" % [str(art.sword == null), str(art.head.tip if art.head != null else Vector2.ZERO), str(art.neck),
				str(art.head.joint if art.head != null else Vector2.ZERO), art.arm_arts.size(), str(art.hand_at + art.sword_at)])
	return "|".join(parts)


# ================================================================ T184 엄니의 궤적

func t184_tusk_track() -> String:
	var errs: Array[String] = []
	var before := _human_art_print()
	_t184_tusk(errs)
	_t184_humans(errs)
	_t184_plain(errs)
	_t184_arm_art(errs)
	_expect(errs, _human_art_print() == before, "[⑤] 로드한 그림 데이터가 달라졌다")
	return _ok(errs)


## ① 칼 파츠가 없고 머리 파츠에 tip이 있다: 칼끝이 머리를 따른다.
func _t184_tusk(errs: Array[String]) -> void:
	var art := _tusk_art(true)
	_expect(errs, SwingMotion.head_tipped(art), "[①] head_tipped가 거짓이다")
	var off: Vector2 = (art.head.tip - art.head.joint) * art.head.units_per_px
	var torso := Vector2(7.0, -3.0)
	for head in [0.0, 20.0, -20.0]:
		for lean in [0.0, 7.0]:
			var pose := _pose(0.0, head, lean, 0.0)
			var want: Vector2 = torso + (art.neck + off.rotated(deg_to_rad(head))).rotated(deg_to_rad(lean))
			var got := SwingMotion.tip_local(art, pose, OpponentArmArt.ARM, art.shoulder, 0.0, torso, 1.0)
			_expect(errs, got.is_equal_approx(want), "[①] 머리 %.0f° 기울기 %.0f°의 tip_local %s (손 셈 %s)" % [head, lean, str(got), str(want)])
			_expect(errs, SwingMotion.grip_local(art, pose, OpponentArmArt.ARM, art.shoulder, 0.0, torso, 1.0).is_equal_approx(want), "[①] 머리 %.0f° 기울기 %.0f°의 grip_local이 tip_local과 다르다" % [head, lean])
			# 팔 각 · 칼 각 · 어깨 · 높이 쏠림은 값을 바꾸지 않는다.
			var moved := _pose(75.0, head, lean, -130.0)
			moved.shoulder = Vector2(-20.0, 30.0)
			_expect(errs, SwingMotion.tip_local(art, moved, OpponentArmArt.ARM, art.shoulder, 40.0, torso, 1.0).is_equal_approx(want), "[①] 팔 각을 바꾸자 tip_local이 달라진다 (머리 %.0f° 기울기 %.0f°)" % [head, lean])
	# 쪽: +1은 x가 그대로, -1은 뒤집히고, 0은 관절 x다(머리 각 0 · 기울기 0에서 읽는다).
	var flat := _pose(0.0, 0.0, 0.0, 0.0)
	var plus := SwingMotion.tip_local(art, flat, OpponentArmArt.ARM, art.shoulder, 0.0, Vector2.ZERO, 1.0)
	var minus := SwingMotion.tip_local(art, flat, OpponentArmArt.ARM, art.shoulder, 0.0, Vector2.ZERO, -1.0)
	var zero := SwingMotion.tip_local(art, flat, OpponentArmArt.ARM, art.shoulder, 0.0, Vector2.ZERO, 0.0)
	_expect(errs, _near(plus.x, art.neck.x + off.x) and _near(minus.x, art.neck.x - off.x) and _near(zero.x, art.neck.x),
		"[①] 쪽의 x +1 %.2f · -1 %.2f · 0 %.2f (기대 %.2f · %.2f · %.2f)" % [plus.x, minus.x, zero.x, art.neck.x + off.x, art.neck.x - off.x, art.neck.x])
	_expect(errs, _near(plus.y, minus.y) and _near(plus.y, zero.y), "[①] 쪽이 y를 바꾼다")
	_expect(errs, absf(off.x) > 1.0, "[①] 시험의 tip이 관절과 같은 x라 쪽을 가르지 못한다")


## ② 사람 여덟 × 1단의 모든 공격(길 · 걸음 · 두 포즈): 옛 셈과 같다.
func _t184_humans(errs: Array[String]) -> void:
	var checked := 0
	for path in Meet.HUMAN_PATHS:
		var human := load(path) as OpponentData
		_expect(errs, not SwingMotion.head_tipped(human.art), "[②] %s의 head_tipped가 참이다" % human.display_name)
		for atk: AttackData in human.attacks:
			for route in _f._routes(atk):
				for strike in _f._strike_list(route):
					for pose in [strike.tell_pose, strike.strike_pose]:
						if pose == null:
							continue
						_same_as_old(errs, "② %s %s" % [human.display_name, strike.attack_name], human.art, pose, OpponentArmArt.art_of(pose))
						checked += 1
	_expect(errs, checked >= 100, "[②] 본 포즈가 %d개뿐이다(시험이 비었다)" % checked)


## ③ 그림이 없는 판과 머리 tip이 없는 그림: 옛 셈 그대로.
func _t184_plain(errs: Array[String]) -> void:
	var no_tip := _tusk_art(false)
	_expect(errs, not SwingMotion.head_tipped(no_tip) and not SwingMotion.head_tipped(null), "[③] tip 없는 그림이나 null의 head_tipped가 참이다")
	for head in [0.0, 20.0]:
		var pose := _pose(30.0, head, 7.0, -50.0)
		_same_as_old(errs, "③ 그림 없음", null, pose, OpponentArmArt.ARM)
		_same_as_old(errs, "③ 머리 tip 없음", no_tip, pose, OpponentArmArt.ARM)


## ④ 따로 그린 팔이 있는 장: 머리 tip이 있어도 옛 셈이다.
func _t184_arm_art(errs: Array[String]) -> void:
	var art := _tusk_art(true)
	var group := ArmArt.new()
	group.key = &"armUp"
	group.rotation_deg = 180.0
	var layer := ArmLayer.new()
	layer.joint = Vector2(20.0, 10.0)
	layer.units_per_px = Vector2(1.2, 1.2)
	layer.tip = Vector2(30.0, 90.0)
	group.layers = [layer]
	art.arm_arts = [group]
	_expect(errs, SwingMotion.head_tipped(art), "[④] 시험의 그림이 head_tipped가 아니다")
	for key: StringName in [&"armUp", OpponentArmArt.ARM]:
		var pose := _pose(40.0, 20.0, 7.0, -60.0)
		if key == &"armUp":
			_same_as_old(errs, "④ 따로 그린 팔", art, pose, key)
		else:
			# 보통 팔의 key는 머리를 따른다(같은 그림이어도 팔 묶음이 없는 장).
			var got := SwingMotion.tip_local(art, pose, key, art.shoulder, 0.0, Vector2.ZERO, 1.0)
			_expect(errs, got.is_equal_approx(SwingMotion.head_tip_local(art, pose, Vector2.ZERO, 1.0)), "[④] 보통 팔의 장이 머리를 따르지 않는다")


# ================================================================ T185 멧돼지의 그림 데이터 (계획 058c, 작업 11)

## 다른 여덟의 그림 데이터 파일 해시(058c 작업 11 시점). 멧돼지의 그림이 사람의 그림 데이터를 건드리지 않았다는 지킴이다.
const OTHER_ART_SHA := {
	"agostino": "a2df5366a6dfeb8ae8ee1da0e7a0f010b7e8ab042664d65832dd7e3b5e5f9273",
	"bartolo": "e1b72f9fce33dc1d8a9f1ec219e3fcb259ad9722cf73cfa3dd8dbc0ca2794a9b",
	"beatrice": "01014895480f5ecf2d14d6f9b3a5c059f00ce8181c3a92ee884cbd6ef6ee0169",
	"bruno": "a6d29296d6f04b0a15f2853bc3a38c2fd0026a208050354cbb0740331a35339c",
	"cornelia": "09a74e7bd1216579cfff31589ba5f7d6e3e8858b5254d3195cc4819206ac870f",
	"guglielmo": "3965b3ed4ae85e1f3d95507eaf7b120e4d26cfd84ef8a26f4c43b68b3c2ab1e5",
	"lorenzo": "ad75a45714f9ba6a83d0f7120a436a9000ddb3e00cd1a6e9cffe8680b1fd4ccb",
	"serafina": "548db41df0f811e1e3b626f16293e260609fadd2cda4e894824c7ba7b63d058b",
}
## 식으로 센 상자 중심(뿌리 단위, 위가 음수). 058c 작업 4(measure-S2-P1a의 formula 줄)가 잰 값이고 ±2단위가 허용이다.
const BOX_CENTERS := {"head": Vector2(0.0, -270.9), "hat": Vector2(0.0, -341.3), "torso": Vector2(0.0, -150.0), "legs": Vector2(0.0, 70.0)}
const CENTER_TOL := 2.0
## B5의 불투명 비 바닥(다리는 두 다리 사이가 비어 낮다).
const OPAQUE_MIN := 0.45
const OPAQUE_MIN_LEGS := 0.30
const OPAQUE_STEP := 2


func t185_boar_art() -> String:
	var errs: Array[String] = []
	var boar := load(BOAR_PATH) as OpponentData
	if boar == null or boar.art == null:
		return "opponent_09.tres나 그 그림 데이터가 없다"
	var art: OpponentArt = boar.art
	_t185_shape(errs, art)
	_t185_opaque(errs, art)
	_t185_centers(errs, art)
	_t185_manifest(errs)
	_t185_others(errs)
	return _ok(errs)


## 파츠 일곱이 차 있고 머리 셋의 관절이 같고 빈 칸 넷이 비었고 머리 tip이 그림 안(가장자리 포함)이다.
func _t185_shape(errs: Array[String], art: OpponentArt) -> void:
	for part_name: String in ART_KEYS:
		var part := art.get(part_name) as PartArt
		_expect(errs, part != null and part.texture != null, "[T185] 파츠 %s가 비었다" % part_name)
	if art.head == null or art.head_oops == null or art.head_dizzy == null:
		errs.append("[T185] 머리 셋이 다 차 있지 않다")
		return
	_expect(errs, art.head.joint.is_equal_approx(art.head_oops.joint) and art.head.joint.is_equal_approx(art.head_dizzy.joint), "[T185] 머리 셋의 관절이 다르다")
	_expect(errs, art.head.units_per_px.is_equal_approx(art.head_oops.units_per_px) and art.head.units_per_px.is_equal_approx(art.head_dizzy.units_per_px), "[T185] 머리 셋의 배율이 다르다")
	_expect(errs, art.hand == null and art.sword == null and art.feather == null and art.arm_arts.is_empty(), "[T185] 손 · 칼 · 깃털 · 따로 그린 팔이 비어 있지 않다")
	var tip := art.head.tip
	var size := art.head.texture.get_size() if art.head.texture != null else Vector2.ZERO
	_expect(errs, tip.x >= 0.0 and tip.y >= 0.0 and tip.x <= size.x and tip.y <= size.y, "[T185] 머리 tip %s이 그림 %s 밖이다" % [str(tip), str(size)])
	_expect(errs, art.neck.is_equal_approx(Vector2(0.0, -330.0)) and art.hat_at.is_equal_approx(Vector2(0.0, -11.0)) and art.shoulder.is_equal_approx(Vector2(-68.0, -20.0)),
		"[T185] 목 %s · 모자 자리 %s · 어깨 %s (기대 (0, -330) · (0, -11) · (-68, -20))" % [str(art.neck), str(art.hat_at), str(art.shoulder)])


## 조각마다 불투명한 화소의 비가 바닥 이상이다(알파 0.5 이상, 몇 화소 건너 센다).
func _t185_opaque(errs: Array[String], art: OpponentArt) -> void:
	for part_name: String in ART_KEYS:
		var part := art.get(part_name) as PartArt
		if part == null or part.texture == null:
			continue
		var image: Image = part.texture.get_image()
		if image != null and image.is_compressed():
			image.decompress()
		if image == null or image.is_empty():
			errs.append("[T185] %s.png를 읽지 못했다" % part_name)
			continue
		var seen := 0
		var solid := 0
		for y in range(0, image.get_height(), OPAQUE_STEP):
			for x in range(0, image.get_width(), OPAQUE_STEP):
				seen += 1
				if image.get_pixel(x, y).a >= 0.5:
					solid += 1
		var ratio := float(solid) / maxf(float(seen), 1.0)
		var floor_ratio := OPAQUE_MIN_LEGS if part_name == "legs" else OPAQUE_MIN
		_expect(errs, ratio >= floor_ratio, "[T185] %s의 불투명 비 %.3f (기대 %.2f 이상)" % [part_name, ratio, floor_ratio])


## 식으로 센 상자 중심(머리 · 목 자리, 리본 · 목 + 모자 자리, 몸통 · 다리 · 뿌리 자리)이 상수 ±2단위 안이다.
func _t185_centers(errs: Array[String], art: OpponentArt) -> void:
	var anchors := {"head": art.neck, "hat": art.neck + art.hat_at, "torso": Vector2.ZERO, "legs": Vector2.ZERO}
	for part_name: String in BOX_CENTERS:
		var part := art.get(part_name) as PartArt
		if part == null or part.texture == null:
			continue
		var centre: Vector2 = Vector2(anchors[part_name]) + (part.texture.get_size() * 0.5 - part.joint) * part.units_per_px
		var want: Vector2 = BOX_CENTERS[part_name]
		_expect(errs, absf(centre.x - want.x) <= CENTER_TOL and absf(centre.y - want.y) <= CENTER_TOL,
			"[T185] %s의 상자 중심 %s (기대 %s ± %.0f)" % [part_name, str(centre), str(want), CENTER_TOL])


## PNG 일곱이 MANIFEST에 generated로 있다.
func _t185_manifest(errs: Array[String]) -> void:
	if not FileAccess.file_exists(MANIFEST_PATH):
		errs.append("[T185] %s가 없다" % MANIFEST_PATH)
		return
	var lines := FileAccess.get_file_as_string(MANIFEST_PATH).split("\n")
	for part_name: String in ART_KEYS:
		var head := "| `art/opponents/boar/%s.png`" % part_name
		var found := false
		for line in lines:
			if line.begins_with(head):
				found = true
				_expect(errs, line.contains("| generated |"), "[T185] MANIFEST의 %s.png가 generated가 아니다" % part_name)
		_expect(errs, found, "[T185] MANIFEST에 %s.png 줄이 없다" % part_name)


## 다른 여덟의 그림 데이터 파일이 그대로다.
func _t185_others(errs: Array[String]) -> void:
	for key: String in OTHER_ART_SHA:
		var path := "res://data/opponents/%s_art.tres" % key
		_expect(errs, FileAccess.get_sha256(path) == OTHER_ART_SHA[key], "[T185] %s의 해시가 달라졌다" % path)


func cleanup() -> void:
	_free_scene()
	_free_select()
	_tree = null


# ================================================================ 도우미

func _ok(errs: Array[String]) -> String:
	return "OK" if errs.is_empty() else ", ".join(errs)


func _expect(errs: Array[String], cond: bool, message: String) -> void:
	if not cond:
		errs.append(message)


func _near(a: float, b: float) -> bool:
	return absf(a - b) <= 0.001


func _color_near(a: Color, b: Color) -> bool:
	return absf(a.r - b.r) <= 0.01 and absf(a.g - b.g) <= 0.01 and absf(a.b - b.b) <= 0.01


func _free_scene() -> void:
	if _scene != null and is_instance_valid(_scene):
		if _scene.get_parent() != null:
			_scene.get_parent().remove_child(_scene)
		_scene.free()
	_scene = null


func _free_select() -> void:
	if _select != null and is_instance_valid(_select):
		if _select.get_parent() != null:
			_select.get_parent().remove_child(_select)
		_select.free()
	_select = null
	_f._reset_statics()


## 단 하나의 고유 뿌리(없거나 여럿이면 null).
func _the_root(opp: OpponentData, k: int) -> AttackData:
	var roots: Array[AttackData] = _f._signature_roots(opp.at_tier(k).attacks)
	return roots[0] if roots.size() == 1 else null


## 길의 모습: 타격마다 "방향/높이@앞의 간격"을 ">"로 잇는다. 높이가 하나가 아니면 "?"다.
func _data_key(route: AttackData) -> String:
	var parts: Array[String] = []
	for s in _f._strike_list(route):
		parts.append("%d/%s@%.2f" % [s.direction, str(s.heights[0]) if s.heights.size() == 1 else "?", s.tell_time])
	return ">".join(parts)


func _spec_key(spec: Array) -> String:
	var parts: Array[String] = []
	for strike: Array in spec:
		parts.append("%d/%d@%.2f" % [int(strike[0]), int(strike[1]), float(strike[2])])
	return ">".join(parts)


func _names_by_key() -> Dictionary:
	var out := {}
	for key: String in ROUTE_SPECS:
		out[_spec_key(ROUTE_SPECS[key])] = key
	return out


## style_tests의 읽을 양과 같은 식: 길마다 1 + 타격마다 (1 + 칸의 가짓수, 빈 heights는 1).
func _reading_amount(attacks: Array) -> int:
	var total := 0
	for atk: AttackData in attacks:
		for route in _f._routes(atk):
			total += 1
			for s in _f._strike_list(route):
				total += 1 + maxi(s.heights.size(), 1)
	return total


# ================================================================ T181 데이터

func t181_ninth_opponent() -> String:
	var errs: Array[String] = []
	var boar := load(BOAR_PATH) as OpponentData
	var bartolo := load(BARTOLO_PATH) as OpponentData
	if boar == null or bartolo == null:
		return "opponent_09.tres나 opponent_01.tres가 로드되지 않는다"
	_check_identity(errs, boar)
	_check_against_bartolo(errs, boar, bartolo)
	_check_basics(errs, boar)
	_check_tiers(errs, boar)
	_check_bag_and_labels(errs, boar)
	_check_no_commission(errs)
	_check_art(errs, boar)
	_check_arm_keys(errs, boar)
	return _ok(errs)


## ① 로드 · 이름 · 칼 든 팔 · 그림 · 효과 · 표.
func _check_identity(errs: Array[String], boar: OpponentData) -> void:
	_expect(errs, boar.display_name == "멧돼지" and boar.style_name == STYLE_NAME, "[①] 이름 '%s' · 갈래 '%s'" % [boar.display_name, boar.style_name])
	_expect(errs, boar.sword_side == DT.Direction.LEFT, "[①] 칼 든 팔이 왼쪽이 아니다 (%d)" % boar.sword_side)
	_expect(errs, boar.art != null and boar.art.resource_path == BOAR_ART_PATH, "[①] 그림 데이터 %s (기대 %s)" % [boar.art.resource_path if boar.art != null else "없음", BOAR_ART_PATH])
	var fx := load(PART_EFFECTS_PATH) as PartEffectData
	_expect(errs, boar.part_effects != null and boar.part_effects == fx, "[①] part_effects가 data/part_effects.tres 그 자원이 아니다")
	_expect(errs, str(Array(boar.aim_table)) == str(BOAR_TABLE), "[①] aim_table %s (기대 %s)" % [str(Array(boar.aim_table)), str(BOAR_TABLE)])


## ② 바르톨로와 견준다. 빼는 칸: 이름 · 그림 · 포즈 · 공격 목록 · 응답 · 갈래 · 단 · 표. 버릇의 트리거 · 횟수 · 식히기는 같고 응답은 결정 1019의 값이다.
func _check_against_bartolo(errs: Array[String], boar: OpponentData, bartolo: OpponentData) -> void:
	_f._compare(bartolo, boar, "opponent", errs, Fourth.FREE_FIELDS + ["attacks", "aim_table", "response"] + Fourth.SWORD_FIELDS)
	if boar.habits.size() != 1 or bartolo.habits.size() != 1:
		errs.append("[②] 버릇 %d개 (바르톨로 %d개 — 기대 1 · 1)" % [boar.habits.size(), bartolo.habits.size()])
		return
	var response := boar.habits[0].response
	_expect(errs, response != null and response.attack_name == "크게 치받기", "[②] 버릇의 응답 '%s' (기대 '크게 치받기')" % (response.attack_name if response != null else "없음"))
	if response == null or bartolo.habits[0].response == null:
		return
	_f._compare(bartolo.habits[0].response, response, "응답", errs, Fourth.FREE_FIELDS + ["attack_name"])
	_expect(errs, response.is_big and response.needs_raised_guard and response.direction == DT.Direction.CENTER and response.heights.is_empty()
			and _near(response.tell_time, 1.1) and _near(response.recovery_time, 1.6) and _color_near(response.pose_color, BIG_COLOR) and not response.signature,
		"[②] 크게 치받기의 값이 큰 베기와 다르다")


## ③ 1단의 셋: 차례 · 값.
func _check_basics(errs: Array[String], boar: OpponentData) -> void:
	if boar.attacks.size() != 3:
		errs.append("[③] 1단의 공격 %d개 (기대 3)" % boar.attacks.size())
		return
	var charge: AttackData = boar.attacks[0]
	_expect(errs, charge.attack_name == STYLE_NAME and charge.signature and charge.direction == DT.Direction.CENTER and str(charge.heights) == "[1]",
		"[③] 첫 공격 '%s' · 고유 %s · 방향 %d · 높이 %s (기대 돌진 · 고유 · 가운데 · [1])" % [charge.attack_name, str(charge.signature), charge.direction, str(charge.heights)])
	_expect(errs, _near(charge.tell_time, ROOT_TELL) and _near(charge.meet_after, MEET_AFTER) and _near(charge.recovery_time, 0.0) and _near(charge.weight, 2.0),
		"[③] 돌진의 예비 %.2f · meet_after %.2f · 빈틈 %.2f · 가중치 %.1f (기대 1.10 · 0.20 · 0.00 · 2.0)" % [charge.tell_time, charge.meet_after, charge.recovery_time, charge.weight])
	_expect(errs, not charge.is_big and not charge.needs_raised_guard and charge.chain.is_empty() and charge.variants.is_empty() and charge.tell_hint == "",
		"[③] 1단의 돌진이 단발 · 올려 막기 아님 · 귀띔 빈 글이 아니다")
	_expect(errs, _color_near(charge.pose_color, SIG_COLOR), "[③] 돌진의 색 %s (기대 밝힌 먹빛 %s)" % [str(charge.pose_color), str(SIG_COLOR)])
	var tusks := [["엄니 왼", DT.Direction.LEFT], ["엄니 오", DT.Direction.RIGHT]]
	for i in 2:
		var tusk: AttackData = boar.attacks[i + 1]
		var want_name: String = tusks[i][0]
		_expect(errs, tusk.attack_name == want_name and tusk.direction == int(tusks[i][1]) and str(tusk.heights) == "[1, 2]",
			"[③] %d번째 엄니 '%s' · 방향 %d · 높이 %s" % [i + 1, tusk.attack_name, tusk.direction, str(tusk.heights)])
		_expect(errs, _near(tusk.tell_time, 0.75) and _near(tusk.recovery_time, 0.55) and _near(tusk.weight, 1.0) and _near(tusk.meet_after, 0.0),
			"[③] %s의 예비 %.2f · 빈틈 %.2f · 가중치 %.1f · meet_after %.2f (기대 0.75 · 0.55 · 1.0 · 0)" % [want_name, tusk.tell_time, tusk.recovery_time, tusk.weight, tusk.meet_after])
		_expect(errs, not tusk.signature and not tusk.is_big and tusk.chain.is_empty() and _color_near(tusk.pose_color, TUSK_COLOR),
			"[③] %s가 고유 · 큰 공격 · 패턴이거나 색이 호박이 아니다" % want_name)


## ④ 단마다의 길: 이름 · 길의 표 · 뿌리의 값 · 걸음의 칸 · 3단이 2단의 뿌리 · 고유 색 하나 · 읽을 양 · 엄니 좌우.
func _check_tiers(errs: Array[String], boar: OpponentData) -> void:
	var names := _names_by_key()
	var colors: Array[Color] = []
	for k in boar.tier_count():
		var list: Array = boar.at_tier(k).attacks
		var got: Array[String] = []
		for atk: AttackData in list:
			got.append(atk.attack_name)
		if str(got) != str(TIER_NAMES[k]):
			errs.append("[④] %d단의 공격 %s (기대 %s)" % [k + 1, str(got), str(TIER_NAMES[k])])
			continue
		var amount := _reading_amount(list)
		_expect(errs, amount == READING[k], "[④] %d단의 읽을 양 %d (기대 %d)" % [k + 1, amount, READING[k]])
		var root := _the_root(boar, k)
		if root == null:
			errs.append("[④] %d단의 고유 뿌리가 하나가 아니다" % (k + 1))
			continue
		var found: Array[String] = []
		for route in _f._routes(root):
			var key := _data_key(route)
			if not names.has(key):
				errs.append("[④] %d단의 길 '%s'가 표에 없다" % [k + 1, key])
				continue
			found.append(names[key])
			_expect(errs, route.attack_name == STYLE_NAME and route.signature and _near(route.tell_time, ROOT_TELL) and _near(route.meet_after, MEET_AFTER)
					and _near(route.recovery_time, 0.0) and route.tell_hint == "" and not route.is_big and not route.needs_raised_guard,
				"[④] %d단 길 %s: 이름 '%s' · 예비 %.2f · meet_after %.2f · 빈틈 %.2f · 귀띔 '%s'" % [k + 1, names[key], route.attack_name, route.tell_time, route.meet_after, route.recovery_time, route.tell_hint])
			_expect(errs, not route.withdraw and not route.feint and not route.sweep and not route.dive and route.mark_shape == &"" and route.cover_columns.is_empty(),
				"[④] %d단 길 %s에 다른 갈래의 칸이 있다" % [k + 1, names[key]])
			for s in _f._strike_list(route):
				colors.append(s.pose_color)
				if s != route:
					_expect(errs, _near(s.meet_after, 0.0) and _near(s.recovery_time, 0.0) and s.signature,
						"[④] %d단 길 %s의 걸음: meet_after %.2f · 빈틈 %.2f · 고유 %s (기대 0 · 0 · 참)" % [k + 1, names[key], s.meet_after, s.recovery_time, str(s.signature)])
		found.sort()
		var want: Array[String] = []
		for n: String in TIER_ROUTES[k]:
			want.append(n)
		want.sort()
		_expect(errs, str(found) == str(want), "[④] %d단의 길 %s (기대 %s)" % [k + 1, str(found), str(want)])
		_expect(errs, _near(root.weight, 2.0), "[④] %d단 뿌리의 가중치 %.1f (기대 2.0)" % [k + 1, root.weight])
		# 엄니는 모든 단에서 같은 자원이다. 3단부터 엄니 좌우가 선다.
		_expect(errs, _f._find_named(list, "엄니 왼") == boar.attacks[1] and _f._find_named(list, "엄니 오") == boar.attacks[2],
			"[④] %d단의 엄니가 1단의 자원이 아니다" % (k + 1))
	for c in colors:
		if not _color_near(c, SIG_COLOR):
			errs.append("[④] 고유 색이 밝힌 먹빛 하나가 아니다 (%s)" % str(c))
			break
	# 3단은 2단의 뿌리를 같은 자원으로 가리키고, 4단은 새 뿌리다.
	var second := _the_root(boar, 1)
	var third := _the_root(boar, 2)
	var fourth := _the_root(boar, 3)
	_expect(errs, second != null and second == third, "[④] 2단과 3단의 뿌리가 같은 자원이 아니다")
	_expect(errs, fourth != null and fourth != third, "[④] 4단의 뿌리가 3단의 것과 같은 자원이다")
	# 엄니 좌우(3단).
	var pair := _f._find_named(boar.at_tier(2).attacks, "엄니 좌우")
	if pair == null or pair.chain.size() != 1:
		errs.append("[④] 3단의 엄니 좌우가 없거나 걸음이 하나가 아니다")
		return
	var step: AttackData = pair.chain[0]
	_expect(errs, pair.direction == DT.Direction.LEFT and step.direction == DT.Direction.RIGHT and str(pair.heights) == "[1, 2]" and str(step.heights) == "[1, 2]",
		"[④] 엄니 좌우의 칸 %d%s → %d%s (기대 왼 [1, 2] → 오 [1, 2])" % [pair.direction, str(pair.heights), step.direction, str(step.heights)])
	_expect(errs, _near(pair.tell_time, 0.75) and _near(step.tell_time, 0.6) and _near(pair.recovery_time, 0.75) and _near(step.recovery_time, 0.55) and _near(pair.weight, 1.0)
			and not pair.signature and _color_near(pair.pose_color, TUSK_COLOR) and _color_near(step.pose_color, TUSK_COLOR),
		"[④] 엄니 좌우의 예비 %.2f · 간격 %.2f · 빈틈 %.2f · %.2f · 가중치 %.1f" % [pair.tell_time, step.tell_time, pair.recovery_time, step.recovery_time, pair.weight])


## ⑤ 가방 4 · 4 · 5 · 5. ⑦ 갈래 글.
func _check_bag_and_labels(errs: Array[String], boar: OpponentData) -> void:
	for k in boar.tier_count():
		var brain := OpponentBrain.new(boar.at_tier(k), _f._seeded())
		brain.start_idle(0.0)
		brain.start_tell(0.0, false)
		var cards: int = brain.bag_remaining() + 1
		_expect(errs, k < BAG_SIZES.size() and cards == BAG_SIZES[k], "[⑤] %d단의 가방 %d장 (기대 %s)" % [k + 1, cards, str(BAG_SIZES[k]) if k < BAG_SIZES.size() else "없음"])
	_expect(errs, boar.tier_count() == 4, "[④] 단 %d개 (기대 4)" % boar.tier_count())
	for i in FROM_DAYS.size():
		_expect(errs, boar.tiers.size() == 3 and boar.tiers[i].from_day == FROM_DAYS[i], "[④] %d단의 from_day (기대 %d)" % [i + 2, FROM_DAYS[i]])
	_expect(errs, boar.style_label(12) == "멧돼지 · 돌진", "[⑦] style_label(12) '%s' (기대 '멧돼지 · 돌진')" % boar.style_label(12))
	_expect(errs, boar.style_label(14) == "멧돼지 · 돌진", "[⑦] style_label(14) '%s' (기대 '멧돼지 · 돌진' — 2단은 15일차부터)" % boar.style_label(14))
	_expect(errs, boar.style_label(15) == "멧돼지 · 돌진 2단", "[⑦] style_label(15) '%s'" % boar.style_label(15))
	_expect(errs, boar.style_label(18) == "멧돼지 · 돌진 2단", "[⑦] style_label(18) '%s'" % boar.style_label(18))
	_expect(errs, boar.style_label(19) == "멧돼지 · 돌진 3단", "[⑦] style_label(19) '%s'" % boar.style_label(19))
	_expect(errs, boar.style_label(21) == "멧돼지 · 돌진 4단", "[⑦] style_label(21) '%s'" % boar.style_label(21))
	_expect(errs, boar.style_label(30) == "멧돼지 · 돌진 4단", "[⑦] style_label(30) '%s' (기대 마지막 단에 머문다)" % boar.style_label(30))


## ⑥ opponent_09를 거는 의뢰는 chains/relic_2.tres와 variants/boar_drive.tres · boar_ledger.tres 넷뿐이다(058c · 087 · 095c · 107 boar_ribbon · 209 matteo_ribbon 둘).
func _check_no_commission(errs: Array[String]) -> void:
	var users: Array[String] = []
	for commission in CommissionLibrary.load_tree(COMMISSION_DIR):
		if commission.opponent != null and commission.opponent.resource_path == BOAR_PATH:
			users.append(commission.resource_path.get_file())
	_expect(errs, users == ["relic_2.tres", "boar_drive.tres", "boar_ledger.tres", "boar_ribbon.tres", "hive_boar.tres", "matteo_ribbon.tres", "matteo_ribbon_kept.tres"], "[⑥] 멧돼지를 거는 의뢰 %s (기대 relic_2.tres · boar_drive.tres · boar_ledger.tres · boar_ribbon.tres · hive_boar.tres · matteo_ribbon.tres · matteo_ribbon_kept.tres)" % str(users))


## ⑧ 그림 데이터의 틀: 파츠 일곱이 차 있고 경로가 맞다. 머리 셋이 차 있고 손 · 칼 · 깃털 · 따로 그린 팔이 비었다. PNG 일곱의 이름이 MANIFEST에 있다. 관절 · 크기 · 자리는 T185가 본다(058c).
func _check_art(errs: Array[String], boar: OpponentData) -> void:
	var art: OpponentArt = boar.art
	if art == null:
		return
	for part_name: String in ART_KEYS:
		var mine := art.get(part_name) as PartArt
		if mine == null or mine.texture == null:
			errs.append("[⑧] 그림 %s가 비었다" % part_name)
			continue
		_expect(errs, mine.texture.resource_path == "%s%s.png" % [BOAR_ART_DIR, part_name], "[⑧] 그림 %s의 경로 %s" % [part_name, mine.texture.resource_path])
	_expect(errs, art.head != null and art.head_oops != null and art.head_dizzy != null, "[⑧] 머리 셋이 다 차 있지 않다")
	_expect(errs, art.hand == null and art.sword == null and art.feather == null and art.arm_arts.is_empty(), "[⑧] 손 · 칼 · 깃털 · 따로 그린 팔이 비어 있지 않다")
	if not FileAccess.file_exists(MANIFEST_PATH):
		errs.append("[⑧] %s가 없다" % MANIFEST_PATH)
		return
	var manifest := FileAccess.get_file_as_string(MANIFEST_PATH)
	for part_name: String in ART_KEYS:
		_expect(errs, manifest.contains("art/opponents/boar/%s.png" % part_name), "[⑧] MANIFEST에 %s.png가 없다" % part_name)


## ⑨ 모든 포즈의 arm_art가 Arm이다(멧돼지는 따로 그린 팔이 없다).
func _check_arm_keys(errs: Array[String], boar: OpponentData) -> void:
	var poses: Array[PoseData] = [boar.idle_pose, boar.stagger_pose, boar.complacent_pose]
	var all: Array[AttackData] = []
	for lists: Array in _f._tier_lists(boar):
		for atk: AttackData in lists:
			for route in _f._routes(atk):
				all.append_array(_f._strike_list(route))
	for habit in boar.habits:
		all.append(habit.response)
	for atk in all:
		poses.append(atk.tell_pose)
		poses.append(atk.strike_pose)
	var bad := 0
	for pose in poses:
		if pose == null or pose.arm_art != &"Arm":
			bad += 1
	_expect(errs, bad == 0, "[⑨] arm_art가 Arm이 아니거나 포즈가 빈 것 %d개" % bad)


# ================================================================ T182 판

## 로드한 자원의 값 몇 개와 모든 공격의 meet_after를 글로 접는다(끝에 "그대로"를 본다).
func _fingerprint(opp: OpponentData) -> String:
	var parts: PackedStringArray = [str(opp.opening_chance), str(opp.idle_time_min), str(opp.posture_max), str(opp.attack_bag_sets), str(opp.use_heights),
		str(opp.habits.size()), str(opp.tiers.size()), str(Array(opp.aim_table))]
	for lists: Array in _f._tier_lists(opp):
		for atk: AttackData in lists:
			parts.append("%s:%.3f:%d:%d:%.2f" % [atk.attack_name, atk.meet_after, atk.variants.size(), atk.chain.size(), atk.recovery_time])
	return "|".join(parts)


func _start_meet(ev: Dictionary) -> Variant:
	return float(ev["t"]) + MEET_AFTER


func _meet_cfg() -> Dictionary:
	return {"meet_fn": _start_meet}


func _meet_hits(core: DuelCore) -> int:
	var count := 0
	for ev in core.record.of_type(DuelRecord.ATTACK):
		if ev.get("meet", &"") == &"hit":
			count += 1
	return count


func _met_at_least(core: DuelCore, count: int) -> bool:
	return _meet_hits(core) >= count


func _stop_meets(count: int) -> Callable:
	return _met_at_least.bind(count)


## 맞받지 못한 칸을 번갈아 찌르는 받아치기: 막은 뒤 빈틈이 있는 타격에서 아홉 칸을 차례로 돈다.
func _cycle_counter(ev: Dictionary) -> Variant:
	if float(ev["recovery"]) <= 0.0:
		return null
	var cell := _cycle % 9
	_cycle += 1
	return [cell % 3, floori(cell / 3.0)]


func t182_charge_duel() -> String:
	var errs: Array[String] = []
	var boar := load(BOAR_PATH) as OpponentData
	if boar == null:
		return "opponent_09.tres가 로드되지 않는다"
	var before := _fingerprint(boar)
	_t182_routes(errs, boar)
	_t182_same_seed(errs, boar)
	_t182_whole(errs, boar)
	_t182_parts(errs, boar)
	_t182_stop_share(errs)
	_expect(errs, _fingerprint(boar) == before, "[끝] 로드한 자원이 달라졌다")
	return _ok(errs)


## (가) 모든 단의 모든 돌진 길: 맞받는 봇은 맞받고 그 길의 STRIKE가 없다. 맞받지 않는 봇은 다 막고 빈틈이 0이다. (나) 타격의 시각이 표의 간격 ± 두 틱이다.
func _t182_routes(errs: Array[String], boar: OpponentData) -> void:
	var names := _names_by_key()
	for k in boar.tier_count():
		var root := _the_root(boar, k)
		if root == null:
			errs.append("[%d단] 고유 뿌리가 없다" % (k + 1))
			continue
		for route in _f._routes(root):
			var key := _data_key(route)
			if not names.has(key):
				continue
			var label := "%d단 %s" % [k + 1, names[key]]
			var spec: Array = ROUTE_SPECS[names[key]]
			var solo := _f._drill_opp(boar.at_tier(k), _f._solo(route))
			var met: DuelCore = _f._play(solo, _meet_cfg(), _stop_meets(3), 60.0)
			_expect(errs, _meet_hits(met) >= 3, "[가 %s] 맞받음 %d번 (기대 3 이상)" % [label, _meet_hits(met)])
			_expect(errs, met.record.of_type(DuelRecord.STRIKE).is_empty() and met.record.of_type(DuelRecord.PATTERN_STEP).is_empty(),
				"[가 %s] 맞받은 길에 STRIKE %d · PATTERN_STEP %d (기대 0 · 0)" % [label, met.record.of_type(DuelRecord.STRIKE).size(), met.record.of_type(DuelRecord.PATTERN_STEP).size()])
			var held: DuelCore = _f._play(solo, {}, _f._stop_after_strike(spec.size(), 0.05), 30.0)
			var strikes := held.record.of_type(DuelRecord.STRIKE)
			if strikes.size() != spec.size():
				errs.append("[가 %s] 막기만 하는 봇의 타격 %d번 (기대 %d)" % [label, strikes.size(), spec.size()])
				continue
			for ev in strikes:
				_expect(errs, int(ev["result"]) == DT.StrikeResult.BLOCKED and is_zero_approx(float(ev["recovery"])),
					"[가 %s] 막은 타격 결과 %d · 빈틈 %.2f (기대 막힘 · 0)" % [label, int(ev["result"]), float(ev["recovery"])])
			var tells := held.record.of_type(DuelRecord.TELL_START)
			if tells.is_empty():
				errs.append("[나 %s] 예비 동작이 없다" % label)
				continue
			var first_gap := float(strikes[0]["t"]) - float(tells[0]["t"])
			_expect(errs, absf(first_gap - ROOT_TELL) <= TIME_TOL, "[나 %s] 첫 타격까지 %.3f초 (기대 %.2f)" % [label, first_gap, ROOT_TELL])
			for i in range(1, strikes.size()):
				var gap := float(strikes[i]["t"]) - float(strikes[i - 1]["t"])
				var want_gap := float((spec[i] as Array)[2])
				_expect(errs, absf(gap - want_gap) <= TIME_TOL, "[나 %s] %d번째 간격 %.3f (기대 %.2f)" % [label, i + 1, gap, want_gap])


## (다) 같은 씨앗이면 마지막 단의 판이 같은 이벤트 줄이다.
func _t182_same_seed(errs: Array[String], boar: OpponentData) -> void:
	var last := boar.at_tier(boar.tier_count() - 1)
	var a: DuelCore = _f._play(last, _meet_cfg(), _f._never(), 20.0)
	var b: DuelCore = _f._play(last, _meet_cfg(), _f._never(), 20.0)
	_expect(errs, _f._lines(a) == _f._lines(b), "[다] 같은 씨앗의 마지막 단 판이 다르다")
	_expect(errs, a.record.events.size() > 20, "[다] 판의 이벤트가 %d개뿐이다(시험이 비었다)" % a.record.events.size())


## (라) 맞받는 봇이 1단과 4단의 실제 데이터로 판을 끝내고, 실제 멧돼지 60초에 맞받음이 한 번 이상 선다.
func _t182_whole(errs: Array[String], boar: OpponentData) -> void:
	for k in [0, boar.tier_count() - 1]:
		var cfg := Bot.first_blood_cfg()
		cfg["meet_fn"] = _start_meet
		var core: DuelCore = _f._play(boar.at_tier(k), cfg, _f._never(), _f._time_cap())
		_expect(errs, core.ended, "[라] %d단 판이 제한 시간 안에 끝나지 않았다" % (k + 1))
	var run: DuelCore = _f._play(boar, _meet_cfg(), _f._never(), 60.0)
	_expect(errs, _meet_hits(run) >= 1, "[라] 실제 멧돼지 60초에 meet hit가 한 번도 없다")


## (마) 실제 데이터의 판(모자 없음 · 씀): 조준의 아홉 칸이 내는 부위와 판의 ATTACK_START · ATTACK의 부위가 머리 · 몸통 · 다리(모자 판은 + 모자)뿐이고 arm_slow가 0이다.
func _t182_parts(errs: Array[String], boar: OpponentData) -> void:
	for has_hat in [false, true]:
		var label := "모자 씀" if has_hat else "모자 없음"
		var allowed: Array[int] = [DT.Part.HEAD, DT.Part.TORSO, DT.Part.LEGS]
		if has_hat:
			allowed.append(DT.Part.HAT)
		var rows := [DT.Part.HEAD, DT.Part.TORSO, DT.Part.LEGS]
		var core := _new_core(boar, has_hat)
		for height in 3:
			for direction in 3:
				core.set_aim(direction, height)
				var want: int = DT.Part.HAT if (has_hat and height == DT.Height.HIGH and direction != C) else rows[height]
				_expect(errs, core.current_aim_part() == want, "[마 %s] 조준 (%d, %d)의 부위 %d (기대 %d)" % [label, direction, height, core.current_aim_part(), want])
		_cycle = 0
		var run := _new_core(boar, has_hat)
		var bot := Bot.new(run, {"counter_fn": _cycle_counter})
		run.step(1)
		while not run.ended and run.time < 40.0:
			run.tick(DELTA)
			bot.update()
		var starts := run.record.of_type(DuelRecord.ATTACK_START)
		var bad := 0
		for type in [DuelRecord.ATTACK_START, DuelRecord.ATTACK]:
			for ev in run.record.of_type(type):
				if not allowed.has(int(ev["part"])):
					bad += 1
				if ev.get("effect", &"") == &"arm_slow":
					bad += 1
		_expect(errs, bad == 0, "[마 %s] 허락되지 않은 부위나 arm_slow가 %d번" % [label, bad])
		_expect(errs, starts.size() >= 2, "[마 %s] 받아친 공격이 %d번뿐이다(시험이 비었다)" % [label, starts.size()])


func _new_core(opp: OpponentData, has_hat: bool) -> DuelCore:
	var rng := RandomNumberGenerator.new()
	rng.seed = 1
	var weapon := (load(WEAPON_PATH) as WeaponData).duplicate() as WeaponData
	weapon.close_bind_time = 0.0
	var core := DuelCore.new()
	var none: Array[CommissionCondition] = []
	core.setup(_f._rules(), weapon, opp, rng, none, has_hat)
	return core


## 기록의 [멈칫의 합, 판 길이]: T212와 같은 셈.
func _stop_totals(record: DuelRecord) -> Array[float]:
	var root: AttackData = null
	var per_time := {}
	var length := 0.0
	for ev: Dictionary in record.events:
		length = maxf(length, float(ev.get("t", 0.0)))
		if ev["type"] == DuelRecord.TELL_START:
			root = ev.get("attack") as AttackData
		var msec := HitFeel.stop_msec(HitFeel.moment_of(ev, root), ev)
		var at: float = ev.get("t", 0.0)
		per_time[at] = maxi(int(per_time.get(at, 0)), msec)
	var total := 0.0
	for msec: int in per_time.values():
		total += msec / 1000.0
	return [total, length]


## (바) 멈칫의 몫(INFO — 단언하지 않는다): 패리 봇 판(씨앗 1)과 맞받는 봇 판. 결정 1027.
func _t182_stop_share(errs: Array[String]) -> void:
	var rules: DuelRules = ResourceLoader.load(Digest.RULES_PATH, "", ResourceLoader.CACHE_MODE_IGNORE) as DuelRules
	var weapon: WeaponData = ResourceLoader.load(Digest.WEAPON_PATH, "", ResourceLoader.CACHE_MODE_IGNORE) as WeaponData
	var base: OpponentData = ResourceLoader.load(BOAR_PATH, "", ResourceLoader.CACHE_MODE_IGNORE) as OpponentData
	var opponent := base.with_opening(rules.opening_chance_for(base.opening_chance, Digest.OPENING_DAY))
	var parry := Digest._play(rules, weapon, opponent, 1, "parry")
	var parry_totals := _stop_totals(parry)
	print("  INFO 멈칫 합 멧돼지(패리 봇): %.2f초 / 판 %.1f초 = %.1f%% (T212의 기준 10%%)" % [parry_totals[0], parry_totals[1], parry_totals[0] / maxf(parry_totals[1], 0.001) * 100.0])
	var cfg := Bot.first_blood_cfg()
	cfg["meet_fn"] = _start_meet
	var met: DuelCore = _f._play(opponent, cfg, _f._never(), 60.0)
	var met_totals := _stop_totals(met.record)
	print("  INFO 멈칫 합 멧돼지(맞받는 봇): %.2f초 / 판 %.1f초 = %.1f%%" % [met_totals[0], met_totals[1], met_totals[0] / maxf(met_totals[1], 0.001) * 100.0])
	_expect(errs, parry.events.size() > 0 and met.record.events.size() > 0, "[바] 멈칫을 잴 판의 이벤트가 비었다")


# ================================================================ T183 표시와 연습 화면

func t183_marks_and_practice() -> String:
	var errs: Array[String] = []
	var boar := load(BOAR_PATH) as OpponentData
	if boar == null:
		return "opponent_09.tres가 로드되지 않는다"
	_t183_marks(errs, boar)
	_t183_scene_order(errs, boar)
	_t183_practice(errs, boar)
	_t183_help(errs, boar)
	_t183_heavy(errs, boar)
	_t183_texts(errs, boar)
	_free_scene()
	_free_select()
	return _ok(errs)


func _tell_core(opp: OpponentData, route: AttackData) -> DuelCore:
	return _f._play(_f._drill_opp(opp, _f._solo(route)), {}, _f._stop_first_tell(), 30.0)


## ① 1단 돌진의 예비: 칸 (가운데, 중단) · 시작에는 live 거짓 · 고리의 열쇠 · 첫 줄 · 귀띔은 비었다.
func _t183_marks(errs: Array[String], boar: OpponentData) -> void:
	var core := _tell_core(boar, _the_root(boar, 0))
	var marks := MeetMarks.meet_marks_of(core)
	_expect(errs, not marks.is_empty() and marks["cell"] == Vector2i(C, MID) and not bool(marks["live"]), "[①] 1단 돌진의 meet_marks_of %s (기대 칸 (가운데, 중단) · live 거짓)" % str(marks))
	_expect(errs, OpponentView.pattern_marks(core.brain, core.time).is_empty(), "[①] 단발 돌진에 번호 고리가 선다")
	var parts := OpponentView.tell_texts(core, false)
	_expect(errs, parts[0] == "돌진 · 가운데 중단" and parts[1] == "", "[①] 1단 돌진의 상태 글 %s (기대 '돌진 · 가운데 중단' · 귀띔 빈 글)" % str(parts))
	# 이어지는 길(2단 돌진 → 왼중)의 고리는 꼴 없는 번호 고리 그대로다.
	var chain_route: AttackData = null
	for route in _f._routes(_the_root(boar, 1)):
		if route.chain.size() == 1 and (route.chain[0] as AttackData).direction == DT.Direction.LEFT:
			chain_route = route
	if chain_route == null:
		errs.append("[①] 2단에 돌진 → 왼쪽 중단의 길이 없다")
		return
	var chain_core := _tell_core(boar, chain_route)
	var chain_marks := OpponentView.pattern_marks(chain_core.brain, chain_core.time)
	_expect(errs, chain_marks.size() == 2, "[①] 2타 길의 고리 %d개 (기대 2)" % chain_marks.size())
	for mark in chain_marks:
		var keys: Array[String] = []
		for key in mark.keys():
			keys.append(str(key))
		keys.sort()
		_expect(errs, ",".join(keys) == "number,pos,role,time", "[①] 고리의 열쇠 %s (기대 number,pos,role,time)" % ",".join(keys))
	var chain_parts := OpponentView.tell_texts(chain_core, false)
	_expect(errs, chain_parts[0] == "돌진 (1/2) · 가운데 중단" and chain_parts[1] == "", "[①] 2타 길의 상태 글 %s" % str(chain_parts))
	var chain_meet := MeetMarks.meet_marks_of(chain_core)
	_expect(errs, not chain_meet.is_empty() and chain_meet["cell"] == Vector2i(C, MID), "[①] 2타 길의 첫 타격에 과녁 틀이 없다")


func _spawn(opp: OpponentData) -> Node:
	_free_scene()
	var weapon := (load(WEAPON_PATH) as WeaponData).duplicate() as WeaponData
	weapon.close_bind_time = 0.0
	var duel: Node = (load(Session.DUEL_PATH) as PackedScene).instantiate()
	duel.set("practice_opponent", opp)
	duel.set("test_weapon", weapon)
	duel.set("mouse_aim_enabled", false)
	duel.set("rng_seed", 1)
	_tree.root.add_child(duel)
	duel.set_process(false)
	duel.set_physics_process(false)
	_scene = duel
	return duel


## ② DuelScene의 자식 차례: OpponentView → CoverMarks → MeetMarks, HUD보다 앞이다.
func _t183_scene_order(errs: Array[String], boar: OpponentData) -> void:
	var duel := _spawn(boar)
	var view := duel.get_node_or_null(^"OpponentView")
	var cover := duel.get_node_or_null(^"CoverMarks")
	var meet := duel.get_node_or_null(^"MeetMarks")
	var hud := duel.get_node_or_null(^"HUD")
	if view == null or cover == null or meet == null or hud == null:
		errs.append("[②] OpponentView %s · CoverMarks %s · MeetMarks %s · HUD %s" % [str(view != null), str(cover != null), str(meet != null), str(hud != null)])
	else:
		_expect(errs, cover.get_index() == view.get_index() + 1 and meet.get_index() == cover.get_index() + 1 and meet.get_index() < hud.get_index(),
			"[②] 자식 차례 OpponentView %d · CoverMarks %d · MeetMarks %d · HUD %d" % [view.get_index(), cover.get_index(), meet.get_index(), hud.get_index()])
	_free_scene()


## ③ 연습 화면: 아홉째가 둘째 쪽에 선다. 머리 줄 · 단 고르기 넷 · 패턴 버튼 하나 · 막는 법의 줄(단마다).
func _t183_practice(errs: Array[String], boar: OpponentData) -> void:
	var trials := SelectScript.load_trials()
	var index := -1
	for i in trials.size():
		if trials[i].resource_path == BOAR_PATH:
			index = i
	if index < 0:
		errs.append("[③] load_trials()에 멧돼지가 없다")
		return
	_expect(errs, index == 8 and index >= SelectScript.LIST_ROWS, "[③] 멧돼지 %d번째 칸 (기대 아홉째 — 둘째 쪽)" % (index + 1))
	var entries := trials.size() + (1 if not SelectScript.load_spare_attacks().is_empty() else 0)
	var page_total := maxi(ceili(float(entries) / SelectScript.LIST_ROWS), 1)
	var want_picked := "%d/%d" % [floori(float(index) / SelectScript.LIST_ROWS) + 1, page_total]
	var want_rows := clampi(entries - SelectScript.LIST_ROWS, 0, SelectScript.LIST_ROWS)
	_f._reset_statics()
	_select = (load(Session.SELECT_PATH) as PackedScene).instantiate()
	_tree.root.add_child(_select)
	_select.call("pick_opponent", index)
	var page := _select.find_child("OpponentPage", true, false) as Label
	_expect(errs, page != null and page.text == want_picked, "[③] 아홉째를 고른 뒤의 쪽 글 '%s' (기대 %s)" % [("없음" if page == null else page.text), want_picked])
	var rows := _select.find_children("OpponentPick*", "Button", true, false).size()
	_expect(errs, rows == want_rows, "[③] 둘째 쪽의 상대 줄 %d개 (기대 %d)" % [rows, want_rows])
	var head := _select.find_child("TrialHead", true, false)
	var head_texts: Array[String] = []
	if head != null:
		for label in head.find_children("*", "Label", true, false):
			head_texts.append((label as Label).text)
	_expect(errs, head_texts.has("멧돼지") and head_texts.has(STYLE_NAME), "[③] TrialHead의 글 %s에 '멧돼지'와 '돌진'이 없다" % str(head_texts))
	var pick := _select.find_child("StyleTierPick", true, false) as OptionButton
	_expect(errs, pick != null and pick.item_count == 4, "[③] StyleTierPick의 항목 %s (기대 4)" % ("없음" if pick == null else str(pick.item_count)))
	if pick == null:
		return
	for k in 4:
		pick.item_selected.emit(k)
		_check_drill_and_help(errs, "%d단" % (k + 1), boar.at_tier(k))


func _check_drill_and_help(errs: Array[String], label: String, tiered: OpponentData) -> void:
	var drills := _select.find_children("PatternDrill*", "Button", true, false)
	if drills.size() != 1:
		errs.append("[③ %s] PatternDrill %d개 (기대 1)" % [label, drills.size()])
	elif (drills[0] as Button).text != STYLE_NAME:
		errs.append("[③ %s] PatternDrill의 글 '%s' (기대 '%s')" % [label, (drills[0] as Button).text, STYLE_NAME])
	_expect(errs, _select.find_child("SlashDrill", true, false) == null, "[③ %s] 멧돼지에게 SlashDrill이 있다" % label)
	var help_node := _select.find_child("PatternHelp", true, false) as Label
	if help_node == null:
		errs.append("[③ %s] PatternHelp가 없다" % label)
		return
	var text := help_node.text
	var has_meet: bool = text.contains(DuelHud.HELP_MEET.trim_prefix(" · ")) or text.contains(DuelHud.HELP_MEET_SHORT)
	_expect(errs, has_meet, "[③ %s] 막는 법에 맞받음의 줄이 없다" % label)
	_expect(errs, _f._help_has(text, DuelHud.HELP_HEIGHT), "[③ %s] 막는 법에 높이의 줄이 없다" % label)
	var others := {
		"휩쓸기": DuelHud.HELP_SWEEP, "뛰어들기": DuelHud.HELP_DIVE, "헛손질": DuelHud.HELP_FEINT,
		"빠지기": DuelHud.HELP_WITHDRAW.get_slice("%", 0), "송곳": DuelHud.HELP_COVER, "엇박": DuelHud.HELP_BEAT,
	}
	for kind: String in others:
		_expect(errs, not _f._help_has(text, others[kind]), "[③ %s] 막는 법에 %s의 줄이 있다" % [label, kind])
	var lines := SelectScript.help_lines(SelectScript.help_text(tiered, tiered.attacks))
	_expect(errs, lines <= SelectScript.HELP_LINES, "[③ %s] 막는 법이 %d줄 (한도 %d)" % [label, lines, SelectScript.HELP_LINES])


## ③ 결투 중 도움말: HELP_MEET가 멧돼지의 단마다에만 있다. ⑤ 멧돼지의 도움말 글에 "칼 든"이 없다.
func _t183_help(errs: Array[String], boar: OpponentData) -> void:
	for k in boar.tier_count():
		var text := DuelHud.help_text(boar.at_tier(k))
		_expect(errs, text.contains(DuelHud.HELP_MEET), "[③] 멧돼지 %d단의 결투 중 도움말에 HELP_MEET가 없다" % (k + 1))
		_expect(errs, not text.contains("칼 든"), "[⑤] 멧돼지 %d단의 도움말에 '칼 든'이 있다" % (k + 1))
	for path in Meet.HUMAN_PATHS:
		var human := load(path) as OpponentData
		for k in [0, human.tier_count() - 1]:
			_expect(errs, not DuelHud.help_text(human.at_tier(k)).contains(DuelHud.HELP_MEET), "[③] %s %d단의 도움말에 맞받음의 줄이 있다" % [human.display_name, k + 1])


## 옛 heavy_parts의 셈(결정 1023 전): 사람의 표를 그대로 쓴다.
func _old_heavy_parts(opponent: OpponentData, has_hat: bool) -> Dictionary:
	var out := {}
	var order := [DT.Part.HEAD, DT.Part.HAT, DT.Part.TORSO, DT.Part.SWORD_ARM, DT.Part.SWORD_HAND, DT.Part.LEGS]
	for part: int in order:
		if part == (DT.Part.SWORD_HAND if has_hat else DT.Part.HAT):
			continue
		var cells := opponent.graze_cells(part)
		if cells >= 2:
			if not out.has(cells):
				out[cells] = []
			(out[cells] as Array).append(DT.PART_NAMES[part])
	return out


## ④ heavy_parts(멧돼지)에 칼 든 팔 · 손이 없고 머리가 있다. 사람 여덟 × 모자 둘은 옛 셈과 같다.
func _t183_heavy(errs: Array[String], boar: OpponentData) -> void:
	for has_hat in [false, true]:
		var names: Array[String] = []
		for cells: int in DuelHud.heavy_parts(boar, has_hat):
			for part_name: String in DuelHud.heavy_parts(boar, has_hat)[cells]:
				names.append(part_name)
		_expect(errs, names.has("머리") and not names.has("칼 든 팔") and not names.has("칼 든 손"),
			"[④] 멧돼지의 2칸 부위 %s (모자 %s — 기대 머리가 있고 칼 든 팔 · 손이 없다)" % [str(names), str(has_hat)])
	for path in Meet.HUMAN_PATHS:
		var human := load(path) as OpponentData
		for has_hat in [false, true]:
			var now := str(DuelHud.heavy_parts(human, has_hat))
			var old := str(_old_heavy_parts(human, has_hat))
			_expect(errs, now == old, "[④] %s(모자 %s)의 heavy_parts %s (옛 셈 %s)" % [human.display_name, str(has_hat), now, old])


## 옛 귀띔의 셈(결정 1016 전): 세는 말 → 휩쓸기 → 뛰어들기 → 올려 막기.
func _old_hint(core: DuelCore, dive_from_close: bool) -> String:
	var brain := core.brain
	var atk := brain.current_attack
	var hints := PackedStringArray()
	if brain.pattern_root != null and brain.pattern_root.tell_hint != "":
		hints.append(brain.pattern_root.tell_hint)
	if brain.is_sweep():
		hints.append("쥐고 끌어라")
	if atk.dive:
		hints.append("막아라" if dive_from_close else "멀리 물러서거나 막아라")
	if brain.step_index == 0 and atk.needs_raised_guard and core.player_state == DT.PlayerState.GUARD:
		hints.append("막기를 뗐다 다시 올려라" if core.would_brace_now() else "받아낼 준비")
	return " · ".join(hints)


## 첫 예비 동작이 시작된 틱까지 흘린다(들어간 걸음이 끝난 뒤).
func _advance_to_tell(duel: Node) -> bool:
	var core: DuelCore = duel.get("core")
	core.step(1)
	var guard := 0
	while core.brain.state != DT.OpponentState.TELL and guard < 900 and not core.ended:
		duel.call("advance", DELTA)
		guard += 1
	return core.brain.state == DT.OpponentState.TELL


func _label(duel: Node, label_name: String) -> Label:
	return duel.get_node("OpponentView/%s" % label_name) as Label


## ⑥ 글 셋: 결투 씬을 붙이고 틱마다 StateLabel · StateHint의 text와 visible을 읽는다.
func _t183_texts(errs: Array[String], boar: OpponentData) -> void:
	_t183_early_and_live(errs, boar, true)
	_t183_early_and_live(errs, boar, false)
	_t183_steps(errs, boar)
	_t183_after_meet(errs, boar)
	_t183_humans(errs)


## ㉠ 이른 찌름을 누른 틱부터 내 회수가 끝나기 전까지 "이르다" ㉡ 그 뒤 창이 열린 동안 "찔러 맞받아라" ㉢ 창 앞과 창이 닫힌 뒤는 숨음.
## press가 거짓이면 누르지 않는 판(창 앞 · 안 · 뒤만 본다).
func _t183_early_and_live(errs: Array[String], boar: OpponentData, press: bool) -> void:
	var label := "누름" if press else "안 누름"
	var duel := _spawn(_f._drill_opp(boar, _f._solo(_the_root(boar, 0))))
	var core: DuelCore = duel.get("core")
	if not _advance_to_tell(duel):
		errs.append("[⑥ %s] 첫 예비 동작이 오지 않았다" % label)
		return
	var start := core.brain.state_start
	var margin := EDGE_TICKS * DELTA
	var weapon_windup := core.attack_windup(C, MID)
	var closes := ROOT_TELL - weapon_windup
	core.set_aim(C, MID)
	core.set_guard(true)
	var pressed := false
	var early_ticks := 0
	var live_ticks := 0
	var hidden_ticks := 0
	var bad := 0
	var guard := 0
	while guard < 200:
		duel.call("advance", DELTA)
		guard += 1
		if core.brain.state != DT.OpponentState.TELL:
			break
		var t := core.time - start
		var hint := _label(duel, "StateHint")
		var state := _label(duel, "StateLabel")
		var attacking := core.player_state == DT.PlayerState.WINDUP or core.player_state == DT.PlayerState.RECOVER
		if pressed and attacking:
			early_ticks += 1
			if not hint.visible or hint.text != "이르다" or state.text != "돌진 · 가운데 중단":
				bad += 1
		elif t >= MEET_AFTER + margin and t < closes - margin:
			live_ticks += 1
			if not hint.visible or hint.text != "찔러 맞받아라" or state.text != "돌진 · 가운데 중단":
				bad += 1
		elif t < MEET_AFTER - margin or t >= closes + margin:
			hidden_ticks += 1
			if hint.visible or hint.text != "":
				bad += 1
		if press and not pressed and t >= 0.05:
			core.press_attack()
			pressed = true
			_expect(errs, core.attack_meet == DuelCore.MEET_EARLY, "[⑥ %s] 시작 + 0.05초의 찌름이 이르다가 아니다 (%d)" % [label, core.attack_meet])
	_expect(errs, bad == 0, "[⑥ %s] 글이 어긋난 틱 %d개 (㉠ 이르다 · ㉡ 찔러 맞받아라 · ㉢ 숨음)" % [label, bad])
	_expect(errs, live_ticks >= 10 and hidden_ticks >= 5, "[⑥ %s] ㉡ %d틱 · ㉢ %d틱 (기대 10 · 5 이상)" % [label, live_ticks, hidden_ticks])
	if press:
		_expect(errs, early_ticks >= 20, "[⑥ 누름] ㉠ 이른 찌름의 예비 · 회수 %d틱 (기대 20 이상)" % early_ticks)
	else:
		_expect(errs, early_ticks == 0, "[⑥ 안 누름] 누르지 않았는데 이르다가 %d틱 선다" % early_ticks)
	_free_scene()


## ㉣ 4단 ⓓ의 걸음(둘째 · 셋째 타격의 예비): 귀띔이 숨어 있다.
func _t183_steps(errs: Array[String], boar: OpponentData) -> void:
	var route_d: AttackData = null
	for route in _f._routes(_the_root(boar, 3)):
		if route.chain.size() == 2 and (route.chain[0] as AttackData).direction == DT.Direction.LEFT and (route.chain[0] as AttackData).heights[0] == DT.Height.LOW:
			route_d = route
	if route_d == null:
		errs.append("[⑥ ㉣] 4단에 돌진 → 왼하 → 오중의 길이 없다")
		return
	var duel := _spawn(_f._drill_opp(boar.at_tier(3), _f._solo(route_d)))
	var core: DuelCore = duel.get("core")
	var bot := Bot.new(core, {})
	if not _advance_to_tell(duel):
		errs.append("[⑥ ㉣] 첫 예비 동작이 오지 않았다")
		return
	var step_ticks := 0
	var shown := 0
	var guard := 0
	while guard < 900 and core.record.of_type(DuelRecord.STRIKE).size() < 3 and not core.ended:
		duel.call("advance", DELTA)
		bot.update()
		guard += 1
		if core.brain.state == DT.OpponentState.TELL and core.brain.step_index >= 1:
			step_ticks += 1
			var hint := _label(duel, "StateHint")
			if hint.visible or hint.text != "":
				shown += 1
	_expect(errs, step_ticks >= 20, "[⑥ ㉣] 걸음의 예비 동작 틱 %d개 (기대 20 이상)" % step_ticks)
	_expect(errs, shown == 0, "[⑥ ㉣] 걸음의 예비 동작에 귀띔이 선 틱 %d개 (기대 0)" % shown)
	_free_scene()


## ㉤ 맞받은 뒤 0.3초의 틱들(델타를 주는 갱신): 상대가 대기이고 첫 줄이 "맞받았다"다.
func _t183_after_meet(errs: Array[String], boar: OpponentData) -> void:
	var duel := _spawn(_f._drill_opp(boar, _f._solo(_the_root(boar, 0))))
	var core: DuelCore = duel.get("core")
	if not _advance_to_tell(duel):
		errs.append("[⑥ ㉤] 첫 예비 동작이 오지 않았다")
		return
	var start := core.brain.state_start
	core.set_aim(C, MID)
	var guard := 0
	while core.time < start + 0.3 and guard < 100:
		duel.call("advance", DELTA)
		guard += 1
	core.press_attack()
	guard = 0
	while core.record.of_type(DuelRecord.ATTACK).is_empty() and guard < 100:
		duel.call("advance", DELTA)
		guard += 1
	var attacks := core.record.of_type(DuelRecord.ATTACK)
	if attacks.is_empty() or attacks[0].get("meet", &"") != &"hit":
		errs.append("[⑥ ㉤] 시작 + 0.3초의 찌름이 맞받지 못했다")
		_free_scene()
		return
	var matched := 0
	for i in 18:
		duel.call("advance", DELTA)
		duel.call("_update_views", DELTA)
		if core.brain.state == DT.OpponentState.IDLE and _label(duel, "StateLabel").text == "맞받았다":
			matched += 1
	_expect(errs, matched == 18, "[⑥ ㉤] 맞받은 뒤 0.3초 가운데 상대가 대기이고 첫 줄이 '맞받았다'인 틱 %d개 (기대 18)" % matched)
	_free_scene()


## ㉥ 사람 여덟의 1단 고유 검술 한 번씩: 예비 동작의 귀띔이 옛 셈과 같다.
func _t183_humans(errs: Array[String]) -> void:
	for path in Meet.HUMAN_PATHS:
		var human := load(path) as OpponentData
		var roots: Array[AttackData] = _f._signature_roots(human.attacks)
		if roots.is_empty():
			errs.append("[⑥ ㉥] %s의 1단에 고유 검술이 없다" % human.display_name)
			continue
		var core := _tell_core(human, roots[0])
		for from_close in [false, true]:
			var now := OpponentView.tell_texts(core, from_close)[1]
			var old := _old_hint(core, from_close)
			_expect(errs, now == old, "[⑥ ㉥] %s의 귀띔 '%s' (옛 셈 '%s' · 밀착에서 시작 %s)" % [human.display_name, now, old, str(from_close)])
