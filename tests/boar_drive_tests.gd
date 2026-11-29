extends RefCounted
## T186~T187: 몰이 의뢰(계획 058c, 결정 1032~1037). 의뢰의 데이터와 글의 갈림, 하루 밖, 이 판의 9칸 / 처음부터 tick으로 모는 판(씨앗 고정).
## 로드한 자원은 고치지 않는다(사본만). 자세 칸은 .tres에서 읽는다(사다리가 값을 옮겨도 이 파일은 그대로다).

const Bot := preload("res://tests/duel_bots.gd")
const DT := preload("res://scripts/duel/duel_types.gd")

const DRIVE_PATH := "res://data/commissions/variants/boar_drive.tres"
const BOAR_PATH := "res://data/opponents/opponent_09.tres"
const COMMISSION_DIR := "res://data/commissions"
const RULES_PATH := "res://data/duel_rules.tres"
const WEAPON_PATH := "res://data/weapons/rapier.tres"
const SCHEDULE_PATH := "res://data/day_schedule.tres"
const DAY_DIR := "res://data/days/"
const DELTA := 1.0 / 60.0
const HARD_STOP := 120.0
const MEET_AFTER := 0.2
## 판의 확률은 3일차의 값(하루의 기준)으로 둔다.
const OPENING_DAY := 3
const SEEDS: Array[int] = [1, 2, 3, 4, 5]
const CONTRAST_SEEDS: Array[int] = [1, 2, 3, 4]
const CONTRAST_TIME := 60.0
const SHOWN_PARTS: Array[int] = [DT.Part.HEAD, DT.Part.HAT, DT.Part.TORSO, DT.Part.LEGS]

var _tree: SceneTree
var _cycle := 0
var _seen_parts: Dictionary = {}


func list(tree: SceneTree) -> Array:
	_tree = tree
	return [
		{"id": "T186", "name": "몰이 의뢰의 데이터: 표의 칸, 글의 갈림, 하루 밖, 이 판의 9칸", "fn": t186_data},
		{"id": "T187", "name": "몰이의 판(봇): 리본으로 끝내면 100 · 몸통으로 끝내면 감점 · 스침은 채점 밖 · 맞받는 손의 대조", "fn": t187_duels},
	]


func cleanup() -> void:
	_tree = null


# ================================================================ 도우미

func _ok(errs: Array[String]) -> String:
	return "OK" if errs.is_empty() else ", ".join(errs)


func _expect(errs: Array[String], cond: bool, msg: String) -> void:
	if not cond:
		errs.append(msg)


func _drive() -> Commission:
	return load(DRIVE_PATH) as Commission


func _files_of(data: DayData) -> Array[String]:
	var out: Array[String] = []
	for c in data.commissions:
		out.append(c.resource_path.get_file() if c.resource_path != "" else c.client_name)
	return out


## 갈림의 낱말이 쓰인 곳마다 바로 앞에 "깊은 "이 오는가.
func _every_scar_is_deep(text: String) -> bool:
	var from := 0
	while true:
		var at := text.find("칼자국", from)
		if at < 0:
			return true
		if at < 3 or text.substr(at - 3, 3) != "깊은 ":
			return false
		from = at + 3
	return true


# ================================================================ T186 데이터

func t186_data() -> String:
	var errs: Array[String] = []
	var c := _drive()
	if c == null:
		return "boar_drive.tres가 Commission으로 로드되지 않는다"
	_check_rows(errs, c)
	_check_texts(errs, c)
	_check_off_schedule(errs)
	_check_nine_cells(errs, c)
	return _ok(errs)


