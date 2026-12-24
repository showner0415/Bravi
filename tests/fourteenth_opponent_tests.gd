extends RefCounted
## T437 · T438: 열넷째 상대 우고(계획 086, 결정 2459~2468). 데이터의 틀 · 길목 지키기의 꼴.
## 몸은 제 몸(086b)이다 — T439가 그림 데이터를 본다. 로드한 자원은 고치지 않는다(사본만).
## 그림 장 · 연습 화면 · 봇 단계는 이 파일 밖이다(C3 이후).

const Fourth := preload("res://tests/fourth_opponent_tests.gd")
const Style := preload("res://tests/style_tests.gd")
const Tenth := preload("res://tests/tenth_opponent_tests.gd")
const Thirteenth := preload("res://tests/thirteenth_opponent_tests.gd")
const Borrowed := preload("res://tests/borrowed_hands.gd")
const HabitT := preload("res://tests/habit_tests.gd")
const Stage6 := preload("res://tests/stage6_tests.gd")
const Bot := preload("res://tests/duel_bots.gd")
const SelectScript := preload("res://scripts/commission/commission_select.gd")
const HelpBook := preload("res://scripts/ui/help_book.gd")
const Controls := preload("res://scripts/controls.gd")

const UGO_PATH := "res://data/opponents/opponent_14.tres"
const VINCENZA_PATH := "res://data/opponents/opponent_18.tres"
const BARTOLO_PATH := "res://data/opponents/opponent_01.tres"
const BASTIANO_PATH := "res://data/opponents/opponent_10.tres"
const ROSANNA_PATH := "res://data/opponents/opponent_11.tres"
const FERRUCCIO_PATH := "res://data/opponents/opponent_12.tres"
const MARZIA_PATH := "res://data/opponents/opponent_13.tres"
const BARTOLO_ART_PATH := "res://data/opponents/bartolo_art.tres"
const UGO_ART_PATH := "res://data/opponents/ugo_art.tres"
const WEAPON_PATH := "res://data/weapons/rapier.tres"
const RULES_PATH := "res://data/duel_rules.tres"
const STYLE_NAME := "길목 지키기"
## 고유 색(결정 2459): 밤길빛.
const SIG_COLOR := Color(0, 0.28, 0.34, 1.0)
const BIG_CUT_COLOR := Color(1, 0.5, 0.1)
const FROM_DAYS: Array[int] = [65, 68, 71, 74, 79]
## 결정 2609: 6단의 "버텨 서기" — 빠지기 길에서 withdraw만 지운 짝(그 밖의 꼴은 빠지기 길과 같다).
const STAND_NAME := "버텨 서기"
## 단마다의 공격 이름(결정 2462). 순서는 상관없다.
const TIER_NAMES := [
	["찌르기", "왼쪽 베기", "오른쪽 베기", "큰 베기", "길목 지키기"],
	["찌르기", "왼쪽 베기", "오른쪽 베기", "큰 베기", "길목 지키기"],
	["찌르기", "왼쪽 베기", "오른쪽 베기", "큰 베기", "길목 지키기", "겹찌르기"],
	["찌르기", "왼쪽 베기", "오른쪽 베기", "큰 베기", "길목 지키기", "겹찌르기"],
	["찌르기", "왼쪽 베기", "오른쪽 베기", "큰 베기", "길목 지키기", "겹찌르기"],
	["찌르기", "왼쪽 베기", "오른쪽 베기", "큰 베기", "길목 지키기", "겹찌르기"],
]
## 1단 고유 길의 줄(style_tests.gd `_row`의 꼴 — 결정 2468 T437 ⑥). 사다리가 값을 바꾸면 이 줄도 바꾼다.
const FIRST_ROWS := [
	"길목 지키기 d1 t1.30 r1.00 b0 h[1]",
	"길목 지키기 d0 t1.30 r1.30 b0 h[1] w",
	"길목 지키기 d2 t1.30 r1.30 b0 h[1] w",
]
## 고유 색의 문턱 — tests/style_tests.gd t114_style_colors 덩어리 안에만 있어 같은 값으로 옮겼다(thirteenth_opponent_tests.gd와 같다).
const MIN_STATE_DIST := 0.35
const MIN_HUE_GAP := 0.06
const MIN_OWN_DIST := 0.25
## 결정 2461: 모든 고유 길의 예비 · 걸음 · 밀치기 길의 빈틈 · 빠지기 길의 빈틈 · 고유 뿌리의 무게 · 밀치기의 귀띔.
const LANE_TELL := 1.3
const STEP_TELL := 0.7
const SHOVE_RECOVERY := 1.0
const WITHDRAW_RECOVERY := 1.3
const ROOT_WEIGHT := 2.0
const SHOVE_HINT := "밀친다 — 붙었으면 한 칸 빠져라"
## 단마다 길의 수 · 그 가운데 밀치기 길의 수(결정 2461 표).
const WANT_LANES: Array[int] = [3, 6, 6, 8, 8, 10]
const WANT_SHOVES: Array[int] = [1, 2, 2, 4, 4, 4]
const WANT_STANDS: Array[int] = [0, 0, 0, 0, 0, 2]
const REACTION_FLOOR := 0.5
const MIN_GAP := 0.55
const EPS := 1e-4
## 코어의 t가 1/60초 단위라 T164와 같은 폭.
const TIME_TOL := 0.04
const DELTA := 1.0 / 60.0
## T438 ②: 교전의 예비 수 · 길마다의 바닥 · 시드 수 · 밀착 판의 예비 수와 시드 수 · 버릇 판의 시드 수. 1 · 4 · 5단.
const TELL_COUNT := 80
const TELL_FLOOR := 3
const TELL_SEEDS := 12
const CLOSE_TELLS := 24
const CLOSE_SEEDS := 2
const HABIT_SEEDS := 6
const MEASURE_TIERS: Array[int] = [0, 3, 4]
const HABIT_NAME := "발목 베기"
const HABIT_HINT := "옛 상처를 감쌌다"
const HABIT_DESCRIPTION := "칼 팔을 세 번 스치면 옛 상처를 감싸고 발목을 두 번 벤다 — 오른 아래, 왼 아래를 차례로 막아라"
## 받아치는 조준: 바르톨로 사본(sword_side 0)에서 칼 든 팔은 왼쪽 가운데 칸이다(작업 0 ⑥ — duel_core.gd AIM_TABLE).
const ARM_AIM := [0, 1]
const MAX_ERRS := 60

var _tree: SceneTree
var _f: Fourth = Fourth.new()
var _s: Style = Style.new()
var _ten: Tenth = Tenth.new()
var _th: Thirteenth = Thirteenth.new()
var _habit_t: HabitT = HabitT.new()
## 봇 판의 상태(메서드 Callable이 쓴다).
var _core: DuelCore
var _tells := 0
var _habit_seen := false
var _watch_view := false
var _view_errs: Array[String] = []
var _view_seen := 0
var _view_withdraw := 0


func list(tree: SceneTree) -> Array:
	_tree = tree
	return [
		{"id": "T437", "name": "열넷째 상대: 이름 · 갈래 · 제 몸(086b) · 판정 값이 바르톨로와 같다 · 단 다섯 · 버릇 하나 · T113 · T114", "fn": t437_fourteenth_opponent},
		{"id": "T439", "name": "우고의 그림 데이터: 제 폴더 · 애셋 크기 · 팔 열쇠 · tip · 윤곽선 · 몸의 식(키 · 순위 · 망토 비대칭 · 몸통 아래 · 다리 폭) · 숙인 포즈", "fn": t439_ugo_art},
		{"id": "T438", "name": "길목 지키기의 꼴: 밀치기 길은 단발 · 숙인 포즈 · 귀띔 · 밀착에서 빠질 여유 · 빈틈 1.0 · 빠지기 길은 옆 줄에서 시작 · 빈틈 1.3 · 4단부터 옆 줄 밀치기 · 예비 시작에 다 보임 · 밀착의 밀치기는 밀어내고 틈 0 · 한 칸 빠져 받으면 열림 · 빠지기는 한 칸 물러남 · 고른 뽑힘 · 팔 세 번이면 발목 베기", "fn": t438_lanes},
		{"id": "T491", "name": "막는 법 · 도움말의 밀치기 줄(계획 086c): has_shove는 우고 · 빈첸차(계획 114)뿐 · 연습 5줄 안에 밀치기 줄 다음 빠지기 줄 · 버릇 줄 · 우고 밖은 그대로 · 도움말의 긴 꼴과 책의 길 · 글 제약", "fn": t491_shove_help},
	]


func cleanup() -> void:
	_tree = null
	_core = null


# ================================================================ 도우미

func _ok(errs: Array[String]) -> String:
	return "OK" if errs.is_empty() else ", ".join(errs)


func _add(errs: Array[String], text: String) -> void:
	if errs.size() < MAX_ERRS:
		errs.append(text)


func _load_opponent(path: String) -> OpponentData:
	return load(path) as OpponentData


func _names_of(attacks: Array) -> Array[String]:
	var out: Array[String] = []
	for atk: AttackData in attacks:
		out.append(atk.attack_name)
	out.sort()
	return out


func _sorted(names: Array) -> Array[String]:
	var out: Array[String] = []
	for each: String in names:
		out.append(each)
	out.sort()
	return out


func _find_root(attacks: Array) -> AttackData:
	for atk: AttackData in attacks:
		if atk.signature:
			return atk
	return null


func _has_text(texts: Array[String], part: String) -> bool:
	for text in texts:
		if text.contains(part):
			return true
	return false


# ================================================================ T437 데이터

