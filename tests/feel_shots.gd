extends Node
## 타격감 찍기(계획 H01 작업 7). 바르톨로(무늬를 끈 사본)의 예비 동작 한가운데에 접촉의 순간을 합성 이벤트로 넣고, fx 시각 0·0.04·0.12·0.30의 넉 장(켠 채)과 같은 순간의 끈 한 장을 찍는다.
## 패턴 가운데의 chain_guard는 이어 베기의 고리가 뜬 채 한 장(0.04)과 끈 한 장이다.
## 실행: tests/run_feel_shots.ps1 (-Shots <폴더>면 창을 열어 PNG도 남긴다). 헤드리스면 그림이 없어 hud_diff·stage_gap은 재지 않는다.
## 장마다 "feel spark_ring_overlap,<장>,<겹친 화소>"와, 그림이 있으면 "feel hud_diff,<장>,<화소 수>"(켠 장만, 무대·상대·내 칼을 숨겨 HUD만 보이게 찍은 장끼리 견줌)·"feel stage_gap,<장>,<검은 화소>"를 낸다.

const DT := preload("res://scripts/duel/duel_types.gd")
const Plain := preload("res://tests/plain_opponent.gd")
const Session := preload("res://scripts/game_session.gd")
const SR := DuelTypes.StrikeResult
const AR := DuelTypes.AttackResult

const OPPONENT_PATH := "res://data/opponents/opponent_01.tres"
const WEAPON_PATH := "res://data/weapons/rapier.tres"
const DELTA := 1.0 / 60.0
const SETTLE_MSEC := 250
const TIMES: Array[float] = [0.0, 0.04, 0.12, 0.30]
const EDGE := 2
## 계획의 순간 번호 1~4·6~9·11·14·15.
const MOMENTS: Array[StringName] = [
	&"hit_dealt", &"hit_taken", &"stagger", &"parry", &"graze_taken", &"graze_dealt",
	&"block", &"braced", &"closed", &"sweep_guard", &"shove",
]

var _shots_dir := ""
var _plan: Array = []
var _i := -1
var _node: Node
var _since := 0
var _frames := 0
var _shot_count := 0
var _off_images := {}
var _sum := {"hud_diff": 0, "spark_ring_overlap": 0, "stage_gap": 0}


func _ready() -> void:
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
	for moment in MOMENTS:
		_plan.append({"name": "%s-off" % moment, "moment": moment, "on": false, "time": 0.04})
		for t in TIMES:
			_plan.append({"name": "%s-on-%03d" % [moment, roundi(t * 1000.0)], "moment": moment, "on": true, "time": t})
	_plan.append({"name": "chain_guard-off", "moment": &"chain_guard", "on": false, "time": 0.04})
	_plan.append({"name": "chain_guard-on-040", "moment": &"chain_guard", "on": true, "time": 0.04})
	_next()


func _next() -> void:
	if _node != null:
		_node.free()
		_node = null
	_i += 1
	if _i >= _plan.size():
		var total := int(_sum["hud_diff"]) + int(_sum["spark_ring_overlap"]) + int(_sum["stage_gap"])
		if total == 0:
			print("FEEL SHOTS OK %d" % _shot_count)
		else:
			print("FEEL SHOTS FAIL hud_diff=%d spark_ring_overlap=%d stage_gap=%d" % [_sum["hud_diff"], _sum["spark_ring_overlap"], _sum["stage_gap"]])
		set_process(false)
		get_tree().quit(0 if total == 0 else 1)
		return
	_pose(_plan[_i])
	_since = Time.get_ticks_msec()
	_frames = 0


