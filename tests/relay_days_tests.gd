extends RefCounted
## T623 · T627: R13i 1~30일 다시 깔기의 자리 시험(계획 R13i, 결정 5479~5487).
## T623 ① 새 머리 날 자리 ② 31일 뒤 자리의 지문 ③ throw_match의 날 ④ 새 판 둘의 첫 날 ⑤ 새 머리 날 셋의 꼴 / T627 바닥 길 넷.
## T633(R13i2, 결정 5489~5495): 3일차 straw_credit · 9일차 busker_song의 자리와 두 판의 꼴(플래그 · 짝 · 덧조건 · 덤 0).
## T643(R14d, 결정 5584~5586): 20~30일 새 판 여덟의 자리 · 20-30 창 잣대 문 · 1-30 반복이 R14a 밑 · 닮은 짝 이레 · 그 날의 단 = 잰 단.

## T643(R14d, 결정 5584~5586): 20~30일에 깐 새 판 여덟의 자리 · 20-30 창 두 손의 잣대 문 · 1-30 반복이 R14a 밑.

const Walk := preload("res://tests/story_walk.gd")
const SCHEDULE_PATH := "res://data/day_schedule.tres"
## R14d(5584 · 5586): 새 판 여덟의 날과 봇이 잰 단(1단 = 1).
const R14D_BOARDS := {"bet_legs": [20, 6], "usurer_pawn": [21, 6], "busker_close": [22, 6], "straw_dojo": [23, 6], "master_show": [24, 6], "milliner_master": [24, 6], "bet_crowd": [26, 7], "dance_baker": [28, 6]}
const R14D_PAIRS := [["dance_baker", "usurer_pawn"], ["spar", "straw_dojo"], ["dance_beat", "milliner_master"], ["proxy_challenge", "busker_close"]]
const R14D_PAIR_GAP := 7
## R14a(5568 · 5570)가 박은 1-30 값 — R14d 뒤에는 이보다 작아야 한다(로드맵 R14 완료 기준 ①).
const R14A_PINS := {"1-30|repeat_max": 7, "1-30|repeated": 10, "door|1-30|repeat_max": 9, "door|1-30|repeated": 10}
## 져 주기를 앞 셋에서 뺀(T409 ⑥) 뒤 두 번 이상 선 판의 수는 always 손에서 R14a와 같다(5585) — 늘지만 않으면 된다.
const R14D_EVEN_OK: Array[String] = ["1-30|repeated"]
const R14D_YARD_MAX := 2
const R14D_YARD_GAP := 7
## 31일째부터 끝까지 날 파일 경로를 이은 글의 hash(). 31일 뒤 자리를 일부러 바꾸면(스토리 가지와 합침 등) 실패 글의 잰 값으로 다시 박는다.
const LATE_SLOTS_HASH := 2169144419
const NEW_HEAD_DAYS := {16: "day_16.tres", 20: "day_20.tres", 28: "day_28.tres"}
# R13j 짝 손님 — 5512: 16일차의 주인공은 이야기 판 하나(판 R18 ④가 묻는 고름이 서야 한다).
const R13J_PAIR_DAY := {16: "pair_busker"}
## 바닥 길(R13g "하루 손님 셋"): 1일차 셋을 다 맡아 해낸 손. 16일차부터는 모자 쪽 1일차 셋도 맡은 손(모자 판은 15일차에 처음 선다).
const FLOOR_FLAGS: Array[String] = ["ines.throw_taken", "ines.throw_kept", "emilio.first_taken", "emilio.first_kept", "clara.feather_taken", "clara.feather_kept"]
const FLOOR_HAT_FLAG := "ines.hat_taken"
const FLOOR_MIN := 4


