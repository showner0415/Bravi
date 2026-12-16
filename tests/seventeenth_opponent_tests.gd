extends RefCounted
## T463 · T464: 열일곱째 상대 람베르토(계획 109, 결정 2891~2903). 데이터의 틀 · 자리 잡기의 꼴.
## 몸은 제 몸이다(109b — T802가 그림 데이터를 본다). 로드한 자원은 고치지 않는다(사본만).
## 봇 단계 · 연습 화면 장은 이 파일 밖이다(C3 · C4).

const Fourth := preload("res://tests/fourth_opponent_tests.gd")
const Style := preload("res://tests/style_tests.gd")
const Tenth := preload("res://tests/tenth_opponent_tests.gd")
const Thirteenth := preload("res://tests/thirteenth_opponent_tests.gd")
const Borrowed := preload("res://tests/borrowed_hands.gd")
const HabitT := preload("res://tests/habit_tests.gd")
const Stage6 := preload("res://tests/stage6_tests.gd")
const Sixteenth := preload("res://tests/sixteenth_opponent_tests.gd")

const LAMBERTO_PATH := "res://data/opponents/opponent_17.tres"
const DIAMANTE_PATH := "res://data/opponents/opponent_16.tres"
const ZANOBI_PATH := "res://data/opponents/opponent_15.tres"
const BARTOLO_PATH := "res://data/opponents/opponent_01.tres"
const UGO_PATH := "res://data/opponents/opponent_14.tres"
const BASTIANO_PATH := "res://data/opponents/opponent_10.tres"
const ROSANNA_PATH := "res://data/opponents/opponent_11.tres"
const FERRUCCIO_PATH := "res://data/opponents/opponent_12.tres"
const MARZIA_PATH := "res://data/opponents/opponent_13.tres"
const BRUNO_ART_PATH := "res://data/opponents/bruno_art.tres"
const LAMBERTO_ART_PATH := "res://data/opponents/lamberto_art.tres"
const STYLE_NAME := "자리 잡기"
## 고유 색(결정 2891): 푸른 쇳빛.
const SIG_COLOR := Color(0.0, 0.6, 0.75, 1.0)
## 버릇 반응의 색: 바르톨로 왼쪽 베기의 기본 색(주황).
const HABIT_COLOR := Color(1.0, 0.75, 0.2, 1.0)
const FROM_DAYS: Array[int] = [164, 192, 220, 248]
## 단마다의 공격 이름(결정 2894 · 2895). 순서는 상관없다. 찌르고 베기는 어느 단에도 없다.
const TIER_NAMES := [
	["찌르기", "왼쪽 베기", "오른쪽 베기", "큰 베기", "자리 잡기"],
	["찌르기", "왼쪽 베기", "오른쪽 베기", "큰 베기", "자리 잡기"],
	["찌르기", "왼쪽 베기", "오른쪽 베기", "큰 베기", "자리 잡기", "겹찌르기"],
	["찌르기", "왼쪽 베기", "오른쪽 베기", "큰 베기", "자리 잡기", "겹찌르기"],
	["찌르기", "왼쪽 베기", "오른쪽 베기", "큰 베기", "자리 잡기", "겹찌르기"],
]
## 1단 고유 길의 줄(style_tests.gd `_row`의 꼴 — 2893 표의 l1_root · l_g2 · l_w1 · l_w0). 사다리가 값을 바꾸면 이 줄도 바꾼다.
const FIRST_ROWS := [
	"자리 잡기 d1 t1.80 r1.20 b0 h[2] > d0 t0.80 h[1] c[0, 1]",
	"자리 잡기 d1 t1.80 r1.20 b0 h[2] > d2 t0.80 h[1] c[1, 2]",
	"자리 잡기 d1 t1.80 r1.30 b0 h[2] w",
	"자리 잡기 d0 t1.80 r1.30 b0 h[2] w",
]
## 고유 색의 문턱 — tests/style_tests.gd t114_style_colors 덩어리 안에만 있어 같은 값으로 옮겼다(sixteenth_opponent_tests.gd와 같다).
const MIN_STATE_DIST := 0.35
const MIN_HUE_GAP := 0.06
const MIN_OWN_DIST := 0.25
## 결정 2893: 예비 · 걸음의 예비 · 가림 길의 빈틈 · 빠지는 길의 빈틈 · 뿌리의 무게. 단마다 길의 수 · 가림 길의 수.
const LANE_TELL := 1.8
const STEP_TELL := 0.8
const COVER_RECOVERY := 1.2
const WITHDRAW_RECOVERY := 1.3
const ROOT_WEIGHT := 3.0
const WANT_LANES: Array[int] = [4, 7, 7, 7, 7]
const WANT_COVER: Array[int] = [2, 3, 3, 3, 3]
## 결정 2896: 버릇 "받아치기".
const HABIT_NAME := "받아치기"
const HABIT_HINT := "받아친다"
const HABIT_DESCRIPTION := "두 번 닿으면 위에서 크게 받아친다 — 쥔 막기를 뗐다 다시 올려라"
const HABIT_TELL := 1.8
const HABIT_RECOVERY := 1.2
const HABIT_COUNT := 2
const EPS := 1e-4
## 코어의 t가 1/60초 단위라 T164와 같은 폭.
const TIME_TOL := 0.04
## T464 ②: 고유 예비 수 · 길마다의 바닥 · 시드 수 · 반격 판의 시드 수와 예비 수 · 셈 판의 시드 수. 1 · 4 · 5단.
const TELL_COUNT := 80
const TELL_FLOOR := 3
const TELL_SEEDS := 12
const GAP_SEEDS := 4
const GAP_TELLS := 40
const COUNT_SEEDS := 6
const MEASURE_TIERS: Array[int] = [0, 3, 4]
const MAX_ERRS := 60

var _tree: SceneTree
var _f: Fourth = Fourth.new()
var _s: Style = Style.new()
var _ten: Tenth = Tenth.new()
var _th: Thirteenth = Thirteenth.new()
var _habit_t: HabitT = HabitT.new()
## 봇 판(`_run`)과 예비 시작의 높이 확인(`_check_tell_heights`)은 열여섯째의 것을 그대로 쓴다.
var _x: Sixteenth = Sixteenth.new()


func list(tree: SceneTree) -> Array:
	_tree = tree
	return [
		{"id": "T463", "name": "열일곱째 상대: 이름 · 갈래 · 제 몸(109b) · 판정 값이 바르톨로와 같다 · 단 다섯 · 큰 베기는 가방 한 장 · 버릇 하나 · T113 · T114", "fn": t463_seventeenth_opponent},
		{"id": "T464", "name": "자리 잡기의 꼴: 예비 1.8 · 박 0.8 · 첫 칼은 늘 아래 · G는 친 두 줄을 가림 · W는 한 줄에서 빠짐 · 단마다의 길 · 예비 시작에 다 보임 · 비운 줄은 닿고 막은 칸은 걸림 · 빠지면 멀리 · 두 번 스치면 받아치기 · 쥐면 버팀", "fn": t464_holding_ground},
		{"id": "T802", "name": "람베르토의 그림 데이터: 제 몸 · 애셋 크기 · 팔 그림 열쇠 · 칼끝 · 윤곽선 · 몸의 식 · 가는 정강이 · 숨 칸 · 날밑", "fn": t802_lamberto_art},
	]


func cleanup() -> void:
	_tree = null
	_x.cleanup()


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


# ================================================================ T463 데이터

