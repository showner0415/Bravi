extends RefCounted
## T422 · T423 · T424 · T425: 인물 노트(계획 093, 결정 2192~2194)의 이름 · 노트의 꼴 · 판의 셈(INFO) · 플래그 고아.
## 판정은 순수 함수(입력 → 문제 목록)이고, 테스트마다 실제 데이터에 문제 0과 글 안의 나쁜 표본이 잡힘을 함께 단언한다. 로드한 자원은 고치지 않는다.

const Tables := preload("res://tests/story_tables.gd")

const NOTES_PATH := "res://docs/story/characters.md"
const SCHEDULE_PATH := "res://data/day_schedule.tres"
const COMMISSION_DIR := "res://data/commissions"
const OPPONENT_DIR := "res://data/opponents"

## 073이 true로 바꾸면 문턱 모자람이 실패가 된다(결정 2194). 그 전에는 INFO 줄만 찍는다.
const STRICT := false
## 갈래 → 문턱: games = 판 수, stages = 단계 수(되풀이 의뢰인만). 예정은 셈 밖. guest의 1은 임시(지금 0명).
const THRESHOLDS := {
	"recurring_opponent": {"games": 4},
	"recurring_client": {"games": 4, "stages": 3},
	"main": {"games": 4},
	"guest": {"games": 1},
}
## 모든 이름이 판 셋 이상(결정 2169).
const MIN_GAMES := 3

const BASE_FIELDS: Array[String] = ["이름", "겉의 바람", "속의 필요", "장점이 곧 약점", "바뀜의 궤적", "한 번의 놀라움", "나오는 판"]
const BLADE_FIELD := "칼과 사연"
const TRAJECTORY_FIELD := "바뀜의 궤적"
const PATHS_FIELD := "나오는 판"
const PLANNED_FIELD := "예정"
const MARK_FIELDS: Array[String] = ["겉의 바람", "속의 필요", "장점이 곧 약점", "한 번의 놀라움"]
const STAGES: Array[String] = ["S0", "S1", "S2", "S3", "S4"]
const NOTE_ONLY := "〔노트만 → "


func list(_tree: SceneTree) -> Array:
	return [
		{"id": "T422", "name": "인물 이름(2193): 의뢰인 끝 낱말과 상대 이름이 표에 있고 · 예정은 데이터에 안 서고 · 직함은 한 파일에만", "fn": t422_names},
		{"id": "T423", "name": "인물 노트의 꼴(2192): 머리 = id · 칸 일곱(상대 여덟) · S0~S4 · 보임 표시 · 나오는 판의 경로", "fn": t423_notes},
		{"id": "T424", "name": "판의 셈(2194, INFO): 셈 함수 — 한 파일은 하나 · 짝의 상대 · 낱말 머리 · 단계 수 · 문턱 줄", "fn": t424_counts},
		{"id": "T425", "name": "플래그 고아 0(2192): 궤적의 백틱 플래그가 데이터에 있고 story.open · story.done은 안 쓴다", "fn": t425_flags},
	]


func cleanup() -> void:
	pass


# ================================================================ 도우미

func _ok(errs: Array[String]) -> String:
	return "OK" if errs.is_empty() else ", ".join(errs)


func _expect(errs: Array[String], cond: bool, message: String) -> void:
	if not cond:
		errs.append(message)


func _has(problems: Array[String], needle: String) -> bool:
	for problem in problems:
		if problem.contains(needle):
			return true
	return false


func _res_exists(path: String) -> bool:
	return ResourceLoader.exists(path)


func _tres_paths(dir: String) -> Array[String]:
	var out: Array[String] = []
	for file in DirAccess.get_files_at(dir):
		if file.ends_with(".tres"):
			out.append(dir.path_join(file))
	for sub in DirAccess.get_directories_at(dir):
		out.append_array(_tres_paths(dir.path_join(sub)))
	out.sort()
	return out


func _res_path(res: Resource, fallback: String) -> String:
	return res.resource_path if not res.resource_path.is_empty() else fallback


func _entry_of(c: Commission, path: String) -> Dictionary:
	var flags := PackedStringArray()
	flags.append_array(c.sets_flags)
	flags.append_array(c.success_flags)
	flags.append_array(c.requires_flags)
	flags.append_array(c.excluded_flags)
	var opp_name := ""
	if c.opponent != null:
		opp_name = c.opponent.display_name
	return {"path": path, "client": c.client_name, "opponent": opp_name, "flags": flags}


