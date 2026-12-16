class_name ForbidCondition
extends CommissionCondition
## 덧조건: 그 기술을 쓰지 않는다(R08a 결정 5002). 어길 때마다 penalty_per를 깎는다. 판을 끝내지 않고 점수는 penalty로만 낸다. 버릇 피하기는 R09d 결정 5134.
## 이벤트 키는 모두 .get으로 읽는다 — 키가 빠진 이벤트는 어김이 아니다(결정 2211).

enum Kind { THRUST, RETREAT, TOUCHED, HABIT }

@export var kind: Kind = Kind.THRUST
@export var penalty_per: int = 25

const NAMES := {
	Kind.THRUST: ["찌르기 금지", "찌르지 않았다", "찌르기"],
	Kind.RETREAT: ["멀리로 물러서기 금지", "멀리로 물러서지 않았다", "멀리로 물러섬"],
	Kind.TOUCHED: ["맞기 금지", "맞지 않았다", "맞음"],
	Kind.HABIT: ["버릇 피하기", "버릇을 부르지 않았다", "버릇을 부름"],
}


## 피하는 손이 있는 버릇만(R09d 결정 5135): 밀착 예비 동작 셈, 또는 스치면 끊기는 연속 막힘.
static func avoidable(habit: HabitData) -> bool:
	if habit == null:
		return false
	if habit.trigger == HabitData.Trigger.CLOSE_TELLS:
		return true
	return habit.trigger == HabitData.Trigger.BLOCKED_STREAK and habit.reset_on_touched


func describe() -> String:
	return "%s · 한 번에 -%d" % [(NAMES[kind] as Array)[0], penalty_per]


func short_describe() -> String:
	return "%s -%d씩" % [(NAMES[kind] as Array)[0], penalty_per]


## 어긴 이벤트들(기록 차례). 런지 · 맞받음도 가운데 ATTACK이라 찌르기다.
func breaches(record: DuelRecord) -> Array[Dictionary]:
	var out: Array[Dictionary] = []
	for ev in record.events:
		if _is_breach(ev):
			out.append(ev)
	return out


func penalty(record: DuelRecord) -> int:
	return penalty_per * breaches(record).size()


func explain(record: DuelRecord) -> Array[String]:
	var n := breaches(record).size()
	var names := NAMES[kind] as Array
	if n == 0:
		return ["%s — 감점 없음" % names[1]]
	return ["%s %d번 — -%d x %d" % [names[2], n, penalty_per, n]]


func breach_note(ev: Dictionary) -> String:
	if not _is_breach(ev):
		return ""
	return "%s — -%d" % [(NAMES[kind] as Array)[2], penalty_per]


func warning_now(direction: int, distance: int) -> String:
	match kind:
		Kind.THRUST:
			if direction == DuelTypes.Direction.CENTER:
				return "찌르기 금지 -%d" % penalty_per
		Kind.RETREAT:
			if distance == DuelTypes.Distance.ENGAGE:
				return "뒤로 물러서면 -%d" % penalty_per
	return ""


func forbids_retreat() -> bool:
	return kind == Kind.RETREAT


func avoids_habit() -> bool:
	return kind == Kind.HABIT


func _is_breach(ev: Dictionary) -> bool:
	var type: StringName = ev.get("type", &"")
	match kind:
		Kind.THRUST:
			return type == DuelRecord.ATTACK and int(ev.get("direction", -1)) == DuelTypes.Direction.CENTER
		Kind.RETREAT:
			return type == DuelRecord.DISTANCE and int(ev.get("distance", -1)) == DuelTypes.Distance.FAR and str(ev.get("by", "")) == "player"
		Kind.TOUCHED:
			return type == DuelRecord.STRIKE and (int(ev.get("posture_loss", 0)) > 0 or int(ev.get("result", -1)) == DuelTypes.StrikeResult.HIT)
		Kind.HABIT:
			return type == DuelRecord.TELL_START and bool(ev.get("is_habit", false))
	return false