func t463_seventeenth_opponent() -> String:
	var errs: Array[String] = []
	var bartolo := _load_opponent(BARTOLO_PATH)
	var lam := _load_opponent(LAMBERTO_PATH)
	if lam == null or bartolo == null:
		return "opponent_17.tres나 opponent_01.tres가 로드되지 않는다"
	# ① 이름 · 갈래 · 제 몸(109b).
	if lam.display_name != "람베르토" or lam.style_name != STYLE_NAME:
		errs.append("이름 '%s' · 갈래 '%s'" % [lam.display_name, lam.style_name])
	if lam.art == null or lam.art.resource_path != LAMBERTO_ART_PATH or lam.art.resource_path == BRUNO_ART_PATH:
		errs.append("몸이 제 몸(lamberto_art.tres)이 아니다 (%s)" % ("없음" if lam.art == null else lam.art.resource_path))
	if Stage6.ART_PENDING.has("opponent_17.tres"):
		errs.append("stage6_tests.gd ART_PENDING에 opponent_17.tres가 있다(제 몸이다 — 109b가 비웠다)")
	# ② 단 다섯 · 날.
	if lam.tier_count() != 5 or lam.tiers.size() != FROM_DAYS.size():
		errs.append("단 %d개 (기대 5)" % lam.tier_count())
	else:
		for i in FROM_DAYS.size():
			if lam.tiers[i].from_day != FROM_DAYS[i]:
				errs.append("%d단의 날 %d (기대 %d)" % [i + 2, lam.tiers[i].from_day, FROM_DAYS[i]])
	var day_tiers := [lam.tier_for_day(163), lam.tier_for_day(164), lam.tier_for_day(191), lam.tier_for_day(192), lam.tier_for_day(219), lam.tier_for_day(220), lam.tier_for_day(247), lam.tier_for_day(248), lam.tier_for_day(500)]
	if day_tiers != [0, 1, 1, 2, 2, 3, 3, 4, 4]:
		errs.append("날이 단을 못 고른다 (163 · 164 · 191 · 192 · 219 · 220 · 247 · 248 · 500 → %s)" % str(day_tiers))
	if lam.style_label(1) != "람베르토 · 자리 잡기" or lam.style_label(164) != "람베르토 · 자리 잡기 2단" or lam.style_label(500) != "람베르토 · 자리 잡기 5단":
		errs.append("style_label '%s' · '%s' · '%s'" % [lam.style_label(1), lam.style_label(164), lam.style_label(500)])
	# ③ 단마다의 공격 이름.
	var lists := _s._tier_lists(lam)
	if lists.size() != TIER_NAMES.size():
		errs.append("단의 목록 %d개 (기대 %d)" % [lists.size(), TIER_NAMES.size()])
	else:
		for i in lists.size():
			var got := _names_of(lists[i])
			var want := _sorted(TIER_NAMES[i])
			if str(got) != str(want):
				errs.append("%d단의 공격 %s (기대 %s)" % [i + 1, str(got), str(want)])
	for atk in Borrowed.tier_attacks(lam):
		if atk.attack_name == "찌르고 베기":
			errs.append("찌르고 베기를 쓴다(어느 단에도 없다)")
			break
	# ④ 공격 · 단 · 버릇 · 그림 · 포즈를 뺀 판정 값이 바르톨로와 같다(T457 ④의 줄 그대로).
	_f._compare(bartolo, lam, "opponent", errs, Fourth.FREE_FIELDS + ["attacks", "habits"] + Fourth.SWORD_FIELDS)
	# ⑤ 기본 사본(단발 셋 · 큰 베기 · 겹찌르기).
	_th._check_base_copies(errs, bartolo, lam)
	# ⑥ 1단 고유 길의 줄.
	var rows := _s._first_tier_rows(lam)
	if rows != FIRST_ROWS:
		errs.append("1단 고유 길 %s (기대 %s)" % [str(rows), str(FIRST_ROWS)])
	# ⑦ 버릇 하나.
	_check_habit_shape(errs, lam)
	# ⑧ T113.
	_ten._limit_errors(errs, lam)
	# ⑨ T114.
	_color_errors(errs, lam)
	return _ok(errs)


## 버릇의 꼴: 스친 부위(어느 부위든) · 셈 2 · 맞아도 안 끊김 · 단발 가운데 위 · 올려 막기. 단발이라 1656a는 걸지 않는다(habit_tests.gd 776행의 조건 — 사슬 버릇에만 건다).
func _habit_errors(habit: HabitData) -> Array[String]:
	var out: Array[String] = []
	if habit.trigger != HabitData.Trigger.GRAZED_PART or habit.count != HABIT_COUNT or habit.reset_on_touched or habit.part != -1 or habit.response == null:
		out.append("버릇이 스친 부위(어느 부위든) · 셈 2 · reset_on_touched 거짓이 아니다 (트리거 %d · 셈 %d · 부위 %d · 맞음 끊김 %s)" % [habit.trigger, habit.count, habit.part, habit.reset_on_touched])
		return out
	if habit.description != HABIT_DESCRIPTION:
		out.append("버릇의 description '%s'" % habit.description)
	var react := habit.response
	if react.attack_name != HABIT_NAME or react.tell_hint != HABIT_HINT:
		out.append("버릇 반응의 이름 '%s' · 귀띔 '%s'" % [react.attack_name, react.tell_hint])
	if not react.needs_raised_guard:
		out.append("버릇 반응이 올려 막기가 아니다(쥔 막기를 뗐다 올려야 한다)")
	if react.is_big or react.withdraw or react.shove or react.signature or react.dive or react.sweep or react.feint or react.meet_after > 0.0 or not react.cover_columns.is_empty() or react.mark_shape != &"":
		out.append("버릇 반응이 큰 공격 · 빠지기 · 밀치기 · signature · 뛰어들기 · 휩쓸기 · 헛손질 · 맞받음 · 송곳 가림 · 고리의 꼴 가운데 하나를 갖는다")
	if absf(react.tell_time - HABIT_TELL) > EPS or absf(react.recovery_time - HABIT_RECOVERY) > EPS or not react.chain.is_empty():
		out.append("버릇 반응의 예비 %.2f · 빈틈 %.2f · 걸음 %d개 (기대 1.8 · 1.2 · 걸음 없음)" % [react.tell_time, react.recovery_time, react.chain.size()])
	if not react.pose_color.is_equal_approx(HABIT_COLOR):
		out.append("버릇 반응의 색 %s (기대 기본 주황)" % str(react.pose_color))
	var cells: Array = _habit_t.route_cells(react)
	if str(cells) != "[[1, [0]]]":
		out.append("버릇 반응의 칸 줄 %s (기대 [[1, [0]]])" % str(cells))
	return out


func _check_habit_shape(errs: Array[String], lam: OpponentData) -> void:
	if lam.habits.size() != 1:
		errs.append("버릇 %d개 (기대 1)" % lam.habits.size())
		return
	var habit: HabitData = lam.habits[0]
	errs.append_array(_habit_errors(habit))
	if habit.response == null:
		return
	var cells: Array = _habit_t.route_cells(habit.response)
	for path in Borrowed.opponent_paths():
		if path == LAMBERTO_PATH:
			continue
		var other := _load_opponent(path)
		for other_habit: HabitData in other.habits:
			if other_habit.response == null or other_habit.trigger != habit.trigger or other_habit.part != habit.part or other_habit.count != habit.count:
				continue
			if str(_habit_t.route_cells(other_habit.response)) == str(cells):
				errs.append("버릇이 %s의 버릇과 (트리거 · 부위 · 셈 · 칸 줄)이 모두 같다" % other.display_name)


