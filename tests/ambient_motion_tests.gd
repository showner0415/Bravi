extends RefCounted
## T862 · T865(G08 C1 몫): 움직임의 문 · 설정 갈래 · 설정 화면의 줄 · 데이터 상한. 손님의 몸짓(T863 · T864 · T865 [데이터])은 C2가 더한다.
## 시험 설정 파일은 TEST_PATH만 쓰고 끝에 지운다. force_unlocked · data_path · 자동 로드의 motion_on은 cleanup에서 되돌린다.

const SettingsScript := preload("res://scripts/settings.gd")
const Store := preload("res://scripts/save_store.gd")
const Session := preload("res://scripts/game_session.gd")
const Ui := preload("res://scripts/day_ui.gd")

const PIPPO_PATH := "res://data/commissions/chains/carnival_1.tres"
const PAIR_PATH := "res://data/commissions/variants/pair_hatter.tres"
const NEW_FILES := [
	"res://scripts/ui/ambient_motion.gd", "res://scripts/ui/client_motion.gd",
	"res://scripts/ui/motion_setting_row.gd", "res://scenes/ui/client_breath.gdshader",
	"res://scripts/ui/room_motion.gd", "res://scenes/ui/room_light.gdshader",
]
const BANNED := ["TIME", "get_ticks", "create_tween", "set_loops", "Particles", "core.time"]
const STEP := 1.0 / 60.0
const BLINK_DIR := "res://assets/art/clients/blink/"
## 감은 눈 장에서 원 그림과 달라도 되는 상자(x, y, 너비, 높이). 새 장은 C1의 allow 상자 합으로 줄을 더한다.
const BLINK_BOXES := {
	"adele.png": Rect2i(160, 261, 99, 18),
	"adele_notary.png": Rect2i(160, 261, 99, 18),
	"anselmo.png": Rect2i(178, 262, 93, 18),
	"bartolo.png": Rect2i(175, 96, 102, 34),
	"bruno.png": Rect2i(176, 215, 97, 19),
	"cataldo.png": Rect2i(174, 190, 100, 23),
	"clara.png": Rect2i(161, 221, 127, 22),
	"concetta.png": Rect2i(167, 243, 108, 22),
	"dock_porter.png": Rect2i(173, 142, 105, 22),
	"domenico.png": Rect2i(173, 234, 104, 22),
	"emilio.png": Rect2i(158, 222, 133, 23),
	"ferruccio.png": Rect2i(180, 222, 85, 19),
	"giovanna.png": Rect2i(151, 224, 115, 22),
	"guglielmo.png": Rect2i(170, 196, 111, 21),
	"ines.png": Rect2i(159, 221, 132, 32),
	"lamberto.png": Rect2i(173, 166, 103, 22),
	"leandro.png": Rect2i(168, 232, 114, 22),
	"lucia.png": Rect2i(166, 186, 119, 29),
	"matteo.png": Rect2i(175, 223, 94, 20),
	"modesto.png": Rect2i(152, 251, 98, 33),
	"nella.png": Rect2i(199, 227, 120, 22),
	"nofri.png": Rect2i(170, 257, 87, 29),
	"orsola.png": Rect2i(165, 212, 119, 20),
	"ottavia.png": Rect2i(172, 173, 105, 26),
	"pasqua.png": Rect2i(171, 232, 108, 20),
	"pippo.png": Rect2i(192, 247, 94, 16),
	"prudenza.png": Rect2i(160, 218, 88, 21),
	"ricciarda.png": Rect2i(173, 250, 105, 24),
	"sandro.png": Rect2i(190, 196, 102, 21),
	"silvio.png": Rect2i(176, 213, 100, 20),
}

const TEST_PATH := "user://bravi_test_settings_G08.json"

const PlainOpp := preload("res://tests/plain_opponent.gd")
const BreathM := preload("res://tests/breath_measure.gd")
const DUEL_SCENE_PATH := "res://scenes/duel/duel.tscn"
## G13 7486 T874의 주인 표(이름, 종류). 소스 훑기의 두 집합도 같은 표다.
const T874_OWNERS := [
	["카운터 손님", "client"], ["짝", "client"], ["정산 손님", "client"],
	["방(카운터)", "room"], ["방(정산)", "room"],
	["상대", "foe"], ["무대 층", "air"], ["물체", "props"],
]
const T874_ON_FILES := [
	"res://scripts/ui/client_motion.gd", "res://scripts/ui/room_motion.gd",
	"res://scripts/duel/stage_motion.gd", "res://scripts/duel/stage_props.gd",
	"res://scripts/duel/opponent_idle.gd", "res://scripts/duel/opponent_view.gd",
]
const T874_ATTACH_FILES := [
	"res://scripts/commission/counter.gd", "res://scripts/economy/settlement.gd",
	"res://scripts/day_ui.gd", "res://scripts/duel/duel_scene.gd",
]
const T874_ATTACH_WORDS := ["ClientMotion.attach", "RoomMotion.attach", "StageMotion.attach", "StageProps.attach", "OpponentIdle.for_duel"]

var _tree: SceneTree
var _made: Array[Node] = []
var _seen: Array[String] = []


func list(tree: SceneTree) -> Array:
	_tree = tree
	return [
		{"id": "T862", "name": "움직임의 문 · 설정: 잠김 · 멈춤 · 열림, detach_for_run, 설정 화면의 줄 · 눌림 · 신호, 탭이 안 넘침", "fn": t862_gate_setting_row},
		{"id": "T863", "name": "닫힌 문: f(0) = 0 · 잠김 · 멈춤에서 손님 노드 · 재질 · 자리가 그대로, 새 파일에 내장 시계 글자 0", "fn": t863_closed_door},
		{"id": "T864", "name": "열린 문의 손님: 자리 고정 · 서기 · 숨 · 까딱임 · 도는 트윈 0 · 꺼짐과 켜짐 · 짝은 숨만", "fn": t864_open_client},
		{"id": "T865", "name": "움직임 데이터 상한 · 설정 갈래: 처음 값 · 모르는 칸 남김 · 바꿀 때만 적힘 · 데이터가 없으면 안 붙음", "fn": t865_limits_settings},
		{"id": "T866", "name": "깜빡임: 감은 눈 장이 원 그림과 알파 같고 바뀐 곳이 눈 상자 안 · 데이터 상한 · 정해진 차례 · 꺼짐 · 짝은 장이 있을 때만 · 장 없는 손님은 안 깜빡임 · 잠김에서 안 찾음", "fn": t866_blink},
		{"id": "T875", "name": "정산의 손님: 잠김 · 멈춤에서 안 붙음 · 열린 문에서 숨 · 깜빡임만, 자리 · 각 그대로", "fn": t875_settlement_client},
		{"id": "T867", "name": "방의 빛과 먼지: 잠김 · 멈춤에서 안 붙음 · 층의 차례 · 재질 · 파형 f(0) = 0 · 꺼짐과 켜짐 · 데이터 상한 · 데이터 없음", "fn": t867_room_light},
		{"id": "T874", "name": "움직임 칸 하나가 모든 주인을 함께 멈춤: 카운터 손님 · 짝 · 방, 정산 손님 · 방, 상대 · 무대 층 · 물체, 소스의 주인 표", "fn": t874_all_owners_stop},
	]


