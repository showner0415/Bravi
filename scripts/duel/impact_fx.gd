class_name ImpactFx
extends RefCounted
## 코어 이벤트를 타격감의 순간으로 고르고 그 값을 꺼낸다(계획 H01, 결정 813~822). 판정은 읽기만 하고 이벤트 사전은 고치지 않는다.

const SR := DuelTypes.StrikeResult
const AR := DuelTypes.AttackResult

const MOMENT_DEFAULTS := {
	"no": 0, "stop_msec": 0, "shake_px": 0.0, "shake_sec": 0.0, "shove_px": 0.0,
	"kick": Vector2.ZERO, "kick_rot": 0.0, "kick_heavy": false, "tremble": 0.0,
	"kick_cell": 0.0, "windup_mult": 1.0, "spark": 0, "sound": &"",
}

## 순간 번호 순서(계획의 순간의 표).
const MOMENTS: Array[StringName] = [
	&"hit_dealt", &"hit_taken", &"stagger", &"parry", &"lunge_hit", &"graze_taken", &"graze_dealt",
	&"block", &"braced", &"rash_blocked", &"closed", &"chain_guard", &"attack_blocked", &"sweep_guard",
	&"shove", &"bitten", &"whiff", &"whiff_by", &"lunge_start",
]


## 이벤트 하나의 순간. 순간이 없으면 &"". sweep은 지금 패턴이 휩쓸기인가(결정 820: 결과보다 깃발이 먼저).
static func moment_of(ev: Dictionary, sweep: bool) -> StringName:
	match ev.get("type", &""):
		DuelRecord.STRIKE:
			var result: int = ev.get("result", -1)
			if ev.get("braced", false):
				return &"braced"
			if ev.get("closed", false) or ev.get("bitten", false):
				return &"closed"
			if sweep and result == SR.BLOCKED:
				return &"sweep_guard"
			if float(ev.get("next_strike", -1.0)) >= 0.0 and (result == SR.BLOCKED or result == SR.PARRIED):
				return &"chain_guard"
			match result:
				SR.PARRIED:
					return &"parry"
				SR.BLOCKED:
					return &"block"
				SR.GRAZE:
					return &"graze_taken"
				SR.HIT:
					return &"hit_taken"
				SR.WHIFF:
					return &"whiff_by"
		DuelRecord.ATTACK:
			var result: int = ev.get("result", -1)
			if ev.get("dodged", false):
				return &"whiff"
			if ev.get("rash", false) and result == AR.BLOCKED:
				return &"rash_blocked"
			match result:
				AR.GRAZE:
					return &"lunge_hit" if ev.get("lunge", false) else &"graze_dealt"
				AR.HIT:
					return &"hit_dealt"
				AR.BLOCKED:
					return &"attack_blocked"
				AR.WHIFF:
					return &"whiff"
		DuelRecord.STAGGER_START:
			return &"stagger"
		DuelRecord.SHOVE:
			return &"shove"
		DuelRecord.FEINT:
			return &"bitten" if ev.get("bitten", false) else &""
		DuelRecord.ATTACK_START:
			return &"lunge_start" if ev.get("lunge", false) else &""
	return &""


## 순간의 값 사전(빈 칸은 기본값). 멈칫은 상한을 넘지 않고, 패턴 가운데의 접촉은 chain_stop_msec다.
static func of_moment(moment: StringName, feel: FeelData) -> Dictionary:
	var out := MOMENT_DEFAULTS.duplicate()
	if feel == null or not feel.moments.has(moment):
		return out
	var row: Dictionary = feel.moments[moment]
	for key: Variant in row:
		out[key] = row[key]
	if moment == &"chain_guard":
		out["stop_msec"] = feel.chain_stop_msec
	out["stop_msec"] = mini(int(out["stop_msec"]), feel.stop_max_msec)
	return out


## 한 판 기록의 멈칫 합(ms). 같은 시각 t의 사건은 가장 긴 하나만 센다(씬이 한 tick에 하나만 걸듯이).
## 휩쓸기는 사건의 "sweep" 키 또는 타격의 attack.sweep으로 안다(없으면 아닌 것으로 세어 넉넉히 잡는다).
static func stop_total_msec(events: Array, feel: FeelData) -> int:
	var longest := {}
	for ev: Dictionary in events:
		var sweep: bool = ev.get("sweep", false)
		var atk: Variant = ev.get("attack")
		if atk is AttackData and (atk as AttackData).sweep:
			sweep = true
		var moment := moment_of(ev, sweep)
		if moment == &"":
			continue
		var msec := int(of_moment(moment, feel)["stop_msec"])
		var t: float = ev.get("t", 0.0)
		longest[t] = maxi(int(longest.get(t, 0)), msec)
	var total := 0
	for t: Variant in longest:
		total += int(longest[t])
	return total


## 감쇠 용수철의 되돌림 비율(1에서 시작해 한 번 넘치고 0으로). 실제 값이 아니라 시간 t(초)에서의 비율이다(결정 816).
static func spring_k(t: float, feel: FeelData) -> float:
	if t <= 0.0:
		return 1.0
	var omega := TAU * feel.spring_hz
	var zeta := clampf(feel.spring_damping, 0.0, 0.99)
	return exp(-zeta * omega * t) * cos(omega * sqrt(1.0 - zeta * zeta) * t)


## 불꽃: 흰 별(여섯 가지)과 짙은 고동 테두리. 단위 반지름 1이고 크기는 노드의 scale로 정한다(결정 818). 처음에는 숨겨 둔다.
static func make_spark() -> Node2D:
	var root := Node2D.new()
	root.name = "Spark"
	root.z_index = 8
	root.visible = false
	var points := PackedVector2Array()
	for i in 12:
		points.append(Vector2.from_angle(TAU * i / 12.0 - PI * 0.5) * (1.0 if i % 2 == 0 else 0.42))
	var fill := Polygon2D.new()
	fill.name = "Fill"
	fill.polygon = points
	fill.color = Color.WHITE
	root.add_child(fill)
	var rim := Line2D.new()
	rim.name = "Rim"
	rim.points = points
	rim.closed = true
	rim.width = 0.14
	rim.default_color = Color("3B2A1E")
	rim.joint_mode = Line2D.LINE_JOINT_ROUND
	root.add_child(rim)
	return root


## 불꽃의 크기(불꽃 1 작은 · 2 큰)와 남은 밝기. 시간이 지나면 0이다.
static func spark_radius(level: int, feel: FeelData) -> float:
	return feel.spark_big_radius if level >= 2 else feel.spark_small_radius
