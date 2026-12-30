extends RefCounted
## T78: 둘째 상대 브루노(계획 035). 공격 밖의 판정 값이 바르톨로와 같다(결정 357), 그림 데이터가 온전하다(결정 362), 오르솔라의 의뢰가 건다(결정 363).

const BARTOLO_PATH := "res://data/opponents/opponent_01.tres"
const BRUNO_PATH := "res://data/opponents/opponent_02.tres"
const BRUNO_ART_DIR := "res://assets/art/opponents/bruno/"
const LEGS_ONLY_PATH := "res://data/commissions/variants/legs_only.tres"
const LORENZO_PATH := "res://data/opponents/opponent_03.tres"
const AGOSTINO_PATH := "res://data/opponents/opponent_05.tres"
const SPAR_PATH := "res://data/commissions/spar.tres"
const COURT_PATH := "res://data/commissions/variants/court_beehive.tres"
const NOBLE_PATH := "res://data/commissions/variants/noble_baker.tres"
const SERAFINA_PATH := "res://data/opponents/opponent_04.tres"
const GUGLIELMO_PATH := "res://data/opponents/opponent_07.tres"
const CORNELIA_PATH := "res://data/opponents/opponent_08.tres"
const BOAR_PATH := "res://data/opponents/opponent_09.tres"
const BASTIANO_PATH := "res://data/opponents/opponent_10.tres"
const USURER_PATH := "res://data/commissions/variants/first_blood_usurer.tres"
const BEATRICE_PATH := "res://data/opponents/opponent_06.tres"
const PAIR_HATTER_PATH := "res://data/commissions/variants/pair_hatter.tres"
const PAIR_BAKER_PATH := "res://data/commissions/variants/pair_baker.tres"
const AFTER_HATTER_PATH := "res://data/commissions/variants/after_hatter.tres"
const AFTER_BAKER_PATH := "res://data/commissions/variants/after_baker.tres"
const CLOSE_BAKER_PATH := "res://data/commissions/variants/close_baker.tres"
const RIVAL_MILLINER_PATH := "res://data/commissions/variants/rival_milliner.tres"
const DUN_MASTER_PATH := "res://data/commissions/variants/dun_master.tres"
const WASHER_LEDGER_PATH := "res://data/commissions/variants/washer_ledger.tres"
## 다를 수 있는 칸: 이름·그림·포즈(표시만이고 판정에 쓰지 않는다. 결정 291·357).
const FREE_FIELDS := ["display_name", "art", "idle_pose", "stagger_pose", "complacent_pose",
	"tell_pose", "hold_arm_deg", "strike_pose", "recover_arm_deg"]
## 공격 목록은 상대마다 다르다(바르톨로는 이어 베기, 브루노는 휩쓸기. 결정 425). 그 밖의 판정 값만 견준다.
## 검술의 단과 갈래 이름도 공격 목록과 같은 검술 데이터다(계획 040).
## R05b부터 버릇도 그 사람의 검술 쪽이다(결정 1668).
const ATTACK_FIELDS := ["attacks", "style_name", "tiers", "habits"]
const PARTS := ["legs", "torso", "head", "head_oops", "head_dizzy", "hat", "feather", "arm", "hand", "sword"]
## 자른 그림의 크기(작업 6의 출력).
const SIZES := {
	"head": Vector2i(201, 206), "head_oops": Vector2i(201, 206), "head_dizzy": Vector2i(201, 206), "hat": Vector2i(192, 85),
	"feather": Vector2i(141, 45), "torso": Vector2i(284, 321), "legs": Vector2i(239, 294), "arm": Vector2i(83, 208),
	"hand": Vector2i(81, 72), "sword": Vector2i(121, 356), "arm_up_sword": Vector2i(151, 558), "arm_up": Vector2i(114, 287),
	"arm_up_fist": Vector2i(132, 117), "arm_thrust": Vector2i(268, 152), "arm_thrust_fist": Vector2i(268, 217), "arm_thrust_sword": Vector2i(275, 277),
	"arm_thrust_blade": Vector2i(76, 63), "arm_aim": Vector2i(167, 237), "arm_aim_fist": Vector2i(167, 165), "arm_aim_sword": Vector2i(187, 197),
	"arm_aim_blade": Vector2i(106, 136),
}

