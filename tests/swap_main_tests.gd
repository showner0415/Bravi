extends RefCounted
## T548: 본 조건을 갈음한 판의 데이터(계획 R09g, 결정 5187~5193). R09G_FILES는 C2 · C3이 채운다(C1은 빈 표).
## T549: 결투 화면의 갈음한 판(사본으로만).

const DT := preload("res://scripts/duel/duel_types.gd")
const SelectScript := preload("res://scripts/commission/commission_select.gd")
const ChainTests := preload("res://tests/chain_tests.gd")
const ClientLines := preload("res://tests/client_line_tests.gd")

const PART := DT.Part

const COMMISSION_DIR := "res://data/commissions"
const TRIAL_DIR := "res://data/trials"
const DUEL_PATH := "res://scenes/duel/duel.tscn"

## 줄기 이름 → {"kind": "flourish" | "provoke", "opp": 상대 파일 이름, (provoke만) "finish": 부위, "count": N, "note": trigger_note}
const R09G_FILES := {
	"town_gown_3": {"kind": "flourish", "opp": "opponent_12.tres", "recipe": {"part": 1, "cover": 1, "lunge": 1}, "clap_part": PART.SWORD_HAND, "labels": {}},
	"relic_3": {"kind": "flourish", "opp": "opponent_11.tres", "recipe": {"sweep": 1, "head": 1, "habit": 1}, "clap_part": -1, "labels": {"habit": "가면 찌름 받아냄"}},
	"dojo_2": {"kind": "flourish", "opp": "opponent_06.tres", "recipe": {"feint": 1, "habit": 1, "head": 1}, "clap_part": -1, "labels": {"habit": "챙 베기 받아냄"}},
	"customs_boots": {"kind": "provoke", "opp": "opponent_03.tres", "finish": PART.LEGS, "count": 3, "note": "상대를 어디든 3번 스치면"},
}
## 노트가 인용하는 글(dialogue · success_line · partial_line 가운데 하나에 그대로)
const PRESERVED := {
	"town_gown_3": ["방앗간 마을에 못 돌아갑니다"],
	"relic_3": ["성인의 것인지는 저도 모릅니다", "함에 맡긴 기도가 진짜일 뿐이지요"],
	"dojo_2": ["비토리오는 대리끼리 칼로 정하래요", "마루가 놀면 빚도 안 줄어요"],
	"customs_boots": ["검사관은 혐의자에게 먼저 칼을 들 수 없소. 그래서 대리인을 사러 왔소"],
}
## 옛 조건을 말하는 낱말 — 한마디 셋(해냄 · 반쯤 · 못 해냄)에 없어야 한다(5191)
const STALE_WORDS := {
	"town_gown_3": ["다리"], "dojo_2": ["다리", "절뚝"], "relic_3": ["다른 데"], "customs_boots": ["다른 데도", "멀쩡"],
}

var _tree: SceneTree
var _live: Array[Node] = []


func list(tree: SceneTree) -> Array:
	_tree = tree
	return [
		{"id": "T548", "name": "본 조건을 갈음한 판의 데이터: 조건 · 상대 · 사연의 말 · 인용한 글 · 옛 낱말 · 한마디 길이 · 카드 줄 수", "fn": t548_swap_main_data},
		{"id": "T549", "name": "결투 화면의 갈음한 판: 조건 클래스 · 게이지 글 · 조건 칸 줄 수", "fn": t549_swap_screen},
	]


func cleanup() -> void:
	for node in _live:
		if is_instance_valid(node):
			if node.get_parent() != null:
				node.get_parent().remove_child(node)
			node.free()
	_live.clear()
	_tree = null


func cleanup_live() -> void:
	var keep := _tree
	cleanup()
	_tree = keep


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


# ================================================================ T548

