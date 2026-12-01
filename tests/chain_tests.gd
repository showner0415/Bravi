extends RefCounted
## T400~: 연계 이야기의 엔진(계획 075 결정 2031~2035). 매듭의 셈 · 장의 문(매듭 · 늦어도) · 카드의 글과 DayState 경로.
## 장 · 이야기 · 의뢰는 코드로 짓고 불러온 자원은 고치지 않는다.

const Fixture := preload("res://tests/story_fixture.gd")
const Line := preload("res://scripts/story/story_line.gd")
const Text := preload("res://scripts/story/story_text.gd")
const Session := preload("res://scripts/game_session.gd")
const Old14 := preload("res://tests/old14.gd")
const Tables := preload("res://tests/story_tables.gd")
const COMMISSION_DIR := "res://data/commissions"

## story_tests의 문턱 표와 같은 값(서로 읽지 않는다).
const THRESHOLDS := {
	"ch1": {"min_reputation": 24, "min_done": 3, "min_day": 5, "gap_days": 0},
	"ch2": {"min_reputation": 26, "min_done": 5, "min_day": 9, "gap_days": 2},
	"ch3": {"min_reputation": 28, "min_done": 5, "min_day": 6, "gap_days": 2},
	"ch4": {"min_reputation": 30, "min_done": 5, "min_day": 13, "gap_days": 2},
	"ch5": {"min_reputation": 32, "min_done": 6, "min_day": 13, "gap_days": 2},
}

var _tree: SceneTree
var _base_schedule: DaySchedule


func list(tree: SceneTree) -> Array:
	_tree = tree
	return [
		{"id": "T400", "name": "매듭의 셈: knot. 표시 · 판의 닫힘 · 마감 뒤 끝 표시 없음 · 사본의 같은 끝 표시 · 연계 밖은 세지 않음 · 받은 flags 그대로", "fn": t400_knotted},
		{"id": "T401", "name": "문: M = 0이면 같은 답 · min_knots · requires_knots · 늦어도의 날 · gap_days · 열린 장 · open_via · 갈래 · progress의 칸", "fn": t401_gates},
		{"id": "T402", "name": "카드의 매듭 글 · M = 0이면 지금 글 · DayState 폐점이 일정의 tales를 넘긴다", "fn": t402_card_and_day},
		{"id": "T403", "name": "연계 · 문 칸의 데이터 규칙: chain 글 · 판마다 끝 표시 하나 · 연계마다 knot. 판 · 장의 requires_knots · latest_day", "fn": t403_chain_data},
		{"id": "T404", "name": "조합 둘까지: 한 열쇠에 단위 둘 · 둘이면 짝 표에 있다 · 같은 연계의 단위는 열쇠가 다르다", "fn": t404_combos},
	]


func cleanup() -> void:
	_tree = null
	_base_schedule = null


func _expect(errs: Array[String], cond: bool, msg: String) -> void:
	if not cond:
		errs.append(msg)


func _flags(items: Variant) -> PackedStringArray:
	return PackedStringArray(items)


## 연계 판 하나. sets는 의뢰의 sets_flags(끝 표시).
func _tale(id: String, chain: String, until_day := 0, sets: Array = []) -> TaleData:
	var commission := Commission.new()
	commission.client_name = "손님 " + id
	commission.sets_flags = PackedStringArray(sets)
	var tale := TaleData.new()
	tale.id = StringName(id)
	tale.commission = commission
	tale.from_day = 1
	tale.until_day = until_day
	tale.chain = StringName(chain)
	return tale


func _chapter(id: String) -> StoryChapter:
	var chapter := StoryChapter.new()
	chapter.id = StringName(id)
	chapter.title = "시험 " + id
	chapter.key_tale = StringName("key_" + id)
	return chapter


func _chain_tales(ids: Array) -> Array[TaleData]:
	var out: Array[TaleData] = []
	for id in ids:
		out.append(_tale("t_" + String(id), String(id)))
	return out


func _typed(ids: Array) -> Array[StringName]:
	var out: Array[StringName] = []
	for id in ids:
		out.append(StringName(id))
	return out


# ================================================================ T400