func t437_fourteenth_opponent() -> String:
	var errs: Array[String] = []
	var bartolo := _load_opponent(BARTOLO_PATH)
	var ugo := _load_opponent(UGO_PATH)
	if ugo == null or bartolo == null:
		return "opponent_14.tres나 opponent_01.tres가 로드되지 않는다"
	# ⑦ 이름 · 갈래 · 제 몸(086b).
	if ugo.display_name != "우고" or ugo.style_name != STYLE_NAME:
		errs.append("이름 '%s' · 갈래 '%s'" % [ugo.display_name, ugo.style_name])
	if ugo.art == null or ugo.art.resource_path != UGO_ART_PATH or ugo.art.resource_path == BARTOLO_ART_PATH:
		errs.append("몸이 제 몸(ugo_art.tres)이 아니다 (%s)" % ("없음" if ugo.art == null else ugo.art.resource_path))
	if Stage6.ART_PENDING.has("opponent_14.tres"):
		errs.append("stage6_tests.gd ART_PENDING에 opponent_14.tres가 있다(제 몸이다)")
	# ④ 단 다섯 · 날.
	if ugo.tier_count() != 6 or ugo.tiers.size() != FROM_DAYS.size():
		errs.append("단 %d개 (기대 6)" % ugo.tier_count())
	else:
		for i in FROM_DAYS.size():
			if ugo.tiers[i].from_day != FROM_DAYS[i]:
				errs.append("%d단의 날 %d (기대 %d)" % [i + 2, ugo.tiers[i].from_day, FROM_DAYS[i]])
	var day_tiers := [ugo.tier_for_day(64), ugo.tier_for_day(65), ugo.tier_for_day(67), ugo.tier_for_day(68), ugo.tier_for_day(70), ugo.tier_for_day(71), ugo.tier_for_day(73), ugo.tier_for_day(74), ugo.tier_for_day(78), ugo.tier_for_day(79), ugo.tier_for_day(99)]
	if day_tiers != [0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5]:
		errs.append("날이 단을 못 고른다 (64 · 65 · 67 · 68 · 70 · 71 · 73 · 74 · 78 · 79 · 99 → %s)" % str(day_tiers))
	if ugo.style_label(1) != "우고 · 길목 지키기" or ugo.style_label(65) != "우고 · 길목 지키기 2단" or ugo.style_label(99) != "우고 · 길목 지키기 6단":
		errs.append("style_label '%s' · '%s' · '%s'" % [ugo.style_label(1), ugo.style_label(65), ugo.style_label(99)])
	var lists := _s._tier_lists(ugo)
	if lists.size() != TIER_NAMES.size():
		errs.append("단의 목록 %d개 (기대 %d)" % [lists.size(), TIER_NAMES.size()])
	else:
		for i in lists.size():
			var got := _names_of(lists[i])
			var want := _sorted(TIER_NAMES[i])
			if str(got) != str(want):
				errs.append("%d단의 공격 %s (기대 %s)" % [i + 1, str(got), str(want)])
	# ③ 공격 · 단 · 버릇 · 그림 · 포즈를 뺀 판정 값이 바르톨로와 같다(결정 425 · T252 ③ · T434 ③의 칸 목록).
	_f._compare(bartolo, ugo, "opponent", errs, Fourth.FREE_FIELDS + ["attacks", "habits"] + Fourth.SWORD_FIELDS)
	# 기본 공격은 바르톨로의 값 그대로 옮긴 사본이다(오류 글의 "마르치아"는 T434와 같은 함수라 그렇게 적힌다 — 우고로 읽는다).
	_th._check_base_copies(errs, bartolo, ugo)
	# ⑥ 1단 고유 길의 줄.
	var rows := _s._first_tier_rows(ugo)
	if rows != FIRST_ROWS:
		errs.append("1단 고유 길 %s (기대 %s)" % [str(rows), str(FIRST_ROWS)])
	# ⑤ 버릇 하나.
	_check_habit_shape(errs, ugo)
	# ① T113.
	_ten._limit_errors(errs, ugo)
	# ② T114.
	_color_errors(errs, ugo)
	return _ok(errs)


## 버릇은 하나다: 스친 부위 · 칼 든 팔 · 3, 반응의 칸 줄 (2,[2]) → (0,[2]), 맞받음 · 빠지기 · 밀치기 없음 · 오른 상단 없음. 그의 어느 길의 부분열도 아니고(1656a) 폴더의 다른 상대 버릇과 (트리거 · 부위 · 셈 · 칸 줄)의 넷이 모두 같지 않다.
func _check_habit_shape(errs: Array[String], ugo: OpponentData) -> void:
	if ugo.habits.size() != 1:
		errs.append("버릇 %d개 (기대 1)" % ugo.habits.size())
		return
	var habit: HabitData = ugo.habits[0]
	if habit.trigger != HabitData.Trigger.GRAZED_PART or habit.part != DuelTypes.Part.SWORD_ARM or habit.count != 3 or habit.response == null:
		errs.append("버릇이 스친 부위 · 칼 든 팔 · 3이 아니다 (트리거 %d · 부위 %d · 셈 %d)" % [habit.trigger, habit.part, habit.count])
		return
	if habit.description != HABIT_DESCRIPTION:
		errs.append("버릇의 description '%s'" % habit.description)
	var react := habit.response
	if react.attack_name != HABIT_NAME or react.tell_hint != HABIT_HINT:
		errs.append("버릇 반응의 이름 '%s' · 귀띔 '%s'" % [react.attack_name, react.tell_hint])
	if react.withdraw or react.shove or react.signature:
		errs.append("버릇 반응이 withdraw · shove · signature 가운데 하나를 갖는다(기본 색의 단순한 길이어야 한다)")
	if absf(react.tell_time - 1.0) > EPS or absf(react.recovery_time - 0.9) > EPS or react.chain.size() != 1 or absf((react.chain[0] as AttackData).tell_time - 0.7) > EPS:
		errs.append("버릇 반응의 예비 %.2f · 빈틈 %.2f · 걸음 %d개 (기대 1.0 · 0.9 · 0.7초 걸음 하나)" % [react.tell_time, react.recovery_time, react.chain.size()])
	var cells: Array = _habit_t.route_cells(react)
	if str(cells) != "[[2, [2]], [0, [2]]]":
		errs.append("버릇 반응의 칸 줄 %s (기대 [[2, [2]], [0, [2]]])" % str(cells))
	for cell: Array in cells:
		var cell_heights: Array = cell[1]
		if int(cell[0]) == 2 and cell_heights.has(0):
			errs.append("버릇 반응에 오른 상단이 있다(1971)")
	for strike in _s._strike_list(react):
		if strike.meet_after > 0.0:
			errs.append("버릇 반응에 meet_after가 있다")
			break
	if _habit_t.route_overlaps_own(react, ugo):
		errs.append("[1656a] 버릇의 길이 그의 어느 길의 순서 있는 부분열이다")
	for path in Borrowed.opponent_paths():
		if path == UGO_PATH:
			continue
		var other := _load_opponent(path)
		for other_habit: HabitData in other.habits:
			if other_habit.response == null or other_habit.trigger != habit.trigger or other_habit.part != habit.part or other_habit.count != habit.count:
				continue
			if str(_habit_t.route_cells(other_habit.response)) == str(cells):
				errs.append("버릇이 %s의 버릇과 (트리거 · 부위 · 셈 · 칸 줄)이 모두 같다" % other.display_name)


