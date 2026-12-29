extends RefCounted
## 실제 일정(data/day_schedule.tres)을 날마다 걷는 도구(계획 065 결정 1591 · 1592 · 1594). 결투는 하지 않고 손이 기록 · 점수를 정한다.
## 기록 손(calm · hurt · decline)은 실제 조건이 채점하고, 점수 손(always · half · halfb · fail · failhurt)은 install_hand가 끼운 WalkScore가 채점한다.
## 두 갈래는 한 프로세스에 섞지 않는다(러너가 막는다): install_hand는 불러온 의뢰 자원을 고치므로 러너의 토큰으로만 한다.

const Session := preload("res://scripts/game_session.gd")

const Fixture := preload("res://tests/story_fixture.gd")
const Twin := preload("res://tests/twin_scripts.gd")
const Tables := preload("res://tests/story_tables.gd")

const RECORD_HANDS: Array[String] = ["calm", "hurt", "decline"]
## base의 기본 손. frame · only5의 손은 따로 둬서 base의 기본 걷기가 바뀌지 않는다.
const SCORE_HANDS: Array[String] = ["always", "half", "halfb", "fail", "failhurt"]
const FRAME_HANDS: Array[String] = ["declinekey"]
const FIVE_HANDS: Array[String] = ["ch5lose", "ch5losedecline", "ch5worst"]
## 064 결정 1570의 목표 띠(장의 첫날 [하한, 상한]). 손 이름 → 띠 열쇠: halfb는 half와 같은 띠, 늘 거절은 declinekey.
const BANDS := {
	"always": {"ch1": [5, 7], "ch2": [20, 23], "ch3": [33, 36], "ch4": [46, 50], "ch5": [60, 63]},
	"half": {"ch1": [5, 9], "ch2": [26, 32], "ch3": [40, 48], "ch4": [54, 64], "ch5": [68, 78]},
	"declinekey": {"ch1": [5, 7], "ch2": [20, 26], "ch3": [33, 40], "ch4": [46, 54], "ch5": [60, 68]},
	"fail": {"ch1": [1, 16], "ch2": [1, 34], "ch3": [1, 50], "ch4": [1, 66], "ch5": [1, 80]},
}
## 엔딩(5장이 끝난 날)이 이 날 안이어야 한다. 아래 한도는 bandend 줄이 쓴다(계획 075 결정 2038).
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
## 의뢰의 id → install_hand가 비우기 전의 덧조건 사본(R13a D6, 결정 5409). 걷기의 점수 · 골든은 이걸 안 읽고 board_meta만 읽는다.
static var _orig_modifiers: Dictionary = {}
## 의뢰의 id → board_meta 결과(조건이 바뀌지 않는 한 같은 값이라 한 번만 센다).
static var _meta_memo: Dictionary = {}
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
	return SCORE_HANDS.has(hand) or FRAME_HANDS.has(hand) or FIVE_HANDS.has(hand)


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
			remember_modifiers(commission)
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


## 덧조건의 원래 모양을 처음 한 번만 간직한다(install_hand가 비우기 앞).
static func remember_modifiers(commission: Commission) -> void:
	var key := commission.get_instance_id()
	if not _orig_modifiers.has(key):
		_orig_modifiers[key] = commission.modifiers.duplicate()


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


## 판의 뜻(R13a D1 · D4): 종류 · 평범한 판 · 게으른 손 대본 둘의 만점. 점수 손이 조건을 WalkScore로 바꿔도 original · 간직한 덧조건으로 읽는다.
static func board_meta(commission: Commission) -> Dictionary:
	if commission == null:
		return {}
	var key := commission.get_instance_id()
	if _meta_memo.has(key):
		return _meta_memo[key]
	var conds: Array = commission.conditions
	var mods: Array = commission.modifiers
	if conds.size() == 1 and conds[0] is WalkScore:
		var wrapped := conds[0] as WalkScore
		conds = wrapped.original
		if _orig_modifiers.has(key):
			mods = _orig_modifiers[key]
	var names: Array[String] = []
	for condition in conds:
		names.append(Twin.kind_name(condition as CommissionCondition))
	var kind := "NONE" if names.is_empty() else "+".join(PackedStringArray(names))
	var single := conds.size() == 1
	var plain := false
	# 5479: 짝 판(편 고르기)은 제 종류라 평범한 판으로 세지 않는다.
	if single and mods.is_empty() and commission.partner == null:
		if conds[0] is FirstBloodCondition:
			var first_blood := conds[0] as FirstBloodCondition
			# R13k2 5530: 가산(intent) · 첫 닿음이 있는 판은 평범하지 않다(점수 손이 WalkScore로 감싸도 original의 conds[0]에서 읽는다).
			plain = first_blood.risky_graze_penalty == 0 and commission.intent == null and first_blood.first_touch_parts.is_empty()
		elif conds[0] is TargetPartCondition:
			plain = (conds[0] as TargetPartCondition).graze_penalty <= 0 and commission.intent == null
	var posture := Twin.posture_of(commission)
	var side := Twin.side_of(commission)
	var meta := {"stem": _stem(commission), "kind": kind, "plain": plain,
		"fbtp": single and (conds[0] is FirstBloodCondition or conds[0] is TargetPartCondition),
		"mods": mods.size(), "extra": commission.extra_order != null, "pair": commission.partner != null,
		"lazy_a": Twin.perfect(conds, mods, Twin.events_a(posture, side, commission.opponent_wears_hat), commission.intent),
		"lazy_b": Twin.perfect(conds, mods, Twin.events_b(posture), commission.intent)}
	_meta_memo[key] = meta
	return meta


## 앞 count개 의뢰의 board_meta(_front와 같은 앞 셋).
static func _front_meta(data: DayData, count: int) -> Array:
	var out: Array = []
	for i in mini(count, data.commissions.size()):
		out.append(board_meta(data.commissions[i]))
	return out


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
	if FIVE_HANDS.has(hand):
		score = 0 if last_chapter != "" and key_chapter == last_chapter else WIN_SCORE
	elif hand == "always" or hand == "declinekey" or hand == "door":
		score = WIN_SCORE
	elif hand == "half":
		score = HALF_SCORE if settled % 2 == 0 else 0
	elif hand == "halfb":
		score = HALF_SCORE if settled % 2 == 1 else 0
	var reason := DuelTypes.EndReason.PLAYER_DEFEATED if hand == "failhurt" else DuelTypes.EndReason.TIME_UP
	return {"score": score, "record": _record(reason, score > 0)}


## 걷는 일정의 마지막 장 id(장이 없으면 빈 글 — 1860: 시험용 일정은 ch5, 실제 일정은 edict).
static func _last_chapter(schedule: DaySchedule) -> String:
	if schedule == null or schedule.chapters.is_empty():
		return ""
	return String(schedule.chapters[schedule.chapters.size() - 1].id)


