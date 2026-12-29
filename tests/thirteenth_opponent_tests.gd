extends RefCounted
## T434 · T435: 열셋째 상대 마르치아(계획 084, 결정 2393~2400). 데이터의 틀 · 문답의 꼴.
## 몸은 제 몸(084b)이다 — T436이 그림 데이터를 본다. 로드한 자원은 고치지 않는다(사본만).
## 그림 장 · 연습 화면 · 길 표는 이 파일 밖이다(C3 이후).

const Fourth := preload("res://tests/fourth_opponent_tests.gd")
const Style := preload("res://tests/style_tests.gd")
const Tenth := preload("res://tests/tenth_opponent_tests.gd")
const Borrowed := preload("res://tests/borrowed_hands.gd")
const HabitT := preload("res://tests/habit_tests.gd")
const Stage6 := preload("res://tests/stage6_tests.gd")
const Bot := preload("res://tests/duel_bots.gd")

const MARZIA_PATH := "res://data/opponents/opponent_13.tres"
const BARTOLO_PATH := "res://data/opponents/opponent_01.tres"
const BASTIANO_PATH := "res://data/opponents/opponent_10.tres"
const ROSANNA_PATH := "res://data/opponents/opponent_11.tres"
const FERRUCCIO_PATH := "res://data/opponents/opponent_12.tres"
const BARTOLO_ART_PATH := "res://data/opponents/bartolo_art.tres"
const MARZIA_ART_PATH := "res://data/opponents/marzia_art.tres"
const WEAPON_PATH := "res://data/weapons/rapier.tres"
const RULES_PATH := "res://data/duel_rules.tres"
const STYLE_NAME := "문답"
## 고유 색(결정 2393): 오디빛.
const SIG_COLOR := Color(0.42, 0.05, 0.3, 1.0)
const FROM_DAYS: Array[int] = [49, 52, 55, 58, 59, 202]
## 결정 2608: 6단의 "열어 둔 물음" — 맞받을 길에 줄 수 있는 틈은 0.55 하나(맞받음 ≤ 0.55 · 빈틈은 0 또는 ≥ 0.55).
const LATE_MEET_NAME := "열어 둔 물음"
const LATE_MEET_GAP := 0.55
const LATE_TIER_INDEX := 5
## 7단 다 읽는 물음(결정 3148): 맞받을 길에 예비 1.6 · meet_after 0.6 · 빈틈 0.
const READ_NAME := "다 읽는 물음"
const READ_TELL := 1.6
const READ_MEET_AFTER := 0.6
const READ_TIER_INDEX := 6
## 단마다의 공격 이름(결정 2394). 순서는 상관없다.
const TIER_NAMES := [
	["찌르기", "왼쪽 베기", "오른쪽 베기", "큰 베기", "문답"],
	["찌르기", "왼쪽 베기", "오른쪽 베기", "큰 베기", "문답"],
	["찌르기", "왼쪽 베기", "오른쪽 베기", "큰 베기", "문답", "겹찌르기"],
	["찌르기", "왼쪽 베기", "오른쪽 베기", "큰 베기", "문답", "겹찌르기"],
	["찌르기", "왼쪽 베기", "오른쪽 베기", "큰 베기", "문답", "겹찌르기"],
	["찌르기", "왼쪽 베기", "오른쪽 베기", "큰 베기", "문답", "겹찌르기"],
	["찌르기", "왼쪽 베기", "오른쪽 베기", "큰 베기", "문답", "겹찌르기"],
]
## 1단 고유 길의 줄(style_tests.gd `_row`의 꼴 — 결정 2400 T434 ⑥).
const FIRST_ROWS := [
	"문답 d1 t1.30 r0.00 b0 h[1] m0.30",
	"문답 d1 t1.30 r1.00 b0 h[0]",
	"문답 d1 t1.30 r1.00 b0 h[2]",
]
## 고유 색의 문턱 — tests/style_tests.gd t114_style_colors 덩어리 안에만 있어 같은 값으로 옮겼다(twelfth_opponent_tests.gd와 같다).
const MIN_STATE_DIST := 0.35
const MIN_HUE_GAP := 0.06
const MIN_OWN_DIST := 0.25
## 결정 2393: 물음의 예비 · 걸음 · 맞받음의 창 · 받을 길의 빈틈 · 고유 뿌리의 무게.
const ROOT_TELL := 1.3
const STEP_TELL := 0.7
const MEET_AFTER := 0.3
const OPEN_RECOVERY := 1.0
const ROOT_WEIGHT := 2.0
## 단마다 맞받을 길 · 되물음의 수(결정 2393의 표).
const WANT_MEETS: Array[int] = [1, 2, 2, 2, 2, 4, 5]
const WANT_ASKS: Array[int] = [0, 0, 0, 2, 2, 2, 2]
## 코어의 t가 1/60초 단위라 T164와 같은 폭.
const TIME_TOL := 0.04
const DELTA := 1.0 / 60.0
## T435 ②: 고유 예비의 수 · 길마다의 바닥 · 시드 수. 1 · 4 · 5단.
const TELL_COUNT := 80
const TELL_FLOOR := 3
const TELL_SEEDS := 12
const TELL_TIERS: Array[int] = [0, 3, 4]
const HABIT_SEEDS := 6
const HABIT_NAME := "되묻기"

var _tree: SceneTree
var _f: Fourth = Fourth.new()
var _s: Style = Style.new()
var _ten: Tenth = Tenth.new()
var _habit_t: HabitT = HabitT.new()
## 맞받는 봇의 meet_fn이 읽는 코어(메서드 Callable이 쓴다).
var _core: DuelCore


func list(tree: SceneTree) -> Array:
	_tree = tree
	return [
		{"id": "T434", "name": "열셋째 상대: 이름 · 갈래 · 제 몸(084b) · 판정 값이 바르톨로와 같다 · 단 다섯 · 버릇 하나 · T113 · T114", "fn": t434_thirteenth_opponent},
		{"id": "T436", "name": "마르치아의 그림 데이터: 제 폴더 · 애셋 크기 · 팔 열쇠 · tip · 윤곽선 · 몸의 식(키 · 순위 · 골반 아래 · 치마 폭 · 잣대 윗끝)", "fn": t436_marzia_art},
		{"id": "T435", "name": "문답의 꼴: 물음은 가운데 · 틀이 선 물음은 허리 하나 · 받을 물음은 틈 1.0 · 채점은 규칙대로 옆 줄 · 되물음은 4단부터 · 예비 시작에 다 보임 · 맞받으면 끊김 · 두 번 스치면 되묻기", "fn": t435_ask_and_answer},
	]


func cleanup() -> void:
	_tree = null
	_core = null


# ================================================================ 도우미

func _ok(errs: Array[String]) -> String:
	return "OK" if errs.is_empty() else ", ".join(errs)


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


# ================================================================ T434 데이터

