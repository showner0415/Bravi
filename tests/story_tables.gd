extends RefCounted
## 연계 계획이 줄을 더하는 표 둘의 자리(결정 2009 · 2010).

## 이야기 id → {"who": [의뢰인 이름 또는 상대 파일 이름], "decision": 결정 번호}. 되풀이 인물과 겹치는 까닭이 있는 이야기만.
## 076(결정 2079): 연계 판 여덟 — 되풀이 의뢰인 · 상대가 판의 까닭이다(2074 · 2075 표). 076b(2089)부터 베아트리체 · 굴리엘모도 되풀이 상대라 그들이 선 이야기에 줄이 있다(아고스티노는 줄에 없다).
const CROSSOVER := {
	"dojo_1": {"who": ["opponent_03.tres"], "decision": 2079},
	"dojo_2": {"who": ["무용 교사 오르솔라", "opponent_06.tres"], "decision": 2089},
	"dojo_3": {"who": ["대금업자 비토리오", "opponent_05.tres"], "decision": 2079},
	"dojo_4": {"who": ["opponent_03.tres"], "decision": 2079},
	"dyers_1": {"who": ["opponent_03.tres"], "decision": 2102},
	"dyers_2": {"who": ["opponent_03.tres"], "decision": 2102},
	"fathers_sword_1": {"who": ["바르톨로의 누이 이네스", "opponent_02.tres"], "decision": 2079},
	"fathers_sword_2": {"who": ["노름꾼 가스파로", "opponent_07.tres"], "decision": 2089},
	"fathers_sword_3": {"who": ["노름꾼 가스파로", "opponent_01.tres"], "decision": 2079},
	"fathers_sword_4": {"who": ["바르톨로의 누이 이네스", "opponent_01.tres"], "decision": 2079},
	"market_silvio": {"who": ["opponent_06.tres"], "decision": 2089},
	"amends_leandro": {"who": ["opponent_07.tres"], "decision": 2089},
	"veteran_1": {"who": ["opponent_07.tres"], "decision": 2266},
	"veteran_4": {"who": ["opponent_07.tres"], "decision": 2266},
	"carnival_1": {"who": ["opponent_11.tres"], "decision": 2275},
	"carnival_2": {"who": ["opponent_11.tres"], "decision": 2275},
	"carnival_3": {"who": ["opponent_11.tres"], "decision": 2275},
	"veteran_2": {"who": ["opponent_11.tres"], "decision": 2275},
	"lace_2": {"who": ["모자 장인 클라라", "opponent_06.tres"], "decision": 2284},
	"lace_3": {"who": ["opponent_03.tres"], "decision": 2284},
	"town_gown_2": {"who": ["opponent_03.tres"], "decision": 2372},
	"wedding_2": {"who": ["opponent_03.tres"], "decision": 2439},
	"wedding_3": {"who": ["opponent_07.tres"], "decision": 2439},
	"relic_3": {"who": ["opponent_11.tres"], "decision": 2514},
	# 결정 2538: 되풀이 사본(에밀리오 · 오르솔라 S1)의 상대를 굴리엘모 쏠림을 풀려고 04 · 05로 옮겨서 생긴 겹침
	"sheath_adele": {"who": ["opponent_05.tres"], "decision": 2538},
	"ledger_serafina": {"who": ["opponent_04.tres"], "decision": 2538},
	"dyers_3": {"who": ["opponent_04.tres"], "decision": 2538},
	"appeal_1": {"who": ["opponent_04.tres"], "decision": 2538},
	"appeal_3": {"who": ["opponent_04.tres"], "decision": 2538},
	"town_gown_4": {"who": ["opponent_05.tres"], "decision": 2538},
	"physician_3": {"who": ["opponent_05.tres"], "decision": 2538},
	# 결정 2805: 6장은 1막 1장의 둘(아델레의 동생 · 아고스티노)이 판관 앞에서 다시 서는 판
	"circuit_adele": {"who": ["opponent_05.tres"], "decision": 2805},
	# 결정 2848: 7장 곁 토마소의 상대는 연계 ⑪의 우고(14)
	"purse_tomaso": {"who": ["opponent_14.tres"], "decision": 2848},
	# 결정 2562: 일정 밖 판 셋이 tail_b*에 서서 12 · 13 · 14가 되풀이 상대가 됨
	"appeal_2": {"who": ["opponent_12.tres"], "decision": 2562},
	"town_gown_1": {"who": ["opponent_12.tres"], "decision": 2562},
	"town_gown_3": {"who": ["opponent_12.tres"], "decision": 2562},
	"physician_1": {"who": ["opponent_12.tres"], "decision": 2562},
	"masterpiece_1": {"who": ["opponent_13.tres"], "decision": 2562},
	"masterpiece_2": {"who": ["opponent_13.tres"], "decision": 2562},
	"masterpiece_3": {"who": ["opponent_13.tres"], "decision": 2562},
	"wedding_1": {"who": ["opponent_13.tres"], "decision": 2562},
	"relic_1": {"who": ["opponent_14.tres"], "decision": 2562},
	"relic_4": {"who": ["opponent_14.tres"], "decision": 2562},
	"physician_2": {"who": ["opponent_14.tres"], "decision": 2562},
	# 결정 2856 · 2857: 106의 연계 ㉡ · ㉠ 가운데 되풀이 상대(13 · 11 · 01 · 03 · 12)가 선 판
	"inn_2": {"who": ["opponent_13.tres"], "decision": 2856},
	"inn_3": {"who": ["opponent_11.tres"], "decision": 2856},
	"letter_1": {"who": ["opponent_01.tres"], "decision": 2857},
	"letter_2": {"who": ["opponent_03.tres"], "decision": 2857},
	"letter_3": {"who": ["opponent_12.tres"], "decision": 2857},
	# 결정 2913 · 2914: 111의 연계 ㉢ · ㉣ 가운데 되풀이 상대(13 · 12 · 05 · 01 · 11 · 04)가 선 판(08 · 16은 되풀이 의뢰에 없다)
	"leaflet_1": {"who": ["opponent_13.tres"], "decision": 2913},
	"leaflet_2": {"who": ["opponent_12.tres"], "decision": 2913},
	"leaflet_3": {"who": ["opponent_05.tres"], "decision": 2913},
	"marketday_1": {"who": ["opponent_01.tres"], "decision": 2914},
	"marketday_2": {"who": ["opponent_11.tres"], "decision": 2914},
	"marketday_3": {"who": ["opponent_04.tres"], "decision": 2914},
	# 결정 2978: 113b가 dance_dawn을 tail_d1에 세워 15(자노비)가 되풀이 상대가 됨(2562와 같은 꼴)
	"circuit_prudenza": {"who": ["opponent_15.tres"], "decision": 2978},
	"league_serafina": {"who": ["opponent_15.tres"], "decision": 2978},
	"letter_4": {"who": ["opponent_15.tres"], "decision": 2978},
	"rite_lamberto": {"who": ["opponent_15.tres"], "decision": 3013},
	"unended_zanobi": {"who": ["opponent_15.tres"], "decision": 3166},
	# 결정 3037 · 3038: 116의 연계 ㉤ · ㉥ 가운데 되풀이 상대(03 · 11)가 선 판(16 · 17 · 18 · 08은 되풀이 의뢰에 없다)
	"vineyard_2": {"who": ["opponent_03.tres"], "decision": 3037},
	"ferry_2": {"who": ["opponent_11.tres"], "decision": 3038},
	# 결정 3078 · 3079: 119의 연계 ㉦ · ㉧ 가운데 되풀이 상대(13 · 12 · 11 · 15)가 선 판(08 · 16 · 18은 되풀이 의뢰에 없다)
	"lastsheath_2": {"who": ["opponent_13.tres"], "decision": 3078},
	"widow_1": {"who": ["opponent_12.tres"], "decision": 3079},
	"widow_2": {"who": ["opponent_11.tres"], "decision": 3079},
	"widow_4": {"who": ["opponent_15.tres"], "decision": 3079},
	# 결정 3180 · 3181: 130의 연계 ㉨ · ㉩ 가운데 되풀이 상대(03 · 11 · 07 · 02)가 선 판(08 · 16 · 18은 되풀이 의뢰에 없다)
	"debt_1": {"who": ["opponent_03.tres"], "decision": 3180},
	"debt_4": {"who": ["opponent_11.tres"], "decision": 3180},
	"fair_1": {"who": ["opponent_07.tres"], "decision": 3181},
	"fair_2": {"who": ["opponent_02.tres"], "decision": 3181},
	# 결정 3264 · 3267: 204가 throw_match_s3(08) · draper_proxy(16) · bet_witness(17)를 꼬리에 세워 세 상대가 되풀이 상대가 됨
	"debt_2": {"who": ["opponent_08.tres"], "decision": 3264},
	"ferry_3": {"who": ["opponent_08.tres"], "decision": 3264},
	"guild_matteo": {"who": ["opponent_08.tres"], "decision": 3264},
	"hearing_anselmo": {"who": ["opponent_08.tres"], "decision": 3264},
	"inn_1": {"who": ["opponent_08.tres"], "decision": 3264},
	"lace_1": {"who": ["opponent_08.tres"], "decision": 3264},
	"lace_4": {"who": ["opponent_08.tres"], "decision": 3264},
	"lastsheath_1": {"who": ["opponent_08.tres"], "decision": 3264},
	"marketday_4": {"who": ["opponent_08.tres"], "decision": 3264},
	"veteran_3": {"who": ["opponent_08.tres"], "decision": 3264},
	"debt_3": {"who": ["opponent_16.tres"], "decision": 3267},
	"draft_nino": {"who": ["opponent_16.tres"], "decision": 3267},
	"leaflet_4": {"who": ["opponent_16.tres"], "decision": 3267},
	"purse_nella": {"who": ["opponent_16.tres"], "decision": 3267},
	"vineyard_1": {"who": ["opponent_16.tres"], "decision": 3267},
	"vineyard_4": {"who": ["opponent_16.tres"], "decision": 3267},
	"widow_3": {"who": ["opponent_16.tres"], "decision": 3267},
	"league_leandro": {"who": ["opponent_17.tres"], "decision": 3267},
	"vineyard_3": {"who": ["opponent_17.tres"], "decision": 3267},
	"signs_vincenza": {"who": ["opponent_04.tres"], "decision": 3301},
	"cartello_1": {"who": ["opponent_13.tres"], "decision": 3310},
	"cartello_2": {"who": ["opponent_11.tres"], "decision": 3310},
	"cartello_3": {"who": ["opponent_12.tres"], "decision": 3310},
	"cartello_4": {"who": ["opponent_17.tres"], "decision": 3310},
	"deposito_1": {"who": ["opponent_01.tres"], "decision": 3311},
	"deposito_2": {"who": ["opponent_16.tres"], "decision": 3311},
	"deposito_3": {"who": ["opponent_01.tres"], "decision": 3311},
}
## 한 조합 열쇠를 나눠 쓰는 의뢰 파일 쌍(파일 이름 정렬, 결정 번호).
const PAIRED := [[["first_blood.tres", "first_blood_poor.tres"], 813], [["throw_bet.tres", "throw_match.tres"], 813],
	[["carnival_3.tres", "clara_mask.tres"], 2266], [["bet_falls.tres", "veteran_4.tres"], 2266],
	[["masterpiece_3.tres", "usurer_exam.tres"], 2439], [["pair_hatter.tres", "wedding_3.tres"], 2439], [["first_blood_usurer.tres", "wedding_2.tres"], 2439],
	[["count_toll.tres", "customs_dice.tres"], 2514],
	[["court_beehive.tres", "draper_apron_s1_failed.tres"], 2539], [["dance_shove_s1_done.tres", "town_gown_4.tres"], 2539],
	[["dance_hall.tres", "spar.tres"], 2571], [["redirect_serafina_declined.tres", "throw_match_s1_kept.tres"], 2655],
	[["adele_pass.tres", "relic_1.tres"], 2990], [["hive_boar.tres", "relic_2.tres"], 2990], [["gambler_tent.tres", "wedding_1.tres"], 2990],
	[["ferry_3.tres", "swarm_customs.tres"], 3043],
	[["hatter_apprentice.tres", "pasqua_shelf.tres"], 3052], [["close_baker.tres", "nella_pipe.tres"], 3052], [["dance_shove.tres", "ottavia_bread.tres"], 3052],
	[["ferry_2.tres", "modesto_playbill.tres"], 3063],
	[["silvio_pepper.tres", "sister_sword.tres"], 3063],
	[["matteo_signature_declined.tres", "widow_1.tres"], 3084], [["carnival_1.tres", "widow_2.tres"], 3084],
	[["draper_awning.tres", "nofri_harvest.tres"], 3099],
	# 130 3185: 새 열쇠가 기존 판 하나와 나눠 씀(작업 0 ③ — 부위 · 상대 · 덧조건 kind 같음). debt_2는 대련 × 08이 이미 둘(ferry_3 · swarm_customs)이라 대체 다리 · 스침도 × 08로 섰다
	[["debt_2.tres", "lastsheath_1.tres"], 3185], [["debt_1.tres", "washer_ledger.tres"], 3185],
	[["debt_3.tres", "vineyard_1.tres"], 3185], [["debt_4.tres", "inn_3.tres"], 3185], [["fair_1.tres", "tomaso_oven.tres"], 3185],
	[["fair_2.tres", "return_hatter.tres"], 3185], [["fair_3.tres", "ferry_1.tres"], 3185], [["appeal_1.tres", "silvio_weights.tres"], 3185],
	[["benedetto_yard.tres", "matteo_yard.tres"], 3185],
	# 208 3318: 새 열쇠가 기존 판 하나와 나눠 씀(작업 0 ④ — 단위 2였던 넷은 부위 · 덧조건을 바꿔 단위 1로 내림)
	[["brine_gate.tres", "inn_1.tres"], 3318], [["cobbler_lesson.tres", "notary_adele_declined.tres"], 3318], [["deposito_1.tres", "washer_hand.tres"], 3318],
	[["deposito_2.tres", "leandro_tally.tres"], 3318], [["dojo_4.tres", "lorenzo_peg.tres"], 3318], [["candle_steps.tres", "cecilia_drill.tres"], 3318],
	[["giovanna_inlaw.tres", "well_woodpile.tres"], 3318],
	# 208c 3323: 새 열쇠 하나가 기존 판과 나눠 씀(부위:5 | 11 — 덧조건 없음, 단위 2)
	[["flower_steps.tres", "porter_stage.tres"], 3323],
		# 209c 3346: 약초꾼 받아 주기 × 14 우고가 이네스와 둘(233일 떨어짐)
		[["herb_path.tres", "ines_mill.tres"], 3346]]

