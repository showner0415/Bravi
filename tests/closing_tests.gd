extends RefCounted
## T315~T319: 폐점을 장부 쪽과 가게 쪽으로 가르고 잠긴 물건을 줄로 세운다(계획 R03d, 결정 1262~1279).
## 손으로 만든 하루는 물건 · 잠금 · 소지금을 직접 적는다(데이터를 바꿔도 셈이 흔들리지 않게). 실제 값은 T318 · T319가 .tres에서 읽는다.
## 화면은 붙인 뒤 구조와 최소 크기만 읽는다 — 러너는 동기라 컨테이너가 자식을 놓기 전이다(놓인 자리가 아니라 상수와 글꼴로 잰다).

const Session := preload("res://scripts/game_session.gd")
const Ui := preload("res://scripts/day_ui.gd")
const Closing := preload("res://scripts/economy/closing.gd")
const Inj := preload("res://tests/injury_tests.gd")
const App := preload("res://tests/apprentice_tests.gd")

const CATALOG_PATH := "res://data/upgrade_catalog.tres"
const UPGRADE_DIR := "res://data/upgrades"
const EVENT_FLAG := "event.injury_duel_lost"
const NEVER_FLAG := "test.never_set"
const WARD_PROPERTY := &"injury_duel_wards"
const SCREEN := Rect2(0, 0, 1280, 720)
const STEPS: Array[int] = [54, 46, 34, 28, 24, 20, 18, 16, 14]
const RECT_NAMES: Array[String] = ["Quit", "ToShop", "ToResult", "Proceed", "SavedNote", "ReputationLedger"]
const FORBIDDEN_WORDS: Array[String] = ["다치", "부상", "결투"]

var _tree: SceneTree
var _inj := Inj.new()
var _app := App.new()


func list(tree: SceneTree) -> Array:
	_tree = tree
	_inj.list(tree)
	return [
		{"id": "T315", "name": "쪽과 흐름: 장부 쪽이 먼저, 앞 버튼 · 곁 버튼, 건너뛰기 · 돌아가기, 포커스, Esc, 저장 열쇠", "fn": t315_pages},
		{"id": "T316", "name": "잠긴 줄: 목록 전부가 줄, 꺼진 버튼 · 값 없음 · 효과 숨김, 열린 날의 꼬리, 안내 셋", "fn": t316_locked},
		{"id": "T317", "name": "자리: 버튼 폭 · 설명 한 줄 · 판 높이 · 칸이 겹치지 않음 · 글자 크기", "fn": t317_layout},
		{"id": "T318", "name": "데이터: lock_note 칸 · 잠긴 글의 말 · 글 상수 · 저장 열쇠", "fn": t318_data},
		{"id": "T319", "name": "실제 가게: 1일차 잠긴 줄, 다쳐서 열린 줄, 다음 날, 되돌린 가게, 다섯을 다 가진 날", "fn": t319_real},
		{"id": "T445", "name": "가게의 갈래 탭: 탭 셋 · 사본 목록엔 없음 · 탭마다 그 줄만 · 열 때의 탭 · 하루치만 살 수 있는 밤의 앞 버튼 · 하루치의 샀다 · 값", "fn": t445_tabs},
		{"id": "T448", "name": "장부 쪽의 견습 줄: H 없음은 그대로 · 맡은 일은 MissedLine 꼬리와 수입 · 임대료 줄 · 쉰 날의 한 줄 · 낮에 열린 견습 탭", "fn": t448_apprentice},
	]


func cleanup() -> void:
	_inj.cleanup()
	_inj = null
	_app = null
	_tree = null


# ================================================================ 도우미

func _ok(errs: Array[String]) -> String:
	return "OK" if errs.is_empty() else " / ".join(errs)


func _expect(errs: Array[String], cond: bool, msg: String) -> void:
	if not cond:
		errs.append(msg)


## 소지금과 잠금만 다른 손으로 만든 물건. 효과는 팁 덧붙임이라 아무 규칙과도 부딪히지 않는다.
func _item(item_id: StringName, unlock := "", note := "", desc := "") -> UpgradeData:
	var item := UpgradeData.new()
	item.id = item_id
	item.display_name = "물건 %s" % item_id
	item.description = desc if desc != "" else "효과 설명 %s" % item_id
	item.price = 50
	item.target = UpgradeData.Target.ECONOMY
	item.property = &"tip_bonus_percent"
	item.amount = 10.0
	item.unlock_flag = unlock
	item.lock_note = note
	return item


func _catalog_of(items: Array) -> UpgradeCatalog:
	var typed: Array[UpgradeData] = []
	for item in items:
		typed.append(item as UpgradeData)
	var catalog := UpgradeCatalog.new()
	catalog.upgrades = typed
	return catalog


## 손으로 만든 하루를 폐점까지 민다. lost면 첫 판을 져서(걸리는 부상) 표시 물건이 그 폐점에 열린다.
func _day(items: Array, money: int, lost := false, owned_ids: Array = []) -> DayState:
	var day := DayState.new(_inj.call("_rules", [1], 3) as EconomyRules, _inj.call("_data", _inj.call("_fixeds", 5)) as DayData,
		_catalog_of(items) if not items.is_empty() else null)
	if lost:
		_inj.call("_take", day, _inj.call("_lost"))
	for owned_id in owned_ids:
		day.owned.append(StringName(owned_id))
	_inj.call("_to_closing", day, _inj.call("_calm"))
	day.money = money
	return day


func _spawn(day: DayState) -> Node:
	return _inj.call("_spawn", Session.CLOSING_PATH, day) as Node


func _node(screen: Node, node_name: String) -> Control:
	return screen.find_child(node_name, true, false) as Control


func _shown(screen: Node, node_name: String) -> bool:
	var control := _node(screen, node_name)
	return control != null and control.is_visible_in_tree()


func _under(screen: Node, page_name: String, node_name: String) -> bool:
	var page := _node(screen, page_name)
	var control := _node(screen, node_name)
	return page != null and control != null and page.is_ancestor_of(control)


func _text(screen: Node, node_name: String) -> String:
	var control := _node(screen, node_name)
	return String(control.get("text")) if control != null else "<없음>"


func _press(screen: Node, node_name: String) -> bool:
	var button := _node(screen, node_name) as Button
	if button == null or not button.is_visible_in_tree() or button.disabled:
		return false
	button.pressed.emit()
	return true


func _page(screen: Node) -> int:
	return int(screen.get("page"))


func _buy_buttons(screen: Node) -> Array[Button]:
	var out: Array[Button] = []
	for node in screen.find_children("Buy_*", "Button", true, false):
		out.append(node as Button)
	return out


func _button_texts(screen: Node) -> Array[String]:
	var out: Array[String] = []
	for button in _buy_buttons(screen):
		out.append(button.text)
		out.append(_text(screen, "Desc_%s" % String(button.name).trim_prefix("Buy_")))
	return out


## 지금 쪽만 보이는가.
func _on_page(errs: Array[String], screen: Node, shop: bool, tag: String) -> void:
	_expect(errs, _shown(screen, "ResultPage") == not shop and _shown(screen, "ShopPage") == shop,
		"%s 쪽이 '%s'이 아님 (장부 %s · 가게 %s)" % [tag, "가게" if shop else "장부", str(_shown(screen, "ResultPage")), str(_shown(screen, "ShopPage"))])
	_expect(errs, _page(screen) == (Closing.Page.SHOP if shop else Closing.Page.RESULT), "%s page 값이 어긋남" % tag)


## 포커스를 가진 버튼은 없거나 이 화면에서 보이는 쪽의 것이다(결정 1265 — 숨은 쪽에 포커스를 주지 않는다).
func _focus_ok(errs: Array[String], screen: Node, tag: String) -> void:
	var owner := _tree.root.gui_get_focus_owner()
	_expect(errs, owner == null or (screen.is_ancestor_of(owner) and owner.is_visible_in_tree()),
		"⑫ %s 포커스가 숨은 노드 %s에 있음" % [tag, owner.name if owner != null else ""])


func _focused_name() -> String:
	var owner := _tree.root.gui_get_focus_owner()
	return String(owner.name) if owner != null else ""


func _rect_of(control: Control) -> Rect2:
	return Rect2(control.position, control.size)


