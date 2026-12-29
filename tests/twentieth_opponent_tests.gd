extends RefCounted
## T650 · T651: 스무째 상대 키멘티(계획 206, 결정 3282~3292). 데이터의 틀 · 돌려 보이기의 꼴 · 키멘티의 판.
## 몸은 로렌초의 것을 빌린다(206b가 제 몸으로 바꾼다). 로드한 자원은 고치지 않는다(사본만).
## 되풀이 판 ines_crowd를 보는 단언은 T650 ⑩(데이터)과 T651 (자)(받아넘긴 뒤 칼 든 손 → 무장 해제)다.

const Core := preload("res://tests/core_tests.gd")
const Bot := preload("res://tests/duel_bots.gd")
const Fourth := preload("res://tests/fourth_opponent_tests.gd")
const Style := preload("res://tests/style_tests.gd")
const Tenth := preload("res://tests/tenth_opponent_tests.gd")
const Borrowed := preload("res://tests/borrowed_hands.gd")
const HabitT := preload("res://tests/habit_tests.gd")
const Stage6 := preload("res://tests/stage6_tests.gd")
const MeetT := preload("res://tests/meet_tests.gd")
const DT := preload("res://scripts/duel/duel_types.gd")

const CHIMENTI_PATH := "res://data/opponents/opponent_20.tres"
const GEMMA_PATH := "res://data/opponents/opponent_19.tres"
const VINCENZA_PATH := "res://data/opponents/opponent_18.tres"
const LAMBERTO_PATH := "res://data/opponents/opponent_17.tres"
const DIAMANTE_PATH := "res://data/opponents/opponent_16.tres"
const ZANOBI_PATH := "res://data/opponents/opponent_15.tres"
const UGO_PATH := "res://data/opponents/opponent_14.tres"
const MARZIA_PATH := "res://data/opponents/opponent_13.tres"
const FERRUCCIO_PATH := "res://data/opponents/opponent_12.tres"
const ROSANNA_PATH := "res://data/opponents/opponent_11.tres"
const BASTIANO_PATH := "res://data/opponents/opponent_10.tres"
const LORENZO_ART_PATH := "res://data/opponents/lorenzo_art.tres"
const CROWD_PATH := "res://data/commissions/variants/ines_crowd.tres"
const SISTER_PATH := "res://data/commissions/variants/sister_sword.tres"
const PIAZZA_PATH := "res://data/stages/piazza.tres"
const CROWD_BANNED: Array[String] = ["칙령", "조례", "판관", "끝 판"]
const LINE_MAX := 56
const DIALOGUE_MAX := 280
const STYLE_NAME := "돌려 보이기"
## 고유 색(결정 3282): 짙은 공작 청록.
const SIG_COLOR := Color(0.0, 0.14, 0.12, 1.0)
const CUT_COLOR := Color(1.0, 0.75, 0.2, 1.0)
## 단 둘 이상의 날(첫 단은 첫 얼굴 날 276이라 데이터에 칸이 없다).
const FROM_DAYS: Array[int] = [302, 328, 354, 380]
const U_HINT := "다 보고 받아라"
const HABIT_NAME := "한 바퀴 더"
## 이름과 같은 글자면 상태 첫 줄에 겹친다(T124).
const HABIT_HINT := "한 바퀴를 더 돈다"
const HABIT_DESCRIPTION := "얼굴을 두 번 스치면 한 바퀴 더 돌린다 — 오른 아래에서 왼 위로 두 번, 막아라"
const LANE_TELL := 1.8
const STEP_TELL := 0.8
const U_RECOVERY := 1.4
const D_RECOVERY := 0.55
const D_MEET := 0.5
const HABIT_TELL := 1.8
const HABIT_RECOVERY := 1.2
## 결정 3292 ④: 돌림의 최소 · 최대와 손목 각의 한계.
const TURN_MIN := 150.0
const U_HOLD_MIN := 140.0
const WRIST_TELL_MAX := 30.0
const WRIST_TOL := 0.5
const HABIT_TURN_MAX := 60.0
## 맞받음 창의 셈(결정 3284): 교전 예비 − 0.2 − meet_after · 밀착 예비×0.8 − 0.12 − meet_after.
const WINDOW_MIN := 0.5
const WINDOW_ENGAGE_TAIL := 0.2
const WINDOW_CLOSE_TAIL := 0.12
const CLOSE_MULT := 0.8
const WANT_LANES: Array[int] = [4, 7, 7, 7, 7]
const WANT_U: Array[int] = [2, 3, 3, 3, 3]
## 무게 합: U 쪽 · 전체(1단 4/6, 2단부터 5/9).
const WANT_U_WEIGHT: Array[float] = [4.0, 5.0, 5.0, 5.0, 5.0]
const WANT_TOTAL_WEIGHT: Array[float] = [6.0, 9.0, 9.0, 9.0, 9.0]
const WANT_READ: Array[int] = [14, 27, 27, 31, 33]
const WANT_SHAPES := [
	["U d0 h[0] r1.40", "U d2 h[1] r1.40", "D d1 h[1] r0.55", "D d1 h[1] > d0 h[2] r0.55"],
	["U d0 h[0] r1.40", "U d2 h[1] r1.40", "U d1 h[0] r1.40", "D d1 h[1] r0.55", "D d1 h[1] > d0 h[2] r0.55", "D d1 h[1] > d2 h[2] r0.55", "D d1 h[1] > d1 h[2] r0.55"],
	["U d0 h[0] r1.40", "U d2 h[1] r1.40", "U d1 h[0] r1.40", "D d1 h[1] r0.55", "D d1 h[1] > d0 h[2] r0.55", "D d1 h[1] > d2 h[2] r0.55", "D d1 h[1] > d1 h[2] r0.55"],
	["U d0 h[0, 1] r1.40", "U d2 h[1, 2] r1.40", "U d1 h[0] r1.40", "D d1 h[1] r0.55", "D d1 h[1] > d1 h[2] r0.55", "D d1 h[1] > d0 h[1, 2] r0.55", "D d1 h[1] > d2 h[1, 2] r0.55"],
	["U d0 h[0, 1] r1.40", "U d2 h[1, 2] r1.40", "U d1 h[0] r1.40", "D d1 h[1] r0.55", "D d1 h[1] > d1 h[2] r0.55", "D d1 h[1] > d0 h[2] > d2 h[1] r0.55", "D d1 h[1] > d2 h[2] > d0 h[1] r0.55"],
]
const MIN_STATE_DIST := 0.35
const MIN_HUE_GAP := 0.06
const MIN_OWN_DIST := 0.25
const EPS := 1e-4
const TIME_TOL := 0.04
const DELTA := 1.0 / 60.0
const C := DT.Direction.CENTER
const L := DT.Direction.LEFT
const MID := DT.Height.MID
const HI := DT.Height.HIGH
const MAX_ERRS := 60

var _tree: SceneTree
var _f: Fourth = Fourth.new()
var _s: Style = Style.new()
var _ten: Tenth = Tenth.new()
var _habit_t: HabitT = HabitT.new()
var _m: MeetT = MeetT.new()
var _core: Core = Core.new()


