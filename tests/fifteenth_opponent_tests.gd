extends RefCounted
## T453 · T454: 열다섯째 상대 자노비(계획 100, 결정 2789~2799). 데이터의 틀 · 끝 보기의 꼴.
## 몸은 제 몸이다(100b — T800이 그림 데이터를 본다). 로드한 자원은 고치지 않는다(사본만).
## 봇 단계 · 연습 화면 장은 이 파일 밖이다(C3 · C4).

const Fourth := preload("res://tests/fourth_opponent_tests.gd")
const Style := preload("res://tests/style_tests.gd")
const Tenth := preload("res://tests/tenth_opponent_tests.gd")
const Borrowed := preload("res://tests/borrowed_hands.gd")
const HabitT := preload("res://tests/habit_tests.gd")
const Stage6 := preload("res://tests/stage6_tests.gd")
const Bot := preload("res://tests/duel_bots.gd")

const ZANOBI_PATH := "res://data/opponents/opponent_15.tres"
const BARTOLO_PATH := "res://data/opponents/opponent_01.tres"
const UGO_PATH := "res://data/opponents/opponent_14.tres"
const BASTIANO_PATH := "res://data/opponents/opponent_10.tres"
const ROSANNA_PATH := "res://data/opponents/opponent_11.tres"
const FERRUCCIO_PATH := "res://data/opponents/opponent_12.tres"
const MARZIA_PATH := "res://data/opponents/opponent_13.tres"
const BARTOLO_ART_PATH := "res://data/opponents/bartolo_art.tres"
const ZANOBI_ART_PATH := "res://data/opponents/zanobi_art.tres"
const WEAPON_PATH := "res://data/weapons/rapier.tres"
const RULES_PATH := "res://data/duel_rules.tres"
const STYLE_NAME := "끝 보기"
## 고유 색(결정 2789): 제비꽃빛.
const SIG_COLOR := Color(0.45, 0, 0.75, 1.0)
const FROM_DAYS: Array[int] = [96, 110, 124, 138]
## 단마다의 공격 이름(결정 2793). 순서는 상관없다. 큰 베기 · 찌르고 베기는 어느 단에도 없다.
const TIER_NAMES := [
	["찌르기", "왼쪽 베기", "오른쪽 베기", "끝 보기"],
	["찌르기", "왼쪽 베기", "오른쪽 베기", "끝 보기"],
	["찌르기", "왼쪽 베기", "오른쪽 베기", "끝 보기", "겹찌르기"],
	["찌르기", "왼쪽 베기", "오른쪽 베기", "끝 보기", "겹찌르기"],
	["찌르기", "왼쪽 베기", "오른쪽 베기", "끝 보기", "겹찌르기"],
]
## 1단 고유 길의 줄(style_tests.gd `_row`의 꼴 — 결정 2799 T453 ⑥). 사다리가 값을 바꾸면 이 줄도 바꾼다.
const FIRST_ROWS := [
	"끝 보기 d1 t1.60 r1.40 b0 h[1]",
	"끝 보기 d0 t1.60 r1.40 b0 h[1]",
	"끝 보기 d0 t1.60 r1.20 b0 h[1] > d1 t0.60 h[1]",
	"끝 보기 d2 t1.60 r1.20 b0 h[1] > d1 t0.60 h[1]",
]
## 고유 색의 문턱 — tests/style_tests.gd t114_style_colors 덩어리 안에만 있어 같은 값으로 옮겼다(fourteenth_opponent_tests.gd와 같다).
const MIN_STATE_DIST := 0.35
const MIN_HUE_GAP := 0.06
const MIN_OWN_DIST := 0.25
## 결정 2791: 모든 고유 길의 예비 · R의 빈틈 · K의 빈틈 · K의 걸음 예비 · 뿌리의 무게.
const LANE_TELL := 1.6
const R_RECOVERY := 1.4
const K_RECOVERY := 1.2
const STEP_TELL := 0.6
const ROOT_WEIGHT := 3.0  # 사다리 한 걸음(계획 100 C3 — 3~5단의 시간 초과 17~22%)
## 단마다 길의 수 · 그 가운데 R의 수 · 뿌리의 높이.
const WANT_LANES: Array[int] = [4, 7, 7, 7, 7]
const WANT_RS: Array[int] = [2, 3, 3, 3, 3]
const WANT_ROOT_HEIGHTS := [[1], [1], [1], [0, 1, 2], [0, 1, 2]]
const EPS := 1e-4
## 코어의 t가 1/60초 단위라 T164와 같은 폭.
const TIME_TOL := 0.04
const DELTA := 1.0 / 60.0
const PARRIED_BONUS := 0.85
## T454 ②: 고유 예비 수 · 길마다의 바닥 · 시드 수 · 쥐는 판과 받아넘기는 판의 예비 수와 시드 수 · 버릇 판의 시드 수. 1 · 4 · 5단.
const TELL_COUNT := 80
const TELL_FLOOR := 3
const TELL_SEEDS := 12
const KEEP_TELLS := 24
const PARRY_TELLS := 12
const SIDE_SEEDS := 2
const HABIT_SEEDS := 6
const MEASURE_TIERS: Array[int] = [0, 3, 4]
const HABIT_NAME := "다시 들기"
const HABIT_HINT := "다시 든다"
const HABIT_DESCRIPTION := "물러서 두 번 헛치게 하면 물러서지 않고 곧장 다시 들어 가운데 위를 두 번 찌른다 — 가운데 상단을 두 번 막아라"
const MAX_ERRS := 60

var _tree: SceneTree
var _f: Fourth = Fourth.new()
var _s: Style = Style.new()
var _ten: Tenth = Tenth.new()
var _habit_t: HabitT = HabitT.new()
## 봇 판의 상태(메서드 Callable이 쓴다).
var _core: DuelCore
var _tells := 0
var _whiffs := 0
var _habit_seen := false
var _habit_whiffs := 0
## 모든 R의 예비 포즈는 하나의 하위 자원이다(① 안에서 처음 본 것을 적어 둔다).
var _r_pose: PoseData


func list(tree: SceneTree) -> Array:
	_tree = tree
	return [
		{"id": "T453", "name": "열다섯째 상대: 이름 · 갈래 · 제 몸 · 판정 값이 바르톨로와 같다 · 단 다섯 · 큰 베기 없음 · 버릇 하나 · T113 · T114", "fn": t453_fifteenth_opponent},
		{"id": "T454", "name": "끝 보기의 꼴: 다 연 어깨는 단발 · 올려 막기 · 한 포즈 · 빈틈 1.4 · 끝까지 찌르기는 사슬 · 걸음 0.6 · 가운데로 끝 · 빈틈 1.2 · 뿌리는 가운데 R · 예비 시작에 다 보임 · 쥐면 버티기 · 다시 올리면 열림 · 받아넘기면 크게 열림 · 고른 뽑힘 · 두 번 헛치면 다시 들기", "fn": t454_end_seeing},
		{"id": "T800", "name": "자노비의 그림 데이터: 제 몸 · 애셋 크기 · 팔 그림 열쇠 · 칼끝 · 윤곽선 · 몸의 식 · 숨 칸 · 칼띠의 줄", "fn": t800_zanobi_art},
	]


func cleanup() -> void:
	_tree = null
	_core = null
	_r_pose = null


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


# ================================================================ T453 데이터

