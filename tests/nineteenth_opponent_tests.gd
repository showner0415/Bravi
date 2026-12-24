extends RefCounted
## T484 · T485: 열아홉째 상대 젬마(계획 202, 결정 3240~3252). 데이터의 틀 · 곧은 칼의 꼴.
## 몸은 세라피나의 것을 빌린다(202b가 제 몸으로 바꾼다). 로드한 자원은 고치지 않는다(사본만).
## 봇 판의 도우미(_run · _episodes)는 열여덟째의 것을 그대로 쓴다. 봇 단계 · 연습 화면 장은 이 파일 밖이다(C2).

const Fourth := preload("res://tests/fourth_opponent_tests.gd")
const Style := preload("res://tests/style_tests.gd")
const Tenth := preload("res://tests/tenth_opponent_tests.gd")
const Thirteenth := preload("res://tests/thirteenth_opponent_tests.gd")
const Borrowed := preload("res://tests/borrowed_hands.gd")
const HabitT := preload("res://tests/habit_tests.gd")
const Stage6 := preload("res://tests/stage6_tests.gd")
const Sixteenth := preload("res://tests/sixteenth_opponent_tests.gd")
const Eighteenth := preload("res://tests/eighteenth_opponent_tests.gd")

const GEMMA_PATH := "res://data/opponents/opponent_19.tres"
const VINCENZA_PATH := "res://data/opponents/opponent_18.tres"
const LAMBERTO_PATH := "res://data/opponents/opponent_17.tres"
const DIAMANTE_PATH := "res://data/opponents/opponent_16.tres"
const ZANOBI_PATH := "res://data/opponents/opponent_15.tres"
const BARTOLO_PATH := "res://data/opponents/opponent_01.tres"
const UGO_PATH := "res://data/opponents/opponent_14.tres"
const BASTIANO_PATH := "res://data/opponents/opponent_10.tres"
const ROSANNA_PATH := "res://data/opponents/opponent_11.tres"
const FERRUCCIO_PATH := "res://data/opponents/opponent_12.tres"
const MARZIA_PATH := "res://data/opponents/opponent_13.tres"
const SERAFINA_ART_PATH := "res://data/opponents/serafina_art.tres"
const WEAPON_PATH := "res://data/weapons/rapier.tres"
const STYLE_NAME := "곧은 칼"
## 고유 색(결정 3242): 바랜 풀빛.
const SIG_COLOR := Color(0.8, 0.9, 0.55, 1.0)
const FROM_DAYS: Array[int] = [276, 302, 328, 354]
## 단마다의 공격 이름(결정 3243 · 3244). 순서는 상관없다. 찌르고 베기는 어느 단에도 없다.
const TIER_NAMES := [
	["찌르기", "왼쪽 베기", "오른쪽 베기", "큰 베기", "곧은 칼"],
	["찌르기", "왼쪽 베기", "오른쪽 베기", "큰 베기", "곧은 칼"],
	["찌르기", "왼쪽 베기", "오른쪽 베기", "큰 베기", "곧은 칼", "겹찌르기"],
	["찌르기", "왼쪽 베기", "오른쪽 베기", "큰 베기", "곧은 칼", "겹찌르기"],
	["찌르기", "왼쪽 베기", "오른쪽 베기", "큰 베기", "곧은 칼", "겹찌르기"],
]
## 1단 고유 길의 줄(style_tests.gd `_row`의 꼴 — 3242 표의 g1_root · g_q1 · g_p1 · g_p02). 사다리가 값을 바꾸면 이 줄도 바꾼다.
const FIRST_ROWS := [
	"곧은 칼 d1 t1.80 r1.40 b0 h[0] > d1 t0.80 h[1]",
	"곧은 칼 d1 t1.80 r1.40 b0 h[1] > d1 t0.80 h[2]",
	"곧은 칼 d1 t1.80 r0.00 b0 h[1]",
	"곧은 칼 d0 t1.80 r0.00 b0 h[2] > d1 t0.80 h[2]",
]
## 단마다의 길(`_shape`의 꼴: 세운 칼 Q · 내민 칼 P, 타격마다 방향 · 높이, 끝 빈틈). 3242 표.
const WANT_SHAPES := [
	["Q d1 h[0] > d1 h[1] r1.40", "Q d1 h[1] > d1 h[2] r1.40", "P d1 h[1] r0.00", "P d0 h[2] > d1 h[2] r0.00"],
	["Q d1 h[0] > d1 h[1] r1.40", "Q d1 h[1] > d1 h[2] r1.40", "Q d2 h[1] > d2 h[2] r1.40", "P d1 h[1] r0.00", "P d0 h[2] r0.00", "P d1 h[1] > d0 h[1] r0.00", "P d0 h[2] > d1 h[2] r0.00"],
	["Q d1 h[0] > d1 h[1] r1.40", "Q d1 h[1] > d1 h[2] r1.40", "Q d2 h[1] > d2 h[2] r1.40", "P d1 h[1] r0.00", "P d0 h[2] r0.00", "P d1 h[1] > d0 h[1] r0.00", "P d0 h[2] > d1 h[2] r0.00"],
	["Q d1 h[0] > d1 h[1] r1.40", "Q d1 h[1] > d1 h[2] r1.40", "Q d2 h[1] > d2 h[2] r1.40", "P d1 h[1, 2] r0.00", "P d0 h[1, 2] r0.00", "P d1 h[1] > d0 h[1, 2] r0.00", "P d0 h[2] > d1 h[1, 2] r0.00"],
	["Q d1 h[0] > d1 h[1] r1.40", "Q d1 h[1] > d1 h[2] r1.40", "Q d2 h[1] > d2 h[2] r1.40", "P d1 h[1, 2] r0.00", "P d0 h[1, 2] r0.00", "P d1 h[1] > d0 h[1, 2] > d2 h[2] r0.00", "P d0 h[2] > d1 h[1, 2] > d2 h[1] r0.00"],
]
## 고유 색의 문턱 — tests/style_tests.gd t114_style_colors 덩어리 안에만 있어 같은 값으로 옮겼다(eighteenth_opponent_tests.gd와 같다).
const MIN_STATE_DIST := 0.35
const MIN_HUE_GAP := 0.06
const MIN_OWN_DIST := 0.25
## 결정 3242: 예비 · 걸음 · 세운 칼의 빈틈 · 내민 칼의 빈틈 · 받아넘긴 내민 칼의 빈틈(v2.2 — 데이터의 parried_recovery_bonus) · 뿌리의 무게 · 밀착의 예비 배율.
const LANE_TELL := 1.8
const STEP_TELL := 0.8
const Q_RECOVERY := 1.4
const P_RECOVERY := 0.0
const P_PARRIED_RECOVERY := 0.85
const ROOT_WEIGHT := 3.0
const CLOSE_MULT := 0.8
const P_HINT := "받아넘겨라"
## 단마다 길의 수 · Q의 수 · P 사슬의 수.
const WANT_LANES: Array[int] = [4, 7, 7, 7, 7]
const WANT_QS: Array[int] = [2, 3, 3, 3, 3]
const WANT_CHAINS: Array[int] = [1, 2, 2, 2, 2]
## 결정 3245: 버릇 "끝 청하기".
const HABIT_NAME := "끝 청하기"
const HABIT_HINT := "끝을 청한다"
const HABIT_DESCRIPTION := "붙어서 두 번 버티면 끝을 청한다 — 오른 허리에서 가운데 위로 곧게 두 번, 피하지 말고 막아라"
const HABIT_TELL := 1.8
const HABIT_STEP := 0.8
const HABIT_RECOVERY := 1.2
const HABIT_COUNT := 2
const HABIT_BOW_GAP := 15.0
const EPS := 1e-4
## 코어의 t가 1/60초 단위라 T164와 같은 폭.
const TIME_TOL := 0.04
## T485 ②: 고유 예비 수 · 길마다의 바닥 · 시드 수 · 받아넘기는 판의 시드 수 · 셈 판의 시드 수와 버릇 수. 1 · 4 · 5단.
const TELL_COUNT := 80
const TELL_FLOOR := 3
const TELL_SEEDS := 12
const PARRY_SEEDS := 8
const PARRY_TELLS := 40
const COUNT_SEEDS := 6
const COUNT_HABITS := 3
const MEASURE_TIERS: Array[int] = [0, 3, 4]
const MAX_ERRS := 60

