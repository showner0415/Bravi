# 계획 G08: 움직임의 틀 + 카운터 손님의 몸짓 (숨 · 서기 · 까딱임 · 짝의 숨)

- 버전: **v1** (2026-12-12)
- 개발 단계: CLAUDE.md 9장 — 끝난 4단계(아트)의 덧그림, 그림 곁 갈래 G(결정 7300 · 7308)의 로드맵 `G07-animation-roadmap.md` v1.1의 첫 계획. 어느 단계로도 넘어가지 않는다. 판정 · 뇌 · 의뢰 · 일정 · 날 목록 · `opponent_NN.tres` · `stage_data.gd` · 골든 **0줄**, 이미지 생성 **0장**.
- 작업 트리: `C:\godot\bravi-arttools`, 가지 `tools-art`(머리 `a497700`). **모든 경로는 이 나무 기준.** 차례표 이름 `arttools`. 믿는 바탕 트리 `7c6cfc1`(`-Full` OK, 그 뒤 커밋은 문서뿐). 작업 폴더 `%TEMP%\bravi-G08\`(저장소 밖).
- 번호: 결정 **7400~7414**, 테스트 **T862~T865**(메인이 공용 `stage6-content` 2c67248과 모든 작업 나무에서 `^- 7[4-5]\d\d\.` · `T86x · T87x` · `S-G\d` 0을 확인함). 판은 열지 않는다(G08b 뒤 S-G8에 묶음).
- 검토: tech 하나(로드맵 표 — 판정 · 일정 · 글이 안 걸림).
- 공용과의 관계: **이 계획은 공용 `stage6-content`를 합치지 않는다**(38커밋 앞, 충돌 열 — 문서 여섯 + `docs/rules/duel.md` · `day-and-reputation.md` · `tests/impact.psd1` · `tests/run_tests.gd` · `tests/score_script_tests.gd`). 로드맵 위험 절의 "G08 작업 0에서 공용을 먼저 받는다"는 이 계획에서 하지 않고, 겹치는 파일에는 나중 합침에서 덜 부딪히는 자리에만 줄을 더한다(작업 표 "자리").

## 근거

- 로드맵 `docs/plans/G07-animation-roadmap.md` v1.1: 2절 "공통 틀" 1~7(전부 이 계획의 몫), 4절 G08(할 것 · 처음 값 · 완료 기준 ①~⑧), "닿는 파일" 표(줄 수 상한), "확인", "번호 구간". 결정 7386~7397(`docs/DECISIONS.md` 4896행, 한 줄에 묶임).
- 코드의 사실(2026-12-12, 이 나무에서 읽음 — 구현자는 아래 범위만 읽는다):
  - `scripts/settings.gd`(500행): 읽기 갈래의 꼴 — 칸 `dialogue_all_at_once` · `_write_reading` 62~65행, `normalize` 88~113행(112행 `out["reading"] = clean_reading(...)`), `clean_reading` 116~120행, `_load` 195~216행(214~215행), `set_dialogue_all_at_once` 364~372행, `detach_for_run` 442~453행, `save` 457~499행(488~493행 읽기 블록). `window_locked` 45 · 70행 — 헤드리스 또는 명령 줄의 `res://tests/`, `detach_for_run`도 참으로 놓는다.
  - `scripts/ui/settings_screen.gd`: `PANEL_RECT` (240, 110, 800, 480) 27행(바닥 590), `_build_display` 383~460행(글 흐름 줄 421~433행, 그 뒤 434행 `DisplayNow`), `_build_reading` 463~484행(478~480행 `ReadingHint`), `_on_settings_changed` 529~535행. **설정 화면에는 넘침을 재는 `fit` 줄이 없다** — `run_ui_shots.ps1`의 `fit` 줄(155~164행)은 연습 화면(`TrialGrid`)만 본다. `settings-display`는 `wearhit` 0 판정(204 · 207~211행)을 받는다.
  - `scripts/commission/counter.gd`: 짝 207~217행(`add_child(behind)` 217행), 손님 219~228행(`add_child(client)` 224행, 미끄러짐 트윈 225~227행), `_flow_dialogue` 516~520행(사연 흐름은 늘 이 함수로 붙는다 — 334 · 474 · 498행). 그림 노드 `Portrait`를 이름으로 부르는 코드는 `day_ui.gd` 253행뿐(Grep).
  - `scripts/day_ui.gd`: `CLIENT_POS` (120, 164) 28행, `CLIENT_ART_RECT` (−40, −44, 300, 450) 30행, `COUNTER_FRONT_Y` 540 41행 → 그림 안에서 카운터에 가리는 줄은 UV y = (540 − 120) / 450 ≈ 0.93. `make_client` 246~283행(그림이 있으면 자식 둘 — `Portrait` · 이름 글).
  - `scripts/ui/text_flow.gd`: 신호 27~30행. 즉시(자수 0)는 `flow_started` 없이 `shown_at_once`만 낸다(58~80행).
  - `tests/ui_shots.gd` `_settled` 2545~2555행(도는 트윈 · `Client.position`), `tests/client_shots.gd`(창 찍기 26장, `portrait,` 줄 — `Settings`를 떼지 않는다, 48~100행), `tests/run_client_shots.ps1`(가져오기 두 번 · 판정 꼴 — 새 도구의 본보기).
  - 테스트 본보기: `tests/display_tests.gd` 190~205행(`_layout_now` · `_open_screen` — 러너는 프레임 없이 돈다), `tests/counter_pages_tests.gd` 448~510행(T604 — 설정 갈래 테스트의 꼴), `tests/counter_art_tests.gd` 86~97행(`_spawn_screen` · `_day_with`).
  - 짝 의뢰: `data/commissions/variants/pair_hatter.tres`(베아트리체, 짝 `pair_baker.tres` 굴리엘모 — 둘 다 그림 있음). 피포: `data/commissions/chains/carnival_1.tres`.
  - `tests/impact.psd1`: Ignore 11행(`'tests/client_shots.*', 'tests/run_client_shots.ps1'`), FullFast 30행(`'data/hit_feel.tres', 'data/swing_motion.tres'`), TestChunks D 86행 끝 `'hit_art_tests'`(G06의 T860 · T861). `tests/run_tests.gd` TEST_FILES 67행 `"res://tests/hit_art_tests.gd",`. `check.ps1` 19행(Q02f D1): 늘 하던 꼴의 `run_tests.gd` · `impact.psd1` 고침은 그것이 가리키는 것만 고른다(`tool-diff`).
  - Godot 4.7.2(`project.godot` 15행 `"4.7"`).

