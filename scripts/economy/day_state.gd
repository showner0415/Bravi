class_name DayState
extends RefCounted
## 하루의 상태와 장부. Node에 의존하지 않는다(화면은 이것을 읽고 전환만 부른다).
##
## 단계: COUNTER(손님의 사연) → 맡으면 DUEL → SETTLEMENT → 다음 손님을 만나게 되면 COUNTER, 아니면 CLOSING
##       → 다음 날이면 COUNTER.
##       COUNTER에서 돌려보내면 다음 손님의 COUNTER, 기다리는 손님이 없으면 CLOSING.
## 손님은 차례로 한 명씩 온다. 하루에 맡는 결투는 duels_per_day까지이고, 차면 남은 손님은 돌아간다.
## 부상은 그날 남은 결투를 줄인다(duels_lost, 계획 R03).
## 못 만난 이야기 손님은 다른 날 줄에 다시 선다(TaleLine, 계획 R03b). 표시는 flags의 tale_ 글이고 저장에 새 칸은 없다.
## 단계에 맞지 않는 요청은 아무것도 바꾸지 않고 false를 돌려준다(오류를 찍지 않는다).
## 수입은 정산 때마다 소지금에 더하고, 지출(임대료 + 치료비)은 폐점에 들어설 때 한 번 뺀다. 견습의 몫과 품삯도 그때 한 번(2678).
## 업그레이드는 폐점에서 사고, 그 효과는 다음 날부터 난다(사는 때가 그날의 정산과 지출이 끝난 뒤다).
## 하루치는 owned에 든 채 저장된다(2667).

enum Phase { COUNTER, DUEL, SETTLEMENT, CLOSING }
## 지금 손님과의 흥정("값을 올려 부른다"). 한 손님에게 한 번뿐이고 되돌릴 수 없다.
enum Haggle { NONE, AGREED, REFUSED }
## 지금 손님의 이야기 꼬리표(tale_tag): 없음 / 오늘 규칙이 끼운 손님 / 돌려보냈던 손님 / 오늘까지인 일.
enum TaleTag { NONE, RETURNED, PUT_OFF, LAST_DAY }

## 저장의 형식 버전. 다른 버전의 저장은 읽지 않는다(옮기지 않는다).
const SAVE_VERSION := 1
## 흥정 주사위의 씨앗이 가질 수 있는 가장 큰 값(randi의 범위).
const DICE_SEED_MAX := 4294967295

## 기본 경제 규칙. 업그레이드가 적용된 것은 effective_rules()다.
var rules: EconomyRules
## 오늘의 손님. 일정이 있으면 하루를 시작할 때마다 일정에서 가져온 것이다.
var data: DayData
## 가게에 나오는 업그레이드의 목록. null이면 살 것이 없다.
var catalog: UpgradeCatalog
## 날의 순서. null이면 날마다 처음 받은 DayData다.
var schedule: DaySchedule
## 처음 받은 DayData. 일정이 그날의 하루를 주지 못할 때 쓴다.
var _fallback_data: DayData
## 평판의 규칙. null이거나 enabled가 거짓이면 평판이 없다.
var reputation_rules: ReputationRules

# --- 날을 넘는 것 (저장에 드는 것. saved_state / restore) ---
var day_number := 1
var money := 0
## 가진 업그레이드의 id. 효과를 낼 때 목록에서 찾는다.
var owned: Array[StringName] = []
## 평판. 맡은 의뢰의 정산 때 움직인다. 평판이 없으면 0에서 움직이지 않는다.
var reputation := 0
## 흥정 주사위의 씨앗. 새로 시작할 때 한 번 뽑고 저장에 든다.
## 같은 가게의 같은 날 같은 순번의 손님은 같은 주사위다(haggle_roll).
var dice_seed := 0
## 남긴 플래그(계획 047). 맡아 정산한 의뢰의 sets_flags이고 다음 날 아침부터 손님 목록을 거른다(결정 752).
var flags := PackedStringArray()

# --- 하루의 것 ---
var phase: int = Phase.COUNTER
## 지금 의뢰의 순번(0부터).
var index := 0
## 오늘 끝낸 결투의 정산 결과. settle()이 돌려준 Dictionary 그대로다(숫자와 글만 담는다).
var results: Array[Dictionary] = []
## 오늘 돌려보낸 손님의 이름. 돌려보낸 순서다.
var declined: Array[String] = []
## 방금 돌려보낸 손님. {"client_name", "line"}. 손님을 맡거나 날이 바뀌면 비운다.
var last_declined: Dictionary = {}
var _summary: Dictionary = {}
## 오늘 오는 손님 수. 하루를 시작할 때 그때의 평판으로 정하고 그날 안에는 바뀌지 않는다.
var _guest_count := 0
## 오늘을 시작할 때의 평판.
var day_start_reputation := 0
## 흥정의 결과와, 그 흥정을 한 손님의 순번. 순번이 지금 손님과 다르면 흥정은 없는 것이다(haggle_state).
var _haggle: int = Haggle.NONE
var _haggle_index := -1
## 덤 주문을 맡은 손님의 순번 · 편. 다르면 맡지 않은 것(R10b 5239 — 흥정 꼴, 저장 안 함).
var _extra_index := -1
var _extra_side := -1
## 짝이 있는 손님 자리에서 지금 말하는 쪽: 0이면 목록의 의뢰, 1이면 그 짝(결정 750).
var _side := 0
## 이 폐점에서 처음 열린 업그레이드의 id(unlocked_today).
var _unlocked_today: Array[StringName] = []
## 아침에 이미 열려 있던 unlock_any 물건의 id. 하루의 변수이고 저장하지 않는다(계획 090 2681).
var _open_morning_any: Array[StringName] = []
## 오늘 규칙이 줄에 끼운 이야기의 id와, 오늘 맡아 정산한 이야기의 id. 하루의 변수이고 저장하지 않는다(아침의 플래그와 날로 다시 지어진다).
var _returned := PackedStringArray()
var _settled_tales: Array[String] = []
## 오늘 줄의 머리에 선 장의 열쇠 이야기 id(계획 065). 하루의 변수이고 저장하지 않는다.
var _chapter_guests := PackedStringArray()
## 오늘 끝난 장 {"chapter", "end"}(없으면 빈 사전)과, 오늘 다시 청함이 정해진 장의 새 첫날(없으면 0). 폐점 카드가 읽는다(계획 065a 결정 1609). 하루의 변수이고 저장하지 않는다.
var _story_ended: Dictionary = {}
var _story_retry_day := 0
## 끝까지 들은 사연 글 {글: true}. 저장하지 않고 날을 넘어 산다 — U01 결정 6006 · 6013(실행의 사전은 GameSession이 넘긴다).
var heard_dialogues: Dictionary = {}

## 저장에서 읽는 플래그의 상한(결정 1590). 한 표시는 64자까지다.
const FLAG_READ_LIMIT := 4096
const FLAG_TEXT_LIMIT := 64

