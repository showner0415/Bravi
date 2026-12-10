extends Control
## 카운터: 손님이 들어와 사연을 말한다. 맡거나 돌려보낸다. 맡기 전에 값을 올려 부를 수 있다(흥정. 한 번뿐이다).
## 하루에 맡는 결투 수는 정해져 있고 손님은 그보다 많이 올 수 있다. 문밖에 몇 명이 기다리는지는
## 보여 주지만 누구인지는 보여 주지 않는다.

const Ui := preload("res://scripts/day_ui.gd")

const SLIDE_TIME := 0.45
const DECLINE_NOTE := "돌려보내면 오늘 결투가 하나 준다"
const INJURY_RISK_NOTE := "다치면 오늘 결투가 하나 준다"
const INJURY_SPARED_NOTE := "이 일은 져도 오늘 결투가 줄지 않는다"
const INJURY_DONE_NOTE := "다쳤다 — 오늘 결투가 %d 줄었다"
# 막는 물건(계획 R03c). 이름은 코드에 박지 않는다.
const INJURY_WARDED_NOTE := "다쳐도 이번에는 오늘 결투가 줄지 않는다"
const WARD_USED_NOTE := "다쳤지만 결투는 줄지 않았다"
const WARD_USED_TAIL := " — 오늘은 더 막지 못한다"
# 이야기 손님(계획 R03b 결정 1233). 처음 값이고 판 R3b가 본다. 사연은 날을 말하지 않아 다시 와도 참이다.
const TALE_TAG_RETURNED := " · 다시 온 손님"
const TALE_TAG_PUT_OFF := " · 다시 온 손님 — 지난번에 돌려보냈다"
const TALE_TAG_LAST_DAY := " · 오늘까지인 일"
const TALE_NOTE_CLOSE := "이 일은 돌려보내면 다시 오지 않는다"
const TALE_NOTE_ONCE := "이 일은 돌려보내도 %d일차에 한 번 더 온다"
const TALE_NOTE_MORE := "이 일은 돌려보내도 %d일차에 다시 온다 — 앞으로 %d번"
const TALE_NOTE_LAST := "오늘까지인 일이다 — 돌려보내면 끝이다"
## 돌려보내기 아래의 줄. 오른쪽 끝을 900에 맞춰 AcceptNote(x 910~)와 겹치지 않게 한다.
const TALE_NOTE_RECT := Rect2(340, 662, 560, 22)
const TALE_NOTE_RECT_UNDER := Rect2(340, 684, 560, 22)
# 맡는 값의 방향만 알린다(숫자는 정산에서 보여 준다).
const HINT_BAD := "소문: 맡기만 해도 평판이 깎일 일이다"
const HINT_GOOD := "소문: 맡기만 해도 평판이 오를 일이다"
const GUEST_NOTE := "평판 별 %d — 오늘은 손님이 %d명 온다 (보통 %d명)"
# 오늘의 기본 보수 덧붙임(평판의 별). 손님 수가 보통과 다르면 GUEST_NOTE 뒤에 붙이고, 같으면 보수만 알린다.
const GUEST_NOTE_PAY := " · 보수 %+d%%"
const GUEST_NOTE_PAY_ONLY := "평판 별 %d — 오늘은 보수 %+d%%"
# 흥정("값을 올려 부른다")의 글. 성향 한 줄은 손님의 haggle_min_stars를 haggle_hint_index()로 옮겨 읽는다
# (배열을 그 값으로 바로 읽지 않는다). 정확한 별 수도, 받아 줄 확률도 보여 주지 않는다(사용자 결정 2026-11-20).
const HAGGLE_HINTS: Array[String] = [
	"흥정: 값을 올려 부를 수 없는 손님이다",
	"흥정: 값에 너그러운 손님이다",
	"흥정: 가게의 이름을 보고 값을 치를 손님이다",
	"흥정: 아주 이름난 가게라야 값을 올려 줄 손님이다",
]
# 흥정에 대한 손님의 대답(공통 문구). 의뢰에 그 대답이 없을 때 나온다. 성향 한 줄의 자리에 바뀌어 나온다.
const HAGGLE_AGREED := "좋습니다, 그 값에 하지요. 대신 흠 하나 없이 부탁드립니다."
const HAGGLE_REFUSED := "그 값은 못 드립니다. 처음 값으로 하지요 — 얹어 드리려던 것은 좀 줄이겠습니다."
# 흥정 전의 성향 한 줄 뒤에 붙는 거절의 대가(%d는 거절당했을 때의 팁 최대). 감점이 있을 때만 붙는다.
const HAGGLE_CUT := " — 거절당하면 팁 최대 %d"
const HAGGLE_BUTTON := "값을 올려 부른다"
const HAGGLE_BUTTON_AGREED := "올려 받기로 했다"
const HAGGLE_BUTTON_REFUSED := "거절당했다"
# 말풍선의 보수 줄과 그 꼬리. 흥정 전에는 받아 줬을 때의 값과 조건을 미리 보여 주고, 받아 준 뒤에는 조건만 남긴다.
# 거절당한 뒤에는 팁이 깎였다는 것을 알린다(보수 줄의 팁 최대는 이미 깎인 값이다).
const PAY_LINE := "기본 보수 %d · 팁 최대 %d"
const PAY_TAIL_OFFER := " (받아 주면 기본 보수 %d, 대신 100점이어야 팁까지 다 받는다)"
const PAY_TAIL_AGREED := " · 100점이어야 다 받는다"
const PAY_TAIL_REFUSED := " · 거절당해 팁이 깎였다"
# "오늘은 그만" 아래의 한 줄.
## %d는 돌아올 날(결정 511). 세션이 없거나 적힌 날이 없으면 QUIT_NOTE_PLAIN이다.
const QUIT_NOTE := "오늘 한 일은 남지 않는다 — 이어서 하면 %d일차 아침부터다"
const QUIT_NOTE_PLAIN := "오늘 한 일은 남지 않는다 — 이어서 하면 오늘 아침부터다"
# 짝이 있는 손님 자리(계획 047). 처음 값이고 V3의 장과 판 M-1이 본다.
const SWITCH_BUTTON := "%s의 말을 듣는다"
const SWITCH_LOCKED := "값을 불렀다 — 이쪽 편이다"
const PAIR_ACCEPT := "이쪽 편을 든다"
const PAIR_DECLINE := "둘 다 돌려보낸다"
const PAIR_OPPONENT_TAIL := " — 고르지 않은 쪽이 직접 칼을 든다"
const PARTNER_OFFSET := Vector2(-90, 24)
const PARTNER_SCALE := 0.92
const PARTNER_TINT := Color(0.62, 0.62, 0.66)
# 사연을 쪽으로 나눠 듣는 길(계획 U01 결정 6002~6010). 자리는 큰 판(BUBBLE_RECT) 기준이고 풍선 높이만큼 올린다(결정 6017).
const BUBBLE_RECT := Rect2(410, 70, 830, 440)
const SMALL_BUBBLE_HEIGHT := 270.0
const BUBBLE_INNER_MARGIN_X := 44.0
const END_BUBBLE_PAD := 16.0
const PAGE_NEXT_RECT := Rect2(960, 438, 258, 52)
const PAGE_ALL_RECT := Rect2(790, 444, 150, 44)
const PAGE_MARK_POS := Vector2(432, 456)
const PAGE_MARK := "%d/%d"
const PAGE_ALL_TEXT := "다 듣는다"
const PAGE_REPLAY_RECT := Rect2(1068, 86, 150, 28)
const PAGE_REPLAY_TEXT := "처음부터 다시"

