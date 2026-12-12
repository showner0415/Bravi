# 계획 G08b: 깜빡임 시범(피포) + 방(카운터 · 정산 · 폐점)의 빛 일렁임과 먼지

- 버전: **v1** (2026-12-13)
- 개발 단계: CLAUDE.md 9장 — 끝난 4단계(아트)의 덧그림, 그림 곁 갈래 G(결정 7300 · 7308)의 로드맵 `docs/plans/G07-animation-roadmap.md` v1.1의 둘째 계획. 어느 단계로도 넘어가지 않는다. 판정 · 뇌 · 의뢰 채점 · 일정 · 날 목록 · 장 · 매듭 · 플래그 · 골든 · 상대 `tiers` **0줄**. `scripts/commission/counter.gd` **0줄**, `scripts/day_ui.gd` **1줄**.
- 작업 트리: `C:\godot\bravi-arttools`, 가지 `tools-art`(머리 `a09ce1f` — G08 끝). **모든 경로는 이 나무 기준**(`C:\godot\bravi`는 옛 나무라 보지 않는다). 차례표 이름 `arttools`. 믿는 바탕 트리 `8c82c44`(G08 C2 · C3의 `check.ps1` OK). 작업 폴더 `%TEMP%\bravi-G08b\`(저장소 밖).
- 번호: 결정 **7415~7424**, 테스트 **T866~T867**(로드맵 "번호 구간"). 판 **S-G8**(이 계획 끝에 연다).
- 생성: **0장**. 감은 눈 장을 `facetouch.ps1`로 못 만들 때만 1장, 기술 실패면 다시 1장(상한 2). 생성은 메인이 Codex CLI(`gpt-6.2-sol` · `high`)로, 돌리기 전에 장 수를 알린다.
- 검토: tech 하나(로드맵 표 — 판정 · 일정 · 글이 안 걸림).

## 근거

- 로드맵 `G07-animation-roadmap.md` v1.1: 4절 표 G08b 줄(108행), "### G08b"(128~131행 — 할 것 ①~③ · 완료 기준 ①~⑤), 2절 "공통 틀" 1~7(문 · 시각 0 · 시계 · 데이터 · 새 파일), 판 S-G8(163행), 닿는 파일 표(192 · 193행 — `day_ui.gd` `add_room` 1~2줄), 결정 7387~7397(특히 7389 시각 0 · 7393 감은 눈 장의 관례 · 7394 방의 층은 `Room` 위 · 손님 아래 · 밝기 흔들림 ≤ 4%), 번호 나눔(222 · 223행).
- G08이 세운 틀(계획 `docs/plans/G08-ambient-frame.md` v1, 보고서 `docs/reports/G08-ambient-frame.md`, 결정 7400~7414 — `docs/DECISIONS.md` 4897~4911행):
  - 문 `AmbientMotion.on()` · `force_unlocked` · `data()` · 파형 `breath` · `bump`(`scripts/ui/ambient_motion.gd`).
  - 데이터 `AmbientMotionData`(`scripts/ui/ambient_motion_data.gd` 24행 — 무리 "손님 숨" · "서기" · "까딱임" · "짝"), `data/ambient_motion.tres`(이미 `impact.psd1` FullFast). 새 칸은 이 계획이 `@export_group`으로 더한다(7405).
  - `ClientMotion`(`scripts/ui/client_motion.gd` 152행): `attach(client, role)` 29~50행(처음 값 적기 42~45행), `freeze_at(t)` 66~71행, `advance` 74~92행, `_engage` 109~112행, `_rest` 115~121행, `_apply` 139~151행. 손대는 것은 `Portrait`의 `position.y` · `rotation` · `pivot_offset` · `material`뿐(7406) — 이 계획이 `texture`(깜빡임 동안만)를 더한다.
  - 테스트 `tests/ambient_motion_tests.gd`(조각 D): `NEW_FILES` 12~15행 · `BANNED` 16행(`"TIME"` · `"get_ticks"` · `"create_tween"` · `"set_loops"` · `"Particles"` · `"core.time"` — 새 파일 소스에 이 글자가 있으면 T863 실패. **셰이더 uniform 이름에 `TIME`이 든 낱말을 쓰지 않는다**), `PIPPO_PATH` 10행(`carnival_1.tres`), `PAIR_PATH` 11행, T862~T865 29~32행.
  - 녹화 도구 `tests/motion_reel.gd`(164행): 장면 `SCENES` 10~13행(`counter` = 피포 · `counter-pair` = `pair_hatter`), `_step_phase` 87~113행(위상 장 `phase-<scene>-<k>.png`, k = 0~3), `_freeze` 116~121행(`Client` · `Partner`의 `Motion.freeze_at`), `_step_reel` 124~129행(줄 `reel,<scene>,<frames>`), `_step_probe` 132~152행(켬 구간 먼저 → `motion_on = false` → 멈춤 구간), `_print_probe` 155~157행. `tests/run_motion_reel.ps1`(인자 `-Mode phase|reel|probe` · `-Scene counter|counter-pair|all` · `-Out` · `-Seconds` · `-Fps` · `-Ext`(처음 avi), 판정 77~119행). 둘 다 `impact.psd1` Ignore.
- G08이 넘긴 것(BACKLOG 992~996행): G08-1 창 해시는 앞 · 뒤 커밋을 같은 때 이어 찍는다(`counter-` 38장이 같은 커밋에서도 찍은 때에 따라 달랐다) · G08-2 `run_client_shots` 26장은 흔들려 해시 견줌에 못 쓴다 · G08-3 probe 켬 16.1ms(가장 긴 143ms) · 멈춤 6.9ms · G08-4 까딱임이 몸 전체가 옆으로 밀리는 꼴(축이 그림 아래 가운데) — 판 S-G8.
- 코드의 사실(2026-12-13, 이 나무에서 읽음 — 구현자는 아래 범위만 읽는다):
  - `scripts/day_ui.gd`: `CLIENT_POS` (120, 164) 28행, `CLIENT_ART_RECT` (−40, −44, 300, 450) 30행 → 화면의 손님 그림 상자 x 80~380 · y 120~570. `COUNTER_ROOM_PATH` 33행(`res://assets/art/counter/room.png`), `SCABBARD_WALL_RECT` 39행, `COUNTER_FRONT_Y` 540 41행. `add_room` 300~308행 — 그림이 없으면 들보(`add_beams`)로 일찍 나가고, 있으면 `Room`(305행) 뒤에 조건부 `ScabbardWall`(306~308행). `add_room`을 부르는 곳은 셋(`counter.gd` 156 · `settlement.gd` 98 · `closing.gd` 140).
  - `scripts/commission/counter.gd`: `SLIDE_TIME` 0.45 8행, 짝 `ClientMotion.attach` 218행, 손님 226행, `ClientMotion.follow` 523행. 이 계획은 고치지 않는다.
  - 피포: `assets/art/clients/pippo.png` 450×675. G05의 손질 데이터 `docs/style/samples/G05-client-pippo-face.psd1` — 선 색 `#332014`, 눈 · 눈썹 둘레 `Stamp.Rects` `172,225,280,266`, 얼굴 힌트 `FaceHint` `134,215,309,378`. 피포의 눈은 "눈 자리 위쪽에 붙은 비낀 점"(시치미, 바이블 137 · 159행).
  - 바이블 4절 표(139 · 149행): "위로 굽은 짧은 선 둘"은 **자부 · 순박의 웃음기로 감은 눈**이다 → 깜빡임의 감은 눈은 그 꼴이 아니어야 한다(7416).
  - `facetouch.ps1`(`docs/style/tools/`): 덮개 키 `EraseRects` · `Arcs`('ax,ay,cx,cy,bx,by,width') · `LineColor` · `Stamp`, `-Verify -Base -Img -Allow [-Line -Fill -Shade] [-Protect]` → `outside_changed` · `inside_changed` · `foreign_color` · `allow_hits`. 저장소에 쓰지 않는다(`-Out`은 저장소 밖), 같은 입력 → 같은 바이트.
  - 그림 폴더를 훑는 테스트: `tests/counter_art_tests.gd`의 `PORTRAIT_DIR`(56행)는 하위 폴더 없이 훑는다(T167 · T176) → `blink/` 아래의 장은 걸리지 않는다. `tests/impact.psd1` 38행 규칙 `clients`(`assets/art/clients/*` → UI `counter-`).
  - 피포가 서는 UI 찍기 장은 없다(G05 근거 19행) — 감은 눈 장이 생겨도 UI 장은 안 바뀐다(어차피 잠긴 찍기에서는 깜빡이지 않는다).