## 부상으로 결투를 잃은 날의 폐점에 flags에 적는 표시(계획 R03c 결정 1260).
const INJURY_LOST_FLAG := "event.injury_duel_lost"


## 일정(p_schedule)이 있으면 p_data는 대체값이다: 일정이 그날의 하루를 주지 못할 때만 쓴다.
func _init(p_rules: EconomyRules, p_data: DayData, p_catalog: UpgradeCatalog = null,
		p_schedule: DaySchedule = null, p_reputation: ReputationRules = null) -> void:
	var seed_rng := RandomNumberGenerator.new()
	seed_rng.randomize()
	dice_seed = seed_rng.randi()
	rules = p_rules
	data = p_data
	_fallback_data = p_data
	catalog = p_catalog
	schedule = p_schedule
	reputation_rules = p_reputation
	money = rules.starting_money
	# 첫날의 손님 수가 평판에 달렸으므로 하루를 시작하기 전에 정한다.
	reputation = reputation_rules.clamp_value(reputation_rules.start) if has_reputation() else 0
	_begin_day()


# ---------------------------------------------------------------- 순수 함수

## a x b / d를 0.5 올림으로 반올림한다. 정수 연산만 쓴다(부동소수를 지나지 않는다).
static func round_div(a: int, b: int, d: int) -> int:
	@warning_ignore("integer_division")
	return (a * b * 2 + d) / (2 * d)


## 전액 기준치(1~100으로 자른 값). 100이면 기준치가 없는 것이다.
static func full_pay_score(p_rules: EconomyRules) -> int:
	return clampi(p_rules.full_pay_score, 1, 100)


## 보수에 쓰는 충족도: 충족도를 전액 기준치에 견준 비율(0~100). 기준치 이상이면 100이다.
## 기준치가 100이면 충족도 그대로다.
static func pay_score(score: int, p_rules: EconomyRules) -> int:
	return mini(100, round_div(clampi(score, 0, 100), 100, full_pay_score(p_rules)))


## 충족도로 받는 돈. {"base": 기본 보수, "tip": 팁}
## 기본 보수는 보수에 쓰는 충족도에 비례하고, 팁은 그것이 tip_floor를 넘는 만큼에 비례한다.
## full_pay_covers_tip이 거짓이면 팁만 원래 충족도로 계산한다.
## 팁에는 tip_bonus_percent가 덧붙는다(0이면 덧붙임이 없을 때와 같은 값이다).
## 기본 보수에는 base_bonus_percent가 덧붙는다. 충족도 비례와 한 식에서 곱하고 한 번 반올림한다
## (0이면 덧붙임이 없을 때와 같은 정수다. 100 + 덧붙임은 0 아래로 내려가지 않는다).
static func payout(score: int, base_reward: int, tip_max: int, p_rules: EconomyRules) -> Dictionary:
	var paid := pay_score(score, p_rules)
	var base := round_div(base_reward * maxi(100 + p_rules.base_bonus_percent, 0), paid, 10000)
	var tip := 0
	var tip_score := paid if p_rules.full_pay_covers_tip else clampi(score, 0, 100)
	var tip_floor := clampi(p_rules.tip_floor, 0, 100)
	if tip_score > tip_floor:
		tip = round_div(tip_max * (100 + p_rules.tip_bonus_percent), tip_score - tip_floor, 100 * (100 - tip_floor))
	return {"base": base, "tip": tip}


## 덧붙임이 든 팁의 최대.
static func boosted_tip_max(tip_max: int, p_rules: EconomyRules) -> int:
	return round_div(tip_max, 100 + p_rules.tip_bonus_percent, 100)


## 덧붙임이 든 기본 보수의 최대. 충족도 100에서 payout이 주는 기본 보수와 같은 값이다.
static func boosted_base_max(base_reward: int, p_rules: EconomyRules) -> int:
	return round_div(base_reward, maxi(100 + p_rules.base_bonus_percent, 0), 100)


## 결투 한 건의 정산. record는 끝난 결투의 기록이다. 돌려주는 값은 숫자와 글뿐이다.
static func settle(commission: Commission, record: DuelRecord, p_rules: EconomyRules) -> Dictionary:
	var score := clampi(commission.evaluate(record), 0, 100)
	var pay := payout(score, commission.base_reward, commission.tip_max, p_rules)
	# 부상은 유효타를 맞고 끝난 결투다. 자세만 깎인 것은 부상이 아니다.
	var injured := record.end_reason == DuelTypes.EndReason.PLAYER_DEFEATED
	return {
		"client_name": commission.client_name,
		# 그림은 경로 글로 넘긴다(사전은 숫자와 글뿐이다. 결정 347).
		"client_portrait": commission.client_portrait.resource_path if commission.client_portrait != null else "",
		"score": score,
		"base": int(pay["base"]),
		"base_max": boosted_base_max(commission.base_reward, p_rules),
		"tip": int(pay["tip"]),
		"tip_max": boosted_tip_max(commission.tip_max, p_rules),
		"total": int(pay["base"]) + int(pay["tip"]),
		# 전액 기준치와, 충족도가 그 이상이었는가(정산 화면이 읽는다).
		"full_pay_score": full_pay_score(p_rules),
		"full_pay": score >= full_pay_score(p_rules),
		"injured": injured,
		"medical_fee": p_rules.medical_fee if injured else 0,
		"lines": commission.explain(record),
		"elapsed": record.elapsed,
		"success_line": commission.success_line,
		"fail_line": commission.fail_line,
		"partial_line": commission.partial_line,
	}


## 이긴 결투인가: 내가 상대에게 넣은 유효타가 하나 이상 있고, 유효타를 맞고 지지 않았다.
## 기록의 ATTACK은 내 공격이다(상대의 공격은 STRIKE).
static func is_win(record: DuelRecord) -> bool:
	if record == null or record.end_reason == DuelTypes.EndReason.PLAYER_DEFEATED:
		return false
	return record.count_where(DuelRecord.ATTACK, "result", DuelTypes.AttackResult.HIT) > 0


# ---------------------------------------------------------------- 읽기

## 오늘 오는 의뢰의 수. 하루를 시작할 때 정해진다(기준 손님 수가 있는 날은 평판의 별에 따라 다르다).
func commission_count() -> int:
	return _guest_count


## 평판이 있는가: 규칙이 있고 켜져 있다.
func has_reputation() -> bool:
	return reputation_rules != null and reputation_rules.enabled


## 지금 평판의 별 수. 평판이 없으면 0.
func reputation_stars() -> int:
	return reputation_rules.stars(reputation) if has_reputation() else 0


## 오늘의 기본 보수 덧붙임(%). 오늘을 시작할 때의 평판의 별로 정하고 그날 안에는 바뀌지 않는다. 평판이 없으면 0.
func reputation_pay_percent() -> int:
	if not has_reputation():
		return 0
	return reputation_rules.pay_change(reputation_rules.stars(day_start_reputation))


