extends RefCounted
## T484 · T485: 열아홉째 상대 젬마(계획 202, 결정 3240~3252). 데이터의 틀 · 곧은 칼의 꼴.
## 몸은 제 몸이다(202b — gemma_art.tres, 세라피나의 것을 빌리지 않는다). 로드한 자원은 고치지 않는다(사본만).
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
const GEMMA_ART_PATH := "res://data/opponents/gemma_art.tres"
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
		{"id": "T484", "name": "열아홉째 상대: 이름 · 갈래 · 제 몸 · 판정 값이 바르톨로와 같다 · 단 다섯 · 큰 베기는 가방 한 장 · 버릇 하나 · T113 · T114", "fn": t484_nineteenth_opponent},
		{"id": "T485", "name": "곧은 칼의 꼴: 예비 1.8 · 걸음 0.8 · 세운 칼은 세로 두 점 휩쓸기 · 내민 칼은 빈틈 0 · 단마다의 길 · 예비 시작에 다 보임 · 쥔 내민 칼은 안 열림 · 받아넘긴 내민 칼은 열림 · 쥐고 끈 세운 칼은 크게 열림 · 다시 누른 세운 칼은 뚫림 · 붙어 둘이면 끝 청하기 · 받아낸 끝 청하기는 열림", "fn": t485_straight_blade},
		{"id": "T879", "name": "젬마의 그림 데이터: 제 몸 · 애셋 크기 · 팔 그림 열쇠 · 칼끝 · 윤곽선 · 몸의 식 · 마른 몸 · 숨 칸 · 쳐내진 팔 · 날밑", "fn": t879_gemma_art},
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
	# ① 이름 · 갈래 · 제 몸(202b).
	if gem.display_name != "젬마" or gem.style_name != STYLE_NAME:
		errs.append("이름 '%s' · 갈래 '%s'" % [gem.display_name, gem.style_name])
	if gem.art == null or gem.art.resource_path != GEMMA_ART_PATH or gem.art.resource_path == SERAFINA_ART_PATH:
		errs.append("몸이 제 몸(gemma_art.tres)이 아니다 (%s)" % ("없음" if gem.art == null else gem.art.resource_path))
	if Stage6.ART_PENDING.has("opponent_19.tres"):
		errs.append("stage6_tests.gd ART_PENDING에 opponent_19.tres가 남았다(제 몸이다 — 202b가 비웠다)")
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


# ================================================================ T879 그림 데이터 (계획 202b — 도우미는 T803의 _vin_*를 옮긴 것)

