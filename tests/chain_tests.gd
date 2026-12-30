extends RefCounted
## T400~: 연계 이야기의 엔진(계획 075 결정 2031~2035). 매듭의 셈 · 장의 문(매듭 · 늦어도) · 카드의 글과 DayState 경로.
## 장 · 이야기 · 의뢰는 코드로 짓고 불러온 자원은 고치지 않는다.

const Fixture := preload("res://tests/story_fixture.gd")
const Line := preload("res://scripts/story/story_line.gd")
const Text := preload("res://scripts/story/story_text.gd")
const Session := preload("res://scripts/game_session.gd")
const Old14 := preload("res://tests/old14.gd")
const Tables := preload("res://tests/story_tables.gd")
const COMMISSION_DIR := "res://data/commissions"
## T408의 표: 연계마다 판의 날(번호 차례). 연계 계획마다 줄을 더한다(계획 076 결정 2074 · 2075).
const CHAIN_DAYS := {"dojo": [15, 21, 27, 32], "fathers_sword": [17, 24, 30, 37], "carnival": [18, 25, 30], "veteran": [36, 41, 47, 52], "lace": [36, 42, 50, 56], "town_gown": [38, 43, 49, 54], "masterpiece": [46, 51, 58], "wedding": [55, 61, 66], "relic": [62, 67, 73, 78], "physician": [64, 69, 74], "inn": [88, 100, 121], "letter": [105, 114, 119, 124], "leaflet": [145, 154, 163, 171], "marketday": [140, 150, 159, 168], "vineyard": [152, 157, 175, 183], "ferry": [155, 162, 177, 187], "lastsheath": [190, 201, 208], "widow": [185, 198, 206, 211], "debt": [229, 236, 243, 248], "fair": [233, 239, 246], "cartello": [255, 263, 270, 287], "deposito": [259, 266, 291]}
## T429의 알려진 어김(결정 2285): 날 파일 이름 → 까닭 한 줄. 앞 셋의 어김은 데이터를 고치지 않고 INFO로 돌린다.
const T429_KNOWN := {"day_34": "easter_feud 의뢰인 굴리엘모 × dance_shove 상대 07 굴리엘모"}
## T428 ③의 표(결정 2267): 연계 → 끝 판의 success_flags 값. 표에 없는 연계는 모든 판이 빔.
const CHAIN_KEPT := {"carnival": "carnival_kept", "veteran": "veteran_kept", "dojo": "dojo_kept", "fathers_sword": "sister_sword_kept", "town_gown": "town_gown_kept", "inn": "inn_kept", "letter": "letter_kept", "leaflet": "leaflet_kept", "marketday": "marketday_kept", "vineyard": "vineyard_kept", "ferry": "ferry_kept", "lastsheath": "lastsheath_kept", "widow": "widow_kept", "debt": "debt_kept", "fair": "fair_kept", "cartello": "cartello_kept", "deposito": "deposito_kept"}
## T410의 표(계획 076c 결정 2100 · 2103): 장 묶음 연계와 한 번뿐인 판. 뒤 계획이 줄을 더한다.
const CHAPTER_CHAINS := {"dyers": {"chapter": "hearing", "waits": [3, 7, 11], "gate": "ledger"}, "appeal": {"chapter": "ledger", "waits": [4, 9, 14], "gate": "edict"}}
const ONE_OFFS := {"draper_silk": 19, "guild_hat": 22, "count_toll": 23, "hive_pipe": 26, "dance_booth": 29, "saffron_hand": 31, "easter_feud": 34, "silvio_scale": 40, "hive_hireling": 39, "draper_awning": 63, "customs_dice": 72, "boar_ledger": 76, "silvio_band": 83, "porter_stage": 95, "draper_customs": 132, "hatter_stairs": 93, "usurer_brow": 98, "gambler_hand": 103, "pippo_law": 116, "boar_ribbon": 130, "ines_mill": 91, "draper_tent": 96, "tomaso_oven": 101, "dance_masque": 102, "giovanna_chest": 107, "usurer_tavern": 111, "hatter_apprentice": 118, "adele_pass": 126, "pippo_smoke": 129, "gambler_tent": 131, "orsola_moot": 137, "hive_boar": 143, "dojo_zanobi": 149, "ottavia_bread": 156, "pasqua_shelf": 161, "giovanna_silk": 170, "nella_pipe": 178, "matteo_yard": 180, "sandro_gauntlet": 182, "modesto_playbill": 184, "raffaele_sluice": 191, "silvio_pepper": 196, "beatrice_show": 205, "concetta_stall": 197, "adele_record": 210, "tomaso_yardgate": 227, "taddeo_tent": 213, "pippo_cap": 215, "ottavia_seal": 218, "giovanna_inlaw": 219, "nofri_harvest": 224, "anselmo_measure": 225, "silvio_weights": 238, "benedetto_yard": 240, "brine_gate": 253, "cobbler_lesson": 257, "well_woodpile": 296, "silk_retest": 241, "whetstone_debt": 245, "lodging_drill": 249, "cooper_ground": 258, "drum_square": 260, "chestnut_bank": 261, "oil_awl": 273, "flower_steps": 283, "button_measure": 288, "mule_gate": 292, "apprentice_stand": 271, "cart_axle": 277, "glove_seal": 289, "primer_debt": 294, "stall_hold": 298, "cecilia_steps": 313, "ottavia_curfew": 322, "taddeo_troupe": 326, "lute_string": 303, "paper_blot": 305, "water_path": 307, "rope_ground": 309, "cheese_gate": 311, "boot_shine": 316, "egg_wash": 317, "herb_path": 324, "glass_cup": 325, "goat_rope": 330}  # 113c(2979) · 113d(2989) · 116c(3049) · 117(3063) · 119(3083) · 119c(3096) · 130(3182) · 208(3312) · 208c(3322) · 209(3335) · 209c(3348)
## 결정 2299: 문(requires_flags 하나)이 달린 한 번뿐인 판.
const GATED_ONE_OFFS := {"raffaele_pond": {"day": 44, "gate": "knot.dyers"},
	"draper_belt": {"day": 87, "gate": "knot.fathers_sword"}, "dance_hall": {"day": 90, "gate": "knot.dojo"},
	"porter_price": {"day": 80, "gate": "knot.dyers"}, "washer_bank": {"day": 85, "gate": "knot.dyers"},
	"watch_gown": {"day": 70, "gate": "knot.veteran"},
	"dandy_refusal": {"day": 128, "gate": "knot.dojo"},
		"hive_verdict": {"day": 125, "gate": "knot.appeal"}, "watch_ring": {"day": 133, "gate": "knot.veteran"},
	"leandro_tally": {"day": 173, "gate": "knot.leaflet"},
	"lucia_remeasure": {"day": 199, "gate": "knot.masterpiece"},
	"cecilia_drill": {"day": 212, "gate": "knot.appeal"}, "cataldo_line": {"day": 217, "gate": "knot.ferry"},
	"nella_dyke": {"day": 231, "gate": "knot.dyers"},
	"lorenzo_peg": {"day": 275, "gate": "knot.dojo"}, "candle_steps": {"day": 285, "gate": "knot.marketday"},
	"mill_dawn": {"day": 247, "gate": "knot.marketday"}, "auction_bid": {"day": 278, "gate": "knot.marketday"},
	"dry_well": {"day": 300, "gate": "knot.marketday"}, "nella_share": {"day": 315, "gate": "knot.dyers"},
		"lamp_alley": {"day": 301, "gate": "knot.marketday"}, "plume_debt": {"day": 328, "gate": "knot.marketday"}}  # 결정 2299 · 2576 · 2719 · 2748 · 2858 · 2876 · 3057 · 3062 · 119c · 3191 · 3311 · 3325 · 209(3335) · 209c(3348)
const ONE_OFF_FROM := 15
## 2막 연계(키 = 연계 id, 값은 결정 번호 — 106 2862): 80 <= 날 < 240에 서고 첫 판은 story.act.2가 문. 이 묶음(C1)에서는 빈 표.
const ACT2_CHAINS := {"inn": 2861, "letter": 2861, "leaflet": 2916, "marketday": 2916, "vineyard": 3037, "ferry": 3038, "lastsheath": 3078, "widow": 3079, "debt": 3180, "fair": 3181}
## 3막 연계(208 3316): 250 <= 날 < 380에 서고 첫 판은 story.act.3이 문.
const ACT3_CHAINS := {"cartello": 3310, "deposito": 3311}
## 머리 날 검사(T428 · T429 · _head_errors)의 끝 날. 209의 3막 창(~330)까지(3340).
const HEAD_CHECK_END := 330

## story_tests의 문턱 표와 같은 값(서로 읽지 않는다).
const THRESHOLDS := {
	"ch1": {"min_reputation": 24, "min_done": 3, "min_day": 5, "gap_days": 0},
	"ch2": {"min_reputation": 26, "min_done": 5, "min_day": 9, "gap_days": 2},
	"ch3": {"min_reputation": 28, "min_done": 5, "min_day": 6, "gap_days": 2},
	"ch4": {"min_reputation": 30, "min_done": 5, "min_day": 13, "gap_days": 2},
	"ch5": {"min_reputation": 32, "min_done": 6, "min_day": 13, "gap_days": 2},
}

var _tree: SceneTree
var _base_schedule: DaySchedule


func list(tree: SceneTree) -> Array:
	_tree = tree
	return [
		{"id": "T400", "name": "매듭의 셈: knot. 표시 · 판의 닫힘 · 마감 뒤 끝 표시 없음 · 사본의 같은 끝 표시 · 연계 밖은 세지 않음 · 받은 flags 그대로", "fn": t400_knotted},
		{"id": "T401", "name": "문: M = 0이면 같은 답 · min_knots · requires_knots · 늦어도의 날 · gap_days · 열린 장 · open_via · 갈래 · progress의 칸", "fn": t401_gates},
		{"id": "T402", "name": "카드의 매듭 글 · M = 0이면 지금 글 · DayState 폐점이 일정의 tales를 넘긴다", "fn": t402_card_and_day},
		{"id": "T403", "name": "연계 · 문 칸의 데이터 규칙: chain 글 · 판마다 끝 표시 하나 · 연계마다 knot. 판 · 장의 requires_knots · latest_day", "fn": t403_chain_data},
		{"id": "T404", "name": "조합 둘까지: 한 열쇠에 단위 둘 · 둘이면 짝 표에 있다 · 같은 연계의 단위는 열쇠가 다르다", "fn": t404_combos},
		{"id": "T408", "name": "실제 일정의 고정 날 연계: 판 번호 · 날 간격 5일 · 끝 표시 · 머리(머리들 안) · 같은 의뢰인 없음 · 글의 숫자 · 따옴표 · 표와 같은 날", "fn": t408_chain_days},
		{"id": "T410", "name": "장 묶음 연계와 한 번뿐인 판: 표와 같은 장 · 기다림 4일 이상 · 끝 표시 · 장의 곁 · 문의 매듭 · 한 번뿐인 판은 플래그 없이(문 달린 판은 문 하나) 그날 머리 · 표 밖 없음", "fn": t410_chapter_chains_and_one_offs},
		{"id": "T440", "name": "막 끝 이야기(2653 · 2657 · 2661): 표의 사본 셋 · 끝 표시 문 · 날 목록 밖 · 다시 온 길 · 사본끼리 같음(글 묶음은 글 칸만 다름)", "fn": t440_act_end_tales},
		{"id": "T655", "name": "끝 표시 사본(3336): 표의 사본 둘 · 문 · 날 목록 밖 · 다시 온 길 · 글 칸만 다름", "fn": t655_knot_end_tales},
		{"id": "T428", "name": "머리 둘(15일차부터) · 새 얼굴의 첫 판 · 결과 표시: 머리 둘 이하(뒤에 이야기 판 없음) · NEW_FACES의 문과 첫 판 앞의 상대 · 꼬리 판의 문 · 끝 판만 success_flags", "fn": t428_heads_faces_kept},
		{"id": "T429", "name": "그날 줄의 앞 셋: 한 인물이 한 판의 의뢰인이면서 다른 판의 상대로 서지 않는다(15~98일차 날 파일 · 꼬리 일곱, 알려진 어김은 INFO)", "fn": t429_front_three},
		{"id": "T451", "name": "맹세(1563 · 2011): `story.oath_bent` 의뢰는 궂은일 꼴 · 연계마다 하나까지 · 열쇠에는 없음", "fn": t451_oath_bent},
	]


func cleanup() -> void:
	_tree = null
	_base_schedule = null


func _expect(errs: Array[String], cond: bool, msg: String) -> void:
	if not cond:
		errs.append(msg)


func _flags(items: Variant) -> PackedStringArray:
	return PackedStringArray(items)


## 연계 판 하나. sets는 의뢰의 sets_flags(끝 표시).
func _tale(id: String, chain: String, until_day := 0, sets: Array = []) -> TaleData:
	var commission := Commission.new()
	commission.client_name = "손님 " + id
	commission.sets_flags = PackedStringArray(sets)
	var tale := TaleData.new()
	tale.id = StringName(id)
	tale.commission = commission
	tale.from_day = 1
	tale.until_day = until_day
	tale.chain = StringName(chain)
	return tale


func _chapter(id: String) -> StoryChapter:
	var chapter := StoryChapter.new()
	chapter.id = StringName(id)
	chapter.title = "시험 " + id
	chapter.key_tale = StringName("key_" + id)
	return chapter


func _chain_tales(ids: Array) -> Array[TaleData]:
	var out: Array[TaleData] = []
	for id in ids:
		out.append(_tale("t_" + String(id), String(id)))
	return out


func _typed(ids: Array) -> Array[StringName]:
	var out: Array[StringName] = []
	for id in ids:
		out.append(StringName(id))
	return out


# ================================================================ T400

