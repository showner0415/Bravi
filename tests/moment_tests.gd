extends RefCounted
## T592 · T593 · T594: R13e 정산 순간의 한마디(결정 5426~5430). 칸이 비면 그대로 · 열쇠 여덟 · 같은 100점 다른 말 / 데이터 · 말 규칙 / 화면.
## 로드한 자원은 고치지 않는다(사본을 고친다).

const DT := preload("res://scripts/duel/duel_types.gd")
const Day := preload("res://tests/day_tests.gd")
const Scripts := preload("res://tests/score_script_tests.gd")
const Session := preload("res://scripts/game_session.gd")
const Ui := preload("res://scripts/day_ui.gd")
const ClientLines := preload("res://tests/client_line_tests.gd")
const Settlement := preload("res://scripts/economy/settlement.gd")

const AR := DT.AttackResult
const SR := DT.StrikeResult
const SIT := DT.Situation
const PART := DT.Part

const COMMISSION_DIR := "res://data/commissions"
const TRIAL_DIR := "res://data/trials"
const FEATHER_PATH := "res://data/commissions/feather_cut.tres"
const FIRST_PATH := "res://data/commissions/first_blood.tres"
const GOWN_PATH := "res://data/commissions/variants/first_blood_pre_gown.tres"
const THROW_PATH := "res://data/commissions/throw_match.tres"
const HAT_PATH := "res://data/trials/r13d_intent_hat.tres"
const SPREAD_PATH := "res://data/trials/r13d_intent_spread.tres"
const BIG_PATH := "res://data/trials/r13d_intent_big.tres"
const EXTRA_PATH := "res://data/trials/r10b_blood_stand.tres"
const DUEL_PATH := "res://scenes/duel/duel.tscn"

const REACTION_WIDTH := 786.0
const REACTION_MAX := 64.0
const PRACTICE_WIDTH := 740.0
const DETAIL_HEIGHT := 290.0
## R13d D6의 "더 줌" 낱말 — INTENT_DONE 줄만 꼭 쓰고 나머지는 쓰지 않는다(5429).
const MONEY_WORDS: Array[String] = ["더 얹", "더 드리", "더 드릴", "더 쳐 드", "더 주겠", "더 줄게"]
## 진짜 판 가운데 칸이 있는 것의 표(R13g · R13k가 고친다). 사본 first_blood_pre_gown은 first_blood와 같은 줄.
const REAL_TABLE: Array[String] = ["feather_cut", "feather_cut_again", "first_blood", "first_blood_again", "first_blood_pre_gown", "first_blood_usurer", "first_blood_usurer_pre_exam", "proxy_challenge", "ines_fair", "ines_topple", "ines_topple_proud", "throw_match", "master_sweep", "bet_head", "porter_bolt", "straw_credit", "washer_ledger", "after_hatter", "return_hatter", "busker_song", "swarm_customs", "customs_boots", "porter_splash", "boar_drive", "dance_beat", "sister_hat", "sister_hat_topple", "sister_hat_fair", "pair_busker", "pair_straw", "draper_silk", "straw_stall", "guild_hat", "hive_pipe", "dance_booth", "milliner_master", "dance_baker", "bet_legs", "usurer_pawn", "after_baker"]

var _tree: SceneTree
var _d := Day.new()
var _s := Scripts.new()
var _font: Font


func list(tree: SceneTree) -> Array:
	_tree = tree
	_d.set("_tree", tree)
	return [
		{"id": "T592", "name": "순간의 한마디: 칸이 비면 그대로 · 열쇠 여덟 · 같은 100점 다른 말 · 돈 0줄", "fn": t592_frame},
		{"id": "T593", "name": "순간의 한마디의 데이터 · 말 규칙: 두 트리 · 글 · 열쇠의 짝 · 돈 말 · 반증", "fn": t593_data_rules},
		{"id": "T594", "name": "순간의 한마디의 화면: 정산 말풍선 · 연습 결과판 · 하루 모드는 끔", "fn": t594_screens},
	]


func cleanup() -> void:
	_d.cleanup()
	_d = null
	_s = null
	_tree = null
	_font = null


func _expect(errs: Array[String], cond: bool, msg: String) -> void:
	if not cond:
		errs.append(msg)


func _result(errs: Array[String]) -> String:
	return "OK" if errs.is_empty() else " / ".join(errs)


# ================================================================ 도우미

func _load_copy(path: String) -> Commission:
	return (load(path) as Commission).duplicate(true) as Commission


func _rec(events: Array, reason := DT.EndReason.CONDITION) -> DuelRecord:
	return _s._record(events, events.size(), reason, 20.0)


func _grazes(parts: Array) -> Array:
	var out: Array = []
	var t := 3.0
	for p in parts:
		out.append(_s._attack(t, AR.GRAZE, int(p)))
		t += 2.0
	return out


func _hat_finish(parts: Array) -> DuelRecord:
	var events := _grazes(parts)
	events.append(_s._attack(20.0, AR.HIT, PART.HAT))
	return _rec(events)


## 상대 타격 결과들(STRIKE) 뒤 몸통 유효타로 끝난 첫 피 기록.
func _first_rec(strike_results: Array) -> DuelRecord:
	var events: Array = []
	var t := 3.0
	for r in strike_results:
		events.append(_s._strike(t, int(r)))
		t += 2.0
	events.append(_s._attack(20.0, AR.HIT, PART.TORSO))
	return _rec(events)


func _throw_rec(situation: int) -> DuelRecord:
	var events: Array = _s._throw_events(31, _s._strike(31.0, SR.HIT, {"situation": situation}))
	return _s._record(events, events.size(), DT.EndReason.PLAYER_DEFEATED, 33.0)