## 요약(장 순서대로 선다)의 마지막 장 id, 없으면 빈 글.
static func _last_of(summary: Array[Dictionary]) -> String:
	return "" if summary.is_empty() else str(summary[summary.size() - 1]["id"])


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
	var last := _last_chapter(day.schedule)
	if hand == "ch5losedecline":
		return last != "" and key_chapter == last and int(StoryLine.state(day.flags, StringName(last))["losses"]) > 0
	if hand == "ch5worst":
		return last != "" and key_chapter == last and TaleLine.declines(day.flags, tale.id) < 2
	return false


## door 손이 지키는(돌려보내지 않는) 판의 줄기 — 이야기를 돌려보내면 플래그 길이 갈리고, 이네스의 판은 사다리를 바꾼다(5481).
const DOOR_KEEP_STEMS: Array[String] = ["first_blood", "feather_cut", "throw_match", "first_blood_again", "feather_cut_again"]
const DOOR_KEEP_PREFIXES: Array[String] = ["ines_", "sister_hat"]


## door 손이 지금 손님 c를 돌려보내는가(5481): c가 평범한 단골 판이고, 첫 흐린 카드(waiting[reachable])가 있고 그 판이 평범하지 않을 때.
static func door_declines(c: Commission, waiting: Array[Commission], reachable: int, schedule: DaySchedule) -> bool:
	if c == null or not bool(board_meta(c)["plain"]):
		return false
	if TaleLine.find(schedule.tales, c) != null:
		return false
	var stem := _stem(c)
	if DOOR_KEEP_STEMS.has(stem):
		return false
	for prefix in DOOR_KEEP_PREFIXES:
		if stem.begins_with(prefix):
			return false
	if reachable >= waiting.size():
		return false
	return not bool(board_meta(waiting[reachable])["plain"])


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
			var declines := _declines_now(day, hand, tale, key_chapter, day_number)
			if not declines and hand == "door" and tale == null:
				declines = door_declines(listed, day.waiting_guests(), day.reachable_waiting(), schedule)
			if declines:
				day.decline()
			else:
				if not book.has("fought_meta"):
					book["fought_meta"] = []
				(book["fought_meta"] as Array).append(board_meta(listed))
				day.accept()
				if tale != null:
					book["made"] = int(book["made"]) + 1
				var fight := _fight(hand, settled, not fought, key_chapter, _last_chapter(schedule))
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
static func walk(hand: String, days_total: int, errs: Array[String], built: DaySchedule = null) -> Array[Dictionary]:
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
	var reputation := 20
	var settled := 0
	for n in range(1, days_total + 1):
		var day := _day(schedule)
		var morning := _morning(n, flags_value, money, reputation)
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
		var built_clients := PackedStringArray()
		var built_meta: Array = []
		for commission in day.data.commissions:
			built_names.append(_stem(commission))
			# R14a(5568): 30일까지만 의뢰인 · 판의 뜻을 지어 둔다(자리 지도가 1~30일만 읽는다).
			if n <= SLOT_LAST_DAY:
				built_clients.append(commission.client_name if commission != null else "")
				built_meta.append(board_meta(commission))
		var morning_rep := day.reputation
		var guests := day.commission_count()
		var front := _front(day.data, n, economy.duels_per_day)
		var front_meta := _front_meta(day.data, economy.duels_per_day)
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
		var row := {"day": n, "morning_rep": morning_rep, "stars": reputation_rules.stars(morning_rep), "built": built_names, "front": front,
			"guests": guests, "fought": day.results.size(), "done_today": done, "injured": injured, "duel_cost": cost,
			"flags": sorted_flags, "money": money, "reputation": reputation}
		# 075 칸: walk_line · digest_line은 읽지 않는다(골든). 새 머리 줄만 읽는다.
		var closed_flags := PackedStringArray(sorted_flags)
		row["front_meta"] = front_meta
		row["built_clients"] = built_clients
		row["built_meta"] = built_meta
		row["fought_meta"] = book.get("fought_meta", [])
		row["made"] = int(book["made"])
		row["queue"] = TaleLine.waiting(schedule.tales, closed_flags, n)
		row["knots"] = StoryLine.knots(closed_flags, schedule.tales, n)
		row["stood_tales"] = book["stood_tales"]
		if frame:
			row["frame"] = _frame_close(info, book, morning_flags, PackedStringArray(sorted_flags), schedule, n, reputation)
			# 077 2121: 게임과 같은 길(closing_card)로 소식을 읽는다. walk_line · digest_line은 이 칸을 읽지 않는다(골든).
			var news_card := StoryText.closing_card(day.flags, schedule.chapters, n, day.reputation, day.closing_summary(), schedule.tales, schedule.news)
			row["news"] = str(news_card.get("news", ""))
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
		out.append({"id": id, "first": first, "end": end_text, "end_day": end_day, "stood": stood, "lost": lost, "all_but": all_but})
	return out


static func chapter_lines(hand: String, summary: Array[Dictionary]) -> PackedStringArray:
	var out := PackedStringArray()
	for entry in summary:
		out.append("walkchap,%s,%s,%d,%s,%d" % [hand, entry["id"], int(entry["first"]), entry["end"], int(entry["end_day"])])
	return out


## 계획 075 결정 2037의 새 머리 줄(점수 손만). 모두 walk_line · digest_line 밖이라 골든에 들지 않는다.
const RATIO_WINDOWS := [["1-end", 1, 0], ["1-98", 1, 98], ["15-34", 15, 34], ["35-54", 35, 54], ["55-74", 55, 74], ["75-end", 75, 0]]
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


## ---- R13a 판의 뜻 줄(결정 5406): 창은 날의 창 그대로(마지막 걸은 날 < 창 끝이면 안 냄, 엔딩 · 열흘 하한을 안 본다 — D3).
const MIX_WINDOWS := [["1-7", 1, 7], ["8-30", 8, 30], ["31-90", 31, 90], ["91-225", 91, 225]]
# R14a(5570): 20-30 창 — 판 R18의 답 전에 바꿀 수 있는 날(사용자 5564). gap_back_min은 이 창에만 낸다.
const REPEAT_WINDOWS := [["1-30", 1, 30], ["20-30", 20, 30], ["31-90", 31, 90], ["91-225", 91, 225]]
## 못 박은 값보다 나쁘면 실패하는 창(그 밖의 창은 늘 INFO).
const PIN_FAIL_WINDOWS := ["1-7", "8-30", "1-30", "20-30"]
## 못 박은 값(always 손, 결정 5407). 열쇠 "<창>|<잣대>" → 정수. 비면 UNPINNED만 내고 실패하지 않는다.
# R14a(5568 · 5570): 20-30 창과 door 손(맞붙은 셋)의 지금 값 — 래칫. 잣대(둘 · 이레)의 실패 문은 R14d가 걸었다(5585), 1-30은 R14e.
# R14d(5585): 20-30 창(두 손)의 repeat_max 2 · gap_min 7 · gap_back_min 7은 잣대 문 — 잰 값이 더 좋아도 잣대로 둔다(T643 ①).
# 결정 5407: 늘면 T584가 실패한다. R13i(5483)가 1~30일을 다시 깔고 2026-12-22의 값으로 조였다.
# R13k2(5530): 가산 · 첫 닿음 판이 평범에서 빠져 plain 8 → 6 · 20 → 14, 첫날 쌍둥이가 깨져 1-7 plain2 · twin_a 1 → 0.
# R13k3(5538): porter_bolt가 17 · 26일차 앞 셋에 들어 fbtp 36 → 34(어림 — 대금업자가 앞 셋에서 내려감) · repeated 9 → 10(두 번 선 판 하나 더).
const MIX_PINS := {
	"1-7|plain": 6, "1-7|fbtp": 11, "1-7|plain2": 0, "1-7|twin_a": 0, "1-7|twin_b": 0,
	"8-30|plain": 16, "8-30|fbtp": 37, "8-30|plain2": 0, "8-30|twin_a": 1, "8-30|twin_b": 0,
	"1-30|repeat_max": 5, "1-30|repeated": 10, "1-30|gap_min": 1,
	"20-30|repeat_max": 2, "20-30|repeated": 2, "20-30|gap_min": 7, "20-30|gap_back_min": 7,
	"door|1-30|repeat_max": 6, "door|1-30|repeated": 9, "door|1-30|gap_min": 1,
	"door|20-30|repeat_max": 2, "door|20-30|repeated": 2, "door|20-30|gap_min": 7, "door|20-30|gap_back_min": 7,
}
const REPEAT_TOP := 5


