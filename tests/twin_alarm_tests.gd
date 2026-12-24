extends RefCounted
## T582 · T583 · T585: R13a 쌍둥이 판 경보(계획 R13a, 결정 5405~5409). 게으른 손 대본 둘로 만점이 나는 판의 래칫 · 걷기의 새 줄 · 판의 뜻(board_meta).
## T584(걷기 문)는 run_tests의 시험이 아니라 걷기 러너(story_walk_main.gd) 안의 문이다.
## 로드한 자원은 고치지 않는다(지은 의뢰 · 조건만 고친다).

const Walk := preload("res://tests/story_walk.gd")
const Twin := preload("res://tests/twin_scripts.gd")
const DT := preload("res://scripts/duel/duel_types.gd")
const SelectScript := preload("res://scripts/commission/commission_select.gd")

const SCHEDULE_PATH := "res://data/day_schedule.tres"
const COMMISSION_DIR := "res://data/commissions/"
const OPPONENT_PATH := "res://data/opponents/opponent_01.tres"

## T582가 못 박는 목록(정렬된 줄기). 비어 있는 동안은 늘 실패하고 실패 글이 지금 목록을 낸다 — 작업 8이 그 줄을 그대로 옮긴다.
const LAZY_A_PERFECT: Array[String] = [
	"chains/dojo_4", "chains/fathers_sword_2", "chains/physician_3", "chains/relic_1", "chains/town_gown_1", "chains/wedding_2", "chains/wedding_3",
	"first_blood", "story/hearing_anselmo", "story/market_silvio",
	"variants/bet_hand", "variants/boar_drive", "variants/count_toll", "variants/customs_dice", "variants/dance_beat", "variants/draper_awning",
	"variants/draper_gown", "variants/first_blood_again", "variants/first_blood_poor", "variants/first_blood_pre_gown",
	"variants/first_blood_usurer_s1_failed", "variants/first_blood_usurer_s1_kept",
	"variants/noble_ledger", "variants/pair_hatter", "variants/return_baker",
	"variants/sister_hat", "variants/sister_hat_fair", "variants/sister_hat_s1_failed", "variants/sister_hat_s1_kept", "variants/sister_hat_topple",
	"variants/usurer_hand",
]
## T586의 판(결정 5410~5412): "new"는 새로 지은 판(날에 깔기 전), "placed"는 날에 깐 새 판(R13i), "graze"는 스침 감점을 켠 판.
const R13B_BOARDS := {"variants/master_sweep": "placed", "variants/porter_splash": "placed", "variants/guild_hat": "graze"}
## T587 boards (decisions 5415, 5416): the letter is the script(s) that must NOT be perfect (a = script A, b = script B).
const R13B2_BOARDS := {"variants/saffron_hand": "ab", "variants/usurer_hand_s1_done": "ab", "chains/veteran_2": "ab", "variants/dance_shove_s1_done": "ab", "chains/lace_2": "ab"}
const LAZY_B_PERFECT: Array[String] = [
	"chains/appeal_2", "chains/fathers_sword_2", "chains/lace_3", "chains/masterpiece_1", "chains/physician_2", "chains/physician_3",
	"chains/relic_1", "chains/town_gown_1", "chains/wedding_2", "first_blood", "story/market_silvio",
	"variants/count_toll", "variants/court_beehive", "variants/customs_dice", "variants/dance_beat", "variants/draper_apron",
	"variants/draper_apron_s1_failed", "variants/draper_apron_s1_kept", "variants/draper_awning", "variants/first_blood_again", "variants/first_blood_poor",
	"variants/first_blood_pre_gown",
	"variants/first_blood_usurer_s1_failed", "variants/first_blood_usurer_s1_kept", "variants/return_baker",
]


func list(_tree: SceneTree) -> Array:
	return [
		{"id": "T582", "name": "쌍둥이 판 경보: 게으른 손 대본 둘(A 팔 스침 → 칼 쪽 위 · B 몸통 찌르기)로 만점이 나는 판의 목록이 못 박은 값과 같다(래칫) · 대본의 맞음", "fn": t582_twin_alarm},
		{"id": "T583", "name": "걷기의 새 줄: walkkind · walkkindspan · walkplain · walkrepeat(sum) · walkday3(d) · walkpin의 창 · 셈 · 차례 · 문", "fn": t583_walk_mix_lines},
		{"id": "T586", "name": "R13b 판: 새 판 둘과 스침을 켠 guild_hat은 두 대본(A · B)으로 만점이 아니다 · 새 판은 일정에 없고 연습 목록에 있다 · guild_hat의 graze_penalty 10", "fn": t586_r13b_boards},
		{"id": "T587", "name": "R13b2 판: 사연이 받쳐 주어 스침 감점을 켠 다섯은 graze_penalty 10 · 일정에 닿음 · 표의 대본으로 만점이 아니다", "fn": t587_r13b2_boards},
		{"id": "T585", "name": "판의 뜻(board_meta): 평범한 판 · 첫 피+지정 부위 · 종류 · 덧조건 · 덤 · 짝 · 두 대본의 만점, WalkScore로 감싸도 같은 뜻", "fn": t585_board_meta},
		{"id": "T626", "name": "R13i 걷기의 새 셈: 짝 판은 평범하지 않다 · door_declines(첫 흐린 카드) · relay_lines(문 켬 · 꺼짐 · 창 · 면제 · same_kind · 손 door · 이른 바닥)", "fn": t626_relay_walk},
	]


func cleanup() -> void:
	pass


# ================================================================ 도우미

func _ok(errs: Array[String]) -> String:
	return "OK" if errs.is_empty() else "\n".join(PackedStringArray(errs))


func _expect(errs: Array[String], cond: bool, message: String) -> void:
	if not cond:
		errs.append(message)


func _stem_of(commission: Commission) -> String:
	return commission.resource_path.trim_prefix(COMMISSION_DIR).trim_suffix(".tres")


func _literal(items: Array[String]) -> String:
	var quoted := PackedStringArray()
	for item in items:
		quoted.append("\"%s\"" % item)
	return "[" + ", ".join(quoted) + "]"


