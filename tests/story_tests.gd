extends RefCounted
## T231~: 이야기의 틀(계획 065). T231은 실제 일정을 기록 손 셋으로 42일 걸은 줄 다이제스트를 골든과 견준다(결정 1592).
## 걷기 도구의 install_hand는 부르지 않는다(러너 토큰만 — 결정 1591). 골든은 tests/run_story_walk.ps1 -Mode base -WriteGolden이 쓴다.

const Walk := preload("res://tests/story_walk.gd")

const Fixture := preload("res://tests/story_fixture.gd")
const Line := preload("res://scripts/story/story_line.gd")
const Borrowed := preload("res://tests/borrowed_hands.gd")
const Session := preload("res://scripts/game_session.gd")
const Old14 := preload("res://tests/old14.gd")
const Tables := preload("res://tests/story_tables.gd")
const StorySave := preload("res://tests/story_save.gd")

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
## 실제 일정을 쥐고 있는다 — 자원 캐시는 약한 참조라 놓으면 다음 load가 새로 읽는다.
var _base_schedule: DaySchedule


## 점수 0의 조건(진 판).
class ZeroScore extends CommissionCondition:
	func evaluate(_record: DuelRecord) -> int:
		return 0


func list(tree: SceneTree) -> Array:
	_tree = tree
	return [
		{"id": "T231", "name": "실제 일정 42일 줄 다이제스트: 기록 손 셋(calm · hurt · decline)이 골든과 줄마다 같다", "fn": t231_tale_walk_golden},
		{"id": "T232", "name": "StoryLine 순수 함수: 표시의 왕복 · 문의 조건 · 갈래 · 정산 · 다시 청함 · 돌려보냄 · 진행 · 문단", "fn": t232_story_line},
		{"id": "T233", "name": "장의 자원: 시험용 장의 왕복 · 실제 일정 · 이야기 · 의뢰의 새 칸이 비어 있다", "fn": t233_resources},
		{"id": "T234", "name": "장의 손님의 자리(순수 함수): 장 표시 없음 · 열쇠의 머리 · 마감 · 밀림 · 같은 의뢰인 · 곁 이야기 · 1579의 칸 · 다시 청함 · 손님 수", "fn": t234_chapter_line},
		{"id": "T235", "name": "하루의 셈(DayState): 문 · 저장 뒤 열쇠 · 해낸 수 · success_flags · 거절 세 번 · 5장 꼴 · 꺼짐 · 옛 저장", "fn": t235_day_state},
		{"id": "T236", "name": "표시 예산: 최악 무리 + 상한(4096)까지의 저장 왕복 · 장 상태 · 상한 다음 것 버림 · 실제 데이터의 수는 상한의 절반 이하", "fn": t236_flag_budget},
		{"id": "T237", "name": "먼저 만난다: 장의 min_day가 열쇠 상대(와 빌린 손 주인)가 처음 서는 날 + 1 이상", "fn": t237_met_first},
		{"id": "T238", "name": "인물 겹침: 장 · 연계 이야기의 되풀이 인물은 까닭 목록에 있다", "fn": t238_no_overlap},
		{"id": "T239", "name": "장 이야기의 데이터 규칙 ①~⑩: 실제 · 시험용 통과, 규칙마다 어긴 사본을 잡는다", "fn": t239_chapter_tale_rules},
		{"id": "T407", "name": "실제 일정의 장 문 칸 표(075c): 다섯 장의 id 차례 · 칸 값 · 매듭 목표 · 먼저 만난다 · 날의 순서와 한도", "fn": t407_real_gates},
	]


func cleanup() -> void:
	_tree = null
	_base_schedule = null


func _expect(errs: Array[String], cond: bool, msg: String) -> void:
	if not cond:
		errs.append(msg)


func _flags(items: Variant) -> PackedStringArray:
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
	var old := Old14.schedule()
	for hand in Walk.RECORD_HANDS:
		for row in Walk.walk(hand, WALK_DAYS, errs, old):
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
	_expect(errs, Line.on_close(held, chs, 50, 99) == Line.with_marks(held, chs), "[문] 앞 장이 열려 있으면 다음 장을 보지 않는다")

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
	_expect(errs, schedule != null and schedule.chapters.size() == 13 and schedule.chapters[0].id == &"sheath" and schedule.chapters[1].id == &"hearing" and schedule.chapters[2].id == &"ledger" and schedule.chapters[3].id == &"scar" and schedule.chapters[4].id == &"edict" and schedule.chapters[5].id == &"circuit" and schedule.chapters[6].id == &"purse" and schedule.chapters[7].id == &"league" and schedule.chapters[8].id == &"rite" and schedule.chapters[9].id == &"draft" and schedule.chapters[10].id == &"unended" and schedule.chapters[11].id == &"posted" and schedule.chapters[12].id == &"signs", "[실제] 일정의 chapters가 실제 장 열셋(sheath · hearing · ledger · scar · edict · circuit · purse · league · rite · draft · unended · posted · signs)이 아니다")
	if schedule != null:
		# 장의 이야기 열여섯: 열쇠 여섯(대기 0)과 곁 열 — 곁 여섯은 장 묶음 연계 ⑤ · ⑦(계획 076c · 083)
		var chapter_of := {"sheath_adele": &"sheath", "hearing_anselmo": &"hearing", "market_silvio": &"hearing", "ledger_serafina": &"ledger", "amends_leandro": &"ledger", "scar_nino": &"scar", "guild_matteo": &"scar", "edict_anselmo": &"edict", "dyers_1": &"hearing", "dyers_2": &"hearing", "dyers_3": &"hearing", "appeal_1": &"ledger", "appeal_2": &"ledger", "appeal_3": &"ledger", "circuit_adele": &"circuit", "circuit_prudenza": &"circuit", "purse_nella": &"purse", "purse_tomaso": &"purse", "league_serafina": &"league", "league_leandro": &"league", "rite_anselmo": &"rite", "rite_lamberto": &"rite", "draft_nino": &"draft", "draft_oddone": &"draft", "unended_zanobi": &"unended", "posted_nino": &"posted", "signs_modesto": &"signs", "signs_vincenza": &"signs"}
		var side_ids := ["market_silvio", "amends_leandro", "guild_matteo", "dyers_1", "dyers_2", "dyers_3", "appeal_1", "appeal_2", "appeal_3", "circuit_prudenza", "purse_tomaso", "league_leandro", "rite_lamberto", "draft_oddone", "signs_vincenza"]
		for tale in schedule.tales:
			var want_chapter: StringName = chapter_of.get(String(tale.id), &"")
			_expect(errs, tale.chapter == want_chapter and (tale.chapter_wait_days > 0 if side_ids.has(String(tale.id)) else tale.chapter_wait_days == 0), "[실제] 이야기 %s의 장 칸이 기대와 다르다(장의 이야기는 sheath_adele · hearing_anselmo · market_silvio · ledger_serafina · amends_leandro · scar_nino · guild_matteo · edict_anselmo · dyers_1 · dyers_2 · dyers_3 · appeal_1 · appeal_2 · appeal_3 · circuit_adele · circuit_prudenza 열여섯)" % String(tale.id))
	# 궂은일 둘(noble_baker · noble_ledger)만 해냄에 story.oath_bent를 적고 나머지는 비어 있다(계획 068b 1820)
	for commission in CommissionLibrary.load_tree(COMMISSION_DIR):
		var file := commission.resource_path.get_file()
		var want_flags := PackedStringArray(["story.oath_bent"]) if file == "noble_baker.tres" or file == "noble_ledger.tres" else PackedStringArray()
		# 계획 094 2243 · 2244 — 되풀이 사본의 해냄 표시
		var kept_marks := {"sister_sword.tres": "sister_sword_kept", "clara_mask.tres": "clara_mask_kept", "clara_mask_s1_failed.tres": "clara_mask_kept", "carnival_3.tres": "carnival_kept", "veteran_4.tres": "veteran_kept", "dojo_4.tres": "dojo_kept", "town_gown_4.tres": "town_gown_kept", "draper_silk.tres": "draper_silk_kept", "inn_3.tres": "inn_kept", "letter_4.tres": "letter_kept", "leaflet_4.tres": "leaflet_kept", "marketday_4.tres": "marketday_kept", "vineyard_4.tres": "vineyard_kept", "ferry_4.tres": "ferry_kept", "lastsheath_3.tres": "lastsheath_kept", "widow_4.tres": "widow_kept", "debt_4.tres": "debt_kept", "fair_3.tres": "fair_kept", "cartello_4.tres": "cartello_kept", "deposito_3.tres": "deposito_kept"}  # 130(3187) — 계획 106 2865 — 096 2536 — 에밀리오 묶음의 해냄 표시
		if kept_marks.has(file):
			want_flags = PackedStringArray([String(kept_marks[file])])
		_expect(errs, commission.success_flags == want_flags, "[실제] 의뢰 %s(%s)의 success_flags가 기대와 다르다 %s" % [commission.client_name, file, str(commission.success_flags)])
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


# ================================================================ T234

func _plain(client: String) -> Commission:
	var commission := Commission.new()
	commission.client_name = client
	return commission


func _data_of(items: Array, guests := 0) -> DayData:
	var typed: Array[Commission] = []
	for item in items:
		typed.append(item as Commission)
	var data := DayData.new()
	data.commissions = typed
	data.base_guests = guests
	return data


func _names(data: DayData) -> PackedStringArray:
	var out := PackedStringArray()
	for commission in data.commissions:
		out.append(commission.client_name)
	return out


## 장 밖의 이야기(목록에 서는 이야기나 다시 오는 이야기).
func _ordinary(id: String, client: String, from_day: int, until_day := 0) -> TaleData:
	var tale := TaleData.new()
	tale.id = StringName(id)
	tale.commission = _plain(client)
	tale.from_day = from_day
	tale.until_day = until_day
	return tale