## 팔 스침 하나 → 큰 칼질 창 안에서 무너뜨리고 모자 유효타.
func _big_rec(first_part: int) -> DuelRecord:
	var mid: Array = [_s._attack(2.0, AR.GRAZE, first_part), _s._tell(3.0, false, 0, false, true), _s._sig_gap(4.0, SR.BLOCKED, 1.3)]
	return _rec(_s._big_finish(mid, 4.5))


func _economy() -> EconomyRules:
	return _d._duel_rules(3)


func _day_of(commission: Commission, economy: EconomyRules) -> DayState:
	var list_of: Array[Commission] = [commission]
	var data := DayData.new()
	data.commissions = list_of
	return DayState.new(economy, data, null, null, null)


func _fight(day: DayState, record: DuelRecord) -> Dictionary:
	day.accept()
	day.finish_duel(record)
	return day.last_result()


## 사본으로 한 판을 치러 결과 사전과 정산의 반응 글을 돌려준다.
func _settle(commission: Commission, record: DuelRecord) -> Dictionary:
	var economy := _economy()
	var result := _fight(_day_of(commission, economy), record)
	return {"result": result, "words": Settlement.reaction_words(result, economy.tip_floor), "score": int(result["score"])}


func _line(key: int, band: int, text: String, part := PART.HAT, count := 1) -> MomentLine:
	var m := MomentLine.new()
	m.key = key as MomentLine.Moment
	m.band = band as MomentLine.Band
	m.part = part as DuelTypes.Part
	m.count = count
	m.line = text
	return m


func _lines(items: Array) -> Array[MomentLine]:
	var out: Array[MomentLine] = []
	for m in items:
		out.append(m as MomentLine)
	return out


func _success_text(c: Commission) -> String:
	return c.success_line if c.success_line != "" else Settlement.REACTION_PERFECT


func _same_dict(a: Dictionary, b: Dictionary) -> bool:
	if a.size() != b.size():
		return false
	for k: Variant in a:
		if not b.has(k) or a[k] != b[k]:
			return false
	return true


func _holds(key: int, record: DuelRecord, part := PART.HAT, count := 1) -> bool:
	return _line(key, MomentLine.Band.SUCCESS, "가", part, count).holds(record, null)


# ================================================================ T592

func t592_frame() -> String:
	var errs: Array[String] = []
	_check_empty(errs)
	_check_keys(errs)
	_check_intent_keys(errs)
	_check_same_score(errs)
	_check_bands(errs)
	return _result(errs)


## ① 칸이 빈 사본은 두 열쇠 말고 결과 사전이 같다. 돈 · 충족도 · 평판 · 플래그는 한 줄도 안 건드린다.
func _check_empty(errs: Array[String]) -> void:
	var cases := {
		FEATHER_PATH: _hat_finish([PART.HAT, PART.HAT, PART.HAT]),
		FIRST_PATH: _first_rec([SR.BLOCKED, SR.BLOCKED, SR.BLOCKED]),
		GOWN_PATH: _first_rec([SR.BLOCKED, SR.BLOCKED, SR.BLOCKED]),
		THROW_PATH: _throw_rec(SIT.WRONG_GUARD),
		HAT_PATH: _hat_finish([PART.HAT, PART.HAT, PART.HAT]),
		SPREAD_PATH: _rec(_grazes([PART.TORSO, PART.SWORD_ARM, PART.LEGS]) + [_s._attack(20.0, AR.HIT, PART.TORSO)]),
		BIG_PATH: _big_rec(PART.SWORD_ARM),
	}
	for path: String in cases:
		var stem := path.get_file().get_basename()
		var record: DuelRecord = cases[path]
		var with_lines := _load_copy(path)
		var bare := _load_copy(path)
		bare.moment_lines = []
		var a := _fight(_day_of(with_lines, _economy()), record)
		var b := _fight(_day_of(bare, _economy()), record)
		_expect(errs, not b.has("moment_key") and not b.has("moment_line"), "[① %s] 칸 없는 사본에 순간 열쇠가 있다" % stem)
		var a_rest := a.duplicate()
		a_rest.erase("moment_key")
		a_rest.erase("moment_line")
		_expect(errs, _same_dict(a_rest, b), "[① %s] 두 열쇠 말고 결과 사전이 다르다" % stem)
		if a.has("moment_line"):
			print("INFO T592 %s 열쇠 %s" % [stem, String(a["moment_key"])])


