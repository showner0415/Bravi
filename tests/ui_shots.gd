extends Node
const QuietExit := preload("res://tests/quiet_exit.gd")
## 필사본 UI 찍기(계획 033 작업 7). 견본 025와 짝이 되는 장(pair-*) 다섯을 먼저, 견본이 없는 장을 뒤에 찍는다.
## 실행: tests/run_ui_shots.ps1 (창, -- --shots=<폴더>). 폴더가 없거나 헤드리스면 저장하지 않고 돈다.
## 장마다 "state,<장>,<놓은 것>"과 "size,<장>,<w>x<h>"를 낸다. 화면은 이 씬 아래에 붙으므로 저장하지도 씬을 바꾸지도 않는다.

const DT := preload("res://scripts/duel/duel_types.gd")
const Day := preload("res://tests/day_tests.gd")
const States := preload("res://tests/opponent_states.gd")
const Session := preload("res://scripts/game_session.gd")
const WornEdge := preload("res://scripts/ui/worn_edge.gd")
const PanelStyle := preload("res://scripts/ui/manuscript_panel_style.gd")
const Select := preload("res://scripts/commission/commission_select.gd")
const Practice := preload("res://tests/practice_screen_tests.gd")
const Closing := preload("res://scripts/economy/closing.gd")
const Ui := preload("res://scripts/day_ui.gd")
const Fixture := preload("res://tests/story_fixture.gd")
const Old14 := preload("res://tests/old14.gd")

const FEATHER_PATH := "res://data/commissions/feather_cut.tres"
const USURER_PATH := "res://data/commissions/variants/first_blood_usurer.tres"
const POOR_PATH := "res://data/commissions/variants/first_blood_poor.tres"
const SPAR_PATH := "res://data/commissions/spar.tres"
const COURT_PATH := "res://data/commissions/variants/court_beehive.tres"
const NOBLE_PATH := "res://data/commissions/variants/noble_baker.tres"
const PAIR_HATTER_PATH := "res://data/commissions/variants/pair_hatter.tres"
const AFTER_HATTER_PATH := "res://data/commissions/variants/after_hatter.tres"
const AFTER_BAKER_PATH := "res://data/commissions/variants/after_baker.tres"
const CLOSE_BAKER_PATH := "res://data/commissions/variants/close_baker.tres"
const RIVAL_MILLINER_PATH := "res://data/commissions/variants/rival_milliner.tres"
const DUN_MASTER_PATH := "res://data/commissions/variants/dun_master.tres"
const WASHER_LEDGER_PATH := "res://data/commissions/variants/washer_ledger.tres"
const PROXY_CHALLENGE_PATH := "res://data/commissions/variants/proxy_challenge.tres"
const RETURN_HATTER_PATH := "res://data/commissions/variants/return_hatter.tres"
const RETURN_BAKER_PATH := "res://data/commissions/variants/return_baker.tres"
const WASHER_HAND_PATH := "res://data/commissions/variants/washer_hand.tres"
const SWARM_CUSTOMS_PATH := "res://data/commissions/variants/swarm_customs.tres"
const SPICE_ARMBAND_PATH := "res://data/commissions/variants/spice_armband.tres"
const CUSTOMS_BOOTS_PATH := "res://data/commissions/variants/customs_boots.tres"
const R10A_HOLD_PATH := "res://data/trials/r10a_hold_untouched.tres"
const R10B_HOLD_PATH := "res://data/trials/r10b_hold_no_thrust.tres"
const DANCE_BEAT_PATH := "res://data/commissions/variants/dance_beat.tres"
const BET_FALLS_PATH := "res://data/commissions/variants/bet_falls.tres"
const NOBLE_LEDGER_PATH := "res://data/commissions/variants/noble_ledger.tres"
const BOAR_DRIVE_PATH := "res://data/commissions/variants/boar_drive.tres"
const LACE_1_PATH := "res://data/commissions/chains/lace_1.tres"
const PHYSICIAN_1_PATH := "res://data/commissions/chains/physician_1.tres"
const PHYSICIAN_3_PATH := "res://data/commissions/chains/physician_3.tres"
const RELIC_1_PATH := "res://data/commissions/chains/relic_1.tres"
const CUSTOMS_DICE_PATH := "res://data/commissions/variants/customs_dice.tres"
## 카운터의 의뢰인이 미끄러져 들어오는 시간(0.45초)과 간격의 보간이 끝날 때까지 기다린다.
const SETTLE_MSEC := 900
## 트윈 · 의뢰인 자리가 안 끝나도 이 시간이 지나면 찍고 settle 줄을 낸다(계획 062 D2, 결정 1441).
const SETTLE_MAX_MSEC := 5000
## 아래 줄이 시작하는 y(counter.gd의 말풍선 Rect2(410, 70, 830, 440) 바닥).
const BELOW_Y := 510.0
const WEAPON_PATH := "res://data/weapons/rapier.tres"
const DELTA := 1.0 / 60.0
## pause-hold: 예비 동작의 이만큼 지난 순간(pattern_shots.gd의 PROGRESS와 같다).
const HOLD_PROGRESS := 0.35
## --only로 거른 실행이 앞 장의 상태(_pair_day · _closing_day)를 이어 쓰는 장에 앞 장을 붙인다(계획 Q01 D6). 새 이음이 생기면 여기에 더한다.
const PREREQ := {
	"pair-counter": ["pair-settle"], "title-save": ["pair-closing"],
	"help": ["pair-closing"], "help-posture": ["pair-closing"], "help-range": ["pair-closing"],
	"help-read": ["pair-closing"], "help-work": ["pair-closing"], "help-shop": ["pair-closing"],
}

var _shots_dir := ""
var _d := Day.new()
var _plan: Array = []
var _i := -1
var _node: Node
var _since := 0
var _frames := 0
## 견본의 정산·카운터 장면을 잇는 하루(클라라 100점 → 비토리오)와 폐점까지 가는 하루.
var _pair_day: DayState
var _closing_day: DayState
## 한 장에서 헤진 판의 자름 상자와 글·버튼 사각형이 겹친 수(계획 S02 작업 7).
var _wearhit := 0
## 새 장 열의 일정(시험용 글을 얹은 사본). 자원 캐시가 약한 참조라 쥐고 있어야 한다.
var _story_sched: DaySchedule
var _knot_sched: DaySchedule
## 실제 일정(실제 1장 열이 쓴다). 자원 캐시가 약한 참조라 쥐고 있어야 한다.
var _real_sched: DaySchedule


func _ready() -> void:
	for arg in OS.get_cmdline_user_args():
		if arg.begins_with("--shots="):
			_shots_dir = arg.trim_prefix("--shots=")
	if _shots_dir != "" and DisplayServer.get_name() != "headless":
		DirAccess.make_dir_recursive_absolute(_shots_dir)
	else:
		_shots_dir = ""
	# 자동 로드 Settings의 쓰기를 끈다: 찍기를 따로 돌려도 플레이어의 설정 파일을 적지 않는다(계획 S01).
	var settings := get_node_or_null(^"/root/Settings")
	if settings != null:
		if settings.has_method("detach_for_run"):
			settings.call("detach_for_run")
		else:
			settings.set("path", "")
	_d.set("_tree", get_tree())
	_plan = [
		["pair-duel", _pair_duel], ["pair-duel-warn", _pair_duel_warn], ["pair-settle", _pair_settle],
		["pair-counter", _pair_counter], ["pair-closing", _pair_closing],
		["title", _title], ["title-save", _title_save], ["help", _help], ["help-posture", _help_posture], ["help-range", _help_range], ["help-read", _help_read],
		["help-work", _help_work], ["help-shop", _help_shop], ["settings", _settings], ["select", _select],
		["settle-hurt", _settle_hurt], ["duel-far", _duel_far], ["duel-close", _duel_close],
		["duel-close-bighold", _duel_close_bighold], ["duel-right-high", _duel_right_high], ["result", _result],
		["pause-practice", _pause_practice], ["pause-day", _pause_day], ["pause-settings", _pause_settings],
		["quit-confirm", _quit_confirm], ["menu-counter", _menu_counter], ["pause-hold", _pause_hold],
		["settings-controls", _settings_controls], ["settings-controls-empty", _settings_controls_empty],
		["settings-display", _settings_display],
		["select-spare", _select_spare], ["select-many", _select_many], ["select-story", _select_story],
		["counter-spar", _counter_spar], ["duel-spar-stagger", _duel_spar_stagger], ["settle-spar", _settle_spar],
		["counter-court", _counter_court], ["counter-noble", _counter_noble],
		["counter-pair", _counter_pair], ["counter-pair-other", _counter_pair_other], ["counter-pair-haggled", _counter_pair_haggled],
		["counter-after-hatter", _counter_after_hatter], ["counter-after-baker", _counter_after_baker], ["duel-close-hat", _duel_close_hat],
		["counter-close-baker", _counter_close_baker], ["counter-rival-milliner", _counter_rival_milliner], ["counter-dun-master", _counter_dun_master],
		["duel-hold-early", _duel_hold_early], ["duel-hold-full", _duel_hold_full],
		["counter-washer-ledger", _counter_washer_ledger], ["counter-washer-taken", _counter_washer_taken], ["duel-hold-ledger", _duel_hold_ledger],
		["counter-proxy-challenge", _counter_proxy_challenge], ["counter-return-hatter", _counter_return_hatter], ["counter-return-baker", _counter_return_baker],
		["counter-washer-hand", _counter_washer_hand], ["select-posture", _select_posture],
		["counter-swarm-customs", _counter_swarm_customs], ["counter-spice-armband", _counter_spice_armband], ["counter-customs-boots", _counter_customs_boots],
		["counter-dance-beat", _counter_dance_beat], ["counter-bet-falls", _counter_bet_falls], ["counter-noble-ledger", _counter_noble_ledger],
		["counter-injury-risk", _counter_injury_risk], ["counter-injury-spared", _counter_injury_spared], ["settle-injury-cut", _settle_injury_cut],
		["settle-injury-closed", _settle_injury_closed], ["counter-after-injury", _counter_after_injury], ["closing-injury", _closing_injury],
		["closing-shop-ward", _closing_shop_ward], ["counter-ward", _counter_ward], ["settle-ward", _settle_ward], ["counter-ward-used", _counter_ward_used],
		["counter-boar-drive", _counter_boar_drive],
		["closing-result-new", _closing_result_new], ["closing-shop-locked", _closing_shop_locked], ["closing-result-done", _closing_result_done],
		["closing-shop-done", _closing_shop_done], ["closing-shop-six", _closing_shop_six],
		["closing-shop-tab-gear", _closing_shop_tab_gear], ["closing-shop-tab-training", _closing_shop_tab_training],
		["closing-shop-tab-interior", _closing_shop_tab_interior], ["closing-result-daily-only", _closing_result_daily_only],
		["closing-shop-tab-apprentice", _closing_shop_tab_apprentice], ["closing-result-apprentice", _closing_result_apprentice],
		["closing-result-apprentice-full", _closing_result_apprentice_full],
		["closing-shop-act2-gear", _closing_shop_act2_gear], ["closing-shop-act2-apprentice", _closing_shop_act2_apprentice],
		["closing-result-apprentice-pair", _closing_result_apprentice_pair],
		["counter-tale-first", _counter_tale_first], ["closing-tale-waiting", _closing_tale_waiting], ["counter-tale-return", _counter_tale_return],
		["counter-tale-putoff", _counter_tale_putoff], ["counter-tale-lastday", _counter_tale_lastday], ["closing-tale-full", _closing_tale_full],
		["counter-tale-once", _counter_tale_once],
		["counter-week2-day08", _counter_week2_day08], ["counter-week2-day12", _counter_week2_day12], ["counter-week2-day14", _counter_week2_day14],
		# 계획 065a: 이야기의 새 장 열. 앞의 88장의 차례를 건드리지 않으려 목록 끝에 둔다(결정 1607).
		["counter-story-prologue", _counter_story_prologue], ["counter-story-resume", _counter_story_resume], ["counter-story-key", _counter_story_key],
		["counter-story-putoff", _counter_story_putoff], ["counter-story-side", _counter_story_side], ["title-story", _title_story],
		["closing-story-progress", _closing_story_progress], ["closing-story-wait", _closing_story_wait], ["closing-story-open", _closing_story_open],
		["closing-story-end", _closing_story_end],
		# 계획 066: 실제 1장(sheath)의 글로 찍는 새 장 열(결정 1630). 시험용 장이 아니라 실제 일정이다.
		["counter-ch1-prologue", _counter_ch1_prologue], ["counter-ch1-resume", _counter_ch1_resume],
		["counter-ch1-key-long", _counter_ch1_key_long], ["counter-ch1-key-other", _counter_ch1_key_other],
		["closing-ch1-progress", _closing_ch1_progress], ["closing-ch1-open", _closing_ch1_open],
		["closing-ch1-kept", _closing_ch1_kept], ["closing-ch1-failed", _closing_ch1_failed], ["closing-ch1-declined", _closing_ch1_declined],
		["title-ch1", _title_ch1],
		# 계획 068: 실제 2장(hearing)의 열(결정 1731). 1장이 끝난 뒤의 폐점 · 열림 · 끝 셋 · 처음 화면 · 열쇠와 곁 손님의 카운터.
		["counter-ch2-key", _counter_ch2_key], ["counter-ch2-side", _counter_ch2_side],
		["closing-ch2-progress", _closing_ch2_progress], ["closing-ch2-open", _closing_ch2_open],
		["closing-ch2-kept", _closing_ch2_kept], ["closing-ch2-failed", _closing_ch2_failed], ["closing-ch2-declined", _closing_ch2_declined],
		["title-ch2", _title_ch2],
		# 계획 068b: 실제 3장(ledger)의 열(결정 1821). 열쇠(base · bent)와 곁 손님의 카운터 · 폐점 다섯 · 처음 화면.
		["counter-ch3-key", _counter_ch3_key], ["counter-ch3-bent", _counter_ch3_bent], ["counter-ch3-side", _counter_ch3_side],
		["closing-ch3-progress", _closing_ch3_progress], ["closing-ch3-open", _closing_ch3_open],
		["closing-ch3-kept", _closing_ch3_kept], ["closing-ch3-failed", _closing_ch3_failed], ["closing-ch3-declined", _closing_ch3_declined],
		["title-ch3", _title_ch3],
		# 계획 070: 실제 4장(scar)의 열(결정 1840). 열쇠(page · base)와 곁 손님의 카운터 · 폐점 다섯 · 처음 화면.
		["counter-ch4-page", _counter_ch4_page], ["counter-ch4-base", _counter_ch4_base], ["counter-ch4-side", _counter_ch4_side],
		["closing-ch4-progress", _closing_ch4_progress], ["closing-ch4-open", _closing_ch4_open],
		["closing-ch4-kept", _closing_ch4_kept], ["closing-ch4-failed", _closing_ch4_failed], ["closing-ch4-declined", _closing_ch4_declined],
		["title-ch4", _title_ch4],
		# 계획 071: 실제 5장(edict)의 열(결정 1861). 열쇠(letgo · base · 다시 청함 둘)의 카운터 · 폐점 여섯 · 처음 화면.
		["counter-ch5-letgo", _counter_ch5_letgo], ["counter-ch5-base", _counter_ch5_base],
		["counter-ch5-retry1", _counter_ch5_retry1], ["counter-ch5-retry2", _counter_ch5_retry2],
		["closing-ch5-progress", _closing_ch5_progress], ["closing-ch5-open", _closing_ch5_open], ["closing-ch5-retry", _closing_ch5_retry],
		["closing-ch5-kept", _closing_ch5_kept], ["closing-ch5-failed", _closing_ch5_failed], ["closing-ch5-declined", _closing_ch5_declined],
		["title-ch5", _title_ch5],
		# 계획 069: 열째 상대 바스티아노(빌린 손)의 연습 화면 — 앞 장의 차례를 건드리지 않으려 목록 끝에 둔다.
		["select-bastiano", _select_bastiano],
		# 계획 075 C4: 연계 매듭이 문턱에 든 폐점 카드(결정 2043).
		["closing-story-knots", _closing_story_knots],
		# 계획 077 C3: 도시 소식 한 줄이 선 폐점 — 실제 일정, 3장이 해냄으로 끝난 3일 뒤(결정 2120).
		["closing-story-news", _closing_story_news],
		# 계획 078 C3: 열한째 상대 로산나의 연습 화면(결정 2132).
		["select-rosanna", _select_rosanna],
		# 계획 082 C3: 열둘째 상대 페루초의 연습 화면.
		["select-ferruccio", _select_ferruccio],
		# 계획 084 C4: 열셋째 상대 마르치아의 연습 화면.
		["select-marzia", _select_marzia],
		# 계획 086 C4: 열넷째 상대 우고의 연습 화면.
		["select-ugo", _select_ugo],
		# 계획 100 C4: 열다섯째 상대 자노비의 연습 화면.
		["select-zanobi", _select_zanobi],
		["select-diamante", _select_diamante],
		["select-lamberto", _select_lamberto],
		["select-vincenza", _select_vincenza],
		["select-gemma", _select_gemma],
		# 계획 206 C2: 스무째 상대 키멘티의 연습 화면.
		["select-chimenti", _select_chimenti],
		# 계획 U01 C2: 카운터의 쪽 넘김 셋과 설정의 읽기 탭(결정 6011). 앞 장의 상태를 건드리지 않게 목록 끝에 둔다.
		["counter-pages-first", _counter_pages_first], ["counter-pages-mid", _counter_pages_mid],
		["counter-pages-longest", _counter_pages_longest], ["settings-reading", _settings_reading],
		# 계획 R10a C2: 게이지 판의 덧조건 — 게이지와 패널이 조건 글 밑으로 내려간 결투 화면(결정 5227). 앞 장의 상태를 건드리지 않게 목록 끝에 둔다.
		["duel-hold-untouched", _duel_hold_untouched],
		# 계획 R10b C2: 덤 주문 — 카운터(맡기 전 · 맡은 뒤)와 정산(놓침). 앞 장의 상태를 건드리지 않게 목록 끝에 둔다.
		["counter-extra", _counter_extra], ["counter-extra-taken", _counter_extra_taken], ["settle-extra", _settle_extra],
		# 계획 088 C1b: 장 끝 글 뒤에 증인 줄 둘이 붙은 폐점(결정 2646~2647) — 앞 장 열을 건드리지 않게 목록 끝에 둔다.
		["closing-ch2-cameo", _closing_ch2_cameo], ["closing-ch5-cameo", _closing_ch5_cameo],
			# 계획 072 C2: 막간 판 · 벽 칼집 · 막간 카드 · 처음 화면(결정 2689~2693) — 목록 끝.
			["counter-interlude-kept", _counter_interlude_kept], ["counter-interlude-failed", _counter_interlude_failed],
			["counter-interlude-dismissed", _counter_interlude_dismissed], ["closing-interlude-kept", _closing_interlude_kept],
			["title-interlude", _title_interlude],
			# 계획 101 C4: 실제 6장(circuit) — 2막 첫 장의 열쇠 카운터 · 폐점 둘(결정 2813). 목록 끝.
			["counter-ch6-key", _counter_ch6_key], ["closing-ch6-open", _closing_ch6_open], ["closing-ch6-kept", _closing_ch6_kept],
			# 계획 105 C4: 실제 7장(purse) — 2막 둘째 장의 열쇠 카운터 · 폐점 둘(결정 2853). 목록 끝.
			["counter-ch7-key", _counter_ch7_key], ["closing-ch7-open", _closing_ch7_open], ["closing-ch7-kept", _closing_ch7_kept],
			# 계획 110 C4: 실제 8장(league) — 2막 셋째 장(결정 2910).
			["counter-ch8-key", _counter_ch8_key], ["closing-ch8-open", _closing_ch8_open], ["closing-ch8-kept", _closing_ch8_kept],
			# 계획 115 C2: 실제 9장(rite) — 2막 넷째 장(결정 3018).
			["counter-ch9-key", _counter_ch9_key], ["closing-ch9-open", _closing_ch9_open], ["closing-ch9-kept", _closing_ch9_kept],
			# 계획 118 C2: 실제 10장(draft) — 2막 다섯째 장(결정 3075).
			["counter-ch10-key", _counter_ch10_key], ["closing-ch10-open", _closing_ch10_open], ["closing-ch10-kept", _closing_ch10_kept],
				# 계획 129 C2: 실제 11장(unended) — 2막 여섯째 장 + 2막 막간 판 둘(결정 3175).
				["counter-ch11-key", _counter_ch11_key], ["counter-ch11-retry1", _counter_ch11_retry1],
				["closing-ch11-open", _closing_ch11_open], ["closing-ch11-kept", _closing_ch11_kept],
				["counter-interlude2-kept", _counter_interlude2_kept], ["closing-interlude2-kept", _closing_interlude2_kept],
				# 계획 203 C2: 실제 12장(posted) — 3막 첫 장(결정 3261).
				["counter-ch12-key", _counter_ch12_key], ["closing-ch12-open", _closing_ch12_open], ["closing-ch12-kept", _closing_ch12_kept],
				# 계획 207 C2: 실제 13장(signs) — 3막 둘째 장(결정 3306).
				["counter-ch13-key", _counter_ch13_key], ["closing-ch13-open", _closing_ch13_open], ["closing-ch13-kept", _closing_ch13_kept],
		["counter-lace-seq", _counter_lace_seq],
		["counter-phys-bell", _counter_phys_bell], ["counter-phys3-bell", _counter_phys3_bell],
		["counter-relic-extra", _counter_relic_extra], ["counter-dice-extra", _counter_dice_extra],
		# 계획 200 C4: 엔딩 판 '그날' 줄 상한 재기(결정 3230) — 목록 끝. storyfit 표에 넣지 않는다(넘침이 재려는 값).
		["counter-ending-lines", _counter_ending_lines],
	]
	var only := _only_tokens()
	if not only.is_empty():
		_filter_plan(only)
	_next()


## --only=a,b: 이름에 그 조각이 든 장만(앞 장 PREREQ 포함, 원래 차례). 없으면 전부.
func _only_tokens() -> PackedStringArray:
	for arg in OS.get_cmdline_user_args():
		if arg.begins_with("--only="):
			return arg.trim_prefix("--only=").split(",", false)
	return PackedStringArray()


func _filter_plan(tokens: PackedStringArray) -> void:
	var keep := {}
	for entry in _plan:
		var shot_name := String(entry[0])
		for token in tokens:
			if shot_name.contains(token):
				keep[shot_name] = true
				for pre in PREREQ.get(shot_name, []):
					keep[pre] = true
				break
	var kept: Array = []
	var names: PackedStringArray = []
	for entry in _plan:
		if keep.has(String(entry[0])):
			kept.append(entry)
			names.append(String(entry[0]))
	_plan = kept
	print("ui-only,%d,%s" % [kept.size(), ";".join(names)])


func _next() -> void:
	if _node != null:
		_node.free()
		_node = null
	# 조작 장이 바꾼 키를 되돌린다(쓰기는 꺼져 있다. 계획 S03 작업 6).
	var run_settings := get_node_or_null(^"/root/Settings")
	if run_settings != null and run_settings.has_method("reset_controls"):
		run_settings.call("reset_controls")
	_i += 1
	if _i >= _plan.size():
		# 창이 잠겼고 창을 한 번도 건드리지 않았는지(계획 S04 결정 531). run_ui_shots.ps1이 "display,1,0"만 받는다.
		if run_settings != null:
			print("display,%d,%d" % [1 if run_settings.get("window_locked") else 0, int(run_settings.get("_window_calls"))])
		_reset_select()
		print("UI SHOTS OK %d" % _plan.size())
		set_process(false)
		QuietExit.finish(get_tree(), 0)
		return
	var note: String = (_plan[_i][1] as Callable).call()
	print("state,%s,%s" % [_plan[_i][0], note])
	_since = Time.get_ticks_msec()
	_frames = 0


## 보이는 버튼·글 칸의 가장 먼 오른쪽·아래 끝(연습 화면이 1280x720 안인지).
func _far_edge(root: Node) -> Vector2:
	var far := Vector2.ZERO
	for node in root.find_children("*", "Control", true, false):
		var control := node as Control
		if (control is Button or control is Label) and control.is_visible_in_tree():
			far = far.max(control.get_global_rect().end)
	return far


func _process(_delta: float) -> void:
	if _node == null:
		return
	_frames += 1
	if _frames >= 3 and Time.get_ticks_msec() - _since >= SETTLE_MSEC:
		if not _settled():
			if Time.get_ticks_msec() - _since < SETTLE_MAX_MSEC:
				return
			print("settle,%s,timeout" % _plan[_i][0])
		# 헤드리스에는 그림이 없다: 크기는 뷰포트에서 읽는다(verify.ps1이 창 없이 돈다).
		var shot_size := Vector2i(get_viewport().get_visible_rect().size)
		if _shots_dir != "":
			var image := get_viewport().get_texture().get_image()
			image.save_png(_shots_dir.path_join(String(_plan[_i][0]) + ".png"))
			shot_size = image.get_size()
		print("size,%s,%dx%d" % [_plan[_i][0], shot_size.x, shot_size.y])
		var grid := _node.find_child("TrialGrid", true, false) as Control
		var help := _node.find_child("PatternHelp", true, false) as Control
		if grid != null and help != null:
			print("fit,%s,%d,%d" % [_plan[_i][0], int(grid.get_global_rect().end.x), int(help.get_global_rect().end.y)])
			print("practice,%s,%d,%d,%d" % [_plan[_i][0],
					1 if _node.find_child("SlashDrill", true, false) != null else 0, int(_far_edge(_node).x), int(_far_edge(_node).y)])
		_practice_lines(String(_plan[_i][0]))
		_shop_lines(String(_plan[_i][0]))
		_book_lines(String(_plan[_i][0]))
		_help_lines(String(_plan[_i][0]))
		_counter_lines(String(_plan[_i][0]))
		_story_lines(String(_plan[_i][0]))
		_ending_fit_lines(String(_plan[_i][0]))
		_wearhit = 0
		_wear_lines(_node, String(_plan[_i][0]))
		print("wearhit,%s,%d" % [_plan[_i][0], _wearhit])
		var q: Dictionary = PanelStyle.quota(_node)
		print("wearq,%s,%d,%d,%d" % [_plan[_i][0], q["n"], q["k"], (q["worn"] as Dictionary).size()])
		_next()


