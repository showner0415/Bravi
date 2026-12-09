extends Node
## 오토로드 GameSession. 씬 사이에 넘길 것을 보관하고, 하루 플레이의 씬 전환을 맡는다.

const DAY_PATH := "res://data/days/day_01.tres"
const ECONOMY_PATH := "res://data/economy_rules.tres"
const CATALOG_PATH := "res://data/upgrade_catalog.tres"
const SCHEDULE_PATH := "res://data/day_schedule.tres"
const REPUTATION_PATH := "res://data/reputation_rules.tres"
const TITLE_PATH := "res://scenes/ui/title.tscn"
const SELECT_PATH := "res://scenes/ui/commission_select.tscn"
# 씬 경로는 문자열로 둔다: change_scene_to_file과 테스트의 _spawn_screen이 경로로 부르고, preload하면 오토로드가 씬 넷을 미리 불러온다.
const COUNTER_PATH := "res://scenes/counter/counter.tscn"
const DUEL_PATH := "res://scenes/duel/duel.tscn"
const SETTLEMENT_PATH := "res://scenes/settlement/settlement.tscn"
const CLOSING_PATH := "res://scenes/settlement/closing.tscn"

const SaveStore := preload("res://scripts/save_store.gd")
## 저장 파일. 환경 변수 SAVE_ENV가 있으면 그 경로를 대신 쓴다(playtester가 실제 저장을 건드리지 않게).
const SAVE_PATH := "user://bravi_save.json"
const SAVE_ENV := "BRAVI_SAVE_PATH"

## 연습(의뢰 선택 화면)에서 고른 의뢰. 없으면 결투 씬은 자유 결투가 된다.
var commission: Commission
## 연습의 "자유 결투"·"패턴만"이 고른 상대(결정 377). 의뢰 없이 결투할 때만 쓴다.
var practice_opponent: OpponentData
## 하루 플레이의 상태. 연습 중이거나 처음 화면이면 null이다.
var day: DayState
## 저장 파일의 경로. 비어 있으면 저장이 꺼져 있다(읽지도 쓰지도 않는다).
## 오토로드로 트리에 오를 때 정해진다(_ready). 테스트가 new()로 만든 것은 빈 채다.
var save_path := ""
## 이 실행에서 마지막으로 적은 저장의 "다음에 열 날". 적은 적이 없거나 마지막 쓰기가 실패했으면 0.
## 폐점 화면이 읽는다.
var saved_day := 0
## 이 실행에서 끝까지 들은 사연 글(U01 결정 6013). 저장하지 않고, 새로 시작하면 비우고, 이어하기는 받는다.
var _heard_dialogues: Dictionary = {}


## 경로만 정한다. 파일은 건드리지 않는다.
func _ready() -> void:
	var custom := OS.get_environment(SAVE_ENV)
	save_path = custom if custom != "" else SAVE_PATH
	# 창 닫기를 직접 받는다(결정 512). 하루 중에는 확인 창을 먼저 띄운다.
	get_tree().set_auto_accept_quit(false)


func _notification(what: int) -> void:
	if what == NOTIFICATION_WM_CLOSE_REQUEST:
		if handle_close_request(get_tree().current_scene) == CloseAction.QUIT:
			quit_game()


## 세이브 파일에 적힌 날(돌아올 아침). 저장이 꺼져 있거나 파일이 없거나 날이 숫자가 아니면 0이다. 파일이 진실이다(결정 511).
func resume_day() -> int:
	var saved: Dictionary = SaveStore.read(save_path)
	var value: Variant = saved.get("day")
	if typeof(value) != TYPE_INT and typeof(value) != TYPE_FLOAT:
		return 0
	return maxi(int(value), 0)


## 끌 때 보이는 글: 이어서 하면 어느 날 아침부터인가(결정 511).
static func quit_note(p_day: DayState, p_resume_day: int) -> String:
	if p_resume_day <= 0:
		return "적힌 아침이 없다 — 다음에는 새로 시작한다"
	if p_day != null and p_day.phase == DayState.Phase.CLOSING and p_resume_day == p_day.day_number + 1:
		return "이어서 하면 %d일차 아침부터 시작한다 — 오늘 산 것까지 적혀 있다" % p_resume_day
	return "이어서 하면 %d일차 아침부터 시작한다 — 오늘 한 일은 남지 않는다" % p_resume_day


enum CloseAction { QUIT, CONFIRM }