func t400_knotted() -> String:
	var errs: Array[String] = []
	var a1 := _tale("a1", "a", 10, ["chain.a.1"])
	var a2 := _tale("a2", "a")
	var b1 := _tale("b1", "b")
	var b2 := _tale("b2", "b")
	var loose := _tale("loose", "")
	var tales: Array[TaleData] = [a1, a2, b1, b2, loose]

	# ① knot.a만
	_expect(errs, Line.knotted(_flags(["knot.a"]), tales, 1) == PackedStringArray(["a"]), "[①] knot.a만 있으면 [a]")
	_expect(errs, Line.knotted(_flags([]), tales, 1).is_empty(), "[①] 표시가 없으면 빔")
	# ② 판 하나가 닫힘
	_expect(errs, Line.knotted(_flags(["tale_closed.b2"]), tales, 1) == PackedStringArray(["b"]), "[②] b의 판 하나가 닫히면 b")
	# ③ 마감 날의 폐점에 끝 표시가 없으면 든다
	_expect(errs, Line.knots(_flags([]), tales, 9) == 0, "[③] 9일 폐점은 0")
	_expect(errs, Line.knotted(_flags([]), tales, 10) == PackedStringArray(["a"]), "[③] 10일 폐점에 끝 표시가 없으면 a")
	_expect(errs, Line.knots(_flags(["chain.a.1"]), tales, 10) == 0, "[③] 끝 표시가 있으면 0")
	_expect(errs, Line.knots(_flags([]), tales, 11) == 1, "[③] 마감이 지난 뒤에도 든다")
	# 끝 표시가 없는 의뢰(sets_flags가 빔)는 마감 뒤 끝난 것으로 읽지 않는다
	var no_mark := _tale("nm", "n", 5)
	_expect(errs, Line.knots(_flags([]), [no_mark], 5) == 1, "[③] sets_flags가 빈 판은 마감 뒤 든다")
	# 짝의 sets_flags도 끝 표시다
	var with_partner := _tale("wp", "w", 5, ["chain.w.1"])
	var partner := Commission.new()
	partner.sets_flags = PackedStringArray(["chain.w.2"])
	with_partner.commission.partner = partner
	_expect(errs, Line.knots(_flags(["chain.w.1"]), [with_partner], 5) == 1, "[③] 의뢰의 표시만 있으면 짝의 표시가 모자라 든다")
	_expect(errs, Line.knots(_flags(["chain.w.1", "chain.w.2"]), [with_partner], 5) == 0, "[③] 의뢰와 짝의 표시가 다 있으면 0")
	# ④ 결과로 가른 사본 둘이 같은 끝 표시를 남긴다
	var twin_a := _tale("twin_a", "t", 10, ["chain.t.1"])
	var twin_b := _tale("twin_b", "t", 10, ["chain.t.1"])
	var twins: Array[TaleData] = [twin_a, twin_b]
	_expect(errs, Line.knots(_flags(["chain.t.1"]), twins, 10) == 0, "[④] 한쪽 사본의 판이어도 같은 끝 표시면 했다")
	_expect(errs, Line.knots(_flags([]), twins, 10) == 1, "[④] 끝 표시가 없으면 사본이 둘이어도 하나로 센다")
	# ⑤ chain이 빈 이야기 · tales에 없는 연계의 knot.x
	_expect(errs, Line.knots(_flags(["knot.x", "tale_closed.loose"]), tales, 1) == 0, "[⑤] 연계 밖의 표시는 세지 않는다")
	_expect(errs, Line.knots(_flags(["knot.a"]), [], 1) == 0, "[⑤] tales가 비면 0")
	# ⑥ 받은 flags 그대로 · knots == knotted().size() · 정렬
	var given := _flags(["knot.b", "knot.a", "tale_closed.b1"])
	var before := given.duplicate()
	var got := Line.knotted(given, tales, 20)
	_expect(errs, given == before, "[⑥] 받은 flags를 고치지 않는다")
	_expect(errs, got == PackedStringArray(["a", "b"]), "[⑥] 정렬된 [a, b] (%s)" % str(got))
	_expect(errs, Line.knots(given, tales, 20) == got.size(), "[⑥] knots == knotted().size()")
	return "OK" if errs.is_empty() else " / ".join(errs)


# ================================================================ T401

func t401_gates() -> String:
	var errs: Array[String] = []
	var tales := _chain_tales(["a", "b", "c"])

	# ① M = 0이면 tales가 있어도 없어도 같은 답(장 다섯)
	var chs := Fixture.chapters(THRESHOLDS)
	var scenarios: Array = [
		[Line.with_tally(_flags([]), 3), 5, 24],
		[Line.with_tally(_flags([]), 3), 5, 10],
		[Line.with_tally(_flags(["knot.a", "knot.b"]), 3), 4, 24],
		[Line.with_tally(_flags([Line.done_flag("ch1", 6, "kept", 3)]), 9), 12, 30],
		[Line.with_tally(_flags([Line.done_flag("ch1", 6, "kept", 3), Line.open_flag("ch2", 9, "base")]), 9), 12, 30],
	]
	for i in scenarios.size():
		var row: Array = scenarios[i]
		var f: PackedStringArray = row[0]
		var d: int = row[1]
		var r: int = row[2]
		_expect(errs, Line.on_close(f, chs, d, r) == Line.on_close(f, chs, d, r, tales), "[①] %d번 on_close가 다르다" % (i + 1))
		_expect(errs, str(Line.progress(f, chs, d, r)) == str(Line.progress(f, chs, d, r, tales)), "[①] %d번 progress가 다르다" % (i + 1))
	var prog0 := Line.progress(Line.with_tally(_flags([]), 3), chs, 5, 24, tales)
	_expect(errs, int(prog0["knots_need"]) == 0 and int(prog0["knots"]) == 0 and int(prog0["latest_need"]) == 0, "[①] M = 0 · 늦어도 없음의 칸 %s" % str(prog0))

	# ② min_knots 2 · R 없음
	var one := [_chapter("ch1")]
	one[0].min_knots = 2
	_expect(errs, Line.on_close(_flags(["knot.a"]), one, 7, 0, tales) == _flags(["knot.a"]), "[②] k 1은 닫힘")
	var opened2 := Line.on_close(_flags(["knot.a", "knot.c"]), one, 7, 0, tales)
	_expect(errs, opened2.has("story.open.ch1.8.base"), "[②] k 2는 열림 %s" % str(opened2))
	_expect(errs, Line.on_close(_flags(["knot.a", "knot.c"]), one, 7, 0) == _flags(["knot.a", "knot.c"]), "[②] tales를 안 넘기면 매듭 0이라 닫힘")

	# ③ min_knots 2 · R [b]
	var req := [_chapter("ch1")]
	req[0].min_knots = 2
	req[0].requires_knots = _typed(["b"])
	_expect(errs, Line.on_close(_flags(["knot.a", "knot.c"]), req, 7, 0, tales).size() == 2, "[③] a · c만 맺으면(k 1) 닫힘")
	_expect(errs, Line.on_close(_flags(["knot.a", "knot.b"]), req, 7, 0, tales).has("story.open.ch1.8.base"), "[③] a · b면 열림")
	var toward := Line.progress(_flags(["knot.a", "knot.c"]), req, 7, 0, tales)
	_expect(errs, int(toward["knots"]) == 1 and int(toward["knots_need"]) == 2, "[③] 카드 값 1/2 %s" % str(toward))

	# ④ latest_day 16: 모자라도 열림
	var late := [_chapter("ch1")]
	late[0].min_reputation = 99
	late[0].min_done = 9
	late[0].min_knots = 3
	late[0].requires_flags = _flags(["never"])
	late[0].latest_day = 16
	_expect(errs, Line.on_close(_flags([]), late, 15, 0, tales).has("story.open.ch1.16.base"), "[④] 15일 폐점에 늦어도로 열림")
	_expect(errs, Line.on_close(_flags([]), late, 14, 0, tales) == _flags([]), "[④] 14일 폐점은 닫힘")

	# ⑤ 2장 latest_day 30 · gap_days 6 · 1장 첫날 28
	var two := [_chapter("ch1"), _chapter("ch2")]
	two[1].min_reputation = 99
	two[1].latest_day = 30
	two[1].gap_days = 6
	var after1 := _flags([Line.done_flag("ch1", 28, "kept", 0)])
	_expect(errs, Line.on_close(after1, two, 29, 0, tales) == Line.with_marks(after1, two), "[⑤] 29일 폐점(첫날 30)은 닫힘")
	_expect(errs, Line.on_close(after1, two, 33, 0, tales).has("story.open.ch2.34.base"), "[⑤] 33일 폐점(첫날 34)은 열림")
	_expect(errs, Line.on_close(after1, two, 32, 0, tales) == Line.with_marks(after1, two), "[⑤] 32일 폐점(첫날 33)은 닫힘")

	# ⑥ 앞 장이 열려 있으면 늦어도도 안 엶
	var open1 := _flags([Line.open_flag("ch1", 20, "base")])
	_expect(errs, Line.on_close(open1, two, 90, 0, tales) == Line.with_marks(open1, two), "[⑥] 앞 장이 열려 있으면 그대로")
	_expect(errs, Line.open_via(open1, two, 90, 0, tales) == "", "[⑥] open_via도 빈 글")

	# ⑦ open_via
	var gate := [_chapter("ch1")]
	gate[0].latest_day = 3
	_expect(errs, Line.open_via(_flags([]), gate, 5, 0) == "gates", "[⑦] 문이 차면 늦어도 날이어도 gates")
	_expect(errs, Line.open_via(_flags([]), late, 15, 0, tales) == "latest", "[⑦] 늦어도만이면 latest")
	_expect(errs, Line.open_via(_flags([]), late, 10, 0, tales) == "", "[⑦] 둘 다 아니면 빈 글")
	_expect(errs, Line.open_via(_flags([]), [], 10, 0) == "", "[⑦] 장이 없으면 빈 글")

	# ⑧ 늦어도 열림도 pick_branch의 갈래로 굳는다
	var branched := _chapter("ch1")
	branched.min_reputation = 99
	branched.latest_day = 16
	var branch := StoryBranch.new()
	branch.id = &"hand"
	branch.requires_flags = _flags(["br_hand"])
	branch.paragraph = "문단"
	branched.branches.append(branch)
	_expect(errs, Line.on_close(_flags(["br_hand"]), [branched], 15, 0, tales).has("story.open.ch1.16.hand"), "[⑧] 늦어도 열림의 갈래")
	_expect(errs, Line.on_close(_flags([]), [branched], 15, 0, tales).has("story.open.ch1.16.base"), "[⑧] 맞는 갈래가 없으면 base")

	# ⑨ progress의 칸
	var gated := _chapter("ch1")
	gated.min_knots = 2
	gated.min_day = 20
	gated.latest_day = 40
	var lacking := Line.progress(_flags(["knot.a"]), [gated], 5, 0, tales)
	_expect(errs, int(lacking["knots"]) == 1 and int(lacking["knots_need"]) == 2 and int(lacking["latest_need"]) == 40, "[⑨] 칸 셋 %s" % str(lacking))
	_expect(errs, not bool(lacking["all_but_day"]), "[⑨] 매듭이 모자라면 all_but_day 거짓")
	var only_day := Line.progress(_flags(["knot.a", "knot.b"]), [gated], 5, 0, tales)
	_expect(errs, bool(only_day["all_but_day"]) and int(only_day["day_need"]) == 20, "[⑨] 날만 막으면 all_but_day 참 %s" % str(only_day))
	return "OK" if errs.is_empty() else " / ".join(errs)


# ================================================================ T402

func _base() -> DaySchedule:
	if _base_schedule == null:
		_base_schedule = Old14.schedule()
	return _base_schedule


## "[실제]" 단언은 OLD14(075b 사본)가 아니라 지금 일정을 읽는다(결정 2079). 불러온 자원이라 고치지 않는다.
func _real_schedule() -> DaySchedule:
	return load(Session.SCHEDULE_PATH) as DaySchedule


func _new_day(schedule: DaySchedule) -> DayState:
	return DayState.new(load(Session.ECONOMY_PATH) as EconomyRules, load(Session.DAY_PATH) as DayData, load(Session.CATALOG_PATH) as UpgradeCatalog,
		schedule, load(Session.REPUTATION_PATH) as ReputationRules)


## 장 다섯 · 장 안 이야기에 연계 tfixed 하나(판 하나 — 의뢰의 sets_flags [knot.tfixed], 첫날은 멀리)를 더한 새 일정. 장 1의 문은 매듭 하나 말고 0.
func _chain_schedule() -> DaySchedule:
	var built := Fixture.schedule(_base(), {})
	built.chapters[0].min_knots = 1
	built.tales.append(_tale("tfixed", "tfixed", 0, ["knot.tfixed"]))
	built.tales[built.tales.size() - 1].from_day = 999
	return built


## 하루를 폐점까지: 오는 손님은 모두 돌려보낸다.
func _close_day(day: DayState) -> void:
	var guard := 0
	while day.phase != DayState.Phase.CLOSING and guard < 40:
		guard += 1
		if day.phase == DayState.Phase.COUNTER:
			day.decline()
		elif day.phase == DayState.Phase.SETTLEMENT:
			day.proceed()
		else:
			break


func _day_at(schedule: DaySchedule, day_number: int, reputation: int, flags: PackedStringArray) -> DayState:
	var day := _new_day(schedule)
	day.restore({"version": DayState.SAVE_VERSION, "day": day_number, "money": 0, "owned": [], "reputation": reputation, "dice_seed": 7, "flags": Array(flags)})
	return day


