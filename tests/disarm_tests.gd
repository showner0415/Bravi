extends RefCounted
## T335~T338: 무장 해제(계획 R04, 결정 1450~1473) — 조건의 셈 / 실제 코어 / 의뢰 데이터 / 화면 · 소리.
## T335는 손으로 만든 기록(손 예비 0.70을 ATTACK_START의 judge_time − t로 적는다), T336은 core_tests의 상대 사본으로 봇을 돌리는 코어,
## T338은 결투 씬을 물리 없이 세우고 advance · _update_views로 걷는다(실제 시간에 기대지 않는다). 로드한 자원은 고치지 않는다.

const Core := preload("res://tests/core_tests.gd")
const Bot := preload("res://tests/duel_bots.gd")
const Plain := preload("res://tests/plain_opponent.gd")
const DT := preload("res://scripts/duel/duel_types.gd")

const DUEL_PATH := "res://scenes/duel/duel.tscn"
const WEAPON_PATH := "res://data/weapons/rapier.tres"
const BARTOLO_PATH := "res://data/opponents/opponent_01.tres"
const SISTER_PATH := "res://data/commissions/variants/sister_sword.tres"
const COMMISSION_DIR := "res://data/commissions"
const SelectScript := preload("res://scripts/commission/commission_select.gd")
const BODY_FONT := "res://assets/fonts/NanumSquareRoundEB.ttf"
const DELTA := 1.0 / 60.0
const HAND := DT.Part.SWORD_HAND
const SR := DT.StrikeResult
const AR := DT.AttackResult
const NOTE := "손이 풀렸다"
const HINT := "받아넘겼다 — 칼 든 손"
const STAGGER_HINT := "치지 마라 — 피를 본다"

var _tree: SceneTree
var _h := Core.new()
var _made: Array[Node] = []


func list(tree: SceneTree) -> Array:
	_tree = tree
	return [
		{"id": "T335", "name": "무장 해제의 셈: 갈래 여섯 · 바닥 0.5의 등호 · 막힘이 연 틈 · 안 열린 패리 · 갈래의 합 · 유효타 감점 · 둘째에 끝 · 귀띔 훅 셋 · 기반 클래스는 빈 값 · 결과의 글", "fn": t335_count},
		{"id": "T336", "name": "무장 해제, 실제 코어: 교전 베기는 닿음, 교전 · 밀착 찌르기는 짧은 틈, 둘째에 판이 끝남, 조건 없는 판과 같은 이벤트", "fn": t336_core},
		{"id": "T337", "name": "무장 해제 의뢰 데이터: 이네스의 아버지 칼, 일정 밖, 손이 있는 상대에만 · 기회인 받아넘김이 있음", "fn": t337_data},
		{"id": "T338", "name": "무장 해제의 화면 · 소리: 귀띔 · 손이 풀렸다 · 칼이 날아감 · 되돌림 · 소리 열쇠 · 멈칫 180 · 무너짐 귀띔 · 귀띔의 자리", "fn": t338_screen},
		{"id": "T528", "name": "무장 해제 짧은 틈 감점 칸이 0이면 글자까지 같음: describe · evaluate · explain · attack_note 다섯 기록(R08g 결정 5074)", "fn": t528_zero_same},
		{"id": "T529", "name": "짧은 틈 감점의 셈: 하나에 10 · 한도 25 · 못 끝낸 판 안 깎음 · 바닥 1 · 안 세는 틈 · 딱 0.5 · 판 중 글 · 결과 줄 · 주문 글 높이 · 스침 감점과 안 겹침(R08g)", "fn": t529_short_penalty},
		{"id": "T530", "name": "짧은 틈 감점 데이터: 무장 해제 의뢰 스물둘만 10 · 한도 25 · 스침 0, 한도 < 100 − tip_floor, 조건 글 줄 수 · 높이, 시험 의뢰는 0(R08g)", "fn": t530_short_data},
		{"id": "T531","name": "짧은 틈의 판 중 글, 실제 결투 씬: 찌르기 받아넘김 뒤 손을 누르면 받아넘김 자리에 '짧은 틈 — -10', 칸 0이면 안 뜸(R08g 결정 5078)", "fn": t531_short_note_scene},
	]


func cleanup() -> void:
	for node in _made:
		if is_instance_valid(node):
			node.free()
	_made.clear()
	_h.cleanup()
	_h = null
	_tree = null


# ================================================================ 도우미

func _expect(errs: Array[String], cond: bool, msg: String) -> void:
	if not cond:
		errs.append(msg)


func _result(errs: Array[String]) -> String:
	return "OK" if errs.is_empty() else " / ".join(errs)


func _ev_strike(t: float, result: int, recovery: float, extra := {}) -> Dictionary:
	var ev := {"type": DuelRecord.STRIKE, "t": t, "result": result, "recovery": recovery}
	ev.merge(extra, true)
	return ev


func _ev_press(t: float, windup := 0.70, part := HAND) -> Dictionary:
	return {"type": DuelRecord.ATTACK_START, "t": t, "part": part, "judge_time": t + windup}


func _ev_attack(t: float, result: int, part := HAND, extra := {}) -> Dictionary:
	var ev := {"type": DuelRecord.ATTACK, "t": t, "result": result, "part": part}
	ev.merge(extra, true)
	return ev


func _ev_tell(t: float) -> Dictionary:
	return {"type": DuelRecord.TELL_START, "t": t}


func _record(events: Array, end_reason := DT.EndReason.NONE) -> DuelRecord:
	var rec := DuelRecord.new()
	for ev: Dictionary in events:
		rec.add(ev)
	if end_reason != DT.EndReason.NONE:
		rec.ended = true
		rec.end_reason = end_reason
		rec.elapsed = 30.0
	return rec


## 열린 패리 하나와 그 뒤 첫 공격(손 예비 0.70). 판정이 없으면 누름만 적는다.
func _gap(t: float, recovery: float, result := -1, part := HAND, windup := 0.70) -> Array:
	var out: Array = [_ev_strike(t, SR.PARRIED, recovery), _ev_press(t + 0.1, windup, part)]
	if result >= 0:
		out.append(_ev_attack(t + 0.1 + windup, result, part))
	return out


func _cond(needed := 1) -> DisarmCondition:
	var c := DisarmCondition.new()
	c.disarms_needed = needed
	return c


func _outcomes(cond: DisarmCondition, rec: DuelRecord) -> Array[StringName]:
	var out: Array[StringName] = []
	for chance in cond.chances(rec):
		out.append(chance["outcome"])
	return out


# ================================================================ T335

func t335_count() -> String:
	var errs: Array[String] = []
	_check_branches(errs)
	_check_sum_and_penalty(errs)
	_check_two_needed(errs)
	_check_hooks(errs)
	_check_explain(errs)
	return _result(errs)


