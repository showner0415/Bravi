class_name DuelCore
extends RefCounted
## 결투 규칙 코어. Node에 의존하지 않는다.
##
## 시간 처리:
## - 자체 시계(time, 초)를 가진다. 모든 상태의 종료 시각은 "시작 시각 + 길이"로 미리 정해 두고,
##   tick(delta)은 시계를 올리면서 그 사이에 지난 전이를 예정 시각 순으로 처리한다.
## - 판정은 tick 시각이 아니라 예정 시각끼리 비교한다. 같은 시각이면 상대 쪽을 먼저 처리한다.
## - 이벤트는 tick 안에서 모아 두었다가 전이 처리가 끝난 뒤 순서대로 내보낸다.
## - 입력은 받은 즉시 현재 시계의 시각으로 적용한다.

signal event(ev: Dictionary)

const Dir := DuelTypes.Direction
const Hgt := DuelTypes.Height
const Dist := DuelTypes.Distance
const Part := DuelTypes.Part
const OpS := DuelTypes.OpponentState
const PlS := DuelTypes.PlayerState
const SR := DuelTypes.StrikeResult
const AR := DuelTypes.AttackResult
const Sit := DuelTypes.Situation
const End := DuelTypes.EndReason
const Fc := DuelTypes.Forecast
const BASIC_PARTS := (1 << Part.TORSO) | (1 << Part.SWORD_ARM) | (1 << Part.LEGS)
const LONG_RECOVERY := 1.2
const Stage := OpponentData.OpeningStage
const QUICK_PARTS := (1 << Part.TORSO) | (1 << Part.LEGS)

## 맞받음의 창(계획 058b, 결정 1013): 없음 / 이르다(막힘, 대가 없음) / 창 안(닿는다).
const MEET_NONE := 0
const MEET_EARLY := 1
const MEET_LIVE := 2

## 조준 → 부위 표. 행은 높이(상/중/하), 열은 [찌르기, 상대 칼 든 쪽 베기, 반대쪽 베기].
## 모자 없는 상대의 표다. 칼 든 쪽 세로줄의 상단이 칼 든 손, 중단이 칼 든 팔이다.
## 모자를 쓴 판에서는 상단의 베기 두 칸이 모자다(aim_part가 바꾼다).
## 상대의 aim_table이 비면 이 표다(계획 058).
const AIM_TABLE := [
	[Part.HEAD, Part.SWORD_HAND, Part.HEAD],
	[Part.TORSO, Part.SWORD_ARM, Part.TORSO],
	[Part.LEGS, Part.LEGS, Part.LEGS],
]

# tick 안에서 같은 시각에 겹친 전이의 처리 순서.
enum _Ev { NONE, OPPONENT, APPROACH, PLAYER, GUARD_COOLDOWN, BIND_FULL, TIME_LIMIT }
# 엉킴 게이지가 지금 어떻게 움직이는가: 그대로 / 차는 중 / 풀리는 중.
enum _Bind { HOLD, FILL, DRAIN }

var rules: DuelRules
var weapon: WeaponData
var opponent_data: OpponentData
var brain: OpponentBrain
var record: DuelRecord
## 의뢰의 조건 목록. 비어 있으면 자유 결투다(어느 쪽이든 유효타 또는 시간 초과로 끝난다).
var conditions: Array[CommissionCondition] = []
## 이 판의 상대가 모자를 쓰는가. 모자는 상대의 고정 부위가 아니라 의뢰가 씌운다.
var opponent_has_hat := false
var uses_pose_openings := false

var time := 0.0
var distance: int = Dist.FAR
var ended := false
var end_reason: int = End.NONE

# --- 플레이어 ---
var player_state: int = PlS.READY
var player_state_start := 0.0
var player_state_end := INF
var player_posture := 0
var aim_direction: int = Dir.CENTER
var aim_height: int = Hgt.MID
## 막기 버튼이 눌려 있는가(입력 그대로).
var guard_held := false
## 공격 회수나 재사용 대기 뒤의 자동 막기는 실제 누름 시각을 갱신하지 않는다.
var guard_pressed_at := -INF
var _stagger_part := -1
## 지금의 GUARD가 "새로 누름"으로 들어온 것인가(패리 가능).
var guard_fresh := false
var guard_enter_time := -INF
var guard_cooldown_end := -INF
# 진행 중인 공격(좌클릭 순간에 고정).
var attack_direction: int = Dir.CENTER
var attack_height: int = Hgt.MID
var attack_part: int = Part.TORSO
## 진행 중인 공격이 섣부른 공격인가(빈틈이 아닌 상대에게 누름).
var attack_rash := false
## 진행 중인 공격을 누른 순간의 간격.
var attack_pressed_distance: int = Dist.FAR
## 진행 중인 공격이 런지(선공)인가. 누른 순간에 정해지고 바뀌지 않는다.
var attack_lunge := false
## 진행 중인 공격이 맞받음인가(MEET_*). 누른 순간에 정해지고 바뀌지 않는다(결정 1012).
var attack_meet: int = MEET_NONE
var step_target: int = Dist.FAR
## 지금의 이동이 엉킴으로 밀려나는 것인가(스스로 움직이는 이동이면 거짓).
var shoved := false
## 밀려나는 이동의 까닭: "bind"(엉킴) / "shove"(밀치기, 계획 R05a). 걸음 끝의 DISTANCE by가 된다.
var shove_by := "bind"

# --- 엉킴 (무기의 close_bind_time이 0 이하면 전부 쓰이지 않는다) ---
# 게이지(0~1)는 값과 그 값을 잰 시각으로 가진다. 매 tick 더하지 않는다(delta에 따라 달라지지 않게).
## 안 열린 막기 뒤 섣부른 공격으로 치지 않는 끝 시각(결정 402). 안 열린 타격이 없으면 -INF라 is_rash_now가 전과 같다.
var _closed_until := -INF
## 마지막으로 상대가 물러난(치고 빠지기) 판정의 시각. 없으면 -INF(결정 700).
var withdrew_at := -INF
## 송곳 가림이 선 회수의 시작 시각과 가린 세로줄(결정 828). 칸이 없는 길이면 -INF와 빈 목록 그대로다.
var covered_at := -INF
var covered_dirs: Array[int] = []
var _bind_value := 0.0
var _bind_since := 0.0
var _bind_mode: int = _Bind.HOLD
# 게이지가 다 찼는가. 간격이 밀착이 아니게 되면 풀리기 시작한다.
var _bind_full := false
# 게이지가 다 차는 예정 시각. 차는 중이 아니면 INF.
var _bind_full_at := INF

