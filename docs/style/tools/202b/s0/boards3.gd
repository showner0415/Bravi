extends "res://docs/style/tools/202b/probe_v0.gd"
# 202b S0 blind boards: full game-screen frames (piazza, engage). Usage: -- --out=<dir> --art=<sketch json>

func _run() -> void:
	for a in OS.get_cmdline_user_args():
		if a.begins_with("--out="):
			out = a.trim_prefix("--out=")
		if a.begins_with("--art="):
			art_path = a.trim_prefix("--art=")
	DirAccess.make_dir_recursive_absolute(out)
	States = load("res://tests/opponent_states.gd")
	RenderingServer.set_default_clear_color(Color.BLACK)
	stage_rect = TextureRect.new()
	stage_rect.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	stage_rect.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	stage_rect.size = Vector2(1280, 720)
	stage_rect.texture = load("res://data/stages/piazza.tres").texture
	root.add_child(stage_rect)
	view = (load("res://scenes/duel/opponent_view.tscn") as PackedScene).instantiate()
	root.add_child(view)
	view.anchor = Vector2(640, 446.4)
	await _frames(20)
	root.mode = Window.MODE_WINDOWED
	root.size = Vector2i(1280, 720)
	await _frames(10)
	var base: OpponentData = load("res://data/opponents/opponent_19.tres")
	var sketch: OpponentData = base.duplicate()
	sketch.art = _load_art(art_path, base.art)
	if sketch.art == null:
		push_error("boards2: cannot load art")
		quit(1)
		return
	var count := 0
	for side in [["sk", sketch], ["v0", base]]:
		opp = side[1]
		core = States.make_core(false, "res://data/opponents/opponent_19.tres")
		var atks := _named(base)
		if side[0] == "sk" and atks.has("bow"):
			var bow = atks["bow"].duplicate()
			bow.tell_pose = bow.tell_pose.duplicate()
			bow.tell_pose.head_deg = 22.0
			atks["bow"] = bow
		for k in ["idle", "thrust", "cutl", "cutr", "big", "double", "p", "q", "bow"]:
			if k != "idle" and not atks.has(k):
				print("boards2,missing,", k)
				continue
			var state: int = DT.OpponentState.IDLE if k == "idle" else DT.OpponentState.TELL
			await _shot("%s-%s" % [side[0], k], state, atks.get(k))
			count += 1
	if true:
		print("BOARDS OK %d" % count)
		quit(0)
		return
	var zpath := "res://data/opponents/opponent_15.tres"
	opp = load(zpath)
	core = States.make_core(false, zpath)
	var pool := []
	for a in opp.attacks:
		_collect(a, pool)
	for t in opp.tiers:
		for a in t.attacks:
			_collect(a, pool)
	for a in pool:
		if a.tell_pose.resource_path.get_slice("::", 1) == "pose_open_tell":
			print("boards2,zanobi,", a.attack_name)
			await _shot("zan", DT.OpponentState.TELL, a)
			count += 1
			break
	print("BOARDS OK %d" % count)
	quit(0)


func _named(o) -> Dictionary:
	var pool := []
	for a in o.attacks:
		_collect(a, pool)
	for t in o.tiers:
		for a in t.attacks:
			_collect(a, pool)
	for h in o.habits:
		if h.response != null:
			_collect(h.response, pool)
	var atks := {}
	for a in pool:
		var id: String = a.tell_pose.resource_path.get_slice("::", 1)
		var nm: String = a.attack_name
		if nm == "겹찌르기":
			atks["double"] = a
		elif id == "pose_thrust_tell" and nm == "찌르기":
			atks["thrust"] = a
		elif id == "pose_cut_left_tell" and nm == "왼쪽 베기":
			atks["cutl"] = a
		elif id == "pose_cut_right_tell" and nm == "오른쪽 베기":
			atks["cutr"] = a
		elif nm == "큰 베기":
			atks["big"] = a
		elif id == "pose_p_tell" and a.chain.is_empty() and a.direction == 1:
			atks["p"] = a
		elif id == "pose_q_tell" and a.direction == 1 and not atks.has("q"):
			atks["q"] = a
		elif id == "pose_bow_tell" and not atks.has("bow"):
			atks["bow"] = a
	return atks


func _shot(name: String, state: int, atk) -> void:
	view.setup(opp, load("res://data/weapons/rapier.tres"), false)
	view.set_target(-1)
	var t: float = States.put(core, state, atk, 0.0 if atk == null else 0.35, DT.Distance.ENGAGE)
	view.update_view(core, t, 0.0)
	for n in ["Ring", "StateLabel", "StateHint"]:
		var node = view.get_node_or_null(n)
		if node != null:
			node.visible = false
	for line in view.find_children("*", "Line2D", true, false):
		line.visible = false
	(await _grab()).save_png("%s/%s-tint.png" % [out, name])
	for s in _sprites():
		var mat := s.material as ShaderMaterial
		if mat != null:
			mat.set_shader_parameter(&"tint_amount", 0.0)
	(await _grab()).save_png("%s/%s-plain.png" % [out, name])
