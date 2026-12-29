extends Node
const QuietExit := preload("res://tests/quiet_exit.gd")
## 타격감 찍기(계획 H03 작업 1-아). 물리를 끄고 advance로 걸으며 내 공격의 순간을 찍는다. 묶음: A 내 공격의 걸음, B 9칸의 접촉, C 결과별·못 미침, D 맞은 포즈(상대 여덟), E 상대의 타격(다가옴·붙들기), F 얹는 것(비네트·불꽃·닿은 표시·잔상·자세 칸).
## 묶음 G(계획 R02c 7-2): G0 칼끝 표시 8장 · G1 갈래 띠 32장 · G2 걸음 띠 4장 · G3 높이 띠 15장(합 59). 띠의 청록 고리는 찍기 도구가 얹은 맞은 칸의 자리다.
## 묶음 H(계획 R04, 4장): H1 기회인 틈의 귀띔 · H2 첫 무장 해제의 "손이 풀렸다" · H3 · H4 끝 뒤 0.25 · 0.6초의 칼. 봇이 바르톨로의 실제 그림으로 한 판을 걷고, 읽기 층의 자리 차 · 팔 그림 묶음 · 칼 노드 · 임시 그림을 수로 잰다.
## 묶음 I(계획 R05a, 5장): I1 세라피나의 파고드는 찌르기 예비 동작 가운데 · I2 굴리엘모의 밀치기 예비 동작 가운데(밀착) · I3 밀쳐진 순간 뒤 0.2초 · I4 빠져서 받은 빈틈 · I5 굴리엘모의 큰 베기 예비 동작 가운데(밀착, I2와 실루엣을 견준다). 데이터(두 상대의 둘째 버릇)가 있어야 서므로 -Group I로만 돈다(기본 목록에 없다).
## 묶음 M(계획 G06 8장 + G06b 15장 + G06c 17장 + G06d 22장 + G06e 17장 = 79장): 바르톨로 · 세라피나의 스침 · 유효타 · 열린 패리 · 무장 해제 첫 장과 그 뒤, 쳐내진 팔을 넓힌 열의 parry · parry-0.3s(0.3s = 그림 창 뒤 0.075초, 칸이 비면 0.3) · parry-disarm, 송곳 가림과 겹친 빈틈 둘(M39 · M40) — 맞은 머리 · 쳐내진 팔의 텍스처와 읽기 층의 자리를 잰다. -Group M으로만 돈다.
## 묶음 N(계획 G06h 6장, 6장면): 바르톨로 · 굴리엘모 · 멧돼지의 열린 패리 뒤 쳐내진 칼 — N-<이름>-strip(줄 다섯 × 칸 열하나의 띠 장), N-<이름>-flip(1/60초 장 46 × 다섯 줄과 넘김 HTML). -Group N으로만 돈다.
## 인자: --swing=off(G0~G2를 지금 곡선으로, G3은 안 찍는다) · --trail-pull=<k>(궤적의 끌어당김을 이 값 하나로. G3은 k 하나만 찍는다).
## 실행: tests/run_feel_shots.ps1 -Group A,B,C -Shots <폴더>. 폴더가 없거나 헤드리스면 그림은 저장하지 않고 수만 잰다.
## 장마다 "feel,<이름>,<수...>,PASS|FAIL" 한 줄. 마지막 줄은 "FEEL SHOTS OK <장 수>" 또는 "FEEL SHOTS FAIL ...".

const DT := preload("res://scripts/duel/duel_types.gd")
const Plain := preload("res://tests/plain_opponent.gd")
const Bot := preload("res://tests/duel_bots.gd")
const States := preload("res://tests/opponent_states.gd")
const DUEL_PATH := "res://scenes/duel/duel.tscn"
const OPPONENT_PATH := "res://data/opponents/opponent_01.tres"
const DELTA := 1.0 / 60.0
const SETTLE_MSEC := 150
const SCREEN := Vector2(1280, 720)
const DIR_NAMES: Array[String] = ["left", "centre", "right"]
const HEIGHT_NAMES: Array[String] = ["high", "mid", "low"]
const DIST_NAMES: Array[String] = ["far", "engage", "close"]
const BODY_PARTS := {"torso": DT.Part.TORSO, "head": DT.Part.HEAD, "arm": DT.Part.SWORD_ARM, "legs": DT.Part.LEGS}
const STRIKE_TICKS := {"post": 1, "p3": 3, "p7": 7}
const G_WHICH: Array[String] = ["thrust", "cut-left", "cut-right", "big"]
const G_PHASES: Array[float] = [0.0, 0.33, 0.66, 1.0]
const G_POST: Array[int] = [1, 4, 8]
const G_CROP := 520
const G_CELL := 260
const G_PULLS: Array[float] = [0.0, 0.6, 1.0]
const G_RING := Color(0.1, 0.95, 0.95)
const G_ENGAGE_SCALE := 0.85
## (상대, 이름, 높이, 갈래): 세라피나 층층 찌르기 상·중·하(같은 기둥), 브루노의 아래쪽 칸, 바르톨로의 위쪽 칸.
const G3_SPECS := [["opponent_04", "serafina-high", 0, "stack"], ["opponent_04", "serafina-mid", 1, "stack"], ["opponent_04", "serafina-low", 2, "stack"],
		["opponent_02", "bruno-low", 2, "cut-left"], ["opponent_01", "bartolo-high", 0, "cut-left"]]
const G2_SPECS := [["opponent_01", "chain"], ["opponent_02", "sweep"], ["opponent_03", "dive"], ["opponent_06", "feint"]]

var _shots_dir := ""
var _groups: Array[String] = []
var _plan: Array = []
var _i := -1
var _node: Node
var _since := 0
var _frames := 0
var _shot_count := 0
var _failed := 0
var _swing_off := false
var _pull_override := -1.0


func _ready() -> void:
	var run_settings := get_node_or_null(^"/root/Settings")
	if run_settings != null and run_settings.has_method("detach_for_run"):
		run_settings.call("detach_for_run")
	for arg in OS.get_cmdline_user_args():
		if arg.begins_with("--shots="):
			_shots_dir = arg.trim_prefix("--shots=")
		elif arg.begins_with("--group="):
			for g in arg.trim_prefix("--group=").split(","):
				_groups.append(g.strip_edges().to_upper())
		elif arg == "--swing=off":
			_swing_off = true
		elif arg.begins_with("--trail-pull="):
			_pull_override = clampf(arg.trim_prefix("--trail-pull=").to_float(), 0.0, 1.0)
	if _shots_dir != "" and DisplayServer.get_name() != "headless":
		DirAccess.make_dir_recursive_absolute(_shots_dir)
	else:
		_shots_dir = ""
	_build_plan()
	_next()


func _want(group: String) -> bool:
	return _groups.is_empty() or _groups.has(group)


## 묶음 I는 그룹을 안 주면 돌지 않는다(옛 줄이 한 줄도 다르게 돌게. 계획 R05a 결정 1501).
func _want_i() -> bool:
	return _groups.has("I")


## 묶음 J도 그룹을 안 주면 돌지 않는다(계획 R05b 결정 1670).
func _want_j() -> bool:
	return _groups.has("J")


## 묶음 K도 그룹을 안 주면 돌지 않는다(계획 R05c 결정 1966).
func _want_k() -> bool:
	return _groups.has("K")


## 묶음 M도 그룹을 안 주면 돌지 않는다(계획 G06 결정 7382 — 기본 186장 그대로).
func _want_m() -> bool:
	return _groups.has("M")


## 묶음 N도 그룹을 안 주면 돌지 않는다(계획 G06h — 기본 목록과 M의 장 · 그림 그대로).
func _want_n() -> bool:
	return _groups.has("N")


func _want_g(sub: String) -> bool:
	return _groups.is_empty() or _groups.has("G") or _groups.has(sub)


func _item(group: String, shot_name: String, distance: int, direction: int, height: int, at: String, lunge := false, recovery := false) -> Dictionary:
	return {"group": group, "name": shot_name, "dist": distance, "dir": direction, "h": height, "at": at, "lunge": lunge, "recovery": recovery}


