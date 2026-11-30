extends RefCounted
## T244~: 1장(계획 066). T244는 장 밖의 지킴 — 장을 뺀 일정의 42일은 옛 골든과 글자까지 같고, 장을 켠 실제 일정도 장 표시를 거르면 1장 첫날 전까지 같다(결정 1628 · 1629).

const Walk := preload("res://tests/story_walk.gd")
const Fixture := preload("res://tests/story_fixture.gd")
const Session := preload("res://scripts/game_session.gd")

const GOLDEN_PATH := "res://tests/golden/tale_walk_42.txt"
const NOSTORY_GOLDEN_PATH := "res://tests/golden/tale_walk_42_nostory.txt"
const WALK_DAYS := 42
const STORY_PREFIX := "story."
const THRESHOLDS := {"ch1": {"min_reputation": 24, "min_done": 3, "min_day": 5, "gap_days": 0}}

var _tree: SceneTree
## 실제 일정과 사본을 쥐고 있는다 — 자원 캐시는 약한 참조라 놓으면 다음 load가 새로 읽는다.
var _base_schedule: DaySchedule
var _plain_schedule: DaySchedule


func list(tree: SceneTree) -> Array:
	_tree = tree
	return [
		{"id": "T244", "name": "장 밖 지킴: 장을 뺀 일정의 42일 = 옛 골든 · 장을 켠 걷기는 story. 표시를 거르면 1장 첫날 전까지 같다 · without_story의 꼴", "fn": t244_outside_chapters},
		{"id": "T245", "name": "1장 데이터: 장 · 열쇠 이야기 · 열쇠 의뢰(받아 주기 × 아고스티노) · 갈래 셋의 차례와 문단 · 서장 칸 · 큰따옴표 없음", "fn": t245_chapter_data},
		{"id": "T246", "name": "실제 일정의 하루: 첫머리 · 문이 열림(갈래 셋) · 열쇠 손님의 머리와 사연 · 끝 셋의 카드 · 끝난 다음 날의 조용함 · 날이 이른 폐점", "fn": t246_real_days},
		{"id": "T247", "name": "같은 저장에 2장을 붙이면 이어진다: 2장의 진행은 1장 끝의 해낸 수부터 · 첫머리는 다시 서지 않는다 · 2장이 열리면 처음 화면에 이름", "fn": t247_continue_to_chapter_two},
	]


func cleanup() -> void:
	_tree = null
	_base_schedule = null
	_plain_schedule = null
	_kept.clear()


func _expect(errs: Array[String], cond: bool, msg: String) -> void:
	if not cond:
		errs.append(msg)


func _golden(path: String) -> PackedStringArray:
	var out := PackedStringArray()
	if not FileAccess.file_exists(path):
		return out
	for line in FileAccess.get_file_as_string(path).split("\n"):
		var clean := line.strip_edges()
		if clean != "":
			out.append(clean)
	return out


func _without_story_flags(flags: Array) -> Array:
	var out: Array = []
	for flag in flags:
		if not str(flag).begins_with(STORY_PREFIX):
			out.append(flag)
	return out


## 1장의 첫날(flags의 story.open|done.<id>.<첫날>… — 없으면 0).
func _first_day(flags: Array) -> int:
	for flag in flags:
		var parts := str(flag).split(".")
		if parts.size() >= 4 and parts[0] == "story" and (parts[1] == "open" or parts[1] == "done"):
			return int(parts[3])
	return 0