func _check_branches(errs: Array[String]) -> void:
	var cond := _cond()
	# ① 회수 1.40 · 손 예비 0.70 → 여유 0.70, 손 스침 → disarm. 끝 글 · 100점 · 끝의 모습.
	var one := _record(_gap(1.0, 1.40, AR.GRAZE), DT.EndReason.CONDITION)
	var chances := cond.chances(one)
	_expect(errs, chances.size() == 1 and chances[0]["outcome"] == DisarmCondition.OUT_DISARM, "[① 갈래] %s (기대 disarm 하나)" % str(_outcomes(cond, one)))
	if not chances.is_empty():
		_expect(errs, absf(float(chances[0]["margin"]) - 0.70) < 0.001, "[① 여유] %.3f (기대 0.70)" % float(chances[0]["margin"]))
	_expect(errs, cond.check_end(one) != "" and cond.evaluate(one) == 100, "[① 끝] check_end '%s' · 점수 %d" % [cond.check_end(one), cond.evaluate(one)])
	_expect(errs, cond.end_moment(one) == &"disarm", "[① 끝의 모습] %s (기대 disarm)" % str(cond.end_moment(one)))
	# ② 회수 0.85 → 여유 0.15 — 손에 닿아도(스침) short, 무장 해제 0. 바닥의 등호: 0.45 short · 0.50 disarm.
	var short := _record(_gap(1.0, 0.85, AR.GRAZE))
	_expect(errs, _outcomes(cond, short) == [DisarmCondition.OUT_SHORT], "[② 0.85] %s (기대 short)" % str(_outcomes(cond, short)))
	_expect(errs, cond.check_end(short) == "" and cond.evaluate(short) == 0, "[② 0.85] 무장 해제가 센 판: 끝 '%s' · 점수 %d" % [cond.check_end(short), cond.evaluate(short)])
	var low := _record(_gap(1.0, 1.15, AR.GRAZE))
	var edge := _record(_gap(1.0, 1.20, AR.GRAZE))
	_expect(errs, _outcomes(cond, low) == [DisarmCondition.OUT_SHORT], "[② 0.45] %s (기대 short)" % str(_outcomes(cond, low)))
	_expect(errs, _outcomes(cond, edge) == [DisarmCondition.OUT_DISARM], "[② 0.50] %s (기대 disarm — 바닥의 등호)" % str(_outcomes(cond, edge)))
	# 닿지 않은 짧은 틈도 short다(헛침이라도 손을 쳤다).
	var short_miss := _record(_gap(1.0, 0.85, AR.WHIFF))
	_expect(errs, _outcomes(cond, short_miss) == [DisarmCondition.OUT_SHORT], "[② 짧은 틈의 헛침] %s (기대 short)" % str(_outcomes(cond, short_miss)))
	# ③ 막힘이 연 틈 → 손 스침: 받아넘긴 틈이 아니다.
	var blocked_gap := _record([_ev_strike(1.0, SR.BLOCKED, 0.55), _ev_press(1.1), _ev_attack(1.8, AR.GRAZE)])
	_expect(errs, cond.chances(blocked_gap).is_empty() and cond.check_end(blocked_gap) == "", "[③] 막힘이 연 틈의 손 스침이 무장 해제로 셈")
	# ④ 안 열린 패리(recovery 0) · 패턴 가운데의 패리(recovery 0) → 받아넘긴 틈 0.
	var closed := _record([_ev_strike(1.0, SR.PARRIED, 0.0, {"closed": true}), _ev_press(1.1), _ev_attack(1.8, AR.GRAZE),
			_ev_strike(3.0, SR.PARRIED, 0.0, {"next_strike": 3.6}), _ev_press(3.1), _ev_attack(3.8, AR.GRAZE)])
	_expect(errs, cond.chances(closed).is_empty(), "[④] 안 열린 패리 · 패턴 가운데의 패리가 받아넘긴 틈으로 셈(%d)" % cond.chances(closed).size())
	# ⑤ 첫 공격이 몸통, 둘째가 손 → elsewhere(둘째는 센 것이 아니다).
	var elsewhere := _record(_gap(1.0, 1.40, AR.GRAZE, DT.Part.TORSO) + [_ev_press(2.3), _ev_attack(3.0, AR.GRAZE)])
	_expect(errs, _outcomes(cond, elsewhere) == [DisarmCondition.OUT_ELSEWHERE], "[⑤] %s (기대 elsewhere)" % str(_outcomes(cond, elsewhere)))
	# ⑥ 다음 TELL_START까지 누름 없음 → none. 누름이 TELL_START 앞이고 판정이 뒤이면 그 판정의 갈래.
	var none := _record([_ev_strike(1.0, SR.PARRIED, 1.40), _ev_tell(2.4)])
	_expect(errs, _outcomes(cond, none) == [DisarmCondition.OUT_NONE], "[⑥ none] %s" % str(_outcomes(cond, none)))
	var across := _record([_ev_strike(1.0, SR.PARRIED, 1.40), _ev_press(1.5), _ev_tell(2.0), _ev_attack(2.2, AR.GRAZE)])
	_expect(errs, _outcomes(cond, across) == [DisarmCondition.OUT_DISARM], "[⑥ 판정이 TELL_START 뒤] %s (기대 disarm — none이 아니다)" % str(_outcomes(cond, across)))
	# ⑦ 손 막힘(피함 · 송곳 아님) → late. 피함 · 송곳 · 헛침 · SHOVE로 사라짐 → miss.
	var late := _record(_gap(1.0, 1.40, AR.BLOCKED))
	_expect(errs, _outcomes(cond, late) == [DisarmCondition.OUT_LATE], "[⑦ 막힘] %s (기대 late)" % str(_outcomes(cond, late)))
	var dodged := _record([_ev_strike(1.0, SR.PARRIED, 1.40), _ev_press(1.1), _ev_attack(1.8, AR.BLOCKED, HAND, {"dodged": true})])
	var spiked := _record([_ev_strike(1.0, SR.PARRIED, 1.40), _ev_press(1.1), _ev_attack(1.8, AR.BLOCKED, HAND, {"spiked": true})])
	var whiff := _record(_gap(1.0, 1.40, AR.WHIFF))
	var shoved := _record([_ev_strike(1.0, SR.PARRIED, 1.40), _ev_press(1.1), {"type": DuelRecord.SHOVE, "t": 1.4, "cancelled_attack": true}])
	for row: Array in [["피함", dodged], ["송곳", spiked], ["헛침", whiff], ["밀려나 사라짐", shoved]]:
		_expect(errs, _outcomes(cond, row[1]) == [DisarmCondition.OUT_MISS], "[⑦ %s] %s (기대 miss)" % [row[0], str(_outcomes(cond, row[1]))])


func _composite() -> Array:
	var events: Array = []
	events.append_array(_gap(1.0, 1.40, AR.GRAZE))
	events.append_array(_gap(3.0, 0.85, AR.GRAZE))
	events.append_array(_gap(5.0, 1.40, AR.BLOCKED))
	events.append_array(_gap(7.0, 1.40, AR.WHIFF))
	events.append_array(_gap(9.0, 1.40, AR.GRAZE, DT.Part.TORSO))
	events.append(_ev_strike(11.0, SR.PARRIED, 1.40))
	events.append(_ev_tell(12.5))
	return events


func _check_sum_and_penalty(errs: Array[String]) -> void:
	var cond := _cond()
	var rec := _record(_composite())
	var want: Array[StringName] = [DisarmCondition.OUT_DISARM, DisarmCondition.OUT_SHORT, DisarmCondition.OUT_LATE,
			DisarmCondition.OUT_MISS, DisarmCondition.OUT_ELSEWHERE, DisarmCondition.OUT_NONE]
	# ⑧ 받아넘긴 틈마다 갈래 하나: 합이 늘 틈의 수다.
	_expect(errs, _outcomes(cond, rec) == want, "[⑧ 갈래 여섯] %s" % str(_outcomes(cond, rec)))
	var lines := cond.explain(rec)
	var joined := "\n".join(lines)
	_expect(errs, joined.contains("받아넘긴 틈 6번"), "[⑧ 합] 결과의 글에 '받아넘긴 틈 6번'이 없다: %s" % joined)
	# 무장 해제 밖의 스침(짧은 틈 · 몸통)은 graze_penalty 0이면 채점하지 않는다.
	_expect(errs, cond.evaluate(_record(_composite(), DT.EndReason.CONDITION)) == 100, "[⑧ 스침 채점] graze_penalty 0인데 점수가 100이 아님")
	var strict := _cond()
	strict.graze_penalty = 10
	_expect(errs, strict.evaluate(_record(_composite(), DT.EndReason.CONDITION)) == 80, "[⑧ 스침 감점] 밖의 스침 둘 × 10 → 80이 아님(%d)" % strict.evaluate(_record(_composite(), DT.EndReason.CONDITION)))
	# ⑨ 유효타 둘 → −80. 유효타로는 판이 끝나지 않는다.
	var hits: Array = _gap(1.0, 1.40, AR.GRAZE) + [_ev_attack(4.0, AR.HIT, DT.Part.TORSO), _ev_attack(5.0, AR.HIT, DT.Part.LEGS)]
	var bled := _record(hits, DT.EndReason.CONDITION)
	_expect(errs, cond.evaluate(bled) == 20, "[⑨] 유효타 둘의 점수 %d (기대 20)" % cond.evaluate(bled))
	var only_hits := _record([_ev_attack(2.0, AR.HIT, DT.Part.TORSO)])
	_expect(errs, cond.check_end(only_hits) == "", "[⑨] 유효타만으로 check_end가 끝냄")
	var floor_rec := _record(_gap(1.0, 1.40, AR.GRAZE) + [_ev_attack(4.0, AR.HIT, DT.Part.TORSO), _ev_attack(5.0, AR.HIT, DT.Part.TORSO), _ev_attack(6.0, AR.HIT, DT.Part.TORSO)], DT.EndReason.CONDITION)
	_expect(errs, cond.evaluate(floor_rec) == 0, "[⑨ 바닥] 유효타 셋의 점수 %d (기대 0 — 음수 없음)" % cond.evaluate(floor_rec))


func _check_two_needed(errs: Array[String]) -> void:
	var cond := _cond(2)
	cond.partial_scores = PackedInt32Array([0, 30])
	var first := _record(_gap(1.0, 1.40, AR.GRAZE))
	_expect(errs, cond.check_end(first) == "", "[⑩] 첫 무장 해제에 판이 끝남")
	_expect(errs, cond.attack_note(first) == NOTE, "[⑩] 첫 무장 해제의 attack_note '%s' (기대 '%s')" % [cond.attack_note(first), NOTE])
	_expect(errs, cond.evaluate(first) == 30, "[⑩] 못 끝낸 판의 부분 점수 %d (기대 30)" % cond.evaluate(first))
	var second := _record(_gap(1.0, 1.40, AR.GRAZE) + _gap(4.0, 1.40, AR.GRAZE), DT.EndReason.CONDITION)
	_expect(errs, cond.check_end(second) != "" and cond.evaluate(second) == 100, "[⑩] 둘째에 끝 · 100점이 아님 (끝 '%s' · 점수 %d)" % [cond.check_end(second), cond.evaluate(second)])
	_expect(errs, cond.attack_note(second) == "", "[⑩] 끝내는 둘째의 attack_note가 '%s' (기대 빈 글 — 칼이 날아간다)" % cond.attack_note(second))
	var after_blocked := _record(_gap(1.0, 1.40, AR.GRAZE) + [_ev_strike(4.0, SR.BLOCKED, 1.2), _ev_press(4.1), _ev_attack(4.8, AR.GRAZE)])
	_expect(errs, cond.attack_note(after_blocked) == "", "[⑩] 막힘이 연 틈의 손 스침에 attack_note '%s'" % cond.attack_note(after_blocked))
	var only_short := _record(_gap(1.0, 0.85, AR.GRAZE))
	_expect(errs, cond.attack_note(only_short) == "", "[⑩] 짧은 틈의 손 스침에 attack_note '%s'" % cond.attack_note(only_short))
	_expect(errs, cond.attack_note(_record([])) == "", "[⑩] 빈 기록의 attack_note가 빈 글이 아님")
	_expect(errs, cond.evaluate(_record([])) == 0 and cond.evaluate(_record(_gap(1.0, 0.85, AR.GRAZE))) == 0, "[⑩] 무장 해제 0의 부분 점수가 0이 아님")
	var wide := _cond(5)
	wide.partial_scores = PackedInt32Array([0, 30])
	_expect(errs, wide.evaluate(second) == 30, "[⑩] 칸이 모자라면 마지막 값(30)이어야 함(%d)" % wide.evaluate(second))