## T114(style_tests.gd t114_style_colors)의 한 상대분: 고유 색 하나 = 밤길빛, 기본 길 · 버릇은 기본 색 셋, 상태 색 · 초록 · 기본 색과의 거리, 색상 차, 열셋 상대의 고유 색과의 거리.
func _color_errors(errs: Array[String], opp: OpponentData) -> void:
	var label := opp.display_name
	var sig_colors: Array[Color] = []
	var base_colors: Array[Color] = []
	for list: Array in _s._tier_lists(opp):
		for atk: AttackData in list:
			for v in atk.variants:
				if (v as AttackData).signature != atk.signature:
					errs.append("%s: '%s'의 변주 signature가 뿌리와 다르다" % [label, atk.attack_name])
			for route in _s._routes(atk):
				for s in _s._strike_list(route):
					if route.signature:
						sig_colors.append(s.pose_color)
					else:
						base_colors.append(s.pose_color)
	for habit in opp.habits:
		base_colors.append(habit.response.pose_color)
		for s in _s._strike_list(habit.response):
			base_colors.append(s.pose_color)
	if sig_colors.is_empty():
		errs.append("%s: 고유 공격이 없다" % label)
		return
	var mine := sig_colors[0]
	if _s._rgb_dist(mine, SIG_COLOR) > 0.01:
		errs.append("%s: 고유 색 %s가 밤길빛 %s가 아니다" % [label, str(mine), str(SIG_COLOR)])
	for c in sig_colors:
		if _s._rgb_dist(c, mine) > 0.01:
			errs.append("%s: 고유 검술의 색이 하나가 아니다 (%s와 %s)" % [label, str(mine), str(c)])
			break
	var base_set: Array[Color] = _s._base_colors()
	for c in base_colors:
		if not _s._near_any(c, base_set):
			errs.append("%s: 기본 공격의 색 %s가 기본 색 셋이 아니다" % [label, str(c)])
			break
	for pair: Array in _s._state_colors() + _s._green_colors():
		var other: Color = pair[1]
		var dist: float = _s._rgb_dist(mine, other)
		if dist < MIN_STATE_DIST:
			errs.append("%s: 고유 색이 %s와 %.3f (%.2f 이상)" % [label, pair[0], dist, MIN_STATE_DIST])
	for other in base_set:
		if _s._rgb_dist(mine, other) < MIN_STATE_DIST:
			errs.append("%s: 고유 색이 기본 색 %s와 %.3f (%.2f 이상)" % [label, str(other), _s._rgb_dist(mine, other), MIN_STATE_DIST])
	var hue_pairs: Array = [["빈틈 파랑", OpponentView.COLOR_RECOVERY], ["타격 빨강", OpponentView.COLOR_STRIKE]] + _s._green_colors()
	var gaps: Array[String] = []
	for pair: Array in hue_pairs:
		var gap_value: float = _s._hue_gap(mine, pair[1])
		gaps.append("%s %.3f" % [pair[0], gap_value])
		if gap_value < MIN_HUE_GAP:
			errs.append("%s: 고유 색의 색상이 %s와 %.3f (%.2f 이상)" % [label, pair[0], gap_value, MIN_HUE_GAP])
	var base_gaps: Array[String] = []
	var near_base := false
	for other in base_set:
		var base_gap: float = _s._hue_gap(mine, other)
		base_gaps.append("%.3f" % base_gap)
		if base_gap < MIN_HUE_GAP:
			near_base = true
	print("  INFO T437 기본 색과의 색상 차 %s: %s%s" % [label, " · ".join(PackedStringArray(base_gaps)), " (둘째 표지 필요)" if near_base else ""])
	print("  INFO T437 색상 차 %s(%s): %s" % [label, opp.style_name, " · ".join(PackedStringArray(gaps))])
	if near_base:
		errs.append("%s: 고유 색이 기본 색과 같은 줄기다(밤길빛은 멀어야 한다)" % label)
	var others: Array[String] = []
	others.append_array(Style.OPPONENT_PATHS)
	others.append(BASTIANO_PATH)
	others.append(ROSANNA_PATH)
	others.append(FERRUCCIO_PATH)
	others.append(MARZIA_PATH)
	for path in others:
		var other_opp := _load_opponent(path)
		for atk: AttackData in other_opp.attacks:
			if atk.signature:
				var other_dist: float = _s._rgb_dist(mine, atk.pose_color)
				print("  INFO T437 고유 색 거리 %s: %.3f" % [other_opp.display_name, other_dist])
				if other_dist < MIN_OWN_DIST:
					errs.append("%s의 고유 색이 %s의 것과 %.3f (%.2f 이상)" % [label, other_opp.display_name, other_dist, MIN_OWN_DIST])
				break


# ================================================================ T491 막는 법 · 도움말의 밀치기 줄

func t491_shove_help() -> String:
	var errs: Array[String] = []
	var weapon := load(WEAPON_PATH) as WeaponData
	var back_key: String = Controls.help_name(&"step_back")
	var fwd_key: String = Controls.help_name(&"step_forward")
	var shove_long: String = DuelHud.HELP_SHOVE % back_key
	var shove_short: String = DuelHud.HELP_SHOVE_SHORT % back_key
	var withdraw_short: String = DuelHud.HELP_WITHDRAW_SHORT % fwd_key
	var dir := DirAccess.open("res://data/opponents")
	if dir == null:
		return "data/opponents를 열 수 없음"
	var files: Array[String] = []
	for file: String in dir.get_files():
		if file.begins_with("opponent_") and file.ends_with(".tres"):
			files.append(file)
	files.sort()
	for file in files:
		var path := "res://data/opponents/" + file
		var opp := load(path) as OpponentData
		if opp == null:
			continue
		var is_ugo := path == UGO_PATH
		var is_vin := path == VINCENZA_PATH
		for tier in opp.tier_count():
			var at := opp.at_tier(tier)
			var label := "%s %d단" % [file, tier + 1]
			# ① has_shove
			if DuelHud.has_shove(at.attacks) != (is_ugo or is_vin):
				_add(errs, "[① %s] has_shove가 %s" % [label, str(not (is_ugo or is_vin))])
			var practice := SelectScript.help_text(at, at.attacks)
			var rows := practice.split("\n")
			if is_ugo:
				# ②
				var shove_at := -1
				var shove_rows := 0
				var withdraw_row := false
				var habit_row := false
				var shove_is_long := false
				var withdraw_is_short := false
				var habit_is_long := false
				for i in rows.size():
					var row: String = rows[i]
					if row == shove_long.trim_prefix(" · ") or row == shove_short:
						shove_at = i
						shove_rows += 1
						shove_is_long = row != shove_short
					if row.begins_with("꺾쇠("):
						withdraw_row = true
						withdraw_is_short = row == withdraw_short
					if row.begins_with("버릇 —"):
						habit_row = true
						habit_is_long = row.length() > "버릇 — ".length() + 12
				if SelectScript.help_lines(practice) > SelectScript.HELP_LINES:
					_add(errs, "[② %s] 연습 막는 법이 %d줄" % [label, SelectScript.help_lines(practice)])
				if shove_rows != 1:
					_add(errs, "[② %s] 밀치기 줄이 %d개" % [label, shove_rows])
				elif shove_at + 1 >= rows.size() or not (rows[shove_at + 1] as String).begins_with("꺾쇠("):
					_add(errs, "[② %s] 밀치기 줄 바로 다음이 빠지기 줄이 아니다" % label)
				if not withdraw_row:
					_add(errs, "[② %s] 빠지기 줄이 없다" % label)
				if not habit_row:
					_add(errs, "[② %s] 버릇 줄이 없다" % label)
				print("  INFO T491 %d단 줄 %d · 밀치기 %s · 빠지기 %s · 버릇 %s" % [tier + 1, SelectScript.help_lines(practice), "긴" if shove_is_long else "짧은", "짧은" if withdraw_is_short else "긴", "긴" if habit_is_long else "짧은"])
			else:
				# ③
				if is_vin:
					_vincenza_help_info(errs, label, tier, practice, shove_long, shove_short)
				elif practice.contains("몸을 숙이면 밀치기다"):
					_add(errs, "[③ %s] 우고 · 빈첸차가 아닌데 밀치기 줄이 있다" % label)
				# 긴 빠지기 줄이 짧은 꼴의 머리를 품으니 줄 전체가 같은 것만 센다.
				for row in rows:
					if row == withdraw_short:
						# 긴 꼴로는 한도를 넘는 상대만 짧은 꼴을 쓴다(결정 2903 — 람베르토).
						var long_row: String = DuelHud.HELP_WITHDRAW.trim_prefix(" · ") % fwd_key
						if SelectScript.help_lines(practice.replace(withdraw_short, long_row)) <= SelectScript.HELP_LINES:
							_add(errs, "[③ %s] 우고가 아닌데 빠지기 줄이 짧은 꼴이다" % label)
			# ④ 결투 도움말
			var duel_text := DuelHud.help_text(at, false, false, weapon)
			if duel_text.contains(shove_long) != (is_ugo or is_vin):
				_add(errs, "[④ %s] 결투 도움말의 밀치기 긴 꼴이 %s" % [label, "없다" if (is_ugo or is_vin) else "있다"])
	# ④ 책의 길과 글 제약
	var ugo := _load_opponent(UGO_PATH)
	for tier in [0, ugo.tier_count() - 1]:
		var routed := HelpBook.routed_items([ugo.at_tier(tier)], weapon)
		var shove_routed := 0
		for entry: Array in routed:
			var item: String = entry[0]
			if entry[1] == &"" and item != "":
				_add(errs, "[④ 책 %d단] 길 없는 항목: %s" % [tier + 1, item.left(20)])
			if item.begins_with("몸을 숙이면 밀치기다"):
				shove_routed += 1
				if entry[1] != &"read":
					_add(errs, "[④ 책 %d단] 밀치기 항목의 길이 %s" % [tier + 1, str(entry[1])])
		if shove_routed != 1:
			_add(errs, "[④ 책 %d단] 밀치기 항목이 %d개" % [tier + 1, shove_routed])
	if DuelHud.HELP_SHOVE.trim_prefix(" · ").contains(" ·"):
		_add(errs, "[④ 글] HELP_SHOVE 몸에 \" ·\"")
	if DuelHud.HELP_SHOVE_SHORT.contains(" ·") or DuelHud.HELP_WITHDRAW_SHORT.contains(" ·"):
		_add(errs, "[④ 글] 짧은 꼴에 \" ·\"")
	for form: String in [DuelHud.HELP_SHOVE, DuelHud.HELP_SHOVE_SHORT, DuelHud.HELP_WITHDRAW_SHORT]:
		if form.count("%") != 1 or form.count("%s") != 1:
			_add(errs, "[④ 글] %% 자리가 하나가 아니다: %s" % form.left(12))
	return _ok(errs)


## 빈첸차(계획 114)는 밀치기와 뛰어들기가 함께 서니 밀치기 줄 하나 · 5줄 안만 단언하고 줄 꼴은 INFO로 센다.
func _vincenza_help_info(errs: Array[String], label: String, tier: int, practice: String, shove_long: String, shove_short: String) -> void:
	var lines: int = SelectScript.help_lines(practice)
	var shove_rows := 0
	var shove_is_long := false
	var habit_kind := "없음"
	for row: String in practice.split("\n"):
		if row == shove_long.trim_prefix(" · ") or row == shove_short:
			shove_rows += 1
			shove_is_long = row != shove_short
		if row.begins_with("버릇 —"):
			habit_kind = "긴" if row.length() > "버릇 — ".length() + 12 else "짧은"
	if lines > SelectScript.HELP_LINES:
		_add(errs, "[③ %s] 빈첸차 연습 막는 법이 %d줄" % [label, lines])
	if shove_rows != 1:
		_add(errs, "[③ %s] 빈첸차 밀치기 줄이 %d개" % [label, shove_rows])
	print("  INFO T491 vincenza t%d 줄 %d · 밀치기 %s · 버릇 %s" % [tier + 1, lines, "긴" if shove_is_long else "짧은", habit_kind])


