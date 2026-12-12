class_name AmbientMotionData
extends Resource
## G08 7405: 손님의 숨 · 서기 · 까딱임 값. 처음 값은 임시이고 판 S-G8이 고친다.

@export_group("손님 숨")
@export var breath_period := 4.2
## 그림 높이의 비.
@export var breath_stretch := 0.008
## 머리 오름 상한(그림 자리의 px).
@export var breath_head_px := 3.0
## 카운터에 가린 줄(그림 UV).
@export var breath_axis_y := 0.93
## 이 위는 통째로 오른다(그림 UV).
@export var breath_chest_top_y := 0.32
@export_group("서기")
@export var settle_time := 0.35
@export var settle_px := 4.0
@export_group("까딱임")
@export var nod_time := 0.4
@export var nod_every := 1.8
@export var nod_deg := 1.5
@export_group("짝")
## 주기의 비.
@export var partner_delay := 0.5