func list(tree: SceneTree) -> Array:
	_tree = tree
	return [
		{"id": "T650", "name": "스무째 상대: 이름 · 갈래 · 빌린 몸 · 단 다섯 · 읽을 양 · 돌림의 손목 · 맞받음 창 · 버릇 하나 · T113 · T114", "fn": t650_twentieth_opponent},
		{"id": "T651", "name": "돌려 보이기의 판: U를 쥐고 막으면 회수 1.4와 머리 0.9초 · 받아넘기면 넓은 빈틈 · 예비 중 찌름은 섣부른 · D는 창 안 찌름이 맞받음(길 끊김) · 창 앞은 해 없는 막힘 · 쥐고 막으면 0.55 틈에 닿음 · 창이 0.5초 이상", "fn": t651_twentieth_duel},
	]


func cleanup() -> void:
	_core.cleanup()
	_tree = null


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
		if not atk.signature:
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


## 갈래 U(다 보인 칼): 큰 공격이다. D(겨누는 칼)는 아니다.
func _is_u(lane: AttackData) -> bool:
	return lane.is_big


## 길의 모습: 갈래 · 타격마다 방향 · 높이 · 끝 빈틈(3284 길 표의 꼴).
func _shape(lane: AttackData) -> String:
	var text := "U" if _is_u(lane) else "D"
	var first := true
	for s: AttackData in _s._strike_list(lane):
		text += (" " if first else " > ") + "d%d h%s" % [int(s.direction), str(s.heights)]
		first = false
	return text + " r%.2f" % lane.recovery_time


## 한 단의 읽을 양: Σ 길(1 + Σ 타(1 + 높이 수)).
func _read_amount(root: AttackData) -> int:
	var total := 0
	for lane: AttackData in _s._routes(root):
		total += 1
		for s: AttackData in _s._strike_list(lane):
			total += 1 + s.heights.size()
	return total


## 단 하나의 바뀜을 볼 표: 기본 공격의 이름들 · 고유 길의 모습들.
func _tier_signature(attacks: Array) -> Array[String]:
	var shapes: Array[String] = []
	var root := _find_root(attacks)
	for lane: AttackData in _s._routes(root):
		shapes.append(_shape(lane))
	shapes.sort()
	return [str(_names_of(attacks)), str(shapes)]


## 키멘티 하나를 한 길만 되풀이하게 만든 판의 상대(빈틈의 확률 끔 · 대기 1.0초).
func _drill(chi: OpponentData, lane: AttackData) -> OpponentData:
	var opp: OpponentData = _f._drill_opp(chi, _f._solo(lane))
	opp.opening_miss_limit = 0
	return opp


## 1단의 길 가운데 갈래와 타격 수로 고른다(U 첫째 · D 단발 · D 걸음 하나).
func _pick_lane(chi: OpponentData, u: bool, chain_size: int) -> AttackData:
	var root := _find_root(chi.attacks)
	for lane: AttackData in _s._routes(root):
		if _is_u(lane) == u and lane.chain.size() == chain_size:
			return lane
	return null


# ================================================================ T650 데이터

func t650_twentieth_opponent() -> String:
	var errs: Array[String] = []
	var chi := _load_opponent(CHIMENTI_PATH)
	var gem := _load_opponent(GEMMA_PATH)
	if chi == null or gem == null:
		return "opponent_20.tres나 opponent_19.tres가 로드되지 않는다"
	# ① 이름 · 갈래 · 빌린 몸 · 단 다섯 · 날.
	if chi.display_name != "키멘티" or chi.style_name != STYLE_NAME:
		errs.append("이름 '%s' · 갈래 '%s'" % [chi.display_name, chi.style_name])
	if chi.art == null or chi.art.resource_path != LORENZO_ART_PATH:
		errs.append("몸이 로렌초의 몸(lorenzo_art.tres)이 아니다 (%s)" % ("없음" if chi.art == null else chi.art.resource_path))
	if not Stage6.ART_PENDING.has("opponent_20.tres"):
		errs.append("stage6_tests.gd ART_PENDING에 opponent_20.tres가 없다(빌린 몸이다 — 206b가 뒤집는다)")
	# 도움말: 맞받음 길을 쥐고 막아도 0.55 틈이 있으니 "틈이 없다"를 말하지 않는다(결정 3297). 멧돼지 · 마르치아의 글은 그대로.
	var hud := load("res://scripts/duel/duel_hud.gd") as GDScript
	for k in 5:
		var list: Array = chi.at_tier(k).attacks
		if not hud.has_meet(list) or str(hud.meet_help(list)).contains("쥐고 막으면"):
			errs.append("%d단의 맞받음 도움말이 쥐고 막으면 틈이 없다고 말한다" % [k + 1])
	for path: String in ["res://data/opponents/opponent_09.tres", "res://data/opponents/opponent_13.tres"]:
		if str(hud.meet_help(_load_opponent(path).attacks)) != str(hud.HELP_MEET):
			errs.append("%s의 맞받음 도움말이 바뀌었다" % path.get_file())
	if chi.tier_count() != 5 or chi.tiers.size() != FROM_DAYS.size():
		errs.append("단 %d개 (기대 5)" % chi.tier_count())
	else:
		for i in FROM_DAYS.size():
			if chi.tiers[i].from_day != FROM_DAYS[i]:
				errs.append("%d단의 날 %d (기대 %d)" % [i + 2, chi.tiers[i].from_day, FROM_DAYS[i]])
		var day_tiers := [chi.tier_for_day(301), chi.tier_for_day(302), chi.tier_for_day(327), chi.tier_for_day(328), chi.tier_for_day(353), chi.tier_for_day(354), chi.tier_for_day(379), chi.tier_for_day(380), chi.tier_for_day(500)]
		if day_tiers != [0, 1, 1, 2, 2, 3, 3, 4, 4]:
			errs.append("날이 단을 못 고른다 (301 · 302 · 327 · 328 · 353 · 354 · 379 · 380 · 500 → %s)" % str(day_tiers))
	if chi.style_label(1) != "키멘티 · 돌려 보이기" or chi.style_label(380) != "키멘티 · 돌려 보이기 5단":
		errs.append("style_label '%s' · '%s'" % [chi.style_label(1), chi.style_label(380)])
	# ② T113 · 단마다 하나만 바뀜 · 읽을 양 · 길 수 · 길의 모습.
	_ten._limit_errors(errs, chi)
	var lists := _s._tier_lists(chi)
	if lists.size() != WANT_LANES.size():
		return "단의 목록 %d개 (기대 %d)" % [lists.size(), WANT_LANES.size()]
	_check_tiers(errs, lists)
	# ③ T114.
	_color_errors(errs, chi)
	# ④ 돌림 · 칼 따름 · 손목 각 · 맞받음 창 · D1.
	_check_lanes(errs, lists)
	_check_bent_lanes(errs, lists)
	# ⑤⑥ 세운 칼 · 높이 · (2,0) · 기본 · 큰 베기.
	_check_base(errs, chi, gem, lists)
	# ⑦ 버릇.
	_check_habit_shape(errs, chi)
	# ⑧⑨ 판정 칸 · openings.
	_check_misc(errs, chi, gem, lists)
	# ⑩ 되풀이 판 ines_crowd.
	_check_crowd(errs)
	return _ok(errs)


