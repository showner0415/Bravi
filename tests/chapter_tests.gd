extends RefCounted
## T244~: 1장(계획 066). T244는 장 밖의 지킴 — 장을 뺀 일정의 42일은 옛 골든과 글자까지 같고, 장을 켠 실제 일정도 장 표시를 거르면 1장 첫날 전까지 같다(결정 1628 · 1629).

const Walk := preload("res://tests/story_walk.gd")
const Fixture := preload("res://tests/story_fixture.gd")
const Session := preload("res://scripts/game_session.gd")
const Old14 := preload("res://tests/old14.gd")

const GOLDEN_PATH := "res://tests/golden/tale_walk_42.txt"
const NOSTORY_GOLDEN_PATH := "res://tests/golden/tale_walk_42_nostory.txt"
const WALK_DAYS := 42
const STORY_PREFIX := "story."
const THRESHOLDS := {"ch1": {"min_reputation": 24, "min_done": 3, "min_day": 5, "gap_days": 0}}

var _tree: SceneTree
## 실제 일정과 사본을 쥐고 있는다 — 자원 캐시는 약한 참조라 놓으면 다음 load가 새로 읽는다.
var _base_schedule: DaySchedule
var _plain_schedule: DaySchedule


func list(tree: SceneTree) -> Array:
	_tree = tree
	return [
		{"id": "T244", "name": "장 밖 지킴: 장을 뺀 일정의 42일 = 옛 골든 · 장을 켠 걷기는 story. 표시를 거르면 1장 첫날 전까지 같다 · without_story의 꼴", "fn": t244_outside_chapters},
		{"id": "T245", "name": "1장 데이터: 장 · 열쇠 이야기 · 열쇠 의뢰(받아 주기 × 아고스티노) · 갈래 셋의 차례와 문단 · 서장 칸 · 큰따옴표 없음", "fn": t245_chapter_data},
		{"id": "T246", "name": "실제 일정의 하루: 첫머리 · 문이 열림(갈래 셋) · 열쇠 손님의 머리와 사연 · 끝 셋의 카드 · 끝난 다음 날의 카드(2장까지의 진행) · 날이 이른 폐점", "fn": t246_real_days},
		{"id": "T247", "name": "마지막 실제 장 뒤에 시험용 장을 붙이면 이어진다: 진행은 마지막 실제 장 끝의 해낸 수부터 · 첫머리는 다시 서지 않는다 · 열리면 처음 화면에 이름", "fn": t247_continue_after_real_chapters},
		{"id": "T250", "name": "실제 일정의 1장 → 2장: 1장 끝 폐점의 카드와 그다음 날의 카드 · 8일차에 문이 열림 · 9일차 열쇠 손님 · 11일차 곁 이야기 · 끝 셋 · 2장이 끝난 다음 날의 카드 · 날이 이른 폐점", "fn": t250_chapter_one_to_two},
		{"id": "T249", "name": "2장 데이터(장은 꺼진 채): 문턱(문턱은 T407) · 이야기 · 열쇠 의뢰(모자 × 코르넬리아) · 곁 의뢰(첫 피 × 베아트리체) · 조합 · 열쇠의 의뢰인 · 곁의 먼저 만남", "fn": t249_chapter_two_data},
		{"id": "T257", "name": "3장 데이터(장은 꺼진 채): 문턱(문턱은 T407) · 갈래 둘 · 끝 글 셋 · 이야기 · 열쇠 의뢰(대련 × 세라피나) · 곁 의뢰(받아 주기 × 굴리엘모) · 사연의 귀띔 · 조합 · 곁의 먼저 만남", "fn": t257_chapter_three_data},
		{"id": "T259", "name": "4장 데이터(장은 꺼진 채): 문턱(문턱은 T407) · 갈래 둘(page · base) · 끝 글 셋 · 이야기 · 열쇠 의뢰(칼 든 손 × 바스티아노) · 곁 의뢰(대련 × 로렌초) · 사연의 귀띔 · 조합 · 곁의 먼저 만남", "fn": t259_chapter_four_data},
		{"id": "T258", "name": "실제 일정의 2장 → 3장: 2장 끝 폐점의 카드와 다음 날의 카드 · 10일차에 문이 열림(bent · base) · 11일차 열쇠 손님 · 13일차 곁 이야기 · 끝 셋 · 3장 뒤의 카드 · 날이 이른 폐점 · 궂은일 둘의 oath_bent", "fn": t258_chapter_two_to_three},
			{"id": "T534", "name": "궂은일 반쯤(R09e2 5167): 70점엔 맹세도 해낸 일 수도 그대로 · 3장 base · 평판만 궂은일 0", "fn": t534_grim_oath},
		{"id": "T260", "name": "실제 일정의 3장 → 4장: 3장 끝 폐점의 카드 · 14일차에 문이 열림(page · base) · 14일차 열쇠 손님 · 16일차 곁 이야기 · 끝 셋 · 4장 뒤의 조용함 · 날이 이른 폐점 · 바스티아노는 4장 열쇠로만", "fn": t260_chapter_three_to_four},
		{"id": "T261", "name": "5장 데이터(장은 꺼진 채): 문턱(문턱은 T407) · 다시 청함(둘 · 사흘 · 문단 둘) · 갈래 둘(letgo · base) · 끝 글 셋 · 이야기 · 열쇠 의뢰(무장 해제 × 바스티아노, 출혈 하나면 해냄이 아님) · 사연의 귀띔 · 조합", "fn": t261_chapter_five_data},
		{"id": "T455", "name": "6장 데이터(2막 1장): 장의 칸 · 열쇠와 곁 · 갈래 둘 · 끝 글 셋 · 증인 줄 둘 · 글의 한도(실제 일정) · 열쇠 의뢰(몸통 유효타만 × 아고스티노) · 곁 의뢰(다리 스침도 × 자노비, zanobi_met) · 사연의 귀띔 · 조합", "fn": t455_chapter_six_data},
		{"id": "T459", "name": "7장 데이터(2막 2장): 장의 칸 · 문 칸 · 갈래 둘 · 끝 글 셋 · 증인 줄 둘 · 글의 한도 · 이야기 칸 · 열쇠 의뢰(받아 주기 × 디아만테) · 곁 의뢰(대련 × 우고) · 사연의 귀띔 · 소식 둘", "fn": t459_chapter_seven_data},
		{"id": "T465", "name": "8장 데이터(2막 3장): 장의 칸 · 문 칸 · 갈래 둘 · 끝 글 셋 · 증인 줄 둘 · 글의 한도 · 이야기 칸 · 열쇠 의뢰(세라피나 × 자노비) · 곁 의뢰(레안드로 × 람베르토) · 사연의 귀띔 · 소식 둘 · 조합 · bet_witness 문", "fn": t465_chapter_eight_data},
		{"id": "T470", "name": "9장 데이터(2막 4장): 장의 칸 · 문 칸 · 갈래 둘 · 끝 글 셋 · 증인 줄 둘 · 글의 한도 · 이야기 칸 · 열쇠 의뢰(대련 × 바스티아노) · 곁 의뢰(차례 × 자노비) · 사연의 귀띔 · 소식 셋 · 조합", "fn": t470_chapter_nine_data},
		{"id": "T472", "name": "10장 데이터(2막 5장): 장의 칸 · 문 칸 · 갈래 둘 · 끝 글 셋 · 증인 줄 둘 · 글의 한도 · 이야기 칸 · 열쇠 의뢰(차례 × 니노) · 곁 의뢰(받아 주기 × 짐꾼) · 사연의 귀띔 · 소식 넷 · 조합", "fn": t472_chapter_ten_data},
		{"id": "T479", "name": "11장 데이터(2막 6장): 장의 칸 · 문 칸 · 갈래 셋 · 끝 글 셋 · 증인 줄 셋 · 막간 · 이야기 칸 · 열쇠 의뢰(무장 해제 × 자노비) · 사연의 귀띔 · 소식 둘 · 풀린 칼집 · 조합", "fn": t479_chapter_eleven_data},
		{"id": "T486", "name": "12장 데이터(3막 1장): 장의 칸 · 문 칸 · 갈래 둘 · 끝 글 셋 · 증인 줄 넷 · 글의 한도 · 이야기 칸 · 열쇠 의뢰(끌어내기 × 젬마, gemma_met) · 사연의 귀띔과 끌어내기 말 · 새 얼굴 문 · 조합", "fn": t486_chapter_twelve_data},
		{"id": "T653", "name": "13장 데이터(3막 2장): 장의 칸 · 문 칸 · 갈래 둘 · 끝 글 셋 · 글의 한도 · 이야기 칸 · 열쇠 의뢰(관중 앞에서 × 키멘티, chimenti_met) · 한 문단 사연의 재주 말 · 곁(첫 피 + 물러섬 금지 × 세라피나) · 새 얼굴 문 · 12장 뒤 소식 넷 · 조합", "fn": t653_chapter_thirteen_data},
		{"id": "T262", "name": "실제 일정의 4장 → 5장과 다시 청함: 4장 끝 폐점의 카드 · 16일차에 문이 열림(letgo · base) · 17일차 열쇠 손님 · 진 판의 다시 청함(20 · 23일차) · 날을 건너뛰지 않는 끝 넷 · 5장 뒤의 막간 · 바스티아노 · 무장 해제는 4 · 5장 열쇠로만", "fn": t262_chapter_four_to_five},
	]


func cleanup() -> void:
	_tree = null
	_base_schedule = null
	_plain_schedule = null
	_kept.clear()


func _expect(errs: Array[String], cond: bool, msg: String) -> void:
	if not cond:
		errs.append(msg)


func _golden(path: String) -> PackedStringArray:
	var out := PackedStringArray()
	if not FileAccess.file_exists(path):
		return out
	for line in FileAccess.get_file_as_string(path).split("\n"):
		var clean := line.strip_edges()
		if clean != "":
			out.append(clean)
	return out


func _without_story_flags(flags: Array) -> Array:
	var out: Array = []
	for flag in flags:
		if not str(flag).begins_with(STORY_PREFIX):
			out.append(flag)
	return out


## 1장의 첫날(flags의 story.open|done.<id>.<첫날>… — 없으면 0).
func _first_day(flags: Array) -> int:
	for flag in flags:
		var parts := str(flag).split(".")
		if parts.size() >= 4 and parts[0] == "story" and (parts[1] == "open" or parts[1] == "done"):
			return int(parts[3])
	return 0


func t244_outside_chapters() -> String:
	var errs: Array[String] = []
	_base_schedule = Old14.schedule()
	_plain_schedule = Fixture.without_story(_base_schedule)
	var old_want := _golden(GOLDEN_PATH)
	var nostory_want := _golden(NOSTORY_GOLDEN_PATH)
	_expect(errs, not old_want.is_empty() and not nostory_want.is_empty(), "[골든] 골든 파일이 비었다")

	# ① 장을 뺀 일정으로 기록 손 셋을 걷는다 = nostory 골든
	var got := PackedStringArray()
	for hand in Walk.RECORD_HANDS:
		for row in Walk.walk(hand, WALK_DAYS, errs, _plain_schedule):
			got.append(Walk.digest_line(hand, row))
	if got.size() != nostory_want.size():
		errs.append("[①] 줄 수 %d (골든 %d)" % [got.size(), nostory_want.size()])
	for i in mini(got.size(), nostory_want.size()):
		if got[i] != nostory_want[i]:
			errs.append("[①] %d째 줄이 다르다\n  지금: %s\n  골든: %s" % [i + 1, got[i], nostory_want[i]])
			break

	# ② 옛 14일(OLD14) 그대로 걷고 story. 표시를 거른다: 1장 첫날 전날까지 옛 골든과 같다(1장이 안 열린 손은 42일 전부)
	var at := 0
	for hand in Walk.RECORD_HANDS:
		var rows := Walk.walk(hand, WALK_DAYS, errs, _base_schedule)
		var first_day := 0
		for row in rows:
			first_day = _first_day(row["flags"])
			if first_day > 0:
				break
		var until := WALK_DAYS if first_day == 0 else first_day - 1
		for row in rows:
			var day := int(row["day"])
			var index := at + day - 1
			if day > until or index >= old_want.size():
				continue
			var plain: Dictionary = row.duplicate()
			plain["flags"] = _without_story_flags(row["flags"])
			var line := Walk.digest_line(hand, plain)
			if line != old_want[index]:
				errs.append("[②] %s %d일차 줄이 옛 골든과 다르다\n  지금: %s\n  골든: %s" % [hand, day, line, old_want[index]])
				break
		at += rows.size()

	# ③ without_story의 꼴: 날 · 되돌이는 같고 chapter가 있는 이야기 · 장은 0, 받은 일정은 그대로
	var chapters_before := _base_schedule.chapters.size()
	var tales_before := _base_schedule.tales.size()
	var test_sched := Fixture.schedule(_base_schedule, THRESHOLDS)
	_expect(errs, not test_sched.chapters.is_empty() and test_sched.tales.size() > Fixture.without_story(_base_schedule).tales.size(), "[③] 시험용 장이 얹히지 않았다")
	for source: DaySchedule in [_base_schedule, test_sched]:
		var plain := Fixture.without_story(source)
		_expect(errs, plain.chapters.is_empty(), "[③] 장이 남았다")
		_expect(errs, plain.days.size() == source.days.size() and plain.loop_from == source.loop_from, "[③] 날 · 되돌이가 다르다")
		var outside := 0
		for entry in source.tales:
			var tale := entry as TaleData
			if tale != null and tale.chapter == &"":
				outside += 1
		_expect(errs, plain.tales.size() == outside, "[③] 장 밖 이야기 수 %d (기대 %d)" % [plain.tales.size(), outside])
		for entry in plain.tales:
			var tale := entry as TaleData
			_expect(errs, tale != null and tale.chapter == &"", "[③] chapter가 있는 이야기가 남았다")
		for i in plain.days.size():
			_expect(errs, plain.days[i] == source.days[i], "[③] %d번째 하루가 같은 자원이 아니다" % i)
	_expect(errs, _base_schedule.chapters.size() == chapters_before and _base_schedule.tales.size() == tales_before, "[③] 받은 일정이 고쳐졌다")
	return "OK" if errs.is_empty() else " / ".join(errs)


# ================================================================ T245 · T246 · T247 (실제 1장 — 계획 066)

const CHAPTER_ID := "sheath"
const KEY_ID := &"sheath_adele"
const KEY_PATH := "res://data/commissions/story/sheath_adele.tres"
const SEEN := "story.prologue"
## 갈래 입력 → 굳는 갈래(결정 1621의 차례 dunned → sparred → base).
const BRANCH_CASES := [
	[["dunned_master", "sparred_master"], "dunned"],
	[["sparred_master"], "sparred"],
	[[], "base"],
]

## 지은 하루 · 일정을 쥐고 있는다 — 자원 캐시가 약한 참조라 놓으면 다음 load가 새로 읽는다.
var _kept: Array = []


func _real_chapter() -> StoryChapter:
	_base_schedule = Old14.schedule()
	if _base_schedule == null or _base_schedule.chapters.is_empty():
		return null
	return _base_schedule.chapters[0]


func _real_key() -> TaleData:
	for entry in _base_schedule.tales:
		var tale := entry as TaleData
		if tale != null and tale.id == KEY_ID:
			return tale
	return null


func _make_day(schedule: DaySchedule, day_number: int, reputation: int, flags_value: Array) -> DayState:
	var day := DayState.new(load(Session.ECONOMY_PATH) as EconomyRules, load(Session.DAY_PATH) as DayData, load(Session.CATALOG_PATH) as UpgradeCatalog,
		schedule, load(Session.REPUTATION_PATH) as ReputationRules)
	if day_number > 1 or not flags_value.is_empty():
		day.restore({"version": DayState.SAVE_VERSION, "day": day_number, "money": 100, "owned": [], "reputation": reputation, "dice_seed": 7, "flags": flags_value})
	_kept.append(day)
	return day


## 폐점까지 간다: 열쇠 이야기는 key_record가 있고 decline_key가 아니면 맡아 그 기록으로 끝내고, 나머지는 모두 돌려보낸다.
func _to_closing(day: DayState, key_record: DuelRecord = null, decline_key := false) -> void:
	var guard := 0
	while day.phase != DayState.Phase.CLOSING and guard < 40:
		guard += 1
		if day.phase == DayState.Phase.COUNTER:
			var tale := TaleLine.find(day.schedule.tales, day.current_commission())
			var is_key := tale != null and tale.chapter != &"" and tale.chapter_wait_days == 0
			if is_key and key_record != null and not decline_key and day.accept():
				day.finish_duel(key_record)
			else:
				day.decline()
		elif day.phase == DayState.Phase.SETTLEMENT:
			day.proceed()


## 해낸 일 tally를 맞춘 flags(Array).
func _flags_with(items: Array, tally: int) -> Array:
	return Array(StoryLine.with_tally(PackedStringArray(items), tally))


func _branch_paragraph(chapter: StoryChapter, id: String) -> String:
	for branch in chapter.branches:
		if branch != null and String(branch.id) == id:
			return branch.paragraph
	return ""


func t245_chapter_data() -> String:
	var errs: Array[String] = []
	var chapter := _real_chapter()
	if chapter == null:
		return "실제 일정에 장이 없다"
	var key := _real_key()
	# 장
	_expect(errs, String(chapter.id) == CHAPTER_ID and chapter.title == "묶인 칼집" and chapter.key_tale == KEY_ID, "[장] id · 제목 · 열쇠 이야기")
	_expect(errs, chapter.min_reputation == 24 and chapter.min_done == 9 and chapter.min_day == 5 and chapter.gap_days == 0, "[장] 문턱이 24 · 9 · 5 · 0이 아니다(%d · %d · %d · %d)" % [chapter.min_reputation, chapter.min_done, chapter.min_day, chapter.gap_days])
	_expect(errs, chapter.retry_limit == 0 and chapter.side_tales.is_empty() and chapter.requires_flags.is_empty(), "[장] 다시 청함 · 곁 이야기 · 요구 표시가 있다")
	_expect(errs, chapter.prologue_text != "" and chapter.prologue_resume_text != "" and chapter.prologue_sign != "", "[장] 서장 칸 셋 가운데 빈 것이 있다")
	var want_branches := ["dunned", "sparred", "base"]
	var want_inputs := [["dunned_master"], ["sparred_master"], []]
	_expect(errs, chapter.branches.size() == 3, "[갈래] 갈래가 셋이 아니다(%d)" % chapter.branches.size())
	for i in mini(chapter.branches.size(), 3):
		var branch := chapter.branches[i]
		_expect(errs, String(branch.id) == want_branches[i] and branch.requires_flags == PackedStringArray(want_inputs[i]), "[갈래] %d째가 %s(입력 %s)가 아니다" % [i + 1, want_branches[i], str(want_inputs[i])])
		_expect(errs, branch.paragraph != "" and not branch.paragraph.contains("\""), "[갈래] %s의 문단이 비었거나 큰따옴표가 있다" % want_branches[i])
	# 열쇠 이야기
	_expect(errs, key != null, "[이야기] sheath_adele가 일정에 없다")
	if key == null:
		return " / ".join(errs)
	_expect(errs, key.chapter == &"sheath" and key.chapter_wait_days == 0 and key.decline_returns == 2 and key.decline_wait_days == 2 and key.until_day == 0,
		"[이야기] 장 · 대기 · 돌려보냄 · 뜸 · 마감 칸이 sheath · 0 · 2 · 2 · 0이 아니다(%s %d %d %d %d)" % [String(key.chapter), key.chapter_wait_days, key.decline_returns, key.decline_wait_days, key.until_day])
	_expect(errs, key.from_day == 1, "[이야기] from_day %d (장의 이야기는 첫날이 장 표시에서 온다 — 1을 둔다)" % key.from_day)
	# 열쇠 의뢰
	var commission := key.commission
	_expect(errs, commission != null and commission.resource_path == KEY_PATH, "[의뢰] 경로가 %s가 아니다" % KEY_PATH)
	if commission == null:
		return " / ".join(errs)
	_expect(errs, commission.conditions.size() == 1 and commission.conditions[0] is HoldCondition, "[의뢰] 조건이 받아 주기 하나가 아니다")
	_expect(errs, commission.opponent != null and commission.opponent.resource_path.ends_with("opponent_05.tres"), "[의뢰] 상대가 opponent_05(아고스티노)가 아니다")
	_expect(errs, commission.haggle_min_stars == 0, "[의뢰] 흥정이 켜져 있다(%d)" % commission.haggle_min_stars)
	_expect(errs, commission.client_portrait != null and commission.client_portrait.resource_path.get_file() == "adele.png", "[의뢰] 의뢰인 그림이 adele.png가 아니다")
	_expect(errs, commission.sets_flags.is_empty() and commission.requires_flags.is_empty() and commission.excluded_flags.is_empty() and commission.partner == null, "[의뢰] 표시 · 짝이 걸려 있다(T239 ③)")
	_expect(errs, commission.dialogue != "" and not commission.dialogue.contains("\"") and not commission.dialogue.contains("\n"), "[의뢰] 사연이 비었거나 큰따옴표 · 둘째 문단이 있다")
	# 갈래 고르기와 문단
	for row: Array in BRANCH_CASES:
		var flags := PackedStringArray(row[0])
		var want := String(row[1])
		_expect(errs, StoryLine.pick_branch(chapter, flags) == want, "[갈래] 입력 %s의 갈래가 %s가 아니다(%s)" % [str(row[0]), want, StoryLine.pick_branch(chapter, flags)])
		var opened := PackedStringArray([StoryLine.open_flag(CHAPTER_ID, 5, want)])
		var paragraph := StoryLine.paragraph(chapter, opened)
		_expect(errs, paragraph != "" and paragraph == _branch_paragraph(chapter, want), "[갈래] %s의 문단이 비었거나 갈래의 문단이 아니다" % want)
	return "OK" if errs.is_empty() else " / ".join(errs)


func t246_real_days() -> String:
	var errs: Array[String] = []
	var chapter := _real_chapter()
	if chapter == null:
		return "실제 일정에 장이 없다"
	var schedule := _base_schedule
	var key := _real_key()
	var blocks := (key.commission.conditions[0] as HoldCondition).blocks_needed

	# ① 첫머리: 새 가게 1일차는 prologue_text, 표시 없는 9일차는 이어 하는 글
	_expect(errs, _make_day(schedule, 1, 20, []).prologue_text() == chapter.prologue_text, "[①] 1일차 첫머리가 장의 prologue_text가 아니다")
	_expect(errs, _make_day(schedule, 9, 20, []).prologue_text() == chapter.prologue_resume_text, "[①] 9일차 이어 하는 아침이 prologue_resume_text가 아니다")
	_expect(errs, _make_day(schedule, 9, 20, [SEEN]).prologue_text() == "", "[①] 본 표시가 있는데 첫머리가 또 선다")

	# ② 4일차 아침(평판 30 · 해낸 9 · 표시 있음) → 그 폐점에 문이 열리고 갈래가 굳는다(입력 셋)
	var morning_flags := {}
	for row: Array in BRANCH_CASES:
		var branch := String(row[1])
		var day4 := _make_day(schedule, 4, 30, _flags_with(Array(row[0]) + [SEEN], 9))
		_to_closing(day4)
		var want_flag := StoryLine.open_flag(CHAPTER_ID, 5, branch)
		_expect(errs, day4.flags.has(want_flag), "[②] 입력 %s의 4일차 폐점에 %s가 없다 %s" % [str(row[0]), want_flag, str(day4.flags)])
		_expect(errs, str(day4.closing_summary().get("story_opened", "")) == CHAPTER_ID, "[②] 폐점의 story_opened가 %s가 아니다" % CHAPTER_ID)
		morning_flags[branch] = Array(day4.flags)

	# ③ 5일차 줄의 머리가 열쇠, 꼬리표 " · 이야기 1장", 사연 = dialogue + 갈래 문단
	for branch: String in morning_flags:
		var flags_list: Array = morning_flags[branch]
		var day5 := _make_day(schedule, 5, 30, flags_list)
		var info := day5.current_chapter_info()
		_expect(errs, day5.data.commissions[0].resource_path == KEY_PATH and day5.current_commission().resource_path == KEY_PATH, "[③] %s: 5일차 줄의 머리가 열쇠 의뢰가 아니다" % branch)
		_expect(errs, not info.is_empty() and bool(info["is_key"]) and int(info["index"]) == 0 and StoryText.chapter_tag(0) == " · 이야기 1장", "[③] %s: 열쇠 손님의 장 정보 · 꼬리표" % branch)
		_expect(errs, day5.current_dialogue() == key.commission.dialogue + "\n" + _branch_paragraph(chapter, branch), "[③] %s: 사연이 dialogue + 갈래 문단이 아니다" % branch)

	# ④ 끝 셋: 해냄 · 못 해냄 · 세 번 돌려보냄, 그 폐점의 카드 body가 끝 글
	var base_flags: Array = morning_flags["base"]
	var kept := _make_day(schedule, 5, 30, base_flags)
	_to_closing(kept, Fixture.hold_record(blocks, true))
	_check_end(errs, kept, 5, "kept", chapter.end_text_kept)
	var failed := _make_day(schedule, 5, 30, base_flags)
	_to_closing(failed, Fixture.hold_record(0, false))
	_check_end(errs, failed, 5, "failed", chapter.end_text_failed)
	# 날을 건너뛰지 않고 걷는다: 다시 온 열쇠는 다시 온 이야기의 몫 하나를 다른 이야기와 나눠 쓰므로(R03b) 뜸 2의 날보다 늦을 수 있다.
	var declined_flags: Array = base_flags
	var declined: DayState = null
	var key_days: Array[int] = []
	for n in range(5, 21):
		declined = _make_day(schedule, n, 30, declined_flags)
		if declined.data.commissions.any(func(c: Commission) -> bool: return c.resource_path == KEY_PATH):
			key_days.append(n)
		_to_closing(declined, null, true)
		declined_flags = Array(declined.flags)
		if key_days.size() >= 3:
			break
		_expect(errs, str(StoryLine.state(declined.flags, chapter.id)["state"]) == StoryLine.OPEN, "[④] %d일차 · 돌려보냄 %d번 뒤에 장이 닫혔다" % [n, key_days.size()])
	print("T246 keydays,%s" % str(key_days))
	_expect(errs, key_days.size() == 3 and key_days[0] == 5, "[④] 열쇠가 5일차와 그 뒤 두 번 더 오지 않았다 %s" % str(key_days))
	if key_days.size() == 3:
		_expect(errs, key_days[1] >= 7 and key_days[2] >= key_days[1] + 2, "[④] 다시 온 날이 뜸(2일)보다 이르다 %s" % str(key_days))
		_check_end(errs, declined, key_days[2], "declined", chapter.end_text_declined)

	# ⑤ 끝난 다음 날(2장이 있는 실제 일정 — 계획 068 v2 T1): 카드가 서고(1장의 머리 · 형편 · 2장까지의 진행, body 없음) 처음 화면에 1장 이름이 남는다. 첫머리는 다시 서지 않는다
	var next_day := _make_day(schedule, 6, kept.reputation, Array(kept.flags))
	_to_closing(next_day)
	var next_card := StoryText.closing_card(next_day.flags, schedule.chapters, next_day.day_number, next_day.reputation, next_day.closing_summary())
	_expect(errs, str(next_card.get("head", "")) == StoryText.CARD_HEAD_FMT % ["1장", chapter.title] and str(next_card.get("mood", "")) == chapter.mood_text \
		and not next_card.has("body") and not next_card.has("prior"), "[⑤] 끝난 다음 날 폐점의 카드가 1장의 머리 · 형편뿐이 아니다 %s" % str(next_card))
	var second := schedule.chapters[1] as StoryChapter
	_expect(errs, str(next_card.get("progress", "")) == StoryText.PROGRESS_FMT % [next_day.reputation, second.min_reputation, 0, second.min_done], "[⑤] 카드의 진행 줄이 2장의 문턱이 아니다 %s" % str(next_card.get("progress", "")))
	_expect(errs, StoryText.title_name(next_day.flags, schedule.chapters) == StoryText.TITLE_FMT % ["1장", chapter.title] and next_day.prologue_text() == "", "[⑤] 끝난 다음 날 처음 화면에 1장 이름이 없거나 첫머리가 남는다")

	# ⑥ 3일차 폐점(첫날이 4라 min_day 5에 못 미친다): 조건이 다 차도 열리지 않고 진행 줄이 날만 막는다
	var day3 := _make_day(schedule, 3, 40, _flags_with([SEEN], 9))
	_to_closing(day3)
	var opened_early := false
	for flag in day3.flags:
		if flag.begins_with(StoryLine.OPEN_PREFIX):
			opened_early = true
	_expect(errs, not opened_early, "[⑥] 3일차 폐점에 장이 열렸다 %s" % str(day3.flags))
	var progress := StoryLine.progress(day3.flags, schedule.chapters, 3, day3.reputation)
	_expect(errs, not progress.is_empty() and bool(progress["all_but_day"]) and int(progress["day_need"]) == 5, "[⑥] 3일차 폐점의 진행이 all_but_day · 5일차가 아니다 %s" % str(progress))
	return "OK" if errs.is_empty() else " / ".join(errs)


## 끝난 폐점 하나: 장의 끝 표시와 카드의 body.
func _check_end(errs: Array[String], day: DayState, day_number: int, end: String, want_text: String, chapter_at := 0) -> void:
	var chapter := _base_schedule.chapters[chapter_at] as StoryChapter
	var st := StoryLine.state(day.flags, chapter.id)
	_expect(errs, str(st["state"]) == StoryLine.DONE and str(st["end"]) == end, "[④] %s: 장이 %s로 끝나지 않았다(%s)" % [end, end, str(st)])
	_expect(errs, day.phase == DayState.Phase.CLOSING and day.day_number == day_number, "[④] %s: 폐점이 %d일차가 아니다" % [end, day_number])
	var card := StoryText.closing_card(day.flags, _base_schedule.chapters, day.day_number, day.reputation, day.closing_summary())
	_expect(errs, want_text != "" and str(card.get("body", "")) == want_text, "[④] %s: 카드의 body가 끝 글이 아니다 '%s'" % [end, str(card.get("body", ""))])


