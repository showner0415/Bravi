# 계획 108 — 2막의 가게 (2026-12-14)

계획 `docs/plans/108-act2-shop.md` v2(검토 2회 — 1회차 design REVISE(D1 2막이 열리는 폐점에 실제로 새로 들어오는 물건이 넷이 아님) · tech REVISE(T1 · T2 · T3) → v2 2회차 둘 다 APPROVE). 가지 `story-108`(`story-107` 9d5a9b7에서 냄), 작업 폴더 `C:\godot\bravi-096e2`. 결정 2880~2890(다음 빈 결정 2891), 새 테스트 T461 · T462(다음 빈 테스트 T463). 라운드 수 2 · 최종 판정 둘 다 APPROVE.

## 1. 한 일

- **계획 v2 · 알림 50eea60**: 계획 파일, `docs/HANDOFF.md`의 "규칙 갈래에게" 문단(시작 전). 코드 0줄.
- **C1 67bcb3f — 데이터 · 테스트 · 도구**(게임 코드 0줄 — `scripts/` 0줄):
  - 물건 넷 `data/upgrades/court_record.tres` · `shop_deed.tres` · `apprentice_second.tres` · `apprentice_lodging.tres`, `data/upgrade_catalog.tres`(목록 13 → 17, 교본이 끝 그대로).
  - 테스트 `tests/shop_tests.gd`(T444 고침 — `apprentice_wage` 풀림: 내림만 · 합 ≥ 1, 새 T461 2막 물건의 실제 데이터 · 새 T462 걷기 도구) · `tests/ward_tests.gd`(T310) · `tests/day_tests.gd`(T34) · `tests/apprentice_tests.gd`(T447 — 목록 17 · 견습 갈래 넷) · `tests/closing_tests.gd`(T319 ⑤ — 계획 밖, 3번).
  - 걷기 도구 `tests/story_walk.gd` · `tests/story_walk_main.gd` · `tests/run_story_walk.ps1`(`-Shop daily:<id>` · 새 줄 `walkshopact` · `walkapp2` · `_act_end_day_of` — 기존 줄 칸 0 변경).
  - 찍기 `tests/ui_shots.gd`(새 장 셋 `closing-shop-act2-gear` · `closing-shop-act2-apprentice` · `closing-result-apprentice-pair`) · `tests/run_ui_shots.ps1`(`$shopRules` 버튼 수 13 → 17 · 책 판 목록).
- **C2 — 문서 + 저장 도구**: `tests/story_save.gd` · `tests/story_save_main.gd` · `tools/play-story-ch1.ps1`(저장 날 98 · 108 · 117), `docs/DECISIONS.md`(2880~2890 + 실행 줄) · `docs/rules/day-and-reputation.md`(견습 탭 넷 · 물건 열일곱) · `docs/BACKLOG.md`(108-1 ~ 108-5, 090-2 닫음, R01-5 구절) · `docs/HANDOFF_BOARDS.md`(판 S-L-4) · `docs/plans/097-act2-roadmap.md` 298행 · `docs/PROGRESS.md` · 이 보고서 · `CLAUDE.md` 9장 한 구절 · `docs/HANDOFF.md` · `docs/HANDOFF_HISTORY.md`.
- 물건(다듬은 값 — 모두 임시):

| id | 이름 | 갈래 | 효과 | 값 | 열림 |
|---|---|---|---|---|---|
| `court_record` | 판 기록지 | 장비 · 하루치 | `base_bonus_percent` +20(내일 하루 기본 보수) | 15 | `story.act.2` |
| `shop_deed` | 가게 건물 | 가게 | `rent` −50 | 40000 | `story.act.2` |
| `apprentice_second` | 둘째 견습 | 견습 | `apprentice_jobs` +1(하루 셋까지) | 2000 | `story.act.2` · 수련 뒤 |
| `apprentice_lodging` | 견습 숙소 | 견습 | `apprentice_wage` −2 | 1500 | `story.act.2` · 둘째 뒤 |

- 탭 줄 수: 장비 5 · 훈련 3 · 가게 5 · 견습 4. 그림 0(2890).

## 2. 확인한 것 · 확인 못 한 것

**확인한 것**

