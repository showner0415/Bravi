extends RefCounted
## T252 · T253 · T255 · T256: 열째 상대 바스티아노(계획 069, 결정 1740~1757). 데이터의 틀 · 빌린 손의 주인 · 연습 화면.
## 그의 길은 아는 손이다: 고유 공격 하나하나가 다른 상대(주인) 하나의 고유 공격과 판정 값이 같고 색만 쪽빛이다(가중치는 그의 가방 몫이라 견줌 밖 — 결정 1743).
## 몸은 제 그림이다(069b). 로드한 자원은 고치지 않는다(사본만). T254(길 표 · 비율 · 시험용 의뢰)는 C2다.
## 막는 법의 줄 한도(4줄) 때문에 1단의 뛰어드는 찌르기와 2 · 3단의 송곳 가림은 넣지 않았다(결정 1744 "떨어질 때" — 줄이 감겨 넘친다. BACKLOG 069-4).

const Fourth := preload("res://tests/fourth_opponent_tests.gd")
const Style := preload("res://tests/style_tests.gd")
const Story := preload("res://tests/story_tests.gd")
const Borrowed := preload("res://tests/borrowed_hands.gd")
const SelectScript := preload("res://scripts/commission/commission_select.gd")
const Session := preload("res://scripts/game_session.gd")

const BASTIANO_PATH := "res://data/opponents/opponent_10.tres"
const BASTIANO_ONE_OFFS := ["lucia_remeasure.tres", "cecilia_drill.tres", "nella_dyke.tres", "candle_steps.tres", "mill_dawn.tres", "nella_share.tres", "lamp_alley.tres"]  # 117(3062) · 119c · 130(3191) · 208(3312) · 208c(3325) · 209(3335) · 209c(3348) — 문 달린 한 번뿐인 판은 이야기로 친다
const BARTOLO_PATH := "res://data/opponents/opponent_01.tres"
const BASTIANO_ART_PATH := "res://data/opponents/bastiano_art.tres"
const WEAPON_PATH := "res://data/weapons/rapier.tres"
const DUEL_PATH := "res://scenes/duel/duel.tscn"
const COMMISSION_DIR := "res://data/commissions"
const STYLE_NAME := "빌린 손"
## 고유 색(결정 1742): 쪽빛.
const SIG_COLOR := Color(0.22, 0.14, 0.58, 1.0)
const FROM_DAYS: Array[int] = [17, 23, 165]
## 단마다의 공격 이름(결정 1744). 순서는 상관없다.
const TIER_NAMES := [
	["찌르기", "왼쪽 베기", "오른쪽 베기", "휩쓸기", "치고 빠지기"],
	["찌르기", "왼쪽 베기", "오른쪽 베기", "이어 베기", "세 번 베기", "층층 찌르기", "엇박 찌르기"],
	["찌르기", "왼쪽 베기", "오른쪽 베기", "이어 베기", "세 번 베기", "층층 찌르기", "엇박 찌르기", "겹찌르기"],
	["찌르기", "왼쪽 베기", "오른쪽 베기", "이어 베기", "세 번 베기", "층층 찌르기", "치고 빠지기", "겹찌르기"],
]
## 고유 공격 이름 -> 주인 상대의 파일(결정 1744).
const OWNER_FILES := {
	"휩쓸기": "opponent_02.tres", "치고 빠지기": "opponent_07.tres", "이어 베기": "opponent_01.tres",
	"세 번 베기": "opponent_01.tres", "층층 찌르기": "opponent_04.tres", "엇박 찌르기": "opponent_05.tres",
}
## 그 이름의 길 수(뿌리 + 변주). 같은 이름의 뿌리가 1단 · 4단에 둘이라 "치고 빠지기"는 둘이다(결정 3110).
const ROUTE_COUNTS := {"휩쓸기": [3], "치고 빠지기": [2, 8], "이어 베기": [2], "세 번 베기": [2], "층층 찌르기": [3], "엇박 찌르기": [2]}
## 고유 색의 문턱 — tests/style_tests.gd t114_style_colors 덩어리 안에만 있어 같은 값으로 옮겼다(742 · 745 · 753 · 777행).
const MIN_STATE_DIST := 0.35
const MIN_HUE_GAP := 0.06
const MIN_OWN_DIST := 0.25
## T254(결정 1748 · 1749).
const AGOSTINO_PATH := "res://data/opponents/opponent_05.tres"
const FIXTURE_DIR := "res://tests/fixtures/bastiano/"
const HAND_TRIAL_PATH := FIXTURE_DIR + "hand_trial.tres"
const DISARM_TRIAL_PATH := FIXTURE_DIR + "disarm_trial.tres"
const NEAR := 0.001

var _tree: SceneTree
var _f: Fourth = Fourth.new()
var _s: Style = Style.new()
var _story: Story = Story.new()
var _select: Node = null


func list(tree: SceneTree) -> Array:
	_tree = tree
	return [
		{"id": "T252", "name": "열째 상대: 이름 · 제 몸 · 단 넷, 판정 값이 바르톨로와 같다, 버릇 하나, T113의 한계, 쪽빛, 단마다의 공격 이름, 하루에는 서지 않는다", "fn": t252_tenth_opponent},
		{"id": "T253", "name": "빌린 손의 주인: 고유 공격마다 주인이 하나, 판정 값이 주인의 것과 같다(가중치 · 색 · 포즈 빼고), 방향 있는 빌림, 시험 사본", "fn": t253_borrowed_owners},
		{"id": "T254", "name": "길 표와 비율: route · ratio 줄, 바닥 0.5의 손에 닿음 비율, 눈금 맞춤(받아넘긴 빈틈 열), 갈래 · 바닥의 표본, 시험용 의뢰 둘, 가중치 · 장 수", "fn": t254_route_table},
		{"id": "T255", "name": "연습 화면: 둘째 쪽 다섯째 줄, 단 고르기 넷, 패턴 버튼, 막는 법의 줄(4줄 안), 자유 결투의 상대와 제 몸", "fn": t255_practice},
		{"id": "T256", "name": "바스티아노의 그림 데이터: 스물한 장의 크기와 폴더, 팔 셋의 키 · 회전 · 층 · 윤곽선 · 칼끝, 포즈의 팔 열쇠, 몸의 식(목 · 꼭대기 · 머리 가운데 · 모자 쓴 꼭대기 · 발끝 · 키와 순위), 다리 관절, 망토 끝(몸통 그림의 골반 아래)", "fn": t256_bastiano_art},
	]


func cleanup() -> void:
	_free_select()
	_tree = null


# ================================================================ 도우미

func _ok(errs: Array[String]) -> String:
	return "OK" if errs.is_empty() else ", ".join(errs)


func _free_select() -> void:
	if _select != null and is_instance_valid(_select):
		if _select.get_parent() != null:
			_select.get_parent().remove_child(_select)
		_select.free()
	_select = null
	_f._reset_statics()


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


## 주인과 견줄 때 빼는 칸: 그림 · 포즈(표시만) · 색 · signature(주인과 같아야 하지만 따로 본다) · 가중치(그의 가방 몫 — 결정 1743).
func _skip() -> Array:
	return Fourth.FREE_FIELDS + ["pose_color", "signature", "weight"]


func _load_opponent(path: String) -> OpponentData:
	return load(path) as OpponentData


# ================================================================ T252 데이터

