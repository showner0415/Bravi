extends RefCounted
## T162: 타격감의 순간 고르기·값·소리(계획 H01 작업 1·6, 결정 813~822). 판정은 읽기만 하는 순수 함수와 값 파일을 본다.

const FEEL_PATH := "res://data/feel.tres"
const SR := DuelTypes.StrikeResult
const AR := DuelTypes.AttackResult
## 상대 밀림이 있어야 하는 순간(열렸거나 내가 닿은 것)과 흔들림이 있어야 하는 순간(내가 맞거나 밀린 것, 막거나 패리한 것).
const SHOVE_MOMENTS: Array[StringName] = [&"hit_dealt", &"stagger", &"parry", &"lunge_hit", &"graze_dealt"]
const SHAKE_MOMENTS: Array[StringName] = [&"hit_taken", &"graze_taken", &"braced", &"shove", &"parry", &"block"]
const ZERO_STOP: Array[StringName] = [&"sweep_guard", &"shove", &"bitten", &"whiff", &"whiff_by", &"lunge_start"]
const Plain := preload("res://tests/plain_opponent.gd")
const DT := preload("res://scripts/duel/duel_types.gd")
const DUEL_PATH := "res://scenes/duel/duel.tscn"
const Digest := preload("res://tests/event_digest.gd")

var _tree: SceneTree


func list(tree: SceneTree) -> Array:
	_tree = tree
	return [
		{"id": "T162", "name": "타격감: 열아홉 순간 고르기와 차례, 위계, 멈칫·흔들림·밀림의 자리, 소리 조리법(최댓값·가해/피해의 높이·기존 키)", "fn": t162_feel},
		{"id": "T163", "name": "타격감: 결투 씬의 멈칫(코어도 멈춘다·누르면 끝난다)·흔들림(읽기 층은 그대로)·상대의 밀림·내 칼의 곡선과 반동, 끄면 예전 자리", "fn": t163_feel_scene},
		{"id": "T164", "name": "타격감: 지킴의 골든과 같은 판들의 멈칫 합 6% 이하, 한 번 150ms 이하", "fn": t164_stop_budget},
		{"id": "T207", "name": "칼이 지나간 자리: 타격 뒤 0.12초 보이고 사라진다, 헛손질·타격감 끔에는 서지 않는다", "fn": t207_trail},
	]


func _strike(result: int, extra := {}) -> Dictionary:
	var ev := {"type": DuelRecord.STRIKE, "t": 1.0, "result": result, "next_strike": -1.0}
	ev.merge(extra, true)
	return ev


func _attack(result: int, extra := {}) -> Dictionary:
	var ev := {"type": DuelRecord.ATTACK, "t": 1.0, "result": result}
	ev.merge(extra, true)
	return ev


func _stop(moment: StringName, feel: FeelData) -> int:
	return int(ImpactFx.of_moment(moment, feel)["stop_msec"])


func t162_feel() -> String:
	var feel: FeelData = load(FEEL_PATH)
	if feel == null:
		return "%s를 읽지 못했다" % FEEL_PATH
	var errs: Array[String] = []
	_check_picking(errs)
	_check_values(feel, errs)
	_check_sounds(feel, errs)
	_check_total(feel, errs)
	return "OK" if errs.is_empty() else "; ".join(errs)


