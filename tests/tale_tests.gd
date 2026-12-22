extends RefCounted
## T305~T309: 다시 오는 이야기 손님(계획 R03b, 결정 1220~1257) · 돌려보낸 이야기는 닫힌다(계획 R03e, 결정 1280~1295).
## 못 만난 이야기는 다른 날 줄에 다시 서고, 돌려보낸 이야기는 기본으로 닫혀 어느 줄에도 서지 않는다(decline_returns가 있는 이야기만 더 찾아온다).
## 손으로 만든 줄 · 일정은 값을 직접 적는다(데이터를 바꿔도 셈이 흔들리지 않게). 실제 일정을 도는 테스트는 날 수와 이야기 수를 박지 않는다.
## 객체의 같음은 순수 함수의 "받은 바탕 그대로"에서만 본다: DayState를 거친 줄은 for_flags가 거르면 새 객체라 이름 배열로 견준다.
## T309(화면)는 붙인 뒤 글과 자리만 읽는다 — 동기 테스트라 줄바꿈 글은 놓이기 전이니 너비는 글꼴로 잰다.

const Session := preload("res://scripts/game_session.gd")
const Old14 := preload("res://tests/old14.gd")
const Ui := preload("res://scripts/day_ui.gd")
const Counter := preload("res://scripts/commission/counter.gd")
const Closing := preload("res://scripts/economy/closing.gd")

const COMMISSION_DIR := "res://data/commissions"
const ENDED_FLAGS := ["baker_helped", "hatter_rematch", "dunned_master", "washer_done"]
## 결정 1222의 열하나와 그 첫날(2.1의 표). 059가 이야기를 더해도 이 열하나는 그대로다.
const TALE_HOME := {
	"first_blood_poor": 2, "close_baker": 3, "spar": 4, "court_beehive": 5, "rival_milliner": 5, "pair_hatter": 6,
	"dun_master": 6, "washer_ledger": 6, "after_hatter": 7, "after_baker": 7, "noble_baker": 7,
}
## 걷기의 길.
const MODE_ONTIME := 0
const MODE_HURT_6_7 := 1
const MODE_HURT_ALL := 2
const MODE_DECLINE_ONCE := 3
const MODE_DECLINE_ALWAYS := 4
const MODE_LABELS := ["ontime", "hurt67", "hurtall", "declineonce", "declinealways"]
## 손으로 만든 일정의 날 수(이야기의 제날이 다시 돌아오지 않을 만큼 길다).
const WORLD_DAYS := 30
## 말풍선 머리 줄의 글 칸 너비: 말풍선 830 − 좌우 여백 22 둘.
const LEDGER_TEXT_WIDTH := 786.0
const SCREEN := Rect2(0, 0, 1280, 720)

var _tree: SceneTree
var _old14: DaySchedule


## 점수를 고정해 돌려주는 테스트용 조건.
class FixedScore extends CommissionCondition:
	func evaluate(_record: DuelRecord) -> int:
		return 50


func list(tree: SceneTree) -> Array:
	_tree = tree
	return [
		{"id": "T305", "name": "이야기의 칸과 데이터: 규칙의 값 · 열하나의 첫날이 앞 셋 안 · 마감의 규칙 · 플래그 수 · 아직 안 한 이야기의 갈래표 · 표시", "fn": t305_cells},
		{"id": "T306", "name": "줄 짓기(순수 함수): 둘째 · 셋째 자리, 서지 않음, 하루 하나, 차례, 기다리는 이야기, 같은 의뢰인, 짝, 마감 날, 상한 0", "fn": t306_line},
		{"id": "T307", "name": "하루의 셈: 돌려보내면 이레 뒤 · 닫히지 않음 · 첫날의 표시 · 다친 날 · 값 0 · 저장 · 짝 자리 · 마감 날의 밀림", "fn": t307_day},
		{"id": "T308", "name": "실제 일정 걷기: 제때는 지금의 줄 · 6일차 부상 · 날마다 부상 · 한 번씩 · 만날 때마다 돌려보냄 · 불변식 · 본보기", "fn": t308_walk},
		{"id": "T309", "name": "화면: 머리의 꼬리표 셋과 없음 · TaleNote의 글과 자리 · 폐점의 ReturnLine · 꺼진 값 · R03의 글 그대로", "fn": t309_screens},
		{"id": "T505", "name": "한 번 훑는 표(결정 2222): 이야기 id에 점이 없음 · 흩은 flags에서 표 길의 답이 공개 함수의 답과 같음", "fn": t505_table},
		{"id": "T506", "name": "헛표시(결정 2223): 앞 이야기가 닫히면 속편에 tale_missed 없음 · 열려 있으면 적힘 · 닫히면 지움 · success_flags도 같음 · 데이터는 앞 플래그를 이야기만 남김", "fn": t506_never_stands},
	]


func cleanup() -> void:
	_tree = null
	_old14 = null


# ================================================================ 도우미

func _ok(errs: Array[String]) -> String:
	return "OK" if errs.is_empty() else " / ".join(errs)


func _expect(errs: Array[String], cond: bool, msg: String) -> void:
	if not cond:
		errs.append(msg)


func _record(reason: int) -> DuelRecord:
	var rec := DuelRecord.new()
	rec.ended = true
	rec.end_reason = reason
	rec.elapsed = 40.0
	return rec


func _lost() -> DuelRecord:
	return _record(DuelTypes.EndReason.PLAYER_DEFEATED)


func _calm() -> DuelRecord:
	return _record(DuelTypes.EndReason.TIME_UP)


## 손으로 만든 의뢰. 끝 플래그(sets) · 거름(requires · excluded)을 받는다.
func _fixed(client: String, sets: Array = [], requires: Array = [], excluded: Array = []) -> Commission:
	var condition := FixedScore.new()
	var conditions: Array[CommissionCondition] = [condition]
	var commission := Commission.new()
	commission.client_name = client
	commission.dialogue = "테스트용 사연"
	commission.conditions = conditions
	commission.base_reward = 10
	commission.tip_max = 5
	commission.sets_flags = PackedStringArray(sets)
	commission.requires_flags = PackedStringArray(requires)
	commission.excluded_flags = PackedStringArray(excluded)
	return commission


func _tale(id: String, commission: Commission, from_day := 2, until_day := 0, returns := 0, wait := 0) -> TaleData:
	var tale := TaleData.new()
	tale.id = StringName(id)
	tale.commission = commission
	tale.from_day = from_day
	tale.until_day = until_day
	tale.decline_returns = returns
	tale.decline_wait_days = wait
	return tale


func _data_of(items: Array, base_guests := 0) -> DayData:
	var typed: Array[Commission] = []
	for item in items:
		typed.append(item as Commission)
	var data := DayData.new()
	data.commissions = typed
	data.base_guests = base_guests
	return data


func _regs(count: int) -> Array:
	var out: Array = []
	for i in count:
		out.append(_fixed("R%d" % (i + 1)))
	return out


func _names(data: DayData) -> PackedStringArray:
	var out := PackedStringArray()
	for commission in data.commissions:
		out.append(commission.client_name)
	return out


func _stems(data: DayData) -> PackedStringArray:
	var out := PackedStringArray()
	for commission in data.commissions:
		out.append(commission.resource_path.get_file().get_basename())
	return out


func _build(base: DayData, tales: Array, flags: Array, day: int, per_day := 1, duels := 3) -> Dictionary:
	return TaleLine.build(base, tales, PackedStringArray(flags), day, duels, per_day)


func _expect_names(errs: Array[String], tag: String, out: Dictionary, want: Array) -> void:
	var got := _names(out["data"] as DayData)
	_expect(errs, got == PackedStringArray(want), "%s 줄 %s (기대 %s)" % [tag, str(got), str(want)])


func _expect_returned(errs: Array[String], tag: String, out: Dictionary, want: Array) -> void:
	var got: PackedStringArray = out["returned"]
	_expect(errs, got == PackedStringArray(want), "%s 끼운 이야기 %s (기대 %s)" % [tag, str(got), str(want)])


func _expect_same_base(errs: Array[String], tag: String, out: Dictionary, base: DayData) -> void:
	_expect(errs, out["data"] == base, "%s 받은 바탕 그 객체가 아님" % tag)
	_expect(errs, (out["returned"] as PackedStringArray).is_empty(), "%s 끼운 이야기가 있다 %s" % [tag, str(out["returned"])])


func _flags_with_prefix(flags: PackedStringArray, prefix: String) -> int:
	var count := 0
	for flag in flags:
		if flag.begins_with(prefix):
			count += 1
	return count


func _no_tale_flags(flags: PackedStringArray) -> bool:
	return _flags_with_prefix(flags, "tale_") == 0


## 플래그의 갈래: 맡은 편 · 토마소 · 대련의 조합과 그 위에 끝난 플래그를 더한 것(week_tests와 같은 꼴). 두 편이 함께 서는 갈래는 없다.
func _flag_sets() -> Array:
	var base: Array = [[], ["tomaso_helped"], ["sparred_master"], ["sided_hatter"], ["sided_baker"],
		["tomaso_helped", "sparred_master", "sided_hatter"], ["tomaso_helped", "sparred_master", "sided_baker"]]
	var all: Array = []
	for flags: Array in base:
		all.append(flags)
		all.append(flags + ENDED_FLAGS)
	for flag: String in ENDED_FLAGS:
		all.append(base[5] + [flag])
		all.append(base[6] + [flag])
	return all


# ================================================================ T305

func t305_cells() -> String:
	var errs: Array[String] = []
	_check_rule_cells(errs)
	_check_real_tales(errs)
	_check_flag_budget(errs)
	_check_is_unfinished(errs)
	_check_back_day_and_decline(errs)
	return _ok(errs)


func t505_table() -> String:
	var errs: Array[String] = []
	var schedule := load(Session.SCHEDULE_PATH) as DaySchedule
	var tales: Array = schedule.tales
	for entry in tales:
		var tale := entry as TaleData
		_expect(errs, tale != null and not String(tale.id).contains("."), "[T505] 이야기 id에 점이 있음 — 표의 id 뽑기가 어긋남")
	var id0 := String((tales[0] as TaleData).id)
	var id1 := String((tales[1] as TaleData).id)
	var sets: Array = [
		[],
		["tale_later.%s.9" % id0],
		["tale_later.%s.9" % id0, "tale_later.%s.14.2" % id0],
		["tale_later.%s.x" % id0, "tale_later.%s.9.y" % id1],
		["tale_later.%sx.5" % id0, "tale_later.%s_z.7.3" % id1, "tale_later.%s" % id0, "tale_later.%s." % id1],
		["tale_closed.%s" % id0, "tale_missed.%s" % id1],
		["tale_missed.%s" % id0, "tale_later.%s.40.3" % id1, "tale_later.%s.-4.-2" % id0],
	]
	var chapters := {}
	for entry in tales:
		var tale := entry as TaleData
		if tale != null and tale.chapter != &"":
			chapters[String(tale.chapter)] = true
	var marks: Array = []
	for chapter_id in chapters:
		marks.append(StoryLine.open_flag(chapter_id, 5, ""))
	var with_marks: Array = []
	for one in sets:
		with_marks.append(one)
		with_marks.append(one + marks)
	for raw in with_marks:
		var flags := PackedStringArray(raw)
		var t := TaleLine._table(flags)
		for day in [1, 5, 12, 40, 200]:
			for entry in tales:
				var tale := entry as TaleData
				var tag := "[T505 %s 날%d %s]" % [tale.id, day, String(",").join(flags)]
				_expect(errs, TaleLine._t_back_day(t, tale.id) == TaleLine.back_day(flags, tale.id), tag + " back_day")
				_expect(errs, TaleLine._t_declines(t, tale.id) == TaleLine.declines(flags, tale.id), tag + " declines")
				_expect(errs, TaleLine._t_has_later(t, tale.id) == TaleLine._has_later_mark(flags, tale.id), tag + " has_later")
				_expect(errs, TaleLine._t_first_day(tale, t) == TaleLine.first_day(tale, flags), tag + " first_day")
				_expect(errs, TaleLine._t_unfinished(tale, t, day) == TaleLine.is_unfinished(tale, flags, day), tag + " is_unfinished")
		if errs.size() > 12:
			break
	return _ok(errs)


func t506_never_stands() -> String:
	var errs: Array[String] = []
	var mark := TaleLine.MISSED_PREFIX + "ts"
	var closed_p := TaleLine.CLOSED_PREFIX + "tp"
	var first := 5
	# 앞 이야기 P가 f를 남기고(sets 또는 success) 속편 S가 f를 requires하는 끝 없는 이야기다.
	for via_success in [false, true]:
		var kind := "success" if via_success else "sets"
		var p_commission := _fixed("앞이야기")
		if via_success:
			p_commission.success_flags = PackedStringArray(["f"])
		else:
			p_commission.sets_flags = PackedStringArray(["f"])
		var p_tale := _tale("tp", p_commission, 2)
		var s_tale := _tale("ts", _fixed("속편", [], ["f"]), first)
		var tales: Array = [p_tale, s_tale]
		# ① P가 닫힌 가게의 첫날 폐점 → 표시 없음 (⑥: success_flags도 같다)
		var closed := TaleLine.on_close(PackedStringArray([closed_p]), tales, [], first)
		_expect(errs, not closed.has(mark), "[T506 ①%s] P가 닫혔는데 S의 tale_missed가 적힘 %s" % [kind, str(closed)])
		# ② P가 열린 가게 → 적힌다. P를 정산해 f가 생기면 d+2일 줄에 S가 다시 선다.
		var open_flags := TaleLine.on_close(PackedStringArray(), tales, [], first)
		_expect(errs, open_flags.has(mark), "[T506 ②%s] P가 열려 있는데 S의 tale_missed가 없음 %s" % [kind, str(open_flags)])
		var settled := open_flags.duplicate()
		settled.append("f")
		var built := _build(_data_of(_regs(3)), tales, Array(settled), first + 2)
		_expect(errs, (built["returned"] as PackedStringArray).has("ts"), "[T506 ②%s] f가 생긴 뒤 d+2일 줄에 S가 다시 서지 않음 %s" % [kind, str(built["returned"])])
		# ③ ②의 가게가 P를 돌려보내 닫으면 그날 폐점이 S의 표시를 지운다(첫날이 지난 날이어도).
		var after_decline := open_flags.duplicate()
		after_decline.append(closed_p)
		var cleared := TaleLine.on_close(after_decline, tales, [], first + 2)
		_expect(errs, not cleared.has(mark) and cleared.has(closed_p), "[T506 ③%s] P를 닫은 날 폐점이 S의 표시를 못 지움(또는 다른 표시를 지움) %s" % [kind, str(cleared)])
		# ④ f를 남기는 이야기가 목록에 없으면 지금처럼 적힌다.
		var alone := TaleLine.on_close(PackedStringArray([closed_p]), [s_tale], [], first)
		_expect(errs, alone.has(mark), "[T506 ④%s] 앞 이야기가 목록에 없는데 표시가 안 적힘 %s" % [kind, str(alone)])
	# ⑤ excluded_flags에 걸리면 적히지 않는다.
	var excluded := _tale("ts", _fixed("속편", [], [], ["x"]), first)
	var blocked := TaleLine.on_close(PackedStringArray(["x"]), [excluded], [], first)
	_expect(errs, not blocked.has(mark), "[T506 ⑤] excluded_flags에 걸렸는데 표시가 적힘 %s" % str(blocked))
	# (마) 실제 데이터: 끝 없는 이야기의 앞 플래그 가운데 이야기가 남기는 것은 이야기 아닌 의뢰가 sets_flags · success_flags 어느 쪽으로도 남기지 않는다.
	var schedule := load(Session.SCHEDULE_PATH) as DaySchedule
	var tale_paths := {}
	for entry in schedule.tales:
		var tale := entry as TaleData
		if tale == null or tale.commission == null:
			continue
		tale_paths[tale.commission.resource_path] = true
		if tale.commission.partner != null:
			tale_paths[tale.commission.partner.resource_path] = true
	var watched := {}
	for entry in schedule.tales:
		var tale := entry as TaleData
		if tale == null or tale.commission == null or TaleLine.leaves_end(tale):
			continue
		for flag in tale.commission.requires_flags:
			if flag == "" or TaleLine.UNWATCHED_FLAGS.has(flag):
				continue
			for other_entry in schedule.tales:
				var other := other_entry as TaleData
				if other != null and TaleLine._makes_flag(other, flag):
					watched[flag] = true
					break
	_expect(errs, not watched.is_empty(), "[T506 (마)] 앞 플래그를 이야기가 남기는 끝 없는 이야기가 하나도 없음 — 이 칸이 아무것도 안 봄")
	for path in _commission_files("res://data/commissions"):
		var commission := load(path) as Commission
		if commission == null or tale_paths.has(commission.resource_path):
			continue
		for flag in watched:
			_expect(errs, not commission.sets_flags.has(flag) and not commission.success_flags.has(flag),
				"[T506 (마)] 이야기 아닌 의뢰 %s가 이야기의 앞 플래그 %s를 남김 — 헛표시 거름(ⓑ)이 어긋남, UNWATCHED_FLAGS에 더하거나 데이터를 바꿀 것" % [path, flag])
	return _ok(errs)


func _commission_files(dir_path: String) -> Array[String]:
	var out: Array[String] = []
	for name in DirAccess.get_files_at(dir_path):
		if name.ends_with(".tres"):
			out.append(dir_path.path_join(name))
	for sub in DirAccess.get_directories_at(dir_path):
		out.append_array(_commission_files(dir_path.path_join(sub)))
	return out


func _check_rule_cells(errs: Array[String]) -> void:
	var fresh := EconomyRules.new()
	_expect(errs, fresh.tale_returns_per_day == 0, "[칸] 스크립트 기본 tale_returns_per_day %d (기대 0 — 꺼짐)" % fresh.tale_returns_per_day)
	_expect(errs, fresh.tale_decline_wait_days == 7, "[칸] 스크립트 기본 tale_decline_wait_days %d (기대 7)" % fresh.tale_decline_wait_days)
	var real := load(Session.ECONOMY_PATH) as EconomyRules
	_expect(errs, real.tale_returns_per_day >= 1, "[칸] .tres의 tale_returns_per_day %d (기대 1 이상 — 켜짐)" % real.tale_returns_per_day)
	_expect(errs, real.tale_decline_wait_days >= 1, "[칸] .tres의 tale_decline_wait_days %d (기대 1 이상)" % real.tale_decline_wait_days)
	_expect(errs, DaySchedule.new().tales.is_empty(), "[칸] DaySchedule.new().tales가 빈 배열이 아님")
	var blank := TaleData.new()
	_expect(errs, blank.decline_returns == 0 and blank.decline_wait_days == 0, "[칸] TaleData의 기본 decline_returns %d · decline_wait_days %d (기대 0 · 0 — 한 번에 닫힘)" % [blank.decline_returns, blank.decline_wait_days])