## 예비 동작의 한가운데로 코어를 돌리고, 순간의 이벤트를 넣고, 연출의 시계를 time초 흘린다.
func _pose(item: Dictionary) -> void:
	var base := load(OPPONENT_PATH) as OpponentData
	var opponent := Plain.of(base)
	if item["moment"] == &"chain_guard":
		var solo: AttackData = null
		for atk in base.attacks:
			if not atk.chain.is_empty() and not atk.sweep:
				solo = atk.duplicate() as AttackData
				break
		var no_variants: Array[Resource] = []
		solo.variants = no_variants
		opponent = base.drill(solo)
	var weapon := (load(WEAPON_PATH) as WeaponData).duplicate() as WeaponData
	weapon.close_bind_time = 0.0
	_node = (load(Session.DUEL_PATH) as PackedScene).instantiate()
	_node.set("feel_enabled", item["on"])
	_node.set("practice_opponent", opponent)
	_node.set("test_weapon", weapon)
	_node.set("mouse_aim_enabled", false)
	_node.set("rng_seed", 1)
	add_child(_node)
	_node.set_process(false)
	_node.set_physics_process(false)
	var core: DuelCore = _node.get("core")
	core.distance = DT.Distance.ENGAGE
	core.brain.state_end = core.time
	var guard := 0
	while guard < 1200 and core.brain.state != DT.OpponentState.TELL:
		core.tick(DELTA)
		guard += 1
	var until := core.brain.state_start + 0.35 * (core.brain.state_end - core.brain.state_start)
	while core.time < until and core.brain.state == DT.OpponentState.TELL:
		core.tick(DELTA)
	(_node.get_node("OpponentView") as OpponentView).setup(core.opponent_data, core.weapon, false)
	(_node.get_node("PlayerSwordView") as PlayerSwordView).setup()
	_node.set("_display_time", core.time)
	_node.call("_update_views", 0.0)
	if item["moment"] == &"sweep_guard":
		_node.set("_pattern_sweep", true)
	_node.call("_apply_impact", _event(item["moment"], core))
	_node.call("fx_step", float(item["time"]))
	_node.call("_update_views", 0.0)


func _event(moment: StringName, core: DuelCore) -> Dictionary:
	var strike := {"type": DuelRecord.STRIKE, "t": core.time, "next_strike": -1.0, "attack": core.brain.current_attack}
	var attack := {"type": DuelRecord.ATTACK, "t": core.time, "direction": DT.Direction.LEFT, "height": DT.Height.MID,
			"part": DT.Part.TORSO, "lunge": false, "rash": false, "dodged": false}
	match moment:
		&"hit_dealt":
			attack["result"] = AR.HIT
			return attack
		&"graze_dealt":
			attack["result"] = AR.GRAZE
			return attack
		&"stagger":
			return {"type": DuelRecord.STAGGER_START, "t": core.time}
		&"shove":
			return {"type": DuelRecord.SHOVE, "t": core.time}
		&"hit_taken":
			strike["result"] = SR.HIT
		&"graze_taken":
			strike["result"] = SR.GRAZE
		&"parry":
			strike["result"] = SR.PARRIED
		&"braced":
			strike["result"] = SR.BLOCKED
			strike["braced"] = true
		&"closed":
			strike["result"] = SR.HIT
			strike["closed"] = true
		&"chain_guard":
			strike["result"] = SR.BLOCKED
			strike["next_strike"] = core.time + 0.6
		_:
			strike["result"] = SR.BLOCKED
	return strike


func _process(_delta: float) -> void:
	if _node == null:
		return
	_frames += 1
	if _frames < 3 or Time.get_ticks_msec() - _since < SETTLE_MSEC:
		return
	var item: Dictionary = _plan[_i]
	var shot_name: String = item["name"]
	var image := get_viewport().get_texture().get_image()
	var has_image := image != null and not image.is_empty()
	if has_image:
		image.convert(Image.FORMAT_RGBA8)
		if _shots_dir != "":
			image.save_png(_shots_dir.path_join(shot_name + ".png"))
	var overlap := _spark_ring_overlap()
	_sum["spark_ring_overlap"] += overlap
	print("feel spark_ring_overlap,%s,%d" % [shot_name, overlap])
	if has_image:
		var gap := _stage_gap(image)
		_sum["stage_gap"] += gap
		print("feel stage_gap,%s,%d" % [shot_name, gap])
		if not item["on"]:
			_off_images[item["moment"]] = await _hud_only_image()
		elif _off_images.has(item["moment"]):
			var diff := _hud_diff(await _hud_only_image(), _off_images[item["moment"]])
			_sum["hud_diff"] += diff
			print("feel hud_diff,%s,%d" % [shot_name, diff])
	_shot_count += 1
	set_process(true)
	_next()