## ①~④
func _check_rows(errs: Array[String], c: Commission) -> void:
	_expect(errs, c.client_name == "길드장의 아들 마테오", "[①] 의뢰인 '%s'" % c.client_name)
	_expect(errs, c.opponent != null and c.opponent.resource_path == BOAR_PATH, "[①] 상대가 opponent_09가 아니다")
	_expect(errs, c.opponent_wears_hat, "[①] 모자(리본)를 씌우지 않는다")
	_expect(errs, c.stage != null and c.stage.resource_path.get_file() == "piazza.tres", "[①] 무대가 광장이 아니다")
	_expect(errs, c.conditions.size() == 1, "[②] 조건이 하나가 아니다(%d)" % c.conditions.size())
	if c.conditions.size() == 1:
		var cond := c.conditions[0] as TargetPartCondition
		_expect(errs, cond != null and cond.target_part == DT.Part.HAT and cond.graze_penalty == 0 and cond.hit_penalty == 30,
			"[②] 지정 부위 모자 · 스침 감점 0 · 유효타 감점 30이 아니다")
	var pair := [c.opponent_posture_max, c.opponent_recover_posture]
	print("  INFO T186 자세 칸 %s" % str(pair))
	var in_ladder := (c.opponent_posture_max >= 5 and c.opponent_posture_max <= 7 and c.opponent_recover_posture == 3) \
		or (c.opponent_posture_max == 0 and c.opponent_recover_posture == 0)
	_expect(errs, in_ladder, "[③] 자세 칸 %s가 사다리의 범위(5~7 · 3 또는 0 · 0) 밖이다" % str(pair))
	_expect(errs, c.base_reward == 55 and c.tip_max == 25 and c.haggle_min_stars == 2,
		"[④] 보수 %d · 팁 %d · 눈높이 %d (기대 55 · 25 · 2)" % [c.base_reward, c.tip_max, c.haggle_min_stars])
	_expect(errs, c.reputation_effect == {"accept": 0, "success": 2, "fail": -1, "win": 1}, "[④] 평판 %s" % str(c.reputation_effect))
	_expect(errs, c.requires_flags.is_empty() and c.sets_flags.is_empty() and c.excluded_flags.is_empty() and c.partner == null,
		"[④] 플래그 셋이나 partner가 비어 있지 않다")


## ⑤ 사연의 문단 둘과 갈림의 낱말.
func _check_texts(errs: Array[String], c: Commission) -> void:
	var paras := c.dialogue.split("\n")
	_expect(errs, paras.size() == 2, "[⑤] 사연이 문단 %d개(기대 2)" % paras.size())
	if paras.size() == 2:
		for word in ["흠이 아닙니다", "깊은 칼자국"]:
			_expect(errs, paras[0].contains(word), "[⑤] 1문단에 '%s'가 없다" % word)
		for word in ["가슴께", "먼저 찌르면", "막은 뒤", "깊은 칼", "주저앉힌 뒤", "리본"]:
			_expect(errs, paras[1].contains(word), "[⑤] 2문단에 '%s'가 없다" % word)
	for word in ["막기만", "리본만입니다"]:
		_expect(errs, not c.dialogue.contains(word), "[⑤] 사연에 '%s'가 있다" % word)
	var texts := {"사연": c.dialogue, "partial_line": c.partial_line, "haggle_agree_line": c.haggle_agree_line, "haggle_refuse_line": c.haggle_refuse_line}
	for key: String in texts:
		_expect(errs, _every_scar_is_deep(String(texts[key])), "[⑤] %s의 '칼자국' 앞에 '깊은 '이 오지 않는다" % key)


## ⑥ 일정과 하루 데이터를 읽기만 한다.
func _check_off_schedule(errs: Array[String]) -> void:
	var listed: Array[String] = []
	var schedule := load(SCHEDULE_PATH) as DaySchedule
	for day_data in schedule.days:
		if day_data != null:
			listed.append_array(_files_of(day_data))
	for file in DirAccess.get_files_at(DAY_DIR):
		if file.trim_suffix(".remap").get_extension() == "tres":
			var data := load(DAY_DIR + file.trim_suffix(".remap")) as DayData
			if data != null:
				listed.append_array(_files_of(data))
	var tree_files: Array[String] = []
	for commission in CommissionLibrary.load_tree(COMMISSION_DIR):
		tree_files.append(commission.resource_path.get_file())
	_expect(errs, not listed.has("boar_drive.tres"), "[⑥] 몰이가 하루 목록에 있다(055 · 059 전에는 연습 화면으로만)")
	_expect(errs, tree_files.has("boar_drive.tres"), "[⑥] 몰이가 load_tree에 없다")