var _tree: SceneTree
var _f: Fourth = Fourth.new()
var _s: Style = Style.new()
var _ten: Tenth = Tenth.new()
var _th: Thirteenth = Thirteenth.new()
var _habit_t: HabitT = HabitT.new()
## 예비 시작의 높이 확인(`_check_tell_heights`)은 열여섯째의 것, 봇 판의 `_run` · `_episodes`는 열여덟째의 것을 그대로 쓴다.
var _x: Sixteenth = Sixteenth.new()
var _e: Eighteenth = Eighteenth.new()


func list(tree: SceneTree) -> Array:
	_tree = tree
	return [
		{"id": "T484", "name": "열아홉째 상대: 이름 · 갈래 · 빌린 몸 · 판정 값이 바르톨로와 같다 · 단 다섯 · 큰 베기는 가방 한 장 · 버릇 하나 · T113 · T114", "fn": t484_nineteenth_opponent},
		{"id": "T485", "name": "곧은 칼의 꼴: 예비 1.8 · 걸음 0.8 · 세운 칼은 세로 두 점 휩쓸기 · 내민 칼은 빈틈 0 · 단마다의 길 · 예비 시작에 다 보임 · 쥔 내민 칼은 안 열림 · 받아넘긴 내민 칼은 열림 · 쥐고 끈 세운 칼은 크게 열림 · 다시 누른 세운 칼은 뚫림 · 붙어 둘이면 끝 청하기 · 받아낸 끝 청하기는 열림", "fn": t485_straight_blade},
	]


func cleanup() -> void:
	_tree = null
	_x.cleanup()
	_e.cleanup()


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


# ================================================================ T484 데이터

func t484_nineteenth_opponent() -> String:
	var errs: Array[String] = []
	var bartolo := _load_opponent(BARTOLO_PATH)
	var gem := _load_opponent(GEMMA_PATH)
	if gem == null or bartolo == null:
		return "opponent_19.tres나 opponent_01.tres가 로드되지 않는다"
	# ① 이름 · 갈래 · 빌린 몸(202b가 제 몸으로 바꾼다).
	if gem.display_name != "젬마" or gem.style_name != STYLE_NAME:
		errs.append("이름 '%s' · 갈래 '%s'" % [gem.display_name, gem.style_name])
	if gem.art == null or gem.art.resource_path != SERAFINA_ART_PATH:
		errs.append("몸이 세라피나의 몸(serafina_art.tres)이 아니다 (%s)" % ("없음" if gem.art == null else gem.art.resource_path))
	if not Stage6.ART_PENDING.has("opponent_19.tres"):
		errs.append("stage6_tests.gd ART_PENDING에 opponent_19.tres가 없다(빌린 몸이다 — 202b가 뒤집는다)")
	# ② 단 다섯 · 날.
	if gem.tier_count() != 5 or gem.tiers.size() != FROM_DAYS.size():
		errs.append("단 %d개 (기대 5)" % gem.tier_count())
	else:
		for i in FROM_DAYS.size():
			if gem.tiers[i].from_day != FROM_DAYS[i]:
				errs.append("%d단의 날 %d (기대 %d)" % [i + 2, gem.tiers[i].from_day, FROM_DAYS[i]])
	var day_tiers := [gem.tier_for_day(275), gem.tier_for_day(276), gem.tier_for_day(301), gem.tier_for_day(302), gem.tier_for_day(327), gem.tier_for_day(328), gem.tier_for_day(353), gem.tier_for_day(354), gem.tier_for_day(500)]
	if day_tiers != [0, 1, 1, 2, 2, 3, 3, 4, 4]:
		errs.append("날이 단을 못 고른다 (275 · 276 · 301 · 302 · 327 · 328 · 353 · 354 · 500 → %s)" % str(day_tiers))
	if gem.style_label(1) != "젬마 · 곧은 칼" or gem.style_label(276) != "젬마 · 곧은 칼 2단" or gem.style_label(500) != "젬마 · 곧은 칼 5단":
		errs.append("style_label '%s' · '%s' · '%s'" % [gem.style_label(1), gem.style_label(276), gem.style_label(500)])
	# ③ 단마다의 공격 이름.
	var lists := _s._tier_lists(gem)
	if lists.size() != TIER_NAMES.size():
		errs.append("단의 목록 %d개 (기대 %d)" % [lists.size(), TIER_NAMES.size()])
	else:
		for i in lists.size():
			var got := _names_of(lists[i])
			var want := _sorted(TIER_NAMES[i])
			if str(got) != str(want):
				errs.append("%d단의 공격 %s (기대 %s)" % [i + 1, str(got), str(want)])
	for atk in Borrowed.tier_attacks(gem):
		if atk.attack_name == "찌르고 베기":
			errs.append("찌르고 베기를 쓴다(어느 단에도 없다)")
			break
	# ④ 공격 · 단 · 버릇 · 그림 · 포즈를 뺀 판정 값이 바르톨로와 같다(T457 ④의 줄 그대로).
	_f._compare(bartolo, gem, "opponent", errs, Fourth.FREE_FIELDS + ["attacks", "habits"] + Fourth.SWORD_FIELDS)
	# ⑤ 기본 사본(단발 셋 · 큰 베기 · 겹찌르기).
	_th._check_base_copies(errs, bartolo, gem)
	# ⑥ 1단 고유 길의 줄.
	var rows := _s._first_tier_rows(gem)
	if rows != FIRST_ROWS:
		errs.append("1단 고유 길 %s (기대 %s)" % [str(rows), str(FIRST_ROWS)])
	# ⑦ 버릇 하나.
	_check_habit_shape(errs, gem)
	# ⑧ T113.
	_ten._limit_errors(errs, gem)
	# ⑨ T114.
	_color_errors(errs, gem)
	return _ok(errs)