var _tree: SceneTree


func list(tree: SceneTree) -> Array:
	_tree = tree
	return [
		{"id": "T78", "name": "둘째 상대: 공격 밖의 판정 값이 바르톨로와 같다, 그림 데이터가 온전하다, 오르솔라의 의뢰가 건다", "fn": t78_second_opponent},
	]


func cleanup() -> void:
	_tree = null


## 스크립트 칸을 하나씩 견준다. 자원은 같은 규칙으로 들어가 견주고, 배열은 원소마다 견준다.
func _compare(a: Variant, b: Variant, path: String, errs: Array[String]) -> void:
	if a is Resource and b is Resource:
		for prop in (a as Resource).get_property_list():
			if not (int(prop["usage"]) & PROPERTY_USAGE_SCRIPT_VARIABLE):
				continue
			var field: String = prop["name"]
			if FREE_FIELDS.has(field) or ATTACK_FIELDS.has(field):
				continue
			_compare((a as Resource).get(field), (b as Resource).get(field), path + "." + field, errs)
	elif a is Array and b is Array:
		if (a as Array).size() != (b as Array).size():
			errs.append("%s: 원소 %d개 (바르톨로 %d개)" % [path, (b as Array).size(), (a as Array).size()])
			return
		for i in (a as Array).size():
			_compare(a[i], b[i], "%s[%d]" % [path, i], errs)
	elif typeof(a) != typeof(b) or a != b:
		errs.append("%s: %s (바르톨로 %s)" % [path, str(b), str(a)])


func _check_art(art: OpponentArt, errs: Array[String]) -> void:
	var bartolo := (load(BARTOLO_PATH) as OpponentData).art
	for part_name: String in PARTS:
		var part := art.get(part_name) as PartArt
		if part == null or part.texture == null or not part.texture.resource_path.begins_with(BRUNO_ART_DIR):
			errs.append("그림 %s: 없거나 브루노의 폴더가 아님" % part_name)
		elif part.units_per_px.x <= 0.0 or part.units_per_px.y <= 0.0:
			errs.append("그림 %s: units_per_px %s" % [part_name, part.units_per_px])
	if art.arm_arts.size() != bartolo.arm_arts.size():
		errs.append("따로 그린 팔 %d개 (바르톨로 %d개)" % [art.arm_arts.size(), bartolo.arm_arts.size()])
		return
	for i in art.arm_arts.size():
		var mine := art.arm_arts[i]
		var his := bartolo.arm_arts[i]
		if mine.key != his.key or not is_equal_approx(mine.rotation_deg, his.rotation_deg) or mine.layers.size() != his.layers.size():
			errs.append("팔 %s: 키·회전·층 수가 바르톨로(%s)와 다름" % [mine.key, his.key])
			continue
		for k in mine.layers.size():
			var layer := mine.layers[k]
			if layer.part != his.layers[k].part or layer.texture == null or not layer.texture.resource_path.begins_with(BRUNO_ART_DIR):
				errs.append("팔 %s 층 %d: part·그림이 어긋남" % [mine.key, k])
			elif (layer.part == 4) != (layer.outline.size() >= 6):
				errs.append("팔 %s 층 %d: 주먹의 윤곽선이 없거나 주먹이 아닌데 있음" % [mine.key, k])
	if art.hand.outline.size() < 6:
		errs.append("손의 윤곽선이 없음")
	for file: String in SIZES:
		var tex := load(BRUNO_ART_DIR + file + ".png") as Texture2D
		if tex == null or Vector2i(tex.get_size()) != SIZES[file]:
			errs.append("%s.png의 크기 %s (기대 %s)" % [file, Vector2i(tex.get_size()) if tex != null else Vector2i.ZERO, SIZES[file]])


