extends RefCounted
## T601~T604: 카운터 사연의 쪽 나눔(계획 U01 C1) — 쪽 나눔 · 데이터 / 모드 · 맞장구 · 보호 / 들은 사연 / 설정 모델.
## 화면은 C2의 몫이다(T605~). 파일은 TEST_SETTINGS_PATH · TEST_SAVE_PATH만 쓰고 끝에 지운다.

const Controls := preload("res://scripts/controls.gd")
const Counter := preload("res://scripts/commission/counter.gd")
const SessionScript := preload("res://scripts/game_session.gd")
const SettingsScript := preload("res://scripts/settings.gd")
const Store := preload("res://scripts/save_store.gd")

const TEST_SETTINGS_PATH := "user://bravi_test_settings_U01.json"
const TEST_SAVE_PATH := "user://bravi_test_save_U01.json"
const SCHEDULE_PATH := "res://data/day_schedule.tres"
const FEATHER_PATH := "res://data/commissions/feather_cut.tres"
const USURER_PATH := "res://data/commissions/variants/first_blood_usurer.tres"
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
		{"id": "T605", "name": "카운터 쪽 넘김: 숨김 · 넘김 · 다 펼침 · 들음 · 입력 · 짝 · 설정 신호", "fn": t605_counter_flow},
		{"id": "T606", "name": "카운터 쪽 넘김의 자리 · 넘침 · 글자", "fn": t606_counter_layout},
		{"id": "T607", "name": "설정 화면의 읽기 탭", "fn": t607_reading_tab},
		{"id": "T608", "name": "말풍선 크기 고르기(순수): 줄 수 어림 · 작은 풍선에 드는가", "fn": t608_bubble_choice},
		{"id": "T609", "name": "말풍선 크기와 자리: 고정 · 펼침 · 데이터 훑기 · 재기", "fn": t609_bubble_size},
		{"id": "T610", "name": "쪽 글과 다시 듣기: 쪽 글 · 끝 꼴 · 처음부터 다시 · 설정 · 첫 흐름", "fn": t610_page_replay},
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


## 모든 글에서 지킬 것: 1~MAX_PAGES쪽 · 끝 자리가 늘어나기만 함 · 마지막 끝 = 길이 · 쪽마다 비지 않음 · 쪽 글을 이으면 원문을 빠짐없이 덮음. 쪽 수를 돌려준다.
func _check_text(errs: Array[String], label: String, text: String) -> int:
	var ends := DialoguePages.page_ends(text)
	if ends.is_empty() or ends.size() > DialoguePages.MAX_PAGES:
		errs.append("%s: 쪽 수 %d (기대 1~%d)" % [label, ends.size(), DialoguePages.MAX_PAGES])
		return ends.size()
	_expect(errs, ends[ends.size() - 1] == text.length(), "%s: 마지막 끝 %d (기대 길이 %d)" % [label, ends[ends.size() - 1], text.length()])
	if text.strip_edges() == "":
		return ends.size()
	var prev := 0
	var cursor := 0
	var joined := ""
	for i in ends.size():
		_expect(errs, ends[i] > prev, "%s: %d쪽의 끝 %d이 앞 쪽 %d 이하" % [label, i + 1, ends[i], prev])
		prev = ends[i]
		var page := DialoguePages.page_text(text, ends, i + 1)
		_expect(errs, page.strip_edges() != "", "%s: %d쪽의 글이 빔" % [label, i + 1])
		var at := text.find(page, cursor)
		_expect(errs, at >= cursor, "%s: %d쪽의 글이 앞 쪽 뒤의 원문에 없음" % [label, i + 1])
		if at >= cursor:
			cursor = at + page.length()
		joined += page
	_expect(errs, _squash(text) == _squash(joined), "%s: 쪽 글을 이은 것이 원문을 빠짐없이 덮지 않음" % label)
	return ends.size()


## 빈칸 · 전각 빈칸 · 줄바꿈 · 탭을 지운 글.
func _squash(s: String) -> String:
	return s.replace(" ", "").replace("　", "").replace("\n", "").replace("\t", "").replace("\r", "")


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
	s.set_channel(&"master", 60)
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
	_expect(errs, int((written.get("audio", {}) as Dictionary).get("master", -1)) == 60, "[나] 음량이 함께 적히지 않음")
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


# ================================================================ T605~T607 도우미

## 프레임이 안 도는 테스트에서는 자동 줄바꿈 라벨의 최소 높이가 폭 0일 때의 값으로 남는다 — 폭이 정해진 뒤 다시 재게 한다.
func _layout_now(node: Node) -> void:
	_sort_now(node)
	_rewrap_labels(node)
	_resettle_bubble(node)
	_sort_now(node)


## 게임에서는 _set_bubble_height의 set_deferred가 하는 일 — 낡은 최소 높이에 밀린 판을 제 크기로 되돌린다.
func _resettle_bubble(node: Node) -> void:
	var dialogue := node.find_child("Dialogue", true, false) as Control
	if dialogue == null:
		return
	var panel := dialogue.get_parent().get_parent().get_parent() as Control
	if panel != null and panel.custom_minimum_size.y > 0.0:
		panel.size = panel.custom_minimum_size


func _sort_now(node: Node) -> void:
	if node is Container:
		node.notification(Container.NOTIFICATION_SORT_CHILDREN)
	for child in node.get_children():
		_sort_now(child)


func _rewrap_labels(node: Node) -> void:
	var label := node as Label
	if label != null and label.autowrap_mode != TextServer.AUTOWRAP_OFF:
		label.update_minimum_size()
	for child in node.get_children():
		_rewrap_labels(child)


## 쪽이 셋이 되는 사연: 128자 문단(둘로 갈림) + 짧은 문단.
func _three_page_text() -> String:
	return _long_paragraph() + "\n" + "부탁은 이렇소. 조용히 끝내 주시오."


## 진짜 의뢰의 복제에 글을 입힌다(로드한 자원은 고치지 않는다).
func _memory_commission(client_name: String, dialogue: String, base_path := FEATHER_PATH) -> Commission:
	var c := (load(base_path) as Commission).duplicate() as Commission
	c.client_name = client_name
	c.dialogue = dialogue
	return c


func _counter_day(list_of: Array) -> DayState:
	var data := _day_data(list_of)
	return DayState.new(_economy(), data, load(SessionScript.CATALOG_PATH) as UpgradeCatalog, null, load(SessionScript.REPUTATION_PATH) as ReputationRules)


## 쪽이 서야 하는 칸은 이 도우미로 짓는다: 들음 표시를 먼저 비워 앞 칸의 표시가 새지 않게 한다(결정 6014).
func _fresh_paged(day: DayState, mode := DialoguePages.Mode.PAGED) -> Control:
	day.heard_dialogues.clear()
	return _spawn_counter(day, mode)


