extends Control
## 폐점: 한 씬의 두 쪽. 장부 쪽(오늘의 의뢰, 수입과 지출, 손익)을 본 뒤 가게 쪽(업그레이드 구매)으로 넘어간다.
## 다음 날을 열거나 처음 화면으로 돌아간다. 산 것의 효과는 다음 날부터 난다. 쪽은 저장하지 않는다(계획 R03d 결정 1262).

const Ui := preload("res://scripts/day_ui.gd")

enum Page { RESULT, SHOP }

const SHOP_HINT := "살 것이 있다 — 고르거나, 그냥 '다음 날을 연다'를 누른다"
const SHOP_HINT_BROKE := "소지금이 모자라 오늘은 살 것이 없다"
const SHOP_HINT_DONE := "들여놓은 물건은 다 샀다"
const NEW_ITEM_TAIL := " · 새로 들어왔다"
const LEDGER_SOUND_MAX := 3
const LEDGER_SOUND_GAP := 0.3
## 잠긴 줄은 값은 보이고 효과는 숨긴다(판 R3d-3의 답, 결정 1270을 고침). 버튼 폭 500에 들게 앞말은 설명 자리에 둔다.
const LOCKED_PREFIX := "아직 들이지 않았다 — "
const LOCKED_NOTE_COMMON := "때가 되면 들어온다"
const RETURN_LINE := "다시 올 손님 %d명 — 다른 날 찾아온다"
const SAVED_NOTE := "저장했다 — 끄고 다시 켜도 %d일차 아침부터 이어진다"
const PROCEED_TEXT := "다음 날을 연다"
const TO_SHOP_NEW_TEXT := "새 물건을 본다"
const TO_SHOP_BUY_TEXT := "가게를 본다"
const TO_SHOP_LOOK_TEXT := "가게를 둘러본다"
const TO_RESULT_TEXT := "장부를 다시 본다"
## 견습의 줄(결정 2683). 맡은 손님은 "만나지 못한 손님"에 들어 있어 머리말이 그 뜻을 푼다. 072가 이 머리를 바꿀 수 있다.
const APPRENTICE_HEAD := "그중 견습이 맡은 일 — "
const APPRENTICE_DONE := "%s 해냄 +%d"
const APPRENTICE_MISSED := "%s 놓침"
const APPRENTICE_IDLE := "견습은 맡을 손님이 없어 쉬었다"
const APPRENTICE_INCOME := "수입  (견습 +%d)"
const APPRENTICE_RENT := "임대료 · 품삯  (%d)"
const APPRENTICE_SHORT := "해냄 %d · 놓침 %d"

## 앞 버튼 칸(주 버튼)과 곁 버튼 칸. 쪽마다 같은 자리라 버튼이 튀지 않는다(결정 1263).
const FRONT_RECT := Rect2(868, 622, 380, 76)
const SIDE_RECT := Rect2(636, 638, 220, 46)
const SAVED_NOTE_RECT := Rect2(656, 592, 592, 24)
const BOOK_RECT := Rect2(280, 84, 720, 500)
## 장이 켜지고 카드가 설 때의 장부 판 · 이야기 카드의 자리(계획 065a 결정 1605). 크기는 그대로 두고 왼쪽으로 옮긴다.
const BOOK_RECT_STORY := Rect2(32, 84, 720, 500)
const STORY_RECT := Rect2(768, 84, 480, 500)
const SHOP_RECT := Rect2(32, 84, 1216, 500)
## 간격 10 · 버튼 48은 한 물건 한 줄이라 여섯째까지 판에 들게 맞춘 값이다(결정 1268, R03c 결정 1245를 되돌렸다).
const SHOP_SEPARATION := 10
const SHOP_ROW_GAP := 16
## 버튼 폭은 가장 긴 글("붕대와 부목 — 값 50 · 새로 들어왔다", 글꼴 24)이 StyleBox 좌우 여백 56을 빼고도 들게 둔 값이다.
const BUY_BUTTON_WIDTH := 500.0
const BUY_BUTTON_SIZE := Vector2(BUY_BUTTON_WIDTH, 48)
const DESC_FONT_SIZE := 18
## 판 안쪽 폭(1216 − 좌우 여백 44)에서 버튼과 간격을 뺀 설명 칸의 폭.
const DESC_WIDTH := 1216.0 - 44.0 - BUY_BUTTON_WIDTH - 16.0
## 한 탭의 줄 상한: 판 높이(500)에서 나온 값이다. T317이 탭마다 잰다(결정 2668).
const SHOP_TAB_ROWS := 6
## 갈래 → [탭 키, 탭 글]. 물건이 있는 갈래만 탭이 선다(결정 2668).
const BRANCH_TABS := {
	UpgradeData.Branch.GEAR: ["gear", "장비"],
	UpgradeData.Branch.TRAINING: ["training", "훈련"],
	UpgradeData.Branch.INTERIOR: ["interior", "가게"],
	UpgradeData.Branch.APPRENTICE: ["apprentice", "견습"],
}