func _text_width(control: Control, text: String, font_size: int) -> float:
	return control.get_theme_font("font").get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, font_size).x


## 보이는 Quit · ToShop · ToResult · Proceed · SavedNote · ReputationLedger의 칸이 화면 안이고 서로 겹치지 않는다.
func _rects_ok(errs: Array[String], screen: Node, tag: String) -> void:
	var rects: Array[Rect2] = []
	var names: Array[String] = []
	for node_name in RECT_NAMES:
		var control := _node(screen, node_name)
		if control == null or not control.is_visible_in_tree():
			continue
		var rect := _rect_of(control)
		_expect(errs, SCREEN.encloses(rect), "④ %s %s의 칸 %s가 화면 밖" % [tag, node_name, str(rect)])
		for i in rects.size():
			_expect(errs, not rects[i].intersects(rect), "④ %s %s와 %s의 칸이 겹침 (%s · %s)" % [tag, names[i], node_name, str(rects[i]), str(rect)])
		rects.append(rect)
		names.append(node_name)


# ================================================================ T315

func t315_pages() -> String:
	var errs: Array[String] = []
	var open := _item(&"t_open")
	var lock_a := _item(&"t_lock_a", EVENT_FLAG, "작은 글")
	var lock_b := _item(&"t_lock_b", NEVER_FLAG)
	var items := [open, lock_a, lock_b]

	# ① 붙이면 장부 쪽만 보이고, 줄은 제 쪽 아래에 있다
	var day := _day(items, 200)
	var closing := _spawn(day)
	closing.call("refresh_saved_note", day.day_number + 1)
	_on_page(errs, closing, false, "① 열릴 때")
	for page_name in ["ResultPage", "ShopPage"]:
		var page := _node(closing, page_name)
		_expect(errs, page != null and page.get_parent() == closing and page.mouse_filter == Control.MOUSE_FILTER_IGNORE,
			"① %s가 뿌리의 직접 자식이 아니거나 mouse_filter가 IGNORE가 아님" % page_name)
	for node_name in ["LedgerIncome", "LedgerRent", "LedgerMedical", "LedgerProfit", "LedgerMoney", "BookPanel"]:
		_expect(errs, _under(closing, "ResultPage", node_name), "① %s가 ResultPage 아래에 없음" % node_name)
	for node_name in ["Money", "ShopHint", "ShopPanel", "Buy_t_open", "Desc_t_open"]:
		_expect(errs, _under(closing, "ShopPage", node_name), "① %s가 ShopPage 아래에 없음" % node_name)
	for node_name in ["Header", "Quit", "SavedNote", "ToShop", "ToResult", "Proceed"]:
		var outside := _node(closing, node_name)
		_expect(errs, outside != null and outside.get_parent() == closing, "① %s가 뿌리의 직접 자식이 아님" % node_name)
	_expect(errs, _shown(closing, "Header") and _shown(closing, "Quit") and _shown(closing, "SavedNote"), "① 장부 쪽에서 Header · Quit · SavedNote가 안 보임")

	# ② 살 것이 있는 날: 앞 버튼은 ToShop
	_expect(errs, day.has_buyable() and day.unlocked_today().is_empty(), "② 준비: 살 것 있음 · 오늘 열린 것 없음이 아님")
	var to_shop := _node(closing, "ToShop") as Button
	_expect(errs, to_shop != null and to_shop.is_visible_in_tree() and _rect_of(to_shop) == Closing.FRONT_RECT and to_shop.theme_type_variation == &"PrimaryButton"
		and to_shop.text == Closing.TO_SHOP_BUY_TEXT, "② ToShop이 앞 칸 · 주 버튼 · '가게를 본다'가 아님 ('%s' %s)" % [_text(closing, "ToShop"), str(_rect_of(to_shop)) if to_shop != null else ""])
	_expect(errs, not _shown(closing, "Proceed") and not _shown(closing, "ToResult"), "② 장부 쪽에 Proceed나 ToResult가 보임")
	_expect(errs, _focused_name() == "ToShop", "② ToShop에 포커스가 없음 ('%s')" % _focused_name())
	_focus_ok(errs, closing, "②")
	_rects_ok(errs, closing, "② 장부 쪽")

	# ③ ToShop 뒤: 가게 쪽만
	closing.set("_opened_msec", 0)
	_expect(errs, _press(closing, "ToShop"), "③ ToShop을 누르지 못함")
	_on_page(errs, closing, true, "③ ToShop 뒤")
	var proceed := _node(closing, "Proceed") as Button
	var to_result := _node(closing, "ToResult") as Button
	_expect(errs, proceed != null and proceed.is_visible_in_tree() and _rect_of(proceed) == Closing.FRONT_RECT and proceed.text == Closing.PROCEED_TEXT,
		"③ 가게 쪽의 Proceed가 앞 칸 '다음 날을 연다'가 아님")
	_expect(errs, to_result != null and to_result.is_visible_in_tree() and _rect_of(to_result) == Closing.SIDE_RECT and to_result.text == Closing.TO_RESULT_TEXT,
		"③ 가게 쪽의 ToResult가 곁 칸 '장부를 다시 본다'가 아님")
	_expect(errs, not _shown(closing, "ToShop"), "③ 가게 쪽에 ToShop이 보임")
	_expect(errs, _focused_name() == "", "③ 살 것이 있는 가게 쪽에 포커스가 있음 ('%s')" % _focused_name())
	_expect(errs, int(closing.get("_opened_msec")) > 0, "③ 쪽을 넘겼는데 도착 가드의 시각이 새로 적히지 않음")
	_expect(errs, _shown(closing, "Header") and _shown(closing, "Quit") and _shown(closing, "SavedNote"), "③ 가게 쪽에서 Header · Quit · SavedNote가 안 보임")
	_focus_ok(errs, closing, "③")
	_rects_ok(errs, closing, "③ 가게 쪽")

	# ④ 돌아가기
	closing.set("_opened_msec", 0)
	_expect(errs, _press(closing, "ToResult"), "④ ToResult를 누르지 못함")
	_on_page(errs, closing, false, "④ ToResult 뒤")
	_expect(errs, _shown(closing, "ToShop") and _text(closing, "ToShop") == Closing.TO_SHOP_BUY_TEXT and not _shown(closing, "Proceed") and not _shown(closing, "ToResult")
		and _focused_name() == "ToShop", "④ 돌아온 장부 쪽이 ②의 꼴이 아님 (포커스 '%s')" % _focused_name())
	_expect(errs, int(closing.get("_opened_msec")) > 0, "④ 돌아올 때 가드의 시각이 새로 적히지 않음")
	_focus_ok(errs, closing, "④")

	# ⑥ 가게 쪽에서 마지막 살 것을 사면 Proceed에 포커스, 돌아가면 ⑤의 꼴
	_press(closing, "ToShop")
	_expect(errs, _press(closing, "Buy_t_open") and day.owns(open) and not day.has_buyable(), "⑥ 마지막 살 것을 사지 못함")
	_expect(errs, _focused_name() == "Proceed", "⑥ 다 산 뒤 Proceed에 포커스가 없음 ('%s')" % _focused_name())
	_focus_ok(errs, closing, "⑥")
	_press(closing, "ToResult")
	_expect(errs, _shown(closing, "Proceed") and _rect_of(_node(closing, "Proceed")) == Closing.FRONT_RECT and _focused_name() == "Proceed",
		"⑥ 사고 돌아온 장부 쪽에 Proceed(앞 칸 · 포커스)가 없음")
	_expect(errs, _shown(closing, "ToShop") and _rect_of(_node(closing, "ToShop")) == Closing.SIDE_RECT and _text(closing, "ToShop") == Closing.TO_SHOP_LOOK_TEXT
		and (_node(closing, "ToShop") as Button).theme_type_variation != &"PrimaryButton", "⑥ 사고 돌아온 장부 쪽의 ToShop이 곁 칸 · 보통 버튼 · '가게를 둘러본다'가 아님")
	closing.free()

	# ⑤ 살 것이 없는 날(소지금 0): 장부 쪽에 Proceed가 앞 칸, ToShop이 곁 칸
	day = _day(items, 0)
	closing = _spawn(day)
	_expect(errs, not day.has_buyable() and day.unlocked_today().is_empty(), "⑤ 준비: 살 것 없음 · 오늘 열린 것 없음이 아님")
	_expect(errs, _shown(closing, "Proceed") and _rect_of(_node(closing, "Proceed")) == Closing.FRONT_RECT and _focused_name() == "Proceed",
		"⑤ 살 것이 없는 장부 쪽에 Proceed(앞 칸 · 포커스)가 없음 ('%s')" % _focused_name())
	_expect(errs, _shown(closing, "ToShop") and _rect_of(_node(closing, "ToShop")) == Closing.SIDE_RECT and _text(closing, "ToShop") == Closing.TO_SHOP_LOOK_TEXT
		and (_node(closing, "ToShop") as Button).theme_type_variation != &"PrimaryButton", "⑤ ToShop이 곁 칸 · 보통 버튼 · '가게를 둘러본다'가 아님")
	_expect(errs, not _shown(closing, "ToResult"), "⑤ 장부 쪽에 ToResult가 보임")
	_focus_ok(errs, closing, "⑤")
	_rects_ok(errs, closing, "⑤ 장부 쪽")
	_press(closing, "ToShop")
	_on_page(errs, closing, true, "⑤ 가게를 둘러본 뒤")
	_expect(errs, _focused_name() == "Proceed", "⑤ 살 것 없는 가게 쪽에서 Proceed에 포커스가 없음 ('%s')" % _focused_name())
	_focus_ok(errs, closing, "⑤ 가게")
	_rects_ok(errs, closing, "⑤ 가게 쪽")
	# ⑧ 가게 쪽의 Proceed가 다음 날로 넘긴다
	_expect(errs, _press(closing, "Proceed") and day.day_number == 2 and day.phase == DayState.Phase.COUNTER, "⑧ 가게 쪽의 Proceed 뒤 2일차 카운터가 아님")
	closing.free()

	# ⑦ 오늘 열린 물건이 있는 날(소지금 0이어도): 앞 버튼이 "새 물건을 본다"
	day = _day(items, 0, true)
	closing = _spawn(day)
	_expect(errs, day.unlocked_today() == [lock_a.id] and not day.has_buyable(), "⑦ 준비: 오늘 열린 %s · 살 것 %s (기대 [t_lock_a] · 없음)" % [str(day.unlocked_today()), str(day.has_buyable())])
	_expect(errs, _shown(closing, "ToShop") and _rect_of(_node(closing, "ToShop")) == Closing.FRONT_RECT and _text(closing, "ToShop") == Closing.TO_SHOP_NEW_TEXT
		and (_node(closing, "ToShop") as Button).theme_type_variation == &"PrimaryButton", "⑦ 앞 버튼이 '새 물건을 본다'(앞 칸 · 주 버튼)가 아님 ('%s')" % _text(closing, "ToShop"))
	_expect(errs, not _shown(closing, "Proceed") and _focused_name() == "ToShop", "⑦ 장부 쪽에 Proceed가 보이거나 ToShop에 포커스가 없음 ('%s')" % _focused_name())
	_focus_ok(errs, closing, "⑦")
	_rects_ok(errs, closing, "⑦ 장부 쪽")
	closing.free()

	# ⑨ 두 쪽 모두 Esc는 "잠깐"이고 닫으면 그 쪽 그대로
	day = _day(items, 200)
	closing = _spawn(day)
	for on_shop in [false, true]:
		if on_shop:
			_press(closing, "ToShop")
		var esc := InputEventAction.new()
		esc.action = &"ui_cancel"
		esc.pressed = true
		closing.call("_unhandled_input", esc)
		var menu := closing.get_node_or_null(^"PauseMenu")
		_expect(errs, menu != null, "⑨ %s 쪽에서 Esc가 '잠깐'을 열지 않음" % ("가게" if on_shop else "장부"))
		if menu != null:
			menu.call("_dismiss", true)
		_expect(errs, closing.get_node_or_null(^"PauseMenu") == null, "⑨ 닫았는데 PauseMenu가 남음")
		_on_page(errs, closing, on_shop, "⑨ 닫은 뒤")
	closing.free()

	# ⑩ 목록 없는 하루: 장부 쪽 Proceed에 포커스, 가게 쪽에 "살 것이 없다"
	day = _day([], 200)
	closing = _spawn(day)
	_expect(errs, _shown(closing, "Proceed") and _focused_name() == "Proceed", "⑩ 목록 없는 하루의 장부 쪽 Proceed에 포커스가 없음 ('%s')" % _focused_name())
	_press(closing, "ToShop")
	_expect(errs, Ui.all_text(_node(closing, "ShopPage")).contains("살 것이 없다") and _buy_buttons(closing).is_empty(), "⑩ 목록 없는 가게 쪽에 '살 것이 없다'만 있어야 함")
	_focus_ok(errs, closing, "⑩")
	closing.free()

	# ⑪ 저장의 열쇠는 일곱, 가게 쪽에서 뗀 뒤 다시 붙이면 장부 쪽
	day = _day(items, 200)
	closing = _spawn(day)
	_press(closing, "ToShop")
	_expect(errs, (day.saved_state() as Dictionary).keys().size() == 7, "⑪ saved_state의 열쇠 %d개 (기대 7)" % (day.saved_state() as Dictionary).keys().size())
	closing.free()
	closing = _spawn(day)
	_on_page(errs, closing, false, "⑪ 다시 붙인 폐점")
	closing.free()

	# 돌려보낸 손님의 줄은 장부 쪽 아래
	var declined_day := DayState.new(_inj.call("_rules", [1], 3) as EconomyRules,
		_inj.call("_data", [_inj.call("_fixed", "가", ""), _inj.call("_fixed", "나", "그럼 됐소")]) as DayData, _catalog_of(items))
	_inj.call("_to_closing", declined_day, null)
	closing = _spawn(declined_day)
	_expect(errs, _under(closing, "ResultPage", "DeclinedNames") and _under(closing, "ResultPage", "DeclinedLine"), "① 돌려보낸 손님의 줄이 ResultPage 아래에 없음")
	closing.free()
	return _ok(errs)


