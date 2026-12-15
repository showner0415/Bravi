extends RefCounted
## T577~T580: 새 덧조건 "장기 뒤에 끝내기"(계획 R12b, 결정 5380~5388) — 셈 · 데이터 규칙 · 변주의 장기 표지 · 반증.
## 메모리의 SignatureFinishCondition과 손으로 지은 기록만 쓴다. 로드한 자원은 읽기만 하고 시험 사본은 new() · duplicate()로 짓는다.

const DT := preload("res://scripts/duel/duel_types.gd")
const BorrowedHands := preload("res://tests/borrowed_hands.gd")

const AR := DT.AttackResult
const SR := DT.StrikeResult
const PART := DT.Part

const TRIAL_DIR := "res://data/trials"
const COMMISSION_DIR := "res://data/commissions"
const SCHEDULE_PATH := "res://data/day_schedule.tres"
const DUEL_PATH := "res://scenes/duel/duel.tscn"
const OPPONENT_DIR := "res://data/opponents/"
## 장기 몫의 바닥(결정 5385) — 장기의 빈틈이 아예 드문 판(멧돼지 0 · 장기 없는 단 0)을 거른다.
const SIG_SHARE_MIN := 0.2
## 변주의 signature가 뿌리와 다른 (상대 파일 이름|뿌리 이름) -> 까닭 한 줄. 지금 데이터가 걸리면 데이터를 고치지 않고 여기에 뺀다.
const SIG_VARIANT_EXEMPT := {}
const SIG_TRIALS := {"r12b_sig_baker": "opponent_07", "r12b_sig_beat": "opponent_05", "r12b_sig_cover": "opponent_08"}
# 장기와 버릇 반응이 같은 동작이라 색 낱말로만 가른다(W4)
const SIG_COLOR_WORDS := {}

var _tree: SceneTree
var _live: Array[Node] = []


func list(tree: SceneTree) -> Array:
	_tree = tree
	return [
		{"id": "T577", "name": "장기 뒤에 끝내기 셈: 안 · 밖의 경계 · 판정 없음 · 키 없음 · 채점 · 경고 · 글 · 결투 화면 덧말", "fn": t577_signature_math},
		{"id": "T578", "name": "장기 뒤에 끝내기 데이터 규칙: 이 덧조건을 가진 판마다 짜임 · 이름 · 장기 몫", "fn": t578_signature_data},
		{"id": "T579", "name": "변주의 장기 표지: 모든 상대 · 단의 뿌리와 변주의 signature가 같다", "fn": t579_variant_signature},
		{"id": "T580", "name": "장기 뒤에 끝내기 반증: 같은 규칙 함수가 나쁜 사본을 잡는다 · 몫 셈은 회수 있는 길만", "fn": t580_signature_counterexamples},
		{"id": "T581", "name": "장기 뒤에 끝내기 시험 판 셋: 짜임 · 사연의 길이와 낱말 · 03의 색이 사연을 받친다", "fn": t581_signature_trials},
	]


func cleanup() -> void:
	_free_live()


func _free_live() -> void:
	for node in _live:
		if is_instance_valid(node):
			if node.get_parent() != null:
				node.get_parent().remove_child(node)
			node.free()
	_live.clear()


func _expect(errs: Array[String], cond: bool, msg: String) -> void:
	if not cond:
		errs.append(msg)


func _result(errs: Array[String]) -> String:
	return "OK" if errs.is_empty() else " / ".join(errs)


# ================================================================ 기록 도우미

func _tell(t: float, signature := false, habit := false, with_attack := true) -> Dictionary:
	var atk: AttackData = null
	if with_attack:
		atk = AttackData.new()
		atk.signature = signature
	return {"type": DuelRecord.TELL_START, "t": t, "is_habit": habit, "attack": atk}


## 마지막 타격(next_strike -1)이면 recovery_end를 싣는다.
func _strike(t: float, recovery: float, result := SR.BLOCKED) -> Dictionary:
	return {"type": DuelRecord.STRIKE, "t": t, "result": result, "recovery": recovery, "recovery_end": t + recovery, "next_strike": -1.0}