## 이름 있는 인물: 이름 → id(결정 2193). 의뢰인은 client_name의 끝 낱말, 상대는 display_name. id는 docs/story/characters.md의 `## <id>` 머리와 같다. 099: 2막 새 열셋(결정 2780 · 2781). 201: 3막 새 여섯(결정 3232 · 3233).
const CHARACTERS := {
	"바르톨로": "bartolo", "브루노": "bruno", "로렌초": "lorenzo", "베아트리체": "beatrice", "굴리엘모": "guglielmo",
	"에밀리오": "emilio", "클라라": "clara", "이네스": "ines", "비토리오": "vittorio", "오르솔라": "orsola", "가스파로": "gasparo",
	"세라피나": "serafina", "아고스티노": "agostino", "코르넬리아": "cornelia", "바스티아노": "bastiano", "로산나": "rosanna", "멧돼지": "boar",
	"아델레": "adele", "안셀모": "anselmo", "니노": "nino", "토마소": "tomaso", "넬라": "nella", "라파엘레": "raffaele",
	"체칠리아": "cecilia", "레안드로": "leandro", "실비오": "silvio", "마테오": "matteo",
	"피포": "pippo", "오타비아": "ottavia", "산드로": "sandro", "루치아": "lucia", "조반나": "giovanna",
	"베네데토": "benedetto", "타데오": "taddeo", "페루초": "ferruccio", "마르치아": "marzia", "우고": "ugo",
	"자노비": "zanobi", "디아만테": "diamante", "람베르토": "lamberto", "빈첸차": "vincenza", "프루덴차": "prudenza", "파스콰": "pasqua",
	"모데스토": "modesto", "콘체타": "concetta", "노프리": "nofri", "카탈도": "cataldo", "도메니코": "domenico", "리차르다": "ricciarda", "이레네": "irene",
	"젬마": "gemma", "키멘티": "chimenti", "보나유토": "bonaiuto", "테사": "tessa", "울리바": "uliva", "야코포": "jacopo",
}
## id → 갈래(결정 2193): recurring_opponent · recurring_client · main · guest · planned. 예정 인물이 데이터에 서면 그 계획이 갈래를 바꾼다. 099: 2막 새 열셋(결정 2780 · 2781). 201: 3막 새 여섯(결정 3232 · 3233). 202: gemma는 recurring_opponent(결정 3249). 206: chimenti는 recurring_opponent(결정 3291).
const CHARACTER_KINDS := {
	"bartolo": "recurring_opponent", "bruno": "recurring_opponent", "lorenzo": "recurring_opponent", "beatrice": "recurring_opponent", "guglielmo": "recurring_opponent",
	"emilio": "recurring_client", "clara": "recurring_client", "ines": "recurring_client", "vittorio": "recurring_client", "orsola": "recurring_client", "gasparo": "recurring_client",
	"serafina": "main", "agostino": "main", "cornelia": "main", "bastiano": "main", "rosanna": "recurring_opponent", "boar": "main",
	"adele": "main", "anselmo": "main", "nino": "main", "tomaso": "main", "nella": "main", "raffaele": "main",
	"cecilia": "main", "leandro": "main", "silvio": "main", "matteo": "main",
	"pippo": "main", "ottavia": "main", "sandro": "main", "lucia": "main", "giovanna": "main",
	"benedetto": "main", "taddeo": "main", "ferruccio": "recurring_opponent", "marzia": "recurring_opponent", "ugo": "recurring_opponent",
	"zanobi": "recurring_opponent", "diamante": "recurring_opponent", "lamberto": "recurring_opponent", "vincenza": "recurring_opponent", "prudenza": "main", "pasqua": "main",
	"modesto": "main", "concetta": "main", "nofri": "main", "cataldo": "main", "domenico": "main", "ricciarda": "main", "irene": "main",
	"gemma": "recurring_opponent", "chimenti": "recurring_opponent", "bonaiuto": "main", "tessa": "main", "uliva": "planned", "jacopo": "planned",
}
## 직함만 있는 client_name 전체 문자열(결정 2193). 항목은 의뢰 파일 하나에만 쓰인다.
## 118의 10장 곁 의뢰인은 한 판뿐이라 이름을 주지 않는다(결정 3070 — 이름 있는 사람은 노트와 궤적을 진다).
const UNNAMED: Array[String] = ["부두 짐꾼", "절인 생선 장수", "골목 구두장이", "양초 장수", "물지게꾼",
	"비단 짜는 여공", "숫돌 장인", "물레방아지기", "하숙집 안주인", "통 짜는 장인", "장터 북잡이", "강둑 군밤 장수", "기름 행상", "경매 호가꾼", "계단 밑 꽃장수", "은단추 장인", "노새 몰이꾼",
	"빵집 주인", "방앗간 일꾼", "장갑 장수", "책방 주인", "과일 장수", "우물가 조합원",
	"골목 등잔지기", "무도회 악사", "종이 뜨는 장인", "물장수", "밧줄 장인", "치즈 장수", "구두닦이", "달걀 장수", "약초꾼", "유리 장인", "깃털 모자 장수", "염소지기"]  # 208c(3324) · 209(3335) · 209c(3348) —의뢰 client_name과 글자까지 같아야 함