## 버릇의 꼴: 붙어 있음 · 셈 2 · 맞아도 안 끊김 · 오른 허리 → 가운데 위 두 번 · 올려 막기 아님 · 큰 공격 아님 · 기본 색.
func _habit_errors(habit: HabitData) -> Array[String]:
	var out: Array[String] = []
	if habit.trigger != HabitData.Trigger.CLOSE_TELLS or habit.count != HABIT_COUNT or habit.reset_on_touched or habit.part != -1 or habit.response == null:
		out.append("버릇이 붙어 있음 · 셈 2 · reset_on_touched 거짓이 아니다 (트리거 %d · 셈 %d · 부위 %d · 맞음 끊김 %s)" % [habit.trigger, habit.count, habit.part, habit.reset_on_touched])
		return out
	if habit.description != HABIT_DESCRIPTION:
		out.append("버릇의 description '%s'" % habit.description)
	var react := habit.response
	if react.attack_name != HABIT_NAME or react.tell_hint != HABIT_HINT:
		out.append("버릇 반응의 이름 '%s' · 귀띔 '%s'" % [react.attack_name, react.tell_hint])
	if react.needs_raised_guard:
		out.append("버릇 반응이 올려 막기다(그 자리에서 막으면 된다)")
	if react.is_big or react.withdraw or react.shove or react.signature or react.dive or react.sweep or react.feint or react.meet_after > 0.0 or not react.cover_columns.is_empty() or react.mark_shape != &"":
		out.append("버릇 반응이 큰 공격 · 빠지기 · 밀치기 · signature · 뛰어들기 · 휩쓸기 · 헛손질 · 맞받음 · 송곳 가림 · 고리의 꼴 가운데 하나를 갖는다")
	if absf(react.tell_time - HABIT_TELL) > EPS or absf(react.recovery_time - HABIT_RECOVERY) > EPS or react.chain.size() != 1 or absf((react.chain[0] as AttackData).tell_time - HABIT_STEP) > EPS:
		out.append("버릇 반응의 예비 %.2f · 빈틈 %.2f · 걸음 %d개 (기대 1.8 · 1.2 · 0.8초 걸음 하나)" % [react.tell_time, react.recovery_time, react.chain.size()])
	if not _s._near_any(react.pose_color, _s._base_colors()):
		out.append("버릇 반응의 색 %s가 기본 색 셋이 아니다" % str(react.pose_color))
	var cells: Array = _habit_t.route_cells(react)
	if str(cells) != "[[2, [1]], [1, [0]]]":
		out.append("버릇 반응의 칸 줄 %s (기대 [[2, [1]], [1, [0]]])" % str(cells))
	for cell: Array in cells:
		var cell_heights: Array = cell[1]
		if int(cell[0]) == 2 and cell_heights.has(0):
			out.append("버릇 반응에 오른 상단이 있다(1971)")
	return out


func _check_habit_shape(errs: Array[String], gem: OpponentData) -> void:
	if gem.habits.size() != 1:
		errs.append("버릇 %d개 (기대 1)" % gem.habits.size())
		return
	var habit: HabitData = gem.habits[0]
	errs.append_array(_habit_errors(habit))
	if habit.response == null:
		return
	if _habit_t.route_overlaps_own(habit.response, gem):
		errs.append("[1656a] 버릇의 길이 그녀의 어느 길의 순서 있는 부분열이다")
	var cells: Array = _habit_t.route_cells(habit.response)
	for path in Borrowed.opponent_paths():
		if path == GEMMA_PATH:
			continue
		var other := _load_opponent(path)
		for other_habit: HabitData in other.habits:
			if other_habit.response == null or other_habit.trigger != habit.trigger or other_habit.part != habit.part or other_habit.count != habit.count:
				continue
			if str(_habit_t.route_cells(other_habit.response)) == str(cells):
				errs.append("버릇이 %s의 버릇과 (트리거 · 부위 · 셈 · 칸 줄)이 모두 같다" % other.display_name)


## T114(style_tests.gd t114_style_colors)의 한 상대분: 고유 색 하나 = 바랜 풀빛, 기본 길 · 버릇은 기본 색 셋, 상태 색 · 초록 · 기본 색과의 거리, 색상 차, 열여덟 상대의 고유 색과의 거리.
## 기본 색과의 색상 차는 INFO만 찍는다(풀빛은 노랑에서 한 걸음이라 둘째 표지의 필요를 눈으로 본다 — 202 C1 눈 판정).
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
		errs.append("%s: 고유 색 %s가 바랜 풀빛 %s가 아니다" % [label, str(mine), str(SIG_COLOR)])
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
	print("  INFO T484 기본 색과의 색상 차 %s: %s%s" % [label, " · ".join(PackedStringArray(base_gaps)), " (둘째 표지 필요)" if near_base else ""])
	print("  INFO T484 색상 차 %s(%s): %s" % [label, opp.style_name, " · ".join(PackedStringArray(gaps))])
	if near_base:
		errs.append("%s: 고유 색이 기본 색과 같은 줄기다(바랜 풀빛은 멀어야 한다 — 3240)" % label)
	var others: Array[String] = []
	others.append_array(Style.OPPONENT_PATHS)
	others.append(BASTIANO_PATH)
	others.append(ROSANNA_PATH)
	others.append(FERRUCCIO_PATH)
	others.append(MARZIA_PATH)
	others.append(UGO_PATH)
	others.append(ZANOBI_PATH)
	others.append(DIAMANTE_PATH)
	others.append(LAMBERTO_PATH)
	others.append(VINCENZA_PATH)
	for path in others:
		var other_opp := _load_opponent(path)
		for atk: AttackData in other_opp.attacks:
			if atk.signature:
				var other_dist: float = _s._rgb_dist(mine, atk.pose_color)
				print("  INFO T484 고유 색 거리 %s: %.3f" % [other_opp.display_name, other_dist])
				if other_dist < MIN_OWN_DIST:
					errs.append("%s의 고유 색이 %s의 것과 %.3f (%.2f 이상)" % [label, other_opp.display_name, other_dist, MIN_OWN_DIST])
				break


