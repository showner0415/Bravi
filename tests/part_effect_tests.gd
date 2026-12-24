extends RefCounted
## T104~T111: 부위별 반격의 손맛(계획 R02) — 데이터와 판정 한 곳. T200~T207: 미리보기를 걷고 모든 상대에 켠 뒤·타격 순간의 궤적(계획 R02b).
## T104: part_effects가 빈(또는 모든 값이 꺼진) 상대는 옛 규칙과 이벤트 줄이 한 치도 다르지 않다.
## 결투는 core_tests.gd의 도우미로 돌린다.

const Core := preload("res://tests/core_tests.gd")
const Bot := preload("res://tests/duel_bots.gd")
const DT := preload("res://scripts/duel/duel_types.gd")
const Title := preload("res://scripts/title.gd")
const Plain := preload("res://tests/plain_opponent.gd")
const Fourth := preload("res://tests/fourth_opponent_tests.gd")
const States := preload("res://tests/opponent_states.gd")

const EFFECTS_PATH := "res://data/part_effects.tres"
const OPPONENT_PATHS: Array[String] = [
	"res://data/opponents/opponent_01.tres",
	"res://data/opponents/opponent_02.tres",
	"res://data/opponents/opponent_03.tres",
]
const WEAPON_PATH := "res://data/weapons/rapier.tres"
const DUEL_PATH := "res://scenes/duel/duel.tscn"
const RULES_PATH := "res://data/duel_rules.tres"

const DELTA := 1.0 / 60.0
## 입력 사이를 한 번에 건너뛸 때 사건 시각을 확실히 지나기 위한 여유(초).
const EPS := 1e-6
const RUN_SECONDS := 30.0
const SIM_SEEDS: Array[int] = [1, 2]

const AIM_CENTER_MID := [DT.Direction.CENTER, DT.Height.MID]

var _tree: SceneTree
var _h := Core.new()
var _f: Fourth = Fourth.new()


func list(tree: SceneTree) -> Array:
	_tree = tree
	return [
		{"id": "T476", "name": "바르톨로 각 단과 변형의 첫 자세가 마지막 회수까지 유지된다", "fn": t476_pose_table},
		{"id": "T477", "name": "반격 부위와 실제 접촉, 패리·손·모자·무너짐", "fn": t477_pose_contacts},
		{"id": "T479", "name": "모든 검술의 첫 자세와 조준표, 송곳·패리·무너짐", "fn": t479_roster},
		{"id": "T480", "name": "반격 단계 경계와 마지막 방어 칸 반대편, 짧은 반격과 닫힘", "fn": t480_tier_openings},
		{"id": "T481", "name": "실제 누름과 자동 막기, 연타 끝의 버팀, 닫힌 마무리 재시도", "fn": t481_guard_timing},
		{"id": "T478", "name": "첫 자세를 보고 바꾸는 반격과 고정 몸통, 첫 피와 깃털 정산", "fn": t478_read_pose},
		{"id": "T104", "name": "부위별 반격 옛 규칙 불변: 같은 씨앗·입력의 이벤트 줄, 몸통의 예비", "fn": t104_old_rule_unchanged},
		{"id": "T474", "name": "손 스침 뒤 일반 막기 한 번만 회수 보장, 연타·패리·속임 예외", "fn": t474_hand_opening},
		{"id": "T475", "name": "다리 스침 뒤 자동 접근 지연과 패리 덤은 독립, 먼저 전진하면 예약 취소", "fn": t475_legs_distance},
		{"id": "T107", "name": "팔: 스친 뒤 예비 동작 셋이 길어진다, 고리와 타격의 시각, 다른 부위는 걸지 않음, 난수 차례", "fn": t107_arm_slow},
		{"id": "T108", "name": "다리: 다음 패리의 덤 세 갈래, 사슬, 글, 날별 표", "fn": t108_legs_bonus},
		{"id": "T109", "name": "머리: 큰 공격 뒤에만 열림, 무너짐, 모자, 효과 글의 횟수", "fn": t109_head_open},
		{"id": "T110", "name": "의뢰 채점 불변: 첫 피·깃털·다리만·티 안 나게 지기가 효과 칸에 흔들리지 않는다", "fn": t110_commission_scoring},
		{"id": "T111", "name": "연습 화면: 반격 실험 토글이 없다, 버튼의 사본이 상대의 부위별 반격을 그대로 싣는다, 베기만, 빈틈의 날과 단이 남는다", "fn": t111_practice_screen},
		{"id": "T200", "name": "조준 미리보기를 걷음: 꼬리표 노드 없음, 효과를 싣든 벗기든 조준 글이 같다(막은 뒤·멀리·런지·밀착 엉킴), 미리 셈하는 함수 없음", "fn": t200_no_forecast},
		{"id": "T202", "name": "화면의 글: 도움말 한 항목과 머리 글이 효과 유무로 갈린다, 효과 글의 글꼴이 글자를 갖는다(없으면 숫자 꼴), 처음 화면 도움말이 패널에 든다", "fn": t202_screen_text},
		{"id": "T203", "name": "모든 상대에 켠다: 상대 파일마다 부위별 반격(아고스티노만 사본), 두 파일은 head_big_only 밖이 같다, 사본이 효과를 잃지 않는다, 옛 규칙 사본은 비운다, 하루·연습 화면의 상대", "fn": t203_every_opponent},
		{"id": "T204", "name": "다른 규칙과 만날 때: 헛손질·뛰어들기·단·대련·밀착·치고 빠지기(결정 905)", "fn": t204_other_rules},
		{"id": "T205", "name": "의뢰 채점 불변을 모든 의뢰로: 봇 셋 x 씨앗 둘의 점수·설명 줄이 효과 칸을 지운 기록과 같다", "fn": t205_all_commissions},
		{"id": "T206", "name": "아고스티노의 예외: 패리한 마지막 박 뒤에 머리가 열린다, 쥐면 닫힌다, 큰 공격은 시간 창이 없다, 바르톨로는 원본 규칙, 팔·다리는 같다, 글", "fn": t206_agostino_exception},
		{"id": "T207", "name": "칼이 지나간 자리: 칼끝을 따라 자라고 얼고 옅어진다(헛손질은 흰 점선, 끊김은 곧바로 지움, 다시 put·setup·끌어당김)", "fn": t207_trail},
	]


func cleanup() -> void:
	_h.cleanup()
	_h = null
	_f = null
	_tree = null


# ================================================================ 도우미

func _result(errs: Array[String]) -> String:
	return "OK" if errs.is_empty() else " / ".join(errs.slice(0, 8))


func _rules() -> DuelRules:
	return load(RULES_PATH) as DuelRules


func _zero_effects() -> PartEffectData:
	var fx := PartEffectData.new()
	fx.arm_slow_tells = 0
	fx.arm_tell_multiplier = 0.0
	fx.legs_parry_charges = 0
	fx.legs_parry_opening_bonus = 0.0
	fx.legs_open_time_bonus = 0.0
	fx.arm_windup_extra = 0.0
	fx.legs_windup_extra = 0.0
	fx.head_windup_extra = 0.0
	fx.hand_windup_extra = 0.0
	fx.head_big_only = false
	fx.head_exposed_time = 0.0
	return fx


## 기록의 한 줄을 글로 바꾼다. 자원은 이름으로 줄여 사본이 달라도 견줄 수 있게 한다.
func _line(ev: Dictionary) -> String:
	var parts: PackedStringArray = []
	for key in ev:
		var value: Variant = ev[key]
		if value is AttackData:
			value = "A(%s,%s,%s)" % [value.attack_name, value.direction, value.tell_time]
		parts.append("%s=%s" % [key, str(value)])
	return ",".join(parts)


func _bot_configs() -> Array[Dictionary]:
	var low := [DT.Direction.CENTER, DT.Height.LOW]
	var arm := [DT.Direction.LEFT, DT.Height.MID]
	var head := [DT.Direction.CENTER, DT.Height.HIGH]
	var parry_every_other := func(_atk: AttackData, index: int) -> StringName:
		return &"parry" if index % 2 == 0 else &"hold"
	var low_counter := func(ev: Dictionary) -> Variant:
		return low if float(ev["recovery"]) > 0.0 else null
	var arm_counter := func(ev: Dictionary) -> Variant:
		return arm if float(ev["recovery"]) > 0.0 else null
	return [
		Bot.first_blood_cfg(),
		{"guard_fn": parry_every_other, "counter_fn": low_counter, "finisher": head},
		{"guard_fn": parry_every_other, "counter_fn": arm_counter, "finisher": AIM_CENTER_MID},
		{"lunge": {"height": DT.Height.MID}},
	]


func _run_lines(opponent: OpponentData, cfg: Dictionary, seed_value: int) -> PackedStringArray:
	var rng := RandomNumberGenerator.new()
	rng.seed = seed_value
	var core := DuelCore.new()
	core.setup(_rules(), load(WEAPON_PATH) as WeaponData, opponent, rng, [], false)
	var bot := Bot.new(core, cfg)
	while not core.ended and core.time < RUN_SECONDS:
		core.tick(DELTA)
		bot.update()
	var lines: PackedStringArray = []
	for ev in core.record.events:
		lines.append(_line(ev))
	return lines


# ================================================================ T104

func t104_old_rule_unchanged() -> String:
	var errs: Array[String] = []
	var zero := _zero_effects()
	var configs := _bot_configs()
	var runs := 0
	for path in OPPONENT_PATHS:
		var plain := (load(path) as OpponentData).with_part_effects(null)
		var carried := plain.with_part_effects(zero)
		for ci in configs.size():
			for seed_value in SIM_SEEDS:
				var a := _run_lines(plain, configs[ci], seed_value)
				var b := _run_lines(carried, configs[ci], seed_value)
				runs += 1
				if a.size() != b.size():
					errs.append("%s 봇%d 씨앗%d: 이벤트 수 %d != %d" % [path.get_file(), ci, seed_value, a.size(), b.size()])
					continue
				for i in a.size():
					if a[i] != b[i]:
						errs.append("%s 봇%d 씨앗%d: %d번째 줄이 다르다 %s | %s" % [path.get_file(), ci, seed_value, i, a[i], b[i]])
						break
				if a.size() < 8:
					errs.append("%s 봇%d 씨앗%d: 이벤트가 %d줄뿐이라 견줄 것이 없다" % [path.get_file(), ci, seed_value, a.size()])
	# 몸통을 노린 예비는 새 규칙을 켜도 같다. 다리는 +legs_windup_extra, 바닥 0.05초.
	var fx := load(EFFECTS_PATH) as PartEffectData
	if fx == null:
		errs.append("data/part_effects.tres를 읽지 못했다")
		return _result(errs)
	var base := (load(OPPONENT_PATHS[0]) as OpponentData).with_part_effects(null)
	var old_core := _h._make_core(base, 1, [], false)
	var new_core := _h._make_core(base.with_part_effects(fx), 1, [], false)
	var floor_fx := fx.duplicate() as PartEffectData
	floor_fx.arm_windup_extra = -1.0
	var floor_core := _h._make_core(base.with_part_effects(floor_fx), 1, [], false)
	for dist in [DT.Distance.FAR, DT.Distance.ENGAGE, DT.Distance.CLOSE]:
		old_core.distance = dist
		new_core.distance = dist
		floor_core.distance = dist
		for direction in [DT.Direction.LEFT, DT.Direction.CENTER, DT.Direction.RIGHT]:
			for height in [DT.Height.HIGH, DT.Height.MID, DT.Height.LOW]:
				var part := DuelCore.aim_part(direction, height, base.sword_side, false)
				var old_windup := old_core.attack_windup(direction, height)
				var new_windup := new_core.attack_windup(direction, height)
				var where := "간격%d 방향%d 높이%d" % [dist, direction, height]
				if old_windup != old_core.weapon.windup_for(direction, height, dist):
					errs.append("%s: 빈 상대의 예비가 무기 값과 다르다" % where)
				match part:
					DT.Part.TORSO:
						if new_windup != old_windup:
							errs.append("%s: 몸통의 예비가 새 규칙에서 달라졌다 %f != %f" % [where, old_windup, new_windup])
					DT.Part.LEGS:
						if absf(new_windup - (old_windup + fx.legs_windup_extra)) > 1e-9:
							errs.append("%s: 다리의 예비가 +%f가 아니다 %f -> %f" % [where, fx.legs_windup_extra, old_windup, new_windup])
					DT.Part.SWORD_ARM:
						var floored := floor_core.attack_windup(direction, height)
						if absf(floored - PartEffectData.MIN_WINDUP) > 1e-9:
							errs.append("%s: 팔의 예비가 바닥 0.05초로 잘리지 않았다 %f" % [where, floored])
	if runs != OPPONENT_PATHS.size() * configs.size() * SIM_SEEDS.size():
		errs.append("견준 판의 수가 맞지 않는다 %d" % runs)
	return _result(errs)


func _cut_opp(guards: bool, big := false, posture := -1) -> OpponentData:
	var o: OpponentData = _h._make_opp("cut", false, posture)
	o.guards_head = guards
	o.graze_head = 2
	if big:
		var atk := o.attacks[0].duplicate() as AttackData
		atk.is_big = true
		atk.recovery_time = 1.6
		var only: Array[AttackData] = [atk]
		o.attacks = only
	return o


func _spawn_duel(opp: OpponentData, weapon: WeaponData = null) -> Node:
	var commission := Commission.new()
	commission.client_name = "테스트"
	commission.dialogue = "테스트용 사연"
	commission.opponent = opp
	var duel: Node = (load(DUEL_PATH) as PackedScene).instantiate()
	duel.set("commission", commission)
	duel.set("test_weapon", weapon if weapon != null else _h._weapon())
	duel.set("mouse_aim_enabled", false)
	duel.set("rng_seed", 1)
	_tree.root.add_child(duel)
	return duel


## 막은 뒤 after초에 멈춘 장면. 상대의 첫 타격을 막고 막기를 뗀 채 시계를 세운다.
func _blocked_duel(opp: OpponentData, after := 0.25) -> Node:
	var duel := _spawn_duel(opp)
	var core: DuelCore = duel.get("core")
	var guard := 0
	while core.brain.state != DT.OpponentState.TELL and guard < 600:
		duel.call("advance", DELTA)
		guard += 1
	core.set_aim(opp.attacks[0].direction, DT.Height.MID)
	core.set_guard(true)
	while core.record.of_type(DuelRecord.STRIKE).is_empty() and guard < 1200:
		duel.call("advance", DELTA)
		guard += 1
	core.set_guard(false)
	duel.call("advance", maxf(core.brain.state_start + after - core.time, 0.0))
	return duel


func _idle_opp(complacent: float, approach: float) -> OpponentData:
	var o: OpponentData = _h._make_opp("thrust")
	o.guards_head = true
	o.idle_time_min = 1000.0
	o.idle_time_max = 1000.0
	o.approach_delay = approach
	o.complacent_time = complacent
	o.complacent_limit = 0
	return o


func _lunge_weapon(bind := 0.0) -> WeaponData:
	var w: WeaponData = _h._weapon(bind, 3.0, 0.45)
	w.lunge_windup = 0.5
	w.lunge_recover = 0.45
	return w


## 시계를 세운 채 조준 셋(몸통·칼 든 팔·머리)을 차례로 옮기며 조준 글을 모은다.
func _aim_texts(duel: Node) -> Array[String]:
	var core: DuelCore = duel.get("core")
	var texts: Array[String] = []
	for aim in [[DT.Direction.CENTER, DT.Height.MID], [core.opponent_data.sword_side, DT.Height.MID], [DT.Direction.CENTER, DT.Height.HIGH]]:
		core.set_aim(aim[0], aim[1])
		duel.call("advance", 0.0)
		texts.append((duel.get_node("HUD").get("_aim_label") as Label).text)
	return texts


## 효과를 실은 판과 벗긴 판을 만들고 (가) 꼬리표 노드가 없고 (나) 조준 글이 글자까지 같음을 본다.
func _compare_aim(errs: Array[String], label: String, build: Callable) -> void:
	var fx := load(EFFECTS_PATH) as PartEffectData
	var with_fx: Node = build.call(fx)
	var without: Node = build.call(null)
	if with_fx.get_node_or_null("OpponentView/" + "Forecast" + "Tag") != null:
		errs.append("[%s] 꼬리표 노드가 남았다" % label)
	var a := _aim_texts(with_fx)
	var b := _aim_texts(without)
	if a != b:
		errs.append("[%s] 조준 글이 다르다: %s / %s" % [label, str(a), str(b)])
	with_fx.free()
	without.free()


func t200_no_forecast() -> String:
	var errs: Array[String] = []
	_compare_aim(errs, "막은 뒤 +0.15초", func(fx: Variant) -> Node:
		return _blocked_duel(_cut_opp(true).with_part_effects(fx), 0.15))
	_compare_aim(errs, "멀리", func(fx: Variant) -> Node:
		var opp := _cut_opp(true).with_part_effects(fx)
		opp.approach_delay = 1000.0
		opp.idle_time_min = 1000.0
		opp.idle_time_max = 1000.0
		var duel := _spawn_duel(opp)
		(duel.get("core") as DuelCore).step(-1)
		duel.call("advance", 0.6)
		return duel)
	_compare_aim(errs, "런지(방심)", func(fx: Variant) -> Node:
		var duel := _spawn_duel(_idle_opp(0.3, 1000.0).with_part_effects(fx), _lunge_weapon())
		var core: DuelCore = duel.get("core")
		core.step(-1)
		var guard := 0
		while not core.is_lunge_now() and guard < 300:
			duel.call("advance", DELTA)
			guard += 1
		return duel)
	_compare_aim(errs, "밀착 엉킴 0.9", func(fx: Variant) -> Node:
		var duel := _spawn_duel(_idle_opp(1000.0, 1000.0).with_part_effects(fx), _h._weapon(2.5, 3.0, 0.45))
		var core: DuelCore = duel.get("core")
		core.distance = DT.Distance.CLOSE
		core._refresh_approach(0.0)
		core._refresh_bind()
		var guard := 0
		while core.bind_gauge() < 0.9 and not core.ended and guard < 600:
			duel.call("advance", DELTA)
			guard += 1
		return duel)
	if DuelCore.new().has_method("attack_" + "forecast"):
		errs.append("DuelCore에 미리 셈하는 함수가 남았다")
	return _result(errs)


# ================================================================ T202 화면의 글(결정 906)

const HELP_ARM := "팔을 스치면 상대의 다음 공격이 느려진다"
const HEAD_NEW := "머리는 큰 공격 뒤 잠깐만 닿는다"
const HEAD_OLD := "머리는 패리했거나 큰 공격 뒤에만 닿는다"
const DODGE_NEW := "머리를 피했다 — 큰 공격 뒤 잠깐만 닿는다"
const DODGE_OLD := "머리를 피했다 — 패리했거나 큰 공격 뒤에만 닿는다"


func _dodge_line(opp: OpponentData) -> String:
	var duel := _spawn_duel(opp)
	duel.call("advance", 0.0)
	var ev := {"type": DuelRecord.ATTACK, "part": DT.Part.HEAD, "result": DT.AttackResult.BLOCKED, "dodged": true}
	var text := str(duel.get_node("HUD").call("_describe", ev))
	duel.free()
	return text


