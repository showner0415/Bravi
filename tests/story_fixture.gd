extends RefCounted
## 시험용 장 다섯 · 이야기 · 의뢰를 코드로 짓는다(계획 065 결정 1593). 문턱 표는 두지 않는다 — 부르는 쪽이 넘긴다.
## 표의 꼴: {"ch1": {"min_reputation": 24, "min_done": 3, "min_day": 5, "gap_days": 0}, ... "ch5": {...}}.

const DT := preload("res://scripts/duel/duel_types.gd")

const OPPONENT_DIR := "res://data/opponents/"
## 장 1~3의 상대(아고스티노 · 코르넬리아 · 세라피나). 4 · 5장은 이름만 있는 상대다.
const OPPONENT_FILES := ["opponent_05.tres", "opponent_08.tres", "opponent_04.tres"]
const CHAPTER_IDS: Array[StringName] = [&"ch1", &"ch2", &"ch3", &"ch4", &"ch5"]
## 곁 이야기를 가진 장의 자리(2 · 3 · 4장).
const SIDE_AT: Array[int] = [1, 2, 3]
const KEY_RETURNS := 2
const KEY_WAIT := 2
const SIDE_WAIT := 2
const RETRY_LIMIT := 2
const RETRY_WAIT := 3
## 098 2775: 2막 시험용 장 여섯. 곁 표는 2756의 "+N"(장마다 곁 이야기의 chapter_wait_days), 11장만 다시 청함 2 · 사흘.
const ACT2_CHAPTER_IDS: Array[StringName] = [&"ch6", &"ch7", &"ch8", &"ch9", &"ch10", &"ch11"]
const ACT2_SIDE_WAITS := {"ch6": [2], "ch7": [2, 5], "ch8": [2], "ch9": [3], "ch10": [2], "ch11": []}
const ACT2_RETRY := {"limit": 2, "wait": 3}
## 200 3227: 3막 시험용 장 여섯(ch12~ch17). 곁은 3206의 "0~1"의 위 끝(ch12~ch16 하나씩, ch17 없음), 17장만 다시 청함 2 · 사흘 + 막간 제목(엔딩 판 = 17장의 막간 칸).
const ACT3_CHAPTER_IDS: Array[StringName] = [&"ch12", &"ch13", &"ch14", &"ch15", &"ch16", &"ch17"]
const ACT3_SIDE_WAITS := {"ch12": [2], "ch13": [2], "ch14": [2], "ch15": [2], "ch16": [2], "ch17": []}
const ACT3_RETRY := {"limit": 2, "wait": 3}
const ACT3_FINAL_TITLE := "시험 엔딩"


class FixedScore extends CommissionCondition:
	func evaluate(_record: DuelRecord) -> int:
		return 100


## 장 다섯. thresholds의 장 id마다 min_reputation · min_done · min_day · gap_days를 읽는다(없는 칸은 0). 5장만 retry_limit을 가진다.
static func chapters(thresholds: Dictionary) -> Array[StoryChapter]:
	var out: Array[StoryChapter] = []
	for i in CHAPTER_IDS.size():
		var id := CHAPTER_IDS[i]
		var row: Dictionary = thresholds.get(String(id), {})
		var chapter := StoryChapter.new()
		chapter.id = id
		chapter.title = "시험 %d장" % (i + 1)
		chapter.key_tale = StringName("key%d" % (i + 1))
		if SIDE_AT.has(i):
			chapter.side_tales.append(StringName("side%d" % (i + 1)))
		chapter.min_reputation = int(row.get("min_reputation", 0))
		chapter.min_done = int(row.get("min_done", 0))
		chapter.min_day = int(row.get("min_day", 0))
		chapter.gap_days = int(row.get("gap_days", 0))
		chapter.min_knots = int(row.get("min_knots", 0))
		chapter.latest_day = int(row.get("latest_day", 0))
		var needs: Array[StringName] = []
		for need in row.get("requires_knots", []):
			needs.append(StringName(String(need)))
		chapter.requires_knots = needs
		if i == CHAPTER_IDS.size() - 1:
			chapter.retry_limit = RETRY_LIMIT
			chapter.retry_wait_days = RETRY_WAIT
			chapter.retry_paragraphs = PackedStringArray(["한 번 졌다", "두 번 졌다"])
		out.append(chapter)
	return out


