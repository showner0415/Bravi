extends RefCounted
## T168~T171: 속편과 재대결 I(계획 056, 결정 879~896). 네 의뢰의 데이터 · 글 · 조합 · 일정 밖, 고른 편을 따라 오는 손님(시험용 일정), 네 판(봇), 정산의 글과 평판.
## 판은 씬 없이 코어와 봇만 건다. 상태를 밀어 넣는 우회(put)를 쓰지 않는다. 로드한 자원은 고치지 않는다(사본만). 자세는 .tres에서 읽는다(사다리가 값을 옮겨도 이 파일은 그대로다).

const Bot := preload("res://tests/duel_bots.gd")
const DT := preload("res://scripts/duel/duel_types.gd")
const Session := preload("res://scripts/game_session.gd")
const SelectScript := preload("res://scripts/commission/commission_select.gd")
const Settlement := preload("res://scripts/economy/settlement.gd")

const VARIANT_DIR := "res://data/commissions/variants/"
const COMMISSION_DIR := "res://data/commissions"
const CHALLENGE_PATH := VARIANT_DIR + "proxy_challenge.tres"
const HATTER_PATH := VARIANT_DIR + "return_hatter.tres"
const BAKER_PATH := VARIANT_DIR + "return_baker.tres"
const HAND_PATH := VARIANT_DIR + "washer_hand.tres"
const PAIR_HATTER_PATH := VARIANT_DIR + "pair_hatter.tres"
const SERAFINA_PATH := "res://data/opponents/opponent_04.tres"
const BRUNO_PATH := "res://data/opponents/opponent_02.tres"
const BARTOLO_PATH := "res://data/opponents/opponent_01.tres"
const RULES_PATH := "res://data/duel_rules.tres"
const WEAPON_PATH := "res://data/weapons/rapier.tres"
const ECONOMY_PATH := "res://data/economy_rules.tres"
const REPUTATION_PATH := "res://data/reputation_rules.tres"
const SCHEDULE_PATH := "res://data/day_schedule.tres"
const DELTA := 1.0 / 60.0
const HARD_STOP := 400.0
const TIP_FLOOR := 70
## 8 · 9 · 10일차는 3일차부터의 배율 200%다.
const SCALE := 200
## 초안 날의 단(화면의 N단, 1부터. at_tier는 하나 뺀다): 8일차 브루노 5단, 9일차 세라피나 3단, 10일차 바르톨로 6단(결정 892).
const TIER_HATTER := 5
const TIER_BAKER := 5
const TIER_CHALLENGE := 3
const TIER_HAND := 6

var _tree: SceneTree


func list(tree: SceneTree) -> Array:
	_tree = tree
	return [
		{"id": "T168", "name": "속편 네 의뢰: 표의 칸, 글, 28 안의 조합이 겹치지 않음, 하루 목록 밖, 초안 날의 갈래 글", "fn": t168_data},
		{"id": "T169", "name": "고른 편을 따라 오는 손님: for_flags의 표, 그녀 편 → B, 그의 편 → C, 둘 다 돌려보내면 없음, 맡아도 플래그가 늘지 않고 다시 선다", "fn": t169_follow_side},
		{"id": "T170", "name": "네 판(봇): 도전장 · 모자 셋 · 빵 줄 · 손등. 손 봇은 해내고 옷을 베는 봇은 점수를 잃는다", "fn": t170_duels},
		{"id": "T171", "name": "정산의 글과 평판: 넷 × 세 구간의 한마디, 도전장의 판돈 항목, 돌려보내면 평판 그대로", "fn": t171_settle},
	]


func cleanup() -> void:
	_tree = null


# ================================================================ 도우미

func _ok(errs: Array[String]) -> String:
	return "OK" if errs.is_empty() else ", ".join(errs)


func _expect(errs: Array[String], cond: bool, msg: String) -> void:
	if not cond:
		errs.append(msg)


func _commission(path: String) -> Commission:
	return load(path) as Commission


func _all_commissions() -> Array[Commission]:
	return CommissionLibrary.load_tree(COMMISSION_DIR)


func _reputation() -> ReputationRules:
	return load(REPUTATION_PATH) as ReputationRules


func _economy() -> EconomyRules:
	return load(ECONOMY_PATH) as EconomyRules


func _plain(client_name: String) -> Commission:
	var c := Commission.new()
	c.client_name = client_name
	c.base_reward = 10
	c.tip_max = 5
	return c


func _day_data(list_of: Array, base := 0) -> DayData:
	var data := DayData.new()
	var typed: Array[Commission] = []
	for c in list_of:
		typed.append(c as Commission)
	data.commissions = typed
	data.base_guests = base
	return data


func _schedule(days: Array) -> DaySchedule:
	var schedule := DaySchedule.new()
	var typed: Array[DayData] = []
	for d in days:
		typed.append(d as DayData)
	schedule.days = typed
	return schedule


