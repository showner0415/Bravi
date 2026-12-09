extends RefCounted
## T601~T604: 카운터 사연의 쪽 나눔(계획 U01 C1) — 쪽 나눔 · 데이터 / 모드 · 맞장구 · 보호 / 들은 사연 / 설정 모델.
## 화면은 C2의 몫이다(T605~). 파일은 TEST_SETTINGS_PATH · TEST_SAVE_PATH만 쓰고 끝에 지운다.

const Controls := preload("res://scripts/controls.gd")
const SessionScript := preload("res://scripts/game_session.gd")
const SettingsScript := preload("res://scripts/settings.gd")
const Store := preload("res://scripts/save_store.gd")

const TEST_SETTINGS_PATH := "user://bravi_test_settings_U01.json"
const TEST_SAVE_PATH := "user://bravi_test_save_U01.json"
const SCHEDULE_PATH := "res://data/day_schedule.tres"
## 평균 넘김의 범위(결정 6012). 범위 밖이면 SOFT_MAX를 10씩 옮겨 다시 잰다.
const PRESS_MEAN_MIN := 1.0
const PRESS_MEAN_MAX := 2.0
## S1 사본과 그 바탕(096 · 096b가 만든 것).
const VARIANT_DIR := "res://data/commissions/variants/"
const VARIANT_PAIRS := [
	["first_blood_usurer.tres", "first_blood_usurer_s1_kept.tres"],
	["legs_only.tres", "legs_only_s1_kept.tres"],
]

var _tree: SceneTree
var _made: Array[Node] = []


func list(tree: SceneTree) -> Array:
	_tree = tree
	return [
		{"id": "T601", "name": "사연 쪽 나눔: 만든 글 · 문장 경계 · 쪽 수 상한 · 데이터 전체의 넘김 수", "fn": t601_page_ends},
		{"id": "T602", "name": "쪽 모드의 결정 · 맞장구 고르기 · 넘김 보호 시간", "fn": t602_mode_replies_guard},
		{"id": "T603", "name": "들은 사연: 글 키 · 실행 수명 · restore와 세션", "fn": t603_heard_dialogues},
		{"id": "T604", "name": "설정의 읽기 갈래: clean_reading · 쓰기 · 신호 · detach_for_run", "fn": t604_reading_setting},
	]


func cleanup() -> void:
	for node in _made:
		if is_instance_valid(node):
			node.free()
	_made.clear()
	Store.erase(TEST_SETTINGS_PATH)
	Store.erase(TEST_SAVE_PATH)
	# 새 Settings 노드의 _ready가 건 조작을 처음 값으로 되돌린다.
	Controls.apply_codes(Controls.default_codes())
	_tree = null


# ================================================================ 도우미

func _expect(errs: Array[String], cond: bool, msg: String) -> void:
	if not cond:
		errs.append(msg)


func _result(errs: Array[String]) -> String:
	return "OK" if errs.is_empty() else " / ".join(errs)


func _tres_under(dir_path: String) -> Array[String]:
	var out: Array[String] = []
	for file_name in DirAccess.get_files_at(dir_path):
		if file_name.ends_with(".tres"):
			out.append(dir_path.path_join(file_name))
	for sub in DirAccess.get_directories_at(dir_path):
		out.append_array(_tres_under(dir_path.path_join(sub)))
	return out


func _sentence(ch: String, n: int, tail: String) -> String:
	return ch.repeat(n) + tail


## 문장 넷(닫는 따옴표 하나 포함)을 빈칸으로 이은 한 문단. 길이 128이고 경계 셋.
func _long_paragraph() -> String:
	var parts: Array[String] = [
		_sentence("가", 30, "."),
		_sentence("나", 30, "?\""),
		_sentence("다", 30, "!"),
		_sentence("라", 30, "…"),
	]
	return " ".join(parts)


