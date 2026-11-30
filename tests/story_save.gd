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


## 4일차 아침의 저장. extra_flags는 갈래 입력(dunned_master · sparred_master)처럼 더하는 표시다.
static func morning(extra_flags := PackedStringArray()) -> Dictionary:
	var flags: Array = BASE_FLAGS.duplicate()
	for flag in extra_flags:
		if flag != "" and not flags.has(flag):
			flags.append(flag)
	return {"version": DayState.SAVE_VERSION, "day": DAY, "money": MONEY, "owned": [], "reputation": REPUTATION,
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
