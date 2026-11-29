extends SceneTree
## 걷기 러너(계획 065 결정 1591). 실행: tests/run_story_walk.ps1 -Mode base [-WriteGolden] [-Hands always,half,...] [-Days 42].
## 기록 손(calm · hurt · decline)과 점수 손(always · half · halfb · fail · failhurt)은 한 실행에 섞지 않는다 — 섞으면 걷지 않고 FAIL이다.
## -WriteGolden은 기록 손만 걷고 install_hand를 부르지 않는다. 점수 손의 실행만 install_hand(러너 토큰)를 부른다.

const Walk := preload("res://tests/story_walk.gd")
const Session := preload("res://scripts/game_session.gd")

const GOLDEN_PATH := "res://tests/golden/tale_walk_42.txt"
const GOLDEN_DAYS := 42


func _initialize() -> void:
	var mode := "base"
	var hands: PackedStringArray = []
	var days := GOLDEN_DAYS
	var write_golden := false
	for arg in OS.get_cmdline_user_args():
		if arg.begins_with("--mode="):
			mode = arg.substr(7)
		elif arg.begins_with("--hands="):
			hands = PackedStringArray(arg.substr(8).split(",", false))
		elif arg.begins_with("--days="):
			days = int(arg.substr(7))
		elif arg == "--write-golden":
			write_golden = true
	if mode != "base":
		_fail("mode %s는 아직 없다 (base만)" % mode)
		return
	if hands.is_empty():
		if write_golden:
			hands = PackedStringArray(Walk.RECORD_HANDS)
		else:
			hands = PackedStringArray(Walk.SCORE_HANDS)
	var records := 0
	var scores := 0
	for hand in hands:
		if Walk.is_record_hand(hand):
			records += 1
		elif Walk.is_score_hand(hand):
			scores += 1
		else:
			_fail("모르는 손 %s" % hand)
			return
	if (records > 0 and scores > 0) or (write_golden and scores > 0):
		_fail("record and score hands in one run")
		return
	if write_golden and days != GOLDEN_DAYS:
		_fail("-WriteGolden은 %d일만 쓴다" % GOLDEN_DAYS)
		return
	var errs: Array[String] = []
	var golden: PackedStringArray = []
	var walked := 0
	for hand in hands:
		if scores > 0:
			Walk.install_hand(hand, &"runner")
		var rows := Walk.walk(hand, days, errs)
		walked += rows.size()
		var done_total := 0
		var fights := 0
		var injured := 0
		var cost := 0
		for row in rows:
			done_total += int(row["done_today"])
			fights += int(row["fought"])
			injured += int(row["injured"])
			cost += int(row["duel_cost"])
			if scores > 0:
				print(Walk.walk_line(hand, row, done_total))
			else:
				golden.append(Walk.digest_line(hand, row))
		if scores > 0:
			var last: Dictionary = {}
			if not rows.is_empty():
				last = rows[rows.size() - 1]
			print("walksum,%s,%d,%d,%d,%d,%d,%d,%d" % [hand, rows.size(), fights, injured, cost, done_total, int(last.get("reputation", 0)), int(last.get("money", 0))])
	if not errs.is_empty():
		for message in errs:
			print("ERROR: %s" % message)
		_fail("걷기 오류 %d" % errs.size())
		return
	if scores == 0:
		for line in golden:
			print("digest,%s" % line)
	if write_golden:
		var file := FileAccess.open(GOLDEN_PATH, FileAccess.WRITE)
		if file == null:
			_fail("골든 파일을 열지 못함 %s" % GOLDEN_PATH)
			return
		for line in golden:
			file.store_line(line)
		file.close()
	_print_firstseen()
	print("STORY WALK OK %d" % walked)
	quit(0)


## 상대마다 일정의 첫 바퀴에서 앞 셋에 처음 드는 날(1594). 0은 없음.
func _print_firstseen() -> void:
	var schedule := load(Session.SCHEDULE_PATH) as DaySchedule
	var files: Array[String] = []
	for file in DirAccess.get_files_at(Walk.OPPONENT_DIR):
		if file.begins_with("opponent_") and file.ends_with(".tres"):
			files.append(file)
	files.sort()
	for file in files:
		var opponent := load(Walk.OPPONENT_DIR + file) as OpponentData
		if opponent != null:
			print("firstseen,%s,%s,%d" % [file.get_basename(), opponent.display_name, Walk.first_head_day(schedule, opponent)])


func _fail(reason: String) -> void:
	print("STORY WALK FAIL (%s)" % reason)
	quit(1)