func t453_fifteenth_opponent() -> String:
	var errs: Array[String] = []
	var bartolo := _load_opponent(BARTOLO_PATH)
	var zan := _load_opponent(ZANOBI_PATH)
	if zan == null or bartolo == null:
		return "opponent_15.tres나 opponent_01.tres가 로드되지 않는다"
	# ① 이름 · 갈래 · 제 몸(100b).
	if zan.display_name != "자노비" or zan.style_name != STYLE_NAME:
		errs.append("이름 '%s' · 갈래 '%s'" % [zan.display_name, zan.style_name])
	if zan.art == null or zan.art.resource_path != ZANOBI_ART_PATH:
		errs.append("몸이 제 몸(zanobi_art.tres)이 아니다 (%s)" % ("없음" if zan.art == null else zan.art.resource_path))
	if Stage6.ART_PENDING.has("opponent_15.tres"):
		errs.append("stage6_tests.gd ART_PENDING에 opponent_15.tres가 남아 있다(100b가 비웠다)")
	# ② 단 다섯 · 날.
	if zan.tier_count() != 5 or zan.tiers.size() != FROM_DAYS.size():
		errs.append("단 %d개 (기대 5)" % zan.tier_count())
	else:
		for i in FROM_DAYS.size():
			if zan.tiers[i].from_day != FROM_DAYS[i]:
				errs.append("%d단의 날 %d (기대 %d)" % [i + 2, zan.tiers[i].from_day, FROM_DAYS[i]])
	var day_tiers := [zan.tier_for_day(95), zan.tier_for_day(96), zan.tier_for_day(109), zan.tier_for_day(110), zan.tier_for_day(123), zan.tier_for_day(124), zan.tier_for_day(137), zan.tier_for_day(138), zan.tier_for_day(300)]
	if day_tiers != [0, 1, 1, 2, 2, 3, 3, 4, 4]:
		errs.append("날이 단을 못 고른다 (95 · 96 · 109 · 110 · 123 · 124 · 137 · 138 · 300 → %s)" % str(day_tiers))
	if zan.style_label(1) != "자노비 · 끝 보기" or zan.style_label(96) != "자노비 · 끝 보기 2단" or zan.style_label(300) != "자노비 · 끝 보기 5단":
		errs.append("style_label '%s' · '%s' · '%s'" % [zan.style_label(1), zan.style_label(96), zan.style_label(300)])
	# ③ 단마다의 공격 이름.
	var lists := _s._tier_lists(zan)
	if lists.size() != TIER_NAMES.size():
		errs.append("단의 목록 %d개 (기대 %d)" % [lists.size(), TIER_NAMES.size()])
	else:
		for i in lists.size():
			var got := _names_of(lists[i])
			var want := _sorted(TIER_NAMES[i])
			if str(got) != str(want):
				errs.append("%d단의 공격 %s (기대 %s)" % [i + 1, str(got), str(want)])
	# ④ 공격 · 단 · 버릇 · 그림 · 포즈를 뺀 판정 값이 바르톨로와 같다(T437의 줄 그대로).
	_f._compare(bartolo, zan, "opponent", errs, Fourth.FREE_FIELDS + ["attacks", "habits"] + Fourth.SWORD_FIELDS)
	# ⑤ 기본 공격은 바르톨로의 값 그대로 옮긴 사본이다. 큰 베기 · 찌르고 베기는 어느 단에도 없다.
	_check_base_copies(errs, bartolo, zan)
	# ⑥ 1단 고유 길의 줄.
	var rows := _s._first_tier_rows(zan)
	if rows != FIRST_ROWS:
		errs.append("1단 고유 길 %s (기대 %s)" % [str(rows), str(FIRST_ROWS)])
	# ⑦ 버릇 하나.
	_check_habit_shape(errs, zan)
	# ⑧ T113.
	_ten._limit_errors(errs, zan)
	# ⑨ T114.
	_color_errors(errs, zan)
	return _ok(errs)


func _check_base_copies(errs: Array[String], bartolo: OpponentData, zan: OpponentData) -> void:
	for attack_name in ["찌르기", "왼쪽 베기", "오른쪽 베기"]:
		var his: AttackData = _f._find_named(bartolo.attacks, attack_name)
		var mine: AttackData = _f._find_named(zan.attacks, attack_name)
		if his == null or mine == null:
			errs.append("1단에 %s가 없다 (바르톨로 %s · 자노비 %s)" % [attack_name, his != null, mine != null])
			continue
		_f._compare(his, mine, attack_name, errs, Fourth.FREE_FIELDS)
	var his_named: AttackData = _f._find_named(Borrowed.tier_attacks(bartolo), "겹찌르기")
	var my_named: AttackData = _f._find_named(Borrowed.tier_attacks(zan), "겹찌르기")
	if his_named == null or my_named == null:
		errs.append("겹찌르기가 없다 (바르톨로 %s · 자노비 %s)" % [his_named != null, my_named != null])
	else:
		_f._compare(his_named, my_named, "겹찌르기", errs, Fourth.FREE_FIELDS)
	for atk in Borrowed.tier_attacks(zan):
		if atk.attack_name == "큰 베기" or atk.attack_name == "찌르고 베기":
			errs.append("%s를 쓴다(결정 2793 — 어느 단에도 없다)" % atk.attack_name)
			break


## 버릇은 하나다: 헛치게 함 · 셈 2, 반응의 칸 줄 (1,[1]) → (1,[1]), withdraw · shove · signature · 올려 막기 · 큰 공격 · 뛰어들기 · 맞받음 없음. 그의 어느 길의 부분열도 아니고(1656a) 폴더의 다른 상대 버릇과 (트리거 · 부위 · 셈 · 칸 줄)의 넷이 모두 같지 않다.
func _check_habit_shape(errs: Array[String], zan: OpponentData) -> void:
	if zan.habits.size() != 1:
		errs.append("버릇 %d개 (기대 1)" % zan.habits.size())
		return
	var habit: HabitData = zan.habits[0]
	if habit.trigger != HabitData.Trigger.WHIFFED or habit.count != 2 or habit.response == null:
		errs.append("버릇이 헛치게 함 · 셈 2가 아니다 (트리거 %d · 셈 %d)" % [habit.trigger, habit.count])
		return
	if habit.description != HABIT_DESCRIPTION:
		errs.append("버릇의 description '%s'" % habit.description)
	var react := habit.response
	if react.attack_name != HABIT_NAME or react.tell_hint != HABIT_HINT:
		errs.append("버릇 반응의 이름 '%s' · 귀띔 '%s'" % [react.attack_name, react.tell_hint])
	if react.withdraw or react.shove or react.signature or react.needs_raised_guard or react.is_big or react.dive or react.meet_after > 0.0:
		errs.append("버릇 반응이 withdraw · shove · signature · 올려 막기 · 큰 공격 · 뛰어들기 · 맞받음 가운데 하나를 갖는다(기본 색의 단순한 길이어야 한다)")
	if absf(react.tell_time - 1.0) > EPS or absf(react.recovery_time - 0.9) > EPS or react.chain.size() != 1 or absf((react.chain[0] as AttackData).tell_time - 0.7) > EPS:
		errs.append("버릇 반응의 예비 %.2f · 빈틈 %.2f · 걸음 %d개 (기대 1.0 · 0.9 · 0.7초 걸음 하나)" % [react.tell_time, react.recovery_time, react.chain.size()])
	var cells: Array = _habit_t.route_cells(react)
	# 가운데 상단 두 번(결정 2803): 가운데 허리 두 번은 겹찌르기 (1,[1,2]) × 2의 부분열이라 1656a에 걸린다.
	if str(cells) != "[[1, [0]], [1, [0]]]":
		errs.append("버릇 반응의 칸 줄 %s (기대 [[1, [0]], [1, [0]]])" % str(cells))
	for strike in _s._strike_list(react):
		if strike.meet_after > 0.0 or strike.withdraw or strike.shove or strike.signature:
			errs.append("버릇 반응의 타격에 meet_after · withdraw · shove · signature가 있다")
			break
	if _habit_t.route_overlaps_own(react, zan):
		errs.append("[1656a] 버릇의 길이 그의 어느 길의 순서 있는 부분열이다")
	for path in Borrowed.opponent_paths():
		if path == ZANOBI_PATH:
			continue
		var other := _load_opponent(path)
		for other_habit: HabitData in other.habits:
			if other_habit.response == null or other_habit.trigger != habit.trigger or other_habit.part != habit.part or other_habit.count != habit.count:
				continue
			if str(_habit_t.route_cells(other_habit.response)) == str(cells):
				errs.append("버릇이 %s의 버릇과 (트리거 · 부위 · 셈 · 칸 줄)이 모두 같다" % other.display_name)