func _world(extra: Array = []) -> Array:
	var out: Array = []
	out.append_array(Fixture.tales(_chapters()))
	out.append_array(extra)
	return out


func _line(base: DayData, tales: Array, flags: PackedStringArray, day: int) -> Dictionary:
	return TaleLine.build(base, tales, flags, day, 3, 1)


func _tale_in(tales: Array, id: String) -> TaleData:
	for entry in tales:
		var tale := entry as TaleData
		if tale != null and String(tale.id) == id:
			return tale
	return null


func t234_chapter_line() -> String:
	var errs: Array[String] = []
	var plain4 := ["R1", "R2", "R3", "R4"]
	var base4 := _data_of([_plain("R1"), _plain("R2"), _plain("R3"), _plain("R4")])
	var open1 := _flags([Line.open_flag("ch1", 5, "base")])
	var done1 := _flags([Line.done_flag("ch1", 5, "kept", 3)])

	# ① 장 표시가 없으면 장 이야기는 어디에도 서지 않는다
	var world := _world()
	for day in [5, 12, 20]:
		var out := _line(base4, world, _flags([]), day)
		_expect(errs, _names(out["data"] as DayData) == PackedStringArray(plain4), "[①] %d일차 줄이 바탕 그대로가 아니다 %s" % [day, str(_names(out["data"] as DayData))])
		_expect(errs, (out["chapter"] as PackedStringArray).is_empty() and (out["returned"] as PackedStringArray).is_empty(), "[①] %d일차 chapter · returned가 비어 있지 않다" % day)
		_expect(errs, out["data"] == base4, "[①] %d일차 data가 받은 바탕 그 객체가 아니다" % day)
	var stray := _flags(["tale_missed.key1", "tale_missed.side2"])
	_expect(errs, not TaleLine.is_unfinished(_tale_in(world, "key1"), stray, 9) and TaleLine.waiting(world, stray, 11) == 0, "[⑦ 떠도는 표시] 장 표시가 없으면 서지 않고 세지도 않는다")
	_expect(errs, _names(_line(base4, world, stray, 11)["data"] as DayData) == PackedStringArray(plain4), "[⑦ 떠도는 표시] 줄이 그대로다")

	# ② 열쇠의 첫날: 머리 · 그날 다시 온 이야기는 서지 않고 다음 날 선다
	var missed_m := _ordinary("m", "M", 2)
	var world_m := _world([missed_m])
	var m_flags := _flags(["tale_missed.m"])
	var out2 := _line(base4, world_m, _flags(open1 + m_flags), 5)
	var names2 := _names(out2["data"] as DayData)
	_expect(errs, names2 == PackedStringArray(["의뢰인 1", "R1", "R2", "R3", "R4"]), "[②] 열쇠가 머리 · 다시 온 이야기는 없음 %s" % str(names2))
	_expect(errs, out2["chapter"] == PackedStringArray(["key1"]) and (out2["returned"] as PackedStringArray).is_empty(), "[②] chapter · returned %s %s" % [str(out2["chapter"]), str(out2["returned"])])
	var names2b := _names(_line(base4, world_m, _flags(done1 + m_flags), 6)["data"] as DayData)
	_expect(errs, names2b.has("M") and names2b.find("M") <= 2 and names2b[0] == "R1", "[②] 다음 날 다시 온 이야기가 선다 %s" % str(names2b))

	# ③ 마감 날과 겹치면 마감이 머리 · 열쇠가 둘째
	var keeper_n := _ordinary("n", "N", 5)
	var deadline_d := _ordinary("d", "D", 2, 5)
	var world3 := _world([keeper_n, deadline_d])
	var base3 := _data_of([_plain("R1"), keeper_n.commission, _plain("R3")])
	var names3 := _names(_line(base3, world3, _flags(open1 + _flags(["tale_missed.d"])), 5)["data"] as DayData)
	_expect(errs, names3 == PackedStringArray(["D", "의뢰인 1", "R1", "N", "R3"]), "[③] 마감이 머리 · 열쇠가 둘째 %s" % str(names3))

	# ④ 머리 셋이 다 아직 안 한 이야기인 날: 셋째가 밀리고 폐점 뒤 tale_missed로 다음 날 다시 선다
	var n1 := _ordinary("n1", "N1", 5)
	var n2 := _ordinary("n2", "N2", 5)
	var n3 := _ordinary("n3", "N3", 5)
	var world4 := _world([n1, n2, n3])
	var base_n := _data_of([n1.commission, n2.commission, n3.commission, _plain("R4")])
	var names4 := _names(_line(base_n, world4, open1, 5)["data"] as DayData)
	_expect(errs, names4 == PackedStringArray(["의뢰인 1", "N1", "N2", "N3", "R4"]), "[④] 셋째가 결투 자리 밖으로 밀림 %s" % str(names4))
	var closed4 := TaleLine.on_close(open1, world4, ["key1", "n1", "n2"], 5)
	_expect(errs, closed4.has("tale_missed.n3") and not closed4.has("tale_missed.n1") and not closed4.has("tale_missed.key1"), "[④] 밀린 셋째만 tale_missed %s" % str(closed4))
	var names4b := _names(_line(base4, world4, _flags(done1 + _flags(["tale_missed.n3"])), 6)["data"] as DayData)
	_expect(errs, names4b.has("N3"), "[④] 다음 날 N3가 다시 선다 %s" % str(names4b))

	# ⑤ 같은 의뢰인은 그날 줄에서 빠진다(되풀이 손님도 아직 안 한 이야기도)
	var base5 := _data_of([_plain("R1"), _plain("R2"), _plain("의뢰인 1"), _plain("R4")])
	var names5 := _names(_line(base5, world, open1, 5)["data"] as DayData)
	_expect(errs, names5 == PackedStringArray(["의뢰인 1", "R1", "R2", "R4"]), "[⑤] 되풀이 손님이 빠진다 %s" % str(names5))
	var dup := _ordinary("nx", "의뢰인 1", 5)
	var world5 := _world([dup])
	var names5b := _names(_line(_data_of([_plain("R1"), dup.commission, _plain("R3")]), world5, open1, 5)["data"] as DayData)
	_expect(errs, names5b == PackedStringArray(["의뢰인 1", "R1", "R3"]), "[⑤] 아직 안 한 이야기도 빠진다 %s" % str(names5b))
	_expect(errs, TaleLine.on_close(open1, world5, ["key1"], 5).has("tale_missed.nx"), "[⑤] 뺀 이야기는 tale_missed로 다른 날 선다")

	# ⑥ 곁 이야기: 첫날(장의 첫날 + 2)에 다시 온 이야기의 몫 · 차례는 마감 다음 · 다른 다시 온 이야기 앞
	var deadline11 := _ordinary("d", "D", 2, 11)
	var world6 := _world([missed_m, deadline11])
	var done12 := _flags(done1 + _flags([Line.done_flag("ch2", 9, "kept", 8), "tale_missed.d", "tale_missed.m"]))
	var base3r := _data_of([_plain("R1"), _plain("R2"), _plain("R3")])
	var out6 := _line(base3r, world6, done12, 11)
	var names6 := _names(out6["data"] as DayData)
	_expect(errs, names6.slice(0, 3) == PackedStringArray(["R1", "D", "곁 손님 2"]) and not names6.has("M"), "[⑥] 마감 다음 · 다른 다시 온 이야기 앞 %s" % str(names6))
	_expect(errs, (out6["chapter"] as PackedStringArray).is_empty(), "[⑥] 곁 이야기는 장의 손님이 아니다(머리 자리 아님)")

	# ⑦ 1579의 칸
	var side2 := _tale_in(world, "side2")
	var declined2 := _flags(done1 + _flags([Line.done_flag("ch2", 9, "declined", 8)]))
	_expect(errs, TaleLine.first_day(side2, declined2) == 11 and TaleLine.is_unfinished(side2, declined2, 11), "[⑦ 가] 장이 거절로 끝나도 곁의 첫날이 done에서 읽힌다")
	_expect(errs, TaleLine.first_day(_tale_in(world, "key2"), declined2) == 9, "[⑦ 가] 열쇠의 첫날은 장의 첫날")
	var missed11 := TaleLine.on_close(declined2, world, [], 11)
	_expect(errs, missed11.has("tale_missed.side2"), "[⑦] 첫날에 못 만난 곁 이야기는 tale_missed")
	var names7 := _names(_line(base3r, world, missed11, 12)["data"] as DayData)
	_expect(errs, names7.has("곁 손님 2"), "[⑦] 다음 날부터 다시 선다 %s" % str(names7))
	var settled12 := _flags(done1 + _flags([Line.done_flag("ch2", 9, "kept", 8), "tale_missed.m"]))
	_expect(errs, _names(_line(base3r, world_m, settled12, 12)["data"] as DayData).has("M"), "[⑦ 나] 곁이 끝난 다음 날 다른 다시 온 이야기가 선다")
	var open2_later := _flags(done1 + _flags([Line.open_flag("ch2", 9, "base"), "tale_later.key2.11"]))
	var names7c := _names(_line(base3r, world, open2_later, 11)["data"] as DayData)
	_expect(errs, names7c.has("곁 손님 2") and not names7c.has("의뢰인 2"), "[⑦ 다] 곁의 첫날에는 곁이 서고 열쇠는 기다린다 %s" % str(names7c))
	var names7d := _names(_line(base3r, world, open2_later, 12)["data"] as DayData)
	_expect(errs, names7d.has("의뢰인 2"), "[⑦ 다] 다음 날 열쇠가 다시 온다 %s" % str(names7d))

	# ⑧ 다시 청한 첫날에 열쇠가 다시 머리
	var retry := _flags(done1 + _flags([Line.open_flag("ch5", 17, "base", 1)]))
	var out8 := _line(base4, world, retry, 17)
	_expect(errs, _names(out8["data"] as DayData)[0] == "의뢰인 5" and out8["chapter"] == PackedStringArray(["key5"]), "[⑧] 다시 청한 첫날 열쇠가 머리 %s" % str(_names(out8["data"] as DayData)))
	_expect(errs, _names(_line(base4, world, retry, 16)["data"] as DayData) == PackedStringArray(plain4), "[⑧] 그 전날에는 서지 않는다")

	# ⑨ 손님 수: 끼운 손님과 같은 꼴(바탕 + 1 이하 · base_guests는 그대로)
	var guest_base := _data_of([_plain("R1"), _plain("R2"), _plain("R3")], 4)
	var built9 := _line(guest_base, world, open1, 5)["data"] as DayData
	_expect(errs, built9.commissions.size() == 4 and built9.base_guests == 4, "[⑨] 열쇠가 서면 하나 늘고 base_guests는 그대로 %d %d" % [built9.commissions.size(), built9.base_guests])
	var dup_base := _data_of([_plain("R1"), _plain("의뢰인 1"), _plain("R3")], 4)
	var built9b := _line(dup_base, world, open1, 5)["data"] as DayData
	_expect(errs, built9b.commissions.size() <= 4 and built9b.base_guests == 4, "[⑨] 같은 의뢰인이 빠지면 늘지 않는다(%d)" % built9b.commissions.size())
	return "OK" if errs.is_empty() else " / ".join(errs)