func _end_record(reason: int) -> DuelRecord:
	var rec := DuelRecord.new()
	rec.ended = true
	rec.end_reason = reason
	rec.elapsed = 90.0
	return rec


func _take(day: DayState) -> void:
	day.accept()
	day.finish_duel(_end_record(DT.EndReason.TIME_UP))


func _to_closing(day: DayState) -> void:
	var guard := 0
	while day.phase != DayState.Phase.CLOSING and guard < 40:
		if day.phase == DayState.Phase.SETTLEMENT:
			day.proceed()
		elif day.phase == DayState.Phase.COUNTER:
			day.decline()
		else:
			break
		guard += 1


func _files_of(data: DayData) -> Array[String]:
	var out: Array[String] = []
	for c in data.commissions:
		out.append(c.resource_path.get_file() if c.resource_path != "" else c.client_name)
	return out


# ================================================================ T168 데이터

func t168_data() -> String:
	var errs: Array[String] = []
	_check_rows(errs)
	_check_texts(errs)
	_check_combos(errs)
	_check_off_schedule(errs)
	_check_style_labels(errs)
	return _ok(errs)


## ① 표의 칸. 자세 칸은 사다리의 범위 안인지만 본다.
func _check_rows(errs: Array[String]) -> void:
	var rows := [
		{"path": CHALLENGE_PATH, "name": "건너편 의뢰소 세라피나", "opp": SERAFINA_PATH, "stage": "piazza.tres", "portrait": "serafina.png", "base": 50, "tip": 25, "stars": 0,
			"effect": {"accept": 0, "success": 5, "fail": -2, "win": 2}, "requires": [], "excluded": [], "posture": [[0, 0], [7, 3], [6, 3]]},
		{"path": HATTER_PATH, "name": "모자 가게 베아트리체", "opp": BRUNO_PATH, "stage": "piazza.tres", "portrait": "beatrice.png", "base": 45, "tip": 25, "stars": 3,
			"effect": {"accept": 0, "success": 3, "fail": -1}, "requires": ["sided_hatter"], "excluded": ["sided_baker"], "posture": [[3, 1], [3, 2], [3, 3], [4, 1], [4, 2], [4, 3]]},
		{"path": BAKER_PATH, "name": "제빵사 굴리엘모", "opp": BRUNO_PATH, "stage": "alley.tres", "portrait": "guglielmo.png", "base": 30, "tip": 15, "stars": 1,
			"effect": {"accept": 1, "success": 3, "fail": -1, "win": 1}, "requires": ["sided_baker"], "excluded": ["sided_hatter"], "posture": [[0, 0], [7, 3], [6, 3]]},
		{"path": HAND_PATH, "name": "세탁부 넬라", "opp": BARTOLO_PATH, "stage": "alley.tres", "portrait": "nella.png", "base": 35, "tip": 20, "stars": 2,
			"effect": {"accept": 1, "success": 3, "fail": -1, "win": 1}, "requires": ["washer_done"], "excluded": [], "posture": [[7, 3], [6, 3], [5, 3]]},
	]
	for row: Dictionary in rows:
		var c := _commission(String(row["path"]))
		var tag := String(row["path"]).get_file()
		if c == null:
			errs.append("[①] %s가 Commission으로 로드되지 않는다" % tag)
			continue
		_expect(errs, c.client_name == String(row["name"]), "[① %s] 의뢰인 '%s'" % [tag, c.client_name])
		_expect(errs, c.opponent != null and c.opponent.resource_path == String(row["opp"]), "[① %s] 상대가 %s가 아니다" % [tag, row["opp"]])
		_expect(errs, c.stage != null and c.stage.resource_path.get_file() == String(row["stage"]), "[① %s] 무대가 %s가 아니다" % [tag, row["stage"]])
		var portrait := c.client_portrait.resource_path.get_file() if c.client_portrait != null else ""
		_expect(errs, portrait == String(row["portrait"]), "[① %s] 그림 '%s' (기대 %s)" % [tag, portrait, row["portrait"]])
		_expect(errs, not c.opponent_wears_hat, "[① %s] 모자를 씌운다" % tag)
		_expect(errs, c.base_reward == int(row["base"]) and c.tip_max == int(row["tip"]) and c.haggle_min_stars == int(row["stars"]),
			"[① %s] 보수 %d · 팁 %d · 눈높이 %d" % [tag, c.base_reward, c.tip_max, c.haggle_min_stars])
		_expect(errs, c.reputation_effect == row["effect"], "[① %s] 평판 %s (기대 %s)" % [tag, str(c.reputation_effect), str(row["effect"])])
		_expect(errs, c.conditions.size() == 1, "[① %s] 조건이 하나가 아니다" % tag)
		_expect(errs, c.requires_flags == PackedStringArray(row["requires"]) and c.sets_flags.is_empty() and c.excluded_flags == PackedStringArray(row["excluded"]) and c.partner == null,
			"[① %s] 플래그 칸 requires %s · sets %s · excluded %s" % [tag, str(c.requires_flags), str(c.sets_flags), str(c.excluded_flags)])
		var pair := [c.opponent_posture_max, c.opponent_recover_posture]
		_expect(errs, (row["posture"] as Array).has(pair), "[① %s] 자세 칸 %s가 사다리의 범위 밖이다 %s" % [tag, str(pair), str(row["posture"])])
	if errs.size() > 0:
		return
	var challenge := _commission(CHALLENGE_PATH)
	_expect(errs, challenge.conditions[0] is FirstBloodCondition and (challenge.conditions[0] as FirstBloodCondition).risky_graze_penalty == 0, "[① 도전장] 첫 피 기본값이 아니다(머리 스침 감점을 켜지 않는다 — DECISIONS 260)")
	_expect(errs, challenge.haggle_agree_line == "" and challenge.haggle_refuse_line == "", "[① 도전장] 눈높이 0인데 흥정의 대답이 있다")
	var baker := _commission(BAKER_PATH)
	_expect(errs, baker.conditions[0] is FirstBloodCondition and (baker.conditions[0] as FirstBloodCondition).risky_graze_penalty == 0, "[① 빵 줄] 첫 피 기본값이 아니다")
	var hatter := _commission(HATTER_PATH).conditions[0] as SparCondition
	_expect(errs, hatter != null and hatter.topples_needed == 3 and hatter.partial_scores == PackedInt32Array([0, 25, 50]) and hatter.wound_score == 0 and hatter.hold_hint == "손대지 마요",
		"[① 모자 셋] 대련의 칸이 표와 다르다")
	var hand := _commission(HAND_PATH).conditions[0] as TargetPartCondition
	_expect(errs, hand != null and hand.target_part == DT.Part.SWORD_HAND and hand.graze_penalty == 10 and hand.hit_penalty == 30, "[① 손등] 칼 든 손 · 스침 10 · 유효타 30이 아니다")