## 장 끝 표시로 서는 장 밖 이야기(1막 끝 넷 + 2막 9장 브루노 — 117 결정 3061, from_day는 장 min_day 이상)(088b 결정 2653 · 2657): 끝마다 사본 하나 — 날 목록 밖, 다시 온 이야기 길로 선다. 사본끼리 표시 칸 밖은 같다(T440). T404는 한 줄의 셋을 한 단위로 센다. 줄에 `texts`(끝 → 글 묶음)가 있으면 다른 묶음끼리는 글 칸(`ACT_TEXT_KEYS`)만 다를 수 있다(088c 2661). 줄에 `extra_excluded`가 있으면 그 표시도 `excluded_flags`의 끝에 든다(098 · 2758).
const ACT_END_TALES := [
	{"person": "adele", "chapter": "edict", "from_day": 60, "decision": 2654,
		"tales": {"kept": "notary_adele_kept", "failed": "notary_adele_failed", "declined": "notary_adele_declined"}, "extra_excluded": ["story.act.2"]},
	{"person": "serafina", "chapter": "edict", "from_day": 60, "decision": 2655,
		"tales": {"kept": "redirect_serafina_kept", "failed": "redirect_serafina_failed", "declined": "redirect_serafina_declined"}, "extra_excluded": ["story.act.2"]},
	{"person": "matteo", "chapter": "edict", "from_day": 60, "decision": 2661,
		"tales": {"kept": "matteo_signature_kept", "failed": "matteo_signature_failed", "declined": "matteo_signature_declined"}, "extra_excluded": ["story.act.2"],
		"texts": {"kept": "kept", "failed": "failed", "declined": "failed"}},
	{"person": "anselmo", "chapter": "edict", "from_day": 60, "decision": 2698,
		"tales": {"kept": "anselmo_bastiano_kept", "failed": "anselmo_bastiano_failed", "declined": "anselmo_bastiano_declined"}, "extra_excluded": ["story.act.2"],
		"texts": {"kept": "kept", "failed": "failed", "declined": "failed"}},
	{"person": "bruno", "chapter": "rite", "from_day": 188, "decision": 3061,
		"tales": {"kept": "bruno_yard_kept", "failed": "bruno_yard_failed", "declined": "bruno_yard_declined"},
		"texts": {"kept": "kept", "failed": "failed", "declined": "failed"}},
	{"person": "adele", "chapter": "unended", "from_day": 220, "decision": 3179,
		"tales": {"kept": "adele_agostino_kept", "failed": "adele_agostino_failed", "declined": "adele_agostino_declined"}, "extra_excluded": ["story.act.3"],
		"texts": {"kept": "kept", "failed": "failed", "declined": "declined"}},
]

