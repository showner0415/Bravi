extends RefCounted
## T221~T224: 상대의 휘두름과 칼끝(계획 R02c 1부) — 칼끝 데이터 / 휘두름의 포즈 / 갈래와 그림의 이음 / 칼끝과 읽기 층.
## 뷰는 상태를 손으로 놓고 update_view를 직접 부른다(프레임을 돌리지 않는다). 궤적의 수명은 T207이 본다.

const States := preload("res://tests/opponent_states.gd")
const DT := preload("res://scripts/duel/duel_types.gd")
const CommissionSelect := preload("res://scripts/commission/commission_select.gd")

const WEAPON_PATH := "res://data/weapons/rapier.tres"
const VIEW_PATH := "res://scenes/duel/opponent_view.tscn"
const SWING_PATH := "res://data/swing_motion.tres"
const OPPONENT_PATHS: Array[String] = [
	"res://data/opponents/opponent_01.tres", "res://data/opponents/opponent_02.tres",
	"res://data/opponents/opponent_03.tres", "res://data/opponents/opponent_04.tres",
	"res://data/opponents/opponent_05.tres", "res://data/opponents/opponent_06.tres",
	"res://data/opponents/opponent_07.tres", "res://data/opponents/opponent_08.tres",
]
const ARM_KEYS: Array[StringName] = [&"armUp", &"armThrust", &"armAim"]
const TIP_NEAR := 6.0
const ENGAGE_SCALE := 0.85
const STEP := 1.0 / 64.0

var _tree: SceneTree
var _made: Array[Node] = []


func list(tree: SceneTree) -> Array:
	_tree = tree
	return [
		{"id": "T221", "name": "칼끝 데이터: 여덟 그림 x (칼 · armUp 칼 층 · armThrust 날 층 · armAim 날 층)의 tip이 불투명 화소이고 쥔 점에서 가장 먼 화소 6화소 안", "fn": t221_tip_data},
		{"id": "T222", "name": "휘두름의 포즈: 읽는 구간은 그대로, u 0·1은 hold·strike_pose, 손목 회전 합, 결정적, 고른 곡선은 걸지 않음, 걸음·끊김 뒤 먼 길로 돌지 않음", "fn": t222_swing_pose},
		{"id": "T223", "name": "갈래와 그림의 이음: 모든 공격이 셋 가운데 하나, 그림 바꿈 앞뒤 칼끝 차 30px 이하, 읽는 구간의 그림은 tell_pose의 것", "fn": t223_kinds_and_art},
		{"id": "T224", "name": "칼끝과 읽기 층: sword_tip_global이 셈과 같고, 휘두름의 길이, 고리·글자·귀띔의 자리는 그대로", "fn": t224_tip_and_labels},
		{"id": "T652", "name": "칼 따름 칸: 빔은 옛 값, 참이면 멈칫까지 손목 각을 지키고 휘두름의 손목 각이 hold와 strike 사이에 머문다(칼의 화면 각에는 걸음 한계를 두지 않음)", "fn": t652_sword_follows_arm},
	]


func cleanup() -> void:
	for node in _made:
		if is_instance_valid(node):
			node.free()
	_made.clear()
	_tree = null


# ================================================================ 도우미

func _expect(errs: Array[String], cond: bool, msg: String) -> void:
	if not cond:
		errs.append(msg)


func _result(errs: Array[String]) -> String:
	return "OK" if errs.is_empty() else " / ".join(errs)


func _ang(a: float, b: float) -> float:
	return absf(wrapf(a - b, -180.0, 180.0))


func _spawn_view() -> OpponentView:
	var view := (load(VIEW_PATH) as PackedScene).instantiate() as OpponentView
	_tree.root.add_child(view)
	view.anchor = Vector2(640.0, 446.4)
	_made.append(view)
	return view


## 공격, 변주 · 걸음 · 단 · 버릇의 응답까지 모은 목록.
func _all_attacks(opp: OpponentData) -> Array[AttackData]:
	var out: Array[AttackData] = []
	var seen := {}
	var queue: Array[AttackData] = []
	queue.append_array(opp.attacks)
	for tier in opp.tiers:
		queue.append_array(tier.attacks)
	for habit in opp.habits:
		if habit.response != null:
			queue.append(habit.response)
	while not queue.is_empty():
		var atk: AttackData = queue.pop_front()
		if atk == null or seen.has(atk):
			continue
		seen[atk] = true
		out.append(atk)
		for c in atk.chain:
			queue.append(c as AttackData)
		for v in atk.variants:
			queue.append(v as AttackData)
	return out


## 갈래마다 처음 만나는 공격 하나.
func _by_kind(opp: OpponentData) -> Dictionary:
	var out := {}
	for atk in _all_attacks(opp):
		if atk.tell_pose == null or atk.strike_pose == null or atk.feint:
			continue
		var kind := SwingMotion.kind_of(atk)
		if not out.has(kind):
			out[kind] = atk
	return out


