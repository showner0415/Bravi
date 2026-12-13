# 보고서 G12 — 무대 물체 시범(골목의 간판)

- 날짜: 2026-12-13 · 그림 곁 갈래 G(작업 폴더 `C:\godot\bravi-arttools` · 가지 `tools-art`)
- 계획: `docs/plans/G12-stage-object-pilot.md` — 1회차 tech APPROVE(design 해당 없음), 차단 0, 비차단 제안 하나(T873 ②를 가져온 텍스처의 `get_image()`로 견줌 — 받아들임)
- 결정 7465~7478 · 테스트 T873 · 이미지 생성 0장(상한 2) · 판정 0줄

## 1. 한 일

결투 화면의 골목(alley)에서 장화 가게 간판을 원 그림에서 오려 내, 축에서 ±3도(화면 이동 4.68px, 상한 6) 느리게 흔든다. 오려 낸 자리는 같은 행의 깨끗한 벽 화소로 메운 바탕 `alley_base.png`가 대신 걸리고, 간판은 새 층 `StageProps`가 `Background`의 마지막 자식으로 그 위에 얹는다. 움직임을 끄면 원 그림이 되걸려 간판이 사라지지 않고 제자리에 선다. 벽걸이 등은 메움이 얼룩을 퍼 와 뺐다(아래 3절).

| 간판의 값 | |
|---|---|
| crop / pivot | 486,423,138,129 / 555,427 |
| mask · reach | 15237px · 134.2 |
| `seam_dY` · `rest_diff` | 0.0029(목표 ≤ 0.01) · 0 |
| swing · 이동 | 3도 · 4.68px(상한 6) |
| `hz_a` · `hz_b` · `mix` | 0.5 · 0.7 · 0.4 |

| 커밋 | 무엇 | 파일 |
|---|---|---|
| 2dda9ee | 계획 | `docs/plans/G12-stage-object-pilot.md` |
| cf91325 (C1) | 도구 | 새 `docs/style/tools/propcut.ps1`(오림 · 메움 · `-Verify` · `-CheckRest` · `-Patch` · `-Preview`) · `prop-alley.psd1` · `prop-example.psd1` |
| b41f246 (C2) | 코드 | 새 `scripts/duel/stage_props.gd` · `stage_prop_data.gd`, `stage_motion_data.gd`(`base` · `props` 칸), `duel_scene.gd` 3줄, `tests/stage_motion_tests.gd`(T873), 녹화 도구 phase 11 → 13 |
| 9c6c412 (C3) | 데이터 · 그림 · 테스트 | `data/stage_motion/alley.tres`, `assets/art/stages/props/alley-boot_sign.png`(138x129) · `assets/art/stages/alley_base.png`(1920x1080), `.import`, `assets/MANIFEST.md` 두 줄, T873의 alley 단언, `tests/impact.psd1` |
| C4 | 문서 | `docs/DECISIONS.md` · `BACKLOG.md` · `PROGRESS.md` · `HANDOFF.md` · `HANDOFF_BOARDS.md` · 이 보고서 · `docs/plans/G07-animation-roadmap.md`(끝 표시) |

## 2. 직접 실행해서 확인한 것 / 확인 못 한 것

확인한 것:

- **C2만의 좁은 확인**: 가져오기 · 로드 OK(230 스크립트) · T871~T873 ALL PASS(트리 25e0431). 그 뒤 전체 check가 메모리 부족(다른 세션 둘이 테스트 중)으로 꺼져 사용자에게 알렸고, "check 다시" 뒤 `BRAVI_CHECK_FG_SEC=480` · `-Budget 300`으로 세 번에 나눠 **CHECK OK 트리 72f2469**(fast 425 ALL PASS — A 79 · B 98 · C 91 · D 157, smoke · counter · storygold · storygold100 OK, 상대 57 · 패턴 125 · UI 165 same). C2 · C3은 이 한 트리에서 함께 확인하고 두 커밋으로 나눴다.
- **V1(메인)**: phase 13장 `RESULT: OK` · `propcut -CheckRest` `rest_screen_px=138 outside_edge=0` · `airdiff -Calm 433,847` swing- `diff_max=115.87 diff_px=238088 calm_max=0` · swing+ `diff_max=112.45 diff_px=10323 calm_max=0` · `lum.ps1 -Stage` 0 · swing± 셋 모두 `band_bottom=0 band_max=0 H7=PASS` · reel `RESULT: OK`(`%TEMP%\bravi-G12\reel\reel-stage.avi`).
- **눈 판정(sonnet)**: W2 "붙임"(메운 바탕에 옅은 세로 띠 — 원 x≈610, 4배에서만 · 간판이 덮음), V2(게임 창 장) "붙임". 흠 둘 모두 4배에서만 — `swing+`에서 간판 오른쪽 밖(화면 약 x 411, y 295~360)의 흐린 밝은 세로 띠, `swing-`에서 막대 아래 사슬 사이의 가는 밝은 띠. 화면 크기에서는 안 보임(BACKLOG G12-2).
- **V3 verifier**: 창 `duel-` 10장을 앞(2dda9ee) · 뒤(9c6c412) 같은 때 이어 찍어 `HASH SAME 10 DIFF 0 NEW 0 GONE 0`.
- **V3 playtester**(연습 자유 결투 · 바르톨로 · 골목, 게임 로그 ERROR · WARNING 0): ① 켬 — 간판 하나가 서서히 시작해 튐 없이 흔들림 ② Esc 멈춤에 섬 · 풀면 이어 감 ③ 도중 끔 → 간판이 제자리에 그대로 · 멈춤, 다시 켬 → 다시 흔들림(끈 동안 시계가 서 있어 판 초반에 껐으면 약하게 다시 시작) ④ 다섯 번 다시 열기 — 늘 하나, 벽만 보이는 장 0.
- **`-Full`**은 이 계획 끝에 두지 않았다(결정 7472 — G12b 끝 · G13 앞). 믿는 바탕은 `-Full` 트리 8641143, 가장 새 OK 트리 72f2469.

