extends RefCounted
## T468 · T469: 열여덟째 상대 빈첸차(계획 114, 결정 2999~3010). 데이터의 틀 · 뱃전 밀기의 꼴.
## T803: 빈첸차의 그림 데이터(계획 114b). 몸은 제 몸이다(114b). 로드한 자원은 고치지 않는다(사본만).
## 봇 단계 · 연습 화면 장은 이 파일 밖이다(C2).

const Fourth := preload("res://tests/fourth_opponent_tests.gd")
const Style := preload("res://tests/style_tests.gd")
const Tenth := preload("res://tests/tenth_opponent_tests.gd")
const Thirteenth := preload("res://tests/thirteenth_opponent_tests.gd")
const Borrowed := preload("res://tests/borrowed_hands.gd")
const HabitT := preload("res://tests/habit_tests.gd")
const Stage6 := preload("res://tests/stage6_tests.gd")
const Sixteenth := preload("res://tests/sixteenth_opponent_tests.gd")
const Bot := preload("res://tests/duel_bots.gd")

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
const MARZIA_ART_PATH := "res://data/opponents/marzia_art.tres"
const VINCENZA_ART_PATH := "res://data/opponents/vincenza_art.tres"
const WEAPON_PATH := "res://data/weapons/rapier.tres"
const RULES_PATH := "res://data/duel_rules.tres"
const STYLE_NAME := "뱃전 밀기"
## 고유 색(결정 2999): 해초빛.
const SIG_COLOR := Color(0.15, 0.45, 0.0, 1.0)
## 큰 베기의 색(밀어내기가 이 색이면 큰 공격과 섞인다).
const BIG_CUT_COLOR := Color(1, 0.5, 0.1)
## 버릇 반응의 색: 기본 베기의 주황.
const HABIT_COLOR := Color(1.0, 0.75, 0.2, 1.0)
const FROM_DAYS: Array[int] = [164, 178, 192, 206]
## 단마다의 공격 이름(결정 3002 · 3003). 순서는 상관없다. 찌르고 베기는 어느 단에도 없다.
const TIER_NAMES := [
	["찌르기", "왼쪽 베기", "오른쪽 베기", "큰 베기", "뱃전 밀기"],
	["찌르기", "왼쪽 베기", "오른쪽 베기", "큰 베기", "뱃전 밀기"],
	["찌르기", "왼쪽 베기", "오른쪽 베기", "큰 베기", "뱃전 밀기", "겹찌르기"],
	["찌르기", "왼쪽 베기", "오른쪽 베기", "큰 베기", "뱃전 밀기", "겹찌르기"],
	["찌르기", "왼쪽 베기", "오른쪽 베기", "큰 베기", "뱃전 밀기", "겹찌르기"],
]
## 1단 고유 길의 줄(style_tests.gd `_row`의 꼴 — 3001 표의 v1_root · v_r2 · v_sc · v_s0). 사다리가 값을 바꾸면 이 줄도 바꾼다.
const FIRST_ROWS := [
	"뱃전 밀기 d1 t1.30 r1.60 b0 h[1]",
	"뱃전 밀기 d1 t1.30 r1.60 b0 h[2]",
	"뱃전 밀기 d1 t1.30 r1.00 b0 h[2]",
	"뱃전 밀기 d0 t1.30 r1.00 b0 h[1]",
]
## 단마다의 길(`_shape`의 꼴: 들이받기 R · 밀어내기 S, 타격마다 방향 · 높이, 끝 빈틈). 3001 표.
const WANT_SHAPES := [
	["R d1 h[1] r1.60", "R d1 h[2] r1.60", "S d1 h[2] r1.00", "S d0 h[1] r1.00"],
	["R d1 h[1] r1.60", "R d1 h[2] r1.60", "S d1 h[2] r1.00", "S d0 h[1] r1.00", "S d2 h[1] r1.00", "R d1 h[1] > d0 h[1] r1.20", "R d1 h[2] > d2 h[1] r1.20"],
	["R d1 h[1] r1.60", "R d1 h[2] r1.60", "S d1 h[2] r1.00", "S d0 h[1] r1.00", "S d2 h[1] r1.00", "R d1 h[1] > d0 h[1] r1.20", "R d1 h[2] > d2 h[1] r1.20"],
	["R d1 h[1] r1.60", "R d1 h[2] r1.60", "S d1 h[1, 2] r1.00", "S d0 h[1, 2] r1.00", "S d2 h[1, 2] r1.00", "R d1 h[1] > d0 h[1, 2] r1.20", "R d1 h[2] > d2 h[1, 2] r1.20"],
	["R d1 h[1] r1.60", "R d1 h[2] r1.60", "S d1 h[1, 2] r1.00", "S d0 h[1, 2] r1.00", "S d2 h[1, 2] r1.00", "R d1 h[1] > d0 h[1, 2] > d2 h[1] r1.20", "R d1 h[2] > d2 h[1, 2] > d0 h[1] r1.20"],
]
## 고유 색의 문턱 — tests/style_tests.gd t114_style_colors 덩어리 안에만 있어 같은 값으로 옮겼다(seventeenth_opponent_tests.gd와 같다).
const MIN_STATE_DIST := 0.35
const MIN_HUE_GAP := 0.06
const MIN_OWN_DIST := 0.25
## 결정 3001: 예비 · 걸음의 예비 · 들이받기 단발 / 사슬의 빈틈 · 밀어내기의 빈틈 · 뿌리의 무게 · 밀착의 예비 배율. 단마다 길의 수 · R의 수.
const LANE_TELL := 1.3
const STEP_TELL := 0.7
const DIVE_SINGLE_RECOVERY := 1.6
const DIVE_CHAIN_RECOVERY := 1.2
const SHOVE_RECOVERY := 1.0
const ROOT_WEIGHT := 3.0
const CLOSE_MULT := 0.8
const WANT_LANES: Array[int] = [4, 7, 7, 7, 7]
const WANT_DIVES: Array[int] = [2, 4, 4, 4, 4]
const SHOVE_HINT := "민다 — 붙었으면 한 칸 빠져라"
## style_tests.gd `_check_habit`의 문턱(여유 · 회수 하한)을 같은 값으로.
const REACTION_FLOOR := 0.5
const MIN_GAP := 0.55
## 결정 3004: 버릇 "닻 내리기".
const HABIT_NAME := "닻 내리기"
const HABIT_HINT := "내리찍는다"
const HABIT_DESCRIPTION := "붙어서 세 번 버티면 왼 위에서 크게 내리찍는다 — 쥔 막기를 뗐다 다시 올려라"
const HABIT_TELL := 1.3
const HABIT_RECOVERY := 1.2
const HABIT_COUNT := 3
const EPS := 1e-4
## 코어의 t가 1/60초 단위라 T164와 같은 폭.
const TIME_TOL := 0.04
const DELTA := 1.0 / 60.0
## T469 ②: 고유 예비 수 · 길마다의 바닥 · 시드 수 · 밀착 판의 시드 수와 예비 수 · 셈 판의 시드 수와 버릇 수. 1 · 4 · 5단.
const TELL_COUNT := 80
const TELL_FLOOR := 3
const TELL_SEEDS := 12
const CLOSE_SEEDS := 6
const CLOSE_TELLS := 30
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
## 예비 시작의 높이 확인(`_check_tell_heights`)은 열여섯째의 것을 그대로 쓴다.
var _x: Sixteenth = Sixteenth.new()
var _tells := 0
var _habits := 0