## T114(style_tests.gd t114_style_colors)의 한 상대분: 고유 색 하나 = 제비꽃빛, 기본 길 · 버릇은 기본 색 셋, 상태 색 · 초록 · 기본 색과의 거리, 색상 차, 열넷 상대의 고유 색과의 거리.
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
		errs.append("%s: 고유 색 %s가 제비꽃빛 %s가 아니다" % [label, str(mine), str(SIG_COLOR)])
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
	print("  INFO T453 기본 색과의 색상 차 %s: %s%s" % [label, " · ".join(PackedStringArray(base_gaps)), " (둘째 표지 필요)" if near_base else ""])
	print("  INFO T453 색상 차 %s(%s): %s" % [label, opp.style_name, " · ".join(PackedStringArray(gaps))])
	if near_base:
		errs.append("%s: 고유 색이 기본 색과 같은 줄기다(제비꽃빛은 멀어야 한다)" % label)
	var others: Array[String] = []
	others.append_array(Style.OPPONENT_PATHS)
	others.append(BASTIANO_PATH)
	others.append(ROSANNA_PATH)
	others.append(FERRUCCIO_PATH)
	others.append(MARZIA_PATH)
	others.append(UGO_PATH)
	for path in others:
		var other_opp := _load_opponent(path)
		for atk: AttackData in other_opp.attacks:
			if atk.signature:
				var other_dist: float = _s._rgb_dist(mine, atk.pose_color)
				print("  INFO T453 고유 색 거리 %s: %.3f" % [other_opp.display_name, other_dist])
				if other_dist < MIN_OWN_DIST:
					errs.append("%s의 고유 색이 %s의 것과 %.3f (%.2f 이상)" % [label, other_opp.display_name, other_dist, MIN_OWN_DIST])
				break


# ================================================================ T454 끝 보기의 꼴

func t454_end_seeing() -> String:
	var errs: Array[String] = []
	var zan := _load_opponent(ZANOBI_PATH)
	if zan == null:
		return "opponent_15.tres가 로드되지 않는다"
	_r_pose = null
	# ① 데이터.
	var lists := _s._tier_lists(zan)
	if lists.size() != WANT_LANES.size():
		return "단의 목록 %d개 (기대 %d)" % [lists.size(), WANT_LANES.size()]
	for k in lists.size():
		for text in _tier_errors(lists[k], k):
			_add(errs, "[① %d단] %s" % [k + 1, text])
	# ③ 어김 단언(사본).
	_check_bent(errs, zan, lists)
	# ② 코어로 잰다(1 · 4 · 5단).
	for k in MEASURE_TIERS:
		_measure_tier(errs, zan, k)
	return _ok(errs)


## 한 단의 고유 공격: 하나이고 뿌리는 올려 막기 · 가운데 단발 · 무게 2, 길의 수 · R의 수가 표와 같고 길마다 R · K의 규칙대로다.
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
	if not root.needs_raised_guard or int(root.direction) != 1 or not root.chain.is_empty():
		out.append("고유 뿌리가 가운데 단발 올려 막기가 아니다")
	if absf(root.weight - ROOT_WEIGHT) > EPS:
		out.append("고유 뿌리의 무게 %.2f (기대 %.2f)" % [root.weight, ROOT_WEIGHT])
	if str(root.heights) != str(WANT_ROOT_HEIGHTS[k]):
		out.append("뿌리의 높이 %s (기대 %s)" % [str(root.heights), str(WANT_ROOT_HEIGHTS[k])])
	var lanes := _s._routes(root)
	if lanes.size() != WANT_LANES[k]:
		out.append("길 %d개 (기대 %d)" % [lanes.size(), WANT_LANES[k]])
	var r_count := 0
	for lane: AttackData in lanes:
		if lane.needs_raised_guard:
			r_count += 1
		out.append_array(_lane_errors(lane, k))
	if r_count != WANT_RS[k]:
		out.append("R 길 %d개 (기대 %d)" % [r_count, WANT_RS[k]])
	return out


## 한 길(뿌리 · 변주)의 꼴. R(다 연 어깨 — 올려 막기 · 단발)과 K(끝까지 찌르기 — 사슬) 가운데 하나다.
func _lane_errors(lane: AttackData, k: int) -> Array[String]:
	var out: Array[String] = []
	var strikes := _s._strike_list(lane)
	var where := "방향 %d · 높이 %s · 타격 %d개" % [int(lane.direction), str(lane.heights), strikes.size()]
	if lane.attack_name != STYLE_NAME or not lane.signature:
		out.append("%s: 이름 '%s' · signature %s" % [where, lane.attack_name, lane.signature])
	if absf(lane.tell_time - LANE_TELL) > EPS:
		out.append("%s: 예비 %.2f (기대 %.2f)" % [where, lane.tell_time, LANE_TELL])
	if not lane.pose_color.is_equal_approx(SIG_COLOR):
		out.append("%s: 색 %s (기대 제비꽃빛)" % [where, str(lane.pose_color)])
	if lane.tell_hint != "":
		out.append("%s: 고유 길에 귀띔이 있다 '%s'" % [where, lane.tell_hint])
	if not lane.cover_columns.is_empty() or lane.mark_shape != &"":
		out.append("%s: 송곳 가림 · 고리의 꼴을 갖는다" % where)
	for s in strikes:
		if s.is_big or s.sweep or s.dive or s.feint or s.withdraw or s.shove or s.meet_after > 0.0:
			out.append("%s: 큰 공격 · 휩쓸기 · 뛰어들기 · 헛손질 · 빠지기 · 밀치기 · 맞받음 가운데 하나가 있다" % where)
			break
	for s in strikes:
		if int(s.direction) == 2 and s.heights.has(0):
			out.append("%s: 오른 상단 (2,0)이 있다(1971)" % where)
			break
	if lane.needs_raised_guard:
		if not lane.chain.is_empty():
			out.append("%s: R에 걸음이 있다" % where)
		if absf(lane.recovery_time - R_RECOVERY) > EPS:
			out.append("%s: R의 빈틈 %.2f (기대 %.2f)" % [where, lane.recovery_time, R_RECOVERY])
		if lane.tell_pose == null or lane.tell_pose.arm_art != &"armUp":
			out.append("%s: R의 예비 포즈 팔 그림이 armUp이 아니다" % where)
		elif _r_pose == null:
			_r_pose = lane.tell_pose
		elif lane.tell_pose != _r_pose:
			out.append("%s: R의 예비 포즈가 서로 다른 하위 자원이다" % where)
	else:
		var want_counts: Array[int] = [2, 3]
		if k == 4:
			want_counts = [2, 4]
		if lane.chain.size() < 1 or lane.chain.size() > 3 or not want_counts.has(strikes.size()):
			out.append("%s: K의 타격 수 %d (기대 %s, 걸음 1~3개)" % [where, strikes.size(), str(want_counts)])
		if absf(lane.recovery_time - K_RECOVERY) > EPS:
			out.append("%s: K의 빈틈 %.2f (기대 %.2f)" % [where, lane.recovery_time, K_RECOVERY])
		for i in range(1, strikes.size()):
			if absf(strikes[i].tell_time - STEP_TELL) > EPS or absf(strikes[i].recovery_time) > EPS:
				out.append("%s: %d번째 걸음의 예비 %.2f · 빈틈 %.2f (기대 %.2f · 0)" % [where, i + 1, strikes[i].tell_time, strikes[i].recovery_time, STEP_TELL])
		for s in strikes:
			if s.heights.size() != 1:
				out.append("%s: 높이가 하나가 아닌 타격이 있다 (%s)" % [where, str(s.heights)])
				break
		if int(strikes[strikes.size() - 1].direction) != 1:
			out.append("%s: 마지막 타격의 방향이 가운데가 아니다" % where)
	return out


