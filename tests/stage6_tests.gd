extends RefCounted
## T161: 6단계 완료 기준의 수 지킴(계획 051, 결정 807). 데이터만 읽고 바닥(>=)만 본다 — 상한은 없다.
## 기준의 원본은 039 결정 571의 여섯 줄이다. 의뢰는 연습 화면과 같은 길(load_tree)로 모은다.
## 연계 판(076~)은 T404 · T408이 본다 — 결정 2085(T198 ③ · ⑪은 060 묶음의 기준이다).

const Tables := preload("res://tests/story_tables.gd")
const CounterArt := preload("res://tests/counter_art_tests.gd")
const COMMISSION_DIR := "res://data/commissions"
const OPPONENT_DIR := "res://data/opponents/"
const SCHEDULE_PATH := "res://data/day_schedule.tres"
## 039가 셈한 앞의 다섯 검술. 이 밖의 이름이 새 검술이다.
## 빌린 몸인 상대(결정 842). 새 상대가 빌린 몸으로 들어오면 여기에 적는다 — 078b · 082b · 084b · 086b가 비웠다. 100b가 자노비를 비운다. 104b가 디아만테를 비운다. 109b가 람베르토를 비운다.
const ART_PENDING := ["opponent_15.tres", "opponent_16.tres", "opponent_17.tres", "opponent_18.tres", "opponent_19.tres", "opponent_20.tres"]
const OLD_STYLES := ["이어 베기", "휩쓸기", "뛰어드는 찌르기", "층층 찌르기", "엇박 찌르기"]
const NEW_FRAMES := ["pair_hatter", "court_beehive", "noble_baker", "spar"]
## 1주차의 열여덟(T198). 데이터에 주차 칸이 없어 목록으로 가른다(결정 1332) — 3주차를 더할 때 이 목록은 그대로다.
const WEEK1 := ["first_blood", "feather_cut", "throw_match", "spar", "first_blood_poor", "first_blood_usurer", "throw_bet", "legs_only", "court_beehive", "noble_baker", "pair_hatter", "pair_baker", "after_hatter", "after_baker", "close_baker", "rival_milliner", "dun_master", "washer_ledger"]
const WEEK1_STYLES := ["이어 베기", "휩쓸기", "뛰어드는 찌르기", "층층 찌르기", "엇박 찌르기", "속임 베기", "치고 빠지기"]
## 8~14일차에 그날 처음 서는 의뢰(결정 1330).
const FIRST_SEEN := {
	8: ["spice_armband", "return_hatter", "return_baker"],
	9: ["proxy_challenge"],
	10: ["swarm_customs", "washer_hand"],
	11: ["customs_boots"],
	12: ["boar_drive", "dance_beat"],
	13: ["bet_falls"],
	14: ["noble_ledger"],
}


func list(_tree: SceneTree) -> Array:
	return [
		{"id": "T161", "name": "6단계 완료 기준의 수: 의뢰 18 · 의뢰인 13 · 상대 7과 저마다의 검술 · 두 역할 인물 2 · 새 검술 2 · 이레의 새 틀 넷", "fn": t161_stage6_counts},
		{"id": "T198", "name": "2주차 묶음의 완료 기준의 수: 의뢰 28 이상 · 새 의뢰 10 · 속편 4 · 세라피나 · 고른 편 · 코르넬리아 · 의뢰인 15 · 그림 15 · 8~14일차의 새 의뢰 · 이야기 22 · 새 플래그 2 이하", "fn": t198_week2_counts},
	]


func cleanup() -> void:
	pass


func t161_stage6_counts() -> String:
	var errs: Array[String] = []
	var commissions := CommissionLibrary.load_tree(COMMISSION_DIR)
	var opponents := _opponents()
	_check_commissions(errs, commissions)
	_check_opponents(errs, opponents)
	_check_dual_roles(errs, commissions, opponents)
	_check_styles(errs, opponents)
	_check_week(errs)
	return "OK" if errs.is_empty() else ", ".join(errs)


func _expect(errs: Array[String], cond: bool, msg: String) -> void:
	if not cond:
		errs.append(msg)


