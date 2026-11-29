extends RefCounted
## 실제 일정(data/day_schedule.tres)을 날마다 걷는 도구(계획 065 결정 1591 · 1592 · 1594). 결투는 하지 않고 손이 기록 · 점수를 정한다.
## 기록 손(calm · hurt · decline)은 실제 조건이 채점하고, 점수 손(always · half · halfb · fail · failhurt)은 install_hand가 끼운 WalkScore가 채점한다.
## 두 갈래는 한 프로세스에 섞지 않는다(러너가 막는다): install_hand는 불러온 의뢰 자원을 고치므로 러너의 토큰으로만 한다.

const Session := preload("res://scripts/game_session.gd")

const RECORD_HANDS: Array[String] = ["calm", "hurt", "decline"]
const SCORE_HANDS: Array[String] = ["always", "half", "halfb", "fail", "failhurt"]
const OPPONENT_DIR := "res://data/opponents/"
const WIN_SCORE := 100
const HALF_SCORE := 90
## 걷기의 문턱 표(결정 1593). 작업 6이 고른다. 테스트의 TEST_THRESHOLDS와 서로 읽지 않는다. 출발값은 064 결정 1568의 초안을 상대 셈으로 옮긴 것이다.
const WALK_THRESHOLDS := {
	"ch1": {"min_reputation": 24, "min_done": 3, "min_day": 5, "gap_days": 0},
	"ch2": {"min_reputation": 26, "min_done": 5, "min_day": 9, "gap_days": 2},
	"ch3": {"min_reputation": 28, "min_done": 5, "min_day": 6, "gap_days": 2},
	"ch4": {"min_reputation": 30, "min_done": 5, "min_day": 13, "gap_days": 2},
	"ch5": {"min_reputation": 32, "min_done": 6, "min_day": 13, "gap_days": 2},
}

## 의뢰의 id(get_instance_id) → 그 의뢰에 끼운 WalkScore. 원래 조건은 처음 한 번만 잡고 다시 잡지 않는다.
static var _installed: Dictionary = {}
## 고친 일정을 쥐고 있는다 — 자원 캐시는 약한 참조라 놓으면 다음 load가 원래 조건의 새 자원을 읽는다.
static var _held: DaySchedule


## 점수 손의 조건. 점수는 걷기가 판 앞에 score_now에 적는다. 원래 조건은 original에 그대로 있고 부상의 답만 거기에 묻는다.
class WalkScore extends CommissionCondition:
	static var score_now := 0
	static var hand := ""
	var original: Array[CommissionCondition] = []

	func evaluate(_record: DuelRecord) -> int:
		return score_now

	func describe() -> String:
		return "walk"

	func spares_injury_duel() -> bool:
		for condition in original:
			if condition != null and condition.spares_injury_duel():
				return true
		return false


static func is_record_hand(hand: String) -> bool:
	return RECORD_HANDS.has(hand)


static func is_score_hand(hand: String) -> bool:
	return SCORE_HANDS.has(hand)


## 러너만 부른다(토큰 &"runner"). 일정의 날 · 짝 · 이야기의 모든 의뢰의 조건을 WalkScore 하나로 바꾸고 손을 정한다. 다시 부르면 손만 바뀐다.
static func install_hand(hand: String, token: StringName) -> int:
	if token != &"runner":
		return 0
	var schedule := load(Session.SCHEDULE_PATH) as DaySchedule
	_held = schedule
	for commission in _reachable(schedule):
		var key := commission.get_instance_id()
		if not _installed.has(key):
			var score := WalkScore.new()
			score.original.append_array(commission.conditions)
			_installed[key] = score
		var current: Array[CommissionCondition] = [_installed[key] as WalkScore]
		commission.conditions = current
	WalkScore.hand = hand
	return _installed.size()


## 걷기에 닿는 의뢰(날 목록 · 짝 · 이야기), 한 번씩.
static func _reachable(schedule: DaySchedule) -> Array[Commission]:
	var out: Array[Commission] = []
	var seen := {}
	var queue: Array[Commission] = []
	for day in schedule.days:
		if day != null:
			queue.append_array(day.commissions)
	for tale in schedule.tales:
		if tale != null and tale.commission != null:
			queue.append(tale.commission)
	for commission in queue:
		if commission == null:
			continue
		for each: Commission in [commission, commission.partner]:
			if each != null and not seen.has(each.get_instance_id()):
				seen[each.get_instance_id()] = true
				out.append(each)
	return out