## 목표와 범위

**확인할 결과**
1. 잠긴 실행(헤드리스 · `res://tests/` · 모든 찍기 · 스모크 · 봇)과 "움직임 멈춤"에서는 **아무것도 안 붙고** 화소가 지금과 같다 — UI · 손님 · 상대 · 패턴 · 반격 찍기 SAME, 바뀌는 장은 새 줄이 든 설정 장 하나.
2. 잠기지 않은 실행(`play.ps1`)에서 카운터 손님이 숨 쉬고(머리는 통째로 오르고 가슴 띠만 늘어남), 미끄러져 들어온 뒤 한 번 내려앉았다 서고, 말이 흐르는 동안 까딱인다. 뒤에 선 짝은 반 주기 어긋나게 숨만 쉰다. 설정의 "움직임 멈춤"을 누르면 그 자리에서 쉼 자리로 돌아간다.
3. 뒤 계획(G08b · G09 · G11 …)이 그대로 쓸 틀: 문 `AmbientMotion.on()`, 표시 시계 규칙, 데이터 `AmbientMotionData` + `data/ambient_motion.tres`, 설정 갈래 `motion`, 녹화 · 고정 위상 장 · 프레임 시간 도구 `tests/motion_reel.gd` · `run_motion_reel.ps1`.

**범위 밖**: 깜빡임 · 방의 빛 · 먼지(G08b), 정산 화면의 손님(G10), 결투 상대의 숨(G09), 무대(G11~G12b). `settlement.gd` · `day_ui.gd` · `opponent_view.gd` · `duel_scene.gd` 0줄. `AmbientMotionData`에는 G08이 쓰는 칸(손님 · 짝)만 두고, 깜빡임 · 방 · 상대의 칸은 그 계획이 `@export_group`으로 더한다(7405).

## 설계 결정

- **7400 범위와 나눔**: 로드맵 G08 그대로. 고치는 기존 파일은 다섯(`settings.gd` · `settings_screen.gd` · `counter.gd` · `run_tests.gd` · `impact.psd1`) — 로드맵 3절의 "아홉 넘으면 G08a로 나눔"에 안 걸려 나누지 않는다. 커밋 넷(C1 틀 · 설정 / C2 손님의 몸짓 / C3 녹화 도구 / C4 문서).
- **7401 문**: `scripts/ui/ambient_motion.gd` — `class_name AmbientMotion extends RefCounted`, 상태 없는 static.
  - `static func is_open(settings: Object) -> bool`: `settings == null` → 거짓. 잠김 = `not force_unlocked and settings.get("window_locked") != false`(칸이 없거나 참이면 잠김). 열림 = 잠기지 않음 **그리고** `settings.get("motion_on") == true`.
  - `static func on() -> bool`: `Engine.get_main_loop()`의 `root`에서 `Settings`를 찾아 `is_open`(없으면 거짓 — `sound_keys.gd` 172~175행의 꼴).
  - `static var force_unlocked := false` — **`motion_reel.gd`와 `ambient_motion_tests.gd`만** 참으로 놓고 끝에(실패해도 `cleanup`에서) 되돌린다. `Settings.window_locked`는 건드리지 않는다(7397).
  - `const DATA_PATH := "res://data/ambient_motion.tres"`, `static var data_path := DATA_PATH`(T865만 바꾸고 되돌림), `static func data() -> AmbientMotionData`(`ResourceLoader.exists`가 거짓이면 null).
  - 파형: `static func breath(t: float, period: float) -> float` = t ≤ 0이면 0, 아니면 `0.5 − 0.5·cos(2πt / period)`(0~1, 시작 기울기 0 — 붙는 순간 튀지 않게). `static func bump(t: float, length: float) -> float` = 0 < t < length이면 `sin(π·t / length)`, 아니면 0(서기 · 까딱임 한 번).
