class_name SoundKeys
extends RefCounted
## 소리 열쇠 56의 표와 파일 경로 짓기(계획 A03, 결정 6042 · 6043). 바이블 10.1의 열쇠 · 위계 칸과 같아야 한다(T6045).
## 경로는 이 파일의 함수로만 짓는다: 테스트도 같다(글로 지으면 check.ps1의 표 검사가 막는다).

enum Variation { NONE, FILES, FILES_PITCH }

const SFX_DIR := "res://assets/audio/sfx/"
const MUSIC_DIR := "res://assets/audio/music/"
const AMBIENCE_DIR := "res://assets/audio/ambience/"
## 6042: 효과음은 WAV 먼저, 음악 · 환경음은 OGG 먼저. 없으면 조용함.
const SFX_EXTS: Array[String] = ["wav", "ogg", "mp3"]
const MUSIC_EXTS: Array[String] = ["ogg", "mp3", "wav"]
## 한 열쇠의 파일 수 상한: `<열쇠>` · `_2` · `_3` · `_4`.
const MAX_FILES := 4
## H3 · H5의 높이 흔들기(반음, 6043).
const PITCH_SEMITONES := 0.4

## 6103: 목소리 묶음 `<묶음>/<묶음>_01.wav`(9.5). 형식 차례는 SFX_EXTS.
const VOICE_DIR := "res://assets/audio/voice/"
const VOICE_BANKS: Array[StringName] = [&"low", &"mid", &"high", &"rough"]
const VOICE_FALLBACK_BANK := &"mid"
const VOICE_MAX_FILES := 12
const VOICE_SEMITONE_MIN := -4
const VOICE_SEMITONE_MAX := 4
const VOICE_RATE_MIN := 8
const VOICE_RATE_MAX := 14

const BUS_SIGNAL := &"Signal"
const BUS_ACTION := &"Action"
const BUS_UI := &"Ui"

const MUSIC_LOOPS: Array[StringName] = [&"mus_title", &"mus_counter", &"mus_duel", &"mus_closing", &"mus_duel_frame", &"mus_duel_grave", &"mus_duel_sly"]
const DUEL_MUSIC_DEFAULT := &"mus_duel"
const DUEL_FRAME_MUSIC := &"mus_duel_frame"
## 6201: 의뢰의 `duel_music`에 적을 수 있는 곡. 비면 DUEL_MUSIC_DEFAULT
const DUEL_MUSIC_CHOICES: Array[StringName] = [&"mus_duel_grave", &"mus_duel_sly"]
const STINGS: Array[StringName] = [&"sting_settle_full", &"sting_settle_part", &"sting_settle_none", &"sting_chapter", &"sting_act"]
const AMBIENCE_PLACES: Array[StringName] = [&"counter", &"alley", &"court", &"piazza"]

## {열쇠: [버스, 칸(1~5 = H1~H5), 변주]}. 칸은 바이블 10.1 표의 위계 칸이다.
## 변주(6043): H1 없음, H2 파일 변주(E2 축 넷은 없음), H3 · H5 파일 변주 + 높이 흔들기.
const KEYS := {
	&"duel_tell": [&"Signal", 1, Variation.NONE],
	&"duel_tell_heavy": [&"Signal", 1, Variation.NONE],
	&"duel_tell_dive": [&"Signal", 1, Variation.NONE],
	&"duel_tell_charge": [&"Signal", 1, Variation.NONE],
	&"duel_tell_shove": [&"Signal", 1, Variation.NONE],
	&"duel_feint": [&"Signal", 1, Variation.NONE],
	&"duel_withdraw": [&"Signal", 1, Variation.NONE],
	&"duel_block": [&"Signal", 2, Variation.FILES],
	&"duel_block_closed": [&"Signal", 2, Variation.FILES],
	&"duel_parry": [&"Signal", 2, Variation.NONE],
	&"duel_parry_chain": [&"Signal", 2, Variation.NONE],
	&"duel_dodge_open": [&"Signal", 2, Variation.NONE],
	&"duel_bitten": [&"Signal", 2, Variation.FILES],
	&"duel_my_blocked": [&"Signal", 2, Variation.FILES],
	&"duel_whiff": [&"Signal", 2, Variation.FILES],
	&"duel_spike": [&"Signal", 2, Variation.FILES],
	&"duel_meet": [&"Signal", 2, Variation.FILES],
	&"duel_graze_dealt": [&"Signal", 2, Variation.FILES],
	&"duel_graze_taken": [&"Signal", 2, Variation.FILES],
	&"duel_stagger": [&"Signal", 2, Variation.NONE],
	&"duel_recover": [&"Signal", 2, Variation.FILES],
	&"duel_hit_dealt": [&"Signal", 2, Variation.FILES],
	&"duel_hit_taken": [&"Signal", 2, Variation.FILES],
	&"duel_hit_forbidden": [&"Signal", 2, Variation.FILES],
	&"duel_disarm": [&"Signal", 2, Variation.FILES],
	&"duel_pushed_back": [&"Signal", 2, Variation.FILES],
	&"duel_time_up": [&"Signal", 2, Variation.FILES],
	&"duel_press": [&"Action", 3, Variation.FILES_PITCH],
	&"duel_swing_thrust": [&"Action", 3, Variation.FILES_PITCH],
	&"duel_swing_cut": [&"Action", 3, Variation.FILES_PITCH],
	&"duel_lunge": [&"Action", 3, Variation.FILES_PITCH],
	&"duel_opp_swing": [&"Action", 3, Variation.FILES_PITCH],
	&"duel_step": [&"Action", 3, Variation.FILES_PITCH],
	&"duel_guard_up": [&"Action", 3, Variation.FILES_PITCH],
	&"duel_begin": [&"Action", 3, Variation.FILES_PITCH],
	&"counter_enter": [&"Ui", 5, Variation.FILES_PITCH],
	&"counter_accept": [&"Ui", 5, Variation.FILES_PITCH],
	&"counter_refuse": [&"Ui", 5, Variation.FILES_PITCH],
	&"counter_haggle_agreed": [&"Ui", 5, Variation.FILES_PITCH],
	&"counter_haggle_refused": [&"Ui", 5, Variation.FILES_PITCH],
	&"settle_coin": [&"Ui", 5, Variation.FILES_PITCH],
	&"settle_rep_up": [&"Ui", 5, Variation.FILES_PITCH],
	&"settle_rep_down": [&"Ui", 5, Variation.FILES_PITCH],
	&"settle_star_up": [&"Ui", 5, Variation.FILES_PITCH],
	&"settle_star_down": [&"Ui", 5, Variation.FILES_PITCH],
	&"settle_injury": [&"Ui", 5, Variation.FILES_PITCH],
	&"closing_ledger_line": [&"Ui", 5, Variation.FILES_PITCH],
	&"closing_coin_out": [&"Ui", 5, Variation.FILES_PITCH],
	&"closing_chapter_page": [&"Ui", 5, Variation.FILES_PITCH],
	&"closing_next_day": [&"Ui", 5, Variation.FILES_PITCH],
	&"shop_buy": [&"Ui", 5, Variation.FILES_PITCH],
	&"shop_new_item": [&"Ui", 5, Variation.FILES_PITCH],
	&"ui_button": [&"Ui", 5, Variation.FILES_PITCH],
	&"ui_panel_open": [&"Ui", 5, Variation.FILES_PITCH],
	&"ui_panel_close": [&"Ui", 5, Variation.FILES_PITCH],
	&"ui_page": [&"Ui", 5, Variation.FILES_PITCH],
}


