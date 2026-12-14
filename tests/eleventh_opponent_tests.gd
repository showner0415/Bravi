extends RefCounted
## T413 · T414: 열한째 상대 로산나(계획 078, 결정 2124~2127). 데이터의 틀 · 가면 놀이의 꼴.
## 몸은 제 그림이다(078b). 로드한 자원은 고치지 않는다(사본만).
## 그림 장 · 연습 화면 · 길 표는 이 파일 밖이다(C2 이후).

const Fourth := preload("res://tests/fourth_opponent_tests.gd")
const Style := preload("res://tests/style_tests.gd")
const Tenth := preload("res://tests/tenth_opponent_tests.gd")
const Borrowed := preload("res://tests/borrowed_hands.gd")
const HabitT := preload("res://tests/habit_tests.gd")
const Stage6 := preload("res://tests/stage6_tests.gd")
const Bot := preload("res://tests/duel_bots.gd")

const ROSANNA_PATH := "res://data/opponents/opponent_11.tres"
const BARTOLO_PATH := "res://data/opponents/opponent_01.tres"
const BASTIANO_PATH := "res://data/opponents/opponent_10.tres"
const BARTOLO_ART_PATH := "res://data/opponents/bartolo_art.tres"
const ROSANNA_ART_PATH := "res://data/opponents/rosanna_art.tres"
const WEAPON_PATH := "res://data/weapons/rapier.tres"
const RULES_PATH := "res://data/duel_rules.tres"
const STYLE_NAME := "가면 놀이"
const HINT_CHAIN := "박마다 받아라"
## 고유 색(결정 2124): 라일락빛.
const SIG_COLOR := Color(0.88, 0.62, 1.0, 1.0)
const FROM_DAYS: Array[int] = [25, 28, 31, 34, 122]
## 단마다의 공격 이름(결정 2126). 순서는 상관없다.
const TIER_NAMES := [
	["찌르기", "왼쪽 베기", "오른쪽 베기", "큰 베기", "가면 놀이"],
	["찌르기", "왼쪽 베기", "오른쪽 베기", "큰 베기", "가면 놀이"],
	["찌르기", "왼쪽 베기", "오른쪽 베기", "큰 베기", "가면 놀이", "겹찌르기"],
	["찌르기", "왼쪽 베기", "오른쪽 베기", "큰 베기", "가면 놀이", "겹찌르기"],
	["찌르기", "왼쪽 베기", "오른쪽 베기", "큰 베기", "가면 놀이", "겹찌르기", "찌르고 베기"],
	["찌르기", "왼쪽 베기", "오른쪽 베기", "큰 베기", "가면 놀이", "겹찌르기", "찌르고 베기"],
]
## 1단 고유 길의 줄(style_tests.gd `_row`의 꼴 — 결정 2125의 표).
const FIRST_ROWS := [
	"가면 놀이 d0 t1.00 r1.20 b1 h[0] > d0 t0.60 h[1] > d1 t0.60 h[2]",
	"가면 놀이 d0 t1.00 r0.80 b0 h[0] > d1 t0.65 h[1] > d2 t0.65 h[2]",
]
## 고유 색의 문턱 — tests/style_tests.gd t114_style_colors 덩어리 안에만 있어 같은 값으로 옮겼다(tenth_opponent_tests.gd 37~40행과 같다).
const MIN_STATE_DIST := 0.35
const MIN_HUE_GAP := 0.06
const MIN_OWN_DIST := 0.25
## T414 ⑤: 고유 예비 동작의 수와 길마다의 바닥 비율(길 수 분의 1의 절반).
const TELL_COUNT := 40
const TELL_COUNT_SIX := 120
const TELL_SEEDS := 8
const TELL_TIERS: Array[int] = [0, 1, 3, 5]
const DELTA := 1.0 / 60.0

var _tree: SceneTree
var _f: Fourth = Fourth.new()
var _s: Style = Style.new()
var _ten: Tenth = Tenth.new()
var _habit_t: HabitT = HabitT.new()


func list(tree: SceneTree) -> Array:
	_tree = tree
	return [
		{"id": "T413", "name": "열한째 상대: 이름 · 갈래 · 제 몸 · 판정 값이 바르톨로와 같다 · 단 여섯(6단은 2막 늦은 단 — 112b) · 버릇 하나 · T113 · T114", "fn": t413_eleventh_opponent},
		{"id": "T414", "name": "가면 놀이의 꼴: 같은 예비 · 쌍의 같은 첫 칸 · 휩쓸기와 이어 베기 · 귀띔 · 예비 시작에 다 정해짐", "fn": t414_mask_play},
		{"id": "T415", "name": "로산나의 그림 데이터: 스물한 장의 크기와 폴더, 팔 셋의 키 · 회전 · 층 · 윤곽선 · 칼끝, sword_at, 포즈의 팔 열쇠, 몸의 식(목 · 꼭대기 · 머리 가운데 · 모자 쓴 꼭대기 · 발끝 · 키와 순위), 다리 관절, 몸통 그림의 폭과 골반 아래", "fn": t415_rosanna_art},
	]