# 헤진 판의 자름(계획 033b 작업 4b): wear,<장>,<전역 x,y,w,h>,<꼴>@<x>,<y>,<w>,<h>;… (판 안의 좌표, 자름이 없으면 -).
func _wear_lines(node: Node, shot: String) -> void:
	if node is PanelContainer and (node as Control).is_visible_in_tree():
		var pc := node as PanelContainer
		var sb := pc.get_theme_stylebox("panel")
		if sb != null and "wear" in sb and int(sb.get("wear")) > 0:
			var rect := pc.get_global_rect()
			var parts: PackedStringArray = []
			if sb.get("paper") != null and sb.get("frame") != null and minf(pc.size.x, pc.size.y) >= float(sb.get("wear_min_side")):
				var name_seed := PanelStyle.worn_seed_of(pc)
				for cut in (WornEdge.cuts(pc.size, int(sb.get("wear")), int(sb.get("wear_seed")) + name_seed) if name_seed >= 0 else []):
					var b: Rect2 = cut["box"]
					parts.append("%s@%d,%d,%d,%d" % [cut["kind"], b.position.x, b.position.y, b.size.x, b.size.y])
					_wearhit += _hits_in(pc, Rect2(rect.position + b.position, b.size))
			print("wear,%s,%d,%d,%d,%d,%s" % [shot, rect.position.x, rect.position.y, rect.size.x, rect.size.y,
				";".join(parts) if not parts.is_empty() else "-"])
	for child in node.get_children():
		_wear_lines(child, shot)


## 자름 상자(전역)와 겹치는, 그 판의 보이는 자손 Label·Button(글이 빈 Label은 뺀다)의 수.
func _hits_in(node: Node, cut: Rect2) -> int:
	var hits := 0
	for child in node.get_children():
		if (child is Label and not (child as Label).text.is_empty()) or child is Button:
			var control := child as Control
			if control.is_visible_in_tree() and control.get_global_rect().intersection(cut).get_area() > 0.0:
				hits += 1
		hits += _hits_in(child, cut)
	return hits


# ---------------------------------------------------------------- 하루 화면

func _screen(path: String, day: DayState) -> void:
	_node = (load(path) as PackedScene).instantiate()
	_node.set_meta("wear_screen", true)
	if day != null:
		_node.set("day", day)
	add_child(_node)


## 고정 점수의 의뢰에 실제 의뢰의 이름·한마디·평판·무대·그림을 입힌다(결투를 돌리지 않고 견본의 점수를 낸다).
func _scored(real_path: String, base_reward: int, tip_max: int, score: int) -> Commission:
	var real := load(real_path) as Commission
	var commission: Commission = _d._fixed_commission(real.client_name, base_reward, tip_max, score)
	commission.success_line = real.success_line
	commission.partial_line = real.partial_line
	commission.fail_line = real.fail_line
	commission.reputation_effect = real.reputation_effect
	commission.opponent = real.opponent
	commission.client_portrait = real.client_portrait
	return commission


func _new_day(commissions: Array[Commission]) -> DayState:
	var data := DayData.new()
	data.commissions = commissions
	return DayState.new(load(Session.ECONOMY_PATH), data, load(Session.CATALOG_PATH), null, load(Session.REPUTATION_PATH))


func _pair_settle() -> String:
	var commissions: Array[Commission] = [_scored(FEATHER_PATH, 45, 25, 100), load(USURER_PATH), load(POOR_PATH)]
	_pair_day = _new_day(commissions)
	_pair_day.accept()
	_pair_day.finish_duel(_d._record(DT.EndReason.CONDITION))
	_screen(Session.SETTLEMENT_PATH, _pair_day)
	return "클라라 100점(고정 점수 의뢰) 평판 %d" % _pair_day.reputation


func _pair_counter() -> String:
	_pair_day.proceed()
	_screen(Session.COUNTER_PATH, _pair_day)
	return "비토리오 손님 %d/%d 소지금 %d" % [_pair_day.index + 1, _pair_day.commission_count(), _pair_day.money]


## 견본의 폐점: 클라라 100 · 비토리오 85 · 토마소 60(다침). 견본의 돌려보낸 이네스는 넣지 않았다.
func _closed_day() -> DayState:
	var commissions: Array[Commission] = [_scored(FEATHER_PATH, 45, 25, 100), _scored(USURER_PATH, 55, 20, 85), _scored(POOR_PATH, 30, 10, 60)]
	var day := _new_day(commissions)
	for end_reason: int in [DT.EndReason.CONDITION, DT.EndReason.CONDITION, DT.EndReason.PLAYER_DEFEATED]:
		day.accept()
		day.finish_duel(_d._record(end_reason))
		if end_reason != DT.EndReason.PLAYER_DEFEATED:
			day.proceed()
	return day


func _pair_closing() -> String:
	_closing_day = _closed_day()
	_closing_day.proceed()
	_screen(Session.CLOSING_PATH, _closing_day)
	return "셋을 끝낸 폐점(돌려보낸 손님 없음) 소지금 %d" % _closing_day.money


func _settle_hurt() -> String:
	_screen(Session.SETTLEMENT_PATH, _closed_day())
	return "토마소 60점 다침"


func _title() -> String:
	# 처음 화면은 세션에서 저장을 읽는다. 찍는 동안만 저장 자리를 비워 저장 없는 꼴을 낸다.
	var session := get_node_or_null(^"/root/GameSession")
	var kept := String(session.get("save_path")) if session != null else ""
	if session != null:
		session.set("save_path", "")
	_screen(Session.TITLE_PATH, null)
	if session != null:
		session.set("save_path", kept)
	return "저장 없음"


func _title_save() -> String:
	_node = (load(Session.TITLE_PATH) as PackedScene).instantiate()
	_node.set_meta("wear_screen", true)
	_node.set("saved", _closing_day)
	add_child(_node)
	return "저장 있음(%d일차)" % _closing_day.day_number


func _help() -> String:
	_title_save()
	(_node.find_child("Help", true, false) as Button).pressed.emit()
	return "도움말 화면"


## 도움말의 그 쪽(탭 이름 HelpTab<Key>)을 연다. 첫 쪽(조작)은 help 장이다.
func _help_page(key: String, label: String) -> String:
	_help()
	(_node.find_child("HelpTab" + key, true, false) as Button).pressed.emit()
	return "도움말 화면 — %s 쪽" % label


func _help_posture() -> String:
	return _help_page("Posture", "자세와 빈틈")


func _help_range() -> String:
	return _help_page("Range", "간격과 부위")


func _help_read() -> String:
	return _help_page("Read", "상대 읽기")


func _help_work() -> String:
	return _help_page("Work", "의뢰")


func _help_shop() -> String:
	return _help_page("Shop", "하루와 가게")


func _settings() -> String:
	_title()
	(_node.find_child("Settings", true, false) as Button).pressed.emit()
	return "설정 화면(저장 없는 처음 화면 위)"


func _settings_controls() -> String:
	_settings()
	(_node.find_child("TabControls", true, false) as Button).pressed.emit()
	return "설정 화면의 조작 탭(처음 값)"


func _settings_display() -> String:
	_settings()
	(_node.find_child("TabDisplay", true, false) as Button).pressed.emit()
	return "설정 화면의 화면 탭(처음 값, 본보기 모니터의 크기 셋)"


func _settings_reading() -> String:
	_settings()
	(_node.find_child("TabReading", true, false) as Button).pressed.emit()
	return "설정 화면의 읽기 탭(러너 값이라 '한 번에 다 본다'가 눌림)"


## 막기를 좌클릭으로: 공격이 비고 알림·"없음"·경고가 함께 뜬 가장 긴 꼴. 화면의 _input에 직접 누름을 넣는다(버튼 밖의 자리).
func _settings_controls_empty() -> String:
	_settings_controls()
	var screen := _node.find_child("SettingsScreen", true, false)
	(_node.find_child("Bind_guard", true, false) as Button).pressed.emit()
	screen.set("_capture_msec", Time.get_ticks_msec() - 1000)
	var press := InputEventMouseButton.new()
	press.button_index = MOUSE_BUTTON_LEFT
	press.pressed = true
	press.position = Vector2(5, 5)
	screen.call("_input", press)
	return "조작 탭: 막기를 좌클릭으로 줘 공격이 빈 모습"


func _select() -> String:
	_screen(Session.SELECT_PATH, null)
	return "연습 선택"


## 연습 화면이 남기는 static 다섯을 처음 값으로(앞의 장 `select`가 영향받지 않게 새 장은 뒤에 둔다).
func _reset_select() -> void:
	Select._opening_day = 1
	Select._style_tier = 0
	Select._picked_opponent = 0
	Select._picked_commission = 0


## 시험 데이터(메모리)로 띄운 연습 화면.
func _practice_screen(trials: Array[OpponentData], spare: Array[AttackData], commissions: Array[Commission]) -> void:
	_reset_select()
	_node = (load(Session.SELECT_PATH) as PackedScene).instantiate()
	_node.set_meta("wear_screen", true)
	_node.set("trial_source", trials)
	_node.set("spare_source", spare)
	_node.set("commission_source", commissions)
	_node.set("use_sources", true)
	add_child(_node)


func _select_spare() -> String:
	var trials := Select.load_trials()
	_practice_screen(trials, Practice.test_spare(), CommissionLibrary.load_tree(Select.COMMISSION_DIR))
	_node.call("pick_opponent", trials.size())
	return "연습 선택: 주인 없는 검술(시험 공격 하나)"


## 계획 069: 바스티아노(빌린 손)를 고르고 2단(받아넘김의 손)을 보인 연습 화면. 상대는 목록의 열째라 둘째 쪽이다.
func _select_bastiano() -> String:
	var trials := Select.load_trials()
	var index := 0
	for i in trials.size():
		if trials[i].resource_path == "res://data/opponents/opponent_10.tres":
			index = i
	_practice_screen(trials, Select.load_spare_attacks(), CommissionLibrary.load_tree(Select.COMMISSION_DIR))
	_node.call("pick_opponent", index)
	var pick := _node.find_child("StyleTierPick", true, false) as OptionButton
	if pick != null:
		# 신호만 내면 내용은 2단이 되지만 버튼 글은 1단에 남는다 — 고른 칸도 옮긴다.
		pick.select(1)
		pick.item_selected.emit(1)
	return "연습 선택: 바스티아노(빌린 손) 2단, 상대 둘째 쪽 다섯째 줄"


## 계획 078 C3: 로산나(열한째, 연습 화면 셋째 쪽)를 1단으로 고른 화면. 막는 법이 4줄이고 버릇 줄이 서야 한다(결정 2132).
func _select_rosanna() -> String:
	var trials := Select.load_trials()
	var index := -1
	for i in trials.size():
		if trials[i].resource_path == "res://data/opponents/opponent_11.tres":
			index = i
	if index < 0:
		push_error("ui_shots: select-rosanna 상대 목록에 opponent_11이 없다")
		index = 0
	_practice_screen(trials, Select.load_spare_attacks(), CommissionLibrary.load_tree(Select.COMMISSION_DIR))
	_node.call("pick_opponent", index)
	var help := _node.find_child("PatternHelp", true, false) as Label
	if help == null:
		push_error("ui_shots: select-rosanna 막는 법 칸(PatternHelp)이 없다")
	else:
		var rows := help.text.split("\n")
		var has_habit := false
		for row in rows:
			if row.begins_with("버릇 —"):
				has_habit = true
		if rows.size() != 4:
			push_error("ui_shots: select-rosanna 막는 법이 %d줄이다 (4줄이어야 한다)" % rows.size())
		if not has_habit:
			push_error("ui_shots: select-rosanna 막는 법에 버릇 줄이 없다")
	return "연습 선택: 로산나 1단, 상대 셋째 쪽 첫째 줄(막는 법 4줄 · 버릇 줄)"


## 계획 082 C3: 페루초(열둘째, 연습 화면 셋째 쪽)를 1단으로 고른 화면. 막는 법이 5줄 이하이고 버릇 줄이 서야 한다.
func _select_ferruccio() -> String:
	var trials := Select.load_trials()
	var index := -1
	for i in trials.size():
		if trials[i].resource_path == "res://data/opponents/opponent_12.tres":
			index = i
	if index < 0:
		push_error("ui_shots: select-ferruccio 상대 목록에 opponent_12가 없다")
		index = 0
	_practice_screen(trials, Select.load_spare_attacks(), CommissionLibrary.load_tree(Select.COMMISSION_DIR))
	_node.call("pick_opponent", index)
	var help := _node.find_child("PatternHelp", true, false) as Label
	if help == null:
		push_error("ui_shots: select-ferruccio 막는 법 칸(PatternHelp)이 없다")
	else:
		var rows := help.text.split("\n")
		var has_habit := false
		for row in rows:
			if row.begins_with("버릇 —"):
				has_habit = true
		if rows.size() > 5:
			push_error("ui_shots: select-ferruccio 막는 법이 %d줄이다 (5줄 이하여야 한다)" % rows.size())
		if not has_habit:
			push_error("ui_shots: select-ferruccio 막는 법에 버릇 줄이 없다")
	return "연습 선택: 페루초 1단, 상대 셋째 쪽(막는 법 5줄 이하 · 버릇 줄)"


## 계획 084 C4: 마르치아(열셋째, 연습 화면 셋째 쪽)를 1단으로 고른 화면. 막는 법이 5줄 이하이고 맞받음 줄 · 버릇 줄이 서야 한다.
func _select_marzia() -> String:
	var trials := Select.load_trials()
	var index := -1
	for i in trials.size():
		if trials[i].resource_path == "res://data/opponents/opponent_13.tres":
			index = i
	if index < 0:
		push_error("ui_shots: select-marzia 상대 목록에 opponent_13이 없다")
		index = 0
	_practice_screen(trials, Select.load_spare_attacks(), CommissionLibrary.load_tree(Select.COMMISSION_DIR))
	_node.call("pick_opponent", index)
	var help := _node.find_child("PatternHelp", true, false) as Label
	if help == null:
		push_error("ui_shots: select-marzia 막는 법 칸(PatternHelp)이 없다")
	else:
		var rows := help.text.split("\n")
		var has_habit := false
		var has_meet := false
		for row in rows:
			if row.begins_with("버릇 —"):
				has_habit = true
			# 맞받음 줄은 긴 꼴 · 짧은 꼴 모두 이 구절로 시작한다.
			if row.begins_with("과녁 틀이 선 공격은"):
				has_meet = true
		if rows.size() > 5:
			push_error("ui_shots: select-marzia 막는 법이 %d줄이다 (5줄 이하여야 한다)" % rows.size())
		if not has_meet:
			push_error("ui_shots: select-marzia 막는 법에 맞받음 줄이 없다")
		if not has_habit:
			push_error("ui_shots: select-marzia 막는 법에 버릇 줄이 없다")
	return "연습 선택: 마르치아 1단, 상대 셋째 쪽(막는 법 5줄 이하 · 맞받음 줄 · 버릇 줄)"


## 계획 086 C4: 우고(열넷째, 연습 화면 셋째 쪽)를 1단으로 고른 화면. 막는 법이 5줄 이하이고 빠지기 줄 · 버릇 줄이 서야 한다.
func _select_ugo() -> String:
	var trials := Select.load_trials()
	var index := -1
	for i in trials.size():
		if trials[i].resource_path == "res://data/opponents/opponent_14.tres":
			index = i
	if index < 0:
		push_error("ui_shots: select-ugo 상대 목록에 opponent_14가 없다")
		index = 0
	_practice_screen(trials, Select.load_spare_attacks(), CommissionLibrary.load_tree(Select.COMMISSION_DIR))
	_node.call("pick_opponent", index)
	var help := _node.find_child("PatternHelp", true, false) as Label
	if help == null:
		push_error("ui_shots: select-ugo 막는 법 칸(PatternHelp)이 없다")
	else:
		var rows := help.text.split("\n")
		var has_habit := false
		var has_withdraw := false
		var has_shove := false
		for row in rows:
			# 밀치기 줄은 긴 꼴 · 짧은 꼴 모두 "몸을 숙이면"으로 시작한다(계획 086c).
			if row.begins_with("몸을 숙이면"):
				has_shove = true
			if row.begins_with("버릇 —"):
				has_habit = true
			# 빠지기 줄은 HELP_WITHDRAW의 첫 구절로 시작한다.
			if row.begins_with("꺾쇠("):
				has_withdraw = true
		if rows.size() > 5:
			push_error("ui_shots: select-ugo 막는 법이 %d줄이다 (5줄 이하여야 한다)" % rows.size())
		if not has_withdraw:
			push_error("ui_shots: select-ugo 막는 법에 빠지기 줄이 없다")
		if not has_shove:
			push_error("ui_shots: select-ugo 막는 법에 밀치기 줄이 없다")
		if not has_habit:
			push_error("ui_shots: select-ugo 막는 법에 버릇 줄이 없다")
	return "연습 선택: 우고 1단, 상대 셋째 쪽(막는 법 5줄 이하 · 밀치기 줄 · 빠지기 줄 · 버릇 줄)"


## 계획 100 C4: 자노비(열다섯째, 연습 화면 셋째 쪽)를 1단으로 고른 화면. 막는 법이 5줄 이하이고 이어 치기 줄 · 버릇 줄이 서야 하며 밀치기 줄은 없다.
func _select_zanobi() -> String:
	var trials := Select.load_trials()
	var index := -1
	for i in trials.size():
		if trials[i].resource_path == "res://data/opponents/opponent_15.tres":
			index = i
	if index < 0:
		push_error("ui_shots: select-zanobi 상대 목록에 opponent_15가 없다")
		index = 0
	_practice_screen(trials, Select.load_spare_attacks(), CommissionLibrary.load_tree(Select.COMMISSION_DIR))
	_node.call("pick_opponent", index)
	var help := _node.find_child("PatternHelp", true, false) as Label
	if help == null:
		push_error("ui_shots: select-zanobi 막는 법 칸(PatternHelp)이 없다")
	else:
		var rows := help.text.split("\n")
		var has_habit := false
		var has_chain := false
		var has_shove := false
		for row in rows:
			if row.begins_with("몸을 숙이면"):
				has_shove = true
			if row.begins_with("버릇 —"):
				has_habit = true
			if row.begins_with("이어 치기는"):
				has_chain = true
		if rows.size() > 5:
			push_error("ui_shots: select-zanobi 막는 법이 %d줄이다 (5줄 이하여야 한다)" % rows.size())
		if not has_chain:
			push_error("ui_shots: select-zanobi 막는 법에 이어 치기 줄이 없다")
		if has_shove:
			push_error("ui_shots: select-zanobi 막는 법에 밀치기 줄이 서 있다(자노비는 밀치기가 없다)")
		if not has_habit:
			push_error("ui_shots: select-zanobi 막는 법에 버릇 줄이 없다")
	return "연습 선택: 자노비 1단, 상대 셋째 쪽(막는 법 5줄 이하 · 이어 치기 줄 · 버릇 줄 · 밀치기 줄 없음)"


## 계획 104 C4: 디아만테(열여섯째, 연습 화면 넷째 쪽 첫째 줄)를 1단으로 고른 화면. 막는 법이 5줄 이하이고 버릇 줄이 서야 한다. 쪽은 상대 경로로 찾아 pick_opponent에 목록 번호를 준다.
func _select_diamante() -> String:
	var trials := Select.load_trials()
	var index := -1
	for i in trials.size():
		if trials[i].resource_path == "res://data/opponents/opponent_16.tres":
			index = i
	if index < 0:
		push_error("ui_shots: select-diamante 상대 목록에 opponent_16이 없다")
		index = 0
	_practice_screen(trials, Select.load_spare_attacks(), CommissionLibrary.load_tree(Select.COMMISSION_DIR))
	_node.call("pick_opponent", index)
	var help := _node.find_child("PatternHelp", true, false) as Label
	if help == null:
		push_error("ui_shots: select-diamante 막는 법 칸(PatternHelp)이 없다")
	else:
		var rows := help.text.split("\n")
		var has_habit := false
		for row in rows:
			if row.begins_with("버릇 —"):
				has_habit = true
		if rows.size() > 5:
			push_error("ui_shots: select-diamante 막는 법이 %d줄이다 (5줄 이하여야 한다)" % rows.size())
		if not has_habit:
			push_error("ui_shots: select-diamante 막는 법에 버릇 줄이 없다")
	return "연습 선택: 디아만테 1단, 상대 넷째 쪽 첫째 줄(막는 법 5줄 이하 · 버릇 줄)"


## 계획 109 C4: 람베르토(열일곱째)를 1단으로 고른 화면. 막는 법이 5줄 이하이고 가림 줄 · 빠지기 짧은 줄이 서야 한다(버릇 줄은 서지 않는다 — 바탕 6줄, 갈 길 ③).
func _select_lamberto() -> String:
	var trials := Select.load_trials()
	var index := -1
	for i in trials.size():
		if trials[i].resource_path == "res://data/opponents/opponent_17.tres":
			index = i
	if index < 0:
		push_error("ui_shots: select-lamberto 상대 목록에 opponent_17이 없다")
		index = 0
	_practice_screen(trials, Select.load_spare_attacks(), CommissionLibrary.load_tree(Select.COMMISSION_DIR))
	_node.call("pick_opponent", index)
	var help := _node.find_child("PatternHelp", true, false) as Label
	if help == null:
		push_error("ui_shots: select-lamberto 막는 법 칸(PatternHelp)이 없다")
	else:
		var rows := help.text.split("\n")
		var cover_text: String = DuelHud.HELP_COVER.trim_prefix(" · ")
		var withdraw_head: String = DuelHud.HELP_WITHDRAW_SHORT.split("%s")[0]
		var has_cover := false
		var has_withdraw := false
		for row in rows:
			if row.contains(cover_text):
				has_cover = true
			if row.contains(withdraw_head):
				has_withdraw = true
		if rows.size() > 5:
			push_error("ui_shots: select-lamberto 막는 법이 %d줄이다 (5줄 이하여야 한다)" % rows.size())
		if not has_cover:
			push_error("ui_shots: select-lamberto 막는 법에 가림 줄이 없다")
		if not has_withdraw:
			push_error("ui_shots: select-lamberto 막는 법에 빠지기 짧은 줄이 없다")
	return "연습 선택: 람베르토 1단(막는 법 5줄 이하 · 가림 줄 · 빠지기 줄)"


## 계획 114 C2: 빈첸차(열여덟째)를 1단으로 고른 화면. 막는 법이 5줄 이하이고 밀치기 줄 · 뛰어들기 줄이 서야 한다(버릇 줄은 작업 0 ⑦이 정한 뒤 더한다).
func _select_vincenza() -> String:
	var trials := Select.load_trials()
	var index := -1
	for i in trials.size():
		if trials[i].resource_path == "res://data/opponents/opponent_18.tres":
			index = i
	if index < 0:
		push_error("ui_shots: select-vincenza 상대 목록에 opponent_18이 없다")
		index = 0
	_practice_screen(trials, Select.load_spare_attacks(), CommissionLibrary.load_tree(Select.COMMISSION_DIR))
	_node.call("pick_opponent", index)
	var help := _node.find_child("PatternHelp", true, false) as Label
	if help == null:
		push_error("ui_shots: select-vincenza 막는 법 칸(PatternHelp)이 없다")
	else:
		var rows := help.text.split("\n")
		var has_shove := false
		var has_dive := false
		for row in rows:
			if row.begins_with("몸을 숙이면"):
				has_shove = true
			if row.begins_with("뛰어드는 찌르기"):
				has_dive = true
		if rows.size() > 5:
			push_error("ui_shots: select-vincenza 막는 법이 %d줄이다 (5줄 이하여야 한다)" % rows.size())
		if not has_shove:
			push_error("ui_shots: select-vincenza 막는 법에 밀치기 줄이 없다")
		if not has_dive:
			push_error("ui_shots: select-vincenza 막는 법에 뛰어들기 줄이 없다")
	return "연습 선택: 빈첸차 1단(막는 법 5줄 이하 · 밀치기 줄 · 뛰어들기 줄)"


## 계획 202 C2: 젬마(열아홉째)를 1단으로 고른 화면. 막는 법이 5줄 이하이고 버릇 줄이 서야 한다.
func _select_gemma() -> String:
	var trials := Select.load_trials()
	var index := -1
	for i in trials.size():
		if trials[i].resource_path == "res://data/opponents/opponent_19.tres":
			index = i
	if index < 0:
		push_error("ui_shots: select-gemma 상대 목록에 opponent_19가 없다")
		index = 0
	_practice_screen(trials, Select.load_spare_attacks(), CommissionLibrary.load_tree(Select.COMMISSION_DIR))
	_node.call("pick_opponent", index)
	var help := _node.find_child("PatternHelp", true, false) as Label
	if help == null:
		push_error("ui_shots: select-gemma 막는 법 칸(PatternHelp)이 없다")
	else:
		var rows := help.text.split("\n")
		var has_habit := false
		for row in rows:
			if row.begins_with("버릇 — "):
				has_habit = true
		if rows.size() > 5:
			push_error("ui_shots: select-gemma 막는 법이 %d줄이다 (5줄 이하여야 한다)" % rows.size())
		if not has_habit:
			push_error("ui_shots: select-gemma 막는 법에 버릇 줄이 없다")
	return "연습 선택: 젬마 1단(막는 법 5줄 이하 · 버릇 줄)"


## 계획 206 C2: 키멘티(스무째)를 1단으로 고른 화면. 버릇 줄이 서야 한다(줄 수는 help_text가 스스로 줄인다).
func _select_chimenti() -> String:
	var trials := Select.load_trials()
	var index := -1
	for i in trials.size():
		if trials[i].resource_path == "res://data/opponents/opponent_20.tres":
			index = i
	if index < 0:
		push_error("ui_shots: select-chimenti 상대 목록에 opponent_20이 없다")
		index = 0
	_practice_screen(trials, Select.load_spare_attacks(), CommissionLibrary.load_tree(Select.COMMISSION_DIR))
	_node.call("pick_opponent", index)
	var help := _node.find_child("PatternHelp", true, false) as Label
	if help == null:
		push_error("ui_shots: select-chimenti 막는 법 칸(PatternHelp)이 없다")
	else:
		var has_habit := false
		for row in help.text.split("\n"):
			if row.begins_with("버릇 — "):
				has_habit = true
		if not has_habit:
			push_error("ui_shots: select-chimenti 막는 법에 버릇 줄이 없다")
	return "연습 선택: 키멘티 1단(막는 법 · 버릇 줄)"


func _select_many() -> String:
	var trials := Practice.big_trials()
	_practice_screen(trials, Practice.big_spare(), Practice.big_commissions(trials))
	_node.call("pick_opponent", 7)
	var pick := _node.find_child("StyleTierPick", true, false) as OptionButton
	if pick != null:
		pick.item_selected.emit(pick.item_count - 1)
	_node.call("pick_commission", 17)
	return "연습 선택: 상대 12명·의뢰 30개(긴 글), 상대 7의 가장 높은 단, 의뢰 17"


func _select_story() -> String:
	var all: Array[Commission] = CommissionLibrary.load_tree(Select.COMMISSION_DIR)
	var longest := 0
	for i in all.size():
		if Select.story_lines(all[i]) > Select.story_lines(all[longest]):
			longest = i
	_practice_screen(Select.load_trials(), Select.load_spare_attacks(), all)
	_node.call("pick_commission", longest)
	return "연습 선택: 가장 긴 사연(의뢰 %d, 셈 %d줄)" % [longest, Select.story_lines(all[longest]) if not all.is_empty() else 0]