## 실제 장이 모두 end로 끝난 저장의 flags: 장마다 해낸 수가 5씩 늘고(첫 장 9) 마지막 장 끝 뒤로 after_done만큼 더 해냈다.
func _finished_flags(chapters: Array, end: String, after_done: int) -> Array:
	var items: Array = [SEEN]
	var done := 9
	for i in chapters.size():
		items.append(StoryLine.done_flag(String((chapters[i] as StoryChapter).id), 5 + 4 * i, end, done))
		done += 5
	return _flags_with(items, done - 5 + after_done)


func t247_continue_after_real_chapters() -> String:
	var errs: Array[String] = []
	var chapter := _real_chapter()
	if chapter == null:
		return "실제 일정에 장이 없다"
	# 마지막 실제 장 뒤에 시험용 장(id ch2 — 실제 장과 id가 다르다)을 붙인다(실제 장 수에 기대지 않는다 — 장이 더 늘어도 이 단언은 그대로)
	var real_count := _base_schedule.chapters.size()
	var next_chapter := Fixture.chapters({"ch2": {"min_reputation": 0, "min_done": 5, "min_day": 0, "gap_days": 0}})[1]
	var next_list: Array[StoryChapter] = [next_chapter]
	var built := DaySchedule.new()
	built.days.append_array(_base_schedule.days)
	built.loop_from = _base_schedule.loop_from
	built.tales.append_array(_base_schedule.tales)
	built.tales.append_array(Fixture.tales(next_list))
	built.chapters.append_array(_base_schedule.chapters)
	built.chapters.append(next_chapter)
	_kept.append(built)
	_kept.append(next_chapter)
	var day := 40
	for end in ["kept", "declined"]:
		# 실제 장이 다 끝난 저장: 마지막 장 끝 뒤로 5를 해냈다 → 시험용 장은 그 뒤의 5부터 센다
		var flags_list: Array = _finished_flags(_base_schedule.chapters, end, 5)
		var flags := PackedStringArray(flags_list)
		var progress := StoryLine.progress(flags, built.chapters, day, 30)
		_expect(errs, not progress.is_empty() and str(progress["chapter"]) == "ch2" and int(progress["done"]) == 5 and int(progress["done_need"]) == 5, "[① %s] 시험용 장의 진행이 마지막 실제 장 끝 뒤의 해낸 수부터가 아니다 %s" % [end, str(progress)])
		_expect(errs, _make_day(built, day, 30, flags_list).prologue_text() == "", "[② %s] 실제 장 뒤에 첫머리가 다시 선다" % end)
		var opened := StoryLine.on_close(flags, built.chapters, day, 30)
		_expect(errs, opened.has(StoryLine.open_flag("ch2", day + 1, StoryLine.BASE_BRANCH)), "[③ %s] 시험용 장의 문이 열리지 않았다 %s" % [end, str(opened)])
		_expect(errs, StoryText.title_name(opened, built.chapters) == StoryText.TITLE_FMT % ["%d장" % (real_count + 1), next_chapter.title], "[③ %s] 처음 화면의 이름이 '이야기 %d장'이 아니다 '%s'" % [end, real_count + 1, StoryText.title_name(opened, built.chapters)])
		# 해낸 수가 모자라면 닫혀 있다(앞 장들의 해낸 수가 시험용 장의 몫으로 새지 않는다)
		var short := StoryLine.on_close(PackedStringArray(_finished_flags(_base_schedule.chapters, end, 4)), built.chapters, day, 30)
		var short_open := false
		for flag in short:
			if flag.begins_with(StoryLine.OPEN_PREFIX):
				short_open = true
		_expect(errs, not short_open, "[④ %s] 시험용 장의 몫이 5에 못 미치는데 열렸다" % end)
	return "OK" if errs.is_empty() else " / ".join(errs)


# ================================================================ T250 (실제 일정의 1장 → 2장 — 계획 068)

const HEARING_ID := "hearing"
const HEARING_KEY_PATH := "res://data/commissions/story/hearing_anselmo.tres"
const HEARING_SIDE_PATH := "res://data/commissions/story/market_silvio.tres"
## 1장 첫날 5 · 끝의 해낸 수 9에서 2장이 열릴 때까지의 아침(평판 30 · 1장 뒤 해낸 5 = 전체 14).
const CH1_DONE_AT := 9


## 열쇠의 모자 판: won이면 모자(HAT)에 유효타 하나, 아니면 못 침.
func _hat_record(won: bool) -> DuelRecord:
	var record := DuelRecord.new()
	if won:
		record.add({"type": DuelRecord.ATTACK, "t": 1.0, "result": DuelTypes.AttackResult.HIT, "direction": DuelTypes.Direction.CENTER, "height": DuelTypes.Height.HIGH,
			"part": DuelTypes.Part.HAT, "distance": DuelTypes.Distance.ENGAGE, "pressed_distance": DuelTypes.Distance.ENGAGE, "opponent_posture": 0,
			"opponent_state": DuelTypes.OpponentState.STAGGER, "rash": false, "posture_gain": 0, "cells": 0, "dodged": false, "lunge": false})
	record.ended = true
	record.end_reason = DuelTypes.EndReason.CONDITION if won else DuelTypes.EndReason.TIME_UP
	record.elapsed = 60.0
	return record


## 1장이 end(kept · failed · declined)로 끝나는 폐점의 하루(날짜는 5일차부터 걷는다). 못 찾으면 null.
func _chapter_one_end_day(schedule: DaySchedule, end: String) -> DayState:
	var day4 := _make_day(schedule, 4, 30, _flags_with([SEEN], 9))
	_to_closing(day4)
	var flags_list: Array = Array(day4.flags)
	if end != "declined":
		var blocks := (_real_key().commission.conditions[0] as HoldCondition).blocks_needed
		var day5 := _make_day(schedule, 5, 30, flags_list)
		_to_closing(day5, Fixture.hold_record(blocks if end == "kept" else 0, end == "kept"))
		return day5
	for n in range(5, 21):
		var day := _make_day(schedule, n, 30, flags_list)
		_to_closing(day, null, true)
		flags_list = Array(day.flags)
		if str(StoryLine.state(day.flags, &"sheath")["state"]) == StoryLine.DONE:
			return day
	return null


func t250_chapter_one_to_two() -> String:
	var errs: Array[String] = []
	var first := _real_chapter()
	if first == null or _base_schedule.chapters.size() < 2:
		return "실제 일정에 장 둘이 없다"
	var schedule := _base_schedule
	var second := schedule.chapters[1] as StoryChapter
	var key := load(TALE_DIR + "hearing_anselmo.tres") as TaleData
	var one_end := {"kept": first.end_text_kept, "failed": first.end_text_failed, "declined": first.end_text_declined}
	var two_end := {"kept": second.end_text_kept, "failed": second.end_text_failed, "declined": second.end_text_declined}

	# ① 1장이 끝난 폐점의 카드(1장의 머리 · 형편 · 끝 글 · 2장까지의 진행, prior 없음)와 그다음 날의 카드(body 없음) · 처음 화면의 1장 이름
	for end in ["kept", "failed", "declined"]:
		var day := _chapter_one_end_day(schedule, end)
		if day == null:
			errs.append("[① %s] 1장이 끝나지 않았다" % end)
			continue
		var card := StoryText.closing_card(day.flags, schedule.chapters, day.day_number, day.reputation, day.closing_summary())
		var want_progress: String = StoryText.PROGRESS_FMT % [day.reputation, second.min_reputation, 0, second.min_done]
		_expect(errs, str(card.get("head", "")) == StoryText.CARD_HEAD_FMT % ["1장", first.title] and str(card.get("mood", "")) == first.mood_text \
			and str(card.get("body", "")) == one_end[end] and str(card.get("progress", "")) == want_progress and not card.has("prior") and not card.has("prior_head"),
			"[① %s] 끝난 폐점의 카드가 꼴이 아니다 %s" % [end, str(card)])
		var after := _make_day(schedule, day.day_number + 1, day.reputation, Array(day.flags))
		_to_closing(after)
		var after_card := StoryText.closing_card(after.flags, schedule.chapters, after.day_number, after.reputation, after.closing_summary())
		_expect(errs, str(after_card.get("head", "")) == StoryText.CARD_HEAD_FMT % ["1장", first.title] and str(after_card.get("mood", "")) == first.mood_text \
			and not after_card.has("body") and not after_card.has("prior") and str(after_card.get("progress", "")).begins_with("다음 장까지"),
			"[① %s] 다음 날 폐점의 카드가 꼴이 아니다 %s" % [end, str(after_card)])
		_expect(errs, StoryText.title_name(after.flags, schedule.chapters) == StoryText.TITLE_FMT % ["1장", first.title], "[① %s] 다음 날 처음 화면에 1장 이름이 없다" % end)

	# ② 8일차 폐점(평판 30 · 1장 뒤 해낸 5): 2장의 문이 열리고 카드는 2장의 머리와 열림 글
	var after_one: Array = _flags_with([SEEN, StoryLine.done_flag(CHAPTER_ID, 5, "kept", CH1_DONE_AT)], CH1_DONE_AT + 5)
	var day8 := _make_day(schedule, 8, 30, after_one)
	_to_closing(day8)
	var open_flag := StoryLine.open_flag(HEARING_ID, 9, StoryLine.BASE_BRANCH)
	_expect(errs, day8.flags.has(open_flag), "[②] 8일차 폐점에 %s가 없다 %s" % [open_flag, str(day8.flags)])
	var open_card := StoryText.closing_card(day8.flags, schedule.chapters, day8.day_number, day8.reputation, day8.closing_summary())
	_expect(errs, str(open_card.get("head", "")) == StoryText.CARD_HEAD_FMT % ["2장", second.title] and str(open_card.get("body", "")) == second.open_text, "[②] 열린 폐점의 카드가 2장의 머리 · 열림 글이 아니다 %s" % str(open_card))
	var morning: Array = Array(day8.flags)

	# ③ 9일차: 줄의 머리가 열쇠 · 꼬리표 · 사연 = dialogue + base 문단
	var day9 := _make_day(schedule, 9, 30, morning)
	var info := day9.current_chapter_info()
	_expect(errs, day9.data.commissions[0].resource_path == HEARING_KEY_PATH and day9.current_commission().resource_path == HEARING_KEY_PATH, "[③] 9일차 줄의 머리가 열쇠 의뢰가 아니다")
	_expect(errs, not info.is_empty() and bool(info["is_key"]) and int(info["index"]) == 1 and StoryText.chapter_tag(1) == " · 이야기 2장", "[③] 열쇠 손님의 장 정보 · 꼬리표")
	_expect(errs, day9.current_dialogue() == key.commission.dialogue + "\n" + _branch_paragraph(second, "base"), "[③] 사연이 dialogue + base 문단이 아니다")

	# ④ 열쇠를 9일차에 정산해 장이 끝나도 11일차에 곁 이야기가 둘째 자리에 선다
	var settled := _make_day(schedule, 9, 30, morning)
	_to_closing(settled, _hat_record(true))
	_expect(errs, str(StoryLine.state(settled.flags, &"hearing")["state"]) == StoryLine.DONE, "[④] 9일차 정산 뒤 2장이 끝나지 않았다")
	var day10 := _make_day(schedule, 10, settled.reputation, Array(settled.flags))
	_to_closing(day10)
	var day11 := _make_day(schedule, 11, day10.reputation, Array(day10.flags))
	_expect(errs, day11.data.commissions.size() >= 2 and day11.data.commissions[1].resource_path == HEARING_SIDE_PATH, "[④] 11일차 줄의 둘째 자리가 곁 이야기가 아니다")

	# ⑤ 날을 건너뛰지 않고 걷는다: 해냄 · 못 해냄 · 끝내 돌려보냄이 각각 kept · failed · declined로 끝나고 그 폐점 카드의 body가 끝 글이다
	for end in ["kept", "failed"]:
		var settle_day := _make_day(schedule, 9, 30, morning)
		_to_closing(settle_day, _hat_record(end == "kept"))
		_check_end(errs, settle_day, 9, end, str(two_end[end]), 1)
	var walked_flags: Array = morning
	var walked: DayState = null
	var key_days: Array[int] = []
	var side_on_11 := false
	for n in range(9, 25):
		walked = _make_day(schedule, n, 30, walked_flags)
		var in_line := walked.data.commissions.any(func(c: Commission) -> bool: return c.resource_path == HEARING_KEY_PATH)
		if in_line:
			key_days.append(n)
		if n == 11 and walked.data.commissions.any(func(c: Commission) -> bool: return c.resource_path == HEARING_SIDE_PATH):
			side_on_11 = true
		_to_closing(walked, null, true)
		walked_flags = Array(walked.flags)
		if key_days.size() >= 3:
			break
		_expect(errs, str(StoryLine.state(walked.flags, &"hearing")["state"]) == StoryLine.OPEN, "[⑤] %d일차 · 돌려보냄 %d번 뒤에 장이 닫혔다" % [n, key_days.size()])
	print("T250 keydays,%s" % str(key_days))
	_expect(errs, key_days.size() == 3 and key_days[0] == 9, "[⑤] 열쇠가 9일차와 그 뒤 두 번 더 오지 않았다 %s" % str(key_days))
	_expect(errs, side_on_11, "[⑤] 11일차에 곁 이야기가 서지 않았다")
	if key_days.size() == 3:
		_expect(errs, key_days[1] >= 11 and key_days[2] >= key_days[1] + 2, "[⑤] 다시 온 날이 뜸(2일)보다 이르다 %s" % str(key_days))
		_check_end(errs, walked, key_days[2], "declined", second.end_text_declined, 1)

	# ⑥ 2장이 끝난 다음 날(3장이 있는 실제 일정 — 계획 068b v2): 카드가 서고(2장의 머리 · 형편 · 3장까지의 진행, body 없음) 처음 화면에 2장 이름이 남는다. 마지막 장 뒤의 조용함은 T258 ⑥
	var quiet := _make_day(schedule, 10, settled.reputation, Array(settled.flags))
	_to_closing(quiet)
	var quiet_card := StoryText.closing_card(quiet.flags, schedule.chapters, quiet.day_number, quiet.reputation, quiet.closing_summary())
	var third := schedule.chapters[2] as StoryChapter
	_expect(errs, str(quiet_card.get("head", "")) == StoryText.CARD_HEAD_FMT % ["2장", second.title] and str(quiet_card.get("mood", "")) == second.mood_text \
		and not quiet_card.has("body") and not quiet_card.has("prior") and str(quiet_card.get("progress", "")) == StoryText.PROGRESS_FMT % [quiet.reputation, third.min_reputation, 0, third.min_done],
		"[⑥] 2장이 끝난 다음 날 폐점의 카드가 2장의 머리 · 형편 · 3장까지의 진행이 아니다 %s" % str(quiet_card))
	_expect(errs, StoryText.title_name(quiet.flags, schedule.chapters) == StoryText.TITLE_FMT % ["2장", second.title], "[⑥] 2장이 끝난 다음 날 처음 화면에 2장 이름이 없다")

	# ⑦ 7일차 폐점(첫날 8 < 9): 다른 조건이 다 차도 열리지 않고 진행 줄이 all_but_day
	var day7 := _make_day(schedule, 7, 40, after_one)
	_to_closing(day7)
	var early := false
	for flag in day7.flags:
		if flag.begins_with(StoryLine.OPEN_PREFIX + HEARING_ID + "."):
			early = true
	_expect(errs, not early, "[⑦] 7일차 폐점에 2장이 열렸다 %s" % str(day7.flags))
	var progress := StoryLine.progress(day7.flags, schedule.chapters, 7, day7.reputation)
	_expect(errs, not progress.is_empty() and bool(progress["all_but_day"]) and int(progress["day_need"]) == 9, "[⑦] 7일차 폐점의 진행이 all_but_day · 9일차가 아니다 %s" % str(progress))
	return "OK" if errs.is_empty() else " / ".join(errs)


# ================================================================ T249 (2장의 데이터 — 계획 068, 장은 꺼진 채 파일만 본다)

const CHAPTER_DIR := "res://data/story/"
const TALE_DIR := "res://data/tales/"
const OPPONENT_DIR := "res://data/opponents/"
const HEARING_PATH := "res://data/story/chapter_02.tres"
const LEDGER_PATH := "res://data/story/chapter_03.tres"
const SCAR_PATH := "res://data/story/chapter_04.tres"
const FIGHTS_PER_DAY := 3


func _res_files(dir_path: String) -> PackedStringArray:
	var out := PackedStringArray()
	for file in DirAccess.get_files_at(dir_path):
		var name := file.trim_suffix(".remap")
		if name.get_extension() == "tres":
			out.append(dir_path.path_join(name))
	out.sort()
	return out


func _combo_key(commission: Commission) -> String:
	var kinds := ""
	var part := "-"
	for condition in commission.conditions:
		var script: Script = condition.get_script()
		kinds += script.resource_path.get_file() + "+"
		if condition is TargetPartCondition:
			part = str(int((condition as TargetPartCondition).target_part))
		elif condition is SequenceCondition and not (condition as SequenceCondition).steps.is_empty():
			part = str(int((condition as SequenceCondition).steps[0].part))
		elif condition is ProvokeCondition and (condition as ProvokeCondition).finish_part >= 0:
			part = str((condition as ProvokeCondition).finish_part)
	var who := commission.opponent.resource_path.get_file() if commission.opponent != null else "-"
	var mods: Array[String] = []
	for modifier in commission.modifiers:
		var mod_path: String = modifier.get_script().resource_path.get_file()
		if modifier.get("kind") != null:
			mod_path += ":%d" % int(modifier.get("kind"))
		mods.append(mod_path)
	mods.sort()
	if not mods.is_empty():
		who += "|+" + "+".join(mods)
	return "%s|%s|%s" % [kinds, part, who]


func _opp_file(commission: Commission) -> String:
	return commission.opponent.resource_path.get_file() if commission.opponent != null else ""


## 일정의 첫 바퀴에서 그 상대가 처음 서는 날(앞 셋 · requires_flags가 빈 의뢰만, 짝 포함). 없으면 0 — story_tests의 _first_seen과 같은 셈.
func _first_seen_day(schedule: DaySchedule, opponent_file: String) -> int:
	var lap := 0
	for data in schedule.days:
		if data != null:
			lap += 1
	for n in range(1, lap + 1):
		var standing := 0
		for commission in schedule.day_for(n).commissions:
			if commission == null or not commission.requires_flags.is_empty():
				continue
			standing += 1
			if standing > FIGHTS_PER_DAY:
				break
			if _opp_file(commission) == opponent_file or (commission.partner != null and _opp_file(commission.partner) == opponent_file):
				return n
	return 0


func t249_chapter_two_data() -> String:
	var errs: Array[String] = []
	var chapter := load(HEARING_PATH) as StoryChapter
	var key := load(TALE_DIR + "hearing_anselmo.tres") as TaleData
	var side := load(TALE_DIR + "market_silvio.tres") as TaleData
	if chapter == null or key == null or side == null or key.commission == null or side.commission == null:
		return "2장 · 이야기 · 의뢰 중 읽지 못한 것이 있다"
	_base_schedule = Old14.schedule()
	# ① 장
	_expect(errs, String(chapter.id) == "hearing" and chapter.title == "조례의 모자" and chapter.key_tale == &"hearing_anselmo", "[①] id · 제목 · 열쇠 이야기")
	_expect(errs, chapter.side_tales.size() == 4 and chapter.side_tales[0] == &"market_silvio" and chapter.side_tales[1] == &"dyers_1" and chapter.side_tales[2] == &"dyers_2" and chapter.side_tales[3] == &"dyers_3", "[①] 곁 이야기가 market_silvio · dyers_1~3 넷이 아니다")
	_expect(errs, chapter.retry_limit == 0 and chapter.requires_flags.is_empty() and chapter.prologue_text == "" and chapter.prologue_resume_text == "", "[①] 다시 청함 · 요구 표시 · 서장이 있다")
	_expect(errs, chapter.branches.size() == 1 and chapter.branches[0] != null, "[①] 갈래가 하나가 아니다(%d)" % chapter.branches.size())
	if chapter.branches.size() == 1 and chapter.branches[0] != null:
		var branch := chapter.branches[0]
		_expect(errs, String(branch.id) == "base" and branch.requires_flags.is_empty() and branch.after_chapter == &"" and branch.after_end == "", "[①] 갈래가 입력 없는 base가 아니다")
		_expect(errs, branch.paragraph.strip_edges() != "" and not branch.paragraph.contains("\""), "[①] 갈래 문단이 비었거나 큰따옴표가 있다")
	var texts: Array[String] = [chapter.mood_text, chapter.open_text, chapter.end_text_kept, chapter.end_text_failed, chapter.end_text_declined]
	for text in texts:
		_expect(errs, text.strip_edges() != "", "[①] 장의 글 칸이 비었다")
	# ② 이야기
	_expect(errs, key.id == &"hearing_anselmo" and key.decline_returns == 2 and key.decline_wait_days == 2 and key.chapter == &"hearing" and key.chapter_wait_days == 0 and key.until_day == 0, "[②] 열쇠 이야기의 칸이 2 · 2 · 0이 아니다")
	_expect(errs, side.id == &"market_silvio" and side.decline_returns == 0 and side.chapter == &"hearing" and side.chapter_wait_days == 2 and side.until_day == 0, "[②] 곁 이야기의 칸이 0 · 2가 아니다")
	# ③ 의뢰
	var kc := key.commission
	_expect(errs, kc.conditions.size() == 1 and kc.conditions[0] is TargetPartCondition, "[③] 열쇠 의뢰의 조건이 TargetPartCondition 하나가 아니다")
	if kc.conditions.size() == 1 and kc.conditions[0] is TargetPartCondition:
		var cond := kc.conditions[0] as TargetPartCondition
		_expect(errs, cond.target_part == DuelTypes.Part.HAT and cond.graze_penalty == 0, "[③] 열쇠 의뢰가 모자 · 유효타만이 아니다")
	_expect(errs, _opp_file(kc) == "opponent_08.tres" and kc.opponent_wears_hat and kc.haggle_min_stars == 0, "[③] 열쇠 의뢰의 상대 · 모자 · 흥정")
	_expect(errs, kc.client_portrait != null and kc.client_portrait.resource_path.get_file() == "anselmo.png", "[③] 열쇠 의뢰의 그림이 anselmo.png가 아니다")
	var sc := side.commission
	_expect(errs, sc.conditions.size() == 1 and sc.conditions[0] is FirstBloodCondition, "[③] 곁 의뢰의 조건이 FirstBloodCondition 하나가 아니다")
	_expect(errs, _opp_file(sc) == "opponent_06.tres", "[③] 곁 의뢰의 상대가 opponent_06이 아니다")
	_expect(errs, sc.client_portrait != null and sc.client_portrait.resource_path.get_file() == "silvio.png", "[③] 곁 의뢰의 그림이 silvio.png가 아니다")
	for commission: Commission in [kc, sc]:
		var tag := commission.resource_path.get_file()
		_expect(errs, commission.sets_flags.is_empty() and commission.requires_flags.is_empty() and commission.excluded_flags.is_empty() and commission.partner == null, "[③ %s] 플래그 · 짝이 있다" % tag)
		_expect(errs, not commission.dialogue.contains("\""), "[③ %s] 사연에 큰따옴표가 있다" % tag)
	# ④ (일반) 장의 이야기 의뢰의 조합은 어느 다른 의뢰와도 같지 않다
	var all: Array[Commission] = CommissionLibrary.load_tree("res://data/commissions")
	for mine: Commission in [kc, sc]:
		var mine_key := _combo_key(mine)
		for other in all:
			if other.resource_path != mine.resource_path and _combo_key(other) == mine_key:
				errs.append("[④] %s와 %s의 조합이 같다(%s)" % [mine.resource_path.get_file(), other.resource_path.get_file(), mine_key])
	# ⑤ (일반) 모든 장의 열쇠 의뢰인 글이 마감 있는 이야기의 의뢰인 글과 같지 않다
	var deadline_names := {}
	for path in _res_files(TALE_DIR):
		var tale := load(path) as TaleData
		if tale != null and tale.until_day > 0 and tale.commission != null:
			deadline_names[tale.commission.client_name] = String(tale.id)
	var chapter_paths := _res_files(CHAPTER_DIR)
	for path in chapter_paths:
		var each := load(path) as StoryChapter
		if each == null:
			continue
		var key_tale := load(TALE_DIR + String(each.key_tale) + ".tres") as TaleData
		if key_tale == null or key_tale.commission == null:
			errs.append("[⑤] 장 %s의 열쇠 이야기를 읽지 못했다" % String(each.id))
			continue
		var who := key_tale.commission.client_name
		_expect(errs, not deadline_names.has(who), "[⑤] 장 %s의 열쇠 의뢰인 %s가 마감 있는 이야기 %s의 의뢰인과 같다" % [String(each.id), who, str(deadline_names.get(who, ""))])
	# ⑥ (일반) 곁 이야기의 상대가 처음 서는 날 + 1 ≤ 그 장의 min_day + chapter_wait_days
	for each: StoryChapter in _base_schedule.chapters:
		for side_id in each.side_tales:
			var side_tale := load(TALE_DIR + String(side_id) + ".tres") as TaleData
			if side_tale == null or side_tale.commission == null or side_tale.commission.opponent == null:
				continue
			var seen := _first_seen_day(_base_schedule, _opp_file(side_tale.commission))
			if seen > 0:
				_expect(errs, seen + 1 <= each.min_day + side_tale.chapter_wait_days, "[⑥] 곁 %s의 상대가 처음 서는 날 %d + 1이 장 %s의 첫날 %d보다 늦다" % [String(side_id), seen, String(each.id), each.min_day + side_tale.chapter_wait_days])
	return "OK" if errs.is_empty() else " / ".join(errs)


func t257_chapter_three_data() -> String:
	var errs: Array[String] = []
	var chapter := load(LEDGER_PATH) as StoryChapter
	var key := load(TALE_DIR + "ledger_serafina.tres") as TaleData
	var side := load(TALE_DIR + "amends_leandro.tres") as TaleData
	var proxy := load("res://data/commissions/variants/proxy_challenge.tres") as Commission
	var noble := load("res://data/commissions/variants/noble_baker.tres") as Commission
	if chapter == null or key == null or side == null or key.commission == null or side.commission == null or proxy == null or noble == null:
		return "3장 · 이야기 · 의뢰 중 읽지 못한 것이 있다"
	_base_schedule = Old14.schedule()
	# ① 장
	_expect(errs, String(chapter.id) == "ledger" and chapter.title == "건너편의 장부" and chapter.key_tale == &"ledger_serafina", "[①] id · 제목 · 열쇠 이야기")
	_expect(errs, chapter.side_tales.size() == 4 and chapter.side_tales[0] == &"amends_leandro" and chapter.side_tales[1] == &"appeal_1" and chapter.side_tales[2] == &"appeal_2" and chapter.side_tales[3] == &"appeal_3", "[①] 곁 이야기가 amends_leandro · appeal_1~3 넷이 아니다(083 결정 2373)")
	_expect(errs, chapter.retry_limit == 0 and chapter.requires_flags.is_empty() and chapter.prologue_text == "" and chapter.prologue_resume_text == "", "[①] 다시 청함 · 요구 표시 · 서장이 있다")
	_expect(errs, chapter.branches.size() == 2 and chapter.branches[0] != null and chapter.branches[1] != null, "[①] 갈래가 둘이 아니다(%d)" % chapter.branches.size())
	var longest := 0
	if chapter.branches.size() == 2 and chapter.branches[0] != null and chapter.branches[1] != null:
		var bent := chapter.branches[0]
		var base := chapter.branches[1]
		_expect(errs, String(bent.id) == "bent" and bent.requires_flags == PackedStringArray(["story.oath_bent"]) and bent.after_chapter == &"" and bent.after_end == "", "[①] 첫 갈래가 story.oath_bent를 요구하는 bent가 아니다")
		_expect(errs, String(base.id) == "base" and base.requires_flags.is_empty() and base.after_chapter == &"" and base.after_end == "", "[①] 둘째 갈래가 입력 없는 base가 아니다")
		for branch in [bent, base]:
			_expect(errs, branch.paragraph.strip_edges() != "" and not branch.paragraph.contains("\""), "[①] 갈래 %s의 문단이 비었거나 큰따옴표가 있다" % String(branch.id))
			longest = maxi(longest, branch.paragraph.length())
	var texts: Array[String] = [chapter.title, chapter.mood_text, chapter.open_text, chapter.end_text_kept, chapter.end_text_failed, chapter.end_text_declined]
	for text in texts:
		_expect(errs, text.strip_edges() != "", "[①] 장의 글 칸이 비었다")
	var problems := StoryText.text_problems([chapter], [key])
	_expect(errs, problems.is_empty(), "[①] 글 한도: %s" % ", ".join(problems))
	for end_text in [chapter.end_text_kept, chapter.end_text_failed, chapter.end_text_declined]:
		_expect(errs, end_text.contains("바스티아노"), "[①] 끝 글에 바스티아노가 없다")
	_expect(errs, chapter.end_text_kept.contains("한 쪽") and not chapter.end_text_failed.contains("한 쪽") and not chapter.end_text_declined.contains("한 쪽"), "[①] '한 쪽'이 end_text_kept에만 있어야 한다")
	# ② 이야기
	_expect(errs, key.id == &"ledger_serafina" and key.decline_returns == 2 and key.decline_wait_days == 2 and key.chapter == &"ledger" and key.chapter_wait_days == 0 and key.until_day == 0, "[②] 열쇠 이야기의 칸이 2 · 2 · 0이 아니다")
	_expect(errs, side.id == &"amends_leandro" and side.decline_returns == 0 and side.chapter == &"ledger" and side.chapter_wait_days == 2 and side.until_day == 0, "[②] 곁 이야기의 칸이 0 · 2가 아니다")
	# ③ 의뢰
	var kc := key.commission
	_expect(errs, kc.conditions.size() == 1 and kc.conditions[0] is SparCondition, "[③] 열쇠 의뢰의 조건이 SparCondition 하나가 아니다")
	if kc.conditions.size() == 1 and kc.conditions[0] is SparCondition:
		_expect(errs, (kc.conditions[0] as SparCondition).topples_needed == 3, "[③] 열쇠 의뢰의 무너뜨림이 3이 아니다")
	_expect(errs, _opp_file(kc) == "opponent_04.tres" and kc.haggle_min_stars == 0, "[③] 열쇠 의뢰의 상대 · 흥정")
	_expect(errs, kc.client_name == proxy.client_name, "[③] 열쇠 의뢰의 client_name이 proxy_challenge와 다르다")
	_expect(errs, kc.client_portrait != null and kc.client_portrait.resource_path.get_file() == "serafina.png", "[③] 열쇠 의뢰의 그림이 serafina.png가 아니다")
	var sc := side.commission
	_expect(errs, sc.conditions.size() == 1 and sc.conditions[0] is HoldCondition, "[③] 곁 의뢰의 조건이 HoldCondition 하나가 아니다")
	_expect(errs, _opp_file(sc) == "opponent_07.tres", "[③] 곁 의뢰의 상대가 opponent_07이 아니다")
	_expect(errs, sc.client_name == noble.client_name, "[③] 곁 의뢰의 client_name이 noble_baker와 다르다")
	_expect(errs, sc.client_portrait != null and sc.client_portrait.resource_path.get_file() == "leandro.png", "[③] 곁 의뢰의 그림이 leandro.png가 아니다")
	for commission: Commission in [kc, sc]:
		var tag := commission.resource_path.get_file()
		_expect(errs, commission.sets_flags.is_empty() and commission.requires_flags.is_empty() and commission.excluded_flags.is_empty() and commission.success_flags.is_empty() and commission.partner == null, "[③ %s] 플래그 · 짝이 있다" % tag)
	# ④ 사연의 귀띔
	var key_text := kc.dialogue
	_expect(errs, not key_text.contains("\n") and key_text.contains("물러") and key_text.contains("옆으로") and not key_text.contains("높이만"), "[④] 열쇠 사연이 한 문단이 아니거나 귀띔(물러 · 옆으로)이 없다")
	var side_paragraphs := sc.dialogue.split("\n", false)
	_expect(errs, side_paragraphs.size() == 2 and side_paragraphs[0].contains("붙") and sc.dialogue.length() <= StoryText.DIALOGUE_MAX, "[④] 곁 사연이 문단 둘 · 첫 문단의 '붙' · 280자 안이 아니다")
	for text in [key_text, sc.dialogue]:
		_expect(errs, not text.contains("크게 휘두") and not text.contains("\""), "[④] 사연에 '크게 휘두'나 큰따옴표가 있다")
	_expect(errs, StoryText.compose_dialogue(key_text, "가".repeat(longest)).length() <= StoryText.DIALOGUE_MAX, "[④] 열쇠 사연 + 가장 긴 갈래 문단이 %d자를 넘는다" % StoryText.DIALOGUE_MAX)
	# ⑤ T249의 일반 규칙을 이 장에 건다
	var all: Array[Commission] = CommissionLibrary.load_tree("res://data/commissions")
	for mine: Commission in [kc, sc]:
		var mine_key := _combo_key(mine)
		for other in all:
			if other.resource_path != mine.resource_path and _combo_key(other) == mine_key:
				errs.append("[⑤] %s와 %s의 조합이 같다(%s)" % [mine.resource_path.get_file(), other.resource_path.get_file(), mine_key])
	for path in _res_files(TALE_DIR):
		var tale := load(path) as TaleData
		if tale != null and tale.until_day > 0 and tale.commission != null:
			_expect(errs, tale.commission.client_name != kc.client_name, "[⑤] 열쇠 의뢰인 %s가 마감 있는 이야기 %s의 의뢰인과 같다" % [kc.client_name, String(tale.id)])
	var old_day := int(Old14.OLD_GATES[String(chapter.id)]["min_day"])
	var seen := _first_seen_day(_base_schedule, _opp_file(sc))
	if seen > 0:
		_expect(errs, seen + 1 <= old_day + side.chapter_wait_days, "[⑤] 곁의 상대가 처음 서는 날 %d + 1이 3장 곁의 첫날 %d보다 늦다" % [seen, old_day + side.chapter_wait_days])
	return "OK" if errs.is_empty() else " / ".join(errs)