func _minus(left: Array[String], right: Array[String]) -> Array[String]:
	var out: Array[String] = []
	for item in left:
		if not right.has(item):
			out.append(item)
	return out


## 대본의 맞음(③): 스침 P번 · 끝 유효타 하나가 마지막 · 끝 부위. 맞으면 빈 글.
func _script_problem(events: Array, posture: int, hit_part: int) -> String:
	var grazes := 0
	var hits := 0
	for ev in events:
		var event: Dictionary = ev
		if event["type"] != DuelRecord.ATTACK:
			continue
		if int(event["result"]) == DT.AttackResult.GRAZE:
			grazes += 1
		elif int(event["result"]) == DT.AttackResult.HIT:
			hits += 1
	if grazes != posture:
		return "스침 %d (기대 P = %d)" % [grazes, posture]
	if hits != 1:
		return "유효타 %d (기대 1)" % hits
	var last: Dictionary = events[events.size() - 1]
	if int(last["result"]) != DT.AttackResult.HIT or int(last["part"]) != hit_part:
		return "끝 유효타의 부위가 %d (기대 %d)" % [int(last.get("part", -1)), hit_part]
	return ""


# ================================================================ T582

func t582_twin_alarm() -> String:
	var errs: Array[String] = []
	var schedule := load(SCHEDULE_PATH) as DaySchedule
	var reach := Walk._reachable(schedule)
	var list_a: Array[String] = []
	var list_b: Array[String] = []
	var script_errs: Array[String] = []
	for commission in reach:
		var stem := _stem_of(commission)
		var posture := Twin.posture_of(commission)
		var side := Twin.side_of(commission)
		var events_a := Twin.events_a(posture, side, commission.opponent_wears_hat)
		var events_b := Twin.events_b(posture)
		var hat_part: int = DT.Part.HAT if commission.opponent_wears_hat else DT.Part.SWORD_HAND
		var problem_a := _script_problem(events_a, posture, hat_part)
		var problem_b := _script_problem(events_b, posture, DT.Part.TORSO)
		if problem_a != "":
			script_errs.append("%s A: %s" % [stem, problem_a])
		if problem_b != "":
			script_errs.append("%s B: %s" % [stem, problem_b])
		if Twin.perfect(commission.conditions, commission.modifiers, events_a, commission.intent) and not list_a.has(stem):
			list_a.append(stem)
		if Twin.perfect(commission.conditions, commission.modifiers, events_b, commission.intent) and not list_b.has(stem):
			list_b.append(stem)
	list_a.sort()
	list_b.sort()
	_expect(errs, not reach.is_empty(), "[③] 닿는 의뢰가 없다")
	for i in mini(3, script_errs.size()):
		errs.append("[③] 대본이 틀렸다(%d건 중): %s" % [script_errs.size(), script_errs[i]])
	# ② 1일차의 first_blood는 A의 쌍둥이, feather_cut은 가산 ①로 깨짐(R13k2 5527). 이네스의 throw_match는 어느 쪽도 아니다(R13d · R13k가 이 줄을 뒤집으면 그때 고친다)
	_expect(errs, list_a.has("first_blood") and not list_a.has("feather_cut"), "[②] first_blood가 A 만점 목록에 없거나 feather_cut이 들었다")
	_expect(errs, not list_a.has("throw_match") and not list_b.has("throw_match"), "[②] throw_match가 만점 목록에 들었다")
	# ① 래칫: 목록이 같아야 통과(늘면 까닭을 적고 목록에 넣고, 줄면 목록에서 빼 조인다)
	var ratchet_bad := false
	if LAZY_A_PERFECT.is_empty() or LAZY_B_PERFECT.is_empty():
		errs.append("[①] 못 박은 목록이 비었다(작업 8이 값을 채운다)")
		ratchet_bad = true
	for pair in [["A", LAZY_A_PERFECT, list_a], ["B", LAZY_B_PERFECT, list_b]]:
		var pinned: Array[String] = pair[1]
		var now: Array[String] = pair[2]
		var grown := _minus(now, pinned)
		var shrunk := _minus(pinned, now)
		if not grown.is_empty():
			errs.append("[①] %s 늘었다 %s — 그 판이 게으른 손으로 만점: 까닭을 커밋에 적고 목록에 넣는다" % [str(pair[0]), _literal(grown)])
			ratchet_bad = true
		if not shrunk.is_empty():
			errs.append("[①] %s 줄었다 %s — 목록에서 빼 래칫을 조인다" % [str(pair[0]), _literal(shrunk)])
			ratchet_bad = true
	if ratchet_bad:
		errs.append("지금 목록(닿는 의뢰 %d):" % reach.size())
		errs.append("LAZY_A_PERFECT (%d) = %s" % [list_a.size(), _literal(list_a)])
		errs.append("LAZY_B_PERFECT (%d) = %s" % [list_b.size(), _literal(list_b)])
	return _ok(errs)


# ================================================================ T586

func t586_r13b_boards() -> String:
	var errs: Array[String] = []
	var schedule := load(SCHEDULE_PATH) as DaySchedule
	var reach_stems: Array[String] = []
	for reached in Walk._reachable(schedule):
		reach_stems.append(_stem_of(reached))
	var practice_stems: Array[String] = []
	for practiced in SelectScript.practice_commissions():
		practice_stems.append(_stem_of(practiced))
	for stem in R13B_BOARDS:
		var kind: String = R13B_BOARDS[stem]
		var commission := load(COMMISSION_DIR + String(stem) + ".tres") as Commission
		if commission == null:
			errs.append("%s: 불러오지 못했다" % stem)
			continue
		var posture := Twin.posture_of(commission)
		var side := Twin.side_of(commission)
		var events_a := Twin.events_a(posture, side, commission.opponent_wears_hat)
		var events_b := Twin.events_b(posture)
		_expect(errs, not Twin.perfect(commission.conditions, commission.modifiers, events_a, commission.intent), "[①] %s: 대본 A로 만점이다" % stem)
		_expect(errs, not Twin.perfect(commission.conditions, commission.modifiers, events_b, commission.intent), "[①] %s: 대본 B로 만점이다" % stem)
		if kind == "new":
			_expect(errs, not reach_stems.has(String(stem)), "[②] %s: 아직 날에 안 깔렸는데 일정에 닿는다(R13i가 깔면 이 줄을 뒤집는다)" % stem)
			_expect(errs, practice_stems.has(String(stem)), "[③] %s: 연습 목록에 없다" % stem)
		elif kind == "placed":
			_expect(errs, reach_stems.has(String(stem)), "[②] %s: 날에 깔았는데 일정에 안 닿는다" % stem)
			_expect(errs, practice_stems.has(String(stem)), "[③] %s: 연습 목록에 없다" % stem)
		else:
			_expect(errs, reach_stems.has(String(stem)), "[④] %s: 일정에 안 닿는다" % stem)
			var target := commission.conditions[0] as TargetPartCondition
			_expect(errs, target != null and target.graze_penalty == 10, "[④] %s: graze_penalty가 10이 아니다" % stem)
	return _ok(errs)


