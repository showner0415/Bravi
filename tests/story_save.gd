extends RefCounted
## 장을 빨리 만져 보는 장 문 앞 아침 저장(계획 066 결정 1635 · 075c 2070). 스모크의 열림 다리와 저장 도구(story_save_main.gd)가 같은 함수로 짓는다.

const Session := preload("res://scripts/game_session.gd")

## 사용자가 불러 쓰는 따로 둔 파일. 영업 세이브도 플레이테스트 저장도 아니다.
const DEFAULT_PATH := "user://bravi_story_ch1_save.json"
const PLAYTEST_PATH := "user://bravi_playtest_save.json"
const REPUTATION := 40
const MONEY := 100
const DICE_SEED := 7
const PROLOGUE_FLAG := "story.prologue"
## 장의 id와 첫날(min_day) — 아침은 첫날 − 1. 데이터(data/story/chapter_0*.tres)의 문 칸과 같아야 한다(T407이 지킨다).
const CHAPTER_IDS: Array[String] = ["sheath", "hearing", "ledger", "scar", "edict", "circuit", "purse", "league", "rite", "draft", "unended", "posted", "signs"]
const MIN_DAYS: Array[int] = [5, 20, 33, 46, 60, 80, 108, 136, 164, 192, 220, 250, 280]
## 장마다 문의 해낸 수(min_done) — 데이터의 문 칸과 같아야 한다(T407). 076c 2107: 2장이 28이 되어 장마다 다르다.
const MIN_DONES: Array[int] = [9, 28, 24, 24, 24, 12, 12, 12, 12, 12, 12, 12, 12]
## 그 장을 해낸 날에 더해지는 해낸 수.
const KEPT_EXTRA := 3
const CHAPTER_TWO_PATH := "user://bravi_story_ch2_save.json"
const CHAPTER_THREE_PATH := "user://bravi_story_ch3_save.json"
const CHAPTER_FOUR_PATH := "user://bravi_story_ch4_save.json"
const CHAPTER_FIVE_PATH := "user://bravi_story_ch5_save.json"
## -Retry: 5장이 한 번 진 채 열린 표시(첫날 · 갈래 letgo · 진 횟수 1) — 5장과만. -Base와 함께면 갈래는 base.
const CHAPTER_FIVE_RETRY_FLAG := "story.open.edict.60.letgo.1"
const CHAPTER_FIVE_RETRY_BASE_FLAG := "story.open.edict.60.base.1"
## 3장의 bent 갈래를 고르는 표시(-Bent — 3장과만).
const BENT_FLAG := "story.oath_bent"


## 장 k(1~5)의 문 앞에서 그 장 폐점에 센 해낸 수(M_k = E_(k−1) + 그 장의 min_done). 1장 9, 2장 40, 3장 67 …
static func tally_for(chapter: int) -> int:
	var total := 0
	for k in range(1, chapter + 1):
		total += MIN_DONES[k - 1]
	return total + KEPT_EXTRA * (chapter - 1)


## 장 k를 해낸 날의 해낸 수(E_k = M_k + 3).
static func kept_tally(chapter: int) -> int:
	return tally_for(chapter) + KEPT_EXTRA


## 장 k(1~5)가 해냄(kept) 또는 못 해냄(failed)으로 끝난 표시.
static func done_flag(chapter: int, kept := true) -> String:
	return "story.done.%s.%d.%s.%d" % [CHAPTER_IDS[chapter - 1], MIN_DAYS[chapter - 1], "kept" if kept else "failed", kept_tally(chapter)]


## 장 chapter를 여는 아침의 깃발: 앞 장들이 끝났고 해낸 수는 M_chapter. base는 바로 앞 장만 못 해냄으로 바꾼다.
static func chapter_flags(chapter: int, base := false) -> Array:
	var flags: Array = [PROLOGUE_FLAG]
	for k in range(1, chapter):
		var kept := not (base and k == chapter - 1)
		flags.append(done_flag(k, kept))
		flags.append("story.end.%s.%s" % [CHAPTER_IDS[k - 1], "kept" if kept else "failed"])
	flags.append("story.tally.%d" % tally_for(chapter))
	if chapter >= 2:
		flags.append("story.act.1")
	return flags


