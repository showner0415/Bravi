# 계획 G09: 결투 상대의 대기 숨 (열넷 · 대기와 방심의 목표 포즈에)

- 버전: **v1** (2026-12-13)
- 개발 단계: CLAUDE.md 9장 — 끝난 4단계(아트)의 덧그림, 그림 곁 갈래 G(결정 7300 · 7308)의 로드맵 `docs/plans/G07-animation-roadmap.md` v1.1의 셋째 계획. 어느 단계로도 넘어가지 않는다. 판정 · 뇌 · 의뢰 채점 · 일정 · 날 목록 · 장 · 의뢰 · 골든 · `opponent_NN.tres`(상대의 `tiers` 포함) **0줄**, 이미지 생성 **0장**.
- 작업 트리: `C:\godot\bravi-arttools`, 가지 `tools-art`(머리 `2fcd51e`). **모든 경로는 이 나무 기준.** 차례표 이름 `arttools`. 믿는 바탕 `-Full` 트리 `dfcfe13`(G08b 끝). 작업 폴더 `%TEMP%\bravi-G09\`(저장소 밖).
- 번호: 결정 **7425~7439**, 테스트 **T868~T870**(로드맵 "번호 구간"). 판 **S-G9**(이 계획 끝에 연다).
- 검토: **tech + design 둘 다**(결투 상대의 그림 — 원칙 4, 로드맵 4절 표).
- 공용과의 관계: **공용 `stage6-content`를 합치지 않는다**(G08 머리의 결정 그대로 — 충돌 열 곳). 겹칠 파일(`opponent_view.gd` · `duel_scene.gd` · `opponent_art.gd` · `run_tests.gd` · `impact.psd1`)에는 아래 표가 적은 자리에만 줄을 더한다.
- 판 S-G8(닫힘, 사용자 2026-12-13)의 답에 기대지 않는다 — 손님 쪽 파일 · 값은 0줄.

## 근거

- 로드맵 `G07-animation-roadmap.md` v1.1: 4절 "### G09"(133~137행 — 할 것 · 진폭 상한 · 완료 기준 ①~⑥ · 판 S-G9), 5절 판 S-G9 줄(164행 — 물음 셋, 기본 답 모두 가), 결정 7392(179행 — 목표 포즈에 더함 · 예비 동작의 첫 `tell_in`에서 섞여 사라짐 · 예비 동작 · 회수 · 무너짐 · 붙들기에서 0 · `_clock`만 읽음 · 몸통 크기 숨은 버림), 닿는 파일 표(190 · 191 · 197행), 위험 "합칠 때 겹침" · "원칙 4"(203 · 205행), 번호 나눔(222 · 223행).
- G08 · G08b가 세운 틀(계획 `G08-ambient-frame.md` 7401~7409 · `G08b-blink-and-room-light.md` 7418 · 7421 · 7422):
  - 문 `AmbientMotion.on()`(`scripts/ui/ambient_motion.gd` 21~25행 — 잠긴 실행(헤드리스 · `res://tests/` · 모든 찍기)과 "움직임 멈춤"에서 거짓), `force_unlocked`(8행 — 녹화 도구 · 시험만), `data_path` · `data()`(10 · 28~31행), 파형 `breath(t, period)`(35~38행 — 0~1, `t ≤ 0`이면 0, 시작 기울기 0).
  - 데이터 `AmbientMotionData`(`scripts/ui/ambient_motion_data.gd` 55행, 끝 무리 "짝" 53~55행), `data/ambient_motion.tres`(`impact.psd1` 30행 FullFast).
  - 녹화 도구 `tests/motion_reel.gd`(카운터 장면만, 10~13행 `SCENES`) · `tests/run_motion_reel.ps1`(`-Mode phase|reel|probe`, `-Ext` 처음 avi) — 둘 다 `impact.psd1` 11행 Ignore(`'tests/motion_reel.*'`). 창의 화소는 앞 · 뒤 커밋을 같은 때 이어 찍은 해시(G08-1).
- 코드의 사실(2026-12-13, 이 나무에서 읽음 — 구현자는 아래 범위만 읽는다):
  - `scripts/duel/opponent_view.gd`(30KB 넘음): `_clock` 115행(`update_view` 476행의 `_clock += delta`뿐 — 되감는 곳 없음), `_pose` · `_blend_from` 93 · 94행, `setup` 245~295행(283 · 284행 `_pose = _rest(idle_pose)` · `_blend_from = _pose`, `_clock`은 안 건드림), `update_view` 474~589행(560행 `_pose = _pose_for(...)`, 565행 맞은 포즈를 `_pose` 위에 얹음 — `_pose` 자체는 맞은 포즈 없이 남음), `_pose_for` 774~848행: 국면이 바뀌면 791행 `_blend_from = _pose`, 예비 동작 809~825행(`tell_pose(atk, _blend_from, p, ...)`), 회수 826~829행(`recover_pose` — `_blend_from` 안 씀), 대기 · 방심 · 무너짐 목표 830~834행, 펴기 835~837행, **붙들기 839~843행(`_hold_pose`로 일찍 돌아감)**, 섞기 845~848행(`blend(_blend_from, target, ease(k))`, 847행 팔 그림은 `art_of(target)`). `_place_labels` 710~722행(글자 · 고리의 자리는 `anchor` · `position` · `scale`만 — 포즈와 무관), `_apply_colors` 878~898행 · `_set_tint` 901~903행(`tint_color` · `tint_amount`), `sword_tip_global` 1122~1138행(멧돼지처럼 `head_tipped`인 그림은 머리 위의 끝 — 고개 각이 칼끝을 옮긴다).
  - `scripts/duel/opponent_motion.gd`: `tell_pose` 21~39행 — `k < tell_in`에서만 `from`을 읽고(31행 `blend(from, start, ease_out(k / tin))`), 그 뒤는 `start` · `hold` · `strike`만. `hold_curve`가 거짓이면 `from`을 안 읽음(26 · 27행, 처음 값 참 — `opponent_NN.tres`에 그 줄 없음). `add(pose, delta, w)` 104~112행(새 포즈, `arm_art`는 pose의 것). 휩쓸기 걸음 `sweep_pose`(99행)도 `from`을 안 읽음.
  - `scripts/duel/duel_scene.gd`: `start_duel` 123행~, 169행 `_opponent_view.setup(opponent, weapon, has_hat)`. `_update_views` 447~449행(이 계획은 안 고침).
  - `scripts/duel/opponent_art.gd`(64행): 무리 "파츠" 5행 · "따로 그린 팔" 19행 · "맞은 순간" 23~26행 · "관절 자리" 31~41행(41행 `sword_at`), 함수는 45행부터.
  - `scripts/ai/opponent_data.gd`: `art` 87행, `idle_pose` 88행, `complacent_pose` 91행, `hold_curve` 99행, `tell_in` 101행(0.2), `return_time` 106행(0.2). 열넷 모두 `complacent_time = 20.0`.
  - 상대와 그림: 01 바르톨로 `bartolo_art` · 02 브루노 `bruno_art` · 03 로렌초 `lorenzo_art` · 04 세라피나 `serafina_art` · 05 아고스티노 `agostino_art` · 06 베아트리체 `beatrice_art` · 07 굴리엘모 `guglielmo_art` · 08 코르넬리아 `cornelia_art` · 09 멧돼지 `boar_art`(공격 `attack_name = "돌진"` — `root_t1`, 279~285행) · 10 바스티아노 `bastiano_art` · 11 로산나 `rosanna_art` · 12 페루초 `ferruccio_art` · 13 마르치아 `marzia_art` · 14 우고 `ugo_art`(모두 `data/opponents/`).
  - 테스트 본보기: `tests/opponent_states.gd`(`make_core` 22행 · `put` 32~69행 — IDLE 정착은 `state_start = NOW − 1.0`, TELL은 `state_start = NOW − p · tell_duration`, `NOW` 10.0 · `COMPLACENT_NOW` 25.0 · `to_idle` 81행), `tests/hit_art_tests.gd` 48~53행(`_spawn_view` — `opponent_view.tscn`을 루트에 붙이고 `anchor = (640, 446.4)`), 86~102행(`_shown_groups` · `_plain_arm_visible` · `_label_points`), 105~109행(`_thrust_of`).
  - `tests/event_digest.gd` 150~156행: 골든의 `data_sha`는 `opponent_NN.tres` · 규칙 · 칼 · 부위 반격 파일만 해시 — **`*_art.tres`는 밖**.
  - `tests/impact.psd1`: Ignore 11행 끝 `'tests/run_motion_reel.ps1',`, 규칙 `hand-art-data` 51행(`data/opponents/*_art.tres` → `ninth_opponent_tests` · `hit_art_tests`), TestChunks D 86행 끝 `'ambient_motion_tests'`. `tests/run_tests.gd` 68행 `"res://tests/ambient_motion_tests.gd",`. `check.ps1` 124 · 521행: `*_art.tres`는 그 상대의 찍기만 고른다.
  - `tests/run_opponent_shots.ps1`(인자 `-Shots` · `-Sil` · `-Opponent`): `-Sil`은 실루엣 28장(칼 팔 묶음 파랑 · 머리 빨강 · 몸 회색, 고리 · 글자 · 칠 없음) — `sil-idle-mid` · `sil-<key>-tell25-mid` · `sil-complacent-mid`가 든다(`opponent_shots.gd` 230~245행).