func _att(t: float, result: int, extra := {}) -> Dictionary:
	var ev := {"type": DuelRecord.ATTACK, "t": t, "result": result, "part": PART.TORSO, "direction": DT.Direction.CENTER, "height": DT.Height.MID,
		"distance": DT.Distance.ENGAGE, "pressed_distance": DT.Distance.ENGAGE, "lunge": false}
	ev.merge(extra, true)
	return ev


func _stag(t: float) -> Dictionary:
	return {"type": DuelRecord.STAGGER_START, "t": t, "end_time": t + 3.0}


func _stag_end(t: float) -> Dictionary:
	return {"type": DuelRecord.STAGGER_END, "t": t}


func _rec(events: Array, reason: int) -> DuelRecord:
	var rec := DuelRecord.new()
	for ev in events:
		rec.add(ev as Dictionary)
	if reason != DT.EndReason.NONE:
		rec.ended = true
		rec.end_reason = reason
	return rec


func _cond(note := "치고 빠지기") -> SignatureFinishCondition:
	var c := SignatureFinishCondition.new()
	c.miss_penalty = 30
	c.style_note = note
	return c


func _commission(sig: SignatureFinishCondition) -> Commission:
	var c := Commission.new()
	c.conditions = [FirstBloodCondition.new()]
	if sig != null:
		c.modifiers = [sig]
	return c


## 스침으로 무너뜨리고(같은 t) 그 뒤 유효타로 끝낸 기록. mid는 무너뜨리기까지의 이벤트.
func _finished(mid: Array, stagger_t: float) -> DuelRecord:
	var events: Array = mid.duplicate()
	events.append(_att(stagger_t, AR.GRAZE))
	events.append(_stag(stagger_t))
	events.append(_att(stagger_t + 0.5, AR.HIT))
	return _rec(events, DT.EndReason.CONDITION)


func _judge(rec: DuelRecord) -> Dictionary:
	return _cond().judge(rec)


# ================================================================ T577