func _commission_entries() -> Array:
	var out: Array = []
	for path in _tres_paths(COMMISSION_DIR):
		var c := load(path) as Commission
		if c != null:
			out.append(_entry_of(c, path))
	return out


func _opponent_names() -> Array:
	var out: Array = []
	for path in _tres_paths(OPPONENT_DIR):
		var o := load(path) as OpponentData
		if o != null:
			out.append(o.display_name)
	return out


## (b)의 입력: DaySchedule.tales의 이야기 의뢰와 그 partner. partner는 바깥 파일이거나 안의 자원일 수 있다.
func _tale_entries(sched: DaySchedule) -> Array:
	var out: Array = []
	for tale in sched.tales:
		if tale == null or tale.commission == null:
			continue
		out.append(_entry_of(tale.commission, _res_path(tale.commission, "tale:" + String(tale.id))))
		var partner := tale.commission.partner
		if partner != null:
			out.append(_entry_of(partner, _res_path(partner, "partner:" + String(tale.id))))
	return out


func _news_texts(sched: DaySchedule) -> Array:
	var out: Array = []
	for item in sched.news:
		if item != null:
			out.append(item.text)
	return out


func _opponent_ids(characters: Dictionary) -> Array:
	var out: Array = []
	for opp_name: String in _opponent_names():
		if characters.has(opp_name):
			out.append(characters[opp_name])
	return out


func _known_flags(entries: Array, tale_entries: Array, sched: DaySchedule) -> PackedStringArray:
	var out := PackedStringArray()
	for group: Array in [entries, tale_entries]:
		for entry: Dictionary in group:
			out.append_array(entry["flags"])
	for chapter in sched.chapters:
		if chapter == null:
			continue
		out.append_array(chapter.requires_flags)
		for branch in chapter.branches:
			if branch != null:
				out.append_array(branch.requires_flags)
		out.append(StoryLine.act_flag(maxi(chapter.act, 1)))
		for end_kind in [StoryLine.END_KEPT, StoryLine.END_FAILED, StoryLine.END_DECLINED]:
			out.append(StoryLine.end_flag(String(chapter.id), end_kind))
	for item in sched.news:
		if item != null:
			out.append_array(item.requires_flags)
			out.append_array(item.excluded_flags)
	for tale in sched.tales:
		if tale != null:
			out.append(StoryLine.TALE_CLOSED_PREFIX + String(tale.id))
	return out


func _real_notes() -> Dictionary:
	return parse_notes(FileAccess.get_file_as_string(NOTES_PATH))


# ================================================================ 글 읽기(순수)

func end_word(client: String) -> String:
	var words := client.split(" ", false)
	return "" if words.is_empty() else words[words.size() - 1]


func _is_id(text: String) -> bool:
	if text.is_empty():
		return false
	for i in text.length():
		var code := text.unicode_at(i)
		if not ((code >= 97 and code <= 122) or code == 95):
			return false
	return true


func _is_letter(code: int) -> bool:
	return (code >= 0xAC00 and code <= 0xD7A3) or (code >= 0x3131 and code <= 0x318E) \
		or (code >= 48 and code <= 57) or (code >= 65 and code <= 90) or (code >= 97 and code <= 122)


## 줄 단위로 읽는다. ```로 여닫는 블록 안은 건너뛴다. 반환: sections(id → 줄들) · dups(두 번 나온 머리).
func parse_notes(text: String) -> Dictionary:
	var sections := {}
	var dups: Array[String] = []
	var current := ""
	var in_fence := false
	for raw in text.split("\n"):
		var line: String = raw.trim_suffix("\r")
		if line.strip_edges().begins_with("```"):
			in_fence = not in_fence
			continue
		if in_fence:
			continue
		if line.begins_with("## "):
			var head := line.substr(3)
			if _is_id(head):
				if sections.has(head):
					dups.append(head)
				else:
					sections[head] = []
				current = head
			else:
				current = ""
		elif current != "":
			(sections[current] as Array).append(line)
	return {"sections": sections, "dups": dups}