## 목표와 범위

**확인할 결과**
1. `assets/art/clients/blink/pippo.png` — 피포의 감은 눈 장. 원 그림과 크기 · 알파가 같고 바뀐 화소는 눈 상자 안뿐(`-Verify` `outside_changed=0`), 눈 판정에서 같은 사람의 선 · 색이고 웃음기 눈(자부)으로 읽히지 않는다.
2. 잠기지 않은 카운터에서 피포가 정해진 차례로 깜빡인다(0.12초, 간격 2.5~6초, 8초 녹화에 둘 이상). 감은 눈 장이 없는 손님은 안 깜빡인다.
3. 카운터 · 정산 · 폐점의 방 그림 위(손님 · 카운터 앞 띠 아래)에 화면 밖 촛불의 빛 웅덩이가 일렁이고(밝기 ≤ 4%, 2Hz 이하) 그 빛 속에 먼지가 떠다닌다(점 ≤ 40, 알파 ≤ 0.35).
4. 잠긴 실행 · "움직임 멈춤"에서는 둘 다 아무것도 안 붙는다 — 테스트 PASS, UI 헤드리스 · 창 찍기 **전부 SAME**(이 계획에서 바뀌는 UI 장은 없다).
5. 판 S-G8을 연다(녹화 둘 + `play.ps1`).

**범위 밖**: 피포 밖 서른하나의 감은 눈 · 정산 화면 손님의 숨 · 판 S-G8의 답을 값에 옮기기(G10), 까딱임의 축 바꾸기(G08-4 — 판에서 묻고 G10이 옮김), 결투 쪽(G09 · G11~), 보이는 촛불 그림. `counter.gd` · `settlement.gd` · `closing.gd` · `settings*.gd` · `run_tests.gd` · `impact.psd1` 0줄.

## 설계 결정