func t252_tenth_opponent() -> String:
	var errs: Array[String] = []
	var bartolo := _load_opponent(BARTOLO_PATH)
	var bast := _load_opponent(BASTIANO_PATH)
	if bast == null or bartolo == null:
		return "opponent_10.tres나 opponent_01.tres가 로드되지 않는다"
	# ① 이름 · 갈래 · 그림 · 단의 날.
	if bast.display_name != "바스티아노" or bast.style_name != STYLE_NAME:
		errs.append("이름 '%s' · 갈래 '%s'" % [bast.display_name, bast.style_name])
	if bast.art == null or bast.art.resource_path != BASTIANO_ART_PATH:
		errs.append("몸이 그의 그림 데이터가 아니다 (%s)" % ("없음" if bast.art == null else bast.art.resource_path))
	if bast.tier_count() != 4 or bast.tiers.size() != FROM_DAYS.size():
		errs.append("단 %d개 (기대 4)" % bast.tier_count())
	else:
		for i in FROM_DAYS.size():
			if bast.tiers[i].from_day != FROM_DAYS[i]:
				errs.append("%d단의 날 %d (기대 %d)" % [i + 2, bast.tiers[i].from_day, FROM_DAYS[i]])
	if bast.tier_for_day(16) != 0 or bast.tier_for_day(17) != 1 or bast.tier_for_day(22) != 1 or bast.tier_for_day(23) != 2 or bast.tier_for_day(164) != 2 or bast.tier_for_day(165) != 3:
		errs.append("날이 단을 못 고른다 (16 → %d · 17 → %d · 22 → %d · 23 → %d · 164 → %d · 165 → %d)" % [bast.tier_for_day(16), bast.tier_for_day(17), bast.tier_for_day(22), bast.tier_for_day(23), bast.tier_for_day(164), bast.tier_for_day(165)])
	if bast.style_label(1) != "바스티아노 · 빌린 손" or bast.style_label(17) != "바스티아노 · 빌린 손 2단" or bast.style_label(99) != "바스티아노 · 빌린 손 3단" or bast.style_label(165) != "바스티아노 · 빌린 손 4단":
		errs.append("style_label '%s' · '%s' · '%s' · '%s'" % [bast.style_label(1), bast.style_label(17), bast.style_label(99), bast.style_label(165)])
	var users: Array[String] = []
	for commission in CommissionLibrary.load_tree(COMMISSION_DIR):
		if commission.opponent != null and commission.opponent.resource_path == BASTIANO_PATH:
			users.append(commission.resource_path.get_file())
	if users != ["edict_anselmo.tres", "rite_anselmo.tres", "scar_nino.tres", "anselmo_bastiano_declined.tres", "anselmo_bastiano_failed.tres", "anselmo_bastiano_kept.tres", "candle_steps.tres", "cecilia_drill.tres", "lamp_alley.tres", "lucia_remeasure.tres", "mill_dawn.tres", "nella_dyke.tres", "nella_share.tres"]:
		errs.append("바스티아노를 거는 의뢰는 story/scar_nino.tres · story/edict_anselmo.tres 둘과 variants/anselmo_bastiano 셋 · variants/candle_steps · mill_dawn · lucia_remeasure · cecilia_drill · nella_dyke · nella_share · lamp_alley이고 기본 일정(머리 셋)에는 없다 %s (계획 071 · 072 · 117 · 119c · 130 · 208 · 209 · 209c)" % str(users))
	var base_schedule := load(Session.SCHEDULE_PATH) as DaySchedule
	for day_data in base_schedule.days:
		if day_data == null:
			continue
		for each in day_data.commissions:
			if each != null and each.opponent != null and each.opponent.resource_path == BASTIANO_PATH:
				if BASTIANO_ONE_OFFS.has(each.resource_path.get_file()):
					continue
				errs.append("바스티아노가 기본 일정의 머리 셋에 선다 (%s) — 장 · 이야기로만 선다" % each.resource_path.get_file())
	# ② 공격 · 단 · 버릇 · 그림 · 포즈를 뺀 판정 값이 바르톨로와 같다(결정 1746).
	_f._compare(bartolo, bast, "opponent", errs, Fourth.FREE_FIELDS + ["attacks", "habits"] + Fourth.SWORD_FIELDS)
	# 기본 공격은 바르톨로의 것이다: 1단의 단발 셋과 3단의 겹찌르기.
	for attack_name in ["찌르기", "왼쪽 베기", "오른쪽 베기"]:
		var his: AttackData = _f._find_named(bartolo.attacks, attack_name)
		var mine: AttackData = _f._find_named(bast.attacks, attack_name)
		if his == null or mine == null:
			errs.append("1단에 %s가 없다 (바르톨로 %s · 바스티아노 %s)" % [attack_name, his != null, mine != null])
			continue
		_f._compare(his, mine, attack_name, errs, Fourth.FREE_FIELDS)
	var his_pair: AttackData = _f._find_named(bartolo.tiers[1].attacks, "겹찌르기")
	var my_pair: AttackData = _f._find_named(bast.tiers[1].attacks, "겹찌르기")
	if his_pair == null or my_pair == null:
		errs.append("3단의 겹찌르기가 없다")
	else:
		_f._compare(his_pair, my_pair, "겹찌르기", errs, Fourth.FREE_FIELDS)
	# ③ 버릇 하나: 바르톨로의 "세 번 막히면 큰 베기"와 같고 큰 베기는 어느 단의 목록에도 없다(결정 1745).
	if bast.habits.size() != 1 or bartolo.habits.is_empty():
		errs.append("버릇 %d개 (기대 1)" % bast.habits.size())
	else:
		var habit := bast.habits[0]
		if habit.trigger != HabitData.Trigger.BLOCKED_STREAK or habit.count != 3 or habit.response == null or habit.response.attack_name != "큰 베기":
			errs.append("버릇이 연속 막힘 3 → 큰 베기가 아니다")
		_f._compare(bartolo.habits[0], habit, "habit", errs, Fourth.FREE_FIELDS)
	for k in bast.tier_count():
		for atk in bast.at_tier(k).attacks:
			if atk.attack_name == "큰 베기":
				errs.append("%d단의 목록에 큰 베기가 있다(가방 밖이어야 한다)" % (k + 1))
	# ④ T113의 규칙을 그에게 건다.
	_limit_errors(errs, bast)
	# ⑤ T114의 색 규칙.
	_color_errors(errs, bast)
	# ⑥ 단마다의 공격 이름.
	var lists := _s._tier_lists(bast)
	if lists.size() != TIER_NAMES.size():
		errs.append("단의 목록 %d개 (기대 %d)" % [lists.size(), TIER_NAMES.size()])
	else:
		for i in lists.size():
			var got := _names_of(lists[i])
			var want := _sorted(TIER_NAMES[i])
			if str(got) != str(want):
				errs.append("%d단의 공격 %s (기대 %s)" % [i + 1, str(got), str(want)])
	return _ok(errs)


