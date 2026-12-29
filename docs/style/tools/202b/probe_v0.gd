extends SceneTree
# 202b work0-7 probe (outside the repo): masks + joint data for measuring. Usage:
#   godot --path <proj> --script probe_v0.gd -- --out=<dir> [--art=res://.../x_art.tres]
const DT := preload("res://scripts/duel/duel_types.gd")
const CLASSES := ["head", "torso", "legs", "sleeve", "fist", "sword", "blade"]
const COMP := {"head": Color(1, 0, 0), "torso": Color(0, 1, 0), "legs": Color(0, 0, 1), "sleeve": Color(1, 1, 0),
	"fist": Color(1, 0, 1), "sword": Color(0, 1, 1), "blade": Color(1, 1, 1)}

var out := ""
var view
var core
var opp
var States
var solid: Shader
var stage_rect: TextureRect
var meta := {}


func _initialize() -> void:
	_run()


func _cls(s: Sprite2D) -> String:
	var path := str(view.get_path_to(s))
	var tex := s.texture.resource_path.get_file() if s.texture != null else ""
	if path == "Torso/Head/Art":
		return "head"
	if path.begins_with("Torso/Head/"):
		return "hat"
	if path == "Torso/Art":
		return "torso"
	if path == "Legs/Art":
		return "legs"
	if tex.ends_with("_blade.png"):
		return "blade"
	if tex.ends_with("sword.png"):
		return "sword"
	if tex.ends_with("_fist.png") or tex == "hand.png":
		return "fist"
	return "sleeve"


func _frames(n := 2) -> void:
	for i in n:
		await process_frame
	await RenderingServer.frame_post_draw


func _grab() -> Image:
	await _frames()
	return root.get_texture().get_image()


func _xy(v: Vector2) -> Array:
	var p: Vector2 = root.get_final_transform() * v
	return [snappedf(p.x, 0.01), snappedf(p.y, 0.01)]


func _sprites() -> Array:
	var list := []
	for n in view.find_children("*", "Sprite2D", true, false):
		if (n as Sprite2D).texture != null:
			list.append(n)
	return list


func _run() -> void:
	for a in OS.get_cmdline_user_args():
		if a.begins_with("--out="):
			out = a.trim_prefix("--out=")
	DirAccess.make_dir_recursive_absolute(out)
	States = load("res://tests/opponent_states.gd")
	var opp_path := "res://data/opponents/opponent_19.tres"
	opp = load(opp_path)
	RenderingServer.set_default_clear_color(Color.BLACK)
	stage_rect = TextureRect.new()
	stage_rect.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	stage_rect.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	stage_rect.size = Vector2(1280, 720)
	stage_rect.visible = false
	root.add_child(stage_rect)
	view = (load("res://scenes/duel/opponent_view.tscn") as PackedScene).instantiate()
	root.add_child(view)
	view.anchor = Vector2(640, 446.4)
	solid = Shader.new()
	solid.code = "shader_type canvas_item;\nuniform vec4 c : source_color;\nvoid fragment(){ float a = step(0.5, texture(TEXTURE, UV).a); COLOR = vec4(c.rgb, a * c.a); }"
	core = States.make_core(false, opp_path)
	var atks := {}
	var pool := []
	for a in opp.attacks:
		_collect(a, pool)
	for t in opp.tiers:
		for a in t.attacks:
			_collect(a, pool)
	for h in opp.habits:
		if h.response != null:
			_collect(h.response, pool)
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
		elif id == "pose_sweep_lr_mid" and not atks.has("qmid"):
			atks["qmid"] = a
	print("probe,attacks,", atks.keys())
	await _frames(20)
	var T: int = DT.OpponentState.TELL
	var plan := [["idle", DT.OpponentState.IDLE, "", 0.0], ["stagger", DT.OpponentState.STAGGER, "", 0.0]]
	for k in ["thrust", "cutl", "cutr", "big", "double", "p", "q", "bow"]:
		plan.append([k, T, k, 0.35])
	plan.append(["thrust_strike", T, "thrust", 0.9999])
	plan.append(["qmid", T, "qmid", 0.9999])
	plan.append(["thrust_rec", DT.OpponentState.RECOVERY, "thrust", 0.0])
	for row in plan:
		if row[2] != "" and not atks.has(row[2]):
			print("probe,missing,", row[2])
			continue
		for dist in [DT.Distance.ENGAGE, DT.Distance.CLOSE]:
			var name := "%s-%s" % [row[0], "engage" if dist == DT.Distance.ENGAGE else "close"]
			await _pose(name, row[1], atks.get(row[2]), row[3], dist)
	var f := FileAccess.open(out + "/meta.json", FileAccess.WRITE)
	f.store_string(JSON.stringify(meta, " "))
	f.close()
	print("PROBE OK %d" % meta.size())
	quit(0)


