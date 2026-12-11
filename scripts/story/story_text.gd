class_name StoryText
extends RefCounted
## 화면에 올릴 이야기의 글을 짓는 순수 함수와 글자 한도(계획 065a 결정 1600~1608). 상태가 없고 받은 것은 고치지 않는다.
## 화면(카운터 · 폐점 · 처음 화면)은 여기서 받은 글을 노드에 올리기만 한다. 값은 전부 임시.

## 사연의 문단 사이. 지금 두 문단짜리 사연(data/commissions/spar.tres)이 쓰는 줄바꿈 하나와 같다.
const PARAGRAPH_GAP := "\n"
const RETRY_TAG := " · 다시 청해 왔다"
## 장 이름(%s)은 chapter_label이 짓는다: 1막은 "3장", 2막부터 "2막 1장"(결정 2185).
const CHAPTER_TAG_FMT := " · 이야기 %s"
const TITLE_FMT := " · 이야기 %s 「%s」"
const CARD_HEAD := "이야기"
const CARD_HEAD_FMT := "이야기 — %s 「%s」"
const PRIOR_HEAD_FMT := "%s 「%s」"
const PROGRESS_FMT := "다음 장까지 — 평판 %d/%d · 해낸 일 %d/%d"
const PROGRESS_DAY_FMT := "평판 · 해낸 일은 찼다 — 다음 장은 빠르면 %d일차부터"
const PROGRESS_KNOT_FMT := " · 매듭 %d/%d"
const PROGRESS_DAY_KNOT_FMT := "평판 · 해낸 일 · 매듭은 찼다 — 다음 장은 빠르면 %d일차부터"
const WAIT_DAY_FMT := "%d일차에 %s의 손님이 온다"
const WAIT_BACK_FMT := "%s의 손님이 %d일차에 다시 온다"
const WAIT_NOW_FMT := "%s — 그 손님을 기다린다"

# 글자 한도(결정 1606). 길이는 문자 수이고 줄바꿈도 센다.
const TITLE_MAX := 12
const PROLOGUE_MAX := 160
const PROLOGUE_PARAGRAPHS := 3
const SIGN_MAX := 30
const MOOD_MAX := 40
const EVENT_MAX := 120
const DIALOGUE_MAX := 280
const DIALOGUE_PARAGRAPHS := 2
## 도시 소식 한 줄(결정 2116).
const NEWS_MAX := 60
const NEWS_ID_MAX := 24
const NEWS_ENDS := ["", "done", "kept", "failed", "declined"]
## EconomyRules.tale_decline_wait_days의 값. 열쇠 이야기가 제 값을 안 두면 이 날수로 다시 온다(소식 검사가 피한다).
const NEWS_DEFAULT_DECLINE_WAIT := 7
## 장 끝 증인 줄(결정 2644).
const CAMEO_MAX := 60
const CAMEO_LIMIT := 2
const CAMEO_ENDS := ["kept", "failed", "declined"]
## 막의 마지막 장 뒤 막간(결정 2689~2694).
const INTERLUDE_HEAD_FMT := "막간 — 「%s」 뒤"
const INTERLUDE_TITLE_FMT := " · 이야기 막간 — 「%s」 뒤"
const INTERLUDE_MAX := 110
const INTERLUDE_PARAGRAPHS := 3
const INTERLUDE_LINE_MAX := 40
const INTERLUDE_LINE_LIMIT := 2


# ---------------------------------------------------------------- 짓기

## 막간의 줄: cameos_for와 같은 규칙, 칸 interlude_lines · 한도 INTERLUDE_LINE_LIMIT.
static func interlude_lines_for(chapter: StoryChapter, end: String, flags: PackedStringArray) -> Array[StoryCameo]:
	var out: Array[StoryCameo] = []
	if chapter == null:
		return out
	for line in chapter.interlude_lines:
		if line == null or not flags.has(line.flag):
			continue
		if not line.ends.is_empty() and not line.ends.has(end):
			continue
		out.append(line)
		if out.size() >= INTERLUDE_LINE_LIMIT:
			break
	return out


