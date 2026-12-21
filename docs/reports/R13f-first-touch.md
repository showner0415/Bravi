# 보고서 R13f — 첫 피의 첫 닿음 틀 + 시험 판 둘 (2026-12-21)

계획 `docs/plans/R13f-first-touch.md` v1 · 가지 `R13f-first-touch` · 결정 5431~5435 · T595 · T596 · T597 · 커밋 계획 b938d4d → C1 d3059cc

## 1. 한 일

- **틀**: `FirstBloodCondition`에 칸 `first_touch_parts`(비면 옛 첫 피 그대로) · `first_touch_miss_score`(75)와 함수 `first_touch` · `first_touch_missed`. 첫 닿음 = 판의 첫 `ATTACK` 가운데 스침 · 유효타(런지 · 맞받음은 들고 송곳 가림 · 머리 피함은 빠짐, 모자도 닿음). 바란 곳 밖이면 본 점수 상한 75(머리 유효타 40과 겹치면 낮은 쪽).
- **알리는 곳 넷**(화면 코드 0줄): 조건 글 `describe()` · 빈틈의 귀띔 `opening_hint`("첫 칼은 다리에") · 닿은 순간 `attack_note`("첫 칼 — 바란 대로" · "첫 칼 — 어긋남(75점까지)") · 결과판 내역 `explain`("첫 칼 — 칼 든 팔, 바란 곳(다리)이 아니라 75점까지").
- **순간 열쇠**: `MomentLine.Moment.FIRST_TOUCH_MISSED`(값 8, SUCCESS 구간) · `holds`의 셋째 인자 `conditions`. 75점은 팁 문턱 위라 열쇠가 없으면 칭찬 줄이 나온다.
- **시험 판 둘**(`data/trials/`): `r13f_touch_legs` · `r13f_touch_hand` — 에밀리오 × 01 바르톨로 1단, 보수 45 · 팁 25, 덤 · 가산 · 덧조건 0. 진짜 판 0(`REAL_TOUCH_TABLE = []`).
- **바뀐 파일**(d3059cc, 17개): `data/trials/r13f_touch_hand.tres` · `r13f_touch_legs.tres` · `scripts/commission/commission.gd` · `first_blood_condition.gd` · `moment_line.gd` · `tests/first_touch_tests.gd`(새, T595~T597) · `duel_stats.gd` · `impact.psd1` · `intent_tests.gd` · `moment_tests.gd` · `run_duel_stats.ps1` · `run_tests.gd` · `score_script_tests.gd` · `story_words_tests.gd` · `ui_shots.gd` · `verify.ps1`. 문서: DECISIONS 5431~5435 · `docs/rules/commissions.md` · PROGRESS · BACKLOG R13f-1~5 · HANDOFF_BOARDS 판 R17.
- **테스트**: T572에 "첫 칼" 낱말 묶음, T590에 "첫 닿음 판에는 가산 0", T593에 열쇠의 짝, T490 줄 다섯(`ROW_COUNT` 215 → 220). 봇 `touch,` 줄(`on` · `first_try` · `missed` · `full`), 걸음 여섯 `r13flegs` · `r13flegsarm` · `r13flegsthrust` · `r13fhand` · `r13fhandarm` · `r13fhandthrust`. UI 장 둘 `duel-first-touch-hint` · `duel-first-touch-result`.

## 2. 확인한 것 / 못 한 것

- check OK `k1-80a6a3d`(테스트 483 전부 PASS · 걷기 골든 same · UI 175 same + 새 장 둘). 첫 부름에서 통계 조각 S1이 Godot 시작 충돌(종료 코드 -1066598273, 결과 줄 없음)로 FAIL, 같은 명령을 다시 돌려 OK(일시적).
- `-Full` OK `k1-a58e2fc`(R13g의 믿는 바탕).
- PNG 둘 눈 판정(sonnet) 통과: 귀띔이 상대 머리 위 · 겹침 없음, 조건 글 패널 안, 결과판에 충족도 75 · 첫 칼 줄 · 「손님 말」.
- 봇 60판(`-Opening 3 -Nine -Early 0.2`, 1단):

| 판 | 손 | 100점 | first_try | 평균 |
|---|---|---|---|---|
| 다리 | 아는 손(`-Counter low -Finisher low`) | 60 | 60 | 55.2초 |
| 다리 | 게으른 팔(`-Counter arm -Finisher top`) | 0(전부 75) | - | 49.1초 |
| 다리 | 게으른 찌르기(`-Counter thrust`) | 0(전부 75) | - | 54.7초 |
| 손등 | 아는 손(`-Counter hand -Finisher top`) | 60 | 36 | 48.4초 |
| 손등 | 게으른 팔 · 찌르기 | 0(전부 75) | - | - |

  문(아는 손 ≥ 30 · first_try ≥ 30 · 30~150초 / 게으른 손 ≤ 10) 둘 다 넘음.
- **못 한 것**: 창 손맛(판 R17), 진짜 판(R13k), 다른 상대에서의 봇 문(바르톨로 하나만).

## 3. 계획과 다르게 된 것

- 계획은 UI에서 `select` 장 하나가 다르다고 했으나 same(찍기의 글 기록에 시험 판 목록의 새 줄이 안 실리거나 목록 밖 — 원인 안 봄, BACKLOG R13f-3).
- 테스트의 돈 단언은 값을 박지 않고 `DayState.payout(75, 45, 25, economy)`와의 일치 · 100점 판보다 작음 · 0보다 큼으로.
- `attack_note`는 첫 닿음이 기록의 마지막 ATTACK인지를 사건의 동일성(`is_same`)으로 본다.
- `touch,` 줄의 `parts`는 부위 번호.

## 4. 사용자가 결정해야 할 것

- 없음. 판 R17(가산 · 순간의 한마디 · 첫 닿음, `docs/HANDOFF_BOARDS.md`)은 사용자가 직접 해 보고 답한다 — 열어 두고 멈추지 않는다.

## 5. 다음 작업 제안

- R13g로 이어 간다(T588은 R13g 몫). R13k(진짜 판에 첫 닿음)는 BACKLOG R13f-2 · R13f-4를 받는다.
- 합칠 때: 스토리 가지(`story-120`)가 `tests/score_script_tests.gd` · `verify.ps1` · `ui_shots.gd` 등 테스트 표를 고쳤다 — 줄 단위로 합치고 `ROW_COUNT`는 두 쪽의 더한 수를 합쳐 다시 센다.

검토 1회 · design APPROVE · tech APPROVE(권고 둘 — payout 인자 넷은 지시문에 반영, "어긋남이 내 탓으로 느껴졌나" 물음은 판 R17에).