- **7402 시계**: 손님 쪽 시계는 `ClientMotion`의 `_process(delta)` 누적뿐. `TIME` · `Time.get_ticks_*` · `create_tween` · `set_loops` · Particles 노드를 새 파일에 쓰지 않는다(T863이 소스를 훑어 지킴). 카운터를 멈추면(트리 멈춤) `_process`가 서서 시계도 선다.
- **7403 설정 갈래 `motion`**: `{"on": bool}`, 처음 값 켬. 읽기 갈래와 같은 꼴 — 읽은 파일에 `motion`이 있었거나 이 실행에서 바꿨을 때만 적고, 모르는 칸은 남긴다. `bool`이 아니면 켬. 신호 `changed(&"motion", &"on")`. `detach_for_run`은 `motion_on = true`로 놓는다(플레이어 파일의 값이 찍기의 설정 장 버튼 눌림에 새지 않게 — 그 장에서 "켬"이 늘 눌림).
- **7404 "움직임" 줄의 자리**: 몸은 새 파일 `scripts/ui/motion_setting_row.gd`(`class_name MotionSettingRow extends VBoxContainer` — 줄 하나 + 작은 글, 설정의 `changed`를 제 메서드에 이어 노드가 풀리면 저절로 끊김). 설정 화면에는 **부르는 줄 하나**. 처음 자리는 화면 탭(`_build_display`의 글 흐름 줄 뒤). T862 [넘침]이 걸리면 그 한 줄을 `_build_reading`으로 옮긴다(작업 0c). 새 파일을 하나 더 두는 까닭: 7396의 상한(설정 화면 "15줄 안팎")을 버튼 칸 · 갱신 · 신호 처리까지 넣으면 넘고, UI 갈래가 크게 고친 파일이라 줄을 하나로 두는 편이 합칠 때 낫다.
- **7405 데이터**: `scripts/ui/ambient_motion_data.gd`(`class_name AmbientMotionData extends Resource`) — G08의 칸만. 처음 값은 로드맵의 값이고 판 S-G8이 고친다(임시 — 데이터 한 파일이라 되돌리기 쉬움).

  | 무리(`@export_group`) | 칸 | 처음 값 | 상한(T865) |
  |---|---|---|---|
  | 손님 숨 | `breath_period` | 4.2초 | 2.5~6.0 |
  | | `breath_stretch`(그림 높이의 비) | 0.008 | ≤ 0.012 |
  | | `breath_head_px`(머리 오름 상한, 그림 자리의 px) | 3.0 | ≤ 3.0 |
  | | `breath_axis_y`(카운터에 가린 줄, 그림 UV) | 0.93 | 0.80~1.0 |
  | | `breath_chest_top_y`(이 위는 통째로 오름) | 0.32 | < `breath_axis_y` − 0.2 |
  | 서기 | `settle_time` · `settle_px` | 0.35초 · 4.0 | `settle_px` ≤ 4.0 |
  | 까딱임 | `nod_time` · `nod_every` · `nod_deg` | 0.4초 · 1.8초 · 1.5° | `nod_deg` ≤ 1.5, `nod_every` > `nod_time` |
  | 짝 | `partner_delay`(주기의 비) | 0.5 | 0~1 |

- **7406 `ClientMotion`**(`scripts/ui/client_motion.gd`, `class_name ClientMotion extends Node`, 노드 이름 `Motion`, 손님 노드의 자식):
  - `static func attach(client: Control, role: StringName) -> ClientMotion` — `client`가 null이거나 `AmbientMotion.on()`이 거짓이거나 `Portrait`(TextureRect)가 없거나 `AmbientMotion.data()`가 null이면 **아무것도 안 붙이고** null. 붙일 때 `Portrait`의 처음 `position` · `rotation` · `pivot_offset` · `material`을 적어 두고, 제 `ShaderMaterial`(재질은 손님마다 새로 — 나눠 쓰지 않음)을 건다. `role`은 `&"client"` 또는 `&"partner"`.
  - `Client.position` · 짝의 `position` · `scale` · `modulate`는 **읽기만** 한다. 손대는 것은 `Portrait`의 `position.y`(서기) · `rotation`(까딱임) · `pivot_offset`(아래 가운데) · `material`(숨)뿐(7393).
  - `func advance(delta: float)`(`_process`가 부름 — 테스트가 직접 부른다): 매번 `AmbientMotion.on()`을 보고 거짓이면 적어 둔 네 값으로 되돌리고(재질 null) 시계를 세운다. 다시 참이 되면 재질을 다시 걸고 이어 간다. 꺼진 채 열린 화면은 노드가 없어 다음 화면부터 움직인다(7389 — 닫힌 문에서 만들지 않음).
  - 숨: `lift = min(breath_stretch, breath_head_px / Portrait.size.y) × breath(t_b, breath_period)`를 셰이더의 `lift`(UV)에. 짝은 `t_b = t − partner_delay × breath_period`(그 앞은 0 — f(0) = 0을 지키는 반 주기 어긋남).
  - 서기(손님만): `client.position.is_equal_approx(Ui.CLIENT_POS)`가 처음 참이 된 프레임부터 `Portrait.position.y = 처음 y + settle_px × bump(s, settle_time)`.
  - 까딱임(손님만): `static func follow(client: Node, flow: TextFlow)` — `client`의 자식 `Motion`이 없으면 아무것도 안 함. 있으면 `flow_started` → 말함 = 참 · 곧 한 번, `flow_finished` → 말함 = 거짓(도는 한 번은 끝까지). 말하는 동안 앞 까딱임의 시작에서 `nod_every`마다 다시. `Portrait.rotation_degrees = 처음 + nod_deg × bump(n, nod_time)`, 축 `pivot_offset = (size.x / 2, size.y)`.
  - `func freeze_at(t: float)`(녹화 도구만): 숨 시계를 t에 놓고 서기 · 까딱임 0, 더 흐르지 않음.