func list(_tree: SceneTree) -> Array:
	return [
		{"id": "T623", "name": "R13i 1~30일 자리: 새 머리 날 16 · 20 · 28 · 꼬리 0 · 31일 뒤 지문 · throw_match [1, 3] · master_sweep 6 · porter_splash 9 · 새 날 셋의 꼴", "fn": t623_days},
		{"id": "T627", "name": "R13i 바닥 길 넷: 2~30일을 1일차 셋을 다 맡은 손의 플래그로 거르면 chains 판과 플래그 문 있는 이야기 판을 뺀 수가 넷 이상", "fn": t627_floor},
		{"id": "T633", "name": "R13i2 쉬운 판 둘: 3일차 straw_credit · 9일차 busker_song의 자리 · 1~30일에 하나씩 · 플래그 짝 덧조건 덤 0", "fn": t633_easy_boards},
		{"id": "T638", "name": "R13k3 무장 해제 판: porter_bolt는 17 · 26일차 · 대금업자 바로 앞 · 꼴 · 반증", "fn": t638_bolt_board},
		{"id": "T643", "name": "R14d 20~30일: 20-30 창 두 손의 잣대 문(둘 · 이레) · 1-30 반복이 R14a 밑 · 새 판 여덟은 20~30일의 한 날에만 · 닮은 짝 이레 · 그 날의 단 = 잰 단 · 반증", "fn": t643_late_relay},
	]


func cleanup() -> void:
	pass


func _ok(errs: Array[String]) -> String:
	return "OK" if errs.is_empty() else "\n".join(PackedStringArray(errs))


func _expect(errs: Array[String], cond: bool, message: String) -> void:
	if not cond:
		errs.append(message)


func _stem(commission: Commission) -> String:
	return "-" if commission == null else commission.resource_path.get_file().get_basename()


## days[0]이 first_day일차인 목록에서 stem 판이 서는 날 번호.
func _stem_days(days: Array, first_day: int, stem: String) -> Array[int]:
	var found: Array[int] = []
	for i in days.size():
		var day: DayData = days[i]
		if day == null:
			continue
		for commission in day.commissions:
			if _stem(commission) == stem:
				found.append(first_day + i)
				break
	return found


func _real_days(schedule: DaySchedule, from_day: int, to_day: int) -> Array:
	var days: Array = []
	for n in range(from_day, to_day + 1):
		days.append(schedule.day_for(n))
	return days


## 바닥 길의 한 날 수: for_flags로 거른 뒤 chains 판과 플래그 문 있는 이야기 판을 뺀다.
func _floor_count(day: DayData, day_number: int, schedule: DaySchedule) -> int:
	var flags := PackedStringArray(FLOOR_FLAGS)
	if day_number > 15:
		flags.append(FLOOR_HAT_FLAG)
	var count := 0
	for commission in day.for_flags(flags).commissions:
		if commission == null or commission.resource_path.contains("/chains/"):
			continue
		if TaleLine.find(schedule.tales, commission) != null and not commission.requires_flags.is_empty():
			continue
		count += 1
	return count


## 바닥 길의 수가 FLOOR_MIN 미만인 날 번호.
func _floor_short_days(days: Array, first_day: int, schedule: DaySchedule) -> Array[int]:
	var short_days: Array[int] = []
	for i in days.size():
		var day: DayData = days[i]
		if day == null or _floor_count(day, first_day + i, schedule) < FLOOR_MIN:
			short_days.append(first_day + i)
	return short_days


