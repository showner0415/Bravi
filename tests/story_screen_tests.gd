extends RefCounted
## T240~: 이야기의 화면(계획 065a). T240은 StoryText의 순수 함수, T241은 시험용 글을 얹은 일정의 DayState 읽기(화면 0줄).
## 글은 tests/story_fixture.gd의 with_texts가 채운 자리표시 글이다. 기대 글이 비어 있으면 빈 글끼리 견주어 늘 통과하므로 먼저 비지 않음을 단언한다.

const Text := preload("res://scripts/story/story_text.gd")
const Fixture := preload("res://tests/story_fixture.gd")
const Line := preload("res://scripts/story/story_line.gd")
const Session := preload("res://scripts/game_session.gd")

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
		_base_schedule = load(Session.SCHEDULE_PATH) as DaySchedule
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
	return Text.CARD_HEAD_FMT % [number, chapter.title]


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
	var base := _base()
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
