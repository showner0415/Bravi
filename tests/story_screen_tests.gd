extends RefCounted
## T240~: 이야기의 화면(계획 065a). T240은 StoryText의 순수 함수, T241은 시험용 글을 얹은 일정의 DayState 읽기(화면 0줄), T242는 씬을 붙여 본 노드.
## 글은 tests/story_fixture.gd의 with_texts가 채운 자리표시 글이다. 기대 글이 비어 있으면 빈 글끼리 견주어 늘 통과하므로 먼저 비지 않음을 단언한다.

const Text := preload("res://scripts/story/story_text.gd")
const Fixture := preload("res://tests/story_fixture.gd")
const Line := preload("res://scripts/story/story_line.gd")
const Session := preload("res://scripts/game_session.gd")
const Old14 := preload("res://tests/old14.gd")
const Closing := preload("res://scripts/economy/closing.gd")
const Tables := preload("res://tests/story_tables.gd")

## 장 문턱 표(story_tests의 TEST_THRESHOLDS와 같은 값 — 서로 읽지 않는다).
const SCREEN_THRESHOLDS := {
	"ch1": {"min_reputation": 24, "min_done": 3, "min_day": 5, "gap_days": 0},
	"ch2": {"min_reputation": 26, "min_done": 5, "min_day": 9, "gap_days": 2},
	"ch3": {"min_reputation": 28, "min_done": 5, "min_day": 6, "gap_days": 2},
	"ch4": {"min_reputation": 30, "min_done": 5, "min_day": 13, "gap_days": 2},
	"ch5": {"min_reputation": 32, "min_done": 6, "min_day": 13, "gap_days": 2},
}
## 2장의 문턱을 비운 표: 1장이 끝난 그 폐점에 2장이 함께 열린다.
const EASY_THRESHOLDS := {
	"ch1": {"min_reputation": 24, "min_done": 3, "min_day": 5, "gap_days": 0},
	"ch2": {"min_reputation": 0, "min_done": 0, "min_day": 0, "gap_days": 0},
	"ch3": {"min_reputation": 28, "min_done": 5, "min_day": 6, "gap_days": 2},
	"ch4": {"min_reputation": 30, "min_done": 5, "min_day": 13, "gap_days": 2},
	"ch5": {"min_reputation": 32, "min_done": 6, "min_day": 13, "gap_days": 2},
}

var _tree: SceneTree
## 실제 일정을 쥐고 있는다 — 자원 캐시는 약한 참조라 놓으면 다음 load가 새로 읽는다.
var _base_schedule: DaySchedule


class ZeroScore extends CommissionCondition:
	func evaluate(_record: DuelRecord) -> int:
		return 0


func list(tree: SceneTree) -> Array:
	_tree = tree
	return [
		{"id": "T240", "name": "StoryText 순수 함수: 사연 끼우기 · 꼬리표 · 지금 장 · 처음 화면의 이름 · 폐점 카드의 칸 여섯(끝 + 열림 · 기다림 셋 · 진행 둘)", "fn": t240_story_text},
		{"id": "T241", "name": "하루의 읽기(DayState): 글 판 · 이어 하는 글 · 갈래 문단 · 꼬리표의 첫날 · 하루의 기록 둘 — 장이 꺼지면 그대로", "fn": t241_day_reads},
		{"id": "T242", "name": "화면의 노드: 카운터의 글 판 · 꼬리표 · 끼운 사연, 폐점의 이야기 카드와 옮긴 장부 판, 처음 화면의 장 이름 — 장이 꺼지면 그대로", "fn": t242_screen_nodes},
		{"id": "T243", "name": "글의 한도(StoryText.text_problems): 실제 일정 · 시험용 장이 통과, 칸마다 한 글자 넘기면 잡힘, 문단 · 281자 사연 · 갈래와 두 문단, 끼운 사연의 줄 수", "fn": t243_text_limits},
		{"id": "T411", "name": "도시 소식 데이터(실제 일정): news_problems가 빔 · 파일과 목록이 같은 집합(고아 0) · 기본 다시 청함 날수가 규칙 자원과 같음", "fn": t411_news_data},
		{"id": "T412", "name": "도시 소식의 표시(시험용 장): 첫날 + wait 그날만 · 장 none · 열림 끝 다시 청함의 날 없음 · needs_end 다섯 · requires excluded · 같은 날 처음 · 마지막 장 뒤 없음 · 빈 목록 같음 · 폐점 씬의 칸 · 데이터 어김 일곱", "fn": t412_news_rules},
		{"id": "T441", "name": "증인 줄 데이터(실제 일정, 088): cameo_problems가 빔 · 줄마다 이름 든 인물 · 2장 4줄 이상 · 5장 4줄 이상(declined 없음) · 1 · 3 · 4장 0줄", "fn": t523_cameo_data},
		{"id": "T442", "name": "증인 줄의 표시(시험용 장, 088): 빈 cameos는 카드 같음 · 표시 있으면 끝 글 뒤에 줄 · ends 가름 · 처음 둘 · 앞 장 칸에만 · 끝난 날 아니면 없음 · 데이터 어김 여덟 · null 장", "fn": t524_cameo_rules},
		{"id": "T449", "name": "막간의 틀(072 2689~2694): 막의 마지막 장 · 판 글 · 본 표시 · 칼집 · 카드 · 이름 — 칸 없으면 그대로", "fn": t449_interlude_frame},
		{"id": "T450", "name": "실제 5장의 막간(072 2694~2696): 칸 · 한도 · 줄 다섯의 가름 · 숫자 · '1막' 없음", "fn": t450_interlude_data},
	]


func cleanup() -> void:
	_tree = null
	_base_schedule = null


func _expect(errs: Array[String], cond: bool, msg: String) -> void:
	if not cond:
		errs.append(msg)


func _flags(items: Variant) -> PackedStringArray:
	return PackedStringArray(items)


func _base() -> DaySchedule:
	if _base_schedule == null:
		_base_schedule = Old14.schedule()
	return _base_schedule


## 시험용 글을 얹은 일정(지은 새 자원만 고친다).
func _texted(thresholds: Dictionary) -> DaySchedule:
	return Fixture.with_texts(Fixture.schedule(_base(), thresholds))


func _tale_in(tales: Array, id: String) -> TaleData:
	for entry in tales:
		var tale := entry as TaleData
		if tale != null and String(tale.id) == id:
			return tale
	return null


func _new_day(schedule: DaySchedule) -> DayState:
	return DayState.new(load(Session.ECONOMY_PATH) as EconomyRules, load(Session.DAY_PATH) as DayData,
		load(Session.CATALOG_PATH) as UpgradeCatalog, schedule, load(Session.REPUTATION_PATH) as ReputationRules)


func _morning(day_number: int, reputation: int, flags: PackedStringArray) -> Dictionary:
	return {"version": DayState.SAVE_VERSION, "day": day_number, "money": 0, "owned": [], "reputation": reputation, "dice_seed": 7, "flags": Array(flags)}


func _day_at(schedule: DaySchedule, day_number: int, reputation: int, flags: PackedStringArray) -> DayState:
	var day := _new_day(schedule)
	day.restore(_morning(day_number, reputation, flags))
	return day


func _json_morning(day: DayState) -> Dictionary:
	var parsed: Variant = JSON.parse_string(JSON.stringify(day.saved_state()))
	return parsed as Dictionary if parsed is Dictionary else {}


func _calm() -> DuelRecord:
	var rec := DuelRecord.new()
	rec.ended = true
	rec.end_reason = DuelTypes.EndReason.TIME_UP
	rec.elapsed = 40.0
	return rec


## 하루를 치른다: 장의 이야기는 맡고(accept) 또는 돌려보내고(decline), 그 밖의 손님은 모두 돌려보낸다.
func _play(day: DayState, mode := "accept") -> void:
	var guard := 0
	while day.phase != DayState.Phase.CLOSING and guard < 40:
		guard += 1
		if day.phase == DayState.Phase.COUNTER:
			var tale := TaleLine.find(day.schedule.tales, day.data.commissions[day.index])
			var in_story := tale != null and tale.chapter != &""
			if in_story and mode != "decline":
				day.accept()
				day.finish_duel(_calm())
			else:
				day.decline()
		elif day.phase == DayState.Phase.SETTLEMENT:
			day.proceed()
		else:
			break


func _decline_all(day: DayState) -> void:
	var guard := 0
	while day.phase == DayState.Phase.COUNTER and guard < 40:
		guard += 1
		day.decline()


## 오늘 줄에서 이름이 같은 손님 자리로 index를 옮긴다. 없으면 false.
func _go_to(day: DayState, client: String) -> bool:
	for i in day.data.commissions.size():
		if day.data.commissions[i].client_name == client:
			day.index = i
			return true
	return false


func _lose(schedule: DaySchedule, tale_id: String) -> void:
	var tale := _tale_in(schedule.tales, tale_id)
	var conditions: Array[CommissionCondition] = [ZeroScore.new()]
	tale.commission.conditions = conditions


func _mini(thresholds: Dictionary) -> DaySchedule:
	var typed: Array[Commission] = []
	for client in ["R1", "R2", "R3"]:
		var plain := Commission.new()
		plain.client_name = client
		typed.append(plain)
	var data := DayData.new()
	data.commissions = typed
	var built := DaySchedule.new()
	built.days.append(data)
	var chapter_list := Fixture.chapters(thresholds)
	built.chapters.append_array(chapter_list)
	built.tales.append_array(Fixture.tales(chapter_list))
	return built


func _label(chapter: StoryChapter, number: int) -> String:
	return Text.CARD_HEAD_FMT % ["%d장" % number, chapter.title]


func _done(id: String, first: int, end: String, at: int) -> String:
	return Line.done_flag(id, first, end, at)


# ================================================================ T240

