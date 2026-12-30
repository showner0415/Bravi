extends RefCounted
## T546: 진짜 판의 덧조건 얹기 데이터(계획 R09f, 결정 5170~5177). R09F_FILES는 C2~C4가 채운다(C1은 빈 표).
## T547: 묶은 한 줄(describe_compact)과 카드 · 결투 화면(결정 5171 · 5172). 로드한 자원은 .duplicate(true) 사본으로만 쓴다.

const DT := preload("res://scripts/duel/duel_types.gd")
const SelectScript := preload("res://scripts/commission/commission_select.gd")
const ChainTests := preload("res://tests/chain_tests.gd")
const ClientLines := preload("res://tests/client_line_tests.gd")

const PART := DT.Part

const COMMISSION_DIR := "res://data/commissions"
const TRIAL_DIR := "res://data/trials"
const DUEL_PATH := "res://scenes/duel/duel.tscn"
const HATTER_PATH := "res://data/commissions/variants/pair_hatter.tres"
const BOTTOM_LIMIT := 156.0
# 2972: 스토리 가지가 지은 판 — 덧조건 얹기를 BACKLOG 113a-4로 미룸, 얹은 판은 이 표에서 뺀다
const STORY_PLAIN_ONCE := ["boar_ledger", "draper_customs", "gambler_hand", "pippo_law", "porter_price", "porter_stage", "usurer_brow", "lorenzo_peg", "chestnut_bank", "flower_steps", "lamp_alley", "paper_blot"]  # lamp_alley · paper_blot: 209c(3348) 몸통 · 칼 든 팔 유효타만 한 번뿐인 판 · lorenzo_peg: 208(3309) 모자 유효타만 한 번뿐인 판 · chestnut_bank · flower_steps: 208c(3328) 덧조건 없는 유효타만

## 줄기 이름 → {"main": "part" | "first", "part": 부위(part일 때), "mods": [["close"] | ["forbid", kind] | ["timed", kind], ...]}
const R09F_FILES := {
	"veteran_1": {"main": "first", "mods": [["close"], ["forbid", 3]]},
	"dance_beat": {"main": "first", "mods": [["forbid", 3]]},
	"dyers_1": {"main": "part", "part": 3, "mods": [["close"]]},
	"raffaele_pond": {"main": "part", "part": 3, "mods": [["timed", 0]]},
	"draper_belt": {"main": "part", "part": 2, "mods": [["forbid", 0]]},
	"appeal_2": {"main": "part", "part": 2, "mods": [["forbid", 1]]},
	"draper_tent": {"main": "first", "mods": [["close"]]},
	"pippo_smoke": {"main": "part", "part": 2, "mods": [["close"]]},
	"deposito_3": {"main": "first", "mods": [["close"]]},  # 208(3318)
	"button_measure": {"main": "part", "part": 2, "mods": [["close"]]},  # 208c(3323)
	"apprentice_stand": {"main": "part", "part": 5, "mods": [["close"]]},  # 209(3337)
	"dry_well": {"main": "first", "mods": [["close"]]},  # 209(3337)
	"ottavia_curfew": {"main": "part", "part": 2, "mods": [["close"]]},  # 209(3337)
}
## 줄기 이름 → 노트가 인용하는 글 목록(dialogue · success_line · partial_line 가운데 하나에 그대로 든다)
const PRESERVED := {
	"veteran_1": ["피 한 방울이면 시비를 거두는"],
	"dance_beat": ["막기만 하면 꾸짖듯 찌르니 막기를 뗐다 다시 올리세요."],
	"dyers_1": ["그 멋쟁이는 칼이 세 번 스치면 성나서 뛰어들어요."],
	"raffaele_pond": ["이번엔 결투장만 대신 받아 주시오."],
	"draper_belt": ["새 칼띠 감은 내가 외상으로 대 주겠소. 장부에는 적어 두지만, 다음 장날에도 마주칠 사람이니."],
	"appeal_2": ["양봉가 쪽 대리 값은 내가 치르겠소."],
}

var _tree: SceneTree
var _live: Array[Node] = []


func list(tree: SceneTree) -> Array:
	_tree = tree
	return [
		{"id": "T546", "name": "진짜 판의 덧조건 얹기 데이터: 본 조건 · 덧조건 차례와 값 · 사연의 말 · 인용한 글 · 카드 줄 수 · 한마디 길이", "fn": t546_swap_mod_data},
		{"id": "T547", "name": "묶은 한 줄과 화면: 하나 이하면 describe와 같음 · 둘이면 한 줄 · 카드 3줄 · 결투 화면 5줄 · 덧조건 둘의 데이터 규칙", "fn": t547_compact_screen},
	]


