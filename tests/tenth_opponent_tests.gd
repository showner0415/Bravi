extends RefCounted
## T252 · T253 · T255: 열째 상대 바스티아노(계획 069, 결정 1740~1757). 데이터의 틀 · 빌린 손의 주인 · 연습 화면.
## 그의 길은 아는 손이다: 고유 공격 하나하나가 다른 상대(주인) 하나의 고유 공격과 판정 값이 같고 색만 쪽빛이다(가중치는 그의 가방 몫이라 견줌 밖 — 결정 1743).
## 몸은 바르톨로의 그림이다(069b까지). 로드한 자원은 고치지 않는다(사본만). T254(길 표 · 비율)는 C2가 더한다.
## 막는 법의 줄 한도(4줄) 때문에 1단의 뛰어드는 찌르기와 2 · 3단의 송곳 가림은 넣지 않았다(결정 1744 "떨어질 때" — 줄이 감겨 넘친다. BACKLOG 069-4).

const Fourth := preload("res://tests/fourth_opponent_tests.gd")
const Style := preload("res://tests/style_tests.gd")
const Story := preload("res://tests/story_tests.gd")
const Borrowed := preload("res://tests/borrowed_hands.gd")
const SelectScript := preload("res://scripts/commission/commission_select.gd")
const Session := preload("res://scripts/game_session.gd")

const BASTIANO_PATH := "res://data/opponents/opponent_10.tres"
const BARTOLO_PATH := "res://data/opponents/opponent_01.tres"
const BARTOLO_ART_PATH := "res://data/opponents/bartolo_art.tres"
const WEAPON_PATH := "res://data/weapons/rapier.tres"
const DUEL_PATH := "res://scenes/duel/duel.tscn"
const COMMISSION_DIR := "res://data/commissions"
const STYLE_NAME := "빌린 손"
## 고유 색(결정 1742): 쪽빛.
const SIG_COLOR := Color(0.22, 0.14, 0.58, 1.0)
const FROM_DAYS: Array[int] = [17, 23]
## 단마다의 공격 이름(결정 1744). 순서는 상관없다.
const TIER_NAMES := [
	["찌르기", "왼쪽 베기", "오른쪽 베기", "휩쓸기", "치고 빠지기"],
	["찌르기", "왼쪽 베기", "오른쪽 베기", "이어 베기", "세 번 베기", "층층 찌르기", "엇박 찌르기"],
	["찌르기", "왼쪽 베기", "오른쪽 베기", "이어 베기", "세 번 베기", "층층 찌르기", "엇박 찌르기", "겹찌르기"],
]
## 고유 공격 이름 -> 주인 상대의 파일(결정 1744).
const OWNER_FILES := {
	"휩쓸기": "opponent_02.tres", "치고 빠지기": "opponent_07.tres", "이어 베기": "opponent_01.tres",
	"세 번 베기": "opponent_01.tres", "층층 찌르기": "opponent_04.tres", "엇박 찌르기": "opponent_05.tres",
}
## 그 이름의 길 수(뿌리 + 변주).
const ROUTE_COUNTS := {"휩쓸기": 3, "치고 빠지기": 2, "이어 베기": 2, "세 번 베기": 2, "층층 찌르기": 3, "엇박 찌르기": 2}
## 고유 색의 문턱 — tests/style_tests.gd t114_style_colors 덩어리 안에만 있어 같은 값으로 옮겼다(742 · 745 · 753 · 777행).
const MIN_STATE_DIST := 0.35
const MIN_HUE_GAP := 0.06
const MIN_OWN_DIST := 0.25

var _tree: SceneTree
var _f: Fourth = Fourth.new()
var _s: Style = Style.new()
var _story: Story = Story.new()
var _select: Node = null