func cleanup() -> void:
	AmbientMotion.force_unlocked = false
	AmbientMotion.data_path = AmbientMotion.DATA_PATH
	for node in _made:
		if is_instance_valid(node):
			node.free()
	_made.clear()
	Store.erase(TEST_PATH)
	if _tree != null:
		var autoload := _tree.root.get_node_or_null(^"Settings")
		if autoload != null and autoload.has_method("detach_for_run"):
			autoload.call("detach_for_run")
	_tree = null


func _expect(errs: Array[String], cond: bool, msg: String) -> void:
	if not cond:
		errs.append(msg)


func _result(errs: Array[String]) -> String:
	return "OK" if errs.is_empty() else " / ".join(errs)


func _make() -> Node:
	var settings: Node = SettingsScript.new()
	settings.path = TEST_PATH
	_tree.root.add_child(settings)
	_made.append(settings)
	return settings


func _on_changed(section: StringName, key: StringName) -> void:
	_seen.append("%s:%s" % [section, key])


## 코드로 만든 컨테이너는 한 프레임 안에 자리를 잡지 않는다: 위에서부터 한 번 앉힌다.
func _layout_now(node: Node) -> void:
	if node is Container:
		node.notification(Container.NOTIFICATION_SORT_CHILDREN)
	for child in node.get_children():
		_layout_now(child)


func _open_screen(s: Node) -> SettingsScreen:
	var parent := Control.new()
	parent.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	_tree.root.add_child(parent)
	_made.append(parent)
	var screen := SettingsScreen.open(parent, s)
	_layout_now(screen)
	return screen


func _btn(screen: Node, node_name: String) -> Button:
	return screen.find_child(node_name, true, false) as Button


func _free_made() -> void:
	for node in _made:
		if is_instance_valid(node):
			node.free()
	_made.clear()


func t862_gate_setting_row() -> String:
	var errs: Array[String] = []
	Store.erase(TEST_PATH)
	_check_gate(errs)
	_free_made()
	_check_detach(errs)
	_free_made()
	_check_row(errs)
	_free_made()
	Store.erase(TEST_PATH)
	return _result(errs)


func _check_gate(errs: Array[String]) -> void:
	_expect(errs, not AmbientMotion.is_open(null), "[문] 설정이 null인데 열림")
	var s := _make()
	_expect(errs, bool(s.window_locked) and not AmbientMotion.is_open(s), "[문] 헤드리스(잠김)에서 열림")
	s.window_locked = false
	s.motion_on = false
	_expect(errs, not AmbientMotion.is_open(s), "[문] 풀림 + 멈춤에서 열림")
	s.motion_on = true
	_expect(errs, AmbientMotion.is_open(s), "[문] 풀림 + 켬에서 안 열림")
	s.window_locked = true
	AmbientMotion.force_unlocked = true
	_expect(errs, AmbientMotion.is_open(s), "[문] 잠김 + force_unlocked + 켬에서 안 열림")
	s.motion_on = false
	_expect(errs, not AmbientMotion.is_open(s), "[문] 잠김 + force_unlocked + 멈춤에서 열림")
	AmbientMotion.force_unlocked = false
	_expect(errs, not AmbientMotion.on(), "[문] 러너의 자동 로드로 on()이 참")


func _check_detach(errs: Array[String]) -> void:
	var s := _make()
	s.motion_on = false
	s.detach_for_run()
	_expect(errs, bool(s.motion_on), "[설정] detach_for_run 뒤 motion_on이 거짓")


func _check_row(errs: Array[String]) -> void:
	Store.erase(TEST_PATH)
	var s := _make()
	var screen := _open_screen(s)
	_btn(screen, "TabReading").pressed.emit()
	_layout_now(screen)
	var on_btn := _btn(screen, "MotionOn")
	var off_btn := _btn(screen, "MotionOff")
	_expect(errs, on_btn != null and off_btn != null, "[화면] MotionOn · MotionOff가 읽기 탭에 없음")
	if on_btn == null or off_btn == null:
		return
	_expect(errs, on_btn.button_pressed and not off_btn.button_pressed, "[화면] 처음 눌림이 값(켬)과 다름")
	_expect(errs, _bottom_fits(screen), "[넘침] 읽기 탭의 바닥이 590 − 16을 넘음")
	_seen.clear()
	s.changed.connect(_on_changed)
	off_btn.pressed.emit()
	_expect(errs, not bool(s.motion_on), "[화면] MotionOff를 눌러도 motion_on이 거짓이 아님")
	_expect(errs, _seen == ["motion:on"], "[화면] 신호가 motion:on 한 번이 아님: %s" % str(_seen))
	_expect(errs, off_btn.button_pressed and not on_btn.button_pressed, "[화면] 누른 뒤 눌림이 따라오지 않음")
	s.changed.disconnect(_on_changed)


## 잠긴 실행에서 TabBody의 보이는 마지막 자식 바닥 + 둘째 크기 줄(54) + 알림 한 줄(36) <= 590 − 16.
func _bottom_fits(screen: Node) -> bool:
	var body := screen.find_child("TabBody", true, false) as Control
	if body == null:
		return false
	var bottom := 0.0
	for child in body.get_children():
		if child is Control and (child as Control).visible:
			bottom = maxf(bottom, (child as Control).global_position.y + (child as Control).size.y)
	return bottom + 54.0 + 36.0 <= 590.0 - 16.0


func _settings_node() -> Node:
	return _tree.root.get_node_or_null(^"Settings")


func _counter(path: String) -> Node:
	var data := DayData.new()
	var commissions: Array[Commission] = [load(path) as Commission]
	data.commissions = commissions
	var day := DayState.new(load(Session.ECONOMY_PATH), data, load(Session.CATALOG_PATH), null, load(Session.REPUTATION_PATH))
	var counter: Node = (load(Session.COUNTER_PATH) as PackedScene).instantiate()
	counter.set("day", day)
	_tree.root.add_child(counter)
	_made.append(counter)
	return counter


## 문이 닫힌 손님 하나가 Ui.make_client만 한 것과 같은가.
func _check_untouched(errs: Array[String], who: Node, commission: Commission, label: String) -> void:
	var base := Ui.make_client(commission.client_name, commission.client_portrait)
	var portrait := who.get_node_or_null(^"Portrait") as TextureRect
	_expect(errs, who.get_child_count() == base.get_child_count(), "[닫힘] %s 자식 수 %d (기대 %d)" % [label, who.get_child_count(), base.get_child_count()])
	_expect(errs, who.get_node_or_null(^"Motion") == null, "[닫힘] %s에 Motion이 붙음" % label)
	if portrait != null:
		_expect(errs, portrait.material == null, "[닫힘] %s의 Portrait.material이 null이 아님" % label)
		_expect(errs, portrait.position == Ui.CLIENT_ART_RECT.position and is_zero_approx(portrait.rotation), "[닫힘] %s의 Portrait 자리가 달라짐" % label)
		_expect(errs, ClientMotion.attach(who as Control, &"client") == null, "[닫힘] %s에 attach가 null이 아님" % label)
	base.free()


