extends RefCounted
## T595 · T596 · T597: R13f 첫 닿음(결정 5431~5435). 칸이 비면 그대로 · 첫 닿음의 뜻 · 셈 · 글 · 순간 열쇠 · 돈 / 데이터 규칙 / 화면.
## 로드한 자원은 고치지 않는다(사본을 고친다).
## T636: 첫선(E3 v2.1, 결정 5519) — 1일차 에밀리오 칸 0 · 1~3일 목록 밖 · 1~30일 흥정 0.

const DT := preload("res://scripts/duel/duel_types.gd")
const Day := preload("res://tests/day_tests.gd")
const Scripts := preload("res://tests/score_script_tests.gd")
const Twin := preload("res://tests/twin_scripts.gd")
const States := preload("res://tests/opponent_states.gd")
const Settlement := preload("res://scripts/economy/settlement.gd")
const SelectScript := preload("res://scripts/commission/commission_select.gd")

const AR := DT.AttackResult
const PART := DT.Part

const COMMISSION_DIR := "res://data/commissions"
const TRIAL_DIR := "res://data/trials"
const LEGS_PATH := "res://data/trials/r13f_touch_legs.tres"
const HAND_PATH := "res://data/trials/r13f_touch_hand.tres"
const SPREAD_PATH := "res://data/trials/r13d_intent_spread.tres"
const FIRST_PATH := "res://data/commissions/first_blood.tres"
const RULES_PATH := "res://data/duel_rules.tres"
const WEAPON_PATH := "res://data/weapons/rapier.tres"
const OPPONENT_PATH := "res://data/opponents/opponent_01.tres"
const SCHEDULE_PATH := "res://data/day_schedule.tres"
const FIRST_AGAIN_PATH := "res://data/commissions/variants/first_blood_again.tres"
const FIRST_GOWN_PATH := "res://data/commissions/variants/first_blood_pre_gown.tres"

const OLD_DESCRIBE := "첫 피 — 유효타만 본다. 상대의 몸통·팔·손·다리에 유효타 한 번. 머리를 치면 감점."
const PRACTICE_WIDTH := 740.0
const DETAIL_HEIGHT := 290.0
## 진짜 판 가운데 칸이 있는 것의 표(R13k가 고친다). 지금은 시험 판 둘뿐.
const REAL_TOUCH_TABLE: Array[String] = ["variants/proxy_challenge"]
## 첫 칼이 어긋난 판의 점수 V(R13k2 5526, 사용자 답 70). 값이 바뀌면 여기 한 줄.
const MISS_SCORE := 70

var _tree: SceneTree
var _d := Day.new()
var _s := Scripts.new()


