extends SceneTree
## 긴 틀의 재기(계획 092 결정 2190). 실행: tests/run_frame_probe.ps1. 값만 찍고 넘침 판정은 하지 않는다(판정은 보고서 4-2).
## 이야기 사본은 duplicate()로 메모리 안에서만 만든다 — 실제 자원은 고치지 않는다.

const Session := preload("res://scripts/game_session.gd")

const NOW_DAY := 98
const FULL_TALES := 420
const FULL_PAD := 600
const FULL_CHAPTER_MARKS := 40
const REPEATS := 20
const NOW_FLAGS := 40


func _initialize() -> void:
	var schedule := load(Session.SCHEDULE_PATH) as DaySchedule
	if schedule == null or schedule.tales.is_empty():
		print("FRAME PROBE FAIL (no schedule or tales)")
		quit(1)
		return
	var base := schedule.day_for(NOW_DAY)
	var real_tales: Array = schedule.tales
	print("probe,real_tales,%d,count" % real_tales.size())

	var now_flags := PackedStringArray()
	for i in mini(real_tales.size(), NOW_FLAGS - 4):
		now_flags.append(TaleLine.MISSED_PREFIX + String(real_tales[i].id))
	now_flags.append("story.tally.97")
	now_flags.append("story.act.1")
	now_flags.append("story.end.ch1.a")
	now_flags.append("story.end.ch2.a")
	print("probe,build_now,%.3f,ms" % _time_build(base, real_tales, now_flags))

	var full_tales: Array = []
	var full_flags := PackedStringArray()
	for i in FULL_TALES:
		var copy := (real_tales[i % real_tales.size()] as TaleData).duplicate() as TaleData
		copy.id = StringName("p%d_%s" % [i, String(copy.id).left(20)])
		full_tales.append(copy)
		full_flags.append(TaleLine.MISSED_PREFIX + String(copy.id))
		full_flags.append(TaleLine.LATER_PREFIX + String(copy.id) + ".9999.2")
	for i in FULL_PAD:
		full_flags.append("pad.%d" % i)
	for i in FULL_CHAPTER_MARKS:
		full_flags.append("story.open.ch%d.%d.a" % [i, i + 1])
	full_flags.append("story.tally.400")
	print("probe,build_full_flags,%d,count" % full_flags.size())
	print("probe,build_full,%.3f,ms" % _time_build(base, full_tales, full_flags))

	_save_probe(schedule, 2048)
	_save_probe(schedule, 4096)
	print("FRAME PROBE OK")
	quit(0)


func _time_build(base: DayData, tales: Array, flags: PackedStringArray) -> float:
	var start := Time.get_ticks_usec()
	for _i in REPEATS:
		TaleLine.build(base, tales, flags, NOW_DAY, 3, 1)
	return float(Time.get_ticks_usec() - start) / 1000.0 / REPEATS


func _save_probe(schedule: DaySchedule, count: int) -> void:
	var state := DayState.new(load(Session.ECONOMY_PATH) as EconomyRules, load(Session.DAY_PATH) as DayData,
		load(Session.CATALOG_PATH) as UpgradeCatalog, schedule, load(Session.REPUTATION_PATH) as ReputationRules)
	var flags := PackedStringArray()
	for i in count:
		# 한 표시 64자(FLAG_TEXT_LIMIT) 꽉 채움 — 겹치지 않게 번호를 앞에 둔다.
		flags.append(("pad.%d." % i).rpad(DayState.FLAG_TEXT_LIMIT, "x"))
	state.flags = flags
	var start := Time.get_ticks_usec()
	var saved := state.saved_state()
	var text := JSON.stringify(saved)
	var parsed: Variant = JSON.parse_string(text)
	var restored := false
	if parsed is Dictionary:
		restored = state.restore(parsed)
	var ms := float(Time.get_ticks_usec() - start) / 1000.0
	print("probe,save_%d,%.3f,ms" % [count, ms])
	print("probe,save_%d_bytes,%d,bytes" % [count, text.to_utf8_buffer().size()])
	print("probe,save_%d_kept,%d,count" % [count, state.flags.size()])
	if not restored:
		print("INFO,save_%d restore false (saved empty?)" % count)