# "간격이 멀리이고 상대가 IDLE"이 시작된 시각 + 접근 지연. 조건이 깨지면 INF.
var _approach_at := INF
## 다리 스침으로 얻은 추가 시간. 멀리에서 다음 자동 접근을 예약할 때 쓴다.
var approach_delay_bonus := 0.0
var _queue: Array[Dictionary] = []
var _in_tick := false
var _flushing := false

# --- 선입력 칸(회수 · 걸음 중의 누름 하나 — 결정 5320). 기록에는 안 실리고 봇 · 시험만 읽는다.
const BUF_NONE := 0
const BUF_ATTACK := 1
const BUF_STEP := 2
var _buffer_kind: int = BUF_NONE
var _buffer_dir := 0
var _buffer_at := 0.0
## READY가 되어 쏠 차례인가(그 시각의 전이를 다 다룬 뒤에 쏜다 — 결정 5323).
var _buffer_armed := false
var input_buffer_counts: Dictionary = {
	"kept": 0, "used": 0, "replaced": 0, "expired": 0,
	"tell": 0, "guard": 0, "ended": 0, "refused": 0,
}


func setup(p_rules: DuelRules, p_weapon: WeaponData, p_opponent: OpponentData,
		rng: RandomNumberGenerator, p_conditions: Array[CommissionCondition] = [],
		p_has_hat := false) -> void:
	rules = p_rules
	weapon = p_weapon
	opponent_data = p_opponent
	conditions = p_conditions
	opponent_has_hat = p_has_hat
	uses_pose_openings = opponent_data.uses_pose_openings()
	guard_pressed_at = -INF
	_stagger_part = -1
	record = DuelRecord.new()
	brain = OpponentBrain.new(opponent_data, rng)
	brain.opening_chance = rules.opening_chance_for(opponent_data.opening_chance, rules.stage_day)
	brain.parry_opening_bonus = rules.parry_opening_bonus
	player_posture = rules.player_posture_max
	for k in input_buffer_counts:
		input_buffer_counts[k] = 0
	_buffer_kind = BUF_NONE
	_buffer_armed = false
	withdrew_at = -INF
	covered_at = -INF
	covered_dirs = []
	_approach_at = INF
	approach_delay_bonus = 0.0
	distance = Dist.FAR
	brain.start_idle(0.0)
	_refresh_approach(0.0)
	_refresh_bind()


## 조준(방향, 높이)과 상대의 칼 든 쪽으로 노리는 부위를 정한다.
## has_hat이 참이면 상단의 베기 두 칸이 모자에 걸린다(그 판에서는 칼 든 손을 노릴 수 없다).
static func aim_part(direction: int, height: int, sword_side: int, has_hat := false, table := PackedInt32Array()) -> int:
	var column := 0
	if direction != Dir.CENTER:
		column = 1 if direction == sword_side else 2
	if has_hat and height == Hgt.HIGH and column != 0:
		return Part.HAT
	if table.size() == 9:
		return table[height * 3 + column]
	return AIM_TABLE[height][column]


## 지금 좌클릭이 노리는 부위. 런지가 나가는 때에는 가운데 세로줄이다(방향은 쓰지 않고 높이만 쓴다).
func current_aim_part() -> int:
	var direction: int = Dir.CENTER if is_lunge_now() else aim_direction
	return aim_part(direction, aim_height, opponent_data.sword_side, opponent_has_hat, opponent_data.aim_table)


## 이 무기에 엉킴이 있는가.
func has_bind() -> bool:
	return weapon.close_bind_time > 0.0


## 지금의 엉킴 게이지(0~1). 엉킴이 없는 무기면 늘 0이다.
func bind_gauge() -> float:
	return _bind_at(time)


## 엉킴으로 밀려나는 중인가.
func is_shoved() -> bool:
	return player_state == PlS.STEPPING and shoved


## 지금 공격을 누르면 섣부른 공격인가: 간격이 멀리가 아니고 빈틈 인정 구간 밖이다.
## 런지가 나가는 때에는 "상대가 예비 동작 중인가"다(멀리에서 누르지만 닿는 공격이라 값을 치른다).
## 판정과 표시가 이 함수를 함께 쓴다.
func is_rash_now() -> bool:
	if meet_thrust_now() != MEET_NONE:
		return false
	if is_lunge_now():
		return brain.state == OpS.TELL
	return distance != Dist.FAR and not brain.in_opening(time, rules.opening_grace) and time >= _closed_until


## 맞받을 수 있는 첫 타격의 (방향, 높이). 없으면 (-1, -1). 칸이 없는 공격은 첫 줄들에서 나간다(결정 1013).
func meet_cell() -> Vector2i:
	var root := _meet_root()
	if root == null:
		return Vector2i(-1, -1)
	var height := brain.current_height()
	return Vector2i(root.direction, height if height >= 0 else Hgt.MID)


## 맞받음의 칸을 가진 지금의 길(뿌리). 상대가 첫 타격의 예비 동작 중이고 멀리가 아닐 때만 있다.
func _meet_root() -> AttackData:
	if brain.state != OpS.TELL or brain.step_index != 0 or distance == Dist.FAR:
		return null
	var root: AttackData = brain.pattern_root if brain.pattern_root != null else brain.current_attack
	if root == null or root.meet_after <= 0.0:
		return null
	return root


## 지금 그 칸을 누르면 무엇인가. 표지·귀띔·판정이 이 함수 하나를 함께 쓴다. 창의 끝은 "판정 < 타격"이다(같은 시각이면 타격이 먼저).
func meet_window() -> int:
	var root := _meet_root()
	if root == null:
		return MEET_NONE
	var cell := meet_cell()
	if time + attack_windup(cell.x, cell.y) >= brain.state_end:
		return MEET_NONE
	return MEET_EARLY if time < brain.state_start + root.meet_after else MEET_LIVE


## 지금의 조준이 맞받을 칸이면 meet_window(), 아니면 MEET_NONE.
func meet_thrust_now() -> int:
	var cell := meet_cell()
	if cell.x != aim_direction or cell.y != aim_height:
		return MEET_NONE
	return meet_window()