# ================================================================ T587

func t587_r13b2_boards() -> String:
	var errs: Array[String] = []
	var schedule := load(SCHEDULE_PATH) as DaySchedule
	var reach_stems: Array[String] = []
	for reached in Walk._reachable(schedule):
		reach_stems.append(_stem_of(reached))
	for stem in R13B2_BOARDS:
		var letters: String = R13B2_BOARDS[stem]
		var commission := load(COMMISSION_DIR + String(stem) + ".tres") as Commission
		if commission == null:
			errs.append("%s: 불러오지 못했다" % stem)
			continue
		var target := commission.conditions[0] as TargetPartCondition
		_expect(errs, target != null and target.graze_penalty == 10, "[①] %s: graze_penalty가 10이 아니다" % stem)
		_expect(errs, reach_stems.has(String(stem)), "[②] %s: 일정에 안 닿는다" % stem)
		var posture := Twin.posture_of(commission)
		var side := Twin.side_of(commission)
		if letters.contains("a"):
			var events_a := Twin.events_a(posture, side, commission.opponent_wears_hat)
			_expect(errs, not Twin.perfect(commission.conditions, commission.modifiers, events_a, commission.intent), "[③] %s: 대본 A로 만점이다" % stem)
		if letters.contains("b"):
			var events_b := Twin.events_b(posture)
			_expect(errs, not Twin.perfect(commission.conditions, commission.modifiers, events_b, commission.intent), "[③] %s: 대본 B로 만점이다" % stem)
	return _ok(errs)


# ================================================================ T583

## 손으로 지은 판의 뜻. flags 글자: p 평범 · f 첫 피+지정 부위 · a A 만점 · b B 만점 · e 덤 · x 짝 · m 덧조건 하나.
func _meta(stem: String, kind: String, flags := "") -> Dictionary:
	return {"stem": stem, "kind": kind, "plain": flags.contains("p"), "fbtp": flags.contains("f"), "mods": 1 if flags.contains("m") else 0,
		"extra": flags.contains("e"), "pair": flags.contains("x"), "lazy_a": flags.contains("a"), "lazy_b": flags.contains("b")}


func _rows(days: int, per_day: Dictionary) -> Array[Dictionary]:
	var rows: Array[Dictionary] = []
	for day in range(1, days + 1):
		var metas: Array = per_day.get(day, [])
		rows.append({"day": day, "front_meta": metas})
	return rows


func _mixed_days() -> Dictionary:
	return {
		1: [_meta("first_blood", "FIRST_BLOOD", "pfab"), _meta("feather_cut", "TARGET_PART", "pfa"), _meta("throw_match", "THROW_UNDETECTED")],
		2: [_meta("w", "FIRST_BLOOD", "fmab"), _meta("v", "SEQUENCE", "e"), _meta("u", "SEQUENCE", "x")],
		3: [_meta("p", "FIRST_BLOOD", "pfab"), _meta("q", "FIRST_BLOOD", "pfab"), _meta("r", "HOLD")],
	}


func _all_empty(rows: Array[Dictionary]) -> bool:
	var pin := Walk.mix_pin_lines(rows)
	return Walk.kind_lines("h", rows).is_empty() and Walk.kind_span_lines("h", rows).is_empty() and Walk.plain_lines("h", rows).is_empty() \
		and Walk.repeat_lines("h", rows).is_empty() and Walk.day3_lines("h", rows).is_empty() \
		and (pin["lines"] as PackedStringArray).is_empty() and (pin["fail"] as PackedStringArray).is_empty()


