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
@export_group("깜빡임")
## 초 — 감은 눈 장이 떠 있는 시간.
@export var blink_time := 0.12
## 초 — 붙은 뒤 첫 감음까지의 창.
@export var blink_first_min := 0.8
@export var blink_first_max := 1.8
## 초 — 감음과 감음 사이 간격의 창.
@export var blink_every_min := 2.5
@export var blink_every_max := 6.0
@export_group("방의 빛")
## 화면 px — 왼쪽 벽 끝(작업 0c). 웅덩이 상자는 1280x720으로 잘린다.
@export var room_light_center := Vector2(40, 450)
@export var room_light_radius := 240.0
@export var room_light_color := Color(1.0, 0.82, 0.55)
## 알파의 상한 = 밝기 변화의 비.
@export var room_light_amp := 0.03
@export var room_light_hz_a := 0.7
@export var room_light_hz_b := 1.7
## a의 몫.
@export var room_light_mix := 0.6
@export_group("먼지")
@export var dust_count := 28
@export var dust_alpha := 0.25
@export var dust_size_px := 2.0
## 초당 오름(px).
@export var dust_rise_px := 6.0
@export var dust_sway_px := 10.0
@export var dust_sway_hz := 0.15
@export var dust_fade_in := 1.5
## 벽이 밝은 크림색이라 빛 색 먼지는 안 보인다(작업 0c).
@export var dust_color := Color(0.42, 0.31, 0.2)
@export_group("짝")
## 주기의 비.
@export var partner_delay := 0.5
@export_group("상대 숨")
## 초 — 상대 그림이 주기를 안 정하면 이 값.
@export var opp_breath_period := 3.6
## 파츠 단위.
@export var opp_breath_shoulder_dy := 1.5
## 도.
@export var opp_breath_head_deg := 0.6
@export var opp_breath_sword_deg := 0.5
@export var opp_breath_arm_deg := 0.5