func t623_days() -> String:
	var errs: Array[String] = []
	var schedule := load(SCHEDULE_PATH) as DaySchedule
	_expect(errs, schedule != null, "[T623] 일정을 읽지 못함")
	if schedule == null:
		return _ok(errs)
	# ① 16 · 20 · 28일차는 새 머리 날이고 1~30일에 tail_ 파일이 없다
	for n in range(1, 31):
		var day := schedule.day_for(n)
		_expect(errs, day != null, "[T623 ①] %d일차 날이 없음" % n)
		if day == null:
			continue
		var file := day.resource_path.get_file()
		_expect(errs, not file.begins_with("tail_"), "[T623 ①] %d일차가 꼬리 파일(%s)" % [n, file])
		if NEW_HEAD_DAYS.has(n):
			_expect(errs, file == NEW_HEAD_DAYS[n], "[T623 ①] %d일차 파일 %s (기대 %s)" % [n, file, NEW_HEAD_DAYS[n]])
	# ② 31일 뒤 자리 지문
	var paths := PackedStringArray()
	for i in range(30, schedule.days.size()):
		var late: DayData = schedule.days[i]
		paths.append("-" if late == null else late.resource_path)
	var measured := "|".join(paths).hash()
	_expect(errs, measured == LATE_SLOTS_HASH, "[T623 ②] 31일 뒤 자리 지문 %d (기대 LATE_SLOTS_HASH %d)" % [measured, LATE_SLOTS_HASH])
	# ③ throw_match는 1 · 3일차만
	var days30: Array = _real_days(schedule, 1, 30)
	var throw_days := _stem_days(days30, 1, "throw_match")
	_expect(errs, throw_days == [1, 3], "[T623 ③] throw_match가 서는 날 %s (기대 [1, 3])" % [str(throw_days)])
	# ③ 반증: 5일차에 throw_match를 더한 가짜 목록은 걸려야 한다
	var fake30: Array = _real_days(schedule, 1, 30)
	var source: Commission = null
	for commission in (fake30[0] as DayData).commissions:
		if _stem(commission) == "throw_match":
			source = commission
	_expect(errs, source != null, "[T623 ③ 반증] 1일차에서 throw_match를 못 찾음")
	if source != null:
		var fake5 := DayData.new()
		for commission in (fake30[4] as DayData).commissions:
			fake5.commissions.append(commission)
		fake5.commissions.append(source)
		fake5.base_guests = (fake30[4] as DayData).base_guests
		fake30[4] = fake5
		_expect(errs, _stem_days(fake30, 1, "throw_match") != [1, 3], "[T623 ③ 반증] 5일차에 더한 throw_match를 못 잡음")
	# ④ master_sweep 첫 날 6 · porter_splash 첫 날 9, 둘 다 세 날 이상
	var sweep_days := _stem_days(days30, 1, "master_sweep")
	var splash_days := _stem_days(days30, 1, "porter_splash")
	_expect(errs, not sweep_days.is_empty() and sweep_days[0] == 6, "[T623 ④] master_sweep의 첫 날 %s (기대 6)" % [str(sweep_days)])
	_expect(errs, not splash_days.is_empty() and splash_days[0] == 9, "[T623 ④] porter_splash의 첫 날 %s (기대 9)" % [str(splash_days)])
	_expect(errs, sweep_days.size() >= 3, "[T623 ④] master_sweep가 선 날 %d (기대 3 이상)" % sweep_days.size())
	_expect(errs, splash_days.size() >= 3, "[T623 ④] porter_splash가 선 날 %d (기대 3 이상)" % splash_days.size())
	# ⑤ 새 머리 날 셋: 기본 손님 5 · 이야기 판 0 · story/ 판 0
	for n in NEW_HEAD_DAYS:
		var head_day := schedule.day_for(n)
		if head_day == null:
			continue
		errs.append_array(_head_day_errors(head_day, n, schedule))
	# ⑤ 반증: 16일차 사본에 짝 손님 말고 다른 이야기 판을 더하면 걸려야 한다
	var other_tale: Commission = null
	for tale: TaleData in schedule.tales:
		if tale != null and tale.commission != null and _stem(tale.commission) != R13J_PAIR_DAY[16]:
			other_tale = tale.commission
			break
	var fake_head := DayData.new()
	var real_head := schedule.day_for(16)
	if other_tale != null and real_head != null:
		fake_head.base_guests = real_head.base_guests
		fake_head.commissions.append_array(real_head.commissions)
		fake_head.commissions.append(other_tale)
		_expect(errs, not _head_day_errors(fake_head, 16, schedule).is_empty(), "[T623 ⑤ 반증] 16일차에 더한 다른 이야기 판을 못 잡음")
	else:
		errs.append("[T623 ⑤ 반증] 다른 이야기 판 또는 16일차를 못 찾음")
	return _ok(errs)