func t402_card_and_day() -> String:
	var errs: Array[String] = []
	var tales := _chain_tales(["a", "b", "c"])

	# ① M > 0: 카드의 progress가 지금 글 + 매듭 글, 날만 막으면 PROGRESS_DAY_KNOT_FMT
	var gated := _chapter("ch1")
	gated.min_reputation = 24
	gated.min_done = 3
	gated.min_knots = 2
	var card := Text.closing_card(_flags(["knot.a"]), [gated], 5, 10, {}, tales)
	var want: String = Text.PROGRESS_FMT % [10, 24, 0, 3] + Text.PROGRESS_KNOT_FMT % [1, 2]
	_expect(errs, str(card.get("progress", "")) == want, "[①] 카드의 progress %s (기대 %s)" % [str(card.get("progress", "")), want])
	var dayed := _chapter("ch1")
	dayed.min_knots = 1
	dayed.min_day = 20
	var day_card := Text.closing_card(_flags(["knot.a"]), [dayed], 5, 0, {}, tales)
	_expect(errs, str(day_card.get("progress", "")) == Text.PROGRESS_DAY_KNOT_FMT % 20, "[①] 날만 막으면 매듭 글 %s" % str(day_card.get("progress", "")))

	# ② M = 0: 지금 글 그대로(tales를 넘겨도)
	var plain := _chapter("ch1")
	plain.min_reputation = 24
	plain.min_done = 3
	var plain_card := Text.closing_card(_flags(["knot.a"]), [plain], 5, 10, {}, tales)
	var plain_want: String = Text.PROGRESS_FMT % [10, 24, 0, 3]
	_expect(errs, str(plain_card.get("progress", "")) == plain_want, "[②] M = 0의 글 %s" % str(plain_card.get("progress", "")))
	_expect(errs, str(plain_card) == str(Text.closing_card(_flags(["knot.a"]), [plain], 5, 10, {})), "[②] tales를 넘겨도 카드가 같다")
	var plain_day := _chapter("ch1")
	plain_day.min_day = 20
	var plain_day_card := Text.closing_card(_flags([]), [plain_day], 5, 0, {}, tales)
	_expect(errs, str(plain_day_card.get("progress", "")) == Text.PROGRESS_DAY_FMT % 20, "[②] M = 0 · 날만 막음의 글")

	# ③ DayState: knot.tfixed가 있으면 폐점에 장 1이 열린다(878줄이 tales를 넘겨야 한다)
	var sched := _chain_schedule()
	var day := _day_at(sched, 20, 0, _flags(["knot.tfixed"]))
	_close_day(day)
	_expect(errs, day.phase == DayState.Phase.CLOSING, "[③] 폐점까지 왔다(%s)" % str(day.phase))
	_expect(errs, day.flags.has("story.open.ch1.21.base"), "[③] 폐점에 장 1이 열린다 %s" % str(day.flags))

	# ④ 같은 일정에서 knot 없이 → 안 열림
	var plain_sched := _chain_schedule()
	var day2 := _day_at(plain_sched, 20, 0, _flags([]))
	_close_day(day2)
	var opened := false
	for flag in day2.flags:
		if flag.begins_with("story.open."):
			opened = true
	_expect(errs, day2.phase == DayState.Phase.CLOSING and not opened, "[④] knot 없이는 안 열린다 %s" % str(day2.flags))
	return "OK" if errs.is_empty() else " / ".join(errs)


# ================================================================ T403

func _has_tag(errs: Array[String], tag: String) -> bool:
	for line in errs:
		if line.begins_with(tag):
			return true
	return false


## 연계 · 문 칸의 데이터 규칙(결정 2042) ①~④. 어긴 줄은 "[①]"처럼 번호로 시작한다.
func _data_errors(chapters: Array, tales: Array) -> Array[String]:
	var out: Array[String] = []
	var chain_ids := {}
	var knot_chains := {}
	for entry in tales:
		var tale := entry as TaleData
		if tale == null or tale.chain == &"":
			continue
		var chain := String(tale.chain)
		chain_ids[chain] = true
		if not Line.id_ok(chain, 24):
			out.append("[①] %s의 chain '%s'가 24자 안 [a-z0-9_]가 아니다" % [String(tale.id), chain])
		if tale.commission == null:
			out.append("[②] %s에 의뢰가 없다" % String(tale.id))
			continue
		var marks: Array[String] = []
		var chain_prefix := Line.CHAIN_PREFIX + chain + "."
		for flag in tale.commission.sets_flags:
			if flag == Line.KNOT_PREFIX + chain:
				marks.append(flag)
				knot_chains[chain] = true
			elif flag.begins_with(chain_prefix) and flag.substr(chain_prefix.length()).is_valid_int():
				marks.append(flag)
		if marks.size() != 1:
			out.append("[②] %s의 끝 표시가 %d개(기대 1) %s" % [String(tale.id), marks.size(), str(marks)])
		for mark in marks:
			if mark.length() > 64:
				out.append("[②] %s의 끝 표시가 64자를 넘는다" % String(tale.id))
	for chain: String in chain_ids:
		if not knot_chains.has(chain):
			out.append("[③] 연계 %s에 knot.%s를 남기는 판이 없다" % [chain, chain])
	for entry in chapters:
		var chapter := entry as StoryChapter
		if chapter == null:
			continue
		for req in chapter.requires_knots:
			if not chain_ids.has(String(req)):
				out.append("[④] %s의 requires_knots %s가 일정의 연계가 아니다" % [String(chapter.id), String(req)])
		if chapter.requires_knots.size() > chapter.min_knots:
			out.append("[④] %s의 requires_knots %d개가 min_knots %d보다 많다" % [String(chapter.id), chapter.requires_knots.size(), chapter.min_knots])
		if chapter.latest_day != 0 and chapter.latest_day < chapter.min_day:
			out.append("[④] %s의 latest_day %d가 min_day %d보다 이르다" % [String(chapter.id), chapter.latest_day, chapter.min_day])
		if chapter.min_knots < 0:
			out.append("[④] %s의 min_knots가 음수다" % String(chapter.id))
	return out


## 올바른 연계 하나(a: 판1 chain.a.1 · 판2 knot.a)와 장 하나. o의 키로 한 곳씩 어긋나게 한다.
func _frame(o: Dictionary) -> Dictionary:
	var chain: String = o.get("chain", "a")
	var first_sets: Array = o.get("s1", ["chain.a.1"])
	var last_sets: Array = o.get("s2", ["knot.a"])
	var tales: Array[TaleData] = [_tale("a1", chain, 0, first_sets), _tale("a2", chain, 0, last_sets)]
	var chapter := _chapter("ch1")
	chapter.min_day = int(o.get("min_day", 5))
	chapter.min_knots = int(o.get("min_knots", 1))
	chapter.latest_day = int(o.get("latest", 0))
	chapter.requires_knots = _typed(o.get("req", ["a"]))
	return {"chapters": [chapter], "tales": tales}


func _frame_errors(o: Dictionary) -> Array[String]:
	var built := _frame(o)
	return _data_errors(built["chapters"], built["tales"])


func t403_chain_data() -> String:
	var errs: Array[String] = []
	var live := _real_schedule()
	var real := _data_errors(live.chapters, live.tales)
	_expect(errs, real.is_empty(), "[실제] %s" % str(real))
	_expect(errs, live.chapters.size() > 0, "[실제] 장이 없어 ④가 비었다")
	var valid := _frame_errors({})
	_expect(errs, valid.is_empty(), "[시험용] 올바른 연계가 떨어진다 %s" % str(valid))
	_expect(errs, _has_tag(_frame_errors({"chain": "Bad-Id", "s1": ["chain.Bad-Id.1"], "s2": ["knot.Bad-Id"], "req": [], "min_knots": 0}), "[①]"), "[어김 ①] 나쁜 chain 글을 못 잡는다")
	_expect(errs, _has_tag(_frame_errors({"s1": []}), "[②]"), "[어김 ②] 끝 표시가 없는 판을 못 잡는다")
	_expect(errs, _has_tag(_frame_errors({"s1": ["chain.a.1", "chain.a.2"]}), "[②]"), "[어김 ②] 끝 표시가 둘인 판을 못 잡는다")
	_expect(errs, _has_tag(_frame_errors({"s1": ["chain.a." + "1".repeat(60)]}), "[②]"), "[어김 ②] 64자를 넘는 끝 표시를 못 잡는다")
	_expect(errs, _has_tag(_frame_errors({"s2": ["chain.a.2"]}), "[③]"), "[어김 ③] knot. 판이 없는 연계를 못 잡는다")
	_expect(errs, _has_tag(_frame_errors({"req": ["zz"]}), "[④]"), "[어김 ④] 없는 연계를 requires_knots에 둔 장을 못 잡는다")
	_expect(errs, _has_tag(_frame_errors({"min_knots": 0}), "[④]"), "[어김 ④] requires_knots가 min_knots보다 많은 장을 못 잡는다")
	_expect(errs, _has_tag(_frame_errors({"latest": 3}), "[④]"), "[어김 ④] min_day보다 이른 latest_day를 못 잡는다")
	_expect(errs, _has_tag(_frame_errors({"min_knots": -1, "req": []}), "[④]"), "[어김 ④] 음수 min_knots를 못 잡는다")
	return "OK" if errs.is_empty() else " / ".join(errs)


# ================================================================ T404

## 의뢰 파일 이름: 불러온 의뢰는 경로, 시험용은 meta "file".
func _cfile(c: Commission) -> String:
	var file := c.resource_path.get_file()
	return file if file != "" else String(c.get_meta("file", ""))


## T168의 _combo_key와 같은 열쇠(조건 스크립트 이름 정렬 + 지정 부위 + 상대 파일).
func _combo_key(c: Commission) -> String:
	var parts: Array[String] = []
	for condition in c.conditions:
		var script_path: String = condition.get_script().resource_path
		if condition is TargetPartCondition:
			script_path += ":%d" % (condition as TargetPartCondition).target_part
		elif condition is SequenceCondition and not (condition as SequenceCondition).steps.is_empty():
			script_path += ":%d" % (condition as SequenceCondition).steps[0].part
		elif condition is ProvokeCondition and (condition as ProvokeCondition).finish_part >= 0:
			script_path += ":%d" % (condition as ProvokeCondition).finish_part
		parts.append(script_path.get_file())
	parts.sort()
	var mods: Array[String] = []
	for modifier in c.modifiers:
		var mod_path: String = modifier.get_script().resource_path.get_file()
		if modifier.get("kind") != null:
			mod_path += ":%d" % int(modifier.get("kind"))
		mods.append(mod_path)
	mods.sort()
	if not mods.is_empty():
		parts.append("+" + "+".join(mods))
	return "%s | %s" % [",".join(parts), c.opponent.resource_path.get_file() if c.opponent != null else "(없음)"]


## 단위: 끝 표시(chain.* · knot.*)가 같은 의뢰들은 한 단위(결과로 가른 사본), 표시가 없으면 파일 하나가 한 단위.
func _unit_id(c: Commission) -> String:
	var marks: Array[String] = []
	for flag in c.sets_flags:
		if flag.begins_with(Line.CHAIN_PREFIX) or flag.begins_with(Line.KNOT_PREFIX):
			marks.append(flag)
	marks.sort()
	if marks.is_empty():
		return "file:" + _same_duel_base(_cfile(c))
	return "mark:" + ",".join(marks)


## same_duel인 되풀이 사본은 제 S0과 한 단위다(결정 2242). foe 사본(kept · failed)은 서로 한 단위다(결정 2535 — 대표는 정렬한 첫 이름).
func _same_duel_base(file: String) -> String:
	# 문 자리의 before와 tail_b*의 late_base는 같은 판 사본이라 제 S0과 한 단위다(결정 2563).
	for slot: Dictionary in Tables.DOOR_SLOTS:
		# s2_same_duel의 S2도 same_as와 같은 판이다. same_as가 late_base이면 S0까지 가야 해서 한 번 더 거친다(결정 2821).
		# s2_end_split의 둘째 S2도 같은 판이다(결정 2827).
		# 막 사본은 act_same_as와, 늦은 사본은 step_base와 같은 판이다(결정 2942 · 2943).
		if slot.has("act_copy") and String(slot["act_copy"]).get_file() == file:
			return _same_duel_base(String(slot["act_same_as"]).get_file())
		if slot.has("late_copy") and String(slot["late_copy"]).get_file() == file:
			return _same_duel_base(String(slot["step_base"]).get_file())
		# 3막 사본(결정 3263 · 3264): same_duel이 참인 act3_copy는 step_base와, act3_alt는 act3_alt_same_as와 같은 판이다. throw_match_s3은 제 열쇠로 센다.
		if slot.has("act3_copy") and bool(slot.get("act3_same_duel", false)) and String(slot["act3_copy"]).get_file() == file:
			return _same_duel_base(String(slot["step_base"]).get_file())
		if slot.has("act3_alt") and String(slot["act3_alt"]).get_file() == file:
			return _same_duel_base(String(slot["act3_alt_same_as"]).get_file())
		# 3막 갈림 사본은 act3_copy와 한 단위다(결정 3273).
		if slot.has("act3_end_split") and String(slot["act3_end_split"]["path"]).get_file() == file:
			return _same_duel_base(String(slot["act3_copy"]).get_file())
		var split_file := String(slot["s2_end_split"]["path"]).get_file() if slot.has("s2_end_split") else ""
		if String(slot["before"]).get_file() == file or (bool(slot.get("s2_same_duel", false)) and String(slot["step_base"]).get_file() == file) or (split_file != "" and split_file == file):
			return _same_duel_base(String(slot["same_as"]).get_file())
	for step: Dictionary in Tables.RECURRING_STEPS:
		if step.has("late_base") and String(step["late_base"]).get_file() == file:
			return String(step["base"]).get_file()
		if step.has("foe") and [String(step["kept"]).get_file(), String(step["failed"]).get_file()].has(file):
			return "step:" + String(step["base"]).get_file()
		var copies: Array[String] = []
		if step["same_duel_kept"]:
			copies.append(String(step["kept"]).get_file())
		if step["same_duel_failed"]:
			copies.append(String(step["failed"]).get_file())
		if copies.has(file):
			return String(step["base"]).get_file()
	# 1막 끝 사본 셋은 한 단위(결정 2657).
	for row: Dictionary in Tables.ACT_END_TALES:
		var act_tales: Dictionary = row["tales"]
		for end_key: String in act_tales:
			if String(act_tales[end_key]) + ".tres" == file:
				return "act_end:" + String(act_tales["kept"]) + ".tres"
	# 연계 끝 표시 사본 둘도 한 단위(209 3336).
	for row: Dictionary in Tables.KNOT_END_TALES:
		var knot_tales: Dictionary = row["tales"]
		for knot_key: String in knot_tales:
			if String(knot_tales[knot_key]) + ".tres" == file:
				return "knot_end:" + String(knot_tales["kept"]) + ".tres"
	return file


