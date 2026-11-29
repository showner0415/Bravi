extends RefCounted
## T231~: 이야기의 틀(계획 065). T231은 실제 일정을 기록 손 셋으로 42일 걸은 줄 다이제스트를 골든과 견준다(결정 1592).
## 걷기 도구의 install_hand는 부르지 않는다(러너 토큰만 — 결정 1591). 골든은 tests/run_story_walk.ps1 -Mode base -WriteGolden이 쓴다.

const Walk := preload("res://tests/story_walk.gd")

const Fixture := preload("res://tests/story_fixture.gd")
const Line := preload("res://scripts/story/story_line.gd")

const GOLDEN_PATH := "res://tests/golden/tale_walk_42.txt"
const WALK_DAYS := 42
const SAMPLE_PATH := "res://tests/fixtures/story/chapter_sample.tres"
const COMMISSION_DIR := "res://data/commissions"
## 테스트의 문턱 표(결정 1593). 걷기의 WALK_THRESHOLDS와 서로 읽지 않고, 작업 2가 적은 뒤 바꾸지 않는다.
const TEST_THRESHOLDS := {
	"ch1": {"min_reputation": 24, "min_done": 3, "min_day": 5, "gap_days": 0},
	"ch2": {"min_reputation": 26, "min_done": 5, "min_day": 9, "gap_days": 2},
	"ch3": {"min_reputation": 28, "min_done": 5, "min_day": 6, "gap_days": 2},
	"ch4": {"min_reputation": 30, "min_done": 5, "min_day": 13, "gap_days": 2},
	"ch5": {"min_reputation": 32, "min_done": 6, "min_day": 13, "gap_days": 2},
}

var _tree: SceneTree


func list(tree: SceneTree) -> Array:
	_tree = tree
	return [
		{"id": "T231", "name": "실제 일정 42일 줄 다이제스트: 기록 손 셋(calm · hurt · decline)이 골든과 줄마다 같다", "fn": t231_tale_walk_golden},
		{"id": "T232", "name": "StoryLine 순수 함수: 표시의 왕복 · 문의 조건 · 갈래 · 정산 · 다시 청함 · 돌려보냄 · 진행 · 문단", "fn": t232_story_line},
		{"id": "T233", "name": "장의 자원: 시험용 장의 왕복 · 실제 일정 · 이야기 · 의뢰의 새 칸이 비어 있다", "fn": t233_resources},
	]


func cleanup() -> void:
	_tree = null


func _expect(errs: Array[String], cond: bool, msg: String) -> void:
	if not cond:
		errs.append(msg)


func _flags(items: Array) -> PackedStringArray:
	return PackedStringArray(items)


func _chapters() -> Array[StoryChapter]:
	return Fixture.chapters(TEST_THRESHOLDS)


## 앞 장 하나(ch1)를 끝난 것으로 적은 flags: 첫날 6 · 해낸 수 3.
func _after_ch1(extra: Array = []) -> PackedStringArray:
	var out := _flags(extra)
	out.append(Line.done_flag("ch1", 6, "kept", 3))
	return Line.with_tally(out, 9)


func t231_tale_walk_golden() -> String:
	if not FileAccess.file_exists(GOLDEN_PATH):
		return "골든이 없다 %s (tests/run_story_walk.ps1 -Mode base -WriteGolden으로 쓴다)" % GOLDEN_PATH
	var want: PackedStringArray = []
	for line in FileAccess.get_file_as_string(GOLDEN_PATH).split("\n"):
		var clean := line.strip_edges()
		if clean != "":
			want.append(clean)
	var errs: Array[String] = []
	var got: PackedStringArray = []
	for hand in Walk.RECORD_HANDS:
		for row in Walk.walk(hand, WALK_DAYS, errs):
			got.append(Walk.digest_line(hand, row))
	if not errs.is_empty():
		return " / ".join(errs)
	if got.size() != want.size():
		errs.append("줄 수 %d (골든 %d)" % [got.size(), want.size()])
	for i in mini(got.size(), want.size()):
		if got[i] != want[i]:
			errs.append("%d째 줄이 다르다\n  지금: %s\n  골든: %s" % [i + 1, got[i], want[i]])
			break
	return "OK" if errs.is_empty() else " / ".join(errs)