func _check_picking(errs: Array[String]) -> void:
	var cases := [
		["유효타 넣음", _attack(AR.HIT), false, &"hit_dealt"],
		["유효타 맞음", _strike(SR.HIT), false, &"hit_taken"],
		["무너짐", {"type": DuelRecord.STAGGER_START, "t": 1.0}, false, &"stagger"],
		["패리", _strike(SR.PARRIED), false, &"parry"],
		["런지 닿음", _attack(AR.GRAZE, {"lunge": true}), false, &"lunge_hit"],
		["스침 맞음", _strike(SR.GRAZE), false, &"graze_taken"],
		["스침 넣음", _attack(AR.GRAZE), false, &"graze_dealt"],
		["막기", _strike(SR.BLOCKED), false, &"block"],
		["버티기", _strike(SR.BLOCKED, {"braced": true}), false, &"braced"],
		["받아넘김", _attack(AR.BLOCKED, {"rash": true}), false, &"rash_blocked"],
		["안 열린 막기", _strike(SR.BLOCKED, {"closed": true}), false, &"closed"],
		["안 열린 패리", _strike(SR.PARRIED, {"closed": true}), false, &"closed"],
		["속은 막기", _strike(SR.BLOCKED, {"bitten": true}), false, &"closed"],
		["버티기가 안 열림보다 먼저", _strike(SR.BLOCKED, {"braced": true, "closed": true}), false, &"braced"],
		["안 열림이 패턴 가운데보다 먼저", _strike(SR.PARRIED, {"closed": true, "next_strike": 2.0}), false, &"closed"],
		["패턴 가운데 막기", _strike(SR.BLOCKED, {"next_strike": 2.0}), false, &"chain_guard"],
		["패턴 가운데 패리", _strike(SR.PARRIED, {"next_strike": 2.0}), false, &"chain_guard"],
		["휩쓸기 막기", _strike(SR.BLOCKED, {"next_strike": 2.0}), true, &"sweep_guard"],
		["내 공격이 막힘", _attack(AR.BLOCKED), false, &"attack_blocked"],
		["엉킴 밀려남", {"type": DuelRecord.SHOVE, "t": 1.0}, false, &"shove"],
		["헛손질에 속음", {"type": DuelRecord.FEINT, "t": 1.0, "bitten": true}, false, &"bitten"],
		["속지 않은 헛손질", {"type": DuelRecord.FEINT, "t": 1.0, "bitten": false}, false, &""],
		["내가 헛침", _attack(AR.WHIFF), false, &"whiff"],
		["머리를 피함", _attack(AR.BLOCKED, {"dodged": true}), false, &"whiff"],
		["상대가 헛침", _strike(SR.WHIFF), false, &"whiff_by"],
		["런지를 뜀", {"type": DuelRecord.ATTACK_START, "t": 1.0, "lunge": true}, false, &"lunge_start"],
		["보통 공격 시작", {"type": DuelRecord.ATTACK_START, "t": 1.0, "lunge": false}, false, &""],
		["순간 없는 이벤트", {"type": DuelRecord.GUARD_START, "t": 1.0}, false, &""],
	]
	for c: Array in cases:
		var got := ImpactFx.moment_of(c[1], c[2])
		if got != c[3]:
			errs.append("%s: %s (기대 %s)" % [c[0], got, c[3]])


