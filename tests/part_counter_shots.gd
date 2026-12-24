extends Node
const QuietExit := preload("res://tests/quiet_exit.gd")
## 부위별 반격 재현 찍기(계획 R02 작업 7, R02b 작업 6): 바르톨로의 왼쪽 베기 한 번을 막은 뒤 다섯 장면과, 판 P2의 장(타격 순간 · 하루 화면)을 실제 코어로 놓는다.
## 실행: tests/run_part_counter_shots.ps1 (-Shots <폴더>면 창을 열어 PNG도 남긴다). 장면마다 "누르기 직전"과 "판정 직후" 두 장.
## 줄: "counter,<장면>,<누른 때>,<판정>[,FAIL]"(판정이 기대와 다르면 FAIL), "overlap,<장>,<효과 글>,<노드>,<넓이>".

const DT := preload("res://scripts/duel/duel_types.gd")
const Session := preload("res://scripts/game_session.gd")
const Bot := preload("res://tests/duel_bots.gd")

const RULES_PATH := "res://data/duel_rules.tres"
const WEAPON_PATH := "res://data/weapons/rapier.tres"
const OPPONENT_PATH := "res://data/opponents/opponent_01.tres"
const EFFECTS_PATH := "res://data/part_effects.tres"
const ATTACK_NAME := "왼쪽 베기"
const DELTA := 1.0 / 60.0
const SETTLE := 1e-9
const PRESS_EPS := 1e-7
const GIVE_UP := 12.0
const SETTLE_MSEC := 250

## 계획 7절의 표: 막은 타격 뒤 d초에 조준 부위를 눌렀을 때의 판정.
const SCENES := [
	{"name": "body", "d": 0.15, "part": DT.Part.TORSO, "outcome": "스침 — 몸통"},
	{"name": "arm", "d": 0.15, "part": DT.Part.SWORD_ARM, "outcome": "스침 — 칼 든 팔 · 팔 둔함 3"},
	{"name": "late-arm", "d": 0.25, "part": DT.Part.SWORD_ARM, "outcome": "닿지 않음"},
	{"name": "late-body", "d": 0.25, "part": DT.Part.TORSO, "outcome": "스침 — 몸통"},
	{"name": "too-late", "d": 0.40, "part": DT.Part.TORSO, "outcome": "닿지 않음"},
	{"name": "guarded-body", "height": DT.Height.MID, "d": 0.15, "part": DT.Part.TORSO, "outcome": "가린 부위 — 몸통"},
	{"name": "open-leg", "height": DT.Height.MID, "d": 0.15, "part": DT.Part.LEGS, "outcome": "스침 — 다리"},
]

const FIRST_BLOOD_PATH := "res://data/commissions/first_blood.tres"
const SPAR_PATH := "res://data/commissions/spar.tres"
const USURER_PATH := "res://data/commissions/variants/first_blood_usurer.tres"
const LORENZO_PATH := "res://data/opponents/opponent_03.tres"
const AGOSTINO_PATH := "res://data/opponents/opponent_05.tres"
const TELL_PROGRESS := 0.5