func cleanup() -> void:
	_tree = null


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


## 한 단의 고유 길(뿌리 + 변주). 고유 뿌리가 둘 이상이어도 차례로 모은다.
func _sig_routes(attacks: Array) -> Array[AttackData]:
	var out: Array[AttackData] = []
	for atk: AttackData in attacks:
		if not atk.signature:
			continue
		for route in _s._routes(atk):
			out.append(route)
	return out


# ================================================================ T413 데이터

func t413_eleventh_opponent() -> String:
	var errs: Array[String] = []
	var bartolo := _load_opponent(BARTOLO_PATH)
	var rosa := _load_opponent(ROSANNA_PATH)
	if rosa == null or bartolo == null:
		return "opponent_11.tres나 opponent_01.tres가 로드되지 않는다"
	# ⑦ 이름 · 갈래 · 제 몸(078b).
	if rosa.display_name != "로산나" or rosa.style_name != STYLE_NAME:
		errs.append("이름 '%s' · 갈래 '%s'" % [rosa.display_name, rosa.style_name])
	if rosa.art == null or rosa.art.resource_path != ROSANNA_ART_PATH or rosa.art.resource_path == BARTOLO_ART_PATH:
		errs.append("몸이 로산나의 그림 데이터가 아니다 (%s)" % ("없음" if rosa.art == null else rosa.art.resource_path))
	if Stage6.ART_PENDING.has("opponent_11.tres"):
		errs.append("stage6_tests.gd ART_PENDING에 opponent_11.tres가 아직 있다(078b가 비웠다)")
	# ④ 단 여섯 · 날.
	if rosa.tier_count() != 6 or rosa.tiers.size() != FROM_DAYS.size():
		errs.append("단 %d개 (기대 6)" % rosa.tier_count())
	else:
		for i in FROM_DAYS.size():
			if rosa.tiers[i].from_day != FROM_DAYS[i]:
				errs.append("%d단의 날 %d (기대 %d)" % [i + 2, rosa.tiers[i].from_day, FROM_DAYS[i]])
	var day_tiers := [rosa.tier_for_day(24), rosa.tier_for_day(25), rosa.tier_for_day(27), rosa.tier_for_day(28), rosa.tier_for_day(30), rosa.tier_for_day(31), rosa.tier_for_day(33), rosa.tier_for_day(34), rosa.tier_for_day(99), rosa.tier_for_day(121), rosa.tier_for_day(122)]
	if day_tiers != [0, 1, 1, 2, 2, 3, 3, 4, 4, 4, 5]:
		errs.append("날이 단을 못 고른다 (24 · 25 · 27 · 28 · 30 · 31 · 33 · 34 · 99 · 121 · 122 → %s)" % str(day_tiers))
	if rosa.style_label(1) != "로산나 · 가면 놀이" or rosa.style_label(25) != "로산나 · 가면 놀이 2단" or rosa.style_label(99) != "로산나 · 가면 놀이 5단" or rosa.style_label(122) != "로산나 · 가면 놀이 6단":
		errs.append("style_label '%s' · '%s' · '%s'" % [rosa.style_label(1), rosa.style_label(25), rosa.style_label(99)])
	var lists := _s._tier_lists(rosa)
	if lists.size() != TIER_NAMES.size():
		errs.append("단의 목록 %d개 (기대 %d)" % [lists.size(), TIER_NAMES.size()])
	else:
		for i in lists.size():
			var got := _names_of(lists[i])
			var want := _sorted(TIER_NAMES[i])
			if str(got) != str(want):
				errs.append("%d단의 공격 %s (기대 %s)" % [i + 1, str(got), str(want)])
	# ③ 공격 · 단 · 버릇 · 그림 · 포즈를 뺀 판정 값이 바르톨로와 같다(결정 425 · T252 ②의 칸 목록).
	_f._compare(bartolo, rosa, "opponent", errs, Fourth.FREE_FIELDS + ["attacks", "habits"] + Fourth.SWORD_FIELDS)
	_check_base_copies(errs, bartolo, rosa)
	# ⑥ 1단 고유 길의 줄.
	var rows := _s._first_tier_rows(rosa)
	if rows != FIRST_ROWS:
		errs.append("1단 고유 길 %s (기대 %s)" % [str(rows), str(FIRST_ROWS)])
	# ⑤ 버릇 하나.
	_check_habit_shape(errs, rosa)
	# ① T113.
	_limit_errors(errs, rosa)
	# ② T114.
	_color_errors(errs, rosa)
	return _ok(errs)