## 이 판에 선공이 있는가: 무기에 런지가 있고 상대가 방심하는 상대다.
func has_lunge() -> bool:
	return weapon.lunge_windup > 0.0 and opponent_data.complacent_time > 0.0


## 지금의 방심 게이지(0~1). 선공이 없는 판이면 늘 0이다.
func complacency() -> float:
	return brain.complacency(time) if has_lunge() else 0.0


## 지금 좌클릭하면 런지인가: 선공이 있고, 간격이 멀리이고, 상대가 방심했다.
func is_lunge_now() -> bool:
	return has_lunge() and distance == Dist.FAR and brain.complacency(time) >= 1.0


## t 시각에 상대의 머리에 닿는가. 판정·런지의 글이 모두 이것을 읽는다(계획 R02 D2).
## op_state는 t에 상대가 있을 상태(-1이면 지금의 상태)다.
## 무너졌을 때는 마무리 후보를 따른다. 머리를 지키는 상대는 크게 열린 회수에서만 머리를 노릴 수 있다.
## 부위별 반격의 값이 있고 head_big_only이면 큰 공격 뒤의 회수가 시작되고 head_exposed_time 안일 때만이다.
func head_open_at(t: float, op_state := -1) -> bool:
	var state := brain.state if op_state < 0 else op_state
	if state == OpS.STAGGER:
		return not uses_pose_openings or (_stagger_parts() & (1 << Part.HEAD)) != 0
	if not opponent_data.guards_head:
		return true
	if state != OpS.RECOVERY:
		return false
	var fx := opponent_data.part_effects
	if fx == null or not fx.head_big_only:
		return brain.wide_open
	if not brain.big_open:
		return false
	return fx.head_exposed_time <= 0.0 or t < brain.state_start + fx.head_exposed_time


## 지금 런지로 머리를 노리면 상대가 피하는가. 조준 글자가 읽는다(판정은 _verdict의 같은 답이다).
func lunge_head_dodged_now() -> bool:
	return not head_open_at(time)


## 지금의 회수에 송곳 가림이 서 있는가(결정 828). 칸이 없으면 늘 거짓이다.
func spike_live() -> bool:
	return brain.state == OpS.RECOVERY and covered_at == brain.state_start


func covers_now(direction: int) -> bool:
	return spike_live() and covered_dirs.has(direction)


## 지금 런지(가운데 줄)가 송곳에 걸리는가. 조준 글자가 읽는다.
func lunge_spiked_now() -> bool:
	return covers_now(Dir.CENTER)


## 내 공격의 예비 시간. press_attack과 판정이 함께 쓴다. 부위별 반격의 값이 있으면 노리는 부위의 초를 더한다(밀착 배율 뒤).
func attack_windup(direction: int, height: int) -> float:
	var windup := weapon.windup_for(direction, height, distance)
	var fx := opponent_data.part_effects
	if fx == null:
		return windup
	var extra := fx.windup_extra(aim_part(direction, height, opponent_data.sword_side, opponent_has_hat, opponent_data.aim_table))
	return windup if extra == 0.0 else maxf(windup + extra, PartEffectData.MIN_WINDUP)


## 한 부위를 여러 칸에서 겨눌 수 있다. 송곳이 없는 열의 조준표만 합쳐서 남긴다.
func _aimable_parts(covered: Array[int]) -> int:
	var table := opponent_data.aim_table
	if table.is_empty() and covered.is_empty():
		return BASIC_PARTS | (1 << Part.HEAD) | (1 << (Part.HAT if opponent_has_hat else Part.SWORD_HAND))
	var mask := 0
	for direction in 3:
		if covered.has(direction):
			continue
		for height in 3:
			mask |= 1 << aim_part(direction, height, opponent_data.sword_side, opponent_has_hat, table)
	return mask


## 머리 이외의 모든 부위가 한 번에 열리지 않게 한다. 전용 표는 가림 전 종류를 센다.
func _non_head_limit() -> int:
	if opponent_data.aim_table.is_empty():
		return 3
	var parts := _aimable_parts([]) & ~(1 << Part.HEAD)
	var count := 0
	while parts:
		parts &= parts - 1
		count += 1
	return maxi(1, count - 1)


## 의뢰 마무리를 먼저 확보하고 일반 결투에서는 몸통을 보장한다.
func _stagger_parts() -> int:
	var available := _aimable_parts([])
	var target: int = Part.HAT if opponent_has_hat else Part.TORSO
	for condition in conditions:
		if condition is TargetPartCondition:
			target = condition.target_part
			break
		if condition is SequenceCondition and not condition.steps.is_empty():
			target = condition.steps.back().part
			break
	var mask := 0
	var limit := _non_head_limit()
	for part: int in [target, Part.TORSO, _stagger_part, Part.LEGS, Part.SWORD_ARM]:
		if part < 0 or not (available & (1 << part)) or mask & (1 << part):
			continue
		if mask:
			if limit == 1 and part != Part.HEAD and not (mask & (1 << Part.HEAD)):
				continue
			return mask | (1 << part)
		mask = 1 << part
	return mask


## 예고는 일반 막기 직후의 기본 부위를, 회수와 무너짐은 지금 닿는 부위를 보여 준다.
func counter_parts() -> int:
	if brain.state == OpS.STAGGER and uses_pose_openings:
		return _stagger_parts()
	var basic := brain.pose_openings()
	if basic == 0:
		return 0
	var covered: Array[int] = []
	if brain.state == OpS.TELL:
		covered = brain.pattern_root.cover_columns
	elif spike_live():
		covered = covered_dirs
	var available := _aimable_parts(covered)
	basic &= available
	if not (basic & QUICK_PARTS):
		basic |= available & QUICK_PARTS
	var long_gap := brain.pattern_root.recovery_time >= LONG_RECOVERY
	var stage := opponent_data.opening_stage()
	var first := 1 << Part.TORSO if brain.strike_heights[0] == Hgt.LOW else 1 << Part.LEGS
	if not (first & basic):
		first = basic & QUICK_PARTS
	if stage == Stage.FINAL:
		var candidates := basic if long_gap else basic & QUICK_PARTS
		if candidates != first:
			first = _opposite_part(candidates, first, covered)

	var head := available & (1 << Part.HEAD)
	var preview_big := brain.state == OpS.TELL and brain.pattern_root.is_big
	var open_head := brain.state == OpS.RECOVERY and head_open_at(time)
	var reserve_head := head != 0 and (preview_big or open_head)
	var limit := _non_head_limit()
	var mask := first
	if brain.parried_open:
		var top := available & (1 << (Part.HAT if opponent_has_hat else Part.SWORD_HAND))
		var extra := stage <= Stage.MIDDLE or (stage == Stage.LATE and long_gap)
		var slots := mini(limit, 3 if extra and not reserve_head else 2)
		for bit: int in [top, basic & ~first, 1 << Part.SWORD_ARM, 1 << Part.TORSO, 1 << Part.LEGS]:
			if slots <= 1:
				break
			if bit & available and not (mask & bit):
				mask |= bit
				slots -= 1
	elif limit >= 2 and not reserve_head and (stage == Stage.EARLY or (stage == Stage.MIDDLE and long_gap)):
		mask = basic
	if open_head:
		mask |= head
	return mask