## 장의 이야기: 장마다 열쇠 하나, 곁은 SIDE_AT의 장에 하나. 5장은 곁이 없다(retry_limit이 있는 장 — 결정 1596 ⑤).
static func tales(chapter_list: Array[StoryChapter]) -> Array[TaleData]:
	var out: Array[TaleData] = []
	for i in chapter_list.size():
		var chapter := chapter_list[i]
		var key := _tale(chapter.key_tale, chapter.id, "의뢰인 %d" % (i + 1), _opponent(i))
		key.decline_returns = KEY_RETURNS
		key.decline_wait_days = KEY_WAIT
		out.append(key)
		for side_id in chapter.side_tales:
			var side := _tale(side_id, chapter.id, "곁 손님 %d" % (i + 1), null)
			side.chapter_wait_days = SIDE_WAIT
			side.decline_returns = 0
			out.append(side)
	return out


## 실제 일정이 장을 켜도 장 밖의 하루만 보는 테스트가 쓰는 사본: 날 · 되돌이 · chapter가 빈 이야기만 든다(계획 066 1628). 받은 일정은 고치지 않고 날 · 이야기 자원은 같은 객체다.
static func without_story(base: DaySchedule) -> DaySchedule:
	var built := DaySchedule.new()
	built.days.append_array(base.days)
	built.loop_from = base.loop_from
	for entry in base.tales:
		var tale := entry as TaleData
		if tale != null and tale.chapter == &"":
			built.tales.append(tale)
	return built


## 받아 주기(HoldCondition) 판의 끝난 기록: 막힘 blocks번, won이면 그 뒤 유효타로 이겨 CONDITION으로 끝나고 아니면 시간이 다 됐다. 공격 기록은 코어가 쓰는 칸을 다 채운다.
static func hold_record(blocks: int, won: bool) -> DuelRecord:
	var record := DuelRecord.new()
	var t := 1.0
	for i in blocks:
		record.add({"type": DuelRecord.STRIKE, "t": t, "result": DT.StrikeResult.BLOCKED, "braced": false})
		t += 1.0
	if won:
		record.add({"type": DuelRecord.ATTACK, "t": t, "result": DT.AttackResult.HIT, "direction": DT.Direction.CENTER, "height": DT.Height.MID,
			"part": DT.Part.TORSO, "distance": DT.Distance.ENGAGE, "pressed_distance": DT.Distance.ENGAGE, "opponent_posture": 0,
			"opponent_state": DT.OpponentState.STAGGER, "rash": false, "posture_gain": 0, "cells": 0, "dodged": false, "lunge": false})
	record.ended = true
	record.end_reason = DT.EndReason.CONDITION if won else DT.EndReason.TIME_UP
	record.elapsed = 60.0
	return record


## 기존 일정의 하루들과 장 밖의 이야기에 시험용 장을 더한 새 일정(받은 일정은 고치지 않는다).
static func schedule(base: DaySchedule, thresholds: Dictionary) -> DaySchedule:
	var built := without_story(base)
	var chapter_list := chapters(thresholds)
	built.chapters.append_array(chapter_list)
	built.tales.append_array(tales(chapter_list))
	return built