func t434_thirteenth_opponent() -> String:
	var errs: Array[String] = []
	var bartolo := _load_opponent(BARTOLO_PATH)
	var marz := _load_opponent(MARZIA_PATH)
	if marz == null or bartolo == null:
		return "opponent_13.tres나 opponent_01.tres가 로드되지 않는다"
	# ⑦ 이름 · 갈래 · 제 몸(084b).
	if marz.display_name != "마르치아" or marz.style_name != STYLE_NAME:
		errs.append("이름 '%s' · 갈래 '%s'" % [marz.display_name, marz.style_name])
	if marz.art == null or marz.art.resource_path != MARZIA_ART_PATH or marz.art.resource_path == BARTOLO_ART_PATH:
		errs.append("몸이 제 몸(marzia_art.tres)이 아니다 (%s)" % ("없음" if marz.art == null else marz.art.resource_path))
	if Stage6.ART_PENDING.has("opponent_13.tres"):
		errs.append("stage6_tests.gd ART_PENDING에 opponent_13.tres가 아직 있다(084b가 비웠다)")
	# ④ 단 다섯 · 날.
	if marz.tier_count() != 7 or marz.tiers.size() != FROM_DAYS.size():
		errs.append("단 %d개 (기대 7)" % marz.tier_count())
	else:
		for i in FROM_DAYS.size():
			if marz.tiers[i].from_day != FROM_DAYS[i]:
				errs.append("%d단의 날 %d (기대 %d)" % [i + 2, marz.tiers[i].from_day, FROM_DAYS[i]])
	var day_tiers := [marz.tier_for_day(48), marz.tier_for_day(49), marz.tier_for_day(51), marz.tier_for_day(52), marz.tier_for_day(54), marz.tier_for_day(55), marz.tier_for_day(57), marz.tier_for_day(58), marz.tier_for_day(59), marz.tier_for_day(99), marz.tier_for_day(201), marz.tier_for_day(202)]
	if day_tiers != [0, 1, 1, 2, 2, 3, 3, 4, 5, 5, 5, 6]:
		errs.append("날이 단을 못 고른다 (48 · 49 · 51 · 52 · 54 · 55 · 57 · 58 · 59 · 99 · 201 · 202 → %s)" % str(day_tiers))
	if marz.style_label(1) != "마르치아 · 문답" or marz.style_label(49) != "마르치아 · 문답 2단" or marz.style_label(99) != "마르치아 · 문답 6단":
		errs.append("style_label '%s' · '%s' · '%s'" % [marz.style_label(1), marz.style_label(49), marz.style_label(99)])
	if marz.style_label(202) != "마르치아 · 문답 7단":
		errs.append("style_label(202) '%s' (기대 '마르치아 · 문답 7단')" % marz.style_label(202))
	var lists := _s._tier_lists(marz)
	if lists.size() != TIER_NAMES.size():
		errs.append("단의 목록 %d개 (기대 %d)" % [lists.size(), TIER_NAMES.size()])
	else:
		for i in lists.size():
			var got := _names_of(lists[i])
			var want := _sorted(TIER_NAMES[i])
			if str(got) != str(want):
				errs.append("%d단의 공격 %s (기대 %s)" % [i + 1, str(got), str(want)])
	# ③ 공격 · 단 · 버릇 · 그림 · 포즈를 뺀 판정 값이 바르톨로와 같다(결정 425 · T252 ②의 칸 목록).
	_f._compare(bartolo, marz, "opponent", errs, Fourth.FREE_FIELDS + ["attacks", "habits"] + Fourth.SWORD_FIELDS)
	_check_base_copies(errs, bartolo, marz)
	# ⑥ 1단 고유 길의 줄.
	var rows := _s._first_tier_rows(marz)
	if rows != FIRST_ROWS:
		errs.append("1단 고유 길 %s (기대 %s)" % [str(rows), str(FIRST_ROWS)])
	# ⑤ 버릇 하나.
	_check_habit_shape(errs, marz)
	# ① T113.
	_ten._limit_errors(errs, marz)
	# ② T114.
	_color_errors(errs, marz)
	return _ok(errs)


## 기본 공격은 바르톨로의 것을 값 그대로 옮긴 사본이다(결정 2394). 찌르고 베기는 쓰지 않는다.
func _check_base_copies(errs: Array[String], bartolo: OpponentData, marz: OpponentData) -> void:
	for attack_name in ["찌르기", "왼쪽 베기", "오른쪽 베기"]:
		var his: AttackData = _f._find_named(bartolo.attacks, attack_name)
		var mine: AttackData = _f._find_named(marz.attacks, attack_name)
		if his == null or mine == null:
			errs.append("1단에 %s가 없다 (바르톨로 %s · 마르치아 %s)" % [attack_name, his != null, mine != null])
			continue
		_f._compare(his, mine, attack_name, errs, Fourth.FREE_FIELDS)
	# 큰 베기: 바르톨로는 목록이나 버릇의 반응으로 갖는다. 가방 몫(weight)은 견줌 밖이다.
	var his_big: AttackData = _f._find_named(bartolo.attacks, "큰 베기")
	if his_big == null:
		for habit in bartolo.habits:
			if habit.response != null and habit.response.attack_name == "큰 베기":
				his_big = habit.response
	var my_big: AttackData = _f._find_named(marz.attacks, "큰 베기")
	if his_big == null or my_big == null:
		errs.append("큰 베기가 없다 (바르톨로 %s · 마르치아 %s)" % [his_big != null, my_big != null])
	else:
		_f._compare(his_big, my_big, "큰 베기", errs, Fourth.FREE_FIELDS + ["weight"])
	var his_named: AttackData = _f._find_named(Borrowed.tier_attacks(bartolo), "겹찌르기")
	var my_named: AttackData = _f._find_named(Borrowed.tier_attacks(marz), "겹찌르기")
	if his_named == null or my_named == null:
		errs.append("겹찌르기가 없다 (바르톨로 %s · 마르치아 %s)" % [his_named != null, my_named != null])
	else:
		_f._compare(his_named, my_named, "겹찌르기", errs, Fourth.FREE_FIELDS)
	for atk in Borrowed.tier_attacks(marz):
		if atk.attack_name == "찌르고 베기":
			errs.append("찌르고 베기를 쓴다(결정 2394 — 쓰지 않는다)")
			break


