class_name StageMotionData
extends Resource
## G11 7452: 무대 하나의 빛 · 먼지 · 물결 · 안개 값. 처음 값은 모두 층 없음(0)이고 무대 파일마다 채운다.

## 640x360, R = 빛 자리 · G = 물 · B = 안개 자리(0~255 부드러운 가장자리).
@export var mask: Texture2D
## 초 — 모든 층이 들어오는 시간.
@export var fade_in := 1.5
@export_group("빛 일렁임")
## 알파의 상한 = 밝기 변화의 비.
@export var light_amp := 0.0
@export var light_color := Color(1.0, 0.82, 0.55)
## 박자(Hz).
@export var light_hz_a := 0.4
## 박자(Hz).
@export var light_hz_b := 1.1
## a의 몫.
@export var light_mix := 0.6
@export_group("먼지")
## 씨 수(40 이하).
@export var dust_count := 0
## 화면 px — 씨를 뿌리는 상자.
@export var dust_box := Rect2()
@export var dust_alpha := 0.0
@export var dust_size_px := 2.0
## 초당 오름(px).
@export var dust_rise_px := 6.0
## 흔들림 폭(px).
@export var dust_sway_px := 10.0
## 흔들림 박자(Hz).
@export var dust_sway_hz := 0.15
@export var dust_color := Color(0.42, 0.31, 0.2)
@export_group("물결 반짝임")
## 씨 수(40 이하).
@export var glint_count := 0
## 화면 px — 씨를 뿌리는 상자.
@export var glint_box := Rect2()
@export var glint_alpha := 0.0
## 가로 짧은 획의 길이(px).
@export var glint_len_px := 12.0
## 박자(Hz).
@export var glint_hz := 0.5
@export var glint_color := Color(0.85, 0.85, 0.8)
@export_group("안개 띠")
@export var mist_alpha := 0.0
@export var mist_color := Color(0.29, 0.33, 0.38)
## 띠의 가로 물결 길이(px).
@export var mist_wave_px := 320.0
## 초당 가로 흐름(px).
@export var mist_drift_px := 20.0
@export_group("물체")
## 물체를 오려 낸 바탕(원 해상도). props가 비면 안 쓴다.
@export var base: Texture2D
@export var props: Array[StagePropData] = []
