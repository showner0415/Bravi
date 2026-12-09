extends Node2D
const QuietExit := preload("res://tests/quiet_exit.gd")
## 색 도형 리그 시험의 실행 도구(계획 058, 결정 982 · 983). 지금은 --measure=bartolo 갈래만 있다(작업 A6).
## 바르톨로를 실제 뷰에 놓고 상태 x 간격 x 모자마다 부위 상자의 중심과 줄 경계까지의 여유를 잰다(T3).
## 줄: bar,<상태>,<간격>,<모자>,<부위>,<cx>,<cy>,<줄>,<여유>,<w>,<h>. 끝 줄: BAR MEASURE OK <n>.
## --approach(계획 058c): 같은 갈래에 휘두름 가운데 · 타격 직전(x1.05) 장을 더 재고 range,<부위>,<최소y>,<최대y>,<가장 작은 여유> 줄을 낸다(y는 뿌리 기준).
## --opponent의 더해진 검사 R-1c · R-4 · R-9는 --strict가 아니면 NOTE로만 적는다(R-4는 늘 굳다).
## 뷰 · 포즈 · 그림 코드는 고치지 않는다. 상태는 opponent_states.gd의 put으로 놓는다(opponent_shots의 꼴).

const States := preload("res://tests/opponent_states.gd")
const DT := preload("res://scripts/duel/duel_types.gd")
const S := DT.OpponentState
const D := DT.Distance

## duel_scene.gd의 anchor와 같다(화면 0.5 · 0.62).
const ANCHOR := Vector2(640, 446.4)
## 화면 크기. 줄은 duel_scene.gd 424~425의 aim_cell과 같은 셈(세로를 셋으로)이다.
const SCREEN := Vector2(1280, 720)
const BoarRig := preload("res://tests/boar_rig.gd")
## R-1의 경계 여유(px). 982a가 잰 바르톨로의 가장 작은 여유다.
const MARGIN_MIN := 5.1
## 바르톨로의 줄(982a, 상태 · 모자와 상관없다). 부위 -> [멀리, 교전, 밀착].
const BAR_ROWS := {"head": [1, 0, 0], "hat": [0, 0, 0], "torso": [1, 1, 1], "legs": [1, 2, 2]}
const R1_PARTS := {"head": DT.Part.HEAD, "hat": DT.Part.HAT, "torso": DT.Part.TORSO, "legs": DT.Part.LEGS}
## R-2 · R-3 · R-3'의 문턱(계획 표, 값은 임시).
const SINGLE_HEAD_DEG := 12.0
const SINGLE_TIP_PX := 20.0
const CHARGE_ARM_DEG := 20.0
const CHARGE_LEAN_DEG := 6.0
const CHARGE_TIP_PX := 20.0
const SIDE_TIP_PX := 40.0
const SPLIT_ARM_DEG := 20.0
const SPLIT_TIP_PX := 20.0
## R-8(크게 치받기 대 대기 · 돌진)의 문턱(결정 1022, 값은 임시).
const BIG_ARM_DEG := 20.0
const BIG_LEAN_DEG := 6.0
## R-9(걸음의 멈칫 대 앞 타격)와 R-4(궤적이 엄니에 붙음)의 문턱(결정 1041, 값은 임시). 굽 문턱은 그 순간 엄니 끝-굽 거리가 모자라면 낮춘다.
const STEP_HEAD_DEG := 12.0
const STEP_TIP_PX := 20.0
const R4_CUT_PX := 12.0
const R4_LINE_PX := 6.0
const R4_HEEL_PX := 60.0
const ATTACK_KEYS: Array[String] = ["thrust", "cutl", "cutr", "big"]
const DIST_NAMES := {D.FAR: "far", D.ENGAGE: "engage", D.CLOSE: "close"}
const PART_KEYS := {
	"head": DT.Part.HEAD, "hat": DT.Part.HAT, "torso": DT.Part.TORSO, "legs": DT.Part.LEGS,
	"arm": DT.Part.SWORD_ARM, "hand": DT.Part.SWORD_HAND,
}

var _mode := ""
var _opp: OpponentData
var _weapon: WeaponData
var _core: DuelCore
var _atks := {}
var _wait := 2
var _checked := false
var _boar: OpponentData
var _boar_core: DuelCore
var _shots_dir := ""
var _write_art := false
var _opponent_path := ""
var _approach := false
var _strict := false
## --approach가 쌓는 부위별 뿌리 기준 y(최소, 최대)와 가장 작은 여유.
var _ranges := {}
var _shots: Array[Dictionary] = []
var _shot_index := -1
var _shot_wait := 0

@onready var _view: OpponentView = $OpponentView


