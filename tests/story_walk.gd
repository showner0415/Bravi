extends RefCounted
## 실제 일정(data/day_schedule.tres)을 날마다 걷는 도구(계획 065 결정 1591 · 1592 · 1594). 결투는 하지 않고 손이 기록 · 점수를 정한다.
## 기록 손(calm · hurt · decline)은 실제 조건이 채점하고, 점수 손(always · half · halfb · fail · failhurt)은 install_hand가 끼운 WalkScore가 채점한다.
## 두 갈래는 한 프로세스에 섞지 않는다(러너가 막는다): install_hand는 불러온 의뢰 자원을 고치므로 러너의 토큰으로만 한다.

const Session := preload("res://scripts/game_session.gd")

const Fixture := preload("res://tests/story_fixture.gd")

const RECORD_HANDS: Array[String] = ["calm", "hurt", "decline"]
## base의 기본 손. frame · only5의 손은 따로 둬서 base의 기본 걷기가 바뀌지 않는다.
const SCORE_HANDS: Array[String] = ["always", "half", "halfb", "fail", "failhurt"]
const FRAME_HANDS: Array[String] = ["declinekey"]
const APPRENTICE_HIRE_ID := "apprentice_hire"
const APPRENTICE_DRILL_ID := "apprentice_drill"
const APPRENTICE_SECOND_ID := "apprentice_second"
const APPRENTICE_LODGING_ID := "apprentice_lodging"
const OLD_SHOP_IDS: Array[String] = ["medicine_box", "injury_ward", "parlor_chair", "padded_vest", "fencing_manual"]
const FIVE_HANDS: Array[String] = ["ch5lose", "ch5losedecline", "ch5worst"]
## 계획 129 3172: 11장(2막의 마지막 장) 하나만 걷는 only11의 손 — 5장 손과 같은 셈이되 대상이 일정의 마지막 장이다.
const ELEVEN_HANDS: Array[String] = ["ch11lose", "ch11losedecline", "ch11worst"]
## 064 결정 1570의 목표 띠(장의 첫날 [하한, 상한]). 손 이름 → 띠 열쇠: halfb는 half와 같은 띠, 늘 거절은 declinekey.
const BANDS := {
	"always": {"ch1": [5, 7], "ch2": [20, 23], "ch3": [33, 36], "ch4": [46, 50], "ch5": [60, 63]},
	"half": {"ch1": [5, 9], "ch2": [26, 32], "ch3": [40, 48], "ch4": [54, 64], "ch5": [68, 78]},
	"declinekey": {"ch1": [5, 7], "ch2": [20, 26], "ch3": [33, 40], "ch4": [46, 54], "ch5": [60, 68]},
	"fail": {"ch1": [1, 16], "ch2": [1, 34], "ch3": [1, 50], "ch4": [1, 66], "ch5": [1, 80]},
}
## 엔딩(막 1의 마지막 장이 끝난 날)이 이 날 안이어야 한다. 아래 한도는 bandend 줄이 쓴다(계획 075 결정 2038).
const END_LIMITS := {"always": 66, "half": 85, "declinekey": 72, "fail": 100}
const END_LOWER := 60
## 막의 목표 띠(계획 092 2187 — 임시, 막 로드맵이 고친다). 열쇠는 band_key(), 막 → {first: 첫 장의 첫날, end: 마지막 장이 끝난 날}. 1막 끝은 END_LOWER · END_LIMITS를 쓴다.
const ACT_BANDS := {
	"always": {2: {"first": [78, 86], "end": [220, 240]}, 3: {"first": [240, 258], "end": [380, 420]}},
	"half": {2: {"first": [78, 105], "end": [220, 270]}, 3: {"first": [240, 290], "end": [380, 470]}},
	"declinekey": {2: {"first": [78, 92], "end": [220, 250]}, 3: {"first": [240, 270], "end": [380, 435]}},
	"fail": {2: {"first": [78, 115], "end": [220, 290]}, 3: {"first": [240, 310], "end": [380, 495]}},
}
const CH5_SPAN_LIMIT := 18
const CH5_STOOD_LIMIT := 9
## 2778: 다시 청함 2 · 사흘 + 돌려보냄 2 · 이틀의 최악 손은 기다림의 합만으로 19일 · 아홉 번 — 넘으면 다른 판이 열쇠의 차례를 뺏은 것.
const CH11_SPAN_LIMIT := 19
const CH11_STOOD_LIMIT := 9
const OPPONENT_DIR := "res://data/opponents/"
const WIN_SCORE := 100
const HALF_SCORE := 90
## 걷기의 문턱 표(결정 1593). 작업 6이 고른다. 테스트의 TEST_THRESHOLDS와 서로 읽지 않는다. 출발값은 064 결정 1568의 초안을 상대 셈으로 옮긴 것이다.
const WALK_THRESHOLDS := {
	"ch1": {"min_reputation": 20, "min_done": 12, "min_day": 8, "gap_days": 0, "latest_day": 16},
	"ch2": {"min_reputation": 20, "min_done": 24, "min_day": 20, "gap_days": 6, "latest_day": 34},
	"ch3": {"min_reputation": 20, "min_done": 24, "min_day": 33, "gap_days": 6, "latest_day": 50, "min_knots": 2, "requires_knots": ["tbound"]},
	"ch4": {"min_reputation": 20, "min_done": 24, "min_day": 46, "gap_days": 6, "latest_day": 66, "min_knots": 2},
	"ch5": {"min_reputation": 20, "min_done": 24, "min_day": 60, "gap_days": 6, "latest_day": 80, "min_knots": 2},
}

## 의뢰의 id(get_instance_id) → 그 의뢰에 끼운 WalkScore. 원래 조건은 처음 한 번만 잡고 다시 잡지 않는다.
static var _installed: Dictionary = {}
## 고친 일정을 쥐고 있는다 — 자원 캐시는 약한 참조라 놓으면 다음 load가 원래 조건의 새 자원을 읽는다.
static var _held: DaySchedule
## frame · only5가 지은 일정 사본도 걷는 동안 쥔다(같은 까닭).
static var _held_built: DaySchedule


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
	return SCORE_HANDS.has(hand) or FRAME_HANDS.has(hand) or FIVE_HANDS.has(hand) or ELEVEN_HANDS.has(hand)


## 러너만 부른다(토큰 &"runner"). 일정의 날 · 짝 · 이야기의 모든 의뢰의 조건을 WalkScore 하나로 바꾸고 덧조건을 비우고 손을 정한다. 다시 부르면 손만 바뀐다.
## built가 있으면(frame · only5의 사본) 그 일정의 의뢰까지 바꾼다 — 사본의 날 · 이야기는 실제 일정의 같은 객체라 실제 의뢰도 든다.
static func install_hand(hand: String, token: StringName, built: DaySchedule = null) -> int:
	if token != &"runner":
		return 0
	var schedule := load(Session.SCHEDULE_PATH) as DaySchedule
	_held = schedule
	_held_built = built
	var target: DaySchedule = schedule
	if built != null:
		target = built
	for commission in _reachable(target):
		var key := commission.get_instance_id()
		if not _installed.has(key):
			var score := WalkScore.new()
			score.original.append_array(commission.conditions)
			_installed[key] = score
		var current: Array[CommissionCondition] = [_installed[key] as WalkScore]
		commission.conditions = current
		# 걷기는 덧조건 없는 점수다 — 손이 점수를 정한다(결정 2211 · R08e 5053)
		var none: Array[CommissionCondition] = []
		commission.modifiers = none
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


static func _morning(day_number: int, flags_value: Array, money: int, reputation: int, owned_value: Array = []) -> Dictionary:
	return {"version": DayState.SAVE_VERSION, "day": day_number, "money": money, "owned": owned_value, "reputation": reputation, "dice_seed": 7, "flags": flags_value}


## 089 2672 사는 손: 폐점에서 정책대로 산다. lasting = 열린 오래 가는 물건을 싼 것부터(같은 값은 목록 차례), daily = 하루치만, daily:<id> = 그 하루치 하나만(108). 산 줄 {id, price, money}.
static func _shop(day: DayState, policy: String) -> Array[Dictionary]:
	var bought: Array[Dictionary] = []
	if day.catalog == null:
		return bought
	if policy.begins_with("daily:"):
		var want := policy.substr(6)
		for upgrade in day.catalog.upgrades:
			if upgrade.daily and String(upgrade.id) == want and day.buy(upgrade):
				bought.append({"id": String(upgrade.id), "price": upgrade.price, "money": day.money})
		return bought
	if policy == "daily":
		for upgrade in day.catalog.upgrades:
			if upgrade.daily and day.buy(upgrade):
				bought.append({"id": String(upgrade.id), "price": upgrade.price, "money": day.money})
		return bought
	while true:
		var pick: UpgradeData = null
		for upgrade in day.catalog.upgrades:
			if upgrade.daily or not day.can_buy(upgrade):
				continue
			if pick == null or upgrade.price < pick.price:
				pick = upgrade
		if pick == null or not day.buy(pick):
			break
		bought.append({"id": String(pick.id), "price": pick.price, "money": day.money})
	return bought


## 폐점 뒤의 오래 가는 물건 현황: owned_ids · open_ids(정렬한 id 글).
static func _shop_state(day: DayState) -> Dictionary:
	var owned_ids: Array[String] = []
	var open_ids: Array[String] = []
	if day.catalog != null:
		for upgrade in day.catalog.upgrades:
			if upgrade.daily:
				continue
			if day.owns(upgrade):
				owned_ids.append(String(upgrade.id))
			if day.is_unlocked(upgrade):
				open_ids.append(String(upgrade.id))
	owned_ids.sort()
	open_ids.sort()
	return {"owned_ids": owned_ids, "open_ids": open_ids}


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
## key_chapter는 지금 손님이 열쇠인 장의 id(아니면 빈 글). 5장 손은 5장의 열쇠만 지고 나머지는 always처럼 이긴다.
static func _fight(hand: String, settled: int, first_today: bool, key_chapter := "", last_chapter := "") -> Dictionary:
	if is_record_hand(hand):
		var lost := hand == "hurt" and first_today
		return {"score": -1, "record": _record(DuelTypes.EndReason.PLAYER_DEFEATED if lost else DuelTypes.EndReason.TIME_UP, false)}
	var score := 0
	if FIVE_HANDS.has(hand) or ELEVEN_HANDS.has(hand):
		score = 0 if last_chapter != "" and key_chapter == last_chapter else WIN_SCORE
	elif hand == "always" or hand == "declinekey":
		score = WIN_SCORE
	elif hand == "half":
		score = HALF_SCORE if settled % 2 == 0 else 0
	elif hand == "halfb":
		score = HALF_SCORE if settled % 2 == 1 else 0
	var reason := DuelTypes.EndReason.PLAYER_DEFEATED if hand == "failhurt" else DuelTypes.EndReason.TIME_UP
	return {"score": score, "record": _record(reason, score > 0)}