## 막간 끝의 본문. 모르는 끝이면 빈 글.
static func interlude_body(chapter: StoryChapter, end: String) -> String:
	if chapter == null:
		return ""
	match end:
		StoryLine.END_KEPT:
			return chapter.interlude_text_kept
		StoryLine.END_FAILED:
			return chapter.interlude_text_failed
		StoryLine.END_DECLINED:
			return chapter.interlude_text_declined
	return ""


## 막간 판의 글: 본문 + 줄마다 한 문단. 본문이 비면 빈 글.
static func interlude_text(chapter: StoryChapter, end: String, flags: PackedStringArray) -> String:
	var text := interlude_body(chapter, end)
	if text == "":
		return ""
	for line in interlude_lines_for(chapter, end, flags):
		text += PARAGRAPH_GAP + line.text
	return text


static func interlude_mood(chapter: StoryChapter, end: String) -> String:
	if chapter == null:
		return ""
	match end:
		StoryLine.END_KEPT:
			return chapter.interlude_mood_kept
		StoryLine.END_FAILED:
			return chapter.interlude_mood_failed
		StoryLine.END_DECLINED:
			return chapter.interlude_mood_declined
	return ""


## 열쇠 의뢰의 사연에 갈래 문단을 둘째 문단으로 붙인다. 문단이 비면 사연 그대로.
static func compose_dialogue(dialogue: String, paragraph: String) -> String:
	if paragraph == "":
		return dialogue
	return dialogue + PARAGRAPH_GAP + paragraph


## 카운터 머리 줄의 장 꼬리표. index는 chapters의 자리(0부터)이고 글의 N은 index + 1이다.
static func chapter_tag(index: int, chapters := []) -> String:
	return CHAPTER_TAG_FMT % chapter_label(chapters, index)


## 장의 화면 이름. 막 1 이하(목록이 없을 때 포함)는 "N장", 막 m >= 2는 "m막 K장"(K는 그 막 안의 차례).
static func chapter_label(chapters: Array, index: int) -> String:
	var chapter: StoryChapter = null
	if index >= 0 and index < chapters.size():
		chapter = chapters[index] as StoryChapter
	if chapter == null or chapter.act <= 1:
		return "%d장" % (index + 1)
	var before := 0
	for i in index:
		var other := chapters[i] as StoryChapter
		if other != null and other.act == chapter.act:
			before += 1
	return "%d막 %d장" % [chapter.act, before + 1]


## 지금 장의 자리: 열렸거나 끝난 장 가운데 목록의 가장 뒤. 하나도 없으면 -1.
static func current_index(flags: PackedStringArray, chapters: Array) -> int:
	var found := -1
	for i in chapters.size():
		var chapter := chapters[i] as StoryChapter
		if chapter != null and str(StoryLine.state(flags, chapter.id)["state"]) != StoryLine.NONE:
			found = i
	return found


## 처음 화면의 저장 정보 줄 끝에 붙는 글. 지금 장이 없거나 마지막 장이 끝났으면 빈 글.
static func title_name(flags: PackedStringArray, chapters: Array) -> String:
	if chapters.is_empty():
		return ""
	var interlude := StoryLine.interlude_now(flags, chapters)
	if interlude != null:
		return INTERLUDE_TITLE_FMT % interlude.interlude_title
	if StoryLine.finished(flags, chapters):
		return ""
	var at := current_index(flags, chapters)
	if at < 0:
		return ""
	return TITLE_FMT % [chapter_label(chapters, at), (chapters[at] as StoryChapter).title]


## 장의 끝(kept · failed · declined)에 맞는 사건 글. 모르는 끝이면 빈 글.
static func end_text(chapter: StoryChapter, end: String) -> String:
	if chapter == null:
		return ""
	match end:
		StoryLine.END_KEPT:
			return chapter.end_text_kept
		StoryLine.END_FAILED:
			return chapter.end_text_failed
		StoryLine.END_DECLINED:
			return chapter.end_text_declined
	return ""


## 장 끝에 서는 증인 줄: 목록 차례로 표시가 있고 끝이 맞는 줄의 처음 CAMEO_LIMIT개.
static func cameos_for(chapter: StoryChapter, end: String, flags: PackedStringArray) -> Array[StoryCameo]:
	var out: Array[StoryCameo] = []
	if chapter == null:
		return out
	for line in chapter.cameos:
		if line == null or not flags.has(line.flag):
			continue
		if not line.ends.is_empty() and not line.ends.has(end):
			continue
		out.append(line)
		if out.size() >= CAMEO_LIMIT:
			break
	return out