func t400_knotted() -> String:
	var errs: Array[String] = []
	var a1 := _tale("a1", "a", 10, ["chain.a.1"])
	var a2 := _tale("a2", "a")
	var b1 := _tale("b1", "b")
	var b2 := _tale("b2", "b")
	var loose := _tale("loose", "")
	var tales: Array[TaleData] = [a1, a2, b1, b2, loose]

	# ① knot.a만
	_expect(errs, Line.knotted(_flags(["knot.a"]), tales, 1) == PackedStringArray(["a"]), "[①] knot.a만 있으면 [a]")
	_expect(errs, Line.knotted(_flags([]), tales, 1).is_empty(), "[①] 표시가 없으면 빔")
	# ② 판 하나가 닫힘
	_expect(errs, Line.knotted(_flags(["tale_closed.b2"]), tales, 1) == PackedStringArray(["b"]), "[②] b의 판 하나가 닫히면 b")
	# ③ 마감 날의 폐점에 끝 표시가 없으면 든다
	_expect(errs, Line.knots(_flags([]), tales, 9) == 0, "[③] 9일 폐점은 0")
	_expect(errs, Line.knotted(_flags([]), tales, 10) == PackedStringArray(["a"]), "[③] 10일 폐점에 끝 표시가 없으면 a")
	_expect(errs, Line.knots(_flags(["chain.a.1"]), tales, 10) == 0, "[③] 끝 표시가 있으면 0")
	_expect(errs, Line.knots(_flags([]), tales, 11) == 1, "[③] 마감이 지난 뒤에도 든다")
	# 끝 표시가 없는 의뢰(sets_flags가 빔)는 마감 뒤 끝난 것으로 읽지 않는다
	var no_mark := _tale("nm", "n", 5)
	_expect(errs, Line.knots(_flags([]), [no_mark], 5) == 1, "[③] sets_flags가 빈 판은 마감 뒤 든다")
	# 짝의 sets_flags도 끝 표시다
	var with_partner := _tale("wp", "w", 5, ["chain.w.1"])
	var partner := Commission.new()
	partner.sets_flags = PackedStringArray(["chain.w.2"])
	with_partner.commission.partner = partner
	_expect(errs, Line.knots(_flags(["chain.w.1"]), [with_partner], 5) == 1, "[③] 의뢰의 표시만 있으면 짝의 표시가 모자라 든다")
	_expect(errs, Line.knots(_flags(["chain.w.1", "chain.w.2"]), [with_partner], 5) == 0, "[③] 의뢰와 짝의 표시가 다 있으면 0")
	# ④ 결과로 가른 사본 둘이 같은 끝 표시를 남긴다
	var twin_a := _tale("twin_a", "t", 10, ["chain.t.1"])
	var twin_b := _tale("twin_b", "t", 10, ["chain.t.1"])
	var twins: Array[TaleData] = [twin_a, twin_b]
	_expect(errs, Line.knots(_flags(["chain.t.1"]), twins, 10) == 0, "[④] 한쪽 사본의 판이어도 같은 끝 표시면 했다")
	_expect(errs, Line.knots(_flags([]), twins, 10) == 1, "[④] 끝 표시가 없으면 사본이 둘이어도 하나로 센다")
	# ⑤ chain이 빈 이야기 · tales에 없는 연계의 knot.x
	_expect(errs, Line.knots(_flags(["knot.x", "tale_closed.loose"]), tales, 1) == 0, "[⑤] 연계 밖의 표시는 세지 않는다")
	_expect(errs, Line.knots(_flags(["knot.a"]), [], 1) == 0, "[⑤] tales가 비면 0")
	# ⑥ 받은 flags 그대로 · knots == knotted().size() · 정렬
	var given := _flags(["knot.b", "knot.a", "tale_closed.b1"])
	var before := given.duplicate()
	var got := Line.knotted(given, tales, 20)
	_expect(errs, given == before, "[⑥] 받은 flags를 고치지 않는다")
	_expect(errs, got == PackedStringArray(["a", "b"]), "[⑥] 정렬된 [a, b] (%s)" % str(got))
	_expect(errs, Line.knots(given, tales, 20) == got.size(), "[⑥] knots == knotted().size()")
	return "OK" if errs.is_empty() else " / ".join(errs)


# ================================================================ T401

