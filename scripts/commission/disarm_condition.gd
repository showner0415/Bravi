class_name DisarmCondition
extends CommissionCondition
## 무장 해제: 받아넘긴 틈(열린 패리)의 첫 공격이 칼 든 손에 닿으면 칼을 쳐낸 것이다(계획 R04 결정 1450~1456).
## 상태 없음: 모든 셈은 record의 이벤트에서 `chances()` 하나로 한다. 효과 칸(leg_bonus 등)은 ev.get으로만 읽는다(T205).

const OUT_DISARM := &"disarm"
const OUT_SHORT := &"short"
const OUT_LATE := &"late"
const OUT_MISS := &"miss"
const OUT_ELSEWHERE := &"elsewhere"
const OUT_NONE := &"none"
## 예비 값의 부동소수 오차(judge_time − t)가 0.5초 바닥의 등호를 흔들지 않게 한다.
const MARGIN_EPS := 0.0001

## 이 수만큼 칼을 쳐내면 판이 끝난다.
@export var disarms_needed := 1
## 받아넘긴 틈에서 손 예비를 뺀 여유가 이 아래면 늘 기회가 아니다(결정 1470).
@export var min_margin := 0.5
## 출혈(유효타) 하나마다 깎는 점수. 판은 이어진다.
@export var hit_penalty := 40
## 무장 해제가 아닌 스침 하나마다 깎는 점수. 0이면 스침은 채점하지 않는다.
@export var graze_penalty := 0
## 끝내지 못했을 때 무장 해제 수별 점수. 칸이 모자라면 마지막 값.
@export var partial_scores := PackedInt32Array([0])
@export var hint := "받아넘겼다 — 칼 든 손"
@export var loosen_text := "손이 풀렸다"
@export var stagger_text := "치지 마라 — 피를 본다"
## 짧은 틈에 손을 친 판정 하나마다 깎는 점수. 0이면 셈 · 글 모두 지금 그대로(결정 5074).
@export var short_penalty := 0
## 짧은 틈 감점의 한 판 한도 — 100 − tip_floor보다 작게(결정 5075).
@export var short_penalty_max := 25
@export var short_label := "짧은 틈"


func describe() -> String:
	var text := "무장 해제 — 받아넘긴 직후 칼 든 손을 쳐 칼을 %d번 떨어뜨린다. 피를 보면(유효타) 감점." % disarms_needed
	if short_penalty > 0:
		text += " 짧은 틈(귀띔 없는 받아넘김)에 손을 치면 -%d." % short_penalty
	return text


func check_end(record: DuelRecord) -> String:
	if _disarms(record) >= disarms_needed:
		return "칼을 쳐냈다 — 무장 해제"
	return ""


func evaluate(record: DuelRecord) -> int:
	var all := chances(record)
	var count := _count_disarms(all)
	if count >= disarms_needed:
		var lost := hit_penalty * _hits(record)
		if graze_penalty > 0:
			lost += graze_penalty * _other_grazes(record, all)
		var score := maxi(100 - lost, 0)
		if short_penalty > 0 and score > 0:
			score = maxi(score - _short_lost(_short_presses(all)), 1)
		return score
	if partial_scores.is_empty():
		return 0
	return partial_scores[mini(count, partial_scores.size() - 1)]


func explain(record: DuelRecord) -> Array[String]:
	var lines: Array[String] = []
	var all := chances(record)
	var tally := _tally(all)
	var count: int = tally[OUT_DISARM]
	if count >= disarms_needed:
		lines.append("칼을 쳐냈다 %d/%d" % [count, disarms_needed])
	else:
		lines.append("칼을 쳐내지 못했다 %d/%d — %d점" % [count, disarms_needed, evaluate(record)])
	var hits := _hits(record)
	if hits > 0:
		lines.append("피를 봤다 %d번 — -%d" % [hits, hit_penalty * hits])
	var shorts := _short_presses(all)
	if short_penalty > 0 and count >= disarms_needed and shorts > 0:
		var capped := short_penalty * shorts > short_penalty_max
		lines.append("짧은 틈에 손 %d번 — -%d%s" % [shorts, _short_lost(shorts), "(한도)" if capped else ""])
	var grazes := _other_grazes(record, all) if graze_penalty > 0 else 0
	if graze_penalty > 0 and grazes > 0:
		lines.append("무장 해제 밖의 스침 %d회 — -%d" % [grazes, grazes * graze_penalty])
	var hand: int = int(tally[OUT_DISARM]) + int(tally[OUT_LATE]) + int(tally[OUT_SHORT]) + int(tally[OUT_MISS])
	var detail := "닿음 %d · 늦음 %d · 짧은 틈 %d" % [tally[OUT_DISARM], tally[OUT_LATE], tally[OUT_SHORT]]
	if int(tally[OUT_MISS]) > 0:
		detail += " · 헛침 %d" % tally[OUT_MISS]
	lines.append("받아넘긴 틈 %d번 · 그 틈에 손 %d번(%s)" % [all.size(), hand, detail])
	if int(tally[OUT_SHORT]) > 0:
		lines.append("짧은 틈: 손까지 %.1f초가 안 되는 받아넘김(찌르기 따위)은 칼이 떨어지지 않는다" % min_margin)
	if int(tally[OUT_LATE]) > 0:
		lines.append("늦었다: 받아넘기고 바로 쳐야 한다")
	return lines


