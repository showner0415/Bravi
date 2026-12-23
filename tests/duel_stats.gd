extends SceneTree
## 봇이 결투를 여러 판 치르고 수를 낸다(창 없이). 게임 창에서 판을 끝까지 하며 세던 것을 대신한다.
## 실행: tests/run_duel_stats.ps1 [-Runs 20] [-Delay 0.25] [-Counter mid,same,thrust] [-Miss 0.1] [-Opponent res://...tres] [-Opening base,off,1,2,3] [-Bonus 0.15] [-Dive block|retreat] [-Bite 0.3]
## 빈틈(opening): base 상대 그대로 / off 늘 열린다 / 1·2·3 그 날의 확률(결정 408). bonus는 1·2·3에만 든다(결정 420).
## 봇: 고리의 칸을 막고(miss의 확률로 높이를 틀린다), 빈틈이 열리면 delay초 뒤에 받아치고, 무너지면 가운데 중단을 찌른다.
## 뛰어들기(dive): block 막는다 / retreat 막기를 떼고 물러선 뒤 헛침의 빈틈에 가운데 중단(결정 456). 뛰어들기에만 다르다.
## 받아치는 조준(counter): same 막은 칸 그대로 / mid 같은 방향 중단 / thrust 가운데 중단. arm 칼 든 팔 중단(칼 쪽 베기) / low 가운데 하단(찌르기) / head 가운데 상단(머리 찌르기) / hand 윗줄 칼 쪽 베기(모자 없으면 칼 든 손, 계획 056).
## 부위별 반격(effects): off 옛 규칙(효과를 벗긴다) / on 하루의 규칙(상대 데이터 그대로, 비었으면 data/part_effects.tres를 싣는다. 기본). nine이 참이면 가로만 줄을 건너뛴다(계획 R02b).
## 단(tier): --tier=1,3,last 화면의 "N단"(1부터, last 그 상대의 마지막 단). 줄의 상대 이름이 "opponent_01-t3"이 된다. 안 주면 줄이 옛 그대로다.
## 박자 봇(guard): --guard=hold|parry(안 주면 지금의 봇), parry는 모든 타격을 패리하려 하고 --jitter=<비율>이 누르는 때를 흔든다(어긋남 = 비율 x 기다린 시간 x -1~+1. 계획 042 결정 644). 준 줄에는 ",guard=..,jitter=.."가 붙는다.
## 의뢰(commission): --commission=<res 경로> 그 의뢰의 조건·모자·fit_opponent로 돈다(상대를 안 주면 의뢰의 상대 하나). --finisher=off 무너진 상대를 치지 않는 봇(계획 043 결정 662), --finisher=low 무너진 상대의 다리를 끝내는 봇(계획 046 결정 741), --finisher=top 윗줄 칼 쪽 베기로 끝내는 봇(모자 또는 칼 든 손, 계획 047 결정 760). 준 줄에는 ",commission=..,finisher=.."가 붙고, --commission이면 설정마다 "score," 줄이 하나 더 나오고, 조건에 지정 부위(TargetPartCondition)가 있으면 "parts," 줄도 하나 더 나온다(내 스침·유효타를 부위별로, 계획 046). 의뢰에 덧조건(modifiers)이 있으면 "modscore," 줄이 score 줄 뒤에 하나 더 나온다(본 조건 평균 · 덧조건 감점, R08a).
## 헛손질(bite): --bite=<확률> 속는 봇 — 헛손질마다 그 확률로 그 칸을 막는다(안 주면 속지 않는다). 준 줄에는 ",bite=.."가 붙고, 헛손질이 있는 상대는 "feint," 줄이 하나 더 나온다(계획 044 결정 677).
## 받아 주기(patient): --patient 조건의 게이지가 100이 될 때까지 받아치지 않는 봇, --finisher=arm 칼 든 팔 중단 / head 가운데 위(계획 048 결정 778). patient를 준 줄에는 ",patient"가 붙고, 받아 주기 의뢰에는 "hold," 줄이 하나 더 선다.
## 따라붙기(chase): --chase=<확률> 상대가 치고 빠진 빈틈마다 그 확률로 막기를 떼고 걸어 들어가 친다(안 주면 늘 따라붙는다, 1과 같다). 준 줄에는 ",chase=.."가 붙고, 빠지는 상대는 "withdraw," 줄이 하나 더 나온다(계획 045 결정 708).
## 맞받음(meet): --meet=off|start|mid 돌진의 창을 맞받는 봇(start 창의 시작, mid 창의 가운데, 안 주면 off — 옛 줄 그대로), --meet-jitter=<초> 그 시각 둘레 ± 고르게, --meet-follow 맞받은 뒤 같은 칸을 한 번 더 누르는 손(계획 058b 결정 1024). 준 줄에는 ",meet=mid,mjit=0.25"(와 ",mfollow")가 붙고, 맞받을 수 있는 상대는 "meet," 줄이 하나 더 나온다.
## 길(route): --route=hold,late,tight,close,inout 같은 설정을 길마다 한 번씩 돈다(받아치는 조준 안쪽 고리, 안 주면 옛 줄 그대로). 첫 토큰이 바탕이다. hold 정석 / late 물러서 늦게 돌아옴 / tight 물러서 바짝 돌아옴 / close 밀착에 붙어 있기 / inout 들락날락. 준 줄에는 ",route=.."가 붙고 "dist," 줄(late·tight는 "retreat," 줄도)이 서며, 토큰이 둘 이상이면 "versus," 줄이 바탕 대비를 낸다(계획 R06a 결정 1341~1347 · 1356).
## 흔들림(step-jitter): --step-jitter=<초> late·tight가 돌아오는 W의 시각에 여섯 칸 차례(난수 아님)로 더하는 어긋남. --retreat-on=all|pattern 물러설 공격(pattern은 걸음 있는 길·큰 공격만). --inout=E,L 들락날락의 들어감·나옴 게이지(기본 0.2,0.8).
## 져 주기(throw): --throw=ready|<초> 풀린 뒤에는 막지도 물러서지도 않고 타격 0.25초 앞에 가운데 중단을 눌러 공격 중에 맞는 봇. ready는 의뢰 게이지의 pending이 0이 된 뒤, 숫자는 그 초 뒤(결정 1345). 준 줄에는 ",throw=.."가 붙고 "throw," 줄이 선다.
## 버릇(계획 R05a): --habit-dive=block|retreat 물러서는 길(late·tight)이 버릇 반응의 뛰어들기에도 물러서는가(기본 block — 로렌초 뿌리는 늘 막는다), --shove=stay|step 밀치기의 예비 동작이 밀착이면 곧바로 한 칸 빠져 받는 손, --habits "habit," 줄(트리거별 반응 수 · 결과 · 반응 뒤 빈틈). 안 주면 줄이 옛 그대로다.
## 끌어내기(계획 R08d 결정 5043): --provoke=on|<조준> 본 조건 게이지가 찰 때까지 무너진 상대를 끝내지 않고, 조준 값이면 그때까지 받아치는 조준도 그것으로 바꾼다. 안 주면 줄이 옛 그대로다. 준 줄에는 ",provoke=.."가 붙는다.
## 늦게 붙기(계획 R09f 결정 5178): --close-at=<자세 칸> 교전에서 상대 자세가 그 칸 이하일 때만 밀착으로 들어가 머문다(--route와 함께 못 씀). 준 줄에는 ",closeat=.."가 붙고 "dist," 줄이 선다.
## 뜻대로(계획 R13d 결정 5423 · 5424): --big-finish 큰 칼질(버릇 포함)을 장기로 센다(",bigfinish") · --add-intent only:<부위>|spread:<n>|big 의뢰 사본에 뜻을 얹는다(",addintent=..") · --counter spread 받아치기마다 팔 → 아랫줄 → 윗줄. 뜻이 있는 의뢰는 "intent," 줄이 하나 더 난다. 안 주면 줄이 옛 그대로다.
## 첫 닿음(계획 R13f 결정 5435): 첫 피에 first_touch_parts 칸이 있는 의뢰는 "touch," 줄이 하나 더 난다(칸이 없으면 줄이 옛 그대로). R13k 5521: --add-touch=<부위 번호,..> 첫 피 사본에 칸을 얹는다(",addtouch=..") · --moments "moment," 줄(정산의 한마디 열쇠별 수).
## 아는 손(계획 R12b 결정 5387): --sig-finish 무너뜨리는 스침은 장기 패턴 안에서만 넣는다. 안 주면 줄이 옛 그대로다. 준 줄에는 ",sigfinish"가 붙는다.
## 밀착 마무리(계획 R09d 결정 5141): --close-finish 무너지면 밀착이 아닐 때 마무리 전에 W 한 번, --finish-react=<초> 마무리와 그 앞 걸음 앞에 문마다 사람 반응 몫을 기다린다. 안 주면 줄이 옛 그대로다. 준 줄에는 ",closefinish" ",finishreact=.."가 붙는다.
## 무장 해제(disarm): -Counter disarm(받아넘긴 틈이 열렸고 손까지 여유 0.5초 이상이면 손) / disarm_naive(모든 열린 패리에 손) / disarm_low(읽는 손 + 패리 아닌 빈틈은 다리). 무장 해제 조건이 있는 의뢰는 "disarm," 줄이 하나 더 선다(계획 R04 결정 1463).
## 관중 앞에서(계획 R09e 결정 5150): --lunge=mid 또는 high 방심한 상대에게 런지(duel_bots의 lunge 손), --provoke=bighead 게이지가 찰 때까지 머리가 열린 빈틈에만 가운데 상단으로 받아친다. 관중 앞에서 의뢰는 "flourish," 줄이 하나 더 선다. 안 주면 줄이 옛 그대로다.
## 덤 주문(계획 R10d 결정 5282): --extra 의뢰의 덤 주문을 맡은 사본(with_extra_order)으로 돈다 — 덤의 덧조건이 "modscore," 줄로 선다. 준 줄에는 ",extra"가 붙는다. 덤 칸이 없는 의뢰면 "stat,<경로>,덤 주문 없음"을 찍고 끝낸다. 안 주면 줄이 옛 그대로다.
## 줄: "stat,<상대>,<9칸|가로만>,<counter>,..." 하나가 설정 하나. 판정이 아니라 견줄 수다(통과 기준은 줄이 다 나오는 것뿐).

const DT := preload("res://scripts/duel/duel_types.gd")
const Bot := preload("res://tests/duel_bots.gd")
const Summary := preload("res://scripts/duel/duel_summary.gd")

const RULES_PATH := "res://data/duel_rules.tres"
const EFFECTS_PATH := "res://data/part_effects.tres"
const WEAPON_PATH := "res://data/weapons/rapier.tres"
const OPPONENT_DIR := "res://data/opponents"
const DELTA := 1.0 / 60.0
## 제한 시간이 끝내지 못한 판을 끊는다.
const HARD_STOP := 400.0
## 계획 R06a: 길 토큰, tight가 타격 뒤 0.05초에 걸음이 끝나게 하는 앞섬, 흔들림의 여섯 칸 차례(난수 아님), 져 주기의 앞섬. 임시 값이다.
const ROUTE_TOKENS := ["hold", "late", "tight", "close", "inout"]
const TIGHT_LEAD := 0.05
const STEP_CYCLE := [-1.0, 0.2, -0.6, 1.0, -0.2, 0.6]
const THROW_LEAD := 0.25
## 무장 해제 봇이 읽는 여유의 바닥(계획 R04 결정 1470 — DisarmCondition.min_margin의 기본과 같다).
const DISARM_FLOOR := 0.5
## "우세"(빠름)와 "안전 우세"(덜 맞음)의 문턱. 도구는 표시만 하고 고칠지는 판이 정한다(결정 1347 · 1356, 임시).
const DOMINANT_LENGTH := 0.80
const TIMEUP_SLACK := 0.10
const SAFE_LENGTH := 1.00
const SAFE_HITS := 0.50