func t401_gates() -> String:
	var errs: Array[String] = []
	var tales := _chain_tales(["a", "b", "c"])

	# ① M = 0이면 tales가 있어도 없어도 같은 답(장 다섯)
	var chs := Fixture.chapters(THRESHOLDS)
	var scenarios: Array = [
		[Line.with_tally(_flags([]), 3), 5, 24],
		[Line.with_tally(_flags([]), 3), 5, 10],
		[Line.with_tally(_flags(["knot.a", "knot.b"]), 3), 4, 24],
		[Line.with_tally(_flags([Line.done_flag("ch1", 6, "kept", 3)]), 9), 12, 30],
		[Line.with_tally(_flags([Line.done_flag("ch1", 6, "kept", 3), Line.open_flag("ch2", 9, "base")]), 9), 12, 30],
	]
	for i in scenarios.size():
		var row: Array = scenarios[i]
		var f: PackedStringArray = row[0]
		var d: int = row[1]
		var r: int = row[2]
		_expect(errs, Line.on_close(f, chs, d, r) == Line.on_close(f, chs, d, r, tales), "[①] %d번 on_close가 다르다" % (i + 1))
		_expect(errs, str(Line.progress(f, chs, d, r)) == str(Line.progress(f, chs, d, r, tales)), "[①] %d번 progress가 다르다" % (i + 1))
	var prog0 := Line.progress(Line.with_tally(_flags([]), 3), chs, 5, 24, tales)
	_expect(errs, int(prog0["knots_need"]) == 0 and int(prog0["knots"]) == 0 and int(prog0["latest_need"]) == 0, "[①] M = 0 · 늦어도 없음의 칸 %s" % str(prog0))

	# ② min_knots 2 · R 없음
	var one := [_chapter("ch1")]
	one[0].min_knots = 2
	_expect(errs, Line.on_close(_flags(["knot.a"]), one, 7, 0, tales) == _flags(["knot.a"]), "[②] k 1은 닫힘")
	var opened2 := Line.on_close(_flags(["knot.a", "knot.c"]), one, 7, 0, tales)
	_expect(errs, opened2.has("story.open.ch1.8.base"), "[②] k 2는 열림 %s" % str(opened2))
	_expect(errs, Line.on_close(_flags(["knot.a", "knot.c"]), one, 7, 0) == _flags(["knot.a", "knot.c"]), "[②] tales를 안 넘기면 매듭 0이라 닫힘")

	# ③ min_knots 2 · R [b]
	var req := [_chapter("ch1")]
	req[0].min_knots = 2
	req[0].requires_knots = _typed(["b"])
	_expect(errs, Line.on_close(_flags(["knot.a", "knot.c"]), req, 7, 0, tales).size() == 2, "[③] a · c만 맺으면(k 1) 닫힘")
	_expect(errs, Line.on_close(_flags(["knot.a", "knot.b"]), req, 7, 0, tales).has("story.open.ch1.8.base"), "[③] a · b면 열림")
	var toward := Line.progress(_flags(["knot.a", "knot.c"]), req, 7, 0, tales)
	_expect(errs, int(toward["knots"]) == 1 and int(toward["knots_need"]) == 2, "[③] 카드 값 1/2 %s" % str(toward))

	# ④ latest_day 16: 모자라도 열림
	var late := [_chapter("ch1")]
	late[0].min_reputation = 99
	late[0].min_done = 9
	late[0].min_knots = 3
	late[0].requires_flags = _flags(["never"])
	late[0].latest_day = 16
	_expect(errs, Line.on_close(_flags([]), late, 15, 0, tales).has("story.open.ch1.16.base"), "[④] 15일 폐점에 늦어도로 열림")
	_expect(errs, Line.on_close(_flags([]), late, 14, 0, tales) == _flags([]), "[④] 14일 폐점은 닫힘")

	# ⑤ 2장 latest_day 30 · gap_days 6 · 1장 첫날 28
	var two := [_chapter("ch1"), _chapter("ch2")]
	two[1].min_reputation = 99
	two[1].latest_day = 30
	two[1].gap_days = 6
	var after1 := _flags([Line.done_flag("ch1", 28, "kept", 0)])
	_expect(errs, Line.on_close(after1, two, 29, 0, tales) == after1, "[⑤] 29일 폐점(첫날 30)은 닫힘")
	_expect(errs, Line.on_close(after1, two, 33, 0, tales).has("story.open.ch2.34.base"), "[⑤] 33일 폐점(첫날 34)은 열림")
	_expect(errs, Line.on_close(after1, two, 32, 0, tales) == after1, "[⑤] 32일 폐점(첫날 33)은 닫힘")

	# ⑥ 앞 장이 열려 있으면 늦어도도 안 엶
	var open1 := _flags([Line.open_flag("ch1", 20, "base")])
	_expect(errs, Line.on_close(open1, two, 90, 0, tales) == open1, "[⑥] 앞 장이 열려 있으면 그대로")
	_expect(errs, Line.open_via(open1, two, 90, 0, tales) == "", "[⑥] open_via도 빈 글")

	# ⑦ open_via
	var gate := [_chapter("ch1")]
	gate[0].latest_day = 3
	_expect(errs, Line.open_via(_flags([]), gate, 5, 0) == "gates", "[⑦] 문이 차면 늦어도 날이어도 gates")
	_expect(errs, Line.open_via(_flags([]), late, 15, 0, tales) == "latest", "[⑦] 늦어도만이면 latest")
	_expect(errs, Line.open_via(_flags([]), late, 10, 0, tales) == "", "[⑦] 둘 다 아니면 빈 글")
	_expect(errs, Line.open_via(_flags([]), [], 10, 0) == "", "[⑦] 장이 없으면 빈 글")

	# ⑧ 늦어도 열림도 pick_branch의 갈래로 굳는다
	var branched := _chapter("ch1")
	branched.min_reputation = 99
	branched.latest_day = 16
	var branch := StoryBranch.new()
	branch.id = &"hand"
	branch.requires_flags = _flags(["br_hand"])
	branch.paragraph = "문단"
	branched.branches.append(branch)
	_expect(errs, Line.on_close(_flags(["br_hand"]), [branched], 15, 0, tales).has("story.open.ch1.16.hand"), "[⑧] 늦어도 열림의 갈래")
	_expect(errs, Line.on_close(_flags([]), [branched], 15, 0, tales).has("story.open.ch1.16.base"), "[⑧] 맞는 갈래가 없으면 base")

	# ⑨ progress의 칸
	var gated := _chapter("ch1")
	gated.min_knots = 2
	gated.min_day = 20
	gated.latest_day = 40
	var lacking := Line.progress(_flags(["knot.a"]), [gated], 5, 0, tales)
	_expect(errs, int(lacking["knots"]) == 1 and int(lacking["knots_need"]) == 2 and int(lacking["latest_need"]) == 40, "[⑨] 칸 셋 %s" % str(lacking))
	_expect(errs, not bool(lacking["all_but_day"]), "[⑨] 매듭이 모자라면 all_but_day 거짓")
	var only_day := Line.progress(_flags(["knot.a", "knot.b"]), [gated], 5, 0, tales)
	_expect(errs, bool(only_day["all_but_day"]) and int(only_day["day_need"]) == 20, "[⑨] 날만 막으면 all_but_day 참 %s" % str(only_day))
	return "OK" if errs.is_empty() else " / ".join(errs)