func _spawn_counter(day: DayState, mode: int) -> Control:
	var screen := (load(SessionScript.COUNTER_PATH) as PackedScene).instantiate() as Control
	screen.set("day", day)
	screen.set("page_mode", mode)
	_tree.root.add_child(screen)
	_made.append(screen)
	return screen


func _drop(screen: Control) -> void:
	_made.erase(screen)
	if is_instance_valid(screen):
		screen.free()


## 이름이 자동으로 붙은 노드는 이름을 빼고 클래스 · 보임 · 글만 적는다. Page로 시작하는 쪽 노드는 뺀다.
func _dump(screen: Control) -> Array[String]:
	var out: Array[String] = []
	for node in screen.find_children("*", "", true, false):
		var node_name := String(node.name)
		if node_name.begins_with("Page"):
			continue
		var visible_now := false
		var text := ""
		if node is CanvasItem:
			visible_now = (node as CanvasItem).is_visible_in_tree()
		if node is Label or node is Button:
			text = String(node.get("text"))
		out.append("%s|%s|%s|%s" % [node.get_class(), "" if node_name.begins_with("@") else node_name, visible_now, text])
	return out


func _has_page_nodes(screen: Control) -> bool:
	return screen.find_child("PageNext", true, false) != null or screen.find_child("PageAll", true, false) != null or screen.find_child("PageMark", true, false) != null


func _label_text(screen: Control, node_name: String) -> String:
	var label := screen.find_child(node_name, true, false) as Label
	return label.text if label != null else "(없음)"


func _shown(screen: Control, node_name: String) -> bool:
	var node := screen.find_child(node_name, true, false) as CanvasItem
	return node != null and node.is_visible_in_tree()


func _press_action(screen: Control, action: StringName) -> void:
	var press := InputEventAction.new()
	press.action = action
	press.pressed = true
	screen.call("_unhandled_input", press)


func _click(screen: Control, button: MouseButton) -> void:
	var press := InputEventMouseButton.new()
	press.button_index = button
	press.pressed = true
	screen.call("_on_bubble_input", press)


## 이 글의 의뢰 트리(정렬) 가운데 쪽이 want개인 첫 것(want가 0이면 사연이 가장 긴 것 — ui_shots와 같은 고르기).
func _pick_commission(want: int) -> Commission:
	var paths := _tres_under("res://data/commissions")
	paths.sort()
	var best: Commission = null
	var best_len := -1
	for path in paths:
		var c := load(path) as Commission
		if c == null:
			continue
		if want > 0 and DialoguePages.page_ends(c.dialogue).size() == want:
			return c
		if want == 0 and c.dialogue.length() > best_len:
			best_len = c.dialogue.length()
			best = c
	return best


# ================================================================ T605