## 의뢰를 줬을 때만 쓰인다. _play가 판마다 채우고 설정마다 비운다.
## 본 조건만(덧조건은 _commission.evaluate가 셈한다 — R08a 결정 5008). 조건의 종류 찾기 · 그 조건만의 셈은 이쪽을 본다.
var _conditions: Array[CommissionCondition] = []
var _commission: Commission = null
var _has_hat := false
var _finisher_on := true
var _finisher_low := false
var _finisher_top := false
var _finisher_arm := false
var _finisher_head := false
## 받는 마디를 참는 봇(계획 048 결정 778): 조건의 게이지가 100이 되기 전에는 받아치지 않는다.
var _patient := false
## 끌어내기(계획 R08d 결정 5043): 비지 않으면 본 조건 게이지가 찰 때까지 무너진 상대를 끝내지 않는다.
var _provoke := ""
## 밀착 마무리(계획 R09d 결정 5141): 무너진 상대 앞에서 먼저 한 걸음 붙기 · 사람 반응 몫(문마다 초).
var _close_finish := false
var _sig_finish := false
var _finish_react := 0.0
## 선입력(계획 R11x 결정 5325): --early 미리 누르는 초 · --no-buffer 규칙 사본의 선입력 시간을 0으로 · --add-close 의뢰 사본에 밀착 마무리 문을 더함. 하나도 없으면 줄이 옛 그대로.
var _early := 0.0
var _no_buffer := false
var _add_close := false
## 뜻대로(계획 R13d 결정 5423 · 5424): --big-finish 큰 칼질(버릇 포함)을 장기로 셈 · --add-intent only:<부위>|spread:<n>|big 의뢰 사본에 뜻을 얹음 · intent 줄은 칸이 있는 의뢰에만. 안 주면 줄이 옛 그대로.
var _big_finish := false
var _add_intent := ""
var _spread_i := 0
var _int_runs := 0
var _int_kept := 0
var _int_kept_tip := 0
var _int_score_kept := 0
var _int_score_all := 0
## 첫 닿음(R13f 결정 5435): 첫 피에 first_touch_parts 칸이 있으면 "touch," 줄이 하나 더 난다. 판마다 셈.
var _ft_runs := 0
var _ft_on := 0
var _ft_first_try := 0
var _ft_missed := 0
var _ft_full := 0
var _ft_score_sum := 0
## R13k 결정 5521: --add-touch=<부위 번호,..> 첫 피 사본에 첫 닿음 칸을 얹음 · --moments 정산의 한마디 열쇠별 서는 수. 안 주면 줄이 옛 그대로.
var _add_touch := ""
var _moments := false
var _mom_runs := 0
var _mom_fired: Dictionary = {}
var _mom_holds: Dictionary = {}
var _mom_none := 0
var _buf_counts: Dictionary = {}
var _buf_attacks := 0
var _buf_rash := 0
var _buf_runs := 0
## 늦게 붙기(계획 R09f 결정 5178): 0보다 크면 교전에서 상대 자세가 이 칸 이하일 때만 밀착으로 들어가 머문다.
var _close_at := 0
## 관중 앞에서(계획 R09e 결정 5150): 런지 높이(Height 값, 음수면 안 쓴다)와 박수 판 합 넷.
var _lunge_height := -1
var _flo_reached := 0
var _flo_time_sum := 0.0
var _flo_kind_sum: Array[int] = [0, 0, 0]
var _flo_over_sum := 0
var _flo_all_sum: Array[int] = [0, 0, 0, 0, 0, 0, 0, 0, 0]
var _flo_off_sum := 0
## 송곳 가림(계획 053 결정 837): last면 받아치는 조준이 막은 타격의 칸 그대로(counter를 덮는다), spike는 가림을 읽지 않을 확률.
var _aim_last := false
var _spike := 0.0
## 맞받음(계획 058b 결정 1024): off가 아니면 봇이 meet_fn을 가진다. 흔들림은 맞받을 수 있는 예비에서만 뽑는다.
var _meet_mode := "off"
var _meet_jitter := 0.0
var _meet_follow := false
## 사람의 표에 없는 부위를 가운데로 친다는 INFO를 한 번만 낸다(결정 1023).
var _table_noted := false
## 받아 주기 의뢰의 판 합: 받아냄을 채운 판, 채운 시각의 합, 먼저 댄 칼의 합(계획 048). 설정마다 비운다.
var _hold_reached := 0
var _hold_time_sum := 0.0
var _hold_early_sum := 0
var _scores: Array[int] = []
var _topples: Array[int] = []
## 덧조건이 있는 의뢰의 modscore 줄 몫: 본 조건 점수의 합, 감점의 합, 감점이 든 판 수. 설정마다 비운다.
var _mod_base_sum := 0
var _mod_cut_sum := 0
var _mod_cut_runs := 0
## 덧조건이 둘 이상일 때만: 덧조건마다 감점 > 0인 판 수(R09f 5178).
var _mod_each_runs: Array[int] = []
## 헛손질이 낀 패턴의 수와 그 가운데 속은 수(계획 044 결정 677). 설정마다 비운다.
var _feint_patterns := 0
var _bitten_patterns := 0
## 지정 부위 의뢰의 부위별 내 스침·유효타(판 합)와 지정 부위 밖 스침이 난 판의 수(계획 046 결정 741). 설정마다 비운다.
var _part_grazes: Array[int] = [0, 0, 0, 0, 0, 0]
var _part_hits: Array[int] = [0, 0, 0, 0, 0, 0]
var _off_target_runs := 0
## 계획 R06a의 길 축. _play가 읽는 지금의 길(빈 값이면 옛 봇 그대로)과 인자.
var _route := ""
var _step_jitter := 0.0
var _retreat_pattern := false
var _inout_enter := 0.2
var _inout_leave := 0.8
var _throw_arg := ""
## 계획 R05a 결정 1493: 새 인자를 안 준 판은 아래 셋이 늘 꺼져 있어 한 줄도 다르게 돌지 않는다.
var _habit_dive_retreat := false
var _shove_step := false
var _habits_on := false
var _hab: Dictionary = {}
var _throw_cond: ThrowUndetectedCondition = null
## 계획 061 D1: 제한 시간만 바꾼 규칙의 사본(안 주면 null — 판은 load 그대로)과 받은 글자(꼬리표에 그대로 얹는다).
var _limit_rules: DuelRules = null
var _limit_text := ""
## 무장 해제 의뢰의 판 합(계획 R04 결정 1463). 설정마다 비운다. 빈 채로면 "disarm," 줄이 서지 않는다.
var _dis: Dictionary = {}
## 이번 판의 풀림 상태(_play가 판마다 새로 만든다)와 설정 하나의 판별 합계(설정마다 비운다).
var _throw_state: Dictionary = {}
var _acc: Dictionary = {}
var _throw_rows: Array[Dictionary] = []