## 목표와 범위

**확인할 결과**
1. 잠기지 않은 실행(`play.ps1`)의 결투 · 연습에서 열넷이 대기와 방심 동안 숨 쉰다 — 어깨가 조금 오르내리고 고개 · 팔 · 칼이 그만큼 따라 움직인다(몸 기울기 0). 상대마다 박자가 조금씩 다르다.
2. 예비 동작이 시작되면 숨은 첫 `tell_in`(진행 0~0.2) 안에 섞여 사라지고, 그 뒤(멈칫 · 휘두름 · 타격) · 회수 · 무너짐 · 붙들기의 포즈는 **숨을 끈 것과 같다**. 넘어가는 순간 튐이 없다.
3. 잠긴 실행(헤드리스 · 테스트 · 모든 찍기 · 봇)과 "움직임 멈춤"에서는 숨 0 — 상대 · 패턴 · 반격 · 멧돼지 · UI 찍기 · 골든 SAME.
4. 판 S-G9를 열 준비: 숨이 예비 동작처럼 보일 공산이 큰 상대 둘(작업 0)과 녹화 · 고정 위상 장.

**범위 밖**: 손님 · 방(G08 · G08b · G10), 무대 층(G11~), 내 손 · 칼의 흔들림, 무너짐의 헐떡임(로드맵 G13의 BACKLOG 후보), 판 S-G8의 답을 옮기는 일(G10).

## 설계 결정

- **7425 범위와 나눔**: 로드맵 G09 그대로. 고치는 기존 코드 · 도구 파일은 일곱(`opponent_view.gd` · `duel_scene.gd` · `opponent_art.gd` · `ambient_motion_data.gd` · `run_tests.gd` · `impact.psd1` · `run_motion_reel.ps1`) + 데이터(`ambient_motion.tres` · `*_art.tres` 열넷) — "아홉 넘으면 a로 나눔"에 안 걸려 나누지 않는다. 공용은 안 합친다(머리). 커밋 넷(C1 숨의 몸 / C2 상대마다의 박자 / C3 녹화 도구 / C4 문서 · `-Full`) + 작업 0 · V4 · V5(커밋 없음).
- **7426 `OpponentIdle`**(새 `scripts/duel/opponent_idle.gd`, `class_name OpponentIdle extends RefCounted`) — 한 판의 숨 값 묶음과 파형:
  - 칸: `period` · `shoulder_dy` · `head_deg` · `sword_deg` · `arm_deg`(float).
  - `static func make(art: OpponentArt, data: AmbientMotionData) -> OpponentIdle`: `data`가 null이면 null. `scale = art.idle_breath_scale if art != null else 1.0`, `scale <= 0`이면 null. `period = art.idle_breath_period if art != null and art.idle_breath_period > 0 else data.opp_breath_period`. 진폭 넷 = `data`의 값 × `scale`.
  - `static func for_duel(art: OpponentArt) -> OpponentIdle`: `AmbientMotion.on()`이 거짓이면 null, 아니면 `make(art, AmbientMotion.data())`.
  - `static func delta(idle: OpponentIdle, t: float) -> PoseData`: `w = AmbientMotion.breath(t, idle.period)`, 새 `PoseData`에 `shoulder = (0, −shoulder_dy · w)`(화면 위로 — 숨을 들이쉼), `head_deg · w`, `sword_deg · w`, `arm_deg · w`, `lean_deg` 0. 받은 것은 고치지 않는다.
  - 뇌 · 코어를 모른다(소스에 `brain` · `DuelCore` · `core.` 0). `TIME` · `get_ticks` · `create_tween` · `set_loops` · `Particles` 0(7402와 같은 금지 — T868 [소스]).
