# 계획 G12 — 무대 물체 시범(alley의 간판)

- 계획 G12 · **v1** (2026-12-13) · 그림 곁 갈래 G(4단계 아트의 다듬기 — 단계 넘김 없음) · 가지 `tools-art` · 작업 폴더 `C:\godot\bravi-arttools`(모든 경로는 이 폴더 기준). 공용 `stage6-content`는 합치지 않는다(G08부터의 방침 — 충돌 열 곳).
- 바탕: G11 끝, `check.ps1 -Full` OK(트리 8641143). 판 S-G11 닫힘(7464a — 값 그대로).
- 번호: 결정 **7465~7478**(G12b는 7479~7484), 테스트 **T873**, 판 **S-G12**, BACKLOG 머리 `G12-n`. 2026-12-13 Grep: `^- 74(6[5-9]|7\d|8[0-4])\.` · `T873` 0(HANDOFF · G11 보고서의 예고 줄뿐).
- 생성: 목표 **0장**. 메움이 티 나면 ≤ 2장(+기술 실패 1) — 7473.
- 검토: tech 하나(무대 그림 · 표시 코드 · 도구 · 테스트 — 판정 · 규칙 · 조건 · 일정 · 글 0줄).

## 근거

- 로드맵 `docs/plans/G07-animation-roadmap.md`: G12 절(148~151행 — 길 ① 원 그림에서 오림 + 같은 행의 깨끗한 화소로 메움 ② 티 나면 고침 생성 무대당 2장, 관절 축의 작은 회전, 메운 바탕은 새 파일 `assets/art/stages/<무대>_base.png`이고 문이 열렸을 때만 원 그림 대신, 완료 기준 ①~⑤), 7388(시계 — 셰이더 `TIME` · 트윈 · Particles 금지) · 7389 · 7394(물체 이동 ≤ 6px) · 7395, 닿는 파일 191행(`duel_scene.gd`), 위험 "물체 메움의 티"(209행), 판 S-G12(167행), 확인(214~218행).
- G11이 세운 것: `scripts/duel/stage_motion.gd`(142행 — `data_for` 16~22행은 무대 파일 이름이 열쇠, `attach` 34~108행은 옛 `StageAir`를 떼고 → 문 · 데이터 → `stage_rect.add_sibling`, `light_wave` · `fade` 112~118행, `freeze_at` · `advance` 128~142행 — 문이 닫히면 `visible = false`), `stage_motion_data.gd`(50행). `duel_scene.gd` 86행 `var _stage_air`, 196~203행 `_apply_stage`(202행 원 그림 → 203행 `StageMotion.attach`), 453~454행 `advance`. `tests/stage_motion_tests.gd`(T871 · T872, `_check_banned` 259행 · `_spawn_duel` 269행 · `_check_place` 343행 — `StageAir`가 `Stage + 1`). `tests/motion_reel_stage.gd`(`SHOT_TAGS` 18행 장 11 · `_run_phase` 118행 · `_phase_time` 152행), `tests/run_motion_reel.ps1` 158~162행(phase 장 11 판정), `tests/impact.psd1` 40행 `hand-stage-motion`(Glob `data/stage_motion/*` · `assets/art/stages/air/*`). `tests/`에서 `art/stages`를 훑는 것은 `stage_motion_tests.gd` 11행 `MASK_DIR`뿐(Grep).
- G11 실측: alley는 빛 · 먼지(양옆 벽, `light_amp 0.035`) — 눈에 "안 보임"(판 S-G11 "이대로"). 조용한 상자(`lum.ps1 -Stage`) 화면 (433,62)~(847,683), 가운데 띠 x 393~887. 무대 그림 1920×1080 → 화면 1280×720 = 2/3배.
- BACKLOG: **G11-1**(멈춤인 채 연 판은 도중에 켜도 층이 없다 — `attach`가 판을 열 때만 문을 봄) · **G08-1**(창 해시는 앞 · 뒤 커밋을 같은 때 이어 찍음) · **G11-7**(reel은 무대마다 `-Stages <무대> -Out <폴더>`).
- **작업 0(물체 후보 조사 — 그림 준비 sonnet, 끝남)**: 상자는 원 그림 px `(x, y, w, h)`, 눈대중 ±10px · 오림 확인 안 함. 가운데 띠(원 x 590~1330)에 걸치는 후보 0.

