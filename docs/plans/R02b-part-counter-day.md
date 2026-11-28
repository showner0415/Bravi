# 계획 R02b: 부위별 반격을 하루에 — 미리보기를 걷고, 번쩍임을 고치고, 모든 상대에 켠다

- 버전: v3.2 (테스트 다시 — 3절 "실행 차례 (v3.2)"). 그 전: v3.1 (2026-11-28 실행 메모. **재검토 없음** — 검토 상한 2회를 v3까지 썼다. 플레이 규칙 · 범위 · 완료 기준은 v3 그대로이고, 바뀐 것은 번호 · 줄 번호 · 지금의 사실 · 실행 차례(가/나) · D5의 줄 둘 · 위험 · 물을 것이다. 끝의 "변경 기록 (v3 → v3.1)". v3은 1회차 검토 반영본으로 디자인 APPROVE · 기술 APPROVE)
- 개발 단계: CLAUDE.md 9장의 단계 밖 갈래(규칙 갈래 R). 6단계는 완료됐고(2026-11-28 사용자 판정, 계획 039~051) 2주차 콘텐츠 묶음(052~)이 다른 세션에서 돈다. 이 계획은 단계를 넘지 않는다. R01(`docs/plans/R01-rules-audit.md` v3)은 이 계획 뒤다(범위 밖).
- 작업 폴더: `C:\godot\bravi-r02b`, 가지 `r02b-part-counter`, 시작 커밋 `7d9827b`. 경로 · 줄 번호는 모두 이 폴더의 파일 기준이다(2026-11-28에 다시 읽음). 다른 폴더(`C:\godot\bravi`, `C:\godot\bravi-h01`)의 파일은 고치지 않는다.
- 근거:
  - R02 판 P의 사용자 답(2026-11-27): P-1 다) 뺀다 · P-2 가) 이대로 · P-3 가) 이대로 · P-4 가) 이대로 · P-5 나) 줄이거나 테두리로 · P-6 가) R02b로 옮긴다.
  - R02 보고서 2번의 잰 값(바르톨로 왼쪽 베기, 교전, 새 규칙): 막은 뒤 가장 늦은 누름 몸통 찌르기 0.34초 · 팔 0.19초 · 다리 찌르기 하단 0.24초 · 다리 베기 하단 0.09초. 빨간 번쩍임 0.1초가 그 앞을 덮는다.
  - CLAUDE.md 2장 원칙 3·4(반응 싸움이 되면 실패)·5(데이터 주도), 3장(머리 지키기, 공격 패턴, 헛손질, 치고 빠지기, 대련, 검술의 단), 4장(받아 주기 HOLD), 11장(확인은 싼 길부터).
  - BACKLOG의 R02 몫 둘: "팔 둔함"의 점이 빈 고리(○)로 찍힘(178행), 효과 글과 귀띔의 가로 겹침(041b-2, 211행). 그리고 "R02b와 함께" 넷(결정 823): 046-2(250행 — `court`~`noblewrong`), 047-4(253행 — `pairhat`~`afterhand`), 048-4(259행 — `hold`~`dunhead`), 049-2(266행 — `ledger` 넷 · 받아 주기 셋). 047-5(254행): `afterhand`가 띠의 가장자리.
  - 사용자 지시(2026-11-28): 테스트 · 확인 실행을 미룬다(다른 세션 둘이 같은 컴퓨터에서 돌아 메모리가 모자란다). 지금은 코드와 테스트 코드만 쓰고 Godot는 돌리지 않는다. 확인은 사용자가 "R02b 확인 돌려"라고 할 때 한꺼번에 한다(3절의 (나)).
- 번호: **결정 900~908, 테스트 T200~T206.** (v3의 720~728 · T150~T156에서 옮겼다 — H01이 721 근처를, 052 · 053이 813~845와 T162~T165를 쓴다.)
- 시작 조건: v3의 "044b 커밋 · 045와 겹치지 않음"은 채워졌다(044b~051이 `7d9827b` 아래에 있다). 이 계획은 상대 수 · 의뢰 수를 박지 않는다("`data/opponents/opponent_*.tres` 전부", "`data/commissions/` 아래 전부", "골든의 줄 전부").

## 목표와 범위

R02에서 연습에만 켜 볼 수 있던 부위별 반격(팔 둔함, 다리 덤, 머리는 큰 공격 뒤 0.9초)이 **가게 영업과 연습의 모든 상대에게 같은 규칙으로 켜진다.** 사용자가 판 P에서 고른 대로 조준 미리보기는 사라지고, 타격 순간의 빨간 번쩍임이 파란색을 덮지 않는다(또는 덜 덮는다).

**확인할 결과**

1. 어느 판에서도 조준 미리보기 셋(조준 칸의 테두리, 부위 곁의 꼬리표와 여유 막대, 조준 글의 덧말)이 뜨지 않는다. 판정은 `DuelCore._verdict` 한 곳에 그대로 남는다. 작업 1~3 뒤 지킴의 골든(T134)이 한 줄도 바뀌지 않는다.
2. 타격 순간에 상대의 칠은 곧바로 다음 상태의 색이 되고 0.1초 동안 테두리만 빨갛다(사용자 답 A 나). 막은 뒤 빈틈의 파란색이 타격 프레임부터 보인다(2절 D2의 표).
2-1. 아고스티노만 패리 뒤에도 머리가 열린다(사용자 답 B 나): 엇박 마지막 박의 패리는 1.40초와 머리 그대로다.
3. `data/opponents/`의 모든 상대가 부위별 반격을 싣는다: 아고스티노만 `data/opponents/agostino_part_effects.tres`(패리 뒤에도 머리가 열린다), 나머지는 `data/part_effects.tres`. 값은 R02 그대로다. 단(`at_tier`) · 빈틈의 날(`with_opening`) · 의뢰(`fit_opponent` · `with_posture`)의 사본도 그 값을 잃지 않는다.
4. 효과를 벗기면 지금과 같다: 벗긴 셈의 골든이 옛 골든과 줄마다 같고, `verify.ps1 -Stats`의 `partstats` · `reach` 줄이 작업 0과 글자까지 같다.
5. 모든 의뢰의 채점이 효과의 칸에 흔들리지 않는다(대련 포함).
6. 헛손질 · 뛰어드는 찌르기 · 단 · 대련 · 밀착과 만날 때의 규칙이 2절 D5의 표대로다. (v3.1: D5에 치고 빠지기 · 받아 주기의 줄을 더했다 — 지금 코드가 도는 길을 적은 것이고 새 규칙이 아니다.)
7. 하루의 결투 화면에서 효과 글이 의뢰 게이지 · 귀띔 · 판과 겹치지 않고, 점 글자가 찍히며, 머리에 관한 글이 지금 규칙과 맞다.
8. 하루의 상대들로 효과를 끈 판과 켠 판의 판 길이 · 점수 표가 나오고, 5절의 멈춤 조건에 걸리지 않거나 걸린 줄이 사용자에게 간다.

**범위 밖**

- 효과의 값(`data/part_effects.tres`)은 고치지 않는다(P-2 · P-3 · P-4가 "이대로"). 값 고침은 판 P2의 답으로 따로 한다.
- 상대의 스침 칸 수 · 회수 시간 · 무기 데이터, 의뢰의 조건 코드(`scripts/commission/`의 조건들)는 고치지 않는다.
- R01, R03~R07, 052~060의 일(코르넬리아 · 송곳 가림은 053).
- 확인 도구 `scripts/duel/curve_check.gd`(닫힌 도구, 결정 481)는 고치지 않는다. BACKLOG의 그 줄은 그대로 둔다.
- 골든의 상대 목록(`tests/event_digest.gd` 11~18행, 01~06)은 늘리지 않는다(굴리엘모를 넣는 것은 052 결정 819 ㉠의 053 몫 — 6절 C).

## 1. 지금의 사실 (코드, `7d9827b`)

