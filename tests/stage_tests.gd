extends RefCounted
## T72·T73: 결투 무대(계획 031). 무대 데이터와 의뢰의 배정, 결투 씬의 무대. T73은 HUD의 필사본 패널(계획 033).

const DUEL_PATH := "res://scenes/duel/duel.tscn"
const STAGE_DIR := "res://data/stages/"
const DEFAULT_STAGE := "alley.tres"
const DAY1_PATH := "res://data/days/day_01.tres"
## 결정 338: 셋 모두 1920×1080(1920 창에서 1:1).
const STAGE_SIZES := {"alley.tres": Vector2i(1920, 1080), "court.tres": Vector2i(1920, 1080), "piazza.tres": Vector2i(1920, 1080)}
## 결정 295의 표: 의뢰 파일 -> 무대 파일.
const ASSIGNED := {
	"first_blood.tres": "piazza.tres", "feather_cut.tres": "alley.tres", "throw_match.tres": "court.tres",
	"first_blood_usurer.tres": "piazza.tres", "throw_bet.tres": "alley.tres", "throw_bet_s1_kept.tres": "alley.tres", "throw_bet_s1_failed.tres": "alley.tres", "usurer_hand_s1_done.tres": "court.tres",
	"first_blood_poor.tres": "alley.tres", "legs_only.tres": "court.tres", "legs_only_s1_kept.tres": "court.tres", "legs_only_s1_failed.tres": "court.tres", "first_blood_usurer_s1_kept.tres": "piazza.tres", "first_blood_usurer_s1_failed.tres": "piazza.tres",
	"spar.tres": "court.tres", "court_beehive.tres": "court.tres", "noble_baker.tres": "alley.tres",
	"pair_hatter.tres": "piazza.tres", "pair_baker.tres": "piazza.tres", "after_baker.tres": "piazza.tres", "after_hatter.tres": "alley.tres",
	"close_baker.tres": "piazza.tres", "rival_milliner.tres": "alley.tres", "dun_master.tres": "court.tres",
	"washer_ledger.tres": "piazza.tres",
	"swarm_customs.tres": "court.tres", "spice_armband.tres": "alley.tres", "customs_boots.tres": "piazza.tres", "dance_beat.tres": "court.tres", "bet_falls.tres": "piazza.tres", "noble_ledger.tres": "alley.tres",
	"proxy_challenge.tres": "piazza.tres", "return_hatter.tres": "piazza.tres", "return_baker.tres": "alley.tres", "washer_hand.tres": "alley.tres",
	"boar_drive.tres": "piazza.tres", "sister_sword.tres": "alley.tres",
	"dojo_1.tres": "court.tres", "dojo_2.tres": "court.tres", "dojo_3.tres": "piazza.tres", "dojo_4.tres": "court.tres",
	"dyers_1.tres": "piazza.tres", "dyers_2.tres": "alley.tres", "dyers_3.tres": "court.tres",
	"fathers_sword_1.tres": "alley.tres", "fathers_sword_2.tres": "piazza.tres", "fathers_sword_3.tres": "piazza.tres",
	"carnival_1.tres": "piazza.tres", "carnival_2.tres": "alley.tres", "carnival_3.tres": "piazza.tres",
	"lace_1.tres": "court.tres", "lace_2.tres": "alley.tres", "lace_3.tres": "piazza.tres", "lace_4.tres": "alley.tres",
	"veteran_1.tres": "alley.tres", "veteran_2.tres": "piazza.tres", "veteran_3.tres": "court.tres", "veteran_4.tres": "piazza.tres",
	"sheath_adele.tres": "court.tres", "hearing_anselmo.tres": "piazza.tres", "market_silvio.tres": "alley.tres",
	"ledger_serafina.tres": "alley.tres", "amends_leandro.tres": "piazza.tres",
	"draper_apron.tres": "piazza.tres", "bet_head.tres": "piazza.tres", "dance_shove.tres": "court.tres",
	"draper_apron_s1_kept.tres": "piazza.tres", "draper_apron_s1_failed.tres": "piazza.tres", "dance_shove_s1_done.tres": "court.tres",
	"draper_belt.tres": "piazza.tres", "dance_hall.tres": "court.tres",
	"porter_price.tres": "alley.tres", "washer_bank.tres": "piazza.tres",
	"boar_ledger.tres": "piazza.tres", "silvio_band.tres": "piazza.tres", "watch_gown.tres": "piazza.tres",
	"sister_hat.tres": "alley.tres", "milliner_hold.tres": "alley.tres", "milliner_hold_pre_mask.tres": "alley.tres", "milliner_hold_s1_done.tres": "alley.tres","usurer_hand.tres": "court.tres",
	"scar_nino.tres": "alley.tres", "guild_matteo.tres": "piazza.tres",
	"edict_anselmo.tres": "piazza.tres",
	"draper_silk.tres": "piazza.tres", "guild_hat.tres": "court.tres", "count_toll.tres": "alley.tres", "hive_pipe.tres": "court.tres", "dance_booth.tres": "piazza.tres", "saffron_hand.tres": "piazza.tres", "easter_feud.tres": "alley.tres",
	"raffaele_pond.tres": "alley.tres", "silvio_scale.tres": "piazza.tres", "hive_hireling.tres": "court.tres",
	"appeal_1.tres": "court.tres", "appeal_2.tres": "court.tres", "appeal_3.tres": "alley.tres",
	"town_gown_1.tres": "alley.tres", "town_gown_2.tres": "court.tres", "town_gown_3.tres": "piazza.tres", "town_gown_4.tres": "court.tres",
	"clara_mask.tres": "piazza.tres", "draper_gown.tres": "court.tres", "usurer_exam.tres": "piazza.tres", "usurer_exam_s3.tres": "piazza.tres", "bet_hand.tres": "alley.tres", "dance_dawn.tres": "court.tres", "draper_proxy.tres": "piazza.tres", "bet_witness.tres": "alley.tres", "usurer_wharf.tres": "alley.tres", "milliner_sleeve.tres": "piazza.tres",
	"first_blood_pre_gown.tres": "piazza.tres", "first_blood_usurer_pre_exam.tres": "piazza.tres", "bet_head_pre_hand.tres": "piazza.tres", "throw_match_s1_late.tres": "court.tres",
	"throw_match_s1_kept.tres": "court.tres", "throw_match_s1_failed.tres": "court.tres", "sister_hat_s1_kept.tres": "alley.tres", "sister_hat_s1_failed.tres": "alley.tres",
	"clara_mask_s1_kept.tres": "piazza.tres", "clara_mask_s1_failed.tres": "piazza.tres", "clara_mask_s2.tres": "piazza.tres", "clara_mask_s3.tres": "piazza.tres", "milliner_hold_s2_pre_mask.tres": "alley.tres", "milliner_hold_s3_pre_mask.tres": "alley.tres","first_blood_usurer_s2_pre_exam.tres": "piazza.tres", "first_blood_usurer_s3_pre_exam.tres": "piazza.tres",
	"throw_match_pre_act2.tres": "court.tres", "throw_match_s2.tres": "court.tres", "throw_match_s3.tres": "court.tres", "throw_bet_pre_act2.tres": "alley.tres", "throw_bet_s2.tres": "alley.tres", "throw_bet_s3.tres": "alley.tres","milliner_hold_pre_act2.tres": "alley.tres", "milliner_hold_s2.tres": "alley.tres", "milliner_hold_s3.tres": "alley.tres",
	"draper_apron_pre_act2.tres": "piazza.tres", "draper_apron_s2.tres": "piazza.tres", "legs_only_pre_act2.tres": "court.tres", "legs_only_s2.tres": "court.tres", "legs_only_s2_kept.tres": "court.tres", "first_blood_usurer_pre_act2.tres": "piazza.tres", "first_blood_usurer_s2.tres": "piazza.tres", "first_blood_usurer_s3.tres": "piazza.tres", "draper_apron_s3.tres": "piazza.tres", "legs_only_s3.tres": "court.tres", "legs_only_s3_kept.tres": "court.tres",
	"masterpiece_1.tres": "court.tres", "masterpiece_2.tres": "alley.tres", "masterpiece_3.tres": "court.tres",
	"wedding_1.tres": "court.tres", "wedding_2.tres": "alley.tres", "wedding_3.tres": "piazza.tres", "draper_awning.tres": "piazza.tres",
	"relic_1.tres": "alley.tres", "relic_2.tres": "court.tres", "relic_3.tres": "piazza.tres", "relic_4.tres": "alley.tres",
	"physician_1.tres": "court.tres", "physician_2.tres": "alley.tres", "physician_3.tres": "piazza.tres", "customs_dice.tres": "court.tres",
	"notary_adele_kept.tres": "court.tres", "notary_adele_failed.tres": "court.tres", "notary_adele_declined.tres": "court.tres",
	"redirect_serafina_kept.tres": "piazza.tres", "redirect_serafina_failed.tres": "piazza.tres", "redirect_serafina_declined.tres": "piazza.tres",
	"matteo_signature_kept.tres": "piazza.tres", "matteo_signature_failed.tres": "piazza.tres", "matteo_signature_declined.tres": "piazza.tres",
	"anselmo_bastiano_kept.tres": "piazza.tres", "anselmo_bastiano_failed.tres": "piazza.tres", "anselmo_bastiano_declined.tres": "piazza.tres",
	"circuit_adele.tres": "piazza.tres", "circuit_prudenza.tres": "alley.tres",
	"purse_nella.tres": "court.tres", "purse_tomaso.tres": "alley.tres", "league_serafina.tres": "piazza.tres", "league_leandro.tres": "court.tres",
	"rite_anselmo.tres": "piazza.tres", "rite_lamberto.tres": "court.tres", "draft_nino.tres": "court.tres", "posted_nino.tres": "piazza.tres", "draft_oddone.tres": "alley.tres", "signs_modesto.tres": "piazza.tres", "signs_vincenza.tres": "alley.tres",
	"inn_1.tres": "court.tres", "inn_2.tres": "alley.tres", "inn_3.tres": "court.tres",
	"letter_1.tres": "alley.tres", "letter_2.tres": "piazza.tres", "letter_3.tres": "court.tres", "letter_4.tres": "alley.tres",
	"dandy_refusal.tres": "piazza.tres", "porter_stage.tres": "court.tres", "draper_customs.tres": "piazza.tres",
	"hatter_stairs.tres": "alley.tres", "usurer_brow.tres": "court.tres", "gambler_hand.tres": "alley.tres", "pippo_law.tres": "piazza.tres",
	"hive_verdict.tres": "court.tres", "boar_ribbon.tres": "piazza.tres", "watch_ring.tres": "piazza.tres",
	"leaflet_1.tres": "court.tres", "leaflet_2.tres": "alley.tres", "leaflet_3.tres": "court.tres", "leaflet_4.tres": "court.tres",
	"marketday_1.tres": "piazza.tres", "marketday_2.tres": "piazza.tres", "marketday_3.tres": "piazza.tres", "marketday_4.tres": "piazza.tres",
	"vineyard_1.tres": "court.tres", "vineyard_2.tres": "alley.tres", "vineyard_3.tres": "court.tres", "vineyard_4.tres": "court.tres",
	"ferry_1.tres": "alley.tres", "ferry_2.tres": "piazza.tres", "ferry_3.tres": "alley.tres", "ferry_4.tres": "piazza.tres",
	"ines_mill.tres": "alley.tres", "draper_tent.tres": "piazza.tres", "tomaso_oven.tres": "alley.tres", "dance_masque.tres": "piazza.tres",
	"giovanna_chest.tres": "court.tres", "usurer_tavern.tres": "alley.tres", "hatter_apprentice.tres": "piazza.tres",
	"adele_pass.tres": "alley.tres", "pippo_smoke.tres": "alley.tres", "gambler_tent.tres": "piazza.tres", "ines_crowd.tres": "piazza.tres", "orsola_moot.tres": "court.tres", "hive_boar.tres": "court.tres", "dojo_zanobi.tres": "piazza.tres",
	"ottavia_bread.tres": "piazza.tres", "pasqua_shelf.tres": "court.tres", "giovanna_silk.tres": "alley.tres", "leandro_tally.tres": "piazza.tres", "nella_pipe.tres": "alley.tres", "matteo_yard.tres": "court.tres",
	"sandro_gauntlet.tres": "alley.tres", "modesto_playbill.tres": "piazza.tres", "bruno_yard_kept.tres": "court.tres", "bruno_yard_failed.tres": "court.tres", "bruno_yard_declined.tres": "court.tres",
	"raffaele_sluice.tres": "alley.tres", "silvio_pepper.tres": "piazza.tres", "lucia_remeasure.tres": "court.tres", "beatrice_show.tres": "piazza.tres",
	"widow_1.tres": "alley.tres", "lastsheath_1.tres": "alley.tres", "concetta_stall.tres": "piazza.tres", "widow_2.tres": "court.tres", "lastsheath_2.tres": "court.tres",
	"widow_3.tres": "piazza.tres", "lastsheath_3.tres": "alley.tres", "adele_record.tres": "court.tres", "widow_4.tres": "alley.tres", "tomaso_yardgate.tres": "court.tres",
	"cecilia_drill.tres": "alley.tres", "taddeo_tent.tres": "court.tres", "pippo_cap.tres": "piazza.tres", "cataldo_line.tres": "alley.tres",  # 119c(3096)
	"ottavia_seal.tres": "piazza.tres", "giovanna_inlaw.tres": "court.tres", "unended_zanobi.tres": "piazza.tres", "nofri_harvest.tres": "court.tres", "anselmo_measure.tres": "alley.tres",
	"draper_gown_s1_paid.tres": "court.tres",  # 120d2(3158)
	"adele_agostino_kept.tres": "court.tres", "adele_agostino_failed.tres": "court.tres", "adele_agostino_declined.tres": "court.tres",  # 130(3179)
	"debt_1.tres": "alley.tres", "nella_dyke.tres": "alley.tres", "fair_1.tres": "piazza.tres", "debt_2.tres": "court.tres", "silvio_weights.tres": "piazza.tres",
	"fair_2.tres": "piazza.tres", "benedetto_yard.tres": "court.tres", "debt_3.tres": "piazza.tres", "fair_3.tres": "alley.tres", "debt_4.tres": "alley.tres",  # 130(3182)
	"cartello_1.tres": "piazza.tres", "cartello_2.tres": "court.tres", "cartello_3.tres": "court.tres", "cartello_4.tres": "alley.tres", "deposito_1.tres": "court.tres", "deposito_2.tres": "alley.tres",
	"deposito_3.tres": "court.tres", "lorenzo_peg.tres": "court.tres", "brine_gate.tres": "alley.tres", "cobbler_lesson.tres": "alley.tres", "candle_steps.tres": "piazza.tres", "well_woodpile.tres": "alley.tres",  # 208(3309)
	"silk_retest.tres": "court.tres", "whetstone_debt.tres": "alley.tres", "mill_dawn.tres": "alley.tres", "lodging_drill.tres": "court.tres", "cooper_ground.tres": "court.tres", "drum_square.tres": "piazza.tres",
	"chestnut_bank.tres": "alley.tres", "oil_awl.tres": "piazza.tres", "auction_bid.tres": "court.tres", "flower_steps.tres": "piazza.tres", "button_measure.tres": "alley.tres", "mule_gate.tres": "piazza.tres",  # 208c(3322)
	"apprentice_stand.tres": "alley.tres", "cart_axle.tres": "piazza.tres", "glove_seal.tres": "alley.tres", "primer_debt.tres": "court.tres", "stall_hold.tres": "piazza.tres", "dry_well.tres": "piazza.tres",
	"cecilia_steps.tres": "court.tres", "nella_share.tres": "alley.tres", "prudenza_lesson.tres": "court.tres", "prudenza_lesson_kept.tres": "court.tres", "matteo_ribbon.tres": "piazza.tres", "matteo_ribbon_kept.tres": "piazza.tres",
	"ottavia_curfew.tres": "alley.tres", "taddeo_troupe.tres": "piazza.tres",  # 209(3337)
	"lamp_alley.tres": "alley.tres", "boot_shine.tres": "piazza.tres", "paper_blot.tres": "alley.tres", "water_path.tres": "court.tres", "rope_ground.tres": "court.tres", "cheese_gate.tres": "piazza.tres",
	"lute_string.tres": "piazza.tres", "egg_wash.tres": "alley.tres", "herb_path.tres": "alley.tres", "glass_cup.tres": "court.tres", "plume_debt.tres": "piazza.tres", "goat_rope.tres": "court.tres",  # 209c(3349)
}
## 결정 316의 패널: 이름 -> [앵커, 앵커 기준 사각형, 1280×720의 화면 사각형].
const PANELS := {
	"PanelTopLeft": [Vector2(0, 0), Rect2(10, 6, 330, 150), Rect2(10, 6, 330, 150)],
	"PanelTop": [Vector2(0.5, 0), Rect2(-294, 4, 548, 56), Rect2(346, 4, 548, 56)],
	"PanelTopRight": [Vector2(1, 0), Rect2(-380, 6, 372, 58), Rect2(900, 6, 372, 58)],
	"PanelBottomLeft": [Vector2(0, 1), Rect2(10, -164, 340, 58), Rect2(10, 556, 340, 58)],
	"PanelBottomRight": [Vector2(1, 1), Rect2(-500, -170, 492, 64), Rect2(780, 550, 492, 64)],
}
## 덧말이 붙어 자란 조준 패널과 엉킴 경고 글자의 화면 사각형(결정 316·318).
const GROWN_AIM := Rect2(780, 526, 492, 88)
const BIND_WARNING_SCREEN := Rect2(510, 550, 260, 40)
const PANEL_STYLE := "res://scripts/ui/manuscript_panel_style.gd"
## 바이블 6절의 조용한 구역(x 433~847 · y 62~683).
const QUIET := Rect2(433, 62, 414, 621)