## 같은 부위가 여러 칸에 걸치면 반대 칸까지의 최소 거리와 막은 칸까지의 최소 거리를 따로 잰다.
func _opposite_part(candidates: int, preferred: int, covered: Array[int]) -> int:
	var guard := brain.last_guard_cell()
	var target := Vector2i(2, 2) - guard
	var best := preferred
	var best_score := -100
	for part in [Part.TORSO, Part.SWORD_ARM, Part.LEGS]:
		if not (candidates & (1 << part)):
			continue
		var to_target := 9
		var from_guard := 9
		for direction in 3:
			if covered.has(direction):
				continue
			for height in 3:
				if aim_part(direction, height, opponent_data.sword_side, opponent_has_hat, opponent_data.aim_table) != part:
					continue
				var cell := Vector2i(direction, height)
				to_target = mini(to_target, cell.distance_squared_to(target))
				from_guard = mini(from_guard, cell.distance_squared_to(guard))
		# 제곱거리의 최댓값은 8이다. 가운데 중단만 반대 칸이 자기 자신이라 이동을 우선한다.
		var score := from_guard if target == guard else from_guard - 9 * to_target
		if score > best_score or (score == best_score and (1 << part) == preferred):
			best_score = score
			best = 1 << part
	return best


## 내 공격이 닿는가의 답 하나. _judge_attack이 부른다.
## op_state·op_end는 judge_time에 상대가 있는 상태와 그 끝 시각, judge_distance는 판정 때의 간격이다.
## direction은 내 공격의 세로줄이다(-1이면 송곳 가림을 보지 않는다. 결정 829).
func _verdict(part: int, lunge: bool, judge_distance: int, op_state: int, op_end: float, judge_time: float,
		direction := -1) -> int:
	if judge_distance == Dist.FAR:
		return Fc.OUT_OF_RANGE
	if direction >= 0 and op_state == OpS.RECOVERY and judge_time < op_end and spike_live() and covered_dirs.has(direction):
		return Fc.SPIKE_COVERED
	var head_hidden := part == Part.HEAD and not head_open_at(judge_time, op_state)
	if (op_state == OpS.RECOVERY or op_state == OpS.STAGGER) and judge_time < op_end:
		if head_hidden and op_state != OpS.STAGGER:
			return Fc.HEAD_GUARDED
		var mask := counter_parts()
		if mask != 0 and (mask & (1 << part)) == 0:
			return Fc.PART_GUARDED
		return Fc.REACH
	# 런지(선공): 방심해 대기 중인 상대는 막지 못한다. 머리는 여전히 지킨다.
	if lunge and op_state == OpS.IDLE:
		return Fc.HEAD_GUARDED if head_hidden else Fc.REACH
	return Fc.NO_OPENING


func holding_before_tell() -> bool:
	return uses_pose_openings and brain.state == OpS.TELL and guard_held and guard_pressed_at < brain.pattern_start


## 올려 막기는 종전처럼 첫 타에 판정한다. 보통 연타의 버팀은 끝에서만 판정한다.
func would_brace_now() -> bool:
	if brain.state != OpS.TELL or brain.current_attack == null:
		return false
	if player_state != PlS.GUARD:
		return false
	if brain.step_index == 0 and brain.current_attack.needs_raised_guard and guard_enter_time < brain.state_start:
		return true
	return holding_before_tell() and brain.step_index == brain.pattern_count() - 1


# ---------------------------------------------------------------- 입력

func set_aim(direction: int, height: int) -> void:
	if ended:
		return
	aim_direction = direction
	aim_height = height


func press_attack() -> void:
	if ended:
		return
	if player_state != PlS.READY and player_state != PlS.GUARD:
		_buffer_offer(BUF_ATTACK, 0)
		return
	if player_state == PlS.GUARD:
		_leave_guard(time)
	# 런지인지는 누른 순간에 정해지고 그 뒤로 바뀌지 않는다. 런지는 가운데 찌르기이고 높이만 조준을 따른다.
	attack_lunge = is_lunge_now()
	attack_direction = Dir.CENTER if attack_lunge else aim_direction
	attack_height = aim_height
	attack_part = current_aim_part()
	# 섣부른 공격인지도 누른 순간에 정해지고 그 뒤로 바뀌지 않는다.
	attack_meet = meet_thrust_now()
	attack_rash = is_rash_now()
	attack_pressed_distance = distance
	var windup := attack_windup(attack_direction, attack_height)
	if attack_lunge:
		windup = weapon.lunge_windup
	player_state = PlS.WINDUP
	player_state_start = time
	player_state_end = time + windup
	var start_ev := {
		"direction": attack_direction, "height": attack_height, "part": attack_part,
		"judge_time": player_state_end, "rash": attack_rash, "lunge": attack_lunge,
	}
	if attack_meet != MEET_NONE:
		start_ev["meet"] = &"live" if attack_meet == MEET_LIVE else &"early"
	_emit(DuelRecord.ATTACK_START, start_ev)


func set_guard(held: bool) -> void:
	if ended or held == guard_held:
		return
	guard_held = held
	if held:
		guard_pressed_at = time
		_buffer_clear("guard")
		# 쿨다운 안의 누름은 받지 않는다. 쿨다운이 끝났을 때 아직 누르고 있으면
		# tick이 GUARD로 넣되 "새로 누름"으로 치지 않는다.
		if player_state == PlS.READY and time >= guard_cooldown_end:
			_enter_guard(time, true)
	elif player_state == PlS.GUARD:
		_leave_guard(time)
		player_state = PlS.READY
		player_state_start = time
		player_state_end = INF