func _check_real_tales(errs: Array[String]) -> void:
	var schedule := load(Session.SCHEDULE_PATH) as DaySchedule
	var duels := (load(Session.ECONOMY_PATH) as EconomyRules).duels_per_day
	var id_rule := RegEx.create_from_string("^[a-z0-9_]+$")
	var seen_ids := {}
	for i in schedule.tales.size():
		var tale := schedule.tales[i]
		_expect(errs, tale != null, "[데이터] tales[%d]가 비어 있음" % i)
		if tale == null:
			continue
		var id := String(tale.id)
		_expect(errs, not seen_ids.has(id), "[데이터] id %s가 겹침" % id)
		seen_ids[id] = true
		_expect(errs, id_rule.search(id) != null and id.length() <= 40, "[데이터] id '%s'가 소문자 · 숫자 · 밑줄 40자 이하가 아님" % id)
		_expect(errs, tale.resource_path.get_file().get_basename() == id, "[데이터] %s의 파일 이름이 id와 다름 (%s)" % [id, tale.resource_path])
		_expect(errs, tale.commission != null and tale.commission.resource_path != "", "[데이터] %s의 의뢰가 로드되지 않음" % id)
		if tale.commission == null:
			continue
		# 장의 이야기는 첫날이 장 표시에서 오고 날 목록에 없다(065 결정 1585 · T239 ⑩) — 첫날 · 목록 자리 검사에서 뺀다.
		if tale.chapter != &"":
			continue
		_expect(errs, tale.from_day >= 2,"[데이터] %s의 from_day %d (기대 2 이상)" % [id, tale.from_day])
		_expect(errs, tale.decline_returns >= 0 and tale.decline_wait_days >= 0, "[데이터] %s의 decline_returns %d · decline_wait_days %d (기대 0 이상)" % [id, tale.decline_returns, tale.decline_wait_days])
		if id == "first_blood_poor":
			_expect(errs, tale.decline_returns == 1 and tale.decline_wait_days == 3, "[데이터] 토마소의 decline_returns %d · decline_wait_days %d (기대 1 · 3 — 결정 1290)" % [tale.decline_returns, tale.decline_wait_days])
		elif TALE_HOME.has(id):
			_expect(errs, tale.decline_returns == 0, "[데이터] %s의 decline_returns %d (기대 0 — 1주차에 더 찾아오는 이야기는 토마소 하나)" % [id, tale.decline_returns])
		for j in range(i + 1, schedule.tales.size()):
			var other := schedule.tales[j]
			_expect(errs, other == null or not TaleLine.same(tale.commission, other.commission), "[데이터] 한 의뢰 %s가 두 이야기에 있다" % id)
		if tale.until_day > 0:
			_expect(errs, tale.until_day >= tale.from_day + 2, "[데이터] %s의 until_day %d가 from_day + 2보다 이르다" % [id, tale.until_day])
			_expect(errs, tale.commission.requires_flags.is_empty(), "[데이터] 마감이 있는 %s에 requires_flags가 있다(고리에는 마감을 두지 않는다)" % id)
		# 첫날의 목록에 그 의뢰가 있고, 설 수 있는 모든 플래그 갈래에서 앞 D자리 안이다.
		for flag_value: Array in _flag_sets():
			var flags := PackedStringArray(flag_value)
			if not tale.commission.allowed_by(flags):
				continue
			var day_list := schedule.day_for(tale.from_day).for_flags(flags)
			var at := -1
			for k in day_list.commissions.size():
				if TaleLine.same(day_list.commissions[k], tale.commission):
					at = k
			_expect(errs, at >= 0 and at < duels, "[데이터] %s가 %d일차 · 플래그 %s의 목록에서 %d째 (기대 앞 %d자리 안)" % [id, tale.from_day, str(flags), at + 1, duels])
	# 2.1의 열하나: 이름과 첫날과 마감 없음.
	for id: String in TALE_HOME:
		var found: TaleData = null
		for tale in schedule.tales:
			if tale != null and String(tale.id) == id:
				found = tale
		_expect(errs, found != null, "[데이터] 이야기 %s가 없다" % id)
		if found != null:
			_expect(errs, found.from_day == int(TALE_HOME[id]) and found.until_day == 0, "[데이터] %s의 from_day %d · until_day %d (기대 %d · 0)" % [id, found.from_day, found.until_day, int(TALE_HOME[id])])


## 가능한 플래그의 수 = 의뢰의 sets_flags 합집합 + 물건의 unlock_flag + 이야기 수(tale_later) + 끝 없는 이야기 수(tale_missed). 상한 64.
func _check_flag_budget(errs: Array[String]) -> void:
	var schedule := load(Session.SCHEDULE_PATH) as DaySchedule
	var seen := {}
	for commission in CommissionLibrary.load_tree(COMMISSION_DIR):
		for flag in commission.sets_flags:
			seen[flag] = true
	var catalog := load(Session.CATALOG_PATH) as UpgradeCatalog
	for upgrade in catalog.upgrades:
		if upgrade != null and upgrade.unlock_flag != "":
			seen[upgrade.unlock_flag] = true
	var endless := 0
	var longest := 0
	for tale in schedule.tales:
		if tale == null:
			continue
		if not TaleLine.leaves_end(tale):
			endless += 1
		# 꼬리 둘(날 · 횟수)이 가장 긴 꼴이다. tale_closed.<id>는 later · missed를 갈음하는 표시라 수의 식은 그대로다(결정 1281).
		longest = maxi(longest, ("tale_later.%s.9999.99" % String(tale.id)).length())
	var total := seen.size() + schedule.tales.size() + endless
	_expect(errs, total <= DayState.FLAG_READ_LIMIT, "[플래그 수] 가능한 플래그 %d (의뢰 · 물건 %d + 이야기 %d + 끝 없는 이야기 %d) — 읽는 상한 초과" % [total, seen.size(), schedule.tales.size(), endless])
	_expect(errs, longest <= 64, "[플래그 수] 가장 긴 표시가 %d자 (기대 64 이하)" % longest)


func _unf(errs: Array[String], tag: String, tale: TaleData, flags: Array, day: int, want: bool) -> void:
	var got := TaleLine.is_unfinished(tale, PackedStringArray(flags), day)
	_expect(errs, got == want, "%s is_unfinished(날 %d · 플래그 %s) = %s (기대 %s)" % [tag, day, str(flags), got, want])


func _check_is_unfinished(errs: Array[String]) -> void:
	# 끝을 남기는 이야기.
	var ending := _tale("ending", _fixed("끝A", ["end_e"]), 3, 5)
	_unf(errs, "[갈래 첫날 전]", ending, [], 2, false)
	_unf(errs, "[갈래 마감 뒤]", ending, [], 6, false)
	_unf(errs, "[갈래 마감 날]", ending, [], 5, true)
	_unf(errs, "[갈래 끝 플래그 없음]", ending, [], 3, true)
	_unf(errs, "[갈래 끝 플래그 있음]", ending, ["end_e"], 4, false)
	var open_ended := _tale("open_ended", _fixed("끝B", ["end_b"]), 3, 0)
	_unf(errs, "[갈래 마감 없음]", open_ended, [], 99, true)
	# 앞 플래그가 없으면 설 수 없다.
	var chained := _tale("chained", _fixed("끝C", ["end_c"], ["pre"]), 3, 0)
	_unf(errs, "[갈래 requires 없음]", chained, [], 4, false)
	_unf(errs, "[갈래 requires 있음]", chained, ["pre"], 4, true)
	var barred := _tale("barred", _fixed("끝D", ["end_d"], [], ["gone"]), 3, 0)
	_unf(errs, "[갈래 excluded]", barred, ["gone"], 4, false)
	# 짝의 플래그로 참: 의뢰는 플래그를 남기지 않아도 짝이 남기면 끝을 남기는 이야기다.
	var partner_only := _fixed("짝A")
	partner_only.partner = _fixed("짝B", ["end_q"])
	var pair_tale := _tale("pair_only", partner_only, 3, 0)
	_expect(errs, TaleLine.leaves_end(pair_tale), "[갈래 짝] 짝만 플래그를 남겨도 끝을 남기는 이야기여야 함")
	_unf(errs, "[갈래 짝 플래그 없음]", pair_tale, [], 4, true)
	_unf(errs, "[갈래 짝 플래그 있음]", pair_tale, ["end_q"], 4, false)
	var both := _fixed("짝C", ["end_p"])
	both.partner = _fixed("짝D", ["end_q"])
	var both_tale := _tale("pair_both", both, 3, 0)
	_unf(errs, "[갈래 의뢰만 남김]", both_tale, ["end_p"], 4, true)
	_unf(errs, "[갈래 둘 다 남김]", both_tale, ["end_p", "end_q"], 4, false)
	# 끝을 남기지 않는 이야기.
	var endless := _tale("endless", _fixed("끝E"), 3, 0)
	_expect(errs, not TaleLine.leaves_end(endless), "[갈래 끝 없음] leaves_end가 참")
	_unf(errs, "[갈래 끝 없음 첫날]", endless, [], 3, true)
	_unf(errs, "[갈래 끝 없음 다음 날 표시 없음]", endless, [], 4, false)
	_unf(errs, "[갈래 끝 없음 tale_missed]", endless, ["tale_missed.endless"], 4, true)
	_unf(errs, "[갈래 끝 없음 tale_later 날이 지남]", endless, ["tale_later.endless.4"], 5, true)
	_unf(errs, "[갈래 끝 없음 tale_later 날이 오늘보다 뒤]", endless, ["tale_later.endless.9"], 4, true)
	_unf(errs, "[갈래 끝 없음 다른 이야기의 표시]", endless, ["tale_later.endless_x.9", "tale_missed.other"], 4, false)
	var endless_barred := _tale("endless_barred", _fixed("끝F", [], [], ["gone"]), 3, 0)
	_unf(errs, "[갈래 끝 없음 excluded 첫날]", endless_barred, ["gone"], 3, false)
	# 끝이 없고 requires가 있는 이야기: 앞 플래그가 있어야 선다.
	var endless_chain := _tale("endless_chain", _fixed("끝G", [], ["pre"]), 3, 0)
	_unf(errs, "[갈래 끝 없음 · 앞 플래그 없음 · 첫날]", endless_chain, [], 3, false)
	_unf(errs, "[갈래 끝 없음 · 표시 있고 앞 플래그 없음]", endless_chain, ["tale_missed.endless_chain"], 4, false)
	_unf(errs, "[갈래 끝 없음 · 표시 있고 앞 플래그 있음]", endless_chain, ["tale_missed.endless_chain", "pre"], 4, true)
	# 비어 있는 이야기는 거짓이다.
	_expect(errs, not TaleLine.is_unfinished(null, PackedStringArray(), 3) and not TaleLine.is_unfinished(TaleData.new(), PackedStringArray(), 3), "[갈래] 빈 이야기가 거짓이 아님")
	# 닫힌 이야기는 아직 안 한 이야기가 아니다(결정 1281): 끝을 남기는 이야기 · 끝 없는 이야기의 첫날 · tale_missed가 있어도. 앞머리만 같은 id의 닫힘은 읽지 않는다.
	_unf(errs, "[갈래 닫힘 · 끝을 남김]", ending, ["tale_closed.ending"], 3, false)
	_unf(errs, "[갈래 닫힘 · 끝 없음 첫날]", endless, ["tale_closed.endless"], 3, false)
	_unf(errs, "[갈래 닫힘 · 끝 없음 tale_missed도 있음]", endless, ["tale_closed.endless", "tale_missed.endless"], 4, false)
	_unf(errs, "[갈래 닫힘 · 앞머리만 같은 id]", endless, ["tale_closed.endless_x", "tale_missed.endless"], 4, true)
	_expect(errs, TaleLine.is_closed(PackedStringArray(["tale_closed.endless"]), &"endless") and not TaleLine.is_closed(PackedStringArray(["tale_closed.endless_x", "tale_later.endless.9"]), &"endless"), "[is_closed] 닫힘 표시를 정확히 읽지 못함")


func _check_back_day_and_decline(errs: Array[String]) -> void:
	_expect(errs, TaleLine.back_day(PackedStringArray(), &"tn") == 0, "[back_day] 표시 없음이 0이 아님")
	_expect(errs, TaleLine.back_day(PackedStringArray(["tale_later.tn.9"]), &"tn") == 9, "[back_day] 표시의 날이 9가 아님")
	_expect(errs, TaleLine.back_day(PackedStringArray(["tale_later.tnx.5"]), &"tn") == 0, "[back_day] id가 앞머리만 같은 다른 이야기의 표시를 읽음")
	_expect(errs, TaleLine.back_day(PackedStringArray(["tale_later.tn_x.5", "tale_missed.tn"]), &"tn") == 0, "[back_day] 밑줄로 이어지는 다른 id나 tale_missed를 읽음")
	_expect(errs, TaleLine.back_day(PackedStringArray(["tale_later.tn.x"]), &"tn") == 0, "[back_day] 숫자가 아닌 날을 읽음")
	# 꼬리: back_day는 첫 마디만, declines는 표시 없음 0 · 꼬리 없음 1 · 꼬리 k면 k(결정 1287).
	_expect(errs, TaleLine.back_day(PackedStringArray(["tale_later.tn.9.2"]), &"tn") == 9, "[back_day] 횟수가 붙은 표시의 날이 9가 아님")
	_expect(errs, TaleLine.declines(PackedStringArray(), &"tn") == 0 and TaleLine.declines(PackedStringArray(["tale_missed.tn", "tale_closed.tn"]), &"tn") == 0, "[declines] 표시가 없는데 0이 아님")
	_expect(errs, TaleLine.declines(PackedStringArray(["tale_later.tn.9"]), &"tn") == 1, "[declines] 꼬리 없는 표시가 1이 아님")
	_expect(errs, TaleLine.declines(PackedStringArray(["tale_later.tn.9.2"]), &"tn") == 2 and TaleLine.declines(PackedStringArray(["tale_later.tn.16.3"]), &"tn") == 3, "[declines] 꼬리 k가 k가 아님")
	_expect(errs, TaleLine.declines(PackedStringArray(["tale_later.tn.9.x"]), &"tn") == 1, "[declines] 숫자가 아닌 꼬리가 1이 아님")
	_expect(errs, TaleLine.declines(PackedStringArray(["tale_later.tnx.9.2"]), &"tn") == 0, "[declines] 앞머리만 같은 다른 id의 표시를 읽음")
	# decline_back_day(tale, flags, day, wait): 기본 이야기는 어느 날이든 −1, decline_returns가 남은 이야기만 오늘 + 뜸.
	var none := PackedStringArray()
	var plain := _tale("plain", _fixed("끝H"), 2, 0)
	_expect(errs, TaleLine.decline_back_day(plain, none, 2, 7) == -1 and TaleLine.decline_back_day(plain, none, 40, 1) == -1, "[다시 올 날] 기본 이야기의 돌려보냄이 −1이 아님")
	_expect(errs, TaleLine.returns_left(plain, none, 2) == 0, "[returns_left] 기본 이야기의 남은 횟수가 0이 아님")
	var once := _tale("once", _fixed("끝H1"), 2, 0, 1)
	_expect(errs, TaleLine.decline_back_day(once, none, 2, 7) == 9, "[다시 올 날] returns 1: 2 + 7이 9가 아님")
	_expect(errs, TaleLine.decline_back_day(once, none, 2, 1) == 3, "[다시 올 날] returns 1: 값 1이 다음 날이 아님")
	_expect(errs, TaleLine.decline_back_day(once, none, 2, 0) == 3 and TaleLine.decline_back_day(once, none, 2, -5) == 3, "[다시 올 날] returns 1: 값 0 · 음수가 1로 읽히지 않음")
	_expect(errs, TaleLine.decline_back_day(once, PackedStringArray(["tale_later.once.9"]), 9, 7) == -1, "[다시 올 날] returns 1: 이미 한 번 돌려보냈는데 −1이 아님")
	_expect(errs, TaleLine.returns_left(once, none, 2) == 1 and TaleLine.returns_left(once, PackedStringArray(["tale_later.once.9"]), 9) == 0, "[returns_left] returns 1의 남은 횟수가 1 → 0이 아님")
	# 이야기의 뜸(decline_wait_days)이 규칙의 값을 이기고, 0이면 규칙의 값이다.
	var slow := _tale("slow", _fixed("끝H3"), 2, 0, 1, 3)
	_expect(errs, TaleLine.decline_back_day(slow, none, 2, 7) == 5 and TaleLine.decline_back_day(slow, none, 2, 0) == 5, "[다시 올 날] 이야기의 뜸 3이 규칙의 값을 이기지 못함")
	# 마감(결정 1289 — 판 R3e-5): 마감 전의 돌려보냄은 횟수가 없어도 마감 날로 적고, 있으면 마감 날을 넘지 않으며, 마감 날(뒤)은 −1.
	var deadline := _tale("deadline", _fixed("끝I", ["end_i"]), 2, 6)
	_expect(errs, TaleLine.decline_back_day(deadline, none, 2, 7) == 6 and TaleLine.decline_back_day(deadline, none, 3, 1) == 6, "[다시 올 날] 마감 있는 기본 이야기가 마감 전에 마감 날(6)이 아님")
	_expect(errs, TaleLine.returns_left(deadline, none, 2) == 1 and TaleLine.returns_left(deadline, none, 6) == 0, "[returns_left] 마감 전 1 · 마감 날 0이 아님")
	_expect(errs, TaleLine.decline_back_day(deadline, none, 6, 7) == -1 and TaleLine.decline_back_day(deadline, none, 7, 7) == -1, "[다시 올 날] 마감 날(뒤)의 돌려보냄이 −1이 아님")
	var deadline_once := _tale("deadline_once", _fixed("끝I1", ["end_i1"]), 2, 6, 1)
	_expect(errs, TaleLine.decline_back_day(deadline_once, none, 2, 7) == 6, "[다시 올 날] returns 1: 마감 날을 넘음")
	_expect(errs, TaleLine.decline_back_day(deadline_once, none, 3, 1) == 4, "[다시 올 날] returns 1: 마감 안의 값 1이 다음 날이 아님")
	_expect(errs, TaleLine.decline_back_day(deadline_once, none, 6, 7) == -1 and TaleLine.decline_back_day(deadline_once, none, 7, 7) == -1, "[다시 올 날] returns 1: 마감 날(뒤)의 돌려보냄이 −1이 아님")
	_expect(errs, TaleLine.decline_back_day(deadline_once, PackedStringArray(["tale_later.deadline_once.4"]), 4, 1) == 6, "[다시 올 날] returns 1을 쓴 뒤 마감 전의 돌려보냄이 마감 날(6)이 아님")
	# 마감 있는 기본 이야기: 마감 전 돌려보냄은 마감 날로 적히고, 그날 돌려보내면 닫힌다.
	var early := TaleLine.on_decline(PackedStringArray(["x"]), deadline, 3, 1)
	_expect(errs, early == PackedStringArray(["x", "tale_later.deadline.6"]), "[on_decline] 마감 있는 기본 이야기의 마감 전 돌려보냄 %s (기대 x · tale_later.deadline.6)" % str(early))
	var last := TaleLine.on_decline(early, deadline, 6, 7)
	_expect(errs, last == PackedStringArray(["x", "tale_closed.deadline"]), "[on_decline] 마감 날의 돌려보냄이 닫지 않음 %s" % str(last))
	# on_decline · on_settle · on_close는 받은 flags를 고치지 않는다. 기본 이야기는 later · missed를 지우고 tale_closed를 적는다(결정 1281).
	var flags := PackedStringArray(["x", "tale_later.plain.9", "tale_missed.plain"])
	var declined := TaleLine.on_decline(flags, plain, 9, 7)
	_expect(errs, flags == PackedStringArray(["x", "tale_later.plain.9", "tale_missed.plain"]), "[on_decline] 받은 flags를 고침")
	_expect(errs, declined == PackedStringArray(["x", "tale_closed.plain"]), "[on_decline] 기본 이야기가 닫히지 않음 %s" % str(declined))
	# returns 2: 첫 번 tale_later.<날> → 둘째 tale_later.<날>.2 → 셋째 tale_closed.
	var twice := _tale("p", _fixed("끝H2"), 2, 0, 2)
	var step := TaleLine.on_decline(PackedStringArray(["x"]), twice, 2, 7)
	_expect(errs, step == PackedStringArray(["x", "tale_later.p.9"]), "[on_decline] returns 2의 첫 번 %s (기대 x · tale_later.p.9)" % str(step))
	step = TaleLine.on_decline(step, twice, 9, 7)
	_expect(errs, step == PackedStringArray(["x", "tale_later.p.16.2"]), "[on_decline] returns 2의 둘째 %s (기대 x · tale_later.p.16.2)" % str(step))
	step = TaleLine.on_decline(step, twice, 16, 7)
	_expect(errs, step == PackedStringArray(["x", "tale_closed.p"]), "[on_decline] returns 2의 셋째 %s (기대 x · tale_closed.p)" % str(step))
	var settled := TaleLine.on_settle(PackedStringArray(["x", "tale_later.plain.9", "tale_missed.plain", "tale_missed.other"]), plain)
	_expect(errs, settled == PackedStringArray(["x", "tale_missed.other"]), "[on_settle] 이 이야기의 두 표시만 지우지 않음 %s" % str(settled))
	var untouched := TaleLine.on_decline(PackedStringArray(["x"]), plain, 5, 7)
	_expect(errs, untouched == PackedStringArray(["x"]), "[on_decline] 아직 안 한 이야기가 아닌데 표시를 적음 %s" % str(untouched))
	var already := TaleLine.on_decline(PackedStringArray(["x", "tale_closed.plain"]), plain, 2, 7)
	_expect(errs, already == PackedStringArray(["x", "tale_closed.plain"]), "[on_decline] 닫힌 이야기를 또 돌려보냈더니 flags가 바뀜 %s" % str(already))
	_expect(errs, TaleLine.find([plain, deadline], plain.commission) == plain and TaleLine.find([plain], deadline.commission) == null, "[find] 의뢰로 이야기를 못 찾음")