| 무대 | 순위 | 물체 | 상자 | 축 | 뒤 | 비고 |
|---|---|---|---|---|---|---|
| alley | 1 | 장화 가게 간판(판 + 사슬) | 490,428,130,122 | 555,430(쇠 걸이 아래) | 민무늬 어두운 갈색 벽 — 쉬움 | 걸이 막대(x 440~640, y 405~460)는 그대로. 오른쪽 끝이 원 590을 27px 넘음 |
| alley | 2 | 오른쪽 벽걸이 등 | 1415,300,50,80 | 1437,298(걸이 팔 아래) | 회갈색 벽, 오른쪽에 창 — 쉬움~보통 | 팔(1425~1505, y 293~310)은 그대로. 작아 6px가 크게 보임 |
| alley | 3 | 오른쪽 덧문 둘 | 1570,328,92,190 · 1772,328,92,190 | 돌쩌귀 | 밝은 벽 + V자 들보 | 돌쩌귀 문의 바람 흔들림은 부자연 — **뺌** |
| court | 1 | 우물 두레박 + 밧줄 | 210,515,82,167 | 250,490 | 밝은 민무늬 벽 | G12b(2순위 잎 덩이는 부분만 오려짐) |
| piazza | 1 | 오른쪽 벽걸이 등 | 1505,248,70,75 | 1540,252 | 밝은 벽 + 그늘 빗금 | G12b(차양은 말린 천 — 약함) |
| dock | 1 | 기중기 밧줄 + 갈고리 + 자루 | 326,155,108,522 | 389,150(도르래) | 남색 하늘 · 바다 | G12b — 흔들림이 가장 잘 읽힘(2순위: 자루만 328,545,104,130) |

## 목표와 범위

**확인할 결과**
1. 문이 열린 결투에서 alley의 간판이 쇠 걸이 아래를 축으로 아주 작게 흔들린다(화면 이동 ≤ 6px). 멈춤 · 타격 멈춤에 함께 선다.
2. 문이 닫히면(잠김 · 멈춤) 원 그림 그대로, 층 0 — 테스트 · 찍기 바이트 같음(창 해시 `duel-` SAME).
3. 쉼(t = 0)의 합성이 원 그림과 같다(원 해상도 차 0화소, 화면에서 가장자리 2px 안). 흔들림 끝에서 드러난 자리에 간판의 자국 0.
4. 결투 도중 "움직임"을 끄면 간판이 원 그림 그대로 서고(사라지지 않음), 켜면 이어 흔들린다.

**범위 밖**: court · piazza · dock(G12b), 셰이더 휨(이번 물체는 단단한 판 — 7469), G11-1 고침, 판정 · 뇌 · 의뢰 · `stage_data.gd` · `data/stages/*` 0줄, 원 그림 PNG 0바이트.

## 설계 결정