const GEM_ART_DIR := "res://assets/art/opponents/gemma/"
const GEM_ART_SIZES := {
	"head": Vector2i(195, 268), "head_oops": Vector2i(194, 268), "head_dizzy": Vector2i(195, 268), "hat": Vector2i(221, 103),
	"feather": Vector2i(124, 92), "torso": Vector2i(271, 420), "legs": Vector2i(235, 472), "arm": Vector2i(78, 318),
	"hand": Vector2i(96, 93), "sword": Vector2i(114, 541), "arm_up_sword": Vector2i(150, 556), "arm_up": Vector2i(101, 296),
	"arm_up_fist": Vector2i(103, 114), "arm_thrust": Vector2i(186, 116), "arm_thrust_fist": Vector2i(186, 130),
	"arm_thrust_sword": Vector2i(191, 121), "arm_thrust_blade": Vector2i(121, 171), "arm_aim": Vector2i(201, 276),
	"arm_aim_fist": Vector2i(201, 172), "arm_aim_sword": Vector2i(161, 43), "arm_aim_blade": Vector2i(121, 259),
	"arm_knocked_sword": Vector2i(358, 579),
	"arm_p_aim": Vector2i(351, 301), "arm_p_aim_fist": Vector2i(351, 212), "arm_p_aim_sword": Vector2i(173, 53), "arm_p_aim_blade": Vector2i(117, 261),
}
const GEM_SWORD_AT := Vector2(0, 22)
const GEM_TIP_NEAR := 6.0
const GEM_GUARD_MIN_WIDTH := 100
## 날밑 맨 아랫줄(g=467)에서 관절 495까지 (495 − 467) × 0.4 = 11.2에 여유 0.8.
const GEM_GUARD_REACH_MAX := 12.0
## armAim(새 팔 A2c) 칼 층의 관절에서 칼끝까지 (124² + 456²)^0.5 × 0.42 = 198.5u — 문턱은 옛 팔(183.6u × 0.95)의 값 그대로.
const GEM_AIM_BLADE_MIN := 174.4
const GEM_MIN_NECK_Y := -204.0
const GEM_MAX_NECK_Y := -190.0
const GEM_MIN_BARE_TOP := 310.0
const GEM_MAX_BARE_TOP := 322.0
const GEM_MIN_HEAD_MID := 252.7
const GEM_MAX_HAT_TOP := 355.0
const GEM_MIN_FOOT := 212.0
const GEM_MAX_FOOT := 222.0
const GEM_MIN_HEIGHT := 531.5
const GEM_MAX_HEIGHT := 532.7
const GEM_MIN_SMALLER := 7
const GEM_MIN_LARGER := 10
const GEM_MIN_LEGS_JOINT_Y := 12.0
## 판 S2의 잰 상자 폭(몸통 141.3 · 다리 122.2u) + 8 — 마른 몸이라 람베르토처럼 "≤"이다.
const GEM_TORSO_WIDTH_MAX := 149.3
const GEM_LEGS_WIDTH_MAX := 130.2
## S2의 P1c 반폭 차 최대 18(화소 셈) + 2 — 몸통 두 장의 중간(결정 v1.8)이라 계획의 10은 적기만으로 바뀌었다.
const GEM_TORSO_ASYM_MAX := 20.0
const GEM_BREATH_PERIOD := 3.275
const GEM_ARM_KEYS: Array[StringName] = [&"armUp", &"armThrust", &"armAim", &"armRest"]


func t879_gemma_art() -> String:
	var errs: Array[String] = []
	var bartolo := _load_opponent(BARTOLO_PATH)
	var gem := _load_opponent(GEMMA_PATH)
	var serafina_art := load(SERAFINA_ART_PATH) as OpponentArt
	if gem == null or gem.art == null or bartolo == null or bartolo.art == null or serafina_art == null:
		return "opponent_19.tres나 그 그림이 없음"
	var art: OpponentArt = gem.art
	if art.resource_path != GEMMA_ART_PATH:
		errs.append("그림 데이터 %s (기대 %s)" % [art.resource_path, GEMMA_ART_PATH])
	if art == serafina_art or art.resource_path == SERAFINA_ART_PATH:
		errs.append("세라피나의 그림을 빌려 쓴다")
	var borrowers: Array[String] = []
	for file in DirAccess.get_files_at("res://data/opponents"):
		if file.begins_with("opponent_") and file.ends_with(".tres"):
			var opp := load("res://data/opponents/" + file) as OpponentData
			if opp != null and opp.art != null and opp.art.resource_path == SERAFINA_ART_PATH:
				borrowers.append(file)
	if borrowers.size() != 1 or borrowers[0] != "opponent_04.tres":
		errs.append("세라피나의 그림을 art로 가진 상대 파일 %s (기대 opponent_04.tres 하나)" % str(borrowers))
	_gem_check_files(errs, art, serafina_art)
	_gem_check_arms(errs, art, serafina_art, gem)
	_gem_check_body(errs, art, bartolo.art)
	_gem_check_g(errs, art)
	return _ok(errs)