func _ready() -> void:
	for arg in OS.get_cmdline_user_args():
		if arg.begins_with("--measure="):
			_mode = arg.trim_prefix("--measure=")
		elif arg.begins_with("--shots="):
			_shots_dir = arg.trim_prefix("--shots=")
		elif arg == "--write-art":
			_write_art = true
		elif arg.begins_with("--opponent="):
			_opponent_path = arg.trim_prefix("--opponent=")
		elif arg == "--approach":
			_approach = true
		elif arg == "--strict":
			_strict = true
	if _shots_dir != "" and DisplayServer.get_name() != "headless":
		DirAccess.make_dir_recursive_absolute(_shots_dir)
	else:
		_shots_dir = ""
	_opp = load(States.OPPONENT_PATH)
	_weapon = load(States.WEAPON_PATH)
	_core = States.make_core(false)
	for atk in _opp.attacks:
		if atk.dive or not atk.chain.is_empty():
			continue
		_atks[_key_of(atk)] = atk
	# 큰 베기는 attacks가 아니라 버릇의 응답에 있다(opponent_shots 90~92행과 같다).
	for habit in _opp.habits:
		if habit.response != null:
			_atks[_key_of(habit.response)] = habit.response
	_view.anchor = ANCHOR


func _key_of(atk: AttackData) -> String:
	if atk.is_big:
		return "big"
	match atk.direction:
		DT.Direction.CENTER:
			return "thrust"
		DT.Direction.LEFT:
			return "cutl"
	return "cutr"


func _process(_delta: float) -> void:
	if _wait > 0:
		_wait -= 1
		return
	if _write_art:
		set_process(false)
		QuietExit.finish(get_tree(), _write_art_files())
		return
	for key in ATTACK_KEYS:
		if not _atks.has(key):
			set_process(false)
			print("BOAR RIG FAIL: no single %s attack in opponent_01" % key)
			get_tree().quit(1)
			return
	if _mode == "bartolo":
		set_process(false)
		var count := _measure_bartolo()
		print("BAR MEASURE OK %d" % count)
		QuietExit.finish(get_tree(), 0)
		return
	if not _checked:
		_checked = true
		_boar = BoarRig.build() if _opponent_path == "" else (load(_opponent_path) as OpponentData)
		if _boar == null:
			set_process(false)
			print("RIG CHECK FAIL: cannot load opponent %s" % _opponent_path)
			get_tree().quit(1)
			return
		_boar_core = _make_boar_core()
		var problems := _check_boar()
		if not problems.is_empty():
			set_process(false)
			print("RIG CHECK FAIL: %s" % ", ".join(problems))
			get_tree().quit(1)
			return
		print("RIG CHECK OK")
		if _shots_dir == "":
			set_process(false)
			QuietExit.finish(get_tree(), 0)
			return
		_shots = _plan_shots()
		_shot_wait = 5
	_step_shots()


## 상태 여덟: 대기, 찌르기 · 왼 베기 · 오른 베기 · 큰 베기의 멈칫, 회수, 무너짐, 방심.
func _states() -> Array[Dictionary]:
	var out: Array[Dictionary] = [{"name": "idle", "state": S.IDLE, "atk": "", "p": 0.0}]
	for key in ATTACK_KEYS:
		var hold := OpponentMotion.hold_end((_atks[key] as AttackData).tell_time, _weapon.parry_window, _opp)
		out.append({"name": key + "-hold", "state": S.TELL, "atk": key, "p": hold})
	out.append({"name": "recover", "state": S.RECOVERY, "atk": "cutl", "p": 0.5})
	out.append({"name": "stagger", "state": S.STAGGER, "atk": "", "p": 0.0})
	out.append({"name": "complacent", "state": States.COMPLACENT, "atk": "", "p": 0.0})
	return out


func _measure_bartolo() -> int:
	var rows := 0
	for st in _states():
		var atk: AttackData = _atks.get(st["atk"]) if st["atk"] != "" else null
		for dist: int in [D.FAR, D.ENGAGE, D.CLOSE]:
			for hat in [false, true]:
				# opponent_shots의 _put과 같은 차례: setup(보간을 건너뜀) → 간격과 상태 → update_view.
				_view.setup(_opp, _weapon, hat)
				_view.set_target(-1)
				var t := States.put(_core, st["state"], atk, st["p"], dist)
				_view.update_view(_core, t, 0.0)
				rows += _bar_rows(str(st["name"]), dist, hat)
	if _approach:
		rows += _measure_approach()
		_print_ranges()
	return rows