# ================================================================ T402

func _base() -> DaySchedule:
	if _base_schedule == null:
		_base_schedule = Old14.schedule()
	return _base_schedule


func _new_day(schedule: DaySchedule) -> DayState:
	return DayState.new(load(Session.ECONOMY_PATH) as EconomyRules, load(Session.DAY_PATH) as DayData, load(Session.CATALOG_PATH) as UpgradeCatalog,
		schedule, load(Session.REPUTATION_PATH) as ReputationRules)


## 장 다섯 · 장 안 이야기에 연계 tfixed 하나(판 하나 — 의뢰의 sets_flags [knot.tfixed], 첫날은 멀리)를 더한 새 일정. 장 1의 문은 매듭 하나 말고 0.
func _chain_schedule() -> DaySchedule:
	var built := Fixture.schedule(_base(), {})
	built.chapters[0].min_knots = 1
	built.tales.append(_tale("tfixed", "tfixed", 0, ["knot.tfixed"]))
	built.tales[built.tales.size() - 1].from_day = 999
	return built


## 하루를 폐점까지: 오는 손님은 모두 돌려보낸다.
func _close_day(day: DayState) -> void:
	var guard := 0
	while day.phase != DayState.Phase.CLOSING and guard < 40:
		guard += 1
		if day.phase == DayState.Phase.COUNTER:
			day.decline()
		elif day.phase == DayState.Phase.SETTLEMENT:
			day.proceed()
		else:
			break


