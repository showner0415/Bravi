extends RefCounted
## T600: R13g 완벽 플래그(결정 5450). 충족도 100(뜻이 있으면 뜻까지)일 때만 perfect_flags가 선다 · 칸이 비면 그대로 · _makes_flag.
## 로드한 자원은 고치지 않는다(사본을 고친다).

const DT := preload("res://scripts/duel/duel_types.gd")
const Day := preload("res://tests/day_tests.gd")
const Scripts := preload("res://tests/score_script_tests.gd")

const Tables := preload("res://tests/story_tables.gd")
const Chars := preload("res://tests/character_tests.gd")
const Words := preload("res://tests/story_words_tests.gd")
const Session := preload("res://scripts/game_session.gd")

const AR := DT.AttackResult
const PART := DT.Part

const SCHEDULE_PATH := "res://data/day_schedule.tres"
const REPUTATION_PATH := "res://data/reputation_rules.tres"
const LATE_PATH := "res://data/commissions/variants/throw_match_s1_late.tres"

## T588 ① 1~30일에 사다리 판이 서는 날(글자 그대로 — 데이터에서 다시 셈하지 않는다, 결정 5452).
const THROW_DAYS := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 16, 18, 19, 21, 23, 25, 26, 28, 30]
const HAT_DAYS := [15, 20, 22, 24, 27, 29]
const FAIR_DAYS := [4, 5, 6, 7]
const TOPPLE_DAYS := [7, 8, 9]
const LADDER_STEMS := ["throw_match", "sister_hat", "ines_fair", "ines_topple", "ines_topple_proud", "sister_hat_topple", "sister_hat_fair"]
## 경로 이름 · 플래그 · 서는 날(적은 판은 0일).
const LADDER_PATHS := [
	{"name": "빈 플래그", "flags": [], "want": {"throw_match": THROW_DAYS, "sister_hat": HAT_DAYS}},
	{"name": "완벽", "flags": ["ines.throw_taken", "ines.throw_kept", "ines.throw_perfect"], "want": {"ines_topple_proud": TOPPLE_DAYS, "sister_hat": HAT_DAYS}},
	{"name": "해냄", "flags": ["ines.throw_taken", "ines.throw_kept"], "want": {"ines_topple": TOPPLE_DAYS, "sister_hat": HAT_DAYS}},
	{"name": "못 함", "flags": ["ines.throw_taken"], "want": {"ines_fair": FAIR_DAYS, "sister_hat": HAT_DAYS}},
	{"name": "2가 해냄", "flags": ["ines.throw_taken", "ines.throw_kept", "ines.topple_taken", "ines.topple_kept"], "want": {"sister_hat_topple": HAT_DAYS}},
	{"name": "2나 해냄", "flags": ["ines.throw_taken", "ines.fair_taken", "ines.fair_kept"], "want": {"sister_hat_fair": HAT_DAYS}},
	{"name": "2나 못 함", "flags": ["ines.throw_taken", "ines.fair_taken"], "want": {"sister_hat": HAT_DAYS}},
	# 3은 4~7일의 2나를 지난 뒤(15일~)에만 맡을 수 있으니 fair_taken이 함께 서야 현실의 손이다(R13g).
	{"name": "3 맡음", "flags": ["ines.throw_taken", "ines.fair_taken", "ines.hat_taken"], "want": {}},
]
## 날 → 그날 닻 판(날 파일에서 사다리 판이 바로 뒤에 선다, v2 tech T2).
const ANCHORS := {4: "spar", 5: "court_beehive", 6: "washer_ledger", 7: "noble_baker", 8: "first_blood_usurer", 9: "proxy_challenge"}
## 7일차 경로 표: 1일차 셋을 다 해낸 손(first_blood가 빠짐)에게 편 없음 · sided_hatter · sided_baker에서 사다리 판의 자리(0부터). C3 #5 ⑥.
const SEVENTH_SIDES := [[], ["sided_hatter"], ["sided_baker"]]
const SEVENTH_AT := [1, 2, 2]
const FIRST_DAY_KEPT := ["emilio.first_taken", "emilio.first_kept", "clara.feather_taken", "clara.feather_kept"]
## T599 — 에밀리오 · 클라라의 판 이름과 기억 플래그.
const MEMORY_PAIRS := [
	{"name": "에밀리오", "s0": "first_blood", "copy": "first_blood_again", "taken": "emilio.first_taken", "kept": "emilio.first_kept", "again": "emilio.first_again"},
	{"name": "클라라", "s0": "feather_cut", "copy": "feather_cut_again", "taken": "clara.feather_taken", "kept": "clara.feather_kept", "again": "clara.feather_again"},
]
## T599 ⑤ 1일차 셋을 맡은 경로(이름 → 플래그).
const FIRST_DAY_PATHS := [
	{"name": "셋 다 해냄", "flags": ["ines.throw_taken", "ines.throw_kept", "emilio.first_taken", "emilio.first_kept", "clara.feather_taken", "clara.feather_kept"]},
	{"name": "셋 다 못 함", "flags": ["ines.throw_taken", "emilio.first_taken", "clara.feather_taken"]},
	{"name": "셋 다 못 하고 again도 맡음", "flags": ["ines.throw_taken", "emilio.first_taken", "clara.feather_taken", "emilio.first_again", "clara.feather_again"]},
	{"name": "셋 다 해냄 + 3 맡음", "flags": ["ines.throw_taken", "ines.throw_kept", "emilio.first_taken", "emilio.first_kept", "clara.feather_taken", "clara.feather_kept", "ines.hat_taken"]},
]
## week_tests `_flag_sets`의 base 일곱.
const BRANCH_BASES := [[], ["tomaso_helped"], ["sparred_master"], ["sided_hatter"], ["sided_baker"],
	["tomaso_helped", "sparred_master", "sided_hatter"], ["tomaso_helped", "sparred_master", "sided_baker"]]
