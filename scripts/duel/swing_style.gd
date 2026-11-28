class_name SwingStyle
extends Resource
## 갈래 하나의 휘두름(계획 R02c 결정 994). 값은 전부 임시다.

## (u', 팔의 진행, 손목의 진행). u'는 ease_power를 건 시간이다. 처음 (0,0,0)과 끝 (1,1,1)은 적지 않아도 선다. 음수 진행 = 당김.
@export var keys := PackedVector3Array()
@export var ease_power := 2.0
## 손에 대한 칼의 각을 짧은 쪽(±180° 안)으로 섞는다. 거짓이면 화면 각을 곧게 섞는다.
@export var wrist_short := true
## 타격 포즈의 팔 그림으로 바꾸는 u. 1 이상이면 국면의 경계에서 바꾼다(지금 꼴).
@export var art_switch_at := 1.0
## 휘두름 가운데서 가장 크고 처음·끝에서 0인 몸 기울기와 어깨 옮김(sin(πu) 꼴).
@export var lean_add := 0.0
@export var shoulder_add := Vector2.ZERO
## 이 갈래의 궤적 끌어당김. 음수면 SwingMotionData의 전체 값을 쓴다.
@export var trail_cell_pull := -1.0
## 궤적을 칼끝의 길이 아니라 시작 칼끝에서 맞는 칸으로 뻗는 곧은 선으로 그린다. 찌르기는 화면 쪽으로 와서 칼끝의 화면 자리가 길이 아니다.
@export var trail_line := false
