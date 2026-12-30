extends RefCounted
## T77: 카운터 그림(계획 034). 의뢰인 그림의 자리·대신 서는 도형·이름 글, 배경 두 장과 층, 정산의 그림 경로.
## 화면에는 day를 직접 넣는다(GameSession 오토로드에 의존하지 않는다).

const Session := preload("res://scripts/game_session.gd")
const Ui := preload("res://scripts/day_ui.gd")
const ECONOMY_PATH := "res://data/economy_rules.tres"
## 판 X1에서 "맞다"를 받은 의뢰인(결정 354). 의뢰 파일 -> 그림 파일. 없는 의뢰는 도형이다.
const PORTRAITS := {
	"feather_cut.tres": "clara.png", "first_blood_usurer.tres": "vittorio.png", "first_blood.tres": "emilio.png",
	"throw_match.tres": "ines.png", "throw_bet.tres": "gasparo.png", "throw_bet_s1_kept.tres": "gasparo.png", "throw_bet_s1_failed.tres": "gasparo.png", "usurer_hand_s1_done.tres": "vittorio.png","legs_only.tres": "orsola.png", "legs_only_s1_kept.tres": "orsola.png", "legs_only_s1_failed.tres": "orsola.png", "first_blood_usurer_s1_kept.tres": "vittorio.png", "first_blood_usurer_s1_failed.tres": "vittorio.png",
	"first_blood_poor.tres": "tomaso.png", "spar.tres": "agostino.png",
	"pair_hatter.tres": "beatrice.png", "after_baker.tres": "beatrice.png", "pair_baker.tres": "guglielmo.png", "after_hatter.tres": "guglielmo.png",
	"close_baker.tres": "guglielmo.png", "rival_milliner.tres": "clara.png", "dun_master.tres": "vittorio.png",
	"court_beehive.tres": "cecilia.png", "noble_baker.tres": "leandro.png", "washer_ledger.tres": "nella.png",
	"return_hatter.tres": "beatrice.png", "return_baker.tres": "guglielmo.png", "washer_hand.tres": "nella.png",
	"proxy_challenge.tres": "serafina.png",
	"swarm_customs.tres": "cecilia.png", "customs_boots.tres": "cornelia.png", "dance_beat.tres": "orsola.png", "bet_falls.tres": "gasparo.png", "noble_ledger.tres": "leandro.png", "spice_armband.tres": "silvio.png", "boar_drive.tres": "matteo.png", "sister_sword.tres": "ines.png",
	"dojo_1.tres": "agostino.png", "dojo_2.tres": "orsola.png", "dojo_3.tres": "vittorio.png", "dojo_4.tres": "agostino.png",
	"dyers_1.tres": "nella.png", "dyers_2.tres": "tomaso.png",
	"fathers_sword_1.tres": "ines.png", "fathers_sword_2.tres": "gasparo.png", "fathers_sword_3.tres": "gasparo.png",
	"sheath_adele.tres": "adele.png", "hearing_anselmo.tres": "anselmo.png", "market_silvio.tres": "silvio.png",
	"ledger_serafina.tres": "serafina.png", "amends_leandro.tres": "leandro.png",
	"draper_apron.tres": "emilio.png", "bet_head.tres": "gasparo.png", "dance_shove.tres": "orsola.png",
	"draper_apron_s1_kept.tres": "emilio.png", "draper_apron_s1_failed.tres": "emilio.png", "dance_shove_s1_done.tres": "orsola.png",
	"draper_belt.tres": "emilio.png", "dance_hall.tres": "orsola.png",
	"porter_price.tres": "tomaso.png", "washer_bank.tres": "nella.png",
	"boar_ledger.tres": "matteo.png", "silvio_band.tres": "silvio.png", "watch_gown.tres": "ottavia.png",
	"sister_hat.tres": "ines.png", "milliner_hold.tres": "clara.png", "milliner_hold_pre_mask.tres": "clara.png", "milliner_hold_s1_done.tres": "clara.png","usurer_hand.tres": "vittorio.png",
	"scar_nino.tres": "nino.png", "guild_matteo.tres": "matteo.png",
	"edict_anselmo.tres": "anselmo.png",
	"draper_silk.tres": "emilio.png", "guild_hat.tres": "matteo.png", "count_toll.tres": "leandro.png", "hive_pipe.tres": "cecilia.png", "dance_booth.tres": "orsola.png", "saffron_hand.tres": "silvio.png", "easter_feud.tres": "guglielmo.png",
	"silvio_scale.tres": "silvio.png", "hive_hireling.tres": "cecilia.png",
	"clara_mask.tres": "clara.png", "draper_gown.tres": "emilio.png", "usurer_exam.tres": "vittorio.png", "usurer_exam_s3.tres": "vittorio.png", "bet_hand.tres": "gasparo.png", "dance_dawn.tres": "orsola.png", "draper_proxy.tres": "emilio.png", "bet_witness.tres": "gasparo.png", "usurer_wharf.tres": "vittorio.png", "milliner_sleeve.tres": "clara.png",
	"first_blood_pre_gown.tres": "emilio.png", "first_blood_usurer_pre_exam.tres": "vittorio.png", "bet_head_pre_hand.tres": "gasparo.png", "throw_match_s1_late.tres": "ines.png",
	"throw_match_s1_kept.tres": "ines.png", "throw_match_s1_failed.tres": "ines.png", "sister_hat_s1_kept.tres": "ines.png", "sister_hat_s1_failed.tres": "ines.png",
	"clara_mask_s1_kept.tres": "clara.png", "clara_mask_s1_failed.tres": "clara.png", "clara_mask_s2.tres": "clara.png", "clara_mask_s3.tres": "clara.png", "milliner_hold_s2_pre_mask.tres": "clara.png", "milliner_hold_s3_pre_mask.tres": "clara.png","first_blood_usurer_s2_pre_exam.tres": "vittorio.png", "first_blood_usurer_s3_pre_exam.tres": "vittorio.png",
	"throw_match_pre_act2.tres": "ines.png", "throw_match_s2.tres": "ines.png", "throw_match_s3.tres": "ines.png", "throw_bet_pre_act2.tres": "gasparo.png", "throw_bet_s2.tres": "gasparo.png", "throw_bet_s3.tres": "gasparo.png","milliner_hold_pre_act2.tres": "clara.png", "milliner_hold_s2.tres": "clara.png", "milliner_hold_s3.tres": "clara.png",
	"draper_apron_pre_act2.tres": "emilio.png", "draper_apron_s2.tres": "emilio.png", "legs_only_pre_act2.tres": "orsola.png", "legs_only_s2.tres": "orsola.png", "legs_only_s2_kept.tres": "orsola.png", "first_blood_usurer_pre_act2.tres": "vittorio.png", "first_blood_usurer_s2.tres": "vittorio.png", "first_blood_usurer_s3.tres": "vittorio.png", "draper_apron_s3.tres": "emilio.png", "legs_only_s3.tres": "orsola.png", "legs_only_s3_kept.tres": "orsola.png",
	"lace_2.tres": "clara.png", "lace_3.tres": "cornelia.png", "lace_4.tres": "beatrice.png",
	"carnival_1.tres": "pippo.png", "carnival_2.tres": "pippo.png", "carnival_3.tres": "pippo.png",
	"dyers_3.tres": "raffaele.png", "raffaele_pond.tres": "raffaele.png",
	"veteran_1.tres": "bruno.png", "veteran_3.tres": "bruno.png", "veteran_2.tres": "ottavia.png", "veteran_4.tres": "ottavia.png",
	"lace_1.tres": "lorenzo.png",
	"appeal_1.tres": "cecilia.png", "appeal_2.tres": "leandro.png", "appeal_3.tres": "cecilia.png",
	"town_gown_1.tres": "sandro.png", "town_gown_2.tres": "ferruccio.png", "town_gown_3.tres": "sandro.png", "town_gown_4.tres": "sandro.png",
	"draper_awning.tres": "emilio.png", "customs_dice.tres": "gasparo.png",
	"masterpiece_1.tres": "lucia.png", "masterpiece_2.tres": "lucia.png", "masterpiece_3.tres": "lucia.png", "wedding_1.tres": "giovanna.png", "wedding_2.tres": "giovanna.png", "wedding_3.tres": "giovanna.png",
	"relic_1.tres": "benedetto.png", "relic_2.tres": "benedetto.png", "relic_3.tres": "benedetto.png", "relic_4.tres": "benedetto.png", "physician_1.tres": "taddeo.png", "physician_2.tres": "taddeo.png", "physician_3.tres": "taddeo.png",
	"notary_adele_kept.tres": "adele.png", "notary_adele_failed.tres": "adele.png", "notary_adele_declined.tres": "adele.png",
	"redirect_serafina_kept.tres": "serafina.png", "redirect_serafina_failed.tres": "serafina.png", "redirect_serafina_declined.tres": "serafina.png",
	"matteo_signature_kept.tres": "matteo.png", "matteo_signature_failed.tres": "matteo.png", "matteo_signature_declined.tres": "matteo.png",
	"anselmo_bastiano_kept.tres": "anselmo.png", "anselmo_bastiano_failed.tres": "anselmo.png", "anselmo_bastiano_declined.tres": "anselmo.png",
	"circuit_adele.tres": "adele.png", "purse_nella.tres": "nella.png", "purse_tomaso.tres": "tomaso.png", "league_serafina.tres": "serafina.png", "league_leandro.tres": "leandro.png", "rite_anselmo.tres": "anselmo.png",
	"dandy_refusal.tres": "lorenzo.png", "porter_stage.tres": "tomaso.png", "draper_customs.tres": "emilio.png",
	"hatter_stairs.tres": "clara.png", "usurer_brow.tres": "vittorio.png", "gambler_hand.tres": "gasparo.png", "pippo_law.tres": "pippo.png",
	"hive_verdict.tres": "cecilia.png", "boar_ribbon.tres": "matteo.png", "watch_ring.tres": "ottavia.png",
		"leaflet_2.tres": "sandro.png", "marketday_2.tres": "silvio.png", "vineyard_2.tres": "raffaele.png", "ferry_3.tres": "benedetto.png",
	"ines_mill.tres": "ines.png", "draper_tent.tres": "emilio.png", "tomaso_oven.tres": "tomaso.png", "dance_masque.tres": "orsola.png",
	"giovanna_chest.tres": "giovanna.png", "usurer_tavern.tres": "vittorio.png", "hatter_apprentice.tres": "clara.png",
	"adele_pass.tres": "adele.png", "pippo_smoke.tres": "pippo.png", "gambler_tent.tres": "gasparo.png", "ines_crowd.tres": "ines.png", "orsola_moot.tres": "orsola.png", "hive_boar.tres": "cecilia.png", "dojo_zanobi.tres": "agostino.png",
	"ottavia_bread.tres": "ottavia.png", "giovanna_silk.tres": "giovanna.png", "leandro_tally.tres": "leandro.png", "nella_pipe.tres": "nella.png", "matteo_yard.tres": "matteo.png",
	"sandro_gauntlet.tres": "sandro.png", "bruno_yard_kept.tres": "bruno.png", "bruno_yard_failed.tres": "bruno.png", "bruno_yard_declined.tres": "bruno.png",
	"raffaele_sluice.tres": "raffaele.png", "silvio_pepper.tres": "silvio.png", "lucia_remeasure.tres": "lucia.png", "beatrice_show.tres": "beatrice.png",
	"draft_nino.tres": "nino.png",
	"posted_nino.tres": "nino.png",
	"widow_3.tres": "lucia.png", "adele_record.tres": "adele.png", "tomaso_yardgate.tres": "tomaso.png",
	"cecilia_drill.tres": "cecilia.png", "taddeo_tent.tres": "taddeo.png", "pippo_cap.tres": "pippo.png",  # 119c(3096)
	"ottavia_seal.tres": "ottavia.png", "giovanna_inlaw.tres": "giovanna.png", "anselmo_measure.tres": "anselmo.png",
	"draper_gown_s1_paid.tres": "emilio.png",  # 120d2(3158)
	"adele_agostino_kept.tres": "adele.png", "adele_agostino_failed.tres": "adele.png", "adele_agostino_declined.tres": "adele.png",  # 130(3179)
	"fair_1.tres": "matteo.png", "fair_2.tres": "matteo.png", "fair_3.tres": "matteo.png", "nella_dyke.tres": "nella.png",
	"cecilia_steps.tres": "cecilia.png", "nella_share.tres": "nella.png", "matteo_ribbon.tres": "matteo.png", "matteo_ribbon_kept.tres": "matteo.png", "ottavia_curfew.tres": "ottavia.png", "taddeo_troupe.tres": "taddeo.png",  # 209(3337)
	"silvio_weights.tres": "silvio.png", "benedetto_yard.tres": "benedetto.png",  # 130(3182)
}
## 그림이 없는 의뢰. 새 의뢰인이 그림 없이 들어오면 여기에 적는다(087b가 다시 비웠다).
## 106이 프루덴차 · 파스콰의 일곱(inn_1~3 · letter_1~4)을 더함(결정 2864 — 106b가 그림을 그리면 PORTRAITS로).
## 111이 모데스토 · 콘체타의 여섯(leaflet_1 · 3 · 4, marketday_1 · 3 · 4)을 더함(결정 2920 — 111b가 그림을 그리면 PORTRAITS로).
## 116이 노프리 · 카탈도의 여섯(vineyard_1 · 3 · 4, ferry_1 · 2 · 4)을 더함(결정 3044 — 116b가 그림을 그리면 PORTRAITS로).
## 117이 모데스토의 한 판(modesto_playbill)을 더함(결정 3063 — 111b가 모데스토 그림을 그리면 PORTRAITS로).
## 118이 한 판의 의뢰인 부두 짐꾼(draft_oddone)을 그림 없이 더함(결정 3070).
## 119가 리차르다 · 도메니코 · 콘체타의 일곱(widow_1 · 2 · 4, lastsheath_1 · 2 · 3, concetta_stall)을 그림 없이 더함(결정 3087 — 119b · 111b가 그림을 그리면 PORTRAITS로).
## 129가 11장 열쇠 unended_zanobi(젊은 귀족 자노비)를 그림 없이 더함(결정 3166).
## 같은 사람이 직함을 바꿔 다시 서는 그림(088b 결정 2654 · 118 결정 3068 — 니노는 2막에 필경사로 선다).
const RENAMED := {"adele.png": ["니노의 누이 아델레", "공증인 견습 아델레"], "nino.png": ["옛 결투사 니노", "필경사 니노"]}
const NO_PORTRAIT: Array[String] = ["circuit_prudenza.tres", "inn_1.tres", "inn_2.tres", "inn_3.tres", "letter_1.tres", "letter_2.tres", "letter_3.tres", "letter_4.tres", "leaflet_1.tres", "leaflet_3.tres", "leaflet_4.tres", "marketday_1.tres", "marketday_3.tres", "marketday_4.tres", "rite_lamberto.tres", "vineyard_1.tres", "vineyard_3.tres", "vineyard_4.tres", "ferry_1.tres", "ferry_2.tres", "ferry_4.tres", "pasqua_shelf.tres", "modesto_playbill.tres", "draft_oddone.tres", "widow_1.tres", "widow_2.tres", "widow_4.tres", "lastsheath_1.tres", "lastsheath_2.tres", "lastsheath_3.tres", "concetta_stall.tres", "cataldo_line.tres", "nofri_harvest.tres", "unended_zanobi.tres", "debt_1.tres", "debt_2.tres", "debt_3.tres", "debt_4.tres", "signs_modesto.tres", "signs_vincenza.tres", "brine_gate.tres", "cartello_1.tres", "cobbler_lesson.tres", "deposito_1.tres", "cartello_2.tres", "deposito_2.tres", "cartello_3.tres", "lorenzo_peg.tres", "candle_steps.tres", "cartello_4.tres", "deposito_3.tres", "well_woodpile.tres", "silk_retest.tres", "whetstone_debt.tres", "mill_dawn.tres", "lodging_drill.tres", "cooper_ground.tres", "drum_square.tres", "chestnut_bank.tres", "oil_awl.tres", "auction_bid.tres", "flower_steps.tres", "button_measure.tres", "mule_gate.tres", "apprentice_stand.tres", "cart_axle.tres", "glove_seal.tres", "primer_debt.tres", "stall_hold.tres", "dry_well.tres", "prudenza_lesson.tres", "prudenza_lesson_kept.tres", "lamp_alley.tres", "lute_string.tres", "paper_blot.tres", "water_path.tres", "rope_ground.tres", "cheese_gate.tres", "boot_shine.tres", "egg_wash.tres", "herb_path.tres", "glass_cup.tres", "plume_debt.tres", "goat_rope.tres"]  # 209c(3349) 열둘 · 209(3337) 여덟 · 208c(3328) 열둘  # 208(3309)  # 119c(3096) · 130(3182) 프루덴차 넷 · 207 둘
## T167 ③: 054의 셋과 056의 세라피나(챙 · 가발 · 방망이 · 장부가 틀 안 — 결정 872), 057의 코르넬리아(손질한 그림)와 실비오, 058c의 마테오, 067의 아델레 · 안셀모 · 니노, 080b의 다섯, 083b의 둘, 085b의 둘, 087b의 둘.
const NEW_THREE: Array[String] = ["cecilia.png", "leandro.png", "nella.png", "serafina.png", "cornelia.png", "silvio.png", "matteo.png", "adele.png", "anselmo.png", "nino.png", "pippo.png", "raffaele.png", "bruno.png", "lorenzo.png", "ottavia.png", "ferruccio.png", "sandro.png", "lucia.png", "giovanna.png", "benedetto.png", "taddeo.png"]
const PORTRAIT_DIR := "res://assets/art/clients/"
const PORTRAIT_SIZE := Vector2i(450, 675)
## T176: 닫힌 틈의 바탕 회색(결정 970). 손대지 못한 그림은 여기에 — 단정에서 빼고 INFO만(057 2부에서 비었다).
const POCKET_LEFT: Array[String] = []
const D2_ALPHA := 128
const D2_SPREAD := 6
const D2_LOW := 200
const D2_HIGH := 222
const POCKET_MIN := 20

