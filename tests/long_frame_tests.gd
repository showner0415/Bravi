extends RefCounted
## T416 · T418 · T419 · T420: 긴 틀(계획 092, 결정 2182~2185)의 막 표시 · 화면의 막 이름 · 막의 규칙 · 날 목록.
## 번호 밀림: 계획 문서의 T415 · T417 · T418이 이 파일에서는 T416 · T418 · T419다(T415는 계획 078b가 잡았다). 나중 묶음의 T416 · T419 · T420은 T417 · T420 · T421.
## 로드한 자원은 고치지 않는다(지은 장 · 사본만).

const Fixture := preload("res://tests/story_fixture.gd")
const SCHEDULE_PATH := "res://data/day_schedule.tres"

const THRESHOLDS_ZERO := {}
const DECLINED_ID := "abcdefghijklmnopqrstuvwx"


func list(_tree: SceneTree) -> Array:
	return [
		{"id": "T416", "name": "막 표시 · 장 끝 표시: 열림 · 해냄 · 다시 청함 · 돌려보냄 · 옛 저장의 채움 · 읽는 쪽은 그대로", "fn": t416_act_marks},
		{"id": "T418", "name": "화면의 막 이름: 1막은 옛 글 그대로 · 2막부터 'M막 K장'", "fn": t418_act_labels},
		{"id": "T419", "name": "막의 규칙: act_problems", "fn": t419_act_rules},
		{"id": "T420", "name": "날 목록(2182): 518칸 · loop_from 512 · 꼬리 60바퀴 · day_for가 옛 식과 같은 객체 · 서로 다른 날 파일 수 그대로", "fn": t420_day_list},
	]


func cleanup() -> void:
	pass


# ================================================================ 도우미

func _ok(errs: Array[String]) -> String:
	return "OK" if errs.is_empty() else ", ".join(errs)


func _expect(errs: Array[String], cond: bool, message: String) -> void:
	if not cond:
		errs.append(message)


func _count(flags: PackedStringArray, prefix: String) -> int:
	var n := 0
	for flag in flags:
		if flag.begins_with(prefix):
			n += 1
	return n


func _fixture(acts: Array[int], thresholds := {}) -> DaySchedule:
	return Fixture.with_acts(Fixture.schedule(DaySchedule.new(), thresholds), acts)


func _real_chapters() -> Array:
	var real := load(SCHEDULE_PATH) as DaySchedule
	return real.chapters


func _without_marks(flags: PackedStringArray) -> PackedStringArray:
	var out := PackedStringArray()
	for flag in flags:
		if not flag.begins_with(StoryLine.ACT_PREFIX) and not flag.begins_with(StoryLine.END_PREFIX):
			out.append(flag)
	return out


## 장 i(0부터)의 문을 열고 해냄으로 끝낸다.
func _walk_to(chapters: Array, count: int) -> PackedStringArray:
	var flags := PackedStringArray()
	var day := 1
	for i in count:
		flags = StoryLine.on_close(flags, chapters, day, 99)
		flags = StoryLine.on_settle(flags, chapters, (chapters[i] as StoryChapter).key_tale, true, day + 1)
		day += 2
	return flags


# ================================================================ T416

