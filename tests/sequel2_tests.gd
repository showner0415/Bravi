extends RefCounted
## T173~T175: 속편과 새 의뢰 II(계획 057, 결정 950~972). 여섯 의뢰의 데이터 · 글 · 두 역할 · 일정 밖 · 초안 날의 갈래 글, 여섯 판(봇), 정산의 글과 평판.
## 판은 씬 없이 코어와 봇만 건다. 상태를 밀어 넣는 우회(put)를 쓰지 않는다. 로드한 자원은 고치지 않는다(사본만). 자세는 .tres에서 읽는다(사다리가 값을 옮겨도 이 파일은 그대로다).
## 봇 도우미는 sequel_tests.gd(T170)의 꼴을 옮겨 쓴다(그 파일은 고치지 않는다).

const Bot := preload("res://tests/duel_bots.gd")
const DT := preload("res://scripts/duel/duel_types.gd")
const SwapMain := preload("res://tests/swap_main_tests.gd")
const Session := preload("res://scripts/game_session.gd")
const Settlement := preload("res://scripts/economy/settlement.gd")

const VARIANT_DIR := "res://data/commissions/variants/"
const COMMISSION_DIR := "res://data/commissions"
const SWARM_PATH := VARIANT_DIR + "swarm_customs.tres"
const SPICE_PATH := VARIANT_DIR + "spice_armband.tres"
const BOOTS_PATH := VARIANT_DIR + "customs_boots.tres"
const DANCE_PATH := VARIANT_DIR + "dance_beat.tres"
const BET_PATH := VARIANT_DIR + "bet_falls.tres"
const LEDGER_PATH := VARIANT_DIR + "noble_ledger.tres"
const CORNELIA_PATH := "res://data/opponents/opponent_08.tres"
const LORENZO_PATH := "res://data/opponents/opponent_03.tres"
const SERAFINA_PATH := "res://data/opponents/opponent_04.tres"
const AGOSTINO_PATH := "res://data/opponents/opponent_05.tres"
const GUGLIELMO_PATH := "res://data/opponents/opponent_07.tres"
const RULES_PATH := "res://data/duel_rules.tres"
const WEAPON_PATH := "res://data/weapons/rapier.tres"
const ECONOMY_PATH := "res://data/economy_rules.tres"
const REPUTATION_PATH := "res://data/reputation_rules.tres"
const SCHEDULE_PATH := "res://data/day_schedule.tres"
const DELTA := 1.0 / 60.0
const HARD_STOP := 400.0
const TIP_FLOOR := 70
## 8일차부터는 3일차부터의 배율 200%다.
const SCALE := 200
## 초안 날의 단(화면의 N단, 1부터. at_tier는 하나 뺀다): C 8일차 코르넬리아 1단, M 9일차 1단, K 11일차 로렌초 4단, O 12일차 아고스티노 5단, G 13일차 굴리엘모 4단, L 14일차 세라피나 5단(결정 964).
const TIER_SWARM := 1
const TIER_SPICE := 1
const TIER_BOOTS := 4
const TIER_DANCE := 5
const TIER_BET := 4
const TIER_LEDGER := 5
const ALL_PATHS: Array[String] = [SWARM_PATH, SPICE_PATH, BOOTS_PATH, DANCE_PATH, BET_PATH, LEDGER_PATH]
const SIX_STEPS: Array = [[3, 1], [3, 2], [3, 3], [4, 1], [4, 2], [4, 3]]
const LADDER: Array = [[7, 3], [6, 3], [5, 3]]

var _tree: SceneTree


