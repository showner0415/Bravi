class_name TaleLine
extends RefCounted
## 못 만난 이야기 손님을 다른 날의 줄에 다시 세우는 셈(계획 R03b). 순수 함수만 두고 상태가 없다 — DayState가 얇게 부른다(결정 1252).
## 표시는 저장되는 flags의 글이다: tale_later.<id>.<다시 올 날>(돌려보냄) · tale_missed.<id>(첫날에 못 함). 닫는 표시는 없다(결정 1230).

const LATER_PREFIX := "tale_later."
const MISSED_PREFIX := "tale_missed."
## 마감이 없는 이야기를 차례에서 뒤로 보내는 값.
const NO_DEADLINE_RANK := 1 << 30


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


## tale_later.<id>.<날>의 날. 표시가 없으면 0. 다른 이야기의 표시는 읽지 않는다(id가 앞머리만 같아도).
static func back_day(flags: PackedStringArray, id: StringName) -> int:
	var prefix := LATER_PREFIX + String(id) + "."
	var found := 0
	for flag in flags:
		if flag.begins_with(prefix):
			var tail := flag.substr(prefix.length())
			if tail.is_valid_int():
				found = maxi(found, tail.to_int())
	return found


## n일차 아침에 아직 안 한 이야기인가(2.2).
static func is_unfinished(tale: TaleData, flags: PackedStringArray, day: int) -> bool:
	if tale == null or tale.commission == null:
		return false
	if day < tale.from_day or (tale.until_day > 0 and day > tale.until_day):
		return false
	if not tale.commission.allowed_by(flags):
		return false
	if leaves_end(tale):
		return _missing_end_flag(tale.commission, flags) or _missing_end_flag(tale.commission.partner, flags)
	return day == tale.from_day or flags.has(MISSED_PREFIX + String(tale.id)) or _has_later_mark(flags, tale.id)


## 돌려보냈을 때 다시 올 날. 마감 날이면(또는 마감을 지났으면) −1이다 — 표시 없이 끝난다(결정 1229). 마감이 있으면 마감 날을 넘지 않는다.
static func decline_back_day(tale: TaleData, day: int, wait: int) -> int:
	if tale.until_day > 0 and day >= tale.until_day:
		return -1
	var back := day + maxi(wait, 1)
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
static func on_decline(flags: PackedStringArray, tale: TaleData, day: int, wait: int) -> PackedStringArray:
	if not is_unfinished(tale, flags, day):
		return flags.duplicate()
	var out := _without_prefix(flags, LATER_PREFIX + String(tale.id) + ".")
	var back := decline_back_day(tale, day, wait)
	if back > 0:
		out.append("%s%s.%d" % [LATER_PREFIX, String(tale.id), back])
	return out


## 맡아 정산한 뒤의 flags: 이 이야기의 두 표시를 지운다.
static func on_settle(flags: PackedStringArray, tale: TaleData) -> PackedStringArray:
	var out := _without_prefix(flags, LATER_PREFIX + String(tale.id) + ".")
	var missed := MISSED_PREFIX + String(tale.id)
	var kept := PackedStringArray()
	for flag in out:
		if flag != missed:
			kept.append(flag)
	return kept


## 폐점에 들어설 때의 flags: 첫날에 정산하지 않은 끝 없는 이야기 전부에 못 했다는 표시를 적는다(결정 1224).
## settled_ids는 오늘 맡아 정산한 이야기의 id다. 이미 돌려보냈거나 영영 설 수 없는 갈래(excluded_flags)면 적지 않는다.
static func on_close(flags: PackedStringArray, tales: Array, settled_ids: Array, day: int) -> PackedStringArray:
	var out := flags.duplicate()
	for entry in tales:
		var tale := entry as TaleData
		if tale == null or tale.commission == null or tale.from_day != day or leaves_end(tale):
			continue
		if settled_ids.has(String(tale.id)) or _has_later_mark(out, tale.id):
			continue
		if _excluded_by(tale.commission, out):
			continue
		var mark := MISSED_PREFIX + String(tale.id)
		if not out.has(mark):
			out.append(mark)
	return out