var _tree: SceneTree


func list(tree: SceneTree) -> Array:
	_tree = tree
	return [
		{"id": "T72", "name": "무대: 데이터 셋, 의뢰 스물여덟의 배정, 1일차가 서로 다른 곳, 결투 씬의 무대", "fn": t72_stages},
		{"id": "T73", "name": "HUD의 필사본 패널 다섯·층·마우스 무시·조준 패널의 높이(결정 316)", "fn": t73_hud_panels},
	]


func cleanup() -> void:
	_tree = null


func _spawn(commission: Commission) -> Node:
	var duel: Node = (load(DUEL_PATH) as PackedScene).instantiate()
	if commission != null:
		duel.set("commission", commission)
	duel.set("mouse_aim_enabled", false)
	duel.set("rng_seed", 1)
	_tree.root.add_child(duel)
	return duel


func t72_stages() -> String:
	var errs: Array[String] = []
	for file: String in STAGE_SIZES:
		var stage := load(STAGE_DIR + file) as StageData
		if stage == null or stage.texture == null or stage.stage_name == "":
			errs.append("%s: StageData·그림·이름 없음" % file)
		elif Vector2i(stage.texture.get_size()) != STAGE_SIZES[file]:
			errs.append("%s: 그림 크기 %s (기대 %s)" % [file, Vector2i(stage.texture.get_size()), STAGE_SIZES[file]])
	var all: Array[Commission] = CommissionLibrary.load_tree("res://data/commissions")
	if all.size() != ASSIGNED.size():
		errs.append("의뢰 %d개 (기대 %d)" % [all.size(), ASSIGNED.size()])
	for c in all:
		var file := c.resource_path.get_file()
		var got := c.stage.resource_path.get_file() if c.stage != null else "(없음)"
		if ASSIGNED.get(file, "") != got:
			errs.append("%s의 무대 %s (기대 %s)" % [file, got, ASSIGNED.get(file, "?")])
	var seen := {}
	for c: Commission in (load(DAY1_PATH) as DayData).commissions:
		seen[c.stage] = true
	if seen.size() != 3:
		errs.append("1일차 세 의뢰의 무대가 서로 다르지 않음(%d곳)" % seen.size())
	for path: String in ["res://data/commissions/feather_cut.tres", "res://data/commissions/throw_match.tres", ""]:
		var duel := _spawn(load(path) as Commission if path != "" else null)
		# 의뢰가 없어도 세션의 의뢰를 받을 수 있어(_ready), 기대는 씬이 실제로 쓴 의뢰에서 셈한다.
		var used: Commission = duel.get("commission")
		var want := (used.stage if used != null and used.stage != null else load(STAGE_DIR + DEFAULT_STAGE) as StageData).texture
		var tex := (duel.get_node("Background/Stage") as TextureRect).texture
		if tex == null or tex.resource_path != want.resource_path:
			errs.append("%s: 무대 그림 %s (기대 %s)" % [path if path != "" else "의뢰 없음", tex.resource_path if tex != null else "없음", want.resource_path])
		if not duel.has_node("Background/Color"):
			errs.append("Background/Color가 없음")
		duel.free()
	return "OK" if errs.is_empty() else ", ".join(errs)