## 문장 부호(닫는 따옴표 포함) 뒤 빈칸 가운데 두 조각이 MIN_PIECE 이상이고 가운데에 가장 가까운 자리(같으면 앞). _long_paragraph 같은 한 칸 빈칸 글 전용.
func _expected_cut(text: String) -> int:
	var mid := text.length() / 2.0
	var best := -1
	var best_gap := 1000000.0
	for i in range(1, text.length()):
		if text[i] != " ":
			continue
		var prev: String = text[i - 1]
		if not ".?!…\"”’」』)".contains(prev):
			continue
		if i < DialoguePages.MIN_PIECE or text.length() - (i + 1) < DialoguePages.MIN_PIECE:
			continue
		var gap := absf(i - mid)
		if gap < best_gap:
			best_gap = gap
			best = i
	return best


## 모든 글에서 지킬 것: 1~MAX_PAGES쪽 · 끝 자리가 늘어나기만 함 · 마지막 끝 = 길이 · 쪽마다 비지 않음 · 다 펼치면 원문. 쪽 수를 돌려준다.
func _check_text(errs: Array[String], label: String, text: String) -> int:
	var ends := DialoguePages.page_ends(text)
	if ends.is_empty() or ends.size() > DialoguePages.MAX_PAGES:
		errs.append("%s: 쪽 수 %d (기대 1~%d)" % [label, ends.size(), DialoguePages.MAX_PAGES])
		return ends.size()
	_expect(errs, ends[ends.size() - 1] == text.length(), "%s: 마지막 끝 %d (기대 길이 %d)" % [label, ends[ends.size() - 1], text.length()])
	if text.strip_edges() == "":
		return ends.size()
	var prev := 0
	for i in ends.size():
		_expect(errs, ends[i] > prev, "%s: %d쪽의 끝 %d이 앞 쪽 %d 이하" % [label, i + 1, ends[i], prev])
		prev = ends[i]
		var shown := DialoguePages.revealed(text, ends, i + 1)
		_expect(errs, shown.strip_edges() != "", "%s: %d쪽까지 보인 글이 빔" % [label, i + 1])
		_expect(errs, text.begins_with(shown), "%s: %d쪽까지 보인 글이 원문의 앞부분이 아님" % [label, i + 1])
	_expect(errs, DialoguePages.revealed(text, ends, ends.size()) == text, "%s: 다 펼친 글이 원문 그대로가 아님" % label)
	_expect(errs, DialoguePages.revealed(text, ends, ends.size() + 3) == text, "%s: 쪽 수를 넘긴 count가 원문이 아님" % label)
	return ends.size()


## 사연 글 전부: 의뢰 트리 · 시험 의뢰 · 이야기 손님 · 장의 열쇠에 갈래 · 다시 청함 문단을 붙인 글.
func _all_dialogues() -> Array[String]:
	var out: Array[String] = []
	var dirs: Array[String] = ["res://data/commissions", "res://data/trials"]
	for dir_path in dirs:
		for path in _tres_under(dir_path):
			var res: Variant = load(path)
			if res is Commission and (res as Commission).dialogue != "":
				out.append((res as Commission).dialogue)
	for path in _tres_under("res://data/tales"):
		var tale := load(path) as TaleData
		if tale != null and tale.commission != null and tale.commission.dialogue != "":
			out.append(tale.commission.dialogue)
	var schedule := load(SCHEDULE_PATH) as DaySchedule
	if schedule != null:
		for entry in schedule.chapters:
			var chapter := entry as StoryChapter
			var key: TaleData = null
			for tale_entry in schedule.tales:
				var tale := tale_entry as TaleData
				if tale != null and tale.id == chapter.key_tale:
					key = tale
			if key == null or key.commission == null:
				continue
			for branch in chapter.branches:
				out.append(StoryText.compose_dialogue(key.commission.dialogue, branch.paragraph))
			for paragraph in chapter.retry_paragraphs:
				out.append(StoryText.compose_dialogue(key.commission.dialogue, paragraph))
	return out


func _plain(client_name: String, dialogue: String) -> Commission:
	var c := Commission.new()
	c.client_name = client_name
	c.dialogue = dialogue
	c.base_reward = 10
	c.tip_max = 5
	c.haggle_min_stars = 3
	return c


func _day_data(list_of: Array) -> DayData:
	var data := DayData.new()
	var typed: Array[Commission] = []
	for c in list_of:
		typed.append(c as Commission)
	data.commissions = typed
	return data


