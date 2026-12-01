extends SceneTree
## 장을 빨리 만져 보는 저장 쓰기(계획 066 결정 1635 · 068 1731). 실행: tools/play-story-ch1.ps1 [-Chapter 1|2|3|4|5] [-Bent(3장만)] [-Base(4 · 5장만)] [-Retry(5장만)] [-NoPlay] [-Flags dunned_master,sparred_master].
## 따로 둔 파일 하나만 쓴다 — 받은 경로가 기본 저장이거나 플레이테스트 저장이면 쓰지 않고 FAIL이다. 설정 파일은 건드리지 않는다.

const StorySave := preload("res://tests/story_save.gd")
const SaveStore := preload("res://scripts/save_store.gd")


func _initialize() -> void:
	var chapter := 1
	var path := ""
	var bent := false
	var base := false
	var retry := false
	var extra := PackedStringArray()
	for arg in OS.get_cmdline_user_args():
		if arg == "--bent":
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
	if StorySave.day_of(chapter) == 0:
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


func _fail(reason: String) -> void:
	print("STORY SAVE FAIL (%s)" % reason)
	quit(1)