# ================================================================ T306

func t306_line() -> String:
	var errs: Array[String] = []
	_check_build_places(errs)
	_check_build_order(errs)
	_check_build_clients(errs)
	_check_build_deadline(errs)
	_check_build_closed(errs)
	return _ok(errs)


func _check_build_places(errs: Array[String]) -> void:
	var regs := _regs(5)
	var base := _data_of(regs, 5)
	var cand := _fixed("S1", ["end_s1"])
	var t1 := _tale("s1", cand, 2)
	# ① 후보 없음: 이야기가 앞 D자리 안에 있거나 이야기 목록이 비었거나 이미 한 이야기다.
	var in_front := _data_of([regs[0], cand, regs[2], regs[3], regs[4]])
	_expect_same_base(errs, "[① 앞 D자리 안]", _build(in_front, [t1], [], 5), in_front)
	_expect_same_base(errs, "[① 이야기 없음]", _build(base, [], [], 5), base)
	_expect_same_base(errs, "[① 이미 한 이야기]", _build(base, [t1], ["end_s1"], 5), base)
	_expect_same_base(errs, "[① 첫날 그날]", _build(base, [t1], [], 2), base)
	# ② [R R R R R] + 후보 → 둘째, 원래 둘째는 넷째. 바탕은 고치지 않고 base_guests는 이어진다(⑮).
	var out := _build(base, [t1], [], 5)
	_expect_names(errs, "[②]", out, ["R1", "S1", "R3", "R2", "R4", "R5"])
	_expect_returned(errs, "[② ⑮]", out, ["s1"])
	_expect(errs, (out["data"] as DayData).base_guests == 5 and out["data"] != base, "[⑮] 지은 줄의 base_guests가 바탕과 다름이거나 바탕 객체를 돌려줌")
	_expect(errs, _names(base) == PackedStringArray(["R1", "R2", "R3", "R4", "R5"]), "[②] 바탕의 목록이 고쳐짐 %s" % str(_names(base)))
	_expect(errs, (out["data"] as DayData).commissions[0] == regs[0], "[⑪ ②] 첫째 자리가 바탕의 첫째가 아님")
	# ③ [R S R R R] → 셋째, 원래 셋째는 넷째.
	var keeper := _fixed("S0", ["end_s0"])
	var tk := _tale("s0", keeper, 2)
	var with_keeper := _data_of([regs[0], keeper, regs[2], regs[3], regs[4]], 5)
	out = _build(with_keeper, [tk, t1], [], 5)
	_expect_names(errs, "[③]", out, ["R1", "S0", "S1", "R3", "R4", "R5"])
	_expect_returned(errs, "[③]", out, ["s1"])
	# ④ [R S S R R] → 서지 않음.
	var keeper2 := _fixed("S2", ["end_s2"])
	var tk2 := _tale("s2", keeper2, 2)
	var full := _data_of([regs[0], keeper, keeper2, regs[3], regs[4]], 5)
	_expect_same_base(errs, "[④]", _build(full, [tk, tk2, t1], [], 5), full)
	# ⑤ 후보가 바탕의 다섯째에 적혀 있음 → 거기서 빠지고 둘째에(겹쳐 서지 않는다).
	var listed_late := _data_of([regs[0], regs[1], regs[2], regs[3], cand], 5)
	out = _build(listed_late, [t1], [], 5)
	_expect_names(errs, "[⑤]", out, ["R1", "S1", "R3", "R2", "R4"])
	_expect_returned(errs, "[⑤]", out, ["s1"])
	# ⑥ 후보 둘 · 상한 1 → 차례의 첫째만. 상한 2면 둘 다 선다.
	var c2 := _fixed("S2b", ["end_s2b"])
	var t2 := _tale("s2b", c2, 3)
	out = _build(base, [t1, t2], [], 5, 1)
	_expect_names(errs, "[⑥ 상한 1]", out, ["R1", "S1", "R3", "R2", "R4", "R5"])
	_expect_returned(errs, "[⑥ 상한 1]", out, ["s1"])
	out = _build(base, [t1, t2], [], 5, 2)
	_expect_names(errs, "[⑥ 상한 2]", out, ["R1", "S1", "S2b", "R3", "R2", "R4", "R5"])
	_expect_returned(errs, "[⑥ 상한 2]", out, ["s1", "s2b"])
	# ⑫ 줄이 한 명 → 그 뒤에, 줄이 비면 첫째에.
	out = _build(_data_of([regs[0]]), [t1], [], 5)
	_expect_names(errs, "[⑫ 한 명]", out, ["R1", "S1"])
	out = _build(_data_of([]), [t1], [], 5)
	_expect_names(errs, "[⑫ 빈 줄]", out, ["S1"])
	# ⑭ 상한 0 → 무엇이든 받은 바탕 그 객체.
	_expect_same_base(errs, "[⑭ 상한 0]", _build(base, [t1], [], 5, 0), base)
	_expect_same_base(errs, "[⑭ 결투 0]", _build(base, [t1], [], 5, 1, 0), base)
	# ⑯ 이미 한 이야기가 둘째에 적혀 있으면 되풀이 손님으로 물러난다.
	var done_in_slot := _data_of([regs[0], keeper, regs[2], regs[3], regs[4]], 5)
	out = _build(done_in_slot, [tk, t1], ["end_s0"], 5)
	_expect_names(errs, "[⑯]", out, ["R1", "S1", "R3", "S0", "R4", "R5"])
	_expect_returned(errs, "[⑯]", out, ["s1"])


func _check_build_order(errs: Array[String]) -> void:
	var base := _data_of(_regs(5), 5)
	var ca := _fixed("TA", ["end_ta"])
	var cb := _fixed("TB", ["end_tb"])
	var cc := _fixed("TC", ["end_tc"])
	var ta := _tale("ta", ca, 2)
	var tb := _tale("tb", cb, 4)
	var tc := _tale("tc", cc, 3)
	# ⑦ 돌려보낸 적 없는 것이 돌려보냈던 것보다 먼저(돌려보냈던 쪽이 from_day가 이르더라도).
	var out := _build(base, [ta, tb], ["tale_later.ta.3"], 5)
	_expect_returned(errs, "[⑦ 돌려보낸 적 없는 것 먼저]", out, ["tb"])
	# 같으면 from_day가 이른 것.
	out = _build(base, [tb, tc], [], 5)
	_expect_returned(errs, "[⑦ from_day가 이른 것]", out, ["tc"])
	# 같으면 배열의 차례.
	var cd := _fixed("TD", ["end_td"])
	var ce := _fixed("TE", ["end_te"])
	var td := _tale("td", cd, 3)
	var te := _tale("te", ce, 3)
	out = _build(base, [te, td], [], 5)
	_expect_returned(errs, "[⑦ 배열의 차례]", out, ["te"])
	# 돌려보냈던 이야기도 다시 올 날이 오면 뒤에 선다.
	out = _build(base, [ta], ["tale_later.ta.3"], 5)
	_expect_returned(errs, "[⑦ 돌려보냈던 이야기가 다시 올 날 뒤]", out, ["ta"])
	_expect_names(errs, "[⑦]", out, ["R1", "TA", "R3", "R2", "R4", "R5"])
	# ⑧ 다시 올 날을 기다리는 이야기: 그 날 전에는 후보가 아니고 다른 후보가 둘째를 쓴다.
	out = _build(base, [ta, tc], ["tale_later.ta.8"], 5)
	_expect_names(errs, "[⑧ 기다리는 중 — 다른 후보]", out, ["R1", "TC", "R3", "R2", "R4", "R5"])
	_expect_same_base(errs, "[⑧ 기다리는 중 — 후보 없음]", _build(base, [ta], ["tale_later.ta.8"], 5), base)
	# 그 날부터 후보다(오늘이 다시 올 날).
	out = _build(base, [ta], ["tale_later.ta.5"], 5)
	_expect_names(errs, "[⑧ 다시 올 날 그날]", out, ["R1", "TA", "R3", "R2", "R4", "R5"])
	# 바탕에 손으로 적혀 있어도 기다리는 중에는 목록에서 빠지고 다른 후보가 둘째를 쓴다(결정 1288 — 약속한 날이 참이어야 한다).
	var regs := _regs(5)
	var waiting := _fixed("TW", ["end_tw"])
	var tw := _tale("tw", waiting, 2)
	var late_listed := _data_of([regs[0], regs[1], regs[2], regs[3], waiting], 5)
	out = _build(late_listed, [tw, tc], ["tale_later.tw.8"], 5)
	_expect_names(errs, "[⑧ 바탕의 다섯째에 적힌 기다리는 이야기]", out, ["R1", "TC", "R3", "R2", "R4"])
	var keeping := _data_of([regs[0], waiting, regs[2], regs[3], regs[4]], 5)
	out = _build(keeping, [tw, tc], ["tale_later.tw.8"], 5)
	_expect_names(errs, "[⑧ 바탕의 둘째에 적힌 기다리는 이야기]", out, ["R1", "TC", "R4", "R3", "R5"])
	# 다시 올 날이 오면(오늘이 그 날) 목록의 자리에 그대로 서서 지키는 자리다.
	out = _build(keeping, [tw, tc], ["tale_later.tw.5"], 5)
	_expect_names(errs, "[⑧ 바탕의 둘째 — 다시 올 날 그날]", out, ["R1", "TW", "TC", "R3", "R4", "R5"])


func _check_build_clients(errs: Array[String]) -> void:
	# ⑨ 같은 의뢰인의 되풀이 손님이 넷째에 있으면 그 손님이 빠진다.
	var regs := _regs(5)
	var base := _data_of(regs, 5)
	var same_client := _fixed("R4", ["end_x"])
	var tx := _tale("x", same_client, 2)
	var out := _build(base, [tx], [], 5)
	var built := out["data"] as DayData
	_expect(errs, built.commissions.has(same_client) and not built.commissions.has(regs[3]), "[⑨ 되풀이 손님이 빠짐] 지은 줄 %s" % str(_names(built)))
	_expect_names(errs, "[⑨ 되풀이 손님이 빠짐]", out, ["R1", "R4", "R3", "R2", "R5"])
	_expect(errs, built.commissions[0] == regs[0], "[⑪ ⑨] 첫째 자리가 바탕의 첫째가 아님")
	# 그날의 이야기가 같은 의뢰인이면 후보가 서지 않고 차례의 다음 후보가 선다.
	var regs2 := _regs(5)
	var story := _fixed("의뢰인X", ["end_story"])
	var t_story := _tale("story", story, 2)
	var clash := _fixed("의뢰인X", ["end_clash"])
	var t_clash := _tale("clash", clash, 2)
	var next := _fixed("N1", ["end_n1"])
	var t_next := _tale("next", next, 3)
	var with_story := _data_of([regs2[0], regs2[1], story, regs2[3], regs2[4]], 5)
	out = _build(with_story, [t_story, t_clash, t_next], [], 5)
	_expect_names(errs, "[⑨ 이야기와 같은 의뢰인]", out, ["R1", "N1", "의뢰인X", "R2", "R4", "R5"])
	_expect_returned(errs, "[⑨ 이야기와 같은 의뢰인]", out, ["next"])
	# ⑩ 짝이 있는 이야기가 짝과 함께 선다. 짝의 이름을 가진 되풀이 손님은 빠진다.
	var regs3 := _regs(5)
	regs3[2].client_name = "짝손님"
	var paired := _fixed("대표", ["end_pair"])
	paired.partner = _fixed("짝손님", ["end_pair_q"])
	var t_pair := _tale("pair", paired, 2)
	out = _build(_data_of(regs3, 5), [t_pair], [], 5)
	built = out["data"] as DayData
	_expect(errs, built.commissions.has(paired) and built.commissions[1].partner == paired.partner, "[⑩ 짝] 목록의 의뢰가 짝과 함께 서지 않음")
	_expect(errs, not built.commissions.has(regs3[2]), "[⑩ 짝] 짝의 이름을 가진 되풀이 손님이 남음")
	_expect_names(errs, "[⑩ 짝]", out, ["R1", "대표", "R4", "R2", "R5"])
	# ⑰ 첫째 자리의 되풀이 손님이 후보와 같은 의뢰인이면 후보가 서지 않고 첫째가 그대로이며 다음 후보가 둘째에 선다.
	var regs4 := _regs(5)
	var first_clash := _fixed("R1", ["end_fc"])
	var t_fc := _tale("fc", first_clash, 2)
	var after := _fixed("N2", ["end_n2"])
	var t_after := _tale("after", after, 3)
	out = _build(_data_of(regs4, 5), [t_fc, t_after], [], 5)
	_expect_names(errs, "[⑰ 첫째와 같은 의뢰인 — 다음 후보]", out, ["R1", "N2", "R3", "R2", "R4", "R5"])
	_expect(errs, (out["data"] as DayData).commissions[0] == regs4[0], "[⑰] 첫째가 바탕의 첫째가 아님")
	var lone_base := _data_of(regs4, 5)
	_expect_same_base(errs, "[⑰ 다음 후보 없음]", _build(lone_base, [t_fc], [], 5), lone_base)
	# 같은 의뢰인이 둘째의 되풀이 손님이면 그 손님이 빠지고 후보가 둘째에 선다.
	var regs5 := _regs(5)
	var second_clash := _fixed("R2", ["end_sc"])
	var t_sc := _tale("sc", second_clash, 2)
	out = _build(_data_of(regs5, 5), [t_sc], [], 5)
	_expect_names(errs, "[⑰ 둘째와 같은 의뢰인]", out, ["R1", "R2", "R3", "R4", "R5"])
	_expect(errs, (out["data"] as DayData).commissions[1] == second_clash and not (out["data"] as DayData).commissions.has(regs5[1]), "[⑰ 둘째와 같은 의뢰인] 후보가 둘째에 서고 그 손님이 빠져야 함")


func _check_build_deadline(errs: Array[String]) -> void:
	var regs := _regs(5)
	var base := _data_of(regs, 5)
	var cm := _fixed("M", ["end_m"])
	var tm := _tale("m", cm, 2, 5)
	# ⑬ 마감 날: 둘째가 되풀이 손님이면 둘째에 선다.
	var out := _build(base, [tm], [], 5)
	_expect_names(errs, "[⑬ 마감 날 — 둘째가 되풀이 손님]", out, ["R1", "M", "R3", "R2", "R4", "R5"])
	# 둘째가 이야기면 첫째에 끼워 [S0 S1 S2 R]이 [마감 S0 S1 S2 R]이 된다(셋째였던 그날의 이야기가 넷째로).
	var s0 := _fixed("S0", ["end_s0"])
	var s1 := _fixed("S1", ["end_s1"])
	var s2 := _fixed("S2", ["end_s2"])
	var stories := [_tale("s0", s0, 2), _tale("s1", s1, 2), _tale("s2", s2, 2)]
	var story_day := _data_of([s0, s1, s2, regs[3], regs[4]], 5)
	out = _build(story_day, stories + [tm], [], 5)
	_expect_names(errs, "[⑬ 마감 날 — 둘째가 이야기]", out, ["M", "S0", "S1", "S2", "R4", "R5"])
	_expect_returned(errs, "[⑬ 마감 날 — 둘째가 이야기]", out, ["m"])
	# 상한을 넘어 선다: 마감 날의 이야기는 상한을 쓰지 않아 다른 후보도 선다.
	var cn := _fixed("N", ["end_n"])
	var tn := _tale("n", cn, 3)
	out = _build(base, [tm, tn], [], 5, 1)
	_expect_names(errs, "[⑬ 상한을 넘어]", out, ["R1", "M", "N", "R3", "R2", "R4", "R5"])
	_expect_returned(errs, "[⑬ 상한을 넘어]", out, ["m", "n"])
	var cm2 := _fixed("M2", ["end_m2"])
	var tm2 := _tale("m2", cm2, 3, 5)
	out = _build(base, [tm, tm2], [], 5, 1)
	_expect(errs, (out["returned"] as PackedStringArray).size() == 2, "[⑬ 마감 둘] 상한 1에도 마감 날의 이야기 둘이 서야 함 %s" % str(out["returned"]))
	# 마감 다음 날은 후보가 아니다. 마감 날의 이야기도 상한 0이면 서지 않는다(⑭).
	_expect_same_base(errs, "[⑬ 마감 다음 날]", _build(base, [tm], [], 6), base)
	_expect_same_base(errs, "[⑭ 마감 날 · 상한 0]", _build(base, [tm], [], 5, 0), base)


## ⑱ 닫힌 이야기는 바탕에 적힌 어느 자리에서도 빠지고 후보도 아니다(결정 1282 · 1283). 이미 한 이야기(되풀이 손님)는 남는다.
func _check_build_closed(errs: Array[String]) -> void:
	var regs := _regs(5)
	var cand := _fixed("S1", ["end_s1"])
	var t1 := _tale("s1", cand, 2)
	var closed := ["tale_closed.s1"]
	# 둘째에 적혀 있으면 빠지고, 후보도 아니라 끼운 것이 없다. 걸렀으니 새 객체이고 base_guests가 그대로이며 바탕은 고쳐지지 않는다.
	var in_second := _data_of([regs[0], cand, regs[2], regs[3], regs[4]], 5)
	var out := _build(in_second, [t1], closed, 5)
	_expect_names(errs, "[⑱ 둘째에 적힘]", out, ["R1", "R3", "R4", "R5"])
	_expect_returned(errs, "[⑱ 둘째에 적힘]", out, [])
	_expect(errs, out["data"] != in_second and (out["data"] as DayData).base_guests == 5, "[⑱ 걸렀으면 새 객체] 받은 바탕 그 객체이거나 base_guests가 다름")
	_expect(errs, _names(in_second) == PackedStringArray(["R1", "S1", "R3", "R4", "R5"]), "[⑱] 바탕의 목록이 고쳐짐 %s" % str(_names(in_second)))
	# 뒤쪽(다섯째)에 적혀 있어도 빠진다.
	var in_late := _data_of([regs[0], regs[1], regs[2], regs[3], cand], 5)
	_expect_names(errs, "[⑱ 다섯째에 적힘]", _build(in_late, [t1], closed, 5), ["R1", "R2", "R3", "R4"])
	# 첫째가 닫혔으면 둘째였던 손님이 첫째이고 다른 후보는 그 뒤 둘째에 선다.
	var cb := _fixed("SB", ["end_sb"])
	var tb := _tale("sb", cb, 3)
	var in_first := _data_of([cand, regs[1], regs[2], regs[3], regs[4]], 5)
	out = _build(in_first, [t1, tb], closed, 5)
	_expect_names(errs, "[⑱ 첫째에 적힘]", out, ["R2", "SB", "R4", "R3", "R5"])
	_expect_returned(errs, "[⑱ 첫째에 적힘]", out, ["sb"])
	_expect(errs, (out["data"] as DayData).commissions[0] == regs[1], "[⑱ 첫째에 적힘] 첫째 자리가 둘째였던 손님이 아님")
	# 거른 것도 끼운 것도 없으면 받은 그 객체이고, 닫히지 않은 같은 이야기는 후보로 둘째에 선다(대조).
	var plain_base := _data_of(regs, 5)
	_expect_same_base(errs, "[⑱ 거른 것도 끼운 것도 없음]", _build(plain_base, [t1], closed, 5), plain_base)
	out = _build(plain_base, [t1], [], 5)
	_expect_names(errs, "[⑱ 대조 — 닫히지 않음]", out, ["R1", "S1", "R3", "R2", "R4", "R5"])
	_expect_returned(errs, "[⑱ 대조 — 닫히지 않음]", out, ["s1"])
	# 이미 한 이야기는 남고(⑯) 닫힌 이야기만 빠진다 — 한 목록에서 갈린다.
	var keeper := _fixed("S0", ["end_s0"])
	var shut := _fixed("SC", ["end_sc"])
	var mixed := _data_of([regs[0], keeper, shut, regs[3], regs[4]], 5)
	out = _build(mixed, [_tale("s0", keeper, 2), _tale("sc", shut, 2), t1], ["end_s0", "tale_closed.sc"], 5)
	_expect_names(errs, "[⑱ 한 이야기는 남고 닫은 이야기는 빠짐]", out, ["R1", "S1", "R4", "S0", "R5"])
	# 상한 0이면 꺼진 것이라 닫힌 것도 거르지 않는다(⑭).
	_expect_same_base(errs, "[⑱ 상한 0]", _build(in_second, [t1], closed, 5, 0), in_second)


