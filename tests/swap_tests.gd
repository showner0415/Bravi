extends RefCounted
## T526: 갈음한 판의 데이터(계획 R08f, 결정 5061~5063 · 5065 · 5069 · 5070). R08F_SWAPPED는 C2 · C3가 채운다(C1은 빈 배열).
## T527: 갈음한 판의 결투 화면. 로드한 자원은 .duplicate(true) 사본으로만 쓴다.

const DT := preload("res://scripts/duel/duel_types.gd")
const ChainTests := preload("res://tests/chain_tests.gd")
const SwapMain := preload("res://tests/swap_main_tests.gd")
const PoolSwap := preload("res://tests/pool_mod_tests.gd")

const PART := DT.Part

const COMMISSION_DIR := "res://data/commissions"
const DUEL_PATH := "res://scenes/duel/duel.tscn"
const COND_TEXT_LIMIT := 74.0

## 줄기 이름 → 칸. 차례는 steps [[부위, need_hit]...], 끌어내기는 finish · count.
const PLANNED_SWAPS := {
	"draper_gown": {"kind": "seq", "steps": [[PART.SWORD_ARM, false], [PART.SWORD_HAND, true]]},
	"draper_gown_s1_paid": {"kind": "seq", "steps": [[PART.SWORD_ARM, false], [PART.SWORD_HAND, true]]},
	"dyers_2": {"kind": "seq", "steps": [[PART.SWORD_ARM, false], [PART.HEAD, true]]},
	"easter_feud": {"kind": "seq", "steps": [[PART.SWORD_ARM, false], [PART.HEAD, true]]},
	"hive_pipe": {"kind": "seq", "steps": [[PART.LEGS, false], [PART.SWORD_HAND, true]]},
	"dandy_refusal": {"kind": "seq", "steps": [[PART.SWORD_ARM, false], [PART.TORSO, true]]},
	"hatter_stairs": {"kind": "seq", "steps": [[PART.LEGS, false], [PART.SWORD_ARM, true]]},
	"leaflet_2": {"kind": "seq", "steps": [[PART.LEGS, false], [PART.TORSO, true]]},
	"rite_lamberto": {"kind": "seq", "steps": [[PART.LEGS, false], [PART.SWORD_ARM, true]]},
	"draft_nino": {"kind": "seq", "steps": [[PART.TORSO, false], [PART.LEGS, true]]},
	"posted_nino": {"kind": "provoke", "finish": -1, "count": 1},
	"adele_agostino_kept": {"kind": "seq", "steps": [[PART.SWORD_ARM, false], [PART.TORSO, true]]},
	"adele_agostino_failed": {"kind": "seq", "steps": [[PART.SWORD_ARM, false], [PART.TORSO, true]]},
	"adele_agostino_declined": {"kind": "seq", "steps": [[PART.SWORD_ARM, false], [PART.TORSO, true]]},
	"bet_head": {"kind": "provoke", "finish": PART.HEAD, "count": 2},
	"bet_head_pre_hand": {"kind": "provoke", "finish": PART.HEAD, "count": 2},
	"after_hatter": {"kind": "provoke", "finish": PART.SWORD_HAND, "count": 2},
	"dance_booth": {"kind": "provoke", "finish": PART.TORSO, "count": 2},
	"lucia_remeasure": {"kind": "seq", "steps": [[PART.SWORD_ARM, false], [PART.TORSO, true]]},
	"bruno_yard_kept": {"kind": "provoke", "finish": -1, "count": 2},
	"bruno_yard_failed": {"kind": "provoke", "finish": -1, "count": 2},
	"bruno_yard_declined": {"kind": "provoke", "finish": -1, "count": 2},
	"cartello_1": {"kind": "seq", "steps": [[PART.SWORD_HAND, false], [PART.TORSO, true]]},
	"silk_retest": {"kind": "provoke", "finish": -1, "count": 1},
	"whetstone_debt": {"kind": "seq", "steps": [[PART.LEGS, false], [PART.TORSO, true]]},
	"oil_awl": {"kind": "seq", "steps": [[PART.SWORD_HAND, false], [PART.LEGS, true]]},
	"primer_debt": {"kind": "provoke", "finish": -1, "count": 1},
	"cart_axle": {"kind": "seq", "steps": [[PART.LEGS, false], [PART.SWORD_ARM, true]]},
	"nella_share": {"kind": "seq", "steps": [[PART.LEGS, false], [PART.SWORD_ARM, true]]},
	"matteo_ribbon": {"kind": "seq", "steps": [[PART.LEGS, false], [PART.HAT, true]]},
	"matteo_ribbon_kept": {"kind": "seq", "steps": [[PART.LEGS, false], [PART.HAT, true]]},
	"water_path": {"kind": "seq", "steps": [[PART.TORSO, false], [PART.LEGS, true]]},
	"goat_rope": {"kind": "seq", "steps": [[PART.LEGS, false], [PART.SWORD_HAND, true]]},
	"cheese_gate": {"kind": "provoke", "finish": PART.LEGS, "count": 1},
	"egg_wash": {"kind": "provoke", "finish": PART.TORSO, "count": 1},
}
## R08f의 여덟에 106의 dandy_refusal(차례 칼 든 팔 → 몸통, 결정 2858)이 더해 아홉. 107의 hatter_stairs(2874)가 열. 111의 leaflet_2(2922)가 열하나. 115의 rite_lamberto(3013)가 열둘. 117의 lucia_remeasure · bruno_yard 셋(3063)이 열여섯. 118의 draft_nino(3068)가 열일곱. 120d2의 draper_gown_s1_paid(3158 — 같은 판 사본)가 열여덟. 130의 adele_agostino 셋(3179)이 스물하나. 203의 posted_nino(3254)가 스물둘. 208의 cartello_1(3309 — 차례 칼 든 손 → 몸통)이 스물셋. 208c의 silk_retest · whetstone_debt · oil_awl(3323)이 스물여섯. 209의 primer_debt · cart_axle · nella_share · matteo_ribbon 둘(3337)이 서른하나. 209c의 water_path · goat_rope · cheese_gate · egg_wash(3348)가 서른다섯.
const R08F_SWAPPED: Array[String] = ["lucia_remeasure", "bruno_yard_kept", "bruno_yard_failed", "bruno_yard_declined", "draper_gown", "dyers_2", "easter_feud", "hive_pipe", "dandy_refusal", "bet_head", "bet_head_pre_hand", "after_hatter", "dance_booth", "hatter_stairs", "leaflet_2", "rite_lamberto", "draft_nino", "draper_gown_s1_paid", "adele_agostino_kept", "adele_agostino_failed", "adele_agostino_declined", "posted_nino", "cartello_1", "silk_retest", "whetstone_debt", "oil_awl", "primer_debt", "cart_axle", "nella_share", "matteo_ribbon", "matteo_ribbon_kept", "water_path", "goat_rope", "cheese_gate", "egg_wash"]
## 줄기 이름 → 노트가 인용하는 글 목록(dialogue 또는 success_line에 그대로 든다)
const PRESERVED := {
	"after_hatter": ["값은 제가 치릅죠, 이웃이니까"],
	"dyers_2": ["한철은 거울 앞에서 나오지 않으실 겁니다"],
	"draper_gown": ["교본 첫 장", "얼굴은 두시오", "나머지는 학위 날이라나"],
	"draper_gown_s1_paid": ["교본 첫 장", "얼굴은 두시오", "제 발로 치르고 갔소"],
	"hive_pipe": ["벌보다 제가 먼저 욕을 먹습니다"],
	"bet_head": ["머리에 먼저 줄이 서느냐", "크게 흔들린 뒤에야 머리가 열리니"],
	"bet_head_pre_hand": ["머리에 먼저 줄이 서느냐", "크게 흔들린 뒤에야 머리가 열리니"],
	"easter_feud": ["단단히 흔들어 놓은 뒤에야 머리에 닿는답니다"],
	"dance_booth": ["관리 팔다리를 베면 천막이 하나 더 늘 거예요"],
}