| # | 사실 | 자리 |
|---|---|---|
| F1 | 미리보기를 그리는 곳은 셋이다: 조준 칸의 테두리(`duel_scene.gd` 412~413행과 `_draw_forecast_frame` 441~464행), 꼬리표와 여유 막대(`opponent_view.gd`의 변수 `_forecast_tag` · `_forecast_bar` · `_forecast_fill` 163~165행, 상수 `FORECAST_FULL_MARGIN` · `FORECAST_BAR_SIZE` · `FORECAST_TAG_Y_RANGE` · `FORECAST_COLORS` 80~86행, `_build_forecast_tag` 466~485행과 그 부름 184행, `_update_forecast_tag` 488~517행과 그 부름 384행), 조준 글의 덧말(`duel_hud.gd`의 `FORECAST_WORD` · `FORECAST_NOTE` 22~31행, `refresh`의 덧말 579~588행, `forecast_on` 653~656행, `lunge_aim_note`의 `verdict` 인자 659~676행). 셋 다 `core.attack_forecast()`만 읽는다 | 왼쪽 |
| F2 | `attack_forecast`(217행) → `_foresee`(228행) → `_verdict`(269행). **`_verdict`는 `_judge_attack`(625행, 부름 634행)도 부르는 판정의 한 곳이다.** `_foresee`만 내는 값은 `UNSURE` · `LATE` · `BIND_CUT`이고(`duel_types.gd` 33~34행), `_verdict`는 `NO_OPENING` · `REACH` · `OUT_OF_RANGE` · `HEAD_GUARDED`만 낸다. 미리보기 밖에서 `attack_forecast`를 부르는 곳은 테스트 `part_effect_tests.gd`(T105 403행 · T106 558행의 `ForecastTag`), 찍기 `part_counter_shots.gd`(123 · 184~192행), **그리고 `withdraw_tests.gd` 459~461행(T140 (파) — 045가 더했다, v3에 없던 사실)**이다 | `duel_core.gd` |
| F3 | 빨간 번쩍임: `STRIKE` 이벤트마다 `_flash_until = _clock + FLASH_TIME`(0.1초, 32 · 249행). 그동안 상태 색을 `COLOR_STRIKE`로 덮고 머리의 "닫힘"도 지운다(370~372행). 칠은 셰이더의 `tint_color` · `tint_amount`이고, 같은 셰이더에 테두리 칸 `outline_on` · `outline_color`가 있다(`scenes/duel/opponent_part.gdshader` 9~14행). 테두리는 지금 조준한 부위 하나에만 노랗게 쓴다(`_refresh_target` 233~243행. 칼 든 손은 `_outlines`의 `Line2D` 윤곽선). 팔 둔함의 칠(`COLOR_ARM_SLOW`, `_apply_colors` 612~614행)이 칠 차례에서 상태 색보다 앞이다 | `opponent_view.gd` |
| F4 | 연습 화면의 "반격 실험" 토글(`commission_select.gd` 상수 `EFFECTS_PATH` 15행, static `_part_effects` 56~57행, 부름 113행, `_trial_copy` 799~807행, `_add_part_toggle` 819~829행 — 풍선말이 `DuelHud.HELP_PART`를 쓴다)이 버튼의 상대에 `with_part_effects`를 싣는다. 이 static을 테스트 넷이 되돌린다(`practice_screen_tests.gd` 4(주석) · 145, `fourth_opponent_tests.gd` 751, `ui_shots.gd` 314, `part_effect_tests.gd` 1237 · 1318행). "베기만"은 바르톨로에만 있다(538~541행) | 왼쪽 |
| F5 | 도구의 "옛"은 지금 "상대 데이터 그대로"다: `duel_stats.gd` 181행(기본 `off` 63행, 파일 145행), `part_reach.gd` 80행. `run_duel_stats.ps1`의 기본 `-Effects 'off'`는 38행(설명 16행). 받아치기의 `match`는 231~240행(`same` · `arm` · `low` · `thrust`, 그 밖은 `mid`)이고 `head` 받아치기는 없다(마무리 `--finisher=head`는 048이 더했다 — 무너진 상대에게만 쓴다). 옛 규칙 사본 `tests/plain_opponent.gd`는 패턴 · 높이 · 확률만 끈다 | 왼쪽 |
| F6 | 머리 글이 새 규칙과 어긋난다: 도움말 셋째 줄 "머리는 패리했거나 큰 공격 뒤에만 닿는다"(`duel_hud.gd` 172행), 피했을 때 "머리를 피했다 — 패리했거나 큰 공격 뒤에만 닿는다"(740행). 회수의 상태 글자는 이미 갈린다("머리가 열렸다!" / "크게 열림!", `opponent_view.gd` 346행 — `part_effects`가 있는지로). `HELP_PART`(47~48행)는 "반격 실험:"으로 시작하고 `part_effects`가 있으면 결투 도움말(158~159행)과 처음 화면 도움말(`scripts/title.gd` 132~136행 — 기본 상대 바르톨로)에 붙는다 | 왼쪽 |
| F7 | 뇌의 효과(`opponent_brain.gd`): 팔 둔함은 `start_tell`에서 1회를 쓰고(113~116행) 뒤따르는 걸음 · **헛손질의 걸음**(`pass_feint` 135행, 141행)과 고리의 시각(`pattern_strike_times` 266~275행)이 같은 `_step_tell`(235~236행)을 쓴다. 다리 덤은 `_opens_with_legs`(217~231행)에서만 쓰이는데, **속은 패턴은 그 앞(181~183행)에서 빈틈이 0이 되어 덤을 쓰지 않는다.** 헛친 뛰어들기는 `PARRIED`가 아니라 덤을 쓰지 않는다. 난수는 어느 효과도 부르지 않는다 | 왼쪽 |
| F8 | 지킴의 골든(`tests/event_digest.gd`, `tests/golden/event_digest.txt`): 상대는 **고정 목록 여섯(01~06, 11~18행)**이고 단 둘 × 봇 둘 = 24줄이다 — **굴리엘모(07)는 골든에 없다**(045가 더하지 않았다. v3의 "045 뒤 상대 일곱"은 틀렸다). 줄마다 상대 `.tres` · 규칙 · 칼의 SHA-256(`data_sha`, 109~113행)과 이벤트 줄의 해시를 적는다. 데이터가 바뀐 줄은 `INFO`로 건너뛰고, **모두 건너뛰면 실패**다(96~97행). `part_effects.tres`는 `data_sha`에 들어 있지 않다. T134(`feint_tests.gd` 29~)가 같은 `digest_row(path, tier, bot)`를 부른다. `run_event_digest.ps1`의 통과 줄 정규식은 43행(`OK \d+ skipped \d+|WRITTEN \d+`) | 왼쪽 |
| F9 | 하루의 의뢰와 상대: 의뢰는 `data/commissions/` 넷 + `variants/` 열넷 = 18개, `day_01`~`day_07`에 서는 상대는 **일곱 모두**다(v3의 "넷"은 낡았다). 조건별: 첫 피 셋(바르톨로 · 바르톨로 · 로렌초), 깃털(바르톨로), 티 안 나게 지기 셋(바르톨로 둘 · 베아트리체), 지정 부위 일곱(다리만 브루노 — 스침도 본다, 법정 몸통 세라피나 — 스침도 본다, 칼 든 손 로렌초, 칼 든 팔 베아트리체, 머리 `dun_master` 아고스티노, 다리 `noble_baker` 굴리엘모, 모자 `pair_hatter` 굴리엘모), 대련 둘(`spar` 아고스티노 3 · 3, `pair_baker` 베아트리체 3 · 1 — 일정에는 없고 다른 길로 온다), 받아 주기 둘(`close_baker` 브루노, `washer_ledger` 로렌초). 아고스티노의 엇박은 큰 공격이 아니고, 지금 "마지막 박을 패리하면 1.40초와 머리"다(CLAUDE.md 3장, `fifth_opponent_tests.gd` 401~406행이 머리 열림을 본다). `CommissionLibrary.load_all`은 하위 폴더를 읽지 않는다 — 모든 의뢰는 `load_tree`로 읽는다 | `data/commissions/`, `data/days/` |
| F10 | 효과 글(`EffectLabel`, `duel_hud.gd` 452행)은 오른쪽 맞춤 18, 오른쪽 끝 1260, 위 끝 68이다(`state_hint_tests.gd` 15~16행). 귀띔과의 가로 겹침은 T124 ⑤가 `INFO`로만 센다(147~149행. 로렌초 뛰어들기에서 최대 114px) | 왼쪽 |
| F11 (새) | **치고 빠지기**(`AttackData.withdraw`, 굴리엘모 `opponent_07.tres`): 길의 마지막 판정 뒤(사슬이 끝났고 유효타가 아니고 내가 걷는 중이 아니고 멀리가 아니면) 상대가 한 칸 물러난다(`duel_core.gd` 462 · 528~531행, 빈틈이 열렸든 아니든). 회수 시간은 뇌가 보통대로 정한다(다리 덤의 +0.30초도 그 안에 든다). 굴리엘모의 치고 빠지기 길은 모두 `is_big = false`다 — 지금(효과 없음)은 패리하면 `wide_open`이라 머리가 열린다. 빠진 빈틈의 런지(결정 701)는 `weapon.lunge_windup`을 쓴다(317~319행) — 부위의 예비 덤이 붙지 않는다(R02 그대로). 그의 도움말에 `HELP_WITHDRAW`(`duel_hud.gd` 44 · 156~157행)가 붙는다 | 왼쪽 |
| F12 (새) | **받아 주기 HOLD**(`hold_condition.gd`): 점수는 `STRIKE`의 막힘 · 패리 수(`counted_blocks` 58~63행)와 그 앞의 `ATTACK` 스침 수(`early_touches` 67~76행), 유효타가 있었는지(`_won` 90~94행)만 읽는다. 효과의 칸(`effect` · `slow_left` · `leg_bonus` · `leg_time` · `slowed`)은 읽지 않는다. `scripts/commission/` 어디에도 그 칸을 읽는 줄이 없다(Grep) | 왼쪽 |
| F13 (새) | `verify.ps1 -Stats`의 단계는 27개다(46행): stats · reach · partstats · tierwrong · tierclean · spar · sparwrong · sparparry · court · courtwrong · courtnaive · noble · noblewrong · pairhat · pairhatwrong · pairspar · pairsparclean · afterhand · hold · holdwrong · holdrash · ledger · ledgerwrong · ledgerrash · ledgerdodge · sleeve · dunhead. 띠(통과 범위)는 계획 046~049에 있고 `verify.ps1`은 띠를 판정하지 않는다(줄만 낸다). 아고스티노가 서는 단계: spar · sparwrong · sparparry · dunhead | `tests/verify.ps1` |
| F14 (새) | 다른 가지가 같은 곳을 고친다: **053**(코르넬리아, `C:\godot\bravi`, 결정 816 · 819 · 825~845)은 `_verdict` · `_foresee` · `attack_forecast` · `_judge_attack`에 판정 방향 인자를, `Forecast`의 끝에 `SPIKE_COVERED`를, `FORECAST_WORD` · `FORECAST_NOTE` · `_draw_forecast_frame` · `lunge_aim_note`에 송곳의 말을 더하고, 골든을 07 · 08까지 넓혀 다시 쓴다. 052 · 053은 "R02 테스트(`part_effect_tests` · `part_tests` · `lunge_tests`) 무수정 통과"와 `part_effect_tests.gd` 174 · 1155~1156행을 지킴으로 삼는다(결정 819 ㉡). **H01**(`C:\godot\bravi-h01`)은 `opponent_view.gd`의 `on_event` · `duel_scene.gd` · `beeper.gd`를 고친다 | 053 계획 v2, 결정 819 |

## 2. 설계 결정

수치는 R02 그대로이고 전부 임시다. 되돌리기: 상대 `.tres`의 `part_effects` 줄을 지우면 그 상대는 옛 규칙이다.

`docs/DECISIONS.md`에 남길 줄(메인, (나)의 확인 커밋): 900 미리보기를 걷는다(D1, 사용자 P-1 다 2026-11-27) · 901 타격 순간은 테두리(D2, 사용자 A 나 2026-11-27) · 902 모든 상대의 규칙(D3) · 903 아고스티노만 패리 뒤 머리(D6, 사용자 B 나 2026-11-27) · 904 연습의 "반격 실험"을 뺀다(D4) · 905 다른 규칙과 만날 때(D5, T113 초과 허용 · 치고 빠지기 · 받아 주기 포함) · 906 글(D7) · 907 옛 규칙 사본은 효과를 벗긴다(D8) · 908 골든의 차례(D9).

**D1. 미리보기를 걷는다(P-1 다).** F1의 셋을 지우고 조준 글은 R02 이전의 길(멀리면 "(멀리: 닿지 않음)", 런지면 `lunge_aim_note(core)`의 옛 갈래)로 돌아간다. `attack_forecast` · `_foresee`와 그것만 내는 값 `UNSURE` · `LATE` · `BIND_CUT`, `PartEffectData.show_forecast`를 지운다(게임이 부르지 않는 코드를 테스트를 위해 남기지 않는다). **`_verdict`는 남고 `_judge_attack` 하나가 부른다.** 열거형의 이름 `Forecast`는 그대로 둔다(바꾸면 고칠 줄만 는다. 임시, 되돌리기 쉽다). `head_open_at` · `attack_windup` · `lunge_head_dodged_now`는 판정과 글이 쓰므로 남는다(주석의 "미리보기"는 고친다 — 180 · 205행).

**D2. 타격 순간의 표시 — 테두리로(P-5 나, 6절 A의 사용자 답 "나) 테두리로" 2026-11-27).** 막은 뒤 파란색을 보고 누를 수 있는 시간(R02의 잰 값에서 덮는 시간을 뺀 것, 초. 가)는 판 P2-1에서 물러설 자리라 남겨 둔다):

| 조준 (새 규칙) | 가장 늦은 누름 | 지금 (0.1초 칠) | 가) 0.05초 칠 | 나) 테두리 |
|---|---|---|---|---|
| 몸통 · 찌르기 중단 | 0.34 | 0.24 | 0.29 | 0.34 |
| 칼 든 팔 · 칼 쪽 베기 중단 | 0.19 | 0.09 | 0.14 | 0.19 |
| 다리 · 찌르기 하단 | 0.24 | 0.14 | 0.19 | 0.24 |
| 다리 · 베기 하단 | 0.09 | 0 | 0.04 | 0.09 |

- **가) 줄인다(물러설 자리)**: `FLASH_TIME` 0.1 → 0.05. 상수 하나. 덮는 것은 남는다(세 프레임). 판 P2-1에서 테두리의 이음매가 어색하다고 하면 이리로 간다.
- **나) 테두리로 바꾼다(고름)**: 타격 순간에 칠은 곧바로 다음 상태의 색(열렸으면 파랑, 사슬이면 다음 예비 동작의 색, 아니면 없음)이 되고, 0.1초 동안 상태 색을 입는 파츠(`TINTED`)의 테두리가 빨갛게 선다(같은 셰이더의 `outline_on` · `outline_color`, 칼 든 손은 `Line2D`의 색). 0.1초가 지나면 조준 테두리(노랑, 조준한 부위 하나)로 그대로 돌아간다. 그동안 조준 테두리는 잠깐 빨강에 묻힌다. 빨강은 여전히 "타격"의 색이다(T114의 색 목록은 그대로).
- 까닭: 사용자가 짚은 것은 "빨강이 파란색을 덮는다"이고, 나)만 그것을 없앤다. 막은 순간 열렸는지(036c: 파랑 / 낮은 소리)가 첫 프레임에 보이고, 사슬의 다음 예비 동작 색도 곧바로 보인다(원칙 4). 품은 `opponent_view.gd` 한 파일과 테스트 하나다. 위험은 파츠마다 테두리가 서서 몸 안쪽의 이음매에도 빨간 선이 보일 수 있다는 것 — 판 P2-1의 장으로 보고, 어색하면 가)로 물러선다(상수 하나. 사용자의 답에 붙은 조건이다).
- 어느 안이든 소리 · 내 칼의 번쩍임(`player_sword_view.gd`)은 그대로다. 봇은 화면을 보지 않으므로 통계의 수는 이 결정에 흔들리지 않는다.

**D3. 모든 상대의 규칙이다.** `data/opponents/opponent_*.tres` 전부(지금 01~07, 굴리엘모 포함)가 `part_effects`를 건다(하루에 서는 상대만이 아니라 연습에만 서는 상대도. 헛손질처럼 "모든 상대에게 같은 규칙"이다). 거는 파일은 `res://data/part_effects.tres`이고, 아고스티노(`opponent_05.tres`)만 D6의 사본을 건다. 값은 이 두 파일에서 바뀐다.

**D4. 연습 화면의 "반격 실험"을 뺀다.** 데이터가 규칙을 싣게 되어 토글은 "효과를 벗긴다"는 뜻밖에 남지 않는다. 옛 규칙과 견줄 자리는 연습에 두지 않는다(견주는 것은 통계 도구의 `-Effects off,on`이 한다). "베기만"(바르톨로)은 막은 뒤의 반격을 익히는 칸으로 남긴다. 임시, 되돌리기 쉽다(R02의 코드가 git에 있다).