func _check_closed_counters(errs: Array[String], mode: String) -> void:
	for path: String in [PIPPO_PATH, PAIR_PATH]:
		var commission := load(path) as Commission
		var counter := _counter(path)
		_check_untouched(errs, counter.get_node(^"Client"), commission, "%s %s Client" % [mode, path.get_file()])
		if commission.partner != null:
			_check_untouched(errs, counter.get_node(^"Partner"), commission.partner, "%s Partner" % mode)


func t863_closed_door() -> String:
	var errs: Array[String] = []
	var d := AmbientMotion.data()
	_expect(errs, AmbientMotion.breath(0.0, 4.2) == 0.0 and AmbientMotion.bump(0.0, 0.35) == 0.0, "[파형] f(0)이 0이 아님")
	if d != null:
		_expect(errs, AmbientMotion.breath(0.0 - d.partner_delay * d.breath_period, d.breath_period) == 0.0, "[파형] 짝의 지연 숨이 t = 0에서 0이 아님")
	var settings := _settings_node()
	_expect(errs, settings != null, "[닫힘] 자동 로드 Settings가 없음")
	if settings == null:
		return _result(errs)
	_check_closed_counters(errs, "잠김")
	_free_made()
	AmbientMotion.force_unlocked = true
	settings.set("motion_on", false)
	_check_closed_counters(errs, "멈춤")
	_free_made()
	AmbientMotion.force_unlocked = false
	settings.set("motion_on", true)
	for file: String in NEW_FILES:
		var source := FileAccess.get_file_as_string(file)
		_expect(errs, source != "", "[소스] %s를 못 읽음" % file)
		for word: String in BANNED:
			_expect(errs, not source.contains(word), "[소스] %s에 %s" % [file, word])
	return _result(errs)


func _portrait_dy(portrait: Control, home_y: float) -> float:
	return portrait.position.y - home_y


func t864_open_client() -> String:
	var errs: Array[String] = []
	var d := AmbientMotion.data()
	var settings := _settings_node()
	if d == null or settings == null:
		return "움직임 데이터 또는 Settings가 없음"
	AmbientMotion.force_unlocked = true
	settings.set("motion_on", true)
	_check_open_client(errs, d, settings)
	_free_made()
	_check_open_partner(errs)
	_free_made()
	settings.set("motion_on", true)
	return _result(errs)


func _finish_slide(counter: Node) -> Control:
	for tw: Tween in _tree.get_processed_tweens():
		tw.custom_step(5.0)
	var client := counter.get_node(^"Client") as Control
	client.position = Ui.CLIENT_POS
	return client


func _check_open_client(errs: Array[String], d: AmbientMotionData, settings: Node) -> void:
	var counter := _counter(PIPPO_PATH)
	var client := _finish_slide(counter)
	var motion := client.get_node_or_null(^"Motion") as ClientMotion
	var portrait := client.get_node_or_null(^"Portrait") as TextureRect
	_expect(errs, motion != null and portrait != null, "[열림] 손님에 Motion이 안 붙음")
	if motion == null or portrait == null:
		return
	var home_y := Ui.CLIENT_ART_RECT.position.y
	var home_pivot := Vector2.ZERO
	var max_dy := 0.0
	var late_dy := 0.0
	var moved := true
	var early_rot := 0.0
	var lift_mid := 0.0
	var steps := 360
	var half := int(d.breath_period / 2.0 / STEP)
	for i in range(1, steps + 1):
		motion.advance(STEP)
		moved = moved and client.position == Ui.CLIENT_POS
		var t := i * STEP
		if t <= d.settle_time:
			max_dy = maxf(max_dy, _portrait_dy(portrait, home_y))
		elif t > d.settle_time + 0.05:
			late_dy = maxf(late_dy, absf(_portrait_dy(portrait, home_y)))
		early_rot = maxf(early_rot, absf(portrait.rotation))
		if i == half:
			lift_mid = float((portrait.material as ShaderMaterial).get_shader_parameter(&"lift"))
	_expect(errs, moved, "[열림] Client.position이 CLIENT_POS에서 벗어남")
	_expect(errs, absf(max_dy - d.settle_px) <= 0.5, "[서기] 최대 오프셋 %s (기대 %s ±0.5)" % [max_dy, d.settle_px])
	_expect(errs, late_dy < 0.001, "[서기] 끝난 뒤에도 오프셋 %s" % late_dy)
	_expect(errs, early_rot == 0.0, "[까딱임] 흐름 전에 rotation이 움직임")
	_expect(errs, lift_mid > 0.0, "[숨] 반 주기에서 lift가 0 이하")
	# 카운터의 한 번짜리 트윈(미끄러짐 등)은 원래 있다 — 끝없이 도는 것만 센다(찍기의 _settled를 막는 것, 7388).
	var endless := _tree.get_processed_tweens().filter(func(tw: Tween) -> bool: return tw.get_loops_left() == -1)
	_expect(errs, endless.is_empty(), "[트윈] 끝없이 도는 트윈이 남음 %d" % endless.size())
	_check_nod(errs, d, motion, portrait, counter)
	_check_toggle(errs, motion, portrait, home_y, home_pivot, settings)


func _check_nod(errs: Array[String], d: AmbientMotionData, motion: ClientMotion, portrait: Control, counter: Node) -> void:
	var flow := counter.get("_dialogue_flow") as TextFlow
	_expect(errs, flow != null, "[까딱임] 카운터의 _dialogue_flow가 없음")
	if flow == null:
		return
	flow.flow_started.emit(&"client", "x")
	var seen_first := false
	var seen_again := false
	var again_at := d.nod_every + d.nod_time / 2.0
	var n := int(again_at / STEP) + 2
	for i in range(1, n + 1):
		motion.advance(STEP)
		var t := i * STEP
		if t <= d.nod_time and absf(portrait.rotation) > 0.0:
			seen_first = true
		if t >= again_at - STEP and t <= again_at + STEP and absf(portrait.rotation) > 0.0:
			seen_again = true
	_expect(errs, seen_first, "[까딱임] 흐름 시작 뒤 nod_time 안에 rotation이 그대로")
	_expect(errs, seen_again, "[까딱임] nod_every 뒤 다시 까딱이지 않음")
	flow.flow_finished.emit(&"client", false)
	var quiet_from := int((d.nod_time + 0.05) / STEP)
	var quiet_to := int(2.0 * d.nod_every / STEP)
	var worst := 0.0
	for i in range(1, quiet_from + quiet_to + 1):
		motion.advance(STEP)
		if i > quiet_from:
			worst = maxf(worst, absf(portrait.rotation))
	_expect(errs, worst == 0.0, "[까딱임] 흐름이 끝난 뒤에도 새 까딱임 %s" % worst)


func _check_toggle(errs: Array[String], motion: ClientMotion, portrait: Control, home_y: float, home_pivot: Vector2, settings: Node) -> void:
	settings.set("motion_on", false)
	motion.advance(STEP)
	_expect(errs, portrait.material == null, "[꺼짐] 재질이 안 떨어짐")
	_expect(errs, portrait.position == Vector2(Ui.CLIENT_ART_RECT.position.x, home_y) and is_zero_approx(portrait.rotation) and portrait.pivot_offset == home_pivot, "[꺼짐] 쉼 자리로 안 돌아옴")
	settings.set("motion_on", true)
	motion.advance(STEP)
	_expect(errs, portrait.material != null, "[켜짐] 재질이 안 돌아옴")