## T113(style_tests.gd t113_limits)의 한 상대분: 길의 한계 · 버릇 반응 · 단 사이(예비가 짧아지지 않음 · 읽을 양이 늚 · 기본과 고유 한쪽만).
func _limit_errors(errs: Array[String], opp: OpponentData) -> void:
	var weapon := load(WEAPON_PATH) as WeaponData
	var gap := maxf(Style.MIN_GAP, weapon.guard_cooldown + weapon.parry_window)
	var lists := _s._tier_lists(opp)
	for i in lists.size():
		var attacks: Array = lists[i]
		for atk: AttackData in attacks:
			for route in _s._routes(atk):
				_s._check_route(errs, _s._where(opp, i, route), route, gap, opp, weapon)
	for habit in opp.habits:
		if habit.response.recovery_time > Style.EPS and habit.response.recovery_time < Style.MIN_GAP - Style.EPS:
			errs.append("%s: 버릇의 빈틈 %.2f" % [opp.display_name, habit.response.recovery_time])
		_s._check_habit(errs, opp, habit, gap, weapon)
	for i in range(1, lists.size()):
		var prev: Array = lists[i - 1]
		var now: Array = lists[i]
		var before_tells: Dictionary = _s._min_tells(prev)
		var after_tells: Dictionary = _s._min_tells(now)
		for key in before_tells:
			if after_tells.has(key) and float(after_tells[key]) < float(before_tells[key]) - Style.EPS:
				errs.append("%s %d단: '%s'의 예비 %.2f가 앞 단(%.2f)보다 짧다" % [opp.display_name, i + 1, key, after_tells[key], before_tells[key]])
		var was: int = _s._reading_amount(prev)
		var is_now: int = _s._reading_amount(now)
		if is_now <= was:
			errs.append("%s %d단: 읽을 양 %d가 앞 단(%d)보다 늘지 않았다" % [opp.display_name, i + 1, is_now, was])
		var old_split: Array = _s._split_texts(prev)
		var new_split: Array = _s._split_texts(now)
		var sig_changed: bool = old_split[0] != new_split[0]
		var base_changed: bool = old_split[1] != new_split[1]
		if sig_changed == base_changed:
			errs.append("%s %d단: 기본 %s · 고유 %s (한쪽만 바뀌어야 한다)" % [opp.display_name, i + 1, base_changed, sig_changed])


## T114(style_tests.gd t114_style_colors)의 한 상대분: 고유 색 하나 = 쪽빛, 기본 길 · 버릇은 기본 색 셋, 상태 색 · 초록 · 기본 색과의 거리, 색상 차, 아홉의 고유 색과의 거리.
## 둘째 표지(결정 704)는 기본 색과 색상이 가까울 때만 걸리고 쪽빛은 멀어 INFO만 찍는다.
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
		errs.append("%s: 고유 색 %s가 쪽빛 %s가 아니다" % [label, str(mine), str(SIG_COLOR)])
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
	print("  INFO T252 기본 색과의 색상 차 %s: %s%s" % [label, " · ".join(PackedStringArray(base_gaps)), " (둘째 표지 필요)" if near_base else ""])
	print("  INFO T252 색상 차 %s(%s): %s" % [label, opp.style_name, " · ".join(PackedStringArray(gaps))])
	if near_base:
		errs.append("%s: 고유 색이 기본 색과 같은 줄기다(쪽빛은 멀어야 한다)" % label)
	for path in Style.OPPONENT_PATHS:
		var other_opp := _load_opponent(path)
		for atk: AttackData in other_opp.attacks:
			if atk.signature:
				var other_dist: float = _s._rgb_dist(mine, atk.pose_color)
				if other_dist < MIN_OWN_DIST:
					errs.append("%s의 고유 색이 %s의 것과 %.3f (%.2f 이상)" % [label, other_opp.display_name, other_dist, MIN_OWN_DIST])
				break


# ================================================================ T253 빌린 손의 주인

func t253_borrowed_owners() -> String:
	var errs: Array[String] = []
	var bast := _load_opponent(BASTIANO_PATH)
	if bast == null:
		return "opponent_10.tres가 로드되지 않는다"
	var owners: Dictionary = Borrowed.owners(bast)
	# ① 모든 고유 공격에 주인이 꼭 하나(owners()는 이름에 주인이 없거나 둘 이상이면 그 이름을 뺀다).
	for attack_name in Borrowed.signature_names(bast):
		if not owners.has(attack_name):
			errs.append("[①] 고유 공격 '%s'의 주인이 하나가 아니다 (%s)" % [attack_name, str(Borrowed.owner_paths(attack_name))])
	# ③ 주인이 1744의 표와 같다.
	if owners.size() != OWNER_FILES.size():
		errs.append("[③] 주인이 있는 고유 공격 %d개 (기대 %d) %s" % [owners.size(), OWNER_FILES.size(), str(owners)])
	for attack_name: String in OWNER_FILES:
		var want: String = Borrowed.OPPONENT_DIR + String(OWNER_FILES[attack_name])
		if String(owners.get(attack_name, "")) != want:
			errs.append("[③] '%s'의 주인 %s (기대 %s)" % [attack_name, str(owners.get(attack_name, "없음")), want])
	# ② 판정 값이 주인의 어느 단의 같은 이름 공격과 글자까지 같다. 길 수도 1744의 표와 같다.
	var seen_roots := {}
	for atk in Borrowed.tier_attacks(bast):
		if not atk.signature:
			continue
		if seen_roots.has(atk.attack_name) and seen_roots[atk.attack_name] == atk:
			continue
		seen_roots[atk.attack_name] = atk
		var owner_path: String = String(owners.get(atk.attack_name, ""))
		if owner_path == "":
			continue
		var diffs := _owner_diffs(atk, owner_path)
		if not diffs.is_empty():
			errs.append("[②] '%s'가 주인 %s의 길과 다르다: %s" % [atk.attack_name, owner_path.get_file(), "; ".join(PackedStringArray(diffs.slice(0, 3)))])
		var routes := _s._routes(atk).size()
		if ROUTE_COUNTS.has(atk.attack_name) and not (ROUTE_COUNTS[atk.attack_name] as Array).has(routes):
			errs.append("[②] '%s'의 길 %d개 (기대 %s)" % [atk.attack_name, routes, str(ROUTE_COUNTS[atk.attack_name])])
		for route in _s._routes(atk):
			if not route.signature:
				errs.append("[②] '%s'의 길 하나가 signature가 아니다" % atk.attack_name)
	# ④ 주인이 일정의 첫 바퀴에서 머리 셋에 처음 서는 날(INFO). 장의 min_day는 가장 늦은 날 + 1 이상이어야 한다(T237이 건다).
	var schedule := load(Session.SCHEDULE_PATH) as DaySchedule
	var latest := 0
	for path in _distinct_values(owners):
		var seen: int = _story._first_seen(schedule, path)
		print("  INFO T253 주인 %s 처음 서는 날 %d" % [path.get_file(), seen])
		latest = maxi(latest, seen)
	print("  INFO T253 빌린 손 주인의 가장 늦은 날 %d → 4 · 5장의 min_day는 %d 이상" % [latest, latest + 1])
	if latest <= 0:
		errs.append("[④] 주인이 첫 바퀴의 머리 셋에 한 번도 서지 않는다")
	# ⑤ 빌린 손이 아닌 상대끼리는 고유 이름이 겹치지 않고, 그들의 owners()는 비었다(방향이 있다 — 1757).
	var by_name := {}
	for path in Borrowed.opponent_paths():
		if Borrowed.BORROWERS.has(path):
			continue
		var opp := _load_opponent(path)
		if not Borrowed.owners(opp).is_empty():
			errs.append("[⑤] 빌린 손이 아닌 %s의 owners()가 비어 있지 않다" % path.get_file())
		for attack_name in Borrowed.signature_names(opp):
			var holders: Array = by_name.get(attack_name, [])
			holders.append(path)
			by_name[attack_name] = holders
	for attack_name: String in by_name:
		if (by_name[attack_name] as Array).size() > 1:
			errs.append("[⑤] 고유 공격 '%s'가 빌린 손이 아닌 상대 %d명에게 있다 %s" % [attack_name, (by_name[attack_name] as Array).size(), str(by_name[attack_name])])
	# ⑥ 시험 사본.
	var sample: AttackData = null
	for atk in bast.attacks:
		if atk.signature:
			sample = atk
			break
	if sample == null or not owners.has(sample.attack_name):
		errs.append("[⑥] 시험할 고유 공격이 없다")
		return _ok(errs)
	var sample_owner: String = String(owners[sample.attack_name])
	var renamed := sample.duplicate() as AttackData
	renamed.attack_name = "없는 검술"
	if not Borrowed.owner_paths(renamed.attack_name).is_empty() or _owner_diffs(renamed, sample_owner).is_empty():
		errs.append("[⑥] 주인이 없는 사본(이름을 바꾼)을 못 잡는다")
	var bent := sample.duplicate() as AttackData
	bent.tell_time += 0.1
	if _owner_diffs(bent, sample_owner).is_empty():
		errs.append("[⑥] 판정 값이 하나 다른 사본(예비 +0.1)을 못 잡는다")
	var heavy := sample.duplicate() as AttackData
	heavy.weight = sample.weight + 4.0
	if not _owner_diffs(heavy, sample_owner).is_empty():
		errs.append("[⑥] 가중치만 다른 사본이 견줌을 못 지난다(가중치는 그의 가방 몫이다)")
	var dressed := sample.duplicate() as AttackData
	dressed.pose_color = Color(0.1, 0.1, 0.1, 1.0)
	if not _owner_diffs(dressed, sample_owner).is_empty():
		errs.append("[⑥] 색만 다른 사본이 견줌을 못 지난다")
	# 방향: 목록 밖의 상대(바르톨로)는 owners()가 비고, assume_borrower로만 찾는다.
	var bartolo := _load_opponent(BARTOLO_PATH)
	if not Borrowed.owners(bartolo).is_empty() or Borrowed.owners(bartolo, true).is_empty():
		errs.append("[⑥] 목록(BORROWERS) 밖의 상대는 owners()가 비고, assume_borrower로만 찾아야 한다")
	return _ok(errs)


