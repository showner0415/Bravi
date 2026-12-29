extends RefCounted
## T422 · T423 · T424 · T425: 인물 노트(계획 093, 결정 2192~2194)의 이름 · 노트의 꼴 · 판의 셈(INFO, 증인 줄도 센다 — 088 2646) · 플래그 고아. T426: 되풀이 사본 묶음(계획 094, 결정 2242). T483: 3막 배정의 꼴(계획 201, 결정 3238).
## 판정은 순수 함수(입력 → 문제 목록)이고, 테스트마다 실제 데이터에 문제 0과 글 안의 나쁜 표본이 잡힘을 함께 단언한다. 로드한 자원은 고치지 않는다.

const Tables := preload("res://tests/story_tables.gd")
const ClientLines := preload("res://tests/client_line_tests.gd")

const NOTES_PATH := "res://docs/story/characters.md"
const SCHEDULE_PATH := "res://data/day_schedule.tres"
const COMMISSION_DIR := "res://data/commissions"
const DAY_DIR := "res://data/days"
const OPPONENT_DIR := "res://data/opponents"

## 문턱을 켠다(073 결정 2704): 표(KNOWN_SHORT) 밖의 모자람만 실패이고, 1 · 2막 사람(STRICT_IDS)만 본다.
const STRICT := true
## 073 · 131 때 이미 있는 모자람(id → 판 · 단계 모자람, `to` = 채울 계획 번호 — 131 결정 3195). 채워지면 INFO 표가 낡음.
const KNOWN_SHORT := {"domenico": {"games": 1, "stages": 0, "to": "216"}}
## 의뢰인 · 상대로 서지 않고 소식 · 증인 줄로만 서는 사람(결정 2781) — 3막 로드맵이 세우면 뺀다.
const NEWS_ONLY_IDS: Array[String] = ["irene"]
## 073 때의 1막 사람 + 131 때의 2막 사람(끝 줄). 3막 사람은 3막 점검이 여기에 더한다.
const STRICT_IDS: Array[String] = [
	"adele", "agostino", "anselmo", "bartolo", "bastiano", "beatrice", "benedetto", "boar", "bruno", "cecilia", "clara", "cornelia",
	"emilio", "ferruccio", "gasparo", "giovanna", "guglielmo", "ines", "leandro", "lorenzo", "lucia", "marzia", "matteo", "nella",
	"nino", "orsola", "ottavia", "pippo", "raffaele", "rosanna", "sandro", "serafina", "silvio", "taddeo", "tomaso", "ugo", "vittorio",
	"zanobi", "diamante", "lamberto", "vincenza", "prudenza", "pasqua", "modesto", "concetta", "nofri", "cataldo", "domenico", "ricciarda", "irene",
]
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
## 3막 배정의 꼴(계획 201, 결정 3238): 3막 계획 번호 범위 · 칙령의 날 꼴 낱말과 220 · 221 밖의 한도(124 3215).
const ACT3_PLAN_MIN := 200
const ACT3_PLAN_MAX := 223
const EDICT_DAY_SHAPES: Array[String] = ["칙령의 날,", "구경꾼 줄", "증인석"]
const EDICT_DAY_LIMIT := 5