func _check_values(feel: FeelData, errs: Array[String]) -> void:
	if ImpactFx.MOMENTS.size() != 19:
		errs.append("순간이 19개가 아니다")
	for i in ImpactFx.MOMENTS.size():
		var m := ImpactFx.MOMENTS[i]
		var v := ImpactFx.of_moment(m, feel)
		if int(v["no"]) != i + 1:
			errs.append("%s의 번호 %s (기대 %d)" % [m, v["no"], i + 1])
		var stop := int(v["stop_msec"])
		if stop > feel.stop_max_msec:
			errs.append("%s의 멈칫 %d가 상한을 넘음" % [m, stop])
		if (m in ZERO_STOP) != (stop == 0):
			errs.append("%s의 멈칫 %d: 판정 없는 순간만 0" % [m, stop])
		if (m in SHOVE_MOMENTS) != (float(v["shove_px"]) != 0.0):
			errs.append("%s의 상대 밀림은 1·3·4·5·7에만 있어야 한다" % m)
		if (m in SHAKE_MOMENTS) != (float(v["shake_px"]) > 0.0):
			errs.append("%s의 흔들림은 2·4·6·8·9·15에만 있어야 한다" % m)
		if float(v["shake_px"]) > feel.shake_max_px:
			errs.append("%s의 흔들림이 shake_max_px를 넘음" % m)
		if String(v["sound"]).is_empty():
			errs.append("%s에 소리 키가 없다" % m)
	var closed := ImpactFx.of_moment(&"closed", feel)
	if float(closed["shove_px"]) != 0.0 or int(closed["spark"]) != 0 or _stop(&"closed", feel) >= _stop(&"parry", feel):
		errs.append("안 열린 순간은 밀림 0 · 불꽃 0 · 열린 패리보다 약해야 한다")
	if feel.chain_stop_msec > 40 or _stop(&"chain_guard", feel) != feel.chain_stop_msec:
		errs.append("패턴 가운데의 멈칫이 chain_stop_msec(<=40)가 아니다")
	var order: Array[StringName] = [&"hit_dealt", &"hit_taken", &"stagger", &"parry", &"lunge_hit", &"graze_taken", &"graze_dealt", &"block"]
	for i in order.size() - 1:
		if _stop(order[i], feel) <= _stop(order[i + 1], feel):
			errs.append("위계: %s가 %s보다 세야 한다" % [order[i], order[i + 1]])
	var tier8: Array[int] = [_stop(&"block", feel), _stop(&"braced", feel), _stop(&"rash_blocked", feel)]
	var tier11: Array[int] = [_stop(&"closed", feel), _stop(&"chain_guard", feel), _stop(&"attack_blocked", feel)]
	if tier8.min() != tier8.max() or tier11.min() != tier11.max() or tier8[0] <= tier11[0] or tier11[0] <= 0:
		errs.append("위계: 8=9=10 > 11=12=13 > 0")
	var huge := FeelData.new()
	huge.stop_max_msec = 100
	huge.moments = {&"hit_dealt": {"stop_msec": 999}}
	if _stop(&"hit_dealt", huge) != 100:
		errs.append("멈칫이 stop_max_msec로 잘리지 않는다")


func _check_sounds(feel: FeelData, errs: Array[String]) -> void:
	for m: StringName in ImpactFx.MOMENTS:
		var key: StringName = ImpactFx.of_moment(m, feel)["sound"]
		if not (Beeper.FX_RECIPES.has(key) or Beeper.TONES.has(key)):
			errs.append("소리 키 %s가 만들어지지 않는다(%s)" % [key, m])
	for key: StringName in Beeper.FX_RECIPES:
		var samples := Beeper.fx_samples(key)
		var peak := 0.0
		for s in samples:
			peak = maxf(peak, absf(s))
		if samples.is_empty() or peak > 1.0 or peak <= 0.0:
			errs.append("%s 샘플의 최댓값 %.3f" % [key, peak])
	_check_pitch(&"hit_dealt", &"hit_taken", errs)
	_check_pitch(&"graze_dealt", &"graze_taken", errs)
	if not Beeper.TONES.has(&"block") or Beeper.VOICES != 6:
		errs.append("기존 TONES의 block 또는 VOICES 6이 아니다")
	var b := Beeper.new()
	b.play(&"block")  # _ready 전에도 오류가 없어야 한다(설정 화면의 미리 듣기)
	b.free()


func _check_pitch(dealt: StringName, taken: StringName, errs: Array[String]) -> void:
	var low := INF
	for tone: Array in Beeper.FX_RECIPES[dealt]["p"]:
		low = minf(low, float(tone[0]))
	var high := 0.0
	for tone: Array in Beeper.FX_RECIPES[taken]["p"]:
		high = maxf(high, float(tone[0]))
	if low <= high:
		errs.append("%s의 가장 낮은 음(%.0f)이 %s의 가장 높은 음(%.0f)보다 높아야 한다" % [dealt, low, taken, high])


func _check_total(feel: FeelData, errs: Array[String]) -> void:
	var evs: Array = [_strike(SR.HIT), _attack(AR.HIT), _strike(SR.BLOCKED, {"t": 2.0})]
	var want := maxi(_stop(&"hit_taken", feel), _stop(&"hit_dealt", feel)) + _stop(&"block", feel)
	var got := ImpactFx.stop_total_msec(evs, feel)
	if got != want:
		errs.append("같은 시각의 사건은 가장 긴 하나만 센다: %d (기대 %d)" % [got, want])
	var chain := [_strike(SR.BLOCKED, {"next_strike": 3.0}), _strike(SR.PARRIED, {"t": 1.6, "next_strike": 3.0})]
	if ImpactFx.stop_total_msec(chain, feel) != feel.chain_stop_msec * 2:
		errs.append("패턴 가운데는 각각 chain_stop_msec")



