extends Node2D
## 색 도형 리그 시험의 실행 도구(계획 058, 결정 982 · 983). 지금은 --measure=bartolo 갈래만 있다(작업 A6).
## 바르톨로를 실제 뷰에 놓고 상태 x 간격 x 모자마다 부위 상자의 중심과 줄 경계까지의 여유를 잰다(T3).
## 줄: bar,<상태>,<간격>,<모자>,<부위>,<cx>,<cy>,<줄>,<여유>,<w>,<h>. 끝 줄: BAR MEASURE OK <n>.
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
		get_tree().quit(_write_art_files())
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
		get_tree().quit(0)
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
			get_tree().quit(0)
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
				for key: String in PART_KEYS:
					var part: int = PART_KEYS[key]
					if part == DT.Part.HAT and not hat:
						continue
					var box: Rect2 = _view.call("_part_screen_rect", part)
					var center := box.get_center()
					var row := clampi(int(center.y / SCREEN.y * 3.0), 0, 2)
					var margin := minf(absf(center.y - SCREEN.y / 3.0), absf(center.y - SCREEN.y * 2.0 / 3.0))
					print("bar,%s,%s,%s,%s,%.1f,%.1f,%d,%.1f,%.1f,%.1f" % [
						st["name"], DIST_NAMES[dist], "hat" if hat else "bare", key,
						center.x, center.y, row, margin, box.size.x, box.size.y])
					rows += 1
	return rows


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
	var idle := key == ""
	_place(_boar, _boar_core, S.IDLE if idle else S.TELL, null if idle else _boar_attack(key), p, dist, false)
	var head := _view.get_node(^"Torso/Head") as Node2D
	return {
		"head": head.rotation_degrees,
		"arm": (_view.get_node(^"Torso/Arm") as Node2D).rotation_degrees,
		"lean": (_view.get_node(^"Torso") as Node2D).rotation_degrees,
		"tip": head.get_global_transform() * BoarRig.TUSK_TIP,
	}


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
	print("R,R-5,RUNNER,git status --porcelain scripts is judged by run_boar_rig_shots.ps1")
	print("R,R-6,RUNNER,OpponentView warnings and SCRIPT ERROR lines are judged by run_boar_rig_shots.ps1")
	print("R,R-7,MANUAL,main reads the -Shots frames")
	return fails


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
		get_tree().quit(0)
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
