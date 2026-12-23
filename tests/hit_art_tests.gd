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
# G06e 8416: 쳐내진 팔을 제 층으로 다시 지은 상대. 비어 있으면 아래 ⓐ~ⓒ 띠는 돌지 않는다(C3에서 KNOCKED_STEMS 전부로).
const REDO_STEMS: Array[String] = ["opponent_03", "opponent_07"]
const FACE_MIN := Vector2i(57, 64)
const FACE_MAX := Vector2i(168, 206)
## T877이 메모리 그림에 거는 핀 각(결정 8437의 후보 30 · 38 · 45 가운데).
const PIN_DEG := 38.0

var _tree: SceneTree
var _made: Array[Node] = []


func list(tree: SceneTree) -> Array:
	_tree = tree
	return [
		{"id": "T860", "name": "바르톨로의 맞은 머리 · 쳐내진 팔 그림 데이터: 머리는 head와 크기 · 관절 · 단위 · 알파가 같고 바뀐 화소는 얼굴 상자 안, 팔은 열쇠 · 층 · arm_arts 밖, 다른 상대는 칸 없음", "fn": t860_hit_art_data},
		{"id": "T861", "name": "맞은 순간의 그림: 스침·유효타의 맞은 머리(코어 0.2초 뒤·예비 동작·피하기에서는 상태 머리), 열린 패리의 쳐내진 팔(닫힌 패리·휩쓸기·무장 해제에서는 없음), 칸 없는 그림은 옛 동작, 읽기 층의 자리는 그대로", "fn": t861_hit_art},
		{"id": "T877", "name": "쳐내진 팔의 핀(G06f): 칸 없음은 옛 동작 그대로, 열린 패리 첫 틱의 팔 각이 pin_arm_deg(오른손은 부호 반대), 묶음이 꺼지는 틱에 튐 없음, 닫힌 패리 · 휩쓸기 · 스침 · 무장 해제에는 핀 없음, 접촉점은 Hand를 따름, 읽기 층 그대로", "fn": t877_pin_arm},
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
		if REDO_STEMS.has(stem):
			_check_knocked_redo(errs, stem, k_opp.art)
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


## G06e 8416 ⓐ~ⓒ: 다시 지은 상대의 제 층 · 주먹 자리 · 칼 길이(데이터와 텍스처 크기만 쓴다).
func _check_knocked_redo(errs: Array[String], stem: String, art: OpponentArt) -> void:
	var up_layers: Array = []
	for arm_art in art.arm_arts:
		if arm_art.key == &"armUp":
			up_layers = arm_art.layers
	var k_sword: ArmLayer = null
	var k_sleeve: ArmLayer = null
	var k_fist: ArmLayer = null
	for layer in art.arm_knocked.layers:
		match layer.part:
			-1: k_sword = layer
			3: k_sleeve = layer
			4: k_fist = layer
	var u_sword: ArmLayer = null
	var u_sleeve: ArmLayer = null
	var u_fist: ArmLayer = null
	for layer in up_layers:
		match layer.part:
			-1: u_sword = layer
			3: u_sleeve = layer
			4: u_fist = layer
	if k_sword == null or k_sleeve == null or k_fist == null or u_sword == null or u_sleeve == null or u_fist == null:
		errs.append("%s 층을 다 찾지 못함(redo)" % stem)
		return
	# ⓐ 제 층
	_expect(errs, k_sleeve.texture != u_sleeve.texture and k_fist.texture != u_fist.texture, "%s 쳐내진 소매 · 주먹 층이 armUp의 것과 같음(redo ⓐ)" % stem)
	# ⓑ 주먹 자리: 주먹 층 가운데를 rotation_deg만큼 돌린 점이 hand_at에서 주먹 폭의 0.3배 안
	var k_center := (Vector2(k_fist.texture.get_size()) * 0.5 - k_fist.joint) * k_fist.units_per_px
	var placed := k_center.rotated(deg_to_rad(art.arm_knocked.rotation_deg))
	var fist_w := float(k_fist.texture.get_width()) * k_fist.units_per_px.x
	# G06f 8433: 핀 그림의 목표점은 대기 주먹의 가운데(rest_fist), 아니면 hand_at 그대로
	var target := art.hand_at
	if art.arm_knocked.pin_arm:
		target = art.hand_at + (Vector2(art.hand.texture.get_size()) * 0.5 - art.hand.joint) * art.hand.units_per_px
	_expect(errs, placed.distance_to(target) <= fist_w * 0.3, "%s 주먹 자리가 목표점에서 %.1f 떨어짐(주먹 폭 %.1f의 0.3배 초과, redo ⓑ)" % [stem, placed.distance_to(target), fist_w])
	# ⓒ 칼 길이: 주먹 가운데 → 칼끝 거리를 armUp과 견준다
	var u_center := (Vector2(u_fist.texture.get_size()) * 0.5 - u_fist.joint) * u_fist.units_per_px
	var k_len := (k_center - (k_sword.tip - k_sword.joint) * k_sword.units_per_px).length()
	var u_len := (u_center - (u_sword.tip - u_sword.joint) * u_sword.units_per_px).length()
	var ratio := k_len / maxf(u_len, 0.001)
	_expect(errs, ratio >= 1.0 and ratio <= 1.10, "%s 칼 길이가 armUp의 %.3f배(1.00~1.10 밖, redo ⓒ)" % [stem, ratio])
	# ⓔ G06f 8437: 핀 각은 20~50(45 더하기는 예비와 헷갈렸다)
	if art.arm_knocked.pin_arm:
		_expect(errs, art.arm_knocked.pin_arm_deg >= 20.0 and art.arm_knocked.pin_arm_deg <= 50.0, "%s pin_arm_deg %.1f가 20~50 밖(redo ⓔ)" % [stem, art.arm_knocked.pin_arm_deg])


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

	# ⑥ 열린 패리 → 쳐내진 팔만, 0.3초 뒤 상태 팔
	t = _recovery(view, core, opp, weapon)
	_feed(view, core, _parry({"attack": thrust}), t)
	_expect(errs, _shown_groups(view) == [KNOCKED], "⑥ 열린 패리 직후 보이는 묶음 %s" % [_shown_groups(view)])
	_expect(errs, not _plain_arm_visible(view), "⑥ 쳐내진 팔인데 보통 팔·손이 보임")
	_expect(errs, view.get("_art_key") == key_before, "⑥ _art_key가 바뀜")
	view.update_view(core, t + 0.3, 0.0)
	_expect(errs, not _shown_groups(view).has(KNOCKED), "⑥ 0.3초 뒤에도 쳐내진 팔")
	_expect(errs, _shown_groups(view) == groups_before, "⑥ 0.3초 뒤 팔이 상태 팔이 아님")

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


func _slash_of(opp: OpponentData) -> AttackData:
	for atk in opp.attacks:
		if atk.direction != DT.Direction.CENTER and not atk.is_big and not atk.dive and not atk.sweep and atk.chain.is_empty():
			return atk
	return null


## 쳐내진 팔 칸을 메모리로 채운 사본. bare면 칸을 비운다(칸 없는 원본의 대용).
func _pin_opp(pin: bool, deg: float, side: int, bare := false) -> OpponentData:
	var opp := _filled_opponent()
	opp.sword_side = side
	opp.art.arm_knocked.pin_arm = pin
	opp.art.arm_knocked.pin_arm_deg = deg
	if bare:
		opp.art.arm_knocked = null
	return opp


func _snap(view: OpponentView) -> Dictionary:
	var arm := view.get_node(^"Torso/Arm") as Node2D
	var hand := view.get_node(^"Torso/Arm/Hand") as Node2D
	var sword := view.get_node(^"Torso/Arm/Hand/Sword") as Node2D
	return {"arm": arm.rotation_degrees, "hand": hand.global_position, "shoulder": arm.global_position, "sword": sword.rotation_degrees,
			"c_hand": view.contact_point(DT.Part.SWORD_HAND), "c_arm": view.contact_point(DT.Part.SWORD_ARM),
			"knocked": _shown_groups(view).has(KNOCKED), "labels": _label_points(view)}


## 회수에서 mode의 사건을 먹이고 사건 직후 틱부터 ticks틱 더 돌려 틱마다 기록한다.
func _run_parry(opp: OpponentData, atk: AttackData, mode: String, ticks: int) -> Array[Dictionary]:
	var weapon: WeaponData = load(WEAPON_PATH)
	var view := _spawn_view()
	var core := States.make_core(false)
	view.setup(opp, weapon, true)
	if mode == "sweep":
		var sweep := AttackData.new()
		sweep.sweep = true
		sweep.chain.append(AttackData.new())
		view.on_event({"type": DuelRecord.TELL_START, "attack": sweep})
	var t := States.put(core, DT.OpponentState.RECOVERY, atk, 0.5, DT.Distance.ENGAGE)
	view.update_view(core, t, 0.0)
	var ev := _parry({"attack": atk})
	if mode == "closed":
		ev["closed"] = true
	elif mode == "sweep":
		ev["result"] = DT.StrikeResult.BLOCKED
	_feed(view, core, _graze() if mode == "graze" else ev, t)
	if mode == "disarm":
		view.start_disarm()
		view.update_view(core, t, 0.0)
	var rec: Array[Dictionary] = [_snap(view)]
	for i in range(1, ticks + 1):
		view.update_view(core, t + float(i) * DELTA, DELTA)
		rec.append(_snap(view))
	return rec


## 같은 틱 수의 두 기록에서 팔 각 · 칼 지역 각 · Hand 전역 점이 같은지(차 0).
func _expect_same_run(errs: Array[String], tag: String, a: Array[Dictionary], b: Array[Dictionary]) -> void:
	for i in a.size():
		var same := absf(float(a[i]["arm"]) - float(b[i]["arm"])) <= 0.000001 and absf(float(a[i]["sword"]) - float(b[i]["sword"])) <= 0.000001
		same = same and (a[i]["hand"] as Vector2).distance_to(b[i]["hand"] as Vector2) <= 0.0001
		if not same:
			errs.append("%s 틱 %d에서 팔 · 칼 · 손이 다름" % [tag, i])
			return


## 앞 틱 값의 1.5배 이하(앞 값이 문턱 미만이면 문턱의 3배 이하)면 튐이 아니다(v1.1).
func _no_jump(now: float, prev: float, floor_value: float) -> bool:
	if prev < floor_value:
		return now <= 3.0 * floor_value
	return now <= 1.5 * prev


func t877_pin_arm() -> String:
	var errs: Array[String] = []
	var left := DT.Direction.LEFT
	var base_opp := _pin_opp(false, 0.0, left)
	var thrust := _thrust_of(base_opp)
	var slash := _slash_of(base_opp)
	if thrust == null or slash == null:
		return "찌르기 또는 베기 공격을 못 찾음"
	# ① 칸 없음: pin_arm 거짓인 사본 = 칸 없는 원본(열린 패리 30틱)
	_expect_same_run(errs, "① 찌르기", _run_parry(_pin_opp(false, 0.0, left), thrust, "open", 30), _run_parry(_pin_opp(false, 0.0, left, true), thrust, "open", 30))
	_expect_same_run(errs, "① 베기", _run_parry(_pin_opp(false, 0.0, left), slash, "open", 30), _run_parry(_pin_opp(false, 0.0, left, true), slash, "open", 30))
	for atk: AttackData in [thrust, slash]:
		var name := "찌르기" if atk == thrust else "베기"
		for side: int in [left, DT.Direction.RIGHT]:
			var out := 1.0 if side == left else -1.0
			var run := _run_parry(_pin_opp(true, PIN_DEG, side), atk, "open", 30)
			# ② 첫 틱의 팔 각
			_expect(errs, absf(float(run[0]["arm"]) - PIN_DEG * out) <= 0.01, "② %s 쪽%d 첫 틱 팔 각 %.3f (기대 %.1f)" % [name, side, float(run[0]["arm"]), PIN_DEG * out])
			# ③ 묶음이 꺼지는 틱의 튐
			var off := -1
			for i in range(1, run.size()):
				if bool(run[i - 1]["knocked"]) and not bool(run[i]["knocked"]):
					off = i
					break
			if off < 2:
				errs.append("③ %s 쪽%d 묶음이 꺼지는 틱을 못 찾음" % [name, side])
			else:
				var d_now := absf(float(run[off]["arm"]) - float(run[off - 1]["arm"]))
				var d_prev := absf(float(run[off - 1]["arm"]) - float(run[off - 2]["arm"]))
				_expect(errs, _no_jump(d_now, d_prev, 0.2), "③ %s 쪽%d 꺼지는 틱 팔 각 차 %.3f (앞 틱 %.3f)" % [name, side, d_now, d_prev])
				var m_now := (run[off]["hand"] as Vector2).distance_to(run[off - 1]["hand"] as Vector2)
				var m_prev := (run[off - 1]["hand"] as Vector2).distance_to(run[off - 2]["hand"] as Vector2)
				_expect(errs, _no_jump(m_now, m_prev, 0.3), "③ %s 쪽%d 꺼지는 틱 손 이동 %.3f (앞 틱 %.3f)" % [name, side, m_now, m_prev])
			# ⑤ 접촉점: 핀 동안 손은 Hand 전역 점, 팔은 어깨 · Hand의 가운데
			for i in run.size():
				if not bool(run[i]["knocked"]):
					continue
				var hand_pt := run[i]["hand"] as Vector2
				_expect(errs, (run[i]["c_hand"] as Vector2).distance_to(hand_pt) <= 0.0001, "⑤ %s 쪽%d 틱 %d 손 접촉점이 Hand와 다름" % [name, side, i])
				_expect(errs, (run[i]["c_arm"] as Vector2).distance_to(((run[i]["shoulder"] as Vector2) + hand_pt) * 0.5) <= 0.0001, "⑤ %s 쪽%d 틱 %d 팔 접촉점이 가운데와 다름" % [name, side, i])
			# ⑥ 읽기 층: 핀 없는 사본과 틱마다 같은 자리
			var plain := _run_parry(_pin_opp(false, 0.0, side), atk, "open", 30)
			for i in run.size():
				var run_labels := run[i]["labels"] as Array
				var plain_labels := plain[i]["labels"] as Array
				for j in run_labels.size():
					_expect(errs, (run_labels[j] as Vector2).distance_to(plain_labels[j] as Vector2) <= 0.01, "⑥ %s 쪽%d 틱 %d 읽기 층 %d가 움직임" % [name, side, i, j])
	# ④ 걸리지 않음: 닫힌 패리 · 휩쓸기 · 스침 · 무장 해제 뒤는 핀 없는 사본과 같다
	for mode: String in ["closed", "sweep", "graze", "disarm"]:
		_expect_same_run(errs, "④ " + mode, _run_parry(_pin_opp(true, PIN_DEG, left), thrust, mode, 8), _run_parry(_pin_opp(false, 0.0, left), thrust, mode, 8))
	return _result(errs)