## ② 글: 사연 280자 · 줄바꿈 하나 · 상대의 이름, 받아 주기 의뢰 모두의 게이지 글이 316 안.
func _check_texts(errs: Array[String]) -> void:
	for path in [CHALLENGE_PATH, HATTER_PATH, BAKER_PATH, HAND_PATH]:
		var c := _commission(path)
		var tag := String(path).get_file()
		_expect(errs, c.dialogue.length() <= 280, "[② %s] 사연이 %d자" % [tag, c.dialogue.length()])
		_expect(errs, c.dialogue.count("\n") == 1, "[② %s] 사연의 줄바꿈이 %d개 (기대 1)" % [tag, c.dialogue.count("\n")])
		_expect(errs, c.opponent != null and c.dialogue.contains(c.opponent.display_name), "[② %s] 사연에 상대의 이름이 없다" % tag)
	var font := SelectScript._body_font()
	for commission in _all_commissions():
		for condition in commission.conditions:
			if condition is HoldCondition:
				var hold := condition as HoldCondition
				for count in [hold.blocks_needed - 1, hold.blocks_needed]:
					var tail := hold.ready_text if count >= hold.blocks_needed else hold.early_hint
					var text := "받아냄 %d/%d · %s" % [count, hold.blocks_needed, tail]
					var width := DuelHud.Meter.BAR_WIDTH + 10.0 + font.get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, 14).x
					_expect(errs, width <= 316.0, "[② %s] 게이지 글 '%s'의 폭 %.0f (316 안이어야 함)" % [commission.resource_path.get_file(), text, width])


func _combo_key(commission: Commission) -> String:
	var parts: Array[String] = []
	for condition in commission.conditions:
		var script_path: String = condition.get_script().resource_path
		if condition is TargetPartCondition:
			script_path += ":%d" % (condition as TargetPartCondition).target_part
		elif condition is SequenceCondition and not (condition as SequenceCondition).steps.is_empty():
			script_path += ":%d" % (condition as SequenceCondition).steps[0].part
		elif condition is ProvokeCondition and (condition as ProvokeCondition).finish_part >= 0:
			script_path += ":%d" % (condition as ProvokeCondition).finish_part
		parts.append(script_path.get_file())
	parts.sort()
	var mods: Array[String] = []
	for modifier in commission.modifiers:
		var mod_path: String = modifier.get_script().resource_path.get_file()
		if modifier.get("kind") != null:
			mod_path += ":%d" % int(modifier.get("kind"))
		mods.append(mod_path)
	mods.sort()
	if not mods.is_empty():
		parts.append("+" + "+".join(mods))
	return "%s | %s" % [",".join(parts), commission.opponent.resource_path.get_file() if commission.opponent != null else "(없음)"]