## 단마다 길 수 · U 수 · 무게 · 읽을 양 · 길의 모습, 이웃한 단 사이에 고유 검술과 기본 가운데 하나만 바뀜.
func _check_tiers(errs: Array[String], lists: Array) -> void:
	var reads: Array[int] = []
	var prev: Array[String] = []
	for k in lists.size():
		var root := _find_root(lists[k])
		if root == null:
			_add(errs, "[② %d단] 고유 공격이 없다" % [k + 1])
			continue
		var lanes := _s._routes(root)
		var u_count := 0
		var u_weight := 0.0
		var total_weight := 0.0
		var shapes: Array[String] = []
		for lane: AttackData in lanes:
			total_weight += lane.weight
			if _is_u(lane):
				u_count += 1
				u_weight += lane.weight
			shapes.append(_shape(lane))
		if lanes.size() != WANT_LANES[k] or u_count != WANT_U[k]:
			_add(errs, "[② %d단] 길 %d · U %d (기대 %d · %d)" % [k + 1, lanes.size(), u_count, WANT_LANES[k], WANT_U[k]])
		if absf(u_weight - WANT_U_WEIGHT[k]) > EPS or absf(total_weight - WANT_TOTAL_WEIGHT[k]) > EPS:
			_add(errs, "[② %d단] 무게 U %.1f / %.1f (기대 %.1f / %.1f)" % [k + 1, u_weight, total_weight, WANT_U_WEIGHT[k], WANT_TOTAL_WEIGHT[k]])
		shapes.sort()
		if str(shapes) != str(_sorted(WANT_SHAPES[k])):
			_add(errs, "[② %d단] 길의 모습 %s (기대 %s)" % [k + 1, str(shapes), str(_sorted(WANT_SHAPES[k]))])
		reads.append(_read_amount(root))
		var now := _tier_signature(lists[k])
		if k > 0:
			var changed := 0
			for i in now.size():
				if now[i] != prev[i]:
					changed += 1
			if changed != 1:
				_add(errs, "[② %d단] 앞 단과 바뀐 것이 %d가지(기대 1 — 고유 검술이나 기본 가운데 하나)" % [k + 1, changed])
		prev = now
	if reads != WANT_READ:
		errs.append("[②] 읽을 양 %s (기대 %s)" % [str(reads), str(WANT_READ)])
	print("  INFO T650 읽을 양 %s · 단마다 길 수 %s" % [str(reads), str(WANT_LANES)])


## ④ 한 길(뿌리 · 변주)의 꼴.
func _lane_errors(lane: AttackData) -> Array[String]:
	var out: Array[String] = []
	var strikes := _s._strike_list(lane)
	var u := _is_u(lane)
	var where := "%s 방향 %d · 높이 %s · 타격 %d개" % ["U" if u else "D", int(lane.direction), str(lane.heights), strikes.size()]
	if lane.attack_name != STYLE_NAME or not lane.signature:
		out.append("%s: 이름 '%s' · signature %s" % [where, lane.attack_name, lane.signature])
	if absf(lane.tell_time - LANE_TELL) > EPS:
		out.append("%s: 예비 %.2f (기대 %.2f)" % [where, lane.tell_time, LANE_TELL])
	for s in strikes:
		if not s.pose_color.is_equal_approx(SIG_COLOR):
			out.append("%s: 색 %s (기대 짙은 공작 청록)" % [where, str(s.pose_color)])
			break
	for s in strikes:
		if s.dive or s.shove or s.feint or s.withdraw or s.sweep or not s.cover_columns.is_empty() or s.mark_shape != &"":
			out.append("%s: 뛰어들기 · 밀치기 · 헛손질 · 빠지기 · 휩쓸기 · 송곳 가림 · 고리의 꼴 가운데 하나가 있다" % where)
			break
	if not lane.openings.is_empty():
		out.append("%s: openings가 비어 있지 않다(3252 — 받기 전에 서는 상대)" % where)
	for i in range(1, strikes.size()):
		if absf(strikes[i].tell_time - STEP_TELL) > EPS:
			out.append("%s: %d번째 걸음의 예비 %.2f (기대 %.2f)" % [where, i + 1, strikes[i].tell_time, STEP_TELL])
		if absf(strikes[i].recovery_time) > EPS:
			out.append("%s: %d번째 걸음의 빈틈 %.2f (기대 0)" % [where, i + 1, strikes[i].recovery_time])
		if strikes[i].hold_sword_follows_arm or strikes[i].meet_after > 0.0 or strikes[i].is_big:
			out.append("%s: %d번째 걸음에 칼 따름 · 맞받음 · 큰 공격이 켜져 있다" % [where, i + 1])
	for s in strikes:
		if int(s.direction) == 2 and s.heights.has(0):
			out.append("%s: 오른 상단 (2,0)이 있다(1971)" % where)
			break
	out.append_array(_wrist_errors(lane, where))
	if u:
		if lane.needs_raised_guard or lane.meet_after > 0.0 or strikes.size() != 1:
			out.append("%s: U가 올려 막기 · 맞받음이 있거나 한 타가 아니다" % where)
		if absf(lane.recovery_time - U_RECOVERY) > EPS or lane.recovery_time < 1.2:
			out.append("%s: U의 회수 %.2f (기대 %.2f)" % [where, lane.recovery_time, U_RECOVERY])
		if lane.tell_hint != U_HINT:
			out.append("%s: U의 귀띔 '%s' (기대 '%s')" % [where, lane.tell_hint, U_HINT])
		if lane.hold_arm_deg < U_HOLD_MIN:
			out.append("%s: U의 멈칫 팔 각 %.1f (기대 %.0f 이상)" % [where, lane.hold_arm_deg, U_HOLD_MIN])
	else:
		_d_lane_errors(out, where, lane)
	return out


## D: 첫 타 (1,[1]) 한 높이 · 맞받음 · 회수 0.55 · 귀띔 없음 · 큰 공격 아님 · 맞받음 창 ≥0.5 · 죽은 자리 없음 · D1(armUp이 아님).
func _d_lane_errors(out: Array[String], where: String, lane: AttackData) -> void:
	if int(lane.direction) != 1 or lane.heights.size() != 1 or lane.heights[0] != 1:
		out.append("%s: D의 첫 타가 (1,[1])이 아니다" % where)
	if lane.meet_after <= 0.0:
		out.append("%s: D에 meet_after가 없다" % where)
	if absf(lane.recovery_time - D_RECOVERY) > EPS:
		out.append("%s: D의 회수 %.2f (기대 %.2f)" % [where, lane.recovery_time, D_RECOVERY])
	if lane.tell_hint != "":
		out.append("%s: D에 귀띔이 있다 '%s'(맞받음 점선 틀이 알린다)" % [where, lane.tell_hint])
	if lane.needs_raised_guard:
		out.append("%s: D가 올려 막기다" % where)
	var engage := lane.tell_time - WINDOW_ENGAGE_TAIL - lane.meet_after
	var close := lane.tell_time * CLOSE_MULT - WINDOW_CLOSE_TAIL - lane.meet_after
	if engage < WINDOW_MIN - EPS or close < WINDOW_MIN - EPS:
		out.append("%s: 맞받음 창 교전 %.2f · 밀착 %.2f (기대 %.1f 이상)" % [where, engage, close, WINDOW_MIN])
	if lane.meet_after > lane.tell_time - (WINDOW_ENGAGE_TAIL + 0.3):
		out.append("%s: 죽은 자리가 있다(meet_after %.2f)" % [where, lane.meet_after])
	if lane.tell_pose != null and lane.tell_pose.arm_art == &"armUp":
		out.append("%s: D의 예비 팔 그림이 armUp이다(큰 베기와 같은 꼴 — D1)" % where)


