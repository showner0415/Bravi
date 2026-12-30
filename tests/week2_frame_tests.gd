extends RefCounted
## T188~T191: 2주차의 틀(계획 055, 결정 1301~1307) — DaySchedule.loop_from · index_for와 그 위에서 도는 하루 · 이야기 손님.
## 시험용 일정은 DaySchedule.new() · DayData.new()로 짓고 로드한 자원(일정 · 하루 · 의뢰 · 규칙)은 고치지 않는다.
## 줄의 같음은 파일 이름 배열로 견준다(for_flags가 거르면 새 객체다). 걷기는 손님을 모두 맡아 정산한다: 이야기의 표시는 못 만난 표시 하나만 쓴다.

const Tables := preload("res://tests/story_tables.gd")
const Session := preload("res://scripts/game_session.gd")
const Title := preload("res://scripts/title.gd")
const HelpBook := preload("res://scripts/ui/help_book.gd")
const Old14 := preload("res://tests/old14.gd")
const Walk := preload("res://tests/story_walk.gd")
const Fixture := preload("res://tests/story_fixture.gd")

const COMMISSION_DIR := "res://data/commissions/"
const VARIANT_DIR := "res://data/commissions/variants/"
const DAY_DIR := "res://data/days/"
## 끝을 남기는 1주차 이야기를 모두 닫은 아침의 플래그.
const SIX_FLAGS := ["tomaso_helped", "sparred_master", "sided_hatter", "dunned_master", "washer_done", "baker_helped"]
## 시험용 하루 일곱의 되풀이 의뢰 넷(결정 1303): A first_blood · B throw_match · C throw_bet · D legs_only.
const PERMUTATIONS := ["ABCD", "BADC", "CDAB", "DCBA", "ACDB", "BDAC", "CABD"]
const OPPONENT_DIR := "res://data/opponents/"
const ENDED_FLAGS := ["baker_helped", "hatter_rematch", "dunned_master", "washer_done"]
## 계획 059의 날별 일정(결정 1315): 8~14일차의 하루 일곱, 첫째가 그날의 머리다. 같은 줄을 데이터에서 읽는 것이 T192 ②다.
const WEEK2 := [
	["spice_armband", "return_hatter", "return_baker", "throw_match", "first_blood", "feather_cut", "first_blood_usurer", "throw_bet"],
	["proxy_challenge", "throw_bet", "feather_cut", "first_blood", "throw_match", "first_blood_usurer"],
	["swarm_customs", "washer_hand", "first_blood_usurer", "throw_match", "feather_cut", "first_blood", "throw_bet"],
	["customs_boots", "throw_match", "feather_cut", "first_blood", "throw_bet"],
	["boar_drive", "throw_match", "dance_beat", "feather_cut", "first_blood", "throw_bet", "first_blood_usurer"],
	["bet_falls", "first_blood", "feather_cut", "throw_match", "first_blood_usurer", "legs_only"],
	["noble_ledger", "throw_match", "first_blood_usurer", "feather_cut", "first_blood", "legs_only", "throw_bet"],
]
## 상대마다 단이 시작되는 날(tiers의 from_day). 1~7번과 3~7번은 055의 표 그대로, 코르넬리아 · 멧돼지는 결정 1318.
# [일차, 그날의 days 자리(0부터)] — loop_from 512 · 날 518의 이음매(092 2182) — 옛 이음매(99 · 105 · 106)는 같은 객체라 그대로 참.
const SCHEDULE_PAIRS := [[7, 6], [8, 7], [14, 13], [15, 14], [98, 97], [99, 98], [105, 104], [106, 98], [518, 517], [519, 511], [525, 517], [526, 511]]
# 머리 없는 날 단언의 끝 일차: 076이 14 → 34로 밀었다(076c는 34 이상으로 둔다).
# 080c가 44일차(라파엘레)에 머리를 세워 56으로 올렸다 — 결정 2288.
# 085가 63일차(한 번뿐인 판)로 62~65를 끊어 66으로 올렸다 — 결정 2433.
# 087이 62~78일차에 머리 여덟을 놓아 78로 올렸다 — 결정 2508.
const HEADS_FILLED_END := 78
## T409(076b 결정 2092): 꼬리 판의 폭을 지키는 표.
const RECURRING_WIDE: Array[String] = ["draper_apron", "bet_head", "dance_shove", "sister_hat", "milliner_hold", "usurer_hand"]
const TAIL_COUNT := 7
const BASE_FACES: Array[String] = ["opponent_01", "opponent_02", "opponent_03"]

const FROM_DAYS := {
	1: [4, 5, 6, 7, 9, 11, 38, 106], 2: [4, 5, 6, 7, 9, 11, 53, 189], 3: [7, 9, 11, 13, 15, 33, 115], 4: [7, 9, 11, 13, 15], 5: [6, 8, 10, 12, 14, 75],
	6: [7, 9, 11, 13, 15, 57, 206], 7: [8, 10, 12, 14, 16, 67, 165], 8: [11, 15, 17, 19, 21, 51, 178], 9: [15, 19, 21],
}
## T195 ②: 날마다 첫 판을 지는 걷기에서 14일차 폐점의 아직 안 한 이야기 수의 문턱(수를 보고 맞추지 않는다).
const WALK_LIMIT_DAY14 := 4

var _tree: SceneTree


func list(tree: SceneTree) -> Array:
	_tree = tree
	return [
		{"id": "T188", "name": "loop_from의 셈: 기본 1, 옛 식 대조, 날 열넷 · 8, 빈 칸, 범위 밖, 끝 날, 빈 일정, day_for == filled[index_for]", "fn": t188_loop_from},
		{"id": "T189", "name": "실제 일정은 2주차가 켜졌다: loop_from 8, 날 열넷, 7 · 8 · 14 · 15 · 22일차의 하루", "fn": t189_real_schedule},
		{"id": "T190", "name": "되돌이를 옮긴 일정 위의 하루: 7 → 8번째 하루, 저장 · 이음, 14일차 폐점의 내일, 값 하나로 되돌아감", "fn": t190_day_on_loop},
		{"id": "T191", "name": "되돌이를 옮긴 일정 위의 이야기 손님: 제때, 못 만난 이야기가 8일차 뒤에, 끝까지 감, 둘째 바퀴의 절대 날, 표시 없는 이야기", "fn": t191_tales_on_loop},
		{"id": "T192", "name": "2주차의 목록: 하루 열넷 · loop_from 8, 8~14일차의 줄, 갈래마다 같은 의뢰인이 둘 없고 손님 셋 이상, 머리를 닫은 가게와 뿌리를 닫은 가게, 상대 · 스침 · 같은 틀, 그날의 단", "fn": t192_week2_lists},
		{"id": "T193", "name": "2주차 걷기: 1주차를 제때 걸은 가게의 8일차에서 16일차까지 줄이 일정을 거른 것과 같고 15 · 16일차가 8 · 9일차의 줄", "fn": t193_week2_walk},
		{"id": "T194", "name": "2주차 이야기의 데이터: id · 날 · 마감 · 변주 폴더 · 앞 셋 안 · excluded_flags · 머리 일곱의 의뢰인 · 더 찾아오는 칸 0 · 플래그의 수", "fn": t194_week2_tales},
		{"id": "T195", "name": "2주차에서 못 만난 이야기: 13일차 둘째, 날마다 지는 걷기의 밀림, 돌려보낸 도전장 · 몰이의 마감, 둘째 바퀴의 되풀이 손님", "fn": t195_week2_missed},
		{"id": "T196", "name": "단의 날: tiers의 from_day 표, 이어 만나는 사이 둘 넘게 뛰지 않음, 코르넬리아 · 멧돼지는 둘째 바퀴까지, 마감 창 안에서 오르지 않음", "fn": t196_tier_days},
		{"id": "T197", "name": "도움말의 새 줄: shop 쪽에 2주차 한 줄(여드레째)이 글자까지 같게 하나", "fn": t197_help_line},
		{"id": "T405", "name": "OLD14의 꼴: 날 열넷이 실제 일정의 1~14번째와 같은 객체 · loop_from 8, 이야기 서른, 장 다섯의 옛 문 칸, 불러온 장은 고치지 않고 사본", "fn": t405_old14},
		{"id": "T406", "name": "15~98일차의 날 목록: 갈래마다 같은 의뢰인 · 같은 상대(앞 셋) · 이웃한 같은 틀이 없고 손님 셋 이상, 머리 없는 날이 넷 이어지지 않음, 마지막 주에 연계 판 없음", "fn": t406_long_schedule},
		{"id": "T409", "name": "꼬리 판의 폭: 일곱이 의뢰인 여섯을 하나씩, 새 판 여섯이 꼬리 판 둘 이상, 앞 셋에 01 · 02 · 03 밖의 얼굴, 되풀이 판은 끝 단, 머리 날 파일 = 머리 + 그날 꼬리 − 머리 의뢰인, 앞 셋에 져 주기 없음", "fn": t409_tail_breadth},
		{"id": "T456", "name": "99~105일차(tail_c 첫 주)의 날 목록: 갈래마다 T406 ①~⑤와 같고, 막 문 자리는 문이 없으면 S2 0 · 있으면 before 0", "fn": t456_act2_tail_week},
		{"id": "T460", "name": "106~135일차(2막 연계 창)의 날 목록: 갈래마다 T406 ①~⑤와 같고, 막 문 자리는 문이 없으면 S2 0 · 있으면 before 0", "fn": t460_act2_link_window},
		{"id": "T466", "name": "136~175일차(2막 연계 창 ㉢ ㉣)의 날 목록: 갈래마다 T406 ①~⑤와 같고, 막 문 자리는 문이 없으면 S2 0 · 있으면 before 0", "fn": t466_act2_link_window_b},
		{"id": "T471", "name": "176~210일차(2막 연계 창 ㉤ ㉥)의 날 목록: 갈래마다 T406 ①~⑤와 같고, 막 문 자리는 문이 없으면 S2 0 · 있으면 before 0", "fn": t471_act2_link_window_c},
		{"id": "T473", "name": "211~240일차(2막 연계 창 ㉦ ㉧)의 날 목록: 갈래마다 T406 ①~⑤와 같고, 막 문 자리는 문이 없으면 S2 0 · 있으면 before 0", "fn": t473_act2_link_window_d},
		{"id": "T481", "name": "241~250일차(2막 막간 연계의 끝 — 243 · 246 · 248)의 날 목록: 갈래마다 T406 ①~⑤와 같고, 막 문 자리는 문이 없으면 S2 0 · 있으면 before 0", "fn": t481_act2_interlude_window},
		{"id": "T654", "name": "3막 창(251~300일차): 날 목록 · 머리(막 표시 없이 · 3막)", "fn": t654_act3_chain_window},
		{"id": "T656", "name": "3막 창(301~330일차): 날 목록 · 머리(3막)", "fn": t656_act3_window_b},
		{"id": "T467", "name": "2막 둘째 꼬리의 한 바퀴(139~145일차): zanobi_met이 선 갈래마다 T406 꼴 · dance_dawn이 선 날과 빠진 날 · 어김 표본 · 문이 다 열린 갈래의 보는 앞 셋(상대별 파일 수)", "fn": t467_tail_d_first_week},
		{"id": "T487", "name": "3막 꼬리의 한 바퀴(250~256일차): 2막 갈래 · 3막 갈래의 T406 꼴 · 3막 문 자리의 실제 사본 · 새 얼굴 둘 · 어김 표본 · 문이 다 열린 갈래의 보는 앞 셋", "fn": t487_act3_tail_week},
		{"id": "T488", "name": "3막 꼬리의 S3 ㄴ(205): A · L · V · VX 줄의 3막 사본 · 오르솔라의 갈림 · 어김 표본", "fn": t488_act3_s3_second},
	]


func cleanup() -> void:
	_tree = null


# ================================================================ 도우미

func _ok(errs: Array[String]) -> String:
	return "OK" if errs.is_empty() else " / ".join(errs)


func _expect(errs: Array[String], cond: bool, msg: String) -> void:
	if not cond:
		errs.append(msg)


func _record(reason: int) -> DuelRecord:
	var rec := DuelRecord.new()
	rec.ended = true
	rec.end_reason = reason
	rec.elapsed = 40.0
	return rec


func _lost() -> DuelRecord:
	return _record(DuelTypes.EndReason.PLAYER_DEFEATED)


func _calm() -> DuelRecord:
	return _record(DuelTypes.EndReason.TIME_UP)


func _real_schedule() -> DaySchedule:
	return load(Session.SCHEDULE_PATH) as DaySchedule


func _economy() -> EconomyRules:
	return load(Session.ECONOMY_PATH) as EconomyRules


## 값 하나만 다른 규칙의 사본(로드한 규칙은 고치지 않는다).
func _economy_copy(returns_per_day: int) -> EconomyRules:
	var copy := _economy().duplicate() as EconomyRules
	copy.tale_returns_per_day = returns_per_day
	return copy


func _stem(commission: Commission) -> String:
	return commission.resource_path.get_file().get_basename() if commission != null else ""


func _stems(data: DayData) -> PackedStringArray:
	var out := PackedStringArray()
	if data == null:
		return out
	for commission in data.commissions:
		out.append(_stem(commission))
	return out


## 로드한 자원의 처음 모습(고치지 않았다는 지킴이 견준다).
func _snapshot(schedule: DaySchedule) -> Array:
	return [schedule.days.size(), schedule.loop_from, schedule.days[0].commissions.size()]


## 서로 다른 빈 DayData 객체 count개.
func _distinct_days(count: int) -> Array[DayData]:
	var out: Array[DayData] = []
	for i in count:
		out.append(DayData.new())
	return out


func _schedule_of(days: Array[DayData], loop_from: int) -> DaySchedule:
	var schedule := DaySchedule.new()
	schedule.days = days
	schedule.loop_from = loop_from
	return schedule


## 빈 칸을 뺀 목록.
func _filled(schedule: DaySchedule) -> Array[DayData]:
	var out: Array[DayData] = []
	for day in schedule.days:
		if day != null:
			out.append(day)
	return out


func _commission(letter: String) -> Commission:
	match letter:
		"A":
			return load(COMMISSION_DIR + "first_blood.tres") as Commission
		"B":
			return load(COMMISSION_DIR + "throw_match.tres") as Commission
		"C":
			return load(VARIANT_DIR + "throw_bet.tres") as Commission
	return load(VARIANT_DIR + "legs_only.tres") as Commission


## 결정 1303의 시험용 일정: 실제 하루 일곱 + 새로 지은 하루 일곱, 이야기는 실제 일정의 것, loop_from = 8.
func _test_schedule() -> DaySchedule:
	var real := _real_schedule()
	var days: Array[DayData] = []
	# 실제 일정이 2주차로 늘어도(059) 이 시험용 일정은 날 열넷이어야 한다: 1주차의 하루와 이야기만 싣는다.
	days.append_array(real.days.slice(0, 7))
	for perm: String in PERMUTATIONS:
		var items: Array[Commission] = []
		for letter in perm:
			items.append(_commission(letter))
		var day := DayData.new()
		day.commissions = items
		day.base_guests = 4
		days.append(day)
	var schedule := DaySchedule.new()
	schedule.days = days
	var tales: Array[TaleData] = []
	for tale in real.tales:
		# 장의 이야기는 이 시험용 일정(장 없음)에 들이지 않는다(계획 066).
		if tale.from_day <= 7 and tale.chapter == &"":
			tales.append(tale)
	schedule.tales = tales
	schedule.loop_from = 8
	return schedule


func _state(schedule: DaySchedule, rules: EconomyRules) -> DayState:
	return DayState.new(rules, load(Session.DAY_PATH) as DayData, load(Session.CATALOG_PATH) as UpgradeCatalog,
		schedule, load(Session.REPUTATION_PATH) as ReputationRules)


func _morning(day_number: int, flags_value: Array) -> Dictionary:
	return {"version": DayState.SAVE_VERSION, "day": day_number, "money": 999, "owned": [], "reputation": 20, "dice_seed": 7, "flags": flags_value}


func _opened(schedule: DaySchedule, rules: EconomyRules, day_number: int, flags_value: Array) -> DayState:
	var day := _state(schedule, rules)
	day.restore(_morning(day_number, flags_value))
	return day


## 손님을 차례로 모두 맡아 정산하고 폐점까지 민다. lose_first면 첫 판을 유효타로 진다.
func _run_day(day: DayState, lose_first := false) -> void:
	var fought := false
	var guard := 0
	while day.phase != DayState.Phase.CLOSING and guard < 60:
		guard += 1
		if day.phase == DayState.Phase.COUNTER:
			day.accept()
			day.finish_duel(_lost() if lose_first and not fought else _calm())
			fought = true
		elif day.phase == DayState.Phase.SETTLEMENT:
			day.proceed()
		else:
			break


## 폐점의 저장을 JSON에 지난 플래그.
func _saved_flags(day: DayState) -> Array:
	var saved := day.saved_state()
	var loaded: Variant = JSON.parse_string(JSON.stringify(saved))
	return (loaded as Dictionary).get("flags", []) if loaded is Dictionary else []


## 이야기 표시도 사건 표시도 아닌 플래그.
func _plain_flags(flags: PackedStringArray) -> PackedStringArray:
	var out := PackedStringArray()
	for flag in flags:
		if not flag.begins_with("tale_") and not flag.begins_with("event."):
			out.append(flag)
	return out


func _has_tale_mark(flags: PackedStringArray) -> bool:
	for flag in flags:
		if flag.begins_with("tale_"):
			return true
	return false


## 줄의 앞 duels자리에 든 이야기의 id.
func _front_tales(data: DayData, tales: Array, duels: int) -> PackedStringArray:
	var out := PackedStringArray()
	for i in mini(duels, data.commissions.size()):
		var tale := TaleLine.find(tales, data.commissions[i])
		if tale != null:
			out.append(String(tale.id))
	return out


## 지은 줄의 앞 duels자리에 들었는데 바탕의 앞 duels자리에는 없던 이야기 = 오늘 규칙이 끼운 것.
func _inserted(schedule: DaySchedule, built: DayData, day_number: int, morning: PackedStringArray, duels: int) -> PackedStringArray:
	var base := TaleLine.base_for(schedule.day_for(day_number).for_flags(morning), schedule.tales, morning, day_number)
	var in_base := _front_tales(base, schedule.tales, duels)
	var out := PackedStringArray()
	for id in _front_tales(built, schedule.tales, duels):
		if not in_base.has(id):
			out.append(id)
	return out


