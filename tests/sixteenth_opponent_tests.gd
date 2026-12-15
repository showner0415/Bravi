extends RefCounted
## T457 · T458: 열여섯째 상대 디아만테(계획 104, 결정 2831~2842). 데이터의 틀 · 합 세기의 꼴.
## 몸은 제 몸이다(104b — T801이 그림 데이터를 본다). 로드한 자원은 고치지 않는다(사본만).
## 봇 단계 · 연습 화면 장은 이 파일 밖이다(C3 · C4).

const Fourth := preload("res://tests/fourth_opponent_tests.gd")
const Style := preload("res://tests/style_tests.gd")
const Tenth := preload("res://tests/tenth_opponent_tests.gd")
const Thirteenth := preload("res://tests/thirteenth_opponent_tests.gd")
const Borrowed := preload("res://tests/borrowed_hands.gd")
const HabitT := preload("res://tests/habit_tests.gd")
const Stage6 := preload("res://tests/stage6_tests.gd")
const Bot := preload("res://tests/duel_bots.gd")

const DIAMANTE_PATH := "res://data/opponents/opponent_16.tres"
const ZANOBI_PATH := "res://data/opponents/opponent_15.tres"
const BARTOLO_PATH := "res://data/opponents/opponent_01.tres"
const UGO_PATH := "res://data/opponents/opponent_14.tres"
const BASTIANO_PATH := "res://data/opponents/opponent_10.tres"
const ROSANNA_PATH := "res://data/opponents/opponent_11.tres"
const FERRUCCIO_PATH := "res://data/opponents/opponent_12.tres"
const MARZIA_PATH := "res://data/opponents/opponent_13.tres"
const CORNELIA_ART_PATH := "res://data/opponents/cornelia_art.tres"
const DIAMANTE_ART_PATH := "res://data/opponents/diamante_art.tres"
const WEAPON_PATH := "res://data/weapons/rapier.tres"
const RULES_PATH := "res://data/duel_rules.tres"
const STYLE_NAME := "합 세기"
## 고유 색(결정 2831): 진달래빛.
const SIG_COLOR := Color(1.0, 0.1, 0.85, 1.0)
## 버릇 반응의 색: 바르톨로 왼쪽 베기의 기본 색(주황).
const HABIT_COLOR := Color(1.0, 0.75, 0.2, 1.0)
const FROM_DAYS: Array[int] = [129, 150, 171, 192]
## 단마다의 공격 이름(결정 2835). 순서는 상관없다. 찌르고 베기는 어느 단에도 없다.
const TIER_NAMES := [
	["찌르기", "왼쪽 베기", "오른쪽 베기", "큰 베기", "합 세기"],
	["찌르기", "왼쪽 베기", "오른쪽 베기", "큰 베기", "합 세기"],
	["찌르기", "왼쪽 베기", "오른쪽 베기", "큰 베기", "합 세기", "겹찌르기"],
	["찌르기", "왼쪽 베기", "오른쪽 베기", "큰 베기", "합 세기", "겹찌르기"],
	["찌르기", "왼쪽 베기", "오른쪽 베기", "큰 베기", "합 세기", "겹찌르기"],
]
## 1단 고유 길의 줄(style_tests.gd `_row`의 꼴 — 결정 2841 T457 ⑥). 사다리가 값을 바꾸면 이 줄도 바꾼다.
const FIRST_ROWS := [
	"합 세기 d1 t1.40 r1.00 b0 h[1] > d0 t0.70 h[1] > d1 t0.70 h[1]",
	"합 세기 d1 t1.40 r1.00 b0 h[1] > d2 t0.70 h[1] > d1 t0.70 h[1]",
	"합 세기 d0 t1.40 r1.00 b0 h[0] > d1 t0.70 h[1] > d0 t0.70 h[0]",
	"합 세기 d2 t1.40 r1.00 b0 h[2] > d1 t0.70 h[1] > d2 t0.70 h[2]",
]
## 고유 색의 문턱 — tests/style_tests.gd t114_style_colors 덩어리 안에만 있어 같은 값으로 옮겼다(fifteenth_opponent_tests.gd와 같다).
const MIN_STATE_DIST := 0.35
const MIN_HUE_GAP := 0.06
const MIN_OWN_DIST := 0.25
## 결정 2833: 모든 고유 길의 예비 · 걸음의 예비 · 끝 빈틈 · 뿌리의 무게. 단마다 길의 수.
const LANE_TELL := 1.4
const STEP_TELL := 0.7
const LANE_RECOVERY := 1.0
const ROOT_WEIGHT := 3.0
const WANT_LANES: Array[int] = [4, 7, 7, 7, 7]
## 결정 2836: 버릇 "한 걸음".
const HABIT_NAME := "한 걸음"
const HABIT_HINT := "물러선다"
const HABIT_DESCRIPTION := "제 칼이 세 합 내리 막히면 한 걸음 물러서며 왼 아래를 벤다 — 그사이 맞으면 셈은 처음부터, 막고 따라붙어라"
const HABIT_TELL := 1.4
const HABIT_RECOVERY := 1.3
const HABIT_COUNT := 3
const EPS := 1e-4
## 코어의 t가 1/60초 단위라 T164와 같은 폭.
const TIME_TOL := 0.04
const DELTA := 1.0 / 60.0
const PARRIED_BONUS := 0.85
## T458 ②: 고유 예비 수 · 길마다의 바닥 · 시드 수 · 받아넘기는 판의 시드 수 · 셈 판의 시드 수. 1 · 4 · 5단.
const TELL_COUNT := 80
const TELL_FLOOR := 3
const TELL_SEEDS := 12
const PARRY_SEEDS := 2
const COUNT_SEEDS := 6
const MEASURE_TIERS: Array[int] = [0, 3, 4]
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