## 판 P2의 장(계획 R02b 작업 6). 판의 상대는 데이터 그대로이고 화면의 시계를 코어와 함께 흘려 번쩍임이 실제의 때에 선다.
## kind: strike(막은 타격 뒤 d초) · graze_tell(스친 뒤 다음 예비 동작) · graze_now(스친 직후) · tell(예비 동작 한가운데).
## roll: 그 패턴의 빈틈 굴림을 이 값으로 고정(0이면 열리고 0.99면 안 열린다). 기본 장 다섯의 body-before · arm-before가 P2-2의 장이다.
const EXTRA := [
	{"name": "early-hold", "kind": "tell", "attack": "왼쪽 베기", "height": DT.Height.HIGH, "guard": &"keep", "prehold": true},
	{"name": "brace", "kind": "strike", "attack": "왼쪽 베기", "height": DT.Height.HIGH, "guard": &"keep", "prehold": true, "d": 0.08, "result": DT.StrikeResult.BLOCKED, "expect": "brace"},
	{"name": "finish-hat", "kind": "finish", "attack": "왼쪽 베기", "commission": "res://data/commissions/variants/guild_hat.tres", "guard": &"hold"},
	{"name": "tier9-tell", "tier": 9, "kind": "tell", "attack": "오른쪽 베기", "height": DT.Height.MID, "guard": &"hold"},
	{"name": "tier9-open", "tier": 9, "kind": "strike", "attack": "오른쪽 베기", "height": DT.Height.MID, "guard": &"hold", "roll": 0.0, "d": 0.15, "result": DT.StrikeResult.BLOCKED, "expect": "open"},
	{"name": "tier9-parry", "tier": 9, "kind": "strike", "attack": "오른쪽 베기", "height": DT.Height.MID, "guard": &"parry", "roll": 0.0, "d": 0.15, "result": DT.StrikeResult.PARRIED, "expect": "open"},
	{"name": "sweep-high", "kind": "tell", "opponent": "res://data/opponents/opponent_02.tres", "attack": "휩쓸기", "variant": 0, "guard": &"hold"},
	{"name": "stairs-high", "kind": "tell", "opponent": "res://data/opponents/opponent_04.tres", "attack": "층층 찌르기", "guard": &"hold"},
	{"name": "sweep-hat", "kind": "strike", "opponent": "res://data/opponents/opponent_02.tres", "commission": "res://data/commissions/variants/guild_hat.tres", "attack": "휩쓸기", "variant": 0, "guard": &"hold", "roll": 0.0, "d": 0.2, "result": DT.StrikeResult.BLOCKED, "expect": "open"},
	{"name": "boar-low", "kind": "strike", "opponent": "res://data/opponents/opponent_09.tres", "attack": "엄니 왼", "height": DT.Height.LOW, "guard": &"hold", "roll": 0.0, "d": 0.15, "result": DT.StrikeResult.BLOCKED, "expect": "open"},
	{"name": "single-column", "kind": "strike", "opponent": "res://data/opponents/opponent_17.tres", "attack": "자리 잡기", "guard": &"hold", "roll": 0.0, "d": 0.15, "result": DT.StrikeResult.BLOCKED, "expect": "open"},
	{"name": "withdraw-far", "kind": "strike", "opponent": "res://data/opponents/opponent_07.tres", "attack": "치고 빠지기", "guard": &"hold", "roll": 0.0, "d": 0.1, "result": DT.StrikeResult.BLOCKED, "expect": "far"},
	{"name": "withdraw-close", "kind": "strike", "opponent": "res://data/opponents/opponent_07.tres", "attack": "치고 빠지기", "guard": &"hold", "roll": 0.0, "d": 0.1, "result": DT.StrikeResult.BLOCKED, "expect": "chased"},
	{"name": "pose-high", "kind": "tell", "attack": "왼쪽 베기", "height": DT.Height.HIGH, "guard": &"hold"},
	{"name": "pose-mid", "kind": "tell", "attack": "왼쪽 베기", "height": DT.Height.MID, "guard": &"hold"},
	{"name": "pose-mid-open", "kind": "strike", "attack": "왼쪽 베기", "height": DT.Height.MID, "stop": "last", "guard": &"hold", "roll": 0.0, "d": 0.15, "result": DT.StrikeResult.BLOCKED, "expect": "open"},
	{"name": "flash-open-02", "kind": "strike", "attack": "왼쪽 베기", "stop": "last", "guard": &"hold", "roll": 0.0, "d": 0.02, "result": DT.StrikeResult.BLOCKED, "expect": "open"},
	{"name": "flash-open-06", "kind": "strike", "attack": "왼쪽 베기", "stop": "last", "guard": &"hold", "roll": 0.0, "d": 0.06, "result": DT.StrikeResult.BLOCKED, "expect": "open"},
	{"name": "flash-open-12", "kind": "strike", "attack": "왼쪽 베기", "stop": "last", "guard": &"hold", "roll": 0.0, "d": 0.12, "result": DT.StrikeResult.BLOCKED, "expect": "open"},
	{"name": "flash-closed-06", "kind": "strike", "attack": "왼쪽 베기", "stop": "last", "guard": &"hold", "opening": 0.4, "roll": 0.99, "d": 0.06, "result": DT.StrikeResult.BLOCKED, "expect": "closed"},
	{"name": "flash-chain-06", "kind": "strike", "attack": "이어 베기", "stop": "first", "guard": &"hold", "roll": 0.0, "d": 0.06, "result": DT.StrikeResult.BLOCKED, "expect": "next"},
	{"name": "day-firstblood-arm", "kind": "graze_tell", "commission": FIRST_BLOOD_PATH, "attack": "왼쪽 베기", "stop": "last", "guard": &"hold", "roll": 0.0, "d": 0.15, "part": DT.Part.SWORD_ARM, "result": DT.StrikeResult.BLOCKED},
	{"name": "day-spar-legs", "kind": "graze_now", "commission": SPAR_PATH, "opponent": AGOSTINO_PATH, "attack": "오른쪽 베기", "stop": "last", "guard": &"hold", "roll": 0.0, "d": 0.15, "part": DT.Part.LEGS, "result": DT.StrikeResult.BLOCKED},
	{"name": "day-dive-both", "kind": "tell", "commission": USURER_PATH, "opponent": LORENZO_PATH, "attack": "뛰어드는 찌르기", "guard": &"hold"},
	{"name": "day-head-open", "kind": "strike", "commission": FIRST_BLOOD_PATH, "attack": "큰 베기", "stop": "last", "guard": &"hold", "roll": 0.0, "d": 0.3, "result": DT.StrikeResult.BLOCKED, "expect": "head_open"},
	{"name": "day-head-closed", "kind": "strike", "commission": FIRST_BLOOD_PATH, "attack": "큰 베기", "stop": "last", "guard": &"hold", "roll": 0.0, "d": 1.0, "result": DT.StrikeResult.BLOCKED, "expect": "head_shut"},
	{"name": "day-agostino-parry", "kind": "strike", "commission": SPAR_PATH, "opponent": AGOSTINO_PATH, "attack": "엇박 찌르기", "stop": "last", "guard": &"parry", "roll": 0.0, "d": 0.3, "result": DT.StrikeResult.PARRIED, "expect": "head_open"},
	{"name": "day-agostino-held", "kind": "strike", "commission": SPAR_PATH, "opponent": AGOSTINO_PATH, "attack": "엇박 찌르기", "stop": "last", "guard": &"keep", "roll": 0.0, "d": 0.2, "result": DT.StrikeResult.BLOCKED, "expect": "head_shut"},
	{"name": "day-bartolo-parry", "kind": "strike", "commission": FIRST_BLOOD_PATH, "attack": "이어 베기", "stop": "last", "guard": &"parry", "roll": 0.0, "d": 0.3, "result": DT.StrikeResult.PARRIED, "expect": "head_shut"},
]

