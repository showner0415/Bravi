class_name DialoguePages
extends RefCounted
## 카운터 사연의 쪽 나눔과 넘기는 길의 순수한 셈(계획 U01 결정 6001 · 6005 · 6008). 상태가 없다.

## 문단이 이보다 길면 문장 경계에서 한 번 더 나눈다. 평균 넘김 1.0~2.0에 맞춘 값(결정 6012, T601이 잰다).
const SOFT_MAX := 110
## 나눈 두 조각의 최소 길이.
const MIN_PIECE := 25
## 한 사연의 쪽 수 상한 — 넘김은 많아야 3번(결정 6001).
const MAX_PAGES := 4
## 앞 넘김 뒤 이 시간 안의 넘김은 무시한다(빠른 두 번 누름 = 한 쪽, 결정 6004).
const PAGE_GUARD_MSEC := 200
## 줄 수 어림의 한 줄 글자 수(너비 786 · 글자 20, 결정 6019). T609가 모든 사연으로 잰다.
const CHARS_PER_LINE := 38
## 마지막 앞 쪽의 어림이 이 줄 이하면 작은 풍선으로 듣는다(결정 6015).
const SMALL_BUBBLE_LINES := 5
## 공용 맞장구(결정 6005). 앞 쪽의 내용을 짐작하지 않는 말만 둔다.
const REPLIES: Array[String] = [
	"그래서 어찌 되었소?",
	"흠, 계속하시오.",
	"듣고 있소.",
	"계속 듣겠소.",
	"어디, 더 들어 봅시다.",
	"음, 그래서?",
	"허, 그랬소?",
	"이어서 하시오.",
]

const _STOPS := ".?!…"
const _CLOSERS := "\"”’」』)"

## FOLLOW는 화면이 현재 씬이고 설정이 허락할 때만 쪽으로 든다(결정 6008).
enum Mode { FOLLOW, ALL_AT_ONCE, PAGED }


## 쪽마다 끝 자리(글 안의 위치, 그 자리는 안 듦). 마지막은 늘 text.length()다(결정 6001).
static func page_ends(text: String) -> PackedInt32Array:
	var groups: Array[PackedInt32Array] = []
	var start := 0
	while start <= text.length():
		var stop := text.find("\n", start)
		if stop < 0:
			stop = text.length()
		if not text.substr(start, stop - start).strip_edges().is_empty():
			groups.append(_paragraph_ends(text, start, stop))
		start = stop + 1
	var total := 0
	for group in groups:
		total += group.size()
	var idx := groups.size() - 1
	while total > MAX_PAGES and idx >= 0:
		if groups[idx].size() > 1:
			var last: int = groups[idx][groups[idx].size() - 1]
			total -= groups[idx].size() - 1
			groups[idx] = PackedInt32Array([last])
		idx -= 1
	var ends := PackedInt32Array()
	for group in groups:
		ends.append_array(group)
	if ends.size() > MAX_PAGES:
		ends = ends.slice(0, MAX_PAGES - 1)
		ends.append(text.length())
	if ends.is_empty():
		ends.append(text.length())
	ends[ends.size() - 1] = text.length()
	return ends


## count쪽까지 보이는 글. 마지막 쪽이면 text 그대로다(다 펼친 꼴 = 지금 꼴, 결정 6002).
static func revealed(text: String, ends: PackedInt32Array, count: int) -> String:
	var shown := maxi(count, 1)
	if shown >= ends.size():
		return text
	return text.substr(0, ends[shown - 1]).strip_edges(false, true)


## 글꼴 없이 셈하는 줄 수 어림(문단마다 올림, 빈 문단도 한 줄 — 결정 6019).
static func estimated_lines(text: String) -> int:
	var total := 0
	for p in text.split("\n", true):
		total += maxi(1, ceili(float(p.length()) / CHARS_PER_LINE))
	return total


## 쪽이 둘 이상이고 마지막 앞 쪽이 작은 풍선에 들면 true(결정 6015).
static func fits_small_bubble(text: String, ends: PackedInt32Array) -> bool:
	if ends.size() < 2:
		return false
	return estimated_lines(revealed(text, ends, ends.size() - 1)) <= SMALL_BUBBLE_LINES


static func reply_text(base: int, page: int) -> String:
	return REPLIES[posmod(base + page, REPLIES.size())]


static func wants_pages(mode: int, current_scene: bool, all_at_once: bool, heard: bool, pages: int) -> bool:
	if pages <= 1 or heard:
		return false
	if mode == Mode.ALL_AT_ONCE:
		return false
	if mode == Mode.PAGED:
		return true
	return current_scene and not all_at_once


static func too_soon(last_msec: int, now_msec: int) -> bool:
	return now_msec - last_msec < PAGE_GUARD_MSEC


static func _paragraph_ends(text: String, begin: int, finish: int) -> PackedInt32Array:
	var out := PackedInt32Array()
	if finish - begin > SOFT_MAX:
		var cut := _best_cut(text, begin, finish)
		if cut > 0:
			out.append(cut)
	out.append(finish)
	return out


## 문장 부호(닫는 따옴표 · 괄호가 이어지면 그 뒤) 다음이 빈칸인 자리 가운데, 두 조각이 MIN_PIECE 이상이고 문단 가운데에 가장 가까운 것. 없으면 -1.
static func _best_cut(text: String, begin: int, finish: int) -> int:
	var best := -1
	var best_gap := 1000000.0
	var mid := (begin + finish) / 2.0
	for i in range(begin, finish):
		var ch: String = text[i]
		if not _STOPS.contains(ch):
			continue
		var j := i + 1
		while j < finish and _CLOSERS.contains(text[j]):
			j += 1
		if j >= finish or not _is_gap(text[j]):
			continue
		var next_start := j
		while next_start < finish and _is_gap(text[next_start]):
			next_start += 1
		if j - begin < MIN_PIECE or finish - next_start < MIN_PIECE:
			continue
		var gap := absf(j - mid)
		if gap < best_gap:
			best_gap = gap
			best = j
	return best


static func _is_gap(ch: String) -> bool:
	return ch == " " or ch == "　"