func t605_counter_flow() -> String:
	var errs: Array[String] = []
	var text := _three_page_text()
	var ends := DialoguePages.page_ends(text)
	_expect(errs, ends.size() == 3, "[준비] 만든 사연이 3쪽이 아님: %d" % ends.size())
	var main := _memory_commission("쪽 손님", text)
	var other := _memory_commission("다음 손님", "다음 손님의 사연이오. 짧은 글이오.", USURER_PATH)
	var day := _counter_day([main, other])

	# ① 한 번에 보이는 길(FOLLOW는 현재 씬이 아니라 · ALL_AT_ONCE): 같은 꼴, 쪽 노드 없음, 표시 없음
	var follow := _fresh_paged(day, DialoguePages.Mode.FOLLOW)
	var follow_dump := _dump(follow)
	_expect(errs, not _has_page_nodes(follow) and day.heard_dialogues.is_empty(), "[①] FOLLOW 카운터에 쪽 노드 · 표시가 있음")
	var all_at_once := _fresh_paged(day, DialoguePages.Mode.ALL_AT_ONCE)
	_expect(errs, _dump(all_at_once) == follow_dump, "[①] ALL_AT_ONCE의 자손이 FOLLOW와 다름")
	_expect(errs, not _has_page_nodes(all_at_once) and day.heard_dialogues.is_empty(), "[①] ALL_AT_ONCE 카운터에 쪽 노드 · 표시가 있음")
	_expect(errs, _label_text(follow, "Dialogue") == text and not bool(follow.call("is_paging")), "[①] 한 번에 보인 글이 원문이 아님")
	_drop(follow)
	_drop(all_at_once)

	# ② PAGED: 첫 쪽
	var screen := _fresh_paged(day)
	_expect(errs, bool(screen.call("is_paging")) and int(screen.call("page_count")) == 3 and int(screen.get("shown_pages")) == 1, "[②] 쪽 상태가 1/3이 아님")
	_expect(errs, _label_text(screen, "Dialogue") == DialoguePages.page_text(text, ends, 1), "[②] 첫 쪽 글이 page_text(1)이 아님")
	for hidden in ["Proceed", "Decline", "PayLine"]:
		_expect(errs, not _shown(screen, hidden), "[②] 쪽을 듣는 중인데 %s가 보임" % hidden)
	var condition_text := "\n".join(main.describe())
	var condition_hidden := false
	for label in screen.find_children("*", "Label", true, false):
		if (label as Label).text == condition_text and not (label as Label).is_visible_in_tree():
			condition_hidden = true
	_expect(errs, condition_hidden, "[②] 조건 글이 안 숨음")
	_expect(errs, _shown(screen, "Quit") and _shown(screen, "Client") and _shown(screen, "Header"), "[②] Quit · Client · Header가 숨음")
	_expect(errs, _label_text(screen, "PageMark") == "1/3", "[②] PageMark '%s'" % _label_text(screen, "PageMark"))
	var next_button := screen.find_child("PageNext", true, false) as Button
	var all_button := screen.find_child("PageAll", true, false) as Button
	_expect(errs, next_button != null and all_button != null, "[②] PageNext · PageAll이 없음")
	if next_button == null or all_button == null:
		return _result(errs)
	_expect(errs, DialoguePages.REPLIES.has(next_button.text), "[②] PageNext 글 '%s'가 REPLIES에 없음" % next_button.text)
	_expect(errs, next_button.focus_mode == Control.FOCUS_NONE and all_button.focus_mode == Control.FOCUS_NONE, "[②] 쪽 버튼이 포커스를 받음")

	# ③ 한 쪽 넘김: 듣다 만 사연은 표시를 남기지 않는다
	var first_reply := next_button.text
	screen.call("next_page")
	_expect(errs, _label_text(screen, "PageMark") == "2/3" and _label_text(screen, "Dialogue") == DialoguePages.page_text(text, ends, 2), "[③] 2쪽의 표시 · 글이 다름")
	_expect(errs, next_button.text != first_reply and DialoguePages.REPLIES.has(next_button.text), "[③] 맞장구가 바뀌지 않음")
	_expect(errs, not day.dialogue_heard(text), "[③] 듣다 만 사연이 들은 글로 남음")
	_drop(screen)
	screen = _spawn_counter(day, DialoguePages.Mode.PAGED)
	_expect(errs, _label_text(screen, "PageMark") == "1/3", "[③] 같은 하루로 다시 지으니 1/3부터가 아님")
	screen.call("next_page")

	# ④ 마지막 쪽(끝 꼴): 그 쪽의 글만 · 쪽 노드 없음 · 처음부터 다시 · 주문서 · 들음
	screen.call("next_page")
	_expect(errs, not bool(screen.call("is_paging")) and _label_text(screen, "Dialogue") == DialoguePages.page_text(text, ends, 3), "[④] 마지막 쪽에서 그 쪽의 글이 아니거나 쪽 상태가 남음")
	_expect(errs, not _has_page_nodes(screen), "[④] 끝 꼴에도 쪽 노드가 있음")
	_expect(errs, _shown(screen, "PageReplay") and _shown(screen, "Proceed") and _shown(screen, "Decline") and _shown(screen, "PayLine"), "[④] 끝 꼴에 처음부터 다시 · 맡는다 · 돌려보낸다 · 보수 줄이 안 보임")
	var end_condition_shown := false
	for label in screen.find_children("*", "Label", true, false):
		if (label as Label).text == condition_text and (label as Label).is_visible_in_tree():
			end_condition_shown = true
	_expect(errs, end_condition_shown, "[④] 끝 꼴에 조건 글이 안 보임")
	_expect(errs, day.dialogue_heard(text) and int(screen.get("shown_pages")) == 3, "[④] 들음 · shown_pages가 아님")
	_check_end_form_box(errs, screen, "[④]")
	_drop(screen)

	# ⑤ 1쪽에서 바로 펼침
	screen = _fresh_paged(day)
	screen.call("reveal_all")
	_expect(errs, _dump(screen) == follow_dump and not _has_page_nodes(screen) and day.dialogue_heard(text), "[⑤] reveal_all의 꼴 · 들음이 ④와 다름")
	screen.call("reveal_all")
	_expect(errs, _dump(screen) == follow_dump, "[⑤] 쪽이 없는 카운터의 reveal_all이 무언가를 바꿈")
	_drop(screen)

	# ⑥ 들은 사연: 같은 하루 · 다른 객체의 같은 글은 펼침, 글이 다르면 쪽
	screen = _spawn_counter(day, DialoguePages.Mode.PAGED)
	_expect(errs, not bool(screen.call("is_paging")) and _label_text(screen, "Dialogue") == text, "[⑥] 들은 사연이 쪽으로 섬")
	_expect(errs, screen.find_child("PageReplay", true, false) == null, "[⑥] 들은 사연에 처음부터 다시가 섬")
	_drop(screen)
	var twin := _memory_commission("쌍둥이", text)
	var twin_day := _counter_day([twin, other])
	twin_day.heard_dialogues = day.heard_dialogues
	screen = _spawn_counter(twin_day, DialoguePages.Mode.PAGED)
	_expect(errs, not bool(screen.call("is_paging")), "[⑥] 같은 글의 다른 의뢰 객체가 쪽으로 섬(글 키가 아님)")
	_drop(screen)
	var changed := _memory_commission("바뀐 손님", text.replace("부탁은", "부탁이"))
	var changed_day := _counter_day([changed, other])
	changed_day.heard_dialogues = day.heard_dialogues
	screen = _spawn_counter(changed_day, DialoguePages.Mode.PAGED)
	_expect(errs, bool(screen.call("is_paging")), "[⑥] 글이 다른 의뢰가 다 펼쳐짐")
	_drop(screen)

	# ⑦ 입력
	screen = _fresh_paged(day)
	_click(screen, MOUSE_BUTTON_RIGHT)
	_expect(errs, int(screen.get("shown_pages")) == 1, "[⑦] 오른쪽 클릭이 넘김")
	_click(screen, MOUSE_BUTTON_LEFT)
	_expect(errs, int(screen.get("shown_pages")) == 2, "[⑦] 왼쪽 클릭이 한 쪽을 넘기지 못함")
	_press_action(screen, &"ui_accept")
	_expect(errs, int(screen.get("shown_pages")) == 2, "[⑦] 보호 시간 안의 두 번째가 넘김")
	var echo := InputEventKey.new()
	echo.keycode = KEY_ENTER
	echo.pressed = true
	echo.echo = true
	screen.set("_last_page_msec", -100000)
	screen.call("_unhandled_input", echo)
	_expect(errs, int(screen.get("shown_pages")) == 2, "[⑦] 메아리가 넘김")
	var pause_stand_in := Control.new()
	pause_stand_in.name = "PauseMenu"
	screen.add_child(pause_stand_in)
	_press_action(screen, &"ui_accept")
	_expect(errs, int(screen.get("shown_pages")) == 2, "[⑦] 멈춤 메뉴가 열린 동안 Space가 넘김")
	screen.remove_child(pause_stand_in)
	pause_stand_in.free()
	_press_action(screen, &"ui_accept")
	_expect(errs, int(screen.get("shown_pages")) == 3 and not bool(screen.call("is_paging")), "[⑦] 멈춤 메뉴를 닫은 뒤 Space가 넘기지 못함")
	_drop(screen)

	# ⑧ 짝 하루: 쪽 중엔 편 바꾸기가 숨는다
	var partner := _memory_commission("짝 손님", "짝의 사연이오. 이쪽도 짧은 글이오.", USURER_PATH)
	var pair_main := _memory_commission("목록 손님", text)
	pair_main.partner = partner
	var pair_day := _counter_day([pair_main])
	screen = _fresh_paged(pair_day)
	_expect(errs, screen.find_child("SwitchSide", true, false) != null and not _shown(screen, "SwitchSide"), "[⑧] 쪽 중에 SwitchSide가 보이거나 없음")
	screen.call("reveal_all")
	_expect(errs, _shown(screen, "SwitchSide"), "[⑧] 펼친 뒤에도 SwitchSide가 숨음")
	_drop(screen)

	# ⑨ 듣는 중에 설정으로 한 번에 보기로 바꾸면 펼친다
	var autoload := _tree.root.get_node_or_null(^"Settings")
	if autoload == null:
		print("T605: 자동 로드 Settings가 없어 [⑨]를 건너뜀")
	else:
		autoload.set("dialogue_all_at_once", false)
		screen = _fresh_paged(day)
		_expect(errs, bool(screen.call("is_paging")), "[⑨] 설정이 거짓인데 쪽이 안 섬")
		_expect(errs, bool(autoload.call("set_dialogue_all_at_once", true)), "[⑨] 설정을 참으로 바꾸지 못함")
		_expect(errs, not bool(screen.call("is_paging")) and _label_text(screen, "Dialogue") == text, "[⑨] 설정을 바꿨는데 펼쳐지지 않음")
		autoload.set("dialogue_all_at_once", true)
		_drop(screen)
	return _result(errs)


