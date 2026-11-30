extends RefCounted
## 빌린 손의 도우미(계획 069 결정 1743 · 1748 · 1757). 게임 코드가 아니라 테스트 쪽 정적 함수다.
## 빌림에는 방향이 있다: 빌린 손 상대는 BORROWERS 상수가 이름 붙이고, 주인은 그 밖의 상대 가운데서 찾는다(데이터에 새 칸 0).
## 길 표(route_rows · ratios · HAND_FLOOR)는 아래쪽이다(C2).

const OPPONENT_DIR := "res://data/opponents/"
## 빌린 손 상대. 둘째가 생기면 한 줄을 더한다 — 잊으면 T253 ⑤가 이름 겹침으로 실패해 말없이 지나가지 않는다.
const BORROWERS: Array[String] = ["res://data/opponents/opponent_10.tres"]


## 폴더의 상대 파일(opponent_NN.tres)의 경로, 이름 차례. 그림 데이터와 효과 사본은 이름이 달라 들지 않는다.
static func opponent_paths() -> Array[String]:
	var out: Array[String] = []
	var files := Array(DirAccess.get_files_at(OPPONENT_DIR))
	files.sort()
	for file: String in files:
		var clean := file.trim_suffix(".remap")
		if clean.begins_with("opponent_") and clean.ends_with(".tres"):
			out.append(OPPONENT_DIR + clean)
	return out


## 한 상대의 모든 단(1단과 tiers)의 공격 뿌리.
static func tier_attacks(opp: OpponentData) -> Array[AttackData]:
	var out: Array[AttackData] = []
	for atk in opp.attacks:
		out.append(atk)
	for tier in opp.tiers:
		for atk in tier.attacks:
			out.append(atk)
	return out


## 고유 공격의 이름(겹침 없이, 처음 만난 차례).
static func signature_names(opp: OpponentData) -> Array[String]:
	var out: Array[String] = []
	for atk in tier_attacks(opp):
		if atk.signature and not out.has(atk.attack_name):
			out.append(atk.attack_name)
	return out


## BORROWERS 밖의 상대 가운데 그 이름의 고유 공격을 어느 단에든 가진 상대의 경로.
static func owner_paths(attack_name: String) -> Array[String]:
	var out: Array[String] = []
	for path in opponent_paths():
		if BORROWERS.has(path):
			continue
		var opp := load(path) as OpponentData
		if opp == null:
			continue
		for atk in tier_attacks(opp):
			if atk.signature and atk.attack_name == attack_name:
				out.append(path)
				break
	return out


## 고유 공격 이름 -> 주인 상대의 경로. opp가 BORROWERS에 있을 때만 찾는다(시험 사본은 assume_borrower로 부른다).
## 이름 하나에 주인이 없거나 둘 이상이면 그 이름은 빠진다(T253이 실패로 본다).
static func owners(opp: OpponentData, assume_borrower := false) -> Dictionary:
	var out := {}
	if opp == null or not (assume_borrower or BORROWERS.has(opp.resource_path)):
		return out
	for attack_name in signature_names(opp):
		var found := owner_paths(attack_name)
		if found.size() == 1:
			out[attack_name] = found[0]
	return out


# ================================================================ 길 표(결정 1748)

## 손에 닿음의 바닥(초). R04의 DisarmCondition.min_margin 기본값과 같아야 한다(T254 ②가 견준다).
const HAND_FLOOR := 0.5


## 가방의 장 수(opponent_brain._refill_bag의 꼴): 가중치 0 이하는 0장, 아니면 반올림(적어도 1) x attack_bag_sets.
static func cards_of(atk: AttackData, bag_sets: int) -> int:
	if atk.weight <= 0.0:
		return 0
	return maxi(roundi(atk.weight), 1) * bag_sets


## 뿌리와 변주(길은 고르게 뽑힌다).
static func routes_of(atk: AttackData) -> Array[AttackData]:
	var out: Array[AttackData] = [atk]
	for variant in atk.variants:
		out.append(variant as AttackData)
	return out