func t73_hud_panels() -> String:
	var errs: Array[String] = []
	var duel := _spawn(null)
	var hud := duel.get_node("HUD")
	# 판은 멀리에서 시작해 조준 패널이 이미 한 줄 자라 있다. 패널의 자리는 교전에서 견준다.
	var start_core: DuelCore = duel.get("core")
	start_core.distance = DuelTypes.Distance.ENGAGE
	hud.call("refresh", start_core)
	var back := hud.get_node_or_null("Back") as CanvasLayer
	if back == null or back.layer != -1:
		errs.append("HUD/Back 층이 없거나 layer가 -1이 아님")
	if (duel.get_node("Background") as CanvasLayer).layer != -2:
		errs.append("Background의 layer %d (기대 -2)" % (duel.get_node("Background") as CanvasLayer).layer)
	var root := hud.get_node_or_null("Back/Root")
	var screens: Array[Rect2] = []
	for panel_name: String in PANELS:
		var panel: Panel = root.get_node_or_null(panel_name) as Panel if root != null else null
		var want: Array = PANELS[panel_name]
		if panel == null:
			errs.append("%s가 HUD/Back/Root 아래에 없거나 Panel이 아님" % panel_name)
			continue
		var style := panel.get_theme_stylebox("panel")
		if style == null or style.get_script() == null or (style.get_script() as Script).resource_path != PANEL_STYLE:
			errs.append("%s의 패널 꼴이 필사본이 아님" % panel_name)
		var anchor: Vector2 = want[0]
		var local: Rect2 = want[1]
		var at := Vector2(panel.anchor_left, panel.anchor_top)
		var off := Rect2(panel.offset_left, panel.offset_top, panel.offset_right - panel.offset_left, panel.offset_bottom - panel.offset_top)
		if not at.is_equal_approx(anchor) or not off.is_equal_approx(local):
			errs.append("%s: 앵커 %s 사각형 %s" % [panel_name, at, off])
		var screen := Rect2(anchor * Vector2(1280, 720) + local.position, local.size)
		if not screen.is_equal_approx(want[2]):
			errs.append("%s: 화면 사각형 %s가 결정 316과 다름" % [panel_name, screen])
		if screen.intersects(QUIET) != (panel_name == "PanelBottomRight"):
			errs.append("%s: 조용한 구역과의 겹침이 결정 316과 다름" % panel_name)
		screens.append(screen)
	# 조준 패널은 덧말이 있으면 위로 24 자란다. 자란 꼴도 다른 패널·엉킴 경고와 겹치지 않아야 한다.
	screens.append(GROWN_AIM)
	screens.append(BIND_WARNING_SCREEN)
	var aim_rect: Rect2 = PANELS["PanelBottomRight"][2]
	for i in screens.size():
		for j in range(i + 1, screens.size()):
			# 자라기 전과 뒤의 조준 패널끼리는 겹치는 것이 맞다.
			if screens[i].is_equal_approx(aim_rect) and screens[j].is_equal_approx(GROWN_AIM):
				continue
			if screens[i].intersects(screens[j]):
				errs.append("사각형 %s와 %s가 겹침" % [screens[i], screens[j]])
	var warning := hud.find_child("BindWarning", true, false) as Label
	if warning == null or not Rect2(warning.anchor_left * 1280 + warning.offset_left, warning.anchor_top * 720 + warning.offset_top,
			warning.offset_right - warning.offset_left, warning.offset_bottom - warning.offset_top).is_equal_approx(BIND_WARNING_SCREEN):
		errs.append("엉킴 경고의 자리가 결정 318과 다름")
	if hud.find_child("HelpBar", true, false) != null or hud.get("_help_label") != null:
		errs.append("결투 HUD에 도움말 띠나 글이 남아 있음(결정 323)")
	# 패널 안의 글은 테두리 없음, 무대 위 글(기록·디버그·엉킴 경고)은 테두리 있음(결정 319).
	if root != null:
		for label: Label in root.find_children("*", "Label", true, false):
			if label.get_theme_constant("outline_size") != 0:
				errs.append("패널 안 라벨 %s의 테두리 %d" % [label.name, label.get_theme_constant("outline_size")])
	for field: String in ["_log_label", "_debug_label", "_bind_warning"]:
		var label := hud.get(field) as Label
		if label == null or label.get_theme_constant("outline_size") <= 0 or label.get_parent().get_parent() != hud:
			errs.append("무대 위 글 %s가 앞 층에 없거나 테두리가 없음" % field)
	# 조준 패널의 높이: 멀리에서는 덧말 한 줄만큼 높다.
	var core: DuelCore = duel.get("core")
	var aim_panel: Panel = root.get_node_or_null("PanelBottomRight") as Panel if root != null else null
	if core != null and aim_panel != null:
		for row: Array in [[DuelTypes.Distance.FAR, 526.0], [DuelTypes.Distance.ENGAGE, 550.0]]:
			core.distance = row[0]
			hud.call("refresh", core)
			if not is_equal_approx(720.0 + aim_panel.offset_top, row[1]):
				errs.append("간격 %d에서 조준 패널의 윗변 %.0f (기대 %.0f)" % [row[0], 720.0 + aim_panel.offset_top, row[1]])
	# 결투 입력은 _unhandled_input으로 받으므로 HUD와 결과 패널의 Control은 모두 마우스를 무시해야 한다(결정 314).
	for owner_path: String in ["HUD", "ResultPanel"]:
		for control: Control in duel.get_node(owner_path).find_children("*", "Control", true, false):
			if control.mouse_filter != Control.MOUSE_FILTER_IGNORE:
				errs.append("%s의 %s가 마우스를 받음" % [owner_path, control.name])
	duel.free()
	return "OK" if errs.is_empty() else ", ".join(errs)