## 걷기: 1일차부터 days_total일차까지 날마다 저장(JSON)을 지나 다음 아침을 연다. lose_days의 날에는 첫 판을 진다.
## 돌려주는 것: rows(날마다 {day, morning, built, first_base, inserted, tags, after}) · flags(끝의 저장) · next_day.
func _walk(schedule: DaySchedule, rules: EconomyRules, days_total: int, lose_days: Array = [], start_flags: Array = [], start_day := 1) -> Dictionary:
	var duels := rules.duels_per_day
	var rows: Array[Dictionary] = []
	var flags_value: Array = start_flags
	for n in range(start_day, days_total + 1):
		var day := _opened(schedule, rules, n, flags_value)
		var morning := PackedStringArray(flags_value)
		var base := TaleLine.base_for(schedule.day_for(n).for_flags(morning), schedule.tales, morning, n)
		var tags: Array[int] = []
		var fought := false
		var guard := 0
		while day.phase != DayState.Phase.CLOSING and guard < 60:
			guard += 1
			if day.phase == DayState.Phase.COUNTER:
				tags.append(day.tale_tag())
				day.accept()
				day.finish_duel(_lost() if lose_days.has(n) and not fought else _calm())
				fought = true
			elif day.phase == DayState.Phase.SETTLEMENT:
				day.proceed()
			else:
				break
		flags_value = _saved_flags(day)
		rows.append({"day": n, "morning": morning, "built": _stems(day.data), "first_base": _stem(base.commissions[0]),
			"inserted": _inserted(schedule, day.data, n, morning, duels), "tags": tags, "after": PackedStringArray(flags_value)})
	return {"rows": rows, "flags": flags_value, "next_day": days_total + 1}


# ================================================================ T188

func t188_loop_from() -> String:
	var errs: Array[String] = []
	_expect(errs, DaySchedule.new().loop_from == 1, "[①] loop_from의 기본값이 1이 아님")
	_check_old_formula(errs)
	_check_fourteen(errs)
	_check_holes(errs)
	var cases := _all_cases()
	_check_out_of_range(errs)
	_check_last_day(errs)
	_check_empty(errs)
	_check_consistency(errs, cases)
	return _ok(errs)


## ② 옛 식 대조: loop_from = 1이면 모든 날에서 filled[posmod(n − 1, size)]와 같은 객체다.
func _check_old_formula(errs: Array[String]) -> void:
	for size in [7, 3, 1]:
		var schedule := _schedule_of(_distinct_days(size), 1)
		for n in range(-5, 31):
			var want := schedule.days[posmod(n - 1, size)]
			_expect(errs, schedule.day_for(n) == want, "[②] 날 %d · %d일차가 옛 식과 다른 하루" % [size, n])
			_expect(errs, schedule.index_for(n) == posmod(n - 1, size), "[②] 날 %d · %d일차의 index_for %d (기대 %d)" % [size, n, schedule.index_for(n), posmod(n - 1, size)])


## ③ 날 열넷 · loop_from = 8.
func _check_fourteen(errs: Array[String]) -> void:
	var schedule := _schedule_of(_distinct_days(14), 8)
	for n in range(1, 15):
		_expect(errs, schedule.day_for(n) == schedule.days[n - 1], "[③] %d일차가 제자리가 아님" % n)
	var want_order := {15: 8, 21: 14, 22: 8, 29: 8, 28: 14}
	for n: int in want_order:
		var order: int = want_order[n]
		_expect(errs, schedule.day_for(n) == schedule.days[order - 1], "[③] %d일차가 %d번째 하루가 아님 (index_for %d)" % [n, order, schedule.index_for(n)])
	var long_schedule := _schedule_of(_distinct_days(98), 92)
	for n in range(1, 99):
		_expect(errs, long_schedule.day_for(n) == long_schedule.days[n - 1], "[③] 날 98 · %d일차가 제자리가 아님" % n)
	var long_order := {99: 92, 105: 98, 106: 92}
	for n: int in long_order:
		var order: int = long_order[n]
		_expect(errs, long_schedule.day_for(n) == long_schedule.days[order - 1], "[③] 날 98 · loop_from 92 · %d일차가 %d번째 하루가 아님" % [n, order])


## ④ 빈 칸: loop_from는 days의 자리가 아니라 빈 칸을 뺀 자리다.
func _check_holes(errs: Array[String]) -> void:
	var d := _distinct_days(4)
	var days: Array[DayData] = [d[0], null, d[1], d[2], null, d[3]]
	var schedule := _schedule_of(days, 3)
	_expect(errs, _filled(schedule).size() == 4, "[④] 빈 칸을 뺀 하루가 %d (기대 4)" % _filled(schedule).size())
	_expect(errs, schedule.days[2] == d[1] and schedule.days[2] != d[2], "[④] 시험의 짜임: days의 셋째는 d2여야 함")
	_expect(errs, schedule.day_for(4) == d[3], "[④] 4일차가 d4가 아님")
	_expect(errs, schedule.day_for(5) == d[2], "[④] 5일차가 d3가 아님(loop_from가 days의 자리로 읽혔다면 d2다)")
	_expect(errs, schedule.day_for(6) == d[3], "[④] 6일차가 d4가 아님")
	_expect(errs, schedule.day_for(7) == d[2], "[④] 7일차가 d3가 아님")


## ⑤ 범위 밖의 loop_from는 1과 같다. ⑧에서도 쓰는 (일정 · 값) 목록을 만든다.
func _all_cases() -> Array[DaySchedule]:
	var out: Array[DaySchedule] = []
	for size in [7, 14]:
		var days := _distinct_days(size)
		for value in [1, 3, size, 0, -1, size + 1, 1000]:
			out.append(_schedule_of(days, value))
	out.append(_test_schedule())
	var d := _distinct_days(4)
	var holes: Array[DayData] = [d[0], null, d[1], d[2], null, d[3]]
	out.append(_schedule_of(holes, 3))
	return out


func _check_out_of_range(errs: Array[String]) -> void:
	for size in [7, 14]:
		var days := _distinct_days(size)
		var base := _schedule_of(days, 1)
		for value in [0, -1, size + 1, 1000]:
			var schedule := _schedule_of(days, value)
			for n in range(1, 31):
				_expect(errs, schedule.day_for(n) == base.day_for(n), "[⑤] 날 %d · loop_from %d · %d일차가 loop_from 1과 다름" % [size, value, n])


## ⑥ loop_from = size: size + 1일차부터 늘 끝 날.
func _check_last_day(errs: Array[String]) -> void:
	for size in [7, 14]:
		var schedule := _schedule_of(_distinct_days(size), size)
		for n in range(size + 1, size + 31):
			_expect(errs, schedule.day_for(n) == schedule.days[size - 1], "[⑥] 날 %d · %d일차가 끝 날이 아님" % [size, n])


## ⑦ 빈 일정 · 빈 칸뿐인 일정.
func _check_empty(errs: Array[String]) -> void:
	var holes: Array[DayData] = [null, null]
	for schedule in [_schedule_of(_distinct_days(0), 1), _schedule_of(holes, 1), _schedule_of(holes, 5)]:
		for n in [-3, 0, 1, 2, 9]:
			_expect(errs, schedule.day_for(n) == null, "[⑦] 쓸 날이 없는 일정의 %d일차가 null이 아님" % n)
			_expect(errs, schedule.index_for(n) == -1, "[⑦] 쓸 날이 없는 일정의 %d일차 index_for가 %d (기대 -1)" % [n, schedule.index_for(n)])


## ⑧ 모든 갈래에서 day_for(n) == filled[index_for(n)]이고 자리는 [0, size) 안이다.
func _check_consistency(errs: Array[String], cases: Array[DaySchedule]) -> void:
	for case_index in cases.size():
		var schedule := cases[case_index]
		var filled := _filled(schedule)
		for n in range(-5, 41):
			var index := schedule.index_for(n)
			_expect(errs, index >= 0 and index < filled.size(), "[⑧] 갈래 %d · %d일차의 자리 %d가 [0, %d) 밖" % [case_index, n, index, filled.size()])
			if index >= 0 and index < filled.size():
				_expect(errs, schedule.day_for(n) == filled[index], "[⑧] 갈래 %d · %d일차의 day_for가 filled[index_for]와 다름" % [case_index, n])


# ================================================================ T189

func t189_real_schedule() -> String:
	var errs: Array[String] = []
	var schedule := _real_schedule()
	_expect(errs, schedule.loop_from == 512, "[①] 실제 일정의 loop_from가 %d (기대 512 — 092 2182)" % schedule.loop_from)
	var size := schedule.days.size()
	if size < 98:
		errs.append("[①] 일정의 날 %d (기대 98)" % size)
		return _ok(errs)
	var period := size - (schedule.loop_from - 1)
	for n in range(1, 531):
		var want_index := n - 1 if n <= size else (schedule.loop_from - 1) + posmod(n - schedule.loop_from, period)
		_expect(errs, schedule.day_for(n) == schedule.days[want_index], "[②] %d일차가 %d번째 하루가 아님" % [n, want_index + 1])
	for pair: Array in SCHEDULE_PAIRS:
		if _pair_has_head_day(schedule, pair):
			continue
		_expect(errs, schedule.day_for(int(pair[0])) == schedule.days[int(pair[1])], "[②] %d일차가 %d번째 하루가 아님" % [pair[0], int(pair[1]) + 1])
	# ③ 새 불변식(2055): 1~14번째는 제 파일, 고아 파일 0, 꼬리 판 일곱이 각각 15~98일차에 선다.
	var used := {}
	for day in schedule.days:
		used[day.resource_path] = true
	for i in 14:
		_expect(errs, schedule.days[i].resource_path == DAY_DIR + "day_%02d.tres" % (i + 1), "[③ ㉮] %d번째 날이 day_%02d.tres가 아님(%s)" % [i + 1, i + 1, schedule.days[i].resource_path])
	_expect(errs, used.size() <= size, "[③ ㉯] 일정이 가리키는 서로 다른 파일 %d가 날 %d보다 많음" % [used.size(), size])
	var dir := DirAccess.open(DAY_DIR)
	if dir == null:
		errs.append("[③] data/days/를 열지 못함")
		return _ok(errs)
	var tails := 0
	var tails_b := 0
	var tails_c := 0
	var tails_d := 0
	var tails_e := 0
	for file in dir.get_files():
		if file.get_extension() != "tres":
			continue
		_expect(errs, used.has(DAY_DIR + file), "[③ ㉰] %s가 일정에 한 번도 없다(고아)" % file)
		if file.begins_with("tail_"):
			# tail_e*는 TAIL_E_FROM~518일차(3262), tail_d*는 TAIL_D_FROM~TAIL_E_FROM-1일차(2973), tail_c*는 TAIL_C_FROM~TAIL_D_FROM-1일차(c1~c7이 모두 서는 창 — 100 · 105일차에 머리가 서 2막 연계 창 때문에 넓힘 — 2862), tail_b*는 TAIL_B_FROM~98일차, 그 밖의 tail_*는 15~TAIL_B_FROM-1일차 창에 선다(결정 2558 · 2816).
			var is_e := file.begins_with("tail_e")
			var is_d := file.begins_with("tail_d")
			var is_c := file.begins_with("tail_c")
			var is_b := file.begins_with("tail_b")
			if is_e:
				tails_e += 1
			elif is_d:
				tails_d += 1
			elif is_c:
				tails_c += 1
			elif is_b:
				tails_b += 1
			else:
				tails += 1
			var seen_days := 0
			var win_from := Tables.TAIL_E_FROM if is_e else (Tables.TAIL_D_FROM if is_d else (Tables.TAIL_C_FROM if is_c else (Tables.TAIL_B_FROM if is_b else 15)))
			var win_to := 519 if is_e else (Tables.TAIL_E_FROM if is_d else (Tables.TAIL_D_FROM if is_c else (99 if is_b else Tables.TAIL_B_FROM)))
			for n in range(win_from, win_to):
				if schedule.day_for(n).resource_path == DAY_DIR + file:
					seen_days += 1
			_expect(errs, seen_days >= 1, "[③ ㉱] %s가 제 창에 한 번도 서지 않는다" % file)
	_expect(errs, tails == 7, "[③ ㉱] tail_K.tres가 %d (기대 7)" % tails)
	_expect(errs, tails_b == 7, "[③ ㉱] tail_bK.tres가 %d (기대 7)" % tails_b)
	_expect(errs, tails_c == 7, "[③ ㉱] tail_cK.tres가 %d (기대 7)" % tails_c)
	_expect(errs, tails_d == 7, "[③ ㉱] tail_dK.tres가 %d (기대 7)" % tails_d)
	_expect(errs, tails_e == 7, "[③ ㉱] tail_eK.tres가 %d (기대 7)" % tails_e)
	return _ok(errs)


## 짝의 두 칸 가운데 하나라도 머리 날 파일(day_NN)이면 짝 견줌에서 뺀다(2821 — 99일차 뒤 머리 날).
func _pair_has_head_day(schedule: DaySchedule, pair: Array) -> bool:
	var a: DayData = schedule.day_for(int(pair[0]))
	var b: DayData = schedule.days[int(pair[1])]
	return a.resource_path.get_file().begins_with("day_") or b.resource_path.get_file().begins_with("day_")


# ================================================================ T190

func t190_day_on_loop() -> String:
	var errs: Array[String] = []
	var before := _snapshot(_real_schedule())
	var schedule := _test_schedule()
	var rules := _economy_copy(0)
	_check_fourteen_distinct(errs, schedule)
	var eighth := _stems(schedule.days[7])
	_expect(errs, eighth != _stems(schedule.days[0]), "[시험의 짜임] 8번째 하루가 실제 day_01과 같다")
	_check_seven_to_eight(errs, schedule, rules, eighth)
	_check_restored_days(errs, schedule, rules)
	_check_after_loop(errs, schedule, rules)
	_check_tomorrow(errs, schedule, rules, eighth)
	_check_flags_survive(errs, schedule, rules)
	_check_back_to_one(errs, schedule, rules)
	_expect(errs, _snapshot(_real_schedule()) == before, "실제 일정이 바뀌었다 (처음 %s · 지금 %s)" % [str(before), str(_snapshot(_real_schedule()))])
	return _ok(errs)


## T190 머리: 열네 하루의 파일 이름 배열이 짝마다 서로 다르다(주기가 없어 13 → 8, 14 → 9로 접는 구현이 걸린다).
func _check_fourteen_distinct(errs: Array[String], schedule: DaySchedule) -> void:
	_expect(errs, schedule.days.size() == 14, "[머리] 시험용 일정의 날 %d (기대 14)" % schedule.days.size())
	for i in schedule.days.size():
		for j in range(i + 1, schedule.days.size()):
			_expect(errs, _stems(schedule.days[i]) != _stems(schedule.days[j]), "[머리] %d번째와 %d번째 하루의 줄이 같다 %s" % [i + 1, j + 1, str(_stems(schedule.days[i]))])


## ① 7일차 아침을 열어 폐점까지 민 뒤 내일과 next_day의 줄이 8번째 하루다.
func _check_seven_to_eight(errs: Array[String], schedule: DaySchedule, rules: EconomyRules, eighth: PackedStringArray) -> void:
	var day := _opened(schedule, rules, 7, [])
	_run_day(day)
	_expect(errs, day.phase == DayState.Phase.CLOSING, "[①] 7일차가 폐점에 닿지 않음")
	_expect(errs, _stems(day.tomorrow_data()) == eighth, "[①] 7일차 폐점의 내일 %s (기대 8번째 하루 %s)" % [str(_stems(day.tomorrow_data())), str(eighth)])
	_expect(errs, day.next_day() and day.day_number == 8, "[①] next_day 뒤 %d일차 (기대 8)" % day.day_number)
	_expect(errs, _stems(day.data) == eighth, "[①] 8일차의 줄 %s (기대 8번째 하루 %s)" % [str(_stems(day.data)), str(eighth)])
	_expect(errs, _stems(day.data) != _stems(schedule.days[0]), "[①] 8일차의 줄이 실제 day_01의 셋이다")


## ② 저장(JSON을 지난다) → restore: 9 · 13 · 14일차는 그 번째 하루.
func _check_restored_days(errs: Array[String], schedule: DaySchedule, rules: EconomyRules) -> void:
	for n in [9, 13, 14]:
		var saved: Variant = JSON.parse_string(JSON.stringify(_morning(n, [])))
		var day := _state(schedule, rules)
		_expect(errs, saved is Dictionary and day.restore(saved), "[②] %d일차의 저장을 읽지 못함" % n)
		_expect(errs, day.day_number == n and _stems(day.data) == _stems(schedule.days[n - 1]), "[②] %d일차 아침의 줄 %s (기대 %d번째 하루)" % [n, str(_stems(day.data)), n])


## ③ 15 · 22 · 29일차는 8번째 하루, 16일차는 9번째.
func _check_after_loop(errs: Array[String], schedule: DaySchedule, rules: EconomyRules) -> void:
	var want := {15: 8, 22: 8, 29: 8, 16: 9}
	for n: int in want:
		var order: int = want[n]
		var saved: Variant = JSON.parse_string(JSON.stringify(_morning(n, [])))
		var day := _state(schedule, rules)
		_expect(errs, saved is Dictionary and day.restore(saved), "[③] %d일차의 저장을 읽지 못함" % n)
		_expect(errs, _stems(day.data) == _stems(schedule.days[order - 1]), "[③] %d일차 아침의 줄 %s (기대 %d번째 하루)" % [n, str(_stems(day.data)), order])


## ④ 14일차 폐점의 내일은 8번째 하루이고 tomorrow_guests가 next_day 뒤의 commission_count와 같다.
func _check_tomorrow(errs: Array[String], schedule: DaySchedule, rules: EconomyRules, eighth: PackedStringArray) -> void:
	var day := _opened(schedule, rules, 14, [])
	_run_day(day)
	_expect(errs, day.phase == DayState.Phase.CLOSING, "[④] 14일차가 폐점에 닿지 않음")
	_expect(errs, _stems(day.tomorrow_data()) == eighth, "[④] 14일차 폐점의 내일 %s (기대 8번째 하루 %s)" % [str(_stems(day.tomorrow_data())), str(eighth)])
	var guests := day.tomorrow_guests()
	day.next_day()
	_expect(errs, day.day_number == 15 and day.commission_count() == guests, "[④] 15일차 손님 수 %d · 내일의 손님 수 %d" % [day.commission_count(), guests])


## ⑤ 플래그를 실은 13일차의 저장이 폐점 · JSON · 14일차 restore를 지나 그대로다.
func _check_flags_survive(errs: Array[String], schedule: DaySchedule, rules: EconomyRules) -> void:
	var flags_value := ["sided_hatter", "sparred_master"]
	var day := _opened(schedule, rules, 13, flags_value)
	_run_day(day)
	var carried := _saved_flags(day)
	_expect(errs, _plain_flags(PackedStringArray(carried)) == PackedStringArray(flags_value), "[⑤] 13일차 폐점의 저장 플래그 %s (기대 %s)" % [str(carried), str(flags_value)])
	var next := _opened(schedule, rules, 14, carried)
	_expect(errs, next.day_number == 14 and _plain_flags(next.flags) == PackedStringArray(flags_value), "[⑤] 14일차 아침의 플래그 %s (기대 %s)" % [str(next.flags), str(flags_value)])
	_expect(errs, _stems(next.data) == _stems(schedule.days[13]), "[⑤] 14일차 아침의 줄 %s" % str(_stems(next.data)))


## ⑥ 같은 DayState에 loop_from = 1인 사본 일정을 주면 끝(14일차) 뒤가 첫째 하루로 돌아간다. 8일차는 날 열넷의 제자리다.
func _check_back_to_one(errs: Array[String], schedule: DaySchedule, rules: EconomyRules) -> void:
	var copy := _schedule_of(schedule.days.duplicate(), 1)
	for tale in schedule.tales:
		if tale.chapter == &"":
			copy.tales.append(tale)
	var day := _state(schedule, rules)
	day.schedule = copy
	day.restore(_morning(8, []))
	_expect(errs, _stems(day.data) == _stems(schedule.days[7]), "[⑥] loop_from 1의 8일차 줄 %s (기대 8번째 하루 %s)" % [str(_stems(day.data)), str(_stems(schedule.days[7]))])
	day.restore(_morning(15, []))
	_expect(errs, _stems(day.data) == _stems(schedule.days[0]), "[⑥] loop_from 1의 15일차 줄이 첫째 하루가 아님 %s" % str(_stems(day.data)))