func t202_screen_text() -> String:
	var errs: Array[String] = []
	var fx := _fx()
	var weapon := load(WEAPON_PATH) as WeaponData
	var plain := (load(OPPONENT_PATHS[0]) as OpponentData).with_part_effects(null)
	var carried := plain.with_part_effects(fx)

	# (가) 도움말: 새 한 항목과 새 머리 글, 옛 글은 없다. 벗긴 사본은 지금 글 그대로다.
	var with_text := DuelHud.help_text(carried, false, false, weapon)
	for need in [HELP_ARM, HEAD_NEW, "손을 스치면", "멀리 물러났을 때", "다음 패리", "2칸: 머리"]:
		if not with_text.contains(need):
			errs.append("[가] 효과를 실은 도움말에 '%s'가 없다" % need.strip_edges())
	for ban in ["반격 실험", "패리했거나"]:
		if with_text.contains(ban):
			errs.append("[가] 효과를 실은 도움말에 '%s'가 남았다" % ban)
	var plain_text := DuelHud.help_text(plain, false, false, weapon)
	for hidden in [DuelHud.help_text(carried, false, true, weapon),
			DuelHud.help_text(load("res://data/opponents/opponent_09.tres"), false, false, weapon)]:
		if hidden.contains("손을 스치면") or hidden.contains("칼 든 손"):
			errs.append("손이 가려진 상대에게 손을 권한다")
	if plain_text.contains(HELP_ARM) or plain_text.contains("반격 실험") or not plain_text.contains(HEAD_OLD) or plain_text.contains(HEAD_NEW):
		errs.append("[가] 벗긴 사본의 도움말이 지금 글과 다르다")
	var off_text := DuelHud.help_text(plain.with_part_effects(_zero_effects()), false, false, weapon)
	if not off_text.contains(HEAD_OLD) or off_text.contains(HEAD_NEW):
		errs.append("[가] head_big_only가 꺼진 사본의 머리 글이 옛 글이 아니다")

	# (나) 머리를 피한 ATTACK의 글이 같은 갈래를 따른다.
	var cut := _cut_opp(true)
	if _dodge_line(cut.with_part_effects(fx)) != DODGE_NEW:
		errs.append("[나] 효과를 실은 판의 피함 글이 새 글이 아니다")
	if _dodge_line(cut) != DODGE_OLD:
		errs.append("[나] 벗긴 판의 피함 글이 옛 글이 아니다")
	if _dodge_line(cut.with_part_effects(_zero_effects())) != DODGE_OLD:
		errs.append("[나] head_big_only가 꺼진 판의 피함 글이 옛 글이 아니다")

	# (다) 효과 글의 글꼴이 글자를 다 갖는다. 갖지 않는 글꼴이면 숫자 꼴이다.
	var duel := _spawn_duel(cut.with_part_effects(fx))
	var core: DuelCore = duel.get("core")
	core.brain.slow_tells_left = fx.arm_slow_tells
	core.brain.parry_charges = 1
	core.brain.hand_recovery = fx.hand_min_recovery
	core.approach_delay_bonus = fx.legs_approach_delay
	var label := duel.get_node("HUD").find_child("EffectLabel", true, false) as Label
	var font := label.get_theme_font(&"font") if label != null else null
	if font == null:
		errs.append("[다] 효과 글의 글꼴을 읽지 못했다")
	else:
		var shown := DuelHud.effect_text(core, font)
		var size := font.get_multiline_string_size(shown, HORIZONTAL_ALIGNMENT_LEFT, -1, label.get_theme_font_size("font_size"))
		if size.x > DuelHud.EFFECT_RECT.size.x or size.y > DuelHud.EFFECT_RECT.size.y or shown.count("\n") != 1:
			errs.append("동시 효과 글이 두 줄 영역을 넘는다 %s" % str(size))
		for i in shown.length():
			if shown[i] != "\n" and not font.has_char(shown.unicode_at(i)):
				errs.append("[다] 효과 글의 글꼴에 '%s'가 없다" % shown[i])
		var bare := DuelHud.effect_text(core, FontFile.new())
		if bare.contains("●") or bare.contains("◆") or not bare.contains("팔 둔함 ×%d" % fx.arm_slow_tells):
			errs.append("[다] 글꼴에 점이 없을 때 숫자 꼴이 아니다: %s" % bare.replace("\n", "\n"))
	duel.free()

	# (라) 처음 화면 도움말에 F1 디버그 줄이 없다. 넘침은 UI 찍기의 helpfit이 쪽마다 본다(계획 063).
	var groups := Title.help_groups_for(carried, weapon)
	for group in groups:
		if group.contains(DuelHud.HELP_DEBUG.trim_prefix(" · ")):
			errs.append("[라] 처음 화면 도움말에 F1 디버그 줄이 남았다: %s" % group)
	return _result(errs)


# ================================================================ T107~T109 (부위 보상)

const HOLD := &"hold"
const PARRY := &"parry"


func _fx() -> PartEffectData:
	return load(EFFECTS_PATH) as PartEffectData


## 막기(또는 패리)로 받고 setup을 돌린 판. 예비 동작이 시작될 때마다 roll(0 이상이면)을 굴림 값으로 넣는다.
## 마지막 타격(next_strike < 0)이 나올 때까지 돌리고 그 지점의 코어와 이벤트들을 돌려준다.
func _until_final_strike(opp: OpponentData, mode: StringName, has_hat := false, roll := -1.0, setup := Callable()) -> Dictionary:
	var core: DuelCore = _h._make_core(opp, 1, [], has_hat)
	if setup.is_valid():
		setup.call(core)
	var guard := func(_atk: AttackData, _i: int) -> StringName: return mode
	var bot := Bot.new(core, {"guard_fn": guard})
	var tells: Array[Dictionary] = []
	# 람다가 core를 붙잡아 순환 참조가 생기므로 끝나면 끊는다.
	var on_tell := func(ev: Dictionary) -> void:
		if ev["type"] == DuelRecord.TELL_START:
			tells.append(ev)
			if roll >= 0.0:
				core.brain.opening_roll = roll
	core.event.connect(on_tell)
	var strike: Dictionary = {}
	while not core.ended and core.time < 20.0 and strike.is_empty():
		core.tick(DELTA)
		bot.update()
		for ev in core.record.of_type(DuelRecord.STRIKE):
			if float(ev["next_strike"]) < 0.0:
				strike = ev
				break
	core.event.disconnect(on_tell)
	return {"core": core, "strike": strike, "tells": tells}


## until_final_strike의 판에서 타격 d초 뒤에 조준대로 누르고 그 공격의 ATTACK 이벤트를 돌려준다(없으면 빈 사전).
func _press_after(run: Dictionary, direction: int, height: int, d: float) -> Dictionary:
	var core: DuelCore = run["core"]
	var strike: Dictionary = run["strike"]
	var at := float(strike["t"]) + d + EPS
	if at > core.time:
		core.tick(at - core.time)
	core.set_aim(direction, height)
	core.press_attack()
	var guard := 0
	while core.record.of_type(DuelRecord.ATTACK).is_empty() and not core.ended and guard < 600:
		core.tick(DELTA)
		guard += 1
	var found := core.record.of_type(DuelRecord.ATTACK)
	return found[found.size() - 1] if not found.is_empty() else {}


## 첫 자세가 가리키는 두 부위. 데이터에 적힌 비트 수치와 독립적으로 검사한다.
func _expected_parts(atk: AttackData, h: int) -> int:
	var torso := 1 << DT.Part.TORSO
	var arm := 1 << DT.Part.SWORD_ARM
	var legs := 1 << DT.Part.LEGS
	# 세 번 베기도 머리가 열리는 큰 공격이다. 높이가 없는 큰 베기만 별도 행이다.
	if h == -1:
		return torso | legs
	match atk.direction:
		DT.Direction.LEFT:
			return (torso | arm) if h == DT.Height.HIGH else (arm | legs)
		DT.Direction.RIGHT:
			return (arm | legs) if h == DT.Height.HIGH else (torso | legs)
	return (torso | arm) if h == DT.Height.MID else (arm | legs)


func t476_pose_table() -> String:
	var base := load(OPPONENT_PATHS[0]) as OpponentData
	var errs: Array[String] = []
	var checked: Array[AttackData] = []
	for tier in base.tier_count():
		var opp := base.at_tier(tier)
		var roots := opp.attacks.duplicate()
		for habit in opp.habits:
			if habit.response != null:
				roots.append(habit.response)
		for root: AttackData in roots:
			for atk: AttackData in [root] + root.variants:
				if checked.has(atk):
					continue
				checked.append(atk)
				for h: int in ([-1] if atk.heights.is_empty() else atk.heights):
					_check_pose(opp, tier, atk, h, errs)
	return _result(errs)


func _check_pose(opp: OpponentData, tier: int, atk: AttackData, h: int, errs: Array[String]) -> void:
	var solo := atk.duplicate() as AttackData
	solo.variants = []
	if h >= 0:
		solo.heights = [h]
	var expected := _expected_parts(atk, h)
	if opp.pose_parts(atk, h) != expected:
		errs.append("%d단 %s 기본 표" % [tier + 1, atk.attack_name])
	if atk.is_big:
		expected = expected & DuelCore.QUICK_PARTS
		if expected == DuelCore.QUICK_PARTS:
			expected = 1 << (DT.Part.TORSO if h == DT.Height.LOW else DT.Part.LEGS)
	for s in [1, 37]:
		var core: DuelCore = _h._make_core(opp.drill(solo).with_opening(1.0), s, [], false)
		var b := core.brain
		core.distance = DT.Distance.ENGAGE
		b.start_tell(core.time, false)
		core.tick(DELTA if s == 1 else 0.05)
		if opp.opening_stage() > 0:
			expected = core.counter_parts()
		for i in b.pattern_count():
			if core.counter_parts() != expected or b.state != DT.OpponentState.TELL:
				errs.append("%d단 %s 높이 %d의 %d타 예고" % [tier + 1, atk.attack_name, h, i + 1])
			# 첫 타를 패리해도 마지막이 일반 막기라면 확대되지 않는다.
			var early := i < atk.chain.size()
			core.time = b.state_end
			b.resolve_strike(core.time, DT.StrikeResult.PARRIED if early else DT.StrikeResult.BLOCKED)
		if b.state == DT.OpponentState.RECOVERY:
			if (core.counter_parts() & ~(1 << DT.Part.HEAD)) != expected or b.parried_open:
				errs.append("%s 회수에 첫 자세가 바뀜" % atk.attack_name)
		elif atk.recovery_time > 0.0 or core.counter_parts() != 0:
			errs.append("%s 회수 종료" % atk.attack_name)
		b.start_idle(b.state_end)
		if core.counter_parts() != 0:
			errs.append("대기에 반격 표시가 남음")


func t477_pose_contacts() -> String:
	var errs: Array[String] = []
	var opp := load(OPPONENT_PATHS[0]) as OpponentData
	var left := opp.attacks.filter(func(a: AttackData) -> bool: return a.direction == DT.Direction.LEFT and a.chain.is_empty())[0] as AttackData
	var cut := left.duplicate() as AttackData
	var drill := opp.drill(cut).with_opening(1.0)
	for high in [true, false]:
		cut.heights = [DT.Height.HIGH if high else DT.Height.MID]
		var run := _until_final_strike(drill, HOLD)
		var core: DuelCore = run["core"]
		var before := core.brain.posture
		var ev := _press_after(run, DT.Direction.CENTER, DT.Height.MID, 0.15)
		if high:
			if ev.get("result") != DT.AttackResult.GRAZE or ev.has("part_guarded"):
				errs.append("왼쪽 상단 뒤 몸통")
		elif not ev.get("part_guarded", false) or ev.get("result") != DT.AttackResult.BLOCKED or ev.has("effect") \
				or core.brain.posture != before or ev.get("posture_gain") != 0 or core.brain.state != DT.OpponentState.IDLE:
			errs.append("왼쪽 중단 뒤 몸통은 자세 변화 없이 막혀야 함")
	var leg := _press_after(_until_final_strike(drill, HOLD), DT.Direction.CENTER, DT.Height.LOW, 0.15)
	if leg.get("result") != DT.AttackResult.GRAZE or leg.get("part") != DT.Part.LEGS:
		errs.append("왼쪽 중단 뒤 다리")
	for hat in [false, true]:
		var parry := _until_final_strike(drill, PARRY, hat)
		var c: DuelCore = parry["core"]
		var top := DT.Part.HAT if hat else DT.Part.SWORD_HAND
		var expanded := (1 << DT.Part.SWORD_ARM) | (1 << DT.Part.LEGS) | (1 << top)
		if c.counter_parts() != expanded:
			errs.append("패리 확대와 모자 교체")
		c.brain.on_grazed(c.time, c.brain.posture)
		var finish := (1 << DT.Part.TORSO) | (1 << (DT.Part.HAT if hat else DT.Part.LEGS))
		if c.counter_parts() != finish:
			errs.append("무너짐의 조준 부위")
	var thrust := opp.attacks.filter(func(a: AttackData) -> bool: return a.direction == DT.Direction.CENTER and a.chain.is_empty())[0] as AttackData
	var hand := _until_final_strike(opp.drill(thrust), HOLD, false, 0.99, func(c: DuelCore) -> void: c.brain.hand_recovery = 0.55)
	var opened: DuelCore = hand["core"]
	if not is_equal_approx(float(hand["strike"]["recovery"]), 0.55) or opened.counter_parts() != opened.brain.pose_openings():
		errs.append("손이 보장한 틈이 패리처럼 열림")
	# 누른 시점에 섣부른 공격이어도 닿을 때 가린 부위면 자세를 회복시키지 않는다.
	for buffered in [false, true]:
		var early: DuelCore = _h._make_core(drill, 1, [], false)
		early.distance = DT.Distance.ENGAGE
		early.brain.posture -= 1
		early.brain.start_tell(early.time, false)
		early.set_aim(DT.Direction.CENTER, DT.Height.MID)
		if buffered:
			early.player_state = DT.PlayerState.RECOVER
			early.player_state_end = early.time + 0.05
		early.press_attack()
		early.tick(0.06)
		if buffered and early.input_buffer_counts["used"] != 1:
			errs.append("선입력으로 나가지 않음")
		early.brain.resolve_strike(early.time, DT.StrikeResult.BLOCKED)
		early.tick(0.25)
		var hits := early.record.of_type(DuelRecord.ATTACK)
		if hits.is_empty() or not hits[0].get("part_guarded", false) or not hits[0]["rash"] or hits[0]["posture_gain"] != 0:
			errs.append("예고 중 누른 공격의 접촉 판정 (선입력 %s)" % buffered)
	return _result(errs)


## 최종 회수를 보기 전에 첫 예고만으로 반격을 고른다. 기본 봇의 조준은 건드리지 않는다.
func _read_pose_run(job: Commission, seed_value: int, fixed: bool) -> DuelCore:
	var hat := job.opponent_wears_hat
	var opp := job.fit_opponent(job.opponent)
	var c: DuelCore = _h._make_core(opp, seed_value, job.conditions, hat)
	var aim := [DT.Direction.CENTER, DT.Height.MID]
	var read := func(ev: Dictionary) -> void:
		if ev["type"] == DuelRecord.TELL_START and c.brain.step_index == 0:
			var torso := c.counter_parts() & (1 << DT.Part.TORSO)
			aim[1] = DT.Height.MID if fixed or torso else DT.Height.LOW
	c.event.connect(read)
	var guard := func(_atk: AttackData, _i: int) -> StringName: return HOLD
	var counter := func(ev: Dictionary) -> Variant: return aim.duplicate() if ev["recovery"] > 0.0 else null
	var finish := [opp.sword_side, DT.Height.HIGH] if hat else AIM_CENTER_MID
	var bot := Bot.new(c, {"guard_fn": guard, "step_fn": guard, "counter_fn": counter,
			"counter_delay": 0.15, "finisher": finish, "want_distance": DT.Distance.ENGAGE})
	while not c.ended and c.time < c.rules.time_limit + 1.0:
		c.tick(DELTA)
		bot.update()
	c.event.disconnect(read)
	return c


func t478_read_pose() -> String:
	var errs: Array[String] = []
	for path in [FIRST_BLOOD_PATH, FEATHER_PATH]:
		var job := load(path) as Commission
		var saw_closed := false
		for s in SIM_SEEDS:
			var fixed := _read_pose_run(job, s, true)
			var read := _read_pose_run(job, s, false)
			# 몸통이 매번 열리는 씨앗에서는 두 방식이 똑같이 끝난다.
			var blocked := fixed.record.of_type(DuelRecord.ATTACK).any(func(ev: Dictionary) -> bool: return ev.get("part_guarded", false))
			saw_closed = saw_closed or blocked
			if job.evaluate(read.record) != 100 or (blocked and read.time >= fixed.time) or (not blocked and read.time != fixed.time):
				errs.append("%s 씨앗 %d의 점수와 시간" % [path, s])
			var switched := false
			for ev in read.record.of_type(DuelRecord.ATTACK):
				if ev.get("part_guarded", false):
					errs.append("예고에서 고른 부위가 막힘")
				if ev["part"] == DT.Part.LEGS and ev["result"] == DT.AttackResult.GRAZE:
					switched = true
			if switched != blocked:
				errs.append("몸통이 닫힐 때만 다리로 바꿔야 함")
		if not saw_closed:
			errs.append("고정 몸통이 막히는 판이 없음")
	return _result(errs)


# 검술별 고유 동작의 상·중·하. 표 파일을 읽지 않고 계획 127의 기대 부위를 대조한다.
const SIGNATURE_PARTS := {
	"휩쓸기": "BCA",
	"뛰어드는 찌르기": "CBA",
	"층층 찌르기": "ABC",
	"엇박 찌르기": "ABA",
	"속임 베기": "ACB",
	"치고 빠지기": "BCC",
	"송곳 가림": "CAB",
	"돌진": "CTD",
	"빌린 손": "BAC",
	"가면 놀이": "AAB",
	"교본대로": "BAA",
	"문답": "ACC",
	"길목 지키기": "CBB",
	"끝 보기": "BCB",
	"합 세기": "AAC",
	"자리 잡기": "CCB",
	"뱃전 밀기": "BBA"
}
const PART_PAIRS := {"A": 12, "B": 40, "C": 36, "T": 4, "D": 32}


var _final_moves := 0
var _final_changes := 0
var _final_choices := 0


func t479_roster() -> String:
	_final_moves = 0
	_final_changes = 0
	_final_choices = 0
	var errs: Array[String] = []
	var styles := {}
	var count := 0
	for path in _opponent_files():
		var base := load(path) as OpponentData
		if styles.has(base.style_name) or not base.uses_pose_openings() or base.flat().uses_pose_openings():
			errs.append("검술 표 중복·누락 또는 높이 끄기 실패: " + path)
		styles[base.style_name] = true
		if path != OPPONENT_PATHS[0] and not SIGNATURE_PARTS.has(base.style_name):
			errs.append("고유 동작 기대값 누락: " + path)
			continue
		for tier in base.tier_count():
			var opp := base.at_tier(tier)
			if tier > 0:
				var day := base.tiers[tier - 1].from_day
				if base.for_day(day).tier_index != tier or base.for_day(day - 1).tier_index != tier - 1:
					errs.append("%s %d일 승급 경계" % [path, day])
			var roots := opp.attacks.duplicate()
			for habit in opp.habits:
				if habit.response != null:
					roots.append(habit.response)
			for root: AttackData in roots:
				for atk: AttackData in [root] + root.variants:
					for h: int in ([-1] if atk.heights.is_empty() else atk.heights):
						var tag := "%s %d단 %s 높이 %d" % [opp.display_name, tier + 1, atk.attack_name, h]
						if atk.signature and h >= 0 and path != OPPONENT_PATHS[0]:
							var code := String(SIGNATURE_PARTS[base.style_name])[h]
							if opp.pose_parts(atk, h) != PART_PAIRS[code]:
								errs.append(tag + " 고유 동작의 부위가 다름")
						_check_roster_move(opp, atk, h, tag, errs)
						count += 1
	print("  INFO T479 최후반 일반 반격 %d회 중 막은 칸 이동 %d회, 중·후반 기본 선택과 달라짐 %d회" % [_final_choices, _final_moves, _final_changes])
	if _final_changes == 0 or _final_moves == 0:
		errs.append("최후반의 반대 칸 우선이 쓰이지 않음")
	if styles.size() != 18 or OpponentData.POSE_TABLE.styles.size() != 17:
		errs.append("검술 수가 다름")
	print("  INFO T479 검술 %d개 · 단별 첫 자세 %d개 · 모자 유무와 일반 막기·패리" % [styles.size(), count])
	return _result(errs)


