extends RefCounted
## T564~T571: 선입력 칸(계획 R11x, 결정 5319~5326). 회수 · 걸음 중의 W · S · 좌클릭을 맡았다가 READY 시각에 새 누름처럼 쏜다.
## 규칙은 data/duel_rules.tres의 사본에 칸 값을 적어 쓰고, 상대는 대기 시간을 직접 적은 평범한 상대(씨앗 고정)다.

const Plain := preload("res://tests/plain_opponent.gd")
const Bot := preload("res://tests/duel_bots.gd")
const Digest := preload("res://tests/event_digest.gd")
const DT := preload("res://scripts/duel/duel_types.gd")

const RULES_PATH := "res://data/duel_rules.tres"
const WEAPON_PATH := "res://data/weapons/rapier.tres"
const OPPONENT_PATH := "res://data/opponents/opponent_01.tres"
const NOBUFFER_GOLDEN := "res://tests/golden/event_digest_nobuffer.txt"
const BUF := 0.3
## 시각을 맞춰 tick할 때 사건이 그 시각에 처리되게 하는 덤.
const EPS := 1e-9
const DT_BOT := 1.0 / 60.0


func list(_tree: SceneTree) -> Array:
	return [
		{"id": "T564", "name": "선입력: 한 번만 쓴다(회수 중 좌클릭 · 걸음 중 W/S · 갈음 · 대상 검사)", "fn": t564_once},
		{"id": "T565", "name": "선입력 상한: 0.29 안은 나가고 0.31은 낡음, 예비 · 밀쳐짐 · 런지 회수의 누름은 낡음", "fn": t565_limit},
		{"id": "T566", "name": "선입력과 상대 예비 동작: 시작 전의 누름은 버리고 시작 뒤의 누름은 쏜다", "fn": t566_tell},
		{"id": "T567", "name": "선입력과 우클릭: 막기를 쥐면 맡은 것을 버리고 쥔 채는 안 맡고 GUARD의 W는 버린다", "fn": t567_guard},
		{"id": "T568", "name": "선입력과 판 끝: 맡은 것이 끝에서 비고 끝난 뒤 이벤트가 없다", "fn": t568_end},
		{"id": "T569", "name": "선입력 = READY 시각의 새 누름: 격자에서 이벤트 줄이 글자까지 같다", "fn": t569_same_as_new_press},
		{"id": "T570", "name": "선입력을 끄는 칸: 0이면 READY 밖 누름이 모두 버려지고 값 · 골든(단 1 first_blood 줄만)이 옛 것과 같다", "fn": t570_off},
		{"id": "T571", "name": "봇의 선입력 손(early_press): 열쇠 없으면 같음 · 쓰임 · 마무리 문 하나 · 칸 0에서도 끝까지", "fn": t571_bot_early},
	]


# ---------------------------------------------------------------- 도구

func _opp(idle: float, complacent := 0.0) -> OpponentData:
	var o: OpponentData = Plain.of(load(OPPONENT_PATH) as OpponentData)
	o.idle_time_min = idle
	o.idle_time_max = idle
	# 간격은 테스트가 정한다: 상대가 스스로 다가오지 않는다.
	o.approach_delay = 1000.0
	o.complacent_time = complacent
	return o


func _core(buf: float, opp: OpponentData, time_limit := -1.0) -> DuelCore:
	var rules: DuelRules = (load(RULES_PATH) as DuelRules).duplicate() as DuelRules
	rules.input_buffer_time = buf
	if time_limit > 0.0:
		rules.time_limit = time_limit
	var rng := RandomNumberGenerator.new()
	rng.seed = 1
	var core := DuelCore.new()
	core.setup(rules, load(WEAPON_PATH) as WeaponData, opp, rng, [], false)
	return core


## t 시각의 사건까지 처리되게 tick한다(시각이 지났으면 아무것도 안 한다).
func _to(core: DuelCore, t: float) -> void:
	if t + EPS > core.time:
		core.tick(t - core.time + EPS)


