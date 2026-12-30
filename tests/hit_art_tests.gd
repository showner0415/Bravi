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
const KNOCKED_STEMS: Array[String] = ["opponent_01", "opponent_02", "opponent_03", "opponent_05", "opponent_06", "opponent_07", "opponent_08", "opponent_10", "opponent_11", "opponent_12", "opponent_13", "opponent_04", "opponent_14", "opponent_15", "opponent_16", "opponent_17", "opponent_18", "opponent_19"]
## 젬마는 대기의 팔 armRest가 하나 더 있다(계획 202b v1.12) — 기본은 셋.
const ARM_ART_COUNTS := {"opponent_19": 4}
## 작업 0의 얼굴 상자(화소, 끝 포함) — 입 획이 y 206까지 넓어졌다.
const FACE_MIN := Vector2i(57, 64)
const FACE_MAX := Vector2i(168, 206)
const FEEL_PATH := "res://data/hit_feel.tres"
var _tree: SceneTree
var _made: Array[Node] = []
var _t878_only2: Array[String] = []


func list(tree: SceneTree) -> Array:
	_tree = tree
	return [
		{"id": "T860", "name": "바르톨로의 맞은 머리 · 쳐내진 팔 그림 데이터: 머리는 head와 크기 · 관절 · 단위 · 알파가 같고 바뀐 화소는 얼굴 상자 안, 팔은 열쇠 · 층 · arm_arts 밖, 다른 상대는 칸 없음", "fn": t860_hit_art_data},
		{"id": "T861", "name": "맞은 순간의 그림: 스침·유효타의 맞은 머리(코어 0.2초 뒤·예비 동작·피하기에서는 상태 머리), 열린 패리의 쳐내진 팔(닫힌 패리·휩쓸기·무장 해제에서는 없음), 칸 없는 그림은 옛 동작, 읽기 층의 자리는 그대로", "fn": t861_hit_art},
		{"id": "T876", "name": "열린 패리의 움직임 값(G06h 8481~8482): 칸을 비우면 지금 식과 비트까지 같고, 실제 데이터는 멈칫 장 · 끝 · 토막 경계 · 그림 창이 맞고, 짝이 안 맞는 칸은 서지 않음", "fn": t876_parried_motion_values},
		{"id": "T878", "name": "열린 패리의 움직임과 읽기(G06h 8485): 빈틈이 움직임보다 길고, 예비 동작의 포즈 · 라벨 · 그림 묶음은 그대로, 보이는 그림대로 새 길이 지금 길보다 예비 동작에 다가가지 않음(거꾸로 시험 · 움직임 없는 뷰 · 눈 판정 바닥 8495 · 뺀 상대 8494), 무장 해제 · 닫힌 끝은 칸을 비운 것과 같음", "fn": t878_parried_motion_reading},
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
	var want_arms: int = ARM_ART_COUNTS.get(stem, 3)
	_expect(errs, art.arm_arts.size() == want_arms, "%s arm_arts 수가 %d이 아님: %d" % [stem, want_arms, art.arm_arts.size()])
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
	view.update_view(core, t + (_feel_of(view).knocked_art_end_for(opp.art, OpponentArt.HIT_ART_MIN_W) + 0.075), 0.0)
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
	# (마) 움직임은 쳐내진 팔 그림이 있는 상대에만(8490)
	var bart_art := load(BARTOLO_ART_PATH) as OpponentArt
	var boar_art := load("res://data/opponents/boar_art.tres") as OpponentArt
	_expect(errs, real.parried_moves_for(bart_art), "(마) 실제 feel × 바르톨로 그림이 거짓")
	_expect(errs, not real.parried_moves_for(boar_art), "(마) 실제 feel × 멧돼지 그림이 참")
	_expect(errs, not blank.parried_moves_for(bart_art), "(마) 칸 비운 사본 × 바르톨로 그림이 참")
	_expect(errs, not real.parried_moves_for(null), "(마) × null이 참")
	_expect(errs, absf(real.knocked_art_end_for(boar_art, 0.25) - real.parried_return * 0.5) <= 1e-6, "(마) 멧돼지의 그림 끝 %.4f가 parried_return × 0.5가 아님" % real.knocked_art_end_for(boar_art, 0.25))
	_expect(errs, real.knocked_art_end_for(bart_art, 0.25) == real.knocked_art_end(0.25), "(마) 바르톨로의 그림 끝이 knocked_art_end(0.25)와 다름")
	# (마) 눈 판정에 걸려 뺀 상대(브루노, 8494): 건너뜀 목록이 비면 다시 선다
	var bruno_art := (load("res://data/opponents/opponent_02.tres") as OpponentData).art
	_expect(errs, not real.parried_moves_for(bruno_art), "(마) 실제 feel × 브루노 그림이 참")
	_expect(errs, absf(real.knocked_art_end_for(bruno_art, 0.25) - real.parried_return * 0.5) <= 1e-6, "(마) 브루노의 그림 끝 %.4f가 parried_return × 0.5가 아님" % real.knocked_art_end_for(bruno_art, 0.25))
	var no_skip := real.duplicate() as HitFeelData
	no_skip.parried_skip_arts = [] as Array[String]
	_expect(errs, no_skip.parried_moves_for(bruno_art), "(마) 건너뜀 목록을 비운 사본 × 브루노 그림이 거짓")
	return _result(errs)


## 공격 모음: attacks · 버릇의 반응 · 단의 공격과 그들의 chain · variants(feel_shots `_g_all`의 꼴).
func _attack_pool(opp: OpponentData) -> Array[AttackData]:
	var out: Array[AttackData] = []
	for root in _pool_roots(opp):
		_collect_attack(root, out)
	return out


func _pool_roots(opp: OpponentData) -> Array[AttackData]:
	var roots: Array[AttackData] = []
	roots.append_array(opp.attacks)
	for habit in opp.habits:
		if habit.response != null:
			roots.append(habit.response)
	for tier in opp.tiers:
		roots.append_array(tier.attacks)
	return roots


## 회수가 화면에 서는 뿌리: 뽑힌 변주가 pattern_root가 되므로 variants도 재귀로 센다(8492).
func _attack_roots(opp: OpponentData) -> Array[AttackData]:
	var out: Array[AttackData] = []
	for root in _pool_roots(opp):
		_collect_variant(root, out)
	return out


func _collect_variant(atk: AttackData, out: Array[AttackData]) -> void:
	if atk == null or out.has(atk):
		return
	out.append(atk)
	for v in atk.variants:
		_collect_variant(v as AttackData, out)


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


const T878_BAND := 20.0
## 눈 판정(2026-12-29, 띠 장 n2 — 8486 통과 줄)으로 받아 준 상대의 (다) 여유 바닥(8495). 이보다 더 다가가면 다시 FAIL — 값이나 포즈를 바꾸면 다시 눈으로 본다.
const T878_EYE_FLOOR := {"opponent_03": -5.6, "opponent_10": -0.3, "opponent_11": -5.5, "opponent_18": -5.5}
const T878_SLACK := 3.0


## 문턱: 지금 길이 20° 안에 간 포즈에서만 3°까지 봐준다(8491 — 3°는 8484 기본 흔들림의 기울기와 같게 둔 임시 값).
func _t878_thr(d: float) -> float:
	return T878_BAND if d >= T878_BAND else d - T878_SLACK


## 쳐내진 팔 묶음에 박힌 칼 층(part < 0, tip.x >= 0)의 차례. 없으면 -1.
func _t878_blade_index(k: ArmArt) -> int:
	for i in k.layers.size():
		var lay := k.layers[i]
		if lay.part < 0 and lay.tip.x >= 0.0:
			return i
	return -1


func _t878_ang(p: PartArt) -> float:
	var d := (p.tip - p.joint) * p.units_per_px
	return rad_to_deg(atan2(d.y, d.x))


## 화면에서 칼이 가리키는 각을 pose.sword_deg와 같은 꼴로. 못 재면 NAN(8491).
func _t878_sword_shown(art: OpponentArt, key: StringName, lean: float, arm: float, pose_sword: float) -> float:
	if art == null or art.sword == null or art.sword.tip.x < 0.0:
		return NAN
	if key == OpponentArmArt.ARM:
		return pose_sword
	if art.arm_knocked == null or key != art.arm_knocked.key:
		return NAN
	var li := _t878_blade_index(art.arm_knocked)
	if li < 0:
		return NAN
	return lean + arm + art.arm_knocked.rotation_deg + _t878_ang(art.arm_knocked.layers[li]) - _t878_ang(art.sword)


## 패리당한 회수의 서는 포즈(뿌리와 패턴의 마지막 걸음) × 빈틈 길이(8492).
func _t878_pairs(opp: OpponentData) -> Array[Dictionary]:
	var out: Array[Dictionary] = []
	var roots := _attack_roots(opp)
	for i in roots.size():
		var r := roots[i]
		var rec_len := r.recovery_time + opp.parried_recovery_bonus
		if rec_len <= 0.0:
			continue
		var root_name := r.resource_name if not r.resource_name.is_empty() else "root%d" % i
		out.append({"a": r, "rec": rec_len, "label": root_name})
		if not r.chain.is_empty():
			out.append({"a": r.chain[r.chain.size() - 1] as AttackData, "rec": rec_len, "label": root_name + "/끝걸음"})
	return out


## 견줄 예비 동작 포즈 c: 공격 모음 전부의 tell · hold(칼은 보통 팔일 때만 잰다).
func _t878_tells(pool: Array[AttackData]) -> Array[Dictionary]:
	var out: Array[Dictionary] = []
	var seen := {}
	for b in pool:
		if b.tell_pose == null:
			continue
		var kinds: Array[String] = ["tell", "hold"]
		var poses: Array[PoseData] = [b.tell_pose, OpponentMotion.hold_of(b)]
		for j in 2:
			var p := poses[j]
			var sw := p.sword_deg if (p.arm_art == OpponentArmArt.ARM or p.arm_art == &"") else NAN
			var arm := p.lean_deg + p.arm_deg
			var key := "%.4f|%.4f" % [arm, sw]
			if seen.has(key):
				continue
			seen[key] = true
			out.append({"kind": kinds[j], "arm": arm, "sw": sw, "atk": b})
	return out


## 한 길(feel)의 회수 칸 — 1/60초마다 화면 팔 각 · 보이는 칼 각 · 쳐내진 칸인가 · 시각.
func _t878_cells(art: OpponentArt, f: HitFeelData, pb: PoseData, strength: float, atk: AttackData, rec_len: float, lefty: bool) -> Dictionary:
	var arms: Array[float] = []
	var swords: Array[float] = []
	var knocked: Array[bool] = []
	var times: Array[float] = []
	var steps := int(minf(rec_len, 1.0) * 60.0)
	for i in steps + 1:
		var t := float(i) / 60.0
		var base := OpponentMotion.recover_pose(atk, t / rec_len)
		var w := f.parried_weight(t)
		var ex := f.parried_extra(t, DT.Direction.LEFT, strength)
		var lean := base.lean_deg + pb.lean_deg * w + ex.lean_deg
		var arm := base.arm_deg + pb.arm_deg * w + ex.arm_deg
		var sword := base.sword_deg + pb.sword_deg * w + ex.sword_deg
		var kn := art != null and art.arm_knocked != null and w >= OpponentArt.HIT_ART_MIN_W
		var key: StringName = art.arm_knocked.key if kn else base.arm_art
		arms.append(lean + arm)
		swords.append(_t878_sword_shown(art, key, lean, arm, sword) if lefty else NAN)
		knocked.append(kn)
		times.append(t)
	return {"arm": arms, "sw": swords, "kn": knocked, "t": times}


## mode 0 보통 칸의 팔 거리 · 1 쳐내진 칸의 D(팔 · 칼 가운데 큰 쪽) · 2 쳐내진 칸의 팔 거리 · 3 모든 칸의 팔 거리. 가장 가까운 칸의 거리와 차례.
func _t878_min_d(cells: Dictionary, c: Dictionary, mode: int) -> Dictionary:
	var best := INF
	var at := -1
	var arms: Array = cells["arm"]
	var sws: Array = cells["sw"]
	var kns: Array = cells["kn"]
	var c_arm: float = c["arm"]
	var c_sw: float = c["sw"]
	for i in arms.size():
		var kn: bool = kns[i]
		if (mode == 0 and kn) or ((mode == 1 or mode == 2) and not kn):
			continue
		var d := absf(float(arms[i]) - c_arm)
		if mode == 1 and not is_nan(c_sw) and not is_nan(float(sws[i])):
			d = maxf(d, absf(wrapf(float(sws[i]) - c_sw, -180.0, 180.0)))
		if d < best:
			best = d
			at = i
	return {"d": best, "i": at}


func _t878_scan(opp: OpponentData, feel: HitFeelData, blank: HitFeelData, art: OpponentArt) -> Dictionary:
	var strength := 1.0
	if opp.art != null:
		strength = float(feel.scale_by_art.get(opp.art.resource_path.get_file(), 1.0))
	var pb := feel.parried_pose(DT.Direction.LEFT, strength)
	var lefty := opp.sword_side == DT.Direction.LEFT
	var tells := _t878_tells(_attack_pool(opp))
	var dir_sign := signf(pb.lean_deg + pb.arm_deg)
	var worst := {"margin": INF}
	var only2 := {"gap": INF}
	for p in _t878_pairs(opp):
		var atk := p["a"] as AttackData
		var rec: float = p["rec"]
		var old_cells := _t878_cells(art, blank, pb, strength, atk, rec, lefty)
		var new_cells := _t878_cells(art, feel, pb, strength, atk, rec, lefty)
		var old_arms: Array = old_cells["arm"]
		var new_arms: Array = new_cells["arm"]
		var new_times: Array = new_cells["t"]
		var band_lo := float(old_arms.min()) - 1.0
		var band_hi := float(old_arms.max()) + 1.0
		for c in tells:
			var o_arm := _t878_min_d(old_cells, c, 0)
			var o_as := _t878_min_d(old_cells, c, 1)
			var n_arm := _t878_min_d(new_cells, c, 0)
			var n_as := _t878_min_d(new_cells, c, 1)
			var m_arm := float(n_arm["d"]) - _t878_thr(float(o_arm["d"]))
			var m_as := float(n_as["d"]) - _t878_thr(float(o_as["d"]))
			var margin := minf(m_arm, m_as)
			if margin < float(worst["margin"]):
				var use_as := m_as < m_arm
				var which: Dictionary = n_as if use_as else n_arm
				var ti: int = which["i"]
				var side := "-"
				if ti >= 0:
					var angle := float(new_arms[ti])
					if angle >= band_lo and angle <= band_hi:
						side = "띠 안"
					elif (angle > band_hi) == (dir_sign > 0.0):
						side = "쳐내진 쪽 바깥"
					else:
						side = "쉬는 쪽 바깥"
				worst = {"margin": margin, "pair": p["label"], "ckind": c["kind"], "cell": "쳐내진" if use_as else "보통",
						"do": float(o_as["d"]) if use_as else float(o_arm["d"]), "dn": float(which["d"]),
						"t": float(new_times[ti]) if ti >= 0 else -1.0, "side": side, "a": atk, "rec": rec, "c_atk": c["atk"]}
			var n_ak := _t878_min_d(new_cells, c, 2)
			var o_all := _t878_min_d(old_cells, c, 3)
			var gap := float(n_ak["d"]) - _t878_thr(float(o_all["d"]))
			if gap < 0.0 and gap < float(only2["gap"]):
				only2 = {"gap": gap, "pair": p["label"], "ckind": c["kind"], "dn": float(n_ak["d"]), "do": float(o_all["d"]), "a": atk, "rec": rec, "c_atk": c["atk"]}
	var errs: Array[String] = []
	if float(worst["margin"]) < 0.0:
		errs.append("(다) %s 가장 나쁜 짝 %s · c=%s · %s칸: 새 길 %.1f° < 문턱 %.1f° (지금 길 %.1f°, t=%.3f, %s)" % [
				String(opp.display_name), worst["pair"], worst["ckind"], worst["cell"], worst["dn"], _t878_thr(float(worst["do"])), worst["do"], worst["t"], worst["side"]])
	return {"errs": errs, "worst": worst, "only2": only2}


## (다) 한 상대: 움직임의 갈림은 실제 그림(opp.art)으로, 칸 종류와 보이는 칼은 견주는 그림(art)으로 센다(8491). INFO는 상대마다 한 줄.
func _t878_reading(opp: OpponentData, feel: HitFeelData, blank: HitFeelData, art: OpponentArt, quiet := false) -> Array[String]:
	var errs: Array[String] = []
	var stem := opp.resource_path.get_file().get_basename()
	if not feel.parried_moves_for(opp.art):
		if not quiet:
			var why := "쳐내진 팔 그림 없음"
			if opp.art != null and feel.parried_skip_arts.has(opp.art.resource_path.get_file()):
				why = "눈 판정에 걸려 뺌 8494"
			print("  INFO T878 %s 움직임 없음 (%s)" % [stem, why])
		return errs
	var res := _t878_scan(opp, feel, blank, art)
	for e in res["errs"]:
		errs.append(String(e))
	var w: Dictionary = res["worst"]
	var o2: Dictionary = res["only2"]
	# 눈 판정으로 받아 준 상대는 실제 그림으로 잴 때만 바닥까지 여유를 둔다(8495).
	var eye_note := ""
	if art == opp.art and T878_EYE_FLOOR.has(stem) and not errs.is_empty():
		var floor_deg := float(T878_EYE_FLOOR[stem])
		if float(w["margin"]) >= floor_deg:
			errs.clear()
			eye_note = " · 눈 판정 통과(8495, 바닥 %.1f°)" % floor_deg
		else:
			for i in errs.size():
				errs[i] += " — 눈 판정의 바닥 %.1f°보다 더 다가감" % floor_deg
	var is_only2 := errs.is_empty() and float(o2["gap"]) < 0.0
	if is_only2 and not quiet:
		_t878_only2.append(String(opp.display_name))
	if not quiet:
		var tail := "아니오"
		if is_only2:
			tail = "예 (%s · c=%s · 쳐내진 칸의 팔 %.1f° < 문턱 %.1f°)" % [o2["pair"], o2["ckind"], o2["dn"], _t878_thr(float(o2["do"]))]
		if is_inf(float(w["margin"])):
			print("  INFO T878 %s 서는 회수 없음 · (2)로만 통과: %s" % [stem, tail])
		else:
			print("  INFO T878 %s 가장 빠듯한 짝 %s · c=%s · %s칸 · 지금 %.1f° 새 %.1f° 여유 %.1f° · t=%.3f · %s · (2)로만 통과: %s%s" % [
					stem, w["pair"], w["ckind"], w["cell"], w["do"], w["dn"], w["margin"], w["t"], w["side"], tail, eye_note])
	return errs


## 새 feel 사본: 튕김만 남기고(흔들림 비움) 팔 튕김을 arm_deg로 놓는다. 원본은 안 고친다.
func _t878_kicked(src: HitFeelData, arm_deg: float) -> HitFeelData:
	var f := src.duplicate() as HitFeelData
	f.parried_sway = null
	var k := PoseData.new()
	k.arm_deg = arm_deg
	f.parried_kick = k
	return f


## 그림 사본: 쳐내진 팔의 묶음 각을 바꾸고(칼 층의 tip을 지울 수도 있다). 원본 리소스는 안 고친다 — 층 배열도 따로 가른다.
func _t878_art_copy(src: OpponentArt, rotation: float, drop_tip: bool) -> OpponentArt:
	var a2 := src.duplicate() as OpponentArt
	var k2 := src.arm_knocked.duplicate() as ArmArt
	var ls: Array[ArmLayer] = []
	for l in src.arm_knocked.layers:
		ls.append(l)
	var li := _t878_blade_index(src.arm_knocked)
	var l2 := ls[li].duplicate() as ArmLayer
	if drop_tip:
		l2.tip = Vector2(-1, -1)
	ls[li] = l2
	k2.layers = ls
	k2.rotation_deg = rotation
	a2.arm_knocked = k2
	return a2


## (사) 거꾸로: 예비 동작을 겨눈 튕김 · 그림은 두 갈래 모두에서 FAIL해야 한다(8491 · 8493).
func _t878_reverse(errs: Array[String], real: HitFeelData, blank: HitFeelData) -> void:
	# (사1) 칸을 비운 사본은 열여덟 모두 errs 0
	for path in _opponent_paths():
		var o1 := load(path) as OpponentData
		_expect(errs, _t878_reading(o1, blank, blank, o1.art, true).is_empty(), "(사1) 칸을 비운 사본인데 %s가 FAIL" % path.get_file())
	var bartolo := load(OPPONENT_PATH) as OpponentData
	var art: OpponentArt = bartolo.art
	if real.parried_kick == null or real.parried_kick_time <= 0.0 or real.parried_hold <= 0.0 or art.arm_knocked == null or _t878_blade_index(art.arm_knocked) < 0:
		_expect(errs, false, "(사) 전제: 실제 feel에 튕김이 차 있고 바르톨로 쳐내진 팔에 칼 층이 있어야 함")
		return
	var rot0 := art.arm_knocked.rotation_deg
	var li := _t878_blade_index(art.arm_knocked)
	var tip0 := art.arm_knocked.layers[li].tip
	var strength := float(real.scale_by_art.get(art.resource_path.get_file(), 1.0))
	var pb := real.parried_pose(DT.Direction.LEFT, strength)
	var tells := _t878_tells(_attack_pool(bartolo))
	var kick_i := roundi(real.parried_kick_time * 60.0)
	var t_k := float(kick_i) / 60.0
	var w_k := real.parried_weight(t_k)
	var pick := {}
	for p in _t878_pairs(bartolo):
		var atk := p["a"] as AttackData
		var rec: float = p["rec"]
		if int(minf(rec, 1.0) * 60.0) < kick_i:
			continue
		var base := OpponentMotion.recover_pose(atk, t_k / rec)
		var old_cells := _t878_cells(art, blank, pb, strength, atk, rec, true)
		for c in tells:
			if is_nan(float(c["sw"])):
				continue
			if float(_t878_min_d(old_cells, c, 3)["d"]) < T878_BAND:
				continue
			var need := float(c["arm"]) - (base.lean_deg + base.arm_deg + (pb.lean_deg + pb.arm_deg) * w_k)
			if absf(need) <= T878_BAND + 1.0:
				continue
			pick = {"a": atk, "rec": rec, "c": c, "need": need, "label": p["label"]}
			break
		if not pick.is_empty():
			break
	if pick.is_empty():
		_expect(errs, false, "(사) 시험 버그: 지금 길이 20° 밖이고 튕김으로 닿을 짝이 없음")
		return
	var pa := pick["a"] as AttackData
	var prec: float = pick["rec"]
	var pc: Dictionary = pick["c"]
	var need_arm: float = pick["need"]
	var probe := _t878_kicked(real, 1.0)
	var unit := probe.parried_extra(t_k, DT.Direction.LEFT, strength).arm_deg
	_expect(errs, unit > 0.2, "(사) 시험 버그: 튕김의 팔 계수 %.3f가 너무 작음" % unit)
	if unit <= 0.2:
		return
	var kicked := _t878_kicked(real, need_arm / unit)
	var rot_aim := float(pc["sw"]) - float(pc["arm"]) - _t878_ang(art.arm_knocked.layers[li]) + _t878_ang(art.sword)
	var tag := "%s · c=%s(팔 %.1f° 칼 %.1f°) · 필요한 튕김 %.1f°" % [pick["label"], pc["kind"], pc["arm"], pc["sw"], need_arm]
	# (사2) 겨눈 튕김 + 겨눈 그림
	var e2 := _t878_reading(bartolo, kicked, blank, _t878_art_copy(art, rot_aim, false), true)
	_expect(errs, e2.size() >= 1, "(사2) 예비 동작을 겨눈 튕김 · 그림이 통과함")
	print("  INFO T878 (사2) %s · errs %d" % [tag, e2.size()])
	# (사3) 쳐내진 그림 없음 → 모든 칸이 보통 칸
	var no_knock := art.duplicate() as OpponentArt
	no_knock.arm_knocked = null
	var e3 := _t878_reading(bartolo, kicked, blank, no_knock, true)
	_expect(errs, e3.size() >= 1, "(사3) 쳐내진 그림이 없는데 통과함")
	print("  INFO T878 (사3) errs %d" % e3.size())
	# (사4) 칼 층의 tip을 지워 칼을 못 잼 → 팔 거리만으로 잡는다
	var e4 := _t878_reading(bartolo, kicked, blank, _t878_art_copy(art, rot_aim, true), true)
	_expect(errs, e4.size() >= 1, "(사4) 칼을 못 재는 그림이 통과함")
	print("  INFO T878 (사4) errs %d" % e4.size())
	# (사5) 경계: 팔 차가 c까지 18° 남게(모자라는 쪽 — 올라가는 길에 c를 지나지 않게)
	var under := need_arm - signf(need_arm) * 18.0
	var kicked18 := _t878_kicked(real, under / unit)
	var dn := float(_t878_min_d(_t878_cells(no_knock, kicked18, pb, strength, pa, prec, true), pc, 0)["d"])
	_expect(errs, dn >= 17.0 and dn < T878_BAND, "(사5) 시험 버그: 새 길의 팔 거리 %.2f°가 17~20°가 아님" % dn)
	var e5 := _t878_reading(bartolo, kicked18, blank, no_knock, true)
	_expect(errs, e5.size() >= 1, "(사5) 팔 차 18°(옛 문턱이면 통과했을 자리)가 통과함")
	print("  INFO T878 (사5) 새 길 팔 거리 %.2f° · errs %d" % [dn, e5.size()])
	# (사6) 눈 판정의 바닥이 구멍이 아님: 03 로렌초의 실제 그림 × 실제 여유보다 3° 더 다가가는 튕김은 FAIL
	var lor := load("res://data/opponents/opponent_03.tres") as OpponentData
	var lor_res := _t878_scan(lor, real, blank, lor.art)
	var lor_margin := float((lor_res["worst"] as Dictionary)["margin"])
	var lor_floor := float(T878_EYE_FLOOR["opponent_03"])
	if not (lor_margin < 0.0 and lor_margin >= lor_floor) or real.parried_kick == null:
		_expect(errs, false, "(사6) 전제: 03의 실제 여유 %.1f°가 0보다 작고 바닥 %.1f° 이상이어야 함" % [lor_margin, lor_floor])
	else:
		# _t878_kicked는 기울기 · 흔들림을 비워 오히려 멀어진다 — 실제 값의 사본에 팔 튕김만 3° 더한다
		var lor_kicked := real.duplicate() as HitFeelData
		var lor_kick := real.parried_kick.duplicate() as PoseData
		lor_kick.arm_deg += 3.0
		lor_kicked.parried_kick = lor_kick
		var e6 := _t878_reading(lor, lor_kicked, blank, lor.art, true)
		var m6 := float((_t878_scan(lor, lor_kicked, blank, lor.art)["worst"] as Dictionary)["margin"])
		_expect(errs, e6.size() >= 1, "(사6) 바닥보다 더 다가간 튕김이 통과함(여유 %.1f°)" % m6)
		print("  INFO T878 (사6) 여유 %.1f° · errs %d" % [m6, e6.size()])
	# 원본 그림은 그대로
	_expect(errs, art.arm_knocked.rotation_deg == rot0 and art.arm_knocked.layers[li].tip == tip0 and art.arm_knocked != null, "(사) 원본 쳐내진 팔 그림이 시험에 고쳐짐")


## (아) 움직임 없는 상대(멧돼지 · 브루노 8494): 실제 feel도 칸을 비운 사본과 같다(8490).
func _t878_boar_view(errs: Array[String], real: HitFeelData, blank: HitFeelData, weapon: WeaponData) -> void:
	for opath in ["res://data/opponents/opponent_09.tres", "res://data/opponents/opponent_02.tres"]:
		var still := load(opath) as OpponentData
		var atk := _thrust_of(still)
		if atk == null:
			atk = still.attacks[0]
		var ev := _parry({"attack": atk})
		for dt in [0.0, 0.10, 0.30, 0.59]:
			_expect(errs, _angles_close(_angles_after(still, weapon, real, ev.duplicate(), dt, false, false), _angles_after(still, weapon, blank, ev.duplicate(), dt, false, false)),
					"(아) %s 뷰 dt = %.2f의 포즈가 칸을 비운 사본과 0.02° 안이 아님" % [String(still.display_name), dt])


func t878_parried_motion_reading() -> String:
	var errs: Array[String] = []
	var real := load(FEEL_PATH) as HitFeelData
	var blank := _blank_feel(real)
	var weapon: WeaponData = load(WEAPON_PATH)
	var paths := _opponent_paths()
	# (가) 열여덟: 가장 짧은 빈틈이 움직임의 끝 + 0.15초 이상(recovery_time이 0인 공격도 센다 — 빈틈은 parried_recovery_bonus만큼은 열린다)
	# (다) 열여덟 × 화면에 서는 회수: 보이는 그림대로 새 길이 지금 길보다 예비 동작에 다가가지 않는다(8491 · 8492)
	_t878_only2.clear()
	for path in paths:
		var opp := load(path) as OpponentData
		var pool := _attack_pool(opp)
		var stem := path.get_file().get_basename()
		var shortest := INF
		for a in pool:
			shortest = minf(shortest, a.recovery_time + opp.parried_recovery_bonus)
		_expect(errs, shortest >= real.parried_end() + 0.15, "(가) %s의 가장 짧은 빈틈 %.3f가 끝 %.3f + 0.15보다 짧음" % [stem, shortest, real.parried_end()])
		print("  INFO T878 %s 가장 짧은 빈틈 %.3f초 (움직임의 끝 %.3f)" % [stem, shortest, real.parried_end()])
		errs.append_array(_t878_reading(opp, real, blank, opp.art))
	print("  INFO T878 (2)로만 통과: %s · %d" % [", ".join(PackedStringArray(_t878_only2)), _t878_only2.size()])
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
	_t878_reverse(errs, real, blank)
	_t878_boar_view(errs, real, blank, weapon)
	return _result(errs)