# ================================================================ T307

func _rules(per_day := 1, wait := 7, duels := 3) -> EconomyRules:
	var rules := EconomyRules.new()
	rules.tip_floor = 70
	rules.rent = 60
	rules.medical_fee = 20
	rules.duels_per_day = duels
	rules.injury_duel_cost_by_day = PackedInt32Array([1])
	rules.tale_returns_per_day = per_day
	rules.tale_decline_wait_days = wait
	return rules


## 이야기의 칸 하나: home이 0이면 어느 날의 목록에도 적지 않는다. slot은 그 날 목록의 자리(0부터).
func _spec(id: String, client: String, from_day: int, until_day: int, sets: Array, home: int, slot := 0,
		requires: Array = [], excluded: Array = [], partner_client := "", partner_sets: Array = []) -> Dictionary:
	return {"id": id, "client": client, "from": from_day, "until": until_day, "sets": sets, "home": home, "slot": slot,
		"requires": requires, "excluded": excluded, "partner_client": partner_client, "partner_sets": partner_sets,
		"returns": 0, "wait": 0}


## 칸 하나에 더 찾아오는 횟수(와 뜸)를 준다 — 돌려보내기를 "뒤로 미루는 도구"로 쓰는 갈래의 인자(결정 1286).
func _ret(spec: Dictionary, returns: int, wait := 0) -> Dictionary:
	spec["returns"] = returns
	spec["wait"] = wait
	return spec


## 손으로 만든 일정: 날마다 이름이 다른 평범한 손님 일곱(손님 수 기준 5)과, 칸이 가리킨 날의 칸에 선 이야기.
func _world(specs: Array, per_day := 1, wait := 7) -> Dictionary:
	var rules := _rules(per_day, wait)
	var tales: Array[TaleData] = []
	for spec: Dictionary in specs:
		var commission := _fixed(String(spec["client"]), spec["sets"], spec["requires"], spec["excluded"])
		if String(spec["partner_client"]) != "":
			commission.partner = _fixed(String(spec["partner_client"]), spec["partner_sets"])
		tales.append(_tale(String(spec["id"]), commission, int(spec["from"]), int(spec["until"]), int(spec["returns"]), int(spec["wait"])))
	var days: Array[DayData] = []
	for d in range(1, WORLD_DAYS + 1):
		var items: Array = []
		for k in 7:
			items.append(_fixed("일%d_%d" % [d, k]))
		for i in specs.size():
			var spec: Dictionary = specs[i]
			if int(spec["home"]) == d:
				items[int(spec["slot"])] = tales[i].commission
		days.append(_data_of(items, 5))
	var schedule := DaySchedule.new()
	schedule.days = days
	schedule.tales = tales
	return {"rules": rules, "schedule": schedule, "days": days}


func _fresh(world: Dictionary) -> DayState:
	var days: Array[DayData] = world["days"]
	return DayState.new(world["rules"], days[0], null, world["schedule"], null)


func _morning(day_number: int, flags_value: Array) -> Dictionary:
	return {"version": DayState.SAVE_VERSION, "day": day_number, "money": 999, "owned": [], "reputation": 20, "dice_seed": 7, "flags": flags_value}


## 손님을 차례로 만나 폐점까지 간다. decline_clients의 손님은 돌려보내고 나머지는 맡아 정산한다. lose_first면 첫 판을 진다.
func _run_day(day: DayState, decline_clients: Array = [], lose_first := false) -> void:
	var fought := false
	var guard := 0
	while day.phase != DayState.Phase.CLOSING and guard < 60:
		guard += 1
		if day.phase == DayState.Phase.COUNTER:
			var listed := day.data.commissions[day.index]
			if decline_clients.has(listed.client_name):
				day.decline()
			else:
				day.accept()
				day.finish_duel(_lost() if lose_first and not fought else _calm())
				fought = true
		elif day.phase == DayState.Phase.SETTLEMENT:
			day.proceed()
		else:
			break


## 앞 count명을 맡아 정산하고 다음 손님에 선다.
func _meet(day: DayState, count: int) -> void:
	for step in count:
		day.accept()
		day.finish_duel(_calm())
		day.proceed()


## to_day 아침까지 날마다 모든 손님을 맡거나(돌려보낼 손님은 decline_clients) 지나간다. 날마다 absent_client가 줄에 없는지 본다.
func _advance(day: DayState, to_day: int, errs: Array[String], absent_client := "", decline_clients: Array = []) -> void:
	var guard := 0
	while day.day_number < to_day and guard < 80:
		guard += 1
		if absent_client != "":
			_expect(errs, not _names(day.data).has(absent_client), "[%d일차] 줄에 %s가 있다 %s" % [day.day_number, absent_client, str(_names(day.data))])
		_run_day(day, decline_clients)
		day.next_day()


func t307_day() -> String:
	var errs: Array[String] = []
	_check_put_off(errs)
	_check_wait_values(errs)
	_check_first_day_marks(errs)
	_check_hurt_and_regulars(errs)
	_check_off(errs)
	_check_counts_and_save(errs)
	_check_pair_seat(errs)
	_check_deadline_squeeze(errs)
	return _ok(errs)


## 손으로 만든 일정의 해당 날 칸에 의뢰를 적는다 — 닫힌 이야기가 목록에 적힌 날에도 서지 않는지(그리고 기다리는 중에 서지 않는지) 본다.
func _list_on(world: Dictionary, commission: Commission, day_numbers: Array, slot := 3) -> void:
	var days: Array[DayData] = world["days"]
	for n: int in day_numbers:
		days[n - 1].commissions[slot] = commission


func _tale_commission(world: Dictionary, index: int) -> Commission:
	return (world["schedule"] as DaySchedule).tales[index].commission


## ① 돌려보내면 닫힘 ② 더 찾아오는 이야기 ③ 다시 온 손님을 맡으면 끝난다.
func _check_put_off(errs: Array[String]) -> void:
	# ① 기본 이야기: 돌려보내면 tale_closed 하나만 남고 뒤의 어느 날의 줄에도 없다(목록에 적힌 날에도). 다른 밀린 이야기(tc)는 둘째에 선다.
	var world := _world([_spec("ta", "의뢰인A", 2, 0, ["end_a"], 2), _spec("tc", "의뢰인C", 2, 0, ["end_c"], 0)])
	_list_on(world, _tale_commission(world, 0), [9, 16])
	var day := _fresh(world)
	_run_day(day)
	day.next_day()
	_expect(errs, day.day_number == 2 and day.current_commission().client_name == "의뢰인A", "[①] 2일차 첫 손님 %s" % day.current_commission().client_name)
	_expect(errs, day.tale_tag() == DayState.TaleTag.NONE and day.tale_decline_back_day() == -1, "[①] 첫날의 이야기 손님의 꼬리표 %d · 다시 올 날 %d (기대 없음 · −1 — 기본 이야기는 닫힌다)" % [day.tale_tag(), day.tale_decline_back_day()])
	_run_day(day, ["의뢰인A"])
	_expect(errs, day.flags == PackedStringArray(["tale_closed.ta"]), "[①] 2일차에 돌려보낸 뒤 flags %s (기대 [tale_closed.ta] 하나)" % str(day.flags))
	_expect(errs, int(day.closing_summary()["tales_waiting"]) == 1, "[①] 2일차의 tales_waiting %d (기대 1 — 닫힌 ta는 세지 않고 못 만난 tc만)" % int(day.closing_summary()["tales_waiting"]))
	day.next_day()
	# 3일차: 다른 밀린 이야기(tc)가 둘째에 선다. ta는 닫혔다.
	_expect(errs, _names(day.data)[1] == "의뢰인C" and not _names(day.data).has("의뢰인A"), "[①] 3일차 줄 %s (기대 둘째가 의뢰인C, 의뢰인A 없음)" % str(_names(day.data)))
	_meet(day, 1)
	_expect(errs, day.tale_tag() == DayState.TaleTag.RETURNED, "[①] 3일차 둘째의 꼬리표 %d (기대 RETURNED)" % day.tale_tag())
	_run_day(day)
	_expect(errs, day.flags.has("end_c"), "[①] 다시 온 tc를 맡았는데 end_c가 없다")
	day.next_day()
	_advance(day, 20, errs, "의뢰인A")
	_expect(errs, day.flags.has("tale_closed.ta") and _flags_with_prefix(day.flags, "tale_later.ta") == 0, "[①] 뒤의 날을 지난 뒤 flags %s (기대 tale_closed.ta 그대로)" % str(day.flags))
	# ② 더 찾아오는 이야기(returns 2 · 규칙의 뜸 7): 기다리는 동안은 목록에 적혀 있어도 줄에 없고, 둘째 돌려보냄은 .2 꼬리를 달고, 셋째에 닫힌다.
	world = _world([_ret(_spec("ta", "의뢰인A", 2, 0, ["end_a"], 2), 2)])
	_list_on(world, _tale_commission(world, 0), [4, 6, 11, 13, 18, 20])
	day = _fresh(world)
	_advance(day, 2, errs)
	_expect(errs, day.tale_decline_back_day() == 9 and day.tale_returns_left() == 2, "[②] 첫날의 다시 올 날 %d · 남은 횟수 %d (기대 9 · 2)" % [day.tale_decline_back_day(), day.tale_returns_left()])
	_run_day(day, ["의뢰인A"])
	_expect(errs, day.flags == PackedStringArray(["tale_later.ta.9"]), "[②] 2일차에 돌려보낸 뒤 flags %s (기대 [tale_later.ta.9] 하나)" % str(day.flags))
	day.next_day()
	_advance(day, 9, errs, "의뢰인A")
	_expect(errs, day.day_number == 9 and _names(day.data)[1] == "의뢰인A", "[②] 9일차 줄 %s (기대 둘째가 의뢰인A)" % str(_names(day.data)))
	_meet(day, 1)
	_expect(errs, day.tale_tag() == DayState.TaleTag.PUT_OFF and day.tale_decline_back_day() == 16 and day.tale_returns_left() == 1, "[②] 9일차의 꼬리표 %d · 다시 올 날 %d · 남은 횟수 %d (기대 PUT_OFF · 16 · 1)" % [day.tale_tag(), day.tale_decline_back_day(), day.tale_returns_left()])
	_run_day(day, ["의뢰인A"])
	_expect(errs, _flags_with_prefix(day.flags, "tale_later.ta.") == 1 and day.flags.has("tale_later.ta.16.2"), "[②] 9일차에 또 돌려보낸 뒤 flags %s (기대 tale_later.ta.16.2 하나)" % str(day.flags))
	day.next_day()
	_advance(day, 16, errs, "의뢰인A")
	_expect(errs, day.day_number == 16 and _names(day.data)[1] == "의뢰인A", "[②] 16일차 줄 %s (기대 둘째가 의뢰인A)" % str(_names(day.data)))
	_meet(day, 1)
	_expect(errs, day.tale_tag() == DayState.TaleTag.PUT_OFF and day.tale_decline_back_day() == -1 and day.tale_returns_left() == 0, "[②] 16일차의 꼬리표 %d · 다시 올 날 %d · 남은 횟수 %d (기대 PUT_OFF · −1 · 0)" % [day.tale_tag(), day.tale_decline_back_day(), day.tale_returns_left()])
	_run_day(day, ["의뢰인A"])
	_expect(errs, day.flags == PackedStringArray(["tale_closed.ta"]), "[②] 16일차에 돌려보낸 뒤 flags %s (기대 [tale_closed.ta] — tale_later는 지워짐)" % str(day.flags))
	day.next_day()
	_advance(day, 24, errs, "의뢰인A")
	# ③ 다시 온 손님을 맡아 정산 → 플래그가 남고 표시가 지워지고 다음 날 후보가 아니다.
	world = _world([_ret(_spec("ta", "의뢰인A", 2, 0, ["end_a"], 2), 1)])
	day = _fresh(world)
	_advance(day, 2, errs)
	_run_day(day, ["의뢰인A"])
	day.next_day()
	_advance(day, 9, errs, "의뢰인A")
	_expect(errs, day.day_number == 9 and _names(day.data)[1] == "의뢰인A", "[③] 9일차 줄 %s (기대 둘째가 의뢰인A)" % str(_names(day.data)))
	_meet(day, 1)
	_run_day(day)
	_expect(errs, day.flags.has("end_a") and _no_tale_flags(day.flags), "[③] 맡아 정산한 뒤 flags %s (기대 end_a, tale_ 없음)" % str(day.flags))
	day.next_day()
	_advance(day, day.day_number + 5, errs, "의뢰인A")


## ④ 값: 하루 · 0 · 음수 · 끝 없는 이야기 · 마감(기본은 마감 전에도 닫힌다).
func _check_wait_values(errs: Array[String]) -> void:
	for wait in [1, 0, -4]:
		var world := _world([_ret(_spec("ta", "의뢰인A", 2, 0, ["end_a"], 2), 1)], 1, wait)
		var day := _fresh(world)
		_advance(day, 2, errs)
		_run_day(day, ["의뢰인A"])
		_expect(errs, day.flags == PackedStringArray(["tale_later.ta.3"]), "[④ 값 %d] 돌려보낸 뒤 flags %s (기대 [tale_later.ta.3] — 1로 읽는다)" % [wait, str(day.flags)])
		day.next_day()
		_expect(errs, _names(day.data)[1] == "의뢰인A", "[④ 값 %d] 3일차 줄 %s (기대 둘째가 의뢰인A)" % [wait, str(_names(day.data))])
	# 끝을 남기지 않는 기본 이야기: tale_closed만 남고 첫날 폐점의 tale_missed가 서지 않으며 뒤의 날에 없다.
	var world_p := _world([_spec("tb", "의뢰인B", 2, 0, [], 2)])
	_list_on(world_p, _tale_commission(world_p, 0), [9, 11])
	var day_p := _fresh(world_p)
	_advance(day_p, 2, errs)
	_run_day(day_p, ["의뢰인B"])
	_expect(errs, day_p.flags == PackedStringArray(["tale_closed.tb"]), "[④ 끝 없는 기본 이야기] 돌려보낸 뒤 flags %s (기대 [tale_closed.tb] 하나 — tale_missed 없음)" % str(day_p.flags))
	day_p.next_day()
	_advance(day_p, 14, errs, "의뢰인B")
	# 끝을 남기지 않는 이야기도 returns 1이면 표시가 남아 이레 뒤에 선다(1회차 T2).
	var world_b := _world([_ret(_spec("tb", "의뢰인B", 2, 0, [], 2), 1)])
	var day_b := _fresh(world_b)
	_advance(day_b, 2, errs)
	_run_day(day_b, ["의뢰인B"])
	_expect(errs, day_b.flags == PackedStringArray(["tale_later.tb.9"]), "[④ 끝 없는 이야기] 돌려보낸 뒤 flags %s (기대 [tale_later.tb.9])" % str(day_b.flags))
	day_b.next_day()
	_advance(day_b, 9, errs, "의뢰인B")
	_expect(errs, _names(day_b.data)[1] == "의뢰인B", "[④ 끝 없는 이야기] 9일차 줄 %s (기대 둘째가 의뢰인B)" % str(_names(day_b.data)))
	# 마감이 있는 기본 이야기를 마감 전에 돌려보내도 마감 날(6)에 한 번 더 서고, 그날 돌려보내면 닫힌다(결정 1289 — 판 R3e-5).
	var world_g := _world([_spec("tg", "의뢰인G", 2, 6, ["end_g"], 2)])
	_list_on(world_g, _tale_commission(world_g, 0), [6])
	var day_g := _fresh(world_g)
	_advance(day_g, 2, errs)
	_run_day(day_g, ["의뢰인G"])
	_expect(errs, day_g.flags == PackedStringArray(["tale_later.tg.6"]), "[④ 마감 있는 기본 이야기] 마감 전에 돌려보낸 뒤 flags %s (기대 [tale_later.tg.6])" % str(day_g.flags))
	day_g.next_day()
	_advance(day_g, 6, errs, "의뢰인G")
	_expect(errs, _names(day_g.data).has("의뢰인G"), "[④ 마감 있는 기본 이야기] 마감 날 줄 %s (기대 의뢰인G가 있다)" % str(_names(day_g.data)))
	_meet(day_g, _names(day_g.data).find("의뢰인G"))
	_expect(errs, day_g.tale_tag() == DayState.TaleTag.LAST_DAY and day_g.tale_decline_back_day() == -1, "[④ 마감 있는 기본 이야기] 마감 날의 꼬리표 %d · 다시 올 날 %d (기대 LAST_DAY · −1)" % [day_g.tale_tag(), day_g.tale_decline_back_day()])
	_run_day(day_g, ["의뢰인G"])
	_expect(errs, day_g.flags.has("tale_closed.tg") and _flags_with_prefix(day_g.flags, "tale_later.tg") == 0, "[④ 마감 있는 기본 이야기] 마감 날에 돌려보낸 뒤 flags %s (기대 tale_closed.tg)" % str(day_g.flags))
	day_g.next_day()
	_advance(day_g, 10, errs, "의뢰인G")
	# 마감이 있고 returns 1 · 뜸이 마감을 넘는 이야기: 첫 돌려보냄이 마감 날로 적히고, 그날 돌려보내면 닫힌다.
	var world_h := _world([_ret(_spec("th", "의뢰인H", 2, 5, ["end_h"], 2), 1, 9)])
	var day_h := _fresh(world_h)
	_advance(day_h, 2, errs)
	_run_day(day_h, ["의뢰인H"])
	_expect(errs, day_h.flags == PackedStringArray(["tale_later.th.5"]), "[④ 뜸이 마감을 넘음] 돌려보낸 뒤 flags %s (기대 [tale_later.th.5])" % str(day_h.flags))
	day_h.next_day()
	_advance(day_h, 5, errs, "의뢰인H")
	_meet(day_h, _names(day_h.data).find("의뢰인H"))
	_run_day(day_h, ["의뢰인H"])
	_expect(errs, day_h.flags.has("tale_closed.th") and _flags_with_prefix(day_h.flags, "tale_later.th") == 0, "[④ 뜸이 마감을 넘음] 마감 날에 돌려보낸 뒤 flags %s (기대 tale_closed.th)" % str(day_h.flags))
	# 마감이 있는 이야기(returns 1): 다시 올 날이 마감 날을 넘지 않고, 마감 날에 돌려보내면 닫힌다.
	var world_d := _world([_ret(_spec("td", "의뢰인D", 2, 6, ["end_d"], 2), 1)])
	var day_d := _fresh(world_d)
	_advance(day_d, 2, errs)
	_run_day(day_d, ["의뢰인D"])
	_expect(errs, day_d.flags == PackedStringArray(["tale_later.td.6"]), "[④ 마감] 돌려보낸 뒤 flags %s (기대 [tale_later.td.6] — 마감 날을 넘지 않는다)" % str(day_d.flags))
	day_d.next_day()
	_advance(day_d, 6, errs, "의뢰인D")
	_expect(errs, day_d.day_number == 6 and _names(day_d.data).has("의뢰인D"), "[④ 마감] 마감 날 줄 %s (기대 의뢰인D가 있다)" % str(_names(day_d.data)))
	var at := _names(day_d.data).find("의뢰인D")
	_meet(day_d, at)
	_expect(errs, day_d.tale_tag() == DayState.TaleTag.LAST_DAY and day_d.tale_decline_back_day() == -1, "[④ 마감] 마감 날의 꼬리표 %d · 다시 올 날 %d (기대 LAST_DAY · −1)" % [day_d.tale_tag(), day_d.tale_decline_back_day()])
	_run_day(day_d, ["의뢰인D"])
	_expect(errs, day_d.flags.has("tale_closed.td") and _flags_with_prefix(day_d.flags, "tale_later.td") == 0, "[④ 마감] 마감 날에 돌려보낸 뒤 flags %s (기대 tale_closed.td가 남고 tale_later 없음)" % str(day_d.flags))
	day_d.next_day()
	_advance(day_d, day_d.day_number + 8, errs, "의뢰인D")