# ================================================================ T191

func t191_tales_on_loop() -> String:
	var errs: Array[String] = []
	var before := _snapshot(_real_schedule())
	var schedule := _test_schedule()
	var rules := _economy()
	_expect(errs, rules.tale_returns_per_day > 0, "[시작] 규칙의 tale_returns_per_day가 0이라 이야기 줄을 재지 못함")
	_check_on_time(errs, schedule, rules)
	_check_missed_returns(errs, schedule, rules)
	_check_to_the_end(errs, schedule, rules)
	_check_second_lap(errs, schedule, rules)
	_check_unmarked(errs, schedule, rules)
	_expect(errs, _snapshot(_real_schedule()) == before, "실제 일정이 바뀌었다 (처음 %s · 지금 %s)" % [str(before), str(_snapshot(_real_schedule()))])
	return _ok(errs)


## ① 제때: 모든 손님을 맡는 걷기 1~21일차 — 1~7일차의 줄은 실제 일정으로 걸은 줄과 같고 8~21일차에는 끼운 이야기 · 꼬리표 · tale_ 표시가 없다.
func _check_on_time(errs: Array[String], schedule: DaySchedule, rules: EconomyRules) -> void:
	var walked := _walk(schedule, rules, 21)
	var real := _walk(_real_schedule(), rules, 7)
	var rows: Array = walked["rows"]
	_expect(errs, rows.size() == 21, "[①] 걸은 날 %d (기대 21)" % rows.size())
	for row: Dictionary in rows:
		var n := int(row["day"])
		if n <= 7:
			var real_row: Dictionary = (real["rows"] as Array)[n - 1]
			_expect(errs, row["built"] == real_row["built"], "[①] %d일차 줄 %s (기대 실제 일정의 %s)" % [n, str(row["built"]), str(real_row["built"])])
			continue
		_expect(errs, (row["inserted"] as PackedStringArray).is_empty(), "[①] %d일차에 끼운 이야기 %s" % [n, str(row["inserted"])])
		_expect(errs, not _has_tale_mark(row["morning"]) and not _has_tale_mark(row["after"]), "[①] %d일차의 플래그에 tale_ 표시 %s" % [n, str(row["after"])])
		for tag: int in row["tags"]:
			_expect(errs, tag == DayState.TaleTag.NONE, "[①] %d일차 꼬리표 %d (기대 없음)" % [n, tag])
	_expect(errs, rows.size() < 7 or _walk_first_slots_ok(rows), "[⑥] 첫째 자리가 바탕의 첫째와 다른 날이 있다")


## ⑥ 걷기 전체에서 첫째 자리가 바탕의 첫째와 같다(마감 있는 이야기가 없으므로 예외 0).
func _walk_first_slots_ok(rows: Array) -> bool:
	for row: Dictionary in rows:
		if (row["built"] as PackedStringArray)[0] != String(row["first_base"]):
			return false
	return true


## ② 1주차에 못 만난 이야기가 8일차 뒤에 선다: 7일차에 첫 판을 져 귀족을 못 만난 걷기.
func _check_missed_returns(errs: Array[String], schedule: DaySchedule, rules: EconomyRules) -> void:
	var walked := _walk(schedule, rules, 7, [7])
	var flags := PackedStringArray(walked["flags"])
	_expect(errs, flags.has("tale_missed.noble_baker"), "[②] 7일차 폐점에 tale_missed.noble_baker가 없다 %s" % str(flags))
	var day := _opened(schedule, rules, 8, flags)
	_expect(errs, _stems(day.data).size() > 1 and _stems(day.data)[1] == "noble_baker", "[②] 8일차의 줄 %s (기대 둘째가 noble_baker)" % str(_stems(day.data)))
	_expect(errs, _stems(day.data).size() == 0 or _stems(day.data)[0] == _stems(schedule.days[7])[0], "[②] 8일차의 첫째가 8번째 하루의 첫째가 아님")
	_expect(errs, day.phase == DayState.Phase.COUNTER, "[②] 8일차 아침이 카운터가 아님")
	day.accept()
	day.finish_duel(_calm())
	day.proceed()
	_expect(errs, _stem(day.current_commission()) == "noble_baker", "[②] 둘째 손님이 noble_baker가 아님 (%s)" % _stem(day.current_commission()))
	_expect(errs, day.tale_tag() == DayState.TaleTag.RETURNED, "[②] 둘째 손님의 꼬리표 %d (기대 RETURNED)" % day.tale_tag())
	day.accept()
	day.finish_duel(_calm())
	_expect(errs, not day.flags.has("tale_missed.noble_baker"), "[②] 맡아 정산했는데 tale_missed.noble_baker가 남음 %s" % str(day.flags))
	# ③ 번호는 비워 둔다(R03e로 돌려보냄의 규칙이 없어졌다).


## ④ 끝까지 간다: 날마다 첫 판을 유효타로 지는 걷기를 35일차까지 — 걸은 끝에 설 수 있는 아직 안 한 이야기가 0이다.
func _check_to_the_end(errs: Array[String], schedule: DaySchedule, rules: EconomyRules) -> void:
	var lose_days: Array = range(1, 36)
	var walked := _walk(schedule, rules, 35, lose_days)
	var flags := PackedStringArray(walked["flags"])
	var remaining := PackedStringArray()
	for tale in schedule.tales:
		if tale.chapter == &"" and TaleLine.is_unfinished(tale, flags, int(walked["next_day"])):
			remaining.append(String(tale.id))
	if not remaining.is_empty():
		var rows: Array = walked["rows"]
		var last: Dictionary = rows[rows.size() - 1]
		errs.append("[④] 35일차까지 걸어도 아직 안 한 이야기 %s (그날의 줄 %s · 끝의 플래그 %s)" % [str(remaining), str(last["built"]), str(flags)])


## ⑤ 둘째 바퀴에서도 절대 날: 여섯 플래그 + tale_missed.close_baker의 15일차 · 22일차 아침.
func _check_second_lap(errs: Array[String], schedule: DaySchedule, rules: EconomyRules) -> void:
	var flags_value: Array = SIX_FLAGS + ["tale_missed.close_baker"]
	var duels := rules.duels_per_day
	var day := _opened(schedule, rules, 15, flags_value)
	var inserted := _inserted(schedule, day.data, 15, PackedStringArray(flags_value), duels)
	_expect(errs, inserted == PackedStringArray(["close_baker"]), "[⑤] 15일차에 끼운 이야기 %s (기대 close_baker 하나)" % str(inserted))
	_expect(errs, _stems(day.data).size() > 1 and _stems(day.data)[1] == "close_baker", "[⑤] 15일차의 줄 %s (기대 둘째가 close_baker)" % str(_stems(day.data)))
	_expect(errs, _stems(day.data).slice(0, 1) == _stems(schedule.days[7]).slice(0, 1), "[⑤] 15일차의 첫째가 8번째 하루의 첫째가 아님")
	day.accept()
	day.finish_duel(_calm())
	day.proceed()
	_expect(errs, day.tale_tag() == DayState.TaleTag.RETURNED, "[⑤] 15일차 둘째 손님의 꼬리표 %d (기대 RETURNED)" % day.tale_tag())
	day.accept()
	day.finish_duel(_calm())
	_expect(errs, not day.flags.has("tale_missed.close_baker"), "[⑤] 맡아 정산했는데 tale_missed.close_baker가 남음 %s" % str(day.flags))
	day.proceed()
	_run_day(day)
	var carried := _saved_flags(day)
	var next := _opened(schedule, rules, 16, carried)
	var next_inserted := _inserted(schedule, next.data, 16, PackedStringArray(carried), duels)
	_expect(errs, next_inserted.is_empty(), "[⑤] 16일차 아침에 끼운 이야기 %s (기대 0)" % str(next_inserted))
	var again := _opened(schedule, rules, 22, flags_value)
	var again_inserted := _inserted(schedule, again.data, 22, PackedStringArray(flags_value), duels)
	_expect(errs, again_inserted == PackedStringArray(["close_baker"]) and _stems(again.data).size() > 1 and _stems(again.data)[1] == "close_baker", "[⑤] 22일차의 줄 %s · 끼운 이야기 %s (기대 둘째가 close_baker)" % [str(_stems(again.data)), str(again_inserted)])


## ⑦ 표시 없는 끝 없는 이야기는 규칙이 세우지 않는다(지금 꼴을 박는다). 표시를 더하면 선다는 대조.
func _check_unmarked(errs: Array[String], schedule: DaySchedule, rules: EconomyRules) -> void:
	var duels := rules.duels_per_day
	var four := ["close_baker", "court_beehive", "rival_milliner", "noble_baker"]
	for n in range(8, 15):  # 옛 저장의 구멍은 "그대로 켠다"가 기본이라 이 줄은 그대로다(계획 059)
		var day := _opened(schedule, rules, n, SIX_FLAGS)
		var inserted := _inserted(schedule, day.data, n, PackedStringArray(SIX_FLAGS), duels)
		_expect(errs, inserted.is_empty(), "[⑦] %d일차에 표시 없이 끼운 이야기 %s" % [n, str(inserted)])
		for stem in _stems(day.data):
			_expect(errs, not four.has(stem), "[⑦] %d일차의 줄에 표시 없는 이야기의 의뢰 %s가 있다" % [n, stem])
	var marked := _opened(schedule, rules, 8, SIX_FLAGS + ["tale_missed.noble_baker"])
	_expect(errs, _stems(marked.data).size() > 1 and _stems(marked.data)[1] == "noble_baker", "[⑦] 표시를 더한 8일차의 줄 %s (기대 둘째가 noble_baker)" % str(_stems(marked.data)))


# ================================================================ 2주차의 도우미 (계획 059)

func _reputation() -> ReputationRules:
	return load(Session.REPUTATION_PATH) as ReputationRules


func _opponent(number: int) -> OpponentData:
	return load(OPPONENT_DIR + "opponent_0%d.tres" % number) as OpponentData


## 플래그의 갈래: 맡은 편 · 토마소 · 대련의 조합과 그 위에 끝난 플래그를 더한 것(week_tests와 같은 꼴). 두 편이 함께 서는 갈래는 없다.
## day가 −1이면 모든 갈래, 날이 주어지면 되풀이 사본 묶음의 갈래는 그 날에 done 표시를 남기는 판이 설 수 있는 묶음만(done_from_day).
func _flag_sets(day: int = -1) -> Array:
	var base: Array = [[], ["tomaso_helped"], ["sparred_master"], ["sided_hatter"], ["sided_baker"],
		["tomaso_helped", "sparred_master", "sided_hatter"], ["tomaso_helped", "sparred_master", "sided_baker"]]
	var all: Array = []
	for flags: Array in base:
		all.append(flags)
		all.append(flags + ENDED_FLAGS)
	for flag: String in ENDED_FLAGS:
		all.append(base[5] + [flag])
		all.append(base[6] + [flag])
	# 되풀이 사본 묶음의 갈래(계획 094 2242): 묶음마다 {done} · {done, kept}, 묶음 전부를 합친 것.
	var all_marks: Array = []
	for step: Dictionary in Tables.RECURRING_STEPS:
		if not _step_stands(step, day):
			continue
		var done: Array = [String(step["done_flag"])]
		var kept: Array = [String(step["done_flag"]), String(step["kept_flag"])]
		all.append(base[5] + done)
		all.append(base[6] + done)
		# 한 갈래 묶음(결정 2535)은 done = kept라 {done, kept} 갈래가 {done}과 같다.
		if kept[0] != kept[1]:
			all.append(base[5] + kept)
			all.append(base[6] + kept)
		else:
			kept = done
		# S0의 문(NEW_FACES의 gate, 결정 2267)이 선 줄: 문은 묶음 바깥의 조건이라 그 묶음이 서는 날부터 더한다.
		var door: Array = _step_door(step)
		if not door.is_empty():
			all.append(base[5] + door)
			all.append(base[6] + door)
			all.append(base[5] + door + done)
			all.append(base[6] + door + done)
			all.append(base[5] + door + kept)
			all.append(base[6] + door + kept)
			for flag in door:
				if not all_marks.has(flag):
					all_marks.append(flag)
			# 늦은 문(결정 2943): 그 문 자리의 step_base가 이 묶음이면 늦은 문이 설 수 있는 날부터 갈래를 더한다.
			for slot: Dictionary in Tables.DOOR_SLOTS:
				if String(slot["step_base"]) != String(step["base"]) or not slot.has("late_gate"):
					continue
				var late_gate := String(slot["late_gate"])
				if day >= 0 and day < _door_day(late_gate):
					continue
				all.append(base[5] + door + [late_gate])
				all.append(base[6] + door + [late_gate])
				all.append(base[5] + door + [late_gate] + done)
				all.append(base[6] + door + [late_gate] + done)
				all.append(base[5] + door + [late_gate] + kept)
				all.append(base[6] + door + [late_gate] + kept)
				if not all_marks.has(late_gate):
					all_marks.append(late_gate)
		for flag in kept:
			if not all_marks.has(flag):
				all_marks.append(flag)
	# 일정 밖 판의 문(결정 2560 · 2563): step_base가 RECURRING_STEPS에 없는 문 자리는 문 하나씩 · 셋 다.
	var outside_doors: Array = []
	for slot: Dictionary in Tables.DOOR_SLOTS:
		if _recurring_stands(String(slot["step_base"]), day):
			continue
		var gate := String(slot["gate"])
		if day >= 0 and day < _door_day(gate):
			continue
		all.append(base[5] + [gate])
		all.append(base[6] + [gate])
		if not outside_doors.has(gate):
			outside_doors.append(gate)
		if not all_marks.has(gate):
			all_marks.append(gate)
	if outside_doors.size() > 1:
		all.append(base[5] + outside_doors)
		all.append(base[6] + outside_doors)
	all.append(base[5] + all_marks)
	all.append(base[6] + all_marks)
	# 데이터가 쓰는 막 · 장 끝 표시의 갈래(계획 092 2188). 088b부터 5장 끝 표시 셋(1막 끝 사본의 문)이 갈래로 더해진다.
	var marks := _story_mark_flags()
	var top_act := 0
	for mark in marks:
		all.append(base[5] + [mark])
		all.append(base[6] + [mark])
		if mark.begins_with(StoryLine.ACT_PREFIX) and mark.substr(StoryLine.ACT_PREFIX.length()).is_valid_int():
			top_act = maxi(top_act, mark.substr(StoryLine.ACT_PREFIX.length()).to_int())
	if top_act > 0:
		var acts: Array = []
		for n in range(1, top_act + 1):
			acts.append(StoryLine.act_flag(n))
		all.append(base[5] + acts)
		all.append(base[6] + acts)
	return all


## 묶음 S0의 문: S0의 requires_flags(없으면 빈 목록).
func _step_door(step: Dictionary) -> Array:
	var base := load(String(step["base"])) as Commission
	var out: Array = []
	if base != null:
		for flag in base.requires_flags:
			out.append(String(flag))
	return out


func _is_recurring_base(path: String) -> bool:
	for step: Dictionary in Tables.RECURRING_STEPS:
		if String(step["base"]) == path:
			return true
	return false


## 문 자리의 step_base가 되풀이 묶음의 S0이고 그 묶음이 그날 서는가(120d2 3161 — 서기 전 날은 그 문을 일정 밖 판의 문으로 센다).
func _recurring_stands(path: String, day: int) -> bool:
	for step: Dictionary in Tables.RECURRING_STEPS:
		if String(step["base"]) == path:
			return _step_stands(step, day)
	return false


func _step_stands(step: Dictionary, day: int) -> bool:
	if day < 0:
		return true
	var from_day: int = int(step["done_from_day"])
	return from_day >= 0 and day >= from_day


## 문 표시가 처음 설 수 있는 날: 실제 일정에서 그 표시를 남기는 이야기의 from_day + 1(없으면 서지 않음 — 결정 2273).
func _door_day(flag: String) -> int:
	var found := 9999
	# 막 표시(story.act.N)는 이야기가 아니라 그 막 장의 첫날이 연다(결정 2821).
	if flag.begins_with(StoryLine.ACT_PREFIX) and flag.substr(StoryLine.ACT_PREFIX.length()).is_valid_int():
		var act_no := flag.substr(StoryLine.ACT_PREFIX.length()).to_int()
		for chapter in _real_schedule().chapters:
			if chapter != null and int(chapter.act) == act_no:
				found = mini(found, int(chapter.min_day))
		return found
	for tale in _real_schedule().tales:
		if tale != null and tale.commission != null and tale.commission.sets_flags.has(flag):
			found = mini(found, tale.from_day + 1)
	return found


## 플래그 갈래가 그 날에 설 수 있는가: 되풀이 사본 묶음의 표시를 가진 갈래는 그 묶음이 서는 날부터, 문 표시는 문이 서는 날부터만.
func _flags_stand(flags: Array, day: int) -> bool:
	for step: Dictionary in Tables.RECURRING_STEPS:
		if (flags.has(String(step["done_flag"])) or flags.has(String(step["kept_flag"]))) and not _step_stands(step, day):
			return false
		for flag in _step_door(step):
			if flags.has(flag) and day < _door_day(String(flag)):
				return false
	# 일정 밖 판의 문(결정 2560)은 RECURRING_STEPS에 없어 위 줄이 못 본다.
	for slot: Dictionary in Tables.DOOR_SLOTS:
		if flags.has(String(slot["gate"])) and day < _door_day(String(slot["gate"])):
			return false
		if slot.has("late_gate") and flags.has(String(slot["late_gate"])) and day < _door_day(String(slot["late_gate"])):
			return false
	# 막 표시는 RECURRING_STEPS · DOOR_SLOTS의 문 칸에 없을 수 있다(204 3268 — story.act.3).
	for flag in flags:
		var flag_text := String(flag)
		if flag_text.begins_with(StoryLine.ACT_PREFIX) and flag_text.substr(StoryLine.ACT_PREFIX.length()).is_valid_int() and day < _door_day(flag_text):
			return false
	return true


## 실제 의뢰 트리와 실제 일정의 이야기 · 소식이 requires_flags · excluded_flags에 쓰는 막 · 장 끝 표시(정렬, 겹침 없음).
func _story_mark_flags() -> PackedStringArray:
	var schedule := _real_schedule()
	var commissions: Array = CommissionLibrary.load_tree(COMMISSION_DIR)
	return Fixture.story_mark_flags(commissions, schedule.tales, schedule.news)


func _load_stem(stem: String) -> Commission:
	var path := COMMISSION_DIR + stem + ".tres"
	if not ResourceLoader.exists(path):
		path = VARIANT_DIR + stem + ".tres"
	return load(path) as Commission


## 하루의 기준 다섯(기준 손님 수가 0이면 목록 전부).
func _base_five(day: DayData) -> Array[Commission]:
	var out: Array[Commission] = []
	var limit := day.base_guests if day.base_guests > 0 else day.commissions.size()
	for i in mini(limit, day.commissions.size()):
		out.append(day.commissions[i])
	return out


