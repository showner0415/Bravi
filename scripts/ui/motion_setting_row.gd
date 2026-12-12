class_name MotionSettingRow
extends VBoxContainer
## G08 7404: 설정 화면의 "움직임" 줄 하나(켬 · 멈춤 + 작은 글). 설정 화면 파일을 줄이려고 따로 둔다(7396의 상한).

const Ui := preload("res://scripts/day_ui.gd")
const LABEL := "움직임"
const HINT := "인물의 숨 · 깜빡임과 배경의 빛 · 흔들림. 타격의 흔들림은 따로다"

var _settings: Node
var _buttons := {}


func _init(settings: Node) -> void:
	_settings = settings
	name = "MotionRow"
	add_theme_constant_override("separation", 12)
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 12)
	add_child(row)
	var label := Ui.add_label(row, LABEL, 24)
	label.custom_minimum_size = Vector2(160, 0)
	var group := ButtonGroup.new()
	for on in [true, false]:
		var button := Ui.add_button(row, "켬" if on else "멈춤", 20, "MotionOn" if on else "MotionOff")
		button.toggle_mode = true
		button.button_group = group
		button.custom_minimum_size = Vector2(200, 42)
		_buttons[on] = button
	var hint := Ui.add_wrapped(self, HINT, 16, Ui.DIM)
	hint.name = "MotionHint"
	hint.custom_minimum_size = Vector2(560, 0)
	# 설정에 칸이 없는 대역이면 버튼을 끈다.
	var usable := settings != null and settings.has_method("set_motion_on")
	if not usable:
		for on in _buttons:
			(_buttons[on] as Button).disabled = true
		return
	_refresh()
	for on in _buttons:
		(_buttons[on] as Button).pressed.connect(_on_pressed.bind(on))
	settings.changed.connect(_on_changed)


func _refresh() -> void:
	var now: bool = bool(_settings.get("motion_on"))
	for on in _buttons:
		(_buttons[on] as Button).set_pressed_no_signal(on == now)


func _on_pressed(on: bool) -> void:
	_settings.call("set_motion_on", on)
	_settings.call("save")
	_refresh()


func _on_changed(section: StringName, _key: StringName) -> void:
	if section == &"motion":
		_refresh()
