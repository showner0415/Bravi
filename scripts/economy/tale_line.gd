class_name TaleLine
extends RefCounted
## 못 만난 이야기 손님을 다른 날의 줄에 다시 세우는 셈(계획 R03b). 순수 함수만 두고 상태가 없다 — DayState가 얇게 부른다(결정 1252).
## 표시는 저장되는 flags의 글이다: tale_later.<id>.<다시 올 날>[.<돌려보낸 횟수>](더 찾아오는 이야기를 돌려보냄) · tale_missed.<id>(첫날에 못 함)
## · tale_closed.<id>(돌려보내 닫힘 — 다시 서지 않는다, 결정 1280 · 1281).

const LATER_PREFIX := "tale_later."
const MISSED_PREFIX := "tale_missed."
const CLOSED_PREFIX := "tale_closed."
## 마감이 없는 이야기를 차례에서 뒤로 보내는 값.
const NO_DEADLINE_RANK := 1 << 30
## on_close의 ⓑ가 보지 않을 앞 플래그의 이름(이야기 아닌 의뢰도 남기는 것 — 결정 2223). 지금 데이터에는 없다.
const UNWATCHED_FLAGS := []


## 의뢰의 같음: 경로가 있으면 경로로, 없으면 객체로 견준다(결정 1252).
static func same(a: Commission, b: Commission) -> bool:
	if a == null or b == null:
		return false
	if a == b:
		return true
	return a.resource_path != "" and a.resource_path == b.resource_path


## 이 이야기를 끝내면 플래그가 남는가(의뢰나 짝의 sets_flags).
static func leaves_end(tale: TaleData) -> bool:
	if tale == null or tale.commission == null:
		return false
	if not tale.commission.sets_flags.is_empty():
		return true
	var partner := tale.commission.partner
	return partner != null and not partner.sets_flags.is_empty()


## 이 이야기가 처음 서는 날(계획 065 결정 1585). 장 밖이면 from_day, 장의 이야기면 장의 첫날(열쇠) 또는 장의 첫날 + chapter_wait_days(곁).
## 장 표시가 아직 없으면 0 — 서지 않는다.
static func first_day(tale: TaleData, flags: PackedStringArray) -> int:
	if tale == null:
		return 0
	if tale.chapter == &"":
		return tale.from_day
	var first := StoryLine.chapter_first_day(flags, tale.chapter)
	return 0 if first <= 0 else first + maxi(tale.chapter_wait_days, 0)


## 이 날 이후로 설 수 있는가: 장 밖은 from_day 이후, 장의 이야기는 장 표시가 있고 첫날 이후.
static func _stands_from(tale: TaleData, flags: PackedStringArray, day: int) -> bool:
	var first := first_day(tale, flags)
	if tale.chapter != &"" and first <= 0:
		return false
	return day >= first


static func is_closed(flags: PackedStringArray, id: StringName) -> bool:
	return flags.has(CLOSED_PREFIX + String(id))


## tale_later.<id>.<날>[.<횟수>]의 날(꼬리의 첫 마디). 표시가 없으면 0. 다른 이야기의 표시는 읽지 않는다(id가 앞머리만 같아도).
static func back_day(flags: PackedStringArray, id: StringName) -> int:
	var found := 0
	for flag in flags:
		var parts := _later_tail(flag, id)
		if not parts.is_empty() and parts[0].is_valid_int():
			found = maxi(found, parts[0].to_int())
	return found


## 지금까지 돌려보낸 횟수: 표시 없음 0 · 꼬리 없음 1 · 꼬리 k면 k(결정 1287). 숫자가 아닌 꼬리는 1로 읽는다.
static func declines(flags: PackedStringArray, id: StringName) -> int:
	var found := 0
	for flag in flags:
		var parts := _later_tail(flag, id)
		if parts.is_empty():
			continue
		var k := 1
		if parts.size() > 1 and parts[1].is_valid_int():
			k = maxi(parts[1].to_int(), 1)
		found = maxi(found, k)
	return found


## n일차 아침에 아직 안 한 이야기인가(2.2). 닫힌 이야기는 아니다(결정 1281).
static func is_unfinished(tale: TaleData, flags: PackedStringArray, day: int) -> bool:
	if tale == null or tale.commission == null:
		return false
	if is_closed(flags, tale.id):
		return false
	if not _stands_from(tale, flags, day) or (tale.until_day > 0 and day > tale.until_day):
		return false
	if not tale.commission.allowed_by(flags):
		return false
	if leaves_end(tale):
		return _missing_end_flag(tale.commission, flags) or _missing_end_flag(tale.commission.partner, flags)
	return day == first_day(tale, flags) or flags.has(MISSED_PREFIX + String(tale.id)) or _has_later_mark(flags, tale.id)