## 주인 파일의 어느 단의 같은 이름 고유 공격과 글자까지 같으면 빈 목록, 아니면 가장 가까운 후보의 차이. 주인의 단에 그 이름이 없으면 한 줄.
func _owner_diffs(atk: AttackData, owner_path: String) -> Array[String]:
	var owner_opp := _load_opponent(owner_path)
	if owner_opp == null:
		return ["주인 %s를 읽지 못했다" % owner_path]
	var best: Array[String] = []
	var tried := 0
	for cand in Borrowed.tier_attacks(owner_opp):
		if not cand.signature or cand.attack_name != atk.attack_name:
			continue
		tried += 1
		var found: Array[String] = []
		_f._compare(cand, atk, atk.attack_name, found, _skip())
		if found.is_empty():
			return []
		if tried == 1 or found.size() < best.size():
			best = found
	if tried == 0:
		return ["주인 %s의 어느 단에도 '%s'가 없다" % [owner_path.get_file(), atk.attack_name]]
	return best


func _distinct_values(map: Dictionary) -> Array[String]:
	var out: Array[String] = []
	for key in map:
		var value := String(map[key])
		if not out.has(value):
			out.append(value)
	out.sort()
	return out


# ================================================================ T254 길 표와 비율

func t254_route_table() -> String:
	var errs: Array[String] = []
	var bast := _load_opponent(BASTIANO_PATH)
	var bartolo := _load_opponent(BARTOLO_PATH)
	var agostino := _load_opponent(AGOSTINO_PATH)
	var weapon := load(WEAPON_PATH) as WeaponData
	if bast == null or bartolo == null or agostino == null or weapon == null:
		return "상대 · 무기 파일이 로드되지 않는다"
	# ① 단마다 route, · ratio, 줄(여유 열은 바닥과 상관없이 그대로). ② 비율의 기준 · 바닥의 값.
	if absf(Borrowed.HAND_FLOOR - DisarmCondition.new().min_margin) > 0.00001:
		errs.append("[②] HAND_FLOOR %.2f가 DisarmCondition의 기본 min_margin %.2f와 다르다" % [Borrowed.HAND_FLOOR, DisarmCondition.new().min_margin])
	var tier0_rows: Array[Dictionary] = []
	for k in bast.tier_count():
		var rows := Borrowed.route_rows(bast, k, weapon)
		if k == 0:
			tier0_rows = rows
		for row in rows:
			print(Borrowed.route_line(row))
		var summary := Borrowed.ratios(rows)
		print(Borrowed.ratio_line(k, summary))
		var label := "%d단" % (k + 1)
		var want_cards := 0
		for atk in bast.at_tier(k).attacks:
			want_cards += Borrowed.cards_of(atk, bast.attack_bag_sets)
		if int(summary["cards"]) != want_cards:
			errs.append("[① %s] 장 합 %d (기대 %d)" % [label, int(summary["cards"]), want_cards])
		if float(summary["hand"]) < 0.5 - NEAR:
			errs.append("[② %s] hand %.3f (기준 0.5 이상)" % [label, float(summary["hand"])])
		if k > 0:
			if float(summary["chance"]) < 0.5 - NEAR:
				errs.append("[② %s] chance %.3f (기준 0.5 이상)" % [label, float(summary["chance"])])
			if float(summary["chance"]) > float(summary["hand"]) + NEAR:
				errs.append("[② %s] chance %.3f가 hand %.3f보다 크다(기회는 손에 닿음 안이다)" % [label, float(summary["chance"]), float(summary["hand"])])
	# ③ 눈금 맞춤: 받아넘긴 빈틈 열이 R04 · 042의 수와 같다(바르톨로 2단 — 이어 베기 1.20 · 세 번 베기 1.60은 이 단의 값).
	var b_rows := Borrowed.route_rows(bartolo, 1, weapon)
	_expect_recoveries(errs, "바르톨로 2단", b_rows, "찌르기", 0.0, 0.85, &"short")
	_expect_recoveries(errs, "바르톨로 2단", b_rows, "왼쪽 베기", 0.55, 1.40, &"disarm")
	_expect_recoveries(errs, "바르톨로 2단", b_rows, "이어 베기", 1.20, 2.05, &"disarm")
	_expect_recoveries(errs, "바르톨로 2단", b_rows, "세 번 베기", 1.60, 2.45, &"disarm")
	_expect_recoveries(errs, "아고스티노 1단", Borrowed.route_rows(agostino, 0, weapon), "엇박 찌르기", 0.55, 1.40, &"disarm")
	# ④ 갈래 · 바닥의 표본.
	for row in tier0_rows:
		if int(row["atk_i"]) >= 0 and row["name"] == "휩쓸기":
			if row["outcome"] != &"none" or not bool(row["reach"]) or absf(float(row["margin_block"]) - 0.90) > NEAR:
				errs.append("[④] 휩쓸기 길 %d: %s · 손에 닿음 %s · 막음 여유 %.2f (기대 none · 닿음 · 0.90)" % [int(row["route"]), row["outcome"], row["reach"], float(row["margin_block"])])
		if int(row["atk_i"]) >= 0 and row["name"] == "치고 빠지기":
			if absf(float(row["margin_block"]) - 0.30) > NEAR or absf(float(row["margin_parry"]) - 1.15) > NEAR or not bool(row["reach"]) or row["outcome"] != &"disarm":
				errs.append("[④] 치고 빠지기 길 %d: 막음 %.2f · 받아넘김 %.2f · %s (기대 0.30 · 1.15 · 닿음 · disarm)" % [int(row["route"]), float(row["margin_block"]), float(row["margin_parry"]), row["outcome"]])
		if int(row["atk_i"]) >= 0 and row["name"] == "찌르기":
			if absf(float(row["margin_parry"]) - 0.15) > NEAR or bool(row["reach"]) or row["outcome"] != &"short" or not bool(row["thin"]):
				errs.append("[④] 기본 찌르기: 받아넘김 %.2f · 닿음 %s · %s · thin %s (기대 0.15 · 안 닿음 · short · thin)" % [float(row["margin_parry"]), row["reach"], row["outcome"], row["thin"]])
	var chain_root: AttackData = _f._find_named(bast.at_tier(1).attacks, "이어 베기")
	if chain_root == null:
		errs.append("[④] 2단에 이어 베기가 없다")
	else:
		var plain := chain_root.duplicate() as AttackData
		var no_variants: Array[Resource] = []
		plain.variants = no_variants
		var base_rows := _sample_rows(bast, weapon, plain)
		_expect_outcome(errs, "송곳 없는 이어 베기", base_rows, &"disarm")
		var cover_sword_side := plain.duplicate() as AttackData
		var sword_cols: Array[int] = [bast.sword_side]
		cover_sword_side.cover_columns = sword_cols
		_expect_outcome(errs, "송곳 c[칼 쪽]", _sample_rows(bast, weapon, cover_sword_side), &"miss")
		var cover_other := plain.duplicate() as AttackData
		var other_cols: Array[int] = [2]
		cover_other.cover_columns = other_cols
		_expect_outcome(errs, "송곳 c[2]", _sample_rows(bast, weapon, cover_other), &"disarm")
		var feinted := plain.duplicate() as AttackData
		var fake := Borrowed.strikes_of(plain)[1].duplicate() as AttackData
		fake.feint = true
		var fake_steps: Array[Resource] = [fake]
		feinted.chain = fake_steps
		var fake_rows := _sample_rows(bast, weapon, feinted)
		_expect_outcome(errs, "헛손질 길(속지 않으면)", fake_rows, &"disarm")
		var fake_row := _row_named(fake_rows, "이어 베기")
		if fake_row.is_empty() or not String(fake_row["mark"]).contains("feint"):
			errs.append("[④] 헛손질 길의 표지에 feint가 없다")
	# ⑤ 시험용 의뢰 둘.
	_check_fixtures(errs)
	# ⑥ 가중치 · 장 수.
	for k in bast.tier_count():
		for atk in bast.at_tier(k).attacks:
			if atk.weight < 1.0 or absf(atk.weight - roundf(atk.weight)) > 0.00001:
				errs.append("[⑥ %d단] '%s'의 가중치 %.2f (정수 · 1 이상이어야 한다)" % [k + 1, atk.attack_name, atk.weight])
	var probe := Borrowed.strikes_of(Borrowed.tier_attacks(bast)[0])[0].duplicate() as AttackData
	var cards_probe := {0.5: 1, 1.0: 1, 1.5: 2, 0.0: 0, 3.0: 3}
	for weight: float in cards_probe:
		probe.weight = weight
		var got := Borrowed.cards_of(probe, 1)
		if got != int(cards_probe[weight]):
			errs.append("[⑥] 가중치 %.1f의 장 수 %d (기대 %d)" % [weight, got, int(cards_probe[weight])])
	var doubled := bast.duplicate() as OpponentData
	doubled.attack_bag_sets = 2
	var base_cards := int(Borrowed.ratios(tier0_rows)["cards"])
	var double_cards := int(Borrowed.ratios(Borrowed.route_rows(doubled, 0, weapon))["cards"])
	if double_cards != base_cards * 2:
		errs.append("[⑥] attack_bag_sets 2의 장 합 %d (기대 %d)" % [double_cards, base_cards * 2])
	return _ok(errs)