func t416_act_marks() -> String:
	var errs: Array[String] = []
	var chapters: Array = _fixture([1, 1, 1, 2, 2] as Array[int]).chapters

	# ① 1장이 열리면 story.act.1 하나, 2장이 열려도 둘이 되지 않는다.
	var opened := StoryLine.on_close(PackedStringArray(), chapters, 1, 99)
	_expect(errs, opened.has("story.act.1") and _count(opened, StoryLine.ACT_PREFIX) == 1, "[①] 1장이 열린 폐점에 story.act.1 하나가 아니다 %s" % str(opened))
	var kept1 := StoryLine.on_settle(opened, chapters, &"key1", true, 2)
	_expect(errs, _count(kept1, "story.done.ch1.") == 1 and kept1.has("story.end.ch1.kept"), "[③] 해냄에 done 표시와 story.end.ch1.kept가 없다 %s" % str(kept1))
	var second := StoryLine.on_close(kept1, chapters, 3, 99)
	_expect(errs, _count(second, StoryLine.ACT_PREFIX) == 1 and StoryLine.state(second, &"ch2")["state"] == StoryLine.OPEN, "[①] 2장이 열려도 막 표시는 하나여야 한다 %s" % str(second))

	# ② 4장이 열리면 story.act.2.
	var at4 := _walk_to(chapters, 3)
	_expect(errs, not at4.has("story.act.2"), "[②] 4장이 열리기 전에 story.act.2가 있다")
	var opened4 := StoryLine.on_close(at4, chapters, 20, 99)
	_expect(errs, StoryLine.state(opened4, &"ch4")["state"] == StoryLine.OPEN and opened4.has("story.act.2") and opened4.has("story.act.1"), "[②] 4장이 열린 폐점에 story.act.2가 없다 %s" % str(opened4))

	# ④ 5장(retry_limit 2): 다시 청하는 동안 story.end.ch5.* 없음, 마지막 짐에서 failed.
	var flags := StoryLine.on_close(_walk_to(chapters, 4), chapters, 40, 99)
	_expect(errs, StoryLine.state(flags, &"ch5")["state"] == StoryLine.OPEN, "[④] 5장이 안 열렸다")
	for losses in 2:
		flags = StoryLine.on_settle(flags, chapters, &"key5", false, 41 + losses)
		_expect(errs, StoryLine.state(flags, &"ch5")["state"] == StoryLine.OPEN and _count(flags, "story.end.ch5.") == 0, "[④] 다시 청함(%d번째 짐) 동안 장 끝 표시가 있다 %s" % [losses + 1, str(flags)])
	flags = StoryLine.on_settle(flags, chapters, &"key5", false, 50)
	_expect(errs, flags.has("story.end.ch5.failed"), "[④] 마지막 짐에 story.end.ch5.failed가 없다 %s" % str(flags))

	# ⑤ 돌려보냄으로 닫힌 열쇠 → declined.
	var declined := StoryLine.on_close(PackedStringArray(), chapters, 1, 99)
	declined.append("tale_closed.key1")
	declined = StoryLine.on_decline(declined, chapters, &"key1")
	_expect(errs, declined.has("story.end.ch1.declined"), "[⑤] story.end.ch1.declined가 없다 %s" % str(declined))

	# ⑥ 옛 저장: 문이 안 열리는 날에도 채워지고, 다시 불러도 같다.
	var blocked := _fixture([1, 1, 1, 2, 2] as Array[int], {"ch3": {"min_day": 99999}}).chapters
	var old := PackedStringArray(["story.done.ch1.5.kept.3", "story.open.ch2.9.base"])
	var filled := StoryLine.on_close(old, blocked, 6, 0)
	_expect(errs, _count(filled, "story.act.1") == 1 and _count(filled, "story.end.ch1.kept") == 1 and filled.size() == old.size() + 2, "[⑥] 옛 저장의 채움이 act.1 · end.ch1.kept 하나씩이 아니다 %s" % str(filled))
	var again := StoryLine.on_close(filled, blocked, 7, 0)
	_expect(errs, again == filled, "[⑥] 채운 flags를 다시 거쳐도 같아야 한다 %s" % str(again))

	# ⑦ 24자 id의 declined 표시 길이.
	_expect(errs, DECLINED_ID.length() == 24 and StoryLine.end_flag(DECLINED_ID, StoryLine.END_DECLINED).length() <= 64, "[⑦] 24자 id의 story.end.<id>.declined가 64자를 넘는다")

	# ⑧ 읽는 쪽은 표시를 보지 않는다.
	var marked := _walk_to(chapters, 4)
	var plain := _without_marks(marked)
	_expect(errs, marked.size() > plain.size(), "[⑧] 표시가 붙지 않았다")
	_expect(errs, StoryLine.tally(marked) == StoryLine.tally(plain) and StoryLine.finished(marked, chapters) == StoryLine.finished(plain, chapters), "[⑧] tally · finished가 표시에 따라 달라진다")
	for entry in chapters:
		var chapter := entry as StoryChapter
		_expect(errs, StoryLine.state(marked, chapter.id) == StoryLine.state(plain, chapter.id), "[⑧] %s의 state가 표시에 따라 달라진다" % chapter.id)
	_expect(errs, StoryLine.act_flag(2) == "story.act.2" and not "story.ending.kept".begins_with(StoryLine.END_PREFIX), "[⑧] act_flag · 접두의 꼴")
	return _ok(errs)