func _check_roster_move(opp: OpponentData, atk: AttackData, h: int, tag: String, errs: Array[String]) -> void:
	var solo := atk.duplicate() as AttackData
	solo.variants = []
	if h >= 0:
		solo.heights = [h]
	var drill := opp.drill(solo).with_opening(1.0)
	var basic := opp.pose_parts(atk, h)
	if drill.tier_index != opp.tier_index:
		errs.append(tag + " 연습 사본에서 단이 바뀜")
	if basic == 0 or (basic & ~DuelCore.BASIC_PARTS):
		errs.append(tag + " 기본 부위 누락 또는 범위 오류")
		return
	for hat in [false, true]:
		for parry in [false, true]:
			var c := DuelCore.new()
			var rng := RandomNumberGenerator.new()
			rng.seed = 1 if parry else 17
			c.setup(preload(RULES_PATH), preload(WEAPON_PATH), drill, rng, [], hat)
			var b := c.brain
			c._set_distance(DT.Distance.ENGAGE, "test")
			b.start_tell(c.time, false)
			var preview := c.counter_parts()
			var stage := opp.opening_stage()
			if not (preview & DuelCore.QUICK_PARTS) and not (stage == 3 and atk.recovery_time >= 1.2 and preview == 1 << DT.Part.SWORD_ARM):
				errs.append(tag + " 빠른 반격이 없음")
			if stage == 3 and not hat and not parry and atk.recovery_time > 0.0:
				var guard := b.last_guard_cell()
				var guard_part := DuelCore.aim_part(guard.x, guard.y, opp.sword_side, false, opp.aim_table)
				_final_choices += 1
				if atk.cover_columns.has(guard.x) or not (preview & (1 << guard_part)):
					_final_moves += 1
				var choices := basic & _reachable(c, atk.cover_columns)
				var usual := 1 << (DT.Part.TORSO if h == DT.Height.LOW else DT.Part.LEGS)
				if not (usual & choices):
					usual = choices & DuelCore.QUICK_PARTS
				if usual and usual != preview:
					_final_changes += 1
			# 실제 타격을 거쳐 송곳, 휩쓸기, 속임과 후퇴도 함께 확인한다.
			var sweep := b.is_sweep()
			for i in b.pattern_count():
				if b.state != DT.OpponentState.TELL or c.counter_parts() != preview or b.pose_openings() != basic:
					errs.append(tag + " 연타 중 첫 예고가 달라짐")
					return
				var dir := b.current_attack.direction
				c.set_aim((dir + 1) % 3 if b.current_attack.feint else dir, maxi(0, b.current_height()))
				if parry and (i == 0 if sweep else i == atk.chain.size()):
					c.set_guard(false)
					c.tick(maxf(0.0, b.state_end - c.time - 0.025))
				c.set_guard(true)
				c.tick(b.state_end - c.time + EPS)
			var expanded: bool = parry and not sweep
			if atk.recovery_time == 0.0 and not expanded:
				if b.state != DT.OpponentState.IDLE or c.counter_parts() != 0:
					errs.append(tag + " 무빈틈에 표시가 남음")
				continue
			if b.state != DT.OpponentState.RECOVERY or b.parried_open != expanded or c.spike_live() != (not atk.cover_columns.is_empty()):
				errs.append(tag + " 회수·패리·가림 불일치")
				continue
			var available := _reachable(c, atk.cover_columns)
			var opened := c.counter_parts()
			var head := 1 << DT.Part.HEAD
			var top := available & (1 << (DT.Part.HAT if hat else DT.Part.SWORD_HAND))
			var expected := (DuelCore.BASIC_PARTS if expanded else basic) & available
			if not (expected & DuelCore.QUICK_PARTS):
				expected |= 1 << DT.Part.LEGS
			if expanded:
				expected |= top
			var all_parts := _reachable(c, [])
			var non_head := all_parts & ~head
			var shown := opened & ~head
			var has_head := c.head_open_at(c.time) and (available & head) != 0
			var many := stage == 0 or (stage == 1 and atk.recovery_time >= 1.2)
			var limit := 2 if many else 1
			if expanded:
				limit = 3 if stage <= 1 or (stage == 2 and atk.recovery_time >= 1.2) else 2
				if (shown & top) != top or not (shown & preview):
					errs.append(tag + " 패리로 손·모자 또는 일반 반격을 잃음")
			elif shown != preview:
				errs.append(tag + " 예고와 회수 불일치")
			limit = mini(limit, (3 if expanded else 2) - int(has_head))
			limit = mini(limit, _part_count(non_head) - 1)
			if shown & ~expected or bool(opened & head) != has_head or _part_count(shown) != mini(limit, _part_count(expected)):
				errs.append("%s 단계 %d 후보 %d 실제 %d 한도 %d" % [tag, stage, expected, opened, limit])
			if has_head and opp.part_effects.head_big_only:
				c.time = b.state_start + opp.part_effects.head_exposed_time + EPS
				var later := c.counter_parts()
				if later & head or _part_count(later) > (3 if expanded else 2) or (later & non_head) == non_head:
					errs.append(tag + " 머리 닫힌 뒤 상한")
			b.on_grazed(c.time, b.posture)
			var finish := c.counter_parts()
			if not finish or (finish & ~all_parts) or (finish & non_head) == non_head or _part_count(finish) > 2:
				errs.append(tag + " 무너짐 부위 상한")
			if not (finish & (1 << (DT.Part.HAT if hat else DT.Part.TORSO))):
				errs.append(tag + " 무너짐의 목표 누락")


func t481_guard_timing() -> String:
	var errs: Array[String] = []
	var opp := load(BARTOLO_PATH) as OpponentData
	var cut := opp.attacks[1].duplicate() as AttackData
	cut.heights = [DT.Height.HIGH]
	var drill := opp.drill(cut).with_opening(1.0)
	for lead: float in [1.0, 0.75, 0.19, 0.17]:
		var c: DuelCore = _h._make_core(drill, 1, [], false)
		c.distance = DT.Distance.ENGAGE
		c.set_aim(cut.direction, DT.Height.HIGH)
		if lead > cut.tell_time:
			c.set_guard(true)
			c.brain.hand_recovery = 0.55
		c.tick(0.03)
		c.brain.start_tell(c.time, false)
		if lead <= cut.tell_time:
			c.tick(cut.tell_time - lead)
			c.set_guard(true)
		c.tick(c.brain.state_end - c.time + EPS)
		var ev := c.record.of_type(DuelRecord.STRIKE).back() as Dictionary
		var parry := lead < 0.18
		var held := lead > cut.tell_time
		var gap := cut.recovery_time + (opp.parried_recovery_bonus if parry else 0.0)
		if ev["braced"] != held or (ev["result"] == DT.StrikeResult.PARRIED) != parry or not is_equal_approx(ev["recovery"], 0.0 if held else gap):
			errs.append("막기 %.2f초" % lead)
		if held and (c.brain.hand_recovery <= 0.0 or c.counter_parts()):
			errs.append("버팀에 손 효과를 소진하거나 반격이 열림")
		c.tick(float(ev["recovery"]) + 0.01)
		c.brain.start_tell(c.time, false)
		c.tick(cut.tell_time + EPS)
		if not c.record.of_type(DuelRecord.STRIKE).back()["braced"]:
			errs.append("다음 예고까지 계속 쥐었는데 틈이 열림")
	var auto: DuelCore = _h._make_core(drill, 1, [], false)
	auto.distance = DT.Distance.ENGAGE
	auto.set_aim(cut.direction, DT.Height.HIGH)
	auto.guard_cooldown_end = 0.3
	auto.set_guard(true)
	auto.tick(0.1)
	auto.brain.start_tell(auto.time, false)
	auto.tick(cut.tell_time + EPS)
	if not auto.record.of_type(DuelRecord.STRIKE).back()["braced"]:
		errs.append("자동 막기가 새 누름으로 인정됨")
	var chain := cut.duplicate() as AttackData
	chain.chain = [cut]
	var run := _until_final_strike(opp.drill(chain).with_opening(1.0), &"keep", false, 0.0, func(c: DuelCore) -> void: c.set_guard(true))
	var core: DuelCore = run["core"]
	var strikes := core.record.of_type(DuelRecord.STRIKE)
	if strikes.size() != 2 or strikes[0]["braced"] or not strikes[1]["braced"]:
		errs.append("미리 쥔 연타는 마지막에만 버팀")
	var finish: DuelCore = _h._make_core(drill, 1, [], false)
	finish.distance = DT.Distance.ENGAGE
	finish.brain.on_grazed(finish.time, finish.brain.posture)
	var until := finish.brain.state_end
	finish.set_aim(DT.Direction.CENTER, DT.Height.HIGH)
	finish.press_attack()
	finish.tick(0.72)
	var miss := finish.record.of_type(DuelRecord.ATTACK).back() as Dictionary
	if not miss.get("part_guarded", false) or finish.brain.posture != 0 or finish.brain.state_end != until:
		errs.append("닫힌 머리를 치면 무너짐이 풀림")
	finish.set_aim(DT.Direction.CENTER, DT.Height.MID)
	finish.press_attack()
	finish.tick(0.25)
	if not finish.ended or finish.record.of_type(DuelRecord.ATTACK).back()["result"] != DT.AttackResult.HIT:
		errs.append("무너짐 중 다시 겨눈 몸통이 닿지 않음")
	return _result(errs)


func _part_count(mask: int) -> int:
	var count := 0
	while mask:
		mask &= mask - 1
		count += 1
	return count


func t480_tier_openings() -> String:
	var errs: Array[String] = []
	var base := load(BARTOLO_PATH) as OpponentData
	var stages := [0, 0, 0, 1, 1, 2, 2, 3, 3]
	if base.at_tier(0) != base or base.at_tier(99).tier_index != 8:
		errs.append("1단 또는 마지막 단")
	for tier in stages.size():
		if base.at_tier(tier).opening_stage() != stages[tier]:
			errs.append("바르톨로 %d단 구간" % (tier + 1))
	# 첫 동작은 몸통·다리가 열리는 오른쪽 중단, 끝은 같은 왼쪽에서 높이만 바꾼다.
	var first := base.attacks[2].duplicate() as AttackData
	var last := base.attacks[1].duplicate() as AttackData
	first.heights = [DT.Height.MID]
	first.chain = [last]
	var legs := 1 << DT.Part.LEGS
	var torso := 1 << DT.Part.TORSO
	for high in [true, false]:
		last.heights = [DT.Height.HIGH if high else DT.Height.LOW]
		for tier in [0, 3, 5, 8]:
			var drill := base.at_tier(tier).drill(first).with_opening(1.0)
			var run := _until_final_strike(drill, HOLD)
			var c: DuelCore = run["core"]
			var expected := (torso | legs) if tier == 0 else (legs if high or tier < 8 else torso)
			if c.counter_parts() != expected:
				errs.append("%d단 끝 상단 %s 부위 %d 기대 %d" % [tier + 1, high, c.counter_parts(), expected])
			if tier == 8:
				var hit := _press_after(run, DT.Direction.CENTER, DT.Height.LOW if high else DT.Height.MID, 0.15)
				var miss := _press_after(_until_final_strike(drill, HOLD), DT.Direction.CENTER, DT.Height.MID if high else DT.Height.LOW, 0.15)
				if hit.get("result") != DT.AttackResult.GRAZE or not miss.get("part_guarded", false):
					errs.append("짧은 회수의 열린 곳과 닫힌 곳")
	# 마지막 하단 뒤에는 몸통이 우선이지만 칼 든 쪽만 남기면 그 줄의 다리로 우회한다.
	first.cover_columns = [DT.Direction.CENTER, DT.Direction.RIGHT]
	var covered := _until_final_strike(base.at_tier(8).drill(first).with_opening(1.0), HOLD)
	var guarded: DuelCore = covered["core"]
	if guarded.counter_parts() != legs or not guarded.spike_live():
		errs.append("송곳으로 가린 몸통 대신 다리")
	return _result(errs)


func _reachable(c: DuelCore, blocked: Array) -> int:
	var mask := 0
	for i in 9:
		if not blocked.has(i % 3):
			c.set_aim(i % 3, floori(i / 3.0))
			mask |= 1 << c.current_aim_part()
	return mask


func _plain_cut() -> OpponentData:
	return _cut_opp(true).with_opening(1.0)


## 같은 빈틈에서 부위만 바꿔 실제 공격을 누른다. 다음 공격은 회수 없는 찌르기다.
func _part_trial(direction: int, height: int, fx: PartEffectData, delta: float, state := DT.OpponentState.RECOVERY) -> DuelCore:
	var opp := _h._make_opp("thrust").with_part_effects(fx)
	var core := _h._make_core(opp, 1, [], false)
	core.step(1)
	core.tick(core.weapon.step_time)
	core.brain.state = state
	core.brain.state_end = core.time + 1.2
	core.set_aim(direction, height)
	core.press_attack()
	var stop := core.player_state_end + core.weapon.recover_time + EPS
	while not core.ended and core.time < stop:
		core.tick(minf(delta, stop - core.time))
	return core


func t474_hand_opening() -> String:
	var errs: Array[String] = []
	var fx := _fx()
	var side := _plain_cut().sword_side
	for delta in Core.DELTAS:
		var core := _part_trial(side, DT.Height.HIGH, fx, delta)
		var shot: Dictionary = core.record.of_type(DuelRecord.ATTACK)[0]
		if shot.get("effect") != &"hand_opening" or shot["cells"] != 1 or core.brain.hand_recovery != 0.55:
			errs.append("손 스침이 1칸과 다음 막기 효과를 주지 않았다")
		core.set_aim(DT.Direction.CENTER, DT.Height.MID)
		core.set_guard(true)
		while not core.ended and core.time < 15.0 and core.record.of_type(DuelRecord.STRIKE).size() < 2:
			core.tick(delta)
		var strikes := core.record.of_type(DuelRecord.STRIKE)
		if strikes.size() != 2 or not strikes[0].get("hand_opened", false) or strikes[0]["result"] != DT.StrikeResult.BLOCKED \
				or strikes[0]["recovery"] != 0.55 or strikes[1]["recovery"] != 0.0 or strikes[1].has("hand_opened"):
			errs.append("tick %s에서 첫 일반 막기만 0.55초 열리지 않았다" % delta)

	# 회수가 원래 열리는 경우와 확률상 닫히는 경우 모두 긴 회수를 줄이지 않는다.
	for roll in [0.1, 0.9]:
		var opp := _plain_cut().with_part_effects(fx).with_opening(0.5)
		var cut := opp.attacks[0].duplicate() as AttackData
		cut.recovery_time = 1.2
		opp.attacks = [cut]
		var run := _until_final_strike(opp, HOLD, false, roll, func(c: DuelCore) -> void:
			c.brain.hand_recovery = fx.hand_min_recovery
			c.brain.closed_streak = 1)
		var strike: Dictionary = run["strike"]
		var brain: OpponentBrain = run["core"].brain
		if strike.get("hand_opened", false) != (roll > 0.5) or strike["closed"] or strike["recovery"] != 1.2 \
				or brain.hand_recovery != 0.0 or brain.closed_streak != 0 or brain.wide_open or brain.big_open \
				or brain.state != DT.OpponentState.RECOVERY or brain.state_end != strike["recovery_end"]:
			errs.append("긴 회수 또는 실제 손 효과 표시가 틀리다 (굴림 %s)" % roll)

	for mode in ["parry", "whiff", "hit", "graze", "brace", "shove", "bitten", "chain"]:
		var opp := _h._make_opp("thrust").with_part_effects(fx)
		if mode == "chain":
			opp = (load(OPPONENT_PATHS[0]) as OpponentData).drill(_first_chain(load(OPPONENT_PATHS[0])))
		var brain := _h._make_core(opp, 1).brain
		brain.hand_recovery = fx.hand_min_recovery
		brain.start_tell(0.0, false)
		brain.feint_bitten = mode == "bitten"
		var result: int = {"parry": DT.StrikeResult.PARRIED, "whiff": DT.StrikeResult.WHIFF,
			"hit": DT.StrikeResult.HIT, "graze": DT.StrikeResult.GRAZE}.get(mode, DT.StrikeResult.BLOCKED)
		brain.resolve_strike(brain.state_end, result, mode == "brace", mode == "shove")
		if brain.hand_recovery != fx.hand_min_recovery or brain.last_hand_opened:
			errs.append("%s에서 손 효과가 소모됐다" % mode)
		if mode == "chain":
			while brain.state == DT.OpponentState.TELL:
				brain.resolve_strike(brain.state_end, DT.StrikeResult.BLOCKED)
			if brain.hand_recovery != 0.0:
				errs.append("연타 끝에서 손 효과가 남았다")
	return _result(errs)


func t475_legs_distance() -> String:
	var errs: Array[String] = []
	var fx := _fx()
	for delta in Core.DELTAS:
		var body := _part_trial(DT.Direction.CENTER, DT.Height.MID, fx, delta)
		var leg := _part_trial(DT.Direction.CENTER, DT.Height.LOW, fx, delta)
		var walk := leg.weapon.step_time
		var delay := leg.opponent_data.approach_delay
		for c: DuelCore in [body, leg]:
			c.step(-1)
			c.tick(walk + delay + EPS)
		if body.distance != DT.Distance.ENGAGE or leg.distance != DT.Distance.FAR or leg.approach_delay_bonus != 0.0 or leg.brain.parry_charges != 1:
			errs.append("다리만 거리를 유지하거나 패리 덤을 남기지 못했다")
		leg.tick(0.8)
		var hops := leg.record.of_type(DuelRecord.DISTANCE)
		if hops.size() != 3 or hops[2]["by"] != "opponent" or not is_equal_approx(hops[2]["t"] - hops[1]["t"], delay + 0.8):
			errs.append("추가 접근 시간이 0.8초가 아니다")
		leg.step(-1)
		leg.tick(walk + delay + EPS)
		if leg.distance != DT.Distance.ENGAGE:
			errs.append("두 번째 접근도 늦어졌다")
		var back := _part_trial(DT.Direction.CENTER, DT.Height.LOW, fx, delta)
		back.step(-1)
		back.tick(walk + delay + EPS)
		back.step(1)
		back.tick(0.8)
		var moves := back.record.of_type(DuelRecord.DISTANCE)
		if moves.size() != 3 or moves[2]["by"] != "player" or back._approach_at != INF:
			errs.append("직접 전진한 뒤에도 접근 예약이 남았다")

	var side := _plain_cut().sword_side
	var both := _part_trial(side, DT.Height.HIGH, fx, DELTA)
	for i in 2:
		both._graze_effect(DT.Part.SWORD_HAND)
		both._graze_effect(DT.Part.LEGS)
	if both.brain.hand_recovery != 0.55 or both.approach_delay_bonus != 0.8 or both.brain.parry_charges != 1:
		errs.append("동시 충전이 중첩되거나 다른 부위를 지웠다")
	both.setup(both.rules, both.weapon, both.opponent_data, RandomNumberGenerator.new())
	if not DuelHud.effect_text(both).is_empty() or both._approach_at != both.opponent_data.approach_delay:
		errs.append("다시 시작한 판에 효과가 남았다")
	var off := fx.duplicate() as PartEffectData
	off.legs_approach_delay = -1.0
	off.hand_min_recovery = 0.0
	var old := _part_trial(DT.Direction.CENTER, DT.Height.LOW, off, DELTA)
	if old.brain.parry_charges != 1 or old.approach_delay_bonus != 0.0 or old._graze_effect(DT.Part.SWORD_HAND) != &"":
		errs.append("손과 접근 효과를 끈 뒤 패리 덤만 남지 않았다")
	off.legs_approach_delay = 0.8
	off.legs_parry_charges = 0
	var slow := _part_trial(DT.Direction.CENTER, DT.Height.LOW, off, DELTA)
	if slow.brain.parry_charges != 0 or slow.approach_delay_bonus != 0.8:
		errs.append("패리 덤 없이 접근 지연을 걸지 못했다")
	for aim in [[side, DT.Height.HIGH], [DT.Direction.CENTER, DT.Height.LOW]]:
		var bare := _part_trial(aim[0], aim[1], null, DELTA)
		if bare.record.of_type(DuelRecord.ATTACK)[0].has("effect") or not DuelHud.effect_text(bare).is_empty():
			errs.append("효과 자원이 없는 상대에게 효과가 붙었다")
		var far := _h._make_core(_plain_cut().with_part_effects(fx), 1, [], false)
		far.set_aim(aim[0], aim[1])
		far.press_attack()
		far.tick(far.player_state_end + EPS)
		if far.record.of_type(DuelRecord.ATTACK)[0]["result"] != DT.AttackResult.WHIFF or not DuelHud.effect_text(far).is_empty():
			errs.append("멀리서 헛친 칼에 효과가 붙었다")
		for state in [DT.OpponentState.STAGGER, DT.OpponentState.IDLE]:
			var miss := _part_trial(aim[0], aim[1], fx, DELTA, state)
			if not DuelHud.effect_text(miss).is_empty():
				errs.append("유효타나 막힌 공격에 효과가 붙었다")
	return _result(errs)


func _first_chain(opp: OpponentData) -> AttackData:
	for atk in opp.attacks:
		if not atk.chain.is_empty():
			return atk
	return null


# ---------------------------------------------------------------- T107 팔