func t240_story_text() -> String:
	var errs: Array[String] = []
	var sched := _texted(SCREEN_THRESHOLDS)
	var chs: Array = sched.chapters
	var c1 := chs[0] as StoryChapter
	var c2 := chs[1] as StoryChapter
	var c5 := chs[4] as StoryChapter

	# 시험용 글이 한도 안이고 비어 있지 않다(빈 글끼리 견주지 않게)
	var problems := Text.text_problems(chs, sched.tales)
	_expect(errs, problems.is_empty(), "[글] 시험용 글이 한도 밖이다 %s" % str(problems))
	_expect(errs, c1.mood_text != "" and c1.open_text != "" and c1.end_text_kept != "" and c1.end_text_failed != "" and c1.end_text_declined != "" and c5.retry_text != "",
		"[글] 시험용 사건 글이 비었다")
	_expect(errs, c1.end_text_kept != c1.end_text_failed and c1.end_text_failed != c1.end_text_declined, "[글] 끝 글 셋이 서로 다르지 않다")

	# 빈 장 목록이면 모두 빈 글 · 빈 사전
	_expect(errs, Text.closing_card(_flags([]), [], 5, 20, {"story_opened": "ch1"}).is_empty(), "[빈 목록] 카드가 비어야 한다")
	_expect(errs, Text.title_name(_flags([]), []) == "" and Text.current_index(_flags([]), []) == -1, "[빈 목록] 이름 · 지금 장")
	_expect(errs, Text.text_problems([], []).is_empty(), "[빈 목록] 한도 검사는 통과다")

	# 끼우기와 꼬리표
	_expect(errs, Text.compose_dialogue("가", "") == "가", "[끼우기] 빈 문단이면 그대로")
	var composed := Text.compose_dialogue("가", "나")
	_expect(errs, composed == "가" + Text.PARAGRAPH_GAP + "나" and composed.split("\n").size() == 2, "[끼우기] 문단 둘 %s" % composed)
	_expect(errs, Text.chapter_tag(0) == " · 이야기 1장" and Text.chapter_tag(4) == " · 이야기 5장", "[꼬리표] N은 자리 + 1")

	# 지금 장
	var open1 := Line.open_flag("ch1", 6, "base")
	var done1 := _done("ch1", 6, "kept", 3)
	_expect(errs, Text.current_index(_flags([]), chs) == -1, "[지금 장] 장 전은 -1")
	_expect(errs, Text.current_index(_flags([open1]), chs) == 0, "[지금 장] 열림")
	_expect(errs, Text.current_index(_flags([done1]), chs) == 0, "[지금 장] 끝남")
	_expect(errs, Text.current_index(_flags([done1, Line.open_flag("ch2", 9, "base")]), chs) == 1, "[지금 장] 다음 장이 열림")

	# 처음 화면의 이름
	_expect(errs, Text.title_name(_flags([]), chs) == "", "[이름] 장 전은 빈 글")
	_expect(errs, Text.title_name(_flags([open1]), chs) == " · 이야기 1장 「%s」" % c1.title, "[이름] 지금 장 %s" % Text.title_name(_flags([open1]), chs))
	var all_done := _flags([_done("ch1", 6, "kept", 3), _done("ch2", 9, "kept", 8), _done("ch3", 11, "kept", 13), _done("ch4", 13, "kept", 18), _done("ch5", 15, "kept", 24)])
	_expect(errs, Line.finished(all_done, chs) and Text.title_name(all_done, chs) == "", "[이름] 다 끝나면 빈 글")

	# 카드 ① 열림
	var card := Text.closing_card(_flags([open1]), chs, 5, 24, {"story_opened": "ch1"})
	_expect(errs, card.get("head", "") == _label(c1, 1) and card.get("mood", "") == c1.mood_text and card.get("body", "") == c1.open_text,
		"[① 열림] 머리 · 형편 · 열림 글 %s" % str(card))
	_expect(errs, not card.has("prior") and not card.has("prior_head") and not card.has("progress"), "[① 열림] 앞 장 칸 · 진행 줄이 없다 %s" % str(card.keys()))

	# 카드 ② 끝 셋 + 진행(2장은 평판 · 해낸 일이 모자람)
	var ended_flags := Line.with_tally(_flags([done1]), 3)
	for pair in [["kept", c1.end_text_kept], ["failed", c1.end_text_failed], ["declined", c1.end_text_declined]]:
		var ended_card := Text.closing_card(ended_flags, chs, 6, 10, {"story_ended": {"chapter": "ch1", "end": pair[0]}})
		_expect(errs, ended_card.get("body", "") == pair[1] and not ended_card.has("prior"), "[② 끝] %s의 글 %s" % [pair[0], str(ended_card)])
	var ended_card2 := Text.closing_card(ended_flags, chs, 6, 10, {"story_ended": {"chapter": "ch1", "end": "kept"}})
	_expect(errs, ended_card2.get("progress", "") == "다음 장까지 — 평판 10/26 · 해낸 일 0/5", "[② 끝] 진행 줄 %s" % str(ended_card2.get("progress", "")))

	# 카드 ③ 다시 청함(%d)
	var retry_flags := _flags([_done("ch1", 5, "kept", 3), _done("ch2", 7, "kept", 5), _done("ch3", 9, "kept", 7), _done("ch4", 11, "kept", 9), Line.open_flag("ch5", 24, "base", 1)])
	var retry_card := Text.closing_card(retry_flags, chs, 21, 32, {"story_retry_day": 24})
	_expect(errs, retry_card.get("body", "") == c5.retry_text.replace("%d", "24") and str(retry_card.get("body", "")).contains("24일차"), "[③ 다시 청함] %%d를 날로 채운다 %s" % str(retry_card.get("body", "")))
	_expect(errs, not retry_card.has("progress"), "[③ 다시 청함] 열린 장이라 진행 줄이 없다")

	# 한 폐점에 장 1이 끝나고 장 2가 열림(기술 T2)
	var both_flags := _flags([done1, Line.open_flag("ch2", 8, "base")])
	var both := Text.closing_card(both_flags, chs, 7, 26, {"story_opened": "ch2", "story_ended": {"chapter": "ch1", "end": "kept"}})
	_expect(errs, both.get("prior_head", "") == "1장 「%s」" % c1.title and both.get("prior", "") == c1.end_text_kept, "[끝 + 열림] 앞 장 칸 %s" % str(both))
	_expect(errs, both.get("head", "") == _label(c2, 2) and both.get("mood", "") == c2.mood_text and both.get("body", "") == c2.open_text,
		"[끝 + 열림] 다음 장의 머리 · 형편 · 열림 글 %s" % str(both))
	_expect(errs, not both.has("progress"), "[끝 + 열림] 진행 줄이 비었다")

	# ④ 기다리는 날의 틀의 말 셋
	var wait_a := Text.closing_card(_flags([_done("ch1", 5, "kept", 3), _done("ch2", 7, "kept", 5), _done("ch3", 9, "kept", 7), _done("ch4", 11, "kept", 9), Line.open_flag("ch5", 30, "base", 1)]), chs, 26, 32, {})
	_expect(errs, wait_a.get("body", "") == "30일차에 5장의 손님이 온다", "[④] 다시 청한 뒤의 첫날 앞 %s" % str(wait_a.get("body", "")))
	var wait_b := Text.closing_card(_flags([done1, Line.open_flag("ch2", 9, "base"), "tale_later.key2.12"]), chs, 10, 26, {})
	_expect(errs, wait_b.get("body", "") == "2장의 손님이 12일차에 다시 온다", "[④] 거절 뒤 다시 올 날 %s" % str(wait_b.get("body", "")))
	var wait_c := Text.closing_card(_flags([done1, Line.open_flag("ch2", 9, "base")]), chs, 10, 26, {})
	_expect(errs, wait_c.get("body", "") == "2장 — 그 손님을 기다린다", "[④] 그 밖 %s" % str(wait_c.get("body", "")))

	# 진행의 두 꼴 · 1장 전 · 다 끝난 뒤 · 형편이 빈 장
	var day_flags := Line.with_tally(_flags([done1]), 8)
	var day_card := Text.closing_card(day_flags, chs, 5, 26, {})
	_expect(errs, day_card.get("progress", "") == "평판 · 해낸 일은 찼다 — 다음 장은 빠르면 9일차부터", "[진행] 날만 막은 꼴 %s" % str(day_card.get("progress", "")))
	var before := Text.closing_card(Line.with_tally(_flags([]), 0), chs, 1, 20, {})
	_expect(errs, before.get("head", "") == "이야기" and not before.has("mood") and not before.has("body") and before.get("progress", "") == "다음 장까지 — 평판 20/24 · 해낸 일 0/3",
		"[1장 전] 머리 · 숫자 %s" % str(before))
	_expect(errs, Text.closing_card(all_done, chs, 20, 40, {}).is_empty(), "[다 끝남] 오늘 끝난 장이 없으면 카드가 없다")
	var last := Text.closing_card(all_done, chs, 20, 40, {"story_ended": {"chapter": "ch5", "end": "kept"}})
	_expect(errs, last.get("body", "") == c5.end_text_kept and not last.has("progress") and not last.has("prior"), "[다 끝남] 그날은 끝 글만이다 %s" % str(last))
	var bare := Fixture.chapters(SCREEN_THRESHOLDS)
	var bare_card := Text.closing_card(_flags([open1]), bare, 5, 24, {"story_opened": "ch1"})
	_expect(errs, bare_card.keys() == ["head"], "[빈 칸] 형편 · 열림 글이 없으면 머리뿐이다 %s" % str(bare_card.keys()))
	return "OK" if errs.is_empty() else " / ".join(errs)


# ================================================================ T241