## many,<장>,<x>,<y>,<버튼 줄 수>,<상대 줄>,<의뢰 줄> 과 story,<장>,<놓인 줄>,<칸의 줄>,<내용 높이>,<칸 높이>,<칸 폭>,<셈의 폭>.
func _practice_lines(shot: String) -> void:
	if shot == "select-many":
		var margin := _node.find_child("ScreenMargin", true, false) as Control
		var grid := _node.find_child("TrialGrid", true, false) as Control
		var end := margin.get_global_rect().end.max(_far_edge(_node))
		print("many,%s,%d,%d,%d,%d,%d" % [shot, ceili(end.x), ceili(end.y), ceili(float(grid.get_child_count()) / Select.DRILL_COLUMNS),
				_node.find_children("OpponentPick*", "Button", true, false).size(), _node.find_children("CommissionPick*", "Button", true, false).size()])
	elif shot == "select-story":
		var story := _node.find_child("CommissionStory", true, false) as RichTextLabel
		if story != null:
			print("story,%s,%d,%d,%d,%d,%d,%d" % [shot, story.get_line_count(), story.get_visible_line_count(), story.get_content_height(),
					int(story.size.y), int(story.size.x), Select.STORY_WIDTH])


## shop,<장>,<가게 판의 바닥 y>,<Buy_ 버튼 수>,<꺼진 Buy_ 버튼 수> (계획 R03c 결정 1245 · R03d 결정 1276. 판은 글이 늘면 자라므로 실제 프레임의 바닥을 잰다).
func _shop_lines(shot: String) -> void:
	if not shot.begins_with("closing-shop"):
		return
	var panel := _node.find_child("ShopPanel", true, false) as Control
	var bottom := ceili(panel.get_global_rect().end.y) if panel != null else 99999
	var buttons := _node.find_children("Buy_*", "Button", true, false)
	var off := 0
	for button in buttons:
		if (button as Button).disabled:
			off += 1
	print("shop,%s,%d,%d,%d" % [shot, bottom, buttons.size(), off])


# ---------------------------------------------------------------- 결투

func _duel(commission_path: String, day: DayState = null) -> DuelCore:
	_node = (load(Session.DUEL_PATH) as PackedScene).instantiate()
	_node.set_meta("wear_screen", true)
	_node.set("commission", load(commission_path))
	if day != null:
		_node.set("day", day)
	_node.set("mouse_aim_enabled", false)
	_node.set("rng_seed", 1)
	add_child(_node)
	# 판과 표시를 이 씬이 놓은 값으로 묶는다. add_child 뒤에 끈다: Godot은 _ready 직전에 처리를 다시 켠다.
	_node.set_process(false)
	_node.set_physics_process(false)
	return _node.get("core")


func _big_attack(opponent: OpponentData) -> AttackData:
	for atk in opponent.attacks:
		# 패턴의 뿌리(세 번 베기)는 큰 공격이지만 버릇의 큰 베기가 아니다(결정 426).
		if atk.is_big and atk.chain.is_empty():
			return atk
	for habit in opponent.habits:
		if habit.response != null and habit.response.is_big:
			return habit.response
	return null


## 상대의 상태와 내 칼을 놓고 화면을 한 번 그린다. big_hold면 큰 베기의 예비 동작이 멈춘 자리다.
func _pose(core: DuelCore, distance: int, big_hold: bool, player_state: int, direction: int, height: int, fresh := false) -> void:
	var now := 0.0
	if big_hold:
		var big := _big_attack(core.opponent_data)
		var tell := big.tell_time * (core.opponent_data.close_tell_multiplier if distance == DT.Distance.CLOSE else 1.0)
		now = States.put(core, DT.OpponentState.TELL, big, OpponentMotion.hold_end(tell, core.weapon.parry_window, core.opponent_data), distance)
	else:
		now = States.put(core, DT.OpponentState.IDLE, null, 0.0, distance)
	core.player_state = player_state
	core.player_state_start = now - 1.0
	core.player_state_end = now + 1.0
	core.aim_direction = direction
	core.aim_height = height
	core.attack_direction = direction
	core.attack_height = height
	core.guard_fresh = fresh
	core.guard_enter_time = now if fresh else -INF
	(_node.get_node("OpponentView") as OpponentView).setup(core.opponent_data, core.weapon, core.opponent_has_hat)
	(_node.get_node("PlayerSwordView") as PlayerSwordView).setup()
	_node.set("_display_time", now)
	_node.call("_update_views", 0.0)


func _pair_duel() -> String:
	var core := _duel(FEATHER_PATH)
	_pose(core, DT.Distance.ENGAGE, true, DT.PlayerState.GUARD, DT.Direction.CENTER, DT.Height.MID, true)
	return "교전 큰 베기 hold · 갓 올린 막기 가운데 · 방심 %.2f(견본 0.45) · 엉킴 %.2f(견본 0.30) · 충족도 게이지 없음(견본 0.6)" % [
		core.complacency(), core.bind_gauge()]


func _pair_duel_warn() -> String:
	var core := _duel(FEATHER_PATH)
	_pose(core, DT.Distance.CLOSE, false, DT.PlayerState.READY, DT.Direction.CENTER, DT.Height.MID)
	# 엉킴과 방심의 값은 코어 밖에서 놓지 않는다. 표시만 견본의 경고 장면으로 놓는다(견본도 드문 조합이라고 적었다).
	var hud := _node.get_node("HUD")
	(hud.get("_bind_bar") as DuelHud.BindBar).set_values(0.9, true)
	(hud.get("_bind_warning") as Label).visible = true
	(hud.get("_complacency_bar") as DuelHud.ComplacencyBar).set_values(1.0, false)
	var outline := _node.get_node("PlayerSwordView/Sword/BindWarning") as Line2D
	outline.visible = true
	outline.default_color.a = 1.0
	return "밀착 대기 · 엉킴 0.9 경고와 방심 가득은 표시만 놓음"


func _duel_far() -> String:
	_pose(_duel(FEATHER_PATH), DT.Distance.FAR, false, DT.PlayerState.READY, DT.Direction.CENTER, DT.Height.MID)
	return "멀리 대기(조준 패널이 한 줄 자란다)"


func _duel_close() -> String:
	_pose(_duel(FEATHER_PATH), DT.Distance.CLOSE, false, DT.PlayerState.READY, DT.Direction.CENTER, DT.Height.MID)
	return "밀착 대기"


func _duel_close_bighold() -> String:
	_pose(_duel(FEATHER_PATH), DT.Distance.CLOSE, true, DT.PlayerState.READY, DT.Direction.CENTER, DT.Height.MID)
	return "밀착 큰 베기 hold(칼이 위 가운데 패널 위로)"


func _duel_right_high() -> String:
	_pose(_duel(FEATHER_PATH), DT.Distance.ENGAGE, false, DT.PlayerState.READY, DT.Direction.RIGHT, DT.Height.HIGH)
	return "교전 대기 · 오른쪽 상단 조준(날밑과 조준 패널)"


func _result() -> String:
	var core := _duel(FEATHER_PATH)
	_pose(core, DT.Distance.ENGAGE, false, DT.PlayerState.READY, DT.Direction.CENTER, DT.Height.MID)
	core.ended = true
	core.end_reason = DT.EndReason.TIME_UP
	(_node.get_node("ResultPanel") as ResultPanel).show_result(core, load(FEATHER_PATH))
	return "결과 패널(시간 초과)"


# ---------------------------------------------------------------- 멈춤 화면과 확인 창(계획 S02)
# 찍기 도구는 물리를 꺼 두므로 포커스로는 멈추지 않는다: 멈춤은 pause()를 직접 부른다.

func _pause_practice() -> String:
	_pose(_duel(FEATHER_PATH), DT.Distance.ENGAGE, false, DT.PlayerState.READY, DT.Direction.CENTER, DT.Height.MID)
	_node.call("pause", &"shots")
	return "연습 결투(깃털 자르기) 교전 대기의 멈춤"


## 하루 결투의 멈춤: 처음 화면으로와 노트가 있다.
func _day_duel_paused() -> void:
	var commissions: Array[Commission] = [_scored(FEATHER_PATH, 45, 25, 100), load(USURER_PATH), load(POOR_PATH)]
	var day := _new_day(commissions)
	day.accept()
	_pose(_duel(FEATHER_PATH, day), DT.Distance.ENGAGE, false, DT.PlayerState.READY, DT.Direction.CENTER, DT.Height.MID)
	_node.call("pause", &"shots")


func _pause_day() -> String:
	_day_duel_paused()
	return "하루 결투의 멈춤(처음 화면으로와 노트)"


func _pause_settings() -> String:
	_day_duel_paused()
	(_node.find_child("PauseSettings", true, false) as Button).pressed.emit()
	return "하루 결투의 멈춤 위의 설정 화면"


func _counter_day() -> DayState:
	var commissions: Array[Commission] = [_scored(FEATHER_PATH, 45, 25, 100), load(USURER_PATH), load(POOR_PATH)]
	var day := _new_day(commissions)
	_screen(Session.COUNTER_PATH, day)
	return day


## 쪽으로 듣는 카운터(결정 6011). 찍기 셋은 끝까지 넘기지 않아 들음 표시를 남기지 않는다(결정 6014).
func _screen_paged(day: DayState) -> void:
	_node = (load(Session.COUNTER_PATH) as PackedScene).instantiate()
	_node.set_meta("wear_screen", true)
	_node.set("day", day)
	_node.set("page_mode", DialoguePages.Mode.PAGED)
	add_child(_node)


## data/commissions 트리의 의뢰 경로(정렬) 가운데 쪽 수가 want인 첫 것, want가 0이면 사연이 가장 긴(같으면 앞) 것.
func _pages_path(want: int) -> String:
	var paths: Array[String] = []
	var stack: Array[String] = ["res://data/commissions"]
	while not stack.is_empty():
		var dir_path: String = stack.pop_back()
		for file_name in DirAccess.get_files_at(dir_path):
			if file_name.ends_with(".tres"):
				paths.append(dir_path.path_join(file_name))
		for sub in DirAccess.get_directories_at(dir_path):
			stack.append(dir_path.path_join(sub))
	paths.sort()
	var best := ""
	var best_len := -1
	for path in paths:
		var commission := load(path) as Commission
		if commission == null:
			continue
		if want > 0 and DialoguePages.page_ends(commission.dialogue).size() == want:
			return path
		if want == 0 and commission.dialogue.length() > best_len:
			best_len = commission.dialogue.length()
			best = path
	return best


func _paged_day(path: String) -> DayState:
	var commissions: Array[Commission] = [load(path), load(USURER_PATH), load(POOR_PATH)]
	return _new_day(commissions)


func _counter_pages_first() -> String:
	_screen_paged(_paged_day(_pages_path(3)))
	return "카운터: 쪽이 셋인 사연의 1/3(대답 버튼 · 다 듣는다 · 쪽 표시)"


func _counter_pages_mid() -> String:
	_screen_paged(_paged_day(_pages_path(3)))
	_node.call("next_page")
	return "카운터: 같은 사연의 2/3"


func _counter_pages_longest() -> String:
	_screen_paged(_paged_day(_pages_path(0)))
	for _step in int(_node.call("page_count")) - 2:
		_node.call("next_page")
	return "카운터: 가장 긴 사연의 마지막 앞 쪽(글이 대답 버튼에 닿지 않는가)"


## 대련(계획 043): 카운터에 선 사범의 말풍선 · 조건 글 · "상대:" 줄이 안에 다 서는지.
func _counter_spar() -> String:
	var commissions: Array[Commission] = [load(SPAR_PATH), load(USURER_PATH), load(POOR_PATH)]
	_screen(Session.COUNTER_PATH, _new_day(commissions))
	return "카운터: 대련 의뢰(첫 손님)"


## put 뒤에 advance·tick을 부르지 않는다: 놓은 코어를 걸리면 끝나지 않는 고리다(계획 043 위험 R9).
func _duel_spar_stagger() -> String:
	var core := _duel(SPAR_PATH)
	var now := States.put(core, DT.OpponentState.STAGGER, null, 0.0, DT.Distance.ENGAGE)
	core.record.add({"type": DuelRecord.STAGGER_START, "t": now, "end_time": core.brain.state_end})
	_node.set("_display_time", now)
	_node.call("_update_views", 0.0)
	return "대련 의뢰 · 무너짐 1/3 · 귀띔 '치지 마라'"


func _settle_spar() -> String:
	var commissions: Array[Commission] = [_scored(SPAR_PATH, 32, 18, 100), load(USURER_PATH), load(POOR_PATH)]
	var day := _new_day(commissions)
	day.accept()
	day.finish_duel(_d._record(DT.EndReason.CONDITION))
	_screen(Session.SETTLEMENT_PATH, day)
	return "정산: 대련 100점(고정 점수 의뢰에 사범의 한마디)"

func _quit_confirm() -> String:
	var day := _counter_day()
	QuitConfirm.open(_node, Session.quit_note(day, 0))
	return "카운터 위의 끄기 확인 창(적힌 아침 없음)"


func _menu_counter() -> String:
	var day := _counter_day()
	PauseMenu.open_for_day(_node, day, func() -> void: pass)
	return "카운터의 Esc: 제목 잠깐"


## 연습 결투, 첫 상대(바르톨로 원본)의 이어 베기 예비 동작 중에 멈췄다가 계속해 돌아오기 대기에 든 순간.
## 예비 동작에 놓는 걸음은 pattern_shots.gd의 _pose와 같은 꼴이고, 첫 칸 막기는 뺀다(계속하면 막기가 풀린다).
func _pause_hold() -> String:
	var opponent := Select.load_trials()[0]
	var base: AttackData = null
	for atk in opponent.attacks:
		if not atk.chain.is_empty() and not atk.dive:
			base = atk
			break
	var solo := base.duplicate() as AttackData
	var no_variants: Array[Resource] = []
	solo.variants = no_variants
	var weapon := (load(WEAPON_PATH) as WeaponData).duplicate() as WeaponData
	weapon.close_bind_time = 0.0
	_node = (load(Session.DUEL_PATH) as PackedScene).instantiate()
	_node.set_meta("wear_screen", true)
	_node.set("practice_opponent", opponent.drill(solo))
	_node.set("test_weapon", weapon)
	_node.set("mouse_aim_enabled", false)
	_node.set("rng_seed", 1)
	add_child(_node)
	_node.set_process(false)
	_node.set_physics_process(false)
	var core: DuelCore = _node.get("core")
	core.distance = DT.Distance.ENGAGE
	core.brain.state_end = core.time
	var guard := 0
	while guard < 1200 and core.brain.state != DT.OpponentState.TELL:
		core.tick(DELTA)
		guard += 1
	if core.brain.state != DT.OpponentState.TELL:
		return "예비 동작이 오지 않음"
	var until := core.brain.state_start + HOLD_PROGRESS * (core.brain.state_end - core.brain.state_start)
	while core.time < until and core.brain.state == DT.OpponentState.TELL:
		core.tick(DELTA)
	_node.set("_display_time", core.time)
	_node.call("_update_views", 0.0)
	_node.call("pause", &"shots")
	_node.call("resume")
	return "%s · 이어 베기 예비 동작 중 멈춤 뒤 계속: 돌아오기 대기(물리 걸음이 꺼져 끝나지 않는다)" % solo.attack_name


## 법정 대리(계획 046): 5일차 카운터의 첫 손님. 사연 문단 둘 · 조건 글 · "상대:" 줄이 말풍선 안에 서는지(결투 씬이 없어 tick이 없다).
func _counter_court() -> String:
	var commissions: Array[Commission] = [load(COURT_PATH), load(NOBLE_PATH), load(POOR_PATH)]
	var day := _new_day(commissions)
	day.day_number = 5
	_screen(Session.COUNTER_PATH, day)
	return "카운터: 5일차 법정 대리(체칠리아, 그림)"


## 귀족의 궂은일(계획 046): 소문 줄 · 흥정 줄 · "상대:" 줄이 말풍선 안에 서는지.
func _counter_noble() -> String:
	var commissions: Array[Commission] = [load(NOBLE_PATH), load(COURT_PATH), load(POOR_PATH)]
	var day := _new_day(commissions)
	day.day_number = 7
	_screen(Session.COUNTER_PATH, day)
	return "카운터: 7일차 귀족의 궂은일(레안드로, 그림)"


## 둘이 함께(계획 047): 6일차의 첫 손님. 베아트리체가 말하고 굴리엘모가 뒤에 흐리게 선다. 뒤의 사람이 말하는 쪽의 그림 · 말풍선 · 버튼을 가리지 않는지.
func _pair_counter_day() -> DayState:
	var commissions: Array[Commission] = [load(PAIR_HATTER_PATH), load(USURER_PATH), load(POOR_PATH)]
	var day := _new_day(commissions)
	day.day_number = 6
	return day


func _counter_pair() -> String:
	_screen(Session.COUNTER_PATH, _pair_counter_day())
	return "카운터: 6일차 둘이 함께(베아트리체가 말하고 굴리엘모가 뒤에)"


func _counter_pair_other() -> String:
	var day := _pair_counter_day()
	day.switch_side()
	_screen(Session.COUNTER_PATH, day)
	return "카운터: 6일차 쪽을 바꾼 하루(굴리엘모가 말하고 베아트리체가 뒤에)"


func _counter_pair_haggled() -> String:
	var day := _pair_counter_day()
	day.haggle(0)
	_screen(Session.COUNTER_PATH, day)
	return "카운터: 6일차 값을 부른 뒤(SwitchSide가 꺼진 채)"


func _counter_after_hatter() -> String:
	var commissions: Array[Commission] = [load(AFTER_HATTER_PATH), load(USURER_PATH), load(POOR_PATH)]
	var day := _new_day(commissions)
	day.day_number = 7
	day.flags = PackedStringArray(["sided_hatter"])
	_screen(Session.COUNTER_PATH, day)
	return "카운터: 7일차 뒷이야기 — 굴리엘모가 칼 든 손을 맡긴다"


func _counter_after_baker() -> String:
	var commissions: Array[Commission] = [load(AFTER_BAKER_PATH), load(USURER_PATH), load(POOR_PATH)]
	var day := _new_day(commissions)
	day.day_number = 7
	day.flags = PackedStringArray(["sided_baker"])
	_screen(Session.COUNTER_PATH, day)
	return "카운터: 7일차 뒷이야기 — 베아트리체가 져 달라 한다"


## 모자를 쓴 굴리엘모의 밀착(045b의 모자 한계). put 뒤에 advance · tick을 부르지 않는다(위험 R9).
func _duel_close_hat() -> String:
	_pose(_duel(PAIR_HATTER_PATH), DT.Distance.CLOSE, false, DT.PlayerState.READY, DT.Direction.CENTER, DT.Height.MID)
	return "밀착 대기 · 모자를 쓴 굴리엘모"


## 버티기와 속편(계획 048): 새 손님. 3일차(계획 049가 4일차에서 옮겼다) · 5 · 6일차. 사연(문단 둘) · 조건 글 · "상대:" 줄 · 흥정 줄이 말풍선 안에 서는지.
func _counter_close_baker() -> String:
	var commissions: Array[Commission] = [load(CLOSE_BAKER_PATH), load(USURER_PATH), load(POOR_PATH)]
	var day := _new_day(commissions)
	day.day_number = 3
	_screen(Session.COUNTER_PATH, day)
	return "카운터: 3일차 둘째 손님 — 굴리엘모의 받아 주기(브루노)"


func _counter_rival_milliner() -> String:
	var commissions: Array[Commission] = [load(RIVAL_MILLINER_PATH), load(USURER_PATH), load(POOR_PATH)]
	var day := _new_day(commissions)
	day.day_number = 5
	_screen(Session.COUNTER_PATH, day)
	return "카운터: 5일차 클라라의 맞수(베아트리체 1단, 칼 든 팔)"


func _counter_dun_master() -> String:
	var commissions: Array[Commission] = [load(DUN_MASTER_PATH), load(USURER_PATH), load(POOR_PATH)]
	var day := _new_day(commissions)
	day.day_number = 6
	day.flags = PackedStringArray(["sparred_master"])
	_screen(Session.COUNTER_PATH, day)
	return "카운터: 6일차 비토리오의 독촉(대련을 맡은 하루, 소문 −)"


## 받아냄을 기록에 더한 뒤 화면만 그린다(States.put · advance · tick 없음, 위험 R9).
func _hold_screen(count: int, path := CLOSE_BAKER_PATH) -> void:
	var core := _duel(path)
	for i in count:
		core.record.add({"type": DuelRecord.STRIKE, "t": 1.0 + i, "result": DT.StrikeResult.BLOCKED, "braced": false})
	_node.call("_update_views", 0.0)


func _duel_hold_early() -> String:
	_hold_screen(5)
	return "버티기의 결투 · 받는 마디 중간(받아냄 5/12 · 아직입죠)"


func _duel_hold_full() -> String:
	_hold_screen((load(CLOSE_BAKER_PATH) as Commission).conditions[0].blocks_needed)
	return "버티기의 결투 · 게이지가 찬 뒤(받아냄 12/12 · 이제 치십쇼)"


## 빨래터의 넬라(계획 049): 6일차 셋째 손님, 토마소의 일을 맡은 하루. 사연(문단 둘) · 조건 글 · "상대:" 줄 · 소문 · 흥정 줄이 말풍선 안에 서는지.
func _counter_washer_ledger() -> String:
	var commissions: Array[Commission] = [load(WASHER_LEDGER_PATH), load(USURER_PATH), load(POOR_PATH)]
	var day := _new_day(commissions)
	day.day_number = 6
	day.flags = PackedStringArray(["tomaso_helped", "sparred_master"])
	_screen(Session.COUNTER_PATH, day)
	return "카운터: 6일차 셋째 손님 — 세탁부 넬라의 받아 주기(로렌초 1단)"


func _counter_washer_taken() -> String:
	var commissions: Array[Commission] = [load(WASHER_LEDGER_PATH), load(USURER_PATH), load(POOR_PATH)]
	var day := _new_day(commissions)
	day.day_number = 6
	day.flags = PackedStringArray(["tomaso_helped", "sparred_master"])
	day.take_extra()
	_screen(Session.COUNTER_PATH, day)
	return "카운터: 6일차 넬라 — 덤 주문을 맡은 뒤(받아 주기 + 찌르기 금지)"


func _duel_hold_ledger() -> String:
	_hold_screen(9, WASHER_LEDGER_PATH)
	return "넬라의 결투 · 받아냄 9/10 · 아직이에요가 막대 곁의 자리에 잘리지 않는다"


func _duel_hold_untouched() -> String:
	_hold_screen(4, R10A_HOLD_PATH)
	return "받아 주기 + 맞음 금지의 결투 · 받아냄 4/6 · 조건 넷째 줄 밑의 게이지"


func _extra_day() -> DayState:
	var commissions: Array[Commission] = [load(R10B_HOLD_PATH), load(USURER_PATH), load(POOR_PATH)]
	return _new_day(commissions)


func _counter_extra() -> String:
	_screen(Session.COUNTER_PATH, _extra_day())
	return "카운터: 덤 주문 — 맡기 전(코르넬리아 · 받아 주기 + 찌르기 금지)"


func _counter_extra_taken() -> String:
	var day := _extra_day()
	day.take_extra()
	_screen(Session.COUNTER_PATH, day)
	return "카운터: 덤 주문 — 맡은 뒤(코르넬리아 · 받아 주기 + 찌르기 금지)"


## 막힘 여덟 + 20초 가운데 찌르기 유효타(몸통): 본 조건 100에서 찌르기 감점 25 → 75점 · 덤 주문 놓침.
func _settle_extra() -> String:
	var day := _extra_day()
	day.take_extra()
	day.accept()
	var record: DuelRecord = _d._record(DT.EndReason.CONDITION)
	for i in 8:
		record.add({"type": DuelRecord.STRIKE, "t": 3.0 + 2.0 * i, "result": DT.StrikeResult.BLOCKED, "situation": -1, "recovery": 0.0})
	record.add({"type": DuelRecord.ATTACK, "t": 20.0, "result": DT.AttackResult.HIT, "part": DT.Part.TORSO, "direction": DT.Direction.CENTER,
		"height": DT.Height.MID, "distance": DT.Distance.ENGAGE, "pressed_distance": DT.Distance.ENGAGE, "lunge": false})
	day.finish_duel(record)
	_screen(Session.SETTLEMENT_PATH, day)
	return "정산: 덤 주문을 놓침 — 75점, 팁 최대 30"


## 계획 056: 속편과 재대결의 카운터 넷과 연습 카드의 자세 칸. 일정은 쓰지 않는다(날 번호와 플래그를 직접 준다).
func _counter_sequel(path: String, day_number: int, flags: Array, note: String) -> String:
	var commissions: Array[Commission] = [load(path), load(USURER_PATH), load(POOR_PATH)]
	var day := _new_day(commissions)
	day.day_number = day_number
	day.flags = PackedStringArray(flags)
	_screen(Session.COUNTER_PATH, day)
	return note


func _counter_proxy_challenge() -> String:
	return _counter_sequel(PROXY_CHALLENGE_PATH, 9, [], "카운터: 9일차 — 건너편 의뢰소 세라피나의 도전장(첫 피, 흥정 없음)")


func _counter_return_hatter() -> String:
	return _counter_sequel(RETURN_HATTER_PATH, 8, ["sided_hatter"], "카운터: 8일차 — 그녀 편을 든 뒤 베아트리체가 모자 셋을 부탁한다(대련)")


func _counter_return_baker() -> String:
	return _counter_sequel(RETURN_BAKER_PATH, 8, ["sided_baker"], "카운터: 8일차 — 그의 편을 든 뒤 굴리엘모가 빵 줄의 첫 피를 부탁한다")


func _counter_washer_hand() -> String:
	return _counter_sequel(WASHER_HAND_PATH, 10, ["washer_done"], "카운터: 10일차 — 세탁부 넬라의 손등(칼 든 손, 스침도)")


## 연습 카드의 자세 칸: 의뢰가 자세를 바꾼 카드(대련 — 강조색)를 고른다.
func _select_posture() -> String:
	var all: Array[Commission] = CommissionLibrary.load_tree(Select.COMMISSION_DIR)
	var picked := 0
	for i in all.size():
		if all[i].resource_path == SPAR_PATH:
			picked = i
	_practice_screen(Select.load_trials(), Select.load_spare_attacks(), all)
	_node.call("pick_commission", picked)
	return "연습 선택: 자세를 바꾼 의뢰의 카드(의뢰 %d)" % picked


## 계획 057: 2주차의 새 의뢰 여섯의 카운터. 날 번호는 초안 날이다(일정은 쓰지 않는다 — 059가 앉힌다).
func _counter_swarm_customs() -> String:
	return _counter_sequel(SWARM_CUSTOMS_PATH, 8, [], "카운터: 8일차 — 양봉가 체칠리아의 분봉(대련, 코르넬리아 1단)")


