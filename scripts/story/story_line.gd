class_name StoryLine
extends RefCounted
## 메인 이야기의 장을 flags의 글로 읽고 적는 순수 함수(계획 065 결정 1583 · 1584 · 1588 · 1589). 상태가 없고, 받은 flags는 고치지 않는다.
## 표시: story.open.<장>.<첫날>.<갈래>[.<진 횟수>] · story.done.<장>.<첫날>.<끝>.<해낸 수> · story.tally.<n> · story.act.<막> · story.end.<장>.<끝>. id는 [a-z0-9_]라 점으로 쪼갠다.

const OPEN_PREFIX := "story.open."
const DONE_PREFIX := "story.done."
const TALLY_PREFIX := "story.tally."
const TALLY_MAX := 9999
## 막 표시와 장 끝 표시(결정 2184). 읽는 쪽은 보지 않는다 — 접두가 점까지라 story.ending.*과 안 겹친다.
const ACT_PREFIX := "story.act."
const END_PREFIX := "story.end."
## 연계의 맺음 표시(knot.<연계>)와 끝 표시의 접두(chain.<연계>.<판>) — 결정 2031 · 2002.
const KNOT_PREFIX := "knot."
const CHAIN_PREFIX := "chain."
const BASE_BRANCH := "base"
const END_KEPT := "kept"
const END_FAILED := "failed"
const END_DECLINED := "declined"
## TaleLine.CLOSED_PREFIX와 같은 글(두 스크립트가 서로를 부르지 않게 따로 둔다).
const TALE_CLOSED_PREFIX := "tale_closed."
## 첫머리의 글 판을 본 표시(계획 065a 결정 1602).
const PROLOGUE_FLAG := "story.prologue"
## 막간 판을 본 표시(결정 2689).
const INTERLUDE_PREFIX := "story.interlude."
const NONE := "none"
const OPEN := "open"
const DONE := "done"


# ---------------------------------------------------------------- 표시의 짓기와 읽기

static func open_flag(chapter_id: String, first_day: int, branch: String, losses := 0) -> String:
	var text := "%s%s.%d.%s" % [OPEN_PREFIX, chapter_id, first_day, branch]
	return text if losses <= 0 else "%s.%d" % [text, losses]


static func done_flag(chapter_id: String, first_day: int, end: String, done_at: int) -> String:
	return "%s%s.%d.%s.%d" % [DONE_PREFIX, chapter_id, first_day, end, mini(done_at, TALLY_MAX)]


static func act_flag(act: int) -> String:
	return "%s%d" % [ACT_PREFIX, act]


static func end_flag(chapter_id: String, end: String) -> String:
	return "%s%s.%s" % [END_PREFIX, chapter_id, end]


## 상태가 none이 아닌 장마다 막 표시, done인 장마다 장 끝 표시를 없을 때만 더한다(옛 저장의 채움 — 결정 2184).
static func with_marks(flags: PackedStringArray, chapters: Array) -> PackedStringArray:
	var out := flags.duplicate()
	for entry in chapters:
		var chapter := entry as StoryChapter
		if chapter == null:
			continue
		var st := state(flags, chapter.id)
		if str(st["state"]) == NONE:
			continue
		var act_mark := act_flag(maxi(chapter.act, 1))
		if not out.has(act_mark):
			out.append(act_mark)
		if str(st["state"]) == DONE:
			var end_mark := end_flag(String(chapter.id), str(st["end"]))
			if not out.has(end_mark):
				out.append(end_mark)
	return out


## 막의 규칙(결정 2183): 첫 장 막 1, 줄지 않음, 한 번에 1보다 크게 오르지 않음, 1 미만 없음. 비면 통과.
static func act_problems(chapters: Array) -> PackedStringArray:
	var out := PackedStringArray()
	var prev := 0
	for i in chapters.size():
		var chapter := chapters[i] as StoryChapter
		if chapter == null:
			continue
		var act := chapter.act
		if act < 1:
			out.append("%s: 막 %d은 1 미만" % [chapter.id, act])
		if i == 0 and act != 1:
			out.append("%s: 첫 장의 막은 1이어야 한다(%d)" % [chapter.id, act])
		if i > 0 and act < prev:
			out.append("%s: 막이 줄었다(%d -> %d)" % [chapter.id, prev, act])
		if i > 0 and act > prev + 1:
			out.append("%s: 막이 건너뛰었다(%d -> %d)" % [chapter.id, prev, act])
		prev = act
	return out