## 지금 돌려보낸 뒤에도 더 찾아올 횟수(decline_returns − 이미 돌려보낸 횟수). 마감 날(이후)이면 0.
## 마감 전의 마감 있는 이야기는 마감 날의 한 번이 늘 남아 1 이상이다(결정 1289 — 판 R3e-5의 답으로 고침: 마감 날에 한 번 더). 그래서 화면은 늘 "한 번 더"다.
static func returns_left(tale: TaleData, flags: PackedStringArray, day: int) -> int:
	if tale == null:
		return 0
	if tale.until_day > 0:
		return 0 if day >= tale.until_day else 1
	return maxi(tale.decline_returns - declines(flags, tale.id), 0)


## 돌려보냈을 때 다시 올 날. 닫히는 차례면 −1이다. 뜸은 이야기의 값, 0이면 wait(규칙의 값). 마감이 있으면 마감 날을 넘지 않고,
## 횟수가 다 찼어도 마감 전이면 마감 날로 적는다(마감 날에 돌려보내면 −1).
static func decline_back_day(tale: TaleData, flags: PackedStringArray, day: int, wait: int) -> int:
	if tale == null:
		return -1
	if tale.until_day > 0 and day >= tale.until_day:
		return -1
	if maxi(tale.decline_returns - declines(flags, tale.id), 0) <= 0:
		return tale.until_day if tale.until_day > 0 else -1
	var back := day + maxi(tale.decline_wait_days if tale.decline_wait_days > 0 else wait, 1)
	if tale.until_day > 0:
		back = mini(back, tale.until_day)
	return back


## 목록의 의뢰가 이야기이면 그 이야기. 짝 자리여도 목록의 의뢰로 찾는다.
static func find(tales: Array, commission: Commission) -> TaleData:
	for entry in tales:
		var tale := entry as TaleData
		if tale != null and same(tale.commission, commission):
			return tale
	return null


## 돌려보낸 뒤의 flags. 아직 안 한 이야기가 아니면 그대로다(되풀이 손님은 표시가 없다). 받은 flags는 고치지 않는다.
## 더 찾아올 차례면 tale_later를 새 날(2번째부터 .<횟수>)로 바꾸고, 아니면 later · missed를 지우고 tale_closed를 적는다(결정 1281).
static func on_decline(flags: PackedStringArray, tale: TaleData, day: int, wait: int) -> PackedStringArray:
	if not is_unfinished(tale, flags, day):
		return flags.duplicate()
	var out := _without_prefix(flags, LATER_PREFIX + String(tale.id) + ".")
	var back := decline_back_day(tale, flags, day, wait)
	if back > 0:
		var nth := declines(flags, tale.id) + 1
		if nth >= 2:
			out.append("%s%s.%d.%d" % [LATER_PREFIX, String(tale.id), back, nth])
		else:
			out.append("%s%s.%d" % [LATER_PREFIX, String(tale.id), back])
		return out
	var missed := MISSED_PREFIX + String(tale.id)
	var kept := PackedStringArray()
	for flag in out:
		if flag != missed:
			kept.append(flag)
	kept.append(CLOSED_PREFIX + String(tale.id))
	return kept


## 맡아 정산한 뒤의 flags: 이 이야기의 두 표시를 지운다.
static func on_settle(flags: PackedStringArray, tale: TaleData) -> PackedStringArray:
	var out := _without_prefix(flags, LATER_PREFIX + String(tale.id) + ".")
	var missed := MISSED_PREFIX + String(tale.id)
	var kept := PackedStringArray()
	for flag in out:
		if flag != missed:
			kept.append(flag)
	return kept