**D5. 다른 규칙과 만날 때(코드는 이미 이렇게 돈다. 작업 4가 테스트로 굳힌다).**

| 만나는 것 | 규칙 | 까닭 |
|---|---|---|
| 헛손질(`AttackData.feint`) | 팔 둔함은 헛손질의 걸음 간격과 그 고리의 시각에도 같은 배율이 걸린다. 속은 패턴은 빈틈이 0이라 **다리 덤을 쓰지 않고 남긴다** | F7. 고리와 타격이 어긋나면 반응 싸움이다. 덤은 "패리 뒤에 열린 빈틈"에만 쓰인다는 R02 D5의 뜻 그대로 |
| 뛰어드는 찌르기(`dive`) | 팔 둔함은 뛰어들기의 예비 동작(물러서는 몸짓 포함, `tell_duration`을 읽는다)을 같이 늘린다. 헛친 뛰어들기는 덤을 쓰지 않는다. 막거나 패리한 뛰어들기는 보통 공격과 같다 | F7 |
| **치고 빠지기(`withdraw`) — v3.1** | 팔 둔함은 그 길의 예비 동작 · 걸음 간격 · 고리(꺾쇠 포함)의 시각에 같은 배율이 걸린다. 물러나는 때는 "길의 마지막 판정 뒤" 그대로라 늦춰질 뿐 바뀌지 않는다. 마지막을 패리해 다리 덤이 붙으면 물러난 자리의 빈틈이 그만큼(+0.30초) 길다(따라붙을 시간이 는다). 다리를 노린 공격의 예비 +0.10초는 따라붙은 뒤의 공격에도 붙고, 빠진 빈틈의 런지(결정 701)에는 붙지 않는다(런지는 무기의 런지 예비다). 머리: 치고 빠지기는 큰 공격이 아니므로 그 빈틈에서 머리는 패리해도 닫혀 있다(지금은 패리하면 열린다 — D6의 일반 규칙이 굴리엘모에게도 걸린 결과이고 새 규칙이 아니다). 굴리엘모의 큰 베기 뒤 0.9초는 열린다 | F11. 빠지는 시각을 효과가 건드리지 않으니 꺾쇠를 보고 따라붙는 읽기가 그대로다 |
| 검술의 단(`at_tier`) | 단의 사본도 같은 `part_effects`를 싣는다. 팔 둔함은 느리게만 하므로 "예비 동작은 단이 올라도 짧아지지 않는다"를 지킨다. **늘어난 패턴이 T113의 3.5초를 넘는 것은 허용한다**(T113은 데이터의 한계이고, 둔함은 타격 사이를 넓힐 뿐이다. 4타 3.5초 × 1.25 = 4.4초) | 한계의 뜻은 "읽을 수 없게 빠르거나 길지 않게"다 |
| 대련(`SPAR`) | 대련의 스침에도 효과가 붙는다. 채점은 무너뜨림 수와 무너진 상대를 친 것만 보므로 그대로다. `spar.tres`의 상대는 아고스티노라 머리(2칸)는 지금처럼 엇박 마지막 박의 패리 뒤에도 닿는다(D6 — 043이 잰 대련의 판과 같은 머리 규칙). `pair_baker.tres`(베아트리체, 3 · 1)는 원본 규칙이라 머리는 큰 공격 뒤 0.9초와 무너짐에만 닿는다 | 원칙 2: 효과는 의뢰를 정확히 하는 길을 넓힐 뿐 점수를 바꾸지 않는다 |
| **받아 주기(`HOLD`) — v3.1** | 채점은 막힘 · 패리 수, 그 앞의 스침 수, 유효타의 유무만 읽고 효과의 칸을 읽지 않는다(F12). 그래서 T205(모든 의뢰를 도는 채점 불변)가 `close_baker` · `washer_ledger`도 덮는다. 효과가 판의 흐름을 바꾸는 길(먼저 댄 칼이 팔을 스치면 다음 예비 셋이 길어져 받아냄이 늦어진다 — 그 칼은 이미 감점이다)은 점수 규칙이 아니라 판의 수이고 (나)의 `hold` · `ledger` 단계가 잰다 | 원칙 2 |
| 밀착 | 팔 둔함 ×1.25와 밀착 배율 ×0.8이 곱해진다(1.0). 밀착의 엉킴은 그대로다 | R02 그대로 |
| 빈틈의 확률 · 날 | 다리 덤은 R02 D5의 세 갈래 그대로(1일차는 늘 +0.3초, 3일차부터 열 번에 한 번쯤 "틈이 열렸다"). 난수 차례는 그대로다 | F7 |

**D6. 머리 — 큰 공격 뒤에만, 아고스티노는 예외(P-4 가, 6절 B의 사용자 답 "나) 아고스티노만 예외" 2026-11-27).** 아고스티노 밖의 모든 상대(굴리엘모 포함)에서 머리는 큰 공격 뒤 0.9초 안과 무너짐에만 닿는다. 아고스티노는 계획 042의 설계("마지막 박을 패리하면 1.40초와 머리")를 지킨다:

- 사본 파일 `data/opponents/agostino_part_effects.tres`(`PartEffectData`). 자리는 상대에 딸린 데이터를 두는 `data/opponents/`(그림 데이터 `agostino_art.tres`와 같은 꼴의 이름)다. 연습의 상대 목록은 `is OpponentData`로 거르므로(`commission_select.gd` 749행) 목록에 서지 않는다. 통계 도구(`duel_stats.gd` 139행) · `opponent_art_tests.gd` 386행 · `pattern_tests.gd` 406~408행도 `OpponentData`만 담는다. 골든의 고정 목록에도 걸리지 않는다.
- 값: `data/part_effects.tres`와 칸마다 같고 `head_big_only = false`만 다르다. 그래서 그의 머리는 지금 규칙 그대로다 — 패리했거나 큰 공격 뒤의 회수 내내, 그리고 무너짐(`head_open_at`이 `wide_open`을 돌려준다, `duel_core.gd` 193~194행). 쥐고만 막은 엇박(0.55초)의 머리는 닫혀 있다. `head_exposed_time`은 읽히지 않는다. `dun_master.tres`(머리 의뢰, 아고스티노)도 이 규칙으로 돈다.
- 두 파일이 엇갈리지 않게 T203이 "`head_big_only` 밖의 모든 칸이 같다"를 본다. 팔 · 다리의 값을 고칠 때는 두 파일을 함께 고친다(CLAUDE.md 3장에 적는다).
- 글은 따로 할 일이 없다: D7의 머리 글은 `head_big_only`로 갈리므로 아고스티노의 도움말 · 피함의 글은 지금 글("패리했거나 큰 공격 뒤에만") 그대로이고, 회수의 상태 글자는 패리 뒤에도 "머리가 열렸다!"다(`opponent_view.gd` 344~346행).

**D7. 글.** (가) `HELP_PART`를 " · 칼 든 팔을 스치면 다음 공격 셋이 느려진다 · 다리를 스치면 다음 패리 뒤 빈틈이 더 열린다(다리를 노리면 칼이 조금 늦다)"로 바꾼다("반격 실험:"을 뗀다. 처음 화면 도움말은 " · "로 항목을 나누므로 두 항목이 된다). (나) 머리의 두 글(F6)은 `head_big_only`가 참이면 "머리는 큰 공격 뒤 잠깐만 닿는다" / "머리를 피했다 — 큰 공격 뒤 잠깐만 닿는다", 아니면 지금 글. (다) 효과 글의 점(●, ◆)이 글꼴에 없으면 숫자로 쓴다("팔 둔함 ×3"). 있으면 그대로. (라) 효과 글은 귀띔 · 의뢰 게이지 · 판과 겹치지 않는 자리로 옮긴다(자리는 작업 3이 셈으로 정하고 (나)가 잰다. 오른쪽 위 판의 아래, 상태 글자 줄의 띠보다 아래가 첫 후보). 연습 화면의 "막는 법"에는 줄을 더하지 않는다(줄 수 한도 `HELP_LINES`. 결투 도움말과 처음 화면 도움말이 알린다).

**D8. 옛 규칙의 사본은 효과를 벗긴다. 재는 도구의 기본은 하루의 규칙이다.** `plain_opponent.of`, `duel_stats`의 `-Effects off`, `part_reach`의 `옛`, 골든의 `--strip-effects`는 모두 `with_part_effects(null)`이다. 그래서 기존 테스트 대부분(옛 규칙 사본으로 도는 것)은 고치지 않는다. 통계 도구의 `on`은 "데이터에 실린 값"(비었으면 `data/part_effects.tres`를 싣는다 — 아고스티노는 그의 사본 그대로)이고, **`-Effects`를 주지 않으면 `on`이다**(지금은 `off`. `tests/duel_stats.gd` 63행, `tests/run_duel_stats.ps1` 38행). 그래야 `verify.ps1 -Stats`의 날 단계(F13의 27개 가운데 `reach` · `partstats` 밖의 25개)가 하루에 실제로 도는 규칙을 잰다. `partstats` · `reach`는 `off,on`을 적어 주므로 지금과 같은 줄을 낸다.

**D9. 골든.** 작업 1~3(코드)은 이벤트를 바꾸지 않는다. 작업 4에서 데이터를 바꾼 뒤 (1) 효과를 벗긴 셈이 옛 골든의 해시 · 이벤트 수와 줄마다 같음을 보고, (2) `data_sha`에 그 상대가 거는 부위별 반격 파일(`base.part_effects.resource_path` — 아고스티노면 사본, 나머지는 `data/part_effects.tres`)을 넣은 뒤(값을 고치면 줄이 "바뀐 데이터"로 읽히게) (3) 골든을 다시 쓴다. v3.1: (2)의 코드는 (가)에서 쓰고, (1)과 (3)은 (나)에서 돈다(3절). 골든을 다시 쓴 파일은 (나)의 확인 커밋에 든다.

## 3. 작업 목록

### 실행 차례 (v3.2 — 아래 v3.1의 (가)/(나) 나눔을 갈음한다)

사용자 지시(2026-11-28): 이 세션도 테스트를 다시 돌린다. Godot 테스트 묶음은 공용 차례표 `C:\godot\bravi\tests\wait_turn.ps1`을 거친다(verifier 정의 0번 — 다른 세션이 테스트 중이면 기다리고, 먼저 온 쪽부터). 그래서 v3의 차례로 돌아간다: **작업 0 → 1 → 2 → 3 → 4(4a → 4b → 4c → 4d) → 5 → 6**, 작업마다 코드 뒤 곧바로 그 작업의 (가)와 (나)의 기준을 verifier로 보고 커밋한다(작업 3 뒤 한 커밋, 작업 4는 4a~4d 한 커밋 — v3 그대로). 바탕은 `r02b-part-counter`를 `stage6-content`의 `27b0c8e`(053 작업 1 — 골든 28줄 — 이 든) 위로 다시 얹은 것이다. 그러니 작업 0은 따로 worktree를 열지 않고 지금 폴더(`C:\godot\bravi-r02b`)에서 코드를 고치기 전에 잡고, 기준의 골든 수는 24가 아니라 그때 출력된 수(28)다. 4c의 차례는 v3 그대로(벗긴 셈 → `data_sha` → `-Write` → 다시 견줌, 한 커밋). 작업 2의 장 견줌은 작업 2 뒤 그 자리에서 한다(데이터가 아직 안 바뀌었다). 문서(DECISIONS · CLAUDE.md · BACKLOG · HANDOFF)는 작업 6에서 이 가지에 쓴다.

### 실행 차례 (v3.1 — 기록)

**(가) 지금 — 코드 · 테스트 코드 · 데이터 · 문서 초안. Godot를 돌리지 않는다.** 차례: 작업 1 → 2 → 3 → 4a → 4b → 4c(코드만) → 4d → 6(장 코드) → 문서 초안. 코드는 Sonnet 하위 에이전트에게 작업 하나씩 맡기고 메인은 diff를 본다. **작업마다 "확인 전" 커밋을 하나씩** 한다(커밋 글 머리 "R02b 작업 N (확인 전)"). 4b 뒤의 커밋들은 골든이 낡아 T134가 실패하는 상태다 — (나)의 확인 커밋 전에는 main에 합치지 않는다. 각 작업의 "받아들일 기준"에서 (가)가 볼 수 있는 것은 Grep · diff로 보는 줄뿐이고(작업마다 "(가)의 기준"), 나머지는 (나)에서 본다.

