class_name AmbientMotion
extends RefCounted
## G08 7401: 인물 · 배경의 움직임이 열렸는가와 파형. 상태 없는 static이고 시계는 두지 않는다(7402 — 시계는 움직임 노드(ClientMotion · RoomMotion)의 누적뿐).

const DATA_PATH := "res://data/ambient_motion.tres"

## 녹화 도구와 시험만 참으로 놓고 끝에 되돌린다. Settings.window_locked는 건드리지 않는다(7397).
static var force_unlocked := false
## 시험만 바꾼다(T865 — 데이터가 없을 때 아무것도 안 붙는지).
static var data_path := DATA_PATH


## 잠기지 않았고(칸이 없거나 참이면 잠김) 움직임이 켜져 있을 때만 참.
static func is_open(settings: Object) -> bool:
	if settings == null:
		return false
	var locked: bool = not force_unlocked and settings.get("window_locked") != false
	return not locked and settings.get("motion_on") == true


static func on() -> bool:
	var loop: MainLoop = Engine.get_main_loop()
	if loop is SceneTree:
		return is_open((loop as SceneTree).root.get_node_or_null(^"Settings"))
	return false


static func data() -> AmbientMotionData:
	if not ResourceLoader.exists(data_path):
		return null
	return load(data_path) as AmbientMotionData


## 0~1, 시작 기울기 0(붙는 순간 튀지 않게).
static func breath(t: float, period: float) -> float:
	if t <= 0.0 or period <= 0.0:
		return 0.0
	return 0.5 - 0.5 * cos(TAU * t / period)


## 서기 · 까딱임 한 번(0 → 1 → 0).
static func bump(t: float, length: float) -> float:
	if t <= 0.0 or t >= length:
		return 0.0
	return sin(PI * t / length)