## 하루 플레이의 상태. 비어 있으면 /root/GameSession의 것을 본다.
var day: DayState
## 화면에 내보인 오늘의 손익. shown이 거짓이면 내보인 것이 없다.
var shown_profit := 0
var shown := false
## 가게가 내보인 지금 소지금.
var shown_money := 0
## 지금 보이는 쪽. 폐점이 열리면 늘 장부 쪽이다.
var page: Page = Page.RESULT

var _result_page: Control
var _shop_page: Control
var _proceed: Button
var _to_shop: Button
var _to_result: Button
var _money_label: Label
var _hint: Label
## 평판과 내일의 손님(두 줄). 평판이 없으면 null이다. 글은 refresh_shop()이 채운다.
var _reputation_ledger: Label
## 가게의 줄: 버튼 · 설명과 그 업그레이드. 목록 전부이고 목록의 순서다(잠긴 것 포함, 결정 1270).
## 처음에 한 번 만들고, 다시 그릴 때는 글과 disabled만 고친다.
var _buy_buttons: Array[Button] = []
var _buy_descs: Array[Label] = []
var _buy_upgrades: Array[UpgradeData] = []
## 갈래 → 그 갈래 줄의 VBox · 탭 버튼. 탭 버튼은 갈래가 둘 이상일 때만 있다.
var _branch_rows: Dictionary = {}
var _tab_buttons: Dictionary = {}
## 지금 보이는 갈래와 이 폐점에서 사용자가 직접 고른 갈래(-1이면 안 골랐다).
var _tab := -1
var _tab_picked := -1
## 숨기기만 하고 지우지 않는다(같은 프레임에 지운 노드가 이름을 차지해 새 노드가 다른 이름을 받는다).
var _saved_note: Label
## 화면이 열린 때(Time.get_ticks_msec()). 열린 직후의 누름을 삼키는 데 쓴다(Ui.swallow_arrival_press).
var _opened_msec := 0


func _ready() -> void:
	_opened_msec = Time.get_ticks_msec()
	var session := get_node_or_null(^"/root/GameSession")
	if day == null and session != null and session.get("day") is DayState:
		day = session.get("day")
	Ui.add_background(self)
	if day == null or day.phase != DayState.Phase.CLOSING or day.closing_summary().is_empty():
		day = null
		call_deferred("_return_to_title")
		return
	var summary := day.closing_summary()
	SoundKeys.enter_scene(&"closing")
	_build(summary)
	var chapters: Array = []
	if day.schedule != null:
		chapters = day.schedule.chapters
	_play_sounds(summary, chapters)


## 6052: 장 · 막(6135)의 쪽(있으면) 0초 → 장부 줄(셋까지, 장이 있으면 0.6초부터 아니면 0초부터 0.3초 간격) → 나간 돈.
func _play_sounds(summary: Dictionary, chapters: Array = []) -> void:
	var at := 0.0
	var cue := SoundKeys.story_sting(chapters, summary)
	if cue != &"":
		SoundKeys.play(&"closing_chapter_page")
		SoundKeys.sting(cue)
		at = 0.6
	var lines := 0
	for amount in [int(summary.get("rent", 0)), int(summary.get("medical", 0)), int(summary.get("profit", 0))]:
		if amount != 0 and lines < LEDGER_SOUND_MAX:
			SoundKeys.play_after(at + LEDGER_SOUND_GAP * lines, &"closing_ledger_line")
			lines += 1
	if int(summary.get("rent", 0)) + int(summary.get("medical", 0)) > 0:
		SoundKeys.play_after(at + LEDGER_SOUND_GAP * lines, &"closing_coin_out")


