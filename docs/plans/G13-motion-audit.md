# 계획 G13 — 움직임 점검(끄는 길 전체 · 프레임 시간 · 바이블 15절)

- 계획 G13 · **v1.1** (2026-12-14 — 고침(메인, 결정 7110): 기술 검토 T1 — 7486 흐름 ② ③의 상대 기준(`_display_time`을 `return_time` 뒤로 세움 · 걸음 가운데 한 번이라도 움직임) · 7487 머리의 "헛시험 막기로 걸린 것은 테스트의 결함" · C1 읽을 범위, 비차단 둘 반영(손님 쉼은 `_home_*`, 바이블 덧글은 평문)) · 그림 곁 갈래 G(끝난 4단계 아트의 다듬기 — 단계 넘김 없음, 결정 7300 · 7308) · 가지 `tools-art` · 작업 나무 `C:\godot\bravi-arttools`(모든 경로는 이 나무 기준, 시작 HEAD 037769c). 로드맵 G07의 마지막 계획.
- 바탕: G12b 닫힘(판 S-G12b 닫힘 — 7484e). 믿는 `-Full` OK 트리 **51c92ea**(7484d).
- 번호: 결정 **7485~7494**(모자라면 7494a · b 꼴), 테스트 **T874**(로드맵 223행), 판 **S-G13**, BACKLOG 머리 `G13-n`.
- 생성 **0장**. 판정 · 뇌 · 의뢰 · 일정 **0줄**. 게임 코드 목표 **0줄**(고침은 7487의 문을 지날 때만).
- 검토: tech 하나(테스트 · 도구 · 문서 — 판정 · 규칙 · 조건 · 일정 · 글 0줄, 로드맵 114행).

## 근거

- 로드맵 `docs/plans/G07-animation-roadmap.md` v1.1: 153~155행(G13 — 할 것 · 완료 기준), 114행(표), 169행(판 S-G13 — 가 끝 / 나 아직 멈춰 보이는 곳, 기본 가), 184행(7397 — 프레임 시간은 `motion_reel.gd` 창 모드 재기 칸, Godot 차례 필요), 210행(위험 — 다른 세션의 Godot가 함께 돌아 켬 · 멈춤을 견줌), 222~224행(번호), 29 · 246행(범위 밖 후보 셋 — G13이 BACKLOG에 적음).
- 결정(`docs/DECISIONS.md`): 7387 문 하나 · 7388 시계 · 7389 시각 0 · 7391 · 7404(칸은 읽기 탭 `MotionOn` · `MotionOff`) · 7392 상대의 숨 · 7393 손님 · 7394 무대 층 상한 · 7395 물체 · 7405 · 7418 · 7427 · 7430 · 7431 · 7444 · 7454 · 7455 · 7461 · 7464a · 7469 · 7471 · 7478a · 7484e(값 — 아래 C2의 바이블 초안이 옮김). **7436 ⑦**: 판 도중 멈춤은 돌아온 첫 프레임에 숨만큼(칼끝 5px 안) 제자리로 돈다 — "T874가 볼 꼴".
- 이미 선 재기 칸(코드를 읽어 확인): `tests/run_motion_reel.ps1 -Mode probe`(장면 `counter` · `counter-pair` · `duel` · `stage`, `-First on|off`, 구간 기본 10초, 줄 `probe,<장면>,on|off,<프레임 수>,<평균 ms>,<가장 긴 ms>,<TIME_PROCESS 평균 ms>`, 판정 없이 기록). `motion_reel_stage.gd`의 probe는 `StageMotion` · `StageProps` · 상대 뷰의 `idle_motion`을 함께 붙인다(201~229행) — 결투 쪽 주인 셋이 한 장면에 든다. **G13은 재기 코드 0줄.**
- 앞선 probe 기록: G08 7414 · G08b 7424(가장 긴 프레임 약 150ms는 순서와 무관하게 앞 구간 — 창이 처음 뜰 때의 탓) · G09 7437 · G11 7462(차 0.4ms 안, 먼저 잰 쪽이 무겁다).
- 주인(문을 읽는 파일 — `scripts/`에서 `AmbientMotion.on()`을 Grep): `scripts/ui/client_motion.gd` · `scripts/ui/room_motion.gd` · `scripts/duel/opponent_idle.gd` · `scripts/duel/opponent_view.gd`(846행) · `scripts/duel/stage_motion.gd` · `scripts/duel/stage_props.gd`. 붙이는 곳: `counter.gd` · `settlement.gd` · `day_ui.gd`(`add_room`) · `duel_scene.gd`(172 · 204 · 205 · 456 · 457행). 결투의 기본 무대는 `alley`(`DEFAULT_STAGE_PATH`) — 실제 `alley.tres`에 층과 물체가 다 있다.
- 기존 움직임 테스트: `tests/ambient_motion_tests.gd`(T862~T867 · T875 — 손님 · 짝 · 정산 · 방을 **주인마다 따로** 켜고 끔, 모두 `settings.set("motion_on", …)`으로) · `tests/opponent_breath_tests.gd`(T868~T870) · `tests/stage_motion_tests.gd`(T871~T873 — 층 · 물체를 **메모리 fixture**로). 실제 설정 칸의 버튼을 누르는 것은 T862 [화면]뿐이고 그때 붙은 주인은 없다.
- `docs/STYLE_BIBLE.md` 1절(19~35행): 절 번호 · `## ` 머리를 바꾸지 않음, 새로 지은 표는 다섯뿐(V2), 색 · 경로 · `피자|Potion`을 `check027.ps1`이 훑는다. 15절은 741~795행, 16절이 797행.
- `assets/MANIFEST.md`: 감은 눈 장 19개 = 줄 19, 무대 `_base` · `props` · `air` 줄이 있다(35~43행). `docs/style/tools/README.md`: `propcut.ps1` 줄이 **없다**(26 · 27행에 `airmask` · `airdiff`만).
- 이 가지에 `docs/story/act2-faces.md`가 없다(Glob 0) — 2막 그림 꾸러미(100b~)는 뼈대 가지를 받은 뒤에야 선다.