확인 못 한 것:

- **끈 채 연 판 도중에 켬**: 그 판은 가만히여야 하는데(코드의 `attach`가 문이 닫히면 null, T873 ⑤) playtester는 약 1px 흔들린 것으로 봤다(확신 중간). 코드와 어긋나는 관찰이라 확인하지 못했다. BACKLOG G12-3.
- **프레임 단위 끊김**: 창 찍기가 1초에 한 장이라 못 봤다. BACKLOG G12-6.
- 설정 "움직임"의 고른 단추에 마우스를 올리면 고름 표시가 안 보임 · Esc 직후 300ms 안의 설정 클릭이 안 먹힐 때가 있음 — 이 갈래 밖이라 BACKLOG G12-4에 보고만.
- 흔들림이 읽기를 흐리는지, 간판이 원 그림과 이어 보이는지, 세기의 손맛은 판 S-G12(사용자)의 몫이다.

## 3. 설계 문서와 다르게 구현한 부분과 이유

- **벽걸이 등은 뺐다**(계획 7465는 "걸리면 빼고 G12-n"): 팔걸이 x 1424~1506 y 292~310 · 등 몸통 x 1416~1461 y 326~376, 시도 Box 1412,312,56,68 · Pivot 1438,311 · 4.5도(3.61px). 같은 행 메움이 등 옆의 어두운 둘레선 · 그림자를 퍼 와 얼룩이 남았다(Donor 60 seam 0.0239 · 30은 0.0043이나 회갈색 덩어리 · 45는 0.0016이나 얼룩 둘 · Dilate 4는 0.0153). 덮개 고침 세 번을 다 쓰고 뺐고 간판만의 상태로 되돌렸다(`-Verify` OK). 다시 하려면 `-Patch`(둘레 벽 조각을 덮음) 쪽 — BACKLOG G12-1.
- **간판의 Donor는 +215**: 왼쪽은 다른 물체이고 x 840 너머는 벽이 밝다. −200은 0.42, 130~190은 0.012~0.013, 260은 0.0086이나 밝은 조각이 보였다.
- `angle_at`은 도 단위 · 물체 노드 이름은 장 파일 이름 · T873 ③의 박자는 `hz_a` · `hz_b` 각각 ≤ 1 · ④의 회전 상자는 알파 > 0의 tight 상자 · alley 단언은 `t873_stage_props` 본문에 두었다.
- 로드맵 191행 표의 `_update_views` "1줄"은 G11의 2줄과 합쳐 넘었다(결정 7467).
- C2 · C3을 한 트리에서 확인하고 두 커밋으로 나눴다(메모리 부족으로 C2 단독 전체 check를 못 돌림).
- 창 해시의 "앞"은 임시 작업 나무(`git worktree` + `.godot` 복사, 끝나고 지움)로 찍었다.
- 커밋 b41f246 · 9c6c412의 메시지는 꼬리표 줄이 제목 줄에 붙었다(빈 줄 빠짐 — 고치지 않음).

## 4. 사용자가 결정해야 할 것

**판 S-G12**(`docs/HANDOFF_BOARDS.md` — 볼 것: 견줌 장 `S-G12.html`(스크래치패드, 지워졌으면 `%TEMP%\bravi-G12\V2\crop4x-*.png`) + 녹화 `%TEMP%\bravi-G12\reel\reel-stage.avi` + `play.ps1` 연습의 골목 판):

1. 원 그림과 이어 보이는가: 가 그렇다 / 나 티 난다(다시 — 생성 상한 2 안에서) — 기본 가.
2. 흔들림: 가 이대로 / 나 작게(`swing_deg` 반) / 다 크게(이동 6px까지) — 기본 가.

답이 없으면 기본값으로 G12b에 이어 간다. "작게" · "크게"는 `data/stage_motion/alley.tres`의 값만 고치는 작은 고침이다.

벽걸이 등을 `-Patch`로 다시 해 볼지(BACKLOG G12-1)도 정한다 — 기본은 뺀 채로 둠.

## 5. 다음 작업 제안

- **G12b**(남은 무대 셋의 물체 — court 두레박과 밧줄 · piazza 벽걸이 등 · dock 기중기 밧줄과 자루, 후보 표는 계획 G12의 근거 절, 생성 ≤ 6, 결정 7479~7484, 검토 tech, 끝에 `-Full`). 번호가 바뀌니 `/clear` 뒤 "곁 세션 계획 계속 진행해줘".
- 판 S-G12의 답이 "나" · "다"면 작은 고침(값만 또는 결정 7473의 고침 생성), 4배의 흠 셋(G12-2)은 ①이 "나"일 때 손본다.

---

라운드 1(계획 검토) · 최종 판정: tech APPROVE. 판 S-G12 열림.
