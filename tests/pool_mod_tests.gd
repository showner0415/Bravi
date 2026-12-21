extends RefCounted
## T559: 풀 판 바꾸기 ㄱ의 데이터(계획 R10c, 결정 5256~5261). 로드한 자원은 읽기만 한다.
## T560: 게이지 판 바꾸기 ㄴ의 데이터(계획 R10c ㄴ, 결정 5268 · 5270 · 5271). 짝 표는 meter_mod_tests.gd의 PAIRS를 그대로 본다.

## T563: 차례 + 밀착 진짜 판의 데이터(계획 R11b, 결정 5312 · 5313). 로드한 자원은 읽기만 한다.

const DT := preload("res://scripts/duel/duel_types.gd")
const SelectScript := preload("res://scripts/commission/commission_select.gd")
const ClientLines := preload("res://tests/client_line_tests.gd")
const MeterMod := preload("res://tests/meter_mod_tests.gd")

const COMMISSION_DIR := "res://data/commissions"

## 줄기 → {"part": 부위, "mod": ["timed", kind, bell] | ["forbid", kind]}
const R10C_FILES := {
	"fathers_sword_1": {"part": 3, "mod": ["timed", 0, 50]},
	"veteran_3": {"part": 4, "mod": ["timed", 1, 60]},
	"lace_2": {"part": 3, "mod": ["forbid", 0], "graze": 10},
}
const PRESERVED := {
	"fathers_sword_1": ["그 전에 제가 판을 잡았어요"],
	"lace_2": ["법도대로면 칼은 제가 들었어야 해요"],
	"bet_hand": ["셈도 안 하고 성문 쪽 순례자들한테 가더군"],
}
const LINE_FIXED: Array[String] = ["bet_hand"]

## 줄기 → {"cond": 짝 표의 줄 이름, "keep": 본 조건의 옛 값, "mod": ["forbid", kind] | ["timed", kind, bell]}
const R10C2_FILES := {
	"masterpiece_2": {"cond": "HOLD", "keep": {"blocks_needed": 8, "early_touch_penalty": 45}, "mod": ["forbid", 2]},
	"dojo_1": {"cond": "SPAR", "keep": {"topples_needed": 3, "wound_score": 0}, "mod": ["timed", 0, 45]},
}
const PRESERVED_C2 := {
	"masterpiece_2": ["시험관도 과부의 도제였대요", "그래서 더 굽히지 않는대요"],
	"dojo_1": ["빚쟁이와 칼싸움한 늙은이가 된다", "칼집을 챙겨 나갔다"],
}

## 줄기 → {"steps": [[부위, 유효타 필요], ...], "miss": 밀착 덧조건 감점}
const R11B_FILES := {"lace_1": {"steps": [[3, false], [5, true]], "miss": 30}}
const LACE1_FIRST := "멋쟁이 로렌초요. 검사관이 기어이 내 장화 밑창에서 레이스를 꺼냈소. 주인이 안 나서니 운반인이 밀수꾼이라며 세관 게시판에 내 이름을 걸었소. 건너편 의뢰소는 벌금을 물어 주고 나를 또 빌려 쓰겠다더군. 그 검사관은 제복을 세 번 스치면 검사필 빗금을 긋소."
const R11B_KEEP := {"lace_1": ["이번엔 내 돈으로 대리를 사겠소", "손님 이름을 입에 올리지 않소", "제복을 세 번 스치면 검사필 빗금을 긋소", "칼 든 팔을 스치", "다리를 베", "코앞"]}

var _tree: SceneTree


