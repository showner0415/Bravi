extends RefCounted
## T620: DayState의 문밖 읽기(waiting_guests · reachable_waiting — 계획 R13h D2) · T622: 카운터의 문밖 띠(DoorStrip — D1 · D7).
## T621: 1~30일 판의 낌새 글(D4 · D5 · D6). 로드한 자원은 고치지 않는다(사본을 고친다).

const DT := preload("res://scripts/duel/duel_types.gd")
const Day := preload("res://tests/day_tests.gd")
const Session := preload("res://scripts/game_session.gd")
const Pages := preload("res://tests/counter_pages_tests.gd")
const ExtraTests := preload("res://tests/extra_order_tests.gd")
const Tables := preload("res://tests/story_tables.gd")

const SCHEDULE_PATH := "res://data/day_schedule.tres"
const COMMISSION_DIR := "res://data/commissions"
const FIRST_BLOOD_PATH := "res://data/commissions/first_blood.tres"
## D6의 창: 1~30일 판은 말풍선 한도를 넘으면 FAIL, 그 뒤 판은 INFO.
const WINDOW_LAST := 30
## 장의 가장 이른 첫날(075c — 장 표시 없는 first_day는 0이라 못 쓴다). 표에 없는 장은 창 밖(33일 뒤).
const CHAPTER_EARLIEST := {&"sheath": 5, &"hearing": 20}
const HINT_MIN := 8
const HINT_MAX := 20
## 조건 · 부위 · 수를 흘리는 낱말(D4) — 포함하면 실패. 판 R18 ④ 전에는 기본 글이 답을 미리 주지 않는다.
const FORBIDDEN := [
	"첫 피", "피 한", "핏", "져 주", "져 달", "대련", "무장", "해제", "넘어", "쓰러", "받아", "버티", "차례", "끌어", "관중", "구경", "박수", "스치", "스침", "유효", "무너", "덤", "몰래", "들키", "티 안",
	"머리", "얼굴", "몸통", "가슴", "팔", "칼 든", "손등", "손목", "다리", "깃털", "모자", "챙", "소매", "가면", "완장", "밑창", "장화", "리본",
	"한 번", "두 번", "세 번", "여러 번", "그어", "긋", "베어", "베기", "찌르", "찔러", "잘라", "갈라",
]

var _tree: SceneTree
var _d := Day.new()
var _pages := Pages.new()
var _x := ExtraTests.new()
var _made: Array[Node] = []


func list(tree: SceneTree) -> Array:
	_tree = tree
	_d.set("_tree", tree)
	_x.list(tree)
	return [
		{"id": "T620", "name": "문밖 읽기: waiting_guests 차례 · reachable_waiting(첫 카운터 · 한 판 뒤 · 부상 · 마지막 결투 · 손님이 적을 때) · COUNTER 밖 · 저장 0줄 · 편 바꿈", "fn": t620_day_reads},
		{"id": "T622", "name": "문밖 띠: 카드 · 흐림 · 낌새 칸 · 짝 카드 · 넘침 · 문밖 0 · 자리 · 쪽 듣기 동안 숨김 · 보이는 정도 넷 · 말풍선이 띠를 안 덮음", "fn": t622_strip},
		{"id": "T621", "name": "낌새 글: 1~30일 판 모두 있음 · 8~20자 · 끝 다 · 따옴표 줄바꿈 숫자 없음 · 금지 낱말 0 · 같은 글은 같은 일의 사본끼리만", "fn": t621_hints},
	]


func cleanup() -> void:
	for node in _made:
		if is_instance_valid(node):
			node.free()
	_made.clear()
	_x.cleanup()
	_d.cleanup()
	_d = null
	_pages = null
	_x = null
	_tree = null


func _expect(errs: Array[String], cond: bool, msg: String) -> void:
	if not cond:
		errs.append(msg)


func _result(errs: Array[String]) -> String:
	return "OK" if errs.is_empty() else " / ".join(errs)


# ================================================================ 도우미

func _fixed(client: String, hint := "") -> Commission:
	var c: Commission = _d._fixed_commission(client, 30, 15, 100)
	c.door_hint = hint
	return c


func _day_of(list_of: Array[Commission], rules: EconomyRules = null) -> DayState:
	var data := DayData.new()
	data.commissions = list_of
	return DayState.new(rules if rules != null else _d._rules(), data)


## 한 판을 끝까지 맡고 다음 손님으로(결투를 칠 필요 없이 기록만 낸다).
func _next(day: DayState, reason := DT.EndReason.CONDITION) -> void:
	day.accept()
	day.finish_duel(_d._record(reason))
	day.proceed()