func _data() -> SwingMotionData:
	return load(SWING_PATH) as SwingMotionData


func _art_name(opp: OpponentData) -> String:
	return opp.art.resource_path.get_file()


## 상태를 손으로 놓고 그린다. start부터 dur 동안의 예비 동작이고 진행은 p다.
func _frame(view: OpponentView, core: DuelCore, atk: AttackData, start: float, dur: float, p: float,
		distance := DT.Distance.ENGAGE) -> void:
	var brain := core.brain
	core.distance = distance
	brain.state = DT.OpponentState.TELL
	brain.current_attack = atk
	brain.tell_duration = dur
	brain.state_start = start
	brain.state_end = start + dur
	var t := start + p * dur
	core.time = t
	view.update_view(core, t, 0.0)


func _sword_deg(view: OpponentView) -> float:
	return (view.get("_pose") as PoseData).sword_deg


func _last_layer(art: OpponentArt, key: StringName) -> ArmLayer:
	for arm_art in art.arm_arts:
		if arm_art.key == key:
			for i in range(arm_art.layers.size() - 1, -1, -1):
				if arm_art.layers[i].part < 0:
					return arm_art.layers[i]
	return null


## 쥔 점에서 가장 먼 불투명 화소의 가운데(원본 PNG의 알파로 센다).
func _candidate(pa: PartArt) -> Dictionary:
	var img := Image.load_from_file(ProjectSettings.globalize_path(pa.texture.resource_path))
	if img == null:
		return {}
	img.convert(Image.FORMAT_RGBA8)
	var w := img.get_width()
	var data := img.get_data()
	var best := -1.0
	var at := Vector2(-1, -1)
	for y in img.get_height():
		for x in w:
			if data[(y * w + x) * 4 + 3] >= 128:
				var d := Vector2(x + 0.5, y + 0.5).distance_squared_to(pa.joint)
				if d > best:
					best = d
					at = Vector2(x + 0.5, y + 0.5)
	return {"at": at, "image": img}


# ================================================================ T221

func t221_tip_data() -> String:
	var errs: Array[String] = []
	for path in OPPONENT_PATHS:
		var opp: OpponentData = load(path)
		var art := opp.art
		var parts: Array = [["칼", art.sword]]
		for key in ARM_KEYS:
			parts.append([String(key), _last_layer(art, key)])
		for entry in parts:
			var label := "%s %s" % [_art_name(opp), entry[0]]
			var pa: PartArt = entry[1]
			if pa == null or pa.texture == null:
				errs.append("%s: 그림이 없다" % label)
				continue
			if pa.tip.x < 0.0 or pa.tip.y < 0.0:
				errs.append("%s: tip이 비었다" % label)
				continue
			var cand := _candidate(pa)
			if cand.is_empty():
				errs.append("%s: 원본 PNG를 읽지 못했다" % label)
				continue
			var img: Image = cand["image"]
			var px := Vector2i(int(pa.tip.x), int(pa.tip.y))
			if px.x >= img.get_width() or px.y >= img.get_height() or img.get_pixelv(px).a < 0.5:
				errs.append("%s: tip (%s)이 불투명 화소가 아니다 — 후보 %s" % [label, str(pa.tip), str(cand["at"])])
			elif pa.tip.distance_to(cand["at"]) > TIP_NEAR:
				errs.append("%s: tip (%s)이 가장 먼 화소 %s에서 %.1f화소" % [label, str(pa.tip), str(cand["at"]), pa.tip.distance_to(cand["at"])])
	return _result(errs)


# ================================================================ T222

func t222_swing_pose() -> String:
	var errs: Array[String] = []
	var data := _data()
	var parry := (load(WEAPON_PATH) as WeaponData).parry_window
	for path in OPPONENT_PATHS:
		var opp: OpponentData = load(path)
		var kinds := _by_kind(opp)
		for kind in kinds:
			var atk: AttackData = kinds[kind]
			var style := data.style_for(kind, _art_name(opp))
			if style == null:
				errs.append("%s %s: 휘두름의 값이 없다" % [opp.display_name, kind])
				continue
			for distance in [DT.Distance.ENGAGE, DT.Distance.CLOSE]:
				var td := atk.tell_time * (opp.close_tell_multiplier if distance == DT.Distance.CLOSE else 1.0)
				_check_pose(errs, "%s %s %s" % [opp.display_name, kind, "밀착" if distance == DT.Distance.CLOSE else "교전"],
						opp, atk, style, td, parry)
	_t222_misc(errs, data, parry)
	_t222_view(errs)
	return _result(errs)


func _tell(opp: OpponentData, atk: AttackData, p: float, td: float, parry: float, style: SwingStyle) -> PoseData:
	return OpponentMotion.tell_pose(atk, opp.idle_pose, p, td, parry, opp, style)