static func _metas(row: Dictionary, key := "front_meta") -> Array:
	var metas: Array = row.get(key, [])
	return metas


## R14a(5568): door 손의 셈 줄은 맞붙은 셋(fought_meta), 그 밖은 앞 셋 — relay_lines와 같은 규칙.
static func _meta_key(hand: String) -> String:
	return "fought_meta" if hand == "door" else "front_meta"


static var _fold_map: Dictionary = {}


## R14a(5569): 기억 사본 · 문 자리 사본의 이름을 S0 이름으로(같은 판 — E4). S1 사본(RECURRING_STEPS)은 접지 않는다.
static func fold_stem(stem: String) -> String:
	if _fold_map.is_empty():
		for entry in Tables.RECALL_COPIES:
			var recall: Dictionary = entry
			_fold_map[str(recall["copy"]).get_file().get_basename()] = str(recall["base"]).get_file().get_basename()
		for entry in Tables.DOOR_SLOTS:
			var slot: Dictionary = entry
			_fold_map[str(slot["before"]).get_file().get_basename()] = str(slot["same_as"]).get_file().get_basename()
	return str(_fold_map.get(stem, stem))


static func _window_rows(rows: Array[Dictionary], from_day: int, to_day: int) -> Array[Dictionary]:
	var out: Array[Dictionary] = []
	for row in rows:
		var day_n := int(row["day"])
		if day_n >= from_day and day_n <= to_day:
			out.append(row)
	return out


static func _reached(rows: Array[Dictionary], to_day: int) -> bool:
	return not rows.is_empty() and int(rows[rows.size() - 1]["day"]) >= to_day


static func _percent(part: int, total: int) -> int:
	return 0 if total == 0 else roundi(100.0 * part / total)


## 수 내림 · 이름 오름의 이름 목록(+로 시작하는 덧붙임 열쇠는 뺀다).
static func _count_order(counts: Dictionary) -> Array:
	var names: Array = []
	for name in counts.keys():
		if not str(name).begins_with("+"):
			names.append(name)
	names.sort_custom(func(a, b): return int(counts[a]) > int(counts[b]) or (int(counts[a]) == int(counts[b]) and str(a) < str(b)))
	return names


## walkkind,<손>,<창>,<종류>,<수>,<앞 셋 합>,<%>: 본 조건의 종류마다, 이어서 +mod · +extra · +pair(합에 안 듦).
static func kind_lines(hand: String, rows: Array[Dictionary]) -> PackedStringArray:
	var out := PackedStringArray()
	for window in MIX_WINDOWS:
		if not _reached(rows, int(window[2])):
			continue
		var counts := {}
		var total := 0
		var extras := {"+mod": 0, "+extra": 0, "+pair": 0}
		for row in _window_rows(rows, int(window[1]), int(window[2])):
			for meta in _metas(row):
				var m: Dictionary = meta
				total += 1
				var kind := str(m["kind"])
				counts[kind] = int(counts.get(kind, 0)) + 1
				if int(m["mods"]) > 0:
					extras["+mod"] = int(extras["+mod"]) + 1
				if bool(m["extra"]):
					extras["+extra"] = int(extras["+extra"]) + 1
				if bool(m["pair"]):
					extras["+pair"] = int(extras["+pair"]) + 1
		for named in _count_order(counts):
			out.append("walkkind,%s,%s,%s,%d,%d,%d" % [hand, str(window[0]), str(named), int(counts[named]), total, _percent(int(counts[named]), total)])
		for plus in ["+mod", "+extra", "+pair"]:
			out.append("walkkind,%s,%s,%s,%d,%d,%d" % [hand, str(window[0]), plus, int(extras[plus]), total, _percent(int(extras[plus]), total)])
	return out


static func _note_span(counts: Dictionary, first: Dictionary, last: Dictionary, name: String, day_n: int) -> void:
	counts[name] = int(counts.get(name, 0)) + 1
	if not first.has(name):
		first[name] = day_n
	last[name] = day_n


## walkkindspan,<손>,1-<L>,<종류>,<수>,<처음 날>,<마지막 날>: L = min(225, 마지막 걸은 날), 종류마다 + +extra · +pair.
static func kind_span_lines(hand: String, rows: Array[Dictionary]) -> PackedStringArray:
	var out := PackedStringArray()
	if rows.is_empty():
		return out
	var limit := mini(225, int(rows[rows.size() - 1]["day"]))
	var label := "1-%d" % limit
	var counts := {}
	var first := {}
	var last := {}
	for row in _window_rows(rows, 1, limit):
		var day_n := int(row["day"])
		for meta in _metas(row):
			var m: Dictionary = meta
			_note_span(counts, first, last, str(m["kind"]), day_n)
			if bool(m["extra"]):
				_note_span(counts, first, last, "+extra", day_n)
			if bool(m["pair"]):
				_note_span(counts, first, last, "+pair", day_n)
	var names := _count_order(counts)
	names.append_array(["+extra", "+pair"].filter(func(plus): return counts.has(plus)))
	for name in names:
		out.append("walkkindspan,%s,%s,%s,%d,%d,%d" % [hand, label, str(name), int(counts[name]), int(first[name]), int(last[name])])
	return out