func live_meter(record: DuelRecord) -> Dictionary:
	var count := mini(_disarms(record), disarms_needed)
	return {
		"label": "칼 쳐냄",
		"value": int(100.0 * count / maxi(disarms_needed, 1)),
		"pending": 0,
		"text": "칼 쳐냄 %d/%d" % [count, disarms_needed],
	}


## 판이 끝난 뒤에는 결과 화면에 귀띔이 남지 않게 비운다. 무너진 상대를 치면 출혈이다(결정 1472).
func stagger_hint(record: DuelRecord) -> String:
	if record.ended:
		return ""
	return stagger_text


## 기회인 받아넘긴 틈 동안의 귀띔. 받아넘긴 공격의 종류와 간격(이미 본 것)으로만 서고 닿을지는 말하지 않는다(결정 1457).
func opening_hint(record: DuelRecord, hand_windup: float) -> String:
	if record.ended or hint == "":
		return ""
	for i in range(record.events.size() - 1, -1, -1):
		var ev := record.events[i]
		match ev["type"]:
			DuelRecord.ATTACK_START, DuelRecord.TELL_START:
				return ""
			DuelRecord.STRIKE:
				if _opens(ev) and float(ev.get("recovery", 0.0)) - hand_windup >= min_margin - MARGIN_EPS:
					return hint
				return ""
	return ""


## 방금 판정된 공격(기록의 마지막 ATTACK)이 끝내지 않는 무장 해제이면 받아넘김 자리에 띄울 글(결정 1461).
func attack_note(record: DuelRecord) -> String:
	var evs: Array[Dictionary] = record.events
	var last := -1
	for i in range(evs.size() - 1, -1, -1):
		if evs[i]["type"] == DuelRecord.ATTACK:
			last = i
			break
	if last < 0:
		return ""
	var up_to := 0
	var is_disarm := false
	var shorts := 0
	var is_short := false
	for chance in chances(record):
		if chance["outcome"] == OUT_DISARM and int(chance["ev_index"]) <= last:
			up_to += 1
			if int(chance["ev_index"]) == last:
				is_disarm = true
		elif chance["outcome"] == OUT_SHORT and int(chance["ev_index"]) >= 0 and int(chance["ev_index"]) <= last:
			shorts += 1
			if int(chance["ev_index"]) == last:
				is_short = true
	if is_disarm and up_to < disarms_needed:
		return loosen_text
	if is_short and short_penalty > 0:
		var added := _short_lost(shorts) - _short_lost(shorts - 1)
		return "%s — -%d" % [short_label, added] if added > 0 else short_label
	return ""


## 조건으로 끝났고 칼을 다 쳐냈으면 &"disarm"(칼이 날아가는 끝의 모습).
func end_moment(record: DuelRecord) -> StringName:
	if record.ended and record.end_reason == DuelTypes.EndReason.CONDITION and _disarms(record) >= disarms_needed:
		return OUT_DISARM
	return &""


## 받아넘긴 틈마다 하나: {t, attack, recovery, distance, outcome, margin(손을 쳤을 때만, 아니면 -1), leg_bonus,
## result(첫 공격의 AttackResult, 판정이 없으면 -1), ev_index(그 ATTACK의 record.events 자리, 없으면 -1)}.
## 합이 늘 받아넘긴 틈의 수다(결정 1455).
func chances(record: DuelRecord) -> Array[Dictionary]:
	var out: Array[Dictionary] = []
	var evs: Array[Dictionary] = record.events
	var distance: int = DuelTypes.Distance.FAR
	for i in evs.size():
		var type: StringName = evs[i]["type"]
		if type == DuelRecord.DISTANCE:
			distance = int(evs[i].get("distance", distance))
		elif type == DuelRecord.STRIKE and _opens(evs[i]):
			out.append(_chance_after(evs, i, distance))
	return out