## 결정 2041 ①~③. stats["doubles"]에 단위가 둘인 열쇠의 수를 돌려준다.
func _combo_errors(commissions: Array, tales: Array, paired: Array, stats: Dictionary) -> Array[String]:
	var out: Array[String] = []
	var chain_of := {}
	for entry in tales:
		var tale := entry as TaleData
		if tale == null or tale.chain == &"" or tale.commission == null:
			continue
		for side in [tale.commission, tale.commission.partner]:
			var side_c := side as Commission
			if side_c != null:
				chain_of[_cfile(side_c)] = String(tale.chain)
	var by_key := {}
	for entry in commissions:
		var listed := entry as Commission
		if listed == null:
			continue
		var key := _combo_key(listed)
		if not by_key.has(key):
			by_key[key] = {}
		var grouped: Dictionary = by_key[key]
		var uid := _unit_id(listed)
		if not grouped.has(uid):
			grouped[uid] = []
		(grouped[uid] as Array).append(_cfile(listed))
	var doubles := 0
	for key: String in by_key:
		var units: Dictionary = by_key[key]
		var reps: Array = []
		var chains: Array = []
		for uid: String in units:
			var files: Array = units[uid]
			files.sort()
			reps.append(String(files[0]))
			var unit_chain := ""
			for file in files:
				if unit_chain == "":
					unit_chain = String(chain_of.get(String(file), ""))
			chains.append(unit_chain)
		if reps.size() > 2:
			out.append("[①] 열쇠 '%s'에 단위가 %d개(둘까지): %s" % [key, reps.size(), str(reps)])
		elif reps.size() == 2:
			doubles += 1
			var pair: Array = reps.duplicate()
			pair.sort()
			var found := false
			for row: Array in paired:
				if row[0] == pair:
					found = true
			if not found:
				out.append("[②] 열쇠 '%s'를 나눠 쓰는 쌍 %s가 짝 표에 없다" % [key, str(pair)])
			if String(chains[0]) != "" and chains[0] == chains[1]:
				out.append("[③] 같은 연계 %s의 단위 %s의 열쇠가 같다" % [str(chains[0]), str(pair)])
	stats["doubles"] = doubles
	return out


func _cm(file: String, kind: String, marks: Array = []) -> Commission:
	var commission := Commission.new()
	commission.set_meta("file", file)
	commission.client_name = "손님 " + file
	if kind == "spar":
		commission.conditions.append(SparCondition.new())
	else:
		commission.conditions.append(FirstBloodCondition.new())
	commission.sets_flags = PackedStringArray(marks)
	return commission


func _chain_tale_of(id: String, chain: String, commission: Commission) -> TaleData:
	var tale := TaleData.new()
	tale.id = StringName(id)
	tale.chain = StringName(chain)
	tale.commission = commission
	return tale


func t404_combos() -> String:
	var errs: Array[String] = []
	var stats := {}
	var real := _combo_errors(CommissionLibrary.load_tree(COMMISSION_DIR), _real_schedule().tales, Tables.PAIRED, stats)
	_expect(errs, real.is_empty(), "[실제] %s" % str(real))
	print("  INFO T404 둘인 열쇠 %d (짝 표 %d줄)" % [int(stats.get("doubles", -1)), Tables.PAIRED.size()])
	_expect(errs, int(stats.get("doubles", -1)) == Tables.PAIRED.size(), "[실제] 둘인 열쇠 %d가 짝 표 %d줄과 다르다" % [int(stats.get("doubles", -1)), Tables.PAIRED.size()])
	var pair_ab: Array = [[["a.tres", "b.tres"], 1]]
	var ok_list: Array = [_cm("a.tres", "fb"), _cm("b.tres", "fb"), _cm("c.tres", "spar")]
	var ok_errs := _combo_errors(ok_list, [], pair_ab, {})
	_expect(errs, ok_errs.is_empty(), "[시험용] 올바른 목록이 떨어진다 %s" % str(ok_errs))
	var three: Array = [_cm("a.tres", "fb"), _cm("b.tres", "fb"), _cm("d.tres", "fb")]
	_expect(errs, _has_tag(_combo_errors(three, [], pair_ab, {}), "[①]"), "[어김 ①] 한 열쇠의 단위 셋을 못 잡는다")
	_expect(errs, _has_tag(_combo_errors(ok_list, [], [], {}), "[②]"), "[어김 ②] 짝 표에 없는 쌍을 못 잡는다")
	var same_chain: Array = [_chain_tale_of("t1", "x", ok_list[0]), _chain_tale_of("t2", "x", ok_list[1])]
	_expect(errs, _has_tag(_combo_errors(ok_list, same_chain, pair_ab, {}), "[③]"), "[어김 ③] 같은 연계의 단위가 열쇠를 나눠도 못 잡는다")
	var other_chain: Array = [_chain_tale_of("t1", "x", ok_list[0]), _chain_tale_of("t2", "y", ok_list[1])]
	_expect(errs, not _has_tag(_combo_errors(ok_list, other_chain, pair_ab, {}), "[③]"), "[허용 ③] 다른 연계의 단위를 잡는다")
	# 사본 묶음: 끝 표시가 같은 사본 둘은 한 단위라 b와 함께 둘로 센다
	var copies: Array = [_cm("a.tres", "fb"), _cm("b.tres", "fb", ["chain.x.1"]), _cm("b2.tres", "fb", ["chain.x.1"])]
	var copy_stats := {}
	var copy_errs := _combo_errors(copies, [], pair_ab, copy_stats)
	_expect(errs, copy_errs.is_empty() and int(copy_stats.get("doubles", -1)) == 1, "[사본] 사본 둘이 한 단위로 세어지지 않는다 %s %s" % [str(copy_errs), str(copy_stats)])
	# foe 사본(결정 2535): 표의 kept · failed가 한 단위(대표는 정렬한 첫 이름)로 같은 열쇠의 판 하나와 둘인 열쇠 하나로 센다.
	var foe_copies: Array = [_cm("draper_apron_s1_kept.tres", "fb"), _cm("draper_apron_s1_failed.tres", "fb"), _cm("x.tres", "fb")]
	var foe_stats := {}
	var foe_errs := _combo_errors(foe_copies, [], [[["draper_apron_s1_failed.tres", "x.tres"], 1]], foe_stats)
	_expect(errs, foe_errs.is_empty() and int(foe_stats.get("doubles", -1)) == 1, "[foe] 사본 둘이 한 단위로 세어지지 않는다 %s %s" % [str(foe_errs), str(foe_stats)])
	# 문 자리 before(결정 2563): 같은 열쇠의 판 하나와 함께 둘인 열쇠 하나로 센다(셋이 아니다).
	var door_copies: Array = [_cm("first_blood.tres", "fb"), _cm("first_blood_pre_gown.tres", "fb"), _cm("x.tres", "fb")]
	var door_stats := {}
	var door_errs := _combo_errors(door_copies, [], [[["first_blood.tres", "x.tres"], 1]], door_stats)
	_expect(errs, door_errs.is_empty() and int(door_stats.get("doubles", -1)) == 1, "[문 자리] before 사본이 S0과 한 단위로 세어지지 않는다 %s %s" % [str(door_errs), str(door_stats)])
	var unmarked: Array = [_cm("a.tres", "fb"), _cm("b.tres", "fb"), _cm("b2.tres", "fb")]
	_expect(errs, _has_tag(_combo_errors(unmarked, [], pair_ab, {}), "[①]"), "[사본] 표시 없는 같은 열쇠 셋은 사본이 아니다")
	return "OK" if errs.is_empty() else " / ".join(errs)


# ================================================================ T408

func _only_flag(flags: PackedStringArray, mark: String) -> bool:
	return flags.size() == 1 and flags[0] == mark


func _same_commission(a: Commission, b: Commission) -> bool:
	return a == b or (a != null and b != null and a.resource_path != "" and a.resource_path == b.resource_path)


## 의뢰의 사연 · 한마디 글 일곱 칸.
func _chain_texts(c: Commission) -> Array[String]:
	return [c.dialogue, c.success_line, c.decline_line, c.fail_line, c.partial_line, c.haggle_agree_line, c.haggle_refuse_line]


## 날 파일의 머리 수: 목록 앞에서 이어지는 이야기 판(TaleLine.find가 찾는 의뢰)의 수(결정 2259).
func _head_count(schedule: DaySchedule, day: DayData) -> int:
	if day == null:
		return 0
	var count := 0
	for c in day.commissions:
		if TaleLine.find(schedule.tales, c) == null:
			break
		count += 1
	return count


## 결정 2074 · 2075의 규칙 ①~④와 표. 어긴 줄은 "[①]"처럼 번호로 시작하고 표는 "[표]"다. chain이 있고 chapter가 빈 이야기만 본다.
func _chain_errors(schedule: DaySchedule, table: Dictionary, act2: Dictionary = ACT2_CHAINS, act3: Dictionary = ACT3_CHAINS) -> Array[String]:
	var out: Array[String] = []
	var by_chain := {}
	for entry in schedule.tales:
		var tale := entry as TaleData
		if tale == null or tale.chain == &"" or tale.chapter != &"":
			continue
		var chain_id := String(tale.chain)
		if not by_chain.has(chain_id):
			by_chain[chain_id] = []
		(by_chain[chain_id] as Array).append(tale)
	for chain_id: String in by_chain:
		var members: Array = by_chain[chain_id]
		var by_n := {}
		var gapless := true
		for member: TaleData in members:
			var tid := String(member.id)
			var tail := tid.substr(tid.rfind("_") + 1)
			var n := int(tail) if tail.is_valid_int() else -1
			if n < 1 or by_n.has(n):
				gapless = false
			by_n[n] = member
		for n in range(1, members.size() + 1):
			if not by_n.has(n):
				gapless = false
		if not gapless:
			out.append("[①] 연계 %s의 판 번호가 1부터 빈틈없지 않다 %s" % [chain_id, str(by_n.keys())])
			continue
		var days: Array = []
		for n in range(1, members.size() + 1):
			var tale: TaleData = by_n[n]
			var label := String(tale.id)
			days.append(tale.from_day)
			if act2.has(chain_id):
				if tale.from_day < 80 or tale.from_day >= 250:
					out.append("[①] %s의 from_day %d가 2막 창(80~249)이 아니다" % [label, tale.from_day])
			elif act3.has(chain_id):
				if tale.from_day < 250 or tale.from_day >= 380:
					out.append("[①] %s의 from_day %d가 3막 창(250~379)이 아니다" % [label, tale.from_day])
			elif tale.from_day >= 92:
				out.append("[①] %s의 from_day %d가 92일차 앞이 아니다" % [label, tale.from_day])
			if n >= 2:
				var prev: TaleData = by_n[n - 1]
				if tale.from_day - prev.from_day < 5:
					out.append("[①] %s와 앞 판 %s의 날이 5일 안이다(%d → %d)" % [label, String(prev.id), prev.from_day, tale.from_day])
			if tale.decline_returns != 0 or tale.until_day != 0:
				out.append("[②] %s의 decline_returns %d · until_day %d(기대 0 · 0)" % [label, tale.decline_returns, tale.until_day])
			var commission := tale.commission
			if commission == null:
				out.append("[②] %s에 의뢰가 없다" % label)
				continue
			var mark := ("knot." + chain_id) if n == members.size() else "chain.%s.%d" % [chain_id, n]
			if not _only_flag(commission.sets_flags, mark):
				out.append("[②] %s의 sets_flags %s(기대 [%s])" % [label, str(commission.sets_flags), mark])
			if not _only_flag(commission.excluded_flags, mark):
				out.append("[②] %s의 excluded_flags %s(기대 [%s])" % [label, str(commission.excluded_flags), mark])
			if act2.has(chain_id) and n == 1 and not _only_flag(commission.requires_flags, "story.act.2"):
				out.append("[①막] %s의 requires_flags %s(기대 [story.act.2])" % [label, str(commission.requires_flags)])
			if act3.has(chain_id) and n == 1 and not _only_flag(commission.requires_flags, "story.act.3"):
				out.append("[①막] %s의 requires_flags %s(기대 [story.act.3])" % [label, str(commission.requires_flags)])
			if n >= 2 and not _only_flag(commission.requires_flags, "chain.%s.%d" % [chain_id, n - 1]):
				out.append("[②] %s의 requires_flags %s(기대 [chain.%s.%d])" % [label, str(commission.requires_flags), chain_id, n - 1])
			var day := schedule.day_for(tale.from_day)
			var head_count := _head_count(schedule, day)
			var head_at := -1
			for i in head_count:
				if _same_commission(day.commissions[i], commission):
					head_at = i
			if head_at < 0:
				out.append("[③] %s의 의뢰가 %d일차 날 파일의 머리들 안이 아니다" % [label, tale.from_day])
			elif commission.client_name != "":
				# 한 날의 머리가 둘일 수 있다(결정 2259) — 자기 자리만 빼고 같은 의뢰인을 본다.
				for i in day.commissions.size():
					if i == head_at:
						continue
					var other: Commission = day.commissions[i]
					if other != null and other.client_name == commission.client_name:
						out.append("[③] %s의 의뢰인 '%s'가 %d일차 줄에 또 있다" % [label, commission.client_name, tale.from_day])
			for text in _chain_texts(commission):
				var bad := text.contains("\"")
				for ch in text:
					if ch >= "0" and ch <= "9":
						bad = true
				if bad:
					out.append("[④] %s의 글에 ASCII 숫자 · 큰따옴표가 있다" % label)
					break
		if table.has(chain_id) and days != table[chain_id]:
			out.append("[표] 연계 %s의 날 %s가 표 %s와 다르다" % [chain_id, str(days), str(table[chain_id])])
	for chain_id: String in table:
		if not by_chain.has(chain_id):
			out.append("[표] 표의 연계 %s가 실제 일정에 없다" % chain_id)
	for chain_id: String in by_chain:
		if not table.has(chain_id):
			out.append("[표] 실제 일정의 연계 %s가 표에 없다" % chain_id)
	return out