func t577_signature_math() -> String:
	var errs: Array[String] = []
	var cond := _cond()
	# ① 안 · 밖의 경계
	var j: Dictionary = _judge(_finished([_tell(1.0, true), _strike(2.0, 1.3)], 3.0))
	_expect(errs, j["finish"] == 1 and j["why"] == &"sig", "[① 장기 회수 중 스침 무너뜨림] %s" % str(j))
	j = _judge(_finished([_tell(1.0, true), _strike(2.0, 2.15, SR.PARRIED)], 3.5))
	_expect(errs, j["finish"] == 1, "[① 받아넘긴 뒤 스침] %s" % str(j))
	j = _judge(_finished([_tell(1.0), _strike(2.0, 1.6)], 3.0))
	_expect(errs, j["finish"] == 0 and j["why"] == &"basic", "[① 기본 검술] %s" % str(j))
	j = _judge(_finished([_tell(1.0, false, true), _strike(2.0, 1.0)], 2.5))
	_expect(errs, j["finish"] == 0 and j["why"] == &"habit", "[① 버릇 반응] %s" % str(j))
	j = _judge(_finished([_tell(1.0, true), _strike(2.0, 1.0)], 5.0))
	_expect(errs, j["finish"] == 0 and j["why"] == &"idle", "[① 장기 뒤 recovery_end를 넘은 런지] %s" % str(j))
	j = _judge(_finished([_tell(1.0, true), _att(1.3, AR.GRAZE, {"meet": &"hit"}), _stag(1.3), _stag_end(2.0)], 2.5))
	_expect(errs, j["finish"] == 0, "[① 놓친 무너짐 뒤 다시 무너뜨림의 사전 확인] %s" % str(j))
	# 장기 예비 중 맞받음으로 무너뜨려 끝냄(안)
	var meet_events: Array = [_tell(1.0, true), _att(1.3, AR.GRAZE, {"meet": &"hit"}), _stag(1.3), _att(1.8, AR.HIT)]
	j = _judge(_rec(meet_events, DT.EndReason.CONDITION))
	_expect(errs, j["finish"] == 1, "[① 장기 예비 중 맞받음] %s" % str(j))
	# 장기 무너짐을 놓치고 기본 검술에서 다시 무너뜨려 끝냄(밖)
	var missed: Array = [_tell(1.0, true), _strike(2.0, 1.3), _att(3.0, AR.GRAZE), _stag(3.0), _stag_end(6.0), _tell(7.0), _strike(8.0, 1.6)]
	j = _judge(_finished(missed, 9.5))
	_expect(errs, j["finish"] == 0 and j["why"] == &"basic", "[① 장기 무너짐을 놓친 뒤 기본에서 끝냄] %s" % str(j))
	# 스침은 밖에서 여럿, 마지막 무너뜨림만 장기(안)
	var many: Array = [_tell(1.0), _strike(2.0, 1.6), _att(2.5, AR.GRAZE), _tell(4.0), _strike(5.0, 1.6), _att(5.5, AR.GRAZE),
		_tell(7.0, true), _strike(8.0, 1.3)]
	j = _judge(_finished(many, 9.0))
	_expect(errs, j["finish"] == 1, "[① 밖의 스침 여럿 · 마지막만 장기] %s" % str(j))
	# 회수 중 스침이 무너뜨리지 않고 회수가 끝난 뒤 다시 닿음(창 닫힘)
	j = _judge(_finished([_tell(1.0, true), _strike(2.0, 1.0), _att(2.5, AR.GRAZE)], 3.5))
	_expect(errs, j["finish"] == 0 and j["why"] == &"idle", "[① 스침으로 창이 닫힌 뒤] %s" % str(j))
	# SHOVE는 창을 안 닫는다
	j = _judge(_finished([_tell(1.0, true), _strike(2.0, 1.5), {"type": DuelRecord.SHOVE, "t": 2.5, "cancelled_attack": true}], 3.0))
	_expect(errs, j["finish"] == 1, "[① SHOVE 뒤 recovery_end 안] %s" % str(j))
	# 송곳에 걸리면 창이 닫힌다
	j = _judge(_finished([_tell(1.0, true), _strike(2.0, 1.5), _att(2.4, AR.BLOCKED, {"spiked": true})], 3.0))
	_expect(errs, j["finish"] == 0, "[① 송곳에 걸린 뒤] %s" % str(j))
	# ② 판정 없음
	var open_rec := _rec([_tell(1.0), _strike(2.0, 1.6), _att(3.0, AR.GRAZE), _stag(3.0), _att(3.5, AR.HIT)], DT.EndReason.NONE)
	var time_up := _rec([_tell(1.0), _strike(2.0, 1.6), _att(3.0, AR.GRAZE), _stag(3.0), _att(3.5, AR.HIT)], DT.EndReason.TIME_UP)
	var graze_end := _rec([_tell(1.0), _strike(2.0, 1.6), _att(3.0, AR.GRAZE), _stag(3.0)], DT.EndReason.CONDITION)
	var none_att := _rec([_tell(1.0), _strike(2.0, 1.6)], DT.EndReason.CONDITION)
	for pair in [["안 끝남", open_rec], ["TIME_UP", time_up], ["마지막 ATTACK이 유효타 아님", graze_end], ["ATTACK 없음", none_att]]:
		var r: DuelRecord = pair[1]
		_expect(errs, int(cond.judge(r)["finish"]) == -1 and cond.penalty(r) == 0 and cond.explain(r).is_empty(), "[② %s] 판정이 선다" % pair[0])
	# ③ 키 없음
	var bare_tell := {"type": DuelRecord.TELL_START, "t": 1.0}
	var bare_strike := {"type": DuelRecord.STRIKE, "t": 2.0, "result": SR.BLOCKED}
	var bare_att := {"type": DuelRecord.ATTACK, "t": 3.0, "result": AR.GRAZE}
	var bare_hit := {"type": DuelRecord.ATTACK, "t": 3.5, "result": AR.HIT}
	j = _judge(_rec([bare_tell, bare_strike, bare_att, _stag(3.0), bare_hit], DT.EndReason.CONDITION))
	_expect(errs, j["finish"] == 0 and j["why"] == &"basic", "[③ 키 없는 이벤트] %s" % str(j))
	j = _judge(_rec([_tell(1.0, false, false, false), _strike(2.0, 1.0), bare_att, _stag(3.0), bare_hit], DT.EndReason.CONDITION))
	_expect(errs, j["finish"] == 0 and j["why"] == &"basic", "[③ attack: null] %s" % str(j))
	# ④ 채점
	var inside := _finished([_tell(1.0, true), _strike(2.0, 1.3)], 3.0)
	var outside := _finished([_tell(1.0), _strike(2.0, 1.6)], 3.0)
	var with_sig := _commission(_cond())
	var plain := _commission(null)
	var in_score := with_sig.evaluate(inside)
	_expect(errs, in_score == plain.evaluate(inside), "[④ 안] 덧조건 있는 판이 없는 판과 점수가 다르다: %d / %d" % [in_score, plain.evaluate(inside)])
	_expect(errs, with_sig.evaluate(outside) == maxi(plain.evaluate(outside) - 30, 0) and plain.evaluate(outside) > 30, "[④ 밖] 점수 %d (덧조건 없는 판 %d)" % [with_sig.evaluate(outside), plain.evaluate(outside)])
	_expect(errs, with_sig.evaluate(graze_end) == 0,"[④ 첫 피 0] 감점이 바닥 아래로 갔다")
	# ⑤ finish_warning
	var warn_open := _rec([_tell(1.0), _strike(2.0, 1.6), _att(3.0, AR.GRAZE), _stag(3.0)], DT.EndReason.NONE)
	_expect(errs, cond.finish_warning(warn_open) == "장기 밖의 무너짐 — 끝내면 -30", "[⑤ 열린 밖 무너짐] '%s'" % cond.finish_warning(warn_open))
	var warn_in := _rec([_tell(1.0, true), _strike(2.0, 1.3), _att(3.0, AR.GRAZE), _stag(3.0)], DT.EndReason.NONE)
	_expect(errs, cond.finish_warning(warn_in) == "", "[⑤ 열린 안 무너짐] 글이 선다")
	var warn_closed := _rec([_tell(1.0), _strike(2.0, 1.6), _att(3.0, AR.GRAZE), _stag(3.0), _stag_end(5.0)], DT.EndReason.NONE)
	_expect(errs, cond.finish_warning(warn_closed) == "", "[⑤ 무너짐이 끝난 뒤] 글이 선다")
	_expect(errs, cond.finish_warning(outside) == "", "[⑤ 끝난 기록] 글이 선다")
	_expect(errs, CommissionCondition.new().finish_warning(warn_open) == "", "[⑤ 기반 클래스 기본값]이 빈 글이 아니다")
	errs.append_array(_hud_check())
	# ⑥ 글
	_expect(errs, cond.describe() == "장기(치고 빠지기)의 빈틈에서 끝내기 · 밖이면 -30", "[⑥ describe] %s" % cond.describe())
	_expect(errs, cond.short_describe() == "장기에서 끝내기 -30", "[⑥ short_describe] %s" % cond.short_describe())
	var lines := cond.explain(inside)
	_expect(errs, lines.size() == 1 and lines[0] == "치고 빠지기의 빈틈에서 끝냈다 — 감점 없음", "[⑥ 안 줄] %s" % str(lines))
	for pair in [[outside, "기본 검술의 빈틈에서"], [_finished([_tell(1.0, false, true), _strike(2.0, 1.0)], 2.5), "버릇의 반응에서"],
			[_finished([_tell(1.0, true), _strike(2.0, 1.0)], 5.0), "빈틈 밖(런지 등)에서"]]:
		var out := cond.explain(pair[0])
		_expect(errs, out.size() == 1 and out[0].contains(pair[1]) and out[0].contains("치고 빠지기 뒤였어야") and out[0].ends_with("-30"), "[⑥ 밖 줄 %s] %s" % [pair[1], str(out)])
	var bare := _cond("")
	var bare_lines := bare.explain(outside)
	_expect(errs, bare_lines.size() == 1 and bare_lines[0].contains("장기 뒤였어야"), "[⑥ style_note 빈 밖 줄] %s" % str(bare_lines))
	return _result(errs)