## ⑤ 첫날의 폐점에 표시: 줄에 섰는데 못 만남 · 손님 수 밖 · 앞 플래그가 없어 줄에 서지 못함 · 거름 · 정산함 · 첫날이 아님.
func _check_first_day_marks(errs: Array[String]) -> void:
	# 줄에 섰는데 못 만남 + 손님 수 밖.
	var world_a := _world([_spec("te", "의뢰인E", 2, 0, [], 2, 2), _spec("tf", "의뢰인F", 2, 0, [], 2, 6)])
	var day := _fresh(world_a)
	_advance(day, 2, errs)
	_run_day(day, [], true)
	_expect(errs, day.flags.has("tale_missed.te") and day.flags.has("tale_missed.tf"), "[⑤ 못 만남 · 손님 수 밖] 폐점의 flags %s (기대 tale_missed.te · tale_missed.tf)" % str(day.flags))
	day.next_day()
	_expect(errs, _names(day.data)[1] == "의뢰인E", "[⑤ 다음 날 둘째] 3일차 줄 %s (기대 둘째가 의뢰인E)" % str(_names(day.data)))
	_run_day(day)
	_expect(errs, not day.flags.has("tale_missed.te") and day.flags.has("tale_missed.tf"), "[⑤ 맡아 정산하면 지움] flags %s (기대 te의 표시만 지워짐)" % str(day.flags))
	day.next_day()
	_expect(errs, _names(day.data)[1] == "의뢰인F", "[⑤] 4일차 줄 %s (기대 둘째가 의뢰인F)" % str(_names(day.data)))
	# 앞 플래그가 없어 줄에 서지 못함: 며칠 뒤 앞 이야기를 맡아 정산한 다음 아침에 둘째에 선다.
	var world_b := _world([_spec("tg", "의뢰인G", 2, 0, [], 2, 0, ["pre"]), _spec("tp", "의뢰인P", 4, 0, ["pre"], 4)])
	var day_b := _fresh(world_b)
	_advance(day_b, 2, errs)
	_expect(errs, not _names(day_b.data).has("의뢰인G"), "[⑤ 앞 플래그 없음] 2일차 줄에 의뢰인G가 있다")
	_run_day(day_b)
	_expect(errs, day_b.flags.has("tale_missed.tg"), "[⑤ 앞 플래그 없음] 폐점의 flags %s (기대 tale_missed.tg)" % str(day_b.flags))
	day_b.next_day()
	_advance(day_b, 4, errs, "의뢰인G")
	_run_day(day_b)
	_expect(errs, day_b.flags.has("pre") and day_b.flags.has("tale_missed.tg"), "[⑤ 앞 이야기] 4일차 뒤 flags %s (기대 pre)" % str(day_b.flags))
	day_b.next_day()
	_expect(errs, _names(day_b.data)[1] == "의뢰인G", "[⑤ 앞 플래그 없음] 5일차 줄 %s (기대 둘째가 의뢰인G)" % str(_names(day_b.data)))
	# excluded_flags의 글을 이미 가진 이야기: 표시 없음.
	var world_c := _world([_spec("th", "의뢰인H", 2, 0, [], 2, 0, [], ["end_x"])])
	var day_c := _fresh(world_c)
	day_c.restore(_morning(2, ["end_x"]))
	_run_day(day_c)
	_expect(errs, day_c.flags == PackedStringArray(["end_x"]), "[⑤ excluded] 폐점의 flags %s (기대 [end_x] 그대로)" % str(day_c.flags))
	# 맡아 정산한 이야기: 표시 없음.
	var world_d := _world([_spec("ti", "의뢰인I", 2, 0, [], 2)])
	var day_d := _fresh(world_d)
	_advance(day_d, 2, errs)
	_run_day(day_d)
	_expect(errs, _no_tale_flags(day_d.flags), "[⑤ 정산함] 맡아 정산했는데 flags %s" % str(day_d.flags))
	day_d.next_day()
	_advance(day_d, 6, errs, "의뢰인I")
	# 첫날이 아닌 날의 폐점에는 새 tale_missed가 서지 않는다(from_day 4인 이야기는 2 · 3일차의 폐점에 표시가 없다).
	var world_e := _world([_spec("tk", "의뢰인K", 4, 0, [], 0)])
	var day_e := _fresh(world_e)
	_advance(day_e, 2, errs)
	_run_day(day_e)
	_expect(errs, _no_tale_flags(day_e.flags), "[⑤ 첫날이 아님] 2일차 폐점에 표시 %s" % str(day_e.flags))
	day_e.next_day()
	_run_day(day_e)
	_expect(errs, _no_tale_flags(day_e.flags), "[⑤ 첫날이 아님] 3일차 폐점에 표시 %s" % str(day_e.flags))
	day_e.next_day()
	_run_day(day_e)
	_expect(errs, day_e.flags.has("tale_missed.tk"), "[⑤ 첫날] 4일차 폐점에 표시가 없다 %s" % str(day_e.flags))


## ⑥ 첫 판에서 다친 날에도 둘째 자리의 다시 온 손님은 만난다 ⑦ 되풀이 손님을 돌려보내면 표시가 없다.
func _check_hurt_and_regulars(errs: Array[String]) -> void:
	var world := _world([_ret(_spec("ta", "의뢰인A", 2, 0, ["end_a"], 2), 1)])
	var day := _fresh(world)
	_advance(day, 2, errs)
	_run_day(day, ["의뢰인A"])
	day.next_day()
	_advance(day, 9, errs, "의뢰인A")
	_expect(errs, _names(day.data)[1] == "의뢰인A", "[⑥] 9일차 줄 %s (기대 둘째가 의뢰인A)" % str(_names(day.data)))
	day.accept()
	day.finish_duel(_lost())
	_expect(errs, day.last_result()["injured"] and int(day.last_result()["duel_cost"]) == 1 and day.duels_left() == 1, "[⑥] 첫 판의 부상 %s · 남은 결투 %d (기대 다침 · 1 · 1)" % [str(day.last_result().get("duel_cost")), day.duels_left()])
	day.proceed()
	_expect(errs, day.phase == DayState.Phase.COUNTER and day.current_commission().client_name == "의뢰인A", "[⑥] 다친 날에 둘째 자리의 다시 온 손님을 못 만남")
	day.accept()
	day.finish_duel(_calm())
	_expect(errs, day.flags.has("end_a") and _flags_with_prefix(day.flags, "tale_later.ta") == 0, "[⑥] 만난 뒤 flags %s (기대 end_a, 표시 없음)" % str(day.flags))
	# ⑦ 이미 한 이야기가 목록에 다시 적힌 것(되풀이 손님)과 평범한 손님을 돌려보내도 표시가 없다.
	var world_r := _world([_spec("ta", "의뢰인A", 2, 0, ["end_a"], 2)])
	var day_r := _fresh(world_r)
	day_r.restore(_morning(2, ["end_a"]))
	_expect(errs, day_r.current_commission().client_name == "의뢰인A" and day_r.tale_tag() == DayState.TaleTag.NONE and day_r.tale_decline_back_day() == 0, "[⑦] 이미 한 이야기가 되풀이 손님이 아님(꼬리표 %d · 다시 올 날 %d)" % [day_r.tale_tag(), day_r.tale_decline_back_day()])
	day_r.decline()
	_expect(errs, day_r.flags == PackedStringArray(["end_a"]), "[⑦] 되풀이 손님을 돌려보냈더니 flags %s" % str(day_r.flags))
	day_r.decline()
	_expect(errs, day_r.flags == PackedStringArray(["end_a"]), "[⑦] 평범한 손님을 돌려보냈더니 flags %s" % str(day_r.flags))


## ⑧ 값 0: ①~⑦의 어느 걸음에도 tale_ 표시가 없고 줄은 for_flags만 거친 것과 같다.
func _check_off(errs: Array[String]) -> void:
	var world := _world([_spec("ta", "의뢰인A", 2, 0, ["end_a"], 2), _spec("tc", "의뢰인C", 2, 0, ["end_c"], 0), _spec("te", "의뢰인E", 3, 0, [], 3, 2)], 0)
	var schedule: DaySchedule = world["schedule"]
	var day := _fresh(world)
	for n in range(1, 13):
		var morning := day.flags.duplicate()
		var want := _names(schedule.day_for(day.day_number).for_flags(morning))
		_expect(errs, _names(day.data) == want, "[⑧ 값 0] %d일차 줄 %s (기대 for_flags만 거친 %s)" % [day.day_number, str(_names(day.data)), str(want)])
		_expect(errs, day.tale_tag() == DayState.TaleTag.NONE and day.tale_decline_back_day() == 0, "[⑧ 값 0] %d일차의 꼬리표 · 다시 올 날이 있다" % day.day_number)
		_run_day(day, ["의뢰인A", "의뢰인C", "의뢰인E"], n == 3)
		_expect(errs, _no_tale_flags(day.flags), "[⑧ 값 0] %d일차 뒤 flags %s에 tale_ 표시" % [n, str(day.flags)])
		_expect(errs, int(day.closing_summary().get("tales_waiting", -1)) == 0, "[⑧ 값 0] %d일차의 tales_waiting %s (기대 0)" % [n, str(day.closing_summary().get("tales_waiting"))])
		day.next_day()
	# 꺼짐은 옛 규칙 그대로다: tale_closed를 가진 저장을 되살려도 줄이 for_flags만 거친 것과 같다(결정 1283).
	var shut := _fresh(world)
	shut.restore(_morning(2, ["tale_closed.ta"]))
	var shut_want := _names(schedule.day_for(2).for_flags(PackedStringArray(["tale_closed.ta"])))
	_expect(errs, _names(shut.data) == shut_want and shut_want.has("의뢰인A"), "[⑧ 값 0 · 닫힌 표시] 2일차 줄 %s (기대 for_flags만 거친 %s)" % [str(_names(shut.data)), str(shut_want)])


## ⑨ 손님 수 ⑩ 저장 ⑪ tales_waiting ⑫ 흥정의 주사위.
func _check_counts_and_save(errs: Array[String]) -> void:
	var world := _world([_ret(_spec("ta", "의뢰인A", 2, 0, ["end_a"], 2), 2), _spec("tc", "의뢰인C", 2, 0, ["end_c"], 0), _spec("tz", "의뢰인Z", 20, 0, ["end_z"], 0)])
	var schedule: DaySchedule = world["schedule"]
	var rules: EconomyRules = world["rules"]
	var day := _fresh(world)
	for n in range(1, 11):
		var base := schedule.day_for(day.day_number).for_flags(day.flags)
		var want_count := ReputationRules.guest_count(base.commissions.size(), base.base_guests, 0, rules.duels_per_day)
		_expect(errs, day.commission_count() == want_count, "[⑨] %d일차의 손님 수 %d (기대 바탕의 %d)" % [day.day_number, day.commission_count(), want_count])
		if day.day_number == 9:
			# ⑫ 다시 온 손님의 흥정 주사위는 그 날 그 순번의 값이다.
			var dice := RandomNumberGenerator.new()
			dice.seed = day.dice_seed * 1000003 + day.day_number * 1009 + 1
			_meet(day, 1)
			_expect(errs, day.current_commission().client_name == "의뢰인A" and day.haggle_roll() == dice.randi_range(0, 99) and day.haggle_roll() == day.haggle_roll(), "[⑫] 다시 온 손님의 haggle_roll이 그 순번의 값이 아님")
		_run_day(day, ["의뢰인A"] if n != 10 else [])
		if n == 2:
			# ⑪ 2일차 폐점: 돌려보낸 ta와 못 만난 tc(둘 다 기다린다). 아직 서지 않은 tz는 세지 않는다.
			_expect(errs, int(day.closing_summary()["tales_waiting"]) == 2, "[⑪] 2일차의 tales_waiting %d (기대 2)" % int(day.closing_summary()["tales_waiting"]))
			# ⑩ 폐점의 저장: 열쇠 일곱 · flags에 표시.
			var closed := day.saved_state()
			_expect(errs, closed.size() == 7 and closed.has("flags") and (closed["flags"] as Array).has("tale_later.ta.9"), "[⑩] 폐점의 저장 %s (기대 열쇠 일곱 · flags에 tale_later.ta.9)" % str(closed))
			var loaded: Variant = JSON.parse_string(JSON.stringify(closed))
			var tomorrow := _names(day.tomorrow_data())
			var back := _fresh(world)
			_expect(errs, loaded is Dictionary and back.restore(loaded) and _names(back.data) == tomorrow, "[⑩] JSON을 지나 되돌린 3일차의 줄 %s (기대 %s)" % [str(_names(back.data)), str(tomorrow)])
		if n == 3:
			_expect(errs, int(day.closing_summary()["tales_waiting"]) == 1, "[⑪] 3일차의 tales_waiting %d (기대 1 — tc는 맡아 정산했다)" % int(day.closing_summary()["tales_waiting"]))
		# ⑨ 내일의 손님 수와 줄이 내일 아침의 것과 같다.
		var tomorrow_guests := day.tomorrow_guests()
		var tomorrow_names := _names(day.tomorrow_data())
		day.next_day()
		_expect(errs, tomorrow_guests == day.commission_count() and tomorrow_names == _names(day.data), "[⑨] %d일차 폐점의 내일 손님 수 %d · 줄 %s가 내일 아침의 %d · %s와 다름" % [n, tomorrow_guests, str(tomorrow_names), day.commission_count(), str(_names(day.data))])
	# ⑩ 카운터 중에는 빈 사전.
	var mid := _fresh(world)
	var scratch: Array[String] = []
	_advance(mid, 2, scratch)
	mid.decline()
	_expect(errs, mid.phase == DayState.Phase.COUNTER and mid.saved_state().is_empty(), "[⑩] 하루 중의 저장이 빈 사전이 아님")
	# 하루 중에 닫은 것은 저장되지 않아 그만두면 그날 아침으로 돌아간다: 아침의 저장으로 다시 연 2일차에는 그가 첫째에 선다.
	var plain_world := _world([_spec("ta", "의뢰인A", 2, 0, ["end_a"], 2)])
	var plain_mid := _fresh(plain_world)
	plain_mid.restore(_morning(2, []))
	plain_mid.decline()
	_expect(errs, plain_mid.flags.has("tale_closed.ta") and plain_mid.phase == DayState.Phase.COUNTER and plain_mid.saved_state().is_empty(), "[⑩ 닫음] 하루 중에 닫은 표시 %s · 저장 %s (기대 메모리에만 있고 저장은 빈 사전)" % [str(plain_mid.flags), str(plain_mid.saved_state())])
	var plain_back := _fresh(plain_world)
	_expect(errs, plain_back.restore(_morning(2, [])) and plain_back.current_commission().client_name == "의뢰인A" and _no_tale_flags(plain_back.flags), "[⑩ 닫음] 그날 아침의 저장으로 되돌린 2일차 첫 손님이 의뢰인A가 아니거나 표시가 남음")


## ⑬ 짝 자리: 짝 쪽을 맡아 정산해도 목록의 의뢰(이야기)의 표시가 지워지고, 짝 자리에서 돌려보내면 목록의 의뢰의 id로 표시가 선다.
func _check_pair_seat(errs: Array[String]) -> void:
	var world := _world([_ret(_spec("tp", "의뢰인P", 2, 0, ["end_p"], 2, 0, [], ["end_p", "end_q"], "의뢰인Q", ["end_q"]), 1)])
	var day := _fresh(world)
	_advance(day, 2, errs)
	_expect(errs, day.switch_side() and day.current_commission().client_name == "의뢰인Q", "[⑬] 짝 쪽으로 옮기지 못함")
	_expect(errs, day.tale_decline_back_day() == 9, "[⑬] 짝 자리에서의 다시 올 날 %d (기대 9 — 목록의 의뢰로 찾는다)" % day.tale_decline_back_day())
	day.decline()
	_expect(errs, day.flags.has("tale_later.tp.9"), "[⑬] 짝 자리에서 돌려보냈는데 flags %s (기대 tale_later.tp.9)" % str(day.flags))
	_run_day(day)
	day.next_day()
	_advance(day, 9, errs, "의뢰인P")
	_expect(errs, _names(day.data)[1] == "의뢰인P", "[⑬] 9일차 줄 %s (기대 둘째가 의뢰인P)" % str(_names(day.data)))
	_meet(day, 1)
	_expect(errs, day.switch_side() and day.current_commission().client_name == "의뢰인Q", "[⑬] 9일차에 짝 쪽으로 옮기지 못함")
	day.accept()
	day.finish_duel(_calm())
	_expect(errs, day.flags.has("end_q") and _flags_with_prefix(day.flags, "tale_later.tp") == 0, "[⑬] 짝 쪽을 정산한 뒤 flags %s (기대 end_q, tale_later.tp 없음)" % str(day.flags))
	day.proceed()
	_run_day(day)
	day.next_day()
	_advance(day, day.day_number + 5, errs, "의뢰인P")
	# 기본 짝 이야기: 짝 쪽 말을 듣다 둘 다 돌려보내면 목록의 의뢰의 id로 닫히고 뒤의 날에 없다(결정 1285).
	var plain_world := _world([_spec("tp", "의뢰인P", 2, 0, ["end_p"], 2, 0, [], ["end_p", "end_q"], "의뢰인Q", ["end_q"])])
	_list_on(plain_world, _tale_commission(plain_world, 0), [9])
	var plain_day := _fresh(plain_world)
	_advance(plain_day, 2, errs)
	_expect(errs, plain_day.switch_side() and plain_day.current_commission().client_name == "의뢰인Q" and plain_day.tale_decline_back_day() == -1, "[⑬ 기본 짝] 짝 쪽에서의 다시 올 날 %d (기대 −1 — 닫힌다)" % plain_day.tale_decline_back_day())
	plain_day.decline()
	_expect(errs, plain_day.flags.has("tale_closed.tp") and _flags_with_prefix(plain_day.flags, "tale_later.tp") == 0, "[⑬ 기본 짝] 짝 자리에서 돌려보냈는데 flags %s (기대 tale_closed.tp)" % str(plain_day.flags))
	_run_day(plain_day)
	plain_day.next_day()
	_advance(plain_day, 12, errs, "의뢰인P")


## ⑭ 마감 날의 첫째 끼우기에 밀려 줄 밖으로 나간 그날의 이야기는 폐점에서 표시가 서고 다음 날 둘째에 선다.
func _check_deadline_squeeze(errs: Array[String]) -> void:
	var world := _world([_ret(_spec("m", "의뢰인M", 2, 5, ["end_m"], 2), 1), _spec("e0", "의뢰인E0", 5, 0, [], 5, 0),
		_spec("e1", "의뢰인E1", 5, 0, [], 5, 1), _spec("e2", "의뢰인E2", 5, 0, [], 5, 2)])
	var day := _fresh(world)
	_advance(day, 2, errs)
	_run_day(day, ["의뢰인M"])
	_expect(errs, day.flags.has("tale_later.m.5"), "[⑭] 2일차에 돌려보낸 뒤 flags %s (기대 tale_later.m.5 — 마감 날을 넘지 않는다)" % str(day.flags))
	day.next_day()
	_advance(day, 5, errs, "의뢰인M")
	_expect(errs, _names(day.data).slice(0, 4) == PackedStringArray(["의뢰인M", "의뢰인E0", "의뢰인E1", "의뢰인E2"]), "[⑭] 마감 날의 줄 %s (기대 의뢰인M이 첫째에 끼고 E2가 넷째)" % str(_names(day.data)))
	_expect(errs, day.tale_tag() == DayState.TaleTag.LAST_DAY, "[⑭] 마감 날 첫 손님의 꼬리표 %d (기대 LAST_DAY)" % day.tale_tag())
	_run_day(day)
	_expect(errs, day.flags.has("end_m") and day.flags.has("tale_missed.e2") and not day.flags.has("tale_missed.e0") and not day.flags.has("tale_missed.e1"), "[⑭] 마감 날 뒤 flags %s (기대 end_m · tale_missed.e2만)" % str(day.flags))
	day.next_day()
	_expect(errs, _names(day.data)[1] == "의뢰인E2", "[⑭] 6일차 줄 %s (기대 둘째가 의뢰인E2)" % str(_names(day.data)))