## end_text 뒤에 증인 줄을 줄마다 붙인다. 장 끝 글이 비면 빈 글.
static func end_text_with_cameos(chapter: StoryChapter, end: String, flags: PackedStringArray) -> String:
	var text := end_text(chapter, end)
	if text == "":
		return ""
	for line in cameos_for(chapter, end, flags):
		text += PARAGRAPH_GAP + line.text
	return text


## 폐점의 이야기 카드. 칸 여섯 {prior_head, prior, head, mood, body, progress} 가운데 선 것만 담는다. 카드가 없으면 빈 사전.
## summary는 closing_summary()다. story_opened · story_ended · story_retry_day 칸이 없어도 읽는다(장이 꺼진 하루).
## news가 맞는 날이면 칸 하나 "news"가 더해진다(결정 2117). news가 비면 카드는 한 글자도 다르지 않다.
static func closing_card(flags: PackedStringArray, chapters: Array, day: int, reputation: int, summary: Dictionary, tales := [], news := []) -> Dictionary:
	var card := {}
	if chapters.is_empty():
		return card
	var ended: Dictionary = {}
	var raw_ended: Variant = summary.get("story_ended", {})
	if raw_ended is Dictionary:
		ended = raw_ended
	var ended_chapter := StoryLine.find(chapters, StringName(str(ended.get("chapter", ""))))
	if ended_chapter == null:
		var interlude := StoryLine.interlude_now(flags, chapters)
		if interlude != null:
			return _interlude_card(interlude, flags, chapters, day, reputation, tales, news)
	if StoryLine.finished(flags, chapters) and ended_chapter == null:
		return card
	var opened_chapter := StoryLine.find(chapters, StringName(str(summary.get("story_opened", ""))))
	var retry_day := int(summary.get("story_retry_day", 0))
	var at := current_index(flags, chapters)
	var current: StoryChapter = null
	if at >= 0:
		current = chapters[at] as StoryChapter

	if ended_chapter != null and current != null and ended_chapter != current:
		card["prior_head"] = PRIOR_HEAD_FMT % [chapter_label(chapters, chapters.find(ended_chapter)), ended_chapter.title]
		card["prior"] = end_text_with_cameos(ended_chapter, str(ended.get("end", "")), flags)
	card["head"] = CARD_HEAD if current == null else CARD_HEAD_FMT % [chapter_label(chapters, at), current.title]
	if current != null and current.mood_text != "":
		card["mood"] = current.mood_text

	var body := ""
	if opened_chapter != null:
		body = opened_chapter.open_text
	elif ended_chapter != null and ended_chapter == current:
		body = end_text_with_cameos(ended_chapter, str(ended.get("end", "")), flags)
	elif retry_day > 0 and current != null:
		body = current.retry_text.replace("%d", str(retry_day))
	elif current != null:
		body = _waiting_line(flags, chapters, at, current, day)
	if body != "":
		card["body"] = body

	var progress := StoryLine.progress(flags, chapters, day, reputation, tales)
	if not progress.is_empty():
		card["progress"] = _progress_line(progress)
	if not news.is_empty():
		var event := opened_chapter != null or ended_chapter != null or retry_day > 0
		var found := news_for(flags, chapters, news, day, event)
		if found != null:
			card["news"] = found.text
	return card


## 막간이 선 날의 폐점 카드(결정 2690): {head, mood, progress, news}. body · prior는 없다.
static func _interlude_card(interlude: StoryChapter, flags: PackedStringArray, chapters: Array, day: int, reputation: int, tales: Array, news: Array) -> Dictionary:
	var card := {"head": INTERLUDE_HEAD_FMT % interlude.interlude_title}
	var mood := interlude_mood(interlude, str(StoryLine.state(flags, interlude.id)["end"]))
	if mood != "":
		card["mood"] = mood
	var progress := StoryLine.progress(flags, chapters, day, reputation, tales)
	if not progress.is_empty():
		card["progress"] = _progress_line(progress)
	if not news.is_empty():
		var found := news_for(flags, chapters, news, day, false)
		if found != null:
			card["news"] = found.text
	return card