# ================================================================ T235 · T236 (DayState)

func _base() -> DaySchedule:
	if _base_schedule == null:
		_base_schedule = Old14.schedule()
	return _base_schedule


## 실제 일정의 days · tales에 시험용 장을 더한 새 일정(실제 자원은 고치지 않는다).
func _story_schedule(thresholds: Dictionary) -> DaySchedule:
	return Fixture.schedule(_base(), thresholds)


## 장 2의 문턱을 비운 표(장 1이 끝나면 곧 장 2의 문이 열린다).
func _easy() -> Dictionary:
	var th: Dictionary = TEST_THRESHOLDS.duplicate(true)
	th["ch2"] = {"min_reputation": 0, "min_done": 0, "min_day": 0, "gap_days": 0}
	return th


func _new_day(schedule: DaySchedule, economy: EconomyRules = null) -> DayState:
	var rules: EconomyRules = economy if economy != null else (load(Session.ECONOMY_PATH) as EconomyRules)
	return DayState.new(rules, load(Session.DAY_PATH) as DayData, load(Session.CATALOG_PATH) as UpgradeCatalog,
		schedule, load(Session.REPUTATION_PATH) as ReputationRules)


func _morning(day_number: int, reputation: int, flags: PackedStringArray) -> Dictionary:
	return {"version": DayState.SAVE_VERSION, "day": day_number, "money": 0, "owned": [], "reputation": reputation, "dice_seed": 7, "flags": Array(flags)}


func _day_at(schedule: DaySchedule, day_number: int, reputation: int, flags: PackedStringArray, economy: EconomyRules = null) -> DayState:
	var day := _new_day(schedule, economy)
	day.restore(_morning(day_number, reputation, flags))
	return day


func _calm() -> DuelRecord:
	var rec := DuelRecord.new()
	rec.ended = true
	rec.end_reason = DuelTypes.EndReason.TIME_UP
	rec.elapsed = 40.0
	return rec


## 하루를 치른다: 장의 이야기는 맡고(mode "accept") 또는 돌려보내고("decline"), 장 밖 손님은 모두 돌려보낸다. 만난 장 이야기의 id를 돌려준다.
func _play(day: DayState, mode := "accept") -> PackedStringArray:
	var met := PackedStringArray()
	var guard := 0
	while day.phase != DayState.Phase.CLOSING and guard < 40:
		guard += 1
		if day.phase == DayState.Phase.COUNTER:
			var tale := TaleLine.find(day.schedule.tales, day.data.commissions[day.index])
			var in_story := tale != null and tale.chapter != &""
			if in_story:
				met.append(String(tale.id))
			if in_story and mode != "decline":
				day.accept()
				day.finish_duel(_calm())
			else:
				day.decline()
		elif day.phase == DayState.Phase.SETTLEMENT:
			day.proceed()
		else:
			break
	return met


## 목록의 의뢰를 모두 맡아 치른다(작은 일정용).
func _play_all(day: DayState) -> void:
	var guard := 0
	while day.phase != DayState.Phase.CLOSING and guard < 40:
		guard += 1
		if day.phase == DayState.Phase.COUNTER:
			day.accept()
			day.finish_duel(_calm())
		elif day.phase == DayState.Phase.SETTLEMENT:
			day.proceed()
		else:
			break


func _count_story(flags: PackedStringArray) -> int:
	return _count_prefix(flags, "story.")


func _mini_schedule(commissions: Array, with_story: bool, thresholds := {}) -> DaySchedule:
	var typed: Array[Commission] = []
	for item in commissions:
		typed.append(item as Commission)
	var data := DayData.new()
	data.commissions = typed
	var built := DaySchedule.new()
	built.days.append(data)
	if with_story:
		var chapter_list := Fixture.chapters(thresholds)
		built.chapters.append_array(chapter_list)
		built.tales.append_array(Fixture.tales(chapter_list))
	return built


func _scored(client: String, points: int, success_flag := "") -> Commission:
	var commission := _plain(client)
	var conditions: Array[CommissionCondition] = []
	if points > 0:
		conditions.append(Fixture.FixedScore.new())
	else:
		conditions.append(ZeroScore.new())
	commission.conditions = conditions
	commission.base_reward = 10
	commission.tip_max = 5
	if success_flag != "":
		commission.success_flags = PackedStringArray([success_flag])
	return commission


func _lose(schedule: DaySchedule, tale_id: String, success_flag: String) -> void:
	var tale := _tale_in(schedule.tales, tale_id)
	var conditions: Array[CommissionCondition] = [ZeroScore.new()]
	tale.commission.conditions = conditions
	tale.commission.success_flags = PackedStringArray([success_flag])


func _json_morning(day: DayState) -> Dictionary:
	var parsed: Variant = JSON.parse_string(JSON.stringify(day.saved_state()))
	return parsed as Dictionary if parsed is Dictionary else {}