- **7427 데이터 칸**: `AmbientMotionData` 끝에 `@export_group("상대 숨")` — `opp_breath_period` 3.6초 · `opp_breath_shoulder_dy` 1.5(파츠 단위) · `opp_breath_head_deg` 0.6 · `opp_breath_sword_deg` 0.5 · `opp_breath_arm_deg` 0.5. 상한(T869 [데이터], 로드맵 135행): 주기 3.2~4.0, |어깨| ≤ 2.0, |고개| ≤ 1.0, |칼| ≤ 1.5, |팔| ≤ 1.0. 칼을 상한(1.5)보다 낮게 두는 까닭: 칼 각 1°가 칼끝을 교전에서 약 4~5px 옮겨(칼 길이 ≈ 300 파츠 단위 × 0.85 — 어림) 로드맵의 "교전 칼끝 4px 안팎"을 혼자 넘는다. `OpponentArt` 끝(41행 `sword_at` 뒤)에 `@export_group("대기 숨")` — `idle_breath_period := 0.0`(0이면 공용 주기) · `idle_breath_scale := 1.0`(0이면 숨 없음). 상한: 주기 0 또는 3.2~4.0, 배율 0~1(공용 상한을 넘겨 키울 수 없음). **로드맵의 "칸 하나(`idle_breath`)"와 다름** — 하위 자원 하나 대신 수 둘: 새 Resource 클래스 · 하위 자원 열넷이 안 생기고, 처음 값이면 `.tres`에 줄이 안 적히며, 판 S-G9의 "나"(그 상대만 반으로 — G09b)가 배율 한 줄로 끝난다. 되돌리기 쉬움(칸 둘, 데이터 열넷 줄).
- **7428 뷰의 자리**(`opponent_view.gd`): 칸 `var idle_motion: OpponentIdle`(115행 `_clock` 뒤, null이면 숨 없음). `_pose_for`의 **붙들기 블록(839~843행) 뒤 · 섞기(845행) 앞**에 세 줄 — `brain.state == IDLE`이고 `idle_motion != null`이고 `AmbientMotion.on()`이면 `target = OpponentMotion.add(target, OpponentIdle.delta(idle_motion, _clock), 1.0)`. 자리의 까닭: ① 펴기(835~837행)는 숨 없는 목표로 편다 ② 붙들기 동안은 일찍 돌아가 숨이 안 든다 ③ 무너짐은 상태 조건으로 빠진다 ④ 예비 동작 · 회수는 그 앞에서 돌아가 이 줄에 안 닿는다. 숨이 든 목표는 섞기를 거쳐 `_pose`가 되고, 다음 국면의 791행 `_blend_from = _pose`로 넘어가 예비 동작의 첫 `tell_in` 동안 `tell_start`로 섞여 사라진다(7392). 매 갱신 `AmbientMotion.on()`을 보아 판 도중 "움직임 멈춤"이 곧장 먹는다(G08 7406의 `advance`와 같은 꼴). 판 도중 켜는 것은 다음 판부터(7389 — 닫힌 문에서 만들지 않음).
- **7429 판을 열 때**(`duel_scene.gd`): 169행 `setup` 뒤 **한 줄** `_opponent_view.idle_motion = OpponentIdle.for_duel(opponent.art)`. 연습의 "다시"도 `start_duel`을 거쳐 다시 걸린다. `_clock`은 판마다 되감지 않는다 — 판의 첫 갱신은 `setup`이 놓은 숨 없는 `_pose`에서 `return_time`(0.2초) 동안 숨 든 목표로 섞여 들어가므로 튀지 않는다.
- **7430 상대마다의 박자**(처음 값, 판 S-G9 ③이 고친다 — 임시, 데이터 열넷 줄): 01 바르톨로 3.5 · 02 브루노 4.0 · 03 로렌초 3.3 · 04 세라피나 3.8 · 05 아고스티노 3.6 · 06 베아트리체 3.4 · 07 굴리엘모 3.7 · 08 코르넬리아 3.9 · 09 멧돼지 3.2 · 10 바스티아노 3.75 · 11 로산나 3.45 · 12 페루초 3.55 · 13 마르치아 3.65 · 14 우고 3.95(둘이 같은 주기가 없게, 나이 든 · 느긋한 쪽을 길게). 배율은 모두 1.0(줄 안 적음) — C2의 T869 · V5가 걸면 그 상대만 낮춘다(아래 "메인이 대신 고른 것").
- **7431 화면의 상한**(T869 [화면] — 로드맵 완료 기준 ②의 "G09가 처음 값으로 재서 정한다"): 대기 한 주기 동안 세 점(칼끝 `sword_tip_global()` · 손 `Torso/Arm/Hand`의 `global_position` · 머리 `Torso/Head`의 `to_global(art.hat_at)`)이 숨 0의 자리에서 가장 멀리 간 거리 px.
  - 절대 상한: 칼끝 ≤ 5.0 · 손 ≤ 3.0 · 머리 ≤ 3.0(교전 기준), 간격 d마다 × `DISTANCE_SCALE[d] / 0.85`.
  - 비의 상한: 교전의 숨 신호(세 점 가운데 가장 먼 것) ≤ **그 상대의 가장 작은 예비 동작 첫 움직임의 1/4**. 예비 동작 첫 움직임 = 그 상대의 뿌리 공격마다(기본 `attacks`와 `at_tier(i)`의 `attacks` — 같은 자원은 한 번) 숨 없는 대기에서 진행 `tell_in`의 포즈(= `tell_start`)로 간 세 점의 가장 먼 거리. 사슬 · 휩쓸기의 뒷걸음은 대기에서 시작하지 않아 뺀다.