## 098 2775: 2막 시험용 장 여섯(새 자원, act = 2). gates는 chapters()의 표 꼴, knots는 {장 id: 연계 id 목록} — 있는 장만 requires_knots와 min_knots를 가진다.
static func act2_chapters(gates: Dictionary, knots: Dictionary) -> Array[StoryChapter]:
	var out: Array[StoryChapter] = []
	for i in ACT2_CHAPTER_IDS.size():
		var id := ACT2_CHAPTER_IDS[i]
		var row: Dictionary = gates.get(String(id), {})
		var chapter := StoryChapter.new()
		chapter.id = id
		chapter.act = 2
		chapter.title = "시험 %d장" % (i + 6)
		chapter.key_tale = StringName("key%d" % (i + 6))
		var waits: Array = ACT2_SIDE_WAITS.get(String(id), [])
		for k in waits.size():
			chapter.side_tales.append(StringName("side%d_%d" % [i + 6, k + 1]))
		chapter.min_reputation = int(row.get("min_reputation", 0))
		chapter.min_done = int(row.get("min_done", 0))
		chapter.min_day = int(row.get("min_day", 0))
		chapter.gap_days = int(row.get("gap_days", 0))
		chapter.latest_day = int(row.get("latest_day", 0))
		var needs: Array[StringName] = []
		for need in knots.get(String(id), []):
			needs.append(StringName(String(need)))
		chapter.requires_knots = needs
		chapter.min_knots = needs.size()
		if i == ACT2_CHAPTER_IDS.size() - 1:
			chapter.retry_limit = int(ACT2_RETRY["limit"])
			chapter.retry_wait_days = int(ACT2_RETRY["wait"])
			chapter.retry_paragraphs = PackedStringArray(["한 번 졌다", "두 번 졌다"])
		out.append(chapter)
	return out


## 098 2775: 2막 장의 이야기 — 장마다 열쇠 하나(이름만 있는 상대), 곁은 표의 칸마다 하나.
static func act2_tales(chapter_list: Array[StoryChapter]) -> Array[TaleData]:
	var out: Array[TaleData] = []
	for i in chapter_list.size():
		var chapter := chapter_list[i]
		var key := _tale(chapter.key_tale, chapter.id, "의뢰인 %d" % (i + 6), OpponentData.new())
		key.decline_returns = KEY_RETURNS
		key.decline_wait_days = KEY_WAIT
		out.append(key)
		var waits: Array = ACT2_SIDE_WAITS.get(String(chapter.id), [])
		for k in chapter.side_tales.size():
			var side := _tale(chapter.side_tales[k], chapter.id, "곁 손님 %d" % (i + 6), null)
			side.chapter_wait_days = int(waits[k])
			side.decline_returns = 0
			out.append(side)
	return out


## 098 2775 · 2811: 받은 일정(실제 일정) 뒤에 2막 시험용 장 여섯(실제 2막 장의 수만큼 앞에서 뺀 나머지)을 붙인 새 일정. days · news는 같은 객체, 장 · 이야기는 새 목록(받은 것은 고치지 않는다).
static func with_act2(base: DaySchedule, gates: Dictionary, knots: Dictionary) -> DaySchedule:
	var built := DaySchedule.new()
	built.days = base.days
	built.loop_from = base.loop_from
	built.news = base.news
	built.tales.append_array(base.tales)
	built.chapters.append_array(base.chapters)
	# 2811: 실제 2막 장이 k개면 시험용 ch6~ 가운데 앞의 k개를 뺀다(실제 장이 갈음).
	var real_act2 := 0
	for chapter in base.chapters:
		if int(chapter.act) >= 2:
			real_act2 += 1
	var added: Array[StoryChapter] = []
	var all_added := act2_chapters(gates, knots)
	for i in range(mini(real_act2, all_added.size()), all_added.size()):
		added.append(all_added[i])
	built.chapters.append_array(added)
	built.tales.append_array(act2_tales(added))
	return built


## 200 3227: 3막 시험용 장 여섯(새 자원, act = 3). act2_chapters와 같은 꼴 — gates는 chapters()의 표 꼴, knots는 {장 id: 연계 id 목록}.
static func act3_chapters(gates: Dictionary, knots: Dictionary) -> Array[StoryChapter]:
	var out: Array[StoryChapter] = []
	for i in ACT3_CHAPTER_IDS.size():
		var id := ACT3_CHAPTER_IDS[i]
		var row: Dictionary = gates.get(String(id), {})
		var chapter := StoryChapter.new()
		chapter.id = id
		chapter.act = 3
		chapter.title = "시험 %d장" % (i + 12)
		chapter.key_tale = StringName("key%d" % (i + 12))
		var waits: Array = ACT3_SIDE_WAITS.get(String(id), [])
		for k in waits.size():
			chapter.side_tales.append(StringName("side%d_%d" % [i + 12, k + 1]))
		chapter.min_reputation = int(row.get("min_reputation", 0))
		chapter.min_done = int(row.get("min_done", 0))
		chapter.min_day = int(row.get("min_day", 0))
		chapter.gap_days = int(row.get("gap_days", 0))
		chapter.latest_day = int(row.get("latest_day", 0))
		var needs: Array[StringName] = []
		for need in knots.get(String(id), []):
			needs.append(StringName(String(need)))
		chapter.requires_knots = needs
		chapter.min_knots = needs.size()
		if i == ACT3_CHAPTER_IDS.size() - 1:
			chapter.retry_limit = int(ACT3_RETRY["limit"])
			chapter.retry_wait_days = int(ACT3_RETRY["wait"])
			chapter.retry_paragraphs = PackedStringArray(["한 번 졌다", "두 번 졌다"])
			chapter.interlude_title = ACT3_FINAL_TITLE
		out.append(chapter)
	return out


