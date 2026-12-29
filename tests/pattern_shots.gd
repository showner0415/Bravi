extends Node
const QuietExit := preload("res://tests/quiet_exit.gd")
## 패턴의 고리 찍기: 하루의 상대의 패턴마다, 길(바탕·변주)마다, 간격 셋에서 예비 동작의 한 순간을 놓는다.
## 게임 창에서 그 순간을 기다려 잡던 것을 대신한다. 실행: tests/run_pattern_shots.ps1 (-Shots <폴더>면 창을 열어 PNG도 남긴다).
## 장마다 "shot,<이름>,<놓은 것>"을 내고, 고리가 HUD의 판과 겹치면 "overlap,<이름>,<번호>,<노드>,<겹친 넓이>"를 낸다.
## --commission=<의뢰 경로>를 주면 그 의뢰의 HUD와 모자로 찍는다(없으면 연습의 자유 결투).
## --tier=<N|last>는 화면의 "N단"(1부터)의 사본으로 찍고 장 이름에 "-tN"을 끼운다(계획 040 결정 592). 없으면 이름이 옛 그대로다.
## 겹침은 알릴 뿐 판정하지 않는다. 판은 실제 코어를 돌려 놓는다(예비 동작의 이벤트가 뷰에 그대로 간다).

const DT := preload("res://scripts/duel/duel_types.gd")
const Session := preload("res://scripts/game_session.gd")
const Select := preload("res://scripts/commission/commission_select.gd")

const WEAPON_PATH := "res://data/weapons/rapier.tres"
const DISTANCE_TAGS := ["far", "engage", "close"]
const DELTA := 1.0 / 60.0
## 예비 동작의 이만큼 지난 순간을 찍는다.
const PROGRESS := 0.35
const SETTLE_MSEC := 250
## -hit 장: 창이 열린 뒤 이만큼 지나 찌른다(결정 1029).
const HIT_AFTER := 0.1
## 판정 뒤 이만큼 더 흘려 받아넘김 자리의 글을 찍는다.
const HIT_SETTLE := 0.1
## -open 장: 막기를 쥐고 따라가는 상한과, 가림 빈틈이 선 뒤 찍기까지 더 흘리는 시간(결정 1444).
const OPEN_LIMIT := 6.0
const OPEN_SETTLE := 0.15

var _shots_dir := ""
var _commission_path := ""
var _tier := ""
var _only := ""
## --progress=<a,b,…>: 모드 없는 장(길 · -raise-engage)을 그 진행마다 한 장씩 찍고 이름 끝에 -q<백분율>을 낀다. 비면 PROGRESS 한 장(옛 그대로).
var _progresses: Array[float] = []
var _stage := ""
var _stage_texture: Texture2D
var _plan: Array = []
var _i := -1
var _node: Node
var _since := 0
var _frames := 0
var _shot_count := 0
## 맞받음의 장이 읽는 칸: 예비 동작이 시작된 순간의 meet_cell(). 맞받은 뒤에는 코어가 칸을 비우므로 그때 적어 둔다.
var _meet_cell := Vector2i(-1, -1)


