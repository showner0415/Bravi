class_name DoorStrip
extends RefCounted
## 카운터의 문밖 줄(계획 R13h): 기다리는 손님의 얼굴 · 이름 · 낌새. 정적 함수만 — 상태 0.
## 흐린 카드는 "지금처럼 다 맡으면 오늘 못 만나는 손님"이다(DayState.reachable_waiting).

const Ui := preload("res://scripts/day_ui.gd")

enum Level { FACE, NAME, HINT, KIND }
## 게임은 늘 이 값이다. 판 R18의 답이 오면 이 한 줄만 바뀐다.
const DEFAULT_LEVEL := Level.HINT

const STRIP_RECT := Rect2(410, 512, 830, 72)
const UNIT_W := 200.0
const CARD_H := 66.0
const GAP := 10.0
const MAX_UNITS := 4
const FACE_SIZE := 52.0
const SMALL_FACE := 24.0
const PARTNER_SHIFT := 22.0
const DIM_MODULATE := Color(1, 1, 1, 0.6)
const PARTNER_TINT := Color(0.62, 0.62, 0.66)
## 의뢰인 그림(450x675)의 머리와 어깨 칸 — 비율(5474, 임시. 얼굴 표 장이 본다).
const FACE_REGION := Rect2(0.12, 0.0, 0.76, 0.507)
const MORE_TEXT := "뒤에 %d명"
const KIND_SEP := " — "


## 문밖 손님이 없으면 null. 있으면 parent에 붙인 띠를 돌려준다.
static func build(parent: Control, guests: Array[Commission], reachable: int, level: int = DEFAULT_LEVEL) -> Control:
	if guests.is_empty():
		return null
	var strip := Control.new()
	strip.name = "DoorStrip"
	strip.mouse_filter = Control.MOUSE_FILTER_IGNORE
	strip.position = STRIP_RECT.position
	strip.size = STRIP_RECT.size
	parent.add_child(strip)
	var total_units := 0
	for guest in guests:
		total_units += _units_of(guest)
	var overflow := total_units > MAX_UNITS
	var used := 0
	var shown := 0
	for g in guests.size():
		var units := _units_of(guests[g])
		if overflow and used + units > MAX_UNITS - 1:
			break
		var card := _card(guests[g], units, level)
		card.name = "DoorCard%d" % g
		card.position = Vector2(float(used) * (UNIT_W + GAP), 3.0)
		if g >= reachable:
			card.modulate = DIM_MODULATE
		strip.add_child(card)
		used += units
		shown += 1
	if overflow:
		var more := _more_card(guests, shown, reachable)
		more.position = Vector2(float(used) * (UNIT_W + GAP), 3.0)
		strip.add_child(more)
	return strip


## 얼굴 한 칸: 그림이 있으면 머리와 어깨를 잘라 size에 맞추고, 없으면 이름의 색 네모.
static func make_face(portrait: Texture2D, client_name: String, size: float) -> Control:
	var root := Control.new()
	root.mouse_filter = Control.MOUSE_FILTER_IGNORE
	root.custom_minimum_size = Vector2(size, size)
	root.size = Vector2(size, size)
	if portrait != null:
		var atlas := AtlasTexture.new()
		atlas.atlas = portrait
		var full := portrait.get_size()
		atlas.region = Rect2(full.x * FACE_REGION.position.x, full.y * FACE_REGION.position.y,
			full.x * FACE_REGION.size.x, full.y * FACE_REGION.size.y)
		var rect := TextureRect.new()
		rect.name = "Art"
		rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
		rect.texture = atlas
		rect.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		rect.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		rect.size = Vector2(size, size)
		root.add_child(rect)
	else:
		var block := ColorRect.new()
		block.name = "Block"
		block.mouse_filter = Control.MOUSE_FILTER_IGNORE
		block.color = Ui.client_color(client_name)
		block.size = Vector2(size, size)
		root.add_child(block)
	return root


static func _units_of(guest: Commission) -> int:
	return 2 if guest.partner != null else 1


