class_name Beeper
extends Node
## 결투 사건마다 높이가 다른 비프음을 낸다. 음은 코드에서 사인파로 만든다(파일 애셋 없음).
## 판정에는 관여하지 않는다.

const MIX_RATE := 22050
const VOLUME := 0.35
## 겹쳐 울릴 수 있는 음의 수(한 tick에 스침과 무너짐이 함께 운다. 계획 H01).
const VOICES := 6

## 사건별 [주파수(Hz), 길이(초)].
const TONES := {
	&"tell": [330.0, 0.07],
	## 뛰어들기의 예비 동작: 예비 동작음보다 낮고 길다(결정 454).
	&"dive": [200.0, 0.16],
	&"block": [520.0, 0.06],
	&"parry": [880.0, 0.12],
	## 막았는데 빈틈을 주지 않았다: 막힘보다 한 옥타브 낮고 길다(결정 404).
	&"closed": [260.0, 0.10],
	## 헛손질: 막힘보다 낮고 짧은 바람 소리. 속았으면 안 열림보다 낮고 긴 소리(결정 670).
	&"feint": [400.0, 0.04],
	&"bitten": [170.0, 0.18],
	## 치고 빠지기로 물러나는 순간: 막힘보다 높고 짧다(결정 702).
	&"hop": [660.0, 0.05],
	&"graze": [660.0, 0.09],
	&"stagger": [220.0, 0.30],
	&"hit": [990.0, 0.35],
}

## 타격감의 소리 조리법(계획 H01, 결정 819. 임시 — 5단계에 진짜 소리로 바뀐다).
## p 겹음 [Hz, 크기], dur 초, sweep [시작Hz, 끝Hz](p 대신 내려가는 음), noise 잡음 크기,
## lp 잡음을 거르는 정도(클수록 덜 걸러 밝다), click 첫 0.01초의 딸깍. 친 것은 높고 밝게, 맞은 것은 낮고 탁하게, 막기·패리는 쇳소리.
const FX_RECIPES := {
	&"hit_dealt": {"p": [[990.0, 1.0], [1485.0, 0.7], [1980.0, 0.5]], "dur": 0.35, "click": 0.6},
	&"hit_taken": {"p": [[110.0, 1.0], [165.0, 0.7]], "dur": 0.30, "noise": 0.7, "lp": 0.12},
	&"stagger": {"sweep": [330.0, 160.0], "dur": 0.30},
	&"parry": {"p": [[1400.0, 1.0], [2100.0, 0.8]], "dur": 0.18, "click": 0.5},
	&"graze_dealt": {"p": [[1320.0, 1.0], [1980.0, 0.7]], "dur": 0.09},
	&"graze_taken": {"p": [[180.0, 1.0]], "dur": 0.14, "noise": 0.5, "lp": 0.15},
	&"block": {"p": [[520.0, 1.0], [1250.0, 0.8]], "dur": 0.07, "noise": 0.3, "lp": 0.6},
	&"braced": {"p": [[300.0, 1.0], [450.0, 0.6]], "dur": 0.25, "noise": 0.8, "lp": 0.3},
	&"closed": {"p": [[260.0, 1.0]], "dur": 0.10, "noise": 0.5, "lp": 0.1},
	&"scrape": {"p": [[220.0, 0.6]], "dur": 0.10, "noise": 0.8, "lp": 0.35},
	&"shove": {"p": [[140.0, 0.6]], "dur": 0.25, "noise": 0.9, "lp": 0.2},
	&"whiff": {"sweep": [900.0, 500.0], "dur": 0.06, "noise": 0.3, "lp": 0.5},
	&"whiff_by": {"sweep": [450.0, 250.0], "dur": 0.10, "noise": 0.3, "lp": 0.4},
	&"lunge": {"sweep": [700.0, 1100.0], "dur": 0.09, "noise": 0.3, "lp": 0.5},
}
const FX_VOLUME := 0.6
const FX_NOISE_SEED := 7919
const CLICK_SEC := 0.01

## 거짓이면 예전 갈래 그대로(on_event가 모든 소리를 낸다). 참이면 접촉의 소리는 on_impact가 낸다.
var feel_enabled := true

var _streams := {}
var _fx_streams := {}
var _players: Array[AudioStreamPlayer] = []
var _next := 0


func _ready() -> void:
	for key: StringName in TONES:
		_streams[key] = _make_tone(TONES[key][0], TONES[key][1])
	for key: StringName in FX_RECIPES:
		_fx_streams[key] = _stream_from(fx_samples(key))
	for i in VOICES:
		var player := AudioStreamPlayer.new()
		add_child(player)
		_players.append(player)