func _check_hooks(errs: Array[String]) -> void:
	var cond := _cond(2)
	var rec := _record([_ev_tell(0.5), _ev_strike(1.0, SR.PARRIED, 1.40)])
	# ⑪ live_meter · opening_hint · stagger_hint · end_moment
	var meter := cond.live_meter(_record(_gap(1.0, 1.40, AR.GRAZE)))
	_expect(errs, str(meter.get("text", "")) == "칼 쳐냄 1/2" and int(meter.get("value", -1)) == 50, "[⑪ 게이지] %s" % str(meter))
	_expect(errs, str(cond.live_meter(_record([])).get("text", "")) == "칼 쳐냄 0/2", "[⑪ 게이지 0] %s" % str(cond.live_meter(_record([]))))
	_expect(errs, cond.opening_hint(rec, 0.70) == HINT, "[⑪ 귀띔] 기회인 틈에 '%s' (기대 '%s')" % [cond.opening_hint(rec, 0.70), HINT])
	_expect(errs, cond.opening_hint(rec, 1.00) == "", "[⑪ 귀띔] 여유 0.40인 틈(넘긴 손 예비 1.00)에 귀띔이 섬")
	var short := _record([_ev_tell(0.5), _ev_strike(1.0, SR.PARRIED, 0.85)])
	_expect(errs, cond.opening_hint(short, 0.70) == "", "[⑪ 귀띔] 짧은 틈(0.85 · 0.70)에 귀띔이 섬")
	var pressed := _record([_ev_strike(1.0, SR.PARRIED, 1.40), _ev_press(1.3)])
	_expect(errs, cond.opening_hint(pressed, 0.70) == "", "[⑪ 귀띔] 첫 누름 뒤에도 귀띔이 선다")
	var told := _record([_ev_strike(1.0, SR.PARRIED, 1.40), _ev_tell(2.4)])
	_expect(errs, cond.opening_hint(told, 0.70) == "", "[⑪ 귀띔] 다음 예비 동작 뒤에도 귀띔이 선다")
	var blocked := _record([_ev_strike(1.0, SR.BLOCKED, 1.40)])
	_expect(errs, cond.opening_hint(blocked, 0.70) == "", "[⑪ 귀띔] 막힘이 연 틈에 귀띔이 섬")
	var closed := _record([_ev_strike(1.0, SR.PARRIED, 0.0, {"closed": true})])
	_expect(errs, cond.opening_hint(closed, 0.70) == "", "[⑪ 귀띔] 안 열린 패리에 귀띔이 섬")
	var ended := _record([_ev_strike(1.0, SR.PARRIED, 1.40)], DT.EndReason.TIME_UP)
	_expect(errs, cond.opening_hint(ended, 0.70) == "", "[⑪ 귀띔] 끝난 판에 귀띔이 선다")
	_expect(errs, cond.opening_hint(_record([]), 0.70) == "", "[⑪ 귀띔] 빈 기록에 귀띔이 선다")
	_expect(errs, cond.stagger_hint(rec) == STAGGER_HINT, "[⑪ 무너짐] '%s' (기대 '%s')" % [cond.stagger_hint(rec), STAGGER_HINT])
	_expect(errs, cond.stagger_hint(ended) == "", "[⑪ 무너짐] 끝난 판에 귀띔이 선다")
	var done := _cond()
	var finished := _record(_gap(1.0, 1.40, AR.GRAZE), DT.EndReason.CONDITION)
	var timed_out := _record(_gap(1.0, 1.40, AR.GRAZE), DT.EndReason.TIME_UP)
	var not_yet := _record(_gap(1.0, 1.40, AR.GRAZE))
	_expect(errs, done.end_moment(finished) == &"disarm", "[⑪ 끝의 모습] 조건으로 끝나고 수가 찼는데 disarm이 아님")
	_expect(errs, done.end_moment(timed_out) == &"" and done.end_moment(not_yet) == &"", "[⑪ 끝의 모습] 조건으로 끝나지 않았는데 이름이 붙음")
	_expect(errs, cond.end_moment(_record(_gap(1.0, 1.40, AR.GRAZE), DT.EndReason.CONDITION)) == &"", "[⑪ 끝의 모습] 수가 차지 않았는데 이름이 붙음")
	# ⑫ 기반 클래스와 다섯 조건은 빈 값.
	var empty := _record(_gap(1.0, 1.40, AR.GRAZE), DT.EndReason.CONDITION)
	var others: Array[CommissionCondition] = [CommissionCondition.new(), FirstBloodCondition.new(), TargetPartCondition.new(),
			ThrowUndetectedCondition.new(), SparCondition.new(), HoldCondition.new()]
	for other in others:
		var name: String = other.get_script().resource_path.get_file()
		_expect(errs, other.opening_hint(rec, 0.70) == "" and other.attack_note(empty) == "" and other.end_moment(empty) == &"",
				"[⑫] %s의 opening_hint · attack_note · end_moment가 빈 값이 아님" % name)


func _check_explain(errs: Array[String]) -> void:
	var cond := _cond()
	var lines := "\n".join(cond.explain(_record(_composite())))
	# ⑬ 짧은 틈 · 늦음 줄은 있을 때만, 규칙의 글이라 늘 참이다.
	_expect(errs, lines.contains("짧은 틈:") and lines.contains("늦었다:"), "[⑬] 짧은 틈 · 늦음의 줄이 없다: %s" % lines)
	_expect(errs, lines.contains("짧은 틈 1") and lines.contains("늦음 1"), "[⑬] 짧은 틈 · 늦음의 수가 글에 없다: %s" % lines)
	var clean := "\n".join(cond.explain(_record(_gap(1.0, 1.40, AR.GRAZE), DT.EndReason.CONDITION)))
	_expect(errs, not clean.contains("짧은 틈:") and not clean.contains("늦었다:") and clean.contains("칼을 쳐냈다 1/1"), "[⑬] 흠 없는 판의 글이 다르다: %s" % clean)
	var bled := "\n".join(cond.explain(_record(_gap(1.0, 1.40, AR.GRAZE) + [_ev_attack(4.0, AR.HIT, DT.Part.TORSO)], DT.EndReason.CONDITION)))
	_expect(errs, bled.contains("피를 봤다 1번"), "[⑬] 출혈의 줄이 없다: %s" % bled)
	var fail := "\n".join(cond.explain(_record([])))
	_expect(errs, fail.contains("칼을 쳐내지 못했다 0/1"), "[⑬] 못 끝낸 판의 줄이 없다: %s" % fail)


# ================================================================ T336

## 시험용 상대: 공격 하나(예비 1.0초). 베기는 빈틈 0.55, 찌르기는 0 — 패리 덤 0.85를 더해 1.40 · 0.85다(바르톨로 1단의 값).
func _opp(cut: bool) -> OpponentData:
	var o := _h._make_opp("thrust")
	var root := AttackData.new()
	root.attack_name = "시험"
	root.direction = DT.Direction.LEFT if cut else DT.Direction.CENTER
	root.tell_time = 1.0
	root.recovery_time = 0.55 if cut else 0.0
	var attacks: Array[AttackData] = [root]
	o.attacks = attacks
	o.parried_recovery_bonus = 0.85
	# 첫 예비 동작이 걸음(밀착까지 둘)이 끝난 뒤에 오게 한다.
	o.idle_time_min = 3.0
	o.idle_time_max = 3.0
	o.approach_delay = 1000.0
	o.use_heights = false
	o.opening_chance = 1.0
	return o


func _guard_parry(_atk: AttackData, _index: int) -> StringName:
	return &"parry"


func _guard_hold(_atk: AttackData, _index: int) -> StringName:
	return &"hold"


func _counter_hand(ev: Dictionary, side: int) -> Variant:
	return [side, DT.Height.HIGH] if float(ev["recovery"]) > 0.0 else null


func _cfg_hand(side: int, delay: float, distance: int) -> Dictionary:
	return {"guard_fn": _guard_parry, "counter_fn": _counter_hand.bind(side), "counter_delay": delay, "want_distance": distance}


## 판이 끝나거나 until초가 되거나 내 공격이 stop_attacks개 판정될 때까지 돈다(0이면 끝까지).
func _play(opp: OpponentData, cfg: Dictionary, conditions: Array[CommissionCondition], until: float, stop_attacks := 0) -> DuelCore:
	var core := _h._make_core(opp, 1, conditions, false)
	var bot := Bot.new(core, cfg)
	while not core.ended and core.time < until:
		core.tick(DELTA)
		bot.update()
		if stop_attacks > 0 and core.record.of_type(DuelRecord.ATTACK).size() >= stop_attacks:
			break
	return core


func _conds(needed: int) -> Array[CommissionCondition]:
	var out: Array[CommissionCondition] = [_cond(needed)]
	return out


func _first_of(core: DuelCore, type: StringName) -> Dictionary:
	for ev in core.record.events:
		if ev["type"] == type:
			return ev
	return {}