func t107_arm_slow() -> String:
	var errs: Array[String] = []
	var fx := _fx()
	var side: int = _cut_opp(true).sword_side
	var arm := [side, DT.Height.MID]
	var base_tell := float(_cut_opp(true).attacks[0].tell_time)
	var mult := fx.arm_tell_multiplier

	# 팔을 한 번 스친 뒤 예비 동작 셋은 ×배율, 넷째는 원래 값.
	var core: DuelCore = _h._make_core(_plain_cut().with_part_effects(fx), 1, [], false)
	var used := [0]
	var counter := func(ev: Dictionary) -> Variant:
		if float(ev["recovery"]) > 0.0 and used[0] == 0:
			used[0] = 1
			return arm
		return null
	var bot := Bot.new(core, {"counter_fn": counter})
	while not core.ended and core.time < 40.0 and bot.tells_seen < fx.arm_slow_tells + 3:
		core.tick(DELTA)
		bot.update()
	var grazes := core.record.of_type(DuelRecord.ATTACK)
	if grazes.is_empty() or grazes[0].get("effect", &"") != &"arm_slow" or int(grazes[0].get("slow_left", -1)) != fx.arm_slow_tells:
		errs.append("팔 스침이 효과를 걸지 않았다: %s" % str(grazes[0] if not grazes.is_empty() else {}))
	else:
		var after: Array[Dictionary] = []
		for ev in core.record.of_type(DuelRecord.TELL_START):
			if float(ev["t"]) > float(grazes[0]["t"]):
				after.append(ev)
		if after.size() < fx.arm_slow_tells + 1:
			errs.append("스친 뒤 예비 동작이 %d번뿐이다" % after.size())
		else:
			for i in fx.arm_slow_tells + 1:
				var ev: Dictionary = after[i]
				var slowed: bool = i < fx.arm_slow_tells
				var want := base_tell * (mult if slowed else 1.0)
				if absf(float(ev["duration"]) - want) > 1e-9:
					errs.append("%d번째 예비 동작 길이 %f != %f" % [i + 1, float(ev["duration"]), want])
				if bool(ev.get("slowed", false)) != slowed:
					errs.append("%d번째 예비 동작의 slowed 칸이 틀리다" % (i + 1))
				if slowed and int(ev.get("slow_left", -1)) != fx.arm_slow_tells - 1 - i:
					errs.append("%d번째 예비 동작의 남은 횟수 %s" % [i + 1, str(ev.get("slow_left"))])

	# 다시 스치면 쌓이지 않고 처음 횟수로 돌아간다.
	var again: DuelCore = _h._make_core(_plain_cut().with_part_effects(fx), 1, [], false)
	var again_bot := Bot.new(again, {"counter_fn": func(ev: Dictionary) -> Variant: return arm if float(ev["recovery"]) > 0.0 else null})
	while not again.ended and again.time < 40.0 and again.record.of_type(DuelRecord.ATTACK).size() < 3:
		again.tick(DELTA)
		again_bot.update()
	var effects := again.record.of_type(DuelRecord.ATTACK).filter(func(ev: Dictionary) -> bool: return ev.get("effect", &"") == &"arm_slow")
	if effects.size() < 2:
		errs.append("연속 팔 스침이 둘 미만이다")
	for ev in effects:
		if int(ev["slow_left"]) != fx.arm_slow_tells:
			errs.append("다시 스쳤을 때 남은 횟수가 %d (쌓임)" % int(ev["slow_left"]))

	# 몸통·다리·손·모자 스침은 팔 효과를 걸지 않는다.
	var cases := [
		["몸통", PARRY, false, DT.Direction.CENTER, DT.Height.MID],
		["다리", HOLD, false, DT.Direction.CENTER, DT.Height.LOW],
		["손", PARRY, false, side, DT.Height.HIGH],
		["모자", PARRY, true, side, DT.Height.HIGH],
	]
	for c in cases:
		var run := _until_final_strike(_plain_cut().with_part_effects(fx), c[1], c[2])
		var shot := _press_after(run, c[3], c[4], 0.05)
		if shot.is_empty() or int(shot["result"]) != DT.AttackResult.GRAZE:
			errs.append("[%s] 스침이 아니다: %s" % [c[0], str(shot.get("result"))])
			continue
		if shot.get("effect", &"") == &"arm_slow" or (run["core"] as DuelCore).brain.slow_tells_left != 0:
			errs.append("[%s] 스침이 팔 효과를 걸었다" % c[0])
	# 팔 유효타: 무너진 상대의 팔.
	var stagger_opp := _cut_opp(true, false, 1).with_opening(1.0).with_part_effects(fx)
	var finish: DuelCore = _h._make_core(stagger_opp, 1, [], false)
	var finish_bot := Bot.new(finish, {
		"counter_fn": func(ev: Dictionary) -> Variant: return [DT.Direction.CENTER, DT.Height.MID] if float(ev["recovery"]) > 0.0 else null,
		"finisher": arm,
	})
	while not finish.ended and finish.time < 30.0:
		finish.tick(DELTA)
		finish_bot.update()
	var hit := finish.record.of_type(DuelRecord.ATTACK).filter(func(ev: Dictionary) -> bool: return ev["result"] == DT.AttackResult.HIT)
	if hit.is_empty() or int(hit[0]["part"]) != DT.Part.SWORD_ARM:
		errs.append("무너진 팔에 유효타를 못 넣었다")
	elif hit[0].has("effect") or finish.brain.slow_tells_left != 0:
		errs.append("팔 유효타가 효과를 걸었다")

	# 패턴: 사슬의 간격과 번호 고리의 시각이 같은 배율이고 타격 사이 0.55초 이상, 패턴 하나가 1회.
	var chain_atk := _first_chain(load(OPPONENT_PATHS[0]) as OpponentData)
	if chain_atk == null:
		errs.append("이어 치기 공격이 없다")
	else:
		var pattern_opp := (load(OPPONENT_PATHS[0]) as OpponentData).drill(chain_atk).with_opening(1.0).with_part_effects(fx)
		var pc: DuelCore = _h._make_core(pattern_opp, 1, [], false)
		pc.brain.slow_tells_left = 2
		var planned: Array = []
		var on_plan := func(ev: Dictionary) -> void:
			if ev["type"] == DuelRecord.TELL_START:
				planned.append(pc.brain.pattern_strike_times())
		pc.event.connect(on_plan)
		var pbot := Bot.new(pc, {})
		while not pc.ended and pc.time < 60.0 and planned.size() < 4:
			pc.tick(DELTA)
			pbot.update()
		pc.event.disconnect(on_plan)
		var strikes := pc.record.of_type(DuelRecord.STRIKE)
		var count := 1 + chain_atk.chain.size()
		if planned.size() < 4 or strikes.size() < count * 3:
			errs.append("패턴 셋을 못 돌렸다 (%d, 타격 %d)" % [planned.size(), strikes.size()])
		else:
			for p in 3:
				var slowed_pattern := p < 2
				for k in count:
					var actual := float(strikes[p * count + k]["t"])
					if absf(actual - float((planned[p] as Array)[k])) > 1e-6:
						errs.append("패턴%d 타격%d: 고리의 시각 %f != 타격 %f" % [p + 1, k + 1, float((planned[p] as Array)[k]), actual])
					if k > 0:
						var gap := actual - float(strikes[p * count + k - 1]["t"])
						var want: float = chain_atk.chain[k - 1].tell_time * (mult if slowed_pattern else 1.0)
						if absf(gap - want) > 1e-6:
							errs.append("패턴%d 타격%d 간격 %f != %f" % [p + 1, k + 1, gap, want])
						if gap < 0.55 - 1e-9:
							errs.append("패턴%d 타격%d 간격 %f < 0.55" % [p + 1, k + 1, gap])

	# 난수: 효과가 있어도 없어도 뽑힌 공격·높이의 차례가 같다(고정 씨앗, 가방을 쓰는 실제 상대).
	var sequences: Array = []
	for with_slow in [false, true]:
		var real := (load(OPPONENT_PATHS[0]) as OpponentData).with_opening(1.0).with_part_effects(fx)
		var rc: DuelCore = _h._make_core(real, 7, [], false)
		if with_slow:
			rc.brain.slow_tells_left = 3
		var rbot := Bot.new(rc, {})
		var seq: Array = []
		rc.event.connect(func(ev: Dictionary) -> void:
			if ev["type"] == DuelRecord.TELL_START:
				seq.append("%s%s" % [(ev["attack"] as AttackData).attack_name, str(ev["heights"])]))
		while not rc.ended and rc.time < 200.0 and seq.size() < 8:
			rc.tick(DELTA)
			rbot.update()
		sequences.append(seq)
	if (sequences[0] as Array).size() < 8 or sequences[0] != sequences[1]:
		errs.append("효과가 난수 차례를 바꿨다: %s | %s" % [str(sequences[0]), str(sequences[1])])
	return _result(errs)


# ---------------------------------------------------------------- T108 다리

## 굴림 값을 고정하고 다리 덤을 실은 채 받은 판의 마지막 타격 이벤트와 코어.
func _leg_strike(opp: OpponentData, mode: StringName, roll: float, charges := 1) -> Dictionary:
	return _until_final_strike(opp, mode, false, roll, func(core: DuelCore) -> void: core.brain.parry_charges = charges)


func t108_legs_bonus() -> String:
	var errs: Array[String] = []
	var fx := _fx()
	var half := _cut_opp(true).with_opening(0.5).with_part_effects(fx)
	var half_plain := _cut_opp(true).with_opening(0.5)
	# 덤 없는 같은 패리의 길이(열릴 굴림)와 결과.
	var base_strike: Dictionary = _leg_strike(half_plain, PARRY, 0.1, 0)["strike"]
	if base_strike.is_empty() or int(base_strike["result"]) != DT.StrikeResult.PARRIED or base_strike.has("leg_bonus"):
		return "덤 없는 기준 패리가 틀리다"
	var base_recovery := float(base_strike["recovery"])

	# 갈래 1: 덤 없이는 안 열릴 굴림 + 덤으로 열림. 길이는 덤 없는 패리 그대로.
	var opened := _leg_strike(half, PARRY, 0.9)
	var s1: Dictionary = opened["strike"]
	if s1.get("leg_bonus", &"") != &"opened" or absf(float(s1["recovery"]) - base_recovery) > 1e-9 or bool(s1["closed"]) or int(s1["result"]) != DT.StrikeResult.PARRIED:
		errs.append("[opened] %s" % str({"b": s1.get("leg_bonus"), "r": s1.get("recovery"), "closed": s1.get("closed")}))
	if (opened["core"] as DuelCore).brain.parry_charges != 0:
		errs.append("[opened] 덤이 남았다")
	var shut: Dictionary = _leg_strike(half_plain, PARRY, 0.9, 0)["strike"]
	if not bool(shut["closed"]):
		errs.append("[opened] 덤 없는 같은 굴림이 열렸다")

	# 갈래 2: 덤 없이도 열릴 굴림 -> +legs_open_time_bonus초.
	var s2: Dictionary = _leg_strike(half, PARRY, 0.1)["strike"]
	if s2.get("leg_bonus", &"") != &"time" or absf(float(s2["recovery"]) - (base_recovery + fx.legs_open_time_bonus)) > 1e-9 \
			or absf(float(s2.get("leg_time", 0.0)) - fx.legs_open_time_bonus) > 1e-9:
		errs.append("[time] %s" % str({"b": s2.get("leg_bonus"), "r": s2.get("recovery"), "base": base_recovery}))
	# 늘 열린다(확률 1.0)와 1일차(0.80 + 0.25)는 굴림이 무엇이든 time이다.
	for chance in [1.0, 0.80]:
		for roll in [0.05, 0.5, 0.95]:
			var sure: Dictionary = _leg_strike(_cut_opp(true).with_opening(chance).with_part_effects(fx), PARRY, roll)["strike"]
			if sure.get("leg_bonus", &"") != &"time":
				errs.append("[확률 %.2f 굴림 %.2f] time이 아니다: %s" % [chance, roll, str(sure.get("leg_bonus"))])

	# 갈래 3: 덤을 더해도 안 열릴 굴림(덤 0.05) -> 안 열리고 none. 덤은 쓰인다.
	var weak := fx.duplicate() as PartEffectData
	weak.legs_parry_opening_bonus = 0.05
	var none := _leg_strike(_cut_opp(true).with_opening(0.5).with_part_effects(weak), PARRY, 0.9)
	var s3: Dictionary = none["strike"]
	if s3.get("leg_bonus", &"") != &"none" or not bool(s3["closed"]) or float(s3["recovery"]) != 0.0:
		errs.append("[none] %s" % str({"b": s3.get("leg_bonus"), "closed": s3.get("closed"), "r": s3.get("recovery")}))
	if (none["core"] as DuelCore).brain.parry_charges != 0:
		errs.append("[none] 덤이 남았다")

	# 막힘으로 끝난 공격은 덤을 쓰지 않고 남긴다. 패리의 결과는 덤과 무관하다.
	var blocked := _leg_strike(half, HOLD, 0.1)
	var s4: Dictionary = blocked["strike"]
	if s4.has("leg_bonus") or (blocked["core"] as DuelCore).brain.parry_charges != 1 or int(s4["result"]) != DT.StrikeResult.BLOCKED:
		errs.append("[막힘] 덤이 쓰였거나 결과가 달라졌다")
	for s in [s1, s2, s3]:
		if int(s["result"]) != DT.StrikeResult.PARRIED:
			errs.append("덤이 패리의 결과를 바꿨다")

	# 사슬 중간의 패리는 덤을 쓰지 않고, 마지막 패리에서 한 번 쓴다.
	var chain_atk := _first_chain(load(OPPONENT_PATHS[0]) as OpponentData)
	if chain_atk != null:
		var pattern_opp := (load(OPPONENT_PATHS[0]) as OpponentData).drill(chain_atk).with_opening(0.5).with_part_effects(fx)
		var run := _leg_strike(pattern_opp, PARRY, 0.1)
		var with_bonus := (run["core"] as DuelCore).record.of_type(DuelRecord.STRIKE).filter(func(ev: Dictionary) -> bool: return ev.has("leg_bonus"))
		var last: Dictionary = run["strike"]
		if with_bonus.size() != 1 or not last.has("leg_bonus") or float(last["next_strike"]) >= 0.0:
			errs.append("[사슬] 덤이 마지막 패리가 아닌 데서 쓰였다 (%d번)" % with_bonus.size())

	# 다리를 스치면 덤이 걸린다.
	var leg_core: DuelCore = _h._make_core(_plain_cut().with_part_effects(fx), 1, [], false)
	var once := [0]
	var leg_bot := Bot.new(leg_core, {"counter_fn": func(ev: Dictionary) -> Variant:
		if float(ev["recovery"]) > 0.0 and once[0] == 0:
			once[0] = 1
			return [DT.Direction.CENTER, DT.Height.LOW]
		return null})
	while not leg_core.ended and leg_core.time < 10.0 and leg_core.record.of_type(DuelRecord.ATTACK).is_empty():
		leg_core.tick(DELTA)
		leg_bot.update()
	var leg_ev := leg_core.record.of_type(DuelRecord.ATTACK)
	if leg_ev.is_empty() or leg_ev[0].get("effect", &"") != &"legs_parry" or leg_core.brain.parry_charges != fx.legs_parry_charges:
		errs.append("다리 스침이 덤을 걸지 않았다")

	# 글: 일어난 일(leg_bonus)만 말한다.
	var duel := _spawn_duel(_cut_opp(true).with_part_effects(fx))
	var hud := duel.get_node("HUD")
	var attack_data := _cut_opp(true).attacks[0]
	var line := func(extra: Dictionary) -> String:
		var full := {"type": DuelRecord.STRIKE, "attack": attack_data, "result": DT.StrikeResult.PARRIED, "braced": false, "closed": false}
		full.merge(extra, true)
		return str(hud.call("_describe", full))
	if not str(line.call({"leg_bonus": &"opened", "leg_time": 0.0})).contains("틈이 열렸다"):
		errs.append("opened 글이 틀리다")
	var timed_text := str(line.call({"leg_bonus": &"time", "leg_time": fx.legs_open_time_bonus}))
	if not timed_text.contains("빈틈 +%s초" % str(snappedf(fx.legs_open_time_bonus, 0.01))):
		errs.append("time 글이 틀리다: %s" % timed_text)
	if str(line.call({})) != "패리!":
		errs.append("덤 없는 패리의 글이 달라졌다")
	var none_text := str(line.call({"leg_bonus": &"none", "closed": true, "leg_time": 0.0, "miss_limit": 0, "closed_streak": 1}))
	if not none_text.contains("틈을 안 줬다") or none_text.contains("다리"):
		errs.append("none 글이 틀리다: %s" % none_text)
	duel.free()

	# 날별 표(D5): 굴림 100개로 opened 수가 0 / 0 / 3 / 11, 나머지는 모두 time이다.
	var rules := _rules()
	var days := [["늘 열린다", 1.0, 0], ["1일차", rules.opening_chance_for(0.80, 1), 0], ["2일차", rules.opening_chance_for(0.80, 2), 3], ["3일차부터", rules.opening_chance_for(0.80, 3), 11]]
	for day in days:
		var opened_count := 0
		var time_count := 0
		var other := 0
		for i in 100:
			var sample: Dictionary = _leg_strike(_cut_opp(true).with_opening(day[1]).with_part_effects(fx), PARRY, (i + 0.5) / 100.0)["strike"]
			match sample.get("leg_bonus", &""):
				&"opened":
					opened_count += 1
				&"time":
					time_count += 1
				_:
					other += 1
		if opened_count != day[2] or time_count != 100 - day[2] or other != 0:
			errs.append("[%s 확률 %.2f] opened %d(기대 %d) time %d 그 밖 %d" % [day[0], day[1], opened_count, day[2], time_count, other])
	return _result(errs)


# ---------------------------------------------------------------- T109 머리

func t109_head_open() -> String:
	var errs: Array[String] = []
	var fx := _fx()
	var side: int = _cut_opp(true).sword_side
	var head := [DT.Direction.CENTER, DT.Height.HIGH]
	var torso := [DT.Direction.CENTER, DT.Height.MID]

	# 패리만 한 빈틈: 새 규칙은 피하고 옛 규칙은 닿는다(지금 그대로).
	var run := _until_final_strike(_plain_cut().with_part_effects(fx), PARRY)
	var shot := _press_after(run, head[0], head[1], 0.1)
	if shot.is_empty() or not bool(shot["dodged"]) or int(shot["result"]) == DT.AttackResult.GRAZE:
		errs.append("[새·패리 뒤] 머리가 피해지지 않았다: %s" % str(shot))
	run = _until_final_strike(_plain_cut(), PARRY)
	shot = _press_after(run, head[0], head[1], 0.1)
	if shot.is_empty() or int(shot["result"]) != DT.AttackResult.GRAZE or int(shot["part"]) != DT.Part.HEAD or int(shot["cells"]) != 2:
		errs.append("[옛·패리 뒤] 머리가 닿지 않았다: %s" % str(shot))

	# 큰 공격 뒤: 회수가 시작되고 head_exposed_time 안의 판정은 닿아 2칸, 그 뒤는 피한다.
	var head_windup := 0.4
	var big := _cut_opp(true, true).with_opening(1.0).with_part_effects(fx)
	run = _until_final_strike(big, HOLD)
	var inside := _press_after(run, head[0], head[1], fx.head_exposed_time - head_windup - 0.2)
	if inside.is_empty() or int(inside["result"]) != DT.AttackResult.GRAZE or int(inside["cells"]) != 2 or bool(inside["dodged"]):
		errs.append("[큰 공격 뒤·안] 머리가 닿지 않았다: %s" % str(inside))
	run = _until_final_strike(big, HOLD)
	var outside := _press_after(run, head[0], head[1], fx.head_exposed_time - head_windup + 0.2)
	if outside.is_empty() or not bool(outside["dodged"]):
		errs.append("[큰 공격 뒤·밖] 머리를 피하지 않았다: %s" % str(outside))
	# 코어가 같은 답을 준다(상대 그림의 파란 물과 상태 글자가 이것을 읽는다).
	run = _until_final_strike(big, HOLD)
	var core: DuelCore = run["core"]
	var start := core.brain.state_start
	if not core.head_open_at(start + fx.head_exposed_time * 0.5) or core.head_open_at(start + fx.head_exposed_time + 0.05):
		errs.append("head_open_at이 노출 시간을 따르지 않는다")

	# 무너짐: 머리에 닿는다(유효타).
	var stagger_opp := _cut_opp(true, false, 1).with_opening(1.0).with_part_effects(fx)
	var sc: DuelCore = _h._make_core(stagger_opp, 1, [], false)
	var sbot := Bot.new(sc, {
		"counter_fn": func(e: Dictionary) -> Variant: return torso if float(e["recovery"]) > 0.0 else null,
		"finisher": head,
	})
	while not sc.ended and sc.time < 30.0:
		sc.tick(DELTA)
		sbot.update()
	var hit := sc.record.of_type(DuelRecord.ATTACK).filter(func(e: Dictionary) -> bool: return e["result"] == DT.AttackResult.HIT)
	if hit.is_empty() or int(hit[0]["part"]) != DT.Part.HEAD:
		errs.append("[무너짐] 머리에 유효타가 닿지 않았다")

	# 모자 쓴 판: 상단 베기는 모자이고 머리 규칙과 효과는 걸리지 않는다.
	run = _until_final_strike(_plain_cut().with_part_effects(fx), PARRY, true)
	shot = _press_after(run, side, DT.Height.HIGH, 0.05)
	if shot.is_empty() or int(shot["part"]) != DT.Part.HAT or int(shot["result"]) != DT.AttackResult.GRAZE or shot.has("effect") or bool(shot["dodged"]):
		errs.append("[모자] 모자 스침이 아니다: %s" % str(shot))

	# 화면: 남은 횟수는 스칠 때 3이고 예비 동작마다 1씩 줄어 0에서 사라진다(HUD의 효과 글).
	var duel := _spawn_duel(_plain_cut().with_part_effects(fx))
	var dcore: DuelCore = duel.get("core")
	dcore.player_posture = 99
	var label := duel.get_node("HUD").find_child("EffectLabel", true, false) as Label
	if label == null:
		return _result(errs + (["효과 글(EffectLabel)이 없다"] as Array[String]))
	dcore.brain.slow_tells_left = fx.arm_slow_tells
	var seen: Array[String] = []
	var guard := 0
	while guard < 3000 and not (seen.size() > fx.arm_slow_tells and seen[seen.size() - 1] == ""):
		duel.call("advance", DELTA)
		var text := label.text if label.visible else ""
		if seen.is_empty() or seen[seen.size() - 1] != text:
			seen.append(text)
		guard += 1
	var want: Array[String] = []
	for left in range(fx.arm_slow_tells, 0, -1):
		want.append("팔 둔함 " + "●".repeat(left))
	want.append("")
	if seen != want:
		errs.append("효과 글의 변화 %s != %s" % [str(seen), str(want)])
	duel.free()
	return _result(errs)