## 걷는 일정의 막 1의 마지막 장 id(장이 없으면 빈 글 — 1860: 시험용 일정은 ch5, 실제 일정은 edict, 2810: 2막 장은 건너뛴다).
static func _last_chapter(schedule: DaySchedule) -> String:
	if schedule == null:
		return ""
	for i in range(schedule.chapters.size() - 1, -1, -1):
		if int(schedule.chapters[i].act) <= 1:
			return String(schedule.chapters[i].id)
	return ""


## 일정의 마지막 장 id(막을 가리지 않음, 없으면 빈 글).
static func _final_chapter(schedule: DaySchedule) -> String:
	if schedule == null or schedule.chapters.is_empty():
		return ""
	return String(schedule.chapters[schedule.chapters.size() - 1].id)


## 11장 손의 대상 — 3막 장이 들어도 막 2의 마지막 장(계획 203 결정 3260).
static func _act2_last_chapter(schedule: DaySchedule) -> String:
	if schedule == null:
		return ""
	for i in range(schedule.chapters.size() - 1, -1, -1):
		if int(schedule.chapters[i].act) <= 2:
			return String(schedule.chapters[i].id)
	return ""


## 11장 손이면 막 2의 마지막 장, 아니면 막 1의 마지막 장(기존 손은 한 줄도 다르게 돌지 않는다).
static func _target_chapter(hand: String, schedule: DaySchedule) -> String:
	return _act2_last_chapter(schedule) if ELEVEN_HANDS.has(hand) else _last_chapter(schedule)


## 요약(장 순서대로 선다)에서 막 1의 마지막 장 줄의 위치, 없으면 -1.
static func _last_index(summary: Array[Dictionary]) -> int:
	for i in range(summary.size() - 1, -1, -1):
		if int(summary[i].get("act", 1)) <= 1:
			return i
	return -1


## 요약의 막 1의 마지막 장 id, 없으면 빈 글.
static func _last_of(summary: Array[Dictionary]) -> String:
	var i := _last_index(summary)
	return "" if i < 0 else str(summary[i]["id"])


## 열쇠 이야기면 장의 id, 아니면 빈 글.
static func _key_chapter(tale: TaleData) -> String:
	if tale != null and tale.chapter != &"" and tale.chapter_wait_days == 0:
		return String(tale.chapter)
	return ""


## 이 손이 지금 손님을 돌려보내는가. 돌려보낼 수 있는 것은 아직 안 한 이야기뿐이다.
static func _declines_now(day: DayState, hand: String, tale: TaleData, key_chapter: String, day_number: int) -> bool:
	if tale == null or not TaleLine.is_unfinished(tale, day.flags, day_number):
		return false
	if hand == "decline":
		return true
	if hand == "declinekey":
		return key_chapter != ""
	var last := _target_chapter(hand, day.schedule)
	if hand == "ch5losedecline" or hand == "ch11losedecline":
		return last != "" and key_chapter == last and int(StoryLine.state(day.flags, StringName(last))["losses"]) > 0
	if hand == "ch5worst" or hand == "ch11worst":
		return last != "" and key_chapter == last and TaleLine.declines(day.flags, tale.id) < 2
	return false


## 하루를 치른다. 돌려주는 것: 걷기 전체의 정산 수(half의 번갈음이 날을 넘어 이어진다).
## book에 그날 카운터에 선 장의 손님을 적는다: keys(열쇠의 장 id) · sides(곁 이야기 id).
static func _play(day: DayState, hand: String, day_number: int, settled: int, book: Dictionary = {}) -> int:
	var schedule := day.schedule
	var fought := false
	var guard := 0
	if not book.has("keys"):
		book["keys"] = []
		book["sides"] = []
	if not book.has("made"):
		book["made"] = 0
		book["stood_tales"] = []
	while day.phase != DayState.Phase.CLOSING and guard < 60:
		guard += 1
		if day.phase == DayState.Phase.COUNTER:
			var listed := day.data.commissions[day.index]
			var tale := TaleLine.find(schedule.tales, listed)
			var key_chapter := _key_chapter(tale)
			if tale != null:
				(book["stood_tales"] as Array).append(String(tale.id))
			if tale != null and tale.chapter != &"":
				if key_chapter != "":
					(book["keys"] as Array).append(key_chapter)
				else:
					(book["sides"] as Array).append(String(tale.id))
			if _declines_now(day, hand, tale, key_chapter, day_number):
				day.decline()
			else:
				day.accept()
				if tale != null:
					book["made"] = int(book["made"]) + 1
				var fight := _fight(hand, settled, not fought, key_chapter, _target_chapter(hand, schedule))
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
## built가 있으면 그 일정으로 걷고, 장이 든 일정이면(frame · only5 · 장을 켠 실제 일정) 줄마다 row["frame"]에 장의 칸을 더한다. 없으면 실제 일정 그대로다.
static func walk(hand: String, days_total: int, errs: Array[String], built: DaySchedule = null, shop := "") -> Array[Dictionary]:
	# 장이 없는 일정(실제 일정이 꺼진 동안 · -NoStory)은 built여도 frame 칸 없이 걷는다 — 옛 줄 그대로.
	var frame := built != null and not built.chapters.is_empty()
	var schedule: DaySchedule = built
	if built == null:
		schedule = load(Session.SCHEDULE_PATH) as DaySchedule
	var plain_schedule: DaySchedule = null
	if frame:
		plain_schedule = _plain_schedule(schedule)
	var economy := load(Session.ECONOMY_PATH) as EconomyRules
	var reputation_rules := load(Session.REPUTATION_PATH) as ReputationRules
	var rows: Array[Dictionary] = []
	var flags_value: Array = []
	var money := 999
	if shop != "":
		money = economy.starting_money
	var owned_state: Array = []
	var daily_total := 0
	var reputation := 20
	var settled := 0
	for n in range(1, days_total + 1):
		var day := _day(schedule)
		var morning := _morning(n, flags_value, money, reputation, owned_state)
		if not day.restore(morning):
			errs.append("[%s] %d일차 아침의 저장을 읽지 못함" % [hand, n])
			break
		var info := {}
		var morning_flags := day.flags.duplicate()
		if frame:
			var plain := _day(plain_schedule)
			if not plain.restore(morning):
				errs.append("[%s] %d일차 아침(장 없는 사본)의 저장을 읽지 못함" % [hand, n])
				break
			info = _frame_morning(day, plain, schedule, economy.duels_per_day)
		var built_names := PackedStringArray()
		for commission in day.data.commissions:
			built_names.append(_stem(commission))
		var morning_rep := day.reputation
		var guests := day.commission_count()
		var front := _front(day.data, n, economy.duels_per_day)
		var book := {}
		settled = _play(day, hand, n, settled, book)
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
		var buys: Array[Dictionary] = []
		if shop != "":
			buys = _shop(day, shop)
			if shop == "daily" and not buys.is_empty():
				daily_total += 1
		var shop_now := _shop_state(day) if shop != "" else {}
		var closing_now: Dictionary = day.closing_summary() if shop != "" else {}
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
		if shop != "":
			owned_state = state.get("owned", [])
		var sorted_flags: Array[String] = []
		for flag in flags_value:
			sorted_flags.append(str(flag))
		sorted_flags.sort()
		var row := {"day": n, "morning_rep": morning_rep, "stars": reputation_rules.stars(morning_rep), "built": built_names, "front": front,
			"guests": guests, "fought": day.results.size(), "done_today": done, "injured": injured, "duel_cost": cost,
			"flags": sorted_flags, "money": money, "reputation": reputation}
		# 075 칸: walk_line · digest_line은 읽지 않는다(골든). 새 머리 줄만 읽는다.
		var closed_flags := PackedStringArray(sorted_flags)
		if shop != "":
			row["buys"] = buys
			row["owned_ids"] = shop_now["owned_ids"]
			row["open_ids"] = shop_now["open_ids"]
			row["owned_lasting"] = (shop_now["owned_ids"] as Array).size()
			row["open_lasting"] = (shop_now["open_ids"] as Array).size()
			row["daily_nights"] = daily_total
			row["app"] = closing_now.get("apprentice", {})
			row["profit"] = int(closing_now.get("profit", 0))
		row["made"] = int(book["made"])
		row["queue"] = TaleLine.waiting(schedule.tales, closed_flags, n)
		row["knots"] = StoryLine.knots(closed_flags, schedule.tales, n)
		row["stood_tales"] = book["stood_tales"]
		if frame:
			row["frame"] = _frame_close(info, book, morning_flags, PackedStringArray(sorted_flags), schedule, n, reputation)
			# 077 2121: 게임과 같은 길(closing_card)로 소식을 읽는다. walk_line · digest_line은 이 칸을 읽지 않는다(골든).
			var news_card := StoryText.closing_card(day.flags, schedule.chapters, n, day.reputation, day.closing_summary(), schedule.tales, schedule.news)
			row["news"] = str(news_card.get("news", ""))
			# 088 2648: 장이 끝난 날의 증인 줄 표시. walk_line · digest_line은 이 칸을 읽지 않는다(골든).
			var ended_raw: Variant = day.closing_summary().get("story_ended", {})
			if ended_raw is Dictionary and not (ended_raw as Dictionary).is_empty():
				var ended_info: Dictionary = ended_raw
				var ended_chapter := StoryLine.find(schedule.chapters, StringName(str(ended_info.get("chapter", ""))))
				var cameo_flags := PackedStringArray()
				for cam in StoryText.cameos_for(ended_chapter, str(ended_info.get("end", "")), day.flags):
					cameo_flags.append(cam.flag)
				row["cameo"] = {"chapter": str(ended_info.get("chapter", "")), "end": str(ended_info.get("end", "")), "flags": cameo_flags}
				# 072 2699: 다음 아침 막간 판의 줄 — walk_line · digest_line은 이 칸을 읽지 않는다(골든).
				if ended_chapter != null and StoryLine.interlude_now(day.flags, schedule.chapters) == ended_chapter:
					var interlude_flags := PackedStringArray()
					for line in StoryText.interlude_lines_for(ended_chapter, str(ended_info.get("end", "")), day.flags):
						interlude_flags.append(line.flag)
					row["interlude"] = {"end": str(ended_info.get("end", "")), "flags": interlude_flags}
		rows.append(row)
	return rows


## 골든의 한 줄(1592): <손>,<날>,<지은 줄의 이름 |>,<폐점 뒤 flags 정렬 |>,<치른 수>,<소지금>,<평판>
static func digest_line(hand: String, row: Dictionary) -> String:
	var flags_text := "-"
	if not (row["flags"] as Array).is_empty():
		flags_text = "|".join(PackedStringArray(row["flags"]))
	return "%s,%d,%s,%s,%d,%d,%d" % [hand, int(row["day"]), "|".join(row["built"] as PackedStringArray), flags_text,
		int(row["fought"]), int(row["money"]), int(row["reputation"])]