## 내일의 하루. 일정이 주는 날이고, 없으면 처음 받은 DayData다.
func tomorrow_data() -> DayData:
	var next: DayData = null
	if schedule != null:
		next = schedule.day_for(day_number + 1)
	# 오늘 남긴 플래그는 내일 아침부터 거른다(결정 752).
	var day_data := next if next != null else _fallback_data
	return _line_for(day_data, day_number + 1)["data"]


## 이야기 손님 줄 짓기가 켜져 있는가: 일정에 이야기가 있고 하루의 상한이 0보다 크다(결정 1232).
func _tales_on() -> bool:
	return schedule != null and not schedule.tales.is_empty() and rules.tale_returns_per_day > 0


## 장(메인 이야기)이 돌고 있는가: 이야기가 켜져 있고 일정에 장이 있다(결정 1582). 꺼져 있으면 story. 표시를 하나도 적지 않는다.
func _story_on() -> bool:
	return _tales_on() and not schedule.chapters.is_empty()


## 오늘 줄의 머리에 선 장의 열쇠 이야기 id(없으면 빈 목록). 화면의 꼬리표가 읽는다.
func chapter_guest_ids() -> PackedStringArray:
	return _chapter_guests


## 장이 돌고 있는가(화면의 새 길은 모두 이것이 참일 때만 선다 — 계획 065a 결정 1600).
func story_on() -> bool:
	return _story_on()


## 아직 보지 않은 막간의 장(결정 2689). 장이 꺼져 있으면 null.
func interlude_chapter() -> StoryChapter:
	if not _story_on():
		return null
	return StoryLine.interlude_pending(flags, schedule.chapters)


func interlude_sign() -> String:
	var chapter := interlude_chapter()
	return "" if chapter == null else chapter.interlude_sign


## 막간 판이 칼집을 푸는 판인가(그 장이 unties_scabbard이고 끝이 kept).
func interlude_untied() -> bool:
	var chapter := interlude_chapter()
	# 앞 막에서 이미 푼 칼집은 다음 막의 막간 판에서도 풀린 그림이다(계획 129 결정 3170).
	return chapter != null and (scabbard_untied() or (chapter.unties_scabbard and str(StoryLine.state(flags, chapter.id)["end"]) == StoryLine.END_KEPT))


## 벽의 칼집 끈이 풀렸는가(결정 2692).
func scabbard_untied() -> bool:
	return _story_on() and StoryLine.scabbard_untied(flags, schedule.chapters)


## 첫머리의 글 판에 올릴 글. 장이 켜져 있고 마지막 장이 안 끝났고 판을 본 표시가 없고 그날의 첫 카운터일 때만 있다(아니면 빈 글).
## 1일차면 첫 장의 prologue_text, 아니면 이어 하던 가게의 prologue_resume_text다. 막간이 남았으면 막간 글(결정 2689).
func prologue_text() -> String:
	if _story_on() and phase == Phase.COUNTER and index == 0 and results.is_empty() and declined.is_empty():
		var interlude := interlude_chapter()
		if interlude != null:
			return StoryText.interlude_text(interlude, str(StoryLine.state(flags, interlude.id)["end"]), flags)
	if not _story_on() or StoryLine.finished(flags, schedule.chapters) or flags.has(StoryLine.PROLOGUE_FLAG):
		return ""
	if phase != Phase.COUNTER or index != 0 or not results.is_empty() or not declined.is_empty():
		return ""
	var first := schedule.chapters[0] as StoryChapter
	if first == null:
		return ""
	return first.prologue_text if day_number == 1 else first.prologue_resume_text


## 글 판을 봤다고 적는다. 장이 꺼져 있거나 이미 적혀 있으면 아무것도 하지 않고 false.
func mark_prologue_seen() -> bool:
	var interlude := interlude_chapter()
	if interlude != null:
		flags.append(StoryLine.interlude_flag(interlude.act))
		return true
	if not _story_on() or flags.has(StoryLine.PROLOGUE_FLAG):
		return false
	flags.append(StoryLine.PROLOGUE_FLAG)
	return true


## 카운터의 사연 글. 장의 열쇠 손님이면 굳힌 갈래(다시 청한 판이면 retry_paragraphs)의 문단을 둘째 문단으로 끼운다. 그 밖에는 의뢰의 dialogue 그대로.
func current_dialogue() -> String:
	var commission := current_commission()
	if commission == null:
		return ""
	var chapter := _key_chapter()
	if chapter == null:
		return commission.dialogue
	return StoryText.compose_dialogue(commission.dialogue, StoryLine.paragraph(chapter, flags))


## 끝까지 들은 사연 글을 적는다(빈 글은 안 적음). 키는 화면에 서는 글이다(U01 결정 6006).
func mark_dialogue_heard(text: String) -> void:
	if text != "":
		heard_dialogues[text] = true


func dialogue_heard(text: String) -> bool:
	return text != "" and heard_dialogues.has(text)


## 지금 손님이 장의 이야기이면 {index(장의 자리, 0부터), is_key(열쇠인가), retry_today(다시 청한 첫날인가)}. 아니면 빈 사전.
func current_chapter_info() -> Dictionary:
	if not _story_on():
		return {}
	var tale := _current_tale()
	if tale == null or tale.chapter == &"":
		return {}
	var chapter := StoryLine.find(schedule.chapters, tale.chapter)
	if chapter == null:
		return {}
	var st := StoryLine.state(flags, chapter.id)
	var is_key := tale.chapter_wait_days == 0
	return {"index": schedule.chapters.find(chapter), "is_key": is_key,
		"retry_today": is_key and str(st["state"]) == StoryLine.OPEN and int(st["losses"]) > 0 and int(st["first"]) == day_number}


## 지금 손님이 장의 열쇠 이야기이면 그 장. 아니면 null.
func _key_chapter() -> StoryChapter:
	var info := current_chapter_info()
	if info.is_empty() or not bool(info["is_key"]):
		return null
	return schedule.chapters[int(info["index"])] as StoryChapter


## 장의 상태를 견줘 오늘의 기록 둘을 적는다: 열림 → 끝남이면 끝난 장, 열린 채 진 횟수가 늘면 다시 청함의 새 첫날.
func _note_story_change(before: PackedStringArray) -> void:
	for entry in schedule.chapters:
		var chapter := entry as StoryChapter
		if chapter == null:
			continue
		var was := StoryLine.state(before, chapter.id)
		if str(was["state"]) != StoryLine.OPEN:
			continue
		var now := StoryLine.state(flags, chapter.id)
		if str(now["state"]) == StoryLine.DONE:
			_story_ended = {"chapter": String(chapter.id), "end": str(now["end"])}
		elif str(now["state"]) == StoryLine.OPEN and int(now["losses"]) > int(was["losses"]):
			_story_retry_day = int(now["first"])


func _decline_wait() -> int:
	return maxi(rules.tale_decline_wait_days, 1)


## 그 하루의 줄: 일정의 목록을 플래그로 거른 바탕에 못 만난 이야기를 끼운다. {"data", "returned"}. 꺼져 있으면 바탕 그대로다.
func _line_for(day_data: DayData, day_n: int) -> Dictionary:
	var base: DayData = day_data.for_flags(flags) if day_data != null else null
	if base == null or not _tales_on():
		return {"data": base, "returned": PackedStringArray()}
	return TaleLine.build(base, schedule.tales, flags, day_n, effective_rules().duels_per_day, rules.tale_returns_per_day)


