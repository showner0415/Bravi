class_name ExtraOrder
extends Resource
## 의뢰인이 내미는 덤 주문 하나 — 맡으면 덧조건이 얹히고 팁 상한이 오른다(R10b 5238, 사용자 5225).

@export var modifier: CommissionCondition
@export var tip_bonus := 0
@export var ask_line := ""
@export var done_line := ""
@export var missed_line := ""
