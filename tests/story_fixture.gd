extends RefCounted
## 시험용 장 다섯 · 이야기 · 의뢰를 코드로 짓는다(계획 065 결정 1593). 문턱 표는 두지 않는다 — 부르는 쪽이 넘긴다.
## 표의 꼴: {"ch1": {"min_reputation": 24, "min_done": 3, "min_day": 5, "gap_days": 0}, ... "ch5": {...}}.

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


## 기존 일정의 하루들과 이야기에 시험용 장을 더한 새 일정(받은 일정은 고치지 않는다).
static func schedule(base: DaySchedule, thresholds: Dictionary) -> DaySchedule:
	var built := DaySchedule.new()
	built.days.append_array(base.days)
	built.tales.append_array(base.tales)
	built.loop_from = base.loop_from
	var chapter_list := chapters(thresholds)
	built.chapters.append_array(chapter_list)
	built.tales.append_array(tales(chapter_list))
	return built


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