func list(tree: SceneTree) -> Array:
	_tree = tree
	return [
		{"id": "T559", "name": "풀 판 바꾸기 ㄱ의 데이터: 본 조건 · 덧조건 값 · 사연의 말 · 인용한 글 · 카드 줄 수 · 한마디 길이 · 같은 상대 같은 종류(덤 포함 · 금지 · 시간 창은 kind까지) 둘까지 · 반증 둘", "fn": t559_pool_swap_data},
		{"id": "T560", "name": "게이지 판 바꾸기 ㄴ의 데이터: 본 조건 값 그대로 · 덧조건 하나 · 짝 표 ○ · 덤 주문 없음 · 사연의 말 · 인용한 글 · 카드 줄 수 · 한마디 길이", "fn": t560_meter_swap_data},
		{"id": "T563", "name": "차례 + 밀착 진짜 판의 데이터: 단계 · 감점 · 덧조건 하나 · 덤 없음 · 첫 문단 그대로 · 둘째 문단 110자 · 노트 인용 · 한마디 · 카드 줄 수", "fn": t563_seq_close_data},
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


## 결정 5377 — T575 ⑤도 이 함수로 센다. 금지는 무엇을 금하느냐, 시간 창은 종 전 · 뒤가 따로다.
func _mod_class(m: CommissionCondition) -> String:
	if m is ForbidCondition:
		return "금지:%d" % int((m as ForbidCondition).kind)
	if m is TimedCondition:
		return "시간 창:%d" % int((m as TimedCondition).kind)
	if m is CloseFinishCondition:
		return "밀착"
	if m is SignatureFinishCondition:
		return "장기"
	return ""


func _board_of(stem: String) -> String:
	var cut := stem.length()
	for marker in ["_s1_", "_pre_"]:
		var at := stem.find(marker)
		if at >= 0:
			cut = mini(cut, at)
	return stem.substr(0, cut)


## 판의 덧조건과 덤의 덧조건이 가진 종류 열쇠 집합. 로드한 자원은 읽기만 한다.
func _kind_keys(c: Commission) -> Dictionary:
	var keys := {}
	var mods: Array[CommissionCondition] = []
	mods.append_array(c.modifiers)
	if c.extra_order != null and c.extra_order.modifier != null:
		mods.append(c.extra_order.modifier)
	for m in mods:
		var cls := _mod_class(m)
		if cls != "":
			keys[cls] = true
	return keys


## rows의 원소는 [board, opp, keys]. "opp|열쇠" -> 판 이름 정렬 목록.
func _kind_boards(rows: Array) -> Dictionary:
	var seen := {}
	for row in rows:
		for cls: String in (row[2] as Dictionary).keys():
			var key := "%s|%s" % [row[1], cls]
			if not seen.has(key):
				seen[key] = {}
			(seen[key] as Dictionary)[row[0]] = true
	var out := {}
	for key: String in seen.keys():
		var boards: Array = (seen[key] as Dictionary).keys()
		boards.sort()
		out[key] = boards
	return out


func _kind_overflow(rows: Array) -> Array[String]:
	var out: Array[String] = []
	var by_key := _kind_boards(rows)
	for key: String in by_key.keys():
		var boards: Array = by_key[key]
		if boards.size() >= 3:
			out.append("%s -> %s" % [key, ", ".join(PackedStringArray(boards))])
	return out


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
				# R13b2 decision 5415 · 5418: lace_2 turns on graze_penalty.
				_expect(errs, int(tp.target_part) == int(row["part"]) and tp.graze_penalty == int(row.get("graze", 0)) and tp.hit_penalty == 30, "[① %s] 부위 조건 값이 표와 다르다" % stem)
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
	# ⑥ 같은 상대 같은 종류(덧조건 · 덤) 둘까지(판 이름은 _s1_ · _pre_ 뒤를 자른 것마다 한 번)
	var rows: Array = []
	for c6 in all:
		var opp := c6.opponent.resource_path if c6.opponent != null else ""
		rows.append([_board_of(c6.resource_path.get_file().get_basename()), opp, _kind_keys(c6)])
	for line in _kind_overflow(rows):
		errs.append("[⑥] 같은 상대 같은 종류(덧조건 · 덤)가 셋 이상이다: %s" % line)
	var filled := _kind_boards(rows)
	for key: String in filled.keys():
		var fb: Array = filled[key]
		if fb.size() == 2:
			print("INFO T559 ⑥ 찬 자리 %s -> %s" % [key, ", ".join(PackedStringArray(fb))])
	# ⑥ 반증 — 새로 지은 객체만
	var fake_rows: Array = []
	for i in 3:
		var fake := Commission.new()
		var thrust := ForbidCondition.new()
		thrust.kind = ForbidCondition.Kind.THRUST
		if i < 2:
			var mods: Array[CommissionCondition] = [thrust]
			fake.modifiers = mods
		else:
			fake.extra_order = ExtraOrder.new()
			fake.extra_order.modifier = thrust
		fake_rows.append(["fake_%d" % i, "fake_opp", _kind_keys(fake)])
	_expect(errs, not _kind_overflow(fake_rows).is_empty(), "[⑥ 반증 ⓐ] 덤까지 세면 셋인 자리를 못 잡는다")
	var touched := ForbidCondition.new()
	touched.kind = ForbidCondition.Kind.TOUCHED
	var fake_c2 := Commission.new()
	fake_c2.extra_order = ExtraOrder.new()
	fake_c2.extra_order.modifier = touched
	fake_rows[2] = ["fake_2", "fake_opp", _kind_keys(fake_c2)]
	_expect(errs, _kind_overflow(fake_rows).is_empty(), "[⑥ 반증 ⓑ] kind가 다른데도 같은 종류로 센다")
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


func t563_seq_close_data() -> String:
	var errs: Array[String] = []
	var all := CommissionLibrary.load_tree(COMMISSION_DIR)
	var by_name := _by_stem(all)
	for stem: String in R11B_FILES.keys():
		if not by_name.has(stem):
			errs.append("[%s] 판이 없다" % stem)
			continue
		var c: Commission = by_name[stem]
		var row: Dictionary = R11B_FILES[stem]
		# ① 본 조건 하나 = 차례, 덧조건 하나 = 밀착, 덤 없음
		_expect(errs, c.conditions.size() == 1, "[① %s] 본 조건 수 %d" % [stem, c.conditions.size()])
		if c.conditions.size() == 1:
			var sq := c.conditions[0] as SequenceCondition
			_expect(errs, sq != null, "[① %s] 본 조건이 차례가 아니다" % stem)
			if sq != null:
				var want_steps: Array = row["steps"]
				_expect(errs, sq.steps.size() == want_steps.size(), "[① %s] 단계 수 %d" % [stem, sq.steps.size()])
				if sq.steps.size() == want_steps.size():
					for i in want_steps.size():
						var w: Array = want_steps[i]
						_expect(errs, int(sq.steps[i].part) == int(w[0]) and sq.steps[i].need_hit == bool(w[1]), "[① %s] 단계 %d가 표와 다르다" % [stem, i])
				_expect(errs, sq.order_penalty == 25 and sq.skip_penalty == 50 and sq.hit_penalty == 30, "[① %s] 감점이 25 · 50 · 30이 아니다" % stem)
		_expect(errs, c.modifiers.size() == 1, "[① %s] 덧조건 수 %d (기대 1)" % [stem, c.modifiers.size()])
		if c.modifiers.size() == 1:
			var cf := c.modifiers[0] as CloseFinishCondition
			_expect(errs, cf != null and cf.miss_penalty == int(row["miss"]), "[① %s] 덧조건이 밀착 -%d가 아니다" % [stem, int(row["miss"])])
		_expect(errs, c.extra_order == null, "[① %s] 덤 주문이 있다" % stem)
		# ② 사연
		var text := c.dialogue
		_expect(errs, text.length() <= 280 and text.count("\n") == 1, "[② %s] 사연이 280자 · 문단 둘 밖이다 (%d자)" % [stem, text.length()])
		for ch in text:
			if ch >= "0" and ch <= "9":
				errs.append("[② %s] 사연에 숫자가 있다" % stem)
				break
		var paras := text.split("\n")
		if paras.size() == 2:
			_expect(errs, paras[0] == LACE1_FIRST, "[② %s] 첫 문단이 옛 글과 다르다" % stem)
			_expect(errs, paras[1].length() <= DialoguePages.SOFT_MAX, "[② %s] 둘째 문단 %d자 (상한 %d)" % [stem, paras[1].length(), DialoguePages.SOFT_MAX])
			print("INFO T563 ② %s 문단 길이 %d · %d" % [stem, paras[0].length(), paras[1].length()])
			# ③ 사연에 있어야 할 말 — 조건 셋은 둘째 문단에
			for quote: String in R11B_KEEP[stem]:
				var where := String(paras[1]) if ["칼 든 팔을 스치", "다리를 베", "코앞"].has(quote) else text
				_expect(errs, where.contains(quote), "[③ %s] 있어야 할 말이 없다: %s" % [stem, quote])
		# ④ 한마디 넷
		for line in [c.success_line, c.fail_line, c.partial_line, c.decline_line]:
			_expect(errs, String(line).length() <= ClientLines.SETTLE_MAX, "[④ %s] 한마디 %d자 (상한 %d)" % [stem, String(line).length(), ClientLines.SETTLE_MAX])
		_expect(errs, c.partial_line.contains("부탁한 대로는 아니었"), "[④ %s] 반쯤 줄에 '부탁한 대로는 아니었'이 없다" % stem)
		_expect(errs, not c.fail_line.contains("멀쩡"), "[④ %s] 못 해냄 줄에 '멀쩡'이 있다" % stem)
		# ⑤ 카드 줄 수
		_expect(errs, SelectScript.condition_lines(c) <= SelectScript.COND_LINES, "[⑤ %s] 카드 조건 %d줄" % [stem, SelectScript.condition_lines(c)])
		# ⑥ INFO
		print("INFO T563 ⑥ %s 결투 화면 %d줄 · 카운터 %d줄" % [stem,
			SelectScript.text_lines("\n".join(c.describe()), 16, 310.0),
			SelectScript.text_lines("\n".join(c.describe_compact()), 18, 790.0)])
	return _result(errs)