var _shots_dir := ""
var _plan: Array = []
var _i := -1
var _node: Node
var _since := 0
var _frames := 0
var _shot_count := 0
var _failures := 0


func _ready() -> void:
	# 결투가 InputMap을 읽으므로 플레이어의 바꾼 키가 장에 비치지 않게 처음 값으로 돌린다(계획 S03 결정 523).
	var run_settings := get_node_or_null(^"/root/Settings")
	if run_settings != null and run_settings.has_method("detach_for_run"):
		run_settings.call("detach_for_run")
	for arg in OS.get_cmdline_user_args():
		if arg.begins_with("--shots="):
			_shots_dir = arg.trim_prefix("--shots=")
	if _shots_dir != "" and DisplayServer.get_name() != "headless":
		DirAccess.make_dir_recursive_absolute(_shots_dir)
	else:
		_shots_dir = ""
	for s in SCENES.size():
		for phase in ["before", "after"]:
			_plan.append({"name": "%s-%s" % [SCENES[s]["name"], phase], "scene": s, "phase": phase})
	# 모든 효과가 겹치는 두 줄을 재는 덤 장.
	_plan.append({"name": "effects-both", "scene": 1, "phase": "both"})
	for e in EXTRA.size():
		_plan.append({"name": EXTRA[e]["name"], "extra": e, "phase": "extra"})
	_next()


func _next() -> void:
	if _node != null:
		# 효과음 재생 객체가 종료 때 남아 "resources still in use" ERROR — Q01 확인에서 찾음.
		_stop_sounds(_node)
		_node.free()
		_node = null
	_i += 1
	if _i >= _plan.size():
		if _failures > 0:
			print("PART COUNTER SHOTS FAIL %d" % _failures)
		else:
			print("PART COUNTER SHOTS OK %d" % _shot_count)
		set_process(false)
		_finish()
		return
	_pose(_plan[_i])
	_since = Time.get_ticks_msec()
	_frames = 0