func _row_named(rows: Array[Dictionary], attack_name: String) -> Dictionary:
	for row in rows:
		if int(row["atk_i"]) >= 0 and row["name"] == attack_name:
			return row
	return {}


## 한 이름의 모든 길이 막은 빈틈 · 받아넘긴 빈틈 · 기회 갈래(비면 &"" — 안 봄)와 같다.
func _expect_recoveries(errs: Array[String], who: String, rows: Array[Dictionary], attack_name: String, block: float, parried: float, outcome: StringName) -> void:
	var seen := 0
	for row in rows:
		if int(row["atk_i"]) < 0 or row["name"] != attack_name:
			continue
		seen += 1
		if absf(float(row["block_rec"]) - block) > NEAR or absf(float(row["parry_rec"]) - parried) > NEAR:
			errs.append("[③] %s %s 길 %d: 막은 %.2f · 받아넘긴 %.2f (기대 %.2f · %.2f)" % [who, attack_name, int(row["route"]), float(row["block_rec"]), float(row["parry_rec"]), block, parried])
		if outcome != &"" and row["outcome"] != outcome:
			errs.append("[③] %s %s 길 %d: 갈래 %s (기대 %s)" % [who, attack_name, int(row["route"]), row["outcome"], outcome])
	if seen == 0:
		errs.append("[③] %s에 '%s'가 없다" % [who, attack_name])


func _expect_outcome(errs: Array[String], label: String, rows: Array[Dictionary], outcome: StringName) -> void:
	var made := 0
	for row in rows:
		if int(row["atk_i"]) < 0:
			continue
		made += 1
		if row["outcome"] != outcome:
			errs.append("[④] %s: 갈래 %s (기대 %s)" % [label, row["outcome"], outcome])
	if made == 0:
		errs.append("[④] %s: 길이 없다" % label)


## 공격 하나만 가진 바스티아노의 사본으로 낸 1단의 길 표(시험 표본).
func _sample_rows(bast: OpponentData, weapon: WeaponData, root: AttackData) -> Array[Dictionary]:
	var copy := bast.duplicate() as OpponentData
	var list: Array[AttackData] = [root]
	copy.attacks = list
	return Borrowed.route_rows(copy, 0, weapon)