# ================================================================ T316

func t316_locked() -> String:
	var errs: Array[String] = []
	var open := _item(&"t_open")
	var lock_a := _item(&"t_lock_a", EVENT_FLAG, "작은 글", "비밀 효과 가")
	var lock_b := _item(&"t_lock_b", NEVER_FLAG, "", "비밀 효과 나")
	var items := [open, lock_a, lock_b]

	# ① 열리기 전: 줄은 목록 전부, 잠긴 줄은 꺼진 버튼 · 값 없음 · 효과 숨김
	var day := _day(items, 200)
	var closing := _spawn(day)
	var buttons := _buy_buttons(closing)
	var names: Array[String] = []
	for button in buttons:
		names.append(String(button.name))
	_expect(errs, names == ["Buy_t_open", "Buy_t_lock_a", "Buy_t_lock_b"], "① Buy_ 버튼의 차례 %s (기대 목록 전부)" % str(names))
	for locked: UpgradeData in [lock_a, lock_b]:
		var button := _node(closing, "Buy_%s" % locked.id) as Button
		_expect(errs, button != null and button.disabled and button.text == "%s — 값 %d" % [locked.display_name, locked.price],
			"① [%s] 잠긴 버튼이 꺼진 '이름 — 값 N'이 아님 '%s'" % [locked.id, button.text if button != null else "없음"])
		var want := Closing.LOCKED_PREFIX + (locked.lock_note if locked.lock_note != "" else Closing.LOCKED_NOTE_COMMON)
		_expect(errs, _text(closing, "Desc_%s" % locked.id) == want, "① [%s] 설명 자리 '%s' (기대 '%s')" % [locked.id, _text(closing, "Desc_%s" % locked.id), want])
		_expect(errs, not _text(closing, "Desc_%s" % locked.id).contains(locked.description), "① [%s] 설명 자리에 효과 설명이 있음" % locked.id)
		_expect(errs, not Ui.all_text(closing).contains(locked.description), "① [%s] 효과 설명이 화면에 있음" % locked.id)
		var money := day.money
		var owned_count := day.owned.size()
		if button != null:
			button.pressed.emit()
		_expect(errs, day.money == money and day.owned.size() == owned_count and not day.owns(locked), "① [%s] 잠긴 버튼의 신호가 day를 바꿈" % locked.id)
	var open_button := _node(closing, "Buy_t_open") as Button
	_expect(errs, open_button != null and not open_button.disabled and open_button.text == "%s — 값 %d" % [open.display_name, open.price]
		and _text(closing, "Desc_t_open") == open.description, "① 열린 물건의 줄이 '이름 — 값 N' · 효과 설명이 아님 '%s'" % _text(closing, "Buy_t_open"))
	# ⑥ 잠긴 줄이 선 화면에서도 shop_upgrades()는 열린 것만이다
	_expect(errs, day.shop_upgrades().size() == 1 and day.shop_upgrades()[0] == open and day.catalog.upgrades.size() == 3, "⑥ shop_upgrades()가 열린 것만이 아님 (%d개)" % day.shop_upgrades().size())
	closing.free()

	# ② 잠긴 것만 남은 날
	day = _day([lock_a, lock_b], 200)
	closing = _spawn(day)
	_expect(errs, not day.has_buyable() and _shown(closing, "Proceed") and _text(closing, "ToShop") == Closing.TO_SHOP_LOOK_TEXT, "② 잠긴 것만 남은 날의 장부 쪽이 '살 것 없음'의 꼴이 아님")
	_press(closing, "ToShop")
	_expect(errs, _text(closing, "ShopHint") == Closing.SHOP_HINT_DONE, "② 잠긴 것만 남은 날의 안내 '%s' (기대 다 샀다 꼴)" % _text(closing, "ShopHint"))
	closing.free()

	# ③ 열린 폐점: 값 · 새 글 꼬리 · 설명 == description, 소지금이 되면 살 수 있다. 다음 날의 폐점에는 꼬리가 없다
	day = _day(items, 0, true)
	closing = _spawn(day)
	var new_button := _node(closing, "Buy_t_lock_a") as Button
	_expect(errs, new_button != null and new_button.text == "%s — 값 %d%s" % [lock_a.display_name, lock_a.price, Closing.NEW_ITEM_TAIL] and new_button.disabled,
		"③ 열린 날의 새 물건 글 '%s' (기대 값 + 새 글 꼬리, 소지금 0이라 꺼짐)" % (new_button.text if new_button != null else "없음"))
	_expect(errs, _text(closing, "Desc_t_lock_a") == lock_a.description, "③ 열린 물건의 설명 자리가 description이 아님")
	_expect(errs, _text(closing, "Desc_t_lock_b").begins_with(Closing.LOCKED_PREFIX) and (_node(closing, "Buy_t_lock_b") as Button).disabled, "③ 열리지 않은 물건은 잠긴 채여야 함")
	day.money = lock_a.price
	closing.call("refresh_shop")
	_expect(errs, not (_node(closing, "Buy_t_lock_a") as Button).disabled and day.can_buy(lock_a), "③ 소지금이 값이 되어도 살 수 없음")
	closing.free()
	day.next_day()
	_inj.call("_to_closing", day, _inj.call("_calm"))
	day.money = 200
	closing = _spawn(day)
	_expect(errs, not _text(closing, "Buy_t_lock_a").contains(Closing.NEW_ITEM_TAIL) and _text(closing, "Buy_t_lock_a") == "%s — 값 %d" % [lock_a.display_name, lock_a.price],
		"③ 다음 날의 폐점에 새 글 꼬리가 있음 '%s'" % _text(closing, "Buy_t_lock_a"))
	closing.free()

	# ④ 잠겼지만 이미 가진 물건(옛 저장): 샀다 · 효과 설명
	day = _day(items, 200, false, ["t_lock_b"])
	closing = _spawn(day)
	var owned_button := _node(closing, "Buy_t_lock_b") as Button
	_expect(errs, owned_button != null and owned_button.disabled and owned_button.text == "%s — 샀다" % lock_b.display_name and _text(closing, "Desc_t_lock_b") == lock_b.description,
		"④ 잠겼지만 가진 물건의 줄이 '샀다' · 효과 설명이 아님 '%s'" % (owned_button.text if owned_button != null else "없음"))
	closing.free()

	# ⑤ 안내의 세 꼴과 목록이 빌 때의 숨음
	var hint_cases := [
		["살 것이 있다", [open], 100, [], Closing.SHOP_HINT],
		["못 산다", [open], 0, [], Closing.SHOP_HINT_BROKE],
		["다 샀다", [open], 100, ["t_open"], Closing.SHOP_HINT_DONE],
	]
	for entry in hint_cases:
		var hint_day := _day(entry[1], entry[2], false, entry[3])
		var hint_screen := _spawn(hint_day)
		_press(hint_screen, "ToShop")
		_expect(errs, _text(hint_screen, "ShopHint") == entry[4] and (_node(hint_screen, "ShopHint") as Label).visible, "⑤ [%s] 안내 '%s' (기대 '%s')" % [entry[0], _text(hint_screen, "ShopHint"), entry[4]])
		hint_screen.free()
	var empty_screen := _spawn(_day([], 100))
	_press(empty_screen, "ToShop")
	_expect(errs, not (_node(empty_screen, "ShopHint") as Label).visible, "⑤ 목록이 빈 가게에 안내가 보임")
	empty_screen.free()
	return _ok(errs)


