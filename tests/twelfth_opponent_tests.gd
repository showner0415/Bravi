extends RefCounted
## T431 · T432 · T433: 열둘째 상대 페루초(계획 082 · 082b, 결정 2331~2333 · 2338). 데이터의 틀 · 교본대로의 꼴.
## 몸은 제 몸이다(082b — ferruccio_art.tres). 로드한 자원은 고치지 않는다(사본만).
## 그림 장 · 연습 화면 · 길 표는 이 파일 밖이다(C2 이후).

const Fourth := preload("res://tests/fourth_opponent_tests.gd")
const Style := preload("res://tests/style_tests.gd")
const Tenth := preload("res://tests/tenth_opponent_tests.gd")
const Borrowed := preload("res://tests/borrowed_hands.gd")
const HabitT := preload("res://tests/habit_tests.gd")
const Stage6 := preload("res://tests/stage6_tests.gd")
const Bot := preload("res://tests/duel_bots.gd")

const FERRUCCIO_PATH := "res://data/opponents/opponent_12.tres"
const BARTOLO_PATH := "res://data/opponents/opponent_01.tres"
const BASTIANO_PATH := "res://data/opponents/opponent_10.tres"
const ROSANNA_PATH := "res://data/opponents/opponent_11.tres"
const BARTOLO_ART_PATH := "res://data/opponents/bartolo_art.tres"
const FERRUCCIO_ART_PATH := "res://data/opponents/ferruccio_art.tres"
const WEAPON_PATH := "res://data/weapons/rapier.tres"
const RULES_PATH := "res://data/duel_rules.tres"
const STYLE_NAME := "교본대로"
## 고유 색(결정 2331): 올리브빛.
const SIG_COLOR := Color(0.4, 0.6, 0.15, 1.0)
const FROM_DAYS: Array[int] = [41, 44, 47, 50, 55, 186]
## 6단 늦은 단(결정 2620): 셋째 앞에서 한 박을 더 쉰다. 걸음 둘 가운데 마지막 하나만 1.3이다.
const LATE_NAME := "교본에 없는 박"
const LATE_HINT := "하나, 둘 — 셋"
const HELD_TELL := 1.3
const LATE_TIER_INDEX := 5
const WANT_LATE := 2
## 7단 앞당긴 셈(결정 3147): 넘김과 같은 칸에서 송곳만 처음 연 줄에 선다.
const SETTLE_NAME := "앞당긴 셈"
const SETTLE_TIER_INDEX := 6
const WANT_SETTLE := 2
## 단마다의 공격 이름(결정 2332). 순서는 상관없다.
const TIER_NAMES := [
	["찌르기", "왼쪽 베기", "오른쪽 베기", "큰 베기", "교본대로"],
	["찌르기", "왼쪽 베기", "오른쪽 베기", "큰 베기", "교본대로"],
	["찌르기", "왼쪽 베기", "오른쪽 베기", "큰 베기", "교본대로", "겹찌르기"],
	["찌르기", "왼쪽 베기", "오른쪽 베기", "큰 베기", "교본대로", "겹찌르기"],
	["찌르기", "왼쪽 베기", "오른쪽 베기", "큰 베기", "교본대로", "겹찌르기"],
	["찌르기", "왼쪽 베기", "오른쪽 베기", "큰 베기", "교본대로", "겹찌르기"],
	["찌르기", "왼쪽 베기", "오른쪽 베기", "큰 베기", "교본대로", "겹찌르기"],
]
## 1단 고유 길의 줄(style_tests.gd `_row`의 꼴 — 결정 2331의 표 a1 · a0 · a2).
const FIRST_ROWS := [
	"교본대로 d1 t1.30 r1.00 b0 h[0] > d1 t0.65 h[1] c[1]",
	"교본대로 d0 t1.30 r1.00 b0 h[0] > d0 t0.65 h[1] c[0]",
	"교본대로 d2 t1.30 r1.00 b0 h[0] > d2 t0.65 h[1] c[2]",
]
## 고유 색의 문턱 — tests/style_tests.gd t114_style_colors 덩어리 안에만 있어 같은 값으로 옮겼다(eleventh_opponent_tests.gd와 같다).
const MIN_STATE_DIST := 0.35
const MIN_HUE_GAP := 0.06
const MIN_OWN_DIST := 0.25
## 결정 2331: 한 박 · 두 박 · 길의 빈틈 · 고유 뿌리의 무게.
const STEP_TELL := 0.65
const ROOT_TELL := 1.3
const ROOT_RECOVERY := 1.0
const ROOT_WEIGHT := 2.0
## 코어의 t가 1/60초 단위라 T164와 같은 폭.
const TIME_TOL := 0.04
## T432 ④: 고유 예비 동작의 수와 길마다의 바닥 비율(길 수 분의 1의 절반).
const TELL_COUNT := 40
const TELL_SEEDS := 8
const TELL_TIERS: Array[int] = [0, 1, 4]
const DELTA := 1.0 / 60.0

var _tree: SceneTree
var _f: Fourth = Fourth.new()
var _s: Style = Style.new()
var _ten: Tenth = Tenth.new()
var _habit_t: HabitT = HabitT.new()