## 한 길의 모든 타격(뿌리와 걸음).
static func strikes_of(route: AttackData) -> Array[AttackData]:
	var out: Array[AttackData] = [route]
	for step in route.chain:
		out.append(step as AttackData)
	return out


## 한 단의 길 표: 그 단의 모든 공격의 모든 길 + 버릇 반응의 길(가방 밖이라 장 수 0). tier는 at_tier의 0부터 센 번호다.
## 정적 셈이다(뿌리의 회수 · 가방의 장 수. 다리 덤 · 확률 · 엉킴은 넣지 않는다 — 표는 바닥 쪽).
static func route_rows(opp: OpponentData, tier: int, weapon: WeaponData) -> Array[Dictionary]:
	var tiered := opp.at_tier(tier)
	var owner_map := owners(opp)
	var rows: Array[Dictionary] = []
	var cards_list: Array[int] = []
	var total := 0
	for atk in tiered.attacks:
		var cards := cards_of(atk, tiered.attack_bag_sets)
		cards_list.append(cards)
		total += cards
	for i in tiered.attacks.size():
		var root: AttackData = tiered.attacks[i]
		var owner_text := "base"
		if root.signature:
			owner_text = String(owner_map.get(root.attack_name, "?")).get_file().get_basename()
		var routes := routes_of(root)
		for k in routes.size():
			var share := 0.0
			if total > 0:
				share = float(cards_list[i]) / float(total) / float(routes.size())
			rows.append(_route_row(tiered, weapon, tier, k, routes[k], owner_text, cards_list[i], share, i))
	for h in tiered.habits.size():
		var response := tiered.habits[h].response as AttackData
		if response == null:
			continue
		var habit_routes := routes_of(response)
		for k in habit_routes.size():
			rows.append(_route_row(tiered, weapon, tier, k, habit_routes[k], "habit", 0, 0.0, -1 - h))
	return rows


static func _route_row(opp: OpponentData, weapon: WeaponData, tier: int, k: int, route: AttackData, owner_text: String, cards: int, share: float, atk_i: int) -> Dictionary:
	var strikes := strikes_of(route)
	var end: AttackData = strikes[strikes.size() - 1]
	var marks: Array[String] = []
	var withdraw := false
	var dive := false
	var meet := false
	for strike in strikes:
		if strike.sweep and not marks.has("sweep"):
			marks.append("sweep")
		if strike.withdraw:
			withdraw = true
		if strike.dive:
			dive = true
		if strike.meet_after > 0.0:
			meet = true
		if strike.feint and not marks.has("feint"):
			marks.append("feint")
		if strike.mark_shape == &"beat" and not marks.has("beat"):
			marks.append("beat")
		if strike.shove and not marks.has("shove"):
			marks.append("shove")
	if withdraw:
		marks.append("withdraw")
	if dive:
		marks.append("dive")
	if meet:
		marks.append("meet")
	if not route.cover_columns.is_empty():
		var cols: Array[String] = []
		for column in route.cover_columns:
			cols.append(str(column))
		marks.append("cover[%s]" % ",".join(PackedStringArray(cols)))
	var kind := "slash"
	if route.sweep:
		kind = "sweep"
	elif dive:
		kind = "dive"
	elif meet:
		kind = "meet"
	elif route.is_big:
		kind = "big"
	elif end.direction == DuelTypes.Direction.CENTER:
		kind = "thrust"
	var heights: Array[String] = []
	for height in end.heights:
		heights.append(str(height))
	var height_text := "-"
	if not heights.is_empty():
		height_text = "/".join(PackedStringArray(heights))
	var cell := "%d:%s" % [int(end.direction), height_text]
	var mark_text := "-"
	if not marks.is_empty():
		mark_text = "+".join(PackedStringArray(marks))
	var has_parry := not route.sweep
	var distance := DuelTypes.Distance.ENGAGE
	if dive:
		distance = DuelTypes.Distance.CLOSE
	var windup := weapon.windup_for(opp.sword_side, DuelTypes.Height.HIGH, distance)
	var step_cost := 0.0
	if withdraw:
		step_cost = weapon.step_time
	var block_rec := route.recovery_time
	var parry_rec := block_rec + opp.parried_recovery_bonus
	var margin_block := block_rec - windup - step_cost
	var margin_parry := parry_rec - windup - step_cost
	var cover_sword := route.cover_columns.has(opp.sword_side)
	var floor_ok := HAND_FLOOR - DisarmCondition.MARGIN_EPS
	var reach := not cover_sword and (margin_block >= floor_ok or (has_parry and margin_parry >= floor_ok))
	var outcome := &"disarm"
	if not has_parry or meet or parry_rec <= 0.0:
		outcome = &"none"
	elif cover_sword:
		outcome = &"miss"
	elif margin_parry < floor_ok:
		outcome = &"short"
	var best := margin_block
	if has_parry:
		best = maxf(margin_block, margin_parry)
	return {
		"tier": tier + 1, "name": route.attack_name, "route": k, "owner": owner_text, "kind": kind, "cell": cell,
		"mark": mark_text, "has_parry": has_parry,
		"block_rec": block_rec, "parry_rec": parry_rec, "margin_block": margin_block, "margin_parry": margin_parry,
		"cover_sword": cover_sword, "reach": reach, "outcome": outcome, "cards": cards, "share": share,
		"thin": best >= 0.0 and best < floor_ok, "atk_i": atk_i,
	}