func t548_swap_main_data() -> String:
	var errs: Array[String] = []
	var by_name := _by_stem(CommissionLibrary.load_tree(COMMISSION_DIR))
	for stem: String in R09G_FILES.keys():
		if not by_name.has(stem):
			errs.append("[%s] 판이 없다" % stem)
			continue
		var c: Commission = by_name[stem]
		var row: Dictionary = R09G_FILES[stem]
		var is_flourish := str(row["kind"]) == "flourish"
		# ① 본 조건 하나 · 덧조건 없음 · 상대 · 값
		_expect(errs, c.conditions.size() == 1, "[① %s] 본 조건 수 %d" % [stem, c.conditions.size()])
		_expect(errs, c.modifiers.is_empty(), "[① %s] 덧조건이 있다" % stem)
		var opp_name := ""
		if c.opponent != null:
			opp_name = c.opponent.resource_path.get_file()
		_expect(errs, opp_name == str(row["opp"]), "[① %s] 상대 %s (기대 %s)" % [stem, opp_name, str(row["opp"])])
		if c.conditions.size() == 1:
			if is_flourish:
				var fc := c.conditions[0] as FlourishCondition
				_expect(errs, fc != null, "[① %s] 본 조건이 관중 앞에서가 아니다" % stem)
				if fc != null:
					_expect(errs, fc.claps_needed == 3 and fc.per_kind == 1 and fc.short_penalty == 25, "[① %s] 관중 앞에서 값이 표와 다르다" % stem)
					var want_recipe: Dictionary = row["recipe"]
					var want_labels: Dictionary = row["labels"]
					_expect(errs, fc.recipe.keys() == want_recipe.keys(), "[① %s] recipe 열쇠 %s" % [stem, str(fc.recipe.keys())])
					for key in want_recipe:
						_expect(errs, int(fc.recipe.get(key, 0)) == int(want_recipe[key]), "[① %s] recipe %s 상한" % [stem, key])
					_expect(errs, fc.clap_part == int(row["clap_part"]), "[① %s] clap_part %d" % [stem, fc.clap_part])
					_expect(errs, fc.labels.size() == want_labels.size(), "[① %s] labels %s" % [stem, str(fc.labels)])
					for key in want_labels:
						_expect(errs, str(fc.labels.get(key, "")) == str(want_labels[key]), "[① %s] labels %s" % [stem, key])
			else:
				var pc := c.conditions[0] as ProvokeCondition
				_expect(errs, pc != null, "[① %s] 본 조건이 끌어내기가 아니다" % stem)
				if pc != null:
					_expect(errs, pc.count == int(row["count"]) and int(pc.finish_part) == int(row["finish"]) and pc.trigger_note == str(row["note"]), "[① %s] 끌어내기 값이 표와 다르다" % stem)
					_expect(errs, pc.short_penalty == 25 and pc.hit_penalty == 30, "[① %s] 끌어내기 감점이 표와 다르다" % stem)
		# ② 사연
		var text := c.dialogue
		_expect(errs, text.length() <= 280 and text.count("\n") == 1, "[② %s] 사연이 280자 · 문단 둘 밖이다" % stem)
		for ch in text:
			if ch >= "0" and ch <= "9":
				errs.append("[② %s] 사연에 숫자가 있다" % stem)
				break
		if not is_flourish:
			var second := text.get_slice("\n", 1)
			_expect(errs, second.contains("피하지 말고"), "[② %s] 둘째 문단에 '피하지 말고'가 없다" % stem)
			_expect(errs, second.contains("다시"), "[② %s] 둘째 문단에 '다시'가 없다" % stem)
		# ④ 한마디 넷 · 옛 낱말
		for line in [c.success_line, c.fail_line, c.partial_line, c.decline_line]:
			_expect(errs, String(line).length() <= ClientLines.SETTLE_MAX, "[④ %s] 한마디 %d자 (상한 %d)" % [stem, String(line).length(), ClientLines.SETTLE_MAX])
		for word: String in STALE_WORDS.get(stem, []):
			for line in [c.success_line, c.partial_line, c.fail_line]:
				_expect(errs, not String(line).contains(word), "[④ %s] 옛 낱말 '%s'가 한마디에 남았다" % [stem, word])
		# ⑤ 카드 줄 수
		_expect(errs, SelectScript.condition_lines(c) <= SelectScript.COND_LINES, "[⑤ %s] 카드 조건 %d줄" % [stem, SelectScript.condition_lines(c)])
	# ③ 인용한 글
	for stem: String in PRESERVED.keys():
		if not by_name.has(stem):
			errs.append("[③ %s] 판이 없다" % stem)
			continue
		var c3: Commission = by_name[stem]
		for quote: String in PRESERVED[stem]:
			var found := c3.dialogue.contains(quote) or c3.success_line.contains(quote) or c3.partial_line.contains(quote)
			_expect(errs, found, "[③ %s] 인용한 글이 없다: %s" % [stem, quote])
	# ⑤ 두 트리에서 trigger_note가 찬 모든 끌어내기 판
	for tree_path: String in [COMMISSION_DIR, TRIAL_DIR]:
		for c5: Commission in CommissionLibrary.load_tree(tree_path):
			for cond in c5.conditions:
				if cond is ProvokeCondition and (cond as ProvokeCondition).trigger_note != "":
					var n := SelectScript.condition_lines(c5)
					_expect(errs, n <= SelectScript.COND_LINES, "[⑤ %s] 끌어내기 카드 조건 %d줄" % [c5.resource_path.get_file(), n])
	# ⑥ INFO
	var once := {}
	for id: String in ChainTests.ONE_OFFS.keys():
		once[id] = true
	for id: String in ChainTests.GATED_ONE_OFFS.keys():
		once[id] = true
	var plain := 0
	var boards := {}
	var plain_once: Array[String] = []
	var crowd := 0
	var provoke := 0
	for stem: String in by_name.keys():
		var c6: Commission = by_name[stem]
		if c6.conditions.size() == 1 and c6.conditions[0] is FlourishCondition:
			crowd += 1
		if c6.conditions.size() == 1 and c6.conditions[0] is ProvokeCondition and (c6.conditions[0] as ProvokeCondition).trigger_note != "":
			provoke += 1
		if not c6.modifiers.is_empty() or c6.conditions.size() != 1 or not (c6.conditions[0] is TargetPartCondition):
			continue
		if (c6.conditions[0] as TargetPartCondition).graze_penalty > 0:
			continue
		plain += 1
		var cut := stem.length()
		for marker in ["_s1_", "_pre_"]:
			var at := stem.find(marker)
			if at >= 0:
				cut = mini(cut, at)
		boards[stem.substr(0, cut)] = true
		if once.has(stem):
			plain_once.append(stem)
	plain_once.sort()
	print("INFO T548 ⑥ 덧조건 없는 부위 · 유효타만 파일 %d · 같은 판 %d · 한 번뿐인 판 %d(%s)" % [plain, boards.size(), plain_once.size(), ", ".join(plain_once)])
	print("INFO T548 ⑥ 관중 앞에서 %d · 끌어내기 %d(파일)" % [crowd, provoke])
	return _result(errs)