func _schedule(days: Array) -> DaySchedule:
	var schedule := DaySchedule.new()
	var typed: Array[DayData] = []
	for d in days:
		typed.append(d as DayData)
	schedule.days = typed
	return schedule


func _economy() -> EconomyRules:
	return load(SessionScript.ECONOMY_PATH) as EconomyRules


## GameSession._new_day와 같은 하루(진짜 일정).
func _real_day() -> DayState:
	return DayState.new(_economy(), load(SessionScript.DAY_PATH) as DayData, load(SessionScript.CATALOG_PATH) as UpgradeCatalog,
		load(SessionScript.SCHEDULE_PATH) as DaySchedule, load(SessionScript.REPUTATION_PATH) as ReputationRules)


## 카운터의 손님을 모두 돌려보내 폐점까지 민다.
func _to_closing(day: DayState) -> void:
	var guard := 0
	while day.phase == DayState.Phase.COUNTER and guard < 40:
		day.decline()
		guard += 1


# ================================================================ T601

func t601_page_ends() -> String:
	var errs: Array[String] = []
	var long_text := _long_paragraph()
	var cut := _expected_cut(long_text)
	_expect(errs, long_text.length() == 128 and cut > 0, "[준비] 만든 긴 문단 길이 %d · 기대하는 끊는 자리 %d" % [long_text.length(), cut])

	# 만든 글
	var made: Array = [
		["빈 글", "", 1],
		["짧은 한 문단", "안녕하시오.", 1],
		["짧은 두 문단", "첫 문단이오.\n둘째 문단이오.", 2],
		["140자쯤 한 문단", long_text, 2],
		["경계 없는 긴 문단", "가".repeat(150), 1],
		["앞 조각이 짧은 긴 문단", "가나다. " + "라".repeat(140), 1],
		["끝에 줄바꿈", "문단이오.\n", 1],
		["빈 문단 끼움", "첫째요.\n\n둘째요.", 2],
		["긴 문단 + 짧은 문단", long_text + "\n부탁이오.", 3],
		["긴 문단 둘", long_text + "\n" + long_text, 4],
		["긴 문단 셋(거두기)", long_text + "\n" + long_text + "\n" + long_text, 4],
		["다섯 문단", "가\n나\n다\n라\n마", 4],
	]
	for row: Array in made:
		var pages := _check_text(errs, "[만든 글] %s" % row[0], row[1])
		_expect(errs, pages == int(row[2]), "[만든 글] %s의 쪽 수 %d (기대 %d)" % [row[0], pages, int(row[2])])

	var ends := DialoguePages.page_ends(long_text)
	if ends.size() == 2:
		_expect(errs, ends[0] == cut, "[경계] 끊는 자리 %d (기대 가운데에 가장 가까운 %d)" % [ends[0], cut])
		_expect(errs, long_text[ends[0]] == " " and ".?!…\"”’」』)".contains(long_text[ends[0] - 1]),
			"[경계] 끊는 자리가 문장 부호 뒤 · 빈칸 앞이 아님")
		_expect(errs, ends[0] >= DialoguePages.MIN_PIECE and long_text.length() - ends[0] - 1 >= DialoguePages.MIN_PIECE, "[경계] 두 조각이 MIN_PIECE 미만")
	var trimmed := DialoguePages.page_ends(long_text + "\n" + long_text + "\n" + long_text)
	if trimmed.size() == 4:
		_expect(errs, trimmed[0] == cut and trimmed[1] == long_text.length(), "[거두기] 앞 문단의 나눔이 거둬짐: %s" % str(trimmed))
	var five := DialoguePages.page_ends("가\n나\n다\n라\n마")
	_expect(errs, five.size() == DialoguePages.MAX_PAGES and five[0] == 1, "[다섯 문단] 앞 쪽이 문단 하나씩이 아님: %s" % str(five))

	# 데이터 전체
	var texts := _all_dialogues()
	_expect(errs, texts.size() >= 100, "[데이터] 사연 글이 %d개뿐(기대 100 이상)" % texts.size())
	var counts: Array[int] = [0, 0, 0, 0]
	var presses := 0
	for text in texts:
		var pages := _check_text(errs, "[데이터] %s…" % text.substr(0, 12), text)
		if pages >= 1 and pages <= DialoguePages.MAX_PAGES:
			counts[pages - 1] += 1
			presses += pages - 1
	var mean := float(presses) / float(maxi(texts.size(), 1))
	print("pagestat,%d,%d,%d,%d,%.3f" % [counts[0], counts[1], counts[2], counts[3], mean])
	_expect(errs, mean >= PRESS_MEAN_MIN and mean <= PRESS_MEAN_MAX,
		"[데이터] 평균 넘김 %.3f (기대 %.1f~%.1f, SOFT_MAX %d)" % [mean, PRESS_MEAN_MIN, PRESS_MEAN_MAX, DialoguePages.SOFT_MAX])
	return _result(errs)