# ================================================================ T317

func t317_layout() -> String:
	var errs: Array[String] = []
	var catalog := load(CATALOG_PATH) as UpgradeCatalog
	var real_items: Array = catalog.upgrades.duplicate()

	# ①②③ 실제 목록 · 글꼴: 구조와 최소 크기로 잰다
	var states: Array = []
	for lost in [false, true]:
		var day := _real_day()
		if lost:
			_inj.call("_take", day, _inj.call("_lost"))
		_inj.call("_to_closing", day, _inj.call("_calm"))
		states.append(_spawn(day))
	var all_owned := _real_day()
	for item in real_items:
		all_owned.owned.append((item as UpgradeData).id)
	_inj.call("_to_closing", all_owned, _inj.call("_calm"))
	states.append(_spawn(all_owned))
	var six_items := real_items.duplicate()
	var sixth := _item(&"t_sixth", "", "", (real_items[0] as UpgradeData).description)
	# 사본 한 줄은 가장 긴 탭의 갈래에 얹어 탭 높이의 최악을 잰다(결정 2668).
	var branch_counts := {}
	for item in real_items:
		var item_branch: int = (item as UpgradeData).branch
		branch_counts[item_branch] = int(branch_counts.get(item_branch, 0)) + 1
	var longest_branch: int = sixth.branch
	for branch_key in branch_counts:
		if int(branch_counts[branch_key]) > int(branch_counts.get(longest_branch, 0)):
			longest_branch = branch_key
	sixth.branch = longest_branch as UpgradeData.Branch
	six_items.append(sixth)
	states.append(_spawn(_day(six_items, 999)))
	for screen: Node in states:
		var buttons := _buy_buttons(screen)
		var parent_of_branch := {}
		for button in buttons:
			# 같은 탭의 줄은 같은 부모(결정 2668)
			var button_branch := -1
			for item in six_items:
				if "Buy_%s" % String((item as UpgradeData).id) == String(button.name):
					button_branch = (item as UpgradeData).branch
			if not parent_of_branch.has(button_branch):
				parent_of_branch[button_branch] = button.get_parent().get_parent()
			_expect(errs, button.custom_minimum_size.x == Closing.BUY_BUTTON_WIDTH and (button.size_flags_horizontal & Control.SIZE_EXPAND) == 0
				and button.get_index() == 0 and button.get_parent().get_parent() == parent_of_branch[button_branch],
				"① %s의 폭 · 늘어남 · 줄의 첫 자리가 같지 않음" % button.name)
			# 이 버튼에 올 수 있는 글 넷 가운데 가장 긴 것이 든다
			var upgrade_name := String(button.name).trim_prefix("Buy_")
			var base_name := ""
			for item in six_items:
				if String((item as UpgradeData).id) == upgrade_name:
					base_name = (item as UpgradeData).display_name
					var price := (item as UpgradeData).price
					for text in ["%s — 샀다" % base_name, "%s — 값 %d" % [base_name, price],
							"%s — 값 %d%s" % [base_name, price, Closing.NEW_ITEM_TAIL]]:
						button.text = text
						_expect(errs, button.get_combined_minimum_size().x <= Closing.BUY_BUTTON_WIDTH,
							"① '%s'의 최소 폭 %.0f가 버튼 %.0f보다 큼" % [text, button.get_combined_minimum_size().x, Closing.BUY_BUTTON_WIDTH])
		# ② 설명 자리의 글 전부가 한 줄에 든다
		var probe := _node(screen, "Money") as Label
		for item in six_items:
			var upgrade := item as UpgradeData
			for text in [upgrade.description, Closing.LOCKED_PREFIX + upgrade.lock_note, Closing.LOCKED_PREFIX + Closing.LOCKED_NOTE_COMMON]:
				if text != "" and probe != null:
					_expect(errs, _text_width(probe, text, Closing.DESC_FONT_SIZE) <= Closing.DESC_WIDTH,
						"② [%s] '%s'의 한 줄 너비 %.0f가 설명 칸 %.0f보다 큼" % [upgrade.id, text, _text_width(probe, text, Closing.DESC_FONT_SIZE), Closing.DESC_WIDTH])
		var desc_labels := screen.find_children("Desc_*", "Label", true, false)
		for desc in desc_labels:
			_expect(errs, (desc as Label).clip_text and (desc as Label).autowrap_mode == TextServer.AUTOWRAP_OFF, "② %s가 한 줄(줄바꿈 없음)이 아님" % desc.name)
		# ③ 가게 판의 안쪽 최소 높이(여백 포함)가 판 안에 든다
		var panel := _node(screen, "ShopPanel")
		var margin := panel.get_child(0) as Control if panel != null else null
		var tab_buttons := screen.find_children("ShopTab_*", "Button", true, false)
		# 탭이 서면 탭마다 골라 잰다(보이는 갈래의 줄만 높이를 차지한다)
		for pick in maxi(tab_buttons.size(), 1):
			if not tab_buttons.is_empty():
				(tab_buttons[pick] as Button).pressed.emit()
			_expect(errs, margin != null and margin.get_combined_minimum_size().y <= Closing.SHOP_RECT.size.y,
				"③ 물건 %d개의 가게 판 최소 높이 %.0f가 %.0f보다 큼(탭 %d)" % [buttons.size(), margin.get_combined_minimum_size().y if margin != null else -1.0, Closing.SHOP_RECT.size.y, pick])
		var head := margin.get_child(0).get_child(0) as Control if margin != null else null
		_expect(errs, head != null and head.get_combined_minimum_size().x <= Closing.SHOP_RECT.size.x - 44.0,
			"③ 머리 줄의 최소 폭이 판 안쪽 폭보다 큼")
	_expect(errs, Closing.SHOP_RECT.end.y <= 584.0 and Closing.BOOK_RECT.end.y <= 584.0, "③ 판의 바닥이 584를 넘음")
	# ④ 쪽 · 상태마다 칸이 겹치지 않는다(실제 일: 평판 줄이 있다)
	var rect_day := _real_day()
	_inj.call("_to_closing", rect_day, _inj.call("_calm"))
	var rect_screen := _spawn(rect_day)
	rect_screen.call("refresh_saved_note", rect_day.day_number + 1)
	_rects_ok(errs, rect_screen, "살 것 있는 장부 쪽")
	_press(rect_screen, "ToShop")
	_rects_ok(errs, rect_screen, "살 것 있는 가게 쪽")
	rect_screen.free()
	var rect_lost := _real_day()
	_inj.call("_take", rect_lost, _inj.call("_lost"))
	_inj.call("_to_closing", rect_lost, _inj.call("_calm"))
	rect_screen = _spawn(rect_lost)
	rect_screen.call("refresh_saved_note", rect_lost.day_number + 1)
	_rects_ok(errs, rect_screen, "새 물건이 있는 장부 쪽")
	rect_screen.free()
	var rect_broke := _real_day()
	_inj.call("_to_closing", rect_broke, _inj.call("_calm"))
	rect_broke.money = 0
	rect_screen = _spawn(rect_broke)
	rect_screen.call("refresh_saved_note", rect_broke.day_number + 1)
	_rects_ok(errs, rect_screen, "살 것 없는 장부 쪽")
	_press(rect_screen, "ToShop")
	_rects_ok(errs, rect_screen, "살 것 없는 가게 쪽")
	rect_screen.free()

	# ⑤ SavedNote의 글(999일차)이 칸 안
	var note_day := _real_day()
	_inj.call("_to_closing", note_day, _inj.call("_calm"))
	var note_screen := _spawn(note_day)
	note_screen.call("refresh_saved_note", note_day.day_number + 1)
	var note := _node(note_screen, "SavedNote") as Label
	_expect(errs, note != null, "⑤ SavedNote가 없음")
	if note != null:
		var wide := Closing.SAVED_NOTE % 1000
		_expect(errs, _text_width(note, wide, 16) <= Closing.SAVED_NOTE_RECT.size.x, "⑤ 세 자리 날의 SavedNote 너비 %.0f가 칸 %.0f보다 큼" % [_text_width(note, wide, 16), Closing.SAVED_NOTE_RECT.size.x])
	# ⑥ ToShop의 두 꼴 · ToResult의 최소 크기가 놓은 크기 이하, 글자 크기는 아홉 단계 안
	var to_shop := _node(note_screen, "ToShop") as Button
	_expect(errs, to_shop != null and to_shop.get_combined_minimum_size().x <= Closing.FRONT_RECT.size.x and to_shop.get_combined_minimum_size().y <= Closing.FRONT_RECT.size.y,
		"⑥ ToShop의 앞 꼴 최소 크기가 칸보다 큼")
	for text in [Closing.TO_SHOP_NEW_TEXT, Closing.TO_SHOP_BUY_TEXT]:
		to_shop.text = text
		_expect(errs, to_shop.get_combined_minimum_size().x <= Closing.FRONT_RECT.size.x, "⑥ '%s'의 최소 폭이 앞 칸보다 큼" % text)
	to_shop.text = Closing.TO_SHOP_LOOK_TEXT
	to_shop.add_theme_font_size_override("font_size", 18)
	_expect(errs, to_shop.get_combined_minimum_size().x <= Closing.SIDE_RECT.size.x and to_shop.get_combined_minimum_size().y <= Closing.SIDE_RECT.size.y, "⑥ ToShop의 곁 꼴 최소 크기가 곁 칸보다 큼")
	var back := _node(note_screen, "ToResult") as Button
	_expect(errs, back != null and back.get_combined_minimum_size().x <= Closing.SIDE_RECT.size.x and back.get_combined_minimum_size().y <= Closing.SIDE_RECT.size.y, "⑥ ToResult의 최소 크기가 곁 칸보다 큼")
	for screen: Node in [note_screen, states[1]]:
		var text_nodes: Array[Node] = screen.find_children("*", "Label", true, false)
		text_nodes.append_array(screen.find_children("*", "Button", true, false))
		for node in text_nodes:
			var control := node as Control
			if String(control.get("text")) != "" and not STEPS.has(control.get_theme_font_size("font_size")):
				errs.append("⑥ %s의 글자 크기 %d가 아홉 단계 밖" % [control.name, control.get_theme_font_size("font_size")])
	note_screen.free()
	for screen: Node in states:
		screen.free()

	# ⑦ 장부 판 720 · 가장 긴 결과 줄이 글 칸 안
	_expect(errs, Closing.BOOK_RECT.size.x == 720.0, "⑦ BookPanel 폭 %.0f (기대 720)" % Closing.BOOK_RECT.size.x)
	var book_day := _real_day()
	_inj.call("_take", book_day, _inj.call("_lost"))
	_inj.call("_to_closing", book_day, _inj.call("_calm"))
	book_day.results[0]["client_name"] = "가나다라마바사아자차카타"
	book_day.results[0]["base"] = 9999
	book_day.results[0]["tip"] = 999
	book_day.results[0]["score"] = 100
	var book_screen := _spawn(book_day)
	var book := _node(book_screen, "BookPanel")
	# 실제 일정은 장이 켜져(계획 066) 이야기 카드가 서면 장부 판이 BOOK_RECT_STORY로 옮는다 — 폭 720은 같다.
	var book_rect := Closing.BOOK_RECT_STORY if _node(book_screen, "StoryPanel") != null else Closing.BOOK_RECT
	_expect(errs, book != null and _rect_of(book) == book_rect and book_rect.size.x == 720.0, "⑦ BookPanel이 없거나 칸이 BOOK_RECT(카드가 서면 BOOK_RECT_STORY)가 아님")
	var longest := "가나다라마바사아자차카타 — 충족도 100 · 기본 보수 9999 · 팁 999 · 다침"
	var probe_label := _node(book_screen, "Money") as Label
	_expect(errs, probe_label != null and _text_width(probe_label, longest, 20) <= Closing.BOOK_RECT.size.x - 44.0,
		"⑦ 가장 긴 결과 줄 너비 %.0f가 글 칸 %.0f보다 큼" % [_text_width(probe_label, longest, 20), Closing.BOOK_RECT.size.x - 44.0])
	book_screen.free()
	return _ok(errs)