func t259_chapter_four_data() -> String:
	var errs: Array[String] = []
	var chapter := load(SCAR_PATH) as StoryChapter
	var key := load(TALE_DIR + "scar_nino.tres") as TaleData
	var side := load(TALE_DIR + "guild_matteo.tres") as TaleData
	var boar := load("res://data/commissions/variants/boar_drive.tres") as Commission
	if chapter == null or key == null or side == null or key.commission == null or side.commission == null or boar == null:
		return "4장 · 이야기 · 의뢰 중 읽지 못한 것이 있다"
	_base_schedule = Old14.schedule()
	# ① 장
	_expect(errs, String(chapter.id) == "scar" and chapter.title == "다친 손" and chapter.key_tale == &"scar_nino", "[①] id · 제목 · 열쇠 이야기")
	_expect(errs, chapter.side_tales.size() == 1 and chapter.side_tales[0] == &"guild_matteo", "[①] 곁 이야기가 guild_matteo 하나가 아니다")
	_expect(errs, chapter.retry_limit == 0, "[①] retry_limit이 0이 아니다")
	var longest := 0
	var page_has_jjok := false
	var other_has_jjok := false
	if chapter.branches.size() == 2 and chapter.branches[0] != null and chapter.branches[1] != null:
		var page := chapter.branches[0]
		var base := chapter.branches[1]
		_expect(errs, String(page.id) == "page" and page.after_chapter == &"ledger" and page.after_end == "kept" and page.requires_flags.is_empty(), "[①] 첫 갈래가 3장 kept를 따르는 page가 아니다")
		_expect(errs, String(base.id) == "base" and base.requires_flags.is_empty() and base.after_chapter == &"" and base.after_end == "", "[①] 둘째 갈래가 입력 없는 base가 아니다")
		for branch in [page, base]:
			_expect(errs, branch.paragraph.strip_edges() != "", "[①] 갈래 %s의 문단이 비었다" % String(branch.id))
			longest = maxi(longest, branch.paragraph.length())
		page_has_jjok = page.paragraph.contains("쪽")
		other_has_jjok = base.paragraph.contains("쪽")
	else:
		errs.append("[①] 갈래가 둘이 아니다(%d)" % chapter.branches.size())
	_expect(errs, page_has_jjok and not other_has_jjok, "[①] '쪽'이 갈래 문단 가운데 page에만 있어야 한다")
	var texts: Array[String] = [chapter.title, chapter.mood_text, chapter.open_text, chapter.end_text_kept, chapter.end_text_failed, chapter.end_text_declined]
	for text in texts:
		_expect(errs, text.strip_edges() != "", "[①] 장의 글 칸이 비었다")
	var problems := StoryText.text_problems([chapter], [key])
	_expect(errs, problems.is_empty(), "[①] 글 한도: %s" % ", ".join(problems))
	for end_text in [chapter.end_text_kept, chapter.end_text_failed, chapter.end_text_declined]:
		_expect(errs, end_text.contains("바스티아노"), "[①] 끝 글에 바스티아노가 없다")
	# ② 이야기
	_expect(errs, key.id == &"scar_nino" and key.decline_returns == 2 and key.decline_wait_days == 2 and key.chapter == &"scar" and key.chapter_wait_days == 0 and key.until_day == 0, "[②] 열쇠 이야기의 칸이 2 · 2 · 0이 아니다")
	_expect(errs, side.id == &"guild_matteo" and side.decline_returns == 0 and side.chapter == &"scar" and side.chapter_wait_days == 2 and side.until_day == 0, "[②] 곁 이야기의 칸이 0 · 2가 아니다")
	# ③ 의뢰
	var kc := key.commission
	_expect(errs, kc.conditions.size() == 1 and kc.conditions[0] is TargetPartCondition, "[③] 열쇠 의뢰의 조건이 TargetPartCondition 하나가 아니다")
	if kc.conditions.size() == 1 and kc.conditions[0] is TargetPartCondition:
		var cond := kc.conditions[0] as TargetPartCondition
		_expect(errs, cond.target_part == DuelTypes.Part.SWORD_HAND and cond.graze_penalty > 0 and cond.target_label == "", "[③] 열쇠 의뢰가 칼 든 손 · 스침도 보는 · 이름표 빈 조건이 아니다")
	_expect(errs, _opp_file(kc) == "opponent_10.tres" and not kc.opponent_wears_hat and kc.haggle_min_stars == 0, "[③] 열쇠 의뢰의 상대 · 모자 · 흥정")
	_expect(errs, kc.opponent_posture_max == 7 and kc.opponent_recover_posture == 4, "[③] 니노의 손 의뢰 자세가 7 · 4와 다르다")
	_expect(errs, kc.client_portrait != null and kc.client_portrait.resource_path.get_file() == "nino.png", "[③] 열쇠 의뢰의 그림이 nino.png가 아니다")
	var sc := side.commission
	_expect(errs, sc.conditions.size() == 1 and sc.conditions[0] is HoldCondition, "[③] 곁 의뢰의 조건이 HoldCondition 하나가 아니다")
	if sc.conditions.size() == 1 and sc.conditions[0] is HoldCondition:
		var hold := sc.conditions[0] as HoldCondition
		_expect(errs, hold.blocks_needed > 0 and hold.early_touch_penalty > 0, "[③] 곁 의뢰의 받아냄 · 감점이 0이다")
	_expect(errs, _opp_file(sc) == "opponent_08.tres" and sc.client_name == boar.client_name, "[③] 곁 의뢰의 상대 · client_name(boar_drive와 같아야 한다)")
	_expect(errs, sc.reputation_effect.has("win"), "[③] 곁 의뢰의 reputation_effect에 win이 없다")
	_expect(errs, sc.client_portrait != null and sc.client_portrait.resource_path.get_file() == "matteo.png", "[③] 곁 의뢰의 그림이 matteo.png가 아니다")
	for commission: Commission in [kc, sc]:
		var tag := commission.resource_path.get_file()
		_expect(errs, commission.sets_flags.is_empty() and commission.requires_flags.is_empty() and commission.excluded_flags.is_empty() and commission.success_flags.is_empty() and commission.partner == null, "[③ %s] 플래그 · 짝이 있다" % tag)
	var all: Array[Commission] = CommissionLibrary.load_tree("res://data/commissions")
	for other in all:
		if other.resource_path != kc.resource_path:
			_expect(errs, other.client_name != kc.client_name, "[③] 열쇠 의뢰인 %s가 %s에도 있다" % [kc.client_name, other.resource_path.get_file()])
	# ④ 사연의 귀띔
	var key_text := kc.dialogue
	_expect(errs, not key_text.contains("\n") and key_text.contains("막히면") and key_text.contains("칼 쪽 위") and not key_text.contains("피 없이"), "[④] 열쇠 사연이 한 문단이 아니거나 귀띔(막히면 · 칼 쪽 위)이 없거나 '피 없이'가 있다")
	var side_paragraphs := sc.dialogue.split("\n", false)
	var side_opp := sc.opponent as OpponentData
	var side_habit_blocked: bool = side_opp != null and not side_opp.habits.is_empty() and side_opp.habits[0].trigger == HabitData.Trigger.BLOCKED_STREAK
	var side_word := "막히면" if side_habit_blocked else "빗금"
	var side_last := ""
	if side_paragraphs.size() == 2:
		var first_sentences := side_paragraphs[0].rstrip(".").split(". ", false)
		side_last = first_sentences[first_sentences.size() - 1]
	_expect(errs, side_paragraphs.size() == 2 and side_last.contains(side_word) and (side_habit_blocked or not sc.dialogue.contains("크게 휘두")) and sc.dialogue.length() <= StoryText.DIALOGUE_MAX, "[④] 곁 사연이 문단 둘 · 첫 문단 끝 문장의 '%s'(스친 부위면 '크게 휘두' 없음) · 280자 안이 아니다" % side_word)
	for text in [key_text, sc.dialogue]:
		_expect(errs, not text.contains("\"") and not _has_ascii_digit(text), "[④] 사연에 큰따옴표나 아라비아 숫자가 있다")
	_expect(errs, StoryText.compose_dialogue(key_text, "가".repeat(longest)).length() <= StoryText.DIALOGUE_MAX, "[④] 열쇠 사연 + 가장 긴 갈래 문단이 %d자를 넘는다" % StoryText.DIALOGUE_MAX)
	# ⑤ T249의 일반 규칙을 이 장에 건다
	for mine: Commission in [kc, sc]:
		var mine_key := _combo_key(mine)
		for other in all:
			if other.resource_path != mine.resource_path and _combo_key(other) == mine_key:
				errs.append("[⑤] %s와 %s의 조합이 같다(%s)" % [mine.resource_path.get_file(), other.resource_path.get_file(), mine_key])
	for path in _res_files(TALE_DIR):
		var tale := load(path) as TaleData
		if tale != null and tale.until_day > 0 and tale.commission != null:
			_expect(errs, tale.commission.client_name != kc.client_name, "[⑤] 열쇠 의뢰인 %s가 마감 있는 이야기 %s의 의뢰인과 같다" % [kc.client_name, String(tale.id)])
	var old_day := int(Old14.OLD_GATES[String(chapter.id)]["min_day"])
	var seen := _first_seen_day(_base_schedule, _opp_file(sc))
	if seen > 0:
		_expect(errs, seen + 1 <= old_day + side.chapter_wait_days, "[⑤] 곁의 상대가 처음 서는 날 %d + 1이 4장 곁의 첫날 %d보다 늦다" % [seen, old_day + side.chapter_wait_days])
	return "OK" if errs.is_empty() else " / ".join(errs)


func _has_ascii_digit(text: String) -> bool:
	for i in text.length():
		if text.unicode_at(i) >= 48 and text.unicode_at(i) <= 57:
			return true
	return false


# ================================================================ T260 (실제 일정의 3장 → 4장 — 계획 070)

const SCAR_ID := "scar"
const LEDGER_FIRST_DAY := 11
const LEDGER_DONE_AT := 19


## 2장까지 끝난 flags(3장 첫날 11 · 10일차 폐점에 3장이 열린다).
func _flags_after_two() -> Array:
	return _flags_with([SEEN, StoryLine.done_flag(CHAPTER_ID, 5, "kept", CH1_DONE_AT), StoryLine.done_flag("hearing", 9, "kept", 14)], 16)


## 3장(ledger)이 end로 끝나는 폐점의 하루(3장 첫날 11). 못 찾으면 null.
func _chapter_three_end_day(schedule: DaySchedule, end: String) -> DayState:
	var day10 := _make_day(schedule, 10, 30, _flags_after_two())
	_to_closing(day10)
	var flags_list: Array = Array(day10.flags)
	if end != "declined":
		var day11 := _make_day(schedule, LEDGER_FIRST_DAY, 30, flags_list)
		_to_closing(day11, _spar_record(end == "kept"))
		return day11
	for n in range(LEDGER_FIRST_DAY, 27):
		var day := _make_day(schedule, n, 30, flags_list)
		_to_closing(day, null, true)
		flags_list = Array(day.flags)
		if str(StoryLine.state(day.flags, &"ledger")["state"]) == StoryLine.DONE:
			return day
	return null


## 3장이 end로 끝나고(첫날 11 · 해낸 19) 그 뒤 해낸 일이 after_done인 flags. 폐점을 직접 지을 때 쓴다.
func _flags_after_three(end: String, after_done: int) -> Array:
	return _flags_with([SEEN, StoryLine.done_flag(CHAPTER_ID, 5, "kept", CH1_DONE_AT), StoryLine.done_flag("hearing", 9, "kept", 14),
		StoryLine.done_flag(LEDGER_ID, LEDGER_FIRST_DAY, end, LEDGER_DONE_AT)], LEDGER_DONE_AT + after_done)


## 열쇠(칼 든 손 · 스침도)의 판: won이면 칼 든 손에 유효타 하나, 아니면 못 침.
func _hand_record(commission: Commission, won: bool) -> DuelRecord:
	return _noble_record(commission, "full" if won else "failed")


func t260_chapter_three_to_four() -> String:
	var errs: Array[String] = []
	var first := _real_chapter()
	if first == null or _base_schedule.chapters.size() < 5:
		return "실제 일정에 장 다섯이 없다"
	var schedule := _base_schedule
	var third := schedule.chapters[2] as StoryChapter
	var fourth := schedule.chapters[3] as StoryChapter
	var key := load(TALE_DIR + "scar_nino.tres") as TaleData
	var side := load(TALE_DIR + "guild_matteo.tres") as TaleData
	if String(fourth.id) != SCAR_ID or key == null or side == null or key.commission == null or side.commission == null:
		return "4장 · 이야기 · 의뢰를 읽지 못했다"
	var key_path := key.commission.resource_path
	var side_path := side.commission.resource_path
	var three_end := {"kept": third.end_text_kept, "failed": third.end_text_failed, "declined": third.end_text_declined}
	var four_end := {"kept": fourth.end_text_kept, "failed": fourth.end_text_failed, "declined": fourth.end_text_declined}

	# ① 3장이 끝난 폐점 셋의 카드: 3장의 머리 · 형편 · 끝 글 · 4장까지의 진행(해낸 0), prior 없음
	for end in ["kept", "failed", "declined"]:
		var day := _chapter_three_end_day(schedule, end)
		if day == null:
			errs.append("[① %s] 3장이 끝나지 않았다" % end)
			continue
		var card := StoryText.closing_card(day.flags, schedule.chapters, day.day_number, day.reputation, day.closing_summary())
		var want_progress: String = StoryText.PROGRESS_FMT % [day.reputation, fourth.min_reputation, 0, fourth.min_done]
		_expect(errs, str(card.get("head", "")) == StoryText.CARD_HEAD_FMT % ["3장", third.title] and str(card.get("mood", "")) == third.mood_text \
			and str(card.get("body", "")) == three_end[end] and str(card.get("progress", "")) == want_progress and not card.has("prior") and not card.has("prior_head"),
			"[① %s] 3장이 끝난 폐점의 카드가 꼴이 아니다 %s" % [end, str(card)])

	# ② 13일차 폐점(3장 첫날 11 · 뒤 해낸 4 · 평판 30): 4장의 문이 열린다(3장 kept면 page, failed면 base). 카드는 4장의 머리와 열림 글
	var morning := {}
	for row: Array in [["page", "kept"], ["base", "failed"]]:
		var day13 := _make_day(schedule, 13, 30, _flags_after_three(String(row[1]), 4))
		_to_closing(day13)
		var want_flag := StoryLine.open_flag(SCAR_ID, 14, String(row[0]))
		_expect(errs, day13.flags.has(want_flag), "[②] %s: 13일차 폐점에 %s가 없다 %s" % [row[0], want_flag, str(day13.flags)])
		var open_card := StoryText.closing_card(day13.flags, schedule.chapters, day13.day_number, day13.reputation, day13.closing_summary())
		_expect(errs, str(open_card.get("head", "")) == StoryText.CARD_HEAD_FMT % ["4장", fourth.title] and str(open_card.get("body", "")) == fourth.open_text, "[②] %s: 열린 폐점의 카드가 4장의 머리 · 열림 글이 아니다 %s" % [row[0], str(open_card)])
		morning[String(row[0])] = Array(day13.flags)

	# ③ 14일차: 줄의 머리가 열쇠 · 꼬리표 · 사연 = dialogue + 그 갈래 문단(두 갈래 각각)
	for branch: String in morning:
		var day14 := _make_day(schedule, 14, 30, morning[branch])
		var info := day14.current_chapter_info()
		_expect(errs, day14.data.commissions[0].resource_path == key_path and day14.current_commission().resource_path == key_path, "[③] %s: 14일차 줄의 머리가 열쇠 의뢰가 아니다" % branch)
		_expect(errs, not info.is_empty() and bool(info["is_key"]) and int(info["index"]) == 3 and StoryText.chapter_tag(3) == " · 이야기 4장", "[③] %s: 열쇠 손님의 장 정보 · 꼬리표" % branch)
		_expect(errs, day14.current_dialogue() == key.commission.dialogue + "\n" + _branch_paragraph(fourth, branch), "[③] %s: 사연이 dialogue + %s 문단이 아니다" % [branch, branch])

	# ④ 열쇠를 14일차에 정산해 장이 끝나도 16일차에 곁 이야기가 둘째 자리에 선다
	var settled := _make_day(schedule, 14, 30, morning["base"])
	_to_closing(settled, _hand_record(key.commission, true))
	_expect(errs, str(StoryLine.state(settled.flags, &"scar")["state"]) == StoryLine.DONE, "[④] 14일차 정산 뒤 4장이 끝나지 않았다")
	var day15 := _make_day(schedule, 15, settled.reputation, Array(settled.flags))
	_to_closing(day15)
	var day16 := _make_day(schedule, 16, day15.reputation, Array(day15.flags))
	_expect(errs, day16.data.commissions.size() >= 2 and day16.data.commissions[1].resource_path == side_path, "[④] 16일차 줄의 둘째 자리가 곁 이야기가 아니다")

	# ⑤ 날을 건너뛰지 않고 걷는다: 해냄 · 못 해냄 · 끝내 돌려보냄이 각각 kept · failed · declined로 끝나고 그 폐점 카드의 body가 끝 글이다
	for end in ["kept", "failed"]:
		var settle_day := _make_day(schedule, 14, 30, morning["base"])
		_to_closing(settle_day, _hand_record(key.commission, end == "kept"))
		_check_end(errs, settle_day, 14, end, str(four_end[end]), 3)
	var walked_flags: Array = morning["base"]
	var walked: DayState = null
	var key_days: Array[int] = []
	var side_on_16 := false
	var both_on_same_day := false
	for n in range(14, 30):
		walked = _make_day(schedule, n, 30, walked_flags)
		var has_key := walked.data.commissions.any(func(c: Commission) -> bool: return c.resource_path == key_path)
		var has_side := walked.data.commissions.any(func(c: Commission) -> bool: return c.resource_path == side_path)
		if has_key:
			key_days.append(n)
		if n == 16 and has_side:
			side_on_16 = true
		if has_key and has_side:
			both_on_same_day = true
		_to_closing(walked, null, true)
		walked_flags = Array(walked.flags)
		if key_days.size() >= 3:
			break
		_expect(errs, str(StoryLine.state(walked.flags, &"scar")["state"]) == StoryLine.OPEN, "[⑤] %d일차 · 돌려보냄 %d번 뒤에 장이 닫혔다" % [n, key_days.size()])
	print("T260 keydays,%s both_same_day,%s" % [str(key_days), str(both_on_same_day)])
	_expect(errs, key_days.size() == 3 and key_days[0] == 14, "[⑤] 열쇠가 14일차와 그 뒤 두 번 더 오지 않았다 %s" % str(key_days))
	_expect(errs, side_on_16, "[⑤] 16일차에 곁 이야기가 서지 않았다")
	if key_days.size() == 3:
		_expect(errs, key_days[1] >= 16 and key_days[2] >= key_days[1] + 2, "[⑤] 다시 온 날이 뜸(2일)보다 이르다 %s" % str(key_days))
		_expect(errs, key_days[1] != 16 or both_on_same_day, "[⑤] 열쇠가 16일차에 다시 섰는데 곁과 같은 날이 아니다")
		_check_end(errs, walked, key_days[2], "declined", fourth.end_text_declined, 3)

	# ⑥ 4장이 끝난 다음 날(5장이 있는 실제 일정): 카드가 서고(4장의 머리 · 형편 · 5장까지의 진행, body 없음) 처음 화면에 4장 이름이 남는다. 마지막 장 뒤의 조용함은 T262 ⑥
	var fifth := schedule.chapters[4] as StoryChapter
	var quiet_card := StoryText.closing_card(day15.flags, schedule.chapters, day15.day_number, day15.reputation, day15.closing_summary())
	_expect(errs, str(quiet_card.get("head", "")) == StoryText.CARD_HEAD_FMT % ["4장", fourth.title] and str(quiet_card.get("mood", "")) == fourth.mood_text \
		and not quiet_card.has("body") and not quiet_card.has("prior") and not quiet_card.has("prior_head") and str(quiet_card.get("progress", "")) == StoryText.PROGRESS_FMT % [day15.reputation, fifth.min_reputation, 0, fifth.min_done],
		"[⑥] 4장이 끝난 다음 날 폐점의 카드가 4장의 머리 · 형편 · 5장까지의 진행이 아니다 %s" % str(quiet_card))
	_expect(errs, StoryText.title_name(day15.flags, schedule.chapters) == StoryText.TITLE_FMT % ["4장", fourth.title], "[⑥] 4장이 끝난 다음 날 처음 화면에 4장 이름이 없다")

	# ⑦ 12일차 폐점(3장 첫날 11 · 뒤 해낸 4 · 평판 30): 평판 · 해낸 일이 차도 열리지 않고 진행 줄이 날만 막는다(간격 3일 → 빠르면 14일차)
	var day12 := _make_day(schedule, 12, 30, _flags_after_three("kept", 4))
	_to_closing(day12)
	var early := false
	for flag in day12.flags:
		if flag.begins_with(StoryLine.OPEN_PREFIX + SCAR_ID + "."):
			early = true
	_expect(errs, not early, "[⑦] 12일차 폐점에 4장이 열렸다 %s" % str(day12.flags))
	var progress := StoryLine.progress(day12.flags, schedule.chapters, 12, day12.reputation)
	_expect(errs, not progress.is_empty() and bool(progress["all_but_day"]) and int(progress["day_need"]) == 14, "[⑦] 12일차 폐점의 진행이 all_but_day · 14일차가 아니다 %s" % str(progress))
	var early_card := StoryText.closing_card(day12.flags, schedule.chapters, 12, day12.reputation, day12.closing_summary())
	_expect(errs, str(early_card.get("progress", "")) == StoryText.PROGRESS_DAY_FMT % 14, "[⑦] 12일차 폐점 카드의 진행 줄이 날만 막는 꼴이 아니다 %s" % str(early_card))

	# ⑧ 바스티아노(opponent_10)를 거는 의뢰가 기본 일정의 머리 셋에는 없다 — 4장 열쇠로만 선다
	for day_data in schedule.days:
		for commission: Commission in day_data.commissions:
			_expect(errs, commission.opponent == null or commission.opponent.resource_path != "res://data/opponents/opponent_10.tres", "[⑧] 기본 일정의 의뢰가 바스티아노를 건다 %s" % commission.resource_path)
	_expect(errs, key.commission.opponent != null and key.commission.opponent.resource_path == "res://data/opponents/opponent_10.tres", "[⑧] 4장 열쇠 의뢰의 상대가 바스티아노가 아니다")
	return "OK" if errs.is_empty() else " / ".join(errs)


# ================================================================ T261 · T262 (5장 — 계획 071)

const EDICT_ID := "edict"
const EDICT_PATH := "res://data/story/chapter_05.tres"
const EDICT_KEY_ID := "edict_anselmo"
const EDICT_FIRST_DAY := 17
const SCAR_FIRST_DAY := 14
const SCAR_DONE_AT := 23


## 점수를 고정해 돌려주는 조건 — 열쇠 의뢰의 사본에 끼워 R04의 값(U1 · U2)과 상관없이 진 판 · 해낸 판을 만든다.
class EdictFixedScore extends CommissionCondition:
	var score := 0

	func describe() -> String:
		return "테스트용 고정 점수 %d" % score

	func evaluate(_record: DuelRecord) -> int:
		return score

	func explain(_record: DuelRecord) -> Array[String]:
		var lines: Array[String] = ["고정 점수 %d" % score]
		return lines


## 4장이 end로 끝나고(첫날 14 · 해낸 23) 그 뒤 해낸 일이 after_done인 flags. 폐점을 직접 지을 때 쓴다.
func _flags_after_four(end: String, after_done: int) -> Array:
	return _flags_with([SEEN, StoryLine.done_flag(CHAPTER_ID, 5, "kept", CH1_DONE_AT), StoryLine.done_flag("hearing", 9, "kept", 14),
		StoryLine.done_flag(LEDGER_ID, LEDGER_FIRST_DAY, "kept", LEDGER_DONE_AT), StoryLine.done_flag(SCAR_ID, SCAR_FIRST_DAY, end, SCAR_DONE_AT)], SCAR_DONE_AT + after_done)


## 4장(scar)이 end로 끝나는 폐점의 하루(13일차 폐점에 4장이 열리고 14일차부터 걷는다). 못 찾으면 null.
func _chapter_four_end_day(schedule: DaySchedule, end: String) -> DayState:
	var scar_key := load(TALE_DIR + "scar_nino.tres") as TaleData
	var day13 := _make_day(schedule, 13, 30, _flags_after_three("kept", 4))
	_to_closing(day13)
	var flags_list: Array = Array(day13.flags)
	if end != "declined":
		var day14 := _make_day(schedule, SCAR_FIRST_DAY, 30, flags_list)
		_to_closing(day14, _hand_record(scar_key.commission, end == "kept"))
		return day14
	for n in range(SCAR_FIRST_DAY, 30):
		var day := _make_day(schedule, n, 30, flags_list)
		_to_closing(day, null, true)
		flags_list = Array(day.flags)
		if str(StoryLine.state(day.flags, &"scar")["state"]) == StoryLine.DONE:
			return day
	return null


## 일정의 사본: 5장 열쇠 이야기의 의뢰만 고정 점수 조건으로 바꾼다(실제 일정 · 이야기 · 의뢰는 고치지 않는다).
func _scored_schedule(score: int) -> DaySchedule:
	var copy := _base_schedule.duplicate() as DaySchedule
	var tales: Array[TaleData] = []
	for tale in _base_schedule.tales:
		if String(tale.id) != EDICT_KEY_ID:
			tales.append(tale)
			continue
		var tale_copy := tale.duplicate() as TaleData
		var commission_copy := tale.commission.duplicate() as Commission
		var fixed := EdictFixedScore.new()
		fixed.score = score
		var conditions: Array[CommissionCondition] = [fixed]
		commission_copy.conditions = conditions
		tale_copy.commission = commission_copy
		tales.append(tale_copy)
	copy.tales = tales
	_kept.append(copy)
	return copy


## 오늘 줄에 그 이야기의 의뢰가 서 있는가(at_head면 머리인가).
func _stands(day: DayState, tale_id: String, at_head := false) -> bool:
	for tale in day.schedule.tales:
		if String(tale.id) != tale_id:
			continue
		for i in day.data.commissions.size():
			if TaleLine.same(tale.commission, day.data.commissions[i]):
				return i == 0 or not at_head
	return false