# ================================================================ T549

func t549_swap_screen() -> String:
	var errs: Array[String] = []
	var by_name := _by_stem(CommissionLibrary.load_tree(COMMISSION_DIR))
	for stem: String in R09G_FILES.keys():
		if not by_name.has(stem):
			errs.append("[%s] 판이 없다" % stem)
			continue
		var row: Dictionary = R09G_FILES[stem]
		var is_flourish := str(row["kind"]) == "flourish"
		var duel := _spawn((by_name[stem] as Commission).duplicate(true))
		duel.call("advance", 1.0 / 60.0)
		var core = duel.get("core")
		var klass_ok: bool = core != null and core.conditions.size() == 1 and (core.conditions[0] is FlourishCondition if is_flourish else core.conditions[0] is ProvokeCondition)
		_expect(errs, klass_ok, "[① %s] 코어의 조건이 표의 클래스 하나가 아니다" % stem)
		var hud := duel.get_node("HUD")
		var meter: Control = hud.get("_meter")
		_expect(errs, meter != null and meter.visible, "[② %s] 게이지가 보이지 않는다" % stem)
		if meter != null:
			var want := "박수 0/3" if is_flourish else "버릇 받아냄 0/%d" % int(row["count"])
			_expect(errs, str(meter.get("text")).contains(want), "[② %s] 게이지 글: %s (기대 %s)" % [stem, str(meter.get("text")), want])
		# ③ 조건 칸의 줄 수(헤드리스에서 줄 배치가 없으면 폭으로 잰다)
		var label: Label = hud.get("_condition_label")
		var lines := label.get_line_count()
		if lines > 0:
			_expect(errs, lines <= label.get_visible_line_count(), "[③ %s] 조건 칸 %d줄, 보이는 줄 %d" % [stem, lines, label.get_visible_line_count()])
		else:
			var lf: Font = label.get_theme_default_font()
			var fs := label.get_theme_font_size("font_size")
			var h := lf.get_multiline_string_size(label.text, HORIZONTAL_ALIGNMENT_LEFT, label.size.x, fs, -1, TextServer.BREAK_WORD_BOUND | TextServer.BREAK_MANDATORY).y
			_expect(errs, h <= label.size.y, "[③ %s] 조건 글 높이 %d, 칸 %d" % [stem, int(h), int(label.size.y)])
		cleanup_live()
	print("INFO T549 %d판" % R09G_FILES.size())
	return _result(errs)


func _spawn(commission: Commission) -> Node:
	var duel: Node = (load(DUEL_PATH) as PackedScene).instantiate()
	duel.set("commission", commission)
	duel.set("mouse_aim_enabled", false)
	duel.set("rng_seed", 1)
	_tree.root.add_child(duel)
	_live.append(duel)
	return duel