func _real_day() -> DayState:
	return _inj.call("_real_day") as DayState


# ================================================================ T318

func t318_data() -> String:
	var errs: Array[String] = []
	_expect(errs, UpgradeData.new().lock_note == "", "UpgradeData의 잠긴 글 칸 기본이 빈 글이 아님")
	var found := 0
	for file_name in DirAccess.get_files_at(UPGRADE_DIR):
		if not file_name.ends_with(".tres"):
			continue
		var upgrade := load("%s/%s" % [UPGRADE_DIR, file_name]) as UpgradeData
		if upgrade == null:
			continue
		found += 1
		if upgrade.unlock_flag != "" or not upgrade.unlock_any.is_empty() or upgrade.requires_owned != &"":
			_expect(errs, upgrade.lock_note != "", "[%s] 잠김 칸이 있는데 lock_note가 빔" % file_name)
		else:
			_expect(errs, upgrade.lock_note == "", "[%s] 잠김 칸이 없는데 lock_note가 있음" % file_name)
		for word in FORBIDDEN_WORDS:
			_expect(errs, not upgrade.lock_note.contains(word), "[%s] 잠긴 글에 '%s'가 있음(결정 1271)" % [file_name, word])
	var listed := (load(CATALOG_PATH) as UpgradeCatalog).upgrades.size()
	_expect(errs, found == listed, "물건 데이터 %d개 (기대 목록의 %d개)" % [found, listed])
	for word in FORBIDDEN_WORDS:
		_expect(errs, not Closing.LOCKED_NOTE_COMMON.contains(word) and not Closing.LOCKED_PREFIX.contains(word), "공통 잠긴 글에 '%s'가 있음" % word)
	_expect(errs, DayState.SAVE_VERSION == 1, "SAVE_VERSION %d (기대 1)" % DayState.SAVE_VERSION)
	var day := _real_day()
	_inj.call("_to_closing", day, _inj.call("_calm"))
	_expect(errs, (day.saved_state() as Dictionary).keys().size() == 7, "저장의 열쇠 %d개 (기대 7)" % (day.saved_state() as Dictionary).keys().size())
	var strings: Array[String] = [Closing.LOCKED_PREFIX, Closing.LOCKED_NOTE_COMMON, Closing.NEW_ITEM_TAIL, Closing.SHOP_HINT, Closing.SHOP_HINT_BROKE, Closing.SHOP_HINT_DONE,
		Closing.PROCEED_TEXT, Closing.TO_SHOP_NEW_TEXT, Closing.TO_SHOP_BUY_TEXT, Closing.TO_SHOP_LOOK_TEXT, Closing.TO_RESULT_TEXT]
	for i in strings.size():
		_expect(errs, strings[i] != "", "closing.gd의 글 상수 %d번이 빔" % i)
		for j in range(i + 1, strings.size()):
			_expect(errs, strings[i] != strings[j], "closing.gd의 글 상수 %d번과 %d번이 같음 '%s'" % [i, j, strings[i]])
	return _ok(errs)