## 폐점에 들어설 때의 flags: 첫날에 정산하지 않은 끝 없는 이야기에 못 했다는 표시를 적는다(결정 1224). 영영 못 서는 이야기(_never_stands)는 적지 않고 옛 표시도 지운다(결정 2223).
## settled_ids는 오늘 맡아 정산한 이야기의 id다.
static func on_close(flags: PackedStringArray, tales: Array, settled_ids: Array, day: int) -> PackedStringArray:
	var out := flags.duplicate()
	var t := _table(flags)
	var seen: Dictionary = t["set"]
	var stale := {}
	for entry in tales:
		var tale := entry as TaleData
		if tale == null or tale.commission == null or leaves_end(tale):
			continue
		var mark := MISSED_PREFIX + String(tale.id)
		if _never_stands(tale, tales, t, day):
			if seen.has(mark):
				stale[mark] = true
				seen.erase(mark)
			continue
		if _t_first_day(tale, t) != day:
			continue
		if settled_ids.has(String(tale.id)) or _t_has_later(t, tale.id) or seen.has(CLOSED_PREFIX + String(tale.id)):
			continue
		if not seen.has(mark):
			out.append(mark)
			seen[mark] = true
	if stale.is_empty():
		return out
	var kept := PackedStringArray()
	for flag in out:
		if not stale.has(flag):
			kept.append(flag)
	return kept


## day(폐점하는 오늘)까지 처음 선 이야기 가운데 내일 아침에도 아직 안 한 것의 수. 다시 올 날을 기다리는 것도 센다.
static func waiting(tales: Array, flags: PackedStringArray, day: int) -> int:
	var count := 0
	var t := _table(flags)
	for entry in tales:
		var tale := entry as TaleData
		if tale != null and _t_stands_from(tale, t, day) and _t_unfinished(tale, t, day + 1):
			count += 1
	return count


## 바탕의 목록에서 닫힌 이야기와 다시 올 날을 기다리는 이야기(back_day > day)를 뺀다(결정 1282 · 1288).
## 이미 한 이야기(되풀이 손님)는 남는다. 거른 것이 없으면 받은 base 그 객체다.
static func base_for(base: DayData, tales: Array, flags: PackedStringArray, day: int) -> DayData:
	if base == null or tales.is_empty():
		return base
	return _base_for_t(base, tales, _table(flags), day)


static func _base_for_t(base: DayData, tales: Array, t: Dictionary, day: int) -> DayData:
	var kept: Array[Commission] = []
	var dropped := false
	var seen: Dictionary = t["set"]
	for entry in base.commissions:
		var tale := find(tales, entry)
		if tale != null and (seen.has(CLOSED_PREFIX + String(tale.id)) or _t_back_day(t, tale.id) > day):
			dropped = true
			continue
		kept.append(entry)
	if not dropped:
		return base
	var built := DayData.new()
	built.commissions = kept
	built.base_guests = base.base_guests
	return built


## 그날의 줄(2.3). 돌려주는 것: {"data": DayData, "returned": PackedStringArray(끼운 이야기의 id), "chapter": PackedStringArray(머리에 선 장의 열쇠 id)}.
## 거른 것도 끼운 것도 없으면 data는 받은 base 그 객체다. base는 이미 플래그로 거른 바탕이다. duels는 하루의 결투 수.
## 장의 열쇠의 첫날이면 그날은 다시 온 이야기의 몫이 0이고(마감 날은 그대로) 열쇠가 줄의 머리에 선다(계획 065 결정 1586).
static func build(base: DayData, tales: Array, flags: PackedStringArray, day: int, duels: int, per_day: int) -> Dictionary:
	var out := {"data": base, "returned": PackedStringArray(), "chapter": PackedStringArray()}
	if base == null or per_day <= 0 or tales.is_empty() or duels < 1:
		return out
	var t := _table(flags)
	var filtered := _base_for_t(base, tales, t, day)
	out["data"] = filtered
	var line: Array[Commission] = []
	line.append_array(filtered.commissions)
	var returned := PackedStringArray()
	var key := _chapter_key(tales, t, day)
	var share := 0 if key != null else per_day
	var taken := 0
	for tale in _candidates(tales, line, t, day, duels):
		var deadline := _is_deadline_day(tale, day)
		if not deadline and taken >= share:
			continue
		if _place(line, tale, tales, t, day, duels, deadline):
			returned.append(String(tale.id))
			if not deadline:
				taken += 1
	if key != null:
		_put_key_head(line, key, tales, day)
		returned = _still_in(returned, tales, line)
		out["chapter"] = PackedStringArray([String(key.id)])
	if returned.is_empty() and key == null:
		return out
	var built := DayData.new()
	built.commissions = line
	built.base_guests = filtered.base_guests
	out["data"] = built
	out["returned"] = returned
	return out


# ---------------------------------------------------------------- 안쪽

## 이 이야기의 tale_later 표시의 꼬리를 점으로 쪼갠 것. 다른 표시(앞머리만 같은 id 포함)면 빈 배열.
static func _later_tail(flag: String, id: StringName) -> PackedStringArray:
	var prefix := LATER_PREFIX + String(id) + "."
	if not flag.begins_with(prefix):
		return PackedStringArray()
	return flag.substr(prefix.length()).split(".")