# ================================================================ T232

func _state_of(flags: PackedStringArray, id: String) -> String:
	return str(Line.state(flags, StringName(id))["state"])


func _count_prefix(flags: PackedStringArray, prefix: String) -> int:
	var n := 0
	for flag in flags:
		if flag.begins_with(prefix):
			n += 1
	return n


func t232_story_line() -> String:
	var errs: Array[String] = []
	var chs := _chapters()

	# 표시의 왕복
	var open_text := Line.open_flag("ch1", 5, "base")
	_expect(errs, open_text == "story.open.ch1.5.base", "[왕복] open 글 %s" % open_text)
	_expect(errs, Line.open_flag("ch5", 17, "hand", 2) == "story.open.ch5.17.hand.2", "[왕복] 진 횟수 꼬리")
	_expect(errs, Line.done_flag("ch1", 6, "kept", 3) == "story.done.ch1.6.kept.3", "[왕복] done 글")
	var st := Line.state(_flags([Line.open_flag("ch5", 17, "hand", 2)]), &"ch5")
	_expect(errs, st["state"] == Line.OPEN and int(st["first"]) == 17 and st["branch"] == "hand" and int(st["losses"]) == 2, "[왕복] open을 읽음 %s" % str(st))
	st = Line.state(_flags([Line.done_flag("ch1", 6, "failed", 3)]), &"ch1")
	_expect(errs, st["state"] == Line.DONE and int(st["first"]) == 6 and st["end"] == "failed" and int(st["done_at"]) == 3, "[왕복] done을 읽음 %s" % str(st))
	_expect(errs, _state_of(_flags([open_text]), "ch2") == Line.NONE, "[왕복] 다른 장의 표시는 읽지 않는다")
	_expect(errs, _state_of(_flags(["story.open.ch1.x.base", "story.open.ch1.5"]), "ch1") == Line.NONE, "[왕복] 깨진 표시는 버린다")
	# 겹친 표시
	st = Line.state(_flags([open_text, Line.done_flag("ch1", 6, "kept", 3)]), &"ch1")
	_expect(errs, st["state"] == Line.DONE and st["end"] == "kept", "[겹침] done을 믿는다")
	st = Line.state(_flags([Line.open_flag("ch1", 5, "base"), Line.open_flag("ch1", 9, "hand")]), &"ch1")
	_expect(errs, st["state"] == Line.OPEN and int(st["first"]) == 9, "[겹침] open이 둘이면 첫날이 늦은 쪽")
	# 해낸 수
	var raw := _flags(["a"])
	var t3 := Line.with_tally(raw, 3)
	var t5 := Line.with_tally(t3, 5)
	_expect(errs, Line.tally(raw) == 0 and Line.tally(t3) == 3 and Line.tally(t5) == 5, "[해낸 수] 바꿔 적는다")
	_expect(errs, _count_prefix(t5, Line.TALLY_PREFIX) == 1 and raw.size() == 1 and t3.size() == 2, "[해낸 수] 표시는 하나 · 받은 flags는 그대로")
	_expect(errs, Line.tally(Line.with_tally(raw, 20000)) == 9999, "[해낸 수] 9999에서 멈춘다")

	# 문의 조건 하나씩
	var base := Line.with_tally(_flags(["keep_me"]), 3)
	var before := base.duplicate()
	var opened := Line.on_close(base, chs, 4, 24)
	_expect(errs, opened.has("story.open.ch1.5.base") and opened.has("keep_me"), "[문] 조건이 다 차면 열린다 %s" % str(opened))
	_expect(errs, base == before, "[문] 받은 flags를 고치지 않는다")
	_expect(errs, _state_of(Line.on_close(base, chs, 4, 23), "ch1") == Line.NONE, "[문] 평판이 모자라면 닫혀 있다")
	_expect(errs, _state_of(Line.on_close(Line.with_tally(base, 2), chs, 4, 24), "ch1") == Line.NONE, "[문] 해낸 수가 모자라면 닫혀 있다")
	_expect(errs, _state_of(Line.on_close(base, chs, 3, 24), "ch1") == Line.NONE, "[문] 날이 이르면 닫혀 있다")
	var gated := _chapters()
	gated[0].requires_flags = _flags(["gate"])
	_expect(errs, _state_of(Line.on_close(base, gated, 4, 24), "ch1") == Line.NONE, "[문] 플래그가 없으면 닫혀 있다")
	_expect(errs, _state_of(Line.on_close(Line.with_tally(_flags(["gate"]), 3), gated, 4, 24), "ch1") == Line.OPEN, "[문] 플래그가 있으면 열린다")
	# 앞 장이 끝난 뒤의 해낸 수(절대 누적이 아니다)
	var after := _after_ch1()
	_expect(errs, _state_of(Line.on_close(Line.with_tally(after, 7), chs, 8, 26), "ch2") == Line.NONE, "[문] 앞 장 뒤 4는 모자란다(누적 7이어도)")
	_expect(errs, Line.on_close(Line.with_tally(after, 8), chs, 8, 26).has("story.open.ch2.9.base"), "[문] 앞 장 뒤 5가 차면 열린다")
	_expect(errs, _state_of(Line.on_close(Line.with_tally(after, 9), chs, 7, 26), "ch2") == Line.NONE, "[문] min_day 앞의 날은 닫혀 있다")
	# 뜸(gap_days)만 따로
	var th: Dictionary = TEST_THRESHOLDS.duplicate(true)
	th["ch2"]["min_day"] = 0
	var gap_chs := Fixture.chapters(th)
	_expect(errs, _state_of(Line.on_close(after, gap_chs, 6, 26), "ch2") == Line.NONE, "[문] 앞 장 첫날 6 + 뜸 2 = 8 앞(첫날 7)은 닫혀 있다")
	_expect(errs, Line.on_close(after, gap_chs, 7, 26).has("story.open.ch2.8.base"), "[문] 첫날 8이면 열린다")
	# 한 폐점에 문 하나 · 앞 장이 안 끝나면 안 봄
	var rich := Line.on_close(Line.with_tally(_flags([]), 99), chs, 50, 99)
	_expect(errs, _count_prefix(rich, Line.OPEN_PREFIX) == 1 and rich.has("story.open.ch1.51.base"), "[문] 한 폐점에 문은 하나다 %s" % str(rich))
	var held := _flags([open_text, "story.tally.99"])
	_expect(errs, Line.on_close(held, chs, 50, 99) == held, "[문] 앞 장이 열려 있으면 다음 장을 보지 않는다")

	# 갈래
	var late_chs := _chapters()
	var b1 := StoryBranch.new()
	b1.id = &"hand"
	b1.requires_flags = _flags(["x"])
	b1.paragraph = "H"
	var b2 := StoryBranch.new()
	b2.id = &"late"
	b2.after_chapter = &"ch1"
	b2.after_end = "failed"
	b2.paragraph = "L"
	late_chs[1].branches.append(b1)
	late_chs[1].branches.append(b2)
	var failed1 := _flags([Line.done_flag("ch1", 6, "failed", 3)])
	var kept1 := _flags([Line.done_flag("ch1", 6, "kept", 3)])
	_expect(errs, Line.pick_branch(late_chs[1], _flags([])) == "base", "[갈래] 맞는 것이 없으면 base")
	_expect(errs, Line.pick_branch(late_chs[1], _flags(["x"])) == "hand", "[갈래] 플래그 갈래")
	_expect(errs, Line.pick_branch(late_chs[1], failed1) == "late", "[갈래] 앞 장의 끝 갈래")
	_expect(errs, Line.pick_branch(late_chs[1], kept1) == "base", "[갈래] 앞 장의 끝이 다르면 base")
	var both := failed1.duplicate()
	both.append("x")
	_expect(errs, Line.pick_branch(late_chs[1], both) == "hand", "[갈래] 첫 맞음이 이긴다")
	_expect(errs, Line.pick_branch(chs[1], _flags(["x"])) == "base", "[갈래] 갈래가 없는 장은 base")
	var door := Line.on_close(Line.with_tally(_flags(["x", Line.done_flag("ch1", 6, "kept", 3)]), 9), late_chs, 8, 26)
	_expect(errs, door.has("story.open.ch2.9.hand"), "[갈래] 열릴 때 굳는다 %s" % str(door))
	var drifted := door.duplicate()
	drifted.append(Line.done_flag("zz", 1, "failed", 1))
	_expect(errs, str(Line.state(drifted, &"ch2")["branch"]) == "hand", "[갈래] 뒤의 플래그에 흔들리지 않는다")

	# 정산
	var open1 := Line.with_tally(_flags([open_text]), 4)
	var kept_out := Line.on_settle(open1, chs, &"key1", true, 6)
	st = Line.state(kept_out, &"ch1")
	_expect(errs, st["state"] == Line.DONE and st["end"] == "kept" and int(st["first"]) == 5 and int(st["done_at"]) == 4, "[정산] 해냄은 kept · 꼬리는 지금의 해낸 수 %s" % str(st))
	_expect(errs, _count_prefix(kept_out, Line.OPEN_PREFIX) == 0 and open1.has(open_text), "[정산] open은 done으로 바뀌고 받은 flags는 그대로")
	_expect(errs, Line.on_settle(open1, chs, &"side2", true, 6) == open1, "[정산] 곁 이야기는 장을 건드리지 않는다")
	_expect(errs, Line.on_settle(open1, chs, &"other", true, 6) == open1, "[정산] 장 밖 이야기는 건드리지 않는다")
	_expect(errs, Line.on_settle(kept_out, chs, &"key1", true, 7) == kept_out, "[정산] 끝난 장은 그대로")
	_expect(errs, str(Line.state(Line.on_settle(open1, chs, &"key1", false, 6), &"ch1")["end"]) == "failed", "[정산] 다시 청하지 않는 장은 못 해내면 failed")
	# 다시 청함(5장 꼴)
	var open5 := Line.with_tally(_flags([Line.open_flag("ch5", 13, "base")]), 7)
	var lost1 := Line.on_settle(open5, chs, &"key5", false, 14)
	st = Line.state(lost1, &"ch5")
	_expect(errs, st["state"] == Line.OPEN and int(st["first"]) == 17 and int(st["losses"]) == 1 and st["branch"] == "base", "[다시 청함] 첫 패는 사흘 뒤 · 진 횟수 1 %s" % str(st))
	var lost2 := Line.on_settle(lost1, chs, &"key5", false, 17)
	st = Line.state(lost2, &"ch5")
	_expect(errs, st["state"] == Line.OPEN and int(st["first"]) == 20 and int(st["losses"]) == 2, "[다시 청함] 둘째 패 %s" % str(st))
	_expect(errs, _count_prefix(lost2, Line.OPEN_PREFIX) == 1, "[다시 청함] 표시는 하나")
	st = Line.state(Line.on_settle(lost2, chs, &"key5", false, 20), &"ch5")
	_expect(errs, st["state"] == Line.DONE and st["end"] == "failed" and int(st["first"]) == 20, "[다시 청함] 둘 다 지면 failed %s" % str(st))
	st = Line.state(Line.on_settle(lost1, chs, &"key5", true, 17), &"ch5")
	_expect(errs, st["state"] == Line.DONE and st["end"] == "kept" and int(st["first"]) == 17, "[다시 청함] 다시 청한 판을 해내면 kept")

	# 돌려보냄
	var closed_key := open1.duplicate()
	closed_key.append("tale_closed.key1")
	st = Line.state(Line.on_decline(closed_key, chs, &"key1"), &"ch1")
	_expect(errs, st["state"] == Line.DONE and st["end"] == "declined" and int(st["done_at"]) == 4, "[돌려보냄] 닫히면 declined %s" % str(st))
	_expect(errs, Line.on_decline(open1, chs, &"key1") == open1, "[돌려보냄] 닫히지 않으면 장은 열린 채")
	var later_key := open1.duplicate()
	later_key.append("tale_later.key1.9")
	_expect(errs, Line.on_decline(later_key, chs, &"key1") == later_key, "[돌려보냄] 더 찾아오면 열린 채")
	var closed_side := open1.duplicate()
	closed_side.append("tale_closed.side2")
	_expect(errs, Line.on_decline(closed_side, chs, &"side2") == closed_side, "[돌려보냄] 곁 이야기는 장을 건드리지 않는다")

	# 진행
	var pre := Line.with_tally(_flags([]), 3)
	var pg := Line.progress(pre, chs, 3, 25)
	_expect(errs, pg.get("chapter", "") == "ch1" and int(pg["reputation_need"]) == 24 and int(pg["done"]) == 3 and int(pg["day_need"]) == 5, "[진행] 다음 장의 값 %s" % str(pg))
	_expect(errs, pg["all_but_day"] == true, "[진행] 날만 막으면 all_but_day")
	_expect(errs, Line.progress(pre, chs, 4, 25)["all_but_day"] == false, "[진행] 날이 되면 all_but_day가 아니다")
	_expect(errs, Line.progress(pre, chs, 3, 23)["all_but_day"] == false, "[진행] 평판도 모자라면 아니다")
	pg = Line.progress(after, chs, 6, 26)
	_expect(errs, pg.get("chapter", "") == "ch2" and int(pg["done"]) == 6 and int(pg["day_need"]) == 9, "[진행] 앞 장 뒤의 해낸 수와 날 %s" % str(pg))
	_expect(errs, Line.progress(held, chs, 4, 25).is_empty(), "[진행] 열린 장이 있으면 비어 있다")

	# 문단
	var open_hand := _flags([Line.open_flag("ch2", 9, "hand")])
	_expect(errs, Line.paragraph(late_chs[1], open_hand) == "H", "[문단] 굳힌 갈래의 문단")
	_expect(errs, Line.paragraph(late_chs[1], _flags([Line.open_flag("ch2", 9, "base")])) == "", "[문단] base는 빈 글")
	_expect(errs, Line.paragraph(chs[4], _flags([Line.open_flag("ch5", 17, "base", 1)])) == "한 번 졌다", "[문단] 다시 청한 판 1")
	_expect(errs, Line.paragraph(chs[4], _flags([Line.open_flag("ch5", 20, "base", 2)])) == "두 번 졌다", "[문단] 다시 청한 판 2")
	_expect(errs, Line.paragraph(late_chs[1], _flags([Line.done_flag("ch2", 9, "kept", 5)])) == "", "[문단] 끝난 장은 빈 글")

	# 끝
	var all_done := _flags([])
	for i in 4:
		all_done.append(Line.done_flag("ch%d" % (i + 1), 5 + i, "kept", 3 + i))
	_expect(errs, not Line.finished(all_done, chs) and Line.ending(all_done, chs) == "", "[끝] 마지막 장이 안 끝나면 끝이 아니다")
	all_done.append(Line.done_flag("ch5", 20, "declined", 9))
	_expect(errs, Line.finished(all_done, chs) and Line.ending(all_done, chs) == "declined", "[끝] 마지막 장의 끝")
	_expect(errs, not Line.finished(_flags([]), []), "[끝] 장이 없으면 끝이 아니다")

	# 글자 규칙
	_expect(errs, Line.id_ok("ch_1", 24) and not Line.id_ok("Ch1", 24) and not Line.id_ok("a.b", 24) and not Line.id_ok("", 24), "[글자] id 규칙")
	_expect(errs, Line.id_ok("abcdefgh", 8) and not Line.id_ok("abcdefghi", 8), "[글자] 길이 규칙")
	return "OK" if errs.is_empty() else " / ".join(errs)