## 지금 손님(목록의 의뢰 — 짝 쪽이어도)의 이야기. 이야기가 아니거나 꺼져 있거나 폐점이면 null.
func _current_tale() -> TaleData:
	if not _tales_on() or phase == Phase.CLOSING or data == null or index < 0 or index >= commission_count():
		return null
	return TaleLine.find(schedule.tales, data.commissions[index])


## 지금 손님의 꼬리표(TaleTag). 아직 안 한 이야기일 때만 있다. 마감 날 > 돌려보냈던 손님 > 오늘 끼운 손님.
func tale_tag() -> int:
	var tale := _current_tale()
	if tale == null or not TaleLine.is_unfinished(tale, flags, day_number):
		return TaleTag.NONE
	if tale.until_day > 0 and tale.until_day == day_number:
		return TaleTag.LAST_DAY
	if TaleLine.back_day(flags, tale.id) > 0:
		return TaleTag.PUT_OFF
	# 곁 이야기는 다시 온 이야기의 몫으로 끼워지지만 장의 첫날에는 다시 온 손님이 아니다(결정 1604).
	if _returned.has(String(tale.id)) and not (tale.chapter != &"" and TaleLine.first_day(tale, flags) == day_number):
		return TaleTag.RETURNED
	return TaleTag.NONE


## 지금 손님을 돌려보내면 다시 올 날. 아직 안 한 이야기가 아니면 0, 닫히는 차례(마감 날 포함)면 −1. 마감 날인지는 tale_tag()로 가른다.
func tale_decline_back_day() -> int:
	var tale := _current_tale()
	if tale == null or not TaleLine.is_unfinished(tale, flags, day_number):
		return 0
	return TaleLine.decline_back_day(tale, flags, day_number, _decline_wait())


## 지금 돌려보낸 뒤에도 더 찾아올 횟수. 이야기가 아니거나 안 한 이야기가 아니거나 마감 날이면 0, 마감 전의 마감 있는 이야기는 늘 1(마감 날의 한 번).
func tale_returns_left() -> int:
	var tale := _current_tale()
	if tale == null or not TaleLine.is_unfinished(tale, flags, day_number):
		return 0
	return TaleLine.returns_left(tale, flags, day_number)


## 내일 오는 손님 수. 지금의 평판과 지금 가진 업그레이드가 적용된 결투 수로 계산한다.
func tomorrow_guests() -> int:
	return _guests_for(tomorrow_data())


## 내일의 기준 손님 수. 0이면 평판과 상관없이 목록 전부가 오는 날이다.
func tomorrow_base_guests() -> int:
	var next := tomorrow_data()
	return next.base_guests if next != null else 0


## 그 하루에 지금의 평판으로 오는 손님 수.
func _guests_for(day_data: DayData) -> int:
	if day_data == null:
		return 0
	var delta := reputation_rules.guest_change(reputation_rules.stars(reputation)) if has_reputation() else 0
	return ReputationRules.guest_count(day_data.commissions.size(), day_data.base_guests, delta,
		effective_rules().duels_per_day)


## 지금 의뢰. 폐점이거나 의뢰가 없으면 null.
func current_commission() -> Commission:
	if phase == Phase.CLOSING or index < 0 or index >= commission_count():
		return null
	var listed := data.commissions[index]
	if _side == 1 and listed != null and listed.partner != null:
		return listed.partner
	return listed


## 말하지 않는 쪽. 짝이 없는 자리면 null.
func partner_commission() -> Commission:
	if phase == Phase.CLOSING or index < 0 or index >= commission_count():
		return null
	var listed := data.commissions[index]
	if listed == null or listed.partner == null:
		return null
	return listed if _side == 1 else listed.partner


## 짝의 말을 들을 수 있는가: 카운터이고 짝이 있고 값을 부르지 않았다(흥정하면 그 편으로 굳는다 — 결정 750).
func can_switch_side() -> bool:
	return phase == Phase.COUNTER and partner_commission() != null and haggle_state() == Haggle.NONE


## 말하는 쪽을 바꾼다. 상태의 다른 칸은 그대로다.
func switch_side() -> bool:
	if not can_switch_side():
		return false
	_side = 1 - _side
	return true


## 오늘 다친 판들이 가져간 결투 수(계획 R03 결정 1212).
func duels_lost() -> int:
	var lost := 0
	for result in results:
		lost += int(result.get("duel_cost", 0))
	return lost


## 부상을 뺀, 오늘 칠 수 있는 결투의 수.
func duel_limit() -> int:
	return effective_rules().duels_per_day - duels_lost()


## 오늘 아직 막을 수 있는 부상의 결투 감소 수. 그날의 결과에서 끌어내고 상태 변수는 두지 않는다(결정 1243).
func injury_wards_left() -> int:
	var used := 0
	for result in results:
		used += int(result.get("duel_warded", 0))
	return maxi(effective_rules().injury_duel_wards - used, 0)


## 오늘 남은 결투 수.
func duels_left() -> int:
	return maxi(duel_limit() - results.size(), 0)


## 문밖에 기다리는 손님의 수(지금 손님 뒤에 오는 손님).
func waiting_count() -> int:
	return maxi(commission_count() - index - 1, 0)


## 다음 손님을 만나게 되는가: 기다리는 손님이 있고 남은 결투 수가 있다.
func has_next_commission() -> bool:
	return waiting_count() > 0 and duels_left() > 0


## 가장 최근의 정산 결과. 없으면 빈 Dictionary.
func last_result() -> Dictionary:
	return results[results.size() - 1] if not results.is_empty() else {}


## 폐점 요약. 폐점 단계에서만 채워져 있다.
## income, rent, injuries, medical, expenses, profit, money_start(그날 아침의 소지금), money_before, money_after,
## duels(오늘의 결투 수), duels_lost(부상이 가져간 결투 수), declined(돌려보낸 손님의 이름들), missed(만나지 못한 손님 수),
## tales_waiting(다른 날 다시 올 이야기 손님 수 — 기다리는 것도 센다. 꺼져 있으면 0),
## apprentice({jobs: [{client_name, done, pay}], pay, wage} — 견습 칸이 0이면 열쇠가 없다. profit은 이미 견습을 더한 값)
func closing_summary() -> Dictionary:
	return _summary


## 그 업그레이드를 가졌는가.
func owns(upgrade: UpgradeData) -> bool:
	return upgrade != null and owned.has(upgrade.id)


## 가게에 설 수 있는가: 잠금 표시가 비었거나 flags에 있다. 가진 것은 열림과 상관없이 일한다(결정 1261).
## unlock_any는 하나라도 · requires_owned는 가진 뒤(결정 2681).
func is_unlocked(upgrade: UpgradeData) -> bool:
	if upgrade == null:
		return false
	if upgrade.unlock_flag != "" and not flags.has(upgrade.unlock_flag):
		return false
	if not upgrade.unlock_any.is_empty():
		var any_open := false
		for entry in upgrade.unlock_any:
			if flags.has(entry):
				any_open = true
		if not any_open:
			return false
	return upgrade.requires_owned == &"" or owned.has(upgrade.requires_owned)