## 209 3336: 연계 끝 표시로 갈리는 사람 판의 사본 둘 — 날 목록 밖, from_day + 1부터 다시 온 길로 선다.
const KNOT_END_TALES := [
	{"person": "prudenza", "chain": "debt", "from_day": 318, "decision": 3336,
		"tales": {"kept": "prudenza_lesson_kept", "plain": "prudenza_lesson"}},
	{"person": "matteo", "chain": "fair", "from_day": 320, "decision": 3336,
		"tales": {"kept": "matteo_ribbon_kept", "plain": "matteo_ribbon"}},
]

## 되풀이 사본 묶음(결정 2242): S0 하나에 해냄(kept) · 못 해냄(failed) 사본 둘. 결정 2535: failed가 ""이면 한 갈래(kept = done 사본 하나), foe가 있으면 사본의 상대만 foe. done_from_day = done 표시를 남기는 판이 처음 설 수 있는 날(−1이면 그 판이 아직 어느 날 목록에도 없다 — 079가 꼬리에 넣을 때 고친다). 120d2(3158): done_flag는 연계 첫 판의 끝 표시여도 된다(그 판의 from_day가 done_from_day).
const RECURRING_STEPS := [
	{"base": "res://data/commissions/throw_match.tres", "kept": "res://data/commissions/variants/throw_match_s1_kept.tres", "failed": "res://data/commissions/variants/throw_match_s1_failed.tres",
		"done_flag": "knot.fathers_sword", "kept_flag": "sister_sword_kept", "same_duel_kept": false, "same_duel_failed": true, "done_from_day": 37, "decision": 2243,
		"late_base": "res://data/commissions/variants/throw_match_s1_late.tres"},  # 096c 2561 — tail_b*에서 S0 자리를 잇는 같은 판 사본
	{"base": "res://data/commissions/variants/sister_hat.tres", "kept": "res://data/commissions/variants/sister_hat_s1_kept.tres", "failed": "res://data/commissions/variants/sister_hat_s1_failed.tres",
		"done_flag": "knot.fathers_sword", "kept_flag": "sister_sword_kept", "same_duel_kept": true, "same_duel_failed": true, "done_from_day": 37, "decision": 2243},
	{"base": "res://data/commissions/variants/clara_mask.tres", "kept": "res://data/commissions/variants/clara_mask_s1_kept.tres", "failed": "res://data/commissions/variants/clara_mask_s1_failed.tres",
		"done_flag": "clara_mask_done", "kept_flag": "clara_mask_kept", "same_duel_kept": true, "same_duel_failed": true, "done_from_day": 34, "decision": 2244},  # 079b 2271 — 꼬리 6 · 7의 문 자리
	{"base": "res://data/commissions/variants/draper_apron.tres", "kept": "res://data/commissions/variants/draper_apron_s1_kept.tres", "failed": "res://data/commissions/variants/draper_apron_s1_failed.tres",
		"done_flag": "draper_silk_done", "kept_flag": "draper_silk_kept", "same_duel_kept": false, "same_duel_failed": false, "done_from_day": 19, "decision": 2536,
		"foe": "res://data/opponents/opponent_04.tres"},
	{"base": "res://data/commissions/variants/dance_shove.tres", "kept": "res://data/commissions/variants/dance_shove_s1_done.tres", "failed": "",
		"done_flag": "knot.dojo", "kept_flag": "knot.dojo", "same_duel_kept": false, "same_duel_failed": false, "done_from_day": 32, "decision": 2537,
		"foe": "res://data/opponents/opponent_05.tres"},
	{"base": "res://data/commissions/variants/throw_bet.tres", "kept": "res://data/commissions/variants/throw_bet_s1_kept.tres", "failed": "res://data/commissions/variants/throw_bet_s1_failed.tres",
		"done_flag": "knot.fathers_sword", "kept_flag": "sister_sword_kept", "same_duel_kept": true, "same_duel_failed": true, "done_from_day": 37, "decision": 2548},
	{"base": "res://data/commissions/variants/usurer_hand.tres", "kept": "res://data/commissions/variants/usurer_hand_s1_done.tres", "failed": "",
		"done_flag": "knot.dojo", "kept_flag": "knot.dojo", "same_duel_kept": true, "same_duel_failed": false, "done_from_day": 32, "decision": 2549},
	{"base": "res://data/commissions/variants/legs_only.tres", "kept": "res://data/commissions/variants/legs_only_s1_kept.tres", "failed": "res://data/commissions/variants/legs_only_s1_failed.tres",
		"done_flag": "knot.veteran", "kept_flag": "veteran_kept", "same_duel_kept": true, "same_duel_failed": true, "done_from_day": 52, "decision": 2584},
	{"base": "res://data/commissions/variants/first_blood_usurer.tres", "kept": "res://data/commissions/variants/first_blood_usurer_s1_kept.tres", "failed": "res://data/commissions/variants/first_blood_usurer_s1_failed.tres",
		"done_flag": "knot.dojo", "kept_flag": "dojo_kept", "same_duel_kept": true, "same_duel_failed": true, "done_from_day": 32, "decision": 2585},
	{"base": "res://data/commissions/variants/milliner_hold.tres", "kept": "res://data/commissions/variants/milliner_hold_s1_done.tres", "failed": "",
		"done_flag": "knot.lace", "kept_flag": "knot.lace", "same_duel_kept": true, "same_duel_failed": false, "done_from_day": 56, "decision": 2598},
	{"base": "res://data/commissions/variants/draper_gown.tres", "kept": "res://data/commissions/variants/draper_gown_s1_paid.tres", "failed": "",
		"done_flag": "chain.widow.1", "kept_flag": "chain.widow.1", "same_duel_kept": true, "same_duel_failed": false, "done_from_day": 185, "decision": 3158},  # 120d2 — 문이 연계 첫 판의 표시(3150)
]