func _opponents() -> Array[OpponentData]:
	var out: Array[OpponentData] = []
	var files := Array(DirAccess.get_files_at(OPPONENT_DIR))
	files.sort()
	for file: String in files:
		var name := file.trim_suffix(".remap")
		if name.get_extension() != "tres" or not name.begins_with("opponent_"):
			continue
		var data := load(OPPONENT_DIR + name) as OpponentData
		if data != null:
			out.append(data)
	return out


## ① 의뢰 18 이상. ② 서로 다른 client_name 13 이상.
func _check_commissions(errs: Array[String], commissions: Array[Commission]) -> void:
	_expect(errs, commissions.size() >= 18, "[①] 의뢰 %d (기대 18 이상)" % commissions.size())
	var names := {}
	for c in commissions:
		names[c.client_name] = true
	_expect(errs, names.size() >= 13, "[②] 의뢰인 이름 %d (기대 13 이상)" % names.size())


## ③ 상대 7 이상, 저마다 style_name 서로 다름 · 2단 이상 · 1단 고유 검술 · 제 그림.
func _check_opponents(errs: Array[String], opponents: Array[OpponentData]) -> void:
	_expect(errs, opponents.size() >= 7, "[③] 상대 %d (기대 7 이상)" % opponents.size())
	var styles := {}
	for opp in opponents:
		var tag := opp.resource_path.get_file()
		_expect(errs, not opp.style_name.is_empty(), "[③] %s의 style_name이 비었다" % tag)
		_expect(errs, not styles.has(opp.style_name), "[③] %s의 검술 이름 '%s'이 겹친다" % [tag, opp.style_name])
		styles[opp.style_name] = true
		_expect(errs, opp.tier_count() >= 2, "[③] %s의 단 수 %d (기대 2 이상)" % [tag, opp.tier_count()])
		var has_signature := false
		for attack in opp.attacks:
			if attack != null and attack.signature:
				has_signature = true
		_expect(errs, has_signature, "[③] %s의 1단에 고유 검술(signature)이 없다" % tag)
		_expect(errs, opp.art != null, "[③] %s의 art가 비었다" % tag)
		if ART_PENDING.has(tag):
			print("  INFO %s는 아직 빌린 몸이다(ART_PENDING)" % tag)
		elif opp.art != null and opp.display_name != "바르톨로":
			_expect(errs,opp.art.resource_path.get_file() != "bartolo_art.tres", "[③] %s가 바르톨로의 몸을 빌려 쓴다" % tag)


## ④ client_name이 상대의 display_name으로 끝나는 상대 둘 이상("포함"이 아니다 — 이네스는 바르톨로의 누이다).
func _check_dual_roles(errs: Array[String], commissions: Array[Commission], opponents: Array[OpponentData]) -> void:
	var hit := {}
	for opp in opponents:
		for c in commissions:
			if c.client_name.ends_with(opp.display_name):
				hit[opp.display_name] = hit.get(opp.display_name, PackedStringArray()) + PackedStringArray([c.resource_path.get_file()])
	for who: String in hit:
		print("  INFO 두 역할: %s — 의뢰 %s" % [who, ", ".join(hit[who])])
	_expect(errs, hit.size() >= 2, "[④] 의뢰인이면서 상대인 인물 %d (기대 2 이상. 맞은 상대 %s)" % [hit.size(), str(hit.keys())])


## ⑤ 층층 · 엇박이 있고 039의 앞 다섯 밖의 검술이 둘 이상.
func _check_styles(errs: Array[String], opponents: Array[OpponentData]) -> void:
	var has_tier_style := false
	var has_offbeat := false
	var fresh := 0
	for opp in opponents:
		if opp.style_name.contains("층층"):
			has_tier_style = true
		if opp.style_name.contains("엇박"):
			has_offbeat = true
		if not OLD_STYLES.has(opp.style_name):
			fresh += 1
	_expect(errs, has_tier_style, "[⑤] '층층' 검술이 없다")
	_expect(errs, has_offbeat, "[⑤] '엇박' 검술이 없다")
	_expect(errs, fresh >= 2, "[⑤] 새 검술 %d (기대 2 이상)" % fresh)