- **7432 테스트**: T868~T870 한 파일 `tests/opponent_breath_tests.gd`(조각 D) + 재기 도우미 `tests/breath_measure.gd`(T869와 녹화 도구가 함께 씀). 아래 "완료 기준" 표.
- **7433 녹화 도구의 덧칸**: 새 `tests/motion_reel_duel.gd` · `.tscn`(카운터 도구 `motion_reel.gd`는 안 고침 — 장면을 세우는 길이 달라 한 파일에 섞지 않는다), `run_motion_reel.ps1`이 `-Scene duel|duel-tell`일 때 그 씬을 띄운다. 결투 씬 대신 **상대 뷰만**(`opponent_view.tscn` + `States`) 세운다 — 뇌가 돌지 않아 장 · 녹화가 정해진 차례로 같다. 모드:
  - `phase`(`duel`): 상대마다 교전 · 대기 정착에서 `_clock`을 `k · period / 4`(k = 0~3)로 놓고 `update_view(core, NOW, 0.0)` → `phase-duel-<NN>-<k>.png`, 그리고 숨 없이 그 상대의 가장 작은 예비 동작 첫 움직임(7431)의 진행 `tell_in` 장 `phase-duel-<NN>-tell.png`. 줄 `phase,duel-<NN>,<k|tell>,<t 또는 공격 이름>,<칼끝 x,y>,<손 x,y>,<머리 x,y>,<파일>`.
  - `reel`(`duel`): 상대를 차례로 `--seconds`(처음 8)초씩 대기, 한 파일 `reel-duel.<Ext>`. 왼쪽 위에 "NN 이름" 글(도구만). 줄 `reel,duel-<NN>,<프레임>`.
  - `reel`(`duel-tell`): 세 넘어감 — 바르톨로 찌르기(`direction == CENTER` · `not is_big` · `not dive` · `chain` 빔인 첫 것 — `hit_art_tests._thrust_of`의 꼴) · 바르톨로 큰 베기(`is_big` · `chain` 빔인 첫 것) · 멧돼지 돌진(`attack_name == "돌진"`). 넘어감마다 대기 2초 → 예비 동작 진행 0~1 → 0.5초 멈춤, 숨 켬 한 번 · 숨 끔(`idle_motion = null`) 한 번을 같은 표시 시각의 차례로. 예비 동작이 숨의 꼭대기에서 시작하게 켬 차례의 처음 `_clock`을 `1.5 · period − 2.0`으로 놓는다(가장 나쁜 때). 프레임마다 칼끝을 적어 두고 줄 `cmp,duel-tell,<NN>,<공격 이름>,<tell_in 안 |켬 − 끔| 최대 px>,<tell_in 뒤 |켬 − 끔| 최대 px>,<그 상대의 숨 칼끝 최대 px>`.
  - `probe`(`duel`): 창(movie 아님)에서 바르톨로 대기 `seconds`초 켬 → `Settings.motion_on = false`로 멈춤 구간, 줄 꼴은 G08의 `probe,<장면>,on|off,<프레임>,<평균 ms>,<가장 긴 ms>,<process ms>` 그대로. 기록만(판정 없음 — G13이 견줌).
  - 도구는 `Settings.detach_for_run()` 뒤 `motion_on = true`를 칸에 넣고(저장 안 함) `AmbientMotion.force_unlocked = true`, 끝에(실패해도) 되돌린다(7409와 같음).
- **7434 확인**: 커밋마다 `check.ps1`(메인). 창의 화소는 앞 · 뒤 커밋을 같은 때 이어 찍은 `duel-` 조각 해시(verifier, G08-1), 녹화 · 위상 장 · `cmp` · probe는 verifier가 한 차례에, 눈 판정은 그림 준비 sonnet 에이전트, 손맛과 창의 떨림은 판 S-G9의 사용자 눈(로드맵 지시 — playtester를 넣지 않는다). 계획 끝은 G09 → G10으로 번호가 바뀌니 **`-Full`을 C4 커밋 앞에**.
- **7435 판 S-G9의 상대 둘**: 작업 0이 고른다(아래 0b · 0c) — C4가 적는다.
- 7436 · 7437: 실행 중 달라진 것 · 기록(V4 숫자 · 배율을 낮춘 상대 · probe 줄) — C4가 쓴다. 7438 · 7439 남김.

## 작업 목록

구현자(Sonnet)는 아래 "읽을 범위"만 읽는다. `opponent_view.gd`는 30KB가 넘으니 Grep(`^var _clock` · `func _pose_for` · `shift = maxf\(_hold_end`)로 자리를 찾고 그 범위만 읽는다. 새 이름(`OpponentIdle` · `idle_motion` · `idle_breath_` · `opp_breath_` · `BreathMeasure` · `breath_measure` · `opponent_breath_tests` · `motion_reel_duel`)은 쓰기 전에 Grep으로 겹침이 0인지 본다. Edit로만 고치고 고친 뒤 다시 읽지 않는다. 범위 밖에서 걸리는 것은 고치지 말고 보고만. 커밋은 각 묶음의 확인이 OK인 뒤 메인이 한다(차례: 0 → C1 → C2 → C3 → V4 · V5 → C4 → 판).

### 작업 0 — 코드 앞

| # | 무엇 | 어떻게 | 완료 확인 |
|---|---|---|---|
| 0a | 번호 · 이름 · 공용 | 메인: 모든 작업 나무의 `docs/DECISIONS.md`에 `^- 74(2[5-9]|3\d)\.` 0, 테스트 `T86[89]` · `T870` 0, 위 새 이름 0(Grep). 공용은 합치지 않는다. 이 계획 파일을 커밋해 그 해시를 "앞"으로 적어 둔다(V4 ①) | 0줄 |
| 0b | 고르기 녹화 — 실루엣(verifier, Godot 차례 한 번) | 메인이 `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-arttools\tests\wait_turn.ps1 -Name arttools -MaxWaitSec 0`을 **백그라운드로** 걸어 "TURN"을 받고 verifier에 넘긴다(끝나면 실패해도 `-Release`). verifier(명령 하나씩, timeout 175000, 출력은 UTF-8 파일): NN = 01 … 14마다 `tests\run_opponent_shots.ps1 -Sil -Shots %TEMP%\bravi-G09\pick\NN -Opponent res://data/opponents/opponent_NN.tres` | 상대마다 종료 0 · `OPPONENT SHOTS OK <n>` 줄 · 폴더에 `sil-idle-mid.png` · `sil-complacent-mid.png` · `sil-*-tell25-mid.png`. 어느 상대가 실패하면 그 줄을 그대로 옮기고 나머지는 이어 감 |
| 0c | 고르기(그림 준비 sonnet 에이전트, 새로 · Godot 없음) | 입력 0b의 폴더 열넷. PowerShell(System.Drawing)로 상대마다: `sil-idle-mid`와 각 `sil-<key>-tell25-mid` · `sil-complacent-mid` 사이에서 **파랑(칼 팔 묶음) · 빨강(머리) 화소의 집합이 달라진 화소 수**와 달라진 파랑의 상자(가로 × 세로). 표 14줄: 상대 · 가장 작은 tell25 차이(수 · 상자 · key) · 방심 차이. 고르기: **A** = 가장 작은 tell25 차이가 열넷 가운데 가장 작은 상대(같으면 상자가 세로로 긴 쪽 — "어깨 · 칼끝의 작은 세로 움직임으로 시작"), **B** = 방심 차이가 가장 작은 상대(A와 같으면 둘째). 그 둘의 실루엣 넉 장(A의 idle · 그 tell25, B의 idle · complacent)만 눈으로 보고 한 줄씩 확인. 저장소에 쓰지 않는다 | 판정 줄: A · B와 까닭 한 줄씩, 표 14줄. 가장 작은 tell25 차이가 열넷의 가운데 값의 1/3 아래인 상대는 "비의 상한(7431) 경고"로 따로 적음 — C2에서 T869가 걸릴 공산. 메인이 7435 초안에 적는다 |

### C1 — 숨의 몸 (틀 · 뷰 · 판 · 테스트)