func _check_open_partner(errs: Array[String]) -> void:
	var counter := _counter(PAIR_PATH)
	var partner := counter.get_node(^"Partner") as Control
	var pos := partner.position
	var sc := partner.scale
	var tint := partner.modulate
	var motion := partner.get_node_or_null(^"Motion") as ClientMotion
	_expect(errs, motion != null, "[짝] Motion이 안 붙음")
	if motion == null:
		return
	var portrait := partner.get_node(^"Portrait") as TextureRect
	var flow := counter.get("_dialogue_flow") as TextFlow
	if flow != null:
		flow.flow_started.emit(&"client", "x")
	var rot := 0.0
	for i in 240:
		motion.advance(STEP)
		rot = maxf(rot, absf(portrait.rotation))
	_expect(errs, partner.position == pos and partner.scale == sc and partner.modulate == tint, "[짝] position · scale · modulate가 달라짐")
	_expect(errs, rot == 0.0 and portrait.material != null, "[짝] 까딱임이 있거나 재질이 없음")


func t865_limits_settings() -> String:
	var errs: Array[String] = []
	Store.erase(TEST_PATH)
	_check_missing_data(errs)
	_check_limits(errs)
	_check_clean(errs)
	_free_made()
	_check_write(errs)
	_free_made()
	Store.erase(TEST_PATH)
	return _result(errs)


func _check_missing_data(errs: Array[String]) -> void:
	var settings := _settings_node()
	if settings == null:
		return
	AmbientMotion.force_unlocked = true
	settings.set("motion_on", true)
	AmbientMotion.data_path = "res://data/does_not_exist_G08.tres"
	var counter := _counter(PIPPO_PATH)
	var client := counter.get_node(^"Client")
	_expect(errs, client.get_node_or_null(^"Motion") == null, "[데이터] 데이터가 없는데 Motion이 붙음")
	_expect(errs, (client.get_node(^"Portrait") as TextureRect).material == null, "[데이터] 데이터가 없는데 재질이 붙음")
	AmbientMotion.data_path = AmbientMotion.DATA_PATH
	AmbientMotion.force_unlocked = false
	_free_made()


func _check_limits(errs: Array[String]) -> void:
	var d := AmbientMotion.data()
	_expect(errs, d != null, "[상한] data/ambient_motion.tres를 못 읽음")
	if d == null:
		return
	_expect(errs, d.breath_period >= 2.5 and d.breath_period <= 6.0, "[상한] breath_period %s" % d.breath_period)
	_expect(errs, d.breath_stretch <= 0.012, "[상한] breath_stretch %s" % d.breath_stretch)
	_expect(errs, d.breath_head_px <= 3.0, "[상한] breath_head_px %s" % d.breath_head_px)
	_expect(errs, d.breath_axis_y >= 0.80 and d.breath_axis_y <= 1.0, "[상한] breath_axis_y %s" % d.breath_axis_y)
	_expect(errs, d.breath_chest_top_y < d.breath_axis_y - 0.2, "[상한] breath_chest_top_y %s" % d.breath_chest_top_y)
	_expect(errs, d.settle_px <= 4.0, "[상한] settle_px %s" % d.settle_px)
	_expect(errs, d.nod_deg <= 1.5, "[상한] nod_deg %s" % d.nod_deg)
	_expect(errs, d.nod_every > d.nod_time, "[상한] nod_every %s <= nod_time %s" % [d.nod_every, d.nod_time])
	_expect(errs, d.partner_delay >= 0.0 and d.partner_delay <= 1.0, "[상한] partner_delay %s" % d.partner_delay)
	_expect(errs, AmbientMotion.breath(0.0, d.breath_period) == 0.0 and AmbientMotion.bump(0.0, d.settle_time) == 0.0, "[상한] 파형의 f(0)이 0이 아님")


func _check_clean(errs: Array[String]) -> void:
	for raw: Variant in [null, "켬", 3]:
		_expect(errs, SettingsScript.clean_motion(raw) == {"on": true}, "[설정] clean_motion(%s)이 처음 값이 아님" % str(raw))
	var kept: Dictionary = SettingsScript.clean_motion({"on": false, "later": 7})
	_expect(errs, kept.get("on") == false and kept.get("later") == 7, "[설정] clean_motion이 모르는 칸을 지움: %s" % str(kept))


func _check_write(errs: Array[String]) -> void:
	Store.write(TEST_PATH, {"version": 1})
	var s := _make()
	s.set_dialogue_all_at_once(true)
	s.save()
	_expect(errs, not Store.read(TEST_PATH).has("motion"), "[설정] motion을 안 바꾼 파일에 motion이 적힘")
	_free_made()
	Store.write(TEST_PATH, {"version": 1, "motion": {"on": false, "later": 7}, "future": {"x": 1}})
	var t := _make()
	_expect(errs, not bool(t.motion_on), "[설정] 읽은 파일의 on=false가 안 들어옴")
	_expect(errs, t.set_motion_on(true), "[설정] set_motion_on(true)가 바뀐 것으로 안 침")
	t.save()
	var back: Dictionary = Store.read(TEST_PATH)
	var motion: Variant = back.get("motion")
	_expect(errs, motion is Dictionary and (motion as Dictionary).get("on") == true and (motion as Dictionary).get("later") == 7, "[설정] 저장 뒤 motion이 on 참 · later 7이 아님: %s" % str(motion))
	var future: Variant = back.get("future")
	_expect(errs, future is Dictionary and (future as Dictionary).get("x") == 1, "[설정] 모르는 갈래 future가 지워짐")


func t866_blink() -> String:
	var errs: Array[String] = []
	var settings := _settings_node()
	if settings == null:
		return "Settings가 없음"
	_check_blink_art(errs)
	_check_blink_limits(errs)
	AmbientMotion.force_unlocked = true
	settings.set("motion_on", true)
	_check_blink_run(errs, settings)
	_free_made()
	_check_blink_none(errs)
	_free_made()
	AmbientMotion.force_unlocked = false
	_check_blink_locked(errs)
	_free_made()
	settings.set("motion_on", true)
	return _result(errs)


## 정산 화면(audio_tests의 _day_of · _settled 꼴). attach는 _build 때 한 번뿐이라 문을 바꾸면 화면을 다시 띄운다.
func _settlement() -> Node:
	var data := DayData.new()
	data.commissions.assign([load(PIPPO_PATH) as Commission])
	var day := DayState.new(EconomyRules.new(), data, null, null, null)
	day.accept()
	var record := DuelRecord.new()
	record.ended = true
	record.end_reason = DuelTypes.EndReason.OPPONENT_HIT
	record.elapsed = 40.0
	day.finish_duel(record)
	var screen: Node = (load(Session.SETTLEMENT_PATH) as PackedScene).instantiate()
	screen.set("day", day)
	_tree.root.add_child(screen)
	_made.append(screen)
	return screen