## T114(style_tests.gd t114_style_colors)의 한 상대분: 고유 색 하나 = 푸른 쇳빛, 기본 길 · 버릇은 기본 색 셋, 상태 색 · 초록 · 기본 색과의 거리, 색상 차, 열여섯 상대의 고유 색과의 거리.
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
		errs.append("%s: 고유 색 %s가 푸른 쇳빛 %s가 아니다" % [label, str(mine), str(SIG_COLOR)])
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
	print("  INFO T463 기본 색과의 색상 차 %s: %s%s" % [label, " · ".join(PackedStringArray(base_gaps)), " (둘째 표지 필요)" if near_base else ""])
	print("  INFO T463 색상 차 %s(%s): %s" % [label, opp.style_name, " · ".join(PackedStringArray(gaps))])
	if near_base:
		errs.append("%s: 고유 색이 기본 색과 같은 줄기다(푸른 쇳빛은 멀어야 한다)" % label)
	var others: Array[String] = []
	others.append_array(Style.OPPONENT_PATHS)
	others.append(BASTIANO_PATH)
	others.append(ROSANNA_PATH)
	others.append(FERRUCCIO_PATH)
	others.append(MARZIA_PATH)
	others.append(UGO_PATH)
	others.append(ZANOBI_PATH)
	others.append(DIAMANTE_PATH)
	for path in others:
		var other_opp := _load_opponent(path)
		for atk: AttackData in other_opp.attacks:
			if atk.signature:
				var other_dist: float = _s._rgb_dist(mine, atk.pose_color)
				print("  INFO T463 고유 색 거리 %s: %.3f" % [other_opp.display_name, other_dist])
				if other_dist < MIN_OWN_DIST:
					errs.append("%s의 고유 색이 %s의 것과 %.3f (%.2f 이상)" % [label, other_opp.display_name, other_dist, MIN_OWN_DIST])
				break


# ================================================================ T464 자리 잡기의 꼴

func t464_holding_ground() -> String:
	var errs: Array[String] = []
	var lam := _load_opponent(LAMBERTO_PATH)
	if lam == null:
		return "opponent_17.tres가 로드되지 않는다"
	# ① 데이터.
	var lists := _s._tier_lists(lam)
	if lists.size() != WANT_LANES.size():
		return "단의 목록 %d개 (기대 %d)" % [lists.size(), WANT_LANES.size()]
	for k in lists.size():
		for text in _tier_errors(lists[k], k):
			_add(errs, "[① %d단] %s" % [k + 1, text])
	# ③ 어김 단언(사본).
	_check_bent(errs, lam, lists)
	# ② 코어로 잰다(1 · 4 · 5단).
	for k in MEASURE_TIERS:
		_measure_tier(errs, lam, k)
	return _ok(errs)


## 한 단의 고유 공격: 하나이고 뿌리는 가림 길(첫째 칸 (1,[2])) · 무게 3, 길의 수 · 가림 길의 수가 표와 같고 길마다 꼴대로다.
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
	if int(root.direction) != 1 or str(root.heights) != "[2]":
		out.append("고유 뿌리의 첫째 칸이 (1,[2])가 아니다 (방향 %d · 높이 %s)" % [int(root.direction), str(root.heights)])
	if absf(root.weight - ROOT_WEIGHT) > EPS:
		out.append("고유 뿌리의 무게 %.2f (기대 %.2f)" % [root.weight, ROOT_WEIGHT])
	if root.cover_columns.is_empty():
		out.append("고유 뿌리가 가림 길(G)이 아니다")
	var lanes := _s._routes(root)
	if lanes.size() != WANT_LANES[k]:
		out.append("길 %d개 (기대 %d)" % [lanes.size(), WANT_LANES[k]])
	var covers := 0
	for lane: AttackData in lanes:
		if not lane.cover_columns.is_empty():
			covers += 1
		out.append_array(_lane_errors(lane, k))
	if covers != WANT_COVER[k]:
		out.append("가림 길 %d개 (기대 %d)" % [covers, WANT_COVER[k]])
	return out


## 4 · 5단에서 뽑는 높이의 목록: 오른 줄은 오른 상단 (2,0)을 쓰지 않는다(1971).
func _pick_heights(direction: int) -> Array[int]:
	if direction == 2:
		return [1, 2]
	return [0, 1, 2]


## 한 길(뿌리 · 변주)의 꼴. 가림 길(G)은 cover_columns가 있는 길, 나머지는 빠지는 길(W)로 본다.
func _lane_errors(lane: AttackData, k: int) -> Array[String]:
	var out: Array[String] = []
	var strikes := _s._strike_list(lane)
	var where := "방향 %d · 높이 %s · 타격 %d개" % [int(lane.direction), str(lane.heights), strikes.size()]
	if lane.attack_name != STYLE_NAME or not lane.signature:
		out.append("%s: 이름 '%s' · signature %s" % [where, lane.attack_name, lane.signature])
	if absf(lane.tell_time - LANE_TELL) > EPS:
		out.append("%s: 예비 %.2f (기대 %.2f)" % [where, lane.tell_time, LANE_TELL])
	if not lane.pose_color.is_equal_approx(SIG_COLOR):
		out.append("%s: 색 %s (기대 푸른 쇳빛)" % [where, str(lane.pose_color)])
	if lane.tell_hint != "":
		out.append("%s: 고유 길에 귀띔이 있다 '%s'" % [where, lane.tell_hint])
	if lane.mark_shape != &"":
		out.append("%s: 고리의 꼴을 갖는다" % where)
	for s in strikes:
		if s.is_big or s.needs_raised_guard or s.sweep or s.dive or s.feint or s.shove or s.meet_after > 0.0:
			out.append("%s: 큰 공격 · 올려 막기 · 휩쓸기 · 뛰어들기 · 헛손질 · 밀치기 · 맞받음 가운데 하나가 있다" % where)
			break
	for s in strikes:
		if int(s.direction) == 2 and s.heights.has(0):
			out.append("%s: 오른 상단 (2,0)이 있다(1971)" % where)
			break
	_s._check_withdraw(out, where, lane, strikes)
	_s._check_cover(out, where, lane, strikes)
	if str(strikes[0].heights) != "[2]":
		out.append("%s: 첫 타격의 높이가 [2](아래)가 아니다 (%s)" % [where, str(strikes[0].heights)])
	for i in range(1, strikes.size()):
		if absf(strikes[i].tell_time - STEP_TELL) > EPS:
			out.append("%s: %d번째 걸음의 예비 %.2f (기대 %.2f)" % [where, i + 1, strikes[i].tell_time, STEP_TELL])
		if absf(strikes[i].recovery_time) > EPS:
			out.append("%s: %d번째 걸음의 빈틈 %.2f (기대 0)" % [where, i + 1, strikes[i].recovery_time])
	if lane.cover_columns.is_empty():
		_withdraw_lane_errors(out, where, lane, strikes, k)
	else:
		_cover_lane_errors(out, where, lane, strikes, k)
	return out


## G: 타격 둘(5단은 셋), 가림이 타격이 선 두 줄, 셋째는 둘째의 줄, 빈틈 1.2, 둘째의 높이(4 · 5단은 뽑기)와 셋째는 둘째와 같은 목록.
func _cover_lane_errors(out: Array[String], where: String, lane: AttackData, strikes: Array[AttackData], k: int) -> void:
	if lane.withdraw:
		out.append("%s: 가림 길이 withdraw다" % where)
	var want_size := 3 if k == 4 else 2
	if strikes.size() != want_size:
		out.append("%s: 가림 길의 타격 %d개 (기대 %d)" % [where, strikes.size(), want_size])
		return
	var dirs: Array[int] = []
	for s in strikes:
		if not dirs.has(int(s.direction)):
			dirs.append(int(s.direction))
	dirs.sort()
	var cover: Array[int] = []
	for column in lane.cover_columns:
		cover.append(int(column))
	cover.sort()
	if cover.size() != 2 or str(cover) != str(dirs):
		out.append("%s: 가림 %s이 타격이 선 두 줄 %s과 다르다" % [where, str(cover), str(dirs)])
	if int(strikes[1].direction) == int(strikes[0].direction):
		out.append("%s: 둘째의 방향이 첫째와 같다" % where)
	if strikes.size() == 3 and int(strikes[2].direction) != int(strikes[1].direction):
		out.append("%s: 셋째의 방향이 둘째와 다르다" % where)
	if absf(lane.recovery_time - COVER_RECOVERY) > EPS:
		out.append("%s: 가림 길의 끝 빈틈 %.2f (기대 %.2f)" % [where, lane.recovery_time, COVER_RECOVERY])
	var want_second: Array[int] = [1]
	if k >= 3:
		want_second = _pick_heights(int(strikes[1].direction))
	if str(strikes[1].heights) != str(want_second):
		out.append("%s: 둘째의 높이 %s (기대 %s)" % [where, str(strikes[1].heights), str(want_second)])
	if strikes.size() == 3 and str(strikes[2].heights) != str(want_second):
		out.append("%s: 셋째의 높이 %s (기대 둘째와 같은 %s)" % [where, str(strikes[2].heights), str(want_second)])


