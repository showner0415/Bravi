extends Node
const QuietExit := preload("res://tests/quiet_exit.gd")
## 하루 통째 스모크. 씬으로 실행한다(tests/run_smoke.ps1). 실제 씬 전환과 오토로드 GameSession을 지난다(--script 러너에도 오토로드는 뜬다 — 2026-11-20 playtester 확인).
## 실행: powershell -ExecutionPolicy Bypass -File tests/run_smoke.ps1
##
## 처음 화면 → 1일차(오는 손님을 맡는다. 다치면 결투가 줄어 일찍 닫힌다 — 계획 R03) → 폐점(업그레이드를 전부 산다)
## → 2일차(첫 손님을 돌려보내고, 둘째를 맡고, 나머지를 돌려보낸다) → 폐점 → 3일차 첫 카운터
## → 빠져나오는 길과 연습 경로까지 실제 씬 전환을 지난다.
## 테스트(T28~T39)는 화면에 day를 직접 넣으므로, GameSession의 하루 시작·씬 이동·목록과 일정의 로드,
## 각 화면이 GameSession.day를 읽는 경로, 카운터 → 카운터·카운터 → 폐점 전환, 산 것이 다음 날의
## 결투와 정산에 닿는 경로는 여기서만 확인된다.
##
## 지나는 씬의 순서와 기대값(손님 수, 결투 수, 버튼 수, 값의 합, 자세와 치료비)은 로드한
## 일정·목록·규칙에서 만든다(.tres의 수치를 바꿔도 돈다). 1일차 폐점까지는 시작할 때 만들고,
## 2일차부터는 1일차 폐점에서 만든다(2일차의 손님 수가 1일차 뒤의 평판에 달렸다).
## 2일차의 손님이 셋보다 적거나 결투 수가 둘보다 적으면 돌려보내기 구간을 건너뛰고, 첫 손님만 맡은 뒤 나간다.
##
## 저장은 끄고 돈다(GameSession.save_path를 비운다). 저장과 이어서 하기는 tests/save_tests.gd와 playtester가 본다.
##
## 화면 확인: 헤드리스가 아니고 "-- --shots=<폴더>"를 받으면 화면마다 PNG를 그 폴더에 저장한다.


func _ready() -> void:
	# 첫 씬의 _ready 안에서는 트리 뿌리를 건드릴 수 없다(뿌리가 자식을 준비시키는 중이다).
	call_deferred("_start")


func _start() -> void:
	# 실제 키를 보내는 길이라 플레이어의 바꾼 키가 걸려 있으면 안 된다(계획 S03 결정 523).
	var run_settings := get_node_or_null(^"/root/Settings")
	if run_settings != null and run_settings.has_method("detach_for_run"):
		run_settings.call("detach_for_run")
	var driver := Driver.new()
	driver.name = "DaySmokeDriver"
	# 뿌리에 붙여 씬이 바뀌어도 남게 한다.
	get_tree().root.add_child(driver)
	if driver.plan():
		get_tree().change_scene_to_file(Driver.TITLE)