## 200 3227: 3막 장의 이야기 — 장마다 열쇠 하나(이름만 있는 상대), 곁은 표의 칸마다 하나.
static func act3_tales(chapter_list: Array[StoryChapter]) -> Array[TaleData]:
	var out: Array[TaleData] = []
	for i in chapter_list.size():
		var chapter := chapter_list[i]
		var key := _tale(chapter.key_tale, chapter.id, "의뢰인 %d" % (i + 12), OpponentData.new())
		key.decline_returns = KEY_RETURNS
		key.decline_wait_days = KEY_WAIT
		out.append(key)
		var waits: Array = ACT3_SIDE_WAITS.get(String(chapter.id), [])
		for k in chapter.side_tales.size():
			var side := _tale(chapter.side_tales[k], chapter.id, "곁 손님 %d" % (i + 12), null)
			side.chapter_wait_days = int(waits[k])
			side.decline_returns = 0
			out.append(side)
	return out


## 200 3227: 받은 일정(실제 1 · 2막) 뒤에 3막 시험용 장 여섯(실제 3막 장의 수만큼 앞에서 뺀 나머지)을 붙인 새 일정. days · news는 같은 객체, 장 · 이야기는 새 목록(받은 것은 고치지 않는다).
static func with_act3(base: DaySchedule, gates: Dictionary, knots: Dictionary) -> DaySchedule:
	var built := DaySchedule.new()
	built.days = base.days
	built.loop_from = base.loop_from
	built.news = base.news
	built.tales.append_array(base.tales)
	built.chapters.append_array(base.chapters)
	var real_act3 := 0
	for chapter in base.chapters:
		if int(chapter.act) >= 3:
			real_act3 += 1
	var added: Array[StoryChapter] = []
	var all_added := act3_chapters(gates, knots)
	for i in range(mini(real_act3, all_added.size()), all_added.size()):
		added.append(all_added[i])
	built.chapters.append_array(added)
	built.tales.append_array(act3_tales(added))
	return built


## 지은 장(CHAPTER_IDS의 id — 새 자원)에만 막을 넣는다(결정 2183). 불러온 장 자원은 고치지 않는다.
static func with_acts(built: DaySchedule, acts: Array[int]) -> DaySchedule:
	for i in mini(acts.size(), built.chapters.size()):
		var chapter := built.chapters[i]
		if CHAPTER_IDS.has(chapter.id):
			chapter.act = acts[i]
	return built


## 시험용 연계 둘(계획 075 결정 2039): tfixed는 9 · 14일차 고정 날의 판 둘, tbound는 2장 곁의 판 둘. 받은 일정의 날 · 불러온 자원은 고치지 않고 새 DayData로 바꾼다.
static func with_chains(built: DaySchedule) -> DaySchedule:
	var fixed1 := _chain_tale(&"tfixed", 1, 2)
	fixed1.from_day = 9
	var fixed2 := _chain_tale(&"tfixed", 2, 2)
	fixed2.from_day = 14
	fixed2.until_day = 20
	fixed2.commission.requires_flags = PackedStringArray(["chain.tfixed.1"])
	var bound1 := _chain_tale(&"tbound", 1, 2)
	bound1.chapter = &"ch2"
	bound1.chapter_wait_days = 3
	var bound2 := _chain_tale(&"tbound", 2, 2)
	bound2.chapter = &"ch2"
	bound2.chapter_wait_days = 7
	bound2.commission.requires_flags = PackedStringArray(["chain.tbound.1"])
	for tale in [fixed1, fixed2, bound1, bound2]:
		built.tales.append(tale)
	for chapter in built.chapters:
		if chapter.id == &"ch2":
			chapter.side_tales.append(bound1.id)
			chapter.side_tales.append(bound2.id)
	_put_day_head(built, 9, fixed1.commission)
	_put_day_head(built, 14, fixed2.commission)
	return built