## 간격 이동. direction은 +1(전진) 또는 -1(후퇴).
func step(direction: int) -> void:
	if ended:
		return
	if player_state != PlS.READY:
		if player_state == PlS.GUARD:
			input_buffer_counts["refused"] += 1
		else:
			_buffer_offer(BUF_STEP, signi(direction))
		return
	var target := distance + signi(direction)
	if target < Dist.FAR or target > Dist.CLOSE:
		return
	step_target = target
	shoved = false
	player_state = PlS.STEPPING
	player_state_start = time
	player_state_end = time + weapon.step_time
	_emit(DuelRecord.STEP_START, {"target": step_target, "end_time": player_state_end})


# ---------------------------------------------------------------- 시간

func tick(delta: float) -> void:
	if ended:
		return
	_in_tick = true
	var target := time + delta
	while not ended:
		var next := _next_event(target)
		var kind: int = next[0]
		if kind == _Ev.NONE:
			break
		time = next[1]
		match kind:
			_Ev.OPPONENT:
				_on_opponent_state_end()
			_Ev.APPROACH:
				_set_distance(Dist.ENGAGE, "opponent")
			_Ev.PLAYER:
				_on_player_state_end()
			_Ev.GUARD_COOLDOWN:
				_enter_guard(time, false)
			_Ev.BIND_FULL:
				_on_bind_full()
			_Ev.TIME_LIMIT:
				_end(End.TIME_UP, "시간 초과")
		# 간격이나 상대의 무너짐이 바뀌었으면 엉킴 게이지의 움직임을 새로 정한다.
		_refresh_bind()
		# 조건은 전이마다 묻는다. 종료 시각이 tick 경계가 아니라 그 전이의 시각이 되게 한다.
		_check_conditions()
		_buffer_try_fire(target)
	if not ended:
		time = target
	record.elapsed = time
	_in_tick = false
	_flush()


## target 시각까지 예정된 전이 중 가장 이른 것. 같은 시각이면 enum 순서가 앞선 것.
func _next_event(target: float) -> Array:
	var best_kind: int = _Ev.NONE
	var best_time := INF
	var candidates := [
		[_Ev.OPPONENT, brain.state_end],
		[_Ev.APPROACH, _approach_at],
		[_Ev.PLAYER, player_state_end],
		[_Ev.GUARD_COOLDOWN, _pending_guard_time()],
		[_Ev.BIND_FULL, _bind_full_at],
		[_Ev.TIME_LIMIT, rules.time_limit],
	]
	for c in candidates:
		var t: float = c[1]
		if t <= target and t < best_time:
			best_kind = c[0]
			best_time = t
	return [best_kind, best_time]


## 막기 버튼을 누른 채 쿨다운이 끝나기를 기다리는 중이면 그 시각.
func _pending_guard_time() -> float:
	if guard_held and player_state == PlS.READY:
		return maxf(guard_cooldown_end, time)
	return INF


# ---------------------------------------------------------------- 상대

func _on_opponent_state_end() -> void:
	match brain.state:
		OpS.IDLE:
			if distance == Dist.FAR:
				brain.hold_idle()
			else:
				brain.start_tell(time, distance == Dist.CLOSE)
				var tell := {
					"attack": brain.current_attack, "strike_time": brain.state_end,
					"duration": brain.tell_duration, "is_habit": brain.current_is_habit,
					# heights는 사본이다: 기록이 이벤트를 그대로 들고 있어 뇌의 배열을 실으면 뒤에 값이 바뀐다(결정 392).
					"height": brain.current_height(), "heights": brain.strike_heights.duplicate(),
				}
				# 새 트리거의 반응에만 붙인다(공통 버릇의 줄은 그대로. 결정 1488).
				if brain.current_habit_key != &"":
					tell["habit"] = brain.current_habit_key
				# 효과 칸은 일어났을 때만 더한다(옛 규칙의 이벤트 줄이 그대로이게. 계획 R02 D7).
				if brain.pattern_slowed:
					tell["slowed"] = true
					tell["slow_left"] = brain.slow_tells_left
				# 예비 동작이 보이기 전에 한 누름은 그 답이 아니다(결정 5322).
				_buffer_clear("tell")
				_emit(DuelRecord.TELL_START, tell)
		OpS.TELL:
			_resolve_strike()
		OpS.RECOVERY:
			brain.start_idle(time)
		OpS.STAGGER:
			brain.end_stagger(time)
			_emit(DuelRecord.STAGGER_END, {"posture": brain.posture})
	_refresh_approach(time)