## 열린 직후의 마우스 버튼·키 입력은 삼킨다(앞 화면의 두 번째 누름이 여기 버튼을 누르지 않게).
func _input(event: InputEvent) -> void:
	Ui.swallow_arrival_press(self, event, _opened_msec)


func _build(summary: Dictionary) -> void:
	Ui.add_room(self)
	Ui.add_header_rule(self)
	var header := Ui.add_title(self, "%d일차 — 가게를 닫는다" % day.day_number, 28)
	header.name = "Header"
	header.position = Vector2(32, 14)
	Ui.add_counter_front(self)
	# 쪽의 뿌리는 화면 전체 크기라 아래 띠의 버튼을 가리지 않게 마우스를 흘린다(W4).
	_result_page = _make_page("ResultPage")
	_shop_page = _make_page("ShopPage")
	# 마지막 손님을 돌려보내서 폐점에 왔으면 그 손님의 한마디.
	var declined_label := Ui.add_declined_line(_result_page, day.last_declined, Rect2(420, 30, 828, 22))
	if declined_label != null:
		var declined_text := String(day.last_declined.get("line", ""))
		# 6075: 인물의 말만 흐른다(앞머리는 처음부터 보인다)
		TextFlow.attach(declined_label, StringName(String(day.last_declined.get("client_name", ""))),
			"%d:%d" % [day.get_instance_id(), day.day_number], declined_label.text.length() - declined_text.length())
	_build_book(summary)
	_build_shop()

	# 평판과 내일의 손님: 두 쪽 모두에서 같은 자리(사는 것이 내일의 손님 수를 바꾼다 — 결정 1266). 평판이 없는 하루면 만들지 않는다.
	if day.has_reputation() and summary.has("reputation"):
		_reputation_ledger = Ui.add_label(self, "", 16, Ui.ON_WOOD)
		_reputation_ledger.name = "ReputationLedger"
		_reputation_ledger.position = Vector2(40, 585)
		_reputation_ledger.size = Vector2(600, 46)

	_proceed = Ui.add_button(self, PROCEED_TEXT, 28, "Proceed", true)
	_proceed.set_meta(&"sound", &"")
	_proceed.pressed.connect(_next_day)
	_to_shop = Ui.add_button(self, TO_SHOP_BUY_TEXT, 28, "ToShop", true)
	_to_shop.set_meta(&"sound", &"ui_page")
	_to_shop.pressed.connect(_go_to_shop)
	_to_result = Ui.add_button(self, TO_RESULT_TEXT, 18, "ToResult")
	_to_result.position = SIDE_RECT.position
	_to_result.size = SIDE_RECT.size
	_to_result.set_meta(&"sound", &"ui_page")
	_to_result.pressed.connect(_go_to_result)

	var quit := Ui.add_button(self, "처음 화면으로", 18, "Quit")
	quit.position = Vector2(32, 638)
	quit.size = Vector2(220, 46)
	quit.pressed.connect(_quit)

	# 이 실행에서 내일의 아침을 적는 데 성공했을 때만 알린다(세션이 없거나 저장이 꺼져 있으면 없다).
	var session := get_node_or_null(^"/root/GameSession")
	if session != null:
		refresh_saved_note(int(session.get("saved_day")))

	refresh_shop()


func _make_page(page_name: String) -> Control:
	var node := Control.new()
	node.name = page_name
	node.mouse_filter = Control.MOUSE_FILTER_IGNORE
	node.position = Vector2.ZERO
	node.size = Vector2(1280, 720)
	add_child(node)
	return node


## Ui.add_panel이 돌려주는 세로 상자 위의 PanelContainer에 이름을 붙인다(테스트·찍기가 이름으로 찾는다).
func _name_panel(column: Control, panel_name: String) -> void:
	column.get_parent().get_parent().name = panel_name


