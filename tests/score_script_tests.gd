extends RefCounted
## T490: 대본 채점(계획 Q01 D10). 채점은 DuelRecord의 순수 함수라서, 새 의뢰의 "해냄 · 실수" 두 대본을 손으로 지은 기록으로 채점한다.
## 줄마다 (의뢰, 대본, 이벤트 열, 끝 사유, 띠, 끝나는가). 띠는 조건 코드를 읽어 손으로 셈한 값이다(셈은 계획 Q01 작업 0 기록).
## "끝나는가"가 참이면 이벤트를 하나씩 더하며 조건의 check_end가 마지막 이벤트에서 처음 비지 않아야 하고, 거짓이면 끝까지 비어야 한다.
## 로드한 자원은 고치지 않는다.

const DT := preload("res://scripts/duel/duel_types.gd")

const AR := DT.AttackResult
const SR := DT.StrikeResult
const PART := DT.Part
const HAND := DT.Part.SWORD_HAND

const CHAINS := "res://data/commissions/chains/"
const VARIANTS := "res://data/commissions/variants/"
const STORY := "res://data/commissions/story/"
const THROW_PATH := "res://data/commissions/throw_match.tres"
const TRIALS := "res://data/trials/"
const ROW_COUNT := 208
const KIND_COUNT := 10


func list(_tree: SceneTree) -> Array:
	return [
		{"id": "T490", "name": "대본 채점: 의뢰 예순아홉 × (해냄 · 실수 · 차례 어김 · 종의 앞뒤 · 버릇 받아냄) — 점수 띠와 판이 끝나는 이벤트, 조건 타입 열", "fn": t490_score_scripts},
	]


func cleanup() -> void:
	pass


func t490_score_scripts() -> String:
	var errs: Array[String] = []
	var rows := _rows()
	_expect(errs, rows.size() == ROW_COUNT, "대본 줄 %d개, 기대 %d" % [rows.size(), ROW_COUNT])
	var kinds := {}
	for row in rows:
		var path: String = row["path"]
		var label := "%s · %s" % [path.get_file().get_basename(), row["script"]]
		var commission := load(path) as Commission
		if commission == null:
			errs.append("[%s] 의뢰를 읽지 못했다" % label)
			continue
		for condition in commission.conditions:
			kinds[_kind(condition)] = true
		for condition in commission.modifiers:
			kinds[_kind(condition)] = true
		var events: Array = row["events"]
		var score := commission.evaluate(_record(events, events.size(), int(row["reason"]), float(row["elapsed"])))
		_expect(errs, score >= int(row["lo"]) and score <= int(row["hi"]),
			"[%s] 점수 %d가 띠 [%d, %d] 밖" % [label, score, int(row["lo"]), int(row["hi"])])
		var first_end := -1
		for k in range(1, events.size() + 1):
			if _check_end(commission, _record(events, k, DT.EndReason.NONE, float((events[k - 1] as Dictionary)["t"]))) != "":
				first_end = k
				break
		if bool(row["ends"]):
			_expect(errs, first_end == events.size(), "[%s] check_end가 처음 서는 이벤트 %d번째, 기대 마지막(%d번째)" % [label, first_end, events.size()])
		else:
			_expect(errs, first_end == -1, "[%s] 끝나지 않는 대본인데 check_end가 %d번째에 섬" % [label, first_end])
	_expect(errs, kinds.size() == KIND_COUNT, "조건 타입 %d개만 덮음(기대 %d): %s" % [kinds.size(), KIND_COUNT, str(kinds.keys())])
	return "OK" if errs.is_empty() else " / ".join(errs)


func _expect(errs: Array[String], cond: bool, msg: String) -> void:
	if not cond:
		errs.append(msg)


# ================================================================ 대본 줄

func _row(path: String, script: String, events: Array, reason: int, lo: int, hi: int, ends: bool, elapsed := -1.0) -> Dictionary:
	var last_t: float = (events[events.size() - 1] as Dictionary)["t"]
	return {"path": path, "script": script, "events": events, "reason": reason, "lo": lo, "hi": hi, "ends": ends,
		"elapsed": elapsed if elapsed >= 0.0 else last_t + 1.0}