## 열린 패리인가: 패리했고 빈틈이 있다(패턴 가운데 · 안 열림 · 속음은 recovery 0).
func _opens(strike: Dictionary) -> bool:
	return strike.get("result", -1) == DuelTypes.StrikeResult.PARRIED and float(strike.get("recovery", 0.0)) > 0.0


func _chance_after(evs: Array[Dictionary], at: int, distance: int) -> Dictionary:
	var strike := evs[at]
	var chance := {
		"t": float(strike.get("t", 0.0)), "attack": strike.get("attack"), "recovery": float(strike.get("recovery", 0.0)),
		"distance": distance, "outcome": OUT_NONE, "margin": -1.0, "leg_bonus": strike.get("leg_bonus", &""),
		"result": -1, "ev_index": -1,
	}
	# 그 틈의 첫 공격은 ATTACK_START로 센다(다음 예비 동작 앞까지).
	var press := -1
	for j in range(at + 1, evs.size()):
		var type: StringName = evs[j]["type"]
		if type == DuelRecord.TELL_START or type == DuelRecord.STRIKE or type == DuelRecord.END:
			break
		if type == DuelRecord.ATTACK_START:
			press = j
			break
	if press < 0:
		return chance
	var start := evs[press]
	var attack: Dictionary = {}
	var attack_at := -1
	for k in range(press + 1, evs.size()):
		var kind: StringName = evs[k]["type"]
		if kind == DuelRecord.ATTACK:
			attack = evs[k]
			attack_at = k
			break
		if kind == DuelRecord.ATTACK_START or (kind == DuelRecord.SHOVE and evs[k].get("cancelled_attack", false)):
			break
	if attack_at >= 0:
		chance["result"] = int(attack.get("result", -1))
		chance["ev_index"] = attack_at
	if int(start.get("part", -1)) != DuelTypes.Part.SWORD_HAND:
		chance["outcome"] = OUT_ELSEWHERE
		return chance
	var margin := float(strike.get("recovery", 0.0)) - (float(start.get("judge_time", 0.0)) - float(start.get("t", 0.0)))
	chance["margin"] = margin
	if margin < min_margin - MARGIN_EPS:
		chance["outcome"] = OUT_SHORT
	elif attack_at < 0:
		chance["outcome"] = OUT_MISS
	else:
		var result := int(attack.get("result", -1))
		if result == DuelTypes.AttackResult.GRAZE or result == DuelTypes.AttackResult.HIT:
			chance["outcome"] = OUT_DISARM
		elif result == DuelTypes.AttackResult.BLOCKED and not attack.get("dodged", false) and not attack.get("spiked", false):
			chance["outcome"] = OUT_LATE
		else:
			chance["outcome"] = OUT_MISS
	return chance


func _tally(all: Array[Dictionary]) -> Dictionary:
	var tally := {OUT_DISARM: 0, OUT_SHORT: 0, OUT_LATE: 0, OUT_MISS: 0, OUT_ELSEWHERE: 0, OUT_NONE: 0}
	for chance in all:
		tally[chance["outcome"]] += 1
	return tally


func _disarms(record: DuelRecord) -> int:
	return _count_disarms(chances(record))


func _count_disarms(all: Array[Dictionary]) -> int:
	var n := 0
	for chance in all:
		if chance["outcome"] == OUT_DISARM:
			n += 1
	return n


func _hits(record: DuelRecord) -> int:
	return record.count_where(DuelRecord.ATTACK, "result", DuelTypes.AttackResult.HIT)


## 짧은 틈에 손을 눌러 판정까지 간 수(밀치기로 취소된 누름은 ATTACK이 없어 세지 않는다 — 결정 5077).
func _short_presses(all: Array[Dictionary]) -> int:
	var n := 0
	for chance in all:
		if chance["outcome"] == OUT_SHORT and int(chance["ev_index"]) >= 0:
			n += 1
	return n


func _short_lost(n: int) -> int:
	return mini(short_penalty * n, short_penalty_max)


## 무장 해제로 센 공격이 아닌 스침의 수.
func _other_grazes(record: DuelRecord, all: Array[Dictionary]) -> int:
	var disarmed := {}
	for chance in all:
		if chance["outcome"] == OUT_DISARM:
			disarmed[int(chance["ev_index"])] = true
		elif short_penalty > 0 and chance["outcome"] == OUT_SHORT and int(chance["ev_index"]) >= 0:
			disarmed[int(chance["ev_index"])] = true
	var n := 0
	for i in record.events.size():
		var ev := record.events[i]
		if ev["type"] == DuelRecord.ATTACK and ev.get("result", -1) == DuelTypes.AttackResult.GRAZE and not disarmed.has(i):
			n += 1
	return n