## 위 칸 줄("- 라벨: 값") → 라벨: 줄 전체.
func _fields(lines: Array) -> Dictionary:
	var out := {}
	for raw in lines:
		var line: String = raw
		if not line.begins_with("- "):
			continue
		var colon := line.find(":")
		if colon < 0:
			continue
		var label := line.substr(2, colon - 2).strip_edges()
		if not out.has(label):
			out[label] = line
	return out


## 궤적 하위 줄("  - S0 …") → "S0": 줄 전체.
func _stage_lines(lines: Array) -> Dictionary:
	var out := {}
	for raw in lines:
		var line: String = raw
		if line.begins_with("  - S") and line.length() > 6 and line.substr(5, 1).is_valid_int():
			var key := line.substr(4, 2)
			if not out.has(key):
				out[key] = line
	return out


func _value(line: String) -> String:
	return line.substr(line.find(":") + 1).strip_edges()


func _has_mark(line: String) -> bool:
	return line.contains("〔판〕") or line.contains("〔비침〕") or line.contains(NOTE_ONLY)


func _ticks(line: String) -> Array[String]:
	var out: Array[String] = []
	var parts := line.split("`")
	for i in range(1, parts.size(), 2):
		out.append(parts[i])
	return out


# ================================================================ T422

## 의뢰 항목: {"path", "client"}. opp_names: 상대 display_name들.
func name_problems(entries: Array, opp_names: Array, characters: Dictionary, kinds: Dictionary, unnamed: Array) -> Array[String]:
	var out: Array[String] = []
	var uses := {}
	var title_uses := {}
	for entry: Dictionary in entries:
		var client: String = entry["client"]
		var path: String = entry["path"]
		if unnamed.has(client):
			title_uses[client] = int(title_uses.get(client, 0)) + 1
			continue
		var word := end_word(client)
		if not characters.has(word):
			out.append("[이름] %s의 의뢰인 '%s'(끝 낱말 '%s')가 CHARACTERS에도 UNNAMED에도 없다" % [path, client, word])
			continue
		var person: String = characters[word]
		uses[person] = int(uses.get(person, 0)) + 1
	for title: String in title_uses:
		if int(title_uses[title]) > 1:
			out.append("[이름] 직함 '%s'가 의뢰 파일 %d개에 쓰였다(하나만)" % [title, int(title_uses[title])])
	for opp_name: String in opp_names:
		if not characters.has(opp_name):
			out.append("[이름] 상대 '%s'가 CHARACTERS에 없다" % opp_name)
			continue
		var opp_id: String = characters[opp_name]
		uses[opp_id] = int(uses.get(opp_id, 0)) + 1
	var ids: Array = characters.values()
	for person_id: String in ids:
		if not kinds.has(person_id):
			out.append("[이름] %s가 CHARACTER_KINDS에 없다" % person_id)
			continue
		var count := int(uses.get(person_id, 0))
		if kinds[person_id] == "planned":
			if count > 0:
				out.append("[이름] 예정 %s가 데이터에 %d번 섰다(그 계획이 갈래를 바꿔야 한다)" % [person_id, count])
		elif count == 0:
			out.append("[이름] %s가 데이터에 한 번도 안 선다(갈래 %s)" % [person_id, kinds[person_id]])
	for kind_id: String in kinds:
		if not ids.has(kind_id):
			out.append("[이름] CHARACTER_KINDS의 %s가 CHARACTERS에 없다" % kind_id)
	return out