## 앞 띠 첫 행의 아홉 점이 짙은 선이어야 한다(T2: 의뢰인 위에 벽 줄이 얹히지 않는다).
const LINE_Y := 0.22

var _tree: SceneTree


func list(tree: SceneTree) -> Array:
	_tree = tree
	return [
		{"id": "T77", "name": "카운터 그림: 의뢰인 그림의 자리·대신 서는 도형·이름 글, 배경 두 장과 층, 정산의 그림 경로", "fn": t77_counter_art},
		{"id": "T167", "name": "의뢰인과 그림: 이름 하나에 그림 하나, 새 셋의 틀", "fn": t167_client_portraits},
		{"id": "T176", "name": "의뢰인 그림의 닫힌 틈: 바탕 회색(d2)의 20화소 이상 덩이가 0", "fn": t176_pocket_gray},
		{"id": "T248", "name": "칼집 그림: 파일 둘의 크기 · 여백, 첫머리 판의 슬롯, 벽의 자리 · 층 · 겹침 없음", "fn": t248_scabbard},
	]


func cleanup() -> void:
	_tree = null


func _spawn_screen(path: String, day: DayState) -> Node:
	var screen: Node = (load(path) as PackedScene).instantiate()
	screen.set("day", day)
	_tree.root.add_child(screen)
	return screen