## 돌림의 손목: 칼이 팔과 한 줄로 함께 돈다(결정 3284).
func _wrist_errors(lane: AttackData, where: String) -> Array[String]:
	var out: Array[String] = []
	var tell := lane.tell_pose
	var strike := lane.strike_pose
	if tell == null or strike == null:
		out.append("%s: 예비 · 타격 포즈가 없다" % where)
		return out
	if not lane.hold_sword_follows_arm:
		out.append("%s: 칼 따름 칸(hold_sword_follows_arm)이 꺼져 있다" % where)
	if absf(tell.arm_deg - lane.hold_arm_deg) < TURN_MIN:
		out.append("%s: 팔 돌림 %.1f (기대 %.0f 이상)" % [where, absf(tell.arm_deg - lane.hold_arm_deg), TURN_MIN])
	for value: float in [tell.arm_deg, tell.sword_deg, strike.arm_deg, strike.sword_deg, lane.hold_arm_deg]:
		if absf(value) > 180.0:
			out.append("%s: 데이터의 각 %.1f가 -180~180 밖이다" % [where, value])
			break
	if absf(lane.hold_arm_deg - strike.arm_deg) > 180.0:
		out.append("%s: |hold 팔 − strike 팔| %.1f > 180" % [where, absf(lane.hold_arm_deg - strike.arm_deg)])
	# 팔 각은 0이 아래, 칼 각은 0이 위라 손목 180이 팔 끝으로 뻗은 칼이다(0이면 팔뚝 쪽으로 접힌다).
	var w_tell := tell.sword_deg - tell.arm_deg - tell.lean_deg
	if absf(wrapf(w_tell - 180.0, -180.0, 180.0)) > WRIST_TELL_MAX:
		out.append("%s: 예비의 손목 각 %.1f (칼이 팔 끝으로 뻗어야 한다: 180 ±%.0f)" % [where, w_tell, WRIST_TELL_MAX])
	var hold := OpponentMotion.hold_of(lane)
	var w_hold := hold.sword_deg - hold.arm_deg - hold.lean_deg
	if absf(w_hold - w_tell) > WRIST_TOL:
		out.append("%s: 멈칫의 손목 각 %.1f가 예비의 %.1f와 다르다(칼이 팔을 안 따른다)" % [where, w_hold, w_tell])
	var w_strike := strike.sword_deg - strike.arm_deg - strike.lean_deg
	if absf(w_strike - w_hold) > 180.0:
		out.append("%s: 손목의 날 차 %.1f > 180" % [where, absf(w_strike - w_hold)])
	if absf(hold.sword_deg - strike.sword_deg) > 180.0:
		out.append("%s: |멈칫 칼 − 타격 칼| %.1f > 180" % [where, absf(hold.sword_deg - strike.sword_deg)])
	print("  INFO T650 손목 %s: 예비 %.1f · 멈칫 %.1f · 타격 %.1f · 팔 돌림 %.1f" % [where, w_tell, w_hold, w_strike, absf(tell.arm_deg - lane.hold_arm_deg)])
	return out


func _check_lanes(errs: Array[String], lists: Array) -> void:
	var seen := {}
	for k in lists.size():
		var root := _find_root(lists[k])
		if root == null:
			continue
		for lane: AttackData in _s._routes(root):
			# 같은 자원은 한 번만 본다(단이 길을 나눠 쓴다).
			if seen.has(lane):
				continue
			seen[lane] = true
			for text in _lane_errors(lane):
				_add(errs, "[④ %d단] %s" % [k + 1, text])
		_check_d1(errs, lists[k], k)


## D1: D 뿌리의 예비 팔 그림이 그 단 큰 베기의 것(armUp)과 다르고, 몸이 armUp 그림을 가진다.
func _check_d1(errs: Array[String], attacks: Array, k: int) -> void:
	var big: AttackData = null
	for atk: AttackData in attacks:
		if not atk.signature and atk.is_big:
			big = atk
			break
	if big == null or big.tell_pose == null:
		_add(errs, "[④ %d단] 기본 큰 베기가 없다" % [k + 1])
		return
	var chi := _load_opponent(CHIMENTI_PATH)
	var has_up := false
	for arm_art in chi.art.arm_arts:
		if arm_art.key == &"armUp":
			has_up = true
	if big.tell_pose.arm_art != &"armUp" or not has_up:
		_add(errs, "[④ %d단 D1] 큰 베기의 예비 팔 그림 '%s' · 몸의 armUp %s (기대 armUp · 있음)" % [k + 1, str(big.tell_pose.arm_art), str(has_up)])
	for lane: AttackData in _s._routes(_find_root(attacks)):
		if not _is_u(lane) and lane.tell_pose != null and lane.tell_pose.arm_art == big.tell_pose.arm_art:
			_add(errs, "[④ %d단 D1] D의 예비 팔 그림이 큰 베기와 같다" % [k + 1])
			break
	print("  INFO T650 D1 %d단: 큰 베기 팔 %.1f · D 예비 팔 165.0" % [k + 1, big.tell_pose.arm_deg])


## 어김 표본(사본만): 각각 위 검사가 잡아야 한다.
func _check_bent_lanes(errs: Array[String], lists: Array) -> void:
	var u := _s._routes(_find_root(lists[0]))[0]
	var d := _s._routes(_find_root(lists[0]))[2]
	if not _is_u(u) or _is_u(d) or d.chain.size() != 0:
		errs.append("[④ 어김] 바탕 길이 U 뿌리 · D 단발이 아니다")
		return
	var no_follow := u.duplicate() as AttackData
	no_follow.hold_sword_follows_arm = false
	if not _has_text(_lane_errors(no_follow), "손목") and not _has_text(_lane_errors(no_follow), "칼 따름"):
		errs.append("[④ 어김] U의 칼 따름을 끈 사본을 못 잡는다")
	var thrust_strike := d.duplicate() as AttackData
	var pose := d.strike_pose.duplicate() as PoseData
	pose.sword_deg = 180.0
	thrust_strike.strike_pose = pose
	if not _has_text(_lane_errors(thrust_strike), "날 차"):
		errs.append("[④ 어김] D의 타격 칼 각을 +180(젬마 찌르기 꼴)으로 한 사본을 못 잡는다")
	var wide := d.duplicate() as AttackData
	var wide_pose := d.tell_pose.duplicate() as PoseData
	wide_pose.sword_deg = 200.0
	wide.tell_pose = wide_pose
	if not _has_text(_lane_errors(wide), "-180~180"):
		errs.append("[④ 어김] 칼 각 200인 사본을 못 잡는다")
	var folded := u.duplicate() as AttackData
	var folded_pose := u.tell_pose.duplicate() as PoseData
	folded_pose.sword_deg = folded_pose.arm_deg
	folded.tell_pose = folded_pose
	if not _has_text(_lane_errors(folded), "팔 끝으로"):
		errs.append("[④ 어김] 칼이 팔뚝 쪽으로 접힌 사본을 못 잡는다")
	var up := d.duplicate() as AttackData
	var up_pose := d.tell_pose.duplicate() as PoseData
	up_pose.arm_art = &"armUp"
	up.tell_pose = up_pose
	if not _has_text(_lane_errors(up), "armUp"):
		errs.append("[④ 어김] D의 예비를 armUp으로 한 사본을 못 잡는다")
	var wrong_first := d.duplicate() as AttackData
	wrong_first.direction = DT.Direction.LEFT
	if not _has_text(_lane_errors(wrong_first), "(1,[1])"):
		errs.append("[④ 어김] D의 첫 타를 왼쪽으로 한 사본을 못 잡는다")
	var meet_u := u.duplicate() as AttackData
	meet_u.meet_after = 0.5
	if not _has_text(_lane_errors(meet_u), "맞받음"):
		errs.append("[④ 어김] U에 meet_after를 단 사본을 못 잡는다")
	var late := d.duplicate() as AttackData
	late.meet_after = 1.3
	if not _has_text(_lane_errors(late), "맞받음 창"):
		errs.append("[④ 어김] meet_after 1.3인 사본을 못 잡는다")


