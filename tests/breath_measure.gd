extends RefCounted
## G09 7431: 대기 숨과 예비 동작 첫 움직임의 화면 거리(px). T869와 녹화 도구가 함께 쓴다. 뷰의 사적 칸은 set · get으로만 만진다.

const States := preload("res://tests/opponent_states.gd")
const DT := preload("res://scripts/duel/duel_types.gd")
const WEAPON_PATH := "res://data/weapons/rapier.tres"
const FPS := 60.0


## 칼끝 · 손 · 머리(모자 자리)의 화면 좌표.
static func points(view: OpponentView, art: OpponentArt) -> Array[Vector2]:
	var head := view.get_node(^"Torso/Head") as Node2D
	var hat_at: Vector2 = art.hat_at if art != null else Vector2.ZERO
	return [view.sword_tip_global(), (view.get_node(^"Torso/Arm/Hand") as Node2D).global_position, head.to_global(hat_at)]


static func _far(base: Array[Vector2], now: Array[Vector2], best: Array[float]) -> void:
	for k in 3:
		best[k] = maxf(best[k], base[k].distance_to(now[k]))


## 대기 한 주기 동안 세 점이 숨 0의 자리에서 가장 멀리 간 거리 [칼끝, 손, 머리].
static func breath_reach(view: OpponentView, core: DuelCore, opp: OpponentData, idle: OpponentIdle, distance: int) -> Array[float]:
	var weapon := load(WEAPON_PATH) as WeaponData
	view.setup(opp, weapon, false)
	view.idle_motion = idle
	var t := States.put(core, DT.OpponentState.IDLE, null, 0.0, distance)
	view.set("_clock", 0.0)
	view.update_view(core, t, 0.0)
	var base := points(view, opp.art)
	var best: Array[float] = [0.0, 0.0, 0.0]
	if idle == null:
		return best
	var steps := ceili(FPS * idle.period)
	for i in range(1, steps + 1):
		view.set("_clock", float(i) / FPS)
		view.update_view(core, t, 0.0)
		_far(base, points(view, opp.art), best)
	return best


## 숨 없는 대기에서 방심으로 간 세 점의 가장 먼 거리(교전).
static func complacent_reach(view: OpponentView, core: DuelCore, opp: OpponentData) -> float:
	var weapon := load(WEAPON_PATH) as WeaponData
	view.setup(opp, weapon, false)
	view.idle_motion = null
	var t := States.put(core, DT.OpponentState.IDLE, null, 0.0, DT.Distance.ENGAGE)
	view.update_view(core, t, 0.0)
	var base := points(view, opp.art)
	t = States.put(core, States.COMPLACENT, null, 0.0, DT.Distance.ENGAGE)
	view.update_view(core, t, 0.0)
	var best: Array[float] = [0.0, 0.0, 0.0]
	_far(base, points(view, opp.art), best)
	return maxf(best[0], maxf(best[1], best[2]))


## 기본 attacks와 단마다의 attacks에서 같은 자원은 한 번만.
static func roots(opp: OpponentData) -> Array[AttackData]:
	var out: Array[AttackData] = []
	for atk in opp.attacks:
		if not out.has(atk):
			out.append(atk)
	for i in range(1, opp.tier_count()):
		for atk in opp.at_tier(i).attacks:
			if not out.has(atk):
				out.append(atk)
	return out


## 그 상대의 뿌리 공격마다 숨 없는 대기에서 tell_in 진행의 포즈로 간 세 점의 가장 먼 거리 가운데 가장 작은 것. {"px": float, "attack": AttackData}
static func tell_reach(view: OpponentView, core: DuelCore, opp: OpponentData) -> Dictionary:
	var weapon := load(WEAPON_PATH) as WeaponData
	var result := {"px": INF, "attack": null}
	for atk in roots(opp):
		view.setup(opp, weapon, false)
		view.idle_motion = null
		var t := States.put(core, DT.OpponentState.IDLE, null, 0.0, DT.Distance.ENGAGE)
		view.update_view(core, t, 0.0)
		var base := points(view, opp.art)
		t = States.put(core, DT.OpponentState.TELL, atk, opp.tell_in, DT.Distance.ENGAGE)
		view.update_view(core, t, 0.0)
		var best: Array[float] = [0.0, 0.0, 0.0]
		_far(base, points(view, opp.art), best)
		var far := maxf(best[0], maxf(best[1], best[2]))
		if far < float(result["px"]):
			result["px"] = far
			result["attack"] = atk
	return result