## walkplain,<손>,<창>,<첫 피+지정 부위>,<평범한 판>,<앞 셋 합>,<첫 피+지정 부위 %>,<평범한 %>.
static func plain_lines(hand: String, rows: Array[Dictionary]) -> PackedStringArray:
	var out := PackedStringArray()
	for window in MIX_WINDOWS:
		if not _reached(rows, int(window[2])):
			continue
		var total := 0
		var fbtp := 0
		var plain := 0
		for row in _window_rows(rows, int(window[1]), int(window[2])):
			for meta in _metas(row):
				var m: Dictionary = meta
				total += 1
				fbtp += 1 if bool(m["fbtp"]) else 0
				plain += 1 if bool(m["plain"]) else 0
		out.append("walkplain,%s,%s,%d,%d,%d,%d,%d" % [hand, str(window[0]), fbtp, plain, total, _percent(fbtp, total), _percent(plain, total)])
	return out


## 창 안의 같은 판(줄기)이 선 날들. 같은 날 둘이면 그 날이 두 번 든다. 반환: distinct · repeated · max_n · gap(없으면 -1) · stems(둘 이상 선 줄기, 수 내림 · 이름 오름) · days.
## R14a(5568~5570): 줄기는 사본을 S0에 접은 이름, meta_key는 손의 셈 줄. back_from(1 이상 · from_day보다 작음)이면 back_from~to_day의 출현으로 gap_back(from_day~to_day의 출현마다 바로 앞 출현과의 간격 가운데 가장 작은 값, 없으면 -1)과 줄기별 gaps_back을 더한다.
static func _repeat_stats(rows: Array[Dictionary], from_day: int, to_day: int, meta_key := "front_meta", back_from := -1) -> Dictionary:
	var days_by := {}
	for row in _window_rows(rows, from_day, to_day):
		for meta in _metas(row, meta_key):
			var m: Dictionary = meta
			var stem := fold_stem(str(m["stem"]))
			if not days_by.has(stem):
				days_by[stem] = []
			(days_by[stem] as Array).append(int(row["day"]))
	var counts := {}
	var gaps := {}
	var repeated := 0
	var max_n := 0
	var gap := -1
	for stem in days_by.keys():
		var days: Array = days_by[stem]
		counts[stem] = days.size()
		max_n = maxi(max_n, days.size())
		if days.size() < 2:
			continue
		repeated += 1
		var own := int(days[1]) - int(days[0])
		for i in range(2, days.size()):
			own = mini(own, int(days[i]) - int(days[i - 1]))
		gaps[stem] = own
		gap = own if gap < 0 else mini(gap, own)
	var stems: Array = _count_order(counts).filter(func(stem): return gaps.has(stem))
	var gap_back := -1
	var gaps_back := {}
	if back_from >= 1 and back_from < from_day:
		var ext := {}
		for row in _window_rows(rows, back_from, to_day):
			for meta in _metas(row, meta_key):
				var m: Dictionary = meta
				var stem := fold_stem(str(m["stem"]))
				if not ext.has(stem):
					ext[stem] = []
				(ext[stem] as Array).append(int(row["day"]))
		for stem in ext.keys():
			var days: Array = ext[stem]
			for i in range(1, days.size()):
				if int(days[i]) < from_day:
					continue
				var back := int(days[i]) - int(days[i - 1])
				gaps_back[stem] = back if not gaps_back.has(stem) else mini(int(gaps_back[stem]), back)
				gap_back = back if gap_back < 0 else mini(gap_back, back)
	return {"distinct": days_by.size(), "repeated": repeated, "max_n": max_n, "gap": gap, "stems": stems, "days": days_by, "gaps": gaps, "gap_back": gap_back, "gaps_back": gaps_back}


## walkrepeatsum,<손>,<창>,<다른 판 수>,<둘 이상 선 판 수>,<한 판의 최다>,<가장 짧은 간격|-> 하나 + walkrepeat,<손>,<창>,<줄기>,<수>,<가장 짧은 간격>,<선 날 |> 위 다섯.
static func repeat_lines(hand: String, rows: Array[Dictionary]) -> PackedStringArray:
	var out := PackedStringArray()
	for window in REPEAT_WINDOWS:
		if not _reached(rows, int(window[2])):
			continue
		var stats := _repeat_stats(rows, int(window[1]), int(window[2]), _meta_key(hand))
		var gap_text :="-" if int(stats["gap"]) < 0 else str(int(stats["gap"]))
		out.append("walkrepeatsum,%s,%s,%d,%d,%d,%s" % [hand, str(window[0]), int(stats["distinct"]), int(stats["repeated"]), int(stats["max_n"]), gap_text])
		var stems: Array = stats["stems"]
		var days_by: Dictionary = stats["days"]
		var gaps: Dictionary = stats["gaps"]
		for i in mini(REPEAT_TOP, stems.size()):
			var stem: String = str(stems[i])
			var days: Array = days_by[stem]
			var day_text := PackedStringArray()
			for day_n in days:
				day_text.append(str(int(day_n)))
			out.append("walkrepeat,%s,%s,%s,%d,%d,%s" % [hand, str(window[0]), stem, days.size(), int(gaps[stem]), "|".join(day_text)])
	return out


## 한 날의 앞 셋 셈: plain · a · b · distinct(종류가 다 다르면 참) · kinds.
static func _day_counts(metas: Array) -> Dictionary:
	var plain := 0
	var lazy_a := 0
	var lazy_b := 0
	var kinds := {}
	var names := PackedStringArray()
	for meta in metas:
		var m: Dictionary = meta
		plain += 1 if bool(m["plain"]) else 0
		lazy_a += 1 if bool(m["lazy_a"]) else 0
		lazy_b += 1 if bool(m["lazy_b"]) else 0
		kinds[str(m["kind"])] = true
		names.append(str(m["kind"]))
	return {"plain": plain, "a": lazy_a, "b": lazy_b, "distinct": kinds.size() == metas.size(), "kinds": names}


## 창마다 날의 셈(walkday3과 walkpin이 같이 쓴다): days · distinct_days · plain2 · a2 · b2 · plain_max.
static func _day3_stats(rows: Array[Dictionary], from_day: int, to_day: int) -> Dictionary:
	var stats := {"days": 0, "distinct_days": 0, "plain2": 0, "a2": 0, "b2": 0, "plain_max": 0}
	for row in _window_rows(rows, from_day, to_day):
		var metas := _metas(row)
		if metas.is_empty():
			continue
		var counts := _day_counts(metas)
		stats["days"] = int(stats["days"]) + 1
		stats["distinct_days"] = int(stats["distinct_days"]) + (1 if bool(counts["distinct"]) else 0)
		stats["plain2"] = int(stats["plain2"]) + (1 if int(counts["plain"]) >= 2 else 0)
		stats["a2"] = int(stats["a2"]) + (1 if int(counts["a"]) >= 2 else 0)
		stats["b2"] = int(stats["b2"]) + (1 if int(counts["b"]) >= 2 else 0)
		stats["plain_max"] = maxi(int(stats["plain_max"]), int(counts["plain"]))
	return stats