func _five() -> Array[Commission]:
	return [_fixed("가"), _fixed("나", "나의 낌새"), _fixed("다"), _fixed("라"), _fixed("마")]


func _spawn(day: DayState, mode := DialoguePages.Mode.ALL_AT_ONCE) -> Control:
	var screen := (load(Session.COUNTER_PATH) as PackedScene).instantiate() as Control
	screen.set("day", day)
	screen.set("page_mode", mode)
	_tree.root.add_child(screen)
	_made.append(screen)
	_pages._layout_now(screen)
	return screen


func _drop(screen: Control) -> void:
	_made.erase(screen)
	if is_instance_valid(screen):
		screen.free()


func _cards(strip: Control) -> Array[Control]:
	var out: Array[Control] = []
	for child in strip.get_children():
		if String(child.name).begins_with("DoorCard"):
			out.append(child as Control)
	return out


# ================================================================ T620

func t620_day_reads() -> String:
	var errs: Array[String] = []
	var list_of := _five()
	var day := _day_of(list_of)
	# ① 목록 쪽 차례 그대로
	var guests := day.waiting_guests()
	_expect(errs, guests.size() == day.waiting_count() and guests.size() == 4, "[①] 문밖 수가 %d (waiting_count %d)" % [guests.size(), day.waiting_count()])
	for i in guests.size():
		_expect(errs, guests[i] == list_of[i + 1], "[①] %d번째 문밖이 목록의 %d번째가 아님" % [i, i + 1])
	# ② reachable_waiting
	_expect(errs, day.reachable_waiting() == 2, "[②] 첫 카운터(결투 3 · 손님 5) %d (2여야 함)" % day.reachable_waiting())
	_next(day)
	_expect(errs, day.reachable_waiting() == 1, "[②] 한 판 끝난 뒤 %d (1이어야 함)" % day.reachable_waiting())
	_next(day)
	_expect(errs, day.reachable_waiting() == 0, "[②] 마지막 결투 %d (0이어야 함)" % day.reachable_waiting())
	var rules := _d._rules()
	rules.injury_duel_cost_by_day = PackedInt32Array([1])
	var hurt := _day_of(_five(), rules)
	var healthy := _day_of(_five(), rules)
	_next(hurt, DT.EndReason.PLAYER_DEFEATED)
	_next(healthy)
	_expect(errs, hurt.duels_lost() == 1, "[②] 다친 판이 결투를 못 가져감(%d)" % hurt.duels_lost())
	_expect(errs, hurt.reachable_waiting() < healthy.reachable_waiting(), "[②] 다친 뒤 %d가 안 다친 뒤 %d보다 작아야 함" % [hurt.reachable_waiting(), healthy.reachable_waiting()])
	var few: Array[Commission] = [_fixed("가"), _fixed("나"), _fixed("다")]
	var few_day := _day_of(few)
	_expect(errs, few_day.reachable_waiting() == few_day.waiting_count(), "[②] 손님이 결투보다 적을 때 %d (문밖 수 %d여야 함)" % [few_day.reachable_waiting(), few_day.waiting_count()])
	# ③ COUNTER 밖 · 빈 하루
	var duel_day := _day_of(_five())
	duel_day.accept()
	_expect(errs, duel_day.waiting_guests().is_empty() and duel_day.reachable_waiting() == 0, "[③] 결투 중에 문밖이 남음")
	var empty_day := _day_of([] as Array[Commission])
	_expect(errs, empty_day.waiting_guests().is_empty() and empty_day.reachable_waiting() == 0, "[③] 빈 하루에 문밖이 남음")
	# ④ 저장 0줄
	var saver := _day_of(_five())
	var before := saver.saved_state()
	saver.waiting_guests()
	saver.reachable_waiting()
	_expect(errs, saver.saved_state() == before, "[④] 읽기 둘이 저장 상태를 바꿈")
	var screen := _spawn(saver)
	_expect(errs, saver.saved_state() == before, "[④] 카운터를 짓자 저장 상태가 바뀜")
	_drop(screen)
	# ⑤ 편을 바꿔도 목록 쪽
	var listed := _fixed("목록")
	listed.partner = _fixed("짝")
	var pair_list: Array[Commission] = [listed, _fixed("나"), _fixed("다")]
	var side_day := _day_of(pair_list)
	var after_pair := _day_of([_fixed("앞"), listed, _fixed("다")] as Array[Commission])
	var open := after_pair.waiting_guests()
	after_pair.switch_side()
	_expect(errs, after_pair.waiting_guests() == open and open[0] == listed, "[⑤] 편을 바꾸자 문밖의 의뢰가 달라짐")
	side_day.switch_side()
	_expect(errs, side_day.waiting_guests()[0].client_name == "나", "[⑤] 짝의 편에서 문밖이 달라짐")
	return _result(errs)