func t583_walk_mix_lines() -> String:
	var errs: Array[String] = []

	# ① 빈 줄이면 다섯 함수(와 문) 모두 빈 결과
	var none: Array[Dictionary] = []
	_expect(errs, _all_empty(none), "[①] 빈 줄에서 줄이 났다")

	# ② 12일만 걸은 줄: 1-7은 나고 8-30 · 31-90은 안 남(D3)
	var short := _rows(12, _mixed_days())
	var short_plain := Walk.plain_lines("h", short)
	_expect(errs, short_plain == PackedStringArray(["walkplain,h,1-7,5,4,9,56,44"]), "[②] 12일의 walkplain: %s" % str(short_plain))
	for line in Walk.kind_lines("h", short):
		_expect(errs, line.begins_with("walkkind,h,1-7,"), "[②] 12일에 1-7 밖의 창이 났다: %s" % line)
	_expect(errs, Walk.repeat_lines("h", short).is_empty(), "[②] 12일에 walkrepeat이 났다(1-30은 서른 날이 닿아야 한다)")
	var short_day3 := Walk.day3_lines("h", short)
	_expect(errs, short_day3.size() == 4 and short_day3[0] == "walkday3,h,1-7,3,1,2,2,1,2", "[②] 12일의 walkday3: %s" % str(short_day3))

	# ③ 종류 · +mod · +extra · +pair의 수와 차례(서른 날 — 1-7 · 8-30이 선다)
	var mixed := _rows(30, _mixed_days())
	var kinds := Walk.kind_lines("h", mixed)
	var want_kinds := PackedStringArray([
		"walkkind,h,1-7,FIRST_BLOOD,4,9,44", "walkkind,h,1-7,SEQUENCE,2,9,22", "walkkind,h,1-7,HOLD,1,9,11", "walkkind,h,1-7,TARGET_PART,1,9,11",
		"walkkind,h,1-7,THROW_UNDETECTED,1,9,11", "walkkind,h,1-7,+mod,1,9,11", "walkkind,h,1-7,+extra,1,9,11", "walkkind,h,1-7,+pair,1,9,11",
		"walkkind,h,8-30,+mod,0,0,0", "walkkind,h,8-30,+extra,0,0,0", "walkkind,h,8-30,+pair,0,0,0"])
	_expect(errs, kinds == want_kinds, "[③] walkkind: %s" % str(kinds))
	var span := Walk.kind_span_lines("h", mixed)
	var want_span := PackedStringArray([
		"walkkindspan,h,1-30,FIRST_BLOOD,4,1,3", "walkkindspan,h,1-30,SEQUENCE,2,2,2", "walkkindspan,h,1-30,HOLD,1,3,3", "walkkindspan,h,1-30,TARGET_PART,1,1,1",
		"walkkindspan,h,1-30,THROW_UNDETECTED,1,1,1", "walkkindspan,h,1-30,+extra,1,2,2", "walkkindspan,h,1-30,+pair,1,2,2"])
	_expect(errs, span == want_span, "[③] walkkindspan: %s" % str(span))

	# ④ 평범한 판 · 첫 피+지정 부위의 수와 %
	var plain := Walk.plain_lines("h", mixed)
	_expect(errs, plain == PackedStringArray(["walkplain,h,1-7,5,4,9,56,44", "walkplain,h,8-30,0,0,0,0,0"]), "[④] walkplain: %s" % str(plain))

	# ⑤ 반복: 이네스 꼴(1 · 3 · 8 · 11 · 12 · 14일차) · 같은 날 둘은 간격 0 · 다섯 넘는 판은 위 다섯만
	var ines_days := {}
	for day in [1, 3, 8, 11, 12, 14]:
		ines_days[day] = [_meta("ines", "FIRST_BLOOD", "pf")]
	var ines := Walk.repeat_lines("h", _rows(30, ines_days))
	_expect(errs, ines == PackedStringArray(["walkrepeatsum,h,1-30,1,1,6,1", "walkrepeat,h,1-30,ines,6,1,1|3|8|11|12|14"]), "[⑤] 이네스 꼴: %s" % str(ines))
	var same_day := Walk.repeat_lines("h", _rows(30, {1: [_meta("z", "SPAR"), _meta("z", "SPAR")]}))
	_expect(errs, same_day == PackedStringArray(["walkrepeatsum,h,1-30,1,1,2,0", "walkrepeat,h,1-30,z,2,0,1|1"]), "[⑤] 같은 날 둘: %s" % str(same_day))
	var many: Array = []
	for i in range(1, 8):
		many.append(_meta("s%d" % i, "SPAR"))
	var top := Walk.repeat_lines("h", _rows(30, {1: many, 2: many}))
	var want_top := PackedStringArray(["walkrepeatsum,h,1-30,7,7,2,1"])
	for i in range(1, 6):
		want_top.append("walkrepeat,h,1-30,s%d,2,1,1|2" % i)
	_expect(errs, top == want_top, "[⑤] 위 다섯: %s" % str(top))
	var no_repeat := Walk.repeat_lines("h", mixed)
	_expect(errs, no_repeat == PackedStringArray(["walkrepeatsum,h,1-30,9,0,1,-"]), "[⑤] 반복 없음: %s" % str(no_repeat))

	# ⑥ walkday3 · walkday3d의 셈
	var day3 := Walk.day3_lines("h", mixed)
	var want_day3 := PackedStringArray([
		"walkday3,h,1-7,3,1,2,2,1,2", "walkday3,h,8-30,0,0,0,0,0,0",
		"walkday3d,h,1,FIRST_BLOOD|TARGET_PART|THROW_UNDETECTED,2,2,1", "walkday3d,h,2,FIRST_BLOOD|SEQUENCE|SEQUENCE,0,1,1", "walkday3d,h,3,FIRST_BLOOD|FIRST_BLOOD|HOLD,2,2,2"])
	_expect(errs, day3 == want_day3, "[⑥] walkday3: %s" % str(day3))

	# ⑦ mix_pin_lines: 빈 값 · 같음 · 늘어남 · 줄어듦 · gap_min은 거꾸로 · 31-90은 INFO
	var unpinned := Walk.mix_pin_lines(mixed, {})
	var unpinned_lines: PackedStringArray = unpinned["lines"]
	_expect(errs, unpinned_lines.size() == 13 and unpinned_lines[0] == "walkpin,1-7,plain,4,-,UNPINNED" and unpinned_lines[12] == "walkpin,1-30,gap_min,-,-,UNPINNED", "[⑦] 빈 값: %s" % str(unpinned_lines))
	_expect(errs, (unpinned["fail"] as PackedStringArray).is_empty(), "[⑦] 빈 값이 실패를 냈다")
	var exact := {"1-7|plain": 4, "1-7|fbtp": 5, "1-7|plain2": 2, "1-7|twin_a": 2, "1-7|twin_b": 1, "8-30|plain": 0, "8-30|fbtp": 0, "8-30|plain2": 0,
		"8-30|twin_a": 0, "8-30|twin_b": 0, "1-30|repeat_max": 1, "1-30|repeated": 0, "1-30|gap_min": 3}
	var same := Walk.mix_pin_lines(mixed, exact)
	var same_lines: PackedStringArray = same["lines"]
	var states := PackedStringArray()
	for line in same_lines:
		states.append(line.get_slice(",", 5))
	_expect(errs, states == PackedStringArray(["SAME", "SAME", "SAME", "SAME", "SAME", "SAME", "SAME", "SAME", "SAME", "SAME", "SAME", "SAME", "INFO"]), "[⑦] 같음: %s" % str(same_lines))
	_expect(errs, (same["fail"] as PackedStringArray).is_empty(), "[⑦] 같은데 실패가 났다")
	var bent := exact.duplicate()
	bent["1-7|plain"] = 3
	bent["1-7|fbtp"] = 6
	var worse := Walk.mix_pin_lines(mixed, bent)
	var worse_lines: PackedStringArray = worse["lines"]
	var worse_fail: PackedStringArray = worse["fail"]
	_expect(errs, worse_lines[0] == "walkpin,1-7,plain,4,3,OVER" and worse_lines[1] == "walkpin,1-7,fbtp,5,6,UNDER", "[⑦] 늘어남 · 줄어듦: %s" % str(worse_lines))
	_expect(errs, worse_fail.size() == 1 and worse_fail[0].begins_with("1-7 plain"), "[⑦] 실패 목록: %s" % str(worse_fail))
	var repeated_rows := _rows(30, ines_days)
	var gap_pin := Walk.mix_pin_lines(repeated_rows, {"1-30|gap_min": 3, "1-30|repeat_max": 7})
	var gap_lines: PackedStringArray = gap_pin["lines"]
	_expect(errs, gap_lines.has("walkpin,1-30,gap_min,1,3,OVER") and gap_lines.has("walkpin,1-30,repeat_max,6,7,UNDER"), "[⑦] gap_min 거꾸로: %s" % str(gap_lines))
	_expect(errs, (gap_pin["fail"] as PackedStringArray).size() == 1, "[⑦] gap_min의 실패가 하나가 아니다")
	var gap_better := Walk.mix_pin_lines(repeated_rows, {"1-30|gap_min": 0})
	_expect(errs, (gap_better["lines"] as PackedStringArray).has("walkpin,1-30,gap_min,1,0,UNDER") and (gap_better["fail"] as PackedStringArray).is_empty(), "[⑦] 간격이 길어진 판이 실패했다")
	var late := Walk.mix_pin_lines(_rows(90, {}), {"31-90|plain": 5})
	var late_lines: PackedStringArray = late["lines"]
	_expect(errs, late_lines.has("walkpin,31-90,plain,0,5,INFO") and late_lines.has("walkpin,31-90,fbtp,0,-,INFO") and (late["fail"] as PackedStringArray).is_empty(), "[⑦] 31-90은 INFO: %s" % str(late_lines))
	return _ok(errs)