## ③ 어김 단언: 로드한 길을 사본으로 비틀어 ① 또는 1656a가 잡는지 본다.
func _check_bent(errs: Array[String], zan: OpponentData, lists: Array) -> void:
	var lanes2 := _s._routes(_find_root(lists[1]))
	var r_lane: AttackData = null
	var k_lane: AttackData = null
	for lane in lanes2:
		if lane.needs_raised_guard and r_lane == null and lane != lanes2[0]:
			r_lane = lane
		if not lane.needs_raised_guard and not lane.chain.is_empty() and k_lane == null:
			k_lane = lane
	if r_lane == null or k_lane == null:
		errs.append("[③] 어김 단언의 바탕 길(R · K)이 없다")
		return
	# R에 걸음을 붙인 사본.
	var stepped := r_lane.duplicate() as AttackData
	var steps: Array[Resource] = [k_lane.chain[0]]
	stepped.chain = steps
	if not _has_text(_lane_errors(stepped, 1), "R에 걸음이 있다"):
		errs.append("[③] R에 걸음을 붙인 사본을 ①이 못 잡는다")
	# K의 걸음 예비를 0.5로 바꾼 사본.
	var quick := k_lane.duplicate() as AttackData
	var quick_step := (k_lane.chain[0] as AttackData).duplicate() as AttackData
	quick_step.tell_time = 0.5
	var quick_steps: Array[Resource] = [quick_step]
	quick.chain = quick_steps
	if not _has_text(_lane_errors(quick, 1), "걸음의 예비 0.50"):
		errs.append("[③] K의 걸음 예비를 0.5로 바꾼 사본을 ①이 못 잡는다")
	# 4단 뿌리 예비를 1.5로 줄인 사본.
	var short_root := _find_root(lists[3]).duplicate() as AttackData
	short_root.tell_time = 1.5
	if not _has_text(_lane_errors(short_root, 3), "예비 1.50"):
		errs.append("[③] 4단 뿌리 예비를 1.5로 줄인 사본을 ①이 못 잡는다")
	# K에 (2,0)을 넣은 사본.
	var top := k_lane.duplicate() as AttackData
	top.direction = DuelTypes.Direction.RIGHT
	var top_heights: Array[int] = [0]
	top.heights = top_heights
	if not _has_text(_lane_errors(top, 1), "(2,0)"):
		errs.append("[③] K에 (2,0)을 넣은 사본을 ①이 못 잡는다")
	# 버릇 반응을 K 한 길의 앞 두 칸과 같게 만든 사본(1656a).
	var react := (zan.habits[0] as HabitData).response.duplicate() as AttackData
	react.direction = k_lane.direction
	react.heights = k_lane.heights
	var react_steps: Array[Resource] = [k_lane.chain[0]]
	react.chain = react_steps
	if not _habit_t.route_overlaps_own(react, zan):
		errs.append("[③] 버릇 반응을 K의 앞 두 칸과 같게 만든 사본을 1656a가 못 잡는다")


# ---------------------------------------------------------------- 봇 판

func _keep_fn(_atk: AttackData, _index: int) -> StringName:
	return &"keep"


func _parry_fn(_atk: AttackData, _index: int) -> StringName:
	return &"parry"


func _retreat_fn(_atk: AttackData, _index: int) -> StringName:
	return &"retreat"


## 상대 사본 하나로 한 판을 돈다. stop_tells > 0이면 고유 예비가 그만큼 되었을 때, stop_habit이면 다시 들기의 예비가 서자 멈춘다.
func _run(opp: OpponentData, cfg: Dictionary, seed_value: int, stop_tells: int, stop_habit: bool) -> DuelCore:
	var rng := RandomNumberGenerator.new()
	rng.seed = seed_value
	var weapon := load(WEAPON_PATH) as WeaponData
	var rules := load(RULES_PATH) as DuelRules
	var core := DuelCore.new()
	var none: Array[CommissionCondition] = []
	core.setup(rules, weapon, opp, rng, none, false)
	_core = core
	_tells = 0
	_whiffs = 0
	_habit_seen = false
	_habit_whiffs = 0
	core.event.connect(_on_event)
	var bot := Bot.new(core, cfg)
	core.step(1)
	while not core.ended and core.time < rules.time_limit + 10.0:
		core.tick(DELTA)
		bot.update()
		if stop_tells > 0 and _tells >= stop_tells:
			break
		if stop_habit and _habit_seen:
			break
	return core


func _on_event(ev: Dictionary) -> void:
	if ev["type"] == DuelRecord.STRIKE:
		if int(ev["result"]) == DuelTypes.StrikeResult.WHIFF:
			_whiffs += 1
		return
	if ev["type"] != DuelRecord.TELL_START:
		return
	var atk := ev["attack"] as AttackData
	if atk == null:
		return
	if ev.has("habit"):
		if ev["habit"] == &"whiffed" and atk.attack_name == HABIT_NAME and not _habit_seen:
			_habit_seen = true
			_habit_whiffs = _whiffs
		return
	if atk.signature:
		_tells += 1


