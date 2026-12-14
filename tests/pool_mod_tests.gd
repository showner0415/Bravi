extends RefCounted
## T559: 풀 판 바꾸기 ㄱ의 데이터(계획 R10c, 결정 5256~5261). 로드한 자원은 읽기만 한다.
## T560: 게이지 판 바꾸기 ㄴ의 데이터(계획 R10c ㄴ, 결정 5268 · 5270 · 5271). 짝 표는 meter_mod_tests.gd의 PAIRS를 그대로 본다.

const DT := preload("res://scripts/duel/duel_types.gd")
const SelectScript := preload("res://scripts/commission/commission_select.gd")
const ClientLines := preload("res://tests/client_line_tests.gd")
const MeterMod := preload("res://tests/meter_mod_tests.gd")

const COMMISSION_DIR := "res://data/commissions"

## 줄기 → {"part": 부위, "mod": ["timed", kind, bell] | ["forbid", kind]}
const R10C_FILES := {
	"fathers_sword_1": {"part": 3, "mod": ["timed", 0, 50]},
	"veteran_3": {"part": 4, "mod": ["timed", 1, 60]},
	"lace_2": {"part": 3, "mod": ["forbid", 0]},
}
const PRESERVED := {
	"fathers_sword_1": ["그 전에 제가 판을 잡았어요"],
	"lace_2": ["법도대로면 칼은 제가 들었어야 해요"],
	"bet_hand": ["셈도 안 하고 성문 쪽 순례자들한테 가더군"],
}
const LINE_FIXED: Array[String] = ["bet_hand"]
# 2972: 공용의 덧조건과 스토리 가지의 판이 만나 셋이 된 조합 — 푸는 일은 BACKLOG 113a-4, 풀리면 줄을 뺀다
const STORY_TRIPLES := {"res://data/opponents/opponent_03.tres|시간 창": ["dojo_1", "hive_verdict", "letter_2"], "res://data/opponents/opponent_01.tres|금지": ["draper_belt", "hive_hireling", "letter_1"]}

## 줄기 → {"cond": 짝 표의 줄 이름, "keep": 본 조건의 옛 값, "mod": ["forbid", kind] | ["timed", kind, bell]}
const R10C2_FILES := {
	"masterpiece_2": {"cond": "HOLD", "keep": {"blocks_needed": 8, "early_touch_penalty": 45}, "mod": ["forbid", 2]},
	"dojo_1": {"cond": "SPAR", "keep": {"topples_needed": 3, "wound_score": 0}, "mod": ["timed", 0, 45]},
}
const PRESERVED_C2 := {
	"masterpiece_2": ["시험관도 과부의 도제였대요", "그래서 더 굽히지 않는대요"],
	"dojo_1": ["빚쟁이와 칼싸움한 늙은이가 된다", "칼집을 챙겨 나갔다"],
}

var _tree: SceneTree


func list(tree: SceneTree) -> Array:
	_tree = tree
	return [
		{"id": "T559", "name": "풀 판 바꾸기 ㄱ의 데이터: 본 조건 · 덧조건 값 · 사연의 말 · 인용한 글 · 카드 줄 수 · 한마디 길이 · 같은 상대 같은 덧조건 종류 둘까지", "fn": t559_pool_swap_data},
		{"id": "T560", "name": "게이지 판 바꾸기 ㄴ의 데이터: 본 조건 값 그대로 · 덧조건 하나 · 짝 표 ○ · 덤 주문 없음 · 사연의 말 · 인용한 글 · 카드 줄 수 · 한마디 길이", "fn": t560_meter_swap_data},
	]


func cleanup() -> void:
	_tree = null


func _expect(errs: Array[String], cond: bool, msg: String) -> void:
	if not cond:
		errs.append(msg)


func _by_stem(all: Array[Commission]) -> Dictionary:
	var out := {}
	for c in all:
		out[c.resource_path.get_file().get_basename()] = c
	return out


func _result(errs: Array[String]) -> String:
	return "OK" if errs.is_empty() else " / ".join(errs)


func _mod_class(m: CommissionCondition) -> String:
	if m is ForbidCondition:
		return "금지"
	if m is TimedCondition:
		return "시간 창"
	if m is CloseFinishCondition:
		return "밀착"
	return ""