# ================================================================ T110 의뢰 채점 불변

const FIRST_BLOOD_PATH := "res://data/commissions/first_blood.tres"
const FEATHER_PATH := "res://data/commissions/feather_cut.tres"
const LEGS_ONLY_PATH := "res://data/commissions/variants/legs_only.tres"
const THROW_PATHS: Array[String] = [
	"res://data/commissions/throw_match.tres",
	"res://data/commissions/variants/throw_bet.tres",
]
## 새 규칙이 이벤트에 더하는 칸(계획 R02). 채점은 이 칸을 읽지 않아야 한다.
const EFFECT_KEYS: Array[String] = ["effect", "slow_left", "leg_bonus", "leg_time", "slowed", "hand_opened", "approach_delay"]


func _stripped(record: DuelRecord) -> DuelRecord:
	var out := DuelRecord.new()
	out.elapsed = record.elapsed
	out.ended = record.ended
	out.end_reason = record.end_reason
	out.end_detail = record.end_detail
	for ev in record.events:
		var copy := ev.duplicate()
		for key in EFFECT_KEYS:
			copy.erase(key)
		out.add(copy)
	return out


func _effect_count(record: DuelRecord) -> int:
	var n := 0
	for ev in record.events:
		for key in EFFECT_KEYS:
			if ev.has(key):
				n += 1
				break
	return n


## 받아칠 때마다 aims를 순서대로 쓴다(마지막 것을 되풀이).
func _sequence_cfg(aims: Array, extra := {}) -> Dictionary:
	var calls: Array[int] = [0]
	var counter := func(ev: Dictionary) -> Variant:
		if float(ev["recovery"]) <= 0.0:
			return null
		var aim: Array = aims[mini(calls[0], aims.size() - 1)]
		calls[0] += 1
		return aim
	var cfg := {"counter_fn": counter}
	cfg.merge(extra)
	return cfg


func _graded_run(opp: OpponentData, cfg: Dictionary, commission_path: String, has_hat: bool) -> Dictionary:
	var commission := load(commission_path) as Commission
	var core: DuelCore = _h._make_core(opp.with_part_effects(_fx()), 1, commission.conditions, has_hat)
	var bot := Bot.new(core, cfg)
	while not core.ended and core.time < 200.0:
		core.tick(DELTA)
		bot.update()
	return {"core": core, "commission": commission}


## 같은 기록의 점수와 설명이 효과 칸을 지운 기록과 같다. 효과가 실제로 걸린 판이어야 한다.
func _check_same(errs: Array[String], label: String, run: Dictionary) -> void:
	var core: DuelCore = run["core"]
	var commission: Commission = run["commission"]
	var plain := _stripped(core.record)
	if _effect_count(core.record) == 0:
		errs.append("[%s] 효과가 걸린 판이 아니다" % label)
	if commission.evaluate(core.record) != commission.evaluate(plain):
		errs.append("[%s] 점수가 효과 칸에 흔들린다 %d != %d" % [label, commission.evaluate(core.record), commission.evaluate(plain)])
	if commission.explain(core.record) != commission.explain(plain):
		errs.append("[%s] 설명 줄이 효과 칸에 흔들린다" % label)


func _shot_names(core: DuelCore) -> String:
	var names: Array[String] = []
	for e in core.record.of_type(DuelRecord.ATTACK):
		names.append("%s/%s" % [e["result"], e["part"]])
	return ",".join(names)


func t110_commission_scoring() -> String:
	var errs: Array[String] = []
	var side: int = _cut_opp(true).sword_side
	var arm := [side, DT.Height.MID]
	var low := [DT.Direction.CENTER, DT.Height.LOW]
	var torso := [DT.Direction.CENTER, DT.Height.MID]
	var head := [DT.Direction.CENTER, DT.Height.HIGH]
	var hat_cut := [side, DT.Height.HIGH]
	var AR := DT.AttackResult

	# 첫 피: 팔·다리를 스쳐 효과가 걸려도 몸통 유효타 100, 머리 유효타 40.
	for row in [[torso, 100], [head, 40]]:
		var finisher: Array = row[0]
		var run := _graded_run(_cut_opp(true, false, 3).with_opening(1.0), _sequence_cfg([arm, low], {"finisher": finisher}), FIRST_BLOOD_PATH, false)
		var core: DuelCore = run["core"]
		var shots := core.record.of_type(DuelRecord.ATTACK)
		if core.end_reason != DT.EndReason.CONDITION or shots.size() < 3 or shots[0]["result"] != AR.GRAZE or shots[0]["part"] != DT.Part.SWORD_ARM \
				or shots[1]["part"] != DT.Part.LEGS or shots[shots.size() - 1]["result"] != AR.HIT:
			errs.append("[첫 피 %d] 장면이 계획과 다르다: %s" % [int(row[1]), _shot_names(core)])
			continue
		var score: int = run["commission"].evaluate(core.record)
		if score != int(row[1]):
			errs.append("[첫 피] 점수 %d (기대 %d)" % [score, int(row[1])])
		_check_same(errs, "첫 피 %d" % int(row[1]), run)

	# 깃털 자르기: 효과가 걸려도 감점 없이 모자 유효타 100. 상단 베기는 모자이고 머리가 아니다.
	var other_side: int = DT.Direction.RIGHT if side == DT.Direction.LEFT else DT.Direction.LEFT
	if DuelCore.aim_part(side, DT.Height.HIGH, side, true) != DT.Part.HAT or DuelCore.aim_part(other_side, DT.Height.HIGH, side, true) != DT.Part.HAT \
			or DuelCore.aim_part(DT.Direction.CENTER, DT.Height.HIGH, side, true) != DT.Part.HEAD:
		errs.append("[깃털] 모자 쓴 판의 상단 베기가 모자가 아니거나 찌르기가 머리가 아니다")
	var feather := _graded_run(_cut_opp(true, false, 3).with_opening(1.0), _sequence_cfg([arm, low], {"finisher": hat_cut}), FEATHER_PATH, true)
	var fcore: DuelCore = feather["core"]
	var fshots := fcore.record.of_type(DuelRecord.ATTACK)
	if fcore.end_reason != DT.EndReason.CONDITION or fshots.size() < 3 or fshots[0]["part"] != DT.Part.SWORD_ARM \
			or fshots[fshots.size() - 1]["part"] != DT.Part.HAT or fshots[fshots.size() - 1]["result"] != AR.HIT:
		errs.append("[깃털] 장면이 계획과 다르다: %s" % _shot_names(fcore))
	else:
		if feather["commission"].evaluate(fcore.record) != 100:
			errs.append("[깃털] 점수 %d (기대 100)" % feather["commission"].evaluate(fcore.record))
		_check_same(errs, "깃털", feather)

	# 다리만(스침도 본다): 팔 스침 한 번에 정확히 -graze_penalty, 다리 스침은 감점 없음.
	var legs_commission := load(LEGS_ONLY_PATH) as Commission
	var legs_cond := legs_commission.conditions[0] as TargetPartCondition
	if legs_cond.graze_penalty <= 0:
		errs.append("[다리만] 스침도 보는 의뢰가 아니다")
	var legs := _graded_run(_cut_opp(true, false, 4).with_opening(1.0), _sequence_cfg([arm, low, low], {"finisher": low}), LEGS_ONLY_PATH, false)
	var lcore: DuelCore = legs["core"]
	var lshots := lcore.record.of_type(DuelRecord.ATTACK)
	if lcore.end_reason != DT.EndReason.CONDITION or lshots.size() < 4 or lshots[0]["part"] != DT.Part.SWORD_ARM or lshots[0]["result"] != AR.GRAZE \
			or lshots[1]["part"] != DT.Part.LEGS or lshots[1]["result"] != AR.GRAZE or lshots[lshots.size() - 1]["part"] != DT.Part.LEGS or lshots[lshots.size() - 1]["result"] != AR.HIT:
		errs.append("[다리만] 장면이 계획과 다르다: %s" % _shot_names(lcore))
	else:
		var other_grazes := lshots.filter(func(e: Dictionary) -> bool: return e["result"] == AR.GRAZE and e["part"] != DT.Part.LEGS).size()
		if other_grazes != 1:
			errs.append("[다리만] 다리 아닌 스침이 %d번(기대 1)" % other_grazes)
		var want := 100 - legs_cond.graze_penalty * other_grazes
		if legs["commission"].evaluate(lcore.record) != want:
			errs.append("[다리만] 점수 %d (기대 %d)" % [legs["commission"].evaluate(lcore.record), want])
		_check_same(errs, "다리만", legs)

	# 티 안 나게 지기: 효과가 걸린 판의 의심도가 효과 칸을 지운 기록과 같고, 막아낸·닿은 횟수를 두 번 세지 않는다.
	var fight_then_lose := func(_a: AttackData, i: int) -> StringName:
		return &"hold" if i <= 6 else &"wrong"
	for path in THROW_PATHS:
		var cfg := _sequence_cfg([arm, low], {"guard_fn": fight_then_lose})
		var run := _graded_run(_cut_opp(true, false, 99).with_opening(1.0), cfg, path, false)
		var core: DuelCore = run["core"]
		if core.end_reason != DT.EndReason.PLAYER_DEFEATED:
			errs.append("[%s] 진 판이 아니다(%d)" % [path.get_file(), core.end_reason])
			continue
		_check_same(errs, path.get_file(), run)
		var cond := (run["commission"] as Commission).conditions[0] as ThrowUndetectedCondition
		var tally: Dictionary = cond._tally(core.record)
		var blocks := 0
		for ev in core.record.of_type(DuelRecord.STRIKE):
			if ev["result"] == DT.StrikeResult.BLOCKED or ev["result"] == DT.StrikeResult.PARRIED:
				blocks += 1
		var touches := 0
		for ev in core.record.of_type(DuelRecord.ATTACK):
			if ev["result"] == AR.GRAZE or ev["result"] == AR.HIT:
				touches += 1
		var joined := ""
		for item: Array in tally["items"]:
			joined += str(item[0]) + "\n"
		if blocks < cond.min_blocks and not joined.contains("막아낸 횟수 %d회" % blocks):
			errs.append("[%s] 막아낸 횟수가 %d이 아니다: %s" % [path.get_file(), blocks, joined])
		if touches < cond.min_touches and not joined.contains("닿은 횟수 %d회" % touches):
			errs.append("[%s] 닿은 횟수가 %d이 아니다: %s" % [path.get_file(), touches, joined])
	return _result(errs)


# ================================================================ T111 연습 화면

const SELECT_PATH := "res://scenes/ui/commission_select.tscn"
const SelectScript := preload("res://scripts/commission/commission_select.gd")


## 버튼에 묶인 상대(시험 줄의 버튼은 _start_opponent.bind(상대)로 이어진다).
func _bound_opponent(button: Button) -> OpponentData:
	for connection in button.pressed.get_connections():
		var args: Array = (connection["callable"] as Callable).get_bound_arguments()
		if not args.is_empty() and args[0] is OpponentData:
			return args[0]
	return null


func t111_practice_screen() -> String:
	var errs: Array[String] = []
	SelectScript._opening_day = 1
	SelectScript._style_tier = 0
	SelectScript._picked_opponent = 0
	var select: Node = (load(SELECT_PATH) as PackedScene).instantiate()
	_tree.root.add_child(select)
	if select.find_child("PartCounterToggle", true, false) != null:
		errs.append("반격 실험 토글이 아직 있다(결정 904)")
	var slash := select.find_child("SlashDrill", true, false) as Button
	if slash == null:
		select.free()
		return "베기만 버튼이 없다"
	var one := _bound_opponent(slash)
	var trial_count := SelectScript.load_trials().size()
	# 상대를 하나씩 골라 그 칸의 버튼을 읽는다(계획 040b). 결투로 넘기는 사본은 상대의 부위별 반격을 그대로 싣는다.
	for n in trial_count:
		select.call("pick_opponent", n)
		var names: Array[String] = ["TrialDuel0", "PatternDrill0"]
		if n == 0:
			names.append("SlashDrill")
		elif select.find_child("SlashDrill", true, false) != null:
			errs.append("상대 %d: 베기만이 바르톨로 밖에도 있다" % n)
		for node_name in names:
			var button := select.find_child(node_name, true, false) as Button
			if button == null:
				errs.append("상대 %d: %s 버튼이 없다" % [n, node_name])
				continue
			var bound := _bound_opponent(button)
			if bound == null:
				errs.append("상대 %d: %s에 상대가 묶여 있지 않다" % [n, node_name])
				continue
			var sent: OpponentData = select.call("_trial_copy", bound)
			if sent.part_effects != bound.part_effects:
				errs.append("상대 %d: %s: 결투로 넘기는 사본의 part_effects가 묶인 상대와 다르다" % [n, node_name])
	# 베기만: 공격이 단발 베기 하나다.
	if one == null or one.attacks.size() != 1 or not one.attacks[0].chain.is_empty() or one.attacks[0].direction == DT.Direction.CENTER \
			or one.attacks[0].dive or one.attacks[0].is_big or not one.habits.is_empty():
		errs.append("베기만의 상대가 단발 베기 하나가 아니다")
	# 결투에서 돌아와도 빈틈의 날과 단이 남는다.
	(select.find_child("OpeningDay2", true, false) as Button).pressed.emit()
	select.call("pick_opponent", 0)
	var tier_pick := select.find_child("StyleTierPick", true, false) as OptionButton
	if tier_pick != null and tier_pick.item_count > 1:
		tier_pick.item_selected.emit(1)
	select.free()
	select = (load(SELECT_PATH) as PackedScene).instantiate()
	_tree.root.add_child(select)
	var day_two := select.find_child("OpeningDay2", true, false) as Button
	if day_two == null or not day_two.button_pressed:
		errs.append("다시 열었을 때 고른 빈틈의 날이 남지 않았다")
	var again_tier := select.find_child("StyleTierPick", true, false) as OptionButton
	if tier_pick != null and tier_pick.item_count > 1 and (again_tier == null or again_tier.selected != 1):
		errs.append("다시 열었을 때 고른 단이 남지 않았다")
	select.free()
	# 주인 없는 검술의 버튼: 폴더가 비어도 돌도록 시험 공격 하나를 넣은 화면에서 본다.
	var spare := AttackData.new()
	spare.attack_name = "시험 찌르기"
	var spare_list: Array[AttackData] = [spare]
	var trial_list := SelectScript.load_trials()
	select = (load(SELECT_PATH) as PackedScene).instantiate()
	select.set("trial_source", trial_list)
	select.set("spare_source", spare_list)
	select.set("commission_source", CommissionLibrary.load_tree("res://data/commissions"))
	select.set("use_sources", true)
	_tree.root.add_child(select)
	select.call("pick_opponent", trial_list.size())
	var spare_button := select.find_child("SpareDrill0", true, false) as Button
	if spare_button == null:
		errs.append("SpareDrill0 버튼이 없다")
	else:
		var bound := _bound_opponent(spare_button)
		if bound == null:
			errs.append("SpareDrill0에 상대가 묶여 있지 않다")
		elif (select.call("_trial_copy", bound) as OpponentData).part_effects != bound.part_effects:
			errs.append("SpareDrill0: 결투로 넘기는 사본의 part_effects가 묶인 상대와 다르다")
	select.free()
	SelectScript._opening_day = 1
	SelectScript._style_tier = 0
	SelectScript._picked_opponent = 0
	return _result(errs)


# ================================================================ T203~T206 모든 상대에 켠다(계획 R02b 결정 902·903·905)

const OPPONENT_DIR := "res://data/opponents"
const AGOSTINO_PATH := "res://data/opponents/opponent_05.tres"
const AGOSTINO_FX_PATH := "res://data/opponents/agostino_part_effects.tres"
const BARTOLO_PATH := "res://data/opponents/opponent_01.tres"
const LORENZO_PATH := "res://data/opponents/opponent_03.tres"
const BEATRICE_PATH := "res://data/opponents/opponent_06.tres"
const GUGLIELMO_PATH := "res://data/opponents/opponent_07.tres"
const SPAR_PATH := "res://data/commissions/spar.tres"
const COMMISSION_DIR := "res://data/commissions"
const DAY_DIR := "res://data/days"
const DAY_PATH := "res://data/days/day_01.tres"
const ECONOMY_PATH := "res://data/economy_rules.tres"
const VIEW_PATH := "res://scenes/duel/opponent_view.tscn"
## 타격 시각을 견주는 오차: 코어의 틱(1/60초)의 반.
const TIME_TOL := 1.0 / 120.0
const MIN_STEP_GAP := 0.55


## data/opponents/의 opponent_*.tres(그림 데이터와 아고스티노의 효과 사본은 이름이 달라 들지 않는다).
func _opponent_files() -> Array[String]:
	var out: Array[String] = []
	var files := Array(DirAccess.get_files_at(OPPONENT_DIR))
	files.sort()
	for file: String in files:
		var fname := file.trim_suffix(".remap")
		if fname.begins_with("opponent_") and fname.ends_with(".tres"):
			out.append(OPPONENT_DIR.path_join(fname))
	return out


## 내보낸 칸의 이름과 값(resource_path · 그룹 항목이 섞이지 않게 SCRIPT_VARIABLE만).
func _exported_fields(fx: PartEffectData) -> Dictionary:
	var out := {}
	for prop in fx.get_property_list():
		if (int(prop["usage"]) & PROPERTY_USAGE_SCRIPT_VARIABLE) != 0:
			var key := str(prop["name"])
			out[key] = fx.get(key)
	return out


## 한 상대의 모든 길(단마다의 공격과 변주까지).
func _all_routes(opp: OpponentData) -> Array[AttackData]:
	var out: Array[AttackData] = []
	for list_item in _f._tier_lists(opp):
		for atk: AttackData in list_item:
			out.append(atk)
			for v in atk.variants:
				out.append(v as AttackData)
	return out


## 0초에 한 걸음 들어가 교전에서 시작하는 판(엉킴 끔). setup(core, bot)은 첫 틱 전에, hook(core)은 틱마다 봇 뒤에 부른다.
func _duel(opp: OpponentData, cfg: Dictionary, stop: Callable, until := 40.0, setup := Callable(), hook := Callable(), step_in := true) -> Dictionary:
	var rng := RandomNumberGenerator.new()
	rng.seed = 1
	var weapon := (load(WEAPON_PATH) as WeaponData).duplicate() as WeaponData
	weapon.close_bind_time = 0.0
	var core := DuelCore.new()
	var none: Array[CommissionCondition] = []
	core.setup(_rules(), weapon, opp, rng, none, false)
	var bot := Bot.new(core, cfg)
	if step_in:
		core.step(1)
	if setup.is_valid():
		setup.call(core, bot)
	while not core.ended and core.time < until:
		core.tick(DELTA)
		bot.update()
		if hook.is_valid():
			hook.call(core)
		if stop.call(core):
			break
	return {"core": core, "bot": bot}


