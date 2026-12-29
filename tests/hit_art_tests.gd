extends RefCounted
## T861: 맞은 순간의 그림(계획 G06 결정 7370~7373) — 스침·유효타의 맞은 머리, 열린 패리의 쳐내진 팔. 새 PNG 없이 메모리 그림으로 돈다.
## 상대 뷰만 세워 코어의 값을 손으로 놓는다(contact_tests의 T215와 같은 꼴). 칸이 비면 옛 동작 그대로여야 한다.

const States := preload("res://tests/opponent_states.gd")
const DT := preload("res://scripts/duel/duel_types.gd")

const OPP_VIEW_PATH := "res://scenes/duel/opponent_view.tscn"
const OPPONENT_PATH := "res://data/opponents/opponent_01.tres"
const SERAFINA_PATH := "res://data/opponents/opponent_04.tres"
const WEAPON_PATH := "res://data/weapons/rapier.tres"
const DELTA := 1.0 / 60.0
const KNOCKED := &"armKnocked"
const BARTOLO_ART_PATH := "res://data/opponents/bartolo_art.tres"
const KNOCKED_STEMS: Array[String] = ["opponent_01", "opponent_02", "opponent_03", "opponent_05", "opponent_06", "opponent_07", "opponent_08", "opponent_10", "opponent_11", "opponent_12", "opponent_13", "opponent_04", "opponent_14", "opponent_15", "opponent_16", "opponent_17", "opponent_18"]
## 작업 0의 얼굴 상자(화소, 끝 포함) — 입 획이 y 206까지 넓어졌다.
const FACE_MIN := Vector2i(57, 64)
const FACE_MAX := Vector2i(168, 206)
const FEEL_PATH := "res://data/hit_feel.tres"
var _tree: SceneTree
var _made: Array[Node] = []


func list(tree: SceneTree) -> Array:
	_tree = tree
	return [
		{"id": "T860", "name": "바르톨로의 맞은 머리 · 쳐내진 팔 그림 데이터: 머리는 head와 크기 · 관절 · 단위 · 알파가 같고 바뀐 화소는 얼굴 상자 안, 팔은 열쇠 · 층 · arm_arts 밖, 다른 상대는 칸 없음", "fn": t860_hit_art_data},
		{"id": "T861", "name": "맞은 순간의 그림: 스침·유효타의 맞은 머리(코어 0.2초 뒤·예비 동작·피하기에서는 상태 머리), 열린 패리의 쳐내진 팔(닫힌 패리·휩쓸기·무장 해제에서는 없음), 칸 없는 그림은 옛 동작, 읽기 층의 자리는 그대로", "fn": t861_hit_art},
		{"id": "T876", "name": "열린 패리의 움직임 값(G06h 8481~8482): 칸을 비우면 지금 식과 비트까지 같고, 실제 데이터는 멈칫 장 · 끝 · 토막 경계 · 그림 창이 맞고, 짝이 안 맞는 칸은 서지 않음", "fn": t876_parried_motion_values},
		{"id": "T878", "name": "열린 패리의 움직임과 읽기(G06h 8485): 빈틈이 움직임보다 길고, 예비 동작의 포즈 · 라벨 · 그림 묶음은 그대로, 띠 밖 새 각은 예비 동작의 든 팔에서 20° 넘게 떨어짐, 무장 해제 · 닫힌 끝은 칸을 비운 것과 같음", "fn": t878_parried_motion_reading},
	]


func cleanup() -> void:
	for node in _made:
		if is_instance_valid(node):
			node.free()
	_made.clear()
	_tree = null


func _expect(errs: Array[String], cond: bool, msg: String) -> void:
	if not cond:
		errs.append(msg)


func _result(errs: Array[String]) -> String:
	return "OK" if errs.is_empty() else " / ".join(errs)


func _spawn_view() -> OpponentView:
	var view := (load(OPP_VIEW_PATH) as PackedScene).instantiate() as OpponentView
	_tree.root.add_child(view)
	view.anchor = Vector2(640.0, 446.4)
	_made.append(view)
	return view


func _solid(color: Color) -> PartArt:
	var image := Image.create(4, 4, false, Image.FORMAT_RGBA8)
	image.fill(color)
	var pa := PartArt.new()
	pa.texture = ImageTexture.create_from_image(image)
	pa.joint = Vector2(2.0, 3.0)
	return pa


## 바르톨로 그림 사본에 맞은 머리와 쳐내진 팔(armUp 사본, 열쇠만 바꿈)을 메모리로 채운다. 원본 자원은 안 고친다.
func _filled_opponent() -> OpponentData:
	var opp := (load(OPPONENT_PATH) as OpponentData).duplicate() as OpponentData
	var art := opp.art.duplicate(true) as OpponentArt
	art.head_hit = _solid(Color.RED)
	var knocked := art.arm_arts[0].duplicate(true) as ArmArt
	knocked.key = KNOCKED
	art.arm_knocked = knocked
	opp.art = art
	return opp