# ================================================================ T163: 결투 씬의 연출 (실제 시간에 기대지 않는다)

func _spawn(aim := false) -> Node:
	var duel: Node = (load(DUEL_PATH) as PackedScene).instantiate()
	duel.set("practice_opponent", Plain.of(load(DuelScene.DEFAULT_OPPONENT_PATH) as OpponentData))
	duel.set("mouse_aim_enabled", aim)
	duel.set("rng_seed", 1)
	_tree.root.add_child(duel)
	return duel


func _graze_at(direction: int) -> Dictionary:
	return _attack(AR.GRAZE, {"direction": direction, "height": DT.Height.MID, "part": DT.Part.TORSO,
			"lunge": false, "rash": false, "dodged": false})


func _action(action_name: StringName, pressed := true) -> InputEventAction:
	var ev := InputEventAction.new()
	ev.action = action_name
	ev.pressed = pressed
	return ev


func t163_feel_scene() -> String:
	var errs: Array[String] = []
	var feel: FeelData = load(FEEL_PATH)
	_check_stop(errs)
	_check_shake_and_shove(feel, errs)
	_check_sword(feel, errs)
	return "OK" if errs.is_empty() else "; ".join(errs)


## (1)~(5)와 (3b), 한 tick의 멈칫은 더하지 않고 가장 긴 하나, 휩쓸기의 판별.
func _check_stop(errs: Array[String]) -> void:
	var far := Time.get_ticks_msec() + 100000
	var duel := _spawn()
	var core: DuelCore = duel.get("core")
	var before := Time.get_ticks_msec()
	duel.call("_apply_impact", _strike(SR.BLOCKED))
	var after := Time.get_ticks_msec()
	var until: int = duel.get("_stop_until_msec")
	if until < before + 40 or until > after + 40:
		errs.append("(1) 막기의 멈칫이 서지 않았다: %d" % until)
	duel.set("_stop_until_msec", 0)
	duel.call("_apply_impact", _strike(SR.HIT))
	duel.call("_apply_impact", _strike(SR.BLOCKED))
	if int(duel.get("_stop_until_msec")) > Time.get_ticks_msec() + 110:
		errs.append("(1) 한 tick의 멈칫은 더하지 않고 가장 긴 하나여야 한다")
	# 휩쓸기를 끌며 막기는 멈칫 0(14번). TELL_START가 지금 패턴이 휩쓸기인지를 다시 든다.
	duel.set("_stop_until_msec", 0)
	duel.set("_pattern_sweep", true)
	duel.call("_apply_impact", _strike(SR.BLOCKED, {"next_strike": 2.0}))
	if int(duel.get("_stop_until_msec")) != 0:
		errs.append("(1) 휩쓸기의 막기에 멈칫이 섰다")
	duel.call("_apply_impact", {"type": DuelRecord.TELL_START, "t": 1.0})
	if duel.get("_pattern_sweep") != core.brain.is_sweep():
		errs.append("(1) TELL_START가 휩쓸기 판별을 새로 들지 않았다")
	# (2) 멈칫 중 물리 걸음은 코어를 흘리지 않고 advance는 흘린다.
	duel.set("_stop_until_msec", far)
	var t0 := core.time
	duel.call("_physics_process", 1.0 / 60.0)
	if core.time != t0:
		errs.append("(2) 멈칫 중 core.time이 흘렀다")
	duel.call("advance", 1.0 / 60.0)
	if core.time <= t0:
		errs.append("(2) advance는 멈칫을 보면 안 된다")
	# (3) 멈칫 중 공격 누름은 코어가 받고 멈칫이 끝난다.
	duel.set("_stop_until_msec", far)
	var starts := core.record.of_type(DuelRecord.ATTACK_START).size()
	duel.call("_unhandled_input", _action(&"attack"))
	if core.record.of_type(DuelRecord.ATTACK_START).size() != starts + 1 or int(duel.get("_stop_until_msec")) != 0:
		errs.append("(3) 멈칫 중의 공격 누름이 코어에 닿지 않았거나 멈칫이 안 끝났다")
	# (4) 멈춤이 멈칫과 흔들림을 지운다.
	duel.set("_stop_until_msec", far)
	duel.call("_apply_impact", _strike(SR.HIT))
	duel.call("pause", &"esc")
	if int(duel.get("_stop_until_msec")) != 0 or duel.call("_shake_offset") != Vector2.ZERO:
		errs.append("(4) pause()가 멈칫·흔들림을 지우지 않았다")
	duel.free()
	# (5) 끄면 멈칫이 서지 않고 물리 걸음이 흐른다.
	duel = _spawn()
	core = duel.get("core")
	duel.set("feel_enabled", false)
	duel.call("_apply_impact", _strike(SR.HIT))
	duel.set("_stop_until_msec", far)
	t0 = core.time
	duel.call("_physics_process", 1.0 / 60.0)
	if int(duel.get("_stop_until_msec")) != far or core.time <= t0:
		errs.append("(5) feel_enabled가 거짓인데 멈칫이 걸렸다")
	duel.free()
	_check_stop_aim(far, errs)