## 기본 공격은 바르톨로의 것을 값 그대로 옮긴 사본이다(결정 2126).
func _check_base_copies(errs: Array[String], bartolo: OpponentData, rosa: OpponentData) -> void:
	for attack_name in ["찌르기", "왼쪽 베기", "오른쪽 베기"]:
		var his: AttackData = _f._find_named(bartolo.attacks, attack_name)
		var mine: AttackData = _f._find_named(rosa.attacks, attack_name)
		if his == null or mine == null:
			errs.append("1단에 %s가 없다 (바르톨로 %s · 로산나 %s)" % [attack_name, his != null, mine != null])
			continue
		_f._compare(his, mine, attack_name, errs, Fourth.FREE_FIELDS)
	# 큰 베기: 바르톨로는 목록이나 버릇의 반응으로 갖는다. 가방 몫(weight)은 견줌 밖이다.
	var his_big: AttackData = _f._find_named(bartolo.attacks, "큰 베기")
	if his_big == null:
		for habit in bartolo.habits:
			if habit.response != null and habit.response.attack_name == "큰 베기":
				his_big = habit.response
	var my_big: AttackData = _f._find_named(rosa.attacks, "큰 베기")
	if his_big == null or my_big == null:
		errs.append("큰 베기가 없다 (바르톨로 %s · 로산나 %s)" % [his_big != null, my_big != null])
	else:
		_f._compare(his_big, my_big, "큰 베기", errs, Fourth.FREE_FIELDS + ["weight"])
	for attack_name in ["겹찌르기", "찌르고 베기"]:
		var his_named: AttackData = _f._find_named(Borrowed.tier_attacks(bartolo), attack_name)
		var my_named: AttackData = _f._find_named(Borrowed.tier_attacks(rosa), attack_name)
		if his_named == null or my_named == null:
			errs.append("%s가 없다 (바르톨로 %s · 로산나 %s)" % [attack_name, his_named != null, my_named != null])
		else:
			_f._compare(his_named, my_named, attack_name, errs, Fourth.FREE_FIELDS)


## 버릇은 하나다: 스친 부위 · 머리 · 1, 반응의 칸 줄 (1,[0]) → (1,[2]). 그녀의 어느 길의 부분열도 아니고(1656a) 폴더의 다른 상대 버릇과 겹치지 않는다.
func _check_habit_shape(errs: Array[String], rosa: OpponentData) -> void:
	if rosa.habits.size() != 1:
		errs.append("버릇 %d개 (기대 1)" % rosa.habits.size())
		return
	var habit: HabitData = rosa.habits[0]
	if habit.trigger != HabitData.Trigger.GRAZED_PART or habit.part != DuelTypes.Part.HEAD or habit.count != 1 or habit.response == null:
		errs.append("버릇이 스친 부위 · 머리 · 1이 아니다 (트리거 %d · 부위 %d · 셈 %d)" % [habit.trigger, habit.part, habit.count])
		return
	var cells: Array = _habit_t.route_cells(habit.response)
	if str(cells) != "[[1, [0]], [1, [2]]]":
		errs.append("버릇 반응의 칸 줄 %s (기대 [[1, [0]], [1, [2]]])" % str(cells))
	if habit.response.signature:
		errs.append("버릇 반응이 signature다(기본 색의 길이어야 한다)")
	if _habit_t.route_overlaps_own(habit.response, rosa):
		errs.append("[1656a] 버릇의 길이 그녀의 어느 길의 순서 있는 부분열이다")
	for path in Borrowed.opponent_paths():
		if path == ROSANNA_PATH:
			continue
		var other := _load_opponent(path)
		for other_habit: HabitData in other.habits:
			if other_habit.response == null or other_habit.trigger != habit.trigger or other_habit.part != habit.part:
				continue
			if str(_habit_t.route_cells(other_habit.response)) == str(cells):
				errs.append("버릇이 %s의 버릇과 (트리거 · 부위 · 칸 줄)이 겹친다" % other.display_name)


## T113(style_tests.gd t113_limits)의 한 상대분 — 열째 상대의 테스트와 같은 함수를 부른다.
func _limit_errors(errs: Array[String], opp: OpponentData) -> void:
	_ten._limit_errors(errs, opp)


## T114(style_tests.gd t114_style_colors)의 한 상대분: 고유 색 하나 = 라일락빛, 기본 길 · 버릇은 기본 색 셋, 상태 색 · 초록 · 기본 색과의 거리, 색상 차, 열 상대의 고유 색과의 거리.
## 둘째 표지(결정 704)는 기본 색과 색상이 가까울 때만 걸리고 라일락빛은 멀어 INFO만 찍는다.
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
	if sig_colors.is_empty():
		errs.append("%s: 고유 공격이 없다" % label)
		return
	var mine := sig_colors[0]
	if _s._rgb_dist(mine, SIG_COLOR) > 0.01:
		errs.append("%s: 고유 색 %s가 라일락빛 %s가 아니다" % [label, str(mine), str(SIG_COLOR)])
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
	print("  INFO T413 기본 색과의 색상 차 %s: %s%s" % [label, " · ".join(PackedStringArray(base_gaps)), " (둘째 표지 필요)" if near_base else ""])
	print("  INFO T413 색상 차 %s(%s): %s" % [label, opp.style_name, " · ".join(PackedStringArray(gaps))])
	if near_base:
		errs.append("%s: 고유 색이 기본 색과 같은 줄기다(라일락빛은 멀어야 한다)" % label)
	var others: Array[String] = []
	others.append_array(Style.OPPONENT_PATHS)
	others.append(BASTIANO_PATH)
	for path in others:
		var other_opp := _load_opponent(path)
		for atk: AttackData in other_opp.attacks:
			if atk.signature:
				var other_dist: float = _s._rgb_dist(mine, atk.pose_color)
				print("  INFO T413 고유 색 거리 %s: %.3f" % [other_opp.display_name, other_dist])
				if other_dist < MIN_OWN_DIST:
					errs.append("%s의 고유 색이 %s의 것과 %.3f (%.2f 이상)" % [label, other_opp.display_name, other_dist, MIN_OWN_DIST])
				break