func t422_names() -> String:
	var errs: Array[String] = []
	var entries := _commission_entries()
	var opp_names := _opponent_names()
	_expect(errs, entries.size() > 0 and opp_names.size() > 0, "[①] 의뢰 · 상대 파일을 못 읽었다")
	var real := name_problems(entries, opp_names, Tables.CHARACTERS, Tables.CHARACTER_KINDS, Tables.UNNAMED)
	_expect(errs, real.is_empty(), "[①] 실제 데이터: %s" % "; ".join(real))

	# 나쁜 표본: 표에 없는 이름 · 두 번 쓰인 직함 · 데이터에 선 예정 id · 갈래에만 있는 id.
	var characters := {"가나": "aa", "다라": "bb", "마바": "cc"}
	var kinds := {"aa": "main", "bb": "main", "cc": "planned"}
	var good := name_problems([{"path": "a", "client": "노름꾼 가나", "opponent": ""}, {"path": "b", "client": "다라", "opponent": ""}], [], characters, kinds, [])
	_expect(errs, good.is_empty(), "[표본] 좋은 표본이 잡혔다: %s" % "; ".join(good))
	var kinds_extra := kinds.duplicate()
	kinds_extra["zz"] = "main"
	var bad := name_problems(
		[{"path": "a", "client": "노름꾼 가나", "opponent": ""}, {"path": "b", "client": "다라", "opponent": ""},
		{"path": "c", "client": "낯선 사람", "opponent": ""}, {"path": "d", "client": "행상인", "opponent": ""}, {"path": "e", "client": "행상인", "opponent": ""}],
		["마바", "모르는상대"], characters, kinds_extra, ["행상인"])
	_expect(errs, _has(bad, "'사람'"), "[표본] 표에 없는 이름이 안 잡혔다")
	_expect(errs, _has(bad, "'행상인'가 의뢰 파일 2개"), "[표본] 두 번 쓰인 직함이 안 잡혔다")
	_expect(errs, _has(bad, "예정 cc"), "[표본] 데이터에 선 예정 id가 안 잡혔다")
	_expect(errs, _has(bad, "'모르는상대'"), "[표본] 표에 없는 상대가 안 잡혔다")
	_expect(errs, _has(bad, "zz"), "[표본] 갈래에만 있는 id가 안 잡혔다")
	return _ok(errs)


# ================================================================ T423

## 노트의 꼴. parsed = parse_notes 결과, opp_ids = 상대인 id들, exists = 경로 → bool.
func note_problems(parsed: Dictionary, characters: Dictionary, kinds: Dictionary, opp_ids: Array, exists: Callable) -> Array[String]:
	var out: Array[String] = []
	var sections: Dictionary = parsed["sections"]
	var ids: Array = characters.values()
	for dup: String in parsed["dups"]:
		out.append("[노트] ## %s 머리가 두 번 나온다" % dup)
	for head: String in sections:
		if not ids.has(head):
			out.append("[노트] ## %s 머리가 표(CHARACTERS)에 없다" % head)
	for person_id: String in ids:
		if not sections.has(person_id):
			out.append("[노트] %s의 ## 머리가 없다" % person_id)
			continue
		var lines: Array = sections[person_id]
		var fields := _fields(lines)
		if kinds.get(person_id, "") == "planned":
			for plan_label in ["이름", PLANNED_FIELD]:
				if not fields.has(plan_label) or _value(fields[plan_label]).is_empty():
					out.append("[노트] %s: 예정 칸 '%s'가 없거나 비었다" % [person_id, plan_label])
			continue
		var labels: Array[String] = []
		labels.append_array(BASE_FIELDS)
		if opp_ids.has(person_id):
			labels.append(BLADE_FIELD)
		for label in labels:
			if not fields.has(label):
				out.append("[노트] %s: 칸 '%s'가 없다" % [person_id, label])
			elif label != TRAJECTORY_FIELD and _value(fields[label]).is_empty():
				out.append("[노트] %s: 칸 '%s'가 비었다" % [person_id, label])
		for mark_label in MARK_FIELDS + [BLADE_FIELD]:
			if fields.has(mark_label) and not _has_mark(fields[mark_label]):
				out.append("[노트] %s: 칸 '%s'에 보임 표시가 없다" % [person_id, mark_label])
		var stages := _stage_lines(lines)
		for stage in STAGES:
			if not stages.has(stage):
				out.append("[노트] %s: 궤적 %s 줄이 없다" % [person_id, stage])
			elif _value(stages[stage]).is_empty():
				out.append("[노트] %s: 궤적 %s 줄이 비었다" % [person_id, stage])
			elif not _has_mark(stages[stage]):
				out.append("[노트] %s: 궤적 %s 줄에 보임 표시가 없다" % [person_id, stage])
		if fields.has(PATHS_FIELD):
			for token in _ticks(fields[PATHS_FIELD]):
				var path := token if token.begins_with("res://") else "res://" + token
				if not exists.call(path):
					out.append("[노트] %s: 나오는 판 경로 %s가 없다" % [person_id, token])
	return out


