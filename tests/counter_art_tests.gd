extends RefCounted
## T77: 카운터 그림(계획 034). 의뢰인 그림의 자리·대신 서는 도형·이름 글, 배경 두 장과 층, 정산의 그림 경로.
## 화면에는 day를 직접 넣는다(GameSession 오토로드에 의존하지 않는다).

const Session := preload("res://scripts/game_session.gd")
const Ui := preload("res://scripts/day_ui.gd")
const ECONOMY_PATH := "res://data/economy_rules.tres"
## 판 X1에서 "맞다"를 받은 의뢰인(결정 354). 의뢰 파일 -> 그림 파일. 없는 의뢰는 도형이다.
const PORTRAITS := {
	"feather_cut.tres": "clara.png", "first_blood_usurer.tres": "vittorio.png", "first_blood.tres": "emilio.png",
	"throw_match.tres": "ines.png", "throw_bet.tres": "gasparo.png", "legs_only.tres": "orsola.png",
	"first_blood_poor.tres": "tomaso.png", "spar.tres": "agostino.png",
	"pair_hatter.tres": "beatrice.png", "after_baker.tres": "beatrice.png", "pair_baker.tres": "guglielmo.png", "after_hatter.tres": "guglielmo.png",
	"close_baker.tres": "guglielmo.png", "rival_milliner.tres": "clara.png", "dun_master.tres": "vittorio.png",
	"court_beehive.tres": "cecilia.png", "noble_baker.tres": "leandro.png", "washer_ledger.tres": "nella.png",
	"return_hatter.tres": "beatrice.png", "return_baker.tres": "guglielmo.png", "washer_hand.tres": "nella.png",
	"proxy_challenge.tres": "serafina.png",
	"swarm_customs.tres": "cecilia.png", "customs_boots.tres": "cornelia.png", "dance_beat.tres": "orsola.png", "bet_falls.tres": "gasparo.png", "noble_ledger.tres": "leandro.png", "spice_armband.tres": "silvio.png", "boar_drive.tres": "matteo.png", "sister_sword.tres": "ines.png",
}
## 그림이 없는 의뢰. 054가 비웠고 056 2부가 도전장의 그림을 걸어 다시 비었다 — 새 의뢰인이 그림 없이 들어오면 여기에 적는다.
const NO_PORTRAIT: Array[String] = []
## T167 ③: 054의 셋과 056의 세라피나(챙 · 가발 · 방망이 · 장부가 틀 안 — 결정 872), 057의 코르넬리아(손질한 그림)와 실비오, 058c의 마테오.
const NEW_THREE: Array[String] = ["cecilia.png", "leandro.png", "nella.png", "serafina.png", "cornelia.png", "silvio.png", "matteo.png"]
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
	var all: Array[Commission] = CommissionLibrary.load_all("res://data/commissions")
	all.append_array(CommissionLibrary.load_all("res://data/commissions/variants"))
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
func t167_client_portraits() -> String:
	var errs: Array[String] = []
	var all: Array[Commission] = CommissionLibrary.load_all("res://data/commissions")
	all.append_array(CommissionLibrary.load_all("res://data/commissions/variants"))
	var by_name := {}
	var by_file := {}
	for commission in all:
		var file := commission.client_portrait.resource_path.get_file() if commission.client_portrait != null else ""
		if by_name.has(commission.client_name) and String(by_name[commission.client_name]) != file:
			errs.append("[①] %s의 그림이 둘: '%s' · '%s' (%s)" % [commission.client_name, by_name[commission.client_name], file, commission.resource_path.get_file()])
		by_name[commission.client_name] = file
		if file == "":
			continue
		if by_file.has(file) and String(by_file[file]) != commission.client_name:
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