## 버릇은 하나다: 스친 부위 · 몸통 · 2, 반응의 칸 줄 (1,[1]) → (2,[1]) → (0,[1]), 맞받음 없음 · 오른 상단 없음. 그의 어느 길의 부분열도 아니고(1656a) 폴더의 다른 상대 버릇과 (트리거 · 부위 · 셈 · 칸 줄)의 넷이 모두 같지 않다.
func _check_habit_shape(errs: Array[String], marz: OpponentData) -> void:
	if marz.habits.size() != 1:
		errs.append("버릇 %d개 (기대 1)" % marz.habits.size())
		return
	var habit: HabitData = marz.habits[0]
	if habit.trigger != HabitData.Trigger.GRAZED_PART or habit.part != DuelTypes.Part.TORSO or habit.count != 2 or habit.response == null:
		errs.append("버릇이 스친 부위 · 몸통 · 2가 아니다 (트리거 %d · 부위 %d · 셈 %d)" % [habit.trigger, habit.part, habit.count])
		return
	var cells: Array = _habit_t.route_cells(habit.response)
	if str(cells) != "[[1, [1]], [2, [1]], [0, [1]]]":
		errs.append("버릇 반응의 칸 줄 %s (기대 [[1, [1]], [2, [1]], [0, [1]]])" % str(cells))
	for cell: Array in cells:
		var cell_heights: Array = cell[1]
		if int(cell[0]) == 2 and cell_heights.has(0):
			errs.append("버릇 반응에 오른 상단이 있다(1971)")
	for strike in _s._strike_list(habit.response):
		if strike.meet_after > 0.0:
			errs.append("버릇 반응에 meet_after가 있다(틀이 서지 않는다)")
			break
	if habit.response.signature:
		errs.append("버릇 반응이 signature다(기본 색의 길이어야 한다)")
	if _habit_t.route_overlaps_own(habit.response, marz):
		errs.append("[1656a] 버릇의 길이 그의 어느 길의 순서 있는 부분열이다")
	for path in Borrowed.opponent_paths():
		if path == MARZIA_PATH:
			continue
		var other := _load_opponent(path)
		for other_habit: HabitData in other.habits:
			if other_habit.response == null or other_habit.trigger != habit.trigger or other_habit.part != habit.part or other_habit.count != habit.count:
				continue
			if str(_habit_t.route_cells(other_habit.response)) == str(cells):
				errs.append("버릇이 %s의 버릇과 (트리거 · 부위 · 셈 · 칸 줄)이 모두 같다" % other.display_name)


## T114(style_tests.gd t114_style_colors)의 한 상대분: 고유 색 하나 = 오디빛, 기본 길 · 버릇은 기본 색 셋, 상태 색 · 초록 · 기본 색과의 거리, 색상 차, 열두 상대의 고유 색과의 거리.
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
		errs.append("%s: 고유 색 %s가 오디빛 %s가 아니다" % [label, str(mine), str(SIG_COLOR)])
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
	print("  INFO T434 기본 색과의 색상 차 %s: %s%s" % [label, " · ".join(PackedStringArray(base_gaps)), " (둘째 표지 필요)" if near_base else ""])
	print("  INFO T434 색상 차 %s(%s): %s" % [label, opp.style_name, " · ".join(PackedStringArray(gaps))])
	if near_base:
		errs.append("%s: 고유 색이 기본 색과 같은 줄기다(오디빛은 멀어야 한다)" % label)
	var others: Array[String] = []
	others.append_array(Style.OPPONENT_PATHS)
	others.append(BASTIANO_PATH)
	others.append(ROSANNA_PATH)
	others.append(FERRUCCIO_PATH)
	for path in others:
		var other_opp := _load_opponent(path)
		for atk: AttackData in other_opp.attacks:
			if atk.signature:
				var other_dist: float = _s._rgb_dist(mine, atk.pose_color)
				print("  INFO T434 고유 색 거리 %s: %.3f" % [other_opp.display_name, other_dist])
				if other_dist < MIN_OWN_DIST:
					errs.append("%s의 고유 색이 %s의 것과 %.3f (%.2f 이상)" % [label, other_opp.display_name, other_dist, MIN_OWN_DIST])
				break


# ================================================================ T435 문답의 꼴

func t435_ask_and_answer() -> String:
	var errs: Array[String] = []
	var marz := _load_opponent(MARZIA_PATH)
	if marz == null:
		return "opponent_13.tres가 로드되지 않는다"
	# ① 데이터.
	var lists := _s._tier_lists(marz)
	for k in lists.size():
		for text in _tier_errors(lists[k], k):
			errs.append("[① %d단] %s" % [k + 1, text])
	# ③ 어김 단언(사본).
	_check_bent(errs, marz)
	# ② 코어로 잰다(1 · 4 · 5단 + 버릇).
	for k in TELL_TIERS:
		_measure_tier(errs, marz, k)
	_measure_habit(errs, marz)
	# ② 7단의 다 읽는 물음을 코어로 잰다(이른 구간 · 창 가운데 · 창의 폭).
	_check_read_core(errs, marz, lists)
	return _ok(errs)


func _is_ask_again(route: AttackData) -> bool:
	return route.meet_after <= 0.0 and route.heights.size() == 1 and int(route.heights[0]) == 1


## 한 단의 고유 공격: 하나이고 뿌리는 맞받을 길 · 무게 2, 맞받을 길과 되물음의 수가 표와 같다.
func _tier_errors(attacks: Array, tier_index: int) -> Array[String]:
	var out: Array[String] = []
	var roots: Array[AttackData] = []
	for atk: AttackData in attacks:
		if atk.signature:
			roots.append(atk)
	if roots.size() != 1:
		out.append("고유 공격이 %d개 (기대 1)" % roots.size())
		return out
	var root := roots[0]
	if root.meet_after <= 0.0:
		out.append("고유 뿌리가 맞받을 길이 아니다")
	if not is_equal_approx(root.weight, ROOT_WEIGHT):
		out.append("고유 뿌리의 무게 %.2f (기대 %.2f)" % [root.weight, ROOT_WEIGHT])
	var meets := 0
	var asks := 0
	for route in _s._routes(root):
		out.append_array(_route_errors(route, tier_index))
		if route.meet_after > 0.0:
			meets += 1
		elif _is_ask_again(route):
			asks += 1
	if meets != WANT_MEETS[tier_index] or asks != WANT_ASKS[tier_index]:
		out.append("맞받을 길 %d · 되물음 %d (기대 %d · %d)" % [meets, asks, WANT_MEETS[tier_index], WANT_ASKS[tier_index]])
	return out