## 결투 화면 조준 덧말: 덧조건 없는 판 · 밀착 덧조건 판은 그대로, 이 덧조건은 열린 밖 무너짐일 때만 글을 보탠다.
func _hud_check() -> Array[String]:
	var errs: Array[String] = []
	var base := load("%s/r09d_close_mask.tres" % TRIAL_DIR) as Commission
	if base == null:
		return ["[⑤ HUD] 시험 판을 못 읽음"]
	var c := base.duplicate(true) as Commission
	var duel := _spawn(c)
	duel.call("advance", 1.0 / 60.0)
	var core := duel.get("core") as DuelCore
	core.distance = DT.Distance.ENGAGE
	_expect(errs, DuelHud.modifier_warning(c, core, false).contains("밀착 밖에서 끝내면 -30"), "[⑤ HUD] 밀착 덧조건의 덧말이 달라졌다")
	_expect(errs, DuelHud.modifier_warning(null, core, false) == "", "[⑤ HUD] 의뢰 없음")
	var s := c.duplicate(true) as Commission
	var mods: Array[CommissionCondition] = [_cond()]
	s.modifiers = mods
	_expect(errs, DuelHud.modifier_warning(s, core, false) == "", "[⑤ HUD] 무너짐 전에 덧말이 선다")
	core.record.add(_tell(1.0))
	core.record.add(_stag(2.0))
	_expect(errs, DuelHud.modifier_warning(s, core, false) == "장기 밖의 무너짐 — 끝내면 -30", "[⑤ HUD] 밖 무너짐 덧말: '%s'" % DuelHud.modifier_warning(s, core, false))
	_free_live()
	return errs