| # | 대상 | 고칠 것 · 자리 · 읽을 범위 | 완료 확인 |
|---|---|---|---|
| 1 | 새 `scripts/duel/opponent_idle.gd` | 7426 전부. 머리 주석 한 줄(G09 7426 · 7392 — 목표 포즈에 더하는 값, 시계는 뷰의 `_clock`) | T868 [소스] |
| 2 | `scripts/ui/ambient_motion_data.gd`(전부, 55행) · `data/ambient_motion.tres` | 끝에 `@export_group("상대 숨")`과 7427의 칸 다섯(`##` 한 줄은 단위만), `.tres`에 그 값 | T869 [데이터] |
| 3 | `scripts/duel/opponent_art.gd`(전부, 64행) | 41행 `sword_at` 뒤(42행 빈 줄 앞)에 `@export_group("대기 숨")` + `## 0이면 ambient_motion.tres의 상대 주기(G09 7427).` `@export var idle_breath_period := 0.0` + `## 0이면 숨 없음, 1을 넘지 않는다.` `@export var idle_breath_scale := 1.0` | T869 [데이터] |
| 4 | `scripts/duel/opponent_view.gd`(읽을 범위 113~117 · 836~848) | ① 115행 `var _clock := 0.0` 뒤 `var idle_motion: OpponentIdle` 한 줄 ② 843행(`shift = maxf(_hold_end - start, 0.0)`) 뒤 · 844행 주석 앞, 들여쓰기 한 단으로 **세 줄**: 주석 `# 숨은 대기 · 방심의 목표에만(G09 7428) — 예비 동작이 _blend_from으로 받아 tell_in 안에 거둔다.` + `if idle_motion != null and brain.state == DT.OpponentState.IDLE and AmbientMotion.on():` + `target = OpponentMotion.add(target, OpponentIdle.delta(idle_motion, _clock), 1.0)`. 다른 줄 0 | T868 · T870 |
| 5 | `scripts/duel/duel_scene.gd`(읽을 범위 166~172) | 169행 `_opponent_view.setup(opponent, weapon, has_hat)` 뒤 **한 줄** `_opponent_view.idle_motion = OpponentIdle.for_duel(opponent.art)` | T868 [닫힘] · C1 확인의 UI · 걸음 same |
| 6 | 새 `tests/breath_measure.gd`(`extends RefCounted`, static만, `States` preload) | `points(view, art) -> Array[Vector2]`(7431의 세 점, 멧돼지처럼 칼끝이 머리에 있으면 `sword_tip_global`이 그대로 따름), `breath_reach(view, core, opp, idle, distance) -> Array[float]`(세 점의 최대 거리: `setup` → `idle_motion = idle` → `States.put(IDLE, 정착, distance)` → `_clock` 0으로 `update_view(core, NOW, 0.0)`(첫 갱신이 크기를 붙임) → 바탕 점 → i = 1 … ceil(60 · period)마다 `view.set("_clock", i / 60.0)` · `update_view(core, NOW, 0.0)`), `tell_reach(view, core, opp) -> Dictionary`(`{"px": 가장 작은 첫 움직임, "attack": AttackData}` — 7431의 뿌리마다 숨 없이 `setup` → 대기 정착 갱신 → `States.put(TELL, atk, opp.tell_in, ENGAGE)` → 갱신, 세 점의 가장 먼 거리). 뷰의 사적 칸은 `set` · `get`으로만(`hit_art_tests`의 꼴) | T869에서 씀 |
| 7 | 새 `tests/opponent_breath_tests.gd` | T868 · T869 [데이터] · T870(아래 완료 기준 표). 꼴은 `hit_art_tests.gd` 1~53행(`list` · `cleanup` · `_spawn_view`). 문은 `AmbientMotion.force_unlocked = true` + 자동 로드 `Settings.motion_on = true`로 열고 `cleanup`에서 되돌림(`force_unlocked` · `data_path` · `motion_on`). 두 뷰 A(숨 켬) · B(`idle_motion` null)는 한 코어를 함께 읽는다(뷰는 코어를 안 고침). **T868 [시계]는 새 뷰 한 쌍에서 따로 한다**(기술 검토 비차단 — `delta` 0.9 갱신이 `_height_shift` · 뛰어들기의 `_base_*`를 옮겨 [읽는 구간]의 칼끝 0.01px 견줌이 거짓으로 깨진다) | `ALL PASS` |
| 8 | `tests/run_tests.gd` | 68행 `"res://tests/ambient_motion_tests.gd",` **바로 뒤**에 `"res://tests/opponent_breath_tests.gd",` | `check.ps1` 표 검사 통과 |
| 9 | `tests/impact.psd1` | ① TestChunks D 86행 `'ambient_motion_tests'` 뒤에 `'opponent_breath_tests'` ② 51행 `hand-art-data`의 `Tests`에 `'opponent_breath_tests'` ③ Ignore 11행 `'tests/run_motion_reel.ps1',` 뒤에 `'tests/motion_reel_duel.*',`(C3 파일을 미리) ④ `tests/breath_measure.gd`: Grep `opponent_states`로 도우미가 어떻게 다뤄지는지 보고 같은 꼴로(규칙이 없으면 안 더함 — 역색인이 고른다). ASCII만 | 같음 |

**C1 확인**(메인): `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn arttools -Budget 450`(전경, `PARTIAL`이면 같은 명령을 다시. 메모리가 빠듯하면 `$env:BRAVI_CHECK_FG_SEC = '480'` 뒤 `-Budget 300`). `scripts/*`가 FullFast라 `PARTIAL`이 여러 번 나와도 된다. 기대 요약: 테스트 실패 0(T868 · T869 [데이터] · T870 OK, T862~T867 그대로), `load:` 오류 0, UI · 상대 · 패턴 · 걸음 줄 모두 same(문이 잠겨 숨이 안 붙음), 마지막 줄 `CHECK: OK [..]`. 걸리면 멈추고 `fail:` 줄을 보고에.

### C2 — 상대마다의 박자 · 화면의 상한

| # | 대상 | 고칠 것 | 완료 확인 |
|---|---|---|---|
| 10 | `data/opponents/*_art.tres` 열넷 | `[resource]` 절 끝에 `idle_breath_period = <7430의 값>` 한 줄씩. 배율 줄은 안 적음 | T869 [그림 칸] |
| 11 | `tests/opponent_breath_tests.gd` | T869에 [그림 칸](열넷의 칸이 7427 상한 안) · [화면](7431 — 열넷 × 세 간격의 절대 상한, 교전의 비의 상한 + 디자인 검토 비차단: 교전의 숨 신호 ≤ 그 상대의 대기 → 방심 차이(세 점)의 1/4 — `BreathMeasure`로 잰다, 걸리면 비의 상한과 같은 배율 사다리). 실패 글에 상대 번호 · 간격 · 점 · 잰 값 · 상한 · (비면) 그 공격 이름 | `ALL PASS` |