## 기본 공격 · 큰 베기: 칼 따름이 꺼져 있고, 모든 단에 큰 공격이 있으며(T541의 전제) 겹찌르기는 3단부터.
func _check_base(errs: Array[String], chi: OpponentData, gem: OpponentData, lists: Array) -> void:
	for k in lists.size():
		var has_big := false
		var has_double := false
		for atk: AttackData in lists[k]:
			if atk.signature:
				continue
			if atk.hold_sword_follows_arm:
				_add(errs, "[④ %d단] 기본 공격 '%s'에 칼 따름이 켜져 있다" % [k + 1, atk.attack_name])
			for step in atk.chain:
				if (step as AttackData).hold_sword_follows_arm:
					_add(errs, "[④ %d단] 기본 공격 '%s'의 걸음에 칼 따름이 켜져 있다" % [k + 1, atk.attack_name])
			if atk.is_big:
				has_big = true
				if atk.attack_name != "큰 베기" or not atk.needs_raised_guard:
					_add(errs, "[⑤ %d단] 기본 큰 베기가 큰 베기 · 올려 막기가 아니다" % [k + 1])
			if atk.attack_name == "겹찌르기":
				has_double = true
		if not has_big:
			_add(errs, "[⑤ %d단] 큰 공격이 없다(T541의 전제)" % [k + 1])
		if has_double != (k >= 2):
			_add(errs, "[⑤ %d단] 겹찌르기 %s (기대 %s — 3단부터)" % [k + 1, str(has_double), str(k >= 2)])
	# 기본이 젬마와 같은 이름 · 값이다(큰 베기 · 단발 셋).
	var gem_attacks := gem.attacks
	for atk: AttackData in chi.attacks:
		if atk.signature:
			continue
		for other: AttackData in gem_attacks:
			if other.attack_name == atk.attack_name and (absf(other.tell_time - atk.tell_time) > EPS or absf(other.recovery_time - atk.recovery_time) > EPS or other.is_big != atk.is_big):
				_add(errs, "[⑤] 기본 '%s'의 값이 젬마의 것과 다르다" % atk.attack_name)


## ⑧ part_effects가 열아홉째와 같음 · 다리 막음 없음 · complacent_time · ⑨ openings 빈 칸.
func _check_misc(errs: Array[String], chi: OpponentData, gem: OpponentData, lists: Array) -> void:
	if chi.part_effects == null or gem.part_effects == null or chi.part_effects.resource_path != gem.part_effects.resource_path:
		errs.append("[⑧] part_effects가 열아홉째와 같은 자원이 아니다")
	if chi.part_effects != null and not chi.part_effects.head_big_only:
		errs.append("[⑧] head_big_only가 꺼져 있다(읽는 손만 버릇을 부른다 — 3287)")
	if not chi.aim_table.is_empty():
		errs.append("[⑧] aim_table이 있다(다리를 막지 않는다 — 3286)")
	if chi.complacent_time <= 0.0:
		errs.append("[⑧] complacent_time %.1f (기대 > 0)" % chi.complacent_time)
	if not chi.guards_head:
		errs.append("[⑧] 머리를 지키지 않는다")
	for k in lists.size():
		for atk: AttackData in lists[k]:
			if not atk.openings.is_empty():
				_add(errs, "[⑨ %d단] '%s'의 openings가 비어 있지 않다" % [k + 1, atk.attack_name])
			for lane: AttackData in _s._routes(atk):
				if not lane.openings.is_empty():
					_add(errs, "[⑨ %d단] 길 '%s'의 openings가 비어 있지 않다" % [k + 1, lane.attack_name])


# ---------------------------------------------------------------- ⑩ 되풀이 판

## 칼 든 손의 칸 값이 sister_sword(이네스의 아버지 칼)와 같다 · 상대 · 무대 · 보수 · 글.
func _check_crowd(errs: Array[String]) -> void:
	var com := load(CROWD_PATH) as Commission
	var sister := load(SISTER_PATH) as Commission
	if com == null or sister == null:
		errs.append("[⑩] ines_crowd.tres나 sister_sword.tres가 로드되지 않는다")
		return
	if com.opponent == null or com.opponent.resource_path != CHIMENTI_PATH or com.stage == null or com.stage.resource_path != PIAZZA_PATH:
		errs.append("[⑩] 상대 · 무대가 opponent_20 · piazza가 아니다")
	if com.client_name != sister.client_name or com.client_portrait == null or com.client_portrait.resource_path.get_file() != "ines.png":
		errs.append("[⑩] 의뢰인 이름 '%s' · 그림이 sister_sword의 것(이름 · ines.png)과 다르다" % com.client_name)
	if com.opponent_posture_max != 7 or com.opponent_recover_posture != 3 or com.base_reward != 55 or com.tip_max != 30 or com.haggle_min_stars != 3:
		errs.append("[⑩] 칸 값 자세 %d · 회복 %d · 보수 %d · 팁 %d · 흥정 별 %d (기대 7 · 3 · 55 · 30 · 3)" % [com.opponent_posture_max, com.opponent_recover_posture, com.base_reward, com.tip_max, com.haggle_min_stars])
	var rep := com.reputation_effect
	if rep.size() != 4 or int(rep.get("accept", -9)) != 0 or int(rep.get("success", -9)) != 2 or int(rep.get("fail", -9)) != -1 or int(rep.get("win", -9)) != 1:
		errs.append("[⑩] 평판 %s (기대 gambler_tent의 값)" % str(com.reputation_effect))
	if com.duel_music != &"" or not com.sets_flags.is_empty() or com.requires_flags != PackedStringArray(["chimenti_met"]) or not com.excluded_flags.is_empty() or not com.success_flags.is_empty() or com.partner != null or com.extra_order != null or not com.modifiers.is_empty():
		errs.append("[⑩] 곡 · 플래그 · 짝 · 덤 · 덧조건이 비어 있지 않다(일정 밖 — 문은 chimenti_met, 207)")
	if com.conditions.size() != 1 or not com.conditions[0] is DisarmCondition or sister.conditions.size() != 1 or not sister.conditions[0] is DisarmCondition:
		errs.append("[⑩] 조건이 DisarmCondition 하나가 아니다")
	else:
		var mine := com.conditions[0] as DisarmCondition
		var theirs := sister.conditions[0] as DisarmCondition
		if mine.disarms_needed != theirs.disarms_needed or absf(mine.min_margin - theirs.min_margin) > EPS or mine.hit_penalty != theirs.hit_penalty or mine.graze_penalty != theirs.graze_penalty or mine.short_penalty != theirs.short_penalty or mine.partial_scores != theirs.partial_scores:
			errs.append("[⑩] DisarmCondition의 칸 값이 sister_sword와 다르다")
	var paragraphs := com.dialogue.split("\n", false)
	if com.dialogue.length() > DIALOGUE_MAX or paragraphs.size() != 2:
		errs.append("[⑩] 사연 %d자 · 문단 %d (기대 %d자 안 · 둘)" % [com.dialogue.length(), paragraphs.size(), DIALOGUE_MAX])
	elif not paragraphs[0].contains("한 바퀴"):
		errs.append("[⑩] 사연의 첫 문단에 '한 바퀴'가 없다(버릇 귀띔은 첫 문단)")
	var digits := RegEx.new()
	digits.compile("[0-9]")
	var texts: Array[String] = [com.dialogue, com.success_line, com.decline_line, com.fail_line, com.partial_line, com.haggle_agree_line, com.haggle_refuse_line]
	for text in texts:
		if digits.search(text) != null:
			errs.append("[⑩] 글에 숫자가 있다: '%s'" % text)
		for word in CROWD_BANNED:
			if text.contains(word):
				errs.append("[⑩] 글에 '%s'가 있다(연습 화면이 1막에도 열린다): '%s'" % [word, text])
	for i in range(1, texts.size()):
		if texts[i].is_empty() or texts[i].length() > LINE_MAX:
			errs.append("[⑩] 한마디 %d자 (기대 1~%d): '%s'" % [texts[i].length(), LINE_MAX, texts[i]])
	if com.haggle_refuse_line != sister.haggle_refuse_line:
		errs.append("[⑩] haggle_refuse_line이 sister_sword의 글과 다르다")
	# 일정 밖: 하루 목록 · 이야기 · 일정 파일 어느 것도 가리키지 않는다.
	var pointing: Array[String] = []
	for dir_path in ["res://data/days", "res://data/tales"]:
		for file in DirAccess.get_files_at(dir_path):
			var base_name := file.trim_suffix(".remap")
			if FileAccess.get_file_as_string(dir_path.path_join(base_name)).contains("ines_crowd"):
				pointing.append(base_name)
	if FileAccess.get_file_as_string("res://data/day_schedule.tres").contains("ines_crowd"):
		pointing.append("day_schedule.tres")
	if not pointing.is_empty():
		errs.append("[⑩] 일정 · 하루 · 이야기 파일이 ines_crowd를 가리킨다 %s(일정 밖이어야 한다)" % str(pointing))


