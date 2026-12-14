extends SceneTree
## 장을 빨리 만져 보는 저장 쓰기(계획 066 결정 1635 · 068 1731). 실행: tools/play-story-ch1.ps1 [-Chapter 1|2|3|4|5] [-Bent(3장만)] [-Base(4 · 5장만)] [-Retry(5장만)] [-Day 20|25|30|37|40|55|61|78|87|79|114 [-KnotFail(40 · 55만)]] [-NoPlay] [-Flags dunned_master,sparred_master].
## 따로 둔 파일 하나만 쓴다 — 받은 경로가 기본 저장이거나 플레이테스트 저장이면 쓰지 않고 FAIL이다. 설정 파일은 건드리지 않는다.

const StorySave := preload("res://tests/story_save.gd")
const SaveStore := preload("res://scripts/save_store.gd")
const Walk := preload("res://tests/story_walk.gd")
const Session := preload("res://scripts/game_session.gd")


func _initialize() -> void:
	var chapter := 1
	var path := ""
	var bent := false
	var base := false
	var retry := false
	var day_n := 0
	var knot_fail := false
	var extra := PackedStringArray()
	for arg in OS.get_cmdline_user_args():
		if arg.begins_with("--day="):
			day_n = int(arg.substr(6))
		elif arg == "--knotfail":
			knot_fail = true
		elif arg == "--bent":
			bent = true
		elif arg == "--base":
			base = true
		elif arg == "--retry":
			retry = true
		elif arg.begins_with("--chapter="):
			chapter = int(arg.substr(10))
		elif arg.begins_with("--path="):
			path = arg.substr(7)
		elif arg.begins_with("--flags="):
			extra = PackedStringArray(arg.substr(8).split(",", false))
	if day_n > 0:
		_write_day(day_n, path, bent or base or retry or not extra.is_empty(), knot_fail)
		return
	if knot_fail:
		_fail("-KnotFail은 -Day 40 · 55와만 쓴다")
		return
	if StorySave.day_of(chapter) == 0 or chapter > 5:
		_fail("장 %d의 저장은 없다(1 · 2 · 3 · 4 · 5)" % chapter)
		return
	if bent and chapter != 3:
		_fail("-Bent는 -Chapter 3과만 쓴다")
		return
	if base and chapter != 4 and chapter != 5:
		_fail("-Base는 -Chapter 4 · 5와만 쓴다")
		return
	if retry and chapter != 5:
		_fail("-Retry는 -Chapter 5와만 쓴다")
		return
	if bent and not extra.has(StorySave.BENT_FLAG):
		extra.append(StorySave.BENT_FLAG)
	if path == "":
		path = StorySave.default_path(chapter)
	var refusal := StorySave.refusal(path)
	if refusal == "":
		refusal = StorySave.other_chapter_refusal(path, chapter)
	if refusal == "":
		refusal = StorySave.other_day_refusal(path, 0)
	if refusal != "":
		_fail(refusal)
		return
	var morning := StorySave.morning(extra, chapter, base, retry)
	if not SaveStore.write(path, morning):
		_fail("저장을 쓰지 못했다: %s" % path)
		return
	var back: Dictionary = SaveStore.read(path)
	if int(back.get("day", 0)) != StorySave.day_of(chapter):
		_fail("쓴 저장을 다시 읽지 못했다: %s" % path)
		return
	print("STORY SAVE OK %s %s" % [path, ProjectSettings.globalize_path(path)])
	quit(0)