- **7407 셰이더** `scenes/ui/client_breath.gdshader`(canvas_item): uniform `lift`(0) · `axis_y`(0.93) · `chest_top_y`(0.32). `w = 1 − smoothstep(chest_top_y, axis_y, UV.y)`, `COLOR = texture(TEXTURE, vec2(UV.x, UV.y + lift·w)) × v_color`(`vertex()`에서 `COLOR`를 varying으로 받아 곱함 — 짝의 `PARTNER_TINT`이 남게). 가린 줄 아래는 움직이지 않고, 머리는 `lift`만큼 통째로, 그 사이(가슴 띠)가 늘어난다. `TIME` 없음. `lift` = 0이면 표본 자리가 같다.
- **7408 카운터의 줄**: `counter.gd`에 셋 — 짝 · 손님에 `ClientMotion.attach` 둘, `_flow_dialogue`에 `ClientMotion.follow` 하나(7396 상한 그대로).
- **7409 녹화 도구**(7397): `tests/motion_reel.gd` · `.tscn` · `tests/run_motion_reel.ps1`. 모드 셋 — `phase`(고정 위상 장), `reel`(`--write-movie`), `probe`(창 모드의 프레임 시간). 장면은 `counter`(피포 — `carnival_1`) · `counter-pair`(`pair_hatter`)만(상대 · 무대 장면은 G09 · G11이 더함). 도구는 `Settings.detach_for_run()` 뒤 `text_speed = &"normal"`(말이 흘러야 까딱임이 보임) · `motion_on = true`를 칸에 직접 넣고(저장 안 함) `AmbientMotion.force_unlocked = true`, 끝에 되돌린다.
- **7410 녹화 확장자**: 작업 0b가 잰다(AVI MJPEG → OGV → PNG 차례). 고른 것은 `run_motion_reel.ps1`의 `-Ext` 처음 값.
- **7411 테스트**: T862~T865 한 파일 `tests/ambient_motion_tests.gd`(조각 D). 아래 "완료 기준" 표.
- **7412 확인**: 커밋마다 `check.ps1`(메인). 창의 화소는 바탕 장(작업 0b)과 견준 창 찍기 해시(verifier), 창의 매끄러움은 playtester, 녹화는 verifier가 만들고 메인이 `start`. 계획 끝은 번호가 G08 → G08b라 `-Full`이 필요 없다(CLAUDE.md 11장 — 번호가 바뀌는 커밋 앞에만).
- 7413 · 7414: 실행 중 달라진 것 · 기록(C4가 씀).

## 작업 목록

구현자(Sonnet)는 아래 "읽을 범위"만 읽는다. `counter.gd`는 30KB 안팎이라 Grep으로 자리를 찾고 그 범위만 읽는다. 새 이름(`AmbientMotion` · `ClientMotion` · `MotionSettingRow` · `AmbientMotionData`)은 쓰기 전에 Grep으로 겹침이 0인지 본다.

### 작업 0 — 코드 앞

| # | 무엇 | 어떻게 | 완료 확인 |
|---|---|---|---|
| 0a | 번호 · 공용 | 메인이 확인함(머리 참고). 공용을 합치지 않는다. | — |
| 0b | 바탕 장 + 녹화 확장자 재기 (verifier, 한 차례) | 메인이 `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-arttools\tests\wait_turn.ps1 -Name arttools -MaxWaitSec 0`을 백그라운드로 걸어 "TURN"을 받고 verifier에 넘긴다(끝나면 실패해도 `-Release`). verifier: ① 창 UI 찍기 바탕 — `tests\run_ui_shots.ps1 -Shots %TEMP%\bravi-G08\base\ui-<조각> -Filter <조각>`을 조각으로 나눠(명령 하나 175초 안: 예 `counter-` / `settle,pair-,closing,result` / `duel-,settings,pause,select,menu,title,help`, 넘으면 더 쪼갬) ② `tests\run_client_shots.ps1 -Shots %TEMP%\bravi-G08\base\client` ③ 녹화 재기 — 잠긴 장면으로 60프레임씩 `<godot> --path . --write-movie %TEMP%\bravi-G08\movie0\t.avi --fixed-fps 30 --quit-after 60 res://tests/client_shots.tscn`, 같은 꼴로 `t.ogv`, `png\t.png`(창 실행 — 잠긴 장면이라 창 크기를 안 바꿈) | 조각마다 `RESULT: OK` 줄과 장 수, `client` `RESULT: OK`. 확장자마다 파일 크기 · 오류 줄 수, AVI는 바이트 48의 `dwTotalFrames`(UInt32 LE, 기대 60 안팎), PNG는 장 수. 메인이 고른다: AVI가 크기 > 0 · 프레임 수 맞음이면 AVI, 아니면 OGV(크기 > 0), 둘 다 아니면 PNG + HTML(7410에 적음) |
| 0c | 설정 화면의 넘침 갈림 | 설정 화면에 `fit` 줄이 없어(근거) 넘침은 T862 [넘침]이 잰다: C1을 화면 탭에 두고 첫 `check.ps1`에서 그 단언이 걸리면 `_build_display`의 부르는 줄 하나를 `_build_reading`의 `ReadingHint` 뒤로 옮기고(T862 [넘침]은 읽기 탭을 재게 같은 커밋에서 고침) 다시 돈다. 옮기면 바뀌는 장은 `settings-reading` 하나(7404에 적음) | 단언이 통과한 탭이 7404에 적힘. 어림(글꼴 크기로 셈): 화면 탭은 잠긴 실행에서 바닥 ≈ 570이라 넘침 여유(둘째 크기 줄 · 알림 한 줄)를 더하면 넘을 공산이 크다 |