func _counter_spice_armband() -> String:
	return _counter_sequel(SPICE_ARMBAND_PATH, 9, [], "카운터: 9일차 — 향신료 상인 실비오의 완장(칼 든 팔, 스침도, 코르넬리아 1단)")


func _counter_customs_boots() -> String:
	return _counter_sequel(CUSTOMS_BOOTS_PATH, 11, [], "카운터: 11일차 — 세관 검사관 코르넬리아의 장화(다리, 흥정 줄 없음, 로렌초 4단)")


func _counter_dance_beat() -> String:
	return _counter_sequel(DANCE_BEAT_PATH, 12, [], "카운터: 12일차 — 무용 교사 오르솔라의 박자(첫 피, 아고스티노 5단)")


func _counter_bet_falls() -> String:
	return _counter_sequel(BET_FALLS_PATH, 13, [], "카운터: 13일차 — 노름꾼 가스파로의 내기(대련, 굴리엘모 4단, 소문 음수)")


func _counter_noble_ledger() -> String:
	return _counter_sequel(NOBLE_LEDGER_PATH, 14, [], "카운터: 14일차 — 젊은 백작 레안드로의 앙갚음(칼 든 손, 궂은일, 세라피나 5단)")


func _counter_boar_drive() -> String:
	return _counter_sequel(BOAR_DRIVE_PATH, 12, [], "카운터: 12일차 — 멧돼지 몰이(058c, 의뢰인 그림 없음 — 색 도형, 모자, 멧돼지 7 · 3)")


func _counter_lace_seq() -> String:
	return _counter_sequel(LACE_1_PATH, 36, [], "카운터: 36일차 — 멋쟁이 로렌초의 레이스(차례 + 밀착에서 끝내기, 코르넬리아 6단)")


func _counter_phys_bell() -> String:
	return _counter_sequel(PHYSICIAN_1_PATH, 64, [], "카운터: 64일차 — 의사 타데오의 대련(자세 칸 4 · 종 전에 끝내기, 페루초 5단)")


func _counter_phys3_bell() -> String:
	return _counter_sequel(PHYSICIAN_3_PATH, 74, [], "카운터: 74일차 — 의사 타데오의 마지막 판(첫 피 + 종 전에 끝내기, 사범 6단)")


func _counter_relic_extra() -> String:
	return _counter_sequel(RELIC_1_PATH, 62, [], "카운터: 62일차 — 베네데토의 덤 주문(맞지 않기, 띠 2)")


func _counter_dice_extra() -> String:
	return _counter_sequel(CUSTOMS_DICE_PATH, 72, [], "카운터: 72일차 — 가스파로의 덤 주문(코앞에서 끝내기, 띠 2)")


## 계획 R03: 부상의 화면 여섯. 규칙은 실제 data/economy_rules.tres(1일차부터 결투 하나)다.
## 첫머리의 글 판을 본 차림(story.prologue)이다 — 장이 켜져도 기존 카운터 · 폐점 장이 글 판 없이 그대로 찍힌다(계획 066 1630). 장이 꺼진 동안은 아무것도 바꾸지 않는다.
func _real_first_day() -> DayState:
	var day := DayState.new(load(Session.ECONOMY_PATH), load(Session.DAY_PATH), load(Session.CATALOG_PATH),
		load(Session.SCHEDULE_PATH), load(Session.REPUTATION_PATH))
	day.flags.append(STORY_SEEN)
	return day


func _five_for_injury() -> Array[Commission]:
	var list_of: Array[Commission] = [_scored(FEATHER_PATH, 45, 25, 60), load(USURER_PATH), load(POOR_PATH), load(COURT_PATH), load(NOBLE_PATH)]
	return list_of


func _counter_injury_risk() -> String:
	_screen(Session.COUNTER_PATH, _real_first_day())
	return "카운터: 실제 1일차의 첫 카운터(문밖 2 · 남은 결투 3) — 대가의 줄과 돌려보내기의 줄이 함께"


func _counter_injury_spared() -> String:
	var list_of: Array[Commission] = [load("res://data/commissions/throw_match.tres"), load(FEATHER_PATH), load("res://data/commissions/first_blood.tres")]
	_screen(Session.COUNTER_PATH, _new_day(list_of))
	return "카운터: 져 달라는 의뢰가 첫 손님인 손님 셋의 날 — 줄지 않는다는 줄"


func _settle_injury_cut() -> String:
	var list_of: Array[Commission] = [_scored(FEATHER_PATH, 45, 25, 60), load(USURER_PATH), load(POOR_PATH)]
	var day := _new_day(list_of)
	day.accept()
	day.finish_duel(_d._record(DT.EndReason.PLAYER_DEFEATED))
	_screen(Session.SETTLEMENT_PATH, day)
	return "정산: 손님 셋의 날 첫 판에서 다침 — 꼬리와 분모 1/2"


func _settle_injury_closed() -> String:
	var day := _real_first_day()
	day.accept()
	day.finish_duel(_d._record(DT.EndReason.CONDITION))
	day.proceed()
	day.accept()
	day.finish_duel(_d._record(DT.EndReason.PLAYER_DEFEATED))
	_screen(Session.SETTLEMENT_PATH, day)
	return "정산: 실제 1일차의 둘째 판(깃털)에서 다침 — 문밖의 손님 1명은 돌아간다"


func _counter_after_injury() -> String:
	var day := _new_day(_five_for_injury())
	day.accept()
	day.finish_duel(_d._record(DT.EndReason.PLAYER_DEFEATED))
	day.proceed()
	_screen(Session.COUNTER_PATH, day)
	return "카운터: 손님 다섯의 날 첫 판에서 다친 뒤 — InjuryNote와 오늘 남은 결투 1"


func _closing_injury() -> String:
	var day := _new_day(_five_for_injury())
	day.accept()
	day.finish_duel(_d._record(DT.EndReason.PLAYER_DEFEATED))
	day.proceed()
	day.accept()
	day.finish_duel(_d._record(DT.EndReason.CONDITION))
	day.proceed()
	_screen(Session.CLOSING_PATH, day)
	return "폐점: 다쳐서 결투가 줄어 못 만난 손님 3명"


## 계획 R03c: 막는 물건의 화면 넷. 규칙 · 목록은 실제 파일이고 1일차의 보수만 고정 점수(_scored)다.
func _closing_shop_ward() -> String:
	var list_of: Array[Commission] = [load("res://data/commissions/first_blood.tres"), _scored(FEATHER_PATH, 45, 25, 100), load("res://data/commissions/throw_match.tres")]
	var day := _new_day(list_of)
	day.accept()
	day.finish_duel(_d._record(DT.EndReason.PLAYER_DEFEATED))
	day.proceed()
	day.accept()
	day.finish_duel(_d._record(DT.EndReason.CONDITION))
	day.proceed()
	_screen(Session.CLOSING_PATH, day)
	_node.call("show_page", Closing.Page.SHOP)
	return "폐점 가게 쪽: 새 1일차(소지금 100)에서 첫 피를 다쳐 지고 깃털 만점 — 소지금 %d, 가게에 새 물건과 '새로 들어왔다'" % day.money


## 물건을 가진 실제 2일차의 아침. 첫 두 손님이 줄이지 않는 의뢰가 아닌 주사위를 고른다.
func _ward_morning(seed_value: int) -> DayState:
	var day := _real_first_day()
	day.restore({"version": DayState.SAVE_VERSION, "day": 2, "money": 999, "owned": ["injury_ward"],
		"reputation": 20, "dice_seed": seed_value, "flags": ["event.injury_duel_lost", STORY_SEEN]})
	return day


func _ward_day() -> DayState:
	var chosen := 7
	for seed_value in range(1, 80):
		var probe := _ward_morning(seed_value)
		if probe.current_commission() == null or probe.current_commission().spares_injury_duel():
			continue
		probe.accept()
		probe.finish_duel(_d._record(DT.EndReason.PLAYER_DEFEATED))
		probe.proceed()
		if probe.phase == DayState.Phase.COUNTER and probe.current_commission() != null and not probe.current_commission().spares_injury_duel():
			chosen = seed_value
			break
	return _ward_morning(chosen)


func _counter_ward() -> String:
	_screen(Session.COUNTER_PATH, _ward_day())
	return "카운터: 붕대와 부목을 가진 실제 2일차의 첫 카운터 — 다쳐도 이번에는 결투가 줄지 않는다는 줄"


func _ward_lost_day() -> DayState:
	var day := _ward_day()
	day.accept()
	day.finish_duel(_d._record(DT.EndReason.PLAYER_DEFEATED))
	return day


func _settle_ward() -> String:
	_screen(Session.SETTLEMENT_PATH, _ward_lost_day())
	return "정산: 물건을 가진 2일차 첫 판에서 다침 — 막아서 결투는 그대로(꼬리, 분모 1/3)"


func _counter_ward_used() -> String:
	var day := _ward_lost_day()
	day.proceed()
	_screen(Session.COUNTER_PATH, day)
	return "카운터: 막은 뒤의 둘째 카운터 — WardNote, AcceptNote는 R03의 글, 오늘 남은 결투 2"


## 계획 R03d: 폐점 두 쪽의 새 장 다섯. 실제 규칙 · 목록 · 1일차이고 결투는 돌리지 않고 기록만 넣는다(CONDITION은 해낸 판, 첫 판만 지는 판이다).
func _real_closing(lost_first: bool, owned_ids: Array = [], day_number := 1) -> DayState:
	var day := _real_first_day()
	if day_number > 1 or not owned_ids.is_empty():
		day.restore({"version": DayState.SAVE_VERSION, "day": day_number, "money": 999, "owned": owned_ids,
			"reputation": 20, "dice_seed": 7, "flags": ["event.injury_duel_lost", STORY_SEEN] if not owned_ids.is_empty() else [STORY_SEEN]})
	var first := true
	var guard := 0
	while day.phase != DayState.Phase.CLOSING and guard < 30:
		if day.phase == DayState.Phase.COUNTER:
			day.accept()
			day.finish_duel(_d._record(DT.EndReason.PLAYER_DEFEATED if lost_first and first else DT.EndReason.CONDITION))
			first = false
		elif day.phase == DayState.Phase.SETTLEMENT:
			day.proceed()
		guard += 1
	return day


func _all_upgrade_ids() -> Array:
	var ids: Array = []
	for item in (load(Session.CATALOG_PATH) as UpgradeCatalog).upgrades:
		ids.append(String(item.id))
	return ids


func _closing_result_new() -> String:
	var day := _real_closing(true)
	_screen(Session.CLOSING_PATH, day)
	return "폐점 장부 쪽: 실제 1일차에서 첫 판을 져서 붕대와 부목이 열린 날 — 앞 버튼 '새 물건을 본다'(오늘 열린 %s)" % str(day.unlocked_today())


func _closing_shop_locked() -> String:
	var day := _real_closing(false)
	_screen(Session.CLOSING_PATH, day)
	_node.call("show_page", Closing.Page.SHOP)
	return "폐점 가게 쪽: 다치지 않은 실제 1일차(소지금 %d) — 잠긴 물건이 줄로 서 있다(붕대와 부목 · 낙법 수련)" % day.money


func _closing_result_done() -> String:
	var day := _real_closing(false, _all_upgrade_ids(), 3)
	_screen(Session.CLOSING_PATH, day)
	return "폐점 장부 쪽: 오래 가는 물건을 다 가진 3일차 — '다음 날을 연다'와 곁의 '가게를 둘러본다'"


func _closing_shop_done() -> String:
	var day := _real_closing(false, _all_upgrade_ids(), 3)
	_screen(Session.CLOSING_PATH, day)
	_node.call("show_page", Closing.Page.SHOP)
	return "폐점 가게 쪽: 오래 가는 물건을 다 가진 3일차 — 하루치 말고는 '샀다'"


## 일곱째부터는 판 밖이라 여섯째까지의 여유를 눈으로 본다. 여섯째는 실제 첫 물건의 사본이고 소지금을 채워 살 수 있게 한다.
func _closing_shop_six() -> String:
	var catalog := load(Session.CATALOG_PATH) as UpgradeCatalog
	var typed: Array[UpgradeData] = []
	typed.append_array(catalog.upgrades)
	var sixth := typed[0].duplicate(true) as UpgradeData
	sixth.id = &"sixth_demo"
	sixth.display_name = "여섯째 물건"
	typed.append(sixth)
	var six := UpgradeCatalog.new()
	six.upgrades = typed
	var data := DayData.new()
	var list_of: Array[Commission] = [_scored(FEATHER_PATH, 45, 25, 100), load("res://data/commissions/first_blood.tres")]
	data.commissions = list_of
	var day := DayState.new(load(Session.ECONOMY_PATH), data, six, null, load(Session.REPUTATION_PATH))
	for i in 2:
		day.accept()
		day.finish_duel(_d._record(DT.EndReason.CONDITION))
		day.proceed()
	day.money = 999
	_screen(Session.CLOSING_PATH, day)
	_node.call("show_page", Closing.Page.SHOP)
	return "폐점 가게 쪽: 실제 목록 + 여섯째 사본 — 장비 탭의 판 바닥"


## 계획 089 C2(결정 2668): 갈래 탭의 장 셋. 실제 목록 · 소지금 2000의 3일차이고 탭을 눌러 그 갈래의 줄을 찍는다.
func _closing_shop_tab(key: String, open_flag := "") -> String:
	var day := _real_closing(false, [], 3)
	day.money = 2000
	if open_flag != "":
		day.flags.append(open_flag)
	_screen(Session.CLOSING_PATH, day)
	_node.call("show_page", Closing.Page.SHOP)
	(_node.find_child("ShopTab_%s" % key, true, false) as Button).pressed.emit()
	return "폐점 가게 쪽: 실제 목록 · 소지금 2000의 3일차 — 탭 '%s'" % key


## 계획 108 2h: 2막 표시가 선 가게 쪽. 가진 것 0(gear) / 들이기 · 수련을 가진 3일차(apprentice) — 둘째 열림 · 숙소 잠김.
func _closing_shop_act2_gear() -> String:
	return _closing_shop_tab("gear", "story.act.2")


func _closing_shop_act2_apprentice() -> String:
	var day := _real_closing(false, ["apprentice_hire", "apprentice_drill"], 3)
	day.money = 2500
	day.flags.append("story.act.2")
	_screen(Session.CLOSING_PATH, day)
	_node.call("show_page", Closing.Page.SHOP)
	(_node.find_child("ShopTab_apprentice", true, false) as Button).pressed.emit()
	return "폐점 가게 쪽: 들이기 · 수련을 가진 3일차 + 2막 표시 — 견습 탭(둘째 열림 · 숙소 잠김)"


func _closing_shop_tab_gear() -> String:
	return _closing_shop_tab("gear")


func _closing_shop_tab_training() -> String:
	return _closing_shop_tab("training")


func _closing_shop_tab_interior() -> String:
	return _closing_shop_tab("interior")


## 하루치만 살 수 있는 밤의 장부 쪽(결정 2669). 실제 목록에서 오래 가는 물건을 다 가진 3일차 — 꽃은 폐점에 들어서며 빠져 있다.
func _closing_result_daily_only() -> String:
	var day := _real_closing(false, _all_upgrade_ids(), 3)
	_screen(Session.CLOSING_PATH, day)
	return "폐점 장부 쪽: 하루치만 살 수 있는 밤 — 앞 버튼 '다음 날을 연다', 곁 버튼 '가게를 둘러본다'"


## 계획 R03b: 이야기 손님의 화면 여섯. 실제 규칙 · 일정 · 목록이고 결투는 돌리지 않고 기록만 넣는다(마감 날과 가득 찬 폐점만 손으로 만든 일정).
## 아침의 플래그는 제때 걸었거나(6일차) 6일차에 다쳐 넬라를 못 만났거나(7일차) 2일차에 토마소를 돌려보낸(5일차 — 토마소의 뜸 3일 뒤) 길이다(T308 (아)의 줄과 같다). 2일차의 장은 실제 첫 카운터라 플래그가 없다.
## 계획 R03e: 5일차의 장은 토마소를 한 번 돌려보낸 가게의 둘째 카운터라 돌려보내면 닫힌다("이 일은 돌려보내면 다시 오지 않는다").
const TALE_FLAGS_6 := ["tomaso_helped", "sparred_master"]
const TALE_FLAGS_7 := ["tomaso_helped", "sparred_master", "sided_hatter", "dunned_master"]
const TALE_FLAGS_5 := ["tale_later.first_blood_poor.5", "sparred_master"]


func _tale_morning(day_number: int, flags_value: Array) -> DayState:
	var day := _real_first_day()
	day.restore({"version": DayState.SAVE_VERSION, "day": day_number, "money": 999, "owned": [],
		"reputation": 20, "dice_seed": 7, "flags": flags_value + [STORY_SEEN]})
	return day


## 앞 count명을 맡아 치르고 다음 손님의 카운터에 선다(lose_first면 첫 판은 진다).
func _tale_meet(day: DayState, count: int, lose_first := false) -> void:
	for step in count:
		day.accept()
		day.finish_duel(_d._record(DT.EndReason.PLAYER_DEFEATED if lose_first and step == 0 else DT.EndReason.CONDITION))
		day.proceed()


## 폐점까지 맡아 치른다(lose_first면 첫 판은 진다).
func _tale_to_closing(day: DayState, lose_first: bool) -> void:
	var first := true
	var guard := 0
	while day.phase != DayState.Phase.CLOSING and guard < 30:
		if day.phase == DayState.Phase.COUNTER:
			day.accept()
			day.finish_duel(_d._record(DT.EndReason.PLAYER_DEFEATED if lose_first and first else DT.EndReason.CONDITION))
			first = false
		elif day.phase == DayState.Phase.SETTLEMENT:
			day.proceed()
		guard += 1


## 지금 손님이 client가 될 때까지 앞 손님을 치른다.
func _tale_to_client(day: DayState, client: String) -> void:
	var guard := 0
	while day.phase == DayState.Phase.COUNTER and day.current_commission().client_name != client and guard < 10:
		_tale_meet(day, 1)
		guard += 1


func _tale_note_of(day: DayState) -> String:
	return "꼬리표 %d · 다시 올 날 %d · 지금 손님 %s" % [day.tale_tag(), day.tale_decline_back_day(), day.current_commission().client_name]


## 마감이 있는 이야기와 되풀이 손님으로 손으로 만든 일정. tales의 칸은 (이야기 id, 의뢰 경로, 첫날, 마감 날)이다.
func _tale_hand_day(items_paths: Array, tale_specs: Array, day_number: int) -> DayState:
	var items: Array[Commission] = []
	for path in items_paths:
		items.append(load(String(path)) as Commission)
	var base := DayData.new()
	base.commissions = items
	base.base_guests = items.size()
	var tales: Array[TaleData] = []
	for spec: Array in tale_specs:
		var tale := TaleData.new()
		tale.id = StringName(spec[0])
		tale.commission = load(String(spec[1])) as Commission
		tale.from_day = int(spec[2])
		tale.until_day = int(spec[3])
		tales.append(tale)
	var days: Array[DayData] = [base]
	var schedule := DaySchedule.new()
	schedule.days = days
	schedule.tales = tales
	var day := DayState.new(load(Session.ECONOMY_PATH), base, load(Session.CATALOG_PATH), schedule, load(Session.REPUTATION_PATH))
	if day_number > 1:
		day.restore({"version": DayState.SAVE_VERSION, "day": day_number, "money": 999, "owned": [],
			"reputation": 20, "dice_seed": 7, "flags": []})
	return day


func _counter_tale_first() -> String:
	var day := _tale_morning(6, TALE_FLAGS_6)
	_tale_meet(day, 2)
	_screen(Session.COUNTER_PATH, day)
	return "카운터: 실제 6일차(제때의 플래그) 앞의 둘을 치른 뒤 셋째 — 첫날의 이야기라 꼬리표는 없고 TaleNote만 (%s)" % _tale_note_of(day)


func _closing_tale_waiting() -> String:
	var day := _tale_morning(6, TALE_FLAGS_6)
	_tale_to_closing(day, true)
	_screen(Session.CLOSING_PATH, day)
	return "폐점 장부 쪽: 실제 6일차 첫 판에서 다치고 둘째 판 뒤 — MissedLine과 ReturnLine (다시 올 손님 %s)" % str(day.closing_summary().get("tales_waiting"))


func _counter_tale_return() -> String:
	var day := _tale_morning(7, TALE_FLAGS_7)
	_tale_meet(day, 1)
	_screen(Session.COUNTER_PATH, day)
	return "카운터: 6일차에 넬라를 못 만난 7일차 — 첫 손님을 치른 뒤 둘째의 '다시 온 손님' (%s)" % _tale_note_of(day)


func _counter_tale_putoff() -> String:
	var day := _tale_morning(5, TALE_FLAGS_5)
	_tale_meet(day, 1)
	_screen(Session.COUNTER_PATH, day)
	return "카운터: 2일차에 토마소를 돌려보낸 5일차 — 첫 손님을 치른 뒤 둘째의 토마소: '지난번에 돌려보냈다'와 닫힘의 TaleNote (%s)" % _tale_note_of(day)


func _counter_tale_once() -> String:
	var day := _tale_morning(2, [])
	_screen(Session.COUNTER_PATH, day)
	return "카운터: 실제 2일차의 첫 카운터 — 토마소의 TaleNote '5일차에 한 번 더 온다' (%s)" % _tale_note_of(day)


## 계획 059: 2주차 아침의 카운터 셋. 1주차를 제때 걸은 가게의 플래그(T193의 SIX_FLAGS)로 실제 일정의 첫 손님에 선다.
const WEEK2_FLAGS := ["tomaso_helped", "sparred_master", "sided_hatter", "dunned_master", "washer_done", "baker_helped"]


func _counter_week2(day_number: int) -> String:
	var day := _tale_morning(day_number, WEEK2_FLAGS)
	_screen(Session.COUNTER_PATH, day)
	return "카운터: 실제 %d일차 아침(제때의 플래그) 첫 손님 (%s)" % [day_number, _tale_note_of(day)]


func _counter_week2_day08() -> String:
	return _counter_week2(8)


func _counter_week2_day12() -> String:
	return _counter_week2(12)


func _counter_week2_day14() -> String:
	return _counter_week2(14)


func _counter_tale_lastday() -> String:
	var poor := load(POOR_PATH) as Commission
	var day := _tale_hand_day(["res://data/commissions/first_blood.tres", FEATHER_PATH, USURER_PATH, SPAR_PATH, "res://data/commissions/throw_match.tres"],
		[["deadline_demo", POOR_PATH, 2, 4]], 4)
	_tale_to_client(day, poor.client_name)
	_screen(Session.COUNTER_PATH, day)
	return "카운터: 손으로 만든 일정의 마감 날(4일차 — 토마소가 2~4일차의 마감 있는 이야기) — '오늘까지인 일'과 TaleNote (%s)" % _tale_note_of(day)


func _closing_tale_full() -> String:
	var day := _tale_hand_day([POOR_PATH, "res://data/commissions/first_blood.tres", FEATHER_PATH, USURER_PATH, SPAR_PATH, "res://data/commissions/throw_match.tres"],
		[["full_poor", POOR_PATH, 1, 0], ["full_spar", SPAR_PATH, 1, 0]], 1)
	day.decline()
	_tale_to_closing(day, false)
	_screen(Session.CLOSING_PATH, day)
	var summary := day.closing_summary()
	return "폐점 장부 쪽: 결과 %s · 돌려보낸 손님 %s · 만나지 못한 손님 %s · 다시 올 손님 %s (가장 줄이 많은 폐점)" % [str(summary.get("duels")),
		str((summary.get("declined", []) as Array).size()), str(summary.get("missed")), str(summary.get("tales_waiting"))]


## 계획 090 C3: closing-tale-full의 하루 그대로(여섯 칸) 뒤에 칸 둘을 더 붙인다. 여덟 칸이면 하루 손님 수가 일곱(평판 별의 -1)이라 견습의 자리 4~6 가운데 SPAR(이야기)는 못 맡고
## throw_match(가장 긴 이름) + 첫 붙인 칸 = 둘을 맡는다(둘째 붙인 칸은 손님 수 밖 채움). 붙인 칸은 맡을 수 있는 의뢰 가운데 의뢰인 이름이 가장 긴 것(이름 순 → 경로 순).
func _closing_result_apprentice_full() -> String:
	var throw_path := "res://data/commissions/throw_match.tres"
	var base_paths := [POOR_PATH, "res://data/commissions/first_blood.tres", FEATHER_PATH, USURER_PATH, SPAR_PATH, throw_path]
	var pool: Array[Commission] = []
	for commission in CommissionLibrary.load_tree("res://data/commissions"):
		if DayState.apprentice_takes(commission, []) and not base_paths.has(commission.resource_path):
			pool.append(commission)
	pool.sort_custom(_longer_client_first)
	var paths := base_paths.duplicate()
	paths.append(pool[0].resource_path)
	paths.append(pool[1].resource_path)
	var day := _tale_hand_day(paths, [["full_poor", POOR_PATH, 1, 0], ["full_spar", SPAR_PATH, 1, 0]], 1)
	day.owned.append(&"apprentice_hire")
	# 1일차는 restore를 안 거쳐 씨앗이 달리기마다 달랐다 — 견습의 굴림이 기록 줄에 실린다.
	day.dice_seed = 7
	day.decline()
	_tale_to_closing(day, false)
	_screen(Session.CLOSING_PATH, day)
	var summary := day.closing_summary()
	return "폐점 장부 쪽: 가장 줄이 많은 폐점 + 견습이 맡은 손님 %s" % str((summary.get("apprentice", {}) as Dictionary).get("jobs", []))


## 계획 108 2h: apprentice-full의 하루에 붙인 칸 하나(pool[2])를 더하고 들이기 · 둘째를 가져 셋을 맡는 장부(손님 수 여덟 → 자리 4~7 가운데 SPAR 빼고 셋).
func _closing_result_apprentice_pair() -> String:
	var throw_path := "res://data/commissions/throw_match.tres"
	var base_paths := [POOR_PATH, "res://data/commissions/first_blood.tres", FEATHER_PATH, USURER_PATH, SPAR_PATH, throw_path]
	var pool: Array[Commission] = []
	for commission in CommissionLibrary.load_tree("res://data/commissions"):
		if DayState.apprentice_takes(commission, []) and not base_paths.has(commission.resource_path):
			pool.append(commission)
	pool.sort_custom(_longer_client_first)
	var paths := base_paths.duplicate()
	paths.append(pool[0].resource_path)
	paths.append(pool[1].resource_path)
	paths.append(pool[2].resource_path)
	var day := _tale_hand_day(paths, [["full_poor", POOR_PATH, 1, 0], ["full_spar", SPAR_PATH, 1, 0]], 1)
	day.owned.append(&"apprentice_hire")
	day.owned.append(&"apprentice_second")
	day.dice_seed = 7
	day.decline()
	_tale_to_closing(day, false)
	_screen(Session.CLOSING_PATH, day)
	var summary := day.closing_summary()
	return "폐점 장부 쪽: 가장 줄이 많은 폐점 + 견습 둘이 맡은 손님 %s" % str((summary.get("apprentice", {}) as Dictionary).get("jobs", []))