func _check_fixtures(errs: Array[String]) -> void:
	var hand := load(HAND_TRIAL_PATH) as Commission
	var disarm := load(DISARM_TRIAL_PATH) as Commission
	if hand == null or disarm == null:
		errs.append("[⑤] 시험용 의뢰를 읽지 못한다 (hand %s · disarm %s)" % [hand != null, disarm != null])
		return
	for commission in [hand, disarm]:
		if commission.opponent == null or commission.opponent.resource_path != BASTIANO_PATH:
			errs.append("[⑤] %s의 상대가 바스티아노가 아니다" % commission.resource_path.get_file())
		if commission.opponent_wears_hat:
			errs.append("[⑤] %s가 모자를 씌운다" % commission.resource_path.get_file())
		if commission.conditions.size() != 1:
			errs.append("[⑤] %s의 조건 %d개 (기대 1)" % [commission.resource_path.get_file(), commission.conditions.size()])
	if hand.opponent_posture_max != 7 or hand.opponent_recover_posture != 3:
		errs.append("[⑤] hand_trial의 자세 %d · %d (기대 7 · 3)" % [hand.opponent_posture_max, hand.opponent_recover_posture])
	if disarm.opponent_posture_max != 0 or disarm.opponent_recover_posture != 0:
		errs.append("[⑤] disarm_trial의 자세 %d · %d (기대 0 · 0)" % [disarm.opponent_posture_max, disarm.opponent_recover_posture])
	var part: TargetPartCondition = null
	if not hand.conditions.is_empty():
		part = hand.conditions[0] as TargetPartCondition
	if part == null or part.target_part != DuelTypes.Part.SWORD_HAND or part.graze_penalty != 10 or part.hit_penalty != 30:
		errs.append("[⑤] hand_trial의 조건이 칼 든 손 · 스침 10 · 유효타 30이 아니다")
	var undo: DisarmCondition = null
	if not disarm.conditions.is_empty():
		undo = disarm.conditions[0] as DisarmCondition
	if undo == null or undo.disarms_needed != 3 or absf(undo.min_margin - 0.5) > 0.00001 or undo.hit_penalty != 40 or undo.graze_penalty != 0:
		errs.append("[⑤] disarm_trial의 조건이 무장 해제 3 · 여유 0.5 · 유효타 40 · 스침 0이 아니다")
	var hits: Array[String] = []
	_mentions("res://data", "tests/fixtures/bastiano", hits)
	if not hits.is_empty():
		errs.append("[⑤] data/ 아래가 시험용 의뢰 경로를 가리킨다 %s" % str(hits))
	for commission in CommissionLibrary.load_tree(COMMISSION_DIR):
		if commission.resource_path.begins_with(FIXTURE_DIR):
			errs.append("[⑤] 시험용 의뢰가 의뢰 폴더의 검사에 든다 (%s)" % commission.resource_path)


func _mentions(dir: String, needle: String, hits: Array[String]) -> void:
	for sub in DirAccess.get_directories_at(dir):
		_mentions(dir.path_join(sub), needle, hits)
	for file in DirAccess.get_files_at(dir):
		var clean := file.trim_suffix(".remap")
		if not (clean.ends_with(".tres") or clean.ends_with(".tscn") or clean.ends_with(".gd")):
			continue
		if FileAccess.get_file_as_string(dir.path_join(file)).contains(needle):
			hits.append(dir.path_join(file))


# ================================================================ T255 연습 화면

func t255_practice() -> String:
	var errs: Array[String] = []
	var bast := _load_opponent(BASTIANO_PATH)
	if bast == null:
		return "opponent_10.tres가 로드되지 않는다"
	var trials := SelectScript.load_trials()
	var index := -1
	for i in trials.size():
		if trials[i].resource_path == BASTIANO_PATH:
			index = i
	if index < 0:
		return "load_trials()에 바스티아노가 없다"
	# ① 둘째 쪽의 다섯째 줄.
	if index != 9 or index < SelectScript.LIST_ROWS:
		errs.append("[①] 바스티아노 %d번째 칸 (기대 열째 — 둘째 쪽 다섯째)" % (index + 1))
	var entries := trials.size() + (1 if not SelectScript.load_spare_attacks().is_empty() else 0)
	var page_total := maxi(ceili(float(entries) / SelectScript.LIST_ROWS), 1)
	var want_picked := "%d/%d" % [floori(float(index) / SelectScript.LIST_ROWS) + 1, page_total]
	var want_rows := clampi(entries - SelectScript.LIST_ROWS, 0, SelectScript.LIST_ROWS)
	_select = (load(Session.SELECT_PATH) as PackedScene).instantiate()
	_tree.root.add_child(_select)
	_select.call("pick_opponent", index)
	var page := _select.find_child("OpponentPage", true, false) as Label
	if page == null or page.text != want_picked:
		errs.append("[①] 쪽 글 '%s' (기대 %s)" % [("없음" if page == null else page.text), want_picked])
	var rows := _select.find_children("OpponentPick*", "Button", true, false).size()
	if rows != want_rows:
		errs.append("[①] 둘째 쪽의 상대 줄 %d개 (기대 %d)" % [rows, want_rows])
	var row := _select.find_child("OpponentPick%d" % index, true, false) as Button
	if row == null or row.text != "바스티아노 · 빌린 손" or not row.button_pressed:
		errs.append("[①] OpponentPick%d가 '바스티아노 · 빌린 손'의 눌린 줄이 아니다 (%s)" % [index, "없음" if row == null else row.text])
	var head := _select.find_child("TrialHead", true, false)
	var head_texts: Array[String] = []
	if head != null:
		for label in head.find_children("*", "Label", true, false):
			head_texts.append((label as Label).text)
	if not head_texts.has("바스티아노") or not head_texts.has(STYLE_NAME):
		errs.append("[①] TrialHead의 글 %s에 '바스티아노'와 '빌린 손'이 없다" % str(head_texts))
	# ② 단 고르기 셋 · 자유 결투 · 단마다 패턴 버튼 = 그 단의 고유 공격 수 · ③ 막는 법.
	var pick := _select.find_child("StyleTierPick", true, false) as OptionButton
	if pick == null or pick.item_count != 4:
		errs.append("[②] StyleTierPick의 항목 %s (기대 4)" % ("없음" if pick == null else str(pick.item_count)))
	for k in bast.tier_count():
		if pick != null:
			pick.item_selected.emit(k)
		_check_tier_screen(errs, bast, k)
	# ④ 자유 결투의 상대와 몸.
	_free_select()
	var duel: Node = (load(DUEL_PATH) as PackedScene).instantiate()
	duel.set("practice_opponent", bast)
	duel.set("mouse_aim_enabled", false)
	duel.set("rng_seed", 1)
	_tree.root.add_child(duel)
	var core: DuelCore = duel.get("core")
	if core == null or core.opponent_data == null:
		errs.append("[④] 결투 씬이 코어를 만들지 못했다")
	else:
		var used := core.opponent_data
		if used.display_name != "바스티아노" or used.art == null or used.art.resource_path != BASTIANO_ART_PATH:
			errs.append("[④] 자유 결투의 상대 %s · 몸 %s (기대 바스티아노 · 제 몸)" % [used.display_name, "없음" if used.art == null else used.art.resource_path])
	duel.free()
	return _ok(errs)