# ================================================================ T438 길목 지키기의 꼴

func t438_lanes() -> String:
	var errs: Array[String] = []
	var ugo := _load_opponent(UGO_PATH)
	if ugo == null:
		return "opponent_14.tres가 로드되지 않는다"
	var weapon := load(WEAPON_PATH) as WeaponData
	# ① 데이터.
	var lists := _s._tier_lists(ugo)
	for k in lists.size():
		for text in _tier_errors(lists[k], k, ugo, weapon):
			_add(errs, "[① %d단] %s" % [k + 1, text])
	# ③ 어김 단언(사본).
	_check_bent(errs, ugo, weapon)
	# ② 코어로 잰다(1 · 4 · 5단).
	for k in MEASURE_TIERS:
		_measure_tier(errs, ugo, k)
	return _ok(errs)


## 한 단의 고유 공격: 하나이고 뿌리는 밀치기 · 무게 2, 길의 수 · 밀치기 길의 수가 표와 같고 밀치기 길의 방향 · 포즈가 규칙대로다.
func _tier_errors(attacks: Array, tier_index: int, ugo: OpponentData, weapon: WeaponData) -> Array[String]:
	var out: Array[String] = []
	var roots: Array[AttackData] = []
	for atk: AttackData in attacks:
		if atk.signature:
			roots.append(atk)
	if roots.size() != 1:
		out.append("고유 공격이 %d개 (기대 1)" % roots.size())
		return out
	var root := roots[0]
	if not root.shove or int(root.direction) != 1:
		out.append("고유 뿌리가 가운데 밀치기가 아니다")
	if absf(root.weight - ROOT_WEIGHT) > EPS:
		out.append("고유 뿌리의 무게 %.2f (기대 %.2f)" % [root.weight, ROOT_WEIGHT])
	var lanes := _s._routes(root)
	if lanes.size() != WANT_LANES[tier_index]:
		out.append("길 %d개 (기대 %d)" % [lanes.size(), WANT_LANES[tier_index]])
	var shoves := 0
	var stands := 0
	var shove_dirs := {}
	var tell_pose: Resource = null
	var strike_pose: Resource = null
	for lane: AttackData in lanes:
		out.append_array(_lane_errors(lane, ugo, weapon))
		if lane.attack_name == STAND_NAME:
			stands += 1
		if lane.shove:
			shoves += 1
			shove_dirs[int(lane.direction)] = true
			if tell_pose == null:
				tell_pose = lane.tell_pose
				strike_pose = lane.strike_pose
			elif lane.tell_pose != tell_pose or lane.strike_pose != strike_pose:
				out.append("밀치기 길의 포즈가 서로 다른 하위 자원이다")
	if shoves != WANT_SHOVES[tier_index]:
		out.append("밀치기 길 %d개 (기대 %d)" % [shoves, WANT_SHOVES[tier_index]])
	if stands != WANT_STANDS[tier_index]:
		out.append("버텨 서기 길 %d개 (기대 %d)" % [stands, WANT_STANDS[tier_index]])
	if tier_index < 3 and (shove_dirs.size() != 1 or not shove_dirs.has(1)):
		out.append("옆 줄 밀치기가 4단 앞에 있다 (밀치기의 방향 %s)" % str(shove_dirs.keys()))
	if tier_index >= 3 and (shove_dirs.size() != 3):
		out.append("4단부터 가운데 · 왼 · 오른 밀치기가 모두 있어야 한다 (밀치기의 방향 %s)" % str(shove_dirs.keys()))
	return out


## 한 길(뿌리 · 변주)의 꼴. 밀치기 길과 빠지기 길 가운데 하나다.
func _lane_errors(lane: AttackData, opp: OpponentData, weapon: WeaponData) -> Array[String]:
	var out: Array[String] = []
	var strikes := _s._strike_list(lane)
	var where := "방향 %d · 높이 %s · 타격 %d개" % [int(lane.direction), str(lane.heights), strikes.size()]
	var stand := lane.attack_name == STAND_NAME
	if (lane.attack_name != STYLE_NAME and not stand) or not lane.signature:
		out.append("%s: 이름 '%s' · signature %s" % [where, lane.attack_name, lane.signature])
	if absf(lane.tell_time - LANE_TELL) > EPS:
		out.append("%s: 예비 %.2f (기대 %.2f)" % [where, lane.tell_time, LANE_TELL])
	if not lane.pose_color.is_equal_approx(SIG_COLOR):
		out.append("%s: 색 %s (기대 밤길빛)" % [where, str(lane.pose_color)])
	if lane.is_big or lane.sweep or lane.dive or lane.needs_raised_guard or not lane.cover_columns.is_empty() or lane.meet_after > 0.0 or lane.mark_shape != &"":
		out.append("%s: 큰 공격 · 휩쓸기 · 뛰어들기 · 올려 막기 · 송곳 가림 · 맞받음 · 고리의 꼴을 갖는다" % where)
	for s in strikes:
		if s.feint:
			out.append("%s: 헛손질이 있다" % where)
			break
	for s in strikes:
		if s.heights.size() != 1:
			out.append("%s: 높이가 하나가 아닌 타격이 있다 (%s)" % [where, str(s.heights)])
			break
	for s in strikes:
		if int(s.direction) == 2 and s.heights.has(0):
			out.append("%s: 오른 상단 (2,0)이 있다(1971)" % where)
			break
	if lane.shove:
		if strikes.size() != 1:
			out.append("%s: 밀치기 길이 단발이 아니다" % where)
		if lane.withdraw:
			out.append("%s: 밀치기 길에 withdraw가 있다" % where)
		if absf(lane.recovery_time - SHOVE_RECOVERY) > EPS:
			out.append("%s: 밀치기 길의 빈틈 %.2f (기대 %.2f)" % [where, lane.recovery_time, SHOVE_RECOVERY])
		# style_tests.gd _check_habit 377~387의 문턱을 같은 값으로 다시 짠다.
		var spare := lane.tell_time * opp.close_tell_multiplier - weapon.step_time
		if spare < REACTION_FLOOR - EPS:
			out.append("%s: 밀착에서 한 칸 빠질 여유 %.2f초 (하한 %.1f)" % [where, spare, REACTION_FLOOR])
		if lane.recovery_time < MIN_GAP - EPS:
			out.append("%s: 밀치기의 회수 %.2f (하한 %.2f)" % [where, lane.recovery_time, MIN_GAP])
		if lane.pose_color.is_equal_approx(BIG_CUT_COLOR):
			out.append("%s: 밀치기의 색이 큰 공격의 색이다" % where)
		if lane.tell_hint != SHOVE_HINT:
			out.append("%s: 밀치기의 귀띔 '%s'" % [where, lane.tell_hint])
	else:
		if stand and lane.withdraw:
			out.append("%s: 버텨 서기에 withdraw가 있다" % where)
		elif not stand and not lane.withdraw:
			out.append("%s: 밀치기도 빠지기도 아닌 길이다" % where)
		if int(lane.direction) != 0 and int(lane.direction) != 2:
			out.append("%s: 빠지기 길이 옆 줄에서 시작하지 않는다" % where)
		if absf(lane.recovery_time - WITHDRAW_RECOVERY) > EPS:
			out.append("%s: 빠지기 길의 빈틈 %.2f (기대 %.2f)" % [where, lane.recovery_time, WITHDRAW_RECOVERY])
		if lane.tell_hint != "":
			out.append("%s: 빠지기 길에 귀띔이 있다 '%s'" % [where, lane.tell_hint])
		if strikes.size() > 3:
			out.append("%s: 빠지기 길의 타격이 3개를 넘는다" % where)
		for i in range(1, strikes.size()):
			if absf(strikes[i].tell_time - STEP_TELL) > EPS or absf(strikes[i].recovery_time) > EPS:
				out.append("%s: %d번째 걸음의 예비 %.2f · 빈틈 %.2f (기대 %.2f · 0)" % [where, i + 1, strikes[i].tell_time, strikes[i].recovery_time, STEP_TELL])
	return out