## (3b) 멈칫 중에 가상 마우스를 옮기고 누르면 ATTACK_START가 새 칸이다.
func _check_stop_aim(far: int, errs: Array[String]) -> void:
	var duel := _spawn(true)
	var core: DuelCore = duel.get("core")
	duel.set("_use_virtual_mouse", true)
	var size: Vector2 = (duel as CanvasItem).get_viewport_rect().size
	duel.set("_virtual_mouse", size * 0.1)
	duel.call("advance", 1.0 / 60.0)
	duel.set("_stop_until_msec", far)
	duel.set("_virtual_mouse", size * 0.9)
	duel.call("_unhandled_input", _action(&"attack"))
	var starts := core.record.of_type(DuelRecord.ATTACK_START)
	if starts.size() != 1 or int(starts[0]["direction"]) != DT.Direction.RIGHT or int(starts[0]["height"]) != DT.Height.LOW:
		errs.append("(3b) 멈칫 중 옮긴 마우스의 칸이 아니다: %s" % [starts])
	duel.free()


## (6)~(11): 흔들림은 세계만, 밀림은 Torso·Legs만, 읽기 층(고리·상태 글자·HUD)은 그대로.
func _check_shake_and_shove(feel: FeelData, errs: Array[String]) -> void:
	var duel := _spawn()
	var view: OpponentView = duel.get_node("OpponentView")
	var stage := duel.get_node("Background/Stage") as Control
	var time_label := duel.get_node("HUD").get("_time_label") as Control
	var ring_at := (view.get("_ring") as Node2D).global_position
	var label_at := (view.get_node("StateLabel") as Control).global_position
	var hud_at := time_label.global_position
	var torso := view.get_node("Torso") as Node2D
	var base_left := -feel.shake_max_px
	if not is_equal_approx(stage.offset_left, base_left):
		errs.append("무대가 흔들림 폭만큼 넓어지지 않았다: %.2f" % stage.offset_left)
	duel.call("_apply_impact", _strike(SR.HIT))
	duel.call("fx_step", 0.05)
	if is_equal_approx(stage.offset_left, base_left) or torso.position.length() < 0.5:
		errs.append("(6) 유효타 맞음 뒤 무대·Torso가 기준에서 벗어나지 않았다")
	if not (view.get("_ring") as Node2D).global_position.is_equal_approx(ring_at) \
			or not (view.get_node("StateLabel") as Control).global_position.is_equal_approx(label_at) \
			or not time_label.global_position.is_equal_approx(hud_at):
		errs.append("(6) 고리·상태 글자·HUD가 흔들렸다")
	if torso.position.length() > feel.shake_max_px * 1.5:
		errs.append("(6) 흔들림이 shake_max_px를 넘었다")
	duel.call("_apply_impact", {"type": DuelRecord.TELL_START, "t": 2.0})
	if stage.offset_left != base_left or torso.position.length() > 0.01:
		errs.append("(7) TELL_START 뒤에도 흔들림이 남았다")
	duel.call("_apply_impact", _strike(SR.HIT, {"t": 3.0}))
	duel.call("fx_step", 0.3)
	if not is_equal_approx(stage.offset_left, base_left) or torso.position.length() > 0.01:
		errs.append("(8) 0.3초 뒤에도 기준으로 돌아오지 않았다")
	duel.free()
	# (9) 밀림의 방향: 왼쪽 베기 +x, 찌르기 -y. (10) 고리의 자리는 그대로. 불꽃은 희고 고리·글자 아래 층.
	duel = _spawn()
	view = duel.get_node("OpponentView")
	torso = view.get_node("Torso")
	ring_at = (view.get("_ring") as Node2D).global_position
	var legs := view.get_node("Legs") as Node2D
	duel.call("_apply_impact", _graze_at(DT.Direction.LEFT))
	duel.call("fx_step", feel.shove_in_sec)
	if torso.position.x < 5.0 or absf(torso.position.y) > 0.01:
		errs.append("(9) 왼쪽 베기의 밀림이 +x가 아니다: %s" % torso.position)
	if legs.position.x <= 0.0 or legs.position.x >= torso.position.x:
		errs.append("(9) 다리의 밀림은 몸보다 작아야 한다: %s" % legs.position)
	if not (view.get("_ring") as Node2D).global_position.is_equal_approx(ring_at):
		errs.append("(10) 밀려도 고리가 움직였다")
	var spark := view.get("_spark") as Node2D
	var ring_z := (view.get("_ring") as Node2D).z_index
	if not spark.visible or spark.z_index >= ring_z or spark.z_index >= (view.get_node("StateLabel") as Control).z_index \
			or (spark.get_node("Fill") as Polygon2D).color != Color.WHITE:
		errs.append("(불꽃) 불꽃이 보이지 않거나 고리·글자보다 위거나 희지 않다")
	duel.call("fx_step", feel.spark_sec + 0.01)
	if spark.visible:
		errs.append("(불꽃) 불꽃이 spark_sec 뒤에도 남았다")
	# (11) TELL_START 뒤 0.08초면 밀림 0.
	duel.call("_apply_impact", _graze_at(DT.Direction.LEFT))
	duel.call("fx_step", feel.shove_in_sec)
	duel.call("_apply_impact", {"type": DuelRecord.TELL_START, "t": 2.0})
	duel.call("fx_step", 0.08)
	if torso.position.length() > 0.05:
		errs.append("(11) 예비 동작 0.08초 뒤에도 밀림이 남았다: %s" % torso.position)
	duel.free()
	duel = _spawn()
	view = duel.get_node("OpponentView")
	torso = view.get_node("Torso")
	duel.call("_apply_impact", _graze_at(DT.Direction.CENTER))
	duel.call("fx_step", feel.shove_in_sec)
	if torso.position.y > -5.0 or absf(torso.position.x) > 0.01:
		errs.append("(9) 찌르기의 밀림이 -y가 아니다: %s" % torso.position)
	duel.free()