# ================================================================ T485 곧은 칼의 꼴

func t485_straight_blade() -> String:
	var errs: Array[String] = []
	var gem := _load_opponent(GEMMA_PATH)
	var weapon := load(WEAPON_PATH) as WeaponData
	if gem == null or weapon == null:
		return "opponent_19.tres나 rapier.tres가 로드되지 않는다"
	# ① 데이터.
	var lists := _s._tier_lists(gem)
	if lists.size() != WANT_LANES.size():
		return "단의 목록 %d개 (기대 %d)" % [lists.size(), WANT_LANES.size()]
	for k in lists.size():
		for text in _tier_errors(lists[k], k):
			_add(errs, "[① %d단] %s" % [k + 1, text])
	_check_bow_and_zanobi(errs, gem, lists)
	# ③ 어김 단언(사본).
	_check_bent(errs, gem, lists)
	# ② 코어로 잰다(1 · 4 · 5단).
	for k in MEASURE_TIERS:
		_measure_tier(errs, gem, k)
	return _ok(errs)


## 세운 칼 Q인가: 예비 포즈의 팔 그림이 armUp이다(내민 칼 P는 armAim).
func _is_q(lane: AttackData) -> bool:
	return lane.tell_pose != null and lane.tell_pose.arm_art == &"armUp"


## 길의 모습: 세운 칼 Q · 내민 칼 P, 타격마다 방향 · 높이, 끝 빈틈(3242 표의 꼴).
func _shape(lane: AttackData) -> String:
	var text := "Q" if _is_q(lane) else "P"
	var first := true
	for s: AttackData in _s._strike_list(lane):
		text += (" " if first else " > ") + "d%d h%s" % [int(s.direction), str(s.heights)]
		first = false
	return text + " r%.2f" % lane.recovery_time


## 한 단의 고유 공격: 하나이고 뿌리는 Q · 무게 3, 길의 수 · Q의 수 · P 사슬의 수 · 길의 모습이 표와 같고 길마다 꼴대로다.
func _tier_errors(attacks: Array, k: int) -> Array[String]:
	var out: Array[String] = []
	var roots: Array[AttackData] = []
	for atk: AttackData in attacks:
		if atk.signature:
			roots.append(atk)
	if roots.size() != 1:
		out.append("고유 공격이 %d개 (기대 1)" % roots.size())
		return out
	var root := roots[0]
	if absf(root.weight - ROOT_WEIGHT) > EPS:
		out.append("고유 뿌리의 무게 %.2f (기대 %.2f)" % [root.weight, ROOT_WEIGHT])
	if not _is_q(root):
		out.append("고유 뿌리가 세운 칼(Q)이 아니다")
	var lanes := _s._routes(root)
	if lanes.size() != WANT_LANES[k]:
		out.append("길 %d개 (기대 %d)" % [lanes.size(), WANT_LANES[k]])
	var qs := 0
	var chains := 0
	var shapes: Array[String] = []
	for lane: AttackData in lanes:
		if _is_q(lane):
			qs += 1
		elif not lane.chain.is_empty():
			chains += 1
		shapes.append(_shape(lane))
		out.append_array(_lane_errors(lane))
	if qs != WANT_QS[k]:
		out.append("세운 칼 길 %d개 (기대 %d)" % [qs, WANT_QS[k]])
	if chains != WANT_CHAINS[k]:
		out.append("내민 칼 사슬 길 %d개 (기대 %d)" % [chains, WANT_CHAINS[k]])
	shapes.sort()
	var want := _sorted(WANT_SHAPES[k])
	if str(shapes) != str(want):
		out.append("길의 모습 %s (기대 %s)" % [str(shapes), str(want)])
	return out


## 한 길(뿌리 · 변주)의 꼴. 세운 칼 Q는 sweep, 내민 칼 P는 빈틈 0 · 귀띔.
func _lane_errors(lane: AttackData) -> Array[String]:
	var out: Array[String] = []
	var strikes := _s._strike_list(lane)
	var q := _is_q(lane)
	var where := "%s 방향 %d · 높이 %s · 타격 %d개" % ["Q" if q else "P", int(lane.direction), str(lane.heights), strikes.size()]
	if lane.attack_name != STYLE_NAME or not lane.signature:
		out.append("%s: 이름 '%s' · signature %s" % [where, lane.attack_name, lane.signature])
	if absf(lane.tell_time - LANE_TELL) > EPS:
		out.append("%s: 예비 %.2f (기대 %.2f)" % [where, lane.tell_time, LANE_TELL])
	if not lane.pose_color.is_equal_approx(SIG_COLOR):
		out.append("%s: 색 %s (기대 바랜 풀빛)" % [where, str(lane.pose_color)])
	for s in strikes:
		if s.is_big or s.needs_raised_guard or s.dive or s.shove or s.feint or s.withdraw or s.meet_after > 0.0 or not s.cover_columns.is_empty() or s.mark_shape != &"":
			out.append("%s: 큰 공격 · 올려 막기 · 뛰어들기 · 밀치기 · 헛손질 · 빠지기 · 맞받음 · 송곳 가림 · 고리의 꼴 가운데 하나가 있다" % where)
			break
	if not lane.openings.is_empty():
		out.append("%s: openings가 비어 있지 않다(3252 — 받기 전에 서는 상대)" % where)
	for i in range(1, strikes.size()):
		if absf(strikes[i].tell_time - STEP_TELL) > EPS:
			out.append("%s: %d번째 걸음의 예비 %.2f (기대 %.2f)" % [where, i + 1, strikes[i].tell_time, STEP_TELL])
		if absf(strikes[i].recovery_time) > EPS:
			out.append("%s: %d번째 걸음의 빈틈 %.2f (기대 0)" % [where, i + 1, strikes[i].recovery_time])
	for s in strikes:
		if int(s.direction) == 2 and s.heights.has(0):
			out.append("%s: 오른 상단 (2,0)이 있다(1971)" % where)
			break
	if q:
		_q_lane_errors(out, where, lane, strikes)
	else:
		_p_lane_errors(out, where, lane)
	return out