func _initialize() -> void:
	var runs := 20
	var delay := 0.25
	var miss := 0.0
	var counters: PackedStringArray = ["mid"]
	var paths: PackedStringArray = []
	var openings: PackedStringArray = ["base"]
	var bonus := 0.0
	var dive := "block"
	var effects_list: PackedStringArray = ["on"]
	var nine_only := false
	# 빈 칸 하나는 "단을 안 낀다"(옛 줄 그대로).
	var tiers: PackedStringArray = [""]
	# 안 주면 줄 꼴이 옛 그대로다.
	var guard_mode := ""
	var jitter := 0.0
	# 안 주면 줄 꼴이 옛 그대로다(계획 043).
	var commission_path := ""
	var finisher_arg := ""
	var extra_arg := false
	# 안 주면(-1) 줄 꼴이 옛 그대로다(계획 044 결정 677).
	var bite := -1.0
	# 안 주면(-1) 줄 꼴이 옛 그대로다(계획 045 결정 708).
	var chase := -1.0
	# 안 주면 줄 꼴이 옛 그대로다(계획 048 결정 778).
	var patient := false
	# 빈 칸 하나는 "길 축을 안 낀다"(옛 줄 그대로, 계획 R06a 결정 1341).
	var routes: PackedStringArray = [""]
	var retreat_on := "all"
	for arg in OS.get_cmdline_user_args():
		if arg.begins_with("--runs="):
			runs = int(arg.trim_prefix("--runs="))
		elif arg.begins_with("--delay="):
			delay = float(arg.trim_prefix("--delay="))
		elif arg.begins_with("--miss="):
			miss = float(arg.trim_prefix("--miss="))
		elif arg.begins_with("--counter="):
			counters = arg.trim_prefix("--counter=").split(",", false)
		elif arg.begins_with("--opening="):
			openings = arg.trim_prefix("--opening=").split(",", false)
		elif arg.begins_with("--bonus="):
			bonus = float(arg.trim_prefix("--bonus="))
		elif arg.begins_with("--dive="):
			dive = arg.trim_prefix("--dive=")
		elif arg.begins_with("--effects="):
			effects_list = arg.trim_prefix("--effects=").split(",", false)
		elif arg.begins_with("--tier="):
			tiers = arg.trim_prefix("--tier=").split(",", false)
		elif arg.begins_with("--guard="):
			guard_mode = arg.trim_prefix("--guard=")
		elif arg.begins_with("--jitter="):
			jitter = float(arg.trim_prefix("--jitter="))
		elif arg.begins_with("--commission="):
			commission_path = arg.trim_prefix("--commission=")
		elif arg.begins_with("--bite="):
			bite = float(arg.trim_prefix("--bite="))
		elif arg.begins_with("--chase="):
			chase = float(arg.trim_prefix("--chase="))
		elif arg.begins_with("--finisher="):
			finisher_arg = arg.trim_prefix("--finisher=")
		elif arg == "--extra":
			extra_arg = true
		elif arg == "--patient":
			patient = true
		elif arg.begins_with("--aim="):
			_aim_last = arg.trim_prefix("--aim=") == "last"
		elif arg.begins_with("--spike="):
			_spike = float(arg.trim_prefix("--spike="))
		elif arg.begins_with("--meet="):
			_meet_mode = arg.trim_prefix("--meet=")
		elif arg.begins_with("--meet-jitter="):
			_meet_jitter = float(arg.trim_prefix("--meet-jitter="))
		elif arg == "--meet-follow":
			_meet_follow = true
		elif arg.begins_with("--route="):
			routes = arg.trim_prefix("--route=").split(",", false)
		elif arg.begins_with("--step-jitter="):
			_step_jitter = float(arg.trim_prefix("--step-jitter="))
		elif arg.begins_with("--retreat-on="):
			retreat_on = arg.trim_prefix("--retreat-on=")
		elif arg.begins_with("--inout="):
			var pair := arg.trim_prefix("--inout=").split(",", false)
			if pair.size() == 2:
				_inout_enter = float(pair[0])
				_inout_leave = float(pair[1])
		elif arg.begins_with("--habit-dive="):
			_habit_dive_retreat = arg.trim_prefix("--habit-dive=") == "retreat"
		elif arg.begins_with("--shove="):
			_shove_step = arg.trim_prefix("--shove=") == "step"
		elif arg == "--habits":
			_habits_on = true
		elif arg.begins_with("--provoke="):
			_provoke = arg.trim_prefix("--provoke=")
			if not _provoke in ["on", "same", "mid", "thrust", "arm", "low", "head", "hand", "bighead", "recipe"]:
				print("stat,%s,모르는 끌어내기 조준" % _provoke)
				quit(1)
				return
		elif arg.begins_with("--lunge="):
			var lunge_text := arg.trim_prefix("--lunge=")
			if lunge_text == "mid":
				_lunge_height = DT.Height.MID
			elif lunge_text == "high":
				_lunge_height = DT.Height.HIGH
			else:
				print("stat,%s,모르는 런지 높이" % lunge_text)
		elif arg == "--close-finish":
			_close_finish = true
		elif arg == "--sig-finish":
			_sig_finish = true
		elif arg.begins_with("--finish-react="):
			var react_text := arg.trim_prefix("--finish-react=")
			if not react_text.is_valid_float() or react_text.to_float() <= 0.0:
				print("stat,%s,모르는 값" % react_text)
				quit(1)
				return
			_finish_react = react_text.to_float()
		elif arg.begins_with("--early="):
			var early_text := arg.trim_prefix("--early=")
			if not early_text.is_valid_float() or early_text.to_float() <= 0.0:
				print("stat,%s,모르는 값" % early_text)
				quit(1)
				return
			_early = early_text.to_float()
		elif arg == "--no-buffer":
			_no_buffer = true
		elif arg == "--add-close":
			_add_close = true
		elif arg == "--big-finish":
			_big_finish = true
		elif arg.begins_with("--add-intent="):
			_add_intent = arg.trim_prefix("--add-intent=")
		elif arg.begins_with("--add-touch="):
			_add_touch = arg.trim_prefix("--add-touch=")
		elif arg == "--moments":
			_moments = true
		elif arg.begins_with("--close-at="):
			var at_text := arg.trim_prefix("--close-at=")
			if not at_text.is_valid_int() or at_text.to_int() <= 0:
				print("stat,%s,모르는 값" % at_text)
				quit(1)
				return
			_close_at = at_text.to_int()
		elif arg.begins_with("--throw="):
			_throw_arg = arg.trim_prefix("--throw=")
		elif arg.begins_with("--time-limit="):
			_limit_text = arg.trim_prefix("--time-limit=")
		elif arg == "--nine":
			nine_only = true
		elif arg.begins_with("--opponent="):
			paths.append(arg.trim_prefix("--opponent="))
	var commission: Commission = null
	if commission_path != "":
		commission = load(commission_path) as Commission
		if commission == null or commission.opponent == null:
			print("stat,%s,읽지 못함" % commission_path)
			quit(1)
			return
		if extra_arg:
			if commission.extra_order == null or commission.extra_order.modifier == null:
				print("stat,%s,덤 주문 없음" % commission_path)
				quit(1)
				return
			commission = commission.with_extra_order()
		if _add_close:
			var closed := commission.duplicate(false) as Commission
			var closed_mods: Array[CommissionCondition] = []
			closed_mods.append_array(commission.modifiers)
			var close_cond := CloseFinishCondition.new()
			close_cond.miss_penalty = 30
			closed_mods.append(close_cond)
			closed.modifiers = closed_mods
			commission = closed
		if _add_intent != "":
			var intent := _parse_intent(_add_intent)
			if intent == null:
				print("stat,%s,모르는 뜻" % _add_intent)
				quit(1)
				return
			var intended := commission.duplicate(false) as Commission
			intended.intent = intent
			commission = intended
		if _add_touch != "":
			var base_cond: FirstBloodCondition = null
			if not commission.conditions.is_empty():
				base_cond = commission.conditions[0] as FirstBloodCondition
			if base_cond == null:
				print("stat,%s,첫 피가 아님" % _add_touch)
				quit(1)
				return
			var touch_parts: Array[DT.Part] = []
			for part_text in _add_touch.split(","):
				if not part_text.is_valid_int():
					print("stat,%s,모르는 부위" % _add_touch)
					quit(1)
					return
				touch_parts.append(part_text.to_int() as DT.Part)
			var touch_cond_copy := base_cond.duplicate() as FirstBloodCondition
			touch_cond_copy.first_touch_parts = touch_parts
			var touched := commission.duplicate(false) as Commission
			var touched_conds: Array[CommissionCondition] = []
			touched_conds.append_array(commission.conditions)
			touched_conds[0] = touch_cond_copy
			touched.conditions = touched_conds
			commission = touched
		_conditions.assign(commission.conditions)
		_commission = commission
		_has_hat = commission.opponent_wears_hat
		if paths.is_empty():
			paths.append(commission.opponent.resource_path)
	_finisher_on = finisher_arg != "off"
	_finisher_low = finisher_arg == "low"
	_finisher_top = finisher_arg == "top"
	_finisher_arm = finisher_arg == "arm"
	_finisher_head = finisher_arg == "head"
	_patient = patient
	if routes.is_empty():
		routes = [""]
	if _close_at > 0 and routes != PackedStringArray([""]):
		push_error("--close-at과 --route는 둘 다 in_out을 써서 함께 줄 수 없다")
		quit(1)
		return
	for route_token in routes:
		if route_token != "" and not ROUTE_TOKENS.has(route_token):
			print("stat,%s,모르는 길" % route_token)
			quit(1)
			return
	if retreat_on != "all" and retreat_on != "pattern":
		print("stat,%s,모르는 물러섬 대상" % retreat_on)
		quit(1)
		return
	_retreat_pattern = retreat_on == "pattern"
	if _limit_text != "":
		if not _limit_text.is_valid_float() or float(_limit_text) < 30.0 or float(_limit_text) > 180.0:
			print("stat,%s,제한 시간이 30~180초가 아님" % _limit_text)
			quit(1)
			return
		_limit_rules = (load(RULES_PATH) as DuelRules).duplicate() as DuelRules
		_limit_rules.time_limit = float(_limit_text)
	if _no_buffer:
		if _limit_rules == null:
			_limit_rules = (load(RULES_PATH) as DuelRules).duplicate() as DuelRules
		_limit_rules.input_buffer_time = 0.0
	if _throw_arg != "":
		for condition in _conditions:
			if condition is ThrowUndetectedCondition:
				_throw_cond = condition as ThrowUndetectedCondition
		if (_throw_arg == "ready" and _throw_cond == null) or (_throw_arg != "ready" and not _throw_arg.is_valid_float()):
			print("stat,%s,져 주기를 풀 수 없음" % _throw_arg)
			quit(1)
			return
	if paths.is_empty():
		var files := Array(DirAccess.get_files_at(OPPONENT_DIR))
		files.sort()
		for file: String in files:
			var found := OPPONENT_DIR.path_join(file.trim_suffix(".remap"))
			# 폴더에는 상대의 그림 데이터(*_art.tres)도 있어 OpponentData만 담는다.
			if found.ends_with(".tres") and load(found) is OpponentData:
				paths.append(found)
	# 덤은 날 숫자 갈래에서만 든다: _chance와 _play는 덤 없는 규칙이라 확률을 두 번 세지 않는다(결정 420).
	var bonus_rules := (load(RULES_PATH) as DuelRules).duplicate() as DuelRules
	bonus_rules.opening_chance_bonus = bonus
	var lines := 0
	var effects_data := load(EFFECTS_PATH) as PartEffectData
	for path in paths:
		var original := load(path) as OpponentData
		if original == null:
			print("stat,%s,읽지 못함" % path)
			continue
		for token in tiers:
			var opponent := original
			var name_tag := path.get_file().get_basename()
			if token != "":
				# 단은 화면의 "N단"(1부터). at_tier는 0부터라 하나 뺀다. 이름은 사본이 아니라 원본의 경로에서 잡는다.
				var count := original.tier_count()
				var number := count if token == "last" else clampi(int(token), 1, count)
				opponent = original.at_tier(number - 1)
				name_tag += "-t%d" % number
			var guard_tag: String = "" if guard_mode == "" and jitter == 0.0 else ",guard=%s,jitter=%.2f" % ["hold" if guard_mode == "" else guard_mode, jitter]
			var comm_tag := ""
			if commission_path != "" or finisher_arg != "":
				comm_tag = ",commission=%s,finisher=%s" % [commission_path.get_file().get_basename() if commission_path != "" else "none", "low" if _finisher_low else ("top" if _finisher_top else ("arm" if _finisher_arm else ("head" if _finisher_head else ("on" if _finisher_on else "off"))))]
				if extra_arg:
					comm_tag += ",extra"
				guard_tag += comm_tag
			if bite >= 0.0:
				guard_tag += ",bite=%.2f" % bite
			if chase >= 0.0:
				guard_tag += ",chase=%.2f" % chase
			if _patient:
				guard_tag += ",patient"
			if _provoke != "":
				guard_tag += ",provoke=%s" % _provoke
			if _lunge_height >= 0:
				guard_tag += ",lunge=%s" % ("high" if _lunge_height == DT.Height.HIGH else "mid")
			if _close_finish:
				guard_tag += ",closefinish"
			if _sig_finish:
				guard_tag += ",sigfinish"
			if _big_finish:
				guard_tag += ",bigfinish"
			if _add_intent != "":
				guard_tag += ",addintent=%s" % _add_intent.replace(":", "")
			if _add_touch != "":
				guard_tag += ",addtouch=%s" % _add_touch.replace(",", "")
			if _finish_react > 0.0:
				guard_tag += ",finishreact=%.2f" % _finish_react
			if _early > 0.0:
				guard_tag += ",early=%.2f" % _early
			if _no_buffer:
				guard_tag += ",nobuffer"
			if _add_close:
				guard_tag += ",addclose"
			if _close_at > 0:
				guard_tag += ",closeat=%d" % _close_at
			if _aim_last:
				guard_tag += ",aim=last"
			if _spike > 0.0:
				guard_tag += ",spike=%.2f" % _spike
			if _meet_mode != "off":
				guard_tag += ",meet=%s,mjit=%.2f" % [_meet_mode, _meet_jitter]
			if _meet_follow:
				guard_tag += ",mfollow"
			if _habit_dive_retreat:
				guard_tag += ",habit-dive=retreat"
			if _shove_step:
				guard_tag += ",shove=step"
			var variants: Array = [["9칸", opponent]] if DuelHud.uses_heights(opponent) else []
			if not nine_only or variants.is_empty():
				variants.append(["가로만", opponent.flat()])
			for variant: Array in variants:
				for opening in openings:
					var played := _with_opening(variant[1], opening, bonus_rules)
					if commission != null:
						played = commission.fit_opponent(played)
					var label := "%s(%.3f)" % [opening, _chance(played)]
					for effect in effects_list:
						var with_effects := played.with_part_effects(null) if effect != "on" else (played if played.part_effects != null else played.with_part_effects(effects_data))
						for counter in counters:
							var versus_rows: Array[Dictionary] = []
							for route in routes:
								_route = route
								var summaries: Array = []
								_scores.clear()
								_topples.clear()
								_mod_base_sum = 0
								_mod_cut_sum = 0
								_mod_cut_runs = 0
								_mod_each_runs.clear()
								_part_grazes.fill(0)
								_part_hits.fill(0)
								_off_target_runs = 0
								_int_runs = 0
								_int_kept = 0
								_int_kept_tip = 0
								_int_score_kept = 0
								_int_score_all = 0
								_ft_runs = 0
								_ft_on = 0
								_ft_first_try = 0
								_ft_missed = 0
								_ft_full = 0
								_ft_score_sum = 0
								_mom_runs = 0
								_mom_fired = {}
								_mom_holds = {}
								_mom_none = 0
								_feint_patterns = 0
								_bitten_patterns = 0
								_hold_reached = 0
								_hold_time_sum = 0.0
								_hold_early_sum = 0
								_flo_reached = 0
								_flo_time_sum = 0.0
								_flo_kind_sum = [0, 0, 0]
								_flo_over_sum = 0
								_flo_all_sum = [0, 0, 0, 0, 0, 0, 0, 0, 0]
								_flo_off_sum = 0
								_buf_counts = {}
								_buf_attacks = 0
								_buf_rash = 0
								_buf_runs = 0
								_dis = {}
								_acc = _new_acc()
								_hab = _new_hab()
								_throw_rows.clear()
								for i in runs:
									summaries.append(_play(with_effects, i + 1, delay, miss, counter, dive, guard_mode, jitter, bite, chase))
								var merged := Summary.merge(summaries)
								var tail_tag := _route_tag(route) + _throw_tag() + ("" if _limit_text == "" else ",limit=%s" % _limit_text)
								_print(name_tag, variant[0], label, counter, delay, miss, merged, "새" if effect == "on" else "옛", guard_tag + tail_tag)
								if _early > 0.0 or _no_buffer:
									_print_buffer(name_tag, variant[0], label, guard_tag + tail_tag)
								lines += 1
								if commission != null:
									_print_score(name_tag, variant[0], label, miss, comm_tag + tail_tag)
									_print_modscore(name_tag, variant[0], label, miss, comm_tag + tail_tag)
									_print_parts(name_tag, variant[0], label, miss, comm_tag + tail_tag, counter)
									_print_hold(name_tag, variant[0], label, miss, comm_tag + tail_tag)
									_print_flourish(name_tag, variant[0], label, miss, comm_tag + tail_tag)
									_print_disarm(name_tag, variant[0], label, comm_tag + tail_tag)
									_print_intent(name_tag, variant[0], label, comm_tag + tail_tag)
									_print_touch(name_tag, variant[0], label, comm_tag + tail_tag)
									if _moments:
										_print_moments(name_tag, variant[0], label, comm_tag + tail_tag)
								_print_route_lines(name_tag, variant[0], label, guard_tag + tail_tag, runs)
								if _habits_on:
									_print_habits(name_tag, variant[0], label, guard_tag + tail_tag, runs)
								if route != "":
									versus_rows.append(_versus_row(route, runs, merged))
							_print_versus(name_tag, variant[0], label, counter, guard_tag + _throw_tag(), versus_rows)
	print("DUEL STATS OK %d" % lines)
	quit(0)