## 지금 놓인 장의 부위 상자를 bar 줄로 내고 줄 수를 돌려준다. 뿌리 기준 y는 --approach의 range 줄이 쓴다.
func _bar_rows(state_name: String, dist: int, hat: bool) -> int:
	var rows := 0
	for key: String in PART_KEYS:
		var part: int = PART_KEYS[key]
		if part == DT.Part.HAT and not hat:
			continue
		var box: Rect2 = _view.call("_part_screen_rect", part)
		var center := box.get_center()
		var row := clampi(int(center.y / SCREEN.y * 3.0), 0, 2)
		var margin := minf(absf(center.y - SCREEN.y / 3.0), absf(center.y - SCREEN.y * 2.0 / 3.0))
		print("bar,%s,%s,%s,%s,%.1f,%.1f,%d,%.1f,%.1f,%.1f" % [
			state_name, DIST_NAMES[dist], "hat" if hat else "bare", key,
			center.x, center.y, row, margin, box.size.x, box.size.y])
		rows += 1
		var root_y := (center.y - _view.global_position.y) / maxf(_view.scale.y, 0.01)
		var prev: Array = _ranges.get(key, [INF, -INF, INF])
		_ranges[key] = [minf(prev[0], root_y), maxf(prev[1], root_y), minf(prev[2], margin)]
	return rows


## 결정 1041 (가): 공격 넷 x 간격 x 모자의 휘두름 가운데(u 0.66)와 타격 직전(진행 0.9999, 다가옴 x1.05)을 더 잰다.
func _measure_approach() -> int:
	var rows := 0
	for key in ATTACK_KEYS:
		var atk: AttackData = _atks[key]
		var hold := OpponentMotion.hold_end(atk.tell_time, _weapon.parry_window, _opp)
		for moment: Array in [["swing66", hold + (1.0 - hold) * 0.66], ["strike", 0.9999]]:
			for dist: int in [D.FAR, D.ENGAGE, D.CLOSE]:
				for hat in [false, true]:
					_view.setup(_opp, _weapon, hat)
					_view.set_target(-1)
					var t := States.put(_core, S.TELL, atk, float(moment[1]), dist)
					_view.update_view(_core, t, 0.0)
					rows += _bar_rows("%s-%s" % [key, moment[0]], dist, hat)
	return rows


## 부위마다 뿌리 기준 y(단위, 위가 음수)의 최소 · 최대와 줄 경계까지 가장 작은 여유. 모든 bar 줄(--approach의 새 장 포함)에서다.
func _print_ranges() -> void:
	for key: String in PART_KEYS:
		if not _ranges.has(key):
			continue
		var r: Array = _ranges[key]
		print("range,%s,%.1f,%.1f,%.1f" % [key, r[0], r[1], r[2]])


# ================================================================ 멧돼지 (A8)

func _make_boar_core() -> DuelCore:
	var rng := RandomNumberGenerator.new()
	rng.seed = 1
	var core := DuelCore.new()
	core.setup(load(States.RULES_PATH), _weapon, _boar, rng, [], false)
	return core


func _boar_attack(key: String) -> AttackData:
	match key:
		"charge":
			return _boar.attacks[BoarRig.CHARGE]
		"tuskl":
			return _boar.attacks[BoarRig.TUSK_LEFT]
		"tuskr":
			return _boar.attacks[BoarRig.TUSK_RIGHT]
		"big":
			for habit in _boar.habits:
				if habit.response != null:
					return habit.response
	return null


## --write-art: 빌더의 그림 일곱을 ART_DIR에 PNG로 쓴다(결정 1022). 가져오기는 다음 단계가 한다.
func _write_art_files() -> int:
	DirAccess.make_dir_recursive_absolute(ProjectSettings.globalize_path(BoarRig.ART_DIR))
	var imgs := BoarRig.images()
	var count := 0
	for key: String in imgs:
		var err := (imgs[key] as Image).save_png(ProjectSettings.globalize_path(BoarRig.ART_DIR + key + ".png"))
		if err != OK:
			print("ART WRITE FAIL: %s (error %d)" % [key, err])
			return 1
		count += 1
	print("ART WRITTEN %d %s" % [count, BoarRig.ART_DIR])
	return 0


func _hold_p(key: String) -> float:
	return OpponentMotion.hold_end(_boar_attack(key).tell_time, _weapon.parry_window, _boar)


## opponent_shots의 _put과 같은 차례: setup(보간을 건너뜀) → 간격과 상태 → update_view.
func _place(opp: OpponentData, core: DuelCore, state: int, atk: AttackData, p: float, dist: int, hat: bool) -> float:
	_view.setup(opp, _weapon, hat)
	_view.set_target(-1)
	var t := States.put(core, state, atk, p, dist)
	_view.update_view(core, t, 0.0)
	return t


