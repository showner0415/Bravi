extends RefCounted
## 1장을 빨리 만져 보는 4일차 아침 저장(계획 066 결정 1635). 스모크의 열림 다리와 저장 도구(story_save_main.gd)가 같은 함수로 짓는다.

const Session := preload("res://scripts/game_session.gd")

## 사용자가 불러 쓰는 따로 둔 파일. 영업 세이브도 플레이테스트 저장도 아니다.
const DEFAULT_PATH := "user://bravi_story_ch1_save.json"
const PLAYTEST_PATH := "user://bravi_playtest_save.json"
const DAY := 4
const REPUTATION := 40
const MONEY := 100
const DICE_SEED := 7
## 첫머리를 본 표시와 해낸 일 아홉 — 5일차의 첫날이 되는 문턱(평판 24 · 해낸 일 9 · 날 5)을 그날 폐점에서 채운다.
const BASE_FLAGS := ["story.prologue", "story.tally.9"]

## 2장용(계획 068 1731): 1장이 5일차에 해냄으로 끝났고(그때 해낸 수 9) 지금까지 해낸 수가 14 — 8일차 폐점에 2장의 문(첫날 9)이 열린다(평판 14 · 1장 뒤 해낸 5 · 날 9).
const CHAPTER_TWO_DAY := 8
const CHAPTER_TWO_PATH := "user://bravi_story_ch2_save.json"
const CHAPTER_TWO_FLAGS := ["story.prologue", "story.done.sheath.5.kept.9", "story.tally.14"]
## 3장용(계획 068b 1821): 2장이 9일차에 해냄으로 끝났고(그때 해낸 수 15) 지금 17 — 10일차 폐점에 3장의 문(첫날 11)이 열린다(평판 16 · 2장 뒤 해낸 2 · 날 6 · 뜸 2).
const CHAPTER_THREE_DAY := 10
const CHAPTER_THREE_PATH := "user://bravi_story_ch3_save.json"
const CHAPTER_THREE_FLAGS := ["story.prologue", "story.done.sheath.5.kept.9", "story.done.hearing.9.kept.15", "story.tally.17"]
## 4장용(계획 070 1840): 3장이 11일차에 해냄으로 끝났고(그때 해낸 수 18) 지금 22 — 13일차 폐점에 4장의 문(첫날 14)이 열린다(평판 40 ≥ 16 · 3장 뒤 해낸 4 · 11 + 간격 3 = 14 ≤ 13 + 1).
const CHAPTER_FOUR_DAY := 13
const CHAPTER_FOUR_PATH := "user://bravi_story_ch4_save.json"
const CHAPTER_FOUR_FLAGS := ["story.prologue", "story.done.sheath.5.kept.9", "story.done.hearing.9.kept.15", "story.done.ledger.11.kept.18", "story.tally.22"]
## -Base: 3장 끝만 못 해냄으로 바꿔 4장의 base 갈래를 본다(4장과만).
const CHAPTER_FOUR_BASE_FLAGS := ["story.prologue", "story.done.sheath.5.kept.9", "story.done.hearing.9.kept.15", "story.done.ledger.11.failed.18", "story.tally.22"]
## 5장용(계획 071 1861): 4장이 14일차에 해냄으로 끝났고(그때 해낸 수 24) 지금 26 — 16일차 폐점에 5장의 문(첫날 17)이 열린다(평판 40 ≥ 20 · 4장 뒤 해낸 2 · 14 + 뜸 3 = 17 ≤ 16 + 1).
const CHAPTER_FIVE_DAY := 16
const CHAPTER_FIVE_PATH := "user://bravi_story_ch5_save.json"
const CHAPTER_FIVE_FLAGS := ["story.prologue", "story.done.sheath.5.kept.9", "story.done.hearing.9.kept.15", "story.done.ledger.11.kept.18", "story.done.scar.14.kept.24", "story.tally.26"]
## -Base: 4장 끝만 못 해냄으로 바꿔 5장의 base 갈래를 본다(4 · 5장과만).
const CHAPTER_FIVE_BASE_FLAGS := ["story.prologue", "story.done.sheath.5.kept.9", "story.done.hearing.9.kept.15", "story.done.ledger.11.kept.18", "story.done.scar.14.failed.24", "story.tally.26"]
## -Retry: 5장이 한 번 진 채 열린 표시(첫날 17 · 갈래 letgo · 진 횟수 1) — 5장과만. -Base와 함께면 갈래는 base.
const CHAPTER_FIVE_RETRY_FLAG := "story.open.edict.17.letgo.1"
const CHAPTER_FIVE_RETRY_BASE_FLAG := "story.open.edict.17.base.1"
## 3장의 bent 갈래를 고르는 표시(-Bent — 3장과만).
const BENT_FLAG := "story.oath_bent"


## 장 번호(1 · 2 · 3 · 4)의 저장 날. 모르는 번호는 0.
static func day_of(chapter: int) -> int:
	match chapter:
		1:
			return DAY
		2:
			return CHAPTER_TWO_DAY
		3:
			return CHAPTER_THREE_DAY
		4:
			return CHAPTER_FOUR_DAY
		5:
			return CHAPTER_FIVE_DAY
	return 0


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


## 장 chapter(1~5)를 여는 날 아침의 저장. extra_flags는 갈래 입력(dunned_master · sparred_master · story.oath_bent)처럼 더하는 표시다(2장은 갈래가 하나라 쓰지 않는다). retry는 5장이 한 번 진 채 열린 표시를 더한다.
static func morning(extra_flags := PackedStringArray(), chapter := 1, base := false, retry := false) -> Dictionary:
	var flags: Array = BASE_FLAGS.duplicate()
	if chapter == 2:
		flags = CHAPTER_TWO_FLAGS.duplicate()
	elif chapter == 3:
		flags = CHAPTER_THREE_FLAGS.duplicate()
	elif chapter == 4:
		flags = (CHAPTER_FOUR_BASE_FLAGS if base else CHAPTER_FOUR_FLAGS).duplicate()
	elif chapter == 5:
		flags = (CHAPTER_FIVE_BASE_FLAGS if base else CHAPTER_FIVE_FLAGS).duplicate()
		if retry:
			flags.append(CHAPTER_FIVE_RETRY_BASE_FLAG if base else CHAPTER_FIVE_RETRY_FLAG)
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


static func _normal(path: String) -> String:
	return ProjectSettings.globalize_path(path).replace("\\", "/").to_lower()