## 5장 열쇠를 plan(win · lose · decline — 열쇠가 설 때마다 하나씩, 모자라면 decline)대로 날을 건너뛰지 않고 걷는다.
## trace["days"] = 열쇠가 선 날, trace["tags"] = 그 날의 꼬리표 글. 장이 끝난 폐점의 하루를 돌려주고 40일 안에 안 끝나면 null.
func _walk_edict(plan: Array, start_flags: Array, trace: Dictionary) -> DayState:
	var flags_now: Array = start_flags
	var days: Array = trace["days"]
	var tags: Array = trace["tags"]
	for n in range(EDICT_FIRST_DAY, EDICT_FIRST_DAY + 40):
		var day := _make_day(_base_schedule, n, 30, flags_now)
		var stands := _stands(day, EDICT_KEY_ID)
		var action := "decline"
		if stands and days.size() < plan.size():
			action = String(plan[days.size()])
		if stands and action != "decline":
			day = _make_day(_scored_schedule(100 if action == "win" else 60), n, 30, flags_now)
		if stands:
			var info := day.current_chapter_info()
			var head := _stands(day, EDICT_KEY_ID, true)
			tags.append("%d:%s%s" % [n, str(day.tale_tag()) if head else "-", "r" if head and bool(info.get("retry_today", false)) else ""])
			days.append(n)
		var record: DuelRecord = _spar_record(action == "win") if stands and action != "decline" else null
		_to_closing(day, record, record == null)
		flags_now = Array(day.flags)
		if str(StoryLine.state(day.flags, StringName(EDICT_ID))["state"]) == StoryLine.DONE:
			return day
	return null


func t261_chapter_five_data() -> String:
	var errs: Array[String] = []
	var chapter := load(EDICT_PATH) as StoryChapter
	var key := load(TALE_DIR + "edict_anselmo.tres") as TaleData
	var hearing := load("res://data/commissions/story/hearing_anselmo.tres") as Commission
	var economy := load(Session.ECONOMY_PATH) as EconomyRules
	if chapter == null or key == null or key.commission == null or hearing == null or economy == null:
		return "5장 · 이야기 · 의뢰 중 읽지 못한 것이 있다"
	# ① 장
	_expect(errs, String(chapter.id) == EDICT_ID and chapter.title == "끝을 보는 결투" and chapter.key_tale == &"edict_anselmo", "[①] id · 제목 · 열쇠 이야기")
	_expect(errs, chapter.side_tales.is_empty(), "[①] 5장에 곁 이야기가 있다")
	_expect(errs, chapter.retry_limit == 2 and chapter.retry_wait_days == 3, "[①] 다시 청함이 2번 · 3일이 아니다(%d · %d)" % [chapter.retry_limit, chapter.retry_wait_days])
	_expect(errs, chapter.retry_paragraphs.size() == 2 and chapter.retry_paragraphs[0].strip_edges() != "" and chapter.retry_paragraphs[1].strip_edges() != "", "[①] 다시 청함의 문단이 둘이 아니거나 비었다")
	_expect(errs, chapter.retry_text.count("%d") == 1, "[①] retry_text에 %d가 하나가 아니다")
	var longest := 0
	var nino_in_letgo := false
	var nino_elsewhere := false
	if chapter.branches.size() == 2 and chapter.branches[0] != null and chapter.branches[1] != null:
		var letgo := chapter.branches[0]
		var base := chapter.branches[1]
		_expect(errs, String(letgo.id) == "letgo" and letgo.after_chapter == &"scar" and letgo.after_end == "kept" and letgo.requires_flags.is_empty(), "[①] 첫 갈래가 4장 kept를 따르는 letgo가 아니다")
		_expect(errs, String(base.id) == "base" and base.requires_flags.is_empty() and base.after_chapter == &"" and base.after_end == "", "[①] 둘째 갈래가 입력 없는 base가 아니다")
		for branch in [letgo, base]:
			_expect(errs, branch.paragraph.strip_edges() != "", "[①] 갈래 %s의 문단이 비었다" % String(branch.id))
			longest = maxi(longest, branch.paragraph.length())
		nino_in_letgo = letgo.paragraph.contains("니노")
		nino_elsewhere = base.paragraph.contains("니노")
	else:
		errs.append("[①] 갈래가 둘이 아니다(%d)" % chapter.branches.size())
	for text in chapter.retry_paragraphs:
		longest = maxi(longest, text.length())
		nino_elsewhere = nino_elsewhere or text.contains("니노")
	nino_elsewhere = nino_elsewhere or key.commission.dialogue.contains("니노")
	_expect(errs, nino_in_letgo and not nino_elsewhere, "[①] '니노'가 갈래 문단 · 다시 청함 문단 · 사연 가운데 letgo에만 있어야 한다")
	var texts: Array[String] = [chapter.title, chapter.mood_text, chapter.open_text, chapter.end_text_kept, chapter.end_text_failed, chapter.end_text_declined, chapter.retry_text]
	for text in texts:
		_expect(errs, text.strip_edges() != "", "[①] 장의 글 칸이 비었다")
	var problems := StoryText.text_problems([chapter], [key])
	_expect(errs, problems.is_empty(), "[①] 글 한도: %s" % ", ".join(problems))
	var digit_texts: Array[String] = [chapter.end_text_kept, chapter.end_text_failed, chapter.end_text_declined, chapter.retry_text.replace("%d", ""), key.commission.dialogue]
	for text in chapter.retry_paragraphs:
		digit_texts.append(text)
	for branch in chapter.branches:
		digit_texts.append(branch.paragraph)
	for text in digit_texts:
		_expect(errs, not _has_ascii_digit(text), "[①] 끝 글 · 다시 청함의 글 · 사연에 아라비아 숫자가 있다: %s" % text)
	# ② 이야기
	_expect(errs, key.id == &"edict_anselmo" and key.decline_returns == 2 and key.decline_wait_days == 2 and key.chapter == &"edict" and key.chapter_wait_days == 0 and key.until_day == 0, "[②] 열쇠 이야기의 칸이 2 · 2 · 0이 아니다")
	# ③ 의뢰
	var kc := key.commission
	_expect(errs, kc.conditions.size() == 1 and kc.conditions[0] is DisarmCondition, "[③] 열쇠 의뢰의 조건이 DisarmCondition 하나가 아니다")
	if kc.conditions.size() == 1 and kc.conditions[0] is DisarmCondition:
		var cond := kc.conditions[0] as DisarmCondition
		_expect(errs, cond.disarms_needed >= 3 and is_equal_approx(cond.min_margin, 0.5) and cond.hit_penalty == 40 and cond.partial_scores == PackedInt32Array([0, 20, 40]), "[③] 무장 해제 조건의 값(수 ≥ 3 · 0.5 · 40 · 0/20/40)이 R04와 다르다")
		_expect(errs, 100 - cond.hit_penalty <= economy.tip_floor, "[③] 출혈 하나(100 - %d)가 해냄(> %d)을 깨지 못한다" % [cond.hit_penalty, economy.tip_floor])
		_expect(errs, cond.graze_penalty <= 0 or cond.describe().contains("스침"), "[③] 스침 감점이 있는데 조건 글에 스침 구절이 없다: %s" % cond.describe())
	_expect(errs, _opp_file(kc) == "opponent_10.tres" and not kc.opponent_wears_hat and kc.opponent_posture_max == 0 and kc.opponent_recover_posture == 0, "[③] 열쇠 의뢰의 상대 · 모자 · 자세 칸(0 · 0)")
	_expect(errs, kc.client_portrait != null and kc.client_portrait.resource_path.get_file() == "anselmo.png", "[③] 열쇠 의뢰의 그림이 anselmo.png가 아니다")
	_expect(errs, kc.client_name == hearing.client_name and kc.haggle_min_stars == 0, "[③] 열쇠 의뢰인이 hearing_anselmo와 같은 글이 아니거나 흥정이 0이 아니다")
	_expect(errs, kc.sets_flags.is_empty() and kc.requires_flags.is_empty() and kc.excluded_flags.is_empty() and kc.success_flags.is_empty() and kc.partner == null, "[③] 열쇠 의뢰에 플래그 · 짝이 있다")
	# ④ 사연의 귀띔
	var key_text := kc.dialogue
	var sentences := key_text.rstrip(".").split(". ", false)
	var last_sentence: String = sentences[sentences.size() - 1] if not sentences.is_empty() else ""
	_expect(errs, not key_text.contains("\n") and last_sentence.contains("막히면") and last_sentence.contains("크게 휘두"), "[④] 열쇠 사연이 한 문단이 아니거나 끝 문장에 막히면 · 크게 휘두가 없다")
	_expect(errs, key_text.contains("받아넘긴") and key_text.contains("칼 쥔 쪽 위") and not key_text.contains("\""), "[④] 열쇠 사연에 받아넘긴 · 칼 쥔 쪽 위가 없거나 큰따옴표가 있다")
	_expect(errs, StoryText.compose_dialogue(key_text, "가".repeat(longest)).length() <= StoryText.DIALOGUE_MAX, "[④] 열쇠 사연 + 가장 긴 문단이 %d자를 넘는다" % StoryText.DIALOGUE_MAX)
	# ⑤ T249의 일반 규칙을 이 장에 건다
	var all: Array[Commission] = CommissionLibrary.load_tree("res://data/commissions")
	var mine_key := _combo_key(kc)
	for other in all:
		if other.resource_path != kc.resource_path and _combo_key(other) == mine_key:
			errs.append("[⑤] %s와 조합이 같다(%s)" % [other.resource_path.get_file(), mine_key])
	for path in _res_files(TALE_DIR):
		var tale := load(path) as TaleData
		if tale != null and tale.until_day > 0 and tale.commission != null:
			_expect(errs, tale.commission.client_name != kc.client_name, "[⑤] 열쇠 의뢰인 %s가 마감 있는 이야기 %s의 의뢰인과 같다" % [kc.client_name, String(tale.id)])
	return "OK" if errs.is_empty() else " / ".join(errs)


const CIRCUIT_PATH := "res://data/story/chapter_06.tres"
const CIRCUIT_KEY_PATH := "res://data/tales/circuit_adele.tres"
const CIRCUIT_SIDE_PATH := "res://data/tales/circuit_prudenza.tres"
const CIRCUIT_ADELE_KEPT_PATH := "res://data/commissions/variants/notary_adele_kept.tres"


func t455_chapter_six_data() -> String:
	var errs: Array[String] = []
	var chapter := load(CIRCUIT_PATH) as StoryChapter
	var key := load(CIRCUIT_KEY_PATH) as TaleData
	var side := load(CIRCUIT_SIDE_PATH) as TaleData
	var notary := load(CIRCUIT_ADELE_KEPT_PATH) as Commission
	if chapter == null or key == null or key.commission == null or side == null or side.commission == null or notary == null:
		return "6장 · 이야기 · 의뢰 중 읽지 못한 것이 있다"
	var kc := key.commission
	var sc := side.commission
	# ① 장
	_expect(errs, String(chapter.id) == "circuit" and chapter.title == "지켜보는 사람" and chapter.key_tale == &"circuit_adele", "[①] id · 제목 · 열쇠 이야기")
	_expect(errs, chapter.side_tales == Array([&"circuit_prudenza"]), "[①] 곁 이야기가 circuit_prudenza 하나가 아니다")
	_expect(errs, chapter.act == 2 and chapter.retry_limit == 0, "[①] act 2 · retry_limit 0이 아니다(%d · %d)" % [chapter.act, chapter.retry_limit])
	var longest := 0
	if chapter.branches.size() == 2 and chapter.branches[0] != null and chapter.branches[1] != null:
		var amended := chapter.branches[0]
		var base := chapter.branches[1]
		_expect(errs, String(amended.id) == "amended" and amended.after_chapter == &"edict" and amended.after_end == "kept" and amended.requires_flags.is_empty(), "[①] 첫 갈래가 5장 kept를 따르는 amended가 아니다")
		_expect(errs, String(base.id) == "base" and base.requires_flags.is_empty() and base.after_chapter == &"" and base.after_end == "", "[①] 둘째 갈래가 입력 없는 base가 아니다")
		for branch in [amended, base]:
			_expect(errs, branch.paragraph.strip_edges() != "", "[①] 갈래 %s의 문단이 비었다" % String(branch.id))
			longest = maxi(longest, branch.paragraph.length())
	else:
		errs.append("[①] 갈래가 둘이 아니다(%d)" % chapter.branches.size())
	var end_texts: Array[String] = [chapter.end_text_kept, chapter.end_text_failed, chapter.end_text_declined]
	var irene := false
	for text in end_texts:
		_expect(errs, text.strip_edges() != "" and text.contains("판관"), "[①] 끝 글이 비었거나 '판관'이 없다: %s" % text)
		irene = irene or text.contains("이레네")
	_expect(errs, irene, "[①] 끝 글 셋에 '이레네'가 없다")
	for text in [chapter.title, chapter.mood_text, chapter.open_text]:
		_expect(errs, String(text).strip_edges() != "", "[①] 장의 글 칸이 비었다")
	_expect(errs, chapter.cameos.size() == 2 and chapter.cameos[0] != null and chapter.cameos[1] != null, "[①] 증인 줄이 둘이 아니다(%d)" % chapter.cameos.size())
	if chapter.cameos.size() == 2 and chapter.cameos[0] != null and chapter.cameos[1] != null:
		_expect(errs, chapter.cameos[0].flag == "story.end.edict.kept" and chapter.cameos[1].flag == "story.end.edict.failed", "[①] 증인 줄의 표시가 story.end.edict.kept · failed가 아니다")
		for cameo in chapter.cameos:
			_expect(errs, cameo.ends.is_empty() and cameo.text.contains("이레네"), "[①] 증인 줄의 ends가 비어 있지 않거나 '이레네'가 없다: %s" % cameo.text)
	var problems := StoryText.text_problems([chapter], [key, side])
	_expect(errs, problems.is_empty(), "[①] 글 한도: %s" % ", ".join(problems))
	var live := load(Session.SCHEDULE_PATH) as DaySchedule
	if live == null:
		errs.append("[①] 실제 일정을 읽지 못했다")
	else:
		var in_live := false
		for entry in live.chapters:
			in_live = in_live or (entry != null and String(entry.id) == "circuit")
		_expect(errs, in_live, "[①] 실제 일정에 6장이 없다")
		var live_problems := StoryText.text_problems(live.chapters, live.tales)
		_expect(errs, live_problems.is_empty(), "[①] 실제 일정의 글 한도: %s" % ", ".join(live_problems))
	var digit_texts: Array[String] = [chapter.mood_text, chapter.open_text, kc.dialogue, sc.dialogue]
	digit_texts.append_array(end_texts)
	for branch in chapter.branches:
		digit_texts.append(branch.paragraph)
	for cameo in chapter.cameos:
		digit_texts.append(cameo.text)
	for text in digit_texts:
		_expect(errs, not _has_ascii_digit(text) and not text.contains("\""), "[①] 글에 아라비아 숫자나 큰따옴표가 있다: %s" % text)
	# ② 이야기
	_expect(errs, key.id == &"circuit_adele" and key.decline_returns == 2 and key.decline_wait_days == 2 and key.chapter == &"circuit" and key.chapter_wait_days == 0 and key.until_day == 0, "[②] 열쇠 이야기의 칸이 2 · 2 · 0이 아니다")
	_expect(errs, side.id == &"circuit_prudenza" and side.decline_returns == 0 and side.chapter == &"circuit" and side.chapter_wait_days == 2, "[②] 곁 이야기의 칸이 0 · 2가 아니다")
	# ③ 의뢰
	_expect(errs, kc.conditions.size() == 1 and kc.conditions[0] is TargetPartCondition, "[③] 열쇠 의뢰의 조건이 TargetPartCondition 하나가 아니다")
	if kc.conditions.size() == 1 and kc.conditions[0] is TargetPartCondition:
		var cond := kc.conditions[0] as TargetPartCondition
		_expect(errs, cond.target_part == DuelTypes.Part.TORSO and cond.graze_penalty == 0, "[③] 열쇠 조건이 몸통 유효타만이 아니다")
	_expect(errs, _opp_file(kc) == "opponent_05.tres" and kc.stage != null and kc.stage.resource_path.get_file() == "piazza.tres", "[③] 열쇠 의뢰의 상대 · 무대가 05 · 광장이 아니다")
	_expect(errs, kc.client_portrait != null and kc.client_portrait.resource_path.get_file() == "adele.png", "[③] 열쇠 의뢰의 그림이 adele.png가 아니다")
	_expect(errs, kc.client_name == notary.client_name, "[③] 열쇠 의뢰인이 notary_adele_kept와 같은 글이 아니다")
	_expect(errs, kc.sets_flags.is_empty() and kc.requires_flags.is_empty() and kc.excluded_flags.is_empty() and kc.success_flags.is_empty() and kc.partner == null, "[③] 열쇠 의뢰에 플래그 · 짝이 있다")
	_expect(errs, sc.conditions.size() == 1 and sc.conditions[0] is TargetPartCondition, "[③] 곁 의뢰의 조건이 TargetPartCondition 하나가 아니다")
	if sc.conditions.size() == 1 and sc.conditions[0] is TargetPartCondition:
		var side_cond := sc.conditions[0] as TargetPartCondition
		_expect(errs, side_cond.target_part == DuelTypes.Part.LEGS and side_cond.graze_penalty > 0, "[③] 곁 조건이 다리 스침도가 아니다")
	_expect(errs, _opp_file(sc) == "opponent_15.tres" and sc.stage != null and sc.stage.resource_path.get_file() == "alley.tres", "[③] 곁 의뢰의 상대 · 무대가 15 · 골목이 아니다")
	_expect(errs, sc.client_portrait == null, "[③] 곁 의뢰에 그림이 있다")
	_expect(errs, sc.sets_flags == PackedStringArray(["zanobi_met"]) and sc.requires_flags.is_empty() and sc.excluded_flags.is_empty() and sc.success_flags.is_empty() and sc.partner == null, "[③] 곁 의뢰의 플래그가 zanobi_met 하나가 아니거나 짝이 있다")
	# ④ 사연의 귀띔
	var key_text := kc.dialogue
	var key_sentences := key_text.rstrip(".").split(". ", false)
	var key_last: String = key_sentences[key_sentences.size() - 1] if not key_sentences.is_empty() else ""
	_expect(errs, not key_text.contains("\n") and key_last.contains("꾸짖"), "[④] 열쇠 사연이 한 문단이 아니거나 끝 문장에 꾸짖이 없다")
	var side_paras := sc.dialogue.split("\n")
	_expect(errs, side_paras.size() == 2, "[④] 곁 사연이 문단 둘이 아니다(%d)" % side_paras.size())
	if side_paras.size() == 2:
		var first_sentences := String(side_paras[0]).rstrip(".").split(". ", false)
		var first_last: String = first_sentences[first_sentences.size() - 1] if not first_sentences.is_empty() else ""
		_expect(errs, first_last.contains("다시 든"), "[④] 곁 첫 문단 끝 문장에 '다시 든'이 없다")
		_expect(errs, String(side_paras[1]).contains("판관 앞에 서기 전에") and String(side_paras[1]).contains("지웠"), "[④] 곁 둘째 문단에 '판관 앞에 서기 전에' · '지웠'가 없다")
	_expect(errs, sc.dialogue.length() <= StoryText.DIALOGUE_MAX, "[④] 곁 사연이 %d자를 넘는다" % StoryText.DIALOGUE_MAX)
	_expect(errs, StoryText.compose_dialogue(key_text, "가".repeat(longest)).length() <= StoryText.DIALOGUE_MAX, "[④] 열쇠 사연 + 가장 긴 문단이 %d자를 넘는다" % StoryText.DIALOGUE_MAX)
	# ⑤ 조합은 T404 꼴(둘까지) — 2막 장은 1막 사람의 상대를 되부르니 '유일'이 아니다
	var all: Array[Commission] = CommissionLibrary.load_tree("res://data/commissions")
	for mine: Commission in [kc, sc]:
		var mine_key := _combo_key(mine)
		var same := 0
		for other in all:
			if _combo_key(other) == mine_key:
				same += 1
		_expect(errs, same <= 2, "[⑤] %s와 조합이 같은 의뢰가 %d(둘까지)다(%s)" % [mine.resource_path.get_file(), same, mine_key])
	return "OK" if errs.is_empty() else " / ".join(errs)


const PURSE_PATH := "res://data/story/chapter_07.tres"
const PURSE_KEY_PATH := "res://data/tales/purse_nella.tres"
const PURSE_SIDE_PATH := "res://data/tales/purse_tomaso.tres"
const PURSE_NEWS_DIR := "res://data/story/news/"
const WASHER_LEDGER_PATH := "res://data/commissions/variants/washer_ledger.tres"
const PORTER_PRICE_PATH := "res://data/commissions/variants/porter_price.tres"
# 결정 2846 · 2851: 봇 띠를 재며 바뀔 수 있는 칸 값
const PURSE_BLOCKS_NEEDED := 8
const PURSE_EARLY_PENALTY := 35
const PURSE_POSTURE_MAX := 7
const PURSE_POSTURE_RECOVER := 3


func t459_chapter_seven_data() -> String:
	var errs: Array[String] = []
	var chapter := load(PURSE_PATH) as StoryChapter
	var key := load(PURSE_KEY_PATH) as TaleData
	var side := load(PURSE_SIDE_PATH) as TaleData
	var washer := load(WASHER_LEDGER_PATH) as Commission
	var porter := load(PORTER_PRICE_PATH) as Commission
	var news_a := load(PURSE_NEWS_DIR + "circuit_draft.tres") as StoryNews
	var news_b := load(PURSE_NEWS_DIR + "gate_escort.tres") as StoryNews
	if chapter == null or key == null or key.commission == null or side == null or side.commission == null or washer == null or porter == null or news_a == null or news_b == null:
		return "7장 · 이야기 · 의뢰 · 소식 중 읽지 못한 것이 있다"
	var kc := key.commission
	var sc := side.commission
	# ① 장
	_expect(errs, String(chapter.id) == "purse" and chapter.title == "법정에 못 가는 사람들" and chapter.key_tale == &"purse_nella", "[①] id · 제목 · 열쇠 이야기")
	_expect(errs, chapter.side_tales == Array([&"purse_tomaso"]), "[①] 곁 이야기가 purse_tomaso 하나가 아니다")
	_expect(errs, chapter.act == 2 and chapter.retry_limit == 0, "[①] act 2 · retry_limit 0이 아니다(%d · %d)" % [chapter.act, chapter.retry_limit])
	_expect(errs, chapter.min_reputation == 20 and chapter.min_done == 12 and chapter.min_day == 108 and chapter.gap_days == 22 and chapter.latest_day == 142, "[①] 문 칸이 20 · 12 · 108 · 22 · 142가 아니다")
	_expect(errs, chapter.min_knots == 0 and chapter.requires_knots.is_empty() and chapter.requires_flags.is_empty(), "[①] min_knots · requires_knots · requires_flags가 비어 있지 않다")
	var longest := 0
	if chapter.branches.size() == 2 and chapter.branches[0] != null and chapter.branches[1] != null:
		var watched := chapter.branches[0]
		var base := chapter.branches[1]
		_expect(errs, String(watched.id) == "watched" and watched.after_chapter == &"circuit" and watched.after_end == "kept" and watched.requires_flags.is_empty(), "[①] 첫 갈래가 6장 kept를 따르는 watched가 아니다")
		_expect(errs, String(base.id) == "base" and base.requires_flags.is_empty() and base.after_chapter == &"" and base.after_end == "", "[①] 둘째 갈래가 입력 없는 base가 아니다")
		for branch in [watched, base]:
			_expect(errs, branch.paragraph.strip_edges() != "", "[①] 갈래 %s의 문단이 비었다" % String(branch.id))
			longest = maxi(longest, branch.paragraph.length())
	else:
		errs.append("[①] 갈래가 둘이 아니다(%d)" % chapter.branches.size())
	var end_texts: Array[String] = [chapter.end_text_kept, chapter.end_text_failed, chapter.end_text_declined]
	var irene := false
	for text in end_texts:
		_expect(errs, text.strip_edges() != "" and text.contains("판관"), "[①] 끝 글이 비었거나 '판관'이 없다: %s" % text)
		irene = irene or text.contains("이레네")
	_expect(errs, irene, "[①] 끝 글 셋에 '이레네'가 없다")
	_expect(errs, chapter.end_text_kept.contains("누가 냈는지까지") and chapter.end_text_failed.contains("누가 냈는지까지"), "[①] kept · failed 끝 글에 '누가 냈는지까지'가 없다")
	for text in [chapter.title, chapter.mood_text, chapter.open_text]:
		_expect(errs, String(text).strip_edges() != "", "[①] 장의 글 칸이 비었다")
	_expect(errs, chapter.cameos.size() == 2 and chapter.cameos[0] != null and chapter.cameos[1] != null, "[①] 증인 줄이 둘이 아니다(%d)" % chapter.cameos.size())
	if chapter.cameos.size() == 2 and chapter.cameos[0] != null and chapter.cameos[1] != null:
		_expect(errs, chapter.cameos[0].flag == "story.end.circuit.kept" and chapter.cameos[1].flag == "knot.town_gown", "[①] 증인 줄의 표시가 story.end.circuit.kept · knot.town_gown이 아니다")
		for cameo in chapter.cameos:
			_expect(errs, cameo.ends == PackedStringArray(["kept", "failed"]), "[①] 증인 줄의 ends가 kept · failed가 아니다: %s" % cameo.text)
	var problems := StoryText.text_problems([chapter], [key, side])
	_expect(errs, problems.is_empty(), "[①] 글 한도: %s" % ", ".join(problems))
	var digit_texts: Array[String] = [chapter.mood_text, chapter.open_text, kc.dialogue, sc.dialogue, news_a.text, news_b.text]
	digit_texts.append_array(end_texts)
	for branch in chapter.branches:
		digit_texts.append(branch.paragraph)
	for cameo in chapter.cameos:
		digit_texts.append(cameo.text)
	for text in digit_texts:
		_expect(errs, not _has_ascii_digit(text) and not text.contains("\""), "[①] 글에 아라비아 숫자나 큰따옴표가 있다: %s" % text)
	# ② 이야기
	_expect(errs, key.id == &"purse_nella" and key.decline_returns == 2 and key.decline_wait_days == 2 and key.chapter == &"purse" and key.chapter_wait_days == 0 and key.until_day == 0, "[②] 열쇠 이야기의 칸이 2 · 2 · 0이 아니다")
	_expect(errs, side.id == &"purse_tomaso" and side.decline_returns == 0 and side.chapter == &"purse" and side.chapter_wait_days == 2, "[②] 곁 이야기의 칸이 0 · 2가 아니다")
	# ③ 의뢰
	_expect(errs, kc.conditions.size() == 1 and kc.conditions[0] is HoldCondition, "[③] 열쇠 의뢰의 조건이 HoldCondition 하나가 아니다")
	if kc.conditions.size() == 1 and kc.conditions[0] is HoldCondition:
		var hold := kc.conditions[0] as HoldCondition
		_expect(errs, hold.blocks_needed == PURSE_BLOCKS_NEEDED and hold.early_touch_penalty == PURSE_EARLY_PENALTY, "[③] 받아 주기 칸이 %d · %d가 아니다(%d · %d)" % [PURSE_BLOCKS_NEEDED, PURSE_EARLY_PENALTY, hold.blocks_needed, hold.early_touch_penalty])
	_expect(errs, kc.opponent_posture_max == PURSE_POSTURE_MAX and kc.opponent_recover_posture == PURSE_POSTURE_RECOVER, "[③] 열쇠 의뢰의 자세 칸이 %d · %d가 아니다" % [PURSE_POSTURE_MAX, PURSE_POSTURE_RECOVER])
	_expect(errs, _opp_file(kc) == "opponent_16.tres" and kc.stage != null and kc.stage.resource_path.get_file() == "court.tres", "[③] 열쇠 의뢰의 상대 · 무대가 16 · 안뜰이 아니다")
	_expect(errs, kc.client_portrait != null and kc.client_portrait.resource_path.get_file() == "nella.png", "[③] 열쇠 의뢰의 그림이 nella.png가 아니다")
	_expect(errs, kc.client_name == washer.client_name, "[③] 열쇠 의뢰인이 washer_ledger와 같은 글이 아니다")
	_expect(errs, kc.duel_music == &"mus_duel_grave", "[③] 열쇠 의뢰의 결투 곡이 mus_duel_grave가 아니다")
	_expect(errs, kc.sets_flags == PackedStringArray(["diamante_met"]) and kc.requires_flags.is_empty() and kc.excluded_flags.is_empty() and kc.success_flags.is_empty() and kc.partner == null, "[③] 열쇠 의뢰의 플래그가 diamante_met 하나가 아니거나 다른 플래그 · 짝이 있다")
	_expect(errs, sc.conditions.size() == 1 and sc.conditions[0] is SparCondition, "[③] 곁 의뢰의 조건이 SparCondition 하나가 아니다")
	if sc.conditions.size() == 1 and sc.conditions[0] is SparCondition:
		_expect(errs, (sc.conditions[0] as SparCondition).topples_needed == 3, "[③] 곁 대련이 세 번 무너뜨리기가 아니다")
	_expect(errs, _opp_file(sc) == "opponent_14.tres" and sc.stage != null and sc.stage.resource_path.get_file() == "alley.tres", "[③] 곁 의뢰의 상대 · 무대가 14 · 골목이 아니다")
	_expect(errs, sc.client_portrait != null and sc.client_portrait.resource_path.get_file() == "tomaso.png", "[③] 곁 의뢰의 그림이 tomaso.png가 아니다")
	_expect(errs, sc.client_name == porter.client_name, "[③] 곁 의뢰인이 porter_price와 같은 글이 아니다")
	_expect(errs, sc.sets_flags.is_empty() and sc.requires_flags.is_empty() and sc.excluded_flags.is_empty() and sc.success_flags.is_empty() and sc.partner == null, "[③] 곁 의뢰에 플래그 · 짝이 있다")
	# ④ 사연
	var key_text := kc.dialogue
	_expect(errs, not key_text.contains("\n") and key_text.contains("한 걸음") and key_text.contains("받아 준"), "[④] 열쇠 사연이 한 문단이 아니거나 '한 걸음' · '받아 준'이 없다")
	var side_paras := sc.dialogue.split("\n")
	_expect(errs, side_paras.size() == 2, "[④] 곁 사연이 문단 둘이 아니다(%d)" % side_paras.size())
	if side_paras.size() == 2:
		_expect(errs, String(side_paras[0]).contains("옛 상처"), "[④] 곁 첫 문단에 '옛 상처'가 없다")
		_expect(errs, String(side_paras[1]).contains("피는"), "[④] 곁 둘째 문단에 '피는'이 없다")
	_expect(errs, sc.dialogue.length() <= StoryText.DIALOGUE_MAX, "[④] 곁 사연이 %d자를 넘는다" % StoryText.DIALOGUE_MAX)
	_expect(errs, StoryText.compose_dialogue(key_text, "가".repeat(longest)).length() <= StoryText.DIALOGUE_MAX, "[④] 열쇠 사연 + 가장 긴 문단이 %d자를 넘는다" % StoryText.DIALOGUE_MAX)
	# ⑤ 소식
	_expect(errs, String(news_a.id) == "circuit_draft" and news_a.after_chapter == &"circuit" and news_a.wait_days == 5 and news_a.needs_end == "" and news_a.requires_flags.is_empty() and news_a.excluded_flags.is_empty() and news_a.text.contains("이레네"), "[⑤] circuit_draft의 칸 · 글이 명세와 다르다")
	_expect(errs, String(news_b.id) == "gate_escort" and news_b.after_chapter == &"circuit" and news_b.wait_days == 16 and news_b.needs_end == "" and news_b.requires_flags.is_empty() and news_b.excluded_flags.is_empty() and news_b.text.contains("우고"), "[⑤] gate_escort의 칸 · 글이 명세와 다르다")
	return "OK" if errs.is_empty() else " / ".join(errs)