func _head_texture(view: OpponentView) -> Texture2D:
	return (view.call("_art_of", DT.Part.HEAD) as Sprite2D).texture


func _head_offset(view: OpponentView) -> Vector2:
	return (view.call("_art_of", DT.Part.HEAD) as Sprite2D).offset


## 보이는 팔 묶음의 열쇠들(보통 팔이면 비어 있다).
func _shown_groups(view: OpponentView) -> Array:
	var shown: Array = []
	var groups: Dictionary = view.get("_arm_groups")
	for key: StringName in groups:
		if (groups[key] as Node2D).visible:
			shown.append(key)
	shown.sort()
	return shown


func _plain_arm_visible(view: OpponentView) -> bool:
	return (view.get_node(^"Torso/Arm/Art") as Sprite2D).visible and (view.get_node(^"Torso/Arm/Hand") as Node2D).visible


func _label_points(view: OpponentView) -> Array[Vector2]:
	return [(view.get_node(^"StateLabel") as Control).global_position, (view.get_node(^"StateHint") as Control).global_position,
			(view.get_node(^"Ring") as Node2D).global_position]


func _thrust_of(opp: OpponentData) -> AttackData:
	for atk in opp.attacks:
		if atk.direction == DT.Direction.CENTER and not atk.is_big and not atk.dive and atk.chain.is_empty():
			return atk
	return null


func _graze() -> Dictionary:
	return {"type": DuelRecord.ATTACK, "result": DT.AttackResult.GRAZE, "part": DT.Part.TORSO, "direction": DT.Direction.LEFT, "cells": 1}


func _parry(extra := {}) -> Dictionary:
	var ev := {"type": DuelRecord.STRIKE, "result": DT.StrikeResult.PARRIED, "next_strike": -1.0, "braced": false, "closed": false}
	ev.merge(extra, true)
	return ev


## 상태를 회수(빈틈)로 두고 첫 갱신을 그린다. 시각을 돌려준다.
func _recovery(view: OpponentView, core: DuelCore, opp: OpponentData, weapon: WeaponData) -> float:
	view.setup(opp, weapon, true)
	var t := States.put(core, DT.OpponentState.RECOVERY, _thrust_of(opp), 0.5, DT.Distance.ENGAGE)
	view.update_view(core, t, 0.0)
	return t


func _feed(view: OpponentView, core: DuelCore, ev: Dictionary, t: float) -> void:
	ev["t"] = t - 0.9 * DELTA
	view.on_event(ev)
	view.update_view(core, t, 0.0)


## 가져오기 전의 PNG도 읽도록 파일에서 바로 연다.
func _image_of(pa: PartArt) -> Image:
	return Image.load_from_file(ProjectSettings.globalize_path(pa.texture.resource_path))


func t860_hit_art_data() -> String:
	var errs: Array[String] = []
	var art := load(BARTOLO_ART_PATH) as OpponentArt
	if art.head_hit != null:
		var hit := art.head_hit
		var head := art.head
		_expect(errs, hit.joint == head.joint and hit.units_per_px == head.units_per_px, "head_hit의 관절 · 단위가 head와 다름")
		var a := _image_of(head)
		var b := _image_of(hit)
		_expect(errs, a != null and b != null and a.get_size() == b.get_size(), "head_hit의 크기가 head와 다름")
		if a != null and b != null and a.get_size() == b.get_size():
			a.convert(Image.FORMAT_RGBA8)
			b.convert(Image.FORMAT_RGBA8)
			var lo := Vector2i(1 << 20, 1 << 20)
			var hi := Vector2i(-1, -1)
			var alpha_diff := 0
			for y in a.get_height():
				for x in a.get_width():
					var ca := a.get_pixel(x, y)
					var cb := b.get_pixel(x, y)
					if not is_equal_approx(ca.a, cb.a):
						alpha_diff += 1
					if ca != cb:
						lo = Vector2i(mini(lo.x, x), mini(lo.y, y))
						hi = Vector2i(maxi(hi.x, x), maxi(hi.y, y))
			_expect(errs, alpha_diff == 0, "head_hit의 알파가 head와 다른 화소 %d" % alpha_diff)
			_expect(errs, hi.x < 0 or (lo.x >= FACE_MIN.x and lo.y >= FACE_MIN.y and hi.x <= FACE_MAX.x and hi.y <= FACE_MAX.y),
					"바뀐 화소의 상자 %s~%s가 얼굴 상자 밖" % [lo, hi])
	# G06b~G06d: 바르톨로 + 열일곱(armUp이 있는 모두)은 쳐내진 팔 칸을 가진다
	var knocked_arts: Array[OpponentArt] = []
	for stem in KNOCKED_STEMS:
		var k_opp := load("res://data/opponents/%s.tres" % stem) as OpponentData
		if k_opp == null or k_opp.art == null:
			errs.append("%s의 그림이 없음" % stem)
			continue
		knocked_arts.append(k_opp.art)
		_check_knocked(errs, stem, k_opp.art)
	# 바르톨로 말고는 head_hit이 비어 있고, 쳐내진 팔은 위 열일곱(과 그 몸을 빌린 상대)만 가진다(남는 것은 멧돼지 하나).
	var dir := DirAccess.open("res://data/opponents")
	for file in dir.get_files():
		if not file.begins_with("opponent_") or not file.ends_with(".tres"):
			continue
		var other := load("res://data/opponents/" + file) as OpponentData
		if other == null or other.art == null:
			continue
		_expect(errs, other.art.head_hit == null, "%s의 그림에 head_hit이 있음" % file)
		# 바르톨로의 몸을 빌린 상대는 같은 그림 자원이라 뺀다(빌린 몸 — 결정 842)
		if other.art != art and not knocked_arts.has(other.art):
			_expect(errs, other.art.arm_knocked == null, "%s의 그림에 쳐내진 팔이 있음(KNOCKED_STEMS 밖)" % file)
	return _result(errs)


