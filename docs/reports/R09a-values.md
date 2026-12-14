# 보고서 R09a — 값 셋 (2026-12-11)

계획 `docs/plans/R09a-values.md` v1(design · tech 1회차 APPROVE, 라운드 1). 가지 `R09a-values`(작업 폴더 `C:\godot\bravi-r02b`). 앞선 문서 걸음: 판 R9의 답(결정 5109~5111) · R09 로드맵 v2(결정 5112~5115, 라운드 2 — design D1 → APPROVE · tech APPROVE).

## 1. 한 일

- `data/commissions/chains/carnival_2.tres` — 종 50 → 40초.
- `data/commissions/variants/after_hatter.tres` · `dance_booth.tres` — 끌어내기 N 3 → 2(`count` 줄을 지움), 사연 둘째 문단 "세 번 받아내" → "두 번 받아내".
- `tests/swap_tests.gd`(T526 표) · `tests/score_script_tests.gd`(T490 세 줄 — 새 값에서만 통과).
- `docs/rules/commissions.md` 37 · 40행.
- 문서: `docs/DECISIONS.md` 5109~5119, `docs/BACKLOG.md`(R08e-4 닫음 · R09a-1 · R09a-2), `docs/HANDOFF_BOARDS.md` 판 R9 닫음, `docs/PROGRESS.md`, `docs/HANDOFF.md`, 로드맵 · 계획 파일.

## 2. 확인한 것 / 못 한 것

- `tests/check.ps1 -Turn r09a -Budget 450` — `CHECK: OK`(열쇠 k1-190461c): 테스트 340개 통과, 걷기 골든 42 · 100 same, UI 3장 same.
- 봇 여섯 걸음(60판씩, 결정 5118): 평균 판 길이 47.3~93.6초로 모두 30~180초 안.

| 판 | 손 | 100점 | 평균 길이 |
|---|---|---|---|
| `carnival_2`(종 40초) | 팔을 노리는 손 | 26 (종을 지킨 판 43%) | 47.3초 |
| `after_hatter`(N 2) | 모르는 손 / 아는 손 / 물러서는 손 | 49 / 52 / 45 | 63.7 / 61.8 / 93.6초 |
| `dance_booth`(N 2) | 모르는 손 / 아는 손 | 23 / 57 | 66.0 / 90.6초 |

- 못 한 것: 창에서의 확인(조건 글 "2번" · "종(40초)"이 보이는가) — 글은 값에서 지어지고 UI 찍기는 그대로였다. 손맛은 판 R10에서 사용자가.

## 3. 설계 문서와 다르게 한 것

- 없음. `dance_booth` "해냄" 대본 줄의 끝 시각을 19초 → 14초로 당긴 것은 구현자의 고름(받아냄이 둘로 줄어서).
- 로드맵 v2에서 버릇 피하기의 대상이 좁아졌다(07 굴리엘모 · 05 아고스티노 꼴만 — 다른 연속 막힘 상대는 막힌 수를 끊는 손이 없다). 사용자의 답 "새 조건 셋"은 그대로다.

## 4. 사용자가 결정해야 할 것

- 지금은 없음. 판 R10에서 물을 것 둘(BACKLOG R09a-1 · R09a-2): `after_hatter`는 버릇을 모르고 쳐도 아는 손만큼 해낸다(49 / 52) · 종 40초는 봇이 절반 넘게 놓친다(43%).
- 알림: 버릇 피하기는 굴리엘모 · 아고스티노 꼴의 상대에서만 선다. 기존 판 가운데 이 조건으로 바뀌는 것은 `pair_hatter` 하나다.

## 5. 다음 작업 제안

- R09b — 져 주기의 "공격 없이" 셈(갈래 (나): 막기 · 받아넘김에도 그 시계가 늦거나 되돌아가게. 먼저 대본으로 의심 항목을 가른다). 그 뒤 R09c(궂은일 반쯤의 맹세).
