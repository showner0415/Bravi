extends RefCounted
## T523: 진짜 판의 덧조건 데이터(계획 R08e, 결정 5054 · 5056~5058). R08E_FILES는 C2 · C3가 채운다(C1은 빈 표).
## 106이 첫 피 · 스침도 본 조건의 줄 넷을 더함(2867 — 갈래 칸 main · graze). 107이 세 줄(2877).
## T525: 걷기의 가짜 기록과 덧조건(결정 5053). 메모리 객체만 쓰고 로드한 자원은 읽기만 한다 — install_hand는 부르지 않는다.

const DT := preload("res://scripts/duel/duel_types.gd")
const SelectScript := preload("res://scripts/commission/commission_select.gd")
const StoryWalk := preload("res://tests/story_walk.gd")
const SwapMods := preload("res://tests/swap_mod_tests.gd")
const PoolSwap := preload("res://tests/pool_mod_tests.gd")
const DifficultyPath := preload("res://tests/difficulty_path_tests.gd")

const COMMISSION_DIR := "res://data/commissions"
const PART := DT.Part

## 파일 이름 → {"part": 본 조건 부위, "mod": "forbid" | "timed", "kind": 덧조건 kind} + 106의 갈래 칸 "main"(기본 "part" · "first_blood"는 부위 · 감점 칸을 건너뜀) · "graze"(기본 0)
const R08E_FILES := {
	"letter_1": {"main": "first_blood", "mod": "forbid", "kind": 0},
	"inn_2": {"main": "first_blood", "mod": "timed", "kind": 0},
	"letter_2": {"main": "first_blood", "mod": "timed", "kind": 0},
	"marketday_4": {"main": "first_blood", "mod": "timed", "kind": 0},
	"letter_4": {"part": PART.LEGS, "graze": 10, "mod": "forbid", "kind": 1},
	"boar_drive": {"part": PART.HAT, "mod": "forbid", "kind": 1},
	"hive_hireling": {"part": PART.LEGS, "mod": "forbid", "kind": 1},
	"draper_silk": {"part": PART.TORSO, "mod": "forbid", "kind": 0},
	"saffron_hand": {"part": PART.SWORD_HAND, "mod": "forbid", "kind": 0},
	"guild_hat": {"part": PART.HAT, "mod": "timed", "kind": 0},
	"carnival_2": {"part": PART.SWORD_ARM, "mod": "timed", "kind": 0},
	"dojo_3": {"part": PART.TORSO, "mod": "timed", "kind": 1},
	"veteran_2": {"part": PART.LEGS, "mod": "timed", "kind": 0},
	"boar_ribbon": {"part": PART.HAT, "graze": 10, "mod": "forbid", "kind": 0},
	"hive_verdict": {"part": PART.TORSO, "mod": "timed", "kind": 1},
	"watch_ring": {"main": "first_blood", "mod": "forbid", "kind": 1},
	"drum_square": {"main": "first_blood", "mod": "forbid", "kind": 1},  # 208c(3323)
	"giovanna_chest": {"part": PART.SWORD_ARM, "mod": "forbid", "kind": 1},  # 113c가 한 줄(2983)
	"leandro_tally": {"part": PART.TORSO, "mod": "forbid", "kind": 1},  # 116c(3052)
	"vineyard_3": {"main": "first_blood", "mod": "timed", "kind": 1},  # 116(3041)
	"ferry_4": {"part": PART.TORSO, "graze": 10, "mod": "timed", "kind": 0},  # 116(3041)
	"raffaele_sluice": {"part": PART.SWORD_HAND, "graze": 10, "mod": "forbid", "kind": 0},  # 117(3063)
	"widow_4": {"main": "first_blood", "mod": "forbid", "kind": 1},  # 119(3082)
	"ottavia_seal": {"main": "first_blood", "mod": "forbid", "kind": 0},  # 119c(3099)
	"nella_dyke": {"main": "first_blood", "mod": "forbid", "kind": 0},  # 130(3184)
	"signs_vincenza": {"main": "first_blood", "mod": "forbid", "kind": 1},  # 207(3301)
	"cartello_3": {"main": "first_blood", "mod": "forbid", "kind": 2},  # 208(3318)
	"deposito_2": {"part": PART.TORSO, "graze": 10, "mod": "forbid", "kind": 1},  # 208(3309)
	"cecilia_steps": {"part": PART.SWORD_ARM, "graze": 10, "mod": "forbid", "kind": 1},  # 209(3337)
	"taddeo_troupe": {"main": "first_blood", "mod": "forbid", "kind": 0},  # 209(3337)
	"boot_shine": {"part": PART.LEGS, "graze": 10, "mod": "forbid", "kind": 1},
	"rope_ground": {"main": "first_blood", "mod": "forbid", "kind": 0},
	"glass_cup": {"part": PART.SWORD_HAND, "mod": "forbid", "kind": 2},  # 209c(3349 · 3354 — 유효타만으로)
}
## 파일 이름 → 노트가 인용하는 글 목록(dialogue 또는 success_line에 그대로 든다)
const PRESERVED := {
	"boar_drive": ["비키지 말고 가슴께를 먼저 찌르면 멈춰 선다더군요", "돼지는 멀쩡하고요"],
	"hive_hireling": ["벌치기가 이 동네에 남으려면 이웃과 등지면 안 됩니다"],
	"saffron_hand": ["반죽할 손이니 깊게는 마십시오"],
	"veteran_2": ["칼집에 손이 가면 시험은 끝이에요"],
	"guild_hat": ["아저씨가 주워 들고 자리에 앉았어요"],
	"carnival_2": ["십 년을 내 뒷방에서"],
}