## ② 열쇠마다 참 · 거짓과 경계, 빈 기록에서는 모두 거짓.
func _check_keys(errs: Array[String]) -> void:
	var empty := DuelRecord.new()
	for key in 8:
		_expect(errs, not _holds(key, empty), "[② 빈 기록] 열쇠 %d가 참" % key)
	# ONLY_PART
	_expect(errs, _holds(MomentLine.Moment.ONLY_PART, _hat_finish([PART.HAT, PART.HAT])), "[② ONLY_PART] 모자 스침만인데 거짓")
	_expect(errs, not _holds(MomentLine.Moment.ONLY_PART, _hat_finish([])), "[② ONLY_PART] 스침 0인데 참")
	_expect(errs, not _holds(MomentLine.Moment.ONLY_PART, _hat_finish([PART.HAT, PART.SWORD_ARM])), "[② ONLY_PART] 다른 곳 스침이 들었는데 참")
	var other_hit := _grazes([PART.HAT])
	other_hit.append(_s._attack(20.0, AR.HIT, PART.TORSO))
	_expect(errs, not _holds(MomentLine.Moment.ONLY_PART, _rec(other_hit)), "[② ONLY_PART] 다른 곳 유효타가 들었는데 참")
	var lunge := _grazes([PART.HAT])
	lunge.append(_s._attack(8.0, AR.GRAZE, PART.SWORD_ARM, {"lunge": true}))
	_expect(errs, not _holds(MomentLine.Moment.ONLY_PART, _rec(lunge)), "[② ONLY_PART] 런지 스침이 안 셈")
	_expect(errs, _holds(MomentLine.Moment.ONLY_PART, _rec([_s._attack(3.0, AR.GRAZE, PART.TORSO)]), PART.TORSO), "[② ONLY_PART] 부위 칸(몸통)을 안 따름")
	# UNTOUCHED (count 3)
	_expect(errs, not _holds(MomentLine.Moment.UNTOUCHED, _first_rec([]), PART.HAT, 3), "[② UNTOUCHED] 타격 0인데 참")
	_expect(errs, not _holds(MomentLine.Moment.UNTOUCHED, _first_rec([SR.BLOCKED, SR.BLOCKED]), PART.HAT, 3), "[② UNTOUCHED] 둘인데 count 3에 참")
	_expect(errs, _holds(MomentLine.Moment.UNTOUCHED, _first_rec([SR.BLOCKED, SR.PARRIED, SR.WHIFF]), PART.HAT, 3), "[② UNTOUCHED] 셋 다 못 닿았는데 거짓")
	_expect(errs, not _holds(MomentLine.Moment.UNTOUCHED, _first_rec([SR.BLOCKED, SR.GRAZE, SR.BLOCKED]), PART.HAT, 3), "[② UNTOUCHED] 스침이 하나 든 판이 참")
	_expect(errs, not _holds(MomentLine.Moment.UNTOUCHED, _first_rec([SR.BLOCKED, SR.BLOCKED, SR.HIT]), PART.HAT, 3), "[② UNTOUCHED] 맞은 판이 참")
	# PARRIED
	_expect(errs, not _holds(MomentLine.Moment.PARRIED, _first_rec([SR.BLOCKED])), "[② PARRIED] 받아넘김이 없는데 참")
	_expect(errs, _holds(MomentLine.Moment.PARRIED, _first_rec([SR.BLOCKED, SR.PARRIED])), "[② PARRIED] 받아넘김 하나인데 거짓")
	_expect(errs, not _holds(MomentLine.Moment.PARRIED, _first_rec([SR.PARRIED]), PART.HAT, 2), "[② PARRIED] count 2에 하나로 참")
	# BIG_FINISH — CommissionIntent BIG_FINISH의 kept와 같은 기록 다섯에서 같다(5380 · 5421의 경계)
	var big := CommissionIntent.new()
	big.kind = CommissionIntent.Kind.BIG_FINISH
	big.part = PART.HAT
	var five: Array[DuelRecord] = [
		_rec(_s._big_finish([_s._tell(3.0, false, 0, false, true), _s._sig_gap(4.0, SR.BLOCKED, 1.3)], 4.5)),
		_rec(_s._big_finish([_s._tell(3.0), _s._sig_gap(4.0, SR.BLOCKED, 1.3)], 4.5)),
		_rec(_s._big_finish([_s._habit_big_tell(3.0), _s._sig_gap(4.0, SR.BLOCKED, 1.3)], 4.5)),
		DuelRecord.new(),
		_hat_finish([PART.HAT]),
	]
	for i in five.size():
		_expect(errs, _holds(MomentLine.Moment.BIG_FINISH, five[i]) == big.kept(five[i]), "[② BIG_FINISH] 기록 %d가 kept와 다르다" % i)
	# FELL_*
	var guard := _throw_rec(SIT.WRONG_GUARD)
	var attack := _throw_rec(SIT.IN_ATTACK)
	var open := _throw_rec(SIT.UNGUARDED)
	_expect(errs, _holds(MomentLine.Moment.FELL_GUARDING, guard) and not _holds(MomentLine.Moment.FELL_ATTACKING, guard), "[② FELL] 막다가 맞음이 아님")
	_expect(errs, _holds(MomentLine.Moment.FELL_ATTACKING, attack) and not _holds(MomentLine.Moment.FELL_GUARDING, attack), "[② FELL] 공격하다 맞음이 아님")
	_expect(errs, not _holds(MomentLine.Moment.FELL_GUARDING, open) and not _holds(MomentLine.Moment.FELL_ATTACKING, open), "[② FELL] 멍하니 맞음이 둘 중 하나로 셈")
	var two_hits: Array = [_s._strike(5.0, SR.HIT, {"situation": SIT.IN_ATTACK}), _s._strike(9.0, SR.HIT, {"situation": SIT.WRONG_GUARD})]
	_expect(errs, _holds(MomentLine.Moment.FELL_GUARDING, _rec(two_hits)) and not _holds(MomentLine.Moment.FELL_ATTACKING, _rec(two_hits)), "[② FELL] 마지막 맞음을 안 따름")