## 코어 이벤트를 받아 해당하는 음을 낸다.
func on_event(ev: Dictionary) -> void:
	match ev["type"]:
		DuelRecord.TELL_START:
			_play(&"dive" if (ev["attack"] as AttackData).dive else &"tell")
		DuelRecord.FEINT:
			_play(&"bitten" if ev["bitten"] else &"feint")
		DuelRecord.DISTANCE:
			if ev.get("by", "") == "withdraw":
				_play(&"hop")
		DuelRecord.PATTERN_STEP:
			_play(&"tell")
		DuelRecord.STRIKE:
			if feel_enabled:
				return
			if ev.get("closed", false):
				_play(&"closed")
				return
			match ev["result"]:
				DuelTypes.StrikeResult.BLOCKED:
					_play(&"block")
				DuelTypes.StrikeResult.PARRIED:
					_play(&"parry")
				DuelTypes.StrikeResult.GRAZE:
					_play(&"graze")
				DuelTypes.StrikeResult.HIT:
					_play(&"hit")
		DuelRecord.ATTACK:
			if feel_enabled:
				return
			match ev["result"]:
				DuelTypes.AttackResult.GRAZE:
					_play(&"graze")
				DuelTypes.AttackResult.HIT:
					_play(&"hit")
		DuelRecord.STAGGER_START:
			if not feel_enabled:
				_play(&"stagger")


## 접촉의 순간(ImpactFx.moment_of)에 표의 소리를 낸다. 패턴 가운데의 패리는 패리 소리다.
func on_impact(moment: StringName, ev: Dictionary, values: Dictionary) -> void:
	# 속음의 소리는 on_event의 FEINT 갈래가 이미 낸다(겹쳐 울지 않게).
	if not feel_enabled or _players.is_empty() or moment == &"bitten":
		return
	var key: StringName = values.get("sound", &"")
	if moment == &"chain_guard" and ev.get("result", -1) == DuelTypes.StrikeResult.PARRIED:
		key = &"parry"
	if _fx_streams.has(key):
		_play_stream(_fx_streams[key])
	elif _streams.has(key):
		_play(key)


## 소리 키가 있는가(타격감 조리법이나 예전 TONES).
func has_sound(key: StringName) -> bool:
	return _fx_streams.has(key) or _streams.has(key)


## 설정 화면의 미리 듣기(결정 504). _ready 전이나 모르는 키는 건너뛴다(_play의 % 0 오류 방지).
func play(key: StringName) -> void:
	if _players.is_empty() or not _streams.has(key):
		return
	_play(key)


func _play(key: StringName) -> void:
	_play_stream(_streams[key])


func _play_stream(stream: AudioStream) -> void:
	var player := _players[_next]
	_next = (_next + 1) % _players.size()
	player.stream = stream
	player.play()


## 조리법의 샘플(-1~1). 겹음의 크기 합으로 나눠 최댓값이 FX_VOLUME을 넘지 않는다. 잡음은 시드가 고정이라 늘 같다.
static func fx_samples(key: StringName) -> PackedFloat32Array:
	var out := PackedFloat32Array()
	if not FX_RECIPES.has(key):
		return out
	var r: Dictionary = FX_RECIPES[key]
	var count := int(MIX_RATE * float(r["dur"]))
	out.resize(count)
	var tones: Array = r.get("p", [])
	var noise_amp: float = r.get("noise", 0.0)
	var click_amp: float = r.get("click", 0.0)
	var bound := noise_amp + click_amp
	for tone: Array in tones:
		bound += float(tone[1])
	if r.has("sweep"):
		bound += 1.0
	var rng := RandomNumberGenerator.new()
	rng.seed = FX_NOISE_SEED
	var lp: float = r.get("lp", 1.0)
	var filtered := 0.0
	var phase := 0.0
	for i in count:
		var t := float(i) / MIX_RATE
		var progress := float(i) / count
		var s := 0.0
		for tone: Array in tones:
			s += sin(TAU * float(tone[0]) * t) * float(tone[1])
		if r.has("sweep"):
			var sweep: Array = r["sweep"]
			phase += TAU * lerpf(float(sweep[0]), float(sweep[1]), progress) / MIX_RATE
			s += sin(phase)
		if noise_amp > 0.0:
			filtered += lp * (rng.randf_range(-1.0, 1.0) - filtered)
			s += filtered * noise_amp
		if t < CLICK_SEC:
			s += rng.randf_range(-1.0, 1.0) * click_amp
		var env := minf(1.0, t / 0.002) * pow(1.0 - progress, 1.5)
		out[i] = clampf(s / bound * FX_VOLUME * env, -1.0, 1.0)
	return out


func _stream_from(samples: PackedFloat32Array) -> AudioStreamWAV:
	var data := PackedByteArray()
	data.resize(samples.size() * 2)
	for i in samples.size():
		data.encode_s16(i * 2, int(samples[i] * 32767.0))
	var stream := AudioStreamWAV.new()
	stream.format = AudioStreamWAV.FORMAT_16_BITS
	stream.mix_rate = MIX_RATE
	stream.stereo = false
	stream.data = data
	return stream


## 끝이 부드럽게 줄어드는 16비트 모노 사인파.
func _make_tone(frequency: float, duration: float) -> AudioStreamWAV:
	var count := int(MIX_RATE * duration)
	var data := PackedByteArray()
	data.resize(count * 2)
	for i in count:
		var t := float(i) / MIX_RATE
		var fade := minf(1.0, float(count - i) / (MIX_RATE * 0.02))
		var sample := sin(TAU * frequency * t) * VOLUME * fade
		data.encode_s16(i * 2, int(clampf(sample, -1.0, 1.0) * 32767.0))
	var stream := AudioStreamWAV.new()
	stream.format = AudioStreamWAV.FORMAT_16_BITS
	stream.mix_rate = MIX_RATE
	stream.stereo = false
	stream.data = data
	return stream