## 목표와 범위

**확인할 결과**
1. 카운터(손님 · 짝 · 방) · 정산(손님 · 방) · 결투(상대 · 무대 층 · 물체)가 **한 트리에 함께 떠 있는 채**, 설정 화면 읽기 탭의 `MotionOff` 한 번으로 모두 멈추고 쉼 값으로 돌아간다(T874).
2. `scripts/`에서 문을 읽는 파일 · 주인을 붙이는 파일이 T874의 주인 표와 꼭 같다 — 새 움직임이 표에 오르지 않으면 걸린다.
3. 프레임 시간: 켬과 멈춤의 차가 띠 안이다(7488).
4. 바이블 15절에 "대기의 숨 · 배경의 움직임" 규칙, README · MANIFEST · BACKLOG가 지금의 나무와 맞는다.
5. 판 S-G13이 `docs/HANDOFF_BOARDS.md`에 열린다.

**범위 밖**: 다시 켤 때의 동작(주인마다 T864 · T867 · T872 · T873 ⑤가 지킴, "멈춘 채 연 판은 도중에 켜도 층이 없다"는 BACKLOG G11-1 그대로), 잠김 · 멈춤으로 **새로 연** 장면에 주인이 안 붙는 것(T863 · T867 · T872 · T873 · T875가 지킴), 값 고침, 뼈대 세션 파일(의뢰 · 일정 · 상대 판정 · `story_*` 테스트), `run_tests.gd` · `tests/impact.psd1`.

## 설계 결정

- **7485 범위와 차례**: 0 → C1 테스트(T874) → check → V1 프레임 시간(verifier) → C2 문서(바이블 · README · MANIFEST · BACKLOG · 판 · 보고서) → check027 → `-Full` → C3 닫음 기록. 코드를 고치지 않으면 화면은 한 화소도 안 바뀐다. 되돌리기 = C1 커밋을 되돌림.
- **7486 T874의 자리와 꼴**: `tests/ambient_motion_tests.gd`의 `list()`에 한 줄을 더하고 몸을 그 파일 끝에 둔다(조각 D 그대로). 이 파일이 문(`AmbientMotion`)과 설정 줄(`_open_screen` · `_btn`)과 카운터 · 정산 도우미(`_counter` · `_finish_slide` · `_settlement`)를 이미 가져 새 도우미는 결투 하나뿐이다. `run_tests.gd` · `impact.psd1` 0줄 — check의 역색인이 테스트 파일의 `res://` 글자(결투 장면 · `alley`)를 보고 고른다. 앞 테스트와 겹치지 않는 몫은 셋뿐이다.
  1. **[함께]**: 주인 일곱이 **실제 데이터**(`data/ambient_motion.tres` · `alley.tres`의 층 · 간판 · 상대 01의 숨)로 한 트리에 함께 붙은 채 멈춘다.
  2. **[칸]**: 멈춤은 `settings.set`이 아니라 자동 로드 `Settings`에 연 설정 화면의 `TabReading` → `MotionOff` 누름이다(자동 로드는 러너의 `detach_for_run`으로 `path = ""`라 파일을 안 쓴다 — `settings.gd` 466행).
  3. **[표]**: 소스 훑기 — `res://scripts/`를 아래로 다 돌아 (가) `AmbientMotion.on()` 글자가 든 파일 집합 = 주인 표의 "문을 읽는 파일" 여섯, (나) `ClientMotion.attach` · `RoomMotion.attach` · `StageMotion.attach` · `StageProps.attach` · `OpponentIdle.for_duel` 글자가 든 파일 집합 = 붙이는 파일 넷(`scripts/commission/counter.gd` · `scripts/economy/settlement.gd` · `scripts/day_ui.gd` · `scripts/duel/duel_scene.gd` — 경로는 구현자가 Grep으로 맞춤). 다르면 남는 · 빠진 파일 이름을 줄에 적는다.