func t336_core() -> String:
	var errs: Array[String] = []
	var engage := DT.Distance.ENGAGE
	var close := DT.Distance.CLOSE
	# ① 베기를 교전에서 패리 → 0.25초 뒤 손 → disarm.
	var cut := _opp(true)
	var core1 := _play(cut, _cfg_hand(cut.sword_side, 0.25, engage), _conds(1), 30.0, 1)
	var strike1 := _first_of(core1, DuelRecord.STRIKE)
	var chances1 := _cond().chances(core1.record)
	_expect(errs, not strike1.is_empty() and strike1["result"] == SR.PARRIED, "[①] 첫 타격이 패리가 아님(%s)" % str(strike1.get("result")))
	_expect(errs, absf(float(strike1.get("recovery", 0.0)) - 1.40) < 0.01, "[①] 베기 패리의 빈틈 %.3f (기대 1.40)" % float(strike1.get("recovery", 0.0)))
	_expect(errs, chances1.size() == 1 and chances1[0]["outcome"] == DisarmCondition.OUT_DISARM, "[①] %s (기대 disarm 하나)" % str(_outcomes(_cond(), core1.record)))
	_expect(errs, core1.ended and core1.end_reason == DT.EndReason.CONDITION, "[①] needed 1인데 판이 조건으로 끝나지 않았다(끝 %s · 사유 %d)" % [str(core1.ended), core1.end_reason])
	# ② 찌르기를 교전에서 패리 → 0.05초 뒤 손: 닿는다(0.75 < 0.85) — 그래도 short, 무장 해제 0.
	var thrust := _opp(false)
	var core2 := _play(thrust, _cfg_hand(thrust.sword_side, 0.05, engage), _conds(1), 30.0, 1)
	var attack2 := _first_of(core2, DuelRecord.ATTACK)
	_expect(errs, not attack2.is_empty() and attack2["result"] == AR.GRAZE and int(attack2["part"]) == HAND, "[②] 손이 스침이 아님: %s" % str(attack2.get("result")))
	_expect(errs, _outcomes(_cond(), core2.record) == [DisarmCondition.OUT_SHORT], "[②] %s (기대 short)" % str(_outcomes(_cond(), core2.record)))
	_expect(errs, not core2.ended, "[②] 짧은 틈의 손 스침이 판을 끝냄")
	# ③ 같은 찌르기를 밀착에서 → 0.25초 뒤 손 → 스침 · short (밀착 여유 0.43).
	var core3 := _play(thrust, _cfg_hand(thrust.sword_side, 0.25, close), _conds(1), 30.0, 1)
	var attack3 := _first_of(core3, DuelRecord.ATTACK)
	_expect(errs, core3.distance == close, "[③] 간격이 밀착이 아님(%d)" % core3.distance)
	_expect(errs, not attack3.is_empty() and attack3["result"] == AR.GRAZE, "[③] 밀착 찌르기 뒤 손이 스침이 아님: %s" % str(attack3.get("result")))
	_expect(errs, _outcomes(_cond(), core3.record) == [DisarmCondition.OUT_SHORT], "[③] %s (기대 short)" % str(_outcomes(_cond(), core3.record)))
	_expect(errs, not core3.ended, "[③] 밀착 짧은 틈의 손 스침이 판을 끝냄")
	# ④ needed 2: 베기를 패리해 손 두 번 → 판이 CONDITION으로 끝나고 end_moment가 disarm.
	var core4 := _play(_opp(true), _cfg_hand(cut.sword_side, 0.25, engage), _conds(2), 40.0)
	var cond4: DisarmCondition = core4.conditions[0] as DisarmCondition
	_expect(errs, core4.ended and core4.end_reason == DT.EndReason.CONDITION, "[④] 두 번째에 조건으로 끝나지 않았다(끝 %s · 사유 %d · %.1f초)" % [str(core4.ended), core4.end_reason, core4.time])
	_expect(errs, cond4.end_moment(core4.record) == &"disarm", "[④] end_moment가 disarm이 아님")
	var done4 := 0
	for chance in cond4.chances(core4.record):
		if chance["outcome"] == DisarmCondition.OUT_DISARM:
			done4 += 1
	_expect(errs, done4 == 2, "[④] 무장 해제 %d번 (기대 2)" % done4)
	# ⑤ 같은 판을 조건 없이 돌린 기록이 둘째 무장 해제의 ATTACK까지 종류 · 열쇠 · 시각이 같다(결정 1451).
	var upto := -1
	for chance in cond4.chances(core4.record):
		if chance["outcome"] == DisarmCondition.OUT_DISARM:
			upto = int(chance["ev_index"])
	var bare := _opp(true)
	var no_conditions: Array[CommissionCondition] = []
	var core5 := _play(bare, _cfg_hand(bare.sword_side, 0.25, engage), no_conditions, core4.time + 3.0)
	_expect(errs, upto >= 0 and core5.record.events.size() > upto, "[⑤] 조건 없는 판의 기록이 %d번째 이벤트까지 없다(%d개)" % [upto, core5.record.events.size()])
	if upto >= 0 and core5.record.events.size() > upto:
		for i in upto + 1:
			var a := core4.record.events[i]
			var b := core5.record.events[i]
			var keys_a := a.keys()
			var keys_b := b.keys()
			keys_a.sort()
			keys_b.sort()
			if a["type"] != b["type"] or keys_a != keys_b or not is_equal_approx(float(a["t"]), float(b["t"])):
				errs.append("[⑤] %d번째 이벤트가 다르다: %s %.3f ↔ %s %.3f" % [i, a["type"], float(a["t"]), b["type"], float(b["t"])])
				break
	return _result(errs)


# ================================================================ T337

func t337_data() -> String:
	var errs: Array[String] = []
	var c := load(SISTER_PATH) as Commission
	_expect(errs, c != null, "[① %s]을 읽지 못함" % SISTER_PATH)
	if c == null:
		return _result(errs)
	_expect(errs, c.conditions.size() == 1 and c.conditions[0] is DisarmCondition, "[①] 조건이 DisarmCondition 하나가 아님")
	if c.conditions.size() == 1 and c.conditions[0] is DisarmCondition:
		var d := c.conditions[0] as DisarmCondition
		_expect(errs, d.disarms_needed == 3 and absf(d.min_margin - 0.5) < 0.0001 and d.graze_penalty == 0, "[①] disarms_needed %d · min_margin %.2f · graze_penalty %d (기대 3 · 0.50 · 0)" % [d.disarms_needed, d.min_margin, d.graze_penalty])
	_expect(errs, c.opponent != null and c.opponent.resource_path == BARTOLO_PATH, "[①] 상대가 opponent_01이 아님")
	_expect(errs, not c.opponent_wears_hat, "[①] 모자를 씀")
	_expect(errs, c.client_portrait != null and c.client_portrait.resource_path.get_file() == "ines.png", "[①] 의뢰인 그림이 ines.png가 아님")
	_expect(errs, c.dialogue.length() <= 280, "[①] 사연이 %d자" % c.dialogue.length())
	_expect(errs, c.dialogue.split("\n", false).size() == 2, "[①] 사연의 문단이 %d (기대 둘)" % c.dialogue.split("\n", false).size())
	# 076(결정 2076): 4장 아닌 연계의 끝 판이 되어 플래그 셋만 있다. 짝은 없다.
	_expect(errs, c.sets_flags == PackedStringArray(["knot.fathers_sword"]) and c.requires_flags == PackedStringArray(["chain.fathers_sword.3"]) and c.excluded_flags == PackedStringArray(["knot.fathers_sword"]), "[①] 플래그가 sets [knot.fathers_sword] · requires [chain.fathers_sword.3] · excluded [knot.fathers_sword]가 아님 %s %s %s" % [str(c.sets_flags), str(c.requires_flags), str(c.excluded_flags)])
	_expect(errs, c.partner == null, "[①] 짝이 있다")
	# 하루 목록 · 이야기는 끝 판의 이야기 하나 · 그날 하나만 가리킨다(결정 1466 → 2076).
	for entry in [["res://data/days", "day_37.tres"], ["res://data/tales", "fathers_sword_4.tres"]]:
		var dir_path: String = entry[0]
		var pointing: Array[String] = []
		for file in DirAccess.get_files_at(dir_path):
			var base_name := file.trim_suffix(".remap")
			var text := FileAccess.get_file_as_string(dir_path.path_join(base_name))
			if text.contains("sister_sword"):
				pointing.append(base_name)
		_expect(errs, pointing == [entry[1]], "[②] %s에서 sister_sword를 가리키는 파일 %s(기대 [%s])" % [dir_path, str(pointing), String(entry[1])])
	var schedule := FileAccess.get_file_as_string("res://data/day_schedule.tres")
	_expect(errs, not schedule.contains("sister_sword"), "[②] day_schedule.tres가 sister_sword를 가리킨다")
	# ③ 모든 DisarmCondition 의뢰: 손이 있는 상대(결정 1459)와 1단의 기회인 받아넘김.
	var all: Array[Commission] = CommissionLibrary.load_tree(COMMISSION_DIR)
	var weapon := load(WEAPON_PATH) as WeaponData
	var found := 0
	for commission in all:
		for condition in commission.conditions:
			if not condition is DisarmCondition:
				continue
			found += 1
			var tag := commission.resource_path.get_file()
			var opp := commission.opponent
			_expect(errs, opp != null, "[③ %s] 상대가 없다" % tag)
			if opp == null:
				continue
			_expect(errs, not commission.opponent_wears_hat, "[③ %s] 모자를 쓴 판(손 칸이 모자가 된다)" % tag)
			_expect(errs, _has_hand_cell(opp), "[③ %s] 상대 %s의 조준 표에 칼 든 손 칸이 없다" % [tag, opp.display_name])
			var margin := _best_margin(opp, weapon)
			var floor_value := (condition as DisarmCondition).min_margin
			_expect(errs, margin >= floor_value, "[③ %s] 1단에 기회인 받아넘김이 없다(가장 긴 여유 %.2f < %.2f)" % [tag, margin, floor_value])
	_expect(errs, found >= 1, "[③] DisarmCondition 의뢰가 없다")
	return _result(errs)


func _has_hand_cell(opp: OpponentData) -> bool:
	if opp.aim_table.size() != 9:
		return true
	for part in opp.aim_table:
		if part == HAND:
			return true
	return false


## 1단의 받아넘김 가운데 교전에서 손까지 가장 긴 여유(패턴은 마지막 타격의 빈틈).
func _best_margin(opp: OpponentData, weapon: WeaponData) -> float:
	var windup := weapon.windup_for(opp.sword_side, DT.Height.HIGH, DT.Distance.ENGAGE)
	var best := 0.0
	var roots: Array[AttackData] = []
	roots.append_array(opp.attacks)
	for habit in opp.habits:
		if habit.response != null:
			roots.append(habit.response)
	for atk in roots:
		var recovery := atk.recovery_time
		if not atk.chain.is_empty():
			recovery = maxf(recovery, (atk.chain[atk.chain.size() - 1] as AttackData).recovery_time)
		best = maxf(best, recovery + opp.parried_recovery_bonus - windup)
	return best


