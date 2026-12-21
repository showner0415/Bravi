extends RefCounted
## T572: 사연이 조건을 말하는가(계획 R11r, 결정 5329~5333) — 조건 · 덧조건의 낱말 표를 귀띔 문장 밖의 사연에서 찾는다. 로드한 자원은 읽기만 한다.
## SCAN_ONLY가 참인 동안 ①은 storyword 줄을 print만 하고 실패로 세지 않는다(C2가 거짓으로 바꾼다).

const HabitTests := preload("res://tests/habit_tests.gd")
const SeqTests := preload("res://tests/sequence_tests.gd")
const OverlayTests := preload("res://tests/overlay_tests.gd")
const SwapTests := preload("res://tests/swap_tests.gd")
const SwapMods := preload("res://tests/swap_mod_tests.gd")
const SwapMain := preload("res://tests/swap_main_tests.gd")
const PoolSwap := preload("res://tests/pool_mod_tests.gd")
const ExtraTests := preload("res://tests/extra_order_tests.gd")
const DisarmTests := preload("res://tests/disarm_tests.gd")
const CommissionTests := preload("res://tests/commission_tests.gd")

const SCAN_ONLY := false
## 스토리 갈래가 글을 고치면 한 줄씩 빼는 B 판의 줄기(결정 5331). A · data/trials의 줄기는 들 수 없다.
## town_gown_1: R12a — 사연의 머리 말이 '우두머리'뿐, 스토리 갈래가 글을 고치면 뺀다.
const STORY_PENDING: Array[String] = [
	"amends_leandro", "appeal_1", "appeal_3", "carnival_1", "carnival_3", "clara_mask_s1_failed", "clara_mask_s1_kept", "close_baker",
	"count_toll", "court_beehive", "dance_hall", "dojo_4", "dun_master", "dyers_3", "edict_anselmo", "fathers_sword_2", "fathers_sword_3",
	"feather_cut", "feather_cut_again", "guild_matteo", "lace_3", "ledger_serafina", "legs_only", "legs_only_s1_failed", "legs_only_s1_kept", "milliner_hold",
	"milliner_hold_pre_mask", "noble_baker", "noble_ledger", "pair_baker", "pair_hatter", "physician_2", "relic_2", "rival_milliner",
	"sheath_adele", "sister_hat", "sister_hat_fair", "sister_hat_s1_failed", "sister_hat_s1_kept", "sister_hat_topple", "spar", "spice_armband", "throw_bet", "throw_bet_s1_failed",
	"throw_bet_s1_kept", "throw_match_s1_failed", "throw_match_s1_kept", "throw_match_s1_late", "town_gown_1", "town_gown_4", "usurer_hand", "washer_hand",
	"wedding_2", "wedding_3",
]

const COMMISSION_DIR := "res://data/commissions"
const TRIAL_DIR := "res://data/trials"
const SCHEDULE_PATH := "res://data/day_schedule.tres"