## ⑦ 모자 쓴 판의 조준 아홉 칸: 윗줄 머리 · 모자 · 모자, 가운데 줄 몸통, 아랫줄 다리.
func _check_nine_cells(errs: Array[String], c: Commission) -> void:
	var boar := c.opponent
	if boar == null:
		return
	var want := {
		DT.Height.HIGH: [DT.Part.HEAD, DT.Part.HAT, DT.Part.HAT],
		DT.Height.MID: [DT.Part.TORSO, DT.Part.TORSO, DT.Part.TORSO],
		DT.Height.LOW: [DT.Part.LEGS, DT.Part.LEGS, DT.Part.LEGS],
	}
	# 열: 가운데(찌르기) · 칼 쪽 · 반대쪽.
	var directions: Array[int] = [DT.Direction.CENTER, boar.sword_side, 2 - boar.sword_side if boar.sword_side != DT.Direction.CENTER else DT.Direction.LEFT]
	for height: int in want:
		var row: Array = want[height]
		for column in 3:
			var got := DuelCore.aim_part(directions[column], height, boar.sword_side, c.opponent_wears_hat, boar.aim_table)
			_expect(errs, got == int(row[column]), "[⑦] 높이 %d 열 %d의 부위 %d (기대 %d)" % [height, column, got, int(row[column])])


# ================================================================ T187 판

func _start_meet(ev: Dictionary) -> Variant:
	return float(ev["t"]) + MEET_AFTER


## 막은 방향 중단으로 받아친다(빈틈이 있는 타격에서만).
func _mid_counter(ev: Dictionary) -> Variant:
	if float(ev["recovery"]) <= 0.0:
		return null
	var atk := ev["attack"] as AttackData
	return [atk.direction, DT.Height.MID]


## 아홉 칸을 차례로 도는 받아치기: 스침이 여러 부위에 남는다.
func _cycle_counter(ev: Dictionary) -> Variant:
	if float(ev["recovery"]) <= 0.0:
		return null
	var cell := _cycle % 9
	_cycle += 1
	return [cell % 3, floori(cell / 3.0)]


func _top() -> Array:
	return [DT.Direction.LEFT, DT.Height.HIGH]


func _center_mid() -> Array:
	return [DT.Direction.CENTER, DT.Height.MID]


func _cfg(meet: bool, finisher: Variant, counter: Callable) -> Dictionary:
	var cfg := {"counter_fn": counter, "counter_delay": 0.25, "want_distance": DT.Distance.ENGAGE}
	if meet:
		cfg["meet_fn"] = _start_meet
	if finisher != null:
		cfg["finisher"] = finisher
	return cfg