func _spawn(commission: Commission) -> Node:
	var duel: Node = (load(DUEL_PATH) as PackedScene).instantiate()
	duel.set("commission", commission)
	duel.set("mouse_aim_enabled", false)
	duel.set("rng_seed", 1)
	_tree.root.add_child(duel)
	_live.append(duel)
	return duel


# ================================================================ 데이터 규칙(T578의 몸)

## 그 단(at_tier의 0부터 센 번호)의 장기 몫 = 장기 뿌리 카드 가운데 회수 있는 길의 비율 ÷ 카드 합(결정 5385).
func _share(opp: OpponentData, tier: int) -> float:
	var tiered := opp.at_tier(tier)
	var total := 0
	var sig := 0.0
	for atk in tiered.attacks:
		var cards := BorrowedHands.cards_of(atk, 1)
		total += cards
		if atk.signature and cards > 0:
			var routes := BorrowedHands.routes_of(atk)
			var with_recovery := 0
			for route in routes:
				if route.recovery_time > 0.0:
					with_recovery += 1
			sig += float(cards) * float(with_recovery) / float(routes.size())
	return sig / float(total) if total > 0 else 0.0


## 판 하나의 문제 목록(빈 목록이 통과). tiers는 이 판이 서는 단(at_tier 번호)들.
func _sig_problems(c: Commission, tiers: Array[int]) -> Array[String]:
	var out: Array[String] = []
	var sigs: Array[SignatureFinishCondition] = []
	for mod in c.modifiers:
		if mod is SignatureFinishCondition:
			sigs.append(mod as SignatureFinishCondition)
	for cond in c.conditions:
		if cond is SignatureFinishCondition:
			out.append("본 조건 칸에 들어 있다")
	if sigs.size() != 1:
		out.append("덧조건 칸의 이 덧조건이 %d개(기대 1)" % sigs.size())
	if not sigs.is_empty() and sigs[0].miss_penalty <= 0:
		out.append("miss_penalty가 0 이하")
	for cond in c.conditions:
		if not (cond is FirstBloodCondition or cond is TargetPartCondition):
			out.append("본 조건이 첫 피 · 부위가 아니다")
	if c.opponent == null:
		out.append("상대 없음")
		return out
	if BorrowedHands.BORROWERS.has(c.opponent.resource_path):
		out.append("빌린 손 상대(%s)" % c.opponent.resource_path.get_file())
	if not sigs.is_empty() and sigs[0].style_note != c.opponent.style_name:
		out.append("style_note '%s' != style_name '%s'" % [sigs[0].style_note, c.opponent.style_name])
	for tier in tiers:
		var share := _share(c.opponent, tier)
		if share < SIG_SHARE_MIN:
			out.append("%d단 장기 몫 %.2f < %.2f" % [tier + 1, share, SIG_SHARE_MIN])
	return out