## 한 길(뿌리 · 변주)의 꼴: 물음 · 걸음 · 맞받음 · 빈틈 · 채점의 높이와 줄 · 되물음의 단.
func _route_errors(route: AttackData, tier_index: int) -> Array[String]:
	var out: Array[String] = []
	var strikes := _s._strike_list(route)
	var n := strikes.size()
	var where := "물음 높이 %s · 타격 %d개" % [str(route.heights), n]
	if n > 3:
		out.append("%s: 타격이 3개를 넘는다" % where)
	if not route.signature:
		out.append("%s: signature가 아니다" % where)
	if route.tell_hint != "" or route.sweep or route.dive or route.withdraw or route.is_big or route.needs_raised_guard or route.mark_shape != &"":
		out.append("%s: 귀띔 · 휩쓸기 · 뛰어들기 · 빠지기 · 큰 공격 · 고리의 꼴을 갖는다" % where)
	for s in strikes:
		if s.feint:
			out.append("%s: 헛손질이 있다" % where)
			break
	if int(route.direction) != 1:
		out.append("%s: 물음이 가운데가 아니다 (방향 %d)" % [where, int(route.direction)])
	if route.heights.size() != 1:
		out.append("%s: 물음의 높이가 하나가 아니다" % where)
		return out
	var ask_height := int(route.heights[0])
	var read_named := route.attack_name == READ_NAME
	var want_tell := READ_TELL if read_named else ROOT_TELL
	if absf(route.tell_time - want_tell) > 1e-4:
		out.append("%s: 물음의 예비 %.2f (기대 %.2f)" % [where, route.tell_time, want_tell])
	var late_named := route.attack_name == LATE_MEET_NAME
	# 6단의 열어 둔 물음은 7단도 품는다(7단은 6단의 길 위에 새 길을 더한다 — 결정 3148).
	if late_named and tier_index < LATE_TIER_INDEX:
		out.append("%s: '%s' 길이 6단 앞에 있다" % [where, LATE_MEET_NAME])
	if read_named and tier_index < READ_TIER_INDEX:
		out.append("%s: '%s' 길이 7단부터 선다" % [where, READ_NAME])
	if read_named and route.meet_after <= 0.0:
		out.append("%s: '%s' 길이 맞받을 길이 아니다" % [where, READ_NAME])
	if route.meet_after > 0.0:
		var want_after := READ_MEET_AFTER if read_named else MEET_AFTER
		if absf(route.meet_after - want_after) > 1e-4:
			out.append("%s: meet_after %.2f (기대 %.2f)" % [where, route.meet_after, want_after])
		if ask_height != 1:
			out.append("%s: 맞받을 길의 물음이 허리가 아니다" % where)
		var want_gap := LATE_MEET_GAP if late_named else 0.0
		if absf(route.recovery_time - want_gap) > 1e-4:
			out.append("%s: 맞받을 길의 빈틈 %.2f (기대 %.2f)" % [where, route.recovery_time, want_gap])
		for s in strikes:
			if int(s.direction) == 2 and s.heights.has(0):
				out.append("%s: 맞받을 길에 오른 상단 (2,0)이 있다" % where)
				break
	else:
		if absf(route.recovery_time - OPEN_RECOVERY) > 1e-4:
			out.append("%s: 받을 길의 빈틈 %.2f (기대 %.2f)" % [where, route.recovery_time, OPEN_RECOVERY])
		if ask_height == 1 and tier_index < 3:
			out.append("%s: 틀 없이 (1,1)로 시작하는 길(되물음)이 4단 앞에 있다" % where)
	# 채점의 높이: 위 → 아래, 아래 → 위, 허리 → 아래.
	var want_height := 0 if ask_height == 2 else 2
	for i in range(1, n):
		var step: AttackData = strikes[i]
		var column := int(step.direction)
		if column != 0 and column != 2:
			out.append("%s: %d번째 타격이 옆 줄이 아니다 (방향 %d)" % [where, i + 1, column])
		if step.heights.size() != 1 or int(step.heights[0]) != want_height:
			out.append("%s: %d번째 타격의 높이 %s (기대 [%d])" % [where, i + 1, str(step.heights), want_height])
		if absf(step.tell_time - STEP_TELL) > 1e-4:
			out.append("%s: %d번째 타격의 예비 %.2f (기대 %.2f)" % [where, i + 1, step.tell_time, STEP_TELL])
		if absf(step.recovery_time) > 1e-4 or step.meet_after > 0.0:
			out.append("%s: %d번째 타격에 빈틈이나 meet_after가 있다" % [where, i + 1])
	if n == 3 and int(strikes[1].direction) == int(strikes[2].direction):
		out.append("%s: 둘째 채점이 첫째와 같은 옆 줄이다" % where)
	return out


func _with_chain(route: AttackData, steps: Array[Resource]) -> AttackData:
	var copy := route.duplicate() as AttackData
	copy.chain = steps
	return copy


## ③ 어김 단언: 로드한 길을 사본으로 비틀어 ①이 잡는지 본다.
func _check_bent(errs: Array[String], marz: OpponentData) -> void:
	var lists := _s._tier_lists(marz)
	var mid_routes := _s._routes(_find_root(lists[1]))
	var last_routes := _s._routes(_find_root(lists[LATE_TIER_INDEX]))
	var open_one: AttackData = null
	for route in mid_routes:
		if route.meet_after <= 0.0 and route.heights.size() == 1 and int(route.heights[0]) == 0:
			open_one = route
			break
	var meet_two: AttackData = null
	var ask_two: AttackData = null
	for route in last_routes:
		if route.chain.size() == 2 and route.meet_after > 0.0 and meet_two == null:
			meet_two = route
		if route.chain.size() == 2 and _is_ask_again(route) and ask_two == null:
			ask_two = route
	if open_one == null or meet_two == null or ask_two == null:
		errs.append("[③] 어김 단언의 바탕 길(2단의 위 물음 · 5단의 맞받을 길과 되물음)이 없다")
		return
	# (1,0) 길에 meet_after를 단 사본.
	var framed := open_one.duplicate() as AttackData
	framed.meet_after = MEET_AFTER
	if _route_errors(framed, 1).is_empty():
		errs.append("[③] 위 물음에 meet_after를 단 사본을 ①이 못 잡는다")
	# 1단에 되물음을 넣은 사본.
	if _route_errors(ask_two, 0).is_empty():
		errs.append("[③] 1단에 되물음을 넣은 사본을 ①이 못 잡는다")
	# 걸음 하나를 0.65로 바꾼 사본.
	var slow_step := (meet_two.chain[0] as AttackData).duplicate() as AttackData
	slow_step.tell_time = 0.65
	var slow_steps: Array[Resource] = [slow_step, meet_two.chain[1]]
	if _route_errors(_with_chain(meet_two, slow_steps), 4).is_empty():
		errs.append("[③] 걸음을 0.65로 바꾼 사본을 ①이 못 잡는다")
	# 맞받을 길의 빈틈을 1.0으로 바꾼 사본.
	var gapped := meet_two.duplicate() as AttackData
	gapped.recovery_time = OPEN_RECOVERY
	if _route_errors(gapped, 4).is_empty():
		errs.append("[③] 맞받을 길의 빈틈을 1.0으로 바꾼 사본을 ①이 못 잡는다")
	# 둘째 채점을 같은 옆 줄로 바꾼 사본.
	var same_step := (meet_two.chain[1] as AttackData).duplicate() as AttackData
	same_step.direction = (meet_two.chain[0] as AttackData).direction
	var same_steps: Array[Resource] = [meet_two.chain[0], same_step]
	if _route_errors(_with_chain(meet_two, same_steps), 4).is_empty():
		errs.append("[③] 둘째 채점을 같은 옆 줄로 바꾼 사본을 ①이 못 잡는다")
	# 5단 맞받을 길에 6단의 이름만 단 사본(이름은 6단 밖에서 못 선다).
	var renamed := meet_two.duplicate() as AttackData
	renamed.attack_name = LATE_MEET_NAME
	if _route_errors(renamed, 4).is_empty():
		errs.append("[③] 5단 맞받을 길에 '%s' 이름만 단 사본을 ①이 못 잡는다" % LATE_MEET_NAME)
	# 7단의 다 읽는 물음에서 예비를 1.3으로, meet_after를 0.3으로 되돌린 사본.
	var read_route: AttackData = null
	for route in _s._routes(_find_root(lists[READ_TIER_INDEX])):
		if route.attack_name == READ_NAME:
			read_route = route
			break
	if read_route == null:
		errs.append("[③] 어김 단언의 바탕 길(7단의 다 읽는 물음)이 없다")
		return
	var quick := read_route.duplicate() as AttackData
	quick.tell_time = ROOT_TELL
	if _route_errors(quick, READ_TIER_INDEX).is_empty():
		errs.append("[③] 예비를 1.3으로 바꾼 다 읽는 물음의 사본을 ①이 못 잡는다")
	var early := read_route.duplicate() as AttackData
	early.meet_after = MEET_AFTER
	if _route_errors(early, READ_TIER_INDEX).is_empty():
		errs.append("[③] meet_after를 0.3으로 바꾼 다 읽는 물음의 사본을 ①이 못 잡는다")