## 열려서 살 수 있는 후보. 목록의 순서이고 열린 것만이다(가게 화면은 잠긴 줄까지 목록 전부를 세운다 — 계획 R03d 결정 1274).
func shop_upgrades() -> Array[UpgradeData]:
	var out: Array[UpgradeData] = []
	if catalog == null:
		return out
	for upgrade in catalog.upgrades:
		if upgrade != null and is_unlocked(upgrade):
			out.append(upgrade)
	return out


## 이 폐점에서 처음 열린 업그레이드의 id. 하루의 변수이고 저장하지 않는다.
func unlocked_today() -> Array[StringName]:
	return _unlocked_today


## 지금 살 수 있는가: 폐점이고, 목록에 있고, 열려 있고, 아직 없고, 소지금이 값 이상이다.
func can_buy(upgrade: UpgradeData) -> bool:
	if phase != Phase.CLOSING or upgrade == null or catalog == null:
		return false
	if not catalog.upgrades.has(upgrade) or owns(upgrade) or not is_unlocked(upgrade):
		return false
	return money >= upgrade.price


## 지금 살 수 있는 것이 하나라도 있는가.
func has_buyable(include_daily := true) -> bool:
	if catalog == null:
		return false
	for upgrade in catalog.upgrades:
		if not include_daily and upgrade.daily:
			continue
		if can_buy(upgrade):
			return true
	return false


## 가진 업그레이드. 목록의 순서다.
func owned_upgrades() -> Array[UpgradeData]:
	var out: Array[UpgradeData] = []
	if catalog == null:
		return out
	for upgrade in catalog.upgrades:
		if owns(upgrade):
			out.append(upgrade)
	return out


## 가진 업그레이드가 적용된 경제 규칙. 기본 규칙(rules)의 사본이고, 기본 규칙은 고치지 않는다.
func effective_rules() -> EconomyRules:
	return UpgradeData.applied(rules, UpgradeData.Target.ECONOMY, owned_upgrades()) as EconomyRules


## 정산에 쓰는 경제 규칙: 가진 업그레이드에 오늘의 평판(별)의 기본 보수 덧붙임을 더한 것. 사본이다.
## 정산과 카운터가 같은 것을 쓴다. 평판이 없거나 덧붙임이 0이면 effective_rules()와 같은 값이다.
## 팁은 별과 상관없다. 지금 손님이 흥정을 받아 줬으면 기본 보수에 흥정의 덧붙임을 더하고 전액 기준치를
## 흥정의 값으로 바꾼다. 거절당한 손님이면 팁의 덧붙임에서 감점을 뺀다(−100 아래로는 내려가지 않는다).
func settle_rules() -> EconomyRules:
	return _rules_with_haggle(haggle_state())


## 지금 손님이 흥정을 받아 줬다고 쳤을 때의 경제 규칙. 사본이고 읽기만 한다(상태를 바꾸지 않는다).
## 카운터가 흥정 전의 보수 줄("받아 주면 기본 보수 N")에 쓴다. 이미 받아 준 뒤면 settle_rules()와 같은 값이다.
func haggle_preview_rules() -> EconomyRules:
	return _rules_with_haggle(Haggle.AGREED)


## 지금 손님이 흥정을 거절했다고 쳤을 때의 경제 규칙. 사본이고 읽기만 한다(상태를 바꾸지 않는다).
## 카운터가 흥정 전의 "거절당하면 팁 최대 N"에 쓴다.
func haggle_refused_rules() -> EconomyRules:
	return _rules_with_haggle(Haggle.REFUSED)


## 흥정의 상태(Haggle)가 그렇다고 쳤을 때 지금 손님의 판에 쓰는 경제 규칙. 사본이고 상태를 바꾸지 않는다.
func _rules_with_haggle(p_haggle: int) -> EconomyRules:
	var economy := effective_rules()
	economy.base_bonus_percent += reputation_pay_percent()
	if p_haggle == Haggle.AGREED:
		economy.base_bonus_percent += economy.haggle_bonus_percent
		economy.full_pay_score = economy.haggle_full_pay_score
	elif p_haggle == Haggle.REFUSED and economy.haggle_refuse_tip_cut_percent > 0:
		economy.tip_bonus_percent = maxi(economy.tip_bonus_percent - economy.haggle_refuse_tip_cut_percent, -100)
	return economy


## 지금 손님과의 흥정의 결과(Haggle). 흥정한 손님의 순번이 지금 손님과 다르면 NONE이다.
func haggle_state() -> int:
	return _haggle if _haggle_index == index else Haggle.NONE


## 지금 값을 올려 부를 수 있는가: 카운터이고, 흥정이 켜져 있고(덧붙임이 0보다 큼),
## 흥정할 수 있는 손님이고(haggle_min_stars가 0보다 큼), 이 손님에게 아직 흥정하지 않았다.
func can_haggle() -> bool:
	var commission := current_commission()
	if phase != Phase.COUNTER or commission == null:
		return false
	if effective_rules().haggle_bonus_percent <= 0 or commission.haggle_min_stars <= 0:
		return false
	return haggle_state() == Haggle.NONE


## 지금 흥정하면 받아 줄 확률(%, 0~100). 흥정할 수 없는 손님이면 0, 평판이 없으면 100이다.
## 평판이 있으면 지금 평판의 별과 손님의 값의 차로 경제 규칙의 표에서 읽는다.
## 화면은 이 값을 보여 주지 않는다(사용자 결정 2026-11-20). 판정(haggle)과 테스트가 쓴다.
func haggle_chance() -> int:
	var commission := current_commission()
	if commission == null or commission.haggle_min_stars <= 0:
		return 0
	if not has_reputation():
		return 100
	return effective_rules().haggle_chance_for(reputation_stars() - commission.haggle_min_stars)


## 지금 손님의 흥정 주사위(0~99). 씨앗·날 번호·손님의 순번이 같으면 늘 같은 값이다
## (하루를 다시 해도 다시 뽑히지 않는다). 상태를 바꾸지 않는다.
func haggle_roll() -> int:
	var dice := RandomNumberGenerator.new()
	dice.seed = dice_seed * 1000003 + day_number * 1009 + index
	return dice.randi_range(0, 99)


## 기본 결투 규칙을 받아, 가진 업그레이드가 적용된 사본을 돌려준다.
func effective_duel_rules(base: DuelRules) -> DuelRules:
	var rules := UpgradeData.applied(base, UpgradeData.Target.DUEL, owned_upgrades()) as DuelRules
	# 이 판의 날을 사본에 싣는다: 빈틈의 확률이 날에 따라 깎인다(결정 406). 받은 base는 고치지 않는다.
	if rules != null:
		rules.stage_day = day_number
	return rules