## 새 얼굴(결정 2260 · 2267): 상대 파일 이름 → {"first_tale": 그 상대가 처음 서는 연계의 첫 판 이야기 id, "gate": 그 상대의 꼬리 판이 requires_flags에 요구할 표시(first_tale과 같은 연계의 끝 표시), "decision"}. 079 C1b가 줄을 더한다.
const NEW_FACES := {
	"opponent_11": {"first_tale": "carnival_1", "gate": "knot.carnival", "decision": 2260},
	"opponent_12": {"first_tale": "town_gown_1", "gate": "knot.town_gown", "decision": 2365},
	"opponent_13": {"first_tale": "masterpiece_1", "gate": "knot.masterpiece", "decision": 2439},
	"opponent_14": {"first_tale": "relic_1", "gate": "knot.relic", "decision": 2514},
	"opponent_15": {"first_tale": "circuit_prudenza", "gate": "zanobi_met", "decision": 2807},
	"opponent_16": {"first_tale": "purse_nella", "gate": "diamante_met", "decision": 2849},
	"opponent_17": {"first_tale": "league_leandro", "gate": "lamberto_met", "decision": 2907},
	"opponent_18": {"first_tale": "ferry_1", "gate": "chain.ferry.1", "decision": 3038},
	"opponent_19": {"first_tale": "posted_nino", "gate": "gemma_met", "decision": 3257},
	"opponent_20": {"first_tale": "signs_modesto", "gate": "chimenti_met", "decision": 3303},
}