func _ready() -> void:
	# 결투가 InputMap을 읽으므로 플레이어의 바꾼 키가 장에 비치지 않게 처음 값으로 돌린다(계획 S03 결정 523).
	var run_settings := get_node_or_null(^"/root/Settings")
	if run_settings != null and run_settings.has_method("detach_for_run"):
		run_settings.call("detach_for_run")
	for arg in OS.get_cmdline_user_args():
		if arg.begins_with("--shots="):
			_shots_dir = arg.trim_prefix("--shots=")
		elif arg.begins_with("--commission="):
			_commission_path = arg.trim_prefix("--commission=")
		elif arg.begins_with("--tier="):
			_tier = arg.trim_prefix("--tier=")
		elif arg.begins_with("--only="):
			_only = arg.trim_prefix("--only=")
		elif arg.begins_with("--stage="):
			_stage = arg.trim_prefix("--stage=")
		elif arg.begins_with("--progress="):
			for part in arg.trim_prefix("--progress=").split(",", false):
				_progresses.append(clampf(part.to_float(), 0.0, 1.0))
	if _shots_dir != "" and DisplayServer.get_name() != "headless":
		DirAccess.make_dir_recursive_absolute(_shots_dir)
	else:
		_shots_dir = ""
	var stage_texture: Texture2D = null
	if _stage != "":
		var stage_data := load("res://data/stages/%s.tres" % _stage) as StageData
		if stage_data == null:
			push_error("--stage 무대가 없다: %s" % _stage)
			get_tree().quit(1)
			return
		stage_texture = stage_data.texture
	var trials := Select.load_trials()
	if _only != "":
		var kept: Array[OpponentData] = []
		for t in trials:
			if t.resource_path.get_file().get_basename() == _only:
				kept.append(t)
		if kept.is_empty():
			push_error("--only 상대가 없다: %s" % _only)
			get_tree().quit(1)
			return
		trials = kept
	_stage_texture = stage_texture
	var raise_plan: Array = []
	for t in trials.size():
		var source := trials[t]
		var opponent := source
		var tag := source.resource_path.get_file().get_basename()
		if _tier != "":
			# 단의 사본은 resource_path가 비어 있어 이름은 사본을 만들기 전의 원본에서 잡는다.
			var count := source.tier_count()
			var number := count if _tier == "last" else clampi(int(_tier), 1, count)
			opponent = source.at_tier(number - 1)
			tag += "-t%d" % number
		# 올려 막기 공격은 가방(attacks)에 있거나 버릇의 반응에 있다. 가방을 먼저 본다(계획 R05b 결정 1651).
		var raise_attack: AttackData = null
		for raise_candidate in opponent.attacks:
			if raise_candidate.needs_raised_guard:
				raise_attack = raise_candidate
				break
		if raise_attack == null:
			for habit in opponent.habits:
				if habit.response != null and habit.response.needs_raised_guard:
					raise_attack = habit.response
					break
		_append_plain(raise_plan, {
			"name": "%s-raise-engage" % tag, "opponent": opponent, "line": raise_attack,
			"distance": DT.Distance.ENGAGE,
		})
		var p := 0
		for base in opponent.attacks:
			# --only일 때는 변주가 갈리는 단발 뿌리도 찍는다(계획 086 — 우고의 길은 사슬 없는 뿌리의 변주다). 전체 찍기는 그대로.
			if base.chain.is_empty() and not base.dive and base.meet_after <= 0.0 and (_only == "" or base.variants.is_empty()):
				continue
			var lines: Array[AttackData] = [base]
			for variant: AttackData in base.variants:
				lines.append(variant)
			for l in lines.size():
				for distance in 3:
					var shot_name := "%s-p%d-l%d-%s" % [tag, p, l, DISTANCE_TAGS[distance]]
					_append_plain(_plan, {
						"name": shot_name,
						"opponent": opponent, "line": lines[l], "distance": distance,
					})
					# 맞받음의 길에만 더하는 장(결정 1029): 창 앞(-early, 막기를 쥐지 않는다)과 뿌리의 교전에서 맞받은 뒤(-hit).
					if lines[l].meet_after > 0.0 and distance != DT.Distance.FAR:
						_plan.append({
							"name": shot_name + "-early", "opponent": opponent, "line": lines[l],
							"distance": distance, "mode": "early",
						})
						if l == 0 and distance == DT.Distance.ENGAGE:
							_plan.append({
								"name": shot_name + "-hit", "opponent": opponent, "line": lines[l],
								"distance": distance, "mode": "hit",
							})
					# 송곳 가림의 길에만 더하는 장(결정 1444): 교전에서 빈틈이 열려 가림이 선 뒤.
					if not lines[l].cover_columns.is_empty() and distance == DT.Distance.ENGAGE:
						_plan.append({
							"name": shot_name + "-open", "opponent": opponent, "line": lines[l],
							"distance": distance, "mode": "open",
						})
			p += 1
	# 여분의 공격은 trials[0]에 거는 장이라 --only와는 뜻이 맞지 않아 뺀다.
	for atk in (Select.load_spare_attacks() if _only == "" else []):
		var spare_lines: Array[AttackData] = [atk]
		for variant: AttackData in atk.variants:
			spare_lines.append(variant)
		for l in spare_lines.size():
			_plan.append({
				"name": "spare-%s-l%d-engage" % [atk.resource_path.get_file().get_basename(), l],
				"opponent": trials[0], "line": spare_lines[l], "distance": DT.Distance.ENGAGE,
			})
	_plan.append_array(raise_plan)
	if _stage != "":
		# 무대를 바꾼 장은 이름에 무대를 끼워 기존 장과 부딪히지 않게 한다.
		for item: Dictionary in _plan:
			item["name"] = "%s@%s" % [item["name"], _stage]
	_next()