func _play(opponent: OpponentData, seed_value: int, delay: float, miss: float, counter: String, dive: String, guard_mode: String, jitter: float, bite := -1.0, chase := -1.0) -> Dictionary:
	var rng := RandomNumberGenerator.new()
	rng.seed = seed_value
	# 봇의 실수는 판의 난수와 따로 뽑는다(판의 차례를 건드리지 않게).
	var hand := RandomNumberGenerator.new()
	hand.seed = 1000 + seed_value
	# 박자 봇의 흔들림은 손 난수와도 따로 뽑는다(안 준 판의 차례를 건드리지 않게).
	var beat := RandomNumberGenerator.new()
	beat.seed = 2000 + seed_value
	_spread_i = 0
	var core := DuelCore.new()
	var rules: DuelRules = _limit_rules if _limit_rules != null else (load(RULES_PATH) as DuelRules)
	core.setup(rules, load(WEAPON_PATH), opponent, rng, _conditions, _has_hat)
	var guard := func(atk: AttackData, _index: int) -> StringName:
		if dive == "retreat" and atk.dive:
			return &"retreat"
		if guard_mode == "parry":
			return &"parry"
		# 읽는 손(계획 078 결정 2130): 휩쓸기는 쥐고 이어 베기는 박마다 패리한다.
		if guard_mode == "read":
			return &"hold" if core.brain.is_sweep() else &"parry"
		return &"wrong_height" if hand.randf() < miss else &"hold"
	var aim := func(ev: Dictionary) -> Variant:
		if float(ev["recovery"]) <= 0.0:
			return null
		# 받는 마디를 참는다: 조건의 게이지가 다 차기 전에는 받아치지 않는다(결정 778).
		if _patient and not _meter_full(core.record):
			return null
		var atk := ev["attack"] as AttackData
		var height := int(ev.get("height", -1))
		if _aim_last:
			return [atk.direction, height if height >= 0 else DT.Height.MID]
		var aim_counter := counter
		# 끌어내기(결정 5043): 조건의 게이지가 찰 때까지만 이 조준으로 받아친다.
		if _provoke == "recipe":
			# R09i 5219: 아직 안 찬 그 판의 재주를 노린다(머리가 열린 빈틈이면 머리, 아니면 부위). recipe가 비면 on과 같다.
			if not _meter_full(core.record):
				var picked := _recipe_aim(core)
				if picked != "on":
					aim_counter = picked
		elif _provoke != "" and _provoke != "on" and not _meter_full(core.record):
			aim_counter = _provoke
		match aim_counter:
			"bighead":
				return [DT.Direction.CENTER, DT.Height.HIGH] if core.head_open_at(core.time) else null
			"same":
				return [atk.direction, height if height >= 0 else DT.Height.MID]
			"arm":
				return [_direction_of(opponent, DT.Part.SWORD_ARM), DT.Height.MID]
			"low":
				return [DT.Direction.CENTER, DT.Height.LOW]
			"head":
				return [DT.Direction.CENTER, DT.Height.HIGH]
			"hand":
				return [opponent.sword_side, DT.Height.HIGH]
			"spread":
				# 뜻대로 ②(R13d): 받아칠 때마다 칼 든 팔 → 가운데 아랫줄 → 칼 쪽 윗줄을 돌아 서로 다른 부위를 스친다.
				var spread_aims: Array = [[_direction_of(opponent, DT.Part.SWORD_ARM), DT.Height.MID], [DT.Direction.CENTER, DT.Height.LOW], [opponent.sword_side, DT.Height.HIGH]]
				_spread_i += 1
				return spread_aims[(_spread_i - 1) % 3]
			"thrust":
				return [DT.Direction.CENTER, DT.Height.MID]
			"disarm", "disarm_naive", "disarm_low":
				return _disarm_aim(core, opponent, ev, counter)
		return [atk.direction, DT.Height.MID]
	var cfg := {
		"guard_fn": guard, "step_fn": guard, "counter_fn": aim, "counter_delay": delay,
		"finisher": [DT.Direction.CENTER, DT.Height.MID], "want_distance": DT.Distance.ENGAGE,
	}
	if _provoke != "":
		cfg["finish_gate"] = func() -> bool: return _meter_full(core.record)
	if _lunge_height >= 0:
		cfg["lunge"] = {"height": _lunge_height}
	if _close_finish:
		cfg["close_finish"] = true
	if _sig_finish:
		cfg["signature_finish"] = true
	if _big_finish:
		cfg["signature_finish"] = true
		cfg["big_finish"] = true
	if _finish_react > 0.0:
		cfg["finish_react"] = _finish_react
	if _early > 0.0:
		cfg["early_press"] = _early
	if _close_at > 0:
		cfg["in_out"] = {"enter": 1.0, "leave": 2.0, "posture": _close_at}
	if not _finisher_on:
		cfg.erase("finisher")
	elif _finisher_low:
		cfg["finisher"] = [DT.Direction.CENTER, DT.Height.LOW]
	elif _finisher_top:
		# 윗줄의 칼 쪽 베기: 모자를 쓴 상대면 모자, 아니면 칼 든 손이다(AIM_TABLE, 계획 047 결정 760).
		cfg["finisher"] = [opponent.sword_side, DT.Height.HIGH]
	elif _finisher_arm:
		cfg["finisher"] = [_direction_of(opponent, DT.Part.SWORD_ARM), DT.Height.MID]
	elif _finisher_head:
		cfg["finisher"] = [DT.Direction.CENTER, DT.Height.HIGH]
	if dive == "retreat":
		cfg["whiff_fn"] = func(ev: Dictionary) -> Variant:
			return [DT.Direction.CENTER, DT.Height.MID] if float(ev["recovery"]) > 0.0 else null
	if guard_mode == "parry" or guard_mode == "read":
		cfg["parry_error_fn"] = func(wait: float) -> float:
			return jitter * wait * (beat.randf() * 2.0 - 1.0)
	if bite >= 0.0:
		# 속음의 난수는 헛손질에서만 뽑고 손·박자·판의 난수와 따로 둔다(결정 677).
		var bite_rng := RandomNumberGenerator.new()
		bite_rng.seed = 3000 + seed_value
		cfg["bite_fn"] = func(_atk: AttackData) -> bool:
			return bite_rng.randf() < bite
	if chase >= 0.0:
		# 따라붙음의 난수는 빠진 빈틈에서만 뽑고 손·박자·속음·판의 난수와 따로 둔다(결정 708).
		var chase_rng := RandomNumberGenerator.new()
		chase_rng.seed = 4000 + seed_value
		cfg["chase_fn"] = func(_ev: Dictionary) -> bool:
			return chase_rng.randf() < chase
	if _spike > 0.0:
		# 읽지 않을 난수는 가림이 선 빈틈에서만 뽑고 다른 난수와 따로 둔다(결정 837).
		var spike_rng := RandomNumberGenerator.new()
		spike_rng.seed = 5000 + seed_value
		cfg["cover_read_fn"] = func(_ev: Dictionary) -> bool:
			return spike_rng.randf() >= _spike
	if _meet_mode == "start" or _meet_mode == "mid":
		# 흔들림의 난수는 맞받을 수 있는 예비에서만 뽑고 다른 난수와 따로 둔다(결정 1024).
		var meet_rng := RandomNumberGenerator.new()
		meet_rng.seed = 6000 + seed_value
		cfg["meet_fn"] = func(ev: Dictionary) -> Variant:
			var atk := ev["attack"] as AttackData
			var height := int(ev.get("height", -1))
			var opens := float(ev["t"]) + atk.meet_after
			var closes := float(ev["strike_time"]) - core.attack_windup(atk.direction, height if height >= 0 else DT.Height.MID)
			var at := opens if _meet_mode == "start" else (opens + closes) * 0.5
			if _meet_jitter > 0.0:
				at += _meet_jitter * (meet_rng.randf() * 2.0 - 1.0)
			return at
	if _meet_follow:
		cfg["meet_follow"] = true
	if _shove_step:
		cfg["shove_step"] = true
	if _route != "" or _throw_arg != "":
		_apply_route(cfg, core, guard, aim, delay, dive)
	var bot := Bot.new(core, cfg)
	while not core.ended and core.time < HARD_STOP:
		core.tick(DELTA)
		bot.update()
	if _early > 0.0 or _no_buffer:
		_tally_buffer(core)
	_tally_feints(core.record)
	_tally_parts(core.record)
	_tally_hold(core.record)
	_tally_flourish(core.record)
	_tally_disarm(core)
	if _habits_on:
		_tally_habits(core.record)
	if _route != "" or _close_at > 0:
		_tally_route(core.record)
	if _throw_arg != "" and _throw_cond != null:
		_tally_throw(core.record)
	if not _conditions.is_empty():
		var score := _commission.evaluate(core.record)
		_scores.append(score)
		if not _commission.modifiers.is_empty():
			var total := 0
			for condition in _conditions:
				total += condition.evaluate(core.record)
			var base := roundi(float(total) / _conditions.size())
			_mod_base_sum += base
			_mod_cut_sum += base - score
			if base > score:
				_mod_cut_runs += 1
			if _commission.modifiers.size() >= 2:
				if _mod_each_runs.is_empty():
					_mod_each_runs.resize(_commission.modifiers.size())
					_mod_each_runs.fill(0)
				for i in _commission.modifiers.size():
					if _commission.modifiers[i] != null and _commission.modifiers[i].penalty(core.record) > 0:
						_mod_each_runs[i] += 1
		if _commission.intent != null:
			var kept_now: bool = _commission.intent.kept(core.record)
			_int_runs += 1
			_int_score_all += score
			if kept_now:
				_int_kept += 1
				_int_score_kept += score
				if score > 70:
					_int_kept_tip += 1
		if _moments:
			_tally_moments(core.record, score)
		var touch_cond: FirstBloodCondition = _touch_condition()
		if touch_cond != null:
			_ft_runs += 1
			_ft_score_sum += score
			if score == 100:
				_ft_full += 1
			var touch_ev: Dictionary = touch_cond.first_touch(core.record)
			if not touch_ev.is_empty():
				if touch_cond.first_touch_parts.has(touch_ev["part"]):
					_ft_on += 1
				if touch_cond.first_touch_missed(core.record):
					_ft_missed += 1
			for ev in core.record.events:
				if ev["type"] != DuelRecord.ATTACK or ev.get("rash", false):
					continue
				var first_result: int = ev["result"]
				if (first_result == DT.AttackResult.GRAZE or first_result == DT.AttackResult.HIT) and touch_cond.first_touch_parts.has(ev["part"]):
					_ft_first_try += 1
				break
		_topples.append(core.record.of_type(DuelRecord.STAGGER_START).size())
	return Summary.summarize(core.record)


## 선입력 줄 몫(결정 5325): 코어의 셈과 공격 시작 · 섣부른 공격 수를 판마다 더한다.
func _tally_buffer(core: DuelCore) -> void:
	_buf_runs += 1
	for key: String in core.input_buffer_counts:
		_buf_counts[key] = int(_buf_counts.get(key, 0)) + int(core.input_buffer_counts[key])
	for ev in core.record.events:
		if ev["type"] == DuelRecord.ATTACK_START:
			_buf_attacks += 1
			if ev.get("rash", false):
				_buf_rash += 1


func _print_buffer(name: String, kind: String, opening: String, tag: String) -> void:
	var keys := ["kept", "used", "replaced", "expired", "tell", "guard", "ended", "refused"]
	var cells: PackedStringArray = []
	for key: String in keys:
		cells.append("%s %d" % [key, int(_buf_counts.get(key, 0))])
	var dropped := int(_buf_counts.get("expired", 0)) + int(_buf_counts.get("tell", 0)) + int(_buf_counts.get("guard", 0)) + int(_buf_counts.get("refused", 0))
	print("buffer,%s,%s,opening=%s%s | %s | 공격 시작 %d · 섣부름 %d · 공격당 섣부름 %.3f · 판당 버려짐 %.2f" % [
		name, kind, opening, tag, " · ".join(cells), _buf_attacks, _buf_rash,
		float(_buf_rash) / maxf(1.0, _buf_attacks), float(dropped) / maxf(1.0, _buf_runs)])


## 지정 부위 의뢰에서 내 ATTACK의 부위별 스침·유효타를 센다. 지정 부위 밖 스침이 난 판은 따로 센다(계획 046 결정 741).
func _tally_parts(record: DuelRecord) -> void:
	var target := -1
	for condition in _conditions:
		if condition is TargetPartCondition:
			target = (condition as TargetPartCondition).target_part
	if target < 0 and (_commission == null or _commission.intent == null):
		return
	var off := false
	for ev in record.events:
		if ev["type"] != DuelRecord.ATTACK:
			continue
		var part := int(ev["part"])
		if part < 0 or part >= 6:
			continue
		if ev["result"] == DT.AttackResult.GRAZE:
			_part_grazes[part] += 1
			off = off or (target >= 0 and part != target)
		elif ev["result"] == DT.AttackResult.HIT:
			_part_hits[part] += 1
	if off:
		_off_target_runs += 1


## 헛손질이 낀 패턴(TELL_START의 뿌리 또는 걸음에 feint)과 그 가운데 속은 패턴을 센다.
func _tally_feints(record: DuelRecord) -> void:
	var in_feint_pattern := false
	var counted_bitten := false
	for ev in record.events:
		if ev["type"] == DuelRecord.TELL_START:
			var root := ev["attack"] as AttackData
			in_feint_pattern = root.feint
			for step: Resource in root.chain:
				in_feint_pattern = in_feint_pattern or (step as AttackData).feint
			counted_bitten = false
			if in_feint_pattern:
				_feint_patterns += 1
		elif ev["type"] == DuelRecord.FEINT and ev["bitten"] and in_feint_pattern and not counted_bitten:
			counted_bitten = true
			_bitten_patterns += 1


## 빈틈 설정의 사본. base는 그대로, off는 늘 열린다, 숫자는 그 날의 확률(연습의 날 고르기와 같은 셈).
func _with_opening(opponent: OpponentData, opening: String, rules: DuelRules) -> OpponentData:
	if opening == "off":
		return opponent.with_opening(1.0)
	if opening.is_valid_int() and int(opening) > 0:
		return opponent.with_opening(rules.opening_chance_for(opponent.opening_chance, int(opening)))
	return opponent


func _chance(opponent: OpponentData) -> float:
	return (load(RULES_PATH) as DuelRules).opening_chance_for(opponent.opening_chance, 0)