## 한 장의 상태: {state: none|open|done, first, branch, losses, end, done_at}. 표시가 둘 이상이면 done을 믿고 open은 버린다(손으로 고친 저장).
static func state(flags: PackedStringArray, chapter_id: StringName) -> Dictionary:
	var out := {"state": NONE, "first": 0, "branch": "", "losses": 0, "end": "", "done_at": 0}
	var id := String(chapter_id)
	for flag in flags:
		if flag.begins_with(DONE_PREFIX):
			var parts := flag.substr(DONE_PREFIX.length()).split(".")
			if parts.size() == 4 and parts[0] == id and parts[1].is_valid_int() and parts[3].is_valid_int():
				out = {"state": DONE, "first": parts[1].to_int(), "branch": "", "losses": 0, "end": parts[2], "done_at": parts[3].to_int()}
				return out
	for flag in flags:
		if flag.begins_with(OPEN_PREFIX):
			var parts := flag.substr(OPEN_PREFIX.length()).split(".")
			if parts.size() < 3 or parts.size() > 4 or parts[0] != id or not parts[1].is_valid_int():
				continue
			var losses := 0
			if parts.size() == 4:
				if not parts[3].is_valid_int():
					continue
				losses = parts[3].to_int()
			if str(out["state"]) == NONE or parts[1].to_int() > int(out["first"]):
				out = {"state": OPEN, "first": parts[1].to_int(), "branch": parts[2], "losses": losses, "end": "", "done_at": 0}
	return out


## 지금까지 해낸 수(story.tally.<n> — 여럿이면 가장 큰 것). 없으면 0.
static func tally(flags: PackedStringArray) -> int:
	var found := 0
	for flag in flags:
		if flag.begins_with(TALLY_PREFIX):
			var tail := flag.substr(TALLY_PREFIX.length())
			if tail.is_valid_int():
				found = maxi(found, mini(tail.to_int(), TALLY_MAX))
	return found


## 해낸 수를 n으로 바꿔 적은 새 flags(9999에서 멈춘다).
static func with_tally(flags: PackedStringArray, n: int) -> PackedStringArray:
	var out := _without_prefix(flags, TALLY_PREFIX)
	out.append("%s%d" % [TALLY_PREFIX, clampi(n, 0, TALLY_MAX)])
	return out


## 장의 첫날(open 또는 done의 첫날). 표시가 없으면 0.
static func chapter_first_day(flags: PackedStringArray, chapter_id: StringName) -> int:
	return int(state(flags, chapter_id)["first"])


static func find(chapters: Array, chapter_id: StringName) -> StoryChapter:
	for entry in chapters:
		var chapter := entry as StoryChapter
		if chapter != null and chapter.id == chapter_id:
			return chapter
	return null


## 이야기 id가 열쇠 또는 곁인 장. 없으면 null.
static func chapter_of_tale(chapters: Array, tale_id: StringName) -> StoryChapter:
	for entry in chapters:
		var chapter := entry as StoryChapter
		if chapter != null and (chapter.key_tale == tale_id or chapter.side_tales.has(tale_id)):
			return chapter
	return null


## 소문자 · 숫자 · 밑줄이고 1~max_len자(결정 1583의 글자 규칙).
static func id_ok(text: String, max_len: int) -> bool:
	if text.is_empty() or text.length() > max_len:
		return false
	for i in text.length():
		var c := text.unicode_at(i)
		var ok := (c >= 97 and c <= 122) or (c >= 48 and c <= 57) or c == 95
		if not ok:
			return false
	return true


# ---------------------------------------------------------------- 문 · 끝 · 읽기

## 갈래의 첫 맞음(결정 1574). 맞는 것이 없거나 갈래가 없으면 "base". 문이 열릴 때 한 번 부르고 굳힌다.
static func pick_branch(chapter: StoryChapter, flags: PackedStringArray) -> String:
	for branch in chapter.branches:
		if branch == null or not _has_all(flags, branch.requires_flags):
			continue
		if branch.after_chapter != &"":
			var prior := state(flags, branch.after_chapter)
			if str(prior["state"]) != DONE:
				continue
			if branch.after_end != "" and str(prior["end"]) != branch.after_end:
				continue
		return String(branch.id)
	return BASE_BRANCH