func _build_plan() -> void:
	var engage := DT.Distance.ENGAGE
	var close := DT.Distance.CLOSE
	var far := DT.Distance.FAR
	if _want("A"):
		var steps := ["press", "t2", "lift", "pre3", "hit", "p3", "p8", "end"]
		for combo: Array in [["thrust-mid", 1, 1], ["cut-left-mid", 0, 1], ["cut-left-high", 0, 0]]:
			for step: String in steps:
				_plan.append(_item("A", "A-%s-%s" % [combo[0], step], engage, combo[1], combo[2], step))
		_plan.append(_item("A", "A-close-cut-left-mid-liftend", close, 0, 1, "liftend"))
	if _want("B"):
		for distance in [engage, close]:
			for d in 3:
				for h in 3:
					_plan.append(_item("B", "B-%s-%s-%s" % [DIST_NAMES[distance], DIR_NAMES[d], HEIGHT_NAMES[h]], distance, d, h, "hit"))
		for h in 3:
			_plan.append(_item("B", "B-lunge-%s" % HEIGHT_NAMES[h], far, 1, h, "hit", true))
	if _want("C"):
		_plan.append(_item("C", "C-touch", engage, 1, 1, "p4", false, true))
		_plan.append(_item("C", "C-bounce", engage, 1, 1, "p4"))
		# 송곳에 걸림은 막힘과 같은 그림이다(결정 932의 튕김). 이름만 따로 두고 같은 길로 찍는다.
		_plan.append(_item("C", "C-spike", engage, 1, 1, "p4"))
		_plan.append(_item("C", "C-dodge", engage, 1, 0, "p4", false, true))
		for d in 3:
			for h in 3:
				_plan.append(_item("C", "C-short-%s-%s" % [DIR_NAMES[d], HEIGHT_NAMES[h]], far, d, h, "hit"))
		for h in 3:
			_plan.append(_item("C", "C-lunge-%s" % HEIGHT_NAMES[h], far, 1, h, "hit", true))
	if _want("D"):
		for n in range(1, 9):
			var stem := "opponent_%02d" % n
			for part_name: String in BODY_PARTS:
				_plan.append({"group": "D", "kind": "hit", "name": "D-%s-%s" % [stem, part_name], "stem": stem, "part": BODY_PARTS[part_name], "cells": 1, "result": DT.AttackResult.GRAZE})
		_plan.append({"group": "D", "kind": "hit", "name": "D-opponent_01-cells2", "stem": "opponent_01", "part": DT.Part.TORSO, "cells": 2, "result": DT.AttackResult.GRAZE})
		_plan.append({"group": "D", "kind": "hit", "name": "D-opponent_01-hit", "stem": "opponent_01", "part": DT.Part.TORSO, "cells": 1, "result": DT.AttackResult.HIT})
		_plan.append({"group": "D", "kind": "parried", "name": "D-opponent_01-parried", "stem": "opponent_01"})
	if _want("E"):
		for combo: Array in [["thrust", "opponent_01", DT.StrikeResult.BLOCKED], ["big", "opponent_01", DT.StrikeResult.GRAZE], ["dive", "opponent_03", DT.StrikeResult.PARRIED]]:
			for stage in ["swing", "pre1", "post", "p3", "p7"]:
				_plan.append({"group": "E", "kind": "strike", "name": "E-%s-%s" % [combo[0], stage], "stem": combo[1], "which": combo[0], "stage": stage, "result": combo[2]})

	if _want("F"):
		var dark := _darkest_stage()
		for label: Array in [["alley", "alley"], ["dark", dark]]:
			_plan.append({"group": "F", "kind": "fx", "fx": "vignette", "name": "F-vignette-%s-left-graze" % label[0], "stem": "opponent_01", "stage": label[1], "side": FeelFx.SIDE_LEFT, "strong": false})
			_plan.append({"group": "F", "kind": "fx", "fx": "vignette", "name": "F-vignette-%s-right-hit" % label[0], "stem": "opponent_01", "stage": label[1], "side": FeelFx.SIDE_RIGHT, "strong": true})
		for fx_name: String in ["parry", "block", "ring", "posture"]:
			_plan.append({"group": "F", "kind": "fx", "fx": fx_name, "name": "F-%s" % fx_name, "stem": "opponent_01"})
		_plan.append({"group": "F", "kind": "fx", "fx": "touch", "name": "F-mark-touch", "dir": 1, "want": {&"fan": 5}})
		_plan.append({"group": "F", "kind": "fx", "fx": "kink", "name": "F-mark-kink", "dir": 1, "want": {&"kink": 2}})
		_plan.append({"group": "F", "kind": "fx", "fx": "trail", "name": "F-afterimage", "dir": 0, "want": {}})
	if _want("H"):
		for spec: Array in [["hint", "H1-hint"], ["loosen", "H2-loosen"], ["flight25", "H3-flight-025"], ["flight60", "H4-flight-060"]]:
			_plan.append({"group": "H", "kind": "h", "name": spec[1], "which": spec[0]})
	if _want_i():
		for spec: Array in [["I1-serafina-dive", "opponent_04", "dive"], ["I2-guglielmo-shove", "opponent_07", "shove"], ["I3-guglielmo-shoved", "opponent_07", "shoved"],
				["I4-guglielmo-stepped", "opponent_07", "stepped"], ["I5-guglielmo-big", "opponent_07", "big"]]:
			_plan.append({"group": "I", "kind": "i", "name": spec[0], "stem": spec[1], "which": spec[2]})
	if _want_j():
		for spec: Array in [["J1-bruno-raise", "opponent_02", "grazed_chain"], ["J2-lorenzo-angry-dive", "opponent_03", "grazed_dive"],
				["J3-lorenzo-own-dive", "opponent_03", "own_dive"], ["J4-bruno-sweep-low", "opponent_02", "own_sweep_low"]]:
			_plan.append({"group": "J", "kind": "j", "name": spec[0], "stem": spec[1], "which": spec[2]})
	if _want_k():
		for spec: Array in [["K1-agostino-scold", "opponent_05", "scold"], ["K2-agostino-big", "opponent_05", "big"],
				["K3-beatrice-brim", "opponent_06", "grazed_chain"], ["K4-beatrice-feint", "opponent_06", "own_feint"],
				["K5-cornelia-slash", "opponent_08", "grazed_chain"], ["K6-cornelia-cover", "opponent_08", "own_cover"]]:
			_plan.append({"group": "K", "kind": "k", "name": spec[0], "stem": spec[1], "which": spec[2]})
	if _want_m():
		for spec: Array in [["M1-bartolo-graze", "opponent_01", "graze"], ["M2-bartolo-graze-0.2s", "opponent_01", "graze_later"], ["M3-bartolo-hit", "opponent_01", "hit"],
				["M4-bartolo-parry", "opponent_01", "parry"], ["M5-bartolo-parry-0.3s", "opponent_01", "parry_later"], ["M6-bartolo-parry-disarm", "opponent_01", "parry_disarm"],
				["M7-serafina-graze", "opponent_04", "graze"], ["M8-serafina-parry", "opponent_04", "parry"]]:
			_plan.append({"group": "M", "kind": "m", "name": spec[0], "stem": spec[1], "which": spec[2]})
		# 계획 G06b · G06c: 쳐내진 팔을 넓힌 열(M9~M38) — 바르톨로 M4~M6과 같은 셋. G06c 다섯은 M24~M38
		var m_n := 9
		for pair: Array in [["bruno", "opponent_02"], ["lorenzo", "opponent_03"], ["agostino", "opponent_05"], ["beatrice", "opponent_06"], ["guglielmo", "opponent_07"],
				["cornelia", "opponent_08"], ["bastiano", "opponent_10"], ["rosanna", "opponent_11"], ["ferruccio", "opponent_12"], ["marzia", "opponent_13"]]:
			for kind: Array in [["parry", "parry"], ["parry-0.3s", "parry_later"], ["parry-disarm", "parry_disarm"]]:
				_plan.append({"group": "M", "kind": "m", "name": "M%d-%s-%s" % [m_n, pair[0], kind[0]], "stem": pair[1], "which": kind[1]})
				m_n += 1
		# 계획 G06c 8389: 송곳 가림 회수에서 쳐내진 팔이 가린 줄 표지와 겹치는지
		_plan.append({"group": "M", "kind": "m", "name": "M39-cornelia-parry-cover", "stem": "opponent_08", "which": "parry_cover"})
		_plan.append({"group": "M", "kind": "m", "name": "M40-ferruccio-parry-cover", "stem": "opponent_12", "which": "parry_cover"})
		# 계획 G06d: 여섯 상대의 둘째 고리(M41~M58), 람베르토 송곳 가림(M59), 밀친 패리(M60~M62)
		m_n = 41  # M39 · M40은 이름을 손으로 적어 m_n이 39에 서 있다
		for pair: Array in [["serafina", "opponent_04"], ["ugo", "opponent_14"], ["zanobi", "opponent_15"], ["diamante", "opponent_16"], ["lamberto", "opponent_17"], ["vincenza", "opponent_18"]]:
			for kind: Array in [["parry", "parry"], ["parry-0.3s", "parry_later"], ["parry-disarm", "parry_disarm"]]:
				_plan.append({"group": "M", "kind": "m", "name": "M%d-%s-%s" % [m_n, pair[0], kind[0]], "stem": pair[1], "which": kind[1]})
				m_n += 1
		_plan.append({"group": "M", "kind": "m", "name": "M59-lamberto-parry-cover", "stem": "opponent_17", "which": "parry_cover"})
		_plan.append({"group": "M", "kind": "m", "name": "M60-ugo-parry-shove", "stem": "opponent_14", "which": "parry_shove"})
		_plan.append({"group": "M", "kind": "m", "name": "M61-vincenza-parry-shove", "stem": "opponent_18", "which": "parry_shove"})
		_plan.append({"group": "M", "kind": "m", "name": "M62-guglielmo-parry-shove", "stem": "opponent_07", "which": "parry_shove"})
		# 계획 G06e 8417: 베기 패리 열일곱(M63~M79), 차례는 hit_art_tests KNOCKED_STEMS
		m_n = 63
		for pair: Array in [["bartolo", "opponent_01"], ["bruno", "opponent_02"], ["lorenzo", "opponent_03"], ["agostino", "opponent_05"], ["beatrice", "opponent_06"], ["guglielmo", "opponent_07"],
				["cornelia", "opponent_08"], ["bastiano", "opponent_10"], ["rosanna", "opponent_11"], ["ferruccio", "opponent_12"], ["marzia", "opponent_13"], ["serafina", "opponent_04"],
				["ugo", "opponent_14"], ["zanobi", "opponent_15"], ["diamante", "opponent_16"], ["lamberto", "opponent_17"], ["vincenza", "opponent_18"]]:
			_plan.append({"group": "M", "kind": "m", "name": "M%d-%s-parry-slash" % [m_n, pair[0]], "stem": pair[1], "which": "parry_slash"})
			m_n += 1
		# 계획 202b: 젬마(opponent_19)의 넷 M80~M83
		m_n = 80
		for kind: Array in [["parry", "parry"], ["parry-0.3s", "parry_later"], ["parry-disarm", "parry_disarm"], ["parry-slash", "parry_slash"]]:
			_plan.append({"group": "M", "kind": "m", "name": "M%d-gemma-%s" % [m_n, kind[0]], "stem": "opponent_19", "which": kind[1]})
			m_n += 1
	if _want_n():
		# 계획 G06h 8486: 시범 셋 × (띠 장, 넘김 장)
		# 고르는 법 pick: 빈 글 = 찌르기 회수 × 큰 베기 tell(지금 길), worst · only2 = 시험 T878이 고른 짝
		for trio: Array in [["bartolo", "opponent_01", ""], ["guglielmo", "opponent_07", ""], ["guglielmo-hold", "opponent_07", "only2"], ["bruno", "opponent_02", "worst"],
				["lorenzo", "opponent_03", "worst"], ["bastiano", "opponent_10", "worst"], ["rosanna", "opponent_11", "worst"], ["vincenza", "opponent_18", "worst"], ["ugo", "opponent_14", "only2"],
				["bastiano-only2", "opponent_10", "only2"], ["rosanna-only2", "opponent_11", "only2"], ["vincenza-only2", "opponent_18", "only2"]]:
			_plan.append({"group": "N", "kind": "n_strip", "name": "N-%s-strip" % trio[0], "stem": trio[1], "pick": trio[2]})
			_plan.append({"group": "N", "kind": "n_flip", "name": "N-%s-flip" % trio[0], "stem": trio[1], "pick": trio[2]})
	if _want_g("G0"):
		for n in range(1, 9):
			_plan.append({"group": "G", "kind": "g0", "name": "G0-opponent_%02d" % n, "stem": "opponent_%02d" % n})
	if _want_g("G1"):
		for n in range(1, 9):
			for which in G_WHICH:
				_plan.append({"group": "G", "kind": "strip", "name": "G1-opponent_%02d-%s" % [n, which], "stem": "opponent_%02d" % n, "which": which, "pull": _pull_override})
	if _want_g("G2"):
		for spec: Array in G2_SPECS:
			_plan.append({"group": "G", "kind": "strip", "name": "G2-%s-%s" % [spec[0], spec[1]], "stem": spec[0], "which": spec[1], "pull": _pull_override})
	if _want_g("G3") and not _swing_off:
		for spec: Array in G3_SPECS:
			for k in ([_pull_override] if _pull_override >= 0.0 else G_PULLS):
				_plan.append({"group": "G", "kind": "strip", "name": "G3-%s-k%02d" % [spec[1], int(round(k * 10.0))], "stem": spec[0], "which": spec[3],
						"height": spec[2], "pull": k, "full": true})


func _next() -> void:
	if _node != null:
		_node.free()
		_node = null
	_i += 1
	if _i >= _plan.size():
		if _failed == 0:
			print("FEEL SHOTS OK %d" % _shot_count)
		else:
			print("FEEL SHOTS FAIL %d of %d" % [_failed, _shot_count])
		set_process(false)
		QuietExit.finish(get_tree(), 0 if _failed == 0 else 1)
		return
	_pose(_plan[_i])
	_since = Time.get_ticks_msec()
	_frames = 0


func _pose(item: Dictionary) -> void:
	if item.get("kind") == "fx":
		_pose_fx(item)
		return
	if item.get("kind") == "h":
		_pose_h(item)
		return
	if item.get("kind") == "g0":
		_pose_g0(item)
		return
	if item.get("kind") == "strip":
		_run_strip(item)
		return
	if item.get("kind") == "i":
		_pose_i(item)
		return
	if item.get("kind") == "j":
		_pose_j(item)
		return
	if item.get("kind") == "k":
		_pose_k(item)
		return
	if item.get("kind") == "m":
		_pose_m(item)
		return
	if item.get("kind") == "n_strip" or item.get("kind") == "n_flip":
		_pose_n(item)
		return
	if item.has("kind"):
		_pose_body(item)
		return
	var opponent := Plain.of(load(OPPONENT_PATH) as OpponentData)
	_node = (load(DUEL_PATH) as PackedScene).instantiate()
	_node.set("practice_opponent", opponent)
	_node.set("mouse_aim_enabled", false)
	_node.set("rng_seed", 1)
	add_child(_node)
	_node.set_process(false)
	_node.set_physics_process(false)
	var core: DuelCore = _node.get("core")
	var atk: AttackData = core.opponent_data.attacks[0] if item["recovery"] else null
	var state: int = DT.OpponentState.IDLE
	if item["recovery"]:
		state = DT.OpponentState.RECOVERY
	elif item["lunge"]:
		state = States.COMPLACENT
	States.put(core, state, atk, 0.0, item["dist"])
	if item["recovery"]:
		core.brain.state_end = core.time + 5.0
	core.set("_approach_at", INF)
	var opp := _node.get("_opponent_view") as OpponentView
	var sword := _node.get("_sword_view") as PlayerSwordView
	opp.setup(core.opponent_data, core.weapon, core.opponent_has_hat)
	sword.setup()
	_node.set("_display_time", core.time)
	_node.call("_update_views", 0.0)
	core.set_aim(item["dir"], item["h"])
	var rest := sword.tip_global()
	core.press_attack()
	_node.call("_update_views", 0.0)
	var windup := core.player_state_end - core.player_state_start
	var judge_tick := int(ceil(windup / DELTA - 0.001))
	var strike := minf(PlayerSwordView.STRIKE_TIME, 0.45 * windup)
	var at: String = item["at"]
	var tick := 0
	var judged := -1
	var before := core.record.of_type(DuelRecord.ATTACK).size()
	while tick < 240:
		if _matches(at, tick, judged, windup, strike, judge_tick, core):
			break
		_node.call("advance", DELTA)
		tick += 1
		if judged < 0 and core.record.of_type(DuelRecord.ATTACK).size() > before:
			judged = tick
	item["m"] = _measure(sword, rest, judged)


func _matches(at: String, tick: int, judged: int, windup: float, strike: float, judge_tick: int, core: DuelCore) -> bool:
	match at:
		"press":
			return tick == 0
		"t2":
			return tick == 2
		"lift":
			return tick == int(round(windup * 0.5 / DELTA))
		"liftend":
			return tick == int(floor((windup - strike) / DELTA))
		"pre3":
			return tick == maxi(judge_tick - 3, 1)
		"hit":
			return judged >= 0
		"p3":
			return judged >= 0 and tick == judged + 3
		"p4":
			return judged >= 0 and tick == judged + 4
		"p8":
			return judged >= 0 and tick == judged + 8
		"end":
			return judged >= 0 and core.player_state == DT.PlayerState.READY
	return true


func _measure(sword: PlayerSwordView, rest: Vector2, judged: int) -> Dictionary:
	var blade := sword.get_node("Sword") as Polygon2D
	var tip := sword.tip_global()
	var plan: Dictionary = sword.get("_hold_plan")
	var m := {"move": tip.distance_to(rest), "kink": rad_to_deg(absf(blade.rotation)), "scale": blade.scale.y,
			"sleeve": sword.sleeve_top_at(sword.position, sword.rotation), "onscreen": Rect2(Vector2.ZERO, SCREEN).has_point(tip),
			"dist": -1.0, "from_contact": -1.0, "short": false, "judged": judged}
	if not plan.is_empty():
		m["dist"] = tip.distance_to(plan["target"])
		m["from_contact"] = tip.distance_to(plan["contact"])
		m["short"] = plan["short"]
	return m


## T213과 같은 울타리: 판정 뒤 첫 장의 칼끝–목표 ≤ 6px(닿지 않는 거리는 접촉점에서 ≥ 60px), 누른 뒤 2 tick에 ≥ 8px 이동, 판정 3 tick 앞은 목표에서 ≥ 40px. 꺾임·scale.y는 수만 찍는다.
func _verdict(item: Dictionary) -> bool:
	var m: Dictionary = item["m"]
	var ok: bool = m["onscreen"]
	var at: String = item["at"]
	if at == "hit" and m["dist"] >= 0.0:
		ok = ok and m["dist"] <= 6.0
		if m["short"]:
			ok = ok and m["from_contact"] >= 60.0
	elif at == "t2":
		ok = ok and m["move"] >= 8.0
	elif at == "pre3" and m["dist"] >= 0.0:
		ok = ok and m["dist"] >= 40.0
	return ok


