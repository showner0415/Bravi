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
		{"id": "T227", "name": "조건 글의 부위 이름을 의뢰가 덮어쓴다(몰이의 리본)", "fn": t227_condition_label},
		{"id": "T228", "name": "몰이의 결투 화면은 '리본'만 쓴다, 다른 판은 그대로", "fn": t228_duel_hud_label},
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


## 덧조건(R08e 물러섬 금지)을 뺀 본 조건만의 사본 — 본 조건 채점을 보는 T187이 쓴다. 배열은 대입으로 갈아 끼워 원본 자원을 안 건드린다.
func _drive_main() -> Commission:
	var main := _drive().duplicate() as Commission
	var none: Array[CommissionCondition] = []
	main.modifiers = none
	return main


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


## ⑥ 일정을 읽기만 한다. 몰이는 제날(12일차) 목록의 앞 셋 안이다(계획 059).
func _check_off_schedule(errs: Array[String]) -> void:
	var schedule := load(SCHEDULE_PATH) as DaySchedule
	var front := _files_of(schedule.day_for(12)).slice(0, 3)
	var tree_files: Array[String] = []
	for commission in CommissionLibrary.load_tree(COMMISSION_DIR):
		tree_files.append(commission.resource_path.get_file())
	_expect(errs, front.has("boar_drive.tres"), "[⑥] 몰이가 12일차 목록의 앞 셋 %s에 없다(계획 059)" % str(front))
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
	var main := _drive_main()
	_check_ribbon(errs, c, main)
	_check_chest(errs, c, main)
	_check_grazes(errs, c, main)
	_check_contrast(errs, c)
	for part: int in _seen_parts:
		_expect(errs, SHOWN_PARTS.has(part), "[⑤] 이 판에서 부위 %d를 쳤다(머리 · 모자 · 몸통 · 다리만 선다)" % part)
	_expect(errs, _fingerprint(c) == before, "[⑥] 로드한 자원이 달라졌다")
	return _ok(errs)


## ① 맞받고 윗줄 옆 베기로 끝내는 봇: 100점이고 마지막 유효타는 모자다.
func _check_ribbon(errs: Array[String], c: Commission, main: Commission) -> void:
	var done := 0
	for seed_value in SEEDS:
		var core := _play(c, _cfg(true, _top(), _mid_counter), seed_value, HARD_STOP)
		var hits := _parts_of(core, DT.AttackResult.HIT)
		var score := main.evaluate(core.record)
		print("  INFO T187 ①씨앗 %d: %.1f초 끝 %d 점수 %d 유효타 %s" % [seed_value, core.time, core.record.end_reason, score, str(hits)])
		if _by_condition(core):
			_expect(errs, not hits.is_empty() and hits[hits.size() - 1] == DT.Part.HAT, "[① 씨앗 %d] 조건으로 끝났는데 마지막 유효타가 모자가 아니다 %s" % [seed_value, str(hits)])
			if score == 100:
				done += 1
	_expect(errs, done >= 1, "[①] 맞받고 리본으로 끝내 100점인 판이 씨앗 1~5에 없다")


## ② 맞받고 가운데로 끝내는 봇: 몸통에 유효타가 들어가고 100점이 아니다. 몸통 뒤에 리본으로 끝낸 판은 감점만큼이다.
func _check_chest(errs: Array[String], c: Commission, main: Commission) -> void:
	var penalty := (c.conditions[0] as TargetPartCondition).hit_penalty
	var torso_runs := 0
	for seed_value in SEEDS:
		var core := _play(c, _cfg(true, _center_mid(), _mid_counter), seed_value, HARD_STOP, _top())
		var hits := _parts_of(core, DT.AttackResult.HIT)
		var score := main.evaluate(core.record)
		print("  INFO T187 ②씨앗 %d: %.1f초 끝 %d 점수 %d 유효타 %s" % [seed_value, core.time, core.record.end_reason, score, str(hits)])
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
func _check_grazes(errs: Array[String], c: Commission, main: Commission) -> void:
	var done := 0
	for seed_value in SEEDS:
		var core := _play(c, _cfg(true, _top(), _cycle_counter), seed_value, HARD_STOP)
		var hits := _parts_of(core, DT.AttackResult.HIT)
		var grazes := _parts_of(core, DT.AttackResult.GRAZE)
		var kinds: Dictionary = {}
		for part in grazes:
			kinds[part] = true
		var score := main.evaluate(core.record)
		print("  INFO T187 ③씨앗 %d: %.1f초 끝 %d 점수 %d 스침 부위 %d종 유효타 %s" % [seed_value, core.time, core.record.end_reason, score, kinds.size(), str(hits)])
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