func _longer_client_first(a: Commission, b: Commission) -> bool:
	if a.client_name.length() != b.client_name.length():
		return a.client_name.length() > b.client_name.length()
	return a.resource_path < b.resource_path


## 계획 090 C3: 견습 탭과 쉰 날의 장부. 들이기만 열렸고(1막의 끝 표시) 수련은 잠긴 채다.
func _closing_shop_tab_apprentice() -> String:
	return _closing_shop_tab("apprentice", "story.end.edict.kept")


func _closing_result_apprentice() -> String:
	var day := _real_closing(false, ["apprentice_hire"], 3)
	_screen(Session.CLOSING_PATH, day)
	return "폐점 장부 쪽: 견습을 둔 3일차 — 맡은 손님 %d (없으면 쉰 날 줄)" % (((day.closing_summary().get("apprentice", {}) as Dictionary).get("jobs", []) as Array).size())


## 계획 065a(결정 1607): 이야기의 새 장 열 열. 일정은 실제 일정 + 시험용 장 다섯 + 한도 끝까지 채운 자리표시 글이고, 하루의 상태는 flags를 손으로 적어 맞춘다.
## 2장의 문턱은 전부 0이다: 1장이 끝난 그 폐점에 2장이 함께 열린다(해낸 수는 열쇠를 해낸 판이 올린 뒤에 닫혀 done_at에 들므로 "앞 장 뒤 해낸 수 1"로는 열쇠가 그날 마지막 판일 때 안 열린다).
const SHOT_THRESHOLDS := {
	"ch1": {"min_reputation": 24, "min_done": 3, "min_day": 5, "gap_days": 0},
	"ch2": {"min_reputation": 0, "min_done": 0, "min_day": 0, "gap_days": 0},
	"ch3": {"min_reputation": 28, "min_done": 5, "min_day": 6, "gap_days": 2},
	"ch4": {"min_reputation": 30, "min_done": 5, "min_day": 13, "gap_days": 2},
	"ch5": {"min_reputation": 32, "min_done": 6, "min_day": 13, "gap_days": 2},
}
const STORY_SEEN := "story.prologue"


## 계획 075 결정 2043: SHOT_THRESHOLDS 사본에 1장 min_knots 2 — 불러온 표를 고치지 않으려 호출마다 새로 짓는다.
func _knot_shot_thresholds() -> Dictionary:
	var rows: Dictionary = SHOT_THRESHOLDS.duplicate(true)
	rows["ch1"]["min_knots"] = 2
	return rows


## Fixture.with_chains는 받은 사본의 ch2를 고치니 Fixture.schedule이 새로 지은 일정에만 건다.
func _knot_schedule() -> DaySchedule:
	if _knot_sched == null:
		_knot_sched = Fixture.with_chains(Fixture.with_texts(Fixture.schedule(Old14.schedule(), _knot_shot_thresholds())))
	return _knot_sched


func _story_schedule() -> DaySchedule:
	if _story_sched == null:
		_story_sched = Fixture.with_texts(Fixture.schedule(Old14.schedule(), SHOT_THRESHOLDS))
	return _story_sched


func _story_flags(items: Array, tally: int) -> Array:
	return Array(StoryLine.with_tally(PackedStringArray(items), tally))


## day_number가 1이고 flags가 없으면 새 가게 그대로이고, 아니면 그날 아침을 불러온다.
func _story_day(day_number: int, reputation: int, flags_value: Array, schedule: DaySchedule = null) -> DayState:
	var day := DayState.new(load(Session.ECONOMY_PATH), load(Session.DAY_PATH), load(Session.CATALOG_PATH), _story_schedule() if schedule == null else schedule, load(Session.REPUTATION_PATH))
	if day_number > 1 or not flags_value.is_empty():
		day.restore({"version": DayState.SAVE_VERSION, "day": day_number, "money": 100, "owned": [],
			"reputation": reputation, "dice_seed": 7, "flags": flags_value})
	return day


## 줄에서 client의 자리로 index를 옮긴다. 줄에 없으면 러너가 FAIL로 잡도록 오류를 찍는다.
func _story_go(day: DayState, client: String) -> void:
	for i in day.data.commissions.size():
		if day.data.commissions[i].client_name == client:
			day.index = i
			return
	push_error("ui_shots: 새 장 열의 손님 %s가 오늘 줄에 없다" % client)


## 폐점까지 간다. 장의 열쇠는 맡아 해내고, 그 밖의 손님은 duels판까지 맡고(열쇠 몫을 남긴다) 나머지는 돌려보낸다.
## key_record가 있으면 열쇠 판의 기록으로 쓰고(실제 1장 — 받아 주기라 조건의 기록이 필요하다), decline_key면 열쇠를 돌려보낸다.
func _story_to_closing(day: DayState, duels: int, key_record: DuelRecord = null, decline_key := false) -> void:
	var accepted := 0
	var key_done := false
	var guard := 0
	while day.phase != DayState.Phase.CLOSING and guard < 40:
		guard += 1
		if day.phase == DayState.Phase.COUNTER:
			var tale := TaleLine.find(day.schedule.tales, day.current_commission())
			var is_key := tale != null and tale.chapter != &"" and tale.chapter_wait_days == 0
			var room := duels - (0 if key_done else 1)
			if is_key and decline_key:
				day.decline()
			elif is_key or accepted < room:
				if day.accept():
					accepted += 1
					key_done = key_done or is_key
					day.finish_duel(key_record if is_key and key_record != null else _d._record(DT.EndReason.CONDITION))
				else:
					day.decline()
			else:
				day.decline()
		elif day.phase == DayState.Phase.SETTLEMENT:
			day.proceed()


func _counter_story_prologue() -> String:
	var day := _story_day(1, 20, [])
	_screen(Session.COUNTER_PATH, day)
	return "카운터: 새 가게 1일차 — 글 판(첫머리 글 + 간판 줄) '%s'" % day.prologue_text().substr(0, 12)


func _counter_story_resume() -> String:
	var day := _story_day(9, 20, [])
	_screen(Session.COUNTER_PATH, day)
	return "카운터: 9일차 이어 하는 가게(story.prologue 없음) — 이어 하는 글, 간판 줄 없음"


func _counter_story_key() -> String:
	var day := _story_day(21, 24, _story_flags([StoryLine.open_flag("ch1", 21, "hand"), STORY_SEEN], 3))
	_story_go(day, "의뢰인 1")
	_screen(Session.COUNTER_PATH, day)
	return "카운터: 1장의 첫날 열쇠 — 꼬리표와 가장 긴 갈래 문단(손)을 끼운 사연 %d자" % day.current_dialogue().length()


func _counter_story_putoff() -> String:
	var flags_list := [StoryLine.done_flag("ch1", 5, "kept", 3), StoryLine.done_flag("ch2", 7, "kept", 5), StoryLine.done_flag("ch3", 9, "kept", 7),
		StoryLine.done_flag("ch4", 11, "kept", 9), StoryLine.open_flag("ch5", 21, "base", 1), "tale_later.key5.21", STORY_SEEN]
	var day := _story_day(21, 32, _story_flags(flags_list, 10))
	_story_go(day, "의뢰인 5")
	_screen(Session.COUNTER_PATH, day)
	return "카운터: 5장 열쇠가 다시 청하고 돌려보낸 뒤 다시 온 날 — 가장 긴 머리 줄(장 꼬리표 + 지난번 + 다시 청함)과 TaleNote (%s)" % _tale_note_of(day)


func _counter_story_side() -> String:
	var flags_list := [StoryLine.done_flag("ch1", 5, "kept", 3), StoryLine.open_flag("ch2", 9, "base"), "tale_later.key2.11", STORY_SEEN]
	var day := _story_day(11, 20, _story_flags(flags_list, 3))
	_story_go(day, "곁 손님 2")
	_screen(Session.COUNTER_PATH, day)
	return "카운터: 2장 곁 이야기의 첫날 — 다시 온 손님 꼬리표 없음 (%s)" % _tale_note_of(day)


func _title_story() -> String:
	var flags_list := [StoryLine.done_flag("ch1", 5, "kept", 3), StoryLine.done_flag("ch2", 7, "kept", 5), StoryLine.open_flag("ch3", 9, "base")]
	var day := _story_day(9, 24, _story_flags(flags_list, 5))
	_node = (load(Session.TITLE_PATH) as PackedScene).instantiate()
	_node.set_meta("wear_screen", true)
	_node.set("saved", day)
	add_child(_node)
	return "처음 화면: 저장 정보 줄 끝 '%s'" % StoryText.title_name(day.flags, day.schedule.chapters)


func _closing_story_progress() -> String:
	var day := _story_day(3, 20, [])
	_story_to_closing(day, 3)
	_screen(Session.CLOSING_PATH, day)
	return "폐점: 1장 전 — 머리 '이야기'와 숫자 줄"


func _closing_story_knots() -> String:
	var day := _story_day(3, 20, ["knot.tfixed"], _knot_schedule())
	_story_to_closing(day, 3)
	_screen(Session.CLOSING_PATH, day)
	var card := StoryText.closing_card(day.flags, day.schedule.chapters, day.day_number, day.reputation, day.closing_summary(), day.schedule.tales, day.schedule.news)
	var line := str(card.get("progress", ""))
	if not line.contains(StoryText.PROGRESS_KNOT_FMT % [1, 2]):
		push_error("ui_shots: closing-story-knots의 진행 줄에 '매듭 1/2'가 없다 ('%s')" % line)
	return "폐점: 1장 전 — 숫자 줄 끝에 매듭 1/2 ('%s')" % line


## 결정 2120: 3장(첫날 33)이 해냄으로 끝난 3일 뒤 36일차 폐점에 바스티아노 술집 소식이 선다. 이 폐점에 장의 열림 · 끝이 같이 서면 소식이 가려져 오류를 낸다.
func _closing_story_news() -> String:
	var flags_list: Array = _ch3_prior_flags()
	flags_list.append(StoryLine.open_flag(CH3_ID, CH3_FIRST_DAY, StoryLine.BASE_BRANCH))
	flags_list.append(StoryLine.done_flag(CH3_ID, CH3_FIRST_DAY, "kept", CH3_DONE_AT))
	var day := _ch1_day(CH3_FIRST_DAY + 3, 40, _story_flags(flags_list, CH3_DONE_AT))
	_story_to_closing(day, 3)
	_screen(Session.CLOSING_PATH, day)
	var summary := day.closing_summary()
	var ended: Variant = summary.get("story_ended", {})
	if str(summary.get("story_opened", "")) != "" or (ended is Dictionary and not (ended as Dictionary).is_empty()):
		push_error("ui_shots: closing-story-news 폐점에 장의 열림이나 끝이 같이 섰다 (opened '%s', ended %s)" % [str(summary.get("story_opened", "")), str(ended)])
	var want := load("res://data/story/news/bastiano_tavern.tres") as StoryNews
	var label := _node.find_child("StoryNews", true, false) as Label
	var shown := "" if label == null else label.text
	if want == null or shown != want.text:
		push_error("ui_shots: closing-story-news의 소식 칸 글이 bastiano_tavern의 글과 다르다 ('%s')" % shown)
	return "폐점: 3장이 끝난 3일 뒤(36일차) — 소식 줄 '%s'" % shown


func _closing_story_wait() -> String:
	var flags_list := [StoryLine.done_flag("ch1", 5, "kept", 3), StoryLine.done_flag("ch2", 21, "kept", 5)]
	# 그날 돌려보냄 · 못 해냄으로 평판이 8쯤 깎여도 3장의 문턱(28) 위에 남게 높게 시작한다 — 날만 막는 날이어야 이 장의 뜻이 선다.
	var day := _story_day(21, 44, _story_flags(flags_list, 10))
	_story_to_closing(day, 3)
	_screen(Session.CLOSING_PATH, day)
	return "폐점: 3장의 평판 · 해낸 일은 찼고 날만 막는다 — '빠르면 N일차부터'"


func _closing_story_open() -> String:
	var day := _story_day(12, 24, _story_flags([StoryLine.done_flag("ch1", 5, "kept", 3)], 3))
	_story_to_closing(day, 3)
	_screen(Session.CLOSING_PATH, day)
	return "폐점: 2장이 열린 날 — 형편 + 열림의 글 (열림 %s)" % str(day.closing_summary().get("story_opened", ""))


## 가장 긴 카드: 1장이 끝나고 2장이 같이 열린 폐점. 둘 다 서지 않았으면 이 장은 의미가 없어 러너가 FAIL하도록 오류를 찍는다.
func _closing_story_end() -> String:
	var day := _story_day(21, 24, _story_flags([StoryLine.open_flag("ch1", 21, "hand"), STORY_SEEN], 3))
	_story_to_closing(day, 3)
	_screen(Session.CLOSING_PATH, day)
	var summary := day.closing_summary()
	var ended: Variant = summary.get("story_ended", {})
	var opened := str(summary.get("story_opened", ""))
	if not (ended is Dictionary) or (ended as Dictionary).is_empty() or opened == "":
		push_error("ui_shots: closing-story-end가 1장이 끝나고 2장이 같이 열린 폐점이 아니다 (story_ended %s, story_opened '%s')" % [str(ended), opened])
	return "폐점: 1장이 끝나고 2장이 같이 열린 날 (끝 %s, 열림 %s) — 결과 %d · 돌려보냄 %d · 만나지 못한 손님 %s" % [str(ended), opened,
		int(summary.get("duels", 0)), summary.get("declined", []).size(), str(summary.get("missed"))]


# ---------------------------------------------------------------- 실제 1장(sheath)의 열(계획 066 결정 1630)

func _ch1_schedule() -> DaySchedule:
	if _real_sched == null:
		_real_sched = load(Session.SCHEDULE_PATH) as DaySchedule  # 계획 077 결정 2120: 장 이야기 UI 장은 실제 일정
	return _real_sched


func _ch1_chapter() -> StoryChapter:
	return _ch1_schedule().chapters[0]


func _ch1_key() -> TaleData:
	for entry in _ch1_schedule().tales:
		var tale := entry as TaleData
		if tale != null and tale.id == _ch1_chapter().key_tale:
			return tale
	return null


## 끼운 사연의 길이로 고른 갈래의 id: longest면 가장 긴 것, 아니면 가장 짧은 것.
func _ch1_branch(longest: bool) -> String:
	var dialogue := _ch1_key().commission.dialogue
	var pick := ""
	var best := -1
	for branch in _ch1_chapter().branches:
		var size := StoryText.compose_dialogue(dialogue, branch.paragraph).length()
		if pick == "" or (size > best if longest else size < best):
			pick = String(branch.id)
			best = size
	return pick


func _ch1_day(day_number: int, reputation: int, flags_value: Array) -> DayState:
	var day := DayState.new(load(Session.ECONOMY_PATH), load(Session.DAY_PATH), load(Session.CATALOG_PATH), _ch1_schedule(), load(Session.REPUTATION_PATH))
	if day_number > 1 or not flags_value.is_empty():
		day.restore({"version": DayState.SAVE_VERSION, "day": day_number, "money": 100, "owned": [],
			"reputation": reputation, "dice_seed": 7, "flags": flags_value})
	return day


## 1장의 첫날(5일차) 아침: 문이 열렸고 갈래가 굳은 날.
func _ch1_key_day(branch: String, extra: Array = []) -> DayState:
	var flags_list: Array = [StoryLine.open_flag(String(_ch1_chapter().id), 5, branch), STORY_SEEN]
	flags_list.append_array(extra)
	return _ch1_day(5, 40, _story_flags(flags_list, 9))


func _ch1_key_counter(branch: String) -> DayState:
	var day := _ch1_key_day(branch)
	_story_go(day, _ch1_key().commission.client_name)
	_screen(Session.COUNTER_PATH, day)
	return day


func _ch1_closing_end(day: DayState, key_record: DuelRecord, decline_key: bool) -> String:
	_story_to_closing(day, 3, key_record, decline_key)
	_screen(Session.CLOSING_PATH, day)
	var ended: Variant = day.closing_summary().get("story_ended", {})
	if not (ended is Dictionary) or (ended as Dictionary).is_empty():
		push_error("ui_shots: 1장이 끝난 폐점이 아니다 (story_ended %s)" % str(ended))
	return str(ended)


func _counter_ch1_prologue() -> String:
	var day := _ch1_day(1, 20, [])
	_screen(Session.COUNTER_PATH, day)
	return "카운터: 새 가게 1일차 — 실제 첫머리 글 + 간판 줄 '%s'" % day.prologue_text().substr(0, 12)


func _counter_ch1_resume() -> String:
	var day := _ch1_day(9, 20, [])
	_screen(Session.COUNTER_PATH, day)
	return "카운터: 9일차 이어 하는 가게 — 실제 이어 하는 글 '%s'" % day.prologue_text().substr(0, 12)


func _counter_ch1_key_long() -> String:
	var branch := _ch1_branch(true)
	var day := _ch1_key_counter(branch)
	return "카운터: 아델레 · 이야기 1장 — 갈래 %s(끼운 글이 가장 긴 것) 사연 %d자" % [branch, day.current_dialogue().length()]


func _counter_ch1_key_other() -> String:
	var branch := _ch1_branch(false)
	var day := _ch1_key_counter(branch)
	return "카운터: 아델레 · 이야기 1장 — 갈래 %s(끼운 글이 가장 짧은 것) 사연 %d자" % [branch, day.current_dialogue().length()]


func _closing_ch1_progress() -> String:
	var day := _ch1_day(1, 20, [])
	_story_to_closing(day, 3)
	_screen(Session.CLOSING_PATH, day)
	return "폐점: 1일차 — 이야기 카드의 진행 줄 '다음 장까지'"


func _closing_ch1_open() -> String:
	var day := _ch1_day(4, 40, _story_flags([STORY_SEEN], 9))
	_story_to_closing(day, 0)
	_screen(Session.CLOSING_PATH, day)
	var opened := str(day.closing_summary().get("story_opened", ""))
	if opened == "":
		push_error("ui_shots: closing-ch1-open이 1장이 열린 폐점이 아니다")
	return "폐점: 4일차 — 1장의 문이 열린 날 (열림 %s)" % opened


func _closing_ch1_kept() -> String:
	var day := _ch1_key_day("base")
	var blocks := (_ch1_key().commission.conditions[0] as HoldCondition).blocks_needed
	return "폐점: 1장이 해냄으로 끝난 날 (끝 %s)" % _ch1_closing_end(day, Fixture.hold_record(blocks, true), false)


func _closing_ch1_failed() -> String:
	var day := _ch1_key_day("base")
	return "폐점: 1장이 못 해냄으로 끝난 날 (끝 %s)" % _ch1_closing_end(day, Fixture.hold_record(0, false), false)


func _closing_ch1_declined() -> String:
	var day := _ch1_key_day("base", ["%s%s.5.2" % [TaleLine.LATER_PREFIX, String(_ch1_key().id)]])
	return "폐점: 1장이 돌려보냄(셋째)으로 끝난 날 (끝 %s)" % _ch1_closing_end(day, null, true)


func _title_ch1() -> String:
	var flags_list := [StoryLine.open_flag(String(_ch1_chapter().id), 5, "base"), STORY_SEEN]
	var day := _ch1_day(5, 40, _story_flags(flags_list, 9))
	_node = (load(Session.TITLE_PATH) as PackedScene).instantiate()
	_node.set_meta("wear_screen", true)
	_node.set("saved", day)
	add_child(_node)
	return "처음 화면: 1장이 열린 저장 — 저장 정보 줄 끝 '%s'" % StoryText.title_name(day.flags, day.schedule.chapters)


# ---------------------------------------------------------------- 실제 2장(hearing)의 열(계획 068 결정 1731)

const CH2_ID := "hearing"
const CH2_FIRST_DAY := 20
## 1장이 5일차에 해냄으로 끝났고 그때 해낸 수가 9 — 2장은 그 뒤의 해낸 수부터 센다(2장 문 min_done 28).
const CH1_DONE_AT := 9
const CH2_OPEN_DONE := CH1_DONE_AT + 28


func _ch2_chapter() -> StoryChapter:
	return _ch1_schedule().chapters[1]


func _ch2_tale(tale_id: StringName) -> TaleData:
	for entry in _ch1_schedule().tales:
		var tale := entry as TaleData
		if tale != null and tale.id == tale_id:
			return tale
	return null


func _ch2_prior_flags() -> Array:
	return [StoryLine.done_flag("sheath", 5, "kept", CH1_DONE_AT), STORY_SEEN]


## 2장의 첫날(20일차) 아침: 문이 열렸고(갈래 base) 1장 뒤 해낸 수가 28.
func _ch2_key_day(extra: Array = []) -> DayState:
	var flags_list: Array = _ch2_prior_flags()
	flags_list.append(StoryLine.open_flag(CH2_ID, CH2_FIRST_DAY, StoryLine.BASE_BRANCH))
	flags_list.append_array(extra)
	return _ch1_day(CH2_FIRST_DAY, 40, _story_flags(flags_list, CH2_OPEN_DONE))


## 열쇠의 모자 판: won이면 모자에 유효타 하나.
func _ch2_hat_record(won: bool) -> DuelRecord:
	var record := DuelRecord.new()
	if won:
		record.add({"type": DuelRecord.ATTACK, "t": 10.0, "result": DT.AttackResult.HIT, "part": DT.Part.HAT, "lunge": false})
	record.ended = true
	record.end_reason = DT.EndReason.CONDITION if won else DT.EndReason.TIME_UP
	record.elapsed = 40.0
	return record


func _ch2_closing_end(day: DayState, key_record: DuelRecord, decline_key: bool) -> String:
	_story_to_closing(day, 3, key_record, decline_key)
	_screen(Session.CLOSING_PATH, day)
	var ended: Variant = day.closing_summary().get("story_ended", {})
	if not (ended is Dictionary) or (ended as Dictionary).is_empty():
		push_error("ui_shots: 2장이 끝난 폐점이 아니다 (story_ended %s)" % str(ended))
	return str(ended)


func _counter_ch2_key() -> String:
	var day := _ch2_key_day()
	_story_go(day, _ch2_tale(&"hearing_anselmo").commission.client_name)
	_screen(Session.COUNTER_PATH, day)
	return "카운터: 안셀모 · 이야기 2장 — 20일차 열쇠 손님, 사연 %d자" % day.current_dialogue().length()


func _counter_ch2_side() -> String:
	var flags_list: Array = _ch2_prior_flags()
	flags_list.append(StoryLine.done_flag(CH2_ID, CH2_FIRST_DAY, "kept", CH2_DONE_AT))
	var day := _ch1_day(CH2_FIRST_DAY + 2, 40, _story_flags(flags_list, CH2_DONE_AT))
	_story_go(day, _ch2_tale(&"market_silvio").commission.client_name)
	_screen(Session.COUNTER_PATH, day)
	return "카운터: 실비오 — 22일차 곁 손님(열쇠를 20일차에 해낸 뒤)"


func _closing_ch2_progress() -> String:
	var day := _ch1_day(6, 40, _story_flags(_ch2_prior_flags(), CH1_DONE_AT))
	_story_to_closing(day, 3)
	_screen(Session.CLOSING_PATH, day)
	return "폐점: 1장이 끝난 다음 날(6일차) — 1장의 머리 · 형편 · 2장까지의 진행 줄"


func _closing_ch2_open() -> String:
	var day := _ch1_day(CH2_FIRST_DAY - 1, 40, _story_flags(_ch2_prior_flags(), CH2_OPEN_DONE))
	_story_to_closing(day, 0)
	_screen(Session.CLOSING_PATH, day)
	var opened := str(day.closing_summary().get("story_opened", ""))
	if opened != CH2_ID:
		push_error("ui_shots: closing-ch2-open이 2장이 열린 폐점이 아니다 (열림 '%s')" % opened)
	return "폐점: 19일차 — 2장의 문이 열린 날 (열림 %s)" % opened


func _closing_ch2_kept() -> String:
	return "폐점: 2장이 해냄으로 끝난 날 (끝 %s)" % _ch2_closing_end(_ch2_key_day(), _ch2_hat_record(true), false)


func _closing_ch2_failed() -> String:
	return "폐점: 2장이 못 해냄으로 끝난 날 (끝 %s)" % _ch2_closing_end(_ch2_key_day(), _ch2_hat_record(false), false)


func _closing_ch2_declined() -> String:
	var day := _ch2_key_day(["%s%s.%d.2" % [TaleLine.LATER_PREFIX, "hearing_anselmo", CH2_FIRST_DAY]])
	return "폐점: 2장이 돌려보냄(셋째)으로 끝난 날 (끝 %s)" % _ch2_closing_end(day, null, true)


func _title_ch2() -> String:
	var day := _ch2_key_day()
	_node = (load(Session.TITLE_PATH) as PackedScene).instantiate()
	_node.set_meta("wear_screen", true)
	_node.set("saved", day)
	add_child(_node)
	return "처음 화면: 2장이 열린 저장 — 저장 정보 줄 끝 '%s'" % StoryText.title_name(day.flags, day.schedule.chapters)


# ---------------------------------------------------------------- 실제 3장(ledger)의 열(계획 068b 결정 1821)

const CH3_ID := "ledger"
const CH3_FIRST_DAY := 33
## 2장이 20일차에 해냄으로 끝났고 그때 해낸 수가 38 — 3장은 그 뒤의 해낸 수부터 센다(3장 문 min_done 24 · 매듭 2: 염색장 · 사육제).
const CH2_DONE_AT := CH2_OPEN_DONE + 1
const CH3_OPEN_DONE := CH2_DONE_AT + 24
const KNOT_DYERS := "knot.dyers"
const KNOT_CARNIVAL := "knot.carnival"


func _ch3_tale(tale_id: StringName) -> TaleData:
	for entry in _ch1_schedule().tales:
		var tale := entry as TaleData
		if tale != null and tale.id == tale_id:
			return tale
	return null


func _ch3_prior_flags() -> Array:
	return [StoryLine.done_flag("sheath", 5, "kept", CH1_DONE_AT), StoryLine.done_flag(CH2_ID, CH2_FIRST_DAY, "kept", CH2_DONE_AT), KNOT_DYERS, KNOT_CARNIVAL, STORY_SEEN]


## 3장의 첫날(33일차) 아침: 문이 열렸고(bent면 oath_bent 표시와 bent 갈래) 2장 뒤 해낸 수가 24.
func _ch3_key_day(branch: String, extra: Array = []) -> DayState:
	var flags_list: Array = _ch3_prior_flags()
	flags_list.append(StoryLine.open_flag(CH3_ID, CH3_FIRST_DAY, branch))
	if branch == "bent":
		flags_list.append("story.oath_bent")
	flags_list.append_array(extra)
	return _ch1_day(CH3_FIRST_DAY, 40, _story_flags(flags_list, CH3_OPEN_DONE))