func t244_outside_chapters() -> String:
	var errs: Array[String] = []
	_base_schedule = load(Session.SCHEDULE_PATH) as DaySchedule
	_plain_schedule = Fixture.without_story(_base_schedule)
	var old_want := _golden(GOLDEN_PATH)
	var nostory_want := _golden(NOSTORY_GOLDEN_PATH)
	_expect(errs, not old_want.is_empty() and not nostory_want.is_empty(), "[골든] 골든 파일이 비었다")

	# ① 장을 뺀 일정으로 기록 손 셋을 걷는다 = nostory 골든
	var got := PackedStringArray()
	for hand in Walk.RECORD_HANDS:
		for row in Walk.walk(hand, WALK_DAYS, errs, _plain_schedule):
			got.append(Walk.digest_line(hand, row))
	if got.size() != nostory_want.size():
		errs.append("[①] 줄 수 %d (골든 %d)" % [got.size(), nostory_want.size()])
	for i in mini(got.size(), nostory_want.size()):
		if got[i] != nostory_want[i]:
			errs.append("[①] %d째 줄이 다르다\n  지금: %s\n  골든: %s" % [i + 1, got[i], nostory_want[i]])
			break

	# ② 실제 일정 그대로 걷고 story. 표시를 거른다: 1장 첫날 전날까지 옛 골든과 같다(1장이 안 열린 손은 42일 전부)
	var at := 0
	for hand in Walk.RECORD_HANDS:
		var rows := Walk.walk(hand, WALK_DAYS, errs)
		var first_day := 0
		for row in rows:
			first_day = _first_day(row["flags"])
			if first_day > 0:
				break
		var until := WALK_DAYS if first_day == 0 else first_day - 1
		for row in rows:
			var day := int(row["day"])
			var index := at + day - 1
			if day > until or index >= old_want.size():
				continue
			var plain: Dictionary = row.duplicate()
			plain["flags"] = _without_story_flags(row["flags"])
			var line := Walk.digest_line(hand, plain)
			if line != old_want[index]:
				errs.append("[②] %s %d일차 줄이 옛 골든과 다르다\n  지금: %s\n  골든: %s" % [hand, day, line, old_want[index]])
				break
		at += rows.size()

	# ③ without_story의 꼴: 날 · 되돌이는 같고 chapter가 있는 이야기 · 장은 0, 받은 일정은 그대로
	var chapters_before := _base_schedule.chapters.size()
	var tales_before := _base_schedule.tales.size()
	var test_sched := Fixture.schedule(_base_schedule, THRESHOLDS)
	_expect(errs, not test_sched.chapters.is_empty() and test_sched.tales.size() > _base_schedule.tales.size(), "[③] 시험용 장이 얹히지 않았다")
	for source: DaySchedule in [_base_schedule, test_sched]:
		var plain := Fixture.without_story(source)
		_expect(errs, plain.chapters.is_empty(), "[③] 장이 남았다")
		_expect(errs, plain.days.size() == source.days.size() and plain.loop_from == source.loop_from, "[③] 날 · 되돌이가 다르다")
		var outside := 0
		for entry in source.tales:
			var tale := entry as TaleData
			if tale != null and tale.chapter == &"":
				outside += 1
		_expect(errs, plain.tales.size() == outside, "[③] 장 밖 이야기 수 %d (기대 %d)" % [plain.tales.size(), outside])
		for entry in plain.tales:
			var tale := entry as TaleData
			_expect(errs, tale != null and tale.chapter == &"", "[③] chapter가 있는 이야기가 남았다")
		for i in plain.days.size():
			_expect(errs, plain.days[i] == source.days[i], "[③] %d번째 하루가 같은 자원이 아니다" % i)
	_expect(errs, _base_schedule.chapters.size() == chapters_before and _base_schedule.tales.size() == tales_before, "[③] 받은 일정이 고쳐졌다")
	return "OK" if errs.is_empty() else " / ".join(errs)


# ================================================================ T245 · T246 · T247 (실제 1장 — 계획 066)

const CHAPTER_ID := "sheath"
const KEY_ID := &"sheath_adele"
const KEY_PATH := "res://data/commissions/story/sheath_adele.tres"
const SEEN := "story.prologue"
## 갈래 입력 → 굳는 갈래(결정 1621의 차례 dunned → sparred → base).
const BRANCH_CASES := [
	[["dunned_master", "sparred_master"], "dunned"],
	[["sparred_master"], "sparred"],
	[[], "base"],
]

## 지은 하루 · 일정을 쥐고 있는다 — 자원 캐시가 약한 참조라 놓으면 다음 load가 새로 읽는다.
var _kept: Array = []


func _real_chapter() -> StoryChapter:
	_base_schedule = load(Session.SCHEDULE_PATH) as DaySchedule
	if _base_schedule == null or _base_schedule.chapters.is_empty():
		return null
	return _base_schedule.chapters[0]


func _real_key() -> TaleData:
	for entry in _base_schedule.tales:
		var tale := entry as TaleData
		if tale != null and tale.id == KEY_ID:
			return tale
	return null