# ================================================================ T227 조건 글

const FEATHER_PATH := "res://data/commissions/feather_cut.tres"
const DUEL_PATH := "res://scenes/duel/duel.tscn"
const Plain := preload("res://tests/plain_opponent.gd")

const HAT_TEXT := "모자로 끝내기 — 유효타만 본다. 모자에 유효타 한 번. 스침은 어디든 괜찮고, 다른 곳의 유효타는 감점."
const RIBBON_TEXT := "리본으로 끝내기 — 유효타만 본다. 리본에 유효타 한 번. 스침은 어디든 괜찮고, 다른 곳의 유효타는 감점."
const LEG_TEXT := "다리만 — 스침도 본다. 다리에 유효타 한 번. 다른 곳은 스치기만 해도 감점."


## 조건 하나의 새 자원(로드한 원본은 고치지 않는다 — 캐시가 뒤 테스트를 오염시킨다).
func _cond(part: int, graze_penalty: int, label: String) -> TargetPartCondition:
	var c := TargetPartCondition.new()
	c.target_part = part
	c.graze_penalty = graze_penalty
	c.target_label = label
	return c


## 몰이 의뢰의 사본: 조건을 따로 복사해(duplicate는 얕아서 조건을 원본과 나눈다) 칸을 정한다.
func _drive_copy(label: String) -> Commission:
	var copy := _drive().duplicate() as Commission
	var conds: Array[CommissionCondition] = []
	for condition in _drive().conditions:
		var own := condition.duplicate() as CommissionCondition
		if own is TargetPartCondition:
			(own as TargetPartCondition).target_label = label
		conds.append(own)
	copy.conditions = conds
	return copy


func _ev(part: int, result: int, extra := {}) -> Dictionary:
	var ev := {
		"type": DuelRecord.ATTACK, "part": part, "result": result, "direction": DT.Direction.CENTER,
		"height": DT.Height.HIGH, "distance": DT.Distance.ENGAGE, "pressed_distance": DT.Distance.ENGAGE,
		"opponent_posture": 3, "opponent_state": 0, "rash": false, "posture_gain": 0,
		"cells": 1, "dodged": false, "lunge": false,
	}
	ev.merge(extra, true)
	return ev


func _record(events: Array) -> DuelRecord:
	var record := DuelRecord.new()
	for ev: Dictionary in events:
		record.add(ev)
	return record