## 같은 틀: 첫 조건의 클래스 파일과, 부위를 노리는 의뢰는 그 부위.
func _class_key(commission: Commission) -> String:
	if commission.conditions.is_empty():
		return "-"
	var condition: CommissionCondition = commission.conditions[0]
	var key: String = (condition.get_script() as Script).resource_path.get_file()
	if condition is TargetPartCondition:
		key += ":%d" % (condition as TargetPartCondition).target_part
	return key


func _client_names(commission: Commission) -> Array[String]:
	var names: Array[String] = [commission.client_name]
	if commission.partner != null:
		names.append(commission.partner.client_name)
	return names


## 단의 수: tiers에서 센다(style_label · tier_for_day에 기대지 않는다). 1단은 1.
func _tier_of(opponent: OpponentData, day_number: int) -> int:
	var tier := 1
	for entry in opponent.tiers:
		if entry.from_day <= day_number:
			tier += 1
	return tier


func _head_ids() -> PackedStringArray:
	var out := PackedStringArray()
	for line: Array in WEEK2:
		out.append(String(line[0]))
	return out


# ================================================================ T192

func t192_week2_lists() -> String:
	var errs: Array[String] = []
	var schedule := _real_schedule()
	var before := _snapshot(schedule)
	_check_week2_order(errs, schedule)
	_check_week2_branches(errs, schedule)
	_check_week2_closed(errs, schedule)
	_check_week2_named(errs, schedule)
	_check_week2_graze(errs, schedule)
	_check_week2_adjacent(errs, schedule)
	_check_week2_tiers(errs)
	_expect(errs, _snapshot(_real_schedule()) == before, "실제 일정이 바뀌었다")
	return _ok(errs)


## ① 하루 518 · loop_from 512 · 7 · 8 · 14 · 15 · 22일차(092 2182). ② 8~14일차의 목록이 WEEK2와 같다.
func _check_week2_order(errs: Array[String], schedule: DaySchedule) -> void:
	_expect(errs, schedule.days.size() == 518 and schedule.loop_from == 512, "[①] 일정의 날 %d · loop_from %d (기대 518 · 512)" % [schedule.days.size(), schedule.loop_from])
	if schedule.days.size() < 14:
		return
	for i in 14:
		_expect(errs, schedule.days[i].resource_path == DAY_DIR + "day_%02d.tres" % (i + 1), "[①] %d번째 날이 day_%02d.tres가 아님(%s)" % [i + 1, i + 1, schedule.days[i].resource_path])
	if schedule.days.size() < 98:
		return
	for pair: Array in SCHEDULE_PAIRS:
		if _pair_has_head_day(schedule, pair):
			continue
		_expect(errs, schedule.day_for(int(pair[0])) == schedule.days[int(pair[1])], "[①] %d일차가 %d번째 하루가 아님" % [pair[0], int(pair[1]) + 1])
	for i in WEEK2.size():
		var got := _stems(schedule.days[7 + i])
		_expect(errs, got == PackedStringArray(WEEK2[i]), "[②] %d일차의 목록 %s (기대 %s)" % [8 + i, str(got), str(WEEK2[i])])
		_expect(errs, schedule.days[7 + i].base_guests == 5, "[②] %d일차의 기준 손님 수 %d (기대 5)" % [8 + i, schedule.days[7 + i].base_guests])


## ③ 갈래마다 8~14일차에 같은 의뢰인이 둘 없고 별 1~5 모두 손님 셋 이상.
func _check_week2_branches(errs: Array[String], schedule: DaySchedule) -> void:
	var rules := _reputation()
	var duels := _economy().duels_per_day
	for flag_value: Array in _flag_sets(14):
		var flags := PackedStringArray(flag_value)
		for n in range(8, 15):
			var filtered := schedule.day_for(n).for_flags(flags)
			var names := {}
			for c in filtered.commissions:
				for client in _client_names(c):
					_expect(errs, not names.has(client), "[③] %d일차 · 플래그 %s에 %s가 둘" % [n, str(flags), client])
					names[client] = true
			for star in range(1, rules.max_stars() + 1):
				var count := ReputationRules.guest_count(filtered.commissions.size(), filtered.base_guests, rules.guest_change(star), duels)
				_expect(errs, count >= 3, "[③] %d일차 · 플래그 %s · 별 %d의 손님 %d (기대 3 이상)" % [n, str(flags), star, count])


## ③ ㉮ 머리 일곱을 닫은 가게: 날마다 base_for를 지난 줄의 첫째 = WEEK2의 그날 줄에서 머리를 빼고 같은 플래그로 거른 첫 의뢰이고 손님 셋 이상.
## ㉯ 1주차의 뿌리 셋(토마소 · 대련 · 짝)을 닫은 가게: 머리 일곱이 그대로 서고 return_hatter · return_baker · washer_hand가 줄에 없다.
func _check_week2_closed(errs: Array[String], schedule: DaySchedule) -> void:
	var rules := _reputation()
	var duels := _economy().duels_per_day
	var heads := _head_ids()
	for flag_value: Array in _flag_sets(14):
		var flags_all := PackedStringArray(flag_value)
		for id in heads:
			flags_all.append("tale_closed.%s" % id)
		for n in range(8, 15):
			var base := TaleLine.base_for(schedule.day_for(n).for_flags(flags_all), schedule.tales, flags_all, n)
			var want_first := ""
			for stem: String in (WEEK2[n - 8] as Array).slice(1):
				if _load_stem(stem).allowed_by(flags_all):
					want_first = stem
					break
			_expect(errs, not base.commissions.is_empty() and _stem(base.commissions[0]) == want_first, "[③ ㉮] %d일차 · 플래그 %s의 첫째 '%s' (기대 머리를 뺀 첫 의뢰 '%s')" % [n, str(flag_value), _stem(base.commissions[0]) if not base.commissions.is_empty() else "-", want_first])
			for star in range(1, rules.max_stars() + 1):
				var count := ReputationRules.guest_count(base.commissions.size(), base.base_guests, rules.guest_change(star), duels)
				_expect(errs, count >= 3, "[③ ㉮] %d일차 · 플래그 %s · 별 %d의 손님 %d (기대 3 이상)" % [n, str(flag_value), star, count])
	var roots := PackedStringArray(["tale_closed.first_blood_poor", "tale_closed.spar", "tale_closed.pair_hatter"])
	for n in range(8, 15):
		var base := TaleLine.base_for(schedule.day_for(n).for_flags(roots), schedule.tales, roots, n)
		var stems := _stems(base)
		_expect(errs, not stems.is_empty() and stems[0] == String((WEEK2[n - 8] as Array)[0]), "[③ ㉯] %d일차의 첫째 %s (기대 머리 %s)" % [n, str(stems), String((WEEK2[n - 8] as Array)[0])])
		for stem in ["return_hatter", "return_baker", "washer_hand"]:
			_expect(errs, stems.find(stem) < 0, "[③ ㉯] %d일차의 줄에 %s가 있다" % [n, stem])


## ④ 기준 다섯 안에 상대 03~09를 거는 의뢰가 상대마다 하나까지(모든 갈래).
func _check_week2_named(errs: Array[String], schedule: DaySchedule) -> void:
	for flag_value: Array in _flag_sets(14):
		var flags := PackedStringArray(flag_value)
		for n in range(8, 15):
			var counts := {}
			for c in _base_five(schedule.day_for(n).for_flags(flags)):
				if c.opponent == null:
					continue
				for number in range(3, 10):
					if c.opponent.resource_path == OPPONENT_DIR + "opponent_0%d.tres" % number:
						counts[number] = int(counts.get(number, 0)) + 1
			for number: int in counts:
				_expect(errs, int(counts[number]) <= 1, "[④] %d일차 · 플래그 %s의 기준 다섯에 opponent_0%d를 거는 의뢰가 %d" % [n, str(flags), number, int(counts[number])])


## ⑤ 기준 다섯 안에 스침도 보는 의뢰가 서는 날: 빈 갈래 [8], washer_done의 갈래 [8, 10].
func _check_week2_graze(errs: Array[String], schedule: DaySchedule) -> void:
	for flag_value: Array in _flag_sets(14):
		var flags := PackedStringArray(flag_value)
		var days_with: Array[int] = []
		for n in range(8, 15):
			for c in _base_five(schedule.day_for(n).for_flags(flags)):
				for condition in c.conditions:
					if condition is TargetPartCondition and (condition as TargetPartCondition).graze_penalty > 0 and not days_with.has(n):
						days_with.append(n)
		var want: Array[int] = [8]
		if flags.has("washer_done"):
			want.append(10)
		_expect(errs, days_with == want, "[⑤] 플래그 %s의 기준 다섯 안에 스침도 보는 의뢰가 서는 날 %s (기대 %s)" % [str(flags), str(days_with), str(want)])


## ⑥ 갈래마다 목록 전체에서 같은 조건 클래스 · 같은 target_part의 의뢰가 이웃하지 않는다.
func _check_week2_adjacent(errs: Array[String], schedule: DaySchedule) -> void:
	for flag_value: Array in _flag_sets(14):
		var flags := PackedStringArray(flag_value)
		for n in range(8, 15):
			var line := schedule.day_for(n).for_flags(flags).commissions
			for i in range(1, line.size()):
				_expect(errs, _class_key(line[i - 1]) != _class_key(line[i]), "[⑥] %d일차 · 플래그 %s에서 %s와 %s가 같은 틀(%s)로 이웃한다" % [n, str(flags), _stem(line[i - 1]), _stem(line[i]), _class_key(line[i])])


## ⑦ 그날의 단(style_label): 날별 일정 표의 "그날의 상대 · 단" 열 전부와 코르넬리아 · 멧돼지의 날. 1단에는 숫자가 붙지 않는다.
func _check_week2_tiers(errs: Array[String]) -> void:
	var rows: Array = [
		[8, 8, "코르넬리아 · 송곳 가림"], [8, 2, "브루노 · 휩쓸기 5단"],
		[9, 4, "세라피나 · 층층 찌르기 3단"],
		[10, 8, "코르넬리아 · 송곳 가림"], [10, 1, "바르톨로 · 이어 베기 6단"], [10, 3, "로렌초 · 뛰어드는 찌르기 3단"],
		[11, 3, "로렌초 · 뛰어드는 찌르기 4단"],
		[12, 9, "멧돼지 · 돌진"], [12, 5, "아고스티노 · 엇박 찌르기 5단"], [12, 3, "로렌초 · 뛰어드는 찌르기 4단"],
		[13, 7, "굴리엘모 · 치고 빠지기 4단"], [13, 3, "로렌초 · 뛰어드는 찌르기 5단"],
		[14, 4, "세라피나 · 층층 찌르기 5단"], [14, 3, "로렌초 · 뛰어드는 찌르기 5단"], [14, 9, "멧돼지 · 돌진"],
		[11, 8, "코르넬리아 · 송곳 가림 2단"], [15, 8, "코르넬리아 · 송곳 가림 3단"], [17, 8, "코르넬리아 · 송곳 가림 4단"], [22, 8, "코르넬리아 · 송곳 가림 6단"],
		[19, 9, "멧돼지 · 돌진 3단"], [26, 9, "멧돼지 · 돌진 4단"],
	]
	for row: Array in rows:
		var label := _opponent(int(row[1])).style_label(int(row[0]))
		_expect(errs, label == String(row[2]), "[⑦ %d일차] '%s' (기대 '%s')" % [int(row[0]), label, String(row[2])])


# ================================================================ T193

func t193_week2_walk() -> String:
	var errs: Array[String] = []
	# 장은 뺀다 — 1장의 늦어도(16일차)가 열쇠를 끼우는 것은 T407 · 걷기가 본다(075c).
	var schedule := Walk._plain_schedule(_real_schedule())
	var walked := _walk(schedule, _economy(), 16)
	var rows: Array = walked["rows"]
	_expect(errs, rows.size() == 16, "[①] 걸은 날 %d (기대 16)" % rows.size())
	if rows.size() < 16:
		return _ok(errs)
	for row: Dictionary in rows:
		var n := int(row["day"])
		var want := _stems(schedule.day_for(n).for_flags(row["morning"]))
		_expect(errs, row["built"] == want, "[①] %d일차의 줄 %s (기대 일정을 플래그로 거른 %s)" % [n, str(row["built"]), str(want)])
		if n <= 7:
			continue
		_expect(errs, (row["inserted"] as PackedStringArray).is_empty(), "[①] %d일차에 끼운 이야기 %s" % [n, str(row["inserted"])])
		_expect(errs, not _has_tale_mark(row["morning"]) and not _has_tale_mark(row["after"]), "[①] %d일차의 플래그에 tale_ 표시 %s" % [n, str(row["after"])])
		for tag: int in row["tags"]:
			_expect(errs, tag == DayState.TaleTag.NONE, "[①] %d일차 꼬리표 %d (기대 없음)" % [n, tag])
	# ② 8일차의 앞 셋은 고른 편에 따라 갈린다(편을 들지 않았으면 둘째 자리는 되풀이 손님).
	var morning8: PackedStringArray = rows[7]["morning"]
	var side := "return_hatter" if morning8.has("sided_hatter") else ("return_baker" if morning8.has("sided_baker") else "")
	var want_front := PackedStringArray(["spice_armband", side, "throw_match"]) if side != "" else PackedStringArray(["spice_armband", "throw_match", "first_blood"])
	_expect(errs, (rows[7]["built"] as PackedStringArray).slice(0, 3) == want_front, "[②] 8일차의 앞 셋 %s (기대 %s)" % [str((rows[7]["built"] as PackedStringArray).slice(0, 3)), str(want_front)])
	# ③ 16일차는 꼬리 판이라 일정을 거른 줄에 이야기 손님의 의뢰가 없다(15일차는 076의 머리가 서서 뺐다).
	for n in [16]:
		for tale: TaleData in schedule.tales:
			_expect(errs, not (rows[n - 1]["built"] as PackedStringArray).has(_stem(tale.commission)), "[③] %d일차의 줄 %s에 이야기 손님 %s가 있다" % [n, str(rows[n - 1]["built"]), _stem(tale.commission)])
	# ④ 1~7일차의 줄은 일곱 하루 그대로다(손님을 모두 맡는 걷기).
	for n in range(1, 8):
		_expect(errs, rows[n - 1]["built"] == _stems(schedule.days[n - 1].for_flags(rows[n - 1]["morning"])), "[④] %d일차의 줄이 day_0%d를 거른 것과 다름" % [n, n])
	return _ok(errs)


# ================================================================ T194

func t194_week2_tales() -> String:
	var errs: Array[String] = []
	var schedule := _real_schedule()
	var duels := _economy().duels_per_day
	var week2: Array[TaleData] = []
	for tale in schedule.tales:
		# 연계 판(076~)은 2주차 묶음이 아니다 — 연계의 규칙은 T403 · T408이 본다(076 W1). 076c의 한 번뿐인 판은 T410.
		if tale != null and tale.from_day >= 8 and tale.from_day <= 14 and String(tale.chain) == "":
			week2.append(tale)
	_expect(errs, not week2.is_empty(), "[시작] 2주차 이야기가 없다")
	for tale in week2:
		var id := String(tale.id)
		_expect(errs, tale.resource_path.get_file().get_basename() == id, "[데이터] %s의 파일 이름이 id와 다름 (%s)" % [id, tale.resource_path])
		_expect(errs, tale.commission != null and tale.commission.resource_path.begins_with(VARIANT_DIR), "[데이터] %s의 의뢰가 variants/의 파일이 아님" % id)
		if tale.commission == null:
			continue
		_expect(errs, tale.decline_returns == 0 and tale.decline_wait_days == 0, "[데이터] %s의 decline_returns %d · decline_wait_days %d (기대 0 · 0 — 결정 1321)" % [id, tale.decline_returns, tale.decline_wait_days])
		# 제날의 목록에만 적혀 있다.
		for i in schedule.days.size():
			var listed := false
			for c in schedule.days[i].commissions:
				if TaleLine.same(c, tale.commission):
					listed = true
			_expect(errs, listed == (i == tale.from_day - 1), "[데이터] %s가 day_%02d에 %s (기대 %d일차의 목록에만)" % [id, i + 1, "있다" if listed else "없다", tale.from_day])
		for flag_value: Array in _flag_sets(tale.from_day):
			var flags := PackedStringArray(flag_value)
			if not tale.commission.allowed_by(flags):
				continue
			var line := schedule.day_for(tale.from_day).for_flags(flags)
			var at := -1
			for k in line.commissions.size():
				if TaleLine.same(line.commissions[k], tale.commission):
					at = k
			_expect(errs, at >= 0 and at < duels, "[데이터] %s가 %d일차 · 플래그 %s의 목록에서 %d째 (기대 앞 %d자리 안)" % [id, tale.from_day, str(flags), at + 1, duels])
		if tale.until_day > 0:
			_check_deadline_tale(errs, schedule, tale)
		else:
			_expect(errs, tale.until_day == 0, "[데이터] %s의 until_day %d (기대 0)" % [id, tale.until_day])
	_expect(errs, _load_stem("return_hatter").excluded_flags == PackedStringArray(["sided_baker"]) and _load_stem("return_baker").excluded_flags == PackedStringArray(["sided_hatter"]), "[데이터] return_hatter · return_baker의 excluded_flags가 반대편 플래그가 아님")
	var clients := {}
	for line: Array in WEEK2:
		var head := _load_stem(String(line[0]))
		_expect(errs, not clients.has(head.client_name), "[데이터] 머리 일곱의 의뢰인 %s가 둘" % head.client_name)
		clients[head.client_name] = true
	# 플래그의 가능한 수 = 의뢰의 sets_flags 합집합 + 물건의 unlock_flag + 이야기 수(tale_later) + 끝 없는 이야기 수(tale_missed). 상한 64.
	# 결정 2223으로 앞 이야기가 다 닫힌 가게의 헛표시(return_hatter · return_baker · washer_hand)는 사라졌지만, 셈은 끝 없는 이야기 전부의 tale_missed를 그대로 잡는다(상한만 남는다).
	var seen := {}
	for commission in CommissionLibrary.load_tree(COMMISSION_DIR):
		for flag in commission.sets_flags:
			seen[flag] = true
	var catalog := load(Session.CATALOG_PATH) as UpgradeCatalog
	for upgrade in catalog.upgrades:
		if upgrade != null and upgrade.unlock_flag != "":
			seen[upgrade.unlock_flag] = true
	var endless := 0
	var longest := 0
	for tale in schedule.tales:
		if tale == null:
			continue
		if not TaleLine.leaves_end(tale):
			endless += 1
		longest = maxi(longest, ("tale_later.%s.9999.99" % String(tale.id)).length())
	var total := seen.size() + schedule.tales.size() + endless
	print("WEEK2 FLAGS,%d,%d,%d,%d" % [seen.size(), schedule.tales.size(), endless, total])
	_expect(errs, total <= DayState.FLAG_READ_LIMIT, "[플래그 수] 가능한 플래그 %d (의뢰 · 물건 %d + 이야기 %d + 끝 없는 이야기 %d) — 읽는 상한 초과" % [total, seen.size(), schedule.tales.size(), endless])
	_expect(errs, longest <= 64, "[플래그 수] 가장 긴 표시가 %d자 (기대 64 이하)" % longest)
	return _ok(errs)


