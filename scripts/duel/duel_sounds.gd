class_name DuelSounds
extends Node
## 결투 사건을 소리 열쇠로 옮겨 Sound에 건다(계획 A03 C2, 결정 6040 · 6048~6051, 표는 계획의 부록 A).
## 판정에는 관여하지 않는다: 코어의 사건과 상태를 읽기만 하고 새 신호도 더하지 않는다(6040).

const SoundScript := preload("res://scripts/sound.gd")
const DT := preload("res://scripts/duel/duel_types.gd")

## 다루는 사건 종류(소리 없음으로 다루는 것도 포함). DuelRecord가 새 종류를 더하면 T6046 ②가 알린다.
const HANDLED: Array[StringName] = [
	DuelRecord.TELL_START, DuelRecord.STRIKE, DuelRecord.FEINT, DuelRecord.PATTERN_STEP,
	DuelRecord.ATTACK_START, DuelRecord.ATTACK, DuelRecord.DISTANCE, DuelRecord.SHOVE,
	DuelRecord.STAGGER_START, DuelRecord.STAGGER_END, DuelRecord.GUARD_START, DuelRecord.GUARD_END,
	DuelRecord.STEP_START, DuelRecord.END,
]

const SLOT_MY := &"my_swing"
const SLOT_OPP := &"opp_swing"
const FADE_END_SEC := 2.0
## 6203: 맞붙을 때 앞 곡 → 결투 곡. 첫 예비 동작(멀리를 벗어난 뒤 idle_time_min 이상) 전에 앞 곡이 빠진다 — T6172
const ENGAGE_FADE_SEC := 0.8

## 소리를 내는 Sound. 비어 있으면 자동 로드를, 그것도 없으면 자식으로 하나 만든다(테스트가 미리 넣을 수 있다).
var sound: Node = null
var core: DuelCore = null

## 예약: {key, at(코어 시각), slot, kind(&"opp" · &"my"), attack, start}.
var _scheduled: Array[Dictionary] = []
var _engage_cue: StringName = SoundKeys.DUEL_MUSIC_DEFAULT
var _engaged := false


## 이 판의 코어에 붙는다. 뇌 · 무기 · 상대 데이터를 읽기만 한다.
func bind(p_core: DuelCore) -> void:
	core = p_core
	_scheduled.clear()


## 새 판의 시작(다시 하기 포함): 장면의 곡 · 환경음과 시작 소리.
func begin(place: StringName, music: StringName = SoundKeys.DUEL_MUSIC_DEFAULT) -> void:
	_engage_cue = music
	_engaged = false
	_snd().enter_scene(&"duel", place)
	_snd().play(&"duel_begin")


## 칼을 쳐낸 판의 끝(6051): 멈칫을 세우기 전, 엔진 걸음이든 advance든 같은 장에 낸다.
func disarm() -> void:
	_snd().play(&"duel_disarm")


## 관중 앞에서의 박수(결정 5164). 임시로 평판이 오르는 류트 한 음 — 사운드 갈래가 박수의 열쇠를 지으면 이 상수만 바꾼다(바이블 9.6절 5의 예외).
const CLAP_KEY := &"settle_rep_up"


func clap() -> void:
	_snd().play(CLAP_KEY)


## 남은 예약을 지우고 휘두름 칸을 멈춘다(새 판).
func clear() -> void:
	_scheduled.clear()
	_snd().stop_slot(SLOT_MY)
	_snd().stop_slot(SLOT_OPP)