# ================================================================ T418

func t418_act_labels() -> String:
	var errs: Array[String] = []
	var real: Array = _real_chapters()
	_expect(errs, real.size() == 5, "[①] 실제 장이 다섯이 아니다")

	# ① 실제 장: 옛 글 그대로(목록이 있든 없든).
	for i in real.size():
		var want := " · 이야기 %d장" % (i + 1)
		_expect(errs, StoryText.chapter_tag(i, real) == want and StoryText.chapter_tag(i) == want, "[①] chapter_tag(%d)가 옛 글이 아니다" % i)

	# ② 실제 장으로 지은 글이 손으로 짠 옛 글과 글자까지 같다.
	for i in real.size():
		var chapter := real[i] as StoryChapter
		var n := i + 1
		var title := chapter.title
		var open_flags := PackedStringArray([StoryLine.open_flag(String(chapter.id), 10, "base")])
		_expect(errs, StoryText.title_name(open_flags, real) == " · 이야기 %d장 「%s」" % [n, title], "[②] title_name %d" % n)
		var card := StoryText.closing_card(open_flags, real, 5, 0, {})
		_expect(errs, str(card.get("head", "")) == "이야기 — %d장 「%s」" % [n, title], "[②] head %d" % n)
		_expect(errs, str(card.get("body", "")) == "10일차에 %d장의 손님이 온다" % n, "[②] 기다림 ①(첫날 전) %d: %s" % [n, str(card.get("body", ""))])
		var now_card := StoryText.closing_card(open_flags, real, 12, 0, {})
		_expect(errs, str(now_card.get("body", "")) == "%d장 — 그 손님을 기다린다" % n, "[②] 기다림 ③(지금) %d: %s" % [n, str(now_card.get("body", ""))])
		var back_flags := open_flags.duplicate()
		back_flags.append("tale_later.%s.14" % chapter.key_tale)
		var back_card := StoryText.closing_card(back_flags, real, 12, 0, {})
		_expect(errs, str(back_card.get("body", "")) == "%d장의 손님이 14일차에 다시 온다" % n, "[②] 기다림 ②(다시 옴) %d: %s" % [n, str(back_card.get("body", ""))])
		if i + 1 < real.size():
			var next_chapter := real[i + 1] as StoryChapter
			var prior_flags := PackedStringArray([StoryLine.done_flag(String(chapter.id), 10, "kept", 3), StoryLine.open_flag(String(next_chapter.id), 20, "base")])
			var prior_card := StoryText.closing_card(prior_flags, real, 19, 0, {"story_ended": {"chapter": String(chapter.id), "end": "kept"}})
			_expect(errs, str(prior_card.get("prior_head", "")) == "%d장 「%s」" % [n, title], "[②] prior_head %d: %s" % [n, str(prior_card.get("prior_head", ""))])

	# ③ fixture [1, 1, 1, 2, 2].
	var chapters: Array = _fixture([1, 1, 1, 2, 2] as Array[int]).chapters
	var want_labels := ["1장", "2장", "3장", "2막 1장", "2막 2장"]
	for i in chapters.size():
		_expect(errs, StoryText.chapter_label(chapters, i) == want_labels[i], "[③] chapter_label(%d) = %s" % [i, StoryText.chapter_label(chapters, i)])
	_expect(errs, StoryText.chapter_tag(3, chapters) == " · 이야기 2막 1장" and StoryText.chapter_tag(2, chapters) == " · 이야기 3장", "[③] chapter_tag")
	var open4 := PackedStringArray([StoryLine.open_flag("ch4", 10, "base")])
	var card4 := StoryText.closing_card(open4, chapters, 5, 0, {})
	_expect(errs, str(card4.get("head", "")) == "이야기 — 2막 1장 「시험 4장」", "[③] closing_card의 머리 %s" % str(card4.get("head", "")))
	_expect(errs, StoryText.title_name(open4, chapters) == " · 이야기 2막 1장 「시험 4장」", "[③] title_name %s" % StoryText.title_name(open4, chapters))
	return _ok(errs)