## 6135: 화면이 막을 글로 보이는 것은 2막부터라(2185) 소리도 그때부터.
const ACT_STING_FROM := 2


## 6135: 폐점의 장 사건에 거는 짧은 곡. 새 막의 첫 장이 열리는 날만 막의 곡, 다른 장 사건은 장의 곡.
static func story_sting(chapters: Array, summary: Dictionary) -> StringName:
	var opened := str(summary.get("story_opened", ""))
	var ended: Dictionary = summary.get("story_ended", {})
	if opened != "":
		for i in chapters.size():
			var chapter := chapters[i] as StoryChapter
			if chapter == null or str(chapter.id) != opened:
				continue
			var previous: StoryChapter = null
			if i > 0:
				previous = chapters[i - 1] as StoryChapter
			var first_of_act: bool = previous == null or previous.act < chapter.act
			if chapter.act >= ACT_STING_FROM and first_of_act:
				return &"sting_act"
			break
	if opened != "" or not ended.is_empty():
		return &"sting_chapter"
	return &""


static func duel_music_of(commission: Commission) -> StringName:
	if commission == null or not DUEL_MUSIC_CHOICES.has(commission.duel_music):
		return DUEL_MUSIC_DEFAULT
	return commission.duel_music


static func bus_of(key: StringName) -> StringName:
	var row: Array = KEYS.get(key, [])
	return StringName(row[0]) if not row.is_empty() else &""


static func slot_of(key: StringName) -> int:
	var row: Array = KEYS.get(key, [])
	return int(row[1]) if not row.is_empty() else 0


static func variation_of(key: StringName) -> int:
	var row: Array = KEYS.get(key, [])
	return int(row[2]) if not row.is_empty() else Variation.NONE


## 효과음 파일. index 1은 `<열쇠>`, 2~4는 `<열쇠>_<n>`.
static func sfx_path(key: StringName, ext: String = "wav", index: int = 1) -> String:
	var tail := "" if index <= 1 else "_%d" % index
	return "%s%s%s.%s" % [SFX_DIR, key, tail, ext]


## 음악 큐(반복 곡 `mus_*` · 짧은 곡 `sting_*`)의 파일.
static func music_path(cue: StringName, ext: String = "ogg") -> String:
	return "%s%s.%s" % [MUSIC_DIR, cue, ext]


## 환경음의 파일. place는 `counter` 또는 무대 파일 이름(`alley` 따위).
static func ambience_path(place: StringName, ext: String = "ogg") -> String:
	return "%samb_%s.%s" % [AMBIENCE_DIR, place, ext]


## 목소리 음절 파일. index는 1~VOICE_MAX_FILES.
static func voice_path(bank: StringName, index: int = 1, ext: String = "wav") -> String:
	return "%s%s/%s_%02d.%s" % [VOICE_DIR, bank, bank, index, ext]


## 화면 코드용 얇은 감싸개. `--script` 걷기에는 자동 로드 Sound가 없어 맨 이름을 못 쓰니 여기서 찾는다(없으면 조용히 넘어감).
static func player() -> Node:
	var loop: MainLoop = Engine.get_main_loop()
	if loop is SceneTree:
		return (loop as SceneTree).root.get_node_or_null(^"Sound")
	return null


static func play(key: StringName) -> void:
	var s: Node = player()
	if s != null:
		s.call(&"play", key)


static func play_after(sec: float, key: StringName) -> void:
	var s: Node = player()
	if s != null:
		s.call(&"play_after", sec, key)


static func sting(cue: StringName) -> void:
	var s: Node = player()
	if s != null:
		s.call(&"sting", cue)


static func enter_scene(scene: StringName, place: StringName = &"") -> void:
	var s: Node = player()
	if s != null:
		s.call(&"enter_scene", scene, place)