## R-1의 상태: 대기, 돌진 · 엄니 왼 · 엄니 오의 멈칫과 타격 직전, 회수, 무너짐, 방심.
func _boar_states() -> Array[Dictionary]:
	var out: Array[Dictionary] = [{"name": "idle", "state": S.IDLE, "atk": "", "p": 0.0}]
	for key in ["charge", "tuskl", "tuskr"]:
		out.append({"name": key + "-hold", "state": S.TELL, "atk": key, "p": _hold_p(key)})
		out.append({"name": key + "-strike", "state": S.TELL, "atk": key, "p": 0.9999})
	out.append({"name": "recover", "state": S.RECOVERY, "atk": "tuskl", "p": 0.5})
	out.append({"name": "stagger", "state": S.STAGGER, "atk": "", "p": 0.0})
	out.append({"name": "complacent", "state": States.COMPLACENT, "atk": "", "p": 0.0})
	return out


## 예비 동작 key(빈 글이면 대기)의 진행 p에서 몸의 각과 엄니 끝(화면 좌표)을 읽는다.
func _probe(key: String, p: float, dist: int) -> Dictionary:
	return _probe_atk(null if key == "" else _boar_attack(key), p, dist)


func _probe_atk(atk: AttackData, p: float, dist: int) -> Dictionary:
	_place(_boar, _boar_core, S.IDLE if atk == null else S.TELL, atk, p, dist, false)
	var head := _view.get_node(^"Torso/Head") as Node2D
	return {
		"head": head.rotation_degrees,
		"arm": (_view.get_node(^"Torso/Arm") as Node2D).rotation_degrees,
		"lean": (_view.get_node(^"Torso") as Node2D).rotation_degrees,
		"tip": head.get_global_transform() * _tusk_off(atk),
	}


## 엄니 끝(머리 노드의 지역 좌표). --opponent이고 머리 파츠에 tip이 있으면 그 점을 공격의 쪽으로 뒤집어 쓰고, 아니면 빌더의 점이다(결정 1041 (나)).
func _tusk_off(atk: AttackData) -> Vector2:
	if _opponent_path != "" and _boar.art != null and _boar.art.head != null and _boar.art.head.tip.x >= 0.0:
		var off: Vector2 = (_boar.art.head.tip - _boar.art.head.joint) * _boar.art.head.units_per_px
		off.x *= SwingMotion.tip_side(atk)
		return off
	return BoarRig.TUSK_TIP


func _tip_gap(a: Dictionary, b: Dictionary) -> float:
	return ((a["tip"] as Vector2) - (b["tip"] as Vector2)).length()