## ② 뜻의 두 열쇠는 같은 판의 intent_state와 맞물린다.
func _check_intent_keys(errs: Array[String]) -> void:
	var kept_record := _hat_finish([PART.HAT, PART.HAT, PART.HAT])
	var lazy_record := _hat_finish([PART.SWORD_ARM, PART.SWORD_ARM, PART.SWORD_ARM])
	var done := _settle(_load_copy(HAT_PATH), kept_record)
	_expect(errs, String(done["result"].get("intent_state", "")) == "done" and String(done["result"].get("moment_key", "")) == "intent_done", "[② INTENT_DONE] 지킨 판의 열쇠가 intent_done이 아님(%s)" % String(done["result"].get("moment_key", "")))
	var missed := _settle(_load_copy(HAT_PATH), lazy_record)
	_expect(errs, String(missed["result"].get("intent_state", "")) != "done" and String(missed["result"].get("moment_key", "")) != "intent_done", "[② INTENT_DONE] 못 지킨 판에 intent_done이 섰다")
	# 지켰는데 70 이하(문턱 이하): 고정 점수 판에 PARTIAL 줄을 얹어 본다.
	var floor_score := _economy().tip_floor
	var low := _intent_guest(floor_score)
	var low_out := _fight(_day_of(low, _economy()), kept_record)
	_expect(errs, String(low_out.get("moment_key", "")) == "intent_kept_low" and String(low_out.get("intent_state", "")) != "done", "[② KEPT_LOW] 문턱 점수에서 intent_kept_low가 아님(%s)" % String(low_out.get("moment_key", "")))
	var high := _intent_guest(floor_score + 10)
	var high_out := _fight(_day_of(high, _economy()), kept_record)
	_expect(errs, String(high_out.get("moment_key", "")) == "intent_done" and String(high_out.get("intent_state", "")) == "done", "[② INTENT_DONE] 문턱 위 지킨 판이 intent_done이 아님")


func _intent_guest(score: int) -> Commission:
	var c: Commission = _d._fixed_commission("갑", 45, 25, score)
	var intent := CommissionIntent.new()
	intent.kind = CommissionIntent.Kind.ONLY_PART
	intent.part = PART.HAT
	intent.tip_bonus = 10
	c.intent = intent
	c.moment_lines = _lines([
		_line(MomentLine.Moment.INTENT_DONE, MomentLine.Band.SUCCESS, "더 얹어 드릴게요."),
		_line(MomentLine.Moment.INTENT_KEPT_LOW, MomentLine.Band.PARTIAL, "값은 깎겠어요."),
	])
	return c


## ③ 같은 100점 다른 말.
func _check_same_score(errs: Array[String]) -> void:
	var feather := _load_copy(FEATHER_PATH)
	var f_only := _settle(feather, _hat_finish([PART.HAT, PART.HAT, PART.HAT]))
	var f_arm := _settle(feather, _hat_finish([PART.SWORD_ARM]))
	var f_big := _settle(feather, _big_rec(PART.SWORD_ARM))
	_expect(errs, f_only["words"] == feather.moment_lines[0].line, "[③ 깃털] 모자만 판이 1번 줄이 아님: %s" % f_only["words"])
	_expect(errs, f_arm["words"] == _success_text(feather), "[③ 깃털] 팔 스침 판이 success_line이 아님: %s" % f_arm["words"])
	_expect(errs, f_big["words"] == feather.moment_lines[1].line, "[③ 깃털] 큰 칼질 창 판이 2번 줄이 아님: %s" % f_big["words"])
	_expect(errs, f_only["score"] == f_arm["score"] and f_arm["score"] == f_big["score"], "[③ 깃털] 충족도가 다르다(%d / %d / %d)" % [f_only["score"], f_arm["score"], f_big["score"]])
	var throw := _load_copy(THROW_PATH)
	var t_guard := _settle(throw, _throw_rec(SIT.WRONG_GUARD))
	var t_attack := _settle(throw, _throw_rec(SIT.IN_ATTACK))
	_expect(errs, t_guard["words"] == throw.moment_lines[0].line and t_attack["words"] == throw.moment_lines[1].line, "[③ 져 주기] 막다 · 공격하다 맞음의 줄이 안 갈림(%s / %s)" % [t_guard["words"], t_attack["words"]])
	_expect(errs, t_guard["score"] == t_attack["score"], "[③ 져 주기] 두 길의 충족도가 다르다(%d / %d)" % [t_guard["score"], t_attack["score"]])
	var first := _load_copy(FIRST_PATH)
	var b_blocked := _settle(first, _first_rec([SR.BLOCKED, SR.BLOCKED, SR.BLOCKED]))
	var b_parry := _settle(first, _first_rec([SR.PARRIED, SR.GRAZE]))
	var b_hit := _settle(first, _first_rec([SR.HIT]))
	_expect(errs, b_blocked["words"] == first.moment_lines[0].line, "[③ 첫 피] 막기 셋 판이 1번 줄이 아님: %s" % b_blocked["words"])
	_expect(errs, b_parry["words"] == first.moment_lines[1].line, "[③ 첫 피] 받아넘김 + 스침 판이 2번 줄이 아님: %s" % b_parry["words"])
	_expect(errs, b_hit["words"] == _success_text(first), "[③ 첫 피] 맞은 판이 success_line이 아님: %s" % b_hit["words"])
	_expect(errs, b_blocked["score"] == b_parry["score"] and b_parry["score"] == b_hit["score"], "[③ 첫 피] 충족도가 다르다(%d / %d / %d)" % [b_blocked["score"], b_parry["score"], b_hit["score"]])
	var hat := _load_copy(HAT_PATH)
	var h_hat := _settle(hat, _hat_finish([PART.HAT, PART.HAT, PART.HAT]))
	var h_arm := _settle(hat, _hat_finish([PART.SWORD_ARM, PART.SWORD_ARM, PART.SWORD_ARM]))
	_expect(errs, h_hat["words"] == hat.moment_lines[0].line, "[③ 모자 뜻] 모자 셋 판이 1번 줄이 아님: %s" % h_hat["words"])
	_expect(errs, h_arm["words"] == _success_text(hat), "[③ 모자 뜻] 팔 셋 판이 success_line이 아님: %s" % h_arm["words"])
	_expect(errs, h_hat["score"] == h_arm["score"], "[③ 모자 뜻] 충족도가 다르다(%d / %d)" % [h_hat["score"], h_arm["score"]])