## ⑥ 일곱 날이 서로 다른 파일이고 새 틀 넷의 의뢰가 저마다 어느 날의 목록에 있다.
func _check_week(errs: Array[String]) -> void:
	var schedule := load(SCHEDULE_PATH) as DaySchedule
	if schedule == null:
		errs.append("[⑥] 일정을 읽지 못했다")
		return
	var paths := {}
	for day in schedule.days:
		if day != null:
			paths[day.resource_path] = true
	_expect(errs, schedule.days.size() >= 7 and paths.size() >= 7, "[⑥] 서로 다른 날 %d (기대 7 이상)" % paths.size())
	for stem: String in NEW_FRAMES:
		var found := false
		for day in schedule.days:
			if day == null:
				continue
			for c in day.commissions:
				if c != null and c.resource_path.get_file().get_basename() == stem:
					found = true
		_expect(errs, found, "[⑥] 새 틀 '%s'가 어느 날의 목록에도 없다" % stem)


## T198: 2주차 묶음의 완료 기준의 수(계획 060, 결정 1330~1333). 데이터만 읽고 바닥(>=)만 본다 — 새 플래그만 상한이다.
func t198_week2_counts() -> String:
	var errs: Array[String] = []
	var commissions := _without_same_duel_copies(CommissionLibrary.load_tree(COMMISSION_DIR))
	var opponents := _opponents()
	var old_list: Array[Commission] = []
	var fresh: Array[Commission] = []
	for c in commissions:
		if WEEK1.has(_stem(c)):
			old_list.append(c)
		else:
			fresh.append(c)
	_w2_commissions(errs, commissions, fresh)
	var sequels := _w2_sequels(errs, old_list, fresh)
	_w2_links(errs, fresh)
	_w2_cornelia(errs, fresh, opponents)
	var humans := _w2_opponents(errs, opponents)
	var counts := _w2_clients(errs, commissions, old_list, fresh)
	var tales := _w2_schedule(errs)
	var new_flags := _w2_flags(errs, old_list, fresh)
	print("  INFO W2 counts,%d,%d,%d,%d,%d,%d,%d,%d" % [commissions.size(), fresh.size(), sequels, counts[0], counts[1], humans, tales, new_flags])
	return "OK" if errs.is_empty() else ", ".join(errs)


func _stem(c: Commission) -> String:
	return c.resource_path.get_file().get_basename()


## same_duel인 되풀이 사본은 제 S0과 한 판으로 센다(결정 2242).
func _without_same_duel_copies(all: Array[Commission]) -> Array[Commission]:
	var copies := {}
	for step: Dictionary in Tables.RECURRING_STEPS:
		if step["same_duel_kept"]:
			copies[String(step["kept"])] = true
		if step["same_duel_failed"]:
			copies[String(step["failed"])] = true
		# foe 묶음(결정 2535): 사본 둘은 한 판이라 대표(failed, 한 갈래는 kept)만 센다.
		if step.has("foe") and String(step["failed"]) != "":
			copies[String(step["kept"])] = true
		# tail_b*의 날로 거른 S0 사본도 같은 판이다(결정 2561 · 2563).
		if step.has("late_base"):
			copies[String(step["late_base"])] = true
	# 문 자리의 before는 same_as의 같은 판 사본이다(결정 2271 · 2563).
	for slot: Dictionary in Tables.DOOR_SLOTS:
		copies[String(slot["before"])] = true
		# s2_same_duel의 S2도 같은 판 사본이다(결정 2821).
		if bool(slot.get("s2_same_duel", false)):
			copies[String(slot["step_base"])] = true
		# s2_end_split의 둘째 S2도 같은 판 사본이다(결정 2827).
		if slot.has("s2_end_split"):
			copies[String(slot["s2_end_split"]["path"])] = true
		# 막 사본 · 늦은 사본도 같은 판 사본이다(결정 2942 · 2943).
		if slot.has("act_copy"):
			copies[String(slot["act_copy"])] = true
		if slot.has("late_copy"):
			copies[String(slot["late_copy"])] = true
		# 3막 사본: same_duel이 참인 copy와 alt는 같은 판 사본이다(결정 3263 · 3268). throw_match_s3은 제 열쇠로 센다.
		if slot.has("act3_copy") and bool(slot.get("act3_same_duel", false)):
			copies[String(slot["act3_copy"])] = true
		if slot.has("act3_alt"):
			copies[String(slot["act3_alt"])] = true
		if slot.has("act3_end_split") and bool(slot.get("act3_same_duel", false)):
			copies[String(slot["act3_end_split"]["path"])] = true
	var out: Array[Commission] = []
	for c in all:
		if not copies.has(c.resource_path):
			out.append(c)
	return out