# ================================================================ T602

func t602_mode_replies_guard() -> String:
	var errs: Array[String] = []
	var M := DialoguePages.Mode
	# [모드, 현재 씬, 설정의 한 번에, 들음, 쪽 수, 기대]
	var table: Array = [
		[M.PAGED, true, false, false, 1, false],
		[M.PAGED, true, false, false, 0, false],
		[M.FOLLOW, true, false, false, 1, false],
		[M.PAGED, true, false, true, 3, false],
		[M.FOLLOW, true, false, true, 3, false],
		[M.ALL_AT_ONCE, true, false, false, 3, false],
		[M.ALL_AT_ONCE, false, false, false, 3, false],
		[M.PAGED, false, true, false, 3, true],
		[M.PAGED, true, false, false, 3, true],
		[M.FOLLOW, true, false, false, 3, true],
		[M.FOLLOW, false, false, false, 3, false],
		[M.FOLLOW, true, true, false, 3, false],
		[M.FOLLOW, false, true, false, 3, false],
	]
	for row: Array in table:
		var got := DialoguePages.wants_pages(int(row[0]), bool(row[1]), bool(row[2]), bool(row[3]), int(row[4]))
		_expect(errs, got == bool(row[5]), "[wants_pages] %s → %s (기대 %s)" % [str(row.slice(0, 5)), str(got), str(row[5])])

	var replies := DialoguePages.REPLIES
	_expect(errs, replies.size() >= 6 and replies.size() <= 10, "[맞장구] %d개 (기대 6~10)" % replies.size())
	var seen := {}
	for line in replies:
		_expect(errs, line != "" and not seen.has(line), "[맞장구] 빈 줄이거나 겹침: '%s'" % line)
		seen[line] = true
	for base in range(-3, 40):
		for page in range(1, 5):
			var one := DialoguePages.reply_text(base, page)
			_expect(errs, replies.has(one), "[맞장구] seed %d · 쪽 %d의 '%s'가 묶음 밖" % [base, page, one])
			_expect(errs, one == DialoguePages.reply_text(base, page), "[맞장구] 같은 입력에 다른 값")
			_expect(errs, one != DialoguePages.reply_text(base, page + 1), "[맞장구] seed %d · 이웃 쪽 %d · %d가 같음" % [base, page, page + 1])

	var limit := DialoguePages.PAGE_GUARD_MSEC
	_expect(errs, limit == 200, "[보호] PAGE_GUARD_MSEC %d (기대 200)" % limit)
	_expect(errs, DialoguePages.too_soon(1000, 1000), "[보호] 같은 시각이 참이 아님")
	_expect(errs, DialoguePages.too_soon(1000, 1199), "[보호] 199ms가 참이 아님")
	_expect(errs, not DialoguePages.too_soon(1000, 1200), "[보호] 200ms가 거짓이 아님")
	_expect(errs, not DialoguePages.too_soon(1000, 5000), "[보호] 4초가 거짓이 아님")
	return _result(errs)


# ================================================================ T603

func t603_heard_dialogues() -> String:
	var errs: Array[String] = []
	_check_heard_basic(errs)
	_check_pair_day(errs)
	_check_other_day(errs)
	_check_variants(errs)
	_check_restore(errs)
	_check_session(errs)
	return _result(errs)


