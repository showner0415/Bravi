# 보고서 R03: 부상 — 다치면 치료비에 그날 남은 결투 하나

- 계획: `docs/plans/R03-injury.md` v2. 검토 2회(1회차 v1.1 디자인 APPROVE · 기술 REVISE T1~T3 → 2회차 v2 기술 APPROVE, 디자인 이전 승인 유지). 상한을 다 썼고 차단은 남지 않았다.
- 근거: R01의 M2 "지금 수용(R03)" · 판 R-2 "져 준 판은 줄이지 않는다". 사용자 답(2026-11-29, 검토 전): Q1 나 대련은 줄이지 않고 받아 주기는 줄인다 · Q2 나 약속된 손님은 지킨다(R03b) · Q3 나 1일차부터.
- 가지 `r03-injury`(작업 폴더 `C:\godot\bravi-r02b`). 구현 커밋 `fc08f62`. 상태(2026-11-29): 끝, **합치지 않았다**. 문서는 커밋 전이다. 합침은 R03b · R03c 뒤에 함께(결정 1218).

## 1. 한 일

- **규칙**: 유효타를 맞고 진 판(`PLAYER_DEFEATED`)이 치료비에 더해 그날 남은 결투 하나를 가져간다. 마지막 결투의 부상은 치료비뿐이다. 져 주기 · 대련의 패배는 결투를 줄이지 않는다(치료비는 낸다). 1일차부터. 값은 `data/economy_rules.tres`의 `injury_duel_cost_by_day = PackedInt32Array(1)`(스크립트 기본은 빈 표 — 꺼짐, 결정 1213).
- **셈**: `EconomyRules.injury_duel_cost_by_day` · `CommissionCondition.spares_injury_duel()`(`throw_undetected_condition.gd` · `spar_condition.gd`가 참, `Commission`이 묻는다) · `DayState`의 결과 `duel_cost`(`finish_duel`에서 `results.append` 앞) · `duels_lost()` · `duel_limit()`. 저장에 새 칸 없음(`SAVE_VERSION` 1).
- **화면**: 카운터 `AcceptNote`(조건 `waiting_count() >= duels_left() − 1`, 자리 (910, 670)) · `InjuryNote`(`waiting_count() >= duels_left()`이고 돌려보낸 한마디가 없을 때). 정산의 부상 줄 꼬리(`waiting_count() > duels_left()`) · 머리 줄의 분모 `duel_limit()` · `MissedNote`의 글머리. 폐점 `MissedLine`.
- **테스트**: 새 `tests/injury_tests.gd`(T300~T304, `tests/run_tests.gd`에 한 줄). 고친 기존 테스트는 T33 하나(`tests/day_tests.gd` — 둘째 기록을 봇의 깃털 판으로, `not injured` 단언. 깃털의 패배가 이제 폐점으로 이어진다). 스모크 `tests/day_smoke.gd`는 1일차의 순서를 미리 박지 않고 정산마다 센 값으로 다음 걸음을 붙인다. UI 찍기 장 여섯(`tests/ui_shots.gd` · `tests/run_ui_shots.ps1`의 `$count` 57 → 63).
- **고친 파일**(구현 커밋, 열일곱 파일): `data/economy_rules.tres`, `scripts/commission/{commission,commission_condition,counter,spar_condition,throw_undetected_condition}.gd`, `scripts/economy/{closing,day_state,economy_rules,settlement}.gd`, `tests/{day_smoke,day_tests,injury_tests,run_tests,ui_shots}.gd`, `tests/injury_tests.gd.uid`, `tests/run_ui_shots.ps1`.
- **문서**: `docs/DECISIONS.md`(새 절 "계획 R03", 결정 1200~1219와 답 · 검토 · 구현 · V3의 수 · 판 R3의 답), `CLAUDE.md`(3장 "부상" 일곱 줄, 5장 "아직 없는 것", 6장에 한 마디), `docs/BACKLOG.md`(018-F12의 "다시 볼 때", 새 절 R03-1~R03-5), `docs/HANDOFF.md`(1번 맨 위 문단 · 3번 한 줄), 이 보고서.
- **고치지 않은 것**: `scripts/duel/` · `scripts/ai/` · `data/opponents/` · `data/commissions/` · `data/days/` 0줄. 저장 형식, 치료비 20 · 임대료 60 · 업그레이드 넷의 값, 도움말, 결투의 결과 패널.