## 조합의 열쇠(결정 1331): 조건 스크립트 파일 이름들 | 부위 | 상대 파일 이름.
func _w2_key(c: Commission) -> String:
	var kinds := ""
	var part := "—"
	for cond in c.conditions:
		var script: Script = cond.get_script()
		kinds += script.resource_path.get_file() + "+"
		if cond is TargetPartCondition:
			part = str(int((cond as TargetPartCondition).target_part))
		elif cond is ProvokeCondition and (cond as ProvokeCondition).finish_part >= 0:
			# 끌어내기의 끝 부위도 조합을 가른다 — T404 _combo_key와 같은 뜻(R09g 5193)
			part = str(int((cond as ProvokeCondition).finish_part))
		# 차례 판은 첫 단계의 부위로 가른다 — T404 _combo_key와 같은 뜻(111 2922).
		elif cond is SequenceCondition and not (cond as SequenceCondition).steps.is_empty():
			part = "s%d" % int((cond as SequenceCondition).steps[0].part)
	var who := "—"
	if c.opponent != null:
		who = c.opponent.resource_path.get_file()
	var key := "%s|%s|%s" % [kinds, part, who]
	# 덧조건이 다른 판은 다른 조합이다 — T404 _combo_key와 같은 뜻(R09f 5176). 넷째 조각이라 T198 ③의 조각 0 · 2는 그대로.
	var mod_names: Array[String] = []
	for mod in c.modifiers:
		if mod != null:
			var mscript: Script = mod.get_script()
			var suffix := ""
			if mod is ForbidCondition:
				suffix = ":%d" % int((mod as ForbidCondition).kind)
			elif mod is TimedCondition:
				suffix = ":%d" % int((mod as TimedCondition).kind)
			mod_names.append(mscript.resource_path.get_file() + suffix)
	if mod_names.is_empty():
		return key
	mod_names.sort()
	return key + "|" + ",".join(mod_names)


## 1막 끝 사본 셋은 한 단위 — 결정 2657.
func _w2_rep(file: String) -> String:
	for row: Dictionary in Tables.ACT_END_TALES:
		var tales: Dictionary = row["tales"]
		var names: Array = []
		for key: String in tales:
			names.append("%s.tres" % str(tales[key]))
		if names.has(file):
			names.sort()
			return String(names[0])
	for knot_row: Dictionary in Tables.KNOT_END_TALES:
		var knot_tales: Dictionary = knot_row["tales"]
		var knot_names: Array = []
		for knot_key: String in knot_tales:
			knot_names.append("%s.tres" % str(knot_tales[knot_key]))
		if knot_names.has(file):
			knot_names.sort()
			return String(knot_names[0])
	return file


## 같은 열쇠를 나눠 쓰기로 표에 적힌 쌍(결정 2041).
func _w2_paired(a: Commission, b: Commission) -> bool:
	var ra: String = _w2_rep(a.resource_path.get_file())
	var rb: String = _w2_rep(b.resource_path.get_file())
	if ra == rb:
		return true
	var files: Array = [ra, rb]
	files.sort()
	for row: Array in Tables.PAIRED:
		if row[0] == files:
			return true
	return false


## ① 의뢰 28 이상, 새 의뢰 10 이상. ② 새 의뢰마다 조합이 다른 모든 의뢰와 다르다.
func _w2_commissions(errs: Array[String], all: Array[Commission], fresh: Array[Commission]) -> void:
	_expect(errs, all.size() >= 28 and fresh.size() >= 10, "[T198 ①] 의뢰 %d · 새 의뢰 %d (기대 28 · 10 이상)" % [all.size(), fresh.size()])
	for c in fresh:
		var key := _w2_key(c)
		for other in all:
			if other != c and _w2_key(other) == key and not _w2_paired(c, other):
				errs.append("[T198 ②] %s와 %s의 조합이 같다(%s)" % [_stem(c), _stem(other), key])


## 연계 판(076~): chains/ 아래이거나 끝 표시(chain. · knot.)를 남긴다. ③ · ⑪의 묶음 안 기준에서 뺀다(결정 2085).
func _chain_board(c: Commission) -> bool:
	if c.resource_path.begins_with("res://data/commissions/chains/"):
		return true
	for f in c.sets_flags:
		if f.begins_with("chain.") or f.begins_with("knot."):
			return true
	return false


