class_name ProloguePanel
extends Control
## 첫머리의 글 판(계획 065a 결정 1602): 카운터 위에 겹친 어두운 바탕과 종이 판 하나. 칼집 자리는 묶인 칼집 그림이다(계획 067. 그림이 없으면 코드로 그린 자리표시).
## 막간 판도 같은 판이다(072 — 2689). 버튼 하나("문을 연다")를 누르면 dismissed를 내고 스스로 떼어 낸다. 표시를 적는 일은 부른 쪽의 몫이다.

signal dismissed

const Ui := preload("res://scripts/day_ui.gd")

const PANEL_RECT := Rect2(240, 90, 800, 520)
const GO_TEXT := "문을 연다"
const TEXT_FONT := 22
const SIGN_FONT := 18
const SCABBARD_SIZE := Vector2(140, 400)
const TEXT_LEFT := 170.0
const TEXT_WIDTH := 586.0
const SIGN_Y := 340.0
const GO_RECT := Rect2(476, 412, 280, 64)
const DIM_COLOR := Color(0, 0, 0, 0.55)

var _text := ""
var _sign := ""
var _untied := false
var _go: Button


## 글과 작은 글(없으면 빈 글)로 판을 세워 parent 맨 위에 붙인다.
static func open(parent: Control, text: String, sign_text: String) -> ProloguePanel:
	var panel := ProloguePanel.new()
	panel._text = text
	panel._sign = sign_text
	# add_child가 _ready를 돌려 칼집과 작은 글을 짓기 전에 정한다(072 v1.1 T2).
	var day = parent.get("day")
	if day != null:
		if day.has_method("interlude_untied"):
			panel._untied = day.interlude_untied()
		if sign_text == "" and day.has_method("interlude_sign"):
			panel._sign = day.interlude_sign()
	# 붙이기 전에 앵커를 둔다: _ready 안에서 두면 바탕이 크기 0으로 그려진다(설정 · 도움말 덮개와 같다).
	panel.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	parent.add_child(panel)
	return panel


func _ready() -> void:
	name = "PrologueOverlay"
	# 아래 카운터의 버튼과 클릭을 막는다.
	mouse_filter = Control.MOUSE_FILTER_STOP
	var dim := ColorRect.new()
	dim.color = DIM_COLOR
	dim.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	dim.mouse_filter = Control.MOUSE_FILTER_STOP
	add_child(dim)

	var column := Ui.add_panel(self, PANEL_RECT, 0)
	column.get_parent().get_parent().name = "ProloguePanel"
	var stage := Control.new()
	stage.name = "PrologueStage"
	stage.custom_minimum_size = Vector2(PANEL_RECT.size.x - 44.0, PANEL_RECT.size.y - 32.0)
	stage.mouse_filter = Control.MOUSE_FILTER_IGNORE
	column.add_child(stage)

	var scabbard := _make_scabbard()
	scabbard.position = Vector2(0, 40)
	stage.add_child(scabbard)

	var body := Ui.add_wrapped(stage, _text, TEXT_FONT)
	body.name = "PrologueText"
	body.position = Vector2(TEXT_LEFT, 0)
	# 컨테이너 밖의 줄바꿈 글은 최소 폭이 없으면 한 줄로 늘어난다 — 폭을 최소 크기로 묶는다.
	body.custom_minimum_size = Vector2(TEXT_WIDTH, 0)
	body.size = Vector2(TEXT_WIDTH, 0)
	if _sign != "":
		var sign_label := Ui.add_wrapped(stage, _sign, SIGN_FONT, Ui.DIM)
		sign_label.name = "PrologueSign"
		sign_label.position = Vector2(TEXT_LEFT, SIGN_Y)
		sign_label.custom_minimum_size = Vector2(TEXT_WIDTH, 0)
		sign_label.size = Vector2(TEXT_WIDTH, 0)

	_go = Ui.add_button(stage, GO_TEXT, 28, "PrologueGo", true)
	_go.position = GO_RECT.position
	_go.size = GO_RECT.size
	_go.pressed.connect(_on_go)
	# 판의 유일한 버튼이라 키보드로도 닫힌다.
	_go.grab_focus()


## 묶인 칼집 그림(계획 067). 그림 파일이 없으면 짙은 고동 도형 하나와 끈 세 겹으로 돌아간다.
func _make_scabbard() -> Control:
	var path: String = Ui.SCABBARD_UNTIED_PATH if _untied and ResourceLoader.exists(Ui.SCABBARD_UNTIED_PATH) else Ui.SCABBARD_TIED_PATH
	if ResourceLoader.exists(path):
		var art := TextureRect.new()
		art.name = "ScabbardSlot"
		art.texture = load(path) as Texture2D
		art.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		art.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		art.custom_minimum_size = SCABBARD_SIZE
		art.size = SCABBARD_SIZE
		art.mouse_filter = Control.MOUSE_FILTER_IGNORE
		return art
	var slot := Control.new()
	slot.name = "ScabbardSlot"
	slot.custom_minimum_size = SCABBARD_SIZE
	slot.size = SCABBARD_SIZE
	slot.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_add_block(slot, Rect2(52, 0, 36, 380), Ui.INK)
	_add_block(slot, Rect2(44, 0, 52, 26), Ui.DIM)
	_add_block(slot, Rect2(58, 380, 24, 20), Ui.INK)
	for y in [90.0, 180.0, 270.0]:
		_add_block(slot, Rect2(40, y, 60, 10), Ui.ACCENT)
	return slot


func _add_block(parent: Control, rect: Rect2, color: Color) -> void:
	var block := ColorRect.new()
	block.color = color
	block.position = rect.position
	block.size = rect.size
	block.mouse_filter = Control.MOUSE_FILTER_IGNORE
	parent.add_child(block)


func _on_go() -> void:
	dismissed.emit()
	var host := get_parent()
	if host is Control:
		Ui.refresh_scabbard(host)
	if host != null:
		host.remove_child(self)
	queue_free()