## T623 ⑤ 본문: 새 머리 날의 기본 손님 · 이야기 판 · 장 판 — R13J_PAIR_DAY의 그 날 그 줄기만 이야기 판에서 뺀다.
func _head_day_errors(day: DayData, n: int, schedule: DaySchedule) -> Array[String]:
	var errs: Array[String] = []
	_expect(errs, day.base_guests == 5, "[T623 ⑤] %d일차 base_guests %d (기대 5)" % [n, day.base_guests])
	for commission in day.commissions:
		if commission == null:
			continue
		var allowed: bool = String(R13J_PAIR_DAY.get(n, "")) == _stem(commission)
		_expect(errs, allowed or TaleLine.find(schedule.tales, commission) == null, "[T623 ⑤] %d일차에 이야기 판 %s" % [n, _stem(commission)])
		_expect(errs, not commission.resource_path.contains("/story/"), "[T623 ⑤] %d일차에 장 판 %s" % [n, _stem(commission)])
	return errs


func t627_floor() -> String:
	var errs: Array[String] = []
	var schedule := load(SCHEDULE_PATH) as DaySchedule
	_expect(errs, schedule != null, "[T627] 일정을 읽지 못함")
	if schedule == null:
		return _ok(errs)
	var days: Array = _real_days(schedule, 2, 30)
	var short_days := _floor_short_days(days, 2, schedule)
	_expect(errs, short_days.is_empty(), "[T627] 바닥 길이 넷 미만인 날 %s" % [str(short_days)])
	var counts := PackedStringArray()
	for i in days.size():
		counts.append("%d:%d" % [2 + i, _floor_count(days[i], 2 + i, schedule)])
	print("INFO T627 바닥 길 날마다의 수 ", " ".join(counts))
	# 반증: 셋인 가짜 날이 걸려야 한다
	var fake := DayData.new()
	var base: DayData = days[0]
	for commission in base.commissions:
		if fake.commissions.size() < 3 and commission != null and not commission.resource_path.contains("/chains/"):
			fake.commissions.append(commission)
	var fake_short := _floor_short_days([fake], 2, schedule)
	_expect(errs, fake_short == [2], "[T627 반증] 셋인 가짜 날을 못 잡음 %s" % [str(fake_short)])
	return _ok(errs)


func _day_stems(day: DayData) -> Array[String]:
	var stems: Array[String] = []
	for commission in day.commissions:
		stems.append(_stem(commission))
	return stems