# ---------------------------------------------------------------- 버릇

## 버릇의 꼴: 스친 부위 · 머리 · 셈 2 · 맞아도 안 끊김 · 오른 아래 → 왼 위 · 큰 공격 아님 · 기본 베기 색 · 팔 돌림 ≤60.
func _habit_errors(habit: HabitData) -> Array[String]:
	var out: Array[String] = []
	if habit.trigger != HabitData.Trigger.GRAZED_PART or habit.count != 2 or habit.reset_on_touched or habit.part != DT.Part.HEAD or habit.response == null:
		out.append("버릇이 스친 부위 · 머리 · 셈 2 · reset_on_touched 거짓이 아니다 (트리거 %d · 셈 %d · 부위 %d · 맞음 끊김 %s)" % [habit.trigger, habit.count, habit.part, habit.reset_on_touched])
		return out
	if habit.description != HABIT_DESCRIPTION:
		out.append("버릇의 description '%s'" % habit.description)
	var react := habit.response
	if react.attack_name != HABIT_NAME or react.tell_hint != HABIT_HINT:
		out.append("버릇 반응의 이름 '%s' · 귀띔 '%s'" % [react.attack_name, react.tell_hint])
	if react.needs_raised_guard or react.is_big or react.withdraw or react.shove or react.signature or react.dive or react.sweep or react.feint or react.meet_after > 0.0 or not react.cover_columns.is_empty() or react.mark_shape != &"" or react.hold_sword_follows_arm:
		out.append("버릇 반응이 큰 공격 · 올려 막기 · 빠지기 · 밀치기 · signature · 뛰어들기 · 휩쓸기 · 헛손질 · 맞받음 · 송곳 가림 · 고리 · 칼 따름 가운데 하나를 갖는다")
	if absf(react.tell_time - HABIT_TELL) > EPS or absf(react.recovery_time - HABIT_RECOVERY) > EPS or react.chain.size() != 1 or absf((react.chain[0] as AttackData).tell_time - STEP_TELL) > EPS:
		out.append("버릇 반응의 예비 %.2f · 빈틈 %.2f · 걸음 %d개 (기대 1.8 · 1.2 · 0.8초 걸음 하나)" % [react.tell_time, react.recovery_time, react.chain.size()])
	if not _s._near_any(react.pose_color, _s._base_colors()) or not react.pose_color.is_equal_approx(CUT_COLOR):
		out.append("버릇 반응의 색 %s가 기본 베기 색이 아니다" % str(react.pose_color))
	var cells: Array = _habit_t.route_cells(react)
	if str(cells) != "[[2, [2]], [0, [0]]]":
		out.append("버릇 반응의 칸 줄 %s (기대 [[2, [2]], [0, [0]]])" % str(cells))
	for cell: Array in cells:
		var cell_heights: Array = cell[1]
		if int(cell[0]) == 2 and cell_heights.has(0):
			out.append("버릇 반응에 오른 상단이 있다(1971)")
	if react.tell_pose != null and react.strike_pose != null:
		if absf(react.tell_pose.arm_deg - react.hold_arm_deg) > HABIT_TURN_MAX or absf(react.hold_arm_deg - react.strike_pose.arm_deg) > HABIT_TURN_MAX:
			out.append("버릇 반응의 팔 돌림이 %.0f도를 넘는다(U · D의 큰 돌림과 몸으로 갈린다)" % HABIT_TURN_MAX)
	return out


func _check_habit_shape(errs: Array[String], chi: OpponentData) -> void:
	if chi.habits.size() != 1:
		errs.append("버릇 %d개 (기대 1)" % chi.habits.size())
		return
	var habit: HabitData = chi.habits[0]
	errs.append_array(_habit_errors(habit))
	if habit.response == null:
		return
	if _habit_t.route_overlaps_own(habit.response, chi):
		errs.append("[1656a] 버릇의 길이 그의 어느 길의 순서 있는 부분열이다")
	var cells: Array = _habit_t.route_cells(habit.response)
	var same := 0
	for path in Borrowed.opponent_paths():
		if path == CHIMENTI_PATH:
			continue
		var other := _load_opponent(path)
		for other_habit: HabitData in other.habits:
			if other_habit.response == null or other_habit.trigger != habit.trigger or other_habit.part != habit.part or other_habit.count != habit.count:
				continue
			same += 1
			errs.append("버릇이 %s의 버릇과 (트리거 · 부위 · 셈)이 모두 같다" % other.display_name)
			if str(_habit_t.route_cells(other_habit.response)) == str(cells):
				errs.append("버릇이 %s의 버릇과 칸 줄까지 같다" % other.display_name)
	# 어김 표본: 부위를 아무 곳으로 한 사본은 (트리거 · 셈 · 부위)가 17과 같아진다 — 위 검사 대신 꼴 검사가 먼저 잡는다.
	var any_part := habit.duplicate() as HabitData
	any_part.part = -1
	if not _has_text(_habit_errors(any_part), "머리"):
		errs.append("[③ 어김] 버릇 부위를 아무 곳으로 한 사본을 꼴 검사가 못 잡는다")
	if same != 0:
		print("  INFO T650 같은 (트리거 · 부위 · 셈)의 버릇 %d" % same)