## 마감이 있는 이야기: until_day = from_day + 2, requires_flags가 비고, 마감 날의 목록에서 첫째 · 그날의 이야기가 아니고 둘째가 이야기 목록에 없는 의뢰이며, 한날이 마감인 이야기가 둘 없다.
func _check_deadline_tale(errs: Array[String], schedule: DaySchedule, tale: TaleData) -> void:
	var id := String(tale.id)
	_expect(errs, tale.until_day == tale.from_day + 2, "[마감] %s의 until_day %d (기대 from_day + 2 = %d)" % [id, tale.until_day, tale.from_day + 2])
	_expect(errs, tale.commission.requires_flags.is_empty(), "[마감] %s에 requires_flags가 있다" % id)
	var line := schedule.day_for(tale.until_day).commissions
	_expect(errs, line.size() > 1, "[마감] %d일차의 목록이 한 줄 이하" % tale.until_day)
	if line.size() < 2:
		return
	_expect(errs, not _client_names(line[0]).has(tale.commission.client_name), "[마감] %d일차의 첫째가 %s와 같은 의뢰인이다" % [tale.until_day, id])
	for k in mini(_economy().duels_per_day, line.size()):
		var other := TaleLine.find(schedule.tales, line[k])
		if other != null and other.from_day == tale.until_day:
			_expect(errs, not _client_names(line[k]).has(tale.commission.client_name), "[마감] %d일차의 그날의 이야기 %s가 %s와 같은 의뢰인이다" % [tale.until_day, String(other.id), id])
	_expect(errs, TaleLine.find(schedule.tales, line[1]) == null, "[마감] %d일차의 둘째가 이야기다" % tale.until_day)
	var same_day := 0
	for other in schedule.tales:
		if other != null and other.until_day == tale.until_day:
			same_day += 1
	_expect(errs, same_day == 1, "[마감] %d일차가 마감인 이야기가 %d" % [tale.until_day, same_day])


# ================================================================ T195

## 2주차의 둘째 바퀴(15~23일차 = 8일차부터)를 보므로 옛 14일(OLD14) 위에서 걷는다 — 계획 075b W3.
func t195_week2_missed() -> String:
	var errs: Array[String] = []
	var schedule := Old14.schedule()
	var rules := _economy()
	var before := _snapshot(schedule)
	_check_missed_dance(errs, schedule, rules)
	_check_losing_walk(errs, schedule, rules)
	_check_declined_challenge(errs, schedule, rules)
	_check_boar_deadline(errs, schedule, rules)
	_check_second_lap_returns(errs, schedule, rules)
	_expect(errs, _snapshot(schedule) == before, "일정이 바뀌었다")
	return _ok(errs)


## ① 12일차에 첫 판을 유효타로 져 셋째의 dance_beat를 못 만나면 13일차 둘째에 서고, 그날의 머리 bet_falls는 첫째 그대로다.
func _check_missed_dance(errs: Array[String], schedule: DaySchedule, rules: EconomyRules) -> void:
	var walked := _walk(schedule, rules, 13, [12])
	var rows: Array = walked["rows"]
	_expect(errs, rows.size() == 13, "[①] 걸은 날 %d (기대 13)" % rows.size())
	if rows.size() < 13:
		return
	_expect(errs, (rows[11]["after"] as PackedStringArray).has("tale_missed.dance_beat"), "[①] 12일차 폐점에 tale_missed.dance_beat가 없다 %s" % str(rows[11]["after"]))
	var built: PackedStringArray = rows[12]["built"]
	_expect(errs, built.size() > 1 and built[0] == "bet_falls" and built[1] == "dance_beat", "[①] 13일차의 줄 %s (기대 첫째 bet_falls · 둘째 dance_beat)" % str(built))
	_expect(errs, (rows[12]["inserted"] as PackedStringArray) == PackedStringArray(["dance_beat"]), "[①] 13일차에 끼운 이야기 %s (기대 dance_beat 하나)" % str(rows[12]["inserted"]))


## ② 날마다 첫 판을 지는 걷기 1~28일차: 줄마다 WEEK2 WALK를 찍고, 14일차 폐점의 아직 안 한 이야기가 문턱 이하이고 28일차 폐점에 0이다.
func _check_losing_walk(errs: Array[String], schedule: DaySchedule, rules: EconomyRules) -> void:
	var walked := _walk(schedule, rules, 28, range(1, 29))
	var rows: Array = walked["rows"]
	_expect(errs, rows.size() == 28, "[②] 걸은 날 %d (기대 28)" % rows.size())
	for row: Dictionary in rows:
		var n := int(row["day"])
		var waiting := TaleLine.waiting(schedule.tales, row["after"], n)
		var inserted: PackedStringArray = row["inserted"]
		print("WEEK2 WALK,%d,%s,%d" % [n, "|".join(inserted) if not inserted.is_empty() else "-", waiting])
		# ③ 걷기 전체에서 첫째 자리가 바탕의 첫째와 같다.
		_expect(errs, (row["built"] as PackedStringArray)[0] == String(row["first_base"]), "[③] %d일차의 첫째 %s가 바탕의 첫째 %s와 다름" % [n, (row["built"] as PackedStringArray)[0], row["first_base"]])
		if n == 14:
			_expect(errs, waiting <= WALK_LIMIT_DAY14, "[②] 14일차 폐점의 아직 안 한 이야기 %d (기대 %d 이하)" % [waiting, WALK_LIMIT_DAY14])
		if n == 28:
			_expect(errs, waiting == 0, "[②] 28일차 폐점의 아직 안 한 이야기 %d (기대 0)" % waiting)


## ④ ㉮ 9일차에 도전장을 돌려보내면 tale_closed가 남고 10~15일차의 줄에 없으며 16일차(day_09의 목록)의 첫 손님이 throw_bet이다.
func _check_declined_challenge(errs: Array[String], schedule: DaySchedule, rules: EconomyRules) -> void:
	var flags8: Array = _walk(schedule, rules, 8)["flags"]
	var day := _opened(schedule, rules, 9, flags8)
	_expect(errs, _stem(day.current_commission()) == "proxy_challenge", "[④ ㉮] 9일차 첫 손님 '%s' (기대 proxy_challenge)" % _stem(day.current_commission()))
	day.decline()
	_expect(errs, day.flags.has("tale_closed.proxy_challenge"), "[④ ㉮] 돌려보냈는데 tale_closed.proxy_challenge가 없다 %s" % str(day.flags))
	_run_day(day)
	var flags9 := _saved_flags(day)
	var walked := _walk(schedule, rules, 16, [], flags9, 10)
	for row: Dictionary in walked["rows"]:
		var n := int(row["day"])
		_expect(errs, not (row["built"] as PackedStringArray).has("proxy_challenge"), "[④ ㉮] %d일차의 줄에 닫은 proxy_challenge가 있다 %s" % [n, str(row["built"])])
		if n == 16:
			_expect(errs, (row["built"] as PackedStringArray)[0] == "throw_bet", "[④ ㉮] 16일차의 첫째 %s (기대 throw_bet)" % (row["built"] as PackedStringArray)[0])


## ④ ㉯ 마감이 있는 몰이: 12일차에 돌려보내면 닫히지 않고 14일차 둘째에 한 번 더 서며, 거기서 돌려보내면 닫혀 19일차 첫 손님이 throw_match다.
func _check_boar_deadline(errs: Array[String], schedule: DaySchedule, rules: EconomyRules) -> void:
	var taken: Array = _walk(schedule, rules, 14)["rows"]
	_expect(errs, taken.size() == 14 and not (taken[13]["built"] as PackedStringArray).has("boar_drive"), "[④ ㉯] 12일차에 맡아 정산한 가게의 14일차 줄 %s에 몰이가 있다" % str(taken[13]["built"] if taken.size() == 14 else []))
	var flags11: Array = _walk(schedule, rules, 11)["flags"]
	var day := _opened(schedule, rules, 12, flags11)
	_expect(errs, _stem(day.current_commission()) == "boar_drive", "[④ ㉯] 12일차 첫 손님 '%s' (기대 boar_drive)" % _stem(day.current_commission()))
	_expect(errs, day.tale_returns_left() == 1 and day.tale_decline_back_day() == 14, "[④ ㉯] 12일차 돌려보내기 전의 남은 횟수 %d · 다시 올 날 %d (기대 1 · 14)" % [day.tale_returns_left(), day.tale_decline_back_day()])
	day.decline()
	_expect(errs, day.flags.has("tale_later.boar_drive.14") and not day.flags.has("tale_closed.boar_drive"), "[④ ㉯] 12일차에 돌려보낸 뒤 flags %s (기대 tale_later.boar_drive.14만)" % str(day.flags))
	_run_day(day)
	var walked13 := _walk(schedule, rules, 13, [], _saved_flags(day), 13)
	_expect(errs, not ((walked13["rows"] as Array)[0]["built"] as PackedStringArray).has("boar_drive"), "[④ ㉯] 13일차의 줄에 몰이가 있다")
	var tail := _opened(schedule, rules, 14, walked13["flags"])
	var stems := _stems(tail.data)
	_expect(errs, stems.size() > 1 and stems[0] == "noble_ledger" and stems[1] == "boar_drive", "[④ ㉯] 14일차의 줄 %s (기대 첫째 noble_ledger · 둘째 boar_drive)" % str(stems))
	tail.accept()
	tail.finish_duel(_calm())
	tail.proceed()
	_expect(errs, _stem(tail.current_commission()) == "boar_drive", "[④ ㉯] 14일차 둘째 손님이 boar_drive가 아님 (%s)" % _stem(tail.current_commission()))
	_expect(errs, tail.tale_tag() == DayState.TaleTag.LAST_DAY, "[④ ㉯] 14일차 몰이의 꼬리표 %d (기대 LAST_DAY)" % tail.tale_tag())
	_expect(errs, tail.current_commission().opponent != null and tail.current_commission().opponent.style_label(14) == "멧돼지 · 돌진", "[④ ㉯] 14일차 몰이의 상대 글 '%s' (기대 숫자 없는 1단)" % (tail.current_commission().opponent.style_label(14) if tail.current_commission().opponent != null else "-"))
	_expect(errs, tail.tale_decline_back_day() == -1 and tail.tale_returns_left() == 0, "[④ ㉯] 마감 날의 다시 올 날 %d · 남은 횟수 %d (기대 −1 · 0)" % [tail.tale_decline_back_day(), tail.tale_returns_left()])
	tail.decline()
	_expect(errs, tail.flags.has("tale_closed.boar_drive") and not tail.flags.has("tale_later.boar_drive.14"), "[④ ㉯] 마감 날에 돌려보낸 뒤 flags %s (기대 tale_closed.boar_drive만)" % str(tail.flags))
	_run_day(tail)
	var later := _opened(schedule, rules, 19, _saved_flags(tail))
	var later_stems := _stems(later.data)
	_expect(errs, not later_stems.is_empty() and later_stems[0] == "throw_match" and not later_stems.has("boar_drive"), "[④ ㉯] 19일차의 줄 %s (기대 첫째 throw_match · 몰이 없음)" % str(later_stems))


## ⑤ 끝낸 이야기는 둘째 바퀴에 되풀이 손님: 9일차에 도전장을 맡아 정산한 가게의 16일차 첫 손님이 proxy_challenge이고, 돌려보내도 표시가 생기지 않으며 23일차에 또 선다.
func _check_second_lap_returns(errs: Array[String], schedule: DaySchedule, rules: EconomyRules) -> void:
	var flags15: Array = _walk(schedule, rules, 15)["flags"]
	var day := _opened(schedule, rules, 16, flags15)
	_expect(errs, _stem(day.current_commission()) == "proxy_challenge", "[⑤] 16일차 첫 손님 '%s' (기대 proxy_challenge)" % _stem(day.current_commission()))
	_expect(errs, day.tale_tag() == DayState.TaleTag.NONE and day.tale_decline_back_day() == 0, "[⑤] 16일차 도전장의 꼬리표 %d · 다시 올 날 %d (기대 없음 · 0)" % [day.tale_tag(), day.tale_decline_back_day()])
	day.decline()
	_expect(errs, not _has_tale_mark(day.flags), "[⑤] 되풀이 손님을 돌려보냈는데 tale_ 표시가 생겼다 %s" % str(day.flags))
	_run_day(day)
	var again := _opened(schedule, rules, 23, _saved_flags(day))
	_expect(errs, _stem(again.current_commission()) == "proxy_challenge", "[⑤] 23일차 첫 손님 '%s' (기대 proxy_challenge)" % _stem(again.current_commission()))


# ================================================================ T196

func t196_tier_days() -> String:
	var errs: Array[String] = []
	var schedule := _real_schedule()
	# 단이 시작되는 날: 코르넬리아 11 · 15 · 17 · 19 · 21 · 51(늦은 단) · 178(2막 늦은 단),멧돼지 15 · 19 · 21, 나머지는 055의 표 그대로.
	for number: int in FROM_DAYS:
		var got: Array[int] = []
		for entry in _opponent(number).tiers:
			got.append(entry.from_day)
		var want: Array = FROM_DAYS[number]
		_expect(errs, str(got) == str(want), "[표] opponent_0%d의 tiers from_day %s (기대 %s)" % [number, str(got), str(want)])
	# 첫 바퀴(8~14일차)의 목록에서 같은 상대(03~09)를 이어서 두 번 만나는 사이에 단이 둘 넘게 뛰지 않는다.
	for number in range(3, 10):
		var opponent := _opponent(number)
		var met: Array[int] = []
		for n in range(8, 15):
			for c in schedule.day_for(n).commissions:
				if c.opponent != null and c.opponent.resource_path == opponent.resource_path and not met.has(n):
					met.append(n)
		for i in range(1, met.size()):
			var jump := _tier_of(opponent, met[i]) - _tier_of(opponent, met[i - 1])
			_expect(errs, jump <= 2, "[첫 바퀴] %s가 %d일차(%d단) → %d일차(%d단)로 %d단 뛴다" % [opponent.display_name, met[i - 1], _tier_of(opponent, met[i - 1]), met[i], _tier_of(opponent, met[i]), jump])
	# 코르넬리아 · 멧돼지는 둘째 바퀴까지 넓혀 본다.
	for row: Array in [[8, [8, 10, 15, 17, 22], [1, 1, 3, 4, 6]], [9, [12, 19, 26], [1, 3, 4]]]:
		var opponent := _opponent(int(row[0]))
		var days: Array = row[1]
		var tiers: Array = row[2]
		for i in days.size():
			_expect(errs, _tier_of(opponent, int(days[i])) == int(tiers[i]), "[둘째 바퀴] %s %d일차의 단 %d (기대 %d)" % [opponent.display_name, int(days[i]), _tier_of(opponent, int(days[i])), int(tiers[i])])
			if i > 0:
				_expect(errs, _tier_of(opponent, int(days[i])) - _tier_of(opponent, int(days[i - 1])) <= 2, "[둘째 바퀴] %s가 %d일차에서 %d일차로 둘 넘게 뛴다" % [opponent.display_name, int(days[i - 1]), int(days[i])])
	# 마감이 있는 이야기의 상대는 그 창 안에서 단이 오르지 않는다.
	for tale in schedule.tales:
		if tale == null or tale.until_day <= 0 or tale.commission == null or tale.commission.opponent == null:
			continue
		var first := _tier_of(tale.commission.opponent, tale.from_day)
		for n in range(tale.from_day, tale.until_day + 1):
			_expect(errs, _tier_of(tale.commission.opponent, n) == first, "[마감 창] %s의 상대가 %d일차에 단이 오른다(%d → %d)" % [String(tale.id), n, first, _tier_of(tale.commission.opponent, n)])
	return _ok(errs)


## 계획 059 결정 1324: 2주차 줄. shop 쪽에 "여드레째부터는 낯익은 얼굴이 다른 부탁을 들고 온다"와 글자까지 같은 줄이 하나(계획 063).
func t197_help_line() -> String:
	var errs: Array[String] = []
	var count := 0
	for page: Dictionary in HelpBook.default_pages():
		if page["key"] != &"shop":
			continue
		for section: Dictionary in page["sections"]:
			for item: String in section["items"]:
				if item == "여드레째부터는 낯익은 얼굴이 다른 부탁을 들고 온다":
					count += 1
	_expect(errs, count == 1, "shop 쪽의 여드레째 줄 %d개 (기대 1)" % count)
	return _ok(errs)


# ================================================================ T405

## 계획 075b 결정 2050: OLD14 — 옛 14일의 세 겹(날 · 이야기 · 장 문 칸)이 지금 데이터 그대로이고, 불러온 자원은 고쳐지지 않는다.
func t405_old14() -> String:
	var errs: Array[String] = []
	var real := _real_schedule()
	var old: DaySchedule = Old14.schedule()
	_expect(errs, old.days.size() == 14 and Old14.DAY_PATHS.size() == 14, "[①] OLD14의 날 %d (기대 14)" % old.days.size())
	for i in mini(old.days.size(), 14):
		_expect(errs, old.days[i] == load(Old14.DAY_PATHS[i]), "[①] %d번째 날이 DAY_PATHS의 자원이 아님" % (i + 1))
		_expect(errs, real.days.size() > i and old.days[i] == real.days[i], "[①] %d번째 날이 실제 일정의 %d번째와 다른 객체(1~14일차를 고치면 여기서 먼저 떨어진다)" % [i + 1, i + 1])
	_expect(errs, old.loop_from == 8, "[①] OLD14의 loop_from %d (기대 8)" % old.loop_from)
	if old.days.size() == 14:
		_expect(errs, old.day_for(15) == old.days[7] and old.day_for(22) == old.days[7], "[①] 15 · 22일차가 8번째 하루가 아님")
	_expect(errs, old.tales.size() == 30 and Old14.TALE_PATHS.size() == 30, "[②] OLD14의 이야기 %d (기대 30)" % old.tales.size())
	var chapter_ids: Array[StringName] = []
	for chapter in old.chapters:
		chapter_ids.append(chapter.id)
	var tale_ids := {}
	for i in old.tales.size():
		var tale: TaleData = old.tales[i]
		if tale == null:
			errs.append("[②] %d번째 이야기가 불러지지 않음" % (i + 1))
			continue
		_expect(errs, String(tale.id) == Old14.TALE_PATHS[i].get_file().get_basename(), "[②] %d번째 이야기의 id %s가 파일 줄기와 다름" % [i + 1, String(tale.id)])
		_expect(errs, not tale_ids.has(tale.id), "[②] 이야기 id %s가 겹침" % String(tale.id))
		tale_ids[tale.id] = true
		_expect(errs, tale.chapter == &"" or chapter_ids.has(tale.chapter), "[②] %s의 장 %s가 OLD14의 장 안에 없음" % [String(tale.id), String(tale.chapter)])
	var want_ids: Array[StringName] = [&"sheath", &"hearing", &"ledger", &"scar", &"edict"]
	_expect(errs, chapter_ids == want_ids, "[③] OLD14의 장 id 차례가 다름: %s" % str(chapter_ids))
	for chapter in old.chapters:
		var gate: Dictionary = Old14.OLD_GATES.get(String(chapter.id), {})
		var got := [chapter.min_reputation, chapter.min_done, chapter.min_day, chapter.gap_days, chapter.latest_day, chapter.min_knots, chapter.requires_knots.size()]
		var want := [int(gate.get("min_reputation", -1)), int(gate.get("min_done", -1)), int(gate.get("min_day", -1)), int(gate.get("gap_days", -1)), 0, 0, 0]
		_expect(errs, got == want, "[③] %s의 문 칸 %s (기대 %s)" % [String(chapter.id), str(got), str(want)])
	var before := _loaded_gates()
	var again: DaySchedule = Old14.schedule()
	var after := _loaded_gates()
	_expect(errs, before == after, "[④] OLD14를 지은 뒤 불러온 장의 문 칸이 바뀜: %s → %s" % [str(before), str(after)])
	for i in again.chapters.size():
		_expect(errs, again.chapters[i] != load(Old14.CHAPTER_PATHS[i]), "[④] %d번째 장이 불러온 자원 그 객체다(사본이어야 한다)" % (i + 1))
	return _ok(errs)


