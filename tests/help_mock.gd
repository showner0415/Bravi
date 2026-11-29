extends Node
## 도움말 목업 찍기(계획 063 작업 3, 2부에서 지운다). 게임에는 걸지 않은 HelpOverlay의 두 꼴을 장 여덟으로 낸다.
## 실행: tests/run_help_mock.ps1 (창, -- --shots=<폴더>). 장마다 "size,<장>,<w>x<h>"를, 탭 장마다 "mockfit,"를 낸다.

const HelpBook := preload("res://scripts/ui/help_book.gd")

const SETTLE_MSEC := 900
const PARTNER_PATH := "res://data/opponents/opponent_02.tres"

var _shots_dir := ""
var _plan: Array = []
var _i := -1
var _node: Control
var _since := 0
var _frames := 0
var _scrolled := false


func _ready() -> void:
	for arg in OS.get_cmdline_user_args():
		if arg.begins_with("--shots="):
			_shots_dir = arg.trim_prefix("--shots=")
	if _shots_dir != "" and DisplayServer.get_name() != "headless":
		DirAccess.make_dir_recursive_absolute(_shots_dir)
	else:
		_shots_dir = ""
	# 설정 파일을 적지 않는다(ui_shots와 같다).
	var settings := get_node_or_null(^"/root/Settings")
	if settings != null:
		if settings.has_method("detach_for_run"):
			settings.call("detach_for_run")
		else:
			settings.set("path", "")
	_plan = [
		["mock-tabs-controls", &"tabs", "Controls"], ["mock-tabs-posture", &"tabs", "Posture"],
		["mock-tabs-range", &"tabs", "Range"], ["mock-tabs-read", &"tabs", "Read"],
		["mock-tabs-work", &"tabs", "Work"], ["mock-tabs-shop", &"tabs", "Shop"],
		["mock-scroll-top", &"scroll", ""], ["mock-scroll-mid", &"scroll", ""],
	]
	_next()


func _next() -> void:
	if _node != null:
		_node.free()
		_node = null
	_i += 1
	if _i >= _plan.size():
		_route_lines()
		print("HELP MOCK OK %d" % _plan.size())
		set_process(false)
		get_tree().quit(0)
		return
	var form: StringName = _plan[_i][1]
	_node = Control.new()
	_node.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(_node)
	HelpOverlay.open(_node, form)
	var tab_key: String = _plan[_i][2]
	if tab_key != "":
		var tab := _node.find_child("HelpTab" + tab_key, true, false) as Button
		if tab != null:
			tab.pressed.emit()
	_scrolled = false
	_since = Time.get_ticks_msec()
	_frames = 0


func _process(_delta: float) -> void:
	if _node == null:
		return
	_frames += 1
	if _frames < 3 or Time.get_ticks_msec() - _since < SETTLE_MSEC:
		return
	# mock-scroll-mid는 배치가 끝난 뒤에 절반까지 내린다(지을 때 넣으면 최대가 0이라 top과 같은 장이 된다).
	if String(_plan[_i][0]) == "mock-scroll-mid" and not _scrolled:
		var scroll := _node.find_child("HelpScroll", true, false) as ScrollContainer
		if scroll != null:
			var bar := scroll.get_v_scroll_bar()
			scroll.scroll_vertical = int((bar.max_value - bar.page) / 2.0)
		_scrolled = true
		return
	var shot_size := Vector2i(get_viewport().get_visible_rect().size)
	if _shots_dir != "":
		var image := get_viewport().get_texture().get_image()
		image.save_png(_shots_dir.path_join(String(_plan[_i][0]) + ".png"))
		shot_size = image.get_size()
	print("size,%s,%dx%d" % [_plan[_i][0], shot_size.x, shot_size.y])
	_fit_line(String(_plan[_i][0]))
	_next()


## 보이는 Label 전역 바닥의 최대(062의 _labels_bottom과 같은 셈).
func _labels_bottom(root: Node) -> int:
	var bottom := 0
	for label in root.find_children("*", "Label", true, false):
		if (label as Label).is_visible_in_tree():
			bottom = maxi(bottom, ceili((label as Label).get_global_rect().end.y))
	return bottom


## mockfit,<장>,<글 바닥>,<VBox 바닥>,<판 바닥>,<버튼 위>,<HELP_RECT 바닥>,<판 오른끝>,<HELP_RECT 오른끝> (탭 장만. 판정은 러너).
func _fit_line(shot: String) -> void:
	if not shot.begins_with("mock-tabs-"):
		return
	var panel: Control = null
	var panels := _node.find_children("*", "PanelContainer", true, false)
	if not panels.is_empty():
		panel = panels[0] as Control
	var column: Control = null
	if panel != null:
		var columns := panel.find_children("*", "VBoxContainer", true, false)
		if not columns.is_empty():
			column = columns[0] as Control
	var close := _node.find_child("HelpClose", true, false) as Control
	if panel == null or column == null or close == null:
		print("mockfit,%s,missing" % shot)
		return
	print("mockfit,%s,%d,%d,%d,%d,%d,%d,%d" % [shot, _labels_bottom(column), ceili(column.get_global_rect().end.y),
			ceili(panel.get_global_rect().end.y), floori(close.get_global_rect().position.y),
			int(HelpOverlay.HELP_RECT.end.y), ceili(panel.get_global_rect().end.x), int(HelpOverlay.HELP_RECT.end.x)])


## mockroute,<길 없음 수>,<데이터 항목 수> 와 길 없는 항목마다 mocknoroute,<항목>.
func _route_lines() -> void:
	var opponents: Array = []
	opponents.append(load(DuelScene.DEFAULT_OPPONENT_PATH))
	opponents.append(load(PARTNER_PATH))
	var weapon: WeaponData = load(DuelScene.WEAPON_PATH)
	var routed := HelpBook.routed_items(opponents, weapon)
	var missing: Array = []
	for entry: Array in routed:
		if entry[1] == &"":
			missing.append(entry[0])
	print("mockroute,%d,%d" % [missing.size(), routed.size()])
	for item: String in missing:
		print("mocknoroute,%s" % item)