func _check_tier_screen(errs: Array[String], bast: OpponentData, k: int) -> void:
	var label := "%d단" % (k + 1)
	var tiered := bast.at_tier(k)
	var signatures := 0
	for atk in tiered.attacks:
		if atk.signature:
			signatures += 1
	var drills := _select.find_children("PatternDrill*", "Button", true, false).size()
	if drills != mini(signatures, SelectScript.DRILL_MAX):
		errs.append("[② %s] PatternDrill %d개 (기대 %d)" % [label, drills, mini(signatures, SelectScript.DRILL_MAX)])
	var free_duels := _select.find_children("TrialDuel*", "Button", true, false)
	if free_duels.size() != 1 or (free_duels[0] as Button).text != "자유 결투":
		errs.append("[② %s] 자유 결투 버튼 %d개" % [label, free_duels.size()])
	if _select.find_child("SlashDrill", true, false) != null:
		errs.append("[② %s] 바스티아노에게 SlashDrill이 있다" % label)
	var help_node := _select.find_child("PatternHelp", true, false) as Label
	if help_node == null:
		errs.append("[③ %s] PatternHelp가 없다" % label)
		return
	var text := help_node.text
	var made := SelectScript.help_text(tiered, tiered.attacks)
	var lines := SelectScript.help_lines(made)
	print("  INFO T255 바스티아노 %s 막는 법 %d줄 (한도 %d)" % [label, lines, SelectScript.HELP_LINES])
	if text != made:
		errs.append("[③ %s] 화면의 막는 법이 help_text와 다르다" % label)
	if lines > SelectScript.HELP_LINES:
		errs.append("[③ %s] 막는 법 %d줄 (한도 %d) — 결정 1744의 '떨어질 때'로 손 하나를 뺀다" % [label, lines, SelectScript.HELP_LINES])
	var withdraw_head := DuelHud.HELP_WITHDRAW.trim_prefix(" · ").split("%s")[0]
	var has := {
		"높이": _f._help_has(text, DuelHud.HELP_HEIGHT),
		"휩쓸기": _f._help_has(text, DuelHud.HELP_SWEEP),
		"빠지기": text.contains(withdraw_head),
		"이어 치기": _f._help_has(text, DuelHud.HELP_CHAIN),
		"엇박": _f._help_has(text, DuelHud.HELP_BEAT),
		"뛰어들기": _f._help_has(text, DuelHud.HELP_DIVE),
		"송곳": _f._help_has(text, DuelHud.HELP_COVER),
		"헛손질": _f._help_has(text, DuelHud.HELP_FEINT),
	}
	# 1단은 휩쓸기 · 빠지기, 2 · 3단은 이어 치기 · 엇박, 4단은 이어 치기 · 빠지기(엇박이 빠진다 — 결정 3110)이고 높이는 늘 선다. 그 밖의 줄(뛰어들기 · 송곳 · 헛손질)은 이 단에 없다.
	var want := {
		"높이": true, "휩쓸기": k == 0, "빠지기": k == 0 or k == 3, "이어 치기": k > 0, "엇박": k == 1 or k == 2,
		"뛰어들기": false, "송곳": false, "헛손질": false,
	}
	for key: String in want:
		if bool(has[key]) != bool(want[key]):
			errs.append("[③ %s] 막는 법의 '%s' 줄이 %s (기대 %s)" % [label, key, "있다" if bool(has[key]) else "없다", "있음" if bool(want[key]) else "없음"])



# ================================================================ T256 그림 데이터(계획 069b, 결정 1790)

const BAS_ART_DIR := "res://assets/art/opponents/bastiano/"
## 스물한 장의 크기(파츠는 P1a 시트, 팔은 A1b 시트 — 자르기의 출력).
const BAS_ART_SIZES := {
	"head": Vector2i(164, 185), "head_oops": Vector2i(164, 185), "head_dizzy": Vector2i(164, 185), "hat": Vector2i(234, 79),
	"feather": Vector2i(134, 69), "torso": Vector2i(233, 553), "legs": Vector2i(168, 429), "arm": Vector2i(73, 227),
	"hand": Vector2i(75, 66), "sword": Vector2i(127, 426), "arm_up_sword": Vector2i(153, 551), "arm_up": Vector2i(114, 306),
	"arm_up_fist": Vector2i(133, 109), "arm_thrust": Vector2i(146, 131), "arm_thrust_fist": Vector2i(146, 236),
	"arm_thrust_sword": Vector2i(267, 277), "arm_thrust_blade": Vector2i(61, 47), "arm_aim": Vector2i(133, 266),
	"arm_aim_fist": Vector2i(133, 180), "arm_aim_sword": Vector2i(207, 203), "arm_aim_blade": Vector2i(88, 84),
}
## 몸의 값의 한계(계획 069b "몸의 값").
const BAS_MIN_NECK_Y := -212.0
const BAS_MAX_NECK_Y := -204.0
const BAS_MIN_BARE_TOP := 326.0
const BAS_MAX_BARE_TOP := 340.0
const BAS_MIN_HEAD_MID := 252.0
const BAS_MAX_HAT_TOP := 355.0
const BAS_MIN_FOOT := 206.0
const BAS_MAX_FOOT := 220.0
const BAS_MIN_HEIGHT := 528.0
const BAS_MAX_HEIGHT := 562.0
const BAS_MIN_SMALLER := 4
const BAS_MIN_LARGER := 1
const BAS_MIN_LEGS_JOINT_Y := 12.0
## 망토 끝이 데이터에서도 보인다: 몸통 그림이 골반 아래로 100 이상 내려간다.
const BAS_MIN_TORSO_BELOW := 100.0


func t256_bastiano_art() -> String:
	var errs: Array[String] = []
	var bartolo := _load_opponent(BARTOLO_PATH)
	var bast := _load_opponent(BASTIANO_PATH)
	if bast == null or bast.art == null or bartolo == null or bartolo.art == null:
		return "opponent_10.tres나 그 그림이 없음"
	var art: OpponentArt = bast.art
	if art.resource_path != BASTIANO_ART_PATH:
		errs.append("그림 데이터 %s (기대 %s)" % [art.resource_path, BASTIANO_ART_PATH])
	if art == bartolo.art:
		errs.append("바르톨로의 그림을 빌려 쓴다")
	_bas_check_files(errs, art, bartolo.art)
	_bas_check_arms(errs, art, bartolo.art, bast)
	_bas_check_body(errs, art, bartolo.art)
	return _ok(errs)


func _bas_check_files(errs: Array[String], art: OpponentArt, bartolo_art: OpponentArt) -> void:
	for part_name: String in Fourth.ART_PARTS:
		var part := art.get(part_name) as PartArt
		if part == null or part.texture == null or not part.texture.resource_path.begins_with(BAS_ART_DIR):
			errs.append("그림 %s: 없거나 바스티아노의 폴더가 아님" % part_name)
		elif part.units_per_px.x <= 0.0 or part.units_per_px.y <= 0.0:
			errs.append("그림 %s: units_per_px %s" % [part_name, part.units_per_px])
	for file: String in BAS_ART_SIZES:
		var tex := load(BAS_ART_DIR + file + ".png") as Texture2D
		if tex == null or Vector2i(tex.get_size()) != BAS_ART_SIZES[file]:
			errs.append("%s.png의 크기 %s (기대 %s)" % [file, Vector2i(tex.get_size()) if tex != null else Vector2i.ZERO, BAS_ART_SIZES[file]])
	if art.arm_arts.size() != bartolo_art.arm_arts.size():
		errs.append("따로 그린 팔 %d개 (바르톨로 %d개)" % [art.arm_arts.size(), bartolo_art.arm_arts.size()])