func cleanup() -> void:
	for node in _live:
		if is_instance_valid(node):
			if node.get_parent() != null:
				node.get_parent().remove_child(node)
			node.free()
	_live.clear()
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


# ================================================================ T546

func t546_swap_mod_data() -> String:
	var errs: Array[String] = []
	var by_name := _by_stem(CommissionLibrary.load_tree(COMMISSION_DIR))
	for stem: String in R09F_FILES.keys():
		if not by_name.has(stem):
			errs.append("[%s] 판이 없다" % stem)
			continue
		var c: Commission = by_name[stem]
		var row: Dictionary = R09F_FILES[stem]
		# ① 본 조건 · 덧조건의 차례 · 종류 · 값
		_expect(errs, c.conditions.size() == 1, "[① %s] 본 조건 수 %d" % [stem, c.conditions.size()])
		if c.conditions.size() == 1:
			if str(row["main"]) == "part":
				var tp := c.conditions[0] as TargetPartCondition
				_expect(errs, tp != null, "[① %s] 본 조건이 부위가 아니다" % stem)
				if tp != null:
					_expect(errs, int(tp.target_part) == int(row["part"]) and tp.graze_penalty == 0 and tp.hit_penalty == 30, "[① %s] 부위 조건 값이 표와 다르다" % stem)
			else:
				_expect(errs, c.conditions[0] is FirstBloodCondition, "[① %s] 본 조건이 첫 피가 아니다" % stem)
		var mods: Array = row["mods"]
		_expect(errs, c.modifiers.size() == mods.size(), "[① %s] 덧조건 수 %d (기대 %d)" % [stem, c.modifiers.size(), mods.size()])
		for i in mini(c.modifiers.size(), mods.size()):
			errs.append_array(_mod_errors(stem, c.modifiers[i], mods[i] as Array))
		# ② 둘째 문단의 말
		var text := c.dialogue
		_expect(errs, text.length() <= 280 and text.count("\n") == 1, "[② %s] 사연이 280자 · 문단 둘 밖이다" % stem)
		for ch in text:
			if ch >= "0" and ch <= "9":
				errs.append("[② %s] 사연에 숫자가 있다" % stem)
				break
		for m in mods:
			errs.append_array(_words_errors(stem, text, m as Array))
		# ⑤ 한마디 넷
		for line in [c.success_line, c.fail_line, c.partial_line, c.decline_line]:
			_expect(errs, String(line).length() <= ClientLines.SETTLE_MAX, "[⑤ %s] 한마디 %d자 (상한 %d)" % [stem, String(line).length(), ClientLines.SETTLE_MAX])
		# ④ 카드 줄 수
		_expect(errs, SelectScript.condition_lines(c) <= SelectScript.COND_LINES, "[④ %s] 카드 조건 %d줄" % [stem, SelectScript.condition_lines(c)])
	# ③ 인용한 글
	for stem: String in PRESERVED.keys():
		if not by_name.has(stem):
			errs.append("[③ %s] 판이 없다" % stem)
			continue
		var c3: Commission = by_name[stem]
		for quote: String in PRESERVED[stem]:
			var found := c3.dialogue.contains(quote) or c3.success_line.contains(quote) or c3.partial_line.contains(quote)
			_expect(errs, found, "[③ %s] 인용한 글이 없다: %s" % [stem, quote])
	# ⑥ 표에 한 번뿐인 판 둘이 다 들었을 때만: 한 번뿐인 판에 덧조건 없는 부위 · 유효타만이 남지 않는다
	var once := {}
	for id: String in ChainTests.ONE_OFFS.keys():
		once[id] = true
	for id: String in ChainTests.GATED_ONE_OFFS.keys():
		once[id] = true
	var plain := 0
	var plain_once: Array[String] = []
	for stem: String in by_name.keys():
		var c6: Commission = by_name[stem]
		if not c6.modifiers.is_empty() or c6.conditions.size() != 1 or not (c6.conditions[0] is TargetPartCondition):
			continue
		if (c6.conditions[0] as TargetPartCondition).graze_penalty > 0:
			continue
		plain += 1
		if once.has(stem):
			plain_once.append(stem)
	plain_once.sort()
	if R09F_FILES.has("raffaele_pond") and R09F_FILES.has("draper_belt"):
		var left_once: Array[String] = []
		for name6: String in plain_once:
			if not STORY_PLAIN_ONCE.has(name6):
				left_once.append(name6)
		_expect(errs, left_once.is_empty(), "[⑥] 덧조건 없는 부위 · 유효타만 한 번뿐인 판이 남았다: %s" % ", ".join(left_once))
		for name6: String in STORY_PLAIN_ONCE:
			_expect(errs, plain_once.has(name6), "[⑥] 미룸 표의 %s는 이제 덧조건이 있다 — 표에서 뺀다" % name6)
	# ⑦ INFO
	print("INFO T546 ⑦ 덧조건 없는 부위 · 유효타만 파일 %d · 한 번뿐인 판 %d(%s)" % [plain, plain_once.size(), ", ".join(plain_once)])
	for stem: String in R09F_FILES.keys():
		if by_name.has(stem):
			var c7: Commission = by_name[stem]
			print("INFO T546 ⑦ %s 결투 화면 %d줄 · 카운터 %d줄" % [stem,
				SelectScript.text_lines("\n".join(c7.describe()), 16, 310.0),
				SelectScript.text_lines("\n".join(c7.describe_compact()), 18, 790.0)])
	return _result(errs)