- **주인 표**(T874의 상수 하나, 테스트와 보고서가 같은 표):

| 주인 | 노드 · 파일 | 장면 · 붙는 줄 | 멈춤을 읽는 칸 | T874가 보는 쉼(멈춤 뒤) | 켬에서 움직였다는 표시(헛시험 막기) |
|---|---|---|---|---|---|
| 카운터 손님 | `Client/Motion` · `client_motion.gd` | 카운터 · `counter.gd` (`&"client"`) | `advance`의 `on()` → `_rest()` | `Portrait`의 `position` · `rotation` · `material` · `texture`가 붙기 전 값과 같음 | `material`의 `lift` ≠ 0 |
| 짝 | `Partner/Motion` | 카운터 · `counter.gd` (`&"partner"`) | 같음 | 같음 | 같음 |
| 정산 손님 | `Client/Motion` | 정산 · `settlement.gd` (`&"breath_only"`) | 같음 | 같음 | 같음 |
| 방(카운터) | `RoomLight` · `room_motion.gd` | 카운터 · `day_ui.add_room` | `advance` → `visible = false` | `visible == false` | `visible` · `t_now` > 0 |
| 방(정산) | `RoomLight` | 정산 · `day_ui.add_room` | 같음 | 같음 | 같음 |
| 상대 | `idle_motion` · `opponent_idle.gd` + `opponent_view.gd` 846행 | 결투 · `duel_scene.gd` 172행 | `_pose_for`의 `on()` | `BreathMeasure.points`가 숨 0의 점과 0.01px 안 | 점 하나라도 0.05px 넘게 움직임 |
| 무대 층 | `StageAir` · `stage_motion.gd` | 결투 · `_apply_stage` 204행, `_update_views` 456행 | `advance` → `visible = false` | `visible == false` | `visible` · `t_now` > 0 |
| 물체 | `StageProps` · `stage_props.gd` | 결투 · `_apply_stage` 205행, `_update_views` 457행 | `advance` → 숨김 + 원 그림 되걸기 | `visible == false` · 무대 `TextureRect`의 그림 == `alley`의 원 그림 | 자식 `rotation` ≠ 0 |

  폐점의 `RoomLight`는 같은 `add_room` 줄이라 표에 줄을 두지 않는다(T867이 함수를 지킴) — 구현자가 `Session`의 경로 상수로 폐점을 한 줄에 띄울 수 있으면 "방(폐점)" 줄을 더한다.