## walkday3,<손>,<창>,<날 수>,<앞 셋의 종류가 다 다른 날>,<평범한 판 둘 이상인 날>,<A 만점 둘 이상인 날>,<B 만점 둘 이상인 날>,<하루 평범한 판 최다> + 1~30일 날마다 walkday3d,<손>,<날>,<종류|종류|종류>,<평범한 수>,<A 만점 수>,<B 만점 수>.
static func day3_lines(hand: String, rows: Array[Dictionary]) -> PackedStringArray:
	var out := PackedStringArray()
	for window in MIX_WINDOWS:
		if not _reached(rows, int(window[2])):
			continue
		var s := _day3_stats(rows, int(window[1]), int(window[2]))
		out.append("walkday3,%s,%s,%d,%d,%d,%d,%d,%d" % [hand, str(window[0]), int(s["days"]), int(s["distinct_days"]), int(s["plain2"]), int(s["a2"]), int(s["b2"]), int(s["plain_max"])])
	for row in _window_rows(rows, 1, 30):
		var metas := _metas(row)
		if metas.is_empty():
			continue
		var counts := _day_counts(metas)
		out.append("walkday3d,%s,%d,%s,%d,%d,%d" % [hand, int(row["day"]), "|".join(counts["kinds"] as PackedStringArray), int(counts["plain"]), int(counts["a"]), int(counts["b"])])
	return out


## key_prefix(R14a 5568): door 손은 "door|"가 열쇠 · 줄의 창 칸 앞에 붙는다. 실패 창 판단은 label만 본다.
static func _pin_row(label: String, measure: String, now: int, pins: Dictionary, lines: PackedStringArray, fail: PackedStringArray, lower_is_worse := false, key_prefix := "") -> void:
	var key := "%s%s|%s" % [key_prefix, label, measure]
	var now_text := "-" if now < 0 else str(now)
	var pin_text := "-"
	var state := "INFO"
	var pinned := pins.has(key)
	if pinned:
		pin_text = str(int(pins[key]))
	if PIN_FAIL_WINDOWS.has(label):
		if not pinned:
			state = "UNPINNED"
		elif now >= 0:
			var diff := now - int(pins[key])
			if lower_is_worse:
				diff = -diff
			state = "SAME" if diff == 0 else ("OVER" if diff > 0 else "UNDER")
	lines.append("walkpin,%s%s,%s,%s,%s,%s" % [key_prefix, label, measure, now_text, pin_text, state])
	if state == "OVER":
		fail.append("%s%s %s 지금 %s %s 못 박음 %s" % [key_prefix.replace("|", " "), label, measure, now_text, "<" if lower_is_worse else ">", pin_text])


## walkpin,<창>,<잣대>,<지금>,<못 박음|->,SAME|OVER|UNDER|UNPINNED|INFO (always만). 반환: {"lines": PackedStringArray, "fail": PackedStringArray}. 나빠짐(OVER)만 fail에 든다.
## R14a(5568): hand가 door면 맞붙은 셋(fought_meta)의 반복 줄만, 창 칸 앞에 "door|"를 붙여 낸다(평범 · 쌍둥이 줄은 walkrelay가 본다). 20-30 창은 gap_back_min(작을수록 나쁨)을 더한다(5570).
static func mix_pin_lines(rows: Array[Dictionary], pins: Dictionary = MIX_PINS, hand := "always") -> Dictionary:
	var lines := PackedStringArray()
	var fail := PackedStringArray()
	var is_door := hand == "door"
	var prefix := "door|" if is_door else ""
	for window in MIX_WINDOWS:
		if is_door or not _reached(rows, int(window[2])):
			continue
		var label := str(window[0])
		var fbtp := 0
		var plain := 0
		for row in _window_rows(rows, int(window[1]), int(window[2])):
			for meta in _metas(row):
				var m: Dictionary = meta
				fbtp += 1 if bool(m["fbtp"]) else 0
				plain += 1 if bool(m["plain"]) else 0
		var s := _day3_stats(rows, int(window[1]), int(window[2]))
		_pin_row(label, "plain", plain, pins, lines, fail)
		_pin_row(label, "fbtp", fbtp, pins, lines, fail)
		_pin_row(label, "plain2", int(s["plain2"]), pins, lines, fail)
		_pin_row(label, "twin_a", int(s["a2"]), pins, lines, fail)
		_pin_row(label, "twin_b", int(s["b2"]), pins, lines, fail)
	for window in REPEAT_WINDOWS:
		if not _reached(rows, int(window[2])):
			continue
		var label := str(window[0])
		var back_from := 1 if label == "20-30" else -1
		var stats := _repeat_stats(rows, int(window[1]), int(window[2]), _meta_key(hand), back_from)
		_pin_row(label, "repeat_max", int(stats["max_n"]), pins, lines, fail, false, prefix)
		_pin_row(label, "repeated", int(stats["repeated"]), pins, lines, fail, false, prefix)
		_pin_row(label, "gap_min", int(stats["gap"]), pins, lines, fail, true, prefix)
		if back_from >= 1:
			_pin_row(label, "gap_back_min", int(stats["gap_back"]), pins, lines, fail, true, prefix)
	return {"lines": lines, "fail": fail}


# ---------------------------------------------------------------- R14a 자리 지도 (결정 5568 · 5571 · 5572 — 골든 밖의 줄)
## walk가 의뢰인 · 판의 뜻(built_clients · built_meta)을 지어 두는 마지막 날이자 지도가 읽는 날.
const SLOT_LAST_DAY := 30
## 지도의 고정 단골(로드맵 R14b ⑤). 그 손의 1-30 셈 줄에서 SLOT_MIN번 이상 선 줄기가 더해진다(5572).
const SLOT_REGULARS: Array[String] = ["first_blood_usurer", "legs_only", "milliner_hold", "throw_bet"]
const SLOT_MIN := 3
## 한 의뢰는 한 창에서 둘까지, 이레 띄워서(사용자 5566). 이번에는 재기만 한다.
const SLOT_CAP := 2
const SLOT_GAP := 7


## 날 → {"stems": 그날 날 파일 목록의 이름들, "tail": 꼬리 파일인가}. walkslot의 출처(day · tail · story)를 가르는 바탕.
static func day_file_stems(schedule: DaySchedule, last_day: int) -> Dictionary:
	var out := {}
	for n in range(1, last_day + 1):
		var data := schedule.day_for(n)
		if data == null:
			continue
		var stems := PackedStringArray()
		for commission in data.commissions:
			stems.append(_stem(commission))
		out[n] = {"stems": stems, "tail": data.resource_path.contains("/tail")}
	return out


static func _slot_source(day_files: Dictionary, day_n: int, title: String, stem: String) -> String:
	if title != stem:
		return "copy"
	var entry: Dictionary = day_files.get(day_n, {})
	if entry.is_empty() or not PackedStringArray(entry["stems"]).has(title):
		return "story"
	return "tail" if bool(entry["tail"]) else "day"


static func _app_before(a: Dictionary, b: Dictionary) -> bool:
	if int(a["day"]) != int(b["day"]):
		return int(a["day"]) < int(b["day"])
	return int(a["slot"]) < int(b["slot"])