## --day=N: 늘 해냄 손의 N일차 아침(61 · 78 · 87은 그날의 손 — 073 2706 · 073b 2749, 98 · 108 · 117은 108 2888). 플래그를 조립하지 않고 100일 골든과 같은 걷기의 마지막 줄을 받는다(plan 076c 2109).
func _write_day(day_n: int, path: String, mixed: bool, knot_fail := false) -> void:
	if mixed:
		_fail("-Day는 장 갈래(-Bent · -Base · -Retry · -Flags)와 함께 쓰지 않는다")
		return
	if not StorySave.SAVE_DAYS.has(day_n):
		_fail("-Day는 %s만 받는다" % str(StorySave.SAVE_DAYS))
		return
	# 37일차 아침은 매듭 판이 그날 줄의 머리라 못 해낸 갈래가 따로 없다(2251).
	if knot_fail and not [40, 55].has(day_n):
		_fail("-KnotFail은 -Day 40 · 55와만 쓴다")
		return
	if path == "":
		path = StorySave.day_fail_path(day_n) if knot_fail else StorySave.day_path(day_n)
	var refusal := StorySave.refusal(path)
	if refusal == "":
		refusal = StorySave.other_chapter_refusal(path, 0)
	if refusal == "":
		refusal = StorySave.other_day_refusal(path, day_n, knot_fail)
	if refusal != "":
		_fail(refusal)
		return
	var built := load(Session.SCHEDULE_PATH) as DaySchedule
	# 073 2706: 1막이 닫힌 날의 아침은 사는 손(lasting)이 그날 손으로 걸어 돈 · 산 물건까지 받는다.
	var act_end := StorySave.ACT_END_HANDS.has(day_n)
	# 101 2812: 6장 열림의 저장 날은 하루 더(day_n + 1) 걸어 그 폐점에 6장이 열렸는지 본다.
	var act_two := StorySave.ACT_TWO_HANDS.has(day_n)
	var hand: String = "always"
	if act_end:
		hand = StorySave.ACT_END_HANDS[day_n]
	elif act_two:
		hand = StorySave.ACT_TWO_HANDS[day_n]
	# 108 2888: 가게의 저장 날(98 · 108 · 117)도 사는 손으로 걷는다. 장 id가 있으면 그 장의 첫날이 저장 날과 같은지 본다.
	var shop_day := StorySave.SHOP_SAVE_HANDS.has(day_n)
	var shop_chapter := ""
	if shop_day:
		hand = StorySave.SHOP_SAVE_HANDS[day_n][0]
		shop_chapter = StorySave.SHOP_SAVE_HANDS[day_n][1]
	Walk.install_hand(hand, &"runner", built)
	var errs: Array[String] = []
	var walk_days := day_n + 1 if act_two else (day_n if shop_chapter != "" else day_n - 1)
	var rows := Walk.walk(hand, walk_days, errs, built, "lasting" if act_end or act_two or shop_day else "")
	if not errs.is_empty():
		_fail("걷기 오류: %s" % errs[0])
		return
	if rows.size() != walk_days:
		_fail("걸은 줄 수 %d, 기대 %d" % [rows.size(), walk_days])
		return
	var last: Dictionary = rows[day_n - 2]
	var morning_flags: Array = (last["flags"] as Array).duplicate()
	if knot_fail:
		morning_flags.erase("sister_sword_kept")
	var owned_now: Array = last["owned_ids"] if act_end or act_two or shop_day else []
	if shop_chapter != "":
		var chapter_first := 0
		for entry in Walk.chapter_summary(rows, built.chapters):
			if String(entry["id"]) == shop_chapter:
				chapter_first = int(entry["first"])
		print("STORY SAVE ACTSHOP hand=%s %s_first=%d" % [hand, shop_chapter, chapter_first])
		if chapter_first != day_n:
			_fail("%s장 첫날 %d이 저장 날 %d와 다르다 — SAVE_DAYS · SHOP_SAVE_HANDS를 고친다" % [shop_chapter, chapter_first, day_n])
			return
	if act_two:
		var circuit_first := 0
		for entry in Walk.chapter_summary(rows, built.chapters):
			if String(entry["id"]) == "circuit":
				circuit_first = int(entry["first"])
		print("STORY SAVE ACTTWO hand=%s circuit_first=%d" % [hand, circuit_first])
		if circuit_first != day_n + 1:
			_fail("6장 첫날 %d이 저장 날 + 1과 다르다 — SAVE_DAYS · ACT_TWO_HANDS를 고친다" % circuit_first)
			return
	if act_end:
		var ending := Walk._end_day_of(Walk.chapter_summary(rows, built.chapters))
		print("STORY SAVE ACTEND hand=%s ending=%d" % [hand, ending])
		if ending + 1 != day_n:
			_fail("1막이 닫힌 날 %d + 1이 저장 날 %d와 다르다 — SAVE_DAYS · ACT_END_HANDS를 고친다" % [ending, day_n])
			return
		# 음수 돈도 그대로 쓴다 — 게임의 정산에 돈의 바닥이 없다(day_state의 money -= expenses), 못 해냄 손의 빚이 그 저장의 실제 모습(073 2706)
	var morning: Dictionary = Walk._morning(day_n, morning_flags, int(last["money"]), int(last["reputation"]), owned_now)
	if not SaveStore.write(path, morning):
		_fail("저장을 쓰지 못했다: %s" % path)
		return
	var back: Dictionary = SaveStore.read(path)
	if int(back.get("day", 0)) != day_n:
		_fail("쓴 저장을 다시 읽지 못했다: %s" % path)
		return
	var check: DayState = Walk._day(built)
	if not check.restore(back):
		_fail("쓴 저장을 되돌리지 못했다: %s" % path)
		return
	var duels: int = (load(Session.ECONOMY_PATH) as EconomyRules).duels_per_day
	print("STORY SAVE OK %s %s" % [path, ProjectSettings.globalize_path(path)])
	print("STORY SAVE FRONT day=%d %s" % [day_n, Walk._front(check.data, day_n, duels)])
	var line_ids: Array[String] = []
	for listed in check.data.commissions:
		line_ids.append(Walk._stem(listed))
	print("STORY SAVE LINE %d guests=%d %s" % [day_n, check.commission_count(), "|".join(line_ids)])
	quit(0)


func _fail(reason: String) -> void:
	print("STORY SAVE FAIL (%s)" % reason)
	quit(1)