## ④ 구간 — 0점 · 반쯤 · 덤 놓침 · reaction_words의 줄 셋.
func _check_bands(errs: Array[String]) -> void:
	var feather := _load_copy(FEATHER_PATH)
	var zero := _settle(feather, _rec([_s._attack(3.0, AR.GRAZE, PART.SWORD_ARM)], DT.EndReason.TIME_UP))
	var fail_text: String = feather.fail_line if feather.fail_line != "" else Settlement.REACTION_NONE
	_expect(errs, int(zero["score"]) <= 0 and zero["words"] == fail_text and not zero["result"].has("moment_line"), "[④ 0점] 0점이 fail_line이 아니거나 순간 줄이 실림")
	var spread := _load_copy(SPREAD_PATH)
	var partial := _settle(spread, _rec(_grazes([PART.TORSO, PART.SWORD_ARM, PART.LEGS]) + [_s._attack(20.0, AR.HIT, PART.HEAD)]))
	_expect(errs, partial["words"] == spread.moment_lines[2].line, "[④ 반쯤] 세 곳 스침 → 얼굴 유효타가 3번 줄이 아님: %s (충족도 %d)" % [partial["words"], int(partial["score"])])
	# 덤을 놓쳐 반쯤이 된 판은 순간 줄을 싣지 않는다(5352).
	var extra := _load_copy(EXTRA_PATH)
	if extra.extra_order != null:
		var marked := Array(extra.moment_lines)
		marked.append(_line(MomentLine.Moment.PARRIED, MomentLine.Band.PARTIAL, "가"))
		extra.moment_lines = _lines(marked)
		# 덤을 맞음 금지 -40으로 바꿔 한 번 맞으면 반쯤 구간이 되게 — 사본이라 원본은 그대로.
		extra.extra_order.modifier.kind = ForbidCondition.Kind.TOUCHED
		extra.extra_order.modifier.penalty_per = 40
		var day := _day_of(extra, _economy())
		day.take_extra()
		day.accept()
		var events: Array = [_s._strike(3.0, SR.PARRIED), _s._strike(5.0, SR.GRAZE, {"posture_loss": 1}), _s._attack(20.0, AR.HIT, PART.TORSO)]
		day.finish_duel(_rec(events))
		var out := day.last_result()
		var floor_score := _economy().tip_floor
		_expect(errs, String(out.get("extra_state", "")) == "missed" and int(out["score"]) > 0 and int(out["score"]) <= floor_score, "[④ 덤] 덤 놓침의 반쯤 구간이 안 만들어짐: %s %d" % [String(out.get("extra_state", "")), int(out["score"])])
		_expect(errs, not out.has("moment_line"), "[④ 덤] 덤을 놓친 반쯤 판에 순간 줄이 실림")
		print("INFO T592 덤 판 extra_state %s 충족도 %d" % [String(out.get("extra_state", "")), int(out["score"])])
	# reaction_words: moment_line이 있으면 그것이 먼저, 빈 글이면 옛 길, 0점에 실려도 함수는 그대로 돌려준다.
	var base := {"score": 100, "success_line": "S", "fail_line": "F", "partial_line": "P"}
	var with_moment := base.duplicate()
	with_moment["moment_line"] = "M"
	_expect(errs, Settlement.reaction_words(with_moment, 70) == "M", "[④ 고르기] moment_line이 먼저가 아님")
	var empty_moment := base.duplicate()
	empty_moment["moment_line"] = ""
	_expect(errs, Settlement.reaction_words(empty_moment, 70) == "S", "[④ 고르기] 빈 moment_line이 옛 길로 안 감")
	var zero_moment := {"score": 0, "fail_line": "F", "moment_line": "M"}
	_expect(errs, Settlement.reaction_words(zero_moment, 70) == "M", "[④ 고르기] 0점에 실린 줄을 함수가 안 돌려줌(D1이 안 싣는 것과 별개)")


# ================================================================ T593