## built에서 title이 nth(0부터)번째로 나오는 자리(1부터), 없으면 0.
static func _nth_slot(built: PackedStringArray, title: String, nth: int) -> int:
	var seen := 0
	for i in built.size():
		if built[i] == title:
			if seen == nth:
				return i + 1
			seen += 1
	return 0


## D4: 선 날 days(오름차순)를 가장 이른 것부터 남기는 탐욕 — 창 안에서 SLOT_CAP까지, 앞서 남긴 출현에서 SLOT_GAP일 이상. 못 남긴 날(어긴 자리)을 낸다.
## fixed_before면 창 앞(from_day 전)의 출현은 모두 남긴 것으로 치고 마지막 날만 이레의 앞 자리로 쓴다(둘에는 세지 않는다).
static func _slot_violation_days(days: Array, from_day: int, to_day: int, fixed_before: bool) -> Array[int]:
	var out: Array[int] = []
	var last := -1000
	if fixed_before:
		for d in days:
			if int(d) < from_day:
				last = maxi(last, int(d))
	var kept := 0
	for d in days:
		var day_n := int(d)
		if day_n < from_day or day_n > to_day:
			continue
		if kept < SLOT_CAP and day_n - last >= SLOT_GAP:
			kept += 1
			last = day_n
		else:
			out.append(day_n)
	return out


## D4의 위 한계: 어긴 자리를 날 차례로, 가장 이른 짝 없는 자리에 이레 이상 뒤의 가장 이른 짝 없는 자리를 붙인다 — 묶음 수(= 새 판 수).
static func _slot_pair_groups(days: Array[int]) -> int:
	var ordered: Array = days.duplicate()
	ordered.sort()
	var used: Array[bool] = []
	used.resize(ordered.size())
	used.fill(false)
	var groups := 0
	for i in ordered.size():
		if used[i]:
			continue
		used[i] = true
		groups += 1
		for j in range(i + 1, ordered.size()):
			if not used[j] and int(ordered[j]) - int(ordered[i]) >= SLOT_GAP:
				used[j] = true
				break
	return groups


static func _stem_counts(metas: Array) -> Dictionary:
	var out := {}
	for meta in metas:
		var m: Dictionary = meta
		var stem := fold_stem(str(m["stem"]))
		out[stem] = int(out.get(stem, 0)) + 1
	return out


static func _dash_int(value: int) -> String:
	return "-" if value < 0 else str(value)


## 자리 지도(R14a): walkslot · walkslotsum · walkslotneed · walkfrontonly · walkclient · walkclientsum · walkclientneed. 1~30일을 못 걸었으면 빈 결과.
## 셈 줄은 repeat_lines와 같다(door는 fought_meta, 줄기는 사본을 S0에 접은 이름). day_files는 day_file_stems의 결과.
static func slot_lines(hand: String, rows: Array[Dictionary], day_files: Dictionary) -> PackedStringArray:
	var out := PackedStringArray()
	if not _reached(rows, SLOT_LAST_DAY):
		return out
	var meta_key := _meta_key(hand)
	var win := _window_rows(rows, 1, SLOT_LAST_DAY)
	# 출현: 줄기 → [{day, slot, source, name}]. 자리는 그날 built의 몇째(같은 이름이 둘이면 앞에서부터 안 쓴 것).
	var apps := {}
	for row in win:
		var day_n := int(row["day"])
		var built := PackedStringArray(row.get("built", PackedStringArray()))
		var used := {}
		for meta in _metas(row, meta_key):
			var m: Dictionary = meta
			var title := str(m["stem"])
			var stem := fold_stem(title)
			var nth := int(used.get(title, 0))
			used[title] = nth + 1
			if not apps.has(stem):
				apps[stem] = []
			(apps[stem] as Array).append({"day": day_n, "slot": _nth_slot(built, title, nth), "source": _slot_source(day_files, day_n, title, stem), "name": title})
	var counts := {}
	var days_of := {}
	for stem in apps.keys():
		var list: Array = apps[stem]
		list.sort_custom(_app_before)
		var days: Array = []
		for app in list:
			days.append(int((app as Dictionary)["day"]))
		counts[stem] = list.size()
		days_of[stem] = days
	# 날 목록(built)에 선 날 · 의뢰인 · 본 조건 종류(앞 셋 밖의 판 포함).
	var built_days := {}
	var client_of := {}
	var kind_of := {}
	for row in win:
		var day_n := int(row["day"])
		var built := PackedStringArray(row.get("built", PackedStringArray()))
		var built_clients := PackedStringArray(row.get("built_clients", PackedStringArray()))
		var built_meta: Array = row.get("built_meta", [])
		for i in built.size():
			var stem := fold_stem(built[i])
			if not built_days.has(stem):
				built_days[stem] = {}
			(built_days[stem] as Dictionary)[day_n] = true
			if i < built_clients.size() and built_clients[i] != "" and not client_of.has(stem):
				client_of[stem] = built_clients[i]
			if i < built_meta.size() and not kind_of.has(stem) and not (built_meta[i] as Dictionary).is_empty():
				kind_of[stem] = str((built_meta[i] as Dictionary).get("kind", "-"))
	# 지도의 줄기(D5): 고정 넷 + 셋 이상 선 줄기.
	var map_counts := {}
	for stem in counts.keys():
		if int(counts[stem]) >= SLOT_MIN:
			map_counts[stem] = int(counts[stem])
	for fixed in SLOT_REGULARS:
		if not map_counts.has(fixed):
			map_counts[fixed] = int(counts.get(fixed, 0))
	var map_stems := _count_order(map_counts)
	# walkslot은 둘 이상 선 줄기 + 고정 넷(지도 밖 둘 선 줄기도 자리를 본다).
	var slot_counts := {}
	for stem in counts.keys():
		if int(counts[stem]) >= 2:
			slot_counts[stem] = int(counts[stem])
	for fixed in SLOT_REGULARS:
		if not slot_counts.has(fixed):
			slot_counts[fixed] = int(counts.get(fixed, 0))
	for stem in _count_order(slot_counts):
		for app in apps.get(stem, []):
			var a: Dictionary = app
			out.append("walkslot,%s,%s,%d,%d,%s,%s" % [hand, stem, int(a["day"]), int(a["slot"]), a["source"], a["name"]])
	var back := _repeat_stats(rows, 20, 30, meta_key, 1)
	var gaps_back: Dictionary = back["gaps_back"]
	for stem in map_stems:
		var days: Array = days_of.get(stem, [])
		var n_early := 0
		var last_early := -1
		var n_late := 0
		var gap_all := -1
		for i in days.size():
			var d := int(days[i])
			if d <= 19:
				n_early += 1
				last_early = maxi(last_early, d)
			else:
				n_late += 1
			if i > 0:
				gap_all = d - int(days[i - 1]) if gap_all < 0 else mini(gap_all, d - int(days[i - 1]))
		var first_place := 20 if last_early < 0 else maxi(20, last_early + SLOT_GAP)
		var place_text := "-" if first_place > 30 else str(first_place)
		var room := 0 if first_place > 30 else (2 if first_place + SLOT_GAP <= 30 else 1)
		var bad_late := _slot_violation_days(days, 20, 30, true).size()
		var bad_early := _slot_violation_days(days, 1, 19, false).size()
		var bad_all := _slot_violation_days(days, 1, 30, false).size()
		var built_n := (built_days[stem] as Dictionary).size() if built_days.has(stem) else 0
		out.append("walkslotsum,%s,%s,%d,%d,%s,%d,%s,%s,%s,%d,%d,%d,%d,%d,%s" % [hand, stem, days.size(), n_early, _dash_int(last_early), n_late,
			_dash_int(gap_all), _dash_int(int(gaps_back.get(stem, -1))), place_text, room, bad_late, bad_early, bad_all, built_n, str(client_of.get(stem, "-"))])
	# 창마다 새 판 어림(D4) — 모든 줄기(지도 밖 포함)의 어긴 자리.
	for window in [["20-30", 20, 30, true], ["1-19", 1, 19, false], ["1-30", 1, 30, false]]:
		var from_day := int(window[1])
		var to_day := int(window[2])
		var seats := 0
		var story := 0
		var bad_days: Array[int] = []
		for stem in apps.keys():
			for app in apps[stem] as Array:
				var a: Dictionary = app
				if int(a["day"]) >= from_day and int(a["day"]) <= to_day:
					seats += 1
					story += 1 if str(a["source"]) == "story" else 0
			bad_days.append_array(_slot_violation_days(days_of[stem], from_day, to_day, bool(window[3])))
		var only_after := 0
		for stem in built_days.keys():
			if counts.has(stem):
				continue
			for d in (built_days[stem] as Dictionary).keys():
				if int(d) >= from_day and int(d) <= to_day:
					only_after += 1
					break
		out.append("walkslotneed,%s,%s,%d,%d,%d,%d,%d,%d" % [hand, str(window[0]), seats, story, bad_days.size(), ceili(bad_days.size() / 2.0), _slot_pair_groups(bad_days), only_after])
	# 앞 셋에는 있는데 이 손의 셈 줄에는 없는 출현(door가 카운터에서 듣고 안 싸운 판).
	var front_only := 0
	for row in win:
		var front_counts := _stem_counts(_metas(row, "front_meta"))
		var own_counts := _stem_counts(_metas(row, meta_key))
		for stem in front_counts.keys():
			front_only += maxi(0, int(front_counts[stem]) - int(own_counts.get(stem, 0)))
	out.append("walkfrontonly,%s,%d" % [hand, front_only])
	# 단골 의뢰인(D5): 지도 줄기의 의뢰인마다, 그 의뢰인의 1~30일 날 목록 전체의 판.
	var clients: Array[String] = []
	for stem in map_stems:
		var who := str(client_of.get(stem, ""))
		if who != "" and not clients.has(who):
			clients.append(who)
	var need_late := 0
	var need_early := 0
	for who in clients:
		var own := {}
		for stem in built_days.keys():
			if str(client_of.get(stem, "")) == who:
				own[stem] = int(counts.get(stem, 0))
		var total := 0
		var kinds := {}
		var sum_late := 0
		var sum_early := 0
		for stem in _count_order(own):
			var kind := str(kind_of.get(stem, "-"))
			kinds[kind] = true
			total += int(own[stem])
			var days: Array = days_of.get(stem, [])
			sum_late += _slot_violation_days(days, 20, 30, true).size()
			sum_early += _slot_violation_days(days, 1, 19, false).size()
			out.append("walkclient,%s,%s,%s,%s,%d,%d" % [hand, who, stem, kind, int(own[stem]), (built_days[stem] as Dictionary).size()])
		out.append("walkclientsum,%s,%s,%d,%d,%d,%d,%d" % [hand, who, total, own.size(), kinds.size(), sum_late, sum_early])
		need_late += 1 if sum_late > 0 else 0
		need_early += 1 if sum_early > 0 else 0
	out.append("walkclientneed,%s,%d,%d" % [hand, need_late, need_early])
	return out