- C1 `check.ps1` OK(k1-ddf8419 — tests fast 전부 PASS, smoke · counter · storygold · storygold100 · opponent · pattern OK, UI 181장 — 바탕과 다른 것은 가게 장 여덟 `closing-shop-ward` · `locked` · `done` · `six` · `tab-gear` · `tab-training` · `tab-interior` · `tab-apprentice`뿐 + 새 셋). 가게 장 여덟이 달라지는 것은 계획이 받아들인 다름이다(1막 가게에 잠긴 줄 넷 — 2881).
- 눈 판정(sonnet, 여섯 장 `closing-shop-act2-gear` · `closing-shop-act2-apprentice` · `closing-result-apprentice-pair` · `closing-shop-done` · `closing-shop-tab-apprentice` · `closing-shop-tab-gear`): 모두 OK — 잘림 · 겹침 없음, 줄 수 장비 5 · 가게 5 · 견습 4.
- 견습 셋 장부: `closing-result-apprentice-pair`의 `book,` 줄 540/584 — 안 넘침.
- 걷기(`-Mode act2 -Long -Hands always,half,halfb`, 결과 파일 `C:\godot\bravi-108-gold\`):
  - **V0**(데이터 전 · `-Shop lasting`): 늘 해냄 2막 열린 날 79 · 2막 끝 220(시험용 11장 끝 — `walkchap` ch11 220과 같음, 097 띠 220~240 안) · 그날 소지금 33901 → P0 = 35000 + 5000 = **40000**. 반반 2막 열린 날 half 94 · halfb 97. 늘 해냄이 수련을 산 날 60.
  - **V2 첫 판**(숙소 −4): always `walkshopact` 다 산 날 240 · `walkapp2` 순몫×10 765(E2' 띠 250~650 위) → 2887대로 숙소 −4 → −2.
  - **V2 다시**(숙소 −2 — 마지막 값):

| 줄 | 값 |
|---|---|
| `walkshopact` | `always,lasting,79,220,1,40000,79,79,243,33684` / `half,…,94,223,1,40000,100,114,486,2195` / `halfb,…,97,220,1,40000,104,118,493,757` |
| `walkapp2` | `always,79,79,421,1263,421,37256,7578,705` / `half,100,114,400,1194,394,35408,7238,704` / `halfb,104,118,396,1166,375,34512,7060,693` |
| `walkshopend` | always 98 · half 207 · halfb 216 |

- 기준:

| 기준 | 결과 |
|---|---|
| A2(2막 끝까지 다 사지 못함) | **통과** — 못 산 수 1 · 다 산 날 243 = 2막 끝 + 23(띠 +9 ~ +150) |
| B2(반반의 첫 2막 물건) | **통과** — half 100 = 열린 날 + 6, halfb 104 = + 7(한도 30) |
| C2(판 기록지의 값) | **통과** — 하루 몫 always +9.5(창 84~217), half −2.7 · halfb −2.7(창 98~217). 띠 +3 ~ +15 / −10 ~ +3 |
| D2(줄이 같다) | **통과** — V1 · V2 · V3 견줄 줄 2192에서 다른 줄 0 |
| E2'(둘째 뒤의 견습 몫) | **띠 위** — 705 = 하루 +70.5(띠 +25 ~ +65). 다듬은 뒤에도 위, 계획대로 더 다듬지 않음(4번 ①) |
| E3'(셋째 자리가 차는가) | **통과** — 셋을 맡은 날 421 ≥ 421/3 |
| F2(덫이 아님) | **통과** — half 704 · halfb 693 ≥ 0 |
| G2(정보) | 늘 해냄은 건물 말고 2막 물건을 열린 날(79)에 다 삼 — 그 뒤 2막 끝까지 남는 것은 건물 하나. 반반은 114 · 118. 반반이 건물을 사는 날 486 · 493 |

- 저장(판 S-L-4): `tools\play-story-ch1.ps1 -Day 98 | 108 | 117 -NoPlay` 모두 `STORY SAVE OK`. 108 `ACTSHOP hand=always purse_first=108`(머리 `purse_nella` × opponent_16 · 소지금 2667 · 둘째 · 숙소 이미 가짐) · 117 `hand=half purse_first=117`(소지금 293 · 둘째 · 숙소 이미 가짐) · 98(머리 `usurer_brow` · 소지금 9395). 79 저장에 `apprentice_drill`이 있어 판 글의 새 물건은 "셋"(기록지 · 건물 · 둘째 견습)으로 적었다.

**끝 확인**: `check.ps1 -Full -Long` OK(k1-bd0dada — fast 434 · stats 9 전부 PASS, smoke · counter · storygold · storygold100 · storygold500 · storylong · opponent 57 · pattern 139 OK, UI 181장 — C1 바탕과 같음). 저장 도구 뒤의 저장 넷(`-Day 79 · 98 · 108 · 117 -NoPlay`)은 `STORY SAVE OK` · 오류 줄 0.

**확인 못 한 것**

- 훈련 탭의 눈 판정(자동 검사는 통과).
- 가게 건물의 "값 40000"이 사기 전 버튼에 들어가는 그림(찍은 것은 산 뒤의 장뿐 — "값 9500"은 들어감). BACKLOG 108-5.
- 손맛(판 S-L-4), 창의 흐름(playtester 안 부름).

## 3. 계획과 다르게 한 것

- ① **숙소의 양 −4 → −2**(2887의 차례): V2 첫 판의 순몫×10이 765라 한 번 다듬었다. 다시 걸어도 705로 띠 위다.
- ② **T319 ⑤ 고침**(`tests/closing_tests.gd` — 계획 밖): 하루치가 둘(응접실 꽃 · 판 기록지)이 되어 2막 표시를 넣고 하루치마다 그 탭으로 넘겨 사게 했다 — 계획이 놓친 테스트.
- ③ **`closing.gd` 넘침 갈래를 넣지 않았다**(2882): 셋을 맡은 장부가 540/584로 안 넘친다. `scripts/` 0줄.
- ④ `shop_act_line`에 선택 인자 `catalog`: T462가 실제 목록을 안 읽게.
- ⑤ 2e의 `want` 열다섯.
- ⑥ 저장 도구: 장 id가 있는 날은 `day_n`일까지 걷는다(7장 첫날 = 저장 날).
- 판 글: 저장 셋(98 · 108 · 117)이 모두 둘째 · 숙소를 이미 가져, ⑤(ㅁ)을 "판 기록지를 날마다 낼 마음이 드는가 · 고르는 맛은 `-Day 79`에서"로 고치고 숙소의 값을 묻는 (ㅂ)을 더했다.

## 4. 사용자가 결정해야 할 것(모두 막지 않음)

- ① **E2' — 둘째 뒤 견습 순몫 +70.5/일이 띠(+65)를 넘는다.** 원인은 견습 셋이 421일 가운데 421일 꽉 차는 것(판마다 몫 ≈ 29.5 − 품삯 6). 갈래: 그대로 둠 / 숙소를 빼거나 값을 내림(숙소 −2는 하루 6 절약 · 값 1500이라 회수 250일 — 약한 물건이 됐다) / 둘째의 값을 올림. BACKLOG 108-4 · 판 S-L-4 ⑤(ㅂ).
- ② **가게 건물이 늘 해냄에게 2막 내내 저축 막대 하나**(G2): 2막 물건 셋을 열린 날에 다 사고 남는 것이 건물(40000 — 243일차)뿐이다. 목표인가 벽인가 — 판 S-L-4 ⑤(ㄱ). "벽"이면 값을 내리거나 3막으로 옮긴다.
- ③ **메인이 대신 고른 것 여덟**(계획 끝 절):
  1. 물건 넷의 고름 · 갈래 · 효과(2880) — 증인석 의자는 뺌, 견습 둘째는 일 +1.
  2. 2막의 문은 `story.act.2` 하나(2881) — 그 폐점에 기록지 · 건물, 수련을 가졌으면 둘째 견습, 숙소는 둘째 뒤에.
  3. 품삯 물건을 위한 T444 고침 — 내림만 · 바닥 1, 몫의 비율은 그대로 막음(2882).
  4. 되풀이해 쓰는 곳 = 판 기록지(기본 보수 +20% · 15, 하루치 · 장비)(2883).
  5. "다 사지 못함"의 손잡이 = 가게 건물(임대료 −50), 값은 V0로 40000(2884).
  6. 장부 견습 글 그대로(L-7 — 답 없음)(2882).
  7. 판 S-L-4의 저장 날 98 · 108 · 117(2888).
  8. 값 다듬기의 차례와 띠(2886 · 2887).
- 손맛 물음은 판 S-L-4(`docs/HANDOFF_BOARDS.md` 끝 — ①~⑤와 앞 계획의 덧물음).

## 5. 다음 작업 제안

- 109(새 상대 체사레(17) — 100의 꼴 · 옛 결투장의 노검객, 로드맵 097 299행, 가지 `story-108`에서 `story-109`를 냄).
- 곁 세션: 106b · 104b · 101b · 100b 시작 가능.

## 규칙 갈래에 알릴 파일

규칙 갈래(R10 — 작업 폴더 `bravi-r02b`)가 이 가지를 받을 때(또는 이 가지가 공용을 받을 때) 부딪칠 곳.

| 파일 | 이 계획의 고침 | 규칙 갈래 R10b와 |
|---|---|---|
| `scripts/economy/day_state.gd` · `settlement.gd` · `reputation_rules.gd` · `economy_rules.gd` · `upgrade_data.gd` · `scripts/commission/*` · `scripts/duel/*` · `data/duel_rules*` · `data/economy_rules.tres` | **0줄** | 겹침 없음 |
| `scripts/economy/closing.gd` | **0줄**(셋을 맡은 장부 540/584 — 넘침 갈래 안 넣음) | 겹침 없음 |
| `data/upgrades/` 새 넷 · `data/upgrade_catalog.tres` | 2막 물건 넷 · 차례(교본이 끝 그대로). 숙소의 양 −2 · 건물 값 40000 | 물건을 더하는 계획이면 탭 줄 수(장비 · 가게 5 — 꽉 참) |
| `tests/shop_tests.gd` | T444 고침(`apprentice_wage` 풀림 — 내림만 · 바닥 1), T461 · T462 | 새 줄은 목록 끝 |
| `tests/ward_tests.gd` T310 · `tests/day_tests.gd` T34 · `tests/apprentice_tests.gd` T447 | 목록 수 13 → 17 · 표 · 견습 갈래 넷 | 물건을 더하면 같은 자리 |
| `tests/closing_tests.gd` T319 ⑤ | 하루치 둘 — 2막 표시를 넣고 하루치마다 그 탭으로 넘겨 삼(계획에 없던 고침) | 하루치를 더하면 같은 자리 |
| `tests/ui_shots.gd` | 새 장 셋 · `_book_lines` 조건 | 새 장은 목록 끝 |
| `tests/run_ui_shots.ps1` | `$shopRules`의 버튼 수 13 → 17(six 14 → 18) · `minOff` +4(done 12 → 16) · 새 장 둘의 규칙 · 책 판 목록에 `closing-result-apprentice-pair` | 물건을 더하면 같은 자리의 수 |
| `tests/story_walk.gd` · `story_walk_main.gd` · `run_story_walk.ps1` | `-Shop daily:<id>` · `walkshopact` · `walkapp2` · 새 `_act_end_day_of` | 기존 줄 칸 0 변경 · `_end_day_of` 그대로 |
| `tests/story_save.gd` · `story_save_main.gd` · `tools/play-story-ch1.ps1` | 저장 날 98 · 108 · 117 | — |
| `tests/run_tests.gd` · `tests/impact.psd1` · `tests/verify.ps1` | 고치지 않음(새 테스트 파일 0) | — |

- **UI 바탕**: 가게 장 여덟(`closing-shop-ward` · `locked` · `done` · `six` · `tab-gear` · `tab-training` · `tab-interior` · `tab-apprentice`)이 달라졌다 — 잠긴 줄 넷이 1막 가게에 선다.
- **알릴 말**: 물건을 더하는 규칙 계획은 같은 자리의 수(17)를 합칠 때 다시 센다.

## 넘기는 것

- **123**(2막 점검): 실제 8~11장으로 A2(건물 값 40000 · 2막 끝 날)를 다시 본다(BACKLOG 108-1).
- **3막 로드맵 124**: 가게 탭이 참(108-2) · 가게 건물을 산 뒤의 보상(108-3) · "벽"이라는 답이 오면 건물을 3막으로.
- **113**(중간 점검): 판 S-L-4 ① ②의 답.
- **값**: 견습 순몫의 띠 넘음(108-4)은 사용자 답 뒤 작은 고침(결정 7110)이나 덧계획.