## R-1 · R-2 · R-3 · R-3'를 재고 걸린 이름을 돌려준다. R-5(git diff)와 R-6(로그의 경고)은 러너가, R-7은 메인의 눈이 본다.
func _check_boar() -> Array[String]:
	var fails: Array[String] = []
	# R-1: 상태 x 간격 x 모자에서 머리 · 리본 · 몸통 · 다리 상자 중심이 바르톨로의 같은 줄이고 경계에서 MARGIN_MIN 이상.
	var bad := 0
	var min_margin := INF
	for st in _boar_states():
		var atk := _boar_attack(st["atk"])
		for dist: int in [D.FAR, D.ENGAGE, D.CLOSE]:
			for hat in [false, true]:
				_place(_boar, _boar_core, st["state"], atk, st["p"], dist, hat)
				for key: String in R1_PARTS:
					if key == "hat" and not hat:
						continue
					var center: Vector2 = (_view.call("_part_screen_rect", R1_PARTS[key]) as Rect2).get_center()
					var row := clampi(int(center.y / SCREEN.y * 3.0), 0, 2)
					var want: int = BAR_ROWS[key][dist]
					var margin := minf(absf(center.y - SCREEN.y / 3.0), absf(center.y - SCREEN.y * 2.0 / 3.0))
					var ok := row == want and margin >= MARGIN_MIN
					bad += 0 if ok else 1
					min_margin = minf(min_margin, margin)
					print("rig,r1,%s,%s,%s,%s,%.1f,%.1f,%d,%d,%.1f,%s" % [
						st["name"], DIST_NAMES[dist], "hat" if hat else "bare", key, center.x, center.y, row, want, margin,
						"ok" if ok else "FAIL"])
	print("R,R-1,%s,min_margin=%.1f bad=%d" % ["PASS" if bad == 0 else "FAIL", min_margin, bad])
	if bad > 0:
		fails.append("R-1")
	# R-2: 멈칫이 대기와 갈린다.
	var idle := _probe("", 0.0, D.ENGAGE)
	var r2_bad := 0
	var held := {}
	for key in ["charge", "tuskl", "tuskr"]:
		held[key] = _probe(key, _hold_p(key), D.ENGAGE)
		var h: Dictionary = held[key]
		var dh := absf(float(h["head"]) - float(idle["head"]))
		var da := absf(float(h["arm"]) - float(idle["arm"]))
		var dl := absf(float(h["lean"]) - float(idle["lean"]))
		var dt := _tip_gap(h, idle)
		var ok := (da >= CHARGE_ARM_DEG and (dl >= CHARGE_LEAN_DEG or dt >= CHARGE_TIP_PX)) if key == "charge" \
				else (dh >= SINGLE_HEAD_DEG and dt >= SINGLE_TIP_PX)
		r2_bad += 0 if ok else 1
		print("rig,r2,%s,head=%.1f,arm=%.1f,lean=%.1f,tip=%.1f,%s" % [key, dh, da, dl, dt, "ok" if ok else "FAIL"])
	print("R,R-2,%s,bad=%d" % ["PASS" if r2_bad == 0 else "FAIL", r2_bad])
	if r2_bad > 0:
		fails.append("R-2")
	# R-3: 엄니 왼 대 오의 멈칫. 머리 각의 부호가 다르고 엄니 끝 x가 교전 · 밀착에서 SIDE_TIP_PX 이상 갈린다.
	var r3_bad := 0
	for dist: int in [D.ENGAGE, D.CLOSE]:
		var left := _probe("tuskl", _hold_p("tuskl"), dist)
		var right := _probe("tuskr", _hold_p("tuskr"), dist)
		var gap := absf((left["tip"] as Vector2).x - (right["tip"] as Vector2).x)
		var ok := float(left["head"]) * float(right["head"]) < 0.0 and gap >= SIDE_TIP_PX
		r3_bad += 0 if ok else 1
		print("rig,r3,%s,head_l=%.1f,head_r=%.1f,tip_x_gap=%.1f,%s" % [DIST_NAMES[dist], left["head"], right["head"], gap, "ok" if ok else "FAIL"])
	print("R,R-3,%s,bad=%d" % ["PASS" if r3_bad == 0 else "FAIL", r3_bad])
	if r3_bad > 0:
		fails.append("R-3")
	# R-3': 돌진 대 단발 둘. 첫 장(진행 0.25)과 멈칫 모두에서 앞다리 각 차 또는 엄니 끝 차가 문턱 이상.
	var r3p_bad := 0
	for dist: int in [D.ENGAGE, D.CLOSE]:
		for mode in ["p25", "hold"]:
			var charge := _probe("charge", 0.25 if mode == "p25" else _hold_p("charge"), dist)
			for key in ["tuskl", "tuskr"]:
				var other := _probe(key, 0.25 if mode == "p25" else _hold_p(key), dist)
				var da := absf(float(charge["arm"]) - float(other["arm"]))
				var dt := _tip_gap(charge, other)
				var ok := da >= SPLIT_ARM_DEG or dt >= SPLIT_TIP_PX
				r3p_bad += 0 if ok else 1
				print("rig,r3p,%s,%s,%s,arm=%.1f,tip=%.1f,%s" % [DIST_NAMES[dist], mode, key, da, dt, "ok" if ok else "FAIL"])
	print("R,R-3p,%s,bad=%d" % ["PASS" if r3p_bad == 0 else "FAIL", r3p_bad])
	if r3p_bad > 0:
		fails.append("R-3p")
	# R-8(--opponent일 때만): 크게 치받기(버릇의 응답)가 대기 · 돌진과 갈린다. 진행 0.25와 멈칫 모두에서 앞다리 각 차 또는 몸 기울기 차가 문턱 이상.
	if _opponent_path != "" and _boar_attack("big") != null:
		var r8_bad := 0
		for dist: int in [D.ENGAGE, D.CLOSE]:
			for mode in ["p25", "hold"]:
				var big := _probe("big", 0.25 if mode == "p25" else _hold_p("big"), dist)
				for other_key in ["", "charge"]:
					var other := _probe(other_key, 0.25 if mode == "p25" else (0.0 if other_key == "" else _hold_p(other_key)), dist)
					var da := absf(float(big["arm"]) - float(other["arm"]))
					var dl := absf(float(big["lean"]) - float(other["lean"]))
					var ok := da >= BIG_ARM_DEG or dl >= BIG_LEAN_DEG
					r8_bad += 0 if ok else 1
					print("rig,r8,%s,%s,%s,arm=%.1f,lean=%.1f,%s" % [DIST_NAMES[dist], mode, "idle" if other_key == "" else other_key, da, dl, "ok" if ok else "FAIL"])
		print("R,R-8,%s,bad=%d" % ["PASS" if r8_bad == 0 else "FAIL", r8_bad])
		if r8_bad > 0:
			fails.append("R-8")
	if _opponent_path != "":
		fails.append_array(_check_opponent_extra())
	print("R,R-5,RUNNER,git status --porcelain scripts is judged by run_boar_rig_shots.ps1")
	print("R,R-6,RUNNER,OpponentView warnings and SCRIPT ERROR lines are judged by run_boar_rig_shots.ps1")
	print("R,R-7,MANUAL,main reads the -Shots frames")
	return fails


# ================================================================ --opponent의 더해진 검사 (결정 1041 (다)(라)(마)(사))