# ---------------------------------------------------------------- 저장

static func _is_number(value: Variant) -> bool:
	return typeof(value) == TYPE_INT or typeof(value) == TYPE_FLOAT


## 읽을 수 있는 저장인가: 버전이 같고 날과 소지금이 숫자다.
static func is_readable_save(saved: Dictionary) -> bool:
	var version: Variant = saved.get("version")
	if not _is_number(version) or int(version) != SAVE_VERSION:
		return false
	return _is_number(saved.get("day")) and _is_number(saved.get("money"))


## 저장할 것: 다음에 열 날의 아침. 폐점이면 내일이고, 아직 아무도 맡거나 돌려보내지 않은 아침이면 오늘이다.
## 하루 중(그 뒤부터 폐점 전까지)에는 빈 Dictionary다(적을 아침이 없다). 상태를 바꾸지 않는다.
func saved_state() -> Dictionary:
	var day_to_open := 0
	if phase == Phase.CLOSING:
		day_to_open = day_number + 1
	elif phase == Phase.COUNTER and index == 0 and results.is_empty() and declined.is_empty():
		day_to_open = day_number
	if day_to_open <= 0:
		return {}
	var ids: Array[String] = []
	for owned_id in owned:
		ids.append(String(owned_id))
	return {"version": SAVE_VERSION, "day": day_to_open, "money": money, "owned": ids,
		"reputation": reputation, "dice_seed": dice_seed, "flags": Array(flags)}


## 저장된 아침으로 되돌리고 그날을 시작한다. 읽을 수 없는 저장이면 아무것도 바꾸지 않고 false다.
## 값은 믿지 않는다: 날은 1 이상, 가진 것은 목록에 있는 것만, 평판은 범위로 자른다.
func restore(saved: Dictionary) -> bool:
	if not is_readable_save(saved):
		return false
	day_number = maxi(int(saved["day"]), 1)
	money = int(saved["money"])
	owned = _known_ids(saved.get("owned"))
	var saved_reputation: Variant = saved.get("reputation")
	if has_reputation() and _is_number(saved_reputation):
		reputation = reputation_rules.clamp_value(int(saved_reputation))
	var saved_seed: Variant = saved.get("dice_seed")
	if _is_number(saved_seed):
		dice_seed = clampi(int(saved_seed), 0, DICE_SEED_MAX)
	# 플래그가 _begin_day()보다 먼저다: 이어 한 날의 목록이 거른 것이어야 한다(결정 753).
	flags = _clean_flags(saved.get("flags"))
	_begin_day()
	return true


## 저장된 플래그 가운데 글이고 비지 않고 64자 이하인 것. 겹치지 않게 FLAG_READ_LIMIT개까지. 배열이 아니면 빈 목록이다.
static func _clean_flags(value: Variant) -> PackedStringArray:
	var kept := PackedStringArray()
	if not (value is Array):
		return kept
	for item in value:
		if kept.size() >= FLAG_READ_LIMIT:
			break
		if typeof(item) == TYPE_STRING and item != "" and String(item).length() <= FLAG_TEXT_LIMIT and not kept.has(item):
			kept.append(item)
	return kept


## 저장된 id 가운데 목록에 있는 것. 목록의 순서이고 겹치지 않는다.
func _known_ids(value: Variant) -> Array[StringName]:
	var kept: Array[StringName] = []
	if catalog == null or not (value is Array):
		return kept
	var wanted: Array = value
	for upgrade in catalog.upgrades:
		if upgrade != null and wanted.has(String(upgrade.id)) and not kept.has(upgrade.id):
			kept.append(upgrade.id)
	return kept


# ---------------------------------------------------------------- 전환

## 카운터에서 의뢰를 맡는다 → 결투.
func accept() -> bool:
	if phase != Phase.COUNTER or current_commission() == null:
		return false
	last_declined = {}
	phase = Phase.DUEL
	return true


## 카운터에서 손님을 돌려보낸다 → 기다리는 손님이 있으면 다음 손님, 없으면 폐점.
## 돌려보낸 손님은 그날 다시 오지 않는다.
func decline() -> bool:
	var commission := current_commission()
	if phase != Phase.COUNTER or commission == null:
		return false
	var listed := data.commissions[index]
	# 둘 다 돌려보낸다: 한 자리는 한 칸이다(폐점의 missed 셈이 맞는다 — 결정 750).
	declined.append(commission.client_name if listed.partner == null else "%s · %s" % [listed.client_name, listed.partner.client_name])
	last_declined = {"client_name": commission.client_name, "line": commission.decline_line}
	var tale := _current_tale()
	if tale != null:
		flags = TaleLine.on_decline(flags, tale, day_number, _decline_wait())
		if _story_on():
			var story_before := flags.duplicate()
			flags = StoryLine.on_decline(flags, schedule.chapters, tale.id)
			_note_story_change(story_before)
	if waiting_count() > 0:
		index += 1
		_side = 0
	else:
		_enter_closing()
	return true


## 카운터에서 값을 올려 부른다. 손님이 받아 주거나 거절한다(확률에 따른 무작위). 한 손님에게 한 번뿐이고
## 되돌릴 수 없다. 올려 부를 수 없으면 아무것도 바꾸지 않고 false를 돌려준다. 그 뒤에도 맡거나 돌려보낼 수 있다.
## roll은 0~99의 주사위다. 음수면 지금 손님의 정해진 주사위(haggle_roll)를 쓴다. 확률(haggle_chance)보다 작으면
## 받아 준다. 테스트는 roll로 결과를 고정한다.
func haggle(roll := -1) -> bool:
	if not can_haggle():
		return false
	if roll < 0:
		roll = haggle_roll()
	_haggle = Haggle.AGREED if roll < haggle_chance() else Haggle.REFUSED
	_haggle_index = index
	return true


## 지금 손님이 내미는 덤 주문. 손님이 없거나 짝 자리거나 덧조건이 비면 null이다(R10b 5241).
func offered_extra() -> ExtraOrder:
	var commission := current_commission()
	if commission == null or commission.extra_order == null or commission.extra_order.modifier == null:
		return null
	if partner_commission() != null:
		return null
	return commission.extra_order


## 카운터에서 덤 주문을 맡을 수 있는가: 내밀었고 아직 안 맡았다.
func can_take_extra() -> bool:
	return phase == Phase.COUNTER and offered_extra() != null and not extra_taken()


## 덤 주문을 맡는다. 못 맡으면 아무것도 바꾸지 않고 false이고, 맡으면 되돌릴 수 없다(R10b 5239).
func take_extra() -> bool:
	if not can_take_extra():
		return false
	_extra_index = index
	_extra_side = _side
	return true


## 지금 손님의 덤 주문을 맡았는가. 순번 · 편이 다르면 맡지 않은 것이다.
func extra_taken() -> bool:
	return offered_extra() != null and _extra_index == index and _extra_side == _side


## 결투에 넘길 의뢰: 덤 주문을 맡았으면 덧조건이 얹힌 사본, 아니면 current_commission() 그 객체.
func duel_commission() -> Commission:
	if extra_taken():
		return current_commission().with_extra_order()
	return current_commission()