# ================================================================ T406

## 그날 이야기 머리들의 requires_flags를 더한 깃발(더할 것이 없으면 그대로).
func _flags_with_head_requires(schedule: DaySchedule, day_number: int, flags: PackedStringArray) -> PackedStringArray:
	var out := PackedStringArray(flags)
	for c in schedule.day_for(day_number).commissions:
		if TaleLine.find(schedule.tales, c) == null:
			continue
		for flag in c.requires_flags:
			if not out.has(flag):
				out.append(flag)
	return out


## 계획 075b 결정 2051 · 2055: 15~98일차의 날 목록(꼬리 판)이 2주차 목록의 규칙을 지키고, 머리 없는 날이 이어지지 않는다.
func t406_long_schedule() -> String:
	var errs: Array[String] = []
	var schedule := _real_schedule()
	if schedule.days.size() < 98:
		errs.append("[T406] 일정의 날 %d (기대 98)" % schedule.days.size())
		return _ok(errs)
	var rules := _reputation()
	var duels := _economy().duels_per_day
	for flag_value: Array in _flag_sets(98):
		var base_flags := PackedStringArray(flag_value)
		for n in range(15, 99):
			if not _flags_stand(flag_value, n):
				continue
			_long_day_errors(errs, schedule, n, base_flags, rules, duels)
	# ⑥ 머리 없는 날: 1일차~HEADS_FILLED_END에서 머리 0인 날이 넷 이어지지 않는다.
	var run := 0
	for n in range(1, HEADS_FILLED_END + 1):
		var heads := 0
		for c in schedule.day_for(n).commissions:
			if TaleLine.find(schedule.tales, c) != null:
				heads += 1
		run = run + 1 if heads == 0 else 0
		_expect(errs, run < 4, "[⑥] %d일차까지 머리 없는 날이 넷 이어진다" % n)
	# ⑦ 마지막 주(92~98일차)에는 연계 판이 서지 않는다.
	for n in range(92, 99):
		for c in schedule.day_for(n).commissions:
			var tale := TaleLine.find(schedule.tales, c)
			_expect(errs, tale == null or String(tale.chain) == "", "[⑦] %d일차에 연계 판 %s가 선다" % [n, _stem(c)])
	return _ok(errs)


## T406 ①~⑤의 날 하나 검사(T456이 같이 부른다 — 결정 2821).
func _long_day_errors(errs: Array[String], schedule: DaySchedule, n: int, base_flags: PackedStringArray, rules: ReputationRules, duels: int) -> void:
	# 둘째 판부터의 머리는 앞 판 끝 표시가 없으면 걸러진다 — 머리가 선 줄도 함께 본다(결정 2080).
	var variants: Array[PackedStringArray] = [base_flags]
	var with_heads := _flags_with_head_requires(schedule, n, base_flags)
	if with_heads.size() != base_flags.size():
		variants.append(with_heads)
	for flags in variants:
		var filtered := schedule.day_for(n).for_flags(flags)
		var line := filtered.commissions
		var names := {}
		for c in line:
			for client in _client_names(c):
				_expect(errs, not names.has(client), "[① ] %d일차 · 플래그 %s에 %s가 둘" % [n, str(flags), client])
				names[client] = true
		for star in range(1, rules.max_stars() + 1):
			var count := ReputationRules.guest_count(line.size(), filtered.base_guests, rules.guest_change(star), duels)
			_expect(errs, count >= 3, "[②] %d일차 · 플래그 %s · 별 %d의 손님 %d (기대 3 이상)" % [n, str(flags), star, count])
		var opponents := {}
		for i in mini(3, line.size()):
			if line[i].opponent == null:
				continue
			var path := line[i].opponent.resource_path
			_expect(errs, not opponents.has(path), "[③] %d일차 · 플래그 %s의 앞 셋에 같은 상대 %s가 둘" % [n, str(flags), path])
			opponents[path] = true
		for i in range(1, line.size()):
			_expect(errs, _class_key(line[i - 1]) != _class_key(line[i]), "[④] %d일차 · 플래그 %s에서 %s와 %s가 같은 틀(%s)로 이웃한다" % [n, str(flags), _stem(line[i - 1]), _stem(line[i]), _class_key(line[i])])
		_expect(errs, filtered.base_guests <= line.size(), "[⑤] %d일차 · 플래그 %s의 기준 손님 %d가 목록 %d보다 많음" % [n, str(flags), filtered.base_guests, line.size()])


## T456: 99~105일차(tail_c 첫 주)의 갈래마다 T406 ①~⑤ + 막 문의 실제 사본 단언(결정 2821).
## T456 · T460의 몸: from_day~to_day일차의 날 목록 검사(T406 ①~⑤ 꼴 + 막 문 자리). 일정이 to_day보다 짧으면 한 줄로 끝.
func _act2_days_errors(from_day: int, to_day: int, extra_flags: PackedStringArray = PackedStringArray()) -> Array[String]:
	var errs: Array[String] = []
	var schedule := _real_schedule()
	if schedule.days.size() < to_day:
		errs.append("[T456] 일정의 날 %d (기대 518)" % schedule.days.size())
		return errs
	var rules := _reputation()
	var duels := _economy().duels_per_day
	# 막 문이 선 갈래마다 장 끝 표시 갈림 줄의 flag를 더한 갈래를 하나 더 본다(결정 2828, _flag_sets는 T192 · T406이 같이 써서 안 고침).
	var flag_lists: Array = []
	for flag_value: Array in _flag_sets(to_day):
		flag_lists.append(flag_value)
		if not flag_value.has(StoryLine.act_flag(2)):
			continue
		for slot: Dictionary in Tables.DOOR_SLOTS:
			for split_key: String in ["s2_end_split", "act3_end_split"]:
				var split_info: Dictionary = slot.get(split_key, {})
				if split_info.is_empty() or flag_value.has(String(split_info["flag"])):
					continue
				var extended: Array = flag_value.duplicate()
				extended.append(String(split_info["flag"]))
				flag_lists.append(extended)
	# extra_flags가 있으면 그 표시를 더한 갈래만 본다(바탕 갈래는 T456 · T460 · T466이 본다 — T467).
	if not extra_flags.is_empty():
		var extra_lists: Array = []
		for flag_value: Array in flag_lists:
			var with_extra: Array = flag_value.duplicate()
			for extra: String in extra_flags:
				if not with_extra.has(extra):
					with_extra.append(extra)
			extra_lists.append(with_extra)
		flag_lists = extra_lists
	for flag_value: Array in flag_lists:
		var base_flags := PackedStringArray(flag_value)
		for n in range(from_day, to_day + 1):
			if not _flags_stand(flag_value, n):
				continue
			_long_day_errors(errs, schedule, n, base_flags, rules, duels)
			errs.append_array(_act_copy_errors(schedule, n, base_flags))
	return errs


func t456_act2_tail_week() -> String:
	var errs: Array[String] = _act2_days_errors(Tables.TAIL_C_FROM, 105)
	var schedule := _real_schedule()
	if schedule.days.size() < 105:
		return _ok(errs)
	var rules := _reputation()
	var duels := _economy().duels_per_day
	# 어김 표본 ①: 같은 의뢰인이 둘인 목록을 잡는다.
	var twin_list: Array[Commission] = [load(VARIANT_DIR + "throw_bet.tres") as Commission, load(VARIANT_DIR + "throw_bet_pre_act2.tres") as Commission]
	var twin_day := _day_with_list(schedule.day_for(Tables.TAIL_C_FROM), twin_list)
	var twin_errs: Array[String] = []
	_long_day_errors(twin_errs, _schedule_with_day(schedule, Tables.TAIL_C_FROM, twin_day), Tables.TAIL_C_FROM, PackedStringArray(), rules, duels)
	_expect(errs, _has_err(twin_errs, "[① ]"), "[어김 ①] 같은 의뢰인 둘의 목록을 못 잡는다")
	# 어김 표본 ②: 막 문 before와 S2가 함께 선 목록을 잡는다.
	var both_list: Array[Commission] = [load(VARIANT_DIR + "throw_bet_pre_act2.tres") as Commission, load(VARIANT_DIR + "throw_bet_s2.tres") as Commission]
	# 거른 목록은 before를 이미 빼니(excluded) 거르지 않은 목록으로 본다.
	var both_errs := _act_line_errors(both_list, Tables.TAIL_C_FROM, PackedStringArray([StoryLine.act_flag(2)]))
	_expect(errs, not both_errs.is_empty(), "[어김 ②] 막 문 before와 S2가 함께 선 목록을 못 잡는다")
	# 어김 표본 ③ ④(결정 2828): 갈림 사본이 막 · 장 끝 표시 없이 서거나 둘 다 선 갈래에 step_base가 섬. 거르지 않은 목록으로 본다(거른 목록은 이미 빠져 표본이 안 잡힌다).
	var split_pair: Array[Commission] = [load(VARIANT_DIR + "legs_only_s2.tres") as Commission, load(VARIANT_DIR + "legs_only_s2_kept.tres") as Commission]
	var split_both := _act_line_errors(split_pair, Tables.TAIL_C_FROM, PackedStringArray([StoryLine.act_flag(1), StoryLine.act_flag(2), "story.end.circuit.kept"]))
	_expect(errs, not split_both.is_empty(), "[어김 ③] 문과 장 끝 표시가 선 갈래에 step_base가 선 목록을 못 잡는다")
	var split_alone: Array[Commission] = [load(VARIANT_DIR + "legs_only_s2_kept.tres") as Commission]
	var split_alone_errs := _act_line_errors(split_alone, Tables.TAIL_C_FROM, PackedStringArray([StoryLine.act_flag(1), StoryLine.act_flag(2)]))
	_expect(errs, not split_alone_errs.is_empty(), "[어김 ④] 장 끝 표시가 없는 갈래에 갈림 사본이 선 목록을 못 잡는다")
	return _ok(errs)


func t460_act2_link_window() -> String:
	return _ok(_act2_days_errors(106, 135))


func t466_act2_link_window_b() -> String:
	return _ok(_act2_days_errors(136, 175))


func t471_act2_link_window_c() -> String:
	return _ok(_act2_days_errors(176, 210))


func t473_act2_link_window_d() -> String:
	return _ok(_act2_days_errors(211, 240))


func t481_act2_interlude_window() -> String:
	return _ok(_act2_days_errors(241, 250))


func t654_act3_chain_window() -> String:
	var errs: Array[String] = _act2_days_errors(251, 300)
	errs.append_array(_act2_days_errors(251, 300, PackedStringArray(["story.act.3"])))
	return _ok(errs)


func t656_act3_window_b() -> String:
	var errs: Array[String] = _act2_days_errors(301, 330)
	errs.append_array(_act2_days_errors(301, 330, PackedStringArray(["story.act.3"])))
	return _ok(errs)


func t467_tail_d_first_week() -> String:
	var schedule := _real_schedule()
	if schedule.days.size() < Tables.TAIL_D_FROM + 6:
		var short_errs: Array[String] = []
		return _ok(short_errs)
	var errs: Array[String] = []
	var rules := _reputation()
	var duels := _economy().duels_per_day
	# ① zanobi_met이 선 갈래마다 T406 꼴(오르솔라의 dance_dawn이 서는 갈래는 T456 · T460 · T466이 안 본다).
	errs.append_array(_act2_days_errors(Tables.TAIL_D_FROM, Tables.TAIL_D_FROM + 6, PackedStringArray(["zanobi_met"])))
	var open_flags := PackedStringArray(["story.act.2", "zanobi_met", "knot.town_gown", "knot.relic", "knot.masterpiece", "knot.carnival", "knot.inn"])
	var closed_flags := PackedStringArray(["story.act.2", "knot.town_gown", "knot.relic", "knot.masterpiece", "knot.carnival", "knot.inn"])
	# ② 141일차(tail_d1): 문이 열리면 맨 앞이 dance_dawn, 없으면 목록에 dance_dawn이 없고 맨 앞이 bet_head.
	var day_141 := schedule.day_for(141)
	var with_door := _stems(day_141.for_flags(open_flags))
	_expect(errs, with_door.size() > 0 and with_door[0] == "dance_dawn", "[T467 ②] 141일차 zanobi_met 갈래의 맨 앞이 %s (기대 dance_dawn)" % str(with_door))
	var without_door := _stems(day_141.for_flags(closed_flags))
	_expect(errs, not without_door.has("dance_dawn"), "[T467 ②] 141일차 zanobi_met 없는 갈래에 dance_dawn이 선다")
	_expect(errs, without_door.size() > 0 and without_door[0] == "bet_head", "[T467 ②] 141일차 zanobi_met 없는 갈래의 맨 앞이 %s (기대 bet_head)" % str(without_door))
	# ③ 어김 표본: dance_dawn을 draper_apron_pre_act2 바로 앞(넷째)으로 옮기면 몸통 틀이 이웃한다.
	var moved: Array[Commission] = []
	for commission in day_141.commissions:
		moved.append(commission)
	var dawn: Commission = moved.pop_front()
	var apron_at := 0
	for i in moved.size():
		if _stem(moved[i]) == "draper_apron_pre_act2":
			apron_at = i
			break
	moved.insert(apron_at, dawn)
	var moved_errs: Array[String] = []
	_long_day_errors(moved_errs, _schedule_with_day(schedule, 141, _day_with_list(day_141, moved)), 141, open_flags, rules, duels)
	_expect(errs, _has_err(moved_errs, "[④]"), "[T467 ③] dance_dawn을 몸통 판 앞으로 옮긴 목록의 이웃한 같은 틀을 못 잡는다")
	# ④ 문이 다 열린 갈래의 보는 앞 셋: 파일마다 거른 목록이 6칸, 상대별 파일 수 ≤ 3, 06 = 2, 15 = 1(결정 2974 검산 ⑦).
	var seen_files := {}
	for k in range(1, 8):
		var tail := load("res://data/days/tail_d%d.tres" % k) as DayData
		var kept := tail.for_flags(open_flags).commissions
		if kept.size() != 6:
			errs.append("[T467 ④] tail_d%d 거른 목록 %d칸" % [k, kept.size()])
			return _ok(errs)
		var in_file := {}
		for i in 3:
			if kept[i].opponent != null:
				in_file[kept[i].opponent.resource_path.get_file().get_basename()] = true
		for opponent_name: String in in_file:
			seen_files[opponent_name] = int(seen_files.get(opponent_name, 0)) + 1
	for opponent_name: String in seen_files:
		_expect(errs, int(seen_files[opponent_name]) <= 3, "[T467 ④] %s가 보는 앞 셋에 %d개 파일에 선다 (기대 3 이하)" % [opponent_name, int(seen_files[opponent_name])])
	_expect(errs, int(seen_files.get("opponent_06", 0)) == 2, "[T467 ④] opponent_06이 %d개 파일 (기대 2)" % int(seen_files.get("opponent_06", 0)))
	_expect(errs, int(seen_files.get("opponent_15", 0)) == 1, "[T467 ④] opponent_15가 %d개 파일 (기대 1)" % int(seen_files.get("opponent_15", 0)))
	return _ok(errs)


## T487(계획 204 3268): 3막의 문이 다 열린 손의 표시.
const OPEN3 := ["story.act.2", "story.act.3", "zanobi_met", "diamante_met", "lamberto_met", "knot.town_gown", "knot.relic", "knot.masterpiece", "knot.carnival", "knot.inn"]
## OPEN3에 10장 해냄(205 3273).
const OPEN3_DRAFT := OPEN3 + ["story.end.draft.kept"]


func _without_flag(flags: PackedStringArray, flag: String) -> PackedStringArray:
	var out := PackedStringArray()
	for f in flags:
		if f != flag:
			out.append(f)
	return out


## 앞 셋의 상대 파일 이름을 정렬해 이은 글.
func _front_opponents(list: Array[Commission]) -> String:
	var names: Array[String] = []
	for i in mini(3, list.size()):
		if list[i].opponent != null:
			names.append(list[i].opponent.resource_path.get_file().get_basename())
	names.sort()
	return ",".join(PackedStringArray(names))


func _has_s3_copy(stems: PackedStringArray) -> bool:
	for stem in stems:
		if stem.contains("_s3"):
			return true
	return false