class Driver extends Node:
	const Bot := preload("res://tests/duel_bots.gd")
	const Session := preload("res://scripts/game_session.gd")
	const Counter := preload("res://scripts/commission/counter.gd")
	const Settlement := preload("res://scripts/economy/settlement.gd")
	const Closing := preload("res://scripts/economy/closing.gd")
	const StorySave := preload("res://tests/story_save.gd")

	const TITLE := "res://scenes/ui/title.tscn"
	const COUNTER := "res://scenes/counter/counter.tscn"
	const DUEL := "res://scenes/duel/duel.tscn"
	const SETTLEMENT := "res://scenes/settlement/settlement.tscn"
	const CLOSING := "res://scenes/settlement/closing.tscn"
	const SELECT := "res://scenes/ui/commission_select.tscn"
	const DUEL_RULES_PATH := "res://data/duel_rules.tres"

	## 자체 프레임 상한(--quit-after 6000보다 작게).
	const MAX_FRAMES := 3000
	## 결투 한 판을 빨리 흘릴 때의 tick 상한 — 제한 시간을 바꿔도 서게 규칙에서 센다(계획 061 결정 1370).
	static func _max_ticks() -> int:
		return int(((load(DUEL_RULES_PATH) as DuelRules).time_limit + 30.0) * 60.0)
	## 진짜 소리 파일이 든 뒤로 300으로 모자라 1000(A02b).
	const QUIT_DELAY_MSEC := 1000

	## 지나야 하는 씬과 그 씬에서 할 일. {"path", "kind", 그 밖의 인자}. plan()이 만든다.
	var _steps: Array[Dictionary] = []
	var _step: Dictionary = {}

	# plan()이 로드한 것. 기대값을 여기서 계산한다.
	var _rules: EconomyRules
	var _schedule: DaySchedule
	var _fallback: DayData
	var _upgrades: Array[UpgradeData] = []
	var _reputation: ReputationRules
	## 2일차의 결투 수(1일차 폐점에서 목록을 전부 산 뒤의 값)와 손님 수(1일차 폐점에서 정해진다).
	var _duels2 := 0
	var _guests2 := 0
	## 1일차에 치른 결투의 수. 정산마다 따로 세어 쌓는다(부상이 결투를 줄이므로 미리 박지 않는다 — 계획 R03).
	var _day1_duels := 0
	## 오늘(지금 걷는 하루)을 스모크가 따로 센 값: 규칙의 날, 손님 수, 남은 결투, 가져간 결투, 지나간 손님 수(지금 손님의 순번), 부상 수.
	var _today_day := 1
	var _today_guests := 0
	var _today_left := 0
	var _today_lost := 0
	var _today_pos := 0
	var _today_injuries := 0
	## 1일차 폐점의 가게에 선 물건(목록 가운데 잠금이 없거나, 1일차에 꼬리가 서야 하는 판이 있었을 때 열린 것 — 계획 R03c 결정 1246).
	var _shop: Array[UpgradeData] = []
	## _shop 가운데 1일차 폐점에서 처음 열린 것의 수(계획 R03d — 앞 버튼이 "새 물건을 본다"가 되는 까닭).
	var _fresh := 0
	## 1일차에 부상이 실제로 손님을 못 만나게 한 판이 있었는가(스모크가 따로 센다).
	var _day1_bit := false
	## 오늘 남은 막는 수와 이미 쓴 수. 아침에 가진 물건의 양에서 따로 센다.
	var _ward_left := 0
	var _wards_used := 0
	## 2일차에 돌려보낸 이야기 손님의 수(계획 R03b 작업 5. 카운터마다 따로 센다).
	var _tales_declined := 0
	## 스모크가 따로 센 돌려보낸 이야기 손님: 의뢰의 경로(그 의뢰는 3일차 목록에서도 빠진다 — 계획 R03e 결정 1282 · 1288)와 이야기 id별 횟수.
	var _tale_declined_paths: Array[String] = []
	var _tale_declines := {}

	var _frames := 0
	var _visited := 0
	var _scene_id := 0
	var _scene_frames := 0
	var _stage := 0
	var _results_before := 0
	var _money_mark := 0
	var _done := false
	var _exit_code := 0
	var _quit_at_msec := 0
	## 화면에 손대기 전에 기다리는 프레임 수. PNG를 찍을 때는 그려질 시간을 준다.
	var _wait := 2
	var _shots_dir := ""
	var _shot_index := 0
	## 스모크가 끄기 전의 저장 경로와 그 파일의 내용. 끝에서 파일이 그대로인지 견준다.
	var _real_save_path := ""
	var _real_save_before := ""

	func _ready() -> void:
		for arg in OS.get_cmdline_user_args():
			if arg.begins_with("--shots="):
				_shots_dir = arg.trim_prefix("--shots=")
		if _shots_dir != "" and DisplayServer.get_name() != "headless":
			DirAccess.make_dir_recursive_absolute(_shots_dir)
			_wait = 45
		else:
			_shots_dir = ""

	# ------------------------------------------------------------ 계획

	## N일차의 손님. 게임과 같은 규칙이다: 일정이 주는 날, 주지 못하면 day_01.
	func _day_for(day_number: int) -> DayData:
		var scheduled := _schedule.day_for(day_number) if _schedule != null else null
		return scheduled if scheduled != null else _fallback

	## a가 b에서 dropped의 의뢰를 뺀 줄과 같은가: 객체가 아니라 의뢰의 파일 경로 배열로 견준다(걸러지면 새 객체다).
	## 돌려보낸 이야기는 닫히거나 다시 올 날까지 기다려 목록의 자리에서도 빠진다(계획 R03e 결정 1282 · 1288).
	func _same_line_minus(a: DayData, b: DayData, dropped: Array[String]) -> bool:
		if a == null or b == null:
			return false
		var kept: Array[String] = []
		for commission in b.commissions:
			if not dropped.has(commission.resource_path):
				kept.append(commission.resource_path)
		if a.commissions.size() != kept.size():
			return false
		for i in kept.size():
			if a.commissions[i].resource_path != kept[i]:
				return false
		return true

	func _add(path: String, kind: StringName, extra: Dictionary = {}) -> void:
		var step := {"path": path, "kind": kind}
		step.merge(extra)
		_steps.append(step)

	## 지나는 씬의 순서를 일정·목록·규칙에서 만든다. 몰 수 없는 설정이면 false.
	func plan() -> bool:
		# 저장을 끈다. 처음 화면이 늘 버튼 둘이고 "가게를 연다"가 새 1일차다(실제 저장 파일을 읽지도 쓰지도 않는다).
		var session := _session()
		if session == null:
			_fail("GameSession 오토로드가 없음")
			return false
		_real_save_path = String(session.get("save_path"))
		_real_save_before = _file_text(_real_save_path)
		session.set("save_path", "")
		_rules = load(Session.ECONOMY_PATH) as EconomyRules
		_schedule = load(Session.SCHEDULE_PATH) as DaySchedule
		_fallback = load(Session.DAY_PATH) as DayData
		_reputation = load(Session.REPUTATION_PATH) as ReputationRules
		var catalog := load(Session.CATALOG_PATH) as UpgradeCatalog
		if catalog != null:
			for upgrade in catalog.upgrades:
				if upgrade != null:
					_upgrades.append(upgrade)
		if _rules == null or _rules.duels_per_day <= 0:
			_fail("결투 수 0은 지원하지 않는다")
			return false
		var day1 := _day_for(1)
		var day2 := _day_for(2)
		if day1 == null or day1.commissions.is_empty() or day2 == null or day2.commissions.is_empty():
			_fail("1일차나 2일차에 손님이 없다")
			return false
		# 1일차의 손님 수도 게임과 같은 식으로 센다(기준 손님 수가 있는 날이면 시작 평판의 별에 달렸다).
		var guests1 := _guests_on(day1, _reputation.clamp_value(_reputation.start) if _has_reputation() else 0, _rules.duels_per_day)
		# 2일차의 결투 수는 1일차 폐점에서 목록을 전부 산 뒤의 적용된 규칙에서 읽는다.
		_duels2 = (UpgradeData.applied(_rules, UpgradeData.Target.ECONOMY, _upgrades) as EconomyRules).duels_per_day
		_today_day = 1
		_today_guests = guests1
		_today_left = _rules.duels_per_day
		print("DAY SMOKE 일정 %d일, 1일차 손님 %d, 2일차 목록 %d(기준 %d), 결투 수 %d/%d(2일차), 평판 %s" % [
			_schedule.days.size() if _schedule != null else 0, guests1, day2.commissions.size(), day2.base_guests,
			_rules.duels_per_day, _duels2, "켜짐" if _has_reputation() else "꺼짐"])

		_add(TITLE, &"title_open")
		# 1일차: 오는 손님을 맡는다. 다음 걸음은 정산마다 따로 센 값으로 붙인다(_account_settlement) — 다치면 결투가 줄어 길이가 달라진다.
		_add(COUNTER, &"counter_accept", {"shot": "counter_day1_first"})
		_add(DUEL, &"duel", {"bot": true})
		_add(SETTLEMENT, &"settlement", {"day1": true})
		# 2일차부터는 1일차 폐점에서 붙인다(_plan_rest).
		return true

	func _has_reputation() -> bool:
		return _reputation != null and _reputation.enabled

	## 그 하루에 그 평판과 결투 수로 오는 손님 수. 게임(DayState)과 따로, 같은 순수 함수로 계산한다.
	func _guests_on(day_data: DayData, reputation: int, duels: int) -> int:
		var delta := _reputation.guest_change(_reputation.stars(reputation)) if _has_reputation() else 0
		return ReputationRules.guest_count(day_data.commissions.size(), day_data.base_guests, delta, duels)

	## 2일차부터의 순서. 1일차 폐점에서 전부 산 뒤 "다음 날을 연다"를 누르기 직전에 부른다.
	## 2일차의 손님 수는 day의 "내일의 손님 수"에서 읽고, 따로 계산한 값과 견준다.
	func _plan_rest(day: DayState) -> bool:
		var day2 := _day_for(2)
		# 가게에 선 것만 샀으므로 2일차의 결투 수와 막는 수는 그것으로 센다.
		_duels2 = (UpgradeData.applied(_rules, UpgradeData.Target.ECONOMY, _shop) as EconomyRules).duels_per_day
		_ward_left = 0
		for upgrade in _shop:
			if upgrade.property == &"injury_duel_wards":
				_ward_left += int(upgrade.amount)
		_wards_used = 0
		var guests2 := day.tomorrow_guests()
		var want := _guests_on(day2, day.reputation, _duels2)
		if guests2 != want:
			_fail("1일차 폐점의 내일의 손님 %d (따로 계산한 값 %d)" % [guests2, want])
			return false
		_guests2 = guests2
		var duels2 := _duels2
		_today_day = 2
		_today_guests = guests2
		_today_left = duels2
		_today_lost = 0
		_today_pos = 0
		_today_injuries = 0
		if _has_reputation():
			print("DAY SMOKE 1일차 뒤 평판 %d(별 %d), 2일차 손님 %d (기준 %d, 목록 %d)" % [
				day.reputation, day.reputation_stars(), guests2, day2.base_guests, day2.commissions.size()])
		else:
			print("DAY SMOKE 평판 꺼짐, 2일차 손님 %d (기준 %d, 목록 %d)" % [guests2, day2.base_guests, day2.commissions.size()])

		var reason := ""
		if guests2 < 3:
			reason = "2일차 손님 %d명 (셋 이상이어야 한다)" % guests2
		elif duels2 < 3:
			reason = "2일차 결투 수 %d (다친 뒤에도 남으려면 셋 이상이어야 한다)" % duels2
		if reason == "":
			# 2일차: 첫 손님을 돌려보내고, 둘째를 맡고, 나머지를 전부 돌려보낸다.
			_add(COUNTER, &"counter_decline", {"first": true, "shot": "counter_day2_first"})
			_add(COUNTER, &"counter_accept", {"declined_line": true, "shot": "counter_day2_declined_line"})
			_add(DUEL, &"duel", {"day2": true})
			_add(SETTLEMENT, &"settlement", {"day2": true})
			for i in range(2, guests2):
				_add(COUNTER, &"counter_decline", {"mark_money": i == guests2 - 1, "shot": "counter_day2_guest%d" % (i + 1)})
			_add(CLOSING, &"closing_day2", {"guests": guests2})
			_add(COUNTER, &"quit", {"day3": true})
		else:
			# 005의 2일차 경로: 첫 손님을 맡고, 정산 뒤의 화면(카운터 또는 폐점)에서 나간다.
			print("DAY SMOKE 돌려보내기 구간 건너뜀: %s" % reason)
			_add(COUNTER, &"counter_accept", {"day2_first": true, "shot": "counter_day2_first"})
			_add(DUEL, &"duel", {"day2": true})
			_add(SETTLEMENT, &"settlement", {"day2": true, "then_quit": true})
		# 빠져나오는 길과 연습 경로: 처음 화면 → 연습 → Esc → 처음 화면 → Enter → 새 1일차 카운터
		_add(TITLE, &"title_practice")
		_add(SELECT, &"select_esc")
		_add(TITLE, &"title_enter")
		_add(COUNTER, &"counter_final")
		return true

	# ------------------------------------------------------------ 운전

	func _process(_delta: float) -> void:
		if _done:
			# 비프음 재생 객체는 오디오 스레드가 놓아 준다. 바로 끝내면 누수 줄이 찍힌다.
			if Time.get_ticks_msec() >= _quit_at_msec:
				get_tree().quit(_exit_code)
			return
		_frames += 1
		if _frames > MAX_FRAMES:
			_fail("프레임 상한 %d을 넘음 (지난 씬 %d/%d)" % [MAX_FRAMES, _visited, _steps.size()])
			return
		var scene := get_tree().current_scene
		# change_scene_to_file 직후부터 그 프레임 끝까지 현재 씬은 null이다.
		if scene == null or scene.scene_file_path == "res://tests/day_smoke.tscn":
			return
		# 같은 씬 파일을 다시 열어도(카운터 → 카운터) 새 인스턴스다. 인스턴스 id로 씬 바뀜을 잡는다.
		if scene.get_instance_id() != _scene_id:
			_scene_id = scene.get_instance_id()
			_scene_frames = 0
			_stage = 0
			if _visited >= _steps.size() or scene.scene_file_path != _steps[_visited]["path"]:
				_fail("%d번째 씬이 %s (기대 %s)" % [_visited + 1, scene.scene_file_path,
					_steps[_visited]["path"] if _visited < _steps.size() else "없음"])
				return
			_step = _steps[_visited]
			_visited += 1
		_scene_frames += 1
		if _scene_frames < _wait:
			return
		match _step["kind"]:
			&"duel":
				_drive_duel(scene)
			&"closing_buy_all":
				_drive_closing_buy_all(scene)
			_:
				if _stage == 0:
					_stage = 1
					_drive_once(scene)

	func _session() -> Node:
		return get_node_or_null(^"/root/GameSession")

	func _day() -> DayState:
		var session := _session()
		return session.get("day") as DayState if session != null else null

	## 그 파일의 내용. 경로가 비었거나 파일이 없으면 "<없음>"이다.
	func _file_text(path: String) -> String:
		if path == "" or not FileAccess.file_exists(path):
			return "<없음>"
		return FileAccess.get_file_as_string(path)

	## 카운터에 첫머리의 글 판(ProloguePanel)이 서 있으면 "문을 연다"를 눌러 사라짐과 본 표시를 본다. required면 판이 반드시 서 있어야 한다(1일차 첫 카운터 · 이어 하는 8일차 — 계획 066 1631).
	## 판이 없는 카운터(본 표시가 이미 있는 날)는 아무것도 하지 않는다.
	func _dismiss_prologue(scene: Node, required := false) -> bool:
		var go := scene.find_child("PrologueGo", true, false) as Button
		if go == null:
			if required:
				_fail("첫머리의 글 판이 서지 않음(1일차 첫 카운터와 이어 하는 8일차에는 반드시 선다)")
				return false
			return true
		go.pressed.emit()
		if scene.find_child("PrologueOverlay", true, false) != null:
			_fail("첫머리의 글 판이 '문을 연다' 뒤에도 남아 있음")
			return false
		var day := _day()
		if day == null or not day.flags.has(StoryLine.PROLOGUE_FLAG):
			_fail("'문을 연다'를 눌렀는데 첫머리를 본 표시가 적히지 않음")
			return false
		return true

	## 한 번에 끝나는 화면.
	func _drive_once(scene: Node) -> void:
		var session := _session()
		var day := _day()
		# 반드시 서는 판: 새 가게의 1일차 첫 카운터와 표시 없이 이어 하는 8일차(2주차 다리)의 첫 카운터.
		var prologue_required: bool = _step.get("shot", "") == "counter_day1_first" or (_step["kind"] == &"w2_accept" and int(_step.get("day", 0)) == 8)
		if scene.scene_file_path == COUNTER and not _dismiss_prologue(scene, prologue_required):
			return
		match _step["kind"]:
			&"title_open":
				if scene.find_child("Continue", true, false) != null:
					_fail("저장을 껐는데 처음 화면에 Continue가 있음")
					return
				_shot("title")
				_press_or_fail(scene, "Proceed")
			&"counter_accept":
				_drive_counter_accept(scene, day)
			&"counter_decline":
				_drive_counter_decline(scene, day)
			&"settlement":
				if _step.get("day2", false):
					if not _check_day2_settlement(day):
						return
				if (_step.get("day1", false) or _step.get("day2", false)) and not _account_settlement(scene, day):
					return
				_shot("settlement_day2" if _step.get("day2", false) else "settlement")
				# 평판 줄은 평판이 있을 때만 있다(끈 상태에서는 없어야 한다).
				if day != null and (scene.find_child("ReputationLine", true, false) != null) != day.has_reputation():
					_fail("정산의 ReputationLine 유무가 평판의 유무와 다름")
					return
				_press_or_fail(scene, "Proceed")
			&"closing_day2":
				_drive_closing_day2(scene, day)
			&"quit":
				# 카운터의 "오늘은 그만"과 폐점의 "처음 화면으로"는 둘 다 Quit이다.
				if _step.get("day3", false):
					if day == null or day.day_number != 3 or day.phase != DayState.Phase.COUNTER or not _same_line_minus(day.data, _day_for(3), _tale_declined_paths):
						_fail("2일차 폐점 뒤의 카운터가 일정의 3일차(스모크가 돌려보낸 이야기의 의뢰를 뺀 것)의 첫 카운터가 아님")
						return
					_shot("counter_day3")
				_press_or_fail(scene, "Quit")
			&"title_practice":
				if day != null:
					_fail("하루 플레이에서 나갔는데 GameSession.day가 남아 있음")
					return
				_press_or_fail(scene, "Practice")
			&"select_esc":
				_shot("practice_select")
				_send_key(KEY_ESCAPE)
			&"title_enter":
				# 포커스된 버튼에 실제 Enter 키.
				_send_key(KEY_ENTER)
			&"counter_final":
				if day == null or day.day_number != 1 or day.phase != DayState.Phase.COUNTER \
						or day.money != day.rules.starting_money or day.data != _day_for(1):
					_fail("Enter로 연 가게가 새 1일차 카운터가 아님")
					return
				if not day.owned.is_empty():
					_fail("하루 플레이를 새로 시작했는데 업그레이드가 %d개 남아 있음" % day.owned.size())
					return
				if session.get("commission") != null:
					_fail("하루 플레이를 시작했는데 연습의 의뢰가 남아 있음")
					return
				if _file_text(_real_save_path) != _real_save_before:
					_fail("스모크가 실제 저장 파일을 바꿈")
					return
				print("DAY SMOKE 저장: 꺼짐, 실제 저장 파일 그대로")
				_plan_week2(session)
			&"w2_title", &"w2_accept", &"w2_first", &"w2_decline", &"w2_settlement", &"w2_closing", &"w2_end":
				_drive_week2(scene, day)
			&"st_title", &"st_decline", &"st_closing", &"st_first", &"st_end":
				_drive_story(scene, day)
			&"lg_title", &"lg_decline", &"lg_closing", &"lg_first", &"lg_end":
				_drive_long(scene, day)

	## 카운터에서 손님을 맡는다.
	func _drive_counter_accept(scene: Node, day: DayState) -> void:
		if day == null or day.phase != DayState.Phase.COUNTER:
			_fail("카운터 씬인데 단계가 카운터가 아님")
			return
		if scene.find_child("Decline", true, false) == null:
			_fail("카운터에 Decline 버튼이 없음")
			return
		# 돌려보내면 결투가 하나 주는 때에만 그 안내가 있다.
		var wants_note := day.waiting_count() < day.duels_left()
		if (scene.find_child("DeclineNote", true, false) != null) != wants_note:
			_fail("카운터의 DeclineNote 유무가 다름 (기다리는 손님 %d, 남은 결투 %d)" % [day.waiting_count(), day.duels_left()])
			return
		if not _check_injury_notes(scene, day) or not _check_tale_note(scene, day):
			return
		if _step.get("day2_first", false) and not _check_day2_first(day):
			return
		if _step.get("declined_line", false):
			# 방금 돌려보낸 손님의 한마디. 화면 전체가 아니라 그 노드의 글자를 읽는다.
			var declined: Commission = _day_for(2).commissions[0]
			var label := scene.find_child("DeclinedLine", true, false) as Label
			if declined.decline_line == "":
				if label != null:
					_fail("한마디가 빈 손님을 돌려보냈는데 DeclinedLine이 있음")
					return
			elif label == null or not label.text.contains(declined.client_name) or not label.text.contains(declined.decline_line):
				_fail("돌려보낸 뒤의 카운터에 그 손님의 한마디가 없음")
				return
		_shot(String(_step.get("shot", "counter")))
		_press_or_fail(scene, "Proceed")

	## 카운터에서 손님을 돌려보낸다. 다음 화면은 다음 손님의 카운터(같은 씬 파일의 새 인스턴스)거나 폐점이다.
	func _drive_counter_decline(scene: Node, day: DayState) -> void:
		if day == null or day.phase != DayState.Phase.COUNTER:
			_fail("카운터 씬인데 단계가 카운터가 아님")
			return
		if _step.get("first", false) and not _check_day2_first(day):
			return
		if not _check_injury_notes(scene, day) or not _check_tale_note(scene, day):
			return
		if day.day_number == 2 and _tale_back_day(day) != 0:
			_tales_declined += 1
			var declined_tale := TaleLine.find(_schedule.tales, day.data.commissions[day.index])
			_tale_declined_paths.append(day.data.commissions[day.index].resource_path)
			_tale_declines[String(declined_tale.id)] = int(_tale_declines.get(String(declined_tale.id), 0)) + 1
		if _step.has("shot"):
			_shot(String(_step["shot"]))
		var index := day.index
		var declined := day.declined.size()
		var results := day.results.size()
		var money := day.money
		var last := day.waiting_count() == 0
		if _step.get("mark_money", false):
			_money_mark = money
		if not _press(scene, "Decline"):
			_fail("카운터에 Decline 버튼이 없음")
			return
		if day.declined.size() != declined + 1 or day.results.size() != results:
			_fail("돌려보냈는데 돌려보낸 손님 %d명, 결과 %d건" % [day.declined.size(), day.results.size()])
			return
		_today_pos += 1
		if last:
			if day.phase != DayState.Phase.CLOSING:
				_fail("마지막 손님을 돌려보냈는데 폐점이 아님")
		elif day.phase != DayState.Phase.COUNTER or day.index != index + 1 or day.money != money:
			_fail("돌려보낸 뒤 단계 %d, 순번 %d, 소지금 %d" % [day.phase, day.index, day.money])

	## 그 의뢰에서 진 판이 결투를 줄이지 않는가: 조건의 종류로 따로 센다(commission.spares_injury_duel()을 믿지 않는다).
	func _spares(commission: Commission) -> bool:
		for condition in commission.conditions:
			if condition is ThrowUndetectedCondition or condition is SparCondition:
				return true
		return false

	## 카운터의 대가 줄(AcceptNote · InjuryNote)이 스모크가 따로 센 3절의 조건과 같은가. 손님 수가 평판에 달려 유무를 박지 않는다.
	func _check_injury_notes(scene: Node, day: DayState) -> bool:
		var commission := day.current_commission()
		var waiting := _today_guests - _today_pos - 1
		var accept := scene.find_child("AcceptNote", true, false) as Label
		var want_text := ""
		if _rules.injury_duel_cost_for(_today_day) > 0 and _today_left > 1 and waiting >= _today_left - 1:
			if _spares(commission):
				want_text = Counter.INJURY_SPARED_NOTE
			elif _ward_left > 0:
				want_text = Counter.INJURY_WARDED_NOTE
			else:
				want_text = Counter.INJURY_RISK_NOTE
		if (accept.text if accept != null else "") != want_text:
			_fail("카운터의 AcceptNote '%s' (기대 '%s'; 문밖 %d, 남은 결투 %d)" % [accept.text if accept != null else "", want_text, waiting, _today_left])
			return false
		# 한마디가 있으면 그 자리는 한마디가 먼저다: DeclinedLine을 만드는 기준(한마디 글이 빈 글인가)을 같이 쓴다.
		var has_line := String(day.last_declined.get("line", "")) != ""
		var want_injury := _today_lost > 0 and waiting >= _today_left and not has_line
		if (scene.find_child("InjuryNote", true, false) != null) != want_injury:
			_fail("카운터의 InjuryNote 유무가 다름 (기대 %s; 문밖 %d, 남은 결투 %d, 잃은 결투 %d)" % [str(want_injury), waiting, _today_left, _today_lost])
			return false
		# 막은 수가 있고 그 자리에 다른 줄이 없을 때만 WardNote가 선다(결정 1242).
		var want_ward := _wards_used > 0 and not has_line and not want_injury
		if (scene.find_child("WardNote", true, false) != null) != want_ward:
			_fail("카운터의 WardNote 유무가 다름 (기대 %s; 막은 수 %d)" % [str(want_ward), _wards_used])
			return false
		return true

	## 지금 손님이 아직 안 한 이야기이면 돌려보냈을 때 다시 올 날(닫히는 차례면 −1), 아니면 0. 규칙의 함수 대신 이야기의 두 칸과 스모크가 센 돌려보낸 횟수로 따로 센다.
	func _tale_back_day(day: DayState) -> int:
		if _rules.tale_returns_per_day <= 0 or day.index >= day.data.commissions.size():
			return 0
		var tale := TaleLine.find(_schedule.tales, day.data.commissions[day.index])
		if tale == null or not TaleLine.is_unfinished(tale, day.flags, day.day_number):
			return 0
		if tale.until_day > 0 and day.day_number >= tale.until_day:
			return -1
		if tale.decline_returns - int(_tale_declines.get(String(tale.id), 0)) <= 0:
			return tale.until_day if tale.until_day > 0 else -1
		var wait := tale.decline_wait_days if tale.decline_wait_days > 0 else maxi(_rules.tale_decline_wait_days, 1)
		var back := day.day_number + wait
		return mini(back, tale.until_day) if tale.until_day > 0 else back

	## 돌려보내기 아래의 TaleNote가 따로 센 값과 같은가: 마감 날 · 닫힘 · 한 번 더 · 앞으로 n번(이야기 손님이 아니면 없다).
	func _check_tale_note(scene: Node, day: DayState) -> bool:
		var back := _tale_back_day(day)
		var want := ""
		if back != 0:
			var tale := TaleLine.find(_schedule.tales, day.data.commissions[day.index])
			var left := tale.decline_returns - int(_tale_declines.get(String(tale.id), 0))
			if tale.until_day > 0 and day.day_number >= tale.until_day:
				want = Counter.TALE_NOTE_LAST
			elif back < 0:
				want = Counter.TALE_NOTE_CLOSE
			elif left <= 1 or tale.until_day > 0:
				want = Counter.TALE_NOTE_ONCE % back
			else:
				want = Counter.TALE_NOTE_MORE % [back, left]
		var note := scene.find_child("TaleNote", true, false) as Label
		if (note.text if note != null else "") != want:
			_fail("카운터의 TaleNote '%s' (기대 '%s')" % [note.text if note != null else "", want])
			return false
		return true

	## 폐점에서 다시 올 이야기 손님의 수: 표시나 끝 플래그에서 따로 센다(셈의 함수를 거치지 않는다).
	func _tales_waiting_count(day: DayState) -> int:
		if _rules.tale_returns_per_day <= 0:
			return 0
		var count := 0
		for tale in _schedule.tales:
			# 076c: 장 묶음 판은 끝 표시가 있어 장이 열리기 전에도 셀 수 있다 — 게임(TaleLine._stands_from)처럼 장의 첫날로 거른다
			var first: int = TaleLine.first_day(tale, day.flags)
			if (tale.chapter != &"" and first <= 0) or first > day.day_number or (tale.until_day > 0 and day.day_number > tale.until_day) or not tale.commission.allowed_by(day.flags):
				continue
			if day.flags.has("tale_closed.%s" % tale.id):
				continue
			var ends: PackedStringArray = tale.commission.sets_flags.duplicate()
			if tale.commission.partner != null:
				ends.append_array(tale.commission.partner.sets_flags)
			var open := false
			if ends.is_empty():
				for flag in day.flags:
					if flag.begins_with("tale_later.%s." % tale.id) or flag == "tale_missed.%s" % tale.id:
						open = true
			else:
				for end_flag in ends:
					if not day.flags.has(end_flag):
						open = true
			if open:
				count += 1
		return count

	## 정산 한 건을 따로 센 값과 견주고 센 값을 쌓는다. 1일차면 다음 걸음(카운터 · 결투 · 정산 또는 폐점)을 붙인다.
	func _account_settlement(scene: Node, day: DayState) -> bool:
		var result := day.last_result()
		var commission := day.current_commission()
		var injured := bool(result["injured"])
		var raw_cost := 0
		if injured and not _spares(commission):
			raw_cost = mini(_rules.injury_duel_cost_for(_today_day), _today_left - 1)
		# 걸리는 부상: 그 대가가 실제로 손님 하나를 못 만나게 한다. 막는 수는 그 판에만 쓰인다(결정 1237).
		var bites := raw_cost > 0 and (_today_guests - _today_pos - 1) > _today_left - 1 - raw_cost
		var warded := mini(raw_cost, _ward_left) if bites else 0
		var cost := raw_cost - warded
		if int(result.get("duel_cost", -1)) != cost or int(result.get("duel_warded", -1)) != warded:
			_fail("정산의 duel_cost %s · duel_warded %s (따로 센 값 %d · %d)" % [str(result.get("duel_cost")), str(result.get("duel_warded")), cost, warded])
			return false
		if bool(result.get("duel_bites", false)) != bites:
			_fail("정산의 duel_bites %s (따로 센 값 %s)" % [str(result.get("duel_bites")), str(bites)])
			return false
		_ward_left -= warded
		_wards_used += warded
		if _step.get("day1", false) and bites and cost > 0:
			_day1_bit = true
		_today_left -= 1 + cost
		_today_lost += cost
		_today_pos += 1
		if injured:
			_today_injuries += 1
		var waiting := _today_guests - _today_pos
		var has_next := _today_left > 0 and waiting > 0
		if has_next != day.has_next_commission() or day.duels_left() != maxi(_today_left, 0):
			_fail("정산 뒤 다음 손님 %s · 남은 결투 %d (따로 센 값 %s · %d)" % [str(day.has_next_commission()), day.duels_left(), str(has_next), _today_left])
			return false
		var missed_note := scene.find_child("MissedNote", true, false) as Label
		var want_missed := ""
		if _today_left <= 0 and waiting > 0:
			want_missed = (Settlement.MISSED_NOTE_INJURED if cost > 0 else Settlement.MISSED_NOTE) % waiting
		if (missed_note.text if missed_note != null else "") != want_missed:
			_fail("정산의 MissedNote '%s' (기대 '%s')" % [missed_note.text if missed_note != null else "", want_missed])
			return false
		var want_tail := cost > 0 and waiting > _today_left
		for label in scene.find_children("*", "Label", true, false):
			if (label as Label).text.begins_with("유효타를 맞았다") and (label as Label).text.ends_with(Settlement.INJURY_TAIL) != want_tail:
				_fail("정산 부상 줄의 꼬리 유무가 다름 (기대 %s)" % str(want_tail))
				return false
			if (label as Label).text.begins_with("유효타를 맞았다") and (label as Label).text.ends_with(Settlement.WARD_TAIL) != (warded > 0):
				_fail("정산 부상 줄의 막은 꼬리 유무가 다름 (막은 수 %d)" % warded)
				return false
		if _step.get("day2", false):
			print("DAY SMOKE 2일차 정산: 막은 결투 %d · 줄어든 결투 %d" % [_wards_used, _today_lost])
		if _step.get("day1", false):
			_day1_duels += 1
			if has_next:
				_add(COUNTER, &"counter_accept", {"shot": "counter"})
				_add(DUEL, &"duel", {"bot": false})
				_add(SETTLEMENT, &"settlement", {"day1": true})
			else:
				_add(CLOSING, &"closing_buy_all")
		elif _step.get("then_quit", false):
			_add(COUNTER if has_next else CLOSING, &"quit")
		return true

	## 2일차의 첫 카운터: 일정의 둘째 날이고, 1일차에 산 것이 남아 있다.
	func _check_day2_first(day: DayState) -> bool:
		if day.day_number != 2 or day.index != 0 or day.data != _day_for(2):
			_fail("1일차 폐점 뒤의 카운터가 일정의 2일차 첫 카운터가 아님")
			return false
		if day.commission_count() != _guests2:
			_fail("2일차의 손님 %d (1일차 폐점에서 본 내일의 손님 %d)" % [day.commission_count(), _guests2])
			return false
		if day.owned.size() != _shop.size():
			_fail("2일차로 넘어가며 가진 업그레이드가 달라짐 (%d개)" % day.owned.size())
			return false
		return true

	## 2일차 첫 정산: 유효타를 맞고 끝났으면 치료비가 업그레이드가 적용된 값이다.
	func _check_day2_settlement(day: DayState) -> bool:
		if day == null or day.phase != DayState.Phase.SETTLEMENT or day.last_result().is_empty():
			_fail("2일차 정산 씬인데 정산 결과가 없음")
			return false
		var result := day.last_result()
		if not result["injured"]:
			print("DAY SMOKE 2일차 정산: 유효타를 맞지 않고 끝나 치료비 확인을 건너뜀")
			return true
		var want := (UpgradeData.applied(day.rules, UpgradeData.Target.ECONOMY, _shop) as EconomyRules).medical_fee
		if int(result["medical_fee"]) != want:
			_fail("2일차 정산의 치료비 %d (기대 %d, 기본 %d)" % [result["medical_fee"], want, day.rules.medical_fee])
			return false
		print("DAY SMOKE 2일차 정산: 치료비 %d (기본 %d)" % [result["medical_fee"], day.rules.medical_fee])
		return true

	## 2일차 폐점: 사지 않고 요약만 확인한 뒤 다음 날을 연다.
	func _drive_closing_day2(scene: Node, day: DayState) -> void:
		if day == null or day.phase != DayState.Phase.CLOSING:
			_fail("폐점 씬인데 단계가 폐점이 아님")
			return
		var guests: int = _step["guests"]
		var summary := day.closing_summary()
		var declined: Array = summary.get("declined", [])
		if summary.get("duels") != 1 or declined.size() != guests - 1 or summary.get("missed") != 0:
			_fail("2일차 폐점의 요약이 다름: 결투 %s, 돌려보낸 손님 %d, 만나지 못한 손님 %s" % [
				str(summary.get("duels")), declined.size(), str(summary.get("missed"))])
			return
		var medical := 0
		for result in day.results:
			medical += int(result["medical_fee"])
		if int(summary.get("duels_lost", -1)) != _today_lost:
			_fail("2일차 폐점의 잃은 결투 %s (따로 센 값 %d)" % [str(summary.get("duels_lost")), _today_lost])
			return
		var rent := (UpgradeData.applied(day.rules, UpgradeData.Target.ECONOMY, _shop) as EconomyRules).rent
		if summary.get("money_before") != _money_mark or day.money != _money_mark - rent - medical:
			_fail("2일차 폐점 뒤 소지금 %d (기대 %d)" % [day.money, _money_mark - rent - medical])
			return
		var names := scene.find_child("DeclinedNames", true, false) as Label
		if names == null or not names.text.contains(String(declined[0])):
			_fail("2일차 폐점에 돌려보낸 손님 줄이 없음")
			return
		print("DAY SMOKE 2일차 폐점: 결투 %d, 돌려보낸 손님 %d, 만나지 못한 손님 %d, 소지금 %d" % [
			summary["duels"], declined.size(), summary["missed"], day.money])
		# 다시 올 손님: 장부의 ReturnLine과 요약이 따로 센 수와 같다(0이면 줄이 없다).
		var waiting_tales := _tales_waiting_count(day)
		var return_line := scene.find_child("ReturnLine", true, false) as Label
		if int(summary.get("tales_waiting", -1)) != waiting_tales or (return_line != null) != (waiting_tales > 0) \
				or (return_line != null and return_line.text != Closing.RETURN_LINE % waiting_tales):
			_fail("2일차 폐점의 다시 올 손님 요약 %s · 줄 '%s' (따로 센 값 %d)" % [str(summary.get("tales_waiting")),
				return_line.text if return_line != null else "없음", waiting_tales])
			return
		print("DAY SMOKE 2일차: 돌려보낸 이야기 손님 %d · 다시 올 손님 %d" % [_tales_declined, waiting_tales])
		_shot("closing_day2")
		# 보이는 앞 버튼을 따라간다(결정 1275): 다음 날이 보이면 장부에서 바로, 아니면 가게를 거쳐.
		if _visible_button(scene, "Proceed") != null:
			_press_visible_or_fail(scene, "Proceed")
			print("DAY SMOKE 2일차 폐점: 장부에서 바로")
			return
		_press_visible_or_fail(scene, "ToShop")
		if _done:
			return
		if int(scene.get("page")) != Closing.Page.SHOP:
			_fail("2일차 폐점에서 ToShop을 눌렀는데 가게 쪽이 아님")
			return
		_press_visible_or_fail(scene, "Proceed")
		print("DAY SMOKE 2일차 폐점: 가게를 거쳐")

	## 보이고 눌리는 버튼. 아니면 null이다(폐점의 두 쪽은 숨은 버튼도 신호가 나가므로 보이는 것만 누른다 — 계획 R03d 결정 1275).
	func _visible_button(scene: Node, button_name: String) -> Button:
		var button := scene.find_child(button_name, true, false) as Button
		return button if button != null and button.is_visible_in_tree() and not button.disabled else null

	func _page_visible(scene: Node, page_name: String) -> bool:
		var page := scene.find_child(page_name, true, false) as Control
		return page != null and page.is_visible_in_tree()

	func _press_visible(scene: Node, button_name: String) -> bool:
		var button := _visible_button(scene, button_name)
		if button == null:
			return false
		button.pressed.emit()
		return true

	## 물건이 든 갈래의 탭을 연다(결정 2668 — 갈래가 하나면 탭이 없어 아무것도 안 한다).
	func _open_tab_of(scene: Node, upgrade: UpgradeData) -> void:
		var tab := scene.find_child("ShopTab_%s" % Closing.BRANCH_TABS[upgrade.branch][0], true, false) as Button
		if tab != null:
			_press_visible(scene, tab.name)

	func _press_visible_or_fail(scene: Node, button_name: String) -> void:
		var button := _visible_button(scene, button_name)
		if button == null:
			_fail("%s 에 보이고 눌리는 %s 버튼이 없음" % [scene.scene_file_path, button_name])
			return
		button.pressed.emit()

	func _press(scene: Node, button_name: String) -> bool:
		# 코드로 만든 버튼은 owner가 없다. owned를 끄고 찾는다.
		var button := scene.find_child(button_name, true, false) as Button
		if button == null:
			return false
		button.pressed.emit()
		return true

	func _press_or_fail(scene: Node, button_name: String) -> void:
		if not _press(scene, button_name):
			_fail("%s 에 %s 버튼이 없음" % [scene.scene_file_path, button_name])

	## 결투: R과 Esc가 무시되는지 본 뒤, 끝까지 흘리고 Space로 넘긴다.
	## 1일차 첫 판만 봇으로 친다(돈이 들어온 정산·폐점 화면을 보려고). 나머지는 입력 없이 진다.
	func _drive_duel(scene: Node) -> void:
		var day := _day()
		if day == null:
			_fail("결투 씬인데 GameSession.day가 없음")
			return
		if _stage == 0:
			var core: DuelCore = scene.get("core")
			if _step.get("day2", false) and not _check_day2_duel(day, core):
				return
			# 결과 패널이 뜨기 전의 결투 화면(모자의 유무, 조작 안내). 화면 확인용이다.
			_shot("duel_start")
			_send_key(KEY_R)
			if scene.get("core") != core:
				_fail("하루 모드의 결투에서 R이 새 판을 시작함")
				return
			_send_key(KEY_ESCAPE)
			# Esc가 무시되지 않았다면 씬이 바뀌어 현재 씬이 곧바로 null이 된다. 같은 프레임에서 본다.
			if get_tree().current_scene != scene:
				_fail("하루 모드의 결투에서 Esc가 씬을 바꿈")
				return
			# Esc는 씬을 바꾸지 않고 멈춤 화면을 연다(계획 S02). 한 번 더 누르면 닫힌다.
			if scene.get_node_or_null(^"PauseMenu") == null or not scene.get("paused"):
				_fail("하루 모드의 결투에서 Esc가 멈춤 화면을 열지 않음")
				return
			_send_key(KEY_ESCAPE)
			if scene.get_node_or_null(^"PauseMenu") != null:
				_fail("멈춤 화면에서 Esc가 멈춤 화면을 닫지 않음")
				return
			# 끝나기 전의 Space는 아무것도 넘기지 않는다.
			_send_key(KEY_SPACE)
			if day.phase != DayState.Phase.DUEL:
				_fail("결투가 끝나기 전의 Space가 단계를 바꿈")
				return
			var bot: RefCounted = null
			if _step.get("bot", false):
				# 화면을 기다리는 프레임 동안 봇 없이 흘러간 판을 버리고 새 판으로 시작한다(스모크만의 조작).
				scene.call("start_duel")
				scene.set("mouse_aim_enabled", false)
				core = scene.get("core")
				bot = Bot.new(core, Bot.first_blood_cfg())
			var ticks := 0
			while not core.ended and ticks < _max_ticks():
				scene.call("advance", 1.0 / 60.0)
				if bot != null:
					bot.call("update")
				ticks += 1
			if not core.ended:
				_fail("결투가 %d tick 안에 끝나지 않음" % _max_ticks())
				return
			_results_before = day.results.size()
			_scene_frames = 0
			_stage = 1
		elif _stage == 1:
			_stage = 2
			_shot("duel_result")
			_send_key(KEY_SPACE)
			if day.phase != DayState.Phase.SETTLEMENT or day.results.size() != _results_before + 1:
				_fail("결투가 끝난 뒤의 Space가 정산으로 넘기지 않음 (단계 %d, 결과 %d건)" % [day.phase, day.results.size()])

	## 2일차 결투: 코어의 결투 규칙이 산 업그레이드가 적용된 것이다.
	func _check_day2_duel(day: DayState, core: DuelCore) -> bool:
		var base := load(DUEL_RULES_PATH) as DuelRules
		var want := (UpgradeData.applied(base, UpgradeData.Target.DUEL, _shop) as DuelRules).player_posture_max
		if core.rules.player_posture_max != want:
			_fail("2일차 결투의 내 자세 %d (기대 %d, 기본 %d)" % [core.rules.player_posture_max, want, base.player_posture_max])
			return false
		var chance_want := (UpgradeData.applied(base, UpgradeData.Target.DUEL, _shop) as DuelRules).opening_chance_for(core.opponent_data.opening_chance, 2)
		if core.rules.stage_day != 2 or not is_equal_approx(core.brain.opening_chance, chance_want):
			_fail("2일차 결투의 날 %d · 빈틈의 확률 %.2f (기대 2 · %.2f)" % [core.rules.stage_day, core.brain.opening_chance, chance_want])
			return false
		print("DAY SMOKE 2일차 결투: 내 자세 %d (기본 %d)" % [core.rules.player_posture_max, base.player_posture_max])
		print("DAY SMOKE 2일차 결투: 빈틈의 확률 %.2f" % core.brain.opening_chance)
		_shot("duel_day2_hud")
		return true

	## 1일차 폐점: 장부를 확인하고, 업그레이드를 전부 사고, 다음 날을 연다.
	## 화면을 바꾼 뒤에는 _scene_frames를 0으로 돌려 다시 기다린 다음 찍는다(찍히는 것은 직전에 그려진 프레임이다).
	func _drive_closing_buy_all(scene: Node) -> void:
		var day := _day()
		if day == null or day.phase != DayState.Phase.CLOSING:
			_fail("폐점 씬인데 단계가 폐점이 아님")
			return
		match _stage:
			0:
				if not _check_ledger(scene, day):
					return
				if (scene.find_child("ReputationLedger", true, false) != null) != day.has_reputation():
					_fail("폐점의 ReputationLedger 유무가 평판의 유무와 다름")
					return
				_count_shop()
				# 열리면 장부 쪽만 보이고, 앞 버튼은 따로 센 값에서 정한 꼴이다(계획 R03d 결정 1263).
				var cheapest := 0
				for upgrade in _shop:
					if upgrade.daily:
						continue # 앞 버튼은 하루치를 세지 않는다(2669)
					cheapest = upgrade.price if cheapest == 0 else mini(cheapest, upgrade.price)
				if int(scene.get("page")) != Closing.Page.RESULT or not _page_visible(scene, "ResultPage") or _page_visible(scene, "ShopPage"):
					_fail("폐점이 열렸는데 장부 쪽만 보이지 않음")
					return
				var front_shop := _fresh > 0 or (cheapest > 0 and day.money >= cheapest)
				var want_front := Closing.TO_SHOP_NEW_TEXT if _fresh > 0 else Closing.TO_SHOP_BUY_TEXT
				if front_shop:
					var to_shop := _visible_button(scene, "ToShop")
					if to_shop == null or to_shop.text != want_front or _visible_button(scene, "Proceed") != null:
						_fail("장부 쪽의 앞 버튼이 '%s'가 아님 (ToShop %s)" % [want_front, to_shop.text if to_shop != null else "없음"])
						return
				elif _visible_button(scene, "Proceed") == null or _visible_button(scene, "ToShop") == null or _visible_button(scene, "ToShop").text != Closing.TO_SHOP_LOOK_TEXT:
					_fail("살 것이 없는 장부 쪽이 Proceed + '가게를 둘러본다'가 아님")
					return
				print("DAY SMOKE 1일차 폐점의 앞 버튼: %s" % (want_front if front_shop else Closing.PROCEED_TEXT))
				_shot("closing_result")
				# 가게 쪽으로 넘어간다(앞 버튼이 ToShop이면 그것, 아니면 곁의 ToShop). 그린 뒤 다음 단계에서 이어 본다.
				_press_visible_or_fail(scene, "ToShop")
				if _done:
					return
				_scene_frames = 0
				_stage = 1
			1:
				if int(scene.get("page")) != Closing.Page.SHOP or _page_visible(scene, "ResultPage") or not _page_visible(scene, "ShopPage"):
					_fail("ToShop을 눌렀는데 가게 쪽만 보이지 않음")
					return
				var buttons := scene.find_children("Buy_*", "Button", true, false)
				if buttons.size() != _upgrades.size():
					_fail("가게의 Buy_ 줄 %d개 (목록 %d개 — 잠긴 것도 줄로 선다)" % [buttons.size(), _upgrades.size()])
					return
				for upgrade in _upgrades:
					if _shop.has(upgrade):
						continue
					var locked := scene.find_child("Buy_%s" % upgrade.id, true, false) as Button
					var locked_desc := scene.find_child("Desc_%s" % upgrade.id, true, false) as Label
					if locked == null or not locked.disabled or locked_desc == null or not locked_desc.text.begins_with(Closing.LOCKED_PREFIX):
						_fail("잠긴 물건 %s 의 줄이 꺼진 버튼 · '아직 들이지 않았다' 설명이 아님" % upgrade.id)
						return
				var cheapest := 0
				for upgrade in _shop:
					cheapest = upgrade.price if cheapest == 0 else mini(cheapest, upgrade.price)
				if not _shop.is_empty() and day.money < cheapest:
					# 살 수 없는 버튼의 신호를 코드로 발사해도 아무것도 바뀌지 않는다.
					var money := day.money
					for button in buttons:
						(button as Button).pressed.emit()
					if day.money != money or not day.owned.is_empty():
						_fail("소지금이 모자란데 버튼의 신호로 사짐")
						return
				_shot("closing_before")
				_stage = 2
			2:
				# 스모크만의 조작: 지갑에 목록의 값의 합을 직접 넣는다(벌어서 사는 경로는 T35가 숫자로 검사한다).
				var total := 0
				for upgrade in _shop:
					total += upgrade.price
				day.money = total
				scene.call("refresh_shop")
				print("DAY SMOKE 지갑 채움: %d" % total)
				if not _shop.is_empty():
					_open_tab_of(scene, _shop[0])
					if not _press_visible(scene, "Buy_%s" % _shop[0].id) or not day.owns(_shop[0]) \
							or day.money != total - _shop[0].price:
						_fail("폐점에서 %s 을(를) 사지 못함" % _shop[0].id)
						return
				_scene_frames = 0
				_stage = 3
			3:
				_shot("closing_one_bought")
				for i in range(1, _shop.size()):
					_open_tab_of(scene, _shop[i])
					if not _press_visible(scene, "Buy_%s" % _shop[i].id) or not day.owns(_shop[i]):
						_fail("폐점에서 %s 을(를) 사지 못함" % _shop[i].id)
						return
				if day.money != 0 or day.owned.size() != _shop.size():
					_fail("전부 산 뒤 소지금 %d, 가진 것 %d개 (기대 0, %d)" % [day.money, day.owned.size(), _shop.size()])
					return
				if scene.get("shown_money") != day.money:
					_fail("폐점 화면의 소지금이 day와 다름")
					return
				print("DAY SMOKE 구매: %d개를 전부 삼, 소지금 %d" % [day.owned.size(), day.money])
				_scene_frames = 0
				_stage = 4
			4:
				_stage = 5
				_shot("closing_all_bought")
				# 2일차부터의 순서를 지금 만든다(전부 산 뒤라 내일의 결투 수와 손님 수가 정해졌다).
				if not _plan_rest(day):
					return
				_press_visible_or_fail(scene, "Proceed")

	## 가게에 설 물건을 따로 센다: 잠금이 없거나 1일차에 걸리는 부상이 있었을 때 열린 것(결정 1246).
	func _count_shop() -> void:
		_shop = []
		_fresh = 0
		for upgrade in _upgrades:
			if upgrade.unlock_flag == "" and upgrade.unlock_any.is_empty() and upgrade.requires_owned == &"":
				_shop.append(upgrade)
			elif upgrade.unlock_flag != "" and _day1_bit:
				_shop.append(upgrade)
				_fresh += 1
		print("DAY SMOKE 1일차 가게: 줄 %d개 · 열린 것 %d개(새로 들어온 것 %d)" % [_upgrades.size(), _shop.size(), _fresh])

	## 1일차 폐점의 장부. 치료비는 결과들의 medical_fee 합으로 센다(결과마다 그때의 단가가 들어 있다).
	func _check_ledger(scene: Node, day: DayState) -> bool:
		if day.results.size() != _day1_duels:
			_fail("폐점의 결과 %d건 (기대 %d)" % [day.results.size(), _day1_duels])
			return false
		var income := 0
		var injuries := 0
		var medical := 0
		if int(day.closing_summary().get("duels_lost", -1)) != _today_lost or int(day.closing_summary().get("missed", -1)) != _today_guests - _day1_duels:
			_fail("1일차 폐점의 잃은 결투 %s · 못 만난 손님 %s (따로 센 값 %d · %d)" % [str(day.closing_summary().get("duels_lost")),
				str(day.closing_summary().get("missed")), _today_lost, _today_guests - _day1_duels])
			return false
		print("DAY SMOKE 1일차: 부상 %d회 · 줄어든 결투 %d · 치른 결투 %d/%d · 만나지 못한 손님 %d" % [
			_today_injuries, _today_lost, _day1_duels, _rules.duels_per_day, _today_guests - _day1_duels])
		for result in day.results:
			income += int(result["total"])
			if result["injured"]:
				injuries += 1
				medical += int(result["medical_fee"])
		var want := day.rules.starting_money + income - day.rules.rent - medical
		if day.money != want:
			_fail("폐점 뒤 소지금 %d (기대 %d)" % [day.money, want])
			return false
		if scene.get("shown_profit") != day.closing_summary().get("profit"):
			_fail("폐점 화면의 손익이 요약과 다름")
			return false
		print("DAY SMOKE 장부: 수입 %d, 임대료 %d, 부상 %d회, 치료비 %d, 손익 %d, 소지금 %d" % [
			income, day.rules.rent, injuries, medical, int(day.closing_summary()["profit"]), day.money])
		return true

	# ------------------------------------------------------------ 2주차 다리 (계획 060 작업 3b)
	# 1 · 2일차에 묶인 셈은 건드리지 않고 하루를 시작할 때 _today_* 를 그날 값으로 다시 센다. 이야기 손님의 닫힘은 이 다리의 목록(_w2_declined_paths)에서 따로 센다(1 · 2일차의 것을 섞지 않는다).

	const SaveStore := preload("res://scripts/save_store.gd")
	const WEEK2_PATH := "user://bravi_smoke_week2.json"
	const WEEK2_FLAGS := ["tomaso_helped", "sparred_master", "sided_hatter", "dunned_master", "washer_done", "baker_helped"]
	const WEEK2_FIRST := {8: "spice_armband", 9: "proxy_challenge", 10: "swarm_customs"}

	var _w2_path := ""
	var _w2_declined_paths: Array[String] = []
	var _w2_tale_ids: Array[String] = []
	var _w2_declines := 0

	## 8일차 아침의 임시 저장을 심고 이어 하기 길로 들어선다. counter_final이 끝난 자리에서 부른다.
	func _plan_week2(session: Node) -> void:
		for n in [8, 9, 10]:
			if _schedule == null or _schedule.day_for(n) == null:
				_fail("2주차 다리: 일정에 %d일차가 없음" % n)
				return
		_w2_path = WEEK2_PATH
		var seed_flags: Array = []
		seed_flags.append_array(WEEK2_FLAGS)
		var morning := {"version": DayState.SAVE_VERSION, "day": 8, "money": 999, "owned": [], "reputation": 20, "dice_seed": 7, "flags": seed_flags}
		if not SaveStore.write(_w2_path, morning):
			_fail("2주차 다리: 임시 저장을 쓰지 못함")
			return
		session.set("save_path", _w2_path)
		_add(TITLE, &"w2_title")
		session.call("go_to_title")

	## 임시 저장을 지우고 save_path를 스모크가 처음에 넣은 빈 글로 되돌린다(_finish가 성공 · 실패 어느 쪽에서도 부른다).
	func _week2_cleanup() -> void:
		if _w2_path == "":
			return
		SaveStore.erase(_w2_path)
		_w2_path = ""
		var session := _session()
		if session != null:
			session.set("save_path", "")

	func _drive_week2(scene: Node, day: DayState) -> void:
		var session := _session()
		match _step["kind"]:
			&"w2_title":
				var resume := scene.find_child("Continue", true, false) as Button
				if resume == null or not resume.text.contains("8") or int(session.call("resume_day")) != 8:
					_fail("2주차 다리: 처음 화면의 Continue가 없거나 8일차 아침이 아님 ('%s')" % (resume.text if resume != null else "없음"))
					return
				print("DAY SMOKE 2주차 처음 화면: %s" % resume.text)
				_add(COUNTER, &"w2_accept", {"day": 8})
				_add(DUEL, &"duel", {"bot": false})
				_add(SETTLEMENT, &"w2_settlement")
				_press_or_fail(scene, "Continue")
			&"w2_accept", &"w2_first":
				if not _w2_check_first(day):
					return
				if _step["kind"] == &"w2_first":
					if not _check_injury_notes(scene, day) or not _check_tale_note(scene, day):
						return
					_press_or_fail(scene, "Quit")
				else:
					_drive_counter_accept(scene, day)
			&"w2_decline":
				if day == null or day.index >= day.data.commissions.size():
					_fail("2주차 다리: 돌려보내는 카운터에 하루나 손님이 없음")
					return
				# 돌려보내면 index가 넘어가므로 누르기 전에 이야기를 잡아 둔다.
				var tale: TaleData = null
				if _tale_back_day(day) != 0:
					tale = TaleLine.find(_schedule.tales, day.data.commissions[day.index])
				var path := day.data.commissions[day.index].resource_path
				_drive_counter_decline(scene, day)
				if _done or tale == null:
					return
				_w2_declined_paths.append(path)
				_w2_tale_ids.append(String(tale.id))
				_tale_declines[String(tale.id)] = int(_tale_declines.get(String(tale.id), 0)) + 1
			&"w2_settlement":
				if not _account_settlement(scene, day):
					return
				if (scene.find_child("ReputationLine", true, false) != null) != day.has_reputation():
					_fail("2주차 다리: 정산의 ReputationLine 유무가 평판의 유무와 다름")
					return
				_money_mark = day.money
				_w2_declines = (_today_guests - _today_pos) if day.has_next_commission() else 0
				for _i in _w2_declines:
					_add(COUNTER, &"w2_decline")
				_add(CLOSING, &"w2_closing", {"day": _today_day})
				_press_or_fail(scene, "Proceed")
			&"w2_closing":
				_w2_drive_closing(scene, day)
			&"w2_end":
				SaveStore.erase(_w2_path)
				if SaveStore.exists(_w2_path):
					_fail("2주차 다리: 임시 저장이 지워지지 않음")
					return
				_week2_cleanup()
				if String(session.get("save_path")) != "" or _file_text(_real_save_path) != _real_save_before:
					_fail("2주차 다리: 저장 경로가 비지 않았거나 실제 저장 파일이 바뀜")
					return
				print("DAY SMOKE 2주차 저장: 임시 저장을 지움, 실제 저장 파일 그대로")
				_plan_story(session)

	## 2주차 하루의 첫 카운터: 날, 줄(일정에서 플래그와 돌려보낸 이야기를 뺀 것), 첫 손님, 손님 수. 하루의 셈을 그날 값으로 다시 센다.
	func _w2_check_first(day: DayState) -> bool:
		var n: int = _step["day"]
		if day == null or day.day_number != n or day.phase != DayState.Phase.COUNTER or day.index != 0 or not day.owned.is_empty():
			_fail("2주차 다리: %d일차 첫 카운터가 아님 (날 %s)" % [n, str(day.day_number) if day != null else "없음"])
			return false
		var want_line := _day_for(n).for_flags(day.flags)
		if not _same_line_minus(day.data, want_line, _w2_declined_paths):
			_fail("2주차 다리: %d일차 줄이 일정에서 플래그와 돌려보낸 이야기를 뺀 것이 아님" % n)
			return false
		var first := day.data.commissions[0].resource_path.get_file().get_basename()
		if first != WEEK2_FIRST[n]:
			_fail("2주차 다리: %d일차 첫 손님 %s (기대 %s)" % [n, first, WEEK2_FIRST[n]])
			return false
		_today_day = n
		_today_guests = _guests_on(want_line, day.reputation, _rules.duels_per_day)
		_today_left = _rules.duels_per_day
		_today_lost = 0
		_today_pos = 0
		_today_injuries = 0
		_ward_left = 0
		_wards_used = 0
		_w2_tale_ids = []
		_w2_declines = 0
		if day.commission_count() != _today_guests:
			_fail("2주차 다리: %d일차 손님 %d (따로 센 값 %d)" % [n, day.commission_count(), _today_guests])
			return false
		print("DAY SMOKE 2주차 %d일차: 첫 손님 %s · 손님 %d" % [n, first, _today_guests])
		return true

	## 2주차 폐점: 요약과 돈, 닫힌 이야기의 표시, 임시 저장의 다음 날을 견주고 다음 날을 연다. 10일차는 첫 카운터까지만 간다.
	func _w2_drive_closing(scene: Node, day: DayState) -> void:
		var n: int = _step["day"]
		if day == null or day.phase != DayState.Phase.CLOSING:
			_fail("2주차 다리: 폐점 씬인데 단계가 폐점이 아님")
			return
		var summary := day.closing_summary()
		var declined: Array = summary.get("declined", [])
		if summary.get("duels") != 1 or declined.size() != _w2_declines or summary.get("missed") != _today_guests - 1 - _w2_declines \
				or int(summary.get("duels_lost", -1)) != _today_lost:
			_fail("2주차 다리: %d일차 폐점의 요약이 다름: 결투 %s, 돌려보낸 %d (기대 %d), 못 만난 %s, 잃은 결투 %s (따로 센 값 %d)" % [n,
				str(summary.get("duels")), declined.size(), _w2_declines, str(summary.get("missed")), str(summary.get("duels_lost")), _today_lost])
			return
		var medical := 0
		for result in day.results:
			medical += int(result["medical_fee"])
		if summary.get("money_before") != _money_mark or day.money != _money_mark - _rules.rent - medical:
			_fail("2주차 다리: %d일차 폐점 뒤 소지금 %d (기대 %d)" % [n, day.money, _money_mark - _rules.rent - medical])
			return
		for tale_id in _w2_tale_ids:
			var later := false
			for flag in day.flags:
				if flag.begins_with("tale_later.%s." % tale_id):
					later = true
			if not day.flags.has("tale_closed.%s" % tale_id) and not later:
				_fail("2주차 다리: 돌려보낸 이야기 %s 에 닫힘 · 다음에 올 표시가 없음" % tale_id)
				return
		var waiting_tales := _tales_waiting_count(day)
		var return_line := scene.find_child("ReturnLine", true, false) as Label
		if int(summary.get("tales_waiting", -1)) != waiting_tales or (return_line != null) != (waiting_tales > 0):
			_fail("2주차 다리: %d일차 폐점의 다시 올 손님 요약 %s (따로 센 값 %d)" % [n, str(summary.get("tales_waiting")), waiting_tales])
			return
		var saved_day := int(SaveStore.read(_w2_path).get("day", 0))
		if saved_day != n + 1:
			_fail("2주차 다리: %d일차 폐점 뒤 임시 저장의 날 %d (기대 %d)" % [n, saved_day, n + 1])
			return
		print("DAY SMOKE 2주차 %d일차 폐점: 결투 %d, 돌려보낸 손님 %d, 이야기 닫힘 %d, 소지금 %d, 저장의 날 %d" % [
			n, summary["duels"], declined.size(), _w2_tale_ids.size(), day.money, saved_day])
		if n + 1 >= 10:
			_add(COUNTER, &"w2_first", {"day": 10})
			_add(TITLE, &"w2_end")
		else:
			_add(COUNTER, &"w2_accept", {"day": n + 1})
			_add(DUEL, &"duel", {"bot": false})
			_add(SETTLEMENT, &"w2_settlement")
		if _visible_button(scene, "Proceed") != null:
			_press_visible_or_fail(scene, "Proceed")
			return
		_press_visible_or_fail(scene, "ToShop")
		if _done:
			return
		if int(scene.get("page")) != Closing.Page.SHOP:
			_fail("2주차 다리: ToShop을 눌렀는데 가게 쪽이 아님")
			return
		_press_visible_or_fail(scene, "Proceed")

	# ------------------------------------------------------------ 이야기 다리: 장이 열리는 폐점과 다음 아침(계획 066 1631)

	const STORY_PATH := "user://bravi_smoke_story.json"
	## 장마다의 열쇠 의뢰(1~5장). 다리는 장을 차례로 다섯 번 돈다(계획 068 1731 · 068b 1821 · 070 1840 · 071 1861).
	const STORY_KEY_PATHS: Array[String] = ["res://data/commissions/story/sheath_adele.tres", "res://data/commissions/story/hearing_anselmo.tres", "res://data/commissions/story/ledger_serafina.tres", "res://data/commissions/story/scar_nino.tres", "res://data/commissions/story/edict_anselmo.tres"]

	var _st_path := ""
	## 지금 도는 이야기 다리의 장 자리(0 = 1장 … 4 = 5장).
	var _st_chapter := 0

	## 장 자리의 아침(1장 4일차 · 2장 19일차 · 3장 32일차 · 4장 45일차 · 5장 59일차: 평판 40)의 임시 저장을 심고 이어 하기 길로 들어선다. 저장을 짓는 함수는 저장 도구(tests/story_save_main.gd)와 같다.
	func _plan_story(session: Node) -> void:
		if _schedule == null or _schedule.chapters.size() <= _st_chapter:
			_fail("이야기 다리: 실제 일정에 %d번째 장이 없음" % (_st_chapter + 1))
			return
		var refusal := StorySave.refusal(STORY_PATH)
		if refusal != "" or not SaveStore.write(STORY_PATH, StorySave.morning(PackedStringArray(), _st_chapter + 1)):
			_fail("이야기 다리: 임시 저장을 쓰지 못함 (%s)" % refusal)
			return
		_st_path = STORY_PATH
		# 새로 지은 4일차 저장에는 앞 다리들의 돌려보낸 표시가 없다 — 센 수도 새로 시작한다.
		_tale_declines = {}
		session.set("save_path", _st_path)
		_add(TITLE, &"st_title")
		session.call("go_to_title")

	## 이야기 다리의 임시 저장을 지우고 save_path를 빈 글로 되돌린다(_finish가 성공 · 실패 어느 쪽에서도 부른다).
	func _story_cleanup() -> void:
		if _st_path == "":
			return
		SaveStore.erase(_st_path)
		_st_path = ""
		var session := _session()
		if session != null:
			session.set("save_path", "")

	func _drive_story(scene: Node, day: DayState) -> void:
		var session := _session()
		var chapter := _schedule.chapters[_st_chapter] as StoryChapter
		var story_day := StorySave.day_of(_st_chapter + 1)
		var story_key_path: String = STORY_KEY_PATHS[_st_chapter]
		match _step["kind"]:
			&"st_title":
				var resume := scene.find_child("Continue", true, false) as Button
				if resume == null or int(session.call("resume_day")) != story_day:
					_fail("이야기 다리: 처음 화면의 Continue가 없거나 %d일차 아침이 아님" % story_day)
					return
				_add(COUNTER, &"st_decline", {"opening": true})
				_press_or_fail(scene, "Continue")
			&"st_decline":
				if _step.get("opening", false):
					if day == null or day.day_number != story_day or day.index != 0 or day.phase != DayState.Phase.COUNTER:
						_fail("이야기 다리: 이어 한 첫 카운터가 %d일차 아침이 아님" % story_day)
						return
					if scene.find_child("ProloguePanel", true, false) != null or scene.find_child("PrologueOverlay", true, false) != null:
						_fail("이야기 다리: 첫머리를 본 표시가 있는 저장인데 글 판이 선다")
						return
					# 그날의 셈은 앞 다리의 것이 아니다 — 대가 줄(AcceptNote)을 이 하루로 센다(2주차 다리의 아침과 같은 꼴).
					_today_day = day.day_number
					_today_guests = day.commission_count()
					_today_left = _rules.duels_per_day
					_today_lost = 0
					_today_pos = 0
					_today_injuries = 0
					_ward_left = 0
					_wards_used = 0
				# 돌려보내기는 평판을 움직이지 않는다: 문턱(평판 24) 위에 남아 그날 폐점에 문이 열린다.
				_drive_counter_decline(scene, day)
				if _done:
					return
				_add(CLOSING if day.phase == DayState.Phase.CLOSING else COUNTER, &"st_closing" if day.phase == DayState.Phase.CLOSING else &"st_decline")
			&"st_closing":
				if day == null or day.phase != DayState.Phase.CLOSING or day.day_number != story_day:
					_fail("이야기 다리: 폐점 씬인데 %d일차 폐점이 아님" % story_day)
					return
				var summary := day.closing_summary()
				if str(summary.get("story_opened", "")) != String(chapter.id):
					_fail("이야기 다리: 폐점의 story_opened '%s' (기대 %s — 장이 열린다)" % [str(summary.get("story_opened", "")), String(chapter.id)])
					return
				var body := scene.find_child("StoryBody", true, false) as Label
				if body == null or body.text != chapter.open_text:
					_fail("이야기 다리: 폐점 카드의 사건 글이 열림 글이 아님 ('%s')" % (body.text if body != null else "StoryBody 없음"))
					return
				var opened_flag := false
				for flag in day.flags:
					if flag.begins_with("%s%s.%d." % [StoryLine.OPEN_PREFIX, String(chapter.id), story_day + 1]):
						opened_flag = true
				if scene.find_child("StoryPanel", true, false) == null or not opened_flag:
					_fail("이야기 다리: 이야기 카드가 없거나 flags에 장의 열림 표시가 없음 %s" % str(day.flags))
					return
				if int(SaveStore.read(_st_path).get("day", 0)) != story_day + 1:
					_fail("이야기 다리: 폐점 뒤 임시 저장의 날이 %d가 아님" % (story_day + 1))
					return
				print("DAY SMOKE 이야기 %d일차 폐점: 장 %s이 열림 · 카드의 열림 글 · 저장의 날 %d" % [story_day, String(chapter.id), story_day + 1])
				_add(COUNTER, &"st_first")
				_add(TITLE, &"st_end")
				if _visible_button(scene, "Proceed") != null:
					_press_visible_or_fail(scene, "Proceed")
					return
				_press_visible_or_fail(scene, "ToShop")
				if _done:
					return
				_press_visible_or_fail(scene, "Proceed")
			&"st_first":
				var want_name := (load(story_key_path) as Commission).client_name
				if day == null or day.day_number != story_day + 1 or day.phase != DayState.Phase.COUNTER or day.index != 0 \
						or day.current_commission() == null or day.current_commission().resource_path != story_key_path:
					_fail("이야기 다리: 다음 아침 첫 카운터의 머리가 장의 열쇠 손님이 아님")
					return
				var tag := want_name + StoryText.chapter_tag(_st_chapter)
				var found := false
				for label in scene.find_children("*", "Label", true, false):
					if (label as Label).text.contains(tag):
						found = true
				if not found:
					_fail("이야기 다리: 카운터의 머리 줄에 '%s'가 없음" % tag)
					return
				print("DAY SMOKE 이야기 %d일차 아침: 머리 '%s'" % [story_day + 1, tag])
				_press_or_fail(scene, "Quit")
			&"st_end":
				_story_cleanup()
				if String(session.get("save_path")) != "" or _file_text(_real_save_path) != _real_save_before or SaveStore.exists(STORY_PATH):
					_fail("이야기 다리: 임시 저장이 지워지지 않았거나 실제 저장 파일이 바뀜")
					return
				print("DAY SMOKE 이야기 저장(%d장 다리): 임시 저장을 지움, 실제 저장 파일 그대로" % (_st_chapter + 1))
				if _st_chapter < STORY_KEY_PATHS.size() - 1:
					_st_chapter += 1
					_plan_story(session)
					return
				_plan_long(session)

	# ------------------------------------------------------------ 긴 일정의 다리: 30 · 60 · 98일차 아침의 이어 하기(계획 075c)
	# 장이 모두 끝난(또는 그 폐점에 열리지 않는) 저장으로 꼬리 판의 카운터와 폐점이 이어지는지 본다. 못 만난 이야기가 다시 서므로 정확한 줄은 보지 않고 일정의 목록 안인지만 본다.

	const LONG_PATH := "user://bravi_smoke_long.json"
	## 날 → 끝난 장 수. 30일차는 3장 첫날(33)이 31 아래라 안 열리고, 60일차는 5장의 앞 장 뒤 해낸 수가 0이라 안 열리며, 98일차는 모두 끝났다.
	const LONG_DAYS := {30: 2, 60: 4, 98: 5}

	var _lg_path := ""
	var _lg_days: Array = []
	var _lg_i := 0

	func _long_day() -> int:
		return int(_lg_days[_lg_i])

	func _plan_long(session: Node) -> void:
		_lg_days = LONG_DAYS.keys()
		_lg_i = 0
		_plan_long_day(session)

	## n일차 아침의 임시 저장을 심고 이어 하기 길로 들어선다.
	func _plan_long_day(session: Node) -> void:
		var n := _long_day()
		for d in [n, n + 1]:
			if _schedule == null or _schedule.day_for(d) == null:
				_fail("긴 일정 다리: 일정에 %d일차가 없음" % d)
				return
		var refusal := StorySave.refusal(LONG_PATH)
		var morning := {"version": DayState.SAVE_VERSION, "day": n, "money": 999, "owned": [], "reputation": 40, "dice_seed": 7,
			"flags": StorySave.finished_flags(int(LONG_DAYS[n])) + StorySave.chain_flags(n)}
		if refusal != "" or not SaveStore.write(LONG_PATH, morning):
			_fail("긴 일정 다리: 임시 저장을 쓰지 못함 (%s)" % refusal)
			return
		_lg_path = LONG_PATH
		_tale_declines = {}
		session.set("save_path", _lg_path)
		_add(TITLE, &"lg_title")
		session.call("go_to_title")

	## 임시 저장을 지우고 save_path를 빈 글로 되돌린다(_finish가 성공 · 실패 어느 쪽에서도 부른다).
	func _long_cleanup() -> void:
		if _lg_path == "":
			return
		SaveStore.erase(_lg_path)
		_lg_path = ""
		var session := _session()
		if session != null:
			session.set("save_path", "")

	## 날 n의 첫 카운터: 날 · 손님 하나 이상 · 손님이 일정의 그날 목록이나 이야기 안.
	func _lg_check_counter(day: DayState, n: int) -> bool:
		if day == null or day.day_number != n or day.phase != DayState.Phase.COUNTER or day.index != 0:
			_fail("긴 일정 다리: %d일차 첫 카운터가 아님 (날 %s)" % [n, str(day.day_number) if day != null else "없음"])
			return false
		if day.commission_count() < 1:
			_fail("긴 일정 다리: %d일차에 손님이 없음" % n)
			return false
		var listed: Array[String] = []
		for c in _day_for(n).commissions:
			listed.append(c.resource_path)
		# 계획 076 W3 · 079 W3(결정 2259): 30일차는 머리 둘의 날이라 fathers_sword_3과 carnival_3이 모두 그날 줄에 서 있어야 한다(앞 판들은 깃발의 연계 표시로 맡아 정산됨).
		if n == 30:
			for head_path in ["res://data/commissions/chains/fathers_sword_3.tres", "res://data/commissions/chains/carnival_3.tres"]:
				var head_stands := false
				for c in day.data.commissions:
					head_stands = head_stands or c.resource_path == head_path
				if not head_stands:
					_fail("긴 일정 다리: 30일차 줄에 %s이 서 있지 않음" % head_path.get_file())
					return false
		for c in day.data.commissions:
			if not listed.has(c.resource_path) and TaleLine.find(_schedule.tales, c) == null:
				_fail("긴 일정 다리: %d일차 손님 %s가 일정의 목록도 이야기도 아님" % [n, c.resource_path])
				return false
		return true

	func _drive_long(scene: Node, day: DayState) -> void:
		var session := _session()
		var n := _long_day()
		match _step["kind"]:
			&"lg_title":
				var resume := scene.find_child("Continue", true, false) as Button
				if resume == null or int(session.call("resume_day")) != n:
					_fail("긴 일정 다리: 처음 화면의 Continue가 없거나 %d일차 아침이 아님" % n)
					return
				_add(COUNTER, &"lg_decline", {"opening": true})
				_press_or_fail(scene, "Continue")
			&"lg_decline":
				if _step.get("opening", false):
					if not _lg_check_counter(day, n):
						return
					print("DAY SMOKE 긴 일정 %d일차 아침: 손님 %d" % [n, day.commission_count()])
					_today_day = day.day_number
					_today_guests = day.commission_count()
					_today_left = _rules.duels_per_day
					_today_lost = 0
					_today_pos = 0
					_today_injuries = 0
					_ward_left = 0
					_wards_used = 0
				_drive_counter_decline(scene, day)
				if _done:
					return
				_add(CLOSING if day.phase == DayState.Phase.CLOSING else COUNTER, &"lg_closing" if day.phase == DayState.Phase.CLOSING else &"lg_decline")
			&"lg_closing":
				if day == null or day.phase != DayState.Phase.CLOSING or day.day_number != n:
					_fail("긴 일정 다리: 폐점 씬인데 %d일차 폐점이 아님" % n)
					return
				var summary := day.closing_summary()
				if str(summary.get("story_opened", "")) != "":
					_fail("긴 일정 다리: %d일차 폐점에 장 '%s'가 열림 (열리지 않아야 함)" % [n, str(summary.get("story_opened", ""))])
					return
				var saved_day := int(SaveStore.read(_lg_path).get("day", 0))
				if saved_day != n + 1:
					_fail("긴 일정 다리: %d일차 폐점 뒤 임시 저장의 날 %d (기대 %d)" % [n, saved_day, n + 1])
					return
				print("DAY SMOKE 긴 일정 %d일차 폐점: 장 열림 없음 · 저장의 날 %d" % [n, saved_day])
				_add(COUNTER, &"lg_first")
				_add(TITLE, &"lg_end")
				if _visible_button(scene, "Proceed") != null:
					_press_visible_or_fail(scene, "Proceed")
					return
				_press_visible_or_fail(scene, "ToShop")
				if _done:
					return
				_press_visible_or_fail(scene, "Proceed")
			&"lg_first":
				if not _lg_check_counter(day, n + 1):
					return
				# 102 2816: 99일차부터 tail_c라 한 주 뒤(106)와 견준다.
				if n == 98 and _schedule.day_for(99) != _schedule.day_for(106):
					_fail("긴 일정 다리: 99일차가 106일차의 하루와 같은 객체가 아님")
					return
				print("DAY SMOKE 긴 일정 %d일차: 손님 %d · 다음 날 %d일차 손님 %d" % [n, _today_guests, n + 1, day.commission_count()])
				_press_or_fail(scene, "Quit")
			&"lg_end":
				_long_cleanup()
				if String(session.get("save_path")) != "" or _file_text(_real_save_path) != _real_save_before or SaveStore.exists(LONG_PATH):
					_fail("긴 일정 다리: 임시 저장이 지워지지 않았거나 실제 저장 파일이 바뀜")
					return
				print("DAY SMOKE 긴 일정 %d일차 저장: 임시 저장을 지움, 실제 저장 파일 그대로" % n)
				if _lg_i < _lg_days.size() - 1:
					_lg_i += 1
					_plan_long_day(session)
					return
				_succeed()

	func _send_key(key: Key) -> void:
		for pressed in [true, false]:
			var ev := InputEventKey.new()
			ev.keycode = key
			ev.physical_keycode = key
			ev.pressed = pressed
			Input.parse_input_event(ev)
			Input.flush_buffered_events()

	func _shot(label: String) -> void:
		if _shots_dir == "":
			return
		_shot_index += 1
		var image := get_viewport().get_texture().get_image()
		image.save_png(_shots_dir.path_join("%02d_%s.png" % [_shot_index, label]))

	func _succeed() -> void:
		print("DAY SMOKE OK (씬 %d개를 순서대로 지남)" % _visited)
		_finish(0)

	func _fail(reason: String) -> void:
		print("DAY SMOKE FAIL: %s" % reason)
		_finish(1)

	func _finish(code: int) -> void:
		_done = true
		_week2_cleanup()
		_story_cleanup()
		_long_cleanup()
		_exit_code = code
		QuietExit.hush(get_tree().root)
		_quit_at_msec = Time.get_ticks_msec() + QUIT_DELAY_MSEC