static func _progress_line(progress: Dictionary) -> String:
	var knot_need := int(progress["knots_need"])
	if bool(progress["all_but_day"]):
		return (PROGRESS_DAY_KNOT_FMT if knot_need > 0 else PROGRESS_DAY_FMT) % int(progress["day_need"])
	var line: String = PROGRESS_FMT % [int(progress["reputation"]), int(progress["reputation_need"]),
		int(progress["done"]), int(progress["done_need"])]
	if knot_need > 0:
		line += PROGRESS_KNOT_FMT % [int(progress["knots"]), knot_need]
	return line


## 오늘 폐점에 설 도시 소식: 목록 차례로 처음 맞는 하나, 없으면 null(결정 2117). event는 장의 열림 · 끝 · 다시 청함이 있는 날이다.
static func news_for(flags: PackedStringArray, chapters: Array, news: Array, day: int, event: bool) -> StoryNews:
	if event:
		return null
	for entry in news:
		var line := entry as StoryNews
		if line == null or StoryLine.find(chapters, line.after_chapter) == null:
			continue
		var st := StoryLine.state(flags, line.after_chapter)
		if str(st["state"]) == StoryLine.NONE or int(st["first"]) + line.wait_days != day:
			continue
		if not _news_end_fits(st, line.needs_end):
			continue
		var fits := true
		for flag in line.requires_flags:
			if not flags.has(flag):
				fits = false
		for flag in line.excluded_flags:
			if flags.has(flag):
				fits = false
		if fits:
			return line
	return null


static func _news_end_fits(st: Dictionary, needs_end: String) -> bool:
	if needs_end == "":
		return true
	if str(st["state"]) != StoryLine.DONE:
		return false
	return needs_end == StoryLine.DONE or str(st["end"]) == needs_end


## 열린 채 기다리는 날의 틀의 말(결정 1605 body ④). 열린 장이 아니면 빈 글.
static func _waiting_line(flags: PackedStringArray, chapters: Array, at: int, chapter: StoryChapter, day: int) -> String:
	var st := StoryLine.state(flags, chapter.id)
	if str(st["state"]) != StoryLine.OPEN:
		return ""
	var first := int(st["first"])
	if first > day:
		return WAIT_DAY_FMT % [first, chapter_label(chapters, at)]
	var back := TaleLine.back_day(flags, chapter.key_tale)
	if back > 0:
		return WAIT_BACK_FMT % [chapter_label(chapters, at), back]
	return WAIT_NOW_FMT % chapter_label(chapters, at)


# ---------------------------------------------------------------- 한도 검사

## 글 칸이 1606의 한도 안인지 본다. 빈 목록이면 통과. tales는 열쇠 의뢰의 사연(dialogue)을 찾는 데 쓴다.
static func text_problems(chapters: Array, tales: Array) -> PackedStringArray:
	var out := PackedStringArray()
	for i in chapters.size():
		var chapter := chapters[i] as StoryChapter
		if chapter == null:
			continue
		var id := String(chapter.id)
		_check(out, id, "title", chapter.title, TITLE_MAX, 1)
		_check(out, id, "prologue_text", chapter.prologue_text, PROLOGUE_MAX, PROLOGUE_PARAGRAPHS)
		_check(out, id, "prologue_resume_text", chapter.prologue_resume_text, PROLOGUE_MAX, PROLOGUE_PARAGRAPHS)
		_check(out, id, "prologue_sign", chapter.prologue_sign, SIGN_MAX, 1)
		if i > 0 and chapter.prologue_sign != "":
			out.append("%s.prologue_sign은 첫 장만 쓴다" % id)
		_check(out, id, "mood_text", chapter.mood_text, MOOD_MAX, 1)
		_check(out, id, "open_text", chapter.open_text, EVENT_MAX, 1)
		_check(out, id, "end_text_kept", chapter.end_text_kept, EVENT_MAX, 1)
		_check(out, id, "end_text_failed", chapter.end_text_failed, EVENT_MAX, 1)
		_check(out, id, "end_text_declined", chapter.end_text_declined, EVENT_MAX, 1)
		_check(out, id, "retry_text", chapter.retry_text, EVENT_MAX, 1)
		var key := _key_tale(tales, chapter)
		if key == null or key.commission == null:
			continue
		var dialogue := key.commission.dialogue
		_check(out, id, "dialogue", dialogue, DIALOGUE_MAX, DIALOGUE_PARAGRAPHS)
		var paragraphs: Array[String] = []
		for branch in chapter.branches:
			if branch != null:
				paragraphs.append(branch.paragraph)
		for text in chapter.retry_paragraphs:
			paragraphs.append(text)
		if not paragraphs.is_empty() and _paragraph_count(dialogue) > 1:
			out.append("%s의 열쇠 dialogue는 갈래 · 다시 청함이 있으면 문단 하나여야 한다" % id)
		for text in paragraphs:
			_check(out, id, "dialogue + 문단", compose_dialogue(dialogue, text), DIALOGUE_MAX, DIALOGUE_PARAGRAPHS)
	return out