func t227_condition_label() -> String:
	var errs: Array[String] = []
	var G := DT.AttackResult.GRAZE
	var H := DT.AttackResult.HIT
	# ① 칸이 빈 조건: 지금과 글자까지 같다.
	var blank_hat := _cond(DT.Part.HAT, 0, "")
	var blank_leg := _cond(DT.Part.LEGS, 10, "")
	_expect(errs, blank_hat.describe() == HAT_TEXT, "[①] 모자 · 유효타만의 describe가 달라졌다: %s" % blank_hat.describe())
	_expect(errs, blank_leg.describe() == LEG_TEXT, "[①] 다리 · 스침도의 describe가 달라졌다: %s" % blank_leg.describe())
	_expect(errs, blank_hat.check_end(_record([_ev(DT.Part.HAT, H)])) == "모자에 유효타", "[①] 모자 유효타 기록의 check_end가 달라졌다")
	for part in DT.PART_NAMES.size():
		_expect(errs, blank_hat.label_for(part) == "", "[①] 칸이 빈데 label_for(%d)가 비지 않았다" % part)
	# ② "리본" 사본.
	var ribbon := _cond(DT.Part.HAT, 0, "리본")
	_expect(errs, ribbon.describe() == RIBBON_TEXT, "[②] describe: %s" % ribbon.describe())
	var end_text := ribbon.check_end(_record([_ev(DT.Part.HAT, H)]))
	_expect(errs, end_text == "리본에 유효타", "[②] check_end: %s" % end_text)
	var made := _record([_ev(DT.Part.HAT, H)])
	var missed := _record([_ev(DT.Part.TORSO, G)])
	for rec: DuelRecord in [made, missed]:
		var lines := ribbon.explain(rec)
		_expect(errs, not lines.is_empty(), "[②] explain이 비었다")
		for line in lines:
			_expect(errs, not line.contains("모자"), "[②] explain에 '모자'가 있다: %s" % line)
	_expect(errs, ribbon.explain(made)[0] == "리본에 유효타 — 100점에서 시작", "[②] 넣음 줄: %s" % ribbon.explain(made)[0])
	_expect(errs, ribbon.explain(missed)[0] == "리본에 유효타를 넣지 못했다 — 0점", "[②] 못 넣음 줄: %s" % ribbon.explain(missed)[0])
	var ribbon_graze := _cond(DT.Part.HAT, 10, "리본")
	_expect(errs, ribbon_graze.describe().begins_with("리본만 — "), "[②] 스침도 갈래: %s" % ribbon_graze.describe())
	_expect(errs, ribbon.label_for(DT.Part.HAT) == "리본", "[②] label_for(모자)")
	_expect(errs, ribbon.label_for(DT.Part.TORSO) == "", "[②] label_for(몸통)")
	# ③ 판정은 그대로다.
	var records: Array[DuelRecord] = [
		_record([_ev(DT.Part.HAT, H)]),
		_record([_ev(DT.Part.TORSO, H), _ev(DT.Part.HAT, H)]),
		_record([_ev(DT.Part.HAT, G), _ev(DT.Part.LEGS, G)]),
		_record([]),
		_record([_ev(DT.Part.TORSO, G), _ev(DT.Part.LEGS, G), _ev(DT.Part.HEAD, G), _ev(DT.Part.HAT, H)]),
		_record([_ev(DT.Part.TORSO, G), _ev(DT.Part.LEGS, G)]),
	]
	var gray := _cond(DT.Part.HAT, 10, "")
	var gray_ribbon := _cond(DT.Part.HAT, 10, "리본")
	for i in records.size():
		var rec := records[i]
		_expect(errs, blank_hat.evaluate(rec) == ribbon.evaluate(rec), "[③ 기록 %d] evaluate가 갈린다" % i)
		_expect(errs, (blank_hat.check_end(rec) == "") == (ribbon.check_end(rec) == ""), "[③ 기록 %d] check_end의 빔/참이 갈린다" % i)
		_expect(errs, gray.evaluate(rec) == gray_ribbon.evaluate(rec), "[③ 기록 %d] 스침도 evaluate가 갈린다" % i)
	# ④ 데이터. 수는 나무에서 센다.
	var labelled: Array[String] = []
	for commission in CommissionLibrary.load_tree(COMMISSION_DIR):
		for condition in commission.conditions:
			if condition is TargetPartCondition and (condition as TargetPartCondition).target_label != "":
				labelled.append(commission.resource_path.get_file())
	var want_labelled: Array[String] = []
	want_labelled.append("boar_drive.tres")
	want_labelled.append("boar_ribbon.tres")  # 107(2872) — 같은 리본
	want_labelled.append("pippo_cap.tres")  # 119c — 모자의 깃털
	_expect(errs, labelled == want_labelled, "[④] target_label이 빈 것이 아닌 의뢰가 %s (기대 boar_drive.tres · boar_ribbon.tres · pippo_cap.tres)" % str(labelled))
	var drive_cond := _drive().conditions[0] as TargetPartCondition
	_expect(errs, drive_cond != null and drive_cond.target_part == DT.Part.HAT and drive_cond.target_label == "리본", "[④] 몰이 조건이 모자 · '리본'이 아니다")
	return _ok(errs)


# ================================================================ T228 결투 화면

func _spawn(commission: Commission) -> Node:
	var duel: Node = (load(DUEL_PATH) as PackedScene).instantiate()
	if commission != null:
		var pinned := commission.duplicate() as Commission
		pinned.opponent = Plain.of(commission.opponent)
		duel.set("commission", pinned)
	else:
		duel.set("practice_opponent", Plain.of(load(BOAR_PATH) as OpponentData))
	duel.set("mouse_aim_enabled", false)
	duel.set("rng_seed", 1)
	_tree.root.add_child(duel)
	return duel


func _aim_label(duel: Node) -> Label:
	return duel.get_node("HUD").get("_aim_label") as Label


## 그 조준으로 한 프레임 흘린 뒤의 조준 글자.
func _aim_text(duel: Node, direction: int, height: int) -> String:
	var core: DuelCore = duel.get("core")
	core.set_aim(direction, height)
	duel.call("advance", DELTA)
	return _aim_label(duel).text


## 모자를 노리는 칸(없으면 [-1, -1]).
func _hat_cell(duel: Node) -> Array[int]:
	var core: DuelCore = duel.get("core")
	for direction in 3:
		for height in 3:
			core.set_aim(direction, height)
			if core.current_aim_part() == DT.Part.HAT:
				return [direction, height]
	return [-1, -1]