const LEAGUE_PATH := "res://data/story/chapter_08.tres"
const LEAGUE_KEY_PATH := "res://data/tales/league_serafina.tres"
const LEAGUE_SIDE_PATH := "res://data/tales/league_leandro.tres"
const LEAGUE_NEWS_DIR := "res://data/story/news/"
const LEDGER_SERAFINA_PATH := "res://data/commissions/story/ledger_serafina.tres"
const AMENDS_LEANDRO_PATH := "res://data/commissions/story/amends_leandro.tres"
const BET_WITNESS_PATH := "res://data/commissions/variants/bet_witness.tres"
# 결정 2909: 자세 칸 값(사다리를 밟기 전의 데이터 그대로)
const LEAGUE_KEY_POSTURE_MAX := 7
const LEAGUE_KEY_POSTURE_RECOVER := 3
const LEAGUE_SIDE_POSTURE_MAX := 7
const LEAGUE_SIDE_POSTURE_RECOVER := 3


func t465_chapter_eight_data() -> String:
	var errs: Array[String] = []
	var chapter := load(LEAGUE_PATH) as StoryChapter
	var key := load(LEAGUE_KEY_PATH) as TaleData
	var side := load(LEAGUE_SIDE_PATH) as TaleData
	var ledger := load(LEDGER_SERAFINA_PATH) as Commission
	var amends := load(AMENDS_LEANDRO_PATH) as Commission
	var bet := load(BET_WITNESS_PATH) as Commission
	var news_a := load(LEAGUE_NEWS_DIR + "league_talk.tres") as StoryNews
	var news_b := load(LEAGUE_NEWS_DIR + "yard_gate.tres") as StoryNews
	if chapter == null or key == null or key.commission == null or side == null or side.commission == null or ledger == null or amends == null or bet == null or news_a == null or news_b == null:
		return "8장 · 이야기 · 의뢰 · 소식 중 읽지 못한 것이 있다"
	var kc := key.commission
	var sc := side.commission
	# ① 장
	_expect(errs, String(chapter.id) == "league" and chapter.title == "건너편과 한편" and chapter.key_tale == &"league_serafina", "[①] id · 제목 · 열쇠 이야기")
	_expect(errs, chapter.side_tales == Array([&"league_leandro"]), "[①] 곁 이야기가 league_leandro 하나가 아니다")
	_expect(errs, chapter.act == 2 and chapter.retry_limit == 0, "[①] act 2 · retry_limit 0이 아니다(%d · %d)" % [chapter.act, chapter.retry_limit])
	_expect(errs, chapter.min_reputation == 20 and chapter.min_done == 12 and chapter.min_day == 136 and chapter.gap_days == 22 and chapter.latest_day == 172, "[①] 문 칸이 20 · 12 · 136 · 22 · 172가 아니다")
	_expect(errs, chapter.min_knots == 1 and chapter.requires_knots == Array([&"letter"]) and chapter.requires_flags.is_empty(), "[①] min_knots 1 · requires_knots [letter] · requires_flags 빔이 아니다")
	var longest := 0
	if chapter.branches.size() == 2 and chapter.branches[0] != null and chapter.branches[1] != null:
		var bent := chapter.branches[0]
		var base := chapter.branches[1]
		_expect(errs, String(bent.id) == "bent" and bent.requires_flags == PackedStringArray(["story.oath_bent"]) and bent.after_chapter == &"" and bent.after_end == "", "[①] 첫 갈래가 story.oath_bent를 따르는 bent가 아니다")
		_expect(errs, String(base.id) == "base" and base.requires_flags.is_empty() and base.after_chapter == &"" and base.after_end == "", "[①] 둘째 갈래가 입력 없는 base가 아니다")
		for branch in [bent, base]:
			_expect(errs, branch.paragraph.strip_edges() != "", "[①] 갈래 %s의 문단이 비었다" % String(branch.id))
			longest = maxi(longest, branch.paragraph.length())
	else:
		errs.append("[①] 갈래가 둘이 아니다(%d)" % chapter.branches.size())
	var end_texts: Array[String] = [chapter.end_text_kept, chapter.end_text_failed, chapter.end_text_declined]
	var irene := false
	for text in end_texts:
		_expect(errs, text.strip_edges() != "" and text.contains("판관"), "[①] 끝 글이 비었거나 '판관'이 없다: %s" % text)
		irene = irene or text.contains("이레네")
	_expect(errs, irene, "[①] 끝 글 셋에 '이레네'가 없다")
	_expect(errs, chapter.end_text_kept.contains("칼 든 팔"), "[①] kept 끝 글에 '칼 든 팔'이 없다")
	for text in [chapter.title, chapter.mood_text, chapter.open_text]:
		_expect(errs, String(text).strip_edges() != "", "[①] 장의 글 칸이 비었다")
	_expect(errs, chapter.cameos.size() == 2 and chapter.cameos[0] != null and chapter.cameos[1] != null, "[①] 증인 줄이 둘이 아니다(%d)" % chapter.cameos.size())
	if chapter.cameos.size() == 2 and chapter.cameos[0] != null and chapter.cameos[1] != null:
		_expect(errs, chapter.cameos[0].flag == "story.end.purse.kept" and chapter.cameos[1].flag == "letter_kept", "[①] 증인 줄의 표시가 story.end.purse.kept · letter_kept가 아니다")
		for cameo in chapter.cameos:
			_expect(errs, cameo.ends == PackedStringArray(["kept", "failed"]), "[①] 증인 줄의 ends가 kept · failed가 아니다: %s" % cameo.text)
	var problems := StoryText.text_problems([chapter], [key, side])
	_expect(errs, problems.is_empty(), "[①] 글 한도: %s" % ", ".join(problems))
	var digit_texts: Array[String] = [chapter.mood_text, chapter.open_text, kc.dialogue, sc.dialogue, news_a.text, news_b.text]
	digit_texts.append_array(end_texts)
	for branch in chapter.branches:
		digit_texts.append(branch.paragraph)
	for cameo in chapter.cameos:
		digit_texts.append(cameo.text)
	for text in digit_texts:
		_expect(errs, not _has_ascii_digit(text) and not text.contains("\""), "[①] 글에 아라비아 숫자나 큰따옴표가 있다: %s" % text)
	# ② 이야기
	_expect(errs, key.id == &"league_serafina" and key.decline_returns == 2 and key.decline_wait_days == 2 and key.chapter == &"league" and key.chapter_wait_days == 0 and key.until_day == 0, "[②] 열쇠 이야기의 칸이 2 · 2 · 0이 아니다")
	_expect(errs, side.id == &"league_leandro" and side.decline_returns == 0 and side.chapter == &"league" and side.chapter_wait_days == 2 and side.until_day == 0, "[②] 곁 이야기의 칸이 0 · 2가 아니다")
	# ③ 의뢰
	_expect(errs, kc.conditions.size() == 1 and kc.conditions[0] is TargetPartCondition, "[③] 열쇠 의뢰의 조건이 TargetPartCondition 하나가 아니다")
	if kc.conditions.size() == 1 and kc.conditions[0] is TargetPartCondition:
		var cond := kc.conditions[0] as TargetPartCondition
		_expect(errs, cond.target_part == DuelTypes.Part.SWORD_ARM and cond.graze_penalty == 0 and cond.hit_penalty == 30, "[③] 열쇠 조건이 칼 든 팔 유효타만(스침 0 · 유효타 30)이 아니다")
	_expect(errs, kc.opponent_posture_max == LEAGUE_KEY_POSTURE_MAX and kc.opponent_recover_posture == LEAGUE_KEY_POSTURE_RECOVER, "[③] 열쇠 의뢰의 자세 칸이 %d · %d가 아니다" % [LEAGUE_KEY_POSTURE_MAX, LEAGUE_KEY_POSTURE_RECOVER])
	_expect(errs, _opp_file(kc) == "opponent_15.tres" and kc.stage != null and kc.stage.resource_path.get_file() == "piazza.tres", "[③] 열쇠 의뢰의 상대 · 무대가 15 · 광장이 아니다")
	_expect(errs, kc.client_portrait != null and kc.client_portrait.resource_path.get_file() == "serafina.png", "[③] 열쇠 의뢰의 그림이 serafina.png가 아니다")
	_expect(errs, kc.client_name == ledger.client_name, "[③] 열쇠 의뢰인이 ledger_serafina와 같은 글이 아니다")
	_expect(errs, kc.duel_music == &"mus_duel_grave", "[③] 열쇠 의뢰의 결투 곡이 mus_duel_grave가 아니다")
	_expect(errs, kc.sets_flags.is_empty() and kc.requires_flags.is_empty() and kc.excluded_flags.is_empty() and kc.success_flags.is_empty() and kc.partner == null, "[③] 열쇠 의뢰에 플래그 · 짝이 있다")
	_expect(errs, sc.conditions.size() == 1 and sc.conditions[0] is FirstBloodCondition, "[③] 곁 의뢰의 조건이 FirstBloodCondition 하나가 아니다")
	_expect(errs, sc.opponent_posture_max == LEAGUE_SIDE_POSTURE_MAX and sc.opponent_recover_posture == LEAGUE_SIDE_POSTURE_RECOVER, "[③] 곁 의뢰의 자세 칸이 %d · %d가 아니다" % [LEAGUE_SIDE_POSTURE_MAX, LEAGUE_SIDE_POSTURE_RECOVER])
	_expect(errs, _opp_file(sc) == "opponent_17.tres" and sc.stage != null and sc.stage.resource_path.get_file() == "court.tres", "[③] 곁 의뢰의 상대 · 무대가 17 · 안뜰이 아니다")
	_expect(errs, sc.client_portrait != null and sc.client_portrait.resource_path.get_file() == "leandro.png", "[③] 곁 의뢰의 그림이 leandro.png가 아니다")
	_expect(errs, sc.client_name == amends.client_name, "[③] 곁 의뢰인이 amends_leandro와 같은 글이 아니다")
	_expect(errs, sc.sets_flags == PackedStringArray(["lamberto_met"]) and sc.requires_flags.is_empty() and sc.excluded_flags.is_empty() and sc.success_flags.is_empty() and sc.partner == null, "[③] 곁 의뢰의 플래그가 lamberto_met 하나가 아니거나 다른 플래그 · 짝이 있다")
	# ④ 사연
	var key_text := kc.dialogue
	_expect(errs, not key_text.contains("\n") and key_text.contains("다시 든") and key_text.contains("칼 든 팔"), "[④] 열쇠 사연이 한 문단이 아니거나 '다시 든' · '칼 든 팔'이 없다")
	var side_paras := sc.dialogue.split("\n")
	_expect(errs, side_paras.size() == 2, "[④] 곁 사연이 문단 둘이 아니다(%d)" % side_paras.size())
	if side_paras.size() == 2:
		_expect(errs, String(side_paras[0]).contains("받아친"), "[④] 곁 첫 문단에 '받아친'이 없다")
		_expect(errs, String(side_paras[1]).contains("그다음은 늙은이가 잊었소"), "[④] 곁 둘째 문단에 '그다음은 늙은이가 잊었소'가 없다")
	_expect(errs, sc.dialogue.length() <= StoryText.DIALOGUE_MAX, "[④] 곁 사연이 %d자를 넘는다" % StoryText.DIALOGUE_MAX)
	_expect(errs, StoryText.compose_dialogue(key_text, "가".repeat(longest)).length() <= StoryText.DIALOGUE_MAX, "[④] 열쇠 사연 + 가장 긴 문단이 %d자를 넘는다" % StoryText.DIALOGUE_MAX)
	# ⑤ 소식
	_expect(errs, String(news_a.id) == "league_talk" and news_a.after_chapter == &"purse" and news_a.wait_days == 6 and news_a.needs_end == "" and news_a.requires_flags.is_empty() and news_a.excluded_flags.is_empty() and news_a.text.contains("세라피나"), "[⑤] league_talk의 칸 · 글이 명세와 다르다")
	_expect(errs, String(news_b.id) == "yard_gate" and news_b.after_chapter == &"purse" and news_b.wait_days == 18 and news_b.needs_end == "" and news_b.requires_flags.is_empty() and news_b.excluded_flags.is_empty() and news_b.text.contains("람베르토"), "[⑤] yard_gate의 칸 · 글이 명세와 다르다")
	# ⑥ 조합은 T404 꼴(둘까지)
	var all: Array[Commission] = CommissionLibrary.load_tree("res://data/commissions")
	for mine: Commission in [kc, sc]:
		var mine_key := _combo_key(mine)
		var same := 0
		for other in all:
			if _combo_key(other) == mine_key:
				same += 1
		_expect(errs, same <= 2, "[⑥] %s와 조합이 같은 의뢰가 %d(둘까지)다(%s)" % [mine.resource_path.get_file(), same, mine_key])
	# ⑦ 곁 의뢰가 켜는 표시를 가스파로의 판이 문으로 쓴다
	_expect(errs, bet.requires_flags == PackedStringArray(["lamberto_met"]), "[⑦] bet_witness의 requires_flags가 lamberto_met 하나가 아니다")
	return "OK" if errs.is_empty() else " / ".join(errs)


const RITE_PATH := "res://data/story/chapter_09.tres"
const RITE_KEY_PATH := "res://data/tales/rite_anselmo.tres"
const RITE_SIDE_PATH := "res://data/tales/rite_lamberto.tres"
const RITE_NEWS_DIR := "res://data/story/news/"
const EDICT_ANSELMO_PATH := "res://data/commissions/story/edict_anselmo.tres"
# 결정 3019: 열쇠 의뢰의 자세 칸(뒤에 바뀔 수 있어 이 한 곳에만 적는다)
const RITE_KEY_POSTURE_MAX := 3
const RITE_KEY_POSTURE_RECOVER := 1
const RITE_SIDE_POSTURE_MAX := 7
const RITE_SIDE_POSTURE_RECOVER := 3


func _last_sentence(text: String) -> String:
	var last := ""
	for piece in text.split("."):
		if String(piece).strip_edges() != "":
			last = String(piece)
	return last


func t470_chapter_nine_data() -> String:
	var errs: Array[String] = []
	var chapter := load(RITE_PATH) as StoryChapter
	var key := load(RITE_KEY_PATH) as TaleData
	var side := load(RITE_SIDE_PATH) as TaleData
	var edict := load(EDICT_ANSELMO_PATH) as Commission
	var news_a := load(RITE_NEWS_DIR + "yard_writ.tres") as StoryNews
	var news_b := load(RITE_NEWS_DIR + "bastiano_copy.tres") as StoryNews
	var news_c := load(RITE_NEWS_DIR + "bastiano_yard.tres") as StoryNews
	if chapter == null or key == null or key.commission == null or side == null or side.commission == null or edict == null or news_a == null or news_b == null or news_c == null:
		return "9장 · 이야기 · 의뢰 · 소식 중 읽지 못한 것이 있다"
	var kc := key.commission
	var sc := side.commission
	# ① 장
	_expect(errs, String(chapter.id) == "rite" and chapter.title == "옛 판의 절차" and chapter.key_tale == &"rite_anselmo", "[①] id · 제목 · 열쇠 이야기")
	_expect(errs, chapter.side_tales == Array([&"rite_lamberto"]), "[①] 곁 이야기가 rite_lamberto 하나가 아니다")
	_expect(errs, chapter.act == 2 and chapter.retry_limit == 0, "[①] act 2 · retry_limit 0이 아니다(%d · %d)" % [chapter.act, chapter.retry_limit])
	_expect(errs, chapter.min_reputation == 20 and chapter.min_done == 12 and chapter.min_day == 164 and chapter.gap_days == 22 and chapter.latest_day == 202, "[①] 문 칸이 20 · 12 · 164 · 22 · 202가 아니다")
	_expect(errs, chapter.min_knots == 2 and chapter.requires_knots == Array([&"letter", &"inn"]) and chapter.requires_flags.is_empty(), "[①] min_knots 2 · requires_knots [letter, inn] · requires_flags 빔이 아니다")
	var longest := 0
	if chapter.branches.size() == 2 and chapter.branches[0] != null and chapter.branches[1] != null:
		var amended := chapter.branches[0]
		var base := chapter.branches[1]
		_expect(errs, String(amended.id) == "amended" and amended.requires_flags.is_empty() and amended.after_chapter == &"edict" and amended.after_end == "kept", "[①] 첫 갈래가 edict가 kept로 끝난 뒤의 amended가 아니다")
		_expect(errs, String(base.id) == "base" and base.requires_flags.is_empty() and base.after_chapter == &"" and base.after_end == "", "[①] 둘째 갈래가 입력 없는 base가 아니다")
		for branch in [amended, base]:
			_expect(errs, branch.paragraph.strip_edges() != "", "[①] 갈래 %s의 문단이 비었다" % String(branch.id))
			longest = maxi(longest, branch.paragraph.length())
	else:
		errs.append("[①] 갈래가 둘이 아니다(%d)" % chapter.branches.size())
	var end_texts: Array[String] = [chapter.end_text_kept, chapter.end_text_failed, chapter.end_text_declined]
	var irene := false
	for text in end_texts:
		_expect(errs, text.strip_edges() != "" and text.contains("판관"), "[①] 끝 글이 비었거나 '판관'이 없다: %s" % text)
		irene = irene or text.contains("이레네")
	_expect(errs, irene, "[①] 끝 글 셋에 '이레네'가 없다")
	_expect(errs, chapter.end_text_kept.contains("결판"), "[①] kept 끝 글에 '결판'이 없다")
	for text in [chapter.title, chapter.mood_text, chapter.open_text]:
		_expect(errs, String(text).strip_edges() != "", "[①] 장의 글 칸이 비었다")
	_expect(errs, chapter.cameos.size() == 2 and chapter.cameos[0] != null and chapter.cameos[1] != null, "[①] 증인 줄이 둘이 아니다(%d)" % chapter.cameos.size())
	if chapter.cameos.size() == 2 and chapter.cameos[0] != null and chapter.cameos[1] != null:
		_expect(errs, chapter.cameos[0].flag == "knot.wedding" and chapter.cameos[1].flag == "lamberto_met", "[①] 증인 줄의 표시가 knot.wedding · lamberto_met이 아니다")
		for cameo in chapter.cameos:
			_expect(errs, cameo.ends == PackedStringArray(["kept", "failed"]), "[①] 증인 줄의 ends가 kept · failed가 아니다: %s" % cameo.text)
	var problems := StoryText.text_problems([chapter], [key, side])
	_expect(errs, problems.is_empty(), "[①] 글 한도: %s" % ", ".join(problems))
	var digit_texts: Array[String] = [chapter.mood_text, chapter.open_text, kc.dialogue, sc.dialogue, news_a.text, news_b.text, news_c.text]
	digit_texts.append_array(end_texts)
	for branch in chapter.branches:
		digit_texts.append(branch.paragraph)
	for cameo in chapter.cameos:
		digit_texts.append(cameo.text)
	for text in digit_texts:
		_expect(errs, not _has_ascii_digit(text) and not text.contains("\""), "[①] 글에 아라비아 숫자나 큰따옴표가 있다: %s" % text)
	# ② 이야기
	_expect(errs, key.id == &"rite_anselmo" and key.decline_returns == 2 and key.decline_wait_days == 2 and key.chapter == &"rite" and key.chapter_wait_days == 0 and key.until_day == 0, "[②] 열쇠 이야기의 칸이 2 · 2 · 0이 아니다")
	_expect(errs, side.id == &"rite_lamberto" and side.decline_returns == 0 and side.chapter == &"rite" and side.chapter_wait_days == 2 and side.until_day == 0, "[②] 곁 이야기의 칸이 0 · 2가 아니다")
	# ③ 의뢰
	_expect(errs, kc.conditions.size() == 1 and kc.conditions[0] is SparCondition, "[③] 열쇠 의뢰의 조건이 SparCondition 하나가 아니다")
	if kc.conditions.size() == 1 and kc.conditions[0] is SparCondition:
		var spar := kc.conditions[0] as SparCondition
		_expect(errs, spar.topples_needed == 3 and spar.partial_scores == PackedInt32Array([0, 25, 50]) and spar.wound_score == 0, "[③] 열쇠 대련이 3 · (0, 25, 50) · 0이 아니다")
	_expect(errs, kc.opponent_posture_max == RITE_KEY_POSTURE_MAX and kc.opponent_recover_posture == RITE_KEY_POSTURE_RECOVER, "[③] 열쇠 의뢰의 자세 칸이 %d · %d가 아니다" % [RITE_KEY_POSTURE_MAX, RITE_KEY_POSTURE_RECOVER])
	_expect(errs, _opp_file(kc) == "opponent_10.tres" and kc.stage != null and kc.stage.resource_path.get_file() == "piazza.tres", "[③] 열쇠 의뢰의 상대 · 무대가 10 · 광장이 아니다")
	_expect(errs, kc.client_portrait != null and kc.client_portrait.resource_path.get_file() == "anselmo.png", "[③] 열쇠 의뢰의 그림이 anselmo.png가 아니다")
	_expect(errs, kc.client_name == edict.client_name, "[③] 열쇠 의뢰인이 edict_anselmo와 같은 글이 아니다")
	_expect(errs, kc.duel_music == &"mus_duel_grave", "[③] 열쇠 의뢰의 결투 곡이 mus_duel_grave가 아니다")
	_expect(errs, kc.sets_flags.is_empty() and kc.requires_flags.is_empty() and kc.excluded_flags.is_empty() and kc.success_flags.is_empty() and kc.partner == null and kc.extra_order == null, "[③] 열쇠 의뢰에 플래그 · 짝 · 덤이 있다")
	_expect(errs, sc.conditions.size() == 1 and sc.conditions[0] is SequenceCondition, "[③] 곁 의뢰의 조건이 SequenceCondition 하나가 아니다")
	if sc.conditions.size() == 1 and sc.conditions[0] is SequenceCondition:
		var steps := (sc.conditions[0] as SequenceCondition).steps
		_expect(errs, steps.size() == 2 and steps[0].part == DuelTypes.Part.LEGS and not steps[0].need_hit and steps[1].part == DuelTypes.Part.SWORD_ARM and steps[1].need_hit, "[③] 곁 차례가 다리 스침 → 칼 든 팔 유효타 둘이 아니다")
	_expect(errs, sc.opponent_posture_max == RITE_SIDE_POSTURE_MAX and sc.opponent_recover_posture == RITE_SIDE_POSTURE_RECOVER, "[③] 곁 의뢰의 자세 칸이 %d · %d가 아니다" % [RITE_SIDE_POSTURE_MAX, RITE_SIDE_POSTURE_RECOVER])
	_expect(errs, _opp_file(sc) == "opponent_15.tres" and sc.stage != null and sc.stage.resource_path.get_file() == "court.tres", "[③] 곁 의뢰의 상대 · 무대가 15 · 안뜰이 아니다")
	_expect(errs, sc.client_portrait == null, "[③] 곁 의뢰에 그림이 있다")
	_expect(errs, sc.sets_flags.is_empty() and sc.requires_flags.is_empty() and sc.excluded_flags.is_empty() and sc.success_flags.is_empty() and sc.partner == null and sc.extra_order == null, "[③] 곁 의뢰에 플래그 · 짝 · 덤이 있다")
	# ④ 사연
	var key_text := kc.dialogue
	_expect(errs, not key_text.contains("\n") and key_text.contains("대련") and key_text.contains("세 번") and key_text.contains("무너진"), "[④] 열쇠 사연이 한 문단이 아니거나 '대련' · '세 번' · '무너진'이 없다")
	_expect(errs, _last_sentence(key_text).contains("막히면"), "[④] 열쇠 사연의 끝 문장에 '막히면'이 없다")
	var side_paras := sc.dialogue.split("\n")
	_expect(errs, side_paras.size() == 2, "[④] 곁 사연이 문단 둘이 아니다(%d)" % side_paras.size())
	if side_paras.size() == 2:
		_expect(errs, String(side_paras[0]).contains("문을 닫았소") and _last_sentence(String(side_paras[0])).contains("다시 든"), "[④] 곁 첫 문단에 '문을 닫았소'가 없거나 끝 문장에 '다시 든'이 없다")
		for word in ["먼저", "그다음", "스쳐도", "내 손으로 지웠소"]:
			_expect(errs, String(side_paras[1]).contains(word), "[④] 곁 둘째 문단에 '%s'가 없다" % word)
	_expect(errs, sc.dialogue.length() <= StoryText.DIALOGUE_MAX, "[④] 곁 사연이 %d자를 넘는다" % StoryText.DIALOGUE_MAX)
	_expect(errs, StoryText.compose_dialogue(key_text, "가".repeat(longest)).length() <= StoryText.DIALOGUE_MAX, "[④] 열쇠 사연 + 가장 긴 문단이 %d자를 넘는다" % StoryText.DIALOGUE_MAX)
	# ⑤ 소식
	_expect(errs, String(news_a.id) == "yard_writ" and news_a.after_chapter == &"league" and news_a.wait_days == 8 and news_a.needs_end == "" and news_a.requires_flags.is_empty() and news_a.excluded_flags.is_empty() and news_a.text.contains("람베르토"), "[⑤] yard_writ의 칸 · 글이 명세와 다르다")
	_expect(errs, String(news_b.id) == "bastiano_copy" and news_b.after_chapter == &"league" and news_b.wait_days == 18 and news_b.needs_end == "" and news_b.requires_flags == PackedStringArray(["story.end.edict.kept"]) and news_b.excluded_flags.is_empty() and news_b.text.contains("바스티아노"), "[⑤] bastiano_copy의 칸 · 글이 명세와 다르다")
	_expect(errs, String(news_c.id) == "bastiano_yard" and news_c.after_chapter == &"league" and news_c.wait_days == 18 and news_c.needs_end == "" and news_c.requires_flags.is_empty() and news_c.excluded_flags == PackedStringArray(["story.end.edict.kept"]) and news_c.text.contains("바스티아노"), "[⑤] bastiano_yard의 칸 · 글이 명세와 다르다")
	# ⑥ 조합은 T404 꼴(둘까지)
	var all: Array[Commission] = CommissionLibrary.load_tree("res://data/commissions")
	for mine: Commission in [kc, sc]:
		var mine_key := _combo_key(mine)
		var same := 0
		for other in all:
			if _combo_key(other) == mine_key:
				same += 1
		_expect(errs, same <= 2, "[⑥] %s와 조합이 같은 의뢰가 %d(둘까지)다(%s)" % [mine.resource_path.get_file(), same, mine_key])
	return "OK" if errs.is_empty() else " / ".join(errs)


const DRAFT_PATH := "res://data/story/chapter_10.tres"
const DRAFT_KEY_PATH := "res://data/tales/draft_nino.tres"
const DRAFT_SIDE_PATH := "res://data/tales/draft_oddone.tres"
const DRAFT_NEWS_DIR := "res://data/story/news/"
# 계획 118 C2 ③ 뒤의 값(뒤에 바뀔 수 있어 이 한 곳에만 적는다)
const DRAFT_KEY_POSTURE_MAX := 7
const DRAFT_KEY_POSTURE_RECOVER := 3
const DRAFT_SIDE_POSTURE_MAX := 7
const DRAFT_SIDE_POSTURE_RECOVER := 3
const DRAFT_SIDE_BLOCKS := 6