# ---------------------------------------------------------------- 색

## T114(style_tests.gd t114_style_colors)의 한 상대분: 고유 색 하나 = 짙은 공작 청록, 기본 길 · 버릇은 기본 색 셋, 상태 색 · 초록 · 기본 색과의 거리, 색상 차, 열아홉 상대의 고유 색과의 거리.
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
		errs.append("%s: 고유 색 %s가 짙은 공작 청록 %s가 아니다" % [label, str(mine), str(SIG_COLOR)])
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
	print("  INFO T650 기본 색과의 색상 차 %s: %s" % [label, " · ".join(PackedStringArray(base_gaps))])
	print("  INFO T650 색상 차 %s(%s): %s" % [label, opp.style_name, " · ".join(PackedStringArray(gaps))])
	if near_base:
		errs.append("%s: 고유 색이 기본 색과 같은 줄기다(청록은 노랑 띠에서 멀어야 한다 — 3282)" % label)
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
	others.append(GEMMA_PATH)
	for path in others:
		var other_opp := _load_opponent(path)
		for atk: AttackData in other_opp.attacks:
			if atk.signature:
				var other_dist: float = _s._rgb_dist(mine, atk.pose_color)
				print("  INFO T650 고유 색 거리 %s: %.3f" % [other_opp.display_name, other_dist])
				if other_dist < MIN_OWN_DIST:
					errs.append("%s의 고유 색이 %s의 것과 %.3f (%.2f 이상)" % [label, other_opp.display_name, other_dist, MIN_OWN_DIST])
				break


# ================================================================ T651 키멘티의 판

func t651_twentieth_duel() -> String:
	var errs: Array[String] = []
	var chi := _load_opponent(CHIMENTI_PATH)
	if chi == null:
		return "opponent_20.tres가 로드되지 않는다"
	var u := _pick_lane(chi, true, 0)
	var d := _pick_lane(chi, false, 0)
	var d_chain := _pick_lane(chi, false, 1)
	if u == null or d == null or d_chain == null:
		return "1단에서 U · D 단발 · D 걸음 하나 길을 못 찾는다"
	_t651_u_held(errs, chi, u)
	_t651_u_parried(errs, chi, u)
	_t651_u_rash(errs, chi, u)
	_t651_d_inside(errs, chi, d, "단발")
	_t651_d_inside(errs, chi, d_chain, "걸음 하나")
	_t651_d_early(errs, chi, d)
	_t651_d_held(errs, chi, d)
	_t651_windows(errs, chi, d)
	_t651_crowd(errs, chi, u)
	print("  INFO T651 (사) 머리 스침 둘 → 버릇은 스친 부위의 일반 장면(T346~)이 재고, 이 상대의 값(머리 · 2 · 한 바퀴 더)은 T650 ⑦이 단언한다")
	return _ok(errs)


## (가) U를 쥐고 막음 → 막힘 · 회수 1.4 · 머리가 0.9초 열림(큰 공격 뒤).
func _t651_u_held(errs: Array[String], chi: OpponentData, u: AttackData) -> void:
	var held: DuelCore = _f._play(_drill(chi, u), {}, _f._stop_strikes(1), 30.0)
	var strikes: Array[Dictionary] = held.record.of_type(DuelRecord.STRIKE)
	if strikes.is_empty():
		errs.append("[가] U의 타격이 안 나왔다")
		return
	var ev := strikes[0]
	if int(ev["result"]) != DT.StrikeResult.BLOCKED or absf(float(ev["recovery"]) - U_RECOVERY) > 0.01:
		errs.append("[가] 쥔 막기의 결과 %d · 회수 %.2f (기대 막힘 · %.2f)" % [int(ev["result"]), float(ev["recovery"]), U_RECOVERY])
	if not held.head_open_at(held.time):
		errs.append("[가] U를 막은 직후 머리가 열려 있지 않다")
	_m._tick_to(held, held.brain.state_start + 0.85)
	var open_inside := held.head_open_at(held.time)
	_m._tick_to(held, held.brain.state_start + 0.95)
	var open_after := held.head_open_at(held.time)
	if not open_inside or open_after:
		errs.append("[가] 머리가 0.9초만 열리지 않는다 (0.85초 %s · 0.95초 %s)" % [str(open_inside), str(open_after)])


## (나) U를 받아넘김 → 받아넘긴 결과 · 넓은 빈틈(회수 + 0.85).
func _t651_u_parried(errs: Array[String], chi: OpponentData, u: AttackData) -> void:
	var parried: DuelCore = _f._play(_drill(chi, u), {"guard_fn": func(_a: AttackData, _i: int) -> StringName: return &"parry"}, _f._stop_strikes(1), 30.0)
	var strikes: Array[Dictionary] = parried.record.of_type(DuelRecord.STRIKE)
	if strikes.is_empty():
		errs.append("[나] U의 타격이 안 나왔다")
		return
	var ev := strikes[0]
	var want := U_RECOVERY + chi.parried_recovery_bonus
	if int(ev["result"]) != DT.StrikeResult.PARRIED or absf(float(ev["recovery"]) - want) > 0.01 or not parried.brain.wide_open:
		errs.append("[나] 받아넘김의 결과 %d · 회수 %.2f · 크게 열림 %s (기대 받아넘김 · %.2f · 참)" % [int(ev["result"]), float(ev["recovery"]), str(parried.brain.wide_open), want])


## (다) U 예비 중에 가운데 중단을 찌름 → 섣부른 공격(맞받음이 아니다).
func _t651_u_rash(errs: Array[String], chi: OpponentData, u: AttackData) -> void:
	var run := _m._probe(_drill(chi, u), [0.3])
	var core: DuelCore = run["core"]
	var starts := _m._of(core, DuelRecord.ATTACK_START)
	if starts.is_empty():
		errs.append("[다] U 예비 중 찌름이 시작되지 않았다")
		return
	if not bool(starts[0]["rash"]) or starts[0].has("meet"):
		errs.append("[다] U 예비 중 찌름이 섣부른 공격이 아니다 (rash %s · meet %s)" % [str(starts[0]["rash"]), str(_m._meet_key(starts[0]))])


## (라) D 창 안에서 찌름 → 맞받음(스침 · 길 끊김 — STRIKE · 둘째 타 없음).
func _t651_d_inside(errs: Array[String], chi: OpponentData, d: AttackData, label: String) -> void:
	var run := _m._probe(_drill(chi, d), [D_MEET + 0.3])
	var core: DuelCore = run["core"]
	var attacks := _m._of(core, DuelRecord.ATTACK)
	if attacks.is_empty():
		errs.append("[라 %s] D 창 안의 찌름이 판정되지 않았다" % label)
		return
	if _m._meet_key(attacks[0]) != &"hit" or int(attacks[0]["result"]) != DT.AttackResult.GRAZE:
		errs.append("[라 %s] 맞받음 meet %s · 결과 %d (기대 hit · 스침)" % [label, str(_m._meet_key(attacks[0])), int(attacks[0]["result"])])
	if not _m._of(core, DuelRecord.STRIKE).is_empty() or not _m._of(core, DuelRecord.PATTERN_STEP).is_empty():
		errs.append("[라 %s] 끊긴 길에 STRIKE %d · PATTERN_STEP %d (기대 0 · 0)" % [label, _m._of(core, DuelRecord.STRIKE).size(), _m._of(core, DuelRecord.PATTERN_STEP).size()])