**(나) 확인 때 — 사용자가 "R02b 확인 돌려"라고 할 때 한꺼번에.** verifier가 명령마다 따로 돈다(이 컴퓨터는 3분 넘는 명령이 끊긴다 — 테스트는 `tests/run_tests.ps1 -SkipImport -Only <_tests로 끝나는 온 이름>`, 통계는 단계 · 상대마다 한 명령). 차례:

1. **작업 0** — 기준 수(`7d9827b`의 임시 worktree).
2. **테스트 묶음** — 작업 1~4 · 6의 테스트와 기존 테스트 전부, `smoke`, `ui`. 이때 **T134(`feint_tests`)는 실패하는 것이 맞다**(4b · 4c 코드로 모든 줄의 `data_sha`가 바뀌어 "모두 건너뜀") — 3번 뒤에 `feint_tests`만 다시 돈다. 깨진 기존 테스트는 4d의 "깨지는 기존 테스트의 규칙"대로 고치고 그 묶음만 다시 돈다(고친 줄은 확인 커밋에, 보고서에 한 줄씩).
3. **4c 골든** — (1) 벗긴 셈 `run_event_digest.ps1 -StripEffects` → `EVENT DIGEST STRIPPED OK <n>`(아니면 멈춘다 — 6절 "멈출 때"), (2) `-Write`, (3) `run_event_digest.ps1` → `OK <n> skipped 0`, 두 번 돌린 줄이 같다. 그다음 `feint_tests`.
4. **작업 2의 장** — 작업 2의 "확인 전" 커밋의 임시 worktree에서 `-Only opponent,pattern -Shots`를 찍어 작업 0의 장과 견준다(끝 상태에서는 데이터도 바뀌어 다른 장이 늘어나므로 이 견줌은 그 커밋에서만 뜻이 있다).
5. **작업 5** — 하루의 수와 멈춤 조건.
6. **작업 6의 장** — `-Only counter -Shots`, 메인이 장을 연다.
7. **확인 커밋** — 고친 테스트, 다시 쓴 골든, 공유 문서(DECISIONS · CLAUDE.md · BACKLOG · HANDOFF)에 초안을 옮긴 것, 보고서의 잰 수. 커밋 글 머리 "R02b 확인".

모든 작업의 공통 기준((나)에서): 그때까지의 테스트가 전부 통과한다.

### 작업 0 시작의 기준 수 (코드 0줄, (나)의 첫 일)

