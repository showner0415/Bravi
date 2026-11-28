extends RefCounted
## 색 도형 멧돼지의 빌더(계획 058 결정 982 · 983). 그림은 메모리 안의 Image다: 파일 · 애셋 · .import가 없다.
## 상대는 바르톨로의 사본이다(판정 값 그대로). 표본의 표 · 그림 · 포즈 · 공격 셋만 갈아 끼운다. 로드한 자원은 고치지 않는다.
## 치수는 982a의 뿌리 기준 범위의 가운데를 노린다: 머리 -271 · 리본 -370 · 몸통 -106 · 다리 +85(단위, 위가 음수).
## 머리 숙임은 머리의 꼴이 진다(PoseData에 머리를 옮기는 칸이 없다): 목이 위에 있고 머리가 그 아래에 매달린 꼴이다.

const DT := preload("res://scripts/duel/duel_types.gd")
const BASE_PATH := "res://data/opponents/opponent_01.tres"

## 표본의 표(T178과 같다): 칼 쪽 두 칸이 손 · 팔이 아니라 머리(리본) · 몸통이다.
const TABLE := [
	DT.Part.HEAD, DT.Part.HEAD, DT.Part.HEAD,
	DT.Part.TORSO, DT.Part.TORSO, DT.Part.TORSO,
	DT.Part.LEGS, DT.Part.LEGS, DT.Part.LEGS,
]
## 공격 목록의 자리.
const CHARGE := 0
const TUSK_LEFT := 1
const TUSK_RIGHT := 2
## 엄니 끝 점: 머리 노드의 지역 좌표(머리 아래 가운데). R-2 · R-3 · R-3'가 화면 좌표로 옮겨 잰다.
const TUSK_TIP := Vector2(0, 112)

## --write-art가 PNG를 쓰는 폴더(boar_art.tres의 경로와 같다).
const ART_DIR := "res://assets/art/opponents/boar/"
const EDGE :=Color(0.14, 0.10, 0.07)
const FUR := Color(0.45, 0.33, 0.23)
const FUR_DARK := Color(0.36, 0.27, 0.19)
const FUR_LIGHT := Color(0.52, 0.40, 0.29)
const SNOUT := Color(0.66, 0.55, 0.45)
const TUSK := Color(0.86, 0.83, 0.72)
const RIBBON := Color(0.78, 0.74, 0.64)


static func build() -> OpponentData:
	var base := load(BASE_PATH) as OpponentData
	var boar := base.duplicate() as OpponentData
	boar.display_name = "멧돼지(리그)"
	boar.aim_table = PackedInt32Array(TABLE)
	boar.art = _build_art()
	boar.idle_pose = _pose(0.0, 0.0, 0.0)
	boar.stagger_pose = _pose(0.0, 12.0, -5.0)
	boar.complacent_pose = _pose(0.0, 6.0, 3.0)
	var attacks: Array[AttackData] = [
		_charge(), _tusk(DT.Direction.LEFT, "엄니 왼", 20.0, 18.0), _tusk(DT.Direction.RIGHT, "엄니 오", -20.0, -18.0),
	]
	boar.attacks = attacks
	var habits: Array[HabitData] = []
	boar.habits = habits
	var tiers: Array[StyleTier] = []
	boar.tiers = tiers
	return boar


# 돌진: 가운데 중단(D4), 예비 1.1초, 앞다리를 들고 몸을 앞으로 기울인다. 막힘의 빈틈 같은 규칙은 058b가 정한다.
static func _charge() -> AttackData:
	var atk := AttackData.new()
	atk.attack_name = "돌진"
	atk.direction = DT.Direction.CENTER
	atk.tell_time = 1.1
	atk.recovery_time = 0.6
	atk.signature = true
	var heights: Array[int] = [DT.Height.MID]
	atk.heights = heights
	atk.tell_pose = _pose(32.0, 0.0, 7.0)
	atk.hold_arm_deg = 58.0
	atk.strike_pose = _pose(12.0, 0.0, 11.0)
	atk.recover_arm_deg = 0.0
	atk.pose_color = Color(0.62, 0.45, 0.25)
	return atk


# 엄니 단발: 기본, 예비 0.75초, 머리를 그쪽으로 기울인다(엄니 끝이 그쪽으로 간다).
# 타격 포즈의 머리 각은 18° 이하다: 타격에는 다가옴 x1.05가 겹쳐(opponent_view APPROACH_SCALE) 머리 중심이 멀리의 윗줄 경계로 올라간다(32°에서 여유 4.2px).
static func _tusk(direction: int, label: String, tell_head: float, strike_head: float) -> AttackData:
	var atk := AttackData.new()
	atk.attack_name = label
	atk.direction = direction
	atk.tell_time = 0.75
	atk.recovery_time = 0.6
	atk.tell_pose = _pose(0.0, tell_head, 0.0)
	atk.hold_arm_deg = 0.0
	atk.strike_pose = _pose(0.0, strike_head, 0.0)
	atk.recover_arm_deg = 0.0
	atk.pose_color = Color(0.9, 0.62, 0.12)
	return atk