# ================================================================ T308

func _real_day() -> DayState:
	return DayState.new(load(Session.ECONOMY_PATH) as EconomyRules, load(Session.DAY_PATH) as DayData,
		load(Session.CATALOG_PATH) as UpgradeCatalog, load(Session.SCHEDULE_PATH) as DaySchedule,
		load(Session.REPUTATION_PATH) as ReputationRules)


## T308의 바탕: 옛 14일(OLD14). 같은 일정을 쥔 채 DayState를 짓는다 — 실제 일정이 길어져도 T308의 날 수 · 줄이 그대로다.
func _old14_schedule() -> DaySchedule:
	if _old14 == null:
		_old14 = Old14.schedule()
	return _old14


func _old14_day() -> DayState:
	return DayState.new(load(Session.ECONOMY_PATH) as EconomyRules, load(Session.DAY_PATH) as DayData,
		load(Session.CATALOG_PATH) as UpgradeCatalog, _old14_schedule(), load(Session.REPUTATION_PATH) as ReputationRules)


func _real_morning(day_number: int, flags_value: Array) -> DayState:
	var day := _real_day()
	day.restore(_morning(day_number, flags_value))
	return day


func _stem(commission: Commission) -> String:
	return commission.resource_path.get_file().get_basename() if commission != null else ""


func _hurts_first(mode: int, day_number: int) -> bool:
	if mode == MODE_HURT_ALL:
		return true
	return mode == MODE_HURT_6_7 and (day_number == 6 or day_number == 7)


## 하루를 길에 따라 치른다. 돌려주는 것: 만난 의뢰 · 이야기 손님과의 일(돌려보냄 / 맡음).
func _play(day: DayState, mode: int, day_number: int, ctx: Dictionary) -> Dictionary:
	var schedule := day.schedule
	var met: Array[String] = []
	var tags: Array[int] = []
	var events: Array[Dictionary] = []
	var fought := false
	var guard := 0
	while day.phase != DayState.Phase.CLOSING and guard < 60:
		guard += 1
		if day.phase == DayState.Phase.COUNTER:
			var listed := day.data.commissions[day.index]
			met.append(_stem(listed))
			tags.append(day.tale_tag())
			var tale := TaleLine.find(schedule.tales, listed)
			var unfinished := tale != null and TaleLine.is_unfinished(tale, day.flags, day_number)
			var decline := false
			if unfinished:
				var id := String(tale.id)
				if mode == MODE_DECLINE_ALWAYS:
					decline = true
				elif mode == MODE_DECLINE_ONCE and not (ctx["once"] as Dictionary).has(id):
					decline = true
					(ctx["once"] as Dictionary)[id] = true
				events.append({"id": id, "kind": "decline" if decline else "accept"})
			if decline:
				day.decline()
			else:
				day.accept()
				day.finish_duel(_lost() if _hurts_first(mode, day_number) and not fought else _calm())
				fought = true
		elif day.phase == DayState.Phase.SETTLEMENT:
			day.proceed()
		else:
			break
	return {"met": met, "events": events, "tags": tags}


## 줄의 앞 duels자리에 든 이야기의 id.
func _tale_ids_in_front(data: DayData, tales: Array, duels: int) -> PackedStringArray:
	var out := PackedStringArray()
	for i in mini(duels, data.commissions.size()):
		var tale := TaleLine.find(tales, data.commissions[i])
		if tale != null:
			out.append(String(tale.id))
	return out


## 지은 줄의 앞 duels자리에 들었는데 바탕의 앞 duels자리에는 없던 이야기 = 오늘 규칙이 끼운 것.
func _inserted_ids(base: DayData, built: DayData, tales: Array, duels: int) -> PackedStringArray:
	var in_base := _tale_ids_in_front(base, tales, duels)
	var out := PackedStringArray()
	for id in _tale_ids_in_front(built, tales, duels):
		if not in_base.has(id):
			out.append(id)
	return out


## 한 줄에 두 번 나오는 의뢰인의 이름(짝의 이름 포함). 바탕에 이미 있던 겹침과 견주려고 따로 센다.
func _client_dups(data: DayData) -> Dictionary:
	var seen := {}
	var dups := {}
	for commission in data.commissions:
		var names: Array[String] = [commission.client_name]
		if commission.partner != null:
			names.append(commission.partner.client_name)
		for client in names:
			if seen.has(client):
				dups[client] = true
			seen[client] = true
	return dups


## (바)의 줄에 대한 불변식. 어긋난 곳의 글을 돌려준다.
func _line_faults(day_number: int, base: DayData, built: DayData, morning: PackedStringArray, tales: Array, duels: int, per_day: int,
		count: int, base_count: int) -> Array[String]:
	var faults: Array[String] = []
	var inserted := _inserted_ids(base, built, tales, duels)
	if inserted.size() > per_day:
		faults.append("끼운 이야기 %s가 하루 %d를 넘음" % [str(inserted), per_day])
	if built.commissions[0] != base.commissions[0] and not TaleLine.same(built.commissions[0], base.commissions[0]):
		faults.append("첫째 자리가 바탕의 첫째가 아님")
	var base_dups := _client_dups(base)
	for client in _client_dups(built):
		if not base_dups.has(client):
			faults.append("같은 의뢰인 %s가 둘" % client)
	for i in mini(duels, base.commissions.size()):
		var tale := TaleLine.find(tales, base.commissions[i])
		if tale == null or not TaleLine.is_unfinished(tale, morning, day_number):
			continue
		var kept := false
		for k in mini(duels, built.commissions.size()):
			if TaleLine.same(built.commissions[k], base.commissions[i]):
				kept = true
		if not kept:
			faults.append("바탕의 %d째의 아직 안 한 이야기 %s가 지은 줄의 앞 %d자리 밖" % [i + 1, String(tale.id), duels])
	if base.base_guests > 0:
		# R13g: 기억 판이 걸러져 바탕의 목록이 손님 수 목표보다 짧은 날(base_count가 목록 길이)에는 끼운 이야기가 목록을 길게 해 손님이 끼운 수까지 는다.
		var list_capped := base.commissions.size() == base_count
		if count != base_count and not (list_capped and count > base_count and count <= base_count + inserted.size()):
			faults.append("손님 수 %d가 바탕의 %d와 다름" % [count, base_count])
	elif count < base_count or count > base_count + 1:
		faults.append("손님 수 %d가 바탕의 %d(+1까지)를 벗어남" % [count, base_count])
	return faults


func _reward_sum(data: DayData, count: int) -> int:
	var total := 0
	for i in mini(count, data.commissions.size()):
		total += data.commissions[i].base_reward
	return total


func _front_field(data: DayData, day_number: int, count: int) -> String:
	var parts: Array[String] = []
	for i in mini(count, data.commissions.size()):
		var commission := data.commissions[i]
		var opponent := commission.opponent
		var opp_text := "-"
		var tier := 0
		if opponent != null:
			opp_text = opponent.resource_path.get_file().get_basename()
			tier = opponent.tier_for_day(day_number) + 1
		parts.append("%s/%s/%d" % [_stem(commission), opp_text, tier])
	return "|".join(parts)


## 길 하나를 걷는다. days_total일 동안 날마다 저장(JSON)을 지나 다음 아침을 연다. 걸음마다 TALE WALK 줄을 찍는다.
func _walk(mode: int, days_total: int, errs: Array[String]) -> Dictionary:
	var schedule := _old14_schedule()
	var economy := load(Session.ECONOMY_PATH) as EconomyRules
	var reputation := load(Session.REPUTATION_PATH) as ReputationRules
	var duels := economy.duels_per_day
	var label: String = MODE_LABELS[mode]
	var rows: Array[Dictionary] = []
	var flags_value: Array = []
	var ctx := {"once": {}}
	for n in range(1, days_total + 1):
		var day := _old14_day()
		if not day.restore(_morning(n, flags_value)):
			errs.append("[%s] %d일차 아침의 저장을 읽지 못함" % [label, n])
			break
		var morning := PackedStringArray(flags_value)
		var base := TaleLine.base_for(schedule.day_for(n).for_flags(morning), schedule.tales, morning, n)
		var built := day.data
		var count := day.commission_count()
		var base_count := ReputationRules.guest_count(base.commissions.size(), base.base_guests,
			reputation.guest_change(reputation.stars(day.reputation)) if day.has_reputation() else 0, duels)
		var faults := _line_faults(n, base, built, morning, schedule.tales, duels, economy.tale_returns_per_day, count, base_count)
		var inserted := _inserted_ids(base, built, schedule.tales, duels)
		var closed_ids := PackedStringArray()
		for tale in schedule.tales:
			if TaleLine.is_closed(morning, tale.id):
				closed_ids.append(String(tale.id))
		var played := _play(day, mode, n, ctx)
		if day.results.size() > duels:
			faults.append("치른 결투 %d가 %d를 넘음" % [day.results.size(), duels])
		var waiting := int(day.closing_summary().get("tales_waiting", -1))
		var saved := day.saved_state()
		if saved.is_empty():
			errs.append("[%s] %d일차 폐점의 저장이 비어 있다" % [label, n])
			break
		var loaded: Variant = JSON.parse_string(JSON.stringify(saved))
		flags_value = (loaded as Dictionary).get("flags", []) if loaded is Dictionary else []
		var row := {"day": n, "morning": morning, "base_stems": _stems(base), "built_stems": _stems(built), "inserted": inserted,
			"events": played["events"], "met": played["met"], "tags": played["tags"], "faults": faults, "after": PackedStringArray(flags_value),
			"waiting": waiting, "results": day.results.size()}
		rows.append(row)
		print("TALE WALK %s,%d,%s,%s,%d,%d:%d,%s,%s" % [label, n, _front_field(built, n, 3), "|".join(inserted) if not inserted.is_empty() else "-",
			waiting, _reward_sum(built, 3), _reward_sum(base, 3), "|".join(_stems(built)), "|".join(closed_ids) if not closed_ids.is_empty() else "-"])
	return {"rows": rows, "flags": flags_value, "next_day": days_total + 1}


## 걷기의 끝 아침에 설 수 있는데 아직 안 한 이야기의 id.
func _remaining(walked: Dictionary) -> PackedStringArray:
	var schedule := _old14_schedule()
	var flags := PackedStringArray(walked["flags"])
	var out := PackedStringArray()
	for tale in schedule.tales:
		# 장의 이야기는 장 표시가 세운다(계획 066) — 이 걷기의 "열하나" 셈에 넣지 않는다.
		if tale.chapter == &"":
			if TaleLine.is_unfinished(tale, flags, int(walked["next_day"])):
				out.append(String(tale.id))
	return out


## 걷기를 laps(바퀴 수) 가운데 처음으로 열하나가 끝나는 바퀴 수로 한다. 끝나지 않으면 마지막 걷기와 남은 것을 돌려준다.
func _walk_until_done(mode: int, lap_options: Array, errs: Array[String]) -> Dictionary:
	var schedule := _old14_schedule()
	var walked := {}
	for laps: int in lap_options:
		walked = _walk(mode, laps * schedule.days.size(), errs)
		walked["laps"] = laps
		walked["remaining"] = _remaining(walked)
		if (walked["remaining"] as PackedStringArray).is_empty():
			break
	return walked


func _faults_of(errs: Array[String], label: String, walked: Dictionary) -> void:
	for row: Dictionary in walked["rows"]:
		for fault: String in row["faults"]:
			errs.append("[(바) %s %d일차] %s" % [label, int(row["day"]), fault])


func t308_walk() -> String:
	var errs: Array[String] = []
	var schedule := _old14_schedule()
	var wait := (load(Session.ECONOMY_PATH) as EconomyRules).tale_decline_wait_days
	var laps_note := {}
	# (가) 제때: 두 바퀴 내내 줄이 지금의 목록과 같은 차례이고, 끼운 것 · 꼬리표 · tale_ 표시가 없다.
	var ontime := _walk(MODE_ONTIME, 2 * schedule.days.size(), errs)
	for row: Dictionary in ontime["rows"]:
		var n := int(row["day"])
		var want := _stems(schedule.day_for(n).for_flags(row["morning"]))
		_expect(errs, row["built_stems"] == want, "[(가) %d일차] 줄 %s (기대 for_flags만 거친 %s)" % [n, str(row["built_stems"]), str(want)])
		_expect(errs, (row["inserted"] as PackedStringArray).is_empty(), "[(가) %d일차] 끼운 이야기 %s" % [n, str(row["inserted"])])
		_expect(errs, _no_tale_flags(row["morning"]) and _no_tale_flags(row["after"]), "[(가) %d일차] flags에 tale_ 표시 %s" % [n, str(row["after"])])
		for event: Dictionary in row["events"]:
			_expect(errs, event["kind"] == "accept", "[(가) %d일차] 제때인데 돌려보낸 이야기가 있다" % n)
		for tag: int in row["tags"]:
			_expect(errs, tag == DayState.TaleTag.NONE, "[(가) %d일차] 꼬리표 %d가 있다 (기대 모든 손님에서 없음)" % [n, tag])
	_expect(errs, ontime["rows"].size() == 2 * schedule.days.size(), "[(가)] 걸은 날 %d (기대 %d)" % [ontime["rows"].size(), 2 * schedule.days.size()])
	# (나) 6일차 부상(T304 (가)의 길): 7일차의 줄이 본보기 첫 줄이고, 7일차에도 첫 손님에서 다쳐도 넬라를 맡아 washer_done이 남는다.
	var hurt := _walk(MODE_HURT_6_7, 2 * schedule.days.size(), errs)
	_faults_of(errs, "hurt67", hurt)
	var rows := hurt["rows"] as Array
	if rows.size() >= 8:
		var seventh: Dictionary = rows[6]
		var front := (seventh["built_stems"] as PackedStringArray).slice(0, 5)
		# R13g: 이 걷기가 1~6일차에 맡은 emilio.first_taken · clara.feather_taken(· 사본 · ines.fair_taken)이 7일차의 first_blood · feather_cut · 사본 · ines_fair를 걸러 noble_baker가 둘째로 올라오고, 넬라(washer_ledger)는 그 뒤 첫 자리에 끼워진다.
		_expect(errs, front == PackedStringArray(["after_hatter", "noble_baker", "washer_ledger", "first_blood_poor", "throw_bet"]), "[(나) 7일차] 앞 다섯 %s (기대 본보기 첫 줄)" % str(front))
		_expect(errs, (seventh["base_stems"] as PackedStringArray).slice(0, 5) == PackedStringArray(["after_hatter", "noble_baker", "first_blood_poor", "throw_bet", "first_blood_usurer"]), "[(나) 7일차] 바탕의 앞 다섯 %s (기대 본보기 첫 줄)" % str((seventh["base_stems"] as PackedStringArray).slice(0, 5)))
		for flag in ["tomaso_helped", "sparred_master", "sided_hatter", "dunned_master"]:
			_expect(errs, (seventh["morning"] as PackedStringArray).has(flag), "[(나) 7일차] 아침의 flags에 %s가 없다 %s" % [flag, str(seventh["morning"])])
		_expect(errs, (seventh["inserted"] as PackedStringArray) == PackedStringArray(["washer_ledger"]), "[(나) 7일차] 끼운 이야기 %s (기대 washer_ledger)" % str(seventh["inserted"]))
		# R13g(메인의 결정): first_blood가 빠져 noble_baker가 둘째로 오르고 넬라가 셋째로 밀려, 둘만 치르는 7일차에는 못 만나고 8일차에 다시 선다(못 만난 이야기는 다시 선다).
		_expect(errs, seventh["met"] == ["after_hatter", "noble_baker"] and not (seventh["after"] as PackedStringArray).has("washer_done"), "[(나) 7일차] 만난 이야기 %s · flags %s (기대 after_hatter · noble_baker만, washer_done 없음)" % [str(seventh["met"]), str(seventh["after"])])
		var eighth: Dictionary = rows[7]
		# 손 셈(R13g): 7일차에 못 만난 washer_ledger 하나가 8일차에 다시 서고, 8일차는 day_08이라 둘째가 그날의 이야기 return_hatter(지키는 자리)다 — 넬라는 셋째에 선다.
		_expect(errs, (eighth["inserted"] as PackedStringArray) == PackedStringArray(["washer_ledger"]), "[(나) 8일차] 끼운 이야기 %s (손 셈: 7일차에 못 만난 washer_ledger 하나)" % str(eighth["inserted"]))
		_expect(errs, (eighth["built_stems"] as PackedStringArray).slice(0, 3) == PackedStringArray(["spice_armband", "return_hatter", "washer_ledger"]), "[(나) 8일차] 앞 셋 %s (손 셈: spice_armband · return_hatter · washer_ledger)" % str((eighth["built_stems"] as PackedStringArray).slice(0, 3)))
		_expect(errs, (eighth["met"] as Array).has("washer_ledger") and (eighth["after"] as PackedStringArray).has("washer_done"), "[(나) 8일차] 넬라를 맡아 washer_done이 남아야 함 (만난 %s · flags %s)" % [str(eighth["met"]), str(eighth["after"])])
	else:
		errs.append("[(나)] 걸은 날이 %d뿐" % rows.size())
	# (다) 날마다 첫 판 부상(두 바퀴): 열하나가 모두 끝나거나 설 수 없는 갈래다.
	var all_hurt := _walk_until_done(MODE_HURT_ALL, [2, 3], errs)
	_faults_of(errs, "hurtall", all_hurt)
	laps_note["hurtall"] = all_hurt["laps"]
	_expect(errs, (all_hurt["remaining"] as PackedStringArray).is_empty(), "[(다) 날마다 첫 판 부상] %d바퀴 뒤에도 아직 안 한 이야기 %s" % [all_hurt["laps"], str(all_hurt["remaining"])])
	# (라) 이야기 손님을 처음 만날 때 한 번씩 돌려보냄: 기본 이야기는 닫히고, 토마소만 이야기의 뜸 뒤에 다시 서서 맡으면 끝난다(독촉 · 뒷이야기는 서지 않는다).
	var once := _walk_until_done(MODE_DECLINE_ONCE, [3, 4], errs)
	_faults_of(errs, "declineonce", once)
	laps_note["declineonce"] = once["laps"]
	_expect(errs, (once["remaining"] as PackedStringArray).is_empty(), "[(라) 한 번씩 돌려보냄] %d바퀴 뒤에도 아직 안 한 이야기 %s" % [once["laps"], str(once["remaining"])])
	_check_remeet(errs, "declineonce", once, wait)
	# (마) 이야기 손님을 만날 때마다 돌려보냄(세 바퀴): 토마소까지 닫혀 첫 바퀴 뒤로는 줄에 이야기가 없다.
	var always := _walk(MODE_DECLINE_ALWAYS, 3 * schedule.days.size(), errs)
	_faults_of(errs, "declinealways", always)
	_check_always(errs, always)
	# (자) 이야기를 모두 닫은 가게에서도 날마다 손님이 하루의 결투 수 이상 온다.
	_check_all_closed(errs)
	# (사) 실제 일정의 모든 날 · 플래그 갈래에서 둘째~D째에 되풀이 손님이 없는 날이 이틀 이어지지 않는다.
	_check_slot_alternation(errs)
	# (아) 본보기 둘째 · 셋째 줄(그리고 제때의 6일차).
	_check_samples(errs)
	print("TALE WALK laps,%s" % str(laps_note))
	return _ok(errs)