## 단의 비율: hand(손에 닿음의 몫) · chance(기회 disarm의 몫) · thin(바닥 밑의 몫) · cards(장 합) · routes(가방의 길 수).
static func ratios(rows: Array[Dictionary]) -> Dictionary:
	var out := {"hand": 0.0, "chance": 0.0, "thin": 0.0, "cards": 0, "routes": 0}
	var seen := {}
	for row in rows:
		if int(row["atk_i"]) < 0:
			continue
		var share := float(row["share"])
		if bool(row["reach"]):
			out["hand"] = float(out["hand"]) + share
		if row["outcome"] == &"disarm":
			out["chance"] = float(out["chance"]) + share
		if bool(row["thin"]):
			out["thin"] = float(out["thin"]) + share
		if int(row["cards"]) > 0:
			out["routes"] = int(out["routes"]) + 1
		if not seen.has(row["atk_i"]):
			seen[row["atk_i"]] = true
			out["cards"] = int(out["cards"]) + int(row["cards"])
	return out


## 표의 한 줄(route,… — ASCII 열쇠). 패리 없는 길의 받아넘김 열은 "-".
static func route_line(row: Dictionary) -> String:
	var has_parry := bool(row["has_parry"])
	var parry_rec_text := "-"
	var margin_parry_text := "-"
	if has_parry:
		parry_rec_text = "%.2f" % float(row["parry_rec"])
		margin_parry_text = "%.2f" % float(row["margin_parry"])
	var covered := "-"
	if bool(row["cover_sword"]):
		covered = "sword_covered"
	var reached := "no_hand"
	if bool(row["reach"]):
		reached = "hand"
	return "route,%d,%s,%d,%s,%s,%s,%s,%s,%.2f,%s,%.2f,%s,%s,%s,%s,%d,%.3f" % [
		int(row["tier"]), row["name"], int(row["route"]), row["owner"], row["kind"], row["cell"], row["mark"],
		"parry" if has_parry else "-", float(row["block_rec"]), parry_rec_text, float(row["margin_block"]),
		margin_parry_text, covered, reached, row["outcome"], int(row["cards"]), float(row["share"]),
	]


static func ratio_line(tier: int, summary: Dictionary) -> String:
	return "ratio,%d,hand=%.3f,chance=%.3f,thin=%.3f,cards=%d,routes=%d" % [
		tier + 1, float(summary["hand"]), float(summary["chance"]), float(summary["thin"]), int(summary["cards"]), int(summary["routes"]),
	]
