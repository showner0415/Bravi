extends Node
const QuietExit := preload("res://tests/quiet_exit.gd")
## 의뢰인 서른일곱의 카운터 찍기(계획 034 결정 355, 계획 054가 셋을, 계획 056이 하나를, 계획 057이 둘을, 058c가 마테오를, 067이 아델레를, 080b가 다섯을, 083b가 둘을, 085b가 둘을, 087b가 둘을, 106b가 둘을, 101b가 아델레의 바뀜 그림 하나를, 111b가 둘을, 116b가 둘을, 109b2가 하나를, 119b가 둘을, 118b가 하나를 더했다). 의뢰마다 카운터 한 장, 미끄러짐이 끝난 뒤에 찍는다.
## 실행: tests/run_client_shots.ps1 (창, -- --shots=<폴더>). 폴더가 없거나 헤드리스면 저장하지 않고 돈다.
## 장마다 "size,<장>,<w>x<h>"와 "portrait,<장>,<x>,<y>,<w>,<h>"(Portrait의 1280×720 기준 화면 상자, 없으면 내지 않는다)를 낸다.

const Session := preload("res://scripts/game_session.gd")

## 장 이름 -> 의뢰 파일. 판 X1과 같은 차례다.
const SHOTS := [
	["counter-clara", "res://data/commissions/feather_cut.tres"],
	["counter-vittorio", "res://data/commissions/variants/first_blood_usurer.tres"],
	["counter-emilio", "res://data/commissions/first_blood.tres"],
	["counter-ines", "res://data/commissions/throw_match.tres"],
	["counter-gasparo", "res://data/commissions/variants/throw_bet.tres"],
	["counter-orsola", "res://data/commissions/variants/legs_only.tres"],
	["counter-tomaso", "res://data/commissions/variants/first_blood_poor.tres"],
	["counter-cecilia", "res://data/commissions/variants/court_beehive.tres"],
	["counter-leandro", "res://data/commissions/variants/noble_baker.tres"],
	["counter-nella", "res://data/commissions/variants/washer_ledger.tres"],
	["counter-serafina", "res://data/commissions/variants/proxy_challenge.tres"],
	["counter-cornelia", "res://data/commissions/variants/customs_boots.tres"],
	["counter-silvio", "res://data/commissions/variants/spice_armband.tres"],
	["counter-matteo", "res://data/commissions/variants/boar_drive.tres"],
	["counter-adele", "res://data/commissions/story/sheath_adele.tres"],
	["counter-pippo", "res://data/commissions/chains/carnival_1.tres"],
	["counter-raffaele", "res://data/commissions/chains/dyers_3.tres"],
	["counter-bruno", "res://data/commissions/chains/veteran_1.tres"],
	["counter-lorenzo", "res://data/commissions/chains/lace_1.tres"],
	["counter-ottavia", "res://data/commissions/chains/veteran_2.tres"],
	["counter-sandro", "res://data/commissions/chains/town_gown_1.tres"],
	["counter-ferruccio", "res://data/commissions/chains/town_gown_2.tres"],
	["counter-lucia", "res://data/commissions/chains/masterpiece_1.tres"],
	["counter-giovanna", "res://data/commissions/chains/wedding_1.tres"],
	["counter-benedetto", "res://data/commissions/chains/relic_1.tres"],
	["counter-taddeo", "res://data/commissions/chains/physician_1.tres"],
	["counter-prudenza", "res://data/commissions/story/circuit_prudenza.tres"],
	["counter-pasqua", "res://data/commissions/chains/inn_1.tres"],
	["counter-adele-notary", "res://data/commissions/story/circuit_adele.tres"],
	["counter-concetta", "res://data/commissions/chains/marketday_1.tres"],
	["counter-modesto", "res://data/commissions/chains/leaflet_1.tres"],
	["counter-nofri", "res://data/commissions/chains/vineyard_1.tres"],
	["counter-cataldo", "res://data/commissions/chains/ferry_1.tres"],
	["counter-lamberto", "res://data/commissions/story/rite_lamberto.tres"],
	["counter-ricciarda", "res://data/commissions/chains/widow_1.tres"],
	["counter-domenico", "res://data/commissions/chains/lastsheath_1.tres"],
	["counter-dock_porter", "res://data/commissions/story/draft_oddone.tres"],
]
## 미끄러짐(0.45초)이 끝나고 한참 뒤에 찍는다.
const SETTLE_MSEC := 900

var _shots_dir := ""
var _i := -1
var _node: Node
var _since := 0
var _frames := 0


func _ready() -> void:
	for arg in OS.get_cmdline_user_args():
		if arg.begins_with("--shots="):
			_shots_dir = arg.trim_prefix("--shots=")
	if _shots_dir != "" and DisplayServer.get_name() != "headless":
		DirAccess.make_dir_recursive_absolute(_shots_dir)
	else:
		_shots_dir = ""
	_next()


func _next() -> void:
	if _node != null:
		_node.free()
		_node = null
	_i += 1
	if _i >= SHOTS.size():
		print("CLIENT SHOTS OK %d" % SHOTS.size())
		set_process(false)
		QuietExit.finish(get_tree(), 0)
		return
	var data := DayData.new()
	var commissions: Array[Commission] = [load(String(SHOTS[_i][1])) as Commission]
	data.commissions = commissions
	var day := DayState.new(load(Session.ECONOMY_PATH), data, load(Session.CATALOG_PATH), null, load(Session.REPUTATION_PATH))
	_node = (load(Session.COUNTER_PATH) as PackedScene).instantiate()
	_node.set("day", day)
	add_child(_node)
	_since = Time.get_ticks_msec()
	_frames = 0


func _process(_delta: float) -> void:
	if _node == null:
		return
	_frames += 1
	if _frames < 3 or Time.get_ticks_msec() - _since < SETTLE_MSEC:
		return
	var shot := String(SHOTS[_i][0])
	# 헤드리스는 화면 텍스처가 없어 get_image()가 null이다(054-2, 결정 968). 크기는 뷰포트 상자로 낸다.
	if DisplayServer.get_name() == "headless":
		var box_size := Vector2i(get_viewport().get_visible_rect().size)
		print("size,%s,%dx%d" % [shot, box_size.x, box_size.y])
	else:
		var image := get_viewport().get_texture().get_image()
		if _shots_dir != "":
			image.save_png(_shots_dir.path_join(shot + ".png"))
		print("size,%s,%dx%d" % [shot, image.get_width(), image.get_height()])
	var portrait := _node.get_node_or_null("Client/Portrait") as Control
	if portrait != null:
		var box := portrait.get_global_rect()
		print("portrait,%s,%d,%d,%d,%d" % [shot, roundi(box.position.x), roundi(box.position.y), roundi(box.size.x), roundi(box.size.y)])
	_next()