## 바르톨로와 나머지 열(합성 여덟 · 로렌초 · 페루초 생성)이 같게 받는 arm_knocked 꼴 검사.
func _check_knocked(errs: Array[String], stem: String, art: OpponentArt) -> void:
	var knocked := art.arm_knocked
	if knocked == null:
		errs.append("%s의 arm_knocked가 없음" % stem)
		return
	_expect(errs, knocked.key == KNOCKED, "%s arm_knocked의 열쇠가 armKnocked가 아님" % stem)
	_expect(errs, art.arm_arts.size() == 3, "%s arm_arts 수가 3이 아님: %d" % [stem, art.arm_arts.size()])
	for arm_art in art.arm_arts:
		_expect(errs, arm_art != knocked and arm_art.key != KNOCKED, "%s arm_arts에 쳐내진 팔이 들어 있음" % stem)
	var parts: Array = []
	var sword_layer: ArmLayer = null
	for layer in knocked.layers:
		parts.append(layer.part)
		if layer.part == DT.Part.SWORD_HAND:
			_expect(errs, layer.outline.size() >= 3, "%s 주먹 층에 outline이 없음" % stem)
		if layer.part == -1:
			sword_layer = layer
			_expect(errs, layer.tip.x >= 0.0, "%s 칼 층에 tip이 없음" % stem)
	_expect(errs, parts == [-1, 3, 4], "%s 층의 part가 -1 · 3 · 4가 아님: %s" % [stem, parts])
	if sword_layer == null:
		return
	# 칼 층의 텍스처는 그 상대의 폴더 안, 단위는 armUp 칼 층(합성) 또는 제 소매 층(생성 — K1은 armUp과 배율이 다르다)과 같다.
	var folder: String = art.head.texture.resource_path.get_base_dir() + "/"
	_expect(errs, sword_layer.texture.resource_path.begins_with(folder), "%s 칼 층 텍스처가 그 상대 폴더 밖: %s" % [stem, sword_layer.texture.resource_path])
	var up_layers: Array = []
	for arm_art in art.arm_arts:
		if arm_art.key == &"armUp":
			up_layers = arm_art.layers
	var same_units := false
	for layer in up_layers:
		if layer.part == -1:
			same_units = same_units or sword_layer.units_per_px == layer.units_per_px
	for layer in knocked.layers:
		if layer.part == 3:
			same_units = same_units or sword_layer.units_per_px == layer.units_per_px
	_expect(errs, same_units, "%s 칼 층 units_per_px가 armUp 칼 층 · 제 소매 층과 다름" % stem)