func _sample_note(id: String, with_blade: bool, flaws := []) -> String:
	var lines: Array[String] = ["## " + id, "- 이름: 이름 — 「이름」 · 갈래"]
	lines.append("- 겉의 바람:" if flaws.has("empty") else "- 겉의 바람: 바람. 〔판〕")
	lines.append("- 속의 필요: 필요." if flaws.has("no_mark") else "- 속의 필요: 필요. 〔비침〕")
	lines.append("- 장점이 곧 약점: 성질. 〔노트만 → 094〕")
	lines.append("- 바뀜의 궤적:")
	lines.append("  - S0 1막: 하나 `data/ok.tres` `flag.a`. 〔판〕")
	lines.append("  - S1 막간: 둘. 〔노트만 → 094〕")
	lines.append("  - S2 2막: (방향) 셋. 〔노트만 → 097〕")
	if not flaws.has("no_s3"):
		lines.append("  - S3 3막: (방향) 넷. 〔노트만 → 3막〕")
	lines.append("  - S4 엔딩 뒤: (방향) 다섯. 〔노트만 → 3막〕")
	lines.append("- 한 번의 놀라움: 놀람. 〔판〕")
	if with_blade:
		lines.append("- 칼과 사연: 칼. 〔판〕")
	lines.append("- 나오는 판: `data/none.tres`" if flaws.has("bad_path") else "- 나오는 판: `data/ok.tres`")
	return "\n".join(lines)


func _sample_planned(id: String) -> String:
	return "## %s\n- 이름: 이름 — 예정\n- 예정: 079" % id


func _sample_head() -> String:
	return "# 인물 노트\n\n## 쓰임\n\n글.\n\n```\n## qq\n- 이름:\n```\n\n"


func t423_notes() -> String:
	var errs: Array[String] = []
	var ids := Tables.CHARACTERS.values()
	var real_parsed := _real_notes()
	_expect(errs, (real_parsed["sections"] as Dictionary).size() > 0, "[①] %s를 못 읽었다" % NOTES_PATH)
	var real := note_problems(real_parsed, Tables.CHARACTERS, Tables.CHARACTER_KINDS, _opponent_ids(Tables.CHARACTERS), _res_exists)
	_expect(errs, real.is_empty(), "[①] 실제 노트: %s" % "; ".join(real))
	_expect(errs, ids.size() == Tables.CHARACTER_KINDS.size(), "[①] CHARACTERS와 CHARACTER_KINDS의 수가 다르다")

	# 표본: 좋은 노트(펜스 안의 ## qq는 머리가 아니다)와 나쁜 노트.
	var characters := {"가": "aa", "나": "bb", "다": "cc"}
	var kinds := {"aa": "main", "bb": "main", "cc": "planned"}
	var exists := func(p: String) -> bool: return p == "res://data/ok.tres"
	var good_text := _sample_head() + _sample_note("aa", false) + "\n\n" + _sample_note("bb", true) + "\n\n" + _sample_planned("cc") + "\n"
	var good := note_problems(parse_notes(good_text), characters, kinds, ["bb"], exists)
	_expect(errs, good.is_empty(), "[표본] 좋은 노트가 잡혔다: %s" % "; ".join(good))
	var bad_text := _sample_head() + _sample_note("aa", false, ["empty", "no_mark", "no_s3", "bad_path"]) + "\n\n" \
		+ _sample_note("bb", false) + "\n\n" + _sample_note("bb", false) + "\n\n" + _sample_note("zz", false) + "\n"
	var bad := note_problems(parse_notes(bad_text), characters, kinds, ["bb"], exists)
	_expect(errs, _has(bad, "aa: 칸 '겉의 바람'가 비었다"), "[표본] 빈 칸이 안 잡혔다")
	_expect(errs, _has(bad, "aa: 궤적 S3 줄이 없다"), "[표본] 없는 S3가 안 잡혔다")
	_expect(errs, _has(bad, "aa: 칸 '속의 필요'에 보임 표시가 없다"), "[표본] 표시 없는 줄이 안 잡혔다")
	_expect(errs, _has(bad, "aa: 나오는 판 경로 data/none.tres"), "[표본] 없는 경로가 안 잡혔다")
	_expect(errs, _has(bad, "## bb 머리가 두 번"), "[표본] 겹친 머리가 안 잡혔다")
	_expect(errs, _has(bad, "bb: 칸 '칼과 사연'가 없다"), "[표본] 상대의 빠진 칼과 사연이 안 잡혔다")
	_expect(errs, _has(bad, "## zz 머리가 표"), "[표본] 표에 없는 머리가 안 잡혔다")
	_expect(errs, _has(bad, "cc의 ## 머리가 없다"), "[표본] 빠진 머리가 안 잡혔다")
	_expect(errs, not _has(bad, "qq"), "[표본] 펜스 안의 ## qq가 머리로 읽혔다")
	return _ok(errs)