func _process(_delta: float) -> void:
	if _node == null:
		return
	_frames += 1
	if _frames < 3 or (_shots_dir != "" and Time.get_ticks_msec() - _since < SETTLE_MSEC):
		return
	var item: Dictionary = _plan[_i]
	var is_g: bool = item.get("kind") == "g0" or item.get("kind") == "strip" or item.get("kind") == "n_strip" or item.get("kind") == "n_flip"
	if is_g and not item.get("done", false):
		# 띠는 여러 프레임에 걸쳐 찍으니 끝날 때까지 기다린다. 스크립트 오류로 멈춘 장은 시한에서 실패로 센다.
		if Time.get_ticks_msec() - _since > 30000:
			item["done"] = true
			item["ok"] = false
			item["line"] = "TIMEOUT (script error in the strip)"
		return
	if _shots_dir != "":
		# 창이 가려지거나 최소화되면 엔진이 그리기를 건너뛰어 낡은 프레임이 찍힌다 — 찍기 직전에 한 번 그린다(G06f 8445).
		if not is_g:
			RenderingServer.force_draw(false)
		var image: Image = item.get("image") if is_g else get_viewport().get_texture().get_image()
		if image != null and not image.is_empty():
			image.save_png(_shots_dir.path_join(String(item["name"]) + ".png"))
	if item.has("kind"):
		var body_ok: bool = item.get("ok", false)
		if not body_ok:
			_failed += 1
		_shot_count += 1
		_emit("feel,%s,%s,%s" % [item["name"], item.get("line", "NO RESULT (script error in the shot)"), "PASS" if body_ok else "FAIL"])
		_next()
		return
	if not item.has("m"):
		_failed += 1
		_shot_count += 1
		_emit("feel,%s,NO RESULT (script error in the shot),FAIL" % item["name"])
		_next()
		return
	var m: Dictionary = item["m"]
	var ok := _verdict(item)
	if not ok:
		_failed += 1
	_shot_count += 1
	_emit("feel,%s,dist=%.1f,move=%.1f,kink=%.1f,scale=%.2f,sleeve=%.1f,%s" % [item["name"], m["dist"], m["move"], m["kink"], m["scale"], m["sleeve"], "PASS" if ok else "FAIL"])
	_next()


# ================================================================ D·E: 상대의 몸(계획 H03 작업 2-바)

## 결투 씬을 물리 없이 세우고 상대를 대기로 둔다. 판정을 돌리지 않고 뷰에 이벤트를 먹인다.
func _make_body_node(stem: String) -> DuelCore:
	var opponent := load("res://data/opponents/%s.tres" % stem) as OpponentData
	_node = (load(DUEL_PATH) as PackedScene).instantiate()
	_node.set("practice_opponent", opponent)
	_node.set("mouse_aim_enabled", false)
	_node.set("rng_seed", 1)
	add_child(_node)
	_node.set_process(false)
	_node.set_physics_process(false)
	var core: DuelCore = _node.get("core")
	States.put(core, DT.OpponentState.IDLE, null, 0.0, DT.Distance.ENGAGE)
	core.set("_approach_at", INF)
	(_node.get("_opponent_view") as OpponentView).setup(core.opponent_data, core.weapon, core.opponent_has_hat)
	(_node.get("_sword_view") as PlayerSwordView).setup()
	return core


func _frame(core: DuelCore, at: float) -> void:
	_node.set("_display_time", at)
	_node.call("_update_views", 0.0)


## 읽기 층(상태 글자·귀띔·고리)의 전역 자리.
func _label_points(opp: OpponentView) -> Array[Vector2]:
	return [(opp.get_node(^"StateLabel") as Control).global_position, (opp.get_node(^"StateHint") as Control).global_position,
			(opp.get_node(^"Ring") as Node2D).global_position]


func _label_diff(a: Array[Vector2], b: Array[Vector2]) -> float:
	var worst := 0.0
	for i in a.size():
		worst = maxf(worst, a[i].distance_to(b[i]))
	return worst


func _pose_body(item: Dictionary) -> void:
	var core := _make_body_node(item["stem"])
	var opp := _node.get("_opponent_view") as OpponentView
	if item["kind"] == "strike":
		_pose_strike(item, core, opp)
		return
	_frame(core, core.time)
	var labels := _label_points(opp)
	var attack: AttackData = core.opponent_data.attacks[0]
	if item["kind"] == "parried":
		opp.on_event({"type": DuelRecord.STRIKE, "result": DT.StrikeResult.PARRIED, "next_strike": -1.0, "braced": false, "closed": false, "attack": attack})
	else:
		opp.on_event({"type": DuelRecord.ATTACK, "result": item["result"], "part": item["part"], "direction": DT.Direction.LEFT,
				"cells": item["cells"], "dodged": false, "rash": false, "posture_gain": 0})
	_frame(core, core.time)
	var diff := _label_diff(labels, _label_points(opp))
	item["ok"] = diff <= 0.01
	item["line"] = "lean=%.1f,head=%.1f,arm=%.1f,label_diff=%.3f" % [(opp.get_node(^"Torso") as Node2D).rotation_degrees,
			(opp.get_node(^"Torso/Head") as Node2D).rotation_degrees, (opp.get_node(^"Torso/Arm") as Node2D).rotation_degrees, diff]


func _find_attack(opponent: OpponentData, which: String) -> AttackData:
	for atk in opponent.attacks:
		match which:
			"thrust":
				if atk.direction == DT.Direction.CENTER and not atk.is_big and not atk.dive and atk.chain.is_empty():
					return atk
			"big":
				if atk.is_big and atk.chain.is_empty():
					return atk
			"slash":
				if atk.direction != DT.Direction.CENTER and not atk.is_big and not atk.dive and not atk.shove and atk.chain.is_empty():
					return atk
			"dive":
				if atk.dive:
					return atk
			"shove":
				if atk.shove:
					return atk
	# 큰 베기는 공격 목록이 아니라 버릇의 응답에 있다(바르톨로 1단).
	if which == "big":
		for habit in opponent.habits:
			if habit.response != null and habit.response.is_big and habit.response.chain.is_empty():
				return habit.response
	# 둘째 버릇의 반응(파고드는 찌르기 · 밀치기)도 찾는다(계획 R05a).
	if which == "dive" or which == "shove":
		return _find_reaction(opponent, which)
	return null


## 세라피나처럼 베기가 이어 붙는 타격(chain)의 뒷걸음에만 있는 상대용 — 기본 길이 못 찾을 때만 탄다.
func _find_chain_slash(opponent: OpponentData) -> AttackData:
	var pools: Array = [opponent.attacks]
	for tier in opponent.tiers:
		pools.append(tier.attacks)
	for pool in pools:
		for root in pool:
			for step in root.chain:
				var s := step as AttackData
				if s != null and s.direction != DT.Direction.CENTER and not s.is_big and not s.dive and not s.shove:
					return s
	return null


## 상대 타격의 한 장: 휘두름 시작 / 타격 1 tick 앞 / 타격 뒤 1·3·7 tick. 크기의 배율과 읽기 층의 자리 차, 붙든 타격 포즈를 잰다.
func _pose_strike(item: Dictionary, core: DuelCore, opp: OpponentView) -> void:
	var atk := _find_attack(core.opponent_data, item["which"])
	var dur := atk.tell_time
	var swing := OpponentMotion.swing_time(dur, core.weapon.parry_window, core.opponent_data)
	_frame(core, States.put(core, DT.OpponentState.TELL, atk, 1.0 - swing / dur - 0.02, DT.Distance.ENGAGE))
	var base := opp.scale.x
	var labels := _label_points(opp)
	var stage: String = item["stage"]
	var ratio := 1.0
	var ok := true
	var arm := 0.0
	var diff := 0.0
	if stage == "swing" or stage == "pre1":
		var p := 1.0 - swing / dur if stage == "swing" else 1.0 - DELTA / dur
		_frame(core, States.put(core, DT.OpponentState.TELL, atk, p, DT.Distance.ENGAGE))
		ratio = opp.scale.x / base
		diff = _label_diff(labels, _label_points(opp))
		ok = diff <= 0.01 and (absf(ratio - 1.0) <= 0.005 if stage == "swing" else ratio >= 1.03)
	else:
		_frame(core, States.put(core, DT.OpponentState.TELL, atk, 1.0, DT.Distance.ENGAGE))
		var end := core.brain.state_end
		opp.on_event({"type": DuelRecord.STRIKE, "result": item["result"], "next_strike": -1.0, "braced": false, "closed": false, "attack": atk})
		_frame(core, States.to_idle(core, end, end + STRIKE_TICKS[stage] * DELTA))
		ratio = opp.scale.x / base
		arm = (opp.get_node(^"Torso/Arm") as Node2D).rotation_degrees
		if stage == "post":
			ok = absf(ratio - 1.05) <= 0.003
		# 쳐내진 포즈가 더해지는 패리는 타격 포즈 그대로가 아니다.
		if stage != "p7" and item["result"] != DT.StrikeResult.PARRIED:
			ok = ok and absf(arm - atk.strike_pose.arm_deg) <= 0.1
	item["ok"] = ok
	item["line"] = "ratio=%.4f,arm=%.1f,label_diff=%.3f" % [ratio, arm, diff]


## 한 줄을 찍고 -Shots 폴더의 log.txt에도 덧붙인다(멈췄을 때 어디까지 갔는지 남도록).
func _emit(line: String) -> void:
	print(line)
	if _shots_dir == "":
		return
	var path := _shots_dir.path_join("log.txt")
	var file := FileAccess.open(path, FileAccess.READ_WRITE) if FileAccess.file_exists(path) else FileAccess.open(path, FileAccess.WRITE)
	if file != null:
		file.seek_end()
		file.store_line(line)
		file.close()


# ================================================================ F: 얹는 것(계획 H03 작업 4-바)

## 가장 어두운 무대의 이름(그림 평균 밝기). 못 읽으면 안뜰이다.
func _darkest_stage() -> String:
	var best := "court"
	var best_lum := INF
	for stage_name in ["alley", "court", "piazza", "dock"]:
		var lum := _stage_luma("res://data/stages/%s.tres" % stage_name)
		if lum >= 0.0 and lum < best_lum:
			best_lum = lum
			best = stage_name
	return best


func _stage_luma(path: String) -> float:
	var stage := load(path) as StageData
	if stage == null or stage.texture == null:
		return -1.0
	var image := stage.texture.get_image()
	if image == null or image.is_empty():
		return -1.0
	image.resize(16, 9)
	var sum := 0.0
	for y in 9:
		for x in 16:
			sum += image.get_pixel(x, y).get_luminance()
	return sum / 144.0


## 결투 씬을 물리 없이 세우고 칼을 막기 자리에 놓는다. 불꽃·비네트는 FeelFx의 함수를 직접 불러 고정 시계로 세운다.
func _fx_base(stage_name: String) -> DuelCore:
	var core := _make_body_node("opponent_01")
	var stage := load("res://data/stages/%s.tres" % stage_name) as StageData
	if stage != null:
		(_node.get("_stage") as TextureRect).texture = stage.texture
	core.set_aim(1, 1)
	core.set_guard(true)
	for i in 20:
		_node.call("_update_views", DELTA)
	return core


func _overlap(a: Rect2, b: Rect2) -> float:
	var inter := a.intersection(b)
	return maxf(inter.size.x, 0.0) * maxf(inter.size.y, 0.0) if a.intersects(b) else 0.0


func _lines_box(fx: FeelFx) -> Rect2:
	var box := Rect2()
	var first := true
	for line in fx.live_lines():
		for key in ["from", "to"]:
			if first:
				box = Rect2(line[key], Vector2.ZERO)
				first = false
			else:
				box = box.expand(line[key])
	return box


## 번호 고리(now·next)의 화면 상자들. 패턴이 없으면 빈 배열이다.
func _ring_boxes(core: DuelCore, opp: OpponentView) -> Array[Rect2]:
	var boxes: Array[Rect2] = []
	for mark in OpponentView.pattern_marks(core.brain, core.time):
		if mark["role"] == &"now" or mark["role"] == &"next":
			var centre: Vector2 = opp.to_global(mark["pos"])
			var radius := OpponentView.MARK_RADIUS * opp.scale.x
			boxes.append(Rect2(centre - Vector2(radius, radius), Vector2(radius, radius) * 2.0))
	return boxes


func _pose_fx(item: Dictionary) -> void:
	var fx_kind: String = item["fx"]
	if fx_kind == "touch" or fx_kind == "kink" or fx_kind == "trail":
		_pose_fx_attack(item)
		return
	var core := _fx_base(item.get("stage", "alley"))
	var fx := _node.get("_fx") as FeelFx
	var sword := _node.get("_sword_view") as PlayerSwordView
	var opp := _node.get("_opponent_view") as OpponentView
	var hud := _node.get("_hud") as DuelHud
	var atk := AttackData.new()
	var strike := {"type": DuelRecord.STRIKE, "result": DT.StrikeResult.PARRIED, "next_strike": -1.0, "braced": false, "closed": false, "attack": atk}
	var ok := false
	var line := ""
	match fx_kind:
		"vignette":
			fx.vignette(item["side"], item["strong"])
			fx.update_view(0.0)
			fx.update_view(0.03)
			var edge := fx.edge_alpha(item["side"])
			var other := fx.edge_alpha(FeelFx.SIDE_RIGHT if item["side"] == FeelFx.SIDE_LEFT else FeelFx.SIDE_LEFT)
			var band := Rect2(0.0, 0.0, FeelFx.VIGNETTE_WIDTH, SCREEN.y) if item["side"] == FeelFx.SIDE_LEFT else Rect2(SCREEN.x - FeelFx.VIGNETTE_WIDTH, 0.0, FeelFx.VIGNETTE_WIDTH, SCREEN.y)
			var hud_overlap := 0.0
			for child in (hud.get("_back_root") as Control).get_children():
				if child is Panel:
					hud_overlap += _overlap((child as Panel).get_global_rect(), band)
			var luma := _stage_luma("res://data/stages/%s.tres" % item["stage"])
			# 밝기 차: 띠의 평균 밝기에서 비네트의 고동(밝기 0.17)으로 edge만큼 섞은 값을 뺀 것.
			var contrast := maxf(luma, 0.0) * edge
			ok = edge > other and other > 0.0
			line = "edge=%.3f,other=%.3f,hud_overlap=%.0f,stage_luma=%.3f,darkening=%.3f" % [edge, other, hud_overlap, luma, contrast]
		"parry", "block":
			if fx_kind == "block":
				strike["result"] = DT.StrikeResult.BLOCKED
			fx.on_event(strike, sword)
			fx.update_view(0.0)
			fx.update_view(0.03)
			var counts := _line_counts(fx)
			ok = counts == ({&"burst": 8} if fx_kind == "parry" else {&"tick": 4})
			line = "lines=%s,box=%s,layer=%d" % [str(counts), str(_lines_box(fx).size), fx.z_index]
		"ring":
			var root: AttackData = null
			for candidate in core.opponent_data.attacks:
				if not candidate.chain.is_empty() and not candidate.sweep:
					root = candidate
			if root == null:
				item["ok"] = false
				item["line"] = "no pattern root"
				return
			var shown := States.put(core, DT.OpponentState.TELL, root, 0.9, DT.Distance.ENGAGE)
			core.brain.pattern_root = root
			core.brain.step_index = 0
			_frame(core, shown)
			fx.on_event(strike, sword)
			fx.update_view(0.0)
			fx.update_view(0.03)
			var boxes := _ring_boxes(core, opp)
			var overlap := 0.0
			var spark_box := _lines_box(fx)
			for ring_box in boxes:
				overlap += _overlap(spark_box, ring_box)
			ok = not boxes.is_empty() and _line_counts(fx) == {&"burst": 8}
			line = "rings=%d,spark_ring_overlap=%.0f,box=%s" % [boxes.size(), overlap, str(spark_box.size)]
		"posture":
			hud.on_event({"type": DuelRecord.ATTACK, "result": DT.AttackResult.GRAZE, "opponent_posture": 1, "cells": 2, "t": core.time, "part": DT.Part.TORSO,
					"direction": 1, "height": 1, "distance": 1, "rash": false, "dodged": false, "lunge": false, "posture_gain": 0, "pressed_distance": 1, "opponent_state": 0})
			hud.on_event({"type": DuelRecord.STRIKE, "result": DT.StrikeResult.GRAZE, "posture_loss": 1, "player_posture": 2, "situation": DT.Situation.UNGUARDED, "t": core.time})
			_node.call("_update_views", 0.0)
			var theirs: DuelHud.PostureCells = hud.get("_opponent_cells")
			var mine: DuelHud.PostureCells = hud.get("_player_cells")
			ok = theirs.flash_k >= 0.0 and mine.flash_k >= 0.0
			line = "theirs=[%d,%d) k=%.2f,mine=[%d,%d) k=%.2f" % [theirs.flash_from, theirs.flash_to, theirs.flash_k, mine.flash_from, mine.flash_to, mine.flash_k]
	item["ok"] = ok
	item["line"] = line