func _stop_sounds(root: Node) -> void:
	for n in root.find_children("*", "", true, false):
		if n is AudioStreamPlayer or n is AudioStreamPlayer2D:
			n.call("stop")


func _finish() -> void:
	# 자동 로드 Sound의 재생기까지 놓고 오디오 서버가 놓을 시간(1초)을 둔다 — 종료 ERROR, Q01 · A02b
	QuietExit.hush(get_tree().root)
	for _k in 3:
		await get_tree().process_frame
	await get_tree().create_timer(1.0).timeout
	get_tree().quit(1 if _failures > 0 else 0)


func _process(_delta: float) -> void:
	if _node == null:
		return
	_frames += 1
	if _frames >= 3 and Time.get_ticks_msec() - _since >= SETTLE_MSEC:
		var shot_name: String = _plan[_i]["name"]
		# 화면이 자리를 잡은 뒤 한 번 더 그려 글의 크기가 맞게 잰다.
		_node.call("_update_views", 0.0)
		_report_overlaps(shot_name)
		if _shots_dir != "":
			get_viewport().get_texture().get_image().save_png(_shots_dir.path_join(shot_name + ".png"))
		if _plan[_i]["phase"] != "both":
			_shot_count += 1
		_next()


## 바르톨로의 왼쪽 베기만 내는 새 규칙의 판을 열고 막은 타격 뒤 d초까지 코어를 돌린다. "after"는 눌러서 판정까지 간다.
func _pose(item: Dictionary) -> void:
	if item.has("extra"):
		_pose_extra(EXTRA[int(item["extra"])])
		return
	var scene: Dictionary = SCENES[item["scene"]]
	var opponent := load(OPPONENT_PATH) as OpponentData
	var atk: AttackData
	for candidate in opponent.attacks:
		if candidate.attack_name == ATTACK_NAME:
			atk = candidate
	var solo := atk.duplicate() as AttackData
	var no_variants: Array[Resource] = []
	solo.variants = no_variants
	# 몸통과 팔이 모두 열리는 상단으로 고정해 누르는 시각의 경계만 비교한다.
	solo.heights = [int(scene.get("height", DT.Height.HIGH))]
	var drilled := opponent.drill(solo).with_part_effects(load(EFFECTS_PATH) as PartEffectData)
	drilled.opening_chance = 1.0
	var weapon := (load(WEAPON_PATH) as WeaponData).duplicate() as WeaponData
	weapon.close_bind_time = 0.0
	_node = (load(Session.DUEL_PATH) as PackedScene).instantiate()
	_node.set("practice_opponent", drilled)
	_node.set("test_weapon", weapon)
	_node.set("mouse_aim_enabled", false)
	_node.set("rng_seed", 1)
	add_child(_node)
	_node.set_process(false)
	_node.set_physics_process(false)
	var core: DuelCore = _node.get("core")
	var seen := {"tell_end": -1.0, "struck": false, "strike_t": 0.0, "result": -1, "attack": null}
	core.event.connect(func(ev: Dictionary) -> void: _note(ev, seen))
	var guard := func(_atk: AttackData, _index: int) -> StringName:
		return &"hold"
	var bot := Bot.new(core, {"guard_fn": guard, "want_distance": DT.Distance.ENGAGE})
	while not bool(seen["struck"]) and not core.ended and core.time < GIVE_UP:
		var step := DELTA
		var tell_end := float(seen["tell_end"])
		if tell_end > core.time and tell_end - core.time < DELTA:
			step = tell_end - core.time + SETTLE
		core.tick(step)
		bot.update()
	if not bool(seen["struck"]) or int(seen["result"]) != DT.StrikeResult.BLOCKED:
		_fail(scene, item, "타격을 막지 못함")
		return
	var press_at := float(seen["strike_t"]) + float(scene["d"]) + PRESS_EPS
	if press_at > core.time:
		core.tick(press_at - core.time)
	var aim := _aim_for(core, int(scene["part"]))
	core.set_aim(aim[0], aim[1])
	_node.set("_display_time", core.time)
	_node.call("_update_views", 0.0)
	if item["phase"] == "before":
		return
	core.press_attack()
	if core.player_state != DT.PlayerState.WINDUP:
		_fail(scene, item, "공격이 나가지 않음")
		return
	var until := core.time + GIVE_UP
	while seen["attack"] == null and not core.ended and core.time < until:
		core.tick(DELTA)
	var ev: Variant = seen["attack"]
	if ev == null:
		_fail(scene, item, "판정이 나오지 않음")
		return
	var outcome := _outcome(ev)
	_node.set("_display_time", core.time)
	if item["phase"] == "both":
		core.brain.hand_recovery = core.opponent_data.part_effects.hand_min_recovery
		core.approach_delay_bonus = core.opponent_data.part_effects.legs_approach_delay
		core.brain.parry_charges = 1
	_node.call("_update_views", 0.0)
	if item["phase"] == "after":
		var verdict_ok: bool = outcome == scene["outcome"]
		print("counter,%s,+%.2f,%s%s" % [scene["name"], float(scene["d"]), outcome, "" if verdict_ok else ",FAIL"])
		if not verdict_ok:
			_failures += 1