func _check_pose(errs: Array[String], label: String, opp: OpponentData, atk: AttackData, style: SwingStyle,
		td: float, parry: float) -> void:
	var he := OpponentMotion.hold_end(td, parry, opp)
	var first := -1.0
	for i in 201:
		var p := float(i) / 200.0
		var a := _tell(opp, atk, p, td, parry, style)
		var b := _tell(opp, atk, p, td, parry, null)
		var diff := maxf(maxf(absf(a.arm_deg - b.arm_deg), _ang(a.sword_deg, b.sword_deg)),
				maxf(maxf(absf(a.head_deg - b.head_deg), absf(a.lean_deg - b.lean_deg)), a.shoulder.distance_to(b.shoulder)))
		if p < he - 0.000001 and diff > 0.001:
			errs.append("%s: 읽는 구간 p%.3f에서 옛 곡선과 %.4f° 다르다" % [label, p, diff])
			break
		if first < 0.0 and diff > 0.001:
			first = p
	if first >= 0.0 and first < he - 0.0051:
		errs.append("%s: 첫 차이가 p%.3f에서 생겼다(hold_end %.3f)" % [label, first, he])
	var strike := atk.strike_pose
	var end := _tell(opp, atk, 1.0, td, parry, style)
	if absf(end.arm_deg - strike.arm_deg) > 0.01 or absf(end.sword_deg - strike.sword_deg) > 0.01 \
			or absf(end.lean_deg - strike.lean_deg) > 0.01 or absf(end.head_deg - strike.head_deg) > 0.01 \
			or end.shoulder.distance_to(strike.shoulder) > 0.01:
		errs.append("%s: p1이 strike_pose와 숫자로 다르다 (칼 %.3f 기대 %.3f)" % [label, end.sword_deg, strike.sword_deg])
	if he >= 1.0:
		return
	var hold := OpponentMotion.hold_of(atk)
	var zero := _tell(opp, atk, he, td, parry, style)
	if absf(zero.arm_deg - hold.arm_deg) > 0.01 or absf(zero.lean_deg - hold.lean_deg) > 0.01 \
			or absf(zero.head_deg - hold.head_deg) > 0.01 or zero.shoulder.distance_to(hold.shoulder) > 0.01 \
			or _ang(zero.sword_deg, hold.sword_deg) > 0.01:
		errs.append("%s: u0이 hold와 다르다 (칼 %.3f 기대 %.3f)" % [label, zero.sword_deg, hold.sword_deg])
	var prev := zero
	var old_prev := zero
	var wrist := 0.0
	var old_wrist := 0.0
	for i in range(1, 65):
		var u := float(i) * STEP
		var p := he + u * (1.0 - he)
		var cur := _tell(opp, atk, p, td, parry, style)
		var old := _tell(opp, atk, p, td, parry, null)
		if absf(cur.sword_deg - prev.sword_deg) >= 180.0:
			errs.append("%s: u%.3f의 칼 각이 이웃과 %.1f° 뛴다" % [label, u, absf(cur.sword_deg - prev.sword_deg)])
			break
		wrist += _ang(cur.sword_deg, prev.sword_deg)
		old_wrist += _ang(old.sword_deg, old_prev.sword_deg)
		prev = cur
		old_prev = old
	if wrist > 150.0:
		errs.append("%s: 화면의 칼 각이 휘두름 동안 움직인 합 %.1f° (옛 곡선 %.1f°)" % [label, wrist, old_wrist])
	print("INFO T222 %s 화면 칼 각의 합 %.1f° (옛 곡선 %.1f°)" % [label, wrist, old_wrist])