func _line_counts(fx: FeelFx) -> Dictionary:
	var counts := {}
	for line in fx.live_lines():
		counts[line["kind"]] = int(counts.get(line["kind"], 0)) + 1
	return counts


## 내 공격이 닿거나 막힌 순간의 표시와 잔상: 판정 직전까지 advance로 걷고 마지막 한 걸음만 엔진의 걸음으로 건다.
func _pose_fx_attack(item: Dictionary) -> void:
	var recovering: bool = item["fx"] != "kink"
	var opponent := Plain.of(load(OPPONENT_PATH) as OpponentData)
	_node = (load(DUEL_PATH) as PackedScene).instantiate()
	_node.set("practice_opponent", opponent)
	_node.set("mouse_aim_enabled", false)
	_node.set("rng_seed", 1)
	add_child(_node)
	_node.set_process(false)
	_node.set_physics_process(false)
	var core: DuelCore = _node.get("core")
	var atk: AttackData = core.opponent_data.attacks[0] if recovering else null
	States.put(core, DT.OpponentState.RECOVERY if recovering else DT.OpponentState.IDLE, atk, 0.0, DT.Distance.ENGAGE)
	if recovering:
		core.brain.state_end = core.time + 5.0
	core.set("_approach_at", INF)
	(_node.get("_opponent_view") as OpponentView).setup(core.opponent_data, core.weapon, core.opponent_has_hat)
	(_node.get("_sword_view") as PlayerSwordView).setup()
	_node.set("_display_time", core.time)
	_node.call("_update_views", 0.0)
	core.set_aim(item["dir"], 1)
	core.press_attack()
	_node.call("_update_views", 0.0)
	var windup := core.player_state_end - core.player_state_start
	var before := core.record.of_type(DuelRecord.ATTACK).size()
	for i in int(ceil(windup / DELTA)) + 4:
		var last := core.player_state_end - core.time <= DELTA + 0.0001
		_node.set("_engine_tick", last)
		_node.call("advance", DELTA)
		_node.set("_engine_tick", false)
		_node.call("_update_views", DELTA)
		if core.record.of_type(DuelRecord.ATTACK).size() > before:
			break
	var fx := _node.get("_fx") as FeelFx
	fx.update_view(0.02)
	var counts := _line_counts(fx)
	var want: Dictionary = item["want"]
	var half_ok := true
	for line in fx.live_lines():
		var side := ((line["to"] as Vector2) - fx.contact).dot(fx.path_dir)
		half_ok = half_ok and (side > 0.0 if line["kind"] == &"fan" else side < 0.0)
	var ok := half_ok and (fx.live_trails() >= 1 if item["fx"] == "trail" else counts == want)
	item["ok"] = ok
	item["line"] = "lines=%s,trails=%d,half_planes=%s" % [str(counts), fx.live_trails(), half_ok]


# ================================================================ G: 칼끝과 휘두름(계획 R02c 7-2)

func _g_all(opp: OpponentData) -> Array[AttackData]:
	var out: Array[AttackData] = []
	out.append_array(opp.attacks)
	for habit in opp.habits:
		if habit.response != null:
			out.append(habit.response)
	for tier in opp.tiers:
		out.append_array(tier.attacks)
	return out


## 뿌리 공격 가운데 갈래로 처음 만나는 단발 하나.
func _g_find(opp: OpponentData, which: String) -> AttackData:
	for a in _g_all(opp):
		if a.feint or a.dive or a.sweep or not a.chain.is_empty() or a.tell_pose == null or a.strike_pose == null:
			continue
		var kind := SwingMotion.kind_of(a)
		match which:
			"thrust":
				if kind == SwingMotion.THRUST:
					return a
			"cut-left":
				if kind == SwingMotion.CUT and a.direction == DT.Direction.LEFT:
					return a
			"cut-right":
				if kind == SwingMotion.CUT and a.direction == DT.Direction.RIGHT:
					return a
			"big":
				if kind == SwingMotion.BIG:
					return a
	return null


func _g_heights(root: AttackData, first_height: int) -> Array[int]:
	var out: Array[int] = []
	for i in 1 + root.chain.size():
		var a: AttackData = root if i == 0 else (root.chain[i - 1] as AttackData)
		out.append(a.heights[0] if not a.heights.is_empty() else -1)
	if first_height >= 0:
		out[0] = first_height
	return out


## 찍을 걸음 하나: {atk, root, step, heights, lead, sweep_step, next}. 못 찾으면 atk가 null이다.
func _g_setup(item: Dictionary, opp: OpponentData) -> Dictionary:
	var s := {"atk": null, "root": null, "step": 0, "heights": [] as Array[int], "lead": 0.0, "sweep_step": false, "next": null, "borrowed": false}
	var which: String = item["which"]
	var first_height: int = item.get("height", -1)
	match which:
		"thrust", "cut-left", "cut-right", "big":
			var atk := _g_find(opp, which)
			if atk == null:
				# 기본 검술에 그 갈래가 없는 상대(세라피나의 베기)는 바르톨로의 공격을 빌려 그 상대의 팔 그림으로 휘두른다.
				atk = _g_find(load(OPPONENT_PATH) as OpponentData, which)
				s["borrowed"] = atk != null
			s["atk"] = atk
			if atk != null and first_height >= 0:
				s["root"] = atk
				s["heights"] = [first_height] as Array[int]
		"stack":
			for a in _g_all(opp):
				if a.signature and not a.chain.is_empty():
					# 고리와 칸 테두리가 한 타격만 보이게 걸음을 뗀 사본으로 세운다.
					var one := a.duplicate() as AttackData
					var none: Array[Resource] = []
					one.chain = none
					s["atk"] = one
					s["root"] = one
					s["heights"] = [first_height] as Array[int]
					break
		"chain", "sweep":
			for a in _g_all(opp):
				if a.chain.is_empty() or a.feint or a.sweep != (which == "sweep"):
					continue
				s["root"] = a
				s["atk"] = a.chain[0]
				s["step"] = 1
				s["heights"] = _g_heights(a, -1)
				s["lead"] = (a.chain[0] as AttackData).tell_time
				s["sweep_step"] = which == "sweep"
				s["next"] = a.chain[1] if a.chain.size() > 1 else null
				break
		"dive":
			for a in _g_all(opp):
				if a.dive:
					s["atk"] = a
					break
		"feint":
			for a in _g_all(opp):
				if a.feint:
					s["atk"] = a
					s["root"] = a
					s["heights"] = _g_heights(a, -1)
					s["next"] = a.chain[0] if not a.chain.is_empty() else null
					break
	return s


func _g_apply_swing(opp: OpponentView, pull: float) -> void:
	if _swing_off:
		opp.swing = null
	elif pull >= 0.0 and opp.swing != null:
		var data := opp.swing.duplicate() as SwingMotionData
		data.trail_cell_pull = pull
		for kind in [SwingMotion.THRUST, SwingMotion.CUT, SwingMotion.BIG]:
			var st := (data.get(String(kind)) as SwingStyle).duplicate() as SwingStyle
			st.trail_cell_pull = -1.0
			data.set(String(kind), st)
		opp.swing = data


func _g_pattern(core: DuelCore, s: Dictionary, step: int) -> void:
	var b := core.brain
	b.pattern_root = s["root"]
	b.step_index = step
	b.strike_heights = s["heights"]
	b.first_strike_time = b.state_end - float(s["lead"])


func _g_put(core: DuelCore, s: Dictionary, p: float) -> float:
	var t := States.put(core, DT.OpponentState.TELL, s["atk"], p, DT.Distance.ENGAGE)
	_g_pattern(core, s, s["step"])
	_frame(core, t)
	return t


## 타격 뒤 곧바로 다음 걸음의 예비 동작이 이어진다(걸음이 남은 패턴).
func _g_to_next(core: DuelCore, s: Dictionary, end: float, now: float) -> void:
	var nxt := s["next"] as AttackData
	var b := core.brain
	b.state = DT.OpponentState.TELL
	b.current_attack = nxt
	b.tell_duration = nxt.tell_time
	b.state_start = end
	b.state_end = end + nxt.tell_time
	_g_pattern(core, s, int(s["step"]) + 1)
	core.time = now


func _g_cell_of(opp: OpponentView, core: DuelCore, atk: AttackData) -> Vector2:
	return opp.global_position + opp.call("_now_mark_position", atk, core.brain)


func _g_row_of(opp: OpponentView, y: float) -> int:
	var off := y - opp.global_position.y
	var row := 0
	for i in range(1, OpponentView.RING_ROW_Y.size()):
		if off >= (OpponentView.RING_ROW_Y[i - 1] + OpponentView.RING_ROW_Y[i]) * 0.5:
			row = i
	return row


## 화면의 칼 각이 움직인 합(T222와 같은 셈).
func _g_wrist(opp_data: OpponentData, atk: AttackData, style: SwingStyle, td: float, parry: float, he: float) -> float:
	var prev := OpponentMotion.tell_pose(atk, opp_data.idle_pose, he, td, parry, opp_data, style)
	var sum := 0.0
	for i in range(1, 65):
		var p := he + float(i) / 64.0 * (1.0 - he)
		var cur := OpponentMotion.tell_pose(atk, opp_data.idle_pose, p, td, parry, opp_data, style)
		sum += absf(wrapf(cur.sword_deg - prev.sword_deg, -180.0, 180.0))
		prev = cur
	return sum


## 그림 바꿈 앞뒤의 칼끝 차(T223과 같은 셈, 화면 px). 새 곡선은 바꿈 자리, 옛 곡선은 타격 순간이다.
func _g_gap(art: OpponentArt, opp_data: OpponentData, atk: AttackData, style: SwingStyle, td: float, parry: float, he: float, scale_x: float) -> float:
	var du := (1.0 / 240.0) / maxf(OpponentMotion.swing_time(td, parry, opp_data), 0.001)
	var u_at := 1.0 if style == null else minf(style.art_switch_at, 1.0)
	var p0 := he + (u_at - du) * (1.0 - he)
	var p1 := he + (u_at + du) * (1.0 - he)
	var key0 := OpponentArmArt.art_of(atk.tell_pose)
	var key1 := OpponentArmArt.art_of(atk.strike_pose)
	if style != null:
		key0 = SwingMotion.art_at(atk, style, p0, he)
		key1 = SwingMotion.art_at(atk, style, p1, he)
	var a := OpponentMotion.tell_pose(atk, opp_data.idle_pose, p0, td, parry, opp_data, style)
	var b := OpponentMotion.tell_pose(atk, opp_data.idle_pose, minf(p1, 1.0), td, parry, opp_data, style)
	return SwingMotion.tip_local(art, a, key0, art.shoulder, 0.0).distance_to(SwingMotion.tip_local(art, b, key1, art.shoulder, 0.0)) * scale_x


func _g_mark(img: Image, centre: Vector2, radius: float) -> void:
	var k := float(img.get_width()) / SCREEN.x
	for i in 180:
		for w: float in [-1.0, 0.0, 1.0]:
			var at := (centre + Vector2.from_angle(TAU * i / 180.0) * (radius + w)) * k
			if at.x >= 0.0 and at.y >= 0.0 and at.x < img.get_width() and at.y < img.get_height():
				img.set_pixelv(Vector2i(at), G_RING)


## 한 칸의 그림: 창이 있을 때만 찍는다. 띠는 상대 주위를 잘라 절반으로, 높이 띠(full)는 화면 전체를 절반으로 줄인다.
func _g_capture(item: Dictionary, cell: Vector2, opp: OpponentView) -> Image:
	if _shots_dir == "":
		return null
	await get_tree().process_frame
	await RenderingServer.frame_post_draw
	RenderingServer.force_draw(false)
	var shot := get_viewport().get_texture().get_image()
	if shot == null or shot.is_empty():
		return null
	shot.convert(Image.FORMAT_RGBA8)
	_g_mark(shot, cell, OpponentView.MARK_RADIUS)
	if item.get("full", false):
		shot.resize(int(SCREEN.x / 2.0), int(SCREEN.y / 2.0), Image.INTERPOLATE_LANCZOS)
		return shot
	var k := float(shot.get_width()) / SCREEN.x
	var centre := (opp.global_position + Vector2(0, -110)) * k
	var half := int(G_CROP * k * 0.5)
	var want := Rect2i(int(centre.x) - half, int(centre.y) - half, half * 2, half * 2)
	var src := want.intersection(Rect2i(0, 0, shot.get_width(), shot.get_height()))
	var canvas := Image.create(half * 2, half * 2, false, Image.FORMAT_RGBA8)
	canvas.fill(Color(0.1, 0.1, 0.1))
	canvas.blit_rect(shot, src, src.position - want.position)
	canvas.resize(G_CELL, G_CELL, Image.INTERPOLATE_LANCZOS)
	return canvas