## (12)~(15): 공격 곡선·반동·쳐내기·끄면 예전 자리.
func _check_sword(feel: FeelData, errs: Array[String]) -> void:
	var on_end := PlayerSwordView.attack_offset_y(true, 1.0, feel)
	if not is_equal_approx(on_end, PlayerSwordView.attack_offset_y(true, 1.0, null)):
		errs.append("(12) 판정 시각에 끝까지 뻗지 않는다: %.2f" % on_end)
	if PlayerSwordView.attack_offset_y(true, 0.2, feel) <= PlayerSwordView.attack_offset_y(true, 0.2, null):
		errs.append("(13) 진행 0.2에서 지금보다 아래(당김)가 아니다")
	if not is_equal_approx(PlayerSwordView.attack_offset_y(false, 0.0, feel), -PlayerSwordView.LUNGE) \
			or not is_equal_approx(PlayerSwordView.attack_offset_y(false, 1.0, feel), 0.0):
		errs.append("(13) 거두는 곡선의 양 끝이 지금과 다르다")
	for p: float in [0.0, 0.2, 0.5, 1.0]:
		if PlayerSwordView.attack_offset_y(true, p, null) != -PlayerSwordView.LUNGE * p:
			errs.append("(15) feel이 없으면 지금의 식이어야 한다(진행 %.1f)" % p)
	var duel := _spawn()
	var core: DuelCore = duel.get("core")
	var sword := duel.get_node("PlayerSwordView") as PlayerSwordView
	var size: Vector2 = (duel as CanvasItem).get_viewport_rect().size
	core.press_attack()
	var span := core.player_state_end - core.player_state_start
	sword.update_view(core, core.player_state_start + span * 0.2, size, 1.0)
	var on_20 := sword.position.y
	sword.update_view(core, core.player_state_end, size, 1.0)
	var on_100 := sword.position.y
	sword.feel_enabled = false
	sword.update_view(core, core.player_state_start + span * 0.2, size, 1.0)
	var off_20 := sword.position.y
	sword.update_view(core, core.player_state_end, size, 1.0)
	if not is_equal_approx(sword.position.y, on_100) or on_20 <= off_20 or not is_equal_approx(sword.position.y, sword.get("_base_pos").y):
		errs.append("(12~15) 칼의 자리: 켠 20%% %.1f 끈 20%% %.1f 켠 100%% %.1f 끈 100%% %.1f" % [on_20, off_20, on_100, sword.position.y])
	sword.on_impact(&"parry", {"type": DuelRecord.STRIKE}, ImpactFx.of_moment(&"parry", feel))
	sword.set_fx_time(0.01)
	if sword.position != sword.get("_base_pos") or sword.rotation != sword.get("_base_rot"):
		errs.append("(15) 꺼져 있는데 칼에 반동이 들어갔다")
	duel.free()
	# (14) 패리: 상대 타격 방향의 바깥으로 튀고 회전이 더해졌다가 0.15초에 돌아온다.
	duel = _spawn()
	sword = duel.get_node("PlayerSwordView")
	var atk := AttackData.new()
	atk.direction = DT.Direction.RIGHT
	var base_pos: Vector2 = sword.get("_base_pos")
	duel.call("_apply_impact", _strike(SR.PARRIED, {"attack": atk}))
	duel.call("fx_step", 0.01)
	if absf(sword.rotation - float(sword.get("_base_rot"))) < 0.1 or sword.position.x - base_pos.x < 5.0:
		errs.append("(14) 패리의 쳐내기가 없다: 회전 %.2f, x %.1f" % [sword.rotation, sword.position.x - base_pos.x])
	duel.call("fx_step", feel.parry_return_sec - 0.01)
	if absf(sword.rotation - float(sword.get("_base_rot"))) > feel.parry_rot * 0.1:
		errs.append("(14) 패리의 회전이 0.15초에 돌아오지 않았다")
	var spark := sword.get("_spark") as Node2D
	if spark.visible and spark.z_index >= 9:
		errs.append("(불꽃) 칼의 불꽃이 고리·글자와 같거나 위 층이다")
	duel.free()