func _fail(scene: Dictionary, item: Dictionary, why: String) -> void:
	print("counter,%s,+%.2f,%s,FAIL,%s" % [scene["name"], float(scene["d"]), item["phase"], why])
	_failures += 1


func _outcome(ev: Dictionary) -> String:
	if ev.get("part_guarded", false):
		return "가린 부위 — " + DT.PART_NAMES[ev["part"]]
	var part_name: String = DT.PART_NAMES[int(ev["part"])]
	if bool(ev["dodged"]):
		return "피함"
	match int(ev["result"]):
		DT.AttackResult.GRAZE:
			var text := "스침 — %s" % part_name
			if int(ev["cells"]) >= 2:
				text += " (-%d)" % int(ev["cells"])
			if ev.get("effect", &"") == &"arm_slow" and int(ev["slow_left"]) > 0:
				text += " · 팔 둔함 %d" % int(ev["slow_left"])
			return text
		DT.AttackResult.HIT:
			return "유효타 — %s" % part_name
		DT.AttackResult.BLOCKED:
			return "닿지 않음"
	return "헛침"


func _aim_for(core: DuelCore, part: int) -> Array:
	# 몸통은 가운데 찌르기를 먼저 고른다(반대쪽 베기보다 예비가 짧은 쪽).
	for direction in [DT.Direction.CENTER, DT.Direction.LEFT, DT.Direction.RIGHT]:
		if DuelCore.aim_part(direction, DT.Height.MID, core.opponent_data.sword_side, core.opponent_has_hat, core.opponent_data.aim_table) == part:
			return [direction, DT.Height.MID]
	# 다리처럼 중단에 없는 부위는 다른 높이에서 찾는다.
	for height in [DT.Height.LOW, DT.Height.HIGH]:
		for direction in [DT.Direction.CENTER, DT.Direction.LEFT, DT.Direction.RIGHT]:
			if DuelCore.aim_part(direction, height, core.opponent_data.sword_side, core.opponent_has_hat, core.opponent_data.aim_table) == part:
				return [direction, height]
	return [DT.Direction.CENTER, DT.Height.MID]