func _day_at(schedule: DaySchedule, day_number: int, reputation: int, flags: PackedStringArray) -> DayState:
	var day := _new_day(schedule)
	day.restore({"version": DayState.SAVE_VERSION, "day": day_number, "money": 0, "owned": [], "reputation": reputation, "dice_seed": 7, "flags": Array(flags)})
	return day


func t402_card_and_day() -> String:
	var errs: Array[String] = []
	var tales := _chain_tales(["a", "b", "c"])

	# ① M > 0: 카드의 progress가 지금 글 + 매듭 글, 날만 막으면 PROGRESS_DAY_KNOT_FMT
	var gated := _chapter("ch1")
	gated.min_reputation = 24
	gated.min_done = 3
	gated.min_knots = 2
	var card := Text.closing_card(_flags(["knot.a"]), [gated], 5, 10, {}, tales)
	var want: String = Text.PROGRESS_FMT % [10, 24, 0, 3] + Text.PROGRESS_KNOT_FMT % [1, 2]
	_expect(errs, str(card.get("progress", "")) == want, "[①] 카드의 progress %s (기대 %s)" % [str(card.get("progress", "")), want])
	var dayed := _chapter("ch1")
	dayed.min_knots = 1
	dayed.min_day = 20
	var day_card := Text.closing_card(_flags(["knot.a"]), [dayed], 5, 0, {}, tales)
	_expect(errs, str(day_card.get("progress", "")) == Text.PROGRESS_DAY_KNOT_FMT % 20, "[①] 날만 막으면 매듭 글 %s" % str(day_card.get("progress", "")))

	# ② M = 0: 지금 글 그대로(tales를 넘겨도)
	var plain := _chapter("ch1")
	plain.min_reputation = 24
	plain.min_done = 3
	var plain_card := Text.closing_card(_flags(["knot.a"]), [plain], 5, 10, {}, tales)
	var plain_want: String = Text.PROGRESS_FMT % [10, 24, 0, 3]
	_expect(errs, str(plain_card.get("progress", "")) == plain_want, "[②] M = 0의 글 %s" % str(plain_card.get("progress", "")))
	_expect(errs, str(plain_card) == str(Text.closing_card(_flags(["knot.a"]), [plain], 5, 10, {})), "[②] tales를 넘겨도 카드가 같다")
	var plain_day := _chapter("ch1")
	plain_day.min_day = 20
	var plain_day_card := Text.closing_card(_flags([]), [plain_day], 5, 0, {}, tales)
	_expect(errs, str(plain_day_card.get("progress", "")) == Text.PROGRESS_DAY_FMT % 20, "[②] M = 0 · 날만 막음의 글")

	# ③ DayState: knot.tfixed가 있으면 폐점에 장 1이 열린다(878줄이 tales를 넘겨야 한다)
	var sched := _chain_schedule()
	var day := _day_at(sched, 20, 0, _flags(["knot.tfixed"]))
	_close_day(day)
	_expect(errs, day.phase == DayState.Phase.CLOSING, "[③] 폐점까지 왔다(%s)" % str(day.phase))
	_expect(errs, day.flags.has("story.open.ch1.21.base"), "[③] 폐점에 장 1이 열린다 %s" % str(day.flags))

	# ④ 같은 일정에서 knot 없이 → 안 열림
	var plain_sched := _chain_schedule()
	var day2 := _day_at(plain_sched, 20, 0, _flags([]))
	_close_day(day2)
	var opened := false
	for flag in day2.flags:
		if flag.begins_with("story.open."):
			opened = true
	_expect(errs, day2.phase == DayState.Phase.CLOSING and not opened, "[④] knot 없이는 안 열린다 %s" % str(day2.flags))
	return "OK" if errs.is_empty() else " / ".join(errs)


# ================================================================ T403

func _has_tag(errs: Array[String], tag: String) -> bool:
	for line in errs:
		if line.begins_with(tag):
			return true
	return false