## 점수 손의 날 줄: walk,<손>,<날>,<아침 평판>,<별>,<그날 해낸 수>,<해낸 수 누적>,<손님 수>,<앞 셋 의뢰/상대/단 |>
## frame · only5는 뒤에 더한다: <장의 상태 글자(n 아직 · o 열림 · d 끝남)>,<그날 폐점에 열린 장>,<머리의 열쇠>,<다시 온 이야기>,<밀린 이야기>,<미뤄진 다시 온 이야기>,
## <같은 상대 1·0>,<곁 이야기 id:첫날/선 날/못 만난 표시 |>,<all_but_day인 장>,<마감 날 겹침 1·0>(빈 칸은 -).
static func walk_line(hand: String, row: Dictionary, done_total: int) -> String:
	var text := "walk,%s,%d,%d,%d,%d,%d,%d,%s" % [hand, int(row["day"]), int(row["morning_rep"]), int(row["stars"]), int(row["done_today"]),
		done_total, int(row["guests"]), row["front"]]
	if row.has("frame"):
		var f: Dictionary = row["frame"]
		text += ",%s,%s,%s,%s,%s,%s,%d,%s,%s,%d" % [f["states"], _dash(str(f["opened"])), _dash("|".join(PackedStringArray(f["head"]))),
			_dash("|".join(PackedStringArray(f["returned"]))), _dash("|".join(PackedStringArray(f["pushed"]))),
			_dash("|".join(PackedStringArray(f["deferred"]))), int(f["same_opponent"]), _dash("|".join(PackedStringArray(f["side_text"]))),
			_dash(str(f["all_but"])), int(f["deadline_overlap"])]
	return text


static func _dash(text: String) -> String:
	return "-" if text.is_empty() else text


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


# ---------------------------------------------------------------- frame · only5 (계획 065 작업 6)

## 실제 일정의 사본 + 시험용 장 다섯과 그 이야기(문턱은 WALK_THRESHOLDS). 실제 자원은 고치지 않는다.
static func frame_schedule(base: DaySchedule) -> DaySchedule:
	return Fixture.with_chains(Fixture.schedule(base, WALK_THRESHOLDS))


## 실제 일정의 사본 + 5장 하나. 조건이 비어 1일차 폐점에 열려 2일차가 첫날이다(5장의 열쇠는 이름만 있는 상대).
static func only5_schedule(base: DaySchedule) -> DaySchedule:
	var all_chapters := Fixture.chapters({})
	var last := all_chapters[all_chapters.size() - 1]
	var built := Fixture.without_story(base)
	built.chapters.append(last)
	for tale in Fixture.tales(all_chapters):
		if tale.chapter == last.id:
			built.tales.append(tale)
	return built


## 실제 일정의 사본 + 실제 11장(unended)의 사본 하나(문 칸을 비워 1일차 폐점에 열림 — 다시 청함 · 돌려보냄은 실제 값 그대로 잰다). 받은 자원은 고치지 않는다.
static func only11_schedule(base: DaySchedule) -> DaySchedule:
	var built := Fixture.without_story(base)
	for entry in base.chapters:
		var chapter := entry as StoryChapter
		if chapter == null or chapter.id != &"unended":
			continue
		var copy := chapter.duplicate() as StoryChapter
		copy.min_reputation = 0
		copy.min_done = 0
		copy.min_day = 0
		copy.gap_days = 0
		copy.latest_day = 0
		copy.min_knots = 0
		var no_knots: Array[StringName] = []
		copy.requires_knots = no_knots
		copy.requires_flags = PackedStringArray()
		built.chapters.append(copy)
	for entry in base.tales:
		var tale := entry as TaleData
		if tale != null and tale.chapter == &"unended":
			built.tales.append(tale)
	return built


## 같은 아침을 장 없이 지어 보는 사본(밀린 이야기를 재는 바탕): 날 · 장 밖의 이야기만 든다.
static func _plain_schedule(schedule: DaySchedule) -> DaySchedule:
	var plain := DaySchedule.new()
	plain.days.append_array(schedule.days)
	plain.loop_from = schedule.loop_from
	for tale in schedule.tales:
		if tale != null and tale.chapter == &"":
			plain.tales.append(tale)
	return plain


## 장마다 한 글자: n 아직 · o 열림 · d 끝남.
static func _letters(flags: PackedStringArray, chapters: Array) -> String:
	var out := ""
	for entry in chapters:
		var chapter := entry as StoryChapter
		out += str(StoryLine.state(flags, chapter.id)["state"]).substr(0, 1)
	return out


static func _losses(flags: PackedStringArray, chapters: Array) -> Array[int]:
	var out: Array[int] = []
	for entry in chapters:
		var chapter := entry as StoryChapter
		out.append(int(StoryLine.state(flags, chapter.id)["losses"]))
	return out


## 그날 목록 앞 duels자리에 선 이야기의 id.
static func _front_tale_ids(data: DayData, schedule: DaySchedule, duels: int) -> PackedStringArray:
	var out := PackedStringArray()
	for i in mini(duels, data.commissions.size()):
		var tale := TaleLine.find(schedule.tales, data.commissions[i])
		if tale != null:
			out.append(String(tale.id))
	return out


## 장의 손님(열쇠 · 곁)이 앞 duels자리 안의 다른 자리와 상대가 같은가(짝의 상대 포함). 경로 없는 상대는 세지 않는다.
static func _same_opponent(data: DayData, schedule: DaySchedule, duels: int) -> bool:
	var count := mini(duels, data.commissions.size())
	var slots: Array = []
	for i in count:
		var paths: Array[String] = []
		var commission := data.commissions[i]
		for each: Commission in [commission, commission.partner]:
			if each != null and each.opponent != null and each.opponent.resource_path != "":
				paths.append(each.opponent.resource_path)
		slots.append(paths)
	for i in count:
		var tale := TaleLine.find(schedule.tales, data.commissions[i])
		if tale == null or tale.chapter == &"":
			continue
		var mine: Array = slots[i]
		for j in count:
			if j == i:
				continue
			var other: Array = slots[j]
			for path in mine:
				if other.has(path):
					return true
	return false


## 아침(플레이 전)의 칸: 장의 상태 · 머리의 열쇠 · 다시 온 이야기 · 밀린 이야기(장 없는 사본에는 앞 셋에 있고 여기엔 없는 이야기) · 미뤄진 다시 온 이야기 · 같은 상대 · 마감 겹침.
static func _frame_morning(day: DayState, plain: DayState, schedule: DaySchedule, duels: int) -> Dictionary:
	var morning_flags := day.flags
	var front_ids := _front_tale_ids(day.data, schedule, duels)
	var pushed := PackedStringArray()
	for id in _front_tale_ids(plain.data, schedule, duels):
		if not front_ids.has(id):
			pushed.append(id)
	var deferred := PackedStringArray()
	for id in plain._returned:
		if not day._returned.has(id):
			deferred.append(id)
	var overlap := 0
	if not day.chapter_guest_ids().is_empty():
		for tale in schedule.tales:
			if tale != null and tale.until_day == day.day_number and TaleLine.is_unfinished(tale, morning_flags, day.day_number):
				overlap = 1
	return {"states": _letters(morning_flags, schedule.chapters), "losses": _losses(morning_flags, schedule.chapters),
		"head": day.chapter_guest_ids(), "returned": day._returned, "pushed": pushed, "deferred": deferred,
		"same_opponent": 1 if _same_opponent(day.data, schedule, duels) else 0, "deadline_overlap": overlap}


## 폐점 뒤의 칸을 더한 한 날의 frame 칸. 곁 이야기마다 <id>:<아침의 첫날>/<선 날 1·0>/<못 만난 표시 1·0>.
static func _frame_close(info: Dictionary, book: Dictionary, morning_flags: PackedStringArray, after_flags: PackedStringArray,
		schedule: DaySchedule, n: int, reputation: int) -> Dictionary:
	var out := info.duplicate()
	var before: String = out["states"]
	var after := _letters(after_flags, schedule.chapters)
	out["after"] = after
	var opened := ""
	for i in schedule.chapters.size():
		if before[i] == "n" and after[i] != "n":
			opened = String(schedule.chapters[i].id)
	out["opened"] = opened
	var via := ""
	var short: Array = []
	if opened != "":
		var kept := PackedStringArray()
		for flag in after_flags:
			if not flag.begins_with(StoryLine.OPEN_PREFIX + opened + "."):
				kept.append(flag)
		via = StoryLine.open_via(kept, schedule.chapters, n, reputation, schedule.tales)
		# latest로 열린 폐점만, 열기 직전(kept)의 평판 · 해낸 수와 요구를 walkshort 줄에 쓴다.
		if via == "latest":
			var before_open := StoryLine.progress(kept, schedule.chapters, n, reputation, schedule.tales)
			if not before_open.is_empty():
				short = [int(before_open["reputation"]), int(before_open["reputation_need"]), int(before_open["done"]), int(before_open["done_need"])]
	out["via"] = via
	out["short"] = short
	var progress := StoryLine.progress(after_flags, schedule.chapters, n, reputation, schedule.tales)
	var all_but := ""
	if not progress.is_empty() and bool(progress["all_but_day"]):
		all_but = str(progress["chapter"])
	out["all_but"] = all_but
	out["stood_keys"] = book["keys"]
	var side_list: Array[Dictionary] = []
	var side_text := PackedStringArray()
	for tale in schedule.tales:
		if tale != null and tale.chapter != &"" and tale.chapter_wait_days > 0:
			var first := TaleLine.first_day(tale, morning_flags)
			var stood := 1 if (book["sides"] as Array).has(String(tale.id)) else 0
			var missed := 1 if morning_flags.has(TaleLine.MISSED_PREFIX + String(tale.id)) else 0
			side_list.append({"id": String(tale.id), "first": first, "stood": stood, "missed": missed})
			side_text.append("%s:%d/%d/%d" % [String(tale.id), first, stood, missed])
	out["sides"] = side_list
	out["side_text"] = side_text
	return out


## 장마다 {id, first(처음 선 첫날) · end(kept · failed · declined · open · none) · end_day(끝난 날) · stood(열쇠가 카운터에 선 날 수) · lost(진 판) · all_but(날만 막은 날 수)}.
static func chapter_summary(rows: Array[Dictionary], chapters: Array[StoryChapter]) -> Array[Dictionary]:
	var out: Array[Dictionary] = []
	var final_flags := PackedStringArray()
	if not rows.is_empty():
		final_flags = PackedStringArray(rows[rows.size() - 1]["flags"])
	for i in chapters.size():
		var id := String(chapters[i].id)
		var first := 0
		var end_day := 0
		var stood := 0
		var max_losses := 0
		var all_but := 0
		for row in rows:
			var f: Dictionary = row["frame"]
			var states: String = f["states"]
			var after: String = f["after"]
			var day_n := int(row["day"])
			if first == 0 and states[i] != "n":
				first = day_n
			if end_day == 0 and after[i] == "d":
				end_day = day_n
			if (f["stood_keys"] as Array).has(id):
				stood += 1
			max_losses = maxi(max_losses, int((f["losses"] as Array)[i]))
			if str(f["all_but"]) == id:
				all_but += 1
		var st := StoryLine.state(final_flags, chapters[i].id)
		var end_text := str(st["end"]) if str(st["state"]) == StoryLine.DONE else str(st["state"])
		var lost := max_losses + (1 if end_text == StoryLine.END_FAILED else 0)
		out.append({"id": id, "act": int(chapters[i].act), "first": first, "end": end_text, "end_day": end_day, "stood": stood, "lost": lost, "all_but": all_but})
	return out