## ③ 057 · 058c · 059의 네 의뢰는 제 조합을 혼자 가진다. 전체의 겹침은 T404(결정 2041).
func _check_combos(errs: Array[String]) -> void:
	var by_key := {}
	for commission in _all_commissions():
		var key := _combo_key(commission)
		if not by_key.has(key):
			by_key[key] = []
		(by_key[key] as Array).append(commission.resource_path.get_file())
	for key: String in by_key:
		var files: Array = by_key[key]
		files.sort()
		print("  INFO T168 조합 %s: 의뢰 %d (%s)" % [key, files.size(), ", ".join(files)])
	for path in [CHALLENGE_PATH, HATTER_PATH, BAKER_PATH, HAND_PATH]:
		_expect(errs, (by_key.get(_combo_key(_commission(path)), []) as Array).size() == 1, "[③] %s의 조합이 다른 의뢰와 같다" % String(path).get_file())


## ④ 넷은 제날(도전장 9 · 모자 가게와 빵 줄 8 · 손등 10)의 목록 앞 셋 안에 있고 load_tree에도 있다(계획 059).
func _check_off_schedule(errs: Array[String]) -> void:
	var schedule := load(SCHEDULE_PATH) as DaySchedule
	var tree_files: Array[String] = []
	for commission in _all_commissions():
		tree_files.append(commission.resource_path.get_file())
	for row: Array in [[CHALLENGE_PATH, 9], [HATTER_PATH, 8], [BAKER_PATH, 8], [HAND_PATH, 10]]:
		var file: String = String(row[0]).get_file()
		var front := _files_of(schedule.day_for(int(row[1]))).slice(0, 3)
		_expect(errs, front.has(file), "[④] %s가 %d일차 목록의 앞 셋 %s에 없다" % [file, row[1], str(front)])
		_expect(errs, tree_files.has(file), "[④] %s가 load_tree에 없다" % file)


## ⑤ 초안 날의 갈래 글(결정 892).
func _check_style_labels(errs: Array[String]) -> void:
	var rows := [[BRUNO_PATH, 8, "브루노 · 휩쓸기 5단"], [SERAFINA_PATH, 9, "세라피나 · 층층 찌르기 3단"], [BARTOLO_PATH, 10, "바르톨로 · 이어 베기 6단"]]
	for row: Array in rows:
		var opponent := load(String(row[0])) as OpponentData
		_expect(errs, opponent.style_label(int(row[1])) == String(row[2]), "[⑤] %d일차 갈래 글 '%s' (기대 '%s')" % [row[1], opponent.style_label(int(row[1])), row[2]])


# ================================================================ T169 고른 편을 따라 오는 손님

func t169_follow_side() -> String:
	var errs: Array[String] = []
	_check_filter(errs)
	_check_chain(errs)
	return _ok(errs)


## ① for_flags의 표.
func _check_filter(errs: Array[String]) -> void:
	var a := _commission(CHALLENGE_PATH)
	var b := _commission(HATTER_PATH)
	var c := _commission(BAKER_PATH)
	var e := _commission(HAND_PATH)
	var data := _day_data([a, b, c, e])
	var rows := [
		[[], [a]], [["sided_hatter"], [a, b]], [["sided_baker"], [a, c]], [["washer_done"], [a, e]], [["sided_hatter", "washer_done"], [a, b, e]],
	]
	for row: Array in rows:
		var kept := data.for_flags(PackedStringArray(row[0]))
		var want: Array = row[1]
		var same := kept.commissions.size() == want.size()
		if same:
			for i in want.size():
				same = same and kept.commissions[i] == want[i]
		_expect(errs, same, "[①] 플래그 %s의 목록 %s (기대 %s)" % [str(row[0]), str(_files_of(kept)), str(_files_of(_day_data(want)))])


## ② ~ ⑤ 시험용 일정: 1일 pair_hatter와 채움 둘, 2일 · 3일 B · C와 채움 둘.
func _check_chain(errs: Array[String]) -> void:
	var b := _commission(HATTER_PATH)
	var c := _commission(BAKER_PATH)
	var pair := _commission(PAIR_HATTER_PATH)
	for case in ["hatter", "baker", "decline"]:
		var day1 := _day_data([pair, _plain("채움1"), _plain("채움2")])
		var later := _day_data([b, c, _plain("채움3"), _plain("채움4")])
		var day := DayState.new(_economy(), day1, null, _schedule([day1, later, later]), null)
		match case:
			"hatter":
				_take(day)
				_expect(errs, day.flags == PackedStringArray(["sided_hatter"]), "[②] 그녀 편 flags %s" % str(day.flags))
			"baker":
				_expect(errs, day.switch_side(), "[③] 짝으로 바꾸지 못했다")
				_take(day)
				_expect(errs, day.flags == PackedStringArray(["sided_baker"]), "[③] 그의 편 flags %s" % str(day.flags))
			"decline":
				_expect(errs, day.decline() and day.flags.is_empty(), "[④] 둘 다 돌려보냈는데 flags %s" % str(day.flags))
		_to_closing(day)
		_expect(errs, day.next_day(), "[%s] 다음 날로 넘어가지 못했다" % case)
		var files := _files_of(day.data)
		var has_b := files.has("return_hatter.tres")
		var has_c := files.has("return_baker.tres")
		match case:
			"hatter":
				_expect(errs, has_b and not has_c and day.data.commissions[0] == b, "[②] 그녀 편 뒤 목록 %s (기대 B만, 첫째 B)" % str(files))
				_check_stays(errs, day, b)
			"baker":
				_expect(errs, has_c and not has_b and day.data.commissions[0] == c, "[③] 그의 편 뒤 목록 %s (기대 C만, 첫째 C)" % str(files))
			"decline":
				_expect(errs, not has_b and not has_c, "[④] 둘 다 돌려보낸 뒤 목록 %s (기대 B · C 없음)" % str(files))