# ================================================================ T338

## 바르톨로의 실제 그림 + 단발 하나만 하는 상대 사본. kind: &"cut"(칼 쪽 베기 아닌 가로 베기) / &"thrust".
func _scene_opp(kind: StringName, recovery := -1.0) -> OpponentData:
	var o := Plain.of(load(BARTOLO_PATH) as OpponentData)
	var pick: Array[AttackData] = []
	for atk in o.attacks:
		var is_thrust := atk.direction == DT.Direction.CENTER
		if not atk.is_big and ((kind == &"thrust") == is_thrust) and pick.is_empty():
			var copy := atk.duplicate() as AttackData
			if recovery >= 0.0:
				copy.recovery_time = recovery
			pick.append(copy)
	o.attacks = pick
	var none: Array[HabitData] = []
	o.habits = none
	return o


func _scene_commission(opp: OpponentData, condition: CommissionCondition) -> Commission:
	var c := Commission.new()
	c.client_name = "시험"
	c.opponent = opp
	var conds: Array[CommissionCondition] = [condition]
	c.conditions = conds
	return c


func _spawn(commission: Commission, opp: OpponentData) -> Node:
	var duel: Node = (load(DUEL_PATH) as PackedScene).instantiate()
	if commission != null:
		duel.set("commission", commission)
	else:
		duel.set("practice_opponent", opp)
	duel.set("mouse_aim_enabled", false)
	duel.set("rng_seed", 1)
	_tree.root.add_child(duel)
	duel.set_process(false)
	duel.set_physics_process(false)
	_made.append(duel)
	return duel


func _scene_cfg(guard: Callable, side: int, delay: float, counter: bool) -> Dictionary:
	var cfg := {"guard_fn": guard, "want_distance": DT.Distance.ENGAGE}
	if counter:
		cfg["counter_fn"] = _counter_hand.bind(side)
		cfg["counter_delay"] = delay
	return cfg


func _hand_graze_seen(core: DuelCore) -> bool:
	for ev in core.record.events:
		if ev["type"] == DuelRecord.ATTACK and int(ev.get("part", -1)) == HAND and ev["result"] == AR.GRAZE:
			return true
	return false


## 조건이 맞을 때까지 한 tick씩(advance → 봇) 걷는다. until: &"strike"(첫 타격) · &"hand_graze"(첫 손 스침) · &"ended". 못 찾으면 false.
func _walk(duel: Node, bot: Bot, until: StringName, limit := 4000) -> bool:
	var core: DuelCore = duel.get("core")
	for i in limit:
		duel.call("advance", DELTA)
		match until:
			&"strike":
				if not core.record.of_type(DuelRecord.STRIKE).is_empty():
					return true
			&"hand_graze":
				if _hand_graze_seen(core):
					return true
			&"ended":
				if core.ended:
					return true
		if core.ended:
			return until == &"ended"
		bot.update()
	return false


func _hint_text(duel: Node) -> String:
	var opp: OpponentView = duel.get("_opponent_view")
	return (opp.get("_state_hint") as Label).text


## 첫 타격이 나온 tick의 회수 귀띔 글과 타격 결과 · 빈틈. 못 찾으면 found 거짓.
func _first_gap(commission: Commission, opp: OpponentData, guard: Callable) -> Dictionary:
	var duel := _spawn(commission, opp)
	var core: DuelCore = duel.get("core")
	var bot := Bot.new(core, _scene_cfg(guard, opp.sword_side, 0.0, false))
	if not _walk(duel, bot, &"strike"):
		return {"found": false}
	var strike := core.record.of_type(DuelRecord.STRIKE)[0]
	var view: OpponentView = duel.get("_opponent_view")
	return {"found": true, "hint": OpponentView.recovery_hint_of(core), "label": _hint_text(duel), "result": strike["result"],
			"recovery": float(strike.get("recovery", 0.0)), "state": core.brain.state,
			"hint_pos": (view.get("_state_hint") as Label).position}


func t338_screen() -> String:
	var errs: Array[String] = []
	_check_hints(errs)
	_check_note_and_flight(errs)
	_check_values(errs)
	return _result(errs)


func _check_hints(errs: Array[String]) -> void:
	var cut := _scene_opp(&"cut")
	var thrust := _scene_opp(&"thrust")
	# ① 의뢰 없는 판과 첫 피 의뢰: 열린 패리의 회수에도 귀띔이 없다.
	var no_condition := _first_gap(null, _scene_opp(&"cut"), _guard_parry)
	var first_blood := _first_gap(_scene_commission(_scene_opp(&"cut"), FirstBloodCondition.new()), _scene_opp(&"cut"), _guard_parry)
	for row: Array in [["의뢰 없음", no_condition],["첫 피", first_blood]]:
		var gap: Dictionary = row[1]
		_expect(errs, gap["found"], "[① %s] 첫 타격이 나오지 않았다" % row[0])
		if gap["found"]:
			_expect(errs, gap["hint"] == "" and gap["label"] != HINT, "[① %s] 열린 패리의 회수에 귀띔 '%s' · 글 '%s'" % [row[0], gap["hint"], gap["label"]])
	# ② 무장 해제 의뢰: 베기 받아넘김의 회수에서 귀띔, 찌르기 받아넘김(짧은 틈) · 막힘이 연 회수에서는 없음.
	var on_cut := _first_gap(_scene_commission(cut, _cond(2)), cut, _guard_parry)
	var on_thrust := _first_gap(_scene_commission(thrust, _cond(2)), thrust, _guard_parry)
	var on_block := _first_gap(_scene_commission(_scene_opp(&"cut"), _cond(2)), _scene_opp(&"cut"), _guard_hold)
	_expect(errs, on_cut["found"] and on_cut["state"] == DT.OpponentState.RECOVERY, "[② 베기] 첫 타격 · 회수 상태가 아님(%s)" % str(on_cut.get("state")))
	if on_cut["found"]:
		_expect(errs, on_cut["result"] == SR.PARRIED and on_cut["hint"] == HINT and on_cut["label"] == HINT,
				"[② 베기] 귀띔 함수 '%s' · 글 '%s' (기대 '%s') · 결과 %s · 빈틈 %.2f" % [on_cut["hint"],on_cut["label"], HINT, str(on_cut["result"]), on_cut["recovery"]])
	_expect(errs, on_thrust["found"], "[② 찌르기] 첫 타격이 나오지 않았다")
	if on_thrust["found"]:
		_expect(errs, on_thrust["result"] == SR.PARRIED and on_thrust["hint"] == "" and on_thrust["label"] == "",
				"[② 찌르기] 짧은 틈에 귀띔 '%s' · 글 '%s' · 결과 %s · 빈틈 %.2f" % [on_thrust["hint"],on_thrust["label"], str(on_thrust["result"]), on_thrust["recovery"]])
	_expect(errs, on_block["found"], "[② 막힘] 첫 타격이 나오지 않았다")
	if on_block["found"]:
		_expect(errs, on_block["result"] == SR.BLOCKED and on_block["hint"] == "" and on_block["label"] == "",
				"[② 막힘] 막힘이 연 회수에 귀띔 '%s' · 글 '%s' · 결과 %s" % [on_block["hint"],on_block["label"], str(on_block["result"])])
	# ⑨ 귀띔의 자리: 같은 StateHint 노드의 자리가 귀띔 유무로 움직이지 않는다(읽기 층 — T213~T220의 울타리).
	if on_cut["found"] and on_thrust["found"]:
		var gap_px: float = (on_cut["hint_pos"] as Vector2).distance_to(on_thrust["hint_pos"] as Vector2)
		_expect(errs, gap_px <= 2.0, "[⑨] 귀띔이 있는 회수와 없는 회수의 StateHint 자리 차 %.1fpx (기대 2 이하)" % gap_px)