func t241_day_reads() -> String:
	var errs: Array[String] = []
	var sched := _texted(SCREEN_THRESHOLDS)
	var c1 := sched.chapters[0] as StoryChapter
	var c5 := sched.chapters[4] as StoryChapter

	# ⓐ 장이 꺼진 실제 일정: 글자까지 그대로
	var base := Fixture.without_story(_base())
	for n in range(1, 15):
		var off := _day_at(base, n, 20, _flags([]))
		_expect(errs, not off.story_on(), "[ⓐ] %d일차에 장이 켜져 있다" % n)
		_expect(errs, off.current_dialogue() == off.current_commission().dialogue, "[ⓐ] %d일차 첫 손님의 사연이 다르다" % n)
		_expect(errs, off.prologue_text() == "" and off.current_chapter_info().is_empty(), "[ⓐ] %d일차에 글 판이 선다" % n)
		var before_flags := off.flags.duplicate()
		_expect(errs, not off.mark_prologue_seen() and off.flags == before_flags, "[ⓐ] %d일차 mark가 flags를 바꿨다" % n)
		_decline_all(off)
		var summary := off.closing_summary()
		_expect(errs, not summary.has("story_ended") and not summary.has("story_retry_day") and not summary.has("story_opened"), "[ⓐ] %d일차 요약에 새 칸이 있다 %s" % [n, str(summary.keys())])

	# ⓑ 새 가게 1일차
	var want_prologue := c1.prologue_text
	_expect(errs, want_prologue != "" and c1.prologue_resume_text != "" and c1.prologue_sign != "", "[ⓑ] 기대 글이 비었다")
	var fresh := _new_day(sched)
	_expect(errs, fresh.story_on() and fresh.day_number == 1 and fresh.prologue_text() == want_prologue, "[ⓑ] 1일차 글 판의 글 %s" % fresh.prologue_text())
	var plain_names := PackedStringArray()
	for commission in _new_day(base).data.commissions:
		plain_names.append(commission.client_name)
	var story_names := PackedStringArray()
	for commission in fresh.data.commissions:
		story_names.append(commission.client_name)
	_expect(errs, plain_names == story_names, "[ⓑ] 1일차 손님 줄이 장이 꺼진 하루와 다르다 %s / %s" % [str(story_names), str(plain_names)])
	var skipped := _new_day(sched)
	skipped.decline()
	_expect(errs, skipped.prologue_text() == "", "[ⓑ] 둘째 손님 앞에서는 빈 글")
	_expect(errs, fresh.mark_prologue_seen() and fresh.flags.has(Line.PROLOGUE_FLAG) and fresh.prologue_text() == "", "[ⓑ] 본 뒤 빈 글 · 표시")
	_expect(errs, not fresh.mark_prologue_seen() and fresh.flags.count(Line.PROLOGUE_FLAG) == 1, "[ⓑ] 표시는 한 번만 적힌다")

	# ⓒ 이어 하던 가게
	var resume_day := _day_at(sched, 9, 20, _flags([]))
	_expect(errs, resume_day.prologue_text() == c1.prologue_resume_text and resume_day.prologue_text() != want_prologue, "[ⓒ] 9일차는 이어 하는 글이다 %s" % resume_day.prologue_text())
	resume_day.mark_prologue_seen()
	var reloaded := _new_day(sched)
	_expect(errs, reloaded.restore(_json_morning(resume_day)) and reloaded.flags.has(Line.PROLOGUE_FLAG) and reloaded.prologue_text() == "", "[ⓒ] 저장 → JSON → 불러오기 뒤에도 표시가 남는다")
	var done_all := _flags([_done("ch1", 5, "kept", 3), _done("ch2", 7, "kept", 5), _done("ch3", 9, "kept", 7), _done("ch4", 11, "kept", 9), _done("ch5", 13, "kept", 12)])
	_expect(errs, _day_at(sched, 20, 30, done_all).prologue_text() == "", "[ⓒ] 마지막 장이 끝났으면 빈 글")

	# ⓓ 갈래 문단과 다시 청한 판
	var key1_dialogue := _tale_in(sched.tales, "key1").commission.dialogue
	var seen_paragraphs := {}
	for pair in [["br_hand", "hand"], ["br_coin", "coin"], ["", "base"]]:
		var items: Array = []
		if pair[0] != "":
			items.append(pair[0])
		var morning := _branch_morning(sched, items)
		_expect(errs, str(Line.state(morning.flags, &"ch1")["branch"]) == pair[1], "[ⓓ] %s 갈래가 굳지 않았다 %s" % [pair[1], str(Line.state(morning.flags, &"ch1"))])
		var branch_paragraph := ""
		for branch in c1.branches:
			if String(branch.id) == pair[1]:
				branch_paragraph = branch.paragraph
		_expect(errs, branch_paragraph != "", "[ⓓ] %s 갈래의 기대 문단이 비었다" % pair[1])
		_expect(errs, _go_to(morning, "의뢰인 1"), "[ⓓ] 열쇠 손님이 줄에 없다")
		var text := morning.current_dialogue()
		_expect(errs, text == key1_dialogue + Text.PARAGRAPH_GAP + branch_paragraph and text.split("\n").size() == 2, "[ⓓ] %s 갈래의 사연이 다르다" % pair[1])
		_expect(errs, not seen_paragraphs.has(text), "[ⓓ] 갈래마다 사연이 달라야 한다")
		seen_paragraphs[text] = true
		var info := morning.current_chapter_info()
		_expect(errs, int(info.get("index", -1)) == 0 and bool(info.get("is_key", false)) and not bool(info.get("retry_today", true)), "[ⓓ] 열쇠의 정보 %s" % str(info))
	var retry_sched := _texted(SCREEN_THRESHOLDS)
	_lose(retry_sched, "key5")
	var seeded := Line.with_tally(_flags([_done("ch1", 5, "kept", 3), _done("ch2", 7, "kept", 5), _done("ch3", 9, "kept", 7), _done("ch4", 11, "kept", 9), Line.open_flag("ch5", 21, "base")]), 10)
	var first_try := _day_at(retry_sched, 21, 32, seeded)
	_expect(errs, _go_to(first_try, "의뢰인 5") and first_try.current_dialogue() == _tale_in(retry_sched.tales, "key5").commission.dialogue, "[ⓓ] 5장 첫 판은 갈래 없는 사연 그대로")
	_play(first_try)
	_expect(errs, c5.retry_paragraphs.size() == 2 and c5.retry_paragraphs[0] != "" and c5.retry_paragraphs[0] != c5.retry_paragraphs[1], "[ⓓ] 기대 retry_paragraphs가 비었다")
	var second_try := _day_at(retry_sched, 24, 32, first_try.flags)
	_expect(errs, _go_to(second_try, "의뢰인 5"), "[ⓓ] 다시 청한 날 열쇠가 줄에 없다")
	_expect(errs, second_try.current_dialogue() == _tale_in(retry_sched.tales, "key5").commission.dialogue + Text.PARAGRAPH_GAP + c5.retry_paragraphs[0], "[ⓓ] 다시 청한 판은 retry_paragraphs[0] %s" % second_try.current_dialogue())
	var retry_info := second_try.current_chapter_info()
	_expect(errs, int(retry_info.get("index", -1)) == 4 and bool(retry_info.get("retry_today", false)), "[ⓓ] 다시 청한 첫날의 정보 %s" % str(retry_info))
	# 곁 이야기 · 장 밖 손님은 dialogue 그대로
	var mini := _mini(SCREEN_THRESHOLDS)
	var side_flags := _flags([_done("ch1", 5, "kept", 3), Line.open_flag("ch2", 9, "base"), "tale_later.key2.11"])
	var side_day := _day_at(mini, 11, 20, side_flags)
	_expect(errs, _go_to(side_day, "곁 손님 2"), "[ⓓ] 곁 이야기가 줄에 없다")
	_expect(errs, side_day.current_dialogue() == side_day.current_commission().dialogue and not bool(side_day.current_chapter_info().get("is_key", true)), "[ⓓ] 곁 이야기는 사연 그대로")
	_expect(errs, _go_to(side_day, "R1") and side_day.current_dialogue() == side_day.current_commission().dialogue and side_day.current_chapter_info().is_empty(), "[ⓓ] 장 밖 손님은 사연 그대로")

	# ⓔ 꼬리표
	_expect(errs, _go_to(side_day, "곁 손님 2") and side_day.tale_tag() == DayState.TaleTag.NONE, "[ⓔ] 곁 이야기의 첫날은 다시 온 손님이 아니다 %d" % side_day.tale_tag())
	var missed := TaleLine.on_close(_flags([_done("ch1", 5, "kept", 3), _done("ch2", 9, "declined", 8)]), mini.tales, [], 11)
	_expect(errs, missed.has("tale_missed.side2"), "[ⓔ] 첫날을 못 만나면 tale_missed가 선다")
	var next_day := _day_at(mini, 12, 20, missed)
	_expect(errs, _go_to(next_day, "곁 손님 2") and next_day.tale_tag() == DayState.TaleTag.RETURNED, "[ⓔ] 다음 날 다시 서면 RETURNED")
	var put_off := _day_at(mini, 12, 20, side_flags)
	_expect(errs, _go_to(put_off, "의뢰인 2") and put_off.tale_tag() == DayState.TaleTag.PUT_OFF, "[ⓔ] 열쇠의 거절 뒤는 PUT_OFF")

	# ⓕ 하루의 기록 둘과 요약
	var seeded1 := Line.with_tally(_flags([Line.open_flag("ch1", 21, "base")]), 3)
	var kept_sched := _texted(SCREEN_THRESHOLDS)
	var kept_day := _day_at(kept_sched, 21, 24, seeded1)
	_play(kept_day)
	var kept_sum := kept_day.closing_summary()
	_expect(errs, kept_sum.get("story_ended", {}) == {"chapter": "ch1", "end": "kept"} and int(kept_sum.get("story_retry_day", -1)) == 0 and str(kept_sum.get("story_opened", "?")) == "", "[ⓕ] 해냄 %s" % str(kept_sum))
	var lost_sched := _texted(SCREEN_THRESHOLDS)
	_lose(lost_sched, "key1")
	var lost_day := _day_at(lost_sched, 21, 24, seeded1)
	_play(lost_day)
	_expect(errs, lost_day.closing_summary().get("story_ended", {}) == {"chapter": "ch1", "end": "failed"}, "[ⓕ] 못 해냄 %s" % str(lost_day.closing_summary()))
	var easy := _texted(EASY_THRESHOLDS)
	var both_day := _day_at(easy, 21, 24, seeded1)
	_play(both_day)
	var both_sum := both_day.closing_summary()
	_expect(errs, both_sum.get("story_ended", {}) == {"chapter": "ch1", "end": "kept"} and str(both_sum.get("story_opened", "")) == "ch2", "[ⓕ] 한 폐점에 끝과 열림 %s" % str(both_sum))
	var tomorrow_card := Text.closing_card(both_day.flags, easy.chapters, 21, 24, both_sum)
	_expect(errs, tomorrow_card.has("prior") and tomorrow_card.has("body") and not tomorrow_card.has("progress"), "[ⓕ] 그 요약으로 지은 카드가 앞 장과 열림을 함께 보인다 %s" % str(tomorrow_card.keys()))
	var decline_sched := _texted(EASY_THRESHOLDS)
	var dec := _day_at(decline_sched, 20, 24, Line.with_tally(_flags(["tale_closed.first_blood_poor"]), 3))
	_play(dec)
	dec.next_day()
	_play(dec, "decline")
	_expect(errs, dec.closing_summary().get("story_ended", {}).is_empty(), "[ⓕ] 첫 돌려보냄은 장을 끝내지 않는다")
	for _step in 4:
		dec.next_day()
		_play(dec, "decline")
	_expect(errs, dec.closing_summary().get("story_ended", {}) == {"chapter": "ch1", "end": "declined"} and str(dec.closing_summary().get("story_opened", "")) == "ch2", "[ⓕ] 끝내 거절 %s" % str(dec.closing_summary()))
	var retry_sum := first_try.closing_summary()
	_expect(errs, int(retry_sum.get("story_retry_day", 0)) == 24 and retry_sum.get("story_ended", {"x": 1}).is_empty(), "[ⓕ] 5장에서 진 날 %s" % str(retry_sum))
	var quiet := _day_at(sched, 20, 24, Line.with_tally(_flags([]), 0))
	_play(quiet)
	var quiet_sum := quiet.closing_summary()
	_expect(errs, quiet_sum.has("story_ended") and quiet_sum.has("story_retry_day") and quiet_sum["story_ended"].is_empty() and int(quiet_sum["story_retry_day"]) == 0, "[ⓕ] 아무 일 없는 날은 빈 칸이다 %s" % str(quiet_sum))
	return "OK" if errs.is_empty() else " / ".join(errs)


## 1장이 문 열리는 폐점을 거쳐 다음 아침(21일차)을 연다. extra는 갈래를 가르는 플래그.
func _branch_morning(sched: DaySchedule, extra: Array) -> DayState:
	var seeded := Line.with_tally(_flags(extra), 3)
	var day := _day_at(sched, 20, 24, seeded)
	_play(day)
	var morning := _new_day(sched)
	morning.restore(_json_morning(day))
	return morning


# ================================================================ T242

func _spawn(path: String, key: String, day: DayState) -> Node:
	var screen: Node = (load(path) as PackedScene).instantiate()
	screen.set(key, day)
	_tree.root.add_child(screen)
	return screen


func _node(screen: Node, node_name: String) -> Control:
	return screen.find_child(node_name, true, false) as Control


func _text_of(screen: Node, node_name: String) -> String:
	var label := _node(screen, node_name) as Label
	return label.text if label != null else "(없음 %s)" % node_name


## 말풍선의 머리 글(PanelHead의 첫 글).
func _head_of(screen: Node) -> String:
	var head := _node(screen, "PanelHead")
	if head == null or head.get_child_count() == 0:
		return "(머리 없음)"
	return (head.get_child(0) as Label).text