# ================================================================ T414 가면 놀이의 꼴

func t414_mask_play() -> String:
	var errs: Array[String] = []
	var rosa := _load_opponent(ROSANNA_PATH)
	if rosa == null:
		return "opponent_11.tres가 로드되지 않는다"
	var lists := _s._tier_lists(rosa)
	var reference: AttackData = null
	for k in lists.size():
		var routes := _sig_routes(lists[k])
		var label := "%d단" % (k + 1)
		if routes.is_empty():
			errs.append("[① %s] 고유 길이 없다" % label)
			continue
		if reference == null:
			reference = routes[0]
		# ① 같은 예비.
		for route in routes:
			_same_tell_errors(errs, label, reference, route)
		# ② 쌍 · ③ 귀띔.
		for text in _pair_errors(routes):
			errs.append("[② %s] %s" % [label, text])
		for text in _hint_errors(routes):
			errs.append("[③ %s] %s" % [label, text])
		# ④ (2,[0])은 어느 고유 길 · 걸음도 쓰지 않는다(결정 1971 — 고유 길만 본다. 기본 공격은 바르톨로의 값 그대로다).
		for route in routes:
			for strike in _s._strike_list(route):
				if _uses_right_high(strike):
					errs.append("[④ %s] 오른 상단 (2,[0])을 쓴다: 방향 %d · 높이 %s" % [label, int(strike.direction), str(strike.heights)])
	for habit in rosa.habits:
		for strike in _s._strike_list(habit.response):
			if _uses_right_high(strike):
				errs.append("[④ 버릇] 오른 상단 (2,[0])을 쓴다")
	# ⑤ 코어로 잰다(1 · 2 · 4단).
	for k in TELL_TIERS:
		_measure_tells(errs, rosa, k)
	# ⑥ 어김 단언(사본).
	var second := _sig_routes(lists[1])
	if second.size() < 2:
		errs.append("[⑥] 2단의 고유 길이 둘 미만이다")
		return _ok(errs)
	var bent := second[0].duplicate() as AttackData
	bent.direction = DuelTypes.Direction.CENTER if bent.direction != DuelTypes.Direction.CENTER else DuelTypes.Direction.RIGHT
	var bent_routes: Array[AttackData] = [bent]
	for i in range(1, second.size()):
		bent_routes.append(second[i])
	if _pair_errors(bent_routes).is_empty():
		errs.append("[⑥] 쌍의 첫 칸을 바꾼 사본을 ②가 못 잡는다")
	var unhinted: Array[AttackData] = []
	var dropped := false
	for route in second:
		if not route.sweep and not dropped:
			var plain := route.duplicate() as AttackData
			plain.tell_hint = ""
			unhinted.append(plain)
			dropped = true
		else:
			unhinted.append(route)
	if not dropped or _hint_errors(unhinted).is_empty():
		errs.append("[⑥] 이어 베기 길의 tell_hint를 지운 사본을 ③이 못 잡는다")
	return _ok(errs)


func _uses_right_high(strike: AttackData) -> bool:
	return int(strike.direction) == DuelTypes.Direction.RIGHT and (strike.heights.is_empty() or strike.heights.has(DuelTypes.Height.HIGH))


## ① 한 길이 기준과 같은 예비(포즈 · 팔 · 시간 · 색 · 이름)를 갖는가.
func _same_tell_errors(errs: Array[String], label: String, reference: AttackData, route: AttackData) -> void:
	var same_pose: bool = route.tell_pose == reference.tell_pose
	if not same_pose and route.tell_pose != null and reference.tell_pose != null:
		var a: PoseData = route.tell_pose
		var b: PoseData = reference.tell_pose
		same_pose = is_equal_approx(a.arm_deg, b.arm_deg) and is_equal_approx(a.sword_deg, b.sword_deg) \
			and is_equal_approx(a.lean_deg, b.lean_deg) and a.arm_art == b.arm_art
	if not same_pose:
		errs.append("[① %s] 예비 포즈가 다르다" % label)
	if not is_equal_approx(route.hold_arm_deg, reference.hold_arm_deg):
		errs.append("[① %s] hold_arm_deg %.1f (기준 %.1f)" % [label, route.hold_arm_deg, reference.hold_arm_deg])
	if not is_equal_approx(route.tell_time, reference.tell_time):
		errs.append("[① %s] 예비 %.2f초 (기준 %.2f)" % [label, route.tell_time, reference.tell_time])
	if _s._rgb_dist(route.pose_color, reference.pose_color) > 0.01:
		errs.append("[① %s] pose_color가 다르다" % label)
	if route.attack_name != reference.attack_name:
		errs.append("[① %s] 이름 '%s' (기준 '%s')" % [label, route.attack_name, reference.attack_name])