## 올바른 연계 a(판 둘: 5일차 · d2일차)와 그 날 파일을 가진 일정. o의 키로 한 곳씩 어긋나게 한다.
func _chain_fixture(o: Dictionary) -> DaySchedule:
	var first := _cm("a_first.tres", "fb", ["chain.a.1"])
	first.client_name = "의뢰인 가"
	first.excluded_flags = PackedStringArray(["chain.a.1"])
	var first_day := int(o.get("first_day", 5))
	var first_requires: Array = o.get("first_requires", [])
	first.requires_flags = PackedStringArray(first_requires)
	var last := _cm("a_last.tres", "fb", ["knot.a"])
	last.client_name = "의뢰인 나"
	last.requires_flags = PackedStringArray(["chain.a.1"])
	last.excluded_flags = PackedStringArray(["knot.a"])
	var day2 := int(o.get("d2", 10))
	var tale1 := _chain_tale_of("a_1", "a", first)
	tale1.from_day = first_day
	var tale2 := _chain_tale_of(String(o.get("id2", "a_2")), "a", last)
	tale2.from_day = day2
	var filler := _cm("filler.tres", "spar")
	filler.client_name = String(o.get("filler_name", "다른 손님"))
	var schedule := DaySchedule.new()
	for i in maxi(20, day2 + 1):
		var day := DayData.new()
		if i == first_day - 1:
			day.commissions.append(first)
		elif i == day2 - 1:
			if bool(o.get("head", true)):
				day.commissions.append(last)
				day.commissions.append(filler)
			else:
				day.commissions.append(filler)
				day.commissions.append(last)
		schedule.days.append(day)
	schedule.tales.append(tale1)
	schedule.tales.append(tale2)
	return schedule


func _chain_fixture_errors(o: Dictionary) -> Array[String]:
	return _chain_errors(_chain_fixture(o), {"a": [int(o.get("first_day", 5)), int(o.get("d2", 10))]})


func t408_chain_days() -> String:
	var errs: Array[String] = []
	var live := _real_schedule()
	var real := _chain_errors(live, CHAIN_DAYS)
	_expect(errs, real.is_empty(), "[실제] %s" % str(real))
	var chain_tales := 0
	for entry in live.tales:
		var tale := entry as TaleData
		if tale != null and tale.chain != &"" and tale.chapter == &"":
			chain_tales += 1
	print("  INFO T408 고정 날 연계 판 %d (표 %d줄)" % [chain_tales, CHAIN_DAYS.size()])
	var valid := _chain_fixture_errors({})
	_expect(errs, valid.is_empty(), "[시험용] 올바른 연계가 떨어진다 %s" % str(valid))
	_expect(errs, _has_tag(_chain_fixture_errors({"id2": "a_3"}), "[①]"), "[어김 ①] 판 번호의 빈틈을 못 잡는다")
	_expect(errs, _has_tag(_chain_fixture_errors({"d2": 9}), "[①]"), "[어김 ①] 날이 4일 벌어진 판을 못 잡는다")
	_expect(errs, _has_tag(_chain_fixture_errors({"head": false}), "[③]"), "[어김 ③] 머리가 아닌 판을 못 잡는다")
	_expect(errs, _has_tag(_chain_fixture_errors({"filler_name": "의뢰인 나"}), "[③]"), "[어김 ③] 같은 날 같은 의뢰인을 못 잡는다")
	_expect(errs, _has_tag(_chain_errors(_chain_fixture({}), {"a": [5, 11]}), "[표]"), "[어김 표] 표와 다른 날을 못 잡는다")
	# 2막 표의 연계(2862 · 2막 창 80~239 · 첫 판 문 story.act.2): 시험용 표를 셋째 인자로 넘겨 ACT2_CHAINS가 빈 때에도 돈다
	var act2_ok := {"first_day": 88, "d2": 95, "first_requires": ["story.act.2"]}
	_expect(errs, _chain_errors(_chain_fixture(act2_ok), {"a": [88, 95]}, {"a": 0}).is_empty(), "[어김 ①막] 2막 표의 연계가 88 · 95일차에서 떨어진다")
	_expect(errs, _has_tag(_chain_errors(_chain_fixture({"d2": 95}), {"a": [5, 95]}, {}), "[①]"), "[어김 ①막] 1막 연계가 95일차인데 못 잡는다")
	_expect(errs, _has_tag(_chain_errors(_chain_fixture({"first_day": 88, "d2": 95}), {"a": [88, 95]}, {"a": 0}), "[①막]"), "[어김 ①막] 2막 연계의 첫 판 문이 빈 것을 못 잡는다")
	# 3막 표의 연계(3316): 첫 판 문이 story.act.2면 [①막], story.act.3이면 통과
	var act3_bad := {"first_day": 260, "d2": 267, "first_requires": ["story.act.2"]}
	_expect(errs, _has_tag(_chain_errors(_chain_fixture(act3_bad), {"a": [260, 267]}, {}, {"a": 0}), "[①막]"), "[어김 ①막] 3막 연계의 첫 판 문이 story.act.2인 것을 못 잡는다")
	var act3_ok := {"first_day": 260, "d2": 267, "first_requires": ["story.act.3"]}
	_expect(errs, _chain_errors(_chain_fixture(act3_ok), {"a": [260, 267]}, {}, {"a": 0}).is_empty(), "[어김 ①막] 3막 표의 연계가 260 · 267일차에서 떨어진다")
	return "OK" if errs.is_empty() else " / ".join(errs)



# ================================================================ T410

func _chapter_of(schedule: DaySchedule, id: String) -> StoryChapter:
	for chapter in schedule.chapters:
		if chapter != null and String(chapter.id) == id:
			return chapter
	return null


func _chapter_index(schedule: DaySchedule, id: String) -> int:
	for i in schedule.chapters.size():
		if schedule.chapters[i] != null and String(schedule.chapters[i].id) == id:
			return i
	return -1


## 사본 일정(불러온 자원은 고치지 않는다): 배열만 새로 담고 안의 자원은 그대로 — 어김 단언이 한 자원만 복제해 갈아 끼운다.
func _copy_schedule(src: DaySchedule) -> DaySchedule:
	var out := DaySchedule.new()
	for day in src.days:
		out.days.append(day)
	for tale in src.tales:
		out.tales.append(tale)
	for chapter in src.chapters:
		out.chapters.append(chapter)
	out.loop_from = src.loop_from
	return out


func _swap_tale(schedule: DaySchedule, id: String, replacement: TaleData) -> void:
	for i in schedule.tales.size():
		if schedule.tales[i] != null and String(schedule.tales[i].id) == id:
			schedule.tales[i] = replacement
			return


func _swap_chapter(schedule: DaySchedule, id: String, replacement: StoryChapter) -> void:
	for i in schedule.chapters.size():
		if schedule.chapters[i] != null and String(schedule.chapters[i].id) == id:
			schedule.chapters[i] = replacement
			return


func _tale_in(schedule: DaySchedule, id: String) -> TaleData:
	for tale in schedule.tales:
		if tale != null and String(tale.id) == id:
			return tale
	return null


## 규칙 ①: chain과 chapter가 모두 있는 이야기(장 묶음 연계). 어긴 줄은 "[①]"로 시작하고 표는 "[표]"다.
func _wide_errors(schedule: DaySchedule) -> Array[String]:
	var out: Array[String] = []
	var by_chain := {}
	for entry in schedule.tales:
		var tale := entry as TaleData
		if tale == null or tale.chain == &"" or tale.chapter == &"":
			continue
		var chain_id := String(tale.chain)
		if not by_chain.has(chain_id):
			by_chain[chain_id] = []
		(by_chain[chain_id] as Array).append(tale)
	for chain_id: String in by_chain:
		if not CHAPTER_CHAINS.has(chain_id):
			out.append("[①] 표 밖의 장 묶음 연계 %s" % chain_id)
			continue
		var spec: Dictionary = CHAPTER_CHAINS[chain_id]
		var waits: Array = spec["waits"]
		var members: Array = by_chain[chain_id]
		var by_n := {}
		var gapless := members.size() == waits.size()
		for member: TaleData in members:
			var tid := String(member.id)
			var tail := tid.substr(tid.rfind("_") + 1)
			var num := int(tail) if tail.is_valid_int() else -1
			if num < 1 or by_n.has(num):
				gapless = false
			by_n[num] = member
		for num in range(1, members.size() + 1):
			if not by_n.has(num):
				gapless = false
		if not gapless:
			out.append("[①] 연계 %s의 판 번호가 1부터 빈틈없지 않거나 표의 수와 다르다 %s" % [chain_id, str(by_n.keys())])
			continue
		var chapter := _chapter_of(schedule, String(spec["chapter"]))
		if chapter == null:
			out.append("[①] 연계 %s의 장 %s가 일정에 없다" % [chain_id, String(spec["chapter"])])
			continue
		for num in range(1, members.size() + 1):
			var tale: TaleData = by_n[num]
			var label := String(tale.id)
			if String(tale.chapter) != String(spec["chapter"]):
				out.append("[①] %s의 chapter %s(기대 %s)" % [label, String(tale.chapter), String(spec["chapter"])])
			if tale.chapter_wait_days != int(waits[num - 1]):
				out.append("[①] %s의 chapter_wait_days %d(기대 %d)" % [label, tale.chapter_wait_days, int(waits[num - 1])])
			if num >= 2 and tale.chapter_wait_days - (by_n[num - 1] as TaleData).chapter_wait_days < 4:
				out.append("[①] %s와 앞 판의 기다림 차이가 4일 안이다" % label)
			if tale.decline_returns != 0 or tale.decline_wait_days != 0 or tale.until_day != 0:
				out.append("[①] %s의 decline_returns %d · decline_wait_days %d · until_day %d(기대 0 · 0 · 0)" % [label, tale.decline_returns, tale.decline_wait_days, tale.until_day])
			var commission := tale.commission
			if commission == null:
				out.append("[①] %s에 의뢰가 없다" % label)
				continue
			if not commission.resource_path.begins_with(COMMISSION_DIR + "/chains/"):
				out.append("[①] %s의 의뢰가 chains/의 파일이 아니다(%s)" % [label, commission.resource_path])
			var mark := ("knot." + chain_id) if num == members.size() else "chain.%s.%d" % [chain_id, num]
			if not _only_flag(commission.sets_flags, mark):
				out.append("[①] %s의 sets_flags %s(기대 [%s])" % [label, str(commission.sets_flags), mark])
			if not _only_flag(commission.excluded_flags, mark):
				out.append("[①] %s의 excluded_flags %s(기대 [%s])" % [label, str(commission.excluded_flags), mark])
			if num >= 2 and not _only_flag(commission.requires_flags, "chain.%s.%d" % [chain_id, num - 1]):
				out.append("[①] %s의 requires_flags %s(기대 [chain.%s.%d])" % [label, str(commission.requires_flags), chain_id, num - 1])
			if num == 1 and not commission.requires_flags.is_empty():
				out.append("[①] %s의 requires_flags가 비지 않았다 %s" % [label, str(commission.requires_flags)])
			if not chapter.side_tales.has(tale.id):
				out.append("[①] %s가 장 %s의 side_tales에 없다" % [label, String(chapter.id)])
		if chapter.side_tales.size() > 4:
			out.append("[①] 장 %s의 곁이 %d(기대 4 이하)" % [String(chapter.id), chapter.side_tales.size()])
		if chapter.retry_limit != 0:
			out.append("[①] 장 %s의 retry_limit %d(기대 0)" % [String(chapter.id), chapter.retry_limit])
		var gate := _chapter_of(schedule, String(spec["gate"]))
		if gate == null:
			out.append("[①] 연계 %s의 문 장 %s가 일정에 없다" % [chain_id, String(spec["gate"])])
		else:
			if not gate.requires_knots.has(StringName(chain_id)):
				out.append("[①] 장 %s의 requires_knots가 연계 %s를 갖지 않았다 %s" % [String(gate.id), chain_id, str(gate.requires_knots)])
			if gate.min_knots < 1:
				out.append("[①] 장 %s의 min_knots %d(기대 1 이상)" % [String(gate.id), gate.min_knots])
			if _chapter_index(schedule, String(spec["gate"])) <= _chapter_index(schedule, String(spec["chapter"])):
				out.append("[①] 문 장 %s가 연계의 장 %s보다 뒤가 아니다" % [String(gate.id), String(spec["chapter"])])
	for chain_id: String in CHAPTER_CHAINS:
		if not by_chain.has(chain_id):
			out.append("[표] 표의 장 묶음 연계 %s가 실제 일정에 없다" % chain_id)
	return out


## 규칙 ②: chain · chapter가 빈 15일차 이후 이야기(한 번뿐인 판)와 ONE_OFFS 표.
func _once_errors(schedule: DaySchedule) -> Array[String]:
	var out: Array[String] = []
	var seen := {}
	var chains := {}
	var act_end_ids := {}
	for row: Dictionary in Tables.ACT_END_TALES:
		for end_key: String in (row["tales"] as Dictionary):
			act_end_ids[String(row["tales"][end_key])] = true
	for row: Dictionary in Tables.KNOT_END_TALES:
		for knot_key: String in (row["tales"] as Dictionary):
			act_end_ids[String(row["tales"][knot_key])] = true
	for entry in schedule.tales:
		var chain_tale := entry as TaleData
		if chain_tale != null and chain_tale.chain != &"":
			chains[String(chain_tale.chain)] = true
	for entry in schedule.tales:
		var tale := entry as TaleData
		if tale == null or tale.chain != &"" or tale.chapter != &"" or tale.from_day < ONE_OFF_FROM or act_end_ids.has(String(tale.id)):
			continue
		var id := String(tale.id)
		seen[id] = true
		var gated := GATED_ONE_OFFS.has(id)
		if not ONE_OFFS.has(id) and not gated:
			out.append("[②] 표 밖의 한 번뿐인 판 %s(from_day %d)" % [id, tale.from_day])
			continue
		var want_day: int = int(GATED_ONE_OFFS[id]["day"]) if gated else int(ONE_OFFS[id])
		if tale.from_day != want_day:
			out.append("[②] %s의 from_day %d(기대 %d)" % [id, tale.from_day, want_day])
		if tale.resource_path != "" and tale.resource_path.get_file().get_basename() != id:
			out.append("[②] %s의 파일 이름이 id와 다르다(%s)" % [id, tale.resource_path])
		if tale.decline_returns != 0 or tale.decline_wait_days != 0 or tale.until_day != 0:
			out.append("[②] %s의 decline_returns %d · decline_wait_days %d · until_day %d(기대 0 · 0 · 0)" % [id, tale.decline_returns, tale.decline_wait_days, tale.until_day])
		var commission := tale.commission
		if commission == null:
			out.append("[②] %s에 의뢰가 없다" % id)
			continue
		if not commission.resource_path.begins_with(COMMISSION_DIR + "/variants/"):
			out.append("[②] %s의 의뢰가 variants/의 파일이 아니다(%s)" % [id, commission.resource_path])
		out.append_array(_gate_errors(id, commission, String(GATED_ONE_OFFS[id]["gate"]) if gated else "", chains))
		var day := schedule.day_for(tale.from_day)
		if day == null or day.commissions.is_empty() or not _same_commission(day.commissions[0], commission):
			out.append("[②] %s의 의뢰가 %d일차 날 파일의 첫째가 아니다" % [id, tale.from_day])
		for other in schedule.days:
			if other != null and other != day and other.commissions.has(commission):
				out.append("[②] %s의 의뢰가 %d일차 밖의 날 파일에도 있다" % [id, tale.from_day])
				break
	for id: String in ONE_OFFS:
		if not seen.has(id):
			out.append("[②] 표의 한 번뿐인 판 %s가 실제 일정에 없다" % id)
	for id: String in GATED_ONE_OFFS:
		if not seen.has(id):
			out.append("[②] 표의 한 번뿐인 판 %s가 실제 일정에 없다" % id)
		if ONE_OFFS.has(id):
			out.append("[②] %s가 두 표에 다 있다" % id)
	return out


