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
	]


func cleanup() -> void:
	_tree = null
	_base_schedule = null
	_plain_schedule = null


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