func _bas_check_arms(errs: Array[String], art: OpponentArt, bartolo_art: OpponentArt, bast: OpponentData) -> void:
	if art.sword == null or art.sword.tip.x < 0.0 or art.sword.tip.y < 0.0:
		errs.append("칼 그림의 tip이 비었다")
	for i in mini(art.arm_arts.size(), bartolo_art.arm_arts.size()):
		var mine: ArmArt = art.arm_arts[i]
		var his: ArmArt = bartolo_art.arm_arts[i]
		if mine.key != his.key or not is_equal_approx(mine.rotation_deg, his.rotation_deg) or mine.layers.size() != his.layers.size():
			errs.append("팔 %s: 키·회전·층 수가 바르톨로(%s)와 다름" % [mine.key, his.key])
			continue
		for k in mine.layers.size():
			var layer: ArmLayer = mine.layers[k]
			if layer.part != his.layers[k].part or layer.texture == null or not layer.texture.resource_path.begins_with(BAS_ART_DIR):
				errs.append("팔 %s 층 %d: part·그림이 어긋남" % [mine.key, k])
			elif (layer.part == 4) != (layer.outline.size() >= 6):
				errs.append("팔 %s 층 %d: 주먹의 윤곽선이 없거나 주먹이 아닌데 있음" % [mine.key, k])
			else:
				_bas_outline_inside(errs, "팔 %s 층 %d" % [mine.key, k], layer.outline, layer.texture)
		# 칼끝이 있는 층: 들어올린 팔은 칼 층(첫째), 찌르기 · 조준은 날 층(끝)이다.
		var tip_layer: ArmLayer = mine.layers[0] if mine.key == &"armUp" else mine.layers[mine.layers.size() - 1]
		if tip_layer.tip.x < 0.0 or tip_layer.tip.y < 0.0:
			errs.append("팔 %s: 칼끝 층의 tip이 비었다" % mine.key)
	if art.hand == null or art.hand.outline.size() < 6:
		errs.append("손의 윤곽선이 없음")
	else:
		_bas_outline_inside(errs, "손", art.hand.outline, art.hand.texture)
	var have: Array[StringName] = [&"Arm"]
	for arm_art in art.arm_arts:
		have.append(arm_art.key)
	var poses: Array[PoseData] = [bast.idle_pose, bast.stagger_pose, bast.complacent_pose]
	var all_attacks: Array[AttackData] = []
	_bas_gather(bast.attacks, all_attacks)
	for tier in bast.tiers:
		_bas_gather(tier.attacks, all_attacks)
	for habit in bast.habits:
		if habit.response != null:
			_bas_gather([habit.response], all_attacks)
	for atk in all_attacks:
		poses.append(atk.tell_pose)
		poses.append(atk.strike_pose)
	for pose in poses:
		if pose != null and not have.has(pose.arm_art):
			errs.append("포즈의 팔 그림 열쇠 %s가 그의 그림에 없음" % pose.arm_art)


func _bas_gather(list: Array, out: Array[AttackData]) -> void:
	for item in list:
		var atk := item as AttackData
		if atk == null:
			continue
		out.append(atk)
		_bas_gather(atk.chain, out)
		_bas_gather(atk.variants, out)


func _bas_outline_inside(errs: Array[String], label: String, outline: PackedVector2Array, tex: Texture2D) -> void:
	if tex == null:
		return
	var size := Vector2(tex.get_size())
	for p in outline:
		if p.x < 0.0 or p.y < 0.0 or p.x > size.x or p.y > size.y:
			errs.append("%s: 윤곽선의 점 %s가 그림 %s 밖" % [label, p, size])
			return


func _bas_torso_below(art: OpponentArt) -> float:
	return (float(art.torso.texture.get_height()) - art.torso.joint.y) * art.torso.units_per_px.y


func _bas_check_body(errs: Array[String], art: OpponentArt, bartolo_art: OpponentArt) -> void:
	if art.neck.y < BAS_MIN_NECK_Y or art.neck.y > BAS_MAX_NECK_Y:
		errs.append("neck.y %.1f (기대 %.0f~%.0f)" % [art.neck.y, BAS_MIN_NECK_Y, BAS_MAX_NECK_Y])
	if art.legs == null or art.legs.texture == null or art.torso == null or art.torso.texture == null or art.hat == null or art.head == null:
		errs.append("다리·몸통·모자·머리 그림 가운데 빈 것이 있다")
		return
	var hat_top: float = _f._hat_top(art)
	var hat_limit: float = minf(_f._hat_top(bartolo_art), BAS_MAX_HAT_TOP)
	var foot: float = _f._foot_tip(art)
	var joint_y: float = art.legs.joint.y * art.legs.units_per_px.y
	var below: float = _bas_torso_below(art)
	if hat_top > hat_limit + 0.01:
		errs.append("모자 쓴 꼭대기 %.2f (바르톨로의 값 %.2f와 %.0f 이하여야 한다)" % [hat_top, _f._hat_top(bartolo_art), BAS_MAX_HAT_TOP])
	for head_part: PartArt in [art.head, art.head_oops, art.head_dizzy]:
		if head_part == null:
			errs.append("머리 셋 가운데 빈 것이 있다")
			continue
		var top: float = _f._bare_top(art, head_part)
		var mid: float = top - head_part.joint.y * head_part.units_per_px.y / 2.0
		if top < BAS_MIN_BARE_TOP - 0.01 or top > BAS_MAX_BARE_TOP + 0.01:
			errs.append("모자 없는 꼭대기 %.2f (기대 %.0f~%.0f)" % [top, BAS_MIN_BARE_TOP, BAS_MAX_BARE_TOP])
		if mid < BAS_MIN_HEAD_MID - 0.01:
			errs.append("머리 가운데의 자 %.2f (%.0f 이상이어야 한다)" % [mid, BAS_MIN_HEAD_MID])
	if foot < BAS_MIN_FOOT - 0.01 or foot > BAS_MAX_FOOT + 0.01:
		errs.append("발끝 %.2f (기대 %.0f~%.0f)" % [foot, BAS_MIN_FOOT, BAS_MAX_FOOT])
	if joint_y < BAS_MIN_LEGS_JOINT_Y:
		errs.append("다리 관절의 높이 %.2f (%.0f 이상이어야 윗선이 옷자락 뒤에 숨는다)" % [joint_y, BAS_MIN_LEGS_JOINT_Y])
	if below < BAS_MIN_TORSO_BELOW - 0.01:
		errs.append("몸통 그림의 골반 아래 길이 %.2f (%.0f 이상 — 망토 끝까지)" % [below, BAS_MIN_TORSO_BELOW])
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
		print("INFO T256: %s 키 %.1f · 몸통 그림의 골반 아래 %.1f" % [file.get_basename(), height, _bas_torso_below(opp.art)])
	print("INFO T256: 바스티아노 키 %.1f (작은 사람 %d · 큰 사람 %d) · 모자 쓴 꼭대기 %.1f · 발끝 %.1f · 다리 관절 %.1f · 몸통 그림의 골반 아래 %.1f" % [mine, smaller, larger, hat_top, foot, joint_y, below])
	if mine < BAS_MIN_HEIGHT - 0.01 or mine > BAS_MAX_HEIGHT + 0.01:
		errs.append("키 %.2f (기대 %.0f~%.0f)" % [mine, BAS_MIN_HEIGHT, BAS_MAX_HEIGHT])
	if smaller < BAS_MIN_SMALLER:
		errs.append("키 %.2f보다 작은 사람 %d명 (%d명 이상이어야 한다)" % [mine, smaller, BAS_MIN_SMALLER])
	if larger < BAS_MIN_LARGER:
		errs.append("키 %.2f보다 큰 사람 %d명 (%d명 이상이어야 한다)" % [mine, larger, BAS_MIN_LARGER])