- **7415 범위와 나눔**: 로드맵 G08b 그대로. 고치는 기존 파일은 게임 쪽 넷(`client_motion.gd` · `ambient_motion_data.gd` · `data/ambient_motion.tres` · `day_ui.gd` 1줄)과 도구 · 테스트 셋(`ambient_motion_tests.gd` · `motion_reel.gd` · `run_motion_reel.ps1`), 새 파일 넷(`blink-pippo.psd1` · `blink/pippo.png` · `room_motion.gd` · `room_light.gdshader`). 테스트는 G08의 파일에 더해 `run_tests.gd` · `impact.psd1`을 안 고친다. 커밋 다섯(C1 감은 눈 장 / C2 깜빡임 / C3 방의 빛과 먼지 / C4 녹화 도구 / C5 문서 · 판). 차례는 로드맵대로 깜빡임 먼저 — 그림이 막혀 생성으로 가면 메인이 장 수를 알리는 동안 C3을 먼저 해도 된다(파일이 안 겹침, 위임).
- **7416 감은 눈 장**: 덮개 `docs/style/tools/blink-pippo.psd1`(로드맵 7393의 자리) — `LineColor '#332014'`, `EraseRects` = 피포의 두 눈 점(+ 2px 여유, 눈썹 · 코 · 모자 선과 안 겹침), `Arcs` = 두 눈 자리에 짧은 눈꺼풀 선 하나씩. 꼴: 길이는 그 눈 점 폭의 1.5~2배, **가운데가 양 끝보다 1~2px 아래로 처진 거의 곧은 선**(제어점이 아래) — 위로 굽은 선(∩)은 자부 · 순박의 웃음기 눈(바이블 139 · 149행)이라 쓰지 않는다. 높이는 눈 점의 가운데, 굵기는 그 얼굴의 눈썹 획 굵기. 입력은 지금 `assets/art/clients/pippo.png`(G05 뒤), 출력 `%TEMP%\bravi-G08b\blink\final.png` → `assets/art/clients/blink/pippo.png`. 덮개를 한 번 고쳐 다시 해도(생성 0) 눈 판정이 "얼룩 · 다른 손"이면 **생성 1장**: 넣는 그림 `docs/style/basis/client-pippo-face.png`(지금 피포 눈 획의 원본, G05), 프롬프트 `docs/style/prompts/G08b-pippo-blink1.txt`(G05 `G05-pippo-face1.txt`의 꼴, 바꾸는 줄은 "두 눈만 감김 — 처진 짧은 눈꺼풀 선, 웃음기 없음, 그 밖은 하나도 안 바뀜"), 호출 `docs/style/tools/run-codex.ps1 -Plan G08b -G pippo -Name blink1 -Images <절대 경로>`, 원본은 `docs/style/basis/client-pippo-blink.png`, 덮개는 `Stamp @{ Src = 'docs/style/basis/client-pippo-blink.png'; Rects = <눈 상자>; FaceHint = '134,215,309,378' }`(G05 덮개의 꼴). 기술 실패(빈 장 · 다른 사람)면 다시 1장. 되돌리기 쉽다(장 한 장 · 덮개 한 장 — 지우면 안 깜빡일 뿐).
- **7417 깜빡임**(`ClientMotion`): 감은 눈 장 = `Portrait.texture.resource_path`의 폴더 + `/blink/` + 같은 파일 이름(로드맵 7393). `attach`가 `ResourceLoader.exists`로 찾아 있으면 `load`해 쥐고(문이 닫혀 `attach`가 null이면 찾지도 않음), 없으면 깜빡임 없음. 차례는 **파일 이름으로 씨를 둔 정해진 차례**: `RandomNumberGenerator`의 `seed = <파일 이름>.hash()`(무작위 아님 — 같은 이름은 늘 같은 차례), 첫 감음은 붙은 뒤 `blink_first_min`~`blink_first_max`(0.8~1.8초), 그 뒤 간격 `blink_every_min`~`blink_every_max`(2.5~6초), 감은 동안 `blink_time`(0.12초) `Portrait.texture`를 감은 눈 장으로 바꿔 끼우고 끝나면 되돌린다. 말하는 동안 · 까딱임 · 서기 동안에도 그대로(로드맵). 짝(`role = partner`)도 장이 있으면 깜빡인다(지금은 짝의 장이 없다). 첫 감음의 창(0.8~1.8초)은 로드맵에 없는 이 계획의 덧값이다 — 까닭: 로드맵 완료 기준 ⑤ "8초 녹화에 깜빡임 둘 이상"이 간격만으로는 못 지켜진다(6 + 6 > 8). `blink_first_max + blink_every_max ≤ 7.8`을 데이터 상한으로 둔다(데이터 한 파일 — 되돌리기 쉬움). 문이 닫히면(`_rest`) 감은 눈이었어도 처음 텍스처로 되돌리고, 다시 열리면 차례를 이어 간다. `freeze_at(t, eyes_closed := false)` — 녹화 도구가 감은 위상 장을 찍는다. `is_blinking() -> bool`(녹화의 깜빡임 셈) · `has_blink() -> bool`.
- **7418 데이터 칸**(`AmbientMotionData`에 `@export_group` 셋, 처음 값은 판 S-G8이 고친다 — 임시):

  | 무리 | 칸 | 처음 값 | 상한(T866 · T867) |
  |---|---|---|---|
  | 깜빡임 | `blink_time` | 0.12초 | 0.08~0.20 |
  | | `blink_first_min` · `blink_first_max` | 0.8 · 1.8초 | 0 < min ≤ max |
  | | `blink_every_min` · `blink_every_max` | 2.5 · 6.0초 | `blink_time` < min ≤ max, `blink_first_max + blink_every_max` ≤ 7.8 |
  | 방의 빛 | `room_light_center`(화면 px) | (560, 220) — 작업 0c가 고침 | 웅덩이 상자가 화면 안에 걸침 |
  | | `room_light_radius`(px) | 260 | 80~400 |
  | | `room_light_color` | (1.0, 0.82, 0.55) | 불투명 |
  | | `room_light_amp`(알파의 상한 = 밝기 변화의 비) | 0.03 | ≤ 0.04 |
  | | `room_light_hz_a` · `room_light_hz_b` | 0.7 · 1.7Hz | 각각 0.5~2.0 |
  | | `room_light_mix`(a의 몫) | 0.6 | 0~1 |
  | 먼지 | `dust_count` | 28 | 0~40 |
  | | `dust_alpha` | 0.25 | ≤ 0.35 |
  | | `dust_size_px` | 2.0 | 1~3 |
  | | `dust_rise_px`(초당 오름) | 6.0 | ≤ 12 |
  | | `dust_sway_px` · `dust_sway_hz` | 10 · 0.15Hz | ≤ 16 · ≤ 0.5 |
  | | `dust_fade_in`(초) | 1.5 | > 0 |

- **7419 방의 층 `RoomMotion`**(새 `scripts/ui/room_motion.gd`, `class_name RoomMotion extends ColorRect`, 노드 이름 `RoomLight`):
  - `static func attach(parent: Control) -> RoomMotion` — `AmbientMotion.on()`이 거짓이거나 `AmbientMotion.data()`가 null이면 **아무것도 안 붙이고** null(7389). 붙일 때 자리 · 크기 = 웅덩이 상자(`center ± radius`, 화면 1280×720으로 자름), `mouse_filter = MOUSE_FILTER_IGNORE`(뒤의 버튼 · 말풍선 클릭을 막지 않게), `color = Color.WHITE`, 제 `ShaderMaterial`(나눠 쓰지 않음). 먼지 씨앗 자리(`dust_count`개, 상자 안 UV)는 **GDScript가** `RandomNumberGenerator`(seed 고정 값 `&"room_dust".hash()`)로 한 번 정해 uniform 배열로 넘긴다 — 셰이더의 `sin` 해시는 그래픽 카드마다 달라질 수 있다.
  - 부르는 줄: `day_ui.gd` `add_room`의 **맨 끝 한 줄** `RoomMotion.attach(parent)`(308행 뒤 — `Room` · `ScabbardWall` 다음, 그림이 없어 일찍 나가는 길에서는 안 붙음). 그래서 차례는 `Room` < (`ScabbardWall`) < `RoomLight` < `Client` < `CounterFront`이고 카운터 · 정산 · 폐점이 한 줄로 다 얻는다. 로드맵의 "`Room` 바로 위"와 한 칸 다른 까닭: 칼집(`ScabbardWall`)도 벽에 걸린 방의 일부라 빛을 같이 받는 편이 맞고, 줄이 하나로 끝난다.
  - 시계는 이 노드의 `_process(delta)` 누적 하나(7388 · 7402). `func advance(delta)`(테스트가 직접 부름): 매번 `AmbientMotion.on()`을 보고 거짓이면 `visible = false` · 시계 멈춤, 참이 되면 `visible = true` · 이어 감. `func freeze_at(t)`(녹화 도구만).
  - `static func flicker(t, hz_a, hz_b, mix) -> float` = `mix·sin(2π·hz_a·t) + (1 − mix)·sin(2π·hz_b·t)`(−1~1, f(0) = 0), `static func dust_env(t, fade) -> float` = `smoothstep(0, fade, t)`(f(0) = 0). 셰이더와 같은 식 — 테스트가 f(0) = 0을 본다.
