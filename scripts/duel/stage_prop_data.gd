class_name StagePropData
extends Resource
## G12 7470: 무대 물체 하나(오린 장 + 걸린 축 + 흔들림 박자). swing_deg 0이면 안 움직인다.

## 원 해상도의 오린 장(바탕에서 이 자리를 메운 만큼 알파 255).
@export var texture: Texture2D
## 원 px — 장의 왼쪽 위가 바탕에서 놓이는 자리(3의 배수).
@export var origin_px := Vector2i.ZERO
## 원 px — 걸린 축(회전 중심, 바탕 좌표).
@export var pivot_px := Vector2.ZERO
## 도 — 최대 흔들림 각.
@export var swing_deg := 0.0
## 박자(Hz).
@export var hz_a := 0.45
## 박자(Hz).
@export var hz_b := 0.8
## a의 몫.
@export var mix := 0.7