## 도시 소식 데이터가 2118의 ①~⑦ 안인지 본다(⑧ 고아는 파일 목록이 필요해 테스트가 본다). all_flags는 데이터가 남기는 표시 전부.
static func news_problems(news: Array, chapters: Array, tales: Array, all_flags: PackedStringArray) -> PackedStringArray:
	var out := PackedStringArray()
	var seen := {}
	for i in news.size():
		var line := news[i] as StoryNews
		if line == null:
			out.append("소식 %d번이 비었다" % i)
			continue
		var id := String(line.id)
		# ① id
		if id == "" or id.length() > NEWS_ID_MAX or not _news_id_ok(id):
			out.append("%s: id는 [a-z0-9_] %d자까지다" % [id, NEWS_ID_MAX])
		if seen.has(id):
			out.append("%s: id가 겹친다" % id)
		seen[id] = true
		# ②
		if line.text.length() < 1 or line.text.length() > NEWS_MAX:
			out.append("%s: 글이 %d자다(1~%d)" % [id, line.text.length(), NEWS_MAX])
		if _paragraph_count(line.text) > 1:
			out.append("%s: 글의 문단이 둘 이상이다" % id)
		# ③ ④
		var at := -1
		for k in chapters.size():
			var each := chapters[k] as StoryChapter
			if each != null and each.id == line.after_chapter:
				at = k
		if at < 0:
			out.append("%s: after_chapter %s가 일정의 장이 아니다" % [id, String(line.after_chapter)])
		elif at >= chapters.size() - 1:
			out.append("%s: after_chapter가 마지막 장이다" % id)
		else:
			var chapter := chapters[at] as StoryChapter
			var next := chapters[at + 1] as StoryChapter
			if chapter.retry_limit != 0:
				out.append("%s: %s의 retry_limit이 0이 아니다(첫날이 옮겨진다)" % [id, String(chapter.id)])
			var room := next.min_day - chapter.min_day - 2
			if line.wait_days < 1 or line.wait_days > room:
				out.append("%s: wait_days %d가 1~%d 밖이다" % [id, line.wait_days, room])
			var key := _key_tale(tales, chapter)
			if key != null:
				var step := key.decline_wait_days if key.decline_wait_days > 0 else NEWS_DEFAULT_DECLINE_WAIT
				for back in range(1, key.decline_returns + 1):
					if back * step == line.wait_days:
						out.append("%s: wait_days %d가 열쇠가 다시 오는 날이다" % [id, line.wait_days])
		# ⑤
		if not NEWS_ENDS.has(line.needs_end):
			out.append("%s: needs_end '%s'를 모른다" % [id, line.needs_end])
		# ⑥
		for flag in line.requires_flags:
			if not all_flags.has(flag):
				out.append("%s: requires_flags의 %s를 데이터가 남기지 않는다" % [id, flag])
			if line.excluded_flags.has(flag):
				out.append("%s: %s가 requires와 excluded에 둘 다 있다" % [id, flag])
		for flag in line.excluded_flags:
			if not all_flags.has(flag):
				out.append("%s: excluded_flags의 %s를 데이터가 남기지 않는다" % [id, flag])
	# ⑦ 같은 자리의 두 줄은 서로 배타적이다
	for a in news.size():
		for b in range(a + 1, news.size()):
			var x := news[a] as StoryNews
			var y := news[b] as StoryNews
			if x == null or y == null or x.after_chapter != y.after_chapter or x.wait_days != y.wait_days:
				continue
			if not _news_exclusive(x, y):
				out.append("%s · %s: 같은 자리인데 배타적이지 않다" % [String(x.id), String(y.id)])
	return out