func t633_easy_boards() -> String:
	var errs: Array[String] = []
	var schedule := load(SCHEDULE_PATH) as DaySchedule
	_expect(errs, schedule != null, "[T633] 일정을 읽지 못함")
	if schedule == null:
		return _ok(errs)
	# ① 3일차 · ② 9일차 목록의 줄기 차례(요약 줄임말 sc · bs 자리)
	var want_three: Array[String] = ["close_baker", "first_blood_usurer", "throw_match", "feather_cut", "feather_cut_again", "first_blood", "first_blood_again", "straw_credit", "legs_only"]
	var got_three := _day_stems(schedule.day_for(3))
	_expect(errs, got_three == want_three, "[T633 ①] 3일차 목록 %s (기대 %s)" % [str(got_three), str(want_three)])
	_expect(errs, not got_three.has("throw_bet"), "[T633 ①] 3일차에 throw_bet이 남음")
	var want_nine: Array[String] = ["proxy_challenge", "ines_topple", "ines_topple_proud", "master_sweep", "busker_song", "first_blood_usurer", "throw_bet", "first_blood", "first_blood_again", "legs_only", "porter_splash"]
	var got_nine := _day_stems(schedule.day_for(9))
	_expect(errs, got_nine == want_nine, "[T633 ②] 9일차 목록 %s (기대 %s)" % [str(got_nine), str(want_nine)])
	_expect(errs, not got_nine.has("milliner_hold"), "[T633 ②] 9일차에 milliner_hold가 남음")
	# ③ 1~30일 날 파일에서 두 판이 선 날
	var days30: Array = _real_days(schedule, 1, 30)
	var straw_days := _stem_days(days30, 1, "straw_credit")
	var busker_days := _stem_days(days30, 1, "busker_song")
	_expect(errs, straw_days == [3], "[T633 ③] straw_credit가 선 날 %s (기대 [3])" % [str(straw_days)])
	_expect(errs, busker_days == [9], "[T633 ③] busker_song이 선 날 %s (기대 [9])" % [str(busker_days)])
	# ④ 두 판은 플래그 · 짝 · 덧조건 · 덤이 없는 variants/ 판이다
	for stem in ["straw_credit", "busker_song"]:
		var board := load("res://data/commissions/variants/%s.tres" % stem) as Commission
		_expect(errs, board != null, "[T633 ④] %s를 읽지 못함" % stem)
		if board == null:
			continue
		_expect(errs, board.sets_flags.is_empty() and board.requires_flags.is_empty() and board.excluded_flags.is_empty() and board.success_flags.is_empty(), "[T633 ④] %s에 플래그가 있음" % stem)
		_expect(errs, board.partner == null, "[T633 ④] %s에 짝이 있음" % stem)
		_expect(errs, board.modifiers.is_empty(), "[T633 ④] %s에 덧조건이 있음" % stem)
		_expect(errs, board.extra_order == null, "[T633 ④] %s에 덤 주문이 있음" % stem)
		_expect(errs, board.resource_path.contains("/variants/"), "[T633 ④] %s가 variants/ 밖: %s" % [stem, board.resource_path])
	# ⑤ 반증: 3일차 목록 사본에 straw_credit를 4일차에도 넣으면 ③의 셈이 [3, 4]를 낸다
	var source: Commission = null
	for commission in schedule.day_for(3).commissions:
		if _stem(commission) == "straw_credit":
			source = commission
	_expect(errs, source != null, "[T633 ⑤] 3일차에서 straw_credit를 못 찾음")
	if source != null:
		var fake30: Array = _real_days(schedule, 1, 30)
		var fake4 := DayData.new()
		for commission in (fake30[3] as DayData).commissions:
			fake4.commissions.append(commission)
		fake4.commissions.append(source)
		fake4.base_guests = (fake30[3] as DayData).base_guests
		fake30[3] = fake4
		_expect(errs, _stem_days(fake30, 1, "straw_credit") == [3, 4], "[T633 ⑤ 반증] 4일차에 더한 straw_credit를 못 잡음")
	return _ok(errs)


## porter_bolt 바로 뒤의 줄기를 날마다(선 날만, 마지막 칸이면 "-").
func _bolt_next_stems(days: Array) -> Array[String]:
	var found: Array[String] = []
	for day: DayData in days:
		if day == null:
			continue
		for i in day.commissions.size():
			if _stem(day.commissions[i]) == "porter_bolt":
				found.append(_stem(day.commissions[i + 1]) if i + 1 < day.commissions.size() else "-")
	return found


## porter_bolt의 꼴: 무장 해제 하나(둘) · 세라피나 · 플래그 짝 덧조건 덤 뜻 0 · 문 단서 있음. 어긋난 줄을 돌려준다.
func _bolt_shape_problems(c: Commission) -> Array[String]:
	var problems: Array[String] = []
	if c == null:
		problems.append("의뢰가 없음")
		return problems
	if c.conditions.size() != 1 or not (c.conditions[0] is DisarmCondition):
		problems.append("조건이 DisarmCondition 하나가 아님")
	elif (c.conditions[0] as DisarmCondition).disarms_needed != 2:
		problems.append("disarms_needed가 2가 아님")
	if c.opponent == null or c.opponent.resource_path.get_file() != "opponent_04.tres":
		problems.append("상대가 opponent_04가 아님")
	if not (c.requires_flags.is_empty() and c.sets_flags.is_empty() and c.excluded_flags.is_empty() and c.success_flags.is_empty()):
		problems.append("플래그가 있음")
	if c.partner != null:
		problems.append("짝이 있음")
	if not c.modifiers.is_empty():
		problems.append("덧조건이 있음")
	if c.extra_order != null:
		problems.append("덤 주문이 있음")
	if c.intent != null:
		problems.append("뜻(intent)이 있음")
	if c.door_hint.is_empty():
		problems.append("door_hint가 비어 있음")
	return problems