## 한 칸씩 전진해 간격을 맞춘 코어(steps 1 = 교전, 2 = 밀착). 걸음마다 READY까지 기다린다.
func _ready_at(buf: float, opp: OpponentData, steps: int, time_limit := -1.0) -> DuelCore:
	var core := _core(buf, opp, time_limit)
	for i in steps:
		core.step(1)
		_to(core, core.player_state_end)
	return core


## 가운데 중단 찌르기를 누르고 회수가 끝나(READY가 되)는 시각을 돌려준다. tick하지 않는다.
func _start_attack(core: DuelCore) -> float:
	core.set_aim(DT.Direction.CENTER, DT.Height.MID)
	core.press_attack()
	return core.player_state_end + core.weapon.recover_time


func _n(core: DuelCore, type: StringName) -> int:
	return core.record.of_type(type).size()


func _expect(errs: Array[String], cond: bool, msg: String) -> void:
	if not cond:
		errs.append(msg)


func _texts(core: DuelCore) -> PackedStringArray:
	var out: PackedStringArray = []
	for ev in core.record.events:
		out.append(Digest.event_text(ev))
	return out


func _fmt(errs: Array[String]) -> String:
	return "OK" if errs.is_empty() else "; ".join(errs)


# ---------------------------------------------------------------- T564

func t564_once() -> String:
	var errs: Array[String] = []
	# ① 회수 중 좌클릭 -> READY 시각에 ATTACK_START 하나, 그 뒤 둘째 없음
	var c := _ready_at(BUF, _opp(100.0), 1)
	var r := _start_attack(c)
	_to(c, r - 0.1)
	c.press_attack()
	_expect(errs, c.has_buffered_input(), "①: 회수 중 좌클릭을 맡지 않음")
	_to(c, r)
	var starts := c.record.of_type(DuelRecord.ATTACK_START)
	_expect(errs, starts.size() == 2 and absf(float(starts[1]["t"]) - r) < 1e-6, "①: READY 시각에 둘째 ATTACK_START가 없음")
	_to(c, r + 1.5)
	_expect(errs, _n(c, DuelRecord.ATTACK_START) == 2, "①: 맡은 좌클릭이 두 번 나감")
	_expect(errs, int(c.input_buffer_counts["used"]) == 1 and not c.has_buffered_input(), "①: used 1 · 칸 빔이 아님")
	# ② 걸음 중 W / S
	for dir in [1, -1]:
		var d := _core(BUF, _opp(100.0))
		d.step(1)
		var read_at := d.player_state_end
		_to(d, 0.1)
		d.step(dir)
		_to(d, read_at)
		var steps := d.record.of_type(DuelRecord.STEP_START)
		var want: int = DT.Distance.CLOSE if dir == 1 else DT.Distance.FAR
		_expect(errs, steps.size() == 2 and int(steps[1]["target"]) == want and absf(float(steps[1]["t"]) - read_at) < 1e-6,
				"②: 걸음 중 %s가 READY 시각의 걸음으로 안 나감" % ("W" if dir == 1 else "S"))
	# ③ 한 회수에 W 뒤 좌클릭 -> 공격만(replaced 1)
	c = _ready_at(BUF, _opp(100.0), 1)
	r = _start_attack(c)
	_to(c, r - 0.2)
	c.step(1)
	_to(c, r - 0.1)
	c.press_attack()
	_to(c, r + 0.01)
	_expect(errs, int(c.input_buffer_counts["replaced"]) == 1, "③: replaced가 1이 아님")
	_expect(errs, _n(c, DuelRecord.ATTACK_START) == 2 and _n(c, DuelRecord.STEP_START) == 1, "③: 공격만 나가야 함")
	# ④ 같은 회수에 좌클릭 두 번 -> 하나
	c = _ready_at(BUF, _opp(100.0), 1)
	r = _start_attack(c)
	_to(c, r - 0.2)
	c.press_attack()
	c.press_attack()
	_to(c, r + 1.5)
	_expect(errs, _n(c, DuelRecord.ATTACK_START) == 2 and int(c.input_buffer_counts["replaced"]) == 1, "④: 두 번 눌러도 하나만 나가야 함")
	# ⑤ 밀착에서 맡은 W는 대상 검사에 걸려 아무것도 안 나가고 칸이 빈다
	c = _ready_at(BUF, _opp(100.0), 2)
	_expect(errs, c.distance == DT.Distance.CLOSE, "⑤: 밀착에 닿지 못함")
	r = _start_attack(c)
	_to(c, r - 0.1)
	c.step(1)
	_to(c, r + 0.01)
	_expect(errs, _n(c, DuelRecord.STEP_START) == 2 and not c.has_buffered_input(), "⑤: 밀착의 W가 나갔거나 칸이 안 빔")
	_expect(errs, int(c.input_buffer_counts["used"]) == 1, "⑤: 쓴 것으로 셈해야 함")
	return _fmt(errs)