## 한 판의 기록을 예비 하나씩의 묶음으로 자른다: 예비 이벤트 · 길 · 그 예비의 STRIKE들 · 예비와 같은 시각에 막기를 눌렀나.
func _episodes(core: DuelCore) -> Array[Dictionary]:
	var out: Array[Dictionary] = []
	var cur: Dictionary = {}
	for ev: Dictionary in core.record.events:
		match ev["type"]:
			DuelRecord.TELL_START:
				if not cur.is_empty():
					out.append(cur)
				cur = {"tell": ev, "lane": ev["attack"], "strikes": [], "guard_same": false, "habit": ev.has("habit")}
			DuelRecord.GUARD_START:
				if not cur.is_empty() and (cur["strikes"] as Array).is_empty() and absf(float(ev["t"]) - float((cur["tell"] as Dictionary)["t"])) < 1e-6:
					cur["guard_same"] = true
			DuelRecord.STRIKE:
				if not cur.is_empty():
					var strikes: Array = cur["strikes"]
					strikes.append(ev)
	if not cur.is_empty():
		out.append(cur)
	return out


## 단 하나를 잰다: 쥐는 판 (가) · 다시 올리는 판 (나) (라) (마) (바) · 받아넘기는 판 (다) · 버릇 판 (사).
func _measure_tier(errs: Array[String], zan: OpponentData, k: int) -> void:
	var label := "%d단" % (k + 1)
	var tiered := zan.at_tier(k)
	var root := _find_root(tiered.attacks)
	if root == null:
		errs.append("[② %s] 고유 뿌리가 없다" % label)
		return
	var lanes := _s._routes(root)
	var drill := tiered.drill(root)
	drill.opening_chance = 1.0
	drill.idle_time_min = 1.0
	drill.idle_time_max = 1.0
	var st := {"keep": 0, "hold_r": 0, "parry": 0, "k_last": 0, "see": 0, "habit": 0, "keep_other": 0}
	_keep_runs(errs, label, drill, st)
	var counts := _hold_runs(errs, label, drill, lanes, st)
	_parry_runs(errs, label, drill, st)
	var full := tiered.duplicate() as OpponentData
	full.opening_chance = 1.0
	full.idle_time_min = 1.0
	full.idle_time_max = 1.0
	_habit_runs(full, st)
	# (아) 단마다 (가)~(사)가 한 번 이상 일어났다.
	var need := [
		["keep", "(가) 쥔 막기가 R의 첫 타격을 버팀"],
		["hold_r", "(나) 다시 올려 받은 R의 열린 빈틈"],
		["parry", "(다) 받아넘긴 R의 크게 열린 빈틈"],
		["k_last", "(라) K의 마지막 타격 뒤 빈틈"],
		["see", "(마) 예비 시작의 높이"],
		["habit", "(사) 두 번 헛친 뒤의 다시 들기"],
	]
	for row: Array in need:
		if int(st[row[0]]) < 1:
			errs.append("[② %s 아] %s가 한 번도 없다" % [label, row[1]])
	for i in lanes.size():
		if counts[i] < TELL_FLOOR:
			errs.append("[② %s 바] 길 %d(방향 %d · 높이 %s · 타격 %d개 · R %s)가 %d번 (바닥 %d)" % [label, i, int(lanes[i].direction), str(lanes[i].heights), lanes[i].chain.size() + 1, lanes[i].needs_raised_guard, counts[i], TELL_FLOOR])
	print("  INFO T454 %s 버팀 %d(지나친 %d) · 열린 R %d · 받아넘긴 R %d · K의 끝 %d · 높이 확인 %d · 다시 들기 %d" % [label, st["keep"], st["keep_other"], st["hold_r"], st["parry"], st["k_last"], st["see"], st["habit"]])
	print("  INFO T454 %s 길별 예비 수 %s" % [label, str(counts)])


## (가) 쥐는 봇: braced가 참인 STRIKE는 모두 R의 첫 타격이고 막힘 · 회수 0. braced가 거짓인 R의 첫 타격은 예비 시작과 같은 시각에 막기를 누른 판뿐이다.
func _keep_runs(errs: Array[String], label: String, opp: OpponentData, st: Dictionary) -> void:
	var cfg: Dictionary = {"guard_fn": _keep_fn, "step_fn": _keep_fn}
	for seed_value in range(1, SIDE_SEEDS + 1):
		var core := _run(opp, cfg, seed_value, KEEP_TELLS, false)
		for ep: Dictionary in _episodes(core):
			var lane := ep["lane"] as AttackData
			var strikes: Array = ep["strikes"]
			var tell_t := float((ep["tell"] as Dictionary)["t"])
			for j in strikes.size():
				var strike: Dictionary = strikes[j]
				if bool(strike["braced"]):
					if not lane.needs_raised_guard or j != 0 or int(strike["result"]) != DuelTypes.StrikeResult.BLOCKED or not is_zero_approx(float(strike["recovery"])):
						_add(errs, "[② %s 가] t %.2f 버틴 타격이 R의 첫 타격 · 막힘 · 회수 0이 아니다 (%s)" % [label, tell_t, str({"r": lane.needs_raised_guard, "index": j, "result": strike["result"], "recovery": strike["recovery"]})])
					else:
						st["keep"] += 1
				elif lane.needs_raised_guard and j == 0:
					if bool(ep["guard_same"]):
						st["keep_other"] += 1
					else:
						_add(errs, "[② %s 가] t %.2f 쥐고 있었는데 R의 첫 타격이 버티기가 아니다 (결과 %s)" % [label, tell_t, str(strike["result"])])


## 다시 올리는 봇(guard_fn 없음 = hold): (나) R은 막힘이고 빈틈 1.4 · (라) K의 걸음은 빈틈 0, 마지막은 방향 가운데 · 빈틈 1.2 · (마) 예비 시작에 다 보임 · (바) 길별 수. 길별 수를 돌려준다.
func _hold_runs(errs: Array[String], label: String, opp: OpponentData, lanes: Array[AttackData], st: Dictionary) -> Array[int]:
	var counts: Array[int] = []
	for i in lanes.size():
		counts.append(0)
	var seen := 0
	for seed_value in range(1, TELL_SEEDS + 1):
		if seen >= TELL_COUNT:
			break
		var core := _run(opp, {}, seed_value, TELL_COUNT - seen + 1, false)
		for ep: Dictionary in _episodes(core):
			var lane := ep["lane"] as AttackData
			if seen < TELL_COUNT:
				var index := lanes.find(lane)
				if index < 0:
					_add(errs, "[② %s 바] 뽑힌 길이 이 단의 길 목록에 없다 (방향 %d · 높이 %s)" % [label, int(lane.direction), str(lane.heights)])
				else:
					counts[index] += 1
					seen += 1
			_check_tell_heights(errs, label, ep, lane, st)
			if lane.needs_raised_guard:
				_check_hold_r(errs, label, ep, st)
			else:
				_check_k(errs, label, ep, st)
	if seen < TELL_COUNT:
		errs.append("[② %s] 고유 예비가 %d번뿐이다 (기대 %d)" % [label, seen, TELL_COUNT])
	return counts


## (마) 예비 시작의 heights가 길의 타격 수와 같은 길이이고 칸마다 그 타격의 높이 목록 안이다.
func _check_tell_heights(errs: Array[String], label: String, ep: Dictionary, lane: AttackData, st: Dictionary) -> void:
	var strikes := _s._strike_list(lane)
	var picked: Array = (ep["tell"] as Dictionary)["heights"]
	if picked.size() != strikes.size():
		_add(errs, "[② %s 마] 뽑힌 높이 %d개 (타격 %d개)" % [label, picked.size(), strikes.size()])
		return
	for j in strikes.size():
		if not strikes[j].heights.has(int(picked[j])):
			_add(errs, "[② %s 마] 예비 시작의 %d번째 높이 %d (길의 높이 %s)" % [label, j + 1, int(picked[j]), str(strikes[j].heights)])
			return
	st["see"] += 1