func list(tree: SceneTree) -> Array:
	_tree = tree
	_d.set("_tree", tree)
	return [
		{"id": "T595", "name": "첫 닿음: 칸이 비면 그대로 · 첫 닿음의 뜻 · 셈 · 글 · 순간 열쇠 · 돈", "fn": t595_frame},
		{"id": "T596", "name": "첫 닿음의 데이터 규칙: 두 트리 · 표 · 쌍둥이 대본 · 반증", "fn": t596_data_rules},
		{"id": "T597", "name": "첫 닿음의 화면: 연습 결과판 · 카드 · 빈틈의 귀띔", "fn": t597_screens},
		{"id": "T636", "name": "첫 닿음의 첫선: 1일차 에밀리오 칸 0 · 1~3일 목록 밖 · 1~30일 흥정 0 · 반증", "fn": t636_first_line},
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

func _load_copy(path: String) -> Commission:
	return (load(path) as Commission).duplicate(true) as Commission


func _touch_cond(c: Commission) -> FirstBloodCondition:
	return c.conditions[0] as FirstBloodCondition


func _ev(t: float, result: int, part: int, extra := {}) -> Dictionary:
	return _s._attack(t, result, part, extra)


func _rec(events: Array, reason := DT.EndReason.CONDITION) -> DuelRecord:
	return _s._record(events, events.size(), reason, 20.0)


## 끝나지 않은 기록(결투 중).
func _open_rec(events: Array) -> DuelRecord:
	return _s._record(events, events.size(), DT.EndReason.NONE, 20.0)


func _economy() -> EconomyRules:
	return _d._duel_rules(3)


func _day_of(commission: Commission, economy: EconomyRules) -> DayState:
	var list_of: Array[Commission] = [commission]
	var data := DayData.new()
	data.commissions = list_of
	return DayState.new(economy, data, null, null, null)


func _settle(commission: Commission, record: DuelRecord) -> Dictionary:
	var economy := _economy()
	var day := _day_of(commission, economy)
	day.accept()
	day.finish_duel(record)
	var result := day.last_result()
	return {"result": result, "words": Settlement.reaction_words(result, economy.tip_floor)}


func _case(label: String, events: Array, score: int, missed: bool, reason := DT.EndReason.CONDITION) -> Dictionary:
	return {"label": label, "events": events, "score": score, "missed": missed, "reason": reason}


func _name_of(part: int) -> String:
	return DT.PART_NAMES[part]


# ================================================================ T595

func t595_frame() -> String:
	var errs: Array[String] = []
	_check_empty(errs)
	_check_meaning(errs)
	_check_words(errs)
	_check_moment(errs)
	_check_money(errs)
	_check_capped(errs)
	return _result(errs)


## ① 칸이 비면 옛 글 · 옛 셈 그대로.
func _check_empty(errs: Array[String]) -> void:
	var base := FirstBloodCondition.new()
	_expect(errs, base.first_touch_parts.is_empty(), "[① 칸] 기본 칸이 비어 있지 않다")
	_expect(errs, base.describe() == OLD_DESCRIBE, "[① describe] 옛 글이 아니다: %s" % base.describe())
	var torso_line := "%s에 유효타 — 100점" % _name_of(PART.TORSO)
	var cases: Array = [
		_case("다리 먼저", [_ev(3.0, AR.GRAZE, PART.LEGS), _ev(20.0, AR.HIT, PART.TORSO)], 100, false),
		_case("팔 먼저", [_ev(3.0, AR.GRAZE, PART.SWORD_ARM), _ev(20.0, AR.HIT, PART.TORSO)], 100, false),
		_case("런지 먼저", [_ev(3.0, AR.GRAZE, PART.SWORD_ARM, {"lunge": true}), _ev(20.0, AR.HIT, PART.TORSO)], 100, false),
		_case("팔 먼저 머리로", [_ev(3.0, AR.GRAZE, PART.SWORD_ARM), _ev(20.0, AR.HIT, PART.HEAD)], 40, false),
		_case("닿음 없음", [], 0, false, DT.EndReason.TIME_UP),
		_case("모자 먼저", [_ev(3.0, AR.GRAZE, PART.HAT), _ev(20.0, AR.HIT, PART.TORSO)], 100, false),
	]
	var lines_of := {
		"다리 먼저": [torso_line], "팔 먼저": [torso_line], "런지 먼저": [torso_line], "모자 먼저": [torso_line],
		"팔 먼저 머리로": ["%s에 유효타 — 위험한 곳이라 %d점" % [_name_of(PART.HEAD), 40]],
		"닿음 없음": ["피를 보지 못했다 — 0점"],
	}
	for entry: Dictionary in cases:
		var label: String = entry["label"]
		var rec := _rec(entry["events"], entry["reason"])
		_expect(errs, base.evaluate(rec) == int(entry["score"]), "[① %s] 셈 %d (기대 %d)" % [label, base.evaluate(rec), int(entry["score"])])
		_expect(errs, str(base.explain(rec)) == str(lines_of[label]), "[① %s] 내역 %s" % [label, str(base.explain(rec))])
		_expect(errs, base.opening_hint(rec, 0.0) == "" and base.attack_note(rec) == "", "[① %s] 귀띔 · 순간 글이 비어 있지 않다" % label)
		_expect(errs, not base.first_touch_missed(rec), "[① %s] 칸이 빈데 어긋남이 참" % label)


## ② 첫 닿음의 뜻 · 셈.
func _check_meaning(errs: Array[String]) -> void:
	var legs := _load_copy(LEGS_PATH)
	var cond := _touch_cond(legs)
	_expect(errs, cond != null and not cond.first_touch_parts.is_empty(), "[② 칸] 다리 판의 칸이 비었다")
	var cases: Array = [
		_case("다리 스침 → 몸통", [_ev(3.0, AR.GRAZE, PART.LEGS), _ev(20.0, AR.HIT, PART.TORSO)], 100, false),
		_case("팔 먼저", [_ev(3.0, AR.GRAZE, PART.SWORD_ARM), _ev(20.0, AR.HIT, PART.TORSO)], MISS_SCORE, true),
		_case("막힘 → 다리", [_ev(3.0, AR.BLOCKED, PART.SWORD_ARM), _ev(5.0, AR.GRAZE, PART.LEGS), _ev(20.0, AR.HIT, PART.TORSO)], 100, false),
		_case("송곳 걸림 → 다리", [_ev(3.0, AR.BLOCKED, PART.SWORD_ARM, {"spiked": true}), _ev(5.0, AR.GRAZE, PART.LEGS), _ev(20.0, AR.HIT, PART.TORSO)], 100, false),
		_case("머리 피함 → 다리", [_ev(3.0, AR.BLOCKED, PART.HEAD, {"dodged": true}), _ev(5.0, AR.GRAZE, PART.LEGS), _ev(20.0, AR.HIT, PART.TORSO)], 100, false),
		_case("헛침 → 다리", [_ev(3.0, AR.WHIFF, PART.TORSO), _ev(5.0, AR.GRAZE, PART.LEGS), _ev(20.0, AR.HIT, PART.TORSO)], 100, false),
		_case("런지 스침(팔) 먼저", [_ev(3.0, AR.GRAZE, PART.SWORD_ARM, {"lunge": true}), _ev(5.0, AR.GRAZE, PART.LEGS), _ev(20.0, AR.HIT, PART.TORSO)], MISS_SCORE, true),
		_case("맞받음(몸통 스침) 먼저", [_ev(3.0, AR.GRAZE, PART.TORSO, {"meet": &"hit"}), _ev(5.0, AR.GRAZE, PART.LEGS), _ev(20.0, AR.HIT, PART.TORSO)], MISS_SCORE, true),
		_case("모자 스침 먼저", [_ev(3.0, AR.GRAZE, PART.HAT), _ev(5.0, AR.GRAZE, PART.LEGS), _ev(20.0, AR.HIT, PART.TORSO)], MISS_SCORE, true),
		_case("팔 먼저 → 머리 유효타", [_ev(3.0, AR.GRAZE, PART.SWORD_ARM), _ev(20.0, AR.HIT, PART.HEAD)], 40, true),
		_case("다리 먼저 → 머리 유효타", [_ev(3.0, AR.GRAZE, PART.LEGS), _ev(20.0, AR.HIT, PART.HEAD)], 40, false),
		_case("닿음 없이 시간 초과", [], 0, false, DT.EndReason.TIME_UP),
		_case("첫 닿음이 곧 다리 유효타", [_ev(3.0, AR.HIT, PART.LEGS)], 100, false),
	]
	for entry: Dictionary in cases:
		var label: String = entry["label"]
		var rec := _rec(entry["events"], entry["reason"])
		_expect(errs, cond.evaluate(rec) == int(entry["score"]), "[② %s] 셈 %d (기대 %d)" % [label, cond.evaluate(rec), int(entry["score"])])
		_expect(errs, cond.first_touch_missed(rec) == bool(entry["missed"]), "[② %s] 어긋남 %s (기대 %s)" % [label, str(cond.first_touch_missed(rec)), str(entry["missed"])])
	var low := _load_copy(LEGS_PATH)
	_touch_cond(low).first_touch_miss_score = 60
	var miss_rec := _rec([_ev(3.0, AR.GRAZE, PART.SWORD_ARM), _ev(20.0, AR.HIT, PART.TORSO)])
	_expect(errs, _touch_cond(low).evaluate(miss_rec) == 60, "[② 상한 60] 셈 %d" % _touch_cond(low).evaluate(miss_rec))


## ③ 글: 조건 글 · 귀띔 · 순간 글 · 내역.
func _check_words(errs: Array[String]) -> void:
	var legs := _load_copy(LEGS_PATH)
	var cond := _touch_cond(legs)
	var want_describe := "첫 피 — 첫 칼은 %s에, 어긋나면 %d점까지. 피는 몸통·팔·손·다리 어디든, 머리는 감점." % [_name_of(PART.LEGS), MISS_SCORE]
	_expect(errs, cond.describe() == want_describe, "[③ describe] %s" % cond.describe())
	var want_hint := "첫 칼은 %s에" % _name_of(PART.LEGS)
	var fresh := _open_rec([])
	_expect(errs, cond.opening_hint(fresh, 0.0) == want_hint, "[③ 귀띔] 첫 닿음 전 '%s'" % cond.opening_hint(fresh, 0.0))
	var touched := _open_rec([_ev(3.0, AR.GRAZE, PART.LEGS)])
	_expect(errs, cond.opening_hint(touched, 0.0) == "", "[③ 귀띔] 첫 닿음 뒤 '%s'" % cond.opening_hint(touched, 0.0))
	var done := _rec([_ev(3.0, AR.GRAZE, PART.SWORD_ARM), _ev(20.0, AR.HIT, PART.TORSO)])
	_expect(errs, cond.opening_hint(done, 0.0) == "", "[③ 귀띔] 끝난 기록 '%s'" % cond.opening_hint(done, 0.0))
	# explain: 유효타 줄 뒤에 첫 칼 줄
	var good_lines := cond.explain(_rec([_ev(3.0, AR.GRAZE, PART.LEGS), _ev(20.0, AR.HIT, PART.TORSO)]))
	_expect(errs, good_lines.size() == 2 and good_lines[1] == "첫 칼 — %s, 바란 대로" % _name_of(PART.LEGS), "[③ 내역] 바란 대로: %s" % str(good_lines))
	var miss_lines := cond.explain(done)
	var want_miss := "첫 칼 — %s, 바란 곳(%s)이 아니라 %d점까지" % [_name_of(PART.SWORD_ARM), _name_of(PART.LEGS), MISS_SCORE]
	_expect(errs, miss_lines.size() == 2 and miss_lines[1] == want_miss, "[③ 내역] 어긋남: %s" % str(miss_lines))
	var blind := cond.explain(_rec([], DT.EndReason.TIME_UP))
	_expect(errs, str(blind) == str(["피를 보지 못했다 — 0점"]), "[③ 내역] 피를 못 본 판: %s" % str(blind))
	# attack_note: 첫 닿음이 기록의 마지막 ATTACK일 때만
	var miss_events: Array = [_ev(3.0, AR.GRAZE, PART.SWORD_ARM), _ev(5.0, AR.GRAZE, PART.LEGS), _ev(20.0, AR.HIT, PART.TORSO)]
	_expect(errs, cond.attack_note(_open_rec(miss_events.slice(0, 1))) == "첫 칼 — 어긋남(%d점까지)" % MISS_SCORE,"[③ 순간] 어긋난 첫 닿음 '%s'" % cond.attack_note(_open_rec(miss_events.slice(0, 1))))
	_expect(errs, cond.attack_note(_open_rec(miss_events.slice(0, 2))) == "", "[③ 순간] 둘째 ATTACK 뒤가 빈 글이 아님")
	var good_events: Array = [_ev(3.0, AR.GRAZE, PART.LEGS), _ev(5.0, AR.GRAZE, PART.LEGS), _ev(20.0, AR.HIT, PART.TORSO)]
	_expect(errs, cond.attack_note(_open_rec(good_events.slice(0, 1))) == "첫 칼 — 바란 대로", "[③ 순간] 바란 첫 닿음 '%s'" % cond.attack_note(_open_rec(good_events.slice(0, 1))))
	_expect(errs, cond.attack_note(_open_rec(good_events.slice(0, 3))) == "", "[③ 순간] 셋째 ATTACK 뒤가 빈 글이 아님")
	_expect(errs, cond.attack_note(_open_rec([_ev(3.0, AR.WHIFF, PART.LEGS)])) == "", "[③ 순간] 닿음 없는 기록이 빈 글이 아님")


## ④ 순간 열쇠 FIRST_TOUCH_MISSED의 holds.
func _check_moment(errs: Array[String]) -> void:
	var legs := _load_copy(LEGS_PATH)
	var line := MomentLine.new()
	line.key = MomentLine.Moment.FIRST_TOUCH_MISSED
	line.line = "가"
	var miss_rec := _rec([_ev(3.0, AR.GRAZE, PART.SWORD_ARM), _ev(20.0, AR.HIT, PART.TORSO)])
	var good_rec := _rec([_ev(3.0, AR.GRAZE, PART.LEGS), _ev(20.0, AR.HIT, PART.TORSO)])
	_expect(errs, line.holds(miss_rec, null, legs.conditions), "[④] 어긋난 기록이 거짓")
	_expect(errs, not line.holds(good_rec, null, legs.conditions), "[④] 바란 대로인 기록이 참")
	_expect(errs, not line.holds(miss_rec, null), "[④] 셋째 인자 없이 참")
	_expect(errs, not line.holds(_rec([], DT.EndReason.TIME_UP), null, legs.conditions), "[④] 빈 기록이 참")


## ⑤ 돈: 어긋난 판은 값을 덜 받고(V ≤ tip_floor면 해낸 판 아님) 순간 줄이 선다.
func _check_money(errs: Array[String]) -> void:
	var legs := _load_copy(LEGS_PATH)
	var economy := _economy()
	var miss := _settle(legs, _rec([_ev(3.0, AR.GRAZE, PART.SWORD_ARM), _ev(5.0, AR.GRAZE, PART.LEGS), _ev(20.0, AR.HIT, PART.TORSO)]))
	var result: Dictionary = miss["result"]
	_expect(errs, int(result["score"]) == MISS_SCORE and bool(result["success"]) == (MISS_SCORE > economy.tip_floor), "[⑤ 어긋남] 충족도 %d · success %s" % [int(result["score"]), str(result["success"])])
	var pay_miss := DayState.payout(MISS_SCORE, 45, 25, economy)
	_expect(errs, int(result["base"]) == int(pay_miss["base"]) and int(result["tip"]) == int(pay_miss["tip"]), "[⑤ 어긋남] 돈 %d / %d (기대 %d / %d)" % [int(result["base"]), int(result["tip"]), int(pay_miss["base"]), int(pay_miss["tip"])])
	_expect(errs, String(result.get("moment_key", "")) == "first_touch_missed", "[⑤ 어긋남] 열쇠 '%s'" % String(result.get("moment_key", "")))
	_expect(errs, String(miss["words"]) == legs.moment_lines[0].line, "[⑤ 어긋남] 정산 말 '%s'" % String(miss["words"]))
	var good := _settle(legs, _rec([_ev(3.0, AR.GRAZE, PART.LEGS), _ev(20.0, AR.HIT, PART.TORSO)]))
	var good_result: Dictionary = good["result"]
	_expect(errs, int(good_result["score"]) == 100, "[⑤ 바란 대로] 충족도 %d" % int(good_result["score"]))
	_expect(errs, not good_result.has("moment_key"), "[⑤ 바란 대로] 열쇠가 있다")
	_expect(errs, String(good["words"]) == legs.success_line, "[⑤ 바란 대로] 정산 말 '%s'" % String(good["words"]))
	_expect(errs, int(result["base"]) > 0, "[⑤ 돈] 어긋난 판의 보수가 0")
	var real_rules: EconomyRules = load("res://data/economy_rules.tres")
	var real_pay := DayState.payout(MISS_SCORE, 100, 30, real_rules)
	_expect(errs, int(real_pay["base"]) > 0 and int(real_pay["base"]) < 100 and int(real_pay["tip"]) > 0 and int(real_pay["tip"]) < 30, "[⑤ 돈] 진짜 돈 규칙에서 어긋난 판이 보수 %d · 팁 %d(둘 다 0보다 크고 전액보다 작아야)" % [int(real_pay["base"]), int(real_pay["tip"])])
	_expect(errs, int(result["base"]) <= int(good_result["base"]) and int(result["tip"]) < int(good_result["tip"]), "[⑤ 돈] 어긋난 판이 100점 판보다 작지 않다")


## ⑥ 어긋남이 점수를 정한 판에서만 첫 칼 줄이 선다(R13k2 5526): 머리 유효타(40)면 판의 partial_line, 팔 스침 뒤 몸통이면 첫 칼 줄.
func _check_capped(errs: Array[String]) -> void:
	var paths: Array[String] = [LEGS_PATH, HAND_PATH]
	for stem in REAL_TOUCH_TABLE:
		paths.append("%s/%s.tres" % [COMMISSION_DIR, stem])
	var tip_floor := _economy().tip_floor
	for path in paths:
		var c := _load_copy(path)
		var tag := path.get_file().get_basename()
		var head := _settle(c, _rec([_ev(3.0, AR.HIT, PART.HEAD)]))
		var head_result: Dictionary = head["result"]
		_expect(errs, not head_result.has("moment_key"), "[⑥ %s] 머리 유효타에 열쇠 '%s'" % [tag, String(head_result.get("moment_key", ""))])
		if c.partial_line != "":
			_expect(errs, String(head["words"]) == c.partial_line, "[⑥ %s] 머리 유효타의 말 '%s'" % [tag, String(head["words"])])
		var arm := _settle(c, _rec([_ev(3.0, AR.GRAZE, PART.SWORD_ARM), _ev(20.0, AR.HIT, PART.TORSO)]))
		var arm_result: Dictionary = arm["result"]
		_expect(errs, int(arm_result["score"]) == MISS_SCORE, "[⑥ %s] 팔 스침 뒤 몸통의 점수 %d" % [tag, int(arm_result["score"])])
		var want := ""
		var band := MomentLine.band_for(MISS_SCORE, tip_floor)
		for l in c.moment_lines:
			var line := l as MomentLine
			if line.band == band and line.key == MomentLine.Moment.FIRST_TOUCH_MISSED:
				want = line.line
				break
		_expect(errs, want != "" and String(arm["words"]) == want, "[⑥ %s] 팔 스침 뒤 몸통의 말 '%s'" % [tag, String(arm["words"])])


# ================================================================ T596

func t596_data_rules() -> String:
	var errs: Array[String] = []
	var all: Array[Commission] = []
	all.append_array(CommissionLibrary.load_tree(COMMISSION_DIR))
	all.append_array(CommissionLibrary.load_tree(TRIAL_DIR))
	var partner_paths := {}
	for c in all:
		if c.partner != null and c.partner.resource_path != "":
			partner_paths[c.partner.resource_path] = true
	var real_seen: Array[String] = []
	var trials := 0
	for c in all:
		var cond := _touch_cond_of(c)
		if cond == null or cond.first_touch_parts.is_empty():
			continue
		var stem := c.resource_path.get_file().get_basename()
		if c.resource_path.begins_with(COMMISSION_DIR):
			real_seen.append(stem)
		else:
			trials += 1
		for p in _rule_problems(c, partner_paths):
			errs.append("[%s] %s" % [stem, p])
		var posture := Twin.posture_of(c)
		var a := cond.evaluate(Twin.record_of(Twin.events_a(posture, Twin.side_of(c), c.opponent_wears_hat)))
		var b := cond.evaluate(Twin.record_of(Twin.events_b(posture)))
		print("INFO T596 %s 부위 %s 상한 %d A %d B %d" % [stem, str(cond.first_touch_parts), cond.first_touch_miss_score, a, b])
	real_seen.sort()
	var expected: Array[String] = []
	for entry in REAL_TOUCH_TABLE:
		expected.append(entry.get_file())
	expected.sort()
	_expect(errs, real_seen == expected, "[표] 칸이 있는 진짜 판이 표와 다르다: %s" % ",".join(real_seen))
	_expect(errs, trials >= 2, "[판] 시험 판이 %d개뿐" % trials)
	# 아는 손 대본(바란 곳 스침 → 바란 곳 유효타)은 만점 — 시험 판이 해낼 수 있는 판이어야 반증이 뜻을 가진다.
	var legs := _load_copy(LEGS_PATH)
	var hand := _load_copy(HAND_PATH)
	_expect(errs, _knows(legs, PART.LEGS), "[대본] 다리 판의 아는 손 대본이 만점이 아니다")
	_expect(errs, _knows(hand, PART.SWORD_HAND), "[대본] 손등 판의 아는 손 대본이 만점이 아니다")
	# 반증: 규칙이 실제로 걸리는가(바탕이 어김 0임을 먼저 단언)
	_expect(errs, _rule_problems(legs, partner_paths).is_empty(), "[반증] 바탕 판(r13f_touch_legs)이 이미 규칙을 어김")
	var with_mod := _load_copy(LEGS_PATH)
	var mods: Array[CommissionCondition] = [ForbidCondition.new()]
	with_mod.modifiers = mods
	_expect(errs, not _rule_problems(with_mod, partner_paths).is_empty(), "[반증] 덧조건을 얹은 사본이 안 걸림")
	var with_intent := _load_copy(LEGS_PATH)
	with_intent.intent = _load_copy(SPREAD_PATH).intent
	_expect(errs, not _rule_problems(with_intent, partner_paths).is_empty(), "[반증] 가산을 얹은 사본이 안 걸림")
	var wants_head := _load_copy(LEGS_PATH)
	_touch_cond(wants_head).first_touch_parts = [PART.HEAD]
	_expect(errs, not _rule_problems(wants_head, partner_paths).is_empty(), "[반증] 머리를 바란 사본이 안 걸림")
	var no_line := _load_copy(LEGS_PATH)
	no_line.moment_lines = []
	_expect(errs, not _rule_problems(no_line, partner_paths).is_empty(), "[반증] 순간 줄을 뺀 사본이 안 걸림")
	var wrong_cap := _load_copy(LEGS_PATH)
	_touch_cond(wrong_cap).first_touch_miss_score = MISS_SCORE + 5
	_expect(errs, not _rule_problems(wrong_cap, partner_paths).is_empty(), "[반증] 상한 %d 사본이 안 걸림" % (MISS_SCORE + 5))
	return _result(errs)


func _touch_cond_of(c: Commission) -> FirstBloodCondition:
	if c.conditions.is_empty():
		return null
	return c.conditions[0] as FirstBloodCondition


## 바란 곳을 스친 뒤 그 곳에 유효타를 넣는 대본이 만점인가.
func _knows(c: Commission, part: int) -> bool:
	var events: Array = [
		Twin._attack(3.0, AR.GRAZE, part, DT.Direction.CENTER, DT.Height.MID),
		Twin._attack(5.0, AR.HIT, part, DT.Direction.CENTER, DT.Height.MID),
	]
	return Twin.perfect(c.conditions, c.modifiers, events, c.intent)


## D4의 규칙 어김 목록(빈 목록이 통과). 칸이 있는 판에만 쓴다.
func _rule_problems(c: Commission, partner_paths: Dictionary) -> Array[String]:
	var out: Array[String] = []
	if c.conditions.size() != 1:
		out.append("본 조건이 %d개" % c.conditions.size())
		return out
	var cond := _touch_cond_of(c)
	if cond == null:
		out.append("본 조건이 첫 피가 아니다")
		return out
	if cond.risky_graze_penalty != 0:
		out.append("머리 스침 감점이 있다")
	if not c.modifiers.is_empty():
		out.append("덧조건이 있다")
	if c.extra_order != null:
		out.append("덤이 있다")
	if c.intent != null:
		out.append("가산이 있다(W6)")
	if c.partner != null:
		out.append("짝이 있다")
	if partner_paths.has(c.resource_path):
		out.append("남의 짝이다")
	if cond.first_touch_parts.is_empty():
		out.append("바란 곳이 비었다")
	if cond.first_touch_parts.has(PART.HEAD) or cond.first_touch_parts.has(PART.HAT):
		out.append("머리 · 모자를 바랐다(E3)")
	if cond.first_touch_miss_score != MISS_SCORE:
		out.append("상한이 %d (기대 %d)" % [cond.first_touch_miss_score, MISS_SCORE])
	var miss_band := MomentLine.band_for(MISS_SCORE, _economy().tip_floor)
	var first_success := -1
	for i in c.moment_lines.size():
		if (c.moment_lines[i] as MomentLine).band == miss_band:
			first_success = i
			break
	if first_success < 0 or (c.moment_lines[first_success] as MomentLine).key != MomentLine.Moment.FIRST_TOUCH_MISSED:
		out.append("어긋난 점수 구간의 첫 줄이 FIRST_TOUCH_MISSED가 아니다")
	var posture := Twin.posture_of(c)
	if Twin.perfect(c.conditions, c.modifiers, Twin.events_a(posture, Twin.side_of(c), c.opponent_wears_hat), c.intent):
		out.append("쌍둥이 대본 A가 만점이다")
	if Twin.perfect(c.conditions, c.modifiers, Twin.events_b(posture), c.intent):
		out.append("쌍둥이 대본 B가 만점이다")
	return out


# ================================================================ T636

func t636_first_line() -> String:
	var errs: Array[String] = []
	var schedule := load(SCHEDULE_PATH) as DaySchedule
	var listed := {}
	for n in range(1, 31):
		var day: DayData = schedule.day_for(n)
		if day == null:
			continue
		for commission in day.commissions:
			if commission == null:
				continue
			var stem := commission.resource_path.get_file().get_basename()
			if not listed.has(stem):
				listed[stem] = [] as Array[int]
			(listed[stem] as Array[int]).append(n)
	var all: Array[Commission] = []
	all.append_array(CommissionLibrary.load_tree(COMMISSION_DIR))
	var real_with_slot := 0
	for c in all:
		var cond := _touch_cond_of(c)
		if cond == null or cond.first_touch_parts.is_empty():
			continue
		real_with_slot += 1
		var stem := c.resource_path.get_file().get_basename()
		var days: Array[int] = []
		if listed.has(stem):
			days.assign(listed[stem])
		for p in _first_line_problems(c, days):
			errs.append("[%s] %s" % [stem, p])
	for path in [FIRST_PATH, FIRST_AGAIN_PATH, FIRST_GOWN_PATH]:
		for p in _first_row_problems(_load_copy(path)):
			errs.append("[① %s] %s" % [path, p])
	if real_with_slot == 0:
		print("INFO T636 칸 있는 진짜 판 0")
	# 반증: 바탕은 어김 0, 사본에 어김을 얹으면 문다.
	var legs := _load_copy(LEGS_PATH)
	var none: Array[int] = []
	_expect(errs, _first_line_problems(legs, none).is_empty(), "[반증] 바탕 판(r13f_touch_legs)이 이미 첫선 규칙을 어김")
	var on_day2: Array[int] = [2]
	_expect(errs, not _first_line_problems(legs, on_day2).is_empty(), "[반증] 2일차 목록에 든 사본이 안 걸림")
	var haggle := _load_copy(LEGS_PATH)
	haggle.haggle_min_stars = 1
	var on_day5: Array[int] = [5]
	_expect(errs, not _first_line_problems(haggle, on_day5).is_empty(), "[반증] 흥정이 열린 채 5일차에 든 사본이 안 걸림")
	var first := _load_copy(FIRST_PATH)
	_touch_cond(first).first_touch_parts = [PART.LEGS]
	_expect(errs, _first_row_problems(_load_copy(FIRST_PATH)).is_empty(), "[반증] 바탕 첫 피가 이미 ①을 어김")
	_expect(errs, not _first_row_problems(first).is_empty(), "[반증] 칸을 넣은 첫 피 사본이 안 걸림")
	return _result(errs)


## ① 1일차 에밀리오 줄(첫 피 셋)은 가산도 첫 닿음 칸도 없다.
func _first_row_problems(c: Commission) -> Array[String]:
	var out: Array[String] = []
	if c.intent != null:
		out.append("가산이 있다")
	var cond := _touch_cond_of(c)
	if cond != null and not cond.first_touch_parts.is_empty():
		out.append("첫 닿음 칸이 있다")
	return out


## 첫선 규칙 어김 목록(빈 목록이 통과) — days_listed는 이 판이 선 1~30번째 날 번호.
func _first_line_problems(c: Commission, days_listed: Array[int]) -> Array[String]:
	var out: Array[String] = []
	var cond := _touch_cond_of(c)
	if cond == null or cond.first_touch_parts.is_empty():
		return out
	for n in days_listed:
		if n <= 3:
			out.append("1~3일 목록에 있다(%d일차)" % n)
	if not days_listed.is_empty() and c.haggle_min_stars != 0:
		out.append("1~30일 목록에 있는데 흥정이 열려 있다(haggle_min_stars %d)" % c.haggle_min_stars)
	return out


# ================================================================ T597

func t597_screens() -> String:
	var errs: Array[String] = []
	_check_result_panel(errs)
	_check_cards(errs)
	_check_hint(errs)
	return _result(errs)


func _show(commission: Commission, record: DuelRecord) -> Dictionary:
	var core := DuelCore.new()
	core.record = record
	core.end_reason = DT.EndReason.OPPONENT_HIT
	var panel := ResultPanel.new()
	panel.show_client_words = true
	_tree.root.add_child(panel)
	panel.show_result(core, commission)
	var label := panel.get("_details") as Label
	var text := label.text
	var font := label.get_theme_font("font")
	var height := font.get_multiline_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, PRACTICE_WIDTH, 20).y
	panel.free()
	return {"text": text, "height": height}


