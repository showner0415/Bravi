extends RefCounted
## 처음 화면 도움말의 내용(계획 063). 화면(help_screen.gd)과 갈라 두어 꼴을 바꿔도 글은 그대로다(결정 1521).
## 손으로 쓴 줄(HAND)에는 게임의 값(초·칸·점·확률)을 적지 않는다 — 값이 바뀌어도 거짓말하지 않게(결정 1523).
## 값이 있는 줄은 DuelHud.help_text가 짓는 것을 길 표(_routes)로 쪽에 나눠 싣는다(결정 1525).

const Controls := preload("res://scripts/controls.gd")

const DATA_MARK := "@data"
const PARTNER_PATH := "res://data/opponents/opponent_02.tres"

const PAGES: Array = [
	[&"controls", "조작"],
	[&"posture", "자세와 빈틈"],
	[&"range", "간격과 부위"],
	[&"read", "상대 읽기"],
	[&"work", "의뢰"],
	[&"shop", "하루와 가게"],
]

## 쪽 열쇠 -> [[절 머리, [줄, ...]], ...]. "@data" 줄 자리에 그 절로 길 찾은 데이터 줄이 들어간다.
const HAND: Dictionary = {
	&"controls": [
		["손", [
			"{attack} 공격 — 지금 조준으로 친다",
			"마우스 위치가 칼의 방향(왼쪽 베기 · 찌르기 · 오른쪽 베기)과 높이(위 · 가운데 · 아래)를 고른다",
			"{guard} 막기 — 누르고 있는 동안 막고, 누른 채 옮기면 막는 칸이 따라간다",
			"패리 — 막기를 떼고 있다가 고리가 띠에 들어올 때 새로 누른다",
			"{forward}/{back} 간격 한 걸음 — 멀리 · 교전 · 밀착",
			"Esc 멈춤(창을 떠나도 멈춘다) · F11 전체 화면 · R 다시 하기(연습 결투에서만)",
			"키와 버튼은 설정의 조작 탭에서 바꾼다",
		]],
		["어디를 노리나", [
			"윗줄 — 찌르기는 머리, 칼 쪽 베기는 칼 든 손, 반대쪽 베기는 머리",
			"가운뎃줄 — 칼 쪽 베기는 칼 든 팔, 나머지는 몸통 · 아랫줄은 다리",
			"의뢰로 모자를 쓴 상대는 윗줄의 두 베기가 모자다 · 노린 곳은 결투 화면의 조준 칸에 뜬다",
		]],
	],
	&"posture": [
		["자세", [
			"양쪽은 자세 칸을 가진다 — 자세가 남은 쪽을 치면 스침이고 자세만 깎인다",
			"상대의 자세가 다하면 무너진다(보라) — 그때 넣은 칼이 유효타다. 놓치면 자세를 조금 되찾고 일어난다",
			"내 자세가 다한 채 맞으면 진다",
			"시간이 다하면 판이 끝난다",
		]],
		["빈틈", [
			"상대가 친 뒤 칼을 거두는 동안(빈틈 — 파랗게 보인다)과 무너졌을 때만 닿고, 한 빈틈에 한 번이다",
			"막거나 패리하면 빈틈이 열린다 — 패리가 더 잘 연다",
			DATA_MARK,
		]],
	],
	&"range": [
		["간격", [
			"멀리에서는 런지 말고 아무것도 닿지 않는다 · 교전이 기본 거리다",
			"밀착에서는 양쪽의 예비 동작이 짧아진다",
			"물러서 멀리에 서면 상대가 들어서며 찌르는 수가 있다 — 창에 찔러 맞받거나 막아 틈을 낸다",
			DATA_MARK,
		]],
		["부위", [
			DATA_MARK,
		]],
		["선공", [
			DATA_MARK,
		]],
	],
	&"read": [
		["예비 동작", [
			"상대는 치기 전에 늘 같은 예비 동작을 크게 보인다 — 빨리 누르기보다 보고 맞춘다",
			"예비 동작이 시작될 때 칠 자리마다 번호 고리가 뜬다 — 그때 다 보인다",
			DATA_MARK,
			"타격이 오는 칸에 테두리가 서고, 맞게 막고 있으면 초록이다",
			"위의 글자가 공격의 이름과 칸을, 그 곁의 귀띔이 할 일을 알린다",
		]],
		["처음 보는 것", [
			"처음 보는 고리나 표지는 그 상대의 검술이다 — 연습에서 그 상대를 고르면 막는 법이 보인다",
			"의뢰인의 사연이 상대의 버릇을 귀띔한다",
			"날이 가면 상대의 검술이 오른다 — 카운터의 \"상대:\" 줄이 단을 알린다",
		]],
	],
	&"work": [
		["조건", [
			"이기는 것보다 부탁대로 치르는 것이 값이다 — 조건을 채운 만큼 보수와 팁을 받는다",
			"첫 피 — 머리 말고 아무 곳에 유효타 하나",
			"부위 — 그 부위에 유효타. 다른 곳의 유효타는 깎인다(스침까지 보는 일은 조건 글이 말한다)",
			"져 주기 — 막는 척하며 맞아 진다. 막기를 놓고 맞거나, 치지도 막지도 않고 버티면 들킨다",
			"대련 — 스치기만으로 몇 번 무너뜨린다. 무너진 상대를 치면 그르친다",
			"받아 주기 — 정한 만큼 받아낸 뒤에 이긴다. 먼저 댄 칼은 깎인다",
		]],
		["접수", [
			"값을 올려 부르면 보수가 오르지만 흠 없이 해내야 다 받는다 — 거절당하면 팁이 준다. 대가는 누르기 전에 보인다",
			"돌려보내도 평판은 움직이지 않는다",
			"둘이 함께 온 손님은 다른 쪽 말도 듣고 한쪽 편을 든다",
		]],
	],
	&"shop": [
		["하루", [
			"하루에 치를 결투는 정해져 있다 — 다 치르면 남은 손님은 돌아간다",
			"평판의 별이 다음 날의 손님 수와 기본 보수를 바꾼다 — 카운터의 소문 줄이 오를 일인지 깎일 일인지 알린다",
			"유효타를 맞고 진 판은 치료비와 그날 남은 결투 하나를 가져간다 — 걸리는 판이면 \"맡는다\" 아래 줄이 미리 알린다",
			"이야기가 있는 손님은 돌려보내도 다른 날 다시 올 때가 있다 — 카운터가 알린다",
			"여드레째부터는 낯익은 얼굴이 다른 부탁을 들고 온다",
		]],
		["가게", [
			"폐점에서 장부(임대료 · 치료비)를 본 뒤 가게에서 물건을 산다 — 효과는 다음 날부터",
			"응접실 꽃 같은 하루치 물건은 산 다음 날 하루만 일한다 — 날마다 새로 산다",
			"폐점에 들어설 때와 물건을 살 때 다음 날 아침이 남는다 — 하루 중에 그만두면 그날 아침부터 다시 한다",
			"나중에 들이는 견습은 그날 돌아간 손님의 판을 대신 맡는다 — 이야기 손님은 맡지 않는다",
		]],
	],
}