var _tree: SceneTree


func list(tree: SceneTree) -> Array:
	_tree = tree
	return [
		{"id": "T523", "name": "진짜 판의 덧조건 데이터: 파일 집합 · 본 조건 · 덧조건 값 · 사연의 말 · 조건 줄 수 · 인용한 글", "fn": t523_overlay_data},
		{"id": "T525", "name": "걷기의 가짜 기록: 덧조건 아홉이 모두 감점 0", "fn": t525_walk_records},
	]


func cleanup() -> void:
	_tree = null


func _expect(errs: Array[String], cond: bool, msg: String) -> void:
	if not cond:
		errs.append(msg)


func t523_overlay_data() -> String:
	var errs: Array[String] = []
	var all: Array[Commission] = CommissionLibrary.load_tree(COMMISSION_DIR)
	var by_name := {}
	var with_mods := {}
	for c in all:
		var stem := c.resource_path.get_file().get_basename()
		by_name[stem] = c
		if not c.modifiers.is_empty():
			with_mods[stem] = true
	# ① 덧조건이 있는 판의 파일 집합 == 표의 열쇠 집합
	for stem: String in with_mods.keys():
		_expect(errs, R08E_FILES.has(stem) or SwapMods.R09F_FILES.has(stem) or PoolSwap.R10C_FILES.has(stem) or PoolSwap.R10C2_FILES.has(stem) or PoolSwap.R11B_FILES.has(stem) or DifficultyPath.R11R3_FILES.has(stem), "[① %s] 표에 없는데 덧조건이 있다" % stem)
	for stem: String in R08E_FILES.keys():
		_expect(errs, with_mods.has(stem), "[① %s] 표에 있는데 덧조건이 없다" % stem)
	for stem: String in R08E_FILES.keys():
		if not by_name.has(stem):
			continue
		var c: Commission = by_name[stem]
		var row: Dictionary = R08E_FILES[stem]
		# ② 본 조건 · 덧조건
		var first_main := str(row.get("main", "part")) == "first_blood"
		if first_main:
			_expect(errs, c.conditions.size() == 1 and c.conditions[0] is FirstBloodCondition, "[② %s] 본 조건이 첫 피 하나가 아니다" % stem)
		else:
			_expect(errs, c.conditions.size() == 1 and c.conditions[0] is TargetPartCondition, "[② %s] 본 조건이 부위 하나가 아니다" % stem)
		if not first_main and c.conditions.size() == 1 and c.conditions[0] is TargetPartCondition:
			var tp := c.conditions[0] as TargetPartCondition
			_expect(errs, tp.graze_penalty == int(row.get("graze", 0)), "[② %s] graze_penalty %d (기대 %d)" % [stem, tp.graze_penalty, int(row.get("graze", 0))])
			_expect(errs, tp.hit_penalty == 30, "[② %s] hit_penalty %d (기대 30)" % [stem, tp.hit_penalty])
			_expect(errs, int(tp.target_part) == int(row["part"]), "[② %s] target_part %d (기대 %d)" % [stem, int(tp.target_part), int(row["part"])])
		_expect(errs, c.modifiers.size() == 1, "[② %s] 덧조건 수 %d (기대 1)" % [stem, c.modifiers.size()])
		if c.modifiers.size() == 1:
			var mod: CommissionCondition = c.modifiers[0]
			if str(row["mod"]) == "forbid":
				_expect(errs, mod is ForbidCondition, "[② %s] 덧조건이 ForbidCondition이 아니다" % stem)
				if mod is ForbidCondition:
					var fc := mod as ForbidCondition
					_expect(errs, int(fc.kind) == int(row["kind"]), "[② %s] 금지 kind %d (기대 %d)" % [stem, int(fc.kind), int(row["kind"])])
					_expect(errs, fc.penalty_per == 25, "[② %s] penalty_per %d (기대 25)" % [stem, fc.penalty_per])
			else:
				_expect(errs, mod is TimedCondition, "[② %s] 덧조건이 TimedCondition이 아니다" % stem)
				if mod is TimedCondition:
					var tc := mod as TimedCondition
					_expect(errs, int(tc.kind) == int(row["kind"]), "[② %s] 시간 창 kind %d (기대 %d)" % [stem, int(tc.kind), int(row["kind"])])
					var want := 30 if tc.kind == TimedCondition.Kind.BEFORE else 50
					_expect(errs, tc.miss_penalty == want, "[② %s] miss_penalty %d (기대 %d)" % [stem, tc.miss_penalty, want])
					_expect(errs, tc.bell_sec >= 30 and tc.bell_sec <= 120, "[② %s] bell_sec %d (30~120 밖)" % [stem, tc.bell_sec])
			# ③ 금지 판의 둘째 문단
			if mod is ForbidCondition:
				var paragraphs := c.dialogue.split("\n")
				var second: String = paragraphs[1] if paragraphs.size() >= 2 else ""
				var word := "찌르" if int(row["kind"]) == int(ForbidCondition.Kind.THRUST) else ("맞지" if int(row["kind"]) == int(ForbidCondition.Kind.TOUCHED) else "물러서")
				_expect(errs, second.contains(word), "[③ %s] 둘째 문단에 '%s'가 없다" % [stem, word])
		for i in c.dialogue.length():
			var code := c.dialogue.unicode_at(i)
			_expect(errs, code < 48 or code > 57, "[③ %s] 사연에 숫자가 있다" % stem)
		# ④ 연습 카드의 조건 줄 수
		_expect(errs, SelectScript.condition_lines(c) <= SelectScript.COND_LINES, "[④ %s] 조건 글 %d줄 (한도 %d)" % [stem, SelectScript.condition_lines(c), SelectScript.COND_LINES])
		# ⑤ INFO 결투 화면 조건 글의 줄 수(310px · 16pt)
		print("INFO T523 ⑤ %s 결투 조건 글 %d줄" % [stem, SelectScript.text_lines("\n".join(c.describe()), 16, 310.0)])
		# ⑦ INFO 사연 줄 수
		print("INFO T523 ⑦ %s 사연 %d줄" % [stem, SelectScript.story_lines(c)])
	# ⑥ 인용한 글
	for stem: String in PRESERVED.keys():
		if not by_name.has(stem):
			errs.append("[⑥ %s] 판이 없다" % stem)
			continue
		var c2: Commission = by_name[stem]
		for quote: String in PRESERVED[stem]:
			_expect(errs, c2.dialogue.contains(quote) or c2.success_line.contains(quote), "[⑥ %s] 인용한 글이 없다: %s" % [stem, quote])
	# ⑦ select-story(ui_shots.gd _select_story)와 같은 규칙으로 고른 판
	var longest := 0
	for i in all.size():
		if SelectScript.story_lines(all[i]) > SelectScript.story_lines(all[longest]):
			longest = i
	if not all.is_empty():
		print("INFO T523 ⑦ select-story 고른 판 %s %d줄" % [all[longest].resource_path.get_file().get_basename(), SelectScript.story_lines(all[longest])])
	return "OK" if errs.is_empty() else ", ".join(errs)


