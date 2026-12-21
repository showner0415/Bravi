class_name MomentLine
extends Resource
## 정산의 한마디가 짚는 순간 하나 — 기록의 기존 키만 읽는다(R13e 5426 · 5427 · R13f 5433).
## 제 클래스 · Commission을 함수 타입에 쓰지 않는다(5265 — 종료 때 누수 오류).

## Key는 엔진의 전역 enum(자판)이라 못 쓴다.
enum Moment { INTENT_DONE, INTENT_KEPT_LOW, ONLY_PART, UNTOUCHED, PARRIED, BIG_FINISH, FELL_GUARDING, FELL_ATTACKING, FIRST_TOUCH_MISSED }
enum Band { SUCCESS, PARTIAL }

@export var key: Moment = Moment.INTENT_DONE
@export var band: Band = Band.SUCCESS
@export var part: DuelTypes.Part = DuelTypes.Part.HAT
## UNTOUCHED · PARRIED만. 빈 도우미 기록에서 안 서게(5427).
@export var count := 1
@export var line := ""


## 충족도 → 구간. 0 이하 -1, 팁 문턱 이하 PARTIAL, 그 위 SUCCESS.
static func band_for(score: int, tip_floor: int) -> int:
	if score <= 0:
		return -1
	if score <= tip_floor:
		return Band.PARTIAL
	return Band.SUCCESS


func key_name() -> String:
	return String(Moment.keys()[key]).to_lower()


func holds(record: DuelRecord, intent: Resource, conditions: Array = []) -> bool:
	if record == null or record.events.is_empty():
		return false
	match key:
		Moment.INTENT_DONE, Moment.INTENT_KEPT_LOW:
			return intent != null and intent.kept(record)
		Moment.ONLY_PART:
			return _only_part(record)
		Moment.UNTOUCHED:
			var strikes: Array[Dictionary] = record.of_type(DuelRecord.STRIKE)
			if strikes.size() < count:
				return false
			for ev in strikes:
				var r: int = int(ev.get("result", -1))
				if r == DuelTypes.StrikeResult.GRAZE or r == DuelTypes.StrikeResult.HIT:
					return false
			return true
		Moment.PARRIED:
			var n: int = 0
			for ev in record.of_type(DuelRecord.STRIKE):
				if int(ev.get("result", -1)) == DuelTypes.StrikeResult.PARRIED:
					n += 1
			return n >= count
		Moment.BIG_FINISH:
			var big := CommissionIntent.new()
			big.kind = CommissionIntent.Kind.BIG_FINISH
			return int(big.judge(record)["finish"]) == 1
		Moment.FELL_GUARDING:
			return _last_hit_situation(record) == DuelTypes.Situation.WRONG_GUARD
		Moment.FELL_ATTACKING:
			return _last_hit_situation(record) == DuelTypes.Situation.IN_ATTACK
		Moment.FIRST_TOUCH_MISSED:
			for c in conditions:
				if c is FirstBloodCondition and (c as FirstBloodCondition).first_touch_missed(record):
					return true
			return false
	return false


func _only_part(record: DuelRecord) -> bool:
	var grazed: bool = false
	for ev in record.of_type(DuelRecord.ATTACK):
		var r: int = int(ev.get("result", -1))
		if r != DuelTypes.AttackResult.GRAZE and r != DuelTypes.AttackResult.HIT:
			continue
		if int(ev.get("part", -1)) != int(part):
			return false
		if r == DuelTypes.AttackResult.GRAZE:
			grazed = true
	return grazed


## 맞은 STRIKE 가운데 마지막의 상황. 없으면 -1.
func _last_hit_situation(record: DuelRecord) -> int:
	var found: int = -1
	for ev in record.of_type(DuelRecord.STRIKE):
		if int(ev.get("result", -1)) == DuelTypes.StrikeResult.HIT:
			found = int(ev.get("situation", -1))
	return found