- **T874의 흐름**(한 번에): ① `force_unlocked = true` · 자동 로드 `motion_on = true` ② 카운터(`PAIR_PATH` — 손님 + 짝) · 정산(`_settlement()`) · 결투(practice 상대 01, 무대 기본 = `alley`)를 띄움 — 결투는 `stage_motion_tests.gd` 276~285행 `_spawn_duel`의 꼴을 이 파일에 옮김(`set_process(false)`). 주인 일곱이 다 붙었는지 먼저 보고(없으면 `[주인 없음] <주인>`), 쉼의 기준을 적어 둔다 — 손님 · 짝 · 정산 손님은 붙을 때 `ClientMotion`이 적어 둔 값(`_home_pos` · `_home_rot` · `_home_material` · `_home_texture` — `client_motion.gd` 50~54행), 상대는 **먼저 `duel.set("_display_time", t)`로 상대의 `return_time`보다 큰 시각을 세운 뒤**(검토 T1 — `_process`를 끈 결투는 `_display_time`이 0에 머물러 `_pose_for` 849~852행의 섞임 k가 0이고 숨이 화면에 안 나온다. 핵심 시각과 뇌는 그대로 IDLE) 그 시각에서 부른 첫 `_update_views(0.0)` 뒤의 `BreathMeasure.points`(이때 뷰의 `_clock`은 0 = 숨 0) ③ **켬 180걸음**(`STEP` 1/60): 손님 · 방의 `advance(STEP)`와 결투의 `_update_views(STEP)`를 같은 고리에서 부름 → 주인마다 "움직였다는 표시"는 **걸음 가운데 한 번이라도** 나오면 참(끝 걸음 한 번만 보면 숨의 위상이 0을 지날 때 우연히 걸린다) ④ 설정 화면을 열어 `TabReading` → `MotionOff.pressed.emit()` 한 번(그 뒤 `motion_on`이 거짓인지도) ⑤ **정착 30걸음**(7436 ⑦의 한 프레임 튐 · 섞임을 넘김) ⑥ **멈춤 120걸음**: 주인마다 매 걸음 값이 ⑤의 끝과 같고(1e-6 / 0.01px) 쉼과 같음 ⑦ [표] 소스 훑기 ⑧ 되돌림(`force_unlocked = false` · `motion_on` 처음 값 · 띄운 것 해제 — `cleanup`과 같은 꼴). 오류 줄은 `[함께] <주인> …` · `[칸] …` · `[표] 남음/빠짐 <파일>`. 목표 시간 3초 안(넘으면 `T874 total ms,` 줄로 적고 보고).
- **7487 멈추지 않는 주인의 문**: "켬에서 움직임 없음"(헛시험 막기 열)이나 `[주인 없음]`으로 걸린 것은 멈추지 않는 주인이 아니라 **테스트의 결함**이다 — C1을 고치는 길로 가고 C1b · `deferred`로 가지 않는다(검토 T1 ④). 아래는 **멈춤 뒤에도 움직이거나 쉼으로 안 돌아온** 주인에만 쓴다. T874가 그렇게 한 주인에서 걸리면 메인이 가른다. (가) 고칠 곳이 **표시 파일 하나**(주인 자신의 파일이나 그 붙이는 줄)이고 10줄 안 · `impact.psd1`의 `Full` 목록 밖 · 판정 0줄이면 이 계획 안에서 구현자가 고친다(커밋 C1b, 그 주인의 파일 · 줄을 보고서 3번에) → check → 고친 파일이 화면을 그리는 장면의 창 해시(`counter-` / `settle` / `duel-` 가운데 그것)를 verifier가 앞 · 뒤 커밋을 같은 때 이어 찍어 SAME 확인(7460의 길 — 잠김에서는 문이 닫혀 SAME이 기대값). (나) 그 밖(파일 둘 이상 · Full 파일 · 판정 · 10줄 넘음)이면 고치지 않는다: T874 표의 그 줄에 `deferred = "G13b"`를 달아 단언을 건너뛰고 `T874 deferred,<주인>,G13b` 줄을 찍게 하며, BACKLOG `G13-n`에 적고 **G13b가 다음 계획**이 된다(G13은 그대로 닫는다). [표]의 소스 훑기는 (나)여도 그대로 단언한다.
- **7488 프레임 시간**(코드 0줄 — 이미 선 probe 칸): 장면 둘 × 순서 둘 = 부름 넷(V1의 표). 결투 쪽은 `stage` 장면 하나가 무대 층 · 물체 · 상대의 숨을 함께 담고(무대 넷을 차례로), 카운터 쪽은 `counter-pair`(손님 · 짝 · 방). 정산은 같은 셰이더 · 같은 방 층이라 카운터 쪽 값으로 갈음한다(보고서에 한 줄). **띠**(같은 부름 안 두 구간의 견줌 — 이 기계의 절대값은 다른 세션 탓에 흔들린다): 장면(무대는 무대마다)의 `d = 켬 평균 − 멈춤 평균`을 두 순서에서 구해 **(d_on먼저 + d_off먼저) / 2 ≤ 1.0ms**(먼저 잰 구간이 무거운 치우침이 두 순서에서 서로 지워진다 — 7424 · 7462), `TIME_PROCESS` 평균도 같은 식으로 ≤ 1.0ms. 가장 긴 프레임과 절대 평균은 기록만(첫 구간의 150ms 안팎은 알려진 꼴). 띠를 넘으면 그 순서 쌍을 한 번 다시(다른 세션의 탓 거르기), 그래도 넘으면 고치지 않고 BACKLOG `G13-n`(장면 · 값)과 판 S-G13에 "버벅임" 덧물음 — 성능 손질은 G13b 후보. 절대 켬 평균이 두 순서 모두 20ms(50fps)를 넘으면 띠 안이어도 `G13-n`에 적는다.
- **7489 바이블 15절의 덧글**: 15절 끝(795행 "같은 공격은 늘 같은 궤적이다" 뒤 · 16절 앞)에 굵은 글 한 줄 머리 + 번호 목록 일곱(초안은 C2). `## ` · `### ` 머리를 더하지 않고(V5 · V8), 표를 짓지 않으며(V2), 색 글자 · 자리표시 경로를 쓰지 않는다(V1 · V7). 값은 화풍 명세(`STYLE_SPEC.md`)의 값이 아니라 움직임 데이터와 테스트가 정본이라 명세는 0줄이고, 덧글은 그 정본(데이터 · 결정 · 테스트 번호)을 가리킨다 — 1절 "값은 명세를 먼저"의 예외를 덧글 머리에 한 구절로 적는다. 되돌리기 쉬움(문단 하나).
- **7490 README · MANIFEST**: README 표에 `propcut.ps1` 줄 하나(G12 · G12b — 덮개 `prop-<무대>.psd1`의 `Box` · `Bg` · `Keep` · `Dilate` · `Pivot` · `Donor` · `Clone` · `Patch`/`PatchAt`, 모드 기본 · `-Preview` · `-Verify` · `-CheckRest` · `-Patch`(머리 주석의 "`-Verify`와 맞지 않음"), 줄 `prop= … move_px@<deg>=` — 7466 · 7480)를 `airdiff.ps1` 뒤에, 그리고 "녹화 · 위상 장 · 프레임 시간은 이 폴더 밖 `tests/run_motion_reel.ps1`(`-Mode phase|reel|probe`, `-Scene counter|counter-pair|duel|duel-tell|stage`)" 한 줄을 "쓰는 법" 목록에. MANIFEST는 맞춤 확인만 — 폴더의 PNG 수(감은 눈 · `stages/props` · `stages/*_base.png` · `stages/air`)와 MANIFEST 줄을 견주어 빠진 줄만 더한다(지금 감은 눈 19 = 19, 빠짐 0이면 MANIFEST 0줄, 센 수는 보고서).
- **7491 BACKLOG**: 후보 셋을 `G13-1`~`G13-3`으로 — ① **내 손과 칼의 대기 흔들림**(범위 밖 까닭: 손이 조준 칸을 보이는 자리라 흔들면 조준 읽기가 흐려진다 — 로드맵 29행) ② **무너짐의 헐떡임**(무너짐 포즈는 "숨 0"이 규칙(7392) — 넣으려면 무너짐이 유효타의 신호라는 읽기와 견줘야 함) ③ **보이는 촛불 그림**(방의 빛은 지금 보이지 않는 광원의 일렁임 — 촛불을 그리면 그림 생성 · 방 그림 손질). 셋 다 "사용자가 고르면 새 계획", 로드맵 246행. T874 · V1에서 나온 것은 `G13-4`부터.
- **7492 판 S-G13**: 볼 것 = `play.ps1`로 하루 하나(카운터 → 결투 → 정산 → 폐점, 설정 읽기 탭의 "움직임" 켬). 물음 하나: 가 끝(움직임 갈래를 닫는다) / 나 아직 멈춰 보이는 곳이 있다(어디 — 글로 → BACKLOG `G13-n`, 고를지는 그때) — **기본 가**. 덧 하나(선택): 결투 중 "움직임"을 껐다 켜 봤다면 남은 움직임이 있었는가. 판의 답이 없어도 묶음은 멈추지 않는다. **판 S-G9가 아직 열려 있다**(7446) — S-G13을 열 때 같은 하루에서 상대의 숨을 함께 보도록 S-G9의 물음 셋을 가리키는 한 줄을 S-G13 블록에 둔다(합치지 않음 — 옮기는 곳이 다르다).
- **7493 확인**: C1 뒤 check(메인, 전경), V1(verifier), C2 뒤 `check027.ps1`(메인 — PowerShell, Godot 없음), 계획 끝 `-Full`(메인). playtester 없음 — 창의 체감은 판. **찍기 SAME 목록**은 게임 코드 0줄이라 `-Full`의 UI 165 · 상대 57 · 패턴 125 same으로 갈음한다(7487 (가)를 지나면 그 장면의 창 해시를 더한다).
- **7494 기록과 닫음**: 실행 기록 7494a(T874 — 걸음 · 시간 · 주인 일곱의 결과 · `deferred` 0), 7494b(V1 — 줄 여덟 · 띠 값), 7494c(`-Full` 트리) — C2 · C3가 쓴다. 로드맵 G07 114행의 G13 줄에 "끝(2026-12-…)"과 "로드맵 G07 닫힘". **다음**은 움직임 밖 후보 가운데 사용자가 고른다(아래 "사용자 결정 필요").