## (나) R의 첫 타격: 막힘이고, 안 열린 막기가 아니면 회수 1.4(다리 덤이 붙은 것은 견줌에서 뺀다).
func _check_hold_r(errs: Array[String], label: String, ep: Dictionary, st: Dictionary) -> void:
	var strikes: Array = ep["strikes"]
	if strikes.is_empty():
		return
	var strike: Dictionary = strikes[0]
	var tell_t := float((ep["tell"] as Dictionary)["t"])
	if int(strike["result"]) != DuelTypes.StrikeResult.BLOCKED:
		_add(errs, "[② %s 나] t %.2f 다시 올려 받은 R이 막힘이 아니다 (결과 %s)" % [label, tell_t, str(strike["result"])])
		return
	if strike.has("leg_bonus") or bool(strike["closed"]):
		return
	if absf(float(strike["recovery"]) - R_RECOVERY) > TIME_TOL:
		_add(errs, "[② %s 나] t %.2f R의 회수 %.2f (기대 %.2f)" % [label, tell_t, float(strike["recovery"]), R_RECOVERY])
		return
	st["hold_r"] += 1


## (라) K: 막힌 걸음 타격은 회수 0, 마지막 타격은 방향 가운데이고 안 열린 막기가 아니면 회수 1.2.
func _check_k(errs: Array[String], label: String, ep: Dictionary, st: Dictionary) -> void:
	var tell_t := float((ep["tell"] as Dictionary)["t"])
	var strikes: Array = ep["strikes"]
	for strike: Dictionary in strikes:
		if int(strike["result"]) != DuelTypes.StrikeResult.BLOCKED:
			continue
		if float(strike["next_strike"]) >= 0.0:
			if not is_zero_approx(float(strike["recovery"])):
				_add(errs, "[② %s 라] t %.2f K의 걸음 타격의 회수 %.2f (기대 0)" % [label, tell_t, float(strike["recovery"])])
			continue
		var last := strike["attack"] as AttackData
		if int(last.direction) != 1:
			_add(errs, "[② %s 라] t %.2f K의 마지막 타격의 방향 %d (기대 1)" % [label, tell_t, int(last.direction)])
			continue
		if strike.has("leg_bonus") or bool(strike["closed"]):
			continue
		if absf(float(strike["recovery"]) - K_RECOVERY) > TIME_TOL:
			_add(errs, "[② %s 라] t %.2f K의 마지막 타격의 회수 %.2f (기대 %.2f)" % [label, tell_t, float(strike["recovery"]), K_RECOVERY])
		else:
			st["k_last"] += 1


## (다) 받아넘기는 봇(어긋남 0): R의 첫 타격이 패리이고 안 열린 것이 아니면 회수 1.4 + 0.85.
func _parry_runs(errs: Array[String], label: String, opp: OpponentData, st: Dictionary) -> void:
	var cfg: Dictionary = {"guard_fn": _parry_fn, "step_fn": _parry_fn}
	for seed_value in range(1, SIDE_SEEDS + 1):
		var core := _run(opp, cfg, seed_value, PARRY_TELLS, false)
		for ep: Dictionary in _episodes(core):
			var lane := ep["lane"] as AttackData
			var strikes: Array = ep["strikes"]
			if not lane.needs_raised_guard or strikes.is_empty():
				continue
			var strike: Dictionary = strikes[0]
			var tell_t := float((ep["tell"] as Dictionary)["t"])
			if int(strike["result"]) != DuelTypes.StrikeResult.PARRIED:
				_add(errs, "[② %s 다] t %.2f 받아넘긴 R이 패리가 아니다 (결과 %s)" % [label, tell_t, str(strike["result"])])
				continue
			if strike.has("leg_bonus") or bool(strike["closed"]):
				continue
			var want := R_RECOVERY + PARRIED_BONUS
			if absf(float(strike["recovery"]) - want) > TIME_TOL:
				_add(errs, "[② %s 다] t %.2f 패리한 R의 회수 %.2f (기대 %.2f)" % [label, tell_t, float(strike["recovery"]), want])
			else:
				st["parry"] += 1


## (사) 물러서는 봇(want_distance 교전 — 물러섰다 돌아온다): 헛침 두 번 뒤의 첫 예비에 habit 열쇠 &"whiffed"가 붙고 공격 이름이 "다시 들기"다.
func _habit_runs(full: OpponentData, st: Dictionary) -> void:
	for seed_value in range(1, HABIT_SEEDS + 1):
		if int(st["habit"]) > 0:
			break
		var cfg: Dictionary = {"guard_fn": _retreat_fn, "want_distance": DuelTypes.Distance.ENGAGE}
		_run(full, cfg, seed_value, 0, true)
		if _habit_seen and _habit_whiffs >= 2:
			st["habit"] += 1


# ================================================================ T800 그림 데이터

const ZAN_ART_DIR := "res://assets/art/opponents/zanobi/"
const ZAN_ART_SIZES := {
	"head": Vector2i(150, 228), "head_oops": Vector2i(150, 228), "head_dizzy": Vector2i(150, 228), "hat": Vector2i(200, 101),
	"feather": Vector2i(205, 82), "torso": Vector2i(248, 457), "legs": Vector2i(149, 444), "arm": Vector2i(82, 362),
	"hand": Vector2i(80, 75), "sword": Vector2i(134, 445), "arm_up_sword": Vector2i(159, 556), "arm_up": Vector2i(109, 303),
	"arm_up_fist": Vector2i(157, 104), "arm_thrust": Vector2i(168, 153), "arm_thrust_fist": Vector2i(168, 228),
	"arm_thrust_sword": Vector2i(275, 283), "arm_thrust_blade": Vector2i(67, 51), "arm_aim": Vector2i(143, 213),
	"arm_aim_fist": Vector2i(143, 171), "arm_aim_sword": Vector2i(191, 217), "arm_aim_blade": Vector2i(115, 121),
}
const ZAN_SWORD_AT := Vector2(0, 19)
const ZAN_TIP_NEAR := 6.0
const ZAN_MIN_NECK_Y := -214.0
const ZAN_MAX_NECK_Y := -204.0
const ZAN_MIN_BARE_TOP := 332.0
const ZAN_MAX_BARE_TOP := 344.0
const ZAN_MIN_HEAD_MID := 252.0
const ZAN_MAX_HAT_TOP := 355.0
const ZAN_MIN_FOOT := 212.0
const ZAN_MAX_FOOT := 222.0
const ZAN_MIN_HEIGHT := 551.0
const ZAN_MAX_HEIGHT := 560.0
const ZAN_MIN_SMALLER := 11
const ZAN_MIN_LARGER := 1
const ZAN_MIN_LEGS_JOINT_Y := 12.0
const ZAN_TORSO_BOTTOM_MAX := 31.1
const ZAN_LEGS_WIDTH_MAX := 93.1
const ZAN_BREATH_PERIOD := 3.35
# 100b2 결정 8194 — cutparts로 몸통을 다시 자르면 옛 띠(가운데 393)가 돌아온다. 새 띠 가운데 366 + 4.
const ZAN_BELT_ROW_MAX := 370
# y 344 위만 센다: 망토 밑단의 갈색 띠가 같은 칠이라 걸린다.
const ZAN_BELT_MIN_Y := 344
const ZAN_BELT_PIXELS_MIN := 200
const ZAN_BELT_COLORS: Array = [[0x6E, 0x54, 0x40], [0x5C, 0x45, 0x35]]