static func _day(schedule: DaySchedule) -> DayState:
	return DayState.new(load(Session.ECONOMY_PATH) as EconomyRules, load(Session.DAY_PATH) as DayData,
		load(Session.CATALOG_PATH) as UpgradeCatalog, schedule, load(Session.REPUTATION_PATH) as ReputationRules)


static func _morning(day_number: int, flags_value: Array, money: int, reputation: int) -> Dictionary:
	return {"version": DayState.SAVE_VERSION, "day": day_number, "money": money, "owned": [], "reputation": reputation, "dice_seed": 7, "flags": flags_value}


static func _record(reason: int, hit: bool) -> DuelRecord:
	var rec := DuelRecord.new()
	if hit:
		# 정산 · 결과의 글이 원래 조건으로 부위를 읽는다 — 공격 기록의 칸을 다 채운다(hold_tests의 _atk 꼴).
		rec.add({"type": DuelRecord.ATTACK, "t": 10.0, "result": DuelTypes.AttackResult.HIT, "part": DuelTypes.Part.TORSO, "lunge": false})
	rec.ended = true
	rec.end_reason = reason
	rec.elapsed = 40.0
	return rec


static func _stem(commission: Commission) -> String:
	return commission.resource_path.get_file().get_basename() if commission != null else ""


static func _front(data: DayData, day_number: int, count: int) -> String:
	var parts: Array[String] = []
	for i in mini(count, data.commissions.size()):
		var commission := data.commissions[i]
		var opp_text := "-"
		var tier := 0
		if commission.opponent != null:
			opp_text = commission.opponent.resource_path.get_file().get_basename()
			tier = commission.opponent.tier_for_day(day_number) + 1
		parts.append("%s/%s/%d" % [_stem(commission), opp_text, tier])
	return "|".join(parts)


## 손의 한 판: 점수(점수 손만, 아니면 -1)와 기록.
static func _fight(hand: String, settled: int, first_today: bool) -> Dictionary:
	if is_record_hand(hand):
		var lost := hand == "hurt" and first_today
		return {"score": -1, "record": _record(DuelTypes.EndReason.PLAYER_DEFEATED if lost else DuelTypes.EndReason.TIME_UP, false)}
	var score := 0
	if hand == "always":
		score = WIN_SCORE
	elif hand == "half":
		score = HALF_SCORE if settled % 2 == 0 else 0
	elif hand == "halfb":
		score = HALF_SCORE if settled % 2 == 1 else 0
	var reason := DuelTypes.EndReason.PLAYER_DEFEATED if hand == "failhurt" else DuelTypes.EndReason.TIME_UP
	return {"score": score, "record": _record(reason, score > 0)}


## 하루를 치른다. 돌려주는 것: 걷기 전체의 정산 수(half의 번갈음이 날을 넘어 이어진다).
static func _play(day: DayState, hand: String, day_number: int, settled: int) -> int:
	var schedule := day.schedule
	var fought := false
	var guard := 0
	while day.phase != DayState.Phase.CLOSING and guard < 60:
		guard += 1
		if day.phase == DayState.Phase.COUNTER:
			var listed := day.data.commissions[day.index]
			var tale := TaleLine.find(schedule.tales, listed)
			if hand == "decline" and tale != null and TaleLine.is_unfinished(tale, day.flags, day_number):
				day.decline()
			else:
				day.accept()
				var fight := _fight(hand, settled, not fought)
				if int(fight["score"]) >= 0:
					WalkScore.score_now = int(fight["score"])
				day.finish_duel(fight["record"] as DuelRecord)
				fought = true
				settled += 1
		elif day.phase == DayState.Phase.SETTLEMENT:
			day.proceed()
		else:
			break
	return settled