## 판 P2의 장 하나: 데이터 그대로의 상대가 그 공격만 내는 판을 열고 kind대로 놓는다. 어긋나면 counter 줄에 FAIL을 낸다.
func _pose_extra(item: Dictionary) -> void:
	var opponent := load(String(item.get("opponent", OPPONENT_PATH))) as OpponentData
	opponent = opponent.at_tier(int(item.get("tier", 1)) - 1)
	var atk: AttackData = opponent.attacks[0]
	for candidate in opponent.attacks:
		if candidate.attack_name == String(item["attack"]):
			atk = candidate
			break
	# 큰 베기는 attacks에 없고 버릇의 response다. 못 찾으면 attacks[0]으로 조용히 바뀌므로 거기서도 찾는다.
	for habit in opponent.habits:
		if habit.response != null and habit.response.attack_name == String(item["attack"]):
			atk = habit.response
	if item.has("variant"):
		atk = atk.variants[int(item["variant"])] as AttackData
	var solo := atk.duplicate() as AttackData
	var no_variants: Array[Resource] = []
	solo.variants = no_variants
	if item.has("height"):
		solo.heights = [int(item["height"])]
	var drilled := opponent.drill(solo)
	if item.has("opening"):
		drilled = drilled.with_opening(float(item["opening"]))
	var weapon := (load(WEAPON_PATH) as WeaponData).duplicate() as WeaponData
	weapon.close_bind_time = 0.0
	_node = (load(Session.DUEL_PATH) as PackedScene).instantiate()
	if item.has("commission"):
		var copy := (load(String(item["commission"])) as Commission).duplicate() as Commission
		copy.opponent = drilled
		_node.set("commission", copy)
	else:
		_node.set("practice_opponent", drilled)
	_node.set("test_weapon", weapon)
	_node.set("mouse_aim_enabled", false)
	_node.set("rng_seed", 1)
	add_child(_node)
	_node.set_process(false)
	_node.set_physics_process(false)
	var core: DuelCore = _node.get("core")
	var seen := {"tell_end": -1.0, "struck": false, "strike_t": 0.0, "result": -1, "attack": null, "stop": String(item.get("stop", "last"))}
	core.event.connect(func(ev: Dictionary) -> void: _note_extra(ev, seen))
	var mode: StringName = item["guard"]
	var guard := func(_atk: AttackData, _index: int) -> StringName:
		return mode
	var bot := Bot.new(core, {"guard_fn": guard, "want_distance": DT.Distance.ENGAGE})
	var kind := String(item["kind"])
	if item.get("prehold", false):
		core.distance = DT.Distance.ENGAGE
		core.set_guard(true)
		_step(core, bot, 0.05)
	if kind == "finish":
		core.distance = DT.Distance.ENGAGE
		core.brain.on_grazed(core.time, core.brain.posture)
		core.set_aim(DT.Direction.CENTER, DT.Height.HIGH)
		_step(core, bot, 0.05)
		return
	if kind == "tell":
		# 효과 글 두 줄(팔 둔함 + 다리 흔들림)이 함께 서게 값을 미리 걸고 첫 예비 동작을 바로 시작시킨다.
		core.brain.slow_tells_left = 3
		core.brain.hand_recovery = core.opponent_data.part_effects.hand_min_recovery
		core.approach_delay_bonus = core.opponent_data.part_effects.legs_approach_delay
		core.brain.parry_charges = 1
		core.distance = DT.Distance.ENGAGE
		core.brain.state_end = core.time
		_run_until_tell(core, bot)
		if core.brain.state != DT.OpponentState.TELL:
			_fail_extra(item, "예비 동작이 오지 않음")
			return
		_run_to(core, bot, core.brain.state_start + TELL_PROGRESS * (core.brain.state_end - core.brain.state_start), DT.OpponentState.TELL)
		return
	_run_until_struck(core, bot, seen, item)
	if not bool(seen["struck"]) or int(seen["result"]) != int(item["result"]):
		_fail_extra(item, "타격이 기대한 결과가 아님(결과 %d)" % int(seen["result"]))
		return
	_run_to(core, bot, float(seen["strike_t"]) + float(item["d"]) + PRESS_EPS, -1)
	if kind == "strike":
		if item["expect"] == "chased":
			core.set_guard(false)
			core.step(1)
			_run_to(core, bot, core.time + 0.4, DT.OpponentState.RECOVERY)
		var why := _expect_extra(core, String(item["expect"]))
		if why != "":
			_fail_extra(item, why)
		return
	var press_why := _press_part(core, bot, seen, int(item["part"]))
	if press_why != "":
		_fail_extra(item, press_why)
		return
	if kind == "graze_tell":
		_run_until_tell(core, bot)
		if core.brain.state != DT.OpponentState.TELL or not core.brain.pattern_slowed:
			_fail_extra(item, "팔 둔함의 예비 동작이 오지 않음")
			return
		_run_to(core, bot, core.brain.state_start + TELL_PROGRESS * (core.brain.state_end - core.brain.state_start), DT.OpponentState.TELL)


## 코어와 화면의 시계를 함께 한 걸음 흘린다(번쩍임·덮는 글이 실제의 때에 서게).
func _step(core: DuelCore, bot: Bot, dt: float) -> void:
	var before := core.time
	core.tick(dt)
	bot.update()
	_node.set("_display_time", core.time)
	_node.call("_update_views", core.time - before)


## 그 시각까지 흘린다. stay_in이 0 이상이면 브레인이 그 상태에 있는 동안만 흘린다.
func _run_to(core: DuelCore, bot: Bot, until: float, stay_in: int) -> void:
	while core.time < until and not core.ended and (stay_in < 0 or core.brain.state == stay_in):
		_step(core, bot, minf(DELTA, until - core.time))