func list(tree: SceneTree) -> Array:
	_tree = tree
	return [
		{"id": "T457", "name": "열여섯째 상대: 이름 · 갈래 · 제 몸 · 판정 값이 바르톨로와 같다 · 단 다섯 · 큰 베기는 가방 한 장 · 버릇 하나 · T113 · T114", "fn": t457_sixteenth_opponent},
		{"id": "T458", "name": "합 세기의 꼴: 늘 셋 · 예비 1.4 · 박 0.7 · 둘째는 다른 줄 · 셋째는 첫째의 줄로 · 1~3단 같은 칸 · 4단 셋째 높이 · 5단 둘째 높이 · 빈틈 1.0 · 예비 시작에 다 보임 · 쥐면 막힘 · 받아넘기면 크게 열림 · 고른 뽑힘 · 세 합이면 한 걸음 · 맞으면 셈이 처음부터", "fn": t458_counting_swords},
		{"id": "T801", "name": "디아만테의 그림 데이터: 제 몸 · 애셋 크기 · 팔 그림 열쇠 · 칼끝 · 윤곽선 · 몸의 식 · 숨 칸 · 표찰의 크기", "fn": t801_diamante_art},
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


# ================================================================ T457 데이터

func t457_sixteenth_opponent() -> String:
	var errs: Array[String] = []
	var bartolo := _load_opponent(BARTOLO_PATH)
	var dia := _load_opponent(DIAMANTE_PATH)
	if dia == null or bartolo == null:
		return "opponent_16.tres나 opponent_01.tres가 로드되지 않는다"
	# ① 이름 · 갈래 · 제 몸(104b).
	if dia.display_name != "디아만테" or dia.style_name != STYLE_NAME:
		errs.append("이름 '%s' · 갈래 '%s'" % [dia.display_name, dia.style_name])
	if dia.art == null or dia.art.resource_path != DIAMANTE_ART_PATH:
		errs.append("몸이 제 몸(diamante_art.tres)이 아니다 (%s)" % ("없음" if dia.art == null else dia.art.resource_path))
	if Stage6.ART_PENDING.has("opponent_16.tres"):
		errs.append("stage6_tests.gd ART_PENDING에 opponent_16.tres가 남아 있다(104b가 비웠다)")
	# ② 단 다섯 · 날.
	if dia.tier_count() != 5 or dia.tiers.size() != FROM_DAYS.size():
		errs.append("단 %d개 (기대 5)" % dia.tier_count())
	else:
		for i in FROM_DAYS.size():
			if dia.tiers[i].from_day != FROM_DAYS[i]:
				errs.append("%d단의 날 %d (기대 %d)" % [i + 2, dia.tiers[i].from_day, FROM_DAYS[i]])
	var day_tiers := [dia.tier_for_day(128), dia.tier_for_day(129), dia.tier_for_day(149), dia.tier_for_day(150), dia.tier_for_day(170), dia.tier_for_day(171), dia.tier_for_day(191), dia.tier_for_day(192), dia.tier_for_day(400)]
	if day_tiers != [0, 1, 1, 2, 2, 3, 3, 4, 4]:
		errs.append("날이 단을 못 고른다 (128 · 129 · 149 · 150 · 170 · 171 · 191 · 192 · 400 → %s)" % str(day_tiers))
	if dia.style_label(1) != "디아만테 · 합 세기" or dia.style_label(129) != "디아만테 · 합 세기 2단" or dia.style_label(400) != "디아만테 · 합 세기 5단":
		errs.append("style_label '%s' · '%s' · '%s'" % [dia.style_label(1), dia.style_label(129), dia.style_label(400)])
	# ③ 단마다의 공격 이름.
	var lists := _s._tier_lists(dia)
	if lists.size() != TIER_NAMES.size():
		errs.append("단의 목록 %d개 (기대 %d)" % [lists.size(), TIER_NAMES.size()])
	else:
		for i in lists.size():
			var got := _names_of(lists[i])
			var want := _sorted(TIER_NAMES[i])
			if str(got) != str(want):
				errs.append("%d단의 공격 %s (기대 %s)" % [i + 1, str(got), str(want)])
	for atk in Borrowed.tier_attacks(dia):
		if atk.attack_name == "찌르고 베기":
			errs.append("찌르고 베기를 쓴다(결정 2835 — 어느 단에도 없다)")
			break
	# ④ 공격 · 단 · 버릇 · 그림 · 포즈를 뺀 판정 값이 바르톨로와 같다(T453 ④의 줄 그대로).
	_f._compare(bartolo, dia, "opponent", errs, Fourth.FREE_FIELDS + ["attacks", "habits"] + Fourth.SWORD_FIELDS)
	# ⑤ 기본 사본(단발 셋 · 큰 베기 · 겹찌르기).
	_th._check_base_copies(errs, bartolo, dia)
	# ⑥ 1단 고유 길의 줄.
	var rows := _s._first_tier_rows(dia)
	if rows != FIRST_ROWS:
		errs.append("1단 고유 길 %s (기대 %s)" % [str(rows), str(FIRST_ROWS)])
	# ⑦ 버릇 하나.
	_check_habit_shape(errs, dia)
	# ⑧ T113.
	_ten._limit_errors(errs, dia)
	# ⑨ T114.
	_color_errors(errs, dia)
	return _ok(errs)


## 버릇의 꼴: 연속 막힘 · 셈 3 · 맞아도 안 끊김 · 단발 왼 아래 · 빠지기. 단발이라 1656a는 걸지 않는다(habit_tests.gd 776행의 조건 — 사슬 버릇에만 건다).
func _habit_errors(habit: HabitData) -> Array[String]:
	var out: Array[String] = []
	if habit.trigger != HabitData.Trigger.BLOCKED_STREAK or habit.count != HABIT_COUNT or habit.reset_on_touched or habit.part != -1 or habit.response == null:
		out.append("버릇이 연속 막힘 · 셈 3 · reset_on_touched 거짓이 아니다 (트리거 %d · 셈 %d · 부위 %d · 맞음 끊김 %s)" % [habit.trigger, habit.count, habit.part, habit.reset_on_touched])
		return out
	if habit.description != HABIT_DESCRIPTION:
		out.append("버릇의 description '%s'" % habit.description)
	var react := habit.response
	if react.attack_name != HABIT_NAME or react.tell_hint != HABIT_HINT:
		out.append("버릇 반응의 이름 '%s' · 귀띔 '%s'" % [react.attack_name, react.tell_hint])
	if not react.withdraw:
		out.append("버릇 반응이 withdraw가 아니다(물러서야 한 걸음이다)")
	if react.shove or react.signature or react.needs_raised_guard or react.is_big or react.dive or react.sweep or react.feint or react.meet_after > 0.0 or not react.cover_columns.is_empty() or react.mark_shape != &"":
		out.append("버릇 반응이 shove · signature · 올려 막기 · 큰 공격 · 뛰어들기 · 휩쓸기 · 헛손질 · 맞받음 · 송곳 가림 · 고리의 꼴 가운데 하나를 갖는다")
	if absf(react.tell_time - HABIT_TELL) > EPS or absf(react.recovery_time - HABIT_RECOVERY) > EPS or not react.chain.is_empty():
		out.append("버릇 반응의 예비 %.2f · 빈틈 %.2f · 걸음 %d개 (기대 1.4 · 1.3 · 걸음 없음)" % [react.tell_time, react.recovery_time, react.chain.size()])
	if not react.pose_color.is_equal_approx(HABIT_COLOR):
		out.append("버릇 반응의 색 %s (기대 기본 주황)" % str(react.pose_color))
	var cells: Array = _habit_t.route_cells(react)
	if str(cells) != "[[0, [2]]]":
		out.append("버릇 반응의 칸 줄 %s (기대 [[0, [2]]])" % str(cells))
	return out


func _check_habit_shape(errs: Array[String], dia: OpponentData) -> void:
	if dia.habits.size() != 1:
		errs.append("버릇 %d개 (기대 1)" % dia.habits.size())
		return
	var habit: HabitData = dia.habits[0]
	errs.append_array(_habit_errors(habit))
	if habit.response == null:
		return
	var cells: Array = _habit_t.route_cells(habit.response)
	for path in Borrowed.opponent_paths():
		if path == DIAMANTE_PATH:
			continue
		var other := _load_opponent(path)
		for other_habit: HabitData in other.habits:
			if other_habit.response == null or other_habit.trigger != habit.trigger or other_habit.part != habit.part or other_habit.count != habit.count:
				continue
			if str(_habit_t.route_cells(other_habit.response)) == str(cells):
				errs.append("버릇이 %s의 버릇과 (트리거 · 부위 · 셈 · 칸 줄)이 모두 같다" % other.display_name)


## T114(style_tests.gd t114_style_colors)의 한 상대분: 고유 색 하나 = 진달래빛, 기본 길 · 버릇은 기본 색 셋, 상태 색 · 초록 · 기본 색과의 거리, 색상 차, 열다섯 상대의 고유 색과의 거리.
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
		errs.append("%s: 고유 색 %s가 진달래빛 %s가 아니다" % [label, str(mine), str(SIG_COLOR)])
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
	print("  INFO T457 기본 색과의 색상 차 %s: %s%s" % [label, " · ".join(PackedStringArray(base_gaps)), " (둘째 표지 필요)" if near_base else ""])
	print("  INFO T457 색상 차 %s(%s): %s" % [label, opp.style_name, " · ".join(PackedStringArray(gaps))])
	if near_base:
		errs.append("%s: 고유 색이 기본 색과 같은 줄기다(진달래빛은 멀어야 한다)" % label)
	var others: Array[String] = []
	others.append_array(Style.OPPONENT_PATHS)
	others.append(BASTIANO_PATH)
	others.append(ROSANNA_PATH)
	others.append(FERRUCCIO_PATH)
	others.append(MARZIA_PATH)
	others.append(UGO_PATH)
	others.append(ZANOBI_PATH)
	for path in others:
		var other_opp := _load_opponent(path)
		for atk: AttackData in other_opp.attacks:
			if atk.signature:
				var other_dist: float = _s._rgb_dist(mine, atk.pose_color)
				print("  INFO T457 고유 색 거리 %s: %.3f" % [other_opp.display_name, other_dist])
				if other_dist < MIN_OWN_DIST:
					errs.append("%s의 고유 색이 %s의 것과 %.3f (%.2f 이상)" % [label, other_opp.display_name, other_dist, MIN_OWN_DIST])
				break


# ================================================================ T458 합 세기의 꼴

func t458_counting_swords() -> String:
	var errs: Array[String] = []
	var dia := _load_opponent(DIAMANTE_PATH)
	if dia == null:
		return "opponent_16.tres가 로드되지 않는다"
	# ① 데이터.
	var lists := _s._tier_lists(dia)
	if lists.size() != WANT_LANES.size():
		return "단의 목록 %d개 (기대 %d)" % [lists.size(), WANT_LANES.size()]
	for k in lists.size():
		for text in _tier_errors(lists[k], k):
			_add(errs, "[① %d단] %s" % [k + 1, text])
	# ③ 어김 단언(사본).
	_check_bent(errs, dia, lists)
	# ② 코어로 잰다(1 · 4 · 5단).
	for k in MEASURE_TIERS:
		_measure_tier(errs, dia, k)
	return _ok(errs)


## 한 단의 고유 공격: 하나이고 뿌리는 가운데 첫째 칸 (1,[1]) · 무게 3, 길의 수가 표와 같고 길마다 꼴대로다.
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
	if int(root.direction) != 1 or str(root.heights) != "[1]":
		out.append("고유 뿌리의 첫째 칸이 (1,[1])이 아니다 (방향 %d · 높이 %s)" % [int(root.direction), str(root.heights)])
	if absf(root.weight - ROOT_WEIGHT) > EPS:
		out.append("고유 뿌리의 무게 %.2f (기대 %.2f)" % [root.weight, ROOT_WEIGHT])
	var lanes := _s._routes(root)
	if lanes.size() != WANT_LANES[k]:
		out.append("길 %d개 (기대 %d)" % [lanes.size(), WANT_LANES[k]])
	for lane: AttackData in lanes:
		out.append_array(_lane_errors(lane, k))
	return out


## 4 · 5단에서 뽑는 높이의 목록: 오른 줄은 오른 상단 (2,0)을 쓰지 않는다(1971).
func _pick_heights(direction: int) -> Array[int]:
	if direction == 2:
		return [1, 2]
	return [0, 1, 2]


## 한 길(뿌리 · 변주)의 꼴: 타격 셋, 둘째는 다른 줄 · 셋째는 첫째의 줄, 단마다의 높이.
func _lane_errors(lane: AttackData, k: int) -> Array[String]:
	var out: Array[String] = []
	var strikes := _s._strike_list(lane)
	var where := "방향 %d · 높이 %s · 타격 %d개" % [int(lane.direction), str(lane.heights), strikes.size()]
	if lane.attack_name != STYLE_NAME or not lane.signature:
		out.append("%s: 이름 '%s' · signature %s" % [where, lane.attack_name, lane.signature])
	if absf(lane.tell_time - LANE_TELL) > EPS:
		out.append("%s: 예비 %.2f (기대 %.2f)" % [where, lane.tell_time, LANE_TELL])
	if absf(lane.recovery_time - LANE_RECOVERY) > EPS:
		out.append("%s: 끝 빈틈 %.2f (기대 %.2f)" % [where, lane.recovery_time, LANE_RECOVERY])
	if not lane.pose_color.is_equal_approx(SIG_COLOR):
		out.append("%s: 색 %s (기대 진달래빛)" % [where, str(lane.pose_color)])
	if lane.tell_hint != "":
		out.append("%s: 고유 길에 귀띔이 있다 '%s'" % [where, lane.tell_hint])
	if not lane.cover_columns.is_empty() or lane.mark_shape != &"":
		out.append("%s: 송곳 가림 · 고리의 꼴을 갖는다" % where)
	for s in strikes:
		if s.is_big or s.needs_raised_guard or s.sweep or s.dive or s.feint or s.withdraw or s.shove or s.meet_after > 0.0:
			out.append("%s: 큰 공격 · 올려 막기 · 휩쓸기 · 뛰어들기 · 헛손질 · 빠지기 · 밀치기 · 맞받음 가운데 하나가 있다" % where)
			break
	for s in strikes:
		if int(s.direction) == 2 and s.heights.has(0):
			out.append("%s: 오른 상단 (2,0)이 있다(1971)" % where)
			break
	if strikes.size() != 3:
		out.append("%s: 타격 %d개 (기대 3)" % [where, strikes.size()])
		return out
	for i in range(1, 3):
		if absf(strikes[i].tell_time - STEP_TELL) > EPS:
			out.append("%s: %d번째 걸음의 예비 %.2f (기대 %.2f)" % [where, i + 1, strikes[i].tell_time, STEP_TELL])
		if absf(strikes[i].recovery_time) > EPS:
			out.append("%s: %d번째 걸음의 빈틈 %.2f (기대 0)" % [where, i + 1, strikes[i].recovery_time])
	if int(strikes[1].direction) == int(strikes[0].direction):
		out.append("%s: 둘째의 방향이 첫째와 같다" % where)
	if int(strikes[2].direction) != int(strikes[0].direction):
		out.append("%s: 셋째의 방향이 첫째와 다르다" % where)
	if strikes[0].heights.size() != 1:
		out.append("%s: 첫째의 높이가 하나가 아니다 (%s)" % [where, str(strikes[0].heights)])
	# 둘째의 높이: 5단만 뽑는다. 셋째의 높이: 1~3단은 첫째와 같은 칸, 4 · 5단은 뽑는다.
	var want_second: Array[int] = [1]
	if k == 4:
		want_second = _pick_heights(int(strikes[1].direction))
	elif strikes[1].heights.size() != 1:
		out.append("%s: 둘째의 높이가 하나가 아니다 (%s)" % [where, str(strikes[1].heights)])
	if k == 4 and str(strikes[1].heights) != str(want_second):
		out.append("%s: 5단 둘째의 높이 %s (기대 %s)" % [where, str(strikes[1].heights), str(want_second)])
	var want_third: Array[int] = []
	for h in strikes[0].heights:
		want_third.append(int(h))
	if k >= 3:
		want_third = _pick_heights(int(strikes[2].direction))
	if str(strikes[2].heights) != str(want_third):
		out.append("%s: 셋째의 높이 %s (기대 %s)" % [where, str(strikes[2].heights), str(want_third)])
	return out


## ③ 어김 단언: 로드한 길을 사본으로 비틀어 ①이 잡는지 본다.
func _check_bent(errs: Array[String], dia: OpponentData, lists: Array) -> void:
	var lanes2 := _s._routes(_find_root(lists[1]))
	var src: AttackData = lanes2[1]
	if src.chain.size() != 2:
		errs.append("[③] 어김 단언의 바탕 길이 걸음 둘이 아니다")
		return
	# 걸음을 0.65로 바꾼 사본.
	var slow := src.duplicate() as AttackData
	var slow_step := (src.chain[0] as AttackData).duplicate() as AttackData
	slow_step.tell_time = 0.65
	var slow_steps: Array[Resource] = [slow_step, src.chain[1]]
	slow.chain = slow_steps
	if not _has_text(_lane_errors(slow, 1), "걸음의 예비 0.65"):
		errs.append("[③] 걸음을 0.65로 바꾼 사본을 ①이 못 잡는다")
	# 넷째 타격을 붙인 사본.
	var longer := src.duplicate() as AttackData
	var longer_steps: Array[Resource] = [src.chain[0], src.chain[1], src.chain[1]]
	longer.chain = longer_steps
	if not _has_text(_lane_errors(longer, 1), "타격 4개"):
		errs.append("[③] 넷째 타격을 붙인 사본을 ①이 못 잡는다")
	# 둘째를 첫째와 같은 줄로 바꾼 사본.
	var same_second := src.duplicate() as AttackData
	var same_step := (src.chain[0] as AttackData).duplicate() as AttackData
	same_step.direction = src.direction
	var same_steps: Array[Resource] = [same_step, src.chain[1]]
	same_second.chain = same_steps
	if not _has_text(_lane_errors(same_second, 1), "둘째의 방향이 첫째와 같다"):
		errs.append("[③] 둘째를 첫째와 같은 줄로 바꾼 사본을 ①이 못 잡는다")
	# 셋째를 다른 줄로 바꾼 사본.
	var other_third := src.duplicate() as AttackData
	var third_step := (src.chain[1] as AttackData).duplicate() as AttackData
	var other_dir: int = (int(src.direction) + 2) % 3
	third_step.direction = other_dir as DuelTypes.Direction
	var third_steps: Array[Resource] = [src.chain[0], third_step]
	other_third.chain = third_steps
	if not _has_text(_lane_errors(other_third, 1), "셋째의 방향이 첫째와 다르다"):
		errs.append("[③] 셋째를 다른 줄로 바꾼 사본을 ①이 못 잡는다")
	# (2,0)을 넣은 사본.
	var top := src.duplicate() as AttackData
	var top_step := (src.chain[0] as AttackData).duplicate() as AttackData
	top_step.direction = DuelTypes.Direction.RIGHT
	var top_heights: Array[int] = [0]
	top_step.heights = top_heights
	var top_steps: Array[Resource] = [top_step, src.chain[1]]
	top.chain = top_steps
	if not _has_text(_lane_errors(top, 1), "(2,0)"):
		errs.append("[③] (2,0)을 넣은 사본을 ①이 못 잡는다")
	# 4단 뿌리 예비를 1.3으로 줄인 사본.
	var short_root := _find_root(lists[3]).duplicate() as AttackData
	short_root.tell_time = 1.3
	if not _has_text(_lane_errors(short_root, 3), "예비 1.30"):
		errs.append("[③] 4단 뿌리 예비를 1.3으로 줄인 사본을 ①이 못 잡는다")
	# 버릇의 withdraw를 끈 사본은 T457 ⑦의 검사 함수가 잡는다.
	var habit := (dia.habits[0] as HabitData).duplicate() as HabitData
	var react := habit.response.duplicate() as AttackData
	react.withdraw = false
	habit.response = react
	if not _has_text(_habit_errors(habit), "withdraw가 아니다"):
		errs.append("[③] 버릇의 withdraw를 끈 사본을 T457 ⑦의 검사가 못 잡는다")


# ---------------------------------------------------------------- 봇 판

func _parry_fn(_atk: AttackData, _index: int) -> StringName:
	return &"parry"


## (마) 둘째 공격(index 2)만 막지 않는 봇: 맞은 STRIKE가 셈을 0으로 하는지 본다.
func _second_none_fn(_atk: AttackData, index: int) -> StringName:
	return &"none" if index == 2 else &"hold"


## 상대 사본 하나로 한 판을 돈다. stop_tells > 0이면 고유 예비가 그만큼 되었을 때 멈춘다.
func _run(opp: OpponentData, cfg: Dictionary, seed_value: int, stop_tells: int) -> DuelCore:
	var rng := RandomNumberGenerator.new()
	rng.seed = seed_value
	var weapon := load(WEAPON_PATH) as WeaponData
	var rules := load(RULES_PATH) as DuelRules
	var core := DuelCore.new()
	var none: Array[CommissionCondition] = []
	core.setup(rules, weapon, opp, rng, none, false)
	_core = core
	_tells = 0
	core.event.connect(_on_event)
	var bot := Bot.new(core, cfg)
	core.step(1)
	while not core.ended and core.time < rules.time_limit + 10.0:
		core.tick(DELTA)
		bot.update()
		if stop_tells > 0 and _tells >= stop_tells:
			break
	return core


func _on_event(ev: Dictionary) -> void:
	if ev["type"] != DuelRecord.TELL_START:
		return
	var atk := ev["attack"] as AttackData
	if atk != null and atk.signature and not bool(ev["is_habit"]):
		_tells += 1


## 한 판의 기록을 예비 하나씩의 묶음으로 자른다: 예비 이벤트 · 길 · 그 예비의 STRIKE들 · 예비와 STRIKE마다의 간격(기록의 DISTANCE를 따라 센다 — 이벤트는 틱 끝에 흘러 코어의 지금 값을 못 믿는다).
func _episodes(core: DuelCore) -> Array[Dictionary]:
	var out: Array[Dictionary] = []
	var cur: Dictionary = {}
	var dist: int = DuelTypes.Distance.FAR
	for ev: Dictionary in core.record.events:
		match ev["type"]:
			DuelRecord.DISTANCE:
				dist = int(ev["distance"])
			DuelRecord.TELL_START:
				if not cur.is_empty():
					out.append(cur)
				cur = {"tell": ev, "lane": ev["attack"], "strikes": [], "dists": [], "tell_dist": dist}
			DuelRecord.STRIKE:
				if not cur.is_empty():
					var strikes: Array = cur["strikes"]
					strikes.append(ev)
					var dists: Array = cur["dists"]
					dists.append(dist)
	if not cur.is_empty():
		out.append(cur)
	return out


## 단 하나를 잰다: 쥐는 판 (가) (나) (바) (사) · 받아넘기는 판 (다) · 셈 판 (라) (마). (아)는 단마다 한 번 이상 일어났는지.
func _measure_tier(errs: Array[String], dia: OpponentData, k: int) -> void:
	var label := "%d단" % (k + 1)
	var tiered := dia.at_tier(k)
	var root := _find_root(tiered.attacks)
	if root == null:
		errs.append("[② %s] 고유 뿌리가 없다" % label)
		return
	var lanes := _s._routes(root)
	# drill()은 버릇 · 가방을 비워 고유 길만 돌린다 — (라) (마)는 그것이 필요해 사본을 따로 만든다.
	var drill := tiered.drill(root)
	drill.opening_chance = 1.0
	drill.idle_time_min = 1.0
	drill.idle_time_max = 1.0
	var st := {"beat": 0, "block": 0, "parry": 0, "see": 0, "count": 0, "step": 0, "reset": 0}
	var counts := _hold_runs(errs, label, drill, lanes, st)
	_parry_runs(errs, label, drill, st)
	var full := tiered.duplicate() as OpponentData
	full.opening_chance = 1.0
	full.idle_time_min = 1.0
	full.idle_time_max = 1.0
	_count_runs(errs, label, full, st)
	# (아) 단마다 (가)~(마)가 한 번 이상 일어났다.
	var need := [
		["beat", "(가) 고른 박(1.4 · 0.7 · 0.7)"],
		["block", "(나) 막힌 마지막 타격 뒤 빈틈 1.0"],
		["parry", "(다) 받아넘긴 마지막 타격 뒤 빈틈 1.0 + 0.85"],
		["see", "(바) 예비 시작의 높이"],
		["count", "(라) 세 합 뒤의 한 걸음"],
		["step", "(라) 교전에서 막힌 한 걸음의 물러섬 · 빈틈 1.3"],
		["reset", "(마) 맞은 뒤 셈이 처음부터"],
	]
	for row: Array in need:
		if int(st[row[0]]) < 1:
			errs.append("[② %s 아] %s가 한 번도 없다" % [label, row[1]])
	for i in lanes.size():
		if counts[i] < TELL_FLOOR:
			errs.append("[② %s 사] 길 %d(방향 %d · 높이 %s · 타격 %d개)가 %d번 (바닥 %d)" % [label, i, int(lanes[i].direction), str(lanes[i].heights), lanes[i].chain.size() + 1, counts[i], TELL_FLOOR])
	print("  INFO T458 %s 박 %d · 막힘 %d · 받아넘김 %d · 높이 확인 %d · 한 걸음 %d(물러섬 %d) · 끊김 %d" % [label, st["beat"], st["block"], st["parry"], st["see"], st["count"], st["step"], st["reset"]])
	print("  INFO T458 %s 길별 예비 수 %s" % [label, str(counts)])


## 쥐는 봇(guard_fn 없음 = hold): (가) 고른 박 · (나) 막힌 마지막 타격 뒤 빈틈 · (바) 예비 시작에 다 보임 · (사) 길별 수. 길별 수를 돌려준다.
func _hold_runs(errs: Array[String], label: String, opp: OpponentData, lanes: Array[AttackData], st: Dictionary) -> Array[int]:
	var counts: Array[int] = []
	for i in lanes.size():
		counts.append(0)
	var seen := 0
	for seed_value in range(1, TELL_SEEDS + 1):
		if seen >= TELL_COUNT:
			break
		var core := _run(opp, {}, seed_value, TELL_COUNT - seen + 1)
		for ep: Dictionary in _episodes(core):
			var lane := ep["lane"] as AttackData
			if seen < TELL_COUNT:
				var index := lanes.find(lane)
				if index < 0:
					_add(errs, "[② %s 사] 뽑힌 길이 이 단의 길 목록에 없다 (방향 %d · 높이 %s)" % [label, int(lane.direction), str(lane.heights)])
				else:
					counts[index] += 1
					seen += 1
			_check_tell_heights(errs, label, ep, lane, st)
			_check_beat_block(errs, label, ep, lane, st)
	if seen < TELL_COUNT:
		errs.append("[② %s] 고유 예비가 %d번뿐이다 (기대 %d)" % [label, seen, TELL_COUNT])
	return counts


## (바) 예비 시작의 heights가 길의 타격 수와 같은 길이이고 칸마다 그 타격의 높이 목록 안이다.
func _check_tell_heights(errs: Array[String], label: String, ep: Dictionary, lane: AttackData, st: Dictionary) -> void:
	var strikes := _s._strike_list(lane)
	var picked: Array = (ep["tell"] as Dictionary)["heights"]
	if picked.size() != strikes.size():
		_add(errs, "[② %s 바] 뽑힌 높이 %d개 (타격 %d개)" % [label, picked.size(), strikes.size()])
		return
	for j in strikes.size():
		if not strikes[j].heights.has(int(picked[j])):
			_add(errs, "[② %s 바] 예비 시작의 %d번째 높이 %d (길의 높이 %s)" % [label, j + 1, int(picked[j]), str(strikes[j].heights)])
			return
	st["see"] += 1


## (가) · (나): 끝까지 간 판(마지막 STRIKE가 길의 끝)에서 모두 막힌 것만 견준다 — 박은 교전일 때만(밀착은 close_tell_multiplier가 곱해진다).
func _check_beat_block(errs: Array[String], label: String, ep: Dictionary, lane: AttackData, st: Dictionary) -> void:
	var strikes: Array = ep["strikes"]
	if strikes.is_empty():
		return
	var last: Dictionary = strikes[strikes.size() - 1]
	if float(last["next_strike"]) >= 0.0:
		return
	for strike: Dictionary in strikes:
		if int(strike["result"]) != DuelTypes.StrikeResult.BLOCKED:
			return
	var tell_t := float((ep["tell"] as Dictionary)["t"])
	var want := _s._strike_list(lane).size()
	if strikes.size() != want:
		_add(errs, "[② %s 가] t %.2f 모두 막힌 판의 타격이 %d개 (기대 %d)" % [label, tell_t, strikes.size(), want])
		return
	var dists: Array = ep["dists"]
	var engaged := int(ep["tell_dist"]) == DuelTypes.Distance.ENGAGE
	for d in dists:
		if int(d) != DuelTypes.Distance.ENGAGE:
			engaged = false
	if engaged:
		var gaps: Array[float] = [float((strikes[0] as Dictionary)["t"]) - tell_t, float((strikes[1] as Dictionary)["t"]) - float((strikes[0] as Dictionary)["t"]), float((strikes[2] as Dictionary)["t"]) - float((strikes[1] as Dictionary)["t"])]
		var wants: Array[float] = [LANE_TELL, STEP_TELL, STEP_TELL]
		var good := true
		for i in 3:
			if absf(gaps[i] - wants[i]) > TIME_TOL:
				_add(errs, "[② %s 가] t %.2f %d번째 박 %.2f (기대 %.2f)" % [label, tell_t, i + 1, gaps[i], wants[i]])
				good = false
		if good:
			st["beat"] += 1
	for j in 2:
		if not is_zero_approx(float((strikes[j] as Dictionary)["recovery"])):
			_add(errs, "[② %s 나] t %.2f 걸음 타격의 회수 %.2f (기대 0)" % [label, tell_t, float((strikes[j] as Dictionary)["recovery"])])
	if last.has("leg_bonus") or bool(last["closed"]) or bool(last["braced"]):
		return
	if absf(float(last["recovery"]) - LANE_RECOVERY) > TIME_TOL:
		_add(errs, "[② %s 나] t %.2f 마지막 타격의 회수 %.2f (기대 %.2f)" % [label, tell_t, float(last["recovery"]), LANE_RECOVERY])
	else:
		st["block"] += 1


## (다) 받아넘기는 봇(어긋남 0): 끝까지 간 판의 마지막 타격이 패리이고 안 열린 것이 아니면 회수 1.0 + 0.85.
func _parry_runs(errs: Array[String], label: String, opp: OpponentData, st: Dictionary) -> void:
	var cfg: Dictionary = {"guard_fn": _parry_fn, "step_fn": _parry_fn}
	for seed_value in range(1, PARRY_SEEDS + 1):
		var core := _run(opp, cfg, seed_value, 12)
		for ep: Dictionary in _episodes(core):
			var strikes: Array = ep["strikes"]
			if strikes.is_empty():
				continue
			var last: Dictionary = strikes[strikes.size() - 1]
			if float(last["next_strike"]) >= 0.0:
				continue
			var tell_t := float((ep["tell"] as Dictionary)["t"])
			if int(last["result"]) != DuelTypes.StrikeResult.PARRIED:
				_add(errs, "[② %s 다] t %.2f 받아넘긴 마지막 타격이 패리가 아니다 (결과 %s)" % [label, tell_t, str(last["result"])])
				continue
			if last.has("leg_bonus") or bool(last["closed"]):
				continue
			var want := LANE_RECOVERY + PARRIED_BONUS
			if absf(float(last["recovery"]) - want) > TIME_TOL:
				_add(errs, "[② %s 다] t %.2f 패리한 마지막 타격의 회수 %.2f (기대 %.2f)" % [label, tell_t, float(last["recovery"]), want])
			else:
				st["parry"] += 1


## (라) (마) 셈 판: 사본(버릇 · 가방을 그대로 둔 것)을 쥐는 봇으로 돌린다 — 물러선 뒤 교전으로 돌아오게 want_distance를 건다. (마)는 둘째 공격만 막지 않는 봇.
func _count_runs(errs: Array[String], label: String, full: OpponentData, st: Dictionary) -> void:
	var hold_cfg: Dictionary = {"want_distance": DuelTypes.Distance.ENGAGE}
	for seed_value in range(1, COUNT_SEEDS + 1):
		if int(st["count"]) >= 2 and int(st["step"]) >= 2:
			break
		var core := _run(full, hold_cfg, seed_value, 0)
		_count_walk(errs, label, core, st, false)
	var reset_cfg: Dictionary = {"guard_fn": _second_none_fn, "want_distance": DuelTypes.Distance.ENGAGE}
	for seed_value in range(1, COUNT_SEEDS + 1):
		if int(st["reset"]) >= 2:
			break
		var core := _run(full, reset_cfg, seed_value, 0)
		_count_walk(errs, label, core, st, true)


## 기록을 차례로 따라 셈을 다시 센다(뇌 158~190 · 305 · 367~381의 셈): 일반 길의 길이 끝난 STRIKE가 막힘 · 패리면 +1, 맞음(GRAZE · HIT)이면 0, 헛침이면 그대로, 그녀의 무너짐이면 0.
## 셈이 3 이상일 때의 다음 예비는 늘 "한 걸음"이고, "한 걸음"의 예비 앞의 셈은 늘 3 이상이다. reset_run이면 (마)만 센다.
func _count_walk(errs: Array[String], label: String, core: DuelCore, st: Dictionary, reset_run: bool) -> void:
	var tag := "마" if reset_run else "라"
	var count := 0
	var habit_tell := false
	var touched_pending := false
	var dist: int = DuelTypes.Distance.FAR
	var step_end := -1.0
	var await_t := -1.0
	for ev: Dictionary in core.record.events:
		match ev["type"]:
			DuelRecord.STAGGER_START:
				count = 0
			DuelRecord.STEP_START:
				step_end = float(ev["end_time"])
			DuelRecord.DISTANCE:
				dist = int(ev["distance"])
				if await_t >= 0.0 and str(ev["by"]) == "withdraw" and absf(float(ev["t"]) - await_t) < 1e-6:
					if dist == DuelTypes.Distance.FAR and not reset_run:
						st["step"] += 1
					await_t = -1.0
			DuelRecord.TELL_START:
				var tell_t := float(ev["t"])
				if await_t >= 0.0:
					_add(errs, "[② %s %s] t %.2f 교전에서 막힌 한 걸음 뒤에 물러섬(간격 이벤트 withdraw)이 없다" % [label, tag, await_t])
					await_t = -1.0
				var atk := ev["attack"] as AttackData
				habit_tell = bool(ev["is_habit"])
				if habit_tell:
					if count < HABIT_COUNT:
						_add(errs, "[② %s %s] t %.2f 셈 %d인데 한 걸음이 나왔다" % [label, tag, tell_t, count])
					elif atk.attack_name != HABIT_NAME:
						_add(errs, "[② %s %s] t %.2f 셈이 찼는데 버릇 반응이 '%s'다" % [label, tag, tell_t, atk.attack_name])
					elif not reset_run:
						st["count"] += 1
					count = 0
				elif count >= HABIT_COUNT:
					_add(errs, "[② %s %s] t %.2f 셈 %d인데 다음 예비가 한 걸음이 아니다 (%s)" % [label, tag, tell_t, count, atk.attack_name])
				if touched_pending:
					if reset_run:
						st["reset"] += 1
					touched_pending = false
			DuelRecord.STRIKE:
				var result := int(ev["result"])
				var strike_t := float(ev["t"])
				if habit_tell:
					_check_habit_strike(errs, label, tag, ev, dist, strike_t < step_end - 1e-6)
					if not reset_run and result == DuelTypes.StrikeResult.BLOCKED and dist == DuelTypes.Distance.ENGAGE and strike_t >= step_end - 1e-6:
						await_t = strike_t
					continue
				if float(ev["next_strike"]) >= 0.0:
					continue
				if result == DuelTypes.StrikeResult.BLOCKED or result == DuelTypes.StrikeResult.PARRIED:
					count += 1
				elif result != DuelTypes.StrikeResult.WHIFF:
					if count > 0:
						touched_pending = true
					count = 0
	if await_t >= 0.0:
		_add(errs, "[② %s %s] t %.2f 교전에서 막힌 한 걸음 뒤에 물러섬(간격 이벤트 withdraw)이 없다" % [label, tag, await_t])


## 한 걸음의 STRIKE: 교전에서 막힘이면 빈틈 1.3(안 열림 · 다리 덤 · 버티기 · 내가 걷는 중은 뺀다).
func _check_habit_strike(errs: Array[String], label: String, tag: String, ev: Dictionary, dist: int, stepping: bool) -> void:
	if int(ev["result"]) != DuelTypes.StrikeResult.BLOCKED or dist != DuelTypes.Distance.ENGAGE or stepping:
		return
	if ev.has("leg_bonus") or bool(ev["closed"]) or bool(ev["braced"]):
		return
	if absf(float(ev["recovery"]) - HABIT_RECOVERY) > TIME_TOL:
		_add(errs, "[② %s %s] t %.2f 한 걸음의 회수 %.2f (기대 %.2f)" % [label, tag, float(ev["t"]), float(ev["recovery"]), HABIT_RECOVERY])


# ================================================================ T801 그림 데이터

const DIA_ART_DIR := "res://assets/art/opponents/diamante/"
const DIA_ART_SIZES := {
	"head": Vector2i(214, 245), "head_oops": Vector2i(214, 245), "head_dizzy": Vector2i(214, 245), "hat": Vector2i(200, 87),
	"feather": Vector2i(208, 97), "torso": Vector2i(325, 429), "legs": Vector2i(327, 443), "arm": Vector2i(90, 372),
	"hand": Vector2i(89, 93), "sword": Vector2i(141, 497), "arm_up_sword": Vector2i(160, 561), "arm_up": Vector2i(102, 282),
	"arm_up_fist": Vector2i(160, 125), "arm_thrust": Vector2i(161, 152), "arm_thrust_fist": Vector2i(161, 233),
	"arm_thrust_sword": Vector2i(277, 277), "arm_thrust_blade": Vector2i(79, 57), "arm_aim": Vector2i(143, 224),
	"arm_aim_fist": Vector2i(143, 177), "arm_aim_sword": Vector2i(183, 183), "arm_aim_blade": Vector2i(119, 130),
}
# 표찰(104b2 8201 · 8207): 몸통을 다시 자르면 작은 옛 표찰(칠 덩이 27x32px)이 소리 없이 돌아온다. 새 표찰은 33x43px(칠 + 오른쪽 그림자 띠), 하한은 넣은 값 - 2.
const DIA_TAG_ZONE := Rect2i(130, 80, 70, 60)
const DIA_TAG_COLORS: Array[Color] = [Color8(0x83, 0x84, 0x85), Color8(0x75, 0x76, 0x78)]
const DIA_TAG_TOLERANCE := 18
const DIA_TAG_MIN_W := 31
const DIA_TAG_MIN_H := 41
const DIA_TAG_PIXELS_MIN := 950
const DIA_SWORD_AT := Vector2(0, 19)
const DIA_TIP_NEAR := 6.0
const DIA_MIN_NECK_Y := -206.0
const DIA_MAX_NECK_Y := -194.0
const DIA_MIN_BARE_TOP := 315.0
const DIA_MAX_BARE_TOP := 327.0
const DIA_MIN_HEAD_MID := 252.0
const DIA_MAX_HAT_TOP := 355.0
const DIA_MIN_FOOT := 208.0
const DIA_MAX_FOOT := 220.0
const DIA_MIN_HEIGHT := 534.2
const DIA_MAX_HEIGHT := 536.5
const DIA_MIN_SMALLER := 7
const DIA_MIN_LARGER := 7
const DIA_MIN_LEGS_JOINT_Y := 12.0
const DIA_TORSO_WIDTH_MIN := 177.3
const DIA_TORSO_BOTTOM_MAX := 32.0
const DIA_LEGS_WIDTH_MIN := 172.8
const DIA_TORSO_ASYM_MAX := 12.0
const DIA_BREATH_PERIOD := 3.85


func t801_diamante_art() -> String:
	var errs: Array[String] = []
	var bartolo := _load_opponent(BARTOLO_PATH)
	var dia := _load_opponent(DIAMANTE_PATH)
	var cornelia_art := load(CORNELIA_ART_PATH) as OpponentArt
	if dia == null or dia.art == null or bartolo == null or bartolo.art == null or cornelia_art == null:
		return "opponent_16.tres나 그 그림이 없음"
	var art: OpponentArt = dia.art
	if art.resource_path != DIAMANTE_ART_PATH:
		errs.append("그림 데이터 %s (기대 %s)" % [art.resource_path, DIAMANTE_ART_PATH])
	if art == cornelia_art or art.resource_path == CORNELIA_ART_PATH:
		errs.append("코르넬리아의 그림을 빌려 쓴다")
	_dia_check_files(errs, art, cornelia_art)
	_dia_check_arms(errs, art, cornelia_art, dia)
	_dia_check_body(errs, art, bartolo.art)
	_dia_check_g(errs, art)
	return _ok(errs)


func _dia_check_files(errs: Array[String], art: OpponentArt, cornelia_art: OpponentArt) -> void:
	for part_name: String in Fourth.ART_PARTS:
		var part := art.get(part_name) as PartArt
		if part == null or part.texture == null or not part.texture.resource_path.begins_with(DIA_ART_DIR):
			errs.append("그림 %s: 없거나 디아만테의 폴더가 아님" % part_name)
		elif part.units_per_px.x <= 0.0 or part.units_per_px.y <= 0.0:
			errs.append("그림 %s: units_per_px %s" % [part_name, part.units_per_px])
	for file: String in DIA_ART_SIZES:
		var tex := load(DIA_ART_DIR + file + ".png") as Texture2D
		if tex == null or Vector2i(tex.get_size()) != DIA_ART_SIZES[file]:
			errs.append("%s.png의 크기 %s (기대 %s)" % [file, Vector2i(tex.get_size()) if tex != null else Vector2i.ZERO, DIA_ART_SIZES[file]])
	_dia_check_tag(errs, DIA_ART_DIR + "torso.png")
	if art.arm_arts.size() != cornelia_art.arm_arts.size():
		errs.append("따로 그린 팔 %d개 (코르넬리아 %d개)" % [art.arm_arts.size(), cornelia_art.arm_arts.size()])


func _dia_check_arms(errs: Array[String], art: OpponentArt, cornelia_art: OpponentArt, dia: OpponentData) -> void:
	_dia_check_tip(errs, "칼", art.sword)
	if not art.sword_at.is_equal_approx(DIA_SWORD_AT):
		errs.append("sword_at %s (기대 %s — 결정 286)" % [art.sword_at, DIA_SWORD_AT])
	for i in mini(art.arm_arts.size(), cornelia_art.arm_arts.size()):
		var mine: ArmArt = art.arm_arts[i]
		var hers: ArmArt = cornelia_art.arm_arts[i]
		if mine.key != hers.key or not is_equal_approx(mine.rotation_deg, hers.rotation_deg) or mine.layers.size() != hers.layers.size():
			errs.append("팔 %s: 키·회전·층 수가 코르넬리아(%s)와 다름" % [mine.key, hers.key])
			continue
		for k in mine.layers.size():
			var layer: ArmLayer = mine.layers[k]
			if layer.part != hers.layers[k].part or layer.texture == null or not layer.texture.resource_path.begins_with(DIA_ART_DIR):
				errs.append("팔 %s 층 %d: part·그림이 어긋남" % [mine.key, k])
			elif (layer.part == 4) != (layer.outline.size() >= 6):
				errs.append("팔 %s 층 %d: 주먹의 윤곽선이 없거나 주먹이 아닌데 있음" % [mine.key, k])
			else:
				_dia_outline_inside(errs, "팔 %s 층 %d" % [mine.key, k], layer.outline, layer.texture)
		# 칼끝이 있는 층: 들어올린 팔은 칼 층(첫째), 찌르기 · 조준은 날 층(끝)이다.
		var tip_layer: ArmLayer = mine.layers[0] if mine.key == &"armUp" else mine.layers[mine.layers.size() - 1]
		_dia_check_tip(errs, "팔 %s" % mine.key, tip_layer, mine.key == &"armAim")
	if art.hand == null or art.hand.outline.size() < 6:
		errs.append("손의 윤곽선이 없음")
	else:
		_dia_outline_inside(errs, "손", art.hand.outline, art.hand.texture)
	var have: Array[StringName] = [&"Arm"]
	for arm_art in art.arm_arts:
		have.append(arm_art.key)
	var poses: Array[PoseData] = [dia.idle_pose, dia.stagger_pose, dia.complacent_pose]
	var all_attacks: Array[AttackData] = []
	_dia_gather(dia.attacks, all_attacks)
	for tier in dia.tiers:
		_dia_gather(tier.attacks, all_attacks)
	for habit in dia.habits:
		if habit.response != null:
			_dia_gather([habit.response], all_attacks)
	for atk in all_attacks:
		poses.append(atk.tell_pose)
		poses.append(atk.strike_pose)
	for pose in poses:
		if pose != null and not have.has(pose.arm_art):
			errs.append("포즈의 팔 그림 열쇠 %s가 그의 그림에 없음" % pose.arm_art)


## 표찰의 칠 덩이(DIA_TAG_ZONE 안, 칠 + 그림자 띠 두 색과 채널 차 18 안인 화소의 가장 큰 4방향 덩이)의 상자 폭 · 높이 · 화소 수를 잰다. 옛 장 경로를 넣으면 FAIL이 나는지 볼 수 있다.
func _dia_check_tag(errs: Array[String], path: String) -> void:
	var img := Image.load_from_file(ProjectSettings.globalize_path(path))
	if img == null:
		errs.append("표찰: %s를 읽지 못했다" % path)
		return
	img.convert(Image.FORMAT_RGBA8)
	var zone := DIA_TAG_ZONE.intersection(Rect2i(0, 0, img.get_width(), img.get_height()))
	var tol := float(DIA_TAG_TOLERANCE) / 255.0 + 0.0001
	var seen := {}
	var best_pixels := 0
	var best_box := Rect2i()
	for y in range(zone.position.y, zone.end.y):
		for x in range(zone.position.x, zone.end.x):
			var start := Vector2i(x, y)
			if seen.has(start) or not _dia_tag_pixel(img, x, y, tol):
				continue
			var stack: Array[Vector2i] = [start]
			seen[start] = true
			var count := 0
			var box := Rect2i(start, Vector2i.ONE)
			while not stack.is_empty():
				var p: Vector2i = stack.pop_back()
				count += 1
				box = box.expand(p).expand(p + Vector2i.ONE)
				for d in [Vector2i(1, 0), Vector2i(-1, 0), Vector2i(0, 1), Vector2i(0, -1)]:
					var q: Vector2i = p + d
					if zone.has_point(q) and not seen.has(q) and _dia_tag_pixel(img, q.x, q.y, tol):
						seen[q] = true
						stack.append(q)
			if count > best_pixels:
				best_pixels = count
				best_box = box
	print("INFO T801: 표찰 %s 상자 %dx%d at %s · 화소 %d" % [path.get_file(), best_box.size.x, best_box.size.y, best_box.position, best_pixels])
	if best_box.size.x < DIA_TAG_MIN_W or best_box.size.y < DIA_TAG_MIN_H or best_pixels < DIA_TAG_PIXELS_MIN:
		errs.append("표찰의 칠 덩이 %dx%d 화소 %d (하한 %dx%d · %d) — 몸통을 다시 자르면 작은 옛 표찰이 돌아온다" % [best_box.size.x, best_box.size.y, best_pixels, DIA_TAG_MIN_W, DIA_TAG_MIN_H, DIA_TAG_PIXELS_MIN])


func _dia_tag_pixel(img: Image, x: int, y: int, tol: float) -> bool:
	var c := img.get_pixel(x, y)
	if c.a < 0.99:
		return false
	for fill in DIA_TAG_COLORS:
		if absf(c.r - fill.r) <= tol and absf(c.g - fill.g) <= tol and absf(c.b - fill.b) <= tol:
			return true
	return false


## T221의 법: tip이 비지 않고, 불투명 화소이고, 가장 먼 불투명 화소의 TIP_NEAR 안이다(조준 팔은 무게중심에서 잰다 — 100b 8022 ②).
func _dia_check_tip(errs: Array[String], label: String, part: PartArt, from_centroid: bool = false) -> void:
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
	if part.tip.distance_to(far) > DIA_TIP_NEAR:
		errs.append("%s: tip %s이 가장 먼 화소 %s에서 %.1f화소" % [label, str(part.tip), str(far), part.tip.distance_to(far)])


func _dia_gather(list: Array, out: Array[AttackData]) -> void:
	for item in list:
		var atk := item as AttackData
		if atk == null:
			continue
		out.append(atk)
		_dia_gather(atk.chain, out)
		_dia_gather(atk.variants, out)


func _dia_outline_inside(errs: Array[String], label: String, outline: PackedVector2Array, tex: Texture2D) -> void:
	if tex == null:
		return
	var size := Vector2(tex.get_size())
	for p in outline:
		if p.x < 0.0 or p.y < 0.0 or p.x > size.x or p.y > size.y:
			errs.append("%s: 윤곽선의 점 %s가 그림 %s 밖" % [label, p, size])
			return


func _dia_check_body(errs: Array[String], art: OpponentArt, bartolo_art: OpponentArt) -> void:
	if art.neck.y < DIA_MIN_NECK_Y or art.neck.y > DIA_MAX_NECK_Y:
		errs.append("neck.y %.1f (기대 %.0f~%.0f)" % [art.neck.y, DIA_MIN_NECK_Y, DIA_MAX_NECK_Y])
	if art.legs == null or art.legs.texture == null or art.torso == null or art.torso.texture == null or art.hat == null or art.head == null:
		errs.append("다리·몸통·모자·머리 그림 가운데 빈 것이 있다")
		return
	var hat_top: float = _f._hat_top(art)
	var hat_limit: float = minf(_f._hat_top(bartolo_art), DIA_MAX_HAT_TOP)
	var foot: float = _f._foot_tip(art)
	var joint_y: float = art.legs.joint.y * art.legs.units_per_px.y
	var legs_width: float = float(art.legs.texture.get_width()) * art.legs.units_per_px.x
	var torso_width: float = _f._torso_width(art)
	var torso_left: float = art.torso.joint.x * art.torso.units_per_px.x
	var asym: float = torso_width - 2.0 * torso_left
	var torso_bottom: float = (float(art.torso.texture.get_height()) - art.torso.joint.y) * art.torso.units_per_px.y
	if hat_top > hat_limit + 0.01:
		errs.append("모자 쓴 꼭대기 %.2f (바르톨로의 값 %.2f와 %.0f 이하여야 한다)" % [hat_top, _f._hat_top(bartolo_art), DIA_MAX_HAT_TOP])
	for head_part: PartArt in [art.head, art.head_oops, art.head_dizzy]:
		if head_part == null:
			errs.append("머리 셋 가운데 빈 것이 있다")
			continue
		var top: float = _f._bare_top(art, head_part)
		var mid: float = top - head_part.joint.y * head_part.units_per_px.y / 2.0
		if top < DIA_MIN_BARE_TOP - 0.01 or top > DIA_MAX_BARE_TOP + 0.01:
			errs.append("모자 없는 꼭대기 %.2f (기대 %.0f~%.0f)" % [top, DIA_MIN_BARE_TOP, DIA_MAX_BARE_TOP])
		if mid < DIA_MIN_HEAD_MID - 0.01:
			errs.append("머리 가운데의 자 %.2f (%.0f 이상이어야 한다)" % [mid, DIA_MIN_HEAD_MID])
	if foot < DIA_MIN_FOOT - 0.01 or foot > DIA_MAX_FOOT + 0.01:
		errs.append("발끝 %.2f (기대 %.0f~%.0f)" % [foot, DIA_MIN_FOOT, DIA_MAX_FOOT])
	if joint_y < DIA_MIN_LEGS_JOINT_Y:
		errs.append("다리 관절의 높이 %.2f (%.0f 이상이어야 윗선이 옷자락 뒤에 숨는다)" % [joint_y, DIA_MIN_LEGS_JOINT_Y])
	if torso_width < DIA_TORSO_WIDTH_MIN - 0.01:
		errs.append("몸통 상자의 폭 %.2f (%.1f 이상이어야 한다 — 넓은 어깨)" % [torso_width, DIA_TORSO_WIDTH_MIN])
	if absf(asym) > DIA_TORSO_ASYM_MAX:
		errs.append("몸통 상자의 반폭 차 %.2f (|값| %.0f 이하여야 한다 — 망토 없음)" % [asym, DIA_TORSO_ASYM_MAX])
	if torso_bottom > DIA_TORSO_BOTTOM_MAX + 0.01:
		errs.append("몸통 상자의 아래 변 %.2f (%.1f 이하여야 한다)" % [torso_bottom, DIA_TORSO_BOTTOM_MAX])
	if legs_width < DIA_LEGS_WIDTH_MIN - 0.01:
		errs.append("다리 그림의 폭 %.2f (%.1f 이상이어야 한다 — 부푼 반바지)" % [legs_width, DIA_LEGS_WIDTH_MIN])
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
		print("INFO T801: %s 키 %.1f" % [file.get_basename(), height])
	print("INFO T801: 디아만테 키 %.1f (작은 사람 %d · 큰 사람 %d) · 모자 쓴 꼭대기 %.1f · 발끝 %.1f · 다리 관절 %.1f · 다리 폭 %.1f · 몸통 폭 %.1f · 반폭 차 %.1f · 몸통 아래 %.1f" % [mine, smaller, larger, hat_top, foot, joint_y, legs_width, torso_width, asym, torso_bottom])
	if mine < DIA_MIN_HEIGHT - 0.01 or mine > DIA_MAX_HEIGHT + 0.01:
		errs.append("키 %.2f (기대 %.1f~%.1f)" % [mine, DIA_MIN_HEIGHT, DIA_MAX_HEIGHT])
	if smaller < DIA_MIN_SMALLER:
		errs.append("키 %.2f보다 작은 사람 %d명 (%d명 이상이어야 한다)" % [mine, smaller, DIA_MIN_SMALLER])
	if larger < DIA_MIN_LARGER:
		errs.append("키 %.2f보다 큰 사람 %d명 (%d명 이상이어야 한다)" % [mine, larger, DIA_MIN_LARGER])


## G 칸: 숨의 주기만 제 값이고 배율은 기본, 맞은 머리 · 맞은 팔 그림은 비워 둔다(상태 그림 그대로).
func _dia_check_g(errs: Array[String], art: OpponentArt) -> void:
	if not is_equal_approx(art.idle_breath_period, DIA_BREATH_PERIOD):
		errs.append("idle_breath_period %.2f (기대 %.2f)" % [art.idle_breath_period, DIA_BREATH_PERIOD])
	if not is_equal_approx(art.idle_breath_scale, 1.0):
		errs.append("idle_breath_scale %.2f (기대 1)" % art.idle_breath_scale)
	if art.head_hit != null:
		errs.append("head_hit이 비어 있지 않다")
	if art.arm_knocked != null:
		errs.append("arm_knocked가 비어 있지 않다")