static func _has_later_mark(flags: PackedStringArray, id: StringName) -> bool:
	return back_day(flags, id) > 0 or _has_prefix(flags, LATER_PREFIX + String(id) + ".")


static func _has_prefix(flags: PackedStringArray, prefix: String) -> bool:
	for flag in flags:
		if flag.begins_with(prefix):
			return true
	return false


static func _without_prefix(flags: PackedStringArray, prefix: String) -> PackedStringArray:
	var kept := PackedStringArray()
	for flag in flags:
		if not flag.begins_with(prefix):
			kept.append(flag)
	return kept


static func _missing_end_flag(commission: Commission, flags: PackedStringArray) -> bool:
	if commission == null:
		return false
	for flag in commission.sets_flags:
		if flag != "" and not flags.has(flag):
			return true
	return false


static func _excluded_by(commission: Commission, flags: PackedStringArray) -> bool:
	for flag in commission.excluded_flags:
		if flags.has(flag):
			return true
	return false


## 한 번 훑는 표(결정 2222): "set" 글자 집합 · "later" id별 [다시 올 날의 최대, 돌려보낸 횟수의 최대] · "chap" 장의 첫날 캐시(한 부름 안에서만) · "flags".
## id 뽑기는 이야기 id에 점이 없다는 데 기댄다(T505). 꼬리 셈은 back_day · declines와 같다.
static func _table(flags: PackedStringArray) -> Dictionary:
	var seen := {}
	var later := {}
	for flag in flags:
		seen[flag] = true
		if not flag.begins_with(LATER_PREFIX):
			continue
		var rest := flag.substr(LATER_PREFIX.length())
		var cut := rest.find(".")
		if cut <= 0:
			continue
		var id := rest.substr(0, cut)
		var parts := rest.substr(cut + 1).split(".")
		var row: Array = later[id] if later.has(id) else [0, 0]
		if parts[0].is_valid_int():
			row[0] = maxi(row[0], parts[0].to_int())
		var k := 1
		if parts.size() > 1 and parts[1].is_valid_int():
			k = maxi(parts[1].to_int(), 1)
		row[1] = maxi(row[1], k)
		later[id] = row
	return {"set": seen, "later": later, "chap": {}, "flags": flags}


static func _t_back_day(t: Dictionary, id: StringName) -> int:
	var later: Dictionary = t["later"]
	return int(later[String(id)][0]) if later.has(String(id)) else 0


static func _t_declines(t: Dictionary, id: StringName) -> int:
	var later: Dictionary = t["later"]
	return int(later[String(id)][1]) if later.has(String(id)) else 0


static func _t_has_later(t: Dictionary, id: StringName) -> bool:
	var later: Dictionary = t["later"]
	return later.has(String(id))


static func _t_first_day(tale: TaleData, t: Dictionary) -> int:
	if tale == null:
		return 0
	if tale.chapter == &"":
		return tale.from_day
	var cache: Dictionary = t["chap"]
	if not cache.has(tale.chapter):
		cache[tale.chapter] = StoryLine.chapter_first_day(t["flags"], tale.chapter)
	var first: int = cache[tale.chapter]
	return 0 if first <= 0 else first + maxi(tale.chapter_wait_days, 0)


static func _t_stands_from(tale: TaleData, t: Dictionary, day: int) -> bool:
	var first := _t_first_day(tale, t)
	if tale.chapter != &"" and first <= 0:
		return false
	return day >= first


static func _t_allowed_by(commission: Commission, t: Dictionary) -> bool:
	var seen: Dictionary = t["set"]
	for flag in commission.requires_flags:
		if not seen.has(flag):
			return false
	for flag in commission.excluded_flags:
		if seen.has(flag):
			return false
	return true


static func _t_missing_end(commission: Commission, t: Dictionary) -> bool:
	if commission == null:
		return false
	var seen: Dictionary = t["set"]
	for flag in commission.sets_flags:
		if flag != "" and not seen.has(flag):
			return true
	return false


static func _t_excluded_by(commission: Commission, t: Dictionary) -> bool:
	var seen: Dictionary = t["set"]
	for flag in commission.excluded_flags:
		if seen.has(flag):
			return true
	return false


