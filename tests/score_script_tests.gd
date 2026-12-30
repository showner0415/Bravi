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
const ROW_COUNT := 562
const KIND_COUNT := 12


func list(_tree: SceneTree) -> Array:
	return [
		{"id": "T490", "name": "대본 채점: 의뢰 ×(해냄 · 실수 · 차례 어김 · 종의 앞뒤 · 버릇 받아냄 · 박수) — 점수 띠와 판이 끝나는 이벤트, 조건 타입 열", "fn": t490_score_scripts},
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
		if bool(row.get("extra", false)):
			if commission.extra_order == null:
				errs.append("[%s] 덤 주문 칸이 없다" % label)
				continue
			commission = commission.with_extra_order()
			label += " · 덤"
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


## 덤 주문을 맡은 사본으로 채점하는 줄(R10b).
func _row_x(path: String, script: String, events: Array, reason: int, lo: int, hi: int, ends: bool, elapsed := -1.0) -> Dictionary:
	var row := _row(path, script, events, reason, lo, hi, ends, elapsed)
	row["extra"] = true
	return row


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
	# 114의 새 의뢰(결정 3005): 몸통 지정(유효타만 본다)
	rows.append(_row(VARIANTS + "usurer_wharf.tres", "해냄",
		[_attack(5.0, AR.GRAZE, PART.LEGS), _attack(9.0, AR.HIT, PART.TORSO)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "usurer_wharf.tres", "실수",
		[_attack(5.0, AR.HIT, PART.SWORD_ARM), _attack(9.0, AR.HIT, PART.TORSO)], win, 70, 70, true))
	# 202의 새 의뢰(결정 3246): 칼 든 팔 지정 · 스침도 — letter_3 줄.
	rows.append(_row(VARIANTS + "milliner_sleeve.tres", "해냄",
		[_attack(5.0, AR.GRAZE, PART.SWORD_ARM), _attack(9.0, AR.HIT, PART.SWORD_ARM)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "milliner_sleeve.tres", "실수",
		[_attack(4.0, AR.GRAZE, PART.TORSO), _attack(6.0, AR.GRAZE, PART.TORSO), _attack(9.0, AR.HIT, PART.HEAD), _attack(13.0, AR.HIT, PART.SWORD_ARM)], win, 50, 50, true))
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
	# 115의 9장 의뢰 둘(결정 3011 · 3013): rite_anselmo는 purse_tomaso의 대련(세 번 · 무너진 상대를 치면 실패)과 같은 칸, rite_lamberto는 hatter_stairs의 차례(다리 스침 → 칼 든 팔 유효타)와 같은 단계라 같은 대본 · 띠.
	rows.append(_row(STORY + "rite_anselmo.tres", "해냄",
		[_attack(2.0, AR.GRAZE, PART.HEAD), _stagger(5.0), _attack(6.0, AR.GRAZE, PART.TORSO), _stagger(12.0), _stagger(19.0)], win, 100, 100, true))
	rows.append(_row(STORY + "rite_anselmo.tres", "실수",
		[_stagger(5.0), _attack(7.0, AR.BLOCKED, PART.TORSO), _stagger(12.0)], timeout, 50, 50, false))
	rows.append(_row(STORY + "rite_lamberto.tres", "해냄",
		[_attack(4.0, AR.GRAZE, PART.LEGS), _attack(8.0, AR.HIT, PART.SWORD_ARM)], win, 100, 100, true))
	rows.append(_row(STORY + "rite_lamberto.tres", "팔 먼저",
		[_attack(4.0, AR.GRAZE, PART.SWORD_ARM), _attack(8.0, AR.GRAZE, PART.LEGS), _attack(12.0, AR.HIT, PART.SWORD_ARM)], win, 75, 75, true))
	# 118의 10장 의뢰 둘(결정 3068 · 3070): draft_nino는 rite_lamberto의 차례를 몸통 스침 → 다리 유효타로(뒤 단계를 먼저 스치면 -25 · 다른 곳 유효타 -30), draft_oddone은 purse_nella의 받아 주기(먼저 댄 칼 35)와 같은 대본 — 받아냄 여섯도 여덟 대본이 채운다.
	rows.append(_row(STORY + "draft_nino.tres", "해냄",
		[_attack(4.0, AR.GRAZE, PART.TORSO), _attack(8.0, AR.HIT, PART.LEGS)], win, 100, 100, true))
	rows.append(_row(STORY + "draft_nino.tres", "다리 먼저",
		[_attack(4.0, AR.GRAZE, PART.LEGS), _attack(8.0, AR.GRAZE, PART.TORSO), _attack(12.0, AR.HIT, PART.LEGS)], win, 75, 75, true))
	rows.append(_row(STORY + "draft_nino.tres", "다른 데 깊이",
		[_attack(4.0, AR.GRAZE, PART.TORSO), _attack(8.0, AR.HIT, PART.SWORD_ARM), _attack(12.0, AR.HIT, PART.LEGS)], win, 70, 70, true))
	rows.append(_row(STORY + "draft_oddone.tres", "해냄", held, win, 100, 100, true))
	rows.append(_row(STORY + "draft_oddone.tres", "실수", rash, win, 65, 65, true))
	rows.append(_row(CHAINS + "relic_2.tres", "해냄", held, win, 100, 100, true))
	rows.append(_row(CHAINS + "relic_2.tres", "실수", rash, win, 55, 55, true))
	# 096d2의 한 갈래 사본(결정 2600): 조건 칸이 blocks_needed 6 · early_touch_penalty 55라 같은 사건을 경로만 바꿔 쓰고 실수 띠는 100 - 55 = 45.
	rows.append(_row(VARIANTS + "milliner_hold_s1_done.tres", "해냄", held, win, 100, 100, true))
	rows.append(_row(VARIANTS + "milliner_hold_s1_done.tres", "실수", rash, win, 45, 45, true))
	# 102의 같은 판 S2(결정 2817): milliner_hold_s2는 milliner_hold_s1_done의 사건 · 띠(100 / 45)를 경로만 바꿔 쓴다. before 셋과 112b의 막 사본 둘(milliner_hold_s2_pre_mask · first_blood_usurer_s2_pre_exam)은 글까지 same_as와 같아 줄이 없다.
	rows.append(_row(VARIANTS + "milliner_hold_s2.tres", "해냄", held, win, 100, 100, true))
	rows.append(_row(VARIANTS + "milliner_hold_s2.tres", "실수", rash, win, 45, 45, true))
	# 204 3266의 milliner_hold_s3(결정 3266): milliner_hold_s2와 같은 판이라 같은 사건 · 띠(100 / 45). milliner_hold_s3_pre_mask는 milliner_hold_s2_pre_mask와 같은 까닭(글까지 milliner_hold_s3과 같은 막 사본)으로 줄이 없다.
	rows.append(_row(VARIANTS + "milliner_hold_s3.tres", "해냄", held, win, 100, 100, true))
	rows.append(_row(VARIANTS + "milliner_hold_s3.tres", "실수", rash, win, 45, 45, true))
	# 112b 2943의 clara_mask_s2(머리 지정 · hit_penalty 30 · graze_penalty 0): 해냄은 머리 유효타 한 번, 실수는 몸통 유효타 뒤 머리.
	rows.append(_row(VARIANTS + "clara_mask_s2.tres", "해냄", [_attack(9.0, AR.HIT, PART.HEAD)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "clara_mask_s2.tres", "실수", [_attack(5.0, AR.HIT, PART.TORSO), _attack(9.0, AR.HIT, PART.HEAD)], win, 70, 70, true))
	# 204의 clara_mask_s3(결정 3266): clara_mask_s2와 같은 판 값이라 같은 사건 · 띠.
	rows.append(_row(VARIANTS + "clara_mask_s3.tres", "해냄", [_attack(9.0, AR.HIT, PART.HEAD)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "clara_mask_s3.tres", "실수", [_attack(5.0, AR.HIT, PART.TORSO), _attack(9.0, AR.HIT, PART.HEAD)], win, 70, 70, true))
	# 204의 throw_match_s3(결정 3264): 칼 든 손 · graze_penalty 0 · hit_penalty 30이라 유효타만 본다 — 다른 데의 스침은 셈하지 않고, 다른 데의 유효타는 −30.
	rows.append(_row(VARIANTS + "throw_match_s3.tres", "해냄", [_attack(5.0, AR.GRAZE, PART.TORSO), _attack(9.0, AR.HIT, PART.SWORD_HAND)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "throw_match_s3.tres", "실수", [_attack(5.0, AR.HIT, PART.TORSO), _attack(9.0, AR.HIT, PART.SWORD_HAND)], win, 70, 70, true))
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
	# R11r3: 종 95 · 40(결정 5345) — 해냄은 종 안, 늦음은 종을 넘겨 끝내면 -30.
	rows.append(_row(CHAINS + "physician_1.tres", "늦음",
		[_stagger(75.0), _stagger(85.0), _stagger(110.0)], win, 70, 70, true, 111.0))
	rows.append(_row(CHAINS + "physician_3.tres", "늦음",
		[_attack(6.0, AR.GRAZE, PART.TORSO), _attack(55.0, AR.HIT, PART.TORSO)], win, 70, 70, true, 55.0))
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
		_throw_events(31, _strike(31.0, SR.HIT, {"situation": DT.Situation.WRONG_GUARD})), DT.EndReason.PLAYER_DEFEATED, 100, 100, false, 33.0))
	rows.append(_row(VARIANTS + "throw_bet_s1_kept.tres", "실수",
		_throw_events(17, _strike(17.0, SR.HIT, {"situation": DT.Situation.WRONG_GUARD})), DT.EndReason.PLAYER_DEFEATED, 70, 70, false, 18.0))
	rows.append(_row(VARIANTS + "usurer_hand_s1_done.tres", "해냄",
		[_attack(5.0, AR.GRAZE, PART.TORSO), _attack(9.0, AR.HIT, PART.SWORD_HAND)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "usurer_hand_s1_done.tres", "실수",
		[_attack(5.0, AR.HIT, PART.TORSO), _attack(9.0, AR.HIT, PART.SWORD_HAND)], win, 70, 70, true))
	# 096c2의 놀라움 둘(결정 2576): draper_belt는 R09f에서 찌르기 금지(5170)라 줄을 R09f 묶음으로 옮겼다(left · right 선언 뒤), dance_hall은 spar(= masterpiece_3)와 같은 칸이라 같은 사건을 경로만 바꿔 쓴다.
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
	rows.append(_row(VARIANTS + "draper_apron_s3.tres", "해냄",
		[_attack(5.0, AR.GRAZE, PART.HEAD), _attack(9.0, AR.HIT, PART.TORSO)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "draper_apron_s3.tres", "실수",
		[_attack(5.0, AR.HIT, PART.SWORD_ARM), _attack(9.0, AR.HIT, PART.TORSO)], win, 70, 70, true))
	for legs_copy in ["legs_only_s2.tres", "legs_only_s2_kept.tres", "legs_only_s3.tres", "legs_only_s3_kept.tres"]:
		rows.append(_row(VARIANTS + legs_copy, "해냄",
			[_attack(4.0, AR.BLOCKED, PART.TORSO), _attack(9.0, AR.HIT, PART.LEGS)], win, 100, 100, true))
		rows.append(_row(VARIANTS + legs_copy, "실수",
			[_attack(4.0, AR.GRAZE, PART.TORSO), _attack(8.0, AR.GRAZE, PART.SWORD_ARM)], timeout, 0, 0, false))
	rows.append(_row(VARIANTS + "first_blood_usurer_s2.tres", "해냄", first_ok, win, 100, 100, true))
	rows.append(_row(VARIANTS + "first_blood_usurer_s2.tres", "실수", first_bad, win, 40, 40, true))
	# 205의 같은 판 S3: draper_apron_s3 · legs_only_s3(와 _kept) · first_blood_usurer_s3는 S2의 사건 · 띠를, usurer_exam_s3은 dance_hall(대련 셋 · 0/25/50 · 벰 0)의 사건 · 띠를 경로만 바꿔 쓴다. first_blood_usurer_s3_pre_exam은 first_blood_usurer_s3와 글까지 같은 쌍둥이라 줄이 없다.
	rows.append(_row(VARIANTS + "first_blood_usurer_s3.tres", "해냄", first_ok, win, 100, 100, true))
	rows.append(_row(VARIANTS + "first_blood_usurer_s3.tres", "실수", first_bad, win, 40, 40, true))
	rows.append(_row(VARIANTS + "usurer_exam_s3.tres", "해냄",
		[_attack(2.0, AR.GRAZE, PART.HEAD), _stagger(5.0), _attack(6.0, AR.GRAZE, PART.TORSO), _stagger(12.0), _stagger(19.0)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "usurer_exam_s3.tres", "실수",
		[_stagger(5.0), _attack(7.0, AR.BLOCKED, PART.TORSO), _stagger(12.0)], timeout, 50, 50, false))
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
		_throw_events(31, _strike(31.0, SR.HIT, {"situation": DT.Situation.WRONG_GUARD})), DT.EndReason.PLAYER_DEFEATED, 100, 100, false, 33.0))
	rows.append(_row(THROW_PATH, "실수",
		_throw_events(17, _strike(17.0, SR.HIT, {"situation": DT.Situation.WRONG_GUARD})), DT.EndReason.PLAYER_DEFEATED, 70, 70, false, 18.0))
	# R09b(결정 5120 · 5121): 치지 않고 막기만 하다 막으려다 맞아 지면 닿음 한 줄(+15)만 남는다.
	rows.append(_row(THROW_PATH, "막기만", _throw_guard_only(DT.Situation.WRONG_GUARD), DT.EndReason.PLAYER_DEFEATED, 85, 85, false, 40.0))
	# 102의 같은 판 S2 둘(결정 2817): throw_match_s2 · throw_bet_s2는 THROW_PATH의 사건 · 띠(100 / 70)를 경로만 바꿔 쓴다(결정 5121로 wrong_guard_suspicion 0). 204의 throw_bet_s3(결정 3265)도 같은 판이다.
	for s2_name: String in ["throw_match_s2.tres", "throw_bet_s2.tres", "throw_bet_s3.tres"]:
		rows.append(_row(VARIANTS + s2_name, "해냄",
			_throw_events(31, _strike(31.0, SR.HIT, {"situation": DT.Situation.WRONG_GUARD})), DT.EndReason.PLAYER_DEFEATED, 100, 100, false, 33.0))
		rows.append(_row(VARIANTS + s2_name, "실수",
			_throw_events(17, _strike(17.0, SR.HIT, {"situation": DT.Situation.WRONG_GUARD})), DT.EndReason.PLAYER_DEFEATED, 70, 70, false, 18.0))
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
	# R09d의 밀착에서 끝내기 판 둘(결정 5130): 끝낸 유효타의 간격만 본다 - 앞의 밀착 유효타는 구하지 않는다. 밖에서 끝내면 -30.
	var close := {"distance": DT.Distance.CLOSE, "pressed_distance": DT.Distance.CLOSE}
	rows.append(_row(TRIALS + "r09d_close_mask.tres", "해냄",
		[_dist(3.0, DT.Distance.CLOSE), _attack(5.0, AR.GRAZE, PART.TORSO, close), _attack(7.0, AR.HIT, PART.TORSO, close)], win, 100, 100, true))
	rows.append(_row(TRIALS + "r09d_close_mask.tres", "교전",
		[_attack(5.0, AR.GRAZE, PART.TORSO), _attack(9.0, AR.HIT, PART.TORSO)], win, 70, 70, true))
	rows.append(_row(TRIALS + "r09d_close_legs.tres", "해냄",
		[_dist(2.0, DT.Distance.CLOSE), _attack(4.0, AR.GRAZE, PART.TORSO, close), _attack(6.0, AR.HIT, PART.LEGS, close)], win, 100, 100, true))
	rows.append(_row(TRIALS + "r09d_close_legs.tres", "밀착 헛방",
		[_dist(3.0, DT.Distance.CLOSE), _attack(5.0, AR.HIT, PART.TORSO, close), _dist(7.0, DT.Distance.ENGAGE, "bind"), _attack(10.0, AR.HIT, PART.LEGS)], win, 40, 40, true))
	# R09d의 버릇 피하기 판 둘(결정 5134): 버릇의 예비 동작이 시작될 때마다 -25. 막힘 · 밀침은 어김이 아니다.
	rows.append(_row(TRIALS + "r09d_avoid_scold.tres", "해냄",
		[_strike(3.0, SR.BLOCKED), _strike(6.0, SR.BLOCKED), _attack(8.0, AR.GRAZE, PART.TORSO), _strike(11.0, SR.BLOCKED), _strike(14.0, SR.PARRIED), _attack(18.0, AR.HIT, PART.TORSO)], win, 100, 100, true))
	rows.append(_row(TRIALS + "r09d_avoid_scold.tres", "막기만",
		[_strike(3.0, SR.BLOCKED), _strike(6.0, SR.BLOCKED), _strike(9.0, SR.BLOCKED), _habit_tell(11.0), _strike(12.0, SR.BLOCKED), _strike(15.0, SR.BLOCKED), _strike(18.0, SR.BLOCKED), _strike(21.0, SR.BLOCKED),
		_habit_tell(23.0), _strike(24.0, SR.PARRIED), _attack(28.0, AR.HIT, PART.TORSO)], win, 50, 50, true))
	rows.append(_row(TRIALS + "r09d_avoid_shove.tres", "해냄",
		[_attack(5.0, AR.GRAZE, PART.TORSO), _attack(9.0, AR.HIT, PART.TORSO)], win, 100, 100, true))
	rows.append(_row(TRIALS + "r09d_avoid_shove.tres", "붙어 있음",
		[_dist(2.0, DT.Distance.CLOSE), _habit_tell(8.0), _strike(9.0, SR.BLOCKED, {"shove": true}), _attack(14.0, AR.HIT, PART.TORSO)], win, 75, 75, true))
	# R09f의 덧조건 얹기(결정 5170~5177): 본 조건 그대로, A -30 · B · 금지 -25 · 빨리 -30.
	rows.append(_row(CHAINS + "veteran_1.tres", "해냄",
		[_attack(4.0, AR.GRAZE, PART.TORSO), _dist(6.0, DT.Distance.CLOSE), _attack(7.0, AR.HIT, PART.TORSO, close)], win, 100, 100, true))
	rows.append(_row(CHAINS + "veteran_1.tres", "교전",
		[_attack(4.0, AR.GRAZE, PART.TORSO), _attack(9.0, AR.HIT, PART.TORSO)], win, 70, 70, true))
	rows.append(_row(CHAINS + "veteran_1.tres", "붙어 밀침",
		[_dist(2.0, DT.Distance.CLOSE), _habit_tell(8.0), _strike(9.0, SR.BLOCKED, {"shove": true}), _dist(9.5, DT.Distance.ENGAGE, "shove"), _dist(11.0, DT.Distance.CLOSE), _attack(12.0, AR.HIT, PART.TORSO, close)], win, 75, 75, true))
	# C3: 칼 든 팔(dyers_1)은 유효타만 본다 + A, 춤 사범(dance_beat)은 첫 피 + 꾸짖음 금지(B).
	rows.append(_row(CHAINS + "dyers_1.tres", "해냄",
		[_attack(4.0, AR.GRAZE, PART.TORSO), _dist(6.0, DT.Distance.CLOSE), _attack(7.0, AR.HIT, PART.SWORD_ARM, close)], win, 100, 100, true))
	rows.append(_row(CHAINS + "dyers_1.tres", "교전",
		[_attack(4.0, AR.GRAZE, PART.TORSO), _attack(9.0, AR.HIT, PART.SWORD_ARM)], win, 70, 70, true))
	rows.append(_row(VARIANTS + "dance_beat.tres", "해냄",
		[_strike(3.0, SR.BLOCKED), _strike(6.0, SR.BLOCKED), _attack(8.0, AR.GRAZE, PART.TORSO), _strike(11.0, SR.BLOCKED), _attack(14.0, AR.HIT, PART.TORSO)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "dance_beat.tres", "막기만",
		[_strike(3.0, SR.BLOCKED), _strike(6.0, SR.BLOCKED), _strike(9.0, SR.BLOCKED), _habit_tell(11.0), _strike(12.0, SR.BLOCKED), _attack(16.0, AR.HIT, PART.TORSO)], win, 75, 75, true))
	# C4: 염색장 웅덩이(raffaele_pond)는 칼 든 팔 + 빨리, 포목상 띠(draper_belt)는 몸통 + 찌르기 금지, 항소(appeal_2)는 몸통 + 물러섬 금지.
	rows.append(_row(VARIANTS + "raffaele_pond.tres", "창 안",
		[_attack(8.0, AR.GRAZE, PART.TORSO), _attack(20.0, AR.HIT, PART.SWORD_ARM, right)], win, 100, 100, true, 20.0))
	rows.append(_row(VARIANTS + "raffaele_pond.tres", "늦음",
		[_attack(8.0, AR.GRAZE, PART.TORSO), _attack(125.0, AR.HIT, PART.SWORD_ARM, right)], win, 70, 70, true, 125.0))
	rows.append(_row(VARIANTS + "draper_belt.tres", "해냄",
		[_attack(5.0, AR.GRAZE, PART.HEAD, left), _attack(9.0, AR.HIT, PART.TORSO, right)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "draper_belt.tres", "찌름",
		[_attack(4.0, AR.BLOCKED, PART.TORSO), _attack(9.0, AR.HIT, PART.TORSO, left)], win, 75, 75, true))
	rows.append(_row(CHAINS + "appeal_2.tres", "해냄",
		[_dist(3.0, DT.Distance.FAR, "withdraw"), _dist(5.0, DT.Distance.ENGAGE), _attack(9.0, AR.HIT, PART.TORSO)], win, 100, 100, true))
	rows.append(_row(CHAINS + "appeal_2.tres", "물러섬",
		[_dist(3.0, DT.Distance.FAR), _dist(5.0, DT.Distance.ENGAGE), _attack(9.0, AR.HIT, PART.TORSO)], win, 75, 75, true))
	# R10c ㄱ(결정 5256~5258): 아버지 칼 첫 판은 칼 든 팔 + 빨리, 군적 이의는 칼 든 손 + 늦게(-50), 레이스 둘째 판은 칼 든 팔 + 찌르기 금지.
	rows.append(_row(CHAINS + "fathers_sword_1.tres", "창 안",
		[_attack(8.0, AR.GRAZE, PART.TORSO), _attack(20.0, AR.HIT, PART.SWORD_ARM, right)], win, 100, 100, true, 20.0))
	rows.append(_row(CHAINS + "fathers_sword_1.tres", "늦음",
		[_attack(8.0, AR.GRAZE, PART.TORSO), _attack(125.0, AR.HIT, PART.SWORD_ARM, right)], win, 70, 70, true, 125.0))
	rows.append(_row(CHAINS + "veteran_3.tres", "창 안",
		[_attack(10.0, AR.GRAZE, PART.TORSO), _attack(125.0, AR.HIT, PART.SWORD_HAND, right)], win, 100, 100, true, 125.0))
	rows.append(_row(CHAINS + "veteran_3.tres", "일찍",
		[_attack(10.0, AR.GRAZE, PART.TORSO), _attack(20.0, AR.HIT, PART.SWORD_HAND, right)], win, 50, 50, true, 20.0))
	rows.append(_row(CHAINS + "lace_2.tres", "해냄",
		[_attack(5.0, AR.GRAZE, PART.TORSO, left), _attack(9.0, AR.HIT, PART.SWORD_ARM, right)], win, 100, 100, true))
	rows.append(_row(CHAINS + "lace_2.tres", "찌름",
		[_attack(4.0, AR.BLOCKED, PART.TORSO), _attack(9.0, AR.HIT, PART.SWORD_ARM, right)], win, 75, 75, true))
	# R10c ㄴ(결정 5268 · 5270): 장인 시험 둘째 판은 받아 주기 8 + 맞음 금지(-25), 도장 첫 판은 대련 + 빨리(-30).
	rows.append(_row(CHAINS + "masterpiece_2.tres", "한 번 맞음",
		[_strike(3.0, SR.BLOCKED), _strike(5.0, SR.BLOCKED), _strike(7.0, SR.BLOCKED), _strike(9.0, SR.GRAZE, {"posture_loss": 1}),
		_strike(11.0, SR.BLOCKED), _strike(13.0, SR.BLOCKED), _strike(15.0, SR.BLOCKED), _strike(17.0, SR.BLOCKED), _strike(19.0, SR.BLOCKED),
		_attack(22.0, AR.HIT, PART.TORSO)], win, 75, 75, true))
	rows.append(_row(CHAINS + "masterpiece_2.tres", "먼저 대고 맞음",
		[_strike(3.0, SR.BLOCKED), _attack(4.0, AR.GRAZE, PART.TORSO), _strike(6.0, SR.BLOCKED), _strike(8.0, SR.BLOCKED), _strike(10.0, SR.GRAZE, {"posture_loss": 1}),
		_strike(12.0, SR.BLOCKED), _strike(14.0, SR.BLOCKED), _strike(16.0, SR.BLOCKED), _strike(18.0, SR.BLOCKED), _strike(20.0, SR.BLOCKED),
		_attack(23.0, AR.HIT, PART.TORSO)], win, 30, 30, true))
	rows.append(_row(CHAINS + "dojo_1.tres", "창 안",
		[_attack(2.0, AR.GRAZE, PART.TORSO), _stagger(5.0), _stagger(12.0), _stagger(19.0)], win, 100, 100, true, 20.0))
	rows.append(_row(CHAINS + "dojo_1.tres", "늦음",
		[_stagger(40.0), _stagger(80.0), _stagger(124.0)], win, 70, 70, true, 125.0))
	# R09e의 관중 앞에서 판 둘(결정 5144): 받아넘김 · 머리 스침 · 런지 박수, 같은 재주는 한 번까지, 모자라면 -25. 머리 '피함'(BLOCKED · dodged)과 막힌 런지는 박수가 아니다.
	var lunge_far := {"lunge": true, "pressed_distance": DT.Distance.FAR}
	rows.append(_row(TRIALS + "r09e_crowd_ball.tres", "박수 참",
		[_strike(4.0, SR.PARRIED), _attack(12.0, AR.GRAZE, PART.HEAD), _attack(22.0, AR.GRAZE, PART.TORSO, lunge_far), _attack(25.0, AR.GRAZE, PART.TORSO), _attack(30.0, AR.HIT, PART.TORSO)], win, 100, 100, true))
	rows.append(_row(TRIALS + "r09e_crowd_ball.tres", "모자람",
		[_strike(4.0, SR.PARRIED), _attack(6.0, AR.GRAZE, PART.TORSO), _attack(12.0, AR.HIT, PART.TORSO)], win, 50, 50, true))
	rows.append(_row(TRIALS + "r09e_crowd_ball.tres", "한 손만",
		[_strike(4.0, SR.PARRIED), _strike(8.0, SR.PARRIED), _strike(12.0, SR.PARRIED), _strike(16.0, SR.PARRIED), _strike(20.0, SR.PARRIED), _attack(25.0, AR.HIT, PART.TORSO)], win, 50, 50, true))
	# R09i(결정 5215~5219): 판마다 재주가 다르다. 옛 셋("받아넘김 · 머리 · 런지")은 그 판의 가름대로 off가 되어 50점이다.
	rows.append(_row(CHAINS + "town_gown_3.tres", "박수 참",
		[_strike_cover(6.0, [0]), _attack(6.5, AR.GRAZE, PART.TORSO), _attack(12.0, AR.GRAZE, HAND), _attack(22.0, AR.GRAZE, PART.TORSO, lunge_far), _attack(30.0, AR.HIT, PART.TORSO)], win, 100, 100, true))
	rows.append(_row(CHAINS + "town_gown_3.tres", "옛 셋",
		[_strike(4.0, SR.PARRIED), _attack(12.0, AR.GRAZE, PART.HEAD), _attack(22.0, AR.GRAZE, PART.TORSO, lunge_far), _attack(30.0, AR.HIT, PART.TORSO)], win, 50, 50, true))
	rows.append(_row(CHAINS + "town_gown_3.tres", "가린 판의 손",
		[_strike_cover(6.0, [0]), _attack(6.5, AR.GRAZE, HAND), _strike_cover(10.0, [0]), _attack(10.5, AR.GRAZE, HAND), _attack(20.0, AR.HIT, PART.TORSO)], win, 75, 75, true))
	rows.append(_row(CHAINS + "relic_3.tres", "박수 참",
		[_tell(3.0, true, 2), _strike(4.0, SR.BLOCKED, {"next_strike": 4.6}), _strike(4.6, SR.BLOCKED, {"next_strike": 5.2}), _strike(5.2, SR.BLOCKED),
		_attack(6.0, AR.GRAZE, PART.HEAD), _habit_tell(7.0), _strike(8.0, SR.BLOCKED, {"next_strike": 8.6}), _strike(8.6, SR.BLOCKED), _attack(30.0, AR.HIT, PART.TORSO)], win, 100, 100, true))
	rows.append(_row(CHAINS + "relic_3.tres", "옛 셋",
		[_strike(4.0, SR.PARRIED), _attack(12.0, AR.GRAZE, PART.HEAD), _attack(22.0, AR.GRAZE, PART.TORSO, lunge_far), _attack(30.0, AR.HIT, PART.TORSO)], win, 50, 50, true))
	rows.append(_row(CHAINS + "relic_3.tres", "뚫린 휩쓸기",
		[_tell(3.0, true, 2), _strike(4.0, SR.BLOCKED, {"next_strike": 4.6}), _strike(4.6, SR.GRAZE, {"next_strike": 5.2, "guard_miss": &"regrip"}), _strike(5.2, SR.BLOCKED),
		_attack(8.0, AR.GRAZE, PART.HEAD), _habit_tell(9.0), _strike(10.5, SR.PARRIED), _attack(20.0, AR.HIT, PART.TORSO)], win, 75, 75, true))
	rows.append(_row(CHAINS + "dojo_2.tres", "박수 참",
		[_tell(3.0), _feint(3.8), _strike(4.5, SR.PARRIED), _attack(5.0, AR.GRAZE, PART.SWORD_ARM), _habit_tell(7.0), _strike(8.0, SR.BLOCKED), _attack(12.0, AR.GRAZE, PART.HEAD), _attack(30.0, AR.HIT, PART.TORSO)], win, 100, 100, true))
	rows.append(_row(CHAINS + "dojo_2.tres", "옛 셋",
		[_tell(3.0), _strike(4.5, SR.PARRIED), _attack(12.0, AR.GRAZE, PART.HEAD), _attack(22.0, AR.GRAZE, PART.TORSO, lunge_far), _attack(30.0, AR.HIT, PART.TORSO)], win, 50, 50, true))
	rows.append(_row(CHAINS + "dojo_2.tres", "속은 칼",
		[_tell(3.0), _feint(3.8, true), _strike(4.5, SR.PARRIED, {"bitten": true}), _attack(6.0, AR.GRAZE, PART.SWORD_ARM), _habit_tell(8.0), _strike(9.0, SR.BLOCKED), _attack(12.0, AR.GRAZE, PART.HEAD), _attack(30.0, AR.HIT, PART.TORSO)], win, 75, 75, true))
	rows.append(_row(TRIALS + "r09e_crowd_guild.tres", "박수 참",
		[_strike(4.0, SR.PARRIED), _attack(10.0, AR.GRAZE, PART.TORSO, {"meet": &"hit"}), _habit_tell(14.0), _strike(15.0, SR.BLOCKED, {"next_strike": 15.6}), _strike(15.6, SR.BLOCKED, {"next_strike": 16.2}), _strike(16.2, SR.BLOCKED), _attack(30.0, AR.HIT, PART.TORSO)], win, 100, 100, true))
	rows.append(_row(TRIALS + "r09e_crowd_guild.tres", "옛 셋",
		[_strike(4.0, SR.PARRIED), _attack(12.0, AR.GRAZE, PART.HEAD), _attack(22.0, AR.GRAZE, PART.TORSO, lunge_far), _attack(30.0, AR.HIT, PART.TORSO)], win, 50, 50, true))
	rows.append(_row(TRIALS + "r09e_crowd_guild.tres", "맞받은 머리",
		[_attack(10.0, AR.GRAZE, PART.HEAD, {"meet": &"hit"}), _attack(14.0, AR.GRAZE, PART.HEAD), _strike(16.0, SR.PARRIED), _attack(20.0, AR.HIT, PART.TORSO)], win, 75, 75, true))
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
		[_attack(8.0, AR.GRAZE, PART.TORSO), _attack(45.0, AR.HIT, PART.SWORD_ARM, right)], win, 70, 70, true, 45.0))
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
	# 120d2의 같은 판 사본(3158): draper_gown_s1_paid는 draper_gown 두 줄의 사건 · 띠를 경로만 바꿔 쓴다.
	rows.append(_row(VARIANTS + "draper_gown_s1_paid.tres", "해냄",
		[_attack(4.0, AR.GRAZE, PART.TORSO), _attack(8.0, AR.GRAZE, PART.SWORD_ARM), _attack(12.0, AR.HIT, HAND)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "draper_gown_s1_paid.tres", "거꾸로",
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
	# R08f의 끌어내기 판(결정 5063): 끝 부위는 갈음 전 지정 부위. 셋 모두 N 2(사용자 값 5116).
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
		_attack(20.0, AR.HIT, HAND)], win, 50, 50, true))
	# R09g의 끌어내기 진짜 판(결정 5189): 다리로 끝내고, 물러서 헛치게 한 반응은 안 센다.
	rows.append(_row(VARIANTS + "customs_boots.tres", "해냄",
		[_habit_tell(5.0), _strike(6.0, SR.BLOCKED), _habit_tell(10.0), _strike(11.0, SR.BLOCKED), _habit_tell(15.0), _strike(16.0, SR.PARRIED),
		_attack(20.0, AR.HIT, PART.LEGS)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "customs_boots.tres", "물러섬",
		[_habit_tell(5.0), _strike(6.0, SR.WHIFF), _habit_tell(10.0), _strike(11.0, SR.WHIFF), _habit_tell(15.0), _strike(16.0, SR.WHIFF),
		_attack(20.0, AR.HIT, PART.LEGS)], win, 25, 25, true))
	rows.append(_row(VARIANTS + "dance_booth.tres", "해냄",
		[_habit_tell(4.0), _strike(5.0, SR.BLOCKED), _habit_tell(9.0), _strike(10.0, SR.PARRIED),
		_attack(14.0, AR.HIT, PART.TORSO)], win, 100, 100, true))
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
	# inn_2(첫 피 + 종 전, 종 70초 — 116a2 3031: 6단 봇 L 79.6초, 띠 2 천장 q 0.95 안): letter_2 줄 — 종 뒤에 끝내면 -30.
	rows.append(_row(CHAINS + "inn_2.tres", "창 안",
		[_attack(8.0, AR.GRAZE, PART.TORSO), _attack(20.0, AR.HIT, PART.TORSO)], win, 100, 100, true, 20.0))
	rows.append(_row(CHAINS + "inn_2.tres", "늦음",
		[_attack(8.0, AR.GRAZE, PART.TORSO), _attack(100.0, AR.HIT, PART.TORSO)], win, 70, 70, true, 100.0))
	# letter_2(첫 피 + 종 전): r08c_before_feast 줄 — 종(55초 — 116a 3023: 7단 봇 L 60.2초, 띠 2 천장 q 0.95 안) 뒤에 끝내면 -30.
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
	# leaflet_2(차례 다리 → 몸통): dandy_refusal 줄. marketday_4(첫 피 + 종 전, 종 50초 — 116a 3023: 끝 단 봇 L 64.7초, 띠 3 천장 q 0.85 안): letter_2 줄. leaflet_4(무장 해제): inn_3 줄.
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
	# 116의 판 여덟(㉤ 포도밭 · ㉥ 나루): 같은 조건의 앞 줄을 경로만 바꿔 쓴다. 종은 vineyard_3 80초(종 뒤, -50) · ferry_4 40초(종 전, -30).
	rows.append(_row(CHAINS + "vineyard_1.tres", "해냄",
		[_attack(5.0, AR.GRAZE, PART.SWORD_HAND), _attack(9.0, AR.HIT, PART.SWORD_HAND)], win, 100, 100, true))
	rows.append(_row(CHAINS + "vineyard_1.tres", "다른 데",
		[_attack(4.0, AR.GRAZE, PART.TORSO), _attack(9.0, AR.HIT, PART.SWORD_HAND)], win, 90, 90, true))
	rows.append(_row(CHAINS + "ferry_1.tres", "첫 피",
		[_attack(10.0, AR.HIT, PART.TORSO)], win, 100, 100, true))
	rows.append(_row(CHAINS + "ferry_1.tres", "머리",
		[_attack(9.0, AR.HIT, PART.HEAD)], win, 40, 40, true))
	rows.append(_row(CHAINS + "vineyard_2.tres", "해냄",
		[_attack(9.0, AR.HIT, PART.LEGS)], win, 100, 100, true))
	rows.append(_row(CHAINS + "vineyard_2.tres", "다른 데",
		[_attack(4.0, AR.GRAZE, PART.SWORD_ARM), _attack(9.0, AR.HIT, PART.LEGS)], win, 90, 90, true))
	rows.append(_row(CHAINS + "ferry_2.tres", "해냄",
		[_attack(9.0, AR.HIT, PART.SWORD_ARM)], win, 100, 100, true))
	rows.append(_row(CHAINS + "ferry_2.tres", "다른 데",
		[_attack(4.0, AR.GRAZE, PART.LEGS), _attack(9.0, AR.HIT, PART.SWORD_ARM)], win, 90, 90, true))
	rows.append(_row(CHAINS + "vineyard_3.tres", "창 안",
		[_attack(10.0, AR.GRAZE, PART.TORSO), _attack(85.0, AR.HIT, PART.TORSO)], win, 100, 100, true, 85.0))
	rows.append(_row(CHAINS + "vineyard_3.tres", "일찍",
		[_attack(20.0, AR.HIT, PART.TORSO)], win, 50, 50, true, 20.0))
	rows.append(_row(CHAINS + "ferry_3.tres", "세 번",
		[_attack(2.0, AR.GRAZE, PART.HEAD), _stagger(5.0), _attack(6.0, AR.GRAZE, PART.TORSO), _stagger(12.0), _stagger(19.0)], win, 100, 100, true))
	rows.append(_row(CHAINS + "ferry_3.tres", "피",
		[_stagger(5.0), _stagger(12.0), _attack(13.0, AR.HIT, PART.TORSO)], win, 0, 0, true))
	rows.append(_row(CHAINS + "vineyard_4.tres", "첫 피",
		[_attack(10.0, AR.HIT, PART.LEGS)], win, 100, 100, true))
	rows.append(_row(CHAINS + "vineyard_4.tres", "머리",
		[_attack(9.0, AR.HIT, PART.HEAD)], win, 40, 40, true))
	rows.append(_row(CHAINS + "ferry_4.tres", "창 안",
		[_attack(8.0, AR.GRAZE, PART.TORSO), _attack(30.0, AR.HIT, PART.TORSO)], win, 100, 100, true, 30.0))
	rows.append(_row(CHAINS + "ferry_4.tres", "늦음",
		[_attack(50.0, AR.HIT, PART.TORSO)], win, 70, 70, true, 50.0))
	# hive_verdict(몸통 · 유효타만 + 종 뒤): dojo_3 줄 — 종(65초 — 116a2 3032) 앞에서 끝내면 -50. 해냄은 125초에 끝.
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
	# 113c의 한 번뿐인 판 일곱(2983): 같은 조건의 앞 줄을 경로만 바꿔 쓴다. ines_mill(받아 주기 여덟): purse_nella 줄. draper_tent(첫 피 + 밀착에서 끝내기): veteran_1 줄에서 버릇 사건을 뺀 꼴.
	rows.append(_row(VARIANTS + "ines_mill.tres", "해냄", held, win, 100, 100, true))
	rows.append(_row(VARIANTS + "ines_mill.tres", "실수", rash, win, 65, 65, true))
	rows.append(_row(VARIANTS + "draper_tent.tres", "해냄",
		[_attack(4.0, AR.GRAZE, PART.TORSO), _dist(6.0, DT.Distance.CLOSE), _attack(7.0, AR.HIT, PART.TORSO, close)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "draper_tent.tres", "교전",
		[_attack(4.0, AR.GRAZE, PART.TORSO), _attack(9.0, AR.HIT, PART.TORSO)], win, 70, 70, true))
	# tomaso_oven(칼 든 손 · 스침도) · dance_masque(몸통 · 스침도): physician_2 줄 — 다른 부위 스침 -10 둘 · 다른 부위 유효타 -30.
	rows.append(_row(VARIANTS + "tomaso_oven.tres", "해냄",
		[_attack(5.0, AR.GRAZE, PART.SWORD_HAND), _attack(9.0, AR.HIT, PART.SWORD_HAND)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "tomaso_oven.tres", "실수",
		[_attack(4.0, AR.GRAZE, PART.SWORD_ARM), _attack(6.0, AR.GRAZE, PART.SWORD_ARM), _attack(9.0, AR.HIT, PART.HEAD), _attack(13.0, AR.HIT, PART.SWORD_HAND)],
		win, 50, 50, true))
	rows.append(_row(VARIANTS + "dance_masque.tres", "해냄",
		[_attack(5.0, AR.GRAZE, PART.TORSO), _attack(9.0, AR.HIT, PART.TORSO)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "dance_masque.tres", "실수",
		[_attack(4.0, AR.GRAZE, PART.SWORD_ARM), _attack(6.0, AR.GRAZE, PART.SWORD_ARM), _attack(9.0, AR.HIT, PART.HEAD), _attack(13.0, AR.HIT, PART.TORSO)],
		win, 50, 50, true))
	# giovanna_chest(칼 든 팔 · 유효타만 + 멀리로 물러섬 금지): letter_4 줄 — 물러섬 -25. usurer_tavern(칼 든 손 · 스침도 — 무장 해제의 대체, 113c 2985): tomaso_oven 꼴. hatter_apprentice(첫 피): wedding_2 줄.
	rows.append(_row(VARIANTS + "giovanna_chest.tres", "해냄",
		[_dist(2.0, DT.Distance.CLOSE), _dist(4.0, DT.Distance.ENGAGE), _attack(8.0, AR.HIT, PART.SWORD_ARM, left)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "giovanna_chest.tres", "물러섬",
		[_dist(2.0, DT.Distance.FAR), _dist(4.0, DT.Distance.ENGAGE), _attack(8.0, AR.HIT, PART.SWORD_ARM)], win, 75, 75, true))
	rows.append(_row(VARIANTS + "usurer_tavern.tres", "해냄",
		[_attack(5.0, AR.GRAZE, PART.SWORD_HAND), _attack(9.0, AR.HIT, PART.SWORD_HAND)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "usurer_tavern.tres", "실수",
		[_attack(4.0, AR.GRAZE, PART.SWORD_ARM), _attack(6.0, AR.GRAZE, PART.SWORD_ARM), _attack(9.0, AR.HIT, PART.HEAD), _attack(13.0, AR.HIT, PART.SWORD_HAND)],
		win, 50, 50, true))
	rows.append(_row(VARIANTS + "hatter_apprentice.tres", "해냄",
		[_attack(6.0, AR.GRAZE, PART.TORSO), _attack(10.0, AR.HIT, PART.TORSO)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "hatter_apprentice.tres", "실수",
		[_attack(4.0, AR.BLOCKED, PART.TORSO), _attack(9.0, AR.HIT, PART.HEAD)], win, 40, 40, true))
	# 113d의 한 번뿐인 판 여섯(2989): 같은 조건의 앞 줄을 경로만 바꿔 쓴다. adele_pass(첫 피): hatter_apprentice 줄. pippo_smoke(몸통 유효타만 + 밀착에서 끝내기): dyers_1 줄의 끝 부위만 몸통. gambler_tent(무장 해제 셋): inn_3 줄.
	rows.append(_row(VARIANTS + "adele_pass.tres", "해냄",
		[_attack(6.0, AR.GRAZE, PART.TORSO), _attack(10.0, AR.HIT, PART.TORSO)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "adele_pass.tres", "실수",
		[_attack(4.0, AR.BLOCKED, PART.TORSO), _attack(9.0, AR.HIT, PART.HEAD)], win, 40, 40, true))
	rows.append(_row(VARIANTS + "pippo_smoke.tres", "해냄",
		[_attack(4.0, AR.GRAZE, PART.TORSO), _dist(6.0, DT.Distance.CLOSE), _attack(7.0, AR.HIT, PART.TORSO, close)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "pippo_smoke.tres", "교전",
		[_attack(4.0, AR.GRAZE, PART.TORSO), _attack(9.0, AR.HIT, PART.TORSO)], win, 70, 70, true))
	rows.append(_row(VARIANTS + "gambler_tent.tres", "해냄", disarm_ok, win, 100, 100, true))
	rows.append(_row(VARIANTS + "gambler_tent.tres", "실수", disarm_bad, timeout, 20, 20, false))
	rows.append(_row(VARIANTS + "ines_crowd.tres", "해냄", disarm_ok, win, 100, 100, true))
	rows.append(_row(VARIANTS + "ines_crowd.tres", "실수", disarm_bad, timeout, 20, 20, false))
	# orsola_moot(다리 · 스침도): physician_2 줄에서 노림 부위만 다리. hive_boar(받아 주기 여덟): relic_2 줄. dojo_zanobi(대련 셋): purse_tomaso 줄.
	rows.append(_row(VARIANTS + "orsola_moot.tres", "해냄",
		[_attack(5.0, AR.GRAZE, PART.LEGS), _attack(9.0, AR.HIT, PART.LEGS)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "orsola_moot.tres", "실수",
		[_attack(4.0, AR.GRAZE, PART.SWORD_ARM), _attack(6.0, AR.GRAZE, PART.SWORD_ARM), _attack(9.0, AR.HIT, PART.HEAD), _attack(13.0, AR.HIT, PART.LEGS)],
		win, 50, 50, true))
	rows.append(_row(VARIANTS + "hive_boar.tres", "해냄", held, win, 100, 100, true))
	rows.append(_row(VARIANTS + "hive_boar.tres", "실수", rash, win, 55, 55, true))
	rows.append(_row(VARIANTS + "dojo_zanobi.tres", "해냄",
		[_attack(2.0, AR.GRAZE, PART.HEAD), _stagger(5.0), _attack(6.0, AR.GRAZE, PART.TORSO), _stagger(12.0), _stagger(19.0)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "dojo_zanobi.tres", "실수",
		[_stagger(5.0), _attack(7.0, AR.BLOCKED, PART.TORSO), _stagger(12.0)], timeout, 50, 50, false))
	# 116c의 한 번뿐인 판 여섯(3049): 같은 조건의 앞 줄을 경로만(부위만) 바꿔 쓴다. nella_pipe(받아 주기 열 · 먼저 댐 -35)는 막기 열 번짜리 새 배열, leandro_tally는 giovanna_chest 줄의 끝 부위만 몸통.
	rows.append(_row(VARIANTS + "ottavia_bread.tres", "해냄",
		[_attack(5.0, AR.GRAZE, PART.SWORD_ARM), _attack(9.0, AR.HIT, PART.SWORD_ARM)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "ottavia_bread.tres", "실수",
		[_attack(4.0, AR.GRAZE, PART.TORSO), _attack(6.0, AR.GRAZE, PART.TORSO), _attack(9.0, AR.HIT, PART.HEAD), _attack(13.0, AR.HIT, PART.SWORD_ARM)], win, 50, 50, true))
	rows.append(_row(VARIANTS + "pasqua_shelf.tres", "해냄",
		[_attack(6.0, AR.GRAZE, PART.TORSO), _attack(10.0, AR.HIT, PART.TORSO)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "pasqua_shelf.tres", "실수",
		[_attack(4.0, AR.BLOCKED, PART.TORSO), _attack(9.0, AR.HIT, PART.HEAD)], win, 40, 40, true))
	rows.append(_row(VARIANTS + "giovanna_silk.tres", "해냄",
		[_attack(5.0, AR.GRAZE, PART.LEGS), _attack(9.0, AR.HIT, PART.LEGS)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "giovanna_silk.tres", "실수",
		[_attack(4.0, AR.GRAZE, PART.TORSO), _attack(6.0, AR.GRAZE, PART.TORSO), _attack(9.0, AR.HIT, PART.HEAD), _attack(13.0, AR.HIT, PART.LEGS)], win, 50, 50, true))
	rows.append(_row(VARIANTS + "leandro_tally.tres", "해냄",
		[_dist(2.0, DT.Distance.CLOSE), _dist(4.0, DT.Distance.ENGAGE), _attack(8.0, AR.HIT, PART.TORSO, left)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "leandro_tally.tres", "물러섬",
		[_dist(2.0, DT.Distance.FAR), _dist(4.0, DT.Distance.ENGAGE), _attack(8.0, AR.HIT, PART.TORSO)], win, 75, 75, true))
	var held10: Array = []
	for i in 10:
		held10.append(_strike(3.0 + 2.0 * i, SR.BLOCKED))
	held10.append(_attack(24.0, AR.HIT, PART.TORSO))
	rows.append(_row(VARIANTS + "nella_pipe.tres", "해냄", held10, win, 100, 100, true))
	var rash10: Array = [_strike(3.0, SR.BLOCKED), _attack(4.0, AR.GRAZE, PART.TORSO)]
	for i in 9:
		rash10.append(_strike(6.0 + 2.0 * i, SR.BLOCKED))
	rash10.append(_attack(25.0, AR.HIT, PART.TORSO))
	rows.append(_row(VARIANTS + "nella_pipe.tres", "실수", rash10, win, 65, 65, true))
	rows.append(_row(VARIANTS + "matteo_yard.tres", "해냄",
		[_attack(5.0, AR.GRAZE, PART.TORSO), _attack(9.0, AR.HIT, PART.TORSO)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "matteo_yard.tres", "실수",
		[_attack(4.0, AR.GRAZE, PART.SWORD_ARM), _attack(6.0, AR.GRAZE, PART.SWORD_ARM), _attack(9.0, AR.HIT, PART.HEAD), _attack(13.0, AR.HIT, PART.TORSO)], win, 50, 50, true))
	# 117의 한 번뿐인 판 여섯과 브루노 사본(3063): 같은 조건의 앞 줄을 경로만 바꿔 쓴다. 브루노는 kept 하나만(failed · declined는 같은 칸).
	# bruno_yard_kept: customs_boots 줄 — 받아낸 반응 둘(끝 부위 어디든), 물러서 헛치게 하면 안 센다 -25 x 2.
	rows.append(_row(VARIANTS + "bruno_yard_kept.tres", "해냄",
		[_habit_tell(5.0), _strike(6.0, SR.BLOCKED), _habit_tell(10.0), _strike(11.0, SR.PARRIED), _attack(20.0, AR.HIT, PART.TORSO)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "bruno_yard_kept.tres", "물러섬",
		[_habit_tell(5.0), _strike(6.0, SR.WHIFF), _habit_tell(10.0), _strike(11.0, SR.WHIFF), _attack(20.0, AR.HIT, PART.TORSO)], win, 50, 50, true))
	# beatrice_show: 재주 셋(버릇 받아냄 · 몸통 스침 · 받아넘김) 한 번씩, 하나 모자라면 -25.
	rows.append(_row(VARIANTS + "beatrice_show.tres", "박수 참",
		[_habit_tell(5.0), _strike(6.0, SR.BLOCKED), _attack(10.0, AR.GRAZE, PART.TORSO), _tell(13.0), _strike(14.0, SR.PARRIED), _attack(20.0, AR.HIT, PART.TORSO)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "beatrice_show.tres", "박수 둘",
		[_habit_tell(5.0), _strike(6.0, SR.BLOCKED), _attack(10.0, AR.GRAZE, PART.TORSO), _attack(20.0, AR.HIT, PART.TORSO)], win, 75, 75, true))
	# lucia_remeasure: rite_lamberto 줄 — 칼 든 팔 스침 → 몸통 유효타, 뒤 단계(몸통)를 먼저 스치면 -25.
	rows.append(_row(VARIANTS + "lucia_remeasure.tres", "해냄",
		[_attack(4.0, AR.GRAZE, PART.SWORD_ARM), _attack(8.0, AR.HIT, PART.TORSO)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "lucia_remeasure.tres", "몸통 먼저",
		[_attack(4.0, AR.GRAZE, PART.TORSO), _attack(8.0, AR.GRAZE, PART.SWORD_ARM), _attack(12.0, AR.HIT, PART.TORSO)], win, 75, 75, true))
	# sandro_gauntlet: nella_pipe 줄 — 막기 여덟(먼저 댄 칼 -35)이라 사건 수만 열 → 여덟.
	var held8: Array = []
	for i in 8:
		held8.append(_strike(3.0 + 2.0 * i, SR.BLOCKED))
	held8.append(_attack(20.0, AR.HIT, PART.TORSO))
	rows.append(_row(VARIANTS + "sandro_gauntlet.tres", "해냄", held8, win, 100, 100, true))
	var rash8: Array = [_strike(3.0, SR.BLOCKED), _attack(4.0, AR.GRAZE, PART.TORSO)]
	for i in 7:
		rash8.append(_strike(6.0 + 2.0 * i, SR.BLOCKED))
	rash8.append(_attack(21.0, AR.HIT, PART.TORSO))
	rows.append(_row(VARIANTS + "sandro_gauntlet.tres", "실수", rash8, win, 65, 65, true))
	# modesto_playbill: ottavia_bread 줄(칼 든 팔 · 스침도, 값 그대로).
	rows.append(_row(VARIANTS + "modesto_playbill.tres", "해냄",
		[_attack(5.0, AR.GRAZE, PART.SWORD_ARM), _attack(9.0, AR.HIT, PART.SWORD_ARM)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "modesto_playbill.tres", "실수",
		[_attack(4.0, AR.GRAZE, PART.TORSO), _attack(6.0, AR.GRAZE, PART.TORSO), _attack(9.0, AR.HIT, PART.HEAD), _attack(13.0, AR.HIT, PART.SWORD_ARM)], win, 50, 50, true))
	# raffaele_sluice: ottavia_bread 줄의 부위를 칼 든 손으로 + letter_1 줄의 찌르기 금지(가운데 열 공격은 막혀도 센다 -25).
	rows.append(_row(VARIANTS + "raffaele_sluice.tres", "해냄",
		[_attack(5.0, AR.GRAZE, PART.SWORD_HAND, left), _attack(9.0, AR.HIT, PART.SWORD_HAND, right)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "raffaele_sluice.tres", "찌름",
		[_attack(4.0, AR.BLOCKED, PART.TORSO), _attack(9.0, AR.HIT, PART.SWORD_HAND, left)], win, 75, 75, true))
	# silvio_pepper(무장 해제 셋, 3063 실행 중 고침): inn_3 줄.
	rows.append(_row(VARIANTS + "silvio_pepper.tres", "해냄", disarm_ok, win, 100, 100, true))
	rows.append(_row(VARIANTS + "silvio_pepper.tres", "실수", disarm_bad, timeout, 20, 20, false))
	# R10a의 게이지 판 덧조건(5228): 본 조건 셈 − 덧조건 감점(맞음 금지는 잰 뒤 25로 굳힘 — 5229).
	var untouched: Array = []
	for i in 6:
		untouched.append(_strike(3.0 + 2.0 * i, SR.BLOCKED))
	untouched.append(_attack(16.0, AR.HIT, PART.TORSO))
	rows.append(_row(TRIALS + "r10a_hold_untouched.tres", "해냄", untouched, win, 100, 100, true))
	rows.append(_row(TRIALS + "r10a_hold_untouched.tres", "한 번 맞음",
		[_strike(3.0, SR.BLOCKED), _strike(5.0, SR.BLOCKED), _strike(7.0, SR.BLOCKED), _strike(9.0, SR.GRAZE, {"posture_loss": 1}),
		_strike(11.0, SR.BLOCKED), _strike(13.0, SR.BLOCKED), _strike(15.0, SR.BLOCKED), _attack(18.0, AR.HIT, PART.TORSO)], win, 75, 75, true))
	rows.append(_row(TRIALS + "r10a_hold_untouched.tres", "먼저 대고 맞음",
		[_strike(3.0, SR.BLOCKED), _attack(4.0, AR.GRAZE, PART.TORSO), _strike(6.0, SR.BLOCKED), _strike(8.0, SR.BLOCKED), _strike(10.0, SR.GRAZE, {"posture_loss": 1}),
		_strike(12.0, SR.BLOCKED), _strike(14.0, SR.BLOCKED), _strike(16.0, SR.BLOCKED), _attack(20.0, AR.HIT, PART.TORSO)], win, 40, 40, true))
	rows.append(_row(TRIALS + "r10a_spar_bell.tres", "창 안",
		[_attack(2.0, AR.GRAZE, PART.TORSO), _stagger(5.0), _stagger(12.0), _stagger(19.0)], win, 100, 100, true, 20.0))
	rows.append(_row(TRIALS + "r10a_spar_bell.tres", "늦음",
		[_stagger(40.0), _stagger(80.0), _stagger(124.0)], win, 70, 70, true, 125.0))
	rows.append(_row(TRIALS + "r10a_seq_close.tres", "해냄",
		[_attack(4.0, AR.GRAZE, PART.TORSO), _dist(6.0, DT.Distance.CLOSE), _attack(8.0, AR.HIT, PART.LEGS, close)], win, 100, 100, true))
	rows.append(_row(TRIALS + "r10a_seq_close.tres", "교전",
		[_attack(4.0, AR.GRAZE, PART.TORSO), _attack(8.0, AR.HIT, PART.LEGS)], win, 70, 70, true))
	rows.append(_row(TRIALS + "r10a_seq_close.tres", "차례 어김 + 교전",
		[_attack(3.0, AR.GRAZE, PART.LEGS), _attack(5.0, AR.GRAZE, PART.TORSO), _attack(8.0, AR.HIT, PART.LEGS)], win, 45, 45, true))
	# R11b(5312): 레이스 첫 판은 차례(칼 든 팔 → 다리) + 밀착 -30.
	rows.append(_row(CHAINS + "lace_1.tres", "해냄",
		[_attack(4.0, AR.GRAZE, PART.SWORD_ARM), _dist(6.0, DT.Distance.CLOSE), _attack(8.0, AR.HIT, PART.LEGS, close)], win, 100, 100, true))
	rows.append(_row(CHAINS + "lace_1.tres", "교전",
		[_attack(4.0, AR.GRAZE, PART.SWORD_ARM), _attack(8.0, AR.HIT, PART.LEGS)], win, 70, 70, true))
	rows.append(_row(CHAINS + "lace_1.tres", "건너뜀 + 밀착",
		[_dist(6.0, DT.Distance.CLOSE), _attack(8.0, AR.HIT, PART.LEGS, close)], win, 50, 50, true))
	rows.append(_row(CHAINS + "lace_1.tres", "차례 어김 + 밀착",
		[_attack(3.0, AR.GRAZE, PART.LEGS), _attack(5.0, AR.GRAZE, PART.SWORD_ARM), _dist(6.0, DT.Distance.CLOSE), _attack(8.0, AR.HIT, PART.LEGS, close)], win, 75, 75, true))
	# R10b 덤 주문(5247): 같은 대본이 맡음 · 안 맡음으로 갈린다 — 사본의 셈.
	var back_once: Array = [_dist(3.0, DT.Distance.FAR), _dist(5.0, DT.Distance.ENGAGE), _attack(8.0, AR.HIT, PART.TORSO)]
	var back_twice: Array = [_dist(3.0, DT.Distance.FAR), _dist(5.0, DT.Distance.ENGAGE), _dist(7.0, DT.Distance.FAR), _dist(9.0, DT.Distance.ENGAGE),
		_attack(12.0, AR.HIT, PART.TORSO)]
	rows.append(_row(TRIALS + "r10b_blood_stand.tres", "물러섰다 붙어 피(덤 안 맡음)", back_once, win, 100, 100, true))
	rows.append(_row_x(TRIALS + "r10b_blood_stand.tres", "버텨서 피", [_attack(5.0, AR.HIT, PART.TORSO, {"direction": DT.Direction.LEFT})], win, 100, 100, true))
	rows.append(_row_x(TRIALS + "r10b_blood_stand.tres", "한 번 물러섬", back_once, win, 75, 75, true))
	rows.append(_row_x(TRIALS + "r10b_blood_stand.tres", "두 번 물러섬", back_twice, win, 50, 50, true))
	var held_x: Array = []
	for i in 8:
		held_x.append(_strike(3.0 + 2.0 * i, SR.BLOCKED))
	var held_thrust: Array = held_x.duplicate()
	held_thrust.append(_attack(20.0, AR.HIT, PART.TORSO))
	var held_slash: Array = held_x.duplicate()
	held_slash.append(_attack(20.0, AR.HIT, PART.TORSO, {"direction": DT.Direction.LEFT}))
	rows.append(_row(TRIALS + "r10b_hold_no_thrust.tres", "받고 찔러 끝냄(덤 안 맡음)", held_thrust, win, 100, 100, true))
	rows.append(_row_x(TRIALS + "r10b_hold_no_thrust.tres", "받고 베어 끝냄", held_slash, win, 100, 100, true))
	rows.append(_row_x(TRIALS + "r10b_hold_no_thrust.tres", "받고 찔러 끝냄", held_thrust, win, 75, 75, true))
	# R10d 진짜 판의 덤 주문(5278 · R11r2 5336): 같은 대본이 맡음 · 안 맡음으로 갈린다 — 가스파로는 맞음 금지.
	var hit1: Array = [_stagger(40.0), _strike(60.0, SR.GRAZE, {"posture_loss": 1}), _stagger(80.0), _stagger(124.0)]
	var hit2: Array = [_stagger(40.0), _strike(50.0, SR.GRAZE, {"posture_loss": 1}), _stagger(80.0), _strike(100.0, SR.GRAZE, {"posture_loss": 1}), _stagger(124.0)]
	rows.append(_row(VARIANTS + "bet_falls.tres", "한 번 맞고 세 번(덤 안 맡음)", hit1, win, 100, 100, true, 125.0))
	rows.append(_row_x(VARIANTS + "bet_falls.tres", "안 맞고 세 번", [_stagger(40.0), _stagger(80.0), _stagger(124.0)], win, 100, 100, true, 125.0))
	rows.append(_row_x(VARIANTS + "bet_falls.tres", "한 번 맞고 세 번", hit1, win, 75, 75, true, 125.0))
	rows.append(_row_x(VARIANTS + "bet_falls.tres", "두 번 맞고 세 번", hit2, win, 50, 50, true, 125.0))
	# R11a 넬라 판의 덤(5307): 위 시험 받아 주기 대본이 진짜 판에서 맡음 · 안 맡음으로 갈린다.
	var held_twice: Array = held_x.duplicate()
	held_twice.append(_attack(19.0, AR.GRAZE, PART.TORSO))
	held_twice.append(_attack(20.0, AR.HIT, PART.TORSO))
	rows.append(_row(VARIANTS + "washer_ledger.tres", "받고 찔러 끝냄(덤 안 맡음)", held_thrust, win, 100, 100, true))
	rows.append(_row_x(VARIANTS + "washer_ledger.tres", "받고 베어 끝냄", held_slash, win, 100, 100, true))
	rows.append(_row_x(VARIANTS + "washer_ledger.tres", "받고 찔러 끝냄", held_thrust, win, 75, 75, true))
	rows.append(_row_x(VARIANTS + "washer_ledger.tres", "받고 헛찌르고 찔러 끝냄", held_twice, win, 50, 50, true))
	# R11c 덤 두 판(5353): 베네데토는 맞음 금지 -30 · 가스파로는 밀착에서 끝내기 -35(밀착 줄은 끝낸 ATTACK에 간격을 싣는다).
	var relic_clean: Array = [_attack(10.0, AR.HIT, PART.TORSO)]
	var relic_hit1: Array = [_strike(4.0, SR.GRAZE, {"posture_loss": 1}), _attack(10.0, AR.HIT, PART.TORSO)]
	var relic_hit2: Array = [_strike(4.0, SR.GRAZE, {"posture_loss": 1}), _strike(7.0, SR.GRAZE, {"posture_loss": 1}), _attack(10.0, AR.HIT, PART.TORSO)]
	rows.append(_row(CHAINS + "relic_1.tres", "한 번 맞고 첫 피(덤 안 맡음)", relic_hit1, win, 100, 100, true))
	rows.append(_row_x(CHAINS + "relic_1.tres", "안 맞고 첫 피", relic_clean, win, 100, 100, true))
	rows.append(_row_x(CHAINS + "relic_1.tres", "한 번 맞고 첫 피", relic_hit1, win, 70, 70, true))
	rows.append(_row_x(CHAINS + "relic_1.tres", "두 번 맞고 첫 피", relic_hit2, win, 40, 40, true))
	var dice_engage: Array = [_attack(6.0, AR.HIT, PART.TORSO)]
	var dice_close: Array = [_dist(3.0, DT.Distance.CLOSE), _attack(6.0, AR.HIT, PART.TORSO, close)]
	rows.append(_row(VARIANTS + "customs_dice.tres", "교전에서 첫 피(덤 안 맡음)", dice_engage, win, 100, 100, true))
	rows.append(_row_x(VARIANTS + "customs_dice.tres", "밀착에서 첫 피", dice_close, win, 100, 100, true))
	rows.append(_row_x(VARIANTS + "customs_dice.tres", "교전에서 첫 피", dice_engage, win, 65, 65, true))
	# 119의 판 열(3086): 같은 조건의 앞 줄을 경로만(부위만) 바꿔 쓴다. 무장 해제 세 번(widow_1 · lastsheath_3 — 한 번 · 두 번은 읽는 봇 평균 10~22초라 원칙 1의 바닥 아래였다)은 gambler_tent 줄의 틈 셋, 피를 먼저 보면 유효타 -40.
	var disarm_one: Array = _gap(5.0, 1.5, AR.GRAZE)
	disarm_one.append_array(_gap(11.0, 1.5, AR.GRAZE))
	disarm_one.append_array(_gap(17.0, 1.5, AR.GRAZE))
	var disarm_one_hit: Array = [_attack(4.0, AR.HIT, PART.TORSO)]
	disarm_one_hit.append_array(_gap(9.0, 1.5, AR.GRAZE))
	disarm_one_hit.append_array(_gap(15.0, 1.5, AR.GRAZE))
	disarm_one_hit.append_array(_gap(21.0, 1.5, AR.GRAZE))
	rows.append(_row(CHAINS + "widow_1.tres", "해냄", disarm_one, win, 100, 100, true))
	rows.append(_row(CHAINS + "widow_1.tres", "피 먼저", disarm_one_hit, win, 60, 60, true))
	rows.append(_row(CHAINS + "lastsheath_3.tres", "해냄", disarm_one, win, 100, 100, true))
	rows.append(_row(CHAINS + "lastsheath_3.tres", "피 먼저", disarm_one_hit, win, 60, 60, true))
	# lastsheath_1(다리 · 스침도) · tomaso_yardgate(다리 · 스침도): marketday_1 줄. concetta_stall(몸통 · 스침도): masterpiece_1 줄. widow_3(칼 든 팔 · 스침도): leaflet_1 줄.
	rows.append(_row(CHAINS + "lastsheath_1.tres", "해냄",
		[_attack(5.0, AR.GRAZE, PART.LEGS), _attack(9.0, AR.HIT, PART.LEGS)], win, 100, 100, true))
	rows.append(_row(CHAINS + "lastsheath_1.tres", "실수",
		[_attack(4.0, AR.GRAZE, PART.TORSO), _attack(6.0, AR.GRAZE, PART.TORSO), _attack(9.0, AR.HIT, PART.HEAD), _attack(13.0, AR.HIT, PART.LEGS)], win, 50, 50, true))
	rows.append(_row(VARIANTS + "concetta_stall.tres", "해냄",
		[_attack(5.0, AR.GRAZE, PART.TORSO), _attack(9.0, AR.HIT, PART.TORSO)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "concetta_stall.tres", "실수",
		[_attack(4.0, AR.GRAZE, PART.SWORD_ARM), _attack(6.0, AR.GRAZE, PART.SWORD_ARM), _attack(9.0, AR.HIT, PART.HEAD), _attack(13.0, AR.HIT, PART.TORSO)], win, 50, 50, true))
	rows.append(_row(CHAINS + "widow_3.tres", "해냄",
		[_attack(5.0, AR.GRAZE, PART.SWORD_ARM), _attack(9.0, AR.HIT, PART.SWORD_ARM)], win, 100, 100, true))
	rows.append(_row(CHAINS + "widow_3.tres", "실수",
		[_attack(4.0, AR.GRAZE, PART.TORSO), _attack(6.0, AR.GRAZE, PART.TORSO), _attack(9.0, AR.HIT, PART.HEAD), _attack(13.0, AR.HIT, PART.SWORD_ARM)], win, 50, 50, true))
	rows.append(_row(VARIANTS + "tomaso_yardgate.tres", "해냄",
		[_attack(5.0, AR.GRAZE, PART.LEGS), _attack(9.0, AR.HIT, PART.LEGS)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "tomaso_yardgate.tres", "실수",
		[_attack(4.0, AR.GRAZE, PART.TORSO), _attack(6.0, AR.GRAZE, PART.TORSO), _attack(9.0, AR.HIT, PART.HEAD), _attack(13.0, AR.HIT, PART.LEGS)], win, 50, 50, true))
	# widow_2 · adele_record(대련 셋): masterpiece_3 줄. lastsheath_2(받아 주기 여덟 · 먼저 댄 칼 -35): sandro_gauntlet 줄. widow_4(첫 피 + 멀리로 물러섬 금지): watch_ring 줄.
	for spar_path: String in [CHAINS + "widow_2.tres", VARIANTS + "adele_record.tres", VARIANTS + "cataldo_line.tres", VARIANTS + "lodging_drill.tres", VARIANTS + "lute_string.tres"]:
		rows.append(_row(spar_path, "해냄",
			[_attack(2.0, AR.GRAZE, PART.HEAD), _stagger(5.0), _attack(6.0, AR.GRAZE, PART.TORSO), _stagger(12.0), _stagger(19.0)], win, 100, 100, true))
		rows.append(_row(spar_path, "실수",
			[_stagger(5.0), _attack(7.0, AR.BLOCKED, PART.TORSO), _stagger(12.0)], timeout, 50, 50, false))
	rows.append(_row(CHAINS + "lastsheath_2.tres", "해냄", held8, win, 100, 100, true))
	rows.append(_row(CHAINS + "lastsheath_2.tres", "실수", rash8, win, 65, 65, true))
	rows.append(_row(CHAINS + "widow_4.tres", "해냄",
		[_dist(2.0, DT.Distance.CLOSE), _dist(4.0, DT.Distance.ENGAGE), _attack(8.0, AR.HIT, PART.TORSO, left)], win, 100, 100, true))
	rows.append(_row(CHAINS + "widow_4.tres", "물러섬",
		[_dist(2.0, DT.Distance.FAR), _dist(4.0, DT.Distance.ENGAGE), _attack(8.0, AR.HIT, PART.TORSO)], win, 75, 75, true))
	# 119c의 판 여덟(3096): 같은 조건의 앞 줄을 본뜬다(cataldo_line은 위 대련 줄에). cecilia_drill은 nella_pipe 줄에서 막기 사건만 여섯, taddeo_tent는 physician_2 줄, anselmo_measure는 그 줄의 노림 부위만 칼 든 손.
	var held6: Array = []
	for i in 6:
		held6.append(_strike(3.0 + 2.0 * i, SR.BLOCKED))
	held6.append(_attack(18.0, AR.HIT, PART.TORSO))
	rows.append(_row(VARIANTS + "cecilia_drill.tres", "해냄", held6, win, 100, 100, true))
	var rash6: Array = [_strike(3.0, SR.BLOCKED), _attack(4.0, AR.GRAZE, PART.TORSO)]
	for i in 5:
		rash6.append(_strike(6.0 + 2.0 * i, SR.BLOCKED))
	rash6.append(_attack(19.0, AR.HIT, PART.TORSO))
	rows.append(_row(VARIANTS + "cecilia_drill.tres", "실수", rash6, win, 65, 65, true))
	rows.append(_row(VARIANTS + "taddeo_tent.tres", "해냄",
		[_attack(5.0, AR.GRAZE, PART.TORSO), _attack(9.0, AR.HIT, PART.TORSO)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "taddeo_tent.tres", "실수",
		[_attack(4.0, AR.GRAZE, PART.SWORD_ARM), _attack(6.0, AR.GRAZE, PART.SWORD_ARM), _attack(9.0, AR.HIT, PART.HEAD), _attack(13.0, AR.HIT, PART.TORSO)], win, 50, 50, true))
	# pippo_cap(모자 · 스침도, 덧조건 없음): feather_cut 계열 줄이 이 파일에 없어 ottavia_bread 줄의 부위만 모자로.
	rows.append(_row(VARIANTS + "pippo_cap.tres", "해냄",
		[_attack(5.0, AR.GRAZE, PART.HAT), _attack(9.0, AR.HIT, PART.HAT)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "pippo_cap.tres", "실수",
		[_attack(4.0, AR.GRAZE, PART.TORSO), _attack(6.0, AR.GRAZE, PART.TORSO), _attack(9.0, AR.HIT, PART.HEAD), _attack(13.0, AR.HIT, PART.HAT)], win, 50, 50, true))
	rows.append(_row(VARIANTS + "ottavia_seal.tres", "해냄",
		[_attack(5.0, AR.GRAZE, PART.TORSO, left), _attack(9.0, AR.HIT, PART.TORSO, right)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "ottavia_seal.tres", "찌름",
		[_attack(4.0, AR.BLOCKED, PART.TORSO), _attack(9.0, AR.HIT, PART.TORSO, left)], win, 75, 75, true))
	rows.append(_row(VARIANTS + "giovanna_inlaw.tres", "해냄", disarm_one, win, 100, 100, true))
	rows.append(_row(VARIANTS + "giovanna_inlaw.tres", "피 먼저", disarm_one_hit, win, 60, 60, true))
	# 129의 11장 열쇠(결정 3166 · 3174 사다리): unended_zanobi는 무장 해제 네 번 — 틈 넷, 피 먼저 -40.
	var disarm_four: Array = disarm_one.duplicate()
	disarm_four.append_array(_gap(23.0, 1.5, AR.GRAZE))
	var disarm_four_hit: Array = disarm_one_hit.duplicate()
	disarm_four_hit.append_array(_gap(27.0, 1.5, AR.GRAZE))
	rows.append(_row(STORY + "unended_zanobi.tres", "해냄", disarm_four, win, 100, 100, true))
	rows.append(_row(STORY + "unended_zanobi.tres", "피 먼저", disarm_four_hit, win, 60, 60, true))
	# 203의 12장 열쇠(결정 3254): posted_nino는 bruno_yard_kept 줄 그대로 — 받아낸 반응 하나(끝 부위 어디든 — 3258 사다리 한 걸음으로 받아낼 수 2 → 1), 물러서 헛치게 하면 안 센다 -25.
	rows.append(_row(STORY + "posted_nino.tres", "해냄",
		[_habit_tell(5.0), _strike(6.0, SR.BLOCKED), _attack(20.0, AR.HIT, PART.TORSO)], win, 100, 100, true))
	rows.append(_row(STORY + "posted_nino.tres", "물러섬",
		[_habit_tell(5.0), _strike(6.0, SR.WHIFF), _attack(20.0, AR.HIT, PART.TORSO)], win, 75, 75, true))
	# 207의 13장 열쇠(결정 3299): signs_modesto는 r09e_crowd_guild 줄의 꼴 — 맞받음 · 받아넘김 · 한 바퀴 받아냄(키멘티 버릇은 두 타) 한 번씩, 하나 모자라면 -25.
	rows.append(_row(STORY + "signs_modesto.tres", "박수 참", [_strike(4.0, SR.PARRIED), _attack(10.0, AR.GRAZE, PART.TORSO, {"meet": &"hit"}), _habit_tell(14.0), _strike(15.0, SR.BLOCKED, {"next_strike": 15.8}), _strike(15.8, SR.BLOCKED), _attack(30.0, AR.HIT, PART.TORSO)], win, 100, 100, true))
	rows.append(_row(STORY + "signs_modesto.tres", "박수 둘", [_strike(4.0, SR.PARRIED), _attack(10.0, AR.GRAZE, PART.TORSO, {"meet": &"hit"}), _attack(30.0, AR.HIT, PART.TORSO)], win, 75, 75, true))
	# 207의 13장 곁(결정 3301): signs_vincenza는 widow_4 줄 그대로 — 첫 피 + 멀리로 물러섬 금지 -25.
	rows.append(_row(STORY + "signs_vincenza.tres", "해냄",
		[_dist(2.0, DT.Distance.CLOSE), _dist(4.0, DT.Distance.ENGAGE), _attack(8.0, AR.HIT, PART.TORSO, left)], win, 100, 100, true))
	rows.append(_row(STORY + "signs_vincenza.tres", "물러섬",
		[_dist(2.0, DT.Distance.FAR), _dist(4.0, DT.Distance.ENGAGE), _attack(8.0, AR.HIT, PART.TORSO)], win, 75, 75, true))
	rows.append(_row(VARIANTS + "nofri_harvest.tres", "해냄",
		[_attack(6.0, AR.GRAZE, PART.TORSO), _attack(10.0, AR.HIT, PART.TORSO)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "nofri_harvest.tres", "실수",
		[_attack(4.0, AR.BLOCKED, PART.TORSO), _attack(9.0, AR.HIT, PART.HEAD)], win, 40, 40, true))
	rows.append(_row(VARIANTS + "anselmo_measure.tres", "해냄",
		[_attack(5.0, AR.GRAZE, PART.SWORD_HAND), _attack(9.0, AR.HIT, PART.SWORD_HAND)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "anselmo_measure.tres", "실수",
		[_attack(4.0, AR.GRAZE, PART.TORSO), _attack(6.0, AR.GRAZE, PART.TORSO), _attack(9.0, AR.HIT, PART.HEAD), _attack(13.0, AR.HIT, PART.SWORD_HAND)], win, 50, 50, true))
	# 130의 판 열하나(3179 · 3184): 같은 조건의 앞 줄을 경로만(부위만) 바꿔 쓴다. 손님 판 사본 셋은 leaflet_2 줄에서 첫 단계만 칼 든 팔(차례 어김 -25), debt_1은 held6 · rash6, silvio_weights는 막기 다섯짜리 새 배열.
	for adele_file: String in ["adele_agostino_kept.tres", "adele_agostino_failed.tres", "adele_agostino_declined.tres"]:
		rows.append(_row(VARIANTS + adele_file, "해냄",
			[_attack(4.0, AR.GRAZE, PART.SWORD_ARM), _attack(8.0, AR.HIT, PART.TORSO)], win, 100, 100, true))
		rows.append(_row(VARIANTS + adele_file, "몸통 먼저",
			[_attack(4.0, AR.GRAZE, PART.TORSO), _attack(8.0, AR.GRAZE, PART.SWORD_ARM), _attack(12.0, AR.HIT, PART.TORSO)], win, 75, 75, true))
	rows.append(_row(CHAINS + "debt_1.tres", "해냄", held6, win, 100, 100, true))
	rows.append(_row(CHAINS + "debt_1.tres", "실수", rash6, win, 65, 65, true))
	var held5: Array = []
	for i in 5:
		held5.append(_strike(3.0 + 2.0 * i, SR.BLOCKED))
	held5.append(_attack(17.0, AR.HIT, PART.TORSO))
	rows.append(_row(VARIANTS + "silvio_weights.tres", "해냄", held5, win, 100, 100, true))
	var rash5: Array = [_strike(3.0, SR.BLOCKED), _attack(4.0, AR.GRAZE, PART.TORSO)]
	for i in 4:
		rash5.append(_strike(6.0 + 2.0 * i, SR.BLOCKED))
	rash5.append(_attack(17.0, AR.HIT, PART.TORSO))
	rows.append(_row(VARIANTS + "silvio_weights.tres", "실수", rash5, win, 65, 65, true))
	rows.append(_row(VARIANTS + "nella_dyke.tres", "해냄",
		[_attack(5.0, AR.GRAZE, PART.TORSO, left), _attack(9.0, AR.HIT, PART.TORSO, right)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "nella_dyke.tres", "찌름",
		[_attack(4.0, AR.BLOCKED, PART.TORSO), _attack(9.0, AR.HIT, PART.TORSO, left)], win, 75, 75, true))
	rows.append(_row(CHAINS + "fair_1.tres", "해냄",
		[_attack(5.0, AR.GRAZE, PART.SWORD_HAND), _attack(9.0, AR.HIT, PART.SWORD_HAND)], win, 100, 100, true))
	rows.append(_row(CHAINS + "fair_1.tres", "실수",
		[_attack(4.0, AR.GRAZE, PART.TORSO), _attack(6.0, AR.GRAZE, PART.TORSO), _attack(9.0, AR.HIT, PART.HEAD), _attack(13.0, AR.HIT, PART.SWORD_HAND)], win, 50, 50, true))
	rows.append(_row(VARIANTS + "benedetto_yard.tres", "해냄",
		[_attack(5.0, AR.GRAZE, PART.TORSO), _attack(9.0, AR.HIT, PART.TORSO)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "benedetto_yard.tres", "실수",
		[_attack(4.0, AR.GRAZE, PART.SWORD_ARM), _attack(6.0, AR.GRAZE, PART.SWORD_ARM), _attack(9.0, AR.HIT, PART.HEAD), _attack(13.0, AR.HIT, PART.TORSO)], win, 50, 50, true))
	# debt_2는 대련 × 08이 셋째 단위라 대체(다리 · 스침도 — 3185)로 섰다: lastsheath_1 줄
	rows.append(_row(CHAINS + "debt_2.tres", "해냄",
		[_attack(5.0, AR.GRAZE, PART.LEGS), _attack(9.0, AR.HIT, PART.LEGS)], win, 100, 100, true))
	rows.append(_row(CHAINS + "debt_2.tres", "실수",
		[_attack(4.0, AR.GRAZE, PART.TORSO), _attack(6.0, AR.GRAZE, PART.TORSO), _attack(9.0, AR.HIT, PART.HEAD), _attack(13.0, AR.HIT, PART.LEGS)], win, 50, 50, true))
	for spar_file: String in ["fair_2.tres"]:
		rows.append(_row(CHAINS + spar_file, "해냄",
			[_attack(2.0, AR.GRAZE, PART.HEAD), _stagger(5.0), _attack(6.0, AR.GRAZE, PART.TORSO), _stagger(12.0), _stagger(19.0)], win, 100, 100, true))
		rows.append(_row(CHAINS + spar_file, "실수",
			[_stagger(5.0), _attack(7.0, AR.BLOCKED, PART.TORSO), _stagger(12.0)], timeout, 50, 50, false))
	rows.append(_row(CHAINS + "debt_3.tres", "해냄",
		[_attack(5.0, AR.GRAZE, PART.TORSO), _attack(9.0, AR.HIT, PART.SWORD_HAND)], win, 100, 100, true))
	rows.append(_row(CHAINS + "debt_3.tres", "실수",
		[_attack(5.0, AR.HIT, PART.TORSO), _attack(9.0, AR.HIT, PART.SWORD_HAND)], win, 70, 70, true))
	rows.append(_row(CHAINS + "fair_3.tres", "해냄",
		[_attack(6.0, AR.GRAZE, PART.TORSO), _attack(10.0, AR.HIT, PART.TORSO)], win, 100, 100, true))
	rows.append(_row(CHAINS + "fair_3.tres", "실수",
		[_attack(4.0, AR.BLOCKED, PART.TORSO), _attack(9.0, AR.HIT, PART.HEAD)], win, 40, 40, true))
	rows.append(_row(CHAINS + "debt_4.tres", "해냄", disarm_one, win, 100, 100, true))
	rows.append(_row(CHAINS + "debt_4.tres", "피 먼저", disarm_one_hit, win, 60, 60, true))
	# 208의 3막 연계 ㉪ ㉫ · 로렌초 판 · 한 번뿐인 판 넷(결정 3309~3318): 본 파일의 두 줄 꼴. 변수가 앞에서 서야 해 207의 13장 곁 줄 뒤가 아니라 맨 끝에 둔다.
	rows.append(_row(VARIANTS + "brine_gate.tres", "해냄",
		[_attack(5.0, AR.GRAZE, PART.TORSO), _attack(9.0, AR.HIT, PART.TORSO)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "brine_gate.tres", "실수",
		[_attack(4.0, AR.GRAZE, PART.SWORD_ARM), _attack(6.0, AR.GRAZE, PART.SWORD_ARM), _attack(9.0, AR.HIT, PART.HEAD), _attack(13.0, AR.HIT, PART.TORSO)], win, 50, 50, true))
	rows.append(_row(CHAINS + "cartello_1.tres", "해냄",
		[_attack(4.0, AR.GRAZE, PART.SWORD_HAND), _attack(8.0, AR.HIT, PART.TORSO)], win, 100, 100, true))
	rows.append(_row(CHAINS + "cartello_1.tres", "몸통 먼저",
		[_attack(4.0, AR.GRAZE, PART.TORSO), _attack(8.0, AR.GRAZE, PART.SWORD_HAND), _attack(12.0, AR.HIT, PART.TORSO)], win, 75, 75, true))
	rows.append(_row(VARIANTS + "cobbler_lesson.tres", "해냄",
		[_attack(5.0, AR.GRAZE, PART.LEGS), _attack(9.0, AR.HIT, PART.LEGS)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "cobbler_lesson.tres", "실수",
		[_attack(4.0, AR.GRAZE, PART.TORSO), _attack(6.0, AR.GRAZE, PART.TORSO), _attack(9.0, AR.HIT, PART.HEAD), _attack(13.0, AR.HIT, PART.LEGS)], win, 50, 50, true))
	rows.append(_row(CHAINS + "deposito_1.tres", "해냄",
		[_attack(5.0, AR.GRAZE, PART.TORSO), _attack(9.0, AR.HIT, PART.SWORD_HAND)], win, 100, 100, true))
	rows.append(_row(CHAINS + "deposito_1.tres", "실수",
		[_attack(5.0, AR.HIT, PART.TORSO), _attack(9.0, AR.HIT, PART.SWORD_HAND)], win, 70, 70, true))
	# cartello_2: fair_2 줄에서 찌르기(가운데 방향)가 어김이라 해냄은 좌우로 친다.
	rows.append(_row(CHAINS + "cartello_2.tres", "해냄",
		[_attack(2.0, AR.GRAZE, PART.HEAD, left), _stagger(5.0), _attack(6.0, AR.GRAZE, PART.TORSO, right), _stagger(12.0), _stagger(19.0)], win, 100, 100, true))
	rows.append(_row(CHAINS + "cartello_2.tres", "한 번 찌름",
		[_attack(2.0, AR.GRAZE, PART.HEAD), _stagger(5.0), _attack(6.0, AR.GRAZE, PART.TORSO, right), _stagger(12.0), _stagger(19.0)], win, 75, 75, true))
	rows.append(_row(CHAINS + "deposito_2.tres", "해냄",
		[_attack(5.0, AR.GRAZE, PART.TORSO), _attack(9.0, AR.HIT, PART.TORSO)], win, 100, 100, true))
	rows.append(_row(CHAINS + "deposito_2.tres", "물러섬",
		[_attack(4.0, AR.GRAZE, PART.TORSO), _dist(5.0, DT.Distance.FAR), _dist(7.0, DT.Distance.ENGAGE), _attack(9.0, AR.HIT, PART.TORSO)], win, 75, 75, true))
	rows.append(_row(CHAINS + "cartello_3.tres", "해냄",
		[_attack(5.0, AR.GRAZE, PART.TORSO, left), _attack(9.0, AR.HIT, PART.TORSO, right)], win, 100, 100, true))
	rows.append(_row(CHAINS + "cartello_3.tres", "한 번 맞음",
		[_strike(4.0, SR.GRAZE, {"posture_loss": 1}), _attack(5.0, AR.GRAZE, PART.TORSO, left), _attack(9.0, AR.HIT, PART.TORSO, right)], win, 75, 75, true))
	rows.append(_row(VARIANTS + "lorenzo_peg.tres", "해냄",
		[_attack(5.0, AR.GRAZE, PART.HAT), _attack(9.0, AR.HIT, PART.HAT)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "lorenzo_peg.tres", "실수",
		[_attack(5.0, AR.HIT, PART.TORSO), _attack(9.0, AR.HIT, PART.HAT)], win, 70, 70, true))
	rows.append(_row(VARIANTS + "candle_steps.tres", "해냄", held5, win, 100, 100, true))
	rows.append(_row(VARIANTS + "candle_steps.tres", "실수", rash5, win, 65, 65, true))
	rows.append(_row(CHAINS + "cartello_4.tres", "해냄",
		[_attack(5.0, AR.GRAZE, PART.SWORD_HAND), _attack(9.0, AR.HIT, PART.SWORD_HAND)], win, 100, 100, true))
	rows.append(_row(CHAINS + "cartello_4.tres", "실수",
		[_attack(4.0, AR.GRAZE, PART.TORSO), _attack(6.0, AR.GRAZE, PART.TORSO), _attack(9.0, AR.HIT, PART.HEAD), _attack(13.0, AR.HIT, PART.SWORD_HAND)], win, 50, 50, true))
	rows.append(_row(CHAINS + "deposito_3.tres", "밀착", dice_close, win, 100, 100, true))
	rows.append(_row(CHAINS + "deposito_3.tres", "교전", dice_engage, win, 70, 70, true))
	rows.append(_row(VARIANTS + "well_woodpile.tres", "해냄", disarm_one, win, 100, 100, true))
	rows.append(_row(VARIANTS + "well_woodpile.tres", "피 먼저", disarm_one_hit, win, 60, 60, true))
	# 208c의 한 번뿐인 판 열둘(결정 3322~3328): 같은 조건의 앞 줄을 본뜬다(lodging_drill은 위 대련 줄 목록에). silk_retest(끌어내기 하나 · 끝 부위 없음): dance_booth 줄에서 받아냄 하나.
	rows.append(_row(VARIANTS + "silk_retest.tres", "해냄",
		[_habit_tell(4.0), _strike(5.0, SR.BLOCKED), _attack(9.0, AR.HIT, PART.TORSO)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "silk_retest.tres", "모자람",
		[_attack(5.0, AR.GRAZE, PART.TORSO), _attack(9.0, AR.HIT, PART.TORSO)], win, 75, 75, true))
	rows.append(_row(VARIANTS + "whetstone_debt.tres", "해냄",
		[_attack(4.0, AR.GRAZE, PART.LEGS), _attack(8.0, AR.HIT, PART.TORSO)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "whetstone_debt.tres", "몸통 먼저",
		[_attack(4.0, AR.GRAZE, PART.TORSO), _attack(8.0, AR.GRAZE, PART.LEGS), _attack(12.0, AR.HIT, PART.TORSO)], win, 75, 75, true))
	for legs_path: String in [VARIANTS + "mill_dawn.tres", VARIANTS + "mule_gate.tres"]:
		rows.append(_row(legs_path, "해냄",
			[_attack(5.0, AR.GRAZE, PART.LEGS), _attack(9.0, AR.HIT, PART.LEGS)], win, 100, 100, true))
		rows.append(_row(legs_path, "실수",
			[_attack(4.0, AR.GRAZE, PART.TORSO), _attack(6.0, AR.GRAZE, PART.TORSO), _attack(9.0, AR.HIT, PART.HEAD), _attack(13.0, AR.HIT, PART.LEGS)], win, 50, 50, true))
	rows.append(_row(VARIANTS + "cooper_ground.tres", "해냄", held5, win, 100, 100, true))
	rows.append(_row(VARIANTS + "cooper_ground.tres", "실수", rash5, win, 65, 65, true))
	rows.append(_row(VARIANTS + "drum_square.tres", "해냄",
		[_dist(2.0, DT.Distance.CLOSE), _dist(4.0, DT.Distance.ENGAGE), _attack(8.0, AR.HIT, PART.TORSO, left)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "drum_square.tres", "물러섬",
		[_dist(2.0, DT.Distance.FAR), _dist(4.0, DT.Distance.ENGAGE), _attack(8.0, AR.HIT, PART.TORSO)], win, 75, 75, true))
	rows.append(_row(VARIANTS + "chestnut_bank.tres", "해냄",
		[_attack(5.0, AR.GRAZE, PART.TORSO), _attack(9.0, AR.HIT, PART.SWORD_ARM)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "chestnut_bank.tres", "실수",
		[_attack(5.0, AR.HIT, PART.TORSO), _attack(9.0, AR.HIT, PART.SWORD_ARM)], win, 70, 70, true))
	rows.append(_row(VARIANTS + "oil_awl.tres", "해냄",
		[_attack(4.0, AR.GRAZE, PART.SWORD_HAND), _attack(8.0, AR.HIT, PART.LEGS)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "oil_awl.tres", "다리 먼저",
		[_attack(4.0, AR.GRAZE, PART.LEGS), _attack(8.0, AR.GRAZE, PART.SWORD_HAND), _attack(12.0, AR.HIT, PART.LEGS)], win, 75, 75, true))
	rows.append(_row(VARIANTS + "auction_bid.tres", "해냄",
		[_attack(5.0, AR.GRAZE, PART.TORSO), _attack(9.0, AR.HIT, PART.TORSO)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "auction_bid.tres", "실수",
		[_attack(4.0, AR.GRAZE, PART.SWORD_ARM), _attack(6.0, AR.GRAZE, PART.SWORD_ARM), _attack(9.0, AR.HIT, PART.HEAD), _attack(13.0, AR.HIT, PART.TORSO)], win, 50, 50, true))
	rows.append(_row(VARIANTS + "flower_steps.tres", "해냄",
		[_attack(5.0, AR.GRAZE, PART.TORSO), _attack(9.0, AR.HIT, PART.LEGS)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "flower_steps.tres", "실수",
		[_attack(5.0, AR.HIT, PART.TORSO), _attack(9.0, AR.HIT, PART.LEGS)], win, 70, 70, true))
	rows.append(_row(VARIANTS + "button_measure.tres", "해냄",
		[_attack(4.0, AR.GRAZE, PART.TORSO), _dist(6.0, DT.Distance.CLOSE), _attack(7.0, AR.HIT, PART.TORSO, close)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "button_measure.tres", "교전",
		[_attack(4.0, AR.GRAZE, PART.TORSO), _attack(9.0, AR.HIT, PART.TORSO)], win, 70, 70, true))
	# 209(3342)의 판 열둘: 본뜬 판의 줄을 부위만 바꿔 쓴다. 밀착 줄의 끝 공격에는 close를 붙인다(CloseFinishCondition은 끝 공격의 distance만 읽는다).
	rows.append(_row(VARIANTS + "apprentice_stand.tres", "해냄",
		[_attack(4.0, AR.GRAZE, PART.TORSO), _dist(6.0, DT.Distance.CLOSE), _attack(7.0, AR.HIT, PART.LEGS, close)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "apprentice_stand.tres", "교전",
		[_attack(4.0, AR.GRAZE, PART.TORSO), _attack(9.0, AR.HIT, PART.LEGS)], win, 70, 70, true))
	for seq_file: String in ["cart_axle.tres", "nella_share.tres"]:
		rows.append(_row(VARIANTS + seq_file, "해냄",
			[_attack(4.0, AR.GRAZE, PART.LEGS), _attack(8.0, AR.HIT, PART.SWORD_ARM)], win, 100, 100, true))
		rows.append(_row(VARIANTS + seq_file, "팔 먼저",
			[_attack(4.0, AR.GRAZE, PART.SWORD_ARM), _attack(8.0, AR.GRAZE, PART.LEGS), _attack(12.0, AR.HIT, PART.SWORD_ARM)], win, 75, 75, true))
	rows.append(_row(VARIANTS + "glove_seal.tres", "해냄",
		[_attack(5.0, AR.GRAZE, PART.SWORD_HAND), _attack(9.0, AR.HIT, PART.SWORD_HAND)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "glove_seal.tres", "실수",
		[_attack(4.0, AR.GRAZE, PART.TORSO), _attack(6.0, AR.GRAZE, PART.TORSO), _attack(9.0, AR.HIT, PART.HEAD), _attack(13.0, AR.HIT, PART.SWORD_HAND)], win, 50, 50, true))
	rows.append(_row(VARIANTS + "primer_debt.tres", "해냄",
		[_habit_tell(4.0), _strike(5.0, SR.BLOCKED), _attack(9.0, AR.HIT, PART.TORSO)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "primer_debt.tres", "모자람",
		[_attack(5.0, AR.GRAZE, PART.TORSO), _attack(9.0, AR.HIT, PART.TORSO)], win, 75, 75, true))
	rows.append(_row(VARIANTS + "stall_hold.tres", "해냄", held5, win, 100, 100, true))
	rows.append(_row(VARIANTS + "stall_hold.tres", "실수", rash5, win, 65, 65, true))
	rows.append(_row(VARIANTS + "dry_well.tres", "해냄",
		[_dist(2.0, DT.Distance.CLOSE), _attack(8.0, AR.HIT, PART.TORSO, close)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "dry_well.tres", "밖",
		[_attack(8.0, AR.HIT, PART.TORSO)], win, 70, 70, true))
	rows.append(_row(VARIANTS + "cecilia_steps.tres", "해냄",
		[_attack(4.0, AR.GRAZE, PART.SWORD_ARM), _attack(8.0, AR.HIT, PART.SWORD_ARM)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "cecilia_steps.tres", "물러섬",
		[_dist(2.0, DT.Distance.FAR), _dist(4.0, DT.Distance.ENGAGE), _attack(6.0, AR.GRAZE, PART.TORSO), _attack(10.0, AR.HIT, PART.SWORD_ARM)], win, 65, 65, true))
	for prudenza_file: String in ["prudenza_lesson.tres", "prudenza_lesson_kept.tres"]:
		rows.append(_row(VARIANTS + prudenza_file, "해냄",
			[_attack(6.0, AR.HIT, PART.TORSO)], win, 100, 100, true))
		rows.append(_row(VARIANTS + prudenza_file, "머리",
			[_attack(6.0, AR.HIT, PART.HEAD)], win, 40, 40, true))
	for matteo_file: String in ["matteo_ribbon.tres", "matteo_ribbon_kept.tres"]:
		rows.append(_row(VARIANTS + matteo_file, "해냄",
			[_attack(4.0, AR.GRAZE, PART.LEGS), _attack(8.0, AR.HIT, PART.HAT)], win, 100, 100, true))
		rows.append(_row(VARIANTS + matteo_file, "모자 먼저",
			[_attack(4.0, AR.GRAZE, PART.HAT), _attack(8.0, AR.GRAZE, PART.LEGS), _attack(12.0, AR.HIT, PART.HAT)], win, 75, 75, true))
	rows.append(_row(VARIANTS + "ottavia_curfew.tres", "해냄",
		[_attack(4.0, AR.GRAZE, PART.SWORD_ARM), _dist(6.0, DT.Distance.CLOSE), _attack(9.0, AR.HIT, PART.TORSO, close)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "ottavia_curfew.tres", "밖",
		[_attack(5.0, AR.HIT, PART.HEAD), _attack(9.0, AR.HIT, PART.TORSO)], win, 40, 40, true))
	rows.append(_row(VARIANTS + "taddeo_troupe.tres", "해냄",
		[_attack(5.0, AR.GRAZE, PART.TORSO, left), _attack(9.0, AR.HIT, PART.TORSO, right)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "taddeo_troupe.tres", "찌름",
		[_attack(4.0, AR.BLOCKED, PART.TORSO), _attack(9.0, AR.HIT, PART.TORSO, left)], win, 75, 75, true))
	# 209c의 한 번뿐인 판 열둘(결정 3352): 같은 조건의 앞 줄을 본뜬다(lute_string은 위 대련 줄 목록에, herb_path는 held5 · rash5).
	rows.append(_row(VARIANTS + "lamp_alley.tres", "해냄",
		[_attack(4.0, AR.GRAZE, PART.SWORD_ARM), _attack(8.0, AR.HIT, PART.TORSO)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "lamp_alley.tres", "실수",
		[_attack(5.0, AR.HIT, PART.HEAD), _attack(9.0, AR.HIT, PART.TORSO)], win, 70, 70, true))
	rows.append(_row(VARIANTS + "boot_shine.tres", "해냄",
		[_attack(4.0, AR.GRAZE, PART.LEGS), _attack(8.0, AR.HIT, PART.LEGS)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "boot_shine.tres", "물러섬",
		[_dist(2.0, DT.Distance.FAR), _dist(4.0, DT.Distance.ENGAGE), _attack(6.0, AR.GRAZE, PART.TORSO), _attack(10.0, AR.HIT, PART.LEGS)], win, 65, 65, true))
	rows.append(_row(VARIANTS + "paper_blot.tres", "해냄",
		[_attack(4.0, AR.GRAZE, PART.TORSO), _attack(8.0, AR.HIT, PART.SWORD_ARM)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "paper_blot.tres", "실수",
		[_attack(5.0, AR.HIT, PART.HEAD), _attack(9.0, AR.HIT, PART.SWORD_ARM)], win, 70, 70, true))
	rows.append(_row(VARIANTS + "water_path.tres", "해냄",
		[_attack(4.0, AR.GRAZE, PART.TORSO), _attack(8.0, AR.HIT, PART.LEGS)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "water_path.tres", "다리 먼저",
		[_attack(4.0, AR.GRAZE, PART.LEGS), _attack(8.0, AR.GRAZE, PART.TORSO), _attack(12.0, AR.HIT, PART.LEGS)], win, 75, 75, true))
	rows.append(_row(VARIANTS + "rope_ground.tres", "해냄",
		[_attack(5.0, AR.GRAZE, PART.TORSO, left), _attack(9.0, AR.HIT, PART.TORSO, right)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "rope_ground.tres", "찌름",
		[_attack(4.0, AR.BLOCKED, PART.TORSO), _attack(9.0, AR.HIT, PART.TORSO, left)], win, 75, 75, true))
	rows.append(_row(VARIANTS + "cheese_gate.tres", "해냄",
		[_habit_tell(4.0), _strike(5.0, SR.BLOCKED), _attack(9.0, AR.HIT, PART.LEGS)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "cheese_gate.tres", "모자람",
		[_attack(5.0, AR.GRAZE, PART.TORSO), _attack(9.0, AR.HIT, PART.LEGS)], win, 75, 75, true))
	rows.append(_row(VARIANTS + "egg_wash.tres", "해냄",
		[_habit_tell(4.0), _strike(5.0, SR.BLOCKED), _attack(9.0, AR.HIT, PART.TORSO)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "egg_wash.tres", "밀려남",
		[_habit_tell(4.0), _strike(5.0, SR.BLOCKED, {"shove": true}), _attack(9.0, AR.HIT, PART.TORSO)], win, 75, 75, true))
	rows.append(_row(VARIANTS + "herb_path.tres", "해냄", held5, win, 100, 100, true))
	rows.append(_row(VARIANTS + "herb_path.tres", "실수", rash5, win, 65, 65, true))
	rows.append(_row(VARIANTS + "glass_cup.tres", "해냄",
		[_attack(5.0, AR.GRAZE, PART.SWORD_HAND), _attack(9.0, AR.HIT, PART.SWORD_HAND)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "glass_cup.tres", "맞음",
		[_strike(4.0, SR.GRAZE, {"posture_loss": 1}), _attack(6.0, AR.GRAZE, PART.TORSO), _attack(10.0, AR.HIT, PART.SWORD_HAND)], win, 65, 65, true))
	rows.append(_row(VARIANTS + "plume_debt.tres", "해냄",
		[_attack(4.0, AR.GRAZE, PART.HAT), _attack(8.0, AR.HIT, PART.HAT)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "plume_debt.tres", "실수",
		[_attack(4.0, AR.GRAZE, PART.TORSO), _attack(6.0, AR.GRAZE, PART.TORSO), _attack(9.0, AR.HIT, PART.HEAD), _attack(13.0, AR.HIT, PART.HAT)], win, 50, 50, true))
	rows.append(_row(VARIANTS + "goat_rope.tres", "해냄",
		[_attack(4.0, AR.GRAZE, PART.LEGS), _attack(8.0, AR.HIT, PART.SWORD_HAND)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "goat_rope.tres", "손 먼저",
		[_attack(4.0, AR.GRAZE, PART.SWORD_HAND), _attack(8.0, AR.GRAZE, PART.LEGS), _attack(12.0, AR.HIT, PART.SWORD_HAND)], win, 75, 75, true))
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


## 치지 않고 막기만 한 판(R09b ㉮): 1초 교전, 4~28초 3초마다 막기(7 · 16초는 받아넘김), 31 · 34 · 37초 스침, 40초 유효타. 모두 situation 인자.
func _throw_guard_only(situation: int) -> Array:
	var out: Array = [_dist(1.0, DT.Distance.ENGAGE)]
	var t := 4
	while t <= 28:
		out.append(_strike(float(t), SR.PARRIED if t == 7 or t == 16 else SR.BLOCKED))
		t += 3
	for scratch_t in [31.0, 34.0, 37.0]:
		out.append(_strike(scratch_t, SR.GRAZE, {"situation": situation}))
	out.append(_strike(40.0, SR.HIT, {"situation": situation}))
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


## 예비 동작 시작. attack은 sweep · chain만 가진 작은 AttackData(is_habit 거짓).
func _tell(t: float, sweep := false, chain := 0) -> Dictionary:
	var atk := AttackData.new()
	atk.sweep = sweep
	for i in chain:
		atk.chain.append(AttackData.new())
	return {"type": DuelRecord.TELL_START, "t": t, "is_habit": false, "attack": atk, "strike_time": t + 0.6, "duration": 0.6, "height": -1, "heights": []}


func _feint(t: float, bitten := false) -> Dictionary:
	return {"type": DuelRecord.FEINT, "t": t, "bitten": bitten, "next_strike": t + 0.6}


## 송곳이 가린 줄(cols)이 붙은 막힘.
func _strike_cover(t: float, cols: Array) -> Dictionary:
	return _strike(t, SR.BLOCKED, {"cover": cols})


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
	if condition is CloseFinishCondition:
		return "CLOSE_FINISH"
	if condition is FlourishCondition:
		return "FLOURISH"
	if condition is ForbidCondition:
		return "FORBID"
	return "OTHER"