## Q: sweep 참 · 걸음 하나 · 둘째 점은 같은 방향에 높이 한 칸 아래(점마다 높이 하나) · 빈틈 1.4 · 귀띔 없음 · 곧게 세운 팔(lean 0).
func _q_lane_errors(out: Array[String], where: String, lane: AttackData, strikes: Array[AttackData]) -> void:
	if not lane.sweep:
		out.append("%s: 세운 칼의 sweep가 꺼져 있다" % where)
	if strikes.size() != 2:
		out.append("%s: 세운 칼이 두 점이 아니다(타격 %d개)" % [where, strikes.size()])
	else:
		if int(strikes[1].direction) != int(strikes[0].direction):
			out.append("%s: 둘째 점이 첫 점과 같은 방향이 아니다" % where)
		if strikes[0].heights.size() != 1 or strikes[1].heights.size() != 1:
			out.append("%s: 점마다 높이가 하나가 아니다 (%s · %s)" % [where, str(strikes[0].heights), str(strikes[1].heights)])
		elif strikes[1].heights[0] != strikes[0].heights[0] + 1:
			out.append("%s: 둘째 점의 높이 %d가 첫 점의 높이 %d보다 한 칸 아래가 아니다" % [where, strikes[1].heights[0], strikes[0].heights[0]])
	if absf(lane.recovery_time - Q_RECOVERY) > EPS:
		out.append("%s: 세운 칼의 빈틈 %.2f (기대 %.2f)" % [where, lane.recovery_time, Q_RECOVERY])
	if lane.tell_hint != "":
		out.append("%s: 세운 칼에 귀띔이 있다 '%s'(화면이 쥐고 끌라고 붙인다)" % [where, lane.tell_hint])
	if absf(lane.tell_pose.lean_deg) > EPS:
		out.append("%s: 세운 칼의 예비 포즈가 곧지 않다(lean_deg %.1f)" % [where, lane.tell_pose.lean_deg])


## P: 빈틈 0 · sweep 꺼짐 · 귀띔 "받아넘겨라" · 앞으로 뻗은 팔(armAim, lean 0) · 사슬은 셋까지.
func _p_lane_errors(out: Array[String], where: String, lane: AttackData) -> void:
	if lane.sweep:
		out.append("%s: 내민 칼에 sweep가 켜져 있다" % where)
	if absf(lane.recovery_time - P_RECOVERY) > EPS:
		out.append("%s: 내민 칼의 빈틈 %.2f (기대 0)" % [where, lane.recovery_time])
	if lane.tell_hint != P_HINT:
		out.append("%s: 내민 칼의 귀띔 '%s' (기대 '%s')" % [where, lane.tell_hint, P_HINT])
	if lane.tell_pose == null or lane.tell_pose.arm_art != &"armAim" or absf(lane.tell_pose.lean_deg) > EPS:
		out.append("%s: 내민 칼의 예비 포즈가 앞으로 뻗은 팔(armAim) · 곧은 몸이 아니다" % where)
	if lane.chain.size() > 2:
		out.append("%s: 내민 칼의 타격이 셋을 넘는다(%d)" % [where, lane.chain.size() + 1])


## 버릇 반응의 예비 포즈는 Q 예비에 고개 숙임(15도 이상)만 더하고, Q 예비는 자노비의 다 연 어깨 예비와 lean_deg 또는 shoulder에서 갈린다.
func _check_bow_and_zanobi(errs: Array[String], gem: OpponentData, lists: Array) -> void:
	var q_root := _find_root(lists[0])
	var react: AttackData = (gem.habits[0] as HabitData).response if gem.habits.size() == 1 else null
	if q_root == null or q_root.tell_pose == null or react == null or react.tell_pose == null:
		errs.append("[① 포즈] 세운 칼 뿌리나 버릇 반응의 예비 포즈가 없다")
		return
	var q_pose := q_root.tell_pose
	var bow := react.tell_pose
	if absf(bow.head_deg - q_pose.head_deg) < HABIT_BOW_GAP:
		errs.append("[① 포즈] 버릇 반응의 고개 %.1f가 Q 예비의 고개 %.1f와 %.0f도 이상 다르지 않다" % [bow.head_deg, q_pose.head_deg, HABIT_BOW_GAP])
	if bow.arm_art != q_pose.arm_art or absf(bow.arm_deg - q_pose.arm_deg) > EPS or absf(bow.lean_deg - q_pose.lean_deg) > EPS or not bow.shoulder.is_equal_approx(q_pose.shoulder):
		errs.append("[① 포즈] 버릇 반응의 팔 · 몸이 Q 예비와 같지 않다(고개만 다르다)")
	var zan := _load_opponent(ZANOBI_PATH)
	var zan_root := _find_root(zan.attacks)
	if zan_root == null or zan_root.tell_pose == null:
		errs.append("[① 포즈] 자노비의 고유 예비 포즈를 못 찾는다")
	elif absf(zan_root.tell_pose.lean_deg - q_pose.lean_deg) < EPS and zan_root.tell_pose.shoulder.is_equal_approx(q_pose.shoulder):
		errs.append("[① 포즈] Q 예비가 자노비의 다 연 어깨 예비와 lean_deg · shoulder 모두 같다")