## 타격 순간(TELL이 끝나는 시각)의 판정. ATTACK 상태는 길이 0이다.
## 순서: ① 멀리면 헛침 ② GUARD이고 방향이 맞으면 막힘/패리 ③ 그 밖에는 닿음.
func _resolve_strike() -> void:
	var atk := brain.current_attack
	if atk.feint:
		_pass_feint()
		return
	var dive: bool = (brain.pattern_root if brain.pattern_root != null else atk).dive
	var withdraw: bool = (brain.pattern_root if brain.pattern_root != null else atk).withdraw
	var cover: Array[int] = (brain.pattern_root if brain.pattern_root != null else atk).cover_columns
	# 걸음이 넘어가기 전에 이 타격의 높이를 잡아 둔다. -1이면 높이가 없어 방향만 본다(결정 386).
	var height := brain.current_height()
	var height_ok := height < 0 or aim_height == height
	var guard_miss := &""
	var result: int
	var situation := -1
	var braced := false
	var posture_loss := 0
	if distance == Dist.FAR:
		result = SR.WHIFF
	elif player_state == PlS.GUARD and aim_direction == atk.direction and height_ok and _holds_sweep():
		var in_window := guard_enter_time >= time - weapon.parry_window
		# 휩쓸기에는 패리가 없다: 새로 누른 막기도 막힘이다(결정 372).
		result = SR.PARRIED if (guard_fresh and in_window and not brain.is_sweep()) else SR.BLOCKED
		# 버팀도 방어에는 성공하지만 반격 틈을 만들지 않는다.
		braced = result == SR.BLOCKED and would_brace_now()
	else:
		match player_state:
			PlS.GUARD:
				situation = Sit.WRONG_GUARD
				# 방향은 맞았는데 맞은 까닭(결정 392).
				if aim_direction == atk.direction:
					guard_miss = &"height" if not height_ok else &"regrip"
			PlS.WINDUP, PlS.RECOVER:
				situation = Sit.IN_ATTACK
			_:
				situation = Sit.UNGUARDED
		if player_posture > 0:
			# 밀착에서 맞으면 더 많이 깎인다(상대 데이터의 값). 0 아래로는 내려가지 않는다.
			var loss := maxi(opponent_data.engage_hit_posture_loss, 1)
			if distance == Dist.CLOSE:
				loss = maxi(opponent_data.close_hit_posture_loss, 1)
			posture_loss = mini(loss, player_posture)
			player_posture -= posture_loss
			result = SR.GRAZE
		else:
			result = SR.HIT
	# 밀치기: 밀착에서 막히거나 패리되면 빈틈 없이 밀어낸다. 교전이면 보통 타격이다(결정 1486).
	var shove: bool = (brain.pattern_root if brain.pattern_root != null else atk).shove \
			and distance == Dist.CLOSE and (result == SR.BLOCKED or result == SR.PARRIED)
	var recovery := brain.resolve_strike(time, result, braced, shove)
	# 걸음이 남아 상대가 TELL에 머물면 패턴이 이어진다(결정 371·376).
	var chained := brain.state == OpS.TELL
	if brain.last_closed or brain.last_bitten:
		_closed_until = time + rules.closed_counter_grace
	var strike := {
		"attack": atk, "result": result, "situation": situation,
		"recovery": recovery, "recovery_end": time + recovery,
		"player_posture": player_posture, "braced": braced, "posture_loss": posture_loss,
		"next_strike": brain.state_end if chained else -1.0,
		"height": height, "guard_miss": guard_miss,
		"closed": brain.last_closed, "closed_streak": brain.closed_streak, "miss_limit": opponent_data.opening_miss_limit,
	}
	if brain.last_hand_opened:
		strike["hand_opened"] = true
	if brain.last_leg_bonus != &"":
		strike["leg_bonus"] = brain.last_leg_bonus
		strike["leg_time"] = brain.last_leg_time
	if brain.last_bitten:
		strike["bitten"] = true
	if shove:
		strike["shove"] = true
	if not chained and not cover.is_empty() and brain.state == OpS.RECOVERY:
		covered_at = time
		covered_dirs = cover.duplicate()
		strike["cover"] = covered_dirs.duplicate()
	_emit(DuelRecord.STRIKE, strike)
	if shove:
		_shove_player("shove")
	if chained:
		_emit(DuelRecord.PATTERN_STEP, {
			"attack": brain.current_attack, "root": brain.pattern_root, "index": brain.step_index,
			"count": brain.pattern_count(), "strike_time": brain.state_end, "duration": brain.tell_duration,
			"height": brain.current_height(),
		})
	# 내 걸음이 간격을 정하고, 유효타로 판이 끝나면 좁히지 않는다(결정 450).
	if dive and result != SR.HIT and player_state != PlS.STEPPING and distance != Dist.CLOSE:
		_set_distance(distance + 1, "dive")
	# 쳤으면 빠진다: 길이 끝난 판정 뒤. 내 걸음이 간격을 정한다(결정 450 · 700).
	if withdraw and not chained and result != SR.HIT and player_state != PlS.STEPPING and distance != Dist.FAR:
		withdrew_at = time
		_set_distance(distance - 1, "withdraw")
	if result == SR.HIT:
		_end(End.PLAYER_DEFEATED, "유효타를 맞음")


## 헛손질의 시각(결정 669): 판정 없이 다음 걸음으로 넘어간다. 그 칸을 막고 있으면(방향·높이) 속은 것이다. 난수를 부르지 않는다.
func _pass_feint() -> void:
	var atk := brain.current_attack
	var height := brain.current_height()
	var index := brain.step_index
	var bitten: bool = distance != Dist.FAR and player_state == PlS.GUARD and aim_direction == atk.direction \
			and (height < 0 or aim_height == height)
	brain.pass_feint(time, bitten)
	var chained := brain.state == OpS.TELL
	_emit(DuelRecord.FEINT, {
		"attack": atk, "root": brain.pattern_root, "index": index, "bitten": bitten, "height": height,
		"next_strike": brain.state_end if chained else -1.0,
	})
	if chained:
		_emit(DuelRecord.PATTERN_STEP, {
			"attack": brain.current_attack, "root": brain.pattern_root, "index": brain.step_index,
			"count": brain.pattern_count(), "strike_time": brain.state_end, "duration": brain.tell_duration,
			"height": brain.current_height(),
		})


## 스침이 부위에 건 지속 효과를 걸고 이름을 돌려준다(계획 R02 D4·D5). 유효타에는 걸지 않는다(호출이 스침에서만이다).
func _graze_effect(part: int) -> StringName:
	var fx := opponent_data.part_effects
	if fx == null:
		return &""
	if part == Part.SWORD_ARM and fx.arm_slow_tells > 0:
		brain.slow_tells_left = fx.arm_slow_tells
		return &"arm_slow"
	if part == Part.SWORD_HAND and fx.hand_min_recovery > 0.0:
		brain.hand_recovery = fx.hand_min_recovery
		return &"hand_opening"
	if part == Part.LEGS:
		approach_delay_bonus = maxf(fx.legs_approach_delay, 0.0)
		if fx.legs_parry_charges > 0:
			brain.parry_charges = fx.legs_parry_charges
			return &"legs_parry"
		if approach_delay_bonus > 0.0:
			return &"legs_delay"
	return &""


## 휩쓸기의 둘째 점부터는 첫 점 이전부터 쥐고 있던 막기만 받아낸다(떼었다 다시 누르면 뚫린다. 결정 372).
## 휩쓸기가 아니거나 첫 점이면 늘 참이다.
func _holds_sweep() -> bool:
	if not brain.is_sweep() or brain.step_index == 0:
		return true
	return guard_enter_time <= brain.first_strike_time


func _refresh_approach(now: float) -> void:
	if distance == Dist.FAR and brain.state == OpS.IDLE:
		if _approach_at == INF:
			_approach_at = now + opponent_data.approach_delay + approach_delay_bonus
			approach_delay_bonus = 0.0
	else:
		_approach_at = INF