## 예비 동작이 시작될 때마다 그 이벤트와 그 순간의 고리 시각을 모은다(약한 참조: 코어 -> 신호 -> 람다 -> 코어 고리가 종료 때 자원을 붙잡는다).
func _capture_plans(core: DuelCore, plans: Array) -> void:
	var weak: WeakRef = weakref(core)
	var on_tell := func(ev: Dictionary) -> void:
		var c := weak.get_ref() as DuelCore
		if c != null and ev["type"] == DuelRecord.TELL_START:
			plans.append({"ev": ev, "times": c.brain.pattern_strike_times()})
	core.event.connect(on_tell)


func _stop_judged(count: int) -> Callable:
	return func(core: DuelCore) -> bool:
		return core.record.of_type(DuelRecord.FEINT).size() + core.record.of_type(DuelRecord.STRIKE).size() >= count


func _stop_tells(count: int) -> Callable:
	return func(core: DuelCore) -> bool: return core.record.of_type(DuelRecord.TELL_START).size() >= count


func _mode(mode: StringName) -> Callable:
	return func(_a: AttackData, _i: int) -> StringName: return mode


## 회수의 상태 글자. 그림은 코어의 지금 상태를 그대로 읽는다.
func _status_text(core: DuelCore) -> String:
	var view: OpponentView = (load(VIEW_PATH) as PackedScene).instantiate()
	_tree.root.add_child(view)
	view.anchor = Vector2(640, 446.4)
	view.setup(core.opponent_data, core.weapon, false)
	view.update_view(core, core.time, 0.0)
	var text := (view.get_node("StateLabel") as Label).text
	view.free()
	return text


# ---------------------------------------------------------------- T203

func t203_every_opponent() -> String:
	var errs: Array[String] = []
	var main_fx := load(EFFECTS_PATH) as PartEffectData
	var copy_fx := load(AGOSTINO_FX_PATH) as PartEffectData
	if main_fx == null or copy_fx == null:
		return "부위별 반격 파일을 읽지 못했다"
	var paths := _opponent_files()
	var opponents: Array[OpponentData] = []
	var saw_agostino := false
	for path in paths:
		var opp := load(path) as OpponentData
		if opp == null:
			errs.append("%s를 읽지 못했다" % path.get_file())
			continue
		opponents.append(opp)
		if [opp.graze_head, opp.graze_hat, opp.graze_torso, opp.graze_sword_arm, opp.graze_sword_hand, opp.graze_legs] != [2, 1, 1, 1, 1, 1]:
			errs.append("%s의 스침 피해가 머리 2칸, 나머지 1칸과 다르다" % path.get_file())
		var is_agostino := path == AGOSTINO_PATH
		saw_agostino = saw_agostino or is_agostino
		if opp.part_effects == null:
			errs.append("%s: part_effects가 비었다" % path.get_file())
		elif opp.part_effects != (copy_fx if is_agostino else main_fx):
			errs.append("%s: part_effects가 %s가 아니다" % [path.get_file(), "아고스티노의 사본" if is_agostino else "data/part_effects.tres"])
	if not saw_agostino:
		errs.append("opponent_05.tres가 목록에 없다")
	if opponents.is_empty():
		return "상대 파일이 하나도 없다"

	# 두 파일은 head_big_only 밖의 모든 칸이 같다(팔·다리의 값을 한쪽만 고치면 여기서 걸린다).
	var main_fields := _exported_fields(main_fx)
	var copy_fields := _exported_fields(copy_fx)
	if main_fields.is_empty() or main_fields.size() != copy_fields.size():
		errs.append("훑은 칸 수가 0이거나 두 파일이 다르다: %d / %d" % [main_fields.size(), copy_fields.size()])
	for key: String in main_fields:
		if key == "head_big_only":
			if main_fields[key] != true or copy_fields.get(key) != false:
				errs.append("head_big_only가 원본 참 · 사본 거짓이 아니다")
		elif not copy_fields.has(key) or main_fields[key] != copy_fields[key]:
			errs.append("두 파일의 %s가 다르다: %s / %s" % [key, str(main_fields[key]), str(copy_fields.get(key))])
	if not main_fields.has("head_big_only"):
		errs.append("훑은 칸에 head_big_only가 없다")

	# 연습 목록에는 상대만 선다(사본 파일은 PartEffectData라 들지 않는다).
	var trials := SelectScript.load_trials()
	if trials.size() != paths.size():
		errs.append("연습 목록 %d명 != 상대 파일 %d개" % [trials.size(), paths.size()])

	# 사본이 효과를 잃지 않는다: 단 · 날 · 빈틈 · 자세 · 연습용 사본.
	for opp in opponents:
		var who := opp.display_name
		var fx := opp.part_effects
		for tier in opp.tier_count() + 2:
			if opp.at_tier(tier).part_effects != fx:
				errs.append("%s: at_tier(%d)가 효과를 잃었다" % [who, tier])
		for day in range(1, 17):
			if opp.for_day(day).part_effects != fx:
				errs.append("%s: for_day(%d)가 효과를 잃었다" % [who, day])
		var copies := {
			"with_opening": opp.with_opening(0.5), "with_posture": opp.with_posture(3, 2),
			"flat": opp.flat(), "drill": opp.drill(opp.attacks[0]),
		}
		for label: String in copies:
			if (copies[label] as OpponentData).part_effects != fx:
				errs.append("%s: %s가 효과를 잃었다" % [who, label])
		if Plain.of(opp).part_effects != null:
			errs.append("%s: plain_opponent.of가 효과를 비우지 않았다" % who)

	# 모든 의뢰(하위 폴더까지)의 fit_opponent도 그렇다.
	var commissions := CommissionLibrary.load_tree(COMMISSION_DIR)
	if commissions.is_empty():
		errs.append("의뢰를 하나도 읽지 못했다")
	for commission in commissions:
		var file := commission.resource_path.get_file()
		if commission.opponent == null or commission.opponent.part_effects == null:
			errs.append("%s: 상대나 그 part_effects가 비었다" % file)
			continue
		if commission.fit_opponent(commission.opponent).part_effects != commission.opponent.part_effects:
			errs.append("%s: fit_opponent가 효과를 잃었다" % file)

	_t203_day_scene(errs)
	_t203_practice_buttons(errs, trials)
	return _result(errs)


## 하루의 결투 씬: 일정의 첫 날 첫 손님을 맡은 판, 그리고 모든 일정의 모든 의뢰의 상대.
func _t203_day_scene(errs: Array[String]) -> void:
	var day := DayState.new(load(ECONOMY_PATH) as EconomyRules, load(DAY_PATH) as DayData)
	day.accept()
	var duel: Node = (load(DUEL_PATH) as PackedScene).instantiate()
	duel.set("day", day)
	duel.set("mouse_aim_enabled", false)
	duel.set("rng_seed", 1)
	_tree.root.add_child(duel)
	var core: DuelCore = duel.get("core")
	if core == null or core.opponent_data.part_effects == null:
		errs.append("하루의 결투 씬의 상대에 part_effects가 실리지 않았다")
	duel.free()
	var days := Array(DirAccess.get_files_at(DAY_DIR))
	days.sort()
	for file: String in days:
		var data := load(DAY_DIR.path_join(file.trim_suffix(".remap"))) as DayData
		if data == null:
			continue
		for commission in data.commissions:
			if commission.opponent == null or commission.opponent.part_effects == null:
				errs.append("%s: %s의 상대에 part_effects가 없다" % [file, commission.resource_path.get_file()])


## 연습 화면의 모든 버튼(자유 결투 · 패턴만 · 베기만)의 상대를 모든 단에서 읽는다.
func _t203_practice_buttons(errs: Array[String], trials: Array[OpponentData]) -> void:
	SelectScript._opening_day = 1
	SelectScript._style_tier = 0
	SelectScript._picked_opponent = 0
	var select: Node = (load(SELECT_PATH) as PackedScene).instantiate()
	_tree.root.add_child(select)
	for n in trials.size():
		select.call("pick_opponent", n)
		for tier in trials[n].tier_count():
			select.call("_on_tier_picked", tier)
			var grid := select.get("_trial_grid") as Node
			var seen := 0
			for child in grid.get_children():
				var button := child as Button
				if button == null:
					continue
				var bound := _bound_opponent(button)
				if bound == null:
					continue
				seen += 1
				var where := "%s %d단 %s" % [trials[n].display_name, tier + 1, button.name]
				if bound.part_effects == null or bound.part_effects != trials[n].part_effects:
					errs.append("[연습] %s: 버튼의 상대가 효과를 싣지 않았다" % where)
				var sent: OpponentData = select.call("_trial_copy", bound)
				if sent.part_effects == null or sent.part_effects != trials[n].part_effects:
					errs.append("[연습] %s: 결투로 넘기는 사본이 효과를 잃었다" % where)
			if seen == 0:
				errs.append("[연습] %s %d단: 상대가 묶인 버튼이 없다" % [trials[n].display_name, tier + 1])
	select.free()
	SelectScript._opening_day = 1
	SelectScript._style_tier = 0
	SelectScript._picked_opponent = 0


# ---------------------------------------------------------------- T204 다른 규칙과 만날 때

func t204_other_rules() -> String:
	var errs: Array[String] = []
	_t204_feint(errs)
	_t204_dive(errs)
	_t204_tiers(errs)
	_t204_spar(errs)
	_t204_close(errs)
	_t204_withdraw(errs)
	return _result(errs)


## 1. 헛손질: 걸음 간격 · 고리의 시각이 같은 배율이고, 속은 패턴은 덤을 쓰지 않고 남긴다.
func _t204_feint(errs: Array[String]) -> void:
	var opp := load(BEATRICE_PATH) as OpponentData
	var fx := opp.part_effects
	var route: AttackData = null
	var most := 0
	for atk in _all_routes(opp):
		if atk.chain.is_empty() or atk.sweep or atk.dive:
			continue
		var feints := 0
		for s in _f._strike_list(atk):
			if s.feint:
				feints += 1
		if feints > most:
			most = feints
			route = atk
	if route == null:
		errs.append("[헛손질] 베아트리체에 헛손질이 낀 길이 없다")
		return
	var solo := _f._solo(route)
	var strikes: Array[AttackData] = _f._strike_list(solo)
	var n := strikes.size()
	var reals := 0
	for s in strikes:
		if not s.feint:
			reals += 1
	var drill := _f._drill_opp(opp, solo)

	# (가) 팔을 스친 뒤: 둘째 · 셋째 패턴은 길어지고, 고리의 시각 = 실제 헛손질 · 타격의 시각.
	var arm := [opp.sword_side, DT.Height.MID]
	var used := [false]
	var counter := func(ev: Dictionary) -> Variant:
		if float(ev["recovery"]) > 0.0 and not used[0]:
			used[0] = true
			return arm
		return null
	var plans: Array = []
	var capture := func(c: DuelCore, _b: Variant) -> void: _capture_plans(c, plans)
	var run := _duel(drill, {"counter_fn": counter}, _stop_judged(3 * n), 60.0, capture)
	var core: DuelCore = run["core"]
	var judged: Array[Dictionary] = []
	for ev in core.record.events:
		if ev["type"] == DuelRecord.FEINT or ev["type"] == DuelRecord.STRIKE:
			judged.append(ev)
	var grazes := core.record.of_type(DuelRecord.ATTACK)
	if judged.size() < 3 * n or plans.size() < 3 or grazes.is_empty() or grazes[0].get("effect", &"") != &"arm_slow":
		errs.append("[헛손질·팔] 패턴 셋을 못 돌렸거나 팔 스침이 효과를 걸지 않았다 (판정 %d · 예비 %d)" % [judged.size(), plans.size()])
	else:
		if float(grazes[0]["t"]) > float((plans[1]["ev"] as Dictionary)["t"]):
			errs.append("[헛손질·팔] 팔 스침이 둘째 패턴보다 늦다")
		for k in 3:
			var factor := fx.arm_tell_multiplier if k > 0 else 1.0
			var tell: Dictionary = plans[k]["ev"]
			var times: Array = plans[k]["times"]
			if absf(float(tell["duration"]) - solo.tell_time * factor) > 1e-9 or bool(tell.get("slowed", false)) != (k > 0):
				errs.append("[헛손질·팔] 패턴%d 예비 %s (기대 %.4f, slowed %s)" % [k + 1, str(tell["duration"]), solo.tell_time * factor, k > 0])
			if times.size() != n:
				errs.append("[헛손질·팔] 패턴%d 고리의 시각이 %d개" % [k + 1, times.size()])
				continue
			for i in n:
				var ev: Dictionary = judged[k * n + i]
				if (ev["type"] == DuelRecord.FEINT) != strikes[i].feint:
					errs.append("[헛손질·팔] 패턴%d %d번째의 헛손질 여부가 길과 다르다" % [k + 1, i + 1])
				if absf(float(ev["t"]) - float(times[i])) > TIME_TOL:
					errs.append("[헛손질·팔] 패턴%d %d번째 고리의 시각 %.3f != 실제 %.3f" % [k + 1, i + 1, float(times[i]), float(ev["t"])])
				if i > 0:
					var gap := float(ev["t"]) - float((judged[k * n + i - 1] as Dictionary)["t"])
					if absf(gap - strikes[i].tell_time * factor) > TIME_TOL or gap < MIN_STEP_GAP - TIME_TOL:
						errs.append("[헛손질·팔] 패턴%d %d번째 간격 %.3f (기대 %.3f)" % [k + 1, i + 1, gap, strikes[i].tell_time * factor])

	# (나) 다리를 스친 뒤 속아서 끝난 패턴은 덤을 쓰지 않고 남기고, 그다음 패리로 끝난 패턴에서 쓴다.
	var low := [DT.Direction.CENTER, DT.Height.LOW]
	var spent := [false]
	var holder: Array = []
	# 다리가 열리는 하단 속임으로 고정하고 세 번째 패리에서 덤을 확인한다.
	var low_route := solo.duplicate() as AttackData
	low_route.heights = [DT.Height.LOW]
	var leg_drill := _f._drill_opp(opp, low_route)
	var guard_fn := func(_a: AttackData, index: int) -> StringName: return &"parry" if index == 3 else &"hold"
	var bite_fn := func(_a: AttackData) -> bool: return not holder.is_empty() and holder[0].tells_seen == 2
	var leg_counter := func(ev: Dictionary) -> Variant:
		if float(ev["recovery"]) > 0.0 and not spent[0]:
			spent[0] = true
			return low
		return null
	var snap := {}
	var take_bot := func(_c: DuelCore, bot: Variant) -> void: holder.append(bot)
	var snapshot := func(c: DuelCore) -> void:
		if not snap.has("p2") and c.record.of_type(DuelRecord.STRIKE).size() >= 2 * reals:
			snap["p2"] = c.brain.parry_charges
	var stop_reals := func(c: DuelCore) -> bool: return c.record.of_type(DuelRecord.STRIKE).size() >= 3 * reals
	var legs := _duel(leg_drill, {"guard_fn": guard_fn, "bite_fn": bite_fn, "counter_fn": leg_counter}, stop_reals, 90.0, take_bot, snapshot)
	holder.clear()  # 봇 -> 설정 -> bite_fn -> holder -> 봇 고리를 끊는다
	var lcore: DuelCore = legs["core"]
	var all := lcore.record.of_type(DuelRecord.STRIKE)
	var leg_hits := lcore.record.of_type(DuelRecord.ATTACK).filter(func(ev: Dictionary) -> bool: return ev.get("effect", &"") == &"legs_parry")
	if all.size() < 3 * reals or leg_hits.is_empty() or not snap.has("p2"):
		errs.append("[헛손질·다리] 패턴 셋을 못 돌렸거나 다리 스침이 덤을 걸지 않았다 (타격 %d)" % all.size())
		return
	for i in 2 * reals:
		if (all[i] as Dictionary).has("leg_bonus"):
			errs.append("[헛손질·다리] 앞의 두 패턴의 %d번째 타격에 leg_bonus가 있다" % (i + 1))
	var bitten: Dictionary = all[2 * reals - 1]
	if not bool(bitten.get("bitten", false)) or float(bitten["recovery"]) != 0.0:
		errs.append("[헛손질·다리] 둘째 패턴이 속아서 끝나지 않았다: %s" % str({"bitten": bitten.get("bitten"), "recovery": bitten["recovery"]}))
	if int(snap["p2"]) != fx.legs_parry_charges:
		errs.append("[헛손질·다리] 속은 패턴 뒤 덤이 %d번 (기대 %d, 남겨야 한다)" % [int(snap["p2"]), fx.legs_parry_charges])
	var last: Dictionary = all[3 * reals - 1]
	var want_recovery := solo.recovery_time + opp.parried_recovery_bonus + fx.legs_open_time_bonus
	if int(last["result"]) != DT.StrikeResult.PARRIED or last.get("leg_bonus", &"") != &"time" or absf(float(last["recovery"]) - want_recovery) > 1e-6:
		errs.append("[헛손질·다리] 셋째 패턴의 마지막 %s (기대 패리 · time · 빈틈 %.2f)" % [str({"r": last["result"], "b": last.get("leg_bonus"), "rec": last["recovery"]}), want_recovery])
	if lcore.brain.parry_charges != 0:
		errs.append("[헛손질·다리] 패리한 뒤에도 덤이 남았다")


## 2. 뛰어들기: 예비 동작이 같은 배율이고, 헛친 뛰어들기는 덤을 쓰지 않는다. 막거나 패리하면 보통 공격과 같다.
func _t204_dive(errs: Array[String]) -> void:
	var opp := load(LORENZO_PATH) as OpponentData
	var fx := opp.part_effects
	var route: AttackData = null
	for atk in _all_routes(opp):
		if atk.dive and atk.chain.is_empty():
			route = atk
			break
	if route == null:
		errs.append("[뛰어들기] 로렌초에 뛰어드는 찌르기가 없다")
		return
	var drill := _f._drill_opp(opp, _f._solo(route))
	var plans: Array = []
	var slow := func(c: DuelCore, _b: Variant) -> void:
		c.brain.slow_tells_left = fx.arm_slow_tells
		_capture_plans(c, plans)
	var slowed := _duel(drill, {}, _f._stop_strikes(1), 20.0, slow)
	var strikes_a := (slowed["core"] as DuelCore).record.of_type(DuelRecord.STRIKE)
	if plans.is_empty() or strikes_a.is_empty():
		errs.append("[뛰어들기·팔] 예비 동작이나 타격이 없다")
	else:
		var tell: Dictionary = plans[0]["ev"]
		if absf(float(tell["duration"]) - route.tell_time * fx.arm_tell_multiplier) > 1e-9 or not bool(tell.get("slowed", false)):
			errs.append("[뛰어들기·팔] 예비 %s (기대 %.4f, slowed)" % [str(tell["duration"]), route.tell_time * fx.arm_tell_multiplier])
		if absf(float((strikes_a[0] as Dictionary)["t"]) - (float(tell["t"]) + float(tell["duration"]))) > 1e-6:
			errs.append("[뛰어들기·팔] 타격 시각이 예비 동작이 끝나는 때가 아니다")

	var charge := func(c: DuelCore, _b: Variant) -> void: c.brain.parry_charges = fx.legs_parry_charges
	var whiff := _duel(drill, {"guard_fn": _mode(&"retreat")}, _f._stop_strikes(1), 20.0, charge)
	var wcore: DuelCore = whiff["core"]
	var wstrikes := wcore.record.of_type(DuelRecord.STRIKE)
	if wstrikes.is_empty() or int((wstrikes[0] as Dictionary)["result"]) != DT.StrikeResult.WHIFF:
		errs.append("[뛰어들기·헛침] 헛친 판이 아니다")
	elif (wstrikes[0] as Dictionary).has("leg_bonus") or wcore.brain.parry_charges != fx.legs_parry_charges:
		errs.append("[뛰어들기·헛침] 헛친 뛰어들기가 덤을 썼다 (남은 %d)" % wcore.brain.parry_charges)

	var parried := _duel(drill, {"guard_fn": _mode(&"parry")}, _f._stop_strikes(1), 20.0, charge)
	var pstrikes := (parried["core"] as DuelCore).record.of_type(DuelRecord.STRIKE)
	if pstrikes.is_empty() or int((pstrikes[0] as Dictionary)["result"]) != DT.StrikeResult.PARRIED or (pstrikes[0] as Dictionary).get("leg_bonus", &"") != &"time":
		errs.append("[뛰어들기·패리] 패리한 뛰어들기가 보통 공격처럼 덤을 쓰지 않았다")