func t235_day_state() -> String:
	var errs: Array[String] = []

	# 문이 열리고, 저장 · 불러오기 뒤 다음 아침 열쇠가 첫 손님이다
	var sched := _story_schedule(TEST_THRESHOLDS)
	_tale_in(sched.tales, "key1").commission.success_flags = PackedStringArray(["key1_won"])
	var day := _day_at(sched, 20, 24, Line.with_tally(_flags([]), 3))
	_expect(errs, day.chapter_guest_ids().is_empty(), "[문] 20일차 아침에는 장의 손님이 없다")
	_play(day)
	_expect(errs, day.flags.has("story.open.ch1.21.base"), "[문] 폐점에 장 1의 문이 열린다 %s" % str(day.flags))
	_expect(errs, str(day.closing_summary().get("story_opened", "?")) == "ch1", "[문] 요약의 story_opened %s" % str(day.closing_summary().get("story_opened", "?")))
	var fresh := _new_day(sched)
	_expect(errs, fresh.restore(_json_morning(day)) and fresh.day_number == 21, "[문] 저장 → JSON → 불러오기")
	_expect(errs, fresh.chapter_guest_ids() == PackedStringArray(["key1"]), "[문] 다음 아침 열쇠가 머리에 선다 %s" % str(fresh.chapter_guest_ids()))
	_expect(errs, fresh.data.commissions[0].client_name == "의뢰인 1", "[문] 열쇠가 첫 손님")
	day.next_day()
	_expect(errs, day.chapter_guest_ids() == PackedStringArray(["key1"]), "[문] next_day로도 같다")

	# 해냄: 해낸 수 +1 · 장 kept · success_flags
	var met := _play(fresh)
	var st := Line.state(fresh.flags, &"ch1")
	_expect(errs, met == PackedStringArray(["key1"]), "[해냄] 만난 장 이야기 %s" % str(met))
	_expect(errs, st["state"] == Line.DONE and st["end"] == "kept" and int(st["first"]) == 21 and int(st["done_at"]) == 4, "[해냄] 장 1이 kept · 꼬리 4 %s" % str(st))
	_expect(errs, Line.tally(fresh.flags) == 4 and fresh.flags.has("key1_won"), "[해냄] 해낸 수 4 · success_flags")
	_expect(errs, bool(fresh.results[0].get("success", false)), "[해냄] 결과의 success")
	_expect(errs, str(fresh.closing_summary().get("story_opened", "?")) == "", "[해냄] 평판이 모자라 장 2는 닫혀 있다")

	# 못 해냄: 세지 않고 success_flags도 없다 — 장이 꺼진 일정에서도 같다
	var mini := _mini_schedule([_scored("A", 100, "a_ok"), _scored("B", 0, "b_ok")], false)
	var plain := _new_day(mini)
	_play_all(plain)
	_expect(errs, plain.flags.has("a_ok") and not plain.flags.has("b_ok"), "[success_flags] 해냄에만 남는다 %s" % str(plain.flags))
	_expect(errs, plain.results.size() == 2 and plain.results[0]["success"] == true and plain.results[1]["success"] == false, "[success_flags] 결과의 success 둘")
	_expect(errs, _count_story(plain.flags) == 0 and not plain.closing_summary().has("story_opened"), "[success_flags] 장이 꺼지면 story. 표시도 요약 칸도 없다")

	# 열쇠를 세 번 돌려보내면(2일 뜸) declined, 다음 장의 문은 그 폐점에
	var sched4 := _story_schedule(_easy())
	# 토마소는 돌려보내면 한 번 더 온다(R03e) — 그가 23일차의 다시 옴 한 자리를 먼저 차지하지 않게 닫고 시작한다.
	var d4 := _day_at(sched4, 20, 24, Line.with_tally(_flags(["tale_closed.first_blood_poor"]), 3))
	_play(d4)
	d4.next_day()
	_expect(errs, d4.day_number == 21 and d4.chapter_guest_ids() == PackedStringArray(["key1"]), "[거절] 21일차 아침 열쇠")
	_play(d4, "decline")
	_expect(errs, d4.flags.has("tale_later.key1.23") and str(Line.state(d4.flags, &"ch1")["state"]) == Line.OPEN, "[거절] 첫 돌려보냄: 사흘이 아니라 이틀 뒤 · 장은 열린 채 %s" % str(d4.flags))
	_expect(errs, str(d4.closing_summary().get("story_opened", "?")) == "" and _state_of(d4.flags, "ch2") == Line.NONE, "[거절] 장 2는 아직")
	d4.next_day()
	_expect(errs, _play(d4, "decline").is_empty(), "[거절] 22일차에는 서지 않는다")
	d4.next_day()
	_expect(errs, d4.chapter_guest_ids().is_empty(), "[거절] 다시 온 열쇠는 장의 손님(머리)이 아니다")
	_expect(errs, _play(d4, "decline") == PackedStringArray(["key1"]) and d4.flags.has("tale_later.key1.25.2"), "[거절] 23일차 둘째 돌려보냄 %s" % str(d4.flags))
	d4.next_day()
	_play(d4, "decline")
	d4.next_day()
	_expect(errs, _play(d4, "decline") == PackedStringArray(["key1"]), "[거절] 25일차에 다시 온다")
	st = Line.state(d4.flags, &"ch1")
	_expect(errs, st["state"] == Line.DONE and st["end"] == "declined" and int(st["done_at"]) == 3, "[거절] 셋째 돌려보냄이 declined %s" % str(st))
	_expect(errs, d4.flags.has("tale_closed.key1") and d4.flags.has("story.open.ch2.26.base") and str(d4.closing_summary().get("story_opened", "?")) == "ch2", "[거절] 그 폐점에 장 2의 문 %s" % str(d4.flags))
	_expect(errs, Line.tally(d4.flags) == 3, "[거절] 돌려보냄은 해낸 수를 늘리지 않는다")

	# 5장 꼴: 진 판 둘 뒤 셋째 판까지
	var sched5 := _story_schedule(TEST_THRESHOLDS)
	_lose(sched5, "key5", "key5_won")
	var seeded := Line.with_tally(_flags([Line.done_flag("ch1", 5, "kept", 3), Line.done_flag("ch2", 7, "kept", 5), Line.done_flag("ch3", 9, "kept", 7),
		Line.done_flag("ch4", 11, "kept", 9), Line.open_flag("ch5", 21, "base")]), 10)
	var d5 := _day_at(sched5, 21, 32, seeded)
	_expect(errs, d5.chapter_guest_ids() == PackedStringArray(["key5"]), "[5장] 첫날 열쇠가 머리 %s" % str(d5.chapter_guest_ids()))
	_play(d5)
	st = Line.state(d5.flags, &"ch5")
	_expect(errs, st["state"] == Line.OPEN and int(st["first"]) == 24 and int(st["losses"]) == 1, "[5장] 첫 패: 사흘 뒤 다시 청함 %s" % str(st))
	_expect(errs, d5.results[0]["success"] == false and not d5.flags.has("key5_won") and Line.tally(d5.flags) == 10, "[5장] 진 판은 세지 않고 success_flags도 없다")
	for _step in 2:
		d5.next_day()
		_expect(errs, d5.chapter_guest_ids().is_empty(), "[5장] 다시 청하기 전 날에는 서지 않는다")
		_play(d5)
	d5.next_day()
	_expect(errs, d5.day_number == 24 and d5.chapter_guest_ids() == PackedStringArray(["key5"]), "[5장] 24일차 다시 청한 판 열쇠 머리")
	_expect(errs, Line.paragraph(d5.schedule.chapters[4], d5.flags) == "한 번 졌다", "[5장] 다시 청한 판의 문단")
	var morning24 := _json_morning(d5)
	_play(d5)
	st = Line.state(d5.flags, &"ch5")
	_expect(errs, st["state"] == Line.OPEN and int(st["first"]) == 27 and int(st["losses"]) == 2, "[5장] 둘째 패 %s" % str(st))
	var branch := _new_day(sched5)
	branch.restore(morning24)
	_play(branch, "decline")
	_expect(errs, branch.flags.has("tale_later.key5.26") and str(Line.state(branch.flags, &"ch5")["state"]) == Line.OPEN, "[5장] 다시 청한 판에서도 한 번 돌려보내면 이틀 뒤 다시(두 번 더) %s" % str(branch.flags))
	for _step in 2:
		d5.next_day()
		_play(d5)
	d5.next_day()
	_expect(errs, d5.day_number == 27 and d5.chapter_guest_ids() == PackedStringArray(["key5"]), "[5장] 27일차 셋째 판")
	_expect(errs, Line.paragraph(d5.schedule.chapters[4], d5.flags) == "두 번 졌다", "[5장] 둘째 다시 청한 판의 문단")
	_play(d5)
	_expect(errs, Line.finished(d5.flags, d5.schedule.chapters) and Line.ending(d5.flags, d5.schedule.chapters) == "failed", "[5장] 둘 다 지면 failed로 끝 %s" % str(d5.flags))

	# 꺼짐: 장이 비었거나 이야기가 꺼지면 story. 표시를 하나도 적지 않는다
	var open_flags := Line.with_tally(_flags([Line.open_flag("ch1", 21, "base")]), 3)
	var sched_off := _story_schedule(TEST_THRESHOLDS)
	sched_off.chapters.clear()
	var off_a := _day_at(sched_off, 21, 24, open_flags)
	_play(off_a)
	_expect(errs, off_a.flags.has("story.open.ch1.21.base") and Line.tally(off_a.flags) == 3 and _count_story(off_a.flags) == 2, "[꺼짐] chapters가 비면 표시가 그대로다 %s" % str(off_a.flags))
	_expect(errs, not off_a.closing_summary().has("story_opened"), "[꺼짐] 요약에 칸이 없다")
	var economy_off := (load(Session.ECONOMY_PATH) as EconomyRules).duplicate(true) as EconomyRules
	economy_off.tale_returns_per_day = 0
	var off_b := _day_at(_story_schedule(TEST_THRESHOLDS), 21, 24, open_flags, economy_off)
	_expect(errs, off_b.chapter_guest_ids().is_empty(), "[꺼짐] 이야기가 꺼지면 열쇠도 서지 않는다")
	_play(off_b)
	_expect(errs, Line.tally(off_b.flags) == 3 and _count_story(off_b.flags) == 2, "[꺼짐] tale_returns_per_day 0 — 표시가 그대로다 %s" % str(off_b.flags))
	var off_c := _day_at(sched_off, 20, 24, _flags([]))
	off_c.accept()
	off_c.finish_duel(_calm())
	_expect(errs, _count_story(off_c.flags) == 0, "[꺼짐] 맡아도 story. 표시가 없다 %s" % str(off_c.flags))

	# 옛 저장: story. 없는 9일차 저장에서 해낸 수를 0부터 세고 조건이 차면 문이 열린다
	var th_old := {"ch1": {"min_reputation": 20, "min_done": 1, "min_day": 5, "gap_days": 0}}
	var old_sched := _mini_schedule([_scored("O1", 100), _scored("O2", 100), _scored("O3", 100)], true, th_old)
	var old_day := _new_day(old_sched)
	_expect(errs, old_day.restore(_morning(9, 20, _flags(["event.injury_duel_lost", "tale_missed.foo"]))), "[옛 저장] 읽는다")
	_expect(errs, Line.tally(old_day.flags) == 0 and _count_story(old_day.flags) == 0, "[옛 저장] 해낸 수 0에서 시작")
	_play_all(old_day)
	_expect(errs, Line.tally(old_day.flags) == 3 and old_day.flags.has("event.injury_duel_lost") and old_day.flags.has("tale_missed.foo"), "[옛 저장] 그날부터 센다 · 옛 표시는 그대로 %s" % str(old_day.flags))
	_expect(errs, old_day.flags.has("story.open.ch1.10.base"), "[옛 저장] 조건이 차면 문이 열린다 %s" % str(old_day.flags))
	return "OK" if errs.is_empty() else " / ".join(errs)


# ---------------------------------------------------------------- T236

const LONG_ID := 24
const NEW_TALE_TEXT := 40
const FLAG_BUDGET_MARGIN := 64
## 3231 — 124의 3막 장 여섯 · 손으로 짠 판 어림.
const PLANNED_CHAPTERS := 17
const PLANNED_ACTS := 3
const ACT3_TALE_GUESS := 160
const ACT3_FLAG_GUESS := 160