## 쪽의 목록. 원소: {"key", "title", "sections": [{"head", "items": Array[String]}]}. items에는 "· "를 붙이지 않는다(화면이 붙인다).
static func pages(opponents: Array, weapon: WeaponData) -> Array:
	var routed := _routed(opponents, weapon)
	var names := {
		"attack": Controls.help_name(&"attack"), "guard": Controls.help_name(&"guard"),
		"forward": Controls.help_name(&"step_forward"), "back": Controls.help_name(&"step_back"),
	}
	var out: Array = []
	for page: Array in PAGES:
		var key: StringName = page[0]
		var sections: Array = []
		for hand: Array in HAND[key]:
			var head: String = hand[0]
			var items: Array[String] = []
			for line: String in hand[1]:
				if line == DATA_MARK:
					for entry: Array in routed:
						if entry[1] == key and entry[2] == head:
							items.append(entry[0])
				else:
					items.append(line.format(names))
			if key == &"controls" and head == "손":
				var note := DuelHud.empty_note(DuelHud.HELP_EMPTY).trim_prefix(" · ")
				if note != "":
					items.append(note)
			sections.append({"head": head, "items": items})
		out.append({"key": key, "title": page[1], "sections": sections})
	return out


## [[항목, 쪽 열쇠 또는 &""], ...]. 길이 없는 항목이 있으면 테스트가 실패한다(결정 1525).
static func routed_items(opponents: Array, weapon: WeaponData) -> Array:
	var out: Array = []
	for entry: Array in _routed(opponents, weapon):
		out.append([entry[0], entry[1]])
	return out


## 바르톨로 · 브루노 · 레이피어로 지은 쪽(처음 화면이 쓴다).
static func default_pages() -> Array:
	var opponents: Array = []
	opponents.append(load(DuelScene.DEFAULT_OPPONENT_PATH))
	opponents.append(load(PARTNER_PATH))
	var weapon: WeaponData = load(DuelScene.WEAPON_PATH)
	return pages(opponents, weapon)