# ---------------------------------------------------------------- T565

func t565_limit() -> String:
	var errs: Array[String] = []
	# ① 누른 시각 = READY - 0.29는 나가고, READY - 0.31은 낡는다
	var c := _ready_at(BUF, _opp(100.0), 1)
	var r := _start_attack(c)
	_to(c, r - 0.29)
	c.press_attack()
	_to(c, r + 0.01)
	_expect(errs, _n(c, DuelRecord.ATTACK_START) == 2, "①: 0.29 앞의 누름이 안 나감")
	c = _ready_at(BUF, _opp(100.0), 1)
	r = _start_attack(c)
	_to(c, r - 0.31)
	c.press_attack()
	_to(c, r + 0.01)
	_expect(errs, _n(c, DuelRecord.ATTACK_START) == 1 and int(c.input_buffer_counts["expired"]) == 1, "①: 0.31 앞의 누름이 낡지 않음")
	# ② 내 예비 동작 첫 tick의 누름(찌르기 · 베기 · 밀착 찌르기)
	var cells: Array = [
		[DT.Direction.CENTER, 1], [DT.Direction.LEFT, 1], [DT.Direction.CENTER, 2],
	]
	for cell in cells:
		c = _ready_at(BUF, _opp(100.0), int(cell[1]))
		c.set_aim(int(cell[0]), DT.Height.MID)
		c.press_attack()
		r = c.player_state_end + c.weapon.recover_time
		c.press_attack()
		_to(c, r + 0.01)
		_expect(errs, _n(c, DuelRecord.ATTACK_START) == 1 and int(c.input_buffer_counts["expired"]) == 1,
				"②: 예비 첫 tick의 누름이 낡지 않음(방향 %d 간격 %d)" % [int(cell[0]), int(cell[1])])
	# ③ 밀쳐짐 첫 tick의 누름
	c = _ready_at(BUF, _opp(100.0), 2)
	c._shove_player("bind")
	c.press_attack()
	_to(c, c.player_state_end + 0.01)
	_expect(errs, _n(c, DuelRecord.ATTACK_START) == 0 and int(c.input_buffer_counts["expired"]) == 1, "③: 밀쳐짐의 누름이 낡지 않음")
	# ④ 런지 회수 첫 tick의 누름
	c = _core(BUF, _opp(100.0, 0.5))
	_to(c, 0.6)
	_expect(errs, c.is_lunge_now(), "④: 런지가 서지 않음(방심 게이지)")
	c.press_attack()
	_to(c, c.player_state_end)
	_expect(errs, c.player_state == DT.PlayerState.RECOVER, "④: 런지 예비 뒤 회수가 아님")
	c.press_attack()
	_to(c, c.player_state_end + 0.01)
	_expect(errs, _n(c, DuelRecord.ATTACK_START) == 1 and int(c.input_buffer_counts["expired"]) == 1, "④: 런지 회수의 누름이 낡지 않음")
	return _fmt(errs)


# ---------------------------------------------------------------- T566