## 진행을 안 주었으면 장 하나(옛 그대로), 주었으면 진행마다 한 장.
func _append_plain(plan: Array, item: Dictionary) -> void:
	if _progresses.is_empty():
		plan.append(item)
		return
	for progress in _progresses:
		var copy := item.duplicate()
		copy["name"] = "%s-q%d" % [item["name"], roundi(progress * 100.0)]
		copy["progress"] = progress
		plan.append(copy)


func _next() -> void:
	if _node != null:
		_node.free()
		_node = null
	_i += 1
	if _i >= _plan.size():
		print("PATTERN SHOTS OK %d" % _shot_count)
		set_process(false)
		QuietExit.finish(get_tree(), 0)
		return
	var item: Dictionary = _plan[_i]
	if item["line"] == null:
		print("shot,%s,올려 막기 공격 없음" % item["name"])
		_next()
		return
	var note := _pose(item)
	print("shot,%s,%s" % [item["name"], note])
	_since = Time.get_ticks_msec()
	_frames = 0


func _process(_delta: float) -> void:
	if _node == null:
		return
	_frames += 1
	if _frames >= 3 and Time.get_ticks_msec() - _since >= SETTLE_MSEC:
		var shot_name: String = _plan[_i]["name"]
		_report_view(shot_name)
		_report_overlaps(shot_name)
		_report_labels(shot_name)
		_report_hints(shot_name)
		_report_meet(shot_name)
		_report_cover(shot_name)
		if _shots_dir != "":
			get_viewport().get_texture().get_image().save_png(_shots_dir.path_join(shot_name + ".png"))
		_shot_count += 1
		_next()