## 한 손으로 1일차부터 days_total일을 걷는다. 날마다 저장 → JSON → 새 DayState.restore로 다음 아침을 연다(표시의 왕복).
## 줄마다: day · morning_rep · stars · built(이름 배열) · front(앞 셋) · guests · fought · done_today · injured · duel_cost · flags(정렬) · money · reputation.
static func walk(hand: String, days_total: int, errs: Array[String]) -> Array[Dictionary]:
	var schedule := load(Session.SCHEDULE_PATH) as DaySchedule
	var economy := load(Session.ECONOMY_PATH) as EconomyRules
	var reputation_rules := load(Session.REPUTATION_PATH) as ReputationRules
	var rows: Array[Dictionary] = []
	var flags_value: Array = []
	var money := 999
	var reputation := 20
	var settled := 0
	for n in range(1, days_total + 1):
		var day := _day(schedule)
		if not day.restore(_morning(n, flags_value, money, reputation)):
			errs.append("[%s] %d일차 아침의 저장을 읽지 못함" % [hand, n])
			break
		var built_names := PackedStringArray()
		for commission in day.data.commissions:
			built_names.append(_stem(commission))
		var morning_rep := day.reputation
		var guests := day.commission_count()
		var front := _front(day.data, n, economy.duels_per_day)
		settled = _play(day, hand, n, settled)
		var done := 0
		var injured := 0
		var cost := 0
		for result in day.results:
			if int(result["score"]) > economy.tip_floor:
				done += 1
			if bool(result["injured"]):
				injured += 1
			if int(result.get("duel_cost", 0)) > 0 and bool(result.get("duel_bites", false)):
				cost += 1
		var saved := day.saved_state()
		if saved.is_empty():
			errs.append("[%s] %d일차 폐점의 저장이 비어 있다" % [hand, n])
			break
		var loaded: Variant = JSON.parse_string(JSON.stringify(saved))
		if not (loaded is Dictionary):
			errs.append("[%s] %d일차 저장의 JSON을 읽지 못함" % [hand, n])
			break
		var state: Dictionary = loaded
		flags_value = state.get("flags", [])
		money = int(state.get("money", money))
		reputation = int(state.get("reputation", reputation))
		var sorted_flags: Array[String] = []
		for flag in flags_value:
			sorted_flags.append(str(flag))
		sorted_flags.sort()
		rows.append({"day": n, "morning_rep": morning_rep, "stars": reputation_rules.stars(morning_rep), "built": built_names, "front": front,
			"guests": guests, "fought": day.results.size(), "done_today": done, "injured": injured, "duel_cost": cost,
			"flags": sorted_flags, "money": money, "reputation": reputation})
	return rows


## 골든의 한 줄(1592): <손>,<날>,<지은 줄의 이름 |>,<폐점 뒤 flags 정렬 |>,<치른 수>,<소지금>,<평판>
static func digest_line(hand: String, row: Dictionary) -> String:
	var flags_text := "-"
	if not (row["flags"] as Array).is_empty():
		flags_text = "|".join(PackedStringArray(row["flags"]))
	return "%s,%d,%s,%s,%d,%d,%d" % [hand, int(row["day"]), "|".join(row["built"] as PackedStringArray), flags_text,
		int(row["fought"]), int(row["money"]), int(row["reputation"])]


## 점수 손의 날 줄: walk,<손>,<날>,<아침 평판>,<별>,<그날 해낸 수>,<해낸 수 누적>,<손님 수>,<앞 셋 의뢰/상대/단 |>
static func walk_line(hand: String, row: Dictionary, done_total: int) -> String:
	return "walk,%s,%d,%d,%d,%d,%d,%d,%s" % [hand, int(row["day"]), int(row["morning_rep"]), int(row["stars"]), int(row["done_today"]),
		done_total, int(row["guests"]), row["front"]]


## 상대가 일정의 첫 바퀴(1~days.size()일차)에서 처음 드는 날(1594): 그날 목록에서 requires_flags가 빈 의뢰만 남겨 앞 셋에 짝의 상대까지 센다. 없으면 0.
static func first_head_day(schedule: DaySchedule, opponent: OpponentData) -> int:
	if opponent == null or opponent.resource_path == "":
		return 0
	var duels := (load(Session.ECONOMY_PATH) as EconomyRules).duels_per_day
	for n in range(1, schedule.days.size() + 1):
		var day := schedule.day_for(n)
		if day == null:
			continue
		var kept: Array[Commission] = []
		for commission in day.commissions:
			if commission != null and commission.requires_flags.is_empty():
				kept.append(commission)
		for i in mini(duels, kept.size()):
			var commission := kept[i]
			if commission.opponent != null and commission.opponent.resource_path == opponent.resource_path:
				return n
			if commission.partner != null and commission.partner.opponent != null and commission.partner.opponent.resource_path == opponent.resource_path:
				return n
	return 0