## ③ 어김 단언: 로드한 길을 사본으로 비틀어 ①이 잡는지 본다.
func _check_bent(errs: Array[String], ugo: OpponentData, weapon: WeaponData) -> void:
	var lists := _s._tier_lists(ugo)
	var lanes2 := _s._routes(_find_root(lists[1]))
	var lanes4 := _s._routes(_find_root(lists[3]))
	var lanes5 := _s._routes(_find_root(lists[4]))
	var shove_lane: AttackData = null
	var open_lane: AttackData = null
	var side_shove: AttackData = null
	var two_step: AttackData = null
	for lane in lanes2:
		if lane.shove and shove_lane == null:
			shove_lane = lane
		if lane.withdraw and lane.chain.is_empty() and open_lane == null:
			open_lane = lane
	for lane in lanes4:
		if lane.shove and int(lane.direction) != 1 and side_shove == null:
			side_shove = lane
	for lane in lanes5:
		if lane.withdraw and not lane.chain.is_empty() and two_step == null:
			two_step = lane
	if shove_lane == null or open_lane == null or side_shove == null or two_step == null:
		errs.append("[③] 어김 단언의 바탕 길(밀치기 · 빠지기 단발 · 4단의 옆 줄 밀치기 · 5단의 걸음 있는 빠지기)이 없다")
		return
	# 밀치기 길에 걸음을 붙인 사본.
	var stepped := shove_lane.duplicate() as AttackData
	var steps: Array[Resource] = [two_step.chain[0]]
	stepped.chain = steps
	if not _has_text(_lane_errors(stepped, ugo, weapon), "단발이 아니다"):
		errs.append("[③] 밀치기 길에 걸음을 붙인 사본을 ①이 못 잡는다")
	# 밀치기 예비를 0.9로 바꾼 사본(밀착 여유 0.9 × 0.8 − 걸음 시간).
	var quick := shove_lane.duplicate() as AttackData
	quick.tell_time = 0.9
	if not _has_text(_lane_errors(quick, ugo, weapon), "빠질 여유"):
		errs.append("[③] 밀치기 예비를 0.9로 바꾼 사본의 밀착 여유를 ①이 못 잡는다")
	# 빠지기 빈틈을 1.1로 바꾼 사본.
	var short := open_lane.duplicate() as AttackData
	short.recovery_time = 1.1
	if not _has_text(_lane_errors(short, ugo, weapon), "빠지기 길의 빈틈"):
		errs.append("[③] 빠지기 빈틈을 1.1로 바꾼 사본을 ①이 못 잡는다")
	# 2단에 옆 줄 밀치기를 넣은 사본.
	var root2 := _find_root(lists[1]).duplicate() as AttackData
	var variants: Array[Resource] = []
	variants.append_array(root2.variants)
	variants.append(side_shove)
	root2.variants = variants
	if not _has_text(_tier_errors([root2], 1, ugo, weapon), "옆 줄 밀치기"):
		errs.append("[③] 2단에 옆 줄 밀치기를 넣은 사본을 ①이 못 잡는다")
	# 빠지기 길에 (2,0)을 넣은 사본.
	var top := open_lane.duplicate() as AttackData
	top.direction = DuelTypes.Direction.RIGHT
	var top_heights: Array[int] = [0]
	top.heights = top_heights
	if not _has_text(_lane_errors(top, ugo, weapon), "(2,0)"):
		errs.append("[③] 빠지기 길에 (2,0)을 넣은 사본을 ①이 못 잡는다")
	# 5단 빠지기 길에서 withdraw만 지운 사본(이름 그대로 — 이름이 '버텨 서기'일 때만 서야 한다).
	var unbent := two_step.duplicate() as AttackData
	unbent.withdraw = false
	if not _has_text(_lane_errors(unbent, ugo, weapon), "밀치기도 빠지기도 아닌"):
		errs.append("[③] 빠지기 길에서 withdraw만 지운 사본을 ①이 못 잡는다")


# ---------------------------------------------------------------- 봇 판

## 상대 사본 하나로 한 판을 돈다. mover가 참이면 상대가 대기일 때마다 한 걸음 들어가 밀착에 선다.
## stop_tells > 0이면 예비가 그만큼 되었을 때, stop_habit이면 팔 버릇의 예비가 서자 멈춘다.
func _run(opp: OpponentData, cfg: Dictionary, seed_value: int, mover: bool, stop_tells: int, stop_habit: bool, watch_view: bool) -> DuelCore:
	var rng := RandomNumberGenerator.new()
	rng.seed = seed_value
	var weapon := load(WEAPON_PATH) as WeaponData
	var rules := load(RULES_PATH) as DuelRules
	var core := DuelCore.new()
	var none: Array[CommissionCondition] = []
	core.setup(rules, weapon, opp, rng, none, false)
	_core = core
	_tells = 0
	_habit_seen = false
	_watch_view = watch_view
	core.event.connect(_on_event)
	var bot := Bot.new(core, cfg)
	core.step(1)
	while not core.ended and core.time < rules.time_limit + 10.0:
		core.tick(DELTA)
		bot.update()
		if mover:
			_enter_close(core)
		if stop_tells > 0 and _tells >= stop_tells:
			break
		if stop_habit and _habit_seen:
			break
	return core


## 상대가 대기이고 교전이면 막기를 풀고 한 걸음 들어간다(걸음은 READY에서만 나가니 못 나가면 다음 tick에 다시 본다).
func _enter_close(core: DuelCore) -> void:
	if core.brain.state != DuelTypes.OpponentState.IDLE or core.distance != DuelTypes.Distance.ENGAGE:
		return
	if core.player_state == DuelTypes.PlayerState.GUARD:
		core.set_guard(false)
	core.step(1)


func _arm_guard(atk: AttackData, _index: int) -> StringName:
	return &"parry" if atk.withdraw else &"hold"


func _arm_counter(ev: Dictionary) -> Variant:
	if float(ev["recovery"]) > 0.0 and _core.counter_parts() & (1 << DuelTypes.Part.SWORD_ARM):
		return ARM_AIM
	return null


func _on_event(ev: Dictionary) -> void:
	if ev["type"] != DuelRecord.TELL_START:
		return
	_tells += 1
	var atk := ev["attack"] as AttackData
	if ev.get("habit", &"") == &"grazed" and atk != null and atk.attack_name == HABIT_NAME:
		_habit_seen = true
	if _watch_view and not ev.has("habit") and atk != null:
		_check_view(ev, atk)


## (라) 예비 시작에 다 보임: 뽑힌 높이가 길의 높이 목록과 같고, 빠지기 길은 끝 고리에 빠짐 표시가 서고 밀치기 길 · 앞 고리에는 서지 않는다.
func _check_view(ev: Dictionary, lane: AttackData) -> void:
	var strikes := _s._strike_list(lane)
	var picked: Array = ev["heights"]
	if picked.size() != strikes.size():
		_add(_view_errs, "뽑힌 높이 %d개 (타격 %d개)" % [picked.size(), strikes.size()])
		return
	for j in strikes.size():
		if int(picked[j]) != int(strikes[j].heights[0]):
			_add(_view_errs, "예비 시작의 %d번째 높이 %d (길의 높이 %d)" % [j + 1, int(picked[j]), int(strikes[j].heights[0])])
	if strikes.size() >= 2:
		var marks := OpponentView.pattern_marks(_core.brain, _core.time)
		if marks.size() != strikes.size():
			_add(_view_errs, "예비 시작의 고리 %d개 (타격 %d개)" % [marks.size(), strikes.size()])
			return
		for j in marks.size():
			var want := lane.withdraw and j == marks.size() - 1
			var shown: bool = bool(marks[j].get("withdraw", false))
			if shown != want:
				_add(_view_errs, "%d번째 고리의 빠짐 표시 %s (기대 %s)" % [j + 1, shown, want])
	else:
		var ring := OpponentView.ring_withdraw_of(_core.brain)
		if ring != lane.withdraw:
			_add(_view_errs, "단발의 빠짐 표시 %s (기대 %s)" % [ring, lane.withdraw])
	_view_seen += 1
	if lane.withdraw:
		_view_withdraw += 1


## 한 판의 기록을 예비 하나씩의 묶음으로 자른다: 예비 · 길 · 시작의 간격 · 끝 타격(없으면 빈 칸) · 예비와 끝 타격 사이에 SHOVE · DISTANCE가 없었나 · 끝 타격이 걷는 중이었나 · 끝 타격 뒤 첫 DISTANCE.
func _episodes(core: DuelCore) -> Array[Dictionary]:
	var out: Array[Dictionary] = []
	var dist: int = DuelTypes.Distance.FAR
	var walks: Array[Vector2] = []
	var cur: Dictionary = {}
	for ev: Dictionary in core.record.events:
		match ev["type"]:
			DuelRecord.TELL_START:
				if not cur.is_empty():
					out.append(cur)
				cur = {"tell": ev, "lane": ev["attack"], "dist0": dist, "strike": {}, "between_ok": true, "after": {}, "walking": false}
			DuelRecord.STEP_START:
				walks.append(Vector2(float(ev["t"]), float(ev["end_time"])))
			DuelRecord.SHOVE:
				walks.append(Vector2(float(ev["t"]), float(ev["end_time"])))
				if not cur.is_empty() and (cur["strike"] as Dictionary).is_empty():
					cur["between_ok"] = false
			DuelRecord.DISTANCE:
				dist = int(ev["distance"])
				if not cur.is_empty():
					if (cur["strike"] as Dictionary).is_empty():
						cur["between_ok"] = false
					elif (cur["after"] as Dictionary).is_empty():
						cur["after"] = ev
			DuelRecord.STRIKE:
				if not cur.is_empty() and (cur["strike"] as Dictionary).is_empty() and float(ev["next_strike"]) < 0.0:
					cur["strike"] = ev
					cur["walking"] = _walking_at(walks, float(ev["t"]))
	if not cur.is_empty():
		out.append(cur)
	return out


func _walking_at(walks: Array[Vector2], at: float) -> bool:
	for walk in walks:
		if walk.x <= at + 1e-6 and at < walk.y - 1e-6:
			return true
	return false