func _has_sig(c: Commission) -> bool:
	for mod in c.modifiers:
		if mod is SignatureFinishCondition:
			return true
	for cond in c.conditions:
		if cond is SignatureFinishCondition:
			return true
	return false


func _days_of(c: Commission, schedule: DaySchedule) -> Array:
	var out: Array = []
	var n := 0
	for day in schedule.days:
		if day == null:
			continue
		n += 1
		for item in day.commissions:
			if item != null and item.resource_path == c.resource_path:
				out.append(n)
				break
	for tale in schedule.tales:
		if tale != null and tale.commission != null and tale.chapter == &"" and tale.commission.resource_path == c.resource_path:
			out.append(tale.from_day)
	return out


func t578_signature_data() -> String:
	var errs: Array[String] = []
	var schedule := load(SCHEDULE_PATH) as DaySchedule
	var count := 0
	for dir in [TRIAL_DIR, COMMISSION_DIR]:
		var is_trial: bool = dir == TRIAL_DIR
		for c: Commission in CommissionLibrary.load_tree(dir):
			if not _has_sig(c):
				continue
			count += 1
			var stem := c.resource_path.get_file().get_basename()
			var tiers: Array[int] = []
			if c.opponent != null:
				if is_trial:
					tiers.append(0)
				else:
					var days := _days_of(c, schedule)
					if days.is_empty():
						errs.append("[%s] 서는 날을 못 찾음 — R12c가 날의 셈을 더할 것" % stem)
					else:
						var first: int = days.min()
						for tier in range(c.opponent.tier_for_day(first), c.opponent.tier_count()):
							tiers.append(tier)
			for problem in _sig_problems(c, tiers):
				errs.append("[%s] %s" % [stem, problem])
			if c.opponent != null:
				for tier in tiers:
					print("INFO T578 %s %d단 장기 몫 %.2f" % [stem, tier + 1, _share(c.opponent, tier)])
	print("INFO T578 이 덧조건을 가진 판 %d" % count)
	return _result(errs)


# ================================================================ T579

func t579_variant_signature() -> String:
	var errs: Array[String] = []
	for path in BorrowedHands.opponent_paths():
		var opp := load(path) as OpponentData
		if opp == null:
			continue
		var stem := path.get_file().get_basename()
		for root in BorrowedHands.tier_attacks(opp):
			for variant in root.variants:
				var v := variant as AttackData
				if v == null or v.signature == root.signature:
					continue
				if SIG_VARIANT_EXEMPT.has("%s|%s" % [stem, root.attack_name]):
					continue
				errs.append("[%s] 뿌리 '%s'(signature %s)의 변주 '%s'가 %s" % [stem, root.attack_name, str(root.signature), v.attack_name, str(v.signature)])
	return _result(errs)


# ================================================================ T580