func t800_zanobi_art() -> String:
	var errs: Array[String] = []
	var bartolo := _load_opponent(BARTOLO_PATH)
	var zan := _load_opponent(ZANOBI_PATH)
	if zan == null or zan.art == null or bartolo == null or bartolo.art == null:
		return "opponent_15.tres나 그 그림이 없음"
	var art: OpponentArt = zan.art
	if art.resource_path != ZANOBI_ART_PATH:
		errs.append("그림 데이터 %s (기대 %s)" % [art.resource_path, ZANOBI_ART_PATH])
	if art == bartolo.art or art.resource_path == BARTOLO_ART_PATH:
		errs.append("바르톨로의 그림을 빌려 쓴다")
	_zan_check_files(errs, art, bartolo.art)
	_zan_check_arms(errs, art, bartolo.art, zan)
	_zan_check_body(errs, art, bartolo.art)
	_zan_check_g(errs, art)
	return _ok(errs)


func _zan_check_files(errs: Array[String], art: OpponentArt, bartolo_art: OpponentArt) -> void:
	for part_name: String in Fourth.ART_PARTS:
		var part := art.get(part_name) as PartArt
		if part == null or part.texture == null or not part.texture.resource_path.begins_with(ZAN_ART_DIR):
			errs.append("그림 %s: 없거나 자노비의 폴더가 아님" % part_name)
		elif part.units_per_px.x <= 0.0 or part.units_per_px.y <= 0.0:
			errs.append("그림 %s: units_per_px %s" % [part_name, part.units_per_px])
	for file: String in ZAN_ART_SIZES:
		var tex := load(ZAN_ART_DIR + file + ".png") as Texture2D
		if tex == null or Vector2i(tex.get_size()) != ZAN_ART_SIZES[file]:
			errs.append("%s.png의 크기 %s (기대 %s)" % [file, Vector2i(tex.get_size()) if tex != null else Vector2i.ZERO, ZAN_ART_SIZES[file]])
	if art.arm_arts.size() != bartolo_art.arm_arts.size():
		errs.append("따로 그린 팔 %d개 (바르톨로 %d개)" % [art.arm_arts.size(), bartolo_art.arm_arts.size()])


func _zan_check_arms(errs: Array[String], art: OpponentArt, bartolo_art: OpponentArt, zan: OpponentData) -> void:
	_zan_check_tip(errs, "칼", art.sword)
	if not art.sword_at.is_equal_approx(ZAN_SWORD_AT):
		errs.append("sword_at %s (기대 %s — 결정 286)" % [art.sword_at, ZAN_SWORD_AT])
	for i in mini(art.arm_arts.size(), bartolo_art.arm_arts.size()):
		var mine: ArmArt = art.arm_arts[i]
		var his: ArmArt = bartolo_art.arm_arts[i]
		if mine.key != his.key or not is_equal_approx(mine.rotation_deg, his.rotation_deg) or mine.layers.size() != his.layers.size():
			errs.append("팔 %s: 키·회전·층 수가 바르톨로(%s)와 다름" % [mine.key, his.key])
			continue
		for k in mine.layers.size():
			var layer: ArmLayer = mine.layers[k]
			if layer.part != his.layers[k].part or layer.texture == null or not layer.texture.resource_path.begins_with(ZAN_ART_DIR):
				errs.append("팔 %s 층 %d: part·그림이 어긋남" % [mine.key, k])
			elif (layer.part == 4) != (layer.outline.size() >= 6):
				errs.append("팔 %s 층 %d: 주먹의 윤곽선이 없거나 주먹이 아닌데 있음" % [mine.key, k])
			else:
				_zan_outline_inside(errs, "팔 %s 층 %d" % [mine.key, k], layer.outline, layer.texture)
		# 칼끝이 있는 층: 들어올린 팔은 칼 층(첫째), 찌르기 · 조준은 날 층(끝)이다.
		var tip_layer: ArmLayer = mine.layers[0] if mine.key == &"armUp" else mine.layers[mine.layers.size() - 1]
		_zan_check_tip(errs, "팔 %s" % mine.key, tip_layer, mine.key == &"armAim")
	if art.hand == null or art.hand.outline.size() < 6:
		errs.append("손의 윤곽선이 없음")
	else:
		_zan_outline_inside(errs, "손", art.hand.outline, art.hand.texture)
	var have: Array[StringName] = [&"Arm"]
	for arm_art in art.arm_arts:
		have.append(arm_art.key)
	var poses: Array[PoseData] = [zan.idle_pose, zan.stagger_pose, zan.complacent_pose]
	var all_attacks: Array[AttackData] = []
	_zan_gather(zan.attacks, all_attacks)
	for tier in zan.tiers:
		_zan_gather(tier.attacks, all_attacks)
	for habit in zan.habits:
		if habit.response != null:
			_zan_gather([habit.response], all_attacks)
	for atk in all_attacks:
		poses.append(atk.tell_pose)
		poses.append(atk.strike_pose)
	for pose in poses:
		if pose != null and not have.has(pose.arm_art):
			errs.append("포즈의 팔 그림 열쇠 %s가 그의 그림에 없음" % pose.arm_art)


## T221의 법: tip이 비지 않고, 불투명 화소이고, 관절에서 가장 먼 불투명 화소의 TIP_NEAR 안이다.
func _zan_check_tip(errs: Array[String], label: String, part: PartArt, from_centroid: bool = false) -> void:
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
	# 조준 팔의 날은 조각 안에서 오른쪽 위로 눕는다 — 관절에서 가장 먼 화소는 날밑 쪽이라 무게중심에서 잰다(100b S3).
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
	if part.tip.distance_to(far) > ZAN_TIP_NEAR:
		errs.append("%s: tip %s이 가장 먼 화소 %s에서 %.1f화소" % [label, str(part.tip), str(far), part.tip.distance_to(far)])


func _zan_gather(list: Array, out: Array[AttackData]) -> void:
	for item in list:
		var atk := item as AttackData
		if atk == null:
			continue
		out.append(atk)
		_zan_gather(atk.chain, out)
		_zan_gather(atk.variants, out)


func _zan_outline_inside(errs: Array[String], label: String, outline: PackedVector2Array, tex: Texture2D) -> void:
	if tex == null:
		return
	var size := Vector2(tex.get_size())
	for p in outline:
		if p.x < 0.0 or p.y < 0.0 or p.x > size.x or p.y > size.y:
			errs.append("%s: 윤곽선의 점 %s가 그림 %s 밖" % [label, p, size])
			return


## 몸통 그림 상자의 칼 없는 쪽 반폭 − 칼 쪽 반폭. 좁은 걸침(P1b)이라 상자 반폭 차로는 안 선다 — INFO만.
func _zan_cape_asym(art: OpponentArt) -> float:
	var upp: float = art.torso.units_per_px.x
	var left: float = art.torso.joint.x * upp
	var right: float = (float(art.torso.texture.get_width()) - art.torso.joint.x) * upp
	return right - left if art.shoulder.x < 0.0 else left - right