## 하루 플레이의 상태. 비어 있으면 /root/GameSession의 것을 본다.
var day: DayState
## 화면에 내보인 문밖의 손님 수와 오늘 남은 결투 수(계산 그대로. 머리 줄에는 남은 손님 수로 자른 값을 적는다).
## 내보인 것이 없으면 -1.
var shown_waiting := -1
var shown_duels_left := -1
## 화면에 내보인 평판. 평판이 없으면 -1.
var shown_reputation := -1
## 흥정의 버튼과, 흥정에 따라 글이 바뀌는 말풍선의 두 줄(성향 한 줄, 보수 줄). 없으면 null이다.
var _haggle_button: Button
var _haggle_line: Label
var _pay_line: Label
var _switch_button: Button
var _dialogue_flow: TextFlow
## 화면이 열린 때(Time.get_ticks_msec()). 열린 직후의 누름을 삼키는 데 쓴다(Ui.swallow_arrival_press).
var _opened_msec := 0
## FOLLOW는 현재 씬이고 설정이 허락할 때만 쪽으로 듣는다(결정 6008). _ready 전에 넣은 값이 이긴다.
var page_mode := DialoguePages.Mode.FOLLOW
## 지금 보이는 쪽 수. 쪽으로 듣는 중이 아니면 0이다.
var shown_pages := 0
var _dialogue: Label
var _dialogue_text := ""
var _page_ends := PackedInt32Array()
## 쪽을 듣는 동안 숨긴 노드(펼칠 때 그것만 되살린다, 결정 6003).
var _held_back: Array[CanvasItem] = []
## 쪽 동안 숨길 후보(한 번 모음 — 다시 듣기가 같은 것을 다시 숨긴다, 결정 7003).
var _page_hold: Array[CanvasItem] = []
var _page_replay: Button
var _flowed_once := false
var _page_next: Button
var _page_all: Button
var _page_mark: Label
var _bubble_panel: Control
var _last_page_msec := -100000
var _dialogue_speaker: StringName = &""
var _flow_after: TextFlow
var _flow_held := false
## 글의 흐름을 끝낸 누름의 프레임 — 같은 누름이 쪽까지 넘기지 않게 한다.
var _flow_skip_frame := -1
var _prologue: Node

## 손님의 haggle_min_stars를 HAGGLE_HINTS의 칸(0~3)으로 옮긴다.
static func haggle_hint_index(min_stars: int) -> int:
	if min_stars <= 0:
		return 0
	if min_stars <= 2:
		return 1
	if min_stars <= 4:
		return 2
	return 3


## 새 씬이 같은 손님을 다시 여는 길(편 바꿈)이라 정적이다.
static var _side_switch_pending := false


func _ready() -> void:
	_opened_msec = Time.get_ticks_msec()
	var session := get_node_or_null(^"/root/GameSession")
	if day == null and session != null and session.get("day") is DayState:
		day = session.get("day")
	Ui.add_background(self)
	SoundKeys.enter_scene(&"counter")
	if day == null or day.phase != DayState.Phase.COUNTER or day.current_commission() == null:
		# 잘못 열렸다(이 씬만 실행 등). _ready 안에서는 씬을 바꿀 수 없으므로 미룬다.
		day = null
		call_deferred("_return_to_title")
		return
	# 짝 손님은 편을 바꿔 다시 열려도 서는 소리는 한 번(부록 B).
	if not _side_switch_pending:
		SoundKeys.play(&"counter_enter")
	_side_switch_pending = false
	_build(day.current_commission())