## ③ 속편 4 이상:같은 의뢰인의 1주차 의뢰 모두와 조건 타입이나 상대가 다르다. 센 수를 돌려준다.
func _w2_sequels(errs: Array[String], old_list: Array[Commission], fresh: Array[Commission]) -> int:
	var found := 0
	for c in fresh:
		if _chain_board(c):
			continue
		var same: Array[Commission] = []
		for o in old_list:
			if o.client_name == c.client_name:
				same.append(o)
		if same.is_empty():
			continue
		found += 1
		var key := _w2_key(c)
		for o in same:
			var other := _w2_key(o)
			var same_kinds: bool = other.get_slice("|", 0) == key.get_slice("|", 0)
			var same_who: bool = other.get_slice("|", 2) == key.get_slice("|", 2)
			_expect(errs, not (same_kinds and same_who), "[T198 ③] 속편 %s가 %s와 조건 타입도 상대도 같다" % [_stem(c), _stem(o)])
	_expect(errs, found >= 4, "[T198 ③] 속편 %d (기대 4 이상)" % found)
	return found


## ④ 세라피나(opponent_04)가 상대인 새 의뢰. ⑤ 고른 편의 손님.
func _w2_links(errs: Array[String], fresh: Array[Commission]) -> void:
	var serafina := 0
	var sided := 0
	for c in fresh:
		if c.opponent != null and c.opponent.resource_path.get_file() == "opponent_04.tres":
			serafina += 1
		if c.requires_flags.has("sided_hatter") or c.requires_flags.has("sided_baker"):
			sided += 1
	_expect(errs, serafina >= 1, "[T198 ④] 세라피나가 상대인 새 의뢰 %d (기대 1 이상)" % serafina)
	_expect(errs, sided >= 1, "[T198 ⑤] 고른 편의 손님 %d (기대 1 이상)" % sided)


## ⑥ 코르넬리아(opponent_08): 상대인 새 의뢰 1 이상, 의뢰인인 새 의뢰 1 이상, 합 2 이상.
func _w2_cornelia(errs: Array[String], fresh: Array[Commission], opponents: Array[OpponentData]) -> void:
	var her: OpponentData = null
	for opp in opponents:
		if opp.resource_path.get_file() == "opponent_08.tres":
			her = opp
	if her == null:
		errs.append("[T198 ⑥] opponent_08을 읽지 못했다")
		return
	var versus := 0
	var client := 0
	for c in fresh:
		if c.opponent != null and c.opponent.resource_path == her.resource_path:
			versus += 1
		if c.client_name.ends_with(her.display_name):
			client += 1
	_expect(errs, versus >= 1 and client >= 1 and versus + client >= 2, "[T198 ⑥] 코르넬리아 상대 %d · 의뢰인 %d (기대 각 1 이상, 합 2 이상)" % [versus, client])


## ⑦ 사람 상대(aim_table 빔) 8 이상, 일곱 검술 밖의 style_name 1 이상. ⑧ aim_table을 쓰는 상대의 검술은 비지 않고 사람과 다르다. 사람 수를 돌려준다.
func _w2_opponents(errs: Array[String], opponents: Array[OpponentData]) -> int:
	var humans := 0
	var beasts := 0
	var human_styles := {}
	var fresh_styles := 0
	for opp in opponents:
		if opp.aim_table.is_empty():
			humans += 1
			human_styles[opp.style_name] = true
			if not WEEK1_STYLES.has(opp.style_name):
				fresh_styles += 1
	_expect(errs, humans >= 8 and fresh_styles >= 1, "[T198 ⑦] 사람 상대 %d · 새 검술 %d (기대 8 · 1 이상)" % [humans, fresh_styles])
	for opp in opponents:
		if opp.aim_table.is_empty():
			continue
		beasts += 1
		_expect(errs, not opp.style_name.is_empty() and not human_styles.has(opp.style_name), "[T198 ⑧] %s의 style_name '%s'이 비었거나 사람과 겹친다" % [opp.resource_path.get_file(), opp.style_name])
	_expect(errs, beasts >= 1, "[T198 ⑧] aim_table을 쓰는 상대 %d (기대 1 이상)" % beasts)
	return humans