# ================================================================ T233

func t233_resources() -> String:
	var errs: Array[String] = []
	var sample := load(SAMPLE_PATH) as StoryChapter
	if sample == null:
		return "시험용 장을 읽지 못함 %s" % SAMPLE_PATH
	_check_sample(errs, sample, "불러옴")
	var out_path := "user://story_sample_t233.tres"
	var saved := ResourceSaver.save(sample, out_path)
	_expect(errs, saved == OK, "[왕복] 저장 실패 %d" % saved)
	if saved == OK:
		var again := ResourceLoader.load(out_path, "", ResourceLoader.CACHE_MODE_IGNORE) as StoryChapter
		if again == null:
			errs.append("[왕복] 다시 읽지 못함")
		else:
			_check_sample(errs, again, "왕복")
		DirAccess.remove_absolute(ProjectSettings.globalize_path(out_path))
	var schedule := load("res://data/day_schedule.tres") as DaySchedule
	_expect(errs, schedule != null and schedule.chapters.is_empty(), "[실제] 일정의 chapters가 비어 있지 않다")
	if schedule != null:
		for tale in schedule.tales:
			_expect(errs, tale.chapter == &"" and tale.chapter_wait_days == 0, "[실제] 이야기 %s의 장 칸이 비어 있지 않다" % String(tale.id))
	for commission in CommissionLibrary.load_tree(COMMISSION_DIR):
		_expect(errs, commission.success_flags.is_empty(), "[실제] 의뢰 %s의 success_flags가 비어 있지 않다" % commission.client_name)
	return "OK" if errs.is_empty() else " / ".join(errs)


