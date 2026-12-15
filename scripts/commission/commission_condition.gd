class_name CommissionCondition
extends Resource
## 의뢰 조건의 기반 클래스.
## 하위 클래스는 내부 상태를 갖지 않는다. 판단 근거는 전부 record에서 읽는다.
## (Resource는 로드 캐시로 공유되므로, 상태를 가지면 다시 하기 때 이전 판이 샌다.)


## 의뢰 선택 화면과 HUD에 쓰는 조건 설명.
func describe() -> String:
	return ""


## 덧조건 둘을 한 줄로 묶을 때만 쓰는 짧은 글(R09f 5171 K1).
func short_describe() -> String:
	return describe()


## 결투를 끝내야 하면 종료 사유 문구를, 계속이면 빈 문자열을 돌려준다.
func check_end(_record: DuelRecord) -> String:
	return ""


## 충족도 0~100. 종료된 record에 대해서만 의미가 있다.
func evaluate(_record: DuelRecord) -> int:
	return 0


## 결과 화면의 항목별 내역.
func explain(_record: DuelRecord) -> Array[String]:
	return []


## 결투 중 HUD 게이지. 비어 있으면 게이지 없음.
## 있으면 {label: String, value: int 0~100, pending: int, text: String(선택. 있으면 막대 곁의 글이 이 글이다)}.
func live_meter(_record: DuelRecord) -> Dictionary:
	return {}


## 상대가 무너져 있는 동안 상태 글자 곁에 띄울 귀띔(계획 043 결정 660). 비면 없다.
func stagger_hint(_record: DuelRecord) -> String:
	return ""


## 상대의 회수 동안 상태 글자 곁에 띄울 귀띔(계획 R04 결정 1457). hand_windup은 지금 칼 쪽 상단을 누를 때의 내 예비(초). 비면 없다.
func opening_hint(_record: DuelRecord, _hand_windup: float) -> String:
	return ""


## 방금 판정된 내 공격(기록의 마지막 ATTACK)에 받아넘김 자리에 띄울 글(계획 R04 결정 1461). 비면 없다.
func attack_note(_record: DuelRecord) -> String:
	return ""


## 판이 끝난 모습의 이름(계획 R04 결정 1458). 비면 보통의 끝이다.
func end_moment(_record: DuelRecord) -> StringName:
	return &""


## 진 판이 그날의 결투를 줄이지 않는 조건인가(계획 R03 결정 1204 · 1205). 치료비는 따로다.
func spares_injury_duel() -> bool:
	return false


## 덧조건만 쓴다 — 본 조건은 기본값. 이 판의 감점 합(R08a 결정 5001).
func penalty(_record: DuelRecord) -> int:
	return 0


## 덧조건만 쓴다. 방금 난 이벤트가 이 덧조건을 어겼으면 띄울 글, 아니면 빈 글.
func breach_note(_ev: Dictionary) -> String:
	return ""


## 덧조건만 쓴다. 지금 조준 방향 · 간격에서 누르거나 걸으면 어기는가 — 누르기 전의 경고. 비면 없다.
func warning_now(_direction: int, _distance: int) -> String:
	return ""


## 덧조건만 쓴다. 기록으로만 아는 경고(지금 열린 무너짐 등 — R12b 결정 5383). 비면 없다.
func finish_warning(_record: DuelRecord) -> String:
	return ""


## 덧조건만 쓴다. 물러섬을 막는 덧조건이면 참(상대 곁 귀띔이 막는 답만 권하게 — 결정 5010).
func forbids_retreat() -> bool:
	return false


## 덧조건만 쓴다. 버릇을 부르지 말라는 덧조건이면 참(연습 화면의 막는 법이 피하는 법을 싣게 — R09d 결정 5137).
func avoids_habit() -> bool:
	return false


## 덧조건만 쓴다. 결투 화면 시간 줄의 '경과' 자리에 대신 설 글(R08c 결정 5026). 비면 '경과'가 그대로다.
func clock_mark(_time: float) -> String:
	return ""