## R13i의 문(5480 — 값은 임시, 판 R18이 거른다). 켜기 전(C2)에는 1-30도 INFO만 낸다.
const RELAY_GATE_ON := true
## 게으른 손 만점 둘을 허락하는 날: 12일차는 boar_drive · dance_beat가 둘 다 이야기 머리이고 덧조건 판(R09f · R11 바꿈 — 가산 · 첫 닿음을 못 얹음, R13k2 5530). 1일차는 깃털이 가산을 얹어 면제를 뺐다.
const LAZY_EXEMPT: Array[int] = [12]
const RELAY_WINDOWS := [["1-30", 1, 30], ["31-60", 31, 60], ["61-90", 61, 90]]
# R13j 짝 둘(5513): 6 · 16일차의 짝 판이 1-30일 몫 둘. R13k3(5535): 무장 해제 30일 셋 — 3 · 17 · 26일차.
const RELAY_FLOORS := [["throw", 2], ["hold", 2], ["spar", 2], ["pair", 2], ["flourish", 3], ["disarm", 3]]
## R13k2(5530): 평범한 판 몫의 실패 문 — 로드맵의 25%(잰 값 always 22 · door 18). 전에는 래칫 31(R13k 5520).
const RELAY_SHARE_MAX := 25
## 쉬운 첫선(무장 해제 · 관중 앞에서)이 서야 하는 마지막 날(R13i2 5492 — 30일 창만 실패, 한도 1).
const RELAY_EARLY_DAY := 12


static func _has_kind(meta: Dictionary, kind_name: String) -> bool:
	return str(meta["kind"]).split("+").has(kind_name)


## same_kind의 열쇠(D2): 짝 판은 PAIR, 첫 피 · 지정 부위가 아니면 종류, 첫 피 · 지정 부위는 종류:평범:덧조건 수.
static func _same_kind_key(meta: Dictionary) -> String:
	if bool(meta["pair"]):
		return "PAIR"
	var kind := str(meta["kind"])
	var first := kind.get_slice("+", 0)
	if first != "FIRST_BLOOD" and first != "TARGET_PART":
		return kind
	return "%s:%s:%d" % [kind, str(bool(meta["plain"])), int(meta["mods"])]


static func _relay_row(lines: PackedStringArray, fail: PackedStringArray, hand: String, label: String, measure: String, now: int, limit_text: String, bad: bool, gating: bool, detail := "") -> void:
	var state := "INFO"
	if gating:
		state = "FAIL" if bad else "OK"
	lines.append("walkrelay,%s,%s,%s,%d,%s,%s" % [hand, label, measure, now, limit_text, state])
	if state == "FAIL":
		fail.append("%s %s 지금 %d 한도 %s%s" % [label, measure, now, limit_text, detail])