func t559_pool_swap_data() -> String:
	var errs: Array[String] = []
	var all := CommissionLibrary.load_tree(COMMISSION_DIR)
	var by_name := _by_stem(all)
	for stem: String in R10C_FILES.keys():
		if not by_name.has(stem):
			errs.append("[%s] 판이 없다" % stem)
			continue
		var c: Commission = by_name[stem]
		var row: Dictionary = R10C_FILES[stem]
		var want: Array = row["mod"]
		# ① 본 조건 · 덧조건
		_expect(errs, c.conditions.size() == 1, "[① %s] 본 조건 수 %d" % [stem, c.conditions.size()])
		if c.conditions.size() == 1:
			var tp := c.conditions[0] as TargetPartCondition
			_expect(errs, tp != null, "[① %s] 본 조건이 부위가 아니다" % stem)
			if tp != null:
				_expect(errs, int(tp.target_part) == int(row["part"]) and tp.graze_penalty == 0 and tp.hit_penalty == 30, "[① %s] 부위 조건 값이 표와 다르다" % stem)
		_expect(errs, c.modifiers.size() == 1, "[① %s] 덧조건 수 %d (기대 1)" % [stem, c.modifiers.size()])
		if c.modifiers.size() == 1:
			var m: CommissionCondition = c.modifiers[0]
			if str(want[0]) == "timed":
				var tm := m as TimedCondition
				var miss := 30 if int(want[1]) == 0 else 50
				if tm == null or int(tm.kind) != int(want[1]) or tm.bell_sec != int(want[2]) or tm.miss_penalty != miss:
					errs.append("[① %s] 덧조건이 시간 창 kind %d · 종 %d · -%d가 아니다" % [stem, int(want[1]), int(want[2]), miss])
			else:
				var fb := m as ForbidCondition
				if fb == null or int(fb.kind) != int(want[1]) or fb.penalty_per != 25:
					errs.append("[① %s] 덧조건이 금지 kind %d(-25)가 아니다" % [stem, int(want[1])])
		# ② 사연
		var text := c.dialogue
		_expect(errs, text.length() <= 280 and text.count("\n") == 1, "[② %s] 사연이 280자 · 문단 둘 밖이다 (%d자)" % [stem, text.length()])
		for ch in text:
			if ch >= "0" and ch <= "9":
				errs.append("[② %s] 사연에 숫자가 있다" % stem)
				break
		if str(want[0]) == "timed":
			var ok_t := text.contains("종")
			if int(want[1]) == 0:
				ok_t = ok_t and text.contains("전에")
			else:
				ok_t = ok_t and text.contains("뒤에") and (text.contains("스치") or text.contains("무너뜨"))
			_expect(errs, ok_t, "[② %s] 사연에 시간 창 kind %d의 말이 없다" % [stem, int(want[1])])
		else:
			_expect(errs, text.contains("찌르"), "[② %s] 사연에 '찌르'가 없다" % stem)
		# ④ 카드 줄 수
		_expect(errs, SelectScript.condition_lines(c) <= SelectScript.COND_LINES, "[④ %s] 카드 조건 %d줄" % [stem, SelectScript.condition_lines(c)])
	# ③ 인용한 글
	for stem: String in PRESERVED.keys():
		if not by_name.has(stem):
			errs.append("[③ %s] 판이 없다" % stem)
			continue
		var c3: Commission = by_name[stem]
		for quote: String in PRESERVED[stem]:
			var found := c3.dialogue.contains(quote) or c3.success_line.contains(quote) or c3.partial_line.contains(quote) or c3.fail_line.contains(quote)
			_expect(errs, found, "[③ %s] 인용한 글이 없다: %s" % [stem, quote])
	# ⑤ 한마디 넷
	var line_stems: Array[String] = []
	for stem: String in R10C_FILES.keys():
		line_stems.append(stem)
	for stem in LINE_FIXED:
		line_stems.append(stem)
	for stem in line_stems:
		if not by_name.has(stem):
			errs.append("[⑤ %s] 판이 없다" % stem)
			continue
		var c5: Commission = by_name[stem]
		for line in [c5.success_line, c5.fail_line, c5.partial_line, c5.decline_line]:
			_expect(errs, String(line).length() <= ClientLines.SETTLE_MAX, "[⑤ %s] 한마디 %d자 (상한 %d)" % [stem, String(line).length(), ClientLines.SETTLE_MAX])
	# ⑥ 같은 상대 같은 덧조건 종류 둘까지(판 이름은 _s1_ · _pre_ 뒤를 자른 것마다 한 번)
	var seen := {}
	for c6 in all:
		var stem6 := c6.resource_path.get_file().get_basename()
		var cut := stem6.length()
		for marker in ["_s1_", "_pre_"]:
			var at := stem6.find(marker)
			if at >= 0:
				cut = mini(cut, at)
		var board := stem6.substr(0, cut)
		var opp := c6.opponent.resource_path if c6.opponent != null else ""
		var classes := {}
		for m6 in c6.modifiers:
			var cls := _mod_class(m6)
			if cls != "":
				classes[cls] = true
		for cls: String in classes.keys():
			var key := "%s|%s" % [opp, cls]
			if not seen.has(key):
				seen[key] = {}
			(seen[key] as Dictionary)[board] = true
	for key: String in seen.keys():
		var boards: Array = (seen[key] as Dictionary).keys()
		boards.sort()
		if STORY_TRIPLES.has(key):
			_expect(errs, boards == STORY_TRIPLES[key], "[⑥] 미룸 표의 %s가 달라졌다: %s -> %s" % [key, ", ".join(PackedStringArray(boards)), ", ".join(PackedStringArray(STORY_TRIPLES[key]))])
		else:
			_expect(errs, boards.size() <= 2, "[⑥] 같은 상대 같은 덧조건 종류가 셋 이상이다: %s -> %s" % [key, ", ".join(PackedStringArray(boards))])
	# ⑦ INFO
	for stem: String in R10C_FILES.keys():
		if by_name.has(stem):
			var c7: Commission = by_name[stem]
			print("INFO T559 ⑦ %s 결투 화면 %d줄 · 카운터 %d줄" % [stem,
				SelectScript.text_lines("\n".join(c7.describe()), 16, 310.0),
				SelectScript.text_lines("\n".join(c7.describe_compact()), 18, 790.0)])
	return _result(errs)


