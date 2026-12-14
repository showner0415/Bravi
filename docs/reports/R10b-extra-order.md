# 보고 R10b — 의뢰인의 덤 주문 (2026-12-14)

계획 `docs/plans/R10b-extra-order.md` v1.1(검토 2회 · 최종 design · tech 둘 다 APPROVE). 가지 `R10b-extra-order`(바탕 `R10a-meter-modifiers`). 결정 5238~5253. 커밋 C0 `0a249d2`(계획) → C1 `0baba12` → C2 `ab410b6` → C3(문서).

## 1. 한 일

- **덤 주문의 틀**(5238 · 사용자 5225): 새 자원 `ExtraOrder`(덧조건 하나 `modifier` · 팁 몫 `tip_bonus` · 카운터의 한 줄 `ask_line` · 정산의 한 줄 `done_line` · `missed_line`)와 `Commission.extra_order` 한 칸. `Commission.with_extra_order()`가 덧조건과 오른 팁 상한을 얹은 **사본**을 돌려준다(로드한 자원은 고치지 않는다, 덤이 없으면 같은 객체). 결투 · HUD · 조준 덧말 · 어김 글 · 결과판 · 채점 · 정산은 그 사본을 읽을 뿐이라 0줄.
- **맡음의 기억**(5239): `DayState`에 맡은 손님 순번 · 편(흥정 꼴 — 그 손님 · 그 편에서만, 되돌릴 수 없음, 저장 안 함)과 함수 여섯(`offered_extra` · `can_take_extra` · `take_extra` · `extra_taken` · `duel_commission` · `extra_tip_gain`). 기존 줄을 고친 부름은 둘(`finish_duel` · `duel_scene.gd`).
- **흥정과 함께**(5240) 둘 다 되고 누른 차례가 정산을 안 바꾼다. **짝 손님 자리에는 없다**(5241).
- **화면 셋**(5244): 카운터 — 말풍선의 덤 줄(맡기 전 두 줄 · 맡은 뒤 한 줄)과 단추 "덤 주문도 맡는다" → "덤 주문을 맡았다". 정산 — 팁 줄 이름의 괄호 조각 "덤 주문 +N", 평판 줄 밑 "덤 주문을 해냈다 / 놓쳤다 — (의뢰인의 한 줄)"(5245). 연습 카드 — 덤 주문이 있는 카드만 둘째 단추 "덤 주문까지 맡는다". 결투 화면은 안 고침.
- **데이터 규칙 여섯**(5242 — T557): 제 덧조건이 빈 판만 · 종류 여섯(버릇 피하기 ✕) · 게이지 판은 짝 표 ○ · 팁 몫과 감점의 값 띠 · `ask_line`의 말 규칙 · 부분/못 해냄 글의 참.
- **시험 둘**(5247, `data/trials/`): `r10b_blood_stand`(양봉가 체칠리아 × 01 바르톨로 — 첫 피 + 덤 물러섬 금지 25 · 팁 +8) · `r10b_hold_no_thrust`(세관 검사관 코르넬리아 × 03 로렌초 — 받아 주기 8 + 덤 찌르기 금지 25 · 팁 +10). 진짜 판은 0(R10d의 몫).
- **돈 표**(5248 — 검토 1회차 design D1): 시험 둘 × 줄 넷 × 칸 둘, 열여섯 칸을 T556 ⑩의 `MONEY`가 못 박는다. 표는 `docs/HANDOFF_BOARDS.md` 판 R13.
- **테스트**: 새 `tests/extra_order_tests.gd` — T556(사본 · 맡음 · 흥정의 차례 ⑧ · 돈 표 ⑩) · T557(데이터 규칙 · 시험 ⑤) · T558(카운터 · 정산 화면 — 메모리 하루), 넓힘 T553(사본까지) · T554 ③ · T75(덤 사본), T490 일곱 줄(`ROW_COUNT` 147 → 154, 맡음 다섯 줄은 새 도우미 `_row_x`), UI 장 셋(`counter-extra` · `counter-extra-taken` · `settle-extra` — 157 → 160장).
- BACKLOG R01-5의 조건 협상을 반쯤 닫음(틀은 R10b — 진짜 판은 R10d), 새 줄 R10b-1~6, R07-5 보류 값 목록에 덤 주문의 팁 몫 · 감점.
- **판 R13을 열었다**(`docs/HANDOFF_BOARDS.md` — 시험 다섯 · 물음 ①~⑤ · 돈 표 둘).

고친 파일:

- C1 `0baba12`: `scripts/commission/commission.gd` · `scripts/commission/commission_select.gd` · `scripts/commission/counter.gd` · `scripts/commission/extra_order.gd`(새 파일 · `.uid`) · `scripts/duel/duel_scene.gd` · `scripts/economy/day_state.gd` · `scripts/economy/settlement.gd` · `tests/extra_order_tests.gd`(새 파일 · `.uid`) · `tests/impact.psd1` · `tests/manuscript_tests.gd` · `tests/meter_mod_tests.gd` · `tests/run_tests.gd`
- C2 `ab410b6`: `data/trials/r10b_blood_stand.tres` · `data/trials/r10b_hold_no_thrust.tres`(새 파일 둘) · `tests/extra_order_tests.gd` · `tests/impact.psd1` · `tests/meter_mod_tests.gd` · `tests/run_ui_shots.ps1` · `tests/score_script_tests.gd` · `tests/ui_shots.gd`
- C3(문서, 코드 0줄): `docs/rules/commissions.md` · `docs/rules/day-and-reputation.md` · `docs/DECISIONS.md` · `docs/BACKLOG.md` · `docs/PROGRESS.md` · `docs/HANDOFF.md` · `docs/HANDOFF_BOARDS.md`(판 R13) · `CLAUDE.md`(4장 · 5장 요약의 한 구절씩, 9장 ②의 "다음은") · 이 보고서

## 2. 직접 실행해서 확인한 것 / 확인 못 한 것

확인한 것:

- **작업 0**: 스토리 나무(`C:/godot/bravi-096e2`, 가지 story-106, 갈림 2c67248)의 `day_state.gd` 덩이와 이 계획의 다섯 자리는 겹치는 줄 0(가장 가까운 것은 `_begin_day`의 두 줄과 그쪽의 바로 아래 덩이 — 사이에 두 줄), 그쪽의 `counter.gd` · `settlement.gd` · `commission.gd` · `commission_select.gd`는 0줄. 새 이름 겹침 0. 걷기 · 봇에 `take_extra` · `extra_order` 0건.
- **C1**: `tests/check.ps1` OK `k1-7c8fddd` — tests A 99 · B 110 · C 137 · D 91 전부 PASS, 통계 층 S1 5 · S2 4 PASS, 스모크 · 카운터 · 걷기 골든 42 · 100 · 상대 찍기 57 · 패턴 찍기 125 same, **UI 157장 전부 same**(덤 칸이 빈 판은 그대로). 첫 확인에 통과.
- **C2**: `tests/check.ps1` OK `k1-bdeb89f` — tests 전부 PASS(B 110), 통계 층 PASS, 골든 same, UI 157 same + 새 3. 카운터 두 장은 찍기 러너의 counterfit(말풍선 830x440 · 글 바닥 · 겹침)도 통과. 확인 3번 — 첫 두 번은 T558 ② 하나만 실패했다. 게임 코드가 아니라 테스트의 재는 길 탓이라(헤드리스에서 줄바꿈 라벨 `ExtraLine`의 높이가 폭이 서기 전 값 1221로 남음) 메인이 테스트를 고쳤다(5251): 판의 높이 · 맡은 뒤의 글 바닥(494 / 510) + 맡기 전 두 줄 글은 글꼴로 재어 늘어나는 높이(21)가 덤 줄 밑 빈자리(166) 안인지. `scripts/` 0줄.
- **새 UI 장 셋의 눈 판정**(sonnet 하위 에이전트 — `counter-extra` · `counter-extra-taken` · `settle-extra`): 카운터 두 장 통과(덤 두 줄 · "덤 주문도 맡는다" 단추 · 맡은 뒤 팁 최대 20 → 30, 겹침 · 잘림 없음). **정산 장은 첫 판정 실패** — "덤 주문을 놓쳤다 — …" 줄(y 548)이 카운터 앞판의 어두운 나무 띠 위에 놓여 안 읽혔다(계획 5244가 "빈자리"로 본 곳이 배경 그림 위). 고침(C3 커밋 — 5254): 그 줄 밑에 양피지 쪽지 판 `ExtraOrderNote`(410, 546, 830 x 38)를 깔고 해냄 글색을 `Ui.INK`로. 다시 찍은 장은 메인이 직접 보고 통과(쪽지 판 위에서 읽힘 · 평판 줄 · 단추와 안 겹침). 고친 트리의 check OK `k1-6089891`(tests 전부 PASS, UI 달라진 장은 `settle-extra` 하나). 그 앞 확인 한 번은 백그라운드로 넘어갔다가 메모리 부족으로 꺼져 사용자의 "계속" 뒤 전경으로 다시 돌렸다
- **돈 표**(T556 ⑩ `MONEY` — 구현자의 손셈 열여섯 칸이 실제 하루의 `total`과 전부 맞았다. 평판 덧붙임 0 · 업그레이드 없음):

`r10b_blood_stand`(기본 30 · 팁 15, 덤 팁 +8):

| | 흥정 없음 | 받아 준 흥정 |
|---|---|---|
| 안 맡음 100점 | 45 | 54 |
| 맡음 100점 | 53 | 62 |
| 맡고 한 번 어김(75점) | 46 | 33 |
| 맡고 두 번 어김(50점) | 19 | 20 |

`r10b_hold_no_thrust`(기본 40 · 팁 20, 덤 팁 +10):

| | 흥정 없음 | 받아 준 흥정 |
|---|---|---|
| 안 맡음 100점 | 60 | 72 |
| 맡음 100점 | 70 | 82 |
| 맡고 한 번 어김(75점) | 62 | 44 |
| 맡고 두 번 어김(50점) | 25 | 26 |