func list(_tree: SceneTree) -> Array:
	return [
		{"id": "T422", "name": "인물 이름(2193): 의뢰인 끝 낱말과 상대 이름이 표에 있고 · 예정은 데이터에 안 서고 · 직함은 한 파일에만", "fn": t422_names},
		{"id": "T423", "name": "인물 노트의 꼴(2192): 머리 = id · 칸 일곱(상대 여덟) · S0~S4 · 보임 표시 · 나오는 판의 경로", "fn": t423_notes},
		{"id": "T424", "name": "판의 셈(2194, 문턱 073 2704): 셈 함수 — 한 파일은 하나 · 짝의 상대 · 낱말 머리 · 단계 수 · 문턱 줄", "fn": t424_counts},
		{"id": "T425", "name": "플래그 고아 0(2192): 궤적의 백틱 플래그가 데이터에 있고 story.open · story.done은 안 쓴다", "fn": t425_flags},
		{"id": "T426", "name": "되풀이 사본 묶음(2242): 문 칸 · 갈래 하나 · 표시 출처 · 같은 판 값 · 자리 · 사연 · 글 상한 · 문 자리(2271) · 한 갈래 · foe(2535) · late_base(2561), 어김 열둘", "fn": t426_recurring},
		{"id": "T483", "name": "3막 배정의 꼴(201 3238): 〔노트만 → 3막〕 0 · S3은 3막 계획으로만 · S4는 3막 계획이나 엔딩 뒤 · 칙령의 날 꼴은 220 · 221 밖에서 다섯까지", "fn": t483_act3_assignment},
		{"id": "T427", "name": "늦은 단(2245): 날 = 이야기 from_day + 1 · 앞 단과 고유 하나만 다름 · 다른 단은 ≤ 16일차, 어김 둘", "fn": t427_late_tiers},
		{"id": "T489", "name": "되풀이 의뢰인 여섯의 단계 넷(124 3213 · 205 3278): 노트 S0~S3 줄마다 있는 판 · 3막 꼬리의 S3 사본", "fn": t489_four_stages},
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


## 장의 증인 줄(088 결정 2646). 판 셈이 소식과 같은 글 목록으로 센다.
func _cameo_texts(sched: DaySchedule) -> Array:
	var out: Array = []
	for item in sched.chapters:
		var chapter := item as StoryChapter
		if chapter == null:
			continue
		for line in chapter.cameos:
			if line != null:
				out.append(line.text)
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
func name_problems(entries: Array, opp_names: Array, characters: Dictionary, kinds: Dictionary, unnamed: Array, news_only: Array = []) -> Array[String]:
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
		elif count == 0 and not news_only.has(person_id):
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
	var real := name_problems(entries, opp_names, Tables.CHARACTERS, Tables.CHARACTER_KINDS, Tables.UNNAMED, NEWS_ONLY_IDS)
	_expect(errs, real.is_empty(), "[①] 실제 데이터:%s" % "; ".join(real))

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
	var kinds_news := {"aa": "main", "bb": "main", "cc": "planned", "ee": "main"}
	var characters_news := {"가나": "aa", "다라": "bb", "마바": "cc", "이이": "ee"}
	var entries_ok := [{"path": "a", "client": "노름꾼 가나", "opponent": ""}, {"path": "b", "client": "다라", "opponent": ""}]
	var news_ok := name_problems(entries_ok, [], characters_news, kinds_news, [], ["ee"])
	_expect(errs, news_ok.is_empty(), "[표본] 소식만 사람의 0번이 잡혔다: %s" % "; ".join(news_ok))
	var news_bad := name_problems(entries_ok, [], characters_news, kinds_news, [])
	_expect(errs, _has(news_bad, "ee가 데이터에 한 번도"), "[표본] 표 밖 main의 0번이 안 잡혔다")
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
			# 099: 예정이어도 노트가 와서 겉의 바람 칸이 있으면 온 노트의 꼴 검사를 받는다.
			if not fields.has("겉의 바람"):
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
	# 온 예정 노트: 겉의 바람 칸이 있으면 온 노트의 꼴 검사를 받고, 두 줄 머리는 통과한다.
	var came := _sample_note("cc", false, ["no_s3"]).replace("- 이름: 이름 — 「이름」 · 갈래", "- 이름: 이름 — 예정\n- 예정: 099")
	var came_bad := note_problems(parse_notes(_sample_head() + came + "\n"), {"다": "cc"}, kinds, [], exists)
	_expect(errs, _has(came_bad, "cc: 궤적 S3 줄이 없다"), "[표본] 온 예정 노트의 빈 S3이 안 잡혔다")
	var two_line := note_problems(parse_notes(_sample_head() + _sample_planned("cc") + "\n"), {"다": "cc"}, kinds, [], exists)
	_expect(errs, two_line.is_empty(), "[표본] 두 줄 예정 머리가 잡혔다: %s" % "; ".join(two_line))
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
func game_report(counts: Dictionary, stages: Dictionary, kinds: Dictionary, note_paths: Dictionary, known_short: Dictionary = KNOWN_SHORT, strict_ids: Array[String] = STRICT_IDS) -> Dictionary:
	var info: Array[String] = []
	var problems: Array[String] = []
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
		var stage_lack := 0
		var line := "INFO T424 %s %s 판 %d/%d 모자람 %d" % [person_id, kind, games, need, lack]
		if rule.has("stages"):
			var made := int(stages.get(person_id, 0))
			var stage_need: int = rule["stages"]
			line += " 단계 %d/%d" % [made, stage_need]
			stage_lack = maxi(0, stage_need - made)
			short += stage_lack
		info.append(line)
		if lack + stage_lack > 0 and not strict_ids.has(person_id):
			info.append("INFO T424 막 점검 전 %s" % person_id)
		elif strict_ids.has(person_id):
			var allowed_games := 0
			var allowed_stages := 0
			if known_short.has(person_id):
				var row: Dictionary = known_short[person_id]
				allowed_games = int(row.get("games", 0))
				allowed_stages = int(row.get("stages", 0))
			if lack > allowed_games or stage_lack > allowed_stages:
				problems.append("%s 표 밖 모자람 판 %d(표 %d) 단계 %d(표 %d)" % [person_id, lack, allowed_games, stage_lack, allowed_stages])
			elif lack < allowed_games or stage_lack < allowed_stages:
				info.append("INFO T424 표가 낡음 %s" % person_id)
		var listed: Array = note_paths.get(person_id, [])
		for path: String in found["paths"]:
			if not listed.has(path.trim_prefix("res://")):
				info.append("INFO T424 %s 노트에 없는 판 %s" % [person_id, path])
		if games < MIN_GAMES:
			info.append("INFO T424 %s 판 셋 미만 %d" % [person_id, games])
	return {"info": info, "short": short, "problems": problems}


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
		var counts := count_games(_commission_entries(), _tale_entries(sched), _news_texts(sched) + _cameo_texts(sched), Tables.CHARACTERS)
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
			var report_problems: Array[String] = report["problems"]
			_expect(errs, report_problems.is_empty(), "[①] 표 밖 문턱 모자람(STRICT): %s" % str(report_problems))
		for strict_id: String in STRICT_IDS:
			_expect(errs, Tables.CHARACTERS.values().has(strict_id), "[①] STRICT_IDS의 %s가 CHARACTERS에 없다" % strict_id)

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
	var strict_sample: Array[String] = ["gasparo"]
	var report_sample := game_report(sample, {"gasparo": 1}, kinds, {"gasparo": ["a.tres"]}, {"gasparo": {"games": 2, "stages": 2}}, strict_sample)
	var info: Array[String] = report_sample["info"]
	_expect(errs, _has(info, "INFO T424 gasparo recurring_client 판 2/4 모자람 2 단계 1/3"), "[표본] 문턱 줄이 틀렸다: %s" % str(info))
	_expect(errs, _has(info, "INFO T424 gasparo 노트에 없는 판 b.tres"), "[표본] 노트에 없는 판이 안 잡혔다")
	_expect(errs, _has(info, "INFO T424 gasparo 판 셋 미만 2"), "[표본] 셋 미만이 안 잡혔다")
	_expect(errs, not _has(info, "ugo"), "[표본] 예정이 셈에 들었다")
	_expect(errs, int(report_sample["short"]) == 4, "[표본] 모자람 합이 4가 아니다: %s" % str(report_sample["short"]))
	var sample_problems: Array[String] = report_sample["problems"]
	_expect(errs, sample_problems.is_empty(), "[표본] 표의 수와 같은 모자람이 problem이 됐다: %s" % str(sample_problems))
	var no_strict: Array[String] = []
	var outside := game_report(sample, {"gasparo": 1}, kinds, {"gasparo": ["a.tres"]}, {}, strict_sample)
	var outside_problems: Array[String] = outside["problems"]
	_expect(errs, outside_problems.size() == 1, "[표본] 표 밖 모자람이 problem 1이 아니다: %s" % str(outside_problems))
	var fewer := game_report(sample, {"gasparo": 1}, kinds, {"gasparo": ["a.tres"]}, {"gasparo": {"games": 3, "stages": 3}}, strict_sample)
	var fewer_problems: Array[String] = fewer["problems"]
	var fewer_info: Array[String] = fewer["info"]
	_expect(errs, fewer_problems.is_empty() and _has(fewer_info, "INFO T424 표가 낡음 gasparo"), "[표본] 덜 모자란 표가 낡음 INFO로만 잡히지 않았다")
	var before_act := game_report(sample, {"gasparo": 1}, kinds, {"gasparo": ["a.tres"]}, {}, no_strict)
	var before_problems: Array[String] = before_act["problems"]
	var before_info: Array[String] = before_act["info"]
	_expect(errs, before_problems.is_empty() and _has(before_info, "INFO T424 막 점검 전 gasparo"), "[표본] STRICT_IDS 밖 모자람이 막 점검 전 INFO로만 잡히지 않았다")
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


# ================================================================ T483

## 한 줄의 〔노트만 → <낱말>〕 낱말들(assignment_lines와 같은 자르기).
func _plan_words(line: String) -> Array[String]:
	var out: Array[String] = []
	var pos := 0
	while true:
		var at := line.find(NOTE_ONLY, pos)
		if at < 0:
			break
		var start := at + NOTE_ONLY.length()
		var close := line.find("〕", start)
		if close < 0:
			break
		out.append(line.substr(start, close - start).strip_edges())
		pos = close
	return out


## 3막 계획 낱말: 앞 숫자 셋이 200~223이고 남은 글자는 영문 소문자뿐(208c 같은 덧계획).
func _is_act3_plan(word: String) -> bool:
	if word.length() < 3 or not word.substr(0, 3).is_valid_int():
		return false
	var number: int = int(word.substr(0, 3))
	if number < ACT3_PLAN_MIN or number > ACT3_PLAN_MAX:
		return false
	for i in range(3, word.length()):
		var code: int = word.unicode_at(i)
		if code < 97 or code > 122:
			return false
	return true


## 3막 배정의 꼴(결정 3238): {"problems": Array[String], "shape": 칙령의 날 꼴 줄 수}.
func act3_assignment_problems(sections: Dictionary) -> Dictionary:
	var problems: Array[String] = []
	var shape := 0
	for person_id: String in sections:
		var lines: Array = sections[person_id]
		for raw in lines:
			var any_line: String = raw
			if any_line.contains("〔노트만 → 3막〕"):
				problems.append("[3막] %s: 막 이름의 배정 〔노트만 → 3막〕가 남았다" % person_id)
		var stages := _stage_lines(lines)
		if stages.has("S3"):
			var s3: String = stages["S3"]
			if s3.contains(NOTE_ONLY):
				var words := _plan_words(s3)
				var all_plan := true
				var edict_plan := false
				for word in words:
					if not _is_act3_plan(word):
						all_plan = false
						problems.append("[3막] %s: S3의 배정 '%s'은 3막 계획(200~223)이 아니다" % [person_id, word])
					if word == "220" or word == "221":
						edict_plan = true
				if all_plan and not edict_plan:
					for shape_word in EDICT_DAY_SHAPES:
						if s3.contains(shape_word):
							shape += 1
							break
		if stages.has("S4"):
			var s4: String = stages["S4"]
			for word in _plan_words(s4):
				if not _is_act3_plan(word) and word != "엔딩 뒤":
					problems.append("[3막] %s: S4의 배정 '%s'은 3막 계획도 엔딩 뒤도 아니다" % [person_id, word])
	if shape > EDICT_DAY_LIMIT:
		problems.append("[3막] 칙령의 날 꼴이 220 · 221 밖에 %d줄(다섯까지 — 124 3215)" % shape)
	return {"problems": problems, "shape": shape}


## 표본: S3 줄마다 머리 하나(최대 여덟), S4 줄은 머리 하나로 둔 노트 글에서 sections를 만든다.
func _act3_sample(s3_lines: Array, s4_line: String = "") -> Dictionary:
	var text := _sample_head()
	var index := 0
	for raw in s3_lines:
		var s3: String = raw
		text += "## person_%s\n- 바뀜의 궤적:\n  - S3 3막: %s\n\n" % ["abcdefgh".substr(index, 1), s3]
		index += 1
	if s4_line != "":
		text += "## person_end\n- 바뀜의 궤적:\n  - S4 엔딩 뒤: %s\n\n" % s4_line
	return parse_notes(text)["sections"]


func _probs(result: Dictionary) -> Array[String]:
	var out: Array[String] = result["problems"]
	return out


func t483_act3_assignment() -> String:
	var errs: Array[String] = []
	var real := act3_assignment_problems(_real_notes()["sections"])
	var real_problems: Array[String] = _probs(real)
	_expect(errs, real_problems.is_empty(), "[①] 실제 노트: %s" % "; ".join(real_problems))
	print("INFO T483 칙령의 날 꼴 %d/%d" % [int(real["shape"]), EDICT_DAY_LIMIT])

	var six_edict: Array = []
	for i in 6:
		six_edict.append("(방향) 칙령의 날, 줄 %d. 〔노트만 → 208〕" % i)
	var six_edict_221: Array = []
	for i in 6:
		six_edict_221.append("(방향) 칙령의 날, 줄 %d. 〔노트만 → 221〕" % i)
	var six_plate: Array = []
	for i in 6:
		six_plate.append("(방향) 칙령의 날, 줄 %d. 〔판〕" % i)

	# (가) 3막 계획 · 엔딩 뒤는 통과
	var a := act3_assignment_problems(_act3_sample(["(방향) 가. 〔노트만 → 208〕"], "(방향) 나. 〔노트만 → 엔딩 뒤〕"))
	_expect(errs, _probs(a).is_empty(), "[가] 문제가 있다: %s" % "; ".join(_probs(a)))
	# (나) 〔노트만 → 3막〕 — ①과 ② 둘 다
	var b := act3_assignment_problems(_act3_sample(["(방향) 가. 〔노트만 → 3막〕"]))
	_expect(errs, _has(_probs(b), "막 이름의 배정"), "[나] ①이 안 잡혔다")
	_expect(errs, _has(_probs(b), "S3의 배정"), "[나] ②가 안 잡혔다")
	# (다) 엔딩 뒤는 S3에서 ②
	var c := act3_assignment_problems(_act3_sample(["(방향) 가. 〔노트만 → 엔딩 뒤〕"]))
	_expect(errs, _has(_probs(c), "S3의 배정"), "[다] ②가 안 잡혔다")
	# (라) 131은 3막 계획이 아님
	var d := act3_assignment_problems(_act3_sample(["(방향) 가. 〔노트만 → 131〕"]))
	_expect(errs, _has(_probs(d), "S3의 배정"), "[라] ②가 안 잡혔다")
	# (마) S4 097은 ④
	var e := act3_assignment_problems(_act3_sample([], "(방향) 가. 〔노트만 → 097〕"))
	_expect(errs, _has(_probs(e), "S4의 배정"), "[마] ④가 안 잡혔다")
	# (바) 칙령의 날 여섯 줄이 208 → shape 6 · 한도 줄
	var f := act3_assignment_problems(_act3_sample(six_edict))
	_expect(errs, int(f["shape"]) == 6, "[바] shape가 6이 아니다: %d" % int(f["shape"]))
	_expect(errs, _has(_probs(f), "칙령의 날 꼴이 220 · 221 밖에 6줄"), "[바] 한도 줄이 안 잡혔다")
	# (사) 같은 여섯이 221이면 셈 밖
	var g := act3_assignment_problems(_act3_sample(six_edict_221))
	_expect(errs, _probs(g).is_empty() and int(g["shape"]) == 0, "[사] 221 줄이 셈에 들었다")
	# (아) 덧계획 208c는 통과
	var h := act3_assignment_problems(_act3_sample(["(방향) 가. 〔노트만 → 208c〕"]))
	_expect(errs, _probs(h).is_empty(), "[아] 208c가 걸렸다: %s" % "; ".join(_probs(h)))
	# (자) 〔판〕 줄은 셈 밖(v1.1)
	var i2 := act3_assignment_problems(_act3_sample(six_plate))
	_expect(errs, _probs(i2).is_empty() and int(i2["shape"]) == 0, "[자] 〔판〕 줄이 셈에 들었다")
	return _ok(errs)


# ================================================================ T489

## 노트 한 사람의 궤적에서 경로(백틱 .tres, 파일이 있음)가 없는 단계 이름들(stage_count와 같은 판별).
func stage_path_gaps(lines: Array, exists: Callable, stages: Array[String] = ["S0", "S1", "S2", "S3"]) -> Array[String]:
	var out: Array[String] = []
	var found := _stage_lines(lines)
	for stage in stages:
		var ok := false
		if found.has(stage):
			for token in _ticks(found[stage]):
				if token.ends_with(".tres") and token.contains("/"):
					var path := token if token.begins_with("res://") else "res://" + token
					if exists.call(path):
						ok = true
						break
		if not ok:
			out.append(stage)
	return out


## 되풀이 의뢰인 id 가운데 3막 꼬리에 S3 사본이 실린 사람에 못 든 id들.
func act3_client_gaps(ids: Array, act3_ids: Array) -> Array[String]:
	var out: Array[String] = []
	for person_id in ids:
		if not act3_ids.has(person_id):
			out.append(String(person_id))
	return out


func t489_four_stages() -> String:
	var errs: Array[String] = []
	var ids: Array = []
	for person_id: String in Tables.CHARACTER_KINDS:
		if Tables.CHARACTER_KINDS[person_id] == "recurring_client":
			ids.append(person_id)
	ids.sort()
	_expect(errs, ids == ["clara", "emilio", "gasparo", "ines", "orsola", "vittorio"], "[①] 되풀이 의뢰인 id가 여섯이 아니다: %s" % str(ids))
	var sections: Dictionary = _real_notes()["sections"]
	for person_id in ids:
		if not sections.has(person_id):
			errs.append("[②] 노트에 %s가 없다" % person_id)
			continue
		var gaps := stage_path_gaps(sections[person_id], _res_exists)
		_expect(errs, gaps.is_empty(), "[②] %s: 경로가 없는 단계 %s" % [person_id, str(gaps)])
	# ③ 3막 꼬리 tail_e1~7에 실린 S3 사본의 의뢰인
	var tail_cs: Array = []
	for i in range(1, 8):
		var tail := load(DAY_DIR.path_join("tail_e%d.tres" % i)) as DayData
		if tail == null:
			errs.append("[③] tail_e%d를 못 읽었다" % i)
		else:
			tail_cs.append_array(tail.commissions)
	var act3_ids: Array = []
	for slot: Dictionary in Tables.DOOR_SLOTS:
		if not slot.has("act3_copy"):
			continue
		var paths: Array[String] = [String(slot["act3_copy"])]
		if slot.has("act3_alt"):
			paths.append(String(slot["act3_alt"]))
		if slot.has("act3_end_split"):
			paths.append(String((slot["act3_end_split"] as Dictionary)["path"]))
		for path in paths:
			var c := load(path) as Commission
			if c == null or not tail_cs.has(c):
				continue
			var client_id := String(Tables.CHARACTERS.get(end_word(c.client_name), ""))
			if client_id != "" and not act3_ids.has(client_id):
				act3_ids.append(client_id)
	var missing := act3_client_gaps(ids, act3_ids)
	_expect(errs, missing.is_empty(), "[③] 3막 꼬리에 S3 사본이 없는 의뢰인: %s" % str(missing))
	# ④ 표본
	var no_s3: Array = ["  - S0 `data/commissions/x.tres`", "  - S1 `data/commissions/x.tres`", "  - S2 `data/commissions/x.tres`", "  - S3 (방향) 아직"]
	_expect(errs, str(stage_path_gaps(no_s3, _always)) == str(["S3"]), "[어김 ④] S3 줄에 경로가 없는 노트를 못 잡는다")
	_expect(errs, str(stage_path_gaps(no_s3, _never)) == str(["S0", "S1", "S2", "S3"]), "[어김 ④] 파일이 없는 경로를 못 잡는다")
	_expect(errs, str(act3_client_gaps(ids, ["clara", "emilio", "gasparo", "ines", "orsola"])) == str(["vittorio"]), "[어김 ④] 3막 꼬리에 빠진 의뢰인을 못 잡는다")
	return _ok(errs)


func _always(_path: String) -> bool:
	return true


func _never(_path: String) -> bool:
	return false


# ================================================================ T426

## 되풀이 사본 묶음(결정 2242~2244, 계획 094)의 판정 함수들. 모두 순수 함수(입력 → 문제 목록)다.

func _path_of(res: Resource) -> String:
	return res.resource_path if res != null else ""


func _condition_sig(condition: Resource) -> String:
	var script: Script = condition.get_script()
	var parts := PackedStringArray([script.resource_path])
	for prop: Dictionary in condition.get_property_list():
		var usage := int(prop["usage"])
		if (usage & PROPERTY_USAGE_SCRIPT_VARIABLE) != 0 and (usage & PROPERTY_USAGE_STORAGE) != 0:
			parts.append("%s=%s" % [prop["name"], _sig_value(condition.get(String(prop["name"])))])
	return "|".join(parts)


## 칸 값의 서명: 하위 자원(차례의 단계 등)은 인스턴스 번호가 아니라 제 칸으로 펼친다(120d2 3161 — 다른 파일의 같은 판 사본이 같게).
func _sig_value(value: Variant) -> String:
	if value is Resource and (value as Resource).get_script() != null:
		return "{" + _condition_sig(value as Resource) + "}"
	if value is Array:
		var items := PackedStringArray()
		for item in value:
			items.append(_sig_value(item))
		return "[" + ", ".join(items) + "]"
	return str(value)


func _conditions_sig(c: Commission) -> String:
	var parts := PackedStringArray()
	for condition in c.conditions:
		parts.append(_condition_sig(condition))
	return ";".join(parts)


## ④ 의뢰인 · 그림 · 상대 · 무대는 늘 같고, same_duel이면 판의 값도 같다.
## foe가 있으면(결정 2535) 사본의 상대는 foe이고, 그 밖의 판 값은 S0과 같다.
func same_problems(base: Commission, copy: Commission, same_duel: bool, label: String, foe := "") -> Array[String]:
	var out: Array[String] = []
	var checks: Array = [
		["client_name", base.client_name, copy.client_name],
		["client_portrait", _path_of(base.client_portrait), _path_of(copy.client_portrait)],
		["opponent", foe if foe != "" else _path_of(base.opponent), _path_of(copy.opponent)],
		["stage", _path_of(base.stage), _path_of(copy.stage)],
	]
	if same_duel or foe != "":
		checks.append_array([
			["conditions", _conditions_sig(base), _conditions_sig(copy)],
			["opponent_posture_max", base.opponent_posture_max, copy.opponent_posture_max],
			["opponent_recover_posture", base.opponent_recover_posture, copy.opponent_recover_posture],
			["opponent_wears_hat", base.opponent_wears_hat, copy.opponent_wears_hat],
			["base_reward", base.base_reward, copy.base_reward],
			["tip_max", base.tip_max, copy.tip_max],
			["reputation_effect", str(base.reputation_effect), str(copy.reputation_effect)],
			["haggle_min_stars", base.haggle_min_stars, copy.haggle_min_stars],
		])
	for row: Array in checks:
		if row[1] != row[2]:
			out.append("[④] %s: %s가 S0과 다르다(%s ≠ %s)" % [label, row[0], str(row[1]), str(row[2])])
	return out


## ⑦ 정산 한마디 셋(비지 않음 · 길이 · 금지 글자)과 흥정 대답 둘(길이 · 금지 글자). 상수는 client_line_tests의 것이다.
func line_problems(c: Commission, label: String) -> Array[String]:
	var out: Array[String] = []
	var settle: Array = [["success_line", c.success_line], ["partial_line", c.partial_line], ["fail_line", c.fail_line]]
	for row: Array in settle:
		var text := String(row[1])
		if text.is_empty():
			out.append("[⑦] %s: %s가 비었다" % [label, row[0]])
		if text.length() > ClientLines.SETTLE_MAX:
			out.append("[⑦] %s: %s가 %d자(상한 %d): '%s'" % [label, row[0], text.length(), ClientLines.SETTLE_MAX, text])
	var haggle: Array = [["haggle_agree_line", c.haggle_agree_line], ["haggle_refuse_line", c.haggle_refuse_line]]
	for row: Array in haggle:
		var text := String(row[1])
		if text.length() > ClientLines.HAGGLE_MAX:
			out.append("[⑦] %s: %s가 %d자(상한 %d): '%s'" % [label, row[0], text.length(), ClientLines.HAGGLE_MAX, text])
	for row: Array in settle + haggle:
		for ch in ClientLines.FORBIDDEN:
			if String(row[1]).contains(ch):
				out.append("[⑦] %s: %s에 금지 글자 %s" % [label, row[0], ch.c_escape()])
	return out


## ① ② ④ ⑥ ⑦: 한 묶음의 문 칸 · 갈래 · 같은 판 값 · 사연 · 글. others = 다른 묶음의 표시 갈래(Array of Array).
func bundle_problems(base: Commission, kept: Commission, failed: Commission, step: Dictionary, others: Array) -> Array[String]:
	var out: Array[String] = []
	var done := String(step["done_flag"])
	var kept_flag := String(step["kept_flag"])
	var label := String(step["base"]).get_file()
	if not base.excluded_flags.has(done):
		out.append("[②] %s: S0의 excluded_flags에 %s가 없다" % [label, done])
	if not kept.requires_flags.has(kept_flag):
		out.append("[②] %s: kept의 requires_flags에 %s가 없다" % [label, kept_flag])
	# 한 갈래 묶음(결정 2535): failed가 ""이면 사본은 kept 하나뿐이고 done = kept_flag다.
	var one_branch := String(step["failed"]) == ""
	if one_branch:
		if failed != null:
			out.append("[②] %s: 한 갈래 묶음에 failed가 서 있다" % label)
		if done != kept_flag:
			out.append("[②] %s: 한 갈래 묶음의 done(%s)과 kept(%s)가 다르다" % [label, done, kept_flag])
	elif failed == null or not failed.requires_flags.has(done) or not failed.excluded_flags.has(kept_flag):
		out.append("[②] %s: failed의 requires에 %s · excluded에 %s가 없다" % [label, done, kept_flag])
	# S0의 문(NEW_FACES의 gate, 결정 2267)은 묶음 바깥의 조건이라 모든 경우에 더한다. 문이 NEW_FACES의 gate가 아니면 어김.
	var door: Array = []
	for flag in base.requires_flags:
		door.append(String(flag))
		var is_gate := false
		for face: String in Tables.NEW_FACES:
			is_gate = is_gate or String((Tables.NEW_FACES[face] as Dictionary).get("gate", "")) == String(flag)
		if not is_gate:
			out.append("[①] %s: S0의 문 %s가 NEW_FACES의 gate가 아니다" % [label, String(flag)])
	var cases: Array = [[[], "S0"], [[done], "failed"], [[done, kept_flag], "kept"]]
	if one_branch:
		cases = [[[], "S0"], [[done], "kept"]]
	var extras: Array = [[]]
	for extra: Array in others:
		if not extra.has(done) and not extra.has(kept_flag):
			extras.append(extra)
	for extra: Array in extras:
		for row: Array in cases:
			var flags := PackedStringArray(row[0] + extra + door)
			var standing: Array[String] = []
			if base.allowed_by(flags):
				standing.append("S0")
			if failed != null and failed.allowed_by(flags):
				standing.append("failed")
			if kept.allowed_by(flags):
				standing.append("kept")
			if standing.size() != 1 or standing[0] != String(row[1]):
				out.append("[①] %s: 플래그 %s에서 선 것 %s (기대 [%s])" % [label, str(flags), str(standing), row[1]])
	var foe := String(step["foe"]) if step.has("foe") else ""
	out.append_array(same_problems(base, kept, bool(step["same_duel_kept"]), label + " kept", foe))
	var copies: Array = [kept]
	var pairs: Array = [[base, label], [kept, label + " kept"]]
	if failed != null:
		out.append_array(same_problems(base, failed, bool(step["same_duel_failed"]), label + " failed", foe))
		copies.append(failed)
		pairs.append([failed, label + " failed"])
	for copy: Commission in copies:
		if copy.dialogue == base.dialogue or copy.dialogue.get_slice("\n", 0) == base.dialogue.get_slice("\n", 0):
			out.append("[⑥] %s: 사본의 사연이나 첫 문단이 S0과 같다" % label)
	for pair: Array in pairs:
		out.append_array(line_problems(pair[0], String(pair[1])))
	return out


## ⑤ (가) (나): lists = [{"name", "day"(꼬리 판은 −1), "commissions"}]. failed가 null이면 한 갈래 묶음(결정 2535)이다.
func placement_problems(lists: Array, base: Commission, kept: Commission, failed: Commission, done_from_day: int, late: Commission = null) -> Array[String]:
	var out: Array[String] = []
	for entry: Dictionary in lists:
		var cs: Array = entry["commissions"]
		var day := int(entry["day"])
		var at_base := cs.find(base)
		# tail_b*는 S0 대신 날로 거른 같은 판 사본(late_base, 결정 2561)이 S0 자리를 잇는다.
		if at_base < 0 and late != null:
			at_base = cs.find(late)
		var at_kept := cs.find(kept)
		var at_failed := cs.find(failed) if failed != null else -1
		var where := String(entry["name"])
		if at_kept >= 0 and (at_base < 0 or at_kept != at_base + 1):
			out.append("[⑤ 나] %s: kept가 S0 바로 뒤에 있지 않다" % where)
		if at_failed >= 0 and (at_kept < 0 or at_failed != at_kept + 1):
			out.append("[⑤ 나] %s: failed가 kept 바로 뒤에 있지 않다" % where)
		var must := at_base >= 0 and (day < 0 or (done_from_day >= 0 and day >= done_from_day))
		if must and (at_kept != at_base + 1 or (failed != null and at_failed != at_kept + 1)):
			out.append("[⑤ 가] %s: S0 뒤에 kept · failed가 차례로 없다" % where)
	return out


## ① ④ ⑥ ⑦ (결정 2561 · 2563): late_base는 S0과 같은 판이고 문 칸이 글자까지 같으며 dialogue만 다르다(첫 문단도 다르다).
func late_problems(base: Commission, late: Commission, label: String) -> Array[String]:
	var out: Array[String] = []
	out.append_array(same_problems(base, late, true, label + " late"))
	if late.requires_flags != base.requires_flags or late.excluded_flags != base.excluded_flags:
		out.append("[①] %s late: 문 칸이 S0과 글자까지 같지 않다" % label)
	var texts: Array = [["success_line", base.success_line, late.success_line], ["partial_line", base.partial_line, late.partial_line],
		["fail_line", base.fail_line, late.fail_line], ["decline_line", base.decline_line, late.decline_line],
		["haggle_agree_line", base.haggle_agree_line, late.haggle_agree_line], ["haggle_refuse_line", base.haggle_refuse_line, late.haggle_refuse_line]]
	for row: Array in texts:
		if row[1] != row[2]:
			out.append("[①] %s late: %s가 S0과 다르다" % [label, row[0]])
	if late.dialogue == base.dialogue or late.dialogue.get_slice("\n", 0) == base.dialogue.get_slice("\n", 0):
		out.append("[⑥] %s late: 사연이나 첫 문단이 S0과 같다" % label)
	out.append_array(line_problems(late, label + " late"))
	return out


## ⑤ late_base는 tail_b* 목록에만 서고, tail_b*에는 S0이 없다.
func late_placement_problems(lists: Array, base: Commission, late: Commission) -> Array[String]:
	var out: Array[String] = []
	for entry: Dictionary in lists:
		var cs: Array = entry["commissions"]
		# 계획 106 — 막간 창(79~98일차)의 머리 날 파일은 tail_b*를 그대로 실어 막간 목록과 같다
		var day_n := int(entry["day"])
		var is_b := String(entry["name"]).begins_with("tail_b") or (day_n >= Tables.TAIL_B_FROM and day_n < Tables.TAIL_C_FROM)
		if cs.has(late) and not is_b:
			out.append("[⑤ 라] %s: tail_b*가 아닌 목록에 late_base가 서 있다" % entry["name"])
		if is_b and cs.has(base):
			out.append("[⑤ 라] %s: tail_b*에 S0이 서 있다" % entry["name"])
	return out


## ③ done · kept 표시를 남기는 의뢰들(sets_flags의 done, success_flags의 kept). 묶음 자신의 사본은 뺀다.
func flag_sources(all: Array, step: Dictionary) -> Array[Commission]:
	var out: Array[Commission] = []
	var own: Array[String] = [String(step["kept"]), String(step["failed"])]  # 한 갈래 묶음의 failed는 ""라 아무것도 거르지 않는다
	for entry in all:
		var c := entry as Commission
		if c == null or own.has(c.resource_path):
			continue
		if c.sets_flags.has(String(step["done_flag"])) or c.success_flags.has(String(step["kept_flag"])):
			out.append(c)
	return out


## ⑧ (가) (나): 문 자리의 before는 same_as와 같은 판이고 excluded_flags에 문 하나뿐, 문 없이는 before만 · 문이 있으면 S0만 선다.
func door_problems(before: Commission, same_as: Commission, base: Commission, gate: String, label: String, act_gate := "", act3_gate := "") -> Array[String]:
	var out: Array[String] = []
	out.append_array(same_problems(same_as, before, true, label))
	var texts: Array = [["dialogue", same_as.dialogue, before.dialogue], ["success_line", same_as.success_line, before.success_line],
		["partial_line", same_as.partial_line, before.partial_line], ["fail_line", same_as.fail_line, before.fail_line],
		["decline_line", same_as.decline_line, before.decline_line], ["haggle_agree_line", same_as.haggle_agree_line, before.haggle_agree_line],
		["haggle_refuse_line", same_as.haggle_refuse_line, before.haggle_refuse_line]]
	for row: Array in texts:
		if row[1] != row[2]:
			out.append("[⑧ 가] %s: %s가 %s와 다르다" % [label, row[0], same_as.resource_path.get_file()])
	var want_excluded := PackedStringArray([gate])
	if act_gate != "":
		want_excluded = PackedStringArray([gate, act_gate])
	if before.excluded_flags != want_excluded or not before.requires_flags.is_empty():
		out.append("[⑧ 가] %s: excluded_flags가 %s가 아니거나 requires_flags가 있다" % [label, str(want_excluded)])
	if not base.requires_flags.has(gate):
		out.append("[⑧ 나] %s: S0의 requires_flags에 %s가 없다" % [label, gate])
	var bare := PackedStringArray()
	var gated := PackedStringArray([gate])
	if not before.allowed_by(bare) or base.allowed_by(bare):
		out.append("[⑧ 나] %s: 문이 없는 손에게 before만 서지 않는다" % label)
	if before.allowed_by(gated) or not base.allowed_by(gated):
		out.append("[⑧ 나] %s: 문이 있는 손에게 S0만 서지 않는다" % label)
	if act_gate != "":
		var act_only := PackedStringArray([act_gate])
		if before.allowed_by(act_only) or base.allowed_by(act_only):
			out.append("[⑧ 나] %s: 막 문만 선 손에게 before나 S0이 선다" % label)
		var both := PackedStringArray([gate, act_gate])
		if before.allowed_by(both) or not base.allowed_by(both):
			out.append("[⑧ 나] %s: 문과 막 문이 선 손에게 S0만 서지 않는다" % label)
	# 3막 문(3263): 3막 손에게는 before도 S0(2막 사본)도 서지 않는다.
	if act3_gate != "":
		var three := PackedStringArray([gate, act3_gate])
		if act_gate != "":
			three = PackedStringArray([gate, act_gate, act3_gate])
		if before.allowed_by(three) or base.allowed_by(three):
			out.append("[⑧ 나] %s: 3막 문이 선 손 %s에게 before나 S0이 선다" % [label, str(three)])
	return out


## ⑧ (다): S0이 있는 목록에서는 before 바로 뒤, before가 있는 꼬리 판 · done_from_day 이상의 머리 날에는 S0이 바로 뒤.
func door_placement_problems(lists: Array, before: Commission, base: Commission, done_from_day: int) -> Array[String]:
	var out: Array[String] = []
	for entry: Dictionary in lists:
		var cs: Array = entry["commissions"]
		var day := int(entry["day"])
		var at_before := cs.find(before)
		var at_base := cs.find(base)
		var where := String(entry["name"])
		if at_base >= 0 and (at_before < 0 or at_base != at_before + 1):
			out.append("[⑧ 다] %s: S0이 before 바로 뒤에 있지 않다" % where)
		var must := at_before >= 0 and (day < 0 or (done_from_day >= 0 and day >= done_from_day))
		if must and at_base != at_before + 1:
			out.append("[⑧ 다] %s: before 뒤에 S0이 바로 없다" % where)
	return out


## ⑧ (바) (결정 2942): 막 사본은 act_same_as(2막 S2)와 같은 판 · 같은 글, requires [act_gate] · excluded [gate], 손 넷 중 [act_gate]에만 선다.
func act_copy_problems(act_copy: Commission, act_same_as: Commission, gate: String, act_gate: String, label: String, act3_gate := "") -> Array[String]:
	var out: Array[String] = []
	for problem in same_problems(act_same_as, act_copy, true, label):
		out.append("[⑧ 바] " + problem)
	var texts: Array = [["dialogue", act_same_as.dialogue, act_copy.dialogue], ["success_line", act_same_as.success_line, act_copy.success_line],
		["partial_line", act_same_as.partial_line, act_copy.partial_line], ["fail_line", act_same_as.fail_line, act_copy.fail_line],
		["decline_line", act_same_as.decline_line, act_copy.decline_line], ["haggle_agree_line", act_same_as.haggle_agree_line, act_copy.haggle_agree_line],
		["haggle_refuse_line", act_same_as.haggle_refuse_line, act_copy.haggle_refuse_line]]
	for row: Array in texts:
		if row[1] != row[2]:
			out.append("[⑧ 바] %s: %s가 %s와 다르다" % [label, row[0], act_same_as.resource_path.get_file()])
	var want_excluded := PackedStringArray([gate])
	if act3_gate != "":
		want_excluded = PackedStringArray([gate, act3_gate])
	if act_copy.requires_flags != PackedStringArray([act_gate]) or act_copy.excluded_flags != want_excluded:
		out.append("[⑧ 바] %s: requires_flags가 [%s]이거나 excluded_flags가 %s가 아니다" % [label, act_gate, str(want_excluded)])
	var hands: Array = [[[], false], [[gate], false], [[act_gate], true], [[gate, act_gate], false]]
	if act3_gate != "":
		hands.append([[act_gate, act3_gate], false])
	for row: Array in hands:
		if act_copy.allowed_by(PackedStringArray(row[0])) != bool(row[1]):
			out.append("[⑧ 바] %s: 플래그 %s에서 막 사본이 %s" % [label, str(row[0]), "서지 않는다" if bool(row[1]) else "선다"])
	return out


## ⑧ (사) (결정 2943): 늦은 사본은 step_base와 같은 판 · 첫 문단이 step_base · kept · failed와 다름, requires [gate, late_gate] · excluded 빔, 묶음 셋의 excluded에 late_gate, 늦은 문이 선 손에게만 선다.
func late_copy_problems(late_copy: Commission, base: Commission, kept: Commission, failed: Commission, gate: String, late_gate: String, step: Dictionary, label: String, act3_gate := "") -> Array[String]:
	var out: Array[String] = []
	for problem in same_problems(base, late_copy, true, label):
		out.append("[⑧ 사] " + problem)
	var para := late_copy.dialogue.get_slice("\n", 0)
	var group: Array = [base, kept]
	if failed != null:
		group.append(failed)
	for member: Commission in group:
		if para == member.dialogue.get_slice("\n", 0):
			out.append("[⑧ 사] %s: 첫 문단이 %s와 같다" % [label, member.resource_path.get_file()])
		if not member.excluded_flags.has(late_gate):
			out.append("[⑧ 사] %s: %s의 excluded_flags에 %s가 없다" % [label, member.resource_path.get_file(), late_gate])
	var want_late_excluded := PackedStringArray()
	if act3_gate != "":
		want_late_excluded = PackedStringArray([act3_gate])
	if late_copy.requires_flags != PackedStringArray([gate, late_gate]) or late_copy.excluded_flags != want_late_excluded:
		out.append("[⑧ 사] %s: requires_flags가 [%s, %s]가 아니거나 excluded_flags가 %s가 아니다" % [label, gate, late_gate, str(want_late_excluded)])
	for problem in line_problems(late_copy, label):
		out.append("[⑧ 사] " + problem)
	var done := String(step["done_flag"])
	var kept_flag := String(step["kept_flag"])
	var hands: Array = [[[gate, late_gate], true], [[gate, late_gate, done], true], [[gate, late_gate, done, kept_flag], true], [[gate], false], [[gate, done], false]]
	if act3_gate != "":
		hands.append([[gate, late_gate, act3_gate], false])
		hands.append([[gate, late_gate, done, act3_gate], false])
	for row: Array in hands:
		var flags := PackedStringArray(row[0])
		var standing: Array[String] = []
		if base.allowed_by(flags):
			standing.append("S0")
		if kept.allowed_by(flags):
			standing.append("kept")
		if failed != null and failed.allowed_by(flags):
			standing.append("failed")
		var late_stands := late_copy.allowed_by(flags)
		if late_stands != bool(row[1]):
			out.append("[⑧ 사] %s: 플래그 %s에서 늦은 사본이 %s" % [label, str(row[0]), "서지 않는다" if bool(row[1]) else "선다"])
		if bool(row[1]) and not standing.is_empty():
			out.append("[⑧ 사] %s: 플래그 %s에서 늦은 사본 말고 %s도 선다" % [label, str(row[0]), str(standing)])
	return out


## ⑧ 놓임(결정 2942 · 2943): late_copy는 step_base 묶음(S0 · kept · failed)의 마지막 바로 뒤, act_copy는 before가 있는 목록에서 그 자리 묶음(before · 묶음 · late_copy)의 바로 뒤.
func door_copy_placement_problems(lists: Array, before: Commission, group: Array, act_copy: Commission, late_copy: Commission) -> Array[String]:
	var out: Array[String] = []
	for entry: Dictionary in lists:
		var cs: Array = entry["commissions"]
		var where := String(entry["name"])
		var last := -1
		for member in group:
			last = maxi(last, cs.find(member))
		var at_late := cs.find(late_copy) if late_copy != null else -1
		if at_late >= 0 and (last < 0 or at_late != last + 1):
			out.append("[⑧ 놓임] %s: 늦은 사본이 묶음의 마지막 바로 뒤에 있지 않다" % where)
		var at_act := cs.find(act_copy) if act_copy != null else -1
		if at_act >= 0:
			var at_before := cs.find(before)
			var tail := maxi(maxi(at_before, last), at_late)
			if at_before < 0 or at_act != tail + 1:
				out.append("[⑧ 놓임] %s: 막 사본이 그 자리 묶음 바로 뒤에 있지 않다" % where)
	return out


## ⑧ 3막 사본(결정 3263 · 3268): act3_copy가 있는 줄 하나의 ① requires · 손 표 ② alt ③ 거르기의 규칙 ④ 같은 판 ⑤ 자리.
func act3_slot_problems(slot: Dictionary, lists: Array, sched: DaySchedule = null) -> Array[String]:
	var out: Array[String] = []
	var label := String(slot["act3_copy"]).get_file()
	var gate3 := String(slot["act3_gate"])
	var before := load(String(slot["before"])) as Commission
	var base := load(String(slot["step_base"])) as Commission
	var copy := load(String(slot["act3_copy"])) as Commission
	if before == null or base == null or copy == null:
		out.append("[⑧ 3막] %s: 파일을 못 읽었다" % label)
		return out
	# ① requires == step_base의 requires + [3막 문] (글자 · 차례까지), excluded 빔, 손 표
	var want_requires := PackedStringArray()
	for flag in base.requires_flags:
		want_requires.append(flag)
	want_requires.append(gate3)
	if copy.requires_flags != want_requires:
		out.append("[⑧ 3막 ①] %s: requires_flags가 %s가 아니다(%s)" % [label, str(want_requires), str(copy.requires_flags)])
	var split_def: Dictionary = slot.get("act3_end_split", {})
	var want_excluded := PackedStringArray()
	if not split_def.is_empty():
		want_excluded.append(String(split_def["flag"]))
	if copy.excluded_flags != want_excluded:
		out.append("[⑧ 3막 ①] %s: excluded_flags가 %s가 아니다(%s)" % [label, str(want_excluded), str(copy.excluded_flags)])
	if copy.opponent != null:
		var face := copy.opponent.resource_path.get_file().get_basename()
		if Tables.NEW_FACES.has(face) and not copy.requires_flags.has(String(Tables.NEW_FACES[face]["gate"])):
			out.append("[⑧ 3막 ①] %s: 새 얼굴 %s의 문이 requires에 없다" % [label, face])
	var only3 := PackedStringArray([gate3])
	if copy.allowed_by(only3) or not before.allowed_by(only3):
		out.append("[⑧ 3막 ①] %s: 3막 문만 선 손에게 사본이 서거나 before가 서지 않는다" % label)
	var step_hand := PackedStringArray(base.requires_flags)
	if copy.allowed_by(step_hand):
		out.append("[⑧ 3막 ①] %s: step_base의 requires만 선 손에게 사본이 선다" % label)
	if not copy.allowed_by(want_requires):
		out.append("[⑧ 3막 ①] %s: step_base의 requires + 3막 문이 선 손에게 사본이 서지 않는다" % label)
	# ② alt
	var alt: Commission = null
	if slot.has("act3_alt"):
		alt = load(String(slot["act3_alt"])) as Commission
		var alt_same := load(String(slot["act3_alt_same_as"])) as Commission
		var act_copy := load(String(slot["act_copy"])) as Commission
		if alt == null or alt_same == null or act_copy == null:
			out.append("[⑧ 3막 ②] %s: alt 파일을 못 읽었다" % label)
			alt = null
		else:
			var alt_label := String(slot["act3_alt"]).get_file()
			var alt_requires := PackedStringArray()
			for flag in act_copy.requires_flags:
				alt_requires.append(flag)
			alt_requires.append(gate3)
			if alt.requires_flags != alt_requires or alt.excluded_flags != PackedStringArray([String(slot["gate"])]):
				out.append("[⑧ 3막 ②] %s: requires가 %s · excluded가 [%s]가 아니다" % [alt_label, str(alt_requires), String(slot["gate"])])
			var act_gate := String(slot["act_gate"])
			var alt_hands: Array = [[[gate3], false], [[act_gate], false], [[act_gate, gate3], true], [[String(slot["gate"]), act_gate, gate3], false]]
			for row: Array in alt_hands:
				if alt.allowed_by(PackedStringArray(row[0])) != bool(row[1]):
					out.append("[⑧ 3막 ②] %s: 플래그 %s에서 alt가 %s" % [alt_label, str(row[0]), "서지 않는다" if bool(row[1]) else "선다"])
			for problem in same_problems(alt_same, alt, true, alt_label):
				out.append("[⑧ 3막 ②] " + problem)
			var alt_texts: Array = [["dialogue", alt_same.dialogue, alt.dialogue], ["success_line", alt_same.success_line, alt.success_line],
				["partial_line", alt_same.partial_line, alt.partial_line], ["fail_line", alt_same.fail_line, alt.fail_line],
				["decline_line", alt_same.decline_line, alt.decline_line], ["haggle_agree_line", alt_same.haggle_agree_line, alt.haggle_agree_line],
				["haggle_refuse_line", alt_same.haggle_refuse_line, alt.haggle_refuse_line]]
			for row: Array in alt_texts:
				if row[1] != row[2]:
					out.append("[⑧ 3막 ②] %s: %s가 %s와 다르다" % [alt_label, row[0], alt_same.resource_path.get_file()])
	# ③ 거르기의 규칙: 3막 앞에 서던 판의 excluded에 3막 문
	var gated: Array[String] = [String(slot["step_base"])]
	for step: Dictionary in Tables.RECURRING_STEPS:
		if String(step["base"]) == String(slot["step_base"]):
			for key in ["kept", "failed"]:
				if String(step[key]) != "":
					gated.append(String(step[key]))
	for key in ["act_copy", "late_copy"]:
		if slot.has(key):
			gated.append(String(slot[key]))
	var split_info: Dictionary = slot.get("s2_end_split", {})
	if not split_info.is_empty():
		gated.append(String(split_info["path"]))
	for path in gated:
		var gated_c := load(path) as Commission
		if gated_c == null or not gated_c.excluded_flags.has(gate3):
			out.append("[⑧ 3막 ③] %s의 excluded_flags에 %s가 없다" % [path.get_file(), gate3])
	# ④ 같은 판이면 판 값이 같고, 아니면 의뢰인 이름 · 그림만 같다
	if bool(slot.get("act3_same_duel", false)):
		for problem in same_problems(base, copy, true, label):
			out.append("[⑧ 3막 ④] " + problem)
	else:
		if base.client_name != copy.client_name or _path_of(base.client_portrait) != _path_of(copy.client_portrait):
			out.append("[⑧ 3막 ④] %s: 의뢰인 이름이나 그림이 step_base와 다르다" % label)
	# ⑤ 자리: before가 든 tail_e 파일은 사본(과 alt)을 그 묶음의 맨 끝에 싣고, 그 앞 날에는 없다
	var members: Array = [before, base]
	for path in gated:
		members.append(load(path) as Commission)
	for entry: Dictionary in lists:
		var cs: Array = entry["commissions"]
		var where := String(entry["name"])
		var is_e := where.begins_with("tail_e")
		var day := int(entry["day"])
		var before_stands := cs.has(before)
		if is_e and before_stands:
			var at_copy := cs.find(copy)
			var tail := -1
			for member in members:
				tail = maxi(tail, cs.find(member))
			if at_copy != tail + 1:
				out.append("[⑧ 3막 ⑤] %s: 사본 %s가 그 묶음의 맨 끝에 있지 않다" % [where, label])
			if alt != null and cs.find(alt) != at_copy + 1:
				out.append("[⑧ 3막 ⑤] %s: alt가 사본 바로 뒤에 없다" % where)
		elif (not is_e and where.begins_with("tail_")) or (day >= 0 and day < Tables.TAIL_E_FROM):
			if cs.has(copy) or (alt != null and cs.has(alt)):
				out.append("[⑧ 3막 ⑤] %s: 250일차 앞의 목록에 3막 사본이 있다" % where)
	# ⑥ ⑦ 3막 갈림 사본(결정 3273)
	if not split_def.is_empty():
		if slot.has("act3_alt"):
			out.append("[⑧ 3막 ⑥] %s: act3_alt와 act3_end_split이 한 줄에 함께 있다" % label)
		var split_c := load(String(split_def["path"])) as Commission
		if split_c == null:
			out.append("[⑧ 3막 ⑥] %s: 갈림 사본의 파일을 못 읽었다" % label)
		else:
			out.append_array(act3_split_problems(copy, split_c, gate3, String(split_def["flag"]), String(split_def["path"]).get_file(), sched))
			for entry: Dictionary in lists:
				var split_cs: Array = entry["commissions"]
				var split_where := String(entry["name"])
				var split_at := split_cs.find(split_c)
				var copy_at := split_cs.find(copy)
				if copy_at >= 0 and split_at != copy_at + 1:
					out.append("[⑧ 3막 ⑦] %s: 3막 사본 뒤에 갈림 사본이 바로 없다" % split_where)
				if copy_at < 0 and split_at >= 0:
					out.append("[⑧ 3막 ⑦] %s: 3막 사본 없이 갈림 사본만 있다" % split_where)
				var split_day := int(entry["day"])
				if split_at >= 0 and ((split_where.begins_with("tail_") and not split_where.begins_with("tail_e")) or (split_day >= 0 and split_day < Tables.TAIL_E_FROM)):
					out.append("[⑧ 3막 ⑦] %s: 250일차 앞의 목록에 갈림 사본이 있다" % split_where)
	return out


## ⑧ (3막 ⑥) (결정 3273): 3막 갈림 사본 — copy와 같은 판 · 첫 문단이 copy와 다름 · requires = copy의 requires + [flag] · excluded 빔 · 글 한도 · flag는 실제 일정 장의 끝 표시이고 그 장의 막이 3막 문의 막 이하 · 손 표.
func act3_split_problems(copy: Commission, split: Commission, gate3: String, flag: String, label: String, sched: DaySchedule) -> Array[String]:
	var out: Array[String] = []
	for problem in same_problems(copy, split, true, label):
		out.append("[⑧ 3막 ⑥] " + problem)
	if split.dialogue.get_slice("\n", 0) == copy.dialogue.get_slice("\n", 0):
		out.append("[⑧ 3막 ⑥] %s: 사연의 첫 문단이 copy와 같다" % label)
	var want := PackedStringArray()
	for one in copy.requires_flags:
		want.append(one)
	want.append(flag)
	if split.requires_flags != want or not split.excluded_flags.is_empty():
		out.append("[⑧ 3막 ⑥] %s: requires_flags가 %s가 아니거나 excluded_flags가 있다" % [label, str(want)])
	for problem in line_problems(split, label):
		out.append("[⑧ 3막 ⑥] " + problem)
	if split.allowed_by(copy.requires_flags) or not split.allowed_by(want) or copy.allowed_by(want):
		out.append("[⑧ 3막 ⑥] %s: 손 표가 어긋난다(copy의 requires에서 선다 · 갈림 표시가 더해져도 copy가 선다 · 갈림 표시에서 서지 않는다)" % label)
	if not copy.allowed_by(copy.requires_flags):
		out.append("[⑧ 3막 ⑥] %s: copy가 제 requires에서 서지 않는다" % label)
	if not flag.begins_with(StoryLine.END_PREFIX):
		out.append("[⑧ 3막 ⑥] %s: %s가 장 끝 표시가 아니다" % [label, flag])
	elif sched == null:
		out.append("[⑧ 3막 ⑥] %s: 일정이 없어 장을 못 본다" % label)
	else:
		var chapter_id := flag.get_slice(".", 2)
		var found := false
		for chapter in sched.chapters:
			if chapter != null and String(chapter.id) == chapter_id:
				found = true
				if chapter.act > gate3.get_slice(".", 2).to_int():
					out.append("[⑧ 3막 ⑥] %s: 장 %s의 막 %d가 문 %s의 막보다 뒤다" % [label, chapter_id, chapter.act, gate3])
		if not found:
			out.append("[⑧ 3막 ⑥] %s: 장 %s가 실제 일정에 없다" % [label, chapter_id])
	return out


func _day_lists() -> Array:
	var out: Array = []
	for file in DirAccess.get_files_at(DAY_DIR):
		if not file.ends_with(".tres"):
			continue
		var stem := file.get_basename()
		var day := -1
		if stem.begins_with("day_") and stem.substr(4).is_valid_int():
			day = stem.substr(4).to_int()
		elif not stem.begins_with("tail_"):
			continue
		var data := load(DAY_DIR.path_join(file)) as DayData
		if data != null:
			out.append({"name": file, "day": day, "commissions": data.commissions})
	return out


func _step_flags(step: Dictionary) -> Array:
	return [String(step["done_flag"]), String(step["kept_flag"])]


func t426_recurring() -> String:
	var errs: Array[String] = []
	var sched := load(SCHEDULE_PATH) as DaySchedule
	var all: Array = []
	for path in _tres_paths(COMMISSION_DIR):
		var loaded := load(path) as Commission
		if loaded != null:
			all.append(loaded)
	var lists := _day_lists()
	var others: Array = []
	for step: Dictionary in Tables.RECURRING_STEPS:
		others.append(_step_flags(step))
	var sample: Array = []
	var late_sample: Array = []
	for step: Dictionary in Tables.RECURRING_STEPS:
		var base := load(String(step["base"])) as Commission
		var kept := load(String(step["kept"])) as Commission
		var failed: Commission = null
		if String(step["failed"]) != "":
			failed = load(String(step["failed"])) as Commission
		var label := String(step["base"]).get_file()
		if base == null or kept == null or (failed == null and String(step["failed"]) != ""):
			errs.append("[①] %s 묶음의 파일을 못 읽었다" % label)
			continue
		errs.append_array(bundle_problems(base, kept, failed, step, others))
		var late: Commission = null
		if step.has("late_base"):
			late = load(String(step["late_base"])) as Commission
			if late == null:
				errs.append("[①] %s late_base 파일을 못 읽었다" % label)
			else:
				errs.append_array(late_problems(base, late, label))
				errs.append_array(late_placement_problems(lists, base, late))
				late_sample = [base, late]
		errs.append_array(placement_problems(lists, base, kept, failed, int(step["done_from_day"]), late))
		var sources := flag_sources(all, step)
		var has_done := false
		var has_kept := false
		for source in sources:
			has_done = has_done or source.sets_flags.has(String(step["done_flag"]))
			has_kept = has_kept or source.success_flags.has(String(step["kept_flag"])) or String(step["failed"]) == ""  # 한 갈래 묶음은 kept 표시가 따로 없다
			errs.append_array(line_problems(source, source.resource_path.get_file()))
		_expect(errs, has_done and has_kept, "[③] %s: done(%s) · kept(%s) 표시를 남기는 의뢰가 데이터에 없다" % [label, step["done_flag"], step["kept_flag"]])
		# (다) done_from_day는 done을 남기는 이야기의 from_day와 같고, 이야기가 없으면 −1이며 S0이 어느 날 목록에도 없다.
		var tale_from := -1
		if sched != null:
			for tale in sched.tales:
				if tale != null and tale.commission != null and tale.commission.sets_flags.has(String(step["done_flag"])):
					tale_from = tale.from_day
		# S0 자신이 done을 남기고 따로 남기는 이야기가 없으면(결정 2267): S0의 문을 남기는 이야기의 from_day(문 없으면 14)보다 뒤인 날 가운데 그날의 꼬리에 S0이 처음 서는 날(없으면 −1).
		if tale_from < 0 and sched != null and base.sets_flags.has(String(step["done_flag"])):
			var door_from := 14
			for door in base.requires_flags:
				for tale in sched.tales:
					if tale != null and tale.commission != null and tale.commission.sets_flags.has(String(door)):
						door_from = maxi(door_from, tale.from_day)
			for n in range(door_from + 1, 99):
				var tail_name := "tail_%d.tres" % (((n - 15) % 7) + 1)
				for entry: Dictionary in lists:
					if String(entry["name"]) == tail_name and (entry["commissions"] as Array).has(base):
						tale_from = n
						break
				if tale_from >= 0:
					break
		_expect(errs, int(step["done_from_day"]) == tale_from, "[⑤ 다] %s: done_from_day %d (기대 %d — done을 남기는 이야기의 from_day, 없으면 −1)" % [label, int(step["done_from_day"]), tale_from])
		if int(step["done_from_day"]) < 0:
			for entry: Dictionary in lists:
				_expect(errs, not (entry["commissions"] as Array).has(base), "[⑤ 다] %s가 %s에 서 있다 — done_from_day와 표를 고쳐라(079)" % [label, entry["name"]])
		if sample.is_empty() and bool(step["same_duel_kept"]) and bool(step["same_duel_failed"]):
			sample = [base, kept, failed, step]

	# 어김 단언 다섯(표본: 같은 판 사본이 둘 다 있는 묶음)과 범위 밖 오탐 0.
	if sample.is_empty():
		errs.append("[표본] 같은 판 사본 묶음이 표에 없다")
		return _ok(errs)
	var s_base: Commission = sample[0]
	var s_kept: Commission = sample[1]
	var s_failed: Commission = sample[2]
	var s_step: Dictionary = sample[3]
	var from_day := int(s_step["done_from_day"])
	var no_gate := s_kept.duplicate() as Commission
	no_gate.requires_flags = PackedStringArray()
	_expect(errs, _has(bundle_problems(s_base, no_gate, s_failed, s_step, []), "[②]"), "[어김 ②] 문 칸 하나를 지운 묶음을 못 잡는다")
	var pay := s_failed.duplicate() as Commission
	pay.base_reward += 5
	_expect(errs, _has(bundle_problems(s_base, s_kept, pay, s_step, []), "[④]"), "[어김 ④] same_duel인데 보수가 다른 사본을 못 잡는다")
	var scrambled: Array = [{"name": "꼬리 표본", "day": -1, "commissions": [s_kept, s_base, s_failed]}]
	_expect(errs, _has(placement_problems(scrambled, s_base, s_kept, s_failed, from_day), "[⑤ 나]"), "[어김 ⑤ 나] S0 뒤가 아닌 자리의 사본을 못 잡는다")
	var bare_head: Array = [{"name": "머리 표본", "day": from_day, "commissions": [s_base]}]
	_expect(errs, _has(placement_problems(bare_head, s_base, s_kept, s_failed, from_day), "[⑤ 가]"), "[어김 ⑤ 가] done_from_day 이상의 머리 날에 S0만 있는 목록을 못 잡는다")
	var long_copy := s_kept.duplicate() as Commission
	long_copy.partial_line = "가".repeat(ClientLines.SETTLE_MAX + 1)
	_expect(errs, _has(line_problems(long_copy, "표본"), "[⑦]"), "[어김 ⑦] 상한보다 한 글자 긴 partial_line을 못 잡는다")
	var early_head: Array = [{"name": "이른 머리 표본", "day": from_day - 1, "commissions": [s_base]}]
	_expect(errs, placement_problems(early_head, s_base, s_kept, s_failed, from_day).is_empty(), "[범위 밖] done_from_day 전의 머리 날에 S0만 있는 목록이 잡힌다")
	# 어김 둘(결정 2540): foe와 다른 상대의 사본, 한 갈래 묶음에 선 failed.
	var foe_step := {}
	var one_step := {}
	for step: Dictionary in Tables.RECURRING_STEPS:
		if step.has("foe") and String(step["failed"]) != "" and foe_step.is_empty():
			foe_step = step
		if String(step["failed"]) == "" and one_step.is_empty():
			one_step = step
	if foe_step.is_empty() or one_step.is_empty():
		errs.append("[표본] foe 묶음이나 한 갈래 묶음이 표에 없다")
	else:
		var foe_base := load(String(foe_step["base"])) as Commission
		var foe_kept := load(String(foe_step["kept"])) as Commission
		var foe_failed := load(String(foe_step["failed"])) as Commission
		var wrong_foe := foe_kept.duplicate() as Commission
		wrong_foe.opponent = foe_base.opponent
		_expect(errs, _has(bundle_problems(foe_base, wrong_foe, foe_failed, foe_step, []), "[④]"), "[어김 ④ foe] foe가 아닌 상대의 사본을 못 잡는다")
		var one_base := load(String(one_step["base"])) as Commission
		var one_kept := load(String(one_step["kept"])) as Commission
		_expect(errs, _has(bundle_problems(one_base, one_kept, foe_failed, one_step, []), "[②]"), "[어김 ② 한 갈래] failed가 선 한 갈래 묶음을 못 잡는다")
	# 어김(결정 2563): tail_1에 late_base를 둔 목록 사본, tail_b*에 S0을 둔 목록 사본.
	if late_sample.is_empty():
		errs.append("[표본] late_base 묶음이 표에 없다")
	else:
		var late_base_c: Commission = late_sample[1]
		var s0_c: Commission = late_sample[0]
		var bad_lists: Array = []
		for entry: Dictionary in lists:
			var copy_cs: Array = (entry["commissions"] as Array).duplicate()
			if entry["name"] == "tail_1.tres":
				copy_cs.append(late_base_c)
			elif entry["name"] == "tail_b2.tres":
				copy_cs.append(s0_c)
			bad_lists.append({"name": entry["name"], "day": entry["day"], "commissions": copy_cs})
		bad_lists.append({"name": "day_100.tres", "day": 100, "commissions": [late_base_c]})
		var ok_window := late_placement_problems([{"name": "day_88.tres", "day": 88, "commissions": [late_base_c]}], s0_c, late_base_c)
		_expect(errs, ok_window.is_empty(), "[어김 ⑤ 라] 막간 창(88일차) 머리 날의 late_base를 잘못 잡는다")
		var bad_late := late_placement_problems(bad_lists, s0_c, late_base_c)
		_expect(errs, _has(bad_late, "day_100.tres"), "[어김 ⑤ 라] 막간 창 밖(100일차) 머리 날에 선 late_base를 못 잡는다")
		_expect(errs, _has(bad_late, "tail_1.tres"), "[어김 ⑤ 라] tail_1에 선 late_base를 못 잡는다")
		_expect(errs, _has(bad_late, "tail_b2.tres"), "[어김 ⑤ 라] tail_b2에 선 S0을 못 잡는다")
		var same_dialogue := late_base_c.duplicate() as Commission
		same_dialogue.dialogue = s0_c.dialogue
		_expect(errs, _has(late_problems(s0_c, same_dialogue, "표본"), "[⑥]"), "[어김 ⑥ late] 사연이 S0과 같은 late_base를 못 잡는다")
	# 어김(120d2 3161): 단계가 같은 새 차례 조건은 같다고 보고, 첫 단계 부위만 다르면 잡는다.
	for step: Dictionary in Tables.RECURRING_STEPS:
		var seq_base := load(String(step["base"])) as Commission
		if seq_base == null or not bool(step["same_duel_kept"]) or seq_base.conditions.size() != 1 or not (seq_base.conditions[0] is SequenceCondition):
			continue
		var bent := SequenceCondition.new()
		for src: SequenceStep in (seq_base.conditions[0] as SequenceCondition).steps:
			var made := SequenceStep.new()
			made.part = src.part
			made.need_hit = src.need_hit
			bent.steps.append(made)
		var bent_copy := (load(String(step["kept"])) as Commission).duplicate() as Commission
		var bent_conds: Array[CommissionCondition] = [bent]
		bent_copy.conditions = bent_conds
		_expect(errs, not _has(same_problems(seq_base, bent_copy, true, "표본"), "conditions"), "[어김 ④ 차례] 단계가 같은 새 조건을 다르다고 본다")
		bent.steps[0].part = bent.steps[bent.steps.size() - 1].part
		_expect(errs, _has(same_problems(seq_base, bent_copy, true, "표본"), "conditions"), "[어김 ④ 차례] 첫 단계 부위가 다른 사본을 못 잡는다")
		break
	# ⑧ 문 자리(결정 2271).
	var door_sample: Array = []
	var s2_sample: Array = []
	var split_sample: Array = []
	var act_sample: Array = []
	var latecopy_sample: Array = []
	var act3_split_sample: Array = []
	for slot: Dictionary in Tables.DOOR_SLOTS:
		var before := load(String(slot["before"])) as Commission
		var same_as := load(String(slot["same_as"])) as Commission
		var door_base := load(String(slot["step_base"])) as Commission
		var slot_label := String(slot["before"]).get_file()
		if before == null or same_as == null or door_base == null:
			errs.append("[⑧] %s 문 자리의 파일을 못 읽었다" % slot_label)
			continue
		errs.append_array(door_problems(before, same_as, door_base, String(slot["gate"]), slot_label, String(slot.get("act_gate", "")), String(slot.get("act3_gate", ""))))
		if bool(slot.get("s2_same_duel", false)):
			var split_info: Dictionary = slot.get("s2_end_split", {})
			var s2_excluded := PackedStringArray()
			if not split_info.is_empty():
				s2_excluded = PackedStringArray([String(split_info["flag"])])
			if slot.has("act3_copy"):
				s2_excluded.append(String(slot["act3_gate"]))
			errs.append_array(s2_same_duel_problems(same_as, door_base, String(slot["gate"]), String(slot["step_base"]).get_file(), s2_excluded))
			if s2_sample.is_empty():
				s2_sample = [same_as, door_base, String(slot["gate"])]
			if not split_info.is_empty():
				var split_c := load(String(split_info["path"])) as Commission
				if split_c == null:
					errs.append("[⑧ 마] %s 갈림 사본의 파일을 못 읽었다" % slot_label)
				else:
					errs.append_array(s2_split_problems(same_as, door_base, split_c, String(slot["gate"]), String(split_info["flag"]), String(split_info["path"]).get_file(), sched, PackedStringArray([String(slot["act3_gate"])]) if slot.has("act3_copy") else PackedStringArray()))
					errs.append_array(s2_split_placement_problems(lists, door_base, split_c))
					if split_sample.is_empty():
						split_sample = [same_as, door_base, split_c, String(slot["gate"]), String(split_info["flag"])]
		var slot_from := -1
		var slot_step := {}
		for step: Dictionary in Tables.RECURRING_STEPS:
			if String(step["base"]) == String(slot["step_base"]):
				slot_from = int(step["done_from_day"])
				slot_step = step
		errs.append_array(door_placement_problems(lists, before, door_base, slot_from))
		# 막 사본 · 늦은 사본(결정 2942 · 2943) — 칸이 없는 줄은 이 갈래를 지나지 않는다.
		var slot_group: Array = [door_base]
		var slot_kept: Commission = null
		var slot_failed: Commission = null
		if not slot_step.is_empty():
			slot_kept = load(String(slot_step["kept"])) as Commission
			slot_group.append(slot_kept)
			if String(slot_step["failed"]) != "":
				slot_failed = load(String(slot_step["failed"])) as Commission
				slot_group.append(slot_failed)
		var slot_act_copy: Commission = null
		var slot_late_copy: Commission = null
		if slot.has("act_copy"):
			slot_act_copy = load(String(slot["act_copy"])) as Commission
			var slot_act_same := load(String(slot["act_same_as"])) as Commission
			if slot_act_copy == null or slot_act_same == null:
				errs.append("[⑧ 바] %s 막 사본의 파일을 못 읽었다" % slot_label)
				slot_act_copy = null
			else:
				errs.append_array(act_copy_problems(slot_act_copy, slot_act_same, String(slot["gate"]), String(slot["act_gate"]), String(slot["act_copy"]).get_file(), String(slot.get("act3_gate", ""))))
				if act_sample.is_empty():
					act_sample = [slot_act_same, slot_act_copy, String(slot["gate"]), String(slot["act_gate"])]
		if slot.has("late_copy"):
			slot_late_copy = load(String(slot["late_copy"])) as Commission
			if slot_late_copy == null or slot_kept == null:
				errs.append("[⑧ 사] %s 늦은 사본이나 kept의 파일을 못 읽었다" % slot_label)
				slot_late_copy = null
			else:
				errs.append_array(late_copy_problems(slot_late_copy, door_base, slot_kept, slot_failed, String(slot["gate"]), String(slot["late_gate"]), slot_step, String(slot["late_copy"]).get_file(), String(slot.get("act3_gate", ""))))
				if latecopy_sample.is_empty():
					latecopy_sample = [slot_late_copy, door_base, slot_kept, slot_failed, String(slot["gate"]), String(slot["late_gate"]), slot_step]
		if slot.has("act3_copy"):
			errs.append_array(act3_slot_problems(slot, lists, sched))
			if slot.has("act3_end_split") and act3_split_sample.is_empty():
				var a3_split := slot["act3_end_split"] as Dictionary
				act3_split_sample = [load(String(slot["act3_copy"])), load(String(a3_split["path"])), String(slot["act3_gate"]), String(a3_split["flag"])]
		if slot_act_copy != null or slot_late_copy != null:
			errs.append_array(door_copy_placement_problems(lists, before, slot_group, slot_act_copy, slot_late_copy))
		if door_sample.is_empty():
			door_sample = [before, door_base, slot_from]
	if door_sample.is_empty():
		errs.append("[⑧ 표본] 문 자리 표가 비었다")
		return _ok(errs)
	var d_before: Commission = door_sample[0]
	var d_base: Commission = door_sample[1]
	var d_from := int(door_sample[2])
	var swapped: Array = [{"name": "차례 표본", "day": -1, "commissions": [d_base, d_before]}]
	_expect(errs, _has(door_placement_problems(swapped, d_before, d_base, d_from), "[⑧ 다]"), "[어김 ⑧ 다] S0이 before 앞에 있는 목록을 못 잡는다")
	var lone_tail: Array = [{"name": "꼬리 표본", "day": -1, "commissions": [d_before]}]
	_expect(errs, _has(door_placement_problems(lone_tail, d_before, d_base, d_from), "[⑧ 다]"), "[어김 ⑧ 다] before만 있는 꼬리 판을 못 잡는다")
	# 어김(결정 2944): excluded를 비운 막 사본 · 첫 문단을 S0과 같게 한 늦은 사본.
	if act_sample.is_empty() or latecopy_sample.is_empty():
		errs.append("[⑧ 표본] 막 사본이나 늦은 사본 문 자리가 표에 없다")
	else:
		var bad_act := (act_sample[1] as Commission).duplicate() as Commission
		bad_act.excluded_flags = PackedStringArray()
		_expect(errs, _has(act_copy_problems(bad_act, act_sample[0], String(act_sample[2]), String(act_sample[3]), "표본"), "[⑧ 바]"), "[어김 ⑧ 바] excluded를 비운 막 사본을 못 잡는다")
		var bad_late_copy := (latecopy_sample[0] as Commission).duplicate() as Commission
		bad_late_copy.dialogue = (latecopy_sample[1] as Commission).dialogue
		_expect(errs, _has(late_copy_problems(bad_late_copy, latecopy_sample[1], latecopy_sample[2], latecopy_sample[3], String(latecopy_sample[4]), String(latecopy_sample[5]), latecopy_sample[6], "표본"), "[⑧ 사]"), "[어김 ⑧ 사] 첫 문단이 S0과 같은 늦은 사본을 못 잡는다")
	# 어김(결정 2821): 첫 문단이 same_as와 같은 S2.
	if s2_sample.is_empty():
		errs.append("[⑧ 표본] s2_same_duel 문 자리가 표에 없다")
	else:
		var s2_same_as: Commission = s2_sample[0]
		var same_para := (s2_sample[1] as Commission).duplicate() as Commission
		same_para.dialogue = s2_same_as.dialogue
		_expect(errs, _has(s2_same_duel_problems(s2_same_as, same_para, String(s2_sample[2]), "표본"), "[⑧ 라]"), "[어김 ⑧ 라] 첫 문단이 같은 S2를 못 잡는다")
	# 어김(결정 2827): 갈림 사본의 requires가 [flag] 하나 · 사연이 s2와 같음 · 목록에서 s2 앞에 섬.
	if split_sample.is_empty():
		errs.append("[⑧ 표본] s2_end_split 문 자리가 표에 없다")
	else:
		var sp_same_as: Commission = split_sample[0]
		var sp_s2: Commission = split_sample[1]
		var sp_split: Commission = split_sample[2]
		var sp_gate := String(split_sample[3])
		var sp_flag := String(split_sample[4])
		var flag_only := sp_split.duplicate() as Commission
		flag_only.requires_flags = PackedStringArray([sp_flag])
		_expect(errs, _has(s2_split_problems(sp_same_as, sp_s2, flag_only, sp_gate, sp_flag, "표본", sched, PackedStringArray(["story.act.3"])), "[⑧ 마]"), "[어김 ⑧ 마] requires가 [flag] 하나인 갈림 사본을 못 잡는다")
		var same_text := sp_split.duplicate() as Commission
		same_text.dialogue = sp_s2.dialogue
		_expect(errs, _has(s2_split_problems(sp_same_as, sp_s2, same_text, sp_gate, sp_flag, "표본", sched, PackedStringArray(["story.act.3"])), "[⑧ 마]"), "[어김 ⑧ 마] 사연이 s2와 같은 갈림 사본을 못 잡는다")
		var reversed_lists: Array = []
		for entry: Dictionary in lists:
			var rcs: Array = (entry["commissions"] as Array).duplicate()
			var at_s2 := rcs.find(sp_s2)
			var at_split := rcs.find(sp_split)
			if at_s2 >= 0 and at_split >= 0:
				rcs[at_s2] = sp_split
				rcs[at_split] = sp_s2
				reversed_lists.append({"name": entry["name"], "day": entry["day"], "commissions": rcs})
		if reversed_lists.is_empty():
			errs.append("[⑧ 표본] s2와 갈림 사본이 함께 선 날 목록이 없다")
		else:
			_expect(errs, _has(s2_split_placement_problems(reversed_lists, sp_s2, sp_split), "[⑧ 마]"), "[어김 ⑧ 마] 갈림 사본이 s2 앞에 선 목록을 못 잡는다")
	# 어김(결정 3277): requires에서 갈림 표시를 뺀 3막 갈림 사본.
	if act3_split_sample.is_empty():
		errs.append("[⑧ 표본] act3_end_split 문 자리가 표에 없다")
	else:
		var a3_flag := String(act3_split_sample[3])
		var a3_bad := (act3_split_sample[1] as Commission).duplicate() as Commission
		var a3_requires := PackedStringArray()
		for a3_one in a3_bad.requires_flags:
			if a3_one != a3_flag:
				a3_requires.append(a3_one)
		a3_bad.requires_flags = a3_requires
		_expect(errs, not act3_split_problems(act3_split_sample[0], a3_bad, String(act3_split_sample[2]), a3_flag, "표본", sched).is_empty(), "[어김 ⑧ 3막 ⑥] requires에 갈림 표시가 없는 3막 갈림 사본을 못 잡는다")
	return _ok(errs)


## ⑧ (마) (결정 2827): 장 끝 표시로 갈리는 둘째 S2 — s2와 같은 판 · 첫 문단이 same_as와도 s2와도 다름, requires [문, flag] · excluded 빔, flag는 실제 일정 장의 끝 표시이고 그 장의 막이 문의 막.
func s2_split_problems(same_as: Commission, s2: Commission, split: Commission, gate: String, flag: String, label: String, sched: DaySchedule, excluded: PackedStringArray = PackedStringArray()) -> Array[String]:
	var out: Array[String] = []
	for problem in same_problems(same_as, split, true, label):
		out.append("[⑧ 마] " + problem)
	var para := split.dialogue.get_slice("\n", 0)
	if para == same_as.dialogue.get_slice("\n", 0) or para == s2.dialogue.get_slice("\n", 0):
		out.append("[⑧ 마] %s: 사연의 첫 문단이 same_as나 s2와 같다" % label)
	if split.requires_flags != PackedStringArray([gate, flag]) or split.excluded_flags != excluded:
		out.append("[⑧ 마] %s: requires_flags가 [%s, %s]가 아니거나 excluded_flags가 기대(%s)와 다르다" % [label, gate, flag, str(excluded)])
	for problem in line_problems(split, label):
		out.append("[⑧ 마] " + problem)
	if not flag.begins_with(StoryLine.END_PREFIX):
		out.append("[⑧ 마] %s: %s가 장 끝 표시가 아니다" % [label, flag])
	else:
		var chapter_id := flag.get_slice(".", 2)
		var found := false
		for chapter in sched.chapters:
			if chapter != null and String(chapter.id) == chapter_id:
				found = true
				if chapter.act != gate.get_slice(".", 2).to_int():
					out.append("[⑧ 마] %s: 장 %s의 막 %d가 문 %s의 막과 다르다" % [label, chapter_id, chapter.act, gate])
		if not found:
			out.append("[⑧ 마] %s: 장 %s가 실제 일정에 없다" % [label, chapter_id])
	return out


## ⑧ (마) 놓임: s2가 있는 목록에서는 split이 바로 뒤, split이 있는 목록에서는 s2가 바로 앞.
func s2_split_placement_problems(lists: Array, s2: Commission, split: Commission) -> Array[String]:
	var out: Array[String] = []
	for entry: Dictionary in lists:
		var cs: Array = entry["commissions"]
		var at_s2 := cs.find(s2)
		var at_split := cs.find(split)
		if at_s2 >= 0 and at_split != at_s2 + 1:
			out.append("[⑧ 마] %s: s2 뒤에 갈림 사본이 바로 없다" % entry["name"])
		if at_split >= 0 and (at_s2 < 0 or at_split != at_s2 + 1):
			out.append("[⑧ 마] %s: 갈림 사본 바로 앞에 s2가 없다" % entry["name"])
	return out


## ⑧ (라) (결정 2817 · 2821): s2_same_duel인 문 자리의 S2는 same_as와 같은 판이고 첫 문단만 다르며 requires_flags가 [문] 하나, excluded_flags는 `excluded`(기본 빔 — 갈림 줄은 [flag], 2827).
func s2_same_duel_problems(same_as: Commission, s2: Commission, gate: String, label: String, excluded: PackedStringArray = PackedStringArray()) -> Array[String]:
	var out: Array[String] = []
	for problem in same_problems(same_as, s2, true, label):
		out.append("[⑧ 라] " + problem)
	if s2.dialogue.get_slice("\n", 0) == same_as.dialogue.get_slice("\n", 0):
		out.append("[⑧ 라] %s: 사연의 첫 문단이 same_as와 같다" % label)
	if s2.requires_flags != PackedStringArray([gate]) or s2.excluded_flags != excluded:
		out.append("[⑧ 라] %s: requires_flags가 [%s] 하나가 아니거나 excluded_flags가 기대와 다르다" % [label, gate])
	for problem in line_problems(s2, label):
		out.append("[⑧ 라] " + problem)
	return out


# ================================================================ T427

## 늦은 단(결정 2245, 계획 094): 앞 단과 고유 하나만 다르고, 날이 매듭 이야기 바로 뒤다. 순수 함수(입력 → 문제 목록)다.
func late_tier_problems(prev: Array, now: Array, from_day: int, tale_from: int, other_days: Array, label: String, ladder_max: int = 16) -> Array[String]:
	var out: Array[String] = []
	if from_day != tale_from + 1:
		out.append("[①] %s: from_day %d (기대 이야기의 from_day %d + 1)" % [label, from_day, tale_from])
	var prev_base: Array = []
	var prev_sig: Array = []
	var now_base: Array = []
	var now_sig: Array = []
	for atk: AttackData in prev:
		if atk.signature:
			prev_sig.append(atk)
		else:
			prev_base.append(atk)
	for atk: AttackData in now:
		if atk.signature:
			now_sig.append(atk)
		else:
			now_base.append(atk)
	if prev_base != now_base:
		out.append("[②] %s: 기본 공격이 앞 단과 다르다" % label)
	var changed := 0
	for atk in now_sig:
		if not prev_sig.has(atk):
			changed += 1
	if changed != 1 or prev_sig.size() != now_sig.size():
		out.append("[②] %s: 고유가 앞 단과 %d개 다르다(기대 하나)" % [label, changed])
	for day in other_days:
		if int(day) > ladder_max:
			out.append("[③] %s: 늦은 단이 아닌 단이 %d일차에 선다(사다리 ≤ %d)" % [label, int(day), ladder_max])
	return out


func t427_late_tiers() -> String:
	var errs: Array[String] = []
	var sched := load(SCHEDULE_PATH) as DaySchedule
	var sample: Array = []
	var act2_sample: Array = []
	for id: String in Tables.LATE_TIERS:
		var spec: Dictionary = Tables.LATE_TIERS[id]
		var opp_id: String = String(spec.get("opponent", id))
		var opp := load(OPPONENT_DIR.path_join(opp_id + ".tres")) as OpponentData
		if opp == null or sched == null:
			errs.append("[①] %s: 상대나 일정을 못 읽었다" % id)
			continue
		var index := int(spec["tier"]) - 2
		if index < 1 or index >= opp.tiers.size():
			errs.append("[①] %s: %d단이 tiers에 없다" % [id, int(spec["tier"])])
			continue
		var tale_from := -1
		if spec.has("after_chapter"):
			var chapter := load(String(spec["after_chapter"])) as StoryChapter
			if chapter == null:
				errs.append("[①] %s: 장을 못 읽었다" % id)
				continue
			tale_from = chapter.min_day
		else:
			for tale in sched.tales:
				if tale != null and String(tale.id) == String(spec["after_tale"]):
					tale_from = tale.from_day
		# 같은 상대의 다른 늦은 단은 사다리가 아니니 ③에서 뺀다(결정 2925).
		var skip: Array = [index]
		var other_late_day := -1
		for other_id: String in Tables.LATE_TIERS:
			var other_spec: Dictionary = Tables.LATE_TIERS[other_id]
			if other_id != id and String(other_spec.get("opponent", other_id)) == opp_id:
				skip.append(int(other_spec["tier"]) - 2)
				other_late_day = int(other_spec["from_day"])
		var other_days: Array = []
		for i in opp.tiers.size():
			if not skip.has(i):
				other_days.append(opp.tiers[i].from_day)
		var prev: Array = opp.tiers[index - 1].attacks
		var now: Array = opp.tiers[index].attacks
		errs.append_array(late_tier_problems(prev, now, opp.tiers[index].from_day, tale_from, other_days, id, int(spec.get("ladder_max", 16))))
		_expect(errs, opp.tiers[index].from_day == int(spec["from_day"]), "[①] %s: from_day %d (표 %d)" % [id, opp.tiers[index].from_day, int(spec["from_day"])])
		if sample.is_empty():
			sample = [prev, now, opp.tiers[index].from_day, tale_from, other_days]
		if id == "opponent_01_act2" and other_late_day > 0:
			var bad_days: Array = other_days.duplicate()
			bad_days.append(other_late_day)
			act2_sample = [prev, now, opp.tiers[index].from_day, tale_from, bad_days]
	if sample.is_empty():
		errs.append("[표본] 늦은 단 표가 비었다")
		return _ok(errs)
	# 어김 단언 둘: 기본까지 바뀐 늦은 단 · from_day가 어긋난 늦은 단.
	var s_prev: Array = sample[0]
	var s_now: Array = sample[1]
	var bad_base: Array = s_now.duplicate()
	bad_base[0] = s_now[1]
	_expect(errs, _has(late_tier_problems(s_prev, bad_base, int(sample[2]), int(sample[3]), sample[4], "표본"), "[②]"), "[어김 ②] 기본까지 바뀐 늦은 단을 못 잡는다")
	_expect(errs, _has(late_tier_problems(s_prev, s_now, int(sample[3]) + 2, int(sample[3]), sample[4], "표본"), "[①]"), "[어김 ①] from_day가 어긋난 늦은 단을 못 잡는다")
	# 둘째 늦은 단 줄에 1막 늦은 단의 날이 other_days로 들면 ③이 잡아야 한다(빼는 갈래가 일하는지, 결정 2925).
	if act2_sample.is_empty():
		errs.append("[표본] 둘째 늦은 단 줄(opponent_01_act2)이 없다")
	else:
		_expect(errs, _has(late_tier_problems(act2_sample[0], act2_sample[1], int(act2_sample[2]), int(act2_sample[3]), act2_sample[4], "표본2"), "[③]"), "[어김 ③] 1막 늦은 단의 날을 사다리로 센 것을 못 잡는다")
	return _ok(errs)