# ================================================================ T606

func t606_counter_layout() -> String:
	var errs: Array[String] = []
	var pages_commission := _pick_commission(3)
	var longest := _pick_commission(0)
	_expect(errs, pages_commission != null, "[자료] 쪽이 셋인 의뢰가 없음(찍기의 counter-pages-first)")
	_expect(errs, longest != null and DialoguePages.page_ends(longest.dialogue).size() >= 2, "[자료] 가장 긴 사연이 쪽으로 나뉘지 않음")
	if longest == null:
		return _result(errs)
	var other := _memory_commission("다음 손님", "다음 손님의 사연이오. 짧은 글이오.", USURER_PATH)
	var day := _counter_day([longest, other])
	var screen := _fresh_paged(day)
	for _step in int(screen.call("page_count")) - 2:
		screen.call("next_page")
	_layout_now(screen)
	_layout_now(screen)
	var dialogue := screen.find_child("Dialogue", true, false) as Label
	var next_button := screen.find_child("PageNext", true, false) as Button
	var all_button := screen.find_child("PageAll", true, false) as Button
	var mark := screen.find_child("PageMark", true, false) as Label
	var proceed := screen.find_child("Proceed", true, false) as Control
	if dialogue == null or next_button == null or all_button == null or mark == null or proceed == null:
		errs.append("[자리] 노드가 없음")
		return _result(errs)
	var font := dialogue.get_theme_font("font")
	var measured := font.get_multiline_string_size(dialogue.text, HORIZONTAL_ALIGNMENT_LEFT, 786.0, 20).y
	var top := dialogue.get_global_rect().position.y
	var bottom := maxf(dialogue.get_global_rect().end.y, top + measured)
	var next_rect := next_button.get_global_rect()
	_expect(errs, bottom + 8.0 <= next_rect.position.y, "[자리] 가장 긴 사연(%s)의 마지막 앞 쪽 글 바닥 %.0f가 PageNext 위 %.0f에 닿음" % [longest.client_name, bottom, next_rect.position.y])
	var inner := (dialogue.get_parent().get_parent().get_parent() as Control).get_global_rect().grow_individual(-22, -16, -22, -16)
	var rects := {"PageNext": next_rect, "PageAll": all_button.get_global_rect(), "PageMark": mark.get_global_rect()}
	for key in rects:
		_expect(errs, inner.encloses(rects[key]), "[자리] %s %s가 말풍선 안쪽 %s 밖" % [key, str(rects[key]), str(inner)])
	_expect(errs, not next_rect.intersects(rects["PageAll"]) and not next_rect.intersects(rects["PageMark"]) and not rects["PageAll"].intersects(rects["PageMark"]), "[자리] 쪽 노드끼리 겹침")
	_expect(errs, not next_rect.intersects(proceed.get_global_rect()), "[자리] PageNext가 Proceed와 겹침")
	# 글: 폭 · 글꼴의 글자
	var button_font := next_button.get_theme_font("font")
	for reply in DialoguePages.REPLIES:
		_expect(errs, button_font.get_string_size(reply, HORIZONTAL_ALIGNMENT_LEFT, -1, 20).x <= next_rect.size.x - 24.0, "[글] 맞장구 '%s'가 버튼 폭 − 24를 넘음" % reply)
	var all_font := all_button.get_theme_font("font")
	_expect(errs, all_font.get_string_size(all_button.text, HORIZONTAL_ALIGNMENT_LEFT, -1, 16).x <= all_button.get_global_rect().size.x - 24.0, "[글] '다 듣는다'가 버튼 폭 − 24를 넘음")
	var missing := {}
	var new_texts: Array[String] = [all_button.text, "0123456789/"]
	new_texts.append_array(DialoguePages.REPLIES)
	for new_text in new_texts:
		for i in new_text.length():
			var code := new_text.unicode_at(i)
			if code > 32 and not button_font.has_char(code):
				missing[String.chr(code)] = true
	_expect(errs, missing.is_empty(), "[글] 글꼴에 없는 글자: %s" % " ".join(PackedStringArray(missing.keys())))
	# 끝 꼴: 처음부터 다시의 자리 · 글 · 머리 글과의 폭
	screen.call("next_page")
	_layout_now(screen)
	_layout_now(screen)
	var replay := screen.find_child("PageReplay", true, false) as Button
	if replay == null:
		errs.append("[끝 꼴] PageReplay가 없음")
		_drop(screen)
		return _result(errs)
	var replay_rect := replay.get_global_rect()
	var end_inner := (dialogue.get_parent().get_parent().get_parent() as Control).get_global_rect().grow_individual(-22, -16, -22, -16)
	_expect(errs, end_inner.encloses(replay_rect), "[끝 꼴] PageReplay %s가 말풍선 안쪽 %s 밖" % [str(replay_rect), str(end_inner)])
	_expect(errs, not replay_rect.intersects(dialogue.get_global_rect()), "[끝 꼴] PageReplay가 Dialogue와 겹침")
	for other_name in ["Proceed", "Decline", "Haggle", "SwitchSide"]:
		var other_node := screen.find_child(other_name, true, false) as Control
		if other_node != null and other_node.is_visible_in_tree():
			_expect(errs, not replay_rect.intersects(other_node.get_global_rect()), "[끝 꼴] PageReplay가 %s와 겹침" % other_name)
	var replay_font := replay.get_theme_font("font")
	_expect(errs, replay_font.get_string_size(replay.text, HORIZONTAL_ALIGNMENT_LEFT, -1, 16).x <= replay_rect.size.x - 24.0, "[끝 꼴] '%s'가 버튼 폭 − 24를 넘음" % replay.text)
	for i in replay.text.length():
		var code := replay.text.unicode_at(i)
		_expect(errs, code <= 32 or replay_font.has_char(code), "[끝 꼴] 글꼴에 없는 글자: %s" % String.chr(code))
	var longest_name := ""
	for path in _tres_under("res://data/commissions"):
		var c := load(path) as Commission
		if c != null and c.client_name.length() > longest_name.length():
			longest_name = c.client_name
	var tale_tag_longest: String = Counter.TALE_TAG_PUT_OFF
	for tag: String in [Counter.TALE_TAG_RETURNED, Counter.TALE_TAG_PUT_OFF, Counter.TALE_TAG_LAST_DAY]:
		if tag.length() > tale_tag_longest.length():
			tale_tag_longest = tag
	var head_a := longest_name + StoryText.CHAPTER_TAG_FMT % "3막 10장" + StoryText.RETRY_TAG
	var head_b := longest_name + tale_tag_longest
	var head_w := maxf(replay_font.get_string_size(head_a, HORIZONTAL_ALIGNMENT_LEFT, -1, 20).x, replay_font.get_string_size(head_b, HORIZONTAL_ALIGNMENT_LEFT, -1, 20).x)
	_expect(errs, head_w + 432.0 + 12.0 <= replay_rect.position.x, "[끝 꼴] 가장 긴 머리 글(%s)의 끝 %.0f가 PageReplay 왼쪽 %.0f에 닿음" % [longest_name, head_w + 432.0, replay_rect.position.x])
	_drop(screen)
	return _result(errs)