## 열린 직후의 마우스 버튼·키 입력은 삼킨다(앞 화면의 두 번째 누름이 여기 버튼을 누르지 않게).
func _input(event: InputEvent) -> void:
	Ui.swallow_arrival_press(self, event, _opened_msec)


func _build(commission: Commission) -> void:
	Ui.add_room(self)
	Ui.add_header_rule(self)
	shown_waiting = day.waiting_count()
	shown_duels_left = day.duels_left()
	# 머리 줄의 남은 결투는 지금 손님과 문밖 손님을 합친 수를 넘지 않게 적는다(손님이 모자라면 그만큼만 치른다).
	var duels_to_show := mini(shown_duels_left, shown_waiting + 1)
	var header := Ui.add_label(self, "%d일차 · 손님 %d/%d (문밖에 %d명) · 오늘 남은 결투 %d · 소지금 %d" % [
		day.day_number, day.index + 1, day.commission_count(), shown_waiting, duels_to_show, day.money], 24)
	header.name = "Header"
	header.position = Vector2(32, 16)
	# 방금 돌려보낸 손님의 한마디. 손님을 맡으면 사라진다.
	var declined_line := Ui.add_declined_line(self, day.last_declined, Rect2(32, 42, 1216, 20))
	var declined_flow: TextFlow = null
	if declined_line != null:
		var declined_text := String(day.last_declined.get("line", ""))
		# 6075: 인물의 말만 흐른다(앞머리는 처음부터 보인다)
		declined_flow = TextFlow.attach(declined_line, StringName(String(day.last_declined.get("client_name", ""))),
			_flow_scope(), declined_line.text.length() - declined_text.length())
	# 다친 것이 실제로 손님을 못 만나게 하는 자리에서만 말한다(계획 R03 결정 1208). 한마디가 있으면 그 자리는 한마디가 먼저다.
	if declined_line == null and day.duels_lost() > 0 and shown_waiting >= shown_duels_left:
		var injury_done := Ui.add_label(self, INJURY_DONE_NOTE % day.duels_lost(), 16, Ui.DIM)
		injury_done.name = "InjuryNote"
		injury_done.position = Vector2(32, 42)
	elif declined_line == null and _wards_used_today() > 0:
		var ward_text := WARD_USED_NOTE + (WARD_USED_TAIL if day.injury_wards_left() == 0 else "")
		var ward_done := Ui.add_label(self, ward_text, 16, Ui.DIM)
		ward_done.name = "WardNote"
		ward_done.position = Vector2(32, 42)
	if day.has_reputation():
		shown_reputation = day.reputation
		var reputation := Ui.add_label(self, Ui.reputation_text(day), 20, Ui.ACCENT)
		reputation.name = "ReputationLabel"
		reputation.position = Vector2(848, 18)
		reputation.size = Vector2(400, 28)
		reputation.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
		# 그날의 첫 카운터: 평판 때문에 손님 줄이나 기본 보수가 보통과 다르면 알린다(돌려보낸 손님의 한마디와 같은 자리다.
		# 첫 카운터에는 한마디가 없다).
		var base := day.data.base_guests if day.data != null else 0
		var pay_percent := day.reputation_pay_percent()
		var first_counter := day.index == 0 and day.results.is_empty() and day.declined.is_empty()
		if first_counter and base > 0 and (day.commission_count() != base or pay_percent != 0):
			var guest_text := GUEST_NOTE_PAY_ONLY % [day.reputation_stars(), pay_percent]
			if day.commission_count() != base:
				guest_text = GUEST_NOTE % [day.reputation_stars(), day.commission_count(), base]
				if pay_percent != 0:
					guest_text += GUEST_NOTE_PAY % pay_percent
			var guests := Ui.add_label(self, guest_text, 16, Ui.DIM)
			guests.name = "GuestNote"
			guests.position = Vector2(32, 42)

	# 말하지 않는 쪽은 말하는 쪽 뒤에 흐리게 서 있다(결정 751). 이름 글은 말하는 쪽의 것과 겹치니 숨긴다.
	var partner := day.partner_commission()
	if partner != null:
		var behind := Ui.make_client(partner.client_name, partner.client_portrait)
		behind.name = "Partner"
		behind.position = Ui.CLIENT_POS + PARTNER_OFFSET
		behind.scale = Vector2(PARTNER_SCALE, PARTNER_SCALE)
		behind.modulate = PARTNER_TINT
		for child in behind.get_children():
			if child is Label:
				child.visible = false
		add_child(behind)
	# 의뢰인은 카운터 뒤에 선다(카운터를 나중에 붙인다). 옆에서 한 번 미끄러져 들어온다.
	var client := Ui.make_client(commission.client_name, commission.client_portrait)
	client.name = "Client"
	# 그림은 루트보다 오른쪽으로 넓으니 그림의 오른쪽 끝이 화면 왼쪽 끝에 오는 데서 시작한다(결정 346).
	var start_x: float = -Ui.CLIENT_ART_RECT.end.x if commission.client_portrait != null else -Ui.CLIENT_SIZE.x
	client.position = Vector2(start_x, Ui.CLIENT_POS.y)
	add_child(client)
	var tween := create_tween()
	tween.tween_property(client, "position", Ui.CLIENT_POS, SLIDE_TIME) \
		.set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
	Ui.add_counter_front(self)

	# 말풍선: 사연 전문, 조건, 상대, 보수.
	var bubble := Ui.add_panel(self, BUBBLE_RECT, 12)
	var head_text := commission.client_name + _tale_tag_text()
	var dialogue_text := commission.dialogue
	if day.story_on():
		head_text = commission.client_name + _story_tag_text() + _tale_tag_text() + _story_retry_tag()
		dialogue_text = day.current_dialogue()
	Ui.add_panel_head(bubble, head_text)
	var dialogue := Ui.add_wrapped(bubble, dialogue_text, 20)
	dialogue.name = "Dialogue"
	_dialogue = dialogue
	_dialogue_text = dialogue_text
	_dialogue_speaker = StringName(commission.client_name)
	_dialogue_flow = null
	# 6075: 사연은 돌려보낸 말 뒤에 흐르고, 첫머리 판이 서면 판이 닫힐 때까지 붙든다(붙이는 것은 쪽을 정한 뒤 — _flow_dialogue)
	_flow_after = declined_flow
	_flow_held = day.story_on() and day.prologue_text() != ""
	var bubble_hold_from := bubble.get_child_count()
	Ui.add_wrapped(bubble, "\n".join(commission.describe()), 18, Ui.ACCENT)
	# 견본처럼 조건은 사연 바로 아래에, 소문·흥정·상대·보수는 패널 바닥에 붙는다.
	var gap := Control.new()
	gap.mouse_filter = Control.MOUSE_FILTER_IGNORE
	gap.size_flags_vertical = Control.SIZE_EXPAND_FILL
	bubble.add_child(gap)
	if day.has_reputation():
		var accept := int(commission.reputation_effect.get("accept", 0))
		if accept != 0:
			var hint := Ui.add_label(bubble, HINT_GOOD if accept > 0 else HINT_BAD, 18, Color.WHITE if accept > 0 else Ui.ACCENT)
			hint.name = "ReputationHint"
	# 흥정의 한 줄: 손님의 성향이고, 흥정한 뒤에는 손님의 대답이다. 흥정이 켜져 있을 때만 있다.
	if day.effective_rules().haggle_bonus_percent > 0:
		_haggle_line = Ui.add_label(bubble, "", 18, Ui.DIM)
		_haggle_line.name = "HaggleLine"
	var opponent_text := "상대: %s" % (commission.opponent.style_label(day.day_number) if commission.opponent != null else "?")
	if partner != null:
		opponent_text += PAIR_OPPONENT_TAIL
	Ui.add_label(bubble, opponent_text, 18, Ui.DIM)
	# 보수 줄. 글은 _refresh_haggle()이 채운다(흥정에 따라 바뀐다).
	_pay_line = Ui.add_label(bubble, "", 18, Ui.DIM)
	_pay_line.name = "PayLine"

	var self_hold_from := get_child_count()
	# 흥정의 버튼: 값을 올려 부를 수 있는 손님이거나, 이 손님에게 이미 흥정했을 때만 있다.
	if day.can_haggle() or day.haggle_state() != DayState.Haggle.NONE:
		_haggle_button = Ui.add_button(self, HAGGLE_BUTTON, 18, "Haggle")
		_haggle_button.position = Vector2(410, 600)
		_haggle_button.size = Vector2(210, 56)
		_haggle_button.set_meta(&"sound", &"")
		_haggle_button.pressed.connect(_on_haggle)
	# 버튼은 _refresh_haggle()보다 먼저 만든다: 흥정한 뒤 새로 연 카운터에서도 꺼진 채 서야 한다(결정 751).
	if partner != null:
		_switch_button = Ui.add_button(self, SWITCH_BUTTON % partner.client_name, 18, "SwitchSide")
		_switch_button.position = Vector2(40, 588)
		_switch_button.size = Vector2(330, 50)
		_switch_button.pressed.connect(_on_switch_side)
	_refresh_haggle()

	var proceed := Ui.add_button(self, PAIR_ACCEPT if partner != null else "맡는다", 28, "Proceed", true)
	proceed.position = Vector2(900, 590)
	proceed.size = Vector2(320, 76)
	proceed.set_meta(&"sound", &"")
	proceed.pressed.connect(_accept)

	var decline := Ui.add_button(self, PAIR_DECLINE if partner != null else "돌려보낸다", 20, "Decline")
	decline.position = Vector2(640, 600)
	decline.size = Vector2(230, 56)
	decline.set_meta(&"sound", &"")
	decline.pressed.connect(_decline)
	if shown_waiting < shown_duels_left:
		# 대신 올 손님이 모자라다: 지금 돌려보내면 오늘 치를 수 있는 결투가 하나 준다.
		var note := Ui.add_label(self, DECLINE_NOTE, 16, Ui.ON_WOOD)
		note.name = "DeclineNote"
		note.position = Vector2(640, 662)
	_add_tale_note(shown_waiting < shown_duels_left)
	# 다쳐도 문밖의 손님을 다 만나는 자리에서는 경고가 헛말이라 서지 않는다.
	if day.effective_rules().injury_duel_cost_for(day.day_number) > 0 \
			and shown_duels_left > 1 and shown_waiting >= shown_duels_left - 1:
		var accept_text := INJURY_RISK_NOTE
		if commission.spares_injury_duel():
			accept_text = INJURY_SPARED_NOTE
		elif day.injury_wards_left() > 0:
			accept_text = INJURY_WARDED_NOTE
		var accept_note := Ui.add_label(self, accept_text, 16, Ui.ON_WOOD)
		accept_note.name = "AcceptNote"
		accept_note.position = Vector2(910, 670)

	var self_hold_to := get_child_count()
	var quit := Ui.add_button(self, "오늘은 그만", 16, "Quit")
	quit.position = Vector2(40, 650)
	quit.size = Vector2(170, 42)
	quit.pressed.connect(_quit)
	# 하루 중에 그만두면 버려지는 것을 누르기 전에 알린다(저장은 하루 단위다).
	var quit_session := get_node_or_null(^"/root/GameSession")
	var resume_day := int(quit_session.call("resume_day")) if quit_session != null else 0
	var quit_note := Ui.add_label(self, QUIT_NOTE % resume_day if resume_day > 0 else QUIT_NOTE_PLAIN, 14, Ui.ON_WOOD)
	quit_note.name = "QuitNote"
	quit_note.position = Vector2(40, 694)
	# 쪽 노드는 첫머리 판보다 먼저 붙인다(판이 위에 덮이게). 한 번에 보이는 길은 새 노드도 표시도 남기지 않는다(결정 6014).
	_page_ends = DialoguePages.page_ends(_dialogue_text)
	if DialoguePages.wants_pages(page_mode, Ui.is_current_scene(self), _settings_all_at_once(),
			day.dialogue_heard(_dialogue_text), _page_ends.size()):
		_start_pages(bubble, bubble_hold_from, self_hold_from, self_hold_to)
	else:
		# 쪽으로 다 들은 사연은 다시 흐르지 않는다(결정 6006 — 끝 자리에서 붙인다)
		_flow_dialogue(_dialogue_text.length() if day.dialogue_heard(_dialogue_text) else 0)
	if day.story_on():
		_add_prologue()

	# 버튼은 의뢰인이 다 들어오기를 기다리지 않는다. 다만 열린 뒤 Ui.ARRIVAL_GUARD_MSEC 동안은 누름을 삼킨다(_input).
	# 어떤 버튼에도 포커스를 두지 않는다(정산에서 넘어온 Space가 사연을 읽기도 전에 대신 고르지 않게). Space는 사연 넘김에만 쓴다(결정 6004).