## (라) 돌려보낸 기본 이야기는 닫혀 그 뒤 어느 날의 지은 줄에도 없다(그날 for_flags만 거친 목록에 적혀 있어도). 더 찾아오는 이야기는 돌려보낸 날 + 이야기의 뜸에 다시 서서 맡는다.
func _check_remeet(errs: Array[String], label: String, walked: Dictionary, wait: int) -> void:
	var schedule := _old14_schedule()
	var tales := {}
	for tale in schedule.tales:
		tales[String(tale.id)] = tale
	var pending := {}
	var closed_on := {}
	var declined_ids := {}
	var declined := 0
	for row: Dictionary in walked["rows"]:
		var n := int(row["day"])
		for closed_id: String in closed_on:
			var stem := _stem((tales[closed_id] as TaleData).commission)
			_expect(errs, not (row["built_stems"] as PackedStringArray).has(stem), "[(라) %s] %d일차 줄에 %d일차에 닫은 %s(%s)가 있다 %s" % [label, n, int(closed_on[closed_id]), closed_id, stem, str(row["built_stems"])])
		for event: Dictionary in row["events"]:
			var id := String(event["id"])
			if tales.has(id) and (tales[id] as TaleData).chapter != &"":
				continue
			if pending.has(id):
				var tale := tales[id] as TaleData
				var back := tale.decline_wait_days if tale.decline_wait_days > 0 else wait
				var due := int(pending[id]) + back
				# 마감이 있는 이야기는 마감 날을 넘지 않고, 더 찾아올 횟수가 없으면 마감 날에 한 번 온다(TaleLine.decline_back_day).
				if tale.until_day > 0:
					due = mini(due, tale.until_day) if tale.decline_returns > 0 else tale.until_day
				_expect(errs, n == due, "[(라) %s] %s를 %d일차에 돌려보냈는데 %d일차에 다시 섬 (기대 %d일차 — 이야기의 뜸 · 마감)" % [label, id, int(pending[id]), n, due])
				pending.erase(id)
			if event["kind"] == "decline":
				declined += 1
				# 마감 있는 이야기를 마감 전에 돌려보낸 것은 닫히지 않는다(마감 날에 한 번 더). 마감 날의 돌려보냄은 닫힌다.
				if not ((tales[id] as TaleData).until_day > 0 and n < (tales[id] as TaleData).until_day):
					declined_ids[id] = true
				if TaleLine.is_closed(row["after"], StringName(id)):
					closed_on[id] = n
					_expect(errs, _flags_with_prefix(row["after"], "tale_later.%s." % id) == 0 and not (row["after"] as PackedStringArray).has("tale_missed.%s" % id), "[(라) %s] %d일차에 닫은 %s의 tale_later · tale_missed가 남음 %s" % [label, n, id, str(row["after"])])
				else:
					pending[id] = n
	for id: String in declined_ids:
		if (tales[id] as TaleData).decline_returns == 0:
			_expect(errs, closed_on.has(id), "[(라) %s] 기본 이야기 %s를 돌려보냈는데 닫히지 않음" % [label, id])
	_expect(errs, pending.is_empty(), "[(라) %s] 돌려보냈다가 다시 서지 않은 이야기 %s" % [label, str(pending.keys())])
	_expect(errs, declined >= 5 and closed_on.size() >= 5, "[(라) %s] 돌려보낸 이야기 %d · 닫힌 이야기 %d (기대 닫힌 것 5 이상이라 걷기가 뜻을 지킴)" % [label, declined, closed_on.size()])
	_expect(errs, PackedStringArray(walked["flags"]).has("tomaso_helped"), "[(라) %s] 토마소가 다시 서서 맡혔는데 tomaso_helped가 없다 %s" % [label, str(walked["flags"])])


## (마) 만날 때마다 돌려보냄: 첫 바퀴 뒤로는 어느 줄에도 이야기의 의뢰가 없고, 규칙이 끼운 것이 없고, 끝에 tale_later · tale_missed · 아직 안 한 이야기가 없다.
func _check_always(errs: Array[String], walked: Dictionary) -> void:
	var schedule := _old14_schedule()
	var lap := schedule.days.size()
	var declined := 0
	var closed_on := {}
	for row: Dictionary in walked["rows"]:
		var n := int(row["day"])
		# 규칙이 끼우는 것은 마감 날에 다시 온 마감 있는 이야기뿐이다(그 날 = 그 이야기의 until_day). 그 밖에 돌려보낸 것은 닫혀 다시 서지 않는다.
		for inserted_id: String in row["inserted"]:
			var inserted_tale: TaleData = null
			for tale in schedule.tales:
				if String(tale.id) == inserted_id:
					inserted_tale = tale
			_expect(errs, inserted_tale != null and inserted_tale.until_day > 0 and n == inserted_tale.until_day, "[(마) %d일차] 규칙이 끼운 이야기 %s (기대 마감 날의 마감 있는 이야기뿐)" % [n, inserted_id])
		if n > lap:
			for tale in schedule.tales:
				if tale.chapter != &"":
					continue
				_expect(errs, not (row["built_stems"] as PackedStringArray).has(_stem(tale.commission)),"[(마) %d일차] 첫 바퀴 뒤의 줄에 이야기 %s의 의뢰가 있다 %s" % [n, String(tale.id), str(row["built_stems"])])
		for event: Dictionary in row["events"]:
			if event["kind"] == "decline":
				declined += 1
				if TaleLine.is_closed(row["after"], StringName(String(event["id"]))):
					closed_on[String(event["id"])] = n
	_expect(errs, declined >= 7, "[(마)] 돌려보낸 이야기 %d (기대 7 이상 — 설 수 있는 이야기를 거듭 돌려보냄)" % declined)
	var flags := PackedStringArray(walked["flags"])
	# 결정 2223: 앞 이야기가 다 닫힌 가게에 장 밖 이야기의 tale_missed는 남지 않는다(이 걷기는 돌려보내기를 거듭한다).
	var stray_missed: Array[String] = []
	for tale in schedule.tales:
		if tale.chapter == &"" and flags.has(TaleLine.MISSED_PREFIX + String(tale.id)):
			stray_missed.append(String(tale.id))
	_expect(errs, _flags_with_prefix(flags, "tale_later.") == 0 and stray_missed.is_empty(), "[(마)] 끝의 flags에 tale_later가 남거나 장 밖 이야기의 tale_missed가 남음 %s (flags %s)" % [str(stray_missed), str(flags)])
	_expect(errs, (_remaining(walked) as PackedStringArray).is_empty(), "[(마)] 끝에 아직 안 한 이야기가 있다 %s (flags %s)" % [str(_remaining(walked)), str(flags)])
	_expect(errs, closed_on.has("first_blood_poor"), "[(마)] 늘 돌려보내면 토마소도 닫혀야 한다 (닫힌 %s)" % str(closed_on.keys()))


## 한 줄의 둘째~D째 자리가 모두 지키는 자리(아직 안 한 이야기)라 끼울 데가 없는가.
func _no_slot(day_data: DayData, tales: Array, flags: PackedStringArray, day_number: int, duels: int) -> bool:
	if day_data.commissions.size() <= 1:
		return false
	for s in range(1, mini(duels, day_data.commissions.size())):
		var tale := TaleLine.find(tales, day_data.commissions[s])
		if tale == null or not TaleLine.is_unfinished(tale, flags, day_number):
			return false
	return true


func _check_slot_alternation(errs: Array[String]) -> void:
	var schedule := _old14_schedule()
	var duels := (load(Session.ECONOMY_PATH) as EconomyRules).duels_per_day
	var days := schedule.days.size()
	for flag_value: Array in _flag_sets():
		var flags := PackedStringArray(flag_value)
		var closed: Array[bool] = []
		for n in range(1, days + 1):
			closed.append(_no_slot(schedule.day_for(n).for_flags(flags), schedule.tales, flags, n, duels))
		for i in days:
			# `closed`는 days.size()로, index_for는 빈 칸을 뺀 자리로 센다 — 실제 일정에 빈 칸이 없다는 전제
			var next_i := schedule.index_for(i + 2)
			_expect(errs, not (closed[i] and closed[next_i]), "[(사)] 플래그 %s에서 %d일차와 %d일차 모두 둘째~%d째가 이야기라 끼울 데가 없다" % [str(flags), i + 1, next_i + 1, duels])


## (자) 이야기를 모두 닫은 가게: 모든 플래그 갈래 · 모든 날 · 모든 별에서 줄에 이야기의 의뢰가 없고 손님 수가 하루의 결투 수 이상이다(결정 1283).
## 날 수 · 이야기 수를 박지 않아 2주차 목록에도 그대로 돈다.
func _check_all_closed(errs: Array[String]) -> void:
	var schedule := _old14_schedule()
	var duels := (load(Session.ECONOMY_PATH) as EconomyRules).duels_per_day
	var reputation := load(Session.REPUTATION_PATH) as ReputationRules
	var closed_flags: Array = []
	for tale in schedule.tales:
		closed_flags.append("tale_closed.%s" % String(tale.id))
	var reps: Array = [0]
	for threshold in reputation.star_thresholds:
		reps.append(int(threshold))
	var faults: Array[String] = []
	for flag_value: Array in _flag_sets():
		var flags_value: Array = flag_value + closed_flags
		for n in range(1, 2 * schedule.days.size() + 1):
			for rep: int in reps:
				var morning := _morning(n, flags_value)
				morning["reputation"] = rep
				var day := _old14_day()
				if not day.restore(morning):
					faults.append("%d일차 · 평판 %d · 플래그 %s 아침의 저장을 읽지 못함" % [n, rep, str(flag_value)])
					continue
				if day.commission_count() < duels or day.data.commissions.size() < duels:
					faults.append("%d일차 · 평판 %d · 플래그 %s: 손님 수 %d · 줄 %d (기대 결투 수 %d 이상)" % [n, rep, str(flag_value), day.commission_count(), day.data.commissions.size(), duels])
				for commission in day.data.commissions:
					var tale := TaleLine.find(schedule.tales, commission)
					if tale != null:
						faults.append("%d일차 · 평판 %d · 플래그 %s: 닫은 이야기 %s의 의뢰가 줄에 있다" % [n, rep, str(flag_value), String(tale.id)])
	for fault in faults.slice(0, 5):
		errs.append("[(자) 모두 닫은 가게] %s" % fault)
	if faults.size() > 5:
		errs.append("[(자) 모두 닫은 가게] 그 밖에 %d건" % (faults.size() - 5))


func _front_stems(day: DayState, count: int) -> PackedStringArray:
	return _stems(day.data).slice(0, count)


func _check_samples(errs: Array[String]) -> void:
	var schedule := _old14_schedule()
	var rule_wait := (load(Session.ECONOMY_PATH) as EconomyRules).tale_decline_wait_days
	var toma: TaleData = null
	for tale in schedule.tales:
		if String(tale.id) == "first_blood_poor":
			toma = tale
	if toma == null:
		errs.append("[(아)] 이야기 first_blood_poor가 없다")
		return
	# 값은 이야기의 칸에서 읽는다. 본보기의 줄(5일차 둘째)은 뜸 3에 묶여 있어 그 값을 바꾸면 함께 고친다(결정 1290).
	var back := toma.from_day + (toma.decline_wait_days if toma.decline_wait_days > 0 else rule_wait)
	var waiting_flags := ["tale_later.first_blood_poor.%d" % back]
	# 첫 줄: 2일차에 토마소를 돌려보낸 4일차 — 3일차 목록에는 토마소가 없어 4일차에서 본다. 기다리는 토마소는 목록의 넷째 자리에서도 빠진다(R13i).
	var fourth := _real_morning(4, waiting_flags)
	var want_fourth := PackedStringArray(["spar", "feather_cut", "first_blood", "throw_bet", "first_blood_usurer"])
	_expect(errs, _front_stems(fourth, 5) == want_fourth, "[(아) 첫 줄] 4일차 앞 다섯 %s (기대 %s)" % [str(_front_stems(fourth, 5)), str(want_fourth)])
	_expect(errs, not _stems(fourth.data).has("first_blood_poor"), "[(아) 첫 줄] 4일차 줄에 기다리는 토마소가 있다 %s" % str(_stems(fourth.data)))
	# 둘째 줄: 5일차(뜸 뒤) — 목록의 둘째 자리에 그대로 서고 꼬리표가 "돌려보냈던 손님"이며 돌려보내면 닫힌다.
	var fifth := _real_morning(5, waiting_flags + ["sparred_master"])
	var want_fifth := PackedStringArray(["court_beehive", "rival_milliner", "first_blood_poor", "first_blood", "throw_bet"])
	_expect(errs, back == 5 and _front_stems(fifth, 5) == want_fifth, "[(아) 둘째 줄] 5일차 앞 다섯 %s · 다시 올 날 %d (기대 %s · 5)" % [str(_front_stems(fifth, 5)), back, str(want_fifth)])
	# R13i: 토마소는 셋째 자리(0부터 2) — 앞 둘을 맡아 그 앞에 선다.
	_meet(fifth, 2)
	_expect(errs, fifth.current_commission().client_name == toma.commission.client_name and fifth.tale_tag() == DayState.TaleTag.PUT_OFF and fifth.tale_decline_back_day() == -1 and fifth.tale_returns_left() == 0, "[(아) 둘째 줄] 5일차 둘째의 꼬리표 %d · 다시 올 날 %d · 남은 횟수 %d (기대 PUT_OFF · −1 · 0 — 닫힌다)" % [fifth.tale_tag(), fifth.tale_decline_back_day(), fifth.tale_returns_left()])
	# 셋째 줄: 토마소를 닫은 9일차 — 9일차는 day_09라 토마소는 목록에 적혀 있지 않고 첫 손님은 그날의 이야기 도전장이다(계획 059).
	var ninth_flags := ["tale_closed.first_blood_poor", "sparred_master", "sided_hatter", "dunned_master", "baker_helped"]
	var ninth := _real_morning(9, ninth_flags)
	var want_ninth := PackedStringArray(["proxy_challenge", "master_sweep", "milliner_hold", "first_blood_usurer", "throw_bet"])
	_expect(errs, _front_stems(ninth, 5) == want_ninth, "[(아) 셋째 줄] 9일차 앞 다섯 %s (기대 %s)" % [str(_front_stems(ninth, 5)), str(want_ninth)])
	_expect(errs, ninth.tale_tag() == DayState.TaleTag.NONE and not _stems(ninth.data).has("first_blood_poor"), "[(아) 셋째 줄] 9일차 첫 손님의 꼬리표 %d · 줄 %s (기대 없음 · 토마소 없음)" % [ninth.tale_tag(), str(_stems(ninth.data))])
	# 제때의 6일차: 바탕 그대로.
	var sixth := _real_morning(6, ["tomaso_helped", "sparred_master"])
	var want_sixth := PackedStringArray(["pair_hatter", "dun_master", "washer_ledger", "first_blood", "throw_bet"])
	_expect(errs, _front_stems(sixth, 5) == want_sixth, "[(아) 제때의 6일차] 앞 다섯 %s (기대 바탕 그대로 %s)" % [str(_front_stems(sixth, 5)), str(want_sixth)])


# ================================================================ T309

## 손으로 만든 하루: 목록 전부가 오는 날 하나이고, 목록의 한 의뢰가 첫날(1일차)의 이야기다.
func _tiny_day(items: Array, tale_index := 0, injury := true) -> DayState:
	var data := _data_of(items)
	var tale := _tale("tiny", items[tale_index] as Commission, 1, 0)
	var days: Array[DayData] = [data]
	var tales: Array[TaleData] = [tale]
	var schedule := DaySchedule.new()
	schedule.days = days
	schedule.tales = tales
	var rules := _rules(1, 7, 3)
	if not injury:
		rules.injury_duel_cost_by_day = PackedInt32Array()
	return DayState.new(rules, data, null, schedule, null)


func _spawn(path: String, day: DayState) -> Node:
	var screen: Node = (load(path) as PackedScene).instantiate()
	screen.set("day", day)
	_tree.root.add_child(screen)
	return screen


func _label(screen: Node, node_name: String) -> Label:
	return screen.find_child(node_name, true, false) as Label


func _head_label(counter: Node) -> Label:
	var head := counter.find_child("PanelHead", true, false)
	return head.get_child(0) as Label if head != null else null


func _text_width(label: Label, text: String, font_size: int) -> float:
	return label.get_theme_font("font").get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, font_size).x


## 글이 실제로 놓이는 자리(오른쪽 맞춤은 오른쪽 끝에서 잰다 — 동기 테스트라 줄바꿈 글은 놓이기 전이다).
func _note_rect(node: Control) -> Rect2:
	if node is Label:
		var label := node as Label
		var width := _text_width(label, label.text, label.get_theme_font_size("font_size"))
		var left := label.position.x
		if label.horizontal_alignment == HORIZONTAL_ALIGNMENT_RIGHT:
			left = label.position.x + label.size.x - width
		return Rect2(left, label.position.y, width, label.get_minimum_size().y)
	return Rect2(node.position, node.size)


## 카운터의 글 상자들이 서로 겹치지 않고 화면 안인가(조건 ②).
func _boxes_ok(errs: Array[String], counter: Node, tag: String) -> void:
	var boxes: Dictionary = {}
	for node_name in ["TaleNote", "AcceptNote", "DeclineNote", "QuitNote", "Proceed", "Decline", "Quit", "Haggle", "SwitchSide"]:
		var node := counter.find_child(node_name, true, false) as Control
		if node != null:
			boxes[node_name] = _note_rect(node)
	_expect(errs, boxes.has("TaleNote"), "%s TaleNote가 없다" % tag)
	var names := boxes.keys()
	for i in names.size():
		var rect: Rect2 = boxes[names[i]]
		_expect(errs, SCREEN.encloses(rect), "%s %s의 상자 %s가 화면 밖" % [tag, names[i], str(rect)])
		for j in range(i + 1, names.size()):
			_expect(errs, not rect.intersects(boxes[names[j]]), "%s %s %s와 %s %s가 겹침" % [tag, names[i], str(rect), names[j], str(boxes[names[j]])])


## 지금 손님이 client가 될 때까지 앞 손님을 맡아 정산한다.
func _to_client(day: DayState, client: String) -> bool:
	var guard := 0
	while day.phase == DayState.Phase.COUNTER and day.current_commission().client_name != client and guard < 10:
		guard += 1
		_meet(day, 1)
	return day.phase == DayState.Phase.COUNTER and day.current_commission().client_name == client


## 말풍선 머리의 글과 TaleNote의 글을 읽는다. note_want가 빈 글이면 TaleNote가 없어야 한다.
func _check_counter(errs: Array[String], tag: String, day: DayState, head_want: String, note_want: String) -> Node:
	var counter := _spawn(Session.COUNTER_PATH, day)
	var head := _head_label(counter)
	_expect(errs, head != null and head.text == head_want, "%s 머리 줄 '%s' (기대 '%s')" % [tag, head.text if head != null else "없음", head_want])
	var note := _label(counter, "TaleNote")
	if note_want == "":
		_expect(errs, note == null, "%s TaleNote가 있다 '%s'" % [tag, note.text if note != null else ""])
	else:
		_expect(errs, note != null and note.text == note_want, "%s TaleNote '%s' (기대 '%s')" % [tag, note.text if note != null else "없음", note_want])
		_expect(errs, note != null and note.get_theme_color("font_color") == Ui.ON_WOOD, "%s TaleNote가 양피지 색이 아니다(조건 ②)" % tag)
	return counter


func t309_screens() -> String:
	var errs: Array[String] = []
	_check_counter_tags(errs)
	_check_head_width(errs)
	_check_note_boxes(errs)
	_check_closing_line(errs)
	_check_screens_off(errs)
	_check_r03_texts(errs)
	return _ok(errs)