## ⑤ B를 맡아 정산해도 flags가 늘지 않고, 다음 날(일정이 도는 날)에도 B가 다시 선다.
func _check_stays(errs: Array[String], day: DayState, b: Commission) -> void:
	var before := day.flags.duplicate()
	_take(day)
	_expect(errs, day.flags == before, "[⑤] B를 맡아 정산했더니 flags가 %s로 바뀜 (기대 %s)" % [str(day.flags), str(before)])
	_to_closing(day)
	_expect(errs, day.next_day(), "[⑤] 셋째 날로 넘어가지 못했다")
	_expect(errs, day.data.commissions[0] == b, "[⑤] 셋째 날에 B가 다시 서지 않았다: %s" % str(_files_of(day.data)))


# ================================================================ T170 네 판(봇)

func t170_duels() -> String:
	var errs: Array[String] = []
	_check_challenge(errs)
	_check_hatter(errs)
	_check_baker(errs)
	_check_hand(errs)
	return _ok(errs)


## 막고(쥐고 있다), 빈틈에 aim_kind의 칸으로 받아치고, 무너지면 finisher로 끝내는 봇. finisher가 null이면 끝내지 않는다.
## aim_kind: "mid"(그 방향 중단), "low"(그 방향 하단 — 다리), "hand"(상대의 칼 쪽 윗줄).
func _cfg(aim_kind: String, finisher: Variant, opponent: OpponentData) -> Dictionary:
	var hold := func(_atk: AttackData, _index: int) -> StringName:
		return &"hold"
	var aim := func(ev: Dictionary) -> Variant:
		if float(ev["recovery"]) <= 0.0:
			return null
		if aim_kind == "hand":
			return [opponent.sword_side, DT.Height.HIGH]
		var atk := ev["attack"] as AttackData
		if aim_kind == "low":
			return [atk.direction, DT.Height.LOW]
		return [atk.direction, DT.Height.MID]
	var cfg := {"guard_fn": hold, "step_fn": hold, "counter_fn": aim, "counter_delay": 0.25, "want_distance": DT.Distance.ENGAGE}
	if finisher != null:
		cfg["finisher"] = finisher
	return cfg


## 초안 날의 단(at_tier) → 의뢰의 자세 칸(fit_opponent) → 빈틈 1.0. 조건은 .tres의 것이다.
func _duel(commission: Commission, tier_number: int, cfg: Dictionary, seed_value: int) -> Dictionary:
	var rng := RandomNumberGenerator.new()
	rng.seed = seed_value
	var opponent := commission.fit_opponent(commission.opponent.at_tier(tier_number - 1)).with_opening(1.0)
	var core := DuelCore.new()
	core.setup(load(RULES_PATH), load(WEAPON_PATH), opponent, rng, commission.conditions, commission.opponent_wears_hat)
	var bot := Bot.new(core, cfg)
	while not core.ended and core.time < HARD_STOP:
		core.tick(DELTA)
		bot.update()
	var parts: Array = []
	for ev in core.record.events:
		if ev["type"] == DuelRecord.ATTACK and (ev["result"] == DT.AttackResult.GRAZE or ev["result"] == DT.AttackResult.HIT):
			parts.append([int(ev["result"]), int(ev["part"])])
	return {"ended": core.ended, "reason": core.record.end_reason, "score": commission.evaluate(core.record), "time": core.time, "parts": parts}


func _center_mid() -> Array:
	return [DT.Direction.CENTER, DT.Height.MID]