func t875_settlement_client() -> String:
	var errs: Array[String] = []
	var settings := _settings_node()
	if settings == null:
		return "Settings가 없음"
	AmbientMotion.force_unlocked = false
	var locked := _settlement()
	var locked_client := locked.get_node(^"Client")
	var locked_portrait := locked_client.get_node(^"Portrait") as TextureRect
	_expect(errs, locked_client.get_node_or_null(^"Motion") == null, "[잠김] 정산 손님에 Motion이 붙음")
	_expect(errs, locked_portrait.material == null, "[잠김] 정산 Portrait.material이 null이 아님")
	var home_tex := locked_portrait.texture
	_free_made()
	AmbientMotion.force_unlocked = true
	settings.set("motion_on", true)
	var screen := _settlement()
	var client := screen.get_node(^"Client") as Control
	var motion := client.get_node_or_null(^"Motion") as ClientMotion
	var portrait := client.get_node(^"Portrait") as TextureRect
	if motion == null:
		errs.append("[숨] 정산 손님에 Motion이 없음")
	else:
		_expect(errs, motion.has_blink(), "[깜빡임] 정산 손님의 has_blink가 거짓")
		var pos := portrait.position
		var rot := portrait.rotation
		var lifted := false
		for i in int(4.2 / STEP):
			motion.advance(STEP)
			if portrait.position != pos or not is_equal_approx(portrait.rotation, rot):
				errs.append("[자리] 정산 Portrait 자리 · 각이 움직임 (%d)" % i)
				break
			if client.position != Ui.CLIENT_POS:
				errs.append("[자리] 정산 Client.position이 벗어남 (%d)" % i)
				break
			var lift := float((portrait.material as ShaderMaterial).get_shader_parameter(&"lift"))
			lifted = lifted or not is_zero_approx(lift)
		_expect(errs, lifted, "[숨] 한 주기 동안 lift가 늘 0")
		settings.set("motion_on", false)
		motion.advance(STEP)
		_expect(errs, portrait.texture == home_tex and portrait.material == null, "[꺼짐] 정산 손님의 텍스처 · 재질이 처음 값이 아님")
	_free_made()
	AmbientMotion.force_unlocked = false
	settings.set("motion_on", true)
	return _result(errs)


func _read_png(path: String) -> Image:
	var img := Image.new()
	if img.load_png_from_buffer(FileAccess.get_file_as_bytes(path)) != OK:
		return null
	img.convert(Image.FORMAT_RGBA8)
	return img


func _check_blink_art(errs: Array[String]) -> void:
	var names: Array[String] = []
	for file: String in DirAccess.get_files_at(BLINK_DIR):
		if file.ends_with(".png"):
			names.append(file)
	_expect(errs, not names.is_empty(), "[그림] %s에 PNG가 없음" % BLINK_DIR)
	for file in names:
		var box: Variant = BLINK_BOXES.get(file)
		_expect(errs, box is Rect2i, "[그림] %s가 BLINK_BOXES에 없음" % file)
		var shut := _read_png(BLINK_DIR + file)
		var open := _read_png("res://assets/art/clients/" + file)
		_expect(errs, shut != null and open != null, "[그림] %s 또는 원 그림을 못 읽음" % file)
		if not box is Rect2i or shut == null or open == null:
			continue
		_expect(errs, shut.get_size() == open.get_size(), "[그림] %s 크기가 원 그림과 다름" % file)
		if shut.get_size() != open.get_size():
			continue
		# 상자 밖은 두 사본을 지운 뒤 바이트 견줌(장마다 30만 화소 고리를 피한다), 알파는 상자 안만 화소로 본다.
		var rect := box as Rect2i
		var shut_cut := shut.duplicate() as Image
		var open_cut := open.duplicate() as Image
		shut_cut.fill_rect(rect, Color(0, 0, 0, 0))
		open_cut.fill_rect(rect, Color(0, 0, 0, 0))
		_expect(errs, shut_cut.get_data() == open_cut.get_data(), "[그림] %s 상자 밖에서 바뀜" % file)
		var alpha := 0
		for y in range(rect.position.y, rect.end.y):
			for x in range(rect.position.x, rect.end.x):
				if not is_equal_approx(shut.get_pixel(x, y).a, open.get_pixel(x, y).a):
					alpha += 1
		_expect(errs, alpha == 0, "[그림] %s 알파가 다른 화소 %d" % [file, alpha])


func _check_blink_limits(errs: Array[String]) -> void:
	var d := AmbientMotion.data()
	if d == null:
		errs.append("[데이터] 움직임 데이터를 못 읽음")
		return
	_expect(errs, d.blink_time >= 0.08 and d.blink_time <= 0.20, "[데이터] blink_time %s" % d.blink_time)
	_expect(errs, d.blink_first_min > 0.0 and d.blink_first_min <= d.blink_first_max, "[데이터] blink_first %s~%s" % [d.blink_first_min, d.blink_first_max])
	_expect(errs, d.blink_every_min > d.blink_time and d.blink_every_min <= d.blink_every_max, "[데이터] blink_every %s~%s" % [d.blink_every_min, d.blink_every_max])
	_expect(errs, d.blink_first_max + d.blink_every_max <= 7.8 + 0.0001, "[데이터] first_max + every_max = %s" % (d.blink_first_max + d.blink_every_max))


## 7.8초 동안 감음의 시작 시각을 모으며 감은 동안만 텍스처가 감은 장인지 본다.
func _blink_starts(errs: Array[String], motion: ClientMotion, client: Control, portrait: TextureRect, home: Texture2D) -> Array[float]:
	var starts: Array[float] = []
	var lens: Array[float] = []
	var run := 0
	var steps := int(7.8 / STEP)
	for i in range(1, steps + 1):
		motion.advance(STEP)
		var shut := portrait.texture != home
		_expect(errs, shut == motion.is_blinking(), "[깜빡임] is_blinking이 텍스처와 다름 (%d)" % i)
		_expect(errs, client.position == Ui.CLIENT_POS, "[깜빡임] Client.position이 벗어남")
		if shut:
			if run == 0:
				starts.append(i * STEP)
			run += 1
		elif run > 0:
			lens.append(run * STEP)
			run = 0
	var d := AmbientMotion.data()
	for length in lens:
		_expect(errs, absf(length - d.blink_time) <= STEP * 1.01, "[깜빡임] 감은 길이 %s (기대 %s ±STEP)" % [length, d.blink_time])
	return starts