func _g_compose(cells: Array[Image], full: bool) -> Image:
	for c in cells:
		if c == null:
			return null
	var cw := 640 if full else G_CELL
	var ch := 360 if full else G_CELL
	var cols := 4 if full else cells.size()
	var rows := 2 if full else 1
	var out := Image.create(cw * cols, ch * rows, false, Image.FORMAT_RGBA8)
	out.fill(Color.BLACK)
	for i in cells.size():
		out.blit_rect(cells[i], Rect2i(0, 0, cw, ch), Vector2i((i % cols) * cw, (i / cols) * ch))
	return out


func _run_strip(item: Dictionary) -> void:
	var core := _make_body_node(item["stem"])
	var opp := _node.get("_opponent_view") as OpponentView
	_g_apply_swing(opp, item["pull"])
	var data := core.opponent_data
	var s := _g_setup(item, data)
	var atk: AttackData = s["atk"]
	if atk == null:
		item["ok"] = false
		item["line"] = "NO ATTACK for %s" % item["which"]
		item["done"] = true
		return
	var parry := core.weapon.parry_window
	var td := atk.tell_time
	var sweep_step: bool = s["sweep_step"]
	var he := 0.0 if sweep_step else OpponentMotion.hold_end(td, parry, data)
	var style := opp.style_of(atk, data)
	var length := 0.0
	var samples: Array[Vector2] = []
	for i in 21:
		_g_put(core, s, he + float(i) / 20.0 * (1.0 - he))
		var at := opp.sword_tip_global()
		if i > 0:
			length += at.distance_to(samples[i - 1])
		samples.append(at)
	var cells: Array[Image] = []
	var tips: Array[Vector2] = []
	var cell := Vector2.ZERO
	for u in G_PHASES:
		_g_put(core, s, he + u * (1.0 - he))
		cell = _g_cell_of(opp, core, atk)
		tips.append(opp.sword_tip_global())
		cells.append(await _g_capture(item, cell, opp))
	var end := core.brain.state_end
	var scale_x := opp.scale.x
	if not atk.feint:
		opp.on_event({"type": DuelRecord.STRIKE, "result": DT.StrikeResult.BLOCKED, "next_strike": -1.0, "braced": false, "closed": false, "attack": atk})
	var head := Vector2.INF
	var frozen := 0
	for tick in range(1, 9):
		var now := end + tick * DELTA
		if s["next"] != null:
			_g_to_next(core, s, end, now)
		else:
			States.to_idle(core, end, now)
		_node.set("_display_time", now)
		_node.call("_update_views", DELTA)
		if tick == 1:
			var frozen_list := opp.trail_frozen()
			frozen = frozen_list.size()
			if frozen > 0:
				var pts: PackedVector2Array = frozen_list[frozen_list.size() - 1]["pts"]
				head = opp.to_global(pts[pts.size() - 1])
		if G_POST.has(tick):
			tips.append(opp.sword_tip_global())
			cells.append(await _g_capture(item, cell, opp))
	var onscreen := true
	for at in tips:
		onscreen = onscreen and Rect2(-100.0, -100.0, SCREEN.x + 200.0, SCREEN.y + 200.0).has_point(at)
	var tiplen := length
	var pull_v := 0.0
	if opp.swing != null:
		pull_v = opp.swing.trail_cell_pull if style == null or style.trail_cell_pull < 0.0 else style.trail_cell_pull
	length = 0.0
	for i in range(1, 21):
		var sa := samples[i - 1] + (cell - samples[20]) * pull_v * float(i - 1) / 20.0
		var sb := samples[i] + (cell - samples[20]) * pull_v * float(i) / 20.0
		length += sa.distance_to(sb)
	var is_line: bool = opp.swing != null and style != null and style.trail_line and not sweep_step
	if is_line:
		length = maxf(samples[0].distance_to(cell), opp.swing.trail_line_min)
	var dist := tips[3].distance_to(cell)
	var head_dist := head.distance_to(cell) if frozen > 0 else -1.0
	var ok := onscreen and length > 0.0 and frozen > 0 and is_finite(dist)
	if item.has("height"):
		var tip_row := _g_row_of(opp, tips[3].y)
		var head_row := _g_row_of(opp, head.y) if frozen > 0 else -1
		item["line"] = "k=%.1f,scale=%.2f,dist=%.1f,tip_row=%d,hit_row=%d,same=%s,head_dist=%.1f,len=%.0f,head_row=%d,head_same=%s" % [item["pull"], scale_x, dist, tip_row, item["height"],
				str(tip_row == item["height"]), head_dist, length, head_row, str(head_row == item["height"])]
	else:
		var gap := _g_gap(data.art, data, atk, style, td, parry, he, scale_x) if not sweep_step else -1.0
		var wrist := _g_wrist(data, atk, style, td, parry, he) if not sweep_step else -1.0
		item["line"] = "swing=%s,pull=%.1f,scale=%.2f,gap=%.1f,jump=%.1f,len=%.0f,tiplen=%.0f,dist=%.1f,wrist=%.1f,head_dist=%.1f" % ["off" if _swing_off else "on", maxf(item["pull"], 0.0),
				scale_x, gap, tips[3].distance_to(tips[4]), length, tiplen, dist, wrist, head_dist]
	if s["borrowed"]:
		item["line"] = str(item["line"]) + ",borrowed=opponent_01"
	item["ok"] = ok
	var image := _g_compose(cells, item.get("full", false))
	if image != null:
		item["image"] = image
	item["done"] = true


func _g_last_layer(art: OpponentArt, key: StringName) -> ArmLayer:
	for arm_art in art.arm_arts:
		if arm_art.key == key:
			for i in range(arm_art.layers.size() - 1, -1, -1):
				if arm_art.layers[i].part < 0:
					return arm_art.layers[i]
	return null


func _g_dot(img: Image, centre: Vector2, radius: int, color: Color) -> void:
	for dy in range(-radius, radius + 1):
		for dx in range(-radius, radius + 1):
			var x := int(centre.x) + dx
			var y := int(centre.y) + dy
			if dx * dx + dy * dy <= radius * radius and x >= 0 and y >= 0 and x < img.get_width() and y < img.get_height():
				img.set_pixel(x, y, color)


## G0: 칼 그림과 따로 그린 팔 셋을 한 장에 놓고 칼끝(빨강)과 쥔 점(파랑)에 점을 찍는다. 창도 씬도 쓰지 않는다.
func _pose_g0(item: Dictionary) -> void:
	_node = Node.new()
	var opp := load("res://data/opponents/%s.tres" % item["stem"]) as OpponentData
	var parts: Array = [["sword", opp.art.sword]]
	for key: StringName in [&"armUp", &"armThrust", &"armAim"]:
		parts.append([String(key), _g_last_layer(opp.art, key)])
	var slot := Vector2i(430, 340)
	var sheet := Image.create(slot.x * parts.size(), slot.y, false, Image.FORMAT_RGBA8)
	sheet.fill(Color(0.18, 0.17, 0.16))
	var ok := true
	var alphas: Array[String] = []
	var reaches: Array[String] = []
	for i in parts.size():
		var pa: PartArt = parts[i][1]
		var img: Image = null
		if pa != null and pa.texture != null:
			img = Image.load_from_file(ProjectSettings.globalize_path(pa.texture.resource_path))
		if img == null:
			ok = false
			alphas.append("none")
			reaches.append("none")
			continue
		img.convert(Image.FORMAT_RGBA8)
		var alpha := img.get_pixelv(Vector2i(pa.tip)).a if Rect2i(Vector2i.ZERO, img.get_size()).has_point(Vector2i(pa.tip)) else 0.0
		ok = ok and alpha >= 0.5
		alphas.append("%.2f" % alpha)
		reaches.append("%.0f" % pa.tip.distance_to(pa.joint))
		var f := minf(float(slot.y - 10) / img.get_height(), float(slot.x - 10) / img.get_width())
		var scaled := img.duplicate() as Image
		scaled.resize(maxi(int(img.get_width() * f), 1), maxi(int(img.get_height() * f), 1), Image.INTERPOLATE_LANCZOS)
		var at := Vector2i(i * slot.x + 5, 5)
		sheet.blend_rect(scaled, Rect2i(Vector2i.ZERO, scaled.get_size()), at)
		_g_dot(sheet, Vector2(at) + pa.joint * f, 4, Color(0.2, 0.4, 1.0))
		_g_dot(sheet, Vector2(at) + pa.tip * f, 6, Color(1.0, 0.1, 0.1))
	item["ok"] = ok
	item["line"] = "alpha=%s,reach=%s" % ["/".join(alphas), "/".join(reaches)]
	item["image"] = sheet
	item["done"] = true


# ================================================================ H: 무장 해제의 표지(계획 R04)

const H_NOTE := "손이 풀렸다"
const H_HINT := "받아넘겼다 — 칼 든 손"


## 바르톨로의 실제 그림 + 칼 쪽 베기 하나만 하는 상대(판마다 같은 길로 걷게 한다).
func _h_opponent() -> OpponentData:
	var opponent := Plain.of(load(OPPONENT_PATH) as OpponentData)
	var pick: Array[AttackData] = []
	for atk in opponent.attacks:
		if atk.direction != DT.Direction.CENTER and not atk.is_big and pick.is_empty():
			pick.append(atk)
	opponent.attacks = pick
	var none: Array[HabitData] = []
	opponent.habits = none
	return opponent


func _h_guard(_atk: AttackData, _index: int) -> StringName:
	return &"parry"


func _h_counter(ev: Dictionary, side: int) -> Variant:
	return [side, DT.Height.HIGH] if float(ev["recovery"]) > 0.0 else null


## 결투 씬을 조건 하나가 달린 의뢰로 세우고 [코어, 봇]을 돌려준다. 패리하고 0.25초 뒤 칼 든 손을 치는 봇이다.
func _h_spawn(condition: CommissionCondition) -> Array:
	var opponent := _h_opponent()
	var commission := Commission.new()
	commission.client_name = "H"
	commission.opponent = opponent
	var conditions: Array[CommissionCondition] = [condition]
	commission.conditions = conditions
	_node = (load(DUEL_PATH) as PackedScene).instantiate()
	_node.set("commission", commission)
	_node.set("mouse_aim_enabled", false)
	_node.set("rng_seed", 1)
	add_child(_node)
	_node.set_process(false)
	_node.set_physics_process(false)
	var core: DuelCore = _node.get("core")
	var cfg := {"guard_fn": _h_guard, "counter_fn": _h_counter.bind(opponent.sword_side), "counter_delay": 0.25, "want_distance": DT.Distance.ENGAGE}
	return [core, Bot.new(core, cfg)]


func _h_disarm(needed := 2) -> DisarmCondition:
	var cond := DisarmCondition.new()
	cond.disarms_needed = needed
	cond.partial_scores = PackedInt32Array([0, 30])
	return cond


func _h_hand_graze(core: DuelCore) -> bool:
	for ev in core.record.events:
		if ev["type"] == DuelRecord.ATTACK and int(ev.get("part", -1)) == DT.Part.SWORD_HAND and ev["result"] == DT.AttackResult.GRAZE:
			return true
	return false


## until: "strike"(첫 타격) · "graze"(첫 손 스침) · "ended". advance → 봇 순이다(실제 시간에 기대지 않는다).
func _h_walk(core: DuelCore, bot: Bot, until: String) -> bool:
	for i in 6000:
		_node.call("advance", DELTA)
		var seen := false
		match until:
			"strike":
				seen = not core.record.of_type(DuelRecord.STRIKE).is_empty()
			"graze":
				seen = _h_hand_graze(core)
			"ended":
				seen = core.ended
		if seen:
			return true
		if core.ended:
			return false
		bot.update()
	return false


func _h_settle(frames: int) -> void:
	for i in frames:
		_node.call("_update_views", DELTA)


func _pose_h(item: Dictionary) -> void:
	item["ok"] = false
	match String(item["which"]):
		"hint":
			_pose_h_hint(item)
		"loosen":
			_pose_h_loosen(item)
		"flight25":
			_pose_h_flight(item, 15)
		"flight60":
			_pose_h_flight(item, 36)


## H1: 기회인 틈의 귀띔. 첫 피 조건의 같은 틈(귀띔 없음)과 읽기 층(상태 글자 · 몸의 자리)의 자리 차를 재고, 귀띔이 상태 글자를 덮지 않는지 본다.
func _pose_h_hint(item: Dictionary) -> void:
	var base := _h_spawn(FirstBloodCondition.new())
	if not _h_walk(base[0], base[1], "strike"):
		item["line"] = "NO STRIKE (baseline)"
		return
	_h_settle(10)
	var base_view := _node.get("_opponent_view") as OpponentView
	var base_label: Vector2 = (base_view.get("_state_label") as Label).position
	var base_pos := base_view.position
	_node.free()
	_node = null
	var live := _h_spawn(_h_disarm())
	if not _h_walk(live[0], live[1], "strike"):
		item["line"] = "NO STRIKE"
		return
	_h_settle(10)
	var view := _node.get("_opponent_view") as OpponentView
	var hint := view.get("_state_hint") as Label
	var label := view.get("_state_label") as Label
	var label_diff := label.position.distance_to(base_label)
	var view_diff := view.position.distance_to(base_pos)
	# 상태 글자의 노드는 가운데 맞춤이라 화면 폭만큼 넓다 — 글이 놓인 상자끼리 잰다(state_hint_tests의 꼴).
	var lt := label.get_global_transform()
	var label_center := lt.origin.x + label.size.x * lt.get_scale().x * 0.5
	var label_min := label.get_minimum_size()
	var label_box := Rect2(label_center - label_min.x * 0.5, lt.origin.y, label_min.x, label_min.y)
	var hint_box := Rect2(hint.get_global_transform().origin, hint.get_minimum_size())
	var overlap := _overlap(hint_box, label_box) if hint.visible else 0.0
	item["ok"] = hint.visible and hint.text == H_HINT and label_diff <= 1.0 and view_diff <= 1.0 and overlap <= 0.0
	item["line"] = "hint=%s,visible=%d,label_diff=%.2f,view_diff=%.2f,overlap=%.0f" % [hint.text, int(hint.visible), label_diff, view_diff, overlap]