## 문 검사만 따로 뗀 도우미: 사본(resource_path 없음)으로 바로 불러도 경로 · 날 파일 검사에 가려지지 않게.
func _gate_errors(id: String, commission: Commission, gate: String, chains: Dictionary) -> Array[String]:
	var out: Array[String] = []
	var extras_empty := commission.sets_flags.is_empty() and commission.excluded_flags.is_empty() and commission.success_flags.is_empty() and commission.partner == null
	if gate == "":
		# 결정 2536: 사본 묶음의 갈림 표시(done_flag · kept_flag)만 문 없는 판에도 허용한다
		var marks_only := true
		for flag in commission.sets_flags + commission.success_flags:
			var named := false
			for step: Dictionary in Tables.RECURRING_STEPS:
				if String(flag) == String(step["done_flag"]) or String(flag) == String(step["kept_flag"]):
					named = true
			marks_only = marks_only and named
		var plain_empty: bool = commission.excluded_flags.is_empty() and commission.partner == null
		if not (marks_only and plain_empty) or not commission.requires_flags.is_empty():
			out.append("[②문] %s: 문 없는 판에 플래그 · 짝" % id)
		return out
	if commission.requires_flags.is_empty():
		out.append("[②문] %s: 문이 비었다(기대 %s)" % [id, gate])
	elif commission.requires_flags.size() != 1 or commission.requires_flags[0] != gate:
		out.append("[②문] %s: 문 %s가 표의 문 %s와 다르다" % [id, ", ".join(commission.requires_flags), gate])
	var chain_id: String = gate.trim_prefix("knot.") if gate.begins_with("knot.") else ""
	if chain_id == "" or not chains.has(chain_id):
		out.append("[②문] %s: 문 %s의 연계가 실제 일정에 없다" % [id, gate])
	if not extras_empty:
		out.append("[②문] %s: 문 밖의 플래그 · 짝" % id)
	return out


func t410_chapter_chains_and_one_offs() -> String:
	var errs: Array[String] = []
	var live := _real_schedule()
	var wide := _wide_errors(live)
	_expect(errs, wide.is_empty(), "[실제 ①] %s" % str(wide))
	var once := _once_errors(live)
	_expect(errs, once.is_empty(), "[실제 ②] %s" % str(once))
	var wide_tales := 0
	for entry in live.tales:
		var tale := entry as TaleData
		if tale != null and tale.chain != &"" and tale.chapter != &"":
			wide_tales += 1
	var plain_once := 0
	var gated_once := 0
	for entry in live.tales:
		var once_tale := entry as TaleData
		if once_tale == null or once_tale.chain != &"" or once_tale.chapter != &"":
			continue
		if ONE_OFFS.has(String(once_tale.id)):
			plain_once += 1
		elif GATED_ONE_OFFS.has(String(once_tale.id)):
			gated_once += 1
	print("  INFO T410 한 번뿐인 판 %d(표 %d줄) · 문 달린 판 %d(표 %d줄), 장 묶음 판 %d" % [plain_once, ONE_OFFS.size(), gated_once, GATED_ONE_OFFS.size(), wide_tales])
	var bad_wait := _copy_schedule(live)
	var wait_tale := _tale_in(live, "dyers_2").duplicate() as TaleData
	wait_tale.chapter_wait_days = 5
	_swap_tale(bad_wait, "dyers_2", wait_tale)
	_expect(errs, _has_tag(_wide_errors(bad_wait), "[①]"), "[어김 ①] dyers_2의 기다림 5를 못 잡는다")
	var bad_gate := _copy_schedule(live)
	var gate_chapter := _chapter_of(live, "ledger").duplicate() as StoryChapter
	var no_knots: Array[StringName] = []
	gate_chapter.requires_knots = no_knots
	_swap_chapter(bad_gate, "ledger", gate_chapter)
	_expect(errs, _has_tag(_wide_errors(bad_gate), "[①]"), "[어김 ①] 3장의 빈 requires_knots를 못 잡는다")
	var bad_flag := _copy_schedule(live)
	var flag_tale := _tale_in(live, "guild_hat").duplicate() as TaleData
	var flag_commission := flag_tale.commission.duplicate() as Commission
	flag_commission.sets_flags = PackedStringArray(["story.x"])
	flag_tale.commission = flag_commission
	_swap_tale(bad_flag, "guild_hat", flag_tale)
	var flag_errs := _gate_errors("guild_hat", flag_commission, "", {})
	_expect(errs, flag_errs.size() == 1 and "문 없는 판에 플래그" in flag_errs[0], "[어김 ②] 한 번뿐인 판의 sets_flags를 못 잡는다")
	var live_chains := {"dyers": true}
	var pond_gate := _tale_in(live, "raffaele_pond").commission.duplicate() as Commission
	var scale_gate := _tale_in(live, "silvio_scale").commission.duplicate() as Commission
	_expect(errs, _gate_errors("raffaele_pond", pond_gate, "knot.dyers", live_chains).is_empty(), "[대조 ②문] 손대지 않은 raffaele_pond가 걸린다")
	_expect(errs, _gate_errors("silvio_scale", scale_gate, "", live_chains).is_empty(), "[대조 ②문] 손대지 않은 silvio_scale이 걸린다")
	var no_gate := pond_gate.duplicate() as Commission
	no_gate.requires_flags = PackedStringArray()
	var no_gate_errs := _gate_errors("raffaele_pond", no_gate, "knot.dyers", live_chains)
	_expect(errs, no_gate_errs.size() == 1 and "문이 비었다" in no_gate_errs[0], "[어김 ②문] 빈 문을 못 잡는다")
	var nope_gate := pond_gate.duplicate() as Commission
	nope_gate.requires_flags = PackedStringArray(["knot.nope"])
	var nope_errs := _gate_errors("raffaele_pond", nope_gate, "knot.nope", live_chains)
	_expect(errs, nope_errs.size() == 1 and "연계가 실제 일정에 없다" in nope_errs[0], "[어김 ②문] 일정에 없는 연계의 문을 못 잡는다")
	var door_on_plain := scale_gate.duplicate() as Commission
	door_on_plain.requires_flags = PackedStringArray(["knot.dyers"])
	var door_errs := _gate_errors("silvio_scale", door_on_plain, "", live_chains)
	_expect(errs, door_errs.size() == 1 and "문 없는 판에 플래그" in door_errs[0], "[어김 ②문] 문 없는 표의 판에 단 문을 못 잡는다")
	var extra := _copy_schedule(live)
	var extra_tale := _tale_in(live, "guild_hat").duplicate() as TaleData
	extra_tale.id = &"extra_once"
	extra_tale.from_day = 20
	extra.tales.append(extra_tale)
	_expect(errs, _has_tag(_once_errors(extra), "[②]"), "[어김 ②] 표 밖의 한 번뿐인 판을 못 잡는다")
	return "OK" if errs.is_empty() else " / ".join(errs)


# ================================================================ T440

const ACT_END_ENDS: Array[String] = ["kept", "failed", "declined"]
## 막 끝 사본의 글 묶음이 다르면 이 칸만 다를 수 있다(088c 2661).
const ACT_TEXT_KEYS: Array[String] = ["dialogue", "success_line"]


## 자원 칸의 견줄 값: 파일 자원은 경로, 안의 sub_resource(경로에 "::")는 스크립트 경로와 저장 칸.
func _act_value(value: Variant) -> Variant:
	if value is Resource:
		var res := value as Resource
		if res.resource_path != "" and not "::" in res.resource_path:
			return res.resource_path
		return _act_props(res)
	if value is Array:
		var items: Array = []
		for item: Variant in value:
			items.append(_act_value(item))
		return items
	return value


func _act_props(res: Resource) -> Dictionary:
	var out := {}
	for prop: Dictionary in res.get_property_list():
		if (int(prop["usage"]) & PROPERTY_USAGE_STORAGE) == 0:
			continue
		var pname := String(prop["name"])
		if pname == "script" or pname.begins_with("resource_"):
			continue
		out[pname] = _act_value(res.get(pname))
	var script := res.get_script() as Script
	out["__script"] = script.resource_path if script != null else ""
	return out


func _act_copy_diff(base: Commission, other: Commission, skip: Array[String] = []) -> String:
	var a := _act_props(base)
	var b := _act_props(other)
	var skipped: Array[String] = ["requires_flags", "excluded_flags"]
	skipped.append_array(skip)
	for key: String in skipped:
		a.erase(key)
		b.erase(key)
	for key: String in a:
		if var_to_str(a[key]) != var_to_str(b.get(key)):
			return key
	return ""


func _act_index(schedule: DaySchedule, id: String) -> int:
	for i in schedule.tales.size():
		if schedule.tales[i] != null and String(schedule.tales[i].id) == id:
			return i
	return -1


## 결정 2653 · 2657. 어긴 줄은 "[①]"~"[⑤]"로 시작한다.
func _act_end_errors(schedule: DaySchedule, rows: Array) -> Array[String]:
	var out: Array[String] = []
	var prev_last := -1
	for row: Dictionary in rows:
		var chapter_id := String(row["chapter"])
		var chapter := _chapter_of(schedule, chapter_id)
		var map: Dictionary = row["tales"]
		var kept_tale := _tale_in(schedule, String(map.get("kept", "")))
		var texts: Dictionary = row.get("texts", {})
		if not texts.is_empty():
			var texts_ok := texts.size() == ACT_END_ENDS.size() and String(texts.get("kept", "")) == "kept"
			for end: String in ACT_END_ENDS:
				if not texts.has(end) or not String(texts[end]) in ACT_END_ENDS:
					texts_ok = false
				elif String(texts[String(texts[end])]) != String(texts[end]):
					texts_ok = false
			if not texts_ok:
				out.append("[①] %s 줄의 texts %s가 틀렸다" % [row["person"], str(texts)])
		var first_idx := 1 << 30
		var last_idx := -1
		for end: String in ACT_END_ENDS:
			var id := String(map.get(end, ""))
			var tale := _tale_in(schedule, id)
			if tale == null:
				out.append("[①] %s가 일정의 이야기에 없다" % id)
				continue
			var idx := _act_index(schedule, id)
			first_idx = mini(first_idx, idx)
			last_idx = maxi(last_idx, idx)
			if tale.resource_path != "" and tale.resource_path.get_file().get_basename() != id:
				out.append("[①] %s의 파일 이름이 id와 다르다(%s)" % [id, tale.resource_path])
			if tale.chain != &"" or tale.chapter != &"":
				out.append("[①] %s에 chain · chapter가 있다" % id)
			if chapter == null:
				out.append("[①] %s의 장 %s가 일정에 없다" % [id, chapter_id])
			elif tale.from_day != int(row["from_day"]) or tale.from_day < chapter.min_day:  # 3061: 2막 사본은 장 첫날 뒤에도 선다
				out.append("[①] %s의 from_day %d(표 %d · 장 min_day %d)" % [id, tale.from_day, int(row["from_day"]), chapter.min_day])
			if tale.until_day != 0 or tale.decline_returns != 0 or tale.decline_wait_days != 0:
				out.append("[①] %s의 until_day %d · decline_returns %d · decline_wait_days %d(기대 0 · 0 · 0)" % [id, tale.until_day, tale.decline_returns, tale.decline_wait_days])
			var c := tale.commission
			if c == null:
				out.append("[②] %s의 의뢰가 없다" % id)
				continue
			if c.resource_path != "res://data/commissions/variants/%s.tres" % id:
				out.append("[②] %s의 의뢰 경로 %s" % [id, c.resource_path])
			var want_req := PackedStringArray([Line.end_flag(chapter_id, end)])
			var want_exc := PackedStringArray()
			for other: String in ACT_END_ENDS:
				if other != end:
					want_exc.append(Line.end_flag(chapter_id, other))
			var extra_exc: Array = row.get("extra_excluded", [])
			for extra in extra_exc:
				want_exc.append(str(extra))
			if c.requires_flags != want_req:
				out.append("[②] %s의 requires_flags %s(기대 %s)" % [id, str(c.requires_flags), str(want_req)])
			if c.excluded_flags != want_exc:
				out.append("[②] %s의 excluded_flags %s(기대 %s)" % [id, str(c.excluded_flags), str(want_exc)])
			if not c.sets_flags.is_empty() or not c.success_flags.is_empty() or c.partner != null:
				out.append("[②] %s에 sets_flags · success_flags · partner가 있다" % id)
			for day in schedule.days:
				if day == null:
					continue
				for listed in day.commissions:
					if TaleLine.same(listed, c):
						out.append("[③] %s가 날 파일 %s에 들어 있다" % [id, str(day.resource_path)])
			if kept_tale != null and kept_tale.commission != null and end != "kept":
				var group := String(texts.get(end, "kept"))
				var skip: Array[String] = []
				if group != "kept":
					skip = ACT_TEXT_KEYS.duplicate()
				var diff := _act_copy_diff(kept_tale.commission, c, skip)
				if diff != "":
					out.append("[④] %s가 kept 사본과 %s 칸이 다르다" % [id, diff])
				if group != "kept" and group != end:
					var lead := _tale_in(schedule, String(map.get(group, "")))
					if lead != null and lead.commission != null:
						var same := _act_copy_diff(lead.commission, c)
						if same != "":
							out.append("[④] %s가 %s 사본과 %s 칸이 다르다" % [id, group, same])
		if last_idx >= 0:
			if first_idx <= prev_last:
				out.append("[⑤] %s 줄의 이야기가 앞 줄보다 앞서 있다" % String(row["person"]))
			prev_last = last_idx
	return out