## ③ 어김 단언: 로드한 길을 사본으로 비틀어 ①이 잡는지 본다.
func _check_bent(errs: Array[String], gem: OpponentData, lists: Array) -> void:
	var lanes2 := _s._routes(_find_root(lists[1]))
	var q_lane: AttackData = lanes2[1]
	var p_single: AttackData = lanes2[3]
	var p_chain: AttackData = lanes2[5]
	var p_chain2: AttackData = lanes2[6]
	if not _is_q(q_lane) or q_lane.chain.size() != 1 or _is_q(p_single) or not p_single.chain.is_empty() or _is_q(p_chain) or p_chain.chain.size() != 1 or _is_q(p_chain2) or p_chain2.chain.size() != 1:
		errs.append("[③] 어김 단언의 바탕 길이 Q 둘째 점 하나 · P 단발 · P 걸음 하나 둘이 아니다")
		return
	# 걸음을 0.7로 바꾼 사본.
	var slow := p_chain.duplicate() as AttackData
	var slow_step := (p_chain.chain[0] as AttackData).duplicate() as AttackData
	slow_step.tell_time = 0.7
	var slow_steps: Array[Resource] = [slow_step]
	slow.chain = slow_steps
	if not _has_text(_lane_errors(slow), "걸음의 예비 0.70"):
		errs.append("[③] 걸음을 0.7로 바꾼 사본을 ①이 못 잡는다")
	# 예비를 1.7로 줄인 사본.
	var short := p_single.duplicate() as AttackData
	short.tell_time = 1.7
	if not _has_text(_lane_errors(short), "예비 1.70"):
		errs.append("[③] 예비를 1.7로 줄인 사본을 ①이 못 잡는다")
	# Q의 sweep를 끈 사본.
	var flat := q_lane.duplicate() as AttackData
	flat.sweep = false
	if not _has_text(_lane_errors(flat), "sweep가 꺼져"):
		errs.append("[③] Q의 sweep를 끈 사본을 ①이 못 잡는다")
	# Q의 둘째 점을 다른 방향으로 바꾼 사본.
	var bent := q_lane.duplicate() as AttackData
	var bent_step := (q_lane.chain[0] as AttackData).duplicate() as AttackData
	bent_step.direction = DuelTypes.Direction.LEFT
	var bent_steps: Array[Resource] = [bent_step]
	bent.chain = bent_steps
	if not _has_text(_lane_errors(bent), "같은 방향이 아니다"):
		errs.append("[③] Q의 둘째 점을 다른 방향으로 바꾼 사본을 ①이 못 잡는다")
	# Q의 둘째 점 높이를 둘로 한 사본(휩쓸기의 점은 높이 하나).
	var wide := q_lane.duplicate() as AttackData
	var wide_step := (q_lane.chain[0] as AttackData).duplicate() as AttackData
	var wide_heights: Array[int] = [1, 2]
	wide_step.heights = wide_heights
	var wide_steps: Array[Resource] = [wide_step]
	wide.chain = wide_steps
	if not _has_text(_lane_errors(wide), "높이가 하나가 아니다"):
		errs.append("[③] Q의 둘째 점 높이를 둘로 한 사본을 ①이 못 잡는다")
	# P의 빈틈을 0.4로 한 사본(T113 "0이거나 0.55 이상"과 같은 자리).
	var shallow := p_single.duplicate() as AttackData
	shallow.recovery_time = 0.4
	if not _has_text(_lane_errors(shallow), "빈틈 0.40"):
		errs.append("[③] P의 빈틈을 0.4로 한 사본을 ①이 못 잡는다")
	# P의 귀띔을 비운 사본.
	var mute := p_single.duplicate() as AttackData
	mute.tell_hint = ""
	if not _has_text(_lane_errors(mute), "귀띔"):
		errs.append("[③] P의 tell_hint를 비운 사본을 ①이 못 잡는다")
	# Q에 올려 막기를 켠 사본.
	var raised := q_lane.duplicate() as AttackData
	raised.needs_raised_guard = true
	if not _has_text(_lane_errors(raised), "올려 막기"):
		errs.append("[③] Q에 needs_raised_guard를 켠 사본을 ①이 못 잡는다")
	# (2,0)을 넣은 사본.
	var top := p_chain2.duplicate() as AttackData
	var top_step := (p_chain2.chain[0] as AttackData).duplicate() as AttackData
	top_step.direction = DuelTypes.Direction.RIGHT
	var top_heights: Array[int] = [0]
	top_step.heights = top_heights
	var top_steps: Array[Resource] = [top_step]
	top.chain = top_steps
	if not _has_text(_lane_errors(top), "(2,0)"):
		errs.append("[③] (2,0)을 넣은 사본을 ①이 못 잡는다")
	# 버릇의 셈을 3으로 한 사본과 반응의 칸 줄을 [[0, [0]]](빈첸차)로 한 사본은 T484 ⑦의 검사 함수가 잡는다.
	var habit := (gem.habits[0] as HabitData).duplicate() as HabitData
	habit.count = 3
	if not _has_text(_habit_errors(habit), "셈 2"):
		errs.append("[③] 버릇의 셈을 3으로 한 사본을 T484 ⑦의 검사가 못 잡는다")
	var habit2 := (gem.habits[0] as HabitData).duplicate() as HabitData
	var react := habit2.response.duplicate() as AttackData
	react.direction = DuelTypes.Direction.LEFT
	var react_heights: Array[int] = [0]
	react.heights = react_heights
	var no_steps: Array[Resource] = []
	react.chain = no_steps
	habit2.response = react
	if not _has_text(_habit_errors(habit2), "칸 줄"):
		errs.append("[③] 버릇 반응의 칸 줄을 [[0, [0]]]로 한 사본을 T484 ⑦의 검사가 못 잡는다")


# ---------------------------------------------------------------- 봇 판

## 모든 예비에 새로 눌러 받아넘기는 손(패리 봇).
func _parry_fn(_atk: AttackData, _index: int) -> StringName:
	return &"parry"


## 단 하나를 잰다: 쥐는 판 (가) (나) (다) (라) (사) · 받아넘기는 판 (나) (다2) · 셈 판 (마) (바). (아)는 단마다 한 번 이상 일어났는지.
func _measure_tier(errs: Array[String], gem: OpponentData, k: int) -> void:
	var label := "%d단" % (k + 1)
	var tiered := gem.at_tier(k)
	var root := _find_root(tiered.attacks)
	if root == null:
		errs.append("[② %s] 고유 뿌리가 없다" % label)
		return
	var lanes := _s._routes(root)
	# drill()은 버릇 · 가방을 비워 고유 길만 돌린다 — (마) (바)는 버릇이 필요해 사본을 따로 만든다.
	var drill := tiered.drill(root)
	drill.opening_chance = 1.0
	drill.idle_time_min = 1.0
	drill.idle_time_max = 1.0
	var want_q2 := k >= 1
	var want_bow := k == 0 or k == 4
	var st := {"beat": 0, "see": 0, "p_hold": 0, "p_parry": 0, "q_hold": 0, "q_regrip": 0, "q2_hold": 0, "q2_regrip": 0, "habit": 0, "hab_open": 0}
	var counts := _hold_runs(errs, label, drill, lanes, st)
	_parry_runs(errs, label, drill, st, want_q2)
	var full := tiered.duplicate() as OpponentData
	full.opening_chance = 1.0
	full.idle_time_min = 1.0
	full.idle_time_max = 1.0
	_count_runs(errs, label, full, st, want_bow)
	# (아) 단마다 (가)~(바)가 한 번 이상 일어났다. (다2) · (마) · (바)는 1 · 5단, g_q2의 (다) · (다2)는 2단 이상.
	var need := [
		["beat", "(가) 고른 박(1.8 · 1.44 · 0.8)"],
		["see", "(라) 예비 시작의 높이"],
		["p_hold", "(나) 쥔 내민 칼은 막힘 · 빈틈 0"],
		["p_parry", "(나) 받아넘긴 내민 칼의 빈틈 0.85"],
		["q_hold", "(다) 쥐고 끈 세운 칼의 빈틈 1.4"],
		["q_regrip", "(다2) 다시 누른 세운 칼의 둘째 점 뚫림"],
		["habit", "(마) 붙어 둘 뒤의 끝 청하기"],
	]
	if want_q2:
		need.append(["q2_hold", "(다) g_q2(오른 줄)를 쥐고 끈 빈틈 1.4"])
		need.append(["q2_regrip", "(다2) g_q2(오른 줄)를 다시 누른 둘째 점 뚫림"])
	if want_bow:
		need.append(["hab_open", "(바) 받아낸 끝 청하기의 빈틈 1.2"])
	for row: Array in need:
		if int(st[row[0]]) < 1:
			errs.append("[② %s 아] %s가 한 번도 없다" % [label, row[1]])
	for i in lanes.size():
		if counts[i] < TELL_FLOOR:
			errs.append("[② %s 사] 길 %d(방향 %d · 높이 %s · 타격 %d개)가 %d번 (바닥 %d)" % [label, i, int(lanes[i].direction), str(lanes[i].heights), lanes[i].chain.size() + 1, counts[i], TELL_FLOOR])
	print("  INFO T485 %s 박 %d · 높이 확인 %d · 쥔 내민 칼 %d · 받아넘김 %d · 쥐고 끌기 %d(오른 줄 %d) · 다시 누름 %d(오른 줄 %d) · 끝 청하기 %d · 받아낸 끝 청하기 %d" % [label, st["beat"], st["see"], st["p_hold"], st["p_parry"], st["q_hold"], st["q2_hold"], st["q_regrip"], st["q2_regrip"], st["habit"], st["hab_open"]])
	print("  INFO T485 %s 길별 예비 수 %s" % [label, str(counts)])