# ================================================================ T585

func _board(conditions: Array[CommissionCondition], mods: Array[CommissionCondition], hat := false) -> Commission:
	var commission := Commission.new()
	commission.opponent = load(OPPONENT_PATH) as OpponentData
	commission.opponent_wears_hat = hat
	commission.conditions = conditions
	commission.modifiers = mods
	return commission


func _first_blood(penalty: int) -> FirstBloodCondition:
	var condition := FirstBloodCondition.new()
	condition.risky_graze_penalty = penalty
	return condition


func _target(part: int, penalty: int) -> TargetPartCondition:
	var condition := TargetPartCondition.new()
	condition.target_part = part
	condition.graze_penalty = penalty
	return condition


func _expect_meta(errs: Array[String], label: String, meta: Dictionary, plain: bool, lazy_a: bool, lazy_b: bool, mods := 0) -> void:
	_expect(errs, bool(meta["plain"]) == plain, "[%s] plain %s (기대 %s)" % [label, str(meta["plain"]), str(plain)])
	_expect(errs, bool(meta["lazy_a"]) == lazy_a, "[%s] lazy_a %s (기대 %s)" % [label, str(meta["lazy_a"]), str(lazy_a)])
	_expect(errs, bool(meta["lazy_b"]) == lazy_b, "[%s] lazy_b %s (기대 %s)" % [label, str(meta["lazy_b"]), str(lazy_b)])
	_expect(errs, int(meta["mods"]) == mods, "[%s] mods %d (기대 %d)" % [label, int(meta["mods"]), mods])


func t585_board_meta() -> String:
	var errs: Array[String] = []
	var no_mods: Array[CommissionCondition] = []
	# 1 첫 피(risky_graze_penalty 0): 평범 · A · B 만점
	var c1 := _board([_first_blood(0)], no_mods)
	var m1 := Walk.board_meta(c1)
	_expect_meta(errs, "1 첫 피", m1, true, true, true)
	_expect(errs, m1["kind"] == "FIRST_BLOOD" and bool(m1["fbtp"]), "[1] kind · fbtp: %s" % str(m1))
	# 2 첫 피(risky_graze_penalty 10): 평범 아님, 머리를 안 스치니 A · B 만점
	_expect_meta(errs, "2 첫 피 벌", Walk.board_meta(_board([_first_blood(10)], no_mods)), false, true, true)
	# 3 모자 지정 + 모자 쓴 상대(graze_penalty 0): 평범 · A 만점 · B 아님
	var m3 := Walk.board_meta(_board([_target(DT.Part.HAT, 0)], no_mods, true))
	_expect_meta(errs, "3 모자", m3, true, true, false)
	_expect(errs, m3["kind"] == "TARGET_PART" and bool(m3["fbtp"]), "[3] kind · fbtp: %s" % str(m3))
	# 4 몸통 지정(graze_penalty 10): 평범 아님 · B 만점 · A 아님
	_expect_meta(errs, "4 몸통", Walk.board_meta(_board([_target(DT.Part.TORSO, 10)], no_mods)), false, false, true)
	# 5 덧조건 하나 있는 첫 피: 평범 아님, mods 1
	var one_mod: Array[CommissionCondition] = [ForbidCondition.new()]
	var c5 := _board([_first_blood(0)], one_mod)
	var m5 := Walk.board_meta(c5)
	_expect(errs, not bool(m5["plain"]) and int(m5["mods"]) == 1, "[5] 덧조건 판: %s" % str(m5))
	# 6 덤 칸 있는 첫 피: 평범 · extra
	var c6 := _board([_first_blood(0)], no_mods)
	c6.extra_order = ExtraOrder.new()
	var m6 := Walk.board_meta(c6)
	_expect(errs, bool(m6["plain"]) and bool(m6["extra"]) and not bool(m6["pair"]), "[6] 덤 판: %s" % str(m6))
	# 짝 판은 평범하지 않다(D1 5479 — 편 고르기는 제 종류)
	var c7 := _board([_first_blood(0)], no_mods)
	c7.partner = c1
	var m7 := Walk.board_meta(c7)
	_expect(errs, not bool(m7["plain"]) and bool(m7["pair"]), "[7] 짝 판: %s" % str(m7))
	# D6: WalkScore로 감싸고 덧조건을 비운 사본이 감싸기 전과 같은 뜻(덧조건은 간직 함수로 넣는다)
	for entry in [[c1, "감싼 1"], [c5, "감싼 5"]]:
		var source: Commission = entry[0]
		var wrapped := _board([], no_mods)
		wrapped.modifiers = source.modifiers.duplicate()
		Walk.remember_modifiers(wrapped)
		var score := Walk.WalkScore.new()
		score.original.append_array(source.conditions)
		var swapped: Array[CommissionCondition] = [score]
		wrapped.conditions = swapped
		wrapped.modifiers = no_mods.duplicate()
		var before := Walk.board_meta(source)
		var after := Walk.board_meta(wrapped)
		_expect(errs, before == after, "[%s] 감싼 뒤의 뜻이 다르다: 앞 %s · 뒤 %s" % [str(entry[1]), str(before), str(after)])
	return _ok(errs)