## 최악 예산의 무리(결정 1573). chapter_marks는 장의 표시 다섯. 실제 일정에서 센 것 + 새 이야기 열 × 둘 · 장 표시 · story. 다섯(tally · prologue · interlude 셋) · oath_bent.
func _budget_group(schedule: DaySchedule, chapter_marks: PackedStringArray) -> PackedStringArray:
	var out := PackedStringArray()
	for tale in schedule.tales:
		out.append("tale_later.%s.9999.99" % String(tale.id))
		out.append("tale_missed.%s" % String(tale.id))
	var seen := {}
	for commission in CommissionLibrary.load_tree(COMMISSION_DIR):
		for flag in commission.sets_flags:
			seen[flag] = true
	var catalog := load(Session.CATALOG_PATH) as UpgradeCatalog
	for upgrade in catalog.upgrades:
		if upgrade != null and upgrade.unlock_flag != "":
			seen[upgrade.unlock_flag] = true
	for flag in seen:
		out.append(String(flag))
	for i in 10:
		var id := "t".repeat(NEW_TALE_TEXT - 1) + str(i)
		out.append("tale_later.%s.9999.9" % id)
		out.append("tale_missed.%s" % id)
	out.append_array(chapter_marks)
	out.append_array(PackedStringArray(["story.tally.9999", "story.prologue", "story.interlude.1", "story.interlude.2", "story.interlude.3", "story.oath_bent"]))
	return out


func _padded(group: PackedStringArray, total: int) -> PackedStringArray:
	var out := group.duplicate()
	var i := 0
	while out.size() < total:
		out.append("pad.%d" % i)
		i += 1
	return out


## 저장 → JSON 글 → 새 DayState.restore가 돌려주는 flags. 읽지 못하면 표시 하나짜리 목록.
func _roundtrip(flags: PackedStringArray) -> PackedStringArray:
	var day := _new_day(_base())
	day.flags = flags
	var parsed: Variant = JSON.parse_string(JSON.stringify(day.saved_state()))
	var again := _new_day(_base())
	if not (parsed is Dictionary) or not again.restore(parsed as Dictionary):
		return PackedStringArray(["<읽지 못함>"])
	return again.flags


func _same_set(a: PackedStringArray, b: PackedStringArray) -> bool:
	if a.size() != b.size():
		return false
	var in_b := {}
	for flag in b:
		in_b[flag] = true
	for flag in a:
		if not in_b.has(flag):
			return false
	return true


func t236_flag_budget() -> String:
	var errs: Array[String] = []
	var schedule := _base()

	# ① 가장 긴 꼴로 채운 무리 + 아무 표시로 상한(FLAG_READ_LIMIT)까지 — 왕복이 같은 집합
	var marks := PackedStringArray()
	for i in PLANNED_CHAPTERS:
		var id := "c" + "x".repeat(LONG_ID - 2) + str(i)
		marks.append("story.done.%s.9999.declined.9999" % id)
	# 가장 긴 꼴의 장 표시 열일곱(1~17장)과 막 표시 셋 — 무리의 장 끝 · 막 항이 최악이어도 천장 안
	for i in PLANNED_CHAPTERS:
		marks.append("story.end.%s.declined" % ("e" + "x".repeat(LONG_ID - 2) + str(i)))
	for n in range(1, PLANNED_ACTS + 1):
		marks.append(Line.act_flag(n))
	var group := _budget_group(schedule, marks)
	# 무리의 항 다섯(이야기 × 2 · 의뢰 · 물건 표시 · 새 이야기 20 · 장 표시 17 · story. 5)은 데이터를 세어 짓는 식이라 늘 참이다 — 상수 대신 읽는 상한까지의 여유(64)를 천장으로 둔다. 상한 안의 왕복은 ①이, 상한 다음 것의 버림은 ③이 지킨다(계획 068 1729 · 075 결정 2036).
	var budget_ceiling: int = DayState.FLAG_READ_LIMIT - FLAG_BUDGET_MARGIN
	_expect(errs, group.size() <= budget_ceiling, "[예산] 최악 무리가 천장 %d를 넘는다(%d)" % [budget_ceiling, group.size()])
	for flag in group:
		_expect(errs, flag.length() <= DayState.FLAG_TEXT_LIMIT, "[예산] 표시 %s가 %d자" % [flag, flag.length()])
	var full := _padded(group, DayState.FLAG_READ_LIMIT)
	_expect(errs, full.size() == DayState.FLAG_READ_LIMIT, "[예산] 채운 수 %d" % full.size())
	var back := _roundtrip(full)
	_expect(errs, _same_set(full, back), "[①] %d개의 왕복이 같은 집합이 아니다(%d → %d)" % [DayState.FLAG_READ_LIMIT, full.size(), back.size()])

	# ② 그 뒤 StoryLine이 같은 장 상태를 읽는다
	var chs := _chapters()
	var marks2 := PackedStringArray()
	for i in 4:
		marks2.append(Line.done_flag("ch%d" % (i + 1), 5 + 2 * i, "kept", 3 + i))
	marks2.append(Line.done_flag("ch5", 20, "declined", 9999))
	var full2 := _padded(_budget_group(schedule, marks2), DayState.FLAG_READ_LIMIT)
	var back2 := _roundtrip(full2)
	_expect(errs, _same_set(full2, back2), "[②] 장 표시가 든 %d개의 왕복이 같은 집합이 아니다" % DayState.FLAG_READ_LIMIT)
	_expect(errs, Line.finished(back2, chs) and Line.ending(back2, chs) == "declined", "[②] 끝난 장 · 엔딩이 그대로 읽힌다")
	_expect(errs, Line.on_close(back2, chs, 99, 44) == Line.with_marks(back2, chs) and Line.tally(back2) == 9999, "[②] 끝난 장이 다시 열리지 않는다")

	# ③ 상한 다음의 한 개는 버려진다
	var over := PackedStringArray()
	for i in DayState.FLAG_READ_LIMIT + 1:
		over.append("pad.%d" % i)
	var cut := _roundtrip(over)
	_expect(errs, cut.size() == DayState.FLAG_READ_LIMIT and not cut.has("pad.%d" % DayState.FLAG_READ_LIMIT), "[③] %d째는 버려진다(%d)" % [DayState.FLAG_READ_LIMIT + 1, cut.size()])

	# ④ 실제 데이터에서 센 예산: 이야기 × 2 + 의뢰의 sets · success 표시 + 물건 표시 + 장마다 open|done + end, 막마다 act + story. 셋 + 막마다 막간 + event. 하나 ≤ 상한의 절반(결정 2036) (200 3231 — Old14가 아니라 실제 일정을 센다, 2079)
	var real := _real_schedule()
	if real == null:
		errs.append("[④] 실제 일정을 못 읽었다")
		return " / ".join(errs)
	var seen := {}
	for commission in CommissionLibrary.load_tree(COMMISSION_DIR):
		for flag in commission.sets_flags:
			seen[flag] = true
		for flag in commission.success_flags:
			seen[flag] = true
	var catalog := load(Session.CATALOG_PATH) as UpgradeCatalog
	var unlocks := 0
	for upgrade in catalog.upgrades:
		if upgrade != null and upgrade.unlock_flag != "":
			unlocks += 1
	var acts := {}
	for chapter in real.chapters:
		acts[maxi(chapter.act, 1)] = true
	var total: int = real.tales.size() * 2 + seen.size() + unlocks + real.chapters.size() * 2 + acts.size() + (3 + acts.size()) + 1
	@warning_ignore("integer_division")
	var half: int = DayState.FLAG_READ_LIMIT / 2
	print("T236 FLAGS,%d,%d,%d,%d,%d" % [seen.size(), real.tales.size(), unlocks, real.chapters.size(), total])
	_expect(errs, total <= half, "[④] 실제 데이터의 가능한 표시 %d가 상한의 절반 %d를 넘는다" % [total, half])
	# ⑤ 3막 어림(3231): 장 open|done + end, 막마다 act + 막간, 3막 이야기 · 의뢰 표시 어림. 실제 장이 17이 되면 앞 두 항이 0이다
	var total3: int = total + (PLANNED_CHAPTERS - real.chapters.size()) * 2 + (PLANNED_ACTS - acts.size()) * 2 + ACT3_TALE_GUESS * 2 + ACT3_FLAG_GUESS
	print("T236 ACT3,%d,%d" % [total3, half])
	_expect(errs, total3 <= half, "[⑤] 3막 어림 %d가 상한의 절반 %d를 넘는다" % [total3, half])
	return "OK" if errs.is_empty() else " / ".join(errs)


# ================================================================ T237 · T238 · T239 (데이터 규칙)

const OPPONENT_DIR := "res://data/opponents/"
const FIGHTS_PER_DAY := 3
## 시험용 주입: 장 id → 빌린 손 주인의 상대 경로들(결정 1594). 실제 주인은 열쇠 상대가 BORROWERS에 있을 때 데이터에서 읽는다(계획 069 결정 1748).
const BORROWED := {}


func _opp_path(commission: Commission) -> String:
	return commission.opponent.resource_path if commission != null and commission.opponent != null else ""


## 일정의 첫 바퀴에서 그 상대가 처음 서는 날: 그날 목록에서 requires_flags가 빈 의뢰만 남겨 앞 셋에 든다(짝의 상대 포함). 없으면 0.
func _first_seen(schedule: DaySchedule, path: String) -> int:
	if path == "":
		return 0
	var lap := 0
	for data in schedule.days:
		if data != null:
			lap += 1
	for n in range(1, lap + 1):
		var data := schedule.day_for(n)
		var standing := 0
		for commission in data.commissions:
			if commission == null or not commission.requires_flags.is_empty():
				continue
			standing += 1
			if standing > FIGHTS_PER_DAY:
				break
			if _opp_path(commission) == path or (commission.partner != null and _opp_path(commission.partner) == path):
				return n
	return 0