## 머리 줄의 꼬리표. 이야기 손님이 아니거나 값이 꺼져 있으면 빈 글이라 머리가 그대로다.
func _tale_tag_text() -> String:
	match day.tale_tag():
		DayState.TaleTag.LAST_DAY:
			return TALE_TAG_LAST_DAY
		DayState.TaleTag.PUT_OFF:
			return TALE_TAG_PUT_OFF
		DayState.TaleTag.RETURNED:
			return TALE_TAG_RETURNED
	return ""


## 장의 열쇠 손님의 꼬리표 " · 이야기 N장"(결정 1604). 곁 이야기 · 장 밖 손님은 빈 글.
func _story_tag_text() -> String:
	var info := day.current_chapter_info()
	if info.is_empty() or not bool(info["is_key"]):
		return ""
	return StoryText.chapter_tag(int(info["index"]), day.schedule.chapters)


## 5장 꼴에서 지고 다시 청한 첫날의 꼬리.
func _story_retry_tag() -> String:
	var info := day.current_chapter_info()
	if info.is_empty() or not bool(info["is_key"]) or not bool(info["retry_today"]):
		return ""
	return StoryText.RETRY_TAG


## 첫머리의 글 판(결정 1602). 글이 비면(이미 봤거나 첫 카운터가 아님) 서지 않는다. 간판 줄은 1일차의 판에만 붙는다.
func _add_prologue() -> void:
	var text := day.prologue_text()
	if text == "":
		return
	var sign_text := ""
	if day.day_number == 1:
		sign_text = (day.schedule.chapters[0] as StoryChapter).prologue_sign
	var panel := ProloguePanel.open(self, text, sign_text)
	_prologue = panel
	panel.dismissed.connect(_on_prologue_dismissed)
	if is_instance_valid(_dialogue_flow):
		panel.dismissed.connect(_dialogue_flow.resume)  # 6075