const COUNT_WORDS := {
	1: ["한 번", "한 대"], 2: ["두 번", "두 대"], 3: ["세 번", "세 대"], 4: ["네 번", "네 대"],
	5: ["다섯 번"], 6: ["여섯 번"], 7: ["일곱 번"], 8: ["여덟 번", "여덟 대"], 9: ["아홉 번"], 10: ["열 번"], 12: ["열두 번"],
}
## duel_types.gd Part: HEAD 0 · HAT 1 · TORSO 2 · SWORD_ARM 3 · SWORD_HAND 4 · LEGS 5
const PART_WORDS := {
	0: ["머리", "얼굴"],
	1: ["모자", "깃털", "챙"],
	2: ["몸통", "허리", "가슴"],
	3: ["칼 든 팔", "팔을", "팔에", "팔뚝", "소매"],
	4: ["칼 든 손", "손을", "손에서", "손목", "손등"],
	5: ["다리를", "다리에", "다리만", "정강이", "무릎"],
}
const PART_FALSE: Array[String] = ["우두머리", "첫머리", "뱃머리", "말머리", "머리말", "책머리", "사다리", "돌다리", "다리를 건너", "다리를 막", "손을 내밀", "손을 잡", "손을 씻", "손을 떼", "손을 빌", "일손", "빈손"]
const BLOOD_WORDS := ["피가", "피를", "피는", "피도", "피 한", "첫 피", "피만"]
const ELSEWHERE := ["다른 데", "다른 곳", "딴 데"]
const NO_FIRST_HIT := ["먼저 칼", "칼을 대지", "전엔 칼", "치지 마"]
const DROP_WORDS := ["떨어뜨", "쳐내", "쳐 내", "놓치"]
## "져 줘" · "져 달라" · "져 줄"은 design 검토의 대안(계획 C1).
const LOSE_WORDS := ["져 주", "져 줘", "져 달라", "져 줄", "져야", "져 드", "지는 척", "지셔야"]
const NOTICE_WORDS := ["티가", "티 나", "티 안", "들키", "눈치"]
const FAKE_BLOCK_WORDS := ["막는 척", "막다가", "막으며"]
const BEFORE_WORDS := ["종이 울리기 전", "종 전", "종이 치기 전", "종 치기 전"]
const AFTER_WORDS := ["종이 울린 뒤", "종이 울리고", "종 뒤", "종이 친 뒤", "종 친 뒤"]
## 장기의 이름 낱말(R12b) — 03은 "뛰어드"만이면 버릇 귀띔("성나서 뛰어든다")으로 거짓 통과한다
const SIG_WORDS := {"opponent_07": ["치고 빠지", "치고 물러"], "opponent_03": ["뛰어드는 찌르기"], "opponent_05": ["엇박"], "opponent_08": ["송곳"]}
const FORBID_WORDS := {0: ["찌르"], 1: ["물러서"], 2: ["맞지"], 3: ["부르지"]}
## 뜻(가산, R13d 5425) — 더 준다는 말과 길의 말. ③의 큰 칼질 말은 귀띔 문장 밖이어야 한다.
const BONUS_WORDS := ["더 얹", "더 드리", "더 드릴", "더 쳐 드", "더 주겠", "더 줄게"]
const INTENT_ONLY_WORDS := ["만 스치", "만 스쳐"]
const INTENT_GRAZE_WORDS := ["스치", "스쳐"]
const INTENT_SPREAD_COUNT := {3: ["세 군데", "세 곳"], 4: ["네 군데", "네 곳"]}
const INTENT_BIG_WORDS := ["크게 휘두", "큰 칼질", "크게 내리"]
## 첫 닿음(R13f 5434).
const FIRST_TOUCH_WORDS := ["첫 칼", "처음 닿", "처음 대"]

## 반증 (a)의 옛 사연: 계획 R11r 작성 때 masterpiece_2의 글(받아 주기 수 "여덟"이 없다).
const MASTERPIECE2_OLD := "루치아예요. 걸작은 아직 길드 문턱을 못 넘었어요. 그런데 옛 장부에서 다른 조항을 찾았어요. 스승 없는 도제도 장인 한 사람이 보증하면 시험을 청할 수 있대요. 시험관도 과부의 도제였대요. 사내 장인의 서명을 받느라 두 해를 기다렸고, 그래서 더 굽히지 않는대요. 그 시험관은 허리를 두 번 스치면 같은 자리로 되묻는대요.\n시험관이 그랬대요. 제 물음에 한 번도 맞지 않고 끝까지 받아 낸 손만 보증한다고요. 다 받아 내기 전엔 칼을 대지 마세요. 다 받은 다음에 치시래요."


func list(_tree: SceneTree) -> Array:
	return [
		{"id": "T572", "name": "사연의 낱말: 조건 · 덧조건을 귀띔 문장 밖에서 말하는가 · 면제 목록 · 반증 열", "fn": t572_story_words},
	]