## 부상 표시로 잠긴 물건의 id를 목록 차례로.
func _marked_ids(catalog: UpgradeCatalog) -> Array:
	var ids: Array = []
	for item in catalog.upgrades:
		if item.unlock_flag == EVENT_FLAG:
			ids.append(item.id)
	return ids


# ================================================================ T319

func t319_real() -> String:
	var errs: Array[String] = []
	var catalog := load(CATALOG_PATH) as UpgradeCatalog
	var ward: UpgradeData = null
	for item in catalog.upgrades:
		if item.property == WARD_PROPERTY:
			ward = item
			break
	if ward == null:
		return "막는 물건이 목록에 없음"

	# ① 다치지 않고 마친 새 1일차: 장부 쪽이 먼저, 가게 쪽에 줄 다섯(잠긴 붕대와 부목)
	var calm_day := _real_day()
	_inj.call("_to_closing", calm_day, _inj.call("_calm"))
	var calm := _spawn(calm_day)
	_on_page(errs, calm, false, "① 열릴 때")
	var buttons := _buy_buttons(calm)
	_expect(errs, buttons.size() == catalog.upgrades.size(), "① 줄 %d개 (기대 목록 전부 %d)" % [buttons.size(), catalog.upgrades.size()])
	var ward_button := _node(calm, "Buy_%s" % ward.id) as Button
	_expect(errs, ward_button != null and ward_button.disabled and ward_button.text == "%s — 값 %d" % [ward.display_name, ward.price], "① 잠긴 붕대와 부목의 글 '%s'" % (ward_button.text if ward_button != null else "없음"))
	_expect(errs, _text(calm, "Desc_%s" % ward.id) == Closing.LOCKED_PREFIX + ward.lock_note and ward.lock_note != "", "① 잠긴 글이 .tres의 값이 아님 '%s'" % _text(calm, "Desc_%s" % ward.id))
	for button in buttons:
		var item := _upgrade_of(catalog, String(button.name).trim_prefix("Buy_"))
		_expect(errs, button.disabled == not calm_day.can_buy(item), "① [%s] 버튼의 눌림이 can_buy와 다름" % button.name)
	var calm_texts := _button_texts(calm)
	# ReputationLedger는 두 쪽 모두에서 보인다
	_expect(errs, _shown(calm, "ReputationLedger") and _node(calm, "ReputationLedger").get_parent() == calm, "① 장부 쪽에서 평판 줄이 안 보임")
	_press(calm, "ToShop")
	_expect(errs, _shown(calm, "ReputationLedger"), "① 가게 쪽에서 평판 줄이 안 보임")
	calm.free()

	# ② 다쳐서 결투를 잃은 1일차: 앞 버튼이 새 물건, 가게 쪽에 새 글 꼬리
	var day := _real_day()
	_inj.call("_take", day, _inj.call("_lost"))
	_inj.call("_to_closing", day, _inj.call("_calm"))
	var screen := _spawn(day)
	_expect(errs, day.unlocked_today() == _marked_ids(catalog), "② 준비: 오늘 열린 %s (기대 표시로 잠긴 것)" % str(day.unlocked_today()))
	_expect(errs, _text(screen, "ToShop") == Closing.TO_SHOP_NEW_TEXT and _shown(screen, "ToShop") and not _shown(screen, "Proceed"), "② 앞 버튼이 '새 물건을 본다'가 아님 '%s'" % _text(screen, "ToShop"))
	_press(screen, "ToShop")
	ward_button = _node(screen, "Buy_%s" % ward.id) as Button
	_expect(errs, ward_button != null and ward_button.text == "%s — 값 %d%s" % [ward.display_name, ward.price, Closing.NEW_ITEM_TAIL], "② 새 물건의 글 '%s'" % (ward_button.text if ward_button != null else "없음"))
	_expect(errs, _text(screen, "Desc_%s" % ward.id) == ward.description, "② 열린 물건의 설명 자리가 description이 아님")
	for button in _buy_buttons(screen):
		var item := _upgrade_of(catalog, String(button.name).trim_prefix("Buy_"))
		_expect(errs, button.disabled == not day.can_buy(item), "② [%s] 버튼의 눌림이 can_buy와 다름" % button.name)
	day.money = ward.price
	screen.call("refresh_shop")
	_expect(errs, _press(screen, "Buy_%s" % ward.id) and day.owns(ward) and _text(screen, "Buy_%s" % ward.id).contains("샀다"), "② 새 물건을 사지 못함 '%s'" % _text(screen, "Buy_%s" % ward.id))
	screen.free()

	# ③ 다음 날의 폐점: 꼬리 없음 · 살 것이 있으면 "가게를 본다"
	var saved_after_buy: Variant = JSON.parse_string(JSON.stringify(day.saved_state()))
	day.next_day()
	_inj.call("_to_closing", day, _inj.call("_calm"))
	day.money = 999
	screen = _spawn(day)
	_expect(errs, not Ui.all_text(screen).contains(Closing.NEW_ITEM_TAIL), "③ 다음 날의 폐점에 새 글 꼬리가 있음")
	_expect(errs, _text(screen, "ToShop") == Closing.TO_SHOP_BUY_TEXT and _shown(screen, "ToShop"), "③ 앞 버튼이 '가게를 본다'가 아님 '%s'" % _text(screen, "ToShop"))
	var next_texts := _button_texts(screen)
	screen.free()

	# ④ JSON을 지나 되돌린 가게: ①(표시 없음) · ③(표시 있음)의 꼴이 같다
	var calm_save: Variant = JSON.parse_string(JSON.stringify(_closing_save_of_calm()))
	var restored := _real_day()
	_expect(errs, calm_save is Dictionary and restored.restore(calm_save as Dictionary), "④ 표시 없는 저장을 되돌리지 못함")
	_inj.call("_to_closing", restored, _inj.call("_calm"))
	screen = _spawn(restored)
	_expect(errs, _button_texts(screen) == calm_texts, "④ 되돌린 가게(표시 없음)의 글이 ①과 다름")
	screen.free()
	restored = _real_day()
	_expect(errs, saved_after_buy is Dictionary and restored.restore(saved_after_buy as Dictionary), "④ 표시 있는 저장을 되돌리지 못함")
	_inj.call("_to_closing", restored, _inj.call("_calm"))
	restored.money = 999
	screen = _spawn(restored)
	_expect(errs, _button_texts(screen) == next_texts, "④ 되돌린 가게(표시 있음)의 글이 ③과 다름")
	screen.free()

	# ⑤ 다 가진 날: 하루치(꽃 · 판 기록지)는 폐점에 들어설 때 빠져 다시 살 수 있다(2667). 장부 쪽 앞 버튼은 하루치를 세지 않아(2669) Proceed와 "가게를 둘러본다"
	var daily_items: Array[UpgradeData] = []
	for item in catalog.upgrades:
		if item.daily:
			daily_items.append(item)
	if daily_items.is_empty():
		return "하루치 물건이 목록에 없음"
	var ids: Array = []
	for item in catalog.upgrades:
		ids.append(String(item.id))
	var full_day := _real_day()
	# 108 2881 — 2막 하루치(판 기록지)도 열린 가게에서 본다
	_expect(errs, full_day.restore({"version": DayState.SAVE_VERSION, "day": 3, "money": 999, "owned": ids, "reputation": 20, "dice_seed": 7, "flags": [EVENT_FLAG, StoryLine.act_flag(2)]}), "⑤ 준비: 저장을 되돌리지 못함")
	_inj.call("_to_closing", full_day, _inj.call("_calm"))
	screen = _spawn(full_day)
	_expect(errs, _shown(screen, "Proceed") and _text(screen, "ToShop") == Closing.TO_SHOP_LOOK_TEXT and _shown(screen, "ToShop"), "⑤ 다 가진 날의 장부 쪽이 Proceed + '가게를 둘러본다'가 아님")
	_press(screen, "ToShop")
	var daily_names: Array[String] = []
	for daily_item in daily_items:
		daily_names.append("Buy_%s" % daily_item.id)
	for button in _buy_buttons(screen):
		if daily_names.has(String(button.name)):
			continue
		_expect(errs, button.text.ends_with("샀다") and button.disabled, "⑤ [%s] 다 가진 날의 버튼 글 '%s'" % [button.name, button.text])
	for daily_item in daily_items:
		var daily_button := _node(screen, "Buy_%s" % daily_item.id) as Button
		_expect(errs, daily_button != null and not daily_button.disabled and daily_button.text == "%s — 값 %d" % [daily_item.display_name, daily_item.price],
			"⑤ 하루치의 버튼 '%s' (기대 값을 단 눌리는 줄)" % (daily_button.text if daily_button != null else "없음"))
	for i in daily_names.size():
		_expect(errs, _text(screen, "ShopHint") == Closing.SHOP_HINT, "⑤ 하루치가 남은 날의 안내 '%s'" % _text(screen, "ShopHint"))
		# 하루치 둘은 탭이 다르다(장비 · 가게) — 그 줄이 보이는 탭으로 넘긴다
		for tab_node in screen.find_children("ShopTab_*", "Button", true, false):
			if (_node(screen, daily_names[i]) as Button).is_visible_in_tree():
				break
			(tab_node as Button).pressed.emit()
		_expect(errs, _press(screen, daily_names[i]) and _text(screen, daily_names[i]).ends_with("샀다"), "⑤ 하루치를 사지 못함 '%s'" % _text(screen, daily_names[i]))
	_expect(errs, _text(screen, "ShopHint") == Closing.SHOP_HINT_DONE, "⑤ 하루치까지 산 날의 안내 '%s'" % _text(screen, "ShopHint"))
	screen.free()
	return _ok(errs)


