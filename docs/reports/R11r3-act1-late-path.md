# R11r3 보고 — 1막 뒤쪽에 난이도의 길을 얹기

계획 `docs/plans/R11r3-act1-late-path.md` v1.1 · 가지 `R11r2-difficulty-path` · 결정 5346~5350 · 2026-12-15 · 검토 2회(1회차 design APPROVE · tech REVISE T1 → v1.1 tech APPROVE, design 이전 승인 유지)

## 1. 한 일

U1의 답(5345)대로 1막 뒤쪽(61~98일차)의 판 둘에 띠 2의 "종 전에"를 새로 얹었다.

| 날 | 판 | 상대 · 화면 단 | 얹은 것 | L(봇 60판) | 종 | q (천장 0.95) | 종 안에 끝낸 판 |
|---|---|---|---|---|---|---|---|
| 64 | `chains/physician_1` 대련 | 12 페루초 · 5 | 종 전에 -30, 자세 칸 3 → 4 · 되찾는 칸 2 → 3(몫 12) | 104.5초 | 95초 | 0.909 | 26 / 60 |
| 74 | `chains/physician_3` 첫 피 | 05 아고스티노 · 6 | 종 전에 -30 | 45.5초 | 40초 | 0.879 | 18 / 60 |

- 사연 둘째 문단에 숫자 없이 종 문장을 넣었다(5297). `physician_1`: "… 회관 종이 울리기 전에 끝내 주시오."(둘째 문단 81자 · 전체 242자), `physician_3`: "… 얼굴은 두시오. 종이 울리기 전에 끝내 주시오. 원로께 청할 게 있소. …"(96자 · 233자). 첫 문단은 그대로.
- `partial_line`: `physician_1` "세 번이 안 됐거나 종이 먼저 울렸소. 모자란 만큼 덜겠소." · `physician_3` "첫 피는 냈소만 얼굴이었거나 종이 먼저였소. 덜겠소."
- 새 시험 T574(`R11R3_FILES`), T573 `PATH_LEN` 두 줄, T523 ① 허용, T490 늦음 줄 둘(178줄), 봇 걸음 `r11r3lenphys1` · `r11r3lenphys3`, UI 장 둘 `counter-phys-bell` · `counter-phys3-bell`(164).
- R11c에 남긴 판은 BACKLOG R11r3-2.

바꾼 파일: `data/commissions/chains/physician_1.tres` · `physician_3.tres`, `tests/difficulty_path_tests.gd` · `overlay_tests.gd` · `score_script_tests.gd` · `ui_shots.gd` · `run_ui_shots.ps1` · `impact.psd1` · `verify.ps1`, 문서(`docs/DECISIONS.md` · `BACKLOG.md` · `PROGRESS.md` · `HANDOFF.md` · `HANDOFF_HISTORY.md` · `docs/rules/commissions.md` · `CLAUDE.md` 9장 ② · 계획 · 이 보고서). `scripts/` 0줄. 커밋: 계획 `94ff891` · C1 `421d145` · C2 `fb87778` · C3(문서).

## 2. 직접 실행해서 확인한 것 / 확인 못 한 것

- 확인함: C1 `check` OK `k1-e0a298d`(tests 전부 PASS · 걷기 골든 same · UI 162 same). C2 `check` OK `k1-db6d05a`(T573 · T574 · T490 포함 tests 전부 PASS · 걷기 골든 same · UI same 162 + 새 장 2). 묶음의 `-Full -Long` OK `k1-db6d05a`(통계 층 포함 tests 전부 PASS · 걷기 골든 42 · 100 · 500 · 긴 걷기 3000 OK · 상대 찍기 57 · 패턴 125 · UI 164). 봇 걸음 둘(60판씩, 위 표). 새 카운터 장 둘의 눈 판정(하위 에이전트) — 말풍선 · 조건 글 넘침 없음, 조건 줄 "종(95초) 전에 끝내기 · 넘기면 -30" · "종(40초) 전에 끝내기 · 넘기면 -30"이 보임.
- 확인 못 함: 사람 손으로 치는 손맛(64 · 74일차가 실제로 더 빡빡하게 느껴지는가). `physician_1`의 자세 칸을 올리기 전 길이는 재지 않았다(견줌 없음). 게임 창 플레이는 하지 않았다.

## 3. 설계 문서 · 계획과 다르게 한 부분과 이유

- **72일차 `customs_dice` → 74일차 `physician_3`**: 스토리 가지 `story-113`의 `marketday_4`가 코르넬리아(08)의 시간 창 판이라 합치면 08이 셋이 된다(T559 ⑥). 계획 작업 0-2가 정해 둔 갈음이다(5346). 이 때문에 두 판이 같은 연계(의사 타데오)의 1 · 3번째 판이 됐다 — 열흘 사이 대련 + 종 · 첫 피 + 종.
- **`physician_3`의 사연에서 "그 피는 내가 꿰매겠소" · "이기든 지든"을 뺐다**: 둘째 문단 110자 안에 종 문장을 넣으려고. "다음 역병엔 둘이 남읍시다" · "나도 갈 별장이 없어 남았을 뿐이오"는 글자 그대로 남겼다.
- **UI 장 둘을 새로 더했다**(검토 tech T1): 계획 v1이 기대한 `counter-taddeo`는 다른 찍기 도구의 장이라 보통 check에서 안 찍힌다.

## 4. 사용자가 결정해야 할 것

- 지금 답할 것은 없다. 판 R15에서 물을 것(BACKLOG R11r3-1): 64 · 74일차가 앞의 종 판보다 빡빡하게 느껴졌나, `physician_1`의 자세 칸 4가 보였나 · **판이 너무 길지 않았나**(봇 평균 104.5초, 60판 가운데 3판이 제한 시간 150초에 걸림 — 15일차 같은 종류 `dojo_1`은 43초).
- 스토리 갈래와 합칠 때 `physician_3`의 `partial_line`이 부딪친다(BACKLOG R11r3-3 — 두 글을 잇는다).

## 5. 다음 작업 제안

R11c(덤 늘리기 — 5299, planner부터 · design · tech 둘 다) → R11d(점검 · 공용 ff) → 판 R15.