## 6071: 그날(같은 DayState의 같은 날) 안에서만 다시 보는 글을 기억한다.
func _flow_scope() -> String:
	return "%d:%d" % [day.get_instance_id(), day.day_number]


func _on_prologue_dismissed() -> void:
	if day != null:
		day.mark_prologue_seen()
	if is_paging():
		_hold_presses()


func is_paging() -> bool:
	return _page_next != null


func page_count() -> int:
	return _page_ends.size()


## 설정이 없거나 칸이 없으면(대역) 한 번에 보인다(결정 6008).
func _settings_all_at_once() -> bool:
	var settings := get_node_or_null(^"/root/Settings")
	if settings == null:
		return true
	var value: Variant = settings.get("dialogue_all_at_once")
	return value == null or bool(value)


func _start_pages(bubble: VBoxContainer, bubble_from: int, self_from: int, self_to: int) -> void:
	for i in range(bubble_from, bubble.get_child_count()):
		if bubble.get_child(i) is CanvasItem:
			_page_hold.append(bubble.get_child(i))
	for i in range(self_from, self_to):
		if get_child(i) is CanvasItem:
			_page_hold.append(get_child(i))
	_bubble_panel = bubble.get_parent().get_parent() as Control
	_bubble_panel.gui_input.connect(_on_bubble_input)
	var settings := get_node_or_null(^"/root/Settings")
	if settings != null and settings.has_signal("changed"):
		settings.connect("changed", _on_settings_changed)
	_open_pages()