func t580_signature_counterexamples() -> String:
	var errs: Array[String] = []
	var o07 := load("%sopponent_07.tres" % OPPONENT_DIR) as OpponentData
	var o09 := load("%sopponent_09.tres" % OPPONENT_DIR) as OpponentData
	var o10 := load("%sopponent_10.tres" % OPPONENT_DIR) as OpponentData
	var o13 := load("%sopponent_13.tres" % OPPONENT_DIR) as OpponentData
	var one: Array[int] = [0]
	var good := _commission(_cond(o07.style_name))
	good.opponent = o07
	_expect(errs, _sig_problems(good, one).is_empty(), "[기준] 07 1단 사본이 걸린다: %s" % str(_sig_problems(good, one)))
	# 멧돼지 — 모든 단
	var boar := good.duplicate() as Commission
	boar.opponent = o09
	var boar_sig := _cond(o09.style_name)
	var boar_mods: Array[CommissionCondition] = [boar_sig]
	boar.modifiers = boar_mods
	var all_tiers: Array[int] = []
	for tier in o09.tier_count():
		all_tiers.append(tier)
	var boar_problems := _sig_problems(boar, all_tiers)
	_expect(errs, boar_problems.size() >= all_tiers.size(), "[멧돼지] 모든 단이 잡히지 않는다: %s" % str(boar_problems))
	# 장기 없는 단
	var no_sig_opp := o07.duplicate() as OpponentData
	var plain_attacks: Array[AttackData] = []
	for atk in o07.attacks:
		if not atk.signature:
			plain_attacks.append(atk)
	no_sig_opp.attacks = plain_attacks
	var no_sig := good.duplicate() as Commission
	no_sig.opponent = no_sig_opp
	_expect(errs, not _sig_problems(no_sig, one).is_empty(), "[장기 없는 단] 잡히지 않는다")
	# 바스티아노(빌린 손)
	var borrowed := good.duplicate() as Commission
	borrowed.opponent = o10
	var b_sig := _cond(o10.style_name)
	var b_mods: Array[CommissionCondition] = [b_sig]
	borrowed.modifiers = b_mods
	var b_problems := _sig_problems(borrowed, one)
	var found_borrowed := false
	for p in b_problems:
		if p.contains("빌린 손"):
			found_borrowed = true
	_expect(errs, found_borrowed, "[바스티아노] 빌린 손으로 잡히지 않는다: %s" % str(b_problems))
	# style_note 다름
	var wrong_note := good.duplicate() as Commission
	var wn_mods: Array[CommissionCondition] = [_cond("다른 이름")]
	wrong_note.modifiers = wn_mods
	_expect(errs, not _sig_problems(wrong_note, one).is_empty(), "[style_note 다름] 잡히지 않는다")
	# 본 조건이 대련
	var spar := good.duplicate() as Commission
	var spar_conds: Array[CommissionCondition] = [SparCondition.new()]
	spar.conditions = spar_conds
	_expect(errs, not _sig_problems(spar, one).is_empty(), "[본 조건 대련] 잡히지 않는다")
	# 덧조건 둘
	var twice := good.duplicate() as Commission
	var twice_mods: Array[CommissionCondition] = [_cond(o07.style_name), _cond(o07.style_name)]
	twice.modifiers = twice_mods
	_expect(errs, not _sig_problems(twice, one).is_empty(), "[덧조건 둘] 잡히지 않는다")
	# 몫 셈: 마르치아 1단은 맞받을 길 q(회수 0)를 빼고 받을 길(qh · ql)만 센다
	var share13 := _share(o13, 0)
	var dup13 := o13.duplicate() as OpponentData
	var bumped: Array[AttackData] = []
	for atk in o13.attacks:
		var copy := atk.duplicate() as AttackData
		if copy.signature:
			copy.recovery_time = 1.0
		bumped.append(copy)
	dup13.attacks = bumped
	var share13_all := _share(dup13, 0)
	_expect(errs, share13 > 0.0, "[몫 셈] 마르치아 1단 몫이 0이다")
	_expect(errs, share13 < share13_all, "[몫 셈] q의 회수를 뺀 몫 %.3f이 q가 회수 있다고 친 사본 %.3f보다 작지 않다" % [share13, share13_all])
	return _result(errs)