## 작업 목록

구현자(Sonnet)는 "읽을 범위"만 읽는다. Edit로만 고치고 고친 뒤 다시 읽지 않는다. 범위 밖은 보고만. 커밋은 확인 OK 뒤 메인이.

**check 한 줄**(메인, 전경): `$env:BRAVI_CHECK_FG_SEC='480'; powershell -ExecutionPolicy Bypass -File C:\godot\bravi-arttools\tests\check.ps1 -Turn arttools -Budget 300` — `PARTIAL`이면 같은 명령을 다시, 걸리면 `fail:` 줄을 들고 멈춘다. 계획 끝은 같은 줄에 `-Full`.

### 0 — 메인(코드 0줄)
- Grep: `^- 74(8[5-9]|9[0-4])` (`docs/DECISIONS.md`) · `T874`(`tests/`) · `S-G13`(`docs/HANDOFF_BOARDS.md`) · `^- G13-`(`docs/BACKLOG.md`) — 차 있으면 다음 빈 칸. 계획 파일 커밋.
- 확인: 0줄이 기대.

### C1 — T874(구현자 하나) — 커밋 C1
- **대상**: `tests/ambient_motion_tests.gd`만(`list()` 한 줄 + 끝에 `t874_all_owners_stop`과 도우미 — 결투 띄우기 하나, 주인 표 상수, 소스 훑기). 이름 `T874` — "움직임 칸 하나가 모든 주인을 함께 멈춤: 카운터 손님 · 짝 · 방, 정산 손님 · 방, 상대 · 무대 층 · 물체, 소스의 주인 표".
- **읽을 범위**: 이 파일 1~130행(상수 · `list` · `cleanup` · 도우미) · 200~295행(`_counter` · `_finish_slide`) · 487~550행(`_settlement` · T875) · 724~830행(T867의 방 다루기); `tests/stage_motion_tests.gd` 276~285행(`_spawn_duel`) · 391~420행(`_check_clock`의 `_update_views` 부름); `tests/breath_measure.gd` 1~22행(`points`); `scripts/ui/client_motion.gd` 36~60 · 95~118행; `scripts/duel/duel_scene.gd` 165~210 · 352~374(`_display_time`이 흐르는 자리) · 450~460행; `scripts/duel/opponent_view.gd`는 775~852행(`_pose_for`)만.
- **흐름**: 설계 결정 7486의 ①~⑧ 그대로. 주인 표의 "멈춤을 읽는 칸"이 코드와 다르면 표를 고치지 말고 보고(메인이 7487로 가른다). 상대 01이 아닌 다른 상대 · 다른 무대로 넓히지 않는다.
- **완료 확인**: check 한 줄 → `ambient_motion_tests` 안 T862~T867 · T874 · T875 PASS, `T874 total ms` ≤ 3000(넘으면 기록). T874가 한 주인에서 걸리면 7487.
- (조건부) **C1b**: 7487 (가)의 고침 — 그 파일 하나, check, 창 해시(verifier, 아래 V의 차례 안에서).