## 맺은 연계(결정 2031): knot.<c> · 판 하나의 tale_closed · 마감이 지났는데 끝 표시가 없는 판 가운데 하나라도 있는 연계. 정렬해 돌려준다. day는 폐점하는 날.
static func knotted(flags: PackedStringArray, tales: Array, day: int) -> PackedStringArray:
	var chains := {}
	for entry in tales:
		var tale := entry as TaleData
		if tale == null or tale.chain == &"":
			continue
		chains[String(tale.chain)] = true
	var out := PackedStringArray()
	for chain_id in chains:
		if _chain_knotted(flags, tales, StringName(chain_id), day):
			out.append(String(chain_id))
	out.sort()
	return out


static func knots(flags: PackedStringArray, tales: Array, day: int) -> int:
	return knotted(flags, tales, day).size()


## 다음 장의 문이 열리는 길(결정 2033): "gates"(지금의 문) · "latest"(늦어도의 날) · ""(닫힘).
static func open_via(flags: PackedStringArray, chapters: Array, day: int, reputation: int, tales := []) -> String:
	var at := _next_index(flags, chapters)
	if at < 0:
		return ""
	var chapter := chapters[at] as StoryChapter
	if str(state(flags, chapter.id)["state"]) != NONE:
		return ""
	if _gates_pass(flags, chapters, at, day, reputation, tales):
		return "gates"
	var latest := _latest_need(flags, chapters, at)
	if latest > 0 and day + 1 >= latest:
		return "latest"
	return ""


## 폐점(day)에 들어설 때: 아직 열리지 않은 첫 장 하나의 문(평판 · 해낸 수 · 날 · 플래그 · 매듭, 또는 늦어도의 날)이 차면 그 장의 문을 연다(첫날 = day + 1). 한 폐점에 문은 많아야 하나다.
static func on_close(flags: PackedStringArray, chapters: Array, day: int, reputation: int, tales := []) -> PackedStringArray:
	var out := flags.duplicate()
	if open_via(flags, chapters, day, reputation, tales) == "":
		return with_marks(out, chapters)
	var chapter := chapters[_next_index(flags, chapters)] as StoryChapter
	out.append(open_flag(String(chapter.id), day + 1, pick_branch(chapter, flags)))
	return with_marks(out, chapters)


## 맡아 정산한 뒤(해낸 수는 DayState가 먼저 올린다). 열린 장의 열쇠만 장을 끝내거나 다시 청하게 한다.
static func on_settle(flags: PackedStringArray, chapters: Array, tale_id: StringName, success: bool, day: int) -> PackedStringArray:
	var chapter := _open_key_chapter(flags, chapters, tale_id)
	if chapter == null:
		return flags.duplicate()
	var st := state(flags, chapter.id)
	var id := String(chapter.id)
	if success:
		return _closed(flags, id, int(st["first"]), END_KEPT)
	var losses := int(st["losses"])
	if losses < chapter.retry_limit:
		var out := _without_prefix(flags, OPEN_PREFIX + id + ".")
		out.append(open_flag(id, day + chapter.retry_wait_days, str(st["branch"]), losses + 1))
		return out
	return _closed(flags, id, int(st["first"]), END_FAILED)


## 돌려보낸 뒤(TaleLine.on_decline 다음의 flags를 받는다). 열쇠가 그 돌려보냄으로 닫혔으면 declined, 더 찾아오면 장은 열린 채다.
static func on_decline(flags: PackedStringArray, chapters: Array, tale_id: StringName) -> PackedStringArray:
	var chapter := _open_key_chapter(flags, chapters, tale_id)
	if chapter == null or not flags.has(TALE_CLOSED_PREFIX + String(tale_id)):
		return flags.duplicate()
	return _closed(flags, String(chapter.id), chapter_first_day(flags, chapter.id), END_DECLINED)


static func interlude_flag(act: int) -> String:
	return "%s%d" % [INTERLUDE_PREFIX, act]


## 목록에서 act가 같은 마지막 장. 없으면 null.
static func act_last(chapters: Array, act: int) -> StoryChapter:
	var found: StoryChapter = null
	for entry in chapters:
		var chapter := entry as StoryChapter
		if chapter != null and chapter.act == act:
			found = chapter
	return found


## 지금 서 있는 막간의 장(결정 2691): 열렸거나 끝난 가장 뒤 장이 끝났고, 그 막의 마지막 장이며, 막간 제목이 있다. 다음 막의 장이 열리면 null.
static func interlude_now(flags: PackedStringArray, chapters: Array) -> StoryChapter:
	var current: StoryChapter = null
	for entry in chapters:
		var chapter := entry as StoryChapter
		if chapter != null and str(state(flags, chapter.id)["state"]) != NONE:
			current = chapter
	if current == null or str(state(flags, current.id)["state"]) != DONE:
		return null
	if current.interlude_title == "" or act_last(chapters, current.act) != current:
		return null
	return current