func t472_chapter_ten_data() -> String:
	var errs: Array[String] = []
	var chapter := load(DRAFT_PATH) as StoryChapter
	var key := load(DRAFT_KEY_PATH) as TaleData
	var side := load(DRAFT_SIDE_PATH) as TaleData
	var news: Array[StoryNews] = []
	for news_id in ["nino_pen", "diamante_towns", "leaflet_posted", "market_quiet"]:
		var item := load(DRAFT_NEWS_DIR + news_id + ".tres") as StoryNews
		if item == null:
			return "소식 %s를 읽지 못했다" % news_id
		news.append(item)
	if chapter == null or key == null or key.commission == null or side == null or side.commission == null:
		return "10장 · 이야기 · 의뢰 중 읽지 못한 것이 있다"
	var kc := key.commission
	var sc := side.commission
	# ① 장
	_expect(errs, String(chapter.id) == "draft" and chapter.title == "칙령의 초안" and chapter.key_tale == &"draft_nino", "[①] id · 제목 · 열쇠 이야기")
	_expect(errs, chapter.side_tales == Array([&"draft_oddone"]), "[①] 곁 이야기가 draft_oddone 하나가 아니다")
	_expect(errs, chapter.act == 2 and chapter.retry_limit == 0, "[①] act 2 · retry_limit 0이 아니다(%d · %d)" % [chapter.act, chapter.retry_limit])
	_expect(errs, chapter.min_reputation == 20 and chapter.min_done == 12 and chapter.min_day == 192 and chapter.gap_days == 22 and chapter.latest_day == 232, "[①] 문 칸이 20 · 12 · 192 · 22 · 232가 아니다")
	_expect(errs, chapter.min_knots == 3 and chapter.requires_knots == Array([&"letter", &"inn", &"leaflet"]) and chapter.requires_flags.is_empty(), "[①] min_knots 3 · requires_knots [letter, inn, leaflet] · requires_flags 빔이 아니다")
	var longest := 0
	if chapter.branches.size() == 2 and chapter.branches[0] != null and chapter.branches[1] != null:
		var settled := chapter.branches[0]
		var base := chapter.branches[1]
		_expect(errs, String(settled.id) == "settled" and settled.requires_flags.is_empty() and settled.after_chapter == &"rite" and settled.after_end == "kept", "[①] 첫 갈래가 rite가 kept로 끝난 뒤의 settled가 아니다")
		_expect(errs, String(base.id) == "base" and base.requires_flags.is_empty() and base.after_chapter == &"" and base.after_end == "", "[①] 둘째 갈래가 입력 없는 base가 아니다")
		for branch in [settled, base]:
			_expect(errs, branch.paragraph.strip_edges() != "", "[①] 갈래 %s의 문단이 비었다" % String(branch.id))
			longest = maxi(longest, branch.paragraph.length())
	else:
		errs.append("[①] 갈래가 둘이 아니다(%d)" % chapter.branches.size())
	var end_texts: Array[String] = [chapter.end_text_kept, chapter.end_text_failed, chapter.end_text_declined]
	var irene := false
	for text in end_texts:
		_expect(errs, text.strip_edges() != "" and text.contains("판관"), "[①] 끝 글이 비었거나 '판관'이 없다: %s" % text)
		irene = irene or text.contains("이레네")
	_expect(errs, irene, "[①] 끝 글 셋에 '이레네'가 없다")
	for text in [chapter.end_text_kept, chapter.end_text_failed]:
		_expect(errs, text.contains("판값을 돌려주") and text.contains("제 이름"), "[①] kept · failed 끝 글에 '판값을 돌려주' · '제 이름'이 없다: %s" % text)
	for text in [chapter.title, chapter.mood_text, chapter.open_text]:
		_expect(errs, String(text).strip_edges() != "", "[①] 장의 글 칸이 비었다")
	_expect(errs, chapter.cameos.size() == 2 and chapter.cameos[0] != null and chapter.cameos[1] != null, "[①] 증인 줄이 둘이 아니다(%d)" % chapter.cameos.size())
	if chapter.cameos.size() == 2 and chapter.cameos[0] != null and chapter.cameos[1] != null:
		_expect(errs, chapter.cameos[0].flag == "story.end.purse.kept" and chapter.cameos[1].flag == "leaflet_kept", "[①] 증인 줄의 표시가 story.end.purse.kept · leaflet_kept이 아니다")
		for cameo in chapter.cameos:
			_expect(errs, cameo.ends == PackedStringArray(["kept", "failed"]), "[①] 증인 줄의 ends가 kept · failed가 아니다: %s" % cameo.text)
	var problems := StoryText.text_problems([chapter], [key, side])
	_expect(errs, problems.is_empty(), "[①] 글 한도: %s" % ", ".join(problems))
	var digit_texts: Array[String] = [chapter.mood_text, chapter.open_text, kc.dialogue, sc.dialogue]
	for item in news:
		digit_texts.append(item.text)
	digit_texts.append_array(end_texts)
	for branch in chapter.branches:
		digit_texts.append(branch.paragraph)
	for cameo in chapter.cameos:
		digit_texts.append(cameo.text)
	for text in digit_texts:
		_expect(errs, not _has_ascii_digit(text) and not text.contains("\""), "[①] 글에 아라비아 숫자나 큰따옴표가 있다: %s" % text)
	# ② 이야기
	_expect(errs, key.id == &"draft_nino" and key.decline_returns == 2 and key.decline_wait_days == 2 and key.chapter == &"draft" and key.chapter_wait_days == 0 and key.until_day == 0, "[②] 열쇠 이야기의 칸이 2 · 2 · 0이 아니다")
	_expect(errs, side.id == &"draft_oddone" and side.decline_returns == 0 and side.chapter == &"draft" and side.chapter_wait_days == 2 and side.until_day == 0, "[②] 곁 이야기의 칸이 0 · 2가 아니다")
	# ③ 의뢰
	_expect(errs, kc.conditions.size() == 1 and kc.conditions[0] is SequenceCondition, "[③] 열쇠 의뢰의 조건이 SequenceCondition 하나가 아니다")
	if kc.conditions.size() == 1 and kc.conditions[0] is SequenceCondition:
		var seq := kc.conditions[0] as SequenceCondition
		_expect(errs, seq.steps.size() == 2 and seq.steps[0].part == DuelTypes.Part.TORSO and not seq.steps[0].need_hit and seq.steps[1].part == DuelTypes.Part.LEGS and seq.steps[1].need_hit, "[③] 열쇠 차례가 몸통 스침 → 다리 유효타 둘이 아니다")
		_expect(errs, seq.order_penalty == 25 and seq.skip_penalty == 50 and seq.hit_penalty == 30, "[③] 열쇠 차례의 감점이 25 · 50 · 30이 아니다")
	_expect(errs, kc.opponent_posture_max == DRAFT_KEY_POSTURE_MAX and kc.opponent_recover_posture == DRAFT_KEY_POSTURE_RECOVER, "[③] 열쇠 의뢰의 자세 칸이 %d · %d가 아니다" % [DRAFT_KEY_POSTURE_MAX, DRAFT_KEY_POSTURE_RECOVER])
	_expect(errs, _opp_file(kc) == "opponent_16.tres" and kc.stage != null and kc.stage.resource_path.get_file() == "court.tres", "[③] 열쇠 의뢰의 상대 · 무대가 16 · court가 아니다")
	_expect(errs, kc.client_portrait != null and kc.client_portrait.resource_path.get_file() == "nino.png", "[③] 열쇠 의뢰의 그림이 nino.png가 아니다")
	_expect(errs, kc.duel_music == &"mus_duel_grave", "[③] 열쇠 의뢰의 결투 곡이 mus_duel_grave가 아니다")
	_expect(errs, kc.sets_flags.is_empty() and kc.requires_flags.is_empty() and kc.excluded_flags.is_empty() and kc.success_flags.is_empty() and kc.partner == null and kc.extra_order == null and kc.modifiers.is_empty(), "[③] 열쇠 의뢰에 플래그 · 짝 · 덤 · 덧조건이 있다")
	_expect(errs, sc.conditions.size() == 1 and sc.conditions[0] is HoldCondition, "[③] 곁 의뢰의 조건이 HoldCondition 하나가 아니다")
	if sc.conditions.size() == 1 and sc.conditions[0] is HoldCondition:
		var hold := sc.conditions[0] as HoldCondition
		_expect(errs, hold.blocks_needed == DRAFT_SIDE_BLOCKS and hold.early_touch_penalty == 35, "[③] 곁 받아 주기가 %d · 35가 아니다" % DRAFT_SIDE_BLOCKS)
	_expect(errs, sc.opponent_posture_max == DRAFT_SIDE_POSTURE_MAX and sc.opponent_recover_posture == DRAFT_SIDE_POSTURE_RECOVER, "[③] 곁 의뢰의 자세 칸이 %d · %d가 아니다" % [DRAFT_SIDE_POSTURE_MAX, DRAFT_SIDE_POSTURE_RECOVER])
	_expect(errs, _opp_file(sc) == "opponent_18.tres" and sc.stage != null and sc.stage.resource_path.get_file() == "alley.tres", "[③] 곁 의뢰의 상대 · 무대가 18 · alley가 아니다")
	_expect(errs, sc.client_portrait == null, "[③] 곁 의뢰에 그림이 있다")
	_expect(errs, sc.sets_flags.is_empty() and sc.requires_flags.is_empty() and sc.excluded_flags.is_empty() and sc.success_flags.is_empty() and sc.partner == null and sc.extra_order == null and sc.modifiers.is_empty(), "[③] 곁 의뢰에 플래그 · 짝 · 덤 · 덧조건이 있다")
	# ④ 사연
	var key_text := kc.dialogue
	_expect(errs, not key_text.contains("\n"), "[④] 열쇠 사연이 한 문단이 아니다")
	for word in ["초안", "청받은 쪽", "먼저", "그다음", "몸통", "다리에", "스쳐도", "깊이"]:
		_expect(errs, key_text.contains(word), "[④] 열쇠 사연에 '%s'가 없다" % word)
	_expect(errs, _last_sentence(key_text).contains("세 합"), "[④] 열쇠 사연의 끝 문장에 '세 합'이 없다")
	var side_paras := sc.dialogue.split("\n")
	_expect(errs, side_paras.size() == 2, "[④] 곁 사연이 문단 둘이 아니다(%d)" % side_paras.size())
	if side_paras.size() == 2:
		_expect(errs, String(side_paras[0]).contains("빈첸차") and _last_sentence(String(side_paras[0])).contains("버티면"), "[④] 곁 첫 문단에 '빈첸차'가 없거나 끝 문장에 '버티면'이 없다")
		for word in ["받아", "먼저 칼", "안 판답디다"]:
			_expect(errs, String(side_paras[1]).contains(word), "[④] 곁 둘째 문단에 '%s'가 없다" % word)
	_expect(errs, sc.dialogue.length() <= StoryText.DIALOGUE_MAX, "[④] 곁 사연이 %d자를 넘는다" % StoryText.DIALOGUE_MAX)
	_expect(errs, StoryText.compose_dialogue(key_text, "가".repeat(longest)).length() <= StoryText.DIALOGUE_MAX, "[④] 열쇠 사연 + 가장 긴 문단이 %d자를 넘는다" % StoryText.DIALOGUE_MAX)
	# ⑤ 소식 넷
	var want_news := [
		{"id": "nino_pen", "wait": 8, "flags": PackedStringArray(), "word": "니노"},
		{"id": "diamante_towns", "wait": 10, "flags": PackedStringArray(), "word": "디아만테"},
		{"id": "leaflet_posted", "wait": 14, "flags": PackedStringArray(["leaflet_kept"]), "word": "모데스토"},
		{"id": "market_quiet", "wait": 16, "flags": PackedStringArray(["marketday_kept"]), "word": "콘체타"},
	]
	for i in 4:
		var item := news[i]
		var want: Dictionary = want_news[i]
		_expect(errs, String(item.id) == String(want["id"]) and item.after_chapter == &"rite" and item.wait_days == int(want["wait"]) and item.needs_end == "" and item.requires_flags == want["flags"] and item.excluded_flags.is_empty() and item.text.contains(String(want["word"])), "[⑤] %s의 칸 · 글이 명세와 다르다" % String(want["id"]))
	# ⑥ 조합은 T404 꼴(둘까지)
	var all: Array[Commission] = CommissionLibrary.load_tree("res://data/commissions")
	for mine: Commission in [kc, sc]:
		var mine_key := _combo_key(mine)
		var same := 0
		for other in all:
			if _combo_key(other) == mine_key:
				same += 1
		_expect(errs, same <= 2, "[⑥] %s와 조합이 같은 의뢰가 %d(둘까지)다(%s)" % [mine.resource_path.get_file(), same, mine_key])
	return "OK" if errs.is_empty() else " / ".join(errs)


const UNENDED_PATH := "res://data/story/chapter_11.tres"
const UNENDED_KEY_PATH := "res://data/tales/unended_zanobi.tres"
const UNENDED_NEWS_DIR := "res://data/story/news/"
const UNENDED_FIRST_DAY := 220
# 계획 129 C2 ③ 뒤의 값(사다리를 밟으면 이 한 곳과 사연의 수 낱말만 고친다)
const UNENDED_DISARMS := 4
const UNENDED_DISARMS_WORD := "네 번"
const UNENDED_POSTURE_MAX := 7
const UNENDED_POSTURE_RECOVER := 3

const POSTED_PATH := "res://data/story/chapter_12.tres"
const POSTED_KEY_PATH := "res://data/tales/posted_nino.tres"
const POSTED_SLEEVE_PATH := "res://data/commissions/variants/milliner_sleeve.tres"
const POSTED_FIRST_DAY := 250
# 계획 203 C2 ③ 뒤의 값(사다리 한 걸음 — 결정 3258. 사다리를 밟으면 이 한 곳과 사연의 수 낱말만 고친다)
const POSTED_COUNT := 1
const POSTED_COUNT_WORD := "한 번"

const SIGNS_CHAPTER_PATH := "res://data/story/chapter_13.tres"
const SIGNS_KEY_PATH := "res://data/tales/signs_modesto.tres"
const SIGNS_SIDE_PATH := "res://data/tales/signs_vincenza.tres"
const SIGNS_FIRST_DAY := 280
# 계획 207 C2 ③ 뒤의 값(사다리를 밟으면 이 두 곳만 고친다 — 결정 3304)
const SIGNS_POSTURE: Array[int] = [0, 0]
const SIDE_POSTURE: Array[int] = [7, 3]
const Tables := preload("res://tests/story_tables.gd")


## 데이터가 남기는 표시 전부(cameo_problems · interlude_problems의 all_flags).
func _unended_data_flags(sched: DaySchedule) -> PackedStringArray:
	var commissions: Array[Commission] = []
	for day_data in sched.days:
		commissions.append_array((day_data as DayData).commissions)
	for entry in sched.tales:
		var tale := entry as TaleData
		if tale != null and tale.commission != null:
			commissions.append(tale.commission)
	var out := PackedStringArray()
	for commission in commissions:
		for each in [commission, commission.partner]:
			var one := each as Commission
			if one == null:
				continue
			for flag in one.sets_flags:
				if not out.has(flag):
					out.append(flag)
			for flag in one.success_flags:
				if not out.has(flag):
					out.append(flag)
	return out


func t479_chapter_eleven_data() -> String:
	var errs: Array[String] = []
	var chapter := load(UNENDED_PATH) as StoryChapter
	var key := load(UNENDED_KEY_PATH) as TaleData
	var news: Array[StoryNews] = []
	for news_id in ["zanobi_last_writ", "irene_binding"]:
		var item := load(UNENDED_NEWS_DIR + news_id + ".tres") as StoryNews
		if item == null:
			return "소식 %s를 읽지 못했다" % news_id
		news.append(item)
	if chapter == null or key == null or key.commission == null:
		return "11장 · 이야기 · 의뢰를 읽지 못했다"
	var kc := key.commission
	# Old14는 앞 장 다섯만 든 14일 틀이라 11장 · 2막 끝 · 연계 표시가 없다 — 실제 일정을 읽는다(T441 · T450과 같다)
	var sched := load(Session.SCHEDULE_PATH) as DaySchedule
	if sched == null or sched.chapters.is_empty():
		return "실제 일정을 읽지 못했다"
	# ① 장
	_expect(errs, String(chapter.id) == "unended" and chapter.title == "끝을 보지 않는 판" and chapter.key_tale == &"unended_zanobi", "[①] id · 제목 · 열쇠 이야기")
	_expect(errs, chapter.side_tales.is_empty(), "[①] 곁 이야기가 있다")
	_expect(errs, chapter.act == 2 and chapter.retry_limit == 2 and chapter.retry_wait_days == 3 and chapter.retry_paragraphs.size() == 2, "[①] act 2 · retry_limit 2 · retry_wait_days 3 · 다시 청함 문단 둘이 아니다")
	_expect(errs, chapter.min_reputation == 20 and chapter.min_done == 12 and chapter.min_day == UNENDED_FIRST_DAY and chapter.gap_days == 22 and chapter.latest_day == 262, "[①] 문 칸이 20 · 12 · 220 · 22 · 262가 아니다")
	_expect(errs, chapter.min_knots == 4 and chapter.requires_knots == Array([&"letter", &"inn", &"leaflet", &"marketday"]) and chapter.requires_flags.is_empty(), "[①] min_knots 4 · requires_knots [letter, inn, leaflet, marketday] · requires_flags 빔이 아니다")
	var longest := 0
	if chapter.branches.size() == 3 and chapter.branches[0] != null and chapter.branches[1] != null and chapter.branches[2] != null:
		var inked := chapter.branches[0]
		var marked := chapter.branches[1]
		var base := chapter.branches[2]
		_expect(errs, String(inked.id) == "inked" and inked.requires_flags.is_empty() and inked.after_chapter == &"draft" and inked.after_end == "kept", "[①] 첫 갈래가 draft가 kept로 끝난 뒤의 inked가 아니다")
		_expect(errs, String(marked.id) == "marked" and marked.requires_flags.is_empty() and marked.after_chapter == &"league" and marked.after_end == "kept", "[①] 둘째 갈래가 league가 kept로 끝난 뒤의 marked가 아니다")
		_expect(errs, String(base.id) == "base" and base.requires_flags.is_empty() and base.after_chapter == &"" and base.after_end == "", "[①] 셋째 갈래가 입력 없는 base가 아니다")
		for branch in [inked, marked, base]:
			_expect(errs, branch.paragraph.strip_edges() != "", "[①] 갈래 %s의 문단이 비었다" % String(branch.id))
			longest = maxi(longest, branch.paragraph.length())
	else:
		errs.append("[①] 갈래가 셋이 아니다(%d)" % chapter.branches.size())
	var end_texts: Array[String] = [chapter.end_text_kept, chapter.end_text_failed, chapter.end_text_declined]
	var irene := false
	for text in end_texts:
		_expect(errs, text.strip_edges() != "" and text.contains("판관"), "[①] 끝 글이 비었거나 '판관'이 없다: %s" % text)
		irene = irene or text.contains("이레네")
	_expect(errs, irene, "[①] 끝 글 셋에 '이레네'가 없다")
	for text in [chapter.end_text_kept, chapter.end_text_failed]:
		_expect(errs, text.contains("끝까지") and text.contains("줄"), "[①] kept · failed 끝 글에 '끝까지' · '줄'이 없다: %s" % text)
	for text in [chapter.title, chapter.mood_text, chapter.open_text]:
		_expect(errs, String(text).strip_edges() != "", "[①] 장의 글 칸이 비었다")
	if chapter.retry_paragraphs.size() == 2:
		_expect(errs, chapter.retry_paragraphs[0].contains("줄을 그었소") and chapter.retry_paragraphs[0].contains("첫 피까지"), "[①] 첫 다시 청함 문단에 '줄을 그었소' · '첫 피까지'가 없다")
	var want_cameos := [["letter_kept", ["kept", "failed"]], ["widow_kept", ["kept", "failed"]], ["story.end.circuit.kept", ["declined"]]]
	_expect(errs, chapter.cameos.size() == 3, "[①] 증인 줄이 셋이 아니다(%d)" % chapter.cameos.size())
	if chapter.cameos.size() == 3:
		for i in 3:
			var line := chapter.cameos[i]
			_expect(errs, line != null and line.flag == String(want_cameos[i][0]) and line.ends == PackedStringArray(want_cameos[i][1]), "[①] 증인 줄 %d의 표시 · ends가 명세와 다르다" % i)
	var problems := StoryText.text_problems([chapter], [key])
	_expect(errs, problems.is_empty(), "[①] 글 한도: %s" % ", ".join(problems))
	var data_flags := _unended_data_flags(sched)
	var cameo_issues := StoryText.cameo_problems(sched.chapters, data_flags)
	_expect(errs, cameo_issues.is_empty(), "[①] 증인 줄: %s" % ", ".join(cameo_issues))
	var interlude_issues := StoryText.interlude_problems(sched.chapters, data_flags)
	_expect(errs, interlude_issues.is_empty(), "[①] 막간: %s" % ", ".join(interlude_issues))
	var digit_texts: Array[String] = [chapter.mood_text, chapter.open_text, chapter.retry_text, kc.dialogue, chapter.interlude_title, chapter.interlude_text_kept, chapter.interlude_text_failed, chapter.interlude_text_declined, chapter.interlude_mood_kept, chapter.interlude_mood_failed, chapter.interlude_mood_declined]
	for item in news:
		digit_texts.append(item.text)
	digit_texts.append_array(end_texts)
	for paragraph in chapter.retry_paragraphs:
		digit_texts.append(paragraph)
	for branch in chapter.branches:
		digit_texts.append(branch.paragraph)
	for cameo in chapter.cameos:
		digit_texts.append(cameo.text)
	for cameo in chapter.interlude_lines:
		digit_texts.append(cameo.text)
	for text in digit_texts:
		_expect(errs, not _has_ascii_digit(text) and not text.contains("\""), "[①] 글에 아라비아 숫자나 큰따옴표가 있다: %s" % text)
	# ② 막간
	_expect(errs, chapter.interlude_title == "판관의 장부" and not chapter.unties_scabbard, "[②] 막간 제목이 「판관의 장부」가 아니거나 unties_scabbard가 참이다")
	for text in [chapter.interlude_text_kept, chapter.interlude_text_failed, chapter.interlude_text_declined, chapter.interlude_sign, chapter.interlude_mood_kept, chapter.interlude_mood_failed, chapter.interlude_mood_declined]:
		_expect(errs, String(text).strip_edges() != "", "[②] 막간 칸이 비었다")
	var want_lines := [["story.end.draft.kept", []], ["lamberto_met", ["kept"]], ["story.act.2", ["failed", "declined"]]]
	_expect(errs, chapter.interlude_lines.size() == 3, "[②] 막간 줄이 셋이 아니다(%d)" % chapter.interlude_lines.size())
	if chapter.interlude_lines.size() == 3:
		for i in 3:
			var line := chapter.interlude_lines[i]
			_expect(errs, line != null and line.flag == String(want_lines[i][0]) and line.ends == PackedStringArray(want_lines[i][1]), "[②] 막간 줄 %d의 표시 · ends가 명세와 다르다" % i)
	_expect(errs, StoryLine.act_last(sched.chapters, 2) != null and String(StoryLine.act_last(sched.chapters, 2).id) == "unended", "[②] 2막의 마지막 장이 unended가 아니다")
	# ③ 이야기 칸
	_expect(errs, key.id == &"unended_zanobi" and key.decline_returns == 2 and key.decline_wait_days == 2 and key.chapter == &"unended" and key.chapter_wait_days == 0 and key.until_day == 0, "[③] 열쇠 이야기의 칸이 2 · 2 · 0 · 0이 아니다")
	# ④ 의뢰
	_expect(errs, kc.conditions.size() == 1 and kc.conditions[0] is DisarmCondition, "[④] 열쇠 의뢰의 조건이 DisarmCondition 하나가 아니다")
	if kc.conditions.size() == 1 and kc.conditions[0] is DisarmCondition:
		var dis := kc.conditions[0] as DisarmCondition
		_expect(errs, dis.disarms_needed == UNENDED_DISARMS, "[④] 무장 해제 수가 %d가 아니다(%d)" % [UNENDED_DISARMS, dis.disarms_needed])
		_expect(errs, is_equal_approx(dis.min_margin, 0.5) and dis.hit_penalty == 40 and dis.graze_penalty == 0 and dis.short_penalty == 10, "[④] 무장 해제 값이 0.5 · 40 · 0 · 10이 아니다")
		_expect(errs, dis.partial_scores == PackedInt32Array([0, 20, 40]), "[④] partial_scores가 0 · 20 · 40이 아니다 %s" % str(dis.partial_scores))
	_expect(errs, kc.opponent_posture_max == UNENDED_POSTURE_MAX and kc.opponent_recover_posture == UNENDED_POSTURE_RECOVER, "[④] 열쇠 의뢰의 자세 칸이 %d · %d가 아니다" % [UNENDED_POSTURE_MAX, UNENDED_POSTURE_RECOVER])
	_expect(errs, _opp_file(kc) == "opponent_15.tres" and kc.stage != null and kc.stage.resource_path.get_file() == "piazza.tres", "[④] 열쇠 의뢰의 상대 · 무대가 15 · piazza가 아니다")
	_expect(errs, kc.client_portrait == null, "[④] 열쇠 의뢰에 그림이 있다")
	_expect(errs, kc.duel_music == &"mus_duel_grave", "[④] 열쇠 의뢰의 결투 곡이 mus_duel_grave가 아니다")
	_expect(errs, kc.sets_flags.is_empty() and kc.requires_flags.is_empty() and kc.excluded_flags.is_empty() and kc.success_flags.is_empty() and kc.partner == null and kc.extra_order == null and kc.modifiers.is_empty(), "[④] 열쇠 의뢰에 플래그 · 짝 · 덤 · 덧조건이 있다")
	# ⑤ 사연
	var key_text := kc.dialogue
	_expect(errs, not key_text.contains("\n"), "[⑤] 열쇠 사연이 한 문단이 아니다")
	for word in ["자노비", "끝까지", "받아넘", "떨어뜨", "피를", UNENDED_DISARMS_WORD]:
		_expect(errs, key_text.contains(word), "[⑤] 열쇠 사연에 '%s'가 없다" % word)
	var last := _last_sentence(key_text)
	_expect(errs, last.contains("헛치게") and last.contains("다시 든"), "[⑤] 열쇠 사연의 끝 문장에 '헛치게' · '다시 든'이 없다")
	_expect(errs, StoryText.compose_dialogue(key_text, "가".repeat(longest)).length() <= StoryText.DIALOGUE_MAX, "[⑤] 열쇠 사연 + 가장 긴 문단이 %d자를 넘는다" % StoryText.DIALOGUE_MAX)
	for paragraph in chapter.retry_paragraphs:
		_expect(errs, StoryText.compose_dialogue(key_text, paragraph).length() <= StoryText.DIALOGUE_MAX, "[⑤] 열쇠 사연 + 다시 청함 문단이 %d자를 넘는다" % StoryText.DIALOGUE_MAX)
	# ⑥ 소식 둘
	var want_news := [["zanobi_last_writ", 10, "자노비"], ["irene_binding", 18, "이레네"]]
	for i in 2:
		var item := news[i]
		var want: Array = want_news[i]
		_expect(errs, String(item.id) == String(want[0]) and item.after_chapter == &"draft" and item.wait_days == int(want[1]) and item.needs_end == "" and item.requires_flags.is_empty() and item.excluded_flags.is_empty() and item.text.contains(String(want[2])), "[⑥] %s의 칸 · 글이 명세와 다르다" % String(want[0]))
	# ⑦ DayState: 앞 막에서 푼 칼집은 2막 막간 판에서도 풀린 그림(결정 3170)
	var unended_done := StoryLine.done_flag("unended", UNENDED_FIRST_DAY, "kept", 20)
	for row: Array in [["kept", true], ["failed", false]]:
		var five_done := StoryLine.done_flag(EDICT_ID, EDICT_FIRST_DAY, String(row[0]), 12)
		var day := _make_day(sched, UNENDED_FIRST_DAY + 1, 30, [five_done, StoryLine.interlude_flag(1), unended_done])
		_expect(errs, day.interlude_chapter() != null and String(day.interlude_chapter().id) == "unended", "[⑦ %s] 2막 막간이 서지 않는다" % row[0])
		_expect(errs, day.interlude_untied() == bool(row[1]), "[⑦ %s] interlude_untied가 %s가 아니다" % [row[0], str(row[1])])
		_expect(errs, day.prologue_text() == StoryText.interlude_text(chapter, "kept", day.flags) and day.prologue_text().begins_with(StoryText.interlude_body(chapter, "kept")), "[⑦ %s] 막간 판의 글이 2막 막간 글이 아니다" % row[0])
	# ⑧ 조합은 T404 꼴(둘까지)
	var all: Array[Commission] = CommissionLibrary.load_tree("res://data/commissions")
	var mine_key := _combo_key(kc)
	var same := 0
	for other in all:
		if _combo_key(other) == mine_key:
			same += 1
	_expect(errs, same <= 2, "[⑧] %s와 조합이 같은 의뢰가 %d(둘까지)다(%s)" % [kc.resource_path.get_file(), same, mine_key])
	return "OK" if errs.is_empty() else " / ".join(errs)