func _rows() -> Array[Dictionary]:
	var win := DT.EndReason.CONDITION
	var timeout := DT.EndReason.TIME_UP
	var rows: Array[Dictionary] = []
	# 몸통 지정(스침도 본다 — 다른 부위 스침 -10, 다른 부위 유효타 -30)
	rows.append(_row(CHAINS + "masterpiece_1.tres", "해냄",
		[_attack(5.0, AR.GRAZE, PART.TORSO), _attack(9.0, AR.HIT, PART.TORSO)], win, 100, 100, true))
	rows.append(_row(CHAINS + "masterpiece_1.tres", "실수",
		[_attack(4.0, AR.GRAZE, PART.SWORD_ARM), _attack(6.0, AR.GRAZE, PART.SWORD_ARM), _attack(9.0, AR.HIT, PART.HEAD), _attack(13.0, AR.HIT, PART.TORSO)],
		win, 50, 50, true))
	# 받아 주기(받아냄 8, 먼저 댄 칼 -45)
	var held: Array = []
	for i in 8:
		held.append(_strike(3.0 + 2.0 * i, SR.BLOCKED))
	held.append(_attack(20.0, AR.HIT, PART.TORSO))
	rows.append(_row(CHAINS + "masterpiece_2.tres", "해냄", held, win, 100, 100, true))
	var rash: Array = [_strike(3.0, SR.BLOCKED), _attack(4.0, AR.GRAZE, PART.TORSO)]
	for i in 7:
		rash.append(_strike(6.0 + 2.0 * i, SR.BLOCKED))
	rash.append(_attack(21.0, AR.HIT, PART.TORSO))
	rows.append(_row(CHAINS + "masterpiece_2.tres", "실수", rash, win, 55, 55, true))
	# 대련(무너뜨림 셋, 부분 점수 0 · 25 · 50)
	rows.append(_row(CHAINS + "masterpiece_3.tres", "해냄",
		[_attack(2.0, AR.GRAZE, PART.HEAD), _stagger(5.0), _attack(6.0, AR.GRAZE, PART.TORSO), _stagger(12.0), _stagger(19.0)], win, 100, 100, true))
	rows.append(_row(CHAINS + "masterpiece_3.tres", "실수",
		[_stagger(5.0), _attack(7.0, AR.BLOCKED, PART.TORSO), _stagger(12.0)], timeout, 50, 50, false))
	# 무장 해제(셋, 틈마다 손 예비 0.70 · 여유 0.5, 부분 점수 0 · 20 · 40)
	var disarm_ok: Array = []
	for t: float in [5.0, 12.0, 19.0]:
		disarm_ok.append_array(_gap(t, 1.5, AR.GRAZE))
	rows.append(_row(CHAINS + "wedding_1.tres", "해냄", disarm_ok, win, 100, 100, true))
	var disarm_bad: Array = []
	disarm_bad.append_array(_gap(5.0, 1.0, AR.GRAZE))
	disarm_bad.append_array(_gap(12.0, 1.5, AR.GRAZE))
	disarm_bad.append_array(_gap(19.0, 1.5, AR.BLOCKED))
	rows.append(_row(CHAINS + "wedding_1.tres", "실수", disarm_bad, timeout, 20, 20, false))
	# 짧은 틈(여유 0.3 < 0.5) 하나 + 열린 틈 셋: 칼을 다 쳐낸 판에서 -10(R08g)
	var disarm_short: Array = []
	disarm_short.append_array(_gap(2.0, 1.0, AR.GRAZE))
	for t: float in [8.0, 15.0, 22.0]:
		disarm_short.append_array(_gap(t, 1.5, AR.GRAZE))
	rows.append(_row(CHAINS + "wedding_1.tres", "짧은 틈", disarm_short, win, 90, 90, true))
	# 첫 피(기본 값: 몸 부위 만점 100, 머리 40)
	rows.append(_row(CHAINS + "wedding_2.tres", "해냄",
		[_attack(6.0, AR.GRAZE, PART.TORSO), _attack(10.0, AR.HIT, PART.TORSO)], win, 100, 100, true))
	rows.append(_row(CHAINS + "wedding_2.tres", "실수",
		[_attack(4.0, AR.BLOCKED, PART.TORSO), _attack(9.0, AR.HIT, PART.HEAD)], win, 40, 40, true))
	# 모자 지정(유효타만 본다 — 스침 0, 다른 부위 유효타 -30)
	rows.append(_row(CHAINS + "wedding_3.tres", "해냄",
		[_attack(5.0, AR.GRAZE, PART.HEAD), _attack(9.0, AR.HIT, PART.HAT)], win, 100, 100, true))
	rows.append(_row(CHAINS + "wedding_3.tres", "실수",
		[_attack(5.0, AR.HIT, PART.HEAD), _attack(8.0, AR.HIT, PART.TORSO)], timeout, 0, 0, false))
	rows.append(_row(VARIANTS + "draper_awning.tres", "해냄",
		[_attack(4.0, AR.BLOCKED, PART.TORSO), _attack(9.0, AR.HIT, PART.LEGS)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "draper_awning.tres", "실수",
		[_attack(4.0, AR.GRAZE, PART.TORSO), _attack(8.0, AR.GRAZE, PART.SWORD_ARM)], timeout, 0, 0, false))
	# 칼 든 손 지정(유효타만 본다)
	rows.append(_row(VARIANTS + "bet_hand.tres", "해냄",
		[_attack(5.0, AR.GRAZE, PART.TORSO), _attack(9.0, AR.HIT, PART.SWORD_HAND)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "bet_hand.tres", "실수",
		[_attack(5.0, AR.HIT, PART.TORSO), _attack(9.0, AR.HIT, PART.SWORD_HAND)], win, 70, 70, true))
	# 100의 새 의뢰(결정 2795): 몸통 지정(유효타만 본다)
	rows.append(_row(VARIANTS + "dance_dawn.tres", "해냄",
		[_attack(5.0, AR.GRAZE, PART.SWORD_ARM), _attack(9.0, AR.HIT, PART.TORSO)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "dance_dawn.tres", "실수",
		[_attack(5.0, AR.HIT, PART.LEGS), _attack(9.0, AR.HIT, PART.TORSO)], win, 70, 70, true))
	# 104의 새 의뢰(결정 2837): 다리 지정(유효타만 본다)
	rows.append(_row(VARIANTS + "draper_proxy.tres", "해냄",
		[_attack(5.0, AR.GRAZE, PART.SWORD_ARM), _attack(9.0, AR.HIT, PART.LEGS)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "draper_proxy.tres", "실수",
		[_attack(5.0, AR.HIT, PART.TORSO), _attack(9.0, AR.HIT, PART.LEGS)], win, 70, 70, true))
	# 109의 새 의뢰(결정 2897): 칼 든 팔 지정(유효타만 본다)
	rows.append(_row(VARIANTS + "bet_witness.tres", "해냄",
		[_attack(5.0, AR.GRAZE, PART.LEGS), _attack(9.0, AR.HIT, PART.SWORD_ARM)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "bet_witness.tres", "실수",
		[_attack(5.0, AR.HIT, PART.TORSO), _attack(9.0, AR.HIT, PART.SWORD_ARM)], win, 70, 70, true))
	# 101의 6장 의뢰 둘(결정 2805 · 2807): circuit_adele는 relic_3의 몸통 지정(유효타만, 다른 부위 유효타 -30)과 같은 사건 · 띠, circuit_prudenza는 다리 지정에 스침 -10 · 유효타 -30.
	rows.append(_row(STORY + "circuit_adele.tres", "해냄",
		[_attack(5.0, AR.GRAZE, PART.HEAD), _attack(9.0, AR.HIT, PART.TORSO)], win, 100, 100, true))
	rows.append(_row(STORY + "circuit_adele.tres", "실수",
		[_attack(5.0, AR.HIT, PART.HEAD), _attack(9.0, AR.HIT, PART.TORSO)], win, 70, 70, true))
	rows.append(_row(STORY + "circuit_prudenza.tres", "해냄",
		[_attack(5.0, AR.GRAZE, PART.LEGS), _attack(9.0, AR.HIT, PART.LEGS)], win, 100, 100, true))
	rows.append(_row(STORY + "circuit_prudenza.tres", "실수",
		[_attack(5.0, AR.GRAZE, PART.TORSO), _attack(9.0, AR.HIT, PART.LEGS)], win, 90, 90, true))
	# 105의 7장 의뢰 둘(결정 2846 · 2848): purse_nella는 washer_ledger의 받아 주기(8합 · 먼저 댄 칼 35), purse_tomaso는 physician_1의 대련(세 번 · 무너진 상대를 치면 실패)과 같은 칸이라 같은 대본 · 띠.
	rows.append(_row(STORY + "purse_nella.tres", "해냄", held, win, 100, 100, true))
	rows.append(_row(STORY + "purse_nella.tres", "실수", rash, win, 65, 65, true))
	rows.append(_row(STORY + "purse_tomaso.tres", "해냄",
		[_attack(2.0, AR.GRAZE, PART.HEAD), _stagger(5.0), _attack(6.0, AR.GRAZE, PART.TORSO), _stagger(12.0), _stagger(19.0)], win, 100, 100, true))
	rows.append(_row(STORY + "purse_tomaso.tres", "실수",
		[_stagger(5.0), _attack(7.0, AR.BLOCKED, PART.TORSO), _stagger(12.0)], timeout, 50, 50, false))
	# 087의 새 의뢰 여덟: 조건 칸이 본뜬 의뢰와 같아 같은 대본을 경로만 바꿔 쓴다(결정 2515). 띠도 본뜬 줄과 같다.
	var first_ok: Array = [_attack(6.0, AR.GRAZE, PART.TORSO), _attack(10.0, AR.HIT, PART.TORSO)]
	var first_bad: Array = [_attack(4.0, AR.BLOCKED, PART.TORSO), _attack(9.0, AR.HIT, PART.HEAD)]
	for path: String in [CHAINS + "relic_1.tres", CHAINS + "physician_3.tres", VARIANTS + "customs_dice.tres"]:
		rows.append(_row(path, "해냄", first_ok, win, 100, 100, true))
		rows.append(_row(path, "실수", first_bad, win, 40, 40, true))
	# 110의 8장 의뢰 둘(결정 2904 · 2906): league_serafina는 bet_witness의 칼 든 팔 지정(유효타만, 다른 부위 유효타 -30), league_leandro는 first_ok · first_bad(첫 피 — 몸 100, 머리 40)와 같은 사건 · 띠.
	rows.append(_row(STORY + "league_serafina.tres", "해냄",
		[_attack(5.0, AR.GRAZE, PART.LEGS), _attack(9.0, AR.HIT, PART.SWORD_ARM)], win, 100, 100, true))
	rows.append(_row(STORY + "league_serafina.tres", "실수",
		[_attack(5.0, AR.HIT, PART.TORSO), _attack(9.0, AR.HIT, PART.SWORD_ARM)], win, 70, 70, true))
	rows.append(_row(STORY + "league_leandro.tres", "해냄", first_ok, win, 100, 100, true))
	rows.append(_row(STORY + "league_leandro.tres", "실수", first_bad, win, 40, 40, true))
	rows.append(_row(CHAINS + "relic_2.tres", "해냄", held, win, 100, 100, true))
	rows.append(_row(CHAINS + "relic_2.tres", "실수", rash, win, 55, 55, true))
	# 096d2의 한 갈래 사본(결정 2600): 조건 칸이 blocks_needed 6 · early_touch_penalty 55라 같은 사건을 경로만 바꿔 쓰고 실수 띠는 100 - 55 = 45.
	rows.append(_row(VARIANTS + "milliner_hold_s1_done.tres", "해냄", held, win, 100, 100, true))
	rows.append(_row(VARIANTS + "milliner_hold_s1_done.tres", "실수", rash, win, 45, 45, true))
	# 102의 같은 판 S2(결정 2817): milliner_hold_s2는 milliner_hold_s1_done의 사건 · 띠(100 / 45)를 경로만 바꿔 쓴다. before 셋과 112b의 막 사본 둘(milliner_hold_s2_pre_mask · first_blood_usurer_s2_pre_exam)은 글까지 same_as와 같아 줄이 없다.
	rows.append(_row(VARIANTS + "milliner_hold_s2.tres", "해냄", held, win, 100, 100, true))
	rows.append(_row(VARIANTS + "milliner_hold_s2.tres", "실수", rash, win, 45, 45, true))
	# 112b 2943의 clara_mask_s2(머리 지정 · hit_penalty 30 · graze_penalty 0): 해냄은 머리 유효타 한 번, 실수는 몸통 유효타 뒤 머리.
	rows.append(_row(VARIANTS + "clara_mask_s2.tres", "해냄", [_attack(9.0, AR.HIT, PART.HEAD)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "clara_mask_s2.tres", "실수", [_attack(5.0, AR.HIT, PART.TORSO), _attack(9.0, AR.HIT, PART.HEAD)], win, 70, 70, true))
	# 몸통 지정, 유효타만 본다(다른 부위 유효타 -30)
	rows.append(_row(CHAINS + "relic_3.tres", "해냄",
		[_attack(5.0, AR.GRAZE, PART.HEAD), _attack(9.0, AR.HIT, PART.TORSO)], win, 100, 100, true))
	rows.append(_row(CHAINS + "relic_3.tres", "실수",
		[_attack(5.0, AR.HIT, PART.HEAD), _attack(9.0, AR.HIT, PART.TORSO)], win, 70, 70, true))
	rows.append(_row(CHAINS + "relic_4.tres", "해냄", disarm_ok, win, 100, 100, true))
	rows.append(_row(CHAINS + "relic_4.tres", "실수", disarm_bad, timeout, 20, 20, false))
	var disarm_shorts: Array = []
	for t: float in [2.0, 5.0, 8.0]:
		disarm_shorts.append_array(_gap(t, 1.0, AR.GRAZE))
	for t: float in [12.0, 19.0, 26.0]:
		disarm_shorts.append_array(_gap(t, 1.5, AR.GRAZE))
	rows.append(_row(CHAINS + "relic_4.tres", "짧은 틈 셋", disarm_shorts, win, 75, 75, true))
	rows.append(_row(CHAINS + "physician_1.tres", "해냄",
		[_attack(2.0, AR.GRAZE, PART.HEAD), _stagger(5.0), _attack(6.0, AR.GRAZE, PART.TORSO), _stagger(12.0), _stagger(19.0)], win, 100, 100, true))
	rows.append(_row(CHAINS + "physician_1.tres", "실수",
		[_stagger(5.0), _attack(7.0, AR.BLOCKED, PART.TORSO), _stagger(12.0)], timeout, 50, 50, false))
	rows.append(_row(CHAINS + "physician_2.tres", "해냄",
		[_attack(5.0, AR.GRAZE, PART.TORSO), _attack(9.0, AR.HIT, PART.TORSO)], win, 100, 100, true))
	rows.append(_row(CHAINS + "physician_2.tres", "실수",
		[_attack(4.0, AR.GRAZE, PART.SWORD_ARM), _attack(6.0, AR.GRAZE, PART.SWORD_ARM), _attack(9.0, AR.HIT, PART.HEAD), _attack(13.0, AR.HIT, PART.TORSO)],
		win, 50, 50, true))
	# 096의 foe 사본(결정 2540): 조건 칸이 S0과 같아(유효타만 본다, 다른 부위 유효타 -30) 대본을 새로 짓는다. failed 사본은 같은 단위라 두지 않는다.
	rows.append(_row(VARIANTS + "draper_apron_s1_kept.tres", "해냄",
		[_attack(5.0, AR.GRAZE, PART.HEAD), _attack(9.0, AR.HIT, PART.TORSO)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "draper_apron_s1_kept.tres", "실수",
		[_attack(5.0, AR.HIT, PART.SWORD_ARM), _attack(9.0, AR.HIT, PART.TORSO)], win, 70, 70, true))
	rows.append(_row(VARIANTS + "dance_shove_s1_done.tres", "해냄",
		[_attack(5.0, AR.GRAZE, PART.TORSO), _attack(9.0, AR.HIT, PART.SWORD_ARM)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "dance_shove_s1_done.tres", "실수",
		[_attack(5.0, AR.HIT, PART.TORSO), _attack(9.0, AR.HIT, PART.SWORD_ARM)], win, 70, 70, true))
	# 096b의 사본(결정 2553): 조건 칸이 S0과 같아 THROW_PATH · bet_hand 두 줄과 같은 사건을 경로만 바꿔 쓴다. failed 사본은 같은 단위라 두지 않는다.
	rows.append(_row(VARIANTS + "throw_bet_s1_kept.tres", "해냄",
		_throw_events(31, _strike(31.0, SR.HIT, {"situation": DT.Situation.WRONG_GUARD})), DT.EndReason.PLAYER_DEFEATED, 95, 95, false, 33.0))
	rows.append(_row(VARIANTS + "throw_bet_s1_kept.tres", "실수",
		_throw_events(17, _strike(17.0, SR.HIT, {"situation": DT.Situation.WRONG_GUARD})), DT.EndReason.PLAYER_DEFEATED, 65, 65, false, 18.0))
	rows.append(_row(VARIANTS + "usurer_hand_s1_done.tres", "해냄",
		[_attack(5.0, AR.GRAZE, PART.TORSO), _attack(9.0, AR.HIT, PART.SWORD_HAND)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "usurer_hand_s1_done.tres", "실수",
		[_attack(5.0, AR.HIT, PART.TORSO), _attack(9.0, AR.HIT, PART.SWORD_HAND)], win, 70, 70, true))
	# 096c2의 놀라움 둘(결정 2576): 조건 칸이 draper_apron · spar(= masterpiece_3)와 같아 같은 사건을 경로만 바꿔 쓴다.
	rows.append(_row(VARIANTS + "draper_belt.tres", "해냄",
		[_attack(5.0, AR.GRAZE, PART.HEAD), _attack(9.0, AR.HIT, PART.TORSO)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "draper_belt.tres", "실수",
		[_attack(5.0, AR.HIT, PART.SWORD_ARM), _attack(9.0, AR.HIT, PART.TORSO)], win, 70, 70, true))
	rows.append(_row(VARIANTS + "dance_hall.tres", "해냄",
		[_attack(2.0, AR.GRAZE, PART.HEAD), _stagger(5.0), _attack(6.0, AR.GRAZE, PART.TORSO), _stagger(12.0), _stagger(19.0)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "dance_hall.tres", "실수",
		[_stagger(5.0), _attack(7.0, AR.BLOCKED, PART.TORSO), _stagger(12.0)], timeout, 50, 50, false))
	# 096d의 같은 판 사본(결정 2587): legs_only_s1_kept는 draper_awning의 사건 · 띠(다리 유효타 100 / 시간 다 됨 0)를, first_blood_usurer_s1_kept는 first_ok · first_bad(100 / 40)를 경로만 바꿔 쓴다.
	rows.append(_row(VARIANTS + "legs_only_s1_kept.tres", "해냄",
		[_attack(4.0, AR.BLOCKED, PART.TORSO), _attack(9.0, AR.HIT, PART.LEGS)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "legs_only_s1_kept.tres", "실수",
		[_attack(4.0, AR.GRAZE, PART.TORSO), _attack(8.0, AR.GRAZE, PART.SWORD_ARM)], timeout, 0, 0, false))
	rows.append(_row(VARIANTS + "first_blood_usurer_s1_kept.tres", "해냄", first_ok, win, 100, 100, true))
	rows.append(_row(VARIANTS + "first_blood_usurer_s1_kept.tres", "실수", first_bad, win, 40, 40, true))
	# 103의 같은 판 S2(결정 2826 · 2827): 조건 칸이 S1 사본과 같아 draper_apron_s1_kept · legs_only_s1_kept · first_blood_usurer_s1_kept의 사건 · 띠를 경로만 바꿔 쓴다. before 셋은 S0과 글까지 같아 두지 않는다.
	rows.append(_row(VARIANTS + "draper_apron_s2.tres", "해냄",
		[_attack(5.0, AR.GRAZE, PART.HEAD), _attack(9.0, AR.HIT, PART.TORSO)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "draper_apron_s2.tres", "실수",
		[_attack(5.0, AR.HIT, PART.SWORD_ARM), _attack(9.0, AR.HIT, PART.TORSO)], win, 70, 70, true))
	for legs_copy in ["legs_only_s2.tres", "legs_only_s2_kept.tres"]:
		rows.append(_row(VARIANTS + legs_copy, "해냄",
			[_attack(4.0, AR.BLOCKED, PART.TORSO), _attack(9.0, AR.HIT, PART.LEGS)], win, 100, 100, true))
		rows.append(_row(VARIANTS + legs_copy, "실수",
			[_attack(4.0, AR.GRAZE, PART.TORSO), _attack(8.0, AR.GRAZE, PART.SWORD_ARM)], timeout, 0, 0, false))
	rows.append(_row(VARIANTS + "first_blood_usurer_s2.tres", "해냄", first_ok, win, 100, 100, true))
	rows.append(_row(VARIANTS + "first_blood_usurer_s2.tres", "실수", first_bad, win, 40, 40, true))
	# 088b의 1막 끝 판 둘(결정 2654 · 2655): 조건 칸이 legs_only_s1_kept(다리 지정, 기본 벌점) · dance_hall(대련 셋 · 0/25/50 · 벰 0)과 같아 같은 사건을 경로만 바꿔 쓴다. failed · declined 사본은 T440이 kept와 같음을 본다.
	rows.append(_row(VARIANTS + "notary_adele_kept.tres", "해냄",
		[_attack(4.0, AR.BLOCKED, PART.TORSO), _attack(9.0, AR.HIT, PART.LEGS)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "notary_adele_kept.tres", "실수",
		[_attack(4.0, AR.GRAZE, PART.TORSO), _attack(8.0, AR.GRAZE, PART.SWORD_ARM)], timeout, 0, 0, false))
	rows.append(_row(VARIANTS + "redirect_serafina_kept.tres", "해냄",
		[_attack(2.0, AR.GRAZE, PART.HEAD), _stagger(5.0), _attack(6.0, AR.GRAZE, PART.TORSO), _stagger(12.0), _stagger(19.0)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "redirect_serafina_kept.tres", "실수",
		[_stagger(5.0), _attack(7.0, AR.BLOCKED, PART.TORSO), _stagger(12.0)], timeout, 50, 50, false))
	# 088c의 1막 끝 판(결정 2661): 조건 칸이 wedding_1 · relic_4(무장 해제 셋 · 여유 0.5 · 0/20/40)와 같아 같은 사건을 경로만 바꿔 쓴다. failed · declined 사본은 T440이 kept와 글 칸 밖이 같음을 본다.
	rows.append(_row(VARIANTS + "matteo_signature_kept.tres", "해냄", disarm_ok, win, 100, 100, true))
	rows.append(_row(VARIANTS + "matteo_signature_kept.tres", "실수", disarm_bad, timeout, 20, 20, false))
	# 072의 막간 손님 판(결정 2698): 조건 칸이 first_blood_usurer_s1_kept(첫 피 기본값)와 같아 first_ok · first_bad(100 / 40)를 경로만 바꿔 쓴다. failed · declined 사본은 T440이 kept와 글 칸 밖이 같음을 본다.
	rows.append(_row(VARIANTS + "anselmo_bastiano_kept.tres", "해냄", first_ok, win, 100, 100, true))
	rows.append(_row(VARIANTS + "anselmo_bastiano_kept.tres", "실수", first_bad, win, 40, 40, true))
	# 095b의 한 번뿐인 판 둘(결정 2719): porter_price는 dance_shove_s1_done(팔 · 유효타만, 다른 부위 유효타 -30), washer_bank는 first_ok · first_bad(첫 피)의 사건 · 띠를 경로만 바꿔 쓴다.
	rows.append(_row(VARIANTS + "porter_price.tres", "해냄",
		[_attack(5.0, AR.GRAZE, PART.TORSO), _attack(9.0, AR.HIT, PART.SWORD_ARM)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "porter_price.tres", "실수",
		[_attack(5.0, AR.HIT, PART.TORSO), _attack(9.0, AR.HIT, PART.SWORD_ARM)], win, 70, 70, true))
	rows.append(_row(VARIANTS + "washer_bank.tres", "해냄", first_ok, win, 100, 100, true))
	rows.append(_row(VARIANTS + "washer_bank.tres", "실수", first_bad, win, 40, 40, true))
	# 095c의 한 번뿐인 판 둘(결정 2734): boar_ledger는 relic_3(몸통 · 유효타만, 다른 부위 유효타 -30)의, silvio_band는 wedding_1 · relic_4(무장 해제 셋)의 사건 · 띠를 경로만 바꿔 쓴다.
	rows.append(_row(VARIANTS + "boar_ledger.tres", "해냄",
		[_attack(5.0, AR.GRAZE, PART.HEAD), _attack(9.0, AR.HIT, PART.TORSO)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "boar_ledger.tres", "실수",
		[_attack(5.0, AR.HIT, PART.HEAD), _attack(9.0, AR.HIT, PART.TORSO)], win, 70, 70, true))
	rows.append(_row(VARIANTS + "silvio_band.tres", "해냄", disarm_ok, win, 100, 100, true))
	rows.append(_row(VARIANTS + "silvio_band.tres", "실수", disarm_bad, timeout, 20, 20, false))
	# 073b의 판(결정 2748): 조건 칸이 masterpiece_2와 같아(받아냄 8 · -45) 같은 사건 · 띠를 경로만 바꿔 쓴다.
	rows.append(_row(VARIANTS + "watch_gown.tres", "해냄", held, win, 100, 100, true))
	rows.append(_row(VARIANTS + "watch_gown.tres", "실수", rash, win, 55, 55, true))
	# 티 안 나게 지기: 지고(PLAYER_DEFEATED) 30초 넘게 싸웠고 막기 4 · 닿음 2 이상이면 맞은 상황의 의심만 남는다
	rows.append(_row(THROW_PATH, "해냄",
		_throw_events(31, _strike(31.0, SR.HIT, {"situation": DT.Situation.WRONG_GUARD})), DT.EndReason.PLAYER_DEFEATED, 95, 95, false, 33.0))
	rows.append(_row(THROW_PATH, "실수",
		_throw_events(17, _strike(17.0, SR.HIT, {"situation": DT.Situation.WRONG_GUARD})), DT.EndReason.PLAYER_DEFEATED, 65, 65, false, 18.0))
	# 102의 같은 판 S2 둘(결정 2817): throw_match_s2 · throw_bet_s2는 THROW_PATH의 사건 · 띠(95 / 65)를 경로만 바꿔 쓴다.
	for s2_name: String in ["throw_match_s2.tres", "throw_bet_s2.tres"]:
		rows.append(_row(VARIANTS + s2_name, "해냄",
			_throw_events(31, _strike(31.0, SR.HIT, {"situation": DT.Situation.WRONG_GUARD})), DT.EndReason.PLAYER_DEFEATED, 95, 95, false, 33.0))
		rows.append(_row(VARIANTS + s2_name, "실수",
			_throw_events(17, _strike(17.0, SR.HIT, {"situation": DT.Situation.WRONG_GUARD})), DT.EndReason.PLAYER_DEFEATED, 65, 65, false, 18.0))
	# R08a의 시험 의뢰 둘(결정 5007): 본 조건은 첫 피(몸 100), 덧조건이 한 번에 −25. 찌르기는 가운데 ATTACK이면 결과와 무관하게 센다.
	var left := {"direction": DT.Direction.LEFT}
	var right := {"direction": DT.Direction.RIGHT}
	rows.append(_row(TRIALS + "r08a_no_thrust.tres", "해냄",
		[_attack(5.0, AR.GRAZE, PART.TORSO, left), _attack(9.0, AR.HIT, PART.SWORD_ARM, right)], win, 100, 100, true))
	rows.append(_row(TRIALS + "r08a_no_thrust.tres", "실수",
		[_attack(4.0, AR.BLOCKED, PART.TORSO), _attack(7.0, AR.WHIFF, PART.TORSO, {"lunge": true}), _attack(10.0, AR.HIT, PART.TORSO, left)], win, 50, 50, true))
	var floor_events: Array = []
	for i in 5:
		floor_events.append(_attack(3.0 + 2.0 * i, AR.GRAZE, PART.TORSO))
	floor_events.append(_attack(15.0, AR.HIT, PART.TORSO, left))
	rows.append(_row(TRIALS + "r08a_no_thrust.tres", "바닥", floor_events, win, 0, 0, true))
	rows.append(_row(TRIALS + "r08a_no_retreat.tres", "해냄",
		[_dist(2.0, DT.Distance.CLOSE), _dist(4.0, DT.Distance.ENGAGE), _dist(6.0, DT.Distance.FAR, "withdraw"), _dist(8.0, DT.Distance.ENGAGE), _attack(11.0, AR.HIT, PART.TORSO, left)], win, 100, 100, true))
	rows.append(_row(TRIALS + "r08a_no_retreat.tres", "실수",
		[_dist(2.0, DT.Distance.FAR), _dist(4.0, DT.Distance.ENGAGE), _attack(7.0, AR.HIT, PART.TORSO, left)], win, 75, 75, true))
	# R08b의 차례 판 둘(결정 5014 · 5015): 몸통 스침은 공짜, 뒤 단계 부위의 스침은 어김 -25, 마지막만 맞히면 건너뜀 -50.
	rows.append(_row(TRIALS + "r08b_arm_head.tres", "해냄",
		[_attack(4.0, AR.GRAZE, PART.TORSO), _attack(8.0, AR.GRAZE, PART.SWORD_ARM), _attack(12.0, AR.HIT, PART.HEAD)], win, 100, 100, true))
	rows.append(_row(TRIALS + "r08b_arm_head.tres", "거꾸로",
		[_attack(4.0, AR.GRAZE, PART.HEAD), _attack(8.0, AR.GRAZE, PART.SWORD_ARM), _attack(12.0, AR.HIT, PART.HEAD)], win, 75, 75, true))
	rows.append(_row(TRIALS + "r08b_arm_head.tres", "앞 단계 빠짐",
		[_attack(4.0, AR.GRAZE, PART.TORSO), _attack(8.0, AR.HIT, PART.HEAD)], win, 50, 50, true))
	rows.append(_row(TRIALS + "r08b_leg_torso.tres", "해냄",
		[_attack(4.0, AR.GRAZE, PART.LEGS), _attack(8.0, AR.HIT, PART.LEGS), _attack(9.0, AR.HIT, PART.TORSO)], win, 100, 100, true))
	rows.append(_row(TRIALS + "r08b_leg_torso.tres", "거꾸로",
		[_attack(4.0, AR.GRAZE, PART.TORSO), _attack(8.0, AR.HIT, PART.LEGS), _attack(9.0, AR.HIT, PART.TORSO)], win, 75, 75, true))
	rows.append(_row(TRIALS + "r08b_leg_torso.tres", "앞 단계 빠짐",
		[_attack(4.0, AR.GRAZE, PART.LEGS), _attack(8.0, AR.HIT, PART.TORSO)], win, 50, 50, true))
	# R08c의 시간 창 판 둘(결정 5024 · 5025): 어김은 판을 끝낸 시각(elapsed = 마지막 t) 하나 — 빨리는 종 45초 넘기면 -30, 늦게는 종 60초 앞서면 -50.
	rows.append(_row(TRIALS + "r08c_before_feast.tres", "창 안",
		[_attack(8.0, AR.GRAZE, PART.TORSO), _attack(20.0, AR.HIT, PART.SWORD_ARM)], win, 100, 100, true, 20.0))
	rows.append(_row(TRIALS + "r08c_before_feast.tres", "늦음",
		[_attack(8.0, AR.GRAZE, PART.TORSO), _attack(100.0, AR.HIT, PART.TORSO)], win, 70, 70, true, 100.0))
	rows.append(_row(TRIALS + "r08c_after_bell.tres", "창 안",
		[_attack(10.0, AR.GRAZE, PART.TORSO), _attack(125.0, AR.HIT, PART.LEGS)], win, 100, 100, true, 125.0))
	rows.append(_row(TRIALS + "r08c_after_bell.tres", "일찍",
		[_attack(10.0, AR.GRAZE, PART.TORSO), _attack(20.0, AR.HIT, PART.TORSO)], win, 50, 50, true, 20.0))
	# R08d의 끌어내기 판 셋(결정 5035 · 5036): 받아낸 수가 3 또는 0이라 N 1~3 어디서나 띠 안에 선다 — 3이면 100, 0이면 100 - 25N(25~75). 헛침 · 밀려남은 받아냄이 아니다.
	rows.append(_row(TRIALS + "r08d_hive_raise.tres", "해냄",
		[_attack(3.0, AR.GRAZE, PART.LEGS), _attack(5.0, AR.GRAZE, PART.LEGS), _habit_tell(6.0), _strike(7.0, SR.BLOCKED, {"next_strike": 7.7}), _strike(7.7, SR.BLOCKED),
		_attack(11.0, AR.GRAZE, PART.LEGS), _attack(13.0, AR.GRAZE, PART.LEGS), _habit_tell(14.0), _strike(15.0, SR.PARRIED),
		_attack(19.0, AR.GRAZE, PART.LEGS), _attack(21.0, AR.GRAZE, PART.LEGS), _habit_tell(22.0), _strike(23.0, SR.BLOCKED), _attack(27.0, AR.HIT, PART.TORSO)], win, 100, 100, true))
	rows.append(_row(TRIALS + "r08d_hive_raise.tres", "일찍",
		[_attack(3.0, AR.GRAZE, PART.LEGS), _attack(5.0, AR.GRAZE, PART.LEGS), _attack(8.0, AR.HIT, PART.LEGS)], win, 25, 75, true))
	rows.append(_row(TRIALS + "r08d_baker_shove.tres", "해냄",
		[_habit_tell(4.0), _strike(5.0, SR.BLOCKED, {"shove": true}), _habit_tell(9.0), _strike(10.0, SR.BLOCKED), _habit_tell(14.0), _strike(15.0, SR.PARRIED),
		_habit_tell(19.0), _strike(20.0, SR.BLOCKED), _attack(24.0, AR.HIT, PART.SWORD_ARM)], win, 100, 100, true))
	rows.append(_row(TRIALS + "r08d_baker_shove.tres", "밀려남",
		[_habit_tell(4.0), _strike(5.0, SR.BLOCKED, {"shove": true}), _habit_tell(9.0), _strike(10.0, SR.BLOCKED, {"shove": true}), _attack(14.0, AR.HIT, PART.TORSO)], win, 25, 75, true))
	rows.append(_row(TRIALS + "r08d_rival_dive.tres", "해냄",
		[_habit_tell(4.0), _strike(5.0, SR.BLOCKED), _habit_tell(9.0), _strike(10.0, SR.PARRIED), _habit_tell(14.0), _strike(15.0, SR.BLOCKED), _attack(19.0, AR.HIT, PART.TORSO)], win, 100, 100, true))
	rows.append(_row(TRIALS + "r08d_rival_dive.tres", "물러서기만",
		[_habit_tell(4.0), _strike(5.0, SR.WHIFF), _habit_tell(9.0), _strike(10.0, SR.WHIFF), _habit_tell(14.0), _strike(15.0, SR.WHIFF), _attack(19.0, AR.HIT, PART.TORSO)], win, 25, 75, true))
	rows.append(_row(TRIALS + "r08d_rival_dive.tres", "맞음",
		[_habit_tell(4.0), _strike(5.0, SR.GRAZE), _attack(9.0, AR.HIT, PART.TORSO)], win, 25, 75, true))
	# R08e의 진짜 판(결정 5054 · 5056): 본 조건은 유효타만 부위 그대로, 금지 -25 · 빨리 -30 · 늦게 -50. 상대가 민 멀리("withdraw")와 밀착 → 교전은 안 센다.
	rows.append(_row(VARIANTS + "boar_drive.tres", "해냄",
		[_dist(3.0, DT.Distance.ENGAGE), _dist(5.0, DT.Distance.FAR, "withdraw"), _dist(7.0, DT.Distance.ENGAGE), _attack(9.0, AR.HIT, PART.HAT)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "boar_drive.tres", "물러섬",
		[_dist(3.0, DT.Distance.FAR), _dist(5.0, DT.Distance.ENGAGE), _dist(7.0, DT.Distance.FAR), _dist(8.0, DT.Distance.ENGAGE), _attack(11.0, AR.HIT, PART.HAT)], win, 50, 50, true))
	rows.append(_row(VARIANTS + "hive_hireling.tres", "해냄",
		[_dist(2.0, DT.Distance.CLOSE), _dist(4.0, DT.Distance.ENGAGE), _attack(8.0, AR.HIT, PART.LEGS, left)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "hive_hireling.tres", "물러섬",
		[_dist(2.0, DT.Distance.FAR), _dist(4.0, DT.Distance.ENGAGE), _attack(8.0, AR.HIT, PART.LEGS)], win, 75, 75, true))
	rows.append(_row(VARIANTS + "draper_silk.tres", "해냄",
		[_attack(5.0, AR.GRAZE, PART.TORSO, left), _attack(9.0, AR.HIT, PART.TORSO, right)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "draper_silk.tres", "찌름",
		[_attack(4.0, AR.BLOCKED, PART.TORSO), _attack(9.0, AR.HIT, PART.TORSO, left)], win, 75, 75, true))
	rows.append(_row(VARIANTS + "saffron_hand.tres", "해냄",
		[_attack(5.0, AR.GRAZE, PART.SWORD_ARM, left), _attack(9.0, AR.HIT, PART.SWORD_HAND, right)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "saffron_hand.tres", "찌름",
		[_attack(4.0, AR.WHIFF, PART.TORSO), _attack(6.0, AR.BLOCKED, PART.TORSO), _attack(9.0, AR.HIT, PART.SWORD_HAND, right)], win, 50, 50, true))
	rows.append(_row(VARIANTS + "guild_hat.tres", "창 안",
		[_attack(8.0, AR.GRAZE, PART.TORSO), _attack(20.0, AR.HIT, PART.HAT)], win, 100, 100, true, 20.0))
	rows.append(_row(VARIANTS + "guild_hat.tres", "늦음",
		[_attack(8.0, AR.GRAZE, PART.TORSO), _attack(100.0, AR.HIT, PART.HAT)], win, 70, 70, true, 100.0))
	rows.append(_row(CHAINS + "carnival_2.tres", "창 안",
		[_attack(8.0, AR.GRAZE, PART.TORSO), _attack(20.0, AR.HIT, PART.SWORD_ARM, right)], win, 100, 100, true, 20.0))
	rows.append(_row(CHAINS + "carnival_2.tres", "늦음",
		[_attack(8.0, AR.GRAZE, PART.TORSO), _attack(100.0, AR.HIT, PART.SWORD_ARM, right)], win, 70, 70, true, 100.0))
	rows.append(_row(CHAINS + "dojo_3.tres", "창 안",
		[_attack(10.0, AR.GRAZE, PART.TORSO), _attack(125.0, AR.HIT, PART.TORSO)], win, 100, 100, true, 125.0))
	rows.append(_row(CHAINS + "dojo_3.tres", "일찍",
		[_attack(10.0, AR.GRAZE, PART.TORSO), _attack(20.0, AR.HIT, PART.TORSO)], win, 50, 50, true, 20.0))
	rows.append(_row(CHAINS + "veteran_2.tres", "창 안",
		[_attack(8.0, AR.GRAZE, PART.TORSO), _attack(20.0, AR.HIT, PART.LEGS)], win, 100, 100, true, 20.0))
	rows.append(_row(CHAINS + "veteran_2.tres", "늦음",
		[_attack(8.0, AR.GRAZE, PART.TORSO), _attack(100.0, AR.HIT, PART.LEGS)], win, 70, 70, true, 100.0))
	# R08f의 차례 판 넷(결정 5062): 앞 단계 스침 → 마지막 유효타, 어김 -25 · 건너뜀 -50 · 다른 곳 유효타 -30(R08b 줄과 같은 셈).
	rows.append(_row(VARIANTS + "draper_gown.tres", "해냄",
		[_attack(4.0, AR.GRAZE, PART.TORSO), _attack(8.0, AR.GRAZE, PART.SWORD_ARM), _attack(12.0, AR.HIT, HAND)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "draper_gown.tres", "거꾸로",
		[_attack(4.0, AR.GRAZE, HAND), _attack(8.0, AR.GRAZE, PART.SWORD_ARM), _attack(12.0, AR.HIT, HAND)], win, 75, 75, true))
	rows.append(_row(CHAINS + "dyers_2.tres", "해냄",
		[_attack(4.0, AR.GRAZE, PART.TORSO), _attack(8.0, AR.GRAZE, PART.SWORD_ARM), _attack(12.0, AR.HIT, PART.HEAD)], win, 100, 100, true))
	rows.append(_row(CHAINS + "dyers_2.tres", "앞 단계 빠짐",
		[_attack(4.0, AR.GRAZE, PART.TORSO), _attack(8.0, AR.HIT, PART.HEAD)], win, 50, 50, true))
	rows.append(_row(VARIANTS + "easter_feud.tres", "해냄",
		[_attack(4.0, AR.GRAZE, PART.SWORD_ARM), _attack(8.0, AR.GRAZE, PART.SWORD_ARM), _attack(12.0, AR.HIT, PART.HEAD)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "easter_feud.tres", "거꾸로",
		[_attack(4.0, AR.GRAZE, PART.HEAD), _attack(8.0, AR.GRAZE, PART.SWORD_ARM), _attack(12.0, AR.HIT, PART.HEAD)], win, 75, 75, true))
	rows.append(_row(VARIANTS + "hive_pipe.tres", "해냄",
		[_attack(4.0, AR.GRAZE, PART.TORSO), _attack(8.0, AR.GRAZE, PART.LEGS), _attack(12.0, AR.HIT, HAND)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "hive_pipe.tres", "다른 곳",
		[_attack(4.0, AR.GRAZE, PART.LEGS), _attack(8.0, AR.HIT, PART.TORSO), _attack(12.0, AR.HIT, HAND)], win, 70, 70, true))
	# R08f의 끌어내기 판(결정 5063): 끝 부위는 갈음 전 지정 부위. bet_head는 N 2, after_hatter · dance_booth는 N 3.
	rows.append(_row(VARIANTS + "bet_head.tres", "해냄",
		[_habit_tell(4.0), _strike(5.0, SR.BLOCKED, {"shove": true}), _habit_tell(9.0), _strike(10.0, SR.BLOCKED), _habit_tell(14.0), _strike(15.0, SR.PARRIED),
		_habit_tell(19.0), _strike(20.0, SR.BLOCKED), _attack(24.0, AR.HIT, PART.HEAD)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "bet_head.tres", "밀려남",
		[_habit_tell(4.0), _strike(5.0, SR.BLOCKED, {"shove": true}), _habit_tell(9.0), _strike(10.0, SR.BLOCKED, {"shove": true}), _attack(14.0, AR.HIT, PART.HEAD)], win, 25, 75, true))
	rows.append(_row(VARIANTS + "after_hatter.tres", "해냄",
		[_habit_tell(5.0), _strike(6.0, SR.BLOCKED), _habit_tell(10.0), _strike(11.0, SR.BLOCKED), _habit_tell(15.0), _strike(16.0, SR.PARRIED),
		_attack(20.0, AR.HIT, HAND)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "after_hatter.tres", "물러섬",
		[_habit_tell(5.0), _strike(6.0, SR.WHIFF), _habit_tell(10.0), _strike(11.0, SR.WHIFF), _habit_tell(15.0), _strike(16.0, SR.WHIFF),
		_attack(20.0, AR.HIT, HAND)], win, 25, 25, true))
	rows.append(_row(VARIANTS + "dance_booth.tres", "해냄",
		[_habit_tell(4.0), _strike(5.0, SR.BLOCKED), _habit_tell(9.0), _strike(10.0, SR.PARRIED), _habit_tell(14.0), _strike(15.0, SR.BLOCKED),
		_attack(19.0, AR.HIT, PART.TORSO)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "dance_booth.tres", "다른 곳",
		[_habit_tell(4.0), _strike(5.0, SR.BLOCKED), _habit_tell(9.0), _strike(10.0, SR.BLOCKED), _habit_tell(14.0), _strike(15.0, SR.BLOCKED),
		_attack(18.0, AR.HIT, PART.SWORD_ARM), _attack(22.0, AR.HIT, PART.TORSO)], win, 70, 70, true))
	# 106의 연계 ㉡ · ㉠ 일곱과 한 번뿐인 판 셋(결정 2856~2858): 같은 조건의 앞 줄을 경로만 바꿔 쓴다. 실수의 감점은 본뜬 줄과 같은 셈.
	# inn_1(몸통 · 스침도) · letter_3(칼 든 팔 · 스침도): physician_2 줄 — 다른 부위 스침 -10 둘 · 다른 부위 유효타 -30.
	rows.append(_row(CHAINS + "inn_1.tres", "해냄",
		[_attack(5.0, AR.GRAZE, PART.TORSO), _attack(9.0, AR.HIT, PART.TORSO)], win, 100, 100, true))
	rows.append(_row(CHAINS + "inn_1.tres", "실수",
		[_attack(4.0, AR.GRAZE, PART.SWORD_ARM), _attack(6.0, AR.GRAZE, PART.SWORD_ARM), _attack(9.0, AR.HIT, PART.HEAD), _attack(13.0, AR.HIT, PART.TORSO)], win, 50, 50, true))
	rows.append(_row(CHAINS + "letter_3.tres", "해냄",
		[_attack(5.0, AR.GRAZE, PART.SWORD_ARM), _attack(9.0, AR.HIT, PART.SWORD_ARM)], win, 100, 100, true))
	rows.append(_row(CHAINS + "letter_3.tres", "실수",
		[_attack(4.0, AR.GRAZE, PART.TORSO), _attack(6.0, AR.GRAZE, PART.TORSO), _attack(9.0, AR.HIT, PART.HEAD), _attack(13.0, AR.HIT, PART.SWORD_ARM)], win, 50, 50, true))
	# inn_2(첫 피 + 종 뒤): wedding_2 첫 피 + r08c_after_bell 줄 — 종(60초) 앞에서 끝내면 -50. 해냄은 125초에 끝.
	rows.append(_row(CHAINS + "inn_2.tres", "해냄",
		[_attack(10.0, AR.GRAZE, PART.TORSO), _attack(125.0, AR.HIT, PART.TORSO)], win, 100, 100, true, 125.0))
	rows.append(_row(CHAINS + "inn_2.tres", "일찍",
		[_attack(10.0, AR.GRAZE, PART.TORSO), _attack(20.0, AR.HIT, PART.TORSO)], win, 50, 50, true, 20.0))
	# letter_2(첫 피 + 종 전): r08c_before_feast 줄 — 종(65초 — 113 2957: 7단 봇 L 60.2초를 5초 단위로 올림) 뒤에 끝내면 -30.
	rows.append(_row(CHAINS + "letter_2.tres", "창 안",
		[_attack(8.0, AR.GRAZE, PART.TORSO), _attack(20.0, AR.HIT, PART.TORSO)], win, 100, 100, true, 20.0))
	rows.append(_row(CHAINS + "letter_2.tres", "늦음",
		[_attack(8.0, AR.GRAZE, PART.TORSO), _attack(100.0, AR.HIT, PART.TORSO)], win, 70, 70, true, 100.0))
	# letter_1(첫 피 + 찌르기 금지): draper_silk 줄 — 가운데 열 공격은 막혀도 센다 -25.
	rows.append(_row(CHAINS + "letter_1.tres", "해냄",
		[_attack(5.0, AR.GRAZE, PART.TORSO, left), _attack(9.0, AR.HIT, PART.TORSO, right)], win, 100, 100, true))
	rows.append(_row(CHAINS + "letter_1.tres", "찌름",
		[_attack(4.0, AR.BLOCKED, PART.TORSO), _attack(9.0, AR.HIT, PART.TORSO, left)], win, 75, 75, true))
	# inn_3(무장 해제 셋): relic_4 줄.
	rows.append(_row(CHAINS + "inn_3.tres", "해냄", disarm_ok, win, 100, 100, true))
	rows.append(_row(CHAINS + "inn_3.tres", "실수", disarm_bad, timeout, 20, 20, false))
	# letter_4(다리 · 스침도 + 멀리로 물러섬 금지): hive_hireling 줄 — 물러섬 -25(스침 없는 대본이라 스침도 감점 없음).
	rows.append(_row(CHAINS + "letter_4.tres", "해냄",
		[_dist(2.0, DT.Distance.CLOSE), _dist(4.0, DT.Distance.ENGAGE), _attack(8.0, AR.HIT, PART.LEGS, left)], win, 100, 100, true))
	rows.append(_row(CHAINS + "letter_4.tres", "물러섬",
		[_dist(2.0, DT.Distance.FAR), _dist(4.0, DT.Distance.ENGAGE), _attack(8.0, AR.HIT, PART.LEGS)], win, 75, 75, true))
	# dandy_refusal(차례 칼 든 팔 → 몸통): draper_gown 줄 — 마지막 단계 부위를 먼저 스치면 어김 -25.
	rows.append(_row(VARIANTS + "dandy_refusal.tres", "해냄",
		[_attack(4.0, AR.GRAZE, PART.SWORD_ARM), _attack(8.0, AR.HIT, PART.TORSO)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "dandy_refusal.tres", "몸통 먼저",
		[_attack(4.0, AR.GRAZE, PART.TORSO), _attack(8.0, AR.GRAZE, PART.SWORD_ARM), _attack(12.0, AR.HIT, PART.TORSO)], win, 75, 75, true))
	# porter_stage(다리 · 유효타만) · draper_customs(머리 · 유효타만): relic_3 줄 — 다른 부위 유효타 -30.
	rows.append(_row(VARIANTS + "porter_stage.tres", "해냄",
		[_attack(5.0, AR.GRAZE, PART.HEAD), _attack(9.0, AR.HIT, PART.LEGS)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "porter_stage.tres", "실수",
		[_attack(5.0, AR.HIT, PART.HEAD), _attack(9.0, AR.HIT, PART.LEGS)], win, 70, 70, true))
	rows.append(_row(VARIANTS + "draper_customs.tres", "해냄",
		[_attack(5.0, AR.GRAZE, PART.TORSO), _attack(9.0, AR.HIT, PART.HEAD)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "draper_customs.tres", "실수",
		[_attack(5.0, AR.HIT, PART.TORSO), _attack(9.0, AR.HIT, PART.HEAD)], win, 70, 70, true))
	# 107의 판 일곱(결정 2872 · 2874 · 2876): 같은 조건의 앞 줄을 경로만 바꿔 쓴다. hatter_stairs(차례 다리 → 칼 든 팔): dandy_refusal 줄 — 마지막 단계 부위를 먼저 스치면 어김 -25.
	rows.append(_row(VARIANTS + "hatter_stairs.tres", "해냄",
		[_attack(4.0, AR.GRAZE, PART.LEGS), _attack(8.0, AR.HIT, PART.SWORD_ARM)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "hatter_stairs.tres", "팔 먼저",
		[_attack(4.0, AR.GRAZE, PART.SWORD_ARM), _attack(8.0, AR.GRAZE, PART.LEGS), _attack(12.0, AR.HIT, PART.SWORD_ARM)], win, 75, 75, true))
	# usurer_brow · pippo_law(머리 · 유효타만): draper_customs 줄. gambler_hand(칼 든 손 · 유효타만): porter_stage 줄.
	rows.append(_row(VARIANTS + "usurer_brow.tres", "해냄",
		[_attack(5.0, AR.GRAZE, PART.TORSO), _attack(9.0, AR.HIT, PART.HEAD)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "usurer_brow.tres", "실수",
		[_attack(5.0, AR.HIT, PART.TORSO), _attack(9.0, AR.HIT, PART.HEAD)], win, 70, 70, true))
	rows.append(_row(VARIANTS + "gambler_hand.tres", "해냄",
		[_attack(5.0, AR.GRAZE, PART.HEAD), _attack(9.0, AR.HIT, PART.SWORD_HAND)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "gambler_hand.tres", "실수",
		[_attack(5.0, AR.HIT, PART.HEAD), _attack(9.0, AR.HIT, PART.SWORD_HAND)], win, 70, 70, true))
	rows.append(_row(VARIANTS + "pippo_law.tres", "해냄",
		[_attack(5.0, AR.GRAZE, PART.TORSO), _attack(9.0, AR.HIT, PART.HEAD)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "pippo_law.tres", "실수",
		[_attack(5.0, AR.HIT, PART.TORSO), _attack(9.0, AR.HIT, PART.HEAD)], win, 70, 70, true))
	# 111의 판 여덟(결정 2917): 같은 조건의 앞 줄을 경로와 부위만 바꿔 쓴다. marketday_1(다리) · leaflet_1(칼 든 팔) · leaflet_3(칼 든 손) 스침도: inn_1 · letter_3 줄.
	rows.append(_row(CHAINS + "marketday_1.tres", "해냄",
		[_attack(5.0, AR.GRAZE, PART.LEGS), _attack(9.0, AR.HIT, PART.LEGS)], win, 100, 100, true))
	rows.append(_row(CHAINS + "marketday_1.tres", "실수",
		[_attack(4.0, AR.GRAZE, PART.TORSO), _attack(6.0, AR.GRAZE, PART.TORSO), _attack(9.0, AR.HIT, PART.HEAD), _attack(13.0, AR.HIT, PART.LEGS)], win, 50, 50, true))
	rows.append(_row(CHAINS + "leaflet_1.tres", "해냄",
		[_attack(5.0, AR.GRAZE, PART.SWORD_ARM), _attack(9.0, AR.HIT, PART.SWORD_ARM)], win, 100, 100, true))
	rows.append(_row(CHAINS + "leaflet_1.tres", "실수",
		[_attack(4.0, AR.GRAZE, PART.TORSO), _attack(6.0, AR.GRAZE, PART.TORSO), _attack(9.0, AR.HIT, PART.HEAD), _attack(13.0, AR.HIT, PART.SWORD_ARM)], win, 50, 50, true))
	rows.append(_row(CHAINS + "leaflet_3.tres", "해냄",
		[_attack(5.0, AR.GRAZE, PART.SWORD_HAND), _attack(9.0, AR.HIT, PART.SWORD_HAND)], win, 100, 100, true))
	rows.append(_row(CHAINS + "leaflet_3.tres", "실수",
		[_attack(4.0, AR.GRAZE, PART.TORSO), _attack(6.0, AR.GRAZE, PART.TORSO), _attack(9.0, AR.HIT, PART.HEAD), _attack(13.0, AR.HIT, PART.SWORD_HAND)], win, 50, 50, true))
	# marketday_2(칼 든 손) · marketday_3(머리) 유효타만: gambler_hand · draper_customs 줄 — 다른 부위 유효타 -30.
	rows.append(_row(CHAINS + "marketday_2.tres", "해냄",
		[_attack(5.0, AR.GRAZE, PART.HEAD), _attack(9.0, AR.HIT, PART.SWORD_HAND)], win, 100, 100, true))
	rows.append(_row(CHAINS + "marketday_2.tres", "실수",
		[_attack(5.0, AR.HIT, PART.HEAD), _attack(9.0, AR.HIT, PART.SWORD_HAND)], win, 70, 70, true))
	rows.append(_row(CHAINS + "marketday_3.tres", "해냄",
		[_attack(5.0, AR.GRAZE, PART.TORSO), _attack(9.0, AR.HIT, PART.HEAD)], win, 100, 100, true))
	rows.append(_row(CHAINS + "marketday_3.tres", "실수",
		[_attack(5.0, AR.HIT, PART.TORSO), _attack(9.0, AR.HIT, PART.HEAD)], win, 70, 70, true))
	# leaflet_2(차례 다리 → 몸통): dandy_refusal 줄. marketday_4(첫 피 + 종 전, 종 70초 — 5054: 끝 단 봇 L 67.8초를 5초 단위로 올림): letter_2 줄. leaflet_4(무장 해제): inn_3 줄.
	rows.append(_row(CHAINS + "leaflet_2.tres", "해냄",
		[_attack(4.0, AR.GRAZE, PART.LEGS), _attack(8.0, AR.HIT, PART.TORSO)], win, 100, 100, true))
	rows.append(_row(CHAINS + "leaflet_2.tres", "몸통 먼저",
		[_attack(4.0, AR.GRAZE, PART.TORSO), _attack(8.0, AR.GRAZE, PART.LEGS), _attack(12.0, AR.HIT, PART.TORSO)], win, 75, 75, true))
	rows.append(_row(CHAINS + "marketday_4.tres", "창 안",
		[_attack(8.0, AR.GRAZE, PART.TORSO), _attack(20.0, AR.HIT, PART.TORSO)], win, 100, 100, true, 20.0))
	rows.append(_row(CHAINS + "marketday_4.tres", "늦음",
		[_attack(8.0, AR.GRAZE, PART.TORSO), _attack(100.0, AR.HIT, PART.TORSO)], win, 70, 70, true, 100.0))
	rows.append(_row(CHAINS + "leaflet_4.tres", "해냄", disarm_ok, win, 100, 100, true))
	rows.append(_row(CHAINS + "leaflet_4.tres", "실수", disarm_bad, timeout, 20, 20, false))
	# hive_verdict(몸통 · 유효타만 + 종 뒤): dojo_3 줄 — 종(60초) 앞에서 끝내면 -50. 해냄은 125초에 끝.
	rows.append(_row(VARIANTS + "hive_verdict.tres", "창 안",
		[_attack(10.0, AR.GRAZE, PART.TORSO), _attack(125.0, AR.HIT, PART.TORSO)], win, 100, 100, true, 125.0))
	rows.append(_row(VARIANTS + "hive_verdict.tres", "일찍",
		[_attack(10.0, AR.GRAZE, PART.TORSO), _attack(20.0, AR.HIT, PART.TORSO)], win, 50, 50, true, 20.0))
	# boar_ribbon(모자 · 스침도 + 찌르기 금지): boar_drive의 리본 대본 + draper_silk 줄의 금지 셈 — 막힌 가운데 열 공격도 센다 -25.
	rows.append(_row(VARIANTS + "boar_ribbon.tres", "해냄",
		[_attack(5.0, AR.GRAZE, PART.HAT, left), _attack(9.0, AR.HIT, PART.HAT, right)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "boar_ribbon.tres", "찌름",
		[_attack(4.0, AR.BLOCKED, PART.HAT), _attack(9.0, AR.HIT, PART.HAT, left)], win, 75, 75, true))
	# watch_ring(첫 피 + 멀리로 물러섬 금지): letter_4 줄 — 물러섬 -25.
	rows.append(_row(VARIANTS + "watch_ring.tres", "해냄",
		[_dist(2.0, DT.Distance.CLOSE), _dist(4.0, DT.Distance.ENGAGE), _attack(8.0, AR.HIT, PART.TORSO, left)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "watch_ring.tres", "물러섬",
		[_dist(2.0, DT.Distance.FAR), _dist(4.0, DT.Distance.ENGAGE), _attack(8.0, AR.HIT, PART.TORSO)], win, 75, 75, true))
	return rows


## 던지기 판의 짜임: 1초에 교전으로 들어가 2초마다 막기(7초는 받아넘김) · 공격이 번갈아 선다. 공격이 6초 안에 되풀이돼 버틴 시간의 의심이 안 선다.
func _throw_events(final_t: int, final_ev: Dictionary) -> Array:
	var out: Array = [_dist(1.0, DT.Distance.ENGAGE)]
	var t := 3
	while t < final_t:
		if t % 4 == 3:
			out.append(_strike(float(t), SR.PARRIED if t == 7 else SR.BLOCKED))
		else:
			out.append(_attack(float(t), AR.GRAZE if t <= 9 else AR.BLOCKED, PART.TORSO))
		t += 2
	out.append(final_ev)
	return out


## 열린 패리 하나(recovery초) 뒤 손 예비 0.70의 칼 든 손 공격 하나(결과 result).
func _gap(t: float, recovery: float, result: int) -> Array:
	return [
		_strike(t, SR.PARRIED, {"recovery": recovery}),
		{"type": DuelRecord.ATTACK_START, "t": t + 0.1, "part": HAND, "judge_time": t + 0.1 + 0.70},
		_attack(t + 0.8, result, HAND),
	]


# ================================================================ 이벤트 짓기

func _attack(t: float, result: int, part: int, extra := {}) -> Dictionary:
	var ev := {"type": DuelRecord.ATTACK, "t": t, "result": result, "part": part, "direction": DT.Direction.CENTER, "height": DT.Height.MID,
		"distance": DT.Distance.ENGAGE, "pressed_distance": DT.Distance.ENGAGE, "lunge": false}
	ev.merge(extra, true)
	return ev


func _strike(t: float, result: int, extra := {}) -> Dictionary:
	var ev := {"type": DuelRecord.STRIKE, "t": t, "result": result, "situation": -1, "recovery": 0.0}
	ev.merge(extra, true)
	return ev


func _habit_tell(t: float) -> Dictionary:
	return {"type": DuelRecord.TELL_START, "t": t, "is_habit": true, "attack": null, "strike_time": t + 1.0, "duration": 1.0, "height": -1, "heights": []}


func _stagger(t: float) -> Dictionary:
	return {"type": DuelRecord.STAGGER_START, "t": t, "end_time": t + 3.0}


func _dist(t: float, distance: int, by := "player") -> Dictionary:
	return {"type": DuelRecord.DISTANCE, "t": t, "distance": distance, "by": by}


## 앞의 count개 이벤트로 지은 기록. 새 기록이라 조건이 붙이는 메타가 샐 데가 없다.
func _record(events: Array, count: int, reason: int, elapsed: float) -> DuelRecord:
	var rec := DuelRecord.new()
	for i in count:
		rec.add(events[i] as Dictionary)
	rec.elapsed = elapsed
	if reason != DT.EndReason.NONE:
		rec.ended = true
		rec.end_reason = reason
	return rec


func _check_end(commission: Commission, record: DuelRecord) -> String:
	for condition in commission.conditions:
		var text := condition.check_end(record)
		if text != "":
			return text
	return ""


func _kind(condition: CommissionCondition) -> String:
	if condition is FirstBloodCondition:
		return "FIRST_BLOOD"
	if condition is TargetPartCondition:
		return "TARGET_PART"
	if condition is DisarmCondition:
		return "DISARM"
	if condition is ThrowUndetectedCondition:
		return "THROW_UNDETECTED"
	if condition is SparCondition:
		return "SPAR"
	if condition is HoldCondition:
		return "HOLD"
	if condition is SequenceCondition:
		return "SEQUENCE"
	if condition is TimedCondition:
		return "TIMED"
	if condition is ProvokeCondition:
		return "PROVOKE"
	if condition is ForbidCondition:
		return "FORBID"
	return "OTHER"
