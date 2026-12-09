class_name VoiceBook
extends Resource
## 목소리 표(계획 A04, 결정 6100 · 6101). 열쇠는 이름, 줄은 [묶음, 반음, 초당 음절]. 판정 · 일정 · 저장에 닿지 않는다.

const FNV_OFFSET := 0x811C9DC5
const FNV_PRIME := 0x01000193
const DEFAULT_BANKS: Array[StringName] = [&"low", &"mid", &"high"]

@export var people: Dictionary = {}


## 이름에서 제 이름: 앞뒤 공백을 걷고 공백으로 나눈 마지막 낱말. 직함은 막을 지나며 바뀐다(characters.md ines S4).
static func person_of(client_name: String) -> String:
	var parts := client_name.strip_edges().split(" ", false)
	return parts[parts.size() - 1] if parts.size() > 0 else ""


## 엔진의 String.hash()는 판이 바뀌면 달라질 수 있어 쓰지 않는다(6101).
static func fnv1a32(bytes: PackedByteArray) -> int:
	var h := FNV_OFFSET
	for b in bytes:
		h = ((h ^ int(b)) * FNV_PRIME) & 0xFFFFFFFF
	return h


## 줄이 없는 이름의 목소리. rough는 이름만으로 주지 않는다.
static func default_voice(person: String) -> Dictionary:
	var h := fnv1a32(person.to_utf8_buffer())
	return {
		"bank": DEFAULT_BANKS[h % 3],
		"semitones": int((h >> 8) % 7) - 3,
		"rate": 9 + int((h >> 16) % 4),
		"source": &"default",
	}


## 빈 글이면 맞는 줄.
static func row_error(row_name: String, row: Variant) -> String:
	if row_name.strip_edges() == "":
		return "열쇠가 빈 글"
	if not (row is Array) or (row as Array).size() != 3:
		return "%s: 줄이 [묶음, 반음, 빠르기]가 아님" % row_name
	var cells: Array = row
	var bank_ok: bool = (cells[0] is StringName or cells[0] is String) and SoundKeys.VOICE_BANKS.has(StringName(cells[0]))
	if not bank_ok:
		return "%s: 묶음이 %s" % [row_name, str(cells[0])]
	if typeof(cells[1]) != TYPE_INT or int(cells[1]) < SoundKeys.VOICE_SEMITONE_MIN or int(cells[1]) > SoundKeys.VOICE_SEMITONE_MAX:
		return "%s: 반음이 %s" % [row_name, str(cells[1])]
	if typeof(cells[2]) != TYPE_INT or int(cells[2]) < SoundKeys.VOICE_RATE_MIN or int(cells[2]) > SoundKeys.VOICE_RATE_MAX:
		return "%s: 빠르기가 %s" % [row_name, str(cells[2])]
	return ""


## {bank, semitones, rate, source}. 전체 이름 줄 → 제 이름 줄 → 기본 목소리. 빈 이름은 빈 사전(웅얼거림이 없다).
func voice_of(client_name: String) -> Dictionary:
	var full := client_name.strip_edges()
	if full == "":
		return {}
	if people.has(full) and row_error(full, people[full]) == "":
		return _from_row(people[full], &"full")
	var person := person_of(full)
	if people.has(person) and row_error(person, people[person]) == "":
		return _from_row(people[person], &"person")
	return default_voice(person)


static func _from_row(row: Array, source: StringName) -> Dictionary:
	return {"bank": StringName(row[0]), "semitones": int(row[1]), "rate": int(row[2]), "source": source}