func _describe_all(duel: Node) -> Array[String]:
	var G := DT.AttackResult.GRAZE
	var out: Array[String] = []
	var evs: Array[Dictionary] = [
		_ev(DT.Part.HAT, G),
		_ev(DT.Part.HAT, G, {"cells": 2}),
		_ev(DT.Part.HAT, DT.AttackResult.HIT),
		_ev(DT.Part.HAT, DT.AttackResult.BLOCKED),
		_ev(DT.Part.HAT, G, {"lunge": true}),
	]
	for ev in evs:
		out.append(str(duel.get_node("HUD").call("_describe", ev)))
	return out


func t228_duel_hud_label() -> String:
	var errs: Array[String] = []
	var drive := _drive()
	var feather := load(FEATHER_PATH) as Commission
	# ① part_name의 갈래.
	_expect(errs, DuelHud.part_name(drive, DT.Part.HAT) == "리본", "[①] 몰이의 모자가 '리본'이 아니다")
	for part in [DT.Part.HEAD, DT.Part.TORSO, DT.Part.LEGS]:
		_expect(errs, DuelHud.part_name(drive, part) == DT.PART_NAMES[part], "[①] 몰이의 부위 %d가 그대로가 아니다" % part)
	_expect(errs, DuelHud.part_name(feather, DT.Part.HAT) == "모자", "[①] 깃털 자르기의 모자가 '모자'가 아니다")
	_expect(errs, DuelHud.part_name(null, DT.Part.HAT) == "모자", "[①] 의뢰가 없을 때 모자가 '모자'가 아니다")
	# ② 몰이 판의 조준 글.
	var boar_duel := _spawn(drive)
	var cell := _hat_cell(boar_duel)
	_expect(errs, cell[0] >= 0, "[②] 몰이 판에 모자 칸이 없다")
	if cell[0] >= 0:
		var text := _aim_text(boar_duel, cell[0], cell[1])
		_expect(errs, text.contains("→ 리본") and not text.contains("모자"), "[②] 몰이 판의 모자 칸 조준 글: %s" % text)
	var feather_duel := _spawn(feather)
	var feather_cell := _hat_cell(feather_duel)
	_expect(errs, feather_cell[0] >= 0, "[②] 깃털 판에 모자 칸이 없다")
	if feather_cell[0] >= 0:
		var text := _aim_text(feather_duel, feather_cell[0], feather_cell[1])
		_expect(errs, text.contains("→ 모자") and not text.contains("리본"), "[②] 깃털 판의 모자 칸 조준 글: %s" % text)
	var free_duel := _spawn(null)
	var free_core: DuelCore = free_duel.get("core")
	var free_text := _aim_text(free_duel, DT.Direction.CENTER, DT.Height.HIGH)
	_expect(errs, free_text.contains("→ " + DT.PART_NAMES[free_core.current_aim_part()]) and not free_text.contains("리본"), "[②] 자유 결투의 조준 글: %s" % free_text)
	# ③ 칸을 비운 사본의 판과 자리 · 줄 수가 같다.
	var blank_duel := _spawn(_drive_copy(""))
	if cell[0] >= 0:
		var blank_text := _aim_text(blank_duel, cell[0], cell[1])
		_expect(errs, blank_text.contains("→ 모자"), "[③] 칸이 빈 사본의 조준 글에 '모자'가 없다: %s" % blank_text)
		var panel_a: float = (boar_duel.get_node("HUD").get("_aim_panel") as Panel).offset_top
		var panel_b: float = (blank_duel.get_node("HUD").get("_aim_panel") as Panel).offset_top
		_expect(errs, is_equal_approx(panel_a, panel_b), "[③] 조준 패널 offset_top %s / %s" % [panel_a, panel_b])
		var lines_a := _aim_label(boar_duel).get_line_count()
		var lines_b := _aim_label(blank_duel).get_line_count()
		_expect(errs, lines_a == lines_b, "[③] 조준 글의 줄 수 %d / %d" % [lines_a, lines_b])
	# ④ 기록 줄.
	var ribbon_lines := _describe_all(boar_duel)
	var hat_lines := _describe_all(feather_duel)
	for i in ribbon_lines.size():
		_expect(errs, ribbon_lines[i].contains("리본") and not ribbon_lines[i].contains("모자"), "[④ %d] 몰이 판의 기록 줄: %s" % [i, ribbon_lines[i]])
		_expect(errs, hat_lines[i].contains("모자"), "[④ %d] 깃털 판의 기록 줄: %s" % [i, hat_lines[i]])
		_expect(errs, ribbon_lines[i].replace("리본", "모자") == hat_lines[i], "[④ %d] 낱말을 빼도 다르다: %s / %s" % [i, ribbon_lines[i], hat_lines[i]])
	boar_duel.free()
	feather_duel.free()
	free_duel.free()
	blank_duel.free()
	return _ok(errs)