## 첫 쪽 듣기. 처음 듣기와 다시 듣기가 같은 길이다(7003).
func _open_pages() -> void:
	for item in _page_hold:
		if is_instance_valid(item):
			_hold_back(item)
	var height := _paged_bubble_height()
	var lift := Vector2(0.0, height - BUBBLE_RECT.size.y)
	_page_next = Ui.add_button(self, "", 20, "PageNext")
	_page_next.position = PAGE_NEXT_RECT.position + lift
	_page_next.size = PAGE_NEXT_RECT.size
	_page_next.focus_mode = Control.FOCUS_NONE
	_page_next.pressed.connect(_on_page_press)
	_page_all = Ui.add_button(self, PAGE_ALL_TEXT, 16, "PageAll")
	_page_all.position = PAGE_ALL_RECT.position + lift
	_page_all.size = PAGE_ALL_RECT.size
	_page_all.focus_mode = Control.FOCUS_NONE
	_page_all.pressed.connect(reveal_all)
	_page_mark = Ui.add_label(self, "", 16, Ui.DIM)
	_page_mark.name = "PageMark"
	_page_mark.position = PAGE_MARK_POS + lift
	shown_pages = 1
	# 글을 먼저 넣는다 — 줄바꿈 전의 라벨 폭(한 줄 전체)에 판이 넓어지지 않게.
	_show_page()
	_set_bubble_height(height)


## 사연마다 한 번 고르는 풍선 높이(결정 6015). 넘기는 동안 다시 정하지 않는다.
func _paged_bubble_height() -> float:
	if DialoguePages.fits_small_bubble(_dialogue_text, _page_ends):
		return SMALL_BUBBLE_HEIGHT
	return BUBBLE_RECT.size.y


## 최소 크기를 먼저 넣는다 — size가 옛 최소 높이에 막히지 않게(결정 6018).
func _set_bubble_height(height: float) -> void:
	var box := Vector2(BUBBLE_RECT.size.x, height)
	_bubble_panel.custom_minimum_size = box
	_bubble_panel.size = box
	# 짓는 프레임에는 라벨의 최소 높이가 아직 옛 값일 수 있다 — 다음 프레임에 한 번 더 맞춘다.
	_bubble_panel.set_deferred(&"size", box)


## 그때 보이던 것만 숨기고 담는다(펼칠 때 그것만 되살린다).
func _hold_back(node: Node) -> void:
	var item := node as CanvasItem
	if item == null or not item.visible:
		return
	item.visible = false
	_held_back.append(item)


func _show_page() -> void:
	_drop_flow()
	_dialogue.text = DialoguePages.page_text(_dialogue_text, _page_ends, shown_pages)
	_flow_dialogue(0)
	_page_mark.text = PAGE_MARK % [shown_pages, _page_ends.size()]
	_page_next.text = DialoguePages.reply_text(day.day_number + day.index * 3, shown_pages)


## 보호 없이 한 쪽 넘긴다(테스트가 부른다). 마지막 쪽이 되면 끝 꼴로 선다.
func next_page() -> void:
	if not is_paging():
		return
	shown_pages += 1
	if shown_pages >= _page_ends.size():
		_finish_pages()
	else:
		_show_page()


## 끝 꼴 = 마지막 쪽만 + 처음부터 다시(7002). 끝까지 들은 사연으로 적는다(결정 6014).
func _finish_pages() -> void:
	shown_pages = _page_ends.size()
	_drop_flow()
	_dialogue.text = DialoguePages.page_text(_dialogue_text, _page_ends, shown_pages)
	_flow_dialogue(0)
	_restore_held()
	_set_bubble_height(_end_bubble_height())
	_free_page_nodes()
	day.mark_dialogue_heard(_dialogue_text)
	_hold_presses()
	_add_page_replay()


## 결정 7008: 끝 꼴의 판은 내용 높이에 맞춘다(사용자 2026-12-11). 숨겼던 자동 줄바꿈 라벨은 폭 0에서 잰 낡은 최소 높이를 가질 수 있어 폭을 넣고 다시 잰다.
func _end_bubble_height() -> float:
	if _bubble_panel == null or _dialogue == null:
		return BUBBLE_RECT.size.y
	var vbox := _dialogue.get_parent() as Control
	if vbox == null:
		return BUBBLE_RECT.size.y
	# 판의 폭은 고정이다 — 아직 배치되지 않은 VBox의 폭은 믿지 않는다.
	var inner_w: float = BUBBLE_RECT.size.x - BUBBLE_INNER_MARGIN_X
	for child in vbox.get_children():
		var label := child as Label
		if label != null and label.visible and label.autowrap_mode != TextServer.AUTOWRAP_OFF:
			label.size.x = inner_w
			label.update_minimum_size()
	_bubble_panel.custom_minimum_size = Vector2(BUBBLE_RECT.size.x, 0.0)
	var content_h: float = _bubble_panel.get_combined_minimum_size().y
	return minf(content_h + END_BUBBLE_PAD, BUBBLE_RECT.size.y)


## 처음 듣기와 같은 길로 첫 쪽부터 다시 넘긴다(7003). 말풍선 클릭 · Space는 겸하지 않는다.
func replay_pages() -> void:
	if is_paging() or _page_replay == null:
		return
	_free_page_replay()
	_open_pages()


## 남은 쪽을 원문 전체로 한 번에 편다(7004). 쪽으로 듣는 중도 끝 꼴도 아니면 아무것도 안 한다. 끝까지 들은 사연으로 적는다(결정 6014).
func reveal_all() -> void:
	if not is_paging() and _page_replay == null:
		return
	shown_pages = _page_ends.size()
	_drop_flow()
	_dialogue.text = _dialogue_text
	# 한 번에 펼치면 흐르지 않는다(끝 자리에서 붙여 곧 끝난다 — 노드의 꼴은 한 번에 보이는 길과 같게)
	_flow_dialogue(_dialogue_text.length())
	_restore_held()
	if _bubble_panel != null:
		_set_bubble_height(BUBBLE_RECT.size.y)
	_free_page_nodes()
	_free_page_replay()
	day.mark_dialogue_heard(_dialogue_text)
	_hold_presses()