func t861_hit_art() -> String:
	var errs: Array[String] = []
	var weapon: WeaponData = load(WEAPON_PATH)
	var opp := _filled_opponent()
	var art := opp.art
	var view := _spawn_view()
	var core := States.make_core(false)
	var state_head := art.head_oops
	# 칸을 채웠어도 행 하나의 기준: 맞기 전 회수의 머리는 head_oops, 팔은 보통 팔 또는 포즈의 묶음.
	var t := _recovery(view, core, opp, weapon)
	var key_before: StringName = view.get("_art_key")
	var groups_before := _shown_groups(view)
	_expect(errs, _head_texture(view) == state_head.texture, "맞기 전 회수의 머리가 head_oops가 아님")
	var labels := _label_points(view)

	# ① 스침 → 맞은 머리, offset = -joint
	_feed(view, core, _graze(), t)
	_expect(errs, _head_texture(view) == art.head_hit.texture, "① 스침 직후 머리가 맞은 머리가 아님")
	_expect(errs, _head_offset(view).is_equal_approx(-art.head_hit.joint), "① 맞은 머리의 offset이 -joint가 아님: %s" % _head_offset(view))
	_expect(errs, _shown_groups(view) == groups_before, "① 스침이 팔 묶음을 바꿈")
	var after := _label_points(view)
	for i in labels.size():
		_expect(errs, labels[i].distance_to(after[i]) <= 0.01, "①~⑩ 읽기 층 %d의 전역 자리가 움직임" % i)
	# ② 코어 0.2초 뒤 → 상태 머리
	view.update_view(core, t + 0.2, 0.0)
	_expect(errs, _head_texture(view) == state_head.texture, "② 0.2초 뒤에 상태 머리로 돌아오지 않음")

	# ③ 예비 동작 중에는 사건 직후에도 상태 머리
	view.setup(opp, weapon, true)
	var thrust := _thrust_of(opp)
	var tell_t := States.put(core, DT.OpponentState.TELL, thrust, 0.5, DT.Distance.ENGAGE)
	view.update_view(core, tell_t, 0.0)
	var tell_head := _head_texture(view)
	_feed(view, core, _graze(), tell_t)
	_expect(errs, _head_texture(view) == tell_head, "③ 예비 동작 중 스침이 머리를 바꿈")

	# ④ 유효타 → 맞은 머리, 끝난 판은 0.5초 뒤에도 그대로
	t = _recovery(view, core, opp, weapon)
	var hit := _graze()
	hit["result"] = DT.AttackResult.HIT
	_feed(view, core, hit, t)
	_expect(errs, _head_texture(view) == art.head_hit.texture, "④ 유효타 직후 머리가 맞은 머리가 아님")
	core.ended = true
	view.update_view(core, t + 0.5, 1.0)
	_expect(errs, _head_texture(view) == art.head_hit.texture, "④ 끝난 판 0.5초 뒤 머리가 맞은 머리가 아님")
	core.ended = false

	# ⑤ 피하기는 미소 머리가 앞선다
	t = _recovery(view, core, opp, weapon)
	var dodge := _graze()
	dodge["dodged"] = true
	_feed(view, core, dodge, t)
	_expect(errs, _head_texture(view) == art.head.texture, "⑤ 피하기에서 미소 머리가 아님")

	# ⑥ 열린 패리 → 쳐내진 팔만, 그림 창 뒤(칸이 비면 0.3초) 상태 팔
	t = _recovery(view, core, opp, weapon)
	_feed(view, core, _parry({"attack": thrust}), t)
	_expect(errs, _shown_groups(view) == [KNOCKED], "⑥ 열린 패리 직후 보이는 묶음 %s" % [_shown_groups(view)])
	_expect(errs, not _plain_arm_visible(view), "⑥ 쳐내진 팔인데 보통 팔·손이 보임")
	_expect(errs, view.get("_art_key") == key_before, "⑥ _art_key가 바뀜")
	view.update_view(core, t + (_feel_of(view).knocked_art_end(OpponentArt.HIT_ART_MIN_W) + 0.075), 0.0)
	_expect(errs, not _shown_groups(view).has(KNOCKED), "⑥ 그림 창 뒤에도 쳐내진 팔")
	_expect(errs, _shown_groups(view) == groups_before, "⑥ 그림 창 뒤 팔이 상태 팔이 아님")

	# ⑦ 닫힌·속은·버틴 패리와 휩쓸기를 읽어 연 끝은 쳐내진 팔 없음
	var closed_cases := [["closed", {"closed": true}], ["bitten", {"bitten": true}], ["braced", {"braced": true}]]
	for case: Array in closed_cases:
		t = _recovery(view, core, opp, weapon)
		var ev := _parry({"attack": thrust})
		ev.merge(case[1], true)
		_feed(view, core, ev, t)
		_expect(errs, not _shown_groups(view).has(KNOCKED), "⑦ %s 패리에 쳐내진 팔이 보임" % case[0])
	var sweep := AttackData.new()
	sweep.sweep = true
	sweep.chain.append(AttackData.new())
	view.setup(opp, weapon, true)
	view.on_event({"type": DuelRecord.TELL_START, "attack": sweep})
	t = States.put(core, DT.OpponentState.RECOVERY, thrust, 0.5, DT.Distance.ENGAGE)
	view.update_view(core, t, 0.0)
	var open_end := _parry({"attack": thrust})
	open_end["result"] = DT.StrikeResult.BLOCKED
	_feed(view, core, open_end, t)
	_expect(errs, not _shown_groups(view).has(KNOCKED), "⑦ 휩쓸기를 읽어 연 끝에 쳐내진 팔이 보임")

	# ⑧ 열린 패리 → 무장 해제: 쳐내진 팔 숨김, 보통 팔 보임, 칼 숨김, 날아가는 칼
	t = _recovery(view, core, opp, weapon)
	_feed(view, core, _parry({"attack": thrust}), t)
	view.start_disarm()
	view.update_view(core, t, 0.0)
	_expect(errs, not _shown_groups(view).has(KNOCKED), "⑧ 무장 해제 뒤에도 쳐내진 팔")
	_expect(errs, _plain_arm_visible(view), "⑧ 무장 해제 뒤 보통 팔이 안 보임")
	_expect(errs, not (view.get_node(^"Torso/Arm/Hand/Sword") as Node2D).visible, "⑧ 무장 해제 뒤 칼이 보임")
	_expect(errs, view.flying_sword() != null, "⑧ 날아가는 칼이 없음")

	# ⑨ 칸을 비운 사본은 같은 사건 열에서 상태 머리 · 상태 팔 그대로
	for path: String in [OPPONENT_PATH, SERAFINA_PATH]:
		var plain_opp := load(path) as OpponentData
		# 칸을 가진 상대는 칸을 비운 사본으로 옛 동작을 잰다 — G06d부터 전원이 칸을 가짐(load한 자원은 고치지 않는다)
		plain_opp = plain_opp.duplicate() as OpponentData
		plain_opp.art = plain_opp.art.duplicate() as OpponentArt
		plain_opp.art.head_hit = null
		plain_opp.art.arm_knocked = null
		_expect(errs, plain_opp.art.head_hit == null and plain_opp.art.arm_knocked == null, "⑨ %s의 사본에 맞은 순간 칸이 있음(사본 — 칸을 비움)" % path)
		var plain_view := _spawn_view()
		var plain_core := States.make_core(false, path)
		var plain_thrust := _thrust_of(plain_opp)
		plain_view.setup(plain_opp, weapon, true)
		var pt := States.put(plain_core, DT.OpponentState.IDLE, null, 0.0, DT.Distance.ENGAGE)
		plain_view.update_view(plain_core, pt, 0.0)
		var plain_head := _head_texture(plain_view)
		var plain_groups := _shown_groups(plain_view)
		var plain_arm := _plain_arm_visible(plain_view)
		_feed(plain_view, plain_core, _graze(), pt)
		_expect(errs, _head_texture(plain_view) == plain_head, "⑨ %s 스침이 머리를 바꿈" % path)
		_feed(plain_view, plain_core, _parry({"attack": plain_thrust}), pt + 1.0)
		_expect(errs, _shown_groups(plain_view) == plain_groups and _plain_arm_visible(plain_view) == plain_arm, "⑨ %s 열린 패리가 팔을 바꿈" % path)
	return _result(errs)