## 받아들인 예외 — 열쇠 "날|종류|세부"(_invariant_keys)에 day · kind가 같고 세부가 detail을 품으면(flags_any가 있으면 그 중 하나가 플래그에 있어야) 통과. 메인이 고른 줄만 넣는다.
const RECALL_ACCEPTED := [
	{"day": 6, "kind": "손님 셋 미만", "detail": "의 손님","flags_any": ["sided_hatter", "sided_baker"],
		"why": "닿지 않는 경로 — 6일차의 편 고르기를 맡아야 생기는 sided_* 플래그를 6일차 아침에는 가질 수 없다(day_06은 일정에서 한 번만 쓰임)."},
	{"day": 8, "kind": "같은 틀", "detail": "return_baker · first_blood", "flags_any": [],
		"why": "R13i로 넘김 — return_baker가 셋째(앞 셋 고정)라 throw_match가 빠진 손에서 뒤따르는 first_blood 묶음과 이웃하고, throw_bet을 사이에 두면 throw_match와 이웃하거나 앞 셋이 달라진다."},
	{"day": 9, "kind": "같은 틀", "detail": "first_blood · first_blood_usurer(", "flags_any": [],
		"why": "R13i로 넘김 — 앞 셋(proxy_challenge · throw_bet · feather_cut)이 고정이라 throw_match가 빠진 손에서 first_blood 묶음 뒤 first_blood_usurer를 가를 늘 서는 다른 틀이 없다."},
	{"day": 9, "kind": "같은 틀", "detail": "first_blood_again · first_blood_usurer(", "flags_any": [],
		"why": "R13i로 넘김 — 위와 같음."},
	{"day": 20, "kind": "같은 틀", "detail": "first_blood · first_blood_usurer(", "flags_any": [],
		"why": "차례를 바꾸면 T409 ⑤(날 파일 = 머리 + 꼬리)와 31일 뒤의 꼬리 날에 번진다 — R13i의 일정 손질로 넘김(R13g)."},
	{"day": 20, "kind": "같은 틀", "detail": "first_blood_again · first_blood_usurer(", "flags_any": [],
		"why": "위와 같음 — R13i로 넘김(R13g)."},
	{"day": 22, "kind": "앞 셋 같은 상대", "detail": "opponent_02.tres", "flags_any": [],
		"why": "차례를 바꾸면 T409 ⑤(날 파일 = 머리 + 꼬리)와 31일 뒤의 꼬리 날에 번진다 — R13i의 일정 손질로 넘김(R13g)."},
	{"day": 27, "kind": "앞 셋 같은 상대", "detail": "opponent_01.tres", "flags_any": [],
		"why": "차례를 바꾸면 T409 ⑤(날 파일 = 머리 + 꼬리)와 31일 뒤의 꼬리 날에 번진다 — R13i의 일정 손질로 넘김(R13g)."},
	{"day": 29, "kind": "앞 셋 같은 상대", "detail": "opponent_06.tres", "flags_any": [],
		"why": "차례를 바꾸면 T409 ⑤(날 파일 = 머리 + 꼬리)와 31일 뒤의 꼬리 날에 번진다 — R13i의 일정 손질로 넘김(R13g)."},
]