func _day_with(commission: Commission) -> DayState:
	var data := DayData.new()
	var list_one: Array[Commission] = [commission]
	data.commissions = list_one
	return DayState.new(load(ECONOMY_PATH) as EconomyRules, data)


## 화면의 바로 아래 자식 가운데 이름이 node_name인 것, 또는 그 이름이 비면 첫 PanelContainer의 차례. 없으면 -1.
func _index(screen: Node, node_name: String) -> int:
	for child in screen.get_children():
		if node_name == "" and child is PanelContainer:
			return child.get_index()
		if node_name != "" and child.name == node_name:
			return child.get_index()
	return -1


func _expect_order(errs: Array[String], screen: Node, names: Array[String], label: String) -> void:
	var last := -1
	for node_name in names:
		var at := _index(screen, node_name)
		if at < 0 or at <= last:
			errs.append("%s: 층 %s의 차례 %d (앞의 것 %d)" % [label, node_name if node_name != "" else "첫 패널", at, last])
		last = at


## 그림이 있으면 Room·CounterFront, 없으면 들보와 나무 띠의 이름 없는 노드다. 그림이 있을 때만 층을 이름으로 본다.
func _art_on() -> bool:
	return ResourceLoader.exists(Ui.COUNTER_ROOM_PATH) and ResourceLoader.exists(Ui.COUNTER_FRONT_PATH)