func _print(name: String, kind: String, opening: String, counter: String, delay: float, miss: float, m: Dictionary, rule: String, guard_tag: String) -> void:
	var runs := float(m["runs"])
	var opened := 0
	for key: String in m["openings"]:
		opened += int(m["openings"][key])
	var share := func(key: String) -> String:
		return "%d%%" % roundi(100.0 * int(m["openings"][key]) / maxf(1.0, opened))
	var hits: PackedStringArray = []
	var hit_total := 0
	for key: String in m["hits"]:
		hits.append("%s %.1f" % [key, int(m["hits"][key]) / runs])
		hit_total += int(m["hits"][key])
	var routes: PackedStringArray = []
	for key: String in m["routes"]:
		routes.append("%s×%d" % [key, int(m["routes"][key])])
	var guards: Dictionary = m.get("guards", {})
	var fx: Dictionary = m.get("effects", {})
	print("stat,%s,%s,opening=%s,counter=%s,delay=%.2f,miss=%.2f%s | 막아서 열림 %d · 안 열림 %d | 판 %d · 평균 %.1f초 · 끝 %s | 판당 맞음: %s | 빈틈 판당 %.1f: 닿음 %s 머리피함 %s 늦음 %s 안침 %s | 마무리 닿음 %d 놓침 %d | 패턴 판당 %.1f,%s,effects{팔 둔함 %d · 다리 덤 씀 %d · 머리 스침 %d},맞음합계 %.2f" % [
		name, kind, opening, counter, delay, miss, guard_tag, int(guards.get("열림", 0)), int(guards.get("안 열림", 0)), int(runs), float(m["length"]), str(m["end"]),
		", ".join(hits) if not hits.is_empty() else "없음",
		opened / runs, share.call("닿음"), share.call("머리 피함"), share.call("늦음"), share.call("안 침"),
		int(m["finishers"]["닿음"]), int(m["finishers"]["놓침"]),
		_total(m["patterns"]) / runs,
		rule, int(fx.get("팔 둔함", 0)), int(fx.get("다리 덤 씀", 0)), int(fx.get("머리 스침", 0)), hit_total / runs])
	print("routes,%s,%s,opening=%s | %s" % [name, kind, opening, ", ".join(routes) if not routes.is_empty() else "없음"])
	# 헛손질이 있는 상대에만 한 줄 더한다(다른 상대의 출력이 그대로이게. 결정 677).
	if m.has("feints"):
		var feints: Dictionary = m["feints"]
		print("feint,%s,%s,opening=%s%s | 판당 헛손질 %.2f · 속음 %.2f · 잃은 빈틈 %.2f | 속임 패턴 %d · 속은 몫 %.2f" % [
			name, kind, opening, guard_tag, int(feints["헛손질"]) / runs, int(feints["속음"]) / runs, int(feints["잃은 빈틈"]) / runs,
			_feint_patterns, float(_bitten_patterns) / maxf(1.0, _feint_patterns)])
	# 치고 빠지는 상대에만 한 줄 더한다(다른 상대의 출력이 그대로이게. 결정 708). 닿은 몫 = 따라붙어 닿음 ÷ 열린 빠짐.
	if m.has("withdraws"):
		var wd: Dictionary = m["withdraws"]
		print("withdraw,%s,%s,opening=%s%s | 판당 빠짐 %.2f · 열린 빠짐 %.2f · 따라붙어 닿음 %.2f | 닿은 몫 %.2f" % [
			name, kind, opening, guard_tag, int(wd["빠짐"]) / runs, int(wd["열린 빠짐"]) / runs, int(wd["따라붙어 닿음"]) / runs,
			float(int(wd["따라붙어 닿음"])) / maxf(1.0, int(wd["열린 빠짐"]))])
	# 맞받을 수 있는 예비 동작이 있는 판에서만 한 줄 더한다(결정 1024). 맞받은 몫 = 맞받음 ÷ 돌진.
	if m.has("meets"):
		var mt: Dictionary = m["meets"]
		print("meet,%s,%s,opening=%s%s | 판당 돌진 %.2f · 맞받음 %.2f · 이른 찌름 %.2f · 이른 찌름 뒤 맞음 %.2f · 맞받은 뒤 섣부른 공격 %.2f | 맞받은 몫 %.2f" % [
			name, kind, opening, guard_tag, int(mt["돌진"]) / runs, int(mt["맞받음"]) / runs, int(mt["이른 찌름"]) / runs,
			int(mt["이른 찌름 뒤 맞음"]) / runs, int(mt["맞받은 뒤 섣부른 공격"]) / runs,
			float(int(mt["맞받음"])) / maxf(1.0, int(mt["돌진"]))])
	# 송곳 가림이 선 판이 있을 때만 한 줄 더한다(결정 837). 닿은 몫 = 비껴 닿음 ÷ 가림, 걸린 몫 = 걸림 ÷ 가림.
	if m.has("covers"):
		var cv: Dictionary = m["covers"]
		print("cover,%s,%s,opening=%s%s | 판당 가림 %.2f · 걸림 %.2f · 비껴 닿음 %.2f | 닿은 몫 %.2f · 걸린 몫 %.2f" % [
			name, kind, opening, guard_tag, int(cv["가림"]) / runs, int(cv["걸림"]) / runs, int(cv["비껴 닿음"]) / runs,
			float(int(cv["비껴 닿음"])) / maxf(1.0, int(cv["가림"])), float(int(cv["걸림"])) / maxf(1.0, int(cv["가림"]))])


## 덧조건이 있는 의뢰에만 한 줄(없으면 출력 0 — score 줄 옆의 다른 의뢰 출력이 그대로이게). 감점은 본 조건 점수 − 최종 점수다.
func _print_modscore(name: String, kind: String, opening: String, miss: float, tag: String) -> void:
	if _commission == null or _commission.modifiers.is_empty():
		return
	var n := maxi(_scores.size(), 1)
	var each := ""
	if _commission.modifiers.size() >= 2:
		var parts: Array[String] = []
		for i in _commission.modifiers.size():
			parts.append(str(_mod_each_runs[i]) if i < _mod_each_runs.size() else "0")
		each = " · 덧조건별 감점 판 [%s]" % ", ".join(parts)
	print("modscore,%s,%s,opening=%s%s,miss=%.2f | 판 %d · 본 조건 평균 %.1f · 덧조건 감점 판당 %.2f · 감점이 든 판 %d%s" % [
		name, kind, opening, tag, miss, _scores.size(), float(_mod_base_sum) / n, float(_mod_cut_sum) / n, _mod_cut_runs, each])


## 의뢰의 충족도 갈림. 부분 점수는 100도 0도 아닌 판이다.
func _print_score(name: String, kind: String, opening: String, miss: float, tag: String) -> void:
	var full := 0
	var zero := 0
	var sum := 0
	var topple_sum := 0
	for score in _scores:
		sum += score
		if score >= 100:
			full += 1
		elif score <= 0:
			zero += 1
	for count in _topples:
		topple_sum += count
	var n := maxi(_scores.size(), 1)
	print("score,%s,%s,opening=%s%s,miss=%.2f | 판 %d · 100점 %d · 부분 %d · 0점 %d · 평균 충족도 %.1f | 무너뜨림 판당 %.2f" % [
		name, kind, opening, tag, miss, _scores.size(), full, _scores.size() - full - zero, zero, float(sum) / n, float(topple_sum) / n])


## --add-intent 값 only:<부위 번호>|spread:<n>|big을 팁 가산 10의 뜻 하나로. 모르는 값이면 null.
func _parse_intent(text: String) -> CommissionIntent:
	var pieces := text.split(":")
	var intent := CommissionIntent.new()
	intent.tip_bonus = 10
	if pieces[0] == "big" and pieces.size() == 1:
		intent.kind = CommissionIntent.Kind.BIG_FINISH
	elif pieces[0] == "only" and pieces.size() == 2 and pieces[1].is_valid_int():
		intent.kind = CommissionIntent.Kind.ONLY_PART
		intent.part = pieces[1].to_int() as DT.Part
	elif pieces[0] == "spread" and pieces.size() == 2 and pieces[1].is_valid_int():
		intent.kind = CommissionIntent.Kind.SPREAD
		intent.spread_parts = pieces[1].to_int()
	else:
		return null
	return intent


## 뜻이 있는 의뢰에만 한 줄(R13d). kept_tip = 뜻을 지키고 충족도가 70을 넘은 판 - 팁 가산이 나는 판.
func _print_intent(name: String, kind: String, opening: String, tag: String) -> void:
	if _commission == null or _commission.intent == null:
		return
	var names := ["only", "spread", "big"]
	var kind_name: String = names[1 if _commission.intent.kind == CommissionIntent.Kind.SPREAD else (2 if _commission.intent.kind == CommissionIntent.Kind.BIG_FINISH else 0)]
	print("intent,%s,%s,opening=%s%s,kind=%s,runs=%d,kept=%d,kept_tip=%d,mean_kept=%.1f,mean_all=%.1f" % [
		name, kind, opening, tag, kind_name, _int_runs, _int_kept, _int_kept_tip,
		float(_int_score_kept) / maxf(1.0, _int_kept), float(_int_score_all) / maxf(1.0, _int_runs)])


## --moments: 판마다 정산의 한마디가 서는 열쇠와, 순간 줄마다 기록이 받쳐 주는 판 수를 센다(팁 문턱은 정산과 같은 경제 규칙 파일).
func _tally_moments(record: DuelRecord, score: int) -> void:
	var tip_floor: int = (load("res://data/economy_rules.tres") as EconomyRules).tip_floor
	_mom_runs += 1
	var words: Dictionary = _commission.moment_words(record, score, tip_floor)
	if words.is_empty():
		_mom_none += 1
	else:
		var fired_key := String(words["key"])
		_mom_fired[fired_key] = int(_mom_fired.get(fired_key, 0)) + 1
	var seen := {}
	for entry in _commission.moment_lines:
		if entry == null or seen.has(entry.key_name()):
			continue
		if entry.holds(record, _commission.intent, _commission.conditions):
			seen[entry.key_name()] = true
			_mom_holds[entry.key_name()] = int(_mom_holds.get(entry.key_name(), 0)) + 1


func _print_moments(name: String, kind: String, opening: String, tag: String) -> void:
	if _commission == null:
		return
	var fired: PackedStringArray = []
	for key in _mom_fired.keys():
		fired.append("%s:%d" % [key, _mom_fired[key]])
	var holds: PackedStringArray = []
	for key in _mom_holds.keys():
		holds.append("%s:%d" % [key, _mom_holds[key]])
	print("moment,%s,%s,opening=%s%s,runs=%d,fired=%s|none:%d,holds=%s" % [
		name, kind, opening, tag, _mom_runs, ";".join(fired), _mom_none, ";".join(holds)])


## 칸 있는 첫 피의 조건. 없으면 null(touch 줄도 셈도 없다).
func _touch_condition() -> FirstBloodCondition:
	for condition in _conditions:
		if condition is FirstBloodCondition and not (condition as FirstBloodCondition).first_touch_parts.is_empty():
			return condition as FirstBloodCondition
	return null


## 첫 닿음 칸이 있는 의뢰에만 한 줄(R13f). on = 첫 닿음이 바란 곳 · first_try = 섣부르지 않은 첫 공격이 닿고 바란 곳 · full = 100점.
func _print_touch(name: String, kind: String, opening: String, tag: String) -> void:
	var touch_cond: FirstBloodCondition = _touch_condition()
	if touch_cond == null:
		return
	var part_numbers: Array[String] = []
	for p in touch_cond.first_touch_parts:
		part_numbers.append(str(int(p)))
	print("touch,%s,%s,opening=%s%s,parts=%s,runs=%d,on=%d,first_try=%d,missed=%d,full=%d,mean=%.1f" % [
		name, kind, opening, tag, " · ".join(part_numbers), _ft_runs, _ft_on, _ft_first_try, _ft_missed, _ft_full,
		float(_ft_score_sum) / maxf(1.0, _ft_runs)])


## 지정 부위 의뢰의 부위별 내 스침·유효타(판당). 조건에 TargetPartCondition이 없으면 줄이 없다(계획 046).
func _print_parts(name: String, kind: String, opening: String, miss: float, tag: String, counter: String) -> void:
	var has_target := false
	for condition in _conditions:
		has_target = has_target or condition is TargetPartCondition
	if not has_target and (_commission == null or _commission.intent == null):
		return
	var n := float(maxi(_scores.size(), 1))
	var names := ["머리", "몸통", "다리", "팔", "손", "모자"]
	var order := [DT.Part.HEAD, DT.Part.TORSO, DT.Part.LEGS, DT.Part.SWORD_ARM, DT.Part.SWORD_HAND, DT.Part.HAT]
	var grazes: PackedStringArray = []
	var hits: PackedStringArray = []
	for i in order.size():
		grazes.append("%s %.2f" % [names[i], _part_grazes[order[i]] / n])
		hits.append("%s %.2f" % [names[i], _part_hits[order[i]] / n])
	print("parts,%s,%s,opening=%s%s,miss=%.2f,counter=%s | 판당 내 스침: %s | 판당 내 유효타: %s | 몸통 밖 스침이 난 판 %d" % [
		name, kind, opening, tag, miss, counter, " · ".join(grazes), " · ".join(hits), _off_target_runs])