읽는 법: 흥정 없이는 한 번 어겨도 본전(46 대 45 · 62 대 60), 두 번이면 크게 잃는다. 받아 준 흥정 위에서는 한 번만 어겨도 크게 잃는다(33 대 54 · 44 대 72) — 5240의 "가장 센 판".

확인 못 한 것:

- 창에서만 보이는 셋(playtester를 띄우지 않았다 — BACKLOG R10b-6, 사용자가 청할 때만): ① 연습의 `r10b_blood_stand` 카드에 단추 둘이 조건 글 곁에 잘림 없이 서고 "덤 주문까지 맡는다"의 도움말에 "할 수 있다면 …"이 보이는지 ② 그 단추로 연 결투의 조건 글 "뒤로 물러서면" 줄 · 교전의 조준 덧말 "뒤로 물러서면 -25" · 일부러 멀리로 물러섰을 때의 어김 글과 결과판 "물러섬 1번 — -25 x 1" ③ `r10b_hold_no_thrust`를 덤으로 연 결투의 게이지 "받아냄 k/8"이 조건 글 밑으로 내려와 안 겹치는지 · 가운데 열의 덧말 "찌르기 금지 -25" · 덤 없이 열면 게이지가 옛 자리인지.
- 손맛(덤을 맡을 까닭이 있나 · 사연과 이어져 읽히나) — 판 R13 ④ ⑤.
- 덤 주문 판의 봇 띠는 재지 않았다 — 같은 상대 · 같은 칸의 진짜 판(`first_blood` · `washer_ledger`)의 띠를 물려받는다(5247). 받아 주기 × 찌르기 짝이 이름뿐인지는 R10c · R10d가 진짜 판에 쓸 때 잰다(BACKLOG R10b-1).
- 카운터에서 실제로 고르는 흐름은 창에서 못 봤다(시험 날 없음 — 5246). T558과 UI 장 셋이 대신 본다.
- 계획 끝의 `-Full`은 덧계획이라 따로 돌리지 않았다 — C1 · C2의 고름이 이미 Full + 통계 층이었다(묶음의 `-Full -Long`은 R10e 끝).

## 3. 설계 문서와 다르게 구현한 부분과 이유

- **T558 ②의 재는 길**(5251): 계획은 카운터 화면에서 덤 줄의 바닥을 그대로 재려 했으나 헤드리스에서는 줄바꿈 라벨의 높이가 서지 않는다. 맡기 전 두 줄은 글꼴로 잰 늘어나는 높이와 빈자리의 견줌으로 바꿨다. 창의 실제 넘침은 찍기 러너의 counterfit과 눈 판정이 본다(BACKLOG R10b-5).
- **연습 카드의 세로 상자에 `SIZE_SHRINK_END`**(5252 ①): 계획에 없던 한 줄 — 옛 단추의 바닥 정렬을 지키려고.
- **T490 맡음 다섯 줄의 도우미 `_row_x`**(5252 ②): 새 줄 일곱 가운데 덤을 맡은 다섯 줄은 사본으로 채점해야 해 도우미를 새로 뒀다.
- 시험 ①의 덤 글 "멀찍이"(5249) · `extra_tip_gain()`을 사본에서(5250) · 돈 표(5248)는 검토 뒤 계획 v1.1에 든 고침이라 차이가 아니다.

## 4. 사용자가 결정해야 할 것

없음(덤 주문의 꼴은 사용자 5225 — 칸 · 흥정과 함께 · 짝 자리 제외 · 데이터 규칙 · 팁 몫의 시작 값 · 화면 자리 · 시험 둘은 위임 안에서 정했다. 덤을 놓치면 감점이 충족도를 깎아 기본 보수도 그만큼 주는 것은 로드맵 E3의 "그대로의 셈"). 대신:

- **판 R13이 열렸다**(`docs/HANDOFF_BOARDS.md` — R10a 시험 셋 + R10b 시험 둘, 물음 ①~⑤, 돈 표 둘). **사용자가 직접 해 보고 답한다 — 메인은 대신 고르지 않는다.** 판의 답(특히 ① 짝이 다른 손이었나)이 R10c의 고를 판을 바꾸니 R10c는 답 뒤에 연다.
- 알림: 덤 주문의 카운터 · 정산은 창에서 직접 고를 길이 없다(시험 날 없음 — 5246). 판 R13에서는 연습 카드의 "덤 주문까지 맡는다"로 결투를, UI 장 셋(`counter-extra` · `counter-extra-taken` · `settle-extra`)으로 카운터 · 정산을 본다. 진짜 하루에서 고르는 맛은 R10d 뒤 판 R14.

## 5. 다음 작업 제안

- **판 R13의 답**(사용자 직접) → **R10c**(남은 판 바꾸기 — 여섯 안팎, 차례 + 밀착은 뛰어들지 않는 상대로) → R10d(진짜 판에 덤 주문 — 받아 주기 × 찌르기 짝의 봇 띠 · 긴 사연의 말풍선 넘침을 그때 잼) → R10e(점검 · `-Full -Long`) → 판 R14.
- 같은 번호의 덧계획이라 `/clear` 없이 잇되 200k면 이 커밋 자리에서 끊는다.

검토 2회 · 최종 둘 다 APPROVE.