**C2 확인**(메인): C1과 같은 명령. 기대: 테스트 실패 0, 상대 찍기(그림 칸이 바뀐 열넷 — `opponent(...)` 줄) same, 골든 · 걸음 same(`*_art.tres`는 `data_sha` 밖), `CHECK: OK`. **T869 [화면]이 어떤 상대에서 걸리면**(0c의 경고 상대일 공산): 그 상대의 `idle_breath_scale`을 0.75 → 0.5 → 0.25 차례로 넣어(데이터 한 줄, 숨이 통과하는 가장 큰 값) 다시 돌린다. 0.25에서도 걸리면 0(숨 없음)으로 두고 BACKLOG `G09-n`. 절대 상한이 **여러 상대에서** 걸리면 공용 값을 낮춘다(`opp_breath_sword_deg` 0.5 → 0.3, 그다음 `opp_breath_shoulder_dy` 1.5 → 1.0). 고친 것은 7436에.

### C3 — 녹화 도구의 결투 장면

| # | 대상 | 고칠 것 | 완료 확인 |
|---|---|---|---|
| 12 | 새 `tests/motion_reel_duel.gd` + `tests/motion_reel_duel.tscn`(Node 하나에 이 스크립트) | 7433 전부. 인자(`OS.get_cmdline_user_args()`): `--mode=phase|reel|probe`, `--scene=duel|duel-tell`, `--opponents=01,02,…`(처음 열넷 — `duel`만), `--out=`, `--seconds=`(reel 8 · probe 10), `--fps=`. 바탕은 1280×720 `ColorRect`(0.5, 0.48, 0.45), 뷰는 `opponent_view.tscn`(anchor (640, 446.4) — 결투 씬의 `size.y × 0.62`), 코어는 `States.make_core(false, <경로>)`, 칼은 `States.WEAPON_PATH`. 점 · 첫 움직임은 `BreathMeasure`로(T869와 같은 셈). reel의 프레임마다 `update_view(core, t, 1 / fps)`, 대기 표시 시각은 상태 안(`state_end` = `NOW + 10`)에 머물게. `phase`는 장마다 두 프레임 기다려 저장. 끝은 `QuietExit.finish`, 그 앞에 `force_unlocked = false` · 설정 칸 되돌림 | 아래 V4 |
| 13 | `tests/run_motion_reel.ps1`(전부) | `-Scene`에 `duel` · `duel-tell`(그때 `res://tests/motion_reel_duel.tscn`을 띄움, `all`은 지금처럼 카운터 둘만), 새 인자 `-Opponents`(쉼표 목록 — `--opponents=`로 넘김). 머리 주석에 둘. 판정: phase는 고른 상대마다 PNG 다섯 · `phase,duel-` 줄 다섯, reel `duel`은 `reel,duel-NN,` 줄마다 프레임 = 초 × fps(±1) · 파일 크기 > 0, reel `duel-tell`은 `cmp,` 줄 셋이고 줄마다 **tell_in 뒤 ≤ 0.01px** · **tell_in 안 ≤ 숨 칼끝 최대 + 0.5px**, probe는 줄 둘. `RESULT: OK (...)` / `RESULT: FAIL (...)`. ASCII만 | 같음 |

C3는 Ignore 파일뿐이라 `check.ps1`이 고르지 않는다(기대 `select: nothing to run`) — 확인은 V4.

### V4 — 창 해시 · 위상 장 · 녹화 · 넘어감 · probe (verifier, Godot 차례 한 번, C3 커밋 뒤)

메인이 0b와 같이 차례를 받아 넘긴다(끝나면 실패해도 `-Release`). **작업 나무에 커밋 안 된 변경이 없어야 하고, verifier가 도는 동안 메인은 이 나무를 고치지 않는다.** 앞 = 0a에서 적은 계획 커밋, 뒤 = C3 커밋(`tools-art`). 명령 하나씩, timeout 175000, 출력은 UTF-8 파일.

| # | 무엇 | 명령 | 기대 |
|---|---|---|---|
| ① | 창 해시 `duel-` — 앞 · 뒤를 이어 찍기(G08-1) | `git checkout --detach <앞>` → `tests\run_ui_shots.ps1 -Shots %TEMP%\bravi-G09\A\duel -Filter duel-` → `git checkout tools-art` → `tests\run_ui_shots.ps1 -Shots %TEMP%\bravi-G09\B\duel -Filter duel- -Baseline %TEMP%\bravi-G09\A\duel`. 끝에 `git status`가 깨끗하고 가지가 `tools-art`인지(실패해도 `git checkout tools-art`부터) | `RESULT: OK` 둘, `HASH SAME n DIFF 0 NEW 0 GONE 0` |
| ①' | DIFF가 있을 때만 — 흔들림 가르기 | 앞으로 한 번 더(`A2`), `-CompareOnly -Baseline A\duel -Shots A2\duel` | A · A2에서도 DIFF = 흔들림(이름만 보고), A · A2 SAME인데 A · B DIFF = **진짜** → 메인이 멈춤(잠긴 찍기에 숨이 샌 것 — 7428 · 7429의 문을 본다) |
| ② | 위상 장 | `tests\run_motion_reel.ps1 -Mode phase -Scene duel -Out %TEMP%\bravi-G09\phase`(175초를 넘으면 `-Opponents 01,02,03,04,05,06,07` · `08,09,10,11,12,13,14`로 둘) | `RESULT: OK`, PNG 70 · `phase,duel-` 줄 70 |
| ③ | 대기 녹화 8초 × 열넷 | `-Mode reel -Scene duel -Out %TEMP%\bravi-G09\reel`(넘으면 ②처럼 둘 — 파일 이름이 겹치지 않게 `-Out`을 `reel-a` · `reel-b`로) | `RESULT: OK`, `reel,duel-NN,` 줄 열넷, 파일 크기 |
| ④ | 넘어감 셋 | `-Mode reel -Scene duel-tell -Out %TEMP%\bravi-G09\reel` | `RESULT: OK`, `cmp,` 줄 셋을 그대로 옮김 |
| ⑤ | probe | `-Mode probe -Scene duel -Out %TEMP%\bravi-G09\probe` | `probe,duel,on|off,…` 줄 둘을 그대로 옮김(기록만) |

### V5 — 눈 판정(그림 준비 sonnet 에이전트, 새로 · Godot 없음)

