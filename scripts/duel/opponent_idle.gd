class_name OpponentIdle
extends RefCounted
## G09 7426 · 7392: 대기 · 방심의 목표 포즈에 더하는 숨 값. 시계는 뷰의 _clock이고 뇌 · 코어는 모른다.

var period := 3.6
var shoulder_dy := 0.0
var head_deg := 0.0
var sword_deg := 0.0
var arm_deg := 0.0


static func make(art: OpponentArt, data: AmbientMotionData) -> OpponentIdle:
	if data == null:
		return null
	var scale: float = art.idle_breath_scale if art != null else 1.0
	if scale <= 0.0:
		return null
	var idle := OpponentIdle.new()
	idle.period = art.idle_breath_period if art != null and art.idle_breath_period > 0.0 else data.opp_breath_period
	idle.shoulder_dy = data.opp_breath_shoulder_dy * scale
	idle.head_deg = data.opp_breath_head_deg * scale
	idle.sword_deg = data.opp_breath_sword_deg * scale
	idle.arm_deg = data.opp_breath_arm_deg * scale
	return idle


static func for_duel(art: OpponentArt) -> OpponentIdle:
	if not AmbientMotion.on():
		return null
	return make(art, AmbientMotion.data())


static func delta(idle: OpponentIdle, t: float) -> PoseData:
	var w := AmbientMotion.breath(t, idle.period)
	var d := PoseData.new()
	d.shoulder = Vector2(0.0, -idle.shoulder_dy * w)
	d.head_deg = idle.head_deg * w
	d.sword_deg = idle.sword_deg * w
	d.arm_deg = idle.arm_deg * w
	return d
