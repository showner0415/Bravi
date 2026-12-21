extends RefCounted
## T600: R13g 완벽 플래그(결정 5450). 충족도 100(뜻이 있으면 뜻까지)일 때만 perfect_flags가 선다 · 칸이 비면 그대로 · _makes_flag.
## 로드한 자원은 고치지 않는다(사본을 고친다).

const DT := preload("res://scripts/duel/duel_types.gd")
const Day := preload("res://tests/day_tests.gd")
const Scripts := preload("res://tests/score_script_tests.gd")

const AR := DT.AttackResult
const PART := DT.Part

var _tree: SceneTree
var _d := Day.new()
var _s := Scripts.new()


func list(tree: SceneTree) -> Array:
	_tree = tree
	_d.set("_tree", tree)
	return [
		{"id": "T600", "name": "완벽 플래그: 100점만 · 99점은 success만 · 뜻 놓치면 안 섬 · 칸이 비면 그대로 · _makes_flag", "fn": t600_perfect_flags},
	]


func cleanup() -> void:
	_d.cleanup()
	_d = null
	_s = null
	_tree = null


func _expect(errs: Array[String], cond: bool, msg: String) -> void:
	if not cond:
		errs.append(msg)


func _result(errs: Array[String]) -> String:
	return "OK" if errs.is_empty() else " / ".join(errs)


# ================================================================ 도우미

func _rec(events: Array) -> DuelRecord:
	return _s._record(events, events.size(), DT.EndReason.CONDITION, 20.0)


## 스침들 뒤 끝 사건 하나(모자 유효타면 뜻을 지킨 기록, 팔이면 놓친 기록).
func _finish(part: int) -> DuelRecord:
	var events: Array = []
	var t := 3.0
	for i in 3:
		events.append(_s._attack(t, AR.GRAZE, part))
		t += 2.0
	events.append(_s._attack(20.0, AR.HIT, part))
	return _rec(events)


func _guest(score: int, perfect: PackedStringArray, with_intent: bool) -> Commission:
	var commission: Commission = _d._fixed_commission("갑", 45, 25, score)
	commission.success_flags = PackedStringArray(["s"])
	commission.perfect_flags = perfect
	if with_intent:
		var intent := CommissionIntent.new()
		intent.kind = CommissionIntent.Kind.ONLY_PART
		intent.part = PART.HAT
		intent.tip_bonus = 10
		commission.intent = intent
	return commission


func _fight(commission: Commission, record: DuelRecord) -> DayState:
	var list_of: Array[Commission] = [commission]
	var data := DayData.new()
	data.commissions = list_of
	var day := DayState.new(_d._duel_rules(3), data, null, null, null)
	day.accept()
	day.finish_duel(record)
	return day


# ================================================================ T600

func t600_perfect_flags() -> String:
	var errs: Array[String] = []
	var perfect := PackedStringArray(["p"])
	var kept := _finish(PART.HAT)
	var missed := _finish(PART.SWORD_ARM)

	var full := _fight(_guest(100, perfect, false), kept)
	_expect(errs, full.flags.has("p") and full.flags.has("s"), "[① 100점] p · s가 둘 다 서야 함: %s" % [str(full.flags)])

	var short := _fight(_guest(99, perfect, false), kept)
	_expect(errs, short.flags.has("s") and not short.flags.has("p"), "[② 99점] s만 서야 함: %s" % [str(short.flags)])

	var intent_missed := _fight(_guest(100, perfect, true), missed)
	_expect(errs, str(intent_missed.last_result().get("intent_state")) == "missed", "[③ 뜻 놓침] 상태가 missed가 아님")
	_expect(errs, intent_missed.flags.has("s") and not intent_missed.flags.has("p"), "[③ 뜻 놓침] p가 서면 안 됨: %s" % [str(intent_missed.flags)])
	var intent_done := _fight(_guest(100, perfect, true), kept)
	_expect(errs, str(intent_done.last_result().get("intent_state")) == "done", "[③ 뜻 해냄] 상태가 done이 아님")
	_expect(errs, intent_done.flags.has("p"), "[③ 뜻 해냄] p가 서야 함: %s" % [str(intent_done.flags)])

	var empty := _fight(_guest(100, PackedStringArray(), false), kept)
	var keys_empty: Array = empty.last_result().keys()
	var keys_full: Array = full.last_result().keys()
	_expect(errs, keys_empty == keys_full, "[④ 빈 칸] 결과 사전의 열쇠가 p가 든 판과 다름")
	_expect(errs, empty.flags == PackedStringArray(["s"]), "[④ 빈 칸] 플래그가 success만이어야 함: %s" % [str(empty.flags)])

	var tale := TaleData.new()
	tale.id = &"t600"
	tale.commission = _guest(100, perfect, false)
	_expect(errs, TaleLine._makes_flag(tale, "p"), "[⑤] _makes_flag가 perfect_flags의 p에 false")
	_expect(errs, not TaleLine._makes_flag(tale, "zz"), "[⑤] _makes_flag가 없는 플래그에 true")
	return _result(errs)