func _set_distance(new_distance: int, by: String) -> void:
	var old := distance
	if new_distance == old:
		return
	distance = new_distance
	_emit(DuelRecord.DISTANCE, {"distance": distance, "by": by})
	# 멀리를 벗어나면(누가 움직였든) 대기 시간을 새로 잰다.
	if old == Dist.FAR and brain.state == OpS.IDLE:
		brain.start_idle(time)
	_refresh_approach(time)


# ---------------------------------------------------------------- 플레이어

func _on_player_state_end() -> void:
	match player_state:
		PlS.WINDUP:
			# 런지는 예비가 끝나는 시각에 교전에 닿으며 판정한다. 예비 중에 상대가 먼저 다가왔으면 간격은 그대로다.
			if attack_lunge and distance == Dist.FAR:
				_set_distance(Dist.ENGAGE, "player")
			_judge_attack()
			if ended:
				return
			player_state = PlS.RECOVER
			player_state_start = time
			player_state_end = time + (weapon.lunge_recover if attack_lunge else weapon.recover_time)
		PlS.RECOVER:
			_to_ready()
		PlS.STEPPING:
			# 간격 값은 이동이 끝나는 시각에 바뀐다(엉킴으로 밀려나는 이동도 같다).
			var by := shove_by if shoved else "player"
			shoved = false
			_set_distance(step_target, by)
			_to_ready()


## 플레이어 공격의 판정(예비가 끝나는 시각).
## 멀리면 헛침, 상대가 RECOVERY/STAGGER이고 그 종료 시각보다 앞이면 닿음, 아니면 막힘.
func _judge_attack() -> void:
	var result: int = AR.BLOCKED
	var staggered := false
	# 이 공격으로 깎인 상대 자세 칸 수(스침이 아니면 0).
	var cells := 0
	# 머리를 노렸는데 상대가 피했는가.
	var dodged := false
	# 스침이 건 지속 효과(계획 R02). 없으면 &""이고 이벤트에 칸을 더하지 않는다.
	var effect := &""
	var spiked := false
	var verdict: int = _verdict(attack_part, attack_lunge, distance, brain.state, brain.state_end, time, attack_direction)
	# 창 안에서 누른 찌름은 예비 중인 상대에게 닿는다(결정 1013). 그 뒤는 스침의 갈래 그대로다.
	var met := attack_meet == MEET_LIVE and verdict == Fc.NO_OPENING and brain.state == OpS.TELL
	if met:
		verdict = Fc.REACH
	match verdict:
		Fc.OUT_OF_RANGE:
			result = AR.WHIFF
		Fc.PART_GUARDED:
			if brain.state != OpS.STAGGER:
				brain.start_idle(time)
		Fc.SPIKE_COVERED:
			# 송곳에 걸린다: 막힘이고 대가는 없으며 그 빈틈이 그 자리에서 끝난다(결정 828).
			spiked = true
			brain.start_idle(time)
		Fc.HEAD_GUARDED:
			# 상대는 얼굴을 지킨다. 머리가 열리지 않은 때 머리를 노리면 피한다.
			# 상대의 자세·상태·타이머는 그대로다(회수는 끝나지 않는다). 그 빈틈을 날릴 뿐이다.
			dodged = true
		Fc.REACH:
			if brain.state == OpS.STAGGER:
				result = AR.HIT
			else:
				# 자세가 남은 상대에게 닿음 = 스침. 한 빈틈에는 한 번만 닿는다(회수가 여기서 끝난다).
				# 깎이는 칸 수는 부위마다 다르다(상대 데이터). 방심한 상대에게 닿은 런지도 같은 처리다.
				result = AR.GRAZE
				var before := brain.posture
				staggered = brain.on_grazed(time, opponent_data.graze_cells(attack_part), attack_part)
				if staggered:
					_stagger_part = attack_part
				cells = before - brain.posture
				effect = _graze_effect(attack_part)
	if attack_lunge:
		# 판정된 런지는 결과와 상관없이 상대의 경계를 세운다. 닿았으면 찔린 횟수가 오른다.
		brain.on_lunged(time, result == AR.GRAZE or result == AR.HIT)
	# 섣부른 공격이 막히면 상대가 자세를 되찾는다. 상대의 상태·타이머·연속 막힘은 건드리지 않는다.
	# 피한 공격은 빈틈에 누른 것이라 대가가 없다.
	var posture_gain := 0
	if attack_rash and result == AR.BLOCKED and not dodged and not spiked and verdict != Fc.PART_GUARDED:
		posture_gain = brain.regain_posture()
	var attack_ev := {
		"result": result, "direction": attack_direction, "height": attack_height,
		"part": attack_part, "distance": distance, "pressed_distance": attack_pressed_distance,
		"opponent_posture": brain.posture, "opponent_state": brain.state,
		"rash": attack_rash, "posture_gain": posture_gain,
		"cells": cells, "dodged": dodged, "lunge": attack_lunge,
	}
	if effect != &"":
		attack_ev["effect"] = effect
		if effect == &"arm_slow":
			attack_ev["slow_left"] = brain.slow_tells_left
		if attack_part == Part.LEGS and approach_delay_bonus > 0.0:
			attack_ev["approach_delay"] = approach_delay_bonus
	if spiked:
		attack_ev["spiked"] = true
	if verdict == Fc.PART_GUARDED:
		attack_ev["part_guarded"] = true
	if met:
		attack_ev["meet"] = &"hit"
	elif attack_meet == MEET_EARLY and result == AR.BLOCKED:
		attack_ev["meet"] = &"early"
	_emit(DuelRecord.ATTACK, attack_ev)
	if staggered:
		_emit(DuelRecord.STAGGER_START, {"end_time": brain.state_end})
	_refresh_approach(time)
	if result == AR.HIT and conditions.is_empty():
		# 조건이 없는 자유 결투는 상대가 유효타를 맞으면 끝난다. 의뢰가 있으면 조건이 정한다.
		_end(End.OPPONENT_HIT, "상대에게 유효타")


func _to_ready() -> void:
	player_state = PlS.READY
	player_state_start = time
	player_state_end = INF
	if guard_held and time >= guard_cooldown_end:
		_enter_guard(time, false)
		return
	# 쏘기는 이 시각의 남은 전이를 다 다룬 뒤 tick 반복의 끝에서 한다(결정 5323).
	_buffer_armed = _buffer_kind != BUF_NONE