# ================================================================ T608 · T609 (계획 U01b)

func _long_bubble_text() -> String:
	return _long_paragraph() + "\n" + _long_paragraph() + "\n" + "짧은 끝 문단이오."


func t608_bubble_choice() -> String:
	var errs: Array[String] = []
	_expect(errs, DialoguePages.estimated_lines("가".repeat(38)) == 1, "[어림] 38자가 한 줄이 아님")
	_expect(errs, DialoguePages.estimated_lines("가".repeat(39)) == 2, "[어림] 39자가 두 줄이 아님")
	_expect(errs, DialoguePages.estimated_lines("가\n나") == 2, "[어림] 두 문단이 두 줄이 아님")
	_expect(errs, DialoguePages.estimated_lines("") == 1, "[어림] 빈 글이 한 줄이 아님")
	var one_page := PackedInt32Array([10])
	_expect(errs, not DialoguePages.fits_small_bubble("가".repeat(10), one_page), "[고르기] 쪽 하나가 작은 풍선에 듦")
	var three := _three_page_text()
	_expect(errs, DialoguePages.page_ends(three).size() == 3, "[고르기] 셋 쪽 글이 쪽 셋이 아님")
	_expect(errs, DialoguePages.fits_small_bubble(three, DialoguePages.page_ends(three)), "[고르기] 마지막 앞 쪽이 128자 한 문단인 글이 작은 풍선에 들지 않음")
	var long_text := _long_bubble_text()
	var long_ends := DialoguePages.page_ends(long_text)
	_expect(errs, long_ends.size() == DialoguePages.MAX_PAGES, "[고르기] 긴 글이 쪽 %d(기대 %d)" % [long_ends.size(), DialoguePages.MAX_PAGES])
	_expect(errs, DialoguePages.fits_small_bubble(long_text, long_ends), "[고르기] 앞 쪽들이 다섯 줄 안인 글이 작은 풍선에 들지 않음")
	var tall_text := _tall_page_text()
	var tall_ends := DialoguePages.page_ends(tall_text)
	_expect(errs, tall_ends.size() == 2, "[고르기] 긴 쪽 글이 쪽 %d(기대 2)" % tall_ends.size())
	_expect(errs, not DialoguePages.fits_small_bubble(tall_text, tall_ends), "[고르기] 여섯 줄 어림의 쪽이 있는 글이 작은 풍선에 듦")
	return _result(errs)


## 문장 부호가 없어 잘리지 않는 200자 한 문단(어림 6줄) + 짧은 끝 문단 = 쪽 둘.
func _tall_page_text() -> String:
	return "가".repeat(200) + "\n" + "짧은 끝 문단이오."


func _bubble_rect(screen: Control) -> Rect2:
	var dialogue := screen.find_child("Dialogue", true, false) as Control
	return (dialogue.get_parent().get_parent().get_parent() as Control).get_global_rect()


func _rect_same(a: Rect2, b: Rect2) -> bool:
	return a.position.is_equal_approx(b.position) and a.size.is_equal_approx(b.size)


## 결정 7008: 끝 꼴의 판은 자리 · 폭이 그대로, 높이만 내용에 맞는다(큰 판 이하, 빈자리 40 이하, 줄끼리 겹침 없음).
func _check_end_form_box(errs: Array[String], screen: Control, tag: String) -> void:
	_layout_now(screen)
	_layout_now(screen)
	var box := _bubble_rect(screen)
	var big := Counter.BUBBLE_RECT
	_expect(errs, is_equal_approx(box.position.x, big.position.x) and is_equal_approx(box.position.y, big.position.y) and is_equal_approx(box.size.x, big.size.x), "%s 끝 꼴의 판 자리 · 폭 %s" % [tag, str(box)])
	_expect(errs, box.size.y <= big.size.y + 0.01, "%s 끝 꼴의 판 높이 %.0f가 큰 판 %.0f 초과" % [tag, box.size.y, big.size.y])
	var pay := screen.find_child("PayLine", true, false) as Control
	if pay == null:
		errs.append("%s PayLine이 없음" % tag)
		return
	var spare := box.end.y - pay.get_global_rect().end.y
	_expect(errs, spare > 0.0 and spare <= 40.0, "%s 판 바닥과 PayLine 바닥의 차 %.1f (0 초과 40 이하)" % [tag, spare])
	var lines: Array[Control] = []
	var dlg := screen.find_child("Dialogue", true, false) as Control
	for child in dlg.get_parent().get_children():
		var line := child as Label
		if line != null and line.is_visible_in_tree():
			lines.append(line)
	for line_name in ["Proceed", "Decline"]:
		var node := screen.find_child(line_name, true, false) as Control
		if node != null and node.is_visible_in_tree():
			lines.append(node)
	for i in lines.size():
		for j in range(i + 1, lines.size()):
			_expect(errs, not lines[i].get_global_rect().intersects(lines[j].get_global_rect()), "%s 끝 꼴의 %s와 %s가 겹침" % [tag, lines[i].name, lines[j].name])