## ① 새 DayState.
func _check_heard_basic(errs: Array[String]) -> void:
	var day := _real_day()
	var text := day.current_dialogue()
	_expect(errs, text != "", "[①] 진짜 일정의 첫 손님 글이 빔")
	_expect(errs, day.heard_dialogues.is_empty() and not day.dialogue_heard(text), "[①] 새 DayState가 이미 들은 글을 가짐")
	day.mark_dialogue_heard(text)
	_expect(errs, day.dialogue_heard(text), "[①] mark 뒤에도 거짓")
	_expect(errs, not day.dialogue_heard(text + "다"), "[①] 다른 글이 들은 글로 침")
	day.mark_dialogue_heard("")
	_expect(errs, day.heard_dialogues.size() == 1 and not day.dialogue_heard(""), "[①] 빈 글이 사전에 들어감")


## ② 짝 하루: 편을 바꾸면 그 글은 따로다.
func _check_pair_day(errs: Array[String]) -> void:
	var q := _plain("짝", "짝의 사연이오. 두 번째 글이오.")
	var p := _plain("목록", "목록의 사연이오. 첫 번째 글이오.")
	p.partner = q
	var day := DayState.new(_economy(), _day_data([p]), null, null, null)
	var p_text := day.current_dialogue()
	day.mark_dialogue_heard(p_text)
	_expect(errs, day.switch_side(), "[②] 편을 바꾸지 못함")
	_expect(errs, day.current_dialogue() == q.dialogue and not day.dialogue_heard(day.current_dialogue()), "[②] 바꾼 편의 글이 들은 글로 침")
	_expect(errs, day.switch_side() and day.dialogue_heard(day.current_dialogue()), "[②] 돌아온 편의 글이 들은 글이 아님")


## ③ 다른 날 같은 글(실행 수명 — 날을 넘어 산다).
func _check_other_day(errs: Array[String]) -> void:
	var shared := _plain("되풀이", "되풀이 손님의 사연이오. 같은 글이 다시 서오.")
	var other := _plain("새 손님", "새 손님의 사연이오. 처음 듣는 글이오.")
	var day := DayState.new(_economy(), _day_data([shared]), null, _schedule([_day_data([shared]), _day_data([shared]), _day_data([other])]), null)
	var text := day.current_dialogue()
	day.mark_dialogue_heard(text)
	_to_closing(day)
	_expect(errs, day.next_day(), "[③] 폐점에서 다음 날로 넘어가지 못함")
	_expect(errs, day.current_dialogue() == text and day.dialogue_heard(day.current_dialogue()), "[③] 다음 날 같은 글이 들은 글이 아님")
	_to_closing(day)
	_expect(errs, day.next_day(), "[③] 둘째 날 폐점에서 넘어가지 못함")
	_expect(errs, day.current_dialogue() == other.dialogue and not day.dialogue_heard(day.current_dialogue()), "[③] 다른 글이 들은 글로 침")

	# 데이터: 꼬리 판에서 같은 의뢰가 두 날에 서는 것 하나가 날마다 같은 글이다.
	var schedule := load(SCHEDULE_PATH) as DaySchedule
	var found: Commission = null
	var seen := {}
	for entry in schedule.days:
		var data := entry as DayData
		if data == null or found != null:
			continue
		for c in data.commissions:
			if c == null or c.dialogue == "":
				continue
			if seen.has(c) and seen[c] != data:
				found = c
				break
			seen[c] = data
	_expect(errs, found != null, "[③ 데이터] 일정에서 같은 의뢰가 두 날에 서는 것이 없음(꼬리 판)")
	if found != null:
		var copy := found.duplicate() as Commission
		copy.requires_flags = PackedStringArray()
		copy.excluded_flags = PackedStringArray()
		var tail := DayState.new(_economy(), _day_data([copy]), null, _schedule([_day_data([copy]), _day_data([copy])]), null)
		var first_text := tail.current_dialogue()
		tail.mark_dialogue_heard(first_text)
		_to_closing(tail)
		_expect(errs, tail.next_day() and tail.current_dialogue() == first_text and first_text == found.dialogue and tail.dialogue_heard(first_text),
			"[③ 데이터] %s의 글이 두 날 사이에 달라지거나 들음이 끊김" % found.client_name)