func t487_act3_tail_week() -> String:
	var errs: Array[String] = []
	var schedule := _real_schedule()
	if schedule.days.size() < Tables.TAIL_E_FROM + 6:
		return _ok(errs)
	var rules := _reputation()
	var duels := _economy().duels_per_day
	# ① 3막 전 손(늦게 여는 손은 310일차까지 이 갈래) ② 모든 갈래에 story.act.3을 더한 갈래(3263 손 표의 첫 줄 · 끝 줄)
	errs.append_array(_act2_days_errors(Tables.TAIL_E_FROM, Tables.TAIL_E_FROM + 6))
	errs.append_array(_act2_days_errors(Tables.TAIL_E_FROM, Tables.TAIL_E_FROM + 6, PackedStringArray(["story.act.3"])))
	var open3 := PackedStringArray(OPEN3)
	var day_250 := schedule.day_for(Tables.TAIL_E_FROM)
	# ③ 250일차(e5)의 실제 사본
	var stems_a := _stems(day_250.for_flags(open3))
	_expect(errs, stems_a.has("clara_mask_s3") and stems_a.has("bet_witness") and stems_a.has("throw_match_s3"), "[T487 ③ 가] 250일차 OPEN3의 목록 %s에 clara_mask_s3 · bet_witness · throw_match_s3가 없다" % str(stems_a))
	_expect(errs, not stems_a.has("clara_mask_s2") and not stems_a.has("throw_match_s2"), "[T487 ③ 가] 250일차 OPEN3의 목록 %s에 S2 사본이 선다" % str(stems_a))
	var stems_b := _stems(day_250.for_flags(_without_flag(open3, "knot.inn")))
	_expect(errs, stems_b.has("clara_mask_s3") and not stems_b.has("clara_mask") and not stems_b.has("clara_mask_s1_kept") and not stems_b.has("clara_mask_s1_failed"), "[T487 ③ 나] knot.inn 없는 3막 손의 목록 %s이 clara_mask_s3 하나가 아니다" % str(stems_b))
	var stems_c := _stems(day_250.for_flags(_without_flag(open3, "knot.carnival")))
	_expect(errs, stems_c.has("milliner_hold_s3_pre_mask") and not stems_c.has("clara_mask_s3"), "[T487 ③ 다] knot.carnival 없는 3막 손의 목록 %s이 milliner_hold_s3_pre_mask가 아니다" % str(stems_c))
	var stems_d := _stems(day_250.for_flags(_without_flag(open3, "story.act.3")))
	_expect(errs, stems_d.has("clara_mask_s2") and stems_d.has("throw_match_s2") and not _has_s3_copy(stems_d), "[T487 ③ 라] story.act.3 없는 손의 목록 %s이 S2 사본이 아니거나 S3 사본이 선다" % str(stems_d))
	var cut_lamberto := day_250.for_flags(_without_flag(open3, "lamberto_met"))
	_expect(errs, not _stems(cut_lamberto).has("bet_witness") and cut_lamberto.commissions.size() == 5, "[T487 ③ 마] lamberto_met 없는 손의 목록 %s이 5칸 · bet_witness 0이 아니다" % str(_stems(cut_lamberto)))
	var only3 := PackedStringArray(["story.act.3"])
	var stems_e := _stems(day_250.for_flags(only3))
	_expect(errs, stems_e.has("throw_match_pre_act2") and stems_e.has("milliner_hold_pre_mask"), "[T487 ③ 바] story.act.3만 선 손의 목록 %s에 before가 없다" % str(stems_e))
	_expect(errs, not stems_e.has("throw_match_s3") and not stems_e.has("throw_match_s2") and not stems_e.has("milliner_hold_s3_pre_mask") and not stems_e.has("clara_mask_s3"), "[T487 ③ 바] story.act.3만 선 손의 목록 %s에 사본이 선다" % str(stems_e))
	var only3_errs: Array[String] = []
	_long_day_errors(only3_errs, schedule, Tables.TAIL_E_FROM, only3, rules, duels)
	_expect(errs, not _has_err(only3_errs, "[① ]"), "[T487 ③ 바] story.act.3만 선 손의 250일차에 같은 의뢰인이 둘: %s" % str(only3_errs))
	# ④ 251일차(e6): diamante_met이 있으면 draper_proxy가 다섯째
	var day_251 := schedule.day_for(Tables.TAIL_E_FROM + 1)
	var stems_f := _stems(day_251.for_flags(open3))
	_expect(errs, stems_f.size() > 4 and stems_f[4] == "draper_proxy", "[T487 ④] 251일차 OPEN3의 다섯째가 draper_proxy가 아니다: %s" % str(stems_f))
	var cut_diamante := day_251.for_flags(_without_flag(open3, "diamante_met"))
	var stems_g := _stems(cut_diamante)
	_expect(errs, not stems_g.has("draper_proxy") and stems_g.size() == 5, "[T487 ④] diamante_met 없는 251일차의 목록 %s이 5칸 · draper_proxy 0이 아니다" % str(stems_g))
	_expect(errs, stems_g.size() == 5 and ["usurer_exam", "usurer_exam_s3", "first_blood_usurer_s2_pre_exam", "first_blood_usurer_s3_pre_exam", "first_blood_usurer_pre_exam", "first_blood_usurer_s2"].has(stems_g[3]) and stems_g[4] == "throw_match_s3", "[T487 ④] diamante_met 없는 251일차의 넷째 · 다섯째가 VX 묶음 · TM 묶음이 아니다: %s" % str(stems_g))
	# ⑤ 어김 표본
	var moved: Array[Commission] = []
	var proxy: Commission = null
	for c in day_251.commissions:
		if _stem(c) == "draper_proxy":
			proxy = c
		else:
			moved.append(c)
	var legs_at := -1
	for i in moved.size():
		if _stem(moved[i]).begins_with("legs_only"):
			legs_at = i
	if proxy == null or legs_at < 0:
		errs.append("[T487 ⑤ ㄱ] e6에 draper_proxy 또는 legs_only가 없다")
	else:
		moved.insert(legs_at + 1, proxy)
		var moved_errs: Array[String] = []
		_long_day_errors(moved_errs, _schedule_with_day(schedule, Tables.TAIL_E_FROM + 1, _day_with_list(day_251, moved)), Tables.TAIL_E_FROM + 1, open3, rules, duels)
		_expect(errs, _has_err(moved_errs, "[④]"), "[T487 ⑤ ㄱ] draper_proxy를 다리 판 바로 뒤로 옮긴 목록의 이웃한 같은 틀을 못 잡는다")
	var loose_s2: Array[Commission] = []
	var loose_s3: Array[Commission] = []
	for c in day_250.commissions:
		if _stem(c) == "clara_mask_s2":
			var loose := c.duplicate() as Commission
			loose.set_path_cache(c.resource_path)
			loose.excluded_flags = PackedStringArray()
			loose_s2.append(loose)
		else:
			loose_s2.append(c)
		if _stem(c) == "throw_match_s3":
			var narrow := c.duplicate() as Commission
			narrow.set_path_cache(c.resource_path)
			narrow.requires_flags = PackedStringArray(["story.act.3"])
			loose_s3.append(narrow)
		else:
			loose_s3.append(c)
	var loose_day := _day_with_list(day_250, loose_s2)
	var loose_errs := _act_line_errors(loose_day.for_flags(open3).commissions, Tables.TAIL_E_FROM, open3)
	_expect(errs, not loose_errs.is_empty(), "[T487 ⑤ ㄴ] excluded story.act.3이 없는 clara_mask_s2가 3막 손에게 서는 목록을 못 잡는다")
	var narrow_errs: Array[String] = []
	_long_day_errors(narrow_errs, _schedule_with_day(schedule, Tables.TAIL_E_FROM, _day_with_list(day_250, loose_s3)), Tables.TAIL_E_FROM, only3, rules, duels)
	_expect(errs, _has_err(narrow_errs, "[① ]"), "[T487 ⑤ ㄷ] requires가 story.act.3뿐인 throw_match_s3가 이네스 둘을 만드는 목록을 못 잡는다")
	# ⑥ 문이 다 열린 3막 갈래: 파일마다 6칸, 보는 앞 셋의 상대가 story.act.3을 뺀 tail_dK의 앞 셋과 같다
	var open2 := _without_flag(open3, "story.act.3")
	for k in range(1, TAIL_COUNT + 1):
		var tail_e := load("res://data/days/tail_e%d.tres" % k) as DayData
		var tail_d := load("res://data/days/tail_d%d.tres" % k) as DayData
		var kept_e := tail_e.for_flags(open3).commissions
		_expect(errs, kept_e.size() == 6, "[T487 ⑥] tail_e%d의 OPEN3 거른 목록 %d칸 (기대 6)" % [k, kept_e.size()])
		_expect(errs, _front_opponents(kept_e) == _front_opponents(tail_d.for_flags(open2).commissions), "[T487 ⑥] tail_e%d의 앞 셋 상대 %s가 tail_d%d의 %s와 다르다" % [k, _front_opponents(kept_e), k, _front_opponents(tail_d.for_flags(open2).commissions)])
	return _ok(errs)


## T488(계획 205 3277): A · L · V · VX 줄의 3막 사본 · 오르솔라의 갈림(story.end.draft.kept) · 어김 표본.
func t488_act3_s3_second() -> String:
	var errs: Array[String] = []
	var schedule := _real_schedule()
	if schedule.days.size() < Tables.TAIL_E_FROM + 6:
		return _ok(errs)
	var rules := _reputation()
	var duels := _economy().duels_per_day
	var open3 := PackedStringArray(OPEN3)
	var open3_draft := PackedStringArray(OPEN3_DRAFT)
	# ① 256일차(e4): 앞 셋이 A · L · V
	var day_256 := schedule.day_for(Tables.TAIL_E_FROM + 6)
	var front := _stems(day_256.for_flags(open3))
	_expect(errs, front.size() >= 3 and front[0] == "draper_apron_s3" and front[1] == "legs_only_s3" and front[2] == "first_blood_usurer_s3", "[T488 ①] 256일차 OPEN3의 앞 셋이 S3 사본이 아니다: %s" % str(front))
	var front_draft := _stems(day_256.for_flags(open3_draft))
	_expect(errs, front_draft.size() >= 3 and front_draft[1] == "legs_only_s3_kept", "[T488 ①] 256일차 OPEN3 + draft.kept의 둘째가 legs_only_s3_kept가 아니다: %s" % str(front_draft))
	var open2 := _without_flag(open3, "story.act.3")
	var front_s2 := _stems(day_256.for_flags(open2))
	_expect(errs, front_s2.size() >= 3 and front_s2[0] == "draper_apron_s2" and front_s2[1] == "legs_only_s2" and front_s2[2] == "first_blood_usurer_s2", "[T488 ①] 256일차 3막 문 없는 손의 앞 셋이 S2 사본이 아니다: %s" % str(front_s2))
	var open2_circuit := PackedStringArray(open2)
	open2_circuit.append("story.end.circuit.kept")
	var front_s2_kept := _stems(day_256.for_flags(open2_circuit))
	_expect(errs, front_s2_kept.size() >= 2 and front_s2_kept[1] == "legs_only_s2_kept", "[T488 ①] 256일차 3막 문 없는 손 + circuit.kept의 둘째가 legs_only_s2_kept가 아니다: %s" % str(front_s2_kept))
	var open3_circuit := PackedStringArray(open3)
	open3_circuit.append("story.end.circuit.kept")
	var front_3_kept := _stems(day_256.for_flags(open3_circuit))
	_expect(errs, front_3_kept.size() >= 2 and front_3_kept[1] == "legs_only_s3", "[T488 ①] 256일차 3막 손 + circuit.kept의 둘째가 legs_only_s3가 아니다: %s" % str(front_3_kept))
	# ② 251일차(e6): 넷째 VX 자리
	var day_251 := schedule.day_for(Tables.TAIL_E_FROM + 1)
	var stems_251 := _stems(day_251.for_flags(open3))
	_expect(errs, stems_251.size() > 3 and stems_251[3] == "usurer_exam_s3" and stems_251[1] == "legs_only_s3", "[T488 ②] 251일차 OPEN3의 둘째 · 넷째가 legs_only_s3 · usurer_exam_s3가 아니다: %s" % str(stems_251))
	var stems_251_no_exam := _stems(day_251.for_flags(_without_flag(open3, "knot.masterpiece")))
	_expect(errs, stems_251_no_exam.size() > 3 and stems_251_no_exam[3] == "first_blood_usurer_s3_pre_exam", "[T488 ②] knot.masterpiece 없는 251일차의 넷째가 first_blood_usurer_s3_pre_exam이 아니다: %s" % str(stems_251_no_exam))
	# ③ 252일차(e7): 둘째 VX · 다섯째 A
	var day_252 := schedule.day_for(Tables.TAIL_E_FROM + 2)
	var stems_252 := _stems(day_252.for_flags(open3))
	_expect(errs, stems_252.size() > 4 and stems_252[1] == "usurer_exam_s3" and stems_252[4] == "draper_apron_s3", "[T488 ③] 252일차 OPEN3의 둘째 · 다섯째가 usurer_exam_s3 · draper_apron_s3가 아니다: %s" % str(stems_252))
	var only3 := PackedStringArray(["story.act.3"])
	var stems_252_only3 := _stems(day_252.for_flags(only3))
	_expect(errs, stems_252_only3.size() > 4 and stems_252_only3[1] == "first_blood_usurer_pre_exam" and stems_252_only3[4] == "draper_apron_pre_act2", "[T488 ③] story.act.3만 선 252일차의 둘째 · 다섯째가 before가 아니다: %s" % str(stems_252_only3))
	var only3_errs: Array[String] = []
	_long_day_errors(only3_errs, schedule, Tables.TAIL_E_FROM + 2, only3, rules, duels)
	_expect(errs, not _has_err(only3_errs, "[① ]"), "[T488 ③] story.act.3만 선 252일차에 같은 의뢰인이 둘: %s" % str(only3_errs))
	# ④ 갈림 표시를 더한 갈래의 날 검사
	errs.append_array(_act2_days_errors(Tables.TAIL_E_FROM, Tables.TAIL_E_FROM + 6, PackedStringArray(["story.act.3", "story.end.draft.kept"])))
	# ⑤ 어김 표본
	var day_254 := schedule.day_for(Tables.TAIL_E_FROM + 4)
	var loose_legs: Array[Commission] = []
	var legs_swapped := false
	for c in day_254.commissions:
		if _stem(c) == "legs_only_s3":
			var loose := c.duplicate() as Commission
			loose.set_path_cache(c.resource_path)
			loose.excluded_flags = PackedStringArray()
			loose_legs.append(loose)
			legs_swapped = true
		else:
			loose_legs.append(c)
	if not legs_swapped:
		errs.append("[T488 ⑤ ㄱ] 254일차(e2)에 legs_only_s3가 없다")
	else:
		var loose_day := _day_with_list(day_254, loose_legs)
		var loose_errs := _act3_line_errors(loose_day.for_flags(open3_draft).commissions, Tables.TAIL_E_FROM + 4, open3_draft)
		_expect(errs, not loose_errs.is_empty(), "[T488 ⑤ ㄱ] excluded가 빈 legs_only_s3가 갈림 사본과 함께 서는 목록을 못 잡는다")
	var loose_exam: Array[Commission] = []
	var exam_swapped := false
	for c in day_251.commissions:
		if _stem(c) == "usurer_exam":
			var loose_base := c.duplicate() as Commission
			loose_base.set_path_cache(c.resource_path)
			loose_base.excluded_flags = PackedStringArray()
			loose_exam.append(loose_base)
			exam_swapped = true
		else:
			loose_exam.append(c)
	if not exam_swapped:
		errs.append("[T488 ⑤ ㄴ] 251일차(e6)에 usurer_exam이 없다")
	else:
		var loose_exam_day := _day_with_list(day_251, loose_exam)
		var exam_errs := _act3_line_errors(loose_exam_day.for_flags(open3).commissions, Tables.TAIL_E_FROM + 1, open3)
		_expect(errs, not exam_errs.is_empty(), "[T488 ⑤ ㄴ] excluded가 빈 usurer_exam이 3막 손에게 서는 목록을 못 잡는다")
	return _ok(errs)


## 막 문 자리: story.act.2가 없는 갈래의 목록에 step_base 0, 있는 갈래의 목록에 before 0.
func _act_copy_errors(schedule: DaySchedule, n: int, flags: PackedStringArray) -> Array[String]:
	return _act_line_errors(schedule.day_for(n).for_flags(flags).commissions, n, flags)


func _act_line_errors(line: Array[Commission], n: int, flags: PackedStringArray) -> Array[String]:
	var errs: Array[String] = []
	for slot: Dictionary in Tables.DOOR_SLOTS:
		var gate := String(slot["gate"])
		if not gate.begins_with(StoryLine.ACT_PREFIX):
			continue
		for c in line:
			var path := c.resource_path
			var split_info: Dictionary = slot.get("s2_end_split", {})
			var both_stand := flags.has(gate) and (split_info.is_empty() or flags.has(String(split_info["flag"])))
			if flags.has(gate):
				_expect(errs, path != String(slot["before"]), "[T456] %d일차 · 플래그 %s에 문이 섰는데 before %s가 선다" % [n, str(flags), path.get_file()])
			else:
				_expect(errs, path != String(slot["step_base"]), "[T456] %d일차 · 플래그 %s에 문이 없는데 %s가 선다" % [n, str(flags), path.get_file()])
			# 갈림 줄(결정 2827): 문과 장 끝 표시가 둘 다 서면 step_base가 0, 둘 중 하나라도 없으면 갈림 사본이 0.
			if not split_info.is_empty():
				if both_stand:
					_expect(errs, path != String(slot["step_base"]), "[T456] %d일차 · 플래그 %s에 문과 장 끝 표시가 섰는데 %s가 선다" % [n, str(flags), path.get_file()])
				else:
					_expect(errs, path != String(split_info["path"]), "[T456] %d일차 · 플래그 %s에 문이나 장 끝 표시가 없는데 %s가 선다" % [n, str(flags), path.get_file()])
	errs.append_array(_act3_line_errors(line, n, flags))
	return errs


## 3막 문 자리(3263 · 3268): act3_copy가 있는 줄은 문의 종류와 상관없이 본다(CM 줄의 문은 knot.carnival).
func _act3_line_errors(line: Array[Commission], n: int, flags: PackedStringArray) -> Array[String]:
	var errs: Array[String] = []
	for slot: Dictionary in Tables.DOOR_SLOTS:
		if not slot.has("act3_copy"):
			continue
		var act3_stands := flags.has(String(slot["act3_gate"]))
		var copy_path := String(slot["act3_copy"])
		var alt_path := String(slot.get("act3_alt", ""))
		var split_def: Dictionary = slot.get("act3_end_split", {})
		var split_path := String(split_def.get("path", ""))
		var gated: Array[String] = _act3_gated_paths(slot)
		var copy_in := false
		var alt_in := false
		var split_in := false
		var before_in := false
		for c in line:
			var path := c.resource_path
			if path == copy_path:
				copy_in = true
			if split_path != "" and path == split_path:
				split_in = true
			if alt_path != "" and path == alt_path:
				alt_in = true
			if path == String(slot["before"]):
				before_in = true
			if act3_stands:
				_expect(errs, not gated.has(path), "[T487] %d일차 · 플래그 %s에 3막 문이 섰는데 %s가 선다" % [n, str(flags), path.get_file()])
		if not act3_stands:
			_expect(errs, not copy_in and not alt_in, "[T487] %d일차 · 플래그 %s에 3막 문이 없는데 3막 사본 %s가 선다" % [n, str(flags), copy_path.get_file()])
		if split_path != "":
			var split_flag_stands := flags.has(String(split_def["flag"]))
			if not act3_stands:
				_expect(errs, not split_in, "[T487] %d일차 · 플래그 %s에 3막 문이 없는데 갈림 사본 %s가 선다" % [n, str(flags), split_path.get_file()])
			elif split_flag_stands:
				_expect(errs, not copy_in, "[T487] %d일차 · 플래그 %s에 갈림 표시가 섰는데 %s가 선다" % [n, str(flags), copy_path.get_file()])
			else:
				_expect(errs, not split_in, "[T487] %d일차 · 플래그 %s에 갈림 표시가 없는데 갈림 사본 %s가 선다" % [n, str(flags), split_path.get_file()])
			_expect(errs, not (copy_in and split_in), "[T487] %d일차 · 플래그 %s에 %s와 %s가 함께 선다" % [n, str(flags), copy_path.get_file(), split_path.get_file()])
			_expect(errs, not (before_in and split_in), "[T487] %d일차 · 플래그 %s에 before %s와 갈림 사본이 함께 선다" % [n, str(flags), String(slot["before"]).get_file()])
		_expect(errs, not (copy_in and alt_in), "[T487] %d일차 · 플래그 %s에 %s와 %s가 함께 선다" % [n, str(flags), copy_path.get_file(), alt_path.get_file()])
		_expect(errs, not (before_in and copy_in), "[T487] %d일차 · 플래그 %s에 before %s와 3막 사본이 함께 선다" % [n, str(flags), String(slot["before"]).get_file()])
		_expect(errs, not (before_in and alt_in), "[T487] %d일차 · 플래그 %s에 before %s와 3막 문 없는 사본이 함께 선다" % [n, str(flags), String(slot["before"]).get_file()])
	return errs