## 의뢰의 상대(1단 · 의뢰의 자세 칸 · 날의 확률)와 조건으로 limit초까지 처음부터 tick으로 몬다.
## swap_to가 비어 있지 않으면 몸통에 유효타가 들어간 뒤 끝내기를 그 칸으로 바꾼다(cfg는 봇과 같은 사전이다).
func _play(commission: Commission, cfg: Dictionary, seed_value: int, limit: float, swap_to: Array = []) -> DuelCore:
	var rules := load(RULES_PATH) as DuelRules
	var base := commission.fit_opponent(commission.opponent.at_tier(0))
	var opponent := base.with_opening(rules.opening_chance_for(base.opening_chance, OPENING_DAY))
	var rng := RandomNumberGenerator.new()
	rng.seed = seed_value
	_cycle = 0
	var core := DuelCore.new()
	core.setup(rules, load(WEAPON_PATH), opponent, rng, commission.conditions, commission.opponent_wears_hat)
	var bot := Bot.new(core, cfg)
	var scanned := 0
	var swapped := swap_to.is_empty()
	while not core.ended and core.time < limit:
		core.tick(DELTA)
		bot.update()
		if not swapped:
			var events := core.record.events
			while scanned < events.size():
				var ev: Dictionary = events[scanned]
				scanned += 1
				if ev["type"] == DuelRecord.ATTACK and int(ev["result"]) == DT.AttackResult.HIT and int(ev["part"]) == DT.Part.TORSO:
					cfg["finisher"] = swap_to
					swapped = true
	for ev: Dictionary in core.record.of_type(DuelRecord.ATTACK):
		_seen_parts[int(ev["part"])] = true
	return core


## 결과(GRAZE · HIT)가 result인 ATTACK의 부위들(순서대로).
func _parts_of(core: DuelCore, result: int) -> Array[int]:
	var out: Array[int] = []
	for ev: Dictionary in core.record.of_type(DuelRecord.ATTACK):
		if int(ev["result"]) == result:
			out.append(int(ev["part"]))
	return out


func _cells_cut(core: DuelCore) -> int:
	var total := 0
	for ev: Dictionary in core.record.of_type(DuelRecord.ATTACK):
		total += int(ev.get("cells", 0))
	return total


func _by_condition(core: DuelCore) -> bool:
	return core.ended and core.record.end_reason == DT.EndReason.CONDITION


func _fingerprint(c: Commission) -> String:
	var boar := c.opponent
	var cond := c.conditions[0] as TargetPartCondition
	return "%d|%d|%d|%d|%d|%d|%s|%.2f|%d|%s" % [c.opponent_posture_max, c.opponent_recover_posture, c.base_reward, c.conditions.size(),
		cond.target_part, cond.hit_penalty, str(c.opponent_wears_hat), boar.opening_chance, boar.posture_max, str(Array(boar.aim_table))]


func t187_duels() -> String:
	var errs: Array[String] = []
	var c := _drive()
	if c == null:
		return "boar_drive.tres가 Commission으로 로드되지 않는다"
	var before := _fingerprint(c)
	_seen_parts = {}
	_check_ribbon(errs, c)
	_check_chest(errs, c)
	_check_grazes(errs, c)
	_check_contrast(errs, c)
	for part: int in _seen_parts:
		_expect(errs, SHOWN_PARTS.has(part), "[⑤] 이 판에서 부위 %d를 쳤다(머리 · 모자 · 몸통 · 다리만 선다)" % part)
	_expect(errs, _fingerprint(c) == before, "[⑥] 로드한 자원이 달라졌다")
	return _ok(errs)


## ① 맞받고 윗줄 옆 베기로 끝내는 봇: 100점이고 마지막 유효타는 모자다.
func _check_ribbon(errs: Array[String], c: Commission) -> void:
	var done := 0
	for seed_value in SEEDS:
		var core := _play(c, _cfg(true, _top(), _mid_counter), seed_value, HARD_STOP)
		var hits := _parts_of(core, DT.AttackResult.HIT)
		var score := c.evaluate(core.record)
		print("  INFO T187 ① 씨앗 %d: %.1f초 끝 %d 점수 %d 유효타 %s" % [seed_value, core.time, core.record.end_reason, score, str(hits)])
		if _by_condition(core):
			_expect(errs, not hits.is_empty() and hits[hits.size() - 1] == DT.Part.HAT, "[① 씨앗 %d] 조건으로 끝났는데 마지막 유효타가 모자가 아니다 %s" % [seed_value, str(hits)])
			if score == 100:
				done += 1
	_expect(errs, done >= 1, "[①] 맞받고 리본으로 끝내 100점인 판이 씨앗 1~5에 없다")


