extends SceneTree
## 걷기 러너(계획 065 결정 1591). 실행: tests/run_story_walk.ps1 -Mode base|frame|only5|only11 [-WriteGolden] [-Hands always,half,...] [-Days 100] [-Old14] [-Gates draft,ch2=20/24/20/6/34].
## -Old14는 옛 14일 일정(tests/old14.gd)을 바탕으로 걷는다(골든 N = 42), 아니면 실제 일정(골든 N = 100). 골든 경로는 tale_walk_N · tale_walk_N_nostory · story_walk_N이다.
## frame은 실제 일정 + 시험용 장 다섯(WALK_THRESHOLDS), only5는 실제 일정 + 조건 없는 5장 하나, only11은 실제 일정 + 문 칸을 비운 실제 11장(unended) 사본 하나다(계획 129 3172). 모두 점수 손만 걷고 walkchap · band 줄과 walksum의 장 칸을 더한다.
## act2 · act2leak(계획 098 2775)는 실제 일정 + 실제 1막 뒤에 시험용 장 여섯(6~11장)을 붙인다. -Long과만 돌고 walkactslot 줄을 더한다(-Act2Gates로 문 표를 덮어씀). 두 모드의 ch5= · bandend · band,<손>,end는 11장이라 읽지 않는다.
## act3 · act3leak(계획 200 3227)은 실제 1 · 2막 뒤에 시험용 장 여섯(12~17장)을 붙인다. -Long과만 돌고 bandfinal 줄을 더한다(-Act3Gates로 문 표를 덮어씀). 두 모드의 ch5= · ch11 칸 · bandend · band,<손>,end는 17장이라 읽지 않는다.
## 기록 손(calm · hurt · decline)과 점수 손(always · half · halfb · fail · failhurt · declinekey · ch5lose · ch5losedecline · ch5worst)은 한 실행에 섞지 않는다 — 섞으면 걷지 않고 FAIL이다.
## -WriteGolden은 손 없이 주면 기록 손만 걷고 install_hand를 부르지 않는다. 점수 손의 실행만 install_hand(러너 토큰)를 부른다.
## 점수 손의 줄 골든(계획 068 1730): -Mode base -Hands always -WriteGolden이 story_walk_42.txt에 쓰고 -CheckGolden이 같은 실행의 줄을 견준다.
## 그 밖의 손 · 모드 · -NoStory로는 쓰지도 견주지도 않는다(always 하나만 — 다른 손은 install_hand가 고친 자원을 뒤 손과 섞는다).

const Walk := preload("res://tests/story_walk.gd")
const Session := preload("res://scripts/game_session.gd")

const Fixture := preload("res://tests/story_fixture.gd")
const Old14 := preload("res://tests/old14.gd")

const GOLDEN_FMT := "res://tests/golden/tale_walk_%d.txt"
const NOSTORY_GOLDEN_FMT := "res://tests/golden/tale_walk_%d_nostory.txt"
const STORY_GOLDEN_FMT := "res://tests/golden/story_walk_%d.txt"
const OLD14_GOLDEN_DAYS := 42
const REAL_GOLDEN_DAYS := 100
const LONG_GOLDEN_DAYS := 500
const DEFAULT_DAYS := 100
const GOLDEN_HAND := "always"

## 걷는 바탕(-Old14면 옛 14일)의 _print_firstseen용 일정. _initialize가 정한다.
var _walked_schedule: DaySchedule