func t242_screen_nodes() -> String:
	var errs: Array[String] = []
	var sched := _texted(SCREEN_THRESHOLDS)
	var c1 := sched.chapters[0] as StoryChapter

	# 카운터: 새 가게 1일차의 글 판
	_expect(errs, c1.prologue_text != "" and c1.prologue_sign != "" and c1.prologue_resume_text != "", "[카운터] 기대 글이 비었다")
	var fresh := _new_day(sched)
	var screen := _spawn(Session.COUNTER_PATH, "day", fresh)
	for node_name in ["ProloguePanel", "PrologueText", "PrologueSign", "ScabbardSlot", "PrologueGo"]:
		_expect(errs, _node(screen, node_name) != null, "[카운터] %s가 없다" % node_name)
	_expect(errs, _text_of(screen, "PrologueText") == c1.prologue_text, "[카운터] 글 판의 글이 첫 장의 prologue_text가 아니다")
	_expect(errs, _text_of(screen, "PrologueSign") == c1.prologue_sign, "[카운터] 간판 줄이 다르다")
	var go := _node(screen, "PrologueGo") as Button
	_expect(errs, go != null and screen.get_viewport().gui_get_focus_owner() == go, "[카운터] 포커스가 PrologueGo에 없다")
	_expect(errs, _node(screen, "Proceed") != null, "[카운터] 판 아래의 Proceed가 없다")
	if go != null:
		go.pressed.emit()
	_expect(errs, _node(screen, "ProloguePanel") == null and _node(screen, "PrologueGo") == null, "[카운터] 누른 뒤 판이 남았다")
	_expect(errs, fresh.flags.has(Line.PROLOGUE_FLAG) and _node(screen, "Proceed") != null, "[카운터] 누른 뒤 표시 · Proceed")
	screen.free()
	# 본 뒤 다시 열면 판이 없다
	var again := _spawn(Session.COUNTER_PATH, "day", fresh)
	_expect(errs, _node(again, "ProloguePanel") == null, "[카운터] 본 뒤 다시 서면 안 된다")
	again.free()

	# 이어 하던 가게: 이어 하는 글 · 간판 줄 없음
	var resume_day := _day_at(sched, 9, 20, _flags([]))
	var resume := _spawn(Session.COUNTER_PATH, "day", resume_day)
	_expect(errs, _text_of(resume, "PrologueText") == c1.prologue_resume_text and _node(resume, "PrologueSign") == null, "[카운터] 9일차 글 판")
	resume.free()

	# 열쇠 첫날: 꼬리표와 끼운 사연
	var morning := _branch_morning(sched, ["br_hand"])
	morning.mark_prologue_seen()
	_expect(errs, _go_to(morning, "의뢰인 1"), "[카운터] 열쇠 손님이 줄에 없다")
	var key_screen := _spawn(Session.COUNTER_PATH, "day", morning)
	_expect(errs, _head_of(key_screen).begins_with("의뢰인 1" + Text.chapter_tag(0)), "[카운터] 열쇠의 머리 %s" % _head_of(key_screen))
	_expect(errs, _text_of(key_screen, "Dialogue") == morning.current_dialogue() and morning.current_dialogue() != morning.current_commission().dialogue, "[카운터] 열쇠의 사연이 끼운 글이 아니다")
	key_screen.free()

	# 곁 이야기의 첫날: 장의 꼬리표도 다시 온 손님도 없다
	var mini := _mini(SCREEN_THRESHOLDS)
	var side_day := _day_at(mini, 11, 20, _flags([_done("ch1", 5, "kept", 3), Line.open_flag("ch2", 9, "base"), "tale_later.key2.11", Line.PROLOGUE_FLAG]))
	_expect(errs, _go_to(side_day, "곁 손님 2"), "[카운터] 곁 이야기가 줄에 없다")
	var side_screen := _spawn(Session.COUNTER_PATH, "day", side_day)
	_expect(errs, _head_of(side_screen) == "곁 손님 2", "[카운터] 곁 이야기의 머리 %s" % _head_of(side_screen))
	side_screen.free()

	# 다시 청한 첫날의 꼬리
	var retry_sched := _texted(SCREEN_THRESHOLDS)
	_lose(retry_sched, "key5")
	var seeded := Line.with_tally(_flags([_done("ch1", 5, "kept", 3), _done("ch2", 7, "kept", 5), _done("ch3", 9, "kept", 7), _done("ch4", 11, "kept", 9), Line.open_flag("ch5", 21, "base"), Line.PROLOGUE_FLAG]), 10)
	var first_try := _day_at(retry_sched, 21, 32, seeded)
	_go_to(first_try, "의뢰인 5")
	_play(first_try)
	var second_try := _day_at(retry_sched, 24, 32, first_try.flags)
	_expect(errs, _go_to(second_try, "의뢰인 5"), "[카운터] 다시 청한 열쇠가 줄에 없다")
	var retry_screen := _spawn(Session.COUNTER_PATH, "day", second_try)
	_expect(errs, _head_of(retry_screen).contains(Text.chapter_tag(4)) and _head_of(retry_screen).ends_with(Text.RETRY_TAG), "[카운터] 다시 청한 머리 %s" % _head_of(retry_screen))
	retry_screen.free()

	# 장이 꺼진 카운터: 글 판 없음, 머리 · 사연은 지금 그대로
	var off_day := _new_day(Fixture.without_story(_base()))
	var off := _spawn(Session.COUNTER_PATH, "day", off_day)
	_expect(errs, off.find_children("Prologue*", "Node", true, false).is_empty(), "[카운터] 장이 꺼졌는데 Prologue 노드가 있다")
	_expect(errs, _head_of(off) == off_day.current_commission().client_name and _text_of(off, "Dialogue") == off_day.current_commission().dialogue, "[카운터] 꺼진 카운터의 머리 · 사연")
	off.free()

	# 폐점: 켜지면 카드와 옮긴 장부 판
	var seeded1 := Line.with_tally(_flags([Line.open_flag("ch1", 21, "base")]), 3)
	var easy := _texted(EASY_THRESHOLDS)
	var both_day := _day_at(easy, 21, 24, seeded1)
	_play(both_day)
	var both_summary := both_day.closing_summary()
	var card := Text.closing_card(both_day.flags, easy.chapters, both_day.day_number, both_day.reputation, both_summary)
	_expect(errs, card.has("prior_head") and card.has("head") and card.has("body"), "[폐점] 기대 카드가 비었다 %s" % str(card.keys()))
	var closing := _spawn(Session.CLOSING_PATH, "day", both_day)
	var book := _node(closing, "BookPanel")
	_expect(errs, _node(closing, "StoryPanel") != null and book != null and book.position == Closing.BOOK_RECT_STORY.position and book.size == Closing.BOOK_RECT_STORY.size, "[폐점] 켜진 폐점의 장부 판 · StoryPanel")
	for pair in [["StoryPriorHead", "prior_head"], ["StoryPrior", "prior"], ["StoryHead", "head"], ["StoryMood", "mood"], ["StoryNews", "news"], ["StoryBody", "body"], ["StoryProgress", "progress"]]:
		if card.has(pair[1]):
			_expect(errs, _text_of(closing, pair[0]) == str(card[pair[1]]), "[폐점] %s의 글이 카드와 다르다" % pair[0])
		else:
			_expect(errs, _node(closing, pair[0]) == null, "[폐점] 카드에 없는 칸 %s가 섰다" % pair[0])
	closing.free()
	# 앞 장이 끝나지 않은 날: 숫자 줄이 선다
	var quiet_day := _day_at(sched, 20, 24, Line.with_tally(_flags([]), 0))
	_play(quiet_day)
	var quiet_card := Text.closing_card(quiet_day.flags, sched.chapters, quiet_day.day_number, quiet_day.reputation, quiet_day.closing_summary())
	var quiet := _spawn(Session.CLOSING_PATH, "day", quiet_day)
	_expect(errs, quiet_card.has("progress") and _text_of(quiet, "StoryProgress") == str(quiet_card["progress"]), "[폐점] 1장 전의 숫자 줄")
	quiet.free()

	# 폐점: 꺼지면 카드가 없고 장부 판은 그 자리
	var off_closing_day := _new_day(Fixture.without_story(_base()))
	_decline_all(off_closing_day)
	var off_closing := _spawn(Session.CLOSING_PATH, "day", off_closing_day)
	var off_book := _node(off_closing, "BookPanel")
	_expect(errs, _node(off_closing, "StoryPanel") == null and off_book != null and off_book.position == Closing.BOOK_RECT.position, "[폐점] 꺼진 폐점에 카드 · 옮김")
	off_closing.free()

	# 처음 화면: 켜진 저장의 줄 끝에 장 이름
	var saved := _day_at(sched, 21, 24, seeded1)
	var title := _spawn(Session.TITLE_PATH, "saved", saved)
	var name_tail := Text.title_name(saved.flags, sched.chapters)
	_expect(errs, name_tail != "" and _text_of(title, "SaveInfo").ends_with(name_tail), "[처음 화면] 줄 끝이 장 이름이 아니다 %s" % _text_of(title, "SaveInfo"))
	title.free()
	var off_saved := _day_at(Fixture.without_story(_base()), 5, 20, _flags([]))
	var off_title := _spawn(Session.TITLE_PATH, "saved", off_saved)
	_expect(errs, not _text_of(off_title, "SaveInfo").contains("이야기"), "[처음 화면] 꺼진 저장의 줄에 이야기가 있다 %s" % _text_of(off_title, "SaveInfo"))
	off_title.free()
	return "OK" if errs.is_empty() else " / ".join(errs)


# ================================================================ T243

const SelectScript := preload("res://scripts/commission/commission_select.gd")


## 새 시험용 일정에서 장 at의 칸 field를 value로 바꾼 한도 검사. 지은 새 자원만 고친다.
func _problems_with(at: int, field: String, value: Variant) -> PackedStringArray:
	var sched := _texted(SCREEN_THRESHOLDS)
	(sched.chapters[at] as StoryChapter).set(field, value)
	return Text.text_problems(sched.chapters, sched.tales)


func _has_problem(problems: PackedStringArray, needle: String) -> bool:
	for line in problems:
		if line.contains(needle):
			return true
	return false