## 쥐는 봇(반격 없음, 교전까지만 들어감): (가) 고른 박 · (나) (다) 쥔 결과 · (라) 예비 시작에 다 보임 · (사) 길별 수. 길별 수를 돌려준다.
func _hold_runs(errs: Array[String], label: String, opp: OpponentData, lanes: Array[AttackData], st: Dictionary) -> Array[int]:
	var counts: Array[int] = []
	for i in lanes.size():
		counts.append(0)
	var cfg: Dictionary = {"want_distance": DuelTypes.Distance.ENGAGE}
	var seen := 0
	for seed_value in range(1, TELL_SEEDS + 1):
		if seen >= TELL_COUNT:
			break
		var core := _e._run(opp, cfg, seed_value, false, TELL_COUNT - seen + 1, 0)
		for ep: Dictionary in _e._episodes(core):
			var lane := ep["lane"] as AttackData
			if seen < TELL_COUNT:
				var index := lanes.find(lane)
				if index < 0:
					_add(errs, "[② %s 사] 뽑힌 길이 이 단의 길 목록에 없다 (방향 %d · 높이 %s)" % [label, int(lane.direction), str(lane.heights)])
				else:
					counts[index] += 1
					seen += 1
			_x._check_tell_heights(errs, label, ep, lane, st)
			_check_beat(errs, label, ep, lane, st)
	if seen < TELL_COUNT:
		errs.append("[② %s] 고유 예비가 %d번뿐이다 (기대 %d)" % [label, seen, TELL_COUNT])
	return counts


## 한 예비의 타격이 모두 막혔고 끝까지 간 판이면 참(끝 STRIKE가 길의 끝 — next_strike가 없다).
func _all_blocked_to_end(strikes: Array) -> bool:
	if strikes.is_empty():
		return false
	if float((strikes[strikes.size() - 1] as Dictionary)["next_strike"]) >= 0.0:
		return false
	for strike: Dictionary in strikes:
		if int(strike["result"]) != DuelTypes.StrikeResult.BLOCKED:
			return false
	return true


## (가): 끝까지 간 판에서 모두 막히고 예비 시작부터 첫 타격까지 간격이 안 바뀐 것만 견준다 — 첫 박은 교전 1.8 · 밀착 1.44, 그 뒤 STRIKE마다 0.8, 걸음의 회수 0.
## (나) 쥔 내민 칼: 끝 STRIKE는 막힘 · 빈틈 0. (다) 쥐고 끈 세운 칼: 두 점이 모두 막힘 · 버티기 아님 · 끝 STRIKE의 빈틈 1.4(안 열림 · 다리 덤 · 손 덤은 뺀다).
func _check_beat(errs: Array[String], label: String, ep: Dictionary, lane: AttackData, st: Dictionary) -> void:
	var strikes: Array = ep["strikes"]
	if not bool(ep["clean"]) or not _all_blocked_to_end(strikes):
		return
	var tell_t := float((ep["tell"] as Dictionary)["t"])
	var want := _s._strike_list(lane).size()
	if strikes.size() != want:
		_add(errs, "[② %s 가] t %.2f 모두 막힌 판의 타격이 %d개 (기대 %d)" % [label, tell_t, strikes.size(), want])
		return
	var close := int(ep["tell_dist"]) == DuelTypes.Distance.CLOSE
	var prev := tell_t
	var good := true
	for i in strikes.size():
		var strike_t := float((strikes[i] as Dictionary)["t"])
		var want_gap := STEP_TELL
		if i == 0:
			want_gap = LANE_TELL * (CLOSE_MULT if close else 1.0)
		if absf((strike_t - prev) - want_gap) > TIME_TOL:
			_add(errs, "[② %s 가] t %.2f %d번째 박 %.2f (기대 %.2f)" % [label, tell_t, i + 1, strike_t - prev, want_gap])
			good = false
		prev = strike_t
	for j in strikes.size() - 1:
		if not is_zero_approx(float((strikes[j] as Dictionary)["recovery"])):
			_add(errs, "[② %s 가] t %.2f 걸음 타격의 회수 %.2f (기대 0)" % [label, tell_t, float((strikes[j] as Dictionary)["recovery"])])
	if good:
		st["beat"] += 1
	var last: Dictionary = strikes[strikes.size() - 1]
	if _is_q(lane):
		_check_q_hold(errs, label, tell_t, lane, strikes, last, st)
	elif absf(float(last["recovery"])) > TIME_TOL:
		_add(errs, "[② %s 나] t %.2f 쥐고 막은 내민 칼의 회수 %.2f (기대 0)" % [label, tell_t, float(last["recovery"])])
	else:
		st["p_hold"] += 1


func _check_q_hold(errs: Array[String], label: String, tell_t: float, lane: AttackData, strikes: Array, last: Dictionary, st: Dictionary) -> void:
	for strike: Dictionary in strikes:
		if bool(strike["braced"]):
			_add(errs, "[② %s 다] t %.2f 세운 칼이 버티기로 받혔다" % [label, tell_t])
			return
	if last.has("leg_bonus") or last.has("hand_opened") or bool(last["closed"]):
		return
	if absf(float(last["recovery"]) - Q_RECOVERY) > TIME_TOL:
		_add(errs, "[② %s 다] t %.2f 쥐고 끈 세운 칼의 회수 %.2f (기대 %.2f)" % [label, tell_t, float(last["recovery"]), Q_RECOVERY])
		return
	st["q_hold"] += 1
	if int(lane.direction) == 2:
		st["q2_hold"] += 1