func _find_root(attacks: Array) -> AttackData:
	for atk: AttackData in attacks:
		if atk.signature:
			return atk
	return null


## 맞받는 봇의 손: 창 가운데에 찌른다(duel_stats.gd `-Meet mid`와 같은 식).
func _meet_mid(ev: Dictionary) -> Variant:
	var atk := ev["attack"] as AttackData
	var height := int(ev.get("height", -1))
	var opens := float(ev["t"]) + atk.meet_after
	var closes := float(ev["strike_time"]) - _core.attack_windup(atk.direction, height if height >= 0 else DuelTypes.Height.MID)
	return (opens + closes) * 0.5


## ② 그 단의 고유 뿌리 하나를 되풀이하는 상대(빈틈의 확률은 그대로)와 맞받는 봇으로 고유 예비 여든 번을 돌린다. 시드를 바꿔 가며 이어 채운다.
func _measure_tier(errs: Array[String], marz: OpponentData, tier_index: int) -> void:
	var label := "%d단" % (tier_index + 1)
	var tiered := marz.at_tier(tier_index)
	var root := _find_root(tiered.attacks)
	if root == null:
		errs.append("[② %s] 고유 뿌리가 없다" % label)
		return
	var routes := _s._routes(root)
	var drill := tiered.drill(root)
	drill.idle_time_min = 1.0
	drill.idle_time_max = 1.0
	var weapon := (load(WEAPON_PATH) as WeaponData).duplicate() as WeaponData
	weapon.close_bind_time = 0.0
	var rules := load(RULES_PATH) as DuelRules
	var counts: Array[int] = []
	for i in routes.size():
		counts.append(0)
	var seen := 0
	var met_ok := 0
	var plain_ok := 0
	var ask_ok := 0
	for seed_value in range(1, TELL_SEEDS + 1):
		if seen >= TELL_COUNT:
			break
		var rng := RandomNumberGenerator.new()
		rng.seed = seed_value
		var core := DuelCore.new()
		var none: Array[CommissionCondition] = []
		core.setup(rules, weapon, drill, rng, none, false)
		_core = core
		var bot := Bot.new(core, {"meet_fn": _meet_mid})
		core.step(1)
		while not core.ended and core.time < rules.time_limit + 10.0 and core.record.of_type(DuelRecord.TELL_START).size() < TELL_COUNT - seen + 1:
			core.tick(DELTA)
			bot.update()
		var tells := core.record.of_type(DuelRecord.TELL_START)
		var strikes := core.record.of_type(DuelRecord.STRIKE)
		var hits: Array[Dictionary] = []
		for ev in core.record.of_type(DuelRecord.ATTACK):
			var key: StringName = ev.get("meet", &"")
			if key == &"hit":
				hits.append(ev)
		for ti in tells.size():
			if seen >= TELL_COUNT:
				break
			var tell: Dictionary = tells[ti]
			if tell.has("habit"):
				continue
			var atk := tell["attack"] as AttackData
			var index := routes.find(atk)
			if index < 0:
				errs.append("[② %s] 뽑힌 길이 이 단의 길 목록에 없다 (%s)" % [label, atk.attack_name if atk != null else "null"])
				continue
			seen += 1
			counts[index] += 1
			# 판이 끝나거나 멈춰 잘린 마지막 예비는 길만 세고 나머지는 보지 않는다.
			if ti + 1 >= tells.size():
				continue
			if atk.meet_after > 0.0:
				if _check_met(errs, label, tell, float(tells[ti + 1]["t"]), strikes, hits):
					met_ok += 1
			elif _check_plain(errs, label, tell, float(tells[ti + 1]["t"]), strikes):
				plain_ok += 1
				if _is_ask_again(atk):
					ask_ok += 1
	if seen < TELL_COUNT:
		errs.append("[② %s] 고유 예비가 %d번뿐이다 (기대 %d)" % [label, seen, TELL_COUNT])
	if met_ok < 1 or plain_ok < 1:
		errs.append("[② %s] 맞받은 예비 %d번 · 받은 예비 %d번 (각각 1번 이상이어야 한다)" % [label, met_ok, plain_ok])
	if tier_index >= 3 and ask_ok < 1:
		errs.append("[② %s] 되물음이 한 번도 끝까지 가지 않았다" % label)
	for i in routes.size():
		if counts[i] < TELL_FLOOR:
			errs.append("[② %s] 길 %d(물음 높이 %s · 타격 %d개 · 맞받음 %s)가 %d번 (바닥 %d)" % [label, i, str(routes[i].heights), routes[i].chain.size() + 1, routes[i].meet_after > 0.0, counts[i], TELL_FLOOR])
	print("  INFO T435 %s 고유 예비 %d번의 길별 수 %s (맞받음 %d · 받음 %d · 되물음 %d)" % [label, seen, str(counts), met_ok, plain_ok, ask_ok])


## 다 읽는 물음 하나만 되풀이하는 상대와 주어진 맞받음의 손으로 예비 둘이 시작될 때까지 돌린 코어(첫 예비가 끝까지 기록된다).
func _read_run(marz: OpponentData, route: AttackData, press: Callable) -> DuelCore:
	var drill: OpponentData = _f._drill_opp(marz, _f._solo(route))
	var weapon := (load(WEAPON_PATH) as WeaponData).duplicate() as WeaponData
	weapon.close_bind_time = 0.0
	var rules := load(RULES_PATH) as DuelRules
	var rng := RandomNumberGenerator.new()
	rng.seed = 1
	var core := DuelCore.new()
	var none: Array[CommissionCondition] = []
	core.setup(rules, weapon, drill, rng, none, false)
	_core = core
	var bot := Bot.new(core, {"meet_fn": press})
	core.step(1)
	while not core.ended and core.time < 20.0 and core.record.of_type(DuelRecord.TELL_START).size() < 2:
		core.tick(DELTA)
		bot.update()
	return core


## 예비 시작 + 0.45초에 찌르는 손: 5단 맞받을 길(meet_after 0.3)에서는 창 안이고 7단의 다 읽는 물음(0.6)에서는 이른 구간이다.
func _meet_early(ev: Dictionary) -> Variant:
	return float(ev["t"]) + 0.45