# ================================================================ T622

func t622_strip() -> String:
	var errs: Array[String] = []
	# ① 문밖 4 — 카드 넷, 밝음 둘 · 흐림 둘 ② 낌새 칸
	var screen := _spawn(_day_of(_five()))
	var strip := screen.find_child("DoorStrip", true, false) as Control
	if strip == null:
		_drop(screen)
		return "[①] DoorStrip이 없음"
	var cards := _cards(strip)
	_expect(errs, cards.size() == 4, "[①] 카드 %d장 (4여야 함)" % cards.size())
	for i in cards.size():
		var dim := cards[i].modulate == DoorStrip.DIM_MODULATE
		_expect(errs, dim == (i >= 2), "[①] %d번 카드 흐림 %s" % [i, str(dim)])
	if cards.size() == 4:
		var hint0 := cards[0].find_child("Hint", true, false) as Label
		_expect(errs, hint0 != null and hint0.text == "나의 낌새", "[②] 낌새가 있는 판의 Hint가 door_hint와 다름")
		_expect(errs, cards[1].find_child("Hint", true, false) == null, "[②] 낌새가 빈 판에 Hint가 있음")
	# ⑥ 자리: 화면 안 · 단추 · 말풍선과 안 겹침
	var rect := strip.get_global_rect()
	_expect(errs, Rect2(0, 0, 1280, 720).encloses(rect), "[⑥] 띠가 화면 밖(%s)" % str(rect))
	for button_name in ["Proceed", "Decline", "Haggle", "SwitchSide", "ExtraOrder", "Quit"]:
		var button := screen.find_child(button_name, true, false) as Control
		if button != null and button.is_visible_in_tree():
			_expect(errs, not rect.intersects(button.get_global_rect()), "[⑥] 띠가 %s와 겹침" % button_name)
	var dialogue := screen.find_child("Dialogue", true, false)
	var panel: Node = dialogue
	while panel != null and not (panel is PanelContainer):
		panel = panel.get_parent()
	if panel != null:
		_expect(errs, not rect.intersects((panel as Control).get_global_rect()), "[⑥] 띠가 말풍선 판과 겹침")
	else:
		errs.append("[⑥] 말풍선 판을 못 찾음")
	_drop(screen)
	# ③ 짝 카드: 얼굴 둘, 폭 2칸
	var listed := _fixed("목록", "목록의 낌새")
	listed.partner = _fixed("짝", "짝의 낌새")
	var pair_screen := _spawn(_day_of([_fixed("앞"), listed, _fixed("다")] as Array[Commission]))
	var pair_strip := pair_screen.find_child("DoorStrip", true, false) as Control
	var pair_cards := _cards(pair_strip) if pair_strip != null else ([] as Array[Control])
	if pair_cards.is_empty():
		errs.append("[③] 짝 판의 띠가 없음")
	else:
		var wide := pair_cards[0]
		_expect(errs, wide.find_child("Face0", true, false) != null and wide.find_child("Face1", true, false) != null, "[③] 짝 카드에 얼굴 둘이 없음")
		_expect(errs, is_equal_approx(wide.size.x, 2.0 * DoorStrip.UNIT_W + DoorStrip.GAP), "[③] 짝 카드 폭 %.0f" % wide.size.x)
		var hint := wide.find_child("Hint", true, false) as Label
		_expect(errs, hint != null and hint.text == "목록의 낌새", "[③] 짝 카드의 낌새가 목록 쪽 것이 아님")
	_drop(pair_screen)
	# ④ 넘침: 문밖 6(짝 하나 포함)
	var many: Array[Commission] = [_fixed("앞")]
	var pair_in := _fixed("짝손님")
	pair_in.partner = _fixed("짝의짝")
	many.append_array([_fixed("a"), pair_in, _fixed("b"), _fixed("c"), _fixed("d"), _fixed("e")] as Array[Commission])
	var many_rules := _d._rules()
	many_rules.duels_per_day = 8
	var many_screen := _spawn(_day_of(many, many_rules))
	var many_strip := many_screen.find_child("DoorStrip", true, false) as Control
	if many_strip == null:
		errs.append("[④] 넘침 띠가 없음")
	else:
		var many_cards := _cards(many_strip)
		var units := 0
		for card in many_cards:
			units += 2 if card.find_child("Face1", true, false) != null else 1
		_expect(errs, units <= DoorStrip.MAX_UNITS - 1, "[④] 카드 칸 합 %d가 3보다 큼" % units)
		var more := many_strip.find_child("DoorMore", true, false)
		var more_text := more.find_child("MoreText", true, false) as Label if more != null else null
		var left := 6 - many_cards.size()
		_expect(errs, more_text != null and more_text.text == DoorStrip.MORE_TEXT % left, "[④] DoorMore 글이 '뒤에 %d명'이 아님(%s)" % [left, more_text.text if more_text != null else "없음"])
	_drop(many_screen)
	# ⑤ 문밖 0
	var last_screen := _spawn(_day_of([_fixed("혼자")] as Array[Commission]))
	_expect(errs, last_screen.find_child("DoorStrip", true, false) == null, "[⑤] 문밖이 없는데 DoorStrip이 섬")
	_drop(last_screen)
	# ⑦ 쪽으로 듣는 동안은 숨김
	var long_first := _fixed("길손")
	long_first.dialogue = _pages._long_paragraph() + "\n" + "부탁은 이렇소. 조용히 끝내 주시오."
	var paged := _spawn(_day_of([long_first, _fixed("나"), _fixed("다")] as Array[Commission]), DialoguePages.Mode.PAGED)
	var paged_strip := paged.find_child("DoorStrip", true, false) as Control
	if not bool(paged.call("is_paging")) or paged_strip == null:
		errs.append("[⑦] 쪽으로 듣는 판이 서지 않음")
	else:
		_expect(errs, not paged_strip.is_visible_in_tree(), "[⑦] 쪽으로 듣는 중에 띠가 보임")
		paged.call("reveal_all")
		_expect(errs, paged_strip.is_visible_in_tree(), "[⑦] 다 들은 뒤에 띠가 안 보임")
	_drop(paged)
	# ⑧ 보이는 정도 넷
	var real := (load(FIRST_BLOOD_PATH) as Commission).duplicate(true) as Commission
	real.door_hint = "시험 낌새"
	var want := {
		DoorStrip.Level.FACE: [false, false, false], DoorStrip.Level.NAME: [true, false, false],
		DoorStrip.Level.HINT: [true, true, false], DoorStrip.Level.KIND: [true, false, true],
	}
	for level: int in want:
		var holder := Control.new()
		var built := DoorStrip.build(holder, [real] as Array[Commission], 1, level)
		var seen: Array = [built.find_child("Name", true, false) != null, built.find_child("Hint", true, false) != null, built.find_child("Kind", true, false) != null]
		_expect(errs, seen == want[level], "[⑧] 정도 %d의 Name · Hint · Kind %s (기대 %s)" % [level, str(seen), str(want[level])])
		holder.free()
	# ⑨ 말풍선이 띠를 덮지 않는다
	errs.append_array(_bubble_problems())
	return _result(errs)