func _make_day(schedule: DaySchedule, day_number: int, reputation: int, flags_value: Array) -> DayState:
	var day := DayState.new(load(Session.ECONOMY_PATH) as EconomyRules, load(Session.DAY_PATH) as DayData, load(Session.CATALOG_PATH) as UpgradeCatalog,
		schedule, load(Session.REPUTATION_PATH) as ReputationRules)
	if day_number > 1 or not flags_value.is_empty():
		day.restore({"version": DayState.SAVE_VERSION, "day": day_number, "money": 100, "owned": [], "reputation": reputation, "dice_seed": 7, "flags": flags_value})
	_kept.append(day)
	return day


## 폐점까지 간다: 열쇠 이야기는 key_record가 있고 decline_key가 아니면 맡아 그 기록으로 끝내고, 나머지는 모두 돌려보낸다.
func _to_closing(day: DayState, key_record: DuelRecord = null, decline_key := false) -> void:
	var guard := 0
	while day.phase != DayState.Phase.CLOSING and guard < 40:
		guard += 1
		if day.phase == DayState.Phase.COUNTER:
			var tale := TaleLine.find(day.schedule.tales, day.current_commission())
			var is_key := tale != null and tale.chapter != &"" and tale.chapter_wait_days == 0
			if is_key and key_record != null and not decline_key and day.accept():
				day.finish_duel(key_record)
			else:
				day.decline()
		elif day.phase == DayState.Phase.SETTLEMENT:
			day.proceed()


## 해낸 일 tally를 맞춘 flags(Array).
func _flags_with(items: Array, tally: int) -> Array:
	return Array(StoryLine.with_tally(PackedStringArray(items), tally))


func _branch_paragraph(chapter: StoryChapter, id: String) -> String:
	for branch in chapter.branches:
		if branch != null and String(branch.id) == id:
			return branch.paragraph
	return ""


func t245_chapter_data() -> String:
	var errs: Array[String] = []
	var chapter := _real_chapter()
	if chapter == null:
		return "실제 일정에 장이 없다"
	var key := _real_key()
	# 장
	_expect(errs, String(chapter.id) == CHAPTER_ID and chapter.title == "묶인 칼집" and chapter.key_tale == KEY_ID, "[장] id · 제목 · 열쇠 이야기")
	_expect(errs, chapter.min_reputation == 24 and chapter.min_done == 9 and chapter.min_day == 5 and chapter.gap_days == 0, "[장] 문턱이 24 · 9 · 5 · 0이 아니다(%d · %d · %d · %d)" % [chapter.min_reputation, chapter.min_done, chapter.min_day, chapter.gap_days])
	_expect(errs, chapter.retry_limit == 0 and chapter.side_tales.is_empty() and chapter.requires_flags.is_empty(), "[장] 다시 청함 · 곁 이야기 · 요구 표시가 있다")
	_expect(errs, chapter.prologue_text != "" and chapter.prologue_resume_text != "" and chapter.prologue_sign != "", "[장] 서장 칸 셋 가운데 빈 것이 있다")
	var want_branches := ["dunned", "sparred", "base"]
	var want_inputs := [["dunned_master"], ["sparred_master"], []]
	_expect(errs, chapter.branches.size() == 3, "[갈래] 갈래가 셋이 아니다(%d)" % chapter.branches.size())
	for i in mini(chapter.branches.size(), 3):
		var branch := chapter.branches[i]
		_expect(errs, String(branch.id) == want_branches[i] and branch.requires_flags == PackedStringArray(want_inputs[i]), "[갈래] %d째가 %s(입력 %s)가 아니다" % [i + 1, want_branches[i], str(want_inputs[i])])
		_expect(errs, branch.paragraph != "" and not branch.paragraph.contains("\""), "[갈래] %s의 문단이 비었거나 큰따옴표가 있다" % want_branches[i])
	# 열쇠 이야기
	_expect(errs, key != null, "[이야기] sheath_adele가 일정에 없다")
	if key == null:
		return " / ".join(errs)
	_expect(errs, key.chapter == &"sheath" and key.chapter_wait_days == 0 and key.decline_returns == 2 and key.decline_wait_days == 2 and key.until_day == 0,
		"[이야기] 장 · 대기 · 돌려보냄 · 뜸 · 마감 칸이 sheath · 0 · 2 · 2 · 0이 아니다(%s %d %d %d %d)" % [String(key.chapter), key.chapter_wait_days, key.decline_returns, key.decline_wait_days, key.until_day])
	_expect(errs, key.from_day == 1, "[이야기] from_day %d (장의 이야기는 첫날이 장 표시에서 온다 — 1을 둔다)" % key.from_day)
	# 열쇠 의뢰
	var commission := key.commission
	_expect(errs, commission != null and commission.resource_path == KEY_PATH, "[의뢰] 경로가 %s가 아니다" % KEY_PATH)
	if commission == null:
		return " / ".join(errs)
	_expect(errs, commission.conditions.size() == 1 and commission.conditions[0] is HoldCondition, "[의뢰] 조건이 받아 주기 하나가 아니다")
	_expect(errs, commission.opponent != null and commission.opponent.resource_path.ends_with("opponent_05.tres"), "[의뢰] 상대가 opponent_05(아고스티노)가 아니다")
	_expect(errs, commission.haggle_min_stars == 0, "[의뢰] 흥정이 켜져 있다(%d)" % commission.haggle_min_stars)
	_expect(errs, commission.client_portrait != null and commission.client_portrait.resource_path.get_file() == "adele.png", "[의뢰] 의뢰인 그림이 adele.png가 아니다")
	_expect(errs, commission.sets_flags.is_empty() and commission.requires_flags.is_empty() and commission.excluded_flags.is_empty() and commission.partner == null, "[의뢰] 표시 · 짝이 걸려 있다(T239 ③)")
	_expect(errs, commission.dialogue != "" and not commission.dialogue.contains("\"") and not commission.dialogue.contains("\n"), "[의뢰] 사연이 비었거나 큰따옴표 · 둘째 문단이 있다")
	# 갈래 고르기와 문단
	for row: Array in BRANCH_CASES:
		var flags := PackedStringArray(row[0])
		var want := String(row[1])
		_expect(errs, StoryLine.pick_branch(chapter, flags) == want, "[갈래] 입력 %s의 갈래가 %s가 아니다(%s)" % [str(row[0]), want, StoryLine.pick_branch(chapter, flags)])
		var opened := PackedStringArray([StoryLine.open_flag(CHAPTER_ID, 5, want)])
		var paragraph := StoryLine.paragraph(chapter, opened)
		_expect(errs, paragraph != "" and paragraph == _branch_paragraph(chapter, want), "[갈래] %s의 문단이 비었거나 갈래의 문단이 아니다" % want)
	return "OK" if errs.is_empty() else " / ".join(errs)