func _build_book(summary: Dictionary) -> void:
	var card := {}
	var book_rect := BOOK_RECT
	if day.story_on():
		card = StoryText.closing_card(day.flags, day.schedule.chapters, day.day_number, day.reputation, summary, day.schedule.tales, day.schedule.news)
		if not card.is_empty():
			book_rect = BOOK_RECT_STORY
	var book := Ui.add_panel(_result_page, book_rect, 6)
	_name_panel(book, "BookPanel")
	Ui.add_label(book, "오늘의 의뢰", 20, Ui.DIM)
	if day.results.is_empty():
		Ui.add_label(book, "맡은 의뢰가 없다", 20)
	for result in day.results:
		var line := "%s — 충족도 %d · 기본 보수 %d · 팁 %d" % [
			result["client_name"], result["score"], result["base"], result["tip"]]
		if result["injured"]:
			line += " · 다침"
		Ui.add_label(book, line, 20)
	var apprentice: Dictionary = summary.get("apprentice", {})
	var declined: Array = summary.get("declined", [])
	if not declined.is_empty():
		# 이름이 여럿이면 장부보다 길다. 줄바꿈되는 글자로 둔다.
		var names := Ui.add_wrapped(book, "돌려보낸 손님: %s" % ", ".join(PackedStringArray(declined)), 18, Ui.DIM)
		names.name = "DeclinedNames"
	var missed := int(summary.get("missed", 0))
	if missed > 0:
		var missed_text := "만나지 못한 손님 %d명" % missed
		var lost := int(summary.get("duels_lost", 0))
		if lost > 0:
			missed_text += " — 다쳐서 결투가 %d 줄었다" % lost
		var app_jobs: Array = apprentice.get("jobs", [])
		if app_jobs.is_empty():
			var missed_line := Ui.add_label(book, missed_text, 18, Ui.DIM)
			missed_line.name = "MissedLine"
		else:
			var parts: PackedStringArray = []
			for job in app_jobs:
				parts.append(APPRENTICE_DONE % [job["client_name"], int(job["pay"])] if job["done"] else APPRENTICE_MISSED % job["client_name"])
			missed_text += " · " + APPRENTICE_HEAD + ", ".join(parts)
			var wrapped_line := Ui.add_wrapped(book, missed_text, 18, Ui.DIM)
			wrapped_line.name = "MissedLine"
	# 다른 날 다시 올 이야기 손님의 수만 말한다(누구인지는 알리지 않는다 — 계획 R03b 3절 ⑤).
	var returning := int(summary.get("tales_waiting", 0))
	if returning > 0:
		var return_line := Ui.add_label(book, RETURN_LINE % returning, 18, Ui.DIM)
		return_line.name = "ReturnLine"
	var app_jobs_on: bool = not apprentice.is_empty() and not (apprentice.get("jobs", []) as Array).is_empty()
	if not apprentice.is_empty() and not app_jobs_on:
		var idle_line := Ui.add_label(book, APPRENTICE_IDLE, 18, Ui.DIM)
		idle_line.name = "ApprenticeLine"

	# 견습이 있는 날은 위 줄이 늘 수 있어 빈 칸을 낸다(판 높이 584 안 — 계획 090 2683 ③).
	var gap := Control.new()
	gap.custom_minimum_size = Vector2(0, 0 if not apprentice.is_empty() else 10)
	book.add_child(gap)

	var income_name := "수입"
	var income_sum := int(summary["income"])
	var rent_name := "임대료"
	var rent_sum := int(summary["rent"])
	if app_jobs_on:
		income_name = APPRENTICE_INCOME % int(apprentice["pay"])
		income_sum += int(apprentice["pay"])
		rent_name = APPRENTICE_RENT % int(apprentice["wage"])
		rent_sum += int(apprentice["wage"])
	Ui.add_ledger_row(book, "Income", income_name, ledger_amount(income_sum, "+"), 24)
	Ui.add_ledger_row(book, "Rent", rent_name, ledger_amount(rent_sum, "-"), 24)
	# 단가는 적지 않는다(결과마다 그때의 단가가 들어 있고, 날마다 달라질 수 있다).
	Ui.add_ledger_row(book, "Medical", "치료비  (%d회)" % summary["injuries"], ledger_amount(int(summary["medical"]), "-"), 24)
	shown_profit = int(summary["profit"])
	shown = true
	var profit_value := "%s%d" % ["+" if shown_profit >= 0 else "", shown_profit]
	Ui.add_ledger_row(book, "Profit", "오늘의 손익", profit_value, 34, true,
		Color.WHITE if shown_profit >= 0 else Ui.ACCENT, true)
	Ui.add_ledger_row(book, "Money", "소지금", "%d → %d" % [summary["money_start"], summary["money_after"]], 24)
	if not card.is_empty():
		_build_story_card(card)