func t609_bubble_size() -> String:
	var errs: Array[String] = []
	var small_box := Rect2(410, 70, 830, Counter.SMALL_BUBBLE_HEIGHT)
	var big_box := Counter.BUBBLE_RECT
	var lift := Vector2(0.0, Counter.SMALL_BUBBLE_HEIGHT - big_box.size.y)
	var three_c := _memory_commission("처음 손님", _three_page_text())
	# ① 작은 풍선과 쪽 노드의 자리
	var screen := _fresh_paged(_counter_day([three_c]))
	_layout_now(screen)
	_layout_now(screen)
	var dialogue := screen.find_child("Dialogue", true, false) as Label
	var next_button := screen.find_child("PageNext", true, false) as Button
	var all_button := screen.find_child("PageAll", true, false) as Button
	var mark := screen.find_child("PageMark", true, false) as Label
	var proceed := screen.find_child("Proceed", true, false) as Control
	if dialogue == null or next_button == null or all_button == null or mark == null or proceed == null:
		errs.append("[자리] 노드가 없음")
		return _result(errs)
	var first_box := _bubble_rect(screen)
	_expect(errs, _rect_same(first_box, small_box), "[①] 첫 쪽의 판 %s (기대 %s)" % [str(first_box), str(small_box)])
	var next_first := next_button.get_global_rect()
	_expect(errs, next_first.position.is_equal_approx(Counter.PAGE_NEXT_RECT.position + lift), "[①] PageNext 자리 %s" % str(next_first.position))
	_expect(errs, all_button.get_global_rect().position.is_equal_approx(Counter.PAGE_ALL_RECT.position + lift), "[①] PageAll 자리 %s" % str(all_button.get_global_rect().position))
	_expect(errs, mark.get_global_rect().position.is_equal_approx(Counter.PAGE_MARK_POS + lift), "[①] PageMark 자리 %s" % str(mark.get_global_rect().position))
	var inner := first_box.grow_individual(-22, -16, -22, -16)
	for rect in [next_first, all_button.get_global_rect(), mark.get_global_rect()]:
		_expect(errs, inner.encloses(rect as Rect2), "[①] 쪽 노드 %s가 풍선 안쪽 %s 밖" % [str(rect), str(inner)])
	_expect(errs, proceed.get_global_rect().position.y - next_first.position.y >= 150.0, "[①] Proceed와 PageNext 간격 %.0f가 150 미만" % (proceed.get_global_rect().position.y - next_first.position.y))
	# ② 한 쪽 넘겨도 그대로
	screen.call("next_page")
	_layout_now(screen)
	_layout_now(screen)
	_expect(errs, _rect_same(_bubble_rect(screen), small_box), "[②] 둘째 쪽의 판 %s" % str(_bubble_rect(screen)))
	_expect(errs, next_button.get_global_rect().position.is_equal_approx(next_first.position), "[②] PageNext 자리가 움직임")
	var middle_pos := dialogue.get_global_rect().position
	# ③ 펼침 = 큰 판, 글은 그대로, 한 번에 보인 꼴과 같음
	screen.call("next_page")
	_layout_now(screen)
	_layout_now(screen)
	var open_box := _bubble_rect(screen)
	# 끝 꼴의 판은 내용 높이에 맞춘다(7008) — 큰 판은 한 번에 보이는 길만.
	_check_end_form_box(errs, screen, "[③]")
	var open_panel := dialogue.get_parent().get_parent().get_parent() as Control
	_expect(errs, open_panel.custom_minimum_size.is_equal_approx(open_box.size), "[③] 끝 꼴 판의 최소 크기 %s" % str(open_panel.custom_minimum_size))
	_expect(errs, dialogue.get_global_rect().position.is_equal_approx(middle_pos), "[③] 펼칠 때 글이 움직임")
	_expect(errs, dialogue.text == DialoguePages.page_text(_three_page_text(), DialoguePages.page_ends(_three_page_text()), 3), "[③] 끝 꼴의 글이 마지막 쪽의 글이 아님")
	var plain := _spawn_counter(_counter_day([three_c]), DialoguePages.Mode.ALL_AT_ONCE)
	_layout_now(plain)
	_layout_now(plain)
	var plain_dialogue := plain.find_child("Dialogue", true, false) as Control
	_expect(errs, plain_dialogue != null and plain_dialogue.get_global_rect().position.is_equal_approx(dialogue.get_global_rect().position), "[③] 펼친 글 자리가 한 번에 보인 꼴과 다름")
	_expect(errs, _rect_same(_bubble_rect(plain), big_box), "[③] 한 번에 보인 판 %s (기대 %s)" % [str(_bubble_rect(plain)), str(big_box)])
	_drop(plain)
	_drop(screen)
	var quick := _fresh_paged(_counter_day([three_c]))
	_layout_now(quick)
	_layout_now(quick)
	quick.call("reveal_all")
	_layout_now(quick)
	_layout_now(quick)
	_expect(errs, _rect_same(_bubble_rect(quick), big_box), "[③] 1쪽에서 reveal_all 뒤 판 %s" % str(_bubble_rect(quick)))
	_drop(quick)
	# ④ ⑤ ⑥ 데이터 훑기와 재기
	var scan := _fresh_paged(_counter_day([three_c]))
	_layout_now(scan)
	_layout_now(scan)
	var label := scan.find_child("Dialogue", true, false) as Label
	var font := label.get_theme_font("font")
	var top := label.get_global_rect().position.y
	var saved_text := label.text
	var small_count := 0
	var big_count := 0
	var narrow := 1000000.0
	var paged_total := 0
	var failed := 0
	for text in _all_dialogues():
		var ends := DialoguePages.page_ends(text)
		if ends.size() < 2:
			continue
		paged_total += 1
		var height := big_box.size.y
		if DialoguePages.fits_small_bubble(text, ends):
			height = Counter.SMALL_BUBBLE_HEIGHT
			small_count += 1
		else:
			big_count += 1
		for page in range(1, ends.size()):
			var shown := DialoguePages.page_text(text, ends, page)
			label.text = shown
			var need := maxf(label.get_minimum_size().y, font.get_multiline_string_size(shown, HORIZONTAL_ALIGNMENT_LEFT, 786.0, 20).y)
			var room := (70.0 + height - 72.0) - (top + need + 8.0)
			narrow = minf(narrow, room)
			if room < 0.0:
				failed += 1
				if failed <= 5:
					errs.append("[④] %s의 %d쪽(%s…)이 %.0f 넘침" % [text.substr(0, 20).replace("\n", " "), page, "%d줄 어림" % DialoguePages.estimated_lines(shown), -room])
	if failed > 5:
		errs.append("[④] 넘친 글이 모두 %d" % failed)
	label.text = "가\n가\n가\n가\n가"
	var five := maxf(label.get_minimum_size().y, font.get_multiline_string_size(label.text, HORIZONTAL_ALIGNMENT_LEFT, 786.0, 20).y)
	label.text = saved_text
	var need_height := top - 70.0 + five + 80.0
	print("bubblemetric,%d,%d" % [roundi(top - 70.0), roundi(five)])
	print("bubblestat,%d,%d,%d" % [small_count, big_count, floori(narrow) if paged_total > 0 else 0])
	_expect(errs, Counter.SMALL_BUBBLE_HEIGHT >= need_height and Counter.SMALL_BUBBLE_HEIGHT <= need_height + 20.0, "[⑤] SMALL_BUBBLE_HEIGHT %.0f가 필요 %.0f ~ %.0f 밖" % [Counter.SMALL_BUBBLE_HEIGHT, need_height, need_height + 20.0])
	_expect(errs, paged_total > 0 and small_count * 10 >= paged_total * 7, "[⑥] 작은 풍선 %d / 쪽 사연 %d가 70%% 밑" % [small_count, paged_total])
	_drop(scan)
	# ⑦ 찍기의 첫 의뢰
	var shot_c := _pick_commission(3)
	_expect(errs, shot_c != null and DialoguePages.fits_small_bubble(shot_c.dialogue, DialoguePages.page_ends(shot_c.dialogue)), "[⑦] counter-pages-first의 의뢰가 작은 풍선이 아님")
	# ⑧ 긴 쪽이 있는 글은 U01 꼴 그대로
	var long_screen := _fresh_paged(_counter_day([_memory_commission("긴 손님", _tall_page_text())]))
	_layout_now(long_screen)
	_layout_now(long_screen)
	_expect(errs, _rect_same(_bubble_rect(long_screen), big_box), "[⑧] 긴 글의 판 %s" % str(_bubble_rect(long_screen)))
	var long_next := long_screen.find_child("PageNext", true, false) as Control
	_expect(errs, long_next != null and long_next.get_global_rect().position.is_equal_approx(Counter.PAGE_NEXT_RECT.position), "[⑧] 긴 글의 PageNext 자리가 U01 꼴이 아님")
	_drop(long_screen)
	return _result(errs)