func _hold_of(atk: AttackData) -> float:
	return OpponentMotion.hold_end(atk.tell_time, _weapon.parry_window, _boar)


## 걸리면 --strict에서만 FAIL이고 아니면 NOTE다(그림 데이터가 서기 전의 값은 판의 눈이 본다).
func _soft_word(ok: bool) -> String:
	if ok:
		return "ok"
	return "FAIL" if _strict else "NOTE"


func _soft_summary(check: String, bad: int, extra: String, fails: Array[String]) -> void:
	if bad == 0:
		print("R,%s,PASS,%s" % [check, extra])
	elif _strict:
		print("R,%s,FAIL,%d" % [check, bad])
		fails.append(check)
	else:
		print("R,%s,NOTE,%d" % [check, bad])


func _check_opponent_extra() -> Array[String]:
	var fails: Array[String] = []
	var pairs := _step_pairs()
	_check_r1c(pairs, fails)
	_check_r4(fails)
	_check_r9(pairs, fails)
	return fails


## 공격 목록 · 모든 단 · 변주의 길에서 (앞 타격, 걸음) 쌍을 모은다. 같은 쌍은 한 번만이고 앞 타격은 길의 뿌리거나 앞 걸음이다.
func _step_pairs() -> Array[Dictionary]:
	var out: Array[Dictionary] = []
	var seen := {}
	var roots: Array[AttackData] = []
	roots.append_array(_boar.attacks)
	for tier in _boar.tiers:
		roots.append_array(tier.attacks)
	for root in roots:
		var routes: Array[AttackData] = [root]
		for variant in root.variants:
			routes.append(variant as AttackData)
		for route in routes:
			var prev := route
			for raw in route.chain:
				var step := raw as AttackData
				var id := "%d>%d" % [prev.get_instance_id(), step.get_instance_id()]
				if not seen.has(id):
					seen[id] = true
					out.append({"prev": prev, "step": step})
				prev = step
	return out


## R-1 (다): 크게 치받기와 걸음의 멈칫 · 타격 직전도 바르톨로의 같은 줄에 선다.
func _check_r1c(pairs: Array[Dictionary], fails: Array[String]) -> void:
	var list: Array[Dictionary] = []
	var big := _boar_attack("big")
	if big != null:
		list.append({"name": "big", "atk": big})
	for i in pairs.size():
		list.append({"name": "step%d" % (i + 1), "atk": pairs[i]["step"]})
	var bad := 0
	var min_margin := INF
	for item in list:
		var atk: AttackData = item["atk"]
		for moment: Array in [["hold", _hold_of(atk)], ["strike", 0.9999]]:
			for dist: int in [D.FAR, D.ENGAGE, D.CLOSE]:
				for hat in [false, true]:
					_place(_boar, _boar_core, S.TELL, atk, float(moment[1]), dist, hat)
					for key: String in R1_PARTS:
						if key == "hat" and not hat:
							continue
						var center: Vector2 = (_view.call("_part_screen_rect", R1_PARTS[key]) as Rect2).get_center()
						var row := clampi(int(center.y / SCREEN.y * 3.0), 0, 2)
						var want: int = BAR_ROWS[key][dist]
						var margin := minf(absf(center.y - SCREEN.y / 3.0), absf(center.y - SCREEN.y * 2.0 / 3.0))
						var ok := row == want and margin >= MARGIN_MIN
						bad += 0 if ok else 1
						min_margin = minf(min_margin, margin)
						print("rig,r1,%s-%s,%s,%s,%s,%.1f,%.1f,%d,%d,%.1f,%s" % [
							item["name"], moment[0], DIST_NAMES[dist], "hat" if hat else "bare", key, center.x, center.y, row, want,
							margin, _soft_word(ok)])
	_soft_summary("R-1c", bad, "min_margin=%.1f bad=0" % min_margin, fails)


## 앞다리 굽(팔 그림의 아래 가운데, 화면 좌표). 그림이 없으면 팔 노드의 자리다.
func _heel_global() -> Vector2:
	var sprite := _view.get_node(^"Torso/Arm/Art") as Sprite2D
	if sprite.texture == null:
		return (_view.get_node(^"Torso/Arm") as Node2D).global_position
	var size := sprite.texture.get_size()
	return sprite.to_global(Vector2(size.x * 0.5, size.y) + sprite.offset)


