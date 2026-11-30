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


## 장 번호(1 · 2)의 저장 날. 모르는 번호는 0.
static func day_of(chapter: int) -> int:
	match chapter:
		1:
			return DAY
		2:
			return CHAPTER_TWO_DAY
	return 0


## 장 번호의 따로 둔 저장 파일. 모르는 번호는 빈 글.
static func default_path(chapter: int) -> String:
	match chapter:
		1:
			return DEFAULT_PATH
		2:
			return CHAPTER_TWO_PATH
	return ""


## 장 chapter(1 · 2)를 여는 날 아침의 저장. extra_flags는 갈래 입력(dunned_master · sparred_master)처럼 더하는 표시다(2장은 갈래가 하나라 쓰지 않는다).
static func morning(extra_flags := PackedStringArray(), chapter := 1) -> Dictionary:
	var flags: Array = BASE_FLAGS.duplicate() if chapter == 1 else CHAPTER_TWO_FLAGS.duplicate()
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


static func _normal(path: String) -> String:
	return ProjectSettings.globalize_path(path).replace("\\", "/").to_lower()