## 그 길만 내는 상대로 판을 열고, 간격을 놓고, 예비 동작이 PROGRESS만큼 지날 때까지 코어를 돌린다.
func _pose(item: Dictionary) -> String:
	_meet_cell = Vector2i(-1, -1)
	var solo := (item["line"] as AttackData).duplicate() as AttackData
	var no_variants: Array[Resource] = []
	solo.variants = no_variants
	var weapon := (load(WEAPON_PATH) as WeaponData).duplicate() as WeaponData
	weapon.close_bind_time = 0.0
	_node = (load(Session.DUEL_PATH) as PackedScene).instantiate()
	var source_opponent: OpponentData = item["opponent"]
	if item.get("mode", "") == "open":
		# 빈틈이 확률로 안 열리면 장이 안 서므로 사본의 확률만 1로 한다(상대 데이터는 그대로).
		source_opponent = source_opponent.with_opening(1.0)
	var drilled := source_opponent.drill(solo)
	if _commission_path != "":
		# 의뢰의 HUD와 모자가 뜬 채 찍는다. 읽어 온 의뢰는 고치지 않고 사본에 상대만 바꾼다(결정 433).
		var copy := (load(_commission_path) as Commission).duplicate() as Commission
		copy.opponent = drilled
		_node.set("commission", copy)
	else:
		_node.set("practice_opponent", drilled)
	_node.set("test_weapon", weapon)
	_node.set("mouse_aim_enabled", false)
	_node.set("rng_seed", 1)
	add_child(_node)
	if _stage_texture != null:
		(_node.get_node("Background/Stage") as TextureRect).texture = _stage_texture
	_node.set_process(false)
	_node.set_physics_process(false)
	var core: DuelCore = _node.get("core")
	var distance: int = item["distance"]
	core.distance = distance
	core.brain.state_end = core.time
	var guard := 0
	while guard < 1200 and core.brain.state != DT.OpponentState.TELL:
		core.tick(DELTA)
		guard += 1
	if core.brain.state != DT.OpponentState.TELL:
		return "예비 동작이 오지 않음(간격 %s)" % DT.DISTANCE_NAMES[distance]
	# 교전의 장에서는 첫 칸을 막는다: 맞게 막은 칸의 테두리와 내 칼이 고리를 가리는지 본다.
	var height := core.brain.current_height()
	var mode: String = item.get("mode", "")
	_meet_cell = core.meet_cell()
	# 맞받음의 -early · -hit 장은 막기를 쥐지 않는다(막기 대신 찌름의 틀과 노란 테두리만 본다).
	var guarded := distance == DT.Distance.ENGAGE and (mode == "" or mode == "open")
	if guarded:
		core.set_aim(core.brain.current_attack.direction, height if height >= 0 else DT.Height.MID)
		core.set_guard(true)
	var until := core.brain.state_start + float(item.get("progress", PROGRESS)) * (core.brain.state_end - core.brain.state_start)
	if mode == "early":
		until = core.brain.state_start + solo.meet_after * 0.5
	elif mode == "hit":
		until = core.brain.state_start + solo.meet_after + HIT_AFTER
	while core.time < until and core.brain.state == DT.OpponentState.TELL:
		core.tick(DELTA)
	# 뷰는 start_duel에서 멀리로 스냅해 두어, delta 0의 갱신은 간격을 따라가지 않는다. 다시 setup해 스냅시킨다(결정 615).
	var has_hat := _node.get("commission") != null and (_node.get("commission") as Commission).opponent_wears_hat
	(_node.get_node("OpponentView") as OpponentView).setup(core.opponent_data, core.weapon, has_hat)
	(_node.get_node("PlayerSwordView") as PlayerSwordView).setup()
	_node.set("_display_time", core.time)
	_node.call("_update_views", 0.0)
	if mode == "hit":
		# 판정 뒤에는 setup을 다시 부르지 않는다: 받아넘김 자리의 글이 지워진다(결정 1029).
		core.set_aim(_meet_cell.x, _meet_cell.y)
		core.press_attack()
		var judge := core.player_state_end
		while core.time < judge + HIT_SETTLE and not core.ended:
			core.tick(DELTA)
		_node.set("_display_time", core.time)
		_node.call("_update_views", 0.0)
	elif mode == "open":
		# 판정 뒤에는 setup을 다시 부르지 않는다(-hit과 같다). 막기를 쥔 채 걸음마다 지금 타격의 칸을 따라간다.
		var limit := core.time + OPEN_LIMIT
		while core.time < limit and not core.ended and not core.spike_live():
			var strike_height := core.brain.current_height()
			core.set_aim(core.brain.current_attack.direction, strike_height if strike_height >= 0 else DT.Height.MID)
			core.tick(DELTA)
		var settle_until := core.time + OPEN_SETTLE
		while core.time < settle_until and not core.ended:
			core.tick(DELTA)
		_node.set("_display_time", core.time)
		_node.call("_update_views", 0.0)
	return "%s · %s · 높이 %s · %s%s%s" % [
		(item["opponent"] as OpponentData).display_name, solo.attack_name, str(core.brain.strike_heights),
		DT.DISTANCE_NAMES[core.distance], " · 첫 칸을 막음" if guarded else "",
		" · 창 앞" if mode == "early" else (" · 맞받은 뒤" if mode == "hit" else (" · 가림 빈틈" if mode == "open" else ""))]