func t486_chapter_twelve_data() -> String:
	var errs: Array[String] = []
	var chapter := load(POSTED_PATH) as StoryChapter
	var key := load(POSTED_KEY_PATH) as TaleData
	var sleeve := load(POSTED_SLEEVE_PATH) as Commission
	if chapter == null or key == null or key.commission == null or sleeve == null:
		return "12장 · 이야기 · 의뢰 · 소매 의뢰를 읽지 못했다"
	var kc := key.commission
	var sched := load(Session.SCHEDULE_PATH) as DaySchedule
	if sched == null or sched.chapters.is_empty():
		return "실제 일정을 읽지 못했다"
	# ① 장
	_expect(errs, String(chapter.id) == "posted" and chapter.title == "날짜가 붙은 칙령" and chapter.key_tale == &"posted_nino", "[①] id · 제목 · 열쇠 이야기")
	_expect(errs, chapter.side_tales.is_empty(), "[①] 곁 이야기가 있다")
	_expect(errs, chapter.act == 3 and chapter.retry_limit == 0, "[①] act 3 · retry_limit 0이 아니다")
	_expect(errs, chapter.min_reputation == 20 and chapter.min_done == 12 and chapter.min_day == POSTED_FIRST_DAY and chapter.gap_days == 22 and chapter.latest_day == 310, "[①] 문 칸이 20 · 12 · 250 · 22 · 310이 아니다")
	_expect(errs, chapter.min_knots == 0 and chapter.requires_knots.is_empty() and chapter.requires_flags.is_empty(), "[①] min_knots 0 · requires_knots 빔 · requires_flags 빔이 아니다")
	var longest := 0
	if chapter.branches.size() == 2 and chapter.branches[0] != null and chapter.branches[1] != null:
		var fallen := chapter.branches[0]
		var base := chapter.branches[1]
		_expect(errs, String(fallen.id) == "fallen" and fallen.requires_flags.is_empty() and fallen.after_chapter == &"unended" and fallen.after_end == "kept", "[①] 첫 갈래가 unended가 kept로 끝난 뒤의 fallen이 아니다")
		_expect(errs, String(base.id) == "base" and base.requires_flags.is_empty() and base.after_chapter == &"" and base.after_end == "", "[①] 둘째 갈래가 입력 없는 base가 아니다")
		for branch in [fallen, base]:
			_expect(errs, branch.paragraph.strip_edges() != "", "[①] 갈래 %s의 문단이 비었다" % String(branch.id))
			longest = maxi(longest, branch.paragraph.length())
	else:
		errs.append("[①] 갈래가 둘이 아니다(%d)" % chapter.branches.size())
	var end_texts: Array[String] = [chapter.end_text_kept, chapter.end_text_failed, chapter.end_text_declined]
	for text in end_texts:
		_expect(errs, text.strip_edges() != "" and text.contains("젬마"), "[①] 끝 글이 비었거나 '젬마'가 없다: %s" % text)
	_expect(errs, chapter.end_text_kept.contains("니노") and chapter.end_text_failed.contains("니노"), "[①] kept · failed 끝 글에 '니노'가 없다")
	_expect(errs, chapter.open_text.contains("묶인 장부") and chapter.open_text.contains("칙령의 첫 장"), "[①] 열림 글에 '묶인 장부' · '칙령의 첫 장'이 없다")
	for text in [chapter.title, chapter.mood_text, chapter.open_text]:
		_expect(errs, String(text).strip_edges() != "", "[①] 장의 글 칸이 비었다")
	var want_cameos := [["story.end.draft.kept", ["kept", "failed"]], ["story.end.draft.failed", ["kept", "failed"]], ["story.end.draft.declined", ["declined"]], ["story.end.draft.kept", ["declined"]]]
	_expect(errs, chapter.cameos.size() == 4, "[①] 증인 줄이 넷이 아니다(%d)" % chapter.cameos.size())
	if chapter.cameos.size() == 4:
		for i in 4:
			var line := chapter.cameos[i]
			_expect(errs, line != null and line.flag == String(want_cameos[i][0]) and line.ends == PackedStringArray(want_cameos[i][1]), "[①] 증인 줄 %d의 표시 · ends가 명세와 다르다" % i)
	var problems := StoryText.text_problems([chapter], [key])
	_expect(errs, problems.is_empty(), "[①] 글 한도: %s" % ", ".join(problems))
	var data_flags := _unended_data_flags(sched)
	var cameo_issues := StoryText.cameo_problems(sched.chapters, data_flags)
	_expect(errs, cameo_issues.is_empty(), "[①] 증인 줄: %s" % ", ".join(cameo_issues))
	var interlude_issues := StoryText.interlude_problems(sched.chapters, data_flags)
	_expect(errs, interlude_issues.is_empty(), "[①] 막간: %s" % ", ".join(interlude_issues))
	_expect(errs, chapter.interlude_title.strip_edges() == "" and not chapter.unties_scabbard, "[①] 막간 제목이 있거나 unties_scabbard가 참이다")
	var digit_texts: Array[String] = [chapter.mood_text, chapter.open_text, chapter.retry_text, kc.dialogue]
	digit_texts.append_array(end_texts)
	for branch in chapter.branches:
		digit_texts.append(branch.paragraph)
	for cameo in chapter.cameos:
		digit_texts.append(cameo.text)
	for text in digit_texts:
		_expect(errs, not _has_ascii_digit(text) and not text.contains("\""), "[①] 글에 아라비아 숫자나 큰따옴표가 있다: %s" % text)
	var first_act3: StoryChapter = null
	for entry: StoryChapter in sched.chapters:
		if entry.act == 3:
			first_act3 = entry
			break
	_expect(errs, first_act3 != null and String(first_act3.id) == "posted", "[①] 3막의 첫 장이 posted가 아니다")
	# ② 이야기 칸
	_expect(errs, key.id == &"posted_nino" and key.decline_returns == 2 and key.decline_wait_days == 2 and key.chapter == &"posted" and key.chapter_wait_days == 0 and key.until_day == 0, "[②] 열쇠 이야기의 칸이 2 · 2 · 0 · 0이 아니다")
	# ③ 의뢰
	_expect(errs, kc.conditions.size() == 1 and kc.conditions[0] is ProvokeCondition, "[③] 열쇠 의뢰의 조건이 ProvokeCondition 하나가 아니다")
	if kc.conditions.size() == 1 and kc.conditions[0] is ProvokeCondition:
		var pro := kc.conditions[0] as ProvokeCondition
		_expect(errs, pro.count == POSTED_COUNT, "[③] 받아낼 수가 %d가 아니다(%d)" % [POSTED_COUNT, pro.count])
		_expect(errs, pro.short_penalty == 25 and pro.finish_part == -1 and pro.hit_penalty == 30, "[③] 끌어내기 값이 25 · -1 · 30이 아니다")
		_expect(errs, pro.trigger_note.strip_edges() != "", "[③] trigger_note가 비었다")
	_expect(errs, _opp_file(kc) == "opponent_19.tres" and kc.stage != null and kc.stage.resource_path.get_file() == "piazza.tres", "[③] 열쇠 의뢰의 상대 · 무대가 19 · piazza가 아니다")
	_expect(errs, kc.client_portrait != null and kc.client_portrait.resource_path.get_file() == "nino.png", "[③] 열쇠 의뢰의 그림이 nino.png가 아니다")
	_expect(errs, kc.duel_music == &"mus_duel_grave", "[③] 열쇠 의뢰의 결투 곡이 mus_duel_grave가 아니다")
	_expect(errs, kc.opponent_posture_max == 7 and kc.opponent_recover_posture == 3, "[③] 열쇠 의뢰의 자세 칸이 7 · 3이 아니다")
	_expect(errs, kc.sets_flags == PackedStringArray(["gemma_met"]), "[③] sets_flags가 gemma_met 하나가 아니다")
	_expect(errs, kc.requires_flags.is_empty() and kc.excluded_flags.is_empty() and kc.success_flags.is_empty() and kc.partner == null and kc.extra_order == null and kc.modifiers.is_empty(), "[③] 열쇠 의뢰에 문 · 결과 표시 · 짝 · 덤 · 덧조건이 있다")
	_expect(errs, kc.base_reward == 55 and kc.tip_max == 25, "[③] 보수 · 팁이 55 · 25가 아니다")
	# ④ 사연
	var key_text := kc.dialogue
	_expect(errs, not key_text.contains("\n"), "[④] 열쇠 사연이 한 문단이 아니다")
	for word in ["니노", "젬마", "끝을 청", "셋째", "일부러", POSTED_COUNT_WORD, "받아내", "피하지 말고", "숨기지 않고", "거둘 때도"]:
		_expect(errs, key_text.contains(word), "[④] 열쇠 사연에 '%s'가 없다" % word)
	_expect(errs, StoryText.compose_dialogue(key_text, "가".repeat(longest)).length() <= StoryText.DIALOGUE_MAX, "[④] 열쇠 사연 + 가장 긴 문단이 %d자를 넘는다" % StoryText.DIALOGUE_MAX)
	# ⑤ 새 얼굴 문
	var face: Dictionary = Tables.NEW_FACES.get("opponent_19", {})
	_expect(errs, String(face.get("first_tale", "")) == "posted_nino" and String(face.get("gate", "")) == "gemma_met", "[⑤] NEW_FACES의 opponent_19가 posted_nino · gemma_met이 아니다")
	_expect(errs, sleeve.requires_flags == PackedStringArray(["gemma_met"]), "[⑤] milliner_sleeve의 requires_flags가 gemma_met 하나가 아니다")
	# ⑥ 조합은 T404 꼴(둘까지)
	var all: Array[Commission] = CommissionLibrary.load_tree("res://data/commissions")
	var mine_key := _combo_key(kc)
	var same := 0
	for other in all:
		if _combo_key(other) == mine_key:
			same += 1
	_expect(errs, same <= 2, "[⑥] %s와 조합이 같은 의뢰가 %d(둘까지)다(%s)" % [kc.resource_path.get_file(), same, mine_key])
	return "OK" if errs.is_empty() else " / ".join(errs)


func t653_chapter_thirteen_data() -> String:
	var errs: Array[String] = []
	var chapter := load(SIGNS_CHAPTER_PATH) as StoryChapter
	var key := load(SIGNS_KEY_PATH) as TaleData
	var side := load(SIGNS_SIDE_PATH) as TaleData
	var crowd := load("res://data/commissions/variants/ines_crowd.tres") as Commission
	var news: Array[StoryNews] = []
	for news_id in ["chimenti_season", "gemma_teacher", "tomaso_dot", "tomaso_bracket"]:
		var item := load(UNENDED_NEWS_DIR + news_id + ".tres") as StoryNews
		if item == null:
			return "소식 %s를 읽지 못했다" % news_id
		news.append(item)
	if chapter == null or key == null or key.commission == null or side == null or side.commission == null or crowd == null:
		return "13장 · 이야기 · 의뢰 · 이네스 군중 의뢰를 읽지 못했다"
	var kc := key.commission
	var sc := side.commission
	var sched := load(Session.SCHEDULE_PATH) as DaySchedule
	if sched == null or sched.chapters.is_empty():
		return "실제 일정을 읽지 못했다"
	# ① 장
	_expect(errs, String(chapter.id) == "signs" and chapter.title == "세 간판" and chapter.key_tale == &"signs_modesto", "[①] id · 제목 · 열쇠 이야기")
	_expect(errs, chapter.side_tales == Array([&"signs_vincenza"]), "[①] 곁 이야기가 signs_vincenza 하나가 아니다")
	_expect(errs, chapter.act == 3 and chapter.retry_limit == 0, "[①] act 3 · retry_limit 0이 아니다")
	_expect(errs, chapter.min_reputation == 20 and chapter.min_done == 12 and chapter.min_day == SIGNS_FIRST_DAY and chapter.gap_days == 22 and chapter.latest_day == 338, "[①] 문 칸이 20 · 12 · 280 · 22 · 338이 아니다")
	_expect(errs, chapter.min_knots == 0 and chapter.requires_knots.is_empty() and chapter.requires_flags.is_empty(), "[①] min_knots 0 · requires_knots 빔 · requires_flags 빔이 아니다")
	var longest := 0
	if chapter.branches.size() == 2 and chapter.branches[0] != null and chapter.branches[1] != null:
		var answered := chapter.branches[0]
		var base := chapter.branches[1]
		_expect(errs, String(answered.id) == "answered" and answered.requires_flags.is_empty() and answered.after_chapter == &"posted" and answered.after_end == "kept", "[①] 첫 갈래가 posted가 kept로 끝난 뒤의 answered가 아니다")
		_expect(errs, String(base.id) == "base" and base.requires_flags.is_empty() and base.after_chapter == &"" and base.after_end == "", "[①] 둘째 갈래가 입력 없는 base가 아니다")
		for branch in [answered, base]:
			_expect(errs, branch.paragraph.strip_edges() != "", "[①] 갈래 %s의 문단이 비었다" % String(branch.id))
			longest = maxi(longest, branch.paragraph.length())
	else:
		errs.append("[①] 갈래가 둘이 아니다(%d)" % chapter.branches.size())
	var end_texts: Array[String] = [chapter.end_text_kept, chapter.end_text_failed, chapter.end_text_declined]
	for text in end_texts:
		_expect(errs, text.strip_edges() != "" and text.contains("키멘티"), "[①] 끝 글이 비었거나 '키멘티'가 없다: %s" % text)
	_expect(errs, chapter.end_text_kept.contains("모데스토") and chapter.end_text_failed.contains("모데스토"), "[①] kept · failed 끝 글에 '모데스토'가 없다")
	_expect(errs, chapter.open_text.contains("끝 판이 남은 도시") and chapter.open_text.contains("항구"), "[①] 열림 글에 '끝 판이 남은 도시' · '항구'가 없다")
	_expect(errs, chapter.mood_text.contains("세 간판"), "[①] 형편 글에 '세 간판'이 없다")
	for text in [chapter.title, chapter.mood_text, chapter.open_text]:
		_expect(errs, String(text).strip_edges() != "", "[①] 장의 글 칸이 비었다")
	_expect(errs, chapter.cameos.is_empty(), "[①] 증인 줄이 있다(%d)" % chapter.cameos.size())
	var problems := StoryText.text_problems([chapter], [key, side])
	_expect(errs, problems.is_empty(), "[①] 글 한도: %s" % ", ".join(problems))
	var data_flags := _unended_data_flags(sched)
	var cameo_issues := StoryText.cameo_problems(sched.chapters, data_flags)
	_expect(errs, cameo_issues.is_empty(), "[①] 증인 줄: %s" % ", ".join(cameo_issues))
	var interlude_issues := StoryText.interlude_problems(sched.chapters, data_flags)
	_expect(errs, interlude_issues.is_empty(), "[①] 막간: %s" % ", ".join(interlude_issues))
	_expect(errs, chapter.interlude_title.strip_edges() == "" and not chapter.unties_scabbard, "[①] 막간 제목이 있거나 unties_scabbard가 참이다")
	var digit_texts: Array[String] = [chapter.mood_text, chapter.open_text, chapter.retry_text, kc.dialogue, sc.dialogue]
	for item in news:
		digit_texts.append(item.text)
	digit_texts.append_array(end_texts)
	for branch in chapter.branches:
		digit_texts.append(branch.paragraph)
	for text in digit_texts:
		_expect(errs, not _has_ascii_digit(text) and not text.contains("\""), "[①] 글에 아라비아 숫자나 큰따옴표가 있다: %s" % text)
	var last_act3 := StoryLine.act_last(sched.chapters, 3)
	_expect(errs, last_act3 != null and String(last_act3.id) == "signs", "[①] 3막의 마지막 장이 signs가 아니다")
	# ② 이야기 칸
	_expect(errs, key.id == &"signs_modesto" and key.decline_returns == 2 and key.decline_wait_days == 2 and key.chapter == &"signs" and key.chapter_wait_days == 0 and key.until_day == 0, "[②] 열쇠 이야기의 칸이 2 · 2 · 0 · 0이 아니다")
	_expect(errs, side.id == &"signs_vincenza" and side.decline_returns == 0 and side.decline_wait_days == 0 and side.chapter == &"signs" and side.chapter_wait_days == 2 and side.until_day == 0, "[②] 곁 이야기의 칸이 0 · 0 · 2 · 0이 아니다")
	# ③ 열쇠 의뢰
	_expect(errs, kc.conditions.size() == 1 and kc.conditions[0] is FlourishCondition, "[③] 열쇠 의뢰의 조건이 FlourishCondition 하나가 아니다")
	if kc.conditions.size() == 1 and kc.conditions[0] is FlourishCondition:
		var fl := kc.conditions[0] as FlourishCondition
		_expect(errs, fl.recipe.size() == 3 and int(fl.recipe.get("meet", 0)) == 1 and int(fl.recipe.get("parry", 0)) == 1 and int(fl.recipe.get("habit", 0)) == 1, "[③] recipe가 meet · parry · habit 각 1이 아니다")
		_expect(errs, fl.labels.size() == 1 and String(fl.labels.get("habit", "")) == "한 바퀴 받아냄", "[③] labels가 habit 한 바퀴 받아냄 하나가 아니다")
		_expect(errs, fl.claps_needed == 3 and fl.per_kind == 1 and fl.short_penalty == 25 and fl.clap_part == -1, "[③] 박수 값이 3 · 1 · 25 · -1이 아니다")
	_expect(errs, _opp_file(kc) == "opponent_20.tres" and kc.stage != null and kc.stage.resource_path.get_file() == "piazza.tres", "[③] 열쇠 의뢰의 상대 · 무대가 20 · piazza가 아니다")
	_expect(errs, kc.client_portrait == null, "[③] 열쇠 의뢰에 그림이 있다")
	_expect(errs, kc.duel_music == &"mus_duel_grave", "[③] 열쇠 의뢰의 결투 곡이 mus_duel_grave가 아니다")
	_expect(errs, kc.opponent_posture_max == SIGNS_POSTURE[0] and kc.opponent_recover_posture == SIGNS_POSTURE[1], "[③] 열쇠 의뢰의 자세 칸이 %d · %d가 아니다" % [SIGNS_POSTURE[0], SIGNS_POSTURE[1]])
	_expect(errs, kc.sets_flags == PackedStringArray(["chimenti_met"]), "[③] sets_flags가 chimenti_met 하나가 아니다")
	_expect(errs, kc.requires_flags.is_empty() and kc.excluded_flags.is_empty() and kc.success_flags.is_empty() and kc.partner == null and kc.extra_order == null and kc.modifiers.is_empty(), "[③] 열쇠 의뢰에 문 · 결과 표시 · 짝 · 덤 · 덧조건이 있다")
	_expect(errs, kc.base_reward == 55 and kc.tip_max == 25, "[③] 보수 · 팁이 55 · 25가 아니다")
	# ④ 열쇠 사연
	var key_text := kc.dialogue
	_expect(errs, not key_text.contains("\n"), "[④] 열쇠 사연이 한 문단이 아니다")
	for word in ["모데스토", "키멘티", "구경", "박수를 세 번", "한 번까지", "맞받아", "받아넘기", "받아내", "한 바퀴", "이름은 크게, 판은 작게", "활자"]:
		_expect(errs, key_text.contains(word), "[④] 열쇠 사연에 '%s'가 없다" % word)
	for word in ["머리", "뛰어들"]:
		_expect(errs, not key_text.contains(word), "[④] 열쇠 사연에 '%s'가 있다" % word)
	_expect(errs, StoryText.compose_dialogue(key_text, "가".repeat(longest)).length() <= StoryText.DIALOGUE_MAX, "[④] 열쇠 사연 + 가장 긴 문단이 %d자를 넘는다" % StoryText.DIALOGUE_MAX)
	# ⑤ 곁 의뢰
	_expect(errs, sc.conditions.size() == 1 and sc.conditions[0] is FirstBloodCondition, "[⑤] 곁 의뢰의 조건이 FirstBloodCondition 하나가 아니다")
	_expect(errs, sc.modifiers.size() == 1 and sc.modifiers[0] is ForbidCondition, "[⑤] 곁 의뢰의 덧조건이 ForbidCondition 하나가 아니다")
	if sc.modifiers.size() == 1 and sc.modifiers[0] is ForbidCondition:
		var forbid := sc.modifiers[0] as ForbidCondition
		_expect(errs, int(forbid.kind) == 1 and forbid.penalty_per == 25, "[⑤] 덧조건이 멀리로 물러섬 금지(kind 1) · 25가 아니다")
	_expect(errs, _opp_file(sc) == "opponent_04.tres" and sc.stage != null and sc.stage.resource_path.get_file() == "alley.tres", "[⑤] 곁 의뢰의 상대 · 무대가 04 · alley가 아니다")
	_expect(errs, sc.client_portrait == null and sc.duel_music == &"", "[⑤] 곁 의뢰에 그림이나 곡이 있다")
	_expect(errs, sc.opponent_posture_max == SIDE_POSTURE[0] and sc.opponent_recover_posture == SIDE_POSTURE[1], "[⑤] 곁 의뢰의 자세 칸이 %d · %d가 아니다" % [SIDE_POSTURE[0], SIDE_POSTURE[1]])
	_expect(errs, sc.sets_flags.is_empty() and sc.requires_flags.is_empty() and sc.excluded_flags.is_empty() and sc.success_flags.is_empty(), "[⑤] 곁 의뢰에 플래그가 있다")
	_expect(errs, sc.base_reward == 50 and sc.tip_max == 25, "[⑤] 곁 의뢰의 보수 · 팁이 50 · 25가 아니다")
	var side_paras := sc.dialogue.split("\n")
	_expect(errs, side_paras.size() == 2, "[⑤] 곁 사연이 문단 둘이 아니다(%d)" % side_paras.size())
	if side_paras.size() == 2:
		for word in ["빈첸차", "세라피나", "물러"]:
			_expect(errs, String(side_paras[0]).contains(word), "[⑤] 곁 첫 문단에 '%s'가 없다" % word)
		for word in ["첫 피", "물러서", "세 간판", "얼굴은 두고"]:
			_expect(errs, String(side_paras[1]).contains(word), "[⑤] 곁 둘째 문단에 '%s'가 없다" % word)
	_expect(errs, sc.dialogue.length() <= StoryText.DIALOGUE_MAX, "[⑤] 곁 사연이 %d자를 넘는다" % StoryText.DIALOGUE_MAX)
	# ⑥ 새 얼굴 문
	var face: Dictionary = Tables.NEW_FACES.get("opponent_20", {})
	_expect(errs, String(face.get("first_tale", "")) == "signs_modesto" and String(face.get("gate", "")) == "chimenti_met", "[⑥] NEW_FACES의 opponent_20가 signs_modesto · chimenti_met이 아니다")
	_expect(errs, crowd.requires_flags == PackedStringArray(["chimenti_met"]), "[⑥] ines_crowd의 requires_flags가 chimenti_met 하나가 아니다")
	# ⑦ 12장 뒤 소식 넷
	var want_news: Array[Dictionary] = [
		{"id": "chimenti_season", "wait": 8, "end": "", "req": PackedStringArray(), "exc": PackedStringArray(), "words": ["이레네", "키멘티"]},
		{"id": "gemma_teacher", "wait": 14, "end": "", "req": PackedStringArray(), "exc": PackedStringArray(), "words": ["옛 동무"]},
		{"id": "tomaso_dot", "wait": 18, "end": "declined", "req": PackedStringArray(["story.end.draft.failed"]), "exc": PackedStringArray(), "words": ["점"]},
		{"id": "tomaso_bracket", "wait": 20, "end": "done", "req": PackedStringArray(["story.end.draft.declined"]), "exc": PackedStringArray(["story.end.posted.declined"]), "words": ["괄호"]},
	]
	for i in 4:
		var item := news[i]
		var want: Dictionary = want_news[i]
		_expect(errs, String(item.id) == String(want["id"]) and item.after_chapter == &"posted" and item.wait_days == int(want["wait"]) and item.needs_end == String(want["end"]) and item.requires_flags == want["req"] and item.excluded_flags == want["exc"], "[⑦] %s의 칸이 명세와 다르다" % String(want["id"]))
		for word in want["words"]:
			_expect(errs, item.text.contains(String(word)), "[⑦] %s의 글에 '%s'가 없다" % [String(want["id"]), String(word)])
	# ⑧ 조합은 T404 꼴(둘까지)
	var all: Array[Commission] = CommissionLibrary.load_tree("res://data/commissions")
	for mine: Commission in [kc, sc]:
		var mine_key := _combo_key(mine)
		var same := 0
		for other in all:
			if _combo_key(other) == mine_key:
				same += 1
		_expect(errs, same <= 2, "[⑧] %s와 조합이 같은 의뢰가 %d(둘까지)다(%s)" % [mine.resource_path.get_file(), same, mine_key])
	return "OK" if errs.is_empty() else " / ".join(errs)


func t262_chapter_four_to_five() -> String:
	var errs: Array[String] = []
	var first := _real_chapter()
	if first == null or _base_schedule.chapters.size() < 5:
		return "실제 일정에 장 다섯이 없다"
	var schedule := _base_schedule
	var fourth := schedule.chapters[3] as StoryChapter
	var fifth := schedule.chapters[4] as StoryChapter
	var key := load(TALE_DIR + "edict_anselmo.tres") as TaleData
	if String(fifth.id) != EDICT_ID or key == null or key.commission == null:
		return "5장 · 이야기 · 의뢰를 읽지 못했다"
	var four_end := {"kept": fourth.end_text_kept, "failed": fourth.end_text_failed, "declined": fourth.end_text_declined}
	var five_end := {"kept": fifth.end_text_kept, "failed": fifth.end_text_failed, "declined": fifth.end_text_declined}
	var wait := fifth.retry_wait_days

	# ① 4장이 끝난 폐점 셋의 카드: 4장의 머리 · 형편 · 끝 글 · 5장까지의 진행(해낸 0), prior 없음
	for end in ["kept", "failed", "declined"]:
		var day := _chapter_four_end_day(schedule, end)
		if day == null:
			errs.append("[① %s] 4장이 끝나지 않았다" % end)
			continue
		var card := StoryText.closing_card(day.flags, schedule.chapters, day.day_number, day.reputation, day.closing_summary())
		var want_progress: String = StoryText.PROGRESS_FMT % [day.reputation, fifth.min_reputation, 0, fifth.min_done]
		_expect(errs, str(card.get("head", "")) == StoryText.CARD_HEAD_FMT % ["4장", fourth.title] and str(card.get("mood", "")) == fourth.mood_text \
			and str(card.get("body", "")) == four_end[end] and str(card.get("progress", "")) == want_progress and not card.has("prior") and not card.has("prior_head"),
			"[① %s] 4장이 끝난 폐점의 카드가 꼴이 아니다 %s" % [end, str(card)])

	# ② 16일차 폐점(4장 첫날 14 · 뒤 해낸 2 · 평판 30): 5장의 문이 열린다(4장 kept면 letgo, failed면 base). 카드는 5장의 머리와 열림 글
	var morning := {}
	for row: Array in [["letgo", "kept"], ["base", "failed"]]:
		var day16 := _make_day(schedule, 16, 30, _flags_after_four(String(row[1]), 2))
		_to_closing(day16)
		var want_flag := StoryLine.open_flag(EDICT_ID, EDICT_FIRST_DAY, String(row[0]))
		_expect(errs, day16.flags.has(want_flag), "[②] %s: 16일차 폐점에 %s가 없다 %s" % [row[0], want_flag, str(day16.flags)])
		var open_card := StoryText.closing_card(day16.flags, schedule.chapters, day16.day_number, day16.reputation, day16.closing_summary())
		_expect(errs, str(open_card.get("head", "")) == StoryText.CARD_HEAD_FMT % ["5장", fifth.title] and str(open_card.get("body", "")) == fifth.open_text, "[②] %s: 열린 폐점의 카드가 5장의 머리 · 열림 글이 아니다 %s" % [row[0], str(open_card)])
		morning[String(row[0])] = Array(day16.flags)

	# ③ 17일차: 줄의 머리가 열쇠 · 꼬리표 · 사연 = dialogue + 그 갈래 문단(두 갈래 각각)
	for branch: String in morning:
		var day17 := _make_day(schedule, EDICT_FIRST_DAY, 30, morning[branch])
		var info := day17.current_chapter_info()
		_expect(errs, _stands(day17, EDICT_KEY_ID, true) and TaleLine.same(day17.current_commission(), key.commission), "[③] %s: 17일차 줄의 머리가 열쇠 의뢰가 아니다" % branch)
		_expect(errs, not info.is_empty() and bool(info["is_key"]) and int(info["index"]) == 4 and not bool(info["retry_today"]) and StoryText.chapter_tag(4) == " · 이야기 5장", "[③] %s: 열쇠 손님의 장 정보 · 꼬리표" % branch)
		_expect(errs, day17.current_dialogue() == key.commission.dialogue + "\n" + _branch_paragraph(fifth, branch), "[③] %s: 사연이 dialogue + %s 문단이 아니다" % [branch, branch])

	# ④ 다시 청함: 점수 60(해냄 아님)을 끼워 세 번 지면 진 날 + 사흘마다 다시 서고 셋째에 failed. 사이의 폐점 카드는 "N일차에 5장의 손님이 온다"
	var losing := _scored_schedule(60)
	for branch: String in morning:
		var attempt_day := EDICT_FIRST_DAY
		var attempt_flags: Array = morning[branch]
		var days_seen: Array[int] = []
		for losses in 3:
			var day := _make_day(losing, attempt_day, 30, attempt_flags)
			days_seen.append(attempt_day)
			var info := day.current_chapter_info()
			var want_paragraph := _branch_paragraph(fifth, branch) if losses == 0 else fifth.retry_paragraphs[losses - 1]
			_expect(errs, _stands(day, EDICT_KEY_ID, true) and not info.is_empty() and bool(info["retry_today"]) == (losses > 0), "[④ %s %d] %d일차 줄의 머리가 열쇠가 아니거나 다시 청한 꼬리표가 어긋난다" % [branch, losses, attempt_day])
			_expect(errs, day.current_dialogue() == key.commission.dialogue + "\n" + want_paragraph, "[④ %s %d] 사연이 dialogue + %s이 아니다" % [branch, losses, "갈래 문단" if losses == 0 else "다시 청함 %d" % losses])
			_to_closing(day, _spar_record(false))
			var st := StoryLine.state(day.flags, &"edict")
			var card := StoryText.closing_card(day.flags, schedule.chapters, day.day_number, day.reputation, day.closing_summary())
			if losses < 2:
				var next_day := attempt_day + wait
				_expect(errs, str(st["state"]) == StoryLine.OPEN and int(st["first"]) == next_day and int(st["losses"]) == losses + 1 and day.flags.has(StoryLine.open_flag(EDICT_ID, next_day, branch, losses + 1)), "[④ %s %d] 진 판 뒤의 표시가 %s가 아니다 %s" % [branch, losses, StoryLine.open_flag(EDICT_ID, next_day, branch, losses + 1), str(st)])
				_expect(errs, str(card.get("body", "")) == fifth.retry_text.replace("%d", str(next_day)), "[④ %s %d] 진 폐점 카드의 body가 retry_text(%d일차)가 아니다 '%s'" % [branch, losses, next_day, str(card.get("body", ""))])
				attempt_flags = Array(day.flags)
				for n in range(attempt_day + 1, next_day):
					var between := _make_day(schedule, n, 30, attempt_flags)
					_expect(errs, not _stands(between, EDICT_KEY_ID), "[④ %s %d] 기다리는 %d일차에 열쇠가 선다" % [branch, losses, n])
					_to_closing(between)
					var wait_card := StoryText.closing_card(between.flags, schedule.chapters, between.day_number, between.reputation, between.closing_summary())
					_expect(errs, str(wait_card.get("body", "")) == StoryText.WAIT_DAY_FMT % [next_day, "5장"], "[④ %s %d] %d일차 폐점 카드의 body가 '%d일차에 5장의 손님이 온다'가 아니다 '%s'" % [branch, losses, n, next_day, str(wait_card.get("body", ""))])
					attempt_flags = Array(between.flags)
				attempt_day = next_day
			else:
				_expect(errs, str(st["state"]) == StoryLine.DONE and str(st["end"]) == "failed" and int(st["first"]) == attempt_day, "[④ %s] 셋째 판 뒤에 장이 마지막 판의 첫날(%d)로 failed가 아니다 %s" % [branch, attempt_day, str(st)])
				_expect(errs, day.flags.has(StoryLine.done_flag(EDICT_ID, attempt_day, "failed", SCAR_DONE_AT + 2)), "[④ %s] 끝 표시가 story.done.edict.%d.failed.%d가 아니다 %s" % [branch, attempt_day, SCAR_DONE_AT + 2, str(day.flags)])
				_expect(errs, str(card.get("body", "")) == fifth.end_text_failed, "[④ %s] 셋째 판의 폐점 카드 body가 failed 끝 글이 아니다" % branch)
		print("T262 retry,%s,%s" % [branch, str(days_seen)])

	# ⑤ 날을 건너뛰지 않고 걷는다: (a) 해냄 → kept (b) 세 판을 다 짐 → failed (c) 처음부터 셋 돌려보냄 → declined (d) 한 번 지고 다시 청한 판을 셋 돌려보냄 → declined
	# ⑥ · ⑦ (a)~(d)의 끝에서 StoryLine.finished · ending, 그리고 (a)가 끝난 다음 날의 조용함
	var walks := [
		["a", ["win"], "kept", 1],
		["b", ["lose", "lose", "lose"], "failed", 3],
		["c", ["decline", "decline", "decline"], "declined", 3],
		["d", ["lose", "decline", "decline", "decline"], "declined", 4],
	]
	for row: Array in walks:
		var tag := String(row[0])
		var end := String(row[2])
		var trace := {"days": [], "tags": []}
		var walked := _walk_edict(row[1], morning["base"], trace)
		var days: Array = trace["days"]
		if walked == null:
			errs.append("[⑤ %s] 40일 안에 5장이 끝나지 않았다 %s" % [tag, str(days)])
			continue
		print("T262 walk,%s,days,%s,tags,%s" % [tag, str(days), str(trace["tags"])])
		_expect(errs, days.size() == int(row[3]) and int(days[0]) == EDICT_FIRST_DAY, "[⑤ %s] 열쇠가 선 날이 %d번 · 17일차 시작이 아니다 %s" % [tag, int(row[3]), str(days)])
		if days.size() == int(row[3]):
			_check_end(errs, walked, int(days[days.size() - 1]), end, str(five_end[end]), 4)
			for i in range(1, days.size()):
				if String(row[1][i - 1]) == "lose":
					_expect(errs, int(days[i]) == int(days[i - 1]) + wait, "[⑤ %s] 다시 청한 날이 진 날 + %d가 아니다 %s" % [tag, wait, str(days)])
				else:
					_expect(errs, int(days[i]) >= int(days[i - 1]) + key.decline_wait_days, "[⑤ %s] 다시 온 날이 뜸(%d일)보다 이르다 %s" % [tag, key.decline_wait_days, str(days)])
		# ⑦
		_expect(errs, StoryLine.finished(walked.flags, schedule.chapters) and StoryLine.ending(walked.flags, schedule.chapters) == end, "[⑦ %s] finished · ending이 %s가 아니다" % [tag, end])
		# ⑥ 5장이 끝난 다음 날: 막간(072 2689~2693)
		var after := _make_day(schedule, walked.day_number + 1, 30, Array(walked.flags))
		var body := StoryText.interlude_body(fifth, end)
		_expect(errs, body != "" and after.prologue_text() == StoryText.interlude_text(fifth, end, after.flags) and after.prologue_text().begins_with(body), "[⑥ %s] 막간 판의 글이 막간 본문 + 줄이 아니다" % tag)
		_expect(errs, after.interlude_sign() == fifth.interlude_sign, "[⑥ %s] 막간의 작은 글이 chapter_05의 interlude_sign이 아니다" % tag)
		_expect(errs, after.interlude_untied() == (end == "kept"), "[⑥ %s] interlude_untied가 끝과 다르다" % tag)
		_expect(errs, after.mark_prologue_seen() and after.flags.has("story.interlude.1") and after.prologue_text() == "", "[⑥ %s] 막간을 본 표시가 서지 않거나 글이 남는다" % tag)
		_expect(errs, after.scabbard_untied() == (end == "kept"), "[⑥ %s] 본 뒤 scabbard_untied가 끝과 다르다" % tag)
		_to_closing(after)
		var after_card := StoryText.closing_card(after.flags, schedule.chapters, after.day_number, after.reputation, after.closing_summary())
		_expect(errs, after_card == {"head": StoryText.INTERLUDE_HEAD_FMT % fifth.interlude_title, "mood": StoryText.interlude_mood(fifth, end)}, "[⑥ %s] 막간 폐점 카드가 head · mood 둘이 아니다 %s" % [tag, str(after_card)])
		_expect(errs, StoryText.title_name(after.flags, schedule.chapters) == StoryText.INTERLUDE_TITLE_FMT % fifth.interlude_title, "[⑥ %s] 막간 처음 화면의 이름이 아니다" % tag)

	# ⑧ 바스티아노(opponent_10)와 무장 해제는 기본 일정의 머리 셋에 없고 4 · 5장 열쇠로만 선다
	var bastiano_tales: Array[String] = []
	var disarm_tales: Array[String] = []
	for day_data in schedule.days:
		for commission: Commission in day_data.commissions:
			_expect(errs, commission.opponent == null or commission.opponent.resource_path != "res://data/opponents/opponent_10.tres", "[⑧] 기본 일정의 의뢰가 바스티아노를 건다 %s" % commission.resource_path)
			for condition in commission.conditions:
				_expect(errs, not (condition is DisarmCondition), "[⑧] 기본 일정의 의뢰가 무장 해제를 건다 %s" % commission.resource_path)
	for tale in schedule.tales:
		if tale.commission == null:
			continue
		if tale.commission.opponent != null and tale.commission.opponent.resource_path == "res://data/opponents/opponent_10.tres":
			bastiano_tales.append(String(tale.id))
		for condition in tale.commission.conditions:
			if condition is DisarmCondition:
				disarm_tales.append(String(tale.id))
	_expect(errs, bastiano_tales.size() == 2 and bastiano_tales.has("scar_nino") and bastiano_tales.has(EDICT_KEY_ID), "[⑧] 바스티아노를 거는 이야기가 4 · 5장 열쇠 둘이 아니다 %s" % str(bastiano_tales))
	_expect(errs, disarm_tales.size() == 1 and disarm_tales[0] == EDICT_KEY_ID, "[⑧] 무장 해제를 거는 이야기가 5장 열쇠 하나가 아니다 %s" % str(disarm_tales))
	return "OK" if errs.is_empty() else " / ".join(errs)