static func chapter_lines(hand: String, summary: Array[Dictionary]) -> PackedStringArray:
	var out := PackedStringArray()
	for entry in summary:
		out.append("walkchap,%s,%s,%d,%s,%d" % [hand, entry["id"], int(entry["first"]), entry["end"], int(entry["end_day"])])
	return out


## 계획 075 결정 2037의 새 머리 줄(점수 손만). 모두 walk_line · digest_line 밖이라 골든에 들지 않는다.
## 2막 연계 창(plan 106 2863) — 111 · 116 · 119가 창을 더한다.
const ACT2_CHAIN_WINDOWS := [["88-135", 88, 135], ["125-175", 125, 175]]
# 113 2952: 30일 창(1막 -Long 창의 다음 칸) — 골든 밖
# 119c 3096 ④: 211-225 — 3089의 walkgap2 문턱
const ACT2_RATIO_WINDOWS := [["91-120", 91, 120], ["121-150", 121, 150], ["151-180", 151, 180], ["181-210", 181, 210], ["211-240", 211, 240], ["211-225", 211, 225], ["241-270", 241, 270]]
## 200 3227: 3막 30일 창 — 241-270은 위 ACT2_RATIO_WINDOWS에 이미 있다(3217의 다섯). 골든 밖.
const ACT3_RATIO_WINDOWS := [["271-300", 271, 300], ["301-330", 301, 330], ["331-360", 331, 360], ["361-390", 361, 390]]
const RATIO_WINDOWS :=[["1-end", 1, 0], ["1-98", 1, 98], ["15-34", 15, 34], ["35-54", 35, 54], ["55-74", 55, 74], ["75-end", 75, 0]]
const RATIO_MIN_DAYS := 10


## bandend,<손>,<끝난 날>,<아래>-<위>,OK|EARLY|LATE|NEVER. 띠가 없는 손 · 장이 없는 걷기는 줄이 없다.
static func bandend_lines(hand: String, summary: Array[Dictionary]) -> PackedStringArray:
	var out := PackedStringArray()
	var key := band_key(hand)
	if key == "" or not _has_last(summary):
		return out
	var end_day := _end_day_of(summary)
	var limit := int(END_LIMITS[key])
	out.append("bandend,%s,%d,%d-%d,%s" % [hand, end_day, END_LOWER, limit, band_verdict(end_day, END_LOWER, limit)])
	return out


## bandact,<손>,<막>,<장 id>,<날>,<아래>-<위>,OK|EARLY|LATE|NEVER: 막 2 이상은 첫 장의 첫날 줄, 모든 막은 마지막 장이 끝난 날 줄. 띠가 없는 손 · 장 없는 걷기 · 장 없는 막은 줄이 없다.
static func bandact_lines(hand: String, summary: Array[Dictionary], chapters: Array) -> PackedStringArray:
	var out := PackedStringArray()
	var key := band_key(hand)
	if key == "" or summary.is_empty():
		return out
	var acts: Array[int] = []
	for chapter in chapters:
		var act := int(chapter.act)
		if not acts.has(act):
			acts.append(act)
	acts.sort()
	for act in acts:
		var first_i := -1
		var last_i := -1
		for i in mini(chapters.size(), summary.size()):
			if int(chapters[i].act) == act:
				if first_i < 0:
					first_i = i
				last_i = i
		if first_i < 0:
			continue
		var table: Dictionary = ACT_BANDS[key]
		if act >= 2 and table.has(act):
			var lo_hi: Array = table[act]["first"]
			var first := int(summary[first_i]["first"])
			out.append("bandact,%s,%d,%s,%d,%d-%d,%s" % [hand, act, summary[first_i]["id"], first, int(lo_hi[0]), int(lo_hi[1]), band_verdict(first, int(lo_hi[0]), int(lo_hi[1]))])
		var end_lo := 0
		var end_hi := 0
		if act == 1:
			end_lo = END_LOWER
			end_hi = int(END_LIMITS[key])
		elif table.has(act):
			end_lo = int(table[act]["end"][0])
			end_hi = int(table[act]["end"][1])
		else:
			continue
		var end_day := int(summary[last_i]["end_day"])
		out.append("bandact,%s,%d,%s,%d,%d-%d,%s" % [hand, act, summary[last_i]["id"], end_day, end_lo, end_hi, band_verdict(end_day, end_lo, end_hi)])
	return out


## 200 3227: bandfinal,<손>,<날>,<아래>-<위>,OK|EARLY|LATE|NEVER. 날 = 막 3의 마지막 장이 끝난 날 + 1(엔딩 판이 서는 아침, 안 끝났으면 0). 띠가 없는 손 · 빈 요약 · 막 3 장이 없는 일정은 줄이 없다.
static func bandfinal_lines(hand: String, summary: Array[Dictionary], chapters: Array) -> PackedStringArray:
	var out := PackedStringArray()
	var key := band_key(hand)
	if key == "" or summary.is_empty():
		return out
	var has_final := false
	for chapter in chapters:
		if int(chapter.act) == FINAL_ACT:
			has_final = true
			break
	if not has_final:
		return out
	var end_day := _act_end_day_of(summary, FINAL_ACT)
	var day := 0 if end_day <= 0 else end_day + 1
	var lo_hi: Array = ACT_BANDS[key][FINAL_ACT]["end"]
	out.append("bandfinal,%s,%d,%d-%d,%s" % [hand, day, int(lo_hi[0]), int(lo_hi[1]), band_verdict(day, int(lo_hi[0]), int(lo_hi[1]))])
	return out


## walkknot,<손>,<날>,<매듭 수>: 폐점 뒤 매듭 수가 전날과 다른 날마다 + 걷기의 마지막 날(겹치면 하나).
static func knot_lines(hand: String, rows: Array[Dictionary]) -> PackedStringArray:
	var out := PackedStringArray()
	var previous := 0
	for i in rows.size():
		var count := int(rows[i]["knots"])
		if count != previous or i == rows.size() - 1:
			out.append("walkknot,%s,%d,%d" % [hand, int(rows[i]["day"]), count])
		previous = count
	return out


## walkvia,<손>,<장 id>,gates|latest: 장이 열린 폐점마다.
static func via_lines(hand: String, rows: Array[Dictionary]) -> PackedStringArray:
	var out := PackedStringArray()
	for row in rows:
		if not row.has("frame"):
			continue
		var f: Dictionary = row["frame"]
		if str(f["opened"]) != "":
			out.append("walkvia,%s,%s,%s" % [hand, f["opened"], _dash(str(f["via"]))])
	return out


## walkshort,<손>,<장 id>,<날>,rep <a>/<요구>,done <b>/<요구>: 장이 latest로 열린 폐점마다(골든 밖).
static func short_lines(hand: String, rows: Array[Dictionary]) -> PackedStringArray:
	var out := PackedStringArray()
	for row in rows:
		if not row.has("frame"):
			continue
		var f: Dictionary = row["frame"]
		var short: Array = f.get("short", [])
		if str(f["opened"]) != "" and short.size() == 4:
			out.append("walkshort,%s,%s,%d,rep %d/%d,done %d/%d" % [hand, f["opened"], int(row["day"]), short[0], short[1], short[2], short[3]])
	return out


# ---------------------------------------------------------------- 문 칸 덮어쓰기 (계획 075c)
## 장 id 차례 sheath · hearing · ledger · scar · edict, 칸 [min_reputation, min_done, min_day, gap_days, latest_day].
const GATE_CHAPTERS: Array[String] = ["sheath", "hearing", "ledger", "scar", "edict"]
const GATE_SETS := {
	"draft": [[20, 12, 8, 0, 16], [20, 24, 20, 6, 34], [20, 24, 33, 6, 50], [20, 24, 46, 6, 66], [20, 24, 60, 6, 80]],
	"ch1early": [[24, 9, 5, 0, 16], [20, 24, 20, 6, 34], [20, 24, 33, 6, 50], [20, 24, 46, 6, 66], [20, 24, 60, 6, 80]],
}


## 098 2776: 장 id → [min_reputation, min_done, min_day, gap_days, latest_day](gates_schedule과 같은 칸 차례). 098 작업 4가 걷기로 고른 값(해낸 수 12 — 10과 장 첫날이 같음).
const ACT2_GATES := {
	"ch6": [20, 12, 80, 18, 115],
	"ch7": [20, 12, 108, 22, 142],
	"ch8": [20, 12, 136, 22, 172],
	"ch9": [20, 12, 164, 22, 202],
	"ch10": [20, 12, 192, 22, 232],
	"ch11": [20, 12, 220, 22, 262],
}
## 098 2775: act2leak에서 8~11장의 requires_knots에 넣는 판 없는 시험용 연계 id(수 = min_knots).
const ACT2_LEAK_KNOTS := {"ch8": ["t2a"], "ch9": ["t2a", "t2b"], "ch10": ["t2a", "t2b", "t2c"], "ch11": ["t2a", "t2b", "t2c", "t2d"]}
## 80~115일차 창(walkactslot의 pre · free · busy를 센다).
const ACT2_MARK_WINDOW := [80, 115]
const ACT2_FOE_WINDOW := ["99-198", 99, 198]
const ACT3_FOE_WINDOW := ["250-349", 250, 349]

## 200 3228: 3막 시험용 장의 문 표(출발값 — 해낸 수 12는 2막이 고른 값). 장 id → [min_reputation, min_done, min_day, gap_days, latest_day](ACT2_GATES와 같은 칸 차례).
const ACT3_GATES := {
	"ch12": [20, 12, 250, 22, 310],
	"ch13": [20, 12, 276, 22, 338],
	"ch14": [20, 12, 302, 22, 366],
	"ch15": [20, 12, 328, 22, 394],
	"ch16": [20, 12, 354, 22, 422],
	"ch17": [20, 12, 380, 22, 450],
}
## 200 3227: act3leak에서 14~17장의 requires_knots에 넣는 판 없는 시험용 연계 id(수 = min_knots).
const ACT3_LEAK_KNOTS := {"ch14": ["t3a"], "ch15": ["t3a", "t3b"], "ch16": ["t3a", "t3b", "t3c"], "ch17": ["t3a", "t3b", "t3c", "t3d"]}
## 200 3227: 엔딩 줄 bandfinal의 막(마지막 막 = 3).
const FINAL_ACT := 3


## 098 2775: ACT2_GATES의 사본(Fixture.chapters 표 꼴)에 `chN=a/b/c/d/e`(N 6~11, 쉼표로 가름)를 덮어쓴다. 틀린 낱말은 errs.
static func act2_gates_table(spec: String, errs: Array[String]) -> Dictionary:
	var table := {}
	for id in ACT2_GATES:
		table[id] = (ACT2_GATES[id] as Array).duplicate()
	for word in spec.split(",", false):
		var token := word.strip_edges()
		var halves := token.split("=")
		var name := halves[0]
		var parts := halves[1].split("/") if halves.size() == 2 else PackedStringArray()
		var ok := name.begins_with("ch") and name.substr(2).is_valid_int() and parts.size() == 5 and table.has(name)
		for part in parts:
			if not part.is_valid_int():
				ok = false
		if not ok:
			errs.append("틀린 2막 문 덮어쓰기 %s (chN=a/b/c/d/e, N 6~11)" % token)
			continue
		for i in 5:
			(table[name] as Array)[i] = int(parts[i])
	var out := {}
	for id in table:
		var gate: Array = table[id]
		out[id] = {"min_reputation": int(gate[0]), "min_done": int(gate[1]), "min_day": int(gate[2]), "gap_days": int(gate[3]), "latest_day": int(gate[4])}
	return out