## H2: 첫 무장 해제(둘 가운데 하나). 받아넘김 자리의 글 · 게이지의 글 · 칼이 아직 손에 있음.
func _pose_h_loosen(item: Dictionary) -> void:
	var live := _h_spawn(_h_disarm())
	var core: DuelCore = live[0]
	if not _h_walk(core, live[1], "graze"):
		item["line"] = "NO HAND GRAZE"
		return
	_h_settle(3)
	var view := _node.get("_opponent_view") as OpponentView
	var note := String(view.get("_deflect_text"))
	var meter := String((core.conditions[0] as DisarmCondition).live_meter(core.record).get("text", ""))
	var sword := view.get("_sword") as Node2D
	item["ok"] = note == H_NOTE and float(view.get("_deflect_until")) > float(view.get("_clock")) and meter == "칼 쳐냄 1/2" \
			and sword.visible and not view.is_disarmed() and not core.ended
	item["line"] = "note=%s,meter=%s,sword=%d,disarmed=%d" % [note, meter, int(sword.visible), int(view.is_disarmed())]


## H3 · H4: 둘째 무장 해제로 끝난 뒤 frames장(0.25초 · 0.6초). 팔 그림 묶음이 다 숨고 칼 노드가 숨고, 임시 그림이 칼 쪽 위로 날다 지워진다.
func _pose_h_flight(item: Dictionary, frames: int) -> void:
	var live := _h_spawn(_h_disarm())
	var core: DuelCore = live[0]
	if not _h_walk(core, live[1], "ended") or core.end_reason != DT.EndReason.CONDITION:
		item["line"] = "NOT ENDED BY CONDITION (reason %d)" % core.end_reason
		return
	_h_settle(frames)
	var view := _node.get("_opponent_view") as OpponentView
	var groups := view.get("_arm_groups") as Dictionary
	var shown := 0
	for key in groups:
		if (groups[key] as Node2D).visible:
			shown += 1
	var sword := view.get("_sword") as Node2D
	var fly := view.flying_sword()
	var has_fly := fly != null and is_instance_valid(fly)
	var side := -1.0 if core.opponent_data.sword_side == DT.Direction.LEFT else 1.0
	var from: Vector2 = view.get("_fly_from")
	var dy := fly.position.y - from.y if has_fly else 0.0
	var dx := (fly.position.x - from.x) * side if has_fly else 0.0
	var alpha := fly.modulate.a if has_fly else 0.0
	var ok := not groups.is_empty() and shown == 0 and not sword.visible and view.is_disarmed()
	if frames == 15:
		ok = ok and has_fly and dy < -20.0 and dx > 0.0 and alpha > 0.0
	else:
		ok = ok and not has_fly
	item["ok"] = ok
	item["line"] = "groups=%d/%d,sword=%d,fly=%d,dy=%.1f,dx=%.1f,alpha=%.2f" % [shown, groups.size(), int(sword.visible), int(has_fly), dy, dx, alpha]


# ================================================================ I: 버릇의 반응 (계획 R05a 결정 1501)

const I_FLOOR_LEAN := 8.0
const I_FLOOR_ARM := 25.0
const I_FLOOR_TORSO := 12.0


## 새 트리거의 버릇 가운데 which(dive · shove)인 반응. 없으면 null.
func _find_reaction(opponent: OpponentData, which: String) -> AttackData:
	for habit: HabitData in opponent.habits:
		if habit == null or habit.response == null or habit.trigger == HabitData.Trigger.BLOCKED_STREAK:
			continue
		if (which == "dive" and habit.response.dive) or (which == "shove" and habit.response.shove):
			return habit.response
	return null


func _i_height(atk: AttackData) -> int:
	return atk.heights[0] if not atk.heights.is_empty() else -1


## 예비 동작의 한 장면(진행 p)을 세우고 몸의 수와 읽기 층의 자리 차(p=0과 견줌), 글을 잰다.
func _i_tell(core: DuelCore, opp: OpponentView, atk: AttackData, distance: int, p: float) -> Dictionary:
	core.brain.pattern_root = atk
	var heights: Array[int] = [_i_height(atk)]
	core.brain.strike_heights = heights
	_frame(core, States.put(core, DT.OpponentState.TELL, atk, 0.0, distance))
	var labels := _label_points(opp)
	_frame(core, States.put(core, DT.OpponentState.TELL, atk, p, distance))
	var texts := OpponentView.tell_texts(core, distance == DT.Distance.CLOSE)
	return {
		"lean": (opp.get_node(^"Torso") as Node2D).rotation_degrees, "arm": (opp.get_node(^"Torso/Arm") as Node2D).rotation_degrees,
		"torso": (opp.get_node(^"Torso") as Node2D).global_position, "diff": _label_diff(labels, _label_points(opp)),
		"title": texts[0], "hint": texts[1] if texts.size() > 1 else "",
	}


## 스친 부위 버릇의 반응(길이거나 뛰어들기). 없으면 null.
func _find_grazed_reaction(opponent: OpponentData, want_dive: bool) -> AttackData:
	for habit: HabitData in opponent.habits:
		if habit == null or habit.response == null or habit.trigger != HabitData.Trigger.GRAZED_PART:
			continue
		if habit.response.dive == want_dive:
			return habit.response
	return null


## 묶음 J(계획 R05b): 버릇 반응의 예비 동작 곁에 그 상대의 고유 검술 예비를 나란히 둔다. 읽기 층의 자리 차를 재고, 데이터가 아직 없으면 건너뛴다(실패 아님).
func _pose_j(item: Dictionary) -> void:
	var core := _make_body_node(item["stem"])
	var opp := _node.get("_opponent_view") as OpponentView
	var which: String = item["which"]
	var atk: AttackData = null
	var needs_hint := false
	match which:
		"grazed_chain":
			atk = _find_grazed_reaction(core.opponent_data, false)
			needs_hint = true
		"grazed_dive":
			atk = _find_grazed_reaction(core.opponent_data, true)
			needs_hint = true
		"own_dive":
			for candidate in core.opponent_data.attacks:
				if candidate.dive and candidate.signature:
					atk = candidate
					break
		"own_sweep_low":
			for candidate in core.opponent_data.attacks:
				if candidate.sweep:
					atk = candidate
					for variant in candidate.variants:
						var v := variant as AttackData
						if v != null and v.heights.size() == 1 and v.heights[0] == DT.Height.LOW:
							atk = v
							break
					break
	if atk == null:
		item["ok"] = true
		item["line"] = "SKIP (no such attack yet - the data is not in)"
		return
	var m := _i_tell(core, opp, atk, DT.Distance.ENGAGE, 0.5)
	item["ok"] = m["diff"] <= 0.01 and (not needs_hint or String(m["hint"]) != "")
	item["line"] = "name=%s,lean=%.1f,arm=%.1f,torso=%.1f/%.1f,label_diff=%.3f,hint=%s" % [m["title"], m["lean"], m["arm"], m["torso"].x, m["torso"].y, m["diff"], m["hint"]]


## 식히는 연속 막힘 버릇(reset_on_touched)의 반응. 없으면 null.
func _find_scold(opponent: OpponentData) -> AttackData:
	for habit: HabitData in opponent.habits:
		if habit != null and habit.response != null and habit.trigger == HabitData.Trigger.BLOCKED_STREAK and habit.reset_on_touched:
			return habit.response
	return null


func _has_feint(atk: AttackData) -> bool:
	if atk.feint:
		return true
	for step in atk.chain:
		if step != null and bool(step.get("feint")):
			return true
	return false


## 묶음 K(계획 R05c 결정 1966): 세 상대의 새 버릇 예비 동작 곁에 그 사람의 가방 · 고유 검술 예비를 나란히 둔다. 데이터가 아직 없으면 건너뛴다(실패 아님).
func _pose_k(item: Dictionary) -> void:
	var core := _make_body_node(item["stem"])
	var opp := _node.get("_opponent_view") as OpponentView
	var which: String = item["which"]
	var atk: AttackData = null
	var hint_word := ""
	match which:
		"scold":
			atk = _find_scold(core.opponent_data)
			hint_word = "꾸짖"
			# 쥔 막기로 예비를 맞는다 — 귀띔의 "다시 올려라"가 서야 한다.
			core.set_aim(DT.Direction.CENTER, DT.Height.MID)
			# 쥔 막기는 예비 시작보다 먼저 눌려 있어야 한다(would_brace_now): 시각을 처음으로 돌려 누르면 put이 다시 지금으로 옮긴다.
			var now_time := core.time
			core.time = 0.0
			core.set_guard(true)
			core.time = now_time
		"big":
			for candidate in core.opponent_data.attacks:
				if candidate.is_big and candidate.chain.is_empty():
					atk = candidate
					break
		"grazed_chain":
			atk = _find_grazed_reaction(core.opponent_data, false)
			hint_word = "건드렸다"
		"own_feint":
			for candidate in core.opponent_data.attacks:
				if candidate.signature and _has_feint(candidate):
					atk = candidate
					break
		"own_cover":
			for candidate in core.opponent_data.attacks:
				if candidate.signature and not candidate.cover_columns.is_empty():
					atk = candidate
					break
	if atk == null:
		item["ok"] = true
		item["line"] = "SKIP (no such attack yet - the data is not in)"
		return
	var m := _i_tell(core, opp, atk, DT.Distance.ENGAGE, 0.5)
	var hint_ok := hint_word == "" or String(m["hint"]).contains(hint_word)
	if which == "scold":
		hint_ok = hint_ok and String(m["hint"]).contains("다시 올려라")
	item["ok"] = m["diff"] <= 0.01 and hint_ok
	item["line"] = "name=%s,lean=%.1f,arm=%.1f,torso=%.1f/%.1f,label_diff=%.3f,hint=%s" % [m["title"], m["lean"], m["arm"], m["torso"].x, m["torso"].y, m["diff"], m["hint"]]


# ================================================================ M: 맞은 순간의 그림 (계획 G06 결정 7382)

const M_FIST_LIMIT := 0.3
const M_KNOCKED := &"armKnocked"


func _m_head_texture(opp: OpponentView) -> Texture2D:
	return (opp.call("_art_of", DT.Part.HEAD) as Sprite2D).texture


func _m_shown(opp: OpponentView) -> Array:
	var shown: Array = []
	var groups: Dictionary = opp.get("_arm_groups")
	for key: StringName in groups:
		if (groups[key] as Node2D).visible:
			shown.append(key)
	shown.sort()
	return shown


## 쳐내진 팔의 주먹 층 가운데와 _hand 노드의 화면 거리, 화면 주먹 폭. 숨은 묶음도 변환은 그대로 잰다.
func _m_fist(opp: OpponentView, art: OpponentArt) -> Dictionary:
	var groups: Dictionary = opp.get("_arm_groups")
	var group := groups.get(M_KNOCKED) as Node2D
	for i in art.arm_knocked.layers.size():
		var layer: ArmLayer = art.arm_knocked.layers[i]
		if layer.part != DT.Part.SWORD_HAND:
			continue
		var sprite := group.get_child(i) as Sprite2D
		var size := sprite.texture.get_size()
		var centre := sprite.to_global(sprite.offset + size * 0.5)
		return {"d": centre.distance_to((opp.get_node(^"Torso/Arm/Hand") as Node2D).global_position), "w": size.x * sprite.get_global_transform().get_scale().x}
	return {"d": 0.0, "w": 1.0}


## 합성 팔(결정 8379): 주먹 층이 armUp의 것과 같고 팔 각도도 같으면 주먹 자리가 armUp 그림 그대로라 거리 자를 대지 않는다.
func _m_fist_shared(art: OpponentArt) -> bool:
	var up: ArmArt = null
	for a: ArmArt in art.arm_arts:
		if a.key == &"armUp":
			up = a
	if up == null or not is_equal_approx(up.rotation_deg, art.arm_knocked.rotation_deg):
		return false
	var own: ArmLayer = null
	var base: ArmLayer = null
	for l: ArmLayer in art.arm_knocked.layers:
		if l.part == DT.Part.SWORD_HAND:
			own = l
	for l: ArmLayer in up.layers:
		if l.part == DT.Part.SWORD_HAND:
			base = l
	if own == null or base == null:
		return false
	if own == base or (own.texture == base.texture and own.joint == base.joint and own.units_per_px == base.units_per_px):
		return true
	# 결정 8460: 뒤집거나 다시 그린 제 층도 캔버스 · units · joint.y가 같고 joint.x가 같거나 거울이면 같은 손목 자리
	if own.texture == null or base.texture == null:
		return false
	var w: float = base.texture.get_size().x
	return own.texture.get_size().is_equal_approx(base.texture.get_size()) and own.units_per_px.is_equal_approx(base.units_per_px) and is_equal_approx(own.joint.y, base.joint.y) and (is_equal_approx(own.joint.x, base.joint.x) or is_equal_approx(own.joint.x, w - base.joint.x))


## INFO(판정에 안 씀, 결정 8460): 쳐내진 팔 주먹 층의 불투명 화소 화면 AABB "x0,y0,x1,y1"(전역 좌표 = 1280x720 찍힌 장 화소, 회전 뒤). 못 재면 "na".
func _m_fist_box(opp: OpponentView, art: OpponentArt) -> String:
	var groups: Dictionary = opp.get("_arm_groups")
	var group := groups.get(M_KNOCKED) as Node2D
	if group == null:
		return "na"
	for i in art.arm_knocked.layers.size():
		var layer: ArmLayer = art.arm_knocked.layers[i]
		if layer.part != DT.Part.SWORD_HAND:
			continue
		var sprite := group.get_child(i) as Sprite2D
		if sprite == null or sprite.texture == null:
			return "na"
		var img := sprite.texture.get_image()
		if img == null:
			return "na"
		var rect := img.get_used_rect()
		if rect.size.x <= 0 or rect.size.y <= 0:
			return "na"
		var lo := Vector2(INF, INF)
		var hi := Vector2(-INF, -INF)
		for c: Vector2 in [Vector2(rect.position), Vector2(rect.end.x, rect.position.y), Vector2(rect.position.x, rect.end.y), Vector2(rect.end)]:
			var p := sprite.to_global(sprite.offset + c)
			lo = Vector2(minf(lo.x, p.x), minf(lo.y, p.y))
			hi = Vector2(maxf(hi.x, p.x), maxf(hi.y, p.y))
		return "%d,%d,%d,%d" % [int(floor(lo.x)), int(floor(lo.y)), int(ceil(hi.x)), int(ceil(hi.y))]
	return "na"