## T164: 지킴의 골든과 같은 상대·단·봇의 판(시드는 1~3만: 시드 일곱이면 168판이라 느리다)에서 멈칫의 합이 판 길이의 6% 이하, 한 번은 150ms 이하(계획 H01 목표 5 · 사용자 2026-11-28 "6%로" — 완벽한 패리 봇이 이어 베기에서 5.6%까지 간다).
func t164_stop_budget() -> String:
	var feel: FeelData = load(FEEL_PATH)
	var rules: DuelRules = ResourceLoader.load(Digest.RULES_PATH, "", ResourceLoader.CACHE_MODE_IGNORE) as DuelRules
	var weapon: WeaponData = ResourceLoader.load(Digest.WEAPON_PATH, "", ResourceLoader.CACHE_MODE_IGNORE) as WeaponData
	if feel == null or rules == null or weapon == null:
		return "값 파일을 읽지 못했다"
	var errs: Array[String] = []
	var plays := 0
	for path in Digest.OPPONENT_PATHS:
		var base: OpponentData = ResourceLoader.load(path, "", ResourceLoader.CACHE_MODE_IGNORE) as OpponentData
		for tier in Digest.TIERS:
			var opponent: OpponentData = base.at_tier(base.tier_count() - 1) if tier == "last" else base
			opponent = opponent.with_opening(rules.opening_chance_for(opponent.opening_chance, Digest.OPENING_DAY))
			for bot in Digest.BOTS:
				for seed_value in range(1, 4):
					var record: DuelRecord = Digest._play(rules, weapon, opponent, seed_value, bot)
					plays += 1
					var length := record.elapsed
					if length <= 0.0 and not record.events.is_empty():
						length = float(record.events[record.events.size() - 1].get("t", 0.0))
					var total := ImpactFx.stop_total_msec(record.events, feel)
					var tag := "%s 단 %s 봇 %s 시드 %d" % [path.get_file(), tier, bot, seed_value]
					if length > 0.0 and float(total) / (length * 1000.0) > 0.06:
						errs.append("%s: 멈칫 %dms / 판 %.1f초 = %.1f%%" % [tag, total, length, 100.0 * total / (length * 1000.0)])
					for ev: Dictionary in record.events:
						var sweep: bool = ev.get("sweep", false) or (ev.get("attack") is AttackData and (ev["attack"] as AttackData).sweep)
						var moment := ImpactFx.moment_of(ev, sweep)
						if moment != &"" and int(ImpactFx.of_moment(moment, feel)["stop_msec"]) > 150:
							errs.append("%s: 한 번의 멈칫이 150ms를 넘었다(%s)" % [tag, moment])
	if plays == 0:
		errs.append("돌린 판이 없다")
	return "OK" if errs.is_empty() else "; ".join(errs.slice(0, 8))