# ================================================================ T626

var _fake_n := 0


## 줄기만 정해 주는 가짜 경로(실제 자원 캐시와 안 겹치게 번호 폴더를 둔다).
func _named(commission: Commission, stem: String) -> Commission:
	_fake_n += 1
	# user:// — res://를 %로 지으면 check.ps1의 표 검사 6이 손 규칙 줄을 요구한다(파일은 안 생긴다).
	commission.resource_path = "user://_relay_fake/%d/%s.tres" % [_fake_n, stem]
	return commission


func _declines(current: Commission, waiting: Array[Commission], reachable: int, schedule: DaySchedule) -> bool:
	return Walk.door_declines(current, waiting, reachable, schedule)


## relay_lines의 한 줄(창 · 잣대)의 마지막 칸(OK | FAIL | INFO). 없으면 "-".
func _relay_state(lines: PackedStringArray, window: String, measure: String) -> String:
	var head := ",%s,%s," % [window, measure]
	for line in lines:
		if line.contains(head):
			return line.get_slice(",", 6)
	return "-"


func _relay_rows(extra: Dictionary, key := "front_meta", days := 30) -> Array[Dictionary]:
	var rows: Array[Dictionary] = []
	for day in range(1, days + 1):
		rows.append({"day": day, key: extra.get(day, [])})
	return rows