func _t222_misc(errs: Array[String], data: SwingMotionData, parry: float) -> void:
	var opp: OpponentData = load(OPPONENT_PATHS[0])
	var kinds := _by_kind(opp)
	var thrust: AttackData = kinds[SwingMotion.THRUST]
	var style := data.style_for(SwingMotion.THRUST, _art_name(opp))
	var td := thrust.tell_time
	# ④ 같은 입력은 같은 포즈
	for p in [0.85, 0.9, 0.97]:
		var a := _tell(opp, thrust, p, td, parry, style)
		var b := _tell(opp, thrust, p, td, parry, style)
		_expect(errs, a.arm_deg == b.arm_deg and a.sword_deg == b.sword_deg and a.shoulder == b.shoulder, "같은 입력의 포즈가 다르다")
	# ⑤ 고른 곡선에는 걸지 않는다
	var flat := opp.duplicate() as OpponentData
	flat.hold_curve = false
	for p in [0.5, 0.9, 1.0]:
		var a := _tell(flat, thrust, p, td, parry, style)
		var b := _tell(flat, thrust, p, td, parry, null)
		_expect(errs, a.arm_deg == b.arm_deg and a.sword_deg == b.sword_deg, "고른 곡선 p%.1f에 새 휘두름이 걸렸다" % p)
	var view := _spawn_view()
	view.setup(opp, load(WEAPON_PATH), false)
	_expect(errs, view.style_of(thrust, flat) == null and view.style_of(thrust, opp) != null, "style_of가 고른 곡선·값 파일을 따르지 않는다")
	# ⑥ 받은 포즈 자원을 고치지 않는다
	var before := [thrust.tell_pose.arm_deg, thrust.tell_pose.sword_deg, thrust.strike_pose.arm_deg, thrust.strike_pose.sword_deg,
			thrust.hold_arm_deg, style.keys.size(), style.art_switch_at]
	for p in [0.5, 0.95, 1.0]:
		_tell(opp, thrust, p, td, parry, style)
	var after := [thrust.tell_pose.arm_deg, thrust.tell_pose.sword_deg, thrust.strike_pose.arm_deg, thrust.strike_pose.sword_deg,
			thrust.hold_arm_deg, style.keys.size(), style.art_switch_at]
	_expect(errs, before == after, "받은 포즈 · 값 자원이 고쳐졌다")


## ⑦⑧ 뷰: 걸음 · 대기 · 끊김 뒤에 칼이 먼 길로 돌지 않는다.
func _t222_view(errs: Array[String]) -> void:
	var weapon: WeaponData = load(WEAPON_PATH)
	# 층층 찌르기(세라피나) · 엇박 찌르기(아고스티노): 찌르기 걸음에서 다음 걸음으로.
	for idx in [3, 4]:
		var opp: OpponentData = load(OPPONENT_PATHS[idx])
		var root: AttackData = null
		for atk in _all_attacks(opp):
			if not atk.chain.is_empty() and SwingMotion.kind_of(atk) == SwingMotion.THRUST \
					and SwingMotion.kind_of(atk.chain[0] as AttackData) == SwingMotion.THRUST:
				root = atk
				break
		if root == null:
			errs.append("%s: 찌르기 걸음 쌍을 찾지 못함" % opp.display_name)
			continue
		var next := root.chain[0] as AttackData
		var tin := opp.tell_in
		var ps: Array[float] = [0.0, tin * 0.25, tin * 0.5, tin * 0.75, tin, 0.5]
		var plain := _walk_steps(opp, OPPONENT_PATHS[idx], weapon, root, next, ps, null, [])
		var moved := _walk_steps(opp, OPPONENT_PATHS[idx], weapon, root, next, ps, _data(), plain[2])
		_expect(errs, moved[0] <= 180.0, "%s 걸음: 들어서기 동안 칼이 %.1f° 움직임" % [opp.display_name, moved[0]])
		_expect(errs, moved[0] <= plain[0] + 30.0, "%s 걸음: 칼이 %.1f° (옛 곡선 %.1f°)" % [opp.display_name, moved[0], plain[0]])
		_expect(errs, moved[1] <= 0.01, "%s 걸음: tell_in 뒤 장이 옛 곡선과 %.3f° 다르다" % [opp.display_name, moved[1]])
	# 바르톨로 찌르기 -> 대기(붙들기 뒤 돌아감).
	var opp1: OpponentData = load(OPPONENT_PATHS[0])
	var thrust: AttackData = _by_kind(opp1)[SwingMotion.THRUST]
	var sums: Array[float] = []
	for data in [_data(), null]:
		var view := _spawn_view()
		view.swing = data
		view.setup(opp1, weapon, false)
		var core := States.make_core(false, OPPONENT_PATHS[0])
		var p_pre := _swing_p(opp1, thrust, weapon, 0.9)
		_frame(view, core, thrust, States.NOW - p_pre * thrust.tell_time, thrust.tell_time, p_pre)
		var end := core.brain.state_end
		var last := _sword_deg(view)
		var sum := 0.0
		# 첫 장(타격 시각)은 앞 장과의 틈이라 세지 않는다: 들어서기·돌아감 동안의 움직임만 센다.
		view.update_view(core, States.to_idle(core, end, end), 0.0)
		last = _sword_deg(view)
		for dt in [0.05, 0.10, 0.15, 0.20, 0.30, 0.40]:
			view.update_view(core, States.to_idle(core, end, end + dt), 0.0)
			sum += _ang(_sword_deg(view), last)
			last = _sword_deg(view)
		sums.append(sum)
	_expect(errs, sums[0] <= sums[1] + 30.0, "찌르기 -> 대기: 칼이 %.1f° (옛 곡선 %.1f°)" % [sums[0], sums[1]])
	# ⑧ 끊김: 휘두름 u0.5에서 대기로 넘기고 return_time 동안.
	var he := OpponentMotion.hold_end(thrust.tell_time, weapon.parry_window, opp1)
	var p_cut := he + 0.5 * (1.0 - he)
	var view2 := _spawn_view()
	view2.setup(opp1, weapon, false)
	var core2 := States.make_core(false, OPPONENT_PATHS[0])
	_frame(view2, core2, thrust, States.NOW - p_cut * thrust.tell_time, thrust.tell_time, p_cut)
	var cut_start := core2.brain.state_end - 0.2
	var last2 := _sword_deg(view2)
	var sum2 := 0.0
	for k in 7:
		var dt := float(k) / 6.0 * opp1.return_time
		view2.update_view(core2, States.to_idle(core2, cut_start, cut_start + dt), 0.0)
		sum2 += _ang(_sword_deg(view2), last2)
		last2 = _sword_deg(view2)
	_expect(errs, sum2 <= 180.0, "끊김 뒤 돌아감: 칼이 %.1f° 움직임" % sum2)


