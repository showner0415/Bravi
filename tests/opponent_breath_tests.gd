extends RefCounted
## T868 · T869 · T870(G09 C1): 상대의 숨 — 대기 · 방심에만 드는 값, 예비 동작 · 회수 · 무너짐 · 붙들기는 숨 없는 뷰와 같음, 데이터 상한, 화면의 글 · 고리 · 색이 같음.
## 숨 켠 뷰 A와 끈 뷰 B가 한 코어를 함께 읽는다(뷰는 코어를 안 고침). 문은 force_unlocked + 자동 로드의 motion_on으로 열고 cleanup에서 되돌린다.
## T869의 [그림 칸] · [화면]은 C2가 더한다.

const States := preload("res://tests/opponent_states.gd")
const BreathMeasure := preload("res://tests/breath_measure.gd")
const DT := preload("res://scripts/duel/duel_types.gd")

const OPP_VIEW_PATH := "res://scenes/duel/opponent_view.tscn"
const WEAPON_PATH := "res://data/weapons/rapier.tres"
const IDLE_SRC := "res://scripts/duel/opponent_idle.gd"
const VIEW_SRC := "res://scripts/duel/opponent_view.gd"
const BANNED := ["TIME", "get_ticks", "create_tween", "set_loops", "Particles", "brain", "DuelCore"]
const COUNT := 18
const EPS := 1e-4

var _tree: SceneTree
var _made: Array[Node] = []
var _saved_motion: Variant = null


func list(tree: SceneTree) -> Array:
	_tree = tree
	return [
		{"id": "T868", "name": "상대의 숨: 예비 동작 tell_in 이후 · 회수 · 무너짐 · 붙들기는 숨 없는 뷰와 같음, 이음 · 시계 · 방심 · 닫힘 · 소스", "fn": t868_breath_body},
		{"id": "T869", "name": "상대의 숨 데이터 상한: 주기 3.2~4.0 · 어깨 ≤ 2.0 · 고개 ≤ 1.0 · 칼 ≤ 1.5 · 팔 ≤ 1.0", "fn": t869_data_limits},
		{"id": "T870", "name": "숨을 켜도 상태 글자 · 귀띔 · 고리 · 표시의 자리 · 색이 같음", "fn": t870_ui_same},
	]


func cleanup() -> void:
	AmbientMotion.force_unlocked = false
	AmbientMotion.data_path = AmbientMotion.DATA_PATH
	if _tree != null and _saved_motion != null:
		var settings := _tree.root.get_node_or_null(^"Settings")
		if settings != null:
			settings.set("motion_on", _saved_motion)
	_saved_motion = null
	for node in _made:
		if is_instance_valid(node):
			node.free()
	_made.clear()
	_tree = null


func _expect(errs: Array[String], cond: bool, msg: String) -> void:
	if not cond:
		errs.append(msg)


func _result(errs: Array[String]) -> String:
	return "OK" if errs.is_empty() else " / ".join(errs)


func _open_door(motion_on := true) -> void:
	AmbientMotion.force_unlocked = true
	var settings := _tree.root.get_node_or_null(^"Settings")
	if settings != null:
		if _saved_motion == null:
			_saved_motion = settings.get("motion_on")
		settings.set("motion_on", motion_on)


func _spawn_view() -> OpponentView:
	var view := (load(OPP_VIEW_PATH) as PackedScene).instantiate() as OpponentView
	_tree.root.add_child(view)
	view.anchor = Vector2(640.0, 446.4)
	_made.append(view)
	return view


func _opp_path(n: int) -> String:
	return "res://data/opponents/opponent_%02d.tres" % n


func _pose_diff(a: PoseData, b: PoseData) -> float:
	return maxf(maxf(absf(a.arm_deg - b.arm_deg), absf(a.sword_deg - b.sword_deg)),
			maxf(maxf(absf(a.head_deg - b.head_deg), absf(a.lean_deg - b.lean_deg)), a.shoulder.distance_to(b.shoulder)))