## 무대·상대·내 칼을 숨기고 한 프레임 그려 HUD만 남긴 장(결정 815: 연출이 무대 그림을 넓혀 배경이 늘 달라진다).
func _hud_only_image() -> Image:
	set_process(false)
	var hidden: Array[CanvasItem] = []
	for child_name in ["OpponentView", "PlayerSwordView"]:
		var n := _node.get_node(child_name) as CanvasItem
		n.visible = false
		hidden.append(n)
	var layer := _node.get_node("Background") as CanvasLayer
	layer.visible = false
	await get_tree().process_frame
	await get_tree().process_frame
	var image := get_viewport().get_texture().get_image()
	image.convert(Image.FORMAT_RGBA8)
	for n in hidden:
		n.visible = true
	layer.visible = true
	return image


## 불꽃의 네모(반지름 = 전역 크기)와 번호 고리의 네모가 겹친 화소 수.
func _spark_ring_overlap() -> int:
	var sparks: Array[Rect2] = []
	for view_name in ["OpponentView", "PlayerSwordView"]:
		var spark := _node.get_node(view_name).get("_spark") as Node2D
		if spark != null and spark.is_visible_in_tree():
			var spark_xf := spark.get_global_transform()
			var spark_radius := absf(spark_xf.get_scale().x)
			sparks.append(Rect2(spark_xf.origin - Vector2(spark_radius, spark_radius), Vector2(spark_radius, spark_radius) * 2.0))
	if sparks.is_empty():
		return 0
	var core: DuelCore = _node.get("core")
	var ring := _node.get_node("OpponentView/Ring") as Node2D
	var xf := ring.get_global_transform()
	var radius := OpponentView.MARK_RADIUS * absf(xf.get_scale().x)
	var marks := OpponentView.pattern_marks(core.brain, core.time)
	var origin := Vector2.ZERO
	for mark in marks:
		if mark["role"] == &"now":
			origin = mark["pos"]
	var rings: Array[Rect2] = []
	for mark in marks:
		if mark.has("pos"):
			var center: Vector2 = xf * ((mark["pos"] as Vector2) - origin)
			rings.append(Rect2(center - Vector2(radius, radius), Vector2(radius, radius) * 2.0))
	if rings.is_empty() and core.brain.state == DT.OpponentState.TELL:
		# 단발에는 번호 고리가 없고 Ring의 원점이 그 자리다.
		rings.append(Rect2(xf.origin - Vector2(radius, radius), Vector2(radius, radius) * 2.0))
	var area := 0.0
	for s in sparks:
		for r in rings:
			area += s.intersection(r).get_area()
	return roundi(area)


## 무대 가장자리 네 변의 EDGE 화소 띠 안의 순수 검정(0,0,0) 화소 수.
func _stage_gap(image: Image) -> int:
	var w := image.get_width()
	var h := image.get_height()
	var black := 0
	for y in h:
		for x in w:
			if x >= EDGE and x < w - EDGE and y >= EDGE and y < h - EDGE:
				continue
			var c := image.get_pixel(x, y)
			if c.r8 == 0 and c.g8 == 0 and c.b8 == 0:
				black += 1
	return black


## DuelHud가 그리는 칸(두 층의 보이는 컨트롤) 안에서 켠 장과 끈 장이 다른 화소 수.
func _hud_diff(on: Image, off: Image) -> int:
	var w := on.get_width()
	var h := on.get_height()
	if off.get_width() != w or off.get_height() != h:
		return w * h
	var mask := PackedByteArray()
	mask.resize(w * h)
	var rects: Array[Rect2] = []
	_collect(_node.get_node("HUD"), rects)
	for rect in rects:
		var r := Rect2i(rect.intersection(Rect2(0, 0, w, h)))
		for y in range(r.position.y, r.end.y):
			for x in range(r.position.x, r.end.x):
				mask[y * w + x] = 1
	var a := on.get_data()
	var b := off.get_data()
	var count := 0
	for i in w * h:
		if mask[i] == 1 and (a[i * 4] != b[i * 4] or a[i * 4 + 1] != b[i * 4 + 1] or a[i * 4 + 2] != b[i * 4 + 2]):
			count += 1
	return count


func _collect(node: Node, rects: Array[Rect2]) -> void:
	for child in node.get_children():
		if child is Control and (child as Control).is_visible_in_tree():
			var rect := (child as Control).get_global_rect()
			# 화면을 덮는 바탕은 뺀다.
			if rect.size.x < 900.0 and rect.get_area() > 0.0:
				rects.append(rect)
		_collect(child, rects)