## 장마다 min_day가 열쇠 상대(와 빌린 손 주인)의 처음 서는 날 + 1 이상이어야 한다. 이름만 있는 상대(경로 없음)와 첫 바퀴에 안 서는 상대는 건너뛴다.
func _first_met_errors(schedule: DaySchedule, borrowed: Dictionary = BORROWED) -> Array[String]:
	var out: Array[String] = []
	for chapter in schedule.chapters:
		var paths: Array[String] = []
		var key := _tale_in(schedule.tales, String(chapter.key_tale))
		if key != null and key.commission != null and _opp_path(key.commission) != "":
			paths.append(_opp_path(key.commission))
			# 빌린 손(결정 1748 · 1757): 열쇠 상대가 BORROWERS에 있을 때만 그 주인들의 처음 서는 날도 견준다. 다른 상대에게는 아무것도 더하지 않는다.
			for owner_path in Borrowed.owners(key.commission.opponent).values():
				paths.append(String(owner_path))
		for extra in borrowed.get(String(chapter.id), []):
			paths.append(String(extra))
		for path in paths:
			var seen := _first_seen(schedule, path)
			if seen > 0 and chapter.min_day < seen + 1:
				out.append("%s의 min_day %d가 %s의 처음 서는 날 %d + 1보다 이르다" % [String(chapter.id), chapter.min_day, path.get_file(), seen])
	return out


func t237_met_first() -> String:
	var errs: Array[String] = []
	var real := _first_met_errors(_base())
	_expect(errs, real.is_empty(), "[실제] %s" % str(real))
	var fixture := _first_met_errors(_story_schedule(TEST_THRESHOLDS))
	_expect(errs, fixture.is_empty(), "[시험용] %s" % str(fixture))
	# 상대마다 처음 서는 날(판단은 실패 글이 아니라 출력 줄 — 064의 목록과 견주는 것은 메인이다)
	var files := DirAccess.get_files_at(OPPONENT_DIR)
	files.sort()
	for file in files:
		if file.begins_with("opponent_") and file.ends_with(".tres"):
			print("T237 firstseen,%s,%d" % [file, _first_seen(_base(), OPPONENT_DIR + file)])
	# 어긴 장: 열쇠 상대가 처음 서는 날과 같은 날로 min_day를 둔다
	var broken := _story_schedule(TEST_THRESHOLDS)
	var seen := _first_seen(broken, _opp_path(_tale_in(broken.tales, "key1").commission))
	_expect(errs, seen > 0, "[어김] 열쇠 상대가 첫 바퀴에 서지 않아 어긴 장을 못 만든다")
	if seen > 0:
		broken.chapters[0].min_day = seen
		_expect(errs, not _first_met_errors(broken).is_empty(), "[어김] 처음 서는 날과 같은 min_day를 못 잡는다")
		broken.chapters[0].min_day = seen + 1
		_expect(errs, _first_met_errors(broken).is_empty(), "[어김] 처음 서는 날 + 1은 통과해야 한다")
	# 빌린 손 주인: 장 1(min_day 5)에 코르넬리아를 빌려 오면 그녀의 처음 서는 날 앞이라 잡힌다
	var cornelia := OPPONENT_DIR + "opponent_08.tres"
	var cornelia_day := _first_seen(_base(), cornelia)
	_expect(errs, cornelia_day > TEST_THRESHOLDS["ch1"]["min_day"] - 1, "[빌림] 코르넬리아의 처음 서는 날 %d (장 1의 min_day보다 늦어야 이 시험이 선다)" % cornelia_day)
	_expect(errs, not _first_met_errors(_story_schedule(TEST_THRESHOLDS), {"ch1": [cornelia]}).is_empty(), "[빌림] 빌린 손 주인의 처음 서는 날을 못 잡는다")
	# 빌린 손 상대가 열쇠(계획 069 결정 1748): 시험용 장 1의 열쇠를 바스티아노로 바꾼 사본에서 주인들의 가장 늦은 처음 서는 날은 잡히고 그 + 1은 지난다.
	var bastiano := load(OPPONENT_DIR + "opponent_10.tres") as OpponentData
	var latest := 0
	for owner_path in Borrowed.owners(bastiano).values():
		latest = maxi(latest, _first_seen(_base(), String(owner_path)))
	_expect(errs, latest > 0, "[빌린 손] 바스티아노의 주인이 첫 바퀴에 서지 않아 이 시험이 서지 못한다")
	if latest > 0:
		var borrowed_key := _story_schedule(TEST_THRESHOLDS)
		_tale_in(borrowed_key.tales, "key1").commission.opponent = bastiano
		borrowed_key.chapters[0].min_day = latest
		_expect(errs, not _first_met_errors(borrowed_key).is_empty(), "[빌린 손] 열쇠가 바스티아노인 장의 min_day %d(주인의 가장 늦은 날)를 못 잡는다" % latest)
		borrowed_key.chapters[0].min_day = latest + 1
		_expect(errs, _first_met_errors(borrowed_key).is_empty(), "[빌린 손] min_day %d(가장 늦은 날 + 1)가 통과하지 못한다 %s" % [latest + 1, str(_first_met_errors(borrowed_key))])
	# 방향: 열쇠 상대가 빌린 손이 아니면(아고스티노 — 1장의 열쇠) 더해지는 주인이 없다.
	var agostino := load(OPPONENT_DIR + "opponent_05.tres") as OpponentData
	_expect(errs, Borrowed.owners(agostino).is_empty(), "[방향] 빌린 손이 아닌 아고스티노가 주인을 얻었다")
	return "OK" if errs.is_empty() else " / ".join(errs)


## 일정의 되풀이 의뢰(날 목록에 서고 이야기가 아닌 의뢰, 짝 포함)의 의뢰인 이름과 상대 경로.
func _recurring(schedule: DaySchedule) -> Dictionary:
	var names := {}
	var paths := {}
	for data in schedule.days:
		if data == null:
			continue
		for listed in data.commissions:
			if listed == null or TaleLine.find(schedule.tales, listed) != null:
				continue
			for side in [listed, listed.partner]:
				var commission := side as Commission
				if commission == null:
					continue
				names[commission.client_name] = true
				if _opp_path(commission) != "":
					paths[_opp_path(commission)] = true
	return {"names": names, "paths": paths}


## 까닭 목록(crossover)의 who에 없는 겹침만 돌려준다. 대상은 chapter나 chain이 빈 글이 아닌 이야기(결정 2040).
func _overlap_errors(schedule: DaySchedule, crossover: Dictionary) -> Array[String]:
	var out: Array[String] = []
	var known := _recurring(schedule)
	var names: Dictionary = known["names"]
	var paths: Dictionary = known["paths"]
	for tale in schedule.tales:
		if tale == null or (tale.chapter == &"" and tale.chain == &"") or tale.commission == null:
			continue
		var who: Array = []
		if crossover.has(String(tale.id)):
			who = (crossover[String(tale.id)] as Dictionary).get("who", [])
		for side in [tale.commission, tale.commission.partner]:
			var commission := side as Commission
			if commission == null:
				continue
			if names.has(commission.client_name) and not who.has(commission.client_name):
				out.append("%s의 의뢰인 %s가 되풀이 의뢰와 겹친다" % [String(tale.id), commission.client_name])
			if _opp_path(commission) != "" and paths.has(_opp_path(commission)) and not who.has(_opp_path(commission).get_file()):
				out.append("%s의 상대 %s가 되풀이 의뢰와 겹친다" % [String(tale.id), _opp_path(commission).get_file()])
	return out


## 표의 낡은 줄: 일정에 없는 이야기, 또는 적은 인물이 실제로 겹치지 않는 줄.
func _stale_overlap_rows(schedule: DaySchedule, crossover: Dictionary) -> Array[String]:
	var out: Array[String] = []
	var known := _recurring(schedule)
	var names: Dictionary = known["names"]
	var paths: Dictionary = known["paths"]
	var path_files := {}
	for path: String in paths:
		path_files[path.get_file()] = true
	for id: String in crossover:
		var tale: TaleData = _tale_in(schedule.tales, id)
		if tale == null:
			out.append("표의 %s가 일정에 없다" % id)
			continue
		var held := {}
		for side in [tale.commission, tale.commission.partner if tale.commission != null else null]:
			var commission := side as Commission
			if commission == null:
				continue
			held[commission.client_name] = true
			if _opp_path(commission) != "":
				held[_opp_path(commission).get_file()] = true
		for who: String in (crossover[id] as Dictionary).get("who", []):
			if not held.has(who) or not (names.has(who) or path_files.has(who)):
				out.append("표의 %s · %s가 실제로 겹치지 않는다" % [id, who])
	return out


## 실제 데이터 검사는 OLD14(075b 사본)가 아니라 지금 일정을 읽는다(결정 2079). 불러온 자원이라 고치지 않는다.
func _real_schedule() -> DaySchedule:
	return load(Session.SCHEDULE_PATH) as DaySchedule