## 연계 · 문 칸의 데이터 규칙(결정 2042) ①~④. 어긴 줄은 "[①]"처럼 번호로 시작한다.
func _data_errors(chapters: Array, tales: Array) -> Array[String]:
	var out: Array[String] = []
	var chain_ids := {}
	var knot_chains := {}
	for entry in tales:
		var tale := entry as TaleData
		if tale == null or tale.chain == &"":
			continue
		var chain := String(tale.chain)
		chain_ids[chain] = true
		if not Line.id_ok(chain, 24):
			out.append("[①] %s의 chain '%s'가 24자 안 [a-z0-9_]가 아니다" % [String(tale.id), chain])
		if tale.commission == null:
			out.append("[②] %s에 의뢰가 없다" % String(tale.id))
			continue
		var marks: Array[String] = []
		var chain_prefix := Line.CHAIN_PREFIX + chain + "."
		for flag in tale.commission.sets_flags:
			if flag == Line.KNOT_PREFIX + chain:
				marks.append(flag)
				knot_chains[chain] = true
			elif flag.begins_with(chain_prefix) and flag.substr(chain_prefix.length()).is_valid_int():
				marks.append(flag)
		if marks.size() != 1:
			out.append("[②] %s의 끝 표시가 %d개(기대 1) %s" % [String(tale.id), marks.size(), str(marks)])
		for mark in marks:
			if mark.length() > 64:
				out.append("[②] %s의 끝 표시가 64자를 넘는다" % String(tale.id))
	for chain: String in chain_ids:
		if not knot_chains.has(chain):
			out.append("[③] 연계 %s에 knot.%s를 남기는 판이 없다" % [chain, chain])
	for entry in chapters:
		var chapter := entry as StoryChapter
		if chapter == null:
			continue
		for req in chapter.requires_knots:
			if not chain_ids.has(String(req)):
				out.append("[④] %s의 requires_knots %s가 일정의 연계가 아니다" % [String(chapter.id), String(req)])
		if chapter.requires_knots.size() > chapter.min_knots:
			out.append("[④] %s의 requires_knots %d개가 min_knots %d보다 많다" % [String(chapter.id), chapter.requires_knots.size(), chapter.min_knots])
		if chapter.latest_day != 0 and chapter.latest_day < chapter.min_day:
			out.append("[④] %s의 latest_day %d가 min_day %d보다 이르다" % [String(chapter.id), chapter.latest_day, chapter.min_day])
		if chapter.min_knots < 0:
			out.append("[④] %s의 min_knots가 음수다" % String(chapter.id))
	return out


## 올바른 연계 하나(a: 판1 chain.a.1 · 판2 knot.a)와 장 하나. o의 키로 한 곳씩 어긋나게 한다.
func _frame(o: Dictionary) -> Dictionary:
	var chain: String = o.get("chain", "a")
	var first_sets: Array = o.get("s1", ["chain.a.1"])
	var last_sets: Array = o.get("s2", ["knot.a"])
	var tales: Array[TaleData] = [_tale("a1", chain, 0, first_sets), _tale("a2", chain, 0, last_sets)]
	var chapter := _chapter("ch1")
	chapter.min_day = int(o.get("min_day", 5))
	chapter.min_knots = int(o.get("min_knots", 1))
	chapter.latest_day = int(o.get("latest", 0))
	chapter.requires_knots = _typed(o.get("req", ["a"]))
	return {"chapters": [chapter], "tales": tales}


func _frame_errors(o: Dictionary) -> Array[String]:
	var built := _frame(o)
	return _data_errors(built["chapters"], built["tales"])


func t403_chain_data() -> String:
	var errs: Array[String] = []
	var real := _data_errors(_base().chapters, _base().tales)
	_expect(errs, real.is_empty(), "[실제] %s" % str(real))
	_expect(errs, _base().chapters.size() > 0, "[실제] 장이 없어 ④가 비었다")
	var valid := _frame_errors({})
	_expect(errs, valid.is_empty(), "[시험용] 올바른 연계가 떨어진다 %s" % str(valid))
	_expect(errs, _has_tag(_frame_errors({"chain": "Bad-Id", "s1": ["chain.Bad-Id.1"], "s2": ["knot.Bad-Id"], "req": [], "min_knots": 0}), "[①]"), "[어김 ①] 나쁜 chain 글을 못 잡는다")
	_expect(errs, _has_tag(_frame_errors({"s1": []}), "[②]"), "[어김 ②] 끝 표시가 없는 판을 못 잡는다")
	_expect(errs, _has_tag(_frame_errors({"s1": ["chain.a.1", "chain.a.2"]}), "[②]"), "[어김 ②] 끝 표시가 둘인 판을 못 잡는다")
	_expect(errs, _has_tag(_frame_errors({"s1": ["chain.a." + "1".repeat(60)]}), "[②]"), "[어김 ②] 64자를 넘는 끝 표시를 못 잡는다")
	_expect(errs, _has_tag(_frame_errors({"s2": ["chain.a.2"]}), "[③]"), "[어김 ③] knot. 판이 없는 연계를 못 잡는다")
	_expect(errs, _has_tag(_frame_errors({"req": ["zz"]}), "[④]"), "[어김 ④] 없는 연계를 requires_knots에 둔 장을 못 잡는다")
	_expect(errs, _has_tag(_frame_errors({"min_knots": 0}), "[④]"), "[어김 ④] requires_knots가 min_knots보다 많은 장을 못 잡는다")
	_expect(errs, _has_tag(_frame_errors({"latest": 3}), "[④]"), "[어김 ④] min_day보다 이른 latest_day를 못 잡는다")
	_expect(errs, _has_tag(_frame_errors({"min_knots": -1, "req": []}), "[④]"), "[어김 ④] 음수 min_knots를 못 잡는다")
	return "OK" if errs.is_empty() else " / ".join(errs)