## 받아넘기는 봇: (나) 받아넘긴 내민 칼의 끝 STRIKE는 빈틈 0.85 · (다2) 세운 칼은 첫 점이 막힘(받아넘김이 아님), 둘째 점은 regrip으로 맞음 · 빈틈 0.
func _parry_runs(errs: Array[String], label: String, opp: OpponentData, st: Dictionary, want_q2: bool) -> void:
	var cfg: Dictionary = {"want_distance": DuelTypes.Distance.ENGAGE, "guard_fn": _parry_fn}
	for seed_value in range(1, PARRY_SEEDS + 1):
		if int(st["p_parry"]) >= 2 and int(st["q_regrip"]) >= 2 and (not want_q2 or int(st["q2_regrip"]) >= 1):
			break
		var core := _e._run(opp, cfg, seed_value, false, PARRY_TELLS, 0)
		for ep: Dictionary in _e._episodes(core):
			_check_parry(errs, label, ep, ep["lane"] as AttackData, st)


func _check_parry(errs: Array[String], label: String, ep: Dictionary, lane: AttackData, st: Dictionary) -> void:
	var strikes: Array = ep["strikes"]
	if strikes.is_empty() or not bool(ep["clean"]):
		return
	var last: Dictionary = strikes[strikes.size() - 1]
	if float(last["next_strike"]) >= 0.0:
		return
	var tell_t := float((ep["tell"] as Dictionary)["t"])
	if _is_q(lane):
		if strikes.size() != 2:
			return
		var first: Dictionary = strikes[0]
		if int(first["result"]) == DuelTypes.StrikeResult.PARRIED:
			_add(errs, "[② %s 다2] t %.2f 세운 칼의 첫 점이 받아넘김이 됐다(휩쓸기에는 패리가 없다)" % [label, tell_t])
			return
		if int(first["result"]) != DuelTypes.StrikeResult.BLOCKED:
			return
		var result := int(last["result"])
		if result != DuelTypes.StrikeResult.GRAZE and result != DuelTypes.StrikeResult.HIT:
			_add(errs, "[② %s 다2] t %.2f 다시 누른 세운 칼의 둘째 점이 맞음이 아니다 (결과 %d)" % [label, tell_t, result])
		elif last["guard_miss"] != &"regrip" or absf(float(last["recovery"])) > TIME_TOL:
			_add(errs, "[② %s 다2] t %.2f 둘째 점의 guard_miss '%s' · 회수 %.2f (기대 regrip · 0)" % [label, tell_t, str(last["guard_miss"]), float(last["recovery"])])
		else:
			st["q_regrip"] += 1
			if int(lane.direction) == 2:
				st["q2_regrip"] += 1
		return
	if int(last["result"]) != DuelTypes.StrikeResult.PARRIED or last.has("leg_bonus") or bool(last["closed"]):
		return
	if absf(float(last["recovery"]) - P_PARRIED_RECOVERY) > TIME_TOL:
		_add(errs, "[② %s 나] t %.2f 받아넘긴 내민 칼의 회수 %.2f (기대 %.2f)" % [label, tell_t, float(last["recovery"]), P_PARRIED_RECOVERY])
	else:
		st["p_parry"] += 1


## (마) (바) 셈 판: 사본(버릇 · 가방을 그대로 둔 것)을 밀착에 머무는 손으로 돌린다.
func _count_runs(errs: Array[String], label: String, full: OpponentData, st: Dictionary, want_bow: bool) -> void:
	for seed_value in range(1, COUNT_SEEDS + 1):
		if int(st["habit"]) >= 2 and (not want_bow or int(st["hab_open"]) >= 1):
			break
		_count_walk(errs, label, _e._run(full, {}, seed_value, true, 0, COUNT_HABITS), st)


## 기록을 차례로 따라 셈을 다시 센다(뇌 opponent_brain.gd): 밀착에서 시작한 TELL_START마다 +1(이번 것을 빼고 센다), "끝 청하기"의 TELL_START면 0.
## 교전에서 시작한 예비는 셈을 바꾸지 않는다(교전으로 밀려나도 셈은 0이 아니다). 셈이 2 이상일 때 밀착에서 시작한 다음 예비는 늘 "끝 청하기"이고,
## "끝 청하기" 앞의 셈은 늘 2 이상이다.
func _count_walk(errs: Array[String], label: String, core: DuelCore, st: Dictionary) -> void:
	var count := 0
	var dist: int = DuelTypes.Distance.FAR
	var habit_tell := false
	for ev: Dictionary in core.record.events:
		match ev["type"]:
			DuelRecord.DISTANCE:
				dist = int(ev["distance"])
			DuelRecord.TELL_START:
				var tell_t := float(ev["t"])
				var atk := ev["attack"] as AttackData
				var is_close := dist == DuelTypes.Distance.CLOSE
				habit_tell = bool(ev["is_habit"])
				if habit_tell:
					if not is_close or count < HABIT_COUNT:
						_add(errs, "[② %s 마] t %.2f 셈 %d · 밀착 %s인데 끝 청하기가 나왔다" % [label, tell_t, count, str(is_close)])
					elif atk.attack_name != HABIT_NAME:
						_add(errs, "[② %s 마] t %.2f 셈이 찼는데 버릇 반응이 '%s'다" % [label, tell_t, atk.attack_name])
					else:
						st["habit"] += 1
					count = 0
				elif is_close:
					if count >= HABIT_COUNT:
						_add(errs, "[② %s 마] t %.2f 셈 %d인데 밀착에서 시작한 다음 예비가 끝 청하기가 아니다 (%s)" % [label, tell_t, count, atk.attack_name])
					count += 1
			DuelRecord.STRIKE:
				if habit_tell:
					_check_habit_strike(errs, label, ev, st)


## 끝 청하기의 끝 STRIKE(막힘만): 그 자리에서 막은 손은 빈틈 1.2(안 열림 · 다리 덤 · 손 덤 · 버티기는 뺀다). 맞은 것은 열림 없음이라 견주지 않는다.
func _check_habit_strike(errs: Array[String], label: String, ev: Dictionary, st: Dictionary) -> void:
	if float(ev["next_strike"]) >= 0.0 or int(ev["result"]) != DuelTypes.StrikeResult.BLOCKED:
		return
	if ev.has("leg_bonus") or ev.has("hand_opened") or bool(ev["closed"]) or bool(ev["braced"]):
		return
	if absf(float(ev["recovery"]) - HABIT_RECOVERY) > TIME_TOL:
		_add(errs, "[② %s 바] t %.2f 막은 끝 청하기의 회수 %.2f (기대 %.2f)" % [label, float(ev["t"]), float(ev["recovery"]), HABIT_RECOVERY])
	else:
		st["hab_open"] += 1
