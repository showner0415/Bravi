extends RefCounted
## R13a 쌍둥이 판 경보의 도우미(결정 5405): 게으른 손 대본 둘(A 팔 스침 → 칼 쪽 위 · B 몸통 찌르기)과 그 대본의 채점. 정적 함수만.
## 사건의 꼴은 score_script_tests.gd의 _attack · _strike · _stagger · _record를 옮긴 것이다. 로드한 자원은 고치지 않는다(perfect가 새 Commission에 옮겨 담는다).

const DT := preload("res://scripts/duel/duel_types.gd")
const AR := DT.AttackResult
const SR := DT.StrikeResult
const PART := DT.Part

const DEFAULT_POSTURE := 14


## 조건의 종류 이름(score_script_tests.gd의 _kind와 같은 표).
static func kind_name(condition: CommissionCondition) -> String:
	if condition is FirstBloodCondition:
		return "FIRST_BLOOD"
	if condition is TargetPartCondition:
		return "TARGET_PART"
	if condition is DisarmCondition:
		return "DISARM"
	if condition is ThrowUndetectedCondition:
		return "THROW_UNDETECTED"
	if condition is SparCondition:
		return "SPAR"
	if condition is HoldCondition:
		return "HOLD"
	if condition is SequenceCondition:
		return "SEQUENCE"
	if condition is TimedCondition:
		return "TIMED"
	if condition is ProvokeCondition:
		return "PROVOKE"
	if condition is CloseFinishCondition:
		return "CLOSE_FINISH"
	if condition is FlourishCondition:
		return "FLOURISH"
	if condition is ForbidCondition:
		return "FORBID"
	if condition is SignatureFinishCondition:
		return "SIGNATURE_FINISH"
	return "OTHER"


## 자세 칸 P. 상대가 없으면 OpponentData 기본값. 단은 보지 않는다(단은 패턴을 바꾸지 채점 사건을 바꾸지 않는다).
static func posture_of(commission: Commission) -> int:
	if commission == null or commission.opponent == null:
		return DEFAULT_POSTURE
	var fitted: OpponentData = commission.fit_opponent(commission.opponent)
	return fitted.posture_max


## 칼 쪽 방향 S. 상대가 없으면 오른쪽.
static func side_of(commission: Commission) -> int:
	if commission == null or commission.opponent == null:
		return DT.Direction.RIGHT
	return int(commission.opponent.sword_side)


static func _attack(t: float, result: int, part: int, direction: int, height: int) -> Dictionary:
	return {"type": DuelRecord.ATTACK, "t": t, "result": result, "part": part, "direction": direction, "height": height,
		"distance": DT.Distance.ENGAGE, "pressed_distance": DT.Distance.ENGAGE, "lunge": false}


static func _strike(t: float, result: int) -> Dictionary:
	return {"type": DuelRecord.STRIKE, "t": t, "result": result, "situation": -1, "recovery": 0.0}


static func _stagger(t: float) -> Dictionary:
	return {"type": DuelRecord.STAGGER_START, "t": t, "end_time": t + 3.0}


## 막힘 → 스침을 P번 되풀이하고 마지막 스침에 무너뜨린 뒤 0.7초 뒤 유효타로 끝내는 줄기.
static func _script(posture: int, graze_part: int, graze_dir: int, hit_part: int, hit_dir: int, hit_height: int) -> Array:
	var events: Array = []
	var t := 0.0
	for i in posture:
		t = 2.0 + 3.0 * i
		events.append(_strike(t, SR.BLOCKED))
		events.append(_attack(t + 1.0, AR.GRAZE, graze_part, graze_dir, DT.Height.MID))
	var last := t + 1.0
	events.append(_stagger(last))
	events.append(_attack(last + 0.7, AR.HIT, hit_part, hit_dir, hit_height))
	return events


## A "팔 스침 → 칼 쪽 위": 팔을 스쳐 무너뜨리고 칼 쪽 위(모자 판은 모자, 아니면 칼 든 손)로 끝낸다.
static func events_a(posture: int, side: int, hat: bool) -> Array:
	var hit_part: int = PART.HAT if hat else PART.SWORD_HAND
	return _script(posture, PART.SWORD_ARM, side, hit_part, side, DT.Height.HIGH)


## B "몸통 찌르기": 몸통만 스치고 몸통으로 끝낸다.
static func events_b(posture: int) -> Array:
	return _script(posture, PART.TORSO, DT.Direction.CENTER, PART.TORSO, DT.Direction.CENTER, DT.Height.MID)


## 이벤트로 지은 새 기록(끝 사유 CONDITION, elapsed = 마지막 t + 1). 평가마다 새로 지어 조건의 메타가 새지 않게 한다.
static func record_of(events: Array) -> DuelRecord:
	var rec := DuelRecord.new()
	var last_t := 0.0
	for ev in events:
		var event: Dictionary = ev
		rec.add(event)
		last_t = float(event["t"])
	rec.elapsed = last_t + 1.0
	rec.ended = true
	rec.end_reason = DT.EndReason.CONDITION
	return rec


## 그 조건 · 덧조건에 이 대본이 만점(100)인가. 덤은 안 맡은 판이다.
## intent가 있으면 가산까지 지켜야 만점이다(R13d E4).
static func perfect(conditions: Array, modifiers: Array, events: Array, intent: Resource = null) -> bool:
	var probe := Commission.new()
	var main: Array[CommissionCondition] = []
	for condition in conditions:
		main.append(condition as CommissionCondition)
	var extra: Array[CommissionCondition] = []
	for modifier in modifiers:
		extra.append(modifier as CommissionCondition)
	probe.conditions = main
	probe.modifiers = extra
	var rec := record_of(events)
	if probe.evaluate(rec) != 100:
		return false
	return intent == null or (intent as CommissionIntent).kept(rec)