func t243_text_limits() -> String:
	var errs: Array[String] = []
	var sched := _texted(SCREEN_THRESHOLDS)

	# 실제 일정(장 하나 — 계획 066)과 시험용 장이 통과한다
	var base := _base()
	_expect(errs, base.chapters.size() == 5, "[실제] 실제 일정의 장이 다섯이 아니다(%d)" % base.chapters.size())
	for entry in base.chapters:
		var one: Array[StoryChapter] = [entry as StoryChapter]
		_expect(errs, Text.text_problems(one, base.tales).is_empty(), "[실제] 실제 장 %s가 한도 검사를 못 지난다 %s" % [String((entry as StoryChapter).id), str(Text.text_problems(one, base.tales))])
	_expect(errs, Text.text_problems(base.chapters, base.tales).is_empty(), "[실제] 실제 일정의 장이 한도 검사를 못 지난다 %s" % str(Text.text_problems(base.chapters, base.tales)))
	_expect(errs, Text.text_problems(sched.chapters, sched.tales).is_empty(), "[시험용] 시험용 장이 한도 밖이다 %s" % str(Text.text_problems(sched.chapters, sched.tales)))

	# 칸마다 한도 끝은 통과하고 한 글자 넘기면 그 칸을 잡는다(prologue 둘 · sign은 첫 장, 나머지는 둘째 장)
	var fields := [
		["title", 1, Text.TITLE_MAX], ["prologue_text", 0, Text.PROLOGUE_MAX], ["prologue_resume_text", 0, Text.PROLOGUE_MAX],
		["prologue_sign", 0, Text.SIGN_MAX], ["mood_text", 1, Text.MOOD_MAX], ["open_text", 1, Text.EVENT_MAX],
		["end_text_kept", 1, Text.EVENT_MAX], ["end_text_failed", 1, Text.EVENT_MAX], ["end_text_declined", 1, Text.EVENT_MAX],
		["retry_text", 1, Text.EVENT_MAX],
	]
	for entry: Array in fields:
		var field := str(entry[0])
		var at := int(entry[1])
		var limit := int(entry[2])
		var id := "ch%d" % (at + 1)
		_expect(errs, _problems_with(at, field, "가".repeat(limit)).is_empty(), "[한도] %s.%s 한도 끝(%d자)이 걸렸다" % [id, field, limit])
		var over := _problems_with(at, field, "가".repeat(limit + 1))
		_expect(errs, _has_problem(over, "%s.%s" % [id, field]), "[한도] %s.%s %d자를 못 잡았다 %s" % [id, field, limit + 1, str(over)])

	# 문단: 첫머리 글 넷 · 줄바꿈 있는 형편 · 열쇠 사연 셋
	_expect(errs, _has_problem(_problems_with(0, "prologue_text", "가\n나\n다\n라"), "ch1.prologue_text"), "[문단] 첫머리 글 문단 넷을 못 잡았다")
	_expect(errs, _has_problem(_problems_with(1, "mood_text", "가\n나"), "ch2.mood_text"), "[문단] 줄바꿈 있는 mood_text를 못 잡았다")
	_expect(errs, _has_problem(_problems_with(1, "prologue_sign", "가"), "ch2.prologue_sign"), "[문단] 첫 장 밖의 prologue_sign을 못 잡았다")

	# 열쇠의 사연: 281자 · 문단 셋 · 갈래가 있는데 두 문단
	var plain := _texted(SCREEN_THRESHOLDS)
	_tale_in(plain.tales, "key2").commission.dialogue = "가".repeat(Text.DIALOGUE_MAX + 1)
	_expect(errs, _has_problem(Text.text_problems(plain.chapters, plain.tales), "ch2.dialogue"), "[사연] 281자 사연을 못 잡았다")
	var three := _texted(SCREEN_THRESHOLDS)
	_tale_in(three.tales, "key2").commission.dialogue = "가\n나\n다"
	_expect(errs, _has_problem(Text.text_problems(three.chapters, three.tales), "ch2.dialogue"), "[사연] 문단 셋 사연을 못 잡았다")
	var two_with_branch := _texted(SCREEN_THRESHOLDS)
	_tale_in(two_with_branch.tales, "key1").commission.dialogue = "가\n나"
	_expect(errs, _has_problem(Text.text_problems(two_with_branch.chapters, two_with_branch.tales), "ch1의 열쇠 dialogue"), "[사연] 갈래가 있는데 두 문단인 dialogue를 못 잡았다")

	# 갈래 문단을 끼우면 281자(dialogue 140 + 줄바꿈 1 + 문단 140)가 되는 장 · 다시 청함 문단도 같다
	var key1_len := _tale_in(sched.tales, "key1").commission.dialogue.length()
	var c1 := sched.chapters[0] as StoryChapter
	var longest := 0
	for branch in c1.branches:
		longest = maxi(longest, branch.paragraph.length())
	_expect(errs, key1_len + Text.PARAGRAPH_GAP.length() + longest == Text.DIALOGUE_MAX, "[사연] 시험용 가장 긴 갈래 사연이 한도 끝이 아니다(%d)" % (key1_len + longest + 1))
	var branch_over := _texted(SCREEN_THRESHOLDS)
	(branch_over.chapters[0] as StoryChapter).branches[0].paragraph += "가"
	_expect(errs, _has_problem(Text.text_problems(branch_over.chapters, branch_over.tales), "ch1.dialogue + 문단"), "[사연] 갈래 문단을 끼운 281자를 못 잡았다")
	var retry_over := _texted(SCREEN_THRESHOLDS)
	var retry_chapter := retry_over.chapters[4] as StoryChapter
	retry_chapter.retry_paragraphs = PackedStringArray([retry_chapter.retry_paragraphs[0] + "가", retry_chapter.retry_paragraphs[1]])
	_expect(errs, _has_problem(Text.text_problems(retry_over.chapters, retry_over.tales), "ch5.dialogue + 문단"), "[사연] 다시 청함 문단을 끼운 281자를 못 잡았다")

	# 끼운 사연은 연습 카드의 줄 수 안이다(T117의 셈을 갈래 · 다시 청함마다)
	for entry in sched.chapters:
		var chapter := entry as StoryChapter
		var key := _tale_in(sched.tales, String(chapter.key_tale))
		var texts: Array[String] = [key.commission.dialogue]
		for branch in chapter.branches:
			texts.append(Text.compose_dialogue(key.commission.dialogue, branch.paragraph))
		for paragraph in chapter.retry_paragraphs:
			texts.append(Text.compose_dialogue(key.commission.dialogue, paragraph))
		for text in texts:
			var lines := SelectScript.text_lines(text, SelectScript.STORY_FONT, SelectScript.STORY_WIDTH)
			_expect(errs, lines <= SelectScript.STORY_LINES, "[줄 수] %s의 끼운 사연이 %d줄(한도 %d)" % [chapter.id, lines, SelectScript.STORY_LINES])
	return "OK" if errs.is_empty() else " / ".join(errs)


# ================================================================ T411 · T412

const NEWS_DIR := "res://data/story/news"


func _news(id: String, chapter: String, wait: int, end := "", requires := [], excluded := []) -> StoryNews:
	var line := StoryNews.new()
	line.id = StringName(id)
	line.text = "소식 %s" % id
	line.after_chapter = StringName(chapter)
	line.wait_days = wait
	line.needs_end = end
	line.requires_flags = PackedStringArray(requires)
	line.excluded_flags = PackedStringArray(excluded)
	return line


## 데이터가 남기는 표시 전부: 날 · 이야기의 의뢰(와 짝)의 sets_flags · success_flags.
func _data_flags(sched: DaySchedule) -> PackedStringArray:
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


## 소식의 표시 검사용: 장의 끝 표시는 어느 의뢰도 남기지 않고 StoryLine.with_marks가 실행 중에 달기 때문에 따로 더한다.
func _news_flags(sched: DaySchedule) -> PackedStringArray:
	var out: PackedStringArray = _data_flags(sched)
	for entry in sched.chapters:
		var chapter := entry as StoryChapter
		if chapter == null:
			continue
		for end_name: String in [StoryLine.END_KEPT, StoryLine.END_FAILED, StoryLine.END_DECLINED]:
			out.append(StoryLine.end_flag(String(chapter.id), end_name))
	return out


func t411_news_data() -> String:
	var errs: Array[String] = []
	var sched := load(Session.SCHEDULE_PATH) as DaySchedule
	_expect(errs, sched.news.size() >= 6, "[목록] 소식이 %d줄(기대 6 이상)" % sched.news.size())
	var problems := Text.news_problems(sched.news, sched.chapters, sched.tales, _news_flags(sched))
	_expect(errs, problems.is_empty(), "[데이터] news_problems %s" % str(problems))
	# _news_flags가 느슨해진 몫: 끝 표시를 묻는 소식은 after_chapter와 같거나 앞 장의 끝만 물을 수 있다
	var chapter_pos := {}
	for k in sched.chapters.size():
		chapter_pos[String((sched.chapters[k] as StoryChapter).id)] = k
	for line in sched.news:
		var after_pos: int = chapter_pos.get(String(line.after_chapter), -1)
		for flag: String in Array(line.requires_flags) + Array(line.excluded_flags):
			if not flag.begins_with(StoryLine.END_PREFIX):
				continue
			var mark_chapter: String = flag.substr(StoryLine.END_PREFIX.length()).get_slice(".", 0)
			var mark_pos: int = chapter_pos.get(mark_chapter, -1)
			_expect(errs, mark_pos >= 0 and mark_pos <= after_pos, "[끝 표시] %s — %s가 after_chapter보다 뒤 장" % [String(line.id), flag])
	# ⑧ 고아: 파일 목록과 일정의 목록이 같은 집합
	var stems := {}
	for file_name in DirAccess.get_files_at(NEWS_DIR):
		if file_name.ends_with(".tres"):
			stems[file_name.get_basename()] = true
	var listed := {}
	for line in sched.news:
		listed[line.resource_path.get_file().get_basename()] = true
	_expect(errs, not stems.is_empty(), "[고아] %s에 파일이 없다" % NEWS_DIR)
	for stem: String in stems:
		_expect(errs, listed.has(stem), "[고아] 파일 %s가 DaySchedule.news에 없다" % stem)
	for stem: String in listed:
		_expect(errs, stems.has(stem), "[고아] 목록의 %s가 %s에 없다" % [stem, NEWS_DIR])
	# 소식의 id는 파일 이름과 같다
	for line in sched.news:
		_expect(errs, String(line.id) == line.resource_path.get_file().get_basename(), "[id] %s의 id가 파일 이름과 다르다" % line.resource_path)
	# 검사의 기본값이 규칙 자원과 같다(사본이라 어긋나면 다시 오는 날을 놓친다)
	var rules := load(Session.ECONOMY_PATH) as EconomyRules
	_expect(errs, rules.tale_decline_wait_days == Text.NEWS_DEFAULT_DECLINE_WAIT, "[기본값] NEWS_DEFAULT_DECLINE_WAIT %d != tale_decline_wait_days %d" % [Text.NEWS_DEFAULT_DECLINE_WAIT, rules.tale_decline_wait_days])
	var per_chapter: Array[String] = []
	for entry in sched.chapters:
		var chapter_id := (entry as StoryChapter).id
		var count := 0
		for line in sched.news:
			if line.after_chapter == chapter_id:
				count += 1
		per_chapter.append(str(count))
	print("  INFO T411 소식 %d줄 · 장마다 %s" % [sched.news.size(), "/".join(per_chapter)])
	return "OK" if errs.is_empty() else " / ".join(errs)