- **7420 셰이더** `scenes/ui/room_light.gdshader`(canvas_item, uniform만 — `TIME` 없음, 이름에 `TIME` 글자 없음): uniform `t_now` · `light_center`(상자 안 px) · `light_radius` · `light_color` · `amp` · `hz_a` · `hz_b` · `light_mix` · `dust_seeds[40]`(vec2, 상자 UV) · `dust_n` · `dust_alpha` · `dust_size` · `dust_rise` · `dust_sway` · `dust_sway_hz` · `dust_fade` · `box_size`.
  - 빛: `pool = 1 − smoothstep(0.35, 1.0, d / light_radius)`, `w = flicker(t_now)`, `a_l = pool · amp · |w|`. w ≥ 0이면 `light_color` 쪽으로, w < 0이면 검정 쪽으로 알파 `a_l` — 어느 화소든 바뀌는 양 ≤ `amp` × 255(4%면 10.2). 주파수는 hz_a · hz_b(≤ 2Hz)뿐이라 3Hz 넘는 번쩍임 0.
  - 먼지: `for i in 0..39`(상수 고리, `i >= dust_n`이면 멈춤), 자리 = 씨앗 + (sway·sin(2π·sway_hz·t + i), −rise·t)를 상자 안으로 감음(mod). 상자 가장자리 24px 안에서 알파를 0으로 낮춰 감길 때 튀지 않음. 점 = `1 − smoothstep(size·0.5, size, 거리)`, `a_d = dust_alpha · 점 · pool · dust_env(t_now)` — 반짝임(밝기 깜빡임) 없음.
  - 합: `COLOR = vec4(빛과 먼지를 섞은 색, a_l + a_d·(1 − a_l))`. t = 0이면 w = 0 · env = 0이라 알파 0 — 문이 열려도 붙는 순간 화소가 지금과 같다(7389).
- **7421 녹화 도구의 덧칸**(`motion_reel.gd` · `run_motion_reel.ps1`, Ignore 파일):
  - `_freeze(k)`가 `RoomLight`(있으면)도 `freeze_at(t)`. phase는 k = 0~3 뒤에 **감은 장 하나** — 손님 `Motion.has_blink()`가 참이면 `freeze_at(0.25·주기, true)`로 `phase-<scene>-blink.png`와 줄 `phase,<scene>,blink,…`, 거짓이면 줄 `phase,<scene>,blink,none`(장 없음). ps1 판정: `counter` PNG 다섯 · `counter-pair` 넷.
  - reel은 매 프레임 `Client/Motion.is_blinking()`이 거짓 → 참이 되는 횟수를 세어 줄을 `reel,<scene>,<frames>,<blinks>`로. ps1 판정: `counter`는 blinks ≥ 2, `counter-pair`는 0(장이 없다).
  - probe에 `--first=on|off`(ps1 `-First on|off`, 처음 값 on = 지금과 같음). `off`면 카운터를 **켠 채 만든 뒤**(꺼진 채 열면 노드가 안 붙는다 — 7406) 첫 프레임에 `motion_on = false`로 놓고 멈춤 구간 → `true` → 켬 구간. 줄 꼴은 그대로(켬 · 멈춤이 순서만 바뀜). 까닭: G08 probe의 켬 구간은 늘 앞이라 말이 흐르는 처음 몇 초(글 흐름 · 소리)와 움직임이 섞였다(G08-3) — 순서를 뒤집어 갈라 본다.
- **7422 확인**: 커밋마다 `check.ps1`(메인). 창의 화소는 **앞 · 뒤 커밋을 같은 때 이어 찍은** 창 해시(verifier, G08-1 — 바탕을 미리 찍어 두지 않는다), 흔들림은 앞을 한 번 더 찍어 가른다. `run_client_shots`(G08-2)는 쓰지 않는다. 녹화 · 위상 장 · probe는 verifier가 한 차례에, 눈 판정은 그림 준비 sonnet 에이전트, 창의 매끄러움은 판 S-G8의 사용자 눈(로드맵 지시 — 이 계획은 playtester를 넣지 않는다). 계획 끝은 G08b → G09로 번호가 바뀌니 **`-Full`을 C5 커밋 앞에**(CLAUDE.md 11장).
- 7423 · 7424: 실행 중 달라진 것 · probe의 결론(G08-3을 닫거나 남김) — C5가 쓴다.

## 작업 목록

구현자(Sonnet)는 아래 "읽을 범위"만 읽는다. `day_ui.gd`는 크니 Grep `func add_room`으로 자리를 찾아 296~310행만 읽는다. 새 이름(`RoomMotion` · `RoomLight` · `is_blinking` · `has_blink` · `blink_` · `room_light_` · `dust_`)은 쓰기 전에 Grep으로 겹침이 0인지 본다. Edit로만 고치고 고친 뒤 다시 읽지 않는다. 범위 밖에서 걸리는 것은 고치지 말고 보고만. 커밋은 각 묶음의 확인이 OK인 뒤 메인이 한다(차례: 0 → C1 → C2 → C3 → C4 → V4 · V5 → C5 → 판).

### 작업 0 — 코드 앞