func list(tree: SceneTree) -> Array:
	_tree = tree
	return [
		{"id": "T173", "name": "새 의뢰 여섯: 표의 칸, 글, 코르넬리아의 두 역할, 하루 목록 밖, 초안 날의 갈래 글", "fn": t173_data},
		{"id": "T174", "name": "여섯 판(봇): 송곳을 읽는 대련 · 팔만 치는 완장 · 다리 · 몸으로 끝내는 박자 · 따라붙는 내기 · 칼 든 손", "fn": t174_duels},
		{"id": "T175", "name": "정산의 글과 평판: 여섯 × 세 구간의 한마디, 항목의 합과 이름, 돌려보내면 평판 그대로", "fn": t175_settle},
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


func _day_data(list_of: Array) -> DayData:
	var data := DayData.new()
	var typed: Array[Commission] = []
	for c in list_of:
		typed.append(c as Commission)
	data.commissions = typed
	return data


func _files_of(data: DayData) -> Array[String]:
	var out: Array[String] = []
	for c in data.commissions:
		out.append(c.resource_path.get_file() if c.resource_path != "" else c.client_name)
	return out


# ================================================================ T173 데이터

func t173_data() -> String:
	var errs: Array[String] = []
	_check_rows(errs)
	_check_texts(errs)
	_check_dual_role(errs)
	_check_off_schedule(errs)
	_check_style_labels(errs)
	return _ok(errs)


## ① 표의 칸. 자세 칸은 사다리 · 갈음의 범위 안인지만 본다(그림은 T77이 본다).
func _check_rows(errs: Array[String]) -> void:
	var rows := [
		{"path": SWARM_PATH, "name": "양봉가 체칠리아", "opp": CORNELIA_PATH, "stage": "court.tres", "base": 40, "tip": 20, "stars": 3,
			"effect": {"accept": 0, "success": 3, "fail": -1}, "posture": SIX_STEPS},
		{"path": SPICE_PATH, "name": "향신료 상인 실비오", "opp": CORNELIA_PATH, "stage": "alley.tres", "base": 45, "tip": 25, "stars": 3,
			"effect": {"accept": 0, "success": 3, "fail": -1, "win": 1}, "posture": LADDER + [[9, 3]]},
		{"path": BOOTS_PATH, "name": "세관 검사관 코르넬리아", "opp": LORENZO_PATH, "stage": "piazza.tres", "base": 40, "tip": 15, "stars": 0,
			"effect": {"accept": 0, "success": 3, "fail": -1, "win": 1}, "posture": LADDER},
		{"path": DANCE_PATH, "name": "무용 교사 오르솔라", "opp": AGOSTINO_PATH, "stage": "court.tres", "base": 40, "tip": 25, "stars": 3,
			"effect": {"accept": 0, "success": 3, "fail": -1, "win": 1}, "posture": LADDER},
		{"path": BET_PATH, "name": "노름꾼 가스파로", "opp": GUGLIELMO_PATH, "stage": "piazza.tres", "base": 70, "tip": 30, "stars": 2,
			"effect": {"accept": -1, "success": 2, "fail": -1}, "posture": SIX_STEPS},
		{"path": LEDGER_PATH, "name": "젊은 백작 레안드로", "opp": SERAFINA_PATH, "stage": "alley.tres", "base": 80, "tip": 30, "stars": 1,
			"effect": {"accept": -2, "success": -3, "fail": -1}, "posture": LADDER},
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
		_expect(errs, not c.opponent_wears_hat, "[① %s] 모자를 씌운다" % tag)
		_expect(errs, c.base_reward == int(row["base"]) and c.tip_max == int(row["tip"]) and c.haggle_min_stars == int(row["stars"]),
			"[① %s] 보수 %d · 팁 %d · 눈높이 %d" % [tag, c.base_reward, c.tip_max, c.haggle_min_stars])
		_expect(errs, c.reputation_effect == row["effect"], "[① %s] 평판 %s (기대 %s)" % [tag, str(c.reputation_effect), str(row["effect"])])
		_expect(errs, c.conditions.size() == 1, "[① %s] 조건이 하나가 아니다" % tag)
		_expect(errs, c.requires_flags.is_empty() and c.sets_flags.is_empty() and c.excluded_flags.is_empty() and c.partner == null,
			"[① %s] 플래그 · 짝 칸이 비어 있지 않다" % tag)
		var pair := [c.opponent_posture_max, c.opponent_recover_posture]
		print("  INFO T173 %s 자세 칸 %s" % [tag, str(pair)])
		_expect(errs, (row["posture"] as Array).has(pair), "[① %s] 자세 칸 %s가 사다리의 범위 밖이다 %s" % [tag, str(pair), str(row["posture"])])
	if errs.size() > 0:
		return
	var swarm := _commission(SWARM_PATH).conditions[0] as SparCondition
	_expect(errs, swarm != null and swarm.topples_needed == 3 and swarm.partial_scores == PackedInt32Array([0, 25, 50]) and swarm.wound_score == 0 and swarm.hold_hint == "피는 안 됩니다",
		"[① 분봉] 대련의 칸이 표와 다르다")
	var bet := _commission(BET_PATH).conditions[0] as SparCondition
	_expect(errs, bet != null and bet.topples_needed == 3 and bet.partial_scores == PackedInt32Array([0, 25, 50]) and bet.wound_score == 0 and bet.hold_hint == "손대지 마시오",
		"[① 내기] 대련의 칸이 표와 다르다")
	for row: Array in [[SPICE_PATH, DT.Part.SWORD_ARM, 10, 30], [LEDGER_PATH, DT.Part.SWORD_HAND, 0, 30]]:
		var cond := _commission(String(row[0])).conditions[0] as TargetPartCondition
		var tag := String(row[0]).get_file()
		_expect(errs, cond != null and cond.target_part == int(row[1]) and cond.graze_penalty == int(row[2]) and cond.hit_penalty == int(row[3]),
			"[① %s] 지정 부위 · 감점이 표와 다르다" % tag)
	var boots_cond := _commission(BOOTS_PATH).conditions[0] as ProvokeCondition
	var boots_row: Dictionary = SwapMain.R09G_FILES["customs_boots"]
	_expect(errs, _commission(BOOTS_PATH).conditions.size() == 1 and boots_cond != null and boots_cond.finish_part == DT.Part.LEGS and boots_cond.count == int(boots_row["count"])
		and boots_cond.short_penalty == 25 and boots_cond.hit_penalty == 30,
		"[① customs_boots.tres] 끌어내기 칸이 표와 다르다 — R09g 5189")
	var dance := _commission(DANCE_PATH).conditions[0] as FirstBloodCondition
	_expect(errs, dance != null and dance.risky_graze_penalty == 0, "[① 박자] 첫 피 기본값이 아니다(머리 스침 감점을 켜지 않는다 — DECISIONS 260)")


## ② 글: 사연 280자 · 줄바꿈 하나 · 상대의 이름, 대련의 힌트 8자 안, K는 흥정 글이 비었다.
func _check_texts(errs: Array[String]) -> void:
	for path in ALL_PATHS:
		var c := _commission(path)
		var tag := String(path).get_file()
		_expect(errs, c.dialogue.length() <= 280, "[② %s] 사연이 %d자" % [tag, c.dialogue.length()])
		_expect(errs, c.dialogue.count("\n") == 1, "[② %s] 사연의 줄바꿈이 %d개 (기대 1)" % [tag, c.dialogue.count("\n")])
		_expect(errs, c.opponent != null and c.dialogue.contains(c.opponent.display_name), "[② %s] 사연에 상대의 이름이 없다" % tag)
		for cond in c.conditions:
			if cond is SparCondition:
				_expect(errs, (cond as SparCondition).hold_hint.length() <= 8, "[② %s] 대련의 힌트가 %d자" % [tag, (cond as SparCondition).hold_hint.length()])
	var boots := _commission(BOOTS_PATH)
	_expect(errs, boots.haggle_min_stars == 0 and boots.haggle_agree_line == "" and boots.haggle_refuse_line == "", "[② 장화] 눈높이 0인데 흥정의 대답이 있다")


func _check_dual_role(errs: Array[String]) -> void:
	var cornelia := load(CORNELIA_PATH) as OpponentData
	var boots := _commission(BOOTS_PATH)
	_expect(errs, boots.client_name.ends_with(cornelia.display_name), "[③] 장화의 의뢰인 '%s'이 '%s'로 끝나지 않는다" % [boots.client_name, cornelia.display_name])
	_expect(errs, boots.opponent != null and boots.opponent.resource_path != CORNELIA_PATH, "[③] 장화의 상대가 코르넬리아다")


## ④ 여섯은 제날(완장 8 · 분봉 10 · 장화 11 · 박자 12 · 내기 13 · 앙갚음 14)의 목록 앞 셋 안에 있고 load_tree에도 있다(계획 059).
func _check_off_schedule(errs: Array[String]) -> void:
	var schedule := load(SCHEDULE_PATH) as DaySchedule
	var tree_files: Array[String] = []
	for commission in _all_commissions():
		tree_files.append(commission.resource_path.get_file())
	for row: Array in [[SPICE_PATH, 8], [SWARM_PATH, 10], [BOOTS_PATH, 11], [DANCE_PATH, 12], [BET_PATH, 13], [LEDGER_PATH, 14]]:
		var file: String = String(row[0]).get_file()
		var front := _files_of(schedule.day_for(int(row[1]))).slice(0, 3)
		_expect(errs, front.has(file), "[④] %s가 %d일차 목록의 앞 셋 %s에 없다" % [file, row[1], str(front)])
		_expect(errs, tree_files.has(file), "[④] %s가 load_tree에 없다" % file)


## ⑤ 초안 날의 갈래 글(결정 964 — 1단에는 숫자가 붙지 않는다, 결정 590).
func _check_style_labels(errs: Array[String]) -> void:
	var rows := [
		[CORNELIA_PATH, 8, "코르넬리아 · 송곳 가림"], [CORNELIA_PATH, 9, "코르넬리아 · 송곳 가림"],
		[LORENZO_PATH, 11, "로렌초 · 뛰어드는 찌르기 4단"], [AGOSTINO_PATH, 12, "아고스티노 · 엇박 찌르기 5단"],
		[GUGLIELMO_PATH, 13, "굴리엘모 · 치고 빠지기 4단"], [SERAFINA_PATH, 14, "세라피나 · 층층 찌르기 5단"],
	]
	for row: Array in rows:
		var opponent := load(String(row[0])) as OpponentData
		_expect(errs, opponent.style_label(int(row[1])) == String(row[2]), "[⑤] %d일차 갈래 글 '%s' (기대 '%s')" % [row[1], opponent.style_label(int(row[1])), row[2]])


# ================================================================ T174 여섯 판(봇)

## 막고(쥐고 있다 또는 패리), 빈틈에 aim_kind의 칸으로 받아치고, 무너지면 finisher로 끝내는 봇. finisher가 null이면 끝내지 않는다.
## aim_kind: "mid"(막은 방향 중단), "arm"(상대의 칼 쪽 중단 = 칼 든 팔). read_cover가 거짓이면 송곳의 가림을 읽지 않는다.
func _cfg(aim_kind: String, finisher: Variant, opponent: OpponentData, read_cover := true, guard_mode := &"hold") -> Dictionary:
	var guard := func(_atk: AttackData, _index: int) -> StringName:
		return guard_mode
	var aim := func(ev: Dictionary) -> Variant:
		if float(ev["recovery"]) <= 0.0:
			return null
		if aim_kind == "arm":
			return [opponent.sword_side, DT.Height.MID]
		var atk := ev["attack"] as AttackData
		return [atk.direction, DT.Height.MID]
	var cfg := {"guard_fn": guard, "step_fn": guard, "counter_fn": aim, "counter_delay": 0.25, "want_distance": DT.Distance.ENGAGE}
	if finisher != null:
		cfg["finisher"] = finisher
	if not read_cover:
		cfg["cover_read_fn"] = func(_ev: Dictionary) -> bool:
			return false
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
	var topples := core.record.of_type(DuelRecord.STAGGER_START).size()
	return {"ended": core.ended, "reason": core.record.end_reason, "score": commission.evaluate(core.record), "time": core.time, "parts": parts, "topples": topples}


func _center_mid() -> Array:
	return [DT.Direction.CENTER, DT.Height.MID]


func t174_duels() -> String:
	var errs: Array[String] = []
	_check_swarm(errs)
	_check_spice(errs)
	_check_boots(errs)
	_check_dance(errs)
	_check_ledger(errs)
	_check_bet(errs)
	return _ok(errs)


## ① C: 송곳을 읽고 막은 칸으로 받아치는 봇(끝내기 없음)은 세 번 넘어뜨려 100점인 판이 있고, 끝내기를 켠 봇은 씨앗 1~3 모두 100점이 아니다(상처).
func _check_swarm(errs: Array[String]) -> void:
	var c := _commission(SWARM_PATH)
	var done := 0
	for seed_value in range(1, 6):
		var read := _duel(c, TIER_SWARM, _cfg("mid", null, c.opponent), seed_value)
		print("  INFO T174 분봉 씨앗 %d: 읽는 봇 %.1f초 끝 %d 점수 %d 무너뜨림 %d" % [seed_value, read["time"], read["reason"], read["score"], read["topples"]])
		if int(read["reason"]) == DT.EndReason.CONDITION and int(read["score"]) == 100 and int(read["topples"]) >= 3:
			done += 1
	_expect(errs, done >= 1, "[① C] 읽는 봇이 씨앗 1~5에서 세 번 넘어뜨려 100점으로 끝낸 판이 없다")
	for seed_value in range(1, 4):
		var rash := _duel(c, TIER_SWARM, _cfg("mid", _center_mid(), c.opponent), seed_value)
		_expect(errs, int(rash["score"]) != 100, "[① C 씨앗 %d] 끝내기를 켠 봇이 100점이다(넘어진 상대를 쳤는데 상처가 아니다)" % seed_value)


## ② M: 지키는 봇(팔만 치고 가림을 읽지 않는다 = 가려진 빈틈은 걸려서 보낸다)은 100점이고 스침 · 유효타가 모두 칼 든 팔인 판이 있고,
## 따르는 봇(같은 조준, 가림을 읽고 빈 쪽으로 옮긴다)은 몸통을 스친 판이 있고 그 판은 100점이 아니다.
func _check_spice(errs: Array[String]) -> void:
	var c := _commission(SPICE_PATH)
	var arm := [c.opponent.sword_side, DT.Height.MID]
	var clean := 0
	for seed_value in range(1, 6):
		var keep := _duel(c, TIER_SPICE, _cfg("arm", arm, c.opponent, false), seed_value)
		print("  INFO T174 완장 씨앗 %d: 지키는 봇 %.1f초 끝 %d 점수 %d 부위 %s" % [seed_value, keep["time"], keep["reason"], keep["score"], str(keep["parts"])])
		var only_arm := true
		for row: Array in keep["parts"]:
			only_arm = only_arm and int(row[1]) == DT.Part.SWORD_ARM
		if int(keep["score"]) == 100 and only_arm:
			clean += 1
	_expect(errs, clean >= 1, "[② M] 지키는 봇이 씨앗 1~5에서 칼 든 팔만 쳐 100점으로 끝낸 판이 없다")
	var torso_runs := 0
	for seed_value in range(1, 11):
		var follow := _duel(c, TIER_SPICE, _cfg("arm", arm, c.opponent, true), seed_value)
		var torso := 0
		for row: Array in follow["parts"]:
			if int(row[1]) == DT.Part.TORSO:
				torso += 1
		print("  INFO T174 완장 씨앗 %d: 따르는 봇 %.1f초 끝 %d 점수 %d 몸통 %d 부위 %s" % [seed_value, follow["time"], follow["reason"], follow["score"], torso, str(follow["parts"])])
		if torso > 0:
			torso_runs += 1
			_expect(errs, int(follow["score"]) != 100, "[② M 씨앗 %d] 따르는 봇이 몸통을 스쳤는데 100점이다" % seed_value)
	_expect(errs, torso_runs >= 1, "[② M] 따르는 봇이 씨앗 1~10에서 몸통을 스친 판이 없다")


## ③ K: 다리 끝내기 봇은 다리 유효타로 끝낸 판이 있고(끌어내기 — 점수는 안 봄, R09g 5193), 가운데 끝내기 봇은 씨앗 1~3 모두 100점이 아니다.
func _check_boots(errs: Array[String]) -> void:
	var c := _commission(BOOTS_PATH)
	var done := 0
	for seed_value in range(1, 6):
		var legs := _duel(c, TIER_BOOTS, _cfg("mid", [DT.Direction.CENTER, DT.Height.LOW], c.opponent), seed_value)
		print("  INFO T174 장화 씨앗 %d: 다리 봇 %.1f초 끝 %d 점수 %d" % [seed_value, legs["time"], legs["reason"], legs["score"]])
		if int(legs["reason"]) == DT.EndReason.CONDITION:
			done += 1
	_expect(errs, done >= 1, "[③ K] 다리 봇이 씨앗 1~5에서 다리 유효타로 끝낸 판이 없다")
	for seed_value in range(1, 4):
		var chest := _duel(c, TIER_BOOTS, _cfg("mid", _center_mid(), c.opponent), seed_value)
		_expect(errs, int(chest["score"]) != 100, "[③ K 씨앗 %d] 가운데 끝내기 봇이 100점이다" % seed_value)


## ④ O: 패리 봇(어긋남 0)은 끝내기가 가운데 중단이면 100점인 판이 있고, 가운데 윗줄(머리)이면 40점인 판이 있다.
func _check_dance(errs: Array[String]) -> void:
	var c := _commission(DANCE_PATH)
	var body := 0
	var face := 0
	for seed_value in range(1, 6):
		var by_body := _duel(c, TIER_DANCE, _cfg("mid", _center_mid(), c.opponent, true, &"parry"), seed_value)
		var by_head := _duel(c, TIER_DANCE, _cfg("mid", [DT.Direction.CENTER, DT.Height.HIGH], c.opponent, true, &"parry"), seed_value)
		print("  INFO T174 박자 씨앗 %d: 몸 끝내기 %.1f초 끝 %d 점수 %d | 머리 끝내기 %.1f초 끝 %d 점수 %d" % [
			seed_value, by_body["time"], by_body["reason"], by_body["score"], by_head["time"], by_head["reason"], by_head["score"]])
		if int(by_body["score"]) == 100:
			body += 1
		if int(by_head["score"]) == 40:
			face += 1
	_expect(errs, body >= 1, "[④ O] 몸으로 끝내는 패리 봇이 씨앗 1~5에서 100점인 판이 없다")
	_expect(errs, face >= 1, "[④ O] 머리로 끝내는 패리 봇이 40점인 판이 없다")


## ⑤ L: 칼 쪽 윗줄 끝내기 봇은 100점인 판이 있고, 가운데 끝내기 봇은 씨앗 1~3 모두 100점이 아니다.
func _check_ledger(errs: Array[String]) -> void:
	var c := _commission(LEDGER_PATH)
	var top := [c.opponent.sword_side, DT.Height.HIGH]
	var done := 0
	for seed_value in range(1, 6):
		var hand := _duel(c, TIER_LEDGER, _cfg("mid", top, c.opponent), seed_value)
		print("  INFO T174 앙갚음 씨앗 %d: 윗줄 봇 %.1f초 끝 %d 점수 %d 부위 %s" % [seed_value, hand["time"], hand["reason"], hand["score"], str(hand["parts"])])
		if int(hand["reason"]) == DT.EndReason.CONDITION and int(hand["score"]) == 100:
			done += 1
	_expect(errs, done >= 1, "[⑤ L] 윗줄 봇이 씨앗 1~5에서 100점으로 끝낸 판이 없다")
	for seed_value in range(1, 4):
		var chest := _duel(c, TIER_LEDGER, _cfg("mid", _center_mid(), c.opponent), seed_value)
		_expect(errs, int(chest["score"]) != 100, "[⑤ L 씨앗 %d] 가운데 끝내기 봇이 100점이다" % seed_value)


## ⑥ G: 따라붙는 봇(끝내기 없음)은 세 번 넘어뜨려 100점인 판이 있고, 끝내기를 켠 봇은 씨앗 1~3 모두 100점이 아니다(상처).
func _check_bet(errs: Array[String]) -> void:
	var c := _commission(BET_PATH)
	var done := 0
	for seed_value in range(1, 6):
		var chase := _duel(c, TIER_BET, _cfg("mid", null, c.opponent), seed_value)
		print("  INFO T174 내기 씨앗 %d: 따라붙는 봇 %.1f초 끝 %d 점수 %d 무너뜨림 %d" % [seed_value, chase["time"], chase["reason"], chase["score"], chase["topples"]])
		if int(chase["reason"]) == DT.EndReason.CONDITION and int(chase["score"]) == 100 and int(chase["topples"]) >= 3:
			done += 1
	_expect(errs, done >= 1, "[⑥ G] 따라붙는 봇이 씨앗 1~5에서 세 번 넘어뜨려 100점으로 끝낸 판이 없다")
	for seed_value in range(1, 4):
		var rash := _duel(c, TIER_BET, _cfg("mid", _center_mid(), c.opponent), seed_value)
		_expect(errs, int(rash["score"]) != 100, "[⑥ G 씨앗 %d] 끝내기를 켠 봇이 100점이다" % seed_value)


# ================================================================ T175 정산의 글과 평판

func t175_settle() -> String:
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


## 끌어내기 기록: 버릇의 막은 반응 received번 뒤 attacks와 끝(pair_tests `_provoke_rec`의 꼴).
func _boots_rec(received: int, attacks: Array, end_reason: int) -> DuelRecord:
	var rec := DuelRecord.new()
	var t := 1.0
	for i in received:
		rec.add({"type": DuelRecord.TELL_START, "t": t, "is_habit": true, "attack": null, "strike_time": t + 1.0, "duration": 1.0, "height": -1, "heights": []})
		rec.add({"type": DuelRecord.STRIKE, "t": t + 1.0, "result": DT.StrikeResult.BLOCKED, "situation": DT.Situation.UNGUARDED, "recovery": 0.0})
		t += 2.0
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


## 여섯 × (해냄 · 부분 · 못 해냄)의 기록: [경로, 날, 해냄 기록, 점수, 부분 기록, 점수, 못 해냄 기록]. 못 해냄은 모두 0점이다.
func _rows() -> Array:
	var H := DT.AttackResult.HIT
	var cond := DT.EndReason.CONDITION
	var up := DT.EndReason.TIME_UP
	var boots_n: int = int(SwapMain.R09G_FILES["customs_boots"]["count"])
	return [
		[SWARM_PATH, 8, _rec([], cond, 3), 100, _rec([], up, 2), 50, _rec([[H, DT.Part.TORSO]], cond, 1)],
		[SPICE_PATH, 9, _rec([[H, DT.Part.SWORD_ARM]], cond), 100, _rec([[H, DT.Part.SWORD_ARM], [H, DT.Part.TORSO]], cond), 70, _rec([], up)],
		[BOOTS_PATH, 11, _boots_rec(boots_n, [[H, DT.Part.LEGS]], cond), 100, _boots_rec(boots_n, [[H, DT.Part.TORSO], [H, DT.Part.LEGS]], cond), 70, _rec([], up)],
		[DANCE_PATH, 12, _rec([[H, DT.Part.TORSO]], cond), 100, _rec([[H, DT.Part.HEAD]], cond), 40, _rec([], up)],
		[BET_PATH, 13, _rec([], cond, 3), 100, _rec([], up, 2), 50, _rec([[H, DT.Part.TORSO]], cond, 1)],
		[LEDGER_PATH, 14, _rec([[H, DT.Part.SWORD_HAND]], cond), 100, _rec([[H, DT.Part.SWORD_HAND], [H, DT.Part.TORSO]], cond), 70, _rec([], up)],
	]


## ① 여섯 × 세 구간: 해냄(> 70) · 부분(1~70) · 못 해냄(0)의 한마디가 그 의뢰의 것이다.
func _check_reactions(errs: Array[String]) -> void:
	for row: Array in _rows():
		var commission := _commission(String(row[0]))
		var tag := String(row[0]).get_file()
		var full := _settle(String(row[0]), row[2], int(row[1]))
		var part := _settle(String(row[0]), row[4], int(row[1]))
		var zero := _settle(String(row[0]), row[6], int(row[1]))
		_expect(errs, int(full["score"]) == int(row[3]) and full["words"] == commission.success_line, "[① %s 해냄] 점수 %d · 말 '%s'" % [tag, full["score"], full["words"]])
		_expect(errs, int(part["score"]) == int(row[5]) and part["words"] == commission.partial_line, "[① %s 부분] 점수 %d (기대 %d) · 말 '%s'" % [tag, part["score"], row[5], part["words"]])
		_expect(errs, int(zero["score"]) == 0 and zero["words"] == commission.fail_line, "[① %s 못 해냄] 점수 %d · 말 '%s'" % [tag, zero["score"], zero["words"]])


## ② 3일차부터의 배율 200%로 본 항목의 합과 이름.
func _check_items(errs: Array[String]) -> void:
	# 경로 -> [해냄 합, 부분 합, 못 해냄 합]
	var want := {
		SWARM_PATH: [10, 0, -2], SPICE_PATH: [12, 2, -2], BOOTS_PATH: [12, 2, -2],
		DANCE_PATH: [12, 2, -2], BET_PATH: [6, -2, -4], LEDGER_PATH: [-10, -10, -6],  # R07b 결정 5105
	}
	for row: Array in _rows():
		var path := String(row[0])
		var tag := path.get_file()
		var expected: Array = want[path]
		var full := _settle(path, row[2], int(row[1]))
		var part := _settle(path, row[4], int(row[1]))
		var zero := _settle(path, row[6], int(row[1]))
		print("  INFO T175 %s: 해냄 %s · 부분 %s · 못 해냄 %s" % [tag, str(full["items"]), str(part["items"]), str(zero["items"])])
		_expect(errs, ReputationRules.items_total(full["items"]) == int(expected[0]), "[② %s 해냄] 합 %d (기대 %d) %s" % [tag, ReputationRules.items_total(full["items"]), expected[0], str(full["items"])])
		_expect(errs, ReputationRules.items_total(part["items"]) == int(expected[1]), "[② %s 부분] 합 %d (기대 %d) %s" % [tag, ReputationRules.items_total(part["items"]), expected[1], str(part["items"])])
		_expect(errs, ReputationRules.items_total(zero["items"]) == int(expected[2]), "[② %s 못 해냄] 합 %d (기대 %d) %s" % [tag, ReputationRules.items_total(zero["items"]), expected[2], str(zero["items"])])
	var ledger := _settle(LEDGER_PATH, _rows()[5][2], 14)
	var ledger_names := _names(ledger["items"])
	_expect(errs, ledger_names.has(ReputationRules.ITEM_ACCEPT_BAD) and ledger_names.has(ReputationRules.ITEM_SUCCESS_BAD) and not ledger_names.has(ReputationRules.ITEM_PERFECT) and not ledger_names.has(ReputationRules.ITEM_WIN),
		"[② 앙갚음] 항목 %s (기대 궂은일을 맡았다 · 궂은일을 해냈다, 흠 없이 · 이겼다 없음)" % str(ledger_names))
	var bet := _settle(BET_PATH, _rows()[4][2], 13)
	var bet_names := _names(bet["items"])
	_expect(errs, bet_names.has(ReputationRules.ITEM_ACCEPT_BAD) and bet_names.has(ReputationRules.ITEM_SUCCESS) and not bet_names.has(ReputationRules.ITEM_SUCCESS_BAD),
		"[② 내기] 항목 %s (기대 궂은일을 맡았다 · 해냈다 — 궂은일이 아니다)" % str(bet_names))


func _names(items: Array) -> Array[String]:
	var out: Array[String] = []
	for item: Array in items:
		out.append(String(item[0]))
	return out


## ③ 돌려보내면 평판이 그대로이고, 다음 화면의 한 줄이 decline_line이다(K · L).
func _check_decline(errs: Array[String]) -> void:
	for pair: Array in [[BOOTS_PATH, 11], [LEDGER_PATH, 14]]:
		var path := String(pair[0])
		var day := DayState.new(_economy(), _day_data([_commission(path), _plain("다음")]), null, null, _reputation())
		day.day_number = int(pair[1])
		var before := day.reputation
		_expect(errs, day.decline(), "[③ %s] 돌려보내지 못했다" % path.get_file())
		_expect(errs, day.reputation == before, "[③ %s] 돌려보냈더니 평판이 %d → %d" % [path.get_file(), before, day.reputation])
		_expect(errs, String(day.last_declined.get("line", "")) == _commission(path).decline_line, "[③ %s] 돌려보낸 한 줄 '%s'" % [path.get_file(), str(day.last_declined.get("line", ""))])
