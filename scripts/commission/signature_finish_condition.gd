class_name SignatureFinishCondition
extends CommissionCondition
## 덧조건: 판을 끝낸 유효타가 든 무너짐이 그 상대의 장기 패턴 안에서 시작되지 않았으면 한 번 깎는다(R12b 결정 5380).
## 기록만 앞에서부터 걷는다 - 판정 · 뇌 · 이벤트에 칸을 더하지 않는다. 이벤트 키는 .get으로 읽는다(결정 2211).

enum Kind { BASIC, SIGNATURE, HABIT, IDLE }

@export var miss_penalty := 30
## 그 상대의 장기 이름(OpponentData.style_name) - describe가 상대를 몰라서 데이터 칸으로 받는다(결정 5384).
@export var style_note := ""


func describe() -> String:
	return "장기(%s)의 빈틈에서 끝내기 · 밖이면 -%d" % [style_note, miss_penalty]


func short_describe() -> String:
	return "장기에서 끝내기 -%d" % miss_penalty


## {finish: -1 판정 없음 / 0 밖 / 1 안, why: &"sig" / &"basic" / &"habit" / &"idle", open: 열린 무너짐 -1 없음 / 0 밖 / 1 안}
func judge(record: DuelRecord) -> Dictionary:
	var kind: int = Kind.IDLE
	var win_end := INF
	var last_inside := -1
	var last_why := &""
	var open := -1
	var last_attack_result := -1
	for ev in record.events:
		var type: StringName = ev.get("type", &"")
		var t: float = float(ev.get("t", 0.0))
		if type == DuelRecord.END:
			break
		elif type == DuelRecord.TELL_START:
			var atk: Variant = ev.get("attack", null)
			if bool(ev.get("is_habit", false)):
				kind = Kind.HABIT
			elif atk is AttackData and atk.signature:
				kind = Kind.SIGNATURE
			else:
				kind = Kind.BASIC
			win_end = INF
		elif type == DuelRecord.STRIKE:
			if float(ev.get("next_strike", -1.0)) < 0.0:
				win_end = float(ev.get("recovery_end", t + float(ev.get("recovery", 0.0))))
		elif type == DuelRecord.ATTACK:
			var result: int = int(ev.get("result", -1))
			last_attack_result = result
			# 스침 · 송곳에 걸림은 그 빈틈을 닫는다(한 빈틈에 한 번). 무너뜨린 스침은 같은 t의 STAGGER_START가 안으로 센다
			if result == DuelTypes.AttackResult.GRAZE or bool(ev.get("spiked", false)):
				win_end = minf(win_end, t)
		elif type == DuelRecord.STAGGER_START:
			if kind == Kind.SIGNATURE and t <= win_end:
				last_inside = 1
				last_why = &"sig"
			else:
				last_inside = 0
				if kind == Kind.SIGNATURE:
					last_why = &"idle"
				elif kind == Kind.HABIT:
					last_why = &"habit"
				elif kind == Kind.BASIC:
					last_why = &"basic"
				else:
					last_why = &"idle"
			open = last_inside
			kind = Kind.IDLE
		elif type == DuelRecord.STAGGER_END:
			open = -1
	var finish := -1
	if record.ended and record.end_reason == DuelTypes.EndReason.CONDITION \
			and last_attack_result == DuelTypes.AttackResult.HIT and last_inside >= 0:
		finish = last_inside
	return {"finish": finish, "why": last_why, "open": open}


func penalty(record: DuelRecord) -> int:
	return miss_penalty if int(judge(record)["finish"]) == 0 else 0


func explain(record: DuelRecord) -> Array[String]:
	var out: Array[String] = []
	var j := judge(record)
	var finish: int = int(j["finish"])
	if finish < 0:
		return out
	var name := style_note if style_note != "" else "장기"
	if finish == 1:
		out.append("%s의 빈틈에서 끝냈다 — 감점 없음" % name)
		return out
	var where := "빈틈 밖(런지 등)"
	if j["why"] == &"basic":
		where = "기본 검술의 빈틈"
	elif j["why"] == &"habit":
		where = "버릇의 반응"
	out.append("%s에서 끝냈다 — %s 뒤였어야 — -%d" % [where, name, miss_penalty])
	return out


func finish_warning(record: DuelRecord) -> String:
	if record.ended:
		return ""
	if int(judge(record)["open"]) == 0:
		return "장기 밖의 무너짐 — 끝내면 -%d" % miss_penalty
	return ""