func _restore_held() -> void:
	for item in _held_back:
		if is_instance_valid(item):
			item.visible = true
	_held_back.clear()


## remove_child 뒤 queue_free — 같은 프레임의 find_child가 옛 노드를 집지 않게.
func _free_page_nodes() -> void:
	for node: Node in [_page_next, _page_all, _page_mark]:
		if node != null:
			remove_child(node)
			node.queue_free()
	_page_next = null
	_page_all = null
	_page_mark = null


func _add_page_replay() -> void:
	_page_replay = Ui.add_button(self, PAGE_REPLAY_TEXT, 16, "PageReplay")
	_page_replay.position = PAGE_REPLAY_RECT.position
	_page_replay.size = PAGE_REPLAY_RECT.size
	_page_replay.focus_mode = Control.FOCUS_NONE
	_page_replay.pressed.connect(replay_pages)


func _free_page_replay() -> void:
	if _page_replay == null:
		return
	remove_child(_page_replay)
	_page_replay.queue_free()
	_page_replay = null


## 쪽마다 그 쪽의 글을 처음부터 흐른다. 돌려보낸 말 뒤 · 첫머리 판의 붙듦은 이 카운터의 첫 흐름에만(6075 · 7006).
func _flow_dialogue(from: int) -> void:
	var first := from <= 0 and not _flowed_once
	_dialogue_flow = TextFlow.attach(_dialogue, _dialogue_speaker, _flow_scope(), from,
		_flow_after if first else null, _flow_held and first)
	_flowed_once = true
	_dialogue_flow.flow_finished.connect(_on_flow_finished)


## 글을 바꾸기 전에 뗀다 — 옛 글의 자수로 새 글을 가리지 않게.
func _drop_flow() -> void:
	if not is_instance_valid(_dialogue_flow):
		return
	_dialogue_flow.flow_finished.disconnect(_on_flow_finished)
	_dialogue_flow.get_parent().remove_child(_dialogue_flow)
	_dialogue_flow.queue_free()
	_dialogue_flow = null


func _on_flow_finished(_speaker: StringName, skipped: bool) -> void:
	if skipped:
		_flow_skip_frame = Engine.get_process_frames()


## 앞 넘김에서 PAGE_GUARD_MSEC 안의 두 번째는 무시한다(빠른 두 번 누름 = 한 쪽, 결정 6004).
func _on_page_press() -> void:
	if not is_paging():
		return
	if _flow_skip_frame == Engine.get_process_frames():
		return
	var now := Time.get_ticks_msec()
	if DialoguePages.too_soon(_last_page_msec, now):
		return
	_last_page_msec = now
	next_page()


func _on_bubble_input(event: InputEvent) -> void:
	var click := event as InputEventMouseButton
	if click != null and click.pressed and click.button_index == MOUSE_BUTTON_LEFT:
		_on_page_press()


## 듣는 중에 설정에서 한 번에 보기로 바꾸면 펼친다(결정 6010). 끝 꼴에서도(7004). 거짓으로 바꾼 것은 다음 손님부터다.
func _on_settings_changed(section: StringName, key: StringName) -> void:
	if (is_paging() or _page_replay != null) and section == &"reading" and key == &"dialogue_all_at_once" and _settings_all_at_once():
		reveal_all()


## 마지막 대답을 연달아 누른 손이 막 선 버튼에 닿지 않게 도착 보호를 다시 건다(결정 6009).
func _hold_presses() -> void:
	_opened_msec = Time.get_ticks_msec()


## 키 넘김은 포커스가 없고 첫머리 판 · 멈춤 메뉴가 없을 때만이다(결정 6004).
func _page_keys_open() -> bool:
	if get_viewport().gui_get_focus_owner() != null or get_node_or_null(^"PauseMenu") != null:
		return false
	return _prologue == null or not is_instance_valid(_prologue) or _prologue.is_queued_for_deletion()


## 돌려보내기 아래의 한 줄: 닫힘 / 다시 올 날(한 번 더 · 앞으로 n번) / 마감 날의 끝(마감의 글이 이긴다). 아직 안 한 이야기가 아니면 노드를 만들지 않는다.
func _add_tale_note(under_decline_note: bool) -> void:
	var back := day.tale_decline_back_day()
	if back == 0:
		return
	var text := TALE_NOTE_CLOSE
	if day.tale_tag() == DayState.TaleTag.LAST_DAY:
		text = TALE_NOTE_LAST
	elif back > 0:
		var left := day.tale_returns_left()
		text = TALE_NOTE_ONCE % back if left <= 1 else TALE_NOTE_MORE % [back, left]
	var note := Ui.add_label(self, text, 16, Ui.ON_WOOD)
	note.name = "TaleNote"
	var rect := TALE_NOTE_RECT_UNDER if under_decline_note else TALE_NOTE_RECT
	note.position = rect.position
	note.size = rect.size
	note.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT


## 오늘 물건이 막은 부상의 결투 감소 수.
func _wards_used_today() -> int:
	var used := 0
	for result in day.results:
		used += int(result.get("duel_warded", 0))
	return used