func t78_second_opponent() -> String:
	var errs: Array[String] = []
	var bartolo := load(BARTOLO_PATH) as OpponentData
	var bruno := load(BRUNO_PATH) as OpponentData
	if bruno == null or bruno.art == null:
		return "opponent_02.tres나 그 그림이 없음"
	if bruno.display_name != "브루노" or bruno.display_name == bartolo.display_name:
		errs.append("이름 '%s'" % bruno.display_name)
	_compare(bartolo, bruno, "opponent", errs)
	_check_art(bruno.art, errs)
	var all: Array[Commission] = CommissionLibrary.load_tree("res://data/commissions")
	for c in all:
		var want: String = BARTOLO_PATH
		if c.resource_path == LEGS_ONLY_PATH or c.resource_path == CLOSE_BAKER_PATH:
			want = BRUNO_PATH
		elif c.resource_path == USURER_PATH:
			want = LORENZO_PATH
		elif c.resource_path == COURT_PATH:
			want = SERAFINA_PATH
		elif c.resource_path == NOBLE_PATH:
			want = GUGLIELMO_PATH
		elif c.resource_path == SPAR_PATH or c.resource_path == DUN_MASTER_PATH:
			want = AGOSTINO_PATH
		elif c.resource_path == PAIR_HATTER_PATH:
			want = GUGLIELMO_PATH
		elif c.resource_path == PAIR_BAKER_PATH or c.resource_path == AFTER_BAKER_PATH or c.resource_path == RIVAL_MILLINER_PATH:
			want = BEATRICE_PATH
		elif c.resource_path == AFTER_HATTER_PATH or c.resource_path == WASHER_LEDGER_PATH:
			want = LORENZO_PATH
		elif c.resource_path.get_file() in ["proxy_challenge.tres", "dyers_3.tres", "appeal_1.tres", "appeal_3.tres", "draper_apron_s1_kept.tres", "draper_apron_s1_failed.tres", "marketday_3.tres", "silvio_weights.tres", "signs_vincenza.tres"]:
			want = SERAFINA_PATH
		elif c.resource_path.get_file() in ["return_hatter.tres", "return_baker.tres", "guild_hat.tres", "hive_pipe.tres", "legs_only_s1_kept.tres", "legs_only_s1_failed.tres", "legs_only_pre_act2.tres", "legs_only_s2.tres", "legs_only_s2_kept.tres", "legs_only_s3.tres", "legs_only_s3_kept.tres", "draper_tent.tres", "usurer_tavern.tres", "nella_pipe.tres", "concetta_stall.tres", "pippo_cap.tres", "fair_2.tres", "drum_square.tres"]:
			want = BRUNO_PATH
		elif c.resource_path.get_file() in ["swarm_customs.tres", "spice_armband.tres", "hearing_anselmo.tres", "count_toll.tres", "dance_booth.tres", "customs_dice.tres", "inn_1.tres", "draper_customs.tres", "marketday_4.tres", "giovanna_chest.tres", "ferry_3.tres", "lastsheath_1.tres", "ottavia_seal.tres", "debt_2.tres", "brine_gate.tres", "oil_awl.tres", "cheese_gate.tres"]:
			want = CORNELIA_PATH
		elif c.resource_path.get_file() == "market_silvio.tres":
			want = BEATRICE_PATH
		elif c.resource_path.get_file() == "amends_leandro.tres":
			want = GUGLIELMO_PATH
		elif c.resource_path.get_file() == "ledger_serafina.tres":
			want = SERAFINA_PATH
		elif c.resource_path.get_file() in ["guild_matteo.tres", "veteran_3.tres", "lace_1.tres", "lace_4.tres", "throw_match_s3.tres"]:
			want = CORNELIA_PATH
		elif c.resource_path.get_file() in ["scar_nino.tres", "edict_anselmo.tres", "rite_anselmo.tres", "anselmo_bastiano_kept.tres", "anselmo_bastiano_failed.tres", "anselmo_bastiano_declined.tres", "lucia_remeasure.tres", "cecilia_drill.tres", "nella_dyke.tres", "candle_steps.tres", "mill_dawn.tres", "nella_share.tres", "lamp_alley.tres"]:
			want = BASTIANO_PATH
		elif c.resource_path.get_file() == "customs_boots.tres":
			want = LORENZO_PATH
		elif c.resource_path.get_file() in ["dance_beat.tres", "sheath_adele.tres", "silvio_scale.tres", "physician_3.tres", "dance_shove_s1_done.tres", "dance_hall.tres", "notary_adele_kept.tres", "notary_adele_failed.tres", "notary_adele_declined.tres", "circuit_adele.tres", "watch_ring.tres", "leaflet_3.tres", "adele_agostino_kept.tres", "adele_agostino_failed.tres", "adele_agostino_declined.tres", "cobbler_lesson.tres", "apprentice_stand.tres", "prudenza_lesson.tres", "prudenza_lesson_kept.tres", "water_path.tres"]:
			want = AGOSTINO_PATH
		elif c.resource_path.get_file() in ["bet_falls.tres", "draper_apron.tres", "draper_apron_pre_act2.tres", "draper_apron_s2.tres", "draper_apron_s3.tres", "bet_head.tres", "bet_head_pre_hand.tres", "dance_shove.tres", "saffron_hand.tres", "veteran_1.tres", "veteran_4.tres", "wedding_3.tres", "tomaso_oven.tres", "pippo_smoke.tres", "ottavia_bread.tres", "beatrice_show.tres", "giovanna_inlaw.tres", "fair_1.tres", "well_woodpile.tres", "egg_wash.tres"]:
			want = GUGLIELMO_PATH
		elif c.resource_path.get_file() in ["sister_hat.tres", "sister_hat_s1_kept.tres", "sister_hat_s1_failed.tres", "milliner_hold.tres", "milliner_hold_pre_mask.tres", "milliner_hold_s1_done.tres", "milliner_hold_pre_act2.tres", "milliner_hold_s2.tres", "milliner_hold_s2_pre_mask.tres", "milliner_hold_s3.tres", "milliner_hold_s3_pre_mask.tres", "usurer_hand.tres", "usurer_hand_s1_done.tres", "draper_silk.tres", "easter_feud.tres", "silvio_band.tres"]:
			want = BEATRICE_PATH
		elif c.resource_path.get_file() == "noble_ledger.tres":
			want = SERAFINA_PATH
		elif c.resource_path.get_file() in ["boar_drive.tres", "relic_2.tres", "boar_ledger.tres", "boar_ribbon.tres", "hive_boar.tres", "matteo_ribbon.tres", "matteo_ribbon_kept.tres"]:
			want = BOAR_PATH
		elif c.resource_path.get_file() in ["dojo_1.tres", "dojo_4.tres", "dyers_1.tres", "dyers_2.tres", "lace_3.tres", "town_gown_2.tres", "wedding_2.tres", "first_blood_usurer_pre_exam.tres", "first_blood_usurer_s1_kept.tres", "first_blood_usurer_s1_failed.tres", "first_blood_usurer_pre_act2.tres", "first_blood_usurer_s2.tres", "first_blood_usurer_s2_pre_exam.tres", "first_blood_usurer_s3.tres", "first_blood_usurer_s3_pre_exam.tres", "letter_2.tres", "hive_verdict.tres", "vineyard_2.tres", "raffaele_sluice.tres", "debt_1.tres", "lorenzo_peg.tres", "chestnut_bank.tres", "glove_seal.tres", "boot_shine.tres", "lute_string.tres"]:
			want = LORENZO_PATH
		elif c.resource_path.get_file() in ["dojo_2.tres", "lace_2.tres"]:
			want = BEATRICE_PATH
		elif c.resource_path.get_file() in ["dojo_3.tres", "town_gown_4.tres"]:
			want = AGOSTINO_PATH
		elif c.resource_path.get_file() == "fathers_sword_1.tres":
			want = BRUNO_PATH
		elif c.resource_path.get_file() == "fathers_sword_2.tres":
			want = GUGLIELMO_PATH
		elif c.resource_path.get_file() in ["clara_mask.tres", "clara_mask_s1_kept.tres", "clara_mask_s1_failed.tres", "clara_mask_s2.tres", "clara_mask_s3.tres", "carnival_1.tres", "carnival_2.tres", "carnival_3.tres", "veteran_2.tres", "draper_awning.tres", "relic_3.tres", "inn_3.tres", "porter_stage.tres", "marketday_2.tres", "dance_masque.tres", "ferry_2.tres", "modesto_playbill.tres", "widow_2.tres", "nofri_harvest.tres", "debt_4.tres", "cartello_2.tres", "flower_steps.tres", "stall_hold.tres", "taddeo_troupe.tres"]:
			want = "res://data/opponents/opponent_11.tres"
		elif c.resource_path.get_file() in ["draper_gown.tres", "appeal_2.tres", "town_gown_1.tres", "town_gown_3.tres", "physician_1.tres", "watch_gown.tres", "matteo_signature_kept.tres", "matteo_signature_failed.tres", "matteo_signature_declined.tres", "letter_3.tres", "gambler_hand.tres", "pippo_law.tres", "leaflet_2.tres", "orsola_moot.tres", "widow_1.tres", "taddeo_tent.tres", "draper_gown_s1_paid.tres", "cartello_3.tres", "lodging_drill.tres", "primer_debt.tres", "ottavia_curfew.tres"]:
			want = "res://data/opponents/opponent_12.tres"
		elif c.resource_path.get_file() in ["usurer_exam.tres", "usurer_exam_s3.tres", "masterpiece_1.tres", "masterpiece_2.tres", "masterpiece_3.tres", "wedding_1.tres", "washer_bank.tres", "inn_2.tres", "hatter_stairs.tres", "leaflet_1.tres", "gambler_tent.tres", "giovanna_silk.tres", "lastsheath_2.tres", "anselmo_measure.tres", "cartello_1.tres", "silk_retest.tres", "button_measure.tres", "glass_cup.tres"]:
			want = "res://data/opponents/opponent_13.tres"
		elif c.resource_path.get_file() in ["bet_hand.tres", "relic_1.tres", "relic_4.tres", "physician_2.tres", "porter_price.tres", "purse_tomaso.tres", "ines_mill.tres", "adele_pass.tres", "mule_gate.tres", "cart_axle.tres", "cecilia_steps.tres", "herb_path.tres"]:
			want = "res://data/opponents/opponent_14.tres"
		elif c.resource_path.get_file() in ["dance_dawn.tres", "circuit_prudenza.tres", "letter_4.tres", "league_serafina.tres", "rite_lamberto.tres", "hatter_apprentice.tres", "dojo_zanobi.tres", "pasqua_shelf.tres", "sandro_gauntlet.tres", "widow_4.tres", "unended_zanobi.tres"]:
			want = "res://data/opponents/opponent_15.tres"
		elif c.resource_path.get_file() in ["draper_proxy.tres", "purse_nella.tres", "leaflet_4.tres", "vineyard_1.tres", "vineyard_4.tres", "leandro_tally.tres", "draft_nino.tres", "widow_3.tres", "cataldo_line.tres", "debt_3.tres", "deposito_2.tres", "auction_bid.tres", "dry_well.tres", "plume_debt.tres"]:
			want = "res://data/opponents/opponent_16.tres"
		elif c.resource_path.get_file() in ["bet_witness.tres", "league_leandro.tres", "vineyard_3.tres", "matteo_yard.tres", "bruno_yard_kept.tres", "bruno_yard_failed.tres", "bruno_yard_declined.tres", "tomaso_yardgate.tres", "adele_record.tres", "benedetto_yard.tres", "cartello_4.tres", "cooper_ground.tres", "rope_ground.tres", "goat_rope.tres"]:
			want = "res://data/opponents/opponent_17.tres"
		elif c.resource_path.get_file() in ["usurer_wharf.tres", "ferry_1.tres", "ferry_4.tres", "draft_oddone.tres", "lastsheath_3.tres", "fair_3.tres"]:
			want = "res://data/opponents/opponent_18.tres"
		elif c.resource_path.get_file() in ["milliner_sleeve.tres", "posted_nino.tres"]:
			want = "res://data/opponents/opponent_19.tres"
		elif c.resource_path.get_file() in ["ines_crowd.tres", "signs_modesto.tres"]:
			want = "res://data/opponents/opponent_20.tres"
		var got: String = c.opponent.resource_path if c.opponent != null else "(없음)"
		if got != want:
			errs.append("%s의 상대 %s (기대 %s)" % [c.resource_path.get_file(), got, want])
	var legs := load(LEGS_ONLY_PATH) as Commission
	if not legs.dialogue.begins_with("브루노가 ") or legs.dialogue.contains("바르톨로"):
		errs.append("오르솔라의 사연이 브루노를 말하지 않음")
	return "OK" if errs.is_empty() else ", ".join(errs)