## W: withdraw 참, 타격 하나나 둘, 모든 타격이 한 줄, 빈틈 1.3, 둘째의 높이(1~3단 [1], 4 · 5단 [0, 1]).
func _withdraw_lane_errors(out: Array[String], where: String, lane: AttackData, strikes: Array[AttackData], k: int) -> void:
	if not lane.withdraw:
		out.append("%s: 빠지는 길이 withdraw가 아니다" % where)
	if strikes.size() > 2:
		out.append("%s: 빠지는 길의 타격 %d개 (기대 1~2)" % [where, strikes.size()])
	for s in strikes:
		if int(s.direction) != int(strikes[0].direction):
			out.append("%s: 빠지는 길의 모든 타격이 한 줄이 아니다" % where)
			break
	if absf(lane.recovery_time - WITHDRAW_RECOVERY) > EPS:
		out.append("%s: 빠지는 길의 끝 빈틈 %.2f (기대 %.2f)" % [where, lane.recovery_time, WITHDRAW_RECOVERY])
	if strikes.size() == 2:
		var want_second: Array[int] = [1]
		if k >= 3:
			want_second = [0, 1]
		if str(strikes[1].heights) != str(want_second):
			out.append("%s: 둘째의 높이 %s (기대 %s)" % [where, str(strikes[1].heights), str(want_second)])


## ③ 어김 단언: 로드한 길을 사본으로 비틀어 ①이 잡는지 본다.
func _check_bent(errs: Array[String], lam: OpponentData, lists: Array) -> void:
	var lanes2 := _s._routes(_find_root(lists[1]))
	var src: AttackData = lanes2[1]
	var wsrc: AttackData = lanes2[6]
	if src.chain.size() != 1 or src.cover_columns.is_empty() or wsrc.chain.size() != 1 or not wsrc.withdraw:
		errs.append("[③] 어김 단언의 바탕 길이 가림 길(걸음 하나) · 빠지는 길(걸음 하나)이 아니다")
		return
	# 걸음을 0.75로 바꾼 사본.
	var slow := src.duplicate() as AttackData
	var slow_step := (src.chain[0] as AttackData).duplicate() as AttackData
	slow_step.tell_time = 0.75
	var slow_steps: Array[Resource] = [slow_step]
	slow.chain = slow_steps
	if not _has_text(_lane_errors(slow, 1), "걸음의 예비 0.75"):
		errs.append("[③] 걸음을 0.75로 바꾼 사본을 ①이 못 잡는다")
	# 첫 타격의 높이를 [1]로 바꾼 사본.
	var mid := src.duplicate() as AttackData
	var mid_heights: Array[int] = [1]
	mid.heights = mid_heights
	if not _has_text(_lane_errors(mid, 1), "첫 타격의 높이"):
		errs.append("[③] 첫 타격의 높이를 [1]로 바꾼 사본을 ①이 못 잡는다")
	# G의 cover_columns를 타격 줄과 다르게 바꾼 사본.
	var wrong_cover := src.duplicate() as AttackData
	var cover_wrong: Array[int] = [0, 2]
	wrong_cover.cover_columns = cover_wrong
	if not _has_text(_lane_errors(wrong_cover, 1), "타격이 선 두 줄"):
		errs.append("[③] G의 cover_columns를 바꾼 사본을 ①이 못 잡는다")
	# W의 둘째를 다른 줄로 바꾼 사본.
	var bent_w := wsrc.duplicate() as AttackData
	var bent_step := (wsrc.chain[0] as AttackData).duplicate() as AttackData
	bent_step.direction = DuelTypes.Direction.CENTER
	var bent_steps: Array[Resource] = [bent_step]
	bent_w.chain = bent_steps
	if not _has_text(_lane_errors(bent_w, 1), "한 줄이 아니다"):
		errs.append("[③] W의 둘째를 다른 줄로 바꾼 사본을 ①이 못 잡는다")
	# (2,0)을 넣은 사본.
	var top := src.duplicate() as AttackData
	var top_step := (src.chain[0] as AttackData).duplicate() as AttackData
	top_step.direction = DuelTypes.Direction.RIGHT
	var top_heights: Array[int] = [0]
	top_step.heights = top_heights
	var top_steps: Array[Resource] = [top_step]
	top.chain = top_steps
	if not _has_text(_lane_errors(top, 1), "(2,0)"):
		errs.append("[③] (2,0)을 넣은 사본을 ①이 못 잡는다")
	# 4단 뿌리 예비를 1.7로 줄인 사본.
	var short_root := _find_root(lists[3]).duplicate() as AttackData
	short_root.tell_time = 1.7
	if not _has_text(_lane_errors(short_root, 3), "예비 1.70"):
		errs.append("[③] 4단 뿌리 예비를 1.7로 줄인 사본을 ①이 못 잡는다")
	# G에 withdraw를 켠 사본은 style_tests.gd `_check_withdraw`가 잡는다.
	var withdrawn := src.duplicate() as AttackData
	withdrawn.withdraw = true
	if not _has_text(_lane_errors(withdrawn, 1), "빠지는 길이 휩쓸기"):
		errs.append("[③] G에 withdraw를 켠 사본을 `_check_withdraw`가 못 잡는다")
	# 버릇의 needs_raised_guard를 끈 사본은 T463 ⑦의 검사 함수가 잡는다.
	var habit := (lam.habits[0] as HabitData).duplicate() as HabitData
	var react := habit.response.duplicate() as AttackData
	react.needs_raised_guard = false
	habit.response = react
	if not _has_text(_habit_errors(habit), "올려 막기가 아니다"):
		errs.append("[③] 버릇의 needs_raised_guard를 끈 사본을 T463 ⑦의 검사가 못 잡는다")


# ---------------------------------------------------------------- 봇 판

## 막은 칸 그대로 받아치는 조준(계획 2901 T464 ②). 빈틈이 없는 걸음 뒤에는 치지 않는다.
func _same_cell_fn(ev: Dictionary) -> Variant:
	if float(ev["recovery"]) <= 0.0:
		return null
	var atk := ev["attack"] as AttackData
	var height := int(ev.get("height", -1))
	return [int(atk.direction), height if height >= 0 else int(DuelTypes.Height.MID)]


## 송곳 가림을 읽지 않는 손.
func _never_read_fn(_ev: Dictionary) -> bool:
	return false


## 치고 빠진 빈틈에 따라붙지 않는 손.
func _never_chase_fn(_ev: Dictionary) -> bool:
	return false


## 쥐고만 있는 막기(떼지 않는다 — 올려 막기에 버틴다).
func _keep_fn(_atk: AttackData, _index: int) -> StringName:
	return &"keep"