## 창 닫기 요청을 어떻게 받을지 정한다. 스스로 끄지 않는다(끄는 것은 _notification과 확인 창의 confirmed뿐).
func handle_close_request(scene: Node) -> int:
	if scene == null or day == null:
		return CloseAction.QUIT
	if day.phase == DayState.Phase.CLOSING and resume_day() == day.day_number + 1:
		return CloseAction.QUIT
	# 두 번째 닫기는 바로 끈다: 확인 창 처리에 탈이 나도 창을 닫을 길이다.
	if scene.get_node_or_null(^"QuitConfirm") != null:
		return CloseAction.QUIT
	if scene.has_method("pause_for_close"):
		scene.call("pause_for_close")
	var confirm := QuitConfirm.open(scene, quit_note(day, resume_day()))
	confirm.confirmed.connect(quit_game)
	return CloseAction.CONFIRM


## 트리 밖의 세션(테스트)에서는 아무것도 하지 않는다. 끌 때 적을 것은 없다(세이브는 아침에 이미 있다).
func quit_game() -> void:
	if is_inside_tree():
		get_tree().quit()


## 하루 단계에 해당하는 씬의 경로.
static func scene_for_phase(phase: int) -> String:
	match phase:
		DayState.Phase.COUNTER:
			return COUNTER_PATH
		DayState.Phase.DUEL:
			return DUEL_PATH
		DayState.Phase.SETTLEMENT:
			return SETTLEMENT_PATH
		DayState.Phase.CLOSING:
			return CLOSING_PATH
	return TITLE_PATH


## 새 1일차의 하루(시작 소지금, 시작 평판, 가진 업그레이드 없음).
func _new_day() -> DayState:
	# 날마다의 손님은 일정이 준다. day_01은 일정이 그날의 하루를 주지 못할 때의 대체값이다.
	return DayState.new(load(ECONOMY_PATH) as EconomyRules, load(DAY_PATH) as DayData,
		load(CATALOG_PATH) as UpgradeCatalog, load(SCHEDULE_PATH) as DaySchedule,
		load(REPUTATION_PATH) as ReputationRules)


## 하루 플레이를 새로 시작한다(1일차, 시작 소지금, 시작 평판, 가진 업그레이드 없음).
## 그 아침을 적는다(옛 저장을 덮어쓴다).
func start_day_play() -> void:
	commission = null
	practice_opponent = null
	day = _new_day()
	_heard_dialogues = {}
	day.heard_dialogues = _heard_dialogues
	save_game()


## 저장을 읽어 되돌린 하루(그날의 아침). 저장이 꺼져 있거나, 파일이 읽히지 않거나, 읽을 수 없는 저장이면 null이다.
## day를 건드리지 않는다(처음 화면이 정보 한 줄에 쓴다).
func load_saved_day() -> DayState:
	var saved: Dictionary = SaveStore.read(save_path)
	if saved.is_empty():
		return null
	var restored: DayState = _new_day()
	return restored if restored.restore(saved) else null


## 저장된 아침에서 하루 플레이를 잇는다. 읽을 수 없으면 아무것도 바꾸지 않고 false다.
func continue_day_play() -> bool:
	var loaded: DayState = load_saved_day()
	if loaded == null:
		return false
	commission = null
	practice_opponent = null
	loaded.heard_dialogues = _heard_dialogues
	day = loaded
	return true


## 저장 파일이 있는가(읽히는지는 보지 않는다).
func save_exists() -> bool:
	return save_path != "" and SaveStore.exists(save_path)


## 다음에 열 날의 아침을 적는다. 저장이 꺼져 있거나 하루 중이면(적을 아침이 없다) 적지 않고 false다.
func save_game() -> bool:
	if save_path == "" or day == null:
		return false
	var saved: Dictionary = day.saved_state()
	if saved.is_empty():
		return false
	if not SaveStore.write(save_path, saved):
		saved_day = 0
		push_warning("저장하지 못했다: %s" % save_path)
		return false
	saved_day = int(saved["day"])
	return true


## 하루 플레이를 버린다.
func end_day_play() -> void:
	day = null


## 지금 단계의 씬으로 간다. 하루 플레이 중이 아니면 처음 화면으로 간다.
## 씬의 _ready 안에서는 직접 부르지 말고 call_deferred로 부른다(트리 뿌리가 자식을 준비시키는 중이다).
## 폐점으로 가는 길이 전부 여기를 지나므로, 폐점이면 내일의 아침을 적는다.
func go_to_phase_scene() -> void:
	if day != null and day.phase == DayState.Phase.CLOSING:
		save_game()
	var path := TITLE_PATH if day == null else scene_for_phase(day.phase)
	get_tree().change_scene_to_file(path)


func go_to_title() -> void:
	get_tree().change_scene_to_file(TITLE_PATH)


func go_to_practice() -> void:
	end_day_play()
	get_tree().change_scene_to_file(SELECT_PATH)