## 상대의 예비 시작은 뇌의 대기 종료 시각(state_end)을 직접 당겨 정한다.
func t566_tell() -> String:
	var errs: Array[String] = []
	# ① 회수 중 누름 -> 그 사이 TELL_START -> READY에 공격 없음
	var c := _ready_at(BUF, _opp(100.0), 1)
	var r := _start_attack(c)
	_to(c, r - 0.2)
	c.press_attack()
	c.brain.state_end = r - 0.1
	_to(c, r + 0.01)
	_expect(errs, _n(c, DuelRecord.TELL_START) == 1 and _n(c, DuelRecord.ATTACK_START) == 1, "①: 예비 시작 전의 누름이 나감")
	_expect(errs, int(c.input_buffer_counts["tell"]) == 1 and not c.has_buffered_input(), "①: tell 1 · 칸 빔이 아님")
	# ② TELL_START 뒤 회수 중 누름 -> READY에 나가고 rash가 새 누름과 같다
	var rash_a := false
	var rash_b := false
	for buf in [BUF, 0.0]:
		c = _ready_at(buf, _opp(100.0), 1)
		r = _start_attack(c)
		c.brain.state_end = r - 0.25
		_to(c, r - 0.1)
		_expect(errs, _n(c, DuelRecord.TELL_START) == 1, "②: 예비가 시작되지 않음")
		if buf > 0.0:
			c.press_attack()
			_to(c, r + 0.01)
		else:
			_to(c, r)
			c.press_attack()
		var starts := c.record.of_type(DuelRecord.ATTACK_START)
		_expect(errs, starts.size() == 2, "②: 예비 시작 뒤의 누름이 안 나감(buf %.1f)" % buf)
		if starts.size() == 2:
			if buf > 0.0:
				rash_a = bool(starts[1]["rash"])
			else:
				rash_b = bool(starts[1]["rash"])
	_expect(errs, rash_a == rash_b, "②: rash가 새 누름과 다름")
	# ③ 예비 시작과 READY가 같은 시각 -> 안 나감(상대가 먼저)
	c = _ready_at(BUF, _opp(100.0), 1)
	r = _start_attack(c)
	c.brain.state_end = r
	_to(c, r - 0.1)
	c.press_attack()
	_to(c, r + 0.01)
	_expect(errs, _n(c, DuelRecord.TELL_START) == 1 and _n(c, DuelRecord.ATTACK_START) == 1, "③: 같은 시각의 예비 시작 뒤에 쏨")
	_expect(errs, int(c.input_buffer_counts["tell"]) == 1, "③: tell 1이 아님")
	return _fmt(errs)


# ---------------------------------------------------------------- T567

func t567_guard() -> String:
	var errs: Array[String] = []
	# ① 회수 중 맡음 -> set_guard(true) -> READY에 공격 없음 · 막기로 들어감(guard_fresh 거짓)
	var c := _ready_at(BUF, _opp(100.0), 1)
	var r := _start_attack(c)
	_to(c, r - 0.2)
	c.press_attack()
	c.set_guard(true)
	_to(c, r + 0.01)
	_expect(errs, _n(c, DuelRecord.ATTACK_START) == 1 and int(c.input_buffer_counts["guard"]) == 1, "①: 우클릭이 맡은 것을 안 버림")
	_expect(errs, c.player_state == DT.PlayerState.GUARD and not c.guard_fresh, "①: 막기로 들어가지 않음 · guard_fresh가 참")
	# ② 막기를 쥔 채 회수 중 누름 -> 맡지 않음
	c = _ready_at(BUF, _opp(100.0), 1)
	r = _start_attack(c)
	_to(c, r - 0.2)
	c.set_guard(true)
	c.press_attack()
	_expect(errs, not c.has_buffered_input() and int(c.input_buffer_counts["refused"]) == 1 and int(c.input_buffer_counts["kept"]) == 0, "②: 막기를 쥔 채의 누름을 맡음")
	# ③ 뗀 뒤(아직 회수) 새로 누름 -> 맡음
	c = _ready_at(BUF, _opp(100.0), 1)
	r = _start_attack(c)
	_to(c, r - 0.2)
	c.set_guard(true)
	c.set_guard(false)
	c.press_attack()
	_expect(errs, c.has_buffered_input() and int(c.input_buffer_counts["kept"]) == 1, "③: 뗀 뒤의 누름을 안 맡음")
	# ④ GUARD에서 W -> 버림
	c = _ready_at(BUF, _opp(100.0), 1)
	c.set_guard(true)
	_expect(errs, c.player_state == DT.PlayerState.GUARD, "④: GUARD에 못 들어감")
	c.step(1)
	_expect(errs, c.player_state == DT.PlayerState.GUARD and _n(c, DuelRecord.STEP_START) == 1 and not c.has_buffered_input(),
			"④: GUARD의 W가 버려지지 않음")
	_expect(errs, int(c.input_buffer_counts["refused"]) == 1, "④: refused가 1이 아님")
	# ⑤ GUARD에서 좌클릭 -> 곧바로 ATTACK_START
	c.press_attack()
	_expect(errs, _n(c, DuelRecord.ATTACK_START) == 1 and not c.has_buffered_input() and int(c.input_buffer_counts["kept"]) == 0,
			"⑤: GUARD의 좌클릭이 곧바로 안 나감")
	return _fmt(errs)