## 단 하나를 잰다: 쥐는 판 (가) (바) (사) · 반격 판 (나) (다) · 셈 판 (라) (마). (아)는 단마다 한 번 이상 일어났는지.
func _measure_tier(errs: Array[String], lam: OpponentData, k: int) -> void:
	var label := "%d단" % (k + 1)
	var tiered := lam.at_tier(k)
	var root := _find_root(tiered.attacks)
	if root == null:
		errs.append("[② %s] 고유 뿌리가 없다" % label)
		return
	var lanes := _s._routes(root)
	# drill()은 버릇 · 가방을 비워 고유 길만 돌린다 — (라) (마)는 버릇이 필요해 사본을 따로 만든다.
	var drill := tiered.drill(root)
	drill.opening_chance = 1.0
	drill.idle_time_min = 1.0
	drill.idle_time_max = 1.0
	var st := {"beat": 0, "see": 0, "read": 0, "blind": 0, "wd": 0, "chase": 0, "stay": 0, "count": 0, "hold": 0, "keep": 0}
	var counts := _hold_runs(errs, label, drill, lanes, st)
	_gap_runs(errs, label, drill, st)
	var full := tiered.duplicate() as OpponentData
	full.opening_chance = 1.0
	full.idle_time_min = 1.0
	full.idle_time_max = 1.0
	_count_runs(errs, label, full, st)
	# (아) 단마다 (가)~(마)가 한 번 이상 일어났다. (마)는 1 · 5단.
	var need := [
		["beat", "(가) 고른 박(1.8 · 0.8)"],
		["see", "(바) 예비 시작의 높이"],
		["read", "(나) 가림을 읽는 손의 닿음"],
		["blind", "(나) 가림을 못 읽는 손의 걸림"],
		["wd", "(다) 교전에서 막힌 빠지기 뒤의 멀리"],
		["chase", "(다) 따라붙는 손의 닿음"],
		["stay", "(다) 따라붙지 않는 손의 안 닿음"],
		["count", "(라) 두 번 스친 뒤의 받아치기"],
	]
	if k != 3:
		need.append(["hold", "(마) 다시 올린 손의 받아치기 막힘 · 빈틈 1.2"])
		need.append(["keep", "(마) 쥔 손의 받아치기 버티기 · 빈틈 0"])
	for row: Array in need:
		if int(st[row[0]]) < 1:
			errs.append("[② %s 아] %s가 한 번도 없다" % [label, row[1]])
	for i in lanes.size():
		if counts[i] < TELL_FLOOR:
			errs.append("[② %s 사] 길 %d(방향 %d · 높이 %s · 타격 %d개)가 %d번 (바닥 %d)" % [label, i, int(lanes[i].direction), str(lanes[i].heights), lanes[i].chain.size() + 1, counts[i], TELL_FLOOR])
	print("  INFO T464 %s 박 %d · 높이 확인 %d · 읽는 닿음 %d · 걸림 %d · 빠진 멀리 %d · 따라붙음 %d · 안 따라붙음 %d · 받아치기 %d · 다시 올림 %d · 버팀 %d" % [label, st["beat"], st["see"], st["read"], st["blind"], st["wd"], st["chase"], st["stay"], st["count"], st["hold"], st["keep"]])
	print("  INFO T464 %s 길별 예비 수 %s" % [label, str(counts)])


## 쥐는 봇(반격 없음): (가) 고른 박 · (바) 예비 시작에 다 보임 · (사) 길별 수. 길별 수를 돌려준다.
func _hold_runs(errs: Array[String], label: String, opp: OpponentData, lanes: Array[AttackData], st: Dictionary) -> Array[int]:
	var counts: Array[int] = []
	for i in lanes.size():
		counts.append(0)
	var cfg: Dictionary = {"want_distance": DuelTypes.Distance.ENGAGE}
	var seen := 0
	for seed_value in range(1, TELL_SEEDS + 1):
		if seen >= TELL_COUNT:
			break
		var core := _x._run(opp, cfg, seed_value, TELL_COUNT - seen + 1)
		for ep: Dictionary in _x._episodes(core):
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


## (가): 끝까지 간 판(마지막 STRIKE가 길의 끝)에서 모두 막히고 내내 교전인 것만 견준다 — 예비 1.8, 그 뒤 STRIKE마다 0.8, 걸음의 회수 0.
func _check_beat(errs: Array[String], label: String, ep: Dictionary, lane: AttackData, st: Dictionary) -> void:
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
	var engaged := int(ep["tell_dist"]) == DuelTypes.Distance.ENGAGE
	for d in ep["dists"]:
		if int(d) != DuelTypes.Distance.ENGAGE:
			engaged = false
	if not engaged:
		return
	var prev := tell_t
	var good := true
	for i in strikes.size():
		var strike_t := float((strikes[i] as Dictionary)["t"])
		var want_gap := LANE_TELL if i == 0 else STEP_TELL
		if absf((strike_t - prev) - want_gap) > TIME_TOL:
			_add(errs, "[② %s 가] t %.2f %d번째 박 %.2f (기대 %.2f)" % [label, tell_t, i + 1, strike_t - prev, want_gap])
			good = false
		prev = strike_t
	for j in strikes.size() - 1:
		if not is_zero_approx(float((strikes[j] as Dictionary)["recovery"])):
			_add(errs, "[② %s 가] t %.2f 걸음 타격의 회수 %.2f (기대 0)" % [label, tell_t, float((strikes[j] as Dictionary)["recovery"])])
	if good:
		st["beat"] += 1


## 반격 판(drill 사본): 가림을 읽는 손(= 따라붙는 손) · 읽지 못하는 손 · 따라붙지 않는 손을 각각 돌린다.
func _gap_runs(errs: Array[String], label: String, opp: OpponentData, st: Dictionary) -> void:
	var reads: Dictionary = {"counter_fn": _same_cell_fn}
	for seed_value in range(1, GAP_SEEDS + 1):
		if int(st["read"]) >= 2 and int(st["wd"]) >= 2 and int(st["chase"]) >= 1:
			break
		_gap_walk(errs, label, _x._run(opp, reads, seed_value, GAP_TELLS), "read", st)
	var blinds: Dictionary = {"counter_fn": _same_cell_fn, "cover_read_fn": _never_read_fn}
	for seed_value in range(1, GAP_SEEDS + 1):
		if int(st["blind"]) >= 2:
			break
		_gap_walk(errs, label, _x._run(opp, blinds, seed_value, GAP_TELLS), "blind", st)
	var stays: Dictionary = {"counter_fn": _same_cell_fn, "chase_fn": _never_chase_fn}
	for seed_value in range(1, GAP_SEEDS + 1):
		if int(st["stay"]) >= 2:
			break
		_gap_walk(errs, label, _x._run(opp, stays, seed_value, GAP_TELLS), "stay", st)