func _check_client(errs: Array[String], screen: Node, commission: Commission, label: String) -> void:
	var client := screen.get_node_or_null("Client") as Control
	if client == null:
		errs.append("%s: Client가 없음" % label)
		return
	var portrait := client.get_node_or_null("Portrait") as TextureRect
	if commission.client_portrait != null:
		if portrait == null or portrait.texture != commission.client_portrait:
			errs.append("%s: Portrait가 없거나 그 의뢰의 그림이 아님" % label)
		elif not Rect2(portrait.position, portrait.size).is_equal_approx(Ui.CLIENT_ART_RECT):
			errs.append("%s: Portrait의 자리 %s (기대 %s)" % [label, Rect2(portrait.position, portrait.size), Ui.CLIENT_ART_RECT])
		if client.has_node("Body") or client.has_node("Head"):
			errs.append("%s: 그림이 있는데 도형이 남아 있음" % label)
	elif portrait != null or not client.has_node("Body") or not client.has_node("Head"):
		errs.append("%s: 그림이 없는데 도형이 아님" % label)
	if not Ui.all_text(client).contains(commission.client_name):
		errs.append("%s: 의뢰인 이름 글이 없음" % label)


func t77_counter_art() -> String:
	var errs: Array[String] = []
	var all: Array[Commission] = CommissionLibrary.load_tree("res://data/commissions")
	if all.size() != PORTRAITS.size() + NO_PORTRAIT.size():
		errs.append("의뢰 %d개 (기대 %d)" % [all.size(), PORTRAITS.size() + NO_PORTRAIT.size()])
	var art := _art_on()
	for commission in all:
		var file := commission.resource_path.get_file()
		var label := file.get_basename()
		# 1. 데이터: 맞다를 받은 의뢰인만 그림이 있고 450×675다.
		var want_path: String = PORTRAIT_DIR + String(PORTRAITS.get(file, "")) if PORTRAITS.has(file) else ""
		var got_path := commission.client_portrait.resource_path if commission.client_portrait != null else ""
		if got_path != want_path:
			errs.append("%s: 그림 %s (기대 %s)" % [label, got_path, want_path])
		elif commission.client_portrait != null and Vector2i(commission.client_portrait.get_size()) != PORTRAIT_SIZE:
			errs.append("%s: 그림 크기 %s" % [label, Vector2i(commission.client_portrait.get_size())])
		# 2. 카운터: 자리, 미끄러짐의 시작, 이름 글.
		var day := _day_with(commission)
		var counter := _spawn_screen(Session.COUNTER_PATH, day)
		_check_client(errs, counter, commission, label + " 카운터")
		var client := counter.get_node_or_null("Client") as Control
		var start_x: float = -Ui.CLIENT_ART_RECT.end.x if commission.client_portrait != null else -Ui.CLIENT_SIZE.x
		if client != null and not is_equal_approx(client.position.x, start_x):
			errs.append("%s: 연 직후 Client.x %.1f (기대 %.1f)" % [label, client.position.x, start_x])
		# 3. 층: 방 < 의뢰인 < 앞 띠 < 말풍선.
		if art:
			_expect_order(errs, counter, ["Room", "Client", "CounterFront", ""], label + " 카운터")
		counter.free()
		# 5. 정산: 결과의 그림 경로와 정산 화면의 그림.
		day.accept()
		var record := DuelRecord.new()
		record.ended = true
		record.end_reason = DuelTypes.EndReason.CONDITION
		day.finish_duel(record)
		if String(day.last_result().get("client_portrait", "?")) != got_path:
			errs.append("%s: 정산 결과의 client_portrait '%s' (기대 '%s')" % [label, day.last_result().get("client_portrait", "?"), got_path])
		var settlement := _spawn_screen(Session.SETTLEMENT_PATH, day)
		_check_client(errs, settlement, commission, label + " 정산")
		if art:
			_expect_order(errs, settlement, ["Room", "Client", "CounterFront", ""], label + " 정산")
		settlement.free()
		day.proceed()
		if day.phase == DayState.Phase.CLOSING and art and file == "first_blood.tres":
			var closing := _spawn_screen(Session.CLOSING_PATH, day)
			_expect_order(errs, closing, ["Room", "CounterFront", "ResultPage"], "폐점")
			closing.free()
	# 4. 배경 두 장: 크기, 앞 띠의 자리와 높이, 앞 띠의 첫 행이 짙은 선.
	if not art:
		errs.append("배경 그림 %s·%s가 없음" % [Ui.COUNTER_ROOM_PATH, Ui.COUNTER_FRONT_PATH])
	else:
		var room := load(Ui.COUNTER_ROOM_PATH) as Texture2D
		var front := load(Ui.COUNTER_FRONT_PATH) as Texture2D
		var f := roundi(Ui.COUNTER_FRONT_Y * 1.5)
		if Vector2i(room.get_size()) != Vector2i(1920, 1080):
			errs.append("room.png 크기 %s" % Vector2i(room.get_size()))
		if Vector2i(front.get_size()) != Vector2i(1920, 1080 - f):
			errs.append("front.png 크기 %s (기대 1920×%d)" % [Vector2i(front.get_size()), 1080 - f])
		var image := front.get_image()
		if image != null:
			if image.is_compressed():
				image.decompress()
			for k in range(1, 10):
				var c := image.get_pixel(roundi(1920.0 * k / 10.0), 0)
				var y := 0.2126 * c.r + 0.7152 * c.g + 0.0722 * c.b
				if y >= LINE_Y:
					errs.append("front.png 첫 행 x %d의 Y %.3f (짙은 선이 아님)" % [roundi(1920.0 * k / 10.0), y])
		else:
			errs.append("front.png의 화소를 읽지 못함")
		var probe := Control.new()
		_tree.root.add_child(probe)
		Ui.add_counter_front(probe)
		var band := probe.get_node_or_null("CounterFront") as TextureRect
		if band == null or not is_equal_approx(band.position.y, Ui.COUNTER_FRONT_Y) or not is_equal_approx(band.position.y + band.size.y, 720.0):
			errs.append("CounterFront의 자리 %s" % (Rect2(band.position, band.size) if band != null else "없음"))
		probe.free()
	return "OK" if errs.is_empty() else ", ".join(errs)