func list(tree: SceneTree) -> Array:
	_tree = tree
	return [
		{"id": "T252", "name": "열째 상대: 이름 · 빌린 몸 · 단 셋, 판정 값이 바르톨로와 같다, 버릇 하나, T113의 한계, 쪽빛, 단마다의 공격 이름, 하루에는 서지 않는다", "fn": t252_tenth_opponent},
		{"id": "T253", "name": "빌린 손의 주인: 고유 공격마다 주인이 하나, 판정 값이 주인의 것과 같다(가중치 · 색 · 포즈 빼고), 방향 있는 빌림, 시험 사본", "fn": t253_borrowed_owners},
		{"id": "T255", "name": "연습 화면: 둘째 쪽 다섯째 줄, 단 고르기 셋, 패턴 버튼, 막는 법의 줄(4줄 안), 자유 결투의 상대와 빌린 몸", "fn": t255_practice},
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
	if bast.art == null or bast.art.resource_path != BARTOLO_ART_PATH:
		errs.append("몸이 바르톨로의 그림 데이터가 아니다 (%s)" % ("없음" if bast.art == null else bast.art.resource_path))
	if bast.tier_count() != 3 or bast.tiers.size() != FROM_DAYS.size():
		errs.append("단 %d개 (기대 3)" % bast.tier_count())
	else:
		for i in FROM_DAYS.size():
			if bast.tiers[i].from_day != FROM_DAYS[i]:
				errs.append("%d단의 날 %d (기대 %d)" % [i + 2, bast.tiers[i].from_day, FROM_DAYS[i]])
	if bast.tier_for_day(16) != 0 or bast.tier_for_day(17) != 1 or bast.tier_for_day(22) != 1 or bast.tier_for_day(23) != 2:
		errs.append("날이 단을 못 고른다 (16 → %d · 17 → %d · 22 → %d · 23 → %d)" % [bast.tier_for_day(16), bast.tier_for_day(17), bast.tier_for_day(22), bast.tier_for_day(23)])
	if bast.style_label(1) != "바스티아노 · 빌린 손" or bast.style_label(17) != "바스티아노 · 빌린 손 2단" or bast.style_label(99) != "바스티아노 · 빌린 손 3단":
		errs.append("style_label '%s' · '%s' · '%s'" % [bast.style_label(1), bast.style_label(17), bast.style_label(99)])
	var users: Array[String] = []
	for commission in CommissionLibrary.load_tree(COMMISSION_DIR):
		if commission.opponent != null and commission.opponent.resource_path == BASTIANO_PATH:
			users.append(commission.resource_path.get_file())
	if not users.is_empty():
		errs.append("바스티아노를 거는 의뢰가 있다 %s (069는 하루 · 의뢰에 세우지 않는다 — 070이 서면 이 줄을 고친다)" % str(users))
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
		if ROUTE_COUNTS.has(atk.attack_name) and routes != int(ROUTE_COUNTS[atk.attack_name]):
			errs.append("[②] '%s'의 길 %d개 (기대 %d)" % [atk.attack_name, routes, int(ROUTE_COUNTS[atk.attack_name])])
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
	_select = (load(Session.SELECT_PATH) as PackedScene).instantiate()
	_tree.root.add_child(_select)
	_select.call("pick_opponent", index)
	var page := _select.find_child("OpponentPage", true, false) as Label
	if page == null or page.text != "2/2":
		errs.append("[①] 쪽 글 '%s' (기대 2/2)" % ("없음" if page == null else page.text))
	var rows := _select.find_children("OpponentPick*", "Button", true, false).size()
	if rows != maxi(entries - SelectScript.LIST_ROWS, 0):
		errs.append("[①] 둘째 쪽의 상대 줄 %d개 (기대 %d)" % [rows, maxi(entries - SelectScript.LIST_ROWS, 0)])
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
	if pick == null or pick.item_count != 3:
		errs.append("[②] StyleTierPick의 항목 %s (기대 3)" % ("없음" if pick == null else str(pick.item_count)))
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
		if used.display_name != "바스티아노" or used.art == null or used.art.resource_path != BARTOLO_ART_PATH:
			errs.append("[④] 자유 결투의 상대 %s · 몸 %s (기대 바스티아노 · 바르톨로의 몸)" % [used.display_name, "없음" if used.art == null else used.art.resource_path])
	duel.free()
	print("  INFO T255 바스티아노의 몸은 아직 빌린 몸이다(069b가 제 그림으로 바꾼다)")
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
	# 1단은 휩쓸기 · 빠지기, 2 · 3단은 이어 치기 · 엇박이 서고 높이는 늘 선다. 그 밖의 줄(뛰어들기 · 송곳 · 헛손질)은 이 단에 없다.
	var want := {
		"높이": true, "휩쓸기": k == 0, "빠지기": k == 0, "이어 치기": k > 0, "엇박": k > 0,
		"뛰어들기": false, "송곳": false, "헛손질": false,
	}
	for key: String in want:
		if bool(has[key]) != bool(want[key]):
			errs.append("[③ %s] 막는 법의 '%s' 줄이 %s (기대 %s)" % [label, key, "있다" if bool(has[key]) else "없다", "있음" if bool(want[key]) else "없음"])