## 길 표: [맞춤("start" · "contains" · "regex"), 열쇠, 쪽, 절]. 첫 맞는 길로 간다.
static func _routes() -> Array:
	var routes: Array = []
	routes.append(["start", _key(DuelHud.HELP_SECOND), &"posture", "빈틈"])
	routes.append(["start", _key(DuelHud.HELP_OPENING), &"posture", "빈틈"])
	routes.append(["start", "밀착에서 맞으면", &"range", "간격"])
	routes.append(["start", _key(DuelHud.HELP_BIND), &"range", "간격"])
	routes.append(["start", _key(DuelHud.HELP_LUNGE), &"range", "선공"])
	routes.append(["start", DuelHud.HELP_LUNGE.get_slice(" · ", 1), &"range", "선공"])
	for text: String in [DuelHud.HELP_PART, DuelHud.HELP_POSE, DuelHud.HELP_LEGS]:
		routes.append(["start", _key(text), &"range", "부위"])
	routes.append(["start", _key(DuelHud.HEAD_HELP_BIG), &"range", "부위"])
	routes.append(["start", _key(DuelHud.HEAD_HELP_PARRY), &"range", "부위"])
	routes.append(["regex", "^\\d+칸:", &"range", "부위"])
	routes.append(["contains", "막기를 뗐다 다시 올려야", &"read", "예비 동작"])
	for text: String in [DuelHud.HELP_CHAIN, DuelHud.HELP_SWEEP, DuelHud.HELP_FEINT, DuelHud.HELP_HEIGHT,
			DuelHud.HELP_DIVE, DuelHud.HELP_WITHDRAW, DuelHud.HELP_COVER, DuelHud.HELP_MEET, DuelHud.HELP_SHOVE]:
		routes.append(["start", _key(text), &"read", "예비 동작"])
	return routes


## 상수 앞의 "\n"과 " · " · " ·"를 벗기고 첫 %의 앞까지(형식 문자열의 열쇠). " · "를 먼저 보고 안 맞을 때만 " ·".
static func _key(raw: String) -> String:
	var k := raw.trim_prefix("\n")
	if k.begins_with(" · "):
		k = k.substr(3)
	elif k.begins_with(" ·"):
		k = k.substr(2)
	return k.get_slice("%", 0)


## " · " 로 쪼갠다. HELP_BIND의 붙은 " ·밀착은"도 갈리고, 낱말 사이의 "팔·손"은 앞에 빈칸이 없어 갈리지 않는다.
static func _split_items(line: String) -> Array[String]:
	var out: Array[String] = []
	var regex := RegEx.new()
	regex.compile(" ·\\s?")
	var from := 0
	for m in regex.search_all(line):
		out.append(line.substr(from, m.get_start() - from))
		from = m.get_end()
	out.append(line.substr(from))
	var kept: Array[String] = []
	for item in out:
		if item != "":
			kept.append(item)
	return kept


## 항목의 [쪽, 절]. 길이 없으면 빈 배열.
static func _route_of(item: String) -> Array:
	for route: Array in _routes():
		var mode: String = route[0]
		var key: String = route[1]
		var hit := false
		if mode == "start":
			hit = key != "" and item.begins_with(key)
		elif mode == "contains":
			hit = item.contains(key)
		else:
			var regex := RegEx.new()
			regex.compile(key)
			hit = regex.search(item) != null
		if hit:
			return [route[2], route[3]]
	return []


## [[항목, 쪽 또는 &"", 절], ...]. 첫 상대는 전부, 다음 상대는 "상대 읽기"로 가는 것 가운데 새 것만 싣는다.
static func _routed(opponents: Array, weapon: WeaponData) -> Array:
	var out: Array = []
	var seen := {}
	for i in opponents.size():
		var opponent: OpponentData = opponents[i]
		var lines := DuelHud.help_text(opponent, false, false, weapon).split("\n")
		# 첫 줄(조작)은 손 줄이 대신한다.
		for line_index in range(1, lines.size()):
			for item in _split_items(lines[line_index]):
				if seen.has(item):
					continue
				seen[item] = true
				var route := _route_of(item)
				if i > 0 and not route.is_empty() and route[0] != &"read":
					continue
				if route.is_empty():
					out.append([item, &"", ""])
				else:
					out.append([item, route[0], route[1]])
	return out