### C1 — 틀 · 설정

| # | 대상 | 고칠 것 · 자리 · 읽을 범위 | 완료 확인 |
|---|---|---|---|
| 1 | 새 `scripts/ui/ambient_motion.gd` | 7401 전부 | T862 · T863 |
| 2 | 새 `scripts/ui/ambient_motion_data.gd` + 새 `data/ambient_motion.tres` | 7405 표의 칸과 처음 값. `.tres`는 `script = ExtResource(...)` 하나에 값 | T865 [상한] |
| 3 | `scripts/settings.gd`(읽을 범위 59~65 · 87~121 · 195~216 · 364~372 · 439~499) | 7403: 칸 `motion_on := true` · `_write_motion := false`(65행 뒤), `normalize`에 `out["motion"] = clean_motion(raw.get("motion"))`(112행 뒤), `static func clean_motion(raw)`(`clean_reading` 뒤 — 모르는 칸 남김, `on`이 bool이 아니면 true), `_load`에 두 줄(215행 뒤), `func set_motion_on(on: bool) -> bool`(`set_dialogue_all_at_once` 꼴, 372행 뒤), `save`에 `motion` 블록(493행 뒤, 읽기 블록 꼴), `detach_for_run`에 `motion_on = true`(453행 뒤). **상한 24줄**(로드맵 표 "15줄 안팎"을 넘는 까닭: 읽기 갈래와 같은 일곱 자리가 다 필요하고, 파일의 꼴을 두 파일로 가르면 설정 파일 형식이 흩어진다 — 7396의 "까닭을 적는다") | T862 · T865 |
| 4 | 새 `scripts/ui/motion_setting_row.gd` | 7404: `func _init(settings: Node)`. 줄(`HBoxContainer`, 글 "움직임" 24 · 폭 160) + 버튼 둘 `MotionOn` "켬" · `MotionOff` "멈춤"(20 · 폭 200 × 42, `toggle_mode` · `ButtonGroup`) + 작은 글 `MotionHint` "인물의 숨 · 깜빡임과 배경의 빛 · 흔들림. 타격의 흔들림은 따로다"(16, `Ui.DIM`, 폭 560). `_build_reading` 463~484행의 꼴(처음 값은 `set_pressed_no_signal`, 신호는 그 뒤). 누르면 `set_motion_on` · `save`. 설정의 `changed`(`&"motion"`)를 받아 눌림만 고침. 설정에 `set_motion_on`이 없으면(대역) 버튼을 끔 | T862 [화면] |
| 5 | `scripts/ui/settings_screen.gd`(읽을 범위 383~460 · 463~484) | `_build_display`의 433행 뒤(글 흐름 줄 다음, `_display_now` 앞)에 **한 줄** `body.add_child(MotionSettingRow.new(_settings))` | T862 [화면] · [넘침] |
| 6 | 새 `tests/ambient_motion_tests.gd` | T862 · T865 [설정]부분(아래 완료 기준 표). 꼴은 `display_tests.gd` 29~58 · 190~205행, T604(`counter_pages_tests.gd` 448~510행). 파일 · 정적 칸은 `cleanup`에서 되돌림(`force_unlocked` · `data_path` · 자동 로드 `Settings.motion_on` · 시험 설정 파일 `user://bravi_test_settings_G08.json` 지움) | `ALL PASS` |
| 7 | `tests/run_tests.gd` | TEST_FILES 67행 `"res://tests/hit_art_tests.gd",` **바로 뒤**에 `"res://tests/ambient_motion_tests.gd",`(파일 끝이 아니라 G의 줄 곁 — 공용과 합칠 때 덜 부딪힘) | `check.ps1` 표 검사 통과 |
| 8 | `tests/impact.psd1` | ① TestChunks D 86행의 `'hit_art_tests'` 바로 뒤에 `'ambient_motion_tests'` ② FullFast 30행 `'data/swing_motion.tres'` 뒤에 `'data/ambient_motion.tres'` ③ Ignore 11행 `'tests/run_client_shots.ps1'` 뒤에 `'tests/motion_reel.*', 'tests/run_motion_reel.ps1'`(C3 파일을 미리 — 없는 경로의 Ignore는 해가 없다). ASCII만 | 같음 |

**C1 확인**(메인): `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn arttools -Budget 450`(전경, `PARTIAL`이면 같은 명령을 다시). 기대 요약: 마지막 줄 `CHECK: OK [..]`, 테스트 실패 0(T862 · T865 OK), `ui:` 줄이 `(vs base: same)`이거나 diff가 `settings-display`(0c로 옮겼으면 `settings-reading`) 하나뿐(요약 아래 compare 줄), `load:` 오류 0. `scripts/*`가 FullFast라 여러 번 `PARTIAL`이 나와도 된다. T862 [넘침]이 걸리면 0c의 갈림.

### C2 — 손님의 몸짓