func t412_news_rules() -> String:
	var errs: Array[String] = []
	var sched := _texted(SCREEN_THRESHOLDS)
	var chapters := sched.chapters
	var open3 := _flags([Line.open_flag("ch3", 10, "base")])
	var line := _news("n_a", "ch3", 3)

	# ① 첫날 + wait 그날만
	for entry: Array in [[12, false], [13, true], [14, false]]:
		var card := Text.closing_card(open3, chapters, int(entry[0]), 24, {}, sched.tales, [line])
		_expect(errs, card.has("news") == bool(entry[1]), "[①] %d일차 카드의 소식 %s" % [int(entry[0]), str(card.has("news"))])
	_expect(errs, str(Text.closing_card(open3, chapters, 13, 24, {}, sched.tales, [line]).get("news", "")) == line.text, "[①] 소식의 글이 다르다")
	# ② 장이 none이면 없다
	_expect(errs, Text.news_for(_flags([]), chapters, [line], 13, false) == null, "[②] 열리지 않은 장의 소식이 섰다")
	# ③ 열림 · 끝 · 다시 청함의 날은 없다
	for summary: Dictionary in [{"story_opened": "ch3"}, {"story_ended": {"chapter": "ch3", "end": "kept"}}, {"story_retry_day": 20}]:
		var event_card := Text.closing_card(open3, chapters, 13, 24, summary, sched.tales, [line])
		_expect(errs, not event_card.has("news"), "[③] 이벤트의 날에 소식이 섰다 %s" % str(summary.keys()))
	# ④ needs_end 다섯 값: 열림 / 끝 kept · failed · declined
	var states := {"open": open3}
	for end in ["kept", "failed", "declined"]:
		states[end] = _flags([Line.done_flag("ch3", 10, end, 12)])
	var expect_map := {
		"": ["open", "kept", "failed", "declined"],
		"done": ["kept", "failed", "declined"],
		"kept": ["kept"], "failed": ["failed"], "declined": ["declined"],
	}
	for need: String in expect_map:
		for state_key: String in states:
			var fits := Text.news_for(states[state_key], chapters, [_news("n_e", "ch3", 3, need)], 13, false) != null
			_expect(errs, fits == (expect_map[need] as Array).has(state_key), "[④] needs_end '%s' · 상태 %s: 섬 %s" % [need, state_key, str(fits)])
	# ⑤ requires · excluded
	var req := _news("n_r", "ch3", 3, "", ["f.a"])
	var exc := _news("n_x", "ch3", 3, "", [], ["f.b"])
	_expect(errs, Text.news_for(open3, chapters, [req], 13, false) == null, "[⑤] requires가 없는데 섰다")
	_expect(errs, Text.news_for(open3 + _flags(["f.a"]), chapters, [req], 13, false) != null, "[⑤] requires가 있는데 안 섰다")
	_expect(errs, Text.news_for(open3, chapters, [exc], 13, false) != null, "[⑤] excluded가 없는데 안 섰다")
	_expect(errs, Text.news_for(open3 + _flags(["f.b"]), chapters, [exc], 13, false) == null, "[⑤] excluded가 있는데 섰다")
	# ⑥ 같은 날 둘이면 목록의 처음
	var second := _news("n_b", "ch3", 3)
	_expect(errs, Text.news_for(open3, chapters, [line, second], 13, false) == line, "[⑥] 처음 줄이 아니다")
	_expect(errs, Text.news_for(open3, chapters, [second, line], 13, false) == second, "[⑥] 순서를 바꿔도 처음 줄이 아니다")
	# ⑦ 마지막 장이 끝난 뒤 카드가 없으면 소식도 없다
	var all_done := PackedStringArray()
	for i in 5:
		all_done.append(Line.done_flag("ch%d" % (i + 1), 10 + i * 10, "kept", 12 + i * 10))
	var late := _news("n_l", "ch4", 1)
	var late_card := Text.closing_card(all_done, chapters, 41, 40, {}, sched.tales, [late])
	_expect(errs, late_card.is_empty(), "[⑦] 다 끝난 날에 카드가 섰다 %s" % str(late_card.keys()))
	# ⑧ news가 비면 카드는 한 글자도 다르지 않다
	for entry: Array in [[13, 24], [12, 24], [21, 24]]:
		var bare := Text.closing_card(open3, chapters, int(entry[0]), int(entry[1]), {}, sched.tales)
		_expect(errs, str(bare) == str(Text.closing_card(open3, chapters, int(entry[0]), int(entry[1]), {}, sched.tales, [])), "[⑧] %d일차: 빈 news가 카드를 바꿨다" % int(entry[0]))
		_expect(errs, not bare.has("news"), "[⑧] %d일차: news를 안 넘겼는데 소식이 섰다" % int(entry[0]))
	# ⑨ 폐점 씬의 칸: 소식이 서는 날은 카드와 같은 글, 없는 날은 칸 없음
	var news_sched := _texted(SCREEN_THRESHOLDS)
	news_sched.news.append(_news("n_s", "ch3", 3))
	var scene_flags := Line.with_tally(_flags([_done("ch1", 5, "kept", 7), _done("ch2", 9, "kept", 11), Line.open_flag("ch3", 10, "base")]), 3)
	for entry: Array in [[13, true], [14, false]]:
		var day := _day_at(news_sched, int(entry[0]), 24, scene_flags)
		_decline_all(day)
		var scene_card := Text.closing_card(day.flags, news_sched.chapters, day.day_number, day.reputation, day.closing_summary(), news_sched.tales, news_sched.news)
		_expect(errs, scene_card.has("news") == bool(entry[1]), "[⑨] %d일차 기대 카드의 소식 %s" % [int(entry[0]), str(scene_card.has("news"))])
		var closing := _spawn(Session.CLOSING_PATH, "day", day)
		if scene_card.has("news"):
			_expect(errs, _text_of(closing, "StoryNews") == str(scene_card["news"]), "[⑨] StoryNews의 글이 카드와 다르다")
		else:
			_expect(errs, _node(closing, "StoryNews") == null, "[⑨] 소식이 없는 날에 StoryNews 칸이 섰다")
		closing.free()
	# ⑩ news_problems가 어김 일곱(2118 ①~⑦)을 각각 잡는다
	var flags_known := _flags(["f.a", "f.b"])
	var fresh := _texted(SCREEN_THRESHOLDS)
	_expect(errs, Text.news_problems([_news("ok_a", "ch3", 3), _news("ok_b", "ch3", 1, "kept", ["f.a"])], fresh.chapters, fresh.tales, flags_known).is_empty(), "[⑩] 바른 목록이 걸렸다")
	var long_text := _news("long_t", "ch3", 3)
	long_text.text = "가".repeat(Text.NEWS_MAX + 1)
	var two_paragraphs := _news("two_p", "ch3", 3)
	two_paragraphs.text = "가\n나"
	var retry_fresh := _texted(SCREEN_THRESHOLDS)
	(retry_fresh.chapters[2] as StoryChapter).retry_limit = 1
	var cases := [
		["① 대문자 id", [_news("Bad", "ch3", 3)], fresh, "id는"],
		["① id 겹침", [_news("dup", "ch3", 3), _news("dup", "ch3", 1)], fresh, "겹친다"],
		["② 글 61자", [long_text], fresh, "글이"],
		["② 문단 둘", [two_paragraphs], fresh, "문단"],
		["③ 모르는 장", [_news("no_ch", "nope", 1)], fresh, "일정의 장이 아니다"],
		["③ 마지막 장", [_news("last", "ch5", 1)], fresh, "마지막 장"],
		["③ retry_limit", [_news("retry", "ch3", 3)], retry_fresh, "retry_limit"],
		["④ wait 0", [_news("w0", "ch3", 0)], fresh, "wait_days"],
		["④ wait 넘침", [_news("w9", "ch3", 99)], fresh, "wait_days"],
		["④ 다시 오는 날", [_news("back", "ch3", 2)], fresh, "다시 오는 날"],
		["⑤ 모르는 끝", [_news("bad_end", "ch3", 3, "bogus")], fresh, "needs_end"],
		["⑥ 모르는 표시", [_news("no_flag", "ch3", 3, "", ["no.such"])], fresh, "데이터가 남기지 않는다"],
		["⑥ 한 줄에서 겹침", [_news("both", "ch3", 3, "", ["f.a"], ["f.a"])], fresh, "둘 다"],
		["⑦ 배타 아님", [_news("same_a", "ch3", 3), _news("same_b", "ch3", 3)], fresh, "배타적이지 않다"],
	]
	for entry: Array in cases:
		var found := Text.news_problems(entry[1], (entry[2] as DaySchedule).chapters, (entry[2] as DaySchedule).tales, flags_known)
		_expect(errs, _has_problem(found, str(entry[3])), "[⑩] %s를 못 잡았다 %s" % [str(entry[0]), str(found)])
	return "OK" if errs.is_empty() else " / ".join(errs)


# ================================================================ T441 · T442

func _cam_letter(code: int) -> bool:
	return (code >= 0xAC00 and code <= 0xD7A3) or (code >= 48 and code <= 57) or (code >= 65 and code <= 90) or (code >= 97 and code <= 122)


## character_tests.has_word_head와 같은 셈: 이름 앞이 글자가 아니다.
func _cam_names(text: String, person_name: String) -> bool:
	var at := text.find(person_name, 0)
	while at >= 0:
		if at == 0 or not _cam_letter(text.unicode_at(at - 1)):
			return true
		at = text.find(person_name, at + 1)
	return false


func _cam_line(flag: String, text: String, ends := []) -> StoryCameo:
	var line := StoryCameo.new()
	line.flag = flag
	line.text = text
	line.ends = PackedStringArray(ends)
	return line


func _cam_chapter(id: String, lines: Array) -> StoryChapter:
	var chapter := StoryChapter.new()
	chapter.id = StringName(id)
	chapter.title = "제목"
	chapter.open_text = "열림 글 %s" % id
	chapter.end_text_kept = "끝 글 %s 지킴" % id
	chapter.end_text_failed = "끝 글 %s 못 지킴" % id
	chapter.end_text_declined = "끝 글 %s 돌려보냄" % id
	chapter.retry_text = "다시 청함 %s %%d" % id
	for line in lines:
		chapter.cameos.append(line as StoryCameo)
	return chapter


func t523_cameo_data() -> String:
	var errs: Array[String] = []
	var sched := load(Session.SCHEDULE_PATH) as DaySchedule
	_expect(errs, sched != null, "[읽기] 일정을 못 읽었다")
	if sched == null:
		return " / ".join(errs)
	var problems := Text.cameo_problems(sched.chapters, _data_flags(sched))
	_expect(errs, problems.is_empty(), "[①] cameo_problems %s" % str(problems))
	var per_chapter: Array[String] = []
	for entry in sched.chapters:
		var chapter := entry as StoryChapter
		per_chapter.append(str(chapter.cameos.size()))
		for line in chapter.cameos:
			var named := false
			for person_name: String in Tables.CHARACTERS:
				if _cam_names(line.text, person_name):
					named = true
			_expect(errs, named, "[②] %s의 증인 줄에 이름 든 인물이 없다: %s" % [String(chapter.id), line.text])
		if chapter.act >= 2:
			# 2막 장의 증인 줄은 끝마다 둘 이하(계획 101 2806) — 끝이 빈 줄은 모든 끝에 센다
			for end_id in ["kept", "failed", "declined"]:
				var shown := 0
				for line in chapter.cameos:
					if line.ends.is_empty() or line.ends.has(end_id):
						shown += 1
				_expect(errs, shown <= 2, "[③] %s(2막)의 %s 끝에 증인 %d줄(둘까지)" % [String(chapter.id), end_id, shown])
		match String(chapter.id):
			"circuit":
				_expect(errs, chapter.cameos.size() == 2, "[③] circuit 증인 %d줄(기대 2)" % chapter.cameos.size())
			"purse":
				_expect(errs, chapter.cameos.size() == 2, "[③] purse 증인 %d줄(기대 2)" % chapter.cameos.size())
			"league":
				_expect(errs, chapter.cameos.size() == 2, "[③] league 증인 %d줄(기대 2)" % chapter.cameos.size())
			"rite":
				_expect(errs, chapter.cameos.size() == 2, "[③] rite 증인 %d줄(기대 2)" % chapter.cameos.size())
			"draft":
				_expect(errs, chapter.cameos.size() == 2, "[③] draft 증인 %d줄(기대 2)" % chapter.cameos.size())
			"unended":
				_expect(errs, chapter.cameos.size() == 3, "[③] unended 증인 %d줄(기대 3)" % chapter.cameos.size())
			"posted":
				_expect(errs, chapter.cameos.size() == 4, "[③] posted 증인 %d줄(기대 4)" % chapter.cameos.size())
			"signs":
				_expect(errs, chapter.cameos.size() == 0, "[③] signs 증인 %d줄(기대 0)" % chapter.cameos.size())
			"hearing":
				_expect(errs, chapter.cameos.size() >= 4, "[③] hearing 증인 %d줄(기대 4 이상)" % chapter.cameos.size())
			"edict":
				_expect(errs, chapter.cameos.size() >= 4, "[③] edict 증인 %d줄(기대 4 이상)" % chapter.cameos.size())
				for line in chapter.cameos:
					_expect(errs, not line.ends.is_empty() and not line.ends.has("declined"), "[③] edict의 %s 줄 ends %s" % [line.flag, str(line.ends)])
			_:
				_expect(errs, chapter.cameos.is_empty(), "[④] %s는 088 범위 밖인데 증인 %d줄" % [String(chapter.id), chapter.cameos.size()])
	print("  INFO T441 증인 줄 — 장마다 %s" % "/".join(per_chapter))
	return "OK" if errs.is_empty() else " / ".join(errs)