func _gem_check_files(errs: Array[String], art: OpponentArt, serafina_art: OpponentArt) -> void:
	for part_name: String in Fourth.ART_PARTS:
		var part := art.get(part_name) as PartArt
		if part == null or part.texture == null or not part.texture.resource_path.begins_with(GEM_ART_DIR):
			errs.append("그림 %s: 없거나 젬마의 폴더가 아님" % part_name)
		elif part.units_per_px.x <= 0.0 or part.units_per_px.y <= 0.0:
			errs.append("그림 %s: units_per_px %s" % [part_name, part.units_per_px])
	for file: String in GEM_ART_SIZES:
		var tex := load(GEM_ART_DIR + file + ".png") as Texture2D
		if tex == null or Vector2i(tex.get_size()) != GEM_ART_SIZES[file]:
			errs.append("%s.png의 크기 %s (기대 %s)" % [file, Vector2i(tex.get_size()) if tex != null else Vector2i.ZERO, GEM_ART_SIZES[file]])
	if art.arm_arts.size() != serafina_art.arm_arts.size() + 1:
		errs.append("따로 그린 팔 %d개 (세라피나 %d개 + 대기 팔 armRest 하나)" % [art.arm_arts.size(), serafina_art.arm_arts.size()])


func _gem_check_arms(errs: Array[String], art: OpponentArt, serafina_art: OpponentArt, gem: OpponentData) -> void:
	_gem_check_tip(errs, "칼", art.sword)
	_gem_check_guard(errs, art.sword)
	if not art.sword_at.is_equal_approx(GEM_SWORD_AT):
		errs.append("sword_at %s (기대 %s — 판 S3에서 굳힌 값)" % [art.sword_at, GEM_SWORD_AT])
	for i in mini(art.arm_arts.size(), serafina_art.arm_arts.size()):
		var mine: ArmArt = art.arm_arts[i]
		var his: ArmArt = serafina_art.arm_arts[i]
		if mine.key != his.key or not is_equal_approx(mine.rotation_deg, his.rotation_deg) or mine.layers.size() != his.layers.size():
			errs.append("팔 %s: 키·회전·층 수가 세라피나(%s)와 다름" % [mine.key, his.key])
			continue
		for k in mine.layers.size():
			var layer: ArmLayer = mine.layers[k]
			if layer.part != his.layers[k].part or layer.texture == null or not layer.texture.resource_path.begins_with(GEM_ART_DIR):
				errs.append("팔 %s 층 %d: part·그림이 어긋남" % [mine.key, k])
			elif (layer.part == 4) != (layer.outline.size() >= 6):
				errs.append("팔 %s 층 %d: 주먹의 윤곽선이 없거나 주먹이 아닌데 있음" % [mine.key, k])
			else:
				_gem_outline_inside(errs, "팔 %s 층 %d" % [mine.key, k], layer.outline, layer.texture)
		var tip_layer: ArmLayer = mine.layers[0] if mine.key == &"armUp" else mine.layers[mine.layers.size() - 1]
		_gem_check_tip(errs, "팔 %s" % mine.key, tip_layer, mine.key == &"armAim")
	var keys: Array[StringName] = []
	for arm_art in art.arm_arts:
		keys.append(arm_art.key)
	for want in GEM_ARM_KEYS:
		if not keys.has(want):
			errs.append("팔 그림 열쇠 %s가 없다" % want)
	if keys.size() != GEM_ARM_KEYS.size():
		errs.append("팔 그림 열쇠 %s (기대 %s)" % [str(keys), str(GEM_ARM_KEYS)])
	# 대기 포즈의 팔은 armRest(옛 A1a 팔), 내민 칼 P 예비의 팔은 armAim(A2c) — 두 그림이 서로 다르다.
	var aim_art: ArmArt = null
	var rest_art: ArmArt = null
	for arm_art in art.arm_arts:
		if arm_art.key == &"armAim":
			aim_art = arm_art
		elif arm_art.key == &"armRest":
			rest_art = arm_art
	if gem.idle_pose == null or gem.idle_pose.arm_art != &"armRest":
		errs.append("대기 포즈의 팔 그림이 armRest가 아니다")
	if aim_art == null or rest_art == null or aim_art.layers.is_empty() or rest_art.layers.is_empty() or aim_art.layers[0].texture == rest_art.layers[0].texture:
		errs.append("armAim과 armRest의 그림이 같거나 없다")
	elif not rest_art.layers.is_empty():
		_gem_check_tip(errs, "팔 armRest", rest_art.layers[rest_art.layers.size() - 1], true)
	if art.hand == null or art.hand.outline.size() < 6:
		errs.append("손의 윤곽선이 없음")
	else:
		_gem_outline_inside(errs, "손", art.hand.outline, art.hand.texture)
	var have: Array[StringName] = [&"Arm"]
	have.append_array(keys)
	var poses: Array[PoseData] = [gem.idle_pose, gem.stagger_pose, gem.complacent_pose]
	var all_attacks: Array[AttackData] = []
	_gem_gather(gem.attacks, all_attacks)
	for tier in gem.tiers:
		_gem_gather(tier.attacks, all_attacks)
	for habit in gem.habits:
		if habit.response != null:
			_gem_gather([habit.response], all_attacks)
	for atk in all_attacks:
		poses.append(atk.tell_pose)
		poses.append(atk.strike_pose)
	for pose in poses:
		if pose != null and not have.has(pose.arm_art):
			errs.append("포즈의 팔 그림 열쇠 %s가 그녀의 그림에 없음" % pose.arm_art)
	# ⑦ 내민 칼의 칼날: 칼 층의 쥔 점에서 칼끝까지(데이터만 — 날 길이는 문턱이 아니라 눈의 몫, v1.5).
	for arm_art in art.arm_arts:
		if arm_art.key == &"armAim" and not arm_art.layers.is_empty():
			var blade: ArmLayer = arm_art.layers[arm_art.layers.size() - 1]
			var reach: float = (blade.tip - blade.joint).length() * blade.units_per_px.x
			if reach < GEM_AIM_BLADE_MIN:
				errs.append("내민 칼의 칼날 %.1f (%.1f 이상이어야 한다)" % [reach, GEM_AIM_BLADE_MIN])
	for arm_art in serafina_art.arm_arts:
		if arm_art.key == &"armAim" and not arm_art.layers.is_empty():
			var blade: ArmLayer = arm_art.layers[arm_art.layers.size() - 1]
			print("INFO T879: 세라피나의 내민 칼날 %.1f" % ((blade.tip - blade.joint).length() * blade.units_per_px.x))