## ② 길들을 첫 타격의 칸(방향 · 높이)으로 묶으면 묶음마다 휩쓸기 하나 · 이어 베기 하나이고 둘째 칸이 다르다.
func _pair_errors(routes: Array[AttackData]) -> Array[String]:
	var out: Array[String] = []
	var groups := {}
	for route in routes:
		var key := "%d%s" % [int(route.direction), str(route.heights)]
		var group: Array = groups.get(key, [])
		group.append(route)
		groups[key] = group
	var sweeps_total := 0
	var chains_total := 0
	for key: String in groups:
		var group: Array = groups[key]
		var sweep: AttackData = null
		var chain: AttackData = null
		var sweeps := 0
		var chains := 0
		for route: AttackData in group:
			if route.sweep:
				sweeps += 1
				sweep = route
			else:
				chains += 1
				chain = route
		sweeps_total += sweeps
		chains_total += chains
		if sweeps != 1 or chains != 1:
			out.append("첫 칸 %s의 묶음이 휩쓸기 %d · 이어 베기 %d (기대 1 · 1)" % [key, sweeps, chains])
			continue
		if sweep.chain.is_empty() or chain.chain.is_empty():
			out.append("첫 칸 %s의 쌍에 걸음이 없다" % key)
			continue
		var s2 := sweep.chain[0] as AttackData
		var c2 := chain.chain[0] as AttackData
		if int(s2.direction) == int(c2.direction) and s2.heights == c2.heights:
			out.append("첫 칸 %s의 쌍의 둘째 칸이 같다 (방향 %d · 높이 %s)" % [key, int(s2.direction), str(s2.heights)])
	if sweeps_total != chains_total:
		out.append("휩쓸기 길 %d · 이어 베기 길 %d (수가 같아야 한다)" % [sweeps_total, chains_total])
	return out


## ③ 이어 베기 길만 "박마다 받아라"를 갖고 휩쓸기 길의 tell_hint는 비었다.
func _hint_errors(routes: Array[AttackData]) -> Array[String]:
	var out: Array[String] = []
	for route in routes:
		if route.sweep:
			if route.tell_hint != "":
				out.append("휩쓸기 길에 tell_hint '%s'가 있다" % route.tell_hint)
		elif route.tell_hint != HINT_CHAIN:
			out.append("이어 베기 길의 tell_hint '%s' (기대 '%s')" % [route.tell_hint, HINT_CHAIN])
	return out