## 이야기 카드(결정 1605 · 소식 칸은 2120): 칸 일곱 가운데 선 것만, 앞 장의 끝 → 머리 → 형편 → 사건 글 → 진행의 차례로 세운다.
func _build_story_card(card: Dictionary) -> void:
	var panel := Ui.add_panel(_result_page, STORY_RECT, 10)
	_name_panel(panel, "StoryPanel")
	var rows := [
		["prior_head", "StoryPriorHead", 18, Ui.DIM, false],
		["prior", "StoryPrior", 18, Color.WHITE, true],
		["head", "StoryHead", 20, Ui.DIM, false],
		["mood", "StoryMood", 18, Ui.DIM, true],
		["news", "StoryNews", 18, Color.WHITE, true],
		["body", "StoryBody", 18, Color.WHITE, true],
		["progress", "StoryProgress", 18, Ui.ACCENT, true],
	]
	for row: Array in rows:
		if not card.has(row[0]) or str(card[row[0]]) == "":
			continue
		var label: Label
		if bool(row[4]):
			label = Ui.add_wrapped(panel, str(card[row[0]]), int(row[2]), row[3])
		else:
			label = Ui.add_label(panel, str(card[row[0]]), int(row[2]), row[3])
		label.name = str(row[1])


## saved_day는 GameSession.saved_day다(마지막 쓰기가 실패했으면 0). 테스트가 직접 넣는다.
func refresh_saved_note(saved_day: int) -> void:
	var saved_now := day != null and saved_day == day.day_number + 1
	if _saved_note == null:
		if not saved_now:
			return
		_saved_note = Ui.add_label(self, SAVED_NOTE % (day.day_number + 1), 16, Ui.ON_WOOD)
		_saved_note.name = "SavedNote"
		_saved_note.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
		_saved_note.position = SAVED_NOTE_RECT.position
		_saved_note.size = SAVED_NOTE_RECT.size
	_saved_note.visible = saved_now