입력: V4 ②의 `phase-duel-NN-0~3.png` · `phase-duel-NN-tell.png`(열넷). 에이전트가 상대마다 상대 둘레(x 340~940 · y 100~720)를 잘라 다섯 장을 가로로 붙인 띠 한 장(스크래치패드)을 만들고 띠 열넷만 본다. 녹화 파일은 보지 않는다. 볼 것: ⓐ 숨의 꼭대기(k = 2)를 0번과 견줄 때 예비 동작의 꼴(가로 선 · 사선 · 세로 — 바이블 15절)로 읽히는가, 같은 띠의 `tell` 장(그 상대의 가장 작은 예비 동작 첫 움직임)과 견줘 몫이 작은가 ⓑ 멧돼지(09)의 숨이 돌진의 시작처럼 보이는가 ⓒ 어깨가 오를 때 팔과 몸통 사이에 틈 · 겹침이 보이는가 ⓓ 0번 장이 숨 없는 대기 그대로인가(어깨 · 칼이 다른 상대 장과 같은 꼴). 판정 줄만 받는다.
기대: ⓐ 아니오 · 작다 · ⓑ 아니오 · ⓒ 아니오 · ⓓ 예. ⓐ · ⓑ에서 "예"인 상대는 그 상대의 `idle_breath_scale`을 0.5로(데이터 한 줄) 고쳐 그 상대만 ②를 다시. ⓒ가 "예"면 공용 `opp_breath_shoulder_dy`를 1.0으로 고쳐 ②를 다시. 고친 것은 C1 · C2와 같은 `check.ps1`을 다시 돌려 커밋(C2b — 데이터만)하고 7436에.

### C4 — 문서 · `-Full` · 판

| # | 대상 | 할 것 | 완료 확인 |
|---|---|---|---|
| 14 | `-Full`(메인, G09 → G10으로 번호가 바뀜) | `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn arttools -Budget 450 -Full`(`PARTIAL`이면 같은 명령을 다시) | 마지막 줄 `CHECK: OK [..]`, 테스트 실패 0, UI · 상대 · 패턴 · 걸음 · 골든 same |
| 15 | `docs/DECISIONS.md` | 7425~7437 한 줄씩(7435 고른 상대 둘 · 7436 실행 중 달라진 것과 낮춘 배율 · 7437 V4의 `cmp` · probe 숫자). 공용과 겹치는 문서라 끝에 더하기만 | — |
| 16 | `docs/BACKLOG.md` | 새 거리 `G09-n`(있으면 — 숨 0으로 둔 상대, 판 도중 켜기는 다음 판부터, 걸린 흔들림 장) | — |
| 17 | `docs/PROGRESS.md` 끝 · `docs/HANDOFF.md` G 문단(앞 문단은 `docs/HANDOFF_HISTORY.md` 머리로) · `docs/HANDOFF_BOARDS.md`(판 S-G9 — 아래 물음 · 기본값 · 고른 상대 둘 · 녹화 경로 · 답을 기다림) | "다음은 G10(판 S-G8의 답을 옮김), 판 S-G9 열림" | — |
| 18 | 보고서 `docs/reports/G09-opponent-breath.md` | CLAUDE.md 10장 꼴. 4번에 판 S-G9 | — |

**C4 확인**: 14가 OK인 뒤 커밋. 끝에 메인이 `git diff --stat dfcfe13..HEAD`로 판정 · 뇌 · 의뢰 · 일정 · 날 목록 · 장 · 골든 · `opponent_NN.tres` · `scripts/ui/client_motion.gd` · `scripts/commission/counter.gd` 0줄을 본다.

## 판 S-G9 — 상대의 숨 (C4 커밋 뒤, 메인이 연다)

사용자가 `play.ps1` → 연습 화면에서 **[A]로 1판 · [B]로 1판**(7435 — 작업 0이 고른 둘), 남으면 아무 상대 1판(설정의 "움직임"은 켬 — 처음 값). 메인은 V4 ③의 `reel-duel.<Ext>`과 ④의 넘어감 녹화를 `start`로 같이 띄운다(장을 Read하지 않는다).

| # | 물음 | 답 | 기본 | 답에 따라 |
|---|---|---|---|---|
| ① | 숨이 예비 동작이 오는 것처럼 보인 적 | 가 없다 / 나 있었다(누구 · 언제) | **가** | 나: G09b — 그 상대의 `idle_breath_scale`을 반으로(데이터 한 줄) |
| ② | 세기 | 가 이대로 / 나 작게 / 다 크게 | **가** | 나 · 다: G10이 공용 진폭 넷을 0.6배 · 1.3배로(상한 안 — 다는 7427 상한에 닿으면 거기까지) |
| ③ | 상대마다 다른 박자 | 가 이대로 / 나 모두 같게 | **가** | 나: G10이 `*_art.tres`의 주기 줄 열넷을 지움(공용 3.6) |

## 완료 기준 (로드맵 G09 ①~⑥, 테스트 번호에 이음)