func _check_blink_run(errs: Array[String], settings: Node) -> void:
	var d := AmbientMotion.data()
	var counter := _counter(PIPPO_PATH)
	var client := _finish_slide(counter)
	var motion := client.get_node_or_null(^"Motion") as ClientMotion
	var portrait := client.get_node_or_null(^"Portrait") as TextureRect
	if d == null or motion == null or portrait == null:
		errs.append("[깜빡임] 손님 · Motion이 없음")
		return
	_expect(errs, motion.has_blink(), "[깜빡임] has_blink가 거짓")
	var home := portrait.texture
	var starts := _blink_starts(errs, motion, client, portrait, home)
	_expect(errs, starts.size() >= 2, "[깜빡임] 7.8초 동안 감음 %d번 (기대 둘 이상)" % starts.size())
	if starts.size() >= 2:
		_expect(errs, starts[0] >= d.blink_first_min - STEP and starts[0] <= d.blink_first_max + STEP, "[깜빡임] 첫 감음 %s" % starts[0])
		for i in range(1, starts.size()):
			var gap: float = starts[i] - starts[i - 1]
			_expect(errs, gap >= d.blink_every_min - STEP and gap <= d.blink_every_max + STEP, "[깜빡임] 간격 %s" % gap)
	_free_made()
	var again := _counter(PIPPO_PATH)
	var client2 := _finish_slide(again)
	var motion2 := client2.get_node_or_null(^"Motion") as ClientMotion
	var portrait2 := client2.get_node_or_null(^"Portrait") as TextureRect
	if motion2 != null and portrait2 != null:
		var starts2 := _blink_starts(errs, motion2, client2, portrait2, portrait2.texture)
		_expect(errs, starts2 == starts, "[깜빡임] 같은 이름인데 차례가 다름: %s / %s" % [str(starts), str(starts2)])
		for i in 600:
			motion2.advance(STEP)
			if motion2.is_blinking():
				break
		_expect(errs, motion2.is_blinking(), "[깜빡임] 감는 때를 못 만남")
		settings.set("motion_on", false)
		motion2.advance(STEP)
		_expect(errs, portrait2.texture == home and portrait2.material == null and not motion2.is_blinking(), "[꺼짐] 감는 중에 껐는데 텍스처 · 재질이 처음 값이 아님")
		settings.set("motion_on", true)


func _check_blink_none(errs: Array[String]) -> void:
	var counter := _counter(PAIR_PATH)
	var all_starts: Array = []
	for node_name: String in ["Client", "Partner"]:
		var who := counter.get_node(NodePath(node_name))
		var motion := who.get_node_or_null(^"Motion") as ClientMotion
		var portrait := who.get_node(^"Portrait") as TextureRect
		if motion == null:
			errs.append("[깜빡임] %s에 Motion이 없음" % node_name)
			continue
		var home := portrait.texture
		var path := home.resource_path
		var want := not path.is_empty() and ResourceLoader.exists(path.get_base_dir() + "/blink/" + path.get_file())
		_expect(errs, motion.has_blink() == want, "[깜빡임] %s의 has_blink %s (장 파일 있음 %s)" % [node_name, motion.has_blink(), want])
		var starts: Array[float] = []
		var was := false
		for i in 480:
			motion.advance(STEP)
			var now := portrait.texture != home
			if now and not was:
				starts.append(i * STEP)
			was = now
		if not want:
			_expect(errs, portrait.texture == home and starts.is_empty(), "[깜빡임] 장 없는 %s의 텍스처가 바뀜" % node_name)
		else:
			all_starts.append(starts)
	if all_starts.size() == 2:
		_expect(errs, all_starts[0] != all_starts[1], "[깜빡임] 둘 다 장이 있는데 감음 차례가 같음(씨 = 이름)")
	_check_blink_nameless(errs)
	_check_blink_every_art(errs)


## 경로 없는 그림은 장을 못 찾는다.
func _check_blink_nameless(errs: Array[String]) -> void:
	var tex := ImageTexture.create_from_image(Image.create(450, 675, false, Image.FORMAT_RGBA8))
	var client := Ui.make_client("없음", tex)
	var motion := ClientMotion.attach(client, &"client")
	_expect(errs, motion != null and not motion.has_blink(), "[없음] 경로 없는 그림이 has_blink 참")
	var portrait := client.get_node(^"Portrait") as TextureRect
	if motion != null:
		for i in 480:
			motion.advance(STEP)
	_expect(errs, portrait.texture == tex, "[없음] 텍스처가 바뀜")
	client.free()


## blink/의 장마다 원 그림을 단 손님이 장을 찾는다(맨 위 그림 모두에 장이 있다는 단언은 일부러 없음 — 7445).
func _check_blink_every_art(errs: Array[String]) -> void:
	for file: String in DirAccess.get_files_at(BLINK_DIR):
		if not file.ends_with(".png"):
			continue
		var client := Ui.make_client(file, load("res://assets/art/clients/" + file) as Texture2D)
		var motion := ClientMotion.attach(client, &"client")
		_expect(errs, motion != null and motion.has_blink(), "[모두] %s가 has_blink 거짓" % file)
		client.free()


func _check_blink_locked(errs: Array[String]) -> void:
	var counter := _counter(PIPPO_PATH)
	_check_untouched(errs, counter.get_node(^"Client"), load(PIPPO_PATH) as Commission, "[잠김] 피포")


func t867_room_light() -> String:
	var errs: Array[String] = []
	var settings := _settings_node()
	if settings == null:
		return "Settings가 없음"
	_check_room_closed(errs, settings)
	_free_made()
	AmbientMotion.force_unlocked = true
	settings.set("motion_on", true)
	_check_room_order(errs)
	_free_made()
	_check_room_wave(errs)
	_check_room_toggle(errs, settings)
	_free_made()
	_check_room_limits(errs)
	AmbientMotion.data_path = "res://data/does_not_exist_G08.tres"
	var host := _bare_room()
	_expect(errs, host.get_node_or_null(^"RoomLight") == null, "[없음] 데이터가 없는데 RoomLight가 붙음")
	AmbientMotion.data_path = AmbientMotion.DATA_PATH
	AmbientMotion.force_unlocked = false
	_free_made()
	settings.set("motion_on", true)
	return _result(errs)


func _bare_room() -> Control:
	var host := Control.new()
	_tree.root.add_child(host)
	_made.append(host)
	Ui.add_room(host)
	return host


func _check_room_closed(errs: Array[String], settings: Node) -> void:
	var host := _bare_room()
	_expect(errs, host.get_node_or_null(^"RoomLight") == null, "[닫힘] 잠김에서 RoomLight가 붙음")
	for child in host.get_children():
		_expect(errs, child.name == &"Room" or child.name == &"ScabbardWall", "[닫힘] 잠김에서 모르는 자식 %s" % child.name)
	var count := host.get_child_count()
	AmbientMotion.force_unlocked = true
	settings.set("motion_on", false)
	var host2 := _bare_room()
	_expect(errs, host2.get_node_or_null(^"RoomLight") == null, "[닫힘] 멈춤에서 RoomLight가 붙음")
	_expect(errs, host2.get_child_count() == count, "[닫힘] 멈춤의 자식 수 %d (기대 %d)" % [host2.get_child_count(), count])
	AmbientMotion.force_unlocked = false
	settings.set("motion_on", true)