func t524_cameo_rules() -> String:
	var errs: Array[String] = []
	var gap := Text.PARAGRAPH_GAP
	var kept_only := _cam_line("f.k", "줄 하나", ["kept"])
	var any_end := _cam_line("f.k", "줄 둘")
	var chapter_a := _cam_chapter("ca", [kept_only, any_end, _cam_line("f.z", "줄 셋")])
	var ended_flags := _flags([_done("ca", 5, "kept", 7), "f.k"])
	var summary_kept := {"story_ended": {"chapter": "ca", "end": "kept"}}

	# ① 빈 cameos(와 서지 않는 줄)의 카드는 그대로, body == end_text
	var bare_chapter := _cam_chapter("ca", [])
	var bare_card := Text.closing_card(ended_flags, [bare_chapter], 8, 24, summary_kept)
	_expect(errs, str(bare_card.get("body", "")) == Text.end_text(bare_chapter, "kept") and bare_card.has("body"), "[①] 빈 cameos의 body가 end_text와 다르다")
	var unmatched := Text.closing_card(_flags([_done("ca", 5, "kept", 7)]), [chapter_a], 8, 24, summary_kept)
	var bare_plain := Text.closing_card(_flags([_done("ca", 5, "kept", 7)]), [bare_chapter], 8, 24, summary_kept)
	_expect(errs, str(unmatched) == str(bare_plain), "[①] 맞는 줄이 없는 카드가 줄을 지운 사본과 다르다")
	_expect(errs, str(Text.closing_card(ended_flags, [bare_chapter], 8, 24, summary_kept)) == str(bare_card), "[①] 같은 입력의 카드가 다르다")

	# ② 표시가 있으면 끝 글 + 줄바꿈 + 글(ends가 kept인 줄 먼저), 없으면 end_text 그대로
	var shown := Text.closing_card(ended_flags, [chapter_a], 8, 24, summary_kept)
	var base_text := Text.end_text(chapter_a, "kept")
	_expect(errs, str(shown.get("body", "")) == base_text + gap + "줄 하나" + gap + "줄 둘", "[②] 표시가 있는 body %s" % str(shown.get("body", "")))
	_expect(errs, str(unmatched.get("body", "")) == base_text, "[②] 표시가 없는데 body가 end_text와 다르다")
	_expect(errs, Text.end_text_with_cameos(chapter_a, "nope", ended_flags) == "", "[②] 모르는 끝의 글이 비지 않았다")

	# ③ ends: kept 줄은 kept에만, 빈 ends는 끝 셋 모두
	for end in ["kept", "failed", "declined"]:
		var found := Text.cameos_for(chapter_a, end, ended_flags)
		var texts: Array[String] = []
		for line in found:
			texts.append(line.text)
		var want: Array[String] = ["줄 둘"]
		if end == "kept":
			want = ["줄 하나", "줄 둘"]
		_expect(errs, texts == want, "[③] %s의 줄 %s" % [end, str(texts)])

	# ④ 맞는 줄이 셋이면 목록 차례의 처음 둘
	var triple := _cam_chapter("ca", [_cam_line("f.k", "가"), _cam_line("f.k", "나"), _cam_line("f.k", "다")])
	var picked := Text.cameos_for(triple, "kept", ended_flags)
	_expect(errs, picked.size() == Text.CAMEO_LIMIT and picked[0].text == "가" and picked[1].text == "나", "[④] 처음 둘이 아니다 %d" % picked.size())

	# ⑤ 장 A가 끝나고 장 B가 같은 폐점에 열리면 증인 줄은 prior에만
	var chapter_b := _cam_chapter("cb", [])
	var both_flags := _flags([_done("ca", 5, "kept", 7), Line.open_flag("cb", 7, "base"), "f.k"])
	var both := Text.closing_card(both_flags, [chapter_a, chapter_b], 8, 24, {"story_ended": {"chapter": "ca", "end": "kept"}, "story_opened": "cb"})
	_expect(errs, str(both.get("prior", "")).contains("줄 하나"), "[⑤] prior에 증인 줄이 없다")
	_expect(errs, str(both.get("body", "")) == chapter_b.open_text, "[⑤] body가 열림 글이 아니다")
	_expect(errs, not str(both.get("body", "")).contains("줄 하나"), "[⑤] 열림 글에 증인 줄이 섰다")

	# ⑥ 끝난 날이 아닌 폐점에는 증인 글이 카드 어디에도 없다
	var open_flags := _flags([Line.open_flag("ca", 5, "base"), "f.k"])
	var quiet: Array = [
		["열림", Text.closing_card(open_flags, [chapter_a], 6, 24, {"story_opened": "ca"})],
		["다시 청함", Text.closing_card(open_flags, [chapter_a], 9, 24, {"story_retry_day": 12})],
		["기다림", Text.closing_card(open_flags, [chapter_a], 7, 24, {})],
		["마지막 장 뒤", Text.closing_card(ended_flags, [chapter_a], 20, 24, {})],
	]
	for entry: Array in quiet:
		_expect(errs, not str(entry[1]).contains("줄 하나") and not str(entry[1]).contains("줄 둘"), "[⑥] %s의 카드에 증인 글이 있다" % str(entry[0]))

	# ⑦ cameo_problems가 어김을 하나씩 잡는다
	var known := _flags(["f.k"])
	var first := _cam_chapter("c1", [])
	var bad_cases := [
		["61자", _cam_chapter("c2", [_cam_line("f.k", "가".repeat(Text.CAMEO_MAX + 1))]), "글이"],
		["두 문단", _cam_chapter("c2", [_cam_line("f.k", "가\n나")]), "문단"],
		["빈 flag", _cam_chapter("c2", [_cam_line("", "가")]), "flag가 비었다"],
		["모르는 flag", _cam_chapter("c2", [_cam_line("no.such", "가")]), "데이터가 남기지 않고"],
		["같은 장의 끝 표시", _cam_chapter("c2", [_cam_line("story.end.c2.kept", "가")]), "앞 장의 끝 표시도 아니다"],
		["뒤 장의 끝 표시", _cam_chapter("c2", [_cam_line("story.end.c3.kept", "가")]), "앞 장의 끝 표시도 아니다"],
		["모르는 끝", _cam_chapter("c2", [_cam_line("f.k", "가", ["bogus"])]), "ends의 'bogus'"],
		["ends 안의 겹침", _cam_chapter("c2", [_cam_line("f.k", "가", ["kept", "kept"])]), "겹친다"],
		["같은 flag 두 줄의 겹침", _cam_chapter("c2", [_cam_line("f.k", "가", ["kept"]), _cam_line("f.k", "나")]), "끝이 겹친다"],
	]
	for entry: Array in bad_cases:
		var found := Text.cameo_problems([first, entry[1]], known)
		_expect(errs, _has_problem(found, str(entry[2])), "[⑦] %s를 못 잡았다 %s" % [str(entry[0]), str(found)])
	var good := _cam_chapter("c2", [_cam_line("story.end.c1.kept", "가"), _cam_line("f.k", "나", ["kept"]), _cam_line("f.k", "다", ["failed"])])
	_expect(errs, Text.cameo_problems([first, good], known).is_empty(), "[⑦] 바른 줄이 걸렸다 %s" % str(Text.cameo_problems([first, good], known)))

	# ⑧ chapter가 null이면 빈 목록
	_expect(errs, Text.cameos_for(null, "kept", ended_flags).is_empty(), "[⑧] null 장의 줄이 비지 않았다")
	_expect(errs, Text.end_text_with_cameos(null, "kept", ended_flags) == "", "[⑧] null 장의 글이 비지 않았다")
	return "OK" if errs.is_empty() else " / ".join(errs)


# ================================================================ T449

## 막 1의 c1 · c2(c2에 막간 칸 전부, unties가 참)와 막 2의 c3. with_interlude가 거짓이면 c2 칸도 비운다.
func _int_chapters(with_interlude: bool, unties := true) -> Array:
	var c1 := _cam_chapter("c1", [])
	var c2 := _cam_chapter("c2", [])
	var c3 := _cam_chapter("c3", [])
	c3.act = 2
	if with_interlude:
		c2.interlude_title = "막간 제목"
		c2.interlude_text_kept = "지킨 뒤 본문"
		c2.interlude_text_failed = "못 지킨 뒤 본문"
		c2.interlude_text_declined = "돌려보낸 뒤 본문"
		c2.interlude_sign = "작은 글"
		c2.interlude_mood_kept = "지킨 분위기"
		c2.interlude_mood_failed = "못 지킨 분위기"
		c2.interlude_mood_declined = "돌려보낸 분위기"
		c2.unties_scabbard = unties
	return [c1, c2, c3]


func _int_flags(end: String, c3_state := "none") -> PackedStringArray:
	var out := _flags([_done("c1", 1, "kept", 3), _done("c2", 4, end, 8)])
	if c3_state == "open":
		out.append(Line.open_flag("c3", 9, "base"))
	return out


func _int_day(chapters: Array, flags: PackedStringArray) -> DayState:
	var plain := Commission.new()
	plain.client_name = "R1"
	var typed: Array[Commission] = [plain]
	var data := DayData.new()
	data.commissions = typed
	var built := DaySchedule.new()
	built.days.append(data)
	built.chapters.append_array(chapters)
	built.tales.append(TaleData.new())
	return _day_at(built, 10, 10, flags)