## 덤 주문이 올리는 팁 최대(덧붙임 포함). 안 내밀면 0 — 카운터 글 · 정산 열쇠 · 실제 정산이 한 셈이다.
func extra_tip_gain() -> int:
	if offered_extra() == null:
		return 0
	var economy := settle_rules()
	var commission := current_commission()
	return boosted_tip_max(commission.with_extra_order().tip_max, economy) - boosted_tip_max(commission.tip_max, economy)


## 결투가 끝났다. 기록을 정산해 결과 목록에 넣고 수입을 소지금에 더한다 → 정산.
func finish_duel(record: DuelRecord) -> bool:
	if phase != Phase.DUEL or record == null:
		return false
	var commission := duel_commission()
	# 오늘의 평판(별)이 기본 보수의 비율을 바꾼다. 그날을 시작할 때의 별로 정해져 있다.
	var economy := settle_rules()
	var result := settle(commission, record, economy)
	var won := is_win(record)
	result["won"] = won
	result["reputation_pay_percent"] = reputation_pay_percent()
	# 흥정을 받아 준 판이면 그 덧붙임(%)을 싣는다. 아니면 0이다.
	result["haggle_percent"] = economy.haggle_bonus_percent if haggle_state() == Haggle.AGREED else 0
	# 흥정을 거절당한 판이면 팁의 감점(%)을 싣는다. 아니면 0이다.
	result["haggle_tip_cut_percent"] = economy.haggle_refuse_tip_cut_percent if haggle_state() == Haggle.REFUSED else 0
	# 덤 주문을 맡은 판만 — 안 맡은 판의 결과 사전은 글자까지 그대로(R10b 5245).
	if extra_taken():
		var extra := offered_extra()
		result["extra_tip"] = extra_tip_gain()
		var extra_cut: int = extra.modifier.penalty(record)
		var missed: bool = extra_cut > 0
		# 시간 창 · 밀착 덤은 조건으로 끝난 판에서만 가린다 — 시간이 다 된 판은 해냄이 아니다(R10d 5280).
		var settled_by_condition: bool = extra.modifier is ForbidCondition or record.end_reason == DuelTypes.EndReason.CONDITION
		result["extra_state"] = "missed" if missed else ("done" if int(result["score"]) > 0 and settled_by_condition else "none")
		result["extra_line"] = extra.missed_line if missed else extra.done_line
		# 덤만으로 팁 구간에서 내려온 판은 의뢰인의 반쯤 줄(본 조건 실수를 말함)을 비워 공통 문구로 — 5242 ⑥ · 5352.
		var score_now: int = int(result["score"])
		if missed and score_now > 0 and score_now <= economy.tip_floor and score_now + extra_cut > economy.tip_floor:
			result["partial_line"] = ""
	if has_reputation():
		# 평판은 맡은 의뢰의 정산 때 한 번 움직인다. 이 판의 돈은 이 평판과 상관없다(기본 보수의 비율은 오늘을 시작할 때의 별이다).
		var items := reputation_rules.settle_items(commission.reputation_effect, int(result["score"]), economy.tip_floor,
			won, reputation_rules.scale_for_day(day_number))
		result["reputation_before"] = reputation
		reputation = reputation_rules.clamp_value(reputation + ReputationRules.items_total(items))
		result["reputation_after"] = reputation
		result["reputation_items"] = items
	# 해낸 일 수 · success_flags · 장의 해냄은 한 문턱(팁 문턱 — 진행 카드가 안 오르면 맹세도 안 굽는다, 결정 5167). 평판만 궂은일 0(5105).
	var success := int(result["score"]) > economy.tip_floor
	result["success"] = success
	for flag in commission.sets_flags:
		if flag != "" and not flags.has(flag):
			flags.append(flag)
	if success:
		for flag in commission.success_flags:
			if flag != "" and not flags.has(flag):
				flags.append(flag)
		if _story_on():
			flags = StoryLine.with_tally(flags, StoryLine.tally(flags) + 1)
	var settled_tale := _current_tale()
	if settled_tale != null:
		flags = TaleLine.on_settle(flags, settled_tale)
		_settled_tales.append(String(settled_tale.id))
		if _story_on():
			var story_before := flags.duplicate()
			flags = StoryLine.on_settle(flags, schedule.chapters, settled_tale.id, success, day_number)
			_note_story_change(story_before)
	# 이 판 뒤에 남는 결투에서만 뺀다(결정 1202). results.append 앞이라 지금의 duels_left()가 이 판을 아직 센다.
	var injury_cost := 0
	if result["injured"] and not commission.spares_injury_duel():
		injury_cost = mini(effective_rules().injury_duel_cost_for(day_number), maxi(duels_left() - 1, 0))
	# 막는 수는 실제로 손님을 못 만나게 할 부상에만 쓴다(결정 1237). 셈은 정산의 꼬리 조건과 같다.
	var bites := injury_cost > 0 and waiting_count() > duels_left() - 1 - injury_cost
	var warded := mini(injury_cost, injury_wards_left()) if bites else 0
	result["duel_bites"] = bites
	result["duel_warded"] = warded
	result["duel_cost"] = injury_cost - warded
	results.append(result)
	money += int(result["total"])
	phase = Phase.SETTLEMENT
	return true


## 정산을 본 뒤 다음으로: 다음 손님을 만나게 되면 그 손님, 아니면 폐점.
## 폐점에서는 아무것도 하지 않는다(지출이 두 번 빠지지 않는다).
func proceed() -> bool:
	if phase != Phase.SETTLEMENT:
		return false
	if has_next_commission():
		index += 1
		_side = 0
		phase = Phase.COUNTER
	else:
		_enter_closing()
	return true


## 폐점에서 업그레이드를 산다. 소지금에서 값을 빼고 가진 것에 더한다. 효과는 다음 날부터 난다.
func buy(upgrade: UpgradeData) -> bool:
	if not can_buy(upgrade):
		return false
	money -= upgrade.price
	owned.append(upgrade.id)
	return true


## 하루치 물건은 다음 폐점에 들어설 때 가진 것에서 빠진다(결정 2667). 목록에 없는 id는 건드리지 않는다.
func _expire_daily() -> void:
	if catalog == null:
		return
	var kept: Array[StringName] = []
	for id in owned:
		var drop := false
		for upgrade in catalog.upgrades:
			if upgrade.id == id and upgrade.daily:
				drop = true
		if not drop:
			kept.append(id)
	owned = kept


## 폐점 뒤 다음 날을 연다. 소지금과 가진 업그레이드는 이어진다.
func next_day() -> bool:
	if phase != Phase.CLOSING:
		return false
	day_number += 1
	_begin_day()
	return true