## 2. 직접 실행해서 확인한 것 / 확인 못 한 것

**확인한 것**(verifier)
- V1 테스트 204/204(조각 열여덟, 오류 0). V2 스모크 OK · `UI SHOTS OK 63`. 골든 `EVENT DIGEST OK 32 skipped 0`.
- 스모크의 1일차 줄: "부상 1회 · 줄어든 결투 1 · 치른 결투 2/3 · 만나지 못한 손님 1".
- V3(봇 60판씩, 3일차 빈틈 0.64, 9칸, 높이를 10% 틀림. 원문은 `%TEMP%\bravi-R03\v3.txt`): 대련 `spar` 패배 20/60(줄지 않음 — 견줄 수로만) · 받아 주기 `close_baker` 33/60 · `washer_ledger` 34/60 · 모자 `pair_hatter` 9/60.
- 판 R3: 메인이 장 여섯(`%TEMP%\bravi-R03\shots\ui\`)과 V3 표를 브라우저에 띄워 사용자에게 물었다(4번).

**확인 못 한 것**
- 게임 창에서 직접 플레이하는 손맛(1~3일차를 일부러 져 보기)은 사용자가 했는지 이 보고서가 알지 못한다. playtester는 부르지 않았다(계획).

## 3. 설계 문서와 다르게 구현한 부분과 이유

- 스모크의 2일차 건너뛰기 조건을 `duels2 < 3`으로 하고, 건너뛰기 갈래의 마지막 걸음을 정산에서 센 값으로 붙였다(계획은 걸음을 미리 박지 않는 것까지만 적었다).
- 작업 0의 Grep 대조(`TEST_FILES` 이름 수 57)는 따로 하지 않고, 조각 표의 이름을 하나씩 돌렸다. 빠진 이름이 있으면 V1의 합 204가 어긋난다.
- 4c(기존 테스트의 기대값 고침)는 T33 하나뿐이었다.
- CLAUDE.md 9장의 긴 줄은 고치지 않았다(결정 1216 — 합칠 때 한 마디).

## 4. 사용자가 결정해야 할 것

받은 답(판 R3, 2026-11-29): R3-1 읽힌다 · R3-2 읽힌다 · R3-3 **다) 막는 물건을 가게에** — 규칙은 그대로 두고(1일차부터) 부상의 결투 감소를 막는 업그레이드를 따로 계획으로 더한다.

뒤 계획이 물을 것:
- R03b: 플래그 없는 이야기 손님(귀족)도 지킬지(의뢰의 칸 ① 새 칸 없이 `sets_flags` / ② 새 칸). 끝의 판 R3b: 6일차를 다친 채로 지나 약속된 손님이 들어오는 것이 읽히는가.
- R03c: 막는 물건의 값 · 효과(결투 하나를 지켜 주는 횟수, 값, 상비약 상자 · 누빈 조끼와의 관계).

메인이 정한 것(되돌리기 쉽다): R03 · R03b · R03c를 같은 가지에서 잇달아 하고 셋이 끝난 뒤 함께 합친다(결정 1218의 뜻을 R03c까지 넓힘).

## 5. 다음 작업 제안

차례: **R03b(약속된 손님은 지킨다) → R03c(막는 물건) → R06a → R04 → R05a → R05b → R06 → R07.** R03b와 R03c는 계획 파일이 없다 — planner부터. R03b의 뼈대는 R03 계획 5절, R03c는 BACKLOG R03-1. 번호는 결정 1220~, 테스트 T305~. 합칠 때의 확인 넷과 부딪히는 자리 셋은 HANDOFF 1번에 있다.

라운드 수와 최종 판정: 검토 2회, 디자인 APPROVE · 기술 APPROVE.