# ================================================================ T167 의뢰인과 그림(계획 054, 결정 874)
## ① client_name → 그림 파일이 한 값(그림 없는 의뢰는 빈 값을 한 값으로 센다), 그림 파일 → client_name도 한 값.
## 역방향은 그림 없는 의뢰를 뺀다 — 결정 876으로 둘 이상이 도형으로 남아도 빈 값 하나에 이름 둘이 붙는 거짓 실패가 없게.
func _renamed_ok(file: String, a: String, b: String) -> bool:
	if not RENAMED.has(file):
		return false
	var names: Array = RENAMED[file]
	return names.has(a) and names.has(b)


func t167_client_portraits() -> String:
	var errs: Array[String] = []
	var all: Array[Commission] = CommissionLibrary.load_tree("res://data/commissions")
	var by_name := {}
	var by_file := {}
	for commission in all:
		var file := commission.client_portrait.resource_path.get_file() if commission.client_portrait != null else ""
		if by_name.has(commission.client_name) and String(by_name[commission.client_name]) != file:
			errs.append("[①] %s의 그림이 둘: '%s' · '%s' (%s)" % [commission.client_name, by_name[commission.client_name], file, commission.resource_path.get_file()])
		by_name[commission.client_name] = file
		if file == "":
			continue
		if by_file.has(file) and String(by_file[file]) != commission.client_name and not _renamed_ok(file, String(by_file[file]), commission.client_name):
			errs.append("[①] %s를 두 사람이 쓴다: %s · %s" % [file, by_file[file], commission.client_name])
		by_file[file] = commission.client_name
	# ② 어느 의뢰도 쓰지 않는 그림은 적기만 한다(053b의 cornelia.png는 057이 건다).
	var dir := DirAccess.open(PORTRAIT_DIR)
	if dir == null:
		errs.append("[②] %s를 열지 못함" % PORTRAIT_DIR)
	else:
		for f in dir.get_files():
			if f.get_extension() == "png" and not by_file.has(f):
				print("  INFO T167: %s%s는 어느 의뢰도 쓰지 않는다" % [PORTRAIT_DIR, f])
	# ③ 새 셋의 틀(결정 872): 위 두 모서리 알파 0, 위 4줄 · 위쪽 450행의 좌우 4열에 불투명(알파 ≥ 128) 0.
	for f in NEW_THREE:
		var path := PORTRAIT_DIR + f
		if not ResourceLoader.exists(path):
			print("  INFO T167: %s가 없다 — ③을 건너뛴다(결정 876)" % path)
			continue
		var image := (load(path) as Texture2D).get_image()
		if image == null:
			errs.append("[③] %s의 화소를 읽지 못함" % f)
			continue
		if image.is_compressed():
			image.decompress()
		var w := image.get_width()
		var h := image.get_height()
		if image.get_pixel(0, 0).a > 0.0 or image.get_pixel(w - 1, 0).a > 0.0:
			errs.append("[③] %s: 위 모서리의 알파 %.2f · %.2f" % [f, image.get_pixel(0, 0).a, image.get_pixel(w - 1, 0).a])
		var top := 0
		for y in 4:
			for x in w:
				if image.get_pixel(x, y).a >= 128.0 / 255.0:
					top += 1
		var sides := 0
		for y in mini(h, 450):
			for x in [0, 1, 2, 3, w - 4, w - 3, w - 2, w - 1]:
				if image.get_pixel(x, y).a >= 128.0 / 255.0:
					sides += 1
		if top > 0 or sides > 0:
			errs.append("[③] %s: 위 4줄의 불투명 %d · 위쪽 450행의 좌우 4열의 불투명 %d" % [f, top, sides])
	return "OK" if errs.is_empty() else ", ".join(errs)


