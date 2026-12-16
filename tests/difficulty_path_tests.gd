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
	"physician_1": [107.6, 6, "r11r3lenphys1"],  # 스토리 가지의 12 tier_6(55일차)로 화면 단이 6
	"physician_3": [45.5, 6, "r11r3lenphys3"],
	"letter_2": [60.2, 7, "r116alenletter2"],
	"marketday_4": [64.7, 7, "r116alenmarket4"],
	"inn_2": [79.6, 6, "r116aleninn2"],
	"hive_verdict": [45.5, 8, "r116alenhive"],  # 116a2 자세 칸 5 · 3으로 다시 잼(3032)
	"vineyard_3": [53.2, 2, "r116lenvine3"],
	"ferry_4": [52.9, 3, "r116lenferry4"],
}
## 계획 116a 결정 3022 (라) — 종류 · 자세 칸 · 날을 바꿔야 풀리는 판. 116a2가 비움(3034 — 틀은 남김).
const STORY_PATH_PENDING := {}
## T574(계획 R11r3, 결정 5345) — 1막 뒤쪽(61~98일차)에 시간 창을 새로 얹은 판. 줄기 → 본 조건 · 지킬 칸 · 자세 칸 · 종.
const R11R3_FILES := {
	"physician_1": {"cond": "SPAR", "keep": {"topples_needed": 3, "wound_score": 0}, "posture": [4, 3], "bell": 95},
	"physician_3": {"cond": "FIRST_BLOOD", "keep": {}, "posture": [7, 3], "bell": 40},
}
const R11R3_FIRST := {
	"physician_1": "의사 타데오요. 작년 봄 역병 때 이 성에 남은 의사는 나 하나였소. 별장에서 돌아온 조합 원로가, 회관에서 맹세하지 않은 의사는 약을 못 짓는다는 조항을 꺼냈소. 원로는 제 돈으로 법학부 학생 페루초를 대리로 샀소. 요즘은 교본에 없는 한 박을 섞는다는 말도 있소. 그 학생은 칼 든 손을 두 번 스치면 교본 첫 장으로 돌아간다 하오.",
	"physician_3": "타데오요. 조합 원로가 마지막으로 검술 사범 아고스티노를 세웠소. 서른 해 동안 사범의 무릎을 봐 준 의사가 원로라, 사범은 법도대로 그 편에 선다 하오. 역병 때 사범의 제자들을 본 건 나였는데도. 그 사범은 막기만 하면 꾸짖듯 찌른다 하오.",
}
## 스토리 가지가 첫 문단에 27자를 더했다(116a 3022 (가)) — 상한은 T117의 280
const R11R3_TOTAL_MAX := {"physician_1": 280, "physician_3": 280}
const SelectScript := preload("res://scripts/commission/commission_select.gd")
const ClientLines := preload("res://tests/client_line_tests.gd")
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
		{"id": "T574", "name": "1막 뒤쪽 시간 창 두 판(physician_1 · physician_3): 본 조건 · 덧조건 · 자세 칸 · 사연의 종 문장 · 한마디 · 한 띠 · 반증", "fn": t574_r11r3_files},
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
		if STORY_PATH_PENDING.has(stem):
			if problems.is_empty():
				errs.append("① %s: STORY_PATH_PENDING에서 빼라(이제 지난다)" % stem)
			else:
				print("INFO T573 pending %s: %s" % [stem, " / ".join(PackedStringArray(problems))])
		else:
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
	for stem: String in STORY_PATH_PENDING.keys():
		_expect(errs, PATH_LEN.has(stem), "① %s: STORY_PATH_PENDING의 판에 L 표 줄이 없다" % stem)
		_expect(errs, seen.has(stem), "① %s: STORY_PATH_PENDING의 판이 없다" % stem)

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


## 사연 한 편의 오류 줄들 — 문단 둘 · 길이 · 숫자 없음 · 첫 문단 그대로 · 둘째 문단에 "종" · "전에".
func _r11r3_text_errs(stem: String, text: String) -> Array[String]:
	var out: Array[String] = []
	if text.length() > int(R11R3_TOTAL_MAX[stem]) or text.count("\n") != 1:
		out.append("사연이 %d자 · 문단 %d (상한 %d, 문단 둘)" % [text.length(), text.count("\n") + 1, int(R11R3_TOTAL_MAX[stem])])
	for ch in text:
		if ch >= "0" and ch <= "9":
			out.append("사연에 숫자가 있다")
			break
	var paras := text.split("\n")
	if paras.size() == 2:
		if paras[0] != R11R3_FIRST[stem]:
			out.append("첫 문단이 옛 글과 다르다")
		if paras[1].length() > DialoguePages.SOFT_MAX:
			out.append("둘째 문단 %d자 (상한 %d)" % [paras[1].length(), DialoguePages.SOFT_MAX])
		if not (paras[1].contains("종") and paras[1].contains("전에")):
			out.append("둘째 문단에 '종' · '전에'가 없다")
	return out