func _run_until_tell(core: DuelCore, bot: Bot) -> void:
	var limit := core.time + GIVE_UP
	while core.brain.state != DT.OpponentState.TELL and not core.ended and core.time < limit:
		_step(core, bot, DELTA)


func _run_until_struck(core: DuelCore, bot: Bot, seen: Dictionary, item: Dictionary) -> void:
	while not bool(seen["struck"]) and not core.ended and core.time < GIVE_UP:
		var step := DELTA
		var tell_end := float(seen["tell_end"])
		if tell_end > core.time and tell_end - core.time < DELTA:
			step = tell_end - core.time + SETTLE
		_step(core, bot, step)
		# 굴림은 예비 동작이 시작될 때 한 번 뽑힌다. 그 뒤 타격 전에 값을 고정한다.
		if item.has("roll") and core.brain.state == DT.OpponentState.TELL:
			core.brain.opening_roll = float(item["roll"])


## 조준 부위를 눌러 판정까지 흘리고 스침이었는지 본다. 어긋나면 까닭을, 맞으면 빈 글을 돌려준다.
func _press_part(core: DuelCore, bot: Bot, seen: Dictionary, part: int) -> String:
	var aim := _aim_for(core, part)
	core.set_aim(aim[0], aim[1])
	core.press_attack()
	if core.player_state != DT.PlayerState.WINDUP:
		return "공격이 나가지 않음"
	seen["attack"] = null
	var until := core.time + GIVE_UP
	while seen["attack"] == null and not core.ended and core.time < until:
		_step(core, bot, DELTA)
	if seen["attack"] == null:
		return "판정이 나오지 않음"
	var ev: Dictionary = seen["attack"]
	if int(ev["result"]) != DT.AttackResult.GRAZE or int(ev["part"]) != part:
		return "스침이 아님 — %s" % _outcome(ev)
	return ""


func _expect_extra(core: DuelCore, expect: String) -> String:
	var brain := core.brain
	match expect:
		"brace":
			if brain.state != DT.OpponentState.IDLE or core.counter_parts() != 0:
				return "버팀에 반격 틈이 열림"
		"far", "chased":
			var far := expect == "far"
			var label := _node.get_node("HUD").find_child("OpeningLabel", true, false) as Label
			if brain.state != DT.OpponentState.RECOVERY or (core.distance == DT.Distance.FAR) != far or label.visible == far:
				return "추격 거리와 반격 표시 불일치"
		"open":
			if brain.state != DT.OpponentState.RECOVERY:
				return "빈틈이 열리지 않음"
		"closed":
			if brain.state == DT.OpponentState.RECOVERY or not brain.last_closed:
				return "빈틈이 닫히지 않음"
		"next":
			if brain.state != DT.OpponentState.TELL:
				return "다음 걸음의 예비 동작이 아님"
		"head_open":
			if brain.state != DT.OpponentState.RECOVERY or not core.head_open_at(core.time):
				return "머리가 열려 있지 않음"
		"head_shut":
			if brain.state != DT.OpponentState.RECOVERY or core.head_open_at(core.time):
				return "머리가 닫혀 있지 않음"
	return ""


func _fail_extra(item: Dictionary, why: String) -> void:
	print("counter,%s,+%.2f,%s,FAIL,%s" % [item["name"], float(item.get("d", 0.0)), item["kind"], why])
	_failures += 1


func _note_extra(ev: Dictionary, seen: Dictionary) -> void:
	match ev["type"]:
		DuelRecord.TELL_START, DuelRecord.PATTERN_STEP:
			seen["tell_end"] = float(ev["strike_time"])
		DuelRecord.STRIKE:
			if seen["stop"] == "first" or float(ev["next_strike"]) < 0.0:
				if not bool(seen["struck"]):
					seen["struck"] = true
					seen["strike_t"] = float(ev["t"])
					seen["result"] = int(ev["result"])
		DuelRecord.ATTACK:
			seen["attack"] = ev


func _note(ev: Dictionary, seen: Dictionary) -> void:
	match ev["type"]:
		DuelRecord.TELL_START, DuelRecord.PATTERN_STEP:
			seen["tell_end"] = float(ev["strike_time"])
		DuelRecord.STRIKE:
			if float(ev["next_strike"]) < 0.0:
				seen["struck"] = true
				seen["strike_t"] = float(ev["t"])
				seen["result"] = int(ev["result"])
		DuelRecord.ATTACK:
			seen["attack"] = ev