## INFO(판정에 안 씀): 쳐내진 팔 칼 층 tip의 전역 x - 주먹 층 가운데의 전역 x. 칼 층(part -1 · tip 있음)이 없으면 0.
func _m_tip_dx(opp: OpponentView, art: OpponentArt) -> float:
	var groups: Dictionary = opp.get("_arm_groups")
	var group := groups.get(M_KNOCKED) as Node2D
	var tip_x := 0.0
	var fist_x := 0.0
	var has_tip := false
	var has_fist := false
	for i in art.arm_knocked.layers.size():
		var layer: ArmLayer = art.arm_knocked.layers[i]
		var sprite := group.get_child(i) as Sprite2D
		if layer.part == DT.Part.SWORD_HAND and not has_fist:
			fist_x = sprite.to_global(sprite.offset + sprite.texture.get_size() * 0.5).x
			has_fist = true
		elif layer.part < 0 and layer.tip.x >= 0.0 and not has_tip:
			tip_x = sprite.to_global(layer.tip + sprite.offset).x
			has_tip = true
	return tip_x - fist_x if has_tip and has_fist else 0.0


## INFO(판정에 안 씀): 쳐내진 팔 칼 층 tip의 전역 x(_m_tip_dx와 같은 길). 칼 층이 없으면 0.
func _m_tip_x(opp: OpponentView, art: OpponentArt) -> float:
	var groups: Dictionary = opp.get("_arm_groups")
	var group := groups.get(M_KNOCKED) as Node2D
	for i in art.arm_knocked.layers.size():
		var layer: ArmLayer = art.arm_knocked.layers[i]
		if layer.part < 0 and layer.tip.x >= 0.0:
			var sprite := group.get_child(i) as Sprite2D
			return sprite.to_global(layer.tip + sprite.offset).x
	return 0.0


## INFO(판정에 안 씀): 쳐내진 팔 칼 층 tip의 전역 점. 칼 층이 없으면 (INF, INF).
func _m_tip_point(opp: OpponentView, art: OpponentArt) -> Vector2:
	var group := (opp.get("_arm_groups") as Dictionary).get(M_KNOCKED) as Node2D
	for i in art.arm_knocked.layers.size():
		var layer: ArmLayer = art.arm_knocked.layers[i]
		if layer.part < 0 and layer.tip.x >= 0.0:
			var sprite := group.get_child(i) as Sprite2D
			return sprite.to_global(layer.tip + sprite.offset)
	return Vector2(INF, INF)


## INFO(판정에 안 씀): 점이 든 줄에서 몸통 그림의 칼 쪽(점이 있는 쪽) 불투명 끝까지의 화면 가로 거리, 바깥이 양수. 그 줄에 몸통이 없으면 "na".
func _m_out_of(opp: OpponentView, point: Vector2) -> String:
	var sprite := opp.call("_art_of", DT.Part.TORSO) as Sprite2D
	if sprite == null or sprite.texture == null:
		return "na"
	var img := sprite.texture.get_image()
	if img == null:
		return "na"
	if img.is_compressed():
		img.decompress()
	var pix := sprite.to_local(point) - sprite.offset
	if sprite.centered:
		pix += sprite.texture.get_size() * 0.5
	var row := int(floor(pix.y))
	if row < 0 or row >= img.get_height():
		return "na"
	var lo := -1
	var hi := -1
	for x in img.get_width():
		if img.get_pixel(x, row).a > 0.5:
			if lo < 0:
				lo = x
			hi = x
	if lo < 0:
		return "na"
	var centre_x := sprite.to_global(sprite.offset + sprite.texture.get_size() * 0.5).x
	var side := 1.0 if point.x >= centre_x else -1.0
	var edge_pix := float(hi + 1) if side > 0.0 else float(lo)
	var edge_global := sprite.to_global(Vector2(edge_pix, float(row)) + sprite.offset - (sprite.texture.get_size() * 0.5 if sprite.centered else Vector2.ZERO))
	return "%.1f" % ((point.x - edge_global.x) * side)


func _pose_m(item: Dictionary) -> void:
	var core := _make_body_node(item["stem"])
	var opp := _node.get("_opponent_view") as OpponentView
	var art := core.opponent_data.art
	var which: String = item["which"]
	var atk := _find_attack(core.opponent_data, "thrust")
	if atk == null:
		atk = core.opponent_data.attacks[0]
	if which == "parry_slash":
		atk = _find_attack(core.opponent_data, "slash")
		if atk == null:
			atk = _find_chain_slash(core.opponent_data)
		if atk == null:
			item["ok"] = false
			item["line"] = "NO SLASH ATTACK"
			return
	if which == "parry_cover":
		atk = null
		for candidate in core.opponent_data.attacks:
			if candidate.signature and not candidate.cover_columns.is_empty():
				atk = candidate
				break
		if atk == null:
			item["ok"] = false
			item["line"] = "NO COVER ATTACK"
			return
	if which == "parry_shove":
		# 계획 G06d 8396: 밀치기 길 고름 — 기본 attacks, 변주, 버릇의 반응 순
		atk = null
		for candidate in core.opponent_data.attacks:
			if candidate.shove:
				atk = candidate
				break
		if atk == null:
			for candidate in core.opponent_data.attacks:
				for variant in candidate.variants:
					if variant != null and (variant as AttackData).shove:
						atk = variant as AttackData
						break
				if atk != null:
					break
		if atk == null:
			atk = _find_reaction(core.opponent_data, "shove")
		if atk == null:
			item["ok"] = false
			item["line"] = "NO SHOVE ATTACK"
			return
	var t: float
	if which == "parry_shove":
		t = States.put(core, DT.OpponentState.IDLE, null, 0.0, DT.Distance.CLOSE)
	else:
		t = States.put(core, DT.OpponentState.RECOVERY, atk, 0.5, DT.Distance.ENGAGE)
	if which == "parry_cover":
		# States.put은 covered_at을 안 건드린다 - spike_live()가 covered_at == brain.state_start이어야 표지가 선다(T1)
		core.covered_dirs = atk.cover_columns.duplicate()
		core.covered_at = core.brain.state_start
	_frame(core, t)
	var state_head := _m_head_texture(opp)
	var groups_before := _m_shown(opp)
	var labels := _label_points(opp)
	var ev: Dictionary
	if which.begins_with("parry"):
		ev = {"type": DuelRecord.STRIKE, "result": DT.StrikeResult.PARRIED, "next_strike": -1.0, "braced": false, "closed": false, "attack": atk}
		if which == "parry_shove":
			ev["shove"] = true
			ev["recovery"] = 0.0
	else:
		var result: int = DT.AttackResult.HIT if which == "hit" else DT.AttackResult.GRAZE
		ev = {"type": DuelRecord.ATTACK, "result": result, "part": DT.Part.TORSO, "direction": DT.Direction.LEFT, "cells": 1, "dodged": false, "rash": false, "posture_gain": 0}
	ev["t"] = t - 0.9 * DELTA
	opp.on_event(ev)
	_frame(core, t)
	if which == "graze_later":
		_frame(core, t + 0.2)
	elif which == "parry_later":
		_frame(core, t + ((opp.get("_feel") as HitFeelData).knocked_art_end_for(opp.get("_art") as OpponentArt, OpponentArt.HIT_ART_MIN_W) + 0.075))
	elif which == "parry_disarm":
		opp.start_disarm()
		_frame(core, t)
	var head := _m_head_texture(opp)
	var shown := _m_shown(opp)
	var has_head := art.head_hit != null
	var has_arm := art.arm_knocked != null
	var ok := true
	var fist := {"d": 0.0, "w": 1.0}
	var tip_dx := 0.0
	var shared := false
	var marks: Dictionary = CoverMarks.cover_marks_of(core) if which == "parry_cover" else {}
	if has_arm:
		shared = _m_fist_shared(art)
		fist = _m_fist(opp, art)
		tip_dx = _m_tip_dx(opp, art)
	match which:
		"graze":
			ok = (head == art.head_hit.texture if has_head else head == state_head) and shown == groups_before
		"graze_later":
			ok = head == state_head and shown == groups_before
		"hit":
			ok = head == art.head_hit.texture if has_head else head != null
		"parry", "parry_slash", "parry_cover", "parry_shove":
			ok = head == state_head and (shown == [M_KNOCKED] if has_arm else shown == groups_before)
			ok = ok and (shared or fist["d"] <= M_FIST_LIMIT * fist["w"])
			if which == "parry_cover":
				ok = ok and not marks.is_empty() and marks["live"] and (_node.get_node(^"CoverMarks") as CanvasItem).is_visible_in_tree()
		"parry_later":
			ok = head == state_head and shown == groups_before
		"parry_disarm":
			ok = not shown.has(M_KNOCKED) and opp.is_disarmed() and opp.flying_sword() != null
			ok = ok and (shared or fist["d"] <= M_FIST_LIMIT * fist["w"])
	var diff := _label_diff(labels, _label_points(opp))
	item["ok"] = ok and diff <= 0.01
	var arm_deg := (opp.get_node(^"Torso/Arm") as Node2D).rotation_degrees
	item["line"] = "head_hit=%d,head=%s,groups=%s,fist_d=%.2f,fist_w=%.1f,fist=%s,label_diff=%.3f,tip_dx=%.1f,arm_deg=%.1f" % [int(has_head and head == art.head_hit.texture), "state" if head == state_head else "other", shown, fist["d"], fist["w"], "shared" if shared else "own", diff, tip_dx, arm_deg]
	if which == "parry_shove":
		item["line"] += ",shove=1"
	if which == "parry_cover":
		var tip_x: float = _m_tip_x(opp, art) if has_arm and shown == [M_KNOCKED] else opp.sword_tip_global().x
		var col := int(floor(tip_x / (_node.get_viewport_rect().size.x / 3.0)))
		item["line"] += ",cover=%s,tip_col=%d" % [str(marks.get("columns", [])), col if col >= 0 and col <= 2 else -1]
	if which.begins_with("parry"):
		# 계획 G06e 8417 INFO(판정에 안 씀): 손 · 칼끝이 몸통 그림의 칼 쪽 끝에서 바깥으로 얼마나 나갔나(바깥이 양수)
		var tip_pt := _m_tip_point(opp, art) if has_arm and shown == [M_KNOCKED] else Vector2(INF, INF)
		if not tip_pt.is_finite():
			tip_pt = opp.sword_tip_global()
		item["line"] += ",hand_out=%s,tip_out=%s" % [_m_out_of(opp, (opp.get_node(^"Torso/Arm/Hand") as Node2D).global_position), _m_out_of(opp, tip_pt)]
		if shown.has(M_KNOCKED):
			item["line"] += ",fist_box=%s" % (_m_fist_box(opp, art) if has_arm else "na")


func _pose_i(item: Dictionary) -> void:
	var core := _make_body_node(item["stem"])
	var opp := _node.get("_opponent_view") as OpponentView
	var which: String = item["which"]
	if which == "dive" or which == "shove":
		var atk := _find_reaction(core.opponent_data, which)
		if atk == null:
			item["ok"] = false
			item["line"] = "NO REACTION (the opponent has no %s habit)" % which
			return
		var distance := DT.Distance.CLOSE if which == "shove" else DT.Distance.ENGAGE
		var m := _i_tell(core, opp, atk, distance, 0.5)
		item["ok"] = m["diff"] <= 0.01 and String(m["hint"]) != ""
		item["line"] = "name=%s,lean=%.1f,arm=%.1f,torso=%.1f/%.1f,label_diff=%.3f,hint=%s" % [m["title"], m["lean"], m["arm"], m["torso"].x, m["torso"].y, m["diff"], m["hint"]]
		return
	if which == "big":
		var shove := _find_reaction(core.opponent_data, "shove")
		var big := _find_attack(core.opponent_data, "big")
		if shove == null or big == null:
			item["ok"] = false
			item["line"] = "NO REACTION (shove %s, big %s)" % [shove != null, big != null]
			return
		var a := _i_tell(core, opp, shove, DT.Distance.CLOSE, 0.5)
		var b := _i_tell(core, opp, big, DT.Distance.CLOSE, 0.5)
		var dlean := absf(float(a["lean"]) - float(b["lean"]))
		var darm := absf(float(a["arm"]) - float(b["arm"]))
		var dtorso: float = (a["torso"] as Vector2).distance_to(b["torso"])
		var over := int(dlean >= I_FLOOR_LEAN) + int(darm >= I_FLOOR_ARM) + int(dtorso >= I_FLOOR_TORSO)
		item["ok"] = over >= 2 and b["diff"] <= 0.01
		item["line"] = "lean=%.1f,arm=%.1f,torso=%.1f/%.1f,dlean=%.1f,darm=%.1f,dtorso=%.1f,over=%d,label_diff=%.3f" % [b["lean"], b["arm"], b["torso"].x, b["torso"].y, dlean, darm, dtorso, over, b["diff"]]
		return
	var atk := _find_reaction(core.opponent_data, "shove")
	if atk == null:
		item["ok"] = false
		item["line"] = "NO REACTION (the opponent has no shove habit)"
		return
	# 실제 코어로 걷는다: 밀착(shoved)이면 막은 채 밀려나고, 한 칸 빠진 교전(stepped)이면 보통 타격으로 막힌다.
	var from_close := which == "shoved"
	core.brain.pattern_root = atk
	var heights: Array[int] = [_i_height(atk)]
	core.brain.strike_heights = heights
	States.put(core, DT.OpponentState.TELL, atk, 0.97, DT.Distance.CLOSE if from_close else DT.Distance.ENGAGE)
	core.set_aim(DT.Direction.CENTER, maxi(_i_height(atk), DT.Height.MID))
	core.set_guard(true)
	var guard := 0
	while core.record.of_type(DuelRecord.STRIKE).is_empty() and guard < 240:
		_node.call("advance", DELTA)
		guard += 1
	if from_close:
		for i in 12:
			_node.call("advance", DELTA)
	var strikes := core.record.of_type(DuelRecord.STRIKE)
	var shoves := core.record.of_type(DuelRecord.SHOVE)
	if strikes.is_empty():
		item["ok"] = false
		item["line"] = "NO STRIKE"
		return
	var strike: Dictionary = strikes[0]
	var shoved: bool = strike.get("shove", false)
	var recovery := float(strike["recovery"])
	if from_close:
		item["ok"] = shoved and is_zero_approx(recovery) and shoves.size() == 1 and String(shoves[0].get("by", "")) == "shove" and core.is_shoved()
	else:
		item["ok"] = not shoved and recovery > 0.0 and shoves.is_empty()
	item["line"] = "shove=%d,recovery=%.2f,result=%d,shoves=%d,by=%s,is_shoved=%d" % [int(shoved), recovery, int(strike["result"]), shoves.size(), String(shoves[0].get("by", "")) if not shoves.is_empty() else "-", int(core.is_shoved())]


