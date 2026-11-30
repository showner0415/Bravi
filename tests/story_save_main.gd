extends SceneTree
## 1장 저장 쓰기(계획 066 결정 1635). 실행: tools/play-story-ch1.ps1 [-NoPlay] [-Flags dunned_master,sparred_master].
## 따로 둔 파일 하나만 쓴다 — 받은 경로가 기본 저장이거나 플레이테스트 저장이면 쓰지 않고 FAIL이다. 설정 파일은 건드리지 않는다.

const StorySave := preload("res://tests/story_save.gd")
const SaveStore := preload("res://scripts/save_store.gd")


func _initialize() -> void:
	var path := StorySave.DEFAULT_PATH
	var extra := PackedStringArray()
	for arg in OS.get_cmdline_user_args():
		if arg.begins_with("--path="):
			path = arg.substr(7)
		elif arg.begins_with("--flags="):
			extra = PackedStringArray(arg.substr(8).split(",", false))
	var refusal := StorySave.refusal(path)
	if refusal != "":
		_fail(refusal)
		return
	var morning := StorySave.morning(extra)
	if not SaveStore.write(path, morning):
		_fail("저장을 쓰지 못했다: %s" % path)
		return
	var back: Dictionary = SaveStore.read(path)
	if int(back.get("day", 0)) != StorySave.DAY:
		_fail("쓴 저장을 다시 읽지 못했다: %s" % path)
		return
	print("STORY SAVE OK %s %s" % [path, ProjectSettings.globalize_path(path)])
	quit(0)


func _fail(reason: String) -> void:
	print("STORY SAVE FAIL (%s)" % reason)
	quit(1)