## ⑤ 그 단의 고유 뿌리 하나를 되풀이하는 상대로 고유 예비 마흔 번을 돌려 길마다 센다(시드를 바꿔 가며 이어 채운다).
func _measure_tells(errs: Array[String], rosa: OpponentData, tier_index: int) -> void:
	var label := "%d단" % (tier_index + 1)
	# 6단은 길 여섯이라 40으로는 바닥 밑 확률이 크다(결정 2939 덧) — 바닥 비율은 그대로, 수만 120.
	var want := TELL_COUNT_SIX if tier_index == 5 else TELL_COUNT
	var seeds := TELL_SEEDS * 3 if tier_index == 5 else TELL_SEEDS
	var tiered := rosa.at_tier(tier_index)
	var root: AttackData = null
	for atk in tiered.attacks:
		if atk.signature:
			root = atk
			break
	if root == null:
		errs.append("[⑤ %s] 고유 뿌리가 없다" % label)
		return
	var routes := _s._routes(root)
	var drill := tiered.drill(root)
	drill.opening_chance = 1.0
	drill.idle_time_min = 1.0
	drill.idle_time_max = 1.0
	var weapon := (load(WEAPON_PATH) as WeaponData).duplicate() as WeaponData
	weapon.close_bind_time = 0.0
	var rules := load(RULES_PATH) as DuelRules
	var counts: Array[int] = []
	for i in routes.size():
		counts.append(0)
	var seen := 0
	var mismatched := 0
	for seed_value in range(1, seeds + 1):
		if seen >= want:
			break
		var rng := RandomNumberGenerator.new()
		rng.seed = seed_value
		var core := DuelCore.new()
		var none: Array[CommissionCondition] = []
		core.setup(rules, weapon, drill, rng, none, false)
		var bot := Bot.new(core, {})
		core.step(1)
		var known := 0
		while not core.ended and core.time < rules.time_limit + 10.0 and seen < want:
			core.tick(DELTA)
			var tells: Array = core.record.of_type(DuelRecord.TELL_START)
			while known < tells.size() and seen < want:
				var ev: Dictionary = tells[known]
				known += 1
				var atk := ev["attack"] as AttackData
				var index := routes.find(atk)
				if index < 0:
					errs.append("[⑤ %s] 뽑힌 길이 이 단의 길 목록에 없다 (%s)" % [label, atk.attack_name if atk != null else "null"])
					seen += 1
					continue
				counts[index] += 1
				seen += 1
				var picked_heights: Array = ev["heights"]
				if core.brain.is_sweep() != atk.sweep:
					mismatched += 1
					errs.append("[⑤ %s] 예비 시작의 is_sweep() %s가 뽑힌 길의 sweep %s와 다르다" % [label, core.brain.is_sweep(), atk.sweep])
				if picked_heights.size() != 1 + atk.chain.size():
					mismatched += 1
					errs.append("[⑤ %s] 뽑힌 높이 %d개 (타격 %d개)" % [label, picked_heights.size(), 1 + atk.chain.size()])
			bot.update()
	if seen < want:
		errs.append("[⑤ %s] 고유 예비 %d번만 났다 (기대 %d)" % [label, seen, want])
	var floor_count := float(want) * 0.5 / float(routes.size())
	for i in routes.size():
		if float(counts[i]) < floor_count:
			errs.append("[⑤ %s] 길 %d(%s)가 %d번 (바닥 %.1f)" % [label, i, "휩쓸기" if routes[i].sweep else "이어 베기", counts[i], floor_count])
	print("  INFO T414 %s 고유 예비 %d번의 길별 수 %s (바닥 %.1f · 어긋남 %d)" % [label, seen, str(counts), floor_count, mismatched])


# ================================================================ T415 그림 데이터(계획 078b, 결정 2143)

const ROS_ART_DIR := "res://assets/art/opponents/rosanna/"
## 스물한 장의 크기(파츠는 P1a 시트, 팔은 A1a 시트 — 자르기의 출력).
const ROS_ART_SIZES := {
	"head": Vector2i(212, 229), "head_oops": Vector2i(211, 229), "head_dizzy": Vector2i(211, 229), "hat": Vector2i(219, 100),
	"feather": Vector2i(194, 88), "torso": Vector2i(320, 393), "legs": Vector2i(146, 416), "arm": Vector2i(75, 292),
	"hand": Vector2i(98, 97), "sword": Vector2i(129, 424), "arm_up_sword": Vector2i(161, 556), "arm_up": Vector2i(106, 311),
	"arm_up_fist": Vector2i(145, 100), "arm_thrust": Vector2i(168, 120), "arm_thrust_fist": Vector2i(168, 239),
	"arm_thrust_sword": Vector2i(287, 301), "arm_thrust_blade": Vector2i(61, 50), "arm_aim": Vector2i(135, 128),
	"arm_aim_fist": Vector2i(135, 191), "arm_aim_sword": Vector2i(191, 203), "arm_aim_blade": Vector2i(105, 104),
}
const ROS_MIN_NECK_Y := -212.0
const ROS_MAX_NECK_Y := -200.0
const ROS_MIN_BARE_TOP := 312.0
const ROS_MAX_BARE_TOP := 326.0
const ROS_MIN_HEAD_MID := 252.0
const ROS_MAX_HAT_TOP := 355.0
const ROS_MIN_FOOT := 206.0
const ROS_MAX_FOOT := 216.0
const ROS_MIN_HEIGHT := 521.0
const ROS_MAX_HEIGHT := 535.0
const ROS_MIN_SMALLER := 3
const ROS_MIN_LARGER := 4
const ROS_MIN_LEGS_JOINT_Y := 12.0
## 넓은 망토를 데이터로 지킨다(몸통 그림의 폭 ≥ 160)와 짧은 조끼(골반 아래 ≤ 30).
const ROS_MIN_TORSO_WIDTH := 160.0
const ROS_MAX_TORSO_BELOW := 30.0
const ROS_SWORD_AT := Vector2(0, 19)


func t415_rosanna_art() -> String:
	var errs: Array[String] = []
	var bartolo := _load_opponent(BARTOLO_PATH)
	var rosa := _load_opponent(ROSANNA_PATH)
	if rosa == null or rosa.art == null or bartolo == null or bartolo.art == null:
		return "opponent_11.tres나 그 그림이 없음"
	var art: OpponentArt = rosa.art
	if art.resource_path != ROSANNA_ART_PATH:
		errs.append("그림 데이터 %s (기대 %s)" % [art.resource_path, ROSANNA_ART_PATH])
	if art == bartolo.art or art.resource_path == BARTOLO_ART_PATH:
		errs.append("바르톨로의 그림을 빌려 쓴다")
	_ros_check_files(errs, art, bartolo.art)
	_ros_check_arms(errs, art, bartolo.art, rosa)
	_ros_check_body(errs, art, bartolo.art)
	return _ok(errs)


