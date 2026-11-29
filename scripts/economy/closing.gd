extends Control
## 폐점: 왼쪽은 오늘의 장부(의뢰, 수입과 지출, 손익), 오른쪽은 가게(업그레이드 구매).
## 다음 날을 열거나 처음 화면으로 돌아간다. 산 것의 효과는 다음 날부터 난다.

const Ui := preload("res://scripts/day_ui.gd")

const SHOP_HINT := "살 것이 있다 — 고르거나, 그냥 '다음 날을 연다'를 누른다"
const NEW_ITEM_TAIL := " · 새로 들어왔다"
const SAVED_NOTE := "저장했다 — 끄고 다시 켜도 %d일차 아침부터 이어진다"

## 하루 플레이의 상태. 비어 있으면 /root/GameSession의 것을 본다.
var day: DayState
## 화면에 내보인 오늘의 손익. shown이 거짓이면 내보인 것이 없다.
var shown_profit := 0
var shown := false
## 가게가 내보인 지금 소지금.
var shown_money := 0

var _proceed: Button
var _money_label: Label
var _hint: Label
## 평판과 내일의 손님(두 줄). 평판이 없으면 null이다. 글은 refresh_shop()이 채운다.
var _reputation_ledger: Label
## 가게의 버튼과 그 버튼의 업그레이드. 목록의 순서다.
## 처음에 한 번 만들고, 다시 그릴 때는 글과 disabled만 고친다.
var _buy_buttons: Array[Button] = []
var _buy_upgrades: Array[UpgradeData] = []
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
	_build(day.closing_summary())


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
	# 마지막 손님을 돌려보내서 폐점에 왔으면 그 손님의 한마디.
	Ui.add_declined_line(self, day.last_declined, Rect2(420, 30, 828, 22))

	var book := Ui.add_panel(self, Rect2(32, 84, 600, 500), 6)
	Ui.add_label(book, "오늘의 의뢰", 20, Ui.DIM)
	if day.results.is_empty():
		Ui.add_label(book, "맡은 의뢰가 없다", 20)
	for result in day.results:
		var line := "%s — 충족도 %d · 기본 보수 %d · 팁 %d" % [
			result["client_name"], result["score"], result["base"], result["tip"]]
		if result["injured"]:
			line += " · 다침"
		Ui.add_label(book, line, 20)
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
		var missed_line := Ui.add_label(book, missed_text, 18, Ui.DIM)
		missed_line.name = "MissedLine"

	var gap := Control.new()
	gap.custom_minimum_size = Vector2(0, 10)
	book.add_child(gap)

	Ui.add_ledger_row(book, "Income", "수입", ledger_amount(int(summary["income"]), "+"), 24)
	Ui.add_ledger_row(book, "Rent", "임대료", ledger_amount(int(summary["rent"]), "-"), 24)
	# 단가는 적지 않는다(결과마다 그때의 단가가 들어 있고, 날마다 달라질 수 있다).
	Ui.add_ledger_row(book, "Medical", "치료비  (%d회)" % summary["injuries"], ledger_amount(int(summary["medical"]), "-"), 24)
	shown_profit = int(summary["profit"])
	shown = true
	var profit_value := "%s%d" % ["+" if shown_profit >= 0 else "", shown_profit]
	Ui.add_ledger_row(book, "Profit", "오늘의 손익", profit_value, 34, true,
		Color.WHITE if shown_profit >= 0 else Ui.ACCENT, true)
	Ui.add_ledger_row(book, "Money", "소지금", "%d → %d" % [summary["money_start"], summary["money_after"]], 24)

	# 평판과 내일의 손님: 장부 패널 아래(나무 띠 위). 평판이 없는 하루면 만들지 않는다.
	if day.has_reputation() and summary.has("reputation"):
		_reputation_ledger = Ui.add_label(self, "", 16, Ui.ON_WOOD)
		_reputation_ledger.name = "ReputationLedger"
		_reputation_ledger.position = Vector2(40, 585)
		_reputation_ledger.size = Vector2(600, 46)

	_build_shop()

	_hint = Ui.add_label(self, SHOP_HINT, 16, Ui.ON_WOOD)
	_hint.name = "ShopHint"
	_hint.position = Vector2(656, 592)
	_hint.size = Vector2(592, 24)
	_hint.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT

	_proceed = Ui.add_button(self, "다음 날을 연다", 28, "Proceed", true)
	_proceed.position = Vector2(868, 622)
	_proceed.size = Vector2(380, 76)
	_proceed.pressed.connect(_next_day)

	var quit := Ui.add_button(self, "처음 화면으로", 18, "Quit")
	quit.position = Vector2(32, 638)
	quit.size = Vector2(220, 46)
	quit.pressed.connect(_quit)

	# 이 실행에서 내일의 아침을 적는 데 성공했을 때만 알린다(세션이 없거나 저장이 꺼져 있으면 없다).
	var session := get_node_or_null(^"/root/GameSession")
	if session != null:
		refresh_saved_note(int(session.get("saved_day")))

	refresh_shop()