func t246_real_days() -> String:
	var errs: Array[String] = []
	var chapter := _real_chapter()
	if chapter == null:
		return "실제 일정에 장이 없다"
	var schedule := _base_schedule
	var key := _real_key()
	var blocks := (key.commission.conditions[0] as HoldCondition).blocks_needed

	# ① 첫머리: 새 가게 1일차는 prologue_text, 표시 없는 9일차는 이어 하는 글
	_expect(errs, _make_day(schedule, 1, 20, []).prologue_text() == chapter.prologue_text, "[①] 1일차 첫머리가 장의 prologue_text가 아니다")
	_expect(errs, _make_day(schedule, 9, 20, []).prologue_text() == chapter.prologue_resume_text, "[①] 9일차 이어 하는 아침이 prologue_resume_text가 아니다")
	_expect(errs, _make_day(schedule, 9, 20, [SEEN]).prologue_text() == "", "[①] 본 표시가 있는데 첫머리가 또 선다")

	# ② 4일차 아침(평판 30 · 해낸 9 · 표시 있음) → 그 폐점에 문이 열리고 갈래가 굳는다(입력 셋)
	var morning_flags := {}
	for row: Array in BRANCH_CASES:
		var branch := String(row[1])
		var day4 := _make_day(schedule, 4, 30, _flags_with(Array(row[0]) + [SEEN], 9))
		_to_closing(day4)
		var want_flag := StoryLine.open_flag(CHAPTER_ID, 5, branch)
		_expect(errs, day4.flags.has(want_flag), "[②] 입력 %s의 4일차 폐점에 %s가 없다 %s" % [str(row[0]), want_flag, str(day4.flags)])
		_expect(errs, str(day4.closing_summary().get("story_opened", "")) == CHAPTER_ID, "[②] 폐점의 story_opened가 %s가 아니다" % CHAPTER_ID)
		morning_flags[branch] = Array(day4.flags)

	# ③ 5일차 줄의 머리가 열쇠, 꼬리표 " · 이야기 1장", 사연 = dialogue + 갈래 문단
	for branch: String in morning_flags:
		var flags_list: Array = morning_flags[branch]
		var day5 := _make_day(schedule, 5, 30, flags_list)
		var info := day5.current_chapter_info()
		_expect(errs, day5.data.commissions[0].resource_path == KEY_PATH and day5.current_commission().resource_path == KEY_PATH, "[③] %s: 5일차 줄의 머리가 열쇠 의뢰가 아니다" % branch)
		_expect(errs, not info.is_empty() and bool(info["is_key"]) and int(info["index"]) == 0 and StoryText.chapter_tag(0) == " · 이야기 1장", "[③] %s: 열쇠 손님의 장 정보 · 꼬리표" % branch)
		_expect(errs, day5.current_dialogue() == key.commission.dialogue + "\n" + _branch_paragraph(chapter, branch), "[③] %s: 사연이 dialogue + 갈래 문단이 아니다" % branch)

	# ④ 끝 셋: 해냄 · 못 해냄 · 세 번 돌려보냄, 그 폐점의 카드 body가 끝 글
	var base_flags: Array = morning_flags["base"]
	var kept := _make_day(schedule, 5, 30, base_flags)
	_to_closing(kept, Fixture.hold_record(blocks, true))
	_check_end(errs, kept, 5, "kept", chapter.end_text_kept)
	var failed := _make_day(schedule, 5, 30, base_flags)
	_to_closing(failed, Fixture.hold_record(0, false))
	_check_end(errs, failed, 5, "failed", chapter.end_text_failed)
	# 날을 건너뛰지 않고 걷는다: 다시 온 열쇠는 다시 온 이야기의 몫 하나를 다른 이야기와 나눠 쓰므로(R03b) 뜸 2의 날보다 늦을 수 있다.
	var declined_flags: Array = base_flags
	var declined: DayState = null
	var key_days: Array[int] = []
	for n in range(5, 21):
		declined = _make_day(schedule, n, 30, declined_flags)
		if declined.data.commissions.any(func(c: Commission) -> bool: return c.resource_path == KEY_PATH):
			key_days.append(n)
		_to_closing(declined, null, true)
		declined_flags = Array(declined.flags)
		if key_days.size() >= 3:
			break
		_expect(errs, str(StoryLine.state(declined.flags, chapter.id)["state"]) == StoryLine.OPEN, "[④] %d일차 · 돌려보냄 %d번 뒤에 장이 닫혔다" % [n, key_days.size()])
	print("T246 keydays,%s" % str(key_days))
	_expect(errs, key_days.size() == 3 and key_days[0] == 5, "[④] 열쇠가 5일차와 그 뒤 두 번 더 오지 않았다 %s" % str(key_days))
	if key_days.size() == 3:
		_expect(errs, key_days[1] >= 7 and key_days[2] >= key_days[1] + 2, "[④] 다시 온 날이 뜸(2일)보다 이르다 %s" % str(key_days))
		_check_end(errs, declined, key_days[2], "declined", chapter.end_text_declined)

	# ⑤ 끝난 다음 날: 카드는 비고 처음 화면의 장 이름도 빈 글이다(1장 뒤의 조용함 — 결정 1620)
	var next_day := _make_day(schedule, 6, kept.reputation, Array(kept.flags))
	_to_closing(next_day)
	var next_card := StoryText.closing_card(next_day.flags, schedule.chapters, next_day.day_number, next_day.reputation, next_day.closing_summary())
	_expect(errs, next_card.is_empty(), "[⑤] 끝난 다음 날 폐점에 카드가 선다 %s" % str(next_card))
	_expect(errs, StoryText.title_name(next_day.flags, schedule.chapters) == "" and next_day.prologue_text() == "", "[⑤] 끝난 다음 날 처음 화면의 장 이름이나 첫머리가 남는다")

	# ⑥ 3일차 폐점(첫날이 4라 min_day 5에 못 미친다): 조건이 다 차도 열리지 않고 진행 줄이 날만 막는다
	var day3 := _make_day(schedule, 3, 40, _flags_with([SEEN], 9))
	_to_closing(day3)
	var opened_early := false
	for flag in day3.flags:
		if flag.begins_with(StoryLine.OPEN_PREFIX):
			opened_early = true
	_expect(errs, not opened_early, "[⑥] 3일차 폐점에 장이 열렸다 %s" % str(day3.flags))
	var progress := StoryLine.progress(day3.flags, schedule.chapters, 3, day3.reputation)
	_expect(errs, not progress.is_empty() and bool(progress["all_but_day"]) and int(progress["day_need"]) == 5, "[⑥] 3일차 폐점의 진행이 all_but_day · 5일차가 아니다 %s" % str(progress))
	return "OK" if errs.is_empty() else " / ".join(errs)


