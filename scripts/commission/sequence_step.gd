class_name SequenceStep
extends Resource
## 차례 조건의 한 단계(계획 R08b, 결정 5011).

@export var part: DuelTypes.Part = DuelTypes.Part.TORSO
## 거짓이면 스침이나 유효타가 이 단계를 채운다(결정 5012).
@export var need_hit := false