func _check_note_and_flight(errs: Array[String]) -> void:
	# ③ 막힘이 연 틈(빈틈 1.2초)의 손 스침 뒤에는 "손이 풀렸다"가 없다.
	var open_cut := _scene_opp(&"cut", 1.2)
	var blocked_duel := _spawn(_scene_commission(open_cut, _cond(2)), open_cut)
	var blocked_core: DuelCore = blocked_duel.get("core")
	var blocked_bot := Bot.new(blocked_core, _scene_cfg(_guard_hold, open_cut.sword_side, 0.25, true))
	var saw_graze := _walk(blocked_duel, blocked_bot, &"hand_graze")
	_expect(errs, saw_graze, "[③ 막힘] 막힘이 연 틈의 손 스침이 나오지 않았다")
	if saw_graze:
		var blocked_view: OpponentView = blocked_duel.get("_opponent_view")
		_expect(errs, blocked_view.get("_deflect_text") != NOTE, "[③ 막힘] 막힘이 연 틈의 손 스침에 '%s'가 뜸" % NOTE)
	# 무장 해제 의뢰(둘): 첫 무장 해제에 "손이 풀렸다", 둘째에 판이 끝난다.
	var cut := _scene_opp(&"cut")
	var duel := _spawn(_scene_commission(cut, _cond(2)), cut)
	var core: DuelCore = duel.get("core")
	var view: OpponentView = duel.get("_opponent_view")
	var bot := Bot.new(core, _scene_cfg(_guard_parry, cut.sword_side, 0.25, true))
	var first := _walk(duel, bot, &"hand_graze")
	_expect(errs, first, "[③] 첫 무장 해제(손 스침)가 나오지 않았다")
	if first:
		_expect(errs, view.get("_deflect_text") == NOTE and float(view.get("_deflect_until")) > float(view.get("_clock")),
				"[③] 첫 무장 해제 뒤 받아넘김 자리 글 '%s' (기대 '%s')" % [str(view.get("_deflect_text")), NOTE])
		_expect(errs, not core.ended and not view.is_disarmed(), "[③] 첫 무장 해제에 판이 끝나거나 칼이 날아감")
	var ended := _walk(duel, bot, &"ended", 6000)
	_expect(errs, ended and core.end_reason == DT.EndReason.CONDITION, "[④] 둘째 무장 해제로 조건 끝이 나지 않았다(끝 %s · 사유 %d · %.1f초)" % [str(core.ended), core.end_reason, core.time])
	if not ended:
		return
	_expect(errs, view.is_disarmed(), "[④] 끝났는데 깃발이 서지 않았다")
	var side := -1.0 if core.opponent_data.sword_side == DT.Direction.LEFT else 1.0
	_expect(errs, not (view.get("_arm_groups") as Dictionary).is_empty(), "[④] 바르톨로의 팔 그림 묶음이 없다 — 실제 그림이 아니다")
	for frames in [15, 21]:
		for i in frames:
			duel.call("_update_views", DELTA)
		var at_sec := 0.25 if frames == 15 else 0.6
		var groups := view.get("_arm_groups") as Dictionary
		var shown := 0
		for key in groups:
			if (groups[key] as Node2D).visible:
				shown += 1
		var sword := view.get("_sword") as Node2D
		_expect(errs, shown == 0 and view.get("_art_key") == OpponentArmArt.ARM, "[④ %.2f초] 팔 그림 묶음 %d개가 보임 · 열쇠 %s (기대 0 · ARM)" % [at_sec, shown, str(view.get("_art_key"))])
		_expect(errs, not sword.visible and (view.get("_hand") as Node2D).visible, "[④ %.2f초] 칼 노드가 보이거나 빈 손이 안 보인다" % at_sec)
		var fly := view.flying_sword()
		if frames == 15:
			_expect(errs, fly != null and is_instance_valid(fly), "[④ 0.25초] 날아가는 임시 그림이 없다")
			if fly != null and is_instance_valid(fly):
				var from: Vector2 = view.get("_fly_from")
				_expect(errs, fly.position.y < from.y - 20.0 and (fly.position.x - from.x) * side > 0.0,
						"[④ 0.25초] 임시 그림이 칼 쪽 위로 옮겨 가지 않았다: 시작 %s → %s" % [str(from), str(fly.position)])
				_expect(errs, fly.modulate.a > 0.0, "[④ 0.25초] 임시 그림이 이미 투명하다")
		else:
			_expect(errs, fly == null or not is_instance_valid(fly) or fly.modulate.a <= 0.0, "[④ 0.6초] 임시 그림이 아직 남아 있다")
	# ⑧ 무너짐 귀띔은 조건의 글이다(판이 안 끝났을 때만 — 지금 기록은 끝났으니 빈 글, 새 기록으로 본다).
	_expect(errs, OpponentView.stagger_hint_of(core) == "", "[⑧] 끝난 판에 무너짐 귀띔 '%s'" % OpponentView.stagger_hint_of(core))
	var live := DuelCore.new()
	live.setup(load("res://data/duel_rules.tres"), load(WEAPON_PATH), _scene_opp(&"cut"), RandomNumberGenerator.new(), _conds(2), false)
	_expect(errs, OpponentView.stagger_hint_of(live) == STAGGER_HINT, "[⑧] 무너짐 귀띔 '%s' (기대 '%s')" % [OpponentView.stagger_hint_of(live), STAGGER_HINT])
	# ⑦ 다시 setup()하면 깃발 · 칼 · 임시 그림이 되돌아오고 대기 포즈의 팔 그림으로 돌아온다.
	view.setup(core.opponent_data, core.weapon, core.opponent_has_hat)
	for i in 30:
		duel.call("_update_views", DELTA)
	_expect(errs, not view.is_disarmed(), "[⑦] setup() 뒤에도 깃발이 서 있다")
	_expect(errs, (view.get("_sword") as Node2D).visible, "[⑦] setup() 뒤에 칼 노드가 숨어 있다")
	_expect(errs, view.flying_sword() == null, "[⑦] setup() 뒤에 임시 그림이 있다")
	if core.brain.state == DT.OpponentState.IDLE:
		var idle_key := OpponentArmArt.art_of(core.opponent_data.idle_pose)
		_expect(errs, view.get("_art_key") == idle_key, "[⑦] 대기 포즈의 팔 그림 '%s'로 돌아오지 않았다(%s)" % [str(idle_key), str(view.get("_art_key"))])


func _check_values(errs: Array[String]) -> void:
	# ⑤ 멈칫 180ms(판을 끝내는 순간, 유효타와 같은 위계).
	_expect(errs, HitFeel.stop_msec(HitFeel.DISARM) == 180, "[⑤] DISARM의 멈칫 %d (기대 180)" % HitFeel.stop_msec(HitFeel.DISARM))
	_expect(errs, HitFeel.stop_msec(HitFeel.DISARM) == HitFeel.stop_msec(HitFeel.HIT_DEALT), "[⑤] DISARM의 멈칫이 유효타 넣음과 다르다")
	# ⑥ 소리 열쇠 duel_disarm(계획 A03 결정 6051). (가) advance로 끝까지 걸어도 장면이 _show_end_moment에서 한 번 낸다(key_of가 아니라 Sound.history).
	var plain := _walk_disarm(false)
	_expect(errs, plain["ended"], "[⑥ 가] 소리가 난 틱에 판이 끝나지 않았다(소리 %d번)" % plain["heard"])
	_expect(errs, plain["heard"] == 1 and plain["path"] == SoundKeys.sfx_path(&"duel_disarm"), "[⑥ 가] duel_disarm이 %d번 · 파일 '%s' (기대 1번 · 파일 있는 길)" % [plain["heard"], plain["path"]])
	# (나) 엔진 걸음 흉내(_engine_tick 켬, _physics_process · _process를 1/60초씩): 소리가 멈칫을 세우는 틱에 나고, 멈칫 동안 화면 시계가 서고, 칼은 멈칫이 끝난 틱에 날기 시작해 DISARM_FLY_TIME을 난다.
	var engine := _walk_disarm(true)
	var want_stop := roundi(HitFeel.stop_msec(HitFeel.DISARM) * 60 / 1000.0)
	_expect(errs, engine["ended"] and engine["heard"] == 1, "[⑥ 나] 소리가 난 틱에 끝남 %s · 소리 %d번 (기대 끝남 · 1번)" % [str(engine["ended"]), engine["heard"]])
	_expect(errs, engine["stop"] == want_stop, "[⑥ 나] 소리가 난 틱의 _stop_ticks_left %d (기대 %d)" % [engine["stop"], want_stop])
	_expect(errs, engine["start_same"], "[⑥ 나] 칼의 시작(_disarm_t0)이 소리가 난 틱의 화면 시계가 아니다")
	_expect(errs, engine["rise"] == want_stop, "[⑥ 나] 화면 시계가 오르기 시작한 틱 %d (기대 멈칫이 끝난 틱 %d — 그 전 틱은 시계가 그대로)" % [engine["rise"], want_stop])
	var fly_sec: float = engine["fly_ticks"] * DELTA
	_expect(errs, absf(fly_sec - OpponentView.DISARM_FLY_TIME) <= DELTA + 0.000001, "[⑥ 나] 나는 길이 %.3f초 (기대 DISARM_FLY_TIME %.2f)" % [fly_sec, OpponentView.DISARM_FLY_TIME])
	print("  INFO 무장 해제의 멈칫 %d틱 + 낢 %d틱 = %.2f초 (결정 6051의 파일 안 떨어지는 소리 자리 ≈ 0.68초)" % [engine["stop"], engine["fly_ticks"], (engine["stop"] + engine["fly_ticks"]) * DELTA])


# ================================================================ ⑥의 걸음 (결정 6051)

const SoundScript := preload("res://scripts/sound.gd")
const T528_DESCRIBE := "무장 해제 — 받아넘긴 직후 칼 든 손을 쳐 칼을 3번 떨어뜨린다. 피를 보면(유효타) 감점."
const T528_SHORT_LINE := "짧은 틈: 손까지 0.5초가 안 되는 받아넘김(찌르기 따위)은 칼이 떨어지지 않는다"


## 파일이 있는 길로 걸리게 duel_disarm에 무음 흉내를 건 새 Sound(자동 로드와 따로).
func _disarm_sound() -> Node:
	var s: Node = SoundScript.new()
	s.record = true
	s.overrides_only = true
	_tree.root.add_child(s)
	_made.append(s)
	var wav := AudioStreamWAV.new()
	wav.format = AudioStreamWAV.FORMAT_16_BITS
	wav.mix_rate = 8000
	var data := PackedByteArray()
	data.resize(1600)
	wav.data = data
	s.stream_overrides[SoundKeys.sfx_path(&"duel_disarm")] = wav
	return s


## 무장 해제 판을 끝까지 걷는다. engine이 참이면 _physics_process · _process를 1/60초씩 부르고(멈칫이 선다), 아니면 advance만 부른다.
## 소리가 난 틱을 기준으로: 그 틱의 끝남 · _stop_ticks_left, 칼의 시작이 그 틱의 시계인가, 시계가 다시 오른 틱(rise), 칼이 나는 틱 수(fly_ticks).
func _walk_disarm(engine: bool) -> Dictionary:
	var out := {"ended": false, "heard": 0, "path": "", "stop": -1, "start_same": false, "rise": -1, "fly_ticks": 0}
	var s := _disarm_sound()
	var cut := _scene_opp(&"cut")
	var duel := _spawn(_scene_commission(cut, _cond(2)), cut)
	var sounds := duel.get("_sounds") as DuelSounds
	sounds.sound = s
	var core: DuelCore = duel.get("core")
	var view: OpponentView = duel.get("_opponent_view")
	var bot := Bot.new(core, _scene_cfg(_guard_parry, cut.sword_side, 0.25, true))
	var sound_frame := -1
	var clock0 := 0.0
	var t0 := 0.0
	for frame in 20000:
		var before: int = s.history.size()
		if engine:
			duel.call("_physics_process", DELTA)
			duel.call("_process", DELTA)
		else:
			duel.call("advance", DELTA)
		for i in range(before, s.history.size()):
			var entry: Dictionary = s.history[i]
			if entry["key"] == &"duel_disarm" and entry["path"] != "":
				out["heard"] += 1
				out["path"] = entry["path"]
				if sound_frame < 0:
					sound_frame = frame
					clock0 = view.get("_clock")
					t0 = view.get("_disarm_t0")
					out["stop"] = duel.get("_stop_ticks_left")
					out["ended"] = core.ended
					out["start_same"] = is_equal_approx(clock0, t0)
		if sound_frame >= 0:
			var since := frame - sound_frame
			if not engine:
				if since >= 5:
					break
			else:
				var clock: float = view.get("_clock")
				if out["rise"] < 0 and clock > clock0 + 0.000000001:
					out["rise"] = since
				if out["rise"] >= 0 and clock - t0 >= OpponentView.DISARM_FLY_TIME - 0.000001:
					out["fly_ticks"] = since - int(out["rise"]) + 1
					break
		bot.update()
	return out