# ================================================================ T424

## 낱말 머리: 이름 앞이 글자(한글 · 영문 · 숫자)가 아니다. "싸우고"의 "우고"는 안 센다.
func has_word_head(text: String, person_name: String) -> bool:
	var pos := 0
	var at := text.find(person_name, pos)
	while at >= 0:
		if at == 0 or not _is_letter(text.unicode_at(at - 1)):
			return true
		pos = at + 1
		at = text.find(person_name, pos)
	return false


## 이름 → id 표를 받아 id → {paths, news, total}. all_entries = 모든 의뢰({path, client}), tale_entries = 이야기 의뢰와 짝({path, opponent}).
func count_games(all_entries: Array, tale_entries: Array, news_texts: Array, names: Dictionary) -> Dictionary:
	var out := {}
	for person_name: String in names:
		var paths := {}
		for entry: Dictionary in all_entries:
			if end_word(entry["client"]) == person_name:
				paths[entry["path"]] = true
		for tale_entry: Dictionary in tale_entries:
			if tale_entry["opponent"] == person_name:
				paths[tale_entry["path"]] = true
		var news := 0
		for text: String in news_texts:
			if has_word_head(text, person_name):
				news += 1
		var sorted_paths: Array = paths.keys()
		sorted_paths.sort()
		out[names[person_name]] = {"paths": sorted_paths, "news": news, "total": sorted_paths.size() + news}
	return out


## 궤적 줄 가운데 백틱의 data/…tres 경로가 하나 이상 있고 그 파일이 있는 줄의 수.
func stage_count(lines: Array, exists: Callable) -> int:
	var count := 0
	var stages := _stage_lines(lines)
	for stage in STAGES:
		if not stages.has(stage):
			continue
		for token in _ticks(stages[stage]):
			if token.ends_with(".tres") and token.contains("/"):
				var path := token if token.begins_with("res://") else "res://" + token
				if exists.call(path):
					count += 1
					break
	return count


## INFO 줄과 모자람 합. stages = id → 단계 수, note_paths = id → 노트 `나오는 판`의 경로들.
func game_report(counts: Dictionary, stages: Dictionary, kinds: Dictionary, note_paths: Dictionary) -> Dictionary:
	var info: Array[String] = []
	var short := 0
	var ids: Array = kinds.keys()
	ids.sort()
	for person_id: String in ids:
		var kind: String = kinds[person_id]
		if kind == "planned" or not THRESHOLDS.has(kind) or not counts.has(person_id):
			continue
		var rule: Dictionary = THRESHOLDS[kind]
		var found: Dictionary = counts[person_id]
		var games: int = found["total"]
		var need: int = rule["games"]
		var lack := maxi(0, need - games)
		short += lack
		var line := "INFO T424 %s %s 판 %d/%d 모자람 %d" % [person_id, kind, games, need, lack]
		if rule.has("stages"):
			var made := int(stages.get(person_id, 0))
			var stage_need: int = rule["stages"]
			line += " 단계 %d/%d" % [made, stage_need]
			short += maxi(0, stage_need - made)
		info.append(line)
		var listed: Array = note_paths.get(person_id, [])
		for path: String in found["paths"]:
			if not listed.has(path.trim_prefix("res://")):
				info.append("INFO T424 %s 노트에 없는 판 %s" % [person_id, path])
		if games < MIN_GAMES:
			info.append("INFO T424 %s 판 셋 미만 %d" % [person_id, games])
	return {"info": info, "short": short}