func t593_data_rules() -> String:
	var errs: Array[String] = []
	var all: Array[Commission] = []
	all.append_array(CommissionLibrary.load_tree(COMMISSION_DIR))
	all.append_array(CommissionLibrary.load_tree(TRIAL_DIR))
	var font := _reaction_font()
	var real_seen: Array[String] = []
	var first_lines: Array = []
	var gown_lines: Array = []
	var seen := 0
	for c in all:
		if c.moment_lines.is_empty():
			continue
		seen += 1
		var stem := c.resource_path.get_file().get_basename()
		if c.resource_path.begins_with(COMMISSION_DIR):
			real_seen.append(stem)
		for p in _rule_problems(c, font):
			errs.append("[%s] %s" % [stem, p])
		var names: Array[String] = []
		var longest := 0
		var tallest := 0.0
		for m in c.moment_lines:
			names.append(m.key_name())
			longest = maxi(longest, m.line.length())
			tallest = maxf(tallest, font.get_multiline_string_size(m.line, HORIZONTAL_ALIGNMENT_LEFT, REACTION_WIDTH, 20).y)
		print("INFO T593 %s 열쇠 %s 가장 긴 줄 %d자 셈 높이 %.0f" % [stem, ",".join(names), longest, tallest])
		if stem == "first_blood":
			first_lines = _flatten(c)
		elif stem == "first_blood_pre_gown":
			gown_lines = _flatten(c)
	real_seen.sort()
	var expected := REAL_TABLE.duplicate()
	expected.sort()
	_expect(errs, real_seen == expected, "[표] 칸이 있는 진짜 판이 표와 다르다: %s" % ",".join(real_seen))
	_expect(errs, first_lines == gown_lines and not first_lines.is_empty(), "[사본] first_blood_pre_gown의 줄이 first_blood와 다르다")
	_expect(errs, seen >= 7, "[판] 칸이 있는 판이 %d개뿐(진짜 넷 + 시험 셋)" % seen)
	# 반증: 규칙이 실제로 걸리는가
	var feather := _load_copy(FEATHER_PATH)
	var three := _load_copy(FEATHER_PATH)
	three.moment_lines[0].line = "가나다라마바사 ".repeat(8)
	_expect(errs, not _rule_problems(three, font).is_empty(), "[반증] 길고 높은 줄이 안 걸림")
	var money := _load_copy(FIRST_PATH)
	money.moment_lines[0].line = "그자 칼이 옷깃 하나 못 스쳤소. 더 얹어 드리겠소."
	_expect(errs, not _rule_problems(money, font).is_empty(), "[반증] UNTOUCHED 줄의 '더 얹'이 안 걸림")
	var wrong := _load_copy(FEATHER_PATH)
	wrong.moment_lines = _lines([_line(MomentLine.Moment.FELL_GUARDING, MomentLine.Band.SUCCESS, "막다가 맞으신 걸로 보였대요.")])
	_expect(errs, not _rule_problems(wrong, font).is_empty(), "[반증] 깃털 판의 FELL_GUARDING이 안 걸림")
	var first_big := _load_copy(HAT_PATH)
	var reorder := Array(first_big.moment_lines)
	reorder.reverse()
	first_big.moment_lines = _lines(reorder)
	_expect(errs, not _rule_problems(first_big, font).is_empty(), "[반증] 가산 판의 첫 줄이 BIG_FINISH인데 안 걸림")
	_expect(errs, not feather.moment_lines.is_empty(), "[반증] 깃털 판의 칸이 비었다")
	var touch_wrong := _load_copy(FEATHER_PATH)
	touch_wrong.moment_lines = _lines([_line(MomentLine.Moment.FIRST_TOUCH_MISSED, MomentLine.Band.SUCCESS, "첫 칼이 어긋났다더군.")])
	_expect(errs, not _rule_problems(touch_wrong, font).is_empty(), "[반증] 깃털 판의 FIRST_TOUCH_MISSED가 안 걸림")
	var ledger := _load_copy("res://data/commissions/variants/washer_ledger.tres")
	ledger.moment_lines[1].count = 8
	_expect(errs, not _rule_problems(ledger, font).is_empty(), "[반증] 받아 주기 판의 UNTOUCHED count 8이 안 걸림(5543)")
	var straw := _load_copy("res://data/commissions/variants/straw_credit.tres")
	straw.moment_lines[1].key = MomentLine.Moment.BIG_FINISH
	_expect(errs, not _rule_problems(straw, font).is_empty(), "[반증] 무장 해제 판의 BIG_FINISH가 안 걸림(5542)")
	return _result(errs)


func _flatten(c: Commission) -> Array:
	var out: Array = []
	for m in c.moment_lines:
		out.append([int(m.key), int(m.band), int(m.part), m.count, m.line])
	return out


## 정산 화면을 띄워 Reaction 라벨의 글꼴을 얻는다(헤드리스의 Label 크기는 안 믿는다).
func _reaction_font() -> Font:
	if _font != null:
		return _font
	var c: Commission = _d._fixed_commission("갑", 45, 25, 100)
	var day := _day_of(c, _economy())
	_fight(day, _hat_finish([PART.HAT]))
	var screen: Node = _d._spawn_screen(Session.SETTLEMENT_PATH, day)
	var label := screen.find_child("Reaction", true, false) as Label
	_font = label.get_theme_font("font")
	screen.free()
	return _font


## D4의 규칙 어김 목록(빈 목록이 통과).
func _rule_problems(c: Commission, font: Font) -> Array[String]:
	var out: Array[String] = []
	var seen_keys := {}
	var first_success := -1
	for i in c.moment_lines.size():
		var m: MomentLine = c.moment_lines[i]
		var tag := "줄 %d(%s)" % [i + 1, m.key_name()]
		if m.line == "":
			out.append("%s: 비었다" % tag)
		if m.line.length() > ClientLines.SETTLE_MAX:
			out.append("%s: %d자(상한 %d)" % [tag, m.line.length(), ClientLines.SETTLE_MAX])
		for bad in ClientLines.FORBIDDEN:
			if m.line.contains(bad):
				out.append("%s: 금지 글자 '%s'" % [tag, bad])
		if m.line.contains("뜻대로"):
			out.append("%s: '뜻대로' 낱말" % tag)
		if font.get_multiline_string_size(m.line, HORIZONTAL_ALIGNMENT_LEFT, REACTION_WIDTH, 20).y > REACTION_MAX:
			out.append("%s: 정산 말풍선에서 두 줄을 넘는다" % tag)
		if font.get_multiline_string_size("「%s」" % m.line, HORIZONTAL_ALIGNMENT_LEFT, PRACTICE_WIDTH, 20).y > REACTION_MAX:
			out.append("%s: 연습 결과판에서 두 줄을 넘는다" % tag)
		var dup_key := "%d/%d/%d" % [int(m.key), int(m.band), int(m.part) if m.key == MomentLine.Moment.ONLY_PART else -1]
		if seen_keys.has(dup_key):
			out.append("%s: (열쇠, 구간, 부위)가 겹친다" % tag)
		seen_keys[dup_key] = true
		_key_pairing(c, m, tag, out)
		var money := false
		for w in MONEY_WORDS:
			if m.line.contains(w):
				money = true
		if m.key == MomentLine.Moment.INTENT_DONE and not money:
			out.append("%s: '더 줌' 낱말이 없다" % tag)
		if m.key != MomentLine.Moment.INTENT_DONE and money:
			out.append("%s: 가산이 안 선 줄에 '더 줌' 낱말이 있다" % tag)
		if m.band == MomentLine.Band.PARTIAL and m.line.contains("팁"):
			out.append("%s: 반쯤 줄에 '팁'" % tag)
		if m.band == MomentLine.Band.SUCCESS and first_success < 0:
			first_success = i
	if c.intent != null:
		if first_success < 0 or (c.moment_lines[first_success] as MomentLine).key != MomentLine.Moment.INTENT_DONE:
			out.append("가산 판의 첫 SUCCESS 줄이 INTENT_DONE이 아니다")
	return out