func _mod_errors(stem: String, mod: CommissionCondition, want: Array) -> Array[String]:
	var out: Array[String] = []
	var kind: String = want[0]
	if kind == "close":
		var cf := mod as CloseFinishCondition
		if cf == null or cf.miss_penalty != 30:
			out.append("[① %s] 덧조건이 밀착 끝내기(-30)가 아니다" % stem)
	elif kind == "forbid":
		var fb := mod as ForbidCondition
		if fb == null or int(fb.kind) != int(want[1]) or fb.penalty_per != 25:
			out.append("[① %s] 덧조건이 금지 kind %d(-25)가 아니다" % [stem, int(want[1])])
	elif kind == "timed":
		var tm := mod as TimedCondition
		if tm == null or int(tm.kind) != int(want[1]) or tm.miss_penalty != 30 or tm.bell_sec < 30 or tm.bell_sec > 120:
			out.append("[① %s] 덧조건이 시간 창 kind %d(-30, 종 30~120)가 아니다" % [stem, int(want[1])])
	return out


func _words_errors(stem: String, text: String, want: Array) -> Array[String]:
	var out: Array[String] = []
	var kind: String = want[0]
	if kind == "close":
		if not (text.contains("코앞") and text.contains("무너뜨린 뒤")):
			out.append("[② %s] 사연에 '코앞' · '무너뜨린 뒤'가 없다" % stem)
	elif kind == "forbid":
		var word := {0: "찌르", 1: "물러서", 3: "부르지"}.get(int(want[1]), "") as String
		if word == "" or not text.contains(word):
			out.append("[② %s] 사연에 금지 kind %d의 말 '%s'가 없다" % [stem, int(want[1]), word])
	elif kind == "timed":
		if not (text.contains("종") and text.contains("전에")):
			out.append("[② %s] 사연에 '종' · '전에'가 없다" % stem)
	return out


# ================================================================ T547

