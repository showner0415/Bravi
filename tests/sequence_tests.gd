extends RefCounted
## T513: 차례 셈(계획 R08b C1, 결정 5011~5019). 메모리의 SequenceCondition과 손으로 지은 기록만 쓴다(로드한 자원 0).

const DT := preload("res://scripts/duel/duel_types.gd")
const ChainTests := preload("res://tests/chain_tests.gd")
const SequelTests := preload("res://tests/sequel_tests.gd")
const ChapterTests := preload("res://tests/chapter_tests.gd")

const AR := DT.AttackResult
const PART := DT.Part

const G := AR.GRAZE
const H := AR.HIT


func list(_tree: SceneTree) -> Array:
	return [
		{"id": "T513", "name": "차례 셈: 단계 채움 · 어김 · 건너뜀 · 다른 곳 유효타 · 끝 · 글 · 게이지 · 받아넘김 글 · 조합 열쇠", "fn": t513_sequence_math},
	]


func cleanup() -> void:
	pass


func _expect(errs: Array[String], cond: bool, msg: String) -> void:
	if not cond:
		errs.append(msg)


func t513_sequence_math() -> String:
	var errs: Array[String] = []
	var a := _cond([[PART.SWORD_ARM, false], [PART.HEAD, true]])
	var b := _cond([[PART.LEGS, true], [PART.TORSO, true]])
	var c := _cond([[PART.TORSO, false], [PART.LEGS, false], [PART.HEAD, true]])
	# ① 대본 여섯(계획 T490 새 줄의 손셈) — 점수와 check_end가 처음 서는 자리
	_script(errs, "①해냄A", a, [[G, PART.TORSO], [G, PART.SWORD_ARM], [H, PART.HEAD]], 100, 2)
	_script(errs, "①거꾸로A", a, [[G, PART.HEAD], [G, PART.SWORD_ARM], [H, PART.HEAD]], 75, 2)
	_script(errs, "①빠짐A", a, [[G, PART.TORSO], [H, PART.HEAD]], 50, 1)
	_script(errs, "①해냄B", b, [[G, PART.LEGS], [H, PART.LEGS], [H, PART.TORSO]], 100, 2)
	_script(errs, "①거꾸로B", b, [[G, PART.TORSO], [H, PART.LEGS], [H, PART.TORSO]], 75, 2)
	_script(errs, "①빠짐B", b, [[G, PART.LEGS], [H, PART.TORSO]], 50, 1)
	# ② 다른 곳 유효타
	_script(errs, "②", a, [[G, PART.SWORD_ARM], [H, PART.TORSO], [H, PART.HEAD]], 70, 2)
	# ③ 같은 단계 두 번
	_script(errs, "③스침", a, [[G, PART.SWORD_ARM], [G, PART.SWORD_ARM], [H, PART.HEAD]], 100, 2)
	_script(errs, "③유효타", a, [[G, PART.SWORD_ARM], [H, PART.SWORD_ARM], [H, PART.HEAD]], 70, 2)
	# ④ 유효타 단계의 스침은 못 채움
	_script(errs, "④", b, [[G, PART.LEGS], [H, PART.TORSO]], 50, 1)
	var rec4 := _rec([[G, PART.LEGS], [H, PART.TORSO]], DT.EndReason.CONDITION)
	_expect(errs, b.check_end(rec4) == "몸통에 유효타 — 차례를 건너뜀", "[④] 끝 글: %s" % b.check_end(rec4))
	# ⑤ 안 끝남
	var rec5 := _rec([[G, PART.SWORD_ARM]], DT.EndReason.TIME_UP)
	_expect(errs, a.evaluate(rec5) == 0 and a.check_end(rec5) == "", "[⑤] 팔 스침만: %d / %s" % [a.evaluate(rec5), a.check_end(rec5)])
	_expect(errs, a.check_end(_rec([[G, PART.HEAD]], DT.EndReason.NONE)) == "", "[⑤] 머리 스침은 끝내지 않는다")
	# ⑥ 끝난 뒤는 안 센다
	_script(errs, "⑥", a, [[G, PART.SWORD_ARM], [H, PART.HEAD], [H, PART.TORSO]], 100, 1)
	# ⑦ 바닥
	var floor_events: Array = []
	for i in 5:
		floor_events.append([G, PART.HEAD])
	floor_events.append_array([[G, PART.SWORD_ARM], [H, PART.HEAD]])
	_script(errs, "⑦", a, floor_events, 0, 6)
	# ⑧ 세 단계
	_script(errs, "⑧어김", c, [[G, PART.LEGS], [G, PART.TORSO], [G, PART.LEGS], [H, PART.HEAD]], 75, 3)
	_script(errs, "⑧하나 건너뜀", c, [[G, PART.TORSO], [H, PART.HEAD]], 50, 1)
	_script(errs, "⑧둘 건너뜀", c, [[H, PART.HEAD]], 0, 0)
	_script(errs, "⑧머리 어김", c, [[G, PART.HEAD], [G, PART.TORSO], [G, PART.LEGS], [H, PART.HEAD]], 75, 3)
	# ⑨ 조합 열쇠
	var keyed := _commission(a)
	var other := _commission(_cond([[PART.HEAD, false], [PART.SWORD_ARM, true]]))
	var ck := ChainTests.new()
	var sk := SequelTests.new()
	var hk := ChapterTests.new()
	var key_pairs := [
		[ck._combo_key(keyed), ck._combo_key(other)],
		[sk._combo_key(keyed), sk._combo_key(other)],
		[hk._combo_key(keyed), hk._combo_key(other)],
	]
	for i in key_pairs.size():
		var pair: Array = key_pairs[i]
		_expect(errs, str(pair[0]) != str(pair[1]), "[⑨ %d] 앞 부위가 다른 두 판의 열쇠가 같다: %s" % [i, str(pair[0])])
	_expect(errs, str(key_pairs[0][0]).contains("sequence_condition.gd:%d" % PART.SWORD_ARM), "[⑨] chain 열쇠: %s" % str(key_pairs[0][0]))
	_expect(errs, str(key_pairs[1][0]).contains("sequence_condition.gd:%d" % PART.SWORD_ARM), "[⑨] sequel 열쇠: %s" % str(key_pairs[1][0]))
	_expect(errs, str(key_pairs[2][0]).contains("sequence_condition.gd") and str(key_pairs[2][0]).contains("|%d|" % PART.SWORD_ARM), "[⑨] chapter 열쇠: %s" % str(key_pairs[2][0]))
	# ⑩ 키 빠진 이벤트 · 다른 종류 · 막힘 · 헛침
	var odd := DuelRecord.new()
	odd.add({"type": DuelRecord.ATTACK, "t": 1.0})
	odd.add({"type": DuelRecord.STRIKE, "t": 2.0, "result": DT.StrikeResult.HIT, "part": PART.HEAD})
	odd.add({"type": DuelRecord.ATTACK, "t": 3.0, "result": AR.BLOCKED, "part": PART.HEAD})
	odd.add({"type": DuelRecord.ATTACK, "t": 4.0, "result": AR.WHIFF, "part": PART.HEAD})
	var w10: Dictionary = a.walk(odd)
	_expect(errs, int(w10["next"]) == 0 and int(w10["breaches"]) == 0 and int(w10["skipped"]) == 0 and int(w10["strays"]) == 0 and not w10["finished"], "[⑩] 걸으면 안 되는 이벤트가 셈에 들었다: %s" % str(w10))
	# ⑪ 기본값
	var rec0 := _rec([], DT.EndReason.TIME_UP)
	_expect(errs, a.penalty(rec0) == 0 and a.breach_note({}) == "" and a.warning_now(DT.Direction.CENTER, DT.Distance.ENGAGE) == "", "[⑪] 덧조건 함수 기본값")
	_expect(errs, not a.forbids_retreat() and not a.spares_injury_duel(), "[⑪] forbids_retreat · spares_injury_duel 기본값")
	_expect(errs, a.stagger_hint(rec0) == "" and a.opening_hint(rec0, 0.3) == "" and a.end_moment(rec0) == &"", "[⑪] 귀띔 · end_moment 기본값")
	# ⑫ 글
	var want_describe := "차례 — 칼 든 팔 스침, 그다음 머리 유효타. 뒤 부위는 먼저 스쳐도 감점, 건너뛰어도 감점."
	_expect(errs, a.describe() == want_describe, "[⑫] describe: %s" % a.describe())
	var clean := _rec([[G, PART.SWORD_ARM], [H, PART.HEAD]], DT.EndReason.CONDITION)
	_expect(errs, a.explain(clean) == ["머리에 유효타 — 100점에서 시작", "차례를 지켰다 — 감점 없음"], "[⑫] explain 깨끗: %s" % str(a.explain(clean)))
	var stray := _rec([[G, PART.SWORD_ARM], [H, PART.TORSO], [H, PART.HEAD]], DT.EndReason.CONDITION)
	_expect(errs, a.explain(stray) == ["머리에 유효타 — 100점에서 시작", "다른 곳 유효타 1회 — -30"], "[⑫] explain 다른 곳: %s" % str(a.explain(stray)))
	var breached := _rec([[G, PART.HEAD], [G, PART.HEAD], [G, PART.SWORD_ARM], [H, PART.HEAD]], DT.EndReason.CONDITION)
	_expect(errs, a.explain(breached) == ["머리에 유효타 — 100점에서 시작", "차례 어김 2번 — -25 x 2"], "[⑫] explain 어김: %s" % str(a.explain(breached)))
	_expect(errs, b.explain(rec4) == ["몸통에 유효타 — 100점에서 시작", "건너뛴 단계 1 — -50"], "[⑫] explain 건너뜀: %s" % str(b.explain(rec4)))
	_expect(errs, a.explain(rec5) == ["머리에 유효타를 넣지 못했다 — 0점"], "[⑫] explain 못 끝냄: %s" % str(a.explain(rec5)))
	_meter(errs, a, rec0, 0, "0/2 다음 칼 든 팔 스침")
	_meter(errs, a, _rec([[G, PART.SWORD_ARM]], DT.EndReason.NONE), 50, "1/2 다음 머리 유효타")
	_meter(errs, a, clean, 100, "2/2")
	_meter(errs, a, _rec([[G, PART.TORSO], [H, PART.HEAD]], DT.EndReason.CONDITION), 0, "0/2")
	_note(errs, a, [[G, PART.SWORD_ARM]], "차례 1/2 — 다음 머리")
	_note(errs, a, [[G, PART.HEAD]], "차례 어김 — -25")
	_note(errs, a, [[G, PART.TORSO]], "")
	_note(errs, a, [[G, PART.SWORD_ARM], [H, PART.TORSO]], "")
	_note(errs, a, [[G, PART.SWORD_ARM], [H, PART.HEAD]], "")
	_note(errs, a, [[G, PART.SWORD_ARM], [AR.WHIFF, PART.SWORD_ARM]], "")
	return "OK" if errs.is_empty() else " / ".join(errs)