## 문 자리(결정 2271): 새 얼굴의 되풀이 묶음이 문이 선 손에게 이어받는 자리. before는 same_as의 같은 판 사본이고 excluded_flags에 문 하나뿐. `s2_same_duel`이 참이면 step_base도 same_as와 같은 판 사본이다(2821). `s2_end_split`({flag, path})이 있으면 장 끝 표시로 갈리는 둘째 S2 — step_base는 `excluded [flag]`, 둘째는 `requires [gate, flag]`, 목록에서 step_base 바로 뒤(2827). `act_gate`(막 문)가 있으면 before의 excluded는 [gate, act_gate]이고 막 문만 선 손에게 `act_copy`(`act_same_as`와 같은 판 · 같은 글, requires [act_gate] · excluded [gate])가 선다. `late_gate`(늦은 문)가 있으면 step_base 묶음(S0 · kept · failed)의 excluded에 late_gate가 들고 문과 늦은 문이 선 손에게 `late_copy`(step_base와 같은 판, 첫 문단이 다름, requires [gate, late_gate])가 선다. 둘 다 그 문 자리 묶음의 맨 끝(결정 2942 · 2943). `act3_gate`(3막 문 `story.act.3`)가 있으면 `act3_copy`는 step_base의 requires + [act3_gate]인 3막 사본(excluded 없음), `act3_same_duel`이 참이면 step_base와 같은 판이고 거짓이면 의뢰인 이름 · 그림만 같다. act_copy가 있는 줄은 `act3_alt`(`act3_alt_same_as`와 같은 판 · 같은 글, requires [act_gate, act3_gate] · excluded [gate])가 문 없는 3막 손에게 선다. 이 줄의 step_base · act_copy · late_copy · s2_end_split 사본의 excluded에는 act3_gate가 끝에 든다(결정 3263). `act3_end_split`({flag, path})이 있으면 act3_copy의 excluded는 [flag] 하나이고, 갈림 사본은 requires = act3_copy의 requires + [flag] · excluded 빔 · act3_copy와 같은 판에 첫 문단만 다르며 목록에서 act3_copy 바로 뒤다 — flag는 실제 일정의 장 끝 표시이고 그 장의 막은 act3_gate의 막 이하다(결정 3273).
const DOOR_SLOTS := [
	{"before": "res://data/commissions/variants/milliner_hold_pre_mask.tres", "same_as": "res://data/commissions/variants/milliner_hold.tres",
		"step_base": "res://data/commissions/variants/clara_mask.tres", "gate": "knot.carnival", "decision": 2271,
		"act_gate": "story.act.2", "act_copy": "res://data/commissions/variants/milliner_hold_s2_pre_mask.tres", "act_same_as": "res://data/commissions/variants/milliner_hold_s2.tres",
		"late_gate": "knot.inn", "late_copy": "res://data/commissions/variants/clara_mask_s2.tres",
		"act3_gate": "story.act.3", "act3_copy": "res://data/commissions/variants/clara_mask_s3.tres", "act3_same_duel": true,
		"act3_alt": "res://data/commissions/variants/milliner_hold_s3_pre_mask.tres", "act3_alt_same_as": "res://data/commissions/variants/milliner_hold_s3.tres"},
	{"before": "res://data/commissions/variants/first_blood_pre_gown.tres", "same_as": "res://data/commissions/first_blood.tres",
		"step_base": "res://data/commissions/variants/draper_gown.tres", "gate": "knot.town_gown", "decision": 2560},
	{"before": "res://data/commissions/variants/first_blood_usurer_pre_exam.tres", "same_as": "res://data/commissions/variants/first_blood_usurer.tres",
		"step_base": "res://data/commissions/variants/usurer_exam.tres", "gate": "knot.masterpiece", "decision": 2560,
			"act_gate": "story.act.2", "act_copy": "res://data/commissions/variants/first_blood_usurer_s2_pre_exam.tres", "act_same_as": "res://data/commissions/variants/first_blood_usurer_s2.tres",
			"act3_gate": "story.act.3", "act3_copy": "res://data/commissions/variants/usurer_exam_s3.tres", "act3_same_duel": true,
			"act3_alt": "res://data/commissions/variants/first_blood_usurer_s3_pre_exam.tres", "act3_alt_same_as": "res://data/commissions/variants/first_blood_usurer_s3.tres"},
	{"before": "res://data/commissions/variants/bet_head_pre_hand.tres", "same_as": "res://data/commissions/variants/bet_head.tres",
		"step_base": "res://data/commissions/variants/bet_hand.tres", "gate": "knot.relic", "decision": 2560},
	{"before": "res://data/commissions/variants/throw_match_pre_act2.tres", "same_as": "res://data/commissions/variants/throw_match_s1_late.tres",
		"step_base": "res://data/commissions/variants/throw_match_s2.tres", "gate": "story.act.2", "s2_same_duel": true, "decision": 2817,
			"act3_gate": "story.act.3", "act3_copy": "res://data/commissions/variants/throw_match_s3.tres", "act3_same_duel": false},
	{"before": "res://data/commissions/variants/throw_bet_pre_act2.tres", "same_as": "res://data/commissions/variants/throw_bet.tres",
		"step_base": "res://data/commissions/variants/throw_bet_s2.tres", "gate": "story.act.2", "s2_same_duel": true, "decision": 2817,
			"act3_gate": "story.act.3", "act3_copy": "res://data/commissions/variants/throw_bet_s3.tres", "act3_same_duel": true},
	{"before": "res://data/commissions/variants/milliner_hold_pre_act2.tres", "same_as": "res://data/commissions/variants/milliner_hold.tres",
		"step_base": "res://data/commissions/variants/milliner_hold_s2.tres", "gate": "story.act.2", "s2_same_duel": true, "decision": 2817,
			"act3_gate": "story.act.3", "act3_copy": "res://data/commissions/variants/milliner_hold_s3.tres", "act3_same_duel": true},
	{"before": "res://data/commissions/variants/draper_apron_pre_act2.tres", "same_as": "res://data/commissions/variants/draper_apron.tres",
		"step_base": "res://data/commissions/variants/draper_apron_s2.tres", "gate": "story.act.2", "s2_same_duel": true, "decision": 2826,
			"act3_gate": "story.act.3", "act3_copy": "res://data/commissions/variants/draper_apron_s3.tres", "act3_same_duel": true},
	{"before": "res://data/commissions/variants/legs_only_pre_act2.tres", "same_as": "res://data/commissions/variants/legs_only.tres",
		"step_base": "res://data/commissions/variants/legs_only_s2.tres", "gate": "story.act.2", "s2_same_duel": true, "decision": 2827,
		"s2_end_split": {"flag": "story.end.circuit.kept", "path": "res://data/commissions/variants/legs_only_s2_kept.tres"},
			"act3_gate": "story.act.3", "act3_copy": "res://data/commissions/variants/legs_only_s3.tres", "act3_same_duel": true,
			"act3_end_split": {"flag": "story.end.draft.kept", "path": "res://data/commissions/variants/legs_only_s3_kept.tres"}},
	{"before": "res://data/commissions/variants/first_blood_usurer_pre_act2.tres", "same_as": "res://data/commissions/variants/first_blood_usurer.tres",
		"step_base": "res://data/commissions/variants/first_blood_usurer_s2.tres", "gate": "story.act.2", "s2_same_duel": true, "decision": 2826,
			"act3_gate": "story.act.3", "act3_copy": "res://data/commissions/variants/first_blood_usurer_s3.tres", "act3_same_duel": true},
]