## 열쇠의 대련 판: won이면 세 번 무너뜨리고 끝, 아니면 시간 초과(무너뜨림 0).
func _ch3_spar_record(won: bool) -> DuelRecord:
	var record := DuelRecord.new()
	if won:
		for i in 3:
			record.add({"type": DuelRecord.STAGGER_START, "t": 10.0 + 10.0 * i})
	record.ended = true
	record.end_reason = DT.EndReason.CONDITION if won else DT.EndReason.TIME_UP
	record.elapsed = 40.0
	return record


func _ch3_closing_end(day: DayState, key_record: DuelRecord, decline_key: bool) -> String:
	_story_to_closing(day, 3, key_record, decline_key)
	_screen(Session.CLOSING_PATH, day)
	var ended: Variant = day.closing_summary().get("story_ended", {})
	if not (ended is Dictionary) or (ended as Dictionary).is_empty():
		push_error("ui_shots: 3장이 끝난 폐점이 아니다 (story_ended %s)" % str(ended))
	return str(ended)


func _counter_ch3_key() -> String:
	var day := _ch3_key_day(StoryLine.BASE_BRANCH)
	_story_go(day, _ch3_tale(&"ledger_serafina").commission.client_name)
	_screen(Session.COUNTER_PATH, day)
	return "카운터: 세라피나 · 이야기 3장 — 33일차 열쇠 손님(base 문단), 사연 %d자" % day.current_dialogue().length()


func _counter_ch3_bent() -> String:
	var day := _ch3_key_day("bent")
	_story_go(day, _ch3_tale(&"ledger_serafina").commission.client_name)
	_screen(Session.COUNTER_PATH, day)
	return "카운터: 세라피나 · 이야기 3장 — 33일차 열쇠 손님(bent 문단, 가장 긴 사연), 사연 %d자" % day.current_dialogue().length()


func _counter_ch3_side() -> String:
	var flags_list: Array = _ch3_prior_flags()
	flags_list.append(StoryLine.open_flag(CH3_ID, CH3_FIRST_DAY, StoryLine.BASE_BRANCH))
	flags_list.append(StoryLine.done_flag(CH3_ID, CH3_FIRST_DAY, "kept", CH3_DONE_AT))
	var day := _ch1_day(CH3_FIRST_DAY + 2, 40, _story_flags(flags_list, CH3_DONE_AT))
	_story_go(day, _ch3_tale(&"amends_leandro").commission.client_name)
	_screen(Session.COUNTER_PATH, day)
	return "카운터: 레안드로 — 35일차 곁 손님(열쇠를 33일차에 해낸 뒤)"


func _closing_ch3_progress() -> String:
	var day := _ch1_day(CH2_FIRST_DAY + 1, 40, _story_flags(_ch3_prior_flags(), CH2_DONE_AT + 1))
	_story_to_closing(day, 3)
	_screen(Session.CLOSING_PATH, day)
	return "폐점: 2장이 끝난 다음 날(21일차) — 2장의 머리 · 형편 · 3장까지의 진행 줄"


func _closing_ch3_open() -> String:
	var day := _ch1_day(CH3_FIRST_DAY - 1, 40, _story_flags(_ch3_prior_flags(), CH3_OPEN_DONE))
	_story_to_closing(day, 0)
	_screen(Session.CLOSING_PATH, day)
	var opened := str(day.closing_summary().get("story_opened", ""))
	if opened != CH3_ID:
		push_error("ui_shots: closing-ch3-open이 3장이 열린 폐점이 아니다 (열림 '%s')" % opened)
	return "폐점: 32일차 — 3장의 문이 열린 날 (열림 %s)" % opened


func _closing_ch3_kept() -> String:
	return "폐점: 3장이 해냄으로 끝난 날 (끝 %s)" % _ch3_closing_end(_ch3_key_day(StoryLine.BASE_BRANCH), _ch3_spar_record(true), false)


func _closing_ch3_failed() -> String:
	return "폐점: 3장이 못 해냄으로 끝난 날 (끝 %s)" % _ch3_closing_end(_ch3_key_day(StoryLine.BASE_BRANCH), _ch3_spar_record(false), false)


func _closing_ch3_declined() -> String:
	var day := _ch3_key_day(StoryLine.BASE_BRANCH, ["%s%s.%d.2" % [TaleLine.LATER_PREFIX, "ledger_serafina", CH3_FIRST_DAY]])
	return "폐점: 3장이 돌려보냄(셋째)으로 끝난 날 (끝 %s)" % _ch3_closing_end(day, null, true)


func _title_ch3() -> String:
	var day := _ch3_key_day(StoryLine.BASE_BRANCH)
	_node = (load(Session.TITLE_PATH) as PackedScene).instantiate()
	_node.set_meta("wear_screen", true)
	_node.set("saved", day)
	add_child(_node)
	return "처음 화면: 3장이 열린 저장 — 저장 정보 줄 끝 '%s'" % StoryText.title_name(day.flags, day.schedule.chapters)


# ---------------------------------------------------------------- 실제 4장(scar)의 열(계획 070 결정 1840)

const CH4_ID := "scar"
const CH4_FIRST_DAY := 46
## 3장이 33일차에 끝났고 그때 해낸 수가 63 — 4장은 그 뒤의 해낸 수부터 센다(4장 문 min_done 24 · 매듭 3).
const CH3_DONE_AT := CH3_OPEN_DONE + 1
const CH4_OPEN_DONE := CH3_DONE_AT + 24
const KNOTS_CH4: Array[String] = ["knot.dojo", "knot.fathers_sword"]
const KNOT_VETERAN := "knot.veteran"
## 계획 083 결정 2367: 5장 문이 appeal을 꼭 기다리고 매듭 7을 센다(⑦ ⑧의 끝 표시).
const KNOTS_CH5: Array[String] = ["knot.appeal", "knot.town_gown"]


## 3장의 끝이 kept면 page 갈래, failed면 base 갈래의 앞 장 표시.
func _ch4_prior_flags(ledger_end := "kept") -> Array:
	return [StoryLine.done_flag("sheath", 5, "kept", CH1_DONE_AT), StoryLine.done_flag(CH2_ID, CH2_FIRST_DAY, "kept", CH2_DONE_AT),
			StoryLine.done_flag(CH3_ID, CH3_FIRST_DAY, ledger_end, CH3_DONE_AT), KNOT_DYERS, KNOT_CARNIVAL, KNOTS_CH4[0], KNOTS_CH4[1], STORY_SEEN]


## 4장의 첫날(46일차) 아침: 문이 열렸고 3장 뒤 해낸 수가 24.
func _ch4_key_day(branch: String, extra: Array = []) -> DayState:
	var flags_list: Array = _ch4_prior_flags("kept" if branch == "page" else "failed")
	flags_list.append(StoryLine.open_flag(CH4_ID, CH4_FIRST_DAY, branch))
	flags_list.append_array(extra)
	return _ch1_day(CH4_FIRST_DAY, 40, _story_flags(flags_list, CH4_OPEN_DONE))


## 열쇠의 칼 든 손 판: won이면 칼 든 손에 유효타 하나(스침도 보는 조건이라 다른 부위는 건드리지 않는다).
func _ch4_hand_record(won: bool) -> DuelRecord:
	var record := DuelRecord.new()
	if won:
		record.add({"type": DuelRecord.ATTACK, "t": 10.0, "result": DT.AttackResult.HIT, "part": DT.Part.SWORD_HAND, "lunge": false})
	record.ended = true
	record.end_reason = DT.EndReason.CONDITION if won else DT.EndReason.TIME_UP
	record.elapsed = 40.0
	return record


func _ch4_closing_end(day: DayState, key_record: DuelRecord, decline_key: bool) -> String:
	_story_to_closing(day, 3, key_record, decline_key)
	_screen(Session.CLOSING_PATH, day)
	var ended: Variant = day.closing_summary().get("story_ended", {})
	if not (ended is Dictionary) or (ended as Dictionary).is_empty():
		push_error("ui_shots: 4장이 끝난 폐점이 아니다 (story_ended %s)" % str(ended))
	return str(ended)


func _counter_ch4_page() -> String:
	var day := _ch4_key_day("page")
	_story_go(day, _ch3_tale(&"scar_nino").commission.client_name)
	_screen(Session.COUNTER_PATH, day)
	return "카운터: 니노 · 이야기 4장 — 46일차 열쇠 손님(page 문단, 가장 긴 사연), 사연 %d자" % day.current_dialogue().length()


func _counter_ch4_base() -> String:
	var day := _ch4_key_day(StoryLine.BASE_BRANCH)
	_story_go(day, _ch3_tale(&"scar_nino").commission.client_name)
	_screen(Session.COUNTER_PATH, day)
	return "카운터: 니노 · 이야기 4장 — 46일차 열쇠 손님(base 문단), 사연 %d자" % day.current_dialogue().length()


func _counter_ch4_side() -> String:
	var flags_list: Array = _ch4_prior_flags()
	flags_list.append(StoryLine.open_flag(CH4_ID, CH4_FIRST_DAY, "page"))
	flags_list.append(StoryLine.done_flag(CH4_ID, CH4_FIRST_DAY, "kept", CH4_DONE_AT))
	var day := _ch1_day(CH4_FIRST_DAY + 2, 40, _story_flags(flags_list, CH4_DONE_AT))
	_story_go(day, _ch3_tale(&"guild_matteo").commission.client_name)
	_screen(Session.COUNTER_PATH, day)
	return "카운터: 마테오 — 48일차 곁 손님(열쇠를 46일차에 해낸 뒤)"


func _closing_ch4_progress() -> String:
	var day := _ch1_day(CH3_FIRST_DAY + 1, 40, _story_flags(_ch4_prior_flags(), CH3_DONE_AT + 1))
	_story_to_closing(day, 0)
	_screen(Session.CLOSING_PATH, day)
	return "폐점: 3장이 끝난 다음 날(34일차) — 3장의 머리 · 형편 · 4장까지의 진행 줄"


func _closing_ch4_open() -> String:
	var day := _ch1_day(CH4_FIRST_DAY - 1, 40, _story_flags(_ch4_prior_flags(), CH4_OPEN_DONE))
	_story_to_closing(day, 0)
	_screen(Session.CLOSING_PATH, day)
	var opened := str(day.closing_summary().get("story_opened", ""))
	if opened != CH4_ID:
		push_error("ui_shots: closing-ch4-open이 4장이 열린 폐점이 아니다 (열림 '%s')" % opened)
	return "폐점: 45일차 — 4장의 문이 열린 날 (열림 %s)" % opened


func _closing_ch4_kept() -> String:
	return "폐점: 4장이 해냄으로 끝난 날 (끝 %s)" % _ch4_closing_end(_ch4_key_day("page"), _ch4_hand_record(true), false)


func _closing_ch4_failed() -> String:
	return "폐점: 4장이 못 해냄으로 끝난 날 (끝 %s)" % _ch4_closing_end(_ch4_key_day("page"), _ch4_hand_record(false), false)


func _closing_ch4_declined() -> String:
	var day := _ch4_key_day("page", ["%s%s.%d.2" % [TaleLine.LATER_PREFIX, "scar_nino", CH4_FIRST_DAY]])
	return "폐점: 4장이 돌려보냄(셋째)으로 끝난 날 (끝 %s)" % _ch4_closing_end(day, null, true)


func _title_ch4() -> String:
	var day := _ch4_key_day("page")
	_node = (load(Session.TITLE_PATH) as PackedScene).instantiate()
	_node.set_meta("wear_screen", true)
	_node.set("saved", day)
	add_child(_node)
	return "처음 화면: 4장이 열린 저장 — 저장 정보 줄 끝 '%s'" % StoryText.title_name(day.flags, day.schedule.chapters)


# ---------------------------------------------------------------- 실제 5장(edict)의 열(계획 071 결정 1861)

const CH5_ID := "edict"
const CH5_KEY_ID := &"edict_anselmo"
const CH5_FIRST_DAY := 60
## 4장이 46일차에 끝났고 그때 해낸 수가 88 — 5장은 그 뒤의 해낸 수부터 센다(5장 문 min_done 24).
const CH4_DONE_AT := CH4_OPEN_DONE + 1
const CH5_OPEN_DONE := CH4_DONE_AT + 24
## 점수를 끼운 일정의 사본(자원 캐시가 약한 참조라 쥐고 있어야 한다).
var _ch5_scheds: Dictionary = {}
var _ch6_scheds: Dictionary = {}
var _ch7_scheds: Dictionary = {}
var _ch8_scheds: Dictionary = {}
var _ch9_scheds: Dictionary = {}
var _ch10_scheds: Dictionary = {}
var _ch11_scheds: Dictionary = {}
var _ch12_scheds: Dictionary = {}
var _ch13_scheds: Dictionary = {}


## 열쇠 의뢰의 점수를 고정해 돌려주는 조건 — R04의 값(U1 · U2)이 바뀌어도 진 판 · 해낸 판이 그대로이게 한다.
class Ch5FixedScore extends CommissionCondition:
	var score := 0

	func describe() -> String:
		return "찍기용 고정 점수 %d" % score

	func evaluate(_record: DuelRecord) -> int:
		return score

	func explain(_record: DuelRecord) -> Array[String]:
		var lines: Array[String] = ["고정 점수 %d" % score]
		return lines


## 실제 일정의 얕은 사본에서 5장 열쇠 이야기의 의뢰만 고정 점수 조건으로 바꾼다(실제 자원은 안 고친다. TaleLine.same이 객체로 견줘 이야기와 의뢰를 함께 사본한다).
func _ch5_scored_schedule(score: int) -> DaySchedule:
	return _scored_schedule(score, CH5_KEY_ID, _ch5_scheds)


## 장의 열쇠 이야기 id를 받아 같은 일을 한다(6장도 쓴다). cache는 점수별 사본을 쥔다.
func _scored_schedule(score: int, key_id: StringName, cache: Dictionary) -> DaySchedule:
	if cache.has(score):
		return cache[score] as DaySchedule
	var copy := _ch1_schedule().duplicate() as DaySchedule
	var tales: Array[TaleData] = []
	for entry in _ch1_schedule().tales:
		var tale := entry as TaleData
		if tale == null or tale.id != key_id:
			tales.append(tale)
			continue
		var tale_copy := tale.duplicate() as TaleData
		var commission_copy := tale.commission.duplicate() as Commission
		var fixed := Ch5FixedScore.new()
		fixed.score = score
		var conditions: Array[CommissionCondition] = [fixed]
		commission_copy.conditions = conditions
		tale_copy.commission = commission_copy
		tales.append(tale_copy)
	copy.tales = tales
	cache[score] = copy
	return copy


func _ch5_day(day_number: int, flags_value: Array, score := -1) -> DayState:
	var sched: DaySchedule = _ch1_schedule() if score < 0 else _ch5_scored_schedule(score)
	var day := DayState.new(load(Session.ECONOMY_PATH), load(Session.DAY_PATH), load(Session.CATALOG_PATH), sched, load(Session.REPUTATION_PATH))
	day.restore({"version": DayState.SAVE_VERSION, "day": day_number, "money": 100, "owned": [],
		"reputation": 40, "dice_seed": 7, "flags": flags_value})
	return day


## 4장이 scar_end로 끝난 앞 장 표시(kept면 letgo 갈래, failed면 base 갈래).
func _ch5_prior_flags(scar_end := "kept") -> Array:
	var flags_list: Array = _ch4_prior_flags()
	flags_list.append(KNOT_VETERAN)
	flags_list.append_array(KNOTS_CH5)
	flags_list.append(StoryLine.done_flag(CH4_ID, CH4_FIRST_DAY, scar_end, CH4_DONE_AT))
	return flags_list


## 5장의 열쇠 날: 갈래(letgo · base)와 진 횟수를 단 열린 표시. 점수를 주면 그 점수를 끼운 일정이다.
func _ch5_key_day(day_number: int, branch: String, losses := 0, score := -1, extra: Array = []) -> DayState:
	var flags_list: Array = _ch5_prior_flags("kept" if branch == "letgo" else "failed")
	flags_list.append(StoryLine.open_flag(CH5_ID, day_number if losses == 0 else CH5_FIRST_DAY + 3 * losses, branch, losses))
	flags_list.append_array(extra)
	return _ch5_day(day_number, _story_flags(flags_list, CH5_OPEN_DONE), score)


## 5장 열쇠 손님을 카운터에 세우고 찍는다. 사연이 마지막 줄에 닿는지는 러너의 counterfit이 본다.
func _ch5_counter(day: DayState, label: String) -> String:
	_story_go(day, _ch3_tale(CH5_KEY_ID).commission.client_name)
	_screen(Session.COUNTER_PATH, day)
	return "카운터: 안셀모 · 이야기 5장 — %s, 사연 %d자" % [label, day.current_dialogue().length()]


## 열쇠를 해낸 판(점수 100)이나 진 판(60)으로 지나 폐점을 찍는다. story_ended가 비면 오류를 낸다(진 정산이 아닌 끝 글 폐점용).
func _ch5_closing_end(day: DayState, decline_key: bool) -> String:
	_story_to_closing(day, 3, _ch4_hand_record(false), decline_key)
	_screen(Session.CLOSING_PATH, day)
	var ended: Variant = day.closing_summary().get("story_ended", {})
	if not (ended is Dictionary) or (ended as Dictionary).is_empty():
		push_error("ui_shots: 5장이 끝난 폐점이 아니다 (story_ended %s)" % str(ended))
	return str(ended)


func _counter_ch5_letgo() -> String:
	return _ch5_counter(_ch5_key_day(CH5_FIRST_DAY, "letgo"), "60일차 열쇠 손님(letgo 문단, 가장 긴 사연)")


func _counter_ch5_base() -> String:
	return _ch5_counter(_ch5_key_day(CH5_FIRST_DAY, StoryLine.BASE_BRANCH), "60일차 열쇠 손님(base 문단)")


func _counter_ch5_retry1() -> String:
	return _ch5_counter(_ch5_key_day(CH5_FIRST_DAY + 3, "letgo", 1), "63일차 한 번 진 뒤 다시 청함 1")


func _counter_ch5_retry2() -> String:
	return _ch5_counter(_ch5_key_day(CH5_FIRST_DAY + 6, "letgo", 2), "66일차 두 번 진 뒤 다시 청함 2")


func _closing_ch5_progress() -> String:
	var day := _ch5_day(CH4_FIRST_DAY + 1, _story_flags(_ch5_prior_flags(), CH4_DONE_AT + 1))
	_story_to_closing(day, 0)
	_screen(Session.CLOSING_PATH, day)
	return "폐점: 4장이 끝난 다음 날(47일차) — 4장의 머리 · 형편 · 5장까지의 진행 줄"


func _closing_ch5_open() -> String:
	var day := _ch5_day(CH5_FIRST_DAY - 1, _story_flags(_ch5_prior_flags(), CH5_OPEN_DONE))
	_story_to_closing(day, 0)
	_screen(Session.CLOSING_PATH, day)
	var opened := str(day.closing_summary().get("story_opened", ""))
	if opened != CH5_ID:
		push_error("ui_shots: closing-ch5-open이 5장이 열린 폐점이 아니다 (열림 '%s')" % opened)
	return "폐점: 59일차 — 5장의 문이 열린 날 (열림 %s)" % opened


func _closing_ch5_retry() -> String:
	var day := _ch5_key_day(CH5_FIRST_DAY, "letgo", 0, 60)
	_story_to_closing(day, 3, _ch4_hand_record(false))
	_screen(Session.CLOSING_PATH, day)
	var retry_day := int(day.closing_summary().get("story_retry_day", 0))
	if retry_day <= 0:
		push_error("ui_shots: closing-ch5-retry가 다시 청함이 선 폐점이 아니다 (story_retry_day %d)" % retry_day)
	return "폐점: 5장 열쇠를 점수 60으로 진 날 — 다시 청함 (retry_day %d)" % retry_day


func _closing_ch5_kept() -> String:
	return "폐점: 5장이 해냄으로 끝난 날 (끝 %s)" % _ch5_closing_end(_ch5_key_day(CH5_FIRST_DAY, "letgo", 0, 100), false)


func _closing_ch5_failed() -> String:
	return "폐점: 5장이 못 해냄으로 끝난 날 (끝 %s)" % _ch5_closing_end(_ch5_key_day(CH5_FIRST_DAY + 6, "letgo", 2, 60), false)


func _closing_ch5_declined() -> String:
	var day := _ch5_key_day(CH5_FIRST_DAY, "letgo", 0, -1, ["%s%s.%d.2" % [TaleLine.LATER_PREFIX, String(CH5_KEY_ID), CH5_FIRST_DAY]])
	return "폐점: 5장이 돌려보냄(셋째)으로 끝난 날 (끝 %s)" % _ch5_closing_end(day, true)


## 장 끝 폐점 카드가 끝 글 + 증인 글 둘을 StoryBody에 다 갖고 StoryPrior에는 안 갖는지 본다(찍은 뒤의 day로).
func _check_cameo_card(day: DayState, shot: String, chapter_id: String, flags_wanted: Array, end: String, keys: Array) -> void:
	var chapter := StoryLine.find(day.schedule.chapters, StringName(chapter_id))
	var card := StoryText.closing_card(day.flags, day.schedule.chapters, day.day_number, day.reputation, day.closing_summary(), day.schedule.tales, day.schedule.news)
	var body := str(card.get("body", ""))
	var prior := str(card.get("prior", ""))
	for line in chapter.cameos:
		if not flags_wanted.has(line.flag) or (not line.ends.is_empty() and not line.ends.has(end)):
			continue
		if not body.contains(line.text):
			push_error("ui_shots: %s의 StoryBody에 증인 글 '%s'이 없다" % [shot, line.text])
		if prior.contains(line.text):
			push_error("ui_shots: %s의 StoryPrior에 증인 글 '%s'이 있다" % [shot, line.text])
	for key in keys:
		if not card.has(key):
			push_error("ui_shots: %s의 카드에 %s 칸이 없다" % [shot, key])


func _closing_ch2_cameo() -> String:
	var day := _ch2_key_day(["sided_hatter", "dunned_master"])
	var end := _ch2_closing_end(day, _ch2_hat_record(true), false)
	_check_cameo_card(day, "closing-ch2-cameo", CH2_ID, ["sided_hatter", "dunned_master"], "kept", ["head", "mood", "progress"])
	return "폐점: 2장이 해냄으로 끝난 날 + 증인 줄 둘(H3a · H6) (끝 %s)" % end


func _closing_ch5_cameo() -> String:
	var day := _ch5_key_day(CH5_FIRST_DAY, "letgo", 0, 100, ["veteran_kept", "town_gown_kept"])
	var end := _ch5_closing_end(day, false)
	_check_cameo_card(day, "closing-ch5-cameo", CH5_ID, ["veteran_kept", "town_gown_kept"], "kept", ["head"])  # 마지막 장이 끝난 카드에는 진행 칸이 없다
	return "폐점: 5장이 해냄으로 끝난 날 + 증인 줄 둘(E1 · E2) (끝 %s)" % end


func _title_ch5() -> String:
	var day := _ch5_key_day(CH5_FIRST_DAY, "letgo")
	_node = (load(Session.TITLE_PATH) as PackedScene).instantiate()
	_node.set_meta("wear_screen", true)
	_node.set("saved", day)
	add_child(_node)
	return "처음 화면: 5장이 열린 저장 — 저장 정보 줄 끝 '%s'" % StoryText.title_name(day.flags, day.schedule.chapters)


## 5장이 end로 끝난 다음 날(61일차) 아침. 판을 봤으면(seen) 막간 표시까지 더한다. STORY_SEEN이 있어 첫머리 판은 서지 않는다.
func _ch5_after_day(end: String, scar_end: String, extra: Array, seen: bool) -> DayState:
	var chapters: Array = _ch1_schedule().chapters
	var flags_list: Array = _ch5_prior_flags(scar_end)
	flags_list.append(StoryLine.done_flag(CH5_ID, CH5_FIRST_DAY, end, CH5_OPEN_DONE + 1))
	for flag in extra:
		if not flags_list.has(flag):
			flags_list.append(flag)
	if seen:
		flags_list.append(StoryLine.interlude_flag(1))
	var marked := StoryLine.with_marks(PackedStringArray(flags_list), chapters)
	return _ch5_day(CH5_FIRST_DAY + 1, _story_flags(Array(marked), CH5_OPEN_DONE + 1))


## 막간 판의 작은 글과 칼집 그림이 데이터 · day와 맞는지(없거나 다르면 러너가 FAIL로 잡는다).
func _check_interlude_panel(shot: String, day: DayState, scabbard_path: String, chapter_id := CH5_ID) -> void:
	var slot := _node.find_child("ScabbardSlot", true, false) as TextureRect
	if slot == null or slot.texture == null or slot.texture.resource_path != scabbard_path:
		push_error("ui_shots: %s의 ScabbardSlot 그림이 %s가 아니다" % [shot, scabbard_path])
	var sign_label := _node.find_child("PrologueSign", true, false) as Label
	var chapter := StoryLine.find(day.schedule.chapters, StringName(chapter_id))
	if sign_label == null or chapter == null or sign_label.text != chapter.interlude_sign:
		push_error("ui_shots: %s에 막간의 작은 글(PrologueSign)이 없거나 interlude_sign과 다르다" % shot)


func _check_wall(shot: String, scabbard_path: String) -> void:
	var wall := _node.find_child("ScabbardWall", true, false) as TextureRect
	if wall == null or wall.texture == null or wall.texture.resource_path != scabbard_path:
		push_error("ui_shots: %s의 ScabbardWall 그림이 %s가 아니다" % [shot, scabbard_path])


func _counter_interlude_kept() -> String:
	var day := _ch5_after_day("kept", "kept", ["knot.dojo"], false)
	_screen(Session.COUNTER_PATH, day)
	_check_interlude_panel("counter-interlude-kept", day, Ui.SCABBARD_UNTIED_PATH)
	return "카운터: 5장이 해냄으로 끝난 다음 날 아침 — 막간 판(줄 L1 · L4), 끈 없는 칼집"


func _counter_interlude_failed() -> String:
	var day := _ch5_after_day("failed", "failed", ["knot.dojo", "knot.physician"], false)
	_screen(Session.COUNTER_PATH, day)
	_check_interlude_panel("counter-interlude-failed", day, Ui.SCABBARD_TIED_PATH)
	return "카운터: 5장이 못 해냄으로 끝난 다음 날 아침 — 막간 판(줄 L2 · L3), 묶인 칼집"


func _counter_interlude_dismissed() -> String:
	var day := _ch5_after_day("kept", "kept", ["knot.dojo"], false)
	_screen(Session.COUNTER_PATH, day)
	var go := _node.find_child("PrologueGo", true, false) as Button
	if go == null:
		push_error("ui_shots: counter-interlude-dismissed에 PrologueGo가 없다")
	else:
		go.pressed.emit()
	_check_wall("counter-interlude-dismissed", Ui.SCABBARD_UNTIED_PATH)
	return "카운터: 막간 판을 닫은 뒤 — 벽의 칼집이 끈 없는 그림으로 바뀜"