## 날밑이 주먹에서 뜨는 옛 자르기로 돌아가는 것을 잡는다(T803과 같은 법).
func _gem_check_guard(errs: Array[String], part: PartArt) -> void:
	if part == null or part.texture == null:
		return
	var img := Image.load_from_file(ProjectSettings.globalize_path(part.texture.resource_path))
	if img == null:
		errs.append("칼 날밑: 원본 PNG를 읽지 못했다")
		return
	img.convert(Image.FORMAT_RGBA8)
	var w := img.get_width()
	var data := img.get_data()
	var g := -1
	for y in mini(int(part.joint.y), img.get_height()):
		var opaque := 0
		for x in w:
			if data[(y * w + x) * 4 + 3] >= 128:
				opaque += 1
		if opaque >= GEM_GUARD_MIN_WIDTH:
			g = y
	if g < 0:
		errs.append("칼 날밑: 관절 위에 폭 %d 이상의 행이 없다" % GEM_GUARD_MIN_WIDTH)
		return
	var reach: float = (part.joint.y - float(g)) * part.units_per_px.y
	if reach > GEM_GUARD_REACH_MAX:
		errs.append("칼 날밑이 주먹에서 뜸: 맨 아랫줄 g=%d · 관절까지 %.2f (최대 %.1f)" % [g, reach, GEM_GUARD_REACH_MAX])