## 번호 고리의 네모가 HUD의 판의 네모와 겹치는 넓이.
func _report_overlaps(shot: String) -> void:
	var core: DuelCore = _node.get("core")
	var ring := _node.get_node("OpponentView/Ring") as Node2D
	var xf := ring.get_global_transform()
	var radius := OpponentView.MARK_RADIUS * xf.get_scale().x
	var boxes: Array = []
	_collect(_node.get_node("HUD"), boxes)
	# 돌아오기 대기의 글은 숨긴 채로도 자리를 잰다(계획 S02 결정 509).
	var hold := _node.get_node("HUD").find_child("ResumeHold", true, false) as Control
	if hold != null:
		boxes.append(["ResumeHold", hold.get_global_rect()])
	var marks := OpponentView.pattern_marks(core.brain, core.time)
	# 고리 노드의 원점이 지금 타격의 자리라 번호 고리는 pos - origin에 그려진다(opponent_view.gd 293·592행).
	var origin := Vector2.ZERO
	for mark in marks:
		if mark["role"] == &"now":
			origin = mark["pos"]
	var index := 0
	for mark in marks:
		if not mark.has("pos"):
			continue
		index += 1
		var center: Vector2 = xf * ((mark["pos"] as Vector2) - origin)
		var box := Rect2(center - Vector2(radius, radius), Vector2(radius, radius) * 2.0)
		if not get_viewport().get_visible_rect().encloses(box):
			print("overlap,%s,%d,화면 밖,%d" % [shot, index, roundi(box.get_area())])
		for entry: Array in boxes:
			var cut := box.intersection(entry[1])
			if cut.get_area() >= 1.0:
				print("overlap,%s,%d,%s,%d" % [shot, index, entry[0], roundi(cut.get_area())])


func _collect(node: Node, boxes: Array) -> void:
	for child in node.get_children():
		if child is Control and not (child as Control).is_visible_in_tree():
			continue
		if child is CanvasItem and not (child as CanvasItem).visible:
			continue
		if child is Panel or child is PanelContainer:
			var rect := (child as Control).get_global_rect()
			# 화면을 덮는 바탕은 뺀다.
			if rect.size.x < 900.0 and rect.get_area() > 0.0:
				boxes.append([String(child.name), rect])
		_collect(child, boxes)


## 뷰의 간격 자리: 멈춘 뷰로 찍지 않았는지 보는 줄(결정 615). 판정이 아니라 적는 수다.
func _report_view(shot: String) -> void:
	var view := _node.get_node("OpponentView") as Node2D
	print("view,%s,%.1f,%.3f" % [shot, view.global_position.y, view.global_scale.x])


## 번호 고리와 상태 글자의 상자가 겹친 넓이와 높이(결정 616). 판정이 아니라 적는 수라 접두를 overlap과 달리 둔다.
## 번호 고리가 없는 단발은 Ring의 원점을 번호 0으로 잰다.
func _report_labels(shot: String) -> void:
	var core: DuelCore = _node.get("core")
	var label := _node.get_node("OpponentView/StateLabel") as Label
	if label.text == "":
		return
	var ring := _node.get_node("OpponentView/Ring") as Node2D
	var xf := ring.get_global_transform()
	var radius := OpponentView.MARK_RADIUS * xf.get_scale().x
	var label_box: Rect2 = label.get_global_transform() * Rect2(Vector2.ZERO, label.size)
	var lines := label.text.count("\n") + 1
	var marks := OpponentView.pattern_marks(core.brain, core.time)
	var origin := Vector2.ZERO
	for mark in marks:
		if mark["role"] == &"now":
			origin = mark["pos"]
	var centers: Array[Vector2] = []
	for mark in marks:
		if mark.has("pos"):
			centers.append(xf * ((mark["pos"] as Vector2) - origin))
	if centers.is_empty():
		centers.append(xf * Vector2.ZERO)
	for n in centers.size():
		var box := Rect2(centers[n] - Vector2(radius, radius), Vector2(radius, radius) * 2.0)
		var cut := box.intersection(label_box)
		print("label,%s,%d,%d,%d,%d" % [shot, n + 1 if not marks.is_empty() else 0, roundi(cut.get_area()), lines, roundi(cut.size.y)])