func _closing_interlude_kept() -> String:
	var day := _ch5_after_day("kept", "kept", ["knot.dojo"], true)
	_story_to_closing(day, 0)
	_screen(Session.CLOSING_PATH, day)
	var card := StoryText.closing_card(day.flags, day.schedule.chapters, day.day_number, day.reputation, day.closing_summary(), day.schedule.tales, day.schedule.news)
	if card.size() != 3 or not card.has("head") or not card.has("mood") or not card.has("progress"):
		push_error("ui_shots: closing-interlude-kept의 카드 열쇠가 head · mood · progress뿐이 아니다 %s" % str(card.keys()))
	_check_wall("closing-interlude-kept", Ui.SCABBARD_UNTIED_PATH)
	return "폐점: 5장 뒤 막간의 날(61일차) — 카드 head · mood뿐, 끈 없는 벽 칼집"


func _title_interlude() -> String:
	var day := _ch5_after_day("kept", "kept", ["knot.dojo"], true)
	var name_tail := StoryText.title_name(day.flags, day.schedule.chapters)
	if name_tail != StoryText.INTERLUDE_TITLE_FMT % "칼집의 끈":
		push_error("ui_shots: title-interlude의 이름 '%s'이 막간 이름이 아니다" % name_tail)
	_node = (load(Session.TITLE_PATH) as PackedScene).instantiate()
	_node.set_meta("wear_screen", true)
	_node.set("saved", day)
	add_child(_node)
	return "처음 화면: 막간을 본 저장 — 저장 정보 줄 끝 '%s'" % name_tail


# ---------------------------------------------------------------- 실제 6장(circuit)의 열(계획 101 결정 2813)

const CH6_ID := "circuit"
const CH6_KEY_ID := &"circuit_adele"
const CH6_FIRST_DAY := 82
## 5장이 60일차에 끝났을 때 해낸 수에 2막 문 해낸 수 12를 더한 값(6장 문 min_done 12).
const CH6_OPEN_DONE := CH5_OPEN_DONE + 1 + 12


## 5장이 해냄으로 끝났고 막간 판을 본 앞 장 표시(갈래 amended).
func _ch6_prior_flags() -> Array:
	var flags_list: Array = _ch5_prior_flags("kept")
	flags_list.append(StoryLine.done_flag(CH5_ID, CH5_FIRST_DAY, "kept", CH5_OPEN_DONE + 1))
	flags_list.append(StoryLine.interlude_flag(1))
	return flags_list


## 6장의 하루(해낸 수는 문이 찬 값). score를 주면 열쇠 의뢰를 그 점수의 고정 조건으로 바꾼 일정이다. opened면 열린 표시(amended)를 더한다.
func _ch6_day(day_number: int, opened: bool, score := -1) -> DayState:
	var flags_list: Array = _ch6_prior_flags()
	if opened:
		flags_list.append(StoryLine.open_flag(CH6_ID, CH6_FIRST_DAY, "amended"))
	var marked := StoryLine.with_marks(PackedStringArray(flags_list), _ch1_schedule().chapters)
	var sched: DaySchedule = _ch1_schedule() if score < 0 else _scored_schedule(score, CH6_KEY_ID, _ch6_scheds)
	var day := DayState.new(load(Session.ECONOMY_PATH), load(Session.DAY_PATH), load(Session.CATALOG_PATH), sched, load(Session.REPUTATION_PATH))
	day.restore({"version": DayState.SAVE_VERSION, "day": day_number, "money": 100, "owned": [],
		"reputation": 40, "dice_seed": 7, "flags": _story_flags(Array(marked), CH6_OPEN_DONE)})
	return day


func _counter_ch6_key() -> String:
	var day := _ch6_day(CH6_FIRST_DAY, true)
	_story_go(day, _ch3_tale(CH6_KEY_ID).commission.client_name)
	_screen(Session.COUNTER_PATH, day)
	return "카운터: 6장 첫날(82일차) 열쇠 손님 아델레(amended 문단) — 꼬리표 이야기 2막 1장, 사연 %d자" % day.current_dialogue().length()


func _closing_ch6_open() -> String:
	var day := _ch6_day(CH6_FIRST_DAY - 1, false)
	_story_to_closing(day, 0)
	_screen(Session.CLOSING_PATH, day)
	var opened := str(day.closing_summary().get("story_opened", ""))
	if opened != CH6_ID:
		push_error("ui_shots: closing-ch6-open이 6장이 열린 폐점이 아니다 (열림 '%s')" % opened)
	return "폐점: 81일차 — 6장의 문이 열린 날 (열림 %s)" % opened


func _closing_ch6_kept() -> String:
	var day := _ch6_day(CH6_FIRST_DAY, true, 100)
	_story_to_closing(day, 3, _ch4_hand_record(false), false)
	_screen(Session.CLOSING_PATH, day)
	var ended: Variant = day.closing_summary().get("story_ended", {})
	if not (ended is Dictionary) or (ended as Dictionary).is_empty():
		push_error("ui_shots: 6장이 끝난 폐점이 아니다 (story_ended %s)" % str(ended))
	return "폐점: 6장이 해냄으로 끝난 날 — 끝 글 + 이레네 증인 줄 (끝 %s)" % str(ended)


# ---------------------------------------------------------------- 실제 7장(purse)의 열(계획 105 결정 2853)

const CH7_ID := "purse"
const CH7_KEY_ID := &"purse_nella"
const CH7_FIRST_DAY := 108
## 6장이 끝났을 때 해낸 수에 7장 문 해낸 수 12를 더한 값(7장 문 min_done 12).
const CH7_OPEN_DONE := CH6_OPEN_DONE + 1 + 12


## 6장이 해냄으로 끝난 앞 장 표시 — 7장 증인 줄 둘(story.end.circuit.kept · knot.town_gown)을 함께 선다.
func _ch7_prior_flags() -> Array:
	var flags_list: Array = _ch6_prior_flags()
	flags_list.append(StoryLine.open_flag(CH6_ID, CH6_FIRST_DAY, "amended"))
	flags_list.append(StoryLine.done_flag(CH6_ID, CH6_FIRST_DAY, "kept", CH6_OPEN_DONE + 1))
	flags_list.append("story.end.circuit.kept")
	flags_list.append("knot.town_gown")
	return flags_list


## 7장의 하루. 갈래 watched는 6장 끝이 kept인 저장에서 선다. score를 주면 열쇠 의뢰를 그 점수의 고정 조건으로 바꾼 일정이다.
func _ch7_day(day_number: int, opened: bool, score := -1) -> DayState:
	var flags_list: Array = _ch7_prior_flags()
	if opened:
		flags_list.append(StoryLine.open_flag(CH7_ID, CH7_FIRST_DAY, "watched"))
	var marked := StoryLine.with_marks(PackedStringArray(flags_list), _ch1_schedule().chapters)
	var sched: DaySchedule = _ch1_schedule() if score < 0 else _scored_schedule(score, CH7_KEY_ID, _ch7_scheds)
	var day := DayState.new(load(Session.ECONOMY_PATH), load(Session.DAY_PATH), load(Session.CATALOG_PATH), sched, load(Session.REPUTATION_PATH))
	day.restore({"version": DayState.SAVE_VERSION, "day": day_number, "money": 100, "owned": [],
		"reputation": 40, "dice_seed": 7, "flags": _story_flags(Array(marked), CH7_OPEN_DONE)})
	return day


func _counter_ch7_key() -> String:
	var day := _ch7_day(CH7_FIRST_DAY, true)
	_story_go(day, _ch3_tale(CH7_KEY_ID).commission.client_name)
	_screen(Session.COUNTER_PATH, day)
	return "카운터: 7장 첫날(108일차) 열쇠 손님 넬라(watched 문단) — 꼬리표 이야기 2막 2장, 사연 %d자" % day.current_dialogue().length()


func _closing_ch7_open() -> String:
	var day := _ch7_day(CH7_FIRST_DAY - 1, false)
	_story_to_closing(day, 0)
	_screen(Session.CLOSING_PATH, day)
	var opened := str(day.closing_summary().get("story_opened", ""))
	if opened != CH7_ID:
		push_error("ui_shots: closing-ch7-open이 7장이 열린 폐점이 아니다 (열림 '%s')" % opened)
	return "폐점: 107일차 — 7장의 문이 열린 날 (열림 %s)" % opened


func _closing_ch7_kept() -> String:
	var day := _ch7_day(CH7_FIRST_DAY, true, 100)
	_story_to_closing(day, 3, _ch4_hand_record(false), false)
	_screen(Session.CLOSING_PATH, day)
	var ended: Variant = day.closing_summary().get("story_ended", {})
	if not (ended is Dictionary) or (ended as Dictionary).is_empty():
		push_error("ui_shots: 7장이 끝난 폐점이 아니다 (story_ended %s)" % str(ended))
	return "폐점: 7장이 해냄으로 끝난 날 — 끝 글 + 증인 줄 둘 (끝 %s)" % str(ended)


# ---------------------------------------------------------------- 실제 8장(league)의 열(계획 110 결정 2910)

const CH8_ID := "league"
const CH8_KEY_ID := &"league_serafina"
const CH8_FIRST_DAY := 136
## 7장이 끝났을 때 해낸 수에 8장 문 해낸 수 12를 더한 값.
const CH8_OPEN_DONE := CH7_OPEN_DONE + 1 + 12


## 7장이 해냄으로 끝난 앞 장 표시 — 8장 증인 줄 둘(story.end.purse.kept · letter_kept)과 갈래 bent의 서약 표시.
func _ch8_prior_flags() -> Array:
	var flags_list: Array = _ch7_prior_flags()
	flags_list.append(StoryLine.open_flag(CH7_ID, CH7_FIRST_DAY, "watched"))
	flags_list.append(StoryLine.done_flag(CH7_ID, CH7_FIRST_DAY, "kept", CH7_OPEN_DONE + 1))
	flags_list.append("story.end.purse.kept")
	flags_list.append("knot.letter")
	flags_list.append("letter_kept")
	flags_list.append("story.oath_bent")
	return flags_list


## 8장의 하루. 갈래 bent는 서약이 bent인 저장에서 선다. score를 주면 열쇠 의뢰를 그 점수의 고정 조건으로 바꾼 일정이다.
func _ch8_day(day_number: int, opened: bool, score := -1) -> DayState:
	var flags_list: Array = _ch8_prior_flags()
	if opened:
		flags_list.append(StoryLine.open_flag(CH8_ID, CH8_FIRST_DAY, "bent"))
	var marked := StoryLine.with_marks(PackedStringArray(flags_list), _ch1_schedule().chapters)
	var sched: DaySchedule = _ch1_schedule() if score < 0 else _scored_schedule(score, CH8_KEY_ID, _ch8_scheds)
	var day := DayState.new(load(Session.ECONOMY_PATH), load(Session.DAY_PATH), load(Session.CATALOG_PATH), sched, load(Session.REPUTATION_PATH))
	day.restore({"version": DayState.SAVE_VERSION, "day": day_number, "money": 100, "owned": [],
		"reputation": 40, "dice_seed": 7, "flags": _story_flags(Array(marked), CH8_OPEN_DONE)})
	return day


func _counter_ch8_key() -> String:
	var day := _ch8_day(CH8_FIRST_DAY, true)
	_story_go(day, _ch3_tale(CH8_KEY_ID).commission.client_name)
	_screen(Session.COUNTER_PATH, day)
	return "카운터: 8장 첫날(136일차) 열쇠 손님 세라피나(bent 문단) — 꼬리표 이야기 2막 3장, 사연 %d자" % day.current_dialogue().length()


func _closing_ch8_open() -> String:
	var day := _ch8_day(CH8_FIRST_DAY - 1, false)
	_story_to_closing(day, 0)
	_screen(Session.CLOSING_PATH, day)
	var opened := str(day.closing_summary().get("story_opened", ""))
	if opened != CH8_ID:
		push_error("ui_shots: closing-ch8-open이 8장이 열린 폐점이 아니다 (열림 '%s')" % opened)
	return "폐점: 135일차 — 8장의 문이 열린 날 (열림 %s)" % opened


func _closing_ch8_kept() -> String:
	var day := _ch8_day(CH8_FIRST_DAY, true, 100)
	_story_to_closing(day, 3, _ch4_hand_record(false), false)
	_screen(Session.CLOSING_PATH, day)
	var ended: Variant = day.closing_summary().get("story_ended", {})
	if not (ended is Dictionary) or (ended as Dictionary).is_empty():
		push_error("ui_shots: 8장이 끝난 폐점이 아니다 (story_ended %s)" % str(ended))
	return "폐점: 8장이 해냄으로 끝난 날 — 끝 글 + 증인 줄 둘 (끝 %s)" % str(ended)


# ---------------------------------------------------------------- 실제 9장(rite)의 열(계획 115 결정 3018)

const CH9_ID := "rite"
const CH9_KEY_ID := &"rite_anselmo"
const CH9_FIRST_DAY := 164
## 8장이 끝났을 때 해낸 수에 9장 문 해낸 수 12를 더한 값.
const CH9_OPEN_DONE := CH8_OPEN_DONE + 1 + 12


## 8장이 해냄으로 끝난 앞 장 표시 — 9장 문(knot.inn · 편지 줄)과 증인 줄 둘(knot.wedding · lamberto_met).
func _ch9_prior_flags() -> Array:
	var flags_list: Array = _ch8_prior_flags()
	flags_list.append(StoryLine.open_flag(CH8_ID, CH8_FIRST_DAY, "bent"))
	flags_list.append(StoryLine.done_flag(CH8_ID, CH8_FIRST_DAY, "kept", CH8_OPEN_DONE + 1))
	flags_list.append("story.end.league.kept")
	flags_list.append("knot.inn")
	flags_list.append("inn_kept")
	flags_list.append("knot.wedding")
	flags_list.append("lamberto_met")
	return flags_list


## 9장의 하루. 갈래는 base(앞 장 edict 끝 표시가 없는 저장)로 선다. score를 주면 열쇠 의뢰를 그 점수의 고정 조건으로 바꾼 일정이다.
func _ch9_day(day_number: int, opened: bool, score := -1) -> DayState:
	var flags_list: Array = _ch9_prior_flags()
	if opened:
		flags_list.append(StoryLine.open_flag(CH9_ID, CH9_FIRST_DAY, "base"))
	var marked := StoryLine.with_marks(PackedStringArray(flags_list), _ch1_schedule().chapters)
	var sched: DaySchedule = _ch1_schedule() if score < 0 else _scored_schedule(score, CH9_KEY_ID, _ch9_scheds)
	var day := DayState.new(load(Session.ECONOMY_PATH), load(Session.DAY_PATH), load(Session.CATALOG_PATH), sched, load(Session.REPUTATION_PATH))
	day.restore({"version": DayState.SAVE_VERSION, "day": day_number, "money": 100, "owned": [],
		"reputation": 40, "dice_seed": 7, "flags": _story_flags(Array(marked), CH9_OPEN_DONE)})
	return day


func _counter_ch9_key() -> String:
	var day := _ch9_day(CH9_FIRST_DAY, true)
	_story_go(day, _ch3_tale(CH9_KEY_ID).commission.client_name)
	_screen(Session.COUNTER_PATH, day)
	return "카운터: 9장 첫날(164일차) 열쇠 손님 안셀모(base 문단) — 꼬리표 이야기 2막 4장, 사연 %d자" % day.current_dialogue().length()


func _closing_ch9_open() -> String:
	var day := _ch9_day(CH9_FIRST_DAY - 1, false)
	_story_to_closing(day, 0)
	_screen(Session.CLOSING_PATH, day)
	var opened := str(day.closing_summary().get("story_opened", ""))
	if opened != CH9_ID:
		push_error("ui_shots: closing-ch9-open이 9장이 열린 폐점이 아니다 (열림 '%s')" % opened)
	return "폐점: 163일차 — 9장의 문이 열린 날 (열림 %s)" % opened


func _closing_ch9_kept() -> String:
	var day := _ch9_day(CH9_FIRST_DAY, true, 100)
	_story_to_closing(day, 3, _ch4_hand_record(false), false)
	_screen(Session.CLOSING_PATH, day)
	var ended: Variant = day.closing_summary().get("story_ended", {})
	if not (ended is Dictionary) or (ended as Dictionary).is_empty():
		push_error("ui_shots: 9장이 끝난 폐점이 아니다 (story_ended %s)" % str(ended))
	return "폐점: 9장이 해냄으로 끝난 날 — 끝 글 + 증인 줄 둘 (끝 %s)" % str(ended)


# ---------------------------------------------------------------- 실제 10장(draft)의 열(계획 118 결정 3075)

const CH10_ID := "draft"
const CH10_KEY_ID := &"draft_nino"
const CH10_FIRST_DAY := 192
## 9장이 끝났을 때 해낸 수에 10장 문 해낸 수 12를 더한 값.
const CH10_OPEN_DONE := CH9_OPEN_DONE + 1 + 12


## 9장이 해냄으로 끝난 앞 장 표시 — 10장 문(knot.letter · knot.inn · knot.leaflet)과 증인 줄 둘(story.end.purse.kept는 8장 사슬에 이미 있다 · leaflet_kept).
func _ch10_prior_flags() -> Array:
	var flags_list: Array = _ch9_prior_flags()
	flags_list.append(StoryLine.open_flag(CH9_ID, CH9_FIRST_DAY, "base"))
	flags_list.append(StoryLine.done_flag(CH9_ID, CH9_FIRST_DAY, "kept", CH9_OPEN_DONE + 1))
	flags_list.append("story.end.rite.kept")
	flags_list.append("knot.leaflet")
	flags_list.append("leaflet_kept")
	return flags_list


## 10장의 하루. 갈래는 base로 열린다(open_flag가 굳힌다 — settled의 입력은 rite kept지만 열림 표시가 이긴다). score를 주면 열쇠 의뢰를 그 점수의 고정 조건으로 바꾼 일정이다.
func _ch10_day(day_number: int, opened: bool, score := -1) -> DayState:
	var flags_list: Array = _ch10_prior_flags()
	if opened:
		flags_list.append(StoryLine.open_flag(CH10_ID, CH10_FIRST_DAY, "base"))
	var marked := StoryLine.with_marks(PackedStringArray(flags_list), _ch1_schedule().chapters)
	var sched: DaySchedule = _ch1_schedule() if score < 0 else _scored_schedule(score, CH10_KEY_ID, _ch10_scheds)
	var day := DayState.new(load(Session.ECONOMY_PATH), load(Session.DAY_PATH), load(Session.CATALOG_PATH), sched, load(Session.REPUTATION_PATH))
	day.restore({"version": DayState.SAVE_VERSION, "day": day_number, "money": 100, "owned": [],
		"reputation": 40, "dice_seed": 7, "flags": _story_flags(Array(marked), CH10_OPEN_DONE)})
	return day


func _counter_ch10_key() -> String:
	var day := _ch10_day(CH10_FIRST_DAY, true)
	_story_go(day, _ch3_tale(CH10_KEY_ID).commission.client_name)
	_screen(Session.COUNTER_PATH, day)
	return "카운터: 10장 첫날(192일차) 열쇠 손님 니노(base 문단) — 꼬리표 이야기 2막 5장, 사연 %d자" % day.current_dialogue().length()


func _closing_ch10_open() -> String:
	var day := _ch10_day(CH10_FIRST_DAY - 1, false)
	_story_to_closing(day, 0)
	_screen(Session.CLOSING_PATH, day)
	var opened := str(day.closing_summary().get("story_opened", ""))
	if opened != CH10_ID:
		push_error("ui_shots: closing-ch10-open이 10장이 열린 폐점이 아니다 (열림 '%s')" % opened)
	return "폐점: 191일차 — 10장의 문이 열린 날 (열림 %s)" % opened


func _closing_ch10_kept() -> String:
	var day := _ch10_day(CH10_FIRST_DAY, true, 100)
	_story_to_closing(day, 3, _ch4_hand_record(false), false)
	_screen(Session.CLOSING_PATH, day)
	var ended: Variant = day.closing_summary().get("story_ended", {})
	if not (ended is Dictionary) or (ended as Dictionary).is_empty():
		push_error("ui_shots: 10장이 끝난 폐점이 아니다 (story_ended %s)" % str(ended))
	return "폐점: 10장이 해냄으로 끝난 날 — 끝 글 + 증인 줄 둘 (끝 %s)" % str(ended)


# ---------------------------------------------------------------- 실제 11장(unended)의 열 · 2막 막간 판(계획 129 결정 3175)

const CH11_ID := "unended"
const CH11_KEY_ID := &"unended_zanobi"
const CH11_FIRST_DAY := 220
## 10장이 끝났을 때 해낸 수에 11장 문 해낸 수 12를 더한 값.
const CH11_OPEN_DONE := CH10_OPEN_DONE + 1 + 12


## 10장이 해냄으로 끝난 앞 장 표시 — 11장 문(knot.marketday)과 앞 장 끝 표시 · 증인 줄 표시(widow_kept · knot.widow). 사슬에 이미 있는 것은 더하지 않는다.
func _ch11_prior_flags() -> Array:
	var flags_list: Array = _ch10_prior_flags()
	flags_list.append(StoryLine.open_flag(CH10_ID, CH10_FIRST_DAY, "base"))
	flags_list.append(StoryLine.done_flag(CH10_ID, CH10_FIRST_DAY, "kept", CH10_OPEN_DONE + 1))
	for flag in ["story.end.draft.kept", "knot.marketday", "widow_kept", "knot.widow"]:
		if not flags_list.has(flag):
			flags_list.append(flag)
	return flags_list


## 11장의 하루. 갈래는 가장 긴 inked로 열린다. score를 주면 열쇠 의뢰를 그 점수의 고정 조건으로 바꾼 일정이다.
func _ch11_day(day_number: int, opened: bool, score := -1, losses := 0) -> DayState:
	var flags_list: Array = _ch11_prior_flags()
	if opened:
		flags_list.append(StoryLine.open_flag(CH11_ID, day_number if losses == 0 else CH11_FIRST_DAY + 3 * losses, "inked", losses))
	var marked := StoryLine.with_marks(PackedStringArray(flags_list), _ch1_schedule().chapters)
	var sched: DaySchedule = _ch1_schedule() if score < 0 else _scored_schedule(score, CH11_KEY_ID, _ch11_scheds)
	var day := DayState.new(load(Session.ECONOMY_PATH), load(Session.DAY_PATH), load(Session.CATALOG_PATH), sched, load(Session.REPUTATION_PATH))
	day.restore({"version": DayState.SAVE_VERSION, "day": day_number, "money": 100, "owned": [],
		"reputation": 40, "dice_seed": 7, "flags": _story_flags(Array(marked), CH11_OPEN_DONE)})
	return day


func _counter_ch11_key() -> String:
	var day := _ch11_day(CH11_FIRST_DAY, true)
	_story_go(day, _ch3_tale(CH11_KEY_ID).commission.client_name)
	_screen(Session.COUNTER_PATH, day)
	return "카운터: 11장 첫날(220일차) 열쇠 손님 자노비(inked 문단) — 꼬리표 이야기 2막 6장, 사연 %d자" % day.current_dialogue().length()


func _counter_ch11_retry1() -> String:
	var day := _ch11_day(CH11_FIRST_DAY + 3, true, -1, 1)
	_story_go(day, _ch3_tale(CH11_KEY_ID).commission.client_name)
	_screen(Session.COUNTER_PATH, day)
	return "카운터: 11장 열쇠 손님 자노비 — 223일차 한 번 진 뒤 다시 청함 1, 사연 %d자" % day.current_dialogue().length()


func _closing_ch11_open() -> String:
	var day := _ch11_day(CH11_FIRST_DAY - 1, false)
	_story_to_closing(day, 0)
	_screen(Session.CLOSING_PATH, day)
	var opened := str(day.closing_summary().get("story_opened", ""))
	if opened != CH11_ID:
		push_error("ui_shots: closing-ch11-open이 11장이 열린 폐점이 아니다 (열림 '%s')" % opened)
	return "폐점: 219일차 — 11장의 문이 열린 날 (열림 %s)" % opened


func _closing_ch11_kept() -> String:
	var day := _ch11_day(CH11_FIRST_DAY, true, 100)
	_story_to_closing(day, 3, _ch4_hand_record(false), false)
	_screen(Session.CLOSING_PATH, day)
	var ended: Variant = day.closing_summary().get("story_ended", {})
	if not (ended is Dictionary) or (ended as Dictionary).is_empty():
		push_error("ui_shots: 11장이 끝난 폐점이 아니다 (story_ended %s)" % str(ended))
	return "폐점: 11장이 해냄으로 끝난 날 — 끝 글 + 증인 줄 (끝 %s)" % str(ended)


# ---------------------------------------------------------------- 실제 12장(posted)의 열(계획 203 결정 3261)

const CH12_ID := "posted"
const CH12_KEY_ID := &"posted_nino"
const CH12_FIRST_DAY := 250
## 11장이 끝났을 때 해낸 수에 12장 문 해낸 수 12를 더한 값.
const CH12_OPEN_DONE := CH11_OPEN_DONE + 1 + 12


## 11장이 해냄으로 끝난 앞 장 표시 — 12장 갈래 fallen의 입력(story.end.unended.kept)과 2막 막간을 본 표시. 사슬에 이미 있는 것은 더하지 않는다.
func _ch12_prior_flags() -> Array:
	var flags_list: Array = _ch11_prior_flags()
	flags_list.append(StoryLine.open_flag(CH11_ID, CH11_FIRST_DAY, "inked"))
	flags_list.append(StoryLine.done_flag(CH11_ID, CH11_FIRST_DAY, "kept", CH11_OPEN_DONE + 1))
	for flag in ["story.end.unended.kept", StoryLine.interlude_flag(2)]:
		if not flags_list.has(flag):
			flags_list.append(flag)
	return flags_list


## 12장의 하루. 갈래는 fallen으로 열린다. score를 주면 열쇠 의뢰를 그 점수의 고정 조건으로 바꾼 일정이다.
func _ch12_day(day_number: int, opened: bool, score := -1) -> DayState:
	var flags_list: Array = _ch12_prior_flags()
	if opened:
		flags_list.append(StoryLine.open_flag(CH12_ID, day_number, "fallen"))
	var marked := StoryLine.with_marks(PackedStringArray(flags_list), _ch1_schedule().chapters)
	var sched: DaySchedule = _ch1_schedule() if score < 0 else _scored_schedule(score, CH12_KEY_ID, _ch12_scheds)
	var day := DayState.new(load(Session.ECONOMY_PATH), load(Session.DAY_PATH), load(Session.CATALOG_PATH), sched, load(Session.REPUTATION_PATH))
	day.restore({"version": DayState.SAVE_VERSION, "day": day_number, "money": 100, "owned": [],
		"reputation": 40, "dice_seed": 7, "flags": _story_flags(Array(marked), CH12_OPEN_DONE)})
	return day