## 3. 단: 하루의 상대마다 마지막 단에서 팔 둔함이 걸려도 예비 동작이 원래 값 이상이고 타격 사이가 0.55초 이상이다.
func _t204_tiers(errs: Array[String]) -> void:
	for path in _opponent_files():
		var base := load(path) as OpponentData
		var last := base.at_tier(base.tier_count())
		var who := "%s %d단" % [base.display_name, base.tier_count()]
		if last.part_effects == null or last.part_effects != base.part_effects:
			errs.append("[단] %s: 마지막 단의 사본이 효과를 잃었다" % who)
			continue
		var plans: Array = []
		var slow := func(c: DuelCore, _b: Variant) -> void:
			c.brain.slow_tells_left = base.part_effects.arm_slow_tells
			_capture_plans(c, plans)
		_duel(last.with_opening(1.0), {}, _stop_tells(3), 80.0, slow)
		if plans.size() < 3:
			errs.append("[단] %s: 예비 동작을 %d번만 봤다" % [who, plans.size()])
			continue
		for k in 3:
			var tell: Dictionary = plans[k]["ev"]
			var atk := tell["attack"] as AttackData
			var times: Array = plans[k]["times"]
			if not bool(tell.get("slowed", false)) or float(tell["duration"]) < atk.tell_time - 1e-9:
				errs.append("[단] %s 예비%d: %s의 예비 %.3f가 원래 %.3f보다 짧거나 느려지지 않았다" % [who, k + 1, atk.attack_name, float(tell["duration"]), atk.tell_time])
			for i in range(1, times.size()):
				if float(times[i]) - float(times[i - 1]) < MIN_STEP_GAP - 1e-9:
					errs.append("[단] %s 예비%d: %d번째 타격 사이가 %.3f초" % [who, k + 1, i + 1, float(times[i]) - float(times[i - 1])])


## 4. 대련: 효과가 걸려도 점수 · 설명 줄이 같고, 무너진 상대를 치면 0점이다.
func _t204_spar(errs: Array[String]) -> void:
	var commission := load(SPAR_PATH) as Commission
	var opp := commission.fit_opponent(commission.opponent)
	if opp.part_effects == null:
		errs.append("[대련] 상대에 part_effects가 없다")
		return
	var arm := [opp.sword_side, DT.Height.MID]
	var low := [DT.Direction.CENTER, DT.Height.LOW]
	var torso := [DT.Direction.CENTER, DT.Height.MID]
	for wound in [false, true]:
		var extra := {"guard_fn": _mode(&"parry")}
		if wound:
			extra["finisher"] = torso
		var core: DuelCore = _h._make_core(opp, 1, commission.conditions, false)
		var bot := Bot.new(core, _sequence_cfg([arm, low, low], extra))
		while not core.ended and core.time < 120.0:
			core.tick(DELTA)
			bot.update()
		var label := "대련·상처" if wound else "대련"
		var plain := _stripped(core.record)
		if _effect_count(core.record) == 0:
			errs.append("[%s] 효과가 걸린 판이 아니다" % label)
		if commission.evaluate(core.record) != commission.evaluate(plain) or commission.explain(core.record) != commission.explain(plain):
			errs.append("[%s] 점수나 설명 줄이 효과 칸에 흔들린다 (%d / %d)" % [label, commission.evaluate(core.record), commission.evaluate(plain)])
		if wound:
			var hit := core.record.of_type(DuelRecord.ATTACK).filter(func(ev: Dictionary) -> bool: return ev["result"] == DT.AttackResult.HIT)
			if hit.is_empty():
				errs.append("[대련·상처] 무너진 상대를 치지 못한 판이다")
			elif commission.evaluate(core.record) != 0:
				errs.append("[대련·상처] 무너진 상대를 쳤는데 %d점이다 (기대 0)" % commission.evaluate(core.record))


## 5. 밀착: 팔 둔함 x1.25와 밀착 x0.8이 곱해진다.
func _t204_close(errs: Array[String]) -> void:
	var opp := load(BARTOLO_PATH) as OpponentData
	var fx := opp.part_effects
	var route: AttackData = null
	for atk in opp.attacks:
		if atk.chain.is_empty() and not atk.dive and not atk.feint and not atk.withdraw:
			route = atk
			break
	if route == null:
		errs.append("[밀착] 바르톨로의 단발 공격이 없다")
		return
	var drill := _f._drill_opp(opp, _f._solo(route))
	for slowed in [true, false]:
		var plans: Array = []
		var setup := func(c: DuelCore, _b: Variant) -> void:
			c.distance = DT.Distance.CLOSE
			c._refresh_approach(0.0)
			c.brain.slow_tells_left = fx.arm_slow_tells if slowed else 0
			_capture_plans(c, plans)
		_duel(drill, {}, _stop_tells(1), 20.0, setup, Callable(), false)
		if plans.is_empty():
			errs.append("[밀착] 예비 동작이 없다")
			continue
		var want := route.tell_time * drill.close_tell_multiplier * (fx.arm_tell_multiplier if slowed else 1.0)
		var got := float((plans[0]["ev"] as Dictionary)["duration"])
		if absf(got - want) > 1e-9:
			errs.append("[밀착·%s] 예비 %.4f (기대 %.4f)" % ["팔 둔함" if slowed else "보통", got, want])


## 6. 치고 빠지기(굴리엘모): 시각은 같은 배율, 빠지는 때는 그대로, 덤은 빈틈을 늘리고, 패리한 빈틈의 머리는 닫혀 있다.
func _t204_withdraw(errs: Array[String]) -> void:
	var opp := load(GUGLIELMO_PATH) as OpponentData
	var fx := opp.part_effects
	var route: AttackData = null
	for atk in _all_routes(opp):
		if atk.withdraw and not atk.chain.is_empty():
			route = atk
			break
	if route == null:
		errs.append("[치고 빠지기] 굴리엘모에 빠지는 길이 없다")
		return
	var solo := _f._solo(route)
	var strikes: Array[AttackData] = _f._strike_list(solo)
	var n := strikes.size()
	var drill := _f._drill_opp(opp, solo)

	# (ㄱ) 팔 둔함: 예비 · 걸음 간격 · 고리의 시각이 x1.25, 물러남은 마지막 타격과 같은 시각의 한 칸이다.
	var plans: Array = []
	var slow := func(c: DuelCore, _b: Variant) -> void:
		c.brain.slow_tells_left = fx.arm_slow_tells
		_capture_plans(c, plans)
	var run := _duel(drill, {}, _f._stop_strikes(n), 40.0, slow)
	var core: DuelCore = run["core"]
	var got := core.record.of_type(DuelRecord.STRIKE)
	if got.size() < n or plans.is_empty():
		errs.append("[치고 빠지기·팔] 타격 %d개뿐이다" % got.size())
	else:
		var tell: Dictionary = plans[0]["ev"]
		var times: Array = plans[0]["times"]
		if absf(float(tell["duration"]) - solo.tell_time * fx.arm_tell_multiplier) > 1e-9:
			errs.append("[치고 빠지기·팔] 예비 %s (기대 %.4f)" % [str(tell["duration"]), solo.tell_time * fx.arm_tell_multiplier])
		for i in n:
			if absf(float((got[i] as Dictionary)["t"]) - float(times[i])) > TIME_TOL:
				errs.append("[치고 빠지기·팔] %d번째 고리의 시각 %.3f != 실제 %.3f" % [i + 1, float(times[i]), float((got[i] as Dictionary)["t"])])
			if i > 0:
				var gap := float((got[i] as Dictionary)["t"]) - float((got[i - 1] as Dictionary)["t"])
				if absf(gap - strikes[i].tell_time * fx.arm_tell_multiplier) > TIME_TOL:
					errs.append("[치고 빠지기·팔] %d번째 간격 %.3f (기대 %.3f)" % [i + 1, gap, strikes[i].tell_time * fx.arm_tell_multiplier])
		var hops: Array[Dictionary] = []
		for ev in core.record.of_type(DuelRecord.DISTANCE):
			if ev.get("by", "") == "withdraw":
				hops.append(ev)
		if hops.size() != 1 or absf(float(hops[0]["t"]) - float((got[n - 1] as Dictionary)["t"])) > 1e-6 or int(hops[0]["distance"]) != DT.Distance.FAR:
			errs.append("[치고 빠지기·팔] 물러남 %d번 (기대 마지막 타격과 같은 시각의 한 칸)" % hops.size())

	# (ㄴ) 다리 덤: 마지막을 패리하면 빈틈이 legs_open_time_bonus만큼 길고 물러남은 그대로 한 칸이다.
	var parry_cfg := {"guard_fn": _mode(&"parry")}
	var charge := func(c: DuelCore, _b: Variant) -> void: c.brain.parry_charges = fx.legs_parry_charges
	var with_run := _duel(drill, parry_cfg, _f._stop_strikes(n), 40.0, charge)
	var base_run := _duel(drill, parry_cfg, _f._stop_strikes(n), 40.0)
	var wcore: DuelCore = with_run["core"]
	var bcore: DuelCore = base_run["core"]
	var with_strikes := wcore.record.of_type(DuelRecord.STRIKE)
	var base_strikes := bcore.record.of_type(DuelRecord.STRIKE)
	if with_strikes.size() < n or base_strikes.size() < n:
		errs.append("[치고 빠지기·다리] 타격이 모자란다 (%d / %d)" % [with_strikes.size(), base_strikes.size()])
		return
	var wl: Dictionary = with_strikes[n - 1]
	var bl: Dictionary = base_strikes[n - 1]
	if int(wl["result"]) != DT.StrikeResult.PARRIED or int(bl["result"]) != DT.StrikeResult.PARRIED:
		errs.append("[치고 빠지기·다리] 마지막이 패리가 아니다")
	if wl.get("leg_bonus", &"") != &"time" or absf(float(wl.get("leg_time", 0.0)) - fx.legs_open_time_bonus) > 1e-9 \
			or absf(float(wl["recovery"]) - float(bl["recovery"]) - fx.legs_open_time_bonus) > 1e-6:
		errs.append("[치고 빠지기·다리] 덤 %s · 빈틈 %.2f / 덤 없는 %.2f (기대 +%.2f)" % [str(wl.get("leg_bonus")), float(wl["recovery"]), float(bl["recovery"]), fx.legs_open_time_bonus])
	var whops := wcore.record.of_type(DuelRecord.DISTANCE).filter(func(ev: Dictionary) -> bool: return ev.get("by", "") == "withdraw")
	if whops.size() != 1 or absf(float((whops[0] as Dictionary)["t"]) - float(wl["t"])) > 1e-6:
		errs.append("[치고 빠지기·다리] 덤이 붙어도 물러남이 한 칸 · 같은 시각이 아니다 (%d번)" % whops.size())

	# (ㄷ) 머리: 치고 빠지기는 큰 공격이 아니라 패리한 빈틈에서도 머리가 닫혀 있고, 벗긴 사본에서는 열린다.
	# 머리 찌르기의 예비가 0.4초라 "회수 시작 +0.2초"에 닿게 누를 수 없어, 판정 시각을 넣은 판정 함수(_verdict)로 본다.
	var plain_run := _duel(drill.with_part_effects(null), parry_cfg, _f._stop_strikes(n), 40.0)
	var pcore: DuelCore = plain_run["core"]
	var probe_time := float(wl["t"]) + 0.2
	var guarded: int = wcore._verdict(DT.Part.HEAD, false, DT.Distance.ENGAGE, DT.OpponentState.RECOVERY, wcore.brain.state_end, probe_time)
	var reached: int = pcore._verdict(DT.Part.HEAD, false, DT.Distance.ENGAGE, DT.OpponentState.RECOVERY, pcore.brain.state_end, probe_time)
	if wcore.brain.state != DT.OpponentState.RECOVERY or guarded != DT.Forecast.HEAD_GUARDED:
		errs.append("[치고 빠지기·머리] 패리한 빈틈의 머리가 닫혀 있지 않다 (판정 %d)" % guarded)
	if reached != DT.Forecast.REACH:
		errs.append("[치고 빠지기·머리] 효과를 벗긴 사본의 패리한 빈틈에서 머리가 닿지 않는다 (판정 %d)" % reached)


# ---------------------------------------------------------------- T205 모든 의뢰의 채점 불변

func t205_all_commissions() -> String:
	var errs: Array[String] = []
	var commissions := CommissionLibrary.load_tree(COMMISSION_DIR)
	if commissions.is_empty():
		return "의뢰를 하나도 읽지 못했다"
	var torso := [DT.Direction.CENTER, DT.Height.MID]
	var low := [DT.Direction.CENTER, DT.Height.LOW]
	var parry := _mode(&"parry")
	for commission in commissions:
		var file := commission.resource_path.get_file()
		if commission.opponent == null:
			errs.append("%s: 상대가 없다" % file)
			continue
		var opp := commission.fit_opponent(commission.opponent)
		if opp.part_effects == null:
			errs.append("%s: 상대에 part_effects가 없다" % file)
			continue
		var arm := [opp.sword_side, DT.Height.MID]
		var effect_runs := 0
		for bot_kind in 3:
			for seed_value in SIM_SEEDS:
				var cfg: Dictionary
				match bot_kind:
					0:
						cfg = Bot.first_blood_cfg()
					1:
						cfg = _sequence_cfg([arm], {"guard_fn": parry, "finisher": torso})
					_:
						cfg = _sequence_cfg([low], {"guard_fn": parry, "finisher": torso})
				var core: DuelCore = _h._make_core(opp, seed_value, commission.conditions, commission.opponent_wears_hat)
				var bot := Bot.new(core, cfg)
				while not core.ended and core.time < _rules().time_limit + 5.0:
					core.tick(DELTA)
					bot.update()
				var label := "%s 봇%d 씨앗%d" % [file, bot_kind, seed_value]
				if not core.ended:
					errs.append("[%s] 판이 끝나지 않았다" % label)
					continue
				var plain := _stripped(core.record)
				if commission.evaluate(core.record) != commission.evaluate(plain):
					errs.append("[%s] 점수가 효과 칸에 흔들린다 %d != %d" % [label, commission.evaluate(core.record), commission.evaluate(plain)])
				if commission.explain(core.record) != commission.explain(plain):
					errs.append("[%s] 설명 줄이 효과 칸에 흔들린다" % label)
				if bot_kind > 0 and _effect_count(core.record) > 0:
					effect_runs += 1
		if effect_runs == 0:
			errs.append("[%s] 팔·다리 봇의 어느 판에도 효과가 걸리지 않았다" % file)
	return _result(errs)


# ---------------------------------------------------------------- T206 아고스티노의 예외(결정 903)

## 마지막 타격 뒤의 머리 찌르기(위 가운데) 한 번. 누른 때는 타격 d초 뒤이고 판정은 거기에 예비 0.4초를 더한 때다.
func _head_shot(core: DuelCore, strike: Dictionary, d: float) -> Dictionary:
	return _press_after({"core": core, "strike": strike}, DT.Direction.CENTER, DT.Height.HIGH, d)


## 한 길의 마지막 걸음만 패리한(또는 쥐고만 막은) 판의 코어와 마지막 타격.
func _last_beat(opp: OpponentData, solo: AttackData, parry_last: bool) -> Dictionary:
	var n := 1 + solo.chain.size()
	var cfg := {"step_fn": _f._step_only(n - 1, &"parry")} if parry_last else {}
	var core: DuelCore = _f._play(_f._drill_opp(opp, solo), cfg, _f._stop_strikes(n), 30.0)
	var strikes := core.record.of_type(DuelRecord.STRIKE)
	return {"core": core, "strike": strikes[n - 1] if strikes.size() >= n else {}}


func _chain_root(opp: OpponentData) -> AttackData:
	for atk in _f._signature_roots(opp.attacks):
		if not atk.chain.is_empty():
			return atk
	return null


func _big_attack(opp: OpponentData) -> AttackData:
	# 큰 베기가 가방으로 간 상대(계획 R05c)는 attacks에서 찾는다.
	for atk in opp.attacks:
		if atk.is_big and atk.chain.is_empty() and atk.variants.is_empty() and atk.needs_raised_guard:
			return atk
	for habit in opp.habits:
		if habit.response != null and habit.response.is_big:
			return habit.response
	return null