# ================================================================ T404

## 의뢰 파일 이름: 불러온 의뢰는 경로, 시험용은 meta "file".
func _cfile(c: Commission) -> String:
	var file := c.resource_path.get_file()
	return file if file != "" else String(c.get_meta("file", ""))


## T168의 _combo_key와 같은 열쇠(조건 스크립트 이름 정렬 + 지정 부위 + 상대 파일).
func _combo_key(c: Commission) -> String:
	var parts: Array[String] = []
	for condition in c.conditions:
		var script_path: String = condition.get_script().resource_path
		if condition is TargetPartCondition:
			script_path += ":%d" % (condition as TargetPartCondition).target_part
		parts.append(script_path.get_file())
	parts.sort()
	return "%s | %s" % [",".join(parts), c.opponent.resource_path.get_file() if c.opponent != null else "(없음)"]


## 단위: 끝 표시(chain.* · knot.*)가 같은 의뢰들은 한 단위(결과로 가른 사본), 표시가 없으면 파일 하나가 한 단위.
func _unit_id(c: Commission) -> String:
	var marks: Array[String] = []
	for flag in c.sets_flags:
		if flag.begins_with(Line.CHAIN_PREFIX) or flag.begins_with(Line.KNOT_PREFIX):
			marks.append(flag)
	marks.sort()
	if marks.is_empty():
		return "file:" + _cfile(c)
	return "mark:" + ",".join(marks)


## 결정 2041 ①~③. stats["doubles"]에 단위가 둘인 열쇠의 수를 돌려준다.
func _combo_errors(commissions: Array, tales: Array, paired: Array, stats: Dictionary) -> Array[String]:
	var out: Array[String] = []
	var chain_of := {}
	for entry in tales:
		var tale := entry as TaleData
		if tale == null or tale.chain == &"" or tale.commission == null:
			continue
		for side in [tale.commission, tale.commission.partner]:
			var side_c := side as Commission
			if side_c != null:
				chain_of[_cfile(side_c)] = String(tale.chain)
	var by_key := {}
	for entry in commissions:
		var listed := entry as Commission
		if listed == null:
			continue
		var key := _combo_key(listed)
		if not by_key.has(key):
			by_key[key] = {}
		var grouped: Dictionary = by_key[key]
		var uid := _unit_id(listed)
		if not grouped.has(uid):
			grouped[uid] = []
		(grouped[uid] as Array).append(_cfile(listed))
	var doubles := 0
	for key: String in by_key:
		var units: Dictionary = by_key[key]
		var reps: Array = []
		var chains: Array = []
		for uid: String in units:
			var files: Array = units[uid]
			files.sort()
			reps.append(String(files[0]))
			var unit_chain := ""
			for file in files:
				if unit_chain == "":
					unit_chain = String(chain_of.get(String(file), ""))
			chains.append(unit_chain)
		if reps.size() > 2:
			out.append("[①] 열쇠 '%s'에 단위가 %d개(둘까지): %s" % [key, reps.size(), str(reps)])
		elif reps.size() == 2:
			doubles += 1
			var pair: Array = reps.duplicate()
			pair.sort()
			var found := false
			for row: Array in paired:
				if row[0] == pair:
					found = true
			if not found:
				out.append("[②] 열쇠 '%s'를 나눠 쓰는 쌍 %s가 짝 표에 없다" % [key, str(pair)])
			if String(chains[0]) != "" and chains[0] == chains[1]:
				out.append("[③] 같은 연계 %s의 단위 %s의 열쇠가 같다" % [str(chains[0]), str(pair)])
	stats["doubles"] = doubles
	return out