func _check_room_order(errs: Array[String]) -> void:
	var counter := _counter(PIPPO_PATH)
	var lights := counter.find_children("RoomLight", "", false, false)
	_expect(errs, lights.size() == 1, "[차례] RoomLight가 %d개" % lights.size())
	if lights.size() != 1:
		return
	var light := lights[0] as RoomMotion
	_expect(errs, light != null, "[차례] RoomLight가 RoomMotion이 아님")
	if light == null:
		return
	var room := counter.get_node(^"Room").get_index()
	var client := counter.get_node(^"Client").get_index()
	var front := counter.get_node(^"CounterFront").get_index()
	_expect(errs, room < light.get_index() and light.get_index() < client and client < front, "[차례] Room %d < RoomLight %d < Client %d < CounterFront %d가 아님" % [room, light.get_index(), client, front])
	_expect(errs, light.mouse_filter == Control.MOUSE_FILTER_IGNORE, "[차례] mouse_filter가 IGNORE가 아님")
	_expect(errs, Rect2(0, 0, 1280, 720).encloses(Rect2(light.position, light.size)) and light.size.x > 0.0 and light.size.y > 0.0, "[차례] 자리 · 크기가 화면 밖: %s %s" % [light.position, light.size])
	_expect(errs, light.material is ShaderMaterial, "[차례] material이 ShaderMaterial이 아님")
	var other := _bare_room()
	var light2 := other.get_node_or_null(^"RoomLight") as RoomMotion
	_expect(errs, light2 != null, "[차례] 빈 Control의 add_room에 RoomLight가 없음")
	if light2 != null:
		_expect(errs, light2.material != light.material, "[차례] 두 층이 재질을 나눠 씀")
		var last := other.get_child(other.get_child_count() - 1)
		_expect(errs, last == light2, "[차례] add_room이 붙인 것의 마지막이 RoomLight가 아님")


func _check_room_wave(errs: Array[String]) -> void:
	_expect(errs, RoomMotion.flicker(0.0, 0.7, 1.7, 0.6) == 0.0, "[파형] flicker(0)이 0이 아님")
	_expect(errs, RoomMotion.dust_env(0.0, 1.5) == 0.0, "[파형] dust_env(0)이 0이 아님")
	var worst := 0.0
	for i in range(0, int(10.0 / STEP) + 1):
		worst = maxf(worst, absf(RoomMotion.flicker(i * STEP, 0.7, 1.7, 0.6)))
	_expect(errs, worst <= 1.0 + 0.0001, "[파형] |flicker| 최대 %s" % worst)


func _check_room_toggle(errs: Array[String], settings: Node) -> void:
	var host := _bare_room()
	var light := host.get_node_or_null(^"RoomLight") as RoomMotion
	_expect(errs, light != null, "[켬과 꺼짐] RoomLight가 없음")
	if light == null:
		return
	var mat := light.material as ShaderMaterial
	for i in 60:
		light.advance(STEP)
	var t_on := float(mat.get_shader_parameter(&"t_now"))
	_expect(errs, absf(t_on - 1.0) <= STEP * 1.5, "[켬과 꺼짐] 1초 뒤 t_now %s" % t_on)
	settings.set("motion_on", false)
	light.advance(STEP)
	_expect(errs, not light.visible, "[켬과 꺼짐] 꺼도 보임")
	for i in 30:
		light.advance(STEP)
	_expect(errs, float(mat.get_shader_parameter(&"t_now")) == t_on, "[켬과 꺼짐] 꺼진 동안 시계가 감")
	settings.set("motion_on", true)
	light.advance(STEP)
	_expect(errs, light.visible, "[켬과 꺼짐] 켜도 안 보임")
	_expect(errs, float(mat.get_shader_parameter(&"t_now")) > t_on, "[켬과 꺼짐] 켠 뒤 시계가 이어 가지 않음")


func _check_room_limits(errs: Array[String]) -> void:
	var d := AmbientMotion.data()
	if d == null:
		errs.append("[데이터] 움직임 데이터를 못 읽음")
		return
	var reach := Vector2(d.room_light_radius, d.room_light_radius)
	_expect(errs, Rect2(0, 0, 1280, 720).intersects(Rect2(d.room_light_center - reach, reach * 2.0)), "[데이터] 웅덩이 상자가 화면과 안 겹침")
	_expect(errs, d.room_light_radius >= 80.0 and d.room_light_radius <= 400.0, "[데이터] room_light_radius %s" % d.room_light_radius)
	_expect(errs, d.room_light_color.a == 1.0, "[데이터] room_light_color가 불투명이 아님")
	_expect(errs, d.dust_color.a == 1.0, "[데이터] dust_color가 불투명이 아님")
	_expect(errs, d.room_light_amp > 0.0 and d.room_light_amp <= 0.04, "[데이터] room_light_amp %s" % d.room_light_amp)
	_expect(errs, d.room_light_hz_a >= 0.5 and d.room_light_hz_a <= 2.0, "[데이터] room_light_hz_a %s" % d.room_light_hz_a)
	_expect(errs, d.room_light_hz_b >= 0.5 and d.room_light_hz_b <= 2.0, "[데이터] room_light_hz_b %s" % d.room_light_hz_b)
	_expect(errs, d.room_light_mix >= 0.0 and d.room_light_mix <= 1.0, "[데이터] room_light_mix %s" % d.room_light_mix)
	_expect(errs, d.dust_count >= 0 and d.dust_count <= 40, "[데이터] dust_count %d" % d.dust_count)
	_expect(errs, d.dust_alpha <= 0.35, "[데이터] dust_alpha %s" % d.dust_alpha)
	_expect(errs, d.dust_size_px >= 1.0 and d.dust_size_px <= 3.0, "[데이터] dust_size_px %s" % d.dust_size_px)
	_expect(errs, d.dust_rise_px <= 12.0, "[데이터] dust_rise_px %s" % d.dust_rise_px)
	_expect(errs, d.dust_sway_px <= 16.0 and d.dust_sway_hz <= 0.5, "[데이터] dust_sway %s · %s" % [d.dust_sway_px, d.dust_sway_hz])
	_expect(errs, d.dust_fade_in > 0.0, "[데이터] dust_fade_in %s" % d.dust_fade_in)


func t874_all_owners_stop() -> String:
	var errs: Array[String] = []
	var settings := _settings_node()
	if settings == null:
		return "Settings가 없음"
	var was_on: bool = bool(settings.get("motion_on"))
	var started: int = Time.get_ticks_msec()
	AmbientMotion.force_unlocked = true
	settings.set("motion_on", true)
	_t874_run(errs, settings)
	_t874_scan(errs)
	_free_made()
	AmbientMotion.force_unlocked = false
	settings.set("motion_on", was_on)
	print("T874 total ms,%d" % (Time.get_ticks_msec() - started))
	return _result(errs)


