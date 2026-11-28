class_name SwingStyle
extends Resource
## 갈래 하나의 휘두름(계획 R02c 결정 953). 값은 전부 임시다.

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