## [0] 첫 걸음의 u0.9 장 뒤 다음 걸음 tell_in 안에서 칼의 화면 각이 움직인 양, [1] tell_in 뒤 장의 ref와의 각 차, [2] 그린 칼 각들.
func _walk_steps(opp: OpponentData, opp_path: String, weapon: WeaponData, root: AttackData, next: AttackData,
		ps: Array[float], data: SwingMotionData, ref: Array) -> Array:
	var view := _spawn_view()
	view.swing = data
	view.setup(opp, weapon, false)
	var core := States.make_core(false, opp_path)
	var p_pre := _swing_p(opp, root, weapon, 0.9)
	_frame(view, core, root, States.NOW - p_pre * root.tell_time, root.tell_time, p_pre)
	var next_start := core.brain.state_end
	var last := _sword_deg(view)
	var moved := 0.0
	var tail := 0.0
	var drawn: Array[float] = []
	for i in ps.size():
		_frame(view, core, next, next_start, next.tell_time, ps[i])
		var now := _sword_deg(view)
		drawn.append(now)
		if ps[i] > opp.tell_in + 0.000001:
			if not ref.is_empty():
				tail = maxf(tail, _ang(now, ref[i]))
		elif i > 0:
			moved += _ang(now, last)
		last = now
	return [moved, tail, drawn]


# ================================================================ T223

func t223_kinds_and_art() -> String:
	var errs: Array[String] = []
	var data := _data()
	var parry := (load(WEAPON_PATH) as WeaponData).parry_window
	for path in OPPONENT_PATHS:
		var opp: OpponentData = load(path)
		var counts := {SwingMotion.THRUST: 0, SwingMotion.CUT: 0, SwingMotion.BIG: 0}
		var pairs := {}
		for atk in _all_attacks(opp):
			var kind := SwingMotion.kind_of(atk)
			if not counts.has(kind):
				errs.append("%s %s: 갈래 밖 %s" % [opp.display_name, atk.attack_name, kind])
				continue
			counts[kind] += 1
			pairs["%s>%s" % [OpponentArmArt.art_of(atk.tell_pose), OpponentArmArt.art_of(atk.strike_pose)]] = true
		print("INFO T223 %s 갈래 수 %s, (hold 팔 > 타격 팔) 짝 %s" % [opp.display_name, str(counts), str(pairs.keys())])
		var art := opp.art
		var kinds := _by_kind(opp)
		for kind in kinds:
			var atk: AttackData = kinds[kind]
			var style := data.style_for(kind, _art_name(opp))
			var td := atk.tell_time
			var he := OpponentMotion.hold_end(td, parry, opp)
			var tell_art := OpponentArmArt.art_of(atk.tell_pose)
			for i in 10:
				var p := he * float(i) / 10.0
				if SwingMotion.art_at(atk, style, p, he) != tell_art:
					errs.append("%s %s: 읽는 구간 p%.3f에서 그림이 tell_pose의 것이 아니다" % [opp.display_name, kind, p])
			if tell_art == OpponentArmArt.art_of(atk.strike_pose):
				continue
			var swing_time := OpponentMotion.swing_time(td, parry, opp)
			var du := (1.0 / 240.0) / maxf(swing_time, 0.001)
			var u_at := minf(style.art_switch_at, 1.0)
			var gap := _tip_gap(art, atk, style, opp, td, parry, he, u_at, du) * ENGAGE_SCALE
			if style.art_switch_at < 1.0:
				_expect(errs, gap <= 30.0, "%s %s: 그림 바꿈(u%.2f) 앞뒤 칼끝이 %.1fpx 튄다" % [opp.display_name, kind, u_at, gap])
			var scan: Array[String] = []
			for us in [0.3, 0.5, 0.7, 0.9]:
				var trial := style.duplicate() as SwingStyle
				trial.art_switch_at = us
				scan.append("u%.1f %.0f" % [us, _tip_gap(art, atk, trial, opp, td, parry, he, us, du) * ENGAGE_SCALE])
			print("INFO T223 %s %s 값의 바꿈 u%.2f 앞뒤 칼끝 차 %.1fpx · 바꿈 위치별 %s · 옛 꼴(타격 순간) %.1fpx" % [opp.display_name, kind, u_at,
					gap, ", ".join(scan), _tip_gap(art, atk, null, opp, td, parry, he, 1.0, du) * ENGAGE_SCALE])
	return _result(errs)