func _begin_day() -> void:
	if schedule != null:
		var scheduled := schedule.day_for(day_number)
		var day_data := scheduled if scheduled != null else _fallback_data
		var line := _line_for(day_data, day_number)
		data = line["data"]
		_returned = line["returned"]
		_chapter_guests = line.get("chapter", PackedStringArray())
	_settled_tales = []
	_story_ended = {}
	_story_retry_day = 0
	index = 0
	_side = 0
	results = []
	declined = []
	last_declined = {}
	_summary = {}
	_unlocked_today = []
	_haggle = Haggle.NONE
	_haggle_index = -1
	_extra_index = -1
	_extra_side = -1
	day_start_reputation = reputation
	_guest_count = _guests_for(data)
	_open_morning_any = []
	if catalog != null:
		for upgrade in catalog.upgrades:
			if upgrade != null and not upgrade.unlock_any.is_empty() and is_unlocked(upgrade):
				_open_morning_any.append(upgrade.id)
	# 손님이 없거나 맡을 수 있는 결투가 없으면 곧바로 폐점이다.
	if commission_count() == 0 or duels_left() <= 0:
		_enter_closing()
	else:
		phase = Phase.COUNTER


## 결투를 가져간 걸리는 부상이 오늘 있었으면 표시를 적고, 그 표시로 처음 열린 물건을 기억한다.
## 가게를 짓고 저장하기 전에 불러야 그 폐점부터 선다(결정 1260).
func _mark_injury_lost() -> void:
	var lost_a_duel := false
	for result in results:
		if int(result.get("duel_cost", 0)) > 0 and bool(result.get("duel_bites", false)):
			lost_a_duel = true
	if not lost_a_duel or flags.has(INJURY_LOST_FLAG):
		return
	var open_before := shop_upgrades()
	flags.append(INJURY_LOST_FLAG)
	for upgrade in shop_upgrades():
		if not open_before.has(upgrade):
			_unlocked_today.append(upgrade.id)


## 견습이 맡을 수 있는 손님인가(계획 090 2677). 평판 · 표시를 움직이지 않는 일이라 짝 · 이야기 · 궂은일은 뺀다.
static func apprentice_takes(commission: Commission, tales: Array) -> bool:
	if commission == null or commission.partner != null or commission.base_reward <= 0:
		return false
	if TaleLine.find(tales, commission) != null:
		return false
	var on_success: int = int(commission.reputation_effect.get("success", 0))
	return on_success >= 0


## 견습의 주사위(0~99). 씨앗 · 날 · 줄의 자리가 같으면 같은 값이고 흥정 주사위의 씨앗과 겹치지 않는다(2678).
func apprentice_roll(slot: int) -> int:
	var dice := RandomNumberGenerator.new()
	dice.seed = dice_seed * 1000003 + day_number * 1009 + 600 + slot
	return dice.randi_range(0, 99)


## 견습의 하루: 줄 끝에서 돌아간 손님을 apprentice_jobs까지 맡는다. 칸이 0이면 빈 사전.
## 평판 · 표시 · 결과 목록을 움직이지 않는다(줄이 갈리지 않게 — 2678).
func _apprentice_day() -> Dictionary:
	var rules_now := effective_rules()
	if rules_now.apprentice_jobs <= 0:
		return {}
	var tales: Array = schedule.tales if _tales_on() else []
	var jobs: Array = []
	var pay := 0
	var skill := clampi(rules_now.apprentice_skill, 0, 100)
	var share := clampi(rules_now.apprentice_pay_percent, 0, 100)
	if data != null:
		for slot in range(results.size() + declined.size(), mini(commission_count(), data.commissions.size())):
			if jobs.size() >= rules_now.apprentice_jobs:
				break
			var commission: Commission = data.commissions[slot]
			if not apprentice_takes(commission, tales):
				continue
			var done := apprentice_roll(slot) < skill
			var earned := round_div(commission.base_reward, share, 100) if done else 0
			pay += earned
			jobs.append({"client_name": commission.client_name, "done": done, "pay": earned})
	return {"jobs": jobs, "pay": pay, "wage": maxi(rules_now.apprentice_wage, 0) * jobs.size()}


## 이 폐점에서 새로 열린 unlock_any 물건을 기억한다(아침에 닫혀 있었고 부상 표시로 센 것이 아닌 것).
func _note_opened_any() -> void:
	if catalog == null:
		return
	for upgrade in catalog.upgrades:
		if upgrade == null or upgrade.unlock_any.is_empty() or not is_unlocked(upgrade):
			continue
		if not _open_morning_any.has(upgrade.id) and not _unlocked_today.has(upgrade.id):
			_unlocked_today.append(upgrade.id)


## 폐점에 들어선다. 지출을 한 번 빼고 요약을 만든다. 견습의 몫과 품삯은 이때 한 번(2678).
func _enter_closing() -> void:
	_mark_injury_lost()
	if _tales_on():
		flags = TaleLine.on_close(flags, schedule.tales, _settled_tales, day_number)
	var story_opened := ""
	if _story_on():
		var before := flags
		flags = StoryLine.on_close(flags, schedule.chapters, day_number, reputation, schedule.tales)
		story_opened = _opened_chapter(before, flags)
	_note_opened_any()
	var income := 0
	var injuries := 0
	var medical := 0
	for result in results:
		income += int(result["total"])
		if result["injured"]:
			injuries += 1
			medical += int(result["medical_fee"])
	var rent := effective_rules().rent
	var expenses := rent + medical
	var before := money
	money -= expenses
	var apprentice := _apprentice_day()
	var apprentice_net := int(apprentice["pay"]) - int(apprentice["wage"]) if not apprentice.is_empty() else 0
	money += apprentice_net
	_summary = {
		"income": income,
		"rent": rent,
		"injuries": injuries,
		"medical": medical,
		"expenses": expenses,
		"profit": income - expenses + apprentice_net,
		"money_start": before - income,
		"money_before": before,
		"money_after": money,
		"duels": results.size(),
		"duels_lost": duels_lost(),
		"declined": declined.duplicate(),
		"missed": maxi(commission_count() - results.size() - declined.size(), 0),
		"tales_waiting": TaleLine.waiting(schedule.tales, flags, day_number) if _tales_on() else 0,
	}
	if has_reputation():
		_summary["reputation_start"] = day_start_reputation
		_summary["reputation"] = reputation
	# 장이 꺼져 있으면 칸 자체가 없다(요약은 지금과 같은 열쇠 집합이다). 읽는 쪽은 get으로 읽는다.
	if _story_on():
		_summary["story_opened"] = story_opened
		_summary["story_ended"] = _story_ended.duplicate()
		_summary["story_retry_day"] = _story_retry_day
	if not apprentice.is_empty():
		_summary["apprentice"] = apprentice
	_expire_daily()
	phase = Phase.CLOSING


## 이 폐점에 새로 열린 장의 id. 없으면 빈 글.
func _opened_chapter(before: PackedStringArray, after: PackedStringArray) -> String:
	for entry in schedule.chapters:
		var chapter := entry as StoryChapter
		if chapter == null:
			continue
		if str(StoryLine.state(before, chapter.id)["state"]) == StoryLine.NONE and str(StoryLine.state(after, chapter.id)["state"]) != StoryLine.NONE:
			return String(chapter.id)
	return ""
