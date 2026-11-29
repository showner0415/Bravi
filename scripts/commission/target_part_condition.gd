class_name TargetPartCondition
extends CommissionCondition
## 지정 부위: 그 부위에 유효타가 들어가면 끝난다. 다른 부위의 유효타는 감점이고 결투를 끝내지 않는다.
## 두 종류가 있고 graze_penalty의 값으로 갈린다.
## - 유효타만 본다(graze_penalty 0): 스침은 어디를 쳐도 채점하지 않는다.
## - 스침도 본다(graze_penalty > 0): 다른 부위를 스치기만 해도 감점이다.
## 지정 부위의 스침은 어느 쪽이든 감점이 없다.

@export var target_part: DuelTypes.Part = DuelTypes.Part.HAT
## 다른 부위를 스칠 때마다 깎이는 점수. 0이면 스침을 채점하지 않는다(유효타만 본다).
@export var graze_penalty := 10
## 다른 부위에 유효타가 들어갈 때마다 깎이는 점수.
@export var hit_penalty := 30
## 비면 부위의 이름 그대로. 의뢰가 지정 부위를 다르게 부를 때 쓴다(몰이의 "리본", 결정 1440).
@export var target_label := ""


func describe() -> String:
	if graze_penalty <= 0:
		return "%s%s 끝내기 — 유효타만 본다. %s에 유효타 한 번. 스침은 어디든 괜찮고, 다른 곳의 유효타는 감점." % [
			_target_name(), _ro(_target_name()), _target_name()]
	return "%s만 — 스침도 본다. %s에 유효타 한 번. 다른 곳은 스치기만 해도 감점." % [_target_name(), _target_name()]


func check_end(record: DuelRecord) -> String:
	if _count(record, DuelTypes.AttackResult.HIT, true) > 0:
		return "%s에 유효타" % _target_name()
	return ""


func evaluate(record: DuelRecord) -> int:
	if _count(record, DuelTypes.AttackResult.HIT, true) == 0:
		return 0
	var lost := maxi(graze_penalty, 0) * _count(record, DuelTypes.AttackResult.GRAZE, false) \
		+ hit_penalty * _count(record, DuelTypes.AttackResult.HIT, false)
	return maxi(100 - lost, 0)


func explain(record: DuelRecord) -> Array[String]:
	var lines: Array[String] = []
	var grazes := _count(record, DuelTypes.AttackResult.GRAZE, false)
	var hits := _count(record, DuelTypes.AttackResult.HIT, false)
	if _count(record, DuelTypes.AttackResult.HIT, true) == 0:
		lines.append("%s에 유효타를 넣지 못했다 — 0점" % _target_name())
	else:
		lines.append("%s에 유효타 — 100점에서 시작" % _target_name())
	if graze_penalty > 0 and grazes > 0:
		lines.append("다른 부위 스침 %d회 — -%d" % [grazes, grazes * graze_penalty])
	if hits > 0:
		lines.append("다른 부위 유효타 %d회 — -%d" % [hits, hits * hit_penalty])
	return lines


## 의뢰가 덮어쓴 이름. 지정 부위가 아니거나 칸이 비면 ""(결투 화면이 같은 규칙을 쓴다, 결정 1446).
func label_for(part: int) -> String:
	return target_label if part == target_part and target_label != "" else ""


func _target_name() -> String:
	var label := label_for(target_part)
	return label if label != "" else DuelTypes.PART_NAMES[target_part]


static func _ro(word: String) -> String:
	if word == "":
		return "로"
	var code := word.unicode_at(word.length() - 1) - 0xAC00
	if code < 0 or code > 11171:
		return "로"
	var tail := code % 28
	return "으로" if tail != 0 and tail != 8 else "로"


## 결과가 result이고, 부위가 지정 부위인(on_target) 또는 아닌 공격 판정의 수.
func _count(record: DuelRecord, result: int, on_target: bool) -> int:
	var n := 0
	for ev in record.events:
		if ev["type"] == DuelRecord.ATTACK and ev["result"] == result \
				and (ev["part"] == target_part) == on_target:
			n += 1
	return n