# ================================================================ T445

func t445_tabs() -> String:
	var errs: Array[String] = []
	var catalog := load(CATALOG_PATH) as UpgradeCatalog
	# ① 실제 목록: 갈래 순서대로 탭 넷 · 글 / 갈래 하나인 사본 목록엔 탭 줄이 없다
	var day := _real_day()
	_inj.call("_to_closing", day, _inj.call("_calm"))
	var screen := _spawn(day)
	_expect(errs, _node(screen, "ShopTabs") != null, "① 실제 목록에 ShopTabs가 없음")
	for branch_key in [UpgradeData.Branch.GEAR, UpgradeData.Branch.TRAINING, UpgradeData.Branch.INTERIOR, UpgradeData.Branch.APPRENTICE]:
		var tab_info: Array = Closing.BRANCH_TABS[branch_key]
		_expect(errs, _text(screen, "ShopTab_%s" % tab_info[0]) == tab_info[1], "① 탭 %s의 글 '%s'" % [tab_info[0], _text(screen, "ShopTab_%s" % tab_info[0])])
	# ② 탭을 누르면 그 갈래의 줄만 보인다
	screen.call("show_page", Closing.Page.SHOP)
	for tab_node in screen.find_children("ShopTab_*", "Button", true, false):
		(tab_node as Button).pressed.emit()
		var picked_key := String(tab_node.name).trim_prefix("ShopTab_")
		for item in catalog.upgrades:
			var item_key: String = Closing.BRANCH_TABS[item.branch][0]
			var button := _node(screen, "Buy_%s" % item.id)
			_expect(errs, button != null and button.is_visible_in_tree() == (item_key == picked_key),
				"② 탭 %s에서 Buy_%s의 보임이 갈래 %s와 다름" % [picked_key, item.id, item_key])
	screen.free()
	var plain := _spawn(_day([_item(&"p_a"), _item(&"p_b")], 999))
	_expect(errs, _node(plain, "ShopTabs") == null and _node(plain, "ShopTab_interior") == null, "① 갈래 하나인 사본 목록에 탭이 섬")
	plain.free()
	# ③ 다친 날은 오늘 열린 첫 물건의 탭으로 열리고, 직접 고른 탭은 장부 쪽에 갔다 와도 그대로
	var lost_day := _real_day()
	_inj.call("_take", lost_day, _inj.call("_lost"))
	_inj.call("_to_closing", lost_day, _inj.call("_calm"))
	var lost_screen := _spawn(lost_day)
	var fresh: Array = lost_day.unlocked_today()
	_expect(errs, not fresh.is_empty(), "③ 다친 날에 오늘 열린 물건이 없음")
	if not fresh.is_empty():
		var fresh_key: String = Closing.BRANCH_TABS[_upgrade_of(catalog, String(fresh[0])).branch][0]
		lost_screen.call("show_page", Closing.Page.SHOP)
		_expect(errs, (_node(lost_screen, "ShopTab_%s" % fresh_key) as Button).button_pressed, "③ 열린 물건의 탭 %s로 열리지 않음" % fresh_key)
		var other_key := "gear" if fresh_key != "gear" else "training"
		(_node(lost_screen, "ShopTab_%s" % other_key) as Button).pressed.emit()
		lost_screen.call("show_page", Closing.Page.RESULT)
		lost_screen.call("show_page", Closing.Page.SHOP)
		_expect(errs, (_node(lost_screen, "ShopTab_%s" % other_key) as Button).button_pressed, "③ 고른 탭 %s가 갔다 오자 바뀜" % other_key)
	lost_screen.free()
	# ④ 하루치만 살 수 있는 밤: 앞 버튼은 Proceed, 곁 버튼 '가게를 둘러본다'
	var daily := _item(&"t_daily")
	daily.price = 15
	daily.daily = true
	var lasting := _item(&"t_lasting")
	lasting.price = 9000
	var daily_day := _day([daily, lasting], 100)
	var daily_screen := _spawn(daily_day)
	_expect(errs, _shown(daily_screen, "Proceed") and _shown(daily_screen, "ToShop") and _text(daily_screen, "ToShop") == Closing.TO_SHOP_LOOK_TEXT,
		"④ 하루치만 살 수 있는 밤의 앞 버튼이 Proceed + '가게를 둘러본다'가 아님")
	# ⑤ 산 줄은 '샀다', 다음 폐점에 값으로 돌아온다(들어설 때의 빠짐은 T443이 지킨다)
	daily_screen.call("show_page", Closing.Page.SHOP)
	_press(daily_screen, "Buy_t_daily")
	_expect(errs, _text(daily_screen, "Buy_t_daily").ends_with("샀다"), "⑤ 하루치를 산 줄 '%s'" % _text(daily_screen, "Buy_t_daily"))
	daily_day.call("_expire_daily")
	daily_screen.call("refresh_shop")
	_expect(errs, _text(daily_screen, "Buy_t_daily").ends_with("값 15"), "⑤ 빠진 뒤의 줄 '%s'" % _text(daily_screen, "Buy_t_daily"))
	daily_screen.free()
	return _ok(errs)