## 증인 줄 데이터가 2645의 ①~④ 안인지 본다. all_flags는 데이터가 남기는 표시 전부.
static func cameo_problems(chapters: Array, all_flags: PackedStringArray) -> PackedStringArray:
	var out := PackedStringArray()
	for k in chapters.size():
		var chapter := chapters[k] as StoryChapter
		if chapter == null:
			continue
		var cid := String(chapter.id)
		var earlier := PackedStringArray()
		for j in k:
			var before := chapters[j] as StoryChapter
			if before != null:
				earlier.append(String(before.id))
		for i in chapter.cameos.size():
			var line := chapter.cameos[i]
			var tag := "%s 증인 %d번" % [cid, i]
			if line == null:
				out.append("%s이 비었다" % tag)
				continue
			# ①
			if line.text.length() < 1 or line.text.length() > CAMEO_MAX:
				out.append("%s: 글이 %d자다(1~%d)" % [tag, line.text.length(), CAMEO_MAX])
			if _paragraph_count(line.text) > 1:
				out.append("%s: 글의 문단이 둘 이상이다" % tag)
			# ②
			if line.flag == "":
				out.append("%s: flag가 비었다" % tag)
			elif not all_flags.has(line.flag) and not _cameo_end_flag_ok(line.flag, earlier):
				out.append("%s: flag %s를 데이터가 남기지 않고 앞 장의 끝 표시도 아니다" % [tag, line.flag])
			# ③
			var seen := {}
			for end in line.ends:
				if not CAMEO_ENDS.has(end):
					out.append("%s: ends의 '%s'를 모른다" % [tag, end])
				if seen.has(end):
					out.append("%s: ends의 '%s'가 겹친다" % [tag, end])
				seen[end] = true
		# ④
		for a in chapter.cameos.size():
			for b in range(a + 1, chapter.cameos.size()):
				var x := chapter.cameos[a]
				var y := chapter.cameos[b]
				if x == null or y == null or x.flag != y.flag:
					continue
				if _cameo_ends_overlap(x.ends, y.ends):
					out.append("%s: 증인 %d · %d번이 같은 flag의 끝이 겹친다" % [cid, a, b])
	return out


## 막간 데이터가 2694의 규칙 안인지 본다.
static func interlude_problems(chapters: Array, all_flags: PackedStringArray) -> PackedStringArray:
	var out := PackedStringArray()
	for k in chapters.size():
		var chapter := chapters[k] as StoryChapter
		if chapter == null:
			continue
		var has_any := chapter.interlude_title != "" or chapter.interlude_text_kept != "" or chapter.interlude_text_failed != "" \
			or chapter.interlude_text_declined != "" or chapter.interlude_sign != "" or chapter.interlude_mood_kept != "" \
			or chapter.interlude_mood_failed != "" or chapter.interlude_mood_declined != "" or not chapter.interlude_lines.is_empty() \
			or chapter.unties_scabbard
		if not has_any:
			continue
		var cid := String(chapter.id)
		if StoryLine.act_last(chapters, chapter.act) != chapter:
			out.append("%s.interlude_*가 막 %d의 마지막 장이 아니다" % [cid, chapter.act])
		var texts := {"interlude_title": chapter.interlude_title, "interlude_text_kept": chapter.interlude_text_kept,
			"interlude_text_failed": chapter.interlude_text_failed, "interlude_text_declined": chapter.interlude_text_declined,
			"interlude_sign": chapter.interlude_sign, "interlude_mood_kept": chapter.interlude_mood_kept,
			"interlude_mood_failed": chapter.interlude_mood_failed, "interlude_mood_declined": chapter.interlude_mood_declined}
		for field in texts:
			var value: String = texts[field]
			if value == "":
				out.append("%s.%s가 비었다" % [cid, field])
				continue
			if field == "interlude_title":
				_check(out, cid, field, value, TITLE_MAX, 1)
			elif field == "interlude_sign":
				_check(out, cid, field, value, SIGN_MAX, 1)
			elif String(field).begins_with("interlude_mood"):
				_check(out, cid, field, value, MOOD_MAX, 1)
			else:
				_check(out, cid, field, value, INTERLUDE_MAX, INTERLUDE_PARAGRAPHS)
		var earlier := PackedStringArray()
		for j in k:
			var before := chapters[j] as StoryChapter
			if before != null:
				earlier.append(String(before.id))
		for i in chapter.interlude_lines.size():
			var line := chapter.interlude_lines[i]
			var tag := "%s 막간 줄 %d번" % [cid, i]
			if line == null:
				out.append("%s이 비었다" % tag)
				continue
			if line.text.length() < 1 or line.text.length() > INTERLUDE_LINE_MAX:
				out.append("%s: 글이 %d자다(1~%d)" % [tag, line.text.length(), INTERLUDE_LINE_MAX])
			if _paragraph_count(line.text) > 1:
				out.append("%s: 글의 문단이 둘 이상이다" % tag)
			if line.flag == "":
				out.append("%s: flag가 비었다" % tag)
			elif not all_flags.has(line.flag) and not _cameo_end_flag_ok(line.flag, earlier) and not _act_flag_ok(line.flag, chapter.act):
				out.append("%s: flag %s를 데이터가 남기지 않고 앞 장의 끝 표시도 막 표시도 아니다" % [tag, line.flag])
			var seen := {}
			for end in line.ends:
				if not CAMEO_ENDS.has(end):
					out.append("%s: ends의 '%s'를 모른다" % [tag, end])
				if seen.has(end):
					out.append("%s: ends의 '%s'가 겹친다" % [tag, end])
				seen[end] = true
		for a in chapter.interlude_lines.size():
			for b in range(a + 1, chapter.interlude_lines.size()):
				var x := chapter.interlude_lines[a]
				var y := chapter.interlude_lines[b]
				if x == null or y == null or x.flag != y.flag:
					continue
				if _cameo_ends_overlap(x.ends, y.ends):
					out.append("%s: 막간 줄 %d · %d번이 같은 flag의 끝이 겹친다" % [cid, a, b])
	return out