## T176: 의뢰인 그림의 d2(닫힌 틈에 남은 바탕 회색) 20화소 이상 덩이가 0이다. 작은 점과 파일마다의 수는 INFO다.
## 가져온 텍스처가 아니라 원본 PNG를 읽는다(압축 · 경고에 기대지 않는다).
func t176_pocket_gray() -> String:
	var errs: Array[String] = []
	var dir := DirAccess.open(PORTRAIT_DIR)
	if dir == null:
		return "%s를 열지 못함" % PORTRAIT_DIR
	var files: Array[String] = []
	for f in dir.get_files():
		if f.get_extension() == "png":
			files.append(f)
	files.sort()
	for f in files:
		var image := Image.load_from_file(ProjectSettings.globalize_path(PORTRAIT_DIR + f))
		if image == null:
			errs.append("%s의 원본을 읽지 못함" % f)
			continue
		if image.is_compressed():
			image.decompress()
		image.convert(Image.FORMAT_RGBA8)
		var count := _d2_blobs(image)
		print("  INFO T176 %s: d2 화소 %d · 20화소 이상 덩이 %d · 작은 점 %d" % [f, count[0], count[1], count[2]])
		if int(count[1]) > 0:
			if POCKET_LEFT.has(f):
				print("  INFO T176 %s는 POCKET_LEFT라 단정에서 뺀다" % f)
			else:
				errs.append("%s: d2의 20화소 이상 덩이 %d개" % [f, count[1]])
	return "OK" if errs.is_empty() else ", ".join(errs)