## ① 연습 결과판.
func _check_result_panel(errs: Array[String]) -> void:
	var legs := _load_copy(LEGS_PATH)
	var miss := _show(legs, _rec([_ev(3.0, AR.GRAZE, PART.SWORD_ARM), _ev(5.0, AR.GRAZE, PART.LEGS), _ev(20.0, AR.HIT, PART.TORSO)]))
	var miss_text: String = miss["text"]
	var want_line := "첫 칼 — %s, 바란 곳(%s)이 아니라 %d점까지" % [_name_of(PART.SWORD_ARM), _name_of(PART.LEGS), MISS_SCORE]
	_expect(errs, miss_text.contains(want_line), "[① 어긋남] 내역에 첫 닿음 줄이 없음: %s" % miss_text.replace("\n", " / "))
	_expect(errs, miss_text.contains("「%s」" % legs.moment_lines[0].line), "[① 어긋남] 내역에 순간 줄이 없음: %s" % miss_text.replace("\n", " / "))
	_expect(errs, float(miss["height"]) <= DETAIL_HEIGHT, "[① 어긋남] 내역 높이 %.0f가 %.0f를 넘음" % [float(miss["height"]), DETAIL_HEIGHT])
	var good := _show(legs, _rec([_ev(3.0, AR.GRAZE, PART.LEGS), _ev(20.0, AR.HIT, PART.TORSO)]))
	var good_text: String = good["text"]
	_expect(errs, good_text.contains("첫 칼 — %s, 바란 대로" % _name_of(PART.LEGS)), "[① 바란 대로] 첫 닿음 줄이 없음: %s" % good_text.replace("\n", " / "))
	_expect(errs, not good_text.contains("「"), "[① 바란 대로] 순간 줄이 보임")