| # | 무엇 | 어떻게 | 완료 확인 |
|---|---|---|---|
| 0a | 피포의 눈 재기(그림 준비 sonnet 에이전트, 새로 · Godot 없음) | 입력 `assets/art/clients/pippo.png`. ① 얼굴 상자 `134,215,309,378`을 4배로 키운 잘라 낸 장을 `%TEMP%\bravi-G08b\look\`에 만들어 본다. ② PowerShell로 `172,225,280,266` 안에서 선 색 `#332014` 가까운(각 채널 ±40) 화소의 8-연결 덩이와 그 상자를 뽑는다 → 눈 점 둘 · 눈썹 둘을 꼴로 가른다. ③ 얼굴 살의 가운데 색(Fill)과 눈 둘레의 가장 어두운 살빛(Shade)을 잰다. ④ 7416의 꼴로 덮개 초안(`EraseRects` = 눈 점 상자 + 2px, `Arcs` = 두 눈꺼풀 선, 굵기 = 눈썹 획 굵기)과 `-Protect` 상자(눈썹 · 코 · 모자 선)를 낸다. 저장소에 쓰지 않는다. | 판정 줄: 눈 점 상자 둘 · 눈썹 상자 둘 · Fill · Shade · 덮개 초안 · Protect. 눈 점 상자가 눈썹 상자와 겹치면 멈추고 메인에 |
| 0b | 그림 놓을 자리 · probe 다시 재기(verifier, Godot 차례 한 번) | 메인이 `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-arttools\tests\wait_turn.ps1 -Name arttools -MaxWaitSec 0`을 **백그라운드로** 걸어 "TURN"을 받고 verifier에 넘긴다(끝나면 실패해도 `-Release`). verifier(명령 하나씩, timeout 175000, 출력은 UTF-8 파일): ① `tests\run_motion_reel.ps1 -Mode probe -Scene counter -Out %TEMP%\bravi-G08b\probe0a` ② 같은 명령을 `probe0b`로 한 번 더(G08-3 — 되풀이되는지) ③ `-Scene counter-pair`로 `probe0c` ④ 자리 잡기용 장 셋 `tests\run_ui_shots.ps1 -Shots %TEMP%\bravi-G08b\look\ui -Filter counter-pages-first,settle-hurt,closing-injury`(**바탕 장이 아니다** — 0c가 웅덩이 자리만 본다, G08-1) | `probe,…` 줄 넷씩 그대로 옮김(켬 · 멈춤의 프레임 수 · 평균 ms · 가장 긴 ms · process ms), ui `RESULT: OK` |
| 0c | 빛 웅덩이의 자리(그림 준비 sonnet 에이전트, 새로) | 0b ④의 세 장과 `assets/art/counter/room.png`를 보고 화면 밖 촛불의 빛이 떨어질 만한 벽 자리를 고른다. 조건: 말하는 동안 말풍선(`counter.gd` 71행 `BUBBLE_RECT` (410, 70, 830, 440) — 화면 x 410~1240 · y 70~510)에 가리지 않는 몫이 웅덩이의 절반 이상, 웅덩이 중심이 손님 얼굴(화면 x 80~380 · y 120~330) 위가 아님, 정산 · 폐점 장에서도 판 밖으로 보이는 몫이 있음. 먼지가 보일 어두운 벽이 웅덩이 안에 있음 | 판정 줄: `room_light_center` · `room_light_radius`(7418 상한 안)와 까닭 한 줄. 세 장 모두에서 안 보이면 "보이는 자리 없음"으로 메인에(메인이 손님 둘레 왼쪽 위로 정함) |

### C1 — 감은 눈 장

| # | 대상 | 고칠 것 · 자리 | 완료 확인 |
|---|---|---|---|
| 1 | 새 `docs/style/tools/blink-pippo.psd1` | 0a의 초안. 머리 주석 한 줄(G08b 7416 · 입력 `pippo.png`의 sha256 · 실행 줄). ASCII만 | — |
| 2 | 만들기(메인이 구현자에게) | `powershell -ExecutionPolicy Bypass -File docs\style\tools\facetouch.ps1 -Src assets\art\clients\pippo.png -Overlay docs\style\tools\blink-pippo.psd1 -Out %TEMP%\bravi-G08b\blink` → `-Verify -Base assets\art\clients\pippo.png -Img %TEMP%\bravi-G08b\blink\final.png -Allow <report.txt의 allow= 줄> -Line '#332014' -Fill <0a> -Shade <0a> -Protect <0a>` | `outside_changed=0` · `foreign_color=0` · `allow_hits=other:0,protect:0` |
| 3 | 눈 판정(그림 준비 sonnet 에이전트, 새로) | 원 장 · 감은 장의 얼굴 상자를 4배로 나란히(스크래치패드), 판정: ⓐ 같은 사람의 선 굵기 · 색인가 ⓑ 지운 자리에 얼룩 · 테두리가 보이는가 ⓒ 웃음기 눈(∩)으로 읽히는가 ⓓ 번갈아 볼 때 눈 밖이 튀는가 | ⓐ 예 · ⓑ 아니오 · ⓒ 아니오 · ⓓ 아니오. 어기면 덮개를 **한 번** 고쳐 2부터(생성 0). 두 번째도 어기면 7416의 생성 갈림(아래 C1g) |
| 4 | 넣기 | `final.png` → `assets/art/clients/blink/pippo.png`(새 폴더). 저장소 경로로 2를 다시 돌려 같은 sha256인지. Godot 가져오기 뒤 생긴 `blink/pippo.png.import`의 `[params]`가 `assets/art/clients/pippo.png.import`의 `[params]`와 같은지(다르면 그 절을 같게 고쳐 다시 가져옴) | 해시 같음 · `[params]` 같음 |
| 5 | `assets/MANIFEST.md` | 피포 줄(63행) 바로 아래에 `assets/art/clients/blink/pippo.png` 한 줄 — 상태 `edited`, 출처 = `pippo.png` + `facetouch.ps1` + `docs/style/tools/blink-pippo.psd1`(생성했으면 + `docs/style/basis/client-pippo-blink.png`), sha256, "눈 상자 밖 바뀐 화소 0 · 알파 같음 · 깜빡임 장(G08b)" | — |
| C1g | (생성 갈림일 때만) 프롬프트 · 생성 | 메인이 사용자에게 "생성 1장(기술 실패면 1장 더)"을 알린 뒤. 프롬프트 `docs/style/prompts/G08b-pippo-blink1.txt`를 **먼저 커밋**(C1g), 호출 7416, 원본 `docs/style/basis/client-pippo-blink.png` + `basis/README.md` 한 줄 + `docs/style/GENERATION.md` "### 계획 G08b"(호출 · 입력 해시 · 쓰거나 버림). 덮개를 `Stamp`로 바꿔 2~4 | 2 · 3의 기준 그대로 |

**C1 확인**(메인): `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn arttools -Budget 450`(전경, `PARTIAL`이면 같은 명령을 다시. 메모리가 빠듯하면 `$env:BRAVI_CHECK_FG_SEC = '480'` 뒤 `-Budget 300`). 기대 요약: `import: OK`, 고른 테스트 ALL PASS(`counter_art_tests`의 T167 · T176은 하위 폴더를 안 훑어 줄이 안 바뀜), UI `counter-*` 모두 same, 마지막 줄 `CHECK: OK [..]`.

### C2 — 깜빡임