- **7465 범위와 차례**: 0 → C1 도구 → W 오림 · 메움 · 눈 판정(필요하면 G 생성) → C2 코드 + 테스트 + 녹화 도구 → C3 데이터 · 그림 → V → C4 문서 → 판. 데이터가 없으면 층이 안 붙으니 C1 · C2는 화면 0화소, 되돌리기 = C3의 `alley.tres` 칸 둘을 비움. **시범 물체는 간판 하나가 본**이고, 등은 간판이 W2를 통과한 뒤 같은 도구 · 생성 0으로 한 번만 붙여 본다 — 걸리면 빼고 G12-n(데이터가 배열이라 등은 덮개 · 값 한 줄이고, 두 물체가 다른 박자로 흔들 때 덜 기계 같은지를 시범에서 본다). 덧문은 뺀다.
- **7466 오림과 메움**(새 도구 `docs/style/tools/propcut.ps1`, 생성 0, ASCII만 · `lum.ps1`의 C# 꼴):
  - 덮개 `docs/style/tools/prop-<무대>.psd1`, 물체마다 `Name` · `Box`(찾는 상자, 원 px) · `Bg = @('색', …)` + `Tol`(뒤 벽 색 — 상자 안에서 벽이 아닌 화소가 물체. 간판의 뒤가 민무늬 벽이라 물체 색보다 쉽다) · `Keep`(벽 색이 아니어도 물체가 아닌 상자 — 쇠 걸이) · `Dilate`(원 px, 기본 2 — 윤곽의 섞인 화소까지) · `Pivot` · `Donor`(메움이 가져올 쪽과 거리). 가림은 문턱 → 안의 구멍 메움 → `Dilate`.
  - 오린 장 `assets/art/stages/props/<무대>-<이름>.png`: 가림의 둘레 상자 + 여백 ≥ 3px, 왼쪽 위 · 너비 · 높이를 **3의 배수**(화면 2/3배에서 정수 px — 거르기의 격자가 `Stage`와 같다), RGBA, **알파는 0/255 두 값**, 알파 0 자리의 RGB도 원 그림 그대로(거르기가 가장자리에서 원 색을 섞게).
  - 메운 바탕 `assets/art/stages/<무대>_base.png`(1920×1080, 24-bit): 가림 안만 바뀌고 밖은 원 그림과 바이트 같음. 메움은 `patchwall.ps1`의 꼴 — 같은 행의 깨끗한 화소를 `Donor` 쪽에서(옮길 자리가 가림 안이면 반대쪽), 이음(가림 둘레 4px)의 평균 Y 차 ≤ 0.01. `-Patch <png> -PatchAt x,y`는 생성 장(7473)에서 가림 자리만 옮겨 넣는다.
  - 줄: `prop=<이름> crop=x,y,w,h pivot=x,y mask_px= reach_px=`(축에서 가장 먼 알파 화소까지 원 px) `fill_px= seam_dY= rest_diff=`(원 해상도의 쉼 합성 견줌) `move_px@<deg>=`(7469의 식, 화면 px). `-Preview <폴더>`: 가림 덮인 원 · 바탕 · 화면 크기 ±각 합성 둘(CPU 회전) · 물체 둘레 4배 조각 넷(원 · 바탕 · −각 · +각). `-Verify`: 다시 읽어 밖 바이트 같음 · 알파 두 값 · 3의 배수 · `rest_diff=0`. `-CheckRest -Closed <png> -Zero <png>`: 1280×720 두 장의 차 화소가 화면에 옮긴 가림 가장자리 2px 안인지 → `rest_screen_px= outside_edge=`.
- **7467 층의 자리와 붙이는 줄**(7394 · 7396): 새 `scripts/duel/stage_props.gd`(`class_name StageProps extends Control`, 노드 이름 `StageProps`, `_process` 없음). `static func attach(stage_rect: TextureRect, stage: StageData, data_override: StageMotionData = null) -> StageProps` — ① 옛 `StageProps` 형제를 떼고(`remove_child` + `queue_free`) 그 층이 건 바탕이 걸려 있으면 원 그림으로 되건다 ② `stage_rect` · 문 · `stage` · 데이터(`StageMotion.data_for` — 같은 파일) · `base` · 물체 하나 이상 가운데 하나라도 없으면 null ③ 아니면 `stage_rect.texture = data.base`, `host.add_child(layer)` — **`Background`의 마지막 자식**. `StageAir`는 늘 `Stage + 1`(`add_sibling`)이라 붙는 차례와 상관없이 Color → Stage → StageAir → StageProps이고 T872의 자리 단언이 그대로 선다(빛 · 먼지는 간판 뒤에 깔리나 G11 판에서 "안 보임"). 층은 anchors 15 · `mouse_filter = IGNORE`, 물체마다 `TextureRect` 자식(이름 = 물체 이름, `EXPAND_IGNORE_SIZE` · `STRETCH_SCALE`): 자리 `origin_px × s` · 크기 장 × s · `pivot_offset = (pivot_px − origin_px) × s` · `rotation = 0`, s = 뷰포트 너비(`display/window/size/viewport_width`) / `base` 너비 = 2/3. `duel_scene.gd` 3줄: 86행 뒤 `var _stage_props: StageProps`, 203행 뒤 `_stage_props = StageProps.attach(_stage, stage)`, 454행 뒤 `if _stage_props != null: _stage_props.advance(delta)` 한 줄. 로드맵 191행 표의 `_update_views` "1줄"은 G11의 2줄과 합쳐 넘는다 — 층마다 한 줄이 덜 엉키고 같은 덩이라 합칠 때의 겹침은 같다(위험 절).
- **7468 바탕 바꿔 걸기와 문**(G11-1과 맞물림): 붙일지는 G11처럼 판을 열 때(`_apply_stage`)만 보고, `advance`는 매번 문을 본다.
  - 판을 열 때 닫힘 → 원 그림 · 층 0. 도중에 켜도 다음 판부터(G11-1과 같은 꼴 — 고치지 않고 G11-1에 "물체 층도" 덧줄).
  - 판을 열 때 열림 → 바탕을 걸고 층을 붙임. 도중에 끄면 `advance`가 층을 숨기고 **원 그림을 되건다**(층만 숨기면 메운 바탕에 간판이 없어진다), 다시 켜면 바탕을 걸고 시계를 이어 감.
  - Esc 멈춤 · 타격 멈춤 동안 `advance`가 안 불리니(결정 507) 멈춤 중 설정에서 끈 것은 풀린 첫 프레임에 되걸린다(StageAir와 같은 꼴 — 멈춤 화면이 덮는다).
  - 다음 판은 202행이 원 그림을 먼저 걸고 ①이 옛 층을 떼니 바탕이 남지 않는다. G11-1을 고치는 날 `attach`를 "문이 열릴 때"도 부르면 바꿔 걸기가 `attach` 안에 있어 따로 고칠 것이 없다.
- **7469 흔들림의 식과 상한**(7388 · 7394): 물체마다 각 `θ(t) = swing_deg × StageMotion.fade(t, fade_in) × StageMotion.light_wave(t, hz_a, hz_b, mix)`(도, `fade_in`은 같은 파일의 칸) — t = 0이면 0, |θ| ≤ `swing_deg`. 시계는 `advance(delta)` 누적 하나, `freeze_at(t)`는 녹화 도구만. **이동 상한** `2 · reach_px · sin(swing_deg / 2) · s ≤ 6`(회전의 현). 처음 값: 간판 이동 4~5px(reach ≈ 136 → 2.5~3.2°), 등은 3~4px. 박자 `hz_a · hz_b ≤ 1.0`(매달린 판 — 0.3~0.8을 권함), 물체끼리 `hz_a`를 다르게. 셰이더 휨은 없다(사슬 · 밧줄이 휘는 dock은 G12b가 정함). **가운데**: ±`swing_deg`의 회전 상자와 바탕이 원과 다른 화소의 상자가 화면 x 433~847(조용한 상자) 밖. 간판의 오른쪽 끝(화면 ≈ 413)은 가운데 띠에 20px 걸치나 그림의 경계(간판 끝)에서 끝난다 — G11 7454의 띠는 층이 그림과 상관없이 잘리는 이음을 막는 것이라 물체에는 조용한 상자를 쓰고, `lum.ps1 -Stage`의 quiet 값이 0 위상과 같음으로 확인한다.
- **7470 데이터**: `StageMotionData`에 `@export_group("물체")` 칸 둘 — `base: Texture2D` · `props: Array[StagePropData]`(비면 옛 동작). 새 `scripts/duel/stage_prop_data.gd`(`class_name StagePropData extends Resource`): `texture: Texture2D` · `origin_px: Vector2i` · `pivot_px: Vector2`(원 px) · `swing_deg := 0.0` · `hz_a := 0.45` · `hz_b := 0.8` · `mix := 0.7`. 새 PNG의 `.import`: 바탕은 무대 그림처럼 `compress/mode=0` · `mipmaps/generate=false`, 오린 장은 더해 `process/fix_alpha_border=false`(알파 0 자리의 원 RGB를 지킴).
- **7471 T873 무대 물체**(`tests/stage_motion_tests.gd`에 더함 — `run_tests.gd` 0줄): ① [파일] `props`가 있는 `data/stage_motion/*.tres`마다 `base`가 `assets/art/stages/<무대>_base.png` · 무대 그림과 같은 크기, 오린 장은 `assets/art/stages/props/`, `origin_px` · 장 크기가 3의 배수, 장이 그림 안, 축이 장 상자 ± 20px 안. ② [쉼] 바탕과 원이 다른 화소는 모두 어떤 오린 장의 알파 255 자리 안, 알파는 0/255뿐, 장 안 RGB = 원(알파 0 자리도) → 원 해상도의 쉼 합성 차 0화소. ③ [상한] 이동 ≤ 6(7469 — `reach`는 장의 알파 > 0 화소에서), `hz ≤ 1`, `0 ≤ mix ≤ 1`, 물체 ≤ 4. ④ [가운데] 7469의 두 상자가 화면 x 433~847 밖. ⑤ [층] `_spawn_duel` 꼴 — 닫힘(잠김 · 멈춤): `StageProps` 0 · `_stage.texture`가 무대 그림. 열림 + override(메모리 `ImageTexture` 바탕 · 장): `StageProps`가 `Background`의 마지막 자식 · `_stage.texture == base` · 자식 자리 = origin × s · 회전 0. 무대 바꿈(`Commission.new()` + 경로 없는 `StageData.new()` — T872 꼴): `StageProps` 0 · 원 그림. `_update_views(STEP)` 60번 → 회전 = 7469 식(1e-4), `paused`로 `_process` 30번 → 그대로, 움직임 끔 → `advance` 뒤 숨음 · 원 그림, 켬 → 보임 · 바탕 · 이어 감. ⑥ [글자] 새 게임 파일 둘에 `BANNED` 0, `func _process` 0. C2에서 ①~④는 있는 파일만(없으면 0번), C3에서 alley 단언(물체 ≥ 1)을 더함.
- **7472 녹화 도구와 확인**: `motion_reel_stage.gd`가 `StageProps.attach`도 부르고 `freeze_at`을 함께, 장 꼬리에 `swing-` · `swing+`(첫 물체의 θ가 [`fade_in`, `fade_in` + 20]에서 가장 작은 · 큰 때. 물체 없는 무대는 t = `fade_in` — 장 수를 무대마다 13으로 같게), `run_motion_reel.ps1`의 phase 판정 11 → 13. 확인은 커밋마다 check(메인), 창 해시 `duel-`는 앞(G12 계획 커밋) · 뒤(C3 커밋)를 같은 때 이어 찍음(잠김이라 SAME). 눈 판정은 그림 준비 sonnet(판 하나마다 새로), 창의 도중 끔 · 켬은 playtester, 손맛은 판 S-G12. **`-Full`은 이 계획 끝에 두지 않는다** — G12b는 같은 번호의 덧계획이라 G12b 끝(G13 앞)에 한 번. G12b가 판의 답으로 미뤄지면 이 가지를 떠나기 전에 메인이 `-Full`.
- **7473 고침 생성(조건부)**: W2가 메움을 두 번 "고침"(덮개만 고쳐 한 번 다시 본 뒤)으로 보면 메인이 Codex CLI(`gpt-6.2-sol` · 추론 `high`, 돌리기 전에 장 수를 알림)에 간판 둘레 조각(원 px 390×330 안팎)을 넣어 "간판과 사슬만 지운 같은 벽, 쇠 걸이는 남김" 장 1 → `propcut.ps1 -Patch`로 가림 자리만 → W2 다시. 걸리면 둘째 장(상한 2 + 기술 실패 1). 남김은 G03의 꼴(프롬프트 `docs/style/prompts/G12-alley-base.md` · 원본 · MANIFEST 줄). 그래도 걸리면 그 물체를 빼고 G12-n, 판에 "물체 없음".
- **7474 판 S-G12**(로드맵 167행): 볼 것 = 스크래치패드의 HTML 한 장(원 · 바탕 · 쉼 · ±각의 4배 조각과 화면 크기 ±각 합성 — 메인이 `start`) + 녹화 8초(`%TEMP%\bravi-G12\reel\reel-stage.avi`) + `play.ps1` 연습 한 판(alley — G11 V3의 `feather_cut`). ① 원 그림과 이어 보이는가: 가 그렇다 / 나 티 난다(다시 — 생성 상한 안에서) — **기본 가** ② 흔들림: 가 이대로 / 나 작게 / 다 크게 — **기본 가**. 등을 붙였으면 물체마다. 옮김: "작게" = `swing_deg` 반, "크게" = 이동 6px까지(T873 ③이 막음) — 메인의 값 고침 + check 한 번. ①이 "나"면 7473을 상한 안에서.
- 7475~7478: 실행 기록(물체마다 crop · reach · swing · 이동 px · 메움 길(도구 / 생성 N장) · `CheckRest` · `airdiff` · `lum` 줄 · 눈 판정 · 등의 붙임 여부) — C4가 쓴다.

## 작업 목록

구현자(Sonnet)는 "읽을 범위"만 읽는다. 새 이름(`StageProps` · `StagePropData` · `stage_props` · `stage_prop_data` · `_stage_props` · `propcut` · `prop-` · `T873` · `t873_` · `_base.png` · `stages/props`)은 쓰기 전에 Grep으로 겹침 0을 본다. Edit로만 고치고 다시 읽지 않는다. 범위 밖은 보고만. 커밋은 확인 OK 뒤 메인이. 차례: 0 → C1 → W1 → W2 (→ G) → C2 → C3 → V1 → V2 → V3 → C4 → 판.

**check 한 줄**: `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-arttools\tests\check.ps1 -Turn arttools -Budget 450`(메인, 전경, `PARTIAL`이면 같은 명령을 다시). 걸리면 `fail:` 줄을 들고 멈춘다.

### 0 — 시작 전에(메인, Godot 없음)
| # | 무엇 | 기대 |
|---|---|---|
| 0a | Grep `^- 74(6[5-9]\|7\d\|8[0-4])\.`(`docs/DECISIONS.md`) · `T873`(`tests/`) · `S-G12`(계획 · 로드맵 · HANDOFF 밖) · 위의 새 이름(`scripts/` · `scenes/` · `tests/` · `data/` · `docs/style/tools/` · `assets/art/stages/`) | 모두 0. 차 있으면 그 구간만 다음 빈 칸(테스트는 T875부터) |
| 0b | `tests/*.ps1` · `docs/style/tools/*.ps1`에서 `art/stages`를 훑는 줄 | `props/` · `*_base.png`를 무대 그림으로 세는 곳 0. 있으면 C2에 그 한 줄을 더함 |

### C1 — 도구(구현자 하나) — 커밋 C1
| # | 파일(읽을 범위) | 할 것 | 확인 |
|---|---|---|---|
| 1 | 새 `docs/style/tools/propcut.ps1` · 꼴 `lum.ps1`(전부) · `patchwall.ps1`(머리 1~14행과 메움 고리) · `airmask.ps1`(덮개 읽기 부분만) | 7466 그대로(모드: 기본 · `-Verify` · `-CheckRest` · `-Patch`). 원 그림은 읽기만 | 메인이 PowerShell로 아래 #2 덮개를 돌려 줄 넷(`prop=` · `move_px@` · `seam_dY=` · `rest_diff=0`)과 미리 보기 장 수, `-Verify` OK |
| 2 | 새 `docs/style/tools/prop-example.psd1` | 간판 한 줄 — 후보 표의 상자 · 축, `Keep`은 쇠 걸이 상자, `Bg`는 구현자가 원 (470,500) 둘레 한 점을 재어 넣음(W1이 고침) | #1과 함께 |

**C1 확인**(메인): check 한 줄(docs뿐 — 고름이 작다) `CHECK: OK` + #1의 줄.

### W — 오림과 메움(그림 준비 sonnet, Godot 없음) — 결과는 C3에 실림
| # | 누가 | 할 것 | 내는 것 |
|---|---|---|---|
| W1 | sonnet 하나(새로) | ① 간판: 벽 색 · `Tol`을 재고 `Keep`(쇠 걸이) · `Pivot`(사슬이 걸이에 닿는 두 점의 가운데) · `Donor`를 정해 `docs/style/tools/prop-alley.psd1` ② `propcut.ps1 -Stem alley -Spec prop-alley.psd1 -OutDir C:\godot\bravi-arttools\assets\art\stages -Preview %TEMP%\bravi-G12\W1` ③ `swing_deg`를 7469의 4~5px로, `hz_a · hz_b · mix`를 고름 ④ `-Verify` | 한 줄: crop · pivot · reach · swing · `move_px` · `seam_dY` · Donor · 박자. 파일 `assets/art/stages/props/alley-boot_sign.png` · `alley_base.png` |
| W2 | sonnet 하나(새로, W1과 다름) | 4배 조각 넷 + 화면 ±각 합성: ⓐ 가림이 간판 · 사슬을 다 담았나(테두리 · 사슬 고리가 벽에 안 남음) ⓑ 쇠 걸이가 그대로 ⓒ 드러난 자리에 간판의 자국(겹친 윤곽 · 색 얼룩) 0 ⓓ 메운 벽이 이웃 벽과 이어지나(같은 무늬의 반복이 눈에 띄지 않음) ⓔ 축이 맞아 매달린 것으로 읽히나 | "붙임 / 고침(어디를)". 고침이면 W1 덮개만 고쳐 한 번 더(새 W1 · W2), 둘째도 고침이면 7473 |
| W3 | W1 · W2 꼴(각각 새로) | 간판이 붙임이면 **등** 하나를 같은 덮개 파일에 한 줄 더해 한 번만(생성 0, 이동 3~4px, 간판과 다른 `hz_a`) | 붙임이면 `alley-lantern.png`, 고침이면 빼고 G12-n |

### C2 — 코드 · 테스트 · 녹화 도구(구현자 하나) — 커밋 C2
| # | 파일(읽을 범위) | 할 것 | 확인 |
|---|---|---|---|
| 1 | 새 `scripts/duel/stage_prop_data.gd` · `scripts/duel/stage_motion_data.gd`(전부, 50행) | 7470: 새 클래스, `StageMotionData` 끝에 `@export_group("물체")` 칸 둘 | T873 ① · ③ |
| 2 | 새 `scripts/duel/stage_props.gd` · 꼴 `scripts/duel/stage_motion.gd`(전부) | 7467 · 7468 · 7469: `attach` · `static func angle_at(t, p, fade_in) -> float`(테스트 · 녹화가 씀) · `advance` · `freeze_at`. 머리 주석 한 줄(결정 번호 · "t = 0이면 각 0, 끄면 원 그림을 되건다") | T873 ⑤ · ⑥ |
| 3 | `scripts/duel/duel_scene.gd`(84~88 · 194~205 · 450~456행만) | 7467의 3줄, 다른 줄 0 | T873 ⑤ |
| 4 | `tests/stage_motion_tests.gd`(1~60 · 259~345 · 365~420행) | 7471의 T873(`list`에 한 줄). `reach`는 테스트 안 함수(장의 알파 > 0 화소). override의 메모리 장은 작은 `Image`(바탕 = 무대 크기 복사 대신 30×30 합성 무대 + 그에 맞춘 장 — ⑤만). ①~④는 `data/stage_motion/`의 실제 파일만 | `ALL PASS` |
| 5 | `tests/motion_reel_stage.gd`(1~30 · 110~200행) · `tests/run_motion_reel.ps1`(15~25 · 150~175행) | 7472(머리 주석의 "장 11"도 13으로) | V1에서 `RESULT: OK` |
| 6 | `tests/impact.psd1`(40행) | `hand-stage-motion`의 Glob에 `'assets/art/stages/props/*', 'assets/art/stages/*_base.png'` | check가 읽음, `table check` 오류 0 |

**C2 확인**(메인): 가져오기만 먼저 `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-arttools\tests\check.ps1 -Turn arttools -Base HEAD -Head HEAD -Tests stage_motion_tests`, 그 뒤 check 한 줄. 기대: ALL PASS(T871~T873 — 데이터가 없어 게임에는 층이 안 붙음), `load:` 오류 0, 상대 걸음 · `duel-` UI 헤드리스 줄 same, `CHECK: OK`.

### C3 — 데이터 · 그림(구현자 하나) — 커밋 C3
| # | 파일 | 할 것 | 확인 |
|---|---|---|---|
| 1 | `data/stage_motion/alley.tres` · W의 PNG와 `.import` | `base` · `props`(ext_resource, 값은 W1 · W3 줄). `.import`는 가져오기가 만든 것에서 7470의 칸만 고침 | T873 ① ~ ④ |
| 2 | `tests/stage_motion_tests.gd` | T873 ①에 alley 단언(물체 ≥ 1). T872가 걸리면 그 단언만 `StageProps`를 빼고 세게 고치고 보고 | `ALL PASS` |
| 3 | `assets/MANIFEST.md`(31~34행 둘레) · 덮개 `prop-alley.psd1` | 바탕 · 오린 장 줄(도구 · 덮개 · 생성 N장) | — |

**C3 확인**(메인): 가져오기만 먼저(C2와 같은 명령) → check 한 줄. 기대: ALL PASS, 규칙 `stages` · `hand-stage-motion`으로 상대 걸음 · `duel-` UI same(잠김), `CHECK: OK`.

### V — 확인(Godot 차례: 메인이 `wait_turn.ps1 -Name arttools`를 백그라운드로, 끝나면 `-Release`)
| # | 누가 | 할 것 | 기대 |
|---|---|---|---|
| V1 | 메인 | `run_motion_reel.ps1 -Scene stage -Mode phase -Stages alley -Out %TEMP%\bravi-G12\phase` → `propcut.ps1 -CheckRest -Closed …-closed.png -Zero …-0.png` → `airdiff.ps1 -Base …-0.png -Img …-swing±.png -Calm 433,847` → `lum.ps1 -Stage` 0 · swing± → `-Mode reel -Stages alley -Out %TEMP%\bravi-G12\reel` | phase 13장 OK, `outside_edge=0`, `calm_max=0`(`diff_max` 기록), `H7=PASS` · quiet 세 값 0과 같음, reel 240프레임 OK |
| V2 | sonnet 하나(새로) | phase 0 · swing± 장의 간판 둘레 4배 조각을 원과 견줌: W2의 ⓒ ⓓ ⓔ를 게임 화면에서 다시 + ⓕ 빛 · 먼지 층과 어긋나 보이는 곳 | "붙임 / 고침". 고침이면 W로 돌아감(생성은 7473 상한 안) |
| V3 | verifier · playtester(같은 차례) | verifier: 창 `duel-` 해시 — 앞(계획 커밋) · 뒤(C3)를 같은 때 이어 찍음. playtester: `play.ps1` 연습 alley `feather_cut` — 흔들림 끊김 · 튐, Esc 멈춤, **도중 끔 → 간판이 제자리에 그대로 · 켬 → 다시 흔들림**, 판 대여섯 번 다시 열기(층 하나 · 바탕 안 남음), 멈춤인 채 연 판에서 켬 → 다음 판부터 | `SAME` 전부 · DIFF 0, 창의 줄 다섯이 기대대로 |

### C4 — 문서(메인) — 커밋 C4
`docs/DECISIONS.md` 7465~7478, `BACKLOG.md`(G11-1에 "물체 층도 같음" 덧줄 · G12-n), `PROGRESS.md`, `HANDOFF.md`(다음은 판 S-G12 → G12b) · `HANDOFF_HISTORY.md`, `HANDOFF_BOARDS.md`(판 S-G12), 보고서 `docs/reports/G12-stage-object-pilot.md`(`duel_scene.gd`의 191행 표 넘음 한 줄 포함), 로드맵 G12 끝 표시. 확인: check 한 줄(docs뿐).

### 판 — 7474. 답이 "가 · 가"면 G12b로(같은 번호 덧계획 — `/clear` 없이, 컨텍스트 200k 이상이면 끊음).

## 위험

- **메움의 티**: 이동 ≤ 6px라 드러나는 폭이 좁다 — W2 · V2 · 판 ①, 넘으면 7473.
- **도중 끔에 간판이 사라짐**: 바탕만 남으면 간판이 없어진다 — 7468의 되걸기, T873 ⑤, V3.
- **가장자리의 거르기**: 3의 배수 · 알파 두 값 · 알파 0 자리의 원 RGB · `fix_alpha_border=false`로 쉼의 화면 차를 가장자리 2px로 묶는다(V1 `CheckRest`). 어긋나면 원인은 대개 `.import` — 그 칸부터 본다.
- **합칠 때 겹침**: `duel_scene.gd` 3줄은 규칙 갈래가 고치는 `_apply_stage` · `_update_views`와 같은 덩이 — G11의 줄 바로 뒤에 붙여 한 덩이로 둔다. 191행 표의 줄 수를 1줄 넘는다(7467).
- **T871 ④의 위 한계**는 원 그림으로 셈한다 — 바탕이 바뀐 자리는 쉼에서 간판에 가려지고 흔들림 끝의 몇 px만 드러나 빛 층(`light_amp 0.035`)의 어긋남은 무시할 크기(C4에 기록만).