## story.act.<k>(1 ≤ k ≤ 장의 막)만 바른 표시다.
static func _act_flag_ok(flag: String, act: int) -> bool:
	var parts := flag.split(".")
	if parts.size() != 3 or parts[0] != "story" or parts[1] != "act" or not parts[2].is_valid_int():
		return false
	return parts[2].to_int() >= 1 and parts[2].to_int() <= act


static func _cameo_end_flag_ok(flag: String, earlier: PackedStringArray) -> bool:
	var parts := flag.split(".")
	if parts.size() != 4 or parts[0] != "story" or parts[1] != "end":
		return false
	return earlier.has(parts[2]) and CAMEO_ENDS.has(parts[3])


static func _cameo_ends_overlap(a: PackedStringArray, b: PackedStringArray) -> bool:
	if a.is_empty() or b.is_empty():
		return true
	for end in a:
		if b.has(end):
			return true
	return false


static func _news_id_ok(id: String) -> bool:
	for ch in id:
		if not (ch >= "a" and ch <= "z" or ch >= "0" and ch <= "9" or ch == "_"):
			return false
	return true


static func _news_exclusive(x: StoryNews, y: StoryNews) -> bool:
	if x.needs_end != "" and y.needs_end != "" and x.needs_end != y.needs_end and x.needs_end != "done" and y.needs_end != "done":
		return true
	for flag in x.requires_flags:
		if y.excluded_flags.has(flag):
			return true
	for flag in y.requires_flags:
		if x.excluded_flags.has(flag):
			return true
	return false


static func _check(out: PackedStringArray, id: String, field: String, text: String, max_len: int, max_paragraphs: int) -> void:
	if text.length() > max_len:
		out.append("%s.%s이 %d자다(한도 %d)" % [id, field, text.length(), max_len])
	if _paragraph_count(text) > max_paragraphs:
		out.append("%s.%s의 문단이 %d개다(한도 %d)" % [id, field, _paragraph_count(text), max_paragraphs])


static func _paragraph_count(text: String) -> int:
	return text.split("\n", false).size()


static func _key_tale(tales: Array, chapter: StoryChapter) -> TaleData:
	for entry in tales:
		var tale := entry as TaleData
		if tale != null and tale.id == chapter.key_tale and tale.chapter == chapter.id:
			return tale
	return null