func t440_act_end_tales() -> String:
	var errs: Array[String] = []
	var live := _real_schedule()
	var live_errs := _act_end_errors(live, Tables.ACT_END_TALES)
	_expect(errs, live_errs.is_empty(), "[실제] %s" % str(live_errs))
	var copies := 0
	for row: Dictionary in Tables.ACT_END_TALES:
		copies += (row["tales"] as Dictionary).size()
	print("  INFO T440 막 끝 이야기 %d줄 · 사본 %d" % [Tables.ACT_END_TALES.size(), copies])
	# 어김(복제는 duplicate()로 — 불러온 자원은 고치지 않는다)
	var bad_text := _copy_schedule(live)
	var text_tale := _tale_in(live, "notary_adele_kept").duplicate() as TaleData
	var text_c := text_tale.commission.duplicate() as Commission
	text_c.dialogue = text_c.dialogue + "x"
	text_tale.commission = text_c
	_swap_tale(bad_text, "notary_adele_kept", text_tale)
	_expect(errs, _has_tag(_act_end_errors(bad_text, Tables.ACT_END_TALES), "[④]"), "[어김 ④] kept 사본의 dialogue 변경을 못 잡는다")
	var bad_exc := _copy_schedule(live)
	var exc_tale := _tale_in(live, "notary_adele_failed").duplicate() as TaleData
	var exc_c := exc_tale.commission.duplicate() as Commission
	exc_c.excluded_flags = PackedStringArray()
	exc_tale.commission = exc_c
	_swap_tale(bad_exc, "notary_adele_failed", exc_tale)
	_expect(errs, _has_tag(_act_end_errors(bad_exc, Tables.ACT_END_TALES), "[②]"), "[어김 ②] failed 사본의 빈 excluded_flags를 못 잡는다")
	var bad_sets := _copy_schedule(live)
	var sets_tale := _tale_in(live, "redirect_serafina_kept").duplicate() as TaleData
	var sets_c := sets_tale.commission.duplicate() as Commission
	sets_c.sets_flags = PackedStringArray(["story.x"])
	sets_tale.commission = sets_c
	_swap_tale(bad_sets, "redirect_serafina_kept", sets_tale)
	_expect(errs, _has_tag(_act_end_errors(bad_sets, Tables.ACT_END_TALES), "[②]"), "[어김 ②] kept 사본의 sets_flags를 못 잡는다")
	var stray: Array = [{"person": "x", "chapter": "edict", "from_day": 60, "decision": 0, "tales": {"kept": "nope_kept", "failed": "nope_failed", "declined": "nope_declined"}}]
	_expect(errs, _has_tag(_act_end_errors(live, stray), "[①]"), "[어김 ①] 일정에 없는 id의 줄을 못 잡는다")
	var bad_lead := _copy_schedule(live)
	var lead_tale := _tale_in(live, "matteo_signature_declined").duplicate() as TaleData
	var lead_c := lead_tale.commission.duplicate() as Commission
	lead_c.dialogue = lead_c.dialogue + "x"
	lead_tale.commission = lead_c
	_swap_tale(bad_lead, "matteo_signature_declined", lead_tale)
	_expect(errs, _has_tag(_act_end_errors(bad_lead, Tables.ACT_END_TALES), "[④]"), "[어김 ④] 같은 글 묶음의 dialogue 변경을 못 잡는다")
	var bad_rest := _copy_schedule(live)
	var rest_tale := _tale_in(live, "matteo_signature_failed").duplicate() as TaleData
	var rest_c := rest_tale.commission.duplicate() as Commission
	rest_c.base_reward = rest_c.base_reward + 1
	rest_tale.commission = rest_c
	_swap_tale(bad_rest, "matteo_signature_failed", rest_tale)
	_expect(errs, _has_tag(_act_end_errors(bad_rest, Tables.ACT_END_TALES), "[④]"), "[어김 ④] 글 묶음이 달라도 보수 변경을 못 잡는다")
	var bad_texts_row: Dictionary = {}
	for row: Dictionary in Tables.ACT_END_TALES:
		if String(row["person"]) == "matteo":
			bad_texts_row = row.duplicate(true)
	bad_texts_row["texts"] = {"kept": "kept", "failed": "declined", "declined": "failed"}
	_expect(errs, _has_tag(_act_end_errors(live, [bad_texts_row]), "[①]"), "[어김 ①] 대표가 저 자신이 아닌 texts를 못 잡는다")
	return "OK" if errs.is_empty() else " / ".join(errs)


# ================================================================ T655

## 하나만 든 tales로 on_close → 그 반환값을 flags로 build(from_day + 1)했을 때 tale이 returned에 서는가(209 3336 ⑥).
func _knot_stands(schedule: DaySchedule, tale: TaleData, flags: PackedStringArray, from_day: int) -> bool:
	var tales: Array = [tale]
	var closed := TaleLine.on_close(flags, tales, [], from_day)
	var built := TaleLine.build(schedule.day_for(from_day + 1), tales, closed, from_day + 1, 3, 1)
	return (built["returned"] as PackedStringArray).has(String(tale.id))


## 결정 3336 ①~⑥. 어긴 줄은 "[①]"~"[⑥a]"로 시작한다. plain_override는 어김 시험용(불러온 자원을 고치지 않는다).
func _knot_end_errors(schedule: DaySchedule, rows: Array, plain_override: TaleData = null) -> Array[String]:
	var out: Array[String] = []
	for row: Dictionary in rows:
		var chain_id := String(row["chain"])
		var knot := "knot.%s" % chain_id
		var from_day: int = int(row["from_day"])
		var map: Dictionary = row["tales"]
		var kept := _tale_in(schedule, String(map["kept"]))
		var plain := _tale_in(schedule, String(map["plain"]))
		if kept == null or plain == null or kept.commission == null or plain.commission == null:
			out.append("[①] %s 줄의 사본 둘이 일정의 이야기에 없다" % String(row["person"]))
			continue
		if not ResourceLoader.exists("res://data/tales/%s.tres" % String(kept.id)) or not ResourceLoader.exists("res://data/tales/%s.tres" % String(plain.id)):
			out.append("[①] %s 줄의 이야기 파일이 없다" % String(row["person"]))
		for tale: TaleData in [kept, plain]:
			for day in schedule.days:
				for listed in day.commissions:
					if TaleLine.same(listed, tale.commission):
						out.append("[②] %s가 날 파일에 들어 있다" % String(tale.id))
		if ",".join(kept.commission.requires_flags) != "%s,%s_kept" % [knot, chain_id] or not kept.commission.excluded_flags.is_empty():
			out.append("[③] %s의 문이 knot.%s + %s_kept · excluded 0이 아니다" % [String(kept.id), chain_id, chain_id])
		if ",".join(plain.commission.requires_flags) != knot or ",".join(plain.commission.excluded_flags) != "%s_kept" % chain_id:
			out.append("[③] %s의 문이 knot.%s · excluded %s_kept가 아니다" % [String(plain.id), chain_id, chain_id])
		if String(CHAIN_KEPT.get(chain_id, "")) != "%s_kept" % chain_id:
			out.append("[④] %s의 끝 표시가 CHAIN_KEPT와 다르다(%s)" % [chain_id, str(CHAIN_KEPT.get(chain_id, ""))])
		var diff := _act_copy_diff(kept.commission, plain.commission, ACT_TEXT_KEYS)
		if diff != "":
			out.append("[⑤] %s 사본 둘이 %s 칸에서 다르다" % [String(row["person"]), diff])
		var plain_tale := plain_override if plain_override != null else plain
		var both := PackedStringArray([knot, "%s_kept" % chain_id])
		var closed_a := TaleLine.on_close(both, [kept], [], from_day)
		if not closed_a.has("tale_missed.%s" % String(kept.id)):
			out.append("[⑥a] (a)에 on_close가 tale_missed.%s를 적지 않았다" % String(kept.id))
		if not _knot_stands(schedule, kept, both, from_day):
			out.append("[⑥a] (a)에 kept가 서지 않았다(%s)" % String(kept.id))
		if _knot_stands(schedule, plain_tale, both, from_day):
			out.append("[⑥a] (a)에 plain이 섰다(%s)" % String(plain.id))
		var only_knot := PackedStringArray([knot])
		if not _knot_stands(schedule, plain_tale, only_knot, from_day):
			out.append("[⑥b] (b)에 plain이 서지 않았다(%s)" % String(plain.id))
		if _knot_stands(schedule, kept, only_knot, from_day):
			out.append("[⑥b] (b)에 kept가 섰다(%s)" % String(kept.id))
		var none := PackedStringArray()
		if _knot_stands(schedule, kept, none, from_day) or _knot_stands(schedule, plain_tale, none, from_day):
			out.append("[⑥c] (c)에 사본이 섰다(%s)" % String(row["person"]))
	return out


func t655_knot_end_tales() -> String:
	var errs: Array[String] = []
	var live := _real_schedule()
	var live_errs := _knot_end_errors(live, Tables.KNOT_END_TALES)
	_expect(errs, live_errs.is_empty(), "[실제] %s" % str(live_errs))
	print("  INFO T655 연계 끝 표시 사본 %d줄" % Tables.KNOT_END_TALES.size())
	# 어김(duplicate()로 — 불러온 자원은 고치지 않는다): plain의 excluded_flags를 비우면 (a)에 plain이 선다.
	var row: Dictionary = Tables.KNOT_END_TALES[0]
	var real_plain := _tale_in(live, String(row["tales"]["plain"]))
	if real_plain == null:
		errs.append("[어김] plain 사본이 일정에 없어 어김을 시험할 수 없다")
		return " / ".join(errs)
	var bad_tale := real_plain.duplicate() as TaleData
	var bad_c := real_plain.commission.duplicate() as Commission
	bad_c.excluded_flags = PackedStringArray()
	bad_tale.commission = bad_c
	_expect(errs, _has_tag(_knot_end_errors(live, [row], bad_tale), "[⑥a]"), "[어김 ⑥a] plain의 빈 excluded_flags가 (a)에 서는 것을 못 잡는다")
	return "OK" if errs.is_empty() else " / ".join(errs)


# ================================================================ T428

func _opp_file(c: Commission) -> String:
	return c.opponent.resource_path.get_file() if c != null and c.opponent != null else ""


func _swap_day(schedule: DaySchedule, old_day: DayData, new_day: DayData) -> void:
	for i in schedule.days.size():
		if schedule.days[i] == old_day:
			schedule.days[i] = new_day
			return


## ① 15~98일차의 모든 날 파일: 머리(목록 앞에서 이어지는 이야기 판)가 둘 이하이고 머리 뒤에 이야기 판이 다시 없다(결정 2259). 손으로 짠 1~14일차는 이야기 판이 줄 가운데에도 서서 이 규칙 밖이다.
func _head_errors(schedule: DaySchedule) -> Array[String]:
	var out: Array[String] = []
	for n in range(ONE_OFF_FROM, HEAD_CHECK_END + 1):
		var day := schedule.day_for(n)
		if day == null:
			continue
		var heads := _head_count(schedule, day)
		if heads > 2:
			out.append("[①] %d일차의 머리가 %d(둘까지)" % [n, heads])
		for i in range(heads, day.commissions.size()):
			if TaleLine.find(schedule.tales, day.commissions[i]) != null:
				out.append("[①] %d일차 머리 뒤(%d번째)에 이야기 판이 또 선다" % [n, i + 1])
	return out


## ② 새 얼굴(Tables.NEW_FACES, 결정 2260 · 2267): 문은 첫 판과 같은 연계의 끝 표시이고, 그 상대는 첫 판 앞에 서지 않으며, 꼬리 판은 날과 상관없이 문을 요구한다.
## 날 범위(1~98)는 그대로다 — 99일차 뒤 연계 판의 새 얼굴은 첫 얼굴 날 뒤에 두고 문을 달지 않는다(106 2861).
func _face_errors(schedule: DaySchedule, tails: Array, faces: Dictionary) -> Array[String]:
	var out: Array[String] = []
	for key: String in faces:
		var row: Dictionary = faces[key]
		var gate := String(row.get("gate", ""))
		var first := _tale_in(schedule, String(row.get("first_tale", "")))
		if first == null:
			out.append("[②] %s의 첫 판 %s가 일정에 없다" % [key, String(row.get("first_tale", ""))])
			continue
		var chain_id := String(first.chain)
		var is_side := first.chapter != &""
		if is_side:
			# 결정 2807: 첫 판이 장의 곁이면 문은 그 의뢰의 sets_flags의 유일한 값(연계의 끝 표시가 아니다)
			var side_flags := first.commission.sets_flags if first.commission != null else PackedStringArray()
			if side_flags != PackedStringArray([gate]):
				out.append("[②] %s의 문 %s가 장 곁 %s의 sets_flags %s의 유일한 값이 아니다" % [key, gate, String(first.id), str(side_flags)])
		else:
			var gate_from := -1
			for entry in schedule.tales:
				var tale := entry as TaleData
				if tale != null and tale.chain == first.chain and tale.commission != null and tale.commission.sets_flags.has(gate):
					gate_from = tale.from_day
			var is_end := gate == "knot." + chain_id or gate.begins_with("chain.%s." % chain_id)
			if not is_end or gate_from < 0:
				out.append("[②] %s의 문 %s가 연계 %s의 끝 표시가 아니다" % [key, gate, chain_id])
			elif gate_from < first.from_day:
				out.append("[②] %s의 문 %s를 남기는 판의 날 %d가 첫 판의 날 %d보다 앞이다" % [key, gate, gate_from, first.from_day])
		var file := key + ".tres"
		for n in range(1, 99):
			var day := schedule.day_for(n)
			if day == null:
				continue
			for c in day.commissions:
				if c == null:
					continue
				var listed := TaleLine.find(schedule.tales, c)
				for side in [c, c.partner]:
					var side_c := side as Commission
					if _opp_file(side_c) != file:
						continue
					var is_first := listed != null and listed.id == first.id
					var after_ok := side_c.requires_flags.has(gate) if is_side else (n > first.from_day and (listed != null or side_c.requires_flags.has(gate)))
					if not is_first and not after_ok:
						out.append("[②] %d일차에 %s가 첫 판 %s(%d일차)의 문 없이 선다" % [n, file, String(first.id), first.from_day])
		for tail in tails:
			var tail_day := tail as DayData
			if tail_day == null:
				continue
			for c in tail_day.commissions:
				for side in [c, c.partner if c != null else null]:
					var side_c := side as Commission
					if side_c != null and _opp_file(side_c) == file and not side_c.requires_flags.has(gate):
						out.append("[②] 꼬리 %s의 %s 판이 문 %s를 요구하지 않는다" % [tail_day.resource_path.get_file(), file, gate])
	return out