func _cm(file: String, kind: String, marks: Array = []) -> Commission:
	var commission := Commission.new()
	commission.set_meta("file", file)
	commission.client_name = "손님 " + file
	if kind == "spar":
		commission.conditions.append(SparCondition.new())
	else:
		commission.conditions.append(FirstBloodCondition.new())
	commission.sets_flags = PackedStringArray(marks)
	return commission


func _chain_tale_of(id: String, chain: String, commission: Commission) -> TaleData:
	var tale := TaleData.new()
	tale.id = StringName(id)
	tale.chain = StringName(chain)
	tale.commission = commission
	return tale


func t404_combos() -> String:
	var errs: Array[String] = []
	var stats := {}
	var real := _combo_errors(CommissionLibrary.load_tree(COMMISSION_DIR), _base().tales, Tables.PAIRED, stats)
	_expect(errs, real.is_empty(), "[실제] %s" % str(real))
	print("  INFO T404 둘인 열쇠 %d (짝 표 %d줄)" % [int(stats.get("doubles", -1)), Tables.PAIRED.size()])
	_expect(errs, int(stats.get("doubles", -1)) == Tables.PAIRED.size(), "[실제] 둘인 열쇠 %d가 짝 표 %d줄과 다르다" % [int(stats.get("doubles", -1)), Tables.PAIRED.size()])
	var pair_ab: Array = [[["a.tres", "b.tres"], 1]]
	var ok_list: Array = [_cm("a.tres", "fb"), _cm("b.tres", "fb"), _cm("c.tres", "spar")]
	var ok_errs := _combo_errors(ok_list, [], pair_ab, {})
	_expect(errs, ok_errs.is_empty(), "[시험용] 올바른 목록이 떨어진다 %s" % str(ok_errs))
	var three: Array = [_cm("a.tres", "fb"), _cm("b.tres", "fb"), _cm("d.tres", "fb")]
	_expect(errs, _has_tag(_combo_errors(three, [], pair_ab, {}), "[①]"), "[어김 ①] 한 열쇠의 단위 셋을 못 잡는다")
	_expect(errs, _has_tag(_combo_errors(ok_list, [], [], {}), "[②]"), "[어김 ②] 짝 표에 없는 쌍을 못 잡는다")
	var same_chain: Array = [_chain_tale_of("t1", "x", ok_list[0]), _chain_tale_of("t2", "x", ok_list[1])]
	_expect(errs, _has_tag(_combo_errors(ok_list, same_chain, pair_ab, {}), "[③]"), "[어김 ③] 같은 연계의 단위가 열쇠를 나눠도 못 잡는다")
	var other_chain: Array = [_chain_tale_of("t1", "x", ok_list[0]), _chain_tale_of("t2", "y", ok_list[1])]
	_expect(errs, not _has_tag(_combo_errors(ok_list, other_chain, pair_ab, {}), "[③]"), "[허용 ③] 다른 연계의 단위를 잡는다")
	# 사본 묶음: 끝 표시가 같은 사본 둘은 한 단위라 b와 함께 둘로 센다
	var copies: Array = [_cm("a.tres", "fb"), _cm("b.tres", "fb", ["chain.x.1"]), _cm("b2.tres", "fb", ["chain.x.1"])]
	var copy_stats := {}
	var copy_errs := _combo_errors(copies, [], pair_ab, copy_stats)
	_expect(errs, copy_errs.is_empty() and int(copy_stats.get("doubles", -1)) == 1, "[사본] 사본 둘이 한 단위로 세어지지 않는다 %s %s" % [str(copy_errs), str(copy_stats)])
	var unmarked: Array = [_cm("a.tres", "fb"), _cm("b.tres", "fb"), _cm("b2.tres", "fb")]
	_expect(errs, _has_tag(_combo_errors(unmarked, [], pair_ab, {}), "[①]"), "[사본] 표시 없는 같은 열쇠 셋은 사본이 아니다")
	return "OK" if errs.is_empty() else " / ".join(errs)