## ① A: 다리부터 스치는 봇(첫 칼은 다리에 — R13k2 5529)은 제한 시간 안에 100점으로 끝낸 판이 있고, 끝내기를 윗줄 가운데(머리)로 둔 봇은 40점인 판이 있다.
func _check_challenge(errs: Array[String]) -> void:
	var c := _commission(CHALLENGE_PATH)
	var base_done := 0
	var head_done := 0
	for seed_value in range(1, 6):
		var base_cfg := _duel(c, TIER_CHALLENGE, _cfg("low", _center_mid(), c.opponent), seed_value)
		var head_cfg := _duel(c, TIER_CHALLENGE, _cfg("mid", [DT.Direction.CENTER, DT.Height.HIGH], c.opponent), seed_value)
		print("  INFO T170 도전장 씨앗 %d: 다리 봇 %.1f초 끝 %d 점수 %d | 머리 봇 %.1f초 끝 %d 점수 %d" % [
			seed_value, base_cfg["time"], base_cfg["reason"], base_cfg["score"], head_cfg["time"], head_cfg["reason"], head_cfg["score"]])
		if int(base_cfg["reason"]) == DT.EndReason.CONDITION and int(base_cfg["score"]) == 100 and float(base_cfg["time"]) <= 91.0:
			base_done += 1
		if int(head_cfg["score"]) == 40:
			head_done += 1
	_expect(errs, base_done >= 1, "[① A] 다리 봇이 씨앗 1~5에서 제한 시간 안에 100점으로 끝낸 판이 없다")
	_expect(errs, head_done >= 1, "[① A] 끝내기를 머리로 둔 봇이 40점인 판이 없다")


## ② B: 끝내기 없는 봇(쥐고 끈다)은 세 번 넘어뜨려 100점인 판이 있고, 끝내기를 켠 봇은 씨앗 1~3 모두 100점이 아니다(상처).
func _check_hatter(errs: Array[String]) -> void:
	var c := _commission(HATTER_PATH)
	var done := 0
	for seed_value in range(1, 6):
		var held := _duel(c, TIER_HATTER, _cfg("mid", null, c.opponent), seed_value)
		print("  INFO T170 모자 셋 씨앗 %d: 끝내기 없음 %.1f초 끝 %d 점수 %d" % [seed_value, held["time"], held["reason"], held["score"]])
		if int(held["reason"]) == DT.EndReason.CONDITION and int(held["score"]) == 100:
			done += 1
	_expect(errs, done >= 1, "[② B] 끝내기 없는 봇이 씨앗 1~5에서 세 번 넘어뜨려 100점으로 끝낸 판이 없다")
	for seed_value in range(1, 4):
		var rash := _duel(c, TIER_HATTER, _cfg("mid", _center_mid(), c.opponent), seed_value)
		_expect(errs, int(rash["score"]) != 100, "[② B 씨앗 %d] 끝내기를 켠 봇이 100점이다(무너진 상대를 쳤는데 상처가 아니다)" % seed_value)


## ③ C: 기본 봇이 한 판 이상 100점이다.
func _check_baker(errs: Array[String]) -> void:
	var c := _commission(BAKER_PATH)
	var done := 0
	for seed_value in range(1, 6):
		var base_cfg := _duel(c, TIER_BAKER, _cfg("mid", _center_mid(), c.opponent), seed_value)
		print("  INFO T170 빵 줄 씨앗 %d: %.1f초 끝 %d 점수 %d" % [seed_value, base_cfg["time"], base_cfg["reason"], base_cfg["score"]])
		if int(base_cfg["reason"]) == DT.EndReason.CONDITION and int(base_cfg["score"]) == 100:
			done += 1
	_expect(errs, done >= 1, "[③ C] 기본 봇이 씨앗 1~5에서 100점으로 끝낸 판이 없다")


## ⑤ E: 손 봇은 100점인 판이 있고 그 판의 스침 · 유효타가 모두 칼 든 손이다. 받아치기를 mid로 둔 봇은 조건으로 끝난 판이 있고, 그 판마다 다른 부위 스침이 있어 100점이 아니다.
func _check_hand(errs: Array[String]) -> void:
	var c := _commission(HAND_PATH)
	var top: Array = [c.opponent.sword_side, DT.Height.HIGH]
	var clean := 0
	for seed_value in range(1, 6):
		var hand := _duel(c, TIER_HAND, _cfg("hand", top, c.opponent), seed_value)
		print("  INFO T170 손등 씨앗 %d: 손 봇 %.1f초 끝 %d 점수 %d 부위 %s" % [seed_value, hand["time"], hand["reason"], hand["score"], str(hand["parts"])])
		var only_hand := true
		for row: Array in hand["parts"]:
			only_hand = only_hand and int(row[1]) == DT.Part.SWORD_HAND
		if int(hand["score"]) == 100 and only_hand:
			clean += 1
	_expect(errs, clean >= 1, "[⑤ E] 손 봇이 씨앗 1~5에서 칼 든 손만 쳐 100점으로 끝낸 판이 없다")
	var ended := 0
	for seed_value in range(1, 4):
		var naive := _duel(c, TIER_HAND, _cfg("mid", top, c.opponent), seed_value)
		print("  INFO T170 손등 씨앗 %d: mid 봇 %.1f초 끝 %d 점수 %d 부위 %s" % [seed_value, naive["time"], naive["reason"], naive["score"], str(naive["parts"])])
		if int(naive["reason"]) != DT.EndReason.CONDITION:
			continue
		ended += 1
		var off := 0
		for row: Array in naive["parts"]:
			if int(row[0]) == DT.AttackResult.GRAZE and int(row[1]) != DT.Part.SWORD_HAND:
				off += 1
		_expect(errs, off >= 1 and int(naive["score"]) < 100, "[⑤ E 씨앗 %d] mid 봇이 조건으로 끝났는데 다른 부위 스침 %d · 점수 %d (기대 스침 ≥ 1 · 100점 아님)" % [seed_value, off, naive["score"]])
	_expect(errs, ended >= 1, "[⑤ E] mid 봇이 씨앗 1~3에서 조건으로 끝난 판이 하나도 없다")