func _key_pairing(c: Commission, m: MomentLine, tag: String, out: Array[String]) -> void:
	match m.key:
		MomentLine.Moment.INTENT_DONE, MomentLine.Moment.INTENT_KEPT_LOW:
			if c.intent == null:
				out.append("%s: 판에 뜻(intent)이 없다" % tag)
			if m.key == MomentLine.Moment.INTENT_DONE and m.band != MomentLine.Band.SUCCESS:
				out.append("%s: INTENT_DONE은 SUCCESS 구간" % tag)
			if m.key == MomentLine.Moment.INTENT_KEPT_LOW and m.band != MomentLine.Band.PARTIAL:
				out.append("%s: INTENT_KEPT_LOW는 PARTIAL 구간" % tag)
		MomentLine.Moment.ONLY_PART:
			var target := -1
			for cond in c.conditions:
				if cond is TargetPartCondition:
					target = (cond as TargetPartCondition).target_part
			if target != int(m.part):
				out.append("%s: 부위가 판의 지정 부위와 다르다" % tag)
		MomentLine.Moment.BIG_FINISH:
			if _big_count(c.opponent) < 1:
				out.append("%s: 상대에게 큰 칼질이 없다" % tag)
			for cond in c.conditions:
				if cond is DisarmCondition:
					out.append("%s: 무장 해제 판의 BIG_FINISH는 SUCCESS에서 설 수 없다(5542)" % tag)
		MomentLine.Moment.UNTOUCHED:
			# 받아 주기 · 끌어내기 판은 받아낼 만큼만 막은 최소 기록에서 UNTOUCHED가 서면 옛 정산 시험이 깨진다(5543).
			for cond in c.conditions:
				if cond is HoldCondition and m.count <= (cond as HoldCondition).blocks_needed:
					out.append("%s: UNTOUCHED count가 받아낼 수 이하(5543)" % tag)
				if cond is ProvokeCondition and m.count <= (cond as ProvokeCondition).count:
					out.append("%s: UNTOUCHED count가 받아낼 수 이하(5543)" % tag)
		MomentLine.Moment.FELL_GUARDING, MomentLine.Moment.FELL_ATTACKING:
			var throws := false
			for cond in c.conditions:
				if cond is ThrowUndetectedCondition:
					throws = true
			if not throws:
				out.append("%s: 져 주기 판이 아니다" % tag)
		MomentLine.Moment.FIRST_TOUCH_MISSED:
			var touch_cond := false
			for cond in c.conditions:
				if cond is FirstBloodCondition and not (cond as FirstBloodCondition).first_touch_parts.is_empty():
					touch_cond = true
			if not touch_cond:
				out.append("%s: 첫 닿음 판이 아니다" % tag)
			var miss_score := FirstBloodCondition.new().first_touch_miss_score
			for cond in c.conditions:
				if cond is FirstBloodCondition:
					miss_score = (cond as FirstBloodCondition).first_touch_miss_score
			if m.band != MomentLine.band_for(miss_score, _economy().tip_floor):
				out.append("%s: FIRST_TOUCH_MISSED는 그 판의 어긋난 점수(%d) 구간" % [tag, miss_score])


## 상대의 공격 · 버릇 반응 가운데 is_big인 것의 수.
func _big_count(opponent: OpponentData) -> int:
	if opponent == null:
		return 0
	var n := 0
	for atk in opponent.attacks:
		if atk != null and atk.is_big:
			n += 1
	for habit in opponent.habits:
		if habit == null:
			continue
		for prop: Dictionary in habit.get_property_list():
			var value: Variant = habit.get(String(prop["name"]))
			if value is AttackData and value.is_big:
				n += 1
			elif value is Array:
				for item: Variant in value:
					if item is AttackData and item.is_big:
						n += 1
	return n


# ================================================================ T594

func t594_screens() -> String:
	var errs: Array[String] = []
	_check_settlement(errs)
	_check_result_panel(errs)
	_check_longest(errs)
	_check_day_mode(errs)
	return _result(errs)


func _reaction_of(screen: Node) -> String:
	var label := screen.find_child("Reaction", true, false) as Label
	return label.text if label != null else ""