## 대본 하나: 마지막까지의 점수와, check_end가 처음 서는 이벤트의 자리(end_index, 서지 않으면 -1).
func _script(errs: Array[String], label: String, cond: SequenceCondition, events: Array, want_score: int, end_index: int) -> void:
	var rec := _rec(events, DT.EndReason.CONDITION)
	_expect(errs, cond.evaluate(rec) == want_score, "[%s] 점수 %d, 기대 %d" % [label, cond.evaluate(rec), want_score])
	var first := -1
	for i in events.size():
		if cond.check_end(_rec(events.slice(0, i + 1), DT.EndReason.NONE)) != "":
			first = i
			break
	_expect(errs, first == end_index, "[%s] check_end가 처음 서는 자리 %d, 기대 %d" % [label, first, end_index])


func _meter(errs: Array[String], cond: SequenceCondition, rec: DuelRecord, value: int, text: String) -> void:
	var m := cond.live_meter(rec)
	_expect(errs, int(m.get("value", -1)) == value and str(m.get("text", "")) == text, "[⑫ live_meter] %s" % str(m))


func _note(errs: Array[String], cond: SequenceCondition, events: Array, want: String) -> void:
	var got := cond.attack_note(_rec(events, DT.EndReason.NONE))
	_expect(errs, got == want, "[⑫ attack_note] '%s', 기대 '%s'" % [got, want])


## parts는 [부위, 유효타 단계인가] 쌍의 배열.
func _cond(parts: Array) -> SequenceCondition:
	var cond := SequenceCondition.new()
	for pair: Array in parts:
		var step := SequenceStep.new()
		step.part = pair[0] as DT.Part
		step.need_hit = bool(pair[1])
		cond.steps.append(step)
	return cond


func _commission(cond: SequenceCondition) -> Commission:
	var commission := Commission.new()
	commission.conditions.append(cond)
	return commission


## events는 [결과, 부위] 쌍의 배열(ATTACK만).
func _rec(events: Array, reason: int) -> DuelRecord:
	var rec := DuelRecord.new()
	var t := 1.0
	for pair: Array in events:
		rec.add({"type": DuelRecord.ATTACK, "t": t, "result": pair[0], "part": pair[1], "direction": DT.Direction.CENTER, "height": DT.Height.MID,
			"distance": DT.Distance.ENGAGE, "pressed_distance": DT.Distance.ENGAGE, "lunge": false})
		t += 1.0
	rec.elapsed = t
	if reason != DT.EndReason.NONE:
		rec.ended = true
		rec.end_reason = reason
	return rec