var _tree: SceneTree
var _d := Day.new()
var _s := Scripts.new()


func list(tree: SceneTree) -> Array:
	_tree = tree
	_d.set("_tree", tree)
	return [
		{"id": "T600", "name": "완벽 플래그: 100점만 · 99점은 success만 · 뜻 놓치면 안 섬 · 칸이 비면 그대로 · _makes_flag", "fn": t600_perfect_flags},
		{"id": "T598", "name": "기억 사본의 규칙: 판 값 · 한마디 · 순간 줄 같음 / 둘째 문단 같고 첫 문단 다름 / 문의 배타 / S0 묶음 바로 뒤 · 1~30일 자리 / STORY_PENDING", "fn": t598_recall_copies},
		{"id": "T599", "name": "에밀리오 · 클라라의 기억: 경로 넷 · 한 목록에 S0와 사본이 함께 안 섬 · 1일차 셋을 맡은 경로의 불변식", "fn": t599_emilio_clara},
		{"id": "T588", "name": "이네스 사다리: 경로마다 서는 날 · 한 목록에 하나 · 닻 뒤 · 7일차 자리 · 창마다 앞 셋 · 기억 경로의 불변식 · late는 맡은 손에게 안 섬", "fn": t588_ladder},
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


# ================================================================ 도우미 (T598 · T588)

func _stem(c: Commission) -> String:
	return c.resource_path.get_file().get_basename()


func _stems(list_of: Array) -> Array[String]:
	var out: Array[String] = []
	for c: Commission in list_of:
		out.append(_stem(c))
	return out


func _index_of(list_of: Array, path: String) -> int:
	for i in list_of.size():
		var c: Commission = list_of[i]
		if c != null and c.resource_path == path:
			return i
	return -1


func _moments_sig(c: Commission) -> String:
	var parts := PackedStringArray()
	for m: MomentLine in c.moment_lines:
		parts.append("%d|%d|%d|%d|%s" % [int(m.key), int(m.band), int(m.part), m.count, m.line])
	return ";".join(parts)


## 판 값 · 한마디 여섯 · 순간 줄 · 플래그 · 사연(둘째 문단 같음 / 첫 문단 다름)의 문제 목록.
func _copy_value_problems(chars: Chars, base: Commission, copy: Commission, label: String) -> Array[String]:
	var out: Array[String] = []
	out.append_array(chars.same_problems(base, copy, true, label))
	var texts: Array = [["success_line", base.success_line, copy.success_line], ["partial_line", base.partial_line, copy.partial_line],
		["fail_line", base.fail_line, copy.fail_line], ["decline_line", base.decline_line, copy.decline_line],
		["haggle_agree_line", base.haggle_agree_line, copy.haggle_agree_line], ["haggle_refuse_line", base.haggle_refuse_line, copy.haggle_refuse_line],
		["door_hint", base.door_hint, copy.door_hint]]
	for row: Array in texts:
		if row[1] != row[2]:
			out.append("[T598 한마디] %s: %s가 S0과 다르다" % [label, row[0]])
	if _moments_sig(base) != _moments_sig(copy):
		out.append("[T598 순간 줄] %s: moment_lines가 S0과 다르다" % label)
	if base.success_flags != copy.success_flags:
		out.append("[T598 플래그] %s: success_flags가 S0과 다르다" % label)
	if not label.ends_with("_again") and base.sets_flags != copy.sets_flags:
		out.append("[T598 플래그] %s: sets_flags가 S0과 다르다(사다리를 되받는 사본은 같다)" % label)
	if copy.requires_flags.size() != 1:
		out.append("[T598 문] %s: 사본의 요구 플래그가 하나가 아니다(%d)" % [label, copy.requires_flags.size()])
	var cut_base := base.dialogue.find("\n")
	var cut_copy := copy.dialogue.find("\n")
	if cut_base < 0 or cut_copy < 0:
		out.append("[T598 사연] %s: 문단이 둘이 아니다" % label)
	else:
		if base.dialogue.substr(cut_base) != copy.dialogue.substr(cut_copy):
			out.append("[T598 사연] %s: 둘째 문단이 S0과 글자까지 같지 않다" % label)
		if base.dialogue.substr(0, cut_base) == copy.dialogue.substr(0, cut_copy):
			out.append("[T598 사연] %s: 첫 문단이 S0과 같다" % label)
	return out


func _group_commissions(base_path: String) -> Array[Commission]:
	var out: Array[Commission] = [load(base_path) as Commission]
	for row: Dictionary in Tables.RECALL_COPIES:
		if String(row["base"]) == base_path:
			out.append(load(String(row["copy"])) as Commission)
	return out


## S0과 그 사본들의 문 칸에 나오는 플래그의 모든 조합에서 서는 판이 하나를 넘지 않는다.
func _door_problems(group: Array[Commission], label: String) -> Array[String]:
	var out: Array[String] = []
	var flags: Array[String] = []
	for c in group:
		for f: String in c.requires_flags:
			if not flags.has(f):
				flags.append(f)
		for f: String in c.excluded_flags:
			if not flags.has(f):
				flags.append(f)
	for mask in range(1 << flags.size()):
		var have := PackedStringArray()
		for i in flags.size():
			if ((mask >> i) & 1) == 1:
				have.append(flags[i])
		var standing := 0
		for c in group:
			if c.allowed_by(have):
				standing += 1
		if standing > 1:
			out.append("[T598 문] %s: 플래그 %s에서 S0 · 사본 %d가 함께 선다" % [label, str(have), standing])
	return out


## S0 묶음(S0 + 있는 해냄 · 못 해냄 사본 + 앞선 기억 사본)의 경로들.
func _bundle_paths(base_path: String, copy_index: int) -> Array[String]:
	var out: Array[String] = []
	for step: Dictionary in Tables.RECURRING_STEPS:
		if String(step["base"]) == base_path:
			for key: String in ["kept", "failed"]:
				if String(step[key]) != "":
					out.append(String(step[key]))
	for i in copy_index:
		var earlier: Dictionary = Tables.RECALL_COPIES[i]
		if String(earlier["base"]) == base_path:
			out.append(String(earlier["copy"]))
	return out


## lists = [{"day", "commissions"}]: S0이 있는 목록에는 사본이 묶음 바로 뒤에, S0이 없는 목록에는 사본이 없다.
func _placement_problems(lists: Array, base: Commission, copy: Commission, bundle: Array[String], label: String) -> Array[String]:
	var out: Array[String] = []
	for entry: Dictionary in lists:
		var cs: Array = entry["commissions"]
		var day := int(entry["day"])
		var at_base := _index_of(cs, base.resource_path)
		var at_copy := _index_of(cs, copy.resource_path)
		if at_base < 0:
			if at_copy >= 0:
				out.append("[T598 자리] %s: S0이 없는 %d일차 목록에 사본이 선다" % [label, day])
			continue
		var end := at_base
		for path in bundle:
			end = maxi(end, _index_of(cs, path))
		if at_copy != end + 1:
			out.append("[T598 자리] %s: %d일차에 사본이 S0 묶음 바로 뒤(%d)가 아니라 %d에 있다" % [label, day, end + 1, at_copy])
	return out


# ================================================================ T598

func t598_recall_copies() -> String:
	var errs: Array[String] = []
	var chars := Chars.new()
	var schedule := load(SCHEDULE_PATH) as DaySchedule
	var window: Array = []
	var window_paths := {}
	for i in range(1, 30):
		var window_day: DayData = schedule.days[i]
		window.append({"day": i + 1, "commissions": window_day.commissions})
		window_paths[window_day.resource_path] = true
	var rows: Array = Tables.RECALL_COPIES
	_expect(errs, rows.size() >= 3, "[T598] RECALL_COPIES가 셋보다 적다")
	for index in rows.size():
		var row: Dictionary = rows[index]
		var base := load(String(row["base"])) as Commission
		var copy := load(String(row["copy"])) as Commission
		var label := _stem(copy)
		errs.append_array(_copy_value_problems(chars, base, copy, label))
		errs.append_array(_door_problems(_group_commissions(String(row["base"])), label))
		errs.append_array(_placement_problems(window, base, copy, _bundle_paths(String(row["base"]), index), label))
		for day_index in schedule.days.size():
			var any_day: DayData = schedule.days[day_index]
			if _index_of(any_day.commissions, copy.resource_path) >= 0:
				_expect(errs, day_index >= 1 and window_paths.has(any_day.resource_path), "[T598 자리] %s: %d번째 날(%s)은 1~30일 자리의 파일이 아닌데 사본이 선다" % [label, day_index + 1, any_day.resource_path])
		_expect(errs, Words.STORY_PENDING.has(_stem(base)) == Words.STORY_PENDING.has(label), "[T598] %s: STORY_PENDING이 S0(%s)과 함께 들거나 함께 빠져야 함" % [label, _stem(base)])
	# 반증 둘: 첫 문단이 같은 사본 · S0 없는 목록에 둔 사본
	var first_row: Dictionary = rows[0]
	var base0 := load(String(first_row["base"])) as Commission
	var copy0 := load(String(first_row["copy"])) as Commission
	var same_first := copy0.duplicate() as Commission
	same_first.dialogue = base0.dialogue
	var caught_first := false
	for p: String in _copy_value_problems(chars, base0, same_first, "bad"):
		if p.contains("첫 문단이 S0과 같다"):
			caught_first = true
	_expect(errs, caught_first, "[T598 반증] 첫 문단이 같은 사본이 걸리지 않음")
	var only_copy: Array[Commission] = [copy0]
	var stray := _placement_problems([{"day": 3, "commissions": only_copy}], base0, copy0, [], "bad")
	_expect(errs, not stray.is_empty(), "[T598 반증] S0 없는 목록에 둔 사본이 걸리지 않음")
	return _result(errs)


# ================================================================ T588

## 1~30일 목록(걸러서)에서 사다리 판이 서는 날: 줄기 → [날].
func _ladder_days(schedule: DaySchedule, flags: PackedStringArray) -> Dictionary:
	var out := {}
	for stem in LADDER_STEMS:
		out[stem] = []
	for n in range(1, 31):
		for c: Commission in schedule.day_for(n).for_flags(flags).commissions:
			var stem := _stem(c)
			if out.has(stem):
				var days_of: Array = out[stem]
				days_of.append(n)
	return out


## 같은 틀: 첫 조건의 클래스 파일과, 부위를 노리는 의뢰는 그 부위(week2_frame_tests `_class_key`와 같음).
func _class_key(commission: Commission) -> String:
	if commission.conditions.is_empty():
		return "-"
	var condition: CommissionCondition = commission.conditions[0]
	var key: String = (condition.get_script() as Script).resource_path.get_file()
	if condition is TargetPartCondition:
		key += ":%d" % (condition as TargetPartCondition).target_part
	return key


func _client_names(commission: Commission) -> Array[String]:
	var names: Array[String] = [commission.client_name]
	if commission.partner != null:
		names.append(commission.partner.client_name)
	return names


## 2~30일 걸러진 목록의 불변식 위반 열쇠("날|종류|세부", 플래그 없음).
func _invariant_keys(schedule: DaySchedule, flags: PackedStringArray) -> Array[String]:
	var out: Array[String] = []
	var rules := load(REPUTATION_PATH) as ReputationRules
	var economy := load(Session.ECONOMY_PATH) as EconomyRules
	for n in range(2, 31):
		var filtered := schedule.day_for(n).for_flags(flags)
		var line: Array = filtered.commissions
		for star in range(1, rules.max_stars() + 1):
			var count := ReputationRules.guest_count(line.size(), filtered.base_guests, rules.guest_change(star), economy.duels_per_day)
			if count < 3:
				out.append("%d|손님 셋 미만|별 %d의 손님 %d" % [n, star, count])
		var names := {}
		for c: Commission in line:
			for client in _client_names(c):
				if names.has(client):
					out.append("%d|의뢰인 둘|%s" % [n, client])
				names[client] = true
		var stems := _stems(line)
		if n == 7 and not (stems.find("noble_baker") >= 0 and stems.find("noble_baker") < 3):
			out.append("7|귀족 자리|noble_baker가 셋째 안이 아님")
		if n == 6 and flags.has("tomaso_helped") and not flags.has("washer_done") and not (stems.find("washer_ledger") >= 0 and stems.find("washer_ledger") < 3):
			out.append("6|넬라 자리|washer_ledger가 셋째 안이 아님")
		if n >= 8:
			for i in range(1, line.size()):
				if _class_key(line[i - 1]) == _class_key(line[i]):
					out.append("%d|같은 틀|%s · %s(%s)" % [n, stems[i - 1], stems[i], _class_key(line[i])])
		if n >= 15:
			var opponents := {}
			for i in mini(3, line.size()):
				var c3: Commission = line[i]
				if c3.opponent == null:
					continue
				var path := c3.opponent.resource_path
				if opponents.has(path):
					out.append("%d|앞 셋 같은 상대|%s" % [n, path.get_file()])
				opponents[path] = true
	return out


func _is_memory_flag(flag: String) -> bool:
	for prefix: String in ["ines.", "emilio.", "clara."]:
		if flag.begins_with(prefix):
			return true
	return false


func _accepted(key: String, flags: PackedStringArray) -> bool:
	for row: Dictionary in RECALL_ACCEPTED:
		if int(row["day"]) != int(key.get_slice("|", 0)) or String(row["kind"]) != key.get_slice("|", 1):
			continue
		if not key.get_slice("|", 2).contains(String(row["detail"])):
			continue
		var need: Array = row["flags_any"]
		var found := need.is_empty()
		for flag: String in need:
			if flags.has(flag):
				found = true
		if found:
			return true
	return false


## 기억 경로의 불변식(T599 ⑤도 쓴다). 기준선 = 같은 플래그에서 기억 플래그(인물.)만 뺀 것 — 기준선에 이미 있는 줄은 기억 탓이 아니니 뺀다.
func _path_invariants(errs: Array[String], flags: PackedStringArray, label: String) -> void:
	var schedule := load(SCHEDULE_PATH) as DaySchedule
	var plain := PackedStringArray()
	for f: String in flags:
		if not _is_memory_flag(f):
			plain.append(f)
	var baseline := _invariant_keys(schedule, plain)
	for key: String in _invariant_keys(schedule, flags):
		if baseline.has(key) or _accepted(key, flags):
			continue
		errs.append("[⑥] 경로 %s · 플래그 %s: %s" % [label, str(flags), key.replace("|", " · ")])


func t588_ladder() -> String:
	var errs: Array[String] = []
	var schedule := load(SCHEDULE_PATH) as DaySchedule
	# ① 경로마다 서는 날 ② 한 목록에 사다리 판은 하나
	for row: Dictionary in LADDER_PATHS:
		var flag_list: Array = row["flags"]
		var flags := PackedStringArray(flag_list)
		var want: Dictionary = row["want"]
		var got := _ladder_days(schedule, flags)
		for stem in LADDER_STEMS:
			var expect_days: Array = want.get(stem, [])
			_expect(errs, got[stem] == expect_days, "[①] 경로 %s의 %s가 서는 날 %s (기대 %s)" % [row["name"], stem, str(got[stem]), str(expect_days)])
		for n in range(1, 31):
			var count := 0
			for c: Commission in schedule.day_for(n).for_flags(flags).commissions:
				if LADDER_STEMS.has(_stem(c)):
					count += 1
			_expect(errs, count <= 1, "[②] 경로 %s의 %d일차 목록에 사다리 판이 %d" % [row["name"], n, count])
	# ③ 날 파일의 자리: 닻 바로 뒤
	for n in ANCHORS:
		var stems := _stems(schedule.day_for(int(n)).commissions)
		var anchor_at := stems.find(String(ANCHORS[n]))
		_expect(errs, anchor_at >= 0, "[③] %d일차에 닻 %s가 없음" % [n, ANCHORS[n]])
		var prev := anchor_at
		if int(n) <= 7:
			_expect(errs, stems.find("ines_fair") == anchor_at + 1, "[③] %d일차 ines_fair가 닻 바로 뒤가 아님: %s" % [n, str(stems)])
			if int(n) == 7:
				prev = stems.find("ines_fair")
		if int(n) >= 7:
			_expect(errs, stems.find("ines_topple") == prev + 1 and stems.find("ines_topple_proud") == prev + 2, "[③] %d일차 ines_topple · ines_topple_proud가 차례로 바로 뒤가 아님: %s" % [n, str(stems)])
	# ④ 7일차 경로 표(1일차 셋을 해낸 손 — C3 #5 ⑥)
	var seventh_rows := [["ines_topple", ["ines.throw_taken", "ines.throw_kept"]],
		["ines_topple_proud", ["ines.throw_taken", "ines.throw_kept", "ines.throw_perfect"]], ["ines_fair", ["ines.throw_taken"]]]
	for row: Array in seventh_rows:
		for i in SEVENTH_SIDES.size():
			var all_flags: Array = (row[1] as Array) + FIRST_DAY_KEPT + (SEVENTH_SIDES[i] as Array)
			var line := _stems(schedule.day_for(7).for_flags(PackedStringArray(all_flags)).commissions)
			_expect(errs, line.find(String(row[0])) == int(SEVENTH_AT[i]), "[④] 7일차 %s · 편 %s에서 %s의 자리 %d (기대 %d): %s" % [str(row[1]), str(SEVENTH_SIDES[i]), row[0], line.find(String(row[0])), SEVENTH_AT[i], str(line)])
	# ⑤ 창마다 앞 셋인 날 하루 이상
	var windows := [["ines_fair", ["ines.throw_taken"], [4, 5, 6, 7]], ["ines_topple", ["ines.throw_taken", "ines.throw_kept"], [7, 8, 9]],
		["ines_topple_proud", ["ines.throw_taken", "ines.throw_kept", "ines.throw_perfect"], [7, 8, 9]]]
	for base_flags: Array in BRANCH_BASES:
		for window: Array in windows:
			var all_flags: Array = (window[1] as Array) + base_flags
			var found := false
			for n: int in (window[2] as Array):
				var at := _stems(schedule.day_for(n).for_flags(PackedStringArray(all_flags)).commissions).find(String(window[0]))
				if at >= 0 and at < 3:
					found = true
			_expect(errs, found, "[⑤] 갈래 %s · %s의 창 %s에 앞 셋인 날이 없음" % [str(base_flags), window[0], str(window[2])])
	# ⑥ 기억 경로의 불변식(기준선은 기억 플래그를 뺀 같은 플래그)
	for base_flags: Array in BRANCH_BASES:
		for row: Dictionary in LADDER_PATHS:
			var memory: Array = row["flags"]
			var all_flags: Array = memory + base_flags
			_path_invariants(errs, PackedStringArray(all_flags), String(row["name"]))
	# ⑦ throw_match_s1_late도 맡은 경로에서 안 섬
	var late := load(LATE_PATH) as Commission
	for row: Dictionary in LADDER_PATHS:
		var flag_list: Array = row["flags"]
		if flag_list.has("ines.throw_taken"):
			_expect(errs, not late.allowed_by(PackedStringArray(flag_list)), "[⑦] 경로 %s에서 throw_match_s1_late가 선다" % row["name"])
	return _result(errs)


# ================================================================ T599

## 걸러진 1~30일 목록에서 줄기가 서는 날(from_day부터).
func _stem_days(schedule: DaySchedule, flags: PackedStringArray, stem: String, from_day: int) -> Array:
	var out: Array = []
	for n in range(from_day, 31):
		if _stems(schedule.day_for(n).for_flags(flags).commissions).has(stem):
			out.append(n)
	return out


func t599_emilio_clara() -> String:
	var errs: Array[String] = []
	var schedule := load(SCHEDULE_PATH) as DaySchedule
	for pair: Dictionary in MEMORY_PAIRS:
		var s0 := String(pair["s0"])
		var copy := String(pair["copy"])
		var who := String(pair["name"])
		var none := PackedStringArray()
		var base_days := _stem_days(schedule, none, s0, 1)
		var base_days_2 := _stem_days(schedule, none, s0, 2)
		_expect(errs, base_days.size() >= 10, "[T599] %s: 빈 플래그의 %s가 서는 날 %s (열 넘게 기대)" % [who, s0, str(base_days)])
		# 경로 넷: 빈 플래그 / 맡음 + 해냄 / 맡음만 / 맡음 + again
		var rows := [
			["빈 플래그", [], base_days, []],
			["맡음 + 해냄", [pair["taken"], pair["kept"]], [], []],
			["맡음만", [pair["taken"]], [], base_days_2],
			["맡음 + again", [pair["taken"], pair["again"]], [], []],
		]
		for row: Array in rows:
			var flags := PackedStringArray(row[1] as Array)
			var s0_days := _stem_days(schedule, flags, s0, 1)
			var copy_days := _stem_days(schedule, flags, copy, 1)
			_expect(errs, s0_days == (row[2] as Array), "[T599] %s · %s: %s가 서는 날 %s (기대 %s)" % [who, row[0], s0, str(s0_days), str(row[2])])
			_expect(errs, copy_days == (row[3] as Array), "[T599] %s · %s: %s가 서는 날 %s (기대 %s)" % [who, row[0], copy, str(copy_days), str(row[3])])
		# 한 목록에 S0와 사본이 함께 안 섬 — 세 플래그의 모든 조합
		var keys: Array = [pair["taken"], pair["kept"], pair["again"]]
		for mask in range(8):
			var combo := PackedStringArray()
			for bit in 3:
				if mask & (1 << bit):
					combo.append(String(keys[bit]))
			for n in range(1, 31):
				var stems := _stems(schedule.day_for(n).for_flags(combo).commissions)
				_expect(errs, not (stems.has(s0) and stems.has(copy)), "[T599] %s: 플래그 %s의 %d일차 목록에 %s와 %s가 함께 섬" % [who, str(combo), n, s0, copy])
	# ⑤ 1일차 셋을 맡은 경로의 불변식(T588 ⑥의 갈래 플래그와 곱함)
	for path: Dictionary in FIRST_DAY_PATHS:
		for base_flags: Array in BRANCH_BASES:
			var all_flags: Array = (path["flags"] as Array) + base_flags
			_path_invariants(errs, PackedStringArray(all_flags), String(path["name"]))
	return _result(errs)