## saved_day는 GameSession.saved_day다(마지막 쓰기가 실패했으면 0). 테스트가 직접 넣는다.
func refresh_saved_note(saved_day: int) -> void:
	var saved_now := day != null and saved_day == day.day_number + 1
	if _saved_note == null:
		if not saved_now:
			return
		_saved_note = Ui.add_label(self, SAVED_NOTE % (day.day_number + 1), 16, Ui.ON_WOOD)
		_saved_note.name = "SavedNote"
		_saved_note.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		_saved_note.position = Vector2(268, 650)
		_saved_note.size = Vector2(590, 24)
	_saved_note.visible = saved_now


## 가게의 노드를 한 번 만든다. 글과 눌림 여부는 refresh_shop()이 채운다.
func _build_shop() -> void:
	# 간격 4 · 버튼 높이 44는 다섯째 줄이 판에 들게 맞춘 값이다(결정 1245).
	var shop := Ui.add_panel(self, Rect2(656, 84, 592, 500), 4)
	Ui.add_label(shop, "살 것 — 효과는 내일부터", 20, Ui.DIM)
	_buy_upgrades = day.shop_upgrades()
	if _buy_upgrades.is_empty():
		Ui.add_label(shop, "살 것이 없다", 20)
	for upgrade in _buy_upgrades:
		var button := Ui.add_button(shop, "", 24, "Buy_%s" % upgrade.id)
		button.custom_minimum_size = Vector2(0, 44)
		button.pressed.connect(_buy.bind(upgrade))
		_buy_buttons.append(button)
		Ui.add_wrapped(shop, upgrade.description, 16, Ui.DIM)
	var gap := Control.new()
	gap.custom_minimum_size = Vector2(0, 6)
	shop.add_child(gap)
	_money_label = Ui.add_label(shop, "", 24)
	_money_label.name = "Money"


## 가게를 지금의 day에 맞춰 다시 그린다. 노드를 새로 만들지 않고 글과 disabled만 고친다.
## (같은 프레임에 지운 노드는 트리에 남아, 같은 이름의 새 버튼이 다른 이름을 받는다.)
func refresh_shop() -> void:
	if day == null or _proceed == null:
		return
	for i in _buy_buttons.size():
		var upgrade := _buy_upgrades[i]
		var button := _buy_buttons[i]
		if day.owns(upgrade):
			button.text = "%s — 샀다" % upgrade.display_name
			button.theme_type_variation = &"HaggledButton"
		else:
			button.text = "%s — 값 %d" % [upgrade.display_name, upgrade.price]
			if day.unlocked_today().has(upgrade.id):
				button.text += NEW_ITEM_TAIL
			button.theme_type_variation = &""
		button.disabled = not day.can_buy(upgrade)
	shown_money = day.money
	_money_label.text = "지금 소지금 %d" % shown_money
	# 내일의 손님 수는 살 때마다 다시 센다(결투 수를 올리는 것을 사면 아래 한계가 바뀐다).
	if _reputation_ledger != null:
		_reputation_ledger.text = reputation_ledger_text(day)

	# 살 것이 있으면 어떤 버튼에도 포커스를 두지 않는다(정산에서 넘어온 Space가 가게를 지나치지 않게).
	# 없으면 지금처럼 "다음 날을 연다"에 둔다.
	var buyable := day.has_buyable()
	_hint.visible = buyable
	if buyable:
		var focused := get_viewport().gui_get_focus_owner()
		if focused != null and is_ancestor_of(focused):
			get_viewport().gui_release_focus()
	else:
		_proceed.grab_focus()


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