# ================================================================ T171 정산의 글과 평판

func t171_settle() -> String:
	var errs: Array[String] = []
	_check_reactions(errs)
	_check_items(errs)
	_check_decline(errs)
	return _ok(errs)


func _rec(attacks: Array, end_reason: int, topples := 0) -> DuelRecord:
	var rec := DuelRecord.new()
	var t := 5.0
	for i in topples:
		rec.add({"type": DuelRecord.STAGGER_START, "t": 1.0 + i})
	for row: Array in attacks:
		rec.add({"type": DuelRecord.ATTACK, "t": t, "result": row[0], "part": row[1]})
		t += 1.0
	rec.ended = true
	rec.end_reason = end_reason
	rec.elapsed = t + 5.0
	return rec


func _day(path: String, day_number: int) -> DayState:
	var day := DayState.new(_economy(), _day_data([_commission(path)]), load(Session.CATALOG_PATH), null, _reputation())
	day.day_number = day_number
	return day


## 맡아 정산한다. 결과와 그 한마디를 돌려준다.
func _settle(path: String, record: DuelRecord, day_number: int) -> Dictionary:
	var day := _day(path, day_number)
	day.accept()
	day.finish_duel(record)
	var result := day.last_result()
	return {"score": int(result["score"]), "items": result.get("reputation_items", []), "words": Settlement.reaction_words(result, TIP_FLOOR), "won": bool(result["won"])}


## ① 넷 × 세 구간: 해냄(> 70) · 부분(1~70) · 못 해냄(0)의 한마디가 그 의뢰의 것이다.
func _check_reactions(errs: Array[String]) -> void:
	var H := DT.AttackResult.HIT
	var G := DT.AttackResult.GRAZE
	var cond := DT.EndReason.CONDITION
	var rows := [
		[CHALLENGE_PATH, 9, _rec([[H, DT.Part.LEGS]], cond), 100, _rec([[H, DT.Part.HEAD]], cond), 40, _rec([], DT.EndReason.TIME_UP), 0],
		[BAKER_PATH, 8, _rec([[H, DT.Part.LEGS]], cond), 100, _rec([[H, DT.Part.HEAD]], cond), 40, _rec([], DT.EndReason.TIME_UP), 0],
		[HATTER_PATH, 8, _rec([], cond, 3), 100, _rec([], DT.EndReason.TIME_UP, 2), 50, _rec([[H, DT.Part.TORSO]], cond, 1), 0],
		[HAND_PATH, 10, _rec([[H, DT.Part.SWORD_HAND]], cond), 100,
			_rec([[H, DT.Part.SWORD_HAND], [H, DT.Part.TORSO], [G, DT.Part.TORSO]], cond), 60, _rec([[G, DT.Part.SWORD_HAND]], DT.EndReason.TIME_UP), 0],
	]
	for row: Array in rows:
		var commission := _commission(String(row[0]))
		var tag := String(row[0]).get_file()
		var full := _settle(String(row[0]), row[2], int(row[1]))
		var part := _settle(String(row[0]), row[4], int(row[1]))
		var zero := _settle(String(row[0]), row[6], int(row[1]))
		_expect(errs, int(full["score"]) == int(row[3]) and full["words"] == commission.success_line, "[① %s 해냄] 점수 %d · 말 '%s'" % [tag, full["score"], full["words"]])
		_expect(errs, int(part["score"]) == int(row[5]) and part["words"] == commission.partial_line, "[① %s 부분] 점수 %d (기대 %d) · 말 '%s'" % [tag, part["score"], row[5], part["words"]])
		_expect(errs, int(zero["score"]) == int(row[7]) and zero["words"] == commission.fail_line, "[① %s 못 해냄] 점수 %d · 말 '%s'" % [tag, zero["score"], zero["words"]])
	# 도전장은 첫 칼이 다리 밖이면(팔 스침 뒤 몸통) 어긋난 점수 V · 그 판의 첫 칼 줄(R13k2 5529)
	var challenge := _commission(CHALLENGE_PATH)
	var cond_miss := (challenge.conditions[0] as FirstBloodCondition).first_touch_miss_score
	var missed := _settle(CHALLENGE_PATH, _rec([[G, DT.Part.SWORD_ARM], [H, DT.Part.TORSO]], cond), 9)
	var want_band := MomentLine.band_for(cond_miss, TIP_FLOOR)
	var miss_words := ""
	for l in challenge.moment_lines:
		if (l as MomentLine).key == MomentLine.Moment.FIRST_TOUCH_MISSED and (l as MomentLine).band == want_band:
			miss_words = (l as MomentLine).line
			break
	_expect(errs, int(missed["score"]) == cond_miss and miss_words != "" and missed["words"] == miss_words, "[① 도전장 어긋남] 점수 %d · 말 '%s'" % [missed["score"], missed["words"]])