func list(tree: SceneTree) -> Array:
	_tree = tree
	return [
		{"id": "T431", "name": "열둘째 상대: 이름 · 갈래 · 제 몸(082b) · 판정 값이 바르톨로와 같다 · 단 다섯 · 버릇 하나 · T113 · T114", "fn": t431_twelfth_opponent},
		{"id": "T432", "name": "교본대로의 꼴: 한 박 · 두 박 예비 · 한 줄 층층 · 마지막 줄 가림 · 넘김은 이웃 한 줄 · 예비 시작에 다 보임", "fn": t432_by_the_book},
		{"id": "T433", "name": "페루초의 그림 데이터: 제 폴더 · 애셋 크기 · 팔 열쇠 · tip · 윤곽선 · 몸의 식(키 · 순위 · 골반 아래 · 폭)", "fn": t433_ferruccio_art},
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


# ================================================================ T431 데이터

func t431_twelfth_opponent() -> String:
	var errs: Array[String] = []
	var bartolo := _load_opponent(BARTOLO_PATH)
	var ferr := _load_opponent(FERRUCCIO_PATH)
	if ferr == null or bartolo == null:
		return "opponent_12.tres나 opponent_01.tres가 로드되지 않는다"
	# ⑦ 이름 · 갈래 · 제 몸(082b가 제 그림을 주었다 — 빌린 몸은 ART_PENDING에 없다).
	if ferr.display_name != "페루초" or ferr.style_name != STYLE_NAME:
		errs.append("이름 '%s' · 갈래 '%s'" % [ferr.display_name, ferr.style_name])
	if ferr.art == null or ferr.art.resource_path != FERRUCCIO_ART_PATH or ferr.art.resource_path == BARTOLO_ART_PATH:
		errs.append("몸이 제 그림(ferruccio_art.tres)이 아니다 (%s)" % ("없음" if ferr.art == null else ferr.art.resource_path))
	if Stage6.ART_PENDING.has("opponent_12.tres"):
		errs.append("stage6_tests.gd ART_PENDING에 opponent_12.tres가 아직 있다(082b가 비웠다)")
	# ④ 단 여섯 · 날.
	if ferr.tier_count() != 7 or ferr.tiers.size() != FROM_DAYS.size():
		errs.append("단 %d개 (기대 7)" % ferr.tier_count())
	else:
		for i in FROM_DAYS.size():
			if ferr.tiers[i].from_day != FROM_DAYS[i]:
				errs.append("%d단의 날 %d (기대 %d)" % [i + 2, ferr.tiers[i].from_day, FROM_DAYS[i]])
	var day_tiers := [ferr.tier_for_day(40), ferr.tier_for_day(41), ferr.tier_for_day(43), ferr.tier_for_day(44), ferr.tier_for_day(46), ferr.tier_for_day(47), ferr.tier_for_day(49), ferr.tier_for_day(50), ferr.tier_for_day(54), ferr.tier_for_day(55), ferr.tier_for_day(99), ferr.tier_for_day(185), ferr.tier_for_day(186)]
	if day_tiers != [0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 5, 6]:
		errs.append("날이 단을 못 고른다 (40 · 41 · 43 · 44 · 46 · 47 · 49 · 50 · 54 · 55 · 99 · 185 · 186 → %s)" % str(day_tiers))
	if ferr.style_label(1) != "페루초 · 교본대로" or ferr.style_label(41) != "페루초 · 교본대로 2단" or ferr.style_label(99) != "페루초 · 교본대로 6단":
		errs.append("style_label '%s' · '%s' · '%s'" % [ferr.style_label(1), ferr.style_label(41), ferr.style_label(99)])
	if ferr.style_label(186) != "페루초 · 교본대로 7단":
		errs.append("style_label(186) '%s' (기대 '페루초 · 교본대로 7단')" % ferr.style_label(186))
	var lists := _s._tier_lists(ferr)
	if lists.size() != TIER_NAMES.size():
		errs.append("단의 목록 %d개 (기대 %d)" % [lists.size(), TIER_NAMES.size()])
	else:
		for i in lists.size():
			var got := _names_of(lists[i])
			var want := _sorted(TIER_NAMES[i])
			if str(got) != str(want):
				errs.append("%d단의 공격 %s (기대 %s)" % [i + 1, str(got), str(want)])
	# ③ 공격 · 단 · 버릇 · 그림 · 포즈를 뺀 판정 값이 바르톨로와 같다(결정 425 · T252 ②의 칸 목록).
	_f._compare(bartolo, ferr, "opponent", errs, Fourth.FREE_FIELDS + ["attacks", "habits"] + Fourth.SWORD_FIELDS)
	_check_base_copies(errs, bartolo, ferr)
	# ⑥ 1단 고유 길의 줄.
	var rows := _s._first_tier_rows(ferr)
	if rows != FIRST_ROWS:
		errs.append("1단 고유 길 %s (기대 %s)" % [str(rows), str(FIRST_ROWS)])
	# ⑤ 버릇 하나.
	_check_habit_shape(errs, ferr)
	# ① T113.
	_limit_errors(errs, ferr)
	# ② T114.
	_color_errors(errs, ferr)
	return _ok(errs)


## 기본 공격은 바르톨로의 것을 값 그대로 옮긴 사본이다(결정 2332). 찌르고 베기는 쓰지 않는다.
func _check_base_copies(errs: Array[String], bartolo: OpponentData, ferr: OpponentData) -> void:
	for attack_name in ["찌르기", "왼쪽 베기", "오른쪽 베기"]:
		var his: AttackData = _f._find_named(bartolo.attacks, attack_name)
		var mine: AttackData = _f._find_named(ferr.attacks, attack_name)
		if his == null or mine == null:
			errs.append("1단에 %s가 없다 (바르톨로 %s · 페루초 %s)" % [attack_name, his != null, mine != null])
			continue
		_f._compare(his, mine, attack_name, errs, Fourth.FREE_FIELDS)
	# 큰 베기: 바르톨로는 목록이나 버릇의 반응으로 갖는다. 가방 몫(weight)은 견줌 밖이다.
	var his_big: AttackData = _f._find_named(bartolo.attacks, "큰 베기")
	if his_big == null:
		for habit in bartolo.habits:
			if habit.response != null and habit.response.attack_name == "큰 베기":
				his_big = habit.response
	var my_big: AttackData = _f._find_named(ferr.attacks, "큰 베기")
	if his_big == null or my_big == null:
		errs.append("큰 베기가 없다 (바르톨로 %s · 페루초 %s)" % [his_big != null, my_big != null])
	else:
		_f._compare(his_big, my_big, "큰 베기", errs, Fourth.FREE_FIELDS + ["weight"])
	var his_named: AttackData = _f._find_named(Borrowed.tier_attacks(bartolo), "겹찌르기")
	var my_named: AttackData = _f._find_named(Borrowed.tier_attacks(ferr), "겹찌르기")
	if his_named == null or my_named == null:
		errs.append("겹찌르기가 없다 (바르톨로 %s · 페루초 %s)" % [his_named != null, my_named != null])
	else:
		_f._compare(his_named, my_named, "겹찌르기", errs, Fourth.FREE_FIELDS)
	for atk in Borrowed.tier_attacks(ferr):
		if atk.attack_name == "찌르고 베기":
			errs.append("찌르고 베기를 쓴다(결정 2332 — 쓰지 않는다)")
			break


## 버릇은 하나다: 스친 부위 · 칼 든 손 · 2, 반응의 칸 줄 (0,[1]) → (2,[1]). 그의 어느 길의 부분열도 아니고(1656a) 폴더의 다른 상대 버릇과 겹치지 않는다.
func _check_habit_shape(errs: Array[String], ferr: OpponentData) -> void:
	if ferr.habits.size() != 1:
		errs.append("버릇 %d개 (기대 1)" % ferr.habits.size())
		return
	var habit: HabitData = ferr.habits[0]
	if habit.trigger != HabitData.Trigger.GRAZED_PART or habit.part != DuelTypes.Part.SWORD_HAND or habit.count != 2 or habit.response == null:
		errs.append("버릇이 스친 부위 · 칼 든 손 · 2가 아니다 (트리거 %d · 부위 %d · 셈 %d)" % [habit.trigger, habit.part, habit.count])
		return
	var cells: Array = _habit_t.route_cells(habit.response)
	if str(cells) != "[[0, [1]], [2, [1]]]":
		errs.append("버릇 반응의 칸 줄 %s (기대 [[0, [1]], [2, [1]]])" % str(cells))
	if habit.response.signature:
		errs.append("버릇 반응이 signature다(기본 색의 길이어야 한다)")
	if _habit_t.route_overlaps_own(habit.response, ferr):
		errs.append("[1656a] 버릇의 길이 그의 어느 길의 순서 있는 부분열이다")
	for path in Borrowed.opponent_paths():
		if path == FERRUCCIO_PATH:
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


## T114(style_tests.gd t114_style_colors)의 한 상대분: 고유 색 하나 = 올리브빛, 기본 길 · 버릇은 기본 색 셋, 상태 색 · 초록 · 기본 색과의 거리, 색상 차, 열한 상대의 고유 색과의 거리.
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
		errs.append("%s: 고유 색 %s가 올리브빛 %s가 아니다" % [label, str(mine), str(SIG_COLOR)])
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
	print("  INFO T431 기본 색과의 색상 차 %s: %s%s" % [label, " · ".join(PackedStringArray(base_gaps)), " (둘째 표지 필요)" if near_base else ""])
	print("  INFO T431 색상 차 %s(%s): %s" % [label, opp.style_name, " · ".join(PackedStringArray(gaps))])
	if near_base:
		errs.append("%s: 고유 색이 기본 색과 같은 줄기다(올리브빛은 멀어야 한다)" % label)
	var others: Array[String] = []
	others.append_array(Style.OPPONENT_PATHS)
	others.append(BASTIANO_PATH)
	others.append(ROSANNA_PATH)
	for path in others:
		var other_opp := _load_opponent(path)
		for atk: AttackData in other_opp.attacks:
			if atk.signature:
				var other_dist: float = _s._rgb_dist(mine, atk.pose_color)
				print("  INFO T431 고유 색 거리 %s: %.3f" % [other_opp.display_name, other_dist])
				if other_dist < MIN_OWN_DIST:
					errs.append("%s의 고유 색이 %s의 것과 %.3f (%.2f 이상)" % [label, other_opp.display_name, other_dist, MIN_OWN_DIST])
				break


# ================================================================ T432 교본대로의 꼴

func t432_by_the_book() -> String:
	var errs: Array[String] = []
	var ferr := _load_opponent(FERRUCCIO_PATH)
	if ferr == null:
		return "opponent_12.tres가 로드되지 않는다"
	var lists := _s._tier_lists(ferr)
	var heads: Array[AttackData] = []
	var sigs_all: Array[AttackData] = []
	var habit_roots: Array[AttackData] = []
	for k in lists.size():
		var attacks: Array = lists[k]
		for atk: AttackData in attacks:
			for route in _s._routes(atk):
				heads.append(route)
			# 고유 뿌리의 무게(결정 2331).
			if atk.signature and not is_equal_approx(atk.weight, ROOT_WEIGHT):
				errs.append("[① %d단] 고유 뿌리의 무게 %.2f (기대 %.2f)" % [k + 1, atk.weight, ROOT_WEIGHT])
		var sigs := _sig_routes(attacks)
		if sigs.is_empty():
			errs.append("[② %d단] 고유 길이 없다" % (k + 1))
			continue
		sigs_all.append_array(sigs)
		for text in _layer_errors(sigs, k >= 4):
			errs.append("[② %d단] %s" % [k + 1, text])
		var late_count := 0
		var settle_count := 0
		for route in sigs:
			if route.attack_name == LATE_NAME:
				late_count += 1
			elif route.attack_name == SETTLE_NAME:
				settle_count += 1
		# 6단의 늦은 박은 7단도 품는다(7단은 6단의 길 위에 새 길을 더한다 — 결정 3147).
		if k < LATE_TIER_INDEX and late_count > 0:
			errs.append("[⑥ %d단] '%s' 길이 %d단 앞에 있다" % [k + 1, LATE_NAME, LATE_TIER_INDEX + 1])
		elif k >= LATE_TIER_INDEX and late_count != WANT_LATE:
			errs.append("[⑥ %d단] '%s' 길 %d개 (기대 %d)" % [k + 1, LATE_NAME, late_count, WANT_LATE])
		if k < SETTLE_TIER_INDEX and settle_count > 0:
			errs.append("[⑥ %d단] '%s' 길이 %d단부터 선다" % [k + 1, SETTLE_NAME, SETTLE_TIER_INDEX + 1])
		elif k >= SETTLE_TIER_INDEX and settle_count != WANT_SETTLE:
			errs.append("[⑥ %d단] '%s' 길 %d개 (기대 %d)" % [k + 1, SETTLE_NAME, settle_count, WANT_SETTLE])
		for text in _shape_errors(sigs):
			errs.append("[③ %d단] %s" % [k + 1, text])
	for habit in ferr.habits:
		for route in _s._routes(habit.response):
			heads.append(route)
		habit_roots.append(habit.response)
	# ① 한 박 · 두 박 · 빈틈 · 무게.
	for text in _beat_errors(heads, sigs_all, habit_roots):
		errs.append("[①] " + text)
	# ④ 코어로 잰다(1 · 2 · 5단).
	for k in TELL_TIERS:
		_measure_beats(errs, ferr, k)
	# ⑤ 어김 단언(사본).
	_check_bent(errs, ferr)
	# ⑥ 늦은 박을 코어로 잰다(6단).
	_check_late_core(errs, ferr, lists)
	# ⑥ 앞당긴 셈을 코어로 잰다(7단).
	_check_settle_core(errs, ferr, lists)
	return _ok(errs)


## ⑥ 6단의 늦은 길마다 쥔 손에 셋이 다 막히고, 타격 사이가 그 걸음의 예비이며, 끝 빈틈과 가림이 그 길의 것이다.
func _check_late_core(errs: Array[String], ferr: OpponentData, lists: Array) -> void:
	var found := 0
	for route in _sig_routes(lists[LATE_TIER_INDEX]):
		if route.attack_name != LATE_NAME:
			continue
		found += 1
		var solo: AttackData = _f._solo(route)
		var n := 1 + solo.chain.size()
		var opp: OpponentData = _f._drill_opp(ferr, solo)
		var core: DuelCore = _f._play(opp, {}, _f._stop_strikes(n), 30.0)
		var strikes: Array[Dictionary] = core.record.of_type(DuelRecord.STRIKE)
		var want_results: Array = []
		for i in n:
			want_results.append(DuelTypes.StrikeResult.BLOCKED)
		if not _f._is(strikes, want_results):
			errs.append("[⑥ 방향 %d] 결과 %s (기대 막힘 %d번)" % [int(route.direction), _f._result_text(strikes), n])
			continue
		for i in range(1, n):
			var gap := float(strikes[i]["t"]) - float(strikes[i - 1]["t"])
			var want_gap: float = (solo.chain[i - 1] as AttackData).tell_time
			if absf(gap - want_gap) > TIME_TOL:
				errs.append("[⑥ 방향 %d] %d번째와 %d번째 타격 사이 %.3f초 (기대 %.2f ± %.2f)" % [int(route.direction), i, i + 1, gap, want_gap, TIME_TOL])
		var last: Dictionary = strikes[n - 1]
		if absf(float(last["recovery"]) - ROOT_RECOVERY) > 0.01:
			errs.append("[⑥ 방향 %d] 다 막은 마지막 빈틈 %.2f (기대 %.2f)" % [int(route.direction), float(last["recovery"]), ROOT_RECOVERY])
		var want_cover := [int(_s._strike_list(route).back().direction)]
		if not last.has("cover") or str(last["cover"]) != str(want_cover):
			errs.append("[⑥ 방향 %d] 마지막 STRIKE의 cover %s (기대 %s)" % [int(route.direction), str(last.get("cover", "없음")), str(want_cover)])
	if found != WANT_LATE:
		errs.append("[⑥] 6단의 늦은 길 %d개 (기대 %d)" % [found, WANT_LATE])


## ⑥ 7단의 앞당긴 셈 길마다 쥔 손에 넷이 다 막히고, 타격 사이가 걸음의 예비이며, 끝 빈틈 1.0에 가림이 첫 타격의 줄이다(결정 3147).
## 가림은 빈틈에 읽지 않는 손(cover_read_fn 거짓)으로 잰다 — 마지막 타격의 줄은 비어 걸리지 않고 첫 타격의 줄은 걸린다.
func _check_settle_core(errs: Array[String], ferr: OpponentData, lists: Array) -> void:
	var found := 0
	for route in _sig_routes(lists[SETTLE_TIER_INDEX]):
		if route.attack_name != SETTLE_NAME:
			continue
		found += 1
		var solo: AttackData = _f._solo(route)
		var n := 1 + solo.chain.size()
		var opp: OpponentData = _f._drill_opp(ferr, solo)
		var core: DuelCore = _f._play(opp, {}, _f._stop_strikes(n), 30.0)
		var strikes: Array[Dictionary] = core.record.of_type(DuelRecord.STRIKE)
		var want_results: Array = []
		for i in n:
			want_results.append(DuelTypes.StrikeResult.BLOCKED)
		if not _f._is(strikes, want_results):
			errs.append("[⑥ 앞당긴 셈 방향 %d] 결과 %s (기대 막힘 %d번)" % [int(route.direction), _f._result_text(strikes), n])
			continue
		for i in range(1, n):
			var gap := float(strikes[i]["t"]) - float(strikes[i - 1]["t"])
			var want_gap: float = (solo.chain[i - 1] as AttackData).tell_time
			if absf(gap - want_gap) > TIME_TOL:
				errs.append("[⑥ 앞당긴 셈 방향 %d] %d번째와 %d번째 타격 사이 %.3f초 (기대 %.2f ± %.2f)" % [int(route.direction), i, i + 1, gap, want_gap, TIME_TOL])
		var last: Dictionary = strikes[n - 1]
		if absf(float(last["recovery"]) - ROOT_RECOVERY) > 0.01:
			errs.append("[⑥ 앞당긴 셈 방향 %d] 다 막은 마지막 빈틈 %.2f (기대 %.2f)" % [int(route.direction), float(last["recovery"]), ROOT_RECOVERY])
		var list := _s._strike_list(route)
		var first_column := int(list[0].direction)
		var last_column := int(list.back().direction)
		var want_cover := [first_column]
		if not last.has("cover") or str(last["cover"]) != str(want_cover):
			errs.append("[⑥ 앞당긴 셈 방향 %d] 마지막 STRIKE의 cover %s (기대 %s)" % [int(route.direction), str(last.get("cover", "없음")), str(want_cover)])
		if first_column == last_column:
			errs.append("[⑥ 앞당긴 셈 방향 %d] 첫 타격과 마지막 타격의 줄이 같다(%d) — 송곳이 처음 줄에 서는지 가를 수 없다" % [int(route.direction), first_column])
			continue
		# 마지막 줄을 치면 빈 줄이라 가림에 걸리지 않고, 처음 줄을 치면 가림에 걸린다.
		for row: Array in [[last_column, false], [first_column, true]]:
			var cfg := {"guard_fn": _hold_guard, "counter_fn": _cover_cell.bind(int(row[0])), "counter_delay": 0.25, "cover_read_fn": _unread}
			var played: DuelCore = _f._play(opp, cfg, _has_player_attack, 30.0)
			var seen := played.record.of_type(DuelRecord.ATTACK)
			if seen.is_empty():
				errs.append("[⑥ 앞당긴 셈 방향 %d] 줄 %d를 치는 손의 공격이 판에 없다" % [int(route.direction), int(row[0])])
			elif bool(seen[0].get("spiked", false)) != bool(row[1]):
				errs.append("[⑥ 앞당긴 셈 방향 %d] 줄 %d의 걸림 %s (기대 %s)" % [int(route.direction), int(row[0]), str(seen[0].get("spiked", false)), str(row[1])])
	if found != WANT_SETTLE:
		errs.append("[⑥] 7단의 앞당긴 셈 길 %d개 (기대 %d)" % [found, WANT_SETTLE])


func _hold_guard(_a: AttackData, _i: int) -> StringName:
	return &"hold"


func _unread(_ev: Dictionary) -> bool:
	return false


## 가림이 선 STRIKE(cover 열쇠가 있는 마지막 타격)에서만 그 줄의 중단으로 받아친다.
func _cover_cell(ev: Dictionary, column: int) -> Variant:
	if not ev.has("cover"):
		return null
	var height := int(ev.get("height", -1))
	return [column, height if height >= 0 else DuelTypes.Height.MID]


func _has_player_attack(core: DuelCore) -> bool:
	return not core.record.of_type(DuelRecord.ATTACK).is_empty()


func _cell_height(strike: AttackData) -> int:
	return int(strike.heights[0]) if strike.heights.size() == 1 else -1


## ② 타격 1~3개는 한 줄에 높이가 한 칸씩 한 방향으로 가고, 4개면 앞 셋이 그 꼴이며 넷째는 이웃 줄 · 셋째와 같은 높이다. 넷째는 5단부터 있다(is_last_tier는 그 뜻 — 6단이 서도 5단의 넷째 타격은 그대로).
func _layer_errors(routes: Array[AttackData], is_last_tier: bool) -> Array[String]:
	var out: Array[String] = []
	for route in routes:
		var strikes := _s._strike_list(route)
		var n := strikes.size()
		var where := "방향 %d · 타격 %d개" % [int(route.direction), n]
		if n > 4:
			out.append("%s: 타격이 너무 많다" % where)
			continue
		if n == 4 and not is_last_tier:
			out.append("%s: 넷째 타격이 마지막 단이 아닌 단에 있다" % where)
		var layered := mini(n, 3)
		var column := int(strikes[0].direction)
		var broken := false
		for i in layered:
			if strikes[i].heights.size() != 1 or _cell_height(strikes[i]) < 0:
				out.append("%s: %d번째 타격의 높이가 하나가 아니다" % [where, i + 1])
				broken = true
				break
			if int(strikes[i].direction) != column:
				out.append("%s: 앞 %d개가 한 줄이 아니다 (%d번째 방향 %d)" % [where, layered, i + 1, int(strikes[i].direction)])
				broken = true
				break
		if broken:
			continue
		if layered >= 2:
			var step := _cell_height(strikes[1]) - _cell_height(strikes[0])
			if absi(step) != 1:
				out.append("%s: 높이가 한 칸씩 가지 않는다 (차 %d)" % [where, step])
			for i in range(2, layered):
				if _cell_height(strikes[i]) - _cell_height(strikes[i - 1]) != step:
					out.append("%s: 높이가 한 방향으로 가지 않는다" % where)
		if n == 4:
			if strikes[3].heights.size() != 1 or absi(int(strikes[3].direction) - column) != 1:
				out.append("%s: 넷째가 이웃 줄이 아니다 (방향 %d)" % [where, int(strikes[3].direction)])
			if _cell_height(strikes[3]) != _cell_height(strikes[2]):
				out.append("%s: 넷째가 셋째와 같은 높이가 아니다" % where)
	return out


## ③ 고유 길마다 가림은 마지막 타격의 방향 하나(앞당긴 셈은 첫 타격의 방향 — 결정 3147)이고, 귀띔 · 휩쓸기 · 헛손질 · 빠지기 · 고리의 꼴 · 맞받음 · 큰 공격이 없다.
func _shape_errors(routes: Array[AttackData]) -> Array[String]:
	var out: Array[String] = []
	for route in routes:
		var strikes := _s._strike_list(route)
		var want_cover := [int(strikes[0].direction)] if route.attack_name == SETTLE_NAME else [int(strikes.back().direction)]
		if str(route.cover_columns) != str(want_cover):
			out.append("방향 %d의 가림 %s (기대 %s)" % [int(route.direction), str(route.cover_columns), str(want_cover)])
		var want_hint := LATE_HINT if route.attack_name == LATE_NAME else ""
		if route.tell_hint != want_hint:
			out.append("방향 %d의 길의 tell_hint '%s' (기대 '%s')" % [int(route.direction), route.tell_hint, want_hint])
		if route.sweep or route.dive or route.withdraw or route.is_big or route.needs_raised_guard or route.mark_shape != &"" or route.meet_after > 0.0:
			out.append("방향 %d의 길이 휩쓸기 · 뛰어들기 · 빠지기 · 큰 공격 · 고리의 꼴 · 맞받음을 갖는다" % int(route.direction))
		for s in strikes:
			if s.feint:
				out.append("방향 %d의 길에 헛손질이 있다" % int(route.direction))
				break
	return out


## ① 모든 길의 걸음은 한 박이고, 고유 길과 버릇 반응의 예비는 두 박, 고유 길의 빈틈은 1.0이다.
func _beat_errors(heads: Array[AttackData], sigs: Array[AttackData], habit_roots: Array[AttackData]) -> Array[String]:
	var out: Array[String] = []
	for head in heads:
		var is_late := head.attack_name == LATE_NAME
		var held_count := 0
		for si in head.chain.size():
			var tell: float = (head.chain[si] as AttackData).tell_time
			if is_late and absf(tell - HELD_TELL) <= 1e-4:
				held_count += 1
				if si != head.chain.size() - 1:
					out.append("%s의 늦은 박이 마지막 걸음이 아니다" % head.attack_name)
			elif absf(tell - STEP_TELL) > 1e-4:
				out.append("%s의 걸음 예비 %.2f (기대 %.2f)" % [head.attack_name, tell, STEP_TELL])
		if is_late and held_count != 1:
			out.append("%s의 늦은 박이 셋째 앞 하나가 아니다 (%d개)" % [head.attack_name, held_count])
	for sig in sigs:
		if absf(sig.tell_time - ROOT_TELL) > 1e-4:
			out.append("고유 길의 예비 %.2f (기대 %.2f)" % [sig.tell_time, ROOT_TELL])
		if absf(sig.recovery_time - ROOT_RECOVERY) > 1e-4:
			out.append("고유 길의 빈틈 %.2f (기대 %.2f)" % [sig.recovery_time, ROOT_RECOVERY])
	for root in habit_roots:
		if absf(root.tell_time - ROOT_TELL) > 1e-4:
			out.append("버릇 반응의 예비 %.2f (기대 %.2f)" % [root.tell_time, ROOT_TELL])
	return out


## ④ 그 단의 고유 뿌리 하나를 되풀이하는 상대(빈틈의 확률은 그대로)로 고유 예비 마흔 번을 돌린다. 시드를 바꿔 가며 이어 채운다.
func _measure_beats(errs: Array[String], ferr: OpponentData, tier_index: int) -> void:
	var label := "%d단" % (tier_index + 1)
	var tiered := ferr.at_tier(tier_index)
	var root: AttackData = null
	for atk in tiered.attacks:
		if atk.signature:
			root = atk
			break
	if root == null:
		errs.append("[④ %s] 고유 뿌리가 없다" % label)
		return
	var routes := _s._routes(root)
	var drill := tiered.drill(root)
	drill.idle_time_min = 1.0
	drill.idle_time_max = 1.0
	var weapon := (load(WEAPON_PATH) as WeaponData).duplicate() as WeaponData
	weapon.close_bind_time = 0.0
	var rules := load(RULES_PATH) as DuelRules
	var hold: Callable = func(_a: AttackData, _i: int) -> StringName: return &"hold"
	var counts: Array[int] = []
	for i in routes.size():
		counts.append(0)
	var seen := 0
	var open_count := 0
	var closed_count := 0
	for seed_value in range(1, TELL_SEEDS + 1):
		if seen >= TELL_COUNT:
			break
		var rng := RandomNumberGenerator.new()
		rng.seed = seed_value
		var core := DuelCore.new()
		var none: Array[CommissionCondition] = []
		core.setup(rules, weapon, drill, rng, none, false)
		var bot := Bot.new(core, {"guard_fn": hold})
		core.step(1)
		while not core.ended and core.time < rules.time_limit + 10.0 and core.record.of_type(DuelRecord.TELL_START).size() < TELL_COUNT - seen + 1:
			core.tick(DELTA)
			bot.update()
		var tells := core.record.of_type(DuelRecord.TELL_START)
		var strikes := core.record.of_type(DuelRecord.STRIKE)
		for ti in tells.size():
			# 마지막 예비는 늘 잘리니 하나 더 돌리고 마흔에서 끊는다.
			if seen >= TELL_COUNT:
				break
			var tell: Dictionary = tells[ti]
			var start := float(tell["t"])
			var stop := float(tells[ti + 1]["t"]) if ti + 1 < tells.size() else INF
			var mine: Array[Dictionary] = []
			for st in strikes:
				var at := float(st["t"])
				if at >= start and at < stop:
					mine.append(st)
			var atk := tell["attack"] as AttackData
			var index := routes.find(atk)
			if index < 0:
				errs.append("[④ %s] 뽑힌 길이 이 단의 길 목록에 없다 (%s)" % [label, atk.attack_name if atk != null else "null"])
				continue
			var want := _s._strike_list(atk)
			# 판이 끝나거나 멈춰 잘린 패턴은 세지 않는다.
			if mine.size() != want.size():
				continue
			seen += 1
			counts[index] += 1
			var picked: Array = tell["heights"]
			if picked.size() != want.size():
				errs.append("[④ %s] 뽑힌 높이 %d개 (타격 %d개)" % [label, picked.size(), want.size()])
				continue
			for j in want.size():
				var got_attack := mine[j]["attack"] as AttackData
				if got_attack == null or int(got_attack.direction) != int(want[j].direction) or int(mine[j]["height"]) != int(picked[j]):
					errs.append("[④ %s] %d번째 STRIKE의 칸이 패턴의 것과 다르다 (방향 %d · 높이 %d, 기대 방향 %d · 높이 %d)" % [label, j + 1, int(got_attack.direction) if got_attack != null else -1, int(mine[j]["height"]), int(want[j].direction), int(picked[j])])
				if j > 0 and absf(float(mine[j]["t"]) - float(mine[j - 1]["t"]) - STEP_TELL) > TIME_TOL:
					errs.append("[④ %s] %d번째 타격의 간격 %.3f (기대 %.2f)" % [label, j + 1, float(mine[j]["t"]) - float(mine[j - 1]["t"]), STEP_TELL])
				if j < want.size() - 1 and mine[j].has("cover"):
					errs.append("[④ %s] 마지막이 아닌 %d번째 STRIKE에 cover가 있다" % [label, j + 1])
			var last: Dictionary = mine.back()
			if float(last["recovery"]) > 0.0:
				open_count += 1
				if not last.has("cover") or str(last["cover"]) != str([int(want.back().direction)]):
					errs.append("[④ %s] 빈틈이 열린 마지막 STRIKE의 cover %s (기대 [%d])" % [label, str(last.get("cover", "없음")), int(want.back().direction)])
			else:
				closed_count += 1
				if last.has("cover"):
					errs.append("[④ %s] 빈틈이 닫힌 마지막 STRIKE에 cover %s가 있다" % [label, str(last["cover"])])
	if seen < TELL_COUNT:
		errs.append("[④ %s] 끝까지 간 고유 예비가 %d번뿐이다 (기대 %d)" % [label, seen, TELL_COUNT])
	if open_count < 1:
		errs.append("[④ %s] 빈틈이 열린 경우가 한 번도 없다 (닫힘 %d번)" % [label, closed_count])
	var floor_count := float(TELL_COUNT) * 0.5 / float(routes.size())
	for i in routes.size():
		if float(counts[i]) < floor_count:
			errs.append("[④ %s] 길 %d(방향 %d)가 %d번 (바닥 %.1f)" % [label, i, int(routes[i].direction), counts[i], floor_count])
	print("  INFO T432 %s 고유 예비 %d번의 길별 수 %s (열림 %d · 닫힘 %d · 바닥 %.1f)" % [label, seen, str(counts), open_count, closed_count, floor_count])


## ⑤ 어김 단언: 로드한 길을 사본으로 비틀어 ① ② ③이 잡는지 본다.
func _check_bent(errs: Array[String], ferr: OpponentData) -> void:
	var lists := _s._tier_lists(ferr)
	var second := _sig_routes(lists[1])
	var last_routes := _sig_routes(lists[4])
	if second.size() < 2 or last_routes.size() < 2 or second[1].chain.size() < 2 or last_routes[1].chain.size() < 3:
		errs.append("[⑤] 어김 단언의 바탕 길(2단의 세 층 · 5단의 넘김)이 모자란다")
		return
	# 걸음 하나를 0.6으로 — ①.
	var fast := second[1].duplicate() as AttackData
	var fast_step := (second[1].chain[0] as AttackData).duplicate() as AttackData
	fast_step.tell_time = 0.6
	var fast_steps: Array[Resource] = [fast_step]
	for i in range(1, second[1].chain.size()):
		fast_steps.append(second[1].chain[i])
	fast.chain = fast_steps
	var one: Array[AttackData] = [fast]
	var none: Array[AttackData] = []
	if _beat_errors(one, one, none).is_empty():
		errs.append("[⑤] 걸음을 0.6으로 바꾼 사본을 ①이 못 잡는다")
	# 가림을 다른 줄로 — ③.
	var covered := second[1].duplicate() as AttackData
	var wrong_cover: Array[int] = [(int(second[1].cover_columns[0]) + 1) % 3]
	covered.cover_columns = wrong_cover
	var covered_list: Array[AttackData] = [covered]
	if _shape_errors(covered_list).is_empty():
		errs.append("[⑤] 가림을 다른 줄로 바꾼 사본을 ③이 못 잡는다")
	# 높이 차례를 뒤섞음 — ②.
	var shuffled := second[1].duplicate() as AttackData
	var swapped: Array[Resource] = []
	for i in range(second[1].chain.size() - 1, -1, -1):
		swapped.append(second[1].chain[i])
	shuffled.chain = swapped
	var shuffled_list: Array[AttackData] = [shuffled]
	if _layer_errors(shuffled_list, false).is_empty():
		errs.append("[⑤] 높이 차례를 뒤섞은 사본을 ②가 못 잡는다")
	# 넘김이 두 줄을 건너뜀 — ②.
	var jumped := last_routes[1].duplicate() as AttackData
	var jump_steps: Array[Resource] = []
	for i in last_routes[1].chain.size():
		jump_steps.append(last_routes[1].chain[i])
	var far_step := (jump_steps.back() as AttackData).duplicate() as AttackData
	far_step.direction = DuelTypes.Direction.RIGHT if int(jumped.direction) == int(DuelTypes.Direction.LEFT) else DuelTypes.Direction.LEFT
	jump_steps[jump_steps.size() - 1] = far_step
	jumped.chain = jump_steps
	var jumped_list: Array[AttackData] = [jumped]
	if _layer_errors(jumped_list, true).is_empty():
		errs.append("[⑤] 두 줄을 건너뛴 넘김의 사본을 ②가 못 잡는다")
	# 늦은 길의 마지막 걸음을 0.65로 — ①, 귀띔을 비움 — ③.
	var late_route: AttackData = null
	for candidate in _sig_routes(lists[LATE_TIER_INDEX]):
		if candidate.attack_name == LATE_NAME:
			late_route = candidate
			break
	if late_route == null or late_route.chain.size() < 2:
		errs.append("[⑤] 어김 단언의 바탕 길(6단의 늦은 박)이 없다")
		return
	var flat := late_route.duplicate() as AttackData
	var flat_steps: Array[Resource] = []
	for i in late_route.chain.size():
		flat_steps.append(late_route.chain[i])
	var short_step := (flat_steps.back() as AttackData).duplicate() as AttackData
	short_step.tell_time = STEP_TELL
	flat_steps[flat_steps.size() - 1] = short_step
	flat.chain = flat_steps
	var flat_list: Array[AttackData] = [flat]
	if _beat_errors(flat_list, flat_list, none).is_empty():
		errs.append("[⑤] 늦은 박을 0.65로 바꾼 사본을 ①이 못 잡는다")
	var mute := late_route.duplicate() as AttackData
	mute.tell_hint = ""
	var mute_list: Array[AttackData] = [mute]
	if _shape_errors(mute_list).is_empty():
		errs.append("[⑤] 귀띔을 비운 늦은 길의 사본을 ③이 못 잡는다")
	# 앞당긴 셈의 가림을 마지막 줄로(옛 꼴로 되돌림) — ③.
	var settle_route: AttackData = null
	for candidate in _sig_routes(lists[SETTLE_TIER_INDEX]):
		if candidate.attack_name == SETTLE_NAME:
			settle_route = candidate
			break
	if settle_route == null:
		errs.append("[⑤] 어김 단언의 바탕 길(7단의 앞당긴 셈)이 없다")
		return
	var old_cover := settle_route.duplicate() as AttackData
	var old_column: Array[int] = [int(_s._strike_list(settle_route).back().direction)]
	old_cover.cover_columns = old_column
	var old_cover_list: Array[AttackData] = [old_cover]
	if _shape_errors(old_cover_list).is_empty():
		errs.append("[⑤] 가림을 마지막 줄로 되돌린 앞당긴 셈의 사본을 ③이 못 잡는다")


# ================================================================ T433 그림 데이터

const FER_ART_DIR := "res://assets/art/opponents/ferruccio/"
const FER_ART_SIZES := {
	"head": Vector2i(163, 223), "head_oops": Vector2i(162, 224), "head_dizzy": Vector2i(162, 223), "hat": Vector2i(225, 92),
	"feather": Vector2i(162, 67), "torso": Vector2i(329, 447), "legs": Vector2i(166, 434), "arm": Vector2i(74, 291),
	"hand": Vector2i(80, 70), "sword": Vector2i(133, 423), "arm_up_sword": Vector2i(157, 554), "arm_up": Vector2i(96, 308),
	"arm_up_fist": Vector2i(137, 95), "arm_thrust": Vector2i(144, 123), "arm_thrust_fist": Vector2i(144, 235),
	"arm_thrust_sword": Vector2i(273, 295), "arm_thrust_blade": Vector2i(69, 48), "arm_aim": Vector2i(142, 166),
	"arm_aim_fist": Vector2i(142, 170), "arm_aim_sword": Vector2i(185, 183), "arm_aim_blade": Vector2i(112, 111),
}
const FER_MIN_NECK_Y := -210.0
const FER_MAX_NECK_Y := -198.0
const FER_MIN_BARE_TOP := 322.0
const FER_MAX_BARE_TOP := 334.0
const FER_MIN_HEAD_MID := 252.0
const FER_MAX_HAT_TOP := 355.0
const FER_MIN_FOOT := 208.0
const FER_MAX_FOOT := 218.0
const FER_MIN_HEIGHT := 539.0
const FER_MAX_HEIGHT := 546.0
const FER_MIN_SMALLER := 6
const FER_MIN_LARGER := 2
const FER_MIN_LEGS_JOINT_Y := 12.0
## 걸친 가운의 두 겉소매를 데이터로 지킨다(판 S2의 잰 폭 171.4 − 16)와 골반 아래 길이(가운이 엉덩이에서 끝난다).
const FER_MIN_TORSO_WIDTH := 155.4
const FER_MIN_TORSO_BELOW := 20.0
const FER_MAX_TORSO_BELOW := 50.0
const FER_SWORD_AT := Vector2(0, 19)


func t433_ferruccio_art() -> String:
	var errs: Array[String] = []
	var bartolo := _load_opponent(BARTOLO_PATH)
	var ferr := _load_opponent(FERRUCCIO_PATH)
	if ferr == null or ferr.art == null or bartolo == null or bartolo.art == null:
		return "opponent_12.tres나 그 그림이 없음"
	var art: OpponentArt = ferr.art
	if art.resource_path != FERRUCCIO_ART_PATH:
		errs.append("그림 데이터 %s (기대 %s)" % [art.resource_path, FERRUCCIO_ART_PATH])
	if art == bartolo.art or art.resource_path == BARTOLO_ART_PATH:
		errs.append("바르톨로의 그림을 빌려 쓴다")
	_fer_check_files(errs, art, bartolo.art)
	_fer_check_arms(errs, art, bartolo.art, ferr)
	_fer_check_body(errs, art, bartolo.art)
	return _ok(errs)


func _fer_check_files(errs: Array[String], art: OpponentArt, bartolo_art: OpponentArt) -> void:
	for part_name: String in Fourth.ART_PARTS:
		var part := art.get(part_name) as PartArt
		if part == null or part.texture == null or not part.texture.resource_path.begins_with(FER_ART_DIR):
			errs.append("그림 %s: 없거나 페루초의 폴더가 아님" % part_name)
		elif part.units_per_px.x <= 0.0 or part.units_per_px.y <= 0.0:
			errs.append("그림 %s: units_per_px %s" % [part_name, part.units_per_px])
	for file: String in FER_ART_SIZES:
		var tex := load(FER_ART_DIR + file + ".png") as Texture2D
		if tex == null or Vector2i(tex.get_size()) != FER_ART_SIZES[file]:
			errs.append("%s.png의 크기 %s (기대 %s)" % [file, Vector2i(tex.get_size()) if tex != null else Vector2i.ZERO, FER_ART_SIZES[file]])
	if art.arm_arts.size() != bartolo_art.arm_arts.size():
		errs.append("따로 그린 팔 %d개 (바르톨로 %d개)" % [art.arm_arts.size(), bartolo_art.arm_arts.size()])


func _fer_check_arms(errs: Array[String], art: OpponentArt, bartolo_art: OpponentArt, ferr: OpponentData) -> void:
	if art.sword == null or art.sword.tip.x < 0.0 or art.sword.tip.y < 0.0:
		errs.append("칼 그림의 tip이 비었다")
	if not art.sword_at.is_equal_approx(FER_SWORD_AT):
		errs.append("sword_at %s (기대 %s — 결정 286)" % [art.sword_at, FER_SWORD_AT])
	for i in mini(art.arm_arts.size(), bartolo_art.arm_arts.size()):
		var mine: ArmArt = art.arm_arts[i]
		var his: ArmArt = bartolo_art.arm_arts[i]
		if mine.key != his.key or not is_equal_approx(mine.rotation_deg, his.rotation_deg) or mine.layers.size() != his.layers.size():
			errs.append("팔 %s: 키·회전·층 수가 바르톨로(%s)와 다름" % [mine.key, his.key])
			continue
		for k in mine.layers.size():
			var layer: ArmLayer = mine.layers[k]
			if layer.part != his.layers[k].part or layer.texture == null or not layer.texture.resource_path.begins_with(FER_ART_DIR):
				errs.append("팔 %s 층 %d: part·그림이 어긋남" % [mine.key, k])
			elif (layer.part == 4) != (layer.outline.size() >= 6):
				errs.append("팔 %s 층 %d: 주먹의 윤곽선이 없거나 주먹이 아닌데 있음" % [mine.key, k])
			else:
				_fer_outline_inside(errs, "팔 %s 층 %d" % [mine.key, k], layer.outline, layer.texture)
		# 칼끝이 있는 층: 들어올린 팔은 칼 층(첫째), 찌르기 · 조준은 날 층(끝)이다.
		var tip_layer: ArmLayer = mine.layers[0] if mine.key == &"armUp" else mine.layers[mine.layers.size() - 1]
		if tip_layer.tip.x < 0.0 or tip_layer.tip.y < 0.0:
			errs.append("팔 %s: 칼끝 층의 tip이 비었다" % mine.key)
	if art.hand == null or art.hand.outline.size() < 6:
		errs.append("손의 윤곽선이 없음")
	else:
		_fer_outline_inside(errs, "손", art.hand.outline, art.hand.texture)
	var have: Array[StringName] = [&"Arm"]
	for arm_art in art.arm_arts:
		have.append(arm_art.key)
	var poses: Array[PoseData] = [ferr.idle_pose, ferr.stagger_pose, ferr.complacent_pose]
	var all_attacks: Array[AttackData] = []
	_fer_gather(ferr.attacks, all_attacks)
	for tier in ferr.tiers:
		_fer_gather(tier.attacks, all_attacks)
	for habit in ferr.habits:
		if habit.response != null:
			_fer_gather([habit.response], all_attacks)
	for atk in all_attacks:
		poses.append(atk.tell_pose)
		poses.append(atk.strike_pose)
	for pose in poses:
		if pose != null and not have.has(pose.arm_art):
			errs.append("포즈의 팔 그림 열쇠 %s가 그의 그림에 없음" % pose.arm_art)


func _fer_gather(list: Array, out: Array[AttackData]) -> void:
	for item in list:
		var atk := item as AttackData
		if atk == null:
			continue
		out.append(atk)
		_fer_gather(atk.chain, out)
		_fer_gather(atk.variants, out)


func _fer_outline_inside(errs: Array[String], label: String, outline: PackedVector2Array, tex: Texture2D) -> void:
	if tex == null:
		return
	var size := Vector2(tex.get_size())
	for p in outline:
		if p.x < 0.0 or p.y < 0.0 or p.x > size.x or p.y > size.y:
			errs.append("%s: 윤곽선의 점 %s가 그림 %s 밖" % [label, p, size])
			return


func _fer_torso_below(art: OpponentArt) -> float:
	return (float(art.torso.texture.get_height()) - art.torso.joint.y) * art.torso.units_per_px.y


func _fer_check_body(errs: Array[String], art: OpponentArt, bartolo_art: OpponentArt) -> void:
	if art.neck.y < FER_MIN_NECK_Y or art.neck.y > FER_MAX_NECK_Y:
		errs.append("neck.y %.1f (기대 %.0f~%.0f)" % [art.neck.y, FER_MIN_NECK_Y, FER_MAX_NECK_Y])
	if art.legs == null or art.legs.texture == null or art.torso == null or art.torso.texture == null or art.hat == null or art.head == null:
		errs.append("다리·몸통·모자·머리 그림 가운데 빈 것이 있다")
		return
	var hat_top: float = _f._hat_top(art)
	var hat_limit: float = minf(_f._hat_top(bartolo_art), FER_MAX_HAT_TOP)
	var foot: float = _f._foot_tip(art)
	var joint_y: float = art.legs.joint.y * art.legs.units_per_px.y
	var below: float = _fer_torso_below(art)
	var width: float = float(art.torso.texture.get_width()) * art.torso.units_per_px.x
	if hat_top > hat_limit + 0.01:
		errs.append("모자 쓴 꼭대기 %.2f (바르톨로의 값 %.2f와 %.0f 이하여야 한다)" % [hat_top, _f._hat_top(bartolo_art), FER_MAX_HAT_TOP])
	for head_part: PartArt in [art.head, art.head_oops, art.head_dizzy]:
		if head_part == null:
			errs.append("머리 셋 가운데 빈 것이 있다")
			continue
		var top: float = _f._bare_top(art, head_part)
		var mid: float = top - head_part.joint.y * head_part.units_per_px.y / 2.0
		if top < FER_MIN_BARE_TOP - 0.01 or top > FER_MAX_BARE_TOP + 0.01:
			errs.append("모자 없는 꼭대기 %.2f (기대 %.0f~%.0f)" % [top, FER_MIN_BARE_TOP, FER_MAX_BARE_TOP])
		if mid < FER_MIN_HEAD_MID - 0.01:
			errs.append("머리 가운데의 자 %.2f (%.0f 이상이어야 한다)" % [mid, FER_MIN_HEAD_MID])
	if foot < FER_MIN_FOOT - 0.01 or foot > FER_MAX_FOOT + 0.01:
		errs.append("발끝 %.2f (기대 %.0f~%.0f)" % [foot, FER_MIN_FOOT, FER_MAX_FOOT])
	if joint_y < FER_MIN_LEGS_JOINT_Y:
		errs.append("다리 관절의 높이 %.2f (%.0f 이상이어야 윗선이 옷자락 뒤에 숨는다)" % [joint_y, FER_MIN_LEGS_JOINT_Y])
	if width < FER_MIN_TORSO_WIDTH - 0.01:
		errs.append("몸통 그림의 폭 %.2f (%.1f 이상 — 두 겉소매)" % [width, FER_MIN_TORSO_WIDTH])
	if below < FER_MIN_TORSO_BELOW - 0.01 or below > FER_MAX_TORSO_BELOW + 0.01:
		errs.append("몸통 그림의 골반 아래 길이 %.2f (기대 %.0f~%.0f — 가운이 엉덩이에서 끝난다)" % [below, FER_MIN_TORSO_BELOW, FER_MAX_TORSO_BELOW])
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
		print("INFO T433: %s 키 %.1f · 몸통 그림의 골반 아래 %.1f" % [file.get_basename(), height, _fer_torso_below(opp.art)])
	print("INFO T433: 페루초 키 %.1f (작은 사람 %d · 큰 사람 %d) · 모자 쓴 꼭대기 %.1f · 발끝 %.1f · 다리 관절 %.1f · 몸통 그림의 폭 %.1f · 골반 아래 %.1f" % [mine, smaller, larger, hat_top, foot, joint_y, width, below])
	if mine < FER_MIN_HEIGHT - 0.01 or mine > FER_MAX_HEIGHT + 0.01:
		errs.append("키 %.2f (기대 %.0f~%.0f)" % [mine, FER_MIN_HEIGHT, FER_MAX_HEIGHT])
	if smaller < FER_MIN_SMALLER:
		errs.append("키 %.2f보다 작은 사람 %d명 (%d명 이상이어야 한다)" % [mine, smaller, FER_MIN_SMALLER])
	if larger < FER_MIN_LARGER:
		errs.append("키 %.2f보다 큰 사람 %d명 (%d명 이상이어야 한다)" % [mine, larger, FER_MIN_LARGER])