## R-4(결정 1041 (라)): 칼 그림이 없고 머리 tip이 있을 때만 선다. 베기 갈래는 live의 끝 점이 엄니 끝에서 12px 안,
## 줄 갈래는 휘두름이 시작되는 순간의 엄니 끝(뷰 지역 좌표)에서 줄의 선분까지 6px 안이고, 둘 다 같은 순간의 굽에서 멀다.
func _check_r4(fails: Array[String]) -> void:
	if not SwingMotion.head_tipped(_boar.art):
		print("R,R-4,SKIP")
		return
	var keys: Array[String] = ["charge", "tuskl", "tuskr"]
	if _boar_attack("big") != null:
		keys.append("big")
	var bad := 0
	for key in keys:
		var atk := _boar_attack(key)
		_place(_boar, _boar_core, S.TELL, atk, _hold_of(atk), D.ENGAGE, false)
		var style := _view.style_of(atk, _boar)
		var line := style != null and style.trail_line
		var e0_local := _view.to_local(_view.sword_tip_global())
		var scale0 := _view.scale.x
		_place(_boar, _boar_core, S.TELL, atk, 0.9999, D.ENGAGE, false)
		var scale1 := _view.scale.x
		var tip1 := _view.sword_tip_global()
		var heel := _heel_global()
		var rec: Dictionary = _view.trail_live()
		if rec.is_empty() and not _view.trail_frozen().is_empty():
			rec = _view.trail_frozen().back()
		var pts: PackedVector2Array = rec.get("pts", PackedVector2Array())
		var have := pts.size() >= 2
		var d_tip := -1.0
		var at := tip1
		if have:
			if line:
				var near := Geometry2D.get_closest_point_to_segment(e0_local, pts[0], pts[pts.size() - 1])
				d_tip = near.distance_to(e0_local) * scale0
				at = _view.to_global(near)
			else:
				at = _view.to_global(pts[pts.size() - 1])
				d_tip = at.distance_to(tip1)
		var tip_heel := tip1.distance_to(heel)
		var d_heel := at.distance_to(heel)
		var heel_limit := R4_HEEL_PX if tip_heel >= R4_HEEL_PX + 12.0 else maxf(tip_heel - 12.0, 0.0)
		var ok := have and d_tip <= (R4_LINE_PX if line else R4_CUT_PX) and d_heel > heel_limit
		bad += 0 if ok else 1
		print("R4,%s,%s,%.1f,%.1f,%.1f,%.3f,%.3f,%s" % [key, "line" if line else "cut", d_tip, d_heel, tip_heel, scale0, scale1,
				"ok" if ok else "FAIL"])
	print("R,R-4,%s,bad=%d" % ["PASS" if bad == 0 else "FAIL", bad])
	if bad > 0:
		fails.append("R-4")


## R-9(결정 1041 (마)): 걸음의 멈칫이 바로 앞 타격의 포즈와 갈리고, 왼 걸음과 오른 걸음의 엄니 끝이 교전 · 밀착에서 갈린다.
func _check_r9(pairs: Array[Dictionary], fails: Array[String]) -> void:
	if pairs.is_empty():
		print("R,R-9,SKIP")
		return
	var bad := 0
	var left: AttackData = null
	var right: AttackData = null
	for i in pairs.size():
		var prev: AttackData = pairs[i]["prev"]
		var step: AttackData = pairs[i]["step"]
		var before := _probe_atk(prev, 0.9999, D.ENGAGE)
		var held := _probe_atk(step, _hold_of(step), D.ENGAGE)
		var dh := absf(float(held["head"]) - float(before["head"]))
		var dt := _tip_gap(held, before)
		var ok := dh >= STEP_HEAD_DEG or dt >= STEP_TIP_PX
		bad += 0 if ok else 1
		print("rig,r9,step%d,head=%.1f,tip=%.1f,%s" % [i + 1, dh, dt, _soft_word(ok)])
		if step.direction == DT.Direction.LEFT and left == null:
			left = step
		elif step.direction == DT.Direction.RIGHT and right == null:
			right = step
	if left != null and right != null:
		for dist: int in [D.ENGAGE, D.CLOSE]:
			var l := _probe_atk(left, _hold_of(left), dist)
			var r := _probe_atk(right, _hold_of(right), dist)
			var gap := absf((l["tip"] as Vector2).x - (r["tip"] as Vector2).x)
			var ok := gap >= SIDE_TIP_PX
			bad += 0 if ok else 1
			print("rig,r9,lr,%s,tip_x_gap=%.1f,%s" % [DIST_NAMES[dist], gap, _soft_word(ok)])
	_soft_summary("R-9", bad, "bad=0", fails)


# ================================================================ 장

func _shot(shot_name: String, who: String, state: int, atk: String, p: float, dist: int, hat: bool, fx := "") -> Dictionary:
	return {"name": shot_name, "who": who, "state": state, "atk": atk, "p": p, "dist": dist, "hat": hat, "fx": fx}


