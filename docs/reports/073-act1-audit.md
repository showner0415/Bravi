# 073 — 1막 점검 · 판 S-L-2 보고 (2026-12-12)

계획 `docs/plans/073-act1-audit.md` v2 — 검토 2회(1회 design REVISE D1 · D2 · tech REVISE T1 · T2 → 새 planner가 v2 → 2회 design APPROVE · tech APPROVE). 가지 `story-073`(작업 폴더 `C:\godot\bravi-096e2`). 결정 2701~2710, 새 테스트 T451. 새 콘텐츠 · 그림 0.

## 1. 한 일

- **V0(재기)**: 여섯 손 100일 걷기 · 5장만의 세 손 · 실제 일정의 `ch5losedecline` · 사는 손 세 손 — `C:\godot\bravi-073-gold\v0\`. 바탕의 `character_tests`로 `INFO T424` 줄.
- **C1**:
  - `tests/character_tests.gd` — 입체 문턱을 켬(`STRICT := true`). `KNOWN_SHORT`(지금 모자란 열 줄 — 넘긴 곳이 자리 표에 있는 것만) · `STRICT_IDS`(1막 사람 37). `game_report`가 사람마다 판 · 단계 모자람을 따로 견줌. 표본 단언 넷.
  - `tests/chain_tests.gd` — T451(맹세: `story.oath_bent` 의뢰는 평판 음수 · 연계마다 하나까지 · 열쇠에는 없음, INFO로 조건별 의뢰 수).
  - `tests/story_save.gd` · `tests/story_save_main.gd` · `tools/play-story-ch1.ps1` — `-Day 61 · 82 · 87`(늘 해냄 · 반반 · 못 해냄 손의 1막이 닫힌 다음 날 아침, 사는 손으로 걸음. 날이 낡으면 `STORY SAVE FAIL`).
  - `data/commissions/chains/fathers_sword_3.tres` — 오타 "크게 휘두오" → "휘두르오"(BACKLOG 093-1).
- **C2(문서)**: 이 보고서, `DECISIONS.md` 2701~2710, `BACKLOG.md` "계획 073 가름" 절 · 073-1~4, `HANDOFF_BOARDS.md` 판 S-L-2 표(L-1~L-15), `docs/story/characters-audit.md`(셈 줄 · 멧돼지 · 073b 줄), 로드맵 074 399행 · 091 415행, `PROGRESS.md`, `HANDOFF.md`, `CLAUDE.md` 9장.

### 1막 대조 표

| # | 기준 | V0 · V1의 값 | 판정 |
|---|---|---|---|
| A1 | 1막의 끝 날 | `bandend` 늘 해냄 60(60-66) · 반반 81 · halfb 78(60-85) · 거절 손 68(60-72) · 못 해냄 둘 86(60-100). 장 첫날 `band` 42줄 모두 OK | 지킴 |
| A2 | 5장을 다 지고 거절까지 | only5 `ch5losedecline` 5장 2 → 9일 `declined` · `ch5limit=OK`. 실제 일정에서도 걸림 — 5장 60 → 67 `declined` · OK | 지킴. `ch5worst`(only5)는 `OVER`(19일 · 한도 18) — BACKLOG 073-1 |
| A3 | 늦어도 | `walkvia`의 `latest`는 못 해냄 둘의 다섯 장뿐(10줄). 나머지 네 손은 다섯 장 모두 `gates` | 지킴 |
| A4 | 비율 | `walkratio 1-end` 늘 해냄 40 · 반반 35 · halfb 36. 20일 창 38 · 38 / 35 · 37 · 27. `walkgap` 1 · 3 · 2 · 2 · 3 · 3 | 지킴(40은 창의 위 끝 — L-13) |
| A5 | 연계 열둘 | `walkknot,<손>,100,12` 여섯 손 | 지킴 |
| A6 | 사람 | 상대 파일 14(074 뒤 넷 — 로산나 · 페루초 · 마르치아 · 우고), `NO_PORTRAIT` 빈 목록, 테스트 PASS | 지킴 |
| A7 | 메인 보강 여덟 | 077 · 088 · 088b · 088c · 072(`PROGRESS.md`) | 지킴 — 088-4(증인 줄 돌려 뽑기)만 097로 |
| A8 | 틀 | `SAVE_VERSION := 1`, 표시 · 왕복 테스트 PASS | 지킴 |
| A9 | 하루의 한계 | `walkqueue` 여섯 손 4(한도 5) | 지킴 |
| A10 | 확인 | V1 `check.ps1` OK(테스트 413 + 통계 9 · 스모크 · 골든 SAME · 찍기 57 · 125 · UI 170). `-Full` · `-Long`은 아래 2번 | 지킴 |
| A11 | 돈 쓸 곳 | 사는 손: 늘 해냄이 다 산 날 85(1막 끝 60 뒤), 반반의 첫 새 물건 13일차 | 지킴(089 때 78 → 85 — 090 견습 뒤의 값) |
| A12 | 첫머리 | 테스트 PASS | 지킴 |
| A13 | 장 다섯 · 의뢰 | T451 ③ — 열쇠 다섯에 `oath_bent` 없음 | 지킴 |
| A14 | 클라이맥스 | 실제 일정 `ch5limit=OK`(못 해냄 86 — 6일 · 세 판) | 지킴 |
| A15 | 1막의 끝 | T449 · T450 PASS, `walkinterlude` 61 · 82 · 79 · 69 · 87 · 87 | 지킴 |
| A16 | 입체 문턱 | T424 PASS(표 밖 모자람 0) — 표의 열 줄은 아래 | **어긋남 셋 → 073b** |
| A17 | 맹세 | T451 PASS — `oath_bent` 의뢰 둘(`noble_baker` · `noble_ledger`, 연계 밖) | 지킴 |

### 문턱 표(`KNOWN_SHORT`)

| 사람 | 모자람 | 넘긴 곳 |
|---|---|---|
| 멧돼지 | 판 2/4 (셋 미만) | 073b(095 합침 → 3) → 097 +1(S2 몰이 판) |
| 라파엘레 | 판 2/4 (셋 미만) | 073b(095 합침 → 3) → 097 +1 |
| 오타비아 | 판 2/4 (셋 미만) | 073b(판 하나 새로) |
| 토마소 | 판 3/4 | 097 |
| 클라라 · 에밀리오 · 가스파로 · 이네스 · 오르솔라 · 비토리오 | 단계 2/3 | 097(S2) |

### 맹세 표(의뢰 137 — T451 INFO)

첫 피 23 · 부위 68 · 대련 17 · 받아 주기 12 · 무장 해제 10 · 티 안 나게 지기 7. "끝"을 바라는 낱말 Grep 열두 파일 가운데 가장자리는 `noble_baker` · `noble_ledger`(궂은일 꼴 — 평판 음수 · `story.oath_bent`)뿐. `fathers_sword_1`은 표지(칼 든 팔 한 줄)로 가름 — 4번.

## 2. 직접 실행해서 확인한 것 / 확인 못 한 것

- 확인함: V0 걷기 넷 `RESULT: OK`. V1 `check.ps1` `CHECK: OK`(트리 bf61f44 — C1의 테스트 · 도구, 오타 고침 앞). 저장 도구 `-NoPlay`: 옛 꼴 열여섯 OK · `-Day 61` · `82` OK(`ACTEND` always 60 · half 81) · `-Day 61 -KnotFail` FAIL(기대대로). `-Day 87`은 첫 실행 FAIL(음수 돈 −5090 — 3번) → 고친 뒤 OK(`ACTEND` fail 86, 앞 셋 `draper_belt` × 바르톨로 · `notary_adele_failed` × 아고스티노 · `usurer_exam` × 마르치아). **C2 문서 트리 3b84d7f에서 `check.ps1 -Full` `CHECK: OK`**(테스트 413 + 통계 층 9 ALL PASS · 스모크 · `storygold` · `storygold100` SAME · 찍기 57 · 125 · UI 170 same) **· `-Long` `CHECK: OK`**(`storygold500` · `storylong` 3000). 테스트 시간(2709): V1의 `tests wall: 214s`(나란히 4) — 661초 안.
- 확인 못 함: 창에서의 플레이 전부(판 S-L-2가 그것이다).

## 3. 설계 문서와 다르게 구현한 부분과 이유

- **`-Day 87`의 음수 돈**: 계획은 "음수면 `STORY SAVE FAIL`"(걷기가 음수를 되돌린다는 전제). 실제로는 못 해냄 손의 87일차 돈이 −5090이고 게임의 정산에는 돈의 바닥이 없다(`day_state.gd`의 `money -= expenses`). 그래서 음수 그대로 쓴다.
- **`install_hand`**: 계획은 "always 그대로", 구현은 그 날의 손(always · half · fail).
- **판 셋 미만 셋(A16)**: 계획은 멧돼지만 내다봤다. 라파엘레(095가 채움 — 095가 이 나무에 없음) · 오타비아(자리 표의 "4"가 틀림 — 실제 2)가 더 나왔다. 2704 ④대로 073b.
- **BACKLOG 가름**: 초안에서 열일곱 줄이 달라졌다 — 이미 닫힌 줄 열(088-1 · 093-5 · 086-1 · 069-6 · 066-1 · 068-1 · 069-2 · 070-3 · 069-7 · 071-4), 옮긴 줄(088-4[틀] ① → 097 · 085-2 ① → 판 · 096-3 ③ → 그대로 · 096e2-4 ③ → 규칙 갈래 · 088-3 → 판 S-U), 빠졌던 줄 셋(065-3 · 065a-4 · 075c-2).
- **`HANDOFF_BOARDS.md`**: 옛 S-L-2 줄을 지우지 않고 새 표를 그 위에 두었다(옛 줄은 근거로 남김).
- **오타 고침의 design 검토**는 부르지 않았다(BACKLOG가 적어 둔 한 글자).
- **막간 손님 판은 61일차 저장에 없다**: 늘 해냄 손에서 64일차에 선다 — 판 표에 적음.

## 4. 사용자가 결정해야 할 것

- **판 S-L-2**(`docs/HANDOFF_BOARDS.md` — L-1~L-15). 답이 없으면 지금 값 그대로 간다.
- **073b의 범위**: `story-095b`를 이 가지에 합치고 오타비아의 판 하나를 새로 짓는다(메인이 대신 고름 — 097 앞). 095c-2(76일차 판의 자리)가 함께 걸린다.
- `fathers_sword_1`의 말씨(L-15 · BACKLOG 073-4).

## 5. 다음 작업 제안

- **073b**(같은 번호의 덧계획): 095 합침 + 오타비아 판 하나 + 자리 표의 판 수 칸 다시 적기 + `KNOWN_SHORT` 줄이기.
- 그 뒤 **097**(2막 로드맵) — 받을 것: 판 S-L-2의 답 선 줄, BACKLOG 073 가름의 "097" 줄, `KNOWN_SHORT`의 `to: "097"`, "2막 점검이 2막 사람을 `STRICT_IDS`에 더한다".