func t206_agostino_exception() -> String:
	var errs: Array[String] = []
	var ago := load(AGOSTINO_PATH) as OpponentData
	var bartolo := load(BARTOLO_PATH) as OpponentData
	var root := _chain_root(ago)
	var bart_root := _chain_root(bartolo)
	var big := _big_attack(ago)
	var bart_big := _big_attack(bartolo)
	if root == null or bart_root == null or big == null or bart_big == null:
		return "엇박 찌르기 · 이어 베기 · 큰 베기를 찾지 못했다"
	var solo := _f._solo(root)
	var orig_fx := load(EFFECTS_PATH) as PartEffectData

	# 1. 마지막 박을 패리한 회수: 길이 = 길의 끝 빈틈 + 패리 덤(1.40초), 머리가 열려 있고 이르게도 늦게도 스침(2칸)이다.
	var parried := _last_beat(ago, solo, true)
	var pstrike: Dictionary = parried["strike"]
	var pcore: DuelCore = parried["core"]
	if pstrike.is_empty() or int(pstrike["result"]) != DT.StrikeResult.PARRIED:
		errs.append("[1] 마지막 박을 패리하지 못했다")
	else:
		var want := solo.recovery_time + ago.parried_recovery_bonus
		if absf(float(pstrike["recovery"]) - want) > 0.01 or not pcore.brain.wide_open:
			errs.append("[1] 빈틈 %.2f (기대 %.2f) · 크게 열림 %s" % [float(pstrike["recovery"]), want, pcore.brain.wide_open])
		var status := _status_text(pcore)
		if status != "머리가 열렸다!":
			errs.append("[1] 회수의 상태 글자가 '%s'다 (기대 머리가 열렸다!)" % status)
		# 판정 시각은 회수 시작 +0.4초(바로 누름)와 +1.0초(원본의 0.9초 창 밖, 회수 1.40초 안).
		for d in [0.0, 0.6]:
			var again := _last_beat(ago, solo, true)
			var shot := _head_shot(again["core"], again["strike"], d)
			if shot.is_empty() or int(shot["result"]) != DT.AttackResult.GRAZE or int(shot["part"]) != DT.Part.HEAD or int(shot["cells"]) != 2 or bool(shot["dodged"]):
				errs.append("[1] 판정 +%.1f초의 머리 찌르기가 스침(2칸)이 아니다: %s" % [0.4 + d, str(shot)])

	# 2. 같은 패턴을 쥐고만 막은 회수(길의 끝 빈틈 그대로): 머리는 피하고 열린 다리에는 닿는다.
	var held := _last_beat(ago, solo, false)
	var hstrike: Dictionary = held["strike"]
	if hstrike.is_empty() or int(hstrike["result"]) != DT.StrikeResult.BLOCKED or absf(float(hstrike["recovery"]) - solo.recovery_time) > 0.01:
		errs.append("[2] 쥐고만 막은 마지막 타격이 막힘 · %.2f초가 아니다" % solo.recovery_time)
	else:
		var hcore: DuelCore = held["core"]
		if hcore.head_open_at(hcore.time):
			errs.append("[2] 쥐고만 막은 회수에 머리가 열려 있다")
		if _status_text(hcore) != "빈틈":
			errs.append("[2] 쥐고만 막은 회수의 상태 글자가 '빈틈'이 아니다")
		var head := _head_shot(hcore, hstrike, 0.05)
		if head.is_empty() or not bool(head["dodged"]):
			errs.append("[2] 쥐고만 막은 회수의 머리 찌르기가 피해지지 않았다: %s" % str(head))
		var again := _last_beat(ago, solo, false)
		var leg := _press_after({"core": again["core"], "strike": again["strike"]}, DT.Direction.CENTER, DT.Height.LOW, 0.05)
		if leg.is_empty() or int(leg["result"]) != DT.AttackResult.GRAZE or int(leg["part"]) != DT.Part.LEGS:
			errs.append("[2] 쥐고만 막은 회수의 다리 찌르기가 닿지 않았다: %s" % str(leg))

	# 3. 큰 베기를 막은 회수: 그에게는 시간 창이 없어 판정이 회수 시작 +1.0초여도(원본은 0.9초까지) 머리가 닿는다. 바르톨로는 피한다.
	for who in [[ago, big, true], [bartolo, bart_big, false]]:
		var opp: OpponentData = who[0]
		var core: DuelCore = _f._play(_f._drill_opp(opp, _f._solo(who[1])), {}, _f._stop_strikes(1), 30.0)
		var strikes := core.record.of_type(DuelRecord.STRIKE)
		if strikes.is_empty() or int((strikes[0] as Dictionary)["result"]) != DT.StrikeResult.BLOCKED or float((strikes[0] as Dictionary)["recovery"]) < 1.2:
			errs.append("[3] %s의 큰 베기를 막은 회수가 길지 않다" % opp.display_name)
			continue
		var late := _head_shot(core, strikes[0], 0.6)
		var opened := not late.is_empty() and not bool(late["dodged"]) and int(late["result"]) == DT.AttackResult.GRAZE
		if opened != bool(who[2]):
			errs.append("[3] %s: 큰 베기 뒤 +1.0초의 머리가 %s (기대 %s)" % [opp.display_name, "닿는다" if opened else "피한다", "닿는다" if who[2] else "피한다"])

	# 4. 대조: 바르톨로(원본 파일)가 마지막을 패리한 이어 베기 회수에서는 머리를 피한다.
	var bsolo := _f._solo(bart_root)
	var bp := _last_beat(bartolo, bsolo, true)
	var bstrike: Dictionary = bp["strike"]
	if bstrike.is_empty() or int(bstrike["result"]) != DT.StrikeResult.PARRIED:
		errs.append("[4] 바르톨로의 마지막 타격을 패리하지 못했다")
	else:
		var bcore: DuelCore = bp["core"]
		if bcore.head_open_at(bcore.time):
			errs.append("[4] 바르톨로의 패리한 회수에 머리가 열려 있다")
		var bshot := _head_shot(bcore, bstrike, 0.0)
		if bshot.is_empty() or not bool(bshot["dodged"]):
			errs.append("[4] 바르톨로의 패리한 회수의 머리 찌르기가 피해지지 않았다: %s" % str(bshot))

	# 5. 팔 · 다리의 효과는 원본과 같게 걸린다: 팔 스침 뒤 예비 x배율, 다리를 노리는 예비 +legs_windup_extra.
	var ago_fx := ago.part_effects
	if ago_fx.arm_tell_multiplier != orig_fx.arm_tell_multiplier or ago_fx.legs_windup_extra != orig_fx.legs_windup_extra:
		errs.append("[5] 아고스티노의 팔 · 다리 값이 원본과 다르다")
	var plans: Array = []
	var slow := func(c: DuelCore, _b: Variant) -> void:
		c.brain.slow_tells_left = orig_fx.arm_slow_tells
		_capture_plans(c, plans)
	_duel(_f._drill_opp(ago, solo), {}, _stop_tells(1), 20.0, slow)
	if plans.is_empty() or absf(float((plans[0]["ev"] as Dictionary)["duration"]) - solo.tell_time * orig_fx.arm_tell_multiplier) > 1e-9:
		errs.append("[5] 팔 둔함의 예비가 원본의 x%.2f가 아니다" % orig_fx.arm_tell_multiplier)
	var wcore: DuelCore = _h._make_core(_f._drill_opp(ago, solo), 1, [], false)
	wcore.distance = DT.Distance.ENGAGE
	var low_windup := wcore.attack_windup(DT.Direction.CENTER, DT.Height.LOW)
	var want_low := wcore.weapon.windup_for(DT.Direction.CENTER, DT.Height.LOW, DT.Distance.ENGAGE) + orig_fx.legs_windup_extra
	if absf(low_windup - want_low) > 1e-9:
		errs.append("[5] 다리를 노리는 예비 %.3f (기대 %.3f)" % [low_windup, want_low])

	# 6. 글: 도움말 셋째 줄과 피함의 글은 지금 글("패리했거나 큰 공격 뒤에만")이다.
	var weapon := load(WEAPON_PATH) as WeaponData
	var help := DuelHud.help_text(ago, false, false, weapon)
	if not help.contains(HEAD_OLD) or help.contains(HEAD_NEW):
		errs.append("[6] 아고스티노의 도움말 머리 글이 옛 글이 아니다")
	if _dodge_line(_f._drill_opp(ago, solo)) != DODGE_OLD:
		errs.append("[6] 아고스티노의 피함 글이 옛 글이 아니다")
	return _result(errs)


# ================================================================ T207 칼이 지나간 자리(계획 R02c 결정 997·998 — R02b의 901을 고쳐 씀)

const TRAIL_VIEW_PATH := "res://scenes/duel/opponent_view.tscn"


func _trail_frame(view: OpponentView, core: DuelCore, atk: AttackData, start: float, dur: float, p: float,
		delta := 0.0) -> void:
	var brain := core.brain
	core.distance = DT.Distance.ENGAGE
	brain.state = DT.OpponentState.TELL
	brain.current_attack = atk
	brain.tell_duration = dur
	brain.state_start = start
	brain.state_end = start + dur
	core.time = start + p * dur
	view.update_view(core, start + p * dur, delta)


func _trail_head_gap(view: OpponentView) -> float:
	var pts: PackedVector2Array = view.trail_live().get("pts", PackedVector2Array())
	if pts.is_empty():
		return INF
	return view.to_global(pts[pts.size() - 1]).distance_to(view.sword_tip_global())


func t207_trail() -> String:
	var errs: Array[String] = []
	var opp: OpponentData = load(OPPONENT_PATHS[0])
	var weapon := load(WEAPON_PATH) as WeaponData
	var view := (load(TRAIL_VIEW_PATH) as PackedScene).instantiate() as OpponentView
	_tree.root.add_child(view)
	view.anchor = Vector2(640.0, 446.4)
	view.setup(opp, weapon, false)
	var trail := view.get_node("Trail") as CanvasItem
	var core := States.make_core(false)
	# 머리가 칼끝에 붙는 검사는 trail_line이 아닌 갈래(베기)에 건다. 찌르기는 ⑧.
	var thrust: AttackData = null
	var real_thrust: AttackData = null
	for atk in opp.attacks:
		if atk.is_big or not atk.chain.is_empty() or atk.dive:
			continue
		if atk.direction != DT.Direction.CENTER and thrust == null:
			thrust = atk
		elif atk.direction == DT.Direction.CENTER and real_thrust == null:
			real_thrust = atk
	var data := view.swing
	var dur := thrust.tell_time
	var he := OpponentMotion.hold_end(dur, weapon.parry_window, opp)
	var start := States.NOW - dur
	var mid := he + 0.4 * (1.0 - he)
	var tick := 1.0 / 60.0
	# ① 처음에는 숨어 있고 고리보다 아래 층이다. 휘두름이 시작되기 전에도 숨어 있다.
	if trail.visible or trail.z_index >= (view.get("_ring") as Node2D).z_index:
		errs.append("궤적 노드가 처음부터 보이거나 고리보다 위 층이다")
	_trail_frame(view, core, thrust, start, dur, he - tick / dur)
	if trail.visible or not view.trail_live().is_empty():
		errs.append("휘두름이 시작되기 전에 궤적이 서 있다")
	# ② 휘두름 중에는 보이고 머리가 칼끝에 있다.
	_trail_frame(view, core, thrust, start, dur, mid)
	if not trail.visible:
		errs.append("휘두름 중에 궤적이 보이지 않는다")
	if _trail_head_gap(view) > 1.0:
		errs.append("머리가 칼끝에서 %.2fpx" % _trail_head_gap(view))
	if (view.trail_live().get("pts", PackedVector2Array()) as PackedVector2Array).size() != data.trail_steps + 1:
		errs.append("살아 있는 궤적의 점 수가 trail_steps + 1이 아니다")
	# ③ state_end를 넘으면 얼고, tick마다 나아가면 trail_fade 뒤 숨는다. 얼린 점은 움직이지 않는다.
	_trail_frame(view, core, thrust, start, dur, 1.0)
	var end := core.brain.state_end
	view.update_view(core, States.to_idle(core, end, end + tick), tick)
	var frozen := view.trail_frozen()
	if frozen.size() != 1 or not trail.visible or not view.trail_live().is_empty():
		errs.append("state_end 뒤 궤적이 얼지 않았다 (언 것 %d)" % frozen.size())
	else:
		var first_pts: PackedVector2Array = frozen[0]["pts"]
		var ticks := 1
		while trail.visible and ticks < 20:
			ticks += 1
			view.update_view(core, States.to_idle(core, end, end + tick * ticks), tick)
			if trail.visible and view.trail_frozen().size() == 1 and (view.trail_frozen()[0]["pts"] as PackedVector2Array) != first_pts:
				errs.append("언 궤적이 움직인다")
				break
		if trail.visible or ticks < int(data.trail_fade * 60.0) or ticks > int(data.trail_fade * 60.0) + 2:
			errs.append("언 궤적이 %d tick 뒤 숨는다(기대 약 %d)" % [ticks, int(data.trail_fade * 60.0)])
	# 끊김: 새 start가 추적하던 state_end보다 앞이면 얼리지 않고 곧바로 지운다.
	view.setup(opp, weapon, false)
	_trail_frame(view, core, thrust, States.NOW - mid * dur, dur, mid)
	var cut_end := core.brain.state_end
	view.update_view(core, States.to_idle(core, cut_end - 0.2, cut_end - 0.1), tick)
	if trail.visible or not view.trail_frozen().is_empty():
		errs.append("끊긴 예비 동작의 궤적이 남았다")
	# ④ 헛손질: 같은 때 보이고 흰 점선·엷게, 걸음이 바뀌면 얼고 옅어진다. 빨강이 아니다.
	var feint := thrust.duplicate() as AttackData
	feint.feint = true
	view.setup(opp, weapon, false)
	_trail_frame(view, core, feint, start, dur, mid)
	var live := view.trail_live()
	if not trail.visible or _trail_head_gap(view) > 1.0:
		errs.append("헛손질의 궤적이 보이지 않거나 머리가 칼끝에 있지 않다")
	elif (live["color"] as Color) != Color.WHITE or live["color"] == OpponentView.COLOR_STRIKE:
		errs.append("헛손질의 궤적이 흰색이 아니다")
	elif absf(float(live["head_alpha"]) - data.trail_feint_alpha) > 0.0001 or int(live["runs"]) != data.trail_dashes:
		errs.append("헛손질의 궤적: 머리 알파 %.2f, 토막 %d" % [float(live["head_alpha"]), int(live["runs"])])
	_trail_frame(view, core, feint, start, dur, 1.0)
	end = core.brain.state_end
	view.update_view(core, States.to_idle(core, end, end + tick), tick)
	if view.trail_frozen().size() != 1 or not trail.visible:
		errs.append("헛손질의 궤적이 걸음이 바뀐 뒤 얼지 않았다")
	# ⑤ 휩쓸기의 둘째 걸음 가운데서 보인다.
	var root := AttackData.new()
	root.sweep = true
	var second := thrust.duplicate() as AttackData
	root.chain.append(second)
	view.setup(opp, weapon, false)
	core.brain.pattern_root = root
	core.brain.step_index = 1
	core.brain.first_strike_time = States.NOW - 1.0
	_trail_frame(view, core, second, start, dur, 0.5)
	if not trail.visible or _trail_head_gap(view) > 1.0:
		errs.append("휩쓸기 둘째 걸음의 가운데에서 궤적이 보이지 않는다")
	core.brain.pattern_root = null
	core.brain.step_index = 0
	# ⑥ 다시 put: 같은 공격을 u 0.33 뒤 u 0.66으로 다시 세우면 언 궤적이 없고 머리가 지금 칼끝이다. setup은 모두 비운다.
	view.setup(opp, weapon, false)
	var p1 := he + 0.33 * (1.0 - he)
	var p2 := he + 0.66 * (1.0 - he)
	_trail_frame(view, core, thrust, States.NOW - p1 * dur, dur, p1)
	_trail_frame(view, core, thrust, States.NOW - p2 * dur, dur, p2)
	var pts: PackedVector2Array = view.trail_live().get("pts", PackedVector2Array())
	if not view.trail_frozen().is_empty() or pts.size() != data.trail_steps + 1 or _trail_head_gap(view) > 1.0:
		errs.append("다시 put한 뒤 궤적: 언 것 %d, 점 %d, 머리 %.2fpx" % [view.trail_frozen().size(), pts.size(), _trail_head_gap(view)])
	var p2_start := States.NOW - p2 * dur
	var tail_t := maxf(p2_start + he * dur, States.NOW - data.trail_span)
	var tail_ref := _tail_tip(view, opp, thrust, p2_start, dur, tail_t, weapon)
	if pts.size() > 0 and view.to_global(pts[0]).distance_to(tail_ref) > 0.5:
		errs.append("궤적의 꼬리가 지금보다 앞선 길이다 (%.2fpx)" % view.to_global(pts[0]).distance_to(tail_ref))
	view.setup(opp, weapon, false)
	if trail.visible or not view.trail_live().is_empty() or not view.trail_frozen().is_empty():
		errs.append("setup이 궤적을 비우지 않았다")
	# ⑦ trail_cell_pull 1이면 언 궤적의 머리가 칸에 닿고 꼬리는 그대로다. 갈래의 값(베기 1)이 전체 값(0)을 이기는지도 본다.
	var plain_data := data.duplicate() as SwingMotionData
	var plain_style := data.cut.duplicate() as SwingStyle
	plain_style.trail_cell_pull = -1.0
	plain_data.cut = plain_style
	view.setup(opp, weapon, false)
	view.swing = plain_data
	_trail_frame(view, core, thrust, start, dur, 1.0)
	end = core.brain.state_end
	view.update_view(core, States.to_idle(core, end, end + tick), tick)
	var plain_pts: PackedVector2Array = PackedVector2Array()
	if not view.trail_frozen().is_empty():
		plain_pts = view.trail_frozen()[0]["pts"]
	var pulled := plain_data.duplicate() as SwingMotionData
	pulled.trail_cell_pull = 1.0
	view.setup(opp, weapon, false)
	view.swing = pulled
	_trail_frame(view, core, thrust, start, dur, 1.0)
	view.update_view(core, States.to_idle(core, end, end + tick), tick)
	if view.trail_frozen().is_empty() or plain_pts.is_empty():
		errs.append("끌어당긴 언 궤적이 없다")
	else:
		var cell_pts: PackedVector2Array = view.trail_frozen()[0]["pts"]
		var cell := OpponentView.ring_position(thrust.direction, -1) / maxf(view.scale.x, 0.01)
		var head_gap := cell_pts[cell_pts.size() - 1].distance_to(cell)
		if head_gap > 1.0 or cell_pts[0].distance_to(plain_pts[0]) > 0.01:
			errs.append("끌어당김: 머리가 칸에서 %.2fpx, 꼬리가 %.2fpx 움직임" % [head_gap, cell_pts[0].distance_to(plain_pts[0])])
		var style_pull := data.duplicate() as SwingMotionData
		var pull_style := data.cut.duplicate() as SwingStyle
		pull_style.trail_cell_pull = 1.0
		style_pull.cut = pull_style
		view.setup(opp, weapon, false)
		view.swing = style_pull
		_trail_frame(view, core, thrust, start, dur, 1.0)
		view.update_view(core, States.to_idle(core, end, end + tick), tick)
		if view.trail_frozen().is_empty() or _pts_head(view).distance_to(cell) > 1.0:
			errs.append("갈래의 끌어당김(베기 1)이 전체 값 0을 이기지 못했다")
	_t207_line(errs, opp, weapon, view, core, real_thrust)
	view.free()
	return _result(errs)


## 휘두름 시각 t에서의 칼끝(화면 좌표). 뷰의 값 그대로 순수 함수로 다시 셈한다.
func _tail_tip(view: OpponentView, opp: OpponentData, atk: AttackData, start: float, dur: float, t: float,
		weapon: WeaponData) -> Vector2:
	var p := (t - start) / dur
	var style := view.style_of(atk, opp)
	var pose := OpponentMotion.tell_pose(atk, atk.tell_pose, p, dur, weapon.parry_window, opp, style)
	var key := SwingMotion.art_at(atk, style, p, OpponentMotion.hold_end(dur, weapon.parry_window, opp))
	var torso := view.get_node(^"Torso") as Node2D
	return view.to_global(SwingMotion.tip_local(opp.art, pose, key, view.get("_shoulder_base"), view.get("_height_shift"), torso.position))


func _pts_head(view: OpponentView) -> Vector2:
	var pts: PackedVector2Array = view.trail_frozen()[0]["pts"]
	return pts[pts.size() - 1]


## ⑧ trail_line: 꼬리는 u 0의 칼끝, 머리는 시작–칸 선 위에서 나아가 p 1에 칸에 닿고, 언 궤적도 곧다. 헛손질도 같은 선이다.
func _t207_line(errs: Array[String], opp: OpponentData, weapon: WeaponData, view: OpponentView, core: DuelCore, thrust: AttackData) -> void:
	var dur := thrust.tell_time
	var he := OpponentMotion.hold_end(dur, weapon.parry_window, opp)
	var start := States.NOW - dur
	var tick := 1.0 / 60.0
	var cell := Vector2.ZERO
	for feint in [false, true]:
		var atk := thrust.duplicate() as AttackData
		atk.feint = feint
		view.setup(opp, weapon, false)
		_trail_frame(view, core, atk, start, dur, he + 0.5 * (1.0 - he))
		cell = OpponentView.ring_position(atk.direction, core.brain.current_height())
		var tip0 := _tail_tip(view, opp, atk, start, dur, start + he * dur, weapon)
		var axis := tip0 - _tail_grip(view, opp, atk, start, dur, start + he * dur, weapon)
		var to_g := view.global_position + cell
		var from := to_g - axis.normalized() * maxf(tip0.distance_to(to_g), view.swing.trail_line_min)
		var live: PackedVector2Array = view.trail_live().get("pts", PackedVector2Array())
		if live.is_empty():
			errs.append("찌르기 선: 휘두름 중에 궤적이 없다 (헛손질 %s)" % str(feint))
			continue
		if view.to_global(live[0]).distance_to(from) > 1.0:
			errs.append("찌르기 선: 꼬리가 칸에서 축 반대쪽 max(거리, 최소 길이)에서 %.2fpx" % view.to_global(live[0]).distance_to(from))
		_trail_frame(view, core, atk, start, dur, 1.0)
		var end := core.brain.state_end
		var after := view.trail_live()
		var pts: PackedVector2Array = after.get("pts", PackedVector2Array())
		if pts.is_empty():
			errs.append("찌르기 선: p 1에 궤적이 없다")
			continue
		var head_gap := view.to_global(pts[pts.size() - 1]).distance_to(to_g)
		if head_gap > 1.0:
			errs.append("찌르기 선: p 1에서 머리가 칸에서 %.2fpx" % head_gap)
		var a := view.to_global(pts[0])
		var b := view.to_global(pts[pts.size() - 1])
		var worst := 0.0
		for pt in pts:
			var g := view.to_global(pt)
			var on := Geometry2D.get_closest_point_to_segment(g, a, b)
			worst = maxf(worst, g.distance_to(on))
		if worst > 1.0:
			errs.append("찌르기 선: 선에서 %.2fpx 벗어난 점이 있다" % worst)
		view.update_view(core, States.to_idle(core, end, end + tick), tick)
		var fz := view.trail_frozen()
		if fz.size() != 1 or view.to_global(_last(fz[0]["pts"])).distance_to(to_g) > 1.0:
			errs.append("찌르기 선: 언 궤적의 머리가 칸에 닿지 않는다")


func _last(pts: PackedVector2Array) -> Vector2:
	return pts[pts.size() - 1]


func _tail_grip(view: OpponentView, opp: OpponentData, atk: AttackData, start: float, dur: float, t: float,
		weapon: WeaponData) -> Vector2:
	var p := (t - start) / dur
	var style := view.style_of(atk, opp)
	var pose := OpponentMotion.tell_pose(atk, atk.tell_pose, p, dur, weapon.parry_window, opp, style)
	var key := SwingMotion.art_at(atk, style, p, OpponentMotion.hold_end(dur, weapon.parry_window, opp))
	var torso := view.get_node(^"Torso") as Node2D
	return view.to_global(SwingMotion.grip_local(opp.art, pose, key, view.get("_shoulder_base"), view.get("_height_shift"), torso.position))