func _pose_of(view: OpponentView) -> PoseData:
	return view.get("_pose") as PoseData


func _snap(view: OpponentView) -> PoseData:
	return _pose_of(view).duplicate() as PoseData


func _update_both(a: OpponentView, b: OpponentView, core: DuelCore, t: float) -> void:
	a.update_view(core, t, 0.0)
	b.update_view(core, t, 0.0)


func _clock_both(a: OpponentView, b: OpponentView, clock: float) -> void:
	a.set("_clock", clock)
	b.set("_clock", clock)


## 두 뷰를 세우고 시계를 숨의 꼭대기에 놓고 대기 정착 갱신을 한 번 돌린다. 갱신 시각을 돌려준다.
func _settle(a: OpponentView, b: OpponentView, core: DuelCore, opp: OpponentData, idle: OpponentIdle) -> float:
	var weapon := load(WEAPON_PATH) as WeaponData
	a.setup(opp, weapon, false)
	b.setup(opp, weapon, false)
	a.idle_motion = idle
	b.idle_motion = null
	_clock_both(a, b, 0.5 * idle.period)
	var t := States.put(core, DT.OpponentState.IDLE, null, 0.0, DT.Distance.ENGAGE)
	_update_both(a, b, core, t)
	return t


func t868_breath_body() -> String:
	var errs: Array[String] = []
	_open_door()
	var weapon := load(WEAPON_PATH) as WeaponData
	var data := AmbientMotion.data()
	_expect(errs, data != null, "움직임 데이터 없음")
	if data == null:
		return _result(errs)
	var a := _spawn_view()
	var b := _spawn_view()
	var c := _spawn_view()
	var d := _spawn_view()
	for n in range(1, COUNT + 1):
		var core := States.make_core(false, _opp_path(n))
		var opp := core.opponent_data
		var idle := OpponentIdle.make(opp.art, data)
		_expect(errs, idle != null, "%02d 숨 값이 안 만들어짐" % n)
		if idle == null:
			continue
		var tell_in := opp.tell_in
		for atk in BreathMeasure.roots(opp):
			var tag := "%02d %s" % [n, atk.attack_name]
			_settle(a, b, core, opp, idle)
			var idle_pose := _snap(a)
			States.put(core, DT.OpponentState.TELL, atk, 0.0, DT.Distance.ENGAGE)
			var start := core.brain.state_start
			var dur := core.brain.tell_duration
			var hold_p := OpponentMotion.hold_end(dur, weapon.parry_window, opp)
			var steps: Array[float] = [0.0, tell_in * 0.5, tell_in + 0.001, 0.4, hold_p, 0.8, 1.0]
			for p in steps:
				_update_both(a, b, core, start + p * dur)
				if p == 0.0:
					_expect(errs, _pose_diff(_pose_of(a), idle_pose) < EPS, "%s [이음] p=0 포즈가 앞 대기와 다름" % tag)
				elif p >= tell_in + 0.001:
					_expect(errs, _pose_diff(_pose_of(a), _pose_of(b)) < EPS, "%s [읽는 구간] p=%.3f 포즈 다름" % [tag, p])
					_expect(errs, a.sword_tip_global().distance_to(b.sword_tip_global()) < 0.01, "%s [읽는 구간] p=%.3f 칼끝 다름" % [tag, p])
			# [시계] 새 뷰 한 쌍에서 따로 — delta 0.9 갱신이 뷰의 높이 옮김 · 뛰어들기 기준을 옮긴다.
			_settle(c, d, core, opp, idle)
			States.put(core, DT.OpponentState.TELL, atk, 0.0, DT.Distance.ENGAGE)
			for p in steps:
				if p < tell_in + 0.001:
					continue
				c.update_view(core, start + p * dur, 0.0)
				var before := _snap(c)
				c.update_view(core, start + p * dur, 0.9)
				_expect(errs, _pose_diff(before, _pose_of(c)) < EPS, "%s [시계] p=%.3f _clock이 포즈에 듦" % [tag, p])
			# [회수]
			_settle(a, b, core, opp, idle)
			var t_rec := States.put(core, DT.OpponentState.RECOVERY, atk, 0.5, DT.Distance.ENGAGE)
			_update_both(a, b, core, t_rec)
			_expect(errs, _pose_diff(_pose_of(a), _pose_of(b)) < EPS, "%s [회수] 포즈 다름" % tag)
			# [붙들기]
			if not atk.feint:
				_settle(a, b, core, opp, idle)
				States.put(core, DT.OpponentState.TELL, atk, 0.0, DT.Distance.ENGAGE)
				var s2 := core.brain.state_start
				var end := core.brain.state_end
				_update_both(a, b, core, s2 + 0.5 * dur)
				_update_both(a, b, core, end)
				var tn := States.to_idle(core, end, end + 0.05)
				_update_both(a, b, core, tn)
				_expect(errs, _pose_diff(_pose_of(a), _pose_of(b)) < EPS, "%s [붙들기] 포즈 다름" % tag)
				var returned := false
				var base := end + 0.10 + opp.return_time
				for i in range(1, 61):
					_update_both(a, b, core, base + float(i) / 60.0)
					if absf(_pose_of(a).shoulder.y - _pose_of(b).shoulder.y) > 0.1:
						returned = true
				_expect(errs, returned, "%s [붙들기] 숨이 안 돌아옴" % tag)
		# [무너짐]
		_settle(a, b, core, opp, idle)
		var ts := States.put(core, DT.OpponentState.STAGGER, null, 0.0, DT.Distance.ENGAGE)
		_update_both(a, b, core, ts)
		_expect(errs, _pose_diff(_pose_of(a), _pose_of(b)) < EPS, "%02d [무너짐] 포즈 다름" % n)
		# [방심]
		_settle(a, b, core, opp, idle)
		var tc := States.put(core, States.COMPLACENT, null, 0.0, DT.Distance.ENGAGE)
		_update_both(a, b, core, tc)
		_expect(errs, _pose_diff(_pose_of(a), _pose_of(b)) > EPS, "%02d [방심] 숨이 안 듦" % n)
	_closed_door(errs, a, b, data)
	_source(errs)
	return _result(errs)