## 끝난 폐점 하나: 장의 끝 표시와 카드의 body.
func _check_end(errs: Array[String], day: DayState, day_number: int, end: String, want_text: String) -> void:
	var chapter := _base_schedule.chapters[0] as StoryChapter
	var st := StoryLine.state(day.flags, chapter.id)
	_expect(errs, str(st["state"]) == StoryLine.DONE and str(st["end"]) == end, "[④] %s: 장이 %s로 끝나지 않았다(%s)" % [end, end, str(st)])
	_expect(errs, day.phase == DayState.Phase.CLOSING and day.day_number == day_number, "[④] %s: 폐점이 %d일차가 아니다" % [end, day_number])
	var card := StoryText.closing_card(day.flags, _base_schedule.chapters, day.day_number, day.reputation, day.closing_summary())
	_expect(errs, want_text != "" and str(card.get("body", "")) == want_text, "[④] %s: 카드의 body가 끝 글이 아니다 '%s'" % [end, str(card.get("body", ""))])


func t247_continue_to_chapter_two() -> String:
	var errs: Array[String] = []
	var chapter := _real_chapter()
	if chapter == null:
		return "실제 일정에 장이 없다"
	var chapter_two := Fixture.chapters({"ch2": {"min_reputation": 0, "min_done": 5, "min_day": 0, "gap_days": 0}})[1]
	var two_list: Array[StoryChapter] = [chapter_two]
	var built := DaySchedule.new()
	built.days.append_array(_base_schedule.days)
	built.loop_from = _base_schedule.loop_from
	built.tales.append_array(_base_schedule.tales)
	built.tales.append_array(Fixture.tales(two_list))
	built.chapters.append(chapter)
	built.chapters.append(chapter_two)
	_kept.append(built)
	_kept.append(chapter_two)
	for end in ["kept", "declined"]:
		# 1장이 끝난 저장: done 꼬리의 해낸 수 9, 지금까지 해낸 수 14 → 2장은 그 뒤의 5부터 센다
		var flags_list: Array = _flags_with([SEEN, StoryLine.done_flag(CHAPTER_ID, 5, end, 9)], 14)
		var flags := PackedStringArray(flags_list)
		var progress := StoryLine.progress(flags, built.chapters, 12, 30)
		_expect(errs, not progress.is_empty() and str(progress["chapter"]) == "ch2" and int(progress["done"]) == 5 and int(progress["done_need"]) == 5, "[① %s] 2장의 진행이 1장 끝 뒤의 해낸 수부터가 아니다 %s" % [end, str(progress)])
		_expect(errs, _make_day(built, 12, 30, flags_list).prologue_text() == "", "[② %s] 1장 뒤에 첫머리가 다시 선다" % end)
		var opened := StoryLine.on_close(flags, built.chapters, 12, 30)
		_expect(errs, opened.has(StoryLine.open_flag("ch2", 13, StoryLine.BASE_BRANCH)), "[③ %s] 2장의 문이 열리지 않았다 %s" % [end, str(opened)])
		_expect(errs, StoryText.title_name(opened, built.chapters) == StoryText.TITLE_FMT % [2, chapter_two.title], "[③ %s] 처음 화면의 이름이 '이야기 2장'이 아니다 '%s'" % [end, StoryText.title_name(opened, built.chapters)])
		# 해낸 수가 모자라면 닫혀 있다(1장 앞의 9가 2장의 몫으로 새지 않는다)
		var short := StoryLine.on_close(PackedStringArray(_flags_with([SEEN, StoryLine.done_flag(CHAPTER_ID, 5, end, 9)], 12)), built.chapters, 12, 30)
		var short_open := false
		for flag in short:
			if flag.begins_with(StoryLine.OPEN_PREFIX):
				short_open = true
		_expect(errs, not short_open, "[④ %s] 2장의 몫이 5에 못 미치는데 열렸다" % end)
	return "OK" if errs.is_empty() else " / ".join(errs)