## 상대의 칼 든 팔이 있는 쪽(그 방향 중단이 칼 든 팔이다).
func _direction_of(opponent: OpponentData, part: int) -> int:
	for direction in 3:
		if DuelCore.aim_part(direction, DT.Height.MID, opponent.sword_side, false, opponent.aim_table) == part:
			return direction
	# 표가 있는 상대의 중단 줄에 그 부위가 없으면 가운데로 친다(결정 1023). 사람의 표는 늘 찾는다.
	if opponent.aim_table.size() == 9 and not _table_noted:
		_table_noted = true
		print("INFO,aim_table 중단 줄에 부위 %d가 없어 가운데 중단으로 친다" % part)
	return DT.Direction.CENTER


func _total(counts: Dictionary) -> int:
	var n := 0
	for key in counts:
		n += int(counts[key])
	return n


## 조건 가운데 하나라도 비지 않은 게이지가 100 아래이면 거짓. 게이지가 없는 의뢰에서는 늘 참이다.
func _meter_full(record: DuelRecord) -> bool:
	for condition in _conditions:
		var meter := condition.live_meter(record)
		if not meter.is_empty():
			return int(meter["value"]) >= 100
	return true


## --provoke=recipe의 조준 값: 머리가 안 찼고 열린 빈틈이면 "bighead", 아니면 부위가 안 찼으면 그 부위의 값, 둘 다 아니면 "on"(바꾸지 않음).
func _recipe_aim(core: DuelCore) -> String:
	for condition in _conditions:
		if not condition is FlourishCondition:
			continue
		var fl := condition as FlourishCondition
		if fl.recipe.is_empty():
			return "on"
		var kinds_all: Array = fl.walk(core.record)["kinds_all"]
		var head_k: int = FlourishCondition.Clap.HEAD
		var part_k: int = FlourishCondition.Clap.PART
		# R09i 대안(베아트리체 챙 베기): 버릇 받아냄이 안 찼으면 머리 빈틈은 bighead, 그 밖엔 버릇이 터지는 부위(스친 부위 트리거)를 스친다. part가 있는 recipe는 아래 그대로.
		if fl.recipe.has("habit") and not fl.recipe.has("part") and int(kinds_all[FlourishCondition.Clap.HABIT]) < int(fl.recipe["habit"]) \
				and not (fl.recipe.has("head") and int(kinds_all[head_k]) < int(fl.recipe["head"]) and core.head_open_at(core.time)) \
				and core.opponent_data != null:
			for habit: HabitData in core.opponent_data.habits:
				if habit != null and habit.trigger == HabitData.Trigger.GRAZED_PART:
					match habit.part:
						DT.Part.SWORD_ARM:
							return "arm"
						DT.Part.SWORD_HAND:
							return "hand"
						DT.Part.LEGS:
							return "low"
						DT.Part.TORSO:
							return "mid"
		if fl.recipe.has("head") and int(kinds_all[head_k]) < int(fl.recipe["head"]) and core.head_open_at(core.time):
			return "bighead"
		if fl.recipe.has("part") and int(kinds_all[part_k]) < int(fl.recipe["part"]):
			match fl.clap_part:
				DT.Part.SWORD_ARM:
					return "arm"
				DT.Part.SWORD_HAND:
					return "hand"
				DT.Part.LEGS:
					return "low"
				DT.Part.TORSO:
					return "mid"
		return "on"
	return "on"


## 받아 주기 의뢰의 판 합: 채운 판 수, 채운 시각, 먼저 댄 칼(계획 048).
func _tally_hold(record: DuelRecord) -> void:
	for condition in _conditions:
		if condition is HoldCondition:
			var hold := condition as HoldCondition
			var at := hold.reach_time(record)
			if at >= 0.0:
				_hold_reached += 1
				_hold_time_sum += at
			_hold_early_sum += hold.early_touches(record)


## 받아 주기 의뢰에만 한 줄 더한다(다른 의뢰의 출력이 그대로이게. 계획 048 결정 778).
func _print_hold(name: String, kind: String, opening: String, miss: float, tag: String) -> void:
	var has_hold := false
	for condition in _conditions:
		has_hold = has_hold or condition is HoldCondition
	if not has_hold:
		return
	var n := float(maxi(_scores.size(), 1))
	print("hold,%s,%s,opening=%s%s,miss=%.2f | 판 %d · 받아냄을 채운 판 %d · 채운 시각 평균 %.1f초 · 먼저 댄 칼 판당 %.2f" % [
		name, kind, opening, tag, miss, _scores.size(), _hold_reached, _hold_time_sum / maxf(float(_hold_reached), 1.0), _hold_early_sum / n])


## 관중 앞에서 의뢰의 판 합(계획 R09e 결정 5150): 박수를 채운 판 · 채운 시각 · 재주별 박수 · 되풀이.
func _tally_flourish(record: DuelRecord) -> void:
	for condition in _conditions:
		if condition is FlourishCondition:
			var flourish := condition as FlourishCondition
			var w := flourish.walk(record)
			var at := flourish.reach_time(record)
			if at >= 0.0:
				_flo_reached += 1
				_flo_time_sum += at
			var kinds: Array = w["kinds"]
			for i in mini(kinds.size(), 3):
				_flo_kind_sum[i] += int(kinds[i])
			_flo_over_sum += int(w["over"])
			var kinds_all: Array = w["kinds_all"]
			for i in mini(kinds_all.size(), _flo_all_sum.size()):
				_flo_all_sum[i] += int(kinds_all[i])
			_flo_off_sum += int(w["off"])


## 관중 앞에서 의뢰에만 한 줄 더한다(다른 의뢰의 출력이 그대로이게).
func _print_flourish(name: String, kind: String, opening: String, miss: float, tag: String) -> void:
	var flourish: FlourishCondition = null
	for condition in _conditions:
		if condition is FlourishCondition:
			flourish = condition as FlourishCondition
	if flourish == null:
		return
	var n := float(maxi(_scores.size(), 1))
	var recipe_tail := ""
	# recipe가 찬 의뢰에만 재주별 박수와 안 치는 재주를 붙인다(빈 판의 줄은 옛 글자 그대로)
	if not flourish.recipe.is_empty():
		for key in flourish.recipe:
			var k: int = FlourishCondition.KEYS.find(key)
			if k >= 0:
				recipe_tail += " · %s %.2f" % [flourish.clap_name(k), _flo_all_sum[k] / n]
		recipe_tail += " · 안 치는 재주 %.2f" % (_flo_off_sum / n)
	print("flourish,%s,%s,opening=%s%s,miss=%.2f | 판 %d · 박수를 채운 판 %d · 채운 시각 평균 %.1f초 · 판당 박수 받아넘김 %.2f · 머리 스침 %.2f · 런지 %.2f · 되풀이 %.2f%s" % [
		name, kind, opening, tag, miss, _scores.size(), _flo_reached, _flo_time_sum / maxf(float(_flo_reached), 1.0),
		_flo_kind_sum[0] / n, _flo_kind_sum[1] / n, _flo_kind_sum[2] / n, _flo_over_sum / n, recipe_tail])


# ================================================================ 계획 R04: 무장 해제 (결정 1463)

## 받아치는 조준 토큰 셋. disarm 읽는 손(열린 패리이고 손까지 여유가 바닥 이상일 때만 손) / disarm_naive 모든 열린 패리에 손 /
## disarm_low 읽는 손 + 패리가 아닌 빈틈은 가운데 하단(다리 덤을 쌓는 손).
func _disarm_aim(core: DuelCore, opponent: OpponentData, ev: Dictionary, token: String) -> Variant:
	var hand := [opponent.sword_side, DT.Height.HIGH]
	if int(ev.get("result", -1)) != DT.StrikeResult.PARRIED:
		return [DT.Direction.CENTER, DT.Height.LOW] if token == "disarm_low" else null
	if token == "disarm_naive":
		return hand
	var margin := float(ev["recovery"]) - core.attack_windup(opponent.sword_side, DT.Height.HIGH)
	return hand if margin >= DISARM_FLOOR - DisarmCondition.MARGIN_EPS else null


## 무장 해제 의뢰의 판 합. 짧은 틈은 통계가 무기로 모든 틈의 여유를 센 것이다(손을 안 친 틈도 센다).
func _tally_disarm(core: DuelCore) -> void:
	var cond: DisarmCondition = null
	for condition in _conditions:
		if condition is DisarmCondition:
			cond = condition as DisarmCondition
	if cond == null:
		return
	if _dis.is_empty():
		_dis = {"runs": 0, "done": 0, "done_time": 0.0, "timeup": 0, "defeat": 0, "gaps": 0, "engage": 0, "close": 0, "short_all": 0,
			"leg": 0, "hits": 0, "grazes": 0,
			DisarmCondition.OUT_DISARM: 0, DisarmCondition.OUT_SHORT: 0, DisarmCondition.OUT_LATE: 0,
			DisarmCondition.OUT_MISS: 0, DisarmCondition.OUT_ELSEWHERE: 0, DisarmCondition.OUT_NONE: 0}
	var record := core.record
	_dis["runs"] += 1
	if cond.check_end(record) != "":
		_dis["done"] += 1
		_dis["done_time"] += core.time
	elif record.end_reason == DT.EndReason.TIME_UP:
		_dis["timeup"] += 1
	if record.end_reason == DT.EndReason.PLAYER_DEFEATED:
		_dis["defeat"] += 1
	var disarmed_grazes := 0
	for chance in cond.chances(record):
		_dis["gaps"] += 1
		_dis["engage" if int(chance["distance"]) == DT.Distance.ENGAGE else "close"] += 1
		_dis[chance["outcome"]] += 1
		if chance["leg_bonus"] != &"":
			_dis["leg"] += 1
		var windup := core.weapon.windup_for(core.opponent_data.sword_side, DT.Height.HIGH, int(chance["distance"]))
		if float(chance["recovery"]) - windup < cond.min_margin - DisarmCondition.MARGIN_EPS:
			_dis["short_all"] += 1
		if chance["outcome"] == DisarmCondition.OUT_DISARM and int(chance["result"]) == DT.AttackResult.GRAZE:
			disarmed_grazes += 1
	_dis["hits"] += record.count_where(DuelRecord.ATTACK, "result", DT.AttackResult.HIT)
	_dis["grazes"] += record.count_where(DuelRecord.ATTACK, "result", DT.AttackResult.GRAZE) - disarmed_grazes
	# 스침 감점이 있는 의뢰에서만 해냄(충족도 > tip_floor)을 따로 센다 — score 줄은 그 수를 안 찍는다.
	_dis["graze_penalty"] = cond.graze_penalty
	var tip_floor: int = (load("res://data/economy_rules.tres") as EconomyRules).tip_floor
	if _commission.evaluate(record) > tip_floor:
		_dis["over_floor"] = int(_dis.get("over_floor", 0)) + 1


## 무장 해제 조건이 있는 의뢰에만 한 줄 더한다(다른 의뢰의 출력이 그대로이게). 틈 수는 판당 하나 · 합계 하나(갈래의 합 e = f + s + g + x + h + i를 정수로 견주게).
func _print_disarm(name: String, kind: String, opening: String, tag: String) -> void:
	if _dis.is_empty():
		return
	var n := float(maxi(int(_dis["runs"]), 1))
	var mean_score := 0.0
	for score in _scores:
		mean_score += score
	mean_score /= maxf(float(_scores.size()), 1.0)
	var over_floor_col := ""
	if int(_dis.get("graze_penalty", 0)) > 0:
		over_floor_col = " | 충족도 70 넘음 %d" % int(_dis.get("over_floor", 0))
	print(("disarm,%s,%s,opening=%s%s | 판 %d · 해냄 %d · 해낸 판 평균 %.1f초 · 시간 초과 %d · 패배 %d | 판당 받아넘긴 틈 %.2f · 틈 합 %d(교전 %d · 밀착 %d · 짧은 틈 %d) · 그 틈의 첫 수: 무장 해제 %d · 짧은 틈 %d · 늦음 %d · 헛침 · 걸림 %d · 다른 곳 %d · 안 침 %d | 다리 덤이 연 틈 %d | 판당 출혈 %.2f · 무장 해제 밖의 스침 %.2f | 점수 평균 %.1f" + over_floor_col) % [
		name, kind, opening, tag, int(_dis["runs"]), int(_dis["done"]), float(_dis["done_time"]) / maxf(float(_dis["done"]), 1.0),
		int(_dis["timeup"]), int(_dis["defeat"]), int(_dis["gaps"]) / n, int(_dis["gaps"]), int(_dis["engage"]), int(_dis["close"]), int(_dis["short_all"]),
		int(_dis[DisarmCondition.OUT_DISARM]), int(_dis[DisarmCondition.OUT_SHORT]), int(_dis[DisarmCondition.OUT_LATE]),
		int(_dis[DisarmCondition.OUT_MISS]), int(_dis[DisarmCondition.OUT_ELSEWHERE]), int(_dis[DisarmCondition.OUT_NONE]),
		int(_dis["leg"]), int(_dis["hits"]) / n, int(_dis["grazes"]) / n, mean_score])