# ================================================================ T621

## 같은 일의 사본 묶음: 사본 경로 → 대표 경로. 손 목록이 아니라 story_tables에서 짓고 milliner만 손으로 더한다(D4).
func _same_hint_root() -> Dictionary:
	var root := {}
	for row: Dictionary in Tables.RECALL_COPIES:
		root[String(row["copy"])] = String(row["base"])
	for row: Dictionary in Tables.DOOR_SLOTS:
		root[String(row["before"])] = String(row["same_as"])
	root["res://data/commissions/variants/milliner_hold_pre_mask.tres"] = "res://data/commissions/variants/milliner_hold.tres"
	return root


func _hint_text_problem(text: String) -> String:
	var n := text.length()
	if n < HINT_MIN or n > HINT_MAX:
		return "글자 수 %d" % n
	if not text.ends_with("다"):
		return "끝이 다가 아님"
	if text.contains("\n") or text.contains("\"") or text.contains("'") or text.contains("“") or text.contains("”") or text.contains("‘") or text.contains("’"):
		return "따옴표 · 줄바꿈"
	for i in n:
		if text[i] >= "0" and text[i] <= "9":
			return "숫자"
	for word: String in FORBIDDEN:
		if text.contains(word):
			return "금지 낱말 '%s'" % word
	return ""