func t560_meter_swap_data() -> String:
	var errs: Array[String] = []
	var all := CommissionLibrary.load_tree(COMMISSION_DIR)
	var by_name := _by_stem(all)
	for stem: String in R10C2_FILES.keys():
		if not by_name.has(stem):
			errs.append("[%s] 판이 없다" % stem)
			continue
		var c: Commission = by_name[stem]
		var row: Dictionary = R10C2_FILES[stem]
		var want: Array = row["mod"]
		# ① 본 조건 값 그대로 · 덧조건 하나 · 짝 표 ○
		_expect(errs, c.conditions.size() == 1, "[① %s] 본 조건 수 %d" % [stem, c.conditions.size()])
		if c.conditions.size() == 1:
			_expect(errs, MeterMod.cond_key(c.conditions[0]) == str(row["cond"]), "[① %s] 본 조건 종류가 %s가 아니다" % [stem, str(row["cond"])])
			var keep: Dictionary = row["keep"]
			for field: String in keep.keys():
				var have: Variant = c.conditions[0].get(field)
				_expect(errs, have == keep[field], "[① %s] 본 조건 %s가 옛 값 %s이 아니다" % [stem, field, str(keep[field])])
		_expect(errs, c.modifiers.size() == 1, "[① %s] 덧조건 수 %d (기대 1)" % [stem, c.modifiers.size()])
		if c.modifiers.size() == 1 and c.conditions.size() == 1:
			var m: CommissionCondition = c.modifiers[0]
			_expect(errs, MeterMod.pair_ok(c.conditions[0], m), "[① %s] 짝 표의 ○가 아니다" % stem)
			if str(want[0]) == "timed":
				var tm := m as TimedCondition
				if tm == null or int(tm.kind) != int(want[1]) or tm.bell_sec != int(want[2]) or tm.miss_penalty != 30:
					errs.append("[① %s] 덧조건이 시간 창 kind %d · 종 %d · -30이 아니다" % [stem, int(want[1]), int(want[2])])
			else:
				var fb := m as ForbidCondition
				if fb == null or int(fb.kind) != int(want[1]) or fb.penalty_per != 25:
					errs.append("[① %s] 덧조건이 금지 kind %d(-25)가 아니다" % [stem, int(want[1])])
		_expect(errs, c.extra_order == null, "[① %s] 덤 주문이 있다(R10d와 같은 판을 건드리지 않음)" % stem)
		# ② 사연
		var text := c.dialogue
		_expect(errs, text.length() <= 280 and text.count("\n") == 1, "[② %s] 사연이 280자 · 문단 둘 밖이다 (%d자)" % [stem, text.length()])
		for ch in text:
			if ch >= "0" and ch <= "9":
				errs.append("[② %s] 사연에 숫자가 있다" % stem)
				break
		var second: String = text.split("\n")[1] if text.count("\n") == 1 else ""
		if str(want[0]) == "timed":
			_expect(errs, second.contains("종") and second.contains("전에"), "[② %s] 둘째 문단에 '종' · '전에'가 없다" % stem)
		else:
			_expect(errs, second.contains("맞지"), "[② %s] 둘째 문단에 '맞지'가 없다" % stem)
		# ④ 카드 줄 수
		_expect(errs, SelectScript.condition_lines(c) <= SelectScript.COND_LINES, "[④ %s] 카드 조건 %d줄" % [stem, SelectScript.condition_lines(c)])
		# ⑤ 한마디 넷
		for line in [c.success_line, c.fail_line, c.partial_line, c.decline_line]:
			_expect(errs, String(line).length() <= ClientLines.SETTLE_MAX, "[⑤ %s] 한마디 %d자 (상한 %d)" % [stem, String(line).length(), ClientLines.SETTLE_MAX])
	# ③ 인용한 글
	for stem: String in PRESERVED_C2.keys():
		if not by_name.has(stem):
			errs.append("[③ %s] 판이 없다" % stem)
			continue
		var c3: Commission = by_name[stem]
		for quote: String in PRESERVED_C2[stem]:
			var found := c3.dialogue.contains(quote) or c3.success_line.contains(quote) or c3.partial_line.contains(quote) or c3.fail_line.contains(quote)
			_expect(errs, found, "[③ %s] 인용한 글이 없다: %s" % [stem, quote])
	# ⑥ INFO
	for stem: String in R10C2_FILES.keys():
		if by_name.has(stem):
			var c6: Commission = by_name[stem]
			print("INFO T560 ⑥ %s 결투 화면 %d줄 · 카운터 %d줄" % [stem,
				SelectScript.text_lines("\n".join(c6.describe()), 16, 310.0),
				SelectScript.text_lines("\n".join(c6.describe_compact()), 18, 790.0)])
	return _result(errs)