## ④ 사본(S1)은 글이 달라 들은 글이 아니다.
func _check_variants(errs: Array[String]) -> void:
	for pair: Array in VARIANT_PAIRS:
		var base := load(VARIANT_DIR + String(pair[0])) as Commission
		var copy := load(VARIANT_DIR + String(pair[1])) as Commission
		if base == null or copy == null:
			errs.append("[④] %s · %s를 못 읽음" % [pair[0], pair[1]])
			continue
		_expect(errs, base.dialogue != copy.dialogue, "[④] %s와 사본의 글이 같음" % pair[0])
		var day := DayState.new(_economy(), _day_data([base]), null, null, null)
		day.mark_dialogue_heard(base.dialogue)
		_expect(errs, day.dialogue_heard(base.dialogue) and not day.dialogue_heard(copy.dialogue), "[④] %s의 사본 글이 들은 글로 침" % pair[0])


## ⑤ restore는 들음을 건드리지 않고 저장 사전에도 새 키가 없다.
func _check_restore(errs: Array[String]) -> void:
	var day := _real_day()
	day.mark_dialogue_heard(day.current_dialogue())
	var saved := day.saved_state()
	_expect(errs, not saved.is_empty(), "[⑤] 아침의 saved_state가 빔")
	for key in saved.keys():
		_expect(errs, not String(key).contains("heard"), "[⑤] 저장 사전에 새 키 '%s'" % str(key))
	var back := _real_day()
	_expect(errs, back.restore(saved), "[⑤] restore가 거짓")
	_expect(errs, back.heard_dialogues.is_empty(), "[⑤] restore가 들은 글을 되살림(저장 0줄이어야 함)")


## ⑥ 세션: 이어하기는 남고 새로 시작하면 비운다(결정 6013).
func _check_session(errs: Array[String]) -> void:
	Store.erase(TEST_SAVE_PATH)
	var session: Node = SessionScript.new()
	_made.append(session)
	session.set("save_path", TEST_SAVE_PATH)
	session.call("start_day_play")
	var first := session.get("day") as DayState
	if first == null:
		errs.append("[⑥] start_day_play 뒤에 하루가 없음")
		return
	var text := first.current_dialogue()
	_expect(errs, text != "" and not first.dialogue_heard(text), "[⑥] 새로 시작한 하루가 이미 들은 글을 가짐")
	first.mark_dialogue_heard(text)
	session.call("end_day_play")
	_expect(errs, bool(session.call("continue_day_play")), "[⑥] 이어하기가 거짓")
	var resumed := session.get("day") as DayState
	_expect(errs, resumed != null and resumed != first and resumed.dialogue_heard(text), "[⑥] 이어한 새 하루가 들은 글을 못 받음")
	session.call("start_day_play")
	var fresh := session.get("day") as DayState
	_expect(errs, fresh != null and not fresh.dialogue_heard(text), "[⑥] 새로 시작했는데 들은 글이 남음")
	Store.erase(TEST_SAVE_PATH)


# ================================================================ T604

func _make_settings(path: String) -> Node:
	var settings: Node = SettingsScript.new()
	settings.path = path
	_tree.root.add_child(settings)
	_made.append(settings)
	return settings