## 긴 일정의 다리용: 1~done_count장이 끝났고 해낸 수는 E_done_count(어느 장도 그 폐점에 열리지 않는다).
static func finished_flags(done_count: int) -> Array:
	var flags: Array = [PROLOGUE_FLAG]
	for k in range(1, done_count + 1):
		flags.append(done_flag(k))
		flags.append("story.end.%s.kept" % CHAPTER_IDS[k - 1])
	flags.append("story.tally.%d" % kept_tally(done_count))
	if done_count >= 1:
		flags.append("story.act.1")
	return flags


## 장 번호(1~5)의 저장 날(첫날 − 1). 모르는 번호는 0.
static func day_of(chapter: int) -> int:
	if chapter < 1 or chapter > MIN_DAYS.size():
		return 0
	return MIN_DAYS[chapter - 1] - 1


## 장 번호의 따로 둔 저장 파일. 모르는 번호는 빈 글.
static func default_path(chapter: int) -> String:
	match chapter:
		1:
			return DEFAULT_PATH
		2:
			return CHAPTER_TWO_PATH
		3:
			return CHAPTER_THREE_PATH
		4:
			return CHAPTER_FOUR_PATH
		5:
			return CHAPTER_FIVE_PATH
	return ""


## 계획 076(2078): 저장 날보다 from_day가 이른 실제 일정의 연계 판이 맡아 정산된 것처럼 그 끝 표시(chain.* · knot.*)를 센다. 날을 박지 않고 실제 일정의 tales에서 읽는다.
static func chain_flags(day: int) -> Array:
	var flags: Array = []
	var schedule := load(Session.SCHEDULE_PATH) as DaySchedule
	if schedule == null:
		return flags
	for tale: TaleData in schedule.tales:
		if tale == null or tale.chain == &"" or tale.commission == null:
			continue
		if tale.chapter == &"":
			if tale.from_day >= day:
				continue
		else:
			# 장 묶음 판(결정 2099): 그 장의 늘 해냄 첫날 + 기다림이 저장 날보다 이른 것만 맡은 것으로 센다
			var home := CHAPTER_IDS.find(String(tale.chapter))
			if home < 0 or MIN_DAYS[home] + tale.chapter_wait_days >= day:
				continue
		for flag in tale.commission.sets_flags:
			if (flag.begins_with("chain.") or flag.begins_with("knot.")) and not flags.has(flag):
				flags.append(flag)
	return flags


## 장 chapter(1~5)를 여는 날 아침의 저장. extra_flags는 갈래 입력(dunned_master · sparred_master · story.oath_bent)처럼 더하는 표시다(2장은 갈래가 하나라 쓰지 않는다). retry는 5장이 한 번 진 채 열린 표시를 더한다.
static func morning(extra_flags := PackedStringArray(), chapter := 1, base := false, retry := false) -> Dictionary:
	var flags: Array = chapter_flags(chapter, base and chapter >= 4)
	if chapter == 5 and retry:
		flags.append(CHAPTER_FIVE_RETRY_BASE_FLAG if base else CHAPTER_FIVE_RETRY_FLAG)
	for flag in chain_flags(day_of(chapter)):
		if not flags.has(flag):
			flags.append(flag)
	for flag in extra_flags:
		if flag != "" and not flags.has(flag):
			flags.append(flag)
	return {"version": DayState.SAVE_VERSION, "day": day_of(chapter), "money": MONEY, "owned": [], "reputation": REPUTATION,
		"dice_seed": DICE_SEED, "flags": flags}