# ================================================================ T581

func t581_signature_trials() -> String:
	var errs: Array[String] = []
	var words_src := load("res://tests/story_words_tests.gd") as GDScript
	var sig_words: Dictionary = words_src.get_script_constant_map()["SIG_WORDS"]
	var rx := RegEx.new()
	rx.compile("[0-9]")
	for stem: String in SIG_TRIALS:
		var c := load("%s/%s.tres" % [TRIAL_DIR, stem]) as Commission
		if c == null:
			errs.append("[%s] 판이 없다" % stem)
			continue
		var opp_key: String = SIG_TRIALS[stem]
		_expect(errs, c.opponent != null and c.opponent.resource_path.get_file().get_basename() == opp_key, "[%s] 상대가 %s가 아니다" % [stem, opp_key])
		_expect(errs, c.conditions.size() == 1 and c.conditions[0] is FirstBloodCondition, "[%s] 본 조건이 첫 피 하나가 아니다" % stem)
		_expect(errs, c.modifiers.size() == 1 and c.modifiers[0] is SignatureFinishCondition, "[%s] 덧조건이 이 덧조건 하나가 아니다" % stem)
		if c.modifiers.size() == 1 and c.modifiers[0] is SignatureFinishCondition:
			_expect(errs, (c.modifiers[0] as SignatureFinishCondition).miss_penalty == 30, "[%s] 감점이 30이 아니다" % stem)
		_expect(errs, c.opponent_posture_max == 0, "[%s] 자세 칸이 0이 아니다" % stem)
		var paras := c.dialogue.split("\n")
		_expect(errs, paras.size() == 2, "[%s] 사연 문단이 둘이 아니다(%d)" % [stem, paras.size()])
		_expect(errs, c.dialogue.length() <= 280, "[%s] 사연 %d자 > 280" % [stem, c.dialogue.length()])
		for p in paras:
			_expect(errs, p.length() <= 110, "[%s] 문단 %d자 > 110" % [stem, p.length()])
		_expect(errs, rx.search(c.dialogue) == null, "[%s] 사연에 숫자가 있다" % stem)
		if paras.size() == 2:
			var second: String = paras[1]
			_expect(errs, second.contains("장기"), "[%s] 둘째 문단에 '장기'가 없다" % stem)
			_expect(errs, second.contains("빈틈"), "[%s] 둘째 문단에 '빈틈'이 없다" % stem)
			var hit := false
			for w: String in sig_words.get(opp_key, []):
				if second.contains(w):
					hit = true
			_expect(errs, hit, "[%s] 둘째 문단에 장기 말이 없다" % stem)
			for w: String in SIG_COLOR_WORDS.get(opp_key, []):
				_expect(errs, second.contains(w), "[%s] 둘째 문단에 색 낱말 '%s'가 없다" % [stem, w])
		for line: String in [c.dialogue, c.success_line, c.partial_line, c.fail_line, c.decline_line]:
			_expect(errs, not line.contains("제 색"), "[%s] 글에 개발 용어 '제 색'이 있다" % stem)
	# 색 낱말로 가르는 상대: 장기 뿌리와 버릇 반응의 색이 달라야 사연이 참이다
	for opp_key: String in SIG_COLOR_WORDS:
		var o := load("%s%s.tres" % [OPPONENT_DIR, opp_key]) as OpponentData
		var sig_colors: Array[Color] = []
		for atk in o.attacks:
			if atk.signature:
				sig_colors.append(atk.pose_color)
		_expect(errs, not sig_colors.is_empty(), "[%s] 1단에 장기 뿌리가 없다" % opp_key)
		for habit in o.habits:
			if habit.response == null:
				continue
			for col in sig_colors:
				_expect(errs, not habit.response.pose_color.is_equal_approx(col), "[%s] 버릇 반응의 색이 장기와 같다 — 사연이 거짓이 된다" % opp_key)
	return _result(errs)
