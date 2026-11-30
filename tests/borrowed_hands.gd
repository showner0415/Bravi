extends RefCounted
## 빌린 손의 도우미(계획 069 결정 1743 · 1748 · 1757). 게임 코드가 아니라 테스트 쪽 정적 함수다.
## 빌림에는 방향이 있다: 빌린 손 상대는 BORROWERS 상수가 이름 붙이고, 주인은 그 밖의 상대 가운데서 찾는다(데이터에 새 칸 0).
## 길 표(route_rows · ratios · HAND_FLOOR)는 C2가 더한다.

const OPPONENT_DIR := "res://data/opponents/"
## 빌린 손 상대. 둘째가 생기면 한 줄을 더한다 — 잊으면 T253 ⑤가 이름 겹침으로 실패해 말없이 지나가지 않는다.
const BORROWERS: Array[String] = ["res://data/opponents/opponent_10.tres"]


## 폴더의 상대 파일(opponent_NN.tres)의 경로, 이름 차례. 그림 데이터와 효과 사본은 이름이 달라 들지 않는다.
static func opponent_paths() -> Array[String]:
	var out: Array[String] = []
	var files := Array(DirAccess.get_files_at(OPPONENT_DIR))
	files.sort()
	for file: String in files:
		var clean := file.trim_suffix(".remap")
		if clean.begins_with("opponent_") and clean.ends_with(".tres"):
			out.append(OPPONENT_DIR + clean)
	return out


## 한 상대의 모든 단(1단과 tiers)의 공격 뿌리.
static func tier_attacks(opp: OpponentData) -> Array[AttackData]:
	var out: Array[AttackData] = []
	for atk in opp.attacks:
		out.append(atk)
	for tier in opp.tiers:
		for atk in tier.attacks:
			out.append(atk)
	return out


## 고유 공격의 이름(겹침 없이, 처음 만난 차례).
static func signature_names(opp: OpponentData) -> Array[String]:
	var out: Array[String] = []
	for atk in tier_attacks(opp):
		if atk.signature and not out.has(atk.attack_name):
			out.append(atk.attack_name)
	return out


## BORROWERS 밖의 상대 가운데 그 이름의 고유 공격을 어느 단에든 가진 상대의 경로.
static func owner_paths(attack_name: String) -> Array[String]:
	var out: Array[String] = []
	for path in opponent_paths():
		if BORROWERS.has(path):
			continue
		var opp := load(path) as OpponentData
		if opp == null:
			continue
		for atk in tier_attacks(opp):
			if atk.signature and atk.attack_name == attack_name:
				out.append(path)
				break
	return out


## 고유 공격 이름 -> 주인 상대의 경로. opp가 BORROWERS에 있을 때만 찾는다(시험 사본은 assume_borrower로 부른다).
## 이름 하나에 주인이 없거나 둘 이상이면 그 이름은 빠진다(T253이 실패로 본다).
static func owners(opp: OpponentData, assume_borrower := false) -> Dictionary:
	var out := {}
	if opp == null or not (assume_borrower or BORROWERS.has(opp.resource_path)):
		return out
	for attack_name in signature_names(opp):
		var found := owner_paths(attack_name)
		if found.size() == 1:
			out[attack_name] = found[0]
	return out