| | 로드맵의 기준 | 이 계획에서 지키는 것 | 담당 |
|---|---|---|---|
| ① | 숨을 켠 뷰와 끈 뷰에서 예비 동작의 `tell_in` 이후 · 회수 · 무너짐 · 붙들기의 포즈가 같고, 예비 동작 중 `_clock`을 바꿔도 포즈가 같다(T868 — 열넷 × 공격마다) | **T868**: 열넷 × 뿌리 공격마다(7431의 목록), 교전, 두 뷰 A · B에 같은 차례로 — `setup` → 둘 다 `_clock`을 `0.5 · period`(A의 주기)로 → 대기 정착 갱신(`NOW`, 숨 꼭대기) → `States.put(TELL, atk, 0, ENGAGE)` 뒤 진행 p ∈ {0, tell_in/2, tell_in + 0.001, 0.4, hold_end, 0.8, 1.0}마다 `update_view(core, state_start + p · tell_duration, 0.0)`. **[이음]** A의 p = 0 포즈 == A의 바로 앞 대기 `_pose`(다섯 칸 1e-4 — 튐 0). **[읽는 구간]** p ≥ tell_in + 0.001에서 A · B의 `_pose` 다섯 칸 1e-4 · `sword_tip_global()` 0.01px 안 같음. **[시계]** 같은 p에서 A를 `delta` 0과 0.9로 두 번 갱신해도 포즈 같음. **[회수]** `put(RECOVERY, atk, 0.5)` 같음. **[무너짐]** 숨 꼭대기 대기에서 `put(STAGGER, 정착)` 첫 갱신부터 같음. **[붙들기]** p = 1 갱신 뒤 `to_idle(core, state_end, state_end + 0.05)` 같음(붙들기 포즈), `state_end + 0.10 + return_time` 뒤 1/60씩 60걸음 안에 A · B의 어깨 차 > 0.1인 걸음이 있음(숨이 돌아옴). **[방심]** `put(COMPLACENT)`에서 `_clock` 꼭대기면 A ≠ B. **[닫힘]** 잠긴 실행(`force_unlocked` 거짓)에서 A에 `idle_motion`을 걸어도 대기 A == B, `OpponentIdle.for_duel(art)` null. 열린 문 + `motion_on` 거짓도 같음. `data_path`를 없는 경로로 → `for_duel` null. `idle_breath_scale` 0 사본 → `make` null. **[소스]** `opponent_idle.gd`에 `TIME` · `get_ticks` · `create_tween` · `set_loops` · `Particles` · `brain` · `DuelCore` 0, `opponent_view.gd`에 `OpponentIdle.delta(idle_motion, _clock)`이 꼭 한 번 | 메인(check) |
| ② | 열넷 × 세 간격에서 대기 한 주기 동안 손 · 칼끝 · 머리의 최대 화면 이동 px 표, 상한 안(T869) | **T869**: [데이터](C1) 공용 칸 다섯이 7427 상한 안. [그림 칸](C2) 열넷의 칸이 상한 안. [화면](C2) `BreathMeasure.breath_reach`로 열넷 × 세 간격의 세 점이 7431 절대 상한 안, 교전의 숨 신호 ≤ `tell_reach` × 1/4. 표는 V4 ②의 `phase,` 줄이 창에서 다시 냄 | 메인(check) · verifier |
| ③ | 숨을 켜도 상태 글자 · 귀띔 · 고리 · 표시의 자리 · 색이 같다(T870) | **T870**: 열넷, 교전, A · B에 같은 차례로(숨 꼭대기에서) 대기 · 방심 · 예비 동작 p = tell_in/2(포즈가 아직 다른 때) · p = 0.5 · 회수 0.5 · 무너짐마다: `StateLabel` · `StateHint`의 글 · `global_position` · `visible`, `Ring`의 `global_position` · `visible`, `_marks`, 부위마다 재질의 `tint_color` · `tint_amount`, `_shown_groups` · `_plain_arm_visible`, 머리 텍스처 — 모두 같음 | 메인(check) |
| ④ | 박자는 뇌와 무관 — `_clock`만 읽고 예비 동작의 시작이 박자를 되감지 않는다 | T868 [소스] · [시계] + 코드 검토(7426 · 7428 — `_clock`은 476행에서만 쌓임) | 검토 · 메인 |
| ⑤ | 상대 · 패턴 · 반격 · 멧돼지 찍기 SAME(잠김), 테스트 PASS, `event_digest` 0줄 | C1 · C2 확인 줄, C4의 `-Full`, V4 ① | 메인 · verifier |
| ⑥ | 녹화: 열넷의 대기 8초 + 넘어감 셋, 1차 눈 판정은 sonnet이 고정 위상 장으로 | V4 ②~④ · V5. 창의 떨림은 판 S-G9의 사용자 눈(7434 — 로드맵의 playtester 대신, G08b와 같음) | verifier · sonnet · 사용자 |

## 위험

- **원칙 4 — 숨이 예비 동작처럼 읽힘**: 진폭 상한(7427) · 화면의 비의 상한(7431, T869) · 예비 동작 중 0(T868) · V5 · 판 S-G9 ①로 막는다. 걸린 상대만 배율로 줄인다(C2 · V5 · G09b).
- **넘어감의 첫 `tell_in`이 숨만큼 다르다**: 로드맵 7392가 받아들인 것(첫 `tell_in`의 출발은 지금도 앞 포즈에 따라 다름). 차이는 숨의 크기 안 — V4 ④ `cmp`의 "tell_in 안 ≤ 숨 칼끝 최대 + 0.5px"가 잰다.
- **`hold_curve`가 거짓인 사본**(`CurveCheck`의 확인 모드 등): `tell_pose`가 `from`을 안 읽어 예비 동작의 첫 프레임에 숨만큼(≤ 칼끝 5px) 건너뛴다. 실제 데이터에는 거짓이 없고 그 모드는 개발 확인용 — BACKLOG에만.
- **판 도중 "움직임 멈춤"**: 멈춤 화면에서 돌아온 첫 프레임에 숨만큼 제자리로 돈다(≤ 칼끝 5px, 대기 중). 판 도중 켜기는 다음 판부터(7428 · 7429) — G13의 T874가 이 꼴을 그대로 볼 수 있게 7436에 적는다.
- **멧돼지**: 칼끝이 머리(엄니)에 있어 고개 각이 곧 칼끝이다 — T869가 `sword_tip_global`로 그대로 재고, V5 ⓑ가 따로 본다.
- **어깨와 몸통 사이의 틈**: 어깨 옮김은 팔만 움직인다 — V5 ⓒ.
- **0b의 실루엣이 어느 상대에서 실패**: 그 상대는 0c 표에서 빠지고 C2의 T869가 대신 잰다(고르기는 나머지에서).
- **확인이 꺼짐**: `PARTIAL`이면 같은 명령을 다시. verifier 명령은 175초 안으로 쪼갠다(V4 ② · ③).
- **공용과 합칠 때**: `opponent_view.gd`의 `_pose_for`는 규칙 갈래(R09e의 꾸밈 동작)가 고치는 자리와 가깝다 — 줄은 붙들기 블록 뒤 한 덩이뿐. 합친 나무에서 T868 · 상대 찍기 SAME을 다시 본다(로드맵 203행). `opponent_art.gd`는 G06b와 겹칠 수 있어 무리를 파일 끝 칸 뒤에 둔다.

## 메인이 대신 고른 것

- 공용을 합치지 않음(G08 머리의 결정 그대로).
- 나누지 않음(G09a 없음 — 고치는 기존 코드 · 도구 파일 일곱).
- 그림 칸을 하위 자원 하나 대신 수 둘로(7427 — 로드맵과 다름, 까닭 · 되돌리기 그 줄).
- 칼 각의 처음 값을 상한보다 낮게(0.5° — 7427).
- 화면의 상한을 절대값과 "가장 작은 예비 동작 첫 움직임의 1/4" 둘로(7431). 걸린 상대는 배율 0.75 → 0.5 → 0.25 → 0 차례(C2), V5에서 걸린 상대는 0.5.
- 녹화 도구를 결투 씬 대신 상대 뷰만으로, 새 파일로(7433). 고르기는 실루엣 장의 화소 차이로(0b · 0c — 칠 · 고리 · 글자가 없는 장).
- 판 도중 켜기는 다음 판부터, 끄기는 곧장(7428).
- playtester 없음 — 창의 떨림은 판 S-G9의 사용자 눈(G08b 7422와 같음).

## 사용자 결정 필요

없음. (판 S-G9는 C4 뒤에 연다. 답이 "나"인 물음만 G09b · G10이 옮긴다.)