# ---------------------------------------------------------------- T568

func t568_end() -> String:
	var errs: Array[String] = []
	# ① 시간 끝: 맡은 뒤 시간이 끝난다
	var c := _ready_at(BUF, _opp(100.0), 1, 0.75)
	var r := _start_attack(c)
	_to(c, 0.55)
	c.press_attack()
	_expect(errs, c.has_buffered_input(), "①: 맡지 않음(%.2f > %.2f)" % [c.time, r])
	_to(c, 1.2)
	_expect(errs, c.ended and c.end_reason == DT.EndReason.TIME_UP, "①: 시간 끝이 아님")
	_expect(errs, int(c.input_buffer_counts["ended"]) == 1 and not c.has_buffered_input(), "①: ended 1 · 칸 빔이 아님")
	_expect(errs, c.record.events.back()["type"] == DuelRecord.END, "①: END 뒤에 이벤트가 있음")
	# ② 조건 끝(_end를 직접 부름)
	c = _ready_at(BUF, _opp(100.0), 1)
	r = _start_attack(c)
	_to(c, r - 0.1)
	c.press_attack()
	c._end(DT.EndReason.CONDITION, "시험")
	var n_before := c.record.events.size()
	c.tick(2.0)
	_expect(errs, int(c.input_buffer_counts["ended"]) == 1 and not c.has_buffered_input() and c.record.events.size() == n_before,
			"②: 조건 끝 뒤 이벤트가 나오거나 칸이 안 빔")
	return _fmt(errs)


# ---------------------------------------------------------------- T569

## 격자 한 칸을 돌린다. early가 참이면 R-0.1에 눌러 맡고(A), 거짓이면 칸이 0인 코어가 READY 직후에 누른다(B).
func _grid_run(kind: String, idle: float, early: bool) -> Dictionary:
	var c := _core(BUF if early else 0.0, _opp(idle, 0.5 if kind == "lunge" else 0.0))
	var steps := 2 if (kind == "close" or kind == "bind") else 1
	for i in steps:
		c.step(1)
		_to(c, c.player_state_end)
	var r := 0.0
	if kind == "lunge":
		c.step(-1)
		r = c.player_state_end
	else:
		r = _start_attack(c)
		if kind == "bind":
			# READY와 같은 시각에 엉킴이 가득 찬다(자연 진행으로는 맞추기 어렵다).
			c._bind_full_at = r
	var ready_ok := true
	if early:
		_to(c, r - 0.1)
		c.press_attack()
	_to(c, r)
	if not early:
		ready_ok = c.player_state == DT.PlayerState.READY
		c.press_attack()
	_to(c, r + 1.5)
	return {"core": c, "ready_ok": ready_ok}