## ② 맞받고 가운데로 끝내는 봇: 몸통에 유효타가 들어가고 100점이 아니다. 몸통 뒤에 리본으로 끝낸 판은 감점만큼이다.
func _check_chest(errs: Array[String], c: Commission) -> void:
	var penalty := (c.conditions[0] as TargetPartCondition).hit_penalty
	var torso_runs := 0
	for seed_value in SEEDS:
		var core := _play(c, _cfg(true, _center_mid(), _mid_counter), seed_value, HARD_STOP, _top())
		var hits := _parts_of(core, DT.AttackResult.HIT)
		var score := c.evaluate(core.record)
		print("  INFO T187 ② 씨앗 %d: %.1f초 끝 %d 점수 %d 유효타 %s" % [seed_value, core.time, core.record.end_reason, score, str(hits)])
		if hits.is_empty() or hits[0] != DT.Part.TORSO:
			continue
		torso_runs += 1
		_expect(errs, score != 100, "[② 씨앗 %d] 몸통에 유효타가 들어갔는데 100점이다" % seed_value)
		if _by_condition(core):
			var off := 0
			for part in hits:
				if part != DT.Part.HAT:
					off += 1
			_expect(errs, score == maxi(100 - penalty * off, 0), "[② 씨앗 %d] 점수 %d (기대 %d, 다른 부위 유효타 %d번)" % [seed_value, score, maxi(100 - penalty * off, 0), off])
	_expect(errs, torso_runs >= 1, "[②] 가운데로 끝내 몸통에 유효타가 든 판이 씨앗 1~5에 없다")


## ③ 스침이 여러 부위에 남아도 리본으로 끝내면 100이다(유효타가 모자뿐인 판).
func _check_grazes(errs: Array[String], c: Commission) -> void:
	var done := 0
	for seed_value in SEEDS:
		var core := _play(c, _cfg(true, _top(), _cycle_counter), seed_value, HARD_STOP)
		var hits := _parts_of(core, DT.AttackResult.HIT)
		var grazes := _parts_of(core, DT.AttackResult.GRAZE)
		var kinds: Dictionary = {}
		for part in grazes:
			kinds[part] = true
		var score := c.evaluate(core.record)
		print("  INFO T187 ③ 씨앗 %d: %.1f초 끝 %d 점수 %d 스침 부위 %d종 유효타 %s" % [seed_value, core.time, core.record.end_reason, score, kinds.size(), str(hits)])
		var only_hat := not hits.is_empty()
		for part in hits:
			only_hat = only_hat and part == DT.Part.HAT
		if _by_condition(core) and only_hat:
			_expect(errs, score == 100, "[③ 씨앗 %d] 스침 %d종 뒤 리본으로 끝냈는데 점수 %d (기대 100)" % [seed_value, kinds.size(), score])
			if kinds.size() >= 2:
				done += 1
	_expect(errs, done >= 1, "[③] 스침을 둘 이상의 부위에 내고 리본으로만 끝낸 판이 씨앗 1~5에 없다")


## ④ 같은 씨앗 넷 × 60초: 맞받는 봇이 깎은 자세 칸의 합이 맞받지 않는 봇보다 많다(끝내기는 둘 다 없다).
func _check_contrast(errs: Array[String], c: Commission) -> void:
	var met := 0
	var held := 0
	for seed_value in CONTRAST_SEEDS:
		met += _cells_cut(_play(c, _cfg(true, null, _mid_counter), seed_value, CONTRAST_TIME))
		held += _cells_cut(_play(c, _cfg(false, null, _mid_counter), seed_value, CONTRAST_TIME))
	print("  INFO T187 ④ 깎은 자세 칸의 합: 맞받는 봇 %d · 맞받지 않는 봇 %d" % [met, held])
	_expect(errs, met > held, "[④] 맞받는 봇이 깎은 자세 %d가 맞받지 않는 봇 %d보다 많지 않다" % [met, held])