func t525_walk_records() -> String:
	var errs: Array[String] = []
	var records: Array[DuelRecord] = []
	for reason in [DT.EndReason.TIME_UP, DT.EndReason.PLAYER_DEFEATED]:
		for hit in [true, false]:
			records.append(StoryWalk._record(reason, hit))
	var mods: Array[CommissionCondition] = []
	for kind in [ForbidCondition.Kind.THRUST, ForbidCondition.Kind.RETREAT, ForbidCondition.Kind.TOUCHED, ForbidCondition.Kind.HABIT]:
		var forbid := ForbidCondition.new()
		forbid.kind = kind
		forbid.penalty_per = 25
		mods.append(forbid)
	for kind in [TimedCondition.Kind.BEFORE, TimedCondition.Kind.AFTER]:
		for bell in [30, 120]:
			var timed := TimedCondition.new()
			timed.kind = kind
			timed.bell_sec = bell
			mods.append(timed)
	mods.append(CloseFinishCondition.new())
	_expect(errs, mods.size() == 9, "덧조건 수 %d (기대 9)" % mods.size())
	for mod in mods:
		for i in records.size():
			var p: int = mod.penalty(records[i])
			_expect(errs, p == 0, "[기록 %d] %s 감점 %d (기대 0)" % [i, mod.get_class(), p])
	return "OK" if errs.is_empty() else ", ".join(errs)