# ================================================================ T528 (R08g C1)

## 짧은 틈 감점 칸(short_penalty)이 생기기 전과 뒤(칸 0)가 같은 글 · 같은 수를 내는지 못 박는다. 기대는 손으로 따진 값이라 어긋나면 실제 값이 찍힌다.
func t528_zero_same() -> String:
	var errs: Array[String] = []
	var d := T528_DESCRIBE
	var sl := T528_SHORT_LINE
	var loosen := NOTE
	# ① 기회 셋으로 끝.
	var e1: Array = _gap(1.0, 1.40, AR.GRAZE) + _gap(4.0, 1.40, AR.GRAZE) + _gap(7.0, 1.40, AR.GRAZE)
	_t528_row(errs, "①", _cond(3), e1, DT.EndReason.CONDITION, 100,
			["칼을 쳐냈다 3/3", "받아넘긴 틈 3번 · 그 틈에 손 3번(닿음 3 · 늦음 0 · 짧은 틈 0)"], [loosen, loosen, ""], d)
	# ② 짧은 틈 둘(여유 0.30 스침 · 여유 -0.20 막힘) + 기회 셋으로 끝.
	var e2: Array = _gap(1.0, 1.00, AR.GRAZE) + _gap(3.0, 0.50, AR.BLOCKED) + _gap(5.0, 1.40, AR.GRAZE) + _gap(8.0, 1.40, AR.GRAZE) + _gap(11.0, 1.40, AR.GRAZE)
	_t528_row(errs, "②", _cond(3), e2, DT.EndReason.CONDITION, 100,
			["칼을 쳐냈다 3/3", "받아넘긴 틈 5번 · 그 틈에 손 5번(닿음 3 · 늦음 0 · 짧은 틈 2)", sl], ["", "", loosen, loosen, ""], d)
	# ③ 짧은 틈 하나 + 기회 하나에서 시간 초과.
	var e3: Array = _gap(1.0, 1.00, AR.GRAZE) + _gap(4.0, 1.40, AR.GRAZE)
	_t528_row(errs, "③", _cond(3), e3, DT.EndReason.TIME_UP, 0,
			["칼을 쳐내지 못했다 1/3 — 0점", "받아넘긴 틈 2번 · 그 틈에 손 2번(닿음 1 · 늦음 0 · 짧은 틈 1)", sl], ["", loosen], d)
	# ④ 출혈 하나 + 짧은 틈 하나 + 기회 셋.
	var e4: Array = [_ev_attack(0.5, AR.HIT, DT.Part.TORSO)] + _gap(2.0, 1.00, AR.GRAZE) + _gap(5.0, 1.40, AR.GRAZE) + _gap(8.0, 1.40, AR.GRAZE) + _gap(11.0, 1.40, AR.GRAZE)
	_t528_row(errs, "④", _cond(3), e4, DT.EndReason.CONDITION, 60,
			["칼을 쳐냈다 3/3", "피를 봤다 1번 — -40", "받아넘긴 틈 4번 · 그 틈에 손 4번(닿음 3 · 늦음 0 · 짧은 틈 1)", sl], ["", "", loosen, loosen, ""], d)
	# ⑤ graze_penalty 10 사본: 짧은 틈의 스침이 '밖의 스침'으로 센다(칸 0에서 지금의 셈).
	var strict := _cond(3)
	strict.graze_penalty = 10
	var e5: Array = _gap(1.0, 1.00, AR.GRAZE) + _gap(4.0, 1.40, AR.GRAZE) + _gap(7.0, 1.40, AR.GRAZE) + _gap(10.0, 1.40, AR.GRAZE)
	_t528_row(errs, "⑤", strict, e5, DT.EndReason.CONDITION, 90,
			["칼을 쳐냈다 3/3", "무장 해제 밖의 스침 1회 — -10", "받아넘긴 틈 4번 · 그 틈에 손 4번(닿음 3 · 늦음 0 · 짧은 틈 1)", sl], ["", loosen, loosen, ""], d)
	return _result(errs)


func _t528_row(errs: Array[String], tag: String, cond: DisarmCondition, events: Array, end_reason: DT.EndReason, want_score: int,
		want_lines: Array, want_notes: Array, want_describe: String) -> void:
	var rec := _record(events, end_reason)
	_expect(errs, cond.describe() == want_describe, "[%s describe] 실제 '%s' / 기대 '%s'" % [tag, cond.describe(), want_describe])
	_expect(errs, cond.evaluate(rec) == want_score, "[%s evaluate] 실제 %d / 기대 %d" % [tag, cond.evaluate(rec), want_score])
	var got_lines := cond.explain(rec)
	_expect(errs, str(got_lines) == str(want_lines), "[%s explain] 실제 %s / 기대 %s" % [tag, str(got_lines), str(want_lines)])
	var got_notes: Array = []
	for i in events.size():
		if events[i]["type"] == DuelRecord.ATTACK:
			got_notes.append(cond.attack_note(_record(events.slice(0, i + 1))))
	_expect(errs, str(got_notes) == str(want_notes), "[%s attack_note] 실제 %s / 기대 %s" % [tag, str(got_notes), str(want_notes)])


# ================================================================ T529 · T531 (R08g C2)

func _c529(needed := 3) -> DisarmCondition:
	var c := _cond(needed)
	c.short_penalty = 10
	c.partial_scores = PackedInt32Array([0, 20, 40])
	return c


## 짧은 틈(여유 0.30)에 손 스침 n번.
func _t529_shorts(n: int, t0: float) -> Array:
	var out: Array = []
	for i in n:
		out.append_array(_gap(t0 + 3.0 * i, 1.00, AR.GRAZE))
	return out


## 기회(여유 0.70)에 손 스침 n번.
func _t529_opens(n: int, t0: float) -> Array:
	var out: Array = []
	for i in n:
		out.append_array(_gap(t0 + 3.0 * i, 1.40, AR.GRAZE))
	return out


func _t529_score(errs: Array[String], tag: String, cond: DisarmCondition, events: Array, reason: DT.EndReason, want: int) -> void:
	var got := cond.evaluate(_record(events, reason))
	_expect(errs, got == want, "[%s] 점수 실제 %d / 기대 %d" % [tag, got, want])