func _feel_of(view: OpponentView) -> HitFeelData:
	return view.get("_feel") as HitFeelData


## 새 칸(튕김 · 머묾 · 흔들림)을 비운 사본 = 지금 동작. 원본은 안 고친다.
func _blank_feel(src: HitFeelData) -> HitFeelData:
	var feel := src.duplicate() as HitFeelData
	feel.parried_kick = null
	feel.parried_kick_time = 0.0
	feel.parried_hold = 0.0
	feel.parried_sway = null
	feel.parried_sway_hz = 0.0
	return feel


func _pose_zero(p: PoseData, eps: float) -> bool:
	return absf(p.arm_deg) <= eps and absf(p.sword_deg) <= eps and absf(p.lean_deg) <= eps and absf(p.head_deg) <= eps and p.shoulder.length() <= eps


func _pose_peak(p: PoseData) -> float:
	return maxf(maxf(absf(p.arm_deg), absf(p.sword_deg)), maxf(absf(p.lean_deg), absf(p.head_deg)))


func t876_parried_motion_values() -> String:
	var errs: Array[String] = []
	var real := load(FEEL_PATH) as HitFeelData
	var blank := _blank_feel(real)
	# (가) 칸을 비우면 지금 식과 비트까지 같다
	var exact := true
	var extra_zero := true
	for i in 61:
		var t := float(i) / 120.0
		if blank.parried_weight(t) != pow(1.0 - clampf(t / maxf(blank.parried_return, 0.001), 0.0, 1.0), 2.0):
			exact = false
		extra_zero = extra_zero and _pose_zero(blank.parried_extra(t, DT.Direction.LEFT, 1.0), 0.0)
	_expect(errs, exact, "(가) 칸을 비운 parried_weight가 지금 식과 다름")
	_expect(errs, blank.parried_end() == blank.parried_return, "(가) 칸을 비운 parried_end가 parried_return이 아님")
	_expect(errs, not blank.parried_moves(), "(가) 칸을 비웠는데 parried_moves가 참")
	_expect(errs, extra_zero, "(가) 칸을 비웠는데 parried_extra가 0이 아님")
	# (나) 실제 데이터(값이 비어 있으면 같은 줄이 자명하게 선다 — C2에서 값이 차면 저절로 잰다)
	_expect(errs, real.parried_weight(0.0) == 1.0, "(나) w(0)이 1이 아님: %f" % real.parried_weight(0.0))
	_expect(errs, _pose_zero(real.parried_extra(0.0, DT.Direction.LEFT, 1.0), 0.0), "(나) extra(0)이 0이 아님(멈칫 장이 달라짐)")
	var end := real.parried_end()
	for t in [end, end + 0.05, end + 0.5]:
		_expect(errs, real.parried_weight(t) <= 1e-6, "(나) t = %.2f에서 w가 0이 아님" % t)
		_expect(errs, _pose_zero(real.parried_extra(t, DT.Direction.LEFT, 1.0), 0.01), "(나) t = %.2f에서 extra가 0.01° 안이 아님" % t)
	var kick_only := real.duplicate() as HitFeelData
	kick_only.parried_sway = null
	var kick_peak := 0.0
	if real.parried_kick != null:
		kick_peak = maxf(_pose_peak(real.parried_kick), 0.001)
	for edge in [real.parried_kick_time, real.parried_kick_time + real.parried_hold]:
		_expect(errs, absf(real.parried_weight(edge - 1e-4) - real.parried_weight(edge + 1e-4)) <= 0.02, "(나) 경계 %.3f에서 w가 튐" % edge)
		if real.parried_kick != null and real.parried_kick_time > 0.0 and real.parried_hold > 0.0:
			var lo := kick_only.parried_extra(edge - 1e-4, DT.Direction.LEFT, 1.0)
			var hi := kick_only.parried_extra(edge + 1e-4, DT.Direction.LEFT, 1.0)
			var jump := maxf(maxf(absf(lo.arm_deg - hi.arm_deg), absf(lo.sword_deg - hi.sword_deg)), absf(lo.lean_deg - hi.lean_deg))
			_expect(errs, jump / kick_peak <= 0.02, "(나) 경계 %.3f에서 b가 튐: %.4f" % [edge, jump / kick_peak])
	var first := -1.0
	for i in 601:
		var ts := float(i) / 600.0
		if real.parried_weight(ts) < 0.25:
			first = ts
			break
	_expect(errs, first >= 0.0 and absf(first - real.knocked_art_end(0.25)) <= 1.0 / 300.0, "(나) knocked_art_end(0.25) %.4f가 잰 시각 %.4f와 1/300초 밖" % [real.knocked_art_end(0.25), first])
	# (다) 실제 데이터의 짝과 끝 T
	if real.parried_kick != null:
		_expect(errs, real.parried_kick_time > 0.0 and real.parried_hold > 0.0, "(다) 튕김이 있는데 kt · h가 0")
	if real.parried_sway != null:
		_expect(errs, real.parried_sway_hz > 0.0, "(다) 흔들림이 있는데 hz가 0")
	_expect(errs, real.parried_end() <= 0.70 + 1e-6, "(다) 끝 T %.3f가 0.70을 넘음" % real.parried_end())
	# (라) 반만 찬 사본: 튕김만 있고 h = 0
	var half := blank.duplicate() as HitFeelData
	half.parried_kick = PoseData.new()
	half.parried_kick.arm_deg = 6.0
	half.parried_kick_time = 0.06
	_expect(errs, not half.parried_moves(), "(라) 반만 찬 사본에서 parried_moves가 참")
	_expect(errs, _pose_zero(half.parried_extra(0.03, DT.Direction.LEFT, 1.0), 0.0), "(라) 반만 찬 사본에서 extra가 0이 아님")
	return _result(errs)