func _trail_visible(duel: Node) -> bool:
	return (duel.get_node("OpponentView/Trail") as CanvasItem).visible


func _trail_strike(direction: int, big: bool, feint := false) -> Dictionary:
	var atk := AttackData.new()
	atk.direction = direction
	atk.is_big = big
	atk.feint = feint
	return {"type": DuelRecord.STRIKE, "attack": atk, "height": DT.Height.MID, "braced": false}


func t207_trail() -> String:
	var errs: Array[String] = []
	var duel := _spawn()
	var view: OpponentView = duel.get_node("OpponentView")
	var trail := view.get_node("Trail") as CanvasItem
	if trail.visible or trail.z_index >= (view.get("_ring") as Node2D).z_index:
		errs.append("궤적 노드가 처음부터 보이거나 고리보다 위 층이다")
	view.on_event(_trail_strike(DT.Direction.LEFT, false))
	duel.call("_update_views", 0.05)
	if not _trail_visible(duel):
		errs.append("베기 타격 뒤 궤적이 서지 않았다")
	duel.call("_update_views", 0.1)
	if _trail_visible(duel):
		errs.append("0.12초 뒤에도 궤적이 남았다")
	for case: Array in [[DT.Direction.CENTER, false], [DT.Direction.RIGHT, true]]:
		view.on_event(_trail_strike(case[0], case[1]))
		duel.call("_update_views", 0.01)
		if not _trail_visible(duel):
			errs.append("방향 %d(큰 베기 %s)의 궤적이 서지 않았다" % [case[0], case[1]])
		duel.call("_update_views", 0.2)
	view.on_event(_trail_strike(DT.Direction.LEFT, false, true))
	duel.call("_update_views", 0.01)
	if _trail_visible(duel):
		errs.append("헛손질에 궤적이 섰다")
	duel.set("feel_enabled", false)
	view.on_event(_trail_strike(DT.Direction.LEFT, false))
	duel.call("_update_views", 0.01)
	if _trail_visible(duel):
		errs.append("타격감을 껐는데 궤적이 섰다")
	duel.free()
	return "OK" if errs.is_empty() else "; ".join(errs)