| # | 대상 | 고칠 것 · 자리 · 읽을 범위 | 완료 확인 |
|---|---|---|---|
| 9 | 새 `scripts/ui/client_motion.gd` | 7406 전부. 상수는 `AmbientMotionData`에서만 읽음(코드에 값 없음) | T863 · T864 · T865 |
| 10 | 새 `scenes/ui/client_breath.gdshader` | 7407 | T863(소스 훑기) · 고정 위상 장(C3) |
| 11 | `scripts/commission/counter.gd`(Grep `add_child\(behind\)` · `add_child\(client\)` · `func _flow_dialogue` — 읽을 범위 206~228 · 515~521) | **셋**: 217행 `add_child(behind)` 뒤 `ClientMotion.attach(behind, &"partner")`, 224행 `add_child(client)` 뒤 `ClientMotion.attach(client, &"client")`, 520행 `connect` 뒤 `ClientMotion.follow(get_node_or_null(^"Client"), _dialogue_flow)` | T863 · T864 |
| 12 | `tests/ambient_motion_tests.gd` | T863 · T864 · T865 [데이터] 더함 | `ALL PASS` |

**C2 확인**(메인): 같은 명령. 기대: `CHECK: OK`, `ui:` 줄 `(vs base: same)`(C1 뒤 바탕과 견줘 — 잠긴 찍기에 아무것도 안 붙음), 손님이 서는 걸음(`counter` · `smoke`)이 고르면 same.

### C3 — 녹화 · 고정 위상 · 프레임 시간 도구

| # | 대상 | 고칠 것 | 완료 확인 |
|---|---|---|---|
| 13 | 새 `tests/motion_reel.gd` + `tests/motion_reel.tscn`(Node 하나에 이 스크립트) | 7409. 인자(`OS.get_cmdline_user_args()`): `--mode=phase|reel|probe`, `--scene=counter|counter-pair`, `--out=<폴더>`(phase), `--seconds=<n>`(reel 8 · probe 10). 하루는 `client_shots.gd` 69~75행의 꼴. **phase**: `Client`가 `CLIENT_POS`에 닿고 `settle_time` + 0.1초 뒤 k = 0..3마다 손님 · 짝의 `Motion.freeze_at(k × breath_period / 4)` → 두 프레임 → `phase-<장면>-<k>.png` 저장, 줄 `phase,<장면>,<k>,<t>,<파일>`. **reel**: delta를 쌓아 `seconds`에 닿으면 줄 `reel,<장면>,<프레임 수>` 뒤 끝. **probe**: 창(movie 아님)에서 `seconds`초 켬 → `seconds`초 멈춤(`motion_on`을 칸에 직접), 구간마다 줄 `probe,<장면>,on|off,<프레임>,<평균 ms>,<가장 긴 ms>,<TIME_PROCESS 평균 ms>`. 끝은 `QuietExit.finish`, 그 앞에 `force_unlocked = false` | 아래 C3 확인 |
| 14 | 새 `tests/run_motion_reel.ps1`(ASCII만) | 꼴은 `run_client_shots.ps1`(가져오기 두 번 · `Find-Godot`). 인자 `-Mode phase|reel|probe` · `-Scene counter|counter-pair|all` · `-Out <폴더>` · `-Ext <0b가 고른 것>` · `-Seconds` · `-Fps 30` · `-Godot`. reel은 `--write-movie "<Out>\reel-<장면>.<Ext>" --fixed-fps <Fps>`(`--quit-after`는 프레임 수 + 60의 안전줄), png면 `<Out>\reel-<장면>\frame.png`에 쓰고 그 장들을 `-Fps`로 넘기는 HTML 한 장 `reel-<장면>.html`을 같이 냄. 판정: 종료 0, `ERROR` 줄 0, phase는 장면마다 줄 넷 · PNG 넷, reel은 `reel,` 줄의 프레임 = 초 × fps(±1) · 파일 크기 > 0(AVI면 바이트 48 프레임 수도), probe는 장면마다 줄 둘. `RESULT: OK (...)` / `RESULT: FAIL (...)` | 같음 |

**C3 확인**: ① 메인 `check.ps1`(같은 명령) — 기대 `select: nothing to run`(Ignore만 바뀜) 또는 `CHECK: OK`, `load:` 오류 0(새 `.gd`도 로드 검사를 받음). ② verifier(차례 `arttools`, 0b와 같은 꼴): `run_motion_reel.ps1 -Mode phase -Scene all -Out %TEMP%\bravi-G08\phase`, `-Mode reel -Scene all -Out %TEMP%\bravi-G08\reel`, `-Mode probe -Scene counter -Out %TEMP%\bravi-G08\probe` — 각 `RESULT: OK`와 probe 줄 둘(값은 기록만, 판정 없음 — G11 · G13이 견줌). ③ 그림 준비 sonnet 에이전트(새로, 판정 줄만): phase 장 여덟을 보고 "k = 2에서 머리가 통째로 오르고 얼굴이 늘어나 보이지 않는가 · 카운터 아래가 움직이지 않는가 · 짝이 흐린 채인가(셰이더가 색을 지우지 않음)".

### 창 확인 (C3 뒤, C4 앞)

