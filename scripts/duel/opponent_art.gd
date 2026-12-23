class_name OpponentArt
extends Resource
## 상대 한 명의 그림: 파츠 열 장과 관절 자리(결정 256). 비어 있는 파츠는 그리지 않는다.

@export_group("파츠")
@export var legs: PartArt
@export var torso: PartArt
## 머리 셋: 대기·예비 동작·방심·피하기 / 회수 / 무너짐(결정 260).
@export var head: PartArt
@export var head_oops: PartArt
@export var head_dizzy: PartArt
@export var hat: PartArt
## 깃털은 모자 원점에 오프셋 없이 둔다. 관절은 그림 밖의 피벗이다(MANIFEST).
@export var feather: PartArt
@export var arm: PartArt
@export var hand: PartArt
@export var sword: PartArt

@export_group("따로 그린 팔")
## 포즈의 arm_art가 이 가운데 하나를 가리키면 보통 팔 대신 그 묶음을 그린다(결정 268).
@export var arm_arts: Array[ArmArt] = []

@export_group("맞은 순간")
## 비면 상태 머리 · 상태 팔 그대로(결정 7371). arm_knocked는 arm_arts에 넣지 않는다 — arm_arts 수를 세는 테스트가 있다.
@export var head_hit: PartArt
@export var arm_knocked: ArmArt

## 이 무게(_hit_w) 아래에서는 맞은 그림을 걸지 않는다(결정 7371).
const HIT_ART_MIN_W := 0.25

@export_group("관절 자리 (파츠 단위)")
## 목: Torso 좌표에서 Head의 원점.
@export var neck := Vector2(0, -200)
## Head 좌표에서 Hat의 원점.
@export var hat_at := Vector2(0, -104)
## 칼 든 팔의 어깨: Torso 좌표에서 Arm의 원점(칼 팔이 왼쪽일 때).
@export var shoulder := Vector2(-65, -180)
## Arm 좌표에서 Hand의 원점(손목).
@export var hand_at := Vector2(0, 105)
## Hand 좌표에서 Sword의 원점(쥔 점).
@export var sword_at := Vector2(0, 15)

@export_group("대기 숨")
## 0이면 ambient_motion.tres의 상대 주기(G09 7427).
@export var idle_breath_period := 0.0
## 0이면 숨 없음, 1을 넘지 않는다.
@export var idle_breath_scale := 1.0


## 맞은 머리: 스침 · 유효타를 준 순간의 무게가 문턱 이상일 때만(결정 7372).
func head_for_hit(state_head: PartArt, moment: StringName, w: float) -> PartArt:
	if head_hit != null and w >= HIT_ART_MIN_W and (moment == HitFeel.GRAZE_DEALT or moment == HitFeel.HIT_DEALT):
		return head_hit
	return state_head


## 쳐내진 팔: 열린 패리뿐, 무장 해제 뒤에는 빈 손이 앞선다(결정 7372).
func arm_key_for_hit(key: StringName, moment: StringName, w: float, disarmed: bool) -> StringName:
	if arm_knocked != null and not disarmed and w >= HIT_ART_MIN_W and moment == HitFeel.PARRY_OPEN:
		return arm_knocked.key
	return key


## 핀 건 쳐내진 팔의 각(G06f 8432): arm_key_for_hit이 쳐내진 묶음을 고르는 조건과 같을 때만 arm_deg를 pin_arm_deg × out으로 끌어간다. a는 w = 0.25에서 0이라 튐이 없다(8436).
func pinned_arm_deg(arm_deg: float, moment: StringName, w: float, disarmed: bool, out: float) -> float:
	if arm_knocked == null or not arm_knocked.pin_arm or disarmed or w < HIT_ART_MIN_W or moment != HitFeel.PARRY_OPEN:
		return arm_deg
	var a := clampf((w - HIT_ART_MIN_W) / (1.0 - HIT_ART_MIN_W), 0.0, 1.0)
	return lerpf(arm_deg, arm_knocked.pin_arm_deg * out, a)


## 묶음을 만들 때 쓰는 팔 그림 전부(arm_arts + arm_knocked).
func all_arm_arts() -> Array[ArmArt]:
	var all: Array[ArmArt] = arm_arts.duplicate()
	if arm_knocked != null:
		all.append(arm_knocked)
	return all