## 오른쪽 위의 효과 글이 HUD 판·글자·상태 글자와 겹치는 넓이, 그리고 화면 밖의 넓이.
func _report_overlaps(shot: String) -> void:
	var view_rect := get_viewport().get_visible_rect()
	var panels: Array = []
	var texts: Array = []
	_collect(_node.get_node("HUD"), panels, texts)
	var state := _node.get_node("OpponentView/StateLabel") as Label
	if state.visible and state.text != "":
		texts.append(["StateLabel", _text_rect(state)])
	# 이 도구의 장에는 귀띔이 뜨는 장이 없어 판정의 뜻은 없다(자리만 둔다. 계획 041b 작업 4b).
	var state_hint := _node.get_node("OpponentView/StateHint") as Label
	if state_hint.visible and state_hint.text != "":
		texts.append(["StateHint", _text_rect(state_hint)])
	# 의뢰의 게이지는 판도 글도 아니라 따로 더한다(의뢰가 없는 장에서는 숨어 있다).
	var meter: Variant = _node.get_node("HUD").get("_meter")
	if meter is Control and (meter as Control).is_visible_in_tree():
		panels.append(["의뢰 게이지", (meter as Control).get_global_rect()])
	var effect := _node.get_node("HUD").find_child("EffectLabel", true, false) as Label
	var effect_boxes: Array = []
	if effect != null and effect.is_visible_in_tree() and effect.text != "":
		effect_boxes.append(["EffectLabel", _text_rect(effect)])
	for box: Array in effect_boxes:
		_overlap_lines(shot, "효과 글", box, panels, texts.filter(func(t: Array) -> bool: return t[0] != "EffectLabel"), view_rect)
	var opening := _node.get_node("HUD").find_child("OpeningLabel", true, false) as Label
	if opening != null and opening.is_visible_in_tree():
		_overlap_lines(shot, "반격 부위", ["OpeningLabel", _text_rect(opening)], panels,
				texts.filter(func(t: Array) -> bool: return t[0] != "OpeningLabel"), view_rect)


func _overlap_lines(shot: String, kind: String, box: Array, panels: Array, texts: Array, view_rect: Rect2) -> void:
	var rect: Rect2 = box[1]
	var outside := rect.get_area() - rect.intersection(view_rect).get_area()
	if outside >= 1.0:
		print("overlap,%s,%s,화면 밖,%d" % [shot, kind, roundi(outside)])
	for entry: Array in panels + texts:
		var cut := rect.intersection(entry[1])
		if cut.get_area() >= 1.0:
			print("overlap,%s,%s,%s,%d" % [shot, kind, entry[0], roundi(cut.get_area())])


## 글이 실제로 차지하는 네모: 라벨의 칸 안에서 정렬대로 글의 너비만큼만 잡는다.
func _text_rect(label: Label) -> Rect2:
	var rect := label.get_global_transform() * Rect2(Vector2.ZERO, label.size)
	var need := label.get_minimum_size()
	var width := minf(rect.size.x, need.x * label.get_global_transform().get_scale().x)
	var height := need.y * label.get_global_transform().get_scale().y
	var x := rect.position.x
	if label.horizontal_alignment == HORIZONTAL_ALIGNMENT_RIGHT:
		x = rect.end.x - width
	elif label.horizontal_alignment == HORIZONTAL_ALIGNMENT_CENTER:
		x = rect.position.x + (rect.size.x - width) * 0.5
	return Rect2(Vector2(x, rect.position.y), Vector2(width, height))


func _collect(node: Node, panels: Array, texts: Array) -> void:
	for child in node.get_children():
		if child is CanvasItem and not (child as CanvasItem).visible:
			continue
		if child is Panel or child is PanelContainer:
			var rect := (child as Control).get_global_rect()
			# 화면을 덮는 바탕은 뺀다.
			if rect.size.x < 900.0 and rect.get_area() > 0.0:
				panels.append([String(child.name), rect])
		elif child is Label and (child as Label).text != "":
			texts.append([String(child.name), _text_rect(child as Label)])
		_collect(child, panels, texts)