static func _card(guest: Commission, units: int, level: int) -> Control:
	var width := float(units) * UNIT_W + float(units - 1) * GAP
	var card := Control.new()
	card.mouse_filter = Control.MOUSE_FILTER_IGNORE
	card.custom_minimum_size = Vector2(width, CARD_H)
	card.size = Vector2(width, CARD_H)
	var back := PanelContainer.new()
	back.name = "Back"
	back.mouse_filter = Control.MOUSE_FILTER_IGNORE
	back.size = card.size
	back.custom_minimum_size = card.size
	card.add_child(back)
	var face := make_face(guest.client_portrait, guest.client_name, FACE_SIZE)
	face.name = "Face0"
	face.position = Vector2(6, 7)
	card.add_child(face)
	var text_x := 6.0 + FACE_SIZE + 6.0
	var name_text := guest.client_name
	if guest.partner != null:
		var second := make_face(guest.partner.client_portrait, guest.partner.client_name, FACE_SIZE)
		second.name = "Face1"
		second.position = Vector2(6.0 + PARTNER_SHIFT, 7)
		second.modulate = PARTNER_TINT
		card.add_child(second)
		text_x += PARTNER_SHIFT
		name_text = "%s · %s" % [guest.client_name, guest.partner.client_name]
	var text_w := width - text_x - 6.0
	if level >= Level.NAME:
		var name_label := Ui.add_label(card, name_text, 14, Ui.DIM)
		name_label.name = "Name"
		# 한 칸 카드에 안 드는 긴 이름("바르톨로의 누이 이네스")은 끝 낱말만 — 잘린 이름 둘이 같아 보였다.
		var font := name_label.get_theme_font("font")
		if guest.partner == null and font != null and font.get_string_size(name_text, HORIZONTAL_ALIGNMENT_LEFT, -1, 14).x > text_w:
			name_label.text = name_text.get_slice(" ", name_text.get_slice_count(" ") - 1)
		name_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
		name_label.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
		name_label.position = Vector2(text_x, 3)
		name_label.size = Vector2(text_w, 20)
	var line := ""
	var line_name := "Hint"
	if level == Level.HINT:
		line = guest.door_hint
	elif level == Level.KIND:
		line_name = "Kind"
		var compact := guest.describe_compact()
		if not compact.is_empty():
			line = compact[0].split(KIND_SEP)[0]
	if line != "":
		var label := Ui.add_wrapped(card, line, 14, Ui.ACCENT if level == Level.KIND else Color.WHITE)
		label.name = line_name
		label.mouse_filter = Control.MOUSE_FILTER_IGNORE
		label.max_lines_visible = 2
		label.position = Vector2(text_x, 24)
		label.size = Vector2(text_w, 40)
	return card


## 넷째 칸: 남은 손님 작은 얼굴 셋까지와 "뒤에 N명". 얼굴마다 흐림 규칙을 따른다.
static func _more_card(guests: Array[Commission], first: int, reachable: int) -> Control:
	var card := Control.new()
	card.name = "DoorMore"
	card.mouse_filter = Control.MOUSE_FILTER_IGNORE
	card.custom_minimum_size = Vector2(UNIT_W, CARD_H)
	card.size = Vector2(UNIT_W, CARD_H)
	var back := PanelContainer.new()
	back.name = "Back"
	back.mouse_filter = Control.MOUSE_FILTER_IGNORE
	back.size = card.size
	back.custom_minimum_size = card.size
	card.add_child(back)
	var left := guests.size() - first
	for k in mini(left, 3):
		var guest := guests[first + k]
		var small := make_face(guest.client_portrait, guest.client_name, SMALL_FACE)
		small.name = "MoreFace%d" % k
		small.position = Vector2(8.0 + float(k) * (SMALL_FACE + 6.0), 8)
		if first + k >= reachable:
			small.modulate = DIM_MODULATE
		card.add_child(small)
	var text := Ui.add_label(card, MORE_TEXT % left, 14, Ui.DIM)
	text.name = "MoreText"
	text.mouse_filter = Control.MOUSE_FILTER_IGNORE
	text.position = Vector2(10, 38)
	text.size = Vector2(UNIT_W - 20.0, 22)
	return card