## [닫힘]: 잠김 · 움직임 멈춤 · 데이터 없음 · 배율 0에서는 숨이 안 붙는다.
func _closed_door(errs: Array[String], a: OpponentView, b: OpponentView, data: AmbientMotionData) -> void:
	var core := States.make_core(false, _opp_path(1))
	var opp := core.opponent_data
	var idle := OpponentIdle.make(opp.art, data)
	AmbientMotion.force_unlocked = false
	_expect(errs, OpponentIdle.for_duel(opp.art) == null, "[닫힘] 잠겼는데 for_duel이 숨을 만듦")
	var t := _settle(a, b, core, opp, idle)
	_expect(errs, _pose_diff(_pose_of(a), _pose_of(b)) < EPS, "[닫힘] 잠긴 실행에서 대기 포즈가 다름")
	_open_door(false)
	_expect(errs, OpponentIdle.for_duel(opp.art) == null, "[닫힘] 움직임 멈춤인데 for_duel이 숨을 만듦")
	t = _settle(a, b, core, opp, idle)
	_expect(errs, _pose_diff(_pose_of(a), _pose_of(b)) < EPS, "[닫힘] 멈춤에서 대기 포즈가 다름 (t=%.1f)" % t)
	_open_door(true)
	AmbientMotion.data_path = "res://data/__no_such_ambient__.tres"
	_expect(errs, OpponentIdle.for_duel(opp.art) == null, "[닫힘] 데이터 없는데 for_duel이 숨을 만듦")
	AmbientMotion.data_path = AmbientMotion.DATA_PATH
	_expect(errs, OpponentIdle.for_duel(opp.art) != null, "[닫힘] 열린 문인데 for_duel이 null")
	var zero := opp.art.duplicate(true) as OpponentArt
	zero.idle_breath_scale = 0.0
	_expect(errs, OpponentIdle.make(zero, data) == null, "[닫힘] 배율 0인데 make가 null이 아님")