func t529_short_penalty() -> String:
	var errs: Array[String] = []
	var done := DT.EndReason.CONDITION
	# ① 끝낸 판: 하나 90 · 둘 80 · 셋 75(한도) · 넷 75.
	var want_by_count := [100, 90, 80, 75, 75]
	for n in 5:
		_t529_score(errs, "① 짧은 틈 %d" % n, _c529(), _t529_shorts(n, 1.0) + _t529_opens(3, 20.0), done, int(want_by_count[n]))
	# ② 못 끝낸 판은 부분 점수 그대로(기회 하나 → 20).
	_t529_score(errs, "② 못 끝냄", _c529(), _t529_shorts(2, 1.0) + _t529_opens(1, 20.0), DT.EndReason.TIME_UP, 20)
	# ③ 출혈과 함께: 하나 + 셋 → 35, 둘 + 셋 → 1(바닥), 셋 → 0 그대로.
	var hit := _ev_attack(0.5, AR.HIT, DT.Part.TORSO)
	var tail: Array = _t529_shorts(3, 2.0) + _t529_opens(3, 20.0)
	_t529_score(errs, "③ 출혈 1", _c529(), [hit] + tail, done, 35)
	_t529_score(errs, "③ 출혈 2", _c529(), [hit, _ev_attack(0.6, AR.HIT, DT.Part.TORSO)] + tail, done, 1)
	_t529_score(errs, "③ 출혈 3", _c529(), [hit, _ev_attack(0.6, AR.HIT, DT.Part.TORSO), _ev_attack(0.7, AR.HIT, DT.Part.TORSO)] + tail, done, 0)
	# ④ 안 세는 틈: 늦음 · 헛침(누름만) · 다른 곳 · 밀치기로 취소된 짧은 틈.
	var uncounted: Array = _gap(1.0, 1.40, AR.BLOCKED) + _gap(4.0, 1.40) + _gap(7.0, 1.00, AR.GRAZE, DT.Part.TORSO)
	uncounted += [_ev_strike(10.0, SR.PARRIED, 1.00), _ev_press(10.1), {"type": DuelRecord.SHOVE, "t": 10.2, "cancelled_attack": true}]
	var cond4 := _c529()
	_t529_score(errs, "④ 안 세는 틈", cond4, uncounted + _t529_opens(3, 20.0), done, 100)
	_expect(errs, cond4._short_presses(cond4.chances(_record(uncounted))) == 0, "[④] 안 세는 틈을 짧은 틈으로 셈 — %s" % str(_outcomes(cond4, _record(uncounted))))
	# ⑤ 여유 딱 0.5는 기회다.
	var edge := _record(_gap(1.0, 1.2, AR.GRAZE) + _gap(4.0, 1.2, AR.GRAZE) + _gap(7.0, 1.2, AR.GRAZE), done)
	_expect(errs, str(_outcomes(_c529(), edge)) == str([&"disarm", &"disarm", &"disarm"]), "[⑤] 여유 0.5 갈래 %s" % str(_outcomes(_c529(), edge)))
	_t529_score(errs, "⑤ 딱 0.5", _c529(), edge.events, done, 100)
	# ⑥ attack_note: -10 · -10 · -5 · 짧은 틈 · 손이 풀렸다 둘 · 끝.
	var e6: Array = _t529_shorts(4, 1.0) + _t529_opens(3, 20.0)
	var got_notes: Array = []
	for i in e6.size():
		if e6[i]["type"] == DuelRecord.ATTACK:
			got_notes.append(_c529().attack_note(_record(e6.slice(0, i + 1))))
	var want_notes := ["짧은 틈 — -10", "짧은 틈 — -10", "짧은 틈 — -5", "짧은 틈", NOTE, NOTE, ""]
	_expect(errs, str(got_notes) == str(want_notes), "[⑥ attack_note] 실제 %s / 기대 %s" % [str(got_notes), str(want_notes)])
	var zero := _cond(3)
	var zero_notes: Array = []
	for i in e6.size():
		if e6[i]["type"] == DuelRecord.ATTACK:
			zero_notes.append(zero.attack_note(_record(e6.slice(0, i + 1))))
	_expect(errs, str(zero_notes) == str(["", "", "", "", NOTE, NOTE, ""]), "[⑥ 칸 0] attack_note 실제 %s" % str(zero_notes))
	# ⑦ explain: 줄과 (한도), 못 끝낸 판에는 줄이 없다.
	var two := _c529().explain(_record(_t529_shorts(2, 1.0) + _t529_opens(3, 20.0), done))
	_expect(errs, two.size() >= 2 and two[1] == "짧은 틈에 손 2번 — -20", "[⑦ 둘] 실제 %s" % str(two))
	var four := _c529().explain(_record(_t529_shorts(4, 1.0) + _t529_opens(3, 30.0), done))
	_expect(errs, four.size() >= 2 and four[1] == "짧은 틈에 손 4번 — -25(한도)", "[⑦ 넷] 실제 %s" % str(four))
	for line in _c529().explain(_record(_t529_shorts(2, 1.0) + _t529_opens(1, 20.0), DT.EndReason.TIME_UP)):
		_expect(errs, not line.begins_with("짧은 틈에 손"), "[⑦ 못 끝냄] 감점 줄이 섬 '%s'" % line)
	# ⑧ describe: 칸 0은 지금 글, 칸 10은 구절이 붙고 HUD 칸(310px · 16pt · 74)과 연습 카드 줄 수 안에 든다.
	_expect(errs, _cond(3).describe() == T528_DESCRIBE, "[⑧ 칸 0] describe 실제 '%s'" % _cond(3).describe())
	var body := load(BODY_FONT) as Font
	for needed in range(1, 7):
		var text := _c529(needed).describe()
		_expect(errs, text.contains("-10"), "[⑧ %d] 구절이 없다 '%s'" % [needed, text])
		var height := body.get_multiline_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, 310, 16).y
		var lines := SelectScript.text_lines(text, 16, 310.0)
		_expect(errs, height <= 74.0, "[⑧ %d] HUD 조건 글 높이 %.0f (74 안이어야 함) '%s'" % [needed, height, text])
		_expect(errs, lines <= SelectScript.COND_LINES, "[⑧ %d] 조건 글 %d줄 (한도 %d)" % [needed, lines, SelectScript.COND_LINES])
	# ⑨ graze_penalty와 함께: 짧은 틈의 스침은 스침 감점에서 빠지고, 다른 곳의 스침만 센다(100 − 10 − 10).
	var both := _c529()
	both.graze_penalty = 10
	var e9: Array = _gap(1.0, 1.00, AR.GRAZE) + _gap(4.0, 1.00, AR.GRAZE, DT.Part.TORSO) + _t529_opens(3, 20.0)
	_t529_score(errs, "⑨ 둘 다", both, e9, done, 80)
	var lines9 := both.explain(_record(e9, done))
	_expect(errs, str(lines9).contains("무장 해제 밖의 스침 1회 — -10") and str(lines9).contains("짧은 틈에 손 1번 — -10"), "[⑨ explain] 실제 %s" % str(lines9))
	return _result(errs)


func _t531_run(penalty: int) -> Dictionary:
	var thrust := _scene_opp(&"thrust")
	var cond := _cond(2)
	cond.short_penalty = penalty
	var duel := _spawn(_scene_commission(thrust, cond), thrust)
	var core: DuelCore = duel.get("core")
	var view: OpponentView = duel.get("_opponent_view")
	var bot := Bot.new(core, _scene_cfg(_guard_parry, thrust.sword_side, 0.0, true))
	var out := {"found": false, "last": &"", "text": ""}
	for i in 4000:
		duel.call("advance", DELTA)
		if not core.record.of_type(DuelRecord.ATTACK).is_empty():
			var all := cond.chances(core.record)
			out["found"] = true
			out["last"] = all[all.size() - 1]["outcome"] if not all.is_empty() else &""
			out["text"] = String(view.get("_deflect_text"))
			break
		if core.ended:
			break
		bot.update()
	return out


func t531_short_note_scene() -> String:
	var errs: Array[String] = []
	var on := _t531_run(10)
	_expect(errs, on["found"], "[① 칸 10] 내 첫 공격이 판정되지 않았다")
	if on["found"]:
		_expect(errs, on["last"] == DisarmCondition.OUT_SHORT, "[① 칸 10] 마지막 기회의 갈래 '%s' (기대 short) — 거짓 통과를 막는 앞 단언" % str(on["last"]))
		_expect(errs, on["text"] == "짧은 틈 — -10", "[① 칸 10] 받아넘김 자리 글 '%s' (기대 '짧은 틈 — -10')" % on["text"])
	var off := _t531_run(0)
	_expect(errs, off["found"], "[② 칸 0] 내 첫 공격이 판정되지 않았다")
	if off["found"]:
		_expect(errs, off["last"] == DisarmCondition.OUT_SHORT, "[② 칸 0] 마지막 기회의 갈래 '%s' (기대 short)" % str(off["last"]))
		_expect(errs, off["text"] != "짧은 틈 — -10", "[② 칸 0] 칸이 0인데 글 '%s'가 뜸" % off["text"])
	return _result(errs)


# ================================================================ T530 (R08g C3)

const T530_FILES := ["sister_sword.tres", "lace_4.tres", "relic_4.tres", "town_gown_2.tres", "wedding_1.tres", "silvio_scale.tres", "edict_anselmo.tres", "matteo_signature_declined.tres", "matteo_signature_failed.tres", "matteo_signature_kept.tres", "silvio_band.tres", "inn_3.tres", "leaflet_4.tres", "gambler_tent.tres", "silvio_pepper.tres", "widow_1.tres", "lastsheath_3.tres", "giovanna_inlaw.tres", "unended_zanobi.tres", "debt_4.tres", "ines_crowd.tres", "well_woodpile.tres"]
const T530_TRIAL := "res://tests/fixtures/bastiano/disarm_trial.tres"
const ECONOMY_PATH := "res://data/economy_rules.tres"


func t530_short_data() -> String:
	var errs: Array[String] = []
	var economy := load(ECONOMY_PATH) as EconomyRules
	_expect(errs, economy != null, "[③] economy_rules를 읽지 못함")
	var body := load(BODY_FONT) as Font
	var seen: Array[String] = []
	for commission in CommissionLibrary.load_tree(COMMISSION_DIR):
		for condition in commission.conditions:
			if not condition is DisarmCondition:
				continue
			var d := condition as DisarmCondition
			var tag := commission.resource_path.get_file()
			seen.append(tag)
			_expect(errs, d.short_penalty == 10 and d.short_penalty_max == 25 and d.graze_penalty == 0,
				"[② %s] short_penalty %d · max %d · graze %d (기대 10 · 25 · 0)" % [tag, d.short_penalty, d.short_penalty_max, d.graze_penalty])
			if economy != null:
				_expect(errs, d.short_penalty_max < 100 - economy.tip_floor, "[③ %s] 한도 %d가 100 − tip_floor(%d)보다 작지 않다" % [tag, d.short_penalty_max, economy.tip_floor])
			var lines := SelectScript.condition_lines(commission)
			_expect(errs, lines <= SelectScript.COND_LINES, "[④ %s] 조건 글 %d줄 (한도 %d)" % [tag, lines, SelectScript.COND_LINES])
			var height := body.get_multiline_string_size("\n".join(commission.describe()), HORIZONTAL_ALIGNMENT_LEFT, 310, 16).y
			_expect(errs, height <= 74.0, "[⑤ %s] HUD 조건 글 높이 %.0f (74 안이어야 함)" % [tag, height])
	seen.sort()
	var want: Array[String] = []
	for file in T530_FILES:
		want.append(file)
	want.sort()
	_expect(errs, seen == want, "[①] 짧은 틈 감점을 가진 무장 해제 의뢰 집합 %s (기대 %s)" % [str(seen), str(want)])
	var trial := load(T530_TRIAL) as Commission
	_expect(errs, trial != null and trial.conditions.size() == 1 and trial.conditions[0] is DisarmCondition, "[⑥] disarm_trial을 읽지 못함 · 조건이 DisarmCondition 하나가 아님")
	if trial != null and trial.conditions.size() == 1 and trial.conditions[0] is DisarmCondition:
		_expect(errs, (trial.conditions[0] as DisarmCondition).short_penalty == 0, "[⑥] disarm_trial의 short_penalty가 0이 아님")
	return _result(errs)
