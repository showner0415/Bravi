extends RefCounted
## T573: 난이도의 길(계획 R11r2, 결정 5339~5342) — 시간 창 판의 종 / 그날 단의 봇 평균 판 길이(q)가 띠마다 빡빡해지는가. 로드한 자원은 읽기만 한다.

const COMMISSION_DIR := "res://data/commissions"
const SCHEDULE_PATH := "res://data/day_schedule.tres"

## 판 줄기 → [그날 단의 봇 평균 판 길이 L(초), 화면 단(= tier_for_day(첫날) + 1), 잰 걸음]. 단이나 손이 바뀌면 걸음으로 다시 잰다(결정 5341).
const PATH_LEN := {
	"dojo_1": [43.1, 6, "r11r2lendojo1"],
	"fathers_sword_1": [48.0, 7, "r11r2lenfather1"],
	"guild_hat": [71.2, 7, "r11r2lenguild"],
	"carnival_2": [47.2, 2, "r11r2lencarn2"],
	"dojo_3": [45.5, 6, "r11r2lendojo3"],
	"veteran_2": [79.4, 5, "r11r2lenvet2"],
	"raffaele_pond": [46.1, 8, "r11r2lenpond"],
	"veteran_3": [47.4, 6, "r11r2lenvet3"],
}
## 띠 1~4의 첫날(1~60 / 61~150 / 151~250 / 251~).
const BAND_STARTS: Array[int] = [1, 61, 151, 251]
const BEFORE_CEIL: Array[float] = [1.10, 0.95, 0.85, 0.75]
const BEFORE_FLOOR := 0.70
const AFTER_FLOOR: Array[float] = [1.25, 1.35, 1.45, 1.55]
const SPAR_G_MIN: Array[int] = [9, 12, 15, 18]
const EPS := 0.000001


func list(_tree: SceneTree) -> Array:
	return [
		{"id": "T573", "name": "난이도의 길: 시간 창 판의 q = 종 / L이 띠마다 천장 · 바닥 안 · L 표의 단 · 한 띠 · 반증 다섯", "fn": t573_difficulty_path},
	]


func _expect(errs: Array[String], cond: bool, msg: String) -> void:
	if not cond:
		errs.append(msg)


func _result(errs: Array[String]) -> String:
	return "OK" if errs.is_empty() else " / ".join(errs)


func _band(day: int) -> int:
	var band := 1
	for i in BAND_STARTS.size():
		if day >= BAND_STARTS[i]:
			band = i + 1
	return band


## 판 하나의 값을 판정한다 — 오류 줄들(빈 목록이 통과). days는 그 판이 서는 날들, g는 대련의 무너뜨릴 몫(대련이 아니면 0).
func _judge(stem: String, kind: int, bell: int, g: int, days: Array, screen_tier: int, table: Dictionary) -> Array[String]:
	var out: Array[String] = []
	if days.is_empty():
		out.append("%s: 첫날을 못 찾음" % stem)
		return out
	var bands := {}
	var first := int(days[0])
	for d in days:
		first = mini(first, int(d))
		bands[_band(int(d))] = true
	if bands.size() != 1:
		out.append("%s: 두 띠에 걸쳐 섬 %s" % [stem, str(bands.keys())])
		return out
	if not table.has(stem):
		out.append("%s: L 표에 줄이 없음" % stem)
		return out
	var row: Array = table[stem]
	var length: float = float(row[0])
	if int(row[1]) != screen_tier:
		out.append("%s: 표의 단 %d != 상대 데이터의 화면 단 %d — 다시 재라" % [stem, int(row[1]), screen_tier])
	if length < 30.0 or length > 130.0:
		out.append("%s: L %.1f초가 30~130 밖" % [stem, length])
	if bell < 30 or bell > 120:
		out.append("%s: 종 %d초가 30~120 밖" % [stem, bell])
	var band: int = _band(first)
	var q: float = float(bell) / length
	if kind == TimedCondition.Kind.BEFORE:
		if q > BEFORE_CEIL[band - 1] + EPS:
			out.append("%s: q %.2f가 띠 %d 천장 %.2f를 넘음" % [stem, q, band, BEFORE_CEIL[band - 1]])
		if q < BEFORE_FLOOR - EPS:
			out.append("%s: q %.2f가 바닥 %.2f 밑" % [stem, q, BEFORE_FLOOR])
	else:
		if q < AFTER_FLOOR[band - 1] - EPS:
			out.append("%s: q %.2f가 띠 %d 바닥 %.2f 밑" % [stem, q, band, AFTER_FLOOR[band - 1]])
		var top := 120.0 if band == 1 else 135.0
		if float(bell) + length > top + EPS:
			out.append("%s: 종 + L %.1f가 한도 %.0f를 넘음" % [stem, float(bell) + length, top])
	if g > 0 and g < SPAR_G_MIN[band - 1]:
		out.append("%s: 대련의 몫 G %d가 띠 %d 최소 %d 밑" % [stem, g, band, SPAR_G_MIN[band - 1]])
	return out