## 단 하나를 잰다: 밀착 판 둘((가) · (다) 밀착 / (나)) · 교전 판((다) 교전 · (라) · (마)) · 버릇 판((바)), 그리고 (사).
func _measure_tier(errs: Array[String], ugo: OpponentData, tier_index: int) -> void:
	var label := "%d단" % (tier_index + 1)
	var tiered := ugo.at_tier(tier_index)
	var root := _find_root(tiered.attacks)
	if root == null:
		errs.append("[② %s] 고유 뿌리가 없다" % label)
		return
	var lanes := _s._routes(root)
	var drill := tiered.drill(root)
	drill.opening_chance = 1.0
	drill.idle_time_min = 1.0
	drill.idle_time_max = 1.0
	var st := {"ga": 0, "na": 0, "na_open": 0, "na_whiff": 0, "da_close": 0, "da_engage": 0, "dc": 0, "ra": 0, "ra_w": 0, "ba": 0, "filtered": 0}
	_close_runs(errs, label, drill, st, false)
	_close_runs(errs, label, drill, st, true)
	var counts := _engage_runs(errs, label, drill, lanes, st)
	var full := tiered.duplicate() as OpponentData
	full.opening_chance = 1.0
	full.idle_time_min = 1.0
	full.idle_time_max = 1.0
	_habit_runs(full, st)
	# (사) 단마다 (가)~(바)가 한 번 이상 일어났다.
	var need := [
		["ga", "(가) 밀착의 밀치기가 밀어내고 틈 0"],
		["na", "(나) 한 칸 빠져 받은 밀치기"],
		["na_open", "(나) 빠져 받아 열린 틈"],
		["da_close", "(다) 밀착의 빠지기가 교전으로 물러남"],
		["da_engage", "(다) 교전의 빠지기가 멀리로 물러남"],
		["dc", "(다) 교전의 밀치기가 보통 막힘"],
		["ra", "(라) 예비 시작의 표시"],
		["ra_w", "(라) 빠지기 길의 빠짐 표시"],
		["ba", "(바) 팔 세 번 뒤의 발목 베기"],
	]
	for row: Array in need:
		if int(st[row[0]]) < 1:
			errs.append("[② %s 사] %s가 한 번도 없다" % [label, row[1]])
	for i in lanes.size():
		if counts[i] < TELL_FLOOR:
			errs.append("[② %s 마] 길 %d(방향 %d · 높이 %s · 타격 %d개 · 밀치기 %s)가 %d번 (바닥 %d)" % [label, i, int(lanes[i].direction), str(lanes[i].heights), lanes[i].chain.size() + 1, lanes[i].shove, counts[i], TELL_FLOOR])
	print("  INFO T438 %s 밀착 (가) %d · 걸러낸 %d · (나) %d(열림 %d · 헛침 거름 %d) · (다) 밀착 %d · 교전 %d · 교전 밀치기 %d · (라) %d(빠지기 %d) · (바) %d" % [label, st["ga"], st["filtered"], st["na"], st["na_open"], st["na_whiff"], st["da_close"], st["da_engage"], st["dc"], st["ra"], st["ra_w"], st["ba"]])
	print("  INFO T438 %s 길별 예비 수 %s" % [label, str(counts)])


## 밀착 판: stepper가 거짓이면 쥐고 막는 손((가) · (다) 밀착), 참이면 밀착의 밀치기 예비에 S로 한 칸 빠지는 손((나)).
func _close_runs(errs: Array[String], label: String, opp: OpponentData, st: Dictionary, stepper: bool) -> void:
	var cfg: Dictionary = {}
	if stepper:
		cfg["shove_step"] = true
	for seed_value in range(1, CLOSE_SEEDS + 1):
		var core := _run(opp, cfg, seed_value, true, CLOSE_TELLS, false, false)
		for ep: Dictionary in _episodes(core):
			var strike: Dictionary = ep["strike"]
			var lane := ep["lane"] as AttackData
			if strike.is_empty() or int(ep["dist0"]) != DuelTypes.Distance.CLOSE:
				continue
			var tell_t := float(ep["tell"]["t"])
			if stepper:
				if lane.shove:
					_check_stepped(errs, label, ep, tell_t, st)
				continue
			# (가) 거름: ⓐ 예비와 타격 사이에 SHOVE · DISTANCE가 없고 ⓑ 타격 순간 밀착이며 걷는 중이 아니다. 엉킴이 먼저 민 판 · 걷는 중의 판은 센 수만 적는다.
			if not bool(ep["between_ok"]) or bool(ep["walking"]):
				st["filtered"] += 1
				continue
			var after: Dictionary = ep["after"]
			if after.is_empty():
				continue
			var result := int(strike["result"])
			if lane.shove:
				if not strike.get("shove", false) or (result != DuelTypes.StrikeResult.BLOCKED and result != DuelTypes.StrikeResult.PARRIED) or not is_zero_approx(float(strike["recovery"])):
					_add(errs, "[② %s 가] t %.2f 밀착의 밀치기 타격이 막힘 · shove · 회수 0이 아니다 (%s)" % [label, tell_t, str({"result": result, "shove": strike.get("shove"), "recovery": strike["recovery"]})])
				elif after["by"] != "shove" or int(after["distance"]) != DuelTypes.Distance.ENGAGE:
					_add(errs, "[② %s 가] t %.2f 밀치기 뒤의 DISTANCE가 shove · 교전이 아니다 (%s)" % [label, tell_t, str(after)])
				else:
					st["ga"] += 1
			elif lane.withdraw and result != DuelTypes.StrikeResult.HIT:
				if after["by"] != "withdraw" or int(after["distance"]) != DuelTypes.Distance.ENGAGE:
					_add(errs, "[② %s 다] t %.2f 밀착의 빠지기 뒤의 DISTANCE가 withdraw · 교전이 아니다 (%s)" % [label, tell_t, str(after)])
				else:
					st["da_close"] += 1


## (나) 밀착에서 시작한 밀치기 길을 한 칸 빠져 받았다: shove 열쇠가 없고 막힘 · 패리, 안 열린 막기가 아니면 회수가 1.0(패리면 덤을 더한 값). 다리 덤이 붙은 타격은 회수 견줌에서 뺀다.
func _check_stepped(errs: Array[String], label: String, ep: Dictionary, tell_t: float, st: Dictionary) -> void:
	var strike: Dictionary = ep["strike"]
	var result := int(strike["result"])
	var recovery := float(strike["recovery"])
	# 빠지는 걸음이 손 밖까지 가 헛친 표본은 봇의 걸음 탓이라 (가)의 거름처럼 세고 뺀다(계획 086 V2).
	if result == DuelTypes.StrikeResult.WHIFF and not strike.has("shove"):
		st["na_whiff"] += 1
		return
	if strike.has("shove") or (result != DuelTypes.StrikeResult.BLOCKED and result != DuelTypes.StrikeResult.PARRIED):
		_add(errs, "[② %s 나] t %.2f 한 칸 빠졌는데 타격이 shove 없는 막힘이 아니다 (%s)" % [label, tell_t, str({"result": result, "shove": strike.get("shove"), "recovery": recovery})])
		return
	st["na"] += 1
	if strike.has("leg_bonus") or bool(strike["closed"]):
		return
	var open_ok := absf(recovery - SHOVE_RECOVERY) <= TIME_TOL if result == DuelTypes.StrikeResult.BLOCKED else recovery >= SHOVE_RECOVERY - TIME_TOL
	if not open_ok:
		_add(errs, "[② %s 나] t %.2f 빠져 받은 타격의 회수 %.2f (기대 %.2f)" % [label, tell_t, recovery, SHOVE_RECOVERY])
		return
	st["na_open"] += 1


## 교전 판: (다) 교전의 빠지기는 멀리로 물러나고 밀치기는 보통 막힘 · (라) 표시 · (마) 고른 뽑힘. 길별 수를 돌려준다.
func _engage_runs(errs: Array[String], label: String, opp: OpponentData, lanes: Array[AttackData], st: Dictionary) -> Array[int]:
	var counts: Array[int] = []
	for i in lanes.size():
		counts.append(0)
	var seen := 0
	for seed_value in range(1, TELL_SEEDS + 1):
		if seen >= TELL_COUNT:
			break
		_view_errs = []
		_view_seen = 0
		_view_withdraw = 0
		var core := _run(opp, {}, seed_value, false, TELL_COUNT - seen + 1, false, true)
		for ep: Dictionary in _episodes(core):
			var lane := ep["lane"] as AttackData
			if seen < TELL_COUNT:
				var index := lanes.find(lane)
				if index < 0:
					_add(errs, "[② %s 마] 뽑힌 길이 이 단의 길 목록에 없다 (방향 %d · 높이 %s)" % [label, int(lane.direction), str(lane.heights)])
				else:
					counts[index] += 1
					seen += 1
			_check_engaged(errs, label, ep, st)
		for text in _view_errs:
			_add(errs, "[② %s 라] %s" % [label, text])
		st["ra"] += _view_seen
		st["ra_w"] += _view_withdraw
	if seen < TELL_COUNT:
		errs.append("[② %s] 고유 예비가 %d번뿐이다 (기대 %d)" % [label, seen, TELL_COUNT])
	return counts


func _check_engaged(errs: Array[String], label: String, ep: Dictionary, st: Dictionary) -> void:
	var strike: Dictionary = ep["strike"]
	if strike.is_empty() or int(ep["dist0"]) != DuelTypes.Distance.ENGAGE or not bool(ep["between_ok"]) or bool(ep["walking"]):
		return
	var lane := ep["lane"] as AttackData
	var tell_t := float(ep["tell"]["t"])
	var result := int(strike["result"])
	if lane.shove:
		var recovery := float(strike["recovery"])
		if strike.has("shove") or result != DuelTypes.StrikeResult.BLOCKED or absf(recovery - SHOVE_RECOVERY) > TIME_TOL:
			_add(errs, "[② %s 다] t %.2f 교전의 밀치기가 shove 없는 보통 막힘(회수 1.0)이 아니다 (%s)" % [label, tell_t, str({"result": result, "shove": strike.get("shove"), "recovery": recovery})])
		else:
			st["dc"] += 1
	elif lane.withdraw and result != DuelTypes.StrikeResult.HIT:
		var after: Dictionary = ep["after"]
		if after.is_empty():
			return
		if after["by"] != "withdraw" or int(after["distance"]) != DuelTypes.Distance.FAR:
			_add(errs, "[② %s 다] t %.2f 교전의 빠지기 뒤의 DISTANCE가 withdraw · 멀리가 아니다 (%s)" % [label, tell_t, str(after)])
		else:
			st["da_engage"] += 1