- `git worktree add --detach %TEMP%\bravi-R02b\wt-base 7d9827b`로 시작 커밋을 따로 연다(처음 가져오기 `--import`를 두 번 — `verify.ps1`이 한다). 끝나면 `git worktree remove`로 지운다.
- 기준을 `%TEMP%\bravi-R02b\base\`에 남긴다: (1) `tests/run_event_digest.ps1` → `EVENT DIGEST OK 24 skipped 0`(F8), (2) `verify.ps1 -Stats`의 날 단계 27개 전부(F13)의 `stat,` · `routes,` · `reach,` · `score,` · `parts,` · `hold,` 줄 — 단계마다 `-Only <단계> -Stats`로 따로, (3) `-Only opponent,ui,pattern,counter -Shots <base>`의 장 이름과 SHA-256 목록(`Get-FileHash`), 단계마다 따로.
- 받아들일 기준: 세 파일이 있고 (1)이 `skipped 0`이다. 아니면 멈춘다(`7d9827b`의 골든이 이미 낡았다는 뜻이라 D9의 견줌이 서지 않는다).

### 작업 1 미리보기를 걷는다 (D1)

- 고칠 파일: `scripts/duel/duel_scene.gd`(412~413행과 `_draw_forecast_frame` 441~464행), `scripts/duel/opponent_view.gd`(F1의 변수 163~165행 · 상수 80~86행 · `_build_forecast_tag` 466~485행과 그 부름 184행 · `_update_forecast_tag` 488~517행과 그 부름 384행), `scripts/duel/duel_hud.gd`(`FORECAST_WORD` · `FORECAST_NOTE` 22~31행, `refresh`의 덧말 579~588행을 옛 갈래로, `forecast_on` 653~656행, `lunge_aim_note`의 `verdict` 인자 659~671행), `scripts/duel/duel_core.gd`(`Fc` 24행은 남긴다 — `_verdict`가 쓴다, `attack_forecast` 215~222행, `_foresee` 225~263행, 주석 180 · 205 · 266~268행의 "미리보기" 말), `scripts/duel/duel_types.gd`(`Forecast`와 `FORECAST_NAMES`를 넷으로, 33~34행), `scripts/duel/part_effect_data.gd` 9~10행과 `data/part_effects.tres` 7행(`show_forecast`).
- 테스트: `tests/part_effect_tests.gd` — T105(196~519행) · T106(520~625행)과 `list`의 두 줄(43~44행), 머리 주석 4~5행을 지우고 `_zero_effects`의 `show_forecast` 줄(72행)을 뺀다. 새 **T200**(같은 파일): 효과를 실은 바르톨로와 벗긴 사본을 같은 씨앗 · 같은 입력으로 나란히 돌려 막은 뒤 +0.15초 · 멀리 · 런지(방심을 채운 판) · 밀착의 엉킴 0.9에서 (가) `OpponentView`에 `ForecastTag` 노드가 없고 (나) 조준 글(`DuelHud._aim_label`의 글)이 두 판에서 글자까지 같다. (다) `DuelCore`에 `attack_forecast`가 없다(`has_method`). `tests/part_counter_shots.gd` — 미리보기와 꼬리표의 칸을 빼고(184~192행) 줄을 `counter,<장면>,<누른 때>,<판정>`으로(판정의 기대는 지금 표 그대로, 머리 주석 4행도). **`_flicker()`(98~137행)와 그것을 부르는 `_ready`의 줄(55행), 그 함수가 내던 `counter,flicker,…` 줄, 머리 주석 5행을 지운다**(통째로 `attack_forecast`에 기대고, 미리보기가 없으니 잴 것이 없다). `_tag()`(250~251행)와 꼬리표 상자(280~286 · 294~299행)도 지운다. **`tests/withdraw_tests.gd` 459~461행**(T140 (파)의 미리보기 셋째 줄)을 지운다 — 런지가 닿는지는 470~472행이 실제 판정으로 이미 본다. `tests/verify.ps1`은 고치지 않는다(줄의 머리 `counter,` · `overlap,`이 같다).
- (가)의 기준: Grep `attack_forecast|_foresee|ForecastTag|FORECAST_WORD|FORECAST_NOTE|FORECAST_COLORS|FORECAST_BAR|FORECAST_TAG|FORECAST_FULL|forecast_on|show_forecast`가 `scripts/` · `data/` · `tests/`에서 0(`FORECAST_NAMES`는 남는다). Grep `_verdict\(`가 `duel_core.gd`의 두 줄(정의와 `_judge_attack`).
- (나)의 기준: T200 통과. 벗긴 셈의 골든이 옛 골든과 같다((나) 3번 (1) — 작업 1~3은 데이터를 안 바꾸므로 "작업 1~3 뒤 골든 그대로"와 같은 뜻이다. 다르면 원인을 가리려고 작업 3의 커밋 worktree에서 `run_event_digest.ps1`을 돈다). `verify.ps1 -Only counter`의 `counter,` 줄이 장면 다섯 줄뿐이고(flicker 줄 없음) 판정 기대와 같다.

### 작업 2 타격 순간의 표시 — 테두리 (D2 나)

- 고칠 파일: `scripts/duel/opponent_view.gd`. 370~372행의 덮기를 테두리로(`TINTED` 파츠의 재질과 `_part_extra`, 칼 든 손의 `_outlines` `Line2D`. 끝나면 `_refresh_target`(233~243행)의 조준 테두리로 되돌린다). `FLASH_TIME`(32행) 0.1은 그대로다. `on_event`의 `STRIKE` 갈래(249행)는 시각만 적는다(H01이 같은 함수를 고친다 — 6절 C).
- 테스트: `tests/opponent_art_tests.gd` 330~332행의 기대(몸통의 칠이 `COLOR_STRIKE`)를 테두리로 고친다. 새 **T201**(`tests/opponent_art_tests.gd`): 회수 상태에서 `STRIKE`를 받은 뒤
  1. +0.01초: 몸통의 칠이 `COLOR_RECOVERY`(양 0.8). **손 밖의 `TINTED` 넷**(다리 · 몸통 · 머리 · 칼 든 팔)과 그 `_part_extra` 재질은 `outline_on` 참 · `outline_color`가 `COLOR_STRIKE`. **칼 든 손은 `_outlines`의 `Line2D`가 보이고 빨갛고, 손 재질의 `outline_on`은 거짓**이다(결정 269 — 손에 테두리가 둘 서지 않는다).
  2. 번쩍임 중에 `set_target`이 다른 부위로 불려도(+0.03초에 다리 → 몸통) +0.05초에 위 1이 그대로다(빨강이 끊기지 않는다).
  3. +0.11초: 모든 재질과 손 `Line2D`의 색이 `OUTLINE_COLOR`(노랑)로 돌아오고(`_new_material` 703~707행이 노랑을 한 번만 넣고 `_hand_outline.default_color`도 651행에서 한 번만 넣으므로 되돌림이 직접 넣어야 한다), `outline_on`은 조준한 부위 하나뿐이라 `opponent_art_tests.gd` 312~323행의 셈("몸통 조준의 테두리: …" 등)이 맞는다. 조준이 칼 든 손이면 손 `Line2D`만 노랗게 보인다.
  4. 예비 동작 중 사슬의 `STRIKE` 뒤 +0.01초의 칠은 다음 걸음의 `pose_color`다.
- (가)의 기준: diff가 `opponent_view.gd`와 `opponent_art_tests.gd` 둘뿐이다.
- (나)의 기준: T201 · T114 통과. 작업 2의 커밋 worktree에서 찍은 상대 · 패턴의 장 가운데 작업 0과 SHA-256이 다른 장은 타격 순간이 찍힌 장뿐이다(다른 장이 있으면 멈추고 목록을 돌려준다). 메인이 다른 장 둘을 읽는다.

### 작업 3 화면의 글 (D7)

- 고칠 파일: `scripts/duel/duel_hud.gd`(`HELP_PART`와 그 주석 47~48행, 172 · 740행의 머리 글을 `head_big_only`로 가름, `effect_text`(637~644행)의 점 글자, 효과 글의 자리(`_effect_label`, 452행 곁)), 필요하면 HUD 씬.
- 테스트: `tests/state_hint_tests.gd` T124 ⑤(147~149행)를 `INFO`에서 통과 조건으로(효과 글 두 줄과 "(둔함)"이 붙은 상태 글자 · 귀띔이 세로로 겹치는 길에서 가로 겹침 0. 15~16행의 자리 상수도 새 자리로). 새 **T202**(`tests/part_effect_tests.gd`): (가) 효과를 실은 바르톨로의 `help_text`에 새 `HELP_PART`의 두 항목과 "머리는 큰 공격 뒤 잠깐만 닿는다"가 있고 "반격 실험"과 "패리했거나"가 없다. 벗긴 사본은 지금 글 그대로다. (나) 머리를 피한 `ATTACK`의 글이 같은 갈래를 따른다. (다) `EffectLabel`의 글꼴이 `effect_text`의 모든 글자를 갖는다(`Font.has_char`). (라) 미리 재기: 효과를 실은 바르톨로 사본으로 처음 화면 도움말의 묶음(`Title.help_groups()`와 같은 셈 — `DuelHud.help_text(사본, false, false, 칼)`을 " · "로 나눈 것)을 `manuscript_tests.gd` 138~143행과 같은 식으로 재어 패널 안쪽(`Title.HELP_RECT.size.y - 32`) 안이다. 이때의 도움말은 아직 효과 없는 파일로 만들어지므로(`scripts/title.gd` 133~136행) 실제 화면의 확인은 작업 4가 한다.
- (가)의 기준: Grep "반격 실험"이 `scripts/duel/`에서 0.
- (나)의 기준: T124 · T202 통과.

### 작업 4 모든 상대에 켠다 (D3 · D4 · D5 · D8 · D9)

순서를 지킨다: 4a(코드) → 4b(데이터) → 4c(골든 — 코드는 (가), 다시 쓰기는 (나)) → 4d(테스트). (가)에서는 4a · 4b · 4c(코드) · 4d를 각각 "확인 전" 커밋으로 한다(v3의 "한 커밋"을 바꾼 것 — 확인 커밋이 골든을 다시 써서 D9의 뜻 "골든이 낡은 채 합쳐지지 않는다"를 지킨다).

- **4a 코드**: `tests/plain_opponent.gd`(`part_effects = null`), `tests/duel_stats.gd` 181행과 `tests/part_reach.gd` 80행(`off`/`옛` = `with_part_effects(null)`, `on`/`새` = 데이터 그대로이되 데이터에 없으면 파일을 싣는다), **`-Effects`의 기본을 `on`으로**(`tests/duel_stats.gd` 63행과 머리 주석 8행, `tests/run_duel_stats.ps1` 38행과 설명 16행. D8 — 줄 끝 칸은 `새`가 된다), `tests/duel_stats.gd`의 받아치기에 **`head`**(가운데 상단 = 머리 찌르기, 231~240행의 `match`에 한 갈래, 머리 주석 7행. 작업 5의 M5가 쓴다), `scripts/commission/commission_select.gd`(토글 · static · `EFFECTS_PATH` · `_trial_copy`의 두 줄을 지운다 — 15 · 56~57 · 113 · 799~807(주석 포함) · 819~829행. 538행 주석의 "R02의 판 P 전에는"을 고친다), 그 static을 되돌리던 테스트 넷의 줄(F4), `scripts/ai/opponent_data.gd` 78 · 204행 주석("하루의 상대에는 적지 않는다" · "연습의 반격 실험"), `scripts/duel/duel_hud.gd` 47행 주석("연습 화면의 '반격 실험'도"). **토글을 보던 관문과 테스트**(토글이 사라지면 확실히 깨진다):
  - `tests/ui_shots.gd` 137행과 `tests/run_ui_shots.ps1` 82 · 88행: "practice,select lacks the toggle" 관문을 지운다(토글 칸이 없다. `ui` 단계가 이 줄로 FAIL하지 않게. "베기만"의 칸은 남긴다).
  - `tests/practice_screen_tests.gd` 406~414행: `PartCounterToggle`을 `as Button`으로 쓰는 칸을 "토글이 없다(`find_child`가 null)"로 바꾼다. 4행 주석의 static 다섯 → 넷.
  - `tests/style_tests.gd` 835~838행: 토글 수 1의 기대를 0으로.
  - **T104**(`tests/part_effect_tests.gd` 139~146 · 162~164행): "하루의 상대에 `part_effects`가 적혀 있으면 오류"(141~142행)를 지우고(이제 적혀 있어야 한다 — T203이 본다), 견주는 기준을 데이터 상대 그대로가 아니라 `with_part_effects(null)` 사본 대 "모든 값이 0 · 거짓인 사본"으로 바꾼다(139~140 · 145~146행). 예비의 셈(162~164행)의 `old_core`도 `with_part_effects(null)` 사본으로(178행의 "빈 상대의 예비가 무기 값"이 다리에서 깨지지 않게 — v3.1에 더한 줄).

  그리고 `tests/event_digest.gd`에 `--strip-effects`(`digest_row(path, tier, bot, strip := false)` — 끝의 기본값이라 T134의 부름이 글자 그대로. 참이면 `with_part_effects(null)`로 셈하고 골든과는 해시 · 이벤트 수 두 칸만 견준다 — `data_sha`는 보지 않는다)와 `run_event_digest.ps1 -StripEffects`(43행의 통과 정규식에 `STRIPPED OK \d+`). 끝 줄 `EVENT DIGEST STRIPPED OK <n>` / `FAIL`. 이 둘은 4c(코드)의 커밋에 든다.
- **4b 데이터**: 새 파일 `data/opponents/agostino_part_effects.tres`(`data/part_effects.tres`의 사본, `head_big_only = false`만 다르다. D6). `data/opponents/opponent_*.tres` 전부(01~07)에 `part_effects`(ext_resource 하나와 줄 하나 — `load_steps`도 하나 올린다) — `opponent_05.tres`는 사본을, 나머지 여섯은 `res://data/part_effects.tres`를. 다른 줄은 건드리지 않는다. (가)의 기준: `git diff --stat`이 일곱 파일 + 새 파일 하나이고 상대 파일마다 더한 줄이 둘(ext_resource · `part_effects =`)에 `load_steps` 고침 하나다.
- **4c 골든**: (가) `event_digest.gd`의 `data_sha`(109~113행)에 그 상대가 거는 파일(`base.part_effects.resource_path`, 비었으면 넣지 않는다)을 더한다 — 아고스티노의 줄은 사본의, 나머지는 `part_effects.tres`의 SHA-256을 품는다. 위의 `--strip-effects`도 여기서. (나) (1) `run_event_digest.ps1 -StripEffects` → `STRIPPED OK <n>`(작업 0의 골든과. 아니면 멈춘다). (2) `run_event_digest.ps1 -Write` → (3) `run_event_digest.ps1` OK 건너뜀 0. 두 번 돌린 줄이 같다.
- **4d 테스트**:
  - 새 **T203**(`tests/part_effect_tests.gd`): 모든 상대 파일(`opponent_*.tres`, 지금 일곱)의 `part_effects`가 비지 않았고, `opponent_05.tres`는 `data/opponents/agostino_part_effects.tres`, 나머지는 `data/part_effects.tres`와 같은 자원이다. 두 파일은 `head_big_only`(사본 거짓 · 원본 참) 밖의 모든 내보낸 칸이 같다 — `get_property_list`에서 `usage & PROPERTY_USAGE_SCRIPT_VARIABLE`인 칸만 훑고(`resource_path` · 그룹 항목이 섞이지 않게), 훑은 칸 수가 `PartEffectData`의 내보낸 칸 수와 같고 0이 아님을 함께 본다. 연습의 상대 목록에 사본 파일이 서지 않는다(목록의 수가 `opponent_*.tres`의 수와 같다). 상대마다 모든 단의 `at_tier`, `with_opening`, **모든 의뢰**(`CommissionLibrary.load_tree("res://data/commissions")`, 지금 18 — 수를 박지 않는다)의 `fit_opponent`(대련 · 받아 주기 · 지정 부위의 `with_posture` 포함)가 그것을 잃지 않는다. `plain_opponent.of`는 비운다. 하루의 결투 씬(일정의 첫 날, 첫 손님을 맡은 판)의 `core.opponent_data.part_effects`가 비지 않았다. 연습 화면의 모든 버튼(자유 결투 · 패턴만 · 베기만 · 단)의 상대도 그렇다.
  - **T111** 고쳐 씀(1235~1320행): 연습 화면에 `PartCounterToggle`이 없다, "베기만"은 바르톨로에만 있고 단발 베기 하나다, 결투에서 돌아와도 빈틈의 날과 단이 남는다(지금 T111의 나머지 칸). 의뢰 카드의 상대에 `part_effects`가 없어야 한다는 칸(1313~1316행)은 지운다(T203이 반대를 본다). `list`의 이름(49행)도 고친다.
  - 새 **T204**(같은 파일) — D5의 표를 하나씩, 데이터의 상대로:
    1. 헛손질: 베아트리체(`opponent_06.tres`)의 헛손질이 낀 속임 베기를 `drill`로, 팔을 스친 뒤 그 패턴의 걸음 간격(헛손질 포함)이 ×1.25이고 `pattern_strike_times`가 실제 `FEINT` · `STRIKE` 시각과 1/120초 안에서 같다. 다리를 스친 뒤 속아서 끝난 패턴은 `parry_charges`가 1로 남고 `STRIKE`에 `leg_bonus`가 없으며, 그다음 패리로 끝난 패턴에서 쓰인다.
    2. 뛰어들기: 로렌초의 뛰어드는 찌르기에서 팔 둔함의 예비 동작이 ×1.25이고, 헛친 뛰어들기는 다리 덤을 쓰지 않는다.
    3. 단: 하루의 상대 일곱(01~07)의 마지막 단에서 팔을 스친 뒤 세 번의 예비 동작이 원래 값 이상이고 타격 사이가 0.55초 이상이다.
    4. 대련: `spar.tres`로 팔 · 다리를 스쳐 효과가 걸린 판의 점수 · 설명 줄이, 같은 기록에서 효과의 칸(`effect` · `slow_left` · `slowed` · `leg_bonus` · `leg_time`)을 지운 기록의 점수 · 설명 줄과 같다. 무너진 상대를 치면 0점이다.
    5. 밀착: 팔 둔함의 예비 동작 = `tell_time` × 0.8 × 1.25.
    6. **(v3.1) 치고 빠지기**: 굴리엘모(`opponent_07.tres`)의 `withdraw` 길 하나를 `drill`로(빈틈 확률 1.0 사본). (ㄱ) 팔을 스친 뒤의 그 길: 예비 동작 · 걸음 간격 ×1.25, `pattern_strike_times`와 실제 `STRIKE` 시각이 1/120초 안, 물러남의 `DISTANCE`(`by = withdraw`)가 마지막 `STRIKE`와 같은 시각. (ㄴ) 다리를 스친 뒤 마지막을 패리: 그 `STRIKE`의 `leg_bonus`가 `time`이고 회수가 덤 없는 같은 판보다 `legs_open_time_bonus`만큼 길며, 물러남은 그대로 한 칸. (ㄷ) 패리한 그 빈틈의 머리 찌르기(판정 시각이 회수 시작 +0.2초)는 피하고, 같은 길의 벗긴 사본에서는 닿는다(F11의 바뀜을 굳힌다).
  - 새 **T206**(같은 파일) — 아고스티노의 예외(D6), 데이터의 `opponent_05.tres`(1단과 마지막 단, 빈틈 확률 1.0의 사본):
    1. 엇박 찌르기의 마지막 박을 **패리**한 회수: 길이 1.40초, **판정 시각**이 회수 시작 +0.2초와 +1.2초(원본의 0.9초 창 밖)인 머리 공격(찌르기 상단 — 누르는 때는 내 예비만큼 앞)이 스침(2칸)이고 피하지 않는다. 회수의 상태 글자가 "머리가 열렸다!"다.
    2. 같은 패턴을 **쥐고만** 막은 회수(0.55초): 머리는 피한다. 몸통은 닿는다.
    3. 큰 베기를 막은 회수: 판정 시각이 회수 시작 +0.9초 뒤여도(회수 안이면) 머리가 닿는다(그에게는 시간 창이 없다).
    4. 대조: 바르톨로(`opponent_01.tres`)의 마지막을 패리한 이어 베기 회수에서는 머리를 피한다(원본 파일의 규칙).
    5. 팔 · 다리의 효과는 원본과 같게 걸린다(팔 스침 뒤 예비 ×1.25, 다리 조준 예비 +0.10).
    6. 아고스티노의 도움말 셋째 줄과 피함의 글이 지금 글("패리했거나 큰 공격 뒤에만")이다.
  - 새 **T205**(같은 파일): `CommissionLibrary.load_tree("res://data/commissions")`의 모든 의뢰(지금 18 — 받아 주기 둘 · 대련 둘 · 지정 부위 일곱 포함)를 봇 셋(몸통 · 팔 · 다리 받아치기)으로 씨앗 둘씩 돌려, 기록의 점수 · 설명 줄이 효과의 칸을 지운 기록의 것과 같다(T110을 모든 의뢰로 넓힌 것. T110은 그대로 둔다. `_stripped` · `EFFECT_KEYS`(1056~1071행)를 쓴다). "효과가 걸린 판이어야 한다"(`_check_same` 1113~1114행)는 팔 · 다리 봇에만 걸고, 의뢰마다 효과가 걸린 판이 하나 이상임을 본다(몸통 봇은 효과를 부르지 않는다). 판은 규칙의 제한 시간에서 끊는다.
  - 깨지는 기존 테스트의 규칙: 그 테스트가 보는 규칙이 부위별 반격과 무관하면 상대를 `with_part_effects(null)` 사본으로 바꾸고, 하루의 화면 · 결과를 보는 테스트면 기대를 새 규칙에 맞춘다. (가)에서 고칠 것(미리 보이는 것): `scene_tests.gd` 424~429행("크게 열림!" → 머리를 지키는 상대의 큰 베기 회수는 "머리가 열렸다!"), `opponent_art_tests.gd` 273행(크게 열림의 머리 물). 4a의 관문 · 테스트 다섯(위)은 이미 고쳤다. **(나)에서 처음 드러날 수 있는 것**: 데이터의 상대를 그대로 읽는 테스트 파일이 34개다(Grep `data/opponents/opponent_0`). 머리 · 피함을 보는 `part_tests` · `lunge_tests` · `core_tests` · `scene_tests` · `fourth_opponent_tests`, 굴리엘모의 `withdraw_tests` · `seventh_opponent_tests`(바르톨로 · 굴리엘모의 데이터로 돈다)가 먼저 볼 곳이다. 이 가운데 `part_tests` · `lunge_tests` · `part_effect_tests`는 053 · 058이 "무수정"을 지킴으로 삼는 파일이다(F14, 6절 C). `fifth_opponent_tests.gd` 401~406행은 **고치지 않고 통과해야 한다**(아고스티노의 예외가 지키는 것이다 — 깨지면 D6의 사본이 잘못 걸린 것이니 멈춘다). 고친 테스트마다 보고서에 "파일 · 행 · 무엇을 · 왜" 한 줄.
- (가)의 기준: 4b의 diff 기준, Grep `PartCounterToggle|_part_effects`가 `scripts/` · `tests/`에서 0(테스트의 "없다"를 보는 `find_child` 줄은 빼고).
- (나)의 기준:
  - T203 · T204 · T205 · T206 · T111 · T104 통과, `fifth_opponent_tests.gd`를 고치지 않고 통과, 모든 묶음 `ALL PASS`.
  - **`verify.ps1 -Only ui`와 `-Only smoke`가 통과**한다(러너 밖의 관문 — 4a의 `run_ui_shots.ps1`).
  - **처음 화면 도움말이 넘치지 않는다**: `manuscript_tests.gd` 137~143행(도움말 글의 높이 ≤ 패널 안쪽)이 고치지 않고 통과한다. 이제 기본 상대 바르톨로가 효과를 실어 새 `HELP_PART` 두 항목과 새 머리 글이 들어 있다(위험 R5).
  - 4c의 셋이 OK.
  - `verify.ps1 -Stats`의 `partstats` · `reach` 줄이 작업 0과 글자까지 같다(둘 다 `off,on`을 적어 주고, 옛은 벗겨서 · 새는 같은 파일로 돈다. 다르면 멈춘다). 날 단계들의 줄은 달라지는 것이 맞고 작업 5의 M4가 가른다.

### 작업 5 하루의 수 (판정이 아니라 견줄 수 — 멈춤 조건만 판정, (나))

- 고칠 파일: 없음(4a가 기본값과 `head`를 더했다. 그 밖에 도구에 없는 인자가 나오면 `tests/duel_stats.gd`에 더하고 보고한다).
- 돌릴 것(명령마다 따로, 메모리. 모두 `-Effects off,on -Nine` — `-Nine`은 9칸이 있는 상대에서 가로만 사본을 빼 줄 수를 반으로 한다):
  1. 하루의 상대 일곱(`opponent_01`~`07`, F9): `run_duel_stats.ps1 -Opponent res://data/opponents/<파일> -Opening 1,3 -Tier 1,last -Effects off,on -Counter thrust,arm,low -Nine` — 상대마다 `stat,` 24줄(빈틈 2 × 단 2 × 효과 2 × 받아치기 3).
  2. 의뢰(상대는 의뢰의 상대 하나, 빈틈은 기본 하나):
     - `-Commission res://data/commissions/variants/legs_only.tres -Effects off,on -Counter low,thrust -Nine` — `stat,` 4줄 · `score,` 4줄.
     - `-Commission res://data/commissions/first_blood.tres -Effects off,on -Counter thrust,arm,low -Nine` — 6줄 · 6줄.
     - `-Commission res://data/commissions/spar.tres -Finisher off -Effects off,on -Counter thrust,arm,low -Nine` — 6줄 · 6줄.
     - `-Commission res://data/commissions/variants/first_blood_usurer.tres -Effects off,on -Counter thrust,arm -Nine` — 4줄 · 4줄.
  3. 머리의 예외(M5): `-Opponent res://data/opponents/opponent_05.tres -Opening 1 -Guard parry -Jitter 0.15 -Effects off,on -Counter head -Nine`와 같은 명령의 `opponent_01.tres` — 상대마다 `stat,` 2줄. 받아치기 `head`는 빈틈마다 머리를 찌른다.
  4. 작업 0의 (2)(날 단계 27개)를 다시 돌려(이제 기본이 `on`이다) 다른 줄을 센다. 줄 수가 작업 0과 다르면 그것부터 적는다. BACKLOG 046-2 · 047-4 · 048-4 · 049-2의 "다시 본다"가 이 줄이다 — 그 단계의 띠(계획 046~049)를 벗어난 줄은 보고서의 표에 따로 적는다(멈춤 조건은 아니다 — 6절 D).
- **멈춤 조건**(하나라도 걸리면 값을 고치지 않고 그 줄을 사용자에게 돌려준다):
  - M1: `thrust` 봇의 `off`와 `on` 줄이 `,옛|새` 칸과 `effects{}` 수 밖에서 다르다(몸통은 효과를 부르지 않아야 한다. R02 U1).
  - M2: 어느 줄이든 `on`의 시간 초과 비율이 `off`보다 0.20 이상 높다.
  - M3: 다리만 의뢰의 `low` 봇 평균 점수가 `off`보다 15점 이상 낮다(다리 조준의 예비 +0.10이 "스침도 보는" 의뢰를 막는지. R02 위험 R5).
  - M4: 4번에서 작업 0과 다른 날 단계의 줄 가운데 까닭을 댈 수 없는 줄이 있다. 댈 수 있는 까닭: 그 봇이 칼 든 팔을 친다(기본 받아치기 `mid`는 칼 쪽 베기면 팔이다. `-Finisher arm`도) · 다리를 노린다(`-Finisher low`, 다리 받아치기) · 머리가 패리 뒤에 닫혔다 · 줄 끝 칸이 `옛` → `새`. 몸통만 치는 줄(`thrust`)은 끝 칸 밖에서 같아야 한다. **아고스티노의 줄(`opponent_05`, `spar`, `sparwrong`, `sparparry`, `dunhead`)에는 "머리가 패리 뒤에 닫혔다"가 까닭이 될 수 없다**(D6). 통계 봇의 받아치기는 윗줄을 노리지 않고, 마무리 `head`(`dunhead`)는 무너진 상대에게만 쓰므로 날 단계의 줄에서 머리는 무너짐 밖에서 나오지 않는다 — 머리의 예외는 M5와 T206이 본다.
  - M5: 3번에서 아고스티노의 `off`와 `on` 줄의 `effects{머리 스침}`이 다르다(예외가 걸리지 않았다), 또는 바르톨로의 `on` 줄의 머리 스침이 `off`보다 적지 않다(원본 규칙이 걸리지 않았다). 머리의 예외는 테스트로도 고정한다: T206과 `fifth_opponent_tests.gd` 401~406행.
- 받아들일 기준: 표가 보고서에 실리고, M1~M5의 결과(걸린 줄 또는 "없음")와 띠 밖의 줄(또는 "없음")이 적혔다.

### 작업 6 판 P2의 장과 문서

- 고칠 파일((가)): `tests/part_counter_shots.gd`(장면을 더한다), `tests/run_part_counter_shots.ps1`(필요하면).
- 더할 장(실제 코어, 씨앗 고정. `-Shots`면 PNG). 판의 상대는 데이터 그대로(효과가 실린)다:

  | 장 | 놓는 것 | 판 P2의 문항 |
  |---|---|---|
  | `flash-open-02` · `-06` · `-12` | 바르톨로의 왼쪽 베기를 막아 빈틈이 열린 뒤 +0.02 · +0.06 · +0.12초 | P2-1 |
  | `flash-closed-06` | 안 열린 막기(빈틈 확률을 낮춘 사본) 뒤 +0.06초 | P2-1 |
  | `flash-chain-06` | 이어 베기의 첫 타격을 막은 뒤 +0.06초(다음 걸음의 색) | P2-1 |
  | `body-before` · `arm-before` | 막은 뒤 +0.15초, 몸통 · 팔 조준(미리보기가 없는 화면) | P2-2 |
  | `day-firstblood-arm` | 첫 피 의뢰(`commission` 칸)의 판, 팔을 스친 뒤 다음 예비 동작: 의뢰 게이지 · "팔 둔함" · "(둔함)"이 함께 | P2-3 |
  | `day-spar-legs` | 대련 의뢰의 판, 다리를 스친 뒤: "무너뜨림 k/3" 게이지와 "다리 흔들림" | P2-3 |
  | `day-dive-both` | 로렌초의 뛰어들기 예비 동작, 효과 글 두 줄과 귀띔 "멀리 물러서거나 막아라"가 함께(BACKLOG 041b-2의 자리) | P2-3 |
  | `day-head-open` | 첫 피 의뢰의 판, 바르톨로의 큰 베기를 올려 막아 빈틈이 열린 뒤 +0.3초: 머리에 파란 물, "머리가 열렸다!" | P2-3 |
  | `day-head-closed` | 같은 회수의 +1.0초(0.9초 창 뒤, 회수 안): 머리의 물이 빠지고 "빈틈", 몸은 여전히 파랑 | P2-3 |
  | `day-agostino-parry` | 대련 의뢰의 판, 엇박 마지막 박을 패리한 뒤 +0.3초: 머리에 파란 물, "머리가 열렸다!"(아고스티노의 예외) | P2-3 |
  | `day-agostino-held` | 같은 판, 엇박을 쥐고만 막은 뒤 +0.2초: 머리는 물이 없고 "빈틈" | P2-3 |
  | `day-bartolo-parry` | 첫 피 의뢰의 판, 이어 베기의 마지막을 패리한 뒤 +0.3초: 머리는 물이 없고 "빈틈"(원본 규칙 — 예외와 견준다) | P2-3 |

  장마다 `overlap,` 줄(효과 글 · 상태 글자 · 귀띔 · 의뢰 게이지 · HUD의 판 · 화면 밖)을 낸다.
- (나)의 기준: `verify.ps1 -Only counter`가 `counter,` 다섯 줄(판정이 표와 같다)과 `overlap,` 줄 0개, `RESULT: PART COUNTER SHOTS OK <장 수>`. `-Shots`의 장을 메인이 열어 본다.
- 문서(메인): (가)에서는 **초안만** 보고서 `docs/reports/R02b-part-counter-day.md`(10장 꼴의 틀, 고친 테스트 목록의 자리, 판 P2와 장의 경로)와 그 파일의 "문서 초안" 절에 적는다 — `docs/DECISIONS.md` 900~908의 줄, `CLAUDE.md` 3장(부위별 반격 문단을 "연습의 실험판"에서 규칙으로, 머리 지키기의 문장을 "큰 공격 뒤 0.9초와 무너짐"으로, **그 문단에 한 줄 "아고스티노는 예외 — 패리했거나 큰 공격 뒤의 회수 내내 머리가 닿는다(`data/opponents/agostino_part_effects.tres`, `head_big_only` 거짓). 팔 · 다리의 값을 고칠 때는 두 파일을 함께"**, 엇박의 "1.40초와 머리"는 그대로, 조작 표 아래 "올려 막기 · … 끌 수 있다"에 부위별 반격, 치고 빠지기 문단 곁에 "치고 빠지기의 빈틈에서 머리는 패리해도 닫혀 있다"), 5장(연습의 "반격 실험" 말을 뺀다), 8장(`data/part_effects.tres`, `data/opponents/`에 상대의 부위별 반격 사본 `*_part_effects.tres`), 9장(R02 닫힘 · R02b), `docs/BACKLOG.md`(178 · 211행을 닫고, 046-2 · 047-4 · 048-4 · 049-2는 작업 5의 4번 결과로 닫거나 남긴다), `docs/HANDOFF.md`. 공유 문서에 옮기는 것은 (나)의 확인 커밋이다(임시 결정: 다른 세션 둘이 같은 파일 — 특히 DECISIONS의 끝과 CLAUDE.md 9장 — 을 고치고 있어 합칠 때의 충돌을 한 번으로 줄인다. 되돌리기 쉽다).

## 4. 완료 기준과 확인 방법

완료 기준: "확인할 결과" 여덟이 참이고, 사용자가 판 P2에 답했다. 아래는 모두 (나)에서 돈다.

| 확인할 것 | 맡길 곳 | 도구 |
|---|---|---|
| T200~T206 · T104 · T111 · T124와 기존 테스트, 가져오기 오류, 화면의 크기, ui 관문, 처음 화면 도움말의 높이 | verifier | `tests/run_tests.ps1 -SkipImport -Only <조각>`(파일마다), `verify.ps1 -Only smoke` · `-Only ui` 따로 |
| 골든(벗긴 셈 / 다시 쓴 뒤) | verifier | `tests/run_event_digest.ps1 -StripEffects` · `-Write` · 인자 없이 |
| `partstats` · `reach` 줄이 지금과 같음, 날 단계 줄의 다른 까닭과 띠, 하루의 판 길이 · 점수 표와 멈춤 조건 | verifier | `tests/verify.ps1 -Only <단계> -Stats`(단계마다)와 작업 5의 명령 |
| 번쩍임 · 하루 화면의 겹침과 장 | verifier(+ 메인이 필요한 장만 읽는다) | 작업 2의 커밋 worktree에서 `-Only opponent,pattern -Shots`, 끝 상태에서 `-Only counter -Shots` |
| 움직이는 화면에서 빨간 테두리(또는 짧은 칠)가 타격으로 읽히는가 | playtester — 사용자가 요청할 때만. 이 한 항목만 보낸다 | 게임 창 |
| 손맛: 하루에서 몸통과 팔 · 다리 · 머리 사이의 고민, 번쩍임 | 사용자 | 가게 영업과 연습 |

## 5. 위험

| # | 위험 | 대응 |
|---|---|---|
| R1 | 다리 조준의 예비 +0.10이 "다리만" 의뢰(브루노, 스침도 본다)를 지나치게 어렵게 한다 | 작업 5의 M3. 걸리면 값을 고치지 않고 사용자에게(P-3의 답이 연습 기준이었다) |
| R2 | 테두리 안(나)이 파츠마다 서서 몸 안쪽에 빨간 이음매가 보인다 | 판 P2-1의 장. 어색하면 가)로(상수 하나, 작은 구현 차이로 보고) |
| R3 | 데이터를 바꾸며 골든이 모두 건너뛰어져 지킴이 낡는다 | D9의 차례(벗긴 셈 = 옛 골든을 먼저 본 뒤 다시 쓴다). (가)의 "확인 전" 커밋은 합치지 않고, 확인 커밋이 골든을 다시 쓴다 |
| R4 | 효과 글의 자리를 옮기다 다른 HUD와 부딪는다 | T124 ⑤의 통과 조건, 작업 6의 `overlap,` 0 |
| R5 | 처음 화면 도움말이 두 항목 늘어 넘친다 | 작업 3의 T202 (라)가 효과를 실은 사본으로 미리 재고, 작업 4가 `manuscript_tests.gd` 137~143행(고치지 않고 통과)으로 실제 화면을 본다. 넘치면 `HELP_PART`를 한 항목으로 줄인다(글은 보고) |
| R6 | 다른 가지가 같은 파일을 고친다: 053(`duel_core` 판정 셋 · `duel_types` · `duel_hud` 미리보기 말 · `duel_scene` · `opponent_view` · 골든), H01(`opponent_view.on_event` · `duel_scene` · `beeper`) | 6절 C(합치는 차례). 상대 수 · 골든 줄 수 · 의뢰 수를 박지 않는다. H01과는 글자 충돌만 있고 뜻은 겹치지 않는다(H01은 소리 · 효과, R02b는 칠 · 테두리) — 합칠 때 `on_event`의 `STRIKE` 갈래를 두 쪽 다 살린다 |
| R7 | 미리보기를 지우다 판정이 바뀐다 | 벗긴 셈의 골든, T104, `counter` 다섯 줄 |
| R8 | 부위별 반격의 값이 두 파일로 갈려, 한쪽만 고치면 아고스티노의 팔 · 다리가 남과 달라진다 | T203이 `head_big_only` 밖의 칸이 같음을 본다(한쪽만 고치면 실패). CLAUDE.md 3장의 한 줄 |
| R9 | 아고스티노의 패리 뒤 머리(2칸)가 자세 3칸의 대련을 쉽게 만든다 | 지금(043이 잰 판)과 같은 규칙이라 새 위험이 아니다. M5가 그 수가 그대로인지 본다 |
| R10 (새) | (가)에서 테스트를 돌리지 않아 깨지는 기존 테스트를 미리 다 알 수 없다(데이터 상대를 그대로 읽는 파일 34개) | (나) 2번의 고침 고리 — 4d의 규칙대로 고치고 그 묶음만 다시. 고친 줄은 확인 커밋과 보고서에. 고칠 곳이 053 · 058의 지킴 파일(`part_tests` · `lunge_tests` · `part_effect_tests`)이면 6절 C의 답을 따른다 |
| R11 (새) | 사용자가 정한 (나)의 차례(테스트 묶음 → 골든)에서는 T134가 골든을 다시 쓰기 전까지 "모두 건너뜀"으로 실패한다 | 예정된 실패로 적어 두고 3번 뒤 `feint_tests`만 다시 돈다. 실패 원인이 "모두 건너뜀" 밖이면 멈춘다 |
| R12 (새) | 작업 2의 "다른 장은 타격 순간뿐"은 데이터까지 바뀐 끝 상태에서는 성립하지 않는다(머리 글 "크게 열림!" → "머리가 열렸다!", 패리 뒤 머리 물 등) | 작업 2의 커밋 worktree에서 견준다((나) 4번). worktree를 쓸 수 없으면 끝 상태의 다른 장을 까닭(타격 순간 / 머리 글 · 물 / 팔 둔함 물)으로 갈라 보고 |
| R13 (새) | 띠의 가장자리에 선 단계(`afterhand` — 시간 초과 6 · 100점 54, 띠 ≤ 6 · ≥ 54, BACKLOG 047-5)가 효과를 켜면 띠를 벗어날 수 있다. 굴리엘모의 다리 의뢰(`noble`)는 M3에 들지 않는다 | 작업 5의 4번이 띠 밖의 줄을 보고서에 따로 적는다. 멈춤 조건으로 올릴지는 6절 D |
| R14 (새) | T205(의뢰 18 × 봇 3 × 씨앗 2)가 이 컴퓨터의 3분 끊김에 걸릴 수 있다 | 판을 제한 시간에서 끊고 `part_effect_tests`를 따로 돈다. 그래도 걸리면 씨앗 하나로 줄이고 보고(작은 구현 차이) |
| R15 (새) | 굴리엘모는 골든에 없어, 효과를 벗긴 셈의 이벤트 지킴이 그에게 없다 | T204 ⑥ · T205와 `-Stats`의 `noble` · `pairhat` 줄이 대신 본다. 6절 C 나)면 053이 07을 골든에 넣어 벗긴 셈이 그 줄도 본다 |
| R16 (새) | 굴리엘모의 치고 빠지기를 패리한 빈틈에서 머리가 닫힌다(지금은 열린다). 그의 도움말 `HELP_WITHDRAW`는 머리를 말하지 않는다 | D6의 일반 규칙이 그에게도 걸린 결과다(D5의 줄). 머리를 노리는 굴리엘모 의뢰는 없다(F9). 판 P2-5의 손맛에서 사용자가 본다 |