func t574_r11r3_files() -> String:
	var errs: Array[String] = []
	var schedule := load(SCHEDULE_PATH) as DaySchedule
	var by_name := {}
	for c0: Commission in CommissionLibrary.load_tree(COMMISSION_DIR):
		by_name[c0.resource_path.get_file().get_basename()] = c0
	for stem: String in R11R3_FILES.keys():
		if not by_name.has(stem):
			errs.append("[%s] 판이 없다" % stem)
			continue
		var c: Commission = by_name[stem]
		var row: Dictionary = R11R3_FILES[stem]
		# ① 본 조건 하나 · 덧조건 하나 = 빨리 종 · 감점 30 · 덤 없음 · 짝 없음
		_expect(errs, c.conditions.size() == 1, "[① %s] 본 조건 수 %d" % [stem, c.conditions.size()])
		if c.conditions.size() == 1:
			var main_cond: CommissionCondition = c.conditions[0]
			var want_main: bool = (main_cond is SparCondition) if row["cond"] == "SPAR" else (main_cond is FirstBloodCondition)
			_expect(errs, want_main, "[① %s] 본 조건이 %s가 아니다" % [stem, row["cond"]])
			var keep: Dictionary = row["keep"]
			for key: String in keep.keys():
				_expect(errs, int(main_cond.get(key)) == int(keep[key]), "[① %s] 본 조건의 %s가 %d가 아니다" % [stem, key, int(keep[key])])
		_expect(errs, c.modifiers.size() == 1, "[① %s] 덧조건 수 %d (기대 1)" % [stem, c.modifiers.size()])
		if c.modifiers.size() == 1:
			var tc := c.modifiers[0] as TimedCondition
			_expect(errs, tc != null and tc.kind == TimedCondition.Kind.BEFORE and tc.bell_sec == int(row["bell"]) and tc.miss_penalty == 30, "[① %s] 덧조건이 종 %d 전에 끝내기 -30이 아니다" % [stem, int(row["bell"])])
		_expect(errs, c.extra_order == null, "[① %s] 덤 주문이 있다" % stem)
		_expect(errs, c.partner == null, "[① %s] 짝이 있다" % stem)
		# ② 자세 칸
		var want_posture: Array = row["posture"]
		_expect(errs, c.opponent_posture_max == int(want_posture[0]) and c.opponent_recover_posture == int(want_posture[1]), "[② %s] 자세 칸 %d · %d가 표 %d · %d와 다르다" % [stem, c.opponent_posture_max, c.opponent_recover_posture, int(want_posture[0]), int(want_posture[1])])
		# ③ 사연
		for line in _r11r3_text_errs(stem, c.dialogue):
			errs.append("[③ %s] %s" % [stem, line])
		# ④ 한마디 넷
		for line in [c.success_line, c.fail_line, c.partial_line, c.decline_line]:
			_expect(errs, String(line).length() <= ClientLines.SETTLE_MAX, "[④ %s] 한마디 %d자 (상한 %d)" % [stem, String(line).length(), ClientLines.SETTLE_MAX])
		_expect(errs, c.partial_line.contains("종"), "[④ %s] 반쯤 줄에 '종'이 없다" % stem)
		# ⑤ 카드 조건 줄 수
		_expect(errs, SelectScript.condition_lines(c) <= SelectScript.COND_LINES, "[⑤ %s] 카드 조건 %d줄" % [stem, SelectScript.condition_lines(c)])
		# ⑥ 길 표에 줄이 있고 첫날의 띠가 2
		_expect(errs, PATH_LEN.has(stem), "[⑥ %s] PATH_LEN에 줄이 없다" % stem)
		var days := _days_of(c, schedule)
		_expect(errs, not days.is_empty(), "[⑥ %s] 첫날을 못 찾음" % stem)
		if not days.is_empty():
			var first_day := int(days[0])
			for d in days:
				first_day = mini(first_day, int(d))
			_expect(errs, _band(first_day) == 2, "[⑥ %s] 첫날 %d의 띠가 %d (기대 2)" % [stem, first_day, _band(first_day)])
			print("INFO T574 %s 첫날 %d · 띠 %d" % [stem, first_day, _band(first_day)])
		# ⑦ 반증 — 종 문장을 지운 사본의 둘째 문단을 ③이 잡는다
		var paras := c.dialogue.split("\n")
		if paras.size() == 2:
			var cut_para: String = paras[1].replace("종이 울리기 전에 끝내 주시오.", "")
			_expect(errs, not _r11r3_text_errs(stem, paras[0] + "\n" + cut_para).is_empty(), "[⑦ %s] 종 문장을 지운 사연이 통과함" % stem)
	return _result(errs)