static func _put_day_head(built: DaySchedule, day_number: int, head: Commission) -> void:
	var index := -1
	var seen := 0
	for i in built.days.size():
		if built.days[i] == null:
			continue
		seen += 1
		if seen == day_number:
			index = i
			break
	if index < 0:
		return
	var old := built.days[index]
	var fresh := DayData.new()
	fresh.commissions.append(head)
	fresh.commissions.append_array(old.commissions)
	fresh.base_guests = old.base_guests
	built.days[index] = fresh


static func _chain_tale(chain_id: StringName, order: int, count: int) -> TaleData:
	var tale := _tale(StringName("%s_%d" % [chain_id, order]), &"", "연계 손님 %s%d" % [String(chain_id).substr(1, 1).to_upper(), order], OpponentData.new())
	tale.chain = chain_id
	tale.decline_returns = 0
	var mark := "knot.%s" % chain_id if order == count else "chain.%s.%d" % [chain_id, order]
	tale.commission.sets_flags = PackedStringArray([mark])
	tale.commission.excluded_flags = PackedStringArray([mark])
	return tale


## schedule()이 지은 장 · 열쇠 의뢰에 글자 한도(StoryText) 끝까지 채운 자리표시 글을 넣는다(계획 065a 결정 1607). 지은 새 자원만 고치고, 불러온 이야기(chapter가 빈 것)는 건드리지 않는다.
## 1장에 갈래 셋(br_hand · br_coin로 가르고 base는 조건이 없다)과 문단, 5장의 retry_paragraphs는 길게, 첫머리의 글은 첫 장에만.
static func with_texts(built: DaySchedule) -> DaySchedule:
	for i in built.chapters.size():
		var chapter := built.chapters[i]
		if not CHAPTER_IDS.has(chapter.id):
			continue
		var n := i + 1
		chapter.title = "시험 %d장 자리표시글자" % n
		chapter.mood_text = _filled("[자리표시] 형편 %d" % n, StoryText.MOOD_MAX)
		chapter.open_text = _filled("[자리표시] 열림 %d" % n, StoryText.EVENT_MAX)
		chapter.end_text_kept = _filled("[자리표시] 지킴 %d" % n, StoryText.EVENT_MAX)
		chapter.end_text_failed = _filled("[자리표시] 못 지킴 %d" % n, StoryText.EVENT_MAX)
		chapter.end_text_declined = _filled("[자리표시] 거절 %d" % n, StoryText.EVENT_MAX)
		chapter.retry_text = _filled("[자리표시] 다시 청함 %d일차 ", StoryText.EVENT_MAX)
		if i == 0:
			chapter.prologue_text = "\n".join([_filled(PLACEHOLDER + " 서장", 52), _filled("[자리표시] 서장 둘째", 52), _filled("[자리표시] 서장 셋째", 54)])
			chapter.prologue_resume_text = "\n".join([_filled(PLACEHOLDER + " 이어", 52), _filled("[자리표시] 이어 둘째", 52), _filled("[자리표시] 이어 셋째", 54)])
			chapter.prologue_sign = _filled("[자리표시] 간판", StoryText.SIGN_MAX)
			_add_branch(chapter, &"hand", PackedStringArray(["br_hand"]), _filled("[자리표시] 갈래 손", 139))
			_add_branch(chapter, &"coin", PackedStringArray(["br_coin"]), _filled("[자리표시] 갈래 동전", 100))
			_add_branch(chapter, &"base", PackedStringArray(), _filled("[자리표시] 갈래 기본", 60))
		var key := _key_tale(built, chapter)
		if key == null:
			continue
		if i == 0 or not chapter.retry_paragraphs.is_empty():
			key.commission.dialogue = _filled("[자리표시] 사연 %d" % n, 140)
		else:
			key.commission.dialogue = _filled("[자리표시] 사연 %d" % n, StoryText.DIALOGUE_MAX)
		if not chapter.retry_paragraphs.is_empty():
			chapter.retry_paragraphs = PackedStringArray([_filled("[자리표시] 한 번 졌다", 139), _filled("[자리표시] 두 번 졌다", 139)])
	return built