## 기록을 따라 (나) 막힌 가림 길의 끝 빈틈 1.2 + 그 첫 반격(읽으면 닿음 · 못 읽으면 걸리고 빈틈이 끝남)과 (다) 교전에서 막힌 빠지는 길의 끝 빈틈 1.3 + 간격 이벤트 withdraw(교전 → 멀리) + 따라붙음을 본다.
## mode: "read"(읽고 따라붙음 — 둘 다) · "blind"(못 읽음 — (나)만) · "stay"(따라붙지 않음 — (다)만).
func _gap_walk(errs: Array[String], label: String, core: DuelCore, mode: String, st: Dictionary) -> void:
	var dist: int = DuelTypes.Distance.FAR
	var lane: AttackData = null
	var cover_ev: Dictionary = {}
	var spiked_at := -1.0
	# 빠지는 길의 창: 끝난 STRIKE의 t · 그 뒤 ATTACK 수 · 닿은 수 · 간격 이벤트를 기다리는 t.
	var win: Dictionary = {"open": false, "attacks": 0, "touched": 0, "await": -1.0}
	for ev: Dictionary in core.record.events:
		match ev["type"]:
			DuelRecord.DISTANCE:
				dist = int(ev["distance"])
				if float(win["await"]) >= 0.0 and str(ev["by"]) == "withdraw" and absf(float(ev["t"]) - float(win["await"])) < 1e-6:
					if dist == DuelTypes.Distance.FAR:
						st["wd"] += 1
					else:
						_add(errs, "[② %s 다] t %.2f 빠진 뒤의 간격이 멀리가 아니다 (%d)" % [label, float(ev["t"]), dist])
					win["await"] = -1.0
			DuelRecord.TELL_START:
				if float(win["await"]) >= 0.0:
					_add(errs, "[② %s 다] t %.2f 교전에서 막힌 빠지는 길 뒤에 간격 이벤트 withdraw가 없다" % [label, float(win["await"])])
					win["await"] = -1.0
				_close_window(errs, label, mode, win, st)
				if spiked_at >= 0.0 and float(ev["t"]) - spiked_at > COVER_RECOVERY + 1.0 - 0.1:
					_add(errs, "[② %s 나] t %.2f 걸린 반격 뒤에도 빈틈이 끝나지 않았다 (다음 예비까지 %.2f)" % [label, spiked_at, float(ev["t"]) - spiked_at])
				spiked_at = -1.0
				lane = ev["attack"] as AttackData
				cover_ev = {}
			DuelRecord.STRIKE:
				cover_ev = {}
				if float(ev["next_strike"]) >= 0.0 or int(ev["result"]) != DuelTypes.StrikeResult.BLOCKED or dist != DuelTypes.Distance.ENGAGE:
					continue
				if ev.has("leg_bonus") or bool(ev["closed"]) or bool(ev["braced"]):
					continue
				if ev.has("cover") and mode != "stay":
					if absf(float(ev["recovery"]) - COVER_RECOVERY) > TIME_TOL:
						_add(errs, "[② %s 나] t %.2f 막힌 가림 길의 회수 %.2f (기대 %.2f)" % [label, float(ev["t"]), float(ev["recovery"]), COVER_RECOVERY])
					else:
						cover_ev = ev
				elif lane != null and lane.withdraw and mode != "blind":
					if absf(float(ev["recovery"]) - WITHDRAW_RECOVERY) > TIME_TOL:
						_add(errs, "[② %s 다] t %.2f 막힌 빠지는 길의 회수 %.2f (기대 %.2f)" % [label, float(ev["t"]), float(ev["recovery"]), WITHDRAW_RECOVERY])
					else:
						win["open"] = true
						win["attacks"] = 0
						win["touched"] = 0
						win["await"] = float(ev["t"])
			DuelRecord.ATTACK:
				var touched := int(ev["result"]) != DuelTypes.AttackResult.BLOCKED and int(ev["result"]) != DuelTypes.AttackResult.WHIFF and not bool(ev.get("spiked", false))
				if not cover_ev.is_empty():
					if mode == "blind":
						if bool(ev.get("spiked", false)) and int(ev["result"]) == DuelTypes.AttackResult.BLOCKED:
							st["blind"] += 1
							spiked_at = float(ev["t"])
						else:
							_add(errs, "[② %s 나] t %.2f 가림을 못 읽는 손의 반격이 걸리지 않았다 (결과 %d · spiked %s)" % [label, float(ev["t"]), int(ev["result"]), str(ev.get("spiked", false))])
					elif touched:
						st["read"] += 1
					else:
						_add(errs, "[② %s 나] t %.2f 가림을 읽는 손의 반격이 닿지 않았다 (결과 %d · spiked %s)" % [label, float(ev["t"]), int(ev["result"]), str(ev.get("spiked", false))])
					cover_ev = {}
				elif bool(win["open"]):
					win["attacks"] = int(win["attacks"]) + 1
					if touched:
						win["touched"] = int(win["touched"]) + 1
	if float(win["await"]) >= 0.0:
		_add(errs, "[② %s 다] t %.2f 교전에서 막힌 빠지는 길 뒤에 간격 이벤트 withdraw가 없다" % [label, float(win["await"])])
	_close_window(errs, label, mode, win, st)


## 빠지는 길의 창을 닫는다: 따라붙지 않는 손은 한 번도 치지 않았어야 하고, 따라붙는 손은 닿은 창을 센다.
func _close_window(errs: Array[String], label: String, mode: String, win: Dictionary, st: Dictionary) -> void:
	if not bool(win["open"]):
		return
	if mode == "stay":
		if int(win["attacks"]) > 0:
			_add(errs, "[② %s 다] 따라붙지 않는 손이 빠진 빈틈에 %d번 쳤다" % [label, int(win["attacks"])])
		else:
			st["stay"] += 1
	elif mode == "read" and int(win["touched"]) > 0:
		st["chase"] += 1
	win["open"] = false


## (라) (마) 셈 판: 사본(버릇 · 가방을 그대로 둔 것)을 막은 칸 그대로 받아치는 손으로 돌린다 — 다시 올리는 손(&"hold") · 쥐고만 있는 손(&"keep").
func _count_runs(errs: Array[String], label: String, full: OpponentData, st: Dictionary) -> void:
	var hold_cfg: Dictionary = {"counter_fn": _same_cell_fn}
	for seed_value in range(1, COUNT_SEEDS + 1):
		if int(st["count"]) >= 2 and int(st["hold"]) >= 1:
			break
		_count_walk(errs, label, _x._run(full, hold_cfg, seed_value, 0), "hold", st)
	var keep_cfg: Dictionary = {"counter_fn": _same_cell_fn, "guard_fn": _keep_fn, "step_fn": _keep_fn}
	for seed_value in range(1, COUNT_SEEDS + 1):
		if int(st["keep"]) >= 1:
			break
		_count_walk(errs, label, _x._run(full, keep_cfg, seed_value, 0), "keep", st)


## 기록을 차례로 따라 셈을 다시 센다(뇌 on_grazed 290~297): 플레이어의 ATTACK이 GRAZE이고 부위가 −1이 아니면 +1, "받아치기"의 TELL_START면 0.
## 셈이 2 이상일 때의 다음 예비는 늘 "받아치기"이고, "받아치기"의 예비 앞의 셈은 늘 2 이상이다. 런지는 이 봇이 하지 않아 셈에 들지 않는다.
func _count_walk(errs: Array[String], label: String, core: DuelCore, mode: String, st: Dictionary) -> void:
	var count := 0
	var habit_tell := false
	for ev: Dictionary in core.record.events:
		match ev["type"]:
			DuelRecord.ATTACK:
				if int(ev["result"]) == DuelTypes.AttackResult.GRAZE and int(ev["part"]) >= 0:
					count += 1
			DuelRecord.TELL_START:
				var tell_t := float(ev["t"])
				var atk := ev["attack"] as AttackData
				habit_tell = bool(ev["is_habit"])
				if habit_tell:
					if count < HABIT_COUNT:
						_add(errs, "[② %s 라] t %.2f 셈 %d인데 받아치기가 나왔다" % [label, tell_t, count])
					elif atk.attack_name != HABIT_NAME:
						_add(errs, "[② %s 라] t %.2f 셈이 찼는데 버릇 반응이 '%s'다" % [label, tell_t, atk.attack_name])
					elif mode == "hold":
						st["count"] += 1
					count = 0
				elif count >= HABIT_COUNT:
					_add(errs, "[② %s 라] t %.2f 셈 %d인데 다음 예비가 받아치기가 아니다 (%s)" % [label, tell_t, count, atk.attack_name])
			DuelRecord.STRIKE:
				if habit_tell:
					_check_habit_strike(errs, label, mode, ev, st)


## 받아치기의 STRIKE(막힘만): 다시 올린 손은 빈틈 1.2(안 열림 · 다리 덤 · 버티기는 뺀다), 쥐고만 있던 손은 버티기이고 빈틈 0.
func _check_habit_strike(errs: Array[String], label: String, mode: String, ev: Dictionary, st: Dictionary) -> void:
	if int(ev["result"]) != DuelTypes.StrikeResult.BLOCKED:
		return
	if mode == "keep":
		if not bool(ev["braced"]):
			return
		if absf(float(ev["recovery"])) > TIME_TOL:
			_add(errs, "[② %s 마] t %.2f 쥐고 막은 받아치기의 회수 %.2f (기대 0)" % [label, float(ev["t"]), float(ev["recovery"])])
		else:
			st["keep"] += 1
		return
	if ev.has("leg_bonus") or bool(ev["closed"]) or bool(ev["braced"]):
		return
	if absf(float(ev["recovery"]) - HABIT_RECOVERY) > TIME_TOL:
		_add(errs, "[② %s 마] t %.2f 다시 올려 막은 받아치기의 회수 %.2f (기대 %.2f)" % [label, float(ev["t"]), float(ev["recovery"]), HABIT_RECOVERY])
	else:
		st["hold"] += 1


# ================================================================ T802 그림 데이터