## day(폐점하는 오늘)까지 처음 선 이야기 가운데 내일 아침에도 아직 안 한 것의 수. 다시 올 날을 기다리는 것도 센다.
static func waiting(tales: Array, flags: PackedStringArray, day: int) -> int:
	var count := 0
	for entry in tales:
		var tale := entry as TaleData
		if tale != null and tale.from_day <= day and is_unfinished(tale, flags, day + 1):
			count += 1
	return count


## 그날의 줄(2.3). 돌려주는 것: {"data": DayData, "returned": PackedStringArray(끼운 이야기의 id)}.
## 끼운 것이 없으면 data는 받은 base 그 객체다. base는 이미 플래그로 거른 바탕이다. duels는 하루의 결투 수.
static func build(base: DayData, tales: Array, flags: PackedStringArray, day: int, duels: int, per_day: int) -> Dictionary:
	var out := {"data": base, "returned": PackedStringArray()}
	if base == null or per_day <= 0 or tales.is_empty() or duels < 1:
		return out
	var line: Array[Commission] = []
	line.append_array(base.commissions)
	var returned := PackedStringArray()
	var taken := 0
	for tale in _candidates(tales, line, flags, day, duels):
		var deadline := _is_deadline_day(tale, day)
		if not deadline and taken >= per_day:
			continue
		if _place(line, tale, tales, flags, day, duels, deadline):
			returned.append(String(tale.id))
			if not deadline:
				taken += 1
	if returned.is_empty():
		return out
	var built := DayData.new()
	built.commissions = line
	built.base_guests = base.base_guests
	out["data"] = built
	out["returned"] = returned
	return out


# ---------------------------------------------------------------- 안쪽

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


static func _is_deadline_day(tale: TaleData, day: int) -> bool:
	return tale.until_day > 0 and tale.until_day == day


## 후보를 차례대로(2.3의 2 · 3): 처음 선 날이 지났고, 바탕의 앞 duels자리 안에 없고, 다시 올 날을 기다리는 중이 아닌 아직 안 한 이야기.
static func _candidates(tales: Array, line: Array[Commission], flags: PackedStringArray, day: int, duels: int) -> Array[TaleData]:
	var ranked: Array = []
	for i in tales.size():
		var tale := tales[i] as TaleData
		if tale == null or day <= tale.from_day or not is_unfinished(tale, flags, day):
			continue
		var at := _index_of(line, tale.commission)
		if at >= 0 and at < duels:
			continue
		var back := back_day(flags, tale.id)
		if back > day:
			continue
		var closing := tale.until_day > 0
		ranked.append([0 if _is_deadline_day(tale, day) else 1, tale.until_day if closing else NO_DEADLINE_RANK,
			1 if back > 0 else 0, tale.from_day, i, tale])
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
static func _is_keeper(entry: Commission, tales: Array, flags: PackedStringArray, day: int) -> bool:
	if entry == null:
		return false
	var tale := find(tales, entry)
	return tale != null and is_unfinished(tale, flags, day)


static func _shares_client(a: Commission, b: Commission) -> bool:
	var names: Array[String] = [a.client_name]
	if a.partner != null:
		names.append(a.partner.client_name)
	if names.has(b.client_name):
		return true
	return b.partner != null and names.has(b.partner.client_name)


## 이야기 하나를 줄에 끼운다(2.3의 5). 못 끼우면 줄을 건드리지 않고 거짓이다.
static func _place(line: Array[Commission], tale: TaleData, tales: Array, flags: PackedStringArray, day: int,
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
		if i == 0 or _is_keeper(entry, tales, flags, day):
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
			if _is_keeper(work[1], tales, flags, day):
				front = true
			else:
				slot = 1
		else:
			for s in range(1, mini(duels, work.size())):
				if not _is_keeper(work[s], tales, flags, day):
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