func t621_hints() -> String:
	var errs: Array[String] = []
	var root := _same_hint_root()
	var in_window := {}
	var group_of_hint := {}
	var group_hint := {}
	var rows := window_set()
	for row: Dictionary in rows:
		var c: Commission = row["c"]
		var path := c.resource_path
		in_window[path] = true
		# ① ②  ③
		if c.door_hint.is_empty():
			errs.append("[①] %s door_hint가 빔" % path)
			continue
		var problem := _hint_text_problem(c.door_hint)
		if problem != "":
			errs.append("[②③] %s '%s' — %s" % [path, c.door_hint, problem])
		# ④ 같은 글은 같은 묶음 안에서만, 묶음 안은 같은 글
		var group: String = root.get(path, path)
		if group_hint.has(group) and group_hint[group] != c.door_hint:
			errs.append("[④] %s 묶음의 글이 서로 다름('%s' / '%s')" % [group, group_hint[group], c.door_hint])
		group_hint[group] = c.door_hint
		if group_of_hint.has(c.door_hint) and group_of_hint[c.door_hint] != group:
			errs.append("[④] 다른 판 %s · %s의 낌새가 같음('%s')" % [group_of_hint[c.door_hint], group, c.door_hint])
		group_of_hint[c.door_hint] = group
	# ⑤ INFO 둘
	print("INFO T621 1~30일 낌새 셈 %d" % rows.size())
	var empty := 0
	var total := 0
	for path in _tres_in(COMMISSION_DIR):
		if in_window.has(path):
			continue
		var other := load(path) as Commission
		if other == null:
			continue
		total += 1
		if other.door_hint.is_empty():
			empty += 1
	print("INFO T621 31일 뒤 낌새 빈 판 %d/%d" % [empty, total])
	return _result(errs)


## D6 집합(1~30일 판 + 장 열쇠 이야기의 판)을 [{c, day}]로. T621도 이것을 쓴다.
func window_set() -> Array:
	var schedule := load(SCHEDULE_PATH) as DaySchedule
	var out: Array = []
	var seen := {}
	for n in range(1, WINDOW_LAST + 1):
		for c: Commission in schedule.day_for(n).commissions:
			if c != null and not seen.has(c.resource_path):
				seen[c.resource_path] = true
				out.append({"c": c, "day": n})
	for tale: TaleData in schedule.tales:
		if tale.chapter == &"" or tale.commission == null or not CHAPTER_EARLIEST.has(tale.chapter):
			continue
		var first: int = int(CHAPTER_EARLIEST[tale.chapter]) + maxi(tale.chapter_wait_days, 0)
		if first <= WINDOW_LAST:
			var tc := tale.commission
			if not seen.has(tc.resource_path):
				seen[tc.resource_path] = true
				out.append({"c": tc, "day": first})
	return out


func _tres_in(dir_path: String) -> Array[String]:
	var out: Array[String] = []
	var dir := DirAccess.open(dir_path)
	if dir == null:
		return out
	for sub in dir.get_directories():
		out.append_array(_tres_in(dir_path.path_join(sub)))
	for file in dir.get_files():
		if file.ends_with(".tres"):
			out.append(dir_path.path_join(file))
	return out


func _tall_of(c: Commission, day_number: int) -> float:
	var screen := _spawn(_x._card_day(c, day_number, []), DialoguePages.Mode.ALL_AT_ONCE)
	var need: Dictionary = _x._bubble_need(screen)
	_drop(screen)
	return float(need["tall"]) if not need.is_empty() else -1.0


func _bubble_problems() -> Array[String]:
	var errs: Array[String] = []
	var in_window := {}
	for row: Dictionary in window_set():
		var c: Commission = row["c"]
		in_window[c.resource_path] = true
		var tall := _tall_of(c, int(row["day"]))
		_expect(errs, tall >= 0.0 and tall <= ExtraTests.BUBBLE_TALL_MAX, "[⑨] %s 말풍선 필요 높이 %.0f가 %.0f보다 큼" % [c.resource_path, tall, ExtraTests.BUBBLE_TALL_MAX])
	var over := 0
	var total := 0
	for path in _tres_in(COMMISSION_DIR):
		if in_window.has(path):
			continue
		var c := load(path) as Commission
		if c == null:
			continue
		total += 1
		if _tall_of(c, WINDOW_LAST + 1) > ExtraTests.BUBBLE_TALL_MAX:
			over += 1
	print("INFO T622 ⑨ 31일 뒤 판 중 말풍선 한도를 넘는 수 %d/%d" % [over, total])
	return errs