## ㉠ 예비 시작 + 0.45초는 맞받음이 아니고 길이 이어진다 ㉡ 창 가운데는 맞받음 ㉢ 창의 폭은 교전 0.80(결정 3148).
func _check_read_core(errs: Array[String], marz: OpponentData, lists: Array) -> void:
	var found := 0
	for route in _s._routes(_find_root(lists[READ_TIER_INDEX])):
		if route.attack_name != READ_NAME:
			continue
		found += 1
		var label := "7단 다 읽는 물음 %d" % found
		var n := _s._strike_list(route).size()
		var early := _read_run(marz, route, _meet_early)
		var early_tells := early.record.of_type(DuelRecord.TELL_START)
		if early_tells.size() < 2:
			errs.append("[② %s ㉠] 예비가 둘 시작되지 않았다" % label)
		else:
			var start := float(early_tells[0]["t"])
			var stop := float(early_tells[1]["t"])
			for ev in early.record.of_type(DuelRecord.ATTACK):
				if ev.get("meet", &"") == &"hit" and float(ev["t"]) >= start and float(ev["t"]) < stop:
					errs.append("[② %s ㉠] 예비 시작 + 0.45초에 맞받음이 섰다(meet_after %.2f)" % [label, route.meet_after])
			var count := 0
			for st in early.record.of_type(DuelRecord.STRIKE):
				if float(st["t"]) >= start and float(st["t"]) < stop:
					count += 1
			if count != n:
				errs.append("[② %s ㉠] 이른 손에도 타격이 %d번 (기대 %d — 길이 이어져야 한다)" % [label, count, n])
		var mid := _read_run(marz, route, _meet_mid)
		var mid_tells := mid.record.of_type(DuelRecord.TELL_START)
		if mid_tells.size() < 2:
			errs.append("[② %s ㉡] 예비가 둘 시작되지 않았다" % label)
			continue
		var hits: Array[Dictionary] = []
		for ev in mid.record.of_type(DuelRecord.ATTACK):
			if ev.get("meet", &"") == &"hit":
				hits.append(ev)
		var tell: Dictionary = mid_tells[0]
		_check_met(errs, label + " ㉡", tell, float(mid_tells[1]["t"]), mid.record.of_type(DuelRecord.STRIKE), hits)
		var heights: Array = tell["heights"]
		var windup := mid.attack_windup(int(route.direction), int(heights[0]))
		var width := float(tell["strike_time"]) - windup - (float(tell["t"]) + route.meet_after)
		if absf(width - 0.80) > TIME_TOL:
			errs.append("[② %s ㉢] 창의 폭 %.3f초 (기대 0.80 ± %.2f)" % [label, width, TIME_TOL])
	# 길 하나: 둘이면 막기만 하는 손의 시간 초과가 띠를 넘었다(결정 3152의 사다리 13 ①).
	if found != 1:
		errs.append("[②] 7단의 다 읽는 물음 길 %d개 (기대 1)" % found)


## (가) 맞받을 길: 타격 전에 meet = hit인 ATTACK이 있고 이 예비에 STRIKE가 하나도 없다.
func _check_met(errs: Array[String], label: String, tell: Dictionary, stop: float, strikes: Array, hits: Array[Dictionary]) -> bool:
	var start := float(tell["t"])
	var strike_time := float(tell["strike_time"])
	var met := false
	for hit in hits:
		var at := float(hit["t"])
		if at >= start and at <= strike_time:
			met = true
			break
	var count := 0
	for st in strikes:
		var at := float(st["t"])
		if at >= start and at < stop:
			count += 1
	if not met:
		errs.append("[② %s 가] t %.2f의 맞받을 길에 맞받음(hit)이 없다" % [label, start])
		return false
	if count > 0:
		errs.append("[② %s 가] t %.2f에 맞받았는데 STRIKE가 %d번 있다" % [label, start, count])
		return false
	return true


## (나) 받을 길: STRIKE들이 그 길의 칸 · 차례와 같고 간격이 0.7이며 예비 시작의 heights가 길의 높이 목록과 같다. 잘려 모자란 예비는 세지 않는다(거짓).
func _check_plain(errs: Array[String], label: String, tell: Dictionary, stop: float, strikes: Array) -> bool:
	var start := float(tell["t"])
	var atk := tell["attack"] as AttackData
	var want := _s._strike_list(atk)
	var mine: Array[Dictionary] = []
	for st in strikes:
		var at := float(st["t"])
		if at >= start and at < stop:
			mine.append(st)
	if mine.size() != want.size():
		return false
	var picked: Array = tell["heights"]
	if picked.size() != want.size():
		errs.append("[② %s 나] 뽑힌 높이 %d개 (타격 %d개)" % [label, picked.size(), want.size()])
		return false
	for j in want.size():
		if int(picked[j]) != int(want[j].heights[0]):
			errs.append("[② %s 나] 예비 시작의 %d번째 높이 %d (길의 높이 %d)" % [label, j + 1, int(picked[j]), int(want[j].heights[0])])
		var got_attack := mine[j]["attack"] as AttackData
		if got_attack == null or int(got_attack.direction) != int(want[j].direction) or int(mine[j]["height"]) != int(picked[j]):
			errs.append("[② %s 나] %d번째 STRIKE의 칸이 패턴의 것과 다르다 (방향 %d · 높이 %d, 기대 방향 %d · 높이 %d)" % [label, j + 1, int(got_attack.direction) if got_attack != null else -1, int(mine[j]["height"]), int(want[j].direction), int(picked[j])])
		if j > 0 and absf(float(mine[j]["t"]) - float(mine[j - 1]["t"]) - STEP_TELL) > TIME_TOL:
			errs.append("[② %s 나] %d번째 타격의 간격 %.3f (기대 %.2f)" % [label, j + 1, float(mine[j]["t"]) - float(mine[j - 1]["t"]), STEP_TELL])
	return true


## (라) 1단 전체 상대 + 맞받는 봇: 몸통을 두 번 스치면 "되묻기"의 예비가 서고, 그 예비에는 맞받음의 창이 한 틱도 없다.
func _measure_habit(errs: Array[String], marz: OpponentData) -> void:
	var weapon := (load(WEAPON_PATH) as WeaponData).duplicate() as WeaponData
	weapon.close_bind_time = 0.0
	var rules := load(RULES_PATH) as DuelRules
	var asked := 0
	var ticks := 0
	var windows := 0
	for seed_value in range(1, HABIT_SEEDS + 1):
		if asked > 0:
			break
		var rng := RandomNumberGenerator.new()
		rng.seed = seed_value
		var core := DuelCore.new()
		var none: Array[CommissionCondition] = []
		core.setup(rules, weapon, marz.duplicate() as OpponentData, rng, none, false)
		_core = core
		var bot := Bot.new(core, {"meet_fn": _meet_mid})
		core.step(1)
		while not core.ended and core.time < rules.time_limit + 10.0:
			core.tick(DELTA)
			bot.update()
			var current := core.brain.current_attack
			if core.brain.state == DuelTypes.OpponentState.TELL and current != null and current.attack_name == HABIT_NAME:
				ticks += 1
				if core.meet_window() != DuelCore.MEET_NONE:
					windows += 1
		for tell in core.record.of_type(DuelRecord.TELL_START):
			var atk := tell["attack"] as AttackData
			if tell.has("habit") and atk != null and atk.attack_name == HABIT_NAME:
				asked += 1
	if asked < 1:
		errs.append("[② 라] 몸통을 두 번 스친 뒤 habit 열쇠가 붙은 \"%s\" 예비가 한 번도 없다 (시드 %d개)" % [HABIT_NAME, HABIT_SEEDS])
	if windows > 0:
		errs.append("[② 라] \"%s\"의 예비에 맞받음의 창이 %d틱 있다 (%d틱 중)" % [HABIT_NAME, windows, ticks])
	print("  INFO T435 되묻기 예비 %d번 · %d틱 · 맞받음의 창 %d틱" % [asked, ticks, windows])