func _counter_ch12_key() -> String:
	var day := _ch12_day(CH12_FIRST_DAY, true)
	_story_go(day, _ch3_tale(CH12_KEY_ID).commission.client_name)
	_screen(Session.COUNTER_PATH, day)
	return "카운터: 12장 첫날(250일차) 열쇠 손님 니노(fallen 문단) — 꼬리표 이야기 3막 1장, 사연 %d자" % day.current_dialogue().length()


func _closing_ch12_open() -> String:
	var day := _ch12_day(CH12_FIRST_DAY - 1, false)
	_story_to_closing(day, 0)
	_screen(Session.CLOSING_PATH, day)
	var opened := str(day.closing_summary().get("story_opened", ""))
	if opened != CH12_ID:
		push_error("ui_shots: closing-ch12-open이 12장이 열린 폐점이 아니다 (열림 '%s')" % opened)
	return "폐점: 249일차 — 12장의 문이 열린 날 (열림 %s)" % opened


func _closing_ch12_kept() -> String:
	var day := _ch12_day(CH12_FIRST_DAY, true, 100)
	_story_to_closing(day, 3, _ch4_hand_record(false), false)
	_screen(Session.CLOSING_PATH, day)
	var ended: Variant = day.closing_summary().get("story_ended", {})
	if not (ended is Dictionary) or (ended as Dictionary).is_empty():
		push_error("ui_shots: 12장이 끝난 폐점이 아니다 (story_ended %s)" % str(ended))
	return "폐점: 12장이 해냄으로 끝난 날 — 끝 글 + 증인 줄 (끝 %s)" % str(ended)


# ---------------------------------------------------------------- 실제 13장(signs)의 열(계획 207 결정 3306)

const CH13_ID := "signs"
const CH13_KEY_ID := &"signs_modesto"
const CH13_FIRST_DAY := 280
## 12장이 끝났을 때 해낸 수에 13장 문 해낸 수 12를 더한 값.
const CH13_OPEN_DONE := CH12_OPEN_DONE + 1 + 12


## 12장이 해냄으로 끝난 앞 장 표시 — 13장 갈래 answered의 입력(story.end.posted.kept)과 gemma_met. 사슬에 이미 있는 것은 더하지 않는다.
func _ch13_prior_flags() -> Array:
	var flags_list: Array = _ch12_prior_flags()
	flags_list.append(StoryLine.open_flag(CH12_ID, CH12_FIRST_DAY, "fallen"))
	flags_list.append(StoryLine.done_flag(CH12_ID, CH12_FIRST_DAY, "kept", CH12_OPEN_DONE + 1))
	for flag in ["story.end.posted.kept", "gemma_met"]:
		if not flags_list.has(flag):
			flags_list.append(flag)
	return flags_list


## 13장의 하루. 갈래는 answered로 열린다. score를 주면 열쇠 의뢰를 그 점수의 고정 조건으로 바꾼 일정이다.
func _ch13_day(day_number: int, opened: bool, score := -1) -> DayState:
	var flags_list: Array = _ch13_prior_flags()
	if opened:
		flags_list.append(StoryLine.open_flag(CH13_ID, day_number, "answered"))
	var marked := StoryLine.with_marks(PackedStringArray(flags_list), _ch1_schedule().chapters)
	var sched: DaySchedule = _ch1_schedule() if score < 0 else _scored_schedule(score, CH13_KEY_ID, _ch13_scheds)
	var day := DayState.new(load(Session.ECONOMY_PATH), load(Session.DAY_PATH), load(Session.CATALOG_PATH), sched, load(Session.REPUTATION_PATH))
	day.restore({"version": DayState.SAVE_VERSION, "day": day_number, "money": 100, "owned": [],
		"reputation": 40, "dice_seed": 7, "flags": _story_flags(Array(marked), CH13_OPEN_DONE)})
	return day


func _counter_ch13_key() -> String:
	var day := _ch13_day(CH13_FIRST_DAY, true)
	_story_go(day, _ch3_tale(CH13_KEY_ID).commission.client_name)
	_screen(Session.COUNTER_PATH, day)
	return "카운터: 13장 첫날(280일차) 열쇠 손님 모데스토(answered 문단) — 꼬리표 이야기 3막 2장, 사연 %d자" % day.current_dialogue().length()


func _closing_ch13_open() -> String:
	var day := _ch13_day(CH13_FIRST_DAY - 1, false)
	_story_to_closing(day, 0)
	_screen(Session.CLOSING_PATH, day)
	var opened := str(day.closing_summary().get("story_opened", ""))
	if opened != CH13_ID:
		push_error("ui_shots: closing-ch13-open이 13장이 열린 폐점이 아니다 (열림 '%s')" % opened)
	return "폐점: 279일차 — 13장의 문이 열린 날 (열림 %s)" % opened


func _closing_ch13_kept() -> String:
	var day := _ch13_day(CH13_FIRST_DAY, true, 100)
	_story_to_closing(day, 3, _ch4_hand_record(false), false)
	_screen(Session.CLOSING_PATH, day)
	var ended: Variant = day.closing_summary().get("story_ended", {})
	if not (ended is Dictionary) or (ended as Dictionary).is_empty():
		push_error("ui_shots: 13장이 끝난 폐점이 아니다 (story_ended %s)" % str(ended))
	return "폐점: 13장이 해냄으로 끝난 날 — 끝 글 + 증인 줄 없음 (끝 %s)" % str(ended)


## 11장이 해냄으로 끝난 다음 날(221일차) 아침. 1막 해냄 · 1막 막간을 본 표시는 앞 장 사슬에 있다. 판을 봤으면(seen) 2막 막간 표시까지 더한다.
func _ch11_after_day(seen: bool) -> DayState:
	var flags_list: Array = _ch11_prior_flags()
	flags_list.append(StoryLine.done_flag(CH11_ID, CH11_FIRST_DAY, "kept", CH11_OPEN_DONE + 1))
	if seen:
		flags_list.append(StoryLine.interlude_flag(2))
	var marked := StoryLine.with_marks(PackedStringArray(flags_list), _ch1_schedule().chapters)
	var day := DayState.new(load(Session.ECONOMY_PATH), load(Session.DAY_PATH), load(Session.CATALOG_PATH), _ch1_schedule(), load(Session.REPUTATION_PATH))
	day.restore({"version": DayState.SAVE_VERSION, "day": CH11_FIRST_DAY + 1, "money": 100, "owned": [],
		"reputation": 40, "dice_seed": 7, "flags": _story_flags(Array(marked), CH11_OPEN_DONE + 1)})
	return day


func _counter_interlude2_kept() -> String:
	var day := _ch11_after_day(false)
	_screen(Session.COUNTER_PATH, day)
	_check_interlude_panel("counter-interlude2-kept", day, Ui.SCABBARD_UNTIED_PATH, CH11_ID)
	return "카운터: 11장이 해냄으로 끝난 다음 날 아침 — 2막 막간 판(줄 L1 · L2), 앞 막에서 푼 끈 없는 칼집"


func _closing_interlude2_kept() -> String:
	var day := _ch11_after_day(true)
	_story_to_closing(day, 0)
	_screen(Session.CLOSING_PATH, day)
	var card := StoryText.closing_card(day.flags, day.schedule.chapters, day.day_number, day.reputation, day.closing_summary(), day.schedule.tales, day.schedule.news)
	if card.size() != 3 or not card.has("head") or not card.has("mood") or not card.has("progress"):
		push_error("ui_shots: closing-interlude2-kept의 카드 열쇠가 head · mood · progress뿐이 아니다 %s" % str(card.keys()))
	_check_wall("closing-interlude2-kept", Ui.SCABBARD_UNTIED_PATH)
	return "폐점: 11장 뒤 막간의 날(221일차) — 카드 head · mood · progress, 끈 없는 벽 칼집"


const ENDING_BASE := "칼집의 끈을 풀고 나서야 도시는 조용히 숨을 돌렸고 사람들은 서로의 이름을 다시 불렀다. "
const ENDING_BODY_CHARS := 110
const ENDING_LINE_CHARS := 40
const ENDING_LINE_COUNT := 8


## 머리 낱말 뒤를 ENDING_BASE로 채워 정확히 length자로 자른 글.
func _fit_text(head: String, length: int) -> String:
	var out := head
	while out.length() < length:
		out += ENDING_BASE
	return out.substr(0, length)


## 문단마다 정확히 110자(머리 낱말이 달라 서로 다른 문단).
func _ending_body(paragraphs: int) -> PackedStringArray:
	var heads: Array[String] = ["새벽에는 ", "낮에는 ", "저녁에는 ", "밤에는 "]
	var out := PackedStringArray()
	for i in mini(paragraphs, heads.size()):
		out.append(_fit_text(heads[i], ENDING_BODY_CHARS))
	return out


## 줄마다 정확히 40자(머리 "그날 N — "이 서로 다름).
func _ending_lines() -> PackedStringArray:
	var out := PackedStringArray()
	for i in ENDING_LINE_COUNT:
		out.append(_fit_text("그날 %d — " % (i + 1), ENDING_LINE_CHARS))
	return out


## 폭 ProloguePanel.TEXT_WIDTH로 줄바꿈한 글(문단은 \n)의 높이 = 줄 수 x (글꼴 높이 + line_spacing) — _text_bottom과 같은 셈. 글꼴 · 줄 사이는 label의 것.
func _wrapped_height(text: String, font_size: int, label: Label) -> int:
	if text == "":
		return 0
	var font: Font = label.get_theme_font("font")
	var line_height := font.get_height(font_size)
	var lines := roundi(font.get_multiline_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, ProloguePanel.TEXT_WIDTH, font_size).y / line_height)
	return ceili(lines * (line_height + label.get_theme_constant("line_spacing")))


## 본문(높이 body_h) 아래에 font_size 글꼴의 줄을 앞에서부터 놓아 한도(limit) 안에 드는 가장 큰 N. 본문만으로 넘으면 0.
func _fit_n(body_h: int, lines: PackedStringArray, font_size: int, label: Label, limit: int) -> int:
	if body_h > limit:
		return 0
	var best := 0
	for n in range(1, lines.size() + 1):
		if body_h + _wrapped_height(StoryText.PARAGRAPH_GAP.join(lines.slice(0, n)), font_size, label) <= limit:
			best = n
	return best


## 계획 200 C4(결정 3230): 엔딩 판 '그날' 줄 상한 재기. 글 = 본문 3문단 x 110자 + 줄 8 x 40자를 직접 지어 ProloguePanel에 넘긴다(interlude_text는 상한 2에서 잘려 재지 못한다).
func _counter_ending_lines() -> String:
	var day := _ch11_after_day(true)
	_screen(Session.COUNTER_PATH, day)
	if _node.find_child("ProloguePanel", true, false) != null:
		push_error("ui_shots: counter-ending-lines — 찍기 전에 ProloguePanel이 이미 있다(겹친 판)")
	var chapter := StoryLine.find(day.schedule.chapters, StringName(CH11_ID))
	var body := _ending_body(3)
	var lines := _ending_lines()
	var text := StoryText.PARAGRAPH_GAP.join(body) + StoryText.PARAGRAPH_GAP + StoryText.PARAGRAPH_GAP.join(lines)
	if _node is Control and chapter != null:
		ProloguePanel.open(_node as Control, text, chapter.interlude_sign)
	else:
		push_error("ui_shots: counter-ending-lines — 카운터 루트가 Control이 아니거나 11장이 없다")
	var text_label := _node.find_child("PrologueText", true, false) as Label
	for piece in body:
		if text_label == null or not text_label.text.contains(piece):
			push_error("ui_shots: counter-ending-lines — PrologueText에 본문 문단이 없다")
	for piece in lines:
		if text_label == null or not text_label.text.contains(piece):
			push_error("ui_shots: counter-ending-lines — PrologueText에 '그날' 줄이 없다: %s" % piece)
	return "카운터: 엔딩 판 재기 — 본문 3문단 × 110자 + '그날' 줄 8 × 40자를 직접 지어 넘김(200 3230)"


## endingfit 여섯 줄(결정 3230 — 러너는 수 · 꼴만 본다, 맞음은 메인이 읽는다). 좌표는 글 위 = 0인 판 안쪽. 높이는 PrologueText의 글꼴로 잰다.
func _ending_fit_lines(shot: String) -> void:
	if shot != "counter-ending-lines":
		return
	var text_label := _node.find_child("PrologueText", true, false) as Label
	var sign_label := _node.find_child("PrologueSign", true, false) as Label
	if text_label == null or sign_label == null:
		print("endingfit,missing")
		return
	var gap := StoryText.PARAGRAPH_GAP
	var lines := _ending_lines()
	var body3 := _wrapped_height(gap.join(_ending_body(3)), ProloguePanel.TEXT_FONT, text_label)
	var body2 := _wrapped_height(gap.join(_ending_body(2)), ProloguePanel.TEXT_FONT, text_label)
	var lines_22 := _wrapped_height(gap.join(lines), ProloguePanel.TEXT_FONT, text_label)
	var lines_18 := _wrapped_height(gap.join(lines), ProloguePanel.SIGN_FONT, text_label)
	var a_limit := int(ProloguePanel.SIGN_Y) - 8
	var sign_h := _wrapped_height(sign_label.text, ProloguePanel.SIGN_FONT, sign_label)
	var b_limit := int(ProloguePanel.GO_RECT.position.y) - 8 - sign_h - 8
	print("endingfit,body,%d,%d" % [body3, body2])
	print("endingfit,A,%d,%d,%d,%d" % [_fit_n(body3, lines, ProloguePanel.TEXT_FONT, text_label, a_limit), _fit_n(body2, lines, ProloguePanel.TEXT_FONT, text_label, a_limit), a_limit, body3 + lines_22])
	print("endingfit,B,%d,%d,%d,%d" % [_fit_n(body3, lines, ProloguePanel.TEXT_FONT, text_label, b_limit), _fit_n(body2, lines, ProloguePanel.TEXT_FONT, text_label, b_limit), b_limit, body3 + lines_22])
	print("endingfit,C,%d,%d,%d,%d" % [_fit_n(body3, lines, ProloguePanel.SIGN_FONT, text_label, b_limit), _fit_n(body2, lines, ProloguePanel.SIGN_FONT, text_label, b_limit), b_limit, body3 + lines_18])
	# D 두 쪽: 첫 쪽 본문이 한도에 들어야 하고, N은 둘째 쪽(줄만, 22)에 드는 수. 높이 칸은 둘째 쪽 줄 여덟의 높이.
	var d3 := _fit_n(0, lines, ProloguePanel.TEXT_FONT, text_label, a_limit) if body3 <= a_limit else 0
	var d2 := _fit_n(0, lines, ProloguePanel.TEXT_FONT, text_label, a_limit) if body2 <= a_limit else 0
	print("endingfit,D,%d,%d,%d,%d" % [d3, d2, a_limit, lines_22])
	print("endingfit,check,%d,%d" % [body3 + lines_22, _text_bottom(text_label) - floori(text_label.get_global_rect().position.y)])


## 판의 글 바닥(위 + 줄 수 x 줄 높이와 상자 바닥 가운데 큰 쪽). 높이 0으로 둔 글 칸이 아직 안 자랐어도 읽는다.
func _text_bottom(control: Control) -> int:
	var rect := control.get_global_rect()
	var bottom := rect.end.y
	if control is Label:
		var label := control as Label
		bottom = maxf(bottom, rect.position.y + label.get_line_count() * (label.get_line_height() + label.get_theme_constant("line_spacing")))
	return ceili(bottom)


## 글의 실제 오른끝 x: Label은 줄바꿈한 글의 가장 넓은 줄(안 끊기는 낱말이 상자를 넘으면 그만큼), 그 밖은 상자의 오른끝(계획 066 1630 · BACKLOG 065a-3).
func _text_right(control: Control) -> int:
	var rect := control.get_global_rect()
	var right := rect.end.x
	if control is Label:
		var label := control as Label
		var font: Font = label.get_theme_font("font")
		var wrap_width := rect.size.x if label.autowrap_mode != TextServer.AUTOWRAP_OFF else -1.0
		right = rect.position.x + font.get_multiline_string_size(label.text, HORIZONTAL_ALIGNMENT_LEFT, wrap_width, label.get_theme_font_size("font_size")).x
	return ceili(right)


## 보이는 Label 글 오른끝의 최대(root 아래 전부).
func _labels_right(root: Node) -> int:
	var right := 0
	for label in root.find_children("*", "Label", true, false):
		if (label as Label).is_visible_in_tree() and (label as Label).text != "":
			right = maxi(right, _text_right(label as Label))
	return right


## storyfit 줄(계획 065a 결정 1607, 판정은 러너). 글 판: storyfit,<장>,prologue,<판 왼끝>,<위>,<오른끝>,<바닥>,<글 바닥>,<버튼 위>,<칼집과 겹친 넓이>,<간판 바닥(없으면 0)>,<글 오른끝>.
## 폐점: storyfit,<장>,closing,<StoryPanel 왼끝>,<오른끝>,<바닥>,<글 바닥>,<BookPanel 오른끝>,<글 오른끝>. 처음 화면: storyfit,title-story,title,<SaveInfo 글 폭>,<글 바닥>,<NewGame 위>.
func _story_lines(shot: String) -> void:
	if shot == "counter-story-prologue" or shot == "counter-story-resume" or shot == "counter-ch1-prologue" or shot == "counter-ch1-resume" or shot == "counter-interlude-kept" or shot == "counter-interlude-failed" or shot == "counter-interlude2-kept":
		var panel := _node.find_child("ProloguePanel", true, false) as Control
		var text := _node.find_child("PrologueText", true, false) as Control
		var go := _node.find_child("PrologueGo", true, false) as Control
		var slot := _node.find_child("ScabbardSlot", true, false) as Control
		var sign_label := _node.find_child("PrologueSign", true, false) as Control
		if panel == null or text == null or go == null or slot == null:
			print("storyfit,%s,missing" % shot)
			return
		var text_bottom := _text_bottom(text)
		var overlap := int(slot.get_global_rect().intersection(Rect2(text.get_global_rect().position, Vector2(text.size.x, text_bottom - text.get_global_rect().position.y))).get_area())
		var sign_bottom := 0
		var sign_top := 0
		var text_right := _text_right(text)
		if sign_label != null:
			sign_top = floori(sign_label.get_global_rect().position.y)
			text_right = maxi(text_right, _text_right(sign_label))
			sign_bottom = _text_bottom(sign_label)
			overlap += int(slot.get_global_rect().intersection(Rect2(sign_label.get_global_rect().position, Vector2(sign_label.size.x, sign_bottom - sign_label.get_global_rect().position.y))).get_area())
		var box := panel.get_global_rect()
		print("storyfit,%s,prologue,%d,%d,%d,%d,%d,%d,%d,%d,%d,%d" % [shot, floori(box.position.x), floori(box.position.y), ceili(box.end.x), ceili(box.end.y),
				text_bottom, floori(go.get_global_rect().position.y), overlap, sign_bottom, text_right, sign_top])
	elif shot.begins_with("closing-story-") or shot.begins_with("closing-ch1-") or shot.begins_with("closing-ch2-") or shot.begins_with("closing-ch3-") or shot.begins_with("closing-ch4-") or shot.begins_with("closing-ch5-") or shot.begins_with("closing-ch6-") or shot.begins_with("closing-ch7-") or shot.begins_with("closing-ch8-") or shot.begins_with("closing-ch9-") or shot.begins_with("closing-ch10-") or shot.begins_with("closing-ch11-") or shot.begins_with("closing-ch12-") or shot.begins_with("closing-ch13-"):
		var story := _node.find_child("StoryPanel", true, false) as Control
		var book := _node.find_child("BookPanel", true, false) as Control
		if story == null or book == null:
			print("storyfit,%s,missing" % shot)
			return
		var box := story.get_global_rect()
		print("storyfit,%s,closing,%d,%d,%d,%d,%d,%d" % [shot, floori(box.position.x), ceili(box.end.x), ceili(box.end.y), _labels_bottom(story), ceili(book.get_global_rect().end.x), _labels_right(story)])
	elif shot == "title-story" or shot == "title-ch1" or shot == "title-ch2" or shot == "title-ch3" or shot == "title-ch4" or shot == "title-ch5":
		var info := _node.find_child("SaveInfo", true, false) as Label
		var new_game := _node.find_child("NewGame", true, false) as Control
		if info == null or new_game == null:
			print("storyfit,%s,missing" % shot)
			return
		var font: Font = info.get_theme_font("font")
		var width := font.get_string_size(info.text, HORIZONTAL_ALIGNMENT_LEFT, -1, info.get_theme_font_size("font_size")).x
		print("storyfit,%s,title,%d,%d,%d" % [shot, ceili(width), _text_bottom(info), floori(new_game.get_global_rect().position.y)])


## book,<장>,<장부 글의 바닥 y>,<장부 판의 바닥 y> (계획 R03b 작업 5. 판은 글이 넘치면 자라므로 실제 프레임에서 잰다).
func _book_lines(shot: String) -> void:
	if shot != "closing-tale-full" and shot != "closing-result-apprentice-full" and shot != "closing-result-apprentice-pair":
		return
	var panel := _node.find_child("BookPanel", true, false) as Control
	var text_bottom := 0
	for label in (panel.find_children("*", "Label", true, false) if panel != null else []):
		text_bottom = maxi(text_bottom, ceili((label as Label).get_global_rect().end.y))
	print("book,%s,%d,%d" % [shot, text_bottom if panel != null else 99999, ceili(panel.get_global_rect().end.y) if panel != null else 0])


## 찍기 전의 기다림: 도는 트윈이 없고 카운터면 의뢰인이 제 자리에 섰다(계획 062 D2). 트윈 목록 함수는 동적으로 불러 엔진에 없어도 파싱이 깨지지 않는다.
func _settled() -> bool:
	var tree := get_tree()
	if tree.has_method("get_processed_tweens"):
		for tween: Variant in tree.call("get_processed_tweens"):
			if tween is Tween and (tween as Tween).is_running():
				return false
	if _node != null and _node.scene_file_path == Session.COUNTER_PATH:
		var client := _node.get_node_or_null("Client") as Control
		if client != null and not client.position.is_equal_approx(Ui.CLIENT_POS):
			return false
	return true


## 보이는 Label 전역 바닥의 최대(root 아래 전부).
func _labels_bottom(root: Node) -> int:
	var bottom := 0
	for label in root.find_children("*", "Label", true, false):
		if (label as Label).is_visible_in_tree():
			bottom = maxi(bottom, ceili((label as Label).get_global_rect().end.y))
	return bottom


## helpfit,<장>,<글 바닥>,<VBox 바닥>,<판 바닥>,<버튼 위>,<틈>,<HELP_RECT 바닥>,<판 오른끝>,<HELP_RECT 오른끝> (계획 062 D4 · 063. 틈 = VBox 바닥 - 글 바닥, 판정은 러너).
func _help_lines(shot: String) -> void:
	if shot != "help" and not shot.begins_with("help-"):
		return
	var screen := _node.find_child("HelpScreen", true, false)
	var panel: Node = null
	var column: Node = null
	if screen != null:
		var panels := screen.find_children("*", "PanelContainer", true, false)
		panel = panels[0] if not panels.is_empty() else null
	if panel != null:
		var columns := panel.find_children("*", "VBoxContainer", true, false)
		column = columns[0] if not columns.is_empty() else null
	var close := _node.find_child("HelpClose", true, false) as Control
	if panel == null or column == null or close == null:
		print("helpfit,%s,missing" % shot)
		return
	var text_bottom := _labels_bottom(column)
	var column_bottom := ceili((column as Control).get_global_rect().end.y)
	print("helpfit,%s,%d,%d,%d,%d,%d,%d,%d,%d" % [shot, text_bottom, column_bottom, ceili((panel as Control).get_global_rect().end.y),
			floori(close.get_global_rect().position.y), column_bottom - text_bottom, int(HelpOverlay.HELP_RECT.end.y),
			ceili((panel as Control).get_global_rect().end.x), int(HelpOverlay.HELP_RECT.end.x)])


## 줄바꿈 없는 Label은 글자가 차지하는 가로 폭만 상자로 본다(오른쪽 맞춤 TaleNote의 헛겹침을 막는다).
func _text_box(control: Control) -> Rect2:
	var rect := control.get_global_rect()
	if not (control is Label) or (control as Label).autowrap_mode != TextServer.AUTOWRAP_OFF:
		return rect
	var label := control as Label
	var font: Font = label.get_theme_font("font")
	var width := font.get_string_size(label.text, HORIZONTAL_ALIGNMENT_LEFT, -1, label.get_theme_font_size("font_size")).x
	var x := rect.position.x
	if label.horizontal_alignment == HORIZONTAL_ALIGNMENT_CENTER:
		x += (rect.size.x - width) * 0.5
	elif label.horizontal_alignment == HORIZONTAL_ALIGNMENT_RIGHT:
		x = rect.end.x - width
	return Rect2(x, rect.position.y, width, rect.size.y)


## counterfit,<장>,<말풍선 폭>,<높이>,<글 바닥>,<아래 줄 겹침 수>,<가장 좁은 틈>,<먼 끝 x>,<먼 끝 y> (계획 062 D4). 말풍선을 못 찾으면 nopanel.
func _counter_lines(shot: String) -> void:
	if _node == null or _node.scene_file_path != Session.COUNTER_PATH:
		return
	var panel: Control = null
	var walk := _node.find_child("Dialogue", true, false)
	while walk != null and walk != _node:
		if walk is PanelContainer:
			panel = walk as Control
			break
		walk = walk.get_parent()
	if panel == null:
		print("counterfit,%s,nopanel" % shot)
		return
	var boxes: Array[Rect2] = []
	for child in _node.get_children():
		var control := child as Control
		if control == null or not control.is_visible_in_tree():
			continue
		if not (control is Button or (control is Label and not (control as Label).text.is_empty())):
			continue
		var box := _text_box(control) if control is Label else control.get_global_rect()
		if box.position.y >= BELOW_Y:
			boxes.append(box)
	var overlaps := 0
	var min_gap := 9999
	for a in boxes.size():
		for b in range(a + 1, boxes.size()):
			var dx := maxf(boxes[a].position.x - boxes[b].end.x, boxes[b].position.x - boxes[a].end.x)
			var dy := maxf(boxes[a].position.y - boxes[b].end.y, boxes[b].position.y - boxes[a].end.y)
			if dx <= -2.0 and dy <= -2.0:
				overlaps += 1
				continue
			if dx < 0.0 and dy < 0.0:
				min_gap = mini(min_gap, floori(maxf(dx, dy)))
			elif dx < 0.0:
				min_gap = mini(min_gap, floori(dy))
			elif dy < 0.0:
				min_gap = mini(min_gap, floori(dx))
	var far := _far_edge(_node)
	print("counterfit,%s,%d,%d,%d,%d,%d,%d,%d" % [shot, int(panel.size.x), int(panel.size.y), _labels_bottom(panel),
			overlaps, min_gap, ceili(far.x), ceili(far.y)])