## 막간이 서 있고 아직 판을 보지 않은 장.
static func interlude_pending(flags: PackedStringArray, chapters: Array) -> StoryChapter:
	var chapter := interlude_now(flags, chapters)
	if chapter == null or flags.has(interlude_flag(chapter.act)):
		return null
	return chapter


## 끈 풀린 칼집(결정 2692): 칼집을 푸는 장이 kept로 끝났고 그 막간 판을 봤다.
static func scabbard_untied(flags: PackedStringArray, chapters: Array) -> bool:
	for entry in chapters:
		var chapter := entry as StoryChapter
		if chapter == null or not chapter.unties_scabbard or chapter.interlude_title == "":
			continue
		var st := state(flags, chapter.id)
		if str(st["state"]) == DONE and str(st["end"]) == END_KEPT and flags.has(interlude_flag(chapter.act)):
			return true
	return false


## 마지막 장이 끝났는가.
static func finished(flags: PackedStringArray, chapters: Array) -> bool:
	return not chapters.is_empty() and str(state(flags, (chapters[chapters.size() - 1] as StoryChapter).id)["state"]) == DONE


## 마지막 장의 끝(kept · failed · declined). 안 끝났으면 빈 글.
static func ending(flags: PackedStringArray, chapters: Array) -> String:
	if not finished(flags, chapters):
		return ""
	return str(state(flags, (chapters[chapters.size() - 1] as StoryChapter).id)["end"])


## 다음 장(열리지 않은 첫 장)의 진행: {chapter, reputation, reputation_need, done, done_need, day_need, knots, knots_need, latest_need, all_but_day}. 열려 있거나 다 끝났으면 빈 사전.
## day는 폐점하는 오늘이라 장의 첫날은 day + 1이다. all_but_day = 평판 · 해낸 수 · 플래그 · 매듭은 찼고 날 · 뜸만 막는다(결정 1580 · 2035).
static func progress(flags: PackedStringArray, chapters: Array, day: int, reputation: int, tales := []) -> Dictionary:
	var at := _next_index(flags, chapters)
	if at < 0:
		return {}
	var chapter := chapters[at] as StoryChapter
	if str(state(flags, chapter.id)["state"]) != NONE:
		return {}
	var done := _done_since(flags, chapters, at)
	var day_need := _day_need(flags, chapters, at)
	var toward := _knots_toward(chapter, knotted(flags, tales, day))
	var others := reputation >= chapter.min_reputation and done >= chapter.min_done and _has_all(flags, chapter.requires_flags) and toward.x >= toward.y
	return {"chapter": String(chapter.id), "reputation": reputation, "reputation_need": chapter.min_reputation, "done": done,
		"done_need": chapter.min_done, "day_need": day_need, "knots": toward.x, "knots_need": toward.y,
		"latest_need": _latest_need(flags, chapters, at), "all_but_day": others and day + 1 < day_need}


## 사연에 끼우는 글: 열린 장이 다시 청한 판이면 retry_paragraphs[진 횟수 − 1], 아니면 굳힌 갈래의 문단. 없으면 빈 글.
static func paragraph(chapter: StoryChapter, flags: PackedStringArray) -> String:
	if chapter == null:
		return ""
	var st := state(flags, chapter.id)
	if str(st["state"]) != OPEN:
		return ""
	var losses := int(st["losses"])
	if losses > 0 and losses <= chapter.retry_paragraphs.size():
		return chapter.retry_paragraphs[losses - 1]
	for branch in chapter.branches:
		if branch != null and String(branch.id) == str(st["branch"]):
			return branch.paragraph
	return ""


# ---------------------------------------------------------------- 안쪽

## 아직 done이 아닌 첫 장의 자리(없으면 −1).
static func _next_index(flags: PackedStringArray, chapters: Array) -> int:
	for i in chapters.size():
		var chapter := chapters[i] as StoryChapter
		if chapter != null and str(state(flags, chapter.id)["state"]) != DONE:
			return i
	return -1


## 앞 장이 끝난 뒤에 해낸 수. 첫 장은 지금 해낸 수.
static func _done_since(flags: PackedStringArray, chapters: Array, at: int) -> int:
	if at <= 0:
		return tally(flags)
	var prior := state(flags, (chapters[at - 1] as StoryChapter).id)
	return tally(flags) - int(prior["done_at"])