## 공격 모음: attacks · 버릇의 반응 · 단의 공격과 그들의 chain · variants(feel_shots `_g_all`의 꼴).
func _attack_pool(opp: OpponentData) -> Array[AttackData]:
	var roots: Array[AttackData] = []
	roots.append_array(opp.attacks)
	for habit in opp.habits:
		if habit.response != null:
			roots.append(habit.response)
	for tier in opp.tiers:
		roots.append_array(tier.attacks)
	var out: Array[AttackData] = []
	for root in roots:
		_collect_attack(root, out)
	return out


func _collect_attack(atk: AttackData, out: Array[AttackData]) -> void:
	if atk == null or out.has(atk):
		return
	out.append(atk)
	for c in atk.chain:
		_collect_attack(c as AttackData, out)
	for v in atk.variants:
		_collect_attack(v as AttackData, out)


func _opponent_paths() -> Array[String]:
	var out: Array[String] = []
	var dir := DirAccess.open("res://data/opponents")
	var files := dir.get_files()
	files.sort()
	for file in files:
		if file.begins_with("opponent_") and file.ends_with(".tres"):
			out.append("res://data/opponents/" + file)
	return out


func _read_angles(view: OpponentView) -> Array[float]:
	return [(view.get_node(^"Torso") as Node2D).rotation_degrees, (view.get_node(^"Torso/Head") as Node2D).rotation_degrees,
			(view.get_node(^"Torso/Arm") as Node2D).rotation_degrees, (view.get_node(^"Torso/Arm/Hand/Sword") as Node2D).rotation_degrees]