var _tree: SceneTree
var _live: Array[Node] = []


func list(tree: SceneTree) -> Array:
	_tree = tree
	return [
		{"id": "T526", "name": "갈음한 판의 데이터: 파일 집합 · 본 조건 · 사연의 말 · 인용한 글 · 조건 글 높이 · 묶음 판 그대로", "fn": t526_swap_data},
		{"id": "T527", "name": "결투 화면의 갈음한 판: 조건 하나 · 게이지 첫 글 · 조건 칸의 줄 수", "fn": t527_swap_screen},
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


func _is_swap_cond(c: CommissionCondition) -> bool:
	return c is SequenceCondition or c is ProvokeCondition


func _memory_condition(row: Dictionary) -> CommissionCondition:
	if str(row["kind"]) == "seq":
		var seq := SequenceCondition.new()
		for pair: Array in row["steps"]:
			var step := SequenceStep.new()
			step.part = int(pair[0]) as DT.Part
			step.need_hit = bool(pair[1])
			seq.steps.append(step)
		return seq
	var pro := ProvokeCondition.new()
	pro.count = int(row["count"])
	pro.finish_part = int(row["finish"])
	return pro


func t526_swap_data() -> String:
	var errs: Array[String] = []
	var all: Array[Commission] = CommissionLibrary.load_tree(COMMISSION_DIR)
	var by_name := _by_stem(all)
	# ① 차례 · 끌어내기 본 조건이 든 판의 줄기 집합 == R08F_SWAPPED
	var with_swap := {}
	for stem: String in by_name.keys():
		for cond in (by_name[stem] as Commission).conditions:
			if _is_swap_cond(cond):
				with_swap[stem] = true
	for stem: String in with_swap.keys():
		_expect(errs, R08F_SWAPPED.has(stem) or SwapMain.R09G_FILES.has(stem) or PoolSwap.R11B_FILES.has(stem), "[① %s] 표에 없는데 차례 · 끌어내기 조건이 있다" % stem)
	for stem in R08F_SWAPPED:
		_expect(errs, with_swap.has(stem), "[① %s] 표에 있는데 차례 · 끌어내기 조건이 없다" % stem)
	for stem in R08F_SWAPPED:
		if not by_name.has(stem) or not PLANNED_SWAPS.has(stem):
			errs.append("[② %s] 판이나 계획 칸이 없다" % stem)
			continue
		var c: Commission = by_name[stem]
		var row: Dictionary = PLANNED_SWAPS[stem]
		# ② 본 조건
		_expect(errs, c.conditions.size() == 1, "[② %s] 본 조건 수 %d (기대 1)" % [stem, c.conditions.size()])
		_expect(errs, c.modifiers.is_empty(), "[② %s] 덧조건이 있다(5070)" % stem)
		if c.conditions.size() == 1:
			var cond: CommissionCondition = c.conditions[0]
			if str(row["kind"]) == "seq":
				_expect(errs, cond is SequenceCondition, "[② %s] SequenceCondition이 아니다" % stem)
				if cond is SequenceCondition:
					var sc := cond as SequenceCondition
					var want: Array = row["steps"]
					_expect(errs, sc.steps.size() == want.size(), "[② %s] 단계 수 %d (기대 %d)" % [stem, sc.steps.size(), want.size()])
					for i in mini(sc.steps.size(), want.size()):
						var pair: Array = want[i]
						_expect(errs, int(sc.steps[i].part) == int(pair[0]), "[② %s] 단계 %d 부위 %d (기대 %d)" % [stem, i, int(sc.steps[i].part), int(pair[0])])
						_expect(errs, sc.steps[i].need_hit == bool(pair[1]), "[② %s] 단계 %d need_hit" % [stem, i])
					_expect(errs, sc.order_penalty == 25 and sc.skip_penalty == 50 and sc.hit_penalty == 30, "[② %s] 감점 %d · %d · %d (기대 25 · 50 · 30)" % [stem, sc.order_penalty, sc.skip_penalty, sc.hit_penalty])
			else:
				_expect(errs, cond is ProvokeCondition, "[② %s] ProvokeCondition이 아니다" % stem)
				if cond is ProvokeCondition:
					var pc := cond as ProvokeCondition
					_expect(errs, pc.count == int(row["count"]), "[② %s] count %d (기대 %d)" % [stem, pc.count, int(row["count"])])
					_expect(errs, pc.finish_part == int(row["finish"]), "[② %s] finish_part %d (기대 %d)" % [stem, pc.finish_part, int(row["finish"])])
					_expect(errs, pc.short_penalty == 25 and pc.hit_penalty == 30, "[② %s] 감점 %d · %d (기대 25 · 30)" % [stem, pc.short_penalty, pc.hit_penalty])
		# ③ 글
		for i in c.dialogue.length():
			var code := c.dialogue.unicode_at(i)
			_expect(errs, code < 48 or code > 57, "[③ %s] 사연에 숫자가 있다" % stem)
		if str(row["kind"]) == "provoke":
			var paragraphs := c.dialogue.split("\n")
			# 갈래 있는 장 열쇠는 사연이 한 문단이다(story_text.gd 360행 · 계획 203 결정 3254 — 3076의 꼴)
			var second: String = paragraphs[1] if paragraphs.size() >= 2 else (paragraphs[0] if stem == "posted_nino" else "")
			# 밀치기는 한 칸 빠져서 막는 것이 정답 손이라 "피하지 말고"를 쓰지 않는다(5065) · 209c `egg_wash`(5065)
			if stem == "bet_head" or stem == "bet_head_pre_hand" or stem == "egg_wash":
				_expect(errs, second.contains("한 칸만 빠져서"), "[③ %s] 둘째 문단에 '한 칸만 빠져서'가 없다(5065)" % stem)
			else:
				_expect(errs, second.contains("피하지 말고"), "[③ %s] 둘째 문단에 '피하지 말고'가 없다" % stem)
		if PRESERVED.has(stem):
			for quote: String in PRESERVED[stem]:
				_expect(errs, c.dialogue.contains(quote) or c.success_line.contains(quote), "[③ %s] 인용한 글이 없다: %s" % [stem, quote])
	# ④ 글 높이: 데이터를 읽지 않고 메모리 조건으로 잰다(5069 · 5070)
	var body: Font = ThemeDB.get_project_theme().default_font
	for stem: String in PLANNED_SWAPS.keys():
		var mem := _memory_condition(PLANNED_SWAPS[stem])
		var height := body.get_multiline_string_size(mem.describe(), HORIZONTAL_ALIGNMENT_LEFT, 310, 16).y
		print("INFO T526 ④ %s 조건 글 높이 %.0f" % [stem, height])
		_expect(errs, height <= COND_TEXT_LIMIT, "[④ %s] 조건 글 높이 %.0f (%.0f 안이어야 함)" % [stem, height, COND_TEXT_LIMIT])
	# ⑤ 묶음 판은 S0 · S1의 조건이 같아야 해 그대로
	for stem: String in ["dance_shove", "dance_shove_s1_done"]:
		if not by_name.has(stem):
			errs.append("[⑤ %s] 판이 없다" % stem)
			continue
		var cs: Array = (by_name[stem] as Commission).conditions
		var ok := cs.size() == 1 and cs[0] is TargetPartCondition and int((cs[0] as TargetPartCondition).target_part) == int(PART.SWORD_ARM)
		_expect(errs, ok, "[⑤ %s] foe 묶음은 S0 · S1의 조건이 같아야 해 바꾸지 않았다(R08f 5061)" % stem)
	# ⑥ INFO 덧조건 없는 부위 · 유효타만 판의 수(보고서 셈의 바탕, 단언 없음)
	var files := 0
	var once := []
	for stem: String in by_name.keys():
		var c6: Commission = by_name[stem]
		if not c6.modifiers.is_empty() or c6.conditions.size() != 1 or not (c6.conditions[0] is TargetPartCondition):
			continue
		if (c6.conditions[0] as TargetPartCondition).graze_penalty > 0:
			continue
		files += 1
		if ChainTests.ONE_OFFS.has(stem):
			once.append(stem)
	once.sort()
	print("INFO T526 ⑥ 부위 · 유효타만 파일 %d · 한 번뿐인 판 %d (%s)" % [files, once.size(), ", ".join(once)])
	return "OK" if errs.is_empty() else " / ".join(errs)


func t527_swap_screen() -> String:
	var errs: Array[String] = []
	var by_name := _by_stem(CommissionLibrary.load_tree(COMMISSION_DIR))
	for stem in R08F_SWAPPED:
		if not by_name.has(stem) or not PLANNED_SWAPS.has(stem):
			errs.append("[%s] 판이나 계획 칸이 없다" % stem)
			continue
		var row: Dictionary = PLANNED_SWAPS[stem]
		var duel := _spawn((by_name[stem] as Commission).duplicate(true))
		duel.call("advance", 1.0 / 60.0)
		var core = duel.get("core")
		var is_seq := str(row["kind"]) == "seq"
		var klass_ok: bool = core != null and core.conditions.size() == 1 and (core.conditions[0] is SequenceCondition if is_seq else core.conditions[0] is ProvokeCondition)
		_expect(errs, klass_ok, "[① %s] 코어의 조건이 표의 클래스 하나가 아니다" % stem)
		var hud := duel.get_node("HUD")
		var meter: Control = hud.get("_meter")
		_expect(errs, meter != null and meter.visible, "[② %s] 게이지가 보이지 않는다" % stem)
		if meter != null:
			if is_seq:
				var first: int = int((row["steps"] as Array)[0][0])
				var want := "0/2 다음 %s 스침" % DT.PART_NAMES[first]
				_expect(errs, meter.call("shown_text") == want, "[② %s] 게이지 글: %s (기대 %s)" % [stem, str(meter.call("shown_text")), want])
			else:
				var want_p := "버릇 받아냄 0/%d" % int(row["count"])
				_expect(errs, str(meter.get("text")).contains(want_p), "[② %s] 게이지 글: %s (기대 %s)" % [stem, str(meter.get("text")), want_p])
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
	print("INFO T527 %d판" % R08F_SWAPPED.size())
	return "OK" if errs.is_empty() else " / ".join(errs)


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