# ================================================================ T436 그림 데이터

const MAR_ART_DIR := "res://assets/art/opponents/marzia/"
const MAR_ART_SIZES := {
	"head": Vector2i(156, 257), "head_oops": Vector2i(156, 257), "head_dizzy": Vector2i(156, 257), "hat": Vector2i(153, 63),
	"feather": Vector2i(125, 54), "torso": Vector2i(232, 434), "legs": Vector2i(220, 432), "arm": Vector2i(91, 338),
	"hand": Vector2i(86, 80), "sword": Vector2i(145, 464), "arm_up_sword": Vector2i(163, 557), "arm_up": Vector2i(121, 321),
	"arm_up_fist": Vector2i(144, 94), "arm_thrust": Vector2i(151, 194), "arm_thrust_fist": Vector2i(151, 205),
	"arm_thrust_sword": Vector2i(251, 251), "arm_thrust_blade": Vector2i(77, 57), "arm_aim": Vector2i(147, 247),
	"arm_aim_fist": Vector2i(147, 155), "arm_aim_sword": Vector2i(181, 175), "arm_aim_blade": Vector2i(105, 119),
}
const MAR_MIN_NECK_Y := -210.0
const MAR_MAX_NECK_Y := -198.0
const MAR_MIN_BARE_TOP := 324.0
const MAR_MAX_BARE_TOP := 336.0
const MAR_MIN_HEAD_MID := 252.0
const MAR_MAX_HAT_TOP := 355.0
const MAR_MIN_FOOT := 208.0
const MAR_MAX_FOOT := 220.0
const MAR_MIN_HEIGHT := 542.0
const MAR_MAX_HEIGHT := 547.0
const MAR_MIN_SMALLER := 7
const MAR_MIN_LARGER := 2
const MAR_MIN_LEGS_JOINT_Y := 12.0
## 곧은 통치마의 폭을 데이터로 지킨다(판 S2의 잰 폭 118.5 − 16).
const MAR_MIN_SKIRT_WIDTH := 102.5
## 잣대 윗끝은 몸통 그림 상자의 위 변이다(S2의 어깨 줄 −190 − 30). 머리 가운데보다는 10 이상 낮아야 한다.
const MAR_TORSO_TOP_MAX := -220.0
const MAR_SWORD_AT := Vector2(0, 19)


func t436_marzia_art() -> String:
	var errs: Array[String] = []
	var bartolo := _load_opponent(BARTOLO_PATH)
	var marz := _load_opponent(MARZIA_PATH)
	if marz == null or marz.art == null or bartolo == null or bartolo.art == null:
		return "opponent_13.tres나 그 그림이 없음"
	var art: OpponentArt = marz.art
	if art.resource_path != MARZIA_ART_PATH:
		errs.append("그림 데이터 %s (기대 %s)" % [art.resource_path, MARZIA_ART_PATH])
	if art == bartolo.art or art.resource_path == BARTOLO_ART_PATH:
		errs.append("바르톨로의 그림을 빌려 쓴다")
	_mar_check_files(errs, art, bartolo.art)
	_mar_check_arms(errs, art, bartolo.art, marz)
	_mar_check_body(errs, art, bartolo.art)
	return _ok(errs)


func _mar_check_files(errs: Array[String], art: OpponentArt, bartolo_art: OpponentArt) -> void:
	for part_name: String in Fourth.ART_PARTS:
		var part := art.get(part_name) as PartArt
		if part == null or part.texture == null or not part.texture.resource_path.begins_with(MAR_ART_DIR):
			errs.append("그림 %s: 없거나 마르치아의 폴더가 아님" % part_name)
		elif part.units_per_px.x <= 0.0 or part.units_per_px.y <= 0.0:
			errs.append("그림 %s: units_per_px %s" % [part_name, part.units_per_px])
	for file: String in MAR_ART_SIZES:
		var tex := load(MAR_ART_DIR + file + ".png") as Texture2D
		if tex == null or Vector2i(tex.get_size()) != MAR_ART_SIZES[file]:
			errs.append("%s.png의 크기 %s (기대 %s)" % [file, Vector2i(tex.get_size()) if tex != null else Vector2i.ZERO, MAR_ART_SIZES[file]])
	if art.arm_arts.size() != bartolo_art.arm_arts.size():
		errs.append("따로 그린 팔 %d개 (바르톨로 %d개)" % [art.arm_arts.size(), bartolo_art.arm_arts.size()])


func _mar_check_arms(errs: Array[String], art: OpponentArt, bartolo_art: OpponentArt, marz: OpponentData) -> void:
	if art.sword == null or art.sword.tip.x < 0.0 or art.sword.tip.y < 0.0:
		errs.append("칼 그림의 tip이 비었다")
	if not art.sword_at.is_equal_approx(MAR_SWORD_AT):
		errs.append("sword_at %s (기대 %s — 결정 286)" % [art.sword_at, MAR_SWORD_AT])
	for i in mini(art.arm_arts.size(), bartolo_art.arm_arts.size()):
		var mine: ArmArt = art.arm_arts[i]
		var his: ArmArt = bartolo_art.arm_arts[i]
		if mine.key != his.key or not is_equal_approx(mine.rotation_deg, his.rotation_deg) or mine.layers.size() != his.layers.size():
			errs.append("팔 %s: 키·회전·층 수가 바르톨로(%s)와 다름" % [mine.key, his.key])
			continue
		for k in mine.layers.size():
			var layer: ArmLayer = mine.layers[k]
			if layer.part != his.layers[k].part or layer.texture == null or not layer.texture.resource_path.begins_with(MAR_ART_DIR):
				errs.append("팔 %s 층 %d: part·그림이 어긋남" % [mine.key, k])
			elif (layer.part == 4) != (layer.outline.size() >= 6):
				errs.append("팔 %s 층 %d: 주먹의 윤곽선이 없거나 주먹이 아닌데 있음" % [mine.key, k])
			else:
				_mar_outline_inside(errs, "팔 %s 층 %d" % [mine.key, k], layer.outline, layer.texture)
		# 칼끝이 있는 층: 들어올린 팔은 칼 층(첫째), 찌르기 · 조준은 날 층(끝)이다.
		var tip_layer: ArmLayer = mine.layers[0] if mine.key == &"armUp" else mine.layers[mine.layers.size() - 1]
		if tip_layer.tip.x < 0.0 or tip_layer.tip.y < 0.0:
			errs.append("팔 %s: 칼끝 층의 tip이 비었다" % mine.key)
	if art.hand == null or art.hand.outline.size() < 6:
		errs.append("손의 윤곽선이 없음")
	else:
		_mar_outline_inside(errs, "손", art.hand.outline, art.hand.texture)
	var have: Array[StringName] = [&"Arm"]
	for arm_art in art.arm_arts:
		have.append(arm_art.key)
	var poses: Array[PoseData] = [marz.idle_pose, marz.stagger_pose, marz.complacent_pose]
	var all_attacks: Array[AttackData] = []
	_mar_gather(marz.attacks, all_attacks)
	for tier in marz.tiers:
		_mar_gather(tier.attacks, all_attacks)
	for habit in marz.habits:
		if habit.response != null:
			_mar_gather([habit.response], all_attacks)
	for atk in all_attacks:
		poses.append(atk.tell_pose)
		poses.append(atk.strike_pose)
	for pose in poses:
		if pose != null and not have.has(pose.arm_art):
			errs.append("포즈의 팔 그림 열쇠 %s가 그의 그림에 없음" % pose.arm_art)


