extends RefCounted
## T623: R13i 1~30일 다시 깔기의 자리 시험(계획 R13i, 결정 5479~5481). 지금은 ②(31일 뒤 자리의 지문)만.

const SCHEDULE_PATH := "res://data/day_schedule.tres"
## 31일째부터 끝까지 날 파일 경로를 이은 글의 hash(). 31일 뒤 자리를 일부러 바꾸면(스토리 가지와 합침 등) 실패 글의 잰 값으로 다시 박는다.
const LATE_SLOTS_HASH := 2169144419


func list(_tree: SceneTree) -> Array:
	return [
		{"id": "T623", "name": "R13i 1~30일 자리: 31일째부터 끝까지 날 파일 경로의 지문이 LATE_SLOTS_HASH와 같다(1~30일만 다시 깔고 뒤 자리는 그대로)", "fn": t623_days},
	]


func cleanup() -> void:
	pass


func _ok(errs: Array[String]) -> String:
	return "OK" if errs.is_empty() else "\n".join(PackedStringArray(errs))


func _expect(errs: Array[String], cond: bool, message: String) -> void:
	if not cond:
		errs.append(message)


func t623_days() -> String:
	var errs: Array[String] = []
	var schedule := load(SCHEDULE_PATH) as DaySchedule
	_expect(errs, schedule != null, "[T623] 일정을 읽지 못함")
	if schedule == null:
		return _ok(errs)
	var paths := PackedStringArray()
	for i in range(30, schedule.days.size()):
		var day: DayData = schedule.days[i]
		paths.append("-" if day == null else day.resource_path)
	var measured := "|".join(paths).hash()
	_expect(errs, measured == LATE_SLOTS_HASH, "[T623 ②] 31일 뒤 자리 지문 %d (기대 LATE_SLOTS_HASH %d)" % [measured, LATE_SLOTS_HASH])
	return _ok(errs)
