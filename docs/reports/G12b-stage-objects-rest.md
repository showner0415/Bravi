# 보고서 G12b — 남은 무대 셋의 물체(court · piazza · dock)

- 날짜: 2026-12-13 · 그림 곁 갈래 G(작업 폴더 `C:\godot\bravi-arttools` · 가지 `tools-art`)
- 계획: `docs/plans/G12b-stage-objects-rest.md` — 1회차 tech APPROVE(design 해당 없음), 차단 0, 비차단 제안 하나(`Patch` 상대 경로는 작업 나무 뿌리 기준 · 없으면 `FAIL no patch` · 덮는 자리는 그 물체의 가림 `owner == k`만 — 받아들임)
- 결정 7479~7484c · 테스트 T873(무대 표) · 이미지 생성 0장(상한 6 + 기술 실패 2) · 게임 코드 0줄 · 판정 0줄

## 1. 한 일

G12의 길(원 그림에서 물체를 오리고 구멍을 메워 `StageProps`가 얹어 흔든다)을 남은 무대 셋에 갖다 댔다. 무대마다 물체 하나, 이동은 판 S-G12 "작게"에 맞춰 2.0~2.5px. 도구에는 덮개 칸 `Clone = dx,dy`(같은 원 그림의 다른 자리에서 메움 — 못 가져오면 같은 행 `Donor`) · `Patch` + `PatchAt`(그 물체의 가림 자리만 덮음)을 더했다(차례 Donor → Clone → Patch). 두 칸 없는 덮개는 바이트 같음(alley 두 장 SHA256 같음 · `VERIFY OK`).

| 무대 | 물체 | crop | pivot | reach | 각 | 이동 | `seam_dY` | 메움 | 박자(hz_a · hz_b · mix) |
|---|---|---|---|---|---|---|---|---|---|
| court | 두레박과 밧줄 `well_bucket` | 201,516,99,174 | 250,520 | 166.7 | 1.2도 | 2.33px | 0.0597(도르래 테두리가 섞임 — 직접 재면 0.0044) | 같은 행 `Donor` 30 · Dilate 4 · Tol 10 · `Keep` 도르래 | 0.40 · 0.65 · 0.40 |
| piazza | 벽걸이 등 `wall_lamp` | 1500,252,57,96 | 1527,256 | 89.1 | 2.3도 | 2.38px | 0.0196 | `Clone = -50,0` · Bg 넷 · Tol 6 · Dilate 2 | 0.62 · 0.85 · 0.40 |
| dock | 밧줄 · 갈고리 · 자루 `rope_sack` | 321,156,120,528 | 390,162 | 516.5 | 0.38도 | 2.28px | 0.0066 | 같은 행 `Donor` -60 · Bg 다섯 · Tol 5 · Dilate 2 | 0.25 · 0.60 · 0.40 |

| 커밋 | 무엇 | 파일 |
|---|---|---|
| 794749c | 계획 | `docs/plans/G12b-stage-objects-rest.md` |
| 4c37743 (C0) | 도구 | `docs/style/tools/propcut.ps1`(`Clone` · `Patch` · `PatchAt`, `fill=` 꼬리) |
| 562eea8 (C1) | 데이터 · 그림 · 테스트 | `docs/style/tools/prop-court.psd1` · `prop-piazza.psd1` · `prop-dock.psd1`, `data/stage_motion/court.tres` · `piazza.tres` · `dock.tres`, `assets/art/stages/{court,piazza,dock}_base.png` · `props/court-well_bucket.png` · `piazza-wall_lamp.png` · `dock-rope_sack.png`(+ `.import` 오린 장 셋 `fix_alpha_border=false`), `assets/MANIFEST.md` 여섯 줄, `tests/stage_motion_tests.gd`(T873 무대 표) |
| C2 | 문서 | `docs/DECISIONS.md`(7479~7484c) · `BACKLOG.md`(G12b-1~5, G12-1 덧글) · `PROGRESS.md` · `HANDOFF.md` · `HANDOFF_BOARDS.md`(판 S-G12b) · 이 보고서 · `docs/plans/G07-animation-roadmap.md`(끝 표시) |

## 2. 직접 실행해서 확인한 것 / 확인 못 한 것

확인한 것:

- **가져오기**: CHECK OK 트리 fcefd56. **C1: CHECK OK 트리 696ef1a**(fast 41 ALL PASS — A 10 · B 9 · C 9 · D 13, 상대 57 same · UI `duel-` 10 same).
- **도구 연기**: Clone 215,0 OK · Patch(원 그림 자체) → 바탕 = 원 · 없는 파일 `FAIL no patch`.
- **V1(메인)**: 무대 셋 phase 13장씩 `RESULT: OK` · `propcut -CheckRest` court `rest_screen_px=191 outside_edge=0` · piazza `70 · 0` · dock `504 · 0` · `airdiff -Calm 433,847` court swing- `diff_max=191.38 diff_px=139419 calm_max=0` · swing+ `195.67 · 4060 · 0`, piazza `151.31 · 1237 · 0` / `152.53 · 11001 · 0`, dock `173.13 · 14477 · 0` / `171.13 · 91499 · 0` · `lum.ps1 -Stage` 무대 셋 × 위상 셋 모두 `band_bottom=0 band_max=0 H7=PASS` · reel 셋 `RESULT: OK`(`%TEMP%\bravi-G12b\reel-<무대>\reel-stage.avi`). `air_overlap_px` court 0 · piazza 608(그 자리 가림 장이 전부 불투명) · dock 0.
- **눈 판정**: W2 · V2(게임 창 장, sonnet) 셋 모두 "붙임". 4배에서만 보이는 흠 — court 두레박 · 밧줄 둘레의 옅은 크림색 테와 메운 벽의 옅은 사각 무늬 / piazza 등 둘레의 옅은 푸른빛 테와 희미한 세로 얼룩(swing-에서 등 받침 아래 왼쪽 옅은 푸른 점) / dock 밧줄 자리의 희미한 세로 결 · 부두 띠 위 가장자리 1~2px 틈(swing±에서 밧줄 줄무늬가 약간 가늘어지고 갈고리 위 밧줄 꺾임 — 2배에서만). 세 무대 모두 화면 크기의 정지 장에서는 흔들림 자체가 눈에 띄지 않음(이동 2.3px).
- **V3 verifier**: 창 `duel-` 10장을 앞(794749c) · 뒤(562eea8) 같은 때 이어 찍어 `HASH SAME 10 DIFF 0 NEW 0 GONE 0`.

확인 못 한 것:

- **부두(dock)의 게임 창**: 부르는 의뢰가 이 가지에 없어 창에서는 못 봤다(녹화 · 장으로만 — BACKLOG G12b-5).
- **프레임 단위 끊김**: 창 찍기가 1초에 한 장이라 못 본다(G12-6).
- **playtester는 부르지 않았다**(코드 0줄 — 도중 끔 · 켬 · 다시 열기는 G12에서 봄).
- **`-Full`**: 이 문서 커밋 뒤에 메인이 돌린다(결과는 닫음 커밋에).

## 3. 설계 문서와 다르게 구현한 부분과 이유

- **piazza는 reach 89라 계획의 1.1~1.4도가 아니라 2.3도**(이동 2.38px에 맞추려면).
- **court의 축은 눈대중 y 490이 아니라 도르래 블록 아래 끝 y 520.** 두레박은 우물 테두리 앞이 아니라 민무늬 베이지 벽 앞이라 같은 행 메움이 맞았다.
- **court `seam_dY` 0.0597**은 목표 ≤ 0.01을 넘지만 도르래의 검은 테두리가 지표에 섞인 탓이다(도르래 줄을 빼고 y 528 아래를 직접 재면 0.0044, W2가 눈으로 이음에 턱 없음 확인) — BACKLOG G12b-3.
- **court 덮개 고침 3번**(첫 덮개가 도르래 아래 테두리를 먹어 `Keep` · `Clone = -100,40`이 우물 지붕의 갈색 덩어리를 끌어와 Dilate 4 · Donor 30으로), dock 1번(Donor 60 → -60 — 오른쪽이 하늘이라 부두 띠 위에 하늘색 홈), piazza 0번. 생성은 쓰지 않았다.
- **dock은 대안("자루만")을 쓰지 않고 밧줄째**, 휨 없음(7482).
- piazza는 `Clone`으로 붙어 골목에서 못 뺀 등도 같은 길로 해 볼 만하다는 덧글을 BACKLOG G12-1에 달았다.

## 4. 사용자가 결정해야 할 것

**판 S-G12b**(`docs/HANDOFF_BOARDS.md` — 볼 것: 견줌 장 `S-G12b.html`(스크래치패드, 지워졌으면 `%TEMP%\bravi-G12b\V2\<무대>-*.png`) + 녹화 `%TEMP%\bravi-G12b\reel-court|piazza|dock\reel-stage.avi` + `play.ps1`(법정 · 광장, 부두는 녹화로만)). 무대마다:

1. 원 그림과 이어 보이는가: 가 그렇다 / 나 티 난다 — 기본 가.
2. 흔들림: 가 이대로 / 나 작게 / 다 크게(상한 6px) — 기본 가. **특히 세 무대 모두 화면 크기의 정지 장에서는 흔들림이 눈에 띄지 않는다는 판정이 나왔다**(2.3px) — 녹화로 보고 "크게"가 필요한지 정한다(BACKLOG G12b-2).

답이 없으면 기본값으로 닫고 G13으로 간다. "작게" · "크게"는 각 무대 `.tres`의 `swing_deg` 값만 고치는 작은 고침이다.

## 5. 다음 작업 제안

- **G13**(점검 — "움직임" 칸이 모든 주인을 멈추는지 · 프레임 시간(켬 · 멈춤) · 바이블 15절 · MANIFEST · BACKLOG, 판 S-G13, 검토 tech, 생성 0, 결정 7485~7494 · T874). 번호가 바뀌니 `/clear` 뒤 "곁 세션 계속해줘".
- 판 S-G12b의 답이 "나" · "다"면 작은 고침(값만 또는 결정 7483의 고침 생성).

---

라운드 1 · tech APPROVE