## 이 경로에 써도 되는가. 되면 빈 글, 안 되면 까닭. 영업 세이브(기본 저장)와 플레이테스트 저장은 거절한다 — 사용자의 세이브를 덮지 않는다.
static func refusal(path: String) -> String:
	if path.strip_edges() == "":
		return "경로가 비었다"
	var target := _normal(path)
	for guarded: String in [Session.SAVE_PATH, PLAYTEST_PATH]:
		for suffix: String in ["", ".tmp"]:
			if target == _normal(guarded + suffix):
				return "%s는 막아 둔 저장이다" % guarded
	return ""


## 다른 장의 따로 둔 파일이면 그 까닭, 아니면 빈 글(1 · 2장 파일에 3장 저장을 덮지 않는다).
static func other_chapter_refusal(path: String, chapter: int) -> String:
	for other in [1, 2, 3, 4, 5]:
		if other != chapter and _normal(path) == _normal(default_path(other)):
			return "%s는 %d장의 저장 파일이다" % [default_path(other), other]
	return ""


## 날 저장(-Day, plan 076c 2109)의 따로 둔 파일.
static func day_path(day: int) -> String:
	return "user://bravi_story_d%d_save.json" % day


## 저장 도구가 받는 날(076c의 20 · 25 · 30, 094 2251의 37 · 40 · 55, 073 2706 · 073b 2749의 61 · 78 · 87, 203 3259의 249 · 250 · 310, 207 3305의 279 · 280 · 338).
const SAVE_DAYS: Array[int] = [20, 25, 30, 37, 40, 55, 61, 78, 87, 79, 114, 98, 108, 117, 126, 136, 150, 164, 165, 155, 220, 223, 233, 249, 250, 262, 310, 279, 280, 338]
## 073 2706: 1막이 닫힌 날 + 1의 아침 — 그 날의 손(날이 손을 정한다).
const ACT_END_HANDS := {61: "always", 78: "half", 87: "fail"}
## 101 2812: 6장이 열리는 폐점의 날(첫날 − 1) 아침 — 그 날의 손. 기대 값이며 C4 걷기의 실제 첫날 − 1로 굳힌다.
const ACT_TWO_HANDS := {79: "always", 114: "fail"}
## 108 2888 — 사는 손으로 걷고, 장 id(둘째 칸)가 있으면 그 장의 첫날 = 저장 날.
# 113 2962: 판 S-L-5의 저장 — 사는 손으로 걷는 같은 길
const SHOP_SAVE_HANDS := {98: ["always", ""], 108: ["always", "purse"], 117: ["half", "purse"], 126: ["always", ""], 136: ["always", "league"], 150: ["always", ""], 164: ["always", ""], 165: ["half", ""], 155: ["always", ""], 220: ["always", "unended"], 223: ["half", ""], 233: ["always", ""], 262: ["fail", "unended"], 249: ["declinekey", ""], 250: ["always", "posted"], 310: ["fail", "posted"], 279: ["half", ""], 280: ["always", "signs"], 338: ["fail", "signs"]}


## 매듭을 못 해낸 손(-KnotFail)의 날 저장 파일(094 2251). 해낸 손의 파일과 따로다.
static func day_fail_path(day: int) -> String:
	return "user://bravi_story_d%d_fail_save.json" % day


## 다른 날(또는 day 0이면 어느 날이든)의 따로 둔 파일이면 그 까닭, 아니면 빈 글. fail은 쓰려는 파일이 못 해낸 손의 것인가.
static func other_day_refusal(path: String, day: int, fail := false) -> String:
	for other in SAVE_DAYS:
		for other_fail in [false, true]:
			if other == day and other_fail == fail:
				continue
			var guarded := day_fail_path(other) if other_fail else day_path(other)
			if _normal(path) == _normal(guarded):
				return "%s는 %d일차의 저장 파일이다" % [guarded, other]
	return ""


static func _normal(path: String) -> String:
	return ProjectSettings.globalize_path(path).replace("\\", "/").to_lower()