func t604_reading_setting() -> String:
	var errs: Array[String] = []
	# clean_reading
	var key := "dialogue_all_at_once"
	_expect(errs, SettingsScript.clean_reading(null) == {key: false}, "[가] 없음이 {false}가 아님: %s" % str(SettingsScript.clean_reading(null)))
	_expect(errs, SettingsScript.clean_reading("켬") == {key: false} and SettingsScript.clean_reading(3) == {key: false}, "[가] 글 · 수가 false가 아님")
	_expect(errs, SettingsScript.clean_reading({key: "yes"})[key] == false and SettingsScript.clean_reading({key: 1})[key] == false, "[가] bool이 아닌 칸이 false가 아님")
	var kept := SettingsScript.clean_reading({key: true, "later": 7})
	_expect(errs, kept[key] == true and kept.get("later") == 7, "[가] 참과 모르는 칸이 남지 않음: %s" % str(kept))
	_expect(errs, SettingsScript.normalize({}).has("reading") and SettingsScript.normalize({"audio": 5})["reading"][key] == false, "[가] normalize가 reading 칸을 못 채움")

	# 쓰기 · 분리
	Store.erase(TEST_SETTINGS_PATH)
	Store.write(TEST_SETTINGS_PATH, {"version": 1, "audio": {"volume": 50, "muted": false}})
	var s := _make_settings(TEST_SETTINGS_PATH)
	_expect(errs, not s.dialogue_all_at_once, "[나] 처음 값이 false(쪽으로 듣는다)가 아님")
	s.set_volume(60)
	s.save()
	_expect(errs, not Store.read(TEST_SETTINGS_PATH).has("reading"), "[나] 음량만 바꾼 파일에 reading이 적힘")
	var seen: Array[String] = []
	s.changed.connect(func(group: StringName, field: StringName) -> void: seen.append("%s:%s" % [group, field]))
	_expect(errs, not s.set_dialogue_all_at_once(false) and seen.is_empty(), "[나] 같은 값이 바뀜으로 셈 · 신호가 나감")
	_expect(errs, s.set_dialogue_all_at_once(true) and s.dialogue_all_at_once, "[나] true로 바꾸지 못함")
	_expect(errs, seen.size() == 1 and seen[0] == "reading:dialogue_all_at_once", "[나] 신호 %s (기대 reading:dialogue_all_at_once 한 번)" % str(seen))
	_expect(errs, not s.set_dialogue_all_at_once(true) and seen.size() == 1, "[나] 같은 값을 다시 넣었는데 바뀜 · 신호")
	_expect(errs, s.save(), "[나] 저장이 거짓")
	var written := Store.read(TEST_SETTINGS_PATH)
	var reading_section: Variant = written.get("reading")
	_expect(errs, reading_section is Dictionary and (reading_section as Dictionary).get(key) == true, "[나] 파일의 reading이 %s" % str(reading_section))
	_expect(errs, int((written.get("audio", {}) as Dictionary).get("volume", -1)) == 60, "[나] 음량이 함께 적히지 않음")
	var back := _make_settings(TEST_SETTINGS_PATH)
	_expect(errs, back.dialogue_all_at_once, "[나] 다시 읽은 값이 true가 아님")
	_expect(errs, back.set_dialogue_all_at_once(false), "[나] 다시 읽은 설정을 false로 바꾸지 못함")
	back.save()
	var again := _make_settings(TEST_SETTINGS_PATH)
	_expect(errs, not again.dialogue_all_at_once and Store.read(TEST_SETTINGS_PATH).has("reading"), "[나] false로 적은 읽기가 되살아나지 않거나 파일에서 사라짐")

	# 파일이 없는 새 인스턴스와 깨진 칸
	Store.erase(TEST_SETTINGS_PATH)
	_expect(errs, not _make_settings(TEST_SETTINGS_PATH).dialogue_all_at_once, "[다] 파일 없는 설정의 처음 값이 false가 아님")
	Store.write(TEST_SETTINGS_PATH, {"version": 1, "reading": {key: "참"}})
	_expect(errs, not _make_settings(TEST_SETTINGS_PATH).dialogue_all_at_once, "[다] 못 읽는 값이 false가 아님")

	# detach_for_run
	# 트리에 붙이지 않는다(_ready가 빈 경로를 플레이어의 설정 파일로 채우지 않게).
	var runner: Node = SettingsScript.new()
	_made.append(runner)
	runner.detach_for_run()
	_expect(errs, runner.dialogue_all_at_once and runner.path == "", "[라] detach_for_run 뒤 한 번에 보기가 아님")
	var autoload := _tree.root.get_node_or_null(^"Settings")
	if autoload == null:
		print("T604: 자동 로드 Settings가 없어 [마]를 건너뜀")
	else:
		_expect(errs, bool(autoload.get("dialogue_all_at_once")), "[마] 러너의 자동 로드 Settings가 detach_for_run을 안 부름(값 거짓)")
	return _result(errs)