| # | 대상 | 고칠 것 · 자리 · 읽을 범위 | 완료 확인 |
|---|---|---|---|
| 6 | `scripts/ui/ambient_motion_data.gd`(전부, 24행) | 끝에 `@export_group("깜빡임")`과 7418의 깜빡임 칸 다섯(한 줄 `##` 설명은 단위만) | T866 [데이터] |
| 7 | `data/ambient_motion.tres` | 깜빡임 칸 다섯의 값(처음 값 그대로 적음) | 같음 |
| 8 | `scripts/ui/client_motion.gd`(전부, 152행) | 7417: 칸 `_home_texture` · `_blink_tex` · `_blink_rng` · `_blink_next` · `_blink_left`. `attach` — `_home_texture = portrait.texture`(45행 곁), 감은 눈 장 찾기 · 쥐기 · 씨 · 첫 감음(50행 앞). `advance` — 말하기 · 짝과 무관하게 `_step_blink(delta)`(`_frozen`이 아닐 때, 91행 곁). `_rest` — `_portrait.texture = _home_texture`, 감는 중이면 `_blink_left = 0`. `freeze_at(t, eyes_closed := false)` — 텍스처를 감은 장 / 처음 장으로. 새 함수 `is_blinking()` · `has_blink()`. 머리 주석(3행)의 "손대는 것" 목록에 `texture`(깜빡임 동안만) | T866 [깜빡임] |
| 9 | `scripts/ui/ambient_motion.gd` | 3행 주석의 "시계는 ClientMotion의 누적뿐"을 "시계는 움직임 노드(ClientMotion · RoomMotion)의 누적뿐"으로(이 줄만) | — |
| 10 | `tests/ambient_motion_tests.gd`(읽을 범위 1~60 · 177~210 · 241~300) | 목록(29~32행 뒤)에 T866. **[그림]** `res://assets/art/clients/blink/`의 PNG마다 — 같은 이름의 원 그림이 `res://assets/art/clients/`에 있음, `FileAccess.get_file_as_bytes` + `Image.load_png_from_buffer`로 둘을 읽어(가져온 텍스처 말고 PNG 바이트 — `Image.load_from_file`은 res:// 경로에 경고 줄을 낸다) 크기 같음 · 화소마다 알파 같음 · 바뀐 화소의 상자가 표 `BLINK_BOXES`(새 상수 `{"pippo.png": Rect2i(<C1 report.txt의 allow 상자 합>)}`) 안. 표에 없는 장은 실패(G10이 줄을 더한다). **[데이터]** 7418 깜빡임 칸의 상한. **[깜빡임]** `force_unlocked` · `motion_on` 켬에서 `PIPPO_PATH` 카운터(`_counter` 177행 꼴): `has_blink()` 참, `STEP`씩 7.8초 동안 `advance`해 감음의 시작 시각을 모아 — 둘 이상, 첫 시각이 0.8~1.8, 간격이 2.5~6.0, 감은 길이가 0.12 ± `STEP`, 감은 동안만 `Portrait.texture`가 감은 장, `Client.position == CLIENT_POS`(도착 뒤). 같은 카운터를 다시 만들면 시각 목록이 같다(정해진 차례). 감는 중에 `motion_on = false` → 텍스처 · 재질이 처음 값. `PAIR_PATH`의 손님 · 짝은 `has_blink()` 거짓이고 텍스처가 안 바뀐다. 잠긴 실행에서 `Motion`이 없다(T863이 이미 봄 — 감은 장을 `load`하지 않았는지는 `Client`의 자식 수로). `cleanup`에서 `force_unlocked` · `motion_on` 되돌림 | `ALL PASS` |

**C2 확인**(메인): C1과 같은 명령. 기대: 테스트 실패 0(T862~T866), `load:` 오류 0, UI 헤드리스 줄 전부 same(문이 잠겨 바뀌는 장 없음), `CHECK: OK`. T864가 피포 카운터를 열린 문으로 돌려 깜빡임이 끼어도 그 단언(자리 · 트윈 · 숨 · 까딱임)은 텍스처를 안 보니 그대로여야 한다 — 걸리면 멈추고 `fail:` 줄을 보고에.

### C3 — 방의 빛과 먼지

| # | 대상 | 고칠 것 · 자리 · 읽을 범위 | 완료 확인 |
|---|---|---|---|
| 11 | `scripts/ui/ambient_motion_data.gd` · `data/ambient_motion.tres` | `@export_group("방의 빛")` · `@export_group("먼지")`과 7418의 칸 · 값(`room_light_center` · `room_light_radius`는 0c의 값) | T867 [데이터] |
| 12 | 새 `scripts/ui/room_motion.gd` | 7419 전부. `TIME` · `get_ticks` · `create_tween` · `set_loops` · `Particles` 글자 0 | T863(아래 13의 `NEW_FILES`) · T867 |
| 13 | 새 `scenes/ui/room_light.gdshader` | 7420 전부. uniform 배열 `uniform vec2 dust_seeds[40];`, 고리는 상수 40에서 `dust_n`으로 멈춤 | 같음 |
| 14 | `scripts/day_ui.gd`(읽을 범위 296~310) | `add_room` 308행 뒤(함수의 마지막 줄)에 **한 줄** `RoomMotion.attach(parent)` | T867 [차례] |
| 15 | `tests/ambient_motion_tests.gd` | `NEW_FILES`(12~15행)에 `room_motion.gd` · `room_light.gdshader` 두 줄(T863의 글자 훑기에 듦). 목록에 T867: **[닫힘]** 잠긴 실행에서 빈 `Control`에 `Ui.add_room` → `RoomLight` 없음, 자식 수가 고치기 앞과 같음(`Room` · `ScabbardWall`뿐). `motion_on = false`(잠김 풂)에서도 없음. **[차례]** 열린 문의 `PIPPO_PATH` 카운터 — `RoomLight`가 하나, 자식 차례 `Room` < `RoomLight` < `Client` < `CounterFront`, `mouse_filter == MOUSE_FILTER_IGNORE`, 자리 · 크기가 화면 1280×720 안, `material`이 `ShaderMaterial`이고 화면마다 새 것(두 번 만든 층의 재질이 다른 객체). 빈 `Control`에 `Ui.add_room`(정산 · 폐점의 길)에서도 `Room`(· `ScabbardWall`) 뒤, `add_room`이 붙인 것 가운데 마지막. **[파형]** `RoomMotion.flicker(0, …) == 0` · `dust_env(0, …) == 0`, 0~10초를 `STEP`씩 훑어 `|flicker| ≤ 1`. **[켬과 꺼짐]** `advance`로 1초 → `motion_on = false` → `visible` 거짓 · 시계 멈춤 → 켬 → `visible` 참 · 시계가 이어 감. **[데이터]** 7418 방 · 먼지 칸의 상한(웅덩이 상자가 화면과 겹침 포함). **[없음]** `data_path`를 없는 경로로 → 안 붙음(T865 꼴, `cleanup`에서 되돌림) | `ALL PASS` |

**C3 확인**(메인): C1과 같은 명령. 기대: 테스트 실패 0(T862~T867), UI 헤드리스 줄 전부 same(`counter-*` · `settle-*` · `closing-*` · `result-*` 포함 — 잠겨 `RoomLight`가 안 붙음), `CHECK: OK`. `scripts/*` · `scenes/*`가 FullFast라 `PARTIAL`이 여러 번 나와도 된다.

### C4 — 녹화 도구의 덧칸

| # | 대상 | 고칠 것 · 자리 · 읽을 범위 | 완료 확인 |
|---|---|---|---|
| 16 | `tests/motion_reel.gd`(전부, 164행) | 7421: `_freeze`(116~121행)에 `RoomLight` 고정, `_step_phase`(87~113행) k = 0~3 뒤 감은 장(또는 `none` 줄), `_step_reel`(124~129행)에 깜빡임 셈 · 줄 꼴, `_ready`의 인자(39~55행)에 `--first=`, `_step_probe`(132~152행)에 순서. 4행 주석의 인자 목록 | V4 |
| 17 | `tests/run_motion_reel.ps1`(전부) | 인자 `-First on|off`(처음 on), 머리 주석(3~8행), phase 판정(장 수 — `counter` 다섯 · `counter-pair` 넷), reel 판정(줄 `reel,<scene>,<frames>,<blinks>` — 프레임 판정 그대로 + `counter` blinks ≥ 2 · `counter-pair` 0). ASCII만 | V4 |

C4는 Ignore 파일뿐이라 `check.ps1`이 고르지 않는다 — 확인은 V4.

### V4 — 창 해시 · 녹화 · probe (verifier, Godot 차례 한 번, C4 커밋 뒤)

메인이 0b와 같이 `wait_turn.ps1 -Name arttools -MaxWaitSec 0`을 백그라운드로 걸어 "TURN"을 받고 verifier에 넘긴다(끝나면 실패해도 `-Release`). **작업 나무에 커밋 안 된 변경이 없어야 하고, verifier가 도는 동안 메인은 이 나무를 고치지 않는다.** 앞 = C1 앞 커밋(이 계획 파일을 넣은 커밋 — 메인이 해시를 적어 넘김), 뒤 = C4 커밋(`tools-art`).

| # | 무엇 | 명령(명령 하나씩, timeout 175000, 출력은 UTF-8 파일) | 기대 |
|---|---|---|---|
| ① | 창 해시 — 앞 · 뒤를 **이어** 찍기(G08-1). 조각 둘: `counter-` / `settle,pair-,closing,result` | 조각마다: `git checkout --detach <앞>` → `tests\run_ui_shots.ps1 -Shots %TEMP%\bravi-G08b\A\<조각> -Filter <조각>` → `git checkout tools-art` → `tests\run_ui_shots.ps1 -Shots %TEMP%\bravi-G08b\B\<조각> -Filter <조각> -Baseline %TEMP%\bravi-G08b\A\<조각>`. 끝에 `git status`가 깨끗하고 가지가 `tools-art`인지(실패해도 `git checkout tools-art`부터) | 조각마다 `RESULT: OK` 둘, `HASH SAME n DIFF 0 NEW 0 GONE 0` |
| ①' | DIFF가 있을 때만 — 흔들림 가르기 | 그 조각을 앞으로 한 번 더(`A2`), `-CompareOnly -Baseline A -Shots A2` | A · A2에서도 DIFF인 장 = 흔들림(G08-1, 보고에 이름만), A · A2는 SAME인데 A · B가 DIFF인 장 = **진짜** → 메인이 멈추고 그 장을 sonnet에 보임 |
| ② | 위상 장 | `tests\run_motion_reel.ps1 -Mode phase -Scene all -Out %TEMP%\bravi-G08b\phase` | `RESULT: OK`, `counter` 다섯(`phase-counter-blink.png` 포함) · `counter-pair` 넷 · `phase,counter-pair,blink,none` 줄 |
| ③ | 녹화 8초 | `tests\run_motion_reel.ps1 -Mode reel -Scene all -Out %TEMP%\bravi-G08b\reel` | `RESULT: OK`, `reel,counter,<frames>,<blinks ≥ 2>` · `reel,counter-pair,<frames>,0`, AVI 둘의 크기 |
| ④ | probe 두 순서 | `-Mode probe -Scene counter -Out %TEMP%\bravi-G08b\probe-on` · 같은 꼴 `-First off`로 `probe-off` | `probe,…` 줄 넷을 그대로 옮김 |

**probe의 읽기(메인, 7424에 적음 — 판정 없이 기록, 아래만 갈림)**: 0b의 켬 평균(방 층 없음)과 ④ `-First on`의 켬 평균(방 층 있음)이 2ms 넘게 벌어지면 방 층이 무겁다 → `dust_count`를 반으로 · `room_light_radius`를 0.8배로(데이터만, 7418 상한 안) 고쳐 ④를 한 번 더, 그래도 벌어지면 BACKLOG G08b-n으로 남기고 G13의 재기에 넘긴다. `-First off`에서 켬 · 멈춤의 차이가 뒤집히거나 사라지면 G08-3은 "앞 구간(말 흐름)의 탓"으로 닫고, 그대로면 "움직임의 탓 — 수직 동기 한 칸(144 → 60Hz)일 공산"으로 남긴다.

### V5 — 눈 판정(그림 준비 sonnet 에이전트, 새로 · Godot 없음)

입력: V4 ②의 `phase-counter-0~3.png` · `phase-counter-blink.png` · `phase-counter-pair-0~3.png`와 V4 ③의 `reel-counter.avi`는 보지 않는다(장만). 볼 것: ⓐ 감은 장과 0번 장을 번갈아 볼 때 눈 밖(얼굴 · 모자 · 몸)이 같은가 ⓑ 빛 웅덩이가 위상 1~3에서 따뜻한 쪽으로 밝아지거나 어두워지되 번쩍임 · 띠 · 상자 가장자리의 선이 안 보이는가(상자 경계에서 알파가 0으로 이어지는가) ⓒ 먼지가 손님 얼굴 · 말풍선 · 이름 글 위에 안 그려지는가(층이 그 아래인가) ⓓ 0번 장(시각 0)에 빛 · 먼지가 없는가. 판정 줄만 받는다.
기대: ⓐ 같음 · ⓑ 예 · ⓒ 예 · ⓓ 예. ⓑ에서 상자 가장자리 선이 보이면 셰이더의 `pool`이 상자 끝에서 0이 되게(가장자리 smoothstep 바깥 끝 = 1.0이 상자 반지름과 같게) 고치고 ②만 다시.

### C5 — 문서 · `-Full` · 판

| # | 대상 | 할 것 | 완료 확인 |
|---|---|---|---|
| 18 | `-Full`(메인, G08b → G09로 번호가 바뀜) | `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn arttools -Budget 450 -Full`(`PARTIAL`이면 같은 명령을 다시) | 마지막 줄 `CHECK: OK [..]`, 테스트 실패 0, UI · 상대 · 패턴 · 걸음 same |
| 19 | `docs/DECISIONS.md` | 7415~7424 한 줄씩(7423 실행 중 달라진 것 · 7424 probe의 결론과 판 S-G8의 기본값) | — |
| 20 | `docs/BACKLOG.md` | G08-1 · G08-3의 결론 한 줄씩 덧붙임(닫거나 남김), 새 거리 `G08b-n`(있으면) | — |
| 21 | `docs/PROGRESS.md` 끝 · `docs/HANDOFF.md` G 문단(앞 문단은 `docs/HANDOFF_HISTORY.md` 머리로) · `docs/HANDOFF_BOARDS.md`(판 S-G8 — 물음 · 기본값 · 녹화 경로 · 답을 기다림) | "다음은 G09(판 S-G8의 답은 G10이 옮김)" | — |
| 22 | 보고서 `docs/reports/G08b-blink-and-room-light.md` | CLAUDE.md 10장 꼴. 4번에 판 S-G8 | — |

## 판 S-G8 — 카운터 시범 (C5 커밋 뒤, 메인이 연다)

- **볼 것**: 메인이 `start %TEMP%\bravi-G08b\reel\reel-counter.avi`(피포의 날 8초 — 숨 · 서기 · 까딱임 · 깜빡임 · 방의 빛과 먼지) · `reel-counter-pair.avi`(짝이 선 날 8초)를 띄운다(메인은 장을 Read하지 않는다). 안 열리면 `-Ext png`로 다시 찍어 HTML 한 장. 사용자는 `play.ps1`로 직접 봐도 된다(1일차 손님들의 숨 · 방의 빛, 피포의 깜빡임은 녹화로만 — 피포는 18일차 뒤 손님).
- **물음**(선택창, 답이 없으면 기본값으로 이어 가고 `docs/HANDOFF_BOARDS.md`에 적는다 — 결정 7386. 판은 묶음을 세우지 않는다: 답을 기다리는 동안 G09로 간다):

| # | 물음 | 고름 | 기본값 | 답이 바꾸는 것 |
|---|---|---|---|---|
| ① | 손님의 숨 | 가 이대로 / 나 더 작게 / 다 더 크게 / 라 숨 없음 | **가** | G10이 `breath_*` 값(라면 `breath_head_px = 0`) |
| ② | 서기 · 까딱임 | 가 둘 다 / 나 까딱임 끔 / 다 둘 다 끔 | **가** | G10이 `nod_deg` · `settle_px` = 0 |
| ③ | 까딱임의 축(G08-4 — 지금은 그림 아래 가운데라 몸 전체가 옆으로 밀려 보임) | 가 이대로 / 나 축을 목 · 어깨 높이로 / 다 각을 반으로(0.75°) | **가** | 나: G10이 `AmbientMotionData`에 칸 하나(`nod_pivot_y`, 그림 UV) + `_engage`의 `pivot_offset` 한 줄. 다: 값만. ②가 나 · 다면 이 물음은 건너뜀 |
| ④ | 피포의 깜빡임 | 가 좋다 → 넓힘 / 나 감은 눈의 획을 고침(고칠 곳을 글로) / 다 깜빡임은 하지 않음 | **가** | 나: G10 앞에 덮개를 고쳐 이 장만 다시(생성 0). 다: G10의 넓히기가 빠지고 `blink/pippo.png`를 지움 |
| ⑤ | 방의 빛과 먼지 | 가 이대로 / 나 빛만 / 다 먼지만 / 라 둘 다 약하게 | **가** | G10이 `dust_count = 0` · `room_light_amp = 0` · 둘을 반으로 |

- 값 · 코드로 옮기는 일은 G10(로드맵 7386 — "판 S-G8 답의 값"). 이 계획은 판을 열고 적기만 한다.

## 위험

- **창 해시를 앞 커밋으로 되돌려 찍는 동안의 나무**: verifier가 `git checkout --detach`로 나무를 옮긴다 — 커밋 안 된 변경이 있으면 잃거나 섞인다. V4는 C4 커밋 뒤에만, 메인은 그동안 이 나무를 고치지 않고, 끝(실패 포함)에 `tools-art`로 돌아왔는지 `git status`를 본다. 앞 커밋으로 가면 `.godot` 가져오기가 다시 돈다(`run_ui_shots`가 가져오기를 함 — 시간이 늘 뿐).
- **감은 눈이 표정으로 읽힘**: 웃음기 눈(∩)이면 0.12초여도 "웃었다"로 보인다 — 7416이 처진 선으로 못 박고, C1 ③ ⓒ · V5 ⓐ가 본다. 판 ④ "나"로 고칠 길.
- **방 층이 클릭을 막음**: 화면 위의 큰 `Control` — `MOUSE_FILTER_IGNORE`를 T867이 본다. 잠긴 테스트 · 봇은 층이 없어 이 위험을 못 보니 이 단언이 유일한 그물이다.
- **방 층이 무거움**: 화소마다 먼지 40의 고리 — 상자를 웅덩이 크기로 줄였고, V4 ④가 재며, 벌어지면 데이터로 줄인다(V4의 읽기).
- **셰이더의 uniform 배열**: Godot 4.7의 canvas_item에서 `uniform vec2 dust_seeds[40]`가 안 되면(가져오기 오류) 씨앗을 `sampler2D`(40×1 이미지, GDScript가 만듦) 하나로 바꾼다 — 같은 커밋 안의 갈림, 7423에 적는다.
- **겹치는 파일**: `day_ui.gd`(UI 갈래 · 뼈대)에 한 줄 — 함수의 끝이라 3방향 합치기에서 덜 부딪힌다. `counter.gd` 0줄.
- **8초 녹화의 깜빡임 수**: 정해진 차례라 피포의 시각은 늘 같다 — 7418의 상한(`first_max + every_max ≤ 7.8`)이 둘을 보장하고 T866 · V4 ③이 본다.
