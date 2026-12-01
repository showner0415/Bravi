extends RefCounted
## 옛 14일의 일정(계획 075b 결정 2050): 날 열넷 · 이야기 서른 · 장 다섯의 옛 문 칸. 실제 일정이 길어져도 장 시나리오 · 걷기 골든이 옛 달력 위에서 그대로 돈다.
## 불러온 자원은 고치지 않는다 — 장은 duplicate() 사본에만 문 칸을 덮어쓴다(사본의 resource_path는 비어 있다).

const DAY_PATHS: Array[String] = [
	"res://data/days/day_01.tres", "res://data/days/day_02.tres", "res://data/days/day_03.tres", "res://data/days/day_04.tres",
	"res://data/days/day_05.tres", "res://data/days/day_06.tres", "res://data/days/day_07.tres", "res://data/days/day_08.tres",
	"res://data/days/day_09.tres", "res://data/days/day_10.tres", "res://data/days/day_11.tres", "res://data/days/day_12.tres",
	"res://data/days/day_13.tres", "res://data/days/day_14.tres",
]
const LOOP_FROM := 8
## data/day_schedule.tres의 tales 차례 그대로.
const TALE_PATHS: Array[String] = [
	"res://data/tales/first_blood_poor.tres", "res://data/tales/close_baker.tres", "res://data/tales/spar.tres",
	"res://data/tales/court_beehive.tres", "res://data/tales/rival_milliner.tres", "res://data/tales/pair_hatter.tres",
	"res://data/tales/dun_master.tres", "res://data/tales/washer_ledger.tres", "res://data/tales/after_hatter.tres",
	"res://data/tales/after_baker.tres", "res://data/tales/noble_baker.tres", "res://data/tales/spice_armband.tres",
	"res://data/tales/return_hatter.tres", "res://data/tales/return_baker.tres", "res://data/tales/proxy_challenge.tres",
	"res://data/tales/swarm_customs.tres", "res://data/tales/washer_hand.tres", "res://data/tales/customs_boots.tres",
	"res://data/tales/boar_drive.tres", "res://data/tales/dance_beat.tres", "res://data/tales/bet_falls.tres",
	"res://data/tales/noble_ledger.tres", "res://data/tales/sheath_adele.tres", "res://data/tales/hearing_anselmo.tres",
	"res://data/tales/market_silvio.tres", "res://data/tales/ledger_serafina.tres", "res://data/tales/amends_leandro.tres",
	"res://data/tales/scar_nino.tres", "res://data/tales/guild_matteo.tres", "res://data/tales/edict_anselmo.tres",
]
const CHAPTER_PATHS: Array[String] = [
	"res://data/story/chapter_01.tres", "res://data/story/chapter_02.tres", "res://data/story/chapter_03.tres",
	"res://data/story/chapter_04.tres", "res://data/story/chapter_05.tres",
]
## 장 id → 옛 문 칸. 이 밖의 칸 latest_day · min_knots는 0, requires_knots는 빈 것이다.
const OLD_GATES := {
	"sheath": {"min_reputation": 24, "min_done": 9, "min_day": 5, "gap_days": 0},
	"hearing": {"min_reputation": 14, "min_done": 5, "min_day": 9, "gap_days": 2},
	"ledger": {"min_reputation": 16, "min_done": 2, "min_day": 6, "gap_days": 2},
	"scar": {"min_reputation": 16, "min_done": 4, "min_day": 13, "gap_days": 3},
	"edict": {"min_reputation": 20, "min_done": 2, "min_day": 13, "gap_days": 3},
}


## 부를 때마다 새 일정. 부르는 쪽이 쥐고 있어야 한다(자원 캐시가 약한 참조).
static func schedule() -> DaySchedule:
	var out := DaySchedule.new()
	for path in DAY_PATHS:
		out.days.append(load(path) as DayData)
	out.loop_from = LOOP_FROM
	for path in TALE_PATHS:
		out.tales.append(load(path) as TaleData)
	for path in CHAPTER_PATHS:
		var chapter := (load(path) as StoryChapter).duplicate() as StoryChapter
		var gate: Dictionary = OLD_GATES.get(String(chapter.id), {})
		chapter.min_reputation = int(gate.get("min_reputation", 0))
		chapter.min_done = int(gate.get("min_done", 0))
		chapter.min_day = int(gate.get("min_day", 0))
		chapter.gap_days = int(gate.get("gap_days", 0))
		chapter.latest_day = 0
		chapter.min_knots = 0
		chapter.requires_knots = []
		# 결정 2099: 옛 일정의 이야기에 없는 곁(⑤ 염색장)이 장 사본에 새지 않게 거른다
		var kept_sides: Array[StringName] = []
		for side_id in chapter.side_tales:
			if TALE_PATHS.has("res://data/tales/%s.tres" % String(side_id)):
				kept_sides.append(side_id)
		chapter.side_tales = kept_sides
		out.chapters.append(chapter)
	return out