func t569_same_as_new_press() -> String:
	var errs: Array[String] = []
	var compared := 0
	var used_cells := 0
	for kind in ["engage", "close", "lunge", "bind"]:
		for k in 22:
			var idle := 0.3 + 0.1 * float(k)
			var a := _grid_run(kind, idle, true)
			var b := _grid_run(kind, idle, false)
			var ca: DuelCore = a["core"]
			var cb: DuelCore = b["core"]
			# 예비 시작 전의 누름은 설계상 버려지므로 새 누름과 다르다(결정 5322).
			if int(ca.input_buffer_counts["tell"]) > 0 or ca.ended or cb.ended:
				continue
			compared += 1
			if int(ca.input_buffer_counts["used"]) > 0:
				used_cells += 1
			var label := "%s idle %.1f" % [kind, idle]
			if kind != "bind":
				_expect(errs, bool(b["ready_ok"]), "%s: B가 누르기 직전 READY가 아님" % label)
				_expect(errs, int(cb.input_buffer_counts["kept"]) == 0 and int(cb.input_buffer_counts["refused"]) == 0,
						"%s: B가 맡거나 버림(같은 코드를 견주게 됨)" % label)
			var ta := _texts(ca)
			var tb := _texts(cb)
			_expect(errs, ta == tb, "%s: 이벤트 줄이 다름(A %d줄 · B %d줄)" % [label, ta.size(), tb.size()])
	_expect(errs, compared >= 40, "견준 칸이 너무 적음: %d" % compared)
	_expect(errs, used_cells >= 20, "맡은 입력이 쓰인 칸이 너무 적음: %d" % used_cells)
	return _fmt(errs)


# ---------------------------------------------------------------- T570

func t570_off() -> String:
	var errs: Array[String] = []
	# ① 칸 0 -> READY 밖 누름이 모두 버려진다(refused만 오름), 그 누름만 뺀 판과 이벤트 줄이 같다
	var cx := _ready_at(0.0, _opp(100.0), 1)
	var rx := _start_attack(cx)
	_to(cx, rx - 0.2)
	cx.press_attack()
	cx.step(1)
	_to(cx, rx + 1.5)
	var cy := _ready_at(0.0, _opp(100.0), 1)
	var ry := _start_attack(cy)
	_to(cy, ry - 0.2)
	_to(cy, ry + 1.5)
	_expect(errs, int(cx.input_buffer_counts["refused"]) == 2 and int(cx.input_buffer_counts["kept"]) == 0, "①: refused 2 · kept 0이 아님")
	_expect(errs, _texts(cx) == _texts(cy), "①: 누름을 뺀 판과 이벤트 줄이 다름")
	# ② 기본값과 게임 값
	_expect(errs, DuelRules.new().input_buffer_time == 0.0, "②: 클래스 기본값이 0이 아님")
	var w := load(WEAPON_PATH) as WeaponData
	var v := (load(RULES_PATH) as DuelRules).input_buffer_time
	_expect(errs, v > 0.0 and v <= maxf(w.recover_time, w.step_time) + 1e-9, "②: 게임 값이 0 < v <= max(회수, 걸음)이 아님: %.3f" % v)
	# ③ 단 1 · first_blood의 골든 줄을 칸 0으로 셈한 것이 옛 골든과 같다
	var lines: PackedStringArray = []
	if FileAccess.file_exists(NOBUFFER_GOLDEN):
		for line in FileAccess.get_file_as_string(NOBUFFER_GOLDEN).split("\n", false):
			if line.strip_edges() != "":
				lines.append(line.strip_edges())
	else:
		lines = Digest.read_golden()
	var checked := 0
	for line in lines:
		var fields := line.split(",")
		if fields.size() != 6 or fields[1] != "1" or fields[2] != "first_blood":
			continue
		var row := Digest.digest_row(fields[0], fields[1], fields[2], false, true)
		checked += 1
		if str(row["digest"]) != fields[4] or int(row["events"]) != int(fields[5]):
			errs.append("③: 칸을 끈 셈이 옛 골든과 다름 %s" % fields[0])
	_expect(errs, checked > 0, "③: 견준 골든 줄이 없음")
	return _fmt(errs)


# ---------------------------------------------------------------- T571

func _bot_play(buf: float, opp: OpponentData, cfg: Dictionary, seed_value: int) -> DuelCore:
	var rules: DuelRules = (load(RULES_PATH) as DuelRules).duplicate() as DuelRules
	rules.input_buffer_time = buf
	var rng := RandomNumberGenerator.new()
	rng.seed = seed_value
	var core := DuelCore.new()
	core.setup(rules, load(WEAPON_PATH) as WeaponData, opp, rng, [], false)
	var bot := Bot.new(core, cfg)
	while not core.ended and core.time < rules.time_limit + 1.0:
		core.tick(DT_BOT)
		bot.update()
	return core