## 6. 사용자 결정 필요

**검토 전에 물은 것 — 닫힘(사용자 답 2026-11-27)**

| 문항 | 답 | 반영한 자리 |
|---|---|---|
| A. 타격 순간의 빨간 번쩍임(D2의 표) | **나) 테두리로**(추천안). 이음매의 빨간 선이 어색하면 가) 0.05초로 물러선다 — 판 P2-1에서 본다 | D2, 작업 2, T201, 판 P2-1. 결정 901 |
| B. 아고스티노의 엇박 마지막 박 패리 | **나) 아고스티노만 예외**(추천안이 아니다). 계획 042의 "1.40초와 머리"를 지킨다 | D3 · D5(대련) · D6, 작업 4b · 4c · 4d(T203 · T206, `fifth_opponent_tests.gd`는 고치지 않음), 작업 5의 M4 · M5, 작업 6의 장 셋과 CLAUDE.md 3장의 한 줄, R8 · R9. 결정 903 |

메인이 정한 것(사용자 위임 없이 계획이 정했고 되돌리기 쉽다): 미리보기 코드는 지우고 `_verdict`만 남긴다(D1), 연습의 "반격 실험"을 뺀다(D4), 모든 상대에 켠다(D3), 늘어난 패턴이 T113의 3.5초를 넘는 것을 허용한다(D5). v3.1: 공유 문서는 확인 커밋에서 옮긴다(작업 6).