## T221의 법: tip이 비지 않고, 불투명 화소이고, 가장 먼 불투명 화소의 TIP_NEAR 안이다(조준 팔은 무게중심에서 잰다 — 100b 8022 ②).
func _gem_check_tip(errs: Array[String], label: String, part: PartArt, from_centroid: bool = false) -> void:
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
	var origin: Vector2 = part.joint
	if from_centroid:
		var sum := Vector2.ZERO
		var count := 0
		for y in img.get_height():
			for x in w:
				if data[(y * w + x) * 4 + 3] >= 128:
					sum += Vector2(x + 0.5, y + 0.5)
					count += 1
		if count > 0:
			origin = sum / float(count)
	var best := -1.0
	var far := Vector2.ZERO
	for y in img.get_height():
		for x in w:
			if data[(y * w + x) * 4 + 3] >= 128:
				var at := Vector2(x + 0.5, y + 0.5)
				var d := at.distance_squared_to(origin)
				if d > best:
					best = d
					far = at
	if part.tip.distance_to(far) > GEM_TIP_NEAR:
		errs.append("%s: tip %s이 가장 먼 화소 %s에서 %.1f화소" % [label, str(part.tip), str(far), part.tip.distance_to(far)])


func _gem_gather(list: Array, out: Array[AttackData]) -> void:
	for item in list:
		var atk := item as AttackData
		if atk == null:
			continue
		out.append(atk)
		_gem_gather(atk.chain, out)
		_gem_gather(atk.variants, out)


func _gem_outline_inside(errs: Array[String], label: String, outline: PackedVector2Array, tex: Texture2D) -> void:
	if tex == null:
		return
	var size := Vector2(tex.get_size())
	for p in outline:
		if p.x < 0.0 or p.y < 0.0 or p.x > size.x or p.y > size.y:
			errs.append("%s: 윤곽선의 점 %s가 그림 %s 밖" % [label, p, size])
			return


func _gem_check_body(errs: Array[String], art: OpponentArt, bartolo_art: OpponentArt) -> void:
	if art.neck.y < GEM_MIN_NECK_Y or art.neck.y > GEM_MAX_NECK_Y:
		errs.append("neck.y %.1f (기대 %.0f~%.0f)" % [art.neck.y, GEM_MIN_NECK_Y, GEM_MAX_NECK_Y])
	if art.legs == null or art.legs.texture == null or art.torso == null or art.torso.texture == null or art.hat == null or art.head == null:
		errs.append("다리·몸통·모자·머리 그림 가운데 빈 것이 있다")
		return
	var hat_top: float = _f._hat_top(art)
	var hat_limit: float = minf(_f._hat_top(bartolo_art), GEM_MAX_HAT_TOP)
	var foot: float = _f._foot_tip(art)
	var joint_y: float = art.legs.joint.y * art.legs.units_per_px.y
	var legs_width: float = float(art.legs.texture.get_width()) * art.legs.units_per_px.x
	var torso_width: float = _f._torso_width(art)
	var torso_left: float = art.torso.joint.x * art.torso.units_per_px.x
	var asym: float = torso_width - 2.0 * torso_left
	if hat_top > hat_limit + 0.01:
		errs.append("모자 쓴 꼭대기 %.2f (바르톨로의 값 %.2f와 %.0f 이하여야 한다)" % [hat_top, _f._hat_top(bartolo_art), GEM_MAX_HAT_TOP])
	for head_part: PartArt in [art.head, art.head_oops, art.head_dizzy]:
		if head_part == null:
			errs.append("머리 셋 가운데 빈 것이 있다")
			continue
		var top: float = _f._bare_top(art, head_part)
		var mid: float = top - head_part.joint.y * head_part.units_per_px.y / 2.0
		if top < GEM_MIN_BARE_TOP - 0.01 or top > GEM_MAX_BARE_TOP + 0.01:
			errs.append("모자 없는 꼭대기 %.2f (기대 %.0f~%.0f)" % [top, GEM_MIN_BARE_TOP, GEM_MAX_BARE_TOP])
		if mid < GEM_MIN_HEAD_MID - 0.01:
			errs.append("머리 가운데의 자 %.2f (%.1f 이상이어야 한다)" % [mid, GEM_MIN_HEAD_MID])
	if foot < GEM_MIN_FOOT - 0.01 or foot > GEM_MAX_FOOT + 0.01:
		errs.append("발끝 %.2f (기대 %.0f~%.0f)" % [foot, GEM_MIN_FOOT, GEM_MAX_FOOT])
	if joint_y < GEM_MIN_LEGS_JOINT_Y:
		errs.append("다리 관절의 높이 %.2f (%.0f 이상이어야 윗선이 옷자락 뒤에 숨는다)" % [joint_y, GEM_MIN_LEGS_JOINT_Y])
	if torso_width > GEM_TORSO_WIDTH_MAX + 0.01:
		errs.append("몸통 상자의 폭 %.2f (%.1f 이하여야 한다 — 마른 몸)" % [torso_width, GEM_TORSO_WIDTH_MAX])
	if absf(asym) > GEM_TORSO_ASYM_MAX:
		errs.append("몸통 상자의 반폭 차 %.2f (|값| %.0f 이하여야 한다)" % [asym, GEM_TORSO_ASYM_MAX])
	if legs_width > GEM_LEGS_WIDTH_MAX + 0.01:
		errs.append("다리 그림의 폭 %.2f (%.1f 이하여야 한다)" % [legs_width, GEM_LEGS_WIDTH_MAX])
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
		print("INFO T879: %s 키 %.1f" % [file.get_basename(), height])
	print("INFO T879: 젬마 키 %.1f (작은 사람 %d · 큰 사람 %d) · 모자 쓴 꼭대기 %.1f · 발끝 %.1f · 다리 관절 %.1f · 다리 폭 %.1f · 몸통 폭 %.1f · 반폭 차 %.1f" % [mine, smaller, larger, hat_top, foot, joint_y, legs_width, torso_width, asym])
	if mine < GEM_MIN_HEIGHT - 0.01 or mine > GEM_MAX_HEIGHT + 0.01:
		errs.append("키 %.2f (기대 %.1f~%.1f)" % [mine, GEM_MIN_HEIGHT, GEM_MAX_HEIGHT])
	if smaller < GEM_MIN_SMALLER:
		errs.append("키 %.2f보다 작은 사람 %d명 (%d명 이상이어야 한다)" % [mine, smaller, GEM_MIN_SMALLER])
	if larger < GEM_MIN_LARGER:
		errs.append("키 %.2f보다 큰 사람 %d명 (%d명 이상이어야 한다)" % [mine, larger, GEM_MIN_LARGER])