## [d2 화소 수, 20화소 이상 덩이 수, 작은 점 수]. 4-연결 덩이다.
func _d2_blobs(image: Image) -> Array:
	var w := image.get_width()
	var h := image.get_height()
	var data := image.get_data()
	var mask := PackedByteArray()
	mask.resize(w * h)
	var total := 0
	for i in w * h:
		var r := int(data[i * 4])
		var g := int(data[i * 4 + 1])
		var b := int(data[i * 4 + 2])
		if int(data[i * 4 + 3]) < D2_ALPHA:
			continue
		if maxi(r, maxi(g, b)) - mini(r, mini(g, b)) > D2_SPREAD:
			continue
		if mini(r, mini(g, b)) < D2_LOW or maxi(r, maxi(g, b)) > D2_HIGH:
			continue
		mask[i] = 1
		total += 1
	var big := 0
	var small := 0
	for start in w * h:
		if mask[start] != 1:
			continue
		var size := 0
		var stack: Array[int] = [start]
		mask[start] = 2
		while not stack.is_empty():
			var at: int = stack.pop_back()
			size += 1
			var x := at % w
			@warning_ignore("integer_division")
			var y := at / w
			if x > 0 and mask[at - 1] == 1:
				mask[at - 1] = 2
				stack.append(at - 1)
			if x < w - 1 and mask[at + 1] == 1:
				mask[at + 1] = 2
				stack.append(at + 1)
			if y > 0 and mask[at - w] == 1:
				mask[at - w] = 2
				stack.append(at - w)
			if y < h - 1 and mask[at + w] == 1:
				mask[at + w] = 2
				stack.append(at + w)
		if size >= POCKET_MIN:
			big += 1
		else:
			small += 1
	return [total, big, small]


# ================================================================ T248 칼집 그림(계획 067, 결정 1704 · 1705)
const SCABBARD_HEIGHT := 600
const SCABBARD_MARGIN := 4
const SCABBARD_ROW_GAP := 2