**v3.1에서 새로 물을 것 — (나) 전에 답이 있어야 한다**

| 문항 | 선택지 | 답에 따라 달라지는 것 |
|---|---|---|
| C. 053(코르넬리아)과 R02b 가운데 무엇을 먼저 main에 합치나 | 가) R02b 먼저 / **나) 053 먼저(추천)** — R02b는 어차피 (나)를 기다리고, 지우는 쪽이 다시 얹는 편이 품이 적다 | 가): 053이 다시 쓴다 — 미리보기에 더하려던 송곳의 말(`FORECAST_WORD` · `FORECAST_NOTE` · `_draw_forecast_frame` · `FORECAST_COLORS` · `attack_forecast`의 방향 인자 · `LUNGE_AIM_SPIKE`의 미리보기 갈래)이 빠지고 `_verdict`의 방향 인자만 남는다. 053 · 058의 지킴 "R02 테스트 무수정"과 `part_effect_tests.gd` 174 · 1155~1156행을 R02b 뒤의 자리로 다시 잡는다. 053이 넓히는 골든의 07 · 08 줄은 효과가 실린 셈이다. 나): R02b의 (나) 앞에 053 위로 다시 얹는다 — 작업 1이 지울 것에 053의 송곳 미리보기 말이 더해지고 `Forecast`는 다섯(`SPIKE_COVERED` 포함)으로 남는다(작업 1의 Grep 기준은 그대로), 053의 테스트가 `attack_forecast`를 부르면 작업 1에서 함께 고친다, 골든이 07 · 08까지라(32줄) 벗긴 셈이 굴리엘모 · 코르넬리아도 본다(R15 해소), 053이 지킴으로 삼은 R02 테스트를 R02b가 고치는 것은 053이 끝난 뒤라 문제가 없다 |
| D. 작업 5의 4번에서 계획 046~049의 띠를 벗어난 줄을 멈춤 조건으로 둘까 | **가) 보고만(추천 — v3 그대로)**: 띠 밖 줄은 보고서 표에 따로 적고 판 P2-4에서 사용자가 본다 / 나) M6으로 올린다: 띠 밖 줄이 하나라도 있으면 값을 고치지 않고 멈춘다 | 가): 완료 기준이 v3과 같다. 나): 작업 5에 M6 한 줄이 더해지고 띠의 값(계획 046~049에서 옮긴 표)이 보고서에 실린다. `afterhand`(R13)가 걸리면 (나)가 판 P2 전에 멈춘다 |

**사용자 답(2026-11-28)**: C — "먼저 하고있는게 있으면 항상 기다려 이 세션의 작업은": 다른 세션이 하고 있는 일(053 · H01 등)이 끝나 합쳐질 때까지 R02b는 (가)도 시작하지 않고 기다린다. 시작할 때 그 위로 이 계획의 줄을 다시 맞춘다(나)의 꼴). D — 가) 보고만.

**해 본 뒤에 물을 것 — 판 P2**(메인이 장을 띄워 보인다)

| 문항 | 보일 장 | 선택지 |
|---|---|---|
| P2-1 타격 순간(테두리) | `flash-open-02` · `-06` · `-12`, `flash-closed-06`, `flash-chain-06` | 가) 맞다 / 나) 이음매가 어색하다 — 0.05초 칠로 물러선다(D2 가, 상수 하나) / 다) 예전대로 |
| P2-2 조준 표시가 없는 화면 | `body-before` · `arm-before` | 가) 맞다 / 나) 덧말만 되살린다(R02의 `FORECAST_NOTE` — 작은 계획) |
| P2-3 하루 화면의 효과 글과 머리 | `day-firstblood-arm` · `day-spar-legs` · `day-dive-both` · `day-head-open` · `day-head-closed` · `day-agostino-parry` · `day-agostino-held` · `day-bartolo-parry` | 가) 읽힌다 / 나) 자리 · 글을 고친다(글로) |
| P2-4 하루의 수(작업 5의 표, 멈춤 조건, 띠 밖의 줄) | 보고서의 표 | 가) 이대로 / 나) 값을 고친다(`data/part_effects.tres`와 아고스티노의 사본을 함께, 글로) |
| P2-5 손맛 | 사용자가 가게 영업을 하루 해 본다 | 가) 이대로 / 나) 고칠 것(글로) |