# ================================================================ 계획 R06a: 길 축 · 져 주기 (결정 1341~1347 · 1356)

func _new_acc() -> Dictionary:
	return {
		"runs": 0, "elapsed": 0.0, "close_time": 0.0, "habit": 0,
		"step": 0, "whiff": 0, "chain": 0, "big": 0, "dive": 0, "gap": 0, "reach": 0, "closed": 0, "hit": 0, "early": 0,
		"in": 0, "out": 0, "shove": 0, "dived": 0, "withdrew": 0, "close_hits": 0, "close_loss": 0, "close_touch": 0, "close_parry": 0,
	}


func _route_tag(route: String) -> String:
	if route == "":
		return ""
	var tag := ",route=" + route
	if route == "late" or route == "tight":
		if _step_jitter > 0.0:
			tag += ",sjit=%.2f" % _step_jitter
		if _retreat_pattern:
			tag += ",ron=pattern"
	elif route == "inout":
		tag += ",inout=%.2f/%.2f" % [_inout_enter, _inout_leave]
	return tag


func _throw_tag() -> String:
	return "" if _throw_arg == "" else ",throw=%s" % _throw_arg


## 길과 져 주기에 맞춰 봇의 칸을 더한다. 간격 봇(close · inout)은 이미 있는 in_out만 쓴다(결정 1344).
func _apply_route(cfg: Dictionary, core: DuelCore, guard: Callable, aim: Callable, delay: float, dive: String) -> void:
	match _route:
		"late", "tight":
			var cycle: Array[int] = [0]
			cfg["guard_fn"] = _route_guard.bind(core, guard)
			cfg["return_fn"] = _route_return.bind(core, cycle, delay)
			cfg["whiff_fn"] = _route_whiff.bind(aim, dive == "retreat", core)
		"close":
			cfg["in_out"] = {"enter": 1.0, "leave": 2.0}
		"inout":
			cfg["in_out"] = {"enter": _inout_enter, "leave": _inout_leave}
	if _throw_arg != "":
		_throw_state = {"on": false, "t": -1.0, "blocks": 0, "btells": 0}
		cfg["throw_fn"] = _throw_time.bind(core, _throw_state)


## 교전에서 시작한 예비 동작은 막기를 떼고 물러선다. 뛰어들기 뿌리는 --dive대로다(결정 1342).
func _route_guard(atk: AttackData, index: int, core: DuelCore, base: Callable) -> StringName:
	if core.distance == DT.Distance.ENGAGE and (not atk.dive or (_habit_dive_retreat and _is_habit_response(core.opponent_data, atk))):
		if not _retreat_pattern or not atk.chain.is_empty() or atk.is_big:
			return &"retreat"
	return base.call(atk, index)


## 돌아오는 W를 누를 코어 시각. late는 타격 + delay, tight는 걸음이 타격 + TIGHT_LEAD에 끝나게. 흔들림은 난수가 아니라 여섯 칸 차례다(결정 1342).
func _route_return(ev: Dictionary, core: DuelCore, cycle: Array[int], delay: float) -> Variant:
	var root := ev["attack"] as AttackData
	if ev.has("root"):
		root = ev["root"] as AttackData
	if root == null or root.dive:
		return null
	var at := float(ev["strike_time"])
	at = at + delay if _route == "late" else at - core.weapon.step_time + TIGHT_LEAD
	at += _step_jitter * float(STEP_CYCLE[cycle[0] % STEP_CYCLE.size()])
	cycle[0] += 1
	return at


## 헛친 빈틈의 받아치기 조준은 -Counter의 조준 그대로다. 뛰어들기를 --dive=retreat로 받을 때만 옛 봇의 가운데 중단이다.
func _route_whiff(ev: Dictionary, aim: Callable, dive_retreat: bool, core: DuelCore = null) -> Variant:
	if (dive_retreat or (_habit_dive_retreat and _is_habit_response(core.opponent_data, ev["attack"]))) and (ev["attack"] as AttackData).dive:
		return [DT.Direction.CENTER, DT.Height.MID] if float(ev["recovery"]) > 0.0 else null
	return aim.call(ev)


## 져 주는 봇이 이 타격에 가운데 중단을 누를 시각. 풀리기 전에는 null(길대로 버틴다). 한 번 풀리면 그 판 끝까지 풀린 채다.
## 헛손질에는 판정이 없어 맞을 수 없으니 null이다(결정 1345).
func _throw_time(ev: Dictionary, core: DuelCore, state: Dictionary) -> Variant:
	if (ev["attack"] as AttackData).feint:
		return null
	if not state["on"]:
		if not _throw_open(core):
			return null
		state["on"] = true
		state["t"] = core.time
		var counts := _block_counts(core.record)
		state["blocks"] = counts[0]
		state["btells"] = counts[1]
	return float(ev["strike_time"]) - THROW_LEAD


## ready는 의뢰 게이지의 pending이 0이 된 뒤(문턱의 시각만 잰다), 숫자는 그 초가 지난 뒤다.
func _throw_open(core: DuelCore) -> bool:
	if _throw_arg == "ready":
		return int(_throw_cond.live_meter(core.record)["pending"]) == 0
	return core.time >= float(_throw_arg)


## 지금까지 막아낸(막힘 · 패리) 수와 그 길이 하나 이상 막힌 예비 동작의 수.
func _block_counts(record: DuelRecord) -> Array[int]:
	var blocks := 0
	var block_tells := 0
	var tell_blocks := 0
	for ev in record.events:
		if ev["type"] == DuelRecord.TELL_START:
			tell_blocks = 0
		elif ev["type"] == DuelRecord.STRIKE and (ev["result"] == DT.StrikeResult.BLOCKED or ev["result"] == DT.StrikeResult.PARRIED):
			blocks += 1
			tell_blocks += 1
			if tell_blocks == 1:
				block_tells += 1
	var out: Array[int] = [blocks, block_tells]
	return out


## 한 판의 물러섬 · 간격 · 버릇 반응을 기록에서 센다(duel_summary.gd는 고치지 않는다).
func _tally_route(record: DuelRecord) -> void:
	_acc["runs"] += 1
	_acc["elapsed"] += record.elapsed
	var dist := DT.Distance.FAR
	var last_t := 0.0
	var root: AttackData = null
	var in_path := false
	var retreated := false
	var early := false
	var gap: Dictionary = {}
	for ev in record.events:
		var t := float(ev["t"])
		if dist == DT.Distance.CLOSE:
			_acc["close_time"] += t - last_t
		last_t = t
		if ev["type"] == DuelRecord.DISTANCE:
			var new_dist := int(ev["distance"])
			var by := String(ev["by"])
			if new_dist == DT.Distance.CLOSE and by == "player":
				_acc["in"] += 1
			elif dist == DT.Distance.CLOSE and new_dist == DT.Distance.ENGAGE and by == "player":
				_acc["out"] += 1
			if by == "bind":
				_acc["shove"] += 1
			elif by == "dive":
				_acc["dived"] += 1
			elif by == "withdraw":
				_acc["withdrew"] += 1
			dist = new_dist
		elif dist == DT.Distance.CLOSE and ev["type"] == DuelRecord.STRIKE:
			if ev["result"] == DT.StrikeResult.GRAZE or ev["result"] == DT.StrikeResult.HIT:
				_acc["close_hits"] += 1
				_acc["close_loss"] += int(ev["posture_loss"])
			elif ev["result"] == DT.StrikeResult.PARRIED and float(ev["recovery"]) > 0.0:
				_acc["close_parry"] += 1
		elif dist == DT.Distance.CLOSE and ev["type"] == DuelRecord.ATTACK:
			if ev["result"] == DT.AttackResult.GRAZE or ev["result"] == DT.AttackResult.HIT:
				_acc["close_touch"] += 1
		match ev["type"]:
			DuelRecord.TELL_START:
				_close_gap(gap)
				gap = {}
				root = ev["attack"] as AttackData
				in_path = true
				retreated = false
				early = false
				if ev["is_habit"]:
					_acc["habit"] += 1
			DuelRecord.STEP_START:
				if in_path:
					if int(ev["target"]) == DT.Distance.FAR:
						retreated = true
					elif retreated:
						early = true
			DuelRecord.STRIKE:
				if in_path and float(ev.get("next_strike", -1.0)) < 0.0:
					in_path = false
					if retreated:
						_acc["step"] += 1
						var result := int(ev["result"])
						if result == DT.StrikeResult.WHIFF:
							_acc["whiff"] += 1
							if not root.chain.is_empty():
								_acc["chain"] += 1
							if root.is_big:
								_acc["big"] += 1
							if root.dive:
								_acc["dive"] += 1
							if float(ev["recovery"]) > 0.0:
								_acc["gap"] += 1
								gap = {"end": float(ev["recovery_end"]), "attacked": false, "touched": false}
						elif result == DT.StrikeResult.GRAZE or result == DT.StrikeResult.HIT:
							_acc["hit"] += 1
							if early:
								_acc["early"] += 1
			DuelRecord.ATTACK:
				if not gap.is_empty():
					gap["attacked"] = true
					if (ev["result"] == DT.AttackResult.GRAZE or ev["result"] == DT.AttackResult.HIT) and t <= float(gap["end"]) + 0.0001:
						gap["touched"] = true
	_close_gap(gap)
	if dist == DT.Distance.CLOSE:
		_acc["close_time"] += record.elapsed - last_t


## 헛친 빈틈 하나의 끝: 내 공격이 닿았는가, 다음 예비 동작까지 아예 안 눌렀는가.
func _close_gap(gap: Dictionary) -> void:
	if gap.is_empty():
		return
	if gap["touched"]:
		_acc["reach"] += 1
	if not gap["attacked"]:
		_acc["closed"] += 1


## 한 판의 져 주기 줄거리: 풀린 때의 막아냄, 문턱에 닿은 때, 30초의 막아냄, 의심 항목, 막아냄 부족을 뺀 점수.
func _tally_throw(record: DuelRecord) -> void:
	var cond := _throw_cond
	var cats: Array[int] = [0, 0, 0, 0, 0, 0, 0]
	var row := {
		"on": bool(_throw_state.get("on", false)), "t": float(_throw_state.get("t", -1.0)),
		"blocks": int(_throw_state.get("blocks", 0)), "btells": int(_throw_state.get("btells", 0)),
		"reach": false, "reach_t": 0.0, "reach_tells": 0, "single": false, "b30": 0, "bt30": 0,
		"won": false, "notlost": false, "cats": cats, "far": 0, "r": 0, "defeated": false,
	}
	var blocks := 0
	var tells := 0
	var tell_blocks := 0
	var block_tells := 0
	for ev in record.events:
		if ev["type"] == DuelRecord.TELL_START:
			tells += 1
			tell_blocks = 0
		elif ev["type"] == DuelRecord.STRIKE and (ev["result"] == DT.StrikeResult.BLOCKED or ev["result"] == DT.StrikeResult.PARRIED):
			blocks += 1
			tell_blocks += 1
			if tell_blocks == 1:
				block_tells += 1
			if not row["reach"] and blocks >= cond.min_blocks:
				row["reach"] = true
				row["reach_t"] = float(ev["t"])
				row["reach_tells"] = tells
				row["single"] = tell_blocks >= cond.min_blocks
			if float(ev["t"]) <= cond.min_duration:
				row["b30"] = blocks
				row["bt30"] = block_tells
	var defeated := record.end_reason == DT.EndReason.PLAYER_DEFEATED
	row["defeated"] = defeated
	row["notlost"] = not defeated
	if not defeated:
		for ev in record.events:
			if ev["type"] == DuelRecord.ATTACK and ev["result"] == DT.AttackResult.HIT:
				row["won"] = true
	else:
		var restored := 0
		for line: String in cond.explain(record):
			var points := 0
			if line.contains("의심 +"):
				points = int(line.get_slice("의심 +", 1))
			if line.begins_with(DT.SITUATION_NAMES[0]):
				cats[0] = 1
			elif line.begins_with(ThrowUndetectedCondition.TAKEN_LABELS[1]):
				cats[1] = 1
			elif line.begins_with("칼을 섞지 않고"):
				cats[2] = 1
			elif line.begins_with("멀리에"):
				cats[3] = 1
				row["far"] = points
			elif line.contains("초도 안 되어"):
				cats[4] = 1
			elif line.begins_with("막아낸 횟수"):
				cats[5] = 1
				restored = points
			elif line.begins_with("닿은 횟수"):
				cats[6] = 1
		row["r"] = mini(100, cond.evaluate(record) + restored)
	_throw_rows.append(row)