## ① 파일 둘: 크기 같음 · 높이 600 · 바깥 4px 테의 알파 > 0 화소 0 · 불투명 첫 행과 끝 행의 차 ≤ 2px.
## ② 첫머리 판의 ScabbardSlot ③ add_room의 ScabbardWall ④ 카운터 · 정산의 층과 벽 자리의 겹침.
func t248_scabbard() -> String:
	var errs: Array[String] = []
	var images: Array[Image] = []
	for path in [Ui.SCABBARD_TIED_PATH, Ui.SCABBARD_UNTIED_PATH]:
		var image := Image.load_from_file(ProjectSettings.globalize_path(path))
		if image == null:
			errs.append("%s를 읽지 못함" % path)
			continue
		if image.is_compressed():
			image.decompress()
		image.convert(Image.FORMAT_RGBA8)
		images.append(image)
		if image.get_height() != SCABBARD_HEIGHT:
			errs.append("%s 높이 %d (기대 %d)" % [path.get_file(), image.get_height(), SCABBARD_HEIGHT])
		var rim := 0
		var first_row := -1
		var last_row := -1
		for y in image.get_height():
			for x in image.get_width():
				var a := image.get_pixel(x, y).a
				var on_rim := x < SCABBARD_MARGIN or y < SCABBARD_MARGIN or x >= image.get_width() - SCABBARD_MARGIN or y >= image.get_height() - SCABBARD_MARGIN
				if on_rim and a > 0.0:
					rim += 1
				if a >= 0.5:
					if first_row < 0:
						first_row = y
					last_row = y
		if rim > 0:
			errs.append("%s 바깥 %dpx 테에 알파 > 0 화소 %d" % [path.get_file(), SCABBARD_MARGIN, rim])
		var rows: Array[int] = [first_row, last_row]
		if path == Ui.SCABBARD_TIED_PATH:
			_rows_tied = rows
		else:
			if absi(_rows_tied[0] - rows[0]) > SCABBARD_ROW_GAP or absi(_rows_tied[1] - rows[1]) > SCABBARD_ROW_GAP:
				errs.append("두 그림의 불투명 첫 행 · 끝 행 차 %s vs %s (한도 %dpx)" % [_rows_tied, rows, SCABBARD_ROW_GAP])
	if images.size() == 2 and images[0].get_size() != images[1].get_size():
		errs.append("두 그림의 크기가 다름 %s vs %s" % [images[0].get_size(), images[1].get_size()])
	var tied := load(Ui.SCABBARD_TIED_PATH) as Texture2D
	# ② 첫머리 판
	var probe := Control.new()
	_tree.root.add_child(probe)
	var panel := ProloguePanel.open(probe, "글", "")
	var slot := panel.find_child("ScabbardSlot", true, false) as TextureRect
	if slot == null:
		errs.append("ScabbardSlot이 TextureRect가 아니거나 없음")
	else:
		if slot.texture != tied:
			errs.append("ScabbardSlot의 텍스처가 묶인 그림이 아님")
		if not slot.position.is_equal_approx(Vector2(0, 40)) or not slot.size.is_equal_approx(ProloguePanel.SCABBARD_SIZE):
			errs.append("ScabbardSlot 자리 %s 크기 %s" % [slot.position, slot.size])
		if slot.stretch_mode != TextureRect.STRETCH_KEEP_ASPECT_CENTERED or slot.expand_mode != TextureRect.EXPAND_IGNORE_SIZE:
			errs.append("ScabbardSlot의 늘임 %d 확장 %d" % [slot.stretch_mode, slot.expand_mode])
		if slot.mouse_filter != Control.MOUSE_FILTER_IGNORE:
			errs.append("ScabbardSlot이 마우스를 받음")
	probe.free()
	# ③ add_room
	var room_probe := Control.new()
	_tree.root.add_child(room_probe)
	Ui.add_room(room_probe)
	var room_at := _index(room_probe, "Room")
	var wall := room_probe.get_node_or_null("ScabbardWall") as TextureRect
	if wall == null:
		errs.append("ScabbardWall이 없음")
	else:
		if room_at < 0 or wall.get_index() != room_at + 1:
			errs.append("ScabbardWall이 Room 바로 다음이 아님 (%d, %d)" % [wall.get_index(), room_at])
		if wall.texture != tied:
			errs.append("ScabbardWall의 텍스처가 묶인 그림이 아님")
		if not Rect2(wall.position, wall.size).is_equal_approx(Ui.SCABBARD_WALL_RECT):
			errs.append("ScabbardWall 자리 %s (기대 %s)" % [Rect2(wall.position, wall.size), Ui.SCABBARD_WALL_RECT])
		if wall.mouse_filter != Control.MOUSE_FILTER_IGNORE:
			errs.append("ScabbardWall이 마우스를 받음")
	room_probe.free()
	# ④ 층과 겹침
	if Ui.SCABBARD_WALL_RECT.position.y < Ui.HEADER_HEIGHT or Ui.SCABBARD_WALL_RECT.end.y > Ui.COUNTER_FRONT_Y:
		errs.append("SCABBARD_WALL_RECT %s가 머리 띠 아래 · 카운터 앞 띠 위가 아님" % Ui.SCABBARD_WALL_RECT)
	var commission := load("res://data/commissions/first_blood.tres") as Commission
	var day := _day_with(commission)
	var counter := _spawn_screen(Session.COUNTER_PATH, day)
	_check_wall_layers(errs, counter, "카운터")
	counter.free()
	day.accept()
	var record := DuelRecord.new()
	record.ended = true
	record.end_reason = DuelTypes.EndReason.CONDITION
	day.finish_duel(record)
	var settlement := _spawn_screen(Session.SETTLEMENT_PATH, day)
	_check_wall_layers(errs, settlement, "정산")
	settlement.free()
	return "OK" if errs.is_empty() else ", ".join(errs)


var _rows_tied: Array[int] = [0, 0]


func _check_wall_layers(errs: Array[String], screen: Node, label: String) -> void:
	_expect_order(errs, screen, ["Room", "ScabbardWall", "Client"], label)
	var skip := [screen.get_node_or_null("Client"), screen.get_node_or_null("Room"), screen.get_node_or_null("ScabbardWall"), screen.get_node_or_null("CounterFront")]
	for c in screen.get_children():
		_wall_overlaps(errs, c, skip, label)


func _wall_overlaps(errs: Array[String], node: Node, skip: Array, label: String) -> void:
	if skip.has(node):
		return
	var control := node as Control
	if control != null:
		if not control.visible:
			return
		var solid := control is Button or control is PanelContainer or (control is Label and not (control as Label).text.is_empty())
		if solid and control.get_global_rect().size != Vector2.ZERO and control.get_global_rect().intersects(Ui.SCABBARD_WALL_RECT):
			errs.append("%s: %s(%s)가 벽의 칼집 자리와 겹침" % [label, control.name, control.get_global_rect()])
	for child in node.get_children():
		_wall_overlaps(errs, child, skip, label)