## walkrelay,<손>,<창>,<잣대>,<지금>,<한도>,OK|FAIL|INFO (always · door; floor12_<종류>는 12일차까지의 쉬운 첫선). 반환: {"lines", "fail"}. door는 맞붙은 셋(fought_meta), 그 밖은 앞 셋(front_meta)을 읽는다.
static func relay_lines(rows: Array[Dictionary], hand: String, gate_on: bool = RELAY_GATE_ON) -> Dictionary:
	var lines := PackedStringArray()
	var fail := PackedStringArray()
	var meta_key := "fought_meta" if hand == "door" else "front_meta"
	for window in RELAY_WINDOWS:
		if not _reached(rows, int(window[2])):
			continue
		var label := str(window[0])
		var gating := gate_on and label == "1-30"
		var plain_over := 0
		var lazy_a_over := 0
		var lazy_b_over := 0
		var same_kind := 0
		var same_days: Array[String] = []
		var exempt_days: Array[String] = []
		var floors := {"throw": 0, "hold": 0, "spar": 0, "pair": 0, "flourish": 0, "disarm": 0}
		var info_disarm := 0
		var info_disarm_early := 0
		var info_flourish := 0
		var info_flourish_early := 0
		var plain_total := 0
		var board_total := 0
		for row in _window_rows(rows, int(window[1]), int(window[2])):
			var day_n := int(row["day"])
			var metas: Array = row.get(meta_key, [])
			var plain := 0
			var lazy_a := 0
			var lazy_b := 0
			var keys := {}
			var dup := false
			var has := {"throw": false, "hold": false, "spar": false, "pair": false, "disarm": false, "flourish": false}
			for meta in metas:
				var m: Dictionary = meta
				plain += 1 if bool(m["plain"]) else 0
				lazy_a += 1 if bool(m["lazy_a"]) else 0
				lazy_b += 1 if bool(m["lazy_b"]) else 0
				var key := _same_kind_key(m)
				if keys.has(key):
					dup = true
				keys[key] = true
				has["throw"] = has["throw"] or _has_kind(m, "THROW_UNDETECTED")
				has["hold"] = has["hold"] or _has_kind(m, "HOLD")
				has["spar"] = has["spar"] or _has_kind(m, "SPAR")
				has["pair"] = has["pair"] or bool(m["pair"])
				has["disarm"] = has["disarm"] or _has_kind(m, "DISARM")
				has["flourish"] = has["flourish"] or _has_kind(m, "FLOURISH")
				plain_total += 1 if bool(m["plain"]) else 0
				board_total += 1
			if day_n >= 2 and plain >= 2:
				plain_over += 1
			if LAZY_EXEMPT.has(day_n):
				if lazy_a >= 2 or lazy_b >= 2:
					exempt_days.append(str(day_n))
			else:
				lazy_a_over += 1 if lazy_a >= 2 else 0
				lazy_b_over += 1 if lazy_b >= 2 else 0
			if dup:
				same_kind += 1
				same_days.append(str(day_n))
			for fname in floors.keys():
				if bool(has[fname]):
					floors[fname] = int(floors[fname]) + 1
			if bool(has["disarm"]):
				info_disarm += 1
				info_disarm_early += 1 if day_n <= RELAY_EARLY_DAY else 0
			if bool(has["flourish"]):
				info_flourish += 1
				info_flourish_early += 1 if day_n <= RELAY_EARLY_DAY else 0
		_relay_row(lines, fail, hand, label, "plain_over", plain_over, "0", plain_over > 0, gating)
		_relay_row(lines, fail, hand, label, "lazy_a_over", lazy_a_over, "0", lazy_a_over > 0, gating)
		_relay_row(lines, fail, hand, label, "lazy_b_over", lazy_b_over, "0", lazy_b_over > 0, gating)
		lines.append("walkrelay,%s,%s,lazy_exempt,%s,-,INFO" % [hand, label, "/".join(PackedStringArray(exempt_days)) if not exempt_days.is_empty() else "-"])
		_relay_row(lines, fail, hand, label, "same_kind", same_kind, "0", same_kind > 0, gating, " 날 " + ",".join(PackedStringArray(same_days)))
		for floor_row in RELAY_FLOORS:
			var floor_name := str(floor_row[0])
			var need := int(floor_row[1])
			_relay_row(lines, fail, hand, label, "floor_" + floor_name, int(floors[floor_name]), str(need), int(floors[floor_name]) < need, gating)
		_relay_row(lines, fail, hand, label, "floor12_disarm", info_disarm_early, "1", info_disarm_early < 1, gating)
		lines.append("walkrelay,%s,%s,info_disarm,%d,-,INFO" % [hand, label, info_disarm])
		_relay_row(lines, fail, hand, label, "floor12_flourish", info_flourish_early, "1", info_flourish_early < 1, gating)
		lines.append("walkrelay,%s,%s,info_flourish,%d,-,INFO" % [hand, label, info_flourish])
		var share := _percent(plain_total, board_total)
		_relay_row(lines, fail, hand, label, "share", share, str(RELAY_SHARE_MAX), share > RELAY_SHARE_MAX, gating)
	return {"lines": lines, "fail": fail}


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


## 엔딩 줄은 장이 있는 걷기에만 선다(마지막 장이 끝 — 1860).
static func _has_last(summary: Array[Dictionary]) -> bool:
	return not summary.is_empty()


static func _end_day_of(summary: Array[Dictionary]) -> int:
	if summary.is_empty():
		return 0
	return int(summary[summary.size() - 1]["end_day"])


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
## · ending(5장이 끝난 날, 0은 안 끝남) · blocked · missing · ch5(첫날/끝/끝난 날/첫날부터 끝까지의 날 수/열쇠가 선 날/진 판) · ch5limit(18일 · 아홉 번 안인가).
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
	for entry in summary:
		allbut_parts.append("%s:%d" % [entry["id"], int(entry["all_but"])])
		if str(entry["id"]) == _last_of(summary):
			var span := 0
			if int(entry["end_day"]) > 0 and int(entry["first"]) > 0:
				span = int(entry["end_day"]) - int(entry["first"])
			ch5_text = "%d/%s/%d/%d/%d/%d" % [int(entry["first"]), entry["end"], int(entry["end_day"]), span, int(entry["stood"]), int(entry["lost"])]
			if int(entry["end_day"]) > 0:
				ch5_limit = "OK" if span <= CH5_SPAN_LIMIT and int(entry["stood"]) <= CH5_STOOD_LIMIT else "OVER"
	var side_parts := PackedStringArray()
	for side_id in sides:
		var side_acc: Dictionary = sides[side_id]
		side_parts.append("%s:%d/%d/%d" % [side_id, int(side_acc["first"]), int(side_acc["stood"]), int(side_acc["missed"])])
	var stuck := blocked(rows, chapters, tales)
	return ",delayed=%d,deferred=%d,sameopp=%d,overlap=%d,allbut=%s,sides=%s,ending=%d,blocked=%s,missing=%s,ch5=%s,ch5limit=%s" % [
		delayed, deferred, same_opp, overlap, _dash("|".join(allbut_parts)), _dash("|".join(side_parts)), _end_day_of(summary),
		stuck["chapter"], stuck["missing"], ch5_text, ch5_limit]