func _expect(errs: Array[String], cond: bool, msg: String) -> void:
	if not cond:
		errs.append(msg)


func _result(errs: Array[String]) -> String:
	return "OK" if errs.is_empty() else " / ".join(errs)


func _group(label: String, words: Array, is_count := false, is_part := false) -> Dictionary:
	return {"label": label, "words": words, "count": is_count, "part": is_part}


## 부위 낱말을 품었지만 부위가 아닌 말("우두머리" · "사다리")을 부위 묶음의 글에서만 지운다.
func _strip_false(text: String) -> String:
	var out := text
	for word: String in PART_FALSE:
		out = out.replace(word, "#")
	return out


func _count_group(n: int) -> Dictionary:
	var words: Array = COUNT_WORDS.get(n, [])
	return _group("수(%s)" % (words[0] if not words.is_empty() else str(n)), words, true)


func _part_words(part: int, label := "") -> Array:
	var out: Array = []
	if PART_WORDS.has(part):
		out.append_array(PART_WORDS[part])
	if label != "":
		out.append(label)
	return out


## 조건 하나의 낱말 묶음들. 표에 없는 클래스는 words가 빈 묶음(늘 빠짐)으로 실패시킨다.
func _cond_groups(cond: CommissionCondition, opp: OpponentData = null) -> Array:
	var out: Array = []
	if cond is FirstBloodCondition:
		out.append(_group("피", BLOOD_WORDS))
		out.append(_group("머리 말", PART_WORDS[0], false, true))
		if (cond as FirstBloodCondition).risky_graze_penalty > 0:
			out.append(_group("스침 금함", SeqTests.SEQ_GRAZE_BAN_WORDS))
		var touch_parts := (cond as FirstBloodCondition).first_touch_parts
		if not touch_parts.is_empty():
			out.append(_group("첫 칼", FIRST_TOUCH_WORDS))
			for p in touch_parts:
				out.append(_group("첫 닿음 부위", _part_words(int(p)), false, true))
	elif cond is TargetPartCondition:
		var tp := cond as TargetPartCondition
		out.append(_group("부위", _part_words(int(tp.target_part), tp.target_label), false, true))
		out.append(_group("다른 곳 말", ELSEWHERE))
		if tp.graze_penalty > 0:
			out.append(_group("스침 금함", SeqTests.SEQ_GRAZE_BAN_WORDS + ["스치기만"]))
	elif cond is SparCondition:
		out.append(_count_group((cond as SparCondition).topples_needed))
		out.append(_group("무너뜨림", ["무너뜨", "넘어뜨", "쓰러뜨"]))
		out.append(_group("피 · 스치기만", BLOOD_WORDS + ["스치기만"]))
	elif cond is HoldCondition:
		out.append(_group("받아", ["받아"]))
		out.append(_count_group((cond as HoldCondition).blocks_needed))
		out.append(_group("먼저 댐 금지", NO_FIRST_HIT))
	elif cond is DisarmCondition:
		out.append(_group("칼 떨굼", DROP_WORDS))
		out.append(_count_group((cond as DisarmCondition).disarms_needed))
		out.append(_group("받아넘", ["받아넘"]))
		out.append(_group("피", BLOOD_WORDS))
	elif cond is ThrowUndetectedCondition:
		out.append(_group("짐", LOSE_WORDS))
		out.append(_group("들킴", NOTICE_WORDS))
		out.append(_group("막는 척", FAKE_BLOCK_WORDS))
	elif cond is SequenceCondition:
		var steps := (cond as SequenceCondition).steps
		for i in steps.size():
			out.append(_group("부위 %d단계" % (i + 1), _part_words(int(steps[i].part)), false, true))
		out.append(_group("먼저", ["먼저"]))
		out.append(_group("그다음", ["그다음"]))
	elif cond is ProvokeCondition:
		var pv := cond as ProvokeCondition
		out.append(_count_group(pv.count))
		out.append(_group("받아내", ["받아내"]))
		if pv.finish_part >= 0:
			out.append(_group("부위", _part_words(pv.finish_part), false, true))
	elif cond is FlourishCondition:
		out.append(_group("박수", ["박수"]))
		out.append(_count_group((cond as FlourishCondition).claps_needed))
	elif cond is ForbidCondition:
		var kind := int((cond as ForbidCondition).kind)
		out.append(_group("금지(%d)" % kind, FORBID_WORDS.get(kind, [])))
	elif cond is TimedCondition:
		if (cond as TimedCondition).kind == TimedCondition.Kind.BEFORE:
			out.append(_group("종 전", BEFORE_WORDS))
		else:
			out.append(_group("종 뒤", AFTER_WORDS))
	elif cond is CloseFinishCondition:
		out.append(_group("코앞", ["코앞"]))
	elif cond is SignatureFinishCondition:
		out.append(_group("장기", ["장기"]))
		var opp_key: String = opp.resource_path.get_file().get_basename() if opp != null else ""
		out.append(_group("장기 말", SIG_WORDS.get(opp_key, [])))
	else:
		out.append(_group("표에 줄이 없음(%s)" % (cond.get_script() as Script).get_global_name() if cond != null else "표에 줄이 없음(null)", []))
	return out