func list(tree: SceneTree) -> Array:
	_tree = tree
	return [
		{"id": "T468", "name": "열여덟째 상대: 이름 · 갈래 · 제 몸 · 판정 값이 바르톨로와 같다 · 단 다섯 · 큰 베기는 가방 한 장 · 버릇 하나 · T113 · T114", "fn": t468_eighteenth_opponent},
		{"id": "T469", "name": "뱃전 밀기의 꼴: 예비 1.3 · 걸음 0.7 · 들이받기는 가운데에서 · 밀어내기는 단발 · 단마다의 길 · 예비 시작에 다 보임 · 막은 들이받기는 밀착으로 · 밀착의 밀어내기는 밀어내고 틈 0 · 한 칸 빠져 받으면 열림 · 밀착의 들이받기에 빠지면 맞음 · 붙어 셋이면 닻 내리기 · 쥐면 버팀", "fn": t469_anchor_shove},
		{"id": "T803", "name": "빈첸차의 그림 데이터: 제 몸 · 애셋 크기 · 팔 그림 열쇠 · 칼끝 · 윤곽선 · 몸의 식 · 넓은 디딤 · 숨 칸 · 날밑", "fn": t803_vincenza_art},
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


# ================================================================ T468 데이터

func t468_eighteenth_opponent() -> String:
	var errs: Array[String] = []
	var bartolo := _load_opponent(BARTOLO_PATH)
	var vin := _load_opponent(VINCENZA_PATH)
	if vin == null or bartolo == null:
		return "opponent_18.tres나 opponent_01.tres가 로드되지 않는다"
	# ① 이름 · 갈래 · 제 몸(114b).
	if vin.display_name != "빈첸차" or vin.style_name != STYLE_NAME:
		errs.append("이름 '%s' · 갈래 '%s'" % [vin.display_name, vin.style_name])
	if vin.art == null or vin.art.resource_path != VINCENZA_ART_PATH or vin.art.resource_path == MARZIA_ART_PATH:
		errs.append("몸이 vincenza_art.tres가 아니거나 마르치아의 몸이다 (%s)" % ("없음" if vin.art == null else vin.art.resource_path))
	if Stage6.ART_PENDING.has("opponent_18.tres"):
		errs.append("stage6_tests.gd ART_PENDING에 opponent_18.tres가 남아 있다(제 몸이다 — 114b)")
	# ② 단 다섯 · 날.
	if vin.tier_count() != 5 or vin.tiers.size() != FROM_DAYS.size():
		errs.append("단 %d개 (기대 5)" % vin.tier_count())
	else:
		for i in FROM_DAYS.size():
			if vin.tiers[i].from_day != FROM_DAYS[i]:
				errs.append("%d단의 날 %d (기대 %d)" % [i + 2, vin.tiers[i].from_day, FROM_DAYS[i]])
	var day_tiers := [vin.tier_for_day(163), vin.tier_for_day(164), vin.tier_for_day(177), vin.tier_for_day(178), vin.tier_for_day(191), vin.tier_for_day(192), vin.tier_for_day(205), vin.tier_for_day(206), vin.tier_for_day(500)]
	if day_tiers != [0, 1, 1, 2, 2, 3, 3, 4, 4]:
		errs.append("날이 단을 못 고른다 (163 · 164 · 177 · 178 · 191 · 192 · 205 · 206 · 500 → %s)" % str(day_tiers))
	if vin.style_label(1) != "빈첸차 · 뱃전 밀기" or vin.style_label(164) != "빈첸차 · 뱃전 밀기 2단" or vin.style_label(500) != "빈첸차 · 뱃전 밀기 5단":
		errs.append("style_label '%s' · '%s' · '%s'" % [vin.style_label(1), vin.style_label(164), vin.style_label(500)])
	# ③ 단마다의 공격 이름.
	var lists := _s._tier_lists(vin)
	if lists.size() != TIER_NAMES.size():
		errs.append("단의 목록 %d개 (기대 %d)" % [lists.size(), TIER_NAMES.size()])
	else:
		for i in lists.size():
			var got := _names_of(lists[i])
			var want := _sorted(TIER_NAMES[i])
			if str(got) != str(want):
				errs.append("%d단의 공격 %s (기대 %s)" % [i + 1, str(got), str(want)])
	for atk in Borrowed.tier_attacks(vin):
		if atk.attack_name == "찌르고 베기":
			errs.append("찌르고 베기를 쓴다(어느 단에도 없다)")
			break
	# ④ 공격 · 단 · 버릇 · 그림 · 포즈를 뺀 판정 값이 바르톨로와 같다(T457 ④의 줄 그대로).
	_f._compare(bartolo, vin, "opponent", errs, Fourth.FREE_FIELDS + ["attacks", "habits"] + Fourth.SWORD_FIELDS)
	# ⑤ 기본 사본(단발 셋 · 큰 베기 · 겹찌르기).
	_th._check_base_copies(errs, bartolo, vin)
	# ⑥ 1단 고유 길의 줄.
	var rows := _s._first_tier_rows(vin)
	if rows != FIRST_ROWS:
		errs.append("1단 고유 길 %s (기대 %s)" % [str(rows), str(FIRST_ROWS)])
	# ⑦ 버릇 하나.
	_check_habit_shape(errs, vin)
	# ⑧ T113.
	_ten._limit_errors(errs, vin)
	# ⑨ T114.
	_color_errors(errs, vin)
	return _ok(errs)


## 버릇의 꼴: 붙어 있음 · 셈 3 · 맞아도 안 끊김 · 단발 왼 위 · 올려 막기 · 큰 공격 아님.
func _habit_errors(habit: HabitData) -> Array[String]:
	var out: Array[String] = []
	if habit.trigger != HabitData.Trigger.CLOSE_TELLS or habit.count != HABIT_COUNT or habit.reset_on_touched or habit.part != -1 or habit.response == null:
		out.append("버릇이 붙어 있음 · 셈 3 · reset_on_touched 거짓이 아니다 (트리거 %d · 셈 %d · 부위 %d · 맞음 끊김 %s)" % [habit.trigger, habit.count, habit.part, habit.reset_on_touched])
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
		out.append("버릇 반응의 예비 %.2f · 빈틈 %.2f · 걸음 %d개 (기대 1.3 · 1.2 · 걸음 없음)" % [react.tell_time, react.recovery_time, react.chain.size()])
	if not react.pose_color.is_equal_approx(HABIT_COLOR):
		out.append("버릇 반응의 색 %s (기대 기본 주황)" % str(react.pose_color))
	var cells: Array = _habit_t.route_cells(react)
	if str(cells) != "[[0, [0]]]":
		out.append("버릇 반응의 칸 줄 %s (기대 [[0, [0]]])" % str(cells))
	return out


func _check_habit_shape(errs: Array[String], vin: OpponentData) -> void:
	if vin.habits.size() != 1:
		errs.append("버릇 %d개 (기대 1)" % vin.habits.size())
		return
	var habit: HabitData = vin.habits[0]
	errs.append_array(_habit_errors(habit))
	if habit.response == null:
		return
	var cells: Array = _habit_t.route_cells(habit.response)
	for path in Borrowed.opponent_paths():
		if path == VINCENZA_PATH:
			continue
		var other := _load_opponent(path)
		for other_habit: HabitData in other.habits:
			if other_habit.response == null or other_habit.trigger != habit.trigger or other_habit.part != habit.part or other_habit.count != habit.count:
				continue
			if str(_habit_t.route_cells(other_habit.response)) == str(cells):
				errs.append("버릇이 %s의 버릇과 (트리거 · 부위 · 셈 · 칸 줄)이 모두 같다" % other.display_name)


## T114(style_tests.gd t114_style_colors)의 한 상대분: 고유 색 하나 = 해초빛, 기본 길 · 버릇은 기본 색 셋, 상태 색 · 초록 · 기본 색과의 거리, 색상 차, 열일곱 상대의 고유 색과의 거리.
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
		errs.append("%s: 고유 색 %s가 해초빛 %s가 아니다" % [label, str(mine), str(SIG_COLOR)])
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
	print("  INFO T468 기본 색과의 색상 차 %s: %s%s" % [label, " · ".join(PackedStringArray(base_gaps)), " (둘째 표지 필요)" if near_base else ""])
	print("  INFO T468 색상 차 %s(%s): %s" % [label, opp.style_name, " · ".join(PackedStringArray(gaps))])
	if near_base:
		errs.append("%s: 고유 색이 기본 색과 같은 줄기다(해초빛은 멀어야 한다)" % label)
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
	for path in others:
		var other_opp := _load_opponent(path)
		for atk: AttackData in other_opp.attacks:
			if atk.signature:
				var other_dist: float = _s._rgb_dist(mine, atk.pose_color)
				print("  INFO T468 고유 색 거리 %s: %.3f" % [other_opp.display_name, other_dist])
				if other_dist < MIN_OWN_DIST:
					errs.append("%s의 고유 색이 %s의 것과 %.3f (%.2f 이상)" % [label, other_opp.display_name, other_dist, MIN_OWN_DIST])
				break


# ================================================================ T469 뱃전 밀기의 꼴

func t469_anchor_shove() -> String:
	var errs: Array[String] = []
	var vin := _load_opponent(VINCENZA_PATH)
	var weapon := load(WEAPON_PATH) as WeaponData
	if vin == null or weapon == null:
		return "opponent_18.tres나 rapier.tres가 로드되지 않는다"
	# ① 데이터.
	var lists := _s._tier_lists(vin)
	if lists.size() != WANT_LANES.size():
		return "단의 목록 %d개 (기대 %d)" % [lists.size(), WANT_LANES.size()]
	for k in lists.size():
		for text in _tier_errors(lists[k], k, vin, weapon):
			_add(errs, "[① %d단] %s" % [k + 1, text])
	# ③ 어김 단언(사본).
	_check_bent(errs, vin, weapon, lists)
	# ② 코어로 잰다(1 · 4 · 5단).
	for k in MEASURE_TIERS:
		_measure_tier(errs, vin, k)
	return _ok(errs)


## 길의 모습: 들이받기 R · 밀어내기 S, 타격마다 방향 · 높이, 끝 빈틈(3001 표의 꼴).
func _shape(lane: AttackData) -> String:
	var text := "R" if lane.dive else ("S" if lane.shove else "?")
	var first := true
	for s: AttackData in _s._strike_list(lane):
		text += (" " if first else " > ") + "d%d h%s" % [int(s.direction), str(s.heights)]
		first = false
	return text + " r%.2f" % lane.recovery_time


## 한 단의 고유 공격: 하나이고 뿌리는 들이받기 · 무게 3, 길의 수 · R의 수 · 길의 모습이 표와 같고 길마다 꼴대로다.
func _tier_errors(attacks: Array, k: int, opp: OpponentData, weapon: WeaponData) -> Array[String]:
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
	if not root.dive:
		out.append("고유 뿌리가 들이받기(R)가 아니다")
	var lanes := _s._routes(root)
	if lanes.size() != WANT_LANES[k]:
		out.append("길 %d개 (기대 %d)" % [lanes.size(), WANT_LANES[k]])
	var dives := 0
	var shapes: Array[String] = []
	for lane: AttackData in lanes:
		if lane.dive:
			dives += 1
		shapes.append(_shape(lane))
		out.append_array(_lane_errors(lane, opp, weapon))
	if dives != WANT_DIVES[k]:
		out.append("들이받기 길 %d개 (기대 %d)" % [dives, WANT_DIVES[k]])
	shapes.sort()
	var want := _sorted(WANT_SHAPES[k])
	if str(shapes) != str(want):
		out.append("길의 모습 %s (기대 %s)" % [str(shapes), str(want)])
	return out


## 한 길(뿌리 · 변주)의 꼴. 들이받기(R)는 dive, 밀어내기(S)는 shove.
func _lane_errors(lane: AttackData, opp: OpponentData, weapon: WeaponData) -> Array[String]:
	var out: Array[String] = []
	var strikes := _s._strike_list(lane)
	var kind := "R" if lane.dive else ("S" if lane.shove else "?")
	var where := "%s 방향 %d · 높이 %s · 타격 %d개" % [kind, int(lane.direction), str(lane.heights), strikes.size()]
	if lane.attack_name != STYLE_NAME or not lane.signature:
		out.append("%s: 이름 '%s' · signature %s" % [where, lane.attack_name, lane.signature])
	if absf(lane.tell_time - LANE_TELL) > EPS:
		out.append("%s: 예비 %.2f (기대 %.2f)" % [where, lane.tell_time, LANE_TELL])
	if not lane.pose_color.is_equal_approx(SIG_COLOR):
		out.append("%s: 색 %s (기대 해초빛)" % [where, str(lane.pose_color)])
	if lane.dive == lane.shove:
		out.append("%s: 들이받기와 밀치기가 함께이거나 둘 다 아니다" % where)
	for s in strikes:
		if s.is_big or s.needs_raised_guard or s.sweep or s.feint or s.withdraw or s.meet_after > 0.0 or not s.cover_columns.is_empty() or s.mark_shape != &"":
			out.append("%s: 큰 공격 · 올려 막기 · 휩쓸기 · 헛손질 · 빠지기 · 맞받음 · 송곳 가림 · 고리의 꼴 가운데 하나가 있다" % where)
			break
	for i in range(1, strikes.size()):
		if strikes[i].dive or strikes[i].shove:
			out.append("%s: %d번째 걸음이 들이받기나 밀치기다" % [where, i + 1])
		if absf(strikes[i].tell_time - STEP_TELL) > EPS:
			out.append("%s: %d번째 걸음의 예비 %.2f (기대 %.2f)" % [where, i + 1, strikes[i].tell_time, STEP_TELL])
		if absf(strikes[i].recovery_time) > EPS:
			out.append("%s: %d번째 걸음의 빈틈 %.2f (기대 0)" % [where, i + 1, strikes[i].recovery_time])
	for s in strikes:
		if int(s.direction) == 2 and s.heights.has(0):
			out.append("%s: 오른 상단 (2,0)이 있다(1971)" % where)
			break
	if lane.dive:
		_dive_lane_errors(out, where, lane, strikes)
	elif lane.shove:
		_shove_lane_errors(out, where, lane, strikes, opp, weapon)
	return out


## R: 첫 타격은 늘 가운데 · 높이 하나, 걸음은 옆 줄, 빈틈 단발 1.6 · 사슬 1.2, 귀띔 없음, 예비 포즈는 몸을 감음(lean < 0), 물러설 여유.
func _dive_lane_errors(out: Array[String], where: String, lane: AttackData, strikes: Array[AttackData]) -> void:
	if int(lane.direction) != 1:
		out.append("%s: 첫 타격 방향 %d (기대 가운데 1)" % [where, int(lane.direction)])
	if lane.heights.size() != 1:
		out.append("%s: 첫 타격의 높이 목록이 하나가 아니다 (%s)" % [where, str(lane.heights)])
	for i in range(1, strikes.size()):
		if int(strikes[i].direction) == 1:
			out.append("%s: %d번째 걸음이 옆 줄이 아니다" % [where, i + 1])
	var want := DIVE_SINGLE_RECOVERY if strikes.size() == 1 else DIVE_CHAIN_RECOVERY
	if absf(lane.recovery_time - want) > EPS:
		out.append("%s: 들이받기 길의 빈틈 %.2f (기대 %.2f)" % [where, lane.recovery_time, want])
	if lane.tell_hint != "":
		out.append("%s: 들이받기 길에 귀띔이 있다 '%s'" % [where, lane.tell_hint])
	if lane.tell_pose == null or lane.tell_pose.lean_deg >= 0.0:
		out.append("%s: 들이받기의 예비 포즈가 몸을 감지 않는다(lean_deg < 0)" % where)


## S: 단발 · 사슬 없음, 빈틈 1.0, 귀띔, 예비 포즈는 어깨를 숙임(lean > 0), 밀착에서 한 칸 빠질 여유, 회수 하한, 큰 공격의 색이 아님.
func _shove_lane_errors(out: Array[String], where: String, lane: AttackData, strikes: Array[AttackData], opp: OpponentData, weapon: WeaponData) -> void:
	if strikes.size() != 1:
		out.append("%s: 밀어내기 길이 단발이 아니다(사슬 %d개)" % [where, lane.chain.size()])
	if absf(lane.recovery_time - SHOVE_RECOVERY) > EPS:
		out.append("%s: 밀어내기 길의 빈틈 %.2f (기대 %.2f)" % [where, lane.recovery_time, SHOVE_RECOVERY])
	if lane.tell_hint != SHOVE_HINT:
		out.append("%s: 밀어내기의 귀띔 '%s'" % [where, lane.tell_hint])
	if lane.tell_pose == null or lane.tell_pose.lean_deg <= 0.0:
		out.append("%s: 밀어내기의 예비 포즈가 어깨를 숙이지 않는다(lean_deg > 0)" % where)
	var spare := lane.tell_time * opp.close_tell_multiplier - weapon.step_time
	if spare < REACTION_FLOOR - EPS:
		out.append("%s: 밀착에서 한 칸 빠질 여유 %.2f초 (하한 %.1f)" % [where, spare, REACTION_FLOOR])
	if lane.recovery_time < MIN_GAP - EPS:
		out.append("%s: 밀어내기의 회수 %.2f (하한 %.2f)" % [where, lane.recovery_time, MIN_GAP])
	if lane.pose_color.is_equal_approx(BIG_CUT_COLOR):
		out.append("%s: 밀어내기의 색이 큰 공격의 색이다" % where)


## ③ 어김 단언: 로드한 길을 사본으로 비틀어 ①이 잡는지 본다.
func _check_bent(errs: Array[String], vin: OpponentData, weapon: WeaponData, lists: Array) -> void:
	var lanes2 := _s._routes(_find_root(lists[1]))
	var single: AttackData = lanes2[1]
	var shove_lane: AttackData = lanes2[2]
	var chain_lane: AttackData = lanes2[5]
	var right_lane: AttackData = lanes2[6]
	if single.chain.size() != 0 or not single.dive or shove_lane.chain.size() != 0 or not shove_lane.shove or chain_lane.chain.size() != 1 or not chain_lane.dive or right_lane.chain.size() != 1 or not right_lane.dive:
		errs.append("[③] 어김 단언의 바탕 길이 단발 R · S · 걸음 하나의 R 둘이 아니다")
		return
	# 걸음을 0.6으로 바꾼 사본.
	var slow := chain_lane.duplicate() as AttackData
	var slow_step := (chain_lane.chain[0] as AttackData).duplicate() as AttackData
	slow_step.tell_time = 0.6
	var slow_steps: Array[Resource] = [slow_step]
	slow.chain = slow_steps
	if not _has_text(_lane_errors(slow, vin, weapon), "걸음의 예비 0.60"):
		errs.append("[③] 걸음을 0.6으로 바꾼 사본을 ①이 못 잡는다")
	# 예비를 1.2로 줄인 사본.
	var short := single.duplicate() as AttackData
	short.tell_time = 1.2
	if not _has_text(_lane_errors(short, vin, weapon), "예비 1.20"):
		errs.append("[③] 예비를 1.2로 줄인 사본을 ①이 못 잡는다")
	# R의 첫 방향을 옆줄로 바꾼 사본.
	var side := single.duplicate() as AttackData
	side.direction = DuelTypes.Direction.LEFT
	if not _has_text(_lane_errors(side, vin, weapon), "첫 타격 방향"):
		errs.append("[③] R의 첫 방향을 0으로 바꾼 사본을 ①이 못 잡는다")
	# S에 사슬을 붙인 사본.
	var chained := shove_lane.duplicate() as AttackData
	var extra := (chain_lane.chain[0] as AttackData).duplicate() as AttackData
	var extra_steps: Array[Resource] = [extra]
	chained.chain = extra_steps
	if not _has_text(_lane_errors(chained, vin, weapon), "단발이 아니다"):
		errs.append("[③] S에 사슬을 붙인 사본을 ①이 못 잡는다")
	# S의 귀띔을 비운 사본.
	var mute := shove_lane.duplicate() as AttackData
	mute.tell_hint = ""
	if not _has_text(_lane_errors(mute, vin, weapon), "귀띔"):
		errs.append("[③] S의 tell_hint를 비운 사본을 ①이 못 잡는다")
	# (2,0)을 넣은 사본.
	var top := right_lane.duplicate() as AttackData
	var top_step := (right_lane.chain[0] as AttackData).duplicate() as AttackData
	var top_heights: Array[int] = [0]
	top_step.heights = top_heights
	var top_steps: Array[Resource] = [top_step]
	top.chain = top_steps
	if not _has_text(_lane_errors(top, vin, weapon), "(2,0)"):
		errs.append("[③] (2,0)을 넣은 사본을 ①이 못 잡는다")
	# R에 shove를 켠 사본.
	var both := single.duplicate() as AttackData
	both.shove = true
	if not _has_text(_lane_errors(both, vin, weapon), "함께"):
		errs.append("[③] R에 shove를 켠 사본을 ①이 못 잡는다")
	# 버릇의 needs_raised_guard를 끈 사본은 T468 ⑦의 검사 함수가 잡는다.
	var habit := (vin.habits[0] as HabitData).duplicate() as HabitData
	var react := habit.response.duplicate() as AttackData
	react.needs_raised_guard = false
	habit.response = react
	if not _has_text(_habit_errors(habit), "올려 막기가 아니다"):
		errs.append("[③] 버릇의 needs_raised_guard를 끈 사본을 T468 ⑦의 검사가 못 잡는다")


# ---------------------------------------------------------------- 봇 판

## 들이받기 길의 예비마다 막기를 풀고 한 칸 물러서는 손(나머지는 막는다).
func _flee_fn(atk: AttackData, _index: int) -> StringName:
	return &"retreat" if atk.dive else &"hold"


## 쥐고만 있는 막기(떼지 않는다 — 올려 막기에 버틴다).
func _keep_fn(_atk: AttackData, _index: int) -> StringName:
	return &"keep"


## 상대 사본 하나로 한 판을 돈다. mover가 참이면 상대가 대기일 때마다 들어가 밀착에 서고 막기를 다시 쥔다.
## stop_tells > 0이면 고유 예비가 그만큼, stop_habits > 0이면 버릇 반응의 예비가 그만큼 되었을 때 멈춘다.
const PATIENT_BIND := 0.2
const PATIENT_IDLE := 0.15
var _patient := false


func _run(opp: OpponentData, cfg: Dictionary, seed_value: int, mover: bool, stop_tells: int, stop_habits: int) -> DuelCore:
	var rng := RandomNumberGenerator.new()
	rng.seed = seed_value
	var weapon := load(WEAPON_PATH) as WeaponData
	var rules := load(RULES_PATH) as DuelRules
	var core := DuelCore.new()
	var none: Array[CommissionCondition] = []
	core.setup(rules, weapon, opp, rng, none, false)
	_tells = 0
	_habits = 0
	core.event.connect(_on_event)
	var bot := Bot.new(core, cfg)
	core.step(1)
	while not core.ended and core.time < rules.time_limit + 10.0:
		core.tick(DELTA)
		bot.update()
		if mover:
			_move_close(core)
		if stop_tells > 0 and _tells >= stop_tells:
			break
		if stop_habits > 0 and _habits >= stop_habits:
			break
	return core


func _on_event(ev: Dictionary) -> void:
	if ev["type"] != DuelRecord.TELL_START:
		return
	var atk := ev["attack"] as AttackData
	if atk == null:
		return
	if bool(ev["is_habit"]):
		_habits += 1
	elif atk.signature:
		_tells += 1


## 상대가 대기이고 교전이면 막기를 풀고 한 걸음 들어간다. 들어간 뒤 대기 중에는 막기를 다시 쥔다(쥔 막기가 예비보다 먼저여야 버틴다).
func _move_close(core: DuelCore) -> void:
	if core.brain.state != DuelTypes.OpponentState.IDLE:
		return
	if core.distance == DuelTypes.Distance.CLOSE:
		if core.player_state == DuelTypes.PlayerState.READY and not core.guard_held:
			core.set_guard(true)
		return
	if core.distance != DuelTypes.Distance.ENGAGE:
		return
	# 버티기는 예비보다 먼저 쥔 막기여야 서고(duel_core would_brace_now), 엉킴이 차 있으면 예비 중에 밀려난다 — 쥐는 판은 엉킴이 빠진 뒤 대기의 첫머리에만 들어간다.
	if _patient and (core.bind_gauge() > PATIENT_BIND or core.time - core.brain.state_start > PATIENT_IDLE):
		return
	if core.player_state == DuelTypes.PlayerState.GUARD:
		core.set_guard(false)
	core.step(1)


func _walking_at(walks: Array[Vector2], at: float) -> bool:
	for walk in walks:
		if walk.x <= at + 1e-6 and at < walk.y - 1e-6:
			return true
	return false


## 한 판의 기록을 예비 하나씩의 묶음으로 자른다: 예비 · 길 · 예비 시작의 간격 · 그 예비의 STRIKE들 · 예비와 첫 타격 사이에 SHOVE · DISTANCE가 없었나(clean)
## · 첫 타격이 걷는 중이었나(walk0) · 첫 타격 뒤 첫 DISTANCE(after). 간격은 기록의 DISTANCE를 따라 센다(이벤트는 틱 끝에 흘러 코어의 지금 값을 못 믿는다).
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
				cur = {"tell": ev, "lane": ev["attack"], "tell_dist": dist, "strikes": [], "clean": true, "walk0": false, "after": {}}
			DuelRecord.STEP_START:
				walks.append(Vector2(float(ev["t"]), float(ev["end_time"])))
			DuelRecord.SHOVE:
				walks.append(Vector2(float(ev["t"]), float(ev["end_time"])))
				if not cur.is_empty() and (cur["strikes"] as Array).is_empty():
					cur["clean"] = false
			DuelRecord.DISTANCE:
				dist = int(ev["distance"])
				if not cur.is_empty():
					if (cur["strikes"] as Array).is_empty():
						cur["clean"] = false
					elif (cur["after"] as Dictionary).is_empty():
						cur["after"] = ev
			DuelRecord.STRIKE:
				if not cur.is_empty():
					var strikes: Array = cur["strikes"]
					if strikes.is_empty():
						cur["walk0"] = _walking_at(walks, float(ev["t"]))
					strikes.append(ev)
	if not cur.is_empty():
		out.append(cur)
	return out


## 단 하나를 잰다: 쥐는 판 (가) (나) (사) · 밀착 판 (다) (라) · 셈 판 (마) (바). (자)는 단마다 한 번 이상 일어났는지.
func _measure_tier(errs: Array[String], vin: OpponentData, k: int) -> void:
	var label := "%d단" % (k + 1)
	var tiered := vin.at_tier(k)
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
	var st := {"beat": 0, "see": 0, "dive": 0, "shove": 0, "block": 0, "step": 0, "step_open": 0, "step_whiff": 0, "flee": 0, "habit": 0, "hold": 0, "keep": 0, "keep_seen": 0, "keep_blocked": 0}
	var flee_kinds: Dictionary = {}
	var counts := _hold_runs(errs, label, drill, lanes, st)
	_close_runs(errs, label, drill, st, "hold", flee_kinds)
	_close_runs(errs, label, drill, st, "step", flee_kinds)
	_close_runs(errs, label, drill, st, "flee", flee_kinds)
	var full := tiered.duplicate() as OpponentData
	full.opening_chance = 1.0
	full.idle_time_min = 1.0
	full.idle_time_max = 1.0
	_count_runs(errs, label, full, st)
	# (자) 단마다 (가)~(바)가 한 번 이상 일어났다. (바)는 1 · 5단.
	var need := [
		["beat", "(가) 고른 박(1.3 · 1.04 · 0.7)"],
		["dive", "(나) 교전에서 막힌 들이받기 뒤의 밀착 · 단발 빈틈 1.6"],
		["shove", "(다) 밀착의 밀어내기가 밀어내고 틈 0"],
		["step_open", "(다) 한 칸 빠져 받아 열린 틈 1.0"],
		["block", "(라) 밀착에서 막은 들이받기의 간격 그대로"],
		["flee", "(라) 밀착의 들이받기에 물러선 손"],
		["see", "(사) 예비 시작의 높이"],
		["habit", "(마) 붙어 셋 뒤의 닻 내리기"],
	]
	if k == 0 or k == 4:
		need.append(["hold", "(바) 다시 올린 손의 닻 내리기 막힘 · 빈틈 1.2"])
		need.append(["keep", "(바) 쥔 손의 닻 내리기 버티기 · 빈틈 0"])
	for row: Array in need:
		if int(st[row[0]]) < 1:
			errs.append("[② %s 자] %s가 한 번도 없다" % [label, row[1]])
	for i in lanes.size():
		if counts[i] < TELL_FLOOR:
			errs.append("[② %s 아] 길 %d(방향 %d · 높이 %s · 타격 %d개)가 %d번 (바닥 %d)" % [label, i, int(lanes[i].direction), str(lanes[i].heights), lanes[i].chain.size() + 1, counts[i], TELL_FLOOR])
	print("  INFO T469 %s 박 %d · 높이 확인 %d · 막은 들이받기→밀착 %d · 밀착 밀어내기 %d · 빠져 받음 %d(열림 %d · 헛침 거름 %d) · 밀착 들이받기 막음 %d · 물러섬 %d(결과 %s) · 닻 내리기 %d · 다시 올림 %d · 버팀 %d(쥔 판 닻 내리기 %d · 막힘 %d)" % [label, st["beat"], st["see"], st["dive"], st["shove"], st["step"], st["step_open"], st["step_whiff"], st["block"], st["flee"], str(flee_kinds), st["habit"], st["hold"], st["keep"], st["keep_seen"], st["keep_blocked"]])
	print("  INFO T469 %s 길별 예비 수 %s" % [label, str(counts)])


## 쥐는 봇(반격 없음, 교전까지만 들어감): (가) 고른 박 · (나) 막은 들이받기는 밀착으로 · (사) 예비 시작에 다 보임 · (아) 길별 수. 길별 수를 돌려준다.
func _hold_runs(errs: Array[String], label: String, opp: OpponentData, lanes: Array[AttackData], st: Dictionary) -> Array[int]:
	var counts: Array[int] = []
	for i in lanes.size():
		counts.append(0)
	var cfg: Dictionary = {"want_distance": DuelTypes.Distance.ENGAGE}
	var seen := 0
	for seed_value in range(1, TELL_SEEDS + 1):
		if seen >= TELL_COUNT:
			break
		var core := _run(opp, cfg, seed_value, false, TELL_COUNT - seen + 1, 0)
		for ep: Dictionary in _episodes(core):
			var lane := ep["lane"] as AttackData
			if seen < TELL_COUNT:
				var index := lanes.find(lane)
				if index < 0:
					_add(errs, "[② %s 아] 뽑힌 길이 이 단의 길 목록에 없다 (방향 %d · 높이 %s)" % [label, int(lane.direction), str(lane.heights)])
				else:
					counts[index] += 1
					seen += 1
			_x._check_tell_heights(errs, label, ep, lane, st)
			_check_beat(errs, label, ep, lane, st)
			_check_dive(errs, label, ep, lane, st)
	if seen < TELL_COUNT:
		errs.append("[② %s] 고유 예비가 %d번뿐이다 (기대 %d)" % [label, seen, TELL_COUNT])
	return counts


## (가): 끝까지 간 판(마지막 STRIKE가 길의 끝)에서 모두 막히고 예비 시작부터 첫 타격까지 간격이 안 바뀐 것만 견준다 — 첫 박은 교전 1.3 · 밀착 1.04, 그 뒤 STRIKE마다 0.7, 걸음의 회수 0.
func _check_beat(errs: Array[String], label: String, ep: Dictionary, lane: AttackData, st: Dictionary) -> void:
	var strikes: Array = ep["strikes"]
	if strikes.is_empty() or not bool(ep["clean"]):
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


## (나): 교전에서 시작한 들이받기를 막으면 그 STRIKE와 같은 시각에 간격 이벤트 dive(교전 → 밀착)가 서고, 단발이면 빈틈 1.6(안 열림 · 다리 덤 · 버티기는 뺀다).
func _check_dive(errs: Array[String], label: String, ep: Dictionary, lane: AttackData, st: Dictionary) -> void:
	var strikes: Array = ep["strikes"]
	if not lane.dive or strikes.is_empty() or int(ep["tell_dist"]) != DuelTypes.Distance.ENGAGE or not bool(ep["clean"]) or bool(ep["walk0"]):
		return
	var first: Dictionary = strikes[0]
	if int(first["result"]) != DuelTypes.StrikeResult.BLOCKED:
		return
	var tell_t := float((ep["tell"] as Dictionary)["t"])
	var after: Dictionary = ep["after"]
	if after.is_empty() or str(after["by"]) != "dive" or int(after["distance"]) != DuelTypes.Distance.CLOSE or absf(float(after["t"]) - float(first["t"])) > 1e-6:
		_add(errs, "[② %s 나] t %.2f 교전에서 막힌 들이받기 뒤에 같은 시각의 간격 이벤트 dive(밀착)가 없다 (%s)" % [label, tell_t, str(after)])
		return
	if strikes.size() == 1 and not first.has("leg_bonus") and not bool(first["closed"]) and not bool(first["braced"]):
		if absf(float(first["recovery"]) - DIVE_SINGLE_RECOVERY) > TIME_TOL:
			_add(errs, "[② %s 나] t %.2f 막힌 단발 들이받기의 회수 %.2f (기대 %.2f)" % [label, tell_t, float(first["recovery"]), DIVE_SINGLE_RECOVERY])
			return
	st["dive"] += 1


## 밀착 판: 대기마다 들어가 밀착에 서는 손. mode "hold"(쥐고 막음 — (다) 밀어내기 · (라) 막은 들이받기) · "step"(밀착의 밀어내기 예비에 한 칸 빠짐 — (다)) · "flee"(들이받기 예비에 물러남 — (라)).
func _close_runs(errs: Array[String], label: String, opp: OpponentData, st: Dictionary, mode: String, flee_kinds: Dictionary) -> void:
	var cfg: Dictionary = {}
	if mode == "step":
		cfg["shove_step"] = true
	elif mode == "flee":
		cfg["guard_fn"] = _flee_fn
	for seed_value in range(1, CLOSE_SEEDS + 1):
		if mode == "hold" and int(st["shove"]) >= 2 and int(st["block"]) >= 2:
			break
		if mode == "step" and int(st["step_open"]) >= 2:
			break
		if mode == "flee" and int(st["flee"]) >= 2:
			break
		var core := _run(opp, cfg, seed_value, true, CLOSE_TELLS, 0)
		for ep: Dictionary in _episodes(core):
			var lane := ep["lane"] as AttackData
			if mode == "hold":
				_check_close_hold(errs, label, ep, lane, st)
			elif mode == "step":
				_check_stepped(errs, label, ep, lane, st)
			else:
				_check_flee(errs, label, ep, lane, st, flee_kinds)


## (다) 밀착의 밀어내기는 막힘 · shove · 회수 0이고 뒤의 간격 이벤트가 shove(교전). (라) 밀착에서 막은 들이받기는 간격이 그대로(dive 이벤트가 없다).
## 예비와 첫 타격 사이에 간격이 바뀐 판(엉킴이 먼저 민 판) · 걷는 중의 판은 센 수에서 뺀다.
func _check_close_hold(errs: Array[String], label: String, ep: Dictionary, lane: AttackData, st: Dictionary) -> void:
	var strikes: Array = ep["strikes"]
	if strikes.is_empty() or int(ep["tell_dist"]) != DuelTypes.Distance.CLOSE or not bool(ep["clean"]) or bool(ep["walk0"]):
		return
	var first: Dictionary = strikes[0]
	var result := int(first["result"])
	var tell_t := float((ep["tell"] as Dictionary)["t"])
	var after: Dictionary = ep["after"]
	if lane.shove:
		if after.is_empty():
			return
		if not bool(first.get("shove", false)) or (result != DuelTypes.StrikeResult.BLOCKED and result != DuelTypes.StrikeResult.PARRIED) or absf(float(first["recovery"])) > EPS:
			_add(errs, "[② %s 다] t %.2f 밀착의 밀어내기 타격이 막힘 · shove · 회수 0이 아니다 (%s)" % [label, tell_t, str({"result": result, "shove": first.get("shove"), "recovery": first["recovery"]})])
		elif str(after["by"]) != "shove" or int(after["distance"]) != DuelTypes.Distance.ENGAGE:
			_add(errs, "[② %s 다] t %.2f 밀어낸 뒤의 DISTANCE가 shove · 교전이 아니다 (%s)" % [label, tell_t, str(after)])
		else:
			st["shove"] += 1
	elif lane.dive and (result == DuelTypes.StrikeResult.BLOCKED or result == DuelTypes.StrikeResult.PARRIED):
		if not after.is_empty() and str(after["by"]) == "dive":
			_add(errs, "[② %s 라] t %.2f 밀착에서 막은 들이받기 뒤에 간격 이벤트 dive가 섰다 (%s)" % [label, tell_t, str(after)])
		else:
			st["block"] += 1


## (다) 밀착에서 시작한 밀어내기에 한 칸 빠져 받았다: shove 열쇠가 없고 막힘 · 패리, 안 열린 막기가 아니면 회수가 1.0(패리면 덤을 더한 값). 다리 덤이 붙은 타격은 회수 견줌에서 뺀다.
func _check_stepped(errs: Array[String], label: String, ep: Dictionary, lane: AttackData, st: Dictionary) -> void:
	var strikes: Array = ep["strikes"]
	if not lane.shove or strikes.is_empty() or int(ep["tell_dist"]) != DuelTypes.Distance.CLOSE:
		return
	var strike: Dictionary = strikes[0]
	var result := int(strike["result"])
	var recovery := float(strike["recovery"])
	var tell_t := float((ep["tell"] as Dictionary)["t"])
	# 빠지는 걸음이 손 밖까지 가 헛친 표본은 봇의 걸음 탓이라 세고 뺀다(T438과 같다).
	if result == DuelTypes.StrikeResult.WHIFF and not strike.has("shove"):
		st["step_whiff"] += 1
		return
	if strike.has("shove") or (result != DuelTypes.StrikeResult.BLOCKED and result != DuelTypes.StrikeResult.PARRIED):
		_add(errs, "[② %s 다] t %.2f 한 칸 빠졌는데 타격이 shove 없는 막힘이 아니다 (%s)" % [label, tell_t, str({"result": result, "shove": strike.get("shove"), "recovery": recovery})])
		return
	st["step"] += 1
	if strike.has("leg_bonus") or bool(strike["closed"]):
		return
	var open_ok := absf(recovery - SHOVE_RECOVERY) <= TIME_TOL if result == DuelTypes.StrikeResult.BLOCKED else recovery >= SHOVE_RECOVERY - TIME_TOL
	if not open_ok:
		_add(errs, "[② %s 다] t %.2f 빠져 받은 타격의 회수 %.2f (기대 %.2f)" % [label, tell_t, recovery, SHOVE_RECOVERY])
		return
	st["step_open"] += 1


## (라) 밀착에서 시작한 들이받기에 물러서는 손은 막힘이 아니다(스침 또는 걸음 중의 결과 — 결과 종류를 INFO에 적는다).
func _check_flee(errs: Array[String], label: String, ep: Dictionary, lane: AttackData, st: Dictionary, flee_kinds: Dictionary) -> void:
	var strikes: Array = ep["strikes"]
	if not lane.dive or strikes.is_empty() or int(ep["tell_dist"]) != DuelTypes.Distance.CLOSE:
		return
	var result := int((strikes[0] as Dictionary)["result"])
	var tell_t := float((ep["tell"] as Dictionary)["t"])
	if result == DuelTypes.StrikeResult.BLOCKED or result == DuelTypes.StrikeResult.PARRIED:
		_add(errs, "[② %s 라] t %.2f 밀착의 들이받기에 물러선 손이 막았다 (결과 %d)" % [label, tell_t, result])
		return
	flee_kinds[result] = int(flee_kinds.get(result, 0)) + 1
	st["flee"] += 1


## (마) (바) 셈 판: 사본(버릇 · 가방을 그대로 둔 것)을 밀착에 머무는 손으로 돌린다 — 다시 올리는 손(&"hold") · 쥐고만 있는 손(&"keep").
func _count_runs(errs: Array[String], label: String, full: OpponentData, st: Dictionary) -> void:
	for seed_value in range(1, COUNT_SEEDS + 1):
		if int(st["habit"]) >= 2 and int(st["hold"]) >= 1:
			break
		_count_walk(errs, label, _run(full, {}, seed_value, true, 0, COUNT_HABITS), "hold", st)
	var keep_cfg: Dictionary = {"guard_fn": _keep_fn, "step_fn": _keep_fn}
	for seed_value in range(1, COUNT_SEEDS + 1):
		if int(st["keep"]) >= 1:
			break
		_patient = true
		var keep_core := _run(full, keep_cfg, seed_value, true, 0, COUNT_HABITS)
		_patient = false
		_count_walk(errs, label, keep_core, "keep", st)


## 기록을 차례로 따라 셈을 다시 센다(뇌 opponent_brain.gd 367~391): 밀착에서 시작한 TELL_START마다 +1(이번 것을 빼고 센다), "닻 내리기"의 TELL_START면 0.
## 교전에서 시작한 예비는 셈을 바꾸지 않는다(교전으로 밀려나도 셈은 0이 아니다). 셈이 3 이상일 때 밀착에서 시작한 다음 예비는 늘 "닻 내리기"이고,
## "닻 내리기" 앞의 셈은 늘 3 이상이다. hold 판에서만 센 수를 올린다(keep 판은 버티기만 본다).
func _count_walk(errs: Array[String], label: String, core: DuelCore, mode: String, st: Dictionary) -> void:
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
						_add(errs, "[② %s 마] t %.2f 셈 %d · 밀착 %s인데 닻 내리기가 나왔다" % [label, tell_t, count, str(is_close)])
					elif atk.attack_name != HABIT_NAME:
						_add(errs, "[② %s 마] t %.2f 셈이 찼는데 버릇 반응이 '%s'다" % [label, tell_t, atk.attack_name])
					elif mode == "hold":
						st["habit"] += 1
					count = 0
				elif is_close:
					if count >= HABIT_COUNT:
						_add(errs, "[② %s 마] t %.2f 셈 %d인데 밀착에서 시작한 다음 예비가 닻 내리기가 아니다 (%s)" % [label, tell_t, count, atk.attack_name])
					count += 1
			DuelRecord.STRIKE:
				if habit_tell:
					_check_habit_strike(errs, label, mode, ev, st)


## 닻 내리기의 STRIKE(막힘만): 다시 올린 손은 빈틈 1.2(안 열림 · 다리 덤 · 버티기는 뺀다), 쥐고만 있던 손은 버티기이고 빈틈 0.
func _check_habit_strike(errs: Array[String], label: String, mode: String, ev: Dictionary, st: Dictionary) -> void:
	if mode == "keep":
		st["keep_seen"] += 1
	if int(ev["result"]) != DuelTypes.StrikeResult.BLOCKED:
		return
	if mode == "keep":
		st["keep_blocked"] += 1
		if not bool(ev["braced"]):
			return
		if absf(float(ev["recovery"])) > TIME_TOL:
			_add(errs, "[② %s 바] t %.2f 쥐고 막은 닻 내리기의 회수 %.2f (기대 0)" % [label, float(ev["t"]), float(ev["recovery"])])
		else:
			st["keep"] += 1
		return
	if ev.has("leg_bonus") or bool(ev["closed"]) or bool(ev["braced"]):
		return
	if absf(float(ev["recovery"]) - HABIT_RECOVERY) > TIME_TOL:
		_add(errs, "[② %s 바] t %.2f 다시 올려 막은 닻 내리기의 회수 %.2f (기대 %.2f)" % [label, float(ev["t"]), float(ev["recovery"]), HABIT_RECOVERY])
	else:
		st["hold"] += 1


# ================================================================ T803 그림 데이터

const VIN_ART_DIR := "res://assets/art/opponents/vincenza/"
const VIN_ART_SIZES := {
	"head": Vector2i(254, 308), "head_oops": Vector2i(254, 308), "head_dizzy": Vector2i(254, 308), "hat": Vector2i(212, 78),
	"feather": Vector2i(160, 75), "torso": Vector2i(339, 365), "legs": Vector2i(492, 505), "arm": Vector2i(148, 407),
	"hand": Vector2i(102, 109), "sword": Vector2i(124, 432), "arm_up_sword": Vector2i(163, 444), "arm_up": Vector2i(149, 393),
	"arm_up_fist": Vector2i(144, 91), "arm_thrust": Vector2i(166, 196), "arm_thrust_fist": Vector2i(166, 132),
	"arm_thrust_sword": Vector2i(237, 117), "arm_thrust_blade": Vector2i(68, 51), "arm_aim": Vector2i(163, 328),
	"arm_aim_fist": Vector2i(163, 111), "arm_aim_sword": Vector2i(201, 57), "arm_aim_blade": Vector2i(99, 151),
}
const VIN_SWORD_AT := Vector2(0, 23)
const VIN_TIP_NEAR := 6.0
const VIN_GUARD_MIN_WIDTH := 100
const VIN_GUARD_REACH_MAX := 23.7
const VIN_MIN_NECK_Y := -212.0
const VIN_MAX_NECK_Y := -200.0
const VIN_MIN_BARE_TOP := 328.0
const VIN_MAX_BARE_TOP := 340.0
const VIN_MIN_HEAD_MID := 252.0
const VIN_MAX_HAT_TOP := 355.0
const VIN_MIN_FOOT := 212.0
const VIN_MAX_FOOT := 222.0
const VIN_MIN_HEIGHT := 550.5
const VIN_MAX_HEIGHT := 553.5
const VIN_MIN_SMALLER := 14
const VIN_MIN_LARGER := 2
const VIN_MIN_LEGS_JOINT_Y := 12.0
## 판 S2의 잰 상자 값에서 잡은 문턱: 몸통 폭 − 8, 몸통 아래 변 가장 낮은 칠 + 5, 다리 폭 − 8(넓은 디딤 — 람베르토의 "≤"와 반대 방향).
const VIN_TORSO_WIDTH_MIN := 202.2
const VIN_TORSO_BOTTOM_MAX := 6.43
const VIN_LEGS_WIDTH_MIN := 262.6
const VIN_TORSO_ASYM_MAX := 12.0
const VIN_BREATH_PERIOD := 3.975


func t803_vincenza_art() -> String:
	var errs: Array[String] = []
	var bartolo := _load_opponent(BARTOLO_PATH)
	var vin := _load_opponent(VINCENZA_PATH)
	var marzia_art := load(MARZIA_ART_PATH) as OpponentArt
	if vin == null or vin.art == null or bartolo == null or bartolo.art == null or marzia_art == null:
		return "opponent_18.tres나 그 그림이 없음"
	var art: OpponentArt = vin.art
	if art.resource_path != VINCENZA_ART_PATH:
		errs.append("그림 데이터 %s (기대 %s)" % [art.resource_path, VINCENZA_ART_PATH])
	if art == marzia_art or art.resource_path == MARZIA_ART_PATH:
		errs.append("마르치아의 그림을 빌려 쓴다")
	_vin_check_files(errs, art, marzia_art)
	_vin_check_arms(errs, art, marzia_art, vin)
	_vin_check_body(errs, art, bartolo.art)
	_vin_check_g(errs, art)
	return _ok(errs)


func _vin_check_files(errs: Array[String], art: OpponentArt, marzia_art: OpponentArt) -> void:
	for part_name: String in Fourth.ART_PARTS:
		var part := art.get(part_name) as PartArt
		if part == null or part.texture == null or not part.texture.resource_path.begins_with(VIN_ART_DIR):
			errs.append("그림 %s: 없거나 빈첸차의 폴더가 아님" % part_name)
		elif part.units_per_px.x <= 0.0 or part.units_per_px.y <= 0.0:
			errs.append("그림 %s: units_per_px %s" % [part_name, part.units_per_px])
	for file: String in VIN_ART_SIZES:
		var tex := load(VIN_ART_DIR + file + ".png") as Texture2D
		if tex == null or Vector2i(tex.get_size()) != VIN_ART_SIZES[file]:
			errs.append("%s.png의 크기 %s (기대 %s)" % [file, Vector2i(tex.get_size()) if tex != null else Vector2i.ZERO, VIN_ART_SIZES[file]])
	if art.arm_arts.size() != marzia_art.arm_arts.size():
		errs.append("따로 그린 팔 %d개 (마르치아 %d개)" % [art.arm_arts.size(), marzia_art.arm_arts.size()])


func _vin_check_arms(errs: Array[String], art: OpponentArt, marzia_art: OpponentArt, vin: OpponentData) -> void:
	_vin_check_tip(errs, "칼", art.sword)
	_vin_check_guard(errs, art.sword)
	if not art.sword_at.is_equal_approx(VIN_SWORD_AT):
		errs.append("sword_at %s (기대 %s — 판 S3에서 굳힌 값)" % [art.sword_at, VIN_SWORD_AT])
	for i in mini(art.arm_arts.size(), marzia_art.arm_arts.size()):
		var mine: ArmArt = art.arm_arts[i]
		var his: ArmArt = marzia_art.arm_arts[i]
		if mine.key != his.key or not is_equal_approx(mine.rotation_deg, his.rotation_deg) or mine.layers.size() != his.layers.size():
			errs.append("팔 %s: 키·회전·층 수가 마르치아(%s)와 다름" % [mine.key, his.key])
			continue
		for k in mine.layers.size():
			var layer: ArmLayer = mine.layers[k]
			if layer.part != his.layers[k].part or layer.texture == null or not layer.texture.resource_path.begins_with(VIN_ART_DIR):
				errs.append("팔 %s 층 %d: part·그림이 어긋남" % [mine.key, k])
			elif (layer.part == 4) != (layer.outline.size() >= 6):
				errs.append("팔 %s 층 %d: 주먹의 윤곽선이 없거나 주먹이 아닌데 있음" % [mine.key, k])
			else:
				_vin_outline_inside(errs, "팔 %s 층 %d" % [mine.key, k], layer.outline, layer.texture)
		# 칼끝이 있는 층: 들어올린 팔은 칼 층(첫째), 찌르기 · 조준은 날 층(끝)이다.
		var tip_layer: ArmLayer = mine.layers[0] if mine.key == &"armUp" else mine.layers[mine.layers.size() - 1]
		_vin_check_tip(errs, "팔 %s" % mine.key, tip_layer, mine.key == &"armAim")
	if art.hand == null or art.hand.outline.size() < 6:
		errs.append("손의 윤곽선이 없음")
	else:
		_vin_outline_inside(errs, "손", art.hand.outline, art.hand.texture)
	var have: Array[StringName] = [&"Arm"]
	for arm_art in art.arm_arts:
		have.append(arm_art.key)
	var poses: Array[PoseData] = [vin.idle_pose, vin.stagger_pose, vin.complacent_pose]
	var all_attacks: Array[AttackData] = []
	_vin_gather(vin.attacks, all_attacks)
	for tier in vin.tiers:
		_vin_gather(tier.attacks, all_attacks)
	for habit in vin.habits:
		if habit.response != null:
			_vin_gather([habit.response], all_attacks)
	for atk in all_attacks:
		poses.append(atk.tell_pose)
		poses.append(atk.strike_pose)
	for pose in poses:
		if pose != null and not have.has(pose.arm_art):
			errs.append("포즈의 팔 그림 열쇠 %s가 그녀의 그림에 없음" % pose.arm_art)


## 날밑이 주먹에서 뜨는 옛 자르기로 돌아가는 것을 잡는다(람베르토 T802와 같은 법).
func _vin_check_guard(errs: Array[String], part: PartArt) -> void:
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
		if opaque >= VIN_GUARD_MIN_WIDTH:
			g = y
	if g < 0:
		errs.append("칼 날밑: 관절 위에 폭 %d 이상의 행이 없다" % VIN_GUARD_MIN_WIDTH)
		return
	var reach: float = (part.joint.y - float(g)) * part.units_per_px.y
	if reach > VIN_GUARD_REACH_MAX:
		errs.append("칼 날밑이 주먹에서 뜸: 맨 아랫줄 g=%d · 관절까지 %.2f (최대 %.1f)" % [g, reach, VIN_GUARD_REACH_MAX])


## T221의 법: tip이 비지 않고, 불투명 화소이고, 가장 먼 불투명 화소의 TIP_NEAR 안이다(조준 팔은 무게중심에서 잰다 — 100b 8022 ②).
func _vin_check_tip(errs: Array[String], label: String, part: PartArt, from_centroid: bool = false) -> void:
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
	if part.tip.distance_to(far) > VIN_TIP_NEAR:
		errs.append("%s: tip %s이 가장 먼 화소 %s에서 %.1f화소" % [label, str(part.tip), str(far), part.tip.distance_to(far)])


func _vin_gather(list: Array, out: Array[AttackData]) -> void:
	for item in list:
		var atk := item as AttackData
		if atk == null:
			continue
		out.append(atk)
		_vin_gather(atk.chain, out)
		_vin_gather(atk.variants, out)


func _vin_outline_inside(errs: Array[String], label: String, outline: PackedVector2Array, tex: Texture2D) -> void:
	if tex == null:
		return
	var size := Vector2(tex.get_size())
	for p in outline:
		if p.x < 0.0 or p.y < 0.0 or p.x > size.x or p.y > size.y:
			errs.append("%s: 윤곽선의 점 %s가 그림 %s 밖" % [label, p, size])
			return


func _vin_check_body(errs: Array[String], art: OpponentArt, bartolo_art: OpponentArt) -> void:
	if art.neck.y < VIN_MIN_NECK_Y or art.neck.y > VIN_MAX_NECK_Y:
		errs.append("neck.y %.1f (기대 %.0f~%.0f)" % [art.neck.y, VIN_MIN_NECK_Y, VIN_MAX_NECK_Y])
	if art.legs == null or art.legs.texture == null or art.torso == null or art.torso.texture == null or art.hat == null or art.head == null:
		errs.append("다리·몸통·모자·머리 그림 가운데 빈 것이 있다")
		return
	var hat_top: float = _f._hat_top(art)
	var hat_limit: float = minf(_f._hat_top(bartolo_art), VIN_MAX_HAT_TOP)
	var foot: float = _f._foot_tip(art)
	var joint_y: float = art.legs.joint.y * art.legs.units_per_px.y
	var legs_width: float = float(art.legs.texture.get_width()) * art.legs.units_per_px.x
	var torso_width: float = _f._torso_width(art)
	var torso_left: float = art.torso.joint.x * art.torso.units_per_px.x
	var asym: float = torso_width - 2.0 * torso_left
	var torso_bottom: float = (float(art.torso.texture.get_height()) - art.torso.joint.y) * art.torso.units_per_px.y
	if hat_top > hat_limit + 0.01:
		errs.append("모자 쓴 꼭대기 %.2f (바르톨로의 값 %.2f와 %.0f 이하여야 한다)" % [hat_top, _f._hat_top(bartolo_art), VIN_MAX_HAT_TOP])
	for head_part: PartArt in [art.head, art.head_oops, art.head_dizzy]:
		if head_part == null:
			errs.append("머리 셋 가운데 빈 것이 있다")
			continue
		var top: float = _f._bare_top(art, head_part)
		var mid: float = top - head_part.joint.y * head_part.units_per_px.y / 2.0
		if top < VIN_MIN_BARE_TOP - 0.01 or top > VIN_MAX_BARE_TOP + 0.01:
			errs.append("모자 없는 꼭대기 %.2f (기대 %.0f~%.0f)" % [top, VIN_MIN_BARE_TOP, VIN_MAX_BARE_TOP])
		if mid < VIN_MIN_HEAD_MID - 0.01:
			errs.append("머리 가운데의 자 %.2f (%.0f 이상이어야 한다)" % [mid, VIN_MIN_HEAD_MID])
	if foot < VIN_MIN_FOOT - 0.01 or foot > VIN_MAX_FOOT + 0.01:
		errs.append("발끝 %.2f (기대 %.0f~%.0f)" % [foot, VIN_MIN_FOOT, VIN_MAX_FOOT])
	# ④ 다리 관절 · 몸통 상자 · 넓은 디딤(문턱은 상자 식의 값 — 칠이 아니다).
	if joint_y < VIN_MIN_LEGS_JOINT_Y:
		errs.append("다리 관절의 높이 %.2f (%.0f 이상이어야 윗선이 옷자락 뒤에 숨는다)" % [joint_y, VIN_MIN_LEGS_JOINT_Y])
	if torso_width < VIN_TORSO_WIDTH_MIN - 0.01:
		errs.append("몸통 상자의 폭 %.2f (%.1f 이상이어야 한다)" % [torso_width, VIN_TORSO_WIDTH_MIN])
	if absf(asym) > VIN_TORSO_ASYM_MAX:
		errs.append("몸통 상자의 반폭 차 %.2f (|값| %.0f 이하여야 한다)" % [asym, VIN_TORSO_ASYM_MAX])
	if torso_bottom > VIN_TORSO_BOTTOM_MAX + 0.01:
		errs.append("몸통 상자의 아래 변 %.2f (%.2f 이하여야 한다)" % [torso_bottom, VIN_TORSO_BOTTOM_MAX])
	if legs_width < VIN_LEGS_WIDTH_MIN - 0.01:
		errs.append("다리 그림의 폭 %.2f (%.1f 이상이어야 한다 — 넓은 디딤)" % [legs_width, VIN_LEGS_WIDTH_MIN])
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
		print("INFO T803: %s 키 %.1f" % [file.get_basename(), height])
		if is_equal_approx(opp.art.idle_breath_period, VIN_BREATH_PERIOD):
			print("INFO T803: %s의 숨 주기도 %.3f" % [file.get_basename(), VIN_BREATH_PERIOD])
	print("INFO T803: 빈첸차 키 %.1f (작은 사람 %d · 큰 사람 %d) · 모자 쓴 꼭대기 %.1f · 발끝 %.1f · 다리 관절 %.1f · 다리 폭 %.1f · 몸통 폭 %.1f · 반폭 차 %.1f · 몸통 아래 %.1f" % [mine, smaller, larger, hat_top, foot, joint_y, legs_width, torso_width, asym, torso_bottom])
	if mine < VIN_MIN_HEIGHT - 0.01 or mine > VIN_MAX_HEIGHT + 0.01:
		errs.append("키 %.2f (기대 %.1f~%.1f)" % [mine, VIN_MIN_HEIGHT, VIN_MAX_HEIGHT])
	if smaller < VIN_MIN_SMALLER:
		errs.append("키 %.2f보다 작은 사람 %d명 (%d명 이상이어야 한다)" % [mine, smaller, VIN_MIN_SMALLER])
	if larger < VIN_MIN_LARGER:
		errs.append("키 %.2f보다 큰 사람 %d명 (%d명 이상이어야 한다)" % [mine, larger, VIN_MIN_LARGER])


## G 칸: 숨의 주기만 제 값이고 배율은 기본, 맞은 머리 · 맞은 팔 그림은 비워 둔다(상태 그림 그대로).
func _vin_check_g(errs: Array[String], art: OpponentArt) -> void:
	if not is_equal_approx(art.idle_breath_period, VIN_BREATH_PERIOD):
		errs.append("idle_breath_period %.3f (기대 %.3f)" % [art.idle_breath_period, VIN_BREATH_PERIOD])
	if not is_equal_approx(art.idle_breath_scale, 1.0):
		errs.append("idle_breath_scale %.2f (기대 1)" % art.idle_breath_scale)
	if art.head_hit != null:
		errs.append("head_hit이 비어 있지 않다")
	if art.arm_knocked != null:
		errs.append("arm_knocked가 비어 있지 않다")