const LAM_ART_DIR := "res://assets/art/opponents/lamberto/"
const LAM_ART_SIZES := {
	"head": Vector2i(220, 241), "head_oops": Vector2i(220, 241), "head_dizzy": Vector2i(220, 241), "hat": Vector2i(179, 87),
	"feather": Vector2i(165, 75), "torso": Vector2i(319, 515), "legs": Vector2i(208, 466), "arm": Vector2i(80, 398),
	"hand": Vector2i(81, 91), "sword": Vector2i(131, 510), "arm_up_sword": Vector2i(160, 562), "arm_up": Vector2i(106, 282),
	"arm_up_fist": Vector2i(160, 122), "arm_thrust": Vector2i(165, 161), "arm_thrust_fist": Vector2i(165, 139),
	"arm_thrust_sword": Vector2i(237, 93), "arm_thrust_blade": Vector2i(96, 77), "arm_aim": Vector2i(136, 310),
	"arm_aim_fist": Vector2i(136, 138), "arm_aim_sword": Vector2i(175, 97), "arm_aim_blade": Vector2i(136, 149),
}
const LAM_SWORD_AT := Vector2(0, 19)
const LAM_TIP_NEAR := 6.0
const LAM_GUARD_MIN_WIDTH := 80
const LAM_GUARD_REACH_MAX := 21.6
const LAM_MIN_NECK_Y := -200.0
const LAM_MAX_NECK_Y := -188.0
const LAM_MIN_BARE_TOP := 300.0
const LAM_MAX_BARE_TOP := 312.0
const LAM_MIN_HEAD_MID := 252.0
const LAM_MAX_HAT_TOP := 355.0
const LAM_MIN_FOOT := 206.0
const LAM_MAX_FOOT := 218.0
const LAM_MIN_HEIGHT := 517.5
const LAM_MAX_HEIGHT := 519.5
const LAM_MIN_SMALLER := 3
const LAM_MIN_LARGER := 12
const LAM_MIN_LEGS_JOINT_Y := 12.0
## 판 S2의 잰 상자 값에서 잡은 문턱: 몸통 폭 160.78 − 8, 몸통 아래 변 가장 낮은 칠 + 5, 다리 폭 101.92 + 8(가는 정강이).
const LAM_TORSO_WIDTH_MIN := 152.8
const LAM_TORSO_BOTTOM_MAX := 102.8
const LAM_LEGS_WIDTH_MAX := 109.9
const LAM_TORSO_ASYM_MAX := 12.0
const LAM_BREATH_PERIOD := 3.25


func t802_lamberto_art() -> String:
	var errs: Array[String] = []
	var bartolo := _load_opponent(BARTOLO_PATH)
	var lam := _load_opponent(LAMBERTO_PATH)
	var bruno_art := load(BRUNO_ART_PATH) as OpponentArt
	if lam == null or lam.art == null or bartolo == null or bartolo.art == null or bruno_art == null:
		return "opponent_17.tres나 그 그림이 없음"
	var art: OpponentArt = lam.art
	# ① 제 몸.
	if art.resource_path != LAMBERTO_ART_PATH:
		errs.append("그림 데이터 %s (기대 %s)" % [art.resource_path, LAMBERTO_ART_PATH])
	if art == bruno_art or art.resource_path == BRUNO_ART_PATH:
		errs.append("브루노의 그림을 빌려 쓴다")
	_lam_check_files(errs, art, bruno_art)
	_lam_check_arms(errs, art, bruno_art, lam)
	_lam_check_body(errs, art, bartolo.art)
	_lam_check_g(errs, art)
	return _ok(errs)


func _lam_check_files(errs: Array[String], art: OpponentArt, bruno_art: OpponentArt) -> void:
	for part_name: String in Fourth.ART_PARTS:
		var part := art.get(part_name) as PartArt
		if part == null or part.texture == null or not part.texture.resource_path.begins_with(LAM_ART_DIR):
			errs.append("그림 %s: 없거나 람베르토의 폴더가 아님" % part_name)
		elif part.units_per_px.x <= 0.0 or part.units_per_px.y <= 0.0:
			errs.append("그림 %s: units_per_px %s" % [part_name, part.units_per_px])
	for file: String in LAM_ART_SIZES:
		var tex := load(LAM_ART_DIR + file + ".png") as Texture2D
		if tex == null or Vector2i(tex.get_size()) != LAM_ART_SIZES[file]:
			errs.append("%s.png의 크기 %s (기대 %s)" % [file, Vector2i(tex.get_size()) if tex != null else Vector2i.ZERO, LAM_ART_SIZES[file]])
	if art.arm_arts.size() != bruno_art.arm_arts.size():
		errs.append("따로 그린 팔 %d개 (브루노 %d개)" % [art.arm_arts.size(), bruno_art.arm_arts.size()])


func _lam_check_arms(errs: Array[String], art: OpponentArt, bruno_art: OpponentArt, lam: OpponentData) -> void:
	_lam_check_tip(errs, "칼", art.sword)
	_lam_check_guard(errs, art.sword)
	if not art.sword_at.is_equal_approx(LAM_SWORD_AT):
		errs.append("sword_at %s (기대 %s — 결정 286)" % [art.sword_at, LAM_SWORD_AT])
	for i in mini(art.arm_arts.size(), bruno_art.arm_arts.size()):
		var mine: ArmArt = art.arm_arts[i]
		var his: ArmArt = bruno_art.arm_arts[i]
		if mine.key != his.key or not is_equal_approx(mine.rotation_deg, his.rotation_deg) or mine.layers.size() != his.layers.size():
			errs.append("팔 %s: 키·회전·층 수가 브루노(%s)와 다름" % [mine.key, his.key])
			continue
		for k in mine.layers.size():
			var layer: ArmLayer = mine.layers[k]
			if layer.part != his.layers[k].part or layer.texture == null or not layer.texture.resource_path.begins_with(LAM_ART_DIR):
				errs.append("팔 %s 층 %d: part·그림이 어긋남" % [mine.key, k])
			elif (layer.part == 4) != (layer.outline.size() >= 6):
				errs.append("팔 %s 층 %d: 주먹의 윤곽선이 없거나 주먹이 아닌데 있음" % [mine.key, k])
			else:
				_lam_outline_inside(errs, "팔 %s 층 %d" % [mine.key, k], layer.outline, layer.texture)
		# 칼끝이 있는 층: 들어올린 팔은 칼 층(첫째), 찌르기 · 조준은 날 층(끝)이다.
		var tip_layer: ArmLayer = mine.layers[0] if mine.key == &"armUp" else mine.layers[mine.layers.size() - 1]
		_lam_check_tip(errs, "팔 %s" % mine.key, tip_layer, mine.key == &"armAim")
	if art.hand == null or art.hand.outline.size() < 6:
		errs.append("손의 윤곽선이 없음")
	else:
		_lam_outline_inside(errs, "손", art.hand.outline, art.hand.texture)
	var have: Array[StringName] = [&"Arm"]
	for arm_art in art.arm_arts:
		have.append(arm_art.key)
	var poses: Array[PoseData] = [lam.idle_pose, lam.stagger_pose, lam.complacent_pose]
	var all_attacks: Array[AttackData] = []
	_lam_gather(lam.attacks, all_attacks)
	for tier in lam.tiers:
		_lam_gather(tier.attacks, all_attacks)
	for habit in lam.habits:
		if habit.response != null:
			_lam_gather([habit.response], all_attacks)
	for atk in all_attacks:
		poses.append(atk.tell_pose)
		poses.append(atk.strike_pose)
	for pose in poses:
		if pose != null and not have.has(pose.arm_art):
			errs.append("포즈의 팔 그림 열쇠 %s가 그의 그림에 없음" % pose.arm_art)


## 다시 자르면 날밑이 옛 자리(주먹에서 뜸)로 돌아오는 것을 잡는다(계획 109b3 · 결정 8220).
func _lam_check_guard(errs: Array[String], part: PartArt) -> void:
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
		if opaque >= LAM_GUARD_MIN_WIDTH:
			g = y
	if g < 0:
		errs.append("칼 날밑: 관절 위에 폭 %d 이상의 행이 없다" % LAM_GUARD_MIN_WIDTH)
		return
	var reach: float = (part.joint.y - float(g)) * part.units_per_px.y
	if reach > LAM_GUARD_REACH_MAX:
		errs.append("칼 날밑이 주먹에서 뜸: 맨 아랫줄 g=%d · 관절까지 %.2f (최대 %.1f)" % [g, reach, LAM_GUARD_REACH_MAX])