func t449_interlude_frame() -> String:
	var errs: Array[String] = []
	var gap := Text.PARAGRAPH_GAP

	# ① 칸 없음
	var bare := _int_chapters(false)
	var done_flags := _int_flags("kept")
	_expect(errs, Line.interlude_now(done_flags, bare) == null, "[①] 칸이 없는데 interlude_now가 섰다")
	# 칸이 없으면 지금 길(다음 장을 기다리는 이름 · 카드) 그대로 — 막간 글이 끼지 않는다.
	_expect(errs, not Text.title_name(done_flags, bare).contains("막간"), "[①] 칸이 없는데 막간 이름이 섰다 %s" % Text.title_name(done_flags, bare))
	_expect(errs, not str(Text.closing_card(done_flags, bare, 12, 10, {}).get("head", "")).contains("막간"), "[①] 칸이 없는데 막간 카드가 섰다")
	_expect(errs, not Line.scabbard_untied(done_flags + _flags([Line.interlude_flag(1)]), bare), "[①] 칸이 없는데 칼집이 풀렸다")

	# ② 막간
	var full := _int_chapters(true)
	var c2 := full[1] as StoryChapter
	_expect(errs, Line.interlude_now(done_flags, full) == c2, "[②] interlude_now가 c2가 아니다")
	_expect(errs, Line.interlude_pending(done_flags, full) == c2, "[②] interlude_pending이 c2가 아니다")
	var seen := done_flags + _flags([Line.interlude_flag(1)])
	_expect(errs, Line.interlude_pending(seen, full) == null and Line.interlude_now(seen, full) == c2, "[②] 본 뒤 pending이 남았거나 now가 꺼졌다")
	_expect(errs, Text.title_name(done_flags, full) == Text.INTERLUDE_TITLE_FMT % c2.interlude_title, "[②] 이름 %s" % Text.title_name(done_flags, full))
	var expected_mood := {"kept": c2.interlude_mood_kept, "failed": c2.interlude_mood_failed, "declined": c2.interlude_mood_declined}
	for end: String in expected_mood:
		var flags_e := _int_flags(end)
		var card := Text.closing_card(flags_e, full, 12, 10, {})
		_expect(errs, str(card.get("head", "")) == Text.INTERLUDE_HEAD_FMT % c2.interlude_title, "[②] %s 카드의 머리 %s" % [end, str(card.get("head", ""))])
		_expect(errs, str(card.get("mood", "")) == str(expected_mood[end]), "[②] %s 카드의 mood %s" % [end, str(card.get("mood", ""))])
		_expect(errs, not card.has("body") and not card.has("prior"), "[②] %s 카드에 body · prior가 있다" % end)
		var progress := Line.progress(flags_e, full, 12, 10)
		_expect(errs, card.has("progress") == (not progress.is_empty()), "[②] %s 카드의 progress 칸이 진행과 다르다" % end)

	# ③ 줄
	var l1 := _cam_line("f.a", "줄 하나", ["kept"])
	var l2 := _cam_line("f.a", "줄 둘")
	var l3 := _cam_line("f.b", "줄 셋")
	var l4 := _cam_line("f.z", "줄 넷")
	c2.interlude_lines.append_array([l1, l2, l3, l4])
	var line_flags := done_flags + _flags(["f.a", "f.b"])
	var texts: Array[String] = []
	for line in Text.interlude_lines_for(c2, "kept", line_flags):
		texts.append(line.text)
	_expect(errs, texts == ["줄 하나", "줄 둘"], "[③] kept 줄 %s" % str(texts))
	texts.clear()
	for line in Text.interlude_lines_for(c2, "failed", line_flags):
		texts.append(line.text)
	_expect(errs, texts == ["줄 둘", "줄 셋"], "[③] failed 줄 %s" % str(texts))
	_expect(errs, Text.interlude_text(c2, "kept", line_flags) == c2.interlude_text_kept + gap + "줄 하나" + gap + "줄 둘", "[③] kept 판 글")
	c2.interlude_text_failed = ""
	_expect(errs, Text.interlude_text(c2, "failed", line_flags) == "", "[③] 본문이 빈 끝의 글이 비지 않았다")
	c2.interlude_text_failed = "못 지킨 뒤 본문"
	c2.interlude_lines.clear()

	# ④ 칼집
	_expect(errs, Line.scabbard_untied(seen, full), "[④] kept + 본 표시인데 칼집이 안 풀렸다")
	_expect(errs, not Line.scabbard_untied(done_flags, full), "[④] 본 표시가 없는데 칼집이 풀렸다")
	for end in ["failed", "declined"]:
		_expect(errs, not Line.scabbard_untied(_int_flags(end) + _flags([Line.interlude_flag(1)]), full), "[④] %s인데 칼집이 풀렸다" % end)
	var no_untie := _int_chapters(true, false)
	_expect(errs, not Line.scabbard_untied(seen, no_untie), "[④] unties가 거짓인데 칼집이 풀렸다")

	# ⑤ 2막이 열림
	var open_flags := _int_flags("kept", "open")
	_expect(errs, Line.interlude_now(open_flags, full) == null, "[⑤] c3이 열렸는데 interlude_now가 남았다")
	_expect(errs, Text.title_name(open_flags, full) == Text.TITLE_FMT % [Text.chapter_label(full, 2), (full[2] as StoryChapter).title], "[⑤] 이름 %s" % Text.title_name(open_flags, full))

	# ⑥ 데이터 어김
	var known := _flags(["f.k"])
	_expect(errs, Text.interlude_problems(full, known).is_empty(), "[⑥] 바른 막간이 걸렸다 %s" % str(Text.interlude_problems(full, known)))
	var bad_cases: Array = []
	var m1 := _int_chapters(true)
	(m1[0] as StoryChapter).interlude_title = "마지막 아님"
	bad_cases.append(["c1에 칸", m1, "마지막 장이 아니다"])
	var m2 := _int_chapters(true)
	(m2[1] as StoryChapter).interlude_mood_failed = ""
	bad_cases.append(["mood 비움", m2, "interlude_mood_failed가 비었다"])
	var m3 := _int_chapters(true)
	(m3[1] as StoryChapter).interlude_text_kept = "가".repeat(Text.INTERLUDE_MAX + 1)
	bad_cases.append(["본문 111자", m3, "interlude_text_kept이"])
	var m4 := _int_chapters(true)
	(m4[1] as StoryChapter).interlude_lines.append(_cam_line("f.k", "가".repeat(Text.INTERLUDE_LINE_MAX + 1)))
	bad_cases.append(["줄 41자", m4, "글이"])
	var m5 := _int_chapters(true)
	(m5[1] as StoryChapter).interlude_lines.append(_cam_line("no.such", "가"))
	bad_cases.append(["모르는 flag", m5, "데이터가 남기지 않고"])
	var m6 := _int_chapters(true)
	(m6[1] as StoryChapter).interlude_lines.append(_cam_line("story.act.2", "가"))
	bad_cases.append(["막 2 표시", m6, "데이터가 남기지 않고"])
	for entry: Array in bad_cases:
		var found := Text.interlude_problems(entry[1], known)
		_expect(errs, _has_problem(found, str(entry[2])), "[⑥] %s를 못 잡았다 %s" % [str(entry[0]), str(found)])
	var m7 := _int_chapters(true)
	(m7[1] as StoryChapter).interlude_lines.append(_cam_line("story.act.1", "가"))
	_expect(errs, Text.interlude_problems(m7, known).is_empty(), "[⑥] story.act.1 줄이 걸렸다 %s" % str(Text.interlude_problems(m7, known)))

	# ⑦ DayState
	for end in ["kept", "failed"]:
		var day := _int_day(_int_chapters(true), _int_flags(end))
		var chapter := day.schedule.chapters[1] as StoryChapter
		_expect(errs, day.prologue_text() == Text.interlude_text(chapter, end, day.flags), "[⑦] %s 첫 카운터의 prologue_text %s" % [end, day.prologue_text()])
		_expect(errs, day.interlude_sign() == chapter.interlude_sign, "[⑦] %s의 interlude_sign" % end)
		_expect(errs, day.interlude_untied() == (end == "kept"), "[⑦] %s의 interlude_untied" % end)
		_expect(errs, not day.scabbard_untied(), "[⑦] 본 표시 전에 칼집이 풀렸다")
		_expect(errs, day.mark_prologue_seen(), "[⑦] mark_prologue_seen이 false")
		_expect(errs, day.flags.has("story.interlude.1") and day.prologue_text() == "", "[⑦] %s 본 뒤의 표시 · 글" % end)
		_expect(errs, day.scabbard_untied() == (end == "kept"), "[⑦] %s 본 뒤의 scabbard_untied" % end)
	var off := _int_day(_int_chapters(true), _int_flags("kept"))
	off.schedule.tales.clear()
	_expect(errs, off.prologue_text() == "" and off.interlude_sign() == "" and not off.interlude_untied() and not off.scabbard_untied(), "[⑦] 장이 꺼진 일정의 넷이 비지 않았다")
	var mid := _int_day(_int_chapters(true), _int_flags("kept"))
	mid.results.append({})
	_expect(errs, mid.prologue_text() == "", "[⑦] 첫 카운터가 아닌데 prologue_text가 있다")
	return "OK" if errs.is_empty() else " / ".join(errs)


# ================================================================ T450

func t450_interlude_data() -> String:
	var errs: Array[String] = []
	var sched := load(Session.SCHEDULE_PATH) as DaySchedule
	var problems := Text.interlude_problems(sched.chapters, _data_flags(sched))
	_expect(errs, problems.is_empty(), "[①] interlude_problems %s" % str(problems))
	var holders: Array[StoryChapter] = []
	for each in sched.chapters:
		var one := each as StoryChapter
		if one != null and (one.interlude_title != "" or not one.interlude_lines.is_empty()):
			holders.append(one)
	_expect(errs, holders.size() == 2 and str(holders[0].id) == "edict" and str(holders[1].id) == "unended", "[②] 막간 칸을 가진 장이 edict · unended 둘이 아니다 %d" % holders.size())
	if holders.size() != 2:
		return " / ".join(errs)
	var edict := holders[0]
	var unended := holders[1]
	_expect(errs, Line.act_last(sched.chapters, 1) == edict and edict.unties_scabbard, "[②] 1막의 마지막 장이 edict가 아니거나 unties_scabbard가 거짓")
	_expect(errs, Line.act_last(sched.chapters, 2) == unended and not unended.unties_scabbard, "[②] 2막의 마지막 장이 unended가 아니거나 unties_scabbard가 참")
	var want_lines := ["story.end.scar.kept", "story.end.scar.failed", "story.act.1", "knot.dojo", "knot.physician"]
	var got_lines: Array[String] = []
	for line in edict.interlude_lines:
		got_lines.append(line.flag)
	_expect(errs, got_lines == want_lines, "[②] 줄 다섯의 flag가 전문 차례가 아니다 %s" % str(got_lines))
	var cases := [
		["kept", ["story.end.scar.kept", "knot.dojo"], ["story.end.scar.kept", "knot.dojo"]],
		["kept", ["story.end.scar.failed", "knot.dojo", "knot.physician"], ["knot.dojo", "knot.physician"]],
		["failed", ["story.end.scar.failed", "knot.dojo", "knot.physician", "story.act.1"], ["story.end.scar.failed", "story.act.1"]],
		["declined", ["story.end.scar.declined", "knot.dojo", "story.act.1"], ["story.act.1", "knot.dojo"]],
	]
	for row: Array in cases:
		var got: Array[String] = []
		for line in Text.interlude_lines_for(edict, str(row[0]), PackedStringArray(row[1])):
			got.append(line.flag)
		_expect(errs, got == row[2], "[③] %s %s의 줄 %s ≠ %s" % [str(row[0]), str(row[1]), str(got), str(row[2])])
	var texts: Array[String] = [edict.interlude_title, edict.interlude_text_kept, edict.interlude_text_failed, edict.interlude_text_declined, edict.interlude_sign, edict.interlude_mood_kept, edict.interlude_mood_failed, edict.interlude_mood_declined]
	for line in edict.interlude_lines:
		texts.append(line.text)
	for text in texts:
		_expect(errs, text != "", "[④] 빈 글 칸이 있다")
		_expect(errs, not text.contains("\"") and not text.contains("1막"), "[④] 큰따옴표나 '1막'이 든 글 %s" % text)
		for i in text.length():
			_expect(errs, not (text.unicode_at(i) >= 48 and text.unicode_at(i) <= 57), "[④] 아라비아 숫자가 든 글 %s" % text)
			if text.unicode_at(i) >= 48 and text.unicode_at(i) <= 57:
				break
	_expect(errs, not Text.INTERLUDE_HEAD_FMT.contains("1막") and not Text.INTERLUDE_TITLE_FMT.contains("1막"), "[④] 머리 · 이름 꼴에 '1막'이 있다")
	print("  INFO T450 막간 본문 %d · %d · %d자, 줄 %d" % [edict.interlude_text_kept.length(), edict.interlude_text_failed.length(), edict.interlude_text_declined.length(), edict.interlude_lines.size()])
	return "OK" if errs.is_empty() else " / ".join(errs)