func t547_compact_screen() -> String:
	var errs: Array[String] = []
	# ① 두 트리: 덧조건이 하나 이하면 describe_compact() == describe()
	for tree_path: String in [COMMISSION_DIR, TRIAL_DIR]:
		for c: Commission in CommissionLibrary.load_tree(tree_path):
			var name := c.resource_path.get_file()
			if c.modifiers.size() <= 1:
				_expect(errs, c.describe_compact() == c.describe(), "[① %s] 덧조건 하나 이하인데 묶은 글이 다르다" % name)
	# ② 메모리 의뢰: 두 줄 · 둘째 줄이 승인된 글
	var mem := Commission.new()
	var tp := TargetPartCondition.new()
	tp.target_part = PART.HAT
	tp.graze_penalty = 0
	mem.conditions.append(tp)
	mem.modifiers.append(CloseFinishCondition.new())
	mem.modifiers.append(_habit_forbid())
	var compact := mem.describe_compact()
	_expect(errs, compact.size() == 2, "[②] 묶은 글이 %d줄 (기대 2)" % compact.size())
	if compact.size() == 2:
		_expect(errs, compact[1] == "밀착에서 끝내기 -30 / 버릇 피하기 -25씩", "[②] 둘째 줄: %s" % compact[1])
	_expect(errs, mem.describe().size() == 3, "[②] describe()가 %d줄 (기대 3)" % mem.describe().size())
	# ③ 카드: pair_hatter 사본의 덧조건을 둘로 갈아 끼운다
	var swapped := (load(HATTER_PATH) as Commission).duplicate(true) as Commission
	swapped.modifiers.assign([CloseFinishCondition.new(), _habit_forbid()])
	var card_lines := SelectScript.condition_lines(swapped)
	_expect(errs, card_lines <= SelectScript.COND_LINES, "[③] 카드 조건 %d줄 (K1 — 짧은 글이 필요하다)" % card_lines)
	# ④ 결투 화면: 같은 사본으로 장면을 띄운다
	var duel := _spawn(swapped)
	duel.call("advance", 1.0 / 60.0)
	var hud := duel.get_node("HUD")
	var label: Label = hud.get("_condition_label")
	var lines := label.get_line_count()
	var line_h := 0.0
	if lines > 0:
		line_h = label.get_line_height() + label.get_theme_constant("line_spacing")
	else:
		var lf: Font = label.get_theme_default_font()
		var fs := label.get_theme_font_size("font_size")
		var h := lf.get_multiline_string_size(label.text, HORIZONTAL_ALIGNMENT_LEFT, label.size.x, fs, -1, TextServer.BREAK_WORD_BOUND | TextServer.BREAK_MANDATORY).y
		lines = label.text.count("\n") + 1
		line_h = h / maxf(float(lines), 1.0) + label.get_theme_constant("line_spacing")
	var bottom := 50.0 + lines * line_h
	_expect(errs, lines <= 4, "[④] 결투 화면 조건 %d줄 (K2, 한도 4줄)" % lines)
	_expect(errs, bottom <= BOTTOM_LIMIT, "[④] 조건 칸 바닥 %.1f > %.0f (K2)" % [bottom, BOTTOM_LIMIT])
	var meter: Control = hud.get("_meter")
	_expect(errs, meter != null and not meter.visible, "[④] 부위 조건인데 본 조건 게이지가 보인다")
	print("INFO T547 ④ 결투 화면 조건 %d줄 · 바닥 %.1f" % [lines, bottom])
	cleanup_live()
	# ⑤ 5172 규칙: 덧조건 둘 이상은 A 하나 + HABIT 하나 · 상대 버릇 CLOSE_TELLS, 진짜 판 트리의 07 HABIT은 A와 함께
	for tree_path: String in [COMMISSION_DIR, TRIAL_DIR]:
		for c: Commission in CommissionLibrary.load_tree(tree_path):
			var name5 := c.resource_path.get_file()
			var closes := 0
			var habits := 0
			for mod in c.modifiers:
				if mod is CloseFinishCondition:
					closes += 1
				elif mod is ForbidCondition and (mod as ForbidCondition).kind == ForbidCondition.Kind.HABIT:
					habits += 1
			if c.modifiers.size() >= 2:
				_expect(errs, closes == 1 and habits == 1 and c.modifiers.size() == 2, "[⑤ %s] 덧조건 둘은 A 하나 + 버릇 피하기 하나여야 한다" % name5)
				var tells := false
				if c.opponent != null:
					for habit: HabitData in c.opponent.habits:
						if habit.trigger == HabitData.Trigger.CLOSE_TELLS:
							tells = true
				_expect(errs, tells, "[⑤ %s] 덧조건 둘인데 상대 버릇이 붙어 있음이 아니다" % name5)
			if tree_path == COMMISSION_DIR and habits > 0 and c.opponent != null:
				var tells2 := false
				for habit2: HabitData in c.opponent.habits:
					if habit2.trigger == HabitData.Trigger.CLOSE_TELLS:
						tells2 = true
				if tells2:
					_expect(errs, closes == 1, "[⑤ %s] 붙어 있음 상대에 버릇 피하기를 걸면 A도 가져야 한다" % name5)
	return _result(errs)


func _habit_forbid() -> ForbidCondition:
	var forbid := ForbidCondition.new()
	forbid.kind = ForbidCondition.Kind.HABIT
	return forbid


func _spawn(commission: Commission) -> Node:
	var duel: Node = (load(DUEL_PATH) as PackedScene).instantiate()
	duel.set("commission", commission)
	duel.set("mouse_aim_enabled", false)
	duel.set("rng_seed", 1)
	_tree.root.add_child(duel)
	_live.append(duel)
	return duel


func cleanup_live() -> void:
	var keep := _tree
	cleanup()
	_tree = keep