func t638_bolt_board() -> String:
	var errs: Array[String] = []
	var schedule := load(SCHEDULE_PATH) as DaySchedule
	_expect(errs, schedule != null, "[T638] 일정을 읽지 못함")
	if schedule == null:
		return _ok(errs)
	# ① 1~30일에서 선 날 ② 그 날들의 바로 뒤 칸
	var days30: Array = _real_days(schedule, 1, 30)
	var bolt_days := _stem_days(days30, 1, "porter_bolt")
	_expect(errs, bolt_days == [17, 26], "[T638 ①] porter_bolt가 선 날 %s (기대 [17, 26])" % [str(bolt_days)])
	var next_stems := _bolt_next_stems(days30)
	_expect(errs, next_stems == ["first_blood_usurer", "first_blood_usurer"], "[T638 ②] porter_bolt 바로 뒤 %s (기대 first_blood_usurer 둘)" % [str(next_stems)])
	# ③ 꼴
	var board := load("res://data/commissions/variants/porter_bolt.tres") as Commission
	var problems := _bolt_shape_problems(board)
	_expect(errs, problems.is_empty(), "[T638 ③] 꼴 %s" % str(problems))
	# ④ 반증(사본만): 18일차에 더하면 ①이 [17, 18, 26], 조건을 첫 피로 바꾸면 ③이 문다
	var source: Commission = null
	for commission in schedule.day_for(17).commissions:
		if _stem(commission) == "porter_bolt":
			source = commission
	_expect(errs, source != null, "[T638 ④] 17일차에서 porter_bolt를 못 찾음")
	if source != null:
		var fake30: Array = _real_days(schedule, 1, 30)
		var fake18 := DayData.new()
		for commission in (fake30[17] as DayData).commissions:
			fake18.commissions.append(commission)
		fake18.commissions.append(source)
		fake18.base_guests = (fake30[17] as DayData).base_guests
		fake30[17] = fake18
		_expect(errs, _stem_days(fake30, 1, "porter_bolt") == [17, 18, 26], "[T638 ④ 반증] 18일차에 더한 porter_bolt를 못 잡음")
		var copy := source.duplicate(false) as Commission
		var swapped: Array[CommissionCondition] = []
		swapped.append(FirstBloodCondition.new())
		copy.conditions = swapped
		_expect(errs, not _bolt_shape_problems(copy).is_empty(), "[T638 ④ 반증] 조건을 첫 피로 바꾼 사본을 도우미가 못 잡음")
	return _ok(errs)


## ① 두 손(""와 "door|")의 20-30 잣대 문 ② 1-30 반복이 R14a 값 밑. 실제 값과 반증 사본을 같은 함수로 본다.
func _r14d_pin_problems(pins: Dictionary) -> Array[String]:
	var problems: Array[String] = []
	for prefix in ["", "door|"]:
		var max_key := "%s20-30|repeat_max" % prefix
		var gap_key := "%s20-30|gap_min" % prefix
		var back_key := "%s20-30|gap_back_min" % prefix
		for key in [max_key, gap_key, back_key]:
			if not pins.has(key):
				problems.append("[①] 열쇠 %s 없음" % key)
		if pins.has(max_key) and int(pins[max_key]) > R14D_YARD_MAX:
			problems.append("[①] %s = %d (둘 이하여야 함)" % [max_key, int(pins[max_key])])
		if pins.has(gap_key) and int(pins[gap_key]) < R14D_YARD_GAP:
			problems.append("[①] %s = %d (이레 이상이어야 함)" % [gap_key, int(pins[gap_key])])
		if pins.has(back_key) and int(pins[back_key]) < R14D_YARD_GAP:
			problems.append("[①] %s = %d (이레 이상이어야 함)" % [back_key, int(pins[back_key])])
	for key in R14A_PINS:
		var limit := int(R14A_PINS[key]) - (0 if R14D_EVEN_OK.has(String(key)) else 1)
		if not pins.has(key) or int(pins[key]) > limit:
			problems.append("[②] %s = %s (%d 이하여야 함)" % [key, str(pins.get(key, "없음")), limit])
	return problems