# ================================================================ T448

## 장부 줄(LedgerXxx)의 이름 · 값 글.
func _ledger(screen: Node, key: String, part: String) -> String:
	var row := _node(screen, "Ledger" + key)
	var label := row.find_child(part, true, false) if row != null else null
	return String(label.get("text")) if label != null else "<없음>"


func t448_apprentice() -> String:
	var errs: Array[String] = []
	# ① H 없는 폐점: 견습 줄 없음, 수입 · 임대료는 지금 글
	var plain_day: DayState = _app.call("_day", 100, false)
	_app.call("_play", plain_day, "ppp")
	var plain := _spawn(plain_day)
	_expect(errs, _node(plain, "ApprenticeLine") == null, "① H 없는데 ApprenticeLine이 섬")
	_expect(errs, not _text(plain, "MissedLine").contains(Closing.APPRENTICE_HEAD), "① H 없는데 MissedLine에 견습 머리가 있음")
	_expect(errs, _ledger(plain, "Income", "Name") == "수입" and _ledger(plain, "Rent", "Name") == "임대료", "① H 없는 장부 줄의 글이 지금과 다름")
	plain.free()
	# ② H 있음 · skill 100: 맡은 손님 c3 · c4, 몫 80 · 품삯 16
	var day: DayState = _app.call("_day", 100, true)
	_app.call("_play", day, "ppp")
	var summary: Dictionary = day.closing_summary()
	var screen := _spawn(day)
	var missed_text := _text(screen, "MissedLine")
	_expect(errs, _node(screen, "ApprenticeLine") == null, "② 맡은 손님이 있는데 ApprenticeLine이 섬")
	_expect(errs, missed_text.contains(Closing.APPRENTICE_HEAD) and missed_text.contains("c3 해냄 +40") and missed_text.contains("c4 해냄 +40"), "② MissedLine이 견습의 일을 품지 않음: %s" % missed_text)
	_expect(errs, _ledger(screen, "Income", "Name") == Closing.APPRENTICE_INCOME % 80, "② 수입 줄의 글 '%s'" % _ledger(screen, "Income", "Name"))
	_expect(errs, _ledger(screen, "Income", "Value") == Closing.ledger_amount(int(summary["income"]) + 80, "+"), "② 수입 줄의 값 '%s'" % _ledger(screen, "Income", "Value"))
	_expect(errs, _ledger(screen, "Rent", "Name") == Closing.APPRENTICE_RENT % 16, "② 임대료 줄의 글 '%s'" % _ledger(screen, "Rent", "Name"))
	_expect(errs, _ledger(screen, "Rent", "Value") == Closing.ledger_amount(int(summary["rent"]) + 16, "-"), "② 임대료 줄의 값 '%s'" % _ledger(screen, "Rent", "Value"))
	var profit := int(summary["profit"])
	_expect(errs, _ledger(screen, "Profit", "Value") == "%s%d" % ["+" if profit >= 0 else "", profit], "② 손익 줄이 요약의 profit이 아님")
	_expect(errs, _ledger(screen, "Money", "Value") == "%d → %d" % [summary["money_start"], summary["money_after"]], "② 소지금 줄이 요약과 다름")
	screen.free()
	# ③ 쉰 날: 손님 셋만 와서 견습이 맡을 줄 끝이 없다
	var idle_day: DayState = _app.call("_day", 100, true, 7, _app.call("_six", 3))
	_app.call("_play", idle_day, "ppp")
	var idle := _spawn(idle_day)
	_expect(errs, _text(idle, "ApprenticeLine") == Closing.APPRENTICE_IDLE, "③ 쉰 날의 ApprenticeLine '%s'" % _text(idle, "ApprenticeLine"))
	_expect(errs, _ledger(idle, "Income", "Name") == "수입" and _ledger(idle, "Rent", "Name") == "임대료", "③ 쉰 날 장부 줄의 글이 지금과 다름")
	idle.free()
	# ④ 낮에 열린 견습 물건: 앞 버튼 '새 물건을 본다', 가게 쪽이 견습 탭으로 열림, Buy_h 끝이 '새로 들어왔다'
	var open_day: DayState = _app.call("_day", 0, false)
	open_day.flags.append("t.open")
	_app.call("_play", open_day, "ppp")
	var open_screen := _spawn(open_day)
	_expect(errs, _text(open_screen, "ToShop") == Closing.TO_SHOP_NEW_TEXT, "④ 앞 버튼 글 '%s'" % _text(open_screen, "ToShop"))
	open_screen.call("show_page", Closing.Page.SHOP)
	var tab := _node(open_screen, "ShopTab_apprentice") as Button
	_expect(errs, tab != null and tab.button_pressed, "④ 견습 탭이 눌려 열리지 않음")
	_expect(errs, _text(open_screen, "Buy_h").ends_with(Closing.NEW_ITEM_TAIL), "④ Buy_h 글 '%s'" % _text(open_screen, "Buy_h"))
	# ⑤ H를 사면 R이 잠긴 글에서 설명으로
	_expect(errs, _text(open_screen, "Desc_r").begins_with(Closing.LOCKED_PREFIX), "⑤ 사기 전 Desc_r이 잠긴 글이 아님")
	_press(open_screen, "Buy_h")
	_expect(errs, not _text(open_screen, "Desc_r").begins_with(Closing.LOCKED_PREFIX), "⑤ 산 뒤에도 Desc_r이 잠긴 글")
	_expect(errs, not (_node(open_screen, "Buy_r") as Button).disabled, "⑤ 산 뒤 Buy_r가 눌리지 않음")
	open_screen.free()
	return _ok(errs)


func _upgrade_of(catalog: UpgradeCatalog, item_id: String) -> UpgradeData:
	for item in catalog.upgrades:
		if String(item.id) == item_id:
			return item
	return null


## 다치지 않고 마친 1일차의 폐점에서 적는 저장(내일의 아침).
func _closing_save_of_calm() -> Dictionary:
	var day := _real_day()
	_inj.call("_to_closing", day, _inj.call("_calm"))
	return day.saved_state()