## 3막 문이 선 손에게 서면 안 되는 판: step_base · (S0면) kept · failed · act_copy · late_copy · s2_end_split 사본(3263 거르기의 규칙).
func _act3_gated_paths(slot: Dictionary) -> Array[String]:
	var out: Array[String] = [String(slot["step_base"])]
	for step: Dictionary in Tables.RECURRING_STEPS:
		if String(step["base"]) != String(slot["step_base"]):
			continue
		for key in ["kept", "failed"]:
			if String(step.get(key, "")) != "":
				out.append(String(step[key]))
	for key in ["act_copy", "late_copy"]:
		if slot.has(key):
			out.append(String(slot[key]))
	var split_info: Dictionary = slot.get("s2_end_split", {})
	if not split_info.is_empty():
		out.append(String(split_info["path"]))
	return out


# ================================================================ T409

func _tails(prefix: String = "tail_") -> Array[DayData]:
	var out: Array[DayData] = []
	for k in range(1, TAIL_COUNT + 1):
		out.append(load("res://data/days/%s%d.tres" % [prefix, k]) as DayData)
	return out


func _has_err(errs: Array[String], tag: String) -> bool:
	for e in errs:
		if e.contains(tag):
			return true
	return false


func _first_three_throw(line: Array[Commission]) -> bool:
	for i in mini(3, line.size()):
		for condition in line[i].conditions:
			if condition is ThrowUndetectedCondition:
				return true
	return false


## 사본의 날 하나만 바꾼 일정(불러온 일정은 고치지 않는다).
func _schedule_with_day(schedule: DaySchedule, day_number: int, day: DayData) -> DaySchedule:
	var copy := schedule.duplicate() as DaySchedule
	var days: Array[DayData] = schedule.days.duplicate()
	days[days.find(schedule.day_for(day_number))] = day
	copy.days = days
	return copy


func _day_with_list(base: DayData, list: Array[Commission]) -> DayData:
	var day := base.duplicate() as DayData
	day.commissions = list
	return day


## 계획 076b 결정 2091 · 2092: 실제와 사본을 같은 함수로 본다.
func _tail_breadth_errors(schedule: DaySchedule, tails: Array[DayData], new_faces: Dictionary = Tables.NEW_FACES, first_day: int = 15, last_day: int = 98) -> Array[String]:
	var errs: Array[String] = []
	if tails.size() != TAIL_COUNT:
		errs.append("[T409 ①] 꼬리 판 %d (기대 %d)" % [tails.size(), TAIL_COUNT])
		return errs
	var first_set := ""
	for k in tails.size():
		var tail := tails[k]
		var folded := _folded_copies(tail.commissions)
		_expect(errs, folded.size() == 6, "[T409 ①] 꼬리 판 %d의 의뢰 %d (기대 6, 되풀이 사본은 S0 하나로 센다)" % [k + 1, folded.size()])
		var names: Array[String] = []
		for c in folded:
			names.append_array(_client_names(c))
		var seen := {}
		for client in names:
			_expect(errs, not seen.has(client), "[T409 ①] 꼬리 판 %d에 의뢰인 %s가 둘" % [k + 1, client])
			seen[client] = true
		names.sort()
		var joined := ",".join(PackedStringArray(names))
		if k == 0:
			first_set = joined
		else:
			_expect(errs, joined == first_set, "[T409 ①] 꼬리 판 %d의 의뢰인 집합이 꼬리 판 1과 다르다" % (k + 1))
		var outside := false
		for i in mini(3, tail.commissions.size()):
			var opponent := tail.commissions[i].opponent
			if opponent != null and not BASE_FACES.has(opponent.resource_path.get_file().get_basename()):
				outside = true
		_expect(errs, outside, "[T409 ③] 꼬리 판 %d의 앞 셋이 01 · 02 · 03뿐이다" % (k + 1))
	for stem in RECURRING_WIDE:
		var count := 0
		for tail in tails:
			if _wide_stems(tail).has(stem):
				count += 1
		_expect(errs, count >= 2, "[T409 ②] %s가 꼬리 판 %d에만 선다 (기대 둘 이상)" % [stem, count])
	for n in range(first_day, last_day + 1):
		var day := schedule.day_for(n)
		var heads: Array[Commission] = []
		var rest: Array[Commission] = []
		for c in day.commissions:
			if TaleLine.find(schedule.tales, c) != null:
				heads.append(c)
			else:
				rest.append(c)
		for c in rest:
			if c.opponent != null:
				var face := c.opponent.resource_path.get_file().get_basename()
				# 새 얼굴(NEW_FACES, 결정 2267)의 되풀이 판은 문을 요구하고, 끝 단은 그 묶음의 done_from_day부터 본다.
				if new_faces.has(face):
					var gate := String((new_faces[face] as Dictionary).get("gate", ""))
					_expect(errs, c.requires_flags.has(gate), "[T409 ④] %d일차의 %s가 문 %s를 요구하지 않는다" % [n, _stem(c), gate])
					if n < _step_start(c):
						continue
				# 사본(kept · failed)은 done 표시를 요구하므로 done_from_day 전에는 어느 손에도 서지 않는다(결정 2540).
				var copy_step := _step_of(c)
				if not copy_step.is_empty() and c.resource_path != String(copy_step["base"]) and n < int(copy_step["done_from_day"]):
					continue
				# 늦은 단(LATE_TIERS)은 끝 단에서 뺀다 — 그 단이 서기 전 날은 한 단 아래도 끝 단이다. 늦은 단이 둘이면 둘을 뺀다(결정 2925).
				var last_tier := _tier_of(c.opponent, 999)
				for late_id: String in Tables.LATE_TIERS:
					if String(Tables.LATE_TIERS[late_id].get("opponent", late_id)) == face:
						last_tier -= 1
				_expect(errs, _tier_of(c.opponent, n) >= last_tier, "[T409 ④] %d일차의 %s가 끝 단이 아니다(%d단)" % [n, _stem(c), _tier_of(c.opponent, n)])
		var tail_k := (n - 15) % 7
		if day.resource_path != tails[tail_k].resource_path:
			var head_clients := {}
			var expected := PackedStringArray()
			for h in heads:
				expected.append(_stem(h))
				for client in _client_names(h):
					head_clients[client] = true
			for c in tails[tail_k].commissions:
				# 문 · 표시를 요구하는 판은 되풀이 묶음에 든 것만, 그 묶음의 done_from_day 이상인 날에 선다(결정 2267).
				if not c.requires_flags.is_empty():
					var step := _step_of(c)
					var door_slot := _door_slot_of(c)
					if not door_slot.is_empty() and (step.is_empty() or c.resource_path == String(step["base"])):
						# 일정 밖 판(DOOR_SLOTS의 step_base, 결정 2560)과 되풀이 묶음에 든 문 자리 S0(120d2 3161)은 그 문을 남기는 이야기의 from_day + 1부터 선다.
						if n < _door_day(_door_gate_of(c, door_slot)):
							continue
					elif step.is_empty() or int(step["done_from_day"]) < 0 or n < int(step["done_from_day"]):
						continue
				var shares := false
				for client in _client_names(c):
					shares = shares or head_clients.has(client)
				if not shares:
					expected.append(_stem(c))
			_expect(errs, _stems(day) == expected, "[T409 ⑤] %d일차의 목록 %s (기대 %s)" % [n, str(_stems(day)), str(expected)])
		_expect(errs, not _first_three_throw(day.commissions), "[T409 ⑥] %d일차 목록의 앞 셋에 져 주기가 있다" % n)
		_expect(errs, not _first_three_throw(rest), "[T409 ⑥] %d일차 머리를 뺀 줄의 앞 셋에 져 주기가 있다" % n)
	return errs


## c가 step_base인 문 자리 줄(없으면 빈 사전). RECURRING_STEPS에 든 step_base는 _step_of가 먼저 잡는다.
func _door_slot_of(c: Commission) -> Dictionary:
	for slot: Dictionary in Tables.DOOR_SLOTS:
		if String(slot["step_base"]) == c.resource_path:
			return slot
		# 계획 106 — 갈림 사본도 문 자리의 판이다(같은 줄의 step_base와 같은 날에 선다)
		if slot.has("s2_end_split") and String(slot["s2_end_split"]["path"]) == c.resource_path:
			return slot
		# 결정 2942 · 2943 — 막 사본 · 늦은 사본도 문 자리의 판이다(제 문이 서는 날부터).
		if slot.has("act_copy") and String(slot["act_copy"]) == c.resource_path:
			return slot
		if slot.has("late_copy") and String(slot["late_copy"]) == c.resource_path:
			return slot
		# 3263 — 3막 사본 둘도 그 줄의 판이다(act3_gate가 서는 날부터).
		if slot.has("act3_copy") and String(slot["act3_copy"]) == c.resource_path:
			return slot
		if slot.has("act3_alt") and String(slot["act3_alt"]) == c.resource_path:
			return slot
		if slot.has("act3_end_split") and String(slot["act3_end_split"]["path"]) == c.resource_path:
			return slot
	return {}


## 문 자리의 판 c가 서려면 필요한 문: 막 사본은 act_gate, 늦은 사본은 late_gate, 나머지는 gate.
func _door_gate_of(c: Commission, slot: Dictionary) -> String:
	if slot.has("act_copy") and String(slot["act_copy"]) == c.resource_path:
		return String(slot["act_gate"])
	if slot.has("late_copy") and String(slot["late_copy"]) == c.resource_path:
		return String(slot["late_gate"])
	if slot.has("act3_copy") and (String(slot["act3_copy"]) == c.resource_path or String(slot.get("act3_alt", "")) == c.resource_path):
		return String(slot["act3_gate"])
	if slot.has("act3_end_split") and String(slot["act3_end_split"]["path"]) == c.resource_path:
		return String(slot["act3_gate"])
	return String(slot["gate"])


## c가 든 되풀이 묶음(S0 · kept · failed). 없으면 빈 사전.
func _step_of(c: Commission) -> Dictionary:
	for step: Dictionary in Tables.RECURRING_STEPS:
		if [String(step["base"]), String(step["kept"]), String(step["failed"])].has(c.resource_path):
			return step
	return {}


## T409 ④가 끝 단을 보기 시작하는 날: 묶음에 든 판은 done_from_day(−1이면 15), 아니면 15. 문 자리 S0은 문이 서는 날부터(120d2 3161).
func _step_start(c: Commission) -> int:
	var step := _step_of(c)
	if step.is_empty():
		return 15
	var slot := _door_slot_of(c)
	if not slot.is_empty() and c.resource_path == String(step["base"]):
		return maxi(15, _door_day(String(slot["gate"])))
	return maxi(15, int(step["done_from_day"]))


## 꼬리 판의 이름들 — 문 자리의 before는 같은 판의 same_as 이름으로 센다(결정 2273).
func _wide_stems(data: DayData) -> PackedStringArray:
	var out := PackedStringArray()
	for stem in _stems(data):
		var mapped := String(stem)
		for slot: Dictionary in Tables.DOOR_SLOTS:
			if String(slot["before"]).get_file().get_basename() == mapped:
				mapped = String(slot["same_as"]).get_file().get_basename()
		out.append(mapped)
	return out


## 되풀이 사본(kept · failed)을 뺀 목록 — 사본은 제 S0의 자리를 잇는다(결정 2242).
func _folded_copies(list: Array[Commission]) -> Array[Commission]:
	var copies := {}
	for step: Dictionary in Tables.RECURRING_STEPS:
		copies[String(step["kept"])] = true
		copies[String(step["failed"])] = true
	# 문 자리(결정 2271): before가 같은 목록에 있으면 S0은 그 자리를 잇는 것이라 접는다.
	for slot: Dictionary in Tables.DOOR_SLOTS:
		for c in list:
			if c.resource_path == String(slot["before"]):
				copies[String(slot["step_base"])] = true
				if slot.has("s2_end_split"):
					copies[String(slot["s2_end_split"]["path"])] = true
				if slot.has("act_copy"):
					copies[String(slot["act_copy"])] = true
				if slot.has("late_copy"):
					copies[String(slot["late_copy"])] = true
				if slot.has("act3_copy"):
					copies[String(slot["act3_copy"])] = true
				if slot.has("act3_alt"):
					copies[String(slot["act3_alt"])] = true
				if slot.has("act3_end_split"):
					copies[String(slot["act3_end_split"]["path"])] = true
	var out: Array[Commission] = []
	for c in list:
		if not copies.has(c.resource_path):
			out.append(c)
	return out


func t409_tail_breadth() -> String:
	var schedule := _real_schedule()
	var tails := _tails()
	var tails_b := _tails("tail_b")
	var head_last := Tables.TAIL_B_FROM - 1
	# 두 세트(결정 2563): tail_1~7은 15~TAIL_B_FROM-1일차, tail_b1~7은 TAIL_B_FROM~98일차.
	var errs := _tail_breadth_errors(schedule, tails, Tables.NEW_FACES, 15, head_last)
	errs.append_array(_tail_breadth_errors(schedule, tails_b, Tables.NEW_FACES, Tables.TAIL_B_FROM, 98))
	# 셋째 세트(결정 2816): tail_c1~7은 TAIL_C_FROM~105일차.
	var tails_c := _tails("tail_c")
	errs.append_array(_tail_breadth_errors(schedule, tails_c, Tables.NEW_FACES, Tables.TAIL_C_FROM, Tables.TAIL_C_FROM + 6))
	errs.append_array(_tail_breadth_errors(schedule, tails_c, Tables.NEW_FACES, 106, 135))
	errs.append_array(_tail_breadth_errors(schedule, tails_c, Tables.NEW_FACES, 136, Tables.TAIL_D_FROM - 1))
	# 넷째 세트(2973): tail_d1~7은 TAIL_D_FROM~TAIL_E_FROM-1일차(3270 — 246 · 248일차 머리 날까지), 다섯째 세트(3262): tail_e1~7은 TAIL_E_FROM~518일차.
	var tails_d := _tails("tail_d")
	var tails_e := _tails("tail_e")
	errs.append_array(_tail_breadth_errors(schedule, tails_d, Tables.NEW_FACES, Tables.TAIL_D_FROM, Tables.TAIL_E_FROM - 1))
	errs.append_array(_tail_breadth_errors(schedule, tails_e, Tables.NEW_FACES, Tables.TAIL_E_FROM, 518))
	for set_info: Array in [[tails, 15, head_last], [tails_b, Tables.TAIL_B_FROM, 98], [tails_c, Tables.TAIL_C_FROM, Tables.TAIL_C_FROM + 6], [tails_c, 106, 135], [tails_c, 136, Tables.TAIL_D_FROM - 1], [tails_d, Tables.TAIL_D_FROM, Tables.TAIL_E_FROM - 1], [tails_e, Tables.TAIL_E_FROM, 518]]:
		var faces := {}
		var stands := {}
		for n in range(int(set_info[1]), int(set_info[2]) + 1):
			var line := schedule.day_for(n).commissions
			for i in mini(3, line.size()):
				if line[i].opponent != null:
					var face := line[i].opponent.resource_path.get_file().get_basename()
					faces[face] = int(faces.get(face, 0)) + 1
		for stem in RECURRING_WIDE:
			var count := 0
			for tail in set_info[0]:
				if _wide_stems(tail).has(stem):
					count += 1
			stands[stem] = count
		print("  INFO T409 새 판이 선 꼬리 판 수 %s · %d~%d일차 앞 셋의 상대별 수 %s" % [str(stands), int(set_info[1]), int(set_info[2]), str(faces)])
	# 어김 단언(사본): 앞 셋 01 · 01 · 02 → ③, 같은 의뢰인 둘 → ①, 머리 날의 꼬리 순서 → ⑤, 앞 셋의 져 주기 → ⑥.
	var first_blood := load("res://data/commissions/first_blood.tres") as Commission
	var throw_match := load("res://data/commissions/throw_match.tres") as Commission
	var legs_only := load("res://data/commissions/variants/legs_only.tres") as Commission
	var throw_bet := load("res://data/commissions/variants/throw_bet.tres") as Commission
	var bad_faces: Array[DayData] = tails.duplicate()
	var faces_list: Array[Commission] = tails[0].commissions.duplicate()
	faces_list[0] = first_blood
	faces_list[1] = throw_match
	faces_list[2] = legs_only
	bad_faces[0] = _day_with_list(tails[0], faces_list)
	_expect(errs, _has_err(_tail_breadth_errors(schedule, bad_faces, Tables.NEW_FACES, 15, head_last), "[T409 ③]"), "[어김 ③] 앞 셋 01 · 01 · 02를 못 잡는다")
	var bad_twin: Array[DayData] = tails.duplicate()
	var twin_list: Array[Commission] = tails[1].commissions.duplicate()
	twin_list[1] = twin_list[0]
	bad_twin[1] = _day_with_list(tails[1], twin_list)
	_expect(errs, _has_err(_tail_breadth_errors(schedule, bad_twin, Tables.NEW_FACES, 15, head_last), "[T409 ①]"), "[어김 ①] 같은 의뢰인 둘을 못 잡는다")
	var day_30 := schedule.day_for(30)
	var swap_list: Array[Commission] = day_30.commissions.duplicate()
	var swapped := swap_list[1]
	swap_list[1] = swap_list[2]
	swap_list[2] = swapped
	var bad_order := _schedule_with_day(schedule, 30, _day_with_list(day_30, swap_list))
	_expect(errs, _has_err(_tail_breadth_errors(bad_order, tails, Tables.NEW_FACES, 15, head_last), "[T409 ⑤]"), "[어김 ⑤] 머리 날 꼬리의 차례 바뀜을 못 잡는다")
	var day_17 := schedule.day_for(17)
	var throw_list: Array[Commission] = day_17.commissions.duplicate()
	throw_list[1] = throw_bet
	var bad_throw := _schedule_with_day(schedule, 17, _day_with_list(day_17, throw_list))
	_expect(errs, _has_err(_tail_breadth_errors(bad_throw, tails, Tables.NEW_FACES, 15, head_last), "[T409 ⑥]"), "[어김 ⑥] 앞 셋의 져 주기를 못 잡는다")
	var bad_gate := {"opponent_01": {"first_tale": "none", "gate": "knot.zzz", "decision": 0}}
	_expect(errs, _has_err(_tail_breadth_errors(schedule, tails, bad_gate, 15, head_last), "문 knot.zzz"), "[어김 ④] 새 얼굴의 문 없는 꼬리 판을 못 잡는다(NEW_FACES 갈래)")
	# 79일차 칸에 옛 tail_2를 둔 일정 사본: 둘째 세트의 ⑤가 잡는다(결정 2563).
	var day_79 := schedule.day_for(Tables.TAIL_B_FROM)
	var stale_day := _schedule_with_day(schedule, Tables.TAIL_B_FROM, tails[1])
	_expect(errs, _has_err(_tail_breadth_errors(stale_day, tails_b, Tables.NEW_FACES, Tables.TAIL_B_FROM, 98), "[T409 ⑤]"), "[어김 ⑤b] 79일차에 tail_2가 선 일정을 못 잡는다(%s)" % day_79.resource_path)
	return _ok(errs)


func _loaded_gates() -> Array:
	var out: Array = []
	for path in Old14.CHAPTER_PATHS:
		var chapter := load(path) as StoryChapter
		out.append([chapter.min_reputation, chapter.min_done, chapter.min_day, chapter.gap_days, chapter.latest_day, chapter.min_knots, chapter.requires_knots.size()])
	return out