## G 칸: 숨의 주기만 제 값이고 배율은 기본, 맞은 머리는 비워 둔다, 쳐내진 팔은 칼만 새 그림이고 소매 · 주먹은 올린 팔의 것(8509 합성 갈래).
func _gem_check_g(errs: Array[String], art: OpponentArt) -> void:
	if not is_equal_approx(art.idle_breath_period, GEM_BREATH_PERIOD):
		errs.append("idle_breath_period %.3f (기대 %.3f)" % [art.idle_breath_period, GEM_BREATH_PERIOD])
	if not is_equal_approx(art.idle_breath_scale, 1.0):
		errs.append("idle_breath_scale %.2f (기대 1)" % art.idle_breath_scale)
	if art.head_hit != null:
		errs.append("head_hit이 비어 있지 않다")
	var up: ArmArt = null
	for arm_art in art.arm_arts:
		if arm_art.key == &"armUp":
			up = arm_art
	var knocked: ArmArt = art.arm_knocked
	if knocked == null or knocked.key != &"armKnocked" or knocked.layers.size() != 3 or up == null or up.layers.size() != 3:
		errs.append("arm_knocked가 없거나 열쇠 · 층 수가 다르다")
		return
	if knocked.layers[0].texture == null or knocked.layers[0].texture.resource_path != GEM_ART_DIR + "arm_knocked_sword.png":
		errs.append("arm_knocked 첫 층이 쳐내진 칼이 아니다")
	if knocked.layers[1].texture != up.layers[1].texture or knocked.layers[2].texture != up.layers[2].texture:
		errs.append("arm_knocked의 소매 · 주먹 층이 올린 팔의 것이 아니다(합성 갈래)")