## 가게의 노드를 한 번 만든다(목록 전부 — 잠긴 물건도 줄로 선다, 결정 1270). 글과 눌림 여부는 refresh_shop()이 채운다.
func _build_shop() -> void:
	var shop := Ui.add_panel(_shop_page, SHOP_RECT, SHOP_SEPARATION)
	_name_panel(shop, "ShopPanel")
	var head := HBoxContainer.new()
	head.mouse_filter = Control.MOUSE_FILTER_IGNORE
	shop.add_child(head)
	var head_label := Ui.add_label(head, "살 것 — 효과는 내일부터", 20, Ui.DIM)
	head_label.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	_money_label = Ui.add_label(head, "", 24)
	_money_label.name = "Money"
	_money_label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_money_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	if day.catalog != null:
		for upgrade in day.catalog.upgrades:
			if upgrade != null:
				_buy_upgrades.append(upgrade)
	if _buy_upgrades.is_empty():
		Ui.add_label(shop, "살 것이 없다", 20)
	var branches: Array[int] = []
	for branch_key in BRANCH_TABS:
		for upgrade in _buy_upgrades:
			if upgrade.branch == branch_key:
				branches.append(branch_key)
				break
	if branches.size() > 1:
		var tabs := HBoxContainer.new()
		tabs.name = "ShopTabs"
		tabs.mouse_filter = Control.MOUSE_FILTER_IGNORE
		tabs.add_theme_constant_override("separation", 8)
		head.add_child(tabs)
		head.move_child(tabs, 1)
		var group := ButtonGroup.new()
		for branch_key in branches:
			var tab := Ui.add_button(tabs, BRANCH_TABS[branch_key][1], 20, "ShopTab_%s" % BRANCH_TABS[branch_key][0])
			tab.toggle_mode = true
			tab.button_group = group
			tab.pressed.connect(_on_tab_pressed.bind(branch_key))
			_tab_buttons[branch_key] = tab
	for branch_key in branches:
		var rows := VBoxContainer.new()
		rows.name = "ShopRows_%s" % BRANCH_TABS[branch_key][0]
		rows.mouse_filter = Control.MOUSE_FILTER_IGNORE
		rows.add_theme_constant_override("separation", SHOP_SEPARATION)
		shop.add_child(rows)
		_branch_rows[branch_key] = rows
	if not branches.is_empty():
		_tab = branches[0]
		_apply_tab()
	for upgrade in _buy_upgrades:
		var row := HBoxContainer.new()
		row.mouse_filter = Control.MOUSE_FILTER_IGNORE
		row.add_theme_constant_override("separation", SHOP_ROW_GAP)
		_branch_rows[upgrade.branch].add_child(row)
		var button := Ui.add_button(row, "", 24, "Buy_%s" % upgrade.id)
		button.custom_minimum_size = BUY_BUTTON_SIZE
		button.size_flags_horizontal = Control.SIZE_SHRINK_BEGIN
		button.set_meta(&"sound", &"")
		button.pressed.connect(_buy.bind(upgrade))
		_buy_buttons.append(button)
		var desc := Ui.add_label(row, "", DESC_FONT_SIZE, Ui.DIM)
		desc.name = "Desc_%s" % upgrade.id
		desc.mouse_filter = Control.MOUSE_FILTER_IGNORE
		desc.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		desc.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		desc.clip_text = true
		_buy_descs.append(desc)
	_hint = Ui.add_label(shop, SHOP_HINT, 16, Ui.DIM)
	_hint.name = "ShopHint"


## 쪽을 넘긴다. 넘길 때마다 도착 가드를 다시 걸어 앞 버튼의 더블클릭이 가게를 지나치지 않게 한다(결정 1265).
func show_page(p_page: Page) -> void:
	page = p_page
	_opened_msec = Time.get_ticks_msec()
	if p_page == Page.SHOP and _tab_buttons.size() > 1:
		_tab = _tab_for_open()
		_apply_tab()
	refresh_shop()
	if p_page == Page.SHOP:
		for button in _buy_buttons:
			if button.text.ends_with(NEW_ITEM_TAIL):
				SoundKeys.play(&"shop_new_item")
				break


func _on_tab_pressed(branch: int) -> void:
	_tab = branch
	_tab_picked = branch
	_apply_tab()
	refresh_shop()


## 고른 갈래의 줄만 보이게 하고 탭 버튼의 눌림을 맞춘다.
func _apply_tab() -> void:
	for branch_key in _branch_rows:
		_branch_rows[branch_key].visible = branch_key == _tab
	for branch_key in _tab_buttons:
		_tab_buttons[branch_key].set_pressed_no_signal(branch_key == _tab)


## 가게 쪽을 열 때의 탭(결정 2668). 사용자가 직접 고른 탭이 있으면 그것을 먼저 둔다(갔다 와도 그대로).
func _tab_for_open() -> int:
	if _tab_picked >= 0:
		return _tab_picked
	for upgrade in _buy_upgrades:
		if day.unlocked_today().has(upgrade.id):
			return upgrade.branch
	for upgrade in _buy_upgrades:
		if not upgrade.daily and day.can_buy(upgrade):
			return upgrade.branch
	for upgrade in _buy_upgrades:
		if day.can_buy(upgrade):
			return upgrade.branch
	return _branch_rows.keys()[0]