## ① 정산 화면의 말풍선.
func _check_settlement(errs: Array[String]) -> void:
	var feather := _load_copy(FEATHER_PATH)
	var day := _day_of(feather, _economy())
	_fight(day, _hat_finish([PART.HAT, PART.HAT, PART.HAT]))
	var screen: Node = _d._spawn_screen(Session.SETTLEMENT_PATH, day)
	_expect(errs, _reaction_of(screen) == feather.moment_lines[0].line, "[① 깃털] 말풍선이 1번 줄이 아님: %s" % _reaction_of(screen))
	screen.free()
	var bare := _load_copy(FEATHER_PATH)
	bare.moment_lines = []
	var bare_day := _day_of(bare, _economy())
	_fight(bare_day, _hat_finish([PART.HAT, PART.HAT, PART.HAT]))
	var bare_screen: Node = _d._spawn_screen(Session.SETTLEMENT_PATH, bare_day)
	_expect(errs, _reaction_of(bare_screen) == _success_text(bare), "[① 깃털] 칸 지운 사본의 말풍선이 success_line이 아님: %s" % _reaction_of(bare_screen))
	bare_screen.free()
	var hat := _load_copy(HAT_PATH)
	var hat_day := _day_of(hat, _economy())
	var result := _fight(hat_day, _hat_finish([PART.HAT, PART.HAT, PART.HAT]))
	var hat_screen: Node = _d._spawn_screen(Session.SETTLEMENT_PATH, hat_day)
	_expect(errs, _reaction_of(hat_screen) == hat.moment_lines[0].line, "[① 모자 뜻] 말풍선이 INTENT_DONE 줄이 아님: %s" % _reaction_of(hat_screen))
	_expect(errs, int(result.get("intent_tip", 0)) > 0 and Ui.all_text(hat_screen).contains("뜻대로 +%d" % int(result["intent_tip"])), "[① 모자 뜻] 팁 줄의 '뜻대로 +N'이 없음")
	hat_screen.free()


func _show(commission: Commission, record: DuelRecord, client_words := true) -> Dictionary:
	var core := DuelCore.new()
	core.record = record
	core.end_reason = DT.EndReason.OPPONENT_HIT
	var panel := ResultPanel.new()
	panel.show_client_words = client_words
	_tree.root.add_child(panel)
	panel.show_result(core, commission)
	var label := panel.get("_details") as Label
	var text := label.text
	var font := label.get_theme_font("font")
	var height := font.get_multiline_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, PRACTICE_WIDTH, 20).y
	panel.free()
	return {"text": text, "lines": text.split("\n").size(), "height": height}


## ② 연습의 결과판.
func _check_result_panel(errs: Array[String]) -> void:
	var hat := _load_copy(HAT_PATH)
	var record := _hat_finish([PART.HAT, PART.HAT, PART.HAT])
	var with_words := _show(hat, record)
	var quoted := "「%s」" % hat.moment_lines[0].line
	_expect(errs, String(with_words["text"]).contains(quoted), "[② 결과판] 내역에 손님의 말 한 줄이 없음: %s" % String(with_words["text"]).replace("\n", " / "))
	_expect(errs, float(with_words["height"]) <= DETAIL_HEIGHT, "[② 결과판] 내역 높이 %.0f가 %.0f를 넘음" % [float(with_words["height"]), DETAIL_HEIGHT])
	var silent := _show(hat, record, false)
	_expect(errs, not String(silent["text"]).contains("「"), "[② 결과판] show_client_words가 거짓인데 말이 보임")
	var bare := _load_copy(HAT_PATH)
	bare.moment_lines = []
	var plain := _show(bare, record)
	_expect(errs, int(plain["lines"]) == int(silent["lines"]) and int(with_words["lines"]) == int(plain["lines"]) + 1, "[② 결과판] 칸 지운 사본의 줄 수가 R13d의 줄 수와 다르다(%d / %d / %d)" % [int(with_words["lines"]), int(plain["lines"]), int(silent["lines"])])


## ③ 여섯 판의 가장 긴 내역도 결과판에 들어간다.
func _check_longest(errs: Array[String]) -> void:
	var cases := {
		FEATHER_PATH: _hat_finish([PART.HAT, PART.HAT, PART.HAT]),
		FIRST_PATH: _first_rec([SR.BLOCKED, SR.BLOCKED, SR.BLOCKED]),
		THROW_PATH: _throw_rec(SIT.WRONG_GUARD),
		HAT_PATH: _hat_finish([PART.HAT, PART.HAT, PART.HAT]),
		SPREAD_PATH: _rec(_grazes([PART.TORSO, PART.SWORD_ARM, PART.LEGS]) + [_s._attack(20.0, AR.HIT, PART.TORSO)]),
		BIG_PATH: _big_rec(PART.SWORD_ARM),
	}
	for path: String in cases:
		var shown := _show(_load_copy(path), cases[path] as DuelRecord)
		_expect(errs, float(shown["height"]) <= DETAIL_HEIGHT, "[③ %s] 결과판 내역 높이 %.0f가 %.0f를 넘음" % [path.get_file().get_basename(), float(shown["height"]), DETAIL_HEIGHT])


## ④ 하루 모드의 결투 씬은 손님의 말을 끈다(정산이 말한다). 연습은 켠다.
func _check_day_mode(errs: Array[String]) -> void:
	var day := _day_of(_load_copy(FEATHER_PATH), _economy())
	day.accept()
	var duel: Node = (load(DUEL_PATH) as PackedScene).instantiate()
	duel.set("day", day)
	duel.set("mouse_aim_enabled", false)
	duel.set("rng_seed", 1)
	_tree.root.add_child(duel)
	var day_panel := duel.get_node("ResultPanel") as ResultPanel
	_expect(errs, day_panel != null and not day_panel.show_client_words, "[④ 하루 모드] show_client_words가 꺼져 있지 않다")
	duel.free()
	var practice: Node = (load(DUEL_PATH) as PackedScene).instantiate()
	practice.set("mouse_aim_enabled", false)
	practice.set("rng_seed", 1)
	_tree.root.add_child(practice)
	var practice_panel := practice.get_node("ResultPanel") as ResultPanel
	_expect(errs, practice_panel != null and practice_panel.show_client_words, "[④ 연습] show_client_words가 켜져 있지 않다")
	practice.free()