## 영영 못 서는 이야기(결정 2223): ⓐ 막는 표시가 이미 있다 ⓑ 아직 없는 앞 플래그 f를 남기는 이야기가 tales에 있고 모두 끝났다.
## f를 남기는 이야기가 tales에 없으면(장 · 연계 · 되풀이가 남김) 거짓이다. UNWATCHED_FLAGS의 f는 ⓑ가 보지 않는다.
## 남길 이야기가 저도 영영 못 서면 끝난 것으로 친다(사슬 — washer_hand ← washer_ledger ← 토마소). depth는 돌림을 막는다.
static func _never_stands(tale: TaleData, tales: Array, t: Dictionary, day: int, depth := 0) -> bool:
	if _t_excluded_by(tale.commission, t):
		return true
	var seen: Dictionary = t["set"]
	for flag in tale.commission.requires_flags:
		if flag == "" or seen.has(flag) or UNWATCHED_FLAGS.has(flag):
			continue
		var makers := 0
		var all_over := true
		for entry in tales:
			var other := entry as TaleData
			if other == null or not _makes_flag(other, flag):
				continue
			makers += 1
			if not _t_over(other, t, day) and (depth >= 4 or not _never_stands(other, tales, t, day, depth + 1)):
				all_over = false
				break
		if makers > 0 and all_over:
			return true
	return false


## 이야기의 의뢰나 짝이 이 플래그를 남기는가(sets_flags · success_flags · perfect_flags — DayState가 남기는 세 길).
static func _makes_flag(tale: TaleData, flag: String) -> bool:
	if tale.commission == null:
		return false
	var commissions: Array[Commission] = [tale.commission, tale.commission.partner]
	for commission in commissions:
		if commission != null and (commission.sets_flags.has(flag) or commission.success_flags.has(flag) or commission.perfect_flags.has(flag)):
			return true
	return false


## 이야기가 끝났는가: 닫힘 · 제 excluded_flags에 걸림 · 마감 날에 이르렀음.
static func _t_over(tale: TaleData, t: Dictionary, day: int) -> bool:
	var seen: Dictionary = t["set"]
	if seen.has(CLOSED_PREFIX + String(tale.id)) or (tale.commission != null and _t_excluded_by(tale.commission, t)):
		return true
	return tale.until_day > 0 and day >= tale.until_day


static func _t_unfinished(tale: TaleData, t: Dictionary, day: int) -> bool:
	if tale == null or tale.commission == null:
		return false
	var seen: Dictionary = t["set"]
	if seen.has(CLOSED_PREFIX + String(tale.id)):
		return false
	if not _t_stands_from(tale, t, day) or (tale.until_day > 0 and day > tale.until_day):
		return false
	if not _t_allowed_by(tale.commission, t):
		return false
	if leaves_end(tale):
		return _t_missing_end(tale.commission, t) or _t_missing_end(tale.commission.partner, t)
	return day == _t_first_day(tale, t) or seen.has(MISSED_PREFIX + String(tale.id)) or _t_has_later(t, tale.id)


static func _is_deadline_day(tale: TaleData, day: int) -> bool:
	return tale.until_day > 0 and tale.until_day == day


## 오늘이 첫날인 장의 열쇠(아직 안 한 것). 없으면 null.
static func _chapter_key(tales: Array, t: Dictionary, day: int) -> TaleData:
	for entry in tales:
		var tale := entry as TaleData
		if tale == null or tale.chapter == &"" or tale.chapter_wait_days > 0 or tale.commission == null:
			continue
		if _t_first_day(tale, t) == day and _t_unfinished(tale, t, day):
			return tale
	return null


## 열쇠를 줄의 머리에 넣는다(결정 1586의 2 · 3): 같은 의뢰인의 다른 자리는 줄에서 빠지고, 머리가 오늘 마감인 이야기면 열쇠는 둘째다.
static func _put_key_head(line: Array[Commission], key: TaleData, tales: Array, day: int) -> void:
	var cand := key.commission
	var work: Array[Commission] = []
	for entry in line:
		if entry == null or same(entry, cand) or _shares_client(cand, entry):
			continue
		work.append(entry)
	var at := 0
	if not work.is_empty():
		var head := find(tales, work[0])
		if head != null and _is_deadline_day(head, day):
			at = 1
	work.insert(at, cand)
	line.assign(work)


## 끼운 이야기 가운데 줄에 아직 남은 것의 id(열쇠 때문에 같은 의뢰인이 빠졌을 수 있다).
static func _still_in(returned: PackedStringArray, tales: Array, line: Array[Commission]) -> PackedStringArray:
	var kept := PackedStringArray()
	for id in returned:
		for entry in tales:
			var tale := entry as TaleData
			if tale != null and String(tale.id) == id and _index_of(line, tale.commission) >= 0:
				kept.append(id)
				break
	return kept


