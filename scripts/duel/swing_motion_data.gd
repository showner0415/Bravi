class_name SwingMotionData
extends Resource
## 휘두름의 값(계획 R02c 결정 992). 상대 데이터에 칸을 더하지 않으려고 따로 둔다: 골든의 data_sha 밖이다.

@export var thrust: SwingStyle
@export var cut: SwingStyle
@export var big: SwingStyle
## 그림 데이터의 파일 이름(예: "bartolo_art.tres") -> {갈래: SwingStyle}. 있는 갈래만 덮어쓴다.
@export var by_art := {}

@export_group("궤적")
@export var trail_span := 0.09
@export var trail_fade := 0.12
## 머리 굵기(화면 px). 꼬리는 trail_tail_width다.
@export var trail_width := 8.0
@export var trail_width_big := 14.0
@export var trail_tail_width := 2.0
@export var trail_head_alpha := 0.9
@export var trail_steps := 16
@export var trail_feint_alpha := 0.5
@export var trail_dashes := 6
## 궤적의 머리 쪽을 맞은 칸으로 끌어당기는 정도(0~1, 0 = 끔).
@export var trail_cell_pull := 0.0
## trail_line 갈래의 선의 최소 길이(화면 px, 간격과 무관).
@export var trail_line_min := 60.0


## 갈래(SwingMotion.THRUST 등)의 휘두름. null이면 지금의 곡선이다.
func style_for(kind: StringName, art_name: String) -> SwingStyle:
	var over: Variant = by_art.get(art_name, null)
	if over is Dictionary and (over as Dictionary).get(kind, null) is SwingStyle:
		return (over as Dictionary)[kind]
	match kind:
		SwingMotion.THRUST:
			return thrust
		SwingMotion.CUT:
			return cut
		SwingMotion.BIG:
			return big
	return null