| # | 무엇 | 담당 | 완료 확인 |
|---|---|---|---|
| 15 | 창 찍기 해시 | verifier(차례 `arttools`) | 0b와 같은 조각 · 같은 인자로 `%TEMP%\bravi-G08\after\...`에 찍고 조각마다 `run_ui_shots.ps1 -CompareOnly -Baseline <base 조각> -Shots <after 조각>`, client도 같은 길. 기대: `counter-*` · `settle*` · `pair-*` · `closing*` · `duel-*` · client 26장 SAME, DIFF는 `settings-display`(또는 `settings-reading`) **하나**, NEW · GONE 0. `settings-display`의 `wearhit` 0(같은 실행의 `RESULT: OK`) |
| 16 | 녹화를 띄움 | 메인 | `start %TEMP%\bravi-G08\reel\reel-counter.<Ext>`(png면 `.html`). 열리지 않으면 `-Ext png`로 다시 만들어 HTML을 띄우고 7410을 고침 |
| 17 | 창의 매끄러움 | playtester(차례 `arttools`) | `tools/start-playtest.ps1`로(`$env:BRAVI_SAVE_PATH`는 정의의 관례, 설정은 `$env:BRAVI_SETTINGS_PATH = 'user://bravi_playtest_settings_G08.json'`도 같은 줄에서) 새 게임 → 카운터에서 20초: 숨 · 미끄러진 뒤 서기 · 말이 흐르는 동안의 까딱임이 끊기거나 떨리지 않는가, 숨이 고무처럼 보이지 않는가. 설정(멈춤 메뉴) → 화면(또는 읽기) 탭 → "멈춤"을 누르고 돌아오면 쉼 자리에 섬 → "켬"이면 다시. 짝이 선 날을 만나면 그 짝도(못 만나면 녹화 `reel-counter-pair`로 갈음). 30fps 녹화가 아니라 실제 창의 떨림만 본다 |

### C4 — 문서

| # | 대상 | 고칠 것 |
|---|---|---|
| 18 | `docs/DECISIONS.md` | 7400~7414(이 계획의 결정 + 7413 실행 중 달라진 것 + 7414 기록: 0b의 확장자 · 0c의 탭 · 창 해시 숫자 · probe 줄). 공용과 겹치는 문서라 끝에 더하기만 |
| 19 | `docs/PROGRESS.md` 끝 · `docs/HANDOFF.md`(G 갈래 문단 — "다음은 G08b") · `docs/reports/G08-ambient-frame.md` | 보고 5항(CLAUDE.md 10장) |
| 20 | `docs/BACKLOG.md` | 실행 중 나온 미룬 거리만(`G08-n` 머리). 없으면 안 고침 |

**C4 확인**: 메인 `check.ps1` — 기대 `select: nothing to run (docs / ignored paths only)`. 끝에 메인이 `git diff --stat 7c6cfc1..HEAD`로 판정 · 의뢰 · 일정 · `opponent_NN.tres` · `stage_data.gd` · `day_ui.gd` · `settlement.gd` · `opponent_view.gd` · `duel_scene.gd` 0줄을 본다. `-Full`은 돌리지 않는다(7412).

## 완료 기준 (로드맵 G08 ①~⑧ 그대로, 테스트 번호에 이음)