func _ros_check_files(errs: Array[String], art: OpponentArt, bartolo_art: OpponentArt) -> void:
	for part_name: String in Fourth.ART_PARTS:
		var part := art.get(part_name) as PartArt
		if part == null or part.texture == null or not part.texture.resource_path.begins_with(ROS_ART_DIR):
			errs.append("그림 %s: 없거나 로산나의 폴더가 아님" % part_name)
		elif part.units_per_px.x <= 0.0 or part.units_per_px.y <= 0.0:
			errs.append("그림 %s: units_per_px %s" % [part_name, part.units_per_px])
	for file: String in ROS_ART_SIZES:
		var tex := load(ROS_ART_DIR + file + ".png") as Texture2D
		if tex == null or Vector2i(tex.get_size()) != ROS_ART_SIZES[file]:
			errs.append("%s.png의 크기 %s (기대 %s)" % [file, Vector2i(tex.get_size()) if tex != null else Vector2i.ZERO, ROS_ART_SIZES[file]])
	if art.arm_arts.size() != bartolo_art.arm_arts.size():
		errs.append("따로 그린 팔 %d개 (바르톨로 %d개)" % [art.arm_arts.size(), bartolo_art.arm_arts.size()])


func _ros_check_arms(errs: Array[String], art: OpponentArt, bartolo_art: OpponentArt, rosa: OpponentData) -> void:
	if art.sword == null or art.sword.tip.x < 0.0 or art.sword.tip.y < 0.0:
		errs.append("칼 그림의 tip이 비었다")
	if not art.sword_at.is_equal_approx(ROS_SWORD_AT):
		errs.append("sword_at %s (기대 %s — 결정 286)" % [art.sword_at, ROS_SWORD_AT])
	for i in mini(art.arm_arts.size(), bartolo_art.arm_arts.size()):
		var mine: ArmArt = art.arm_arts[i]
		var his: ArmArt = bartolo_art.arm_arts[i]
		if mine.key != his.key or not is_equal_approx(mine.rotation_deg, his.rotation_deg) or mine.layers.size() != his.layers.size():
			errs.append("팔 %s: 키·회전·층 수가 바르톨로(%s)와 다름" % [mine.key, his.key])
			continue
		for k in mine.layers.size():
			var layer: ArmLayer = mine.layers[k]
			if layer.part != his.layers[k].part or layer.texture == null or not layer.texture.resource_path.begins_with(ROS_ART_DIR):
				errs.append("팔 %s 층 %d: part·그림이 어긋남" % [mine.key, k])
			elif (layer.part == 4) != (layer.outline.size() >= 6):
				errs.append("팔 %s 층 %d: 주먹의 윤곽선이 없거나 주먹이 아닌데 있음" % [mine.key, k])
			else:
				_ros_outline_inside(errs, "팔 %s 층 %d" % [mine.key, k], layer.outline, layer.texture)
		# 칼끝이 있는 층: 들어올린 팔은 칼 층(첫째), 찌르기 · 조준은 날 층(끝)이다.
		var tip_layer: ArmLayer = mine.layers[0] if mine.key == &"armUp" else mine.layers[mine.layers.size() - 1]
		if tip_layer.tip.x < 0.0 or tip_layer.tip.y < 0.0:
			errs.append("팔 %s: 칼끝 층의 tip이 비었다" % mine.key)
	if art.hand == null or art.hand.outline.size() < 6:
		errs.append("손의 윤곽선이 없음")
	else:
		_ros_outline_inside(errs, "손", art.hand.outline, art.hand.texture)
	var have: Array[StringName] = [&"Arm"]
	for arm_art in art.arm_arts:
		have.append(arm_art.key)
	var poses: Array[PoseData] = [rosa.idle_pose, rosa.stagger_pose, rosa.complacent_pose]
	var all_attacks: Array[AttackData] = []
	_ros_gather(rosa.attacks, all_attacks)
	for tier in rosa.tiers:
		_ros_gather(tier.attacks, all_attacks)
	for habit in rosa.habits:
		if habit.response != null:
			_ros_gather([habit.response], all_attacks)
	for atk in all_attacks:
		poses.append(atk.tell_pose)
		poses.append(atk.strike_pose)
	for pose in poses:
		if pose != null and not have.has(pose.arm_art):
			errs.append("포즈의 팔 그림 열쇠 %s가 그녀의 그림에 없음" % pose.arm_art)


func _ros_gather(list: Array, out: Array[AttackData]) -> void:
	for item in list:
		var atk := item as AttackData
		if atk == null:
			continue
		out.append(atk)
		_ros_gather(atk.chain, out)
		_ros_gather(atk.variants, out)