# ================================================================ T419

func t419_act_rules() -> String:
	var errs: Array[String] = []
	var real: Array = _real_chapters()
	_expect(errs, StoryLine.act_problems(real).is_empty(), "[①] 실제 일정 act_problems가 비지 않다 %s" % str(StoryLine.act_problems(real)))
	for entry in real:
		_expect(errs, (entry as StoryChapter).act == 1, "[①] 실제 장 %s의 act가 1이 아니다" % (entry as StoryChapter).id)
	_expect(errs, StoryLine.act_problems(_fixture([1, 1, 1, 2, 2] as Array[int]).chapters).is_empty(), "[②] 맞는 막 표가 문제로 나온다")
	var bad := {
		"첫 장 2": [2, 2, 2, 2, 2] as Array[int],
		"줄어듦": [1, 2, 1, 2, 2] as Array[int],
		"건너뜀": [1, 3, 3, 3, 3] as Array[int],
		"0": [0, 1, 1, 1, 1] as Array[int],
	}
	for key in bad:
		var problems := StoryLine.act_problems(_fixture(bad[key]).chapters)
		_expect(errs, problems.size() >= 1, "[③] '%s'가 문제로 나오지 않는다" % key)
	return _ok(errs)


# ================================================================ T420

func t420_day_list() -> String:
	var errs: Array[String] = []
	var real := load(SCHEDULE_PATH) as DaySchedule
	_expect(errs, real.days.size() == 518 and real.loop_from == 512, "[①] 날 %d · loop_from %d (기대 518 · 512)" % [real.days.size(), real.loop_from])
	if real.days.size() != 518:
		return _ok(errs)
	for i in real.days.size():
		_expect(errs, real.days[i] != null, "[①] %d번째 칸이 비었다" % (i + 1))
	# ② 91번째부터 꼬리 일곱의 되풀이
	for k in 427:
		var want := "res://data/days/tail_%d.tres" % (k % 7 + 1)
		_expect(errs, real.days[91 + k].resource_path == want, "[②] %d번째 칸이 %s가 아니다(%s)" % [92 + k, want, real.days[91 + k].resource_path])
	# ③ 옛 식(날 98 · loop_from 92)과 같은 객체
	for n in range(1, 1101):
		var old_index := n - 1 if n <= 98 else 91 + posmod(n - 92, 7)
		_expect(errs, real.day_for(n) == real.days[old_index], "[③] %d일차가 옛 식의 하루와 다른 객체다" % n)
	# ④ 서로 다른 날 파일 수는 1~98번째의 것과 같다(꼬리 일곱 + 제 파일)
	var used_all := {}
	for day in real.days:
		used_all[day.resource_path] = true
	var used_old := {}
	for i in 98:
		used_old[real.days[i].resource_path] = true
	_expect(errs, used_all.size() == used_old.size(), "[④] 서로 다른 날 파일 %d (기대 %d)" % [used_all.size(), used_old.size()])
	return _ok(errs)