### V1 — 프레임 시간(verifier, Haiku)
- 차례: 메인이 `tests\wait_turn.ps1 -Name arttools -MaxWaitSec 0`을 **백그라운드로** 걸어 "TURN"을 받은 뒤 verifier를 부르고, 끝나면(실패해도) `-Release`. check를 돌리는 동안에는 차례를 쥐지 않는다.
- verifier 지시: 명령 하나씩, 각 timeout 175000, 출력은 `%TEMP%\bravi-G13\probe\<이름>.txt`(UTF-8)로 돌리고 `probe,` 줄과 `RESULT:` 줄을 글자 그대로 돌려준다. 판정은 하지 않는다(메인이 띠를 셈).

| # | 명령(작업 폴더 `C:\godot\bravi-arttools`) | 기대 줄 |
|---|---|---|
| P1 | `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-arttools\tests\run_motion_reel.ps1 -Mode probe -Scene counter-pair -First on -Out "$env:TEMP\bravi-G13\probe\cp-on"` | `probe,counter-pair,on,…` · `probe,counter-pair,off,…` 두 줄 + `RESULT: OK (probe, …)` |
| P2 | 같은 명령 `-First off -Out …\cp-off` | 같은 두 줄(차례만 반대) + `RESULT: OK` |
| P3 | `… -Mode probe -Scene stage -First on -Out "$env:TEMP\bravi-G13\probe\st-on"`(`-Stages` 기본 넷) | `probe,stage-alley|court|piazza|dock,on|off,…` 여덟 줄 + `RESULT: OK` |
| P4 | 같은 명령 `-First off -Out …\st-off` | 같은 여덟 줄 + `RESULT: OK` |

- P1이 `counter-pair probe lines 0`류로 `RESULT: FAIL`이면 P1 · P2를 `-Scene counter`로 바꿔 다시(손님 + 방 — 보고서에 짝을 못 쟀다고 한 줄). 그 밖의 FAIL은 줄을 들고 멈춤.
- **완료 확인**: 메인이 7488의 띠를 장면 다섯(카운터 쪽 하나 + 무대 넷)마다 셈 — 평균 · `TIME_PROCESS` 둘 다 ≤ 1.0ms. 줄 열둘을 7494b와 보고서 2번에 그대로.

