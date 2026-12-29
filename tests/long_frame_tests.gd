extends RefCounted
## T416 · T417 · T418 · T419 · T420 · T421: 긴 틀(계획 092, 결정 2182~2188)의 막 표시 · 늦게 찬 막 표시 · 화면의 막 이름 · 막의 규칙 · 날 목록 · 걷기의 새 줄과 표시 모으기.
## 번호 밀림: 계획 문서의 T415 · T417 · T418이 이 파일에서는 T416 · T418 · T419다(T415는 계획 078b가 잡았다). 나중 묶음의 T416 · T419 · T420은 T417 · T420 · T421.
const Walk := preload("res://tests/story_walk.gd")
## 로드한 자원은 고치지 않는다(지은 장 · 사본만).

const Fixture := preload("res://tests/story_fixture.gd")
const Tables := preload("res://tests/story_tables.gd")
const SCHEDULE_PATH := "res://data/day_schedule.tres"

const THRESHOLDS_ZERO := {}
const DECLINED_ID := "abcdefghijklmnopqrstuvwx"


func list(_tree: SceneTree) -> Array:
	return [
		{"id": "T416", "name": "막 표시 · 장 끝 표시: 열림 · 해냄 · 다시 청함 · 돌려보냄 · 옛 저장의 채움 · 읽는 쪽은 그대로", "fn": t416_act_marks},
		{"id": "T417", "name": "늦게 찬 막 표시(2165): 표시 전엔 못 한 이야기로 적고 · 찬 뒤 다시 서고 · 마감 뒤엔 안 서고 · excluded 표시가 든 날은 적지 않는다", "fn": t417_late_act_mark},
		{"id": "T418", "name": "화면의 막 이름: 1막은 옛 글 그대로 · 2막부터 'M막 K장'", "fn": t418_act_labels},
		{"id": "T419", "name": "막의 규칙: act_problems", "fn": t419_act_rules},
		{"id": "T420", "name": "날 목록(2182): 518칸 · loop_from 512 · 92~98번째 tail_bK · 99~138번째 tail_cK · 139~518번째 tail_dK(둘 다 머리 날 파일은 건너뜀) · day_for가 1~98일차는 옛 식, 99일차부터는 새 식과 같은 객체 · 서로 다른 날 파일 = 1~98번째 + tail_c1~7 · tail_d1~7 + 99번째 뒤 머리 날", "fn": t420_day_list},
		{"id": "T421", "name": "걷기의 새 줄(2187)과 표시 모으기(2188): bandact_lines · ratio_lines(long) · story_mark_flags", "fn": t421_walk_lines},
		{"id": "T452", "name": "2막 걷기의 길(098 2775): act2_schedule · 새는지 재기의 매듭 · act2_gates_table · actslot_lines", "fn": t452_act2_walk},
		{"id": "T430", "name": "걷기의 상대 줄(081 2318): walkfoe 창 자르기 · 차례 · `-` 셈 · 빈 front · walkfoeweek 7일 창 · walkfoesum · 99-198 창 · walkfoeweek2 · walkratio2 · walkgap2 · 125-175 창 · 30일 창(113)", "fn": t430_walk_foe_lines},
		{"id": "T480", "name": "걷기 도구 only11(129 3172): 11장만 남긴 사본 · 이야기 하나 · ELEVEN_HANDS · 한도 19일 9번 · frame_summary 끝 칸 ch11 · ch11limit", "fn": t480_only11_walk},
		{"id": "T482", "name": "3막 걷기의 길(200 3227): act3_schedule · 새는지 재기의 매듭 · act3_gates_table · bandfinal_lines", "fn": t482_act3_walk},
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


# ================================================================ T417

func t417_late_act_mark() -> String:
	var errs: Array[String] = []
	var real := load(SCHEDULE_PATH) as DaySchedule
	var tale := Fixture.act_tale(&"tact", 20, 40, PackedStringArray(["story.act.2"]))
	var tales: Array = [tale]

	# ① 20일차: 표시 없음 → 줄에 안 서고, 폐점에 못 한 이야기로 적힌다.
	var plain := PackedStringArray()
	var built20 := TaleLine.build(real.day_for(20), tales, plain, 20, 3, 1)
	_expect(errs, not (built20["returned"] as PackedStringArray).has("tact") and not (built20["data"] as DayData).commissions.has(tale.commission), "[①] 표시 전인데 tact가 줄에 섰다")
	var closed20 := TaleLine.on_close(plain, tales, [], 20)
	_expect(errs, closed20.has("tale_missed.tact"), "[①] 20일차 폐점이 tale_missed.tact를 적지 않았다 %s" % str(closed20))

	# ② 25일차: 표시가 차 있다 → 다시 서고 줄의 둘째 자리다.
	var late := PackedStringArray(["story.act.2", "tale_missed.tact"])
	var built25 := TaleLine.build(real.day_for(25), tales, late, 25, 3, 1)
	_expect(errs, (built25["returned"] as PackedStringArray).has("tact"), "[②] 25일차에 tact가 다시 서지 않았다")
	var line25: Array[Commission] = (built25["data"] as DayData).commissions
	_expect(errs, line25.size() > 1 and line25[1] == tale.commission, "[②] tact가 줄의 둘째 자리가 아니다")

	# ③ 41일차: 마감(until_day 40)이 지났다.
	var built41 := TaleLine.build(real.day_for(41), tales, late, 41, 3, 1)
	_expect(errs, not (built41["returned"] as PackedStringArray).has("tact") and not (built41["data"] as DayData).commissions.has(tale.commission), "[③] 마감 뒤(41일차)에 tact가 섰다")

	# ④ excluded_flags가 표시인 이야기: 표시가 든 날의 폐점은 못 한 것으로 적지 않는다(대조: excluded가 없으면 적는다).
	var open_act := PackedStringArray(["story.act.2"])
	var control := TaleLine.on_close(open_act, tales, [], 20)
	_expect(errs, control.has("tale_missed.tact"), "[④] 대조(excluded 없음)에서 tale_missed.tact가 없다")
	var barred := Fixture.act_tale(&"tact", 20, 40, PackedStringArray())
	barred.commission.excluded_flags = PackedStringArray(["story.act.2"])
	var closed := TaleLine.on_close(open_act, [barred], [], 20)
	_expect(errs, not closed.has("tale_missed.tact"), "[④] excluded 표시가 든 날에 tale_missed.tact를 적었다")
	return _ok(errs)


# ================================================================ T418

func t418_act_labels() -> String:
	var errs: Array[String] = []
	var real: Array = _real_chapters()
	_expect(errs, real.size() == 13, "[①] 실제 장이 열셋이 아니다")

	# ① 실제 장: 1막(act <= 1)의 앞 다섯은 옛 글 그대로(목록이 있든 없든), 2막의 첫 장(circuit)은 "2막 1장".
	for i in real.size():
		if (real[i] as StoryChapter).act > 1:
			continue
		var want := " · 이야기 %d장" % (i + 1)
		_expect(errs, StoryText.chapter_tag(i, real) == want and StoryText.chapter_tag(i) == want, "[①] chapter_tag(%d)가 옛 글이 아니다" % i)
	_expect(errs, StoryText.chapter_tag(5, real) == " · 이야기 2막 1장", "[①] circuit의 chapter_tag %s" % StoryText.chapter_tag(5, real))
	_expect(errs, StoryText.chapter_tag(6, real) == " · 이야기 2막 2장", "[①] purse의 chapter_tag %s" % StoryText.chapter_tag(6, real))
	_expect(errs, StoryText.chapter_tag(7, real) == " · 이야기 2막 3장", "[①] league의 chapter_tag %s" % StoryText.chapter_tag(7, real))
	_expect(errs, StoryText.chapter_tag(8, real) == " · 이야기 2막 4장", "[①] rite의 chapter_tag %s" % StoryText.chapter_tag(8, real))
	_expect(errs, StoryText.chapter_tag(9, real) == " · 이야기 2막 5장", "[①] draft의 chapter_tag %s" % StoryText.chapter_tag(9, real))
	_expect(errs, StoryText.chapter_tag(10, real) == " · 이야기 2막 6장", "[①] unended의 chapter_tag %s" % StoryText.chapter_tag(10, real))
	_expect(errs, StoryText.chapter_tag(11, real) == " · 이야기 3막 1장", "[①] posted의 chapter_tag %s" % StoryText.chapter_tag(11, real))
	_expect(errs, StoryText.chapter_tag(12, real) == " · 이야기 3막 2장", "[①] signs의 chapter_tag %s" % StoryText.chapter_tag(12, real))

	# ② 실제 장(1막)으로 지은 글이 손으로 짠 옛 글과 글자까지 같다.
	for i in real.size():
		if (real[i] as StoryChapter).act > 1:
			continue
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
		if i + 1 < real.size() and (real[i + 1] as StoryChapter).act <= 1:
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
		var want_act := 3 if String((entry as StoryChapter).id) in ["posted", "signs"] else (2 if String((entry as StoryChapter).id) in ["circuit", "purse", "league", "rite", "draft", "unended"] else 1)
		_expect(errs, (entry as StoryChapter).act == want_act, "[①] 실제 장 %s의 act가 %d이 아니다" % [(entry as StoryChapter).id, want_act])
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
	# ② 92~518번째는 머리 날 파일이 아니면 92~98번째 tail_bK · 99번째부터 tail_cK · 139번째부터 tail_dK · 250번째부터 tail_eK(결정 2816 · 2862 · 2973 —95일차 머리 날 파일이 서 옛 되풀이 기대가 없다)
	for n in range(92, 519):
		var got_path: String = real.days[n - 1].resource_path
		if got_path.get_file().begins_with("day_"):
			continue
		var want := "res://data/days/%s%d.tres" % ["tail_e" if n >= Tables.TAIL_E_FROM else ("tail_d" if n >= Tables.TAIL_D_FROM else ("tail_c" if n >= Tables.TAIL_C_FROM else "tail_b")), (n - 15) % 7 + 1]
		_expect(errs, got_path == want, "[②] %d번째 칸이 %s가 아니다(%s)" % [n, want, got_path])
	# ⑤ 15~98번째 칸 중 머리 날 파일이 아닌 칸은 TAIL_B_FROM 앞이면 tail_K, 그날부터는 tail_bK(결정 2558)
	for n in range(15, 99):
		var path: String = real.days[n - 1].resource_path
		if path.get_file().begins_with("day_"):
			continue
		var want_tail := "res://data/days/%s%d.tres" % ["tail_b" if n >= Tables.TAIL_B_FROM else "tail_", (n - 15) % 7 + 1]
		_expect(errs, path == want_tail, "[⑤] %d번째 칸이 %s가 아니다(%s)" % [n, want_tail, path])
	# ③ 1~98일차는 옛 식(날 98 · loop_from 92)과, 99일차부터는 새 식(99~518 = n번째, 그 뒤 = 512 + posmod(n − 512, 7)번째)과 같은 객체
	for n in range(1, 99):
		var old_index := n - 1
		_expect(errs, real.day_for(n) == real.days[old_index], "[③] %d일차가 옛 식의 하루와 다른 객체다" % n)
	for n in range(99, 1101):
		var new_index := n - 1 if n <= 518 else 511 + posmod(n - 512, 7)
		_expect(errs, real.day_for(n) == real.days[new_index], "[③] %d일차가 새 식의 하루와 다른 객체다" % n)
	# ④ 서로 다른 날 파일 = 1~98번째의 것 + tail_c1~7 · tail_d1~7 + 99번째 뒤의 머리 날 파일(day_)
	var used_all := {}
	for day in real.days:
		used_all[day.resource_path] = true
	var used_want := {}
	for i in 98:
		used_want[real.days[i].resource_path] = true
	for k in range(1, 8):
		used_want["res://data/days/tail_c%d.tres" % k] = true
		used_want["res://data/days/tail_d%d.tres" % k] = true
		used_want["res://data/days/tail_e%d.tres" % k] = true
	for i in range(98, real.days.size()):
		var later: String = real.days[i].resource_path
		if later.get_file().begins_with("day_"):
			used_want[later] = true
	_expect(errs, used_all.size() == used_want.size(), "[④] 서로 다른 날 파일 %d (기대 %d)" % [used_all.size(), used_want.size()])
	for path in used_all:
		_expect(errs, used_want.has(path), "[④] 기대 밖의 날 파일 %s" % path)
	return _ok(errs)


# ================================================================ T430

func t430_walk_foe_lines() -> String:
	var errs: Array[String] = []
	# 34일 · 앞 셋은 날 1 · 16 · 17 · 19 · 20만 있고 나머지는 빈 front. fought는 앞 셋의 칸 수와 같게 맞춘다.
	var fronts := {1: "a/x/1|b/y/1", 16: "a/x/1|b/-/1", 17: "a/x/1|c/y/2|d/y/1", 19: "a/-/1", 20: "a/x/1"}
	var rows: Array[Dictionary] = []
	for day in range(1, 35):
		var front: String = fronts.get(day, "")
		var slots := 0 if front == "" else front.split("|").size()
		rows.append({"day": day, "made": 0, "fought": slots, "front": front})
	var no_summary: Array[Dictionary] = []

	# ① 창 자르기(15-34만) · 차례(수 큰 순, 같으면 이름 순 — "-"가 "y"보다 앞) · "-" 셈 · 빈 front는 안 셈
	var foe := Walk.foe_lines("h", rows, no_summary)
	var want_foe := PackedStringArray(["walkfoe,h,15-34,x,3", "walkfoe,h,15-34,-,2", "walkfoe,h,15-34,y,2"])
	_expect(errs, foe == want_foe, "[①] walkfoe 줄이 기대와 다르다: %s" % str(foe))

	# ② 엔딩 20일이면 1-end 창이 서고 15-34는 열흘 미만이라 빠진다
	var ended: Array[Dictionary] = [{"end_day": 20}]
	var foe_end := Walk.foe_lines("h", rows, ended)
	var want_end := PackedStringArray(["walkfoe,h,1-end,x,4", "walkfoe,h,1-end,y,3", "walkfoe,h,1-end,-,2"])
	_expect(errs, foe_end == want_end, "[②] 엔딩 창 줄이 기대와 다르다: %s" % str(foe_end))

	# ③ 7일 미끄럼 창: 하루에 y가 둘이어도 하루, 같으면 이른 창
	var week := Walk.foe_week_lines("h", rows, no_summary)
	var want_week := PackedStringArray(["walkfoeweek,h,-,2,13", "walkfoeweek,h,x,3,14", "walkfoeweek,h,y,1,1"])
	_expect(errs, week == want_week, "[③] walkfoeweek 줄이 기대와 다르다: %s" % str(week))

	# ④ 합 검산: 같으면 SAME, 합을 틀리게 손대면 DIFF
	var ratio := Walk.ratio_lines("h", rows, no_summary)
	var sum_same := Walk.foe_sum_lines("h", foe, ratio)
	_expect(errs, sum_same == PackedStringArray(["walkfoesum,h,15-34,7,7,SAME"]), "[④] SAME 줄이 기대와 다르다: %s" % str(sum_same))
	var bent := PackedStringArray(foe)
	bent[0] = "walkfoe,h,15-34,x,4"
	var sum_diff := Walk.foe_sum_lines("h", bent, ratio)
	_expect(errs, sum_diff == PackedStringArray(["walkfoesum,h,15-34,8,7,DIFF"]), "[④] DIFF 줄이 기대와 다르다: %s" % str(sum_diff))
	var sum_end := Walk.foe_sum_lines("h", foe_end, Walk.ratio_lines("h", rows, ended))
	_expect(errs, sum_end == PackedStringArray(["walkfoesum,h,1-end,9,9,SAME"]), "[④] 엔딩 창 합 줄이 기대와 다르다: %s" % str(sum_end))

	# ⑤ 99-198 창(2822): 200일 줄에서 엔딩 60으로 잘리지 않고 찍힘, 199일의 x는 안 셈, 34일 줄에는 없음
	var long_fronts := {60: "a/x/1", 100: "a/x/1", 101: "a/x/1", 103: "a/x/1", 104: "a/x/1", 105: "a/y/1|b/y/1", 120: "a/x/1", 121: "a/x/1", 122: "a/x/1", 123: "a/x/1", 124: "a/x/1", 199: "a/x/1"}
	var long_rows: Array[Dictionary] = []
	for day in range(1, 201):
		long_rows.append({"day": day, "made": 0, "fought": 0, "front": long_fronts.get(day, "")})
	var cut60: Array[Dictionary] = [{"end_day": 60}]
	var want_win := PackedStringArray(["walkfoe,h,99-198,x,9", "walkfoe,h,99-198,y,2"])
	for summary in [no_summary, cut60]:
		var win_lines := PackedStringArray()
		for line in Walk.foe_lines("h", long_rows, summary):
			if line.contains(",99-198,"):
				win_lines.append(line)
		_expect(errs, win_lines == want_win, "[⑤] 99-198 창 줄이 기대와 다르다: %s" % str(win_lines))
	for line in foe:
		_expect(errs, not line.contains(",99-198,"), "[⑤] 34일 줄에 99-198 창이 찍혔다: %s" % line)

	# ⑥ walkfoeweek2: x는 120~124 닷새를 처음 품는 창 118(99~105의 넷보다 큼), y는 하루로 99에서 시작, 198 앞에서 끝나는 줄은 0줄
	var week2 := Walk.foe_week_window_lines("h", long_rows, 99, 198)
	var want_week2 := PackedStringArray(["walkfoeweek2,h,x,5,118", "walkfoeweek2,h,y,1,99"])
	_expect(errs, week2 == want_week2, "[⑥] walkfoeweek2 줄이 기대와 다르다: %s" % str(week2))
	var short_rows: Array[Dictionary] = []
	for row in long_rows:
		if int(row["day"]) <= 150:
			short_rows.append(row)
	_expect(errs, Walk.foe_week_window_lines("h", short_rows, 99, 198).is_empty(), "[⑥] 198 앞에서 끝나는 줄에 walkfoeweek2가 찍혔다")
	# ⑥b 3막 창(204 3269): kind 인자는 줄 머리만 바꾼다 · 250-349 walkfoe는 349 앞에서 끝나면 0줄, 엔딩으로 안 잘림
	var week3 := Walk.foe_week_window_lines("h", long_rows, 99, 198, "walkfoeweek3")
	var want_week3 := PackedStringArray(["walkfoeweek3,h,x,5,118", "walkfoeweek3,h,y,1,99"])
	_expect(errs, week3 == want_week3, "[⑥b] walkfoeweek3 줄이 기대와 다르다: %s" % str(week3))
	var act3_fronts := {250: "a/x/1", 251: "a/x/1", 252: "a/y/1", 349: "a/x/1", 350: "a/x/1"}
	var act3_rows: Array[Dictionary] = []
	for act3_day in range(1, 351):
		act3_rows.append({"day": act3_day, "made": 0, "fought": 0, "front": act3_fronts.get(act3_day, "")})
	var want_act3 := PackedStringArray(["walkfoe,h,250-349,x,3", "walkfoe,h,250-349,y,1"])
	for summary3 in [no_summary, cut60]:
		var act3_lines := PackedStringArray()
		for line in Walk.foe_lines("h", act3_rows, summary3):
			if line.contains(",250-349,"):
				act3_lines.append(line)
		_expect(errs, act3_lines == want_act3, "[⑥b] 250-349 창 줄이 기대와 다르다: %s" % str(act3_lines))
	for line in Walk.foe_lines("h", long_rows, no_summary):
		_expect(errs, not line.contains(",250-349,"), "[⑥b] 200일 줄에 250-349 창이 찍혔다: %s" % line)
	# ⑦ walkratio2 · walkgap2(106 2863): 창 88-135 안에서 93~96일차만 못 짠 날 — 44/48 = 92, 최대 연속 4(93부터), 135 앞에서 끝나는 줄은 0줄
	var act2_rows: Array[Dictionary] = []
	for act2_day in range(80, 141):
		act2_rows.append({"day": act2_day, "made": 0 if act2_day >= 93 and act2_day <= 96 else 1, "fought": 1, "front": ""})
	var want_act2 := PackedStringArray(["walkratio2,h,88-135,44,48,92", "walkgap2,h,88-135,4,93"])
	_expect(errs, Walk.act2_window_lines("h", act2_rows) == want_act2, "[⑦] walkratio2 · walkgap2 줄이 기대와 다르다: %s" % str(Walk.act2_window_lines("h", act2_rows)))
	var act2_short: Array[Dictionary] = []
	for row in act2_rows:
		if int(row["day"]) <= 130:
			act2_short.append(row)
	_expect(errs, Walk.act2_window_lines("h", act2_short).is_empty(), "[⑦] 135 앞에서 끝나는 줄에 walkratio2 · walkgap2가 찍혔다")
	var full_rows: Array[Dictionary] = []
	for full_day in range(80, 181):
		full_rows.append({"day": full_day, "made": 1, "fought": 1, "front": ""})
	var want_full := PackedStringArray(["walkratio2,h,88-135,48,48,100", "walkgap2,h,88-135,0,0", "walkratio2,h,125-175,51,51,100", "walkgap2,h,125-175,0,0"])
	_expect(errs, Walk.act2_window_lines("h", full_rows) == want_full, "[⑦] 125-175 창 줄이 기대와 다르다: %s" % str(Walk.act2_window_lines("h", full_rows)))
	var want_ratio := PackedStringArray(["walkratio2,h,91-120,30,30,100", "walkgap2,h,91-120,0,0", "walkratio2,h,121-150,30,30,100", "walkgap2,h,121-150,0,0", "walkratio2,h,151-180,30,30,100", "walkgap2,h,151-180,0,0"])
	_expect(errs, Walk.act2_window_lines("h", full_rows, Walk.ACT2_RATIO_WINDOWS) == want_ratio, "[⑧] 30일 창 줄이 기대와 다르다")
	return _ok(errs)


# ================================================================ T421

func _chapter_of(id: String, act: int) -> StoryChapter:
	var chapter := StoryChapter.new()
	chapter.id = StringName(id)
	chapter.act = act
	return chapter


func _summary_row(id: String, first: int, end_day: int) -> Dictionary:
	return {"id": id, "first": first, "end": "kept" if end_day > 0 else "open", "end_day": end_day, "stood": 0, "lost": 0, "all_but": 0}


func _commission_with(requires: PackedStringArray, excluded: PackedStringArray) -> Commission:
	var commission := Commission.new()
	commission.requires_flags = requires
	commission.excluded_flags = excluded
	return commission


func t421_walk_lines() -> String:
	var errs: Array[String] = []

	# ① bandact_lines: 막 1의 장 둘 · 막 2의 장 둘.
	var chapters: Array = [_chapter_of("a", 1), _chapter_of("b", 1), _chapter_of("c", 2), _chapter_of("d", 2)]
	var ok_rows: Array[Dictionary] = [_summary_row("a", 5, 30), _summary_row("b", 40, 62), _summary_row("c", 80, 150), _summary_row("d", 160, 230)]
	var lines := Walk.bandact_lines("always", ok_rows, chapters)
	var want_ok := PackedStringArray(["bandact,always,1,b,62,60-66,OK", "bandact,always,2,c,80,78-86,OK", "bandact,always,2,d,230,220-240,OK"])
	_expect(errs, lines == want_ok, "[①] always 줄이 기대와 다르다: %s" % str(lines))
	var bad_rows: Array[Dictionary] = [_summary_row("a", 5, 30), _summary_row("b", 40, 70), _summary_row("c", 70, 150), _summary_row("d", 160, 0)]
	var bad := Walk.bandact_lines("always", bad_rows, chapters)
	var want_bad := PackedStringArray(["bandact,always,1,b,70,60-66,LATE", "bandact,always,2,c,70,78-86,EARLY", "bandact,always,2,d,0,220-240,NEVER"])
	_expect(errs, bad == want_bad, "[①] EARLY · LATE · NEVER 줄이 기대와 다르다: %s" % str(bad))
	_expect(errs, Walk.bandact_lines("calm", ok_rows, chapters).is_empty(), "[①] 띠가 없는 손에 줄이 있다")
	var no_rows: Array[Dictionary] = []
	_expect(errs, Walk.bandact_lines("always", no_rows, []).is_empty(), "[①] 장이 없는 걷기에 줄이 있다")
	var one_act: Array = [_chapter_of("a", 1), _chapter_of("b", 1)]
	var one_rows: Array[Dictionary] = [_summary_row("a", 5, 30), _summary_row("b", 40, 62)]
	_expect(errs, Walk.bandact_lines("always", one_rows, one_act).size() == 1, "[①] 1막뿐인 일정은 1막 끝 한 줄이어야 한다")

	# ② ratio_lines(…, true): 1일차부터 30일 창이 더해지고, false는 옛 줄과 같다.
	var rows: Array[Dictionary] = []
	for day in range(1, 41):
		rows.append({"day": day, "made": 1, "fought": 2})
	var no_summary: Array[Dictionary] = []
	var old_lines := Walk.ratio_lines("x", rows, no_summary)
	_expect(errs, old_lines == Walk.ratio_lines("x", rows, no_summary, false), "[②] long 거짓이 옛 줄과 다르다")
	_expect(errs, old_lines == PackedStringArray(["walkratio,x,15-34,20,40,50"]), "[②] 옛 줄이 기대와 다르다: %s" % str(old_lines))
	var long_lines := Walk.ratio_lines("x", rows, no_summary, true)
	_expect(errs, long_lines == PackedStringArray(["walkratio,x,15-34,20,40,50", "walkratio,x,1-30,30,60,50"]), "[②] long 줄이 기대와 다르다: %s" % str(long_lines))
	# ②b act_ratio_lines(3197): 끝난 2막만 줄, 끝나지 않은 막은 없음. 요약 줄에 "act"를 넣어야 한다.
	var act_done := _summary_row("c", 10, 30)
	act_done["act"] = 2
	var act_open := _summary_row("d", 31, 0)
	act_open["act"] = 3
	var act_summary: Array[Dictionary] = [_summary_row("a", 1, 9), act_done, act_open]
	_expect(errs, Walk.act_ratio_lines("x", rows, act_summary) == PackedStringArray(["walkratioact,x,2,10-30,21,42,50"]), "[②b] 막 2 줄이 기대와 다르다: %s" % str(Walk.act_ratio_lines("x", rows, act_summary)))
	act_done["end_day"] = 0
	_expect(errs, Walk.act_ratio_lines("x", rows, act_summary).is_empty(), "[②b] 끝나지 않은 막에 줄이 있다")

	# ③ story_mark_flags: 막 · 장 끝 표시만, 정렬, 겹침 없음.
	var commissions: Array = [
		_commission_with(PackedStringArray(["story.act.2"]), PackedStringArray()),
		_commission_with(PackedStringArray(), PackedStringArray(["story.end.ch1.kept"])),
		_commission_with(PackedStringArray(["knot.x"]), PackedStringArray()),
		_commission_with(PackedStringArray(["story.act.2"]), PackedStringArray()),
	]
	var marks := Fixture.story_mark_flags(commissions, [], [])
	_expect(errs, marks == PackedStringArray(["story.act.2", "story.end.ch1.kept"]), "[③] 표시 둘이 아니다: %s" % str(marks))
	var tale := Fixture.act_tale(&"tmark", 5, 0, PackedStringArray(["story.act.3"]))
	var item := StoryNews.new()
	item.excluded_flags = PackedStringArray(["story.end.x.failed"])
	var all_marks := Fixture.story_mark_flags(commissions, [tale], [item])
	_expect(errs, all_marks == PackedStringArray(["story.act.2", "story.act.3", "story.end.ch1.kept", "story.end.x.failed"]), "[③] 이야기 · 소식의 표시가 모이지 않았다: %s" % str(all_marks))

	# ④ 실제 데이터의 표시는 088b의 1막 끝 사본(2657)이 쓰는 5장 끝 표시 셋 + 098 2758의 막간 손님 판 `story.act.2` + 103 2827의 6장 해냄 표시 + 120c 3136의 2장 해냄 표시(코르넬리아 소식 둘) + 130의 11장 unended 끝 표시 셋 + 200 3229의 2막 막간 손님 판 `story.act.3` + 205 3273의 10장 해냄 표시 + 207 3302의 12장 뒤 소식 둘이 쓰는 10장 · 12장 끝 표시 셋.
	var real := load(SCHEDULE_PATH) as DaySchedule
	var real_marks := Fixture.story_mark_flags(CommissionLibrary.load_tree("res://data/commissions/"), real.tales, real.news)
	_expect(errs, real_marks == PackedStringArray(["story.act.2", "story.act.3", "story.end.circuit.kept", "story.end.draft.declined", "story.end.draft.failed", "story.end.draft.kept", "story.end.edict.declined", "story.end.edict.failed", "story.end.edict.kept", "story.end.hearing.kept", "story.end.posted.declined", "story.end.rite.declined", "story.end.rite.failed", "story.end.rite.kept", "story.end.unended.declined", "story.end.unended.failed", "story.end.unended.kept"]), "[④] 실제 데이터의 막 · 장 끝 표시가 기대와 다르다: %s" % str(real_marks))
	return _ok(errs)


# ================================================================ T452

func _act2_row(day: int, states: String, returned: Array) -> Dictionary:
	return {"day": day, "frame": {"states": states, "returned": returned}}


func t452_act2_walk() -> String:
	var errs: Array[String] = []
	var real := load(SCHEDULE_PATH) as DaySchedule
	var real_chapters := real.chapters.size()
	var real_tales := real.tales.size()
	var no_errs: Array[String] = []
	# 2811: 실제 2막 장이 k개면 시험용 ch6~ 앞의 k개는 붙지 않는다.
	var k := 0
	for real_chapter in real.chapters:
		if int(real_chapter.act) >= 2:
			k += 1
	var extra := maxi(0, 6 - k)

	# ① 실제 장(같은 객체) 뒤에 시험용 여섯 − k, 문 칸은 ACT2_GATES.
	var built := Walk.act2_schedule(real, false, "", no_errs)
	_expect(errs, no_errs.is_empty(), "[①] 빈 명세에 오류가 났다: %s" % str(no_errs))
	_expect(errs, built.chapters.size() == real_chapters + extra, "[①] 장이 %d이 아니다(%d)" % [real_chapters + extra, built.chapters.size()])
	for i in real_chapters:
		_expect(errs, built.chapters[i] == real.chapters[i], "[①] 실제 장 %d이 같은 객체가 아니다" % i)
	for i in extra:
		var chapter: StoryChapter = built.chapters[real_chapters + i]
		var gate: Array = Walk.ACT2_GATES[String(chapter.id)]
		_expect(errs, chapter.act == 2, "[①] %s의 막이 2가 아니다" % chapter.id)
		_expect(errs, [chapter.min_reputation, chapter.min_done, chapter.min_day, chapter.gap_days, chapter.latest_day] == gate, "[①] %s의 문 칸이 ACT2_GATES와 다르다" % chapter.id)
		_expect(errs, chapter.requires_knots.is_empty() and chapter.min_knots == 0, "[①] %s에 매듭이 있다(새는지 재기가 아니다)" % chapter.id)
	_expect(errs, StoryLine.act_problems(built.chapters).is_empty(), "[①] act_problems: %s" % str(StoryLine.act_problems(built.chapters)))
	_expect(errs, real.chapters.size() == real_chapters and real.tales.size() == real_tales, "[①] 받은 일정의 장 · 이야기 수가 바뀌었다")

	# ② leak 사본: 8~11장만 판 없는 연계 id를 요구한다.
	var leak := Walk.act2_schedule(real, true, "", no_errs)
	for i in extra:
		var chapter: StoryChapter = leak.chapters[real_chapters + i]
		var want: Array = Walk.ACT2_LEAK_KNOTS.get(String(chapter.id), [])
		var got: Array = []
		for need in chapter.requires_knots:
			got.append(String(need))
		_expect(errs, got == want and chapter.min_knots == want.size(), "[②] %s의 매듭이 표와 다르다: %s" % [chapter.id, str(got)])
	for entry in leak.tales:
		var tale := entry as TaleData
		if tale != null:
			_expect(errs, not ["t2a", "t2b", "t2c", "t2d"].has(String(tale.chain)), "[②] 이야기 %s가 시험용 연계 id를 가졌다" % tale.id)

	# ③ 실제 일정의 연계 id만으로는 9장의 매듭이 차지 않고, t2a · t2b를 더하면 찬다.
	var chain_ids := PackedStringArray()
	for entry in real.tales:
		var tale := entry as TaleData
		if tale != null and tale.chain != &"" and not chain_ids.has(String(tale.chain)):
			chain_ids.append(String(tale.chain))
	if k <= 3:
		var ninth: StoryChapter = leak.chapters[real_chapters + 3 - k]
		var before: Vector2i = StoryLine._knots_toward(ninth, chain_ids)
		_expect(errs, before.x == 0, "[③] 실제 연계 id가 9장의 매듭으로 샌다: %d" % before.x)
		chain_ids.append("t2a")
		chain_ids.append("t2b")
		var after: Vector2i = StoryLine._knots_toward(ninth, chain_ids)
		_expect(errs, after.x == after.y and after.y == 2, "[③] t2a · t2b를 더해도 9장의 매듭이 차지 않는다: %s" % str(after))

	# ④ 덮어쓰기: 6장만 바뀌고, 틀린 낱말은 errs.
	var bad_errs: Array[String] = []
	var table := Walk.act2_gates_table("ch6=20/8/80/18/115", bad_errs)
	_expect(errs, bad_errs.is_empty() and int((table["ch6"] as Dictionary)["min_done"]) == 8, "[④] ch6 덮어쓰기가 안 들었다")
	var plain := Walk.act2_gates_table("", bad_errs)
	for id in plain:
		if id != "ch6":
			_expect(errs, table[id] == plain[id], "[④] %s가 같이 바뀌었다" % id)
	var wrong_a: Array[String] = []
	Walk.act2_gates_table("ch5=1/2/3/4/5", wrong_a)
	_expect(errs, wrong_a.size() == 1, "[④] ch5가 오류가 아니다")
	var wrong_b: Array[String] = []
	Walk.act2_gates_table("ch6=1/2/3", wrong_b)
	_expect(errs, wrong_b.size() == 1, "[④] 칸이 모자란 ch6이 오류가 아니다")

	# ⑤ walkactslot: D = 90, 95 · 100일차에 다시 온 이야기.
	var slot_chapters: Array = [_chapter_of("a", 1), _chapter_of("b", 2)]
	var slot_rows: Array[Dictionary] = []
	for day in range(80, 121):
		var returned: Array = ["x"] if day == 95 or day == 100 else []
		slot_rows.append(_act2_row(day, "dn" if day < 90 else "do", returned))
	_expect(errs, Walk.actslot_lines("x", slot_rows, slot_chapters) == PackedStringArray(["walkactslot,x,90,10,24,2"]), "[⑤] 줄이 기대와 다르다: %s" % str(Walk.actslot_lines("x", slot_rows, slot_chapters)))
	var shut_rows: Array[Dictionary] = [_act2_row(80, "dn", [])]
	_expect(errs, Walk.actslot_lines("x", shut_rows, slot_chapters) == PackedStringArray(["walkactslot,x,0,-,-,-"]), "[⑤] 안 열린 장의 줄이 기대와 다르다")
	return _ok(errs)


# ================================================================ T480

func _act2_summary_row(first: int, end: String, end_day: int, stood: int, lost: int) -> Dictionary:
	return {"id": "unended", "act": 2, "first": first, "end": end, "end_day": end_day, "stood": stood, "lost": lost, "all_but": 0}


func t480_only11_walk() -> String:
	var errs: Array[String] = []
	var real := load(SCHEDULE_PATH) as DaySchedule
	var real_chapter: StoryChapter = null
	for entry in real.chapters:
		if (entry as StoryChapter) != null and (entry as StoryChapter).id == &"unended":
			real_chapter = entry
	_expect(errs, real_chapter != null, "[①] 실제 일정에 unended 장이 없다")
	if real_chapter == null:
		return _ok(errs)

	# ① 장 하나 · 문 칸 여섯과 매듭 · 표시가 빔 · 사본, 실제 장은 그대로.
	var built := Walk.only11_schedule(real)
	_expect(errs, built.chapters.size() == 1 and built.chapters[0].id == &"unended", "[①] 장이 unended 하나가 아니다(%d)" % built.chapters.size())
	if built.chapters.size() == 1:
		var copy: StoryChapter = built.chapters[0]
		_expect(errs, copy != real_chapter, "[①] 실제 장 객체가 그대로 들어갔다(사본이 아니다)")
		_expect(errs, [copy.min_reputation, copy.min_done, copy.min_day, copy.gap_days, copy.latest_day, copy.min_knots] == [0, 0, 0, 0, 0, 0], "[①] 문 칸 여섯이 0이 아니다")
		_expect(errs, copy.requires_knots.is_empty() and copy.requires_flags.is_empty(), "[①] requires_knots · requires_flags가 비지 않았다")
	_expect(errs, real_chapter.min_knots == 4 and real_chapter.requires_knots.size() == 4, "[①] 실제 unended의 min_knots · requires_knots가 바뀌었다")
	_expect(errs, [real_chapter.min_reputation, real_chapter.min_done, real_chapter.min_day, real_chapter.gap_days, real_chapter.latest_day] == [20, 12, 220, 22, 262], "[①] 실제 unended의 문 칸이 바뀌었다")

	# ② 이야기 가운데 장이 있는 것은 unended_zanobi 하나, 실제 이야기와 같은 객체.
	var bound: Array = []
	for entry in built.tales:
		var tale := entry as TaleData
		if tale != null and tale.chapter != &"":
			bound.append(tale)
	_expect(errs, bound.size() == 1, "[②] 장이 있는 이야기가 하나가 아니다(%d)" % bound.size())
	if bound.size() == 1:
		var found := false
		for entry in real.tales:
			if entry == bound[0]:
				found = true
		_expect(errs, found and String((bound[0] as TaleData).id) == "unended_zanobi", "[②] unended_zanobi가 실제 이야기와 같은 객체가 아니다")

	# ③ 손 셋은 점수 손이고 기록 손이 아니다.
	_expect(errs, Walk.ELEVEN_HANDS.size() == 3, "[③] ELEVEN_HANDS가 셋이 아니다")
	for hand in Walk.ELEVEN_HANDS:
		_expect(errs, Walk.is_score_hand(hand) and not Walk.is_record_hand(hand), "[③] %s가 점수 손이 아니거나 기록 손이다" % hand)

	# ④ 한도.
	_expect(errs, Walk.CH11_SPAN_LIMIT == 19 and Walk.CH11_STOOD_LIMIT == 9, "[④] 한도가 19 · 9가 아니다")

	# ⑤ frame_summary의 끝 칸.
	var no_rows: Array[Dictionary] = []
	var no_chapters: Array[StoryChapter] = []
	var ok_summary: Array[Dictionary] = [_act2_summary_row(2, "failed", 21, 9, 3)]
	var ok_text := Walk.frame_summary(no_rows, no_chapters, ok_summary)
	_expect(errs, ok_text.ends_with(",ch11=2/failed/21/19/9/3,ch11limit=OK"), "[⑤] 끝이 기대와 다르다: %s" % ok_text)
	var over_summary: Array[Dictionary] = [_act2_summary_row(2, "failed", 22, 9, 3)]
	_expect(errs, Walk.frame_summary(no_rows, no_chapters, over_summary).ends_with(",ch11=2/failed/22/20/9/3,ch11limit=OVER"), "[⑤] 끝난 날 22가 OVER가 아니다")
	var act1_summary: Array[Dictionary] = [{"id": "circuit", "act": 1, "first": 5, "end": "kept", "end_day": 30, "stood": 0, "lost": 0, "all_but": 0}]
	_expect(errs, Walk.frame_summary(no_rows, no_chapters, act1_summary).ends_with(",ch11=0/none/0/0/0/0,ch11limit=-"), "[⑤] 막 2 장이 없는데 ch11 칸이 비지 않았다")

	# ⑥ 3막 장이 들어도 11장 손의 대상은 막 2의 마지막 장(3260).
	_expect(errs, Walk._target_chapter("ch11worst", real) == "unended", "[⑥] ch11worst의 대상이 unended가 아니다: %s" % Walk._target_chapter("ch11worst", real))
	return _ok(errs)


# ================================================================ T482

func _act3_summary(end_day: int) -> Array[Dictionary]:
	var rows: Array[Dictionary] = [{"id": "ch17", "act": 3, "first": 380, "end": "kept" if end_day > 0 else "open", "end_day": end_day, "stood": 0, "lost": 0, "all_but": 0}]
	return rows


func t482_act3_walk() -> String:
	var errs: Array[String] = []
	var real := load(SCHEDULE_PATH) as DaySchedule
	var real_chapters := real.chapters.size()
	var real_tales := real.tales.size()
	var no_errs: Array[String] = []
	# 3227: 실제 3막 장이 k개면 시험용 ch12~ 앞의 k개는 붙지 않는다(2811 꼴).
	var k := 0
	for real_chapter in real.chapters:
		if int(real_chapter.act) >= 3:
			k += 1
	var extra := maxi(0, 6 - k)

	# ① 실제 장(같은 객체) 뒤에 시험용 여섯 − k, 문 칸 · 곁 · 다시 청함은 표대로.
	var built := Walk.act3_schedule(real, false, "", no_errs)
	_expect(errs, no_errs.is_empty(), "[①] 빈 명세에 오류가 났다: %s" % str(no_errs))
	_expect(errs, built.chapters.size() == real_chapters + extra, "[①] 장이 %d이 아니다(%d)" % [real_chapters + extra, built.chapters.size()])
	for i in real_chapters:
		_expect(errs, built.chapters[i] == real.chapters[i], "[①] 실제 장 %d이 같은 객체가 아니다" % i)
	for i in extra:
		var chapter: StoryChapter = built.chapters[real_chapters + i]
		var gate: Array = Walk.ACT3_GATES[String(chapter.id)]
		_expect(errs, chapter.act == 3, "[①] %s의 막이 3이 아니다" % chapter.id)
		_expect(errs, [chapter.min_reputation, chapter.min_done, chapter.min_day, chapter.gap_days, chapter.latest_day] == gate, "[①] %s의 문 칸이 ACT3_GATES와 다르다" % chapter.id)
		_expect(errs, chapter.requires_knots.is_empty() and chapter.min_knots == 0, "[①] %s에 매듭이 있다(새는지 재기가 아니다)" % chapter.id)
		_expect(errs, chapter.side_tales.size() == (Fixture.ACT3_SIDE_WAITS[String(chapter.id)] as Array).size(), "[①] %s의 곁 수가 표와 다르다" % chapter.id)
		var is_final := chapter.id == &"ch17"
		_expect(errs, (chapter.retry_limit == 2 and chapter.retry_wait_days == 3 and chapter.interlude_title != "") == is_final, "[①] %s의 다시 청함 · 막간 제목이 17장에만 있어야 한다" % chapter.id)
	_expect(errs, StoryLine.act_problems(built.chapters).is_empty(), "[①] act_problems: %s" % str(StoryLine.act_problems(built.chapters)))
	_expect(errs, real.chapters.size() == real_chapters and real.tales.size() == real_tales, "[①] 받은 일정의 장 · 이야기 수가 바뀌었다")

	# ② leak 사본: 14~17장만 판 없는 연계 id를 요구한다. 12 · 13장은 빔.
	var leak := Walk.act3_schedule(real, true, "", no_errs)
	for i in extra:
		var chapter: StoryChapter = leak.chapters[real_chapters + i]
		var want: Array = Walk.ACT3_LEAK_KNOTS.get(String(chapter.id), [])
		var got: Array = []
		for need in chapter.requires_knots:
			got.append(String(need))
		_expect(errs, got == want and chapter.min_knots == want.size(), "[②] %s의 매듭이 표와 다르다: %s" % [chapter.id, str(got)])
	for entry in leak.tales:
		var tale := entry as TaleData
		if tale != null:
			_expect(errs, not ["t3a", "t3b", "t3c", "t3d"].has(String(tale.chain)), "[②] 이야기 %s가 시험용 연계 id를 가졌다" % tale.id)

	# ③ 실제 일정의 연계 id만으로는 16장의 매듭이 차지 않고(1 · 2막 매듭이 새지 않음), t3a~t3c를 더하면 찬다.
	var chain_ids := PackedStringArray()
	for entry in real.tales:
		var tale := entry as TaleData
		if tale != null and tale.chain != &"" and not chain_ids.has(String(tale.chain)):
			chain_ids.append(String(tale.chain))
	if k <= 4:
		var sixteenth: StoryChapter = leak.chapters[real_chapters + 4 - k]
		var before: Vector2i = StoryLine._knots_toward(sixteenth, chain_ids)
		_expect(errs, before.x == 0, "[③] 실제 연계 id가 16장의 매듭으로 샌다: %d" % before.x)
		for id in ["t3a", "t3b", "t3c"]:
			chain_ids.append(id)
		var after: Vector2i = StoryLine._knots_toward(sixteenth, chain_ids)
		_expect(errs, after.x == after.y and after.y == 3, "[③] t3a~t3c를 더해도 16장의 매듭이 차지 않는다: %s" % str(after))

	# ④ 덮어쓰기: 12장만 바뀌고, 다른 막의 장 · 칸이 모자란 명세는 errs.
	var bad_errs: Array[String] = []
	var table := Walk.act3_gates_table("ch12=20/8/250/22/310", bad_errs)
	_expect(errs, bad_errs.is_empty() and int((table["ch12"] as Dictionary)["min_done"]) == 8, "[④] ch12 덮어쓰기가 안 들었다")
	var plain := Walk.act3_gates_table("", bad_errs)
	for id in plain:
		if id != "ch12":
			_expect(errs, table[id] == plain[id], "[④] %s가 같이 바뀌었다" % id)
	var wrong_a: Array[String] = []
	Walk.act3_gates_table("ch11=1/2/3/4/5", wrong_a)
	_expect(errs, wrong_a.size() == 1, "[④] ch11이 오류가 아니다")
	var wrong_b: Array[String] = []
	Walk.act3_gates_table("ch12=1/2/3", wrong_b)
	_expect(errs, wrong_b.size() == 1, "[④] 칸이 모자란 ch12가 오류가 아니다")

	# ⑤ bandfinal: 끝난 날 390이면 391(엔딩 판이 서는 아침) · 띠 380-420, 안 끝나면 NEVER, 막 3 장이 없거나 띠 없는 손은 줄 없음.
	var final_chapters: Array = [_chapter_of("c", 3)]
	var done_lines := Walk.bandfinal_lines("always", _act3_summary(390), final_chapters)
	_expect(errs, done_lines == PackedStringArray(["bandfinal,always,391,380-420,OK"]), "[⑤] 줄이 기대와 다르다: %s" % str(done_lines))
	var open_lines := Walk.bandfinal_lines("always", _act3_summary(0), final_chapters)
	_expect(errs, open_lines == PackedStringArray(["bandfinal,always,0,380-420,NEVER"]), "[⑤] 안 끝난 줄이 기대와 다르다: %s" % str(open_lines))
	var no_final: Array = [_chapter_of("c", 2)]
	_expect(errs, Walk.bandfinal_lines("always", _act3_summary(390), no_final).is_empty(), "[⑤] 막 3 장이 없는데 줄이 섰다")
	_expect(errs, Walk.bandfinal_lines("calm", _act3_summary(390), final_chapters).is_empty(), "[⑤] 띠 없는 손 calm에 줄이 섰다")
	var empty_summary: Array[Dictionary] = []
	_expect(errs, Walk.bandfinal_lines("always", empty_summary, final_chapters).is_empty(), "[⑤] 빈 요약에 줄이 섰다")

	# ⑥ 막 3 장 하나를 더한 바탕에는 시험용이 다섯(ch13~ch17).
	var seeded := DaySchedule.new()
	seeded.chapters.append(_chapter_of("real12", 3))
	var five := Fixture.with_act3(seeded, Walk.act3_gates_table("", no_errs), {})
	_expect(errs, five.chapters.size() == 6 and five.chapters[0] == seeded.chapters[0] and five.chapters[1].id == &"ch13" and five.chapters[5].id == &"ch17", "[⑥] 시험용이 다섯(ch13~ch17)이 아니다(%d)" % five.chapters.size())
	_expect(errs, seeded.chapters.size() == 1, "[⑥] 받은 일정이 바뀌었다")
	return _ok(errs)