## 뜻 하나의 낱말 묶음들. 종류가 표에 없으면 words가 빈 묶음으로 실패시킨다.
func _intent_groups(intent: CommissionIntent) -> Array:
	var out: Array = [_group("더 줌", BONUS_WORDS)]
	match intent.kind:
		CommissionIntent.Kind.ONLY_PART:
			out.append(_group("뜻 부위", _part_words(int(intent.part)), false, true))
			out.append(_group("만 스침", INTENT_ONLY_WORDS))
		CommissionIntent.Kind.SPREAD:
			out.append(_group("뜻 곳 수", INTENT_SPREAD_COUNT.get(intent.spread_parts, [])))
			out.append(_group("스침", INTENT_GRAZE_WORDS))
		CommissionIntent.Kind.BIG_FINISH:
			out.append(_group("큰 칼질", INTENT_BIG_WORDS))
		_:
			out.append(_group("표에 줄이 없음(뜻)", []))
	return out


func _sentences(paragraph: String) -> Array[String]:
	var out: Array[String] = []
	var cur := ""
	for ch in paragraph:
		cur += ch
		if ch == "." or ch == "?" or ch == "!" or ch == "…":
			out.append(cur)
			cur = ""
	if cur != "":
		out.append(cur)
	return out


## 귀띔 문장(첫 문단에서 그 상대의 HINT_WORDS를 품은 문장)을 뺀 글(D3). 09 멧돼지는 빼는 문장이 없다.
func _outside_hint(text: String, n: int) -> String:
	var paragraphs := text.split("\n")
	if n != 9 and HabitTests.HINT_WORDS.has(n) and not paragraphs.is_empty():
		var hint: String = HabitTests.HINT_WORDS[n]
		var kept := ""
		for sentence in _sentences(paragraphs[0]):
			if not sentence.contains(hint):
				kept += sentence
		paragraphs[0] = kept
	return "\n".join(paragraphs)


func _has_digit(text: String) -> bool:
	for ch in text:
		if ch >= "0" and ch <= "9":
			return true
	return false