## u_at 앞뒤 du에서의 칼끝 사이 거리(뿌리 지역). 옛 꼴(style null)이면 타격 순간 앞과 타격 포즈의 그림이다.
func _tip_gap(art: OpponentArt, atk: AttackData, style: SwingStyle, opp: OpponentData, td: float, parry: float,
		he: float, u_at: float, du: float) -> float:
	var p0 := he + (u_at - du) * (1.0 - he)
	var p1 := he + (u_at + du) * (1.0 - he)
	var key0 := OpponentArmArt.art_of(atk.tell_pose)
	var key1 := OpponentArmArt.art_of(atk.strike_pose)
	if style != null:
		key0 = SwingMotion.art_at(atk, style, p0, he)
		key1 = SwingMotion.art_at(atk, style, p1, he)
	var a := OpponentMotion.tell_pose(atk, opp.idle_pose, p0, td, parry, opp, style)
	var b := OpponentMotion.tell_pose(atk, opp.idle_pose, minf(p1, 1.0), td, parry, opp, style)
	return SwingMotion.tip_local(art, a, key0, art.shoulder, 0.0).distance_to(SwingMotion.tip_local(art, b, key1, art.shoulder, 0.0))


# ================================================================ T224

func t224_tip_and_labels() -> String:
	var errs: Array[String] = []
	var weapon: WeaponData = load(WEAPON_PATH)
	for path in OPPONENT_PATHS:
		var opp: OpponentData = load(path)
		var view := _spawn_view()
		view.setup(opp, weapon, false)
		var core := States.make_core(false, path)
		var kinds := _by_kind(opp)
		for kind in kinds:
			var atk: AttackData = kinds[kind]
			var td := atk.tell_time
			var he := OpponentMotion.hold_end(td, weapon.parry_window, opp)
			var start := States.NOW - td
			# ① sword_tip_global이 순수 함수의 셈과 같다
			for u in [0.0, 0.2, 0.5, 0.8, 1.0]:
				view.setup(opp, weapon, false)
				_frame(view, core, atk, start, td, he + u * (1.0 - he))
				var torso := view.get_node(^"Torso") as Node2D
				var calc := view.to_global(SwingMotion.tip_local(opp.art, view.get("_pose"), view.get("_art_key"),
						view.get("_shoulder_base"), view.get("_height_shift"), torso.position))
				var diff := calc.distance_to(view.sword_tip_global())
				_expect(errs, diff <= 0.5, "%s %s u%.1f: 칼끝이 셈과 %.2fpx 다르다" % [opp.display_name, kind, u, diff])
			# ② 칼끝이 지난 길 · 쪽
			view.setup(opp, weapon, false)
			var tips := PackedVector2Array()
			for i in 21:
				_frame(view, core, atk, start, td, he + float(i) / 20.0 * (1.0 - he))
				tips.append(view.sword_tip_global())
			var tip := tips[20]
			var cell := view.global_position + OpponentView.ring_position(atk.direction, core.brain.current_height())
			var sty := view.style_of(atk, opp)
			var pull := _data().trail_cell_pull if sty == null or sty.trail_cell_pull < 0.0 else sty.trail_cell_pull
			var length := 0.0
			for i in range(1, 21):
				var shifted_a := tips[i - 1] + (cell - tip) * pull * float(i - 1) / 20.0
				var shifted_b := tips[i] + (cell - tip) * pull * float(i) / 20.0
				length += shifted_a.distance_to(shifted_b)
			if sty != null and sty.trail_line:
				length = maxf(tips[0].distance_to(cell), _data().trail_line_min)
			var want := 40.0 if kind == SwingMotion.THRUST else 120.0
			_expect(errs, length >= want, "%s %s: 그려지는 궤적의 길이 %.0fpx (기준 %.0f)" % [opp.display_name, kind, length, want])
			var side := tip.x - view.global_position.x
			if atk.direction == DT.Direction.LEFT:
				_expect(errs, side < 0.0, "%s %s: 왼쪽 베기의 칼끝 x가 몸 가운데에서 %+.0f" % [opp.display_name, kind, side])
			elif atk.direction == DT.Direction.RIGHT:
				_expect(errs, side > 0.0, "%s %s: 오른쪽 베기의 칼끝 x가 몸 가운데에서 %+.0f" % [opp.display_name, kind, side])
			print("INFO T224 %s %s 지난 길 %.0fpx, 판정 순간 칼끝-칸 %.0fpx" % [opp.display_name, kind, length, tip.distance_to(cell)])
	_t224_labels(errs, weapon)
	return _result(errs)