## 사건의 열쇠(없으면 &""). moment는 HitFeel.moment_of의 답, forbidden은 대련에서 맞힌 공격이다. 부록 A의 첫 맞는 줄.
static func key_of(ev: Dictionary, moment: StringName = &"", forbidden: bool = false) -> StringName:
	match ev["type"]:
		DuelRecord.TELL_START:
			return _tell_key(ev.get("attack") as AttackData)
		DuelRecord.FEINT:
			return &"duel_bitten" if ev.get("bitten", false) else &"duel_feint"
		DuelRecord.STRIKE:
			return _strike_key(ev, moment)
		DuelRecord.ATTACK_START:
			return &"duel_lunge" if ev.get("lunge", false) else &"duel_press"
		DuelRecord.ATTACK:
			return _attack_key(ev, forbidden)
		DuelRecord.SHOVE:
			return &"duel_pushed_back"
		DuelRecord.DISTANCE:
			return &"duel_withdraw" if ev.get("by", "") == "withdraw" else &""
		DuelRecord.STAGGER_START:
			return &"duel_stagger"
		DuelRecord.STAGGER_END:
			return &"duel_recover"
		DuelRecord.GUARD_START:
			return &"duel_guard_up" if ev.get("fresh", false) else &""
		DuelRecord.STEP_START:
			return &"duel_step"
		DuelRecord.END:
			return &"duel_time_up" if ev.get("reason") == DT.EndReason.TIME_UP else &""
	return &""


## 6202: 맞붙는 사건 — 멀리를 벗어난 거리 변화, 또는 예비 동작의 시작(덧문).
static func engages(ev: Dictionary) -> bool:
	if ev["type"] == DuelRecord.TELL_START:
		return true
	return ev["type"] == DuelRecord.DISTANCE and int(ev.get("distance", DT.Distance.FAR)) != DT.Distance.FAR


## 예비 동작의 표지는 하나만 켜진다는 전제(T6046 ④) — 처음 맞는 줄을 쓴다.
static func _tell_key(root: AttackData) -> StringName:
	if root == null:
		return &"duel_tell"
	if root.shove:
		return &"duel_tell_shove"
	if root.meet_after > 0.0:
		return &"duel_tell_charge"
	if root.dive:
		return &"duel_tell_dive"
	if root.needs_raised_guard:
		return &"duel_tell_heavy"
	return &"duel_tell"


static func _strike_key(ev: Dictionary, moment: StringName) -> StringName:
	if ev.get("shove", false):
		return &""
	var result: int = ev.get("result", -1)
	var next_strike := float(ev.get("next_strike", -1.0))
	var blocked := result == DT.StrikeResult.BLOCKED
	var parried := result == DT.StrikeResult.PARRIED
	if (blocked or parried) and (ev.get("closed", false) or ev.get("braced", false) or ev.get("bitten", false)):
		return &"duel_block_closed"
	# 결정 6060: 빈틈 0의 막힘은 닫힌 소리
	if (blocked or parried) and next_strike < 0.0 and float(ev.get("recovery", 0.0)) <= 0.0:
		return &"duel_block_closed"
	if parried:
		return &"duel_parry_chain" if next_strike >= 0.0 else &"duel_parry"
	if blocked:
		return &"duel_block_closed" if next_strike >= 0.0 else &"duel_block"
	if moment == HitFeel.DIVE_WHIFF:
		return &"duel_dodge_open"
	match result:
		DT.StrikeResult.GRAZE:
			return &"duel_graze_taken"
		DT.StrikeResult.HIT:
			return &"duel_hit_taken"
	return &""


static func _attack_key(ev: Dictionary, forbidden: bool) -> StringName:
	var result: int = ev.get("result", -1)
	if forbidden and result == DT.AttackResult.HIT:
		return &"duel_hit_forbidden"
	if ev.get("spiked", false):
		return &"duel_spike"
	if ev.get("meet", &"") == &"hit":
		return &"duel_meet"
	match result:
		DT.AttackResult.HIT:
			return &"duel_hit_dealt"
		DT.AttackResult.GRAZE:
			return &"duel_graze_dealt"
		DT.AttackResult.WHIFF:
			return &"duel_whiff"
		DT.AttackResult.BLOCKED:
			return &"duel_whiff" if ev.get("dodged", false) else &"duel_my_blocked"
	return &""