## 098 2775: 실제 일정 + 시험용 2막 장 여섯. leak이면 8~11장이 판 없는 연계 id를 요구한다. 받은 일정은 고치지 않는다.
static func act2_schedule(base: DaySchedule, leak: bool, spec: String, errs: Array[String]) -> DaySchedule:
	var table := act2_gates_table(spec, errs)
	return Fixture.with_act2(base, table, ACT2_LEAK_KNOTS if leak else {})


## 200 3227: ACT3_GATES의 사본에 `chN=a/b/c/d/e`(N 12~17, 쉼표로 가름)를 덮어쓴다. 틀린 낱말은 errs.
static func act3_gates_table(spec: String, errs: Array[String]) -> Dictionary:
	var table := {}
	for id in ACT3_GATES:
		table[id] = (ACT3_GATES[id] as Array).duplicate()
	for word in spec.split(",", false):
		var token := word.strip_edges()
		var halves := token.split("=")
		var name := halves[0]
		var parts := halves[1].split("/") if halves.size() == 2 else PackedStringArray()
		var ok := name.begins_with("ch") and name.substr(2).is_valid_int() and parts.size() == 5 and table.has(name)
		for part in parts:
			if not part.is_valid_int():
				ok = false
		if not ok:
			errs.append("틀린 3막 문 덮어쓰기 %s (chN=a/b/c/d/e, N 12~17)" % token)
			continue
		for i in 5:
			(table[name] as Array)[i] = int(parts[i])
	var out := {}
	for id in table:
		var gate: Array = table[id]
		out[id] = {"min_reputation": int(gate[0]), "min_done": int(gate[1]), "min_day": int(gate[2]), "gap_days": int(gate[3]), "latest_day": int(gate[4])}
	return out


## 200 3227: 실제 일정 + 시험용 3막 장 여섯. leak이면 14~17장이 판 없는 연계 id를 요구한다. 받은 일정은 고치지 않는다.
static func act3_schedule(base: DaySchedule, leak: bool, spec: String, errs: Array[String]) -> DaySchedule:
	var table := act3_gates_table(spec, errs)
	return Fixture.with_act3(base, table, ACT3_LEAK_KNOTS if leak else {})


## walkactslot,<손>,<2막 첫 장 첫날 D>,<pre>,<free>,<busy>: pre = 창 80~D-1의 날 수, free · busy = D~115에서 다시 온 이야기가 빈 · 선 날 수. 그 장이 안 열렸으면 D = 0과 칸 셋은 -.
static func actslot_lines(hand: String, rows: Array[Dictionary], chapters: Array) -> PackedStringArray:
	var first_day := 0
	for i in chapters.size():
		var chapter := chapters[i] as StoryChapter
		if chapter == null or chapter.act != 2:
			continue
		for row in rows:
			if not row.has("frame"):
				continue
			var states: String = (row["frame"] as Dictionary)["states"]
			if states[i] != "n":
				first_day = int(row["day"])
				break
		break
	if first_day == 0:
		return PackedStringArray(["walkactslot,%s,0,-,-,-" % hand])
	var pre := maxi(0, mini(first_day - 1, int(ACT2_MARK_WINDOW[1])) - int(ACT2_MARK_WINDOW[0]) + 1)
	var free := 0
	var busy := 0
	for row in rows:
		if not row.has("frame"):
			continue
		var day_n := int(row["day"])
		if day_n < first_day or day_n > int(ACT2_MARK_WINDOW[1]):
			continue
		var returned: Array = (row["frame"] as Dictionary)["returned"]
		if returned.is_empty():
			free += 1
		else:
			busy += 1
	return PackedStringArray(["walkactslot,%s,%d,%d,%d,%d" % [hand, first_day, pre, free, busy]])


## 명세: 쉼표로 가른 낱말. `=` 없는 낱말은 프리셋(먼저), `chN=a/b/c/d/e`는 N장(1~5) 덮어쓰기(뒤). 장은 duplicate 사본, days · tales는 같은 객체.
static func gates_schedule(base: DaySchedule, spec: String, errs: Array[String]) -> DaySchedule:
	var table: Array = []
	for row in (GATE_SETS["draft"] as Array):
		table.append((row as Array).duplicate())
	var overrides: Array[String] = []
	for word in spec.split(",", false):
		var token := word.strip_edges()
		if token.contains("="):
			overrides.append(token)
		elif GATE_SETS.has(token):
			table = []
			for row in (GATE_SETS[token] as Array):
				table.append((row as Array).duplicate())
		else:
			errs.append("모르는 문 프리셋 %s" % token)
	for token in overrides:
		var halves := token.split("=")
		var name := halves[0]
		var parts := halves[1].split("/") if halves.size() == 2 else PackedStringArray()
		var ok := name.length() == 3 and name.begins_with("ch") and name.substr(2).is_valid_int() and parts.size() == 5
		var at := int(name.substr(2)) - 1 if ok else -1
		if ok and (at < 0 or at >= GATE_CHAPTERS.size()):
			ok = false
		for part in parts:
			if not part.is_valid_int():
				ok = false
		if not ok:
			errs.append("틀린 문 덮어쓰기 %s (chN=a/b/c/d/e, N 1~5)" % token)
			continue
		for i in 5:
			(table[at] as Array)[i] = int(parts[i])
	var out := DaySchedule.new()
	out.days = base.days
	out.loop_from = base.loop_from
	out.tales = base.tales
	for chapter in base.chapters:
		var copy := chapter.duplicate() as StoryChapter
		var idx := GATE_CHAPTERS.find(String(copy.id))
		if idx >= 0:
			var gate: Array = table[idx]
			copy.min_reputation = int(gate[0])
			copy.min_done = int(gate[1])
			copy.min_day = int(gate[2])
			copy.gap_days = int(gate[3])
			copy.latest_day = int(gate[4])
		out.chapters.append(copy)
	return out


## walkratio,<손>,<창>,<손으로 짠 결투>,<결투>,<%>: 엔딩 날 E · 걸은 마지막 날 L로 창을 자르고 열흘 미만은 내지 않는다.
static func ratio_lines(hand: String, rows: Array[Dictionary], summary: Array[Dictionary], long := false) -> PackedStringArray:
	var out := PackedStringArray()
	if rows.is_empty():
		return out
	var ending := _end_day_of(summary)
	var last_day := int(rows[rows.size() - 1]["day"])
	var windows: Array = RATIO_WINDOWS.duplicate()
	if long:
		for start in range(1, last_day + 1, 30):
			windows.append(["%d-%d" % [start, start + 29], start, start + 29])
	for window in windows:
		var label := str(window[0])
		var from_day := int(window[1])
		var to_day := int(window[2])
		if label == "1-98":
			pass
		elif to_day == 0:
			if ending <= 0:
				continue
			to_day = ending
		elif ending > 0:
			to_day = mini(to_day, ending)
		if to_day > last_day or to_day - from_day + 1 < RATIO_MIN_DAYS:
			continue
		var made := 0
		var fought := 0
		for row in rows:
			var day_n := int(row["day"])
			if day_n >= from_day and day_n <= to_day:
				made += int(row["made"])
				fought += int(row["fought"])
		var percent := 0 if fought == 0 else roundi(100.0 * made / fought)
		out.append("walkratio,%s,%s,%d,%d,%d" % [hand, label, made, fought, percent])
	return out


## 날 줄 front의 상대 칸들. 빈 글은 split이 빈 칸 하나를 내므로 뺀다(상대 칸 "-"는 한 상대).
static func _front_foes(front: String) -> PackedStringArray:
	var out := PackedStringArray()
	for part in front.split("|"):
		if part == "":
			continue
		var fields := part.split("/")
		out.append(fields[1] if fields.size() > 1 else "-")
	return out


## walkfoe,<손>,<창>,<상대>,<앞 셋에 선 수>: ratio_lines의 long 거짓 길과 같은 창 자르기(plan 081 2318).
static func foe_lines(hand: String, rows: Array[Dictionary], summary: Array[Dictionary]) -> PackedStringArray:
	var out := PackedStringArray()
	if rows.is_empty():
		return out
	var ending := _end_day_of(summary)
	var last_day := int(rows[rows.size() - 1]["day"])
	for window in RATIO_WINDOWS:
		var label := str(window[0])
		var from_day := int(window[1])
		var to_day := int(window[2])
		if label == "1-98":
			pass
		elif to_day == 0:
			if ending <= 0:
				continue
			to_day = ending
		elif ending > 0:
			to_day = mini(to_day, ending)
		if to_day > last_day or to_day - from_day + 1 < RATIO_MIN_DAYS:
			continue
		var counts := {}
		for row in rows:
			var day_n := int(row["day"])
			if day_n < from_day or day_n > to_day:
				continue
			for foe in _front_foes(str(row["front"])):
				counts[foe] = int(counts.get(foe, 0)) + 1
		var names: Array = counts.keys()
		names.sort_custom(func(a, b): return int(counts[a]) > int(counts[b]) or (int(counts[a]) == int(counts[b]) and str(a) < str(b)))
		for foe in names:
			out.append("walkfoe,%s,%s,%s,%d" % [hand, label, str(foe), int(counts[foe])])
	# 1막 창은 1막 끝까지라 2막 꼬리를 못 잰다(plan 102 2822): 99-198은 엔딩으로 자르지 않고, 마지막 날이 198 앞이면 줄 없음.
	var w_from := int(ACT2_FOE_WINDOW[1])
	var w_to := int(ACT2_FOE_WINDOW[2])
	if w_to <= last_day:
		var w_counts := {}
		for row in rows:
			var w_day := int(row["day"])
			if w_day < w_from or w_day > w_to:
				continue
			for foe in _front_foes(str(row["front"])):
				w_counts[foe] = int(w_counts.get(foe, 0)) + 1
		var w_names: Array = w_counts.keys()
		w_names.sort_custom(func(a, b): return int(w_counts[a]) > int(w_counts[b]) or (int(w_counts[a]) == int(w_counts[b]) and str(a) < str(b)))
		for foe in w_names:
			out.append("walkfoe,%s,%s,%s,%d" % [hand, str(ACT2_FOE_WINDOW[0]), str(foe), int(w_counts[foe])])
	# 3막 창도 엔딩으로 자르지 않는다(plan 204 3269): 마지막 날이 349 앞이면 줄 없음.
	var x_from := int(ACT3_FOE_WINDOW[1])
	var x_to := int(ACT3_FOE_WINDOW[2])
	if x_to <= last_day:
		var x_counts := {}
		for row in rows:
			var x_day := int(row["day"])
			if x_day < x_from or x_day > x_to:
				continue
			for foe in _front_foes(str(row["front"])):
				x_counts[foe] = int(x_counts.get(foe, 0)) + 1
		var x_names: Array = x_counts.keys()
		x_names.sort_custom(func(a, b): return int(x_counts[a]) > int(x_counts[b]) or (int(x_counts[a]) == int(x_counts[b]) and str(a) < str(b)))
		for foe in x_names:
			out.append("walkfoe,%s,%s,%s,%d" % [hand, str(ACT3_FOE_WINDOW[0]), str(foe), int(x_counts[foe])])
	return out