## 보임 표시 〔노트만 → <계획>〕의 수를 계획별로.
func assignment_lines(parsed: Dictionary) -> Array[String]:
	var tally := {}
	var sections: Dictionary = parsed["sections"]
	for person_id: String in sections:
		for raw in sections[person_id]:
			var line: String = raw
			var pos := 0
			while true:
				var at := line.find(NOTE_ONLY, pos)
				if at < 0:
					break
				var start := at + NOTE_ONLY.length()
				var close := line.find("〕", start)
				if close < 0:
					break
				var plan := line.substr(start, close - start).strip_edges()
				tally[plan] = int(tally.get(plan, 0)) + 1
				pos = close
	var plans: Array = tally.keys()
	plans.sort()
	var out: Array[String] = []
	for plan: String in plans:
		out.append("INFO T424 배정 %s 칸 %d" % [plan, int(tally[plan])])
	return out


func t424_counts() -> String:
	var errs: Array[String] = []
	var sched := load(SCHEDULE_PATH) as DaySchedule
	_expect(errs, sched != null, "[①] %s를 못 읽었다" % SCHEDULE_PATH)
	if sched != null:
		var parsed := _real_notes()
		var sections: Dictionary = parsed["sections"]
		var counts := count_games(_commission_entries(), _tale_entries(sched), _news_texts(sched), Tables.CHARACTERS)
		var stages := {}
		var note_paths := {}
		for person_id: String in sections:
			var lines: Array = sections[person_id]
			if Tables.CHARACTER_KINDS.get(person_id, "") == "recurring_client":
				stages[person_id] = stage_count(lines, _res_exists)
			var fields := _fields(lines)
			var listed: Array[String] = []
			if fields.has(PATHS_FIELD):
				for token in _ticks(fields[PATHS_FIELD]):
					listed.append(token.trim_prefix("res://"))
			note_paths[person_id] = listed
		var report := game_report(counts, stages, Tables.CHARACTER_KINDS, note_paths)
		for info_line: String in report["info"]:
			print(info_line)
		for assign_line in assignment_lines(parsed):
			print(assign_line)
		if STRICT:
			_expect(errs, int(report["short"]) == 0, "[①] 문턱 모자람 합 %d(STRICT)" % int(report["short"]))

	# 표본: 한 파일은 하나 · 짝의 상대도 셈 · tales 밖은 셈 밖 · 낱말 머리 · 단계 수 · 문턱 줄.
	var names := {"가스파로": "gasparo", "우고": "ugo"}
	var all_entries := [
		{"path": "a.tres", "client": "노름꾼 가스파로", "opponent": "가스파로"},
		{"path": "c.tres", "client": "행인", "opponent": "가스파로"},
	]
	var tale_entries := [
		{"path": "a.tres", "opponent": "가스파로"},
		{"path": "b.tres", "opponent": "가스파로"},
	]
	var news := ["우고가 왔다", "싸우고 갔다", "\"우고\"라 했다"]
	var sample := count_games(all_entries, tale_entries, news, names)
	var gasparo: Dictionary = sample["gasparo"]
	_expect(errs, gasparo["paths"] == ["a.tres", "b.tres"], "[표본] 가스파로의 판이 a · b 둘이 아니다(의뢰인이자 상대는 하나, 짝은 셈, tales 밖 c는 셈 밖): %s" % str(gasparo["paths"]))
	_expect(errs, int(gasparo["news"]) == 0, "[표본] 가스파로 소식 수가 0이 아니다")
	var ugo: Dictionary = sample["ugo"]
	_expect(errs, int(ugo["news"]) == 2 and int(ugo["total"]) == 2, "[표본] 우고 소식이 2가 아니다(싸우고는 안 셈): %s" % str(ugo))
	var stage_text := [
		"  - S0 1막: 하나 `data/ok.tres`.", "  - S1 막간: 둘.", "  - S2 2막: 셋 `data/none.tres`.",
		"  - S3 3막: 넷 `data/ok.tres` `x.y`.", "  - S4 엔딩 뒤: 다섯.",
	]
	var exists := func(p: String) -> bool: return p == "res://data/ok.tres"
	_expect(errs, stage_count(stage_text, exists) == 2, "[표본] 단계 수가 2가 아니다(경로가 있고 파일이 있는 줄만)")
	var kinds := {"gasparo": "recurring_client", "ugo": "planned"}
	var report_sample := game_report(sample, {"gasparo": 1}, kinds, {"gasparo": ["a.tres"]})
	var info: Array[String] = report_sample["info"]
	_expect(errs, _has(info, "INFO T424 gasparo recurring_client 판 2/4 모자람 2 단계 1/3"), "[표본] 문턱 줄이 틀렸다: %s" % str(info))
	_expect(errs, _has(info, "INFO T424 gasparo 노트에 없는 판 b.tres"), "[표본] 노트에 없는 판이 안 잡혔다")
	_expect(errs, _has(info, "INFO T424 gasparo 판 셋 미만 2"), "[표본] 셋 미만이 안 잡혔다")
	_expect(errs, not _has(info, "ugo"), "[표본] 예정이 셈에 들었다")
	_expect(errs, int(report_sample["short"]) == 4, "[표본] 모자람 합이 4가 아니다: %s" % str(report_sample["short"]))
	var plans := assignment_lines(parse_notes(_sample_note("aa", false)))
	_expect(errs, plans == ["INFO T424 배정 094 칸 2", "INFO T424 배정 097 칸 1", "INFO T424 배정 3막 칸 2"], "[표본] 배정 줄이 틀렸다: %s" % str(plans))
	return _ok(errs)