func _t874_run(errs: Array[String], settings: Node) -> void:
	var counter := _counter(PAIR_PATH)
	_finish_slide(counter)
	var settle := _settlement()
	var duel := _t874_duel()
	var owners: Array[Dictionary] = []
	for row: Array in T874_OWNERS:
		var node: Node = _t874_node(str(row[0]), counter, settle, duel)
		if node == null:
			errs.append("[주인 없음] %s" % row[0])
			continue
		owners.append({"name": row[0], "kind": row[1], "node": node})
	if owners.size() != T874_OWNERS.size():
		return
	# _process를 끈 결투는 _display_time이 0에 머물러 숨이 안 나온다: 돌아감(return_time)이 끝난 시각을 먼저 세운다.
	var core := duel.get("core") as DuelCore
	duel.set("_display_time", core.opponent_data.return_time + 5.0)
	duel.call("_update_views", 0.0)
	var art: OpponentArt = core.opponent_data.art
	for own: Dictionary in owners:
		if own["kind"] == "foe":
			own["art"] = art
			own["base"] = BreathM.points(own["node"] as OpponentView, art)
	var moved := {}
	for i in 180:
		_t874_step(owners, duel)
		for own: Dictionary in owners:
			if _t874_moved(own, duel):
				moved[own["name"]] = true
	for own: Dictionary in owners:
		_expect(errs, moved.has(own["name"]), "[함께] %s 켬에서 움직임 없음" % own["name"])
	var screen := _open_screen(settings)
	_btn(screen, "TabReading").pressed.emit()
	_layout_now(screen)
	var off_btn := _btn(screen, "MotionOff")
	if off_btn == null:
		errs.append("[칸] MotionOff가 읽기 탭에 없음")
		return
	off_btn.pressed.emit()
	_expect(errs, not bool(settings.get("motion_on")), "[칸] MotionOff를 눌러도 motion_on이 거짓이 아님")
	for i in 30:
		_t874_step(owners, duel)
	var held: Array = []
	for own: Dictionary in owners:
		held.append(_t874_snap(own, duel))
	var bad := {}
	for i in 120:
		_t874_step(owners, duel)
		for k in owners.size():
			var who: Dictionary = owners[k]
			if bad.has(who["name"]):
				continue
			var tol: float = 0.01 if who["kind"] == "foe" else 0.000001
			var snap: Array = _t874_snap(who, duel)
			if not _t874_same(held[k], snap, tol):
				bad[who["name"]] = true
				errs.append("[함께] %s 멈춘 뒤에도 움직임 (걸음 %d)" % [who["name"], i])
			elif not _t874_rest(who, snap):
				bad[who["name"]] = true
				errs.append("[함께] %s 쉼으로 안 돌아옴" % who["name"])


func _t874_duel() -> Node:
	var duel: Node = (load(DUEL_SCENE_PATH) as PackedScene).instantiate()
	duel.set("practice_opponent", PlainOpp.of(load(DuelScene.DEFAULT_OPPONENT_PATH) as OpponentData))
	duel.set("mouse_aim_enabled", false)
	duel.set("rng_seed", 1)
	_tree.root.add_child(duel)
	duel.set_process(false)
	duel.set_physics_process(false)
	_made.append(duel)
	return duel


func _t874_node(who: String, counter: Node, settle: Node, duel: Node) -> Node:
	match who:
		"카운터 손님":
			return counter.get_node_or_null(^"Client/Motion")
		"짝":
			return counter.get_node_or_null(^"Partner/Motion")
		"정산 손님":
			return settle.get_node_or_null(^"Client/Motion")
		"방(카운터)":
			return counter.find_child("RoomLight", true, false)
		"방(정산)":
			return settle.find_child("RoomLight", true, false)
		"상대":
			return duel.get("_opponent_view") as Node
		"무대 층":
			return duel.get("_stage_air") as Node
		"물체":
			return duel.get("_stage_props") as Node
	return null


func _t874_step(owners: Array[Dictionary], duel: Node) -> void:
	for own: Dictionary in owners:
		var kind: String = own["kind"]
		if kind == "client" or kind == "room":
			(own["node"] as Node).call("advance", STEP)
	duel.call("_update_views", STEP)


func _t874_snap(own: Dictionary, duel: Node) -> Array:
	var node: Node = own["node"]
	match str(own["kind"]):
		"client":
			var portrait := node.get("_portrait") as TextureRect
			return [portrait.position, portrait.rotation, portrait.material, portrait.texture]
		"foe":
			return Array(BreathM.points(node as OpponentView, own["art"]))
		"props":
			var rect := duel.get("_stage") as TextureRect
			var rots: Array = []
			for child in node.get_children():
				rots.append((child as Control).rotation)
			return [(node as Control).visible, rect.texture, rots]
	var mat := (node as Control).material as ShaderMaterial
	return [(node as Control).visible, float(mat.get_shader_parameter(&"t_now"))]


func _t874_moved(own: Dictionary, duel: Node) -> bool:
	var node: Node = own["node"]
	match str(own["kind"]):
		"client":
			var lift_mat := (node.get("_portrait") as TextureRect).material as ShaderMaterial
			return lift_mat != null and not is_zero_approx(float(lift_mat.get_shader_parameter(&"lift")))
		"foe":
			var now := BreathM.points(node as OpponentView, own["art"])
			var base: Array = own["base"]
			for k in now.size():
				if (base[k] as Vector2).distance_to(now[k]) > 0.05:
					return true
			return false
		"props":
			for child in node.get_children():
				if not is_zero_approx((child as Control).rotation):
					return true
			return false
	var mat := (node as Control).material as ShaderMaterial
	return (node as Control).visible and float(mat.get_shader_parameter(&"t_now")) > 0.0


func _t874_rest(own: Dictionary, snap: Array) -> bool:
	var node: Node = own["node"]
	match str(own["kind"]):
		"client":
			return _t874_same(snap, [node.get("_home_pos"), node.get("_home_rot"), node.get("_home_material"), node.get("_home_texture")], 0.000001)
		"foe":
			return _t874_same(snap, own["base"], 0.01)
		"props":
			var alley := load("res://data/stages/alley.tres") as StageData
			return snap[0] == false and snap[1] == alley.texture
	return snap[0] == false


func _t874_same(a: Variant, b: Variant, tol: float) -> bool:
	if a is Array and b is Array:
		var xs: Array = a
		var ys: Array = b
		if xs.size() != ys.size():
			return false
		for i in xs.size():
			if not _t874_same(xs[i], ys[i], tol):
				return false
		return true
	if a is Vector2 and b is Vector2:
		return (a as Vector2).distance_to(b as Vector2) <= tol
	if a is float and b is float:
		return absf(float(a) - float(b)) <= tol
	return a == b


func _t874_scan(errs: Array[String]) -> void:
	var on_files: Array[String] = []
	var attach_files: Array[String] = []
	_t874_walk("res://scripts", on_files, attach_files)
	_t874_diff(errs, on_files, T874_ON_FILES, "문을 읽는 파일")
	_t874_diff(errs, attach_files, T874_ATTACH_FILES, "붙이는 파일")


func _t874_walk(dir: String, on_files: Array[String], attach_files: Array[String]) -> void:
	for sub in DirAccess.get_directories_at(dir):
		_t874_walk(dir + "/" + sub, on_files, attach_files)
	for file in DirAccess.get_files_at(dir):
		if not file.ends_with(".gd"):
			continue
		var path: String = dir + "/" + file
		var text: String = FileAccess.get_file_as_string(path)
		if text.contains("AmbientMotion.on()"):
			on_files.append(path)
		for word: String in T874_ATTACH_WORDS:
			if text.contains(word):
				attach_files.append(path)
				break


func _t874_diff(errs: Array[String], found: Array[String], expected: Array, label: String) -> void:
	for path in found:
		_expect(errs, expected.has(path), "[표] 남음 %s (%s)" % [path, label])
	for path: String in expected:
		_expect(errs, found.has(path), "[표] 빠짐 %s (%s)" % [path, label])