### C2 — 문서(구현자 하나 · 글만) — 커밋 C2
- **읽을 범위**: `docs/STYLE_BIBLE.md` 741~797행만, `docs/style/tools/README.md` 1~50행, `assets/MANIFEST.md`는 Grep(`art/clients/blink/` · `art/stages/`)만, `docs/BACKLOG.md`는 Grep `^- G12b-5`로 자리를 찾아 그 둘레 10행, `docs/HANDOFF_BOARDS.md` 592~620행, `docs/HANDOFF.md`는 Grep `그림 곁 갈래`로 그 문단만, `docs/PROGRESS.md`는 끝 40행, 로드맵 `G07-animation-roadmap.md` 110~116행, `docs/DECISIONS.md`는 Grep `^- 7484e`로 그 줄 둘레만.
- **바이블**(7489) — 795행 뒤 · `## 16.` 앞에 빈 줄을 두고 아래를 **평문으로** 넣는다(아래의 `> ` 인용 표시는 이 계획의 들여쓰기일 뿐이니 바이블에는 `> `를 빼고 넣는다 · 메인이 V1 · T874 값을 보고 숫자만 다듬을 수 있음):

  > **대기의 숨 · 배경의 움직임**(계획 G07~G13, 결정 7386~7397 · 7400~7494): 위 규칙 1을 인물과 배경 전체로 넓힌다. 움직임의 값은 화풍 명세가 아니라 데이터(`data/ambient_motion.tres` · `data/stage_motion/` · 상대 그림 데이터의 `idle_breath_period` · `idle_breath_scale`)와 그 상한을 지키는 테스트(T865 · T869 · T871 · T873)가 정본이다 — 아래 수는 상한이고, 바꾸려면 결정 한 줄과 테스트를 함께 고친다.
  >
  > 1. **문 하나**: 인물과 배경의 잔움직임은 모두 설정 읽기 탭의 "움직임" 한 칸으로 멈춘다(결정 7387 · 7404). 테스트 · 찍기 · 봇은 늘 멈춘 그림을 본다. 타격감의 흔들림 · 번쩍임과 손님이 미끄러져 들어오는 것은 판의 읽기를 돕는 표시라 이 칸에 묶지 않는다(7391). 새 움직임은 T874의 주인 표에 줄을 더해야 테스트를 지난다(7486).
  > 2. **시계와 시작**: 주인마다의 표시 시계만 쓴다 — 셰이더의 내장 시계 · 끝없이 도는 트윈 · 파티클 노드는 쓰지 않는다(7388). 문이 닫히면 재질 · 층 · 장을 만들지 않고, 열려도 모든 파형은 시각 0에서 0이다(7389). 결투의 움직임은 결투 멈춤 · 타격 멈춤과 함께 선다.
  > 3. **상대의 숨**: 대기 · 방심의 목표 포즈에만 더한다(7392). 예비 동작의 첫 구간(진행 0~0.2) 안에 섞여 사라지고, 그 뒤의 읽는 구간 · 회수 · 무너짐 · 붙들기는 숨이 없는 그림과 같다(T868). 박자는 공격 때와 무관하다. 상한은 주기 3.2~4.0초, 어깨 2.0 · 고개 1.0도 · 칼 1.5도 · 팔 1.0도(7427), 화면에서 칼끝 5 · 손 3 · 머리 3px, 그리고 그 상대의 가장 작은 예비 동작 첫 움직임과 대기 → 방심 차이의 각 4분의 1 아래(7431). 상대마다 주기를 달리한다(7430).
  > 4. **손님**: 통짜 그림의 `Portrait`만 움직이고 손님의 자리는 그대로다(7393). 숨은 머리를 통째로 3px 들고, 서기와 까딱임은 카운터에서만(까딱임은 말이 흐를 때만), 짝은 숨만 반 주기 늦게, 정산은 숨과 깜빡임만(7405 · 7444). 깜빡임은 0.12초, 감은 눈 장은 눈 상자 밖이 원 그림과 같은 화소다(7417 · 7445).
  > 5. **방**: 빛의 일렁임은 방 그림 위 · 손님 아래에만, 밝기 흔들림 4% 아래 · 2Hz 아래(7394 · 7418 · 7420).
  > 6. **무대 층**: 결투 배경 층 안 무대 그림 바로 뒤에만 둔다 — 상대 · 고리 · 글 · HUD를 덮지 못한다. 가운데 띠(화면 x 393~887)는 비우고, 세기의 위 한계는 화소 12 · 평균 7.65, 밝기 흔들림 3Hz 아래, 가운데를 가로지르는 안개는 쓰지 않는다(7394 · 7454 · 7455 · 7461). 은은함이 뜻이라 "안 보임"도 받아들인다(7464a).
  > 7. **무대 물체**: 원 그림에서 오리고 드러난 자리를 메운 바탕을 따로 둔다 — 원 그림 파일은 바꾸지 않는다(7395). 물체마다 축을 중심으로 흔들리고 이동은 6px 아래(지금 넷 모두 약 2.3px — 7478a · 7484e), 조용한 상자(화면 x 433~847) 밖, 무대마다 넷까지(7469 · 7471).