func _limit_of(kind: int, band: int) -> float:
	return BEFORE_CEIL[band - 1] if kind == TimedCondition.Kind.BEFORE else AFTER_FLOOR[band - 1]


## 그 판이 서는 날들: 날 파일의 목록(번호는 비지 않은 칸의 차례) + 장 밖 이야기의 from_day.
func _days_of(c: Commission, schedule: DaySchedule) -> Array:
	var out: Array = []
	var n := 0
	for day in schedule.days:
		if day == null:
			continue
		n += 1
		for item in day.commissions:
			if item != null and item.resource_path == c.resource_path:
				out.append(n)
				break
	for tale in schedule.tales:
		if tale != null and tale.commission != null and tale.chapter == &"" and tale.commission.resource_path == c.resource_path:
			out.append(tale.from_day)
	return out


func t573_difficulty_path() -> String:
	var errs: Array[String] = []
	var schedule := load(SCHEDULE_PATH) as DaySchedule
	var seen := {}
	for c: Commission in CommissionLibrary.load_tree(COMMISSION_DIR):
		var bell: TimedCondition = null
		for mod in c.modifiers:
			if mod is TimedCondition:
				bell = mod as TimedCondition
		if bell == null:
			continue
		var stem := c.resource_path.get_file().get_basename()
		seen[stem] = true
		var g := 0
		for cond in c.conditions:
			if cond is SparCondition:
				var posture: int = c.opponent_posture_max if c.opponent_posture_max > 0 else c.opponent.posture_max
				g = (cond as SparCondition).topples_needed * posture
		var days := _days_of(c, schedule)
		var screen_tier := 0
		if not days.is_empty():
			var first := int(days[0])
			for d in days:
				first = mini(first, int(d))
			screen_tier = c.opponent.tier_for_day(first) + 1
		var problems := _judge(stem, int(bell.kind), bell.bell_sec, g, days, screen_tier, PATH_LEN)
		for line in problems:
			errs.append("① " + line)
		if not days.is_empty():
			var first_day := int(days[0])
			for d in days:
				first_day = mini(first_day, int(d))
			var band := _band(first_day)
			var length: float = float((PATH_LEN[stem] as Array)[0]) if PATH_LEN.has(stem) else 1.0
			print("INFO T573 %s 첫날 %d · 띠 %d · q %.2f · 한도 %.2f" % [stem, first_day, band, float(bell.bell_sec) / length, _limit_of(int(bell.kind), band)])
	for stem: String in PATH_LEN.keys():
		_expect(errs, seen.has(stem), "② %s: 표에 묵은 줄 — 시간 창 판이 아니다" % stem)

	# ④ 반증 — 지어낸 값을 같은 판정 함수에 넣어 실패를 잡는지 본다.
	var before := TimedCondition.Kind.BEFORE
	var after := TimedCondition.Kind.AFTER
	var q1_bell := int(roundf(1.10 * 40.0))
	_expect(errs, not _judge("fx", before, q1_bell, 0, [61], 3, {"fx": [40.0, 3, ""]}).is_empty(), "④ ⓐ 띠 2 종 전에 q = Q1이 통과함")
	var p1_bell := int(roundf(1.25 * 40.0))
	_expect(errs, not _judge("fx", after, p1_bell, 0, [151], 3, {"fx": [40.0, 3, ""]}).is_empty(), "④ ⓑ 띠 3 종 뒤에 q = P1이 통과함")
	_expect(errs, not _judge("fx", before, 30, 9, [61], 3, {"fx": [40.0, 3, ""]}).is_empty(), "④ ⓒ 띠 2 대련 G = 9가 통과함")
	_expect(errs, not _judge("fx", before, 30, 0, [10], 3, {}).is_empty(), "④ ⓓ 표에 없는 판이 통과함")
	_expect(errs, not _judge("fx", before, 30, 0, [10], 4, {"fx": [40.0, 3, ""]}).is_empty(), "④ ⓓ 단이 다른 표 줄이 통과함")
	_expect(errs, not _judge("fx", before, 30, 0, [10, 70], 3, {"fx": [40.0, 3, ""]}).is_empty(), "④ ⓔ 두 띠에 함께 서는 판이 통과함")
	# 통제: 같은 판정이 올바른 값은 통과시킨다
	_expect(errs, _judge("fx", before, 30, 0, [10], 3, {"fx": [40.0, 3, ""]}).is_empty(), "④ 통제: 띠 1의 좋은 값이 실패함")
	return _result(errs)