## 꼬리표 셋과 없음, TaleNote의 글 넷과 없음.
func _check_counter_tags(errs: Array[String]) -> void:
	var wait := _rules().tale_decline_wait_days
	# 첫날의 이야기: 꼬리표 없음, TaleNote는 있다(기본 이야기는 돌려보내면 닫힌다). 되풀이 손님: 둘 다 없음.
	var world := _world([_spec("ta", "의뢰인A", 2, 0, ["end_a"], 2)])
	var day := _fresh(world)
	_run_day(day)
	day.next_day()
	var counter := _check_counter(errs, "[첫날의 이야기]", day, "의뢰인A", Counter.TALE_NOTE_CLOSE)
	_expect(errs, day.tale_decline_back_day() == -1, "[첫날의 이야기] 다시 올 날 %d (기대 −1 — 닫힌다)" % day.tale_decline_back_day())
	counter.free()
	_meet(day, 1)
	counter = _check_counter(errs, "[되풀이 손님]", day, day.current_commission().client_name, "")
	counter.free()
	# 더 찾아오는 이야기의 첫날: returns 1이면 "한 번 더", 2면 "앞으로 2번"(1주차에는 없다 — 칸이 허락하는 값의 글).
	world = _world([_ret(_spec("ta", "의뢰인A", 2, 0, ["end_a"], 2), 1)])
	day = _fresh(world)
	_run_day(day)
	day.next_day()
	counter = _check_counter(errs, "[첫날 · returns 1]", day, "의뢰인A", Counter.TALE_NOTE_ONCE % (2 + wait))
	counter.free()
	world = _world([_ret(_spec("ta", "의뢰인A", 2, 0, ["end_a"], 2), 2)])
	day = _fresh(world)
	_run_day(day)
	day.next_day()
	counter = _check_counter(errs, "[첫날 · returns 2]", day, "의뢰인A", Counter.TALE_NOTE_MORE % [2 + wait, 2])
	counter.free()
	# 오늘 규칙이 끼운 손님: 다시 온 손님. 첫날(2일차)은 목록의 몫이라 규칙은 그다음 날부터 끼운다(결정 1223).
	world = _world([_spec("ta", "의뢰인A", 2, 0, ["end_a"], 0)])
	day = _fresh(world)
	for _n in 2:
		_run_day(day)
		day.next_day()
	_expect(errs, _to_client(day, "의뢰인A"), "[다시 온 손님] 3일차 줄에 의뢰인A가 없다 %s" % str(_names(day.data)))
	counter = _check_counter(errs, "[다시 온 손님]", day, "의뢰인A" + Counter.TALE_TAG_RETURNED, Counter.TALE_NOTE_CLOSE)
	counter.free()
	# 돌려보냈던 손님: 목록의 제자리에 섰어도(9일차의 목록) 규칙이 끼운 자리에서도 붙는다. 한 번 더 오는 이야기는 "한 번 더", 마지막 차례는 닫힘의 글이다.
	for home in [9, 0]:
		world = _world([_ret(_spec("ta", "의뢰인A", 2, 0, ["end_a"], home), 2)])
		day = _fresh(world)
		day.restore(_morning(9, ["tale_later.ta.9"]))
		_expect(errs, _to_client(day, "의뢰인A"), "[돌려보냈던 손님 %d] 9일차 줄에 의뢰인A가 없다 %s" % [home, str(_names(day.data))])
		counter = _check_counter(errs, "[돌려보냈던 손님 %d · returns 2]" % home, day, "의뢰인A" + Counter.TALE_TAG_PUT_OFF, Counter.TALE_NOTE_ONCE % (9 + wait))
		counter.free()
		world = _world([_ret(_spec("ta", "의뢰인A", 2, 0, ["end_a"], home), 1)])
		day = _fresh(world)
		day.restore(_morning(9, ["tale_later.ta.9"]))
		_expect(errs, _to_client(day, "의뢰인A"), "[돌려보냈던 손님 %d · returns 1] 9일차 줄에 의뢰인A가 없다 %s" % [home, str(_names(day.data))])
		counter = _check_counter(errs, "[돌려보냈던 손님 %d · returns 1]" % home, day, "의뢰인A" + Counter.TALE_TAG_PUT_OFF, Counter.TALE_NOTE_CLOSE)
		counter.free()
	# 마감 날: 꼬리표가 돌려보냈던 표시보다 앞서고, TaleNote는 끝이라고 말한다.
	for flag_list in [[], ["tale_later.ta.4"]]:
		world = _world([_spec("ta", "의뢰인A", 2, 4, ["end_a"], 0)])
		day = _fresh(world)
		day.restore(_morning(4, flag_list))
		_expect(errs, _to_client(day, "의뢰인A"), "[마감 날 %s] 4일차 줄에 의뢰인A가 없다 %s" % [str(flag_list), str(_names(day.data))])
		counter = _check_counter(errs, "[마감 날 %s]" % str(flag_list), day, "의뢰인A" + Counter.TALE_TAG_LAST_DAY, Counter.TALE_NOTE_LAST)
		_expect(errs, day.tale_decline_back_day() == -1, "[마감 날] 다시 올 날 %d (기대 −1)" % day.tale_decline_back_day())
		counter.free()
	# 마감 전의 마감 있는 이야기(결정 1289 — 판 R3e-5): 횟수가 없어도 "마감 날(4)에 한 번 더", 횟수가 둘이어도 같은 글이다.
	for returns in [0, 2]:
		world = _world([_ret(_spec("ta", "의뢰인A", 2, 4, ["end_a"], 0), returns)])
		day = _fresh(world)
		day.restore(_morning(3, ["tale_later.ta.3"]))
		_expect(errs, _to_client(day, "의뢰인A"), "[마감 전 · returns %d] 3일차 줄에 의뢰인A가 없다 %s" % [returns, str(_names(day.data))])
		counter = _check_counter(errs, "[마감 전 · returns %d]" % returns, day, "의뢰인A" + Counter.TALE_TAG_PUT_OFF, Counter.TALE_NOTE_ONCE % 4)
		counter.free()
	# 이미 한 이야기(끝 플래그가 있다): 목록의 제자리에 서도 꼬리표 · TaleNote 없음.
	world = _world([_spec("ta", "의뢰인A", 2, 0, ["end_a"], 9)])
	day = _fresh(world)
	day.restore(_morning(9, ["end_a"]))
	_expect(errs, _to_client(day, "의뢰인A"), "[이미 한 이야기] 9일차 줄에 의뢰인A가 없다")
	counter = _check_counter(errs, "[이미 한 이야기]", day, "의뢰인A", "")
	counter.free()
	# 실제 규칙과 일정: 2일차의 첫 손님(토마소)은 이야기라 TaleNote가 서고 글의 날 · 횟수는 이야기의 칸에서 읽는다(결정 1290).
	var real_wait := (load(Session.ECONOMY_PATH) as EconomyRules).tale_decline_wait_days
	var real := _real_morning(2, [])
	var real_tale := TaleLine.find((load(Session.SCHEDULE_PATH) as DaySchedule).tales, real.data.commissions[0])
	counter = _spawn(Session.COUNTER_PATH, real)
	var note := _label(counter, "TaleNote")
	_expect(errs, real_tale != null, "[실제 2일차] 첫 손님이 이야기가 아니다")
	if real_tale != null:
		var real_back := 2 + (real_tale.decline_wait_days if real_tale.decline_wait_days > 0 else real_wait)
		var want := Counter.TALE_NOTE_CLOSE
		if real_tale.decline_returns == 1:
			want = Counter.TALE_NOTE_ONCE % real_back
		elif real_tale.decline_returns >= 2:
			want = Counter.TALE_NOTE_MORE % [real_back, real_tale.decline_returns]
		_expect(errs, note != null and note.text == want, "[실제 2일차] TaleNote '%s' (기대 '%s')" % [note.text if note != null else "없음", want])
	counter.free()


## 조건 ①: 가장 긴 이름 + 가장 긴 꼬리표가 말풍선의 글 칸 안에 한 줄이다.
func _check_head_width(errs: Array[String]) -> void:
	var world := _world([_spec("ta", "의뢰인A", 2, 0, ["end_a"], 9)])
	var day := _fresh(world)
	day.restore(_morning(9, ["tale_later.ta.9"]))
	var counter := _spawn(Session.COUNTER_PATH, day)
	var head := _head_label(counter)
	if head == null:
		errs.append("[조건 ①] 머리 줄이 없다")
		counter.free()
		return
	var font_size := head.get_theme_font_size("font_size")
	var longest := ""
	for commission in CommissionLibrary.load_tree(COMMISSION_DIR):
		var names: Array[String] = [commission.client_name]
		if commission.partner != null:
			names.append(commission.partner.client_name)
		for name_text in names:
			if _text_width(head, name_text, font_size) > _text_width(head, longest, font_size):
				longest = name_text
	var worst := 0.0
	for tail in [Counter.TALE_TAG_RETURNED, Counter.TALE_TAG_PUT_OFF, Counter.TALE_TAG_LAST_DAY]:
		worst = maxf(worst, _text_width(head, longest + String(tail), font_size))
	_expect(errs, worst <= LEDGER_TEXT_WIDTH, "[조건 ①] 가장 긴 머리 줄(%s + 꼬리표) 너비 %.0f가 글 칸 %.0f보다 넓다" % [longest, worst, LEDGER_TEXT_WIDTH])
	_expect(errs, head.get_minimum_size().x <= LEDGER_TEXT_WIDTH, "[조건 ①] 지금 머리 줄 너비 %.0f가 글 칸 %.0f보다 넓다" % [head.get_minimum_size().x, LEDGER_TEXT_WIDTH])
	counter.free()


## 조건 ②: TaleNote가 DeclineNote · AcceptNote · QuitNote · 버튼과 겹치지 않고 화면 안이다. 세 자리 날 · 함께 서는 자리.
func _check_note_boxes(errs: Array[String]) -> void:
	# DeclineNote와 AcceptNote와 TaleNote가 함께 선다(문밖 둘 · 결투 셋).
	var day := _tiny_day([_fixed("의뢰인A", ["end_a"]), _fixed("R2"), _fixed("R3")])
	var counter := _spawn(Session.COUNTER_PATH, day)
	_expect(errs, _label(counter, "DeclineNote") != null and _label(counter, "AcceptNote") != null, "[함께 서는 자리] DeclineNote · AcceptNote 중 하나가 없다")
	_boxes_ok(errs, counter, "[세 줄이 함께]")
	counter.free()
	# DeclineNote만 함께 서는 자리(손님 하나).
	day = _tiny_day([_fixed("의뢰인A", ["end_a"])], 0, false)
	counter = _spawn(Session.COUNTER_PATH, day)
	_expect(errs, _label(counter, "DeclineNote") != null, "[DeclineNote 곁] DeclineNote가 없다")
	_boxes_ok(errs, counter, "[DeclineNote 곁]")
	counter.free()
	# 세 자리 날(다시 온 손님과 마감 날).
	var world := _world([_ret(_spec("ta", "의뢰인A", 2, 120, ["end_a"], 0), 1)])
	day = _fresh(world)
	day.restore(_morning(110, []))
	_expect(errs, _to_client(day, "의뢰인A"), "[세 자리 날] 줄에 의뢰인A가 없다")
	counter = _spawn(Session.COUNTER_PATH, day)
	_boxes_ok(errs, counter, "[세 자리 날 · 다시 온 손님]")
	var note := _label(counter, "TaleNote")
	_expect(errs, note != null and note.text == Counter.TALE_NOTE_ONCE % 117, "[세 자리 날] TaleNote '%s' (기대 117일차)" % (note.text if note != null else "없음"))
	# 글 셋의 가장 긴 꼴(날 세 자리 · 횟수 두 자리)이 TaleNote의 상자 안에 한 줄이다.
	if note != null:
		var font_size := note.get_theme_font_size("font_size")
		for text: String in [Counter.TALE_NOTE_CLOSE, Counter.TALE_NOTE_ONCE % 999, Counter.TALE_NOTE_MORE % [999, 99], Counter.TALE_NOTE_LAST]:
			_expect(errs, _text_width(note, text, font_size) <= Counter.TALE_NOTE_RECT.size.x, "[세 자리 날] TaleNote 글 '%s'의 너비 %.0f가 상자 %.0f보다 넓다" % [text, _text_width(note, text, font_size), Counter.TALE_NOTE_RECT.size.x])
	counter.free()
	world = _world([_spec("ta", "의뢰인A", 2, 120, ["end_a"], 0)])
	day = _fresh(world)
	day.restore(_morning(120, []))
	_to_client(day, "의뢰인A")
	counter = _spawn(Session.COUNTER_PATH, day)
	_boxes_ok(errs, counter, "[세 자리 날 · 마감 날]")
	counter.free()


## 폐점의 ReturnLine: 수 · 자리 · 너비. 0이면 없다.
func _check_closing_line(errs: Array[String]) -> void:
	# ta는 돌려보내면 한 번 더 오고(returns 1) tb는 못 만난 채 남는다 — 둘 다 기다리니 2명. 돌려보내는 것은 A뿐이다(B는 목록에 없다).
	var world := _world([_ret(_spec("ta", "의뢰인A", 2, 0, ["end_a"], 2), 1), _spec("tb", "의뢰인B", 2, 0, ["end_b"], 0)])
	var day := _fresh(world)
	_run_day(day)
	day.next_day()
	_expect(errs, day.day_number == 2, "[폐점] 2일차가 아니다")
	_run_day(day, ["의뢰인A", "의뢰인B"])
	var waiting := int(day.closing_summary().get("tales_waiting", 0))
	_expect(errs, waiting == 2, "[폐점] tales_waiting %d (기대 2)" % waiting)
	var closing := _spawn(Session.CLOSING_PATH, day)
	var line := _label(closing, "ReturnLine")
	var book := closing.find_child("BookPanel", true, false)
	_expect(errs, line != null and line.text == Closing.RETURN_LINE % 2, "[폐점] ReturnLine '%s' (기대 '%s')" % [line.text if line != null else "없음", Closing.RETURN_LINE % 2])
	if line != null and book != null:
		_expect(errs, book.is_ancestor_of(line), "[폐점] ReturnLine이 장부 패널 안에 없다")
		_expect(errs, line.get_theme_color("font_color") == Ui.DIM, "[폐점] ReturnLine의 색이 DIM이 아니다")
		var before := line.get_parent().get_child(line.get_index() - 1)
		var want_before := "MissedLine" if _label(closing, "MissedLine") != null else "DeclinedNames"
		_expect(errs, String(before.name) == want_before, "[폐점] ReturnLine 앞의 줄 %s (기대 %s)" % [before.name, want_before])
		var text_width := Closing.BOOK_RECT.size.x - 44.0
		var font_size := line.get_theme_font_size("font_size")
		_expect(errs, _text_width(line, line.text, font_size) <= text_width, "[조건 ③] ReturnLine 너비가 글 칸 %.0f보다 넓다" % text_width)
		_expect(errs, _text_width(line, Closing.RETURN_LINE % 99, font_size) <= text_width, "[조건 ③] 두 자리 수의 ReturnLine이 글 칸 %.0f보다 넓다" % text_width)
	var missed := _label(closing, "MissedLine")
	_expect(errs, missed == null or missed.text.begins_with("만나지 못한 손님"), "[폐점] MissedLine이 그대로가 아니다 '%s'" % (missed.text if missed != null else ""))
	closing.free()
	# 둘 다 기본 이야기면 닫힌 A는 세지 않고 못 만난 B만 1명이다(ReturnLine이 있다).
	day = _fresh(_world([_spec("ta", "의뢰인A", 2, 0, ["end_a"], 2), _spec("tb", "의뢰인B", 2, 0, ["end_b"], 0)]))
	_run_day(day)
	day.next_day()
	_run_day(day, ["의뢰인A", "의뢰인B"])
	_expect(errs, int(day.closing_summary().get("tales_waiting", 0)) == 1 and day.flags.has("tale_closed.ta"), "[폐점 둘 다 기본] tales_waiting %s · flags %s (기대 1 · tale_closed.ta)" % [str(day.closing_summary().get("tales_waiting")), str(day.flags)])
	closing = _spawn(Session.CLOSING_PATH, day)
	line = _label(closing, "ReturnLine")
	_expect(errs, line != null and line.text == Closing.RETURN_LINE % 1, "[폐점 둘 다 기본] ReturnLine '%s' (기대 '%s')" % [line.text if line != null else "없음", Closing.RETURN_LINE % 1])
	closing.free()
	# 하나만 기다리면 1명. 돌려보낸 기본 이야기뿐이면 0명이고 한 명도 없으면 줄이 없다.
	day = _fresh(_world([_ret(_spec("ta", "의뢰인A", 2, 0, ["end_a"], 2), 1)]))
	_run_day(day)
	day.next_day()
	_run_day(day, ["의뢰인A"])
	closing = _spawn(Session.CLOSING_PATH, day)
	line = _label(closing, "ReturnLine")
	_expect(errs, line != null and line.text == Closing.RETURN_LINE % 1, "[폐점 1명] ReturnLine '%s'" % (line.text if line != null else "없음"))
	closing.free()
	day = _fresh(_world([_spec("ta", "의뢰인A", 2, 0, ["end_a"], 2)]))
	_run_day(day)
	day.next_day()
	_run_day(day, ["의뢰인A"])
	closing = _spawn(Session.CLOSING_PATH, day)
	_expect(errs, int(day.closing_summary().get("tales_waiting", -1)) == 0 and _label(closing, "ReturnLine") == null, "[폐점 돌려보낸 뒤 0명] 기본 이야기를 돌려보냈는데 ReturnLine이 있거나 tales_waiting가 0이 아니다")
	closing.free()
	day = _fresh(_world([_spec("ta", "의뢰인A", 2, 0, ["end_a"], 2)]))
	_run_day(day)
	closing = _spawn(Session.CLOSING_PATH, day)
	_expect(errs, _label(closing, "ReturnLine") == null, "[폐점 0명] ReturnLine이 있다")
	closing.free()


## 조건 ④: 값이 꺼져 있으면 새 글이 하나도 서지 않는다(카운터 머리도 그대로).
func _check_screens_off(errs: Array[String]) -> void:
	var world := _world([_spec("ta", "의뢰인A", 2, 0, ["end_a"], 2), _spec("tb", "의뢰인B", 2, 0, ["end_b"], 0)], 0)
	var day := _fresh(world)
	_run_day(day)
	day.next_day()
	var counter := _check_counter(errs, "[꺼짐 · 첫날의 이야기]", day, "의뢰인A", "")
	counter.free()
	_run_day(day, ["의뢰인A"])
	var closing := _spawn(Session.CLOSING_PATH, day)
	_expect(errs, _label(closing, "ReturnLine") == null and int(day.closing_summary().get("tales_waiting", -1)) == 0, "[꺼짐] 폐점에 ReturnLine이 있거나 tales_waiting가 0이 아니다")
	closing.free()
	# 이야기가 없는 일정도 같다.
	var plain_days: Array[DayData] = [_data_of([_fixed("의뢰인A", ["end_a"]), _fixed("R2"), _fixed("R3")])]
	var schedule := DaySchedule.new()
	schedule.days = plain_days
	day = DayState.new(_rules(1, 7, 3), plain_days[0], null, schedule, null)
	counter = _check_counter(errs, "[이야기 없는 일정]", day, "의뢰인A", "")
	counter.free()


## R03의 줄이 같은 화면에서 그대로다.
func _check_r03_texts(errs: Array[String]) -> void:
	var day := _tiny_day([_fixed("의뢰인A", ["end_a"]), _fixed("R2"), _fixed("R3")])
	var counter := _spawn(Session.COUNTER_PATH, day)
	var accept := _label(counter, "AcceptNote")
	var decline := _label(counter, "DeclineNote")
	_expect(errs, accept != null and accept.text == Counter.INJURY_RISK_NOTE, "[R03] AcceptNote '%s'" % (accept.text if accept != null else "없음"))
	_expect(errs, decline != null and decline.text == Counter.DECLINE_NOTE, "[R03] DeclineNote '%s'" % (decline.text if decline != null else "없음"))
	counter.free()
	var world := _world([_spec("ta", "의뢰인A", 2, 0, ["end_a"], 0)])
	day = _fresh(world)
	day.accept()
	day.finish_duel(_lost())
	day.proceed()
	counter = _spawn(Session.COUNTER_PATH, day)
	var injury := _label(counter, "InjuryNote")
	_expect(errs, injury != null and injury.text == Counter.INJURY_DONE_NOTE % day.duels_lost(), "[R03] InjuryNote '%s'" % (injury.text if injury != null else "없음"))
	_expect(errs, _label(counter, "TaleNote") == null, "[R03] 1일차의 되풀이 손님에게 TaleNote가 있다")
	counter.free()
