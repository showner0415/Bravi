class_name MeetMarks
extends Node2D
## 맞받음의 표지(계획 058b 결정 1016): 맞받을 칸의 네 모서리에 안쪽으로 꺾인 꺾쇠 넷(과녁 틀).
## 예비 동작이 시작될 때 점선(이르다), 창이 열리면 실선과 쐐기(찔러라), 창이 닫히면 사라진다. 모양은 정적 함수 meet_marks_of 하나로 정한다.

const MEET_COLOR := Color(0.90, 0.84, 0.66)
const MEET_EDGE := Color(0.20, 0.12, 0.08)
const MEET_EARLY_WIDTH := 3.0
const MEET_EARLY_ALPHA := 0.55
const MEET_LIVE_WIDTH := 5.0
const MEET_LIVE_ALPHA := 0.95
## 칸 가장자리에서 틀을 들여 놓는 폭(칸 테두리의 노랑은 4px 안이라 겹치지 않는다).
const MEET_INSET := 14.0
const MEET_ARM := 30.0
const MEET_WEDGE := 11.0
const MEET_DASH := 6.0

var core: DuelCore


## {"cell": Vector2i(방향, 높이), "live": bool}. 맞받을 창이 없으면 빈 사전이다.
static func meet_marks_of(p_core: DuelCore) -> Dictionary:
	if p_core == null or p_core.ended:
		return {}
	var window := p_core.meet_window()
	if window == DuelCore.MEET_NONE:
		return {}
	return {"cell": p_core.meet_cell(), "live": window == DuelCore.MEET_LIVE}


func _draw() -> void:
	var marks := meet_marks_of(core)
	if marks.is_empty():
		return
	var size := get_viewport_rect().size
	var cell: Vector2i = marks["cell"]
	var live: bool = marks["live"]
	var rect := Rect2(Vector2(size.x / 3.0 * cell.x, size.y / 3.0 * cell.y), size / 3.0).grow(-MEET_INSET)
	var width := MEET_LIVE_WIDTH if live else MEET_EARLY_WIDTH
	var alpha := MEET_LIVE_ALPHA if live else MEET_EARLY_ALPHA
	for corner in 4:
		var sx := 1.0 if corner % 2 == 0 else -1.0
		var sy := 1.0 if corner < 2 else -1.0
		var origin := Vector2(rect.position.x if sx > 0.0 else rect.end.x, rect.position.y if sy > 0.0 else rect.end.y)
		var ends := [origin + Vector2(sx * MEET_ARM, 0.0), origin + Vector2(0.0, sy * MEET_ARM)]
		for end: Vector2 in ends:
			_draw_arm(origin, end, width, alpha, live)
		if live:
			_draw_wedge(origin, Vector2(sx, sy))


func _draw_arm(from: Vector2, to: Vector2, width: float, alpha: float, live: bool) -> void:
	var edge := Color(MEET_EDGE, alpha)
	var color := Color(MEET_COLOR, alpha)
	if live:
		draw_line(from, to, edge, width + 3.0)
		draw_line(from, to, color, width)
	else:
		draw_dashed_line(from, to, edge, width + 2.0, MEET_DASH)
		draw_dashed_line(from, to, color, width, MEET_DASH)


## 모서리에서 칸 안쪽을 가리키는 작은 쐐기.
func _draw_wedge(origin: Vector2, inward: Vector2) -> void:
	var tip := origin + inward * (MEET_ARM * 0.5 + MEET_WEDGE)
	var base := origin + inward * (MEET_ARM * 0.5)
	var side := Vector2(-inward.y, inward.x).normalized() * MEET_WEDGE * 0.5
	var points := PackedVector2Array([base + side, base - side, tip])
	draw_colored_polygon(points, MEET_COLOR)
	draw_polyline(PackedVector2Array([points[0], points[1], points[2], points[0]]), MEET_EDGE, 2.0)