## 막간 꼬리 tail_b*가 서는 첫날(결정 2558) — 그 앞 칸은 tail_*.
const TAIL_B_FROM := 79

## 2막 꼬리 tail_c*가 서는 첫날(결정 2816) — 그 앞 칸은 tail_b*.
const TAIL_C_FROM := 99

## 2막 둘째 꼬리 tail_d*가 서는 첫날(결정 2973) — 그 앞 칸은 tail_c*.
const TAIL_D_FROM := 139

## 3막 꼬리 tail_e*가 서는 첫날(결정 3262) — 그 앞 칸은 tail_d*.
const TAIL_E_FROM := 250

## 매듭 뒤에 오르는 늦은 단(결정 2245). 단의 from_day는 after_tale의 from_day + 1이고, 앞 단과 고유 하나만 다르다.
## opponent_11은 1막에 늦은 단이 없고 2막 122일차에 첫 늦은 단(키는 상대 그대로 — 결정 2939). 한 상대의 둘째 늦은 단은 키 `<상대>_act2`와 `opponent` 칸(결정 2925). `after_chapter`(장 파일 경로)가 있는 줄은 `after_tale` 대신 그 장의 `min_day` + 1이 from_day다(결정 3108). opponent_10은 1막에 늦은 단이 없어 키가 상대 그대로. 궤적이 같은 날의 이야기 여럿이면 하나를 든다(opponent_02_act2 — bruno_yard 셋, 결정 3119). 연계 판의 늦은 단 둘째도 after_tale(opponent_08_act2 — ferry_3, 결정 3134). 연계 판의 늦은 단 셋째 · 넷째도 after_tale(opponent_12_act2 — widow_1, opponent_13_act2 — lastsheath_2, 결정 3146 · 3148).
const LATE_TIERS := {"opponent_01": {"tier": 8, "from_day": 38, "after_tale": "fathers_sword_4", "decision": 2245}, "opponent_02": {"tier": 8, "from_day": 53, "after_tale": "veteran_4", "decision": 2581}, "opponent_03": {"tier": 7, "from_day": 33, "after_tale": "dojo_4", "decision": 2582}, "opponent_05": {"tier": 7, "from_day": 75, "after_tale": "physician_3", "decision": 2621}, "opponent_06": {"tier": 7, "from_day": 57, "after_tale": "lace_4", "decision": 2595}, "opponent_07": {"tier": 7, "from_day": 67, "after_tale": "wedding_3", "decision": 2596}, "opponent_08": {"tier": 7, "from_day": 51, "after_tale": "lace_3", "decision": 2633, "ladder_max": 21}, "opponent_12": {"tier": 6, "from_day": 55, "after_tale": "town_gown_4", "decision": 2620, "ladder_max": 50}, "opponent_13": {"tier": 6, "from_day": 59, "after_tale": "masterpiece_3", "decision": 2608, "ladder_max": 58}, "opponent_14": {"tier": 6, "from_day": 79, "after_tale": "relic_4", "decision": 2609, "ladder_max": 74}, "opponent_01_act2": {"opponent": "opponent_01", "tier": 9, "from_day": 106, "after_tale": "letter_1", "decision": 2926}, "opponent_03_act2": {"opponent": "opponent_03", "tier": 8, "from_day": 115, "after_tale": "letter_2", "decision": 2927}, "opponent_11": {"tier": 6, "from_day": 122, "after_tale": "inn_3", "decision": 2938, "ladder_max": 34}, "opponent_07_act2": {"opponent": "opponent_07", "tier": 8, "from_day": 165, "after_chapter": "res://data/story/chapter_09.tres", "decision": 3109}, "opponent_10": {"tier": 4, "from_day": 165, "after_chapter": "res://data/story/chapter_09.tres", "decision": 3110, "ladder_max": 23}, "opponent_02_act2": {"opponent": "opponent_02", "tier": 9, "from_day": 189, "after_tale": "bruno_yard_kept", "decision": 3120}, "opponent_06_act2": {"opponent": "opponent_06", "tier": 8, "from_day": 206, "after_tale": "beatrice_show", "decision": 3121}, "opponent_08_act2": {"opponent": "opponent_08", "tier": 8, "from_day": 178, "after_tale": "ferry_3", "decision": 3135, "ladder_max": 21}, "opponent_12_act2": {"opponent": "opponent_12", "tier": 7, "from_day": 186, "after_tale": "widow_1", "decision": 3147, "ladder_max": 50}, "opponent_13_act2": {"opponent": "opponent_13", "tier": 7, "from_day": 202, "after_tale": "lastsheath_2", "decision": 3148, "ladder_max": 58}}