## 가게를 지금의 day에 맞춰 다시 그린다. 노드를 새로 만들지 않고 글과 disabled만 고친다.
## (같은 프레임에 지운 노드는 트리에 남아, 같은 이름의 새 버튼이 다른 이름을 받는다.)
func refresh_shop() -> void:
	if day == null or _proceed == null:
		return
	for i in _buy_buttons.size():
		var upgrade := _buy_upgrades[i]
		var button := _buy_buttons[i]
		var desc := _buy_descs[i]
		if day.owns(upgrade):
			button.text = "%s — 샀다" % upgrade.display_name
			button.theme_type_variation = &"HaggledButton"
			desc.text = upgrade.description
		elif not day.is_unlocked(upgrade):
			button.text = "%s — 값 %d" % [upgrade.display_name, upgrade.price]
			button.theme_type_variation = &""
			desc.text = LOCKED_PREFIX + (upgrade.lock_note if upgrade.lock_note != "" else LOCKED_NOTE_COMMON)
		else:
			button.text = "%s — 값 %d" % [upgrade.display_name, upgrade.price]
			if day.unlocked_today().has(upgrade.id):
				button.text += NEW_ITEM_TAIL
			button.theme_type_variation = &""
			desc.text = upgrade.description
		button.disabled = not day.can_buy(upgrade)
	shown_money = day.money
	_money_label.text = "지금 소지금 %d" % shown_money
	# 내일의 손님 수는 살 때마다 다시 센다(결투 수를 올리는 것을 사면 아래 한계가 바뀐다).
	if _reputation_ledger != null:
		_reputation_ledger.text = reputation_ledger_text(day)

	var buyable := day.has_buyable()
	_hint.visible = not _buy_upgrades.is_empty()
	_hint.text = _hint_text(buyable)
	_layout_page()
	# 숨은 쪽의 버튼에는 포커스를 주지 않는다(결정 1265). 장부 쪽은 앞 버튼에, 가게 쪽은 살 것이 있으면
	# 어디에도 두지 않고(정산에서 넘어온 Space가 가게를 지나치지 않게) 없으면 "다음 날을 연다"에 둔다.
	if page == Page.RESULT:
		(_to_shop if _front_shop_text() != "" else _proceed).grab_focus()
	elif buyable:
		var focused := get_viewport().gui_get_focus_owner()
		if focused != null and is_ancestor_of(focused):
			get_viewport().gui_release_focus()
	else:
		_proceed.grab_focus()


func _hint_text(buyable: bool) -> String:
	if buyable:
		return SHOP_HINT
	for upgrade in _buy_upgrades:
		if day.is_unlocked(upgrade) and not day.owns(upgrade):
			return SHOP_HINT_BROKE
	return SHOP_HINT_DONE


## 장부 쪽의 앞 버튼이 ToShop이면 그 글, 앞 버튼이 Proceed(살 것이 없는 날)면 빈 글(결정 1263 · 1273).
func _front_shop_text() -> String:
	if not day.unlocked_today().is_empty():
		return TO_SHOP_NEW_TEXT
	return TO_SHOP_BUY_TEXT if day.has_buyable(false) else ""


## 쪽과 앞 버튼 · 곁 버튼 칸의 배치. 버튼 노드는 하나씩이고 칸 · 꼴 · 글만 바뀐다.
func _layout_page() -> void:
	var on_shop := page == Page.SHOP
	_result_page.visible = not on_shop
	_shop_page.visible = on_shop
	_to_result.visible = on_shop
	var front_text := _front_shop_text()
	var front_is_shop := not on_shop and front_text != ""
	_proceed.visible = not front_is_shop
	_proceed.position = FRONT_RECT.position
	_proceed.size = FRONT_RECT.size
	_to_shop.visible = not on_shop
	if not _to_shop.visible:
		return
	_to_shop.text = front_text if front_is_shop else TO_SHOP_LOOK_TEXT
	_to_shop.theme_type_variation = &"PrimaryButton" if front_is_shop else &""
	_to_shop.add_theme_font_size_override("font_size", 28 if front_is_shop else 18)
	var rect := FRONT_RECT if front_is_shop else SIDE_RECT
	_to_shop.position = rect.position
	_to_shop.size = rect.size


func _go_to_shop() -> void:
	show_page(Page.SHOP)


func _go_to_result() -> void:
	show_page(Page.RESULT)


## 장부의 금액 한 칸: 0이 아니면 앞에 prefix("+" 또는 "-")를 붙이고, 0이면 부호 없이 "0"이다("-0"을 찍지 않는다).
static func ledger_amount(value: int, prefix: String) -> String:
	return ("%s%d" % [prefix, value]) if value != 0 else "0"