func _early_cfg(early: float) -> Dictionary:
	var cfg: Dictionary = Bot.first_blood_cfg()
	cfg["close_finish"] = true
	cfg["finish_react"] = 0.2
	if early > 0.0:
		cfg["early_press"] = early
	return cfg


func t571_bot_early() -> String:
	var errs: Array[String] = []
	# ① early_press 없는 cfg: 칸 0.3 · 0의 두 코어가 이벤트 줄이 같다
	for index in [0, 6, 13]:
		var opp: OpponentData = load(Digest.OPPONENT_PATHS[index]) as OpponentData
		for seed_value in range(1, 6):
			var on := _bot_play(BUF, opp, Bot.first_blood_cfg(), seed_value)
			var off := _bot_play(0.0, opp, Bot.first_blood_cfg(), seed_value)
			_expect(errs, _texts(on) == _texts(off), "①: 열쇠 없는 봇의 줄이 칸에 따라 다름(상대 %d 씨앗 %d)" % [index, seed_value])
	# ②④⑤ early_press 0.2 + 밀착 마무리
	var opp1: OpponentData = load(OPPONENT_PATH) as OpponentData
	var used_on := 0
	var refused_on := 0
	var refused_off := 0
	var timeup_early := 0
	var timeup_plain := 0
	var staggers := 0
	for seed_value in range(1, 13):
		var on2 := _bot_play(BUF, opp1, _early_cfg(0.2), seed_value)
		used_on += int(on2.input_buffer_counts["used"])
		refused_on += int(on2.input_buffer_counts["refused"])
		staggers += _n(on2, DuelRecord.STAGGER_START)
		var off2 := _bot_play(0.0, opp1, _early_cfg(0.2), seed_value)
		refused_off += int(off2.input_buffer_counts["refused"])
		_expect(errs, off2.ended, "④: 칸 0인 코어에서 판이 끝나지 않음(씨앗 %d)" % seed_value)
		if off2.end_reason == DT.EndReason.TIME_UP:
			timeup_early += 1
		var plain := _bot_play(0.0, opp1, _early_cfg(0.0), seed_value)
		if plain.end_reason == DT.EndReason.TIME_UP:
			timeup_plain += 1
	_expect(errs, used_on > 0, "②⑤: 칸 0.3에서 미리 누른 것이 한 번도 안 쓰임")
	_expect(errs, refused_on == 0, "②: 칸 0.3에서 refused가 %d" % refused_on)
	_expect(errs, refused_off > 0, "②: 칸 0에서 refused가 0")
	_expect(errs, timeup_early <= timeup_plain, "④: 시간 끝 판이 early 없는 판보다 많음(%d > %d)" % [timeup_early, timeup_plain])
	_expect(errs, staggers > 0, "⑤: 무너짐이 한 번도 없음")
	# ③ 마무리 문이 하나: early_press가 있으면 READY 뒤 반응을 안 기다린다
	var gate_core := _core(BUF, _opp(100.0))
	var with_early := Bot.new(gate_core, _early_cfg(0.2))
	with_early._stagger_at = 1.0
	with_early._finishing = true
	with_early._ready_since = 5.0
	gate_core.tick(1.1)
	_expect(errs, with_early._finish_gate_closed(), "③: 무너짐 직후의 문이 열려 있음")
	gate_core.tick(0.2)
	_expect(errs, not with_early._finish_gate_closed(), "③: early_press인데 READY 뒤의 반응을 더 기다림")
	var gate_core2 := _core(BUF, _opp(100.0))
	var without_early := Bot.new(gate_core2, _early_cfg(0.0))
	without_early._stagger_at = 1.0
	without_early._finishing = true
	without_early._ready_since = 5.0
	gate_core2.tick(1.3)
	_expect(errs, without_early._finish_gate_closed(), "③: early_press 없는 길의 문이 바뀜")
	return _fmt(errs)