## 글들(한 문단 · 갈래 문단을 붙인 글 각각)에서 빠진 항목. 빈 목록이 통과.
func _missing(c: Commission, texts: Array, n: int) -> Array[String]:
	var out: Array[String] = []
	if n == 0 or not HabitTests.HINT_WORDS.has(n):
		out.append("표에 줄이 없음(상대)")
		return out
	var groups: Array = []
	for cond: CommissionCondition in c.conditions:
		groups.append_array(_cond_groups(cond, c.opponent))
	for mod: CommissionCondition in c.modifiers:
		groups.append_array(_cond_groups(mod, c.opponent))
	if c.intent != null:
		groups.append_array(_intent_groups(c.intent))
	for text in texts:
		var body := _outside_hint(text, n)
		# "한 번도"는 수가 아니다 — 수 묶음은 지우고 본다.
		var count_body := body.replace("한 번도", "")
		var part_body := _strip_false(body)
		for group: Dictionary in groups:
			var hay := body
			if bool(group["count"]):
				hay = count_body
			elif bool(group["part"]):
				hay = part_body
			var found := false
			for word: String in group["words"]:
				if hay.contains(word):
					found = true
					break
			if not found and not out.has(String(group["label"])):
				out.append(String(group["label"]))
		if _has_digit(text) and not out.has("숫자"):
			out.append("숫자")
	return out


func _texts_for(c: Commission, keys: Dictionary) -> Array[String]:
	var out: Array[String] = [c.dialogue]
	if keys.has(c.resource_path):
		var chapter := keys[c.resource_path] as StoryChapter
		for branch in chapter.branches:
			out.append(StoryText.compose_dialogue(c.dialogue, branch.paragraph))
		for text in chapter.retry_paragraphs:
			out.append(StoryText.compose_dialogue(c.dialogue, text))
	return out


## 시험 상수의 줄기(A 판). 상수마다 키 꼴이 달라 파일 이름의 줄기로 맞춘다.
func _a_stems() -> Dictionary:
	var out := {}
	for table: Dictionary in [OverlayTests.R08E_FILES, SwapTests.PLANNED_SWAPS, SwapMods.R09F_FILES, SwapMain.R09G_FILES, PoolSwap.R10C_FILES, PoolSwap.R10C2_FILES, PoolSwap.R11B_FILES, ExtraTests.REAL_EXTRA]:
		for key: String in table.keys():
			out[key.get_file().get_basename()] = true
	for file: String in DisarmTests.T530_FILES:
		if file != "edict_anselmo.tres":
			out[file.get_file().get_basename()] = true
	for path: String in CommissionTests.THROW_REAL_PATHS.values():
		out[path.get_file().get_basename()] = true
	for stem: String in PoolSwap.LINE_FIXED:
		out[stem] = true
	return out


func _drop_sentences(text: String, needle: String) -> String:
	var kept := ""
	for sentence in _sentences(text):
		if not sentence.contains(needle):
			kept += sentence
	return kept


func _any_begins(items: Array[String], prefix: String) -> bool:
	for item in items:
		if item.begins_with(prefix):
			return true
	return false