## walkfoeweek2,<손>,<상대>,<가장 많이 선 날 수>,<그 7일의 첫날>: from_day~to_day 안의 7일 미끄럼 창, 마지막 날이 to_day 앞이면 줄 없음(plan 102 2822).
static func foe_week_window_lines(hand: String, rows: Array[Dictionary], from_day: int, to_day: int, kind: String = "walkfoeweek2") -> PackedStringArray:
	var out := PackedStringArray()
	if rows.is_empty() or int(rows[rows.size() - 1]["day"]) < to_day:
		return out
	var present := {}
	for row in rows:
		var day_n := int(row["day"])
		if day_n < from_day or day_n > to_day:
			continue
		for foe in _front_foes(str(row["front"])):
			if not present.has(foe):
				var days: Array[int] = []
				days.resize(to_day + 1)
				days.fill(0)
				present[foe] = days
			var flags: Array[int] = present[foe]
			flags[day_n] = 1
	var names: Array = present.keys()
	names.sort()
	for foe in names:
		var flags: Array[int] = present[foe]
		var best := 0
		var best_start := from_day
		for start in range(from_day, maxi(from_day, to_day - 6) + 1):
			var total := 0
			for d in range(start, mini(start + 6, to_day) + 1):
				total += flags[d]
			if total > best:
				best = total
				best_start = start
		out.append("%s,%s,%s,%d,%d" % [kind, hand, str(foe), best, best_start])
	return out


## walkratio2,<손>,<창>,<손으로 짠 결투>,<결투>,<%> · walkgap2,<손>,<창>,<최대 연속>,<시작 날>: 막 끝으로 자르지 않는 창(plan 106 2863). 마지막 줄의 날이 창 끝 앞이면 그 창은 줄 없음.
static func act2_window_lines(hand: String, rows: Array[Dictionary], windows: Array = ACT2_CHAIN_WINDOWS) -> PackedStringArray:
	var out := PackedStringArray()
	if rows.is_empty():
		return out
	var last_day := int(rows[rows.size() - 1]["day"])
	for window in windows:
		var label := str(window[0])
		var from_day := int(window[1])
		var to_day := int(window[2])
		if to_day > last_day:
			continue
		var made := 0
		var fought := 0
		var best := 0
		var best_start := 0
		var run := 0
		var run_start := 0
		for row in rows:
			var day_n := int(row["day"])
			if day_n < from_day or day_n > to_day:
				continue
			made += int(row["made"])
			fought += int(row["fought"])
			if int(row["made"]) == 0:
				if run == 0:
					run_start = day_n
				run += 1
				if run > best:
					best = run
					best_start = run_start
			else:
				run = 0
		var percent := 0 if fought == 0 else roundi(100.0 * made / fought)
		out.append("walkratio2,%s,%s,%d,%d,%d" % [hand, label, made, fought, percent])
		out.append("walkgap2,%s,%s,%d,%d" % [hand, label, best, best_start])
	return out


## walkratioact,<손>,<막>,<첫날>-<끝 날>,<손으로 짠 결투>,<결투>,<%>: 막 a>=2마다, 끝 날이 0(안 끝남)이면 줄 없음 — plan 131 3197.
static func act_ratio_lines(hand: String, rows: Array[Dictionary], summary: Array[Dictionary]) -> PackedStringArray:
	var out := PackedStringArray()
	var max_act := 1
	for entry in summary:
		max_act = maxi(max_act, int(entry.get("act", 1)))
	for act_n in range(2, max_act + 1):
		var end_day := _act_end_day_of(summary, act_n)
		if end_day <= 0:
			continue
		var first_day := 0
		for entry in summary:
			if int(entry.get("act", 1)) == act_n:
				first_day = int(entry["first"])
				break
		var made := 0
		var fought := 0
		for row in rows:
			var day_n := int(row["day"])
			if day_n >= first_day and day_n <= end_day:
				made += int(row["made"])
				fought += int(row["fought"])
		var percent := 0 if fought == 0 else roundi(100.0 * made / fought)
		out.append("walkratioact,%s,%d,%d-%d,%d,%d,%d" % [hand, act_n, first_day, end_day, made, fought, percent])
	return out


## walkfoeweek,<손>,<상대>,<가장 많이 선 날 수>,<그 7일의 첫날>: 1일차~엔딩(없으면 마지막 날)의 7일 미끄럼 창, 하루에 둘이어도 하루(plan 081 2318).
static func foe_week_lines(hand: String, rows: Array[Dictionary], summary: Array[Dictionary]) -> PackedStringArray:
	var out := PackedStringArray()
	if rows.is_empty():
		return out
	var limit := _end_day_of(summary)
	if limit <= 0:
		limit = int(rows[rows.size() - 1]["day"])
	var present := {}
	for row in rows:
		var day_n := int(row["day"])
		if day_n < 1 or day_n > limit:
			continue
		for foe in _front_foes(str(row["front"])):
			if not present.has(foe):
				var days: Array[int] = []
				days.resize(limit + 1)
				days.fill(0)
				present[foe] = days
			var flags: Array[int] = present[foe]
			flags[day_n] = 1
	var names: Array = present.keys()
	names.sort()
	for foe in names:
		var flags: Array[int] = present[foe]
		var best := 0
		var best_start := 1
		for start in range(1, maxi(1, limit - 6) + 1):
			var total := 0
			for d in range(start, mini(start + 6, limit) + 1):
				total += flags[d]
			if total > best:
				best = total
				best_start = start
		out.append("walkfoeweek,%s,%s,%d,%d" % [hand, str(foe), best, best_start])
	return out


## walkfoesum,<손>,<창>,<walkfoe 합>,<walkratio 결투 수>,SAME|DIFF: 두 줄 묶음의 창마다 한 줄(plan 081 2318).
static func foe_sum_lines(hand: String, foe: PackedStringArray, ratio: PackedStringArray) -> PackedStringArray:
	var out := PackedStringArray()
	var sums := {}
	for line in foe:
		var f := line.split(",")
		if f.size() >= 5 and f[0] == "walkfoe":
			sums[f[2]] = int(sums.get(f[2], 0)) + int(f[4])
	for line in ratio:
		var r := line.split(",")
		if r.size() < 6 or r[0] != "walkratio":
			continue
		var label := r[2]
		var fought := int(r[4])
		var total := int(sums.get(label, 0))
		out.append("walkfoesum,%s,%s,%d,%d,%s" % [hand, label, total, fought, "SAME" if total == fought else "DIFF"])
	return out


## walkgap,<손>,<최대 연속 일수>,<시작 날>: 손으로 짠 판을 치르지 않은 날이 이어진 최대(1일차 ~ 엔딩 또는 마지막 날).
static func gap_line(hand: String, rows: Array[Dictionary], summary: Array[Dictionary]) -> String:
	var limit := _end_day_of(summary)
	if limit <= 0 and not rows.is_empty():
		limit = int(rows[rows.size() - 1]["day"])
	var best := 0
	var best_start := 0
	var run := 0
	var run_start := 0
	for row in rows:
		var day_n := int(row["day"])
		if day_n > limit:
			break
		if int(row["made"]) == 0:
			if run == 0:
				run_start = day_n
			run += 1
			if run > best:
				best = run
				best_start = run_start
		else:
			run = 0
	return "walkgap,%s,%d,%d" % [hand, best, best_start]


## walkgapwin,<손>,<창>,<최대 연속 일수>,<시작 날>: ratio_lines와 같은 창 자르기로 손으로 짠 판이 없던 날의 최대 연속(plan 076c 2106).
static func gap_window_lines(hand: String, rows: Array[Dictionary], summary: Array[Dictionary]) -> PackedStringArray:
	var out := PackedStringArray()
	if rows.is_empty():
		return out
	var ending := _end_day_of(summary)
	var last_day := int(rows[rows.size() - 1]["day"])
	for window in RATIO_WINDOWS:
		var label := str(window[0])
		var from_day := int(window[1])
		var to_day := int(window[2])
		if label == "1-98":
			pass
		elif to_day == 0:
			if ending <= 0:
				continue
			to_day = ending
		elif ending > 0:
			to_day = mini(to_day, ending)
		if to_day > last_day or to_day - from_day + 1 < RATIO_MIN_DAYS:
			continue
		var best := 0
		var best_start := 0
		var run := 0
		var run_start := 0
		for row in rows:
			var day_n := int(row["day"])
			if day_n < from_day or day_n > to_day:
				continue
			if int(row["made"]) == 0:
				if run == 0:
					run_start = day_n
				run += 1
				if run > best:
					best = run
					best_start = run_start
			else:
				run = 0
		out.append("walkgapwin,%s,%s,%d,%d" % [hand, label, best, best_start])
	return out


## walkqueue,<손>,<최댓값>,<그날>: 폐점 뒤 아직 안 한 선 이야기 수의 최대와 그 첫날.
static func queue_line(hand: String, rows: Array[Dictionary]) -> String:
	var best := 0
	var best_day := 0
	for row in rows:
		if int(row["queue"]) > best:
			best = int(row["queue"])
			best_day = int(row["day"])
	return "walkqueue,%s,%d,%d" % [hand, best, best_day]


## walknews,<손>,<날>,<id>: 폐점 카드에 소식이 선 날마다(plan 077 2121). 카드의 글이 소식 목록의 어느 줄인지 글로 찾는다.
static func news_lines(hand: String, rows: Array[Dictionary], news: Array) -> PackedStringArray:
	var out := PackedStringArray()
	for row in rows:
		if not row.has("news"):
			continue
		var text := str(row["news"])
		if text.is_empty():
			continue
		var found := "?"
		for entry in news:
			var item := entry as StoryNews
			if item != null and item.text == text:
				found = String(item.id)
				break
		out.append("walknews,%s,%d,%s" % [hand, int(row["day"]), found])
	return out


## walkcameo,<손>,<날>,<장 id>,<끝>,<증인 줄 표시 |또는 ->: 장이 끝난 날마다(plan 088 2648).
static func cameo_lines(hand: String, rows: Array[Dictionary]) -> PackedStringArray:
	var out := PackedStringArray()
	for row in rows:
		if not row.has("cameo"):
			continue
		var info: Dictionary = row["cameo"]
		var flags_text := "-"
		if not (info["flags"] as PackedStringArray).is_empty():
			flags_text = "|".join(info["flags"] as PackedStringArray)
		out.append("walkcameo,%s,%d,%s,%s,%s" % [hand, int(row["day"]), str(info["chapter"]), str(info["end"]), flags_text])
	return out