## (바) 전체 상대 + 칼 든 팔(왼쪽 가운데 칸)로 받아치는 교전 봇: 팔을 세 번 스친 뒤 "발목 베기"의 예비(habit 열쇠)가 한 번 선다.
func _habit_runs(full: OpponentData, st: Dictionary) -> void:
	for seed_value in range(1, HABIT_SEEDS + 1):
		if int(st["ba"]) > 0:
			break
		var cfg: Dictionary = {"guard_fn": _arm_guard, "counter_fn": _arm_counter}
		_run(full, cfg, seed_value, false, 0, true, false)
		if _habit_seen:
			st["ba"] += 1


# ================================================================ T439 그림 데이터

const UGO_ART_DIR := "res://assets/art/opponents/ugo/"
const UGO_ART_SIZES := {
	"head": Vector2i(158, 197), "head_oops": Vector2i(158, 197), "head_dizzy": Vector2i(158, 197), "hat": Vector2i(222, 130),
	"feather": Vector2i(165, 74), "torso": Vector2i(294, 530), "legs": Vector2i(354, 444), "arm": Vector2i(90, 332),
	"hand": Vector2i(86, 77), "sword": Vector2i(147, 455), "arm_up_sword": Vector2i(159, 556), "arm_up": Vector2i(109, 303),
	"arm_up_fist": Vector2i(157, 104), "arm_thrust": Vector2i(167, 154), "arm_thrust_fist": Vector2i(167, 228),
	"arm_thrust_sword": Vector2i(277, 278), "arm_thrust_blade": Vector2i(67, 51), "arm_aim": Vector2i(143, 214),
	"arm_aim_fist": Vector2i(143, 188), "arm_aim_sword": Vector2i(193, 189), "arm_aim_blade": Vector2i(115, 121),
}
const UGO_MIN_NECK_Y := -210.0
const UGO_MAX_NECK_Y := -198.0
const UGO_MIN_BARE_TOP := 300.0
const UGO_MAX_BARE_TOP := 312.0
const UGO_MIN_HEAD_MID := 252.0
const UGO_MAX_HAT_TOP := 355.0
const UGO_MIN_FOOT := 208.0
const UGO_MAX_FOOT := 220.0
const UGO_MIN_HEIGHT := 518.5
const UGO_MAX_HEIGHT := 521.5
const UGO_MIN_SMALLER := 3
const UGO_MIN_LARGER := 9
const UGO_MIN_LEGS_JOINT_Y := 12.0
## 망토가 칼 없는 쪽에만 있다(판 S2의 잰 반폭 차 25.5 − 10).
const UGO_CLOAK_ASYM_MIN := 15.5
## 망토가 바스티아노처럼 길지 않다(S2의 잰 몸통 아래 +74.4 + 5, 상한 +88).
const UGO_TORSO_BOTTOM_MAX := 79.4
## 벌린 다리(S2의 잰 두 다리 바깥 폭 183.9 − 16).
const UGO_LEGS_WIDTH_MIN := 167.9
const UGO_SWORD_AT := Vector2(0, 19)
## swing_motion_tests.gd의 TIP_NEAR(T221)와 같은 값.
const UGO_TIP_NEAR := 6.0
const UGO_LEAN_MIN := 8.0
const UGO_LEAN_MAX := 10.4
const UGO_LEAN_GAP_MIN := 10.0


func t439_ugo_art() -> String:
	var errs: Array[String] = []
	var bartolo := _load_opponent(BARTOLO_PATH)
	var ugo := _load_opponent(UGO_PATH)
	if ugo == null or ugo.art == null or bartolo == null or bartolo.art == null:
		return "opponent_14.tres나 그 그림이 없음"
	var art: OpponentArt = ugo.art
	if art.resource_path != UGO_ART_PATH:
		errs.append("그림 데이터 %s (기대 %s)" % [art.resource_path, UGO_ART_PATH])
	if art == bartolo.art or art.resource_path == BARTOLO_ART_PATH:
		errs.append("바르톨로의 그림을 빌려 쓴다")
	_ugo_check_files(errs, art, bartolo.art)
	_ugo_check_arms(errs, art, bartolo.art, ugo)
	_ugo_check_body(errs, art, bartolo.art)
	_ugo_check_shove(errs, ugo)
	return _ok(errs)


func _ugo_check_files(errs: Array[String], art: OpponentArt, bartolo_art: OpponentArt) -> void:
	for part_name: String in Fourth.ART_PARTS:
		var part := art.get(part_name) as PartArt
		if part == null or part.texture == null or not part.texture.resource_path.begins_with(UGO_ART_DIR):
			errs.append("그림 %s: 없거나 우고의 폴더가 아님" % part_name)
		elif part.units_per_px.x <= 0.0 or part.units_per_px.y <= 0.0:
			errs.append("그림 %s: units_per_px %s" % [part_name, part.units_per_px])
	for file: String in UGO_ART_SIZES:
		var tex := load(UGO_ART_DIR + file + ".png") as Texture2D
		if tex == null or Vector2i(tex.get_size()) != UGO_ART_SIZES[file]:
			errs.append("%s.png의 크기 %s (기대 %s)" % [file, Vector2i(tex.get_size()) if tex != null else Vector2i.ZERO, UGO_ART_SIZES[file]])
	if art.arm_arts.size() != bartolo_art.arm_arts.size():
		errs.append("따로 그린 팔 %d개 (바르톨로 %d개)" % [art.arm_arts.size(), bartolo_art.arm_arts.size()])


func _ugo_check_arms(errs: Array[String], art: OpponentArt, bartolo_art: OpponentArt, ugo: OpponentData) -> void:
	_ugo_check_tip(errs, "칼", art.sword)
	if not art.sword_at.is_equal_approx(UGO_SWORD_AT):
		errs.append("sword_at %s (기대 %s — 결정 286)" % [art.sword_at, UGO_SWORD_AT])
	for i in mini(art.arm_arts.size(), bartolo_art.arm_arts.size()):
		var mine: ArmArt = art.arm_arts[i]
		var his: ArmArt = bartolo_art.arm_arts[i]
		if mine.key != his.key or not is_equal_approx(mine.rotation_deg, his.rotation_deg) or mine.layers.size() != his.layers.size():
			errs.append("팔 %s: 키·회전·층 수가 바르톨로(%s)와 다름" % [mine.key, his.key])
			continue
		for k in mine.layers.size():
			var layer: ArmLayer = mine.layers[k]
			if layer.part != his.layers[k].part or layer.texture == null or not layer.texture.resource_path.begins_with(UGO_ART_DIR):
				errs.append("팔 %s 층 %d: part·그림이 어긋남" % [mine.key, k])
			elif (layer.part == 4) != (layer.outline.size() >= 6):
				errs.append("팔 %s 층 %d: 주먹의 윤곽선이 없거나 주먹이 아닌데 있음" % [mine.key, k])
			else:
				_ugo_outline_inside(errs, "팔 %s 층 %d" % [mine.key, k], layer.outline, layer.texture)
		# 칼끝이 있는 층: 들어올린 팔은 칼 층(첫째), 찌르기 · 조준은 날 층(끝)이다.
		var tip_layer: ArmLayer = mine.layers[0] if mine.key == &"armUp" else mine.layers[mine.layers.size() - 1]
		_ugo_check_tip(errs, "팔 %s" % mine.key, tip_layer)
	if art.hand == null or art.hand.outline.size() < 6:
		errs.append("손의 윤곽선이 없음")
	else:
		_ugo_outline_inside(errs, "손", art.hand.outline, art.hand.texture)
	var have: Array[StringName] = [&"Arm"]
	for arm_art in art.arm_arts:
		have.append(arm_art.key)
	var poses: Array[PoseData] = [ugo.idle_pose, ugo.stagger_pose, ugo.complacent_pose]
	var all_attacks: Array[AttackData] = []
	_ugo_gather(ugo.attacks, all_attacks)
	for tier in ugo.tiers:
		_ugo_gather(tier.attacks, all_attacks)
	for habit in ugo.habits:
		if habit.response != null:
			_ugo_gather([habit.response], all_attacks)
	for atk in all_attacks:
		poses.append(atk.tell_pose)
		poses.append(atk.strike_pose)
	for pose in poses:
		if pose != null and not have.has(pose.arm_art):
			errs.append("포즈의 팔 그림 열쇠 %s가 그의 그림에 없음" % pose.arm_art)


## T221의 법: tip이 비지 않고, 불투명 화소이고, 관절에서 가장 먼 불투명 화소의 TIP_NEAR 안이다.
func _ugo_check_tip(errs: Array[String], label: String, part: PartArt) -> void:
	if part == null or part.texture == null or part.tip.x < 0.0 or part.tip.y < 0.0:
		errs.append("%s: tip이 비었다" % label)
		return
	var img := Image.load_from_file(ProjectSettings.globalize_path(part.texture.resource_path))
	if img == null:
		errs.append("%s: 원본 PNG를 읽지 못했다" % label)
		return
	img.convert(Image.FORMAT_RGBA8)
	var w := img.get_width()
	var data := img.get_data()
	var px := Vector2i(int(part.tip.x), int(part.tip.y))
	if px.x >= w or px.y >= img.get_height() or data[(px.y * w + px.x) * 4 + 3] < 128:
		errs.append("%s: tip %s이 불투명 화소가 아니다" % [label, str(part.tip)])
		return
	var best := -1.0
	var far := Vector2.ZERO
	for y in img.get_height():
		for x in w:
			if data[(y * w + x) * 4 + 3] >= 128:
				var at := Vector2(x + 0.5, y + 0.5)
				var d := at.distance_squared_to(part.joint)
				if d > best:
					best = d
					far = at
	if part.tip.distance_to(far) > UGO_TIP_NEAR:
		errs.append("%s: tip %s이 가장 먼 화소 %s에서 %.1f화소" % [label, str(part.tip), str(far), part.tip.distance_to(far)])