func t572_story_words() -> String:
	var errs: Array[String] = []
	var habit := HabitTests.new()
	var schedule := load(SCHEDULE_PATH) as DaySchedule
	var keys: Dictionary = habit._key_chapters(schedule)
	var a_stems := _a_stems()
	var pending := {}
	for stem in STORY_PENDING:
		pending[stem] = true

	var all: Array[Commission] = []
	all.append_array(CommissionLibrary.load_tree(COMMISSION_DIR))
	var trial_count_start := all.size()
	all.append_array(CommissionLibrary.load_tree(TRIAL_DIR))
	var by_stem := {}
	var missing_of := {}
	var trial_stems := {}
	var counts := {"A": 0, "T": 0, "B": 0}
	for i in all.size():
		var c := all[i]
		var stem := c.resource_path.get_file().get_basename()
		var kind := "T" if i >= trial_count_start else ("A" if a_stems.has(stem) else "B")
		if kind == "T":
			trial_stems[stem] = true
		by_stem[stem] = c
		var missing := _missing(c, _texts_for(c, keys), habit._opponent_number(c.opponent))
		missing_of[stem] = missing
		if missing.is_empty():
			continue
		counts[kind] = int(counts[kind]) + 1
		print("storyword,%s,%s,%s" % [c.resource_path, kind, ";".join(PackedStringArray(missing))])
		# ①: 목록에 없는 판은 지나야 한다. 훑기 모드에서는 print만 한다.
		if not SCAN_ONLY and not pending.has(stem):
			errs.append("① %s(%s): %s" % [stem, kind, ";".join(PackedStringArray(missing))])
	print("INFO T572 빠진 판 A %d · T %d · B %d / %d판" % [counts["A"], counts["T"], counts["B"], all.size()])

	# ② 목록의 줄은 파일이 있고 지금 걸려야 한다 · ③ A · trials는 목록에 들 수 없다
	for stem in STORY_PENDING:
		if not missing_of.has(stem):
			errs.append("② %s: 파일이 없다" % stem)
		elif (missing_of[stem] as Array).is_empty():
			errs.append("② %s: 이미 지난다 — 목록에서 빼라" % stem)
		_expect(errs, not a_stems.has(stem) and not trial_stems.has(stem), "③ %s: A · trials는 면제 목록에 들 수 없다" % stem)

	# ④ 반증 — 글만 바꿔 본 사본이다(조건 · 로드한 자원은 안 고친다).
	var masterpiece := by_stem.get("masterpiece_2") as Commission
	var dojo := by_stem.get("dojo_1") as Commission
	var guild_hat := by_stem.get("guild_hat") as Commission
	var saffron := by_stem.get("saffron_hand") as Commission
	var throw_match := by_stem.get("throw_match") as Commission
	if masterpiece == null or dojo == null or guild_hat == null or saffron == null or throw_match == null:
		errs.append("④ 반증의 바탕 판이 없다")
		return _result(errs)
	var hold_n: int = habit._opponent_number(masterpiece.opponent)
	var dojo_n: int = habit._opponent_number(dojo.opponent)
	# (a) 옛 사연은 받아 주기 수로 걸린다
	_expect(errs, _any_begins(_missing(masterpiece, [MASTERPIECE2_OLD], hold_n), "수"), "④ (a) masterpiece_2의 옛 사연이 수로 안 걸림")
	# (b) 종 전에 문장을 뺀 dojo_1은 종으로 걸린다
	var no_bell := _drop_sentences(dojo.dialogue, "종 전에")
	_expect(errs, no_bell != dojo.dialogue and _any_begins(_missing(dojo, [no_bell], dojo_n), "종"), "④ (b) dojo_1의 종 문장을 빼도 안 걸림")
	# (c) 모자 판에서 부위 말을 다 지우면 걸린다
	var no_part := guild_hat.dialogue
	for word in _part_words(1, (guild_hat.conditions[0] as TargetPartCondition).target_label) + ELSEWHERE:
		no_part = no_part.replace(word, "")
	_expect(errs, _any_begins(_missing(guild_hat, [no_part], habit._opponent_number(guild_hat.opponent)), "부위"), "④ (c) guild_hat의 부위 말을 지워도 안 걸림")
	# (d) 귀띔 문장에만 수가 있는 글은 걸린다(D3) — 상대 13의 귀띔 "되묻"
	var hint_only := "루치아예요. 시험관은 허리를 여덟 번 받아 내면 되묻는대요.\n다 받아 내기 전엔 칼을 대지 마세요."
	_expect(errs, _any_begins(_missing(masterpiece, [hint_only], hold_n), "수"), "④ (d) 귀띔 문장의 수가 사연의 수로 샌다")
	# (e) 칼 든 손 판에서 부위 말을 지우고 "손님" · "받아 낸 손"만 남기면 걸린다
	var fake_hand := "제빵사가 사프란을 가져갔어요. 그 손님이 받아 낸 손만 봤어요. 다른 데는 건드리지 마세요."
	_expect(errs, _any_begins(_missing(saffron, [fake_hand], habit._opponent_number(saffron.opponent)), "부위"), "④ (e) saffron_hand의 거짓 손 말이 부위로 샌다")
	# (f) 지기 판에서 짐 문장을 지우고 "가져" · "성질"만 남기면 걸린다
	var no_lose := throw_match.dialogue
	for word in LOSE_WORDS:
		no_lose = _drop_sentences(no_lose, word)
	no_lose += " 가져 성질."
	_expect(errs, _missing(throw_match, [no_lose], habit._opponent_number(throw_match.opponent)).has("짐"), "④ (f) throw_match의 짐 말을 지워도 안 걸림")
	# (g) 종 전에 판에서 "종일 … 전에"는 종 말이 아니다(D1)
	var all_day := dojo.dialogue.replace("저녁 종 전에", "종일 일하기 전에")
	_expect(errs, all_day != dojo.dialogue and _any_begins(_missing(dojo, [all_day], dojo_n), "종"), "④ (g) '종일 … 전에'가 종 말로 샌다")
	# (h)(i)(j) 부위 낱말을 품은 거짓 말("우두머리" · "다리를 건너" · "손을 내밀")은 부위 말이 아니다(R12a)
	var scold := by_stem.get("r09d_avoid_scold") as Commission
	var noble_baker := by_stem.get("noble_baker") as Commission
	if scold == null or noble_baker == null:
		errs.append("④ (h)(i)의 바탕 판이 없다")
		return _result(errs)
	var no_head := scold.dialogue.replace("그러고 머리는 빼고 ", "그러고 ")
	_expect(errs, no_head != scold.dialogue and _any_begins(_missing(scold, [no_head], habit._opponent_number(scold.opponent)), "머리 말"), "④ (h) r09d_avoid_scold의 '우두머리'가 머리 말로 샌다")
	var fake_leg := "다리를 건너 오세요. 다른 데는 건드리지 마세요."
	_expect(errs, _any_begins(_missing(noble_baker, [fake_leg], habit._opponent_number(noble_baker.opponent)), "부위"), "④ (i) noble_baker의 '다리를 건너'가 부위로 샌다")
	var fake_hand2 := "그 손님이 손을 내밀어 빌었어요. 다른 데는 건드리지 마세요."
	_expect(errs, _any_begins(_missing(saffron, [fake_hand2], habit._opponent_number(saffron.opponent)), "부위"), "④ (j) saffron_hand의 '손을 내밀'이 부위로 샌다")
	# (k)(l) 뜻 판의 더 준다는 말 · 큰 칼질 말을 빼면 걸린다(R13d)
	var intent_hat := by_stem.get("r13d_intent_hat") as Commission
	var intent_big := by_stem.get("r13d_intent_big") as Commission
	if intent_hat == null or intent_big == null:
		errs.append("④ (k)(l)의 바탕 판이 없다")
		return _result(errs)
	var no_bonus := _drop_sentences(intent_hat.dialogue, "더 얹")
	_expect(errs, no_bonus != intent_hat.dialogue and _missing(intent_hat, [no_bonus], habit._opponent_number(intent_hat.opponent)).has("더 줌"), "④ (k) r13d_intent_hat의 더 얹 문장을 빼도 안 걸림")
	var no_big := _drop_sentences(intent_big.dialogue, "큰 칼질")
	_expect(errs, no_big != intent_big.dialogue and _missing(intent_big, [no_big], habit._opponent_number(intent_big.opponent)).has("큰 칼질"), "④ (l) r13d_intent_big의 큰 칼질 문장을 빼도 안 걸림")
	# (m) 첫 닿음 판의 "첫 칼" 문장을 빼면 걸린다(R13f)
	var touch_legs := by_stem.get("r13f_touch_legs") as Commission
	if touch_legs == null:
		errs.append("④ (m)의 바탕 판이 없다")
		return _result(errs)
	var no_touch := _drop_sentences(touch_legs.dialogue, "첫 칼")
	_expect(errs, no_touch != touch_legs.dialogue and _missing(touch_legs, [no_touch], habit._opponent_number(touch_legs.opponent)).has("첫 칼"), "④ (m) r13f_touch_legs의 첫 칼 문장을 빼도 안 걸림")
	return _result(errs)