## walkinterlude,<손>,<날 + 1>,<끝>,<막간 줄 표시 |또는 ->: 막간이 선 장이 끝난 날의 다음 날 아침(plan 072 2699).
static func interlude_lines(hand: String, rows: Array[Dictionary]) -> PackedStringArray:
	var out := PackedStringArray()
	for row in rows:
		if not row.has("interlude"):
			continue
		var info: Dictionary = row["interlude"]
		var flags_text := "-"
		if not (info["flags"] as PackedStringArray).is_empty():
			flags_text = "|".join(info["flags"] as PackedStringArray)
		out.append("walkinterlude,%s,%d,%s,%s" % [hand, int(row["day"]) + 1, str(info["end"]), flags_text])
	return out


## walkchain,<손>,<연계>,<첫 판의 날>,<매듭의 날>: 일정의 연계마다(id 차례). 0은 없음.
static func chain_lines(hand: String, rows: Array[Dictionary], tales: Array) -> PackedStringArray:
	var out := PackedStringArray()
	var ids := PackedStringArray()
	for entry in tales:
		var tale := entry as TaleData
		if tale != null and tale.chain != &"" and not ids.has(String(tale.chain)):
			ids.append(String(tale.chain))
	ids.sort()
	for chain_id in ids:
		var first_day := 0
		var knot_day := 0
		for row in rows:
			if first_day == 0:
				for tale_id in row["stood_tales"] as Array:
					for entry in tales:
						var tale := entry as TaleData
						if tale != null and String(tale.id) == str(tale_id) and String(tale.chain) == chain_id:
							first_day = int(row["day"])
			if knot_day == 0 and StoryLine.knotted(PackedStringArray(row["flags"]), tales, int(row["day"])).has(chain_id):
				knot_day = int(row["day"])
		out.append("walkchain,%s,%s,%d,%d" % [hand, chain_id, first_day, knot_day])
	return out


## walkmoney,<손>,<날>,<소지금>: 7 · 14 · 21 …일차 폐점 뒤.
static func money_lines(hand: String, rows: Array[Dictionary]) -> PackedStringArray:
	var out := PackedStringArray()
	for row in rows:
		if int(row["day"]) % 7 == 0:
			out.append("walkmoney,%s,%d,%d" % [hand, int(row["day"]), int(row["money"])])
	return out


## 089 2672 사는 손의 세 줄(-Shop일 때만): walkbuy · walkshop(7일마다 + 66일차) · walkshopend.
static func shop_lines(hand: String, policy: String, rows: Array[Dictionary]) -> PackedStringArray:
	var out := PackedStringArray()
	if rows.is_empty():
		return out
	var catalog := load(Session.CATALOG_PATH) as UpgradeCatalog
	var first_new := 0
	for row in rows:
		var d := int(row["day"])
		for buy in row["buys"] as Array:
			out.append("walkbuy,%s,%d,%s,%d,%d" % [hand, d, str(buy["id"]), int(buy["price"]), int(buy["money"])])
			if first_new == 0 and not OLD_SHOP_IDS.has(str(buy["id"])):
				first_new = d
		if d % 7 == 0 or d == 66:
			out.append("walkshop,%s,%d,%d,%d,%d,%d" % [hand, d, int(row["money"]), int(row["owned_lasting"]), int(row["open_lasting"]), int(row["daily_nights"])])
	# 1막 끝(66일차)에 열려 있던 것을 기준으로 다 산 날과 못 산 수를 센다.
	var ref: Dictionary = rows[mini(65, rows.size() - 1)]
	var target: Array = ref["open_ids"]
	var all_day := 0
	if not target.is_empty():
		for row in rows:
			var have: Array = row["owned_ids"]
			var every := true
			for id in target:
				if not have.has(id):
					every = false
			if every:
				all_day = int(row["day"])
				break
	var left := 0
	var left_sum := 0
	for id in target:
		if not (ref["owned_ids"] as Array).has(id):
			left += 1
			var found: UpgradeData = catalog.find(StringName(id)) if catalog != null else null
			if found != null:
				left_sum += found.price
	var final_open: Array = rows[rows.size() - 1]["open_ids"]
	var locked := 0
	if catalog != null:
		for upgrade in catalog.upgrades:
			if not upgrade.daily and not final_open.has(String(upgrade.id)):
				locked += 1
	out.append("walkshopend,%s,%s,%s,%d,%d,%s,%d" % [hand, policy, str(all_day) if all_day > 0 else "-", left, left_sum, str(first_new) if first_new > 0 else "-", locked])
	return out


## 090 2685 견습의 두 줄(-Shop일 때만): walkapp(들인 다음 날부터 7일마다 + 마지막 날) · walkappend.
## walkappend 끝의 두 칸(정보): 일한 날의 profit 합(견습 몫 포함) · 일한 날의 순몫(몫-품삯) 합 — 견습 없는 하루 순이익 = (앞 - 뒤) / 일한 날.
static func apprentice_lines(hand: String, rows: Array[Dictionary]) -> PackedStringArray:
	var out := PackedStringArray()
	var open_day := 0
	var hire_day := 0
	var drill_day := 0
	var worked := 0
	var rested := 0
	var jobs_sum := 0
	var done_sum := 0
	var pay_sum := 0
	var wage_sum := 0
	var profit_sum := 0
	var last_day := int(rows[rows.size() - 1]["day"]) if not rows.is_empty() else 0
	for row in rows:
		var d := int(row["day"])
		if open_day == 0 and (row["open_ids"] as Array).has(APPRENTICE_HIRE_ID):
			open_day = d
		if hire_day == 0 and (row["owned_ids"] as Array).has(APPRENTICE_HIRE_ID):
			hire_day = d
		if drill_day == 0 and (row["owned_ids"] as Array).has(APPRENTICE_DRILL_ID):
			drill_day = d
		var app: Dictionary = row["app"]
		if not app.is_empty():
			var jobs: Array = app.get("jobs", [])
			worked += 1
			if jobs.is_empty():
				rested += 1
			jobs_sum += jobs.size()
			for job in jobs:
				if bool((job as Dictionary).get("done", false)):
					done_sum += 1
			pay_sum += int(app.get("pay", 0))
			wage_sum += int(app.get("wage", 0))
			profit_sum += int(row["profit"])
		if hire_day > 0 and d > hire_day and (d % 7 == 0 or d == last_day):
			out.append("walkapp,%s,%d,%d,%d,%d,%d" % [hand, d, jobs_sum, done_sum, pay_sum, wage_sum])
	var net_x10 := "-"
	if worked > 0:
		net_x10 = str(roundi(float(pay_sum - wage_sum) * 10.0 / worked))
	out.append("walkappend,%s,%s,%s,%s,%d,%d,%d,%d,%d,%d,%s,%d,%d" % [hand, str(open_day) if open_day > 0 else "-", str(hire_day) if hire_day > 0 else "-", str(drill_day) if drill_day > 0 else "-",
		worked, rested, jobs_sum, done_sum, pay_sum, wage_sum, net_x10, profit_sum, pay_sum - wage_sum])
	return out


## 108 2886 견습 둘째 · 숙소 뒤의 한 줄(-Shop일 때만): walkapp2 = 둘째 들인 날 · 숙소 날 · (둘째 뒤) 일한 날 · 맡음 · 셋을 맡은 날 · 몫 · 품삯 · 하루 순몫×10.
static func apprentice_second_line(hand: String, rows: Array[Dictionary]) -> String:
	var second_day := 0
	var lodging_day := 0
	var worked := 0
	var jobs_sum := 0
	var three := 0
	var pay_sum := 0
	var wage_sum := 0
	for row in rows:
		var d := int(row["day"])
		if second_day > 0 and d > second_day:
			var app: Dictionary = row["app"]
			if not app.is_empty():
				var jobs: Array = app.get("jobs", [])
				worked += 1
				jobs_sum += jobs.size()
				if jobs.size() >= 3:
					three += 1
				pay_sum += int(app.get("pay", 0))
				wage_sum += int(app.get("wage", 0))
		if second_day == 0 and (row["owned_ids"] as Array).has(APPRENTICE_SECOND_ID):
			second_day = d
		if lodging_day == 0 and (row["owned_ids"] as Array).has(APPRENTICE_LODGING_ID):
			lodging_day = d
	var net_x10 := "-"
	if worked > 0:
		net_x10 = str(roundi(float(pay_sum - wage_sum) * 10.0 / worked))
	return "walkapp2,%s,%s,%s,%d,%d,%d,%d,%d,%s" % [hand, str(second_day) if second_day > 0 else "-", str(lodging_day) if lodging_day > 0 else "-",
		worked, jobs_sum, three, pay_sum, wage_sum, net_x10]


## 108 2886 2막 물건: unlock_any나 unlock_flag에 2막 문 깃발이 든 물건의 id(목록 차례).
static func act2_item_ids(catalog: UpgradeCatalog) -> Array[String]:
	var out: Array[String] = []
	if catalog == null:
		return out
	var flag := StoryLine.act_flag(2)
	for upgrade in catalog.upgrades:
		if upgrade.unlock_flag == flag or upgrade.unlock_any.has(flag):
			out.append(String(upgrade.id))
	return out


## 108 2886 새 줄(-Shop일 때만) walkshopact: 2막 열린 날 · 2막 끝 날 · 끝 날에 못 산 수 · 값 합 · 처음 산 날 · 가장 비싼 것 말고 다 산 날 · 다 산 날 · 끝 날의 소지금. catalog가 null이면 실제 목록.
static func shop_act_line(hand: String, policy: String, rows: Array[Dictionary], act2_end: int, catalog: UpgradeCatalog = null) -> String:
	if catalog == null:
		catalog = load(Session.CATALOG_PATH) as UpgradeCatalog
	var ids := act2_item_ids(catalog)
	var lasting: Array[String] = []
	var priciest := ""
	var top_price := -1
	for id in ids:
		var found: UpgradeData = catalog.find(StringName(id))
		if found == null or found.daily:
			continue
		lasting.append(id)
		if found.price > top_price:
			top_price = found.price
			priciest = id
	var open_day := 0
	var first_buy := 0
	var rest_day := 0
	var all_day := 0
	var end_row: Dictionary = {}
	var act_flag := StoryLine.act_flag(2)
	for row in rows:
		var d := int(row["day"])
		if open_day == 0 and (row["flags"] as Array).has(act_flag):
			open_day = d
		var have: Array = row["owned_ids"]
		if not lasting.is_empty():
			var every := true
			var rest_every := true
			var any := false
			for id in lasting:
				if have.has(id):
					any = true
				else:
					every = false
					if id != priciest:
						rest_every = false
			if first_buy == 0 and any:
				first_buy = d
			if rest_day == 0 and rest_every and lasting.size() > 1:
				rest_day = d
			if all_day == 0 and every:
				all_day = d
		if act2_end > 0 and d == act2_end:
			end_row = row
	var left := "-"
	var left_sum := "-"
	var money_end := "-"
	if not end_row.is_empty():
		var n := 0
		var total := 0
		for id in lasting:
			if (end_row["open_ids"] as Array).has(id) and not (end_row["owned_ids"] as Array).has(id):
				n += 1
				total += (catalog.find(StringName(id)) as UpgradeData).price
		left = str(n)
		left_sum = str(total)
		money_end = str(int(end_row["money"]))
	return "walkshopact,%s,%s,%s,%s,%s,%s,%s,%s,%s,%s" % [hand, policy, str(open_day) if open_day > 0 else "-", str(act2_end) if act2_end > 0 else "-", left, left_sum,
		str(first_buy) if first_buy > 0 else "-", str(rest_day) if rest_day > 0 else "-", str(all_day) if all_day > 0 else "-", money_end]