## 폐점의 평판 두 줄:
##   "평판 20 → 37 · 별 3 → 4 · 38부터 별 5 — 손님 +1, 보수 +10% → +20%" / "내일의 손님 6명 (보통 5명) · 내일의 보수 +10%".
## 첫 줄의 뒤쪽은 다음 별이 되는 점수와 그때 달라지는 것이다. 손님 수는 차이로, 기본 보수는 지금 별의 비율에서
## 다음 별의 비율로 적는다. 달라지지 않는 쪽은 빼고, 별이 가득이면 "(별이 가득 찼다)"다.
## 둘째 줄의 괄호는 내일의 기준 손님 수가 있을 때만, 내일의 보수는 0이 아닐 때만 붙는다.
static func reputation_ledger_text(p_day: DayState) -> String:
	var rules := p_day.reputation_rules
	var before := int(p_day.closing_summary().get("reputation_start", p_day.reputation))
	var after := p_day.reputation
	var first := "평판 %d → %d" % [before, after] if before != after else "평판 %d — 그대로" % after
	var stars_before := rules.stars(before)
	var stars_after := rules.stars(after)
	first += " · 별 %d → %d" % [stars_before, stars_after] if stars_before != stars_after else " · 별 %d" % stars_after
	var to_next := rules.to_next_star(after)
	if to_next > 0:
		var next_star := stars_after + 1
		first += " · %d부터 별 %d" % [after + to_next, next_star]
		var guest_gain := rules.guest_change(next_star) - rules.guest_change(stars_after)
		var pay_now := rules.pay_change(stars_after)
		var pay_next := rules.pay_change(next_star)
		var changes: Array[String] = []
		if guest_gain != 0:
			changes.append("손님 %+d" % guest_gain)
		if pay_next != pay_now:
			changes.append("보수 %+d%% → %+d%%" % [pay_now, pay_next])
		if not changes.is_empty():
			first += " — " + ", ".join(PackedStringArray(changes))
	else:
		first += " (별이 가득 찼다)"
	var second := "내일의 손님 %d명" % p_day.tomorrow_guests()
	var base := p_day.tomorrow_base_guests()
	if base > 0:
		second += " (보통 %d명)" % base
	# 내일의 기본 보수 덧붙임은 지금 평판의 별이 정한다(내일을 시작할 때의 별이다).
	var tomorrow_pay := rules.pay_change(stars_after)
	if tomorrow_pay != 0:
		second += " · 내일의 보수 %+d%%" % tomorrow_pay
	return first + "\n" + second


## 눌리지 않는 버튼의 신호가 코드로 발사돼도 day가 거절하므로 아무것도 바뀌지 않는다.
func _buy(upgrade: UpgradeData) -> void:
	if day != null and day.buy(upgrade):
		SoundKeys.play(&"shop_buy")
		_save_now()
		refresh_shop()


## 내일의 아침을 다시 적는다(산 뒤에는 소지금과 가진 것이 바뀌었다). 테스트가 붙인 화면에서는 적지 않는다.
func _save_now() -> void:
	var session := Ui.current_session(self)
	if session == null:
		return
	session.call("save_game")
	refresh_saved_note(int(session.get("saved_day")))


func _next_day() -> void:
	if day == null or not day.next_day():
		return
	SoundKeys.play(&"closing_next_day")
	var session := Ui.current_session(self)
	if session != null:
		session.call("go_to_phase_scene")


## Esc: 같은 멈춤 창을 "잠깐"으로 연다(계획 S02 Q3).
func _unhandled_input(event: InputEvent) -> void:
	if day != null and event.is_action_pressed(&"ui_cancel"):
		if PauseMenu.open_for_day(self, day, _quit) != null:
			get_viewport().set_input_as_handled()


func _quit() -> void:
	var session := Ui.current_session(self)
	if session == null:
		return
	session.call("end_day_play")
	session.call("go_to_title")


func _return_to_title() -> void:
	var session := Ui.current_session(self)
	if session != null:
		session.call("go_to_title")