func t238_no_overlap() -> String:
	var errs: Array[String] = []
	var table: Dictionary = Tables.CROSSOVER
	var live := _real_schedule()
	var real := _overlap_errors(live, table)
	_expect(errs, real.is_empty(), "[실제] %s" % str(real))
	var stale := _stale_overlap_rows(live, table)
	_expect(errs, stale.is_empty(), "[표] %s" % str(stale))
	print("  INFO T238 까닭 표 %d줄" % table.size())
	var known := _recurring(live)
	var names: Dictionary = known["names"]
	var paths: Dictionary = known["paths"]
	_expect(errs, not names.is_empty() and not paths.is_empty(), "[되풀이] 되풀이 의뢰의 이름 · 상대가 비어 있어 이 시험이 비었다")
	var fixture := _overlap_errors(_story_schedule(TEST_THRESHOLDS), table)
	_expect(errs, fixture.is_empty(), "[시험용] %s" % str(fixture))
	if names.is_empty() or paths.is_empty():
		return " / ".join(errs)
	var name_pick: String = "에밀리오" if names.has("에밀리오") else String(names.keys()[0])
	var by_name := _story_schedule(TEST_THRESHOLDS)
	_tale_in(by_name.tales, "key1").commission.client_name = name_pick
	_expect(errs, not _overlap_errors(by_name, {}).is_empty(), "[어김] 의뢰인이 겹쳐도 못 잡는다(%s)" % name_pick)
	var allowed_name := {"key1": {"who": [name_pick], "decision": 2040}}
	_expect(errs, _overlap_errors(by_name, allowed_name).is_empty(), "[허용] 표에 넣은 의뢰인 겹침이 지나지 않는다(%s)" % name_pick)
	_expect(errs, _stale_overlap_rows(by_name, allowed_name).is_empty(), "[표] 겹치는 줄을 낡았다고 한다 %s" % str(_stale_overlap_rows(by_name, allowed_name)))
	_expect(errs, not _stale_overlap_rows(by_name, {"nowhere": {"who": [name_pick], "decision": 1}}).is_empty(), "[표] 일정에 없는 이야기의 줄을 못 잡는다")
	_expect(errs, not _stale_overlap_rows(by_name, {"key1": {"who": ["아무도없음"], "decision": 1}}).is_empty(), "[표] 겹치지 않는 인물의 줄을 못 잡는다")
	var by_chain := _story_schedule(TEST_THRESHOLDS)
	var chain_tale := _tale_in(by_chain.tales, "key1")
	chain_tale.chapter = &""
	chain_tale.chain = &"zz"
	chain_tale.commission.client_name = name_pick
	_expect(errs, not _overlap_errors(by_chain, {}).is_empty(), "[연계] chain만 있는 이야기의 겹침을 못 잡는다(%s)" % name_pick)
	var path_pick: String = OPPONENT_DIR + "opponent_01.tres" if paths.has(OPPONENT_DIR + "opponent_01.tres") else String(paths.keys()[0])
	var by_opponent := _story_schedule(TEST_THRESHOLDS)
	var swapped := load(path_pick) as OpponentData
	_tale_in(by_opponent.tales, "key2").commission.opponent = swapped
	_expect(errs, not _overlap_errors(by_opponent, {}).is_empty(), "[어김] 상대가 겹쳐도 못 잡는다(%s)" % path_pick)
	var allowed_opp := {"key2": {"who": [path_pick.get_file()], "decision": 2040}}
	_expect(errs, _overlap_errors(by_opponent, allowed_opp).is_empty(), "[허용] 표에 넣은 상대 겹침이 지나지 않는다(%s)" % path_pick)
	return "OK" if errs.is_empty() else " / ".join(errs)


func _in_day_lists(schedule: DaySchedule, commission: Commission) -> bool:
	for data in schedule.days:
		if data == null:
			continue
		for listed in data.commissions:
			if TaleLine.same(listed, commission) or (listed != null and TaleLine.same(listed.partner, commission)):
				return true
	return false


## 장 이야기의 데이터 규칙(결정 1596 ①~⑩). 어긴 곳마다 "①"~"⑩"으로 시작하는 글을 돌려준다.
func _rule_errors(schedule: DaySchedule) -> Array[String]:
	var out: Array[String] = []
	var chapter_ids := {}
	for i in schedule.chapters.size():
		var chapter := schedule.chapters[i]
		var id := String(chapter.id)
		if chapter_ids.has(id):
			out.append("⑨ 장 id %s가 겹친다" % id)
		chapter_ids[id] = true
		if not Line.id_ok(id, 24):
			out.append("⑥ 장 id %s가 길이 · 글자 규칙 밖이다" % id)
		if chapter.branches.size() > 3:
			out.append("⑦ %s의 갈래가 %d개다" % [id, chapter.branches.size()])
		for branch in chapter.branches:
			if branch == null:
				continue
			if not Line.id_ok(String(branch.id), 8):
				out.append("⑥ %s의 갈래 id %s가 길이 · 글자 규칙 밖이다" % [id, String(branch.id)])
			var inputs := 0
			for flag in branch.requires_flags:
				if flag != "":
					inputs += 1
			if branch.after_chapter != &"":
				inputs += 1
			if inputs > 2:
				out.append("⑦ %s의 갈래 %s의 입력이 %d개다" % [id, String(branch.id), inputs])
		if i > 0 and (chapter.prologue_text != "" or chapter.prologue_resume_text != ""):
			out.append("⑧ 서장 글이 첫 장이 아닌 %s에 있다" % id)
		if chapter.retry_limit > 0 and not chapter.side_tales.is_empty():
			out.append("⑤ 다시 청하는 장 %s에 곁 이야기가 있다" % id)
		var listed_ids: Array[StringName] = [chapter.key_tale]
		listed_ids.append_array(chapter.side_tales)
		for tale_id in listed_ids:
			if not Line.id_ok(String(tale_id), 40):
				out.append("⑥ 이야기 id %s가 길이 · 글자 규칙 밖이다" % String(tale_id))
			var listed_tale := _tale_in(schedule.tales, String(tale_id))
			if listed_tale == null:
				out.append("① 장 %s가 가리키는 이야기 %s가 일정에 없다" % [id, String(tale_id)])
			elif listed_tale.chapter != chapter.id:
				out.append("① 이야기 %s의 chapter가 %s가 아니다" % [String(tale_id), id])
	for entry in schedule.tales:
		var tale := entry as TaleData
		if tale == null or tale.chapter == &"":
			continue
		var tale_text := String(tale.id)
		var home := Line.find(schedule.chapters, tale.chapter)
		if home == null:
			out.append("① 이야기 %s가 없는 장 %s를 가리킨다" % [tale_text, String(tale.chapter)])
			continue
		var is_key := home.key_tale == tale.id
		if not is_key and not home.side_tales.has(tale.id):
			out.append("① 이야기 %s가 장 %s의 열쇠도 곁도 아니다" % [tale_text, String(home.id)])
		if is_key and tale.chapter_wait_days != 0:
			out.append("② 열쇠 %s의 chapter_wait_days가 %d다" % [tale_text, tale.chapter_wait_days])
		if not is_key and tale.chapter_wait_days < 1:
			out.append("② 곁 이야기 %s의 chapter_wait_days가 %d다" % [tale_text, tale.chapter_wait_days])
		if tale.commission != null and (tale.commission.partner != null or not _chain_flags_only(tale)):
			out.append("③ 이야기 %s의 의뢰에 sets_flags 또는 partner가 있다" % tale_text)
		if tale.until_day != 0:
			out.append("④ 이야기 %s의 until_day가 %d다" % [tale_text, tale.until_day])
		if _in_day_lists(schedule, tale.commission):
			out.append("⑩ 이야기 %s의 의뢰가 일정의 날 목록에 있다" % tale_text)
	return out


## 결정 2099: 장 묶음 연계 판의 sets_flags는 제 끝 표시(chain.<id>.<수> · knot.<id>)만 허용 — 표시가 없으면 true.
func _chain_flags_only(tale: TaleData) -> bool:
	for flag in tale.commission.sets_flags:
		var text := String(flag)
		var ok := false
		if tale.chain != &"":
			var id := String(tale.chain)
			ok = text == "knot.%s" % id or (text.begins_with("chain.%s." % id) and text.substr(("chain.%s." % id).length()).is_valid_int())
		# 결정 2807: 새 얼굴의 첫 판이 장의 곁이면 그 줄의 문 표시 하나도 받는다
		for face: Dictionary in Tables.NEW_FACES.values():
			if String(face["first_tale"]) == String(tale.id) and text == String(face["gate"]):
				ok = true
		if not ok:
			return false
	return true


## 규칙 하나를 일부러 어긴 시험용 일정.
func _broken(rule: String) -> DaySchedule:
	var s := _story_schedule(TEST_THRESHOLDS)
	var key1 := _tale_in(s.tales, "key1")
	match rule:
		"①":
			key1.chapter = &"nowhere"
		"②":
			key1.chapter_wait_days = 1
		"③":
			key1.commission.sets_flags = PackedStringArray(["end_x"])
		"④":
			key1.until_day = 9
		"⑤":
			s.chapters[4].side_tales.append(&"side5")
			var extra := TaleData.new()
			extra.id = &"side5"
			extra.chapter = &"ch5"
			extra.chapter_wait_days = 2
			extra.commission = _plain("곁 손님 5")
			s.tales.append(extra)
		"⑥":
			s.chapters[0].id = &"Ch.1"
		"⑦":
			for i in 4:
				var branch := StoryBranch.new()
				branch.id = StringName("b%d" % i)
				s.chapters[1].branches.append(branch)
		"⑧":
			s.chapters[1].prologue_text = "서장"
		"⑨":
			s.chapters[1].id = &"ch1"
		"⑩":
			var listed: Array[Commission] = [key1.commission]
			var data := DayData.new()
			data.commissions = listed
			s.days.append(data)
	return s