func _initialize() -> void:
	var mode := "base"
	var hands: PackedStringArray = []
	var days := DEFAULT_DAYS
	var write_golden := false
	var no_story := false
	var check_golden := false
	var old14 := false
	var gates := ""
	var long_walk := false
	var shop := ""
	var act2_gates := ""
	var act3_gates := ""
	for arg in OS.get_cmdline_user_args():
		if arg.begins_with("--mode="):
			mode = arg.substr(7)
		elif arg.begins_with("--hands="):
			hands = PackedStringArray(arg.substr(8).split(",", false))
		elif arg.begins_with("--days="):
			days = int(arg.substr(7))
		elif arg == "--write-golden":
			write_golden = true
		elif arg == "--no-story":
			no_story = true
		elif arg == "--check-golden":
			check_golden = true
		elif arg == "--old14":
			old14 = true
		elif arg == "--long":
			long_walk = true
		elif arg.begins_with("--gates="):
			gates = arg.substr(8)
		elif arg.begins_with("--shop="):
			shop = arg.substr(7)
		elif arg.begins_with("--act2-gates="):
			act2_gates = arg.substr(13)
		elif arg.begins_with("--act3-gates="):
			act3_gates = arg.substr(13)
	var golden_days := REAL_GOLDEN_DAYS
	if old14:
		golden_days = OLD14_GOLDEN_DAYS
	elif days == LONG_GOLDEN_DAYS:
		golden_days = LONG_GOLDEN_DAYS
	if long_walk and (days != LONG_GOLDEN_DAYS or old14):
		_fail("--long은 500일 실제 일정만 걷는다(-Old14와 함께 못 쓴다, 일수 %d)" % days)
		return
	var golden_path := GOLDEN_FMT % golden_days
	var nostory_golden_path := NOSTORY_GOLDEN_FMT % golden_days
	var story_golden_path := STORY_GOLDEN_FMT % golden_days
	if mode != "base" and mode != "frame" and mode != "only5" and mode != "only11" and mode != "act2" and mode != "act2leak" and mode != "act3" and mode != "act3leak":
		_fail("mode %s는 없다 (base · frame · only5 · only11 · act2 · act2leak · act3 · act3leak)" % mode)
		return
	var act2_mode := mode == "act2" or mode == "act2leak"
	var act3_mode := mode == "act3" or mode == "act3leak"
	if act3_mode and not long_walk:
		_fail("act3 · act3leak는 -Long과만 돈다(3막은 100일 안에 안 끝난다)")
		return
	if act3_mode and old14:
		_fail("act3 · act3leak는 -Old14와 함께 못 쓴다")
		return
	if act3_gates != "" and not act3_mode:
		_fail("--act3-gates는 -Mode act3 · act3leak에서만 쓴다")
		return
	if act3_mode and (check_golden or gates != ""):
		_fail("act3 · act3leak는 -CheckGolden · -Gates와 함께 못 쓴다")
		return
	if act3_gates != "" and act2_gates != "":
		_fail("--act3-gates는 --act2-gates와 함께 못 쓴다")
		return
	if act2_mode and not long_walk:
		_fail("act2 · act2leak는 -Long과만 돈다(2막은 100일 안에 안 끝난다)")
		return
	if act2_mode and old14:
		_fail("act2 · act2leak는 -Old14와 함께 못 쓴다")
		return
	if act2_gates != "" and not act2_mode:
		_fail("--act2-gates는 -Mode act2 · act2leak에서만 쓴다")
		return
	if mode != "base" and write_golden:
		_fail("-WriteGolden은 base만 쓴다")
		return
	if mode != "base" and no_story:
		_fail("-NoStory는 base만 쓴다(frame · only5는 이미 시험용 장이다)")
		return
	if gates != "":
		if old14 or write_golden or check_golden or no_story or mode != "base":
			_fail("--gates는 -Mode base의 실제 일정에서만 쓴다(-Old14 · -WriteGolden · -CheckGolden · -NoStory · frame · only5와 함께 못 쓴다)")
			return
	if hands.is_empty():
		if write_golden:
			hands = PackedStringArray(Walk.RECORD_HANDS)
		elif mode == "frame" or act2_mode or act3_mode:
			hands = PackedStringArray(Walk.SCORE_HANDS)
			hands.append_array(PackedStringArray(Walk.FRAME_HANDS))
		elif mode == "only5":
			hands = PackedStringArray(Walk.FIVE_HANDS)
		elif mode == "only11":
			hands = PackedStringArray(Walk.ELEVEN_HANDS)
		else:
			hands = PackedStringArray(Walk.SCORE_HANDS)
			hands.append_array(PackedStringArray(Walk.FRAME_HANDS))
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
	if records > 0 and scores > 0:
		_fail("record and score hands in one run")
		return
	if shop != "":
		if not _shop_ok(shop):
			_fail("--shop %s는 없다 (lasting · daily · daily:<하루치 id>)" % shop)
			return
		if write_golden or check_golden or old14 or records > 0:
			_fail("--shop은 -WriteGolden · -CheckGolden · -Old14 · 기록 손과 함께 못 쓴다")
			return
	var only_always := hands.size() == 1 and hands[0] == GOLDEN_HAND
	if write_golden and scores > 0 and not (only_always and mode == "base" and not no_story):
		_fail("a score hand writes a golden only with -Mode base -Hands always (no -NoStory)")
		return
	if check_golden and not (only_always and mode == "base" and not no_story and not write_golden and days == golden_days):
		_fail("-CheckGolden takes only -Mode base -Hands always with %d days (no -NoStory, no -WriteGolden)" % golden_days)
		return
	if golden_days == LONG_GOLDEN_DAYS and (write_golden or check_golden) and not (mode == "base" and only_always and not no_story):
		_fail("500일의 골든은 -Mode base -Hands always만 쓴다(기록 손 · -NoStory의 500 골든은 없다)")
		return
	if mode != "base" and records > 0:
		_fail("frame · only5는 점수 손만 걷는다")
		return
	if write_golden and days != golden_days:
		_fail("-WriteGolden은 %d일만 쓴다" % golden_days)
		return
	var errs: Array[String] = []
	var golden: PackedStringArray = []
	var walked := 0
	# 실제 일정과 그 사본을 걷는 동안 쥔다(자원 캐시가 약한 참조).
	var real: DaySchedule = Old14.schedule() if old14 else (load(Session.SCHEDULE_PATH) as DaySchedule)
	if gates != "":
		var gate_errs: Array[String] = []
		real = Walk.gates_schedule(real, gates, gate_errs)
		if not gate_errs.is_empty():
			_fail("--gates %s: %s" % [gates, "; ".join(PackedStringArray(gate_errs))])
			return
		print("INFO,gates,%s" % gates)
	if shop != "":
		print("INFO,shop,%s" % shop)
	_walked_schedule = real
	# base는 실제 일정(장이 켜졌으면 장의 칸도 걷는다), -NoStory는 장을 뺀 사본(옛 골든 · 장 밖의 셈).
	var built: DaySchedule = real
	if mode == "frame":
		built = Walk.frame_schedule(real)
	elif mode == "only5":
		built = Walk.only5_schedule(real)
	elif mode == "only11":
		built = Walk.only11_schedule(real)
	elif act2_mode:
		var act2_errs: Array[String] = []
		built = Walk.act2_schedule(real, mode == "act2leak", act2_gates, act2_errs)
		if not act2_errs.is_empty():
			_fail("--act2-gates %s: %s" % [act2_gates, "; ".join(PackedStringArray(act2_errs))])
			return
		if act2_gates != "":
			print("INFO,act2gates,%s" % act2_gates)
	elif act3_mode:
		var act3_errs: Array[String] = []
		built = Walk.act3_schedule(real, mode == "act3leak", act3_gates, act3_errs)
		if not act3_errs.is_empty():
			_fail("--act3-gates %s: %s" % [act3_gates, "; ".join(PackedStringArray(act3_errs))])
			return
		if act3_gates != "":
			print("INFO,act3gates,%s" % act3_gates)
	elif no_story:
		built = Fixture.without_story(real)
	var summaries := {}
	var story_walk_lines := PackedStringArray()
	var story_digest_lines := PackedStringArray()
	for hand in hands:
		if scores > 0:
			Walk.install_hand(hand, &"runner", built)
		var rows := Walk.walk(hand, days, errs, built, shop)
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
				var walk_text: String = Walk.walk_line(hand, row, done_total)
				print(walk_text)
				if only_always:
					story_walk_lines.append(walk_text)
					story_digest_lines.append("digest,%s" % Walk.digest_line(hand, row))
			else:
				golden.append(Walk.digest_line(hand, row))
		if scores > 0:
			var last: Dictionary = {}
			if not rows.is_empty():
				last = rows[rows.size() - 1]
			var sum_text := "walksum,%s,%d,%d,%d,%d,%d,%d,%d" % [hand, rows.size(), fights, injured, cost, done_total, int(last.get("reputation", 0)), int(last.get("money", 0))]
			var end_summary: Array[Dictionary] = []
			if not built.chapters.is_empty():
				var summary := Walk.chapter_summary(rows, built.chapters)
				summaries[hand] = summary
				end_summary = summary
				for line in Walk.chapter_lines(hand, summary):
					print(line)
				for line in Walk.band_lines(hand, summary):
					print(line)
				for line in Walk.bandend_lines(hand, summary):
					print(line)
				if long_walk:
					for line in Walk.bandact_lines(hand, summary, built.chapters):
						print(line)
					for line in Walk.bandfinal_lines(hand, summary, built.chapters):
						print(line)
				sum_text += Walk.frame_summary(rows, built.chapters, summary, built.tales)
			print(sum_text)
			for line in Walk.knot_lines(hand, rows):
				print(line)
			for line in Walk.via_lines(hand, rows):
				print(line)
			if act2_mode:
				for line in Walk.actslot_lines(hand, rows, built.chapters):
					print(line)
			for line in Walk.short_lines(hand, rows):
				print(line)
			for line in Walk.ratio_lines(hand, rows, end_summary, long_walk):
				print(line)
			print(Walk.gap_line(hand, rows, end_summary))
			for line in Walk.gap_window_lines(hand, rows, end_summary):
				print(line)
			print(Walk.queue_line(hand, rows))
			for line in Walk.news_lines(hand, rows, built.news):
				print(line)
			for line in Walk.cameo_lines(hand, rows):
				print(line)
			for line in Walk.interlude_lines(hand, rows):
				print(line)
			for line in Walk.chain_lines(hand, rows, built.tales):
				print(line)
			for line in Walk.money_lines(hand, rows):
				print(line)
			if shop != "":
				for line in Walk.shop_lines(hand, shop, rows):
					print(line)
				for line in Walk.apprentice_lines(hand, rows):
					print(line)
				print(Walk.apprentice_second_line(hand, rows))
				if not end_summary.is_empty():
					print(Walk.shop_act_line(hand, shop, rows, Walk._act_end_day_of(end_summary, 2) if act2_mode or long_walk else 0))
			var foe_out := Walk.foe_lines(hand, rows, end_summary)
			for line in foe_out:
				print(line)
			for line in Walk.foe_week_lines(hand, rows, end_summary):
				print(line)
			for line in Walk.foe_week_window_lines(hand, rows, 99, 198):
				print(line)
			for line in Walk.foe_week_window_lines(hand, rows, 250, 349, "walkfoeweek3"):
				print(line)
			for line in Walk.act2_window_lines(hand, rows):
				print(line)
			for line in Walk.act2_window_lines(hand, rows, Walk.ACT2_RATIO_WINDOWS):
				print(line)
			for line in Walk.act2_window_lines(hand, rows, Walk.ACT3_RATIO_WINDOWS):
				print(line)
			for line in Walk.foe_sum_lines(hand, foe_out, Walk.ratio_lines(hand, rows, end_summary)):
				print(line)
			if long_walk:
				for line in Walk.act_ratio_lines(hand, rows, end_summary):
					print(line)
	if summaries.has("half") and summaries.has("halfb"):
		for line in Walk.half_pair_lines(summaries["half"], summaries["halfb"]):
			print(line)
	if not errs.is_empty():
		for message in errs:
			print("ERROR: %s" % message)
		_fail("걷기 오류 %d" % errs.size())
		return
	if scores == 0:
		for line in golden:
			print("digest,%s" % line)
	if no_story and not write_golden and scores == 0 and days == golden_days and hands == PackedStringArray(Walk.RECORD_HANDS):
		var expected := FileAccess.get_file_as_string(nostory_golden_path).strip_edges().split("\n")
		var mismatch := golden.size() != expected.size()
		for i in mini(golden.size(), expected.size()):
			if golden[i] != expected[i].strip_edges():
				mismatch = true
				break
		print("nostory golden %s" % ("DIFF" if mismatch else "SAME"))
		if mismatch:
			_fail("-NoStory의 줄이 %s와 다르다" % nostory_golden_path.get_file())
			return
	var story_golden := PackedStringArray()
	story_golden.append_array(story_walk_lines)
	story_golden.append_array(story_digest_lines)
	if check_golden:
		var want := PackedStringArray()
		for raw in FileAccess.get_file_as_string(story_golden_path).split("\n"):
			if raw.strip_edges() != "":
				want.append(raw.strip_edges())
		var differs := want.is_empty() or story_golden.size() != want.size()
		var at := 0
		for i in mini(story_golden.size(), want.size()):
			if story_golden[i] != want[i]:
				differs = true
				at = i
				print("story golden line %d now : %s" % [i + 1, story_golden[i]])
				print("story golden line %d want: %s" % [i + 1, want[i]])
				break
		print("story golden %s (%d lines, golden %d)" % ["DIFF" if differs else "SAME", story_golden.size(), want.size()])
		if differs:
			_fail("always의 줄이 %s와 다르다(%d째 줄 앞뒤)" % [story_golden_path.get_file(), at + 1])
			return
	if write_golden:
		var write_path := nostory_golden_path if no_story else golden_path
		var lines_to_write := golden
		if scores > 0:
			write_path = story_golden_path
			lines_to_write = story_golden
		var file := FileAccess.open(write_path, FileAccess.WRITE)
		if file == null:
			_fail("골든 파일을 열지 못함 %s" % write_path)
			return
		for line in lines_to_write:
			file.store_line(line)
		file.close()
	_print_firstseen()
	print("STORY WALK OK %d" % walked)
	quit(0)


## 상대마다 일정의 첫 바퀴에서 앞 셋에 처음 드는 날(1594). 0은 없음. 걷는 바탕(-Old14면 옛 14일)의 날을 본다.
func _print_firstseen() -> void:
	var schedule := _walked_schedule
	var files: Array[String] = []
	for file in DirAccess.get_files_at(Walk.OPPONENT_DIR):
		if file.begins_with("opponent_") and file.ends_with(".tres"):
			files.append(file)
	files.sort()
	for file in files:
		var opponent := load(Walk.OPPONENT_DIR + file) as OpponentData
		if opponent != null:
			print("firstseen,%s,%s,%d" % [file.get_basename(), opponent.display_name, Walk.first_head_day(schedule, opponent)])


func _shop_ok(policy: String) -> bool:
	if policy == "lasting" or policy == "daily":
		return true
	if not policy.begins_with("daily:"):
		return false
	var catalog := load(Session.CATALOG_PATH) as UpgradeCatalog
	if catalog == null:
		return false
	for upgrade in catalog.upgrades:
		if upgrade.daily and "daily:" + String(upgrade.id) == policy:
			return true
	return false


func _fail(reason: String) -> void:
	print("STORY WALK FAIL (%s)" % reason)
	quit(1)