func _label_points(view: OpponentView) -> Array[Vector2]:
	return [(view.get_node(^"StateLabel") as Control).global_position, (view.get_node(^"StateHint") as Control).global_position,
			(view.get_node(^"Ring") as Node2D).global_position]


## ③ 고리 · 상태 글자 · 귀띔의 자리는 새 곡선이어도 옛 곡선과 한 치도 다르지 않고, 휘두름 전 · 중 · 판정 순간에는 늘 그대로다.
## 판정 뒤 대기의 장에서는 H03의 다가옴이 자리를 옮기니(귀띔 글자의 자리 등) 옛 곡선의 같은 장과만 견준다.
func _t224_labels(errs: Array[String], weapon: WeaponData) -> void:
	var opp: OpponentData = load(OPPONENT_PATHS[0])
	var kinds := _by_kind(opp)
	for kind in kinds:
		var atk: AttackData = kinds[kind]
		var now := _label_frames(opp, weapon, atk, _data())
		var old := _label_frames(opp, weapon, atk, null)
		for i in now.size():
			_compare_labels(errs, "%s 장 %d (옛 곡선과)" % [kind, i], old[i], now[i])
		for i in 3:
			_compare_labels(errs, "%s 장 %d (휘두름 전과)" % [kind, i], now[0], now[i])


## 휘두름 전 · 중 · 판정 순간 · 판정 뒤 1 · 3 tick의 읽기 층 자리.
func _label_frames(opp: OpponentData, weapon: WeaponData, atk: AttackData, data: SwingMotionData) -> Array:
	var view := _spawn_view()
	view.swing = data
	view.setup(opp, weapon, false)
	var core := States.make_core(false, OPPONENT_PATHS[0])
	var td := atk.tell_time
	var he := OpponentMotion.hold_end(td, weapon.parry_window, opp)
	var start := States.NOW - td
	var out: Array = []
	_frame(view, core, atk, start, td, he - 0.05)
	out.append(_label_points(view))
	_frame(view, core, atk, start, td, he + 0.5 * (1.0 - he))
	out.append(_label_points(view))
	_frame(view, core, atk, start, td, 1.0)
	out.append(_label_points(view))
	var end := core.brain.state_end
	for ticks in [1, 3]:
		view.update_view(core, States.to_idle(core, end, end + float(ticks) / 60.0), 0.0)
		out.append(_label_points(view))
	return out


func _compare_labels(errs: Array[String], label: String, a: Array[Vector2], b: Array[Vector2]) -> void:
	for i in a.size():
		if a[i].distance_to(b[i]) > 0.01:
			errs.append("%s: 읽기 층 %d가 %.3fpx 움직임" % [label, i, a[i].distance_to(b[i])])