func _mar_gather(list: Array, out: Array[AttackData]) -> void:
	for item in list:
		var atk := item as AttackData
		if atk == null:
			continue
		out.append(atk)
		_mar_gather(atk.chain, out)
		_mar_gather(atk.variants, out)


func _mar_outline_inside(errs: Array[String], label: String, outline: PackedVector2Array, tex: Texture2D) -> void:
	if tex == null:
		return
	var size := Vector2(tex.get_size())
	for p in outline:
		if p.x < 0.0 or p.y < 0.0 or p.x > size.x or p.y > size.y:
			errs.append("%s: 윤곽선의 점 %s가 그림 %s 밖" % [label, p, size])
			return


## 몸통 그림 상자의 위 변(리그 y, 골반이 원점이고 위가 −). 잣대 윗끝이 이 상자를 정한다.
func _mar_torso_top(art: OpponentArt) -> float:
	return -art.torso.joint.y * art.torso.units_per_px.y


func _mar_check_body(errs: Array[String], art: OpponentArt, bartolo_art: OpponentArt) -> void:
	if art.neck.y < MAR_MIN_NECK_Y or art.neck.y > MAR_MAX_NECK_Y:
		errs.append("neck.y %.1f (기대 %.0f~%.0f)" % [art.neck.y, MAR_MIN_NECK_Y, MAR_MAX_NECK_Y])
	if art.legs == null or art.legs.texture == null or art.torso == null or art.torso.texture == null or art.hat == null or art.head == null:
		errs.append("다리·몸통·모자·머리 그림 가운데 빈 것이 있다")
		return
	var hat_top: float = _f._hat_top(art)
	var hat_limit: float = minf(_f._hat_top(bartolo_art), MAR_MAX_HAT_TOP)
	var foot: float = _f._foot_tip(art)
	var joint_y: float = art.legs.joint.y * art.legs.units_per_px.y
	var skirt_width: float = float(art.legs.texture.get_width()) * art.legs.units_per_px.x
	var torso_top: float = _mar_torso_top(art)
	if hat_top > hat_limit + 0.01:
		errs.append("모자 쓴 꼭대기 %.2f (바르톨로의 값 %.2f와 %.0f 이하여야 한다)" % [hat_top, _f._hat_top(bartolo_art), MAR_MAX_HAT_TOP])
	for head_part: PartArt in [art.head, art.head_oops, art.head_dizzy]:
		if head_part == null:
			errs.append("머리 셋 가운데 빈 것이 있다")
			continue
		var top: float = _f._bare_top(art, head_part)
		var mid: float = top - head_part.joint.y * head_part.units_per_px.y / 2.0
		if top < MAR_MIN_BARE_TOP - 0.01 or top > MAR_MAX_BARE_TOP + 0.01:
			errs.append("모자 없는 꼭대기 %.2f (기대 %.0f~%.0f)" % [top, MAR_MIN_BARE_TOP, MAR_MAX_BARE_TOP])
		if mid < MAR_MIN_HEAD_MID - 0.01:
			errs.append("머리 가운데의 자 %.2f (%.0f 이상이어야 한다)" % [mid, MAR_MIN_HEAD_MID])
		if -torso_top > mid - 10.0 + 0.01:
			errs.append("몸통 상자의 위 변 %.1f가 머리 가운데 %.1f보다 10 이상 낮지 않다(노랑 몸통 상자가 머리 칸에 든다)" % [torso_top, -mid])
	if torso_top > MAR_TORSO_TOP_MAX + 0.01:
		errs.append("몸통 상자의 위 변 %.1f (%.0f 이하여야 한다 — 잣대 윗끝)" % [torso_top, MAR_TORSO_TOP_MAX])
	if foot < MAR_MIN_FOOT - 0.01 or foot > MAR_MAX_FOOT + 0.01:
		errs.append("발끝 %.2f (기대 %.0f~%.0f)" % [foot, MAR_MIN_FOOT, MAR_MAX_FOOT])
	if joint_y < MAR_MIN_LEGS_JOINT_Y:
		errs.append("다리 관절의 높이 %.2f (%.0f 이상이어야 윗선이 옷자락 뒤에 숨는다)" % [joint_y, MAR_MIN_LEGS_JOINT_Y])
	if skirt_width < MAR_MIN_SKIRT_WIDTH - 0.01:
		errs.append("치마 그림의 폭 %.2f (%.1f 이상 — 곧은 통치마)" % [skirt_width, MAR_MIN_SKIRT_WIDTH])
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
		print("INFO T436: %s 키 %.1f" % [file.get_basename(), height])
	print("INFO T436: 마르치아 키 %.1f (작은 사람 %d · 큰 사람 %d) · 모자 쓴 꼭대기 %.1f · 발끝 %.1f · 다리 관절 %.1f · 치마 폭 %.1f · 몸통 상자의 위 변 %.1f" % [mine, smaller, larger, hat_top, foot, joint_y, skirt_width, torso_top])
	if mine < MAR_MIN_HEIGHT - 0.01 or mine > MAR_MAX_HEIGHT + 0.01:
		errs.append("키 %.2f (기대 %.0f~%.0f)" % [mine, MAR_MIN_HEIGHT, MAR_MAX_HEIGHT])
	if smaller < MAR_MIN_SMALLER:
		errs.append("키 %.2f보다 작은 사람 %d명 (%d명 이상이어야 한다)" % [mine, smaller, MAR_MIN_SMALLER])
	if larger < MAR_MIN_LARGER:
		errs.append("키 %.2f보다 큰 사람 %d명 (%d명 이상이어야 한다)" % [mine, larger, MAR_MIN_LARGER])