## 흥정의 버튼과 말풍선의 두 줄을 지금 상태로 채운다. 노드는 새로 만들지 않는다.
## 버튼이나 성향 한 줄이 없는 손님(흥정할 수 없는 손님, 흥정이 꺼진 규칙)에서도 부른다.
func _refresh_haggle() -> void:
	if day == null or day.current_commission() == null:
		return
	var commission := day.current_commission()
	var state := day.haggle_state()
	if _switch_button != null and day.partner_commission() != null:
		_switch_button.disabled = not day.can_switch_side()
		_switch_button.text = SWITCH_BUTTON % day.partner_commission().client_name if day.can_switch_side() else SWITCH_LOCKED
	if _haggle_button != null:
		_haggle_button.disabled = state != DayState.Haggle.NONE
		if state == DayState.Haggle.AGREED:
			_haggle_button.text = HAGGLE_BUTTON_AGREED
			_haggle_button.theme_type_variation = &"HaggledButton"
		elif state == DayState.Haggle.REFUSED:
			_haggle_button.text = HAGGLE_BUTTON_REFUSED
		else:
			_haggle_button.text = HAGGLE_BUTTON
	if _haggle_line != null:
		var hint_text: String = HAGGLE_HINTS[haggle_hint_index(commission.haggle_min_stars)]
		if state == DayState.Haggle.AGREED:
			hint_text = commission.haggle_agree_line if commission.haggle_agree_line != "" else HAGGLE_AGREED
		elif state == DayState.Haggle.REFUSED:
			hint_text = commission.haggle_refuse_line if commission.haggle_refuse_line != "" else HAGGLE_REFUSED
		elif day.can_haggle():
			# 흥정 전: 거절당했을 때의 팁 최대를 미리 보여 준다. 받아 줄 확률은 보여 주지 않는다.
			var refused_rules := day.haggle_refused_rules()
			if refused_rules.haggle_refuse_tip_cut_percent > 0:
				hint_text += HAGGLE_CUT % DayState.boosted_tip_max(commission.tip_max, refused_rules)
		_haggle_line.text = hint_text
	if _pay_line != null:
		# 둘 다 오늘 실제로 받을 수 있는 최대다(정산과 같은 규칙). 기본 보수에는 오늘의 평판(별)과 받아 준 흥정의
		# 덧붙임이, 팁 최대에는 가진 업그레이드의 덧붙임이 들어 있다.
		var today_rules := day.settle_rules()
		var pay_text := PAY_LINE % [DayState.boosted_base_max(commission.base_reward, today_rules),
			DayState.boosted_tip_max(commission.tip_max, today_rules)]
		if day.can_haggle():
			# 흥정 전: 받아 줬을 때의 기본 보수와 조건을 미리 보여 준다(받아 주면 되돌릴 수 없다).
			pay_text += PAY_TAIL_OFFER % DayState.boosted_base_max(commission.base_reward, day.haggle_preview_rules())
		elif state == DayState.Haggle.AGREED:
			pay_text += PAY_TAIL_AGREED
		elif state == DayState.Haggle.REFUSED and today_rules.haggle_refuse_tip_cut_percent > 0:
			pay_text += PAY_TAIL_REFUSED
		_pay_line.text = pay_text


## 값을 올려 부른다. 손님이 받아 주거나 거절한다(확률에 따른 무작위). 어느 쪽이든 버튼은 다시 눌리지 않는다.
func _on_haggle() -> void:
	if day == null or not day.haggle():
		return
	_refresh_haggle()
	var haggled := day.haggle_state()
	if _haggle_line != null and (haggled == DayState.Haggle.AGREED or haggled == DayState.Haggle.REFUSED):
		# 6075: 흥정 대답은 손님의 말이라 흐른다
		TextFlow.attach(_haggle_line, StringName(day.current_commission().client_name), _flow_scope())
	SoundKeys.play(&"counter_haggle_agreed" if day.haggle_state() == DayState.Haggle.AGREED else &"counter_haggle_refused")
	# 어떤 버튼에도 포커스를 두지 않는다(카운터의 다른 버튼과 같다).
	if _haggle_button != null:
		_haggle_button.release_focus()


## 짝의 말을 듣는다: 바뀌었을 때만 씬을 다시 연다(다른 쪽이 앞으로 미끄러져 나온다).
func _on_switch_side() -> void:
	if day == null or not day.switch_side():
		return
	_side_switch_pending = true
	_go()


func _accept() -> void:
	if day == null or not day.accept():
		return
	SoundKeys.play(&"counter_accept")
	_go()


func _decline() -> void:
	if day == null or not day.decline():
		return
	SoundKeys.play(&"counter_refuse")
	_go()


## Esc: 같은 멈춤 창을 "잠깐"으로 연다(계획 S02 Q3). 시간은 흐르지 않으니 멈출 것은 없다.
func _unhandled_input(event: InputEvent) -> void:
	if is_paging() and event.is_action_pressed(&"ui_accept") and _page_keys_open():
		_on_page_press()
		get_viewport().set_input_as_handled()
		return
	if day != null and event.is_action_pressed(&"ui_cancel"):
		if PauseMenu.open_for_day(self, day, _quit) != null:
			get_viewport().set_input_as_handled()


func _quit() -> void:
	var session := Ui.current_session(self)
	if session == null:
		return
	session.call("end_day_play")
	session.call("go_to_title")


## 지금 단계의 씬으로 간다. 다른 씬 아래에 붙어 있을 때(테스트)는 아무 데도 가지 않는다.
func _go() -> void:
	var session := Ui.current_session(self)
	if session != null:
		session.call("go_to_phase_scene")


func _return_to_title() -> void:
	var session := Ui.current_session(self)
	if session != null:
		session.call("go_to_title")