## 열린 끝 패리(또는 ev) 뒤 dt초의 포즈. 새 뷰 하나로 feel을 바꿔 가며 같은 일을 겹쳐 본다.
func _angles_after(opp: OpponentData, weapon: WeaponData, feel: HitFeelData, ev: Dictionary, dt: float, disarm: bool, sweep: bool) -> Array[float]:
	var view := _spawn_view()
	view.set("_feel", feel)
	var core := States.make_core(false)
	var thrust := _thrust_of(opp)
	var t := 0.0
	if sweep:
		var sw := AttackData.new()
		sw.sweep = true
		sw.chain.append(AttackData.new())
		view.setup(opp, weapon, true)
		view.on_event({"type": DuelRecord.TELL_START, "attack": sw})
		t = States.put(core, DT.OpponentState.RECOVERY, thrust, 0.5, DT.Distance.ENGAGE)
		view.update_view(core, t, 0.0)
	else:
		t = _recovery(view, core, opp, weapon)
	_feed(view, core, ev, t)
	if disarm:
		view.start_disarm()
	view.update_view(core, t + dt, 0.0)
	return _read_angles(view)


func _angles_close(a: Array[float], b: Array[float]) -> bool:
	for i in a.size():
		if absf(a[i] - b[i]) > 0.02:
			return false
	return true