# ================================================================ T425

## 궤적(S0~S4) 줄의 백틱 가운데 플래그 꼴(`/`가 없고 `.tres`로 안 끝남)이 알려진 플래그인지.
func flag_problems(sections: Dictionary, known: PackedStringArray) -> Array[String]:
	var out: Array[String] = []
	for person_id: String in sections:
		var stages := _stage_lines(sections[person_id])
		for stage in STAGES:
			if not stages.has(stage):
				continue
			for token in _ticks(stages[stage]):
				if token.contains("/") or token.ends_with(".tres"):
					continue
				if token.begins_with(StoryLine.OPEN_PREFIX) or token.begins_with(StoryLine.DONE_PREFIX):
					out.append("[플래그] %s %s: `%s`는 날 · 수가 든 표시라 노트에 못 쓴다" % [person_id, stage, token])
				elif token.ends_with(".*"):
					var prefix := token.trim_suffix("*")
					var found := false
					for flag in known:
						if flag.begins_with(prefix):
							found = true
							break
					if not found:
						out.append("[플래그] %s %s: `%s`로 시작하는 알려진 플래그가 없다" % [person_id, stage, token])
				elif not known.has(token):
					out.append("[플래그] %s %s: `%s`가 데이터 어디에도 없다" % [person_id, stage, token])
	return out


func t425_flags() -> String:
	var errs: Array[String] = []
	var sched := load(SCHEDULE_PATH) as DaySchedule
	_expect(errs, sched != null, "[①] %s를 못 읽었다" % SCHEDULE_PATH)
	if sched != null:
		var known := _known_flags(_commission_entries(), _tale_entries(sched), sched)
		_expect(errs, known.size() > 0, "[①] 알려진 플래그가 비었다")
		var real := flag_problems(_real_notes()["sections"], known)
		_expect(errs, real.is_empty(), "[①] 실제 노트: %s" % "; ".join(real))

	# 표본: 궤적 밖(놀라움)의 나쁜 백틱은 안 본다.
	var known_sample := PackedStringArray(["flag.a", "story.end.ch.kept", "knot.x"])
	var text := "\n".join([
		"## aa",
		"- 바뀜의 궤적:",
		"  - S0 1막: `flag.a` `data/x.tres` `data/y/z`. 〔판〕",
		"  - S1 막간: `story.done.ch1.1.kept.3`. 〔판〕",
		"  - S2 2막: `flag.zzz`. 〔판〕",
		"  - S3 3막: `story.end.ch.*`. 〔판〕",
		"  - S4 엔딩 뒤: `story.end.none.*` `knot.x`. 〔판〕",
		"- 한 번의 놀라움: `flag.nowhere`. 〔판〕",
	])
	var bad := flag_problems(parse_notes(text)["sections"], known_sample)
	_expect(errs, bad.size() == 3, "[표본] 문제가 셋이 아니다: %s" % "; ".join(bad))
	_expect(errs, _has(bad, "S1: `story.done."), "[표본] story.done 토큰이 안 잡혔다")
	_expect(errs, _has(bad, "`flag.zzz`"), "[표본] 없는 플래그가 안 잡혔다")
	_expect(errs, _has(bad, "`story.end.none.*`"), "[표본] 맞는 것이 없는 .*가 안 잡혔다")
	return _ok(errs)