func _ugo_gather(list: Array, out: Array[AttackData]) -> void:
	for item in list:
		var atk := item as AttackData
		if atk == null:
			continue
		out.append(atk)
		_ugo_gather(atk.chain, out)
		_ugo_gather(atk.variants, out)


func _ugo_outline_inside(errs: Array[String], label: String, outline: PackedVector2Array, tex: Texture2D) -> void:
	if tex == null:
		return
	var size := Vector2(tex.get_size())
	for p in outline:
		if p.x < 0.0 or p.y < 0.0 or p.x > size.x or p.y > size.y:
			errs.append("%s: 윤곽선의 점 %s가 그림 %s 밖" % [label, p, size])
			return


## 몸통 그림 상자(텍스처 크기 × units_per_px와 관절 자리)의 칼 없는 쪽 반폭 − 칼 쪽 반폭. 칼은 shoulder.x < 0 쪽이다.
func _ugo_cloak_asym(art: OpponentArt) -> float:
	var upp: float = art.torso.units_per_px.x
	var left: float = art.torso.joint.x * upp
	var right: float = (float(art.torso.texture.get_width()) - art.torso.joint.x) * upp
	return right - left if art.shoulder.x < 0.0 else left - right


func _ugo_torso_bottom(art: OpponentArt) -> float:
	return (float(art.torso.texture.get_height()) - art.torso.joint.y) * art.torso.units_per_px.y


func _ugo_check_body(errs: Array[String], art: OpponentArt, bartolo_art: OpponentArt) -> void:
	if art.neck.y < UGO_MIN_NECK_Y or art.neck.y > UGO_MAX_NECK_Y:
		errs.append("neck.y %.1f (기대 %.0f~%.0f)" % [art.neck.y, UGO_MIN_NECK_Y, UGO_MAX_NECK_Y])
	if art.legs == null or art.legs.texture == null or art.torso == null or art.torso.texture == null or art.hat == null or art.head == null:
		errs.append("다리·몸통·모자·머리 그림 가운데 빈 것이 있다")
		return
	var hat_top: float = _f._hat_top(art)
	var hat_limit: float = minf(_f._hat_top(bartolo_art), UGO_MAX_HAT_TOP)
	var foot: float = _f._foot_tip(art)
	var joint_y: float = art.legs.joint.y * art.legs.units_per_px.y
	var legs_width: float = float(art.legs.texture.get_width()) * art.legs.units_per_px.x
	var asym: float = _ugo_cloak_asym(art)
	var torso_bottom: float = _ugo_torso_bottom(art)
	if hat_top > hat_limit + 0.01:
		errs.append("모자 쓴 꼭대기 %.2f (바르톨로의 값 %.2f와 %.0f 이하여야 한다)" % [hat_top, _f._hat_top(bartolo_art), UGO_MAX_HAT_TOP])
	for head_part: PartArt in [art.head, art.head_oops, art.head_dizzy]:
		if head_part == null:
			errs.append("머리 셋 가운데 빈 것이 있다")
			continue
		var top: float = _f._bare_top(art, head_part)
		var mid: float = top - head_part.joint.y * head_part.units_per_px.y / 2.0
		if top < UGO_MIN_BARE_TOP - 0.01 or top > UGO_MAX_BARE_TOP + 0.01:
			errs.append("모자 없는 꼭대기 %.2f (기대 %.0f~%.0f)" % [top, UGO_MIN_BARE_TOP, UGO_MAX_BARE_TOP])
		if mid < UGO_MIN_HEAD_MID - 0.01:
			errs.append("머리 가운데의 자 %.2f (%.0f 이상이어야 한다)" % [mid, UGO_MIN_HEAD_MID])
	if foot < UGO_MIN_FOOT - 0.01 or foot > UGO_MAX_FOOT + 0.01:
		errs.append("발끝 %.2f (기대 %.0f~%.0f)" % [foot, UGO_MIN_FOOT, UGO_MAX_FOOT])
	if joint_y < UGO_MIN_LEGS_JOINT_Y:
		errs.append("다리 관절의 높이 %.2f (%.0f 이상이어야 윗선이 옷자락 뒤에 숨는다)" % [joint_y, UGO_MIN_LEGS_JOINT_Y])
	if asym < UGO_CLOAK_ASYM_MIN - 0.01:
		errs.append("몸통 상자의 반폭 차(칼 없는 쪽 − 칼 쪽) %.2f (%.1f 이상 — 망토)" % [asym, UGO_CLOAK_ASYM_MIN])
	if torso_bottom > UGO_TORSO_BOTTOM_MAX + 0.01:
		errs.append("몸통 상자의 아래 변 %.2f (%.1f 이하여야 한다 — 망토가 길지 않다)" % [torso_bottom, UGO_TORSO_BOTTOM_MAX])
	if legs_width < UGO_LEGS_WIDTH_MIN - 0.01:
		errs.append("다리 그림의 폭 %.2f (%.1f 이상 — 벌린 다리)" % [legs_width, UGO_LEGS_WIDTH_MIN])
	# 키 = 모자 없는 꼭대기 + 발끝. 사람(조준 표가 빈 상대)의 차례에서 같은 그림은 한 번만 센다.
	var mine: float = _f._bare_top(art, art.head) + foot
	var smaller := 0
	var larger := 0
	var counted_arts := {}
	for file in DirAccess.get_files_at("res://data/opponents"):
		if not (file.begins_with("opponent_") and file.ends_with(".tres")):
			continue
		var opp := load("res://data/opponents/" + file) as OpponentData
		if opp == null or opp.art == null or opp.art == art or opp.art.head == null or opp.art.legs == null or opp.art.torso == null:
			continue
		if not opp.aim_table.is_empty():
			continue
		var height: float = _f._bare_top(opp.art, opp.art.head) + _f._foot_tip(opp.art)
		if counted_arts.has(opp.art.resource_path):
			continue
		counted_arts[opp.art.resource_path] = true
		if height < mine:
			smaller += 1
		elif height > mine:
			larger += 1
		# 다른 상대의 같은 값은 INFO로만 적는다.
		print("INFO T439: %s 키 %.1f" % [file.get_basename(), height])
	print("INFO T439: 우고 키 %.1f (작은 사람 %d · 큰 사람 %d) · 모자 쓴 꼭대기 %.1f · 발끝 %.1f · 다리 관절 %.1f · 다리 폭 %.1f · 망토 반폭 차 %.1f · 몸통 아래 %.1f" % [mine, smaller, larger, hat_top, foot, joint_y, legs_width, asym, torso_bottom])
	if mine < UGO_MIN_HEIGHT - 0.01 or mine > UGO_MAX_HEIGHT + 0.01:
		errs.append("키 %.2f (기대 %.1f~%.1f)" % [mine, UGO_MIN_HEIGHT, UGO_MAX_HEIGHT])
	if smaller < UGO_MIN_SMALLER:
		errs.append("키 %.2f보다 작은 사람 %d명 (%d명 이상이어야 한다)" % [mine, smaller, UGO_MIN_SMALLER])
	if larger < UGO_MIN_LARGER:
		errs.append("키 %.2f보다 큰 사람 %d명 (%d명 이상이어야 한다)" % [mine, larger, UGO_MIN_LARGER])


## ⑤ 숙인 포즈: 밀치기 예비 · 타격의 lean이 8~10.4이고 예비의 lean이 찌르기 예비보다 10 이상 크다(2479 ⓐ · ⓓ).
func _ugo_check_shove(errs: Array[String], ugo: OpponentData) -> void:
	var root := _find_root(ugo.attacks)
	var shove: AttackData = null
	if root != null:
		for lane in _s._routes(root):
			if lane.shove:
				shove = lane
				break
	var thrust: AttackData = null
	for atk: AttackData in ugo.attacks:
		if atk.attack_name == "찌르기" and not atk.signature:
			thrust = atk
			break
	if shove == null or shove.tell_pose == null or shove.strike_pose == null or thrust == null or thrust.tell_pose == null:
		errs.append("숙인 포즈를 찾지 못했다(밀치기 길 · 찌르기 예비)")
		return
	for entry: Array in [["예비", shove.tell_pose], ["타격", shove.strike_pose]]:
		var lean: float = (entry[1] as PoseData).lean_deg
		if lean < UGO_LEAN_MIN - 0.01 or lean > UGO_LEAN_MAX + 0.01:
			errs.append("밀치기 %s 포즈의 lean_deg %.1f (기대 %.0f~%.1f)" % [entry[0], lean, UGO_LEAN_MIN, UGO_LEAN_MAX])
	var gap: float = shove.tell_pose.lean_deg - thrust.tell_pose.lean_deg
	if gap < UGO_LEAN_GAP_MIN - 0.01:
		errs.append("밀치기 예비와 찌르기 예비의 lean 차 %.1f (%.0f 이상)" % [gap, UGO_LEAN_GAP_MIN])
	# ⑥ 다른 상대의 같은 값은 INFO로만.
	print("INFO T439: 밀치기 예비 lean %.1f · 타격 lean %.1f · 찌르기 예비 lean %.1f" % [shove.tell_pose.lean_deg, shove.strike_pose.lean_deg, thrust.tell_pose.lean_deg])