func t878_parried_motion_reading() -> String:
	var errs: Array[String] = []
	var real := load(FEEL_PATH) as HitFeelData
	var blank := _blank_feel(real)
	var weapon: WeaponData = load(WEAPON_PATH)
	var paths := _opponent_paths()
	# (가) 열여덟: 가장 짧은 빈틈이 움직임의 끝 + 0.15초 이상(chain 안쪽처럼 recovery_time이 0인 것은 뿌리가 맡으니 뺀다)
	# (다) 열여덟 × 패리당한 공격: 새 길의 띠 밖 각은 예비 동작의 든 팔에서 20° 넘게 떨어진다
	for path in paths:
		var opp := load(path) as OpponentData
		var pool := _attack_pool(opp)
		var stem := path.get_file().get_basename()
		var shortest := INF
		for a in pool:
			if a.recovery_time > 0.0:
				shortest = minf(shortest, a.recovery_time + opp.parried_recovery_bonus)
		_expect(errs, shortest >= real.parried_end() + 0.15, "(가) %s의 가장 짧은 빈틈 %.3f가 끝 %.3f + 0.15보다 짧음" % [stem, shortest, real.parried_end()])
		print("  INFO T878 %s 가장 짧은 빈틈 %.3f초 (움직임의 끝 %.3f)" % [stem, shortest, real.parried_end()])
		var cmp_angles: Array[float] = []
		var cmp_kinds: Array[String] = []
		for b in pool:
			if b.tell_pose != null:
				cmp_angles.append(b.tell_pose.lean_deg + b.tell_pose.arm_deg)
				cmp_kinds.append("tell")
				var hold := OpponentMotion.hold_of(b)
				cmp_angles.append(hold.lean_deg + hold.arm_deg)
				cmp_kinds.append("hold")
		var strength := 1.0
		if opp.art != null:
			strength = float(real.scale_by_art.get(opp.art.resource_path.get_file(), 1.0))
		var parried_base := real.parried_pose(DT.Direction.LEFT, strength)
		var nearest := INF
		var nearest_kind := "-"
		for a in pool:
			var rec_len := a.recovery_time + opp.parried_recovery_bonus
			if a.recovery_time <= 0.0:
				continue
			var old_angles: Array[float] = []
			var new_angles: Array[float] = []
			var steps := int(minf(rec_len, 1.0) * 60.0)
			for i in steps + 1:
				var t := float(i) / 60.0
				var base := OpponentMotion.recover_pose(a, t / rec_len)
				var base_angle := base.lean_deg + base.arm_deg
				var pose_angle := parried_base.lean_deg + parried_base.arm_deg
				old_angles.append(base_angle + pose_angle * blank.parried_weight(t))
				var extra := real.parried_extra(t, DT.Direction.LEFT, strength)
				new_angles.append(base_angle + pose_angle * real.parried_weight(t) + extra.lean_deg + extra.arm_deg)
			var band_lo: float = old_angles.min() - 1.0
			var band_hi: float = old_angles.max() + 1.0
			for angle in new_angles:
				if angle >= band_lo and angle <= band_hi:
					continue
				for j in cmp_angles.size():
					var gap := absf(angle - cmp_angles[j])
					if gap < nearest:
						nearest = gap
						nearest_kind = cmp_kinds[j]
					_expect(errs, gap > 20.0, "(다) %s의 띠 밖 각 %.1f°가 예비 동작(%s) %.1f°에서 %.1f° 안" % [stem, angle, cmp_kinds[j], cmp_angles[j], gap])
		if nearest < INF:
			print("  INFO T878 %s 띠 밖 새 각의 가장 가까운 예비 동작 %.1f° (%s)" % [stem, nearest, nearest_kind])
	# (나) 바르톨로 뷰: 열린 패리 뒤 예비 동작의 첫 포즈는 tell_pose 그대로
	var bartolo := load(OPPONENT_PATH) as OpponentData
	var thrust := _thrust_of(bartolo)
	for dt in [0.05, 0.12, 0.30]:
		var view := _spawn_view()
		var core := States.make_core(false)
		var t0 := _recovery(view, core, bartolo, weapon)
		_feed(view, core, _parry({"attack": thrust}), t0)
		view.update_view(core, t0 + dt, 0.0)
		var tt := States.put(core, DT.OpponentState.TELL, thrust, 0.5, DT.Distance.ENGAGE)
		view.on_event({"type": DuelRecord.TELL_START, "attack": thrust})
		view.update_view(core, tt, 0.0)
		var want := OpponentMotion.tell_pose(thrust, bartolo.idle_pose, 0.5, thrust.tell_time, weapon.parry_window, bartolo)
		var got := _read_angles(view)
		_expect(errs, absf(got[0] - want.lean_deg) <= 0.02 and absf(got[2] - want.arm_deg) <= 0.02 and absf(got[1] - want.head_deg) <= 0.02,
				"(나) 열린 패리 %.2f초 뒤의 예비 동작 포즈가 tell_pose와 다름: 몸 %.2f 팔 %.2f 고개 %.2f" % [dt, got[0], got[2], got[1]])
	# (라) 바르톨로 뷰: 읽기 층의 자리 · 상태 글자 · 보이는 묶음
	var view_r := _spawn_view()
	var core_r := States.make_core(false)
	var t_r := _recovery(view_r, core_r, bartolo, weapon)
	var labels_before := _label_points(view_r)
	var groups_before := _shown_groups(view_r)
	_feed(view_r, core_r, _parry({"attack": thrust}), t_r)
	var art_end := _feel_of(view_r).knocked_art_end(OpponentArt.HIT_ART_MIN_W)
	for dt in [0.0, 0.03, 0.06, 0.10, 0.14, 0.20, 0.28, 0.36, 0.45, 0.59, 0.70]:
		view_r.update_view(core_r, t_r + dt, 0.0)
		var now := _label_points(view_r)
		for i in labels_before.size():
			_expect(errs, labels_before[i].distance_to(now[i]) <= 0.01, "(라) t = %.2f에서 읽기 층 %d의 자리가 움직임" % [dt, i])
		_expect(errs, (view_r.get_node(^"StateLabel") as Label).text == "빈틈", "(라) t = %.2f에서 상태 글자가 빈틈이 아님" % dt)
		var shown := _shown_groups(view_r)
		if dt < art_end:
			_expect(errs, shown == [KNOCKED], "(라) t = %.2f에서 보이는 묶음 %s가 쳐내진 팔이 아님" % [dt, shown])
		else:
			_expect(errs, shown == groups_before, "(라) t = %.2f에서 보이는 묶음 %s가 사건 앞과 다름" % [dt, shown])
	# (마) 무장 해제: 창 안(t = 0.10)에서 칸을 비운 사본과 같다
	var ev := _parry({"attack": thrust})
	_expect(errs, _angles_close(_angles_after(bartolo, weapon, real, ev, 0.10, true, false), _angles_after(bartolo, weapon, blank, ev.duplicate(), 0.10, true, false)),
			"(마) 무장 해제 뒤 포즈가 칸을 비운 사본과 0.02° 안이 아님")
	# (바) 휩쓸기를 읽어 연 끝 · 스침: 칸을 비운 사본과 같다
	var open_end := _parry({"attack": thrust})
	open_end["result"] = DT.StrikeResult.BLOCKED
	for dt in [0.0, 0.10, 0.30]:
		_expect(errs, _angles_close(_angles_after(bartolo, weapon, real, open_end, dt, false, true), _angles_after(bartolo, weapon, blank, open_end.duplicate(), dt, false, true)),
				"(바) 휩쓸기를 읽어 연 끝 t = %.2f의 포즈가 칸을 비운 사본과 다름" % dt)
		_expect(errs, _angles_close(_angles_after(bartolo, weapon, real, _graze(), dt, false, false), _angles_after(bartolo, weapon, blank, _graze(), dt, false, false)),
				"(바) 스침 t = %.2f의 포즈가 칸을 비운 사본과 다름" % dt)
	return _result(errs)