## 후보를 차례대로(2.3의 2 · 3): 처음 선 날이 지났고, 바탕의 앞 duels자리 안에 없고, 다시 올 날을 기다리는 중이 아닌 아직 안 한 이야기.
static func _candidates(tales: Array, line: Array[Commission], t: Dictionary, day: int, duels: int) -> Array[TaleData]:
	var ranked: Array = []
	for i in tales.size():
		var tale := tales[i] as TaleData
		if tale == null:
			continue
		var first := _t_first_day(tale, t)
		var side := tale.chapter != &"" and tale.chapter_wait_days >= 1
		# 곁 이야기는 첫날부터(1586의 5), 그 밖은 첫날 다음 날부터 다시 온다.
		if (tale.chapter != &"" and first <= 0) or (day < first if side else day <= first) or not _t_unfinished(tale, t, day):
			continue
		var at := _index_of(line, tale.commission)
		if at >= 0 and at < duels:
			continue
		var back := _t_back_day(t, tale.id)
		if back > day:
			continue
		var closing := tale.until_day > 0
		var bucket := 2
		if _is_deadline_day(tale, day):
			bucket = 0
		elif side and day == first:
			bucket = 1
		ranked.append([bucket, tale.until_day if closing else NO_DEADLINE_RANK,
			1 if back > 0 else 0, first, i, tale])
	ranked.sort_custom(TaleLine._rank_less)
	var ordered: Array[TaleData] = []
	for entry in ranked:
		ordered.append(entry[5])
	return ordered


static func _rank_less(a: Array, b: Array) -> bool:
	for k in 5:
		if a[k] != b[k]:
			return a[k] < b[k]
	return false


static func _index_of(line: Array[Commission], commission: Commission) -> int:
	for i in line.size():
		if same(line[i], commission):
			return i
	return -1


## 지키는 자리: 줄에 선 아직 안 한 이야기(2.3의 1).
static func _is_keeper(entry: Commission, tales: Array, t: Dictionary, day: int) -> bool:
	if entry == null:
		return false
	var tale := find(tales, entry)
	return tale != null and _t_unfinished(tale, t, day)


static func _shares_client(a: Commission, b: Commission) -> bool:
	var names: Array[String] = [a.client_name]
	if a.partner != null:
		names.append(a.partner.client_name)
	if names.has(b.client_name):
		return true
	return b.partner != null and names.has(b.partner.client_name)


## 이야기 하나를 줄에 끼운다(2.3의 5). 못 끼우면 줄을 건드리지 않고 거짓이다.
static func _place(line: Array[Commission], tale: TaleData, tales: Array, t: Dictionary, day: int,
		duels: int, deadline: bool) -> bool:
	var cand := tale.commission
	var own := _index_of(line, cand)
	if own >= 0 and own < duels:
		return false
	# 같은 의뢰인: 지키는 자리나 첫째 자리면 이쪽이 기다리고, 그 밖의 되풀이 손님은 빠진다(결정 1228).
	var same_client: Array[int] = []
	for i in line.size():
		var entry := line[i]
		if i == own or entry == null or not _shares_client(cand, entry):
			continue
		if i == 0 or _is_keeper(entry, tales, t, day):
			return false
		same_client.append(i)
	var work: Array[Commission] = []
	work.append_array(line)
	if own >= 0:
		work.remove_at(own)
		for k in same_client.size():
			if same_client[k] > own:
				same_client[k] -= 1
	var slot := -1
	var front := false
	if work.size() > 1:
		if deadline:
			if _is_keeper(work[1], tales, t, day):
				front = true
			else:
				slot = 1
		else:
			for s in range(1, mini(duels, work.size())):
				if not _is_keeper(work[s], tales, t, day):
					slot = s
					break
			if slot < 0:
				return false
	var dropped_slot := slot >= 0 and same_client.has(slot)
	var displaced: Commission = work[slot] if slot >= 0 else null
	if slot >= 0:
		work[slot] = cand
	same_client.sort()
	same_client.reverse()
	for i in same_client:
		if i != slot:
			work.remove_at(i)
			if i < slot:
				slot -= 1
	if front:
		work.insert(0, cand)
	elif slot < 0:
		work.append(cand)
	elif not dropped_slot:
		work.insert(mini(duels, work.size()), displaced)
	line.assign(work)
	return true