const PLACEHOLDER := "[자리표시 · 066이 쓴다]"
const FILLER := " 그 일은 이렇게 되었다."


static func _filled(prefix: String, length: int) -> String:
	var text := prefix
	while text.length() < length:
		text += FILLER
	return text.substr(0, length)


static func _add_branch(chapter: StoryChapter, id: StringName, requires: PackedStringArray, paragraph: String) -> void:
	var branch := StoryBranch.new()
	branch.id = id
	branch.requires_flags = requires
	branch.paragraph = paragraph
	chapter.branches.append(branch)


static func _key_tale(built: DaySchedule, chapter: StoryChapter) -> TaleData:
	for entry in built.tales:
		var tale := entry as TaleData
		if tale != null and tale.id == chapter.key_tale and tale.chapter == chapter.id:
			return tale
	return null


static func _opponent(index: int) -> OpponentData:
	if index < OPPONENT_FILES.size():
		return load(OPPONENT_DIR + String(OPPONENT_FILES[index])) as OpponentData
	return OpponentData.new()


static func _tale(id: StringName, chapter_id: StringName, client: String, opponent: OpponentData) -> TaleData:
	var conditions: Array[CommissionCondition] = [FixedScore.new()]
	var commission := Commission.new()
	commission.client_name = client
	commission.dialogue = "시험용 사연"
	commission.opponent = opponent
	commission.conditions = conditions
	commission.base_reward = 10
	commission.tip_max = 5
	var tale := TaleData.new()
	tale.id = id
	tale.commission = commission
	tale.from_day = 1
	tale.chapter = chapter_id
	return tale


## 장 밖 이야기(chapter 빈 것) — from_day부터 until_day(0이면 마감 없음)까지, 의뢰는 requires 표시가 있어야 선다(계획 092 T417). 돌려보내면 닫힌다.
static func act_tale(id: StringName, from_day: int, until_day: int, requires: PackedStringArray) -> TaleData:
	var tale := _tale(id, &"", "막 손님 %s" % id, OpponentData.new())
	tale.from_day = from_day
	tale.until_day = until_day
	tale.decline_returns = 0
	tale.commission.requires_flags = requires
	return tale


## 의뢰 · 이야기 · 소식의 requires_flags · excluded_flags에서 막 표시(story.act.) · 장 끝 표시(story.end.)만 모은다(정렬, 겹침 없음, 짝 의뢰 포함).
static func story_mark_flags(commissions: Array, tales: Array, news: Array) -> PackedStringArray:
	var found := {}
	var sources: Array = []
	for entry in commissions:
		sources.append(entry)
	for entry in tales:
		var tale := entry as TaleData
		if tale != null:
			sources.append(tale.commission)
	for entry in sources:
		var commission := entry as Commission
		if commission == null:
			continue
		for each in [commission, commission.partner]:
			if each != null:
				_collect_marks(found, each.requires_flags)
				_collect_marks(found, each.excluded_flags)
	for entry in news:
		var item := entry as StoryNews
		if item != null:
			_collect_marks(found, item.requires_flags)
			_collect_marks(found, item.excluded_flags)
	var keys: Array = found.keys()
	keys.sort()
	return PackedStringArray(keys)


static func _collect_marks(found: Dictionary, flags: PackedStringArray) -> void:
	for flag in flags:
		if flag.begins_with(StoryLine.ACT_PREFIX) or flag.begins_with(StoryLine.END_PREFIX):
			found[flag] = true