# ================================================================ T610 (계획 U01c)

func t610_page_replay() -> String:
	var errs: Array[String] = []
	var text := _three_page_text()
	var ends := DialoguePages.page_ends(text)
	# ① 순수: 쪽 글
	var one := PackedInt32Array([3])
	_expect(errs, DialoguePages.page_text("가나다", one, 1) == "가나다" and DialoguePages.page_text("가나다", one, 0) == "가나다", "[①] 쪽 하나가 원문 그대로가 아님")
	_expect(errs, DialoguePages.page_text(text, ends, 0) == DialoguePages.page_text(text, ends, 1), "[①] page 0이 1쪽이 아님")
	_expect(errs, DialoguePages.page_text(text, ends, 9) == DialoguePages.page_text(text, ends, ends.size()), "[①] 쪽 수를 넘긴 page가 마지막 쪽이 아님")
	var wide := _long_paragraph().replace(" ", "　")
	var wide_ends := DialoguePages.page_ends(wide)
	_expect(errs, wide_ends.size() == 2, "[①] 전각 빈칸 글이 쪽 %d(기대 2)" % wide_ends.size())
	if wide_ends.size() == 2:
		_expect(errs, not DialoguePages.page_text(wide, wide_ends, 2).begins_with("　") and not DialoguePages.page_text(wide, wide_ends, 1).ends_with("　"), "[①] 쪽 글이 전각 빈칸으로 시작하거나 끝남")
	for i in ends.size():
		var page := DialoguePages.page_text(text, ends, i + 1)
		_expect(errs, not page.begins_with("\n") and not page.ends_with("\n"), "[①] %d쪽 글의 앞뒤에 줄바꿈이 있음" % (i + 1))

	# ② 끝 꼴과 다시 듣기
	var small_box := Rect2(410, 70, 830, Counter.SMALL_BUBBLE_HEIGHT)
	var main := _memory_commission("쪽 손님", text)
	var other := _memory_commission("다음 손님", "다음 손님의 사연이오. 짧은 글이오.", USURER_PATH)
	var day := _counter_day([main, other])
	var follow := _fresh_paged(day, DialoguePages.Mode.FOLLOW)
	var follow_dump := _dump(follow)
	_drop(follow)
	var screen := _fresh_paged(day)
	screen.call("next_page")
	screen.call("next_page")
	var replay := screen.find_child("PageReplay", true, false) as Button
	_expect(errs, replay != null and replay.focus_mode == Control.FOCUS_NONE and replay.text == Counter.PAGE_REPLAY_TEXT, "[②] 끝 꼴의 PageReplay가 없거나 포커스를 받거나 글이 다름")
	_expect(errs, _label_text(screen, "Dialogue") == DialoguePages.page_text(text, ends, 3), "[②] 끝 꼴의 글이 3쪽이 아님")
	screen.call("replay_pages")
	_layout_now(screen)
	_layout_now(screen)
	_expect(errs, bool(screen.call("is_paging")) and int(screen.get("shown_pages")) == 1, "[②] 다시 듣기가 1쪽으로 열리지 않음")
	_expect(errs, _label_text(screen, "PageMark") == "1/3" and _label_text(screen, "Dialogue") == DialoguePages.page_text(text, ends, 1), "[②] 다시 듣기 1쪽의 표시 · 글이 다름")
	for hidden in ["Proceed", "Decline", "PayLine"]:
		_expect(errs, not _shown(screen, hidden), "[②] 다시 듣는 중인데 %s가 보임" % hidden)
	_expect(errs, screen.find_child("PageReplay", true, false) == null, "[②] 다시 듣는 중에 PageReplay가 있음")
	_expect(errs, _rect_same(_bubble_rect(screen), small_box), "[②] 다시 듣기의 판 %s" % str(_bubble_rect(screen)))
	screen.call("next_page")
	screen.call("next_page")
	_layout_now(screen)
	_layout_now(screen)
	_expect(errs, not bool(screen.call("is_paging")) and _label_text(screen, "Dialogue") == DialoguePages.page_text(text, ends, 3), "[②] 다시 들은 끝 꼴의 글이 3쪽이 아님")
	_expect(errs, _shown(screen, "PageReplay") and _shown(screen, "Proceed") and _shown(screen, "Decline"), "[②] 다시 들은 끝 꼴에 PageReplay · 주문서가 안 보임")
	_check_end_form_box(errs, screen, "[②]")
	_expect(errs, _bubble_rect(screen).size.y < Counter.BUBBLE_RECT.size.y, "[②] 짧은 쪽 글의 끝 꼴 높이 %.0f가 큰 판보다 줄지 않음" % _bubble_rect(screen).size.y)

	# ③ 다시 듣는 중 reveal_all = 원문 전체
	screen.call("replay_pages")
	screen.call("reveal_all")
	_expect(errs, _label_text(screen, "Dialogue") == text and screen.find_child("PageReplay", true, false) == null, "[③] 다시 듣는 중 reveal_all이 원문 · PageReplay 없음이 아님")
	_expect(errs, _dump(screen) == follow_dump, "[③] 다시 듣다 펼친 자손이 한 번에 보인 꼴과 다름")
	_drop(screen)

	# ④ 엇길
	screen = _fresh_paged(day)
	var paging_dump := _dump(screen)
	screen.call("replay_pages")
	_expect(errs, _dump(screen) == paging_dump and bool(screen.call("is_paging")), "[④] 쪽 중의 replay_pages가 무언가를 바꿈")
	_drop(screen)
	var plain := _fresh_paged(day, DialoguePages.Mode.FOLLOW)
	var plain_dump := _dump(plain)
	plain.call("replay_pages")
	_expect(errs, _dump(plain) == plain_dump and not bool(plain.call("is_paging")), "[④] 한 번에 보인 카운터의 replay_pages가 무언가를 바꿈")
	_drop(plain)
	screen = _fresh_paged(day)
	screen.call("next_page")
	screen.call("next_page")
	_click(screen, MOUSE_BUTTON_LEFT)
	screen.set("_last_page_msec", -100000)
	_press_action(screen, &"ui_accept")
	_expect(errs, not bool(screen.call("is_paging")) and _label_text(screen, "Dialogue") == DialoguePages.page_text(text, ends, 3), "[④] 끝 꼴의 풍선 클릭 · Space가 다시 듣기를 염")
	_drop(screen)

	# ⑤ 설정: 끝 꼴에서 한 번에 보기로 바꾸면 원문 전체
	var autoload := _tree.root.get_node_or_null(^"Settings")
	if autoload == null:
		print("T610: 자동 로드 Settings가 없어 [⑤]를 건너뜀")
	else:
		autoload.set("dialogue_all_at_once", false)
		screen = _fresh_paged(day)
		screen.call("next_page")
		screen.call("next_page")
		_expect(errs, screen.find_child("PageReplay", true, false) != null, "[⑤] 끝 꼴이 안 섬")
		_expect(errs, bool(autoload.call("set_dialogue_all_at_once", true)), "[⑤] 설정을 참으로 바꾸지 못함")
		_expect(errs, _label_text(screen, "Dialogue") == text and screen.find_child("PageReplay", true, false) == null, "[⑤] 끝 꼴에서 설정을 바꿨는데 원문 전체가 아님")
		autoload.set("dialogue_all_at_once", true)
		_drop(screen)

	# ⑥ 첫 흐름만 붙듦: 새 하루의 새 카운터, 둘째 쪽부터는 붙들리지 않는다
	var fresh_day := _counter_day([_memory_commission("붙듦 손님", text + " 붙듦"), other])
	# 러너의 글 속도는 즉시라 흐름이 시간표를 안 짠다 — 이 단언만 흐르는 속도로.
	if autoload != null:
		autoload.call("set_text_speed", &"normal")
	screen = _fresh_paged(fresh_day)
	screen.set("_flow_held", true)
	var stand_in := TextFlow.new()
	screen.set("_flow_after", stand_in)
	screen.call("next_page")
	var flow := screen.get("_dialogue_flow") as TextFlow
	_expect(errs, flow != null and not flow.timeline().is_empty(), "[⑥] 둘째 쪽의 흐름이 없거나 타임라인이 빔")
	if flow != null:
		_expect(errs, not bool(flow.get("_held")) and flow.get("_after") == null, "[⑥] 둘째 쪽의 흐름이 첫머리 판 · 돌려보낸 말에 붙들림")
	screen.call("next_page")
	flow = screen.get("_dialogue_flow") as TextFlow
	if flow != null:
		_expect(errs, not bool(flow.get("_held")) and flow.get("_after") == null, "[⑥] 끝 꼴의 흐름이 붙들림")
	screen.call("replay_pages")
	flow = screen.get("_dialogue_flow") as TextFlow
	if flow != null:
		_expect(errs, not bool(flow.get("_held")) and flow.get("_after") == null, "[⑥] 다시 듣기 1쪽의 흐름이 붙들림")
	_drop(screen)
	stand_in.free()
	if autoload != null:
		autoload.call("detach_for_run")
		TextFlow.forget()
	return _result(errs)