## 귀띔(StateHint)의 실제 노드 상자와 번호 고리·지금 고리의 패리 띠가 겹친 넓이와 높이(계획 041b 결정 627). 0이 아니면 러너가 FAIL을 낸다.
## 귀띔이 숨어 있으면 내지 않는다. 지금 고리의 상자는 휩쓸기가 아니면 패리 띠의 반지름으로 잰다.
func _report_hints(shot: String) -> void:
	var hint := _node.get_node("OpponentView/StateHint") as Label
	if not hint.visible or hint.text == "":
		return
	var core: DuelCore = _node.get("core")
	var ring := _node.get_node("OpponentView/Ring") as Node2D
	var xf := ring.get_global_transform()
	var scale := xf.get_scale().x
	var hint_box: Rect2 = hint.get_global_transform() * Rect2(Vector2.ZERO, hint.size)
	var band := OpponentView.RING_SPEED * core.weapon.parry_window * scale
	var marks := OpponentView.pattern_marks(core.brain, core.time)
	var origin := Vector2.ZERO
	for mark in marks:
		if mark["role"] == &"now":
			origin = mark["pos"]
	var boxes: Array = []
	for mark in marks:
		if not mark.has("pos"):
			continue
		var radius := OpponentView.MARK_RADIUS * scale
		if mark["role"] == &"now" and not core.brain.is_sweep():
			radius = maxf(radius, band)
		boxes.append([xf * ((mark["pos"] as Vector2) - origin), radius])
	if boxes.is_empty():
		# 가림 빈틈의 장에는 고리가 없다 — 고리 자리를 어림한 상자로 겹침을 재면 없는 것과 겹친다(결정 1444).
		if shot.ends_with("-open"):
			return
		boxes.append([xf * Vector2.ZERO, maxf(OpponentView.MARK_RADIUS * scale, band)])
	for n in boxes.size():
		var center: Vector2 = boxes[n][0]
		var r: float = boxes[n][1]
		var cut := Rect2(center - Vector2(r, r), Vector2(r, r) * 2.0).intersection(hint_box)
		print("hint,%s,%d,%d,%d" % [shot, n + 1 if not marks.is_empty() else 0, roundi(cut.get_area()), roundi(cut.size.y)])


## 맞받음의 길의 장마다 한 줄: 칸과 과녁 틀의 상태(early 점선 / live 실선 / none 없음). 러너가 장 이름에 맞는지 판정한다(계획 058b 결정 1029).
func _report_meet(shot: String) -> void:
	if (_plan[_i]["line"] as AttackData).meet_after <= 0.0:
		return
	var marks := MeetMarks.meet_marks_of(_node.get("core") as DuelCore)
	var status := "none" if marks.is_empty() else ("live" if marks["live"] else "early")
	print("meet,%s,%d,%d,%s" % [shot, _meet_cell.x, _meet_cell.y, status])


## 송곳 가림의 길의 장마다 한 줄: 가린 줄(방향 번호를 +로 잇는다 — 칸 구분자와 안 부딪히게)과 표지의 상태(tell 점선 / live 실선 / none 없음). 러너는 마지막 칸으로 판정한다(계획 062 결정 1444).
func _report_cover(shot: String) -> void:
	var line := _plan[_i]["line"] as AttackData
	if line.cover_columns.is_empty():
		return
	var marks := CoverMarks.cover_marks_of(_node.get("core") as DuelCore)
	var status := "none" if marks.is_empty() else ("live" if marks["live"] else "tell")
	var joined: PackedStringArray = []
	for column: int in line.cover_columns:
		joined.append(str(column))
	print("cover,%s,%s,%s" % [shot, "+".join(joined), status])