## ③ 새 판 여덟은 1~30일 중 제 날 하나에만 ④ 닮은 짝의 날 차이 이레 이상. days[0]이 1일차.
func _r14d_day_problems(days: Array) -> Array[String]:
	var problems: Array[String] = []
	for stem in R14D_BOARDS:
		var want: int = (R14D_BOARDS[stem] as Array)[0]
		var got := _stem_days(days, 1, String(stem))
		if got != [want]:
			problems.append("[③] %s가 선 날 %s (기대 [%d])" % [stem, str(got), want])
	for pair in R14D_PAIRS:
		var first := _stem_days(days, 1, String(pair[0]))
		var second := _stem_days(days, 1, String(pair[1]))
		if first.is_empty() or second.is_empty():
			continue
		var closest := 9999
		for a in first:
			for b in second:
				closest = mini(closest, absi(a - b))
		if closest < R14D_PAIR_GAP:
			problems.append("[④] %s · %s의 가장 가까운 날 차 %d (이레 이상이어야 함)" % [pair[0], pair[1], closest])
	return problems


func t643_late_relay() -> String:
	var errs: Array[String] = []
	var schedule := load(SCHEDULE_PATH) as DaySchedule
	_expect(errs, schedule != null, "[T643] 일정을 읽지 못함")
	if schedule == null:
		return _ok(errs)
	errs.append_array(_r14d_pin_problems(Walk.MIX_PINS))
	var days30: Array = _real_days(schedule, 1, 30)
	errs.append_array(_r14d_day_problems(days30))
	# ⑤ 새 판의 그 날 단이 봇이 잰 단과 같다(tier_for_day는 1단이 0)
	for stem in R14D_BOARDS:
		var info: Array = R14D_BOARDS[stem]
		var board := load("res://data/commissions/variants/%s.tres" % stem) as Commission
		_expect(errs, board != null and board.opponent != null, "[T643 ⑤] %s를 읽지 못함" % stem)
		if board == null or board.opponent == null:
			continue
		var tier: int = board.opponent.tier_for_day(int(info[0])) + 1
		_expect(errs, tier == int(info[1]), "[T643 ⑤] %s의 %d일차 단 %d (잰 단 %d)" % [stem, int(info[0]), tier, int(info[1])])
	# 반증 a · b: 값 사본만 고친다
	var pins_a: Dictionary = Walk.MIX_PINS.duplicate()
	pins_a["20-30|repeat_max"] = 3
	_expect(errs, not _r14d_pin_problems(pins_a).is_empty(), "[T643 반증 a] 20-30 repeat_max 3을 못 잡음")
	var pins_b: Dictionary = Walk.MIX_PINS.duplicate()
	pins_b["door|1-30|repeated"] = 10
	_expect(errs, not _r14d_pin_problems(pins_b).is_empty(), "[T643 반증 b] door 1-30 repeated 10을 못 잡음")
	# 반증 c · d: 진짜 30날 목록의 사본 배열에서 한 자리를 다른 날로 바꾼다
	var fake_c: Array = _real_days(schedule, 1, 30)
	fake_c[24] = schedule.day_for(22)
	_expect(errs, not _r14d_day_problems(fake_c).is_empty(), "[T643 반증 c] 25번째 자리를 22일차로 바꾼 목록을 못 잡음")
	var fake_d: Array = _real_days(schedule, 1, 30)
	fake_d[26] = schedule.day_for(21)
	var problems_d := _r14d_day_problems(fake_d)
	var has_third := false
	var has_fourth := false
	for line in problems_d:
		has_third = has_third or line.begins_with("[③]")
		has_fourth = has_fourth or line.begins_with("[④]")
	_expect(errs, has_third and has_fourth, "[T643 반증 d] 27번째 자리를 21일차로 바꾼 목록에서 ③ · ④ 모두 못 잡음 %s" % str(problems_d))
	return _ok(errs)