static func _pose(arm: float, head: float, lean: float) -> PoseData:
	var pose := PoseData.new()
	pose.arm_deg = arm
	pose.head_deg = head
	pose.lean_deg = lean
	return pose


## 부위마다의 그림(파일 이름 = 열쇠 + ".png"). 빌더와 --write-art가 같은 그림을 쓴다(결정 1022).
static func images() -> Dictionary:
	return {
		"torso": _torso_image(),
		"legs": _legs_image(),
		"head": _head_image(FUR_LIGHT, SNOUT),
		"head_oops": _head_image(FUR, SNOUT.darkened(0.12)),
		"head_dizzy": _head_image(Color(0.5, 0.46, 0.42), Color(0.6, 0.58, 0.54)),
		"hat": _ribbon_image(),
		"arm": _arm_image(),
	}


static func _build_art() -> OpponentArt:
	var imgs := images()
	var art := OpponentArt.new()
	# 몸통: 뿌리 y -260 ~ +48(중심 -106). 다리: +45 ~ +125(중심 +85).
	art.torso = _part(imgs["torso"], Vector2(75, 260))
	art.legs = _part(imgs["legs"], Vector2(65, -45))
	# 머리: 목(-330)에서 아래로 매달린다. 머리 이미지의 가운데가 목 아래 59(뿌리 -271).
	art.neck = Vector2(0, -330)
	art.head = _part(imgs["head"], Vector2(60, -4))
	art.head_oops = _part(imgs["head_oops"], Vector2(60, -4))
	art.head_dizzy = _part(imgs["head_dizzy"], Vector2(60, -4))
	# 리본: 머리 위 40(뿌리 -370).
	art.hat_at = Vector2(0, -40)
	art.hat = _part(imgs["hat"], Vector2(45, 17))
	# 드는 앞다리: 가슴의 어깨에서 아래로 늘어진다. 손 · 칼 그림은 비운다(칼 없는 상대).
	art.shoulder = Vector2(-50, -110)
	art.arm = _part(imgs["arm"], Vector2(17, 0))
	return art


static func _part(img: Image, joint: Vector2) -> PartArt:
	var pa := PartArt.new()
	pa.texture = ImageTexture.create_from_image(img)
	pa.joint = joint
	pa.units_per_px = Vector2.ONE
	return pa


static func _torso_image() -> Image:
	var img := Image.create_empty(150, 308, false, Image.FORMAT_RGBA8)
	_blob(img, Rect2i(4, 30, 142, 270), FUR, true)
	_blob(img, Rect2i(50, 0, 50, 70), FUR_DARK, true)
	_blob(img, Rect2i(30, 120, 90, 120), FUR_LIGHT, true)
	return img


static func _legs_image() -> Image:
	var img := Image.create_empty(130, 80, false, Image.FORMAT_RGBA8)
	_blob(img, Rect2i(8, 0, 46, 80), FUR_DARK, false)
	_blob(img, Rect2i(76, 0, 46, 80), FUR_DARK, false)
	return img


static func _head_image(body: Color, snout: Color) -> Image:
	var img := Image.create_empty(120, 110, false, Image.FORMAT_RGBA8)
	_blob(img, Rect2i(6, 62, 18, 48), TUSK, true)
	_blob(img, Rect2i(96, 62, 18, 48), TUSK, true)
	_blob(img, Rect2i(4, 0, 112, 90), body, true)
	_blob(img, Rect2i(34, 52, 52, 48), snout, true)
	return img


static func _ribbon_image() -> Image:
	var img := Image.create_empty(90, 34, false, Image.FORMAT_RGBA8)
	_blob(img, Rect2i(0, 6, 90, 22), RIBBON, false)
	_blob(img, Rect2i(34, 0, 22, 34), RIBBON.darkened(0.15), false)
	return img


static func _arm_image() -> Image:
	var img := Image.create_empty(34, 150, false, Image.FORMAT_RGBA8)
	_blob(img, Rect2i(2, 0, 30, 150), FUR_LIGHT, false)
	_blob(img, Rect2i(2, 124, 30, 26), FUR_DARK, false)
	return img


## 단색 사각 또는 타원에 2px 짙은 테두리.
static func _blob(img: Image, r: Rect2i, fill: Color, ellipse: bool) -> void:
	var c := Vector2(r.position) + Vector2(r.size) * 0.5
	var rx := r.size.x * 0.5
	var ry := r.size.y * 0.5
	for y in range(maxi(r.position.y, 0), mini(r.end.y, img.get_height())):
		for x in range(maxi(r.position.x, 0), mini(r.end.x, img.get_width())):
			var inner := x >= r.position.x + 2 and x < r.end.x - 2 and y >= r.position.y + 2 and y < r.end.y - 2
			if ellipse:
				var dx := (x + 0.5 - c.x) / rx
				var dy := (y + 0.5 - c.y) / ry
				if dx * dx + dy * dy > 1.0:
					continue
				var ix := (x + 0.5 - c.x) / maxf(rx - 2.0, 1.0)
				var iy := (y + 0.5 - c.y) / maxf(ry - 2.0, 1.0)
				inner = ix * ix + iy * iy <= 1.0
			img.set_pixel(x, y, fill if inner else EDGE)
