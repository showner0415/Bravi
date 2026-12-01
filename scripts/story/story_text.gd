class_name StoryText
extends RefCounted
## 화면에 올릴 이야기의 글을 짓는 순수 함수와 글자 한도(계획 065a 결정 1600~1608). 상태가 없고 받은 것은 고치지 않는다.
## 화면(카운터 · 폐점 · 처음 화면)은 여기서 받은 글을 노드에 올리기만 한다. 값은 전부 임시.

## 사연의 문단 사이. 지금 두 문단짜리 사연(data/commissions/spar.tres)이 쓰는 줄바꿈 하나와 같다.
const PARAGRAPH_GAP := "\n"
const RETRY_TAG := " · 다시 청해 왔다"
const CHAPTER_TAG_FMT := " · 이야기 %d장"
const TITLE_FMT := " · 이야기 %d장 「%s」"
const CARD_HEAD := "이야기"
const CARD_HEAD_FMT := "이야기 — %d장 「%s」"
const PRIOR_HEAD_FMT := "%d장 「%s」"
const PROGRESS_FMT := "다음 장까지 — 평판 %d/%d · 해낸 일 %d/%d"
const PROGRESS_DAY_FMT := "평판 · 해낸 일은 찼다 — 다음 장은 빠르면 %d일차부터"
const PROGRESS_KNOT_FMT := " · 매듭 %d/%d"
const PROGRESS_DAY_KNOT_FMT := "평판 · 해낸 일 · 매듭은 찼다 — 다음 장은 빠르면 %d일차부터"
const WAIT_DAY_FMT := "%d일차에 %d장의 손님이 온다"
const WAIT_BACK_FMT := "%d장의 손님이 %d일차에 다시 온다"
const WAIT_NOW_FMT := "%d장 — 그 손님을 기다린다"

# 글자 한도(결정 1606). 길이는 문자 수이고 줄바꿈도 센다.
const TITLE_MAX := 12
const PROLOGUE_MAX := 160
const PROLOGUE_PARAGRAPHS := 3
const SIGN_MAX := 30
const MOOD_MAX := 40
const EVENT_MAX := 120
const DIALOGUE_MAX := 280
const DIALOGUE_PARAGRAPHS := 2


# ---------------------------------------------------------------- 짓기

## 열쇠 의뢰의 사연에 갈래 문단을 둘째 문단으로 붙인다. 문단이 비면 사연 그대로.
static func compose_dialogue(dialogue: String, paragraph: String) -> String:
	if paragraph == "":
		return dialogue
	return dialogue + PARAGRAPH_GAP + paragraph


## 카운터 머리 줄의 장 꼬리표. index는 chapters의 자리(0부터)이고 글의 N은 index + 1이다.
static func chapter_tag(index: int) -> String:
	return CHAPTER_TAG_FMT % (index + 1)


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
	if chapters.is_empty() or StoryLine.finished(flags, chapters):
		return ""
	var at := current_index(flags, chapters)
	if at < 0:
		return ""
	return TITLE_FMT % [at + 1, (chapters[at] as StoryChapter).title]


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


## 폐점의 이야기 카드. 칸 여섯 {prior_head, prior, head, mood, body, progress} 가운데 선 것만 담는다. 카드가 없으면 빈 사전.
## summary는 closing_summary()다. story_opened · story_ended · story_retry_day 칸이 없어도 읽는다(장이 꺼진 하루).
static func closing_card(flags: PackedStringArray, chapters: Array, day: int, reputation: int, summary: Dictionary, tales := []) -> Dictionary:
	var card := {}
	if chapters.is_empty():
		return card
	var ended: Dictionary = {}
	var raw_ended: Variant = summary.get("story_ended", {})
	if raw_ended is Dictionary:
		ended = raw_ended
	var ended_chapter := StoryLine.find(chapters, StringName(str(ended.get("chapter", ""))))
	if StoryLine.finished(flags, chapters) and ended_chapter == null:
		return card
	var opened_chapter := StoryLine.find(chapters, StringName(str(summary.get("story_opened", ""))))
	var retry_day := int(summary.get("story_retry_day", 0))
	var at := current_index(flags, chapters)
	var current: StoryChapter = null
	if at >= 0:
		current = chapters[at] as StoryChapter

	if ended_chapter != null and current != null and ended_chapter != current:
		card["prior_head"] = PRIOR_HEAD_FMT % [chapters.find(ended_chapter) + 1, ended_chapter.title]
		card["prior"] = end_text(ended_chapter, str(ended.get("end", "")))
	card["head"] = CARD_HEAD if current == null else CARD_HEAD_FMT % [at + 1, current.title]
	if current != null and current.mood_text != "":
		card["mood"] = current.mood_text

	var body := ""
	if opened_chapter != null:
		body = opened_chapter.open_text
	elif ended_chapter != null and ended_chapter == current:
		body = end_text(ended_chapter, str(ended.get("end", "")))
	elif retry_day > 0 and current != null:
		body = current.retry_text.replace("%d", str(retry_day))
	elif current != null:
		body = _waiting_line(flags, at, current, day)
	if body != "":
		card["body"] = body

	var progress := StoryLine.progress(flags, chapters, day, reputation, tales)
	if not progress.is_empty():
		var knot_need := int(progress["knots_need"])
		if bool(progress["all_but_day"]):
			card["progress"] = (PROGRESS_DAY_KNOT_FMT if knot_need > 0 else PROGRESS_DAY_FMT) % int(progress["day_need"])
		else:
			var line: String = PROGRESS_FMT % [int(progress["reputation"]), int(progress["reputation_need"]),
				int(progress["done"]), int(progress["done_need"])]
			if knot_need > 0:
				line += PROGRESS_KNOT_FMT % [int(progress["knots"]), knot_need]
			card["progress"] = line
	return card


## 열린 채 기다리는 날의 틀의 말(결정 1605 body ④). 열린 장이 아니면 빈 글.
static func _waiting_line(flags: PackedStringArray, at: int, chapter: StoryChapter, day: int) -> String:
	var st := StoryLine.state(flags, chapter.id)
	if str(st["state"]) != StoryLine.OPEN:
		return ""
	var first := int(st["first"])
	if first > day:
		return WAIT_DAY_FMT % [first, at + 1]
	var back := TaleLine.back_day(flags, chapter.key_tale)
	if back > 0:
		return WAIT_BACK_FMT % [at + 1, back]
	return WAIT_NOW_FMT % (at + 1)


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