## ② 평판의 항목: 도전장은 9일차(×2)에 +18 / +4 / −4. 나머지는 reputation_effect × 2에 흠 없이 +4가 붙는다.
func _check_items(errs: Array[String]) -> void:
	var rules := _reputation()
	var H := DT.AttackResult.HIT
	var cond := DT.EndReason.CONDITION
	var challenge := _commission(CHALLENGE_PATH)
	var body := _settle(CHALLENGE_PATH, _rec([[H, DT.Part.LEGS]], cond), 9)
	var face := _settle(CHALLENGE_PATH, _rec([[H, DT.Part.HEAD]], cond), 9)
	var lost := _settle(CHALLENGE_PATH, _rec([], DT.EndReason.TIME_UP), 9)
	_expect(errs, ReputationRules.items_total(body["items"]) == 18, "[② 도전장 몸] 합 %d (기대 +18: 해냈다 +10 · 흠 없이 +4 · 이겼다 +4) %s" % [ReputationRules.items_total(body["items"]), str(body["items"])])
	_expect(errs, ReputationRules.items_total(face["items"]) == 4 and _names(face["items"]) == [ReputationRules.ITEM_WIN], "[② 도전장 얼굴] %s (기대 이겼다 +4 하나)" % str(face["items"]))
	_expect(errs, ReputationRules.items_total(lost["items"]) == -4 and _names(lost["items"]) == [ReputationRules.ITEM_FAIL], "[② 도전장 짐] %s (기대 해내지 못했다 −4 하나)" % str(lost["items"]))
	_expect(errs, body["items"] == rules.settle_items(challenge.reputation_effect, 100, TIP_FLOOR, true, SCALE), "[② 도전장] 항목이 settle_items와 다르다")
	for path in [HATTER_PATH, BAKER_PATH, HAND_PATH]:
		var commission := _commission(path)
		var record := _rec([], DT.EndReason.CONDITION, 3) if path == HATTER_PATH else _rec([[H, DT.Part.SWORD_HAND if path == HAND_PATH else DT.Part.TORSO]], cond)
		var done := _settle(path, record, 8)
		_expect(errs, int(done["score"]) == 100, "[② %s] 100점이 아니다 (%d)" % [String(path).get_file(), done["score"]])
		var names := _names(done["items"])
		var effect := commission.reputation_effect
		_expect(errs, names.has(ReputationRules.ITEM_SUCCESS) and names.has(ReputationRules.ITEM_PERFECT), "[② %s] 항목 %s (기대 해냈다 · 흠 없이)" % [String(path).get_file(), str(names)])
		var want := ReputationRules.scaled(int(effect.get("success", 0)), SCALE)
		for item: Array in done["items"]:
			if item[0] == ReputationRules.ITEM_SUCCESS:
				_expect(errs, int(item[1]) == want, "[② %s] 해냈다 %d (기대 %d)" % [String(path).get_file(), int(item[1]), want])
		_expect(errs, names.has(ReputationRules.ITEM_ACCEPT_GOOD) == (int(effect.get("accept", 0)) > 0), "[② %s] 맡음 항목 %s" % [String(path).get_file(), str(names)])
		_expect(errs, names.has(ReputationRules.ITEM_WIN) == (int(effect.get("win", 0)) != 0 and bool(done["won"])), "[② %s] 이김 항목 %s (이김 %s)" % [String(path).get_file(), str(names), done["won"]])


func _names(items: Array) -> Array[String]:
	var out: Array[String] = []
	for item: Array in items:
		out.append(String(item[0]))
	return out


## ③ 돌려보내면 평판이 그대로이고, 다음 화면의 한 줄이 decline_line이다(A).
func _check_decline(errs: Array[String]) -> void:
	var day := DayState.new(_economy(), _day_data([_commission(CHALLENGE_PATH), _plain("다음")]), null, null, _reputation())
	day.day_number = 9
	var before := day.reputation
	_expect(errs, day.decline(), "[③] 돌려보내지 못했다")
	_expect(errs, day.reputation == before, "[③] 돌려보냈더니 평판이 %d → %d" % [before, day.reputation])
	_expect(errs, String(day.last_declined.get("line", "")) == _commission(CHALLENGE_PATH).decline_line, "[③] 돌려보낸 한 줄 '%s'" % str(day.last_declined.get("line", "")))