# ================================================================ T258 (실제 일정의 2장 → 3장 — 계획 068b)

const LEDGER_ID := "ledger"
const OATH_FLAG := "story.oath_bent"
const NOBLE_PATHS := ["res://data/commissions/variants/noble_baker.tres", "res://data/commissions/variants/noble_ledger.tres"]


## 2장(hearing)이 end로 끝나는 폐점의 하루(8일차에 2장이 열리고 9일차부터 걷는다). 못 찾으면 null.
func _chapter_two_end_day(schedule: DaySchedule, end: String) -> DayState:
	var day8 := _make_day(schedule, 8, 30, _flags_with([SEEN, StoryLine.done_flag(CHAPTER_ID, 5, "kept", CH1_DONE_AT)], CH1_DONE_AT + 5))
	_to_closing(day8)
	var flags_list: Array = Array(day8.flags)
	if end != "declined":
		var day9 := _make_day(schedule, 9, 30, flags_list)
		_to_closing(day9, _hat_record(end == "kept"))
		return day9
	for n in range(9, 25):
		var day := _make_day(schedule, n, 30, flags_list)
		_to_closing(day, null, true)
		flags_list = Array(day.flags)
		if str(StoryLine.state(day.flags, &"hearing")["state"]) == StoryLine.DONE:
			return day
	return null


## 열쇠의 대련 판: won이면 무너뜨림 셋으로 끝나고 아니면 시간이 다 됐다.
func _spar_record(won: bool) -> DuelRecord:
	var record := DuelRecord.new()
	for i in (3 if won else 0):
		record.add({"type": DuelRecord.STAGGER_START, "t": 1.0 + i})
	record.ended = true
	record.end_reason = DuelTypes.EndReason.CONDITION if won else DuelTypes.EndReason.TIME_UP
	record.elapsed = 60.0
	return record


func _attack_event(result: int, part: int, t: float) -> Dictionary:
	return {"type": DuelRecord.ATTACK, "t": t, "result": result, "direction": DuelTypes.Direction.CENTER, "height": DuelTypes.Height.MID,
		"part": part, "distance": DuelTypes.Distance.ENGAGE, "pressed_distance": DuelTypes.Distance.ENGAGE, "opponent_posture": 0,
		"opponent_state": DuelTypes.OpponentState.STAGGER, "rash": false, "posture_gain": 0, "cells": 0, "dodged": false, "lunge": false}


## 궂은일 둘의 판 기록. full = 조건을 감점 없이 채움, partial = 채우되 감점으로 충족도가 tip_floor(70) 이하, failed = 못 채움.
func _noble_record(commission: Commission, kind: String) -> DuelRecord:
	var record := DuelRecord.new()
	var t := 1.0
	var cond := commission.conditions[0]
	if cond is HoldCondition:
		if kind == "partial":
			for i in 2:
				record.add(_attack_event(DuelTypes.AttackResult.GRAZE, DuelTypes.Part.TORSO, t))
				t += 0.1
		if kind != "failed":
			for i in (cond as HoldCondition).blocks_needed:
				record.add({"type": DuelRecord.STRIKE, "t": t, "result": DuelTypes.StrikeResult.BLOCKED, "braced": false})
				t += 1.0
			record.add(_attack_event(DuelTypes.AttackResult.HIT, DuelTypes.Part.TORSO, t))
	else:
		var target: int = (cond as TargetPartCondition).target_part
		var other: int = DuelTypes.Part.HEAD if target != DuelTypes.Part.HEAD else DuelTypes.Part.TORSO
		if kind == "partial":
			for i in 2:
				record.add(_attack_event(DuelTypes.AttackResult.HIT, other, t))
				t += 0.1
		if kind != "failed":
			record.add(_attack_event(DuelTypes.AttackResult.HIT, target, t))
	record.ended = true
	record.end_reason = DuelTypes.EndReason.TIME_UP if kind == "failed" else DuelTypes.EndReason.CONDITION
	record.elapsed = 60.0
	return record


## 의뢰 하나를 새 하루에서 맡아 record로 정산한 뒤의 flags(record가 null이면 돌려보낸다).
func _settle_flags(commission: Commission, record: DuelRecord) -> Array:
	var data := DayData.new()
	var one: Array[Commission] = [commission]
	data.commissions = one
	var day := DayState.new(load(Session.ECONOMY_PATH) as EconomyRules, data, null, null, load(Session.REPUTATION_PATH) as ReputationRules)
	_kept.append(data)
	_kept.append(day)
	if record == null:
		day.decline()
	else:
		day.accept()
		day.finish_duel(record)
	return Array(day.flags)


func t258_chapter_two_to_three() -> String:
	var errs: Array[String] = []
	var first := _real_chapter()
	if first == null or _base_schedule.chapters.size() < 3:
		return "실제 일정에 장 셋이 없다"
	var schedule := _base_schedule
	var second := schedule.chapters[1] as StoryChapter
	var third := schedule.chapters[2] as StoryChapter
	var key := load(TALE_DIR + "ledger_serafina.tres") as TaleData
	var side := load(TALE_DIR + "amends_leandro.tres") as TaleData
	if String(third.id) != LEDGER_ID or key == null or side == null or key.commission == null or side.commission == null:
		return "3장 · 이야기 · 의뢰를 읽지 못했다"
	var key_path := key.commission.resource_path
	var side_path := side.commission.resource_path
	var two_end := {"kept": second.end_text_kept, "failed": second.end_text_failed, "declined": second.end_text_declined}
	var three_end := {"kept": third.end_text_kept, "failed": third.end_text_failed, "declined": third.end_text_declined}

	# ① 2장이 끝난 폐점의 카드(2장의 머리 · 형편 · 끝 글 · 3장까지의 진행, prior 없음)와 그다음 날의 카드(body 없음) · 처음 화면의 2장 이름
	for end in ["kept", "failed", "declined"]:
		var day := _chapter_two_end_day(schedule, end)
		if day == null:
			errs.append("[① %s] 2장이 끝나지 않았다" % end)
			continue
		var card := StoryText.closing_card(day.flags, schedule.chapters, day.day_number, day.reputation, day.closing_summary())
		var want_progress: String = StoryText.PROGRESS_FMT % [day.reputation, third.min_reputation, 0, third.min_done]
		_expect(errs, str(card.get("head", "")) == StoryText.CARD_HEAD_FMT % ["2장", second.title] and str(card.get("mood", "")) == second.mood_text \
			and str(card.get("body", "")) == two_end[end] and str(card.get("progress", "")) == want_progress and not card.has("prior") and not card.has("prior_head"),
			"[① %s] 끝난 폐점의 카드가 꼴이 아니다 %s" % [end, str(card)])
		var after := _make_day(schedule, day.day_number + 1, day.reputation, Array(day.flags))
		_to_closing(after)
		var after_card := StoryText.closing_card(after.flags, schedule.chapters, after.day_number, after.reputation, after.closing_summary())
		_expect(errs, str(after_card.get("head", "")) == StoryText.CARD_HEAD_FMT % ["2장", second.title] and str(after_card.get("mood", "")) == second.mood_text \
			and not after_card.has("body") and not after_card.has("prior") and str(after_card.get("progress", "")).begins_with("다음 장까지"),
			"[① %s] 다음 날 폐점의 카드가 꼴이 아니다 %s" % [end, str(after_card)])
		_expect(errs, StoryText.title_name(after.flags, schedule.chapters) == StoryText.TITLE_FMT % ["2장", second.title], "[① %s] 다음 날 처음 화면에 2장 이름이 없다" % end)

	# ② 10일차 폐점(2장 첫날 9 · 2장 뒤 해낸 2 · 평판 30): 3장의 문이 열린다. 궂은일 표시가 있으면 bent, 없으면 base. 카드는 3장의 머리와 열림 글
	var after_two: Array = _flags_with([SEEN, StoryLine.done_flag(CHAPTER_ID, 5, "kept", CH1_DONE_AT), StoryLine.done_flag("hearing", 9, "kept", 14)], 16)
	var morning := {}
	for row: Array in [["base", []], ["bent", [OATH_FLAG]]]:
		var day10 := _make_day(schedule, 10, 30, after_two + Array(row[1]))
		_to_closing(day10)
		var want_flag := StoryLine.open_flag(LEDGER_ID, 11, String(row[0]))
		_expect(errs, day10.flags.has(want_flag), "[②] %s: 10일차 폐점에 %s가 없다 %s" % [row[0], want_flag, str(day10.flags)])
		var open_card := StoryText.closing_card(day10.flags, schedule.chapters, day10.day_number, day10.reputation, day10.closing_summary())
		_expect(errs, str(open_card.get("head", "")) == StoryText.CARD_HEAD_FMT % ["3장", third.title] and str(open_card.get("body", "")) == third.open_text, "[②] %s: 열린 폐점의 카드가 3장의 머리 · 열림 글이 아니다 %s" % [row[0], str(open_card)])
		morning[String(row[0])] = Array(day10.flags)

	# ③ 11일차: 줄의 머리가 열쇠 · 꼬리표 · 사연 = dialogue + 그 갈래 문단(두 갈래 각각)
	for branch: String in morning:
		var day11 := _make_day(schedule, 11, 30, morning[branch])
		var info := day11.current_chapter_info()
		_expect(errs, day11.data.commissions[0].resource_path == key_path and day11.current_commission().resource_path == key_path, "[③] %s: 11일차 줄의 머리가 열쇠 의뢰가 아니다" % branch)
		_expect(errs, not info.is_empty() and bool(info["is_key"]) and int(info["index"]) == 2 and StoryText.chapter_tag(2) == " · 이야기 3장", "[③] %s: 열쇠 손님의 장 정보 · 꼬리표" % branch)
		_expect(errs, day11.current_dialogue() == key.commission.dialogue + "\n" + _branch_paragraph(third, branch), "[③] %s: 사연이 dialogue + %s 문단이 아니다" % [branch, branch])

	# ④ 열쇠를 11일차에 정산해 장이 끝나도 13일차에 곁 이야기가 둘째 자리에 선다
	var settled := _make_day(schedule, 11, 30, morning["base"])
	_to_closing(settled, _spar_record(true))
	_expect(errs, str(StoryLine.state(settled.flags, &"ledger")["state"]) == StoryLine.DONE, "[④] 11일차 정산 뒤 3장이 끝나지 않았다")
	var day12 := _make_day(schedule, 12, settled.reputation, Array(settled.flags))
	_to_closing(day12)
	var day13 := _make_day(schedule, 13, day12.reputation, Array(day12.flags))
	_expect(errs, day13.data.commissions.size() >= 2 and day13.data.commissions[1].resource_path == side_path, "[④] 13일차 줄의 둘째 자리가 곁 이야기가 아니다")

	# ⑤ 날을 건너뛰지 않고 걷는다: 해냄 · 못 해냄 · 끝내 돌려보냄이 각각 kept · failed · declined로 끝나고 그 폐점 카드의 body가 끝 글이다
	for end in ["kept", "failed"]:
		var settle_day := _make_day(schedule, 11, 30, morning["base"])
		_to_closing(settle_day, _spar_record(end == "kept"))
		_check_end(errs, settle_day, 11, end, str(three_end[end]), 2)
	var walked_flags: Array = morning["base"]
	var walked: DayState = null
	var key_days: Array[int] = []
	var side_on_13 := false
	for n in range(11, 27):
		walked = _make_day(schedule, n, 30, walked_flags)
		if walked.data.commissions.any(func(c: Commission) -> bool: return c.resource_path == key_path):
			key_days.append(n)
		if n == 13 and walked.data.commissions.any(func(c: Commission) -> bool: return c.resource_path == side_path):
			side_on_13 = true
		_to_closing(walked, null, true)
		walked_flags = Array(walked.flags)
		if key_days.size() >= 3:
			break
		_expect(errs, str(StoryLine.state(walked.flags, &"ledger")["state"]) == StoryLine.OPEN, "[⑤] %d일차 · 돌려보냄 %d번 뒤에 장이 닫혔다" % [n, key_days.size()])
	print("T258 keydays,%s" % str(key_days))
	_expect(errs, key_days.size() == 3 and key_days[0] == 11, "[⑤] 열쇠가 11일차와 그 뒤 두 번 더 오지 않았다 %s" % str(key_days))
	_expect(errs, side_on_13, "[⑤] 13일차에 곁 이야기가 서지 않았다")
	if key_days.size() == 3:
		_expect(errs, key_days[1] >= 13 and key_days[2] >= key_days[1] + 2, "[⑤] 다시 온 날이 뜸(2일)보다 이르다 %s" % str(key_days))
		_check_end(errs, walked, key_days[2], "declined", third.end_text_declined, 2)

	# ⑥ 3장이 끝난 다음 날(4장이 있는 실제 일정): 카드가 서고(3장의 머리 · 형편 · 4장까지의 진행, body 없음) 처음 화면에 3장 이름이 남는다. 마지막 장 뒤의 조용함은 T260 ⑥
	var fourth := schedule.chapters[3] as StoryChapter
	var quiet_card := StoryText.closing_card(day12.flags, schedule.chapters, day12.day_number, day12.reputation, day12.closing_summary())
	_expect(errs, str(quiet_card.get("head", "")) == StoryText.CARD_HEAD_FMT % ["3장", third.title] and str(quiet_card.get("mood", "")) == third.mood_text \
		and not quiet_card.has("body") and not quiet_card.has("prior") and str(quiet_card.get("progress", "")) == StoryText.PROGRESS_FMT % [day12.reputation, fourth.min_reputation, 0, fourth.min_done],
		"[⑥] 3장이 끝난 다음 날 폐점의 카드가 3장의 머리 · 형편 · 4장까지의 진행이 아니다 %s" % str(quiet_card))
	_expect(errs, StoryText.title_name(day12.flags, schedule.chapters) == StoryText.TITLE_FMT % ["3장", third.title], "[⑥] 3장이 끝난 다음 날 처음 화면에 3장 이름이 없다")

	# ⑦ 9일차 폐점(2장 첫날 9 → 3장은 빠르면 11일차): 평판 · 해낸 일이 차도 열리지 않고 진행 줄이 날만 막는다
	var day9 := _make_day(schedule, 9, 30, after_two)
	_to_closing(day9)
	var early := false
	for flag in day9.flags:
		if flag.begins_with(StoryLine.OPEN_PREFIX + LEDGER_ID + "."):
			early = true
	_expect(errs, not early, "[⑦] 9일차 폐점에 3장이 열렸다 %s" % str(day9.flags))
	var progress := StoryLine.progress(day9.flags, schedule.chapters, 9, day9.reputation)
	_expect(errs, not progress.is_empty() and bool(progress["all_but_day"]) and int(progress["day_need"]) == 11, "[⑦] 9일차 폐점의 진행이 all_but_day · 11일차가 아니다 %s" % str(progress))
	var early_card := StoryText.closing_card(day9.flags, schedule.chapters, 9, day9.reputation, day9.closing_summary())
	_expect(errs, str(early_card.get("progress", "")) == StoryText.PROGRESS_DAY_FMT % 11, "[⑦] 9일차 폐점 카드의 진행 줄이 날만 막는 꼴이 아니다 %s" % str(early_card))

	# ⑧ 궂은일 둘: 해냄이면 flags에 story.oath_bent, 부분 · 못 해냄 · 돌려보냄이면 없다(R09e2 5167 — R09c 5126을 되돌림)
	for path in NOBLE_PATHS:
		var noble := load(path) as Commission
		if noble == null:
			errs.append("[⑧] %s를 읽지 못했다" % path)
			continue
		var tag: String = str(path).get_file()
		for kind in ["full", "partial", "failed"]:
			var flags := _settle_flags(noble, _noble_record(noble, kind))
			_expect(errs, flags.has(OATH_FLAG) == (kind == "full"), "[⑧ %s] %s: flags에 %s가 %s %s" % [tag, kind, OATH_FLAG, "없다" if kind == "full" else "있다", str(flags)])
		_expect(errs, not _settle_flags(noble, null).has(OATH_FLAG), "[⑧ %s] 돌려보냈는데 %s가 있다" % [tag, OATH_FLAG])
	return "OK" if errs.is_empty() else " / ".join(errs)


# ================================================================ T534 (궂은일 반쯤의 맹세 — 계획 R09c)

## 장이 도는 from_day의 하루에서 줄을 돌려보내며 noble이 설 때까지 가 kind 기록으로 정산한다. 못 만나면 found가 거짓이고 ids에 본 줄을 싣는다.
func _noble_story_day(noble: Commission, tale: TaleData, kind: String) -> Dictionary:
	var day := _make_day(_base_schedule, tale.from_day, 30, [])
	var out := {"found": false, "ids": [], "before": 0, "after": 0, "flags": PackedStringArray(), "success": true, "grim_item": false}
	var guard := 0
	while day.phase == DayState.Phase.COUNTER and guard < 40:
		guard += 1
		var current := day.current_commission()
		if current != null and current.resource_path == noble.resource_path:
			out["before"] = StoryLine.tally(day.flags)
			if day.accept():
				day.finish_duel(_noble_record(noble, kind))
				out["found"] = true
			break
		if current != null:
			out["ids"].append(current.resource_path.get_file())
		day.decline()
	if bool(out["found"]):
		var result := day.last_result()
		out["after"] = StoryLine.tally(day.flags)
		out["flags"] = day.flags
		out["success"] = bool(result["success"])
		for item: Array in result.get("reputation_items", []):
			if item[0] == ReputationRules.ITEM_GRIM_PART:
				out["grim_item"] = true
	return out


func t534_grim_oath() -> String:
	var errs: Array[String] = []
	if _real_chapter() == null or _base_schedule.chapters.size() < 3:
		return "실제 일정에 장 셋이 없다"
	var third := _base_schedule.chapters[2] as StoryChapter
	# ① 70점(부분)이면 플래그 없음 · 해낸 일 수 그대로 · success 거짓 · 평판 항목 "궂은일에 손을 댔다". 해냄은 플래그 · +1, 못 해냄은 둘 다 그대로
	for path in NOBLE_PATHS:
		var noble := load(path) as Commission
		var tale := load(TALE_DIR + String(path).get_file()) as TaleData
		if noble == null or tale == null:
			errs.append("[①] %s의 의뢰 · 이야기를 읽지 못했다" % path)
			continue
		var tag: String = str(path).get_file()
		var partial := _noble_story_day(noble, tale, "partial")
		if not bool(partial["found"]):
			print("INFO T534 %s: %d일차 줄에 안 섬 %s" % [tag, tale.from_day, str(partial["ids"])])
			errs.append("[① %s] %d일차 줄에 서지 않았다" % [tag, tale.from_day])
			continue
		var partial_flags := PackedStringArray(partial["flags"])
		_expect(errs, not partial_flags.has(OATH_FLAG), "[① %s] 부분: %s가 있다 %s" % [tag, OATH_FLAG, str(partial_flags)])
		_expect(errs, int(partial["after"]) == int(partial["before"]), "[① %s] 부분: 해낸 일 수가 %d → %d로 움직였다" % [tag, int(partial["before"]), int(partial["after"])])
		_expect(errs, not bool(partial["success"]), "[① %s] 부분: result.success가 참이다" % tag)
		_expect(errs, bool(partial["grim_item"]), "[① %s] 부분: 평판 항목에 궂은일에 손을 댔다가 없다" % tag)
		var full := _noble_story_day(noble, tale, "full")
		var full_flags := PackedStringArray()
		if bool(full["found"]):
			full_flags = PackedStringArray(full["flags"])
			_expect(errs, full_flags.has(OATH_FLAG) and int(full["after"]) == int(full["before"]) + 1, "[① %s] 해냄: 플래그 · 해낸 일 수 +1이 아니다" % tag)
		else:
			errs.append("[① %s] 해냄 판에서 줄에 서지 않았다" % tag)
		var failed := _noble_story_day(noble, tale, "failed")
		if bool(failed["found"]):
			_expect(errs, not PackedStringArray(failed["flags"]).has(OATH_FLAG) and int(failed["after"]) == int(failed["before"]), "[① %s] 못 해냄: 플래그가 있거나 해낸 일 수가 움직였다" % tag)
		else:
			errs.append("[① %s] 못 해냄 판에서 줄에 서지 않았다" % tag)
		# ⑥ 맹세와 해낸 일 수는 한 문턱이라 갈라질 수 없다
		for row: Array in [[partial_flags, partial], [full_flags, full], [PackedStringArray(failed["flags"]), failed]]:
			var row_out: Dictionary = row[1]
			if bool(row_out["found"]):
				_expect(errs, PackedStringArray(row[0]).has(OATH_FLAG) == (int(row_out["after"]) == int(row_out["before"]) + 1), "[⑥ %s] 맹세와 해낸 일 수가 갈라졌다" % tag)
		# ② 해냄의 flags로 3장이 bent, 70점의 flags로는 base
		_expect(errs, StoryLine.pick_branch(third, full_flags) == "bent", "[② %s] 해냄의 flags로 3장 갈래가 bent가 아니다" % tag)
		_expect(errs, StoryLine.pick_branch(third, partial_flags) == "base", "[② %s] 70점의 flags로 3장 갈래가 base가 아니다" % tag)
	# ③ dun_master(해냄 −2, success_flags 없음): 1~70점이어도 dunned_master만 있고 oath_bent는 없다
	var dun := load("res://data/commissions/variants/dun_master.tres") as Commission
	var dun_cond := dun.conditions[0] as TargetPartCondition
	var stray: int = DuelTypes.Part.HEAD if dun_cond.target_part != DuelTypes.Part.HEAD else DuelTypes.Part.TORSO
	var dun_record := DuelRecord.new()
	for i in int(ceil(30.0 / float(dun_cond.hit_penalty))):
		dun_record.add(_attack_event(DuelTypes.AttackResult.HIT, stray, 1.0 + 0.1 * i))
	dun_record.add(_attack_event(DuelTypes.AttackResult.HIT, dun_cond.target_part, 5.0))
	dun_record.ended = true
	dun_record.end_reason = DuelTypes.EndReason.CONDITION
	dun_record.elapsed = 60.0
	var dun_flags := _settle_flags(dun, dun_record)
	_expect(errs, dun_flags.has("dunned_master") and not dun_flags.has(OATH_FLAG), "[③] dun_master 70점: dunned_master가 없거나 oath_bent가 있다 %s" % str(dun_flags))
	# ④ 문턱 함수: 해냄 값이 음수인 셋만 0, 나머지는 모두 팁 문턱(70)
	var grim: Array[String] = []
	var kept_checked := 0
	for commission in CommissionLibrary.load_tree("res://data/commissions"):
		var floor_value := ReputationRules.success_floor(commission.reputation_effect, 70)
		var negative := int(commission.reputation_effect.get("success", 0)) < 0
		if negative:
			grim.append(commission.resource_path.get_file())
		_expect(errs, floor_value == (0 if negative else 70), "[④] %s의 문턱 %d" % [commission.resource_path.get_file(), floor_value])
		# ⑤ 해냄 값 ≥ 0이고 success_flags가 있는 의뢰는 0점 판에서 그 플래그가 서지 않는다(70 문턱이 그대로라는 회귀 막이)
		if not negative and not commission.success_flags.is_empty() and commission.resource_path.get_file() == "sister_sword.tres":
			kept_checked += 1
			var zero_flags := _settle_flags(commission, _spar_record(false))
			for flag in commission.success_flags:
				_expect(errs, not zero_flags.has(flag), "[⑤] %s: 0점 판에 %s가 섰다" % [commission.resource_path.get_file(), flag])
	grim.sort()
	print("INFO T534 해냄이 음수인 의뢰: %s" % ", ".join(grim))
	_expect(errs, grim == ["dun_master.tres", "noble_baker.tres", "noble_ledger.tres"], "[④] 해냄이 음수인 의뢰가 셋이 아니다 %s" % str(grim))
	_expect(errs, kept_checked == 1, "[⑤] sister_sword.tres를 못 골랐다")
	return "OK" if errs.is_empty() else " / ".join(errs)