func _check_sample(errs: Array[String], chapter: StoryChapter, tag: String) -> void:
	_expect(errs, chapter.id == &"sample" and chapter.title == "시험용 장" and chapter.key_tale == &"sample_key", "[%s] 이름 칸" % tag)
	_expect(errs, chapter.side_tales.size() == 1 and chapter.side_tales[0] == &"sample_side", "[%s] 곁 이야기" % tag)
	_expect(errs, chapter.min_reputation == 24 and chapter.min_done == 3 and chapter.min_day == 5 and chapter.gap_days == 2, "[%s] 문턱 칸" % tag)
	_expect(errs, chapter.requires_flags == PackedStringArray(["sample_gate"]), "[%s] requires_flags" % tag)
	_expect(errs, chapter.retry_limit == 2 and chapter.retry_wait_days == 3 and chapter.retry_paragraphs.size() == 2, "[%s] 다시 청함 칸" % tag)
	_expect(errs, chapter.prologue_text == "서장의 글" and chapter.prologue_resume_text == "다시 이어 가는 글", "[%s] 서장 글" % tag)
	if chapter.branches.size() != 2:
		errs.append("[%s] 갈래가 둘이 아니다(%d)" % [tag, chapter.branches.size()])
		return
	var first := chapter.branches[0]
	var second := chapter.branches[1]
	_expect(errs, first.id == &"hand" and first.requires_flags == PackedStringArray(["sample_flag"]) and first.paragraph == "첫 갈래의 문단", "[%s] 첫 갈래" % tag)
	_expect(errs, second.id == &"late" and second.after_chapter == &"sample_prev" and second.after_end == "failed" and second.paragraph == "둘째 갈래의 문단", "[%s] 둘째 갈래" % tag)