## 장 at의 첫날이 되려면 이 날 이상이어야 한다(min_day와 앞 장의 첫날 + gap_days 중 큰 쪽).
static func _day_need(flags: PackedStringArray, chapters: Array, at: int) -> int:
	var chapter := chapters[at] as StoryChapter
	var need := chapter.min_day
	if at > 0:
		var prior := state(flags, (chapters[at - 1] as StoryChapter).id)
		need = maxi(need, int(prior["first"]) + chapter.gap_days)
	return need


static func _gates_pass(flags: PackedStringArray, chapters: Array, at: int, day: int, reputation: int, tales := []) -> bool:
	var chapter := chapters[at] as StoryChapter
	var toward := _knots_toward(chapter, knotted(flags, tales, day))
	return reputation >= chapter.min_reputation and _done_since(flags, chapters, at) >= chapter.min_done \
		and day + 1 >= _day_need(flags, chapters, at) and _has_all(flags, chapter.requires_flags) and toward.x >= toward.y


## 유효 매듭 Vector2i(k, M)(결정 2032): M = max(min_knots, 꼭 맺을 수), k = 꼭 맺은 수 + min(그 밖에 맺은 수, M − 꼭 맺을 수).
static func _knots_toward(chapter: StoryChapter, knotted_ids: PackedStringArray) -> Vector2i:
	var required := chapter.requires_knots
	var need := maxi(chapter.min_knots, required.size())
	if need <= 0:
		return Vector2i(0, 0)
	var inside := 0
	for id in required:
		if knotted_ids.has(String(id)):
			inside += 1
	var outside := knotted_ids.size() - inside
	return Vector2i(inside + mini(outside, need - required.size()), need)


## 늦어도로 열리는 첫날(결정 2033): latest_day와 앞 장 첫날 + gap_days 가운데 큰 쪽. latest_day가 0이면 0.
static func _latest_need(flags: PackedStringArray, chapters: Array, at: int) -> int:
	var chapter := chapters[at] as StoryChapter
	if chapter.latest_day <= 0:
		return 0
	var need := chapter.latest_day
	if at > 0:
		var prior := state(flags, (chapters[at - 1] as StoryChapter).id)
		need = maxi(need, int(prior["first"]) + chapter.gap_days)
	return need


static func _chain_knotted(flags: PackedStringArray, tales: Array, chain: StringName, day: int) -> bool:
	if flags.has(KNOT_PREFIX + String(chain)):
		return true
	for entry in tales:
		var tale := entry as TaleData
		if tale == null or tale.chain != chain:
			continue
		if flags.has(TALE_CLOSED_PREFIX + String(tale.id)):
			return true
		if tale.until_day > 0 and day >= tale.until_day and not _tale_done(tale, flags):
			return true
	return false


## 끝 표시(결정 2031 ③): 의뢰와 짝의 sets_flags가 비지 않았고 모두 flags에 있다.
static func _tale_done(tale: TaleData, flags: PackedStringArray) -> bool:
	var marks := PackedStringArray()
	if tale.commission != null:
		marks.append_array(tale.commission.sets_flags)
		if tale.commission.partner != null:
			marks.append_array(tale.commission.partner.sets_flags)
	if marks.is_empty():
		return false
	for mark in marks:
		if not flags.has(mark):
			return false
	return true


## tale_id가 열쇠인 장 가운데 지금 열려 있는 장.
static func _open_key_chapter(flags: PackedStringArray, chapters: Array, tale_id: StringName) -> StoryChapter:
	for entry in chapters:
		var chapter := entry as StoryChapter
		if chapter != null and chapter.key_tale == tale_id and str(state(flags, chapter.id)["state"]) == OPEN:
			return chapter
	return null


## 장의 open 표시를 done으로 바꿔 적는다. done_at은 지금의 해낸 수.
static func _closed(flags: PackedStringArray, id: String, first_day: int, end: String) -> PackedStringArray:
	var out := _without_prefix(flags, OPEN_PREFIX + id + ".")
	out.append(done_flag(id, first_day, end, tally(flags)))
	var end_mark := end_flag(id, end)
	if not out.has(end_mark):
		out.append(end_mark)
	return out


static func _has_all(flags: PackedStringArray, needed: PackedStringArray) -> bool:
	for flag in needed:
		if flag != "" and not flags.has(flag):
			return false
	return true


static func _without_prefix(flags: PackedStringArray, prefix: String) -> PackedStringArray:
	var kept := PackedStringArray()
	for flag in flags:
		if not flag.begins_with(prefix):
			kept.append(flag)
	return kept