func t239_chapter_tale_rules() -> String:
	var errs: Array[String] = []
	var real := _rule_errors(_base())
	_expect(errs, real.is_empty(), "[실제] %s" % str(real))
	var fixture := _rule_errors(_story_schedule(TEST_THRESHOLDS))
	_expect(errs, fixture.is_empty(), "[시험용] %s" % str(fixture))
	# 결정 2099: 장 묶음 연계의 끝 표시는 통과, 엉뚱한 표시는 ③이 잡는다
	for case in [["chain.x.1", false], ["knot.x", false], ["story.x", true]]:
		var linked := _story_schedule(TEST_THRESHOLDS)
		var head := _tale_in(linked.tales, "key1")
		head.chain = &"x"
		head.commission.sets_flags = PackedStringArray([case[0]])
		var flagged := false
		for message in _rule_errors(linked):
			if message.begins_with("③"):
				flagged = true
		_expect(errs, flagged == case[1], "[어김] 장 묶음 판의 표시 %s의 ③ 판정이 %s다" % [case[0], str(flagged)])
	# 결정 2807: NEW_FACES의 첫 판 이야기만 제 문 표시를 받는다 — 같은 표시를 다른 이야기가 가지면 ③
	for face_case in [["circuit_prudenza", "zanobi_met", false], ["key1", "zanobi_met", true], ["circuit_prudenza", "knot.x", true]]:
		var faced := _story_schedule(TEST_THRESHOLDS)
		var head := _tale_in(faced.tales, "key1")
		head.id = StringName(face_case[0])
		head.commission.sets_flags = PackedStringArray([face_case[1]])
		var flagged := false
		for message in _rule_errors(faced):
			if message.begins_with("③"):
				flagged = true
		_expect(errs, flagged == face_case[2], "[어김] 첫 얼굴 이야기 %s의 표시 %s의 ③ 판정이 %s다" % [face_case[0], face_case[1], str(flagged)])
	for rule in ["①", "②", "③", "④", "⑤", "⑥", "⑦", "⑧", "⑨", "⑩"]:
		var caught := false
		for message in _rule_errors(_broken(rule)):
			if message.begins_with(rule):
				caught = true
		_expect(errs, caught, "[어김] 규칙 %s를 어긴 사본을 못 잡는다" % rule)
	return "OK" if errs.is_empty() else " / ".join(errs)


## 연계 계획이 매듭을 올리면 이 표의 한 줄을 함께 고친다. [min_reputation, min_done, min_day, gap_days, latest_day, min_knots]
const REAL_GATES := {
	"sheath": [24, 9, 5, 0, 16, 0],
	"hearing": [14, 28, 20, 6, 34, 0],  # 076c 결정 2107: 반반 손의 문(V3 g7 — ch2=14/28)
	"ledger": [20, 24, 33, 6, 50, 2],
	"scar": [20, 24, 46, 6, 66, 3],
	"edict": [20, 24, 60, 6, 80, 7],  # 080 결정 2279: 5장 매듭 5 → 083 결정 2363: 7(appeal 더함)
	"circuit": [20, 12, 80, 18, 115, 0],  # 계획 101: 2막 첫 장 — requires_knots 빔(2776)
	"purse": [20, 12, 108, 22, 142, 0],  # 계획 105 2847: 2막 2장
	"league": [20, 12, 136, 22, 172, 1],  # 계획 110 2904: 2막 3장
	"rite": [20, 12, 164, 22, 202, 2],  # 계획 115 3012: 2막 4장
	"draft": [20, 12, 192, 22, 232, 3],  # 계획 118 3069: 2막 5장
	"unended": [20, 12, 220, 22, 262, 4],  # 계획 129 3167: 2막 6장
	"posted": [20, 12, 250, 22, 310, 0],  # 계획 203 3255: 3막 1장
	"signs": [20, 12, 280, 22, 338, 0],  # 계획 207 3300: 3막 2장
}
## 결정 2103: 장마다 꼭 맺어야 할 연계(076c — 3장은 강 위의 염색장)
const REAL_REQUIRES := {"ledger": ["dyers"], "edict": ["appeal"], "league": ["letter"], "rite": ["letter", "inn"], "draft": ["letter", "inn", "leaflet"], "unended": ["letter", "inn", "leaflet", "marketday"]}  # edict 줄은 083 결정 2373
const KNOT_TARGET := {"sheath": 0, "hearing": 0, "ledger": 2, "scar": 4, "edict": 8, "circuit": 0, "purse": 0, "league": 1, "rite": 2, "draft": 3, "unended": 4, "posted": 0, "signs": 0}
const REAL_ORDER: Array[String] = ["sheath", "hearing", "ledger", "scar", "edict", "circuit", "purse", "league", "rite", "draft", "unended", "posted", "signs"]
# 1막의 손으로 짠 창의 끝 — 날 목록의 길이가 아니다(092 2182)
const ACT1_WINDOW_END := 98
# 2막 끝 못 해냄 띠의 끝 — story_walk.gd ACT_BANDS(계획 129 3176)
const ACT2_WINDOW_END := 290


func t407_real_gates() -> String:
	var errs: Array[String] = []
	var real := load(Session.SCHEDULE_PATH) as DaySchedule
	if real == null or real.chapters.size() != REAL_ORDER.size():
		return "실제 일정의 장이 여섯이 아니다"
	var prev_min := 0
	var prev_late := 0
	for i in REAL_ORDER.size():
		var chapter := real.chapters[i] as StoryChapter
		var id := String(chapter.id)
		_expect(errs, id == REAL_ORDER[i], "[①] %d번째 장 id가 %s다(%s여야 한다)" % [i + 1, id, REAL_ORDER[i]])
		var got := [chapter.min_reputation, chapter.min_done, chapter.min_day, chapter.gap_days, chapter.latest_day, chapter.min_knots]
		_expect(errs, got == REAL_GATES.get(id, []), "[①] %s의 칸 %s가 표 %s와 다르다" % [id, str(got), str(REAL_GATES.get(id, []))])
		# 076c: 장 저장(스모크의 열림 다리 · 저장 도구)의 날 · 해낸 수 표가 데이터와 어긋나면 장이 열리지 않는다
		_expect(errs, StorySave.MIN_DAYS[i] == chapter.min_day and StorySave.MIN_DONES[i] == chapter.min_done, "[①] %s의 저장 도구 표(MIN_DAYS %d · MIN_DONES %d)가 데이터(%d · %d)와 다르다" % [id, StorySave.MIN_DAYS[i], StorySave.MIN_DONES[i], chapter.min_day, chapter.min_done])
		var want_req: Array = REAL_REQUIRES.get(id, [])
		var got_req: Array = []
		for knot in chapter.requires_knots:
			got_req.append(String(knot))
		_expect(errs, got_req == want_req, "[①] %s의 requires_knots %s가 표 %s와 다르다" % [id, str(got_req), str(want_req)])
		_expect(errs, chapter.min_knots <= int(KNOT_TARGET.get(id, -1)), "[②] %s의 min_knots %d가 목표 %d를 넘는다" % [id, chapter.min_knots, int(KNOT_TARGET.get(id, -1))])
		_expect(errs, chapter.latest_day >= chapter.min_day, "[④] %s의 latest_day %d가 min_day %d보다 이르다" % [id, chapter.latest_day, chapter.min_day])
		_expect(errs, chapter.min_day > prev_min and chapter.latest_day > prev_late, "[④] %s의 min_day · latest_day가 앞 장보다 크지 않다" % id)
		prev_min = chapter.min_day
		prev_late = chapter.latest_day
	var edict := Line.find(real.chapters, &"edict")
	_expect(errs, edict != null, "[④] edict 장을 id로 못 찾았다")
	if edict == null:
		return " / ".join(errs)
	_expect(errs, edict.min_day >= 60, "[④] edict의 min_day %d가 60 미만이다" % edict.min_day)
	_expect(errs, edict.latest_day + Walk.CH5_SPAN_LIMIT <= ACT1_WINDOW_END, "[④] edict의 latest_day %d + %d가 %d를 넘는다" % [edict.latest_day, Walk.CH5_SPAN_LIMIT, ACT1_WINDOW_END])
	var unended := Line.find(real.chapters, &"unended")
	_expect(errs, unended != null, "[④] unended 장을 id로 못 찾았다")
	if unended != null:
		_expect(errs, unended.latest_day + Walk.CH11_SPAN_LIMIT <= ACT2_WINDOW_END, "[④] unended의 latest_day %d + %d가 %d를 넘는다" % [unended.latest_day, Walk.CH11_SPAN_LIMIT, ACT2_WINDOW_END])
	var met := _first_met_errors(real)
	_expect(errs, met.is_empty(), "[③] %s" % str(met))
	for chapter: StoryChapter in real.chapters:
		for side_id in chapter.side_tales:
			var side := _tale_in(real.tales, String(side_id))
			if side == null:
				errs.append("[③] 곁 이야기 %s를 일정에서 못 찾았다" % String(side_id))
				continue
			var seen := _first_seen(real, _opp_path(side.commission))
			# 곁이 그 상대의 첫 얼굴(NEW_FACES first_tale)이면 먼저 만남을 묻지 않고, 문 없는 판이 가장 늦은 곁 뒤에 서는지 본다(113c 2988)
			var face := _opp_path(side.commission).get_file().get_basename()
			var first_face: bool = String((Tables.NEW_FACES.get(face, {}) as Dictionary).get("first_tale", "")) == String(side_id)
			var late_side: int = chapter.latest_day + side.chapter_wait_days
			if first_face:
				if seen > 0:
					_expect(errs, seen > late_side,"[③] 첫 얼굴 곁 %s의 상대가 문 없는 판으로 %d일차에 서는데 가장 늦은 손의 곁 %d일차보다 이르다" % [String(side_id), seen, late_side])
				print("  INFO T407 ③ 첫 얼굴 곁 %s · 문 없는 판 처음 %d일차 · 가장 늦은 곁 %d일차" % [String(side_id), seen, late_side])
				continue
			if seen > 0:
				_expect(errs, seen + 1 <= chapter.min_day + side.chapter_wait_days, "[③] 곁 %s의 상대가 처음 서는 날 %d + 1이 장 %s의 첫날 %d보다 늦다" % [String(side_id), seen, String(chapter.id), chapter.min_day + side.chapter_wait_days])
	return "OK" if errs.is_empty() else " / ".join(errs)