func t626_relay_walk() -> String:
	var errs: Array[String] = []

	# ① 짝 판은 평범하지 않다 · 짝이 아닌 dun_master는 평범하다(D1)
	var hatter := load(COMMISSION_DIR + "variants/pair_hatter.tres") as Commission
	var master := load(COMMISSION_DIR + "variants/dun_master.tres") as Commission
	_expect(errs, not bool(Walk.board_meta(hatter)["plain"]), "[①] pair_hatter가 평범하다")
	_expect(errs, bool(Walk.board_meta(master)["plain"]), "[①] dun_master가 평범하지 않다")

	# ①b R13k2 5530: 가산 · 첫 닿음이 있는 판은 평범하지 않고, 아는 손 대본이 가산까지 본다(만점 = 100 + 가산)
	var plain_mods: Array[CommissionCondition] = []
	_expect(errs, bool(Walk.board_meta(_board([_first_blood(0)], plain_mods))["plain"]), "[①b] 평범한 첫 피 사본이 평범하지 않다")
	var with_intent := _board([_first_blood(0)], plain_mods)
	with_intent.intent = (load("res://data/trials/r13d_intent_spread.tres") as Commission).intent
	_expect(errs, with_intent.intent != null and not bool(Walk.board_meta(with_intent)["plain"]), "[①b] 가산 첫 피 사본이 평범하다")
	var with_touch := _first_blood(0)
	var touch_parts: Array[DT.Part] = [DT.Part.LEGS]
	with_touch.first_touch_parts = touch_parts
	var touch_board := _board([with_touch], plain_mods)
	_expect(errs, not bool(Walk.board_meta(touch_board)["plain"]), "[①b] 첫 닿음 첫 피 사본이 평범하다")
	var feather := load(COMMISSION_DIR + "feather_cut.tres") as Commission
	_expect(errs, feather.intent != null and not bool(Walk.board_meta(feather)["lazy_a"]), "[①b] feather_cut(가산 ①)이 대본 A로 만점이다")

	# ② door_declines — "칸"은 waiting의 자리(0부터), 닿음 = reachable
	var no_mods: Array[CommissionCondition] = []
	var schedule := DaySchedule.new()
	var current := _named(_board([_first_blood(0)], no_mods), "usurer_hand")
	var odd := _board([_first_blood(10)], no_mods)
	var plain_b := _board([_first_blood(0)], no_mods)
	var odd_second := _board([_first_blood(10)], no_mods)
	var a_wait: Array[Commission] = [odd]
	_expect(errs, _declines(current, a_wait, 0, schedule), "[② a] 닿음 0 · 0칸이 평범하지 않음 → true여야 한다")
	var b_wait: Array[Commission] = [odd, plain_b]
	_expect(errs, not _declines(current, b_wait, 1, schedule), "[② b] 닿음 1 · 1칸이 평범 → false여야 한다")
	var c_wait: Array[Commission] = [plain_b, odd_second]
	_expect(errs, _declines(current, c_wait, 1, schedule), "[② c] 닿음 1 · 1칸이 평범하지 않음 → true여야 한다")
	var d_wait: Array[Commission] = [odd, odd_second]
	_expect(errs, not _declines(current, d_wait, 2, schedule), "[② d] 흐린 칸이 없음 → false여야 한다")
	for stem in ["first_blood", "first_blood_again", "sister_hat_topple", "feather_cut", "throw_match", "feather_cut_again", "ines_x"]:
		var kept := _named(_board([_first_blood(0)], no_mods), stem)
		_expect(errs, not _declines(kept, a_wait, 0, schedule), "[② 줄기] %s는 지켜야 한다(false)" % stem)
	var tale := TaleData.new()
	tale.commission = current
	var with_tale := DaySchedule.new()
	with_tale.tales.append(tale)
	_expect(errs, not _declines(current, a_wait, 0, with_tale), "[② 이야기] 이야기 판은 false여야 한다")

	# ③ relay_lines
	var two_plain: Array = [_meta("p1", "FIRST_BLOOD", "pf"), _meta("p2", "TARGET_PART", "pf")]
	var plain_rows := _relay_rows({5: two_plain, 35: two_plain}, "front_meta", 60)
	var on := Walk.relay_lines(plain_rows, "always", true)
	var off := Walk.relay_lines(plain_rows, "always", false)
	var on_lines: PackedStringArray = on["lines"]
	var off_lines: PackedStringArray = off["lines"]
	_expect(errs, _relay_state(on_lines, "1-30", "plain_over") == "FAIL", "[③ 평범 둘] 문 켬 1-30이 FAIL이 아니다: %s" % _relay_state(on_lines, "1-30", "plain_over"))
	_expect(errs, _relay_state(off_lines, "1-30", "plain_over") == "INFO", "[③ 평범 둘] 문 꺼짐 1-30이 INFO가 아니다")
	_expect(errs, _relay_state(on_lines, "31-60", "plain_over") == "INFO", "[③ 평범 둘] 31-60이 INFO가 아니다")
	_expect(errs, not (on["fail"] as PackedStringArray).is_empty() and (off["fail"] as PackedStringArray).is_empty(), "[③ 평범 둘] fail 목록: 켬 있음 · 꺼짐 없음이어야 한다")
	var no_plain := Walk.relay_lines(_relay_rows({}, "front_meta", 30), "always", true)
	_expect(errs, _relay_state(no_plain["lines"], "1-30", "plain_over") == "OK", "[③ 평범 없음] plain_over가 OK가 아니다")

	# 게으른 A 둘: 12일차는 면제(lazy_exempt INFO에 날 번호), 5일차는 걸림
	var two_lazy: Array = [_meta("l1", "SEQUENCE", "a"), _meta("l2", "HOLD", "a")]
	var lazy12 := Walk.relay_lines(_relay_rows({12: two_lazy}), "always", true)
	_expect(errs, _relay_state(lazy12["lines"], "1-30", "lazy_a_over") == "OK", "[③ 게으름 12] lazy_a_over가 OK가 아니다")
	_expect(errs, (lazy12["lines"] as PackedStringArray).has("walkrelay,always,1-30,lazy_exempt,12,-,INFO"), "[③ 게으름 12] lazy_exempt 줄: %s" % str(lazy12["lines"]))
	var lazy5 := Walk.relay_lines(_relay_rows({5: two_lazy}), "always", true)
	_expect(errs, _relay_state(lazy5["lines"], "1-30", "lazy_a_over") == "FAIL", "[③ 게으름 5] lazy_a_over가 FAIL이 아니다")

	# 져 주기: 한 날뿐이면 바닥 FAIL · 두 날이면 OK
	var one_throw := Walk.relay_lines(_relay_rows({3: [_meta("t", "THROW_UNDETECTED")]}), "always", true)
	_expect(errs, _relay_state(one_throw["lines"], "1-30", "floor_throw") == "FAIL", "[③ 바닥] 져 주기 한 날이 FAIL이 아니다")
	var two_throw := Walk.relay_lines(_relay_rows({3: [_meta("t", "THROW_UNDETECTED")], 4: [_meta("t", "THROW_UNDETECTED")]}), "always", true)
	_expect(errs, _relay_state(two_throw["lines"], "1-30", "floor_throw") == "OK", "[③ 바닥] 져 주기 두 날이 OK가 아니다")

	# same_kind 반증: 같은 종류 둘은 걸리고, 지정 부위의 스침도 판(plain false · mods 0)과 평범 판은 갈린다
	var twin_throw := Walk.relay_lines(_relay_rows({7: [_meta("t1", "THROW_UNDETECTED"), _meta("t2", "THROW_UNDETECTED")]}), "always", true)
	_expect(errs, _relay_state(twin_throw["lines"], "1-30", "same_kind") == "FAIL", "[③ same_kind] 져 주기 둘이 FAIL이 아니다")
	_expect(errs, "날 7" in "; ".join(twin_throw["fail"] as PackedStringArray), "[③ same_kind] fail 글에 날 번호가 없다")
	var graze_vs_plain := Walk.relay_lines(_relay_rows({7: [_meta("g", "TARGET_PART", "f"), _meta("p", "TARGET_PART", "pf")]}), "always", true)
	_expect(errs, _relay_state(graze_vs_plain["lines"], "1-30", "same_kind") == "OK", "[③ same_kind] 스침도 + 평범이 갈리지 않았다")

	# 손 door는 fought_meta를 읽는다(front_meta가 비어도 같은 결과)
	var door_rows := _relay_rows({5: two_plain}, "fought_meta")
	var door := Walk.relay_lines(door_rows, "door", true)
	_expect(errs, _relay_state(door["lines"], "1-30", "plain_over") == "FAIL", "[③ door] fought_meta의 평범 둘이 FAIL이 아니다")
	var as_always := Walk.relay_lines(door_rows, "always", true)
	_expect(errs, _relay_state(as_always["lines"], "1-30", "plain_over") == "OK", "[③ door] always는 fought_meta를 읽지 않아야 한다")

	# 이른 바닥(R13i2 5492): 쉬운 첫선은 12일차까지 — 무장 해제 13일차뿐이면 FAIL · 3일차면 OK · 관중 앞에서 21일차뿐이면 FAIL · 문 꺼짐이면 INFO
	var late_disarm := Walk.relay_lines(_relay_rows({13: [_meta("d", "DISARM")], 21: [_meta("f", "FLOURISH")]}), "always", true)
	_expect(errs, _relay_state(late_disarm["lines"], "1-30", "floor12_disarm") == "FAIL", "[③ 이른 바닥] 무장 해제가 13일차뿐인데 FAIL이 아니다")
	_expect(errs, _relay_state(late_disarm["lines"], "1-30", "floor12_flourish") == "FAIL", "[③ 이른 바닥] 관중 앞에서가 21일차뿐인데 FAIL이 아니다")
	var early_disarm := Walk.relay_lines(_relay_rows({3: [_meta("d", "DISARM")], 9: [_meta("f", "FLOURISH")]}), "always", true)
	_expect(errs, _relay_state(early_disarm["lines"], "1-30", "floor12_disarm") == "OK", "[③ 이른 바닥] 무장 해제가 3일차인데 OK가 아니다")
	_expect(errs, _relay_state(early_disarm["lines"], "1-30", "floor12_flourish") == "OK", "[③ 이른 바닥] 관중 앞에서가 9일차인데 OK가 아니다")
	var gate_off := Walk.relay_lines(_relay_rows({}), "always", false)
	_expect(errs, _relay_state(gate_off["lines"], "1-30", "floor12_disarm") == "INFO", "[③ 이른 바닥] 문 꺼짐인데 1-30이 INFO가 아니다")
	# 짝의 바닥(R13j 5513): 한도 2 — 짝 하루뿐이면 FAIL · 이틀이면 OK
	var one_pair := Walk.relay_lines(_relay_rows({6: [_meta("pa", "SPAR", "x")]}), "always", true)
	_expect(errs, _relay_state(one_pair["lines"], "1-30", "floor_pair") == "FAIL", "[③ 짝 바닥] 짝 한 날이 FAIL이 아니다")
	var two_pair := Walk.relay_lines(_relay_rows({6: [_meta("pa", "SPAR", "x")], 16: [_meta("pb", "SEQUENCE", "x")]}), "always", true)
	_expect(errs, _relay_state(two_pair["lines"], "1-30", "floor_pair") == "OK", "[③ 짝 바닥] 짝 두 날이 OK가 아니다")
	# 관중 앞에서의 바닥(R13k 5520): 한도 3 — 두 날뿐이면 FAIL · 문 꺼짐이면 INFO
	var two_flourish := Walk.relay_lines(_relay_rows({9: [_meta("f1", "FLOURISH")], 18: [_meta("f2", "FLOURISH")]}), "always", true)
	_expect(errs, _relay_state(two_flourish["lines"], "1-30", "floor_flourish") == "FAIL", "[③ 관중 바닥] 관중 앞에서 두 날이 FAIL이 아니다")
	var three_flourish := Walk.relay_lines(_relay_rows({9: [_meta("f1", "FLOURISH")], 18: [_meta("f2", "FLOURISH")], 25: [_meta("f3", "FLOURISH")]}), "always", true)
	_expect(errs, _relay_state(three_flourish["lines"], "1-30", "floor_flourish") == "OK", "[③ 관중 바닥] 관중 앞에서 세 날이 OK가 아니다")
	var flourish_off := Walk.relay_lines(_relay_rows({9: [_meta("f1", "FLOURISH")]}), "always", false)
	_expect(errs, _relay_state(flourish_off["lines"], "1-30", "floor_flourish") == "INFO", "[③ 관중 바닥] 문 꺼짐인데 INFO가 아니다")
	# 무장 해제의 바닥(R13k3 5535): 한도 3 — 세 날이면 OK(바탕) · 두 날뿐이면 FAIL · 문 꺼짐이면 INFO
	var three_disarm := Walk.relay_lines(_relay_rows({3: [_meta("d1", "DISARM")], 17: [_meta("d2", "DISARM")], 26: [_meta("d3", "DISARM")]}), "always", true)
	_expect(errs, _relay_state(three_disarm["lines"], "1-30", "floor_disarm") == "OK", "[③ 무장 해제 바닥] 무장 해제 세 날이 OK가 아니다")
	var two_disarm := Walk.relay_lines(_relay_rows({3: [_meta("d1", "DISARM")], 17: [_meta("d2", "DISARM")]}), "always", true)
	_expect(errs, _relay_state(two_disarm["lines"], "1-30", "floor_disarm") == "FAIL", "[③ 무장 해제 바닥] 무장 해제 두 날이 FAIL이 아니다")
	var disarm_off := Walk.relay_lines(_relay_rows({3: [_meta("d1", "DISARM")], 17: [_meta("d2", "DISARM")]}), "always", false)
	_expect(errs, _relay_state(disarm_off["lines"], "1-30", "floor_disarm") == "INFO", "[③ 무장 해제 바닥] 문 꺼짐인데 INFO가 아니다")
	# 평범한 판 몫의 래칫(5520): 한 날 셋 가운데 평범 하나 = 33% > 한도면 FAIL · 평범 0이면 OK · 문 꺼짐이면 INFO
	var share_rows := _relay_rows({5: [_meta("s1", "FIRST_BLOOD", "pf"), _meta("s2", "TARGET_PART", "f"), _meta("s3", "SPAR", "x")]})
	var share_over := Walk.relay_lines(share_rows, "always", true)
	_expect(errs, _relay_state(share_over["lines"], "1-30", "share") == "FAIL", "[③ 몫] 평범 33%%가 FAIL이 아니다: %s" % _relay_state(share_over["lines"], "1-30", "share"))
	var share_off := Walk.relay_lines(share_rows, "always", false)
	_expect(errs, _relay_state(share_off["lines"], "1-30", "share") == "INFO", "[③ 몫] 문 꺼짐인데 INFO가 아니다")
	var share_none := Walk.relay_lines(_relay_rows({5: [_meta("s2", "TARGET_PART", "f")]}), "always", true)
	_expect(errs, _relay_state(share_none["lines"], "1-30", "share") == "OK", "[③ 몫] 평범 0이 OK가 아니다")
	return _ok(errs)
