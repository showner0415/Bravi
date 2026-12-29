# Q01 impact table for tests/check.ps1 (decisions 2490~2499). ASCII only: Windows PowerShell 5.1 reads BOM-less files as ANSI.
# Read with Import-PowerShellDataFile: literals only. Globs use -like (a * also crosses /). Paths are repo-relative with /.
# Order of precedence for one changed path: Full -> FullFast -> (reverse index + Rules + Opponents + the test file itself, all hits are added) -> Ignore -> unknown (= Full).
# The reverse index (check.ps1 D2b) already finds the tests that load a path through a "res://" string, a folder string or a scripts/ const; this table only holds what it cannot see.
# scripts/duel split (decision of the main, 2026-12-08): the bot / stats layer (tests/duel_bots.gd and the DuelCore chain: duel_core, duel_record, duel_rules, duel_types, duel_summary, weapon_data, part_effect_data, pose_data, stage_data, scripts/ai/*) is Full; the screen files (duel_hud, opponent_view, result_panel, *_art, *_motion, duel_sounds, ...) are not loaded by the bots (Grep checked) so they are FullFast.
@{
	Ignore = @(
		'docs/*', '*.md', '.claude/*', '.gitignore', '.gitattributes', '.editorconfig', 'tools/*',
		'assets/fonts/*.txt', 'play.ps1', '*.bat', 'measure-*.txt', 'icon.svg', 'icon.svg.import',
		'tests/wait_turn.ps1', 'tests/turn_queue_check.ps1','tests/golden_day_diff.ps1', 'tests/golden_mark_diff.ps1', 'tests/shot_diffbox.ps1', 'tests/curve_check_report.ps1',
		'tests/feel_shots.*', 'tests/run_feel_shots.ps1', 'tests/boar_rig_shots.*', 'tests/run_boar_rig_shots.ps1', 'tests/client_shots.*', 'tests/run_client_shots.ps1', 'tests/motion_reel.*', 'tests/run_motion_reel.ps1', 'tests/motion_reel_duel.*', 'tests/motion_reel_stage.*',
		'tests/hand_shots.*', 'tests/run_hand_shots.ps1', 'tests/run_frame_probe.ps1', 'tests/long_frame_probe.*','tests/run_stage_shots.ps1', 'tests/run_event_digest.ps1'
	)

	# Q02h D1: paths that are left out of the cache key when selection would also ignore them (check.ps1 Test-KeyDrop); a doc-only change keeps the key and the records.
	CacheKeyDrop = @('*.md', '*.txt', 'tests/wait_turn.ps1', 'tests/turn_queue_check.ps1')

	Full = @(
		'scripts/duel/duel_core.gd', 'scripts/duel/duel_record.gd', 'scripts/duel/duel_rules.gd', 'scripts/duel/duel_types.gd', 'scripts/duel/duel_summary.gd',
		'scripts/duel/weapon_data.gd', 'scripts/duel/part_effect_data.gd', 'scripts/duel/pose_data.gd', 'scripts/duel/stage_data.gd',
		'scripts/ai/*', 'scripts/commission/commission.gd', 'scripts/commission/*_condition.gd',
		'data/duel_rules*', 'data/attacks/*', 'data/part_effects.tres', 'data/opponents/*_part_effects.tres', 'data/weapons/*',
		'project.godot',
		'tests/run_tests.gd', 'tests/run_tests.ps1', 'tests/check.ps1', 'tests/impact.psd1', 'tests/verify.ps1', 'tests/godot_path.ps1', 'tests/load_check.gd',
		'tests/duel_bots.gd', 'tests/duel_stats.gd', 'tests/run_duel_stats.ps1'
	)

	# Opponent files whose duel the stats layer runs through a path constant (work0 note 5): a change is Full.
	StatsOpponents = @('opponent_01', 'opponent_03')

	FullFast = @(
		'scripts/*', 'scenes/*', 'assets/ui/*', 'assets/fonts/*.ttf', 'assets/fonts/*.import', 'assets/art/counter/*', 'assets/art/player/*',
		'data/economy_rules.tres', 'data/reputation_rules.tres', 'data/upgrade_catalog.tres', 'data/upgrades/*', 'data/player/*', 'data/hit_feel.tres', 'data/swing_motion.tres', 'data/ambient_motion.tres'
	)

	# Hand rules: only what the reverse index cannot see. Tests = test stems (or helper stems under tests/, which stand for every test that loads them).
	Rules = @(
		@{ Name = 'commissions'; Glob = @('data/commissions/*'); Tests = @('overlay_tests', 'swap_tests', 'swap_mod_tests', 'pool_mod_tests', 'swap_main_tests', 'score_script_tests', 'timed_tests', 'meter_mod_tests', 'extra_order_tests', 'story_words_tests', 'difficulty_path_tests', 'counter_pages_tests', 'habit_tests', 'practice_screen_tests'); Steps = @('storygold', 'storygold100'); Ui = @('select-many', 'select-story', 'select-posture', 'counter-washer', 'counter-bet-falls', 'counter-lace-seq', 'counter-phys-bell', 'counter-phys3-bell', 'counter-relic-extra', 'counter-dice-extra'); Sim = $false },
		@{ Name = 'trials'; Glob = @('data/trials/*'); Tests = @('modifier_tests', 'practice_screen_tests', 'score_script_tests', 'sequence_tests', 'timed_tests', 'provoke_tests', 'close_avoid_tests', 'flourish_tests', 'meter_mod_tests', 'extra_order_tests', 'story_words_tests', 'counter_pages_tests', 'habit_tests'); Steps = @(); Ui = @('select', 'duel-hold-untouched', 'counter-extra', 'counter-extra-taken', 'settle-extra'); Sim = $false },
		@{ Name = 'schedule'; Glob = @('data/days/*', 'data/tales/*', 'data/story/*', 'data/day_schedule.tres'); Tests = @('difficulty_path_tests', 'story_words_tests'); Steps = @('storygold', 'storygold100'); Ui = @('counter-ch', 'closing-ch', 'title-ch', 'counter-story', 'closing-story', 'counter-tale', 'closing-tale', 'counter-week2'); Sim = $false },
		@{ Name = 'clients'; Glob = @('assets/art/clients/*'); Tests = @(); Steps = @(); Ui = @('counter-'); Sim = $false },
		@{ Name = 'stages'; Glob = @('data/stages/*', 'assets/art/stages/*'); Tests = @(); Steps = @('opponent'); Ui = @('duel-'); Sim = $false },
		@{ Name = 'hand-stage-motion'; Glob = @('data/stage_motion/*', 'assets/art/stages/air/*', 'assets/art/stages/props/*', 'assets/art/stages/*_base.png'); Tests = @('stage_motion_tests'); Steps = @('opponent'); Ui = @('duel-'); Sim = $false },
		@{ Name = 'golden-walk'; Glob = @('tests/golden/story_walk_*', 'tests/golden/tale_walk_*', 'tests/story_walk*.gd', 'tests/run_story_walk.ps1'); Tests = @('overlay_tests'); Steps = @('storygold', 'storygold100'); Ui = @(); Sim = $false },
		@{ Name = 'test-helpers'; Glob = @('tests/opponent_states.gd', 'tests/quiet_exit.gd'); Tests = @(); Steps = @('ui', 'opponent', 'pattern', 'counter', 'smoke'); Ui = @(); Sim = $false },
		@{ Name = 'run-ui'; Glob = @('tests/ui_shots.*', 'tests/run_ui_shots.ps1'); Tests = @(); Steps = @('ui'); Ui = @(); Sim = $false },
		@{ Name = 'run-opponent'; Glob = @('tests/opponent_shots.*', 'tests/run_opponent_shots.ps1'); Tests = @(); Steps = @('opponent'); Ui = @(); Sim = $false },
		@{ Name = 'run-pattern'; Glob = @('tests/pattern_shots.*', 'tests/run_pattern_shots.ps1'); Tests = @(); Steps = @('pattern'); Ui = @(); Sim = $false },
		@{ Name = 'run-counter'; Glob = @('tests/part_counter_shots.*', 'tests/run_part_counter_shots.ps1', 'tests/part_reach.gd', 'tests/run_part_reach.ps1'); Tests = @(); Steps = @('counter'); Ui = @(); Sim = $false },
		@{ Name = 'run-smoke'; Glob = @('tests/day_smoke.*', 'tests/run_smoke.ps1'); Tests = @(); Steps = @('smoke'); Ui = @(); Sim = $false },
		# hand: res:// paths the tests build with % or +  (check 6 forces a line for every file that builds one)
		@{ Name = 'hand-tail-days'; Glob = @('data/days/tail_*'); Tests = @('chain_tests', 'long_frame_tests', 'week2_frame_tests'); Steps = @(); Ui = @(); Sim = $false },
		@{ Name = 'hand-opponents'; Glob = @('data/opponents/opponent_*.tres'); Tests = @('chain_tests', 'habit_tests', 'difficulty_path_tests'); Steps = @(); Ui = @(); Sim = $false },
		@{ Name = 'hand-variants'; Glob = @('data/commissions/variants/*'); Tests = @('habit_tests', 'story_words_tests'); Steps = @(); Ui = @(); Sim = $false },
		@{ Name = 'hand-art-data'; Glob = @('data/opponents/*_art.tres'); Tests = @('ninth_opponent_tests', 'hit_art_tests', 'opponent_breath_tests'); Steps = @(); Ui = @(); Sim = $false },
		@{ Name = 'hand-screens'; Glob = @('scenes/screen_*.tscn'); Tests = @('painted_ui_tests'); Steps = @(); Ui = @(); Sim = $false },
		@{ Name = 'hand-tales'; Glob = @('data/tales/*'); Tests = @('old14', 'difficulty_path_tests'); Steps = @(); Ui = @(); Sim = $false },
		@{ Name = 'hand-audio-files'; Glob = @('assets/audio/*', 'tools/sound/*'); Tests = @('audio_tests', 'murmur_tests', 'sound_file_tests'); Steps = @(); Ui = @(); Sim = $false },
		@{ Name = 'hand-character-notes'; Glob = @('data/commissions/*', 'data/days/*', 'data/tales/*', 'data/story/*', 'data/day_schedule.tres'); Tests = @('character_tests'); Steps = @(); Ui = @(); Sim = $false }
		# 103 (decision 2827): the *_s2_*.tres glob catches the end-split copy. 102 (decision 2816~2821): tail_c* days and the S2 / before copies feed T456 and the 500-day golden (days 99+); the 100-day goldens already follow the schedule rule. 113b (decision 2973): tail_d* (days 139+) feed the same tests and the 500-day golden.
		@{ Name = 'hand-act2-tails'; Glob = @('data/days/tail_c*', 'data/days/tail_d*', 'data/day_schedule.tres', 'data/commissions/variants/*_s2.tres', 'data/commissions/variants/*_s2_*.tres', 'data/commissions/variants/*_pre_act2.tres'); Tests = @('week2_frame_tests', 'long_frame_tests', 'chain_tests', 'character_tests', 'stage6_tests', 'story_words_tests', 'difficulty_path_tests'); Steps = @('storygold500'); Ui = @(); Sim = $false },
		# 106 (decisions 2861~2863): the 2nd-act link window (days 106~135) head-day files and the inn_* / letter_* link files feed T460 / T408 / T409 and the head-day checks up to HEAD_CHECK_END.
		@{ Name = 'hand-act2-link-window'; Glob = @('data/days/day_1*', 'data/days/day_88*', 'data/days/day_91*', 'data/days/day_93*', 'data/days/day_95*', 'data/days/day_96*', 'data/days/day_98*', 'data/tales/inn_*', 'data/tales/letter_*', 'data/commissions/chains/inn_*', 'data/commissions/chains/letter_*', 'data/tales/leaflet_*', 'data/tales/marketday_*', 'data/commissions/chains/leaflet_*', 'data/commissions/chains/marketday_*', 'data/days/day_152*', 'data/days/day_155*', 'data/days/day_157*', 'data/days/day_162*', 'data/days/day_175*', 'data/days/day_177*', 'data/days/day_183*', 'data/days/day_187*', 'data/tales/vineyard_*', 'data/tales/ferry_*', 'data/commissions/chains/vineyard_*', 'data/commissions/chains/ferry_*', 'data/days/day_2*', 'data/tales/lastsheath_*', 'data/tales/widow_*', 'data/commissions/chains/lastsheath_*', 'data/commissions/chains/widow_*', 'data/tales/concetta_stall*', 'data/tales/adele_record*', 'data/tales/tomaso_yardgate*', 'data/commissions/variants/concetta_stall*', 'data/commissions/variants/adele_record*', 'data/commissions/variants/tomaso_yardgate*', 'data/tales/adele_agostino*', 'data/tales/nella_dyke*', 'data/tales/silvio_weights*', 'data/tales/benedetto_yard*', 'data/tales/debt_*', 'data/tales/fair_*', 'data/commissions/variants/adele_agostino*', 'data/commissions/variants/nella_dyke*', 'data/commissions/variants/silvio_weights*', 'data/commissions/variants/benedetto_yard*', 'data/commissions/chains/debt_*', 'data/commissions/chains/fair_*'); Tests = @('week2_frame_tests', 'long_frame_tests', 'chain_tests'); Steps = @(); Ui = @(); Sim = $false }
		@{ Name = 'hand-upgrades'; Glob = @('data/upgrades/*'); Tests = @('shop_tests'); Steps = @(); Ui = @(); Sim = $false }
		@{ Name = 'hand-apprentice'; Glob = @('data/days/*', 'data/upgrades/*'); Tests = @('apprentice_tests'); Steps = @(); Ui = @(); Sim = $false }
	)

	# Tests that run for every opponent but build the path themselves (the index cannot see it).
	OpponentShared = @('chain_tests', 'habit_tests', 'ninth_opponent_tests')

	# Art = the stem of data/opponents/<Art>_art.tres and assets/art/opponents/<Art>/ (two opponents may share one later). Ui = the practice-screen shot of that opponent (01~09 have no own shot).
	Opponents = @{
		opponent_01 = @{ Art = 'bartolo'; Ui = @() }
		opponent_02 = @{ Art = 'bruno'; Ui = @() }
		opponent_03 = @{ Art = 'lorenzo'; Ui = @() }
		opponent_04 = @{ Art = 'serafina'; Ui = @() }
		opponent_05 = @{ Art = 'agostino'; Ui = @() }
		opponent_06 = @{ Art = 'beatrice'; Ui = @() }
		opponent_07 = @{ Art = 'guglielmo'; Ui = @() }
		opponent_08 = @{ Art = 'cornelia'; Ui = @() }
		opponent_09 = @{ Art = 'boar'; Ui = @() }
		opponent_10 = @{ Art = 'bastiano'; Ui = @('select-bastiano') }
		opponent_11 = @{ Art = 'rosanna'; Ui = @('select-rosanna') }
		opponent_12 = @{ Art = 'ferruccio'; Ui = @('select-ferruccio') }
		opponent_13 = @{ Art = 'marzia'; Ui = @('select-marzia') }
		opponent_14 = @{ Art = 'ugo'; Ui = @('select-ugo') }
		opponent_15 = @{ Art = 'zanobi'; Ui = @('select-zanobi') }
		opponent_16 = @{ Art = 'diamante'; Ui = @('select-diamante') }
		opponent_17 = @{ Art = 'lamberto'; Ui = @('select-lamberto') }
		opponent_18 = @{ Art = 'vincenza'; Ui = @('select-vincenza') }
		opponent_19 = @{ Art = 'serafina'; Ui = @('select-gemma') }
	}

	# The four test shards, re-balanced by Q02g work 0 (q02g-times.csv per-file sums, biggest first onto the lightest shard, ~114 s each by test time; the first full run measured A 132 s, C 63-84 s, D 138 s (per-file load time is not in the csv), so five files moved from A and D to C). A new test file goes to the lightest shard.
	TestChunks = @{
		A = @('ambient_motion_tests', 'hit_art_tests', 'scene_tests', 'part_tests', 'save_tests', 'safety_tests', 'pattern_cell_tests', 'opening_chance_tests', 'style_tests', 'fourth_opponent_tests', 'withdraw_tests', 'meet_tests', 'ninth_opponent_tests', 'tale_tests', 'measure_bot_tests', 'disarm_tests', 'story_tests', 'twelfth_opponent_tests', 'chain_tests', 'character_tests', 'score_script_tests', 'audio_tests', 'shop_tests', 'story_words_tests', 'difficulty_path_tests')
		B = @('opponent_breath_tests', 'stage_motion_tests', 'core_tests', 'flow_tests', 'bind_tests', 'lunge_tests', 'haggle_tests', 'tidy_tests', 'stage_tests', 'third_opponent_tests', 'settings_tests', 'display_tests', 'part_effect_tests', 'feint_tests', 'seventh_opponent_tests', 'pair_tests', 'stage6_tests', 'contact_tests', 'sequel_tests', 'swing_motion_tests', 'week2_frame_tests', 'chapter_tests', 'modifier_tests', 'sequence_tests', 'extra_order_tests', 'input_buffer_tests')
		C = @('reputation_tests', 'client_line_tests', 'manuscript_tests', 'second_opponent_tests', 'pattern_tests', 'painted_ui_tests', 'pause_tests', 'counter_pages_tests', 'mark_shape_tests', 'spar_tests', 'sixth_opponent_tests', 'court_noble_tests', 'hold_tests', 'week_tests', 'cover_tests', 'eighth_opponent_tests', 'sequel2_tests', 'injury_tests', 'ward_tests', 'habit_tests', 'story_screen_tests', 'eleventh_opponent_tests', 'long_frame_tests', 'text_reveal_tests', 'sound_file_tests', 'provoke_tests', 'close_avoid_tests', 'swap_tests', 'swap_mod_tests', 'pool_mod_tests', 'swap_main_tests', 'flourish_tests', 'meter_mod_tests', 'fifteenth_opponent_tests', 'sixteenth_opponent_tests', 'seventeenth_opponent_tests', 'eighteenth_opponent_tests', 'nineteenth_opponent_tests')
		D = @('project_tests', 'commission_tests', 'day_tests', 'opponent_art_tests', 'curve_check_tests', 'hand_tests', 'counter_art_tests', 'controls_tests', 'practice_screen_tests', 'state_hint_tests', 'fifth_opponent_tests', 'thirteenth_opponent_tests', 'fourteenth_opponent_tests', 'hit_feel_tests', 'boar_drive_tests', 'closing_tests', 'tenth_opponent_tests', 'murmur_tests', 'timed_tests', 'overlay_tests', 'apprentice_tests')
	}

	# Files that hold the nine stats-layer tests (STATS_IDS in tests/run_tests.gd).
	StatsFiles = @('core_tests', 'commission_tests', 'part_tests', 'bind_tests', 'lunge_tests', 'part_effect_tests')

	# Stats split in two by file (biggest id T205 = 29% < 75%, Q02g work 0): S1 ~61 s (T205, T20, T90, T13, T48), S2 ~60 s (T50, T226, T43, T46). Union = StatsFiles, no overlap (check.ps1 table check).
	StatsChunks = @{
		S1 = @('part_effect_tests', 'commission_tests', 'core_tests', 'bind_tests')
		S2 = @('lunge_tests', 'part_tests')
	}
}