## (마) D 창 앞(막기를 쥔 채 0.2초)에 찌름 → 해 없는 막힘(상대 자세 그대로 · 예비가 이어짐).
func _t651_d_early(errs: Array[String], chi: OpponentData, d: AttackData) -> void:
	var opp := _drill(chi, d)
	var run := _m._probe(opp, [0.2], Vector2i(C, MID), true)
	var core: DuelCore = run["core"]
	var attacks := _m._of(core, DuelRecord.ATTACK)
	var starts := _m._of(core, DuelRecord.ATTACK_START)
	if attacks.is_empty() or starts.is_empty():
		errs.append("[마] D 창 앞의 찌름이 판정되지 않았다")
		return
	if bool(starts[0]["rash"]) or _m._meet_key(starts[0]) != &"early":
		errs.append("[마] 시작이 rash %s · meet %s (기대 거짓 · early)" % [str(starts[0]["rash"]), str(_m._meet_key(starts[0]))])
	var ev := attacks[0]
	if int(ev["result"]) != DT.AttackResult.BLOCKED or int(ev["posture_gain"]) != 0 or int(ev["opponent_posture"]) != opp.posture_max:
		errs.append("[마] 창 앞 찌름 결과 %d · 되찾음 %d · 상대 자세 %d (기대 막힘 · 0 · %d)" % [int(ev["result"]), int(ev["posture_gain"]), int(ev["opponent_posture"]), opp.posture_max])


## (바) D를 쥐고 막음 → 회수 0.55 · 그 틈에 찌르기가 닿음(맞받음이 아니다).
func _t651_d_held(errs: Array[String], chi: OpponentData, d: AttackData) -> void:
	var held: DuelCore = _f._play(_drill(chi, d), {}, _f._stop_strikes(1), 30.0)
	var strikes: Array[Dictionary] = held.record.of_type(DuelRecord.STRIKE)
	if strikes.is_empty():
		errs.append("[바] D의 타격이 안 나왔다")
		return
	var ev := strikes[0]
	if int(ev["result"]) != DT.StrikeResult.BLOCKED or absf(float(ev["recovery"]) - D_RECOVERY) > 0.01:
		errs.append("[바] 쥔 막기의 결과 %d · 회수 %.2f (기대 막힘 · %.2f)" % [int(ev["result"]), float(ev["recovery"]), D_RECOVERY])
		return
	held.set_guard(false)
	_m._tick_to(held, held.time + 0.1)
	held.set_aim(C, MID)
	held.press_attack()
	_m._tick_to(held, held.time + 0.3)
	var attacks := _m._of(held, DuelRecord.ATTACK)
	if attacks.is_empty():
		errs.append("[바] 0.55초 틈에 누른 찌르기가 판정되지 않았다")
		return
	var last: Dictionary = attacks.back()
	var result := int(last["result"])
	if (result != DT.AttackResult.GRAZE and result != DT.AttackResult.HIT) or last.has("meet"):
		errs.append("[바] 틈에 누른 찌르기 결과 %d · meet %s (기대 스침 · 유효타, meet 없음)" % [result, str(_m._meet_key(last))])


func _crowd_parry(_atk: AttackData, _index: int) -> StringName:
	return &"parry"


## 받아넘긴 타격(빈틈이 있는 것) 뒤에만 칼 든 쪽의 위를 친다.
func _crowd_hand(ev: Dictionary, side: int) -> Variant:
	return [side, DT.Height.HIGH] if float(ev["recovery"]) > 0.0 else null


## (자) ines_crowd: U 받아넘김 뒤 0.25초에 칼 든 손 → 무장 해제 하나(스침 · 짧은 틈 · 엉뚱한 곳이 아니다).
func _t651_crowd(errs: Array[String], chi: OpponentData, u: AttackData) -> void:
	var com := load(CROWD_PATH) as Commission
	if com == null or com.conditions.size() != 1 or not com.conditions[0] is DisarmCondition:
		errs.append("[자] ines_crowd의 DisarmCondition을 못 읽는다")
		return
	var cond := (com.conditions[0] as DisarmCondition).duplicate() as DisarmCondition
	var conds: Array[CommissionCondition] = [cond]
	var cfg := {"guard_fn": _crowd_parry, "counter_fn": _crowd_hand.bind(chi.sword_side), "counter_delay": 0.25, "want_distance": DT.Distance.ENGAGE}
	var core: DuelCore = _core._make_core(_drill(chi, u), 1, conds, false)
	var bot := Bot.new(core, cfg)
	core.step(1)
	while not core.ended and core.time < 30.0:
		core.tick(DELTA)
		bot.update()
		if core.record.of_type(DuelRecord.ATTACK).size() >= 1:
			break
	var strikes: Array[Dictionary] = core.record.of_type(DuelRecord.STRIKE)
	var attacks: Array[Dictionary] = core.record.of_type(DuelRecord.ATTACK)
	if strikes.is_empty() or attacks.is_empty():
		errs.append("[자] 받아넘김 · 손 공격이 안 나왔다(타격 %d · 공격 %d)" % [strikes.size(), attacks.size()])
		return
	if int(strikes[0]["result"]) != DT.StrikeResult.PARRIED:
		errs.append("[자] U의 타격 결과 %d (기대 받아넘김)" % int(strikes[0]["result"]))
	if int(attacks[0]["part"]) != DT.Part.SWORD_HAND or int(attacks[0]["result"]) != DT.AttackResult.GRAZE:
		errs.append("[자] 손 공격의 부위 %d · 결과 %d (기대 칼 든 손 · 스침)" % [int(attacks[0]["part"]), int(attacks[0]["result"])])
	var chances: Array = cond.chances(core.record)
	if chances.size() != 1 or chances[0]["outcome"] != DisarmCondition.OUT_DISARM:
		var outcomes: Array[String] = []
		for chance: Dictionary in chances:
			outcomes.append(String(chance["outcome"]))
		errs.append("[자] 기회 %s (기대 disarm 하나)" % str(outcomes))


## (아) 맞받음 창의 실제 길이: 교전 · 밀착 모두 0.5초 이상(셈 1.10 · 0.82).
func _t651_windows(errs: Array[String], chi: OpponentData, d: AttackData) -> void:
	var spans: Array[float] = []
	for steps in [1, 2]:
		var core: DuelCore = _m._new(_drill(chi, d), steps)
		if not _m._to_tell(core):
			errs.append("[아] 걸음 %d: 예비가 시작되지 않았다" % steps)
			continue
		var end := core.brain.state_end
		var live := 0.0
		while not core.ended and core.time < end:
			core.tick(DELTA)
			if core.meet_window() == DuelCore.MEET_LIVE:
				live += DELTA
		spans.append(live)
		if live < WINDOW_MIN - TIME_TOL:
			errs.append("[아] %s의 맞받음 창이 %.2f초(기대 %.1f 이상)" % ["교전" if steps == 1 else "밀착", live, WINDOW_MIN])
	print("  INFO T651 맞받음 창 교전 · 밀착 %s (셈 1.10 · 0.82)" % str(spans))