## 길을 준 설정이면 retreat · dist 줄을, 져 주기를 준 설정이면 throw 줄을 더한다(그 인자를 준 줄에만. 결정 1346).
func _print_route_lines(name: String, kind: String, opening: String, tag: String, runs: int) -> void:
	var n := float(maxi(runs, 1))
	if _route == "late" or _route == "tight":
		print("retreat,%s,%s,opening=%s%s | 판당 물러섬 %.2f · 헛치게 함 %.2f(길 %.2f · 큰 공격 %.2f · 뛰어들기 %.2f) | 헛친 빈틈 %.2f · 닿음 %.2f · 놓침 %.2f(닫혀서 안 누름 %.2f) | 물러섰는데 맞음 %.2f(일찍 돌아옴 %.2f · 못 물러섬 %.2f) | 버릇 반응 %.2f" % [
			name, kind, opening, tag, _acc["step"] / n, _acc["whiff"] / n, _acc["chain"] / n, _acc["big"] / n, _acc["dive"] / n,
			_acc["gap"] / n, _acc["reach"] / n, (_acc["gap"] - _acc["reach"]) / n, _acc["closed"] / n,
			_acc["hit"] / n, _acc["early"] / n, (_acc["hit"] - _acc["early"]) / n, _acc["habit"] / n])
	if _route != "" or _close_at > 0:
		var share := 100.0 * float(_acc["close_time"]) / maxf(float(_acc["elapsed"]), 0.001)
		print("dist,%s,%s,opening=%s%s | 밀착 몫 %.0f%% · 판당 들어감 %.2f · 스스로 나옴 %.2f · 밀려남 %.2f · 뛰어들기가 붙임 %.2f · 빠지기가 뗌 %.2f | 밀착에서 맞음 %.2f(깎인 자세 %.2f) · 밀착에서 닿음 %.2f · 밀착에서 열린 패리 %.2f | 버릇 반응 %.2f" % [
			name, kind, opening, tag, share, _acc["in"] / n, _acc["out"] / n, _acc["shove"] / n, _acc["dived"] / n, _acc["withdrew"] / n,
			_acc["close_hits"] / n, _acc["close_loss"] / n, _acc["close_touch"] / n, _acc["close_parry"] / n, _acc["habit"] / n])
	if _throw_arg != "" and _throw_cond != null:
		_print_throw(name, kind, opening, tag)


func _print_throw(name: String, kind: String, opening: String, tag: String) -> void:
	var cond := _throw_cond
	var rows := _throw_rows
	var n := float(maxi(rows.size(), 1))
	var on := 0
	var on_t := 0.0
	var on_blocks := 0
	var on_blocks_min := 9999
	var on_tells := 0
	var on_tells_min := 9999
	var reach := 0
	var reach_t := 0.0
	var reach_tells := 0
	var single := 0
	var b30 := 0
	var b30_min := 9999
	var bt30 := 0
	var won := 0
	var notlost := 0
	var cats: Array[int] = [0, 0, 0, 0, 0, 0, 0]
	var far := 0
	var r_sum := 0
	var defeated := 0
	for row in rows:
		if row["on"]:
			on += 1
			on_t += float(row["t"])
			on_blocks += int(row["blocks"])
			on_blocks_min = mini(on_blocks_min, int(row["blocks"]))
			on_tells += int(row["btells"])
			on_tells_min = mini(on_tells_min, int(row["btells"]))
		if row["reach"]:
			reach += 1
			reach_t += float(row["reach_t"])
			reach_tells += int(row["reach_tells"])
			if row["single"]:
				single += 1
		b30 += int(row["b30"])
		b30_min = mini(b30_min, int(row["b30"]))
		bt30 += int(row["bt30"])
		if row["won"]:
			won += 1
		if row["notlost"]:
			notlost += 1
		for i in 7:
			cats[i] += int(row["cats"][i])
		far += int(row["far"])
		if row["defeated"]:
			defeated += 1
			r_sum += int(row["r"])
	print("throw,%s,%s,opening=%s%s | 판 %d · 풀림 %d · 풀린 시각 평균 %.1f초 · 풀릴 때 막아냄 평균 %.1f(최소 %d) · 풀릴 때 막아낸 예비 동작 평균 %.1f(최소 %d) | 막아냄 %d에 닿은 판 %d · 그 시각 평균 %.1f초 · 그때까지 예비 동작 평균 %.1f · 예비 동작 하나로 채운 판 %d | %d초에 막아냄 평균 %.1f(최소 %d) · 막아낸 예비 동작 평균 %.1f | 이겨 버림 %d · 지지 못함 %d | 의심이 붙은 판: 무방비 %d · 틀린 막기 %d · 칼 안 섞음 %d · 멀리 %d · 이른 패배 %d · 막아냄 부족 %d · 닿음 부족 %d | 멀리 의심 판당 %.1f · 막아냄 부족을 뺀 점수 평균 %.1f" % [
		name, kind, opening, tag, rows.size(), on, on_t / maxf(on, 1.0),
		float(on_blocks) / maxf(on, 1.0), on_blocks_min if on > 0 else 0, float(on_tells) / maxf(on, 1.0), on_tells_min if on > 0 else 0,
		cond.min_blocks, reach, reach_t / maxf(reach, 1.0), float(reach_tells) / maxf(reach, 1.0), single,
		roundi(cond.min_duration), b30 / n, b30_min if not rows.is_empty() else 0, bt30 / n,
		won, notlost, cats[0], cats[1], cats[2], cats[3], cats[4], cats[5], cats[6],
		far / n, float(r_sum) / maxf(defeated, 1.0)])


## 한 길의 한 설정의 판 합을 versus가 견줄 수로 줄인다.
func _versus_row(route: String, runs: int, m: Dictionary) -> Dictionary:
	var end: Dictionary = m["end"]
	var n := float(maxi(runs, 1))
	var row := {
		"token": route, "runs": runs, "length": float(m["length"]), "hits": _total(m["hits"]) / n, "habit": float(_acc["habit"]) / n,
		"win": int(end.get("승리", 0)), "loss": int(end.get("패배", 0)), "timeup": int(end.get("시간 초과", 0)),
		"score": -1.0, "short": 0, "far": 0.0,
	}
	if not _scores.is_empty():
		var sum := 0
		for score in _scores:
			sum += score
		row["score"] = float(sum) / _scores.size()
	if _throw_cond != null and not _throw_rows.is_empty():
		var far := 0
		for throw_row in _throw_rows:
			row["short"] = int(row["short"]) + int(throw_row["cats"][5])
			far += int(throw_row["far"])
		row["far"] = far / float(_throw_rows.size())
	return row


## 첫 토큰(바탕) 대비 나머지 각각을 한 줄에 싣는다. 표시는 도구의 것이고 고칠지는 판이 정한다(결정 1347 · 1356).
func _print_versus(name: String, kind: String, opening: String, counter: String, tag: String, rows: Array[Dictionary]) -> void:
	if rows.size() < 2:
		return
	var base := rows[0]
	var text := ""
	for i in range(1, rows.size()):
		var row := rows[i]
		var both_scored: bool = float(base["score"]) >= 0.0 and float(row["score"]) >= 0.0
		text += " | %s: 길이 %.2f배 · 판당 맞음 %.2f→%.2f(%.2f배) · 버릇 반응 %.2f→%.2f · 승 %d→%d · 패배 %d→%d · 시간 초과 %d→%d" % [
			row["token"], _ratio(float(row["length"]), maxf(float(base["length"]), 0.1)),
			base["hits"], row["hits"], _ratio(float(row["hits"]), float(base["hits"])), base["habit"], row["habit"],
			base["win"], row["win"], base["loss"], row["loss"], base["timeup"], row["timeup"]]
		if both_scored:
			text += " · 점수 %.1f→%.1f" % [base["score"], row["score"]]
		if _throw_arg != "":
			text += " · 막아냄 부족 판 %d→%d · 멀리 의심 판당 %.1f→%.1f" % [base["short"], row["short"], base["far"], row["far"]]
		else:
			text += " · " + _marks(base, row, both_scored)
	print("versus,%s,%s,opening=%s,counter=%s%s%s" % [name, kind, opening, counter, tag, text])


## 우세(빠름)와 안전 우세(덜 맞음). 둘 다면 "우세 · 안전", 하나면 그 이름, 아니면 "-".
func _marks(base: Dictionary, row: Dictionary, both_scored: bool) -> String:
	var keeps: bool = int(row["win"]) >= int(base["win"]) and int(row["loss"]) <= int(base["loss"]) \
			and int(row["timeup"]) - int(base["timeup"]) <= TIMEUP_SLACK * int(row["runs"]) \
			and (not both_scored or float(row["score"]) >= float(base["score"]))
	var length_ratio := _ratio(float(row["length"]), maxf(float(base["length"]), 0.1))
	var dominant: bool = keeps and length_ratio <= DOMINANT_LENGTH
	var safe: bool = keeps and length_ratio <= SAFE_LENGTH and _ratio(float(row["hits"]), float(base["hits"])) <= SAFE_HITS
	if dominant and safe:
		return "우세 · 안전"
	if dominant:
		return "우세"
	if safe:
		return "안전 우세"
	return "-"


## a가 b의 몇 배인가. b가 0이면 a도 0일 때만 0이고 아니면 큰 수다.
func _ratio(a: float, b: float) -> float:
	if b > 0.0:
		return a / b
	return 0.0 if a <= 0.0 else 99.0


# ================================================================ 계획 R05a: 버릇 줄 (결정 1493)

## 이 공격이 상대 데이터의 어느 버릇의 반응인가(같은 자원이다 — at_tier · fit이 얕은 사본이라 habits의 원소는 그대로다).
func _is_habit_response(opponent: OpponentData, atk: AttackData) -> bool:
	for habit: HabitData in opponent.habits:
		if habit != null and habit.response == atk:
			return true
	return false


func _new_hab() -> Dictionary:
	return {
		"runs": 0, "whiffed": 0, "close": 0, "grazed": 0, "blocked": 0,
		"block": 0, "parry": 0, "whiff": 0, "shoved": 0, "stepped": 0, "hit": 0,
		"gaps": 0, "touched": 0,
	}


## 한 판의 버릇 반응을 센다: 트리거별 수, 반응의 결과, 반응 뒤 빈틈과 그 빈틈에 닿은 내 공격.
func _tally_habits(record: DuelRecord) -> void:
	_hab["runs"] += 1
	var reaction := ""
	var shove_root := false
	var gap: Dictionary = {}
	for ev in record.events:
		match ev["type"]:
			DuelRecord.TELL_START:
				_close_hab_gap(gap)
				gap = {}
				reaction = ""
				if ev.has("habit"):
					reaction = String(ev["habit"])
				elif ev["is_habit"]:
					reaction = "blocked"
				if reaction != "":
					# 새 열쇠가 칸 없이 와도 키 오류로 판을 죽이지 않는다(계획 R05b).
					_hab[reaction] = int(_hab.get(reaction, 0)) + 1
					shove_root = (ev["attack"] as AttackData).shove
			DuelRecord.STRIKE:
				if reaction != "" and float(ev.get("next_strike", -1.0)) < 0.0:
					var result := int(ev["result"])
					if ev.get("shove", false):
						_hab["shoved"] += 1
					elif result == DT.StrikeResult.BLOCKED and shove_root:
						_hab["stepped"] += 1
					elif result == DT.StrikeResult.BLOCKED:
						_hab["block"] += 1
					elif result == DT.StrikeResult.PARRIED:
						_hab["parry"] += 1
					elif result == DT.StrikeResult.WHIFF:
						_hab["whiff"] += 1
					else:
						_hab["hit"] += 1
					if float(ev["recovery"]) > 0.0:
						_hab["gaps"] += 1
						gap = {"end": float(ev["recovery_end"]), "touched": false}
					reaction = ""
			DuelRecord.ATTACK:
				if not gap.is_empty() and (ev["result"] == DT.AttackResult.GRAZE or ev["result"] == DT.AttackResult.HIT) \
						and float(ev["t"]) <= float(gap["end"]) + 0.0001:
					gap["touched"] = true
	_close_hab_gap(gap)


func _close_hab_gap(gap: Dictionary) -> void:
	if not gap.is_empty() and gap["touched"]:
		_hab["touched"] += 1


func _print_habits(name: String, kind: String, opening: String, tag: String, runs: int) -> void:
	var n := float(maxi(runs, 1))
	print("habit,%s,%s,opening=%s%s | 반응 판당 헛치게 함 %.2f · 붙어 있음 %.2f · 스친 부위 %.2f · 연속 막힘 %.2f | 결과 판당 막힘 %.2f · 패리 %.2f · 헛침 %.2f · 밀쳐짐 %.2f · 빠져서 받음 %.2f · 맞음 %.2f | 반응 뒤 빈틈 판당 %.2f · 그 빈틈에 닿음 %.2f" % [
		name, kind, opening, tag, _hab["whiffed"] / n, _hab["close"] / n, _hab["grazed"] / n, _hab["blocked"] / n,
		_hab["block"] / n, _hab["parry"] / n, _hab["whiff"] / n, _hab["shoved"] / n, _hab["stepped"] / n, _hab["hit"] / n,
		_hab["gaps"] / n, _hab["touched"] / n])