## 맡은 입력을 READY 시각의 새 누름과 똑같이 쏜다. 상한을 넘었으면 버린다(결정 5321 ⓓ).
func _buffer_try_fire(target: float) -> void:
	if not _buffer_armed or ended:
		return
	var next := _next_event(target)
	if next[0] != _Ev.NONE and next[1] <= time:
		return
	var kind: int = _buffer_kind
	var dir: int = _buffer_dir
	var at: float = _buffer_at
	_buffer_armed = false
	_buffer_kind = BUF_NONE
	if time - at > rules.input_buffer_time:
		input_buffer_counts["expired"] += 1
		return
	input_buffer_counts["used"] += 1
	if kind == BUF_ATTACK:
		press_attack()
	else:
		step(dir)


func has_buffered_input() -> bool:
	return _buffer_kind != BUF_NONE


func _buffer_offer(kind: int, dir: int) -> void:
	if rules.input_buffer_time <= 0.0 or guard_held:
		input_buffer_counts["refused"] += 1
		return
	if _buffer_kind != BUF_NONE:
		input_buffer_counts["replaced"] += 1
	_buffer_kind = kind
	_buffer_dir = dir
	_buffer_at = time
	input_buffer_counts["kept"] += 1


func _buffer_clear(reason: String) -> void:
	if _buffer_kind == BUF_NONE:
		return
	input_buffer_counts[reason] += 1
	_buffer_kind = BUF_NONE
	_buffer_armed = false


func _enter_guard(now: float, fresh: bool) -> void:
	player_state = PlS.GUARD
	player_state_start = now
	player_state_end = INF
	guard_fresh = fresh
	guard_enter_time = now
	_emit(DuelRecord.GUARD_START, {"fresh": fresh})


## GUARD를 어떤 경로로 벗어나든 재입력 쿨다운이 돈다. 상태 전환은 호출한 쪽이 한다.
func _leave_guard(now: float) -> void:
	guard_cooldown_end = now + weapon.guard_cooldown
	guard_fresh = false
	_emit(DuelRecord.GUARD_END, {})


# ---------------------------------------------------------------- 엉킴

## now 시각의 게이지. 값을 잰 시각부터 지금의 움직임대로 흘린 것이다.
func _bind_at(now: float) -> float:
	match _bind_mode:
		_Bind.FILL:
			return minf(_bind_value + (now - _bind_since) / weapon.close_bind_time, 1.0)
		_Bind.DRAIN:
			if weapon.close_bind_release_time <= 0.0:
				return 0.0
			return maxf(_bind_value - (now - _bind_since) / weapon.close_bind_release_time, 0.0)
	return _bind_value


## 게이지의 움직임을 지금의 상태에서 새로 정한다. 움직임이 바뀌면 값을 새로 재고 다 차는 예정 시각을 다시 잡는다.
## 차는 것은 "간격이 밀착이고, 상대가 무너져 있지 않고, 아직 다 차지 않았을 때"뿐이다.
## 간격과 무너짐은 tick 안의 전이에서만 바뀌므로 전이마다 부르면 된다.
func _refresh_bind() -> void:
	if not has_bind():
		return
	var mode: int = _Bind.HOLD
	if distance != Dist.CLOSE:
		mode = _Bind.DRAIN
	elif not _bind_full and brain.state != OpS.STAGGER:
		mode = _Bind.FILL
	if mode == _bind_mode:
		return
	_bind_value = _bind_at(time)
	_bind_since = time
	_bind_mode = mode
	if mode == _Bind.DRAIN:
		_bind_full = false
	_bind_full_at = time + (1.0 - _bind_value) * weapon.close_bind_time if mode == _Bind.FILL else INF


## 게이지가 다 찼다. 먼저 값을 1로 고정하고 예정 시각을 없앤다(간격 값은 이동이 끝날 때까지 밀착이라,
## 그러지 않으면 같은 시각의 같은 전이가 다시 후보가 되어 tick의 고리가 끝나지 않는다).
## 스스로 물러나는 중이면 아무 일도 없고, 아니면 교전으로 밀려난다.
func _on_bind_full() -> void:
	_bind_value = 1.0
	_bind_since = time
	_bind_mode = _Bind.HOLD
	_bind_full = true
	_bind_full_at = INF
	# 밀착에서는 더 전진할 수 없으므로, 밀착에서의 이동은 물러나는 이동이다.
	if player_state == PlS.STEPPING:
		return
	_shove_player("bind")


## 플레이어를 교전으로 밀어낸다(엉킴 · 밀치기가 함께 쓴다. 계획 R05a).
## 하던 것(막기, 공격 예비, 공격 회수)이 끊긴다. 예비 중이던 공격은 판정 없이 사라진다.
## 내 자세와 상대의 상태·타이머·자세는 건드리지 않는다.
func _shove_player(by: String) -> void:
	var cancelled := player_state == PlS.WINDUP
	if player_state == PlS.GUARD:
		_leave_guard(time)
	step_target = Dist.ENGAGE
	shoved = true
	shove_by = by
	player_state = PlS.STEPPING
	player_state_start = time
	player_state_end = time + maxf(weapon.close_shove_time, 0.0)
	var ev := {"end_time": player_state_end, "cancelled_attack": cancelled}
	# 엉킴의 줄은 지금 꼴 그대로(by 없음).
	if by != "bind":
		ev["by"] = by
	_emit(DuelRecord.SHOVE, ev)


# ---------------------------------------------------------------- 종료와 이벤트

## 의뢰 조건 중 하나라도 종료를 말하면 끝낸다.
func _check_conditions() -> void:
	if ended:
		return
	for condition in conditions:
		if condition == null:
			continue
		var reason := condition.check_end(record)
		if reason != "":
			_end(End.CONDITION, reason)
			return


func _end(reason: int, detail: String) -> void:
	if ended:
		return
	_buffer_clear("ended")
	ended = true
	end_reason = reason
	record.ended = true
	record.end_reason = reason
	record.end_detail = detail
	record.elapsed = time
	_emit(DuelRecord.END, {"reason": reason, "detail": detail})


func _emit(type: StringName, data: Dictionary) -> void:
	data["type"] = type
	data["t"] = time
	record.add(data)
	_queue.append(data)
	if not _in_tick and not _flushing:
		_flush()


func _flush() -> void:
	if _flushing:
		return
	_flushing = true
	var i := 0
	while i < _queue.size():
		event.emit(_queue[i])
		i += 1
	_queue.clear()
	_flushing = false