static func band_key(hand: String) -> String:
	if hand == "half" or hand == "halfb":
		return "half"
	if hand == "always" or hand == "declinekey":
		return hand
	if hand == "fail" or hand == "failhurt":
		return "fail"
	return ""


## 띠는 장 id가 아니라 장의 자리(1장 = 목록의 첫 장)로 견준다 — 실제 장 id(sheath)와 시험용 ch1이 같은 띠를 쓴다(계획 066 1632).
static func band_slot(index: int) -> String:
	return "ch%d" % (index + 1)


## 첫날이 띠 [lo, hi]의 어디인가. 0은 장이 한 번도 안 열린 것.
static func band_verdict(day: int, lo: int, hi: int) -> String:
	if day <= 0:
		return "NEVER"
	if day < lo:
		return "EARLY"
	if day > hi:
		return "LATE"
	return "OK"


## 엔딩 줄은 장이 있는 걷기에만 선다(막 1의 마지막 장이 끝 — 1860 · 2810).
static func _has_last(summary: Array[Dictionary]) -> bool:
	return _last_index(summary) >= 0


static func _end_day_of(summary: Array[Dictionary]) -> int:
	var i := _last_index(summary)
	return 0 if i < 0 else int(summary[i]["end_day"])


## 108 v2: act가 같은 마지막 장의 끝난 날(없거나 안 끝났으면 0). _end_day_of는 막을 가리지 않는 기존 뜻 그대로.
static func _act_end_day_of(summary: Array[Dictionary], act: int) -> int:
	var found := 0
	for i in summary.size():
		if int(summary[i].get("act", 1)) == act:
			found = int(summary[i]["end_day"])
	return found


## 요약에서 act가 같은 마지막 장의 id, 없으면 빈 글(_last_of의 막 고르는 꼴).
static func _act_last_of(summary: Array[Dictionary], act: int) -> String:
	var found := ""
	for entry in summary:
		if int(entry.get("act", 1)) == act:
			found = str(entry["id"])
	return found


## band,<손>,<장>,<첫날>,<띠>,OK|EARLY|LATE|NEVER 와 엔딩 줄 band,<손>,end,<끝난 날>,<=<한도>,OK|LATE|NEVER. 띠가 없는 손은 줄이 없다.
static func band_lines(hand: String, summary: Array[Dictionary]) -> PackedStringArray:
	var out := PackedStringArray()
	var key := band_key(hand)
	if key == "":
		return out
	var table: Dictionary = BANDS[key]
	for i in summary.size():
		var id := band_slot(i)
		if not table.has(id):
			continue
		var limits: Array = table[id]
		var first := int(summary[i]["first"])
		out.append("band,%s,%s,%d,%d-%d,%s" % [hand, id, first, int(limits[0]), int(limits[1]), band_verdict(first, int(limits[0]), int(limits[1]))])
	if not _has_last(summary):
		return out
	var end_day := _end_day_of(summary)
	var limit := int(END_LIMITS[key])
	out.append("band,%s,end,%d,<=%d,%s" % [hand, end_day, limit, band_verdict(end_day, 1, limit)])
	return out


## 반반: half와 halfb 둘 다 띠 안일 때만 OK(결정 1591). band,half+halfb,<장>,<half 첫날>/<halfb 첫날>,<띠>,OK|NO.
static func half_pair_lines(a: Array[Dictionary], b: Array[Dictionary]) -> PackedStringArray:
	var out := PackedStringArray()
	var table: Dictionary = BANDS["half"]
	for i in a.size():
		var id := band_slot(i)
		if not table.has(id) or i >= b.size():
			continue
		var limits: Array = table[id]
		var fa := int(a[i]["first"])
		var fb := int(b[i]["first"])
		var ok := band_verdict(fa, int(limits[0]), int(limits[1])) == "OK" and band_verdict(fb, int(limits[0]), int(limits[1])) == "OK"
		out.append("band,half+halfb,%s,%d/%d,%d-%d,%s" % [id, fa, fb, int(limits[0]), int(limits[1]), "OK" if ok else "NO"])
	if not _has_last(a) or not _has_last(b):
		return out
	var limit := int(END_LIMITS["half"])
	var ea := _end_day_of(a)
	var eb := _end_day_of(b)
	var end_ok := band_verdict(ea, 1, limit) == "OK" and band_verdict(eb, 1, limit) == "OK"
	out.append("band,half+halfb,end,%d/%d,<=%d,%s" % [ea, eb, limit, "OK" if end_ok else "NO"])
	return out


## 걷기가 끝난 날 아직 안 끝난 첫 장과 그 장에 모자란 것. {chapter, missing}. 열려 있는데 못 끝낸 장이면 missing은 "열린 채".
static func blocked(rows: Array[Dictionary], chapters: Array[StoryChapter], tales: Array = []) -> Dictionary:
	if rows.is_empty():
		return {"chapter": "-", "missing": "-"}
	var last := rows[rows.size() - 1]
	var flags := PackedStringArray(last["flags"])
	for chapter in chapters:
		var st := StoryLine.state(flags, chapter.id)
		if str(st["state"]) == StoryLine.DONE:
			continue
		if str(st["state"]) == StoryLine.OPEN:
			return {"chapter": String(chapter.id), "missing": "열린 채"}
		var progress := StoryLine.progress(flags, chapters, int(last["day"]), int(last["reputation"]), tales)
		var parts := PackedStringArray()
		if not progress.is_empty():
			var rep_lack := int(progress["reputation_need"]) - int(progress["reputation"])
			var done_lack := int(progress["done_need"]) - int(progress["done"])
			var day_lack := int(progress["day_need"]) - (int(last["day"]) + 1)
			if rep_lack > 0:
				parts.append("평판 %d 모자람" % rep_lack)
			if done_lack > 0:
				parts.append("해낸 일 %d 모자람" % done_lack)
			if day_lack > 0:
				parts.append("날 %d 모자람" % day_lack)
			if not progress.is_empty() and int(progress["knots_need"]) > 0 and int(progress["knots"]) < int(progress["knots_need"]):
				parts.append("매듭 %d 모자람" % (int(progress["knots_need"]) - int(progress["knots"])))
		return {"chapter": String(chapter.id), "missing": _dash(";".join(parts))}
	return {"chapter": "-", "missing": "-"}


## walksum 줄 뒤에 붙는 frame의 칸(key=value): delayed(밀린 이야기가 있던 날) · deferred(미뤄진 다시 온 이야기가 있던 날) · sameopp(같은 상대의 날)
## · overlap(마감 날과 열쇠 첫날이 겹친 날) · allbut(장마다 평판 · 해낸 수는 찼고 날만 막은 날) · sides(곁 이야기마다 첫날/선 날 수/못 만난 날 수)
## · ending(5장이 끝난 날, 0은 안 끝남) · blocked · missing · ch5(첫날/끝/끝난 날/첫날부터 끝까지의 날 수/열쇠가 선 날/진 판) · ch5limit(18일 · 아홉 번 안인가)
## · ch11 · ch11limit(막 2의 마지막 장으로 같은 꼴, 한도 19일 · 아홉 번 — 맨 끝 칸 둘, 계획 129 3172).
static func frame_summary(rows: Array[Dictionary], chapters: Array[StoryChapter], summary: Array[Dictionary], tales: Array = []) -> String:
	var delayed := 0
	var deferred := 0
	var same_opp := 0
	var overlap := 0
	var sides: Dictionary = {}
	for row in rows:
		var f: Dictionary = row["frame"]
		if not (f["pushed"] as PackedStringArray).is_empty():
			delayed += 1
		if not (f["deferred"] as PackedStringArray).is_empty():
			deferred += 1
		same_opp += int(f["same_opponent"])
		overlap += int(f["deadline_overlap"])
		for side in f["sides"] as Array:
			var side_row: Dictionary = side
			var id := str(side_row["id"])
			if not sides.has(id):
				sides[id] = {"first": 0, "stood": 0, "missed": 0}
			var acc: Dictionary = sides[id]
			if int(acc["first"]) == 0 and int(side_row["first"]) > 0:
				acc["first"] = int(side_row["first"])
			acc["stood"] = int(acc["stood"]) + int(side_row["stood"])
			acc["missed"] = int(acc["missed"]) + int(side_row["missed"])
	var allbut_parts := PackedStringArray()
	var ch5_text := "0/none/0/0/0/0"
	var ch5_limit := "-"
	var ch11_text := "0/none/0/0/0/0"
	var ch11_limit := "-"
	var act2_last := _act_last_of(summary, 2)
	for entry in summary:
		allbut_parts.append("%s:%d" % [entry["id"], int(entry["all_but"])])
		if str(entry["id"]) == _last_of(summary):
			var span := 0
			if int(entry["end_day"]) > 0 and int(entry["first"]) > 0:
				span = int(entry["end_day"]) - int(entry["first"])
			ch5_text = "%d/%s/%d/%d/%d/%d" % [int(entry["first"]), entry["end"], int(entry["end_day"]), span, int(entry["stood"]), int(entry["lost"])]
			if int(entry["end_day"]) > 0:
				ch5_limit = "OK" if span <= CH5_SPAN_LIMIT and int(entry["stood"]) <= CH5_STOOD_LIMIT else "OVER"
		if act2_last != "" and str(entry["id"]) == act2_last:
			var span11 := 0
			if int(entry["end_day"]) > 0 and int(entry["first"]) > 0:
				span11 = int(entry["end_day"]) - int(entry["first"])
			ch11_text = "%d/%s/%d/%d/%d/%d" % [int(entry["first"]), entry["end"], int(entry["end_day"]), span11, int(entry["stood"]), int(entry["lost"])]
			if int(entry["end_day"]) > 0:
				ch11_limit = "OK" if span11 <= CH11_SPAN_LIMIT and int(entry["stood"]) <= CH11_STOOD_LIMIT else "OVER"
	var side_parts := PackedStringArray()
	for side_id in sides:
		var side_acc: Dictionary = sides[side_id]
		side_parts.append("%s:%d/%d/%d" % [side_id, int(side_acc["first"]), int(side_acc["stood"]), int(side_acc["missed"])])
	var stuck := blocked(rows, chapters, tales)
	return ",delayed=%d,deferred=%d,sameopp=%d,overlap=%d,allbut=%s,sides=%s,ending=%d,blocked=%s,missing=%s,ch5=%s,ch5limit=%s,ch11=%s,ch11limit=%s" % [
		delayed, deferred, same_opp, overlap, _dash("|".join(allbut_parts)), _dash("|".join(side_parts)), _end_day_of(summary),
		stuck["chapter"], stuck["missing"], ch5_text, ch5_limit, ch11_text, ch11_limit]