func _plan_shots() -> Array[Dictionary]:
	var out: Array[Dictionary] = []
	for hat in [false, true]:
		var h := "-hat" if hat else ""
		for dist: int in [D.FAR, D.ENGAGE, D.CLOSE]:
			out.append(_shot("boar-idle-%s%s" % [DIST_NAMES[dist], h], "boar", S.IDLE, "", 0.0, dist, hat))
		for key in ["charge", "tuskl"]:
			out.append(_shot("boar-%s-tell25%s" % [key, h], "boar", S.TELL, key, 0.25, D.ENGAGE, hat))
			out.append(_shot("boar-%s-tell60%s" % [key, h], "boar", S.TELL, key, 0.6, D.ENGAGE, hat))
			out.append(_shot("boar-%s-tell60-close%s" % [key, h], "boar", S.TELL, key, 0.6, D.CLOSE, hat))
		out.append(_shot("boar-tuskr-tell60%s" % h, "boar", S.TELL, "tuskr", 0.6, D.ENGAGE, hat))
		out.append(_shot("boar-recover%s" % h, "boar", S.RECOVERY, "tuskl", 0.5, D.ENGAGE, hat))
		out.append(_shot("boar-stagger%s" % h, "boar", S.STAGGER, "", 0.0, D.ENGAGE, hat))
		out.append(_shot("boar-complacent%s" % h, "boar", States.COMPLACENT, "", 0.0, D.ENGAGE, hat))
		out.append(_shot("boar-hit-torso%s" % h, "boar", S.RECOVERY, "tuskl", 0.3, D.ENGAGE, hat, "hit"))
		out.append(_shot("boar-parry-open%s" % h, "boar", S.RECOVERY, "tuskl", 0.3, D.ENGAGE, hat, "parry"))
	# 판정 앞 장: 휘두름의 u 0.33 · 0.66(교전). R02c 찍기의 칸이고 (A)에서는 판정에 쓰지 않는다.
	for key in ["charge", "tuskl"]:
		var he := _hold_p(key)
		for u in [0.33, 0.66]:
			out.append(_shot("boar-%s-swing%d" % [key, roundi(u * 100.0)], "boar", S.TELL, key, he + (1.0 - he) * u, D.ENGAGE, false))
	# 바르톨로: 나란히 볼 같은 장 여섯.
	var big_hold := OpponentMotion.hold_end((_atks["big"] as AttackData).tell_time, _weapon.parry_window, _opp)
	var thrust_hold := OpponentMotion.hold_end((_atks["thrust"] as AttackData).tell_time, _weapon.parry_window, _opp)
	var cutl_hold := OpponentMotion.hold_end((_atks["cutl"] as AttackData).tell_time, _weapon.parry_window, _opp)
	out.append(_shot("bar-idle", "bar", S.IDLE, "", 0.0, D.ENGAGE, false))
	out.append(_shot("bar-thrust-tell25", "bar", S.TELL, "thrust", 0.25, D.ENGAGE, false))
	out.append(_shot("bar-thrust-hold", "bar", S.TELL, "thrust", thrust_hold, D.ENGAGE, false))
	out.append(_shot("bar-cutl-hold", "bar", S.TELL, "cutl", cutl_hold, D.ENGAGE, false))
	out.append(_shot("bar-big-hold", "bar", S.TELL, "big", big_hold, D.ENGAGE, false))
	out.append(_shot("bar-cutl-recover", "bar", S.RECOVERY, "cutl", 0.5, D.ENGAGE, false))
	return out


func _step_shots() -> void:
	if _shot_wait > 0:
		_shot_wait -= 1
		return
	if _shot_index >= 0 and _shots_dir != "":
		get_viewport().get_texture().get_image().save_png(_shots_dir.path_join(str(_shots[_shot_index]["name"]) + ".png"))
	_shot_index += 1
	if _shot_index >= _shots.size():
		set_process(false)
		print("RIG SHOTS OK %d" % _shots.size())
		QuietExit.finish(get_tree(), 0)
		return
	var shot := _shots[_shot_index]
	var is_boar: bool = shot["who"] == "boar"
	var opp: OpponentData = _boar if is_boar else _opp
	var core: DuelCore = _boar_core if is_boar else _core
	var key: String = shot["atk"]
	var atk: AttackData = null
	if key != "":
		atk = _boar_attack(key) if is_boar else (_atks[key] as AttackData)
	var t := _place(opp, core, shot["state"], atk, shot["p"], shot["dist"], shot["hat"])
	match str(shot["fx"]):
		"hit":
			_view.on_event({"type": DuelRecord.ATTACK, "result": DT.AttackResult.GRAZE, "part": DT.Part.TORSO,
					"direction": DT.Direction.CENTER, "dodged": false, "rash": false, "posture_gain": 0})
			_view.update_view(core, t, 0.01)
		"parry":
			_view.on_event({"type": DuelRecord.STRIKE, "result": DT.StrikeResult.PARRIED, "next_strike": -1.0, "braced": false})
			_view.update_view(core, t, 0.01)
	_shot_wait = 2