# ================================================================ N: 쳐내진 칼의 튕김 · 머묾 · 흔들림 (계획 G06h 8484 · 8486)

const N_STRIP_T: Array[float] = [0.0, 0.03, 0.06, 0.10, 0.14, 0.20, 0.28, 0.36, 0.45, 0.59, 0.70]
const N_FLIP_FRAMES := 46
const N_LATE_AT := 0.20
## 후보 값(8484): 튕김의 팔 · 칼 · 기울기, 튕김 시간, 머묾, 흔들림의 기울기 · 고개 · 칼, 흔들림 hz. "late"는 기본 값에 스침 사건을 더한 줄이다.
const N_VALUES := {
	"weak": [3.0, 8.0, 1.0, 0.05, 0.05, 1.5, -3.0, 5.0, 3.0],
	"base": [6.0, 15.0, 2.0, 0.06, 0.08, 3.0, -5.0, 10.0, 2.5],
	"strong": [10.0, 25.0, 3.0, 0.07, 0.12, 5.0, -8.0, 16.0, 2.2],
}
const N_HTML := """<!doctype html><meta charset="utf-8"><title>@@NAME@@</title>
<style>body{background:#222;color:#ccc;font:14px sans-serif}.row{display:flex;gap:6px;margin:6px 0}img{width:260px;height:260px;background:#1a1a1a}</style>
<h3>1x</h3><div class="row" id="r1"></div><h3>1/4x</h3><div class="row" id="r4"></div>
<script>
var kinds=@@KINDS@@;var n=@@N@@;var dir="@@DIR@@";
function pad(i){return (i<10?"0":"")+i;}
function path(k,i){return dir+"/"+k+"_"+pad(i)+".png";}
kinds.forEach(function(k){for(var j=0;j<n;j++){new Image().src=path(k,j);}});
function make(rowId,mult){
 var row=document.getElementById(rowId);var imgs=[];
 kinds.forEach(function(k){var im=document.createElement("img");im.title=k;row.appendChild(im);imgs.push([im,k]);});
 var i=0;
 function step(){
  imgs.forEach(function(p){p[0].src=path(p[1],i);});
  var wait=1000/60*mult;
  if(i==0){wait=130;}
  if(i==n-1){wait=600;}
  i=(i+1)%n;
  setTimeout(step,wait);
 }
 step();
}
make("r1",1);make("r4",4);
</script>
"""


var _n_pick_cache := {}


## 시험 T878이 고른 짝(a · rec · c_atk · ckind)을 상대마다 한 번만 센다. 줄 종류와 상관없이 실제 값 × 칸 비운 사본으로 센다. 없으면 {}.
func _n_pick(stem: String, pick: String) -> Dictionary:
	if pick == "":
		return {}
	var key := stem + "|" + pick
	if _n_pick_cache.has(key):
		return _n_pick_cache[key]
	var opp_data := load("res://data/opponents/%s.tres" % stem) as OpponentData
	var tests := preload("res://tests/hit_art_tests.gd").new()
	var real := load("res://data/hit_feel.tres") as HitFeelData
	var blank := tests._blank_feel(real) as HitFeelData
	var got: Dictionary = tests._t878_scan(opp_data, real, blank, opp_data.art)
	var hit: Dictionary = got[pick]
	var out := {}
	if hit.has("a"):
		out = {"a": hit["a"], "rec": float(hit["rec"]), "c_atk": hit["c_atk"], "ckind": String(hit["ckind"])}
		print("N %s: pick=%s pair=%s c=%s dn=%.1f do=%.1f" % [stem, pick, String(hit["pair"]), String(hit["ckind"]), float(hit["dn"]), float(hit["do"])])
	else:
		print("N %s: pick 없음 → 기본" % stem)
	_n_pick_cache[key] = out
	return out


func _n_feel(kind: String) -> HitFeelData:
	var feel := (load("res://data/hit_feel.tres") as HitFeelData).duplicate() as HitFeelData
	# 띠 · 넘김은 "걸면 어떻게 보이나"의 견줌이라 뺀 상대(8494)에도 건다 — 게임에는 지금 줄로 나온다
	var no_skip: Array[String] = []
	feel.parried_skip_arts = no_skip
	feel.parried_kick = null
	feel.parried_kick_time = 0.0
	feel.parried_hold = 0.0
	feel.parried_sway = null
	feel.parried_sway_hz = 0.0
	if kind == "now":
		return feel
	# data/hit_feel.tres의 새 칸은 아직 비어 있으니(값은 C2) 기본도 파일이 아니라 표의 값을 넣는다.
	var v: Array = N_VALUES["base" if kind == "late" else kind]
	var kick := PoseData.new()
	kick.arm_deg = float(v[0])
	kick.sword_deg = float(v[1])
	kick.lean_deg = float(v[2])
	feel.parried_kick = kick
	feel.parried_kick_time = float(v[3])
	feel.parried_hold = float(v[4])
	var sway := PoseData.new()
	sway.lean_deg = float(v[5])
	sway.head_deg = float(v[6])
	sway.sword_deg = float(v[7])
	feel.parried_sway = sway
	feel.parried_sway_hz = float(v[8])
	return feel


## 새 몸을 세우고(앞 몸은 버린다) 회수의 시작에서 열린 패리 사건을 넣는다. 회수 길이는 recovery_time + parried_recovery_bonus.
func _n_row(stem: String, kind: String, chosen: Dictionary = {}) -> Dictionary:
	if _node != null:
		_node.free()
		_node = null
	var core := _make_body_node(stem)
	var opp := _node.get("_opponent_view") as OpponentView
	opp.set("_feel", _n_feel(kind))
	var atk := _find_attack(core.opponent_data, "thrust")
	if atk == null:
		atk = core.opponent_data.attacks[0]
	var rec_len := atk.recovery_time + core.opponent_data.parried_recovery_bonus
	if chosen.has("a"):
		atk = chosen["a"] as AttackData
		rec_len = float(chosen["rec"])
	var t0 := States.put(core, DT.OpponentState.RECOVERY, atk, 0.0, DT.Distance.ENGAGE)
	core.brain.state_end = core.brain.state_start + rec_len
	_frame(core, t0)
	opp.on_event({"type": DuelRecord.STRIKE, "result": DT.StrikeResult.PARRIED, "next_strike": -1.0, "braced": false, "closed": false, "attack": atk, "t": t0 - 0.9 * DELTA})
	return {"core": core, "opp": opp, "t0": t0}


## _g_capture의 자르기 부분(칸 표시 없이).
func _n_capture(opp: OpponentView) -> Image:
	if _shots_dir == "":
		return null
	await get_tree().process_frame
	await RenderingServer.frame_post_draw
	RenderingServer.force_draw(false)
	var shot := get_viewport().get_texture().get_image()
	if shot == null or shot.is_empty():
		return null
	shot.convert(Image.FORMAT_RGBA8)
	var k := float(shot.get_width()) / SCREEN.x
	var centre := (opp.global_position + Vector2(0, -110)) * k
	var half := int(G_CROP * k * 0.5)
	var want := Rect2i(int(centre.x) - half, int(centre.y) - half, half * 2, half * 2)
	var src := want.intersection(Rect2i(0, 0, shot.get_width(), shot.get_height()))
	var canvas := Image.create(half * 2, half * 2, false, Image.FORMAT_RGBA8)
	canvas.fill(Color(0.1, 0.1, 0.1))
	canvas.blit_rect(shot, src, src.position - want.position)
	canvas.resize(G_CELL, G_CELL, Image.INTERPOLATE_LANCZOS)
	return canvas


## INFO: 쳐내진 팔 그림이 보이면 그 칼 층의 끝, 아니면 칼 노드의 끝.
func _n_tip(row: Dictionary) -> Vector2:
	var opp := row["opp"] as OpponentView
	var art := (row["core"] as DuelCore).opponent_data.art
	if art.arm_knocked != null and _m_shown(opp).has(M_KNOCKED):
		var at := _m_tip_point(opp, art)
		if at.is_finite():
			return at
	return opp.sword_tip_global()


## 한 줄: t0 + times[i]의 장마다 그림 · 칼끝 · 쳐내진 팔 그림을 모은다. late면 N_LATE_AT 뒤 첫 장 앞에 스침 사건(찌르기 = CENTER)을 M의 꼴 그대로 한 번 넣는다.
func _n_walk(stem: String, kind: String, times: Array[float], chosen: Dictionary = {}) -> Dictionary:
	var row := _n_row(stem, kind, chosen)
	var core: DuelCore = row["core"]
	var opp: OpponentView = row["opp"]
	var t0: float = row["t0"]
	var cells: Array[Image] = []
	var length := 0.0
	var last_knocked := -1.0
	var prev := Vector2.INF
	var grazed := kind != "late"
	for secs in times:
		if not grazed and secs >= N_LATE_AT - 0.0001:
			grazed = true
			opp.on_event({"type": DuelRecord.ATTACK, "result": DT.AttackResult.GRAZE, "part": DT.Part.TORSO, "direction": DT.Direction.CENTER, "cells": 1,
					"dodged": false, "rash": false, "posture_gain": 0, "t": t0 + secs - 0.9 * DELTA})
		_frame(core, t0 + secs)
		var tip := _n_tip(row)
		if prev.is_finite():
			length += tip.distance_to(prev)
		prev = tip
		if _m_shown(opp).has(M_KNOCKED):
			last_knocked = secs
		cells.append(await _n_capture(opp))
	return {"cells": cells, "length": length, "knocked": last_knocked}


## 다섯째 줄: 큰 베기(없으면 첫 공격)의 예비 동작 p = 0 · 0.1 · … · 1.0.
func _n_tell_cells(stem: String, chosen: Dictionary = {}) -> Array[Image]:
	if _node != null:
		_node.free()
		_node = null
	var core := _make_body_node(stem)
	var opp := _node.get("_opponent_view") as OpponentView
	var atk := _g_find(core.opponent_data, "big")
	if atk == null:
		atk = core.opponent_data.attacks[0]
	if chosen.has("c_atk"):
		atk = chosen["c_atk"] as AttackData
	var s := {"atk": atk, "root": null, "step": 0, "heights": [] as Array[int], "lead": 0.0}
	var cells: Array[Image] = []
	for i in 11:
		_g_put(core, s, float(i) / 10.0)
		cells.append(await _n_capture(opp))
	return cells


func _n_stack(rows: Array[Image]) -> Image:
	for r in rows:
		if r == null:
			return null
	var h := rows[0].get_height()
	var out := Image.create(rows[0].get_width(), h * rows.size(), false, Image.FORMAT_RGBA8)
	out.fill(Color.BLACK)
	for i in rows.size():
		out.blit_rect(rows[i], Rect2i(0, 0, rows[i].get_width(), h), Vector2i(0, i * h))
	return out


func _n_write_flip(item: Dictionary, kinds: Array[String], rows: Array) -> void:
	var folder := String(item["name"])
	DirAccess.make_dir_recursive_absolute(_shots_dir.path_join(folder))
	for i in kinds.size():
		var cells: Array[Image] = rows[i]
		for j in cells.size():
			cells[j].save_png(_shots_dir.path_join(folder).path_join("%s_%02d.png" % [kinds[i], j]))
	var html := N_HTML.replace("@@NAME@@", folder).replace("@@KINDS@@", JSON.stringify(kinds)).replace("@@N@@", str(N_FLIP_FRAMES)).replace("@@DIR@@", folder)
	var file := FileAccess.open(_shots_dir.path_join(folder + ".html"), FileAccess.WRITE)
	if file != null:
		file.store_string(html)
		file.close()


func _pose_n(item: Dictionary) -> void:
	var stem: String = item["stem"]
	var strip: bool = item["kind"] == "n_strip"
	var kinds: Array[String] = ["now", "weak", "base", "strong"]
	var times: Array[float] = []
	if strip:
		times.assign(N_STRIP_T)
	else:
		kinds.append("late")
		for i in N_FLIP_FRAMES:
			times.append(float(i) * DELTA)
	var chosen := _n_pick(stem, String(item.get("pick", "")))
	var rows: Array = []
	var line := PackedStringArray()
	var ok := true
	for kind in kinds:
		var got: Dictionary = await _n_walk(stem, kind, times, chosen)
		rows.append(got["cells"])
		ok = ok and is_finite(float(got["length"])) and (got["cells"] as Array).size() == times.size()
		line.append("len_%s=%.0f,knocked_%s=%.3f" % [kind, float(got["length"]), kind, float(got["knocked"])])
	if strip:
		rows.append(await _n_tell_cells(stem, chosen))
	var have_all := true
	for cells: Array in rows:
		for c in cells:
			have_all = have_all and c != null
	if _shots_dir != "":
		ok = ok and have_all
	if strip:
		var lines: Array[Image] = []
		for cells: Array[Image] in rows:
			lines.append(_g_compose(cells, false))
		var image := _n_stack(lines)
		if image != null:
			item["image"] = image
	elif _shots_dir != "" and have_all:
		_n_write_flip(item, kinds, rows)
	line.append("rows=%d,frames=%d" % [rows.size(), times.size()])
	item["line"] = ",".join(line)
	item["ok"] = ok
	item["done"] = true