## ② 카드의 조건 글 줄 수.
func _check_cards(errs: Array[String]) -> void:
	for path in [LEGS_PATH, HAND_PATH]:
		var c := load(path) as Commission
		_expect(errs, SelectScript.condition_lines(c) <= SelectScript.COND_LINES, "[② 카드] %s 조건 글 %d줄 (한도 %d)" % [path.get_file(), SelectScript.condition_lines(c), SelectScript.COND_LINES])


func _core_with(source: Commission) -> DuelCore:
	var rng := RandomNumberGenerator.new()
	rng.seed = 1
	var conds: Array[CommissionCondition] = []
	conds.append_array(source.conditions)
	var core := DuelCore.new()
	core.setup(load(RULES_PATH), load(WEAPON_PATH), load(OPPONENT_PATH), rng, conds, false)
	var atk: AttackData = core.opponent_data.attacks[0]
	States.put(core, DT.OpponentState.RECOVERY, atk, 0.5, DT.Distance.ENGAGE)
	return core


## ③ 상대의 회수(빈틈)에 서는 귀띔.
func _check_hint(errs: Array[String]) -> void:
	var legs := load(LEGS_PATH) as Commission
	var core := _core_with(legs)
	_expect(errs, core.brain.state == DT.OpponentState.RECOVERY, "[③ 귀띔] 코어가 회수 상태가 아니다")
	var want := "첫 칼은 %s에" % _name_of(PART.LEGS)
	_expect(errs, OpponentView.recovery_hint_of(core) == want, "[③ 귀띔] 첫 닿음 전 '%s'" % OpponentView.recovery_hint_of(core))
	core.record.add(_ev(3.0, AR.GRAZE, PART.LEGS))
	_expect(errs, OpponentView.recovery_hint_of(core) == "", "[③ 귀띔] 첫 닿음 뒤 '%s'" % OpponentView.recovery_hint_of(core))
	var real := _core_with(load(FIRST_PATH) as Commission)
	_expect(errs, real.brain.state == DT.OpponentState.RECOVERY, "[③ 진짜 판] 코어가 회수 상태가 아니다")
	_expect(errs, OpponentView.recovery_hint_of(real) == "", "[③ 진짜 판] 진짜 first_blood의 귀띔 '%s'" % OpponentView.recovery_hint_of(real))