## T652(계획 206 C0, 결정 3284): 칼이 팔과 함께 도는 칸.
func t652_sword_follows_arm() -> String:
	var errs: Array[String] = []
	_t652_empty_is_old(errs)
	var weapon := load(WEAPON_PATH) as WeaponData
	var opp := (load(OPPONENT_PATHS[0]) as OpponentData).duplicate() as OpponentData
	opp.hold_curve = true
	var data := _data()
	var kinds := [[DT.Direction.LEFT, &"Arm"], [DT.Direction.CENTER, &"Arm"], [DT.Direction.LEFT, &"armUp"]]
	for kind_row: Array in kinds:
		var atk := _t652_make(kind_row[0], kind_row[1], true)
		var label := "%s %s" % [SwingMotion.kind_of(atk), kind_row[0]]
		var he := OpponentMotion.hold_end(atk.tell_time, weapon.parry_window, opp)
		if he >= 1.0 or he <= opp.tell_in:
			errs.append("%s: 멈칫 끝 %.3f이 서지 않는다" % [label, he])
			continue
		var hold := OpponentMotion.hold_of(atk)
		_expect(errs, absf(hold.sword_deg - 165.0) <= 0.001, "%s: hold 칼 %.3f (기대 165)" % [label, hold.sword_deg])
		_expect(errs, absf(atk.tell_pose.sword_deg + 45.0) <= 0.001 and absf(atk.tell_pose.arm_deg + 60.0) <= 0.001,
				"%s: hold_of가 원본 tell_pose를 고쳤다" % label)
		var prev_arm := -INF
		for i in 20:
			var p := opp.tell_in + (he - opp.tell_in) * float(i) / 19.0
			var pose := OpponentMotion.tell_pose(atk, opp.idle_pose, p, atk.tell_time, weapon.parry_window, opp, null)
			var w := pose.sword_deg - pose.arm_deg - pose.lean_deg
			_expect(errs, absf(w - 15.0) <= 0.5, "%s: p%.3f의 손목 각 %.2f (기대 15±0.5)" % [label, p, w])
			_expect(errs, pose.arm_deg >= prev_arm - 0.001, "%s: p%.3f에서 팔 각이 되감긴다" % [label, p])
			prev_arm = pose.arm_deg
		# 이음: 같은 공격을 갈래의 곡선 셋과 옛 곡선(null)으로.
		var styles: Array = [data.style_for(SwingMotion.kind_of(atk), "") , data.cut, data.thrust, data.big, null]
		for s in styles.size():
			var style: SwingStyle = styles[s]
			var tag := "%s 곡선%d" % [label, s]
			var before := OpponentMotion.tell_pose(atk, opp.idle_pose, he - 0.001, atk.tell_time, weapon.parry_window, opp, style)
			var after := OpponentMotion.tell_pose(atk, opp.idle_pose, he + 0.001, atk.tell_time, weapon.parry_window, opp, style)
			_expect(errs, _ang(before.sword_deg, after.sword_deg) <= 2.0, "%s: 멈칫 끝의 칼 각 차 %.2f°" % [tag, _ang(before.sword_deg, after.sword_deg)])
			var swing := OpponentMotion.swing_time(atk.tell_time, weapon.parry_window, opp)
			var du := (1.0 / 60.0) / maxf(swing, 0.001)
			var u := 0.0
			var prev_sword := INF
			while true:
				var cur := OpponentMotion.tell_pose(atk, opp.idle_pose, he + u * (1.0 - he), atk.tell_time, weapon.parry_window, opp, style)
				var w := cur.sword_deg - cur.arm_deg - cur.lean_deg
				if style != null:
					_expect(errs, w >= 14.5 and w <= 15.5, "%s: u%.3f의 손목 각 %.2f" % [tag, u, w])
				else:
					_expect(errs, cur.sword_deg <= prev_sword + 0.001, "%s: u%.3f에서 칼 각이 되감긴다" % [tag, u])
				prev_sword = cur.sword_deg
				if u >= 1.0:
					_expect(errs, absf(cur.sword_deg - 35.8) <= 0.5, "%s: 끝의 칼 %.2f (기대 35.8)" % [tag, cur.sword_deg])
					break
				u = minf(u + du, 1.0)
		# 칸을 거짓으로 돌린 사본은 옛 곡선: hold의 칼이 tell의 칼 그대로.
		var off := _t652_make(atk.direction, atk.tell_pose.arm_art, false)
		_expect(errs, absf(OpponentMotion.hold_of(off).sword_deg + 45.0) <= 0.001, "%s: 칸이 거짓인데 hold 칼이 달라졌다" % label)
	return _result(errs)


func _t652_make(direction: int, art: StringName, follows: bool) -> AttackData:
	var atk := AttackData.new()
	atk.direction = direction as DT.Direction
	atk.tell_time = 0.8
	var tell := PoseData.new()
	tell.arm_deg = -60.0
	tell.sword_deg = -45.0
	tell.arm_art = art
	var strike := PoseData.new()
	strike.arm_deg = 20.8
	strike.sword_deg = 35.8
	atk.tell_pose = tell
	atk.strike_pose = strike
	atk.hold_arm_deg = 150.0
	atk.hold_sword_follows_arm = follows
	return atk


## 01~19와 여분 공격의 모든 공격(뿌리 · 변주 · 걸음 · 버릇 반응 · 단)에서 칸이 거짓이고 hold가 옛 값이다.
func _t652_empty_is_old(errs: Array[String]) -> void:
	var attacks: Array[AttackData] = []
	for opp in CommissionSelect.load_trials():
		attacks.append_array(_all_attacks(opp))
	for spare in CommissionSelect.load_spare_attacks():
		attacks.append(spare)
	var seen := 0
	for atk in attacks:
		if atk.hold_sword_follows_arm:
			continue
		seen += 1
		var tell := OpponentMotion._or_rest(atk.tell_pose)
		var hold := OpponentMotion.hold_of(atk)
		if hold.sword_deg != tell.sword_deg or hold.head_deg != tell.head_deg or hold.lean_deg != tell.lean_deg \
				or hold.shoulder != tell.shoulder or hold.arm_deg != atk.hold_arm_deg:
			errs.append("%s: 칸이 거짓인데 hold가 옛 값과 다르다" % atk.attack_name)
	if seen == 0:
		errs.append("견줄 공격이 하나도 없다")


## 휘두름의 진행 u를 예비 동작 전체의 진행 p로 옮긴다.
func _swing_p(opp: OpponentData, atk: AttackData, weapon: WeaponData, u: float) -> float:
	var he := OpponentMotion.hold_end(atk.tell_time, weapon.parry_window, opp)
	return he + u * (1.0 - he)
