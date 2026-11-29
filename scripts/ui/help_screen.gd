class_name HelpOverlay
extends Control
## 처음 화면의 도움말(계획 063). 내용은 help_book.gd, 이 화면은 꼴만 안다. 꼴 둘은 1부의 목업용이고 고른 하나만 남긴다.
## 설정 화면의 덮개 꼴을 따른다: 열 때마다 새로 짓고(결정 521), 닫으면 closed를 내고 떼고 queue_free.

signal closed

const Ui := preload("res://scripts/day_ui.gd")
const HelpBook := preload("res://scripts/ui/help_book.gd")

## 바닥 620은 062의 기준 그대로, 폭은 탭 여섯(160 x 6 + 사이 10 x 5 = 1010)이 안쪽 1036에 들게 넓혔다(결정 1526).
const HELP_RECT := Rect2(100, 40, 1080, 580)
const TITLE_TEXT := "도움말"
const CLOSE_TEXT := "돌아간다"
const TAB_SIZE := Vector2(160, 44)
const BODY_FONT := 20

## &"tabs"(쪽마다 탭) 또는 &"scroll"(한 판을 스크롤).
var form := &"tabs"

var _pages: Array = []
var _tabs: Array[Button] = []
var _tab_group := ButtonGroup.new()
var _body: VBoxContainer


static func open(parent: Control, p_form := &"tabs") -> HelpOverlay:
	var screen := HelpOverlay.new()
	screen.form = p_form
	# 붙이기 전에 앵커를 둔다: _ready 안에서 두면 배경이 크기 0으로 그려진다(설정 화면과 같다).
	screen.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	parent.add_child(screen)
	return screen


func _ready() -> void:
	name = "HelpScreen"
	# 아래 버튼의 클릭을 막는다(결정 314).
	mouse_filter = Control.MOUSE_FILTER_STOP
	Ui.add_background(self)
	_pages = HelpBook.default_pages()

	var column := Ui.add_panel(self, HELP_RECT, 14)
	Ui.add_title(column, TITLE_TEXT, 28)
	if form == &"scroll":
		var scroll := ScrollContainer.new()
		scroll.name = "HelpScroll"
		scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
		scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
		column.add_child(scroll)
		_body = VBoxContainer.new()
		_body.name = "HelpBody"
		_body.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		_body.add_theme_constant_override("separation", 8)
		scroll.add_child(_body)
		for page: Dictionary in _pages:
			Ui.add_title(_body, page["title"], 24)
			_fill(page)
	else:
		var tab_row := HBoxContainer.new()
		tab_row.name = "HelpTabRow"
		tab_row.add_theme_constant_override("separation", 10)
		column.add_child(tab_row)
		for i in _pages.size():
			var page: Dictionary = _pages[i]
			var tab := Ui.add_button(tab_row, page["title"], BODY_FONT, "HelpTab" + String(page["key"]).capitalize())
			tab.toggle_mode = true
			tab.button_group = _tab_group
			tab.custom_minimum_size = TAB_SIZE
			tab.pressed.connect(_select_page.bind(i))
			_tabs.append(tab)
		_body = VBoxContainer.new()
		_body.name = "HelpBody"
		_body.add_theme_constant_override("separation", 8)
		column.add_child(_body)
		_select_page(0)

	var close := Ui.add_button(self, CLOSE_TEXT, 20, "HelpClose")
	close.position = Vector2(540, 636)
	close.size = Vector2(200, 54)
	close.pressed.connect(_close)
	# Space·Enter가 아래의 버튼을 누르지 않게 초점을 닫기 버튼에 둔다.
	close.grab_focus()


func _select_page(index: int) -> void:
	# 신호만 보낸 호출에서도 고른 탭 하나만 눌린 모습 — set_pressed_no_signal은 묶음의 다른 버튼을 풀지 않는다.
	for i in _tabs.size():
		_tabs[i].set_pressed_no_signal(i == index)
	for child in _body.get_children():
		_body.remove_child(child)
		child.queue_free()
	_fill(_pages[index])


## 쪽의 절마다 머리와 "· 항목"을 몸에 붙인다.
func _fill(page: Dictionary) -> void:
	for section: Dictionary in page["sections"]:
		var items: Array = section["items"]
		if items.is_empty():
			continue
		Ui.add_panel_head(_body, section["head"])
		for item: String in items:
			Ui.add_wrapped(_body, "· " + item, BODY_FONT)


func _close() -> void:
	closed.emit()
	var parent := get_parent()
	if parent != null:
		parent.remove_child(self)
	queue_free()


func _unhandled_input(event: InputEvent) -> void:
	if visible and event.is_action_pressed(&"ui_cancel"):
		# _close가 트리에서 떼기 전에 뷰포트를 쥔다.
		var viewport := get_viewport()
		_close()
		viewport.set_input_as_handled()
