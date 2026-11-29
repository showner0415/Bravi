extends RefCounted
## T231~: 이야기의 틀(계획 065). T231은 실제 일정을 기록 손 셋으로 42일 걸은 줄 다이제스트를 골든과 견준다(결정 1592).
## 걷기 도구의 install_hand는 부르지 않는다(러너 토큰만 — 결정 1591). 골든은 tests/run_story_walk.ps1 -Mode base -WriteGolden이 쓴다.

const Walk := preload("res://tests/story_walk.gd")

const GOLDEN_PATH := "res://tests/golden/tale_walk_42.txt"
const WALK_DAYS := 42

var _tree: SceneTree


func list(tree: SceneTree) -> Array:
	_tree = tree
	return [
		{"id": "T231", "name": "실제 일정 42일 줄 다이제스트: 기록 손 셋(calm · hurt · decline)이 골든과 줄마다 같다", "fn": t231_tale_walk_golden},
	]


func cleanup() -> void:
	_tree = null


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
	for hand in Walk.RECORD_HANDS:
		for row in Walk.walk(hand, WALK_DAYS, errs):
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
