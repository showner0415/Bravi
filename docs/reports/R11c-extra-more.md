# R11c 보고 — 덤 늘리기

계획 `docs/plans/R11c-extra-more.md` v2 · 가지 `R11c-extra-more`(바탕 `d8a1903`) · 결정 5351~5359 · 2026-12-15 · 검토 2회(1회차 design REVISE D1 · tech REVISE T1 · T2 → v2 → 2회차 둘 다 APPROVE)

## 1. 한 일

진짜 판 둘에 덤 주문을 얹었다(띠 2, 값은 임시 — 판 R15가 거른다). 사연 · 한마디 · 조건 · 일정은 0줄(덧붙이기만).

| 날 | 판 | 상대 | 본 조건 | 덤 | 감점 | 팁 |
|---|---|---|---|---|---|---|
| 62 | `chains/relic_1` | 순례자 베네데토 × 14 우고 | 첫 피 | 맞음 금지 | 30 | +17 |
| 72 | `variants/customs_dice` | 노름꾼 가스파로 × 08 코르넬리아 | 첫 피 | 밀착에서 끝내기 | 35 | +17 |

- 덤 글(5353): `relic_1` "할 수 있다면 한 대도 맞지 마십시오. 함 앞입니다." / `customs_dice` "할 수 있다면 코앞에서 끝내 주시오. 곁판이 걸렸소." (done · missed는 결정 5353).
- 코드 `scripts/economy/day_state.gd` `finish_duel` +5 −1: 덤만으로 팁 문턱(70) 이하로 내려온 판은 의뢰인의 `partial_line`을 비워 공통 반쯤 문구를 낸다(5352). 띠 1 덤 판(`bet_falls` · `washer_ledger`)을 두 번 어긴 50점 판의 반응 글도 함께 바뀐다(시험 실패 0). 저장 · 돈 · 평판 0.
- 시험: 새 T575 "덤의 띠" · T576 "덤만으로 반쯤" · T561 ③ ④는 띠 1에만 · T556 ⑩ `MONEY_LADDER` · T558 카드 둘 · T490 덤 줄 일곱(`ROW_COUNT` 185). 걸음 넷 `r11crelic` · `r11crelicwrong` · `r11cdice` · `r11cdicewrong`, UI 장 둘 `counter-relic-extra` · `counter-dice-extra`(166).
- 뺀 판: `rival_milliner` · `lace_3`(`STORY_PENDING`) · `bet_hand` · `draper_awning` · `lace_1` · `physician_1` · `physician_3`(5351).

바꾼 파일: `data/commissions/chains/relic_1.tres` · `variants/customs_dice.tres`, `scripts/economy/day_state.gd`, `tests/extra_order_tests.gd` · `score_script_tests.gd` · `verify.ps1` · `ui_shots.gd` · `run_ui_shots.ps1` · `impact.psd1`, 문서(`docs/DECISIONS.md` · `BACKLOG.md` · `PROGRESS.md` · `HANDOFF.md` · `HANDOFF_HISTORY.md` · `docs/rules/commissions.md` · `day-and-reputation.md` · 계획 · 이 보고서). 커밋: 계획 v2 `58938bd` · C1 `344bdfa` · C2 `3c254a7` · C3(문서). push 안 함 · 공용에 안 듦.

## 2. 직접 실행해서 확인한 것 / 확인 못 한 것

- 확인함: C1 `check` OK `k1-6f589da`(tests 전부 PASS · 걷기 골든 42 · 100 same · UI same 164 + 새 2), C2 `check` OK `k1-b430b49`(tests 전부 PASS · 골든 same · UI same). 말풍선 여유(T562 ①): `relic_1` 38 · `customs_dice` 64(문턱 24). 카운터 장 둘 눈 판정 통과(덤 글 한 줄 · 사연이 상자 안 · 겹침 없음).
- 봇 60판(`-Early 0.2`): 아는 손 — `relic_1`(우고 1단) 100점 60 · 감점 판 0 · 평균 57.5초, `customs_dice`(코르넬리아 6단, 밀착 마무리 손) 100점 60 · 감점 판 0 · 평균 66.2초. 모르는 손 — `relic_1`(`-Miss 0.1`) 100점 8 · 부분 35 · 0점 17 · 감점이 든 판 35 · 판당 감점 33.5, `customs_dice`(밀착 마무리 없음) 부분 60 · 감점이 든 판 60 · 평균 충족도 65. 문 통과.
- 돈 표(안 맡음 / 맡음 100점 / 한 번 어김 / 두 번 어김): relic plain 70 / 87 / 65 / 23 · haggle 84 / 101 / 41 / 23, dice plain 75 / 92 / 56 · haggle 90 / 107 / 42. 시험의 셈과 손셈이 같다.
- 확인 못 함: `-Full -Long`(묶음의 끝 R11d가 돈다), 창 · 손맛(판 R15).

## 3. 설계 문서 · 계획과 다르게 한 부분과 이유

- 작업 1의 미리 재기(`counterfit` 다섯째 칸 ≤ 470)는 서로 다른 세 장이 모두 494로 같게 찍혀 가르지 못했다 — tech 검토의 다른 통과 조건(C2 뒤 T562 ① 여유)을 문으로 썼다(둘 다 통과). BACKLOG R11c-5.
- 확인 ①은 `-Full -Shots` 대신 고름이 이미 빠른 층 전부 + UI 166이라 `-Full` 없이 돌렸고, PNG는 C2 뒤 두 장만 `-Base HEAD -Head HEAD -Ui … -Shots`로 찍었다.
- T561의 "띠 1에만"은 띠를 재지 않고 `R11C_FILES` 포함 여부로 가른다(값의 띠 검사는 T575).
- `MONEY_SCORES`는 두고 `MONEY_LADDER` · `MONEY_FILES`를 따로 더했다.
- 겹침(작업 0): story-113과 `customs_dice.tres` 사연 한 문장 +25자만, `day_state.gd`는 덤 블록 밖 덩이 12 — 겹침 0. 같은 상대 같은 종류: 14 금지 0 · 08 밀착 1(`lace_1`) · 11 금지 0. D2로 기대가 바뀌는 기존 시험 줄 0.

## 4. 사용자가 결정해야 할 것

- **U1**(BACKLOG R11c-4 · 판 R15): 띠 2 덤을 한 번 놓치면 70점 이하라 평판 · 해낸 일 수까지 "해내지 못함"(5245)이다. 지금은 기본값 그대로 두고 묻지 않는다(메인이 대신 고름, design도 동의). 판 R15에서 "맡기 전에 평판 · 해낸 일 수까지 깎이는 것을 아는가(단추 도움말은 팁만 말한다)"와 함께 묻는다. ① 그대로 ② 덤은 돈에만 ③ 띠 2도 감점 25.
- 판 R15 물음(R11c-2): 62 · 72일차 덤을 맡았나 · 13일차보다 무겁게 느껴졌나 · 늘 맡는 정석인가.

## 5. 다음 작업 제안

R11d(넷째 묶음 점검 — 점검표 · 규칙 문서 맞춤 · BACKLOG 거두기 · 판 R15 짓기 · 묶음의 `check.ps1 -Full -Long` · 공용 `stage6-content`와 `main`에 ff, planner부터, 검토는 문서만이면 design 하나) → 판 R15. R11c2(남은 덤 판)는 BACKLOG R11c-1 — 스토리 갈래가 사연을 고친 뒤.