## ③ 고정 날 연계 판의 success_flags: 표의 연계는 끝 판(knot. 표시를 남기는 판)만 그 값 하나, 나머지는 빔(결정 2267).
func _kept_errors(schedule: DaySchedule, kept: Dictionary) -> Array[String]:
	var out: Array[String] = []
	for entry in schedule.tales:
		var tale := entry as TaleData
		if tale == null or tale.chain == &"" or tale.chapter != &"" or tale.commission == null:
			continue
		var chain_id := String(tale.chain)
		var is_last := tale.commission.sets_flags.has("knot." + chain_id)
		var want := PackedStringArray([String(kept[chain_id])]) if kept.has(chain_id) and is_last else PackedStringArray()
		if tale.commission.success_flags != want:
			out.append("[③] %s의 success_flags %s(기대 %s)" % [String(tale.id), str(tale.commission.success_flags), str(want)])
	return out


func t428_heads_faces_kept() -> String:
	var errs: Array[String] = []
	var live := _real_schedule()
	var tails: Array = []
	for k in range(1, 8):
		tails.append(load("res://data/days/tail_%d.tres" % k))
	for k in range(1, 8):
		tails.append(load("res://data/days/tail_b%d.tres" % k))
	for k in range(1, 8):
		tails.append(load("res://data/days/tail_c%d.tres" % k))
	for k in range(1, 8):
		tails.append(load("res://data/days/tail_d%d.tres" % k))
	for k in range(1, 8):
		tails.append(load("res://data/days/tail_e%d.tres" % k))
	_expect(errs, _head_errors(live).is_empty(), "[실제 ①] %s" % str(_head_errors(live)))
	_expect(errs, _face_errors(live, tails, Tables.NEW_FACES).is_empty(), "[실제 ②] %s" % str(_face_errors(live, tails, Tables.NEW_FACES)))
	_expect(errs, _kept_errors(live, CHAIN_KEPT).is_empty(), "[실제 ③] %s" % str(_kept_errors(live, CHAIN_KEPT)))
	# INFO: 연계마다 판 · 날, 머리 둘인 날, 새 얼굴의 문과 그 문이 서는 첫 날
	var two_heads: Array = []
	for n in range(ONE_OFF_FROM, HEAD_CHECK_END + 1):
		if _head_count(live, live.day_for(n)) == 2:
			two_heads.append(n)
	for chain_id: String in CHAIN_DAYS:
		print("  INFO T428 연계 %s 날 %s" % [chain_id, str(CHAIN_DAYS[chain_id])])
	print("  INFO T428 머리 둘인 날 %s" % str(two_heads))
	for key: String in Tables.NEW_FACES:
		var gate := String((Tables.NEW_FACES[key] as Dictionary).get("gate", ""))
		var door_day := 0
		for entry in live.tales:
			var tale := entry as TaleData
			if tale != null and tale.commission != null and tale.commission.sets_flags.has(gate):
				door_day = tale.from_day
		print("  INFO T428 새 얼굴 %s 문 %s(그 판의 날 %d)" % [key, gate, door_day])
	# 어김(사본 — 불러온 자원은 고치지 않는다)
	var bad_heads := _copy_schedule(live)
	var three := DayData.new()
	for id in ["dojo_1", "dojo_2", "dojo_3"]:
		three.commissions.append(_tale_in(live, id).commission)
	_swap_day(bad_heads, live.day_for(30), three)
	_expect(errs, _has_tag(_head_errors(bad_heads), "[①]"), "[어김 ①] 머리 셋인 날을 못 잡는다")
	var bad_tail := DayData.new()
	bad_tail.commissions.append(_tale_in(live, "carnival_1").commission)
	_expect(errs, _has_tag(_face_errors(live, [bad_tail], Tables.NEW_FACES), "[②]"), "[어김 ②] 문 없는 로산나 판을 꼬리에 두어도 못 잡는다")
	var bad_gate := {"opponent_11": {"first_tale": "carnival_1", "gate": "chain.dojo.1", "decision": 0}}
	_expect(errs, _has_tag(_face_errors(live, tails, bad_gate), "[②]"), "[어김 ②] 다른 연계의 표시를 문으로 둔 표를 못 잡는다")
	var bad_side_gate := {"opponent_15": {"first_tale": "circuit_prudenza", "gate": "zanobi_other", "decision": 0}}
	_expect(errs, _has_tag(_face_errors(live, tails, bad_side_gate), "[②]"), "[어김 ②] 장 곁의 표시와 다른 문을 둔 표를 못 잡는다")
	var bad_kept := _copy_schedule(live)
	var kept_tale := _tale_in(live, "carnival_1").duplicate() as TaleData
	var kept_commission := kept_tale.commission.duplicate() as Commission
	kept_commission.success_flags = PackedStringArray(["carnival_kept"])
	kept_tale.commission = kept_commission
	_swap_tale(bad_kept, "carnival_1", kept_tale)
	_expect(errs, _has_tag(_kept_errors(bad_kept, CHAIN_KEPT), "[③]"), "[어김 ③] 첫 판의 success_flags를 못 잡는다")
	return "OK" if errs.is_empty() else " / ".join(errs)


# ================================================================ T429

## 인물 id: 의뢰인은 client_name의 끝 낱말, 상대는 display_name을 Tables.CHARACTERS로 맞춘다. 표에 없으면 "".
func _client_person(c: Commission) -> String:
	if c == null:
		return ""
	var words := c.client_name.split(" ", false)
	var last: String = "" if words.is_empty() else words[words.size() - 1]
	return String(Tables.CHARACTERS[last]) if Tables.CHARACTERS.has(last) else ""


func _opponent_person(c: Commission) -> String:
	if c == null or c.opponent == null:
		return ""
	var shown: String = c.opponent.display_name
	return String(Tables.CHARACTERS[shown]) if Tables.CHARACTERS.has(shown) else ""


## 목록의 앞 limit 판(0이면 전부)에서 한 인물이 한 판의 의뢰인이면서 다른 판의 상대인 곳. 같은 판 안의 둘은 보지 않는다(결정 2285).
func _person_clashes(commissions: Array, limit: int) -> Array[String]:
	var out: Array[String] = []
	var count: int = commissions.size() if limit <= 0 else mini(limit, commissions.size())
	for i in count:
		var who := _client_person(commissions[i] as Commission)
		if who == "":
			continue
		for j in count:
			if j != i and _opponent_person(commissions[j] as Commission) == who:
				out.append("%s: %d번째 판의 의뢰인이 %d번째 판의 상대" % [who, i + 1, j + 1])
	return out


## 15~98일차의 날 파일과 꼬리 일곱을 파일 이름(확장자 없이)으로 모은다.
func _t429_days(schedule: DaySchedule) -> Dictionary:
	var days := {}
	for n in range(ONE_OFF_FROM, HEAD_CHECK_END + 1):
		var day := schedule.day_for(n)
		if day != null:
			days[day.resource_path.get_file().get_basename()] = day
	for prefix in ["tail_", "tail_b", "tail_c", "tail_d", "tail_e"]:
		for k in range(1, 8):
			var tail := load("res://data/days/%s%d.tres" % [prefix, k]) as DayData
			days[tail.resource_path.get_file().get_basename()] = tail
	return days


func _t429_commission(client: String, opp_no: String) -> Commission:
	var c := Commission.new()
	c.client_name = client
	c.opponent = load("res://data/opponents/opponent_%s.tres" % opp_no) as OpponentData
	return c


func t429_front_three() -> String:
	var errs: Array[String] = []
	var live := _real_schedule()
	var days := _t429_days(live)
	_expect(errs, days.size() >= 7, "[실제] 모은 날 파일이 %d뿐이다" % days.size())
	var beyond: Array[String] = []
	var seen_known: Array[String] = []
	for key: String in days:
		var commissions: Array = (days[key] as DayData).commissions
		var front := _person_clashes(commissions, 3)
		if T429_KNOWN.has(key):
			seen_known.append(key)
			_expect(errs, not front.is_empty(), "[표] %s의 어김이 이제 없다 — T429_KNOWN에서 뺀다" % key)
			print("  INFO T429 알려진 어김 %s: %s(%s)" % [key, str(front), String(T429_KNOWN[key])])
		else:
			_expect(errs, front.is_empty(), "[실제] %s 앞 셋: %s" % [key, str(front)])
		if _person_clashes(commissions, 0).size() > front.size():
			beyond.append(key)
	for key: String in T429_KNOWN:
		_expect(errs, seen_known.has(key), "[표] T429_KNOWN의 %s가 날 목록에 없다" % key)
	beyond.sort()
	print("  INFO T429 넷째 뒤에서 겹치는 날 %s" % str(beyond))
	# 어김(새 판 목록 — 불러온 자원은 고치지 않는다)
	var bad: Array = [_t429_commission("멋쟁이 로렌초", "08"), _t429_commission("대금업자 비토리오", "03"), _t429_commission("무용 교사 오르솔라", "01")]
	_expect(errs, not _person_clashes(bad, 3).is_empty(), "[어김] 앞 셋에서 의뢰인 로렌초가 다른 판의 상대 로렌초여도 못 잡는다")
	var moved: Array = [bad[1], bad[2], _t429_commission("무용 교사 오르솔라", "01"), bad[0]]
	_expect(errs, _person_clashes(moved, 3).is_empty(), "[허용] 넷째로 옮긴 겹침을 앞 셋 규칙이 잡는다")
	_expect(errs, not _person_clashes(moved, 0).is_empty(), "[어김] 전체 목록의 겹침을 못 센다")
	var alone: Array = [_t429_commission("멋쟁이 로렌초", "03")]
	_expect(errs, _person_clashes(alone, 3).is_empty(), "[허용] 같은 판 안의 둘을 겹침으로 센다")
	return "OK" if errs.is_empty() else " / ".join(errs)


# ================================================================ T451

const OATH_FLAG := "story.oath_bent"


func _t451_tres(dir_path: String) -> Array[String]:
	var out: Array[String] = []
	for file in DirAccess.get_files_at(dir_path):
		if file.ends_with(".tres"):
			out.append(dir_path.path_join(file))
	for sub in DirAccess.get_directories_at(dir_path):
		out.append_array(_t451_tres(dir_path.path_join(sub)))
	out.sort()
	return out


func _t451_is_oath(c: Commission) -> bool:
	return c != null and c.success_flags.has(OATH_FLAG)


func t451_oath_bent() -> String:
	var errs: Array[String] = []
	var script_counts := {}
	var oath_paths: Array[String] = []
	for path in _t451_tres(COMMISSION_DIR):
		var c := load(path) as Commission
		if c == null:
			continue
		for condition in c.conditions:
			var script_name := (condition.get_script() as Script).resource_path.get_file()
			script_counts[script_name] = int(script_counts.get(script_name, 0)) + 1
		if _t451_is_oath(c):
			oath_paths.append(path.trim_prefix(COMMISSION_DIR + "/").trim_suffix(".tres"))
			_expect(errs, int(c.reputation_effect.get("success", 0)) < 0, "[①] %s: oath_bent인데 success 평판이 음수가 아니다" % path)
	var per_chain := {}
	var by_id := {}
	for path in _t451_tres("res://data/tales"):
		var tale := load(path) as TaleData
		if tale == null:
			continue
		by_id[String(tale.id)] = tale
		if tale.chain != &"" and _t451_is_oath(tale.commission):
			per_chain[String(tale.chain)] = int(per_chain.get(String(tale.chain), 0)) + 1
	for chain_id: String in per_chain:
		_expect(errs, int(per_chain[chain_id]) <= 1, "[②] 연계 %s에 oath_bent 판이 %d개다" % [chain_id, int(per_chain[chain_id])])
	var chapter_count := 0
	for path in _t451_tres("res://data/story"):
		if not path.get_file().begins_with("chapter_"):
			continue
		var chapter := load(path) as StoryChapter
		if chapter == null or chapter.key_tale == &"":
			continue
		chapter_count += 1
		var key_tale: TaleData = by_id.get(String(chapter.key_tale))
		_expect(errs, key_tale != null, "[③] %s의 열쇠 이야기 %s를 못 찾았다" % [path, String(chapter.key_tale)])
		if key_tale != null:
			_expect(errs, not _t451_is_oath(key_tale.commission), "[③] 열쇠 의뢰 %s에 oath_bent가 있다" % String(chapter.key_tale))
	_expect(errs, chapter_count > 0, "[③] 장 열쇠를 하나도 못 읽었다")
	var script_names: Array = script_counts.keys()
	script_names.sort()
	for script_name: String in script_names:
		print("  INFO T451 조건 %s %d" % [script_name, int(script_counts[script_name])])
	print("  INFO T451 oath_bent %s" % str(oath_paths))
	return "OK" if errs.is_empty() else " / ".join(errs)