- **README · MANIFEST**(7490), **BACKLOG** `G13-1`~`G13-3`(+ 나온 것 `G13-4`~)(7491) — `G12b-5` 뒤.
- **판 S-G13**(7492) — `HANDOFF_BOARDS.md`의 S-G12b 블록 뒤에 `### 판 S-G13 — 한 바퀴(계획 G13, 2026-12-… — 답을 기다림, 답이 없으면 기본값 · 결정 7492)` + 볼 것 · 물음 · 옮기는 곳 · S-G9 한 줄.
- **DECISIONS** 7485~7494 + 7494a · b(한 결정 한 줄), **PROGRESS** 끝 한 문단, **HANDOFF** G 문단(다음 = "사용자가 고름" — 아래 결정 필요 항목을 옮김), **로드맵** 114행 G13 줄에 끝 표시, **보고서** `docs/reports/G13-motion-audit.md`(CLAUDE.md 10장 다섯 절 — 주인 표의 결과 · V1 줄 열둘 · 띠 값 · check027 앞뒤 · MANIFEST 센 수).
- **완료 확인**: 메인이 `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-arttools\docs\style\tools\check027.ps1`를 C2 **앞**(바탕)과 **뒤**에 돌려 `V1 missing-count` · `V2 missing-outside` · `V7 missing-count` · `V8 … ok`가 같은지 견줌(앞보다 나빠지면 그 줄을 고침). 문서만이라 check는 `Ignore`로 0 — 돌리지 않는다.

### 끝 — `-Full`(메인) · C3
- check 한 줄에 `-Full`. `PARTIAL`이면 다시.
- **완료 확인**: `-Full` OK(fast ALL PASS · stats · smoke · counter · storygold · storygold100 · 상대 57 · 패턴 125 · UI 165 same). C3 = 7494c 한 줄 + 보고서 2번에 트리 해시(문서만, 커밋).

## 위험

- **설정 화면이 자동 로드에 걸림**: `SettingsScreen.open`이 자동 로드에 다른 칸(화면 · 소리)을 적용할 수 있다 — 러너에서 `window_locked`가 참이고 `path = ""`라 창 · 파일은 안 바뀌는 것이 기대. T874 끝에 화면을 닫고 해제하며, 다음 테스트가 걸리면 `settings.set`으로 내리는 길로 바꾸고 [칸]은 T862가 지킨다고 적는다(되돌리기 쉬움).
- **헛시험**: 켬 구간에서 한 주인이 안 움직이면(데이터가 0 · 페이드가 길어서) "멈춤"을 증명하지 못한다 — 표의 마지막 열이 막는다. 180걸음에 안 움직이면 걸음을 늘리지 말고 값(페이드 · 주기)을 줄에 적어 보고.
- **probe의 흔들림**: 띠는 두 순서의 평균 차라 한쪽 치우침은 지워지지만, 다른 세션의 Godot가 한 구간에만 겹치면 튈 수 있다 — 한 번 다시 재는 문(7488).

## 사용자 결정 필요

- **판 S-G13**(7492): 가 끝 / 나 아직 멈춰 보이는 곳 — 기본 가. 답이 없어도 닫고 다음으로 간다.
- **G13 뒤의 다음**(움직임 로드맵 G07이 여기서 끝난다 — 묶음의 범위라 사용자가 고른다): ① G06b(다른 상대의 쳐내진 팔 — BACKLOG G06-2, 사용자 답 뒤로 미뤄 둔 것) ② G02-1(`partsclient.ps1`을 다른 상대로 확인 — 도구) ③ 2막 그림 꾸러미 100b~(이 가지에 `docs/story/act2-faces.md`가 없다 — 뼈대 가지의 099를 받아야 시작) ④ BACKLOG `G13-1`~`G13-3`(내 손의 흔들림 · 무너짐의 헐떡임 · 보이는 촛불) 가운데 하나 ⑤ 갈래 G를 쉼. 답에 따라 다음 계획 번호(G06b / G14 …)와 결정 구간(움직임 밖은 7500~7519, 로드맵 222행)이 정해진다.
- 7487 (나)가 생기면 G13b가 위 ①~⑤보다 앞선다(메인이 대신 고름 — 묶음 안).
