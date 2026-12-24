extends SceneTree
## godot --headless --path . --script res://tests/pose_opening_stats.gd
## 같은 씨앗에서 몸통·다리 고정과 첫 예고를 읽는 반격을 비교한다.
const Bot := preload("res://tests/duel_bots.gd")
const DT := preload("res://scripts/duel/duel_types.gd")
const RULES := preload("res://data/duel_rules.tres")
const RAPIER := preload("res://data/weapons/rapier.tres")
const RUNS := 5
const JOBS := {
	"variants/first_blood_usurer": "read",
	"variants/guild_hat": "top",
	"variants/usurer_hand": "top",
	"story/edict_anselmo": "disarm",
	"story/draft_nino": "sequence",
}


func _initialize() -> void:
	call_deferred("_run")


func _run() -> void:
	var failed := false
	print("opponent,tier,aim,runs,grazes,guarded,seconds,timeouts,full")
	for number in range(1, 19):
		var opp := load("res://data/opponents/opponent_%02d.tres" % number) as OpponentData
		for tier in [0, opp.tier_count() - 1]:
			if number == 1:
				_measure(opp.at_tier(tier), tier, "keep")
				if _measure(opp.at_tier(tier), tier, "parry") > 0:
					failed = true
			_measure(opp.at_tier(tier), tier, "body")
			_measure(opp.at_tier(tier), tier, "legs")
			if _measure(opp.at_tier(tier), tier, "read") > 0:
				failed = true
	for path: String in JOBS:
		var job := load("res://data/commissions/%s.tres" % path) as Commission
		var tier := job.opponent.tier_count() - 1
		var opp := job.fit_opponent(job.opponent.at_tier(tier))
		if _measure(opp, tier, JOBS[path], job) > 0:
			failed = true
	quit(1 if failed else 0)


func _measure(opp: OpponentData, tier: int, mode: String, job: Commission = null) -> int:
	var grazes := 0
	var guarded := 0
	var timeouts := 0
	var full := 0
	var seconds := 0.0
	for s in range(1, RUNS + 1):
		var c := _play(opp, s, mode, job)
		seconds += c.time
		if c.end_reason == DT.EndReason.TIME_UP:
			timeouts += 1
		if job != null and job.evaluate(c.record) == 100:
			full += 1
		for hit in c.record.of_type(DuelRecord.ATTACK):
			if hit["result"] == DT.AttackResult.GRAZE:
				grazes += 1
			if hit.get("part_guarded", false):
				guarded += 1
	var label := job.resource_path.get_file() if job else mode
	print("%s,%d,%s,%d,%d,%d,%.1f,%d,%d" % [opp.display_name, tier + 1, label, RUNS, grazes, guarded, seconds / RUNS, timeouts, full])
	if job:
		return RUNS - full
	return timeouts + (guarded if mode in ["read", "parry"] else 0)


## 송곳이 없는 칸에서 몸통·다리 찌르기를 우선하고, 팔만 열리면 칼 든 쪽을 벤다.
static func open_cell(c: DuelCore, mode := "read") -> Array:
	var opp := c.opponent_data
	var mask := c.counter_parts()
	var wanted := DT.Part.TORSO
	if mode == "legs":
		wanted = DT.Part.LEGS
	elif mode != "body" and not (mask & (1 << wanted)):
		wanted = DT.Part.LEGS if mask & (1 << DT.Part.LEGS) else DT.Part.SWORD_ARM
	var height := DT.Height.LOW if wanted == DT.Part.LEGS else DT.Height.MID
	var direction := DT.Direction.CENTER
	for column in [DT.Direction.CENTER, DT.Direction.RIGHT, DT.Direction.LEFT]:
		if c.brain.pattern_root.cover_columns.has(column):
			continue
		direction = column
		if DuelCore.aim_part(direction, height, opp.sword_side, c.opponent_has_hat, opp.aim_table) == wanted:
			break
	return [direction, height]


func _play(opp: OpponentData, s: int, mode: String, job: Commission) -> DuelCore:
	var rng := RandomNumberGenerator.new()
	rng.seed = s
	var c := DuelCore.new()
	if job:
		c.setup(RULES, RAPIER, opp, rng, job.conditions, job.opponent_wears_hat)
	else:
		c.setup(RULES, RAPIER, opp, rng)
	var aim := [DT.Direction.CENTER, DT.Height.MID]
	var started := [false]
	var read := func(ev: Dictionary) -> void:
		if ev["type"] == DuelRecord.ATTACK and ev["result"] == DT.AttackResult.GRAZE and ev["part"] == DT.Part.TORSO:
			started[0] = true
		if ev["type"] == DuelRecord.TELL_START:
			aim.assign(open_cell(c, mode))
	c.event.connect(read)
	if mode == "keep":
		c.step(1)
		c.set_guard(true)
	var guard := func(_a: AttackData, _i: int) -> StringName:
		if mode == "keep":
			return &"keep"
		return &"parry" if mode in ["disarm", "parry"] else &"hold"
	var top := [opp.sword_side, DT.Height.HIGH]
	var counter := func(ev: Dictionary) -> Variant:
		if ev["recovery"] <= 0.0:
			return null
		if mode == "disarm":
			var margin := float(ev["recovery"]) - c.attack_windup(top[0], top[1])
			return top if ev["result"] == DT.StrikeResult.PARRIED and margin >= 0.5 - DisarmCondition.MARGIN_EPS else null
		if mode == "sequence" and not started[0] and DuelCore.aim_part(aim[0], aim[1], opp.sword_side, c.opponent_has_hat, opp.aim_table) != DT.Part.TORSO:
			return null
		return aim.duplicate()
	var finish := [DT.Direction.CENTER, DT.Height.LOW if mode == "sequence" else DT.Height.MID]
	var bot := Bot.new(c, {"guard_fn": guard, "step_fn": guard, "counter_fn": counter,
			"counter_delay": 0.15, "finisher": top if mode == "top" else finish, "want_distance": DT.Distance.ENGAGE})
	while not c.ended and c.time < RULES.time_limit + 1.0:
		c.tick(1.0 / 60.0)
		bot.update()
	c.event.disconnect(read)
	return c