func _zan_torso_bottom(art: OpponentArt) -> float:
	return (float(art.torso.texture.get_height()) - art.torso.joint.y) * art.torso.units_per_px.y


func _zan_check_body(errs: Array[String], art: OpponentArt, bartolo_art: OpponentArt) -> void:
	if art.neck.y < ZAN_MIN_NECK_Y or art.neck.y > ZAN_MAX_NECK_Y:
		errs.append("neck.y %.1f (기대 %.0f~%.0f)" % [art.neck.y, ZAN_MIN_NECK_Y, ZAN_MAX_NECK_Y])
	if art.legs == null or art.legs.texture == null or art.torso == null or art.torso.texture == null or art.hat == null or art.head == null:
		errs.append("다리·몸통·모자·머리 그림 가운데 빈 것이 있다")
		return
	var hat_top: float = _f._hat_top(art)
	var hat_limit: float = minf(_f._hat_top(bartolo_art), ZAN_MAX_HAT_TOP)
	var foot: float = _f._foot_tip(art)
	var joint_y: float = art.legs.joint.y * art.legs.units_per_px.y
	var legs_width: float = float(art.legs.texture.get_width()) * art.legs.units_per_px.x
	var asym: float = _zan_cape_asym(art)
	var torso_bottom: float = _zan_torso_bottom(art)
	if hat_top > hat_limit + 0.01:
		errs.append("모자 쓴 꼭대기 %.2f (바르톨로의 값 %.2f와 %.0f 이하여야 한다)" % [hat_top, _f._hat_top(bartolo_art), ZAN_MAX_HAT_TOP])
	for head_part: PartArt in [art.head, art.head_oops, art.head_dizzy]:
		if head_part == null:
			errs.append("머리 셋 가운데 빈 것이 있다")
			continue
		var top: float = _f._bare_top(art, head_part)
		var mid: float = top - head_part.joint.y * head_part.units_per_px.y / 2.0
		if top < ZAN_MIN_BARE_TOP - 0.01 or top > ZAN_MAX_BARE_TOP + 0.01:
			errs.append("모자 없는 꼭대기 %.2f (기대 %.0f~%.0f)" % [top, ZAN_MIN_BARE_TOP, ZAN_MAX_BARE_TOP])
		if mid < ZAN_MIN_HEAD_MID - 0.01:
			errs.append("머리 가운데의 자 %.2f (%.0f 이상이어야 한다)" % [mid, ZAN_MIN_HEAD_MID])
	if foot < ZAN_MIN_FOOT - 0.01 or foot > ZAN_MAX_FOOT + 0.01:
		errs.append("발끝 %.2f (기대 %.0f~%.0f)" % [foot, ZAN_MIN_FOOT, ZAN_MAX_FOOT])
	if joint_y < ZAN_MIN_LEGS_JOINT_Y:
		errs.append("다리 관절의 높이 %.2f (%.0f 이상이어야 윗선이 옷자락 뒤에 숨는다)" % [joint_y, ZAN_MIN_LEGS_JOINT_Y])
	if torso_bottom > ZAN_TORSO_BOTTOM_MAX + 0.01:
		errs.append("몸통 상자의 아래 변 %.2f (%.1f 이하여야 한다 — 걸침이 길지 않다)" % [torso_bottom, ZAN_TORSO_BOTTOM_MAX])
	if legs_width > ZAN_LEGS_WIDTH_MAX + 0.01:
		errs.append("다리 그림의 폭 %.2f (%.1f 이하여야 한다 — 모은 다리)" % [legs_width, ZAN_LEGS_WIDTH_MAX])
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
		print("INFO T800: %s 키 %.1f" % [file.get_basename(), height])
	print("INFO T800: 자노비 키 %.1f (작은 사람 %d · 큰 사람 %d) · 모자 쓴 꼭대기 %.1f · 발끝 %.1f · 다리 관절 %.1f · 다리 폭 %.1f · 걸침 반폭 차 %.1f · 몸통 아래 %.1f" % [mine, smaller, larger, hat_top, foot, joint_y, legs_width, asym, torso_bottom])
	if mine < ZAN_MIN_HEIGHT - 0.01 or mine > ZAN_MAX_HEIGHT + 0.01:
		errs.append("키 %.2f (기대 %.1f~%.1f)" % [mine, ZAN_MIN_HEIGHT, ZAN_MAX_HEIGHT])
	if smaller < ZAN_MIN_SMALLER:
		errs.append("키 %.2f보다 작은 사람 %d명 (%d명 이상이어야 한다)" % [mine, smaller, ZAN_MIN_SMALLER])
	if larger < ZAN_MIN_LARGER:
		errs.append("키 %.2f보다 큰 사람 %d명 (%d명 이상이어야 한다)" % [mine, larger, ZAN_MIN_LARGER])
	var zb_img := Image.load_from_file(ProjectSettings.globalize_path(ZAN_ART_DIR + "torso.png"))
	if zb_img == null:
		errs.append("칼띠: torso.png를 읽지 못했다")
	else:
		zb_img.convert(Image.FORMAT_RGBA8)
		var zb_w := zb_img.get_width()
		var zb_data := zb_img.get_data()
		var zb_rows: Array[int] = []
		for zb_y in range(ZAN_BELT_MIN_Y, zb_img.get_height()):
			for zb_x in zb_w:
				var zb_i := (zb_y * zb_w + zb_x) * 4
				if zb_data[zb_i + 3] < 128:
					continue
				var zb_hit := false
				for zb_base: Array in ZAN_BELT_COLORS:
					if absi(zb_data[zb_i] - int(zb_base[0])) <= 18 and absi(zb_data[zb_i + 1] - int(zb_base[1])) <= 18 and absi(zb_data[zb_i + 2] - int(zb_base[2])) <= 18:
						zb_hit = true
				if zb_hit:
					zb_rows.append(zb_y)
		zb_rows.sort()
		var zb_mid: int = zb_rows[zb_rows.size() >> 1] if zb_rows.size() > 0 else -1
		print("INFO T800: 칼띠 화소 %d · 줄 가운데 %d" % [zb_rows.size(), zb_mid])
		if zb_rows.size() < ZAN_BELT_PIXELS_MIN:
			errs.append("칼띠 화소 %d (%d 이상이어야 한다)" % [zb_rows.size(), ZAN_BELT_PIXELS_MIN])
		elif zb_mid > ZAN_BELT_ROW_MAX:
			errs.append("칼띠 줄 가운데 %d (%d 이하여야 한다 — 옛 띠는 393)" % [zb_mid, ZAN_BELT_ROW_MAX])


## G 칸: 숨의 주기만 제 값이고 배율은 기본, 맞은 머리 · 맞은 팔 그림은 비워 둔다(상태 그림 그대로).
func _zan_check_g(errs: Array[String], art: OpponentArt) -> void:
	if not is_equal_approx(art.idle_breath_period, ZAN_BREATH_PERIOD):
		errs.append("idle_breath_period %.2f (기대 %.2f)" % [art.idle_breath_period, ZAN_BREATH_PERIOD])
	if not is_equal_approx(art.idle_breath_scale, 1.0):
		errs.append("idle_breath_scale %.2f (기대 1)" % art.idle_breath_scale)
	if art.head_hit != null:
		errs.append("head_hit이 비어 있지 않다")
	if art.arm_knocked != null:
		errs.append("arm_knocked가 비어 있지 않다")