# ================================================================ T607

func t607_reading_tab() -> String:
	var errs: Array[String] = []
	Store.erase(TEST_SETTINGS_PATH)
	var settings := _make_settings(TEST_SETTINGS_PATH)
	var parent := Control.new()
	parent.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	_tree.root.add_child(parent)
	_made.append(parent)
	var screen := SettingsScreen.open(parent, settings)
	_layout_now(screen)
	var tab_row := screen.find_child("TabRow", true, false)
	_expect(errs, tab_row != null and tab_row.get_child_count() == SettingsScreen.TABS.size() and SettingsScreen.TABS.size() == 4, "[탭] 탭 줄 버튼 수가 TABS(4)와 다름")
	if tab_row != null and tab_row.get_child_count() >= 4:
		_expect(errs, (tab_row.get_child(3) as Button).text == "읽기", "[탭] 넷째 탭이 '읽기'가 아님")
	var tab := screen.find_child("TabReading", true, false) as Button
	if tab == null:
		errs.append("[탭] TabReading이 없음")
		return _result(errs)
	tab.pressed.emit()
	_layout_now(screen)
	var paged := screen.find_child("ReadingPaged", true, false) as Button
	var all := screen.find_child("ReadingAllAtOnce", true, false) as Button
	var hint := screen.find_child("ReadingHint", true, false) as Label
	_expect(errs, paged != null and all != null and hint != null, "[본문] ReadingPaged · ReadingAllAtOnce · ReadingHint가 없음")
	if paged == null or all == null or hint == null:
		return _result(errs)
	_expect(errs, not settings.dialogue_all_at_once and paged.button_pressed and not all.button_pressed, "[본문] 처음 값(쪽으로)의 눌림이 다름")
	all.pressed.emit()
	_expect(errs, settings.dialogue_all_at_once and all.button_pressed and not paged.button_pressed, "[본문] '한 번에 다 본다'를 눌러도 값 · 눌림이 안 옮겨감")
	(tab_row.get_child(0) as Button).pressed.emit()
	tab.pressed.emit()
	_layout_now(screen)
	paged = screen.find_child("ReadingPaged", true, false) as Button
	all = screen.find_child("ReadingAllAtOnce", true, false) as Button
	hint = screen.find_child("ReadingHint", true, false) as Label
	_expect(errs, paged != null and all != null and all.button_pressed and not paged.button_pressed, "[본문] 탭을 바꿨다 돌아오니 눌림이 달라짐")
	paged.pressed.emit()
	_expect(errs, not settings.dialogue_all_at_once and paged.button_pressed and not all.button_pressed, "[본문] '쪽으로'를 눌러도 값 · 눌림이 안 옮겨감")
	var panel_rect := Rect2(SettingsScreen.PANEL_RECT)
	var inside := true
	for node: Node in [paged, all, hint]:
		if not panel_rect.encloses((node as Control).get_global_rect()):
			inside = false
	_expect(errs, inside, "[본문] 읽기 탭의 글 · 버튼이 판 %s 밖" % str(panel_rect))
	# 닫기 버튼이 쥔 포커스를 뒤 테스트에 남기지 않는다.
	_drop(parent)
	return _result(errs)