func _source(errs: Array[String]) -> void:
	var idle_src := FileAccess.get_file_as_string(IDLE_SRC)
	_expect(errs, not idle_src.is_empty(), "[소스] opponent_idle.gd 없음")
	for word in BANNED:
		_expect(errs, not idle_src.contains(word), "[소스] opponent_idle.gd에 %s" % word)
	var view_src := FileAccess.get_file_as_string(VIEW_SRC)
	_expect(errs, view_src.count("OpponentIdle.delta(idle_motion, _clock)") == 1, "[소스] opponent_view.gd에 OpponentIdle.delta 줄이 꼭 한 번이 아님")


func t869_data_limits() -> String:
	var errs: Array[String] = []
	var data := AmbientMotion.data()
	_expect(errs, data != null, "움직임 데이터 없음")
	if data == null:
		return _result(errs)
	_expect(errs, data.opp_breath_period >= 3.2 and data.opp_breath_period <= 4.0, "[데이터] 주기 %.2f" % data.opp_breath_period)
	_expect(errs, absf(data.opp_breath_shoulder_dy) <= 2.0, "[데이터] 어깨 %.2f" % data.opp_breath_shoulder_dy)
	_expect(errs, absf(data.opp_breath_head_deg) <= 1.0, "[데이터] 고개 %.2f" % data.opp_breath_head_deg)
	_expect(errs, absf(data.opp_breath_sword_deg) <= 1.5, "[데이터] 칼 %.2f" % data.opp_breath_sword_deg)
	_expect(errs, absf(data.opp_breath_arm_deg) <= 1.0, "[데이터] 팔 %.2f" % data.opp_breath_arm_deg)
	_art_slots(errs)
	_screen_limits(errs, data)
	return _result(errs)


## [그림 칸]: COUNT의 주기가 7427 상한 안이고 서로 다르며 배율은 0~1.
func _art_slots(errs: Array[String]) -> void:
	var seen: Array[float] = []
	for n in range(1, COUNT + 1):
		var opp := load(_opp_path(n)) as OpponentData
		var art: OpponentArt = opp.art if opp != null else null
		if art == null:
			errs.append("%02d [그림 칸] 그림 자원 없음" % n)
			continue
		var p := art.idle_breath_period
		_expect(errs, p >= 3.2 and p <= 4.0, "%02d [그림 칸] 주기 %.2f가 3.2~4.0 밖" % [n, p])
		_expect(errs, art.idle_breath_scale >= 0.0 and art.idle_breath_scale <= 1.0, "%02d [그림 칸] 배율 %.2f가 0~1 밖" % [n, art.idle_breath_scale])
		_expect(errs, not seen.has(p), "%02d [그림 칸] 주기 %.2f가 다른 상대와 같음" % [n, p])
		seen.append(p)