func on_event(ev: Dictionary, moment: StringName = &"", forbidden: bool = false) -> void:
	var type: StringName = ev["type"]
	match type:
		DuelRecord.TELL_START, DuelRecord.PATTERN_STEP:
			_schedule_opp(ev)
		DuelRecord.ATTACK_START:
			_schedule_swing(ev)
		DuelRecord.STRIKE:
			_snd().stop_slot(SLOT_OPP)
		DuelRecord.ATTACK:
			_cut_my_swing()
			# 끊긴 예비 동작의 휘두름 소리가 이미 울리고 있으면 함께 끊는다(옛 체계의 결정 1015).
			if ev.get("meet", &"") == &"hit":
				_snd().stop_slot(SLOT_OPP)
		DuelRecord.SHOVE:
			_cut_my_swing()
	if not _engaged and engages(ev):
		_engaged = true
		_snd().set_music(_engage_cue, ENGAGE_FADE_SEC)
	var key := key_of(ev, moment, forbidden)
	if key != &"":
		_snd().play(key)
	if type == DuelRecord.END:
		_scheduled.clear()
		_engaged = true
		_snd().set_music(SoundKeys.DUEL_FRAME_MUSIC, FADE_END_SEC)


## 코어 시각이 예약을 넘으면 낸다. 멈칫 · 멈춤 동안은 코어 시각이 흐르지 않아 기다린다.
func advance_to(core_time: float) -> void:
	var i := 0
	while i < _scheduled.size():
		var item := _scheduled[i]
		if float(item["at"]) > core_time:
			i += 1
			continue
		_scheduled.remove_at(i)
		if item["kind"] == &"opp" and not _still_in_tell(item):
			continue
		_snd().play(item["key"], item["slot"])


## 6049: 화면의 마지막 휘두름이 시작되는 장(opponent_view의 _tr_swing과 같은 식). 휩쓸기의 둘째 걸음부터는 걸음이 곧 휘두름이다.
func _schedule_opp(ev: Dictionary) -> void:
	var attack := ev.get("attack") as AttackData
	if attack == null or attack.feint or core == null:
		return
	var root := ev.get("root") as AttackData
	var t := float(ev["t"])
	var at := t
	if not (ev["type"] == DuelRecord.PATTERN_STEP and root != null and root.sweep):
		var duration := float(ev["duration"])
		at = t + OpponentMotion.hold_end(duration, core.weapon.parry_window, core.opponent_data) * duration
	_scheduled.append({"key": &"duel_opp_swing", "at": at, "slot": SLOT_OPP, "kind": &"opp",
			"attack": attack, "start": core.brain.state_start})


## 6050: 뻗음이 시작되는 장(PlayerSwordView와 같은 식). 런지는 누름 · 휘두름 대신 duel_lunge 하나다.
func _schedule_swing(ev: Dictionary) -> void:
	if ev.get("lunge", false):
		return
	var judge := float(ev["judge_time"])
	var window := judge - float(ev["t"])
	var at := judge - minf(PlayerSwordView.STRIKE_TIME, 0.45 * window)
	var key := &"duel_swing_thrust" if ev["direction"] == DT.Direction.CENTER else &"duel_swing_cut"
	_scheduled.append({"key": key, "at": at, "slot": SLOT_MY, "kind": &"my"})


func _cut_my_swing() -> void:
	var i := _scheduled.size() - 1
	while i >= 0:
		if _scheduled[i]["kind"] == &"my":
			_scheduled.remove_at(i)
		i -= 1
	_snd().stop_slot(SLOT_MY)


## 낼 때 뇌가 여전히 같은 예비 동작에 있을 때만 낸다: 맞받아 끊김 · 무너짐 · 끝이 모두 이 한 줄로 걸러진다(6049).
func _still_in_tell(item: Dictionary) -> bool:
	if core == null:
		return false
	var brain := core.brain
	return brain.state == DT.OpponentState.TELL and brain.current_attack == item["attack"] \
			and is_equal_approx(brain.state_start, float(item["start"]))


func pending_count() -> int:
	return _scheduled.size()


func _snd() -> Node:
	if sound == null:
		sound = get_node_or_null(^"/root/Sound")
		if sound == null:
			sound = SoundScript.new()
			add_child(sound)
	return sound