## ⑨ 의뢰인 이름 15 이상 · 1주차 밖의 이름 2 이상 · 그림 빠짐 0 · 서로 다른 그림 15 이상. [이름 수, 그림 수]를 돌려준다.
func _w2_clients(errs: Array[String], all: Array[Commission], old_list: Array[Commission], fresh: Array[Commission]) -> Array[int]:
	var names := {}
	var old_names := {}
	var portraits := {}
	var missing := 0
	for c in all:
		names[c.client_name] = true
		if c.client_portrait == null:
			# 그림 빠짐 목록(`NO_PORTRAIT` — 새 의뢰인이 그림 없이 들어오면 거기에)은 빠짐으로 세지 않는다
			if not CounterArt.NO_PORTRAIT.has(c.resource_path.get_file()):
				missing += 1
		else:
			portraits[c.client_portrait.resource_path] = true
	for c in old_list:
		old_names[c.client_name] = true
	var new_names := {}
	for c in fresh:
		if not old_names.has(c.client_name):
			new_names[c.client_name] = true
	_expect(errs, names.size() >= 15, "[T198 ⑨] 의뢰인 이름 %d (기대 15 이상)" % names.size())
	_expect(errs, new_names.size() >= 2, "[T198 ⑨] 1주차 밖의 의뢰인 %d (기대 2 이상)" % new_names.size())
	_expect(errs, missing == 0, "[T198 ⑨] 그림이 빈 의뢰 %d (기대 0)" % missing)
	_expect(errs, portraits.size() >= 15, "[T198 ⑨] 서로 다른 의뢰인 그림 %d (기대 15 이상)" % portraits.size())
	var out: Array[int] = []
	out.append(names.size())
	out.append(portraits.size())
	return out


## ⑩ 8~14번째 하루마다 앞의 모든 하루에 없던 의뢰(목록 그대로, partner 안 셈)가 있고 FIRST_SEEN의 의뢰가 그 안에 든다. 이야기 22 이상. 이야기 수를 돌려준다.
func _w2_schedule(errs: Array[String]) -> int:
	var schedule := load(SCHEDULE_PATH) as DaySchedule
	if schedule == null:
		errs.append("[T198 ⑩] 일정을 읽지 못했다")
		return 0
	_expect(errs, schedule.days.size() >= 14, "[T198 ⑩] 하루 %d (기대 14 이상)" % schedule.days.size())
	var seen := {}
	for i in range(schedule.days.size()):
		var day := schedule.days[i]
		var today: Array[String] = []
		if day != null:
			for c in day.commissions:
				if c != null:
					today.append(_stem(c))
		if i >= 7 and i < 14:
			var firsts: Array[String] = []
			for stem in today:
				if not seen.has(stem):
					firsts.append(stem)
			_expect(errs, not firsts.is_empty(), "[T198 ⑩] %d일차에 처음 서는 의뢰가 없다" % (i + 1))
			var want: Array = FIRST_SEEN.get(i + 1, [])
			for stem: String in want:
				_expect(errs, firsts.has(stem), "[T198 ⑩] %d일차에 처음 서야 할 '%s'가 없다" % [i + 1, stem])
		for stem in today:
			seen[stem] = true
	_expect(errs, schedule.tales.size() >= 22, "[T198 ⑩] 이야기 %d (기대 22 이상)" % schedule.tales.size())
	return schedule.tales.size()


## ⑪ 1주차 의뢰에 없던 새 플래그 2 이하(상한). 센 수를 돌려준다.
func _w2_flags(errs: Array[String], old_list: Array[Commission], fresh: Array[Commission]) -> int:
	var known := {}
	for c in old_list:
		for f in c.sets_flags:
			known[f] = true
	var added := {}
	for c in fresh:
		for f in c.sets_flags:
			# 새 얼굴의 문 표시(NEW_FACES gate)는 knot.처럼 연계 표시의 몫이라 세지 않는다(결정 2807)
			var face_gate := false
			for face: Dictionary in Tables.NEW_FACES.values():
				if String(face["gate"]) == String(f):
					face_gate = true
			if not known.has(f) and not face_gate and not f.begins_with("chain.") and not f.begins_with("knot."):
				added[f] = true
	_expect(errs, added.size() <= 2, "[T198 ⑪] 새 플래그 %d (기대 2 이하: %s)" % [added.size(), str(added.keys())])
	return added.size()