## [화면] 7431: COUNT × 세 간격의 절대 상한, 교전의 비의 상한(예비 동작 첫 움직임 · 방심 차이의 1/4).
func _screen_limits(errs: Array[String], data: AmbientMotionData) -> void:
	_open_door()
	var view := _spawn_view()
	var names: Array[String] = ["칼끝", "손", "머리"]
	var caps: Array[float] = [5.0, 3.0, 3.0]
	var dist_scale: Array[float] = OpponentView.DISTANCE_SCALE
	for n in range(1, COUNT + 1):
		var core := States.make_core(false, _opp_path(n))
		var opp := core.opponent_data
		var idle := OpponentIdle.make(opp.art, data)
		if idle == null:
			errs.append("%02d [화면] 숨 값이 안 만들어짐" % n)
			continue
		var engage_max := 0.0
		for d in range(3):
			var reach := BreathMeasure.breath_reach(view, core, opp, idle, d)
			for k in 3:
				var cap := caps[k] * dist_scale[d] / dist_scale[1]
				_expect(errs, reach[k] <= cap, "%02d [화면] 간격 %d %s %.2fpx > 절대 상한 %.2f" % [n, d, names[k], reach[k], cap])
			if d == DT.Distance.ENGAGE:
				engage_max = maxf(reach[0], maxf(reach[1], reach[2]))
		var tell := BreathMeasure.tell_reach(view, core, opp)
		var tell_px: float = tell["px"]
		var atk := tell["attack"] as AttackData
		var atk_name := atk.attack_name if atk != null else "없음"
		_expect(errs, engage_max <= tell_px * 0.25, "%02d [화면] 교전 숨 %.2fpx > 예비 동작 첫 움직임(%s) %.2fpx의 1/4 = %.2f" % [n, engage_max, atk_name, tell_px, tell_px * 0.25])
		var comp := BreathMeasure.complacent_reach(view, core, opp)
		_expect(errs, engage_max <= comp * 0.25, "%02d [화면] 교전 숨 %.2fpx > 대기 → 방심 차이 %.2fpx의 1/4 = %.2f" % [n, engage_max, comp, comp * 0.25])


## 글 · 고리 · 표시 · 색의 한 줄 요약. 숨이 포즈만 바꾸는지 견주는 데 쓴다.
func _ui_of(view: OpponentView) -> Array:
	var out: Array = []
	for path in [^"StateLabel", ^"StateHint", ^"Ring"]:
		var node := view.get_node(path) as CanvasItem
		out.append([node.get("text"), (node as Node2D).global_position if node is Node2D else (node as Control).global_position, node.visible])
	out.append(view.get("_marks"))
	var mats: Dictionary = view.get("_materials")
	var tints: Array = []
	for part in mats:
		var mat := mats[part] as ShaderMaterial
		tints.append([part, mat.get_shader_parameter(&"tint_color"), mat.get_shader_parameter(&"tint_amount")])
	out.append(tints)
	var groups: Dictionary = view.get("_arm_groups")
	var shown: Array = []
	for k in groups:
		shown.append([k, (groups[k] as Node2D).visible])
	out.append(shown)
	out.append((view.get_node(^"Torso/Arm/Art") as CanvasItem).visible)
	out.append((view.get_node(^"Torso/Head/Art") as Sprite2D).texture)
	return out


func t870_ui_same() -> String:
	var errs: Array[String] = []
	_open_door()
	var data := AmbientMotion.data()
	if data == null:
		return "움직임 데이터 없음"
	var a := _spawn_view()
	var b := _spawn_view()
	for n in range(1, COUNT + 1):
		var core := States.make_core(false, _opp_path(n))
		var opp := core.opponent_data
		var idle := OpponentIdle.make(opp.art, data)
		if idle == null:
			errs.append("%02d 숨 값이 안 만들어짐" % n)
			continue
		var roots := BreathMeasure.roots(opp)
		var atk: AttackData = roots[0] if not roots.is_empty() else null
		var cases: Array = [["대기", DT.OpponentState.IDLE, 0.0], ["방심", States.COMPLACENT, 0.0], ["무너짐", DT.OpponentState.STAGGER, 0.0]]
		if atk != null:
			cases.append(["예비 동작 tell_in/2", DT.OpponentState.TELL, opp.tell_in * 0.5])
			cases.append(["예비 동작 0.5", DT.OpponentState.TELL, 0.5])
			cases.append(["회수 0.5", DT.OpponentState.RECOVERY, 0.5])
		for item in cases:
			_settle(a, b, core, opp, idle)
			var is_idleish: bool = item[1] == DT.OpponentState.IDLE or item[1] == States.COMPLACENT or item[1] == DT.OpponentState.STAGGER
			var t := States.put(core, item[1], null if is_idleish else atk, item[2], DT.Distance.ENGAGE)
			_update_both(a, b, core, t)
			_expect(errs, _ui_of(a) == _ui_of(b), "%02d %s 화면의 글 · 고리 · 색이 다름" % [n, item[0]])
	return _result(errs)