func _ros_outline_inside(errs: Array[String], label: String, outline: PackedVector2Array, tex: Texture2D) -> void:
	if tex == null:
		return
	var size := Vector2(tex.get_size())
	for p in outline:
		if p.x < 0.0 or p.y < 0.0 or p.x > size.x or p.y > size.y:
			errs.append("%s: 윤곽선의 점 %s가 그림 %s 밖" % [label, p, size])
			return


func _ros_torso_below(art: OpponentArt) -> float:
	return (float(art.torso.texture.get_height()) - art.torso.joint.y) * art.torso.units_per_px.y


func _ros_check_body(errs: Array[String], art: OpponentArt, bartolo_art: OpponentArt) -> void:
	if art.neck.y < ROS_MIN_NECK_Y or art.neck.y > ROS_MAX_NECK_Y:
		errs.append("neck.y %.1f (기대 %.0f~%.0f)" % [art.neck.y, ROS_MIN_NECK_Y, ROS_MAX_NECK_Y])
	if art.legs == null or art.legs.texture == null or art.torso == null or art.torso.texture == null or art.hat == null or art.head == null:
		errs.append("다리·몸통·모자·머리 그림 가운데 빈 것이 있다")
		return
	var hat_top: float = _f._hat_top(art)
	var hat_limit: float = minf(_f._hat_top(bartolo_art), ROS_MAX_HAT_TOP)
	var foot: float = _f._foot_tip(art)
	var joint_y: float = art.legs.joint.y * art.legs.units_per_px.y
	var below: float = _ros_torso_below(art)
	var width: float = float(art.torso.texture.get_width()) * art.torso.units_per_px.x
	if hat_top > hat_limit + 0.01:
		errs.append("모자 쓴 꼭대기 %.2f (바르톨로의 값 %.2f와 %.0f 이하여야 한다)" % [hat_top, _f._hat_top(bartolo_art), ROS_MAX_HAT_TOP])
	for head_part: PartArt in [art.head, art.head_oops, art.head_dizzy]:
		if head_part == null:
			errs.append("머리 셋 가운데 빈 것이 있다")
			continue
		var top: float = _f._bare_top(art, head_part)
		var mid: float = top - head_part.joint.y * head_part.units_per_px.y / 2.0
		if top < ROS_MIN_BARE_TOP - 0.01 or top > ROS_MAX_BARE_TOP + 0.01:
			errs.append("모자 없는 꼭대기 %.2f (기대 %.0f~%.0f)" % [top, ROS_MIN_BARE_TOP, ROS_MAX_BARE_TOP])
		if mid < ROS_MIN_HEAD_MID - 0.01:
			errs.append("머리 가운데의 자 %.2f (%.0f 이상이어야 한다)" % [mid, ROS_MIN_HEAD_MID])
	if foot < ROS_MIN_FOOT - 0.01 or foot > ROS_MAX_FOOT + 0.01:
		errs.append("발끝 %.2f (기대 %.0f~%.0f)" % [foot, ROS_MIN_FOOT, ROS_MAX_FOOT])
	if joint_y < ROS_MIN_LEGS_JOINT_Y:
		errs.append("다리 관절의 높이 %.2f (%.0f 이상이어야 윗선이 옷자락 뒤에 숨는다)" % [joint_y, ROS_MIN_LEGS_JOINT_Y])
	if width < ROS_MIN_TORSO_WIDTH - 0.01:
		errs.append("몸통 그림의 폭 %.2f (%.0f 이상 — 넓은 망토)" % [width, ROS_MIN_TORSO_WIDTH])
	if below > ROS_MAX_TORSO_BELOW + 0.01:
		errs.append("몸통 그림의 골반 아래 길이 %.2f (%.0f 이하 — 조끼가 짧아 다리가 보인다)" % [below, ROS_MAX_TORSO_BELOW])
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
		print("INFO T415: %s 키 %.1f · 몸통 그림의 골반 아래 %.1f" % [file.get_basename(), height, _ros_torso_below(opp.art)])
	print("INFO T415: 로산나 키 %.1f (작은 사람 %d · 큰 사람 %d) · 모자 쓴 꼭대기 %.1f · 발끝 %.1f · 다리 관절 %.1f · 몸통 그림의 폭 %.1f · 골반 아래 %.1f" % [mine, smaller, larger, hat_top, foot, joint_y, width, below])
	if mine < ROS_MIN_HEIGHT - 0.01 or mine > ROS_MAX_HEIGHT + 0.01:
		errs.append("키 %.2f (기대 %.0f~%.0f)" % [mine, ROS_MIN_HEIGHT, ROS_MAX_HEIGHT])
	if smaller < ROS_MIN_SMALLER:
		errs.append("키 %.2f보다 작은 사람 %d명 (%d명 이상이어야 한다)" % [mine, smaller, ROS_MIN_SMALLER])
	if larger < ROS_MIN_LARGER:
		errs.append("키 %.2f보다 큰 사람 %d명 (%d명 이상이어야 한다)" % [mine, larger, ROS_MIN_LARGER])