**멈출 때**((나)에서): 작업 0의 골든이 `skipped 0`이 아님, 벗긴 셈이 옛 골든과 다름, `fifth_opponent_tests`가 고치지 않고 통과하지 않음, `partstats` · `reach`가 다름, M1~M5 — 어느 것이든 그 자리에서 멈추고 줄을 사용자에게 돌려준다.

규칙 갈래의 다음: 판 P2 뒤에 R01(규칙 점검 문서)부터 잇는다(HANDOFF의 차례). 2주차 묶음(052~)으로 돌아갈지 R01로 갈지는 사용자가 정한다.

## 변경 기록 (v1 → v2, 검토 전 — 사용자 답 A · B 2026-11-27)

| 절 | 전 → 후 |
|---|---|
| 머리 · 확인할 결과 2 · 3 · 2-1 | 고를 안(A) · 한 파일 → 테두리로 정함, 아고스티노만 사본 파일, 결과 2-1(그의 패리 뒤 머리) 더함 |
| 2절 머리 | 없음 → 결정 720~728의 줄 목록 |
| D2 | 두 안 중 추천 나) → 나)로 정함, 가)는 판 P2-1의 물러설 자리 |
| D3 | 모든 상대가 `part_effects.tres` → 아고스티노만 `data/opponents/agostino_part_effects.tres` |
| D5 대련 줄 | 머리는 큰 공격 뒤에만이라 대련에서도 드묾 → 대련의 상대 아고스티노는 패리 뒤에도 머리(지금 규칙) |
| D6 | 규칙 하나(추천) / 예외(선택지) → 예외로 정함: 사본 파일의 자리 · 값(`head_big_only` 거짓만 다름) · 목록에 안 섬 · 글은 그대로 |
| D9 · 작업 4c | `data_sha`에 `part_effects.tres` → 그 상대가 거는 파일(`resource_path`) |
| 작업 2 | 가 · 나 두 갈래 → 테두리 한 갈래, T151도 하나 |
| 작업 4b · 4d | 사본 파일을 만든다. T153에 두 파일이 칸마다 같음 · 목록 수, 새 **T156**(아고스티노 예외 여섯 칸), `fifth_opponent_tests.gd` 402~405행은 고치지 않고 통과해야 함 |
| 작업 5 | M1~M4 → M4에 아고스티노 줄의 까닭 제한, **M5**(패리 봇 대련의 머리 스침 수가 그대로) |
| 작업 6 | `day-agostino-parry` 하나 → 대련 판의 패리 장 + `day-agostino-held` · `day-bartolo-parry` 대조 장. CLAUDE.md 3장에 "아고스티노는 예외" 한 줄, 8장에 사본 파일 |
| 4절 · 5절 · 6절 | T150~T155 → T150~T156. R8(두 파일의 엇갈림) · R9(대련의 머리) 더함. 물을 것 A · B를 답으로 닫음, P2-1 · P2-4의 선택지를 맞춤 |

## 검토 대응 기록 (1회차 → v3)

(번호는 v3 당시의 것이다. v3.1의 새 번호: T150→T200, T151→T201, T152→T202, T153→T203, T154→T204, T155→T205, T156→T206.)

| ID | 대응 | 고친 자리 |
|---|---|---|
| T1 (기술) | **수용.** (1) `-Effects`의 기본을 `on`(= 데이터에 실린 값, 비었으면 파일)으로 바꾸고 `off`는 벗김으로 정했다. 그래서 `-Stats`의 날 단계는 하루의 규칙을 재고, 작업 0과 다른 줄을 M4가 까닭으로 가른다. `partstats` · `reach`는 `off,on`을 적으니 그대로 같다. (2) 머리를 노리는 받아치기 `-Counter head`(가운데 상단)를 도구에 더하고, M5를 "아고스티노 · 바르톨로의 패리 봇 + `head`, `off,on`"으로 고쳐 쟀다. 날 단계에서 머리가 나오지 않는다는 것은 M4에 적고 테스트 몫(T156 · `fifth_opponent_tests.gd` 402~405)도 적었다. (3) 작업 5의 명령마다 `-Effects off,on -Nine`과 줄 수를 적었다 | 2절 D8, 작업 4a(기본값 · `head`), 작업 4 받을 기준 끝 줄, 작업 5(돌릴 것 1~4, M4 · M5), 4절 표 |
| T2 (기술) | **수용.** 확실히 깨지는 다섯을 방향과 함께 넣었다: `ui_shots.gd` 122 · `run_ui_shots.ps1` 88(토글 관문 삭제), `practice_screen_tests.gd` 406~414(토글이 없음을 보게), `style_tests.gd` 788~791(토글 수 0), T104(`part_effect_tests.gd` 141 · 145~146 — 기준을 `with_part_effects(null)` 사본으로). `part_counter_shots.gd`의 `_flicker()`(99~137)와 flicker 줄 · 꼬리표 상자를 작업 1에서 지운다. 작업 4의 받을 기준에 `verify.ps1 -Only ui` · `-Only smoke` 통과를 더했다 | 작업 1(테스트 · 받을 기준), 작업 4a, 4d의 "깨지는 기존 테스트", 작업 4 받을 기준, 4절 표 |
| T3 (기술) | **수용.** R5의 확인을 작업 4로 옮겨 `manuscript_tests.gd` 137~143행(도움말 높이 ≤ 패널 안쪽)으로 정했다. 작업 3에서는 T152 (라)가 효과를 실은 사본으로 같은 셈을 미리 한다. 작업 3의 받을 기준에서 `fit` 줄을 뺐다 | 작업 3(T152 (라), 받을 기준), 작업 4 받을 기준, 5절 R5 |
| T4 (기술) | **수용.** T151을 "손 밖의 `TINTED` 넷과 그 `_part_extra`는 `outline_on` 참 · `COLOR_STRIKE`, 손은 `_outlines`의 `Line2D`가 빨갛고 손 재질은 거짓(결정 269)"으로 고쳤다. 되돌릴 때 `outline_color`를 `OUTLINE_COLOR`로 직접 넣는 것, 번쩍임 중의 `set_target`에도 빨강이 끊기지 않는 것을 기대에 넣었다 | 작업 2의 T151 1~4 |
| 기술 비차단 (T153의 칸 훑기) | 받음: `PROPERTY_USAGE_SCRIPT_VARIABLE` 칸만, 훑은 칸 수 = 내보낸 칸 수 · 0 아님 | 작업 4d의 T153 |
| 디자인 비차단 (머리 장의 짝) | 받음: `day-head-open`을 "첫 피 의뢰의 바르톨로 큰 베기 +0.3초"로 정하고 같은 회수 +1.0초의 `day-head-closed`를 더했다 | 작업 6의 장 표, 6절 P2-3 |

## 변경 기록 (v3 → v3.1, 재검토 없음)

플레이 규칙 · 범위 · 완료 기준("확인할 결과" 여덟, 멈춤 조건 M1~M5, 판 P2)은 바꾸지 않았다.

| 절 | 전 → 후 |
|---|---|
| 머리 | 버전 v3 → v3.1(실행 메모), 작업 폴더 · 가지 · 시작 커밋 `7d9827b`, 테스트 실행을 미룬다는 사용자 지시(2026-11-28), BACKLOG "R02b와 함께" 넷 · 047-5를 근거에 |
| 번호 | 결정 720~728 · 테스트 T150~T156 → 결정 900~908 · 테스트 T200~T206(본문 전체) |
| 시작 조건 | "044b 커밋 뒤 · 045와 겹치지 않음, 045 뒤 상대 일곱 · 골든 24줄" → 채워졌음, 골든은 여전히 01~06의 24줄(F8) |
| 범위 밖 | R01 · R03~R07 · 045 → R01 · R03~R07 · 052~060, 골든의 상대 목록을 늘리지 않음 한 줄 |
| 1절 F1~F10 | 줄 번호를 `7d9827b`에 맞춤(예: `attack_forecast` 214 → 217, `_verdict` 266 → 269, `_judge_attack` 626 → 625, `FLASH_TIME` 31 → 32, 덮기 349~351 → 370~372, `_refresh_target` 225~231 → 233~243, `commission_select` 토글 800~824 → 799~829, `duel_stats` 148 → 181 · 기본 47 → 63, `run_duel_stats.ps1` 36 → 38, 머리 글 162 · 716 → 172 · 740, `fifth_opponent_tests` 402~405 → 401~406) |
| 1절 바뀐 사실 | F2: `attack_forecast`를 부르는 테스트에 `withdraw_tests.gd` 459~461행이 더해졌다. F8: 골든은 고정 목록 여섯이고 굴리엘모가 없다. F9: 의뢰 8 → 18, 하루의 상대 넷 → 일곱, 대련 둘 · 받아 주기 둘, `load_all`은 하위 폴더를 읽지 않음 |
| 1절 새 사실 | F11 치고 빠지기, F12 받아 주기의 채점, F13 `-Stats` 단계 27개와 띠, F14 053 · H01이 같은 곳을 고침 |
| D3 · D6 | 모든 상대에 굴리엘모 포함을 적음, 머리 규칙이 굴리엘모에도, `dun_master`도 예외로 돈다 |
| D5 | 줄 둘 더함: 치고 빠지기(팔 둔함 · 다리 덤 · 다리 예비 · 런지 · 머리 — 지금 코드대로), 받아 주기(채점이 효과 칸을 읽지 않음 — T205가 덮음). 대련 줄에 `pair_baker`(베아트리체, 원본 규칙) |
| D8 | 날 단계 여섯 → `-Stats`의 25개(F13) |
| D9 | 셋을 한 커밋 → `data_sha` 코드는 (가), 벗긴 셈과 다시 쓰기는 (나), 골든은 확인 커밋 |
| 3절 머리 | "0 → 1 → … → 6 한 줄" → (가) 지금 / (나) 확인 때의 차례, 작업마다 "확인 전" 커밋, 확인 커밋 |
| 작업 0 | 지금의 가지에서 → `7d9827b`의 임시 worktree, 통계 기준을 날 단계 27개로, `skipped 0`이 아니면 멈춤 |
| 작업 1 | 줄 번호, `withdraw_tests.gd` 459~461행 지움 더함, 기준을 (가)의 Grep / (나)의 T200 · 벗긴 셈으로 나눔 |
| 작업 2 | 줄 번호(`_new_material` 685 → 703, 312~323), 장 견줌을 작업 2의 커밋 worktree에서 |
| 작업 3 | 줄 번호, "여기서 커밋한다" → (가)의 "확인 전" 커밋 |
| 작업 4 | "4a~4d 한 커밋" → 작업마다 "확인 전" 커밋. 4a에 T104의 162~164행 · `opponent_data.gd` 78행 · `duel_hud.gd` 47행 주석 · `run_ui_shots.ps1` 82행 더함, 토글 테스트의 줄 번호(`ui_shots` 122 → 137, `style_tests` 788~791 → 835~838). 4b에 01~07과 (가)의 diff 기준. 4c를 코드(가) / 실행(나)으로. 4d: T203의 "의뢰 여덟" → `load_tree`의 모든 의뢰, T111에서 의뢰 카드 칸을 지움, T204 ③ "넷" → 일곱, **T204 ⑥ 치고 빠지기**(D5의 새 줄을 굳힘), T205가 `load_tree` · 효과가 걸린 판은 팔 · 다리 봇에만, 깨질 수 있는 파일 목록과 053 · 058의 지킴 파일 |
| 작업 5 | 하루의 상대 넷 → 일곱(명령 1), 4번을 날 단계 27개로 · 띠 밖 줄을 따로 적음, M4의 아고스티노 줄에 `dunhead`, M4의 까닭에 `-Finisher arm` · `low` |
| 작업 6 | 문서는 (가)에서 보고서의 초안 절에, 공유 문서는 확인 커밋에서. CLAUDE.md 3장의 치고 빠지기 곁 한 줄, BACKLOG 046-2 · 047-4 · 048-4 · 049-2의 닫음 |
| 4절 | 모두 (나), 명령을 묶음마다 따로 · worktree의 장 |
| 5절 | R3 · R6 · R7을 고침, 새 R10~R16 |
| 6절 | 결정 721 · 723 → 901 · 903. 새 물을 것 C(053과 합치는 차례) · D(띠 밖 줄을 멈춤으로), "멈출 때" 목록 |