func _collect(a, pool: Array) -> void:
	if a == null or pool.has(a):
		return
	pool.append(a)
	for s in a.chain:
		_collect(s, pool)
	for v in a.variants:
		_collect(v, pool)


func _pose(name: String, state: int, atk, p: float, dist: int) -> void:
	view.setup(opp, load("res://data/weapons/rapier.tres"), false)
	view.set_target(-1)
	var t: float = States.put(core, state, atk, p, dist)
	view.update_view(core, t, 0.0)
	for n in ["Ring", "StateLabel", "StateHint"]:
		var node = view.get_node_or_null(n)
		if node != null:
			node.visible = false
	for line in view.find_children("*", "Line2D", true, false):
		line.visible = false
	var head: Node2D = view.get_node("Torso/Head")
	var m := {}
	m["scale"] = view.scale.x
	m["art"] = str(view._art_key)
	m["tip"] = _xy(view.sword_tip_global())
	m["neck"] = _xy(head.global_position)
	m["shoulder"] = _xy((view.get_node("Torso/Arm") as Node2D).global_position)
	m["torso_pt"] = _xy(view.contact_point(DT.Part.TORSO))
	m["legs_pt"] = _xy(view.contact_point(DT.Part.LEGS))
	var rings := {}
	for d in 3:
		for h in 3:
			rings["%d_%d" % [d, h]] = _xy(view.global_position + view.ring_position(d, h))
	m["rings"] = rings
	m["band"] = view.RING_SPEED * view._parry_window
	var sprites := _sprites()
	var keep := {}
	for s in sprites:
		keep[s] = s.material
	for stage in ["piazza", "alley", "court"]:
		if state == DT.OpponentState.TELL and dist == DT.Distance.ENGAGE or name == "idle-engage":
			stage_rect.texture = load("res://data/stages/%s.tres" % stage).texture
			stage_rect.visible = true
			(await _grab()).save_png("%s/%s@%s.png" % [out, name, stage])
	stage_rect.visible = false
	(await _grab()).save_png("%s/%s#normal.png" % [out, name])
	for c in CLASSES + ["comp"]:
		for s in sprites:
			var sc := _cls(s)
			var color := Color(0, 0, 0, 0)
			if c == "comp" and sc != "hat":
				color = COMP[sc]
			elif sc == c:
				color = Color.WHITE
			var mat := ShaderMaterial.new()
			mat.shader = solid
			mat.set_shader_parameter("c", color)
			s.material = mat
		(await _grab()).save_png("%s/%s.%s.png" % [out, name, c])
	# J ruler: where each opaque texel of the plain sword lands, and whether the plain hand covers it
	if name == "cutl-engage":
		var sw: Sprite2D = view.get_node("Torso/Arm/Hand/Sword/Art")
		if sw.is_visible_in_tree():
			var img := sw.texture.get_image()
			var lines := PackedStringArray()
			var xf := root.get_final_transform() * sw.get_global_transform_with_canvas()
			for j in img.get_height():
				for i in img.get_width():
					if img.get_pixel(i, j).a >= 0.5:
						var q: Vector2 = xf * (sw.offset + Vector2(i + 0.5, j + 0.5))
						lines.append("%d,%d,%d,%d" % [i, j, int(q.x), int(q.y)])
			var f := FileAccess.open(out + "/sword_texels.csv", FileAccess.WRITE)
			f.store_string("\n".join(lines))
			f.close()
	for s in sprites:
		s.material = keep[s]
	meta[name] = m