| | 로드맵의 기준 | 이 계획에서 지키는 것 | 담당 |
|---|---|---|---|
| ① | 잠긴 실행에서 `on()` 거짓, "움직임 멈춤"에서 거짓, 둘 다 아니면 참(T862) | **T862**: [문] `is_open(null)` 거짓 · 트리에 붙인 새 `Settings`(헤드리스라 잠김)에서 거짓 · `window_locked = false` + `motion_on = false` 거짓 · `window_locked = false` + 켬 참 · 잠김 + `force_unlocked` + 켬 참 · 같은 데 멈춤 거짓 · 러너의 자동 로드로 `on()` 거짓. [설정] `detach_for_run` 뒤 `motion_on` 참. [화면] 대역 설정으로 연 설정 화면의 그 탭에 `MotionOn` · `MotionOff`가 있고 처음 눌림이 값과 같음, `MotionOff`를 누르면 `motion_on` 거짓 · 신호 `motion:on` 한 번. [넘침] 잠긴 실행에서 `_layout_now` 뒤 `TabBody`의 보이는 마지막 자식 바닥 + 54(둘째 크기 줄 — 화면 탭일 때만) + 36(알림 한 줄 — 화면 탭일 때만) ≤ 590 − 16 | 메인(check) |
| ② | 모든 파형 f(0) = 0, 문이 닫히면 `Client`의 자식 수 · `Portrait.material` · 자리가 지금과 같다(T863) | **T863**: `breath(0, T)` · `bump(0, L)` = 0, 짝의 지연 숨도 t = 0에서 0. 잠긴 실행과 "열림 + 멈춤" 각각에서 피포 카운터 · `pair_hatter` 카운터의 `Client` · `Partner` 자식 수가 `Ui.make_client`만 한 것과 같고 `Motion` 자식 없음, `Portrait.material` null, `Portrait.position` = `CLIENT_ART_RECT.position`, `rotation` 0, `attach`가 null. 새 파일 넷(`ambient_motion.gd` · `client_motion.gd` · `motion_setting_row.gd` · `client_breath.gdshader`)의 소스에 `TIME` · `get_ticks` · `create_tween` · `set_loops` · `Particles` · `core.time` 0 | 메인(check) |
| ③ | 문이 열린 카운터에서 `Client.position == CLIENT_POS`가 서기 · 까딱임 내내 지켜지고 도는 트윈 0, 까딱임은 흐름 시작 뒤에만(T864) | **T864**(`force_unlocked` + 켬): 피포 카운터를 열고 미끄러짐 트윈을 끝내 `Client.position = CLIENT_POS` → `Motion.advance(1/60)`로 6초: 매 걸음 `Client.position == CLIENT_POS`, 처음 `settle_time` 안에 `Portrait.position.y`의 최대 오프셋이 `settle_px` ±0.5 그 뒤 0, 흐름 전 `rotation` 0, `breath_period/2`에서 재질의 `lift` > 0. 카운터의 `_dialogue_flow`에 `flow_started`를 내보내면 `nod_time` 안에 `rotation` ≠ 0, `nod_every` 뒤 다시, `flow_finished` 뒤 `2 × nod_every` 동안 새 까딱임 0. 켠 동안 `get_processed_tweens()`의 도는 트윈 0. 도중 `motion_on = false` → 한 걸음 뒤 넷이 처음 값 · 재질 null, 다시 켜면 재질이 돌아옴. 짝 카운터: `Partner`의 `position` · `scale` · `modulate`가 걸음 내내 그대로, 까딱임 0 | 메인(check) |
| ④ | `data/ambient_motion.tres`를 치우면 아무것도 안 붙는다, 설정 파일의 모르는 갈래 · 칸을 지우지 않는다(T865) | **T865**: [데이터] `data_path`를 없는 경로로 → 열림 + 켬에서도 `Motion` 없음 · 재질 null. [상한] 실제 `.tres`의 값이 7405 표의 상한 안. [설정] `clean_motion(null · "켬" · 3)` → `{"on": true}`, `{"on": false, "later": 7}` → 둘 다 남음, 음량만 바꾼 파일에 `motion` 안 적힘, `{"version":1,"motion":{"on":false,"later":7},"future":{"x":1}}`을 읽어 `set_motion_on(true)` · `save` → `motion.on` 참 · `motion.later` 7 · `future` 그대로 | 메인(check) |
| ⑤ | `check.ps1 -Turn arttools -Budget 450` OK, UI 헤드리스 줄은 `settings-display` 밖 SAME | C1 · C2 · C3 · C4 확인 줄 | 메인 |
| ⑥ | 창 찍기 해시: `counter-*` · `settlement` 쪽 · `duel-*` 장 SAME, DIFF는 `settings-display` 하나 | 작업 15(0c로 옮겼으면 DIFF는 `settings-reading` 하나) + client 26장 SAME | verifier |
| ⑦ | 녹화 도구가 카운터 8초 녹화와 고정 위상 장 넷을 낸다(메인이 `start`로 띄움) | C3 확인 ② · 작업 16(짝 장면도 같이 냄) | verifier · 메인 |
| ⑧ | 창에서 숨 · 서기 · 까딱임이 끊기지 않는다(playtester — 실제 창의 떨림만) | 작업 17 | playtester |

## 위험

- **설정 장의 눌림이 플레이어 파일에 흔들림**: 찍기는 자동 로드가 플레이어의 설정 파일을 읽은 뒤 `detach_for_run`을 부른다 — 7403의 `motion_on = true`가 막는다. 빠뜨리면 `settings-display` 해시가 기계마다 달라진다.
- **화면 탭 넘침**: 0c · T862 [넘침]으로 갈린다. 읽기 탭으로 가면 7391의 "화면 탭 한 줄"과 달라지나 로드맵이 허락한 갈림이다.
- **셰이더의 색**: canvas_item에서 `COLOR`를 덮으면 짝의 흐린 색이 빠질 수 있다 — 7407의 varying 곱, C3 확인 ③의 눈 판정.
- **녹화 확장자**: 기본 재생기가 MJPEG AVI를 못 열 수 있다 — 0b의 차례와 작업 16의 PNG + HTML 길.
- **확인이 꺼짐**: `PARTIAL`이면 같은 명령을 다시. 창 찍기는 명령 하나 175초 안으로 조각을 쪼갬.
- **공용과 합칠 때**: `settings.gd` · `settings_screen.gd` · `counter.gd`는 UI 갈래가 고친 파일 — 줄은 이 계획이 적은 자리에만, `run_tests.gd` · `impact.psd1`은 G의 줄 곁에.

## 메인이 대신 고른 것

- 공용을 합치지 않음(사용자 지시문 — 로드맵 위험 절의 "작업 0에서 공용을 받음"을 이 계획에서 뺌).
- 나누지 않음(G08a 없음 — 고치는 기존 파일 다섯).
- 설정 줄의 몸을 새 파일 `motion_setting_row.gd`로(7404), `settings.gd`의 상한 24줄(7396의 까닭 — 작업 3).
- 숨의 파형 `(1 − cos)/2`, 짝은 반 주기 늦게 시작(7401 · 7406 — f(0) = 0을 지키는 길).
- `AmbientMotionData`에 G08의 칸만(7405).
- 넘침은 새 `fit` 줄 대신 T862 [넘침] 단언(설정 화면에 `fit` 줄이 없음).
- 녹화 도구에 `probe` 모드를 이번에 만듦(7397 "G08이 만든다"), 판정은 G11 · G13.
- 창 확인에 client 찍기 26장을 더함(손님 그림 자리를 바로 보는 장).

## 사용자 결정 필요

없음. (판 S-G8은 G08b 뒤에 연다.)