## T221의 법: tip이 비지 않고, 불투명 화소이고, 가장 먼 불투명 화소의 TIP_NEAR 안이다(조준 팔은 무게중심에서 잰다 — 100b 8022 ②).
func _lam_check_tip(errs: Array[String], label: String, part: PartArt, from_centroid: bool = false) -> void:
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
	if part.tip.distance_to(far) > LAM_TIP_NEAR:
		errs.append("%s: tip %s이 가장 먼 화소 %s에서 %.1f화소" % [label, str(part.tip), str(far), part.tip.distance_to(far)])


func _lam_gather(list: Array, out: Array[AttackData]) -> void:
	for item in list:
		var atk := item as AttackData
		if atk == null:
			continue
		out.append(atk)
		_lam_gather(atk.chain, out)
		_lam_gather(atk.variants, out)


func _lam_outline_inside(errs: Array[String], label: String, outline: PackedVector2Array, tex: Texture2D) -> void:
	if tex == null:
		return
	var size := Vector2(tex.get_size())
	for p in outline:
		if p.x < 0.0 or p.y < 0.0 or p.x > size.x or p.y > size.y:
			errs.append("%s: 윤곽선의 점 %s가 그림 %s 밖" % [label, p, size])
			return


func _lam_check_body(errs: Array[String], art: OpponentArt, bartolo_art: OpponentArt) -> void:
	if art.neck.y < LAM_MIN_NECK_Y or art.neck.y > LAM_MAX_NECK_Y:
		errs.append("neck.y %.1f (기대 %.0f~%.0f)" % [art.neck.y, LAM_MIN_NECK_Y, LAM_MAX_NECK_Y])
	if art.legs == null or art.legs.texture == null or art.torso == null or art.torso.texture == null or art.hat == null or art.head == null:
		errs.append("다리·몸통·모자·머리 그림 가운데 빈 것이 있다")
		return
	var hat_top: float = _f._hat_top(art)
	var hat_limit: float = minf(_f._hat_top(bartolo_art), LAM_MAX_HAT_TOP)
	var foot: float = _f._foot_tip(art)
	var joint_y: float = art.legs.joint.y * art.legs.units_per_px.y
	var legs_width: float = float(art.legs.texture.get_width()) * art.legs.units_per_px.x
	var torso_width: float = _f._torso_width(art)
	var torso_left: float = art.torso.joint.x * art.torso.units_per_px.x
	var asym: float = torso_width - 2.0 * torso_left
	var torso_bottom: float = (float(art.torso.texture.get_height()) - art.torso.joint.y) * art.torso.units_per_px.y
	if hat_top > hat_limit + 0.01:
		errs.append("모자 쓴 꼭대기 %.2f (바르톨로의 값 %.2f와 %.0f 이하여야 한다)" % [hat_top, _f._hat_top(bartolo_art), LAM_MAX_HAT_TOP])
	for head_part: PartArt in [art.head, art.head_oops, art.head_dizzy]:
		if head_part == null:
			errs.append("머리 셋 가운데 빈 것이 있다")
			continue
		var top: float = _f._bare_top(art, head_part)
		var mid: float = top - head_part.joint.y * head_part.units_per_px.y / 2.0
		if top < LAM_MIN_BARE_TOP - 0.01 or top > LAM_MAX_BARE_TOP + 0.01:
			errs.append("모자 없는 꼭대기 %.2f (기대 %.0f~%.0f)" % [top, LAM_MIN_BARE_TOP, LAM_MAX_BARE_TOP])
		if mid < LAM_MIN_HEAD_MID - 0.01:
			errs.append("머리 가운데의 자 %.2f (%.0f 이상이어야 한다)" % [mid, LAM_MIN_HEAD_MID])
	if foot < LAM_MIN_FOOT - 0.01 or foot > LAM_MAX_FOOT + 0.01:
		errs.append("발끝 %.2f (기대 %.0f~%.0f)" % [foot, LAM_MIN_FOOT, LAM_MAX_FOOT])
	# ④ 다리 관절 · 몸통 상자 · 가는 정강이(문턱은 상자 식의 값 — 칠이 아니다).
	if joint_y < LAM_MIN_LEGS_JOINT_Y:
		errs.append("다리 관절의 높이 %.2f (%.0f 이상이어야 윗선이 옷자락 뒤에 숨는다)" % [joint_y, LAM_MIN_LEGS_JOINT_Y])
	if torso_width < LAM_TORSO_WIDTH_MIN - 0.01:
		errs.append("몸통 상자의 폭 %.2f (%.1f 이상이어야 한다 — 자락까지 든 상자)" % [torso_width, LAM_TORSO_WIDTH_MIN])
	if absf(asym) > LAM_TORSO_ASYM_MAX:
		errs.append("몸통 상자의 반폭 차 %.2f (|값| %.0f 이하여야 한다 — 망토 없음)" % [asym, LAM_TORSO_ASYM_MAX])
	if torso_bottom > LAM_TORSO_BOTTOM_MAX + 0.01:
		errs.append("몸통 상자의 아래 변 %.2f (%.1f 이하여야 한다)" % [torso_bottom, LAM_TORSO_BOTTOM_MAX])
	if legs_width > LAM_LEGS_WIDTH_MAX + 0.01:
		errs.append("다리 그림의 폭 %.2f (%.1f 이하여야 한다 — 가는 정강이)" % [legs_width, LAM_LEGS_WIDTH_MAX])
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
		print("INFO T802: %s 키 %.1f" % [file.get_basename(), height])
		if is_equal_approx(opp.art.idle_breath_period, LAM_BREATH_PERIOD):
			print("INFO T802: %s의 숨 주기도 %.2f" % [file.get_basename(), LAM_BREATH_PERIOD])
	print("INFO T802: 람베르토 키 %.1f (작은 사람 %d · 큰 사람 %d) · 모자 쓴 꼭대기 %.1f · 발끝 %.1f · 다리 관절 %.1f · 다리 폭 %.1f · 몸통 폭 %.1f · 반폭 차 %.1f · 몸통 아래 %.1f" % [mine, smaller, larger, hat_top, foot, joint_y, legs_width, torso_width, asym, torso_bottom])
	if mine < LAM_MIN_HEIGHT - 0.01 or mine > LAM_MAX_HEIGHT + 0.01:
		errs.append("키 %.2f (기대 %.1f~%.1f)" % [mine, LAM_MIN_HEIGHT, LAM_MAX_HEIGHT])
	if smaller < LAM_MIN_SMALLER:
		errs.append("키 %.2f보다 작은 사람 %d명 (%d명 이상이어야 한다)" % [mine, smaller, LAM_MIN_SMALLER])
	if larger < LAM_MIN_LARGER:
		errs.append("키 %.2f보다 큰 사람 %d명 (%d명 이상이어야 한다)" % [mine, larger, LAM_MIN_LARGER])


## G 칸: 숨의 주기만 제 값이고 배율은 기본, 맞은 머리 · 맞은 팔 그림은 비워 둔다(상태 그림 그대로).
func _lam_check_g(errs: Array[String], art: OpponentArt) -> void:
	if not is_equal_approx(art.idle_breath_period, LAM_BREATH_PERIOD):
		errs.append("idle_breath_period %.2f (기대 %.2f)" % [art.idle_breath_period, LAM_BREATH_PERIOD])
	if not is_equal_approx(art.idle_breath_scale, 1.0):
		errs.append("idle_breath_scale %.2f (기대 1)" % art.idle_breath_scale)
	if art.head_hit != null:
		errs.append("head_hit이 비어 있지 않다")
	if art.arm_knocked != null:
		errs.append("arm_knocked가 비어 있지 않다")
