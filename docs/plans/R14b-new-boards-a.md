# 계획 R14b: 새 판 ㄱ — 단골 다섯에게 다른 부탁 하나씩 · 큰 칼질 뒤 가산의 첫 진짜 판

- 계획 번호: R14b (일곱째 묶음 "30일을 고르게"의 둘째 덧계획 — 로드맵 `docs/plans/R14-seventh-bundle-roadmap.md` v2 6절 R14b 행)
- 버전: **v2** (2026-12-29 — 1회차 검토 대응, 자세히는 끝의 "검토 대응")
- 고침(v1 → v2): **D1** C의 상대 03 → 04 세라피나 · `recipe` parry+habit → part+habit(기본 셋 0, 버릇이 스침과 무관) · 사연 다시 씀 · C 순간 줄 0(D1 · "새 판 다섯" C · ⑥ 표 · D6) / **D2** `bet_legs` 끝 문장 → "챙 베기는 위로 막고, 칼끝은 다리로만 보내시오."("새 판 다섯" D) / **T1** 작업 11 확인을 `\b이름\b` Grep 3줄 + check `ran`으로, 82행 `-Stats` 목록 제외(작업 11) / **T2** (나) — B 그대로, 뼈대 나무 Grep(작업 0 ③) · 합칠 때 `PAIRED` 한 줄(D3 · 완료 기준 ④ · 알림 표). 덧: v1이 빠뜨린 T551 ④ "한 번까지" · `R09I_RECIPES`(작업 13)
- **구현 뒤 바로잡음(2026-12-29 — 보고서 `docs/reports/R14b-new-boards-a.md` 3번이 원본)**: 새 판은 **넷**이다 — E `usurer_seal`(비토리오 × 08 받아 주기)은 T259 ⑤(장의 판 `guild_matteo`와 같은 조합 — T249 일반 규칙, 짝 표를 보지 않음)에 걸려 뺐고 R14c가 비토리오의 판을 다시 짓는다(결정 5575 — D3의 `PAIRED` 줄은 안 넣음, 16 그대로). 그래서 아래의 수는 `ROW_COUNT` 249 · `REAL_TABLE` 38 · 순간 줄 셋 · 봇 걸음 여덟 · 테스트 고침에서 `eighth_opponent_tests.gd` · `story_tables.gd`는 0줄로 읽는다. "미리 셀 것" 표에 없던 지킴: T514 · T517 · T520 ④ 의뢰 트리의 수(140 → 144). 봇의 `intent,` · `moment,` · `flourish,` 줄은 check 로그가 아니라 걸음마다 `-GodotLogFile`로 받았다.
- 개발 단계: CLAUDE.md 9장의 단계 밖 갈래(규칙 갈래 R — 퀘스트 다양화). 어느 단계로도 넘어가지 않는다.
- 작업 나무 · 가지: `C:\godot\bravi-r02b`, 가지 `R14b-new-boards-a`(바탕 `8e020a3e` = R14a 끝). `main`은 R14m의 ff까지 `c2b84517` 그대로.
- 번호: 결정 **5573~5577**(5578~은 R14c), 새 테스트 **T641** 하나(T642는 R14c에 넘김). 2026-12-29에 뼈대 나무(`C:\godot\bravi-story120d`)의 `docs/DECISIONS.md`를 Grep — 5560번대 이상 0줄, 이 나무의 T641 · T642는 로드맵 · HANDOFF에만.

## 근거

- 로드맵 v2: 6절 R14b 행(완료 기준 ①~⑦), 5절 E2(있는 재료만) · E3(판 R18이 볼 값은 칸 기본 · 가산 +10) · E5(한 판에 새 것 하나) · E6(차례 · 끌어내기 · 몸통 지정 안 씀) · E7(평범한 판 아님) · E9(30~180초), 10절 지킴 테스트 표.
- 보고서 `docs/reports/R14a-slot-map.md`: "새 판 수의 어림"(20-30 위 한계 always 7 · door 9 — b · c가 나눔), "단골 의뢰인"(어긴 20-30이 있는 의뢰인 **다섯** — 오르솔라 · 가스파로 · 아고스티노 · 클라라 · 비토리오, 가진 본 조건 종류), 5572(⑤는 이 다섯으로 읽음).
- 사용자 결정(닫힘): 5563 S1 · 5564 S2(20~30일만 — R14b는 날 목록 0줄) · 5565 S3(그림 있는 손님 · 이미 나오는 상대 · 이미 있는 조건 칸, 지난 결과와 엮지 않음) · 5566 S4(한 의뢰 30일에 둘까지 · 이레). 보고서 R14a 4번의 알림에는 답이 없어 잣대 그대로.
- 규칙 `docs/rules/commissions.md`: 뜻대로(가산) 101~121행(③ 데이터 규칙 5422 · 값 5423 · 낱말 5425), 순간의 한마디 123~144행(말 규칙 5429 · 줄을 고르는 규칙 5536 · 5542 · 5543 · 5549), 1~30일 목록의 규칙 162~170행(가산을 얹은 진짜 판 넷 — 170행).
- 순간 줄의 틀 표: `docs/plans/R13k5-moment-rest.md` 78~85행(이미 쓴 UNTOUCHED · PARRIED · BIG_FINISH · ONLY_PART 틀). 같은 의뢰인의 줄은 열쇠가 달라도 뜻을 나눠 쓰지 않는다(87행).
- 큰 칼질 뒤(③) 상대 훑기: `docs/reports/R13d-faithful-bonus.md` 36~42행(게으른 손 가산 / 60 — 03 14 · 06 15 · 05 17 · 그 밖 20~60), 판 R17-1의 답 5522(게으른 손의 운은 받아들임).
- BACKLOG R13m-1 ⑤(가산 ③을 진짜 판에 — 이 계획이 판을 짓고, 날에 까는 것은 R14d) · R14a-1(찍기 두 장 — 이 계획 밖 그대로) · R14a-2(로드맵 글 — R14m).

## 한눈에

1~30일 앞 셋을 같은 판으로 메우는 **단골 다섯에게 저마다 지금 안 가진 본 조건 종류로 새 부탁 하나씩**을 짓는다. 그 가운데 클라라의 판이 큰 칼질 뒤 가산(③)을 얹은 첫 진짜 판이다. 다섯 모두 **연습 화면에만** 선다 — 날 목록 · `data/day_schedule.tres`는 0줄(깔기는 R14d). 새 상대 · 새 그림 · 새 칸 · 게임 코드 0줄.

| # | 파일(`data/commissions/variants/`) | 의뢰인 | 상대(20~30일 단) | 본 조건 | 새 것(E5) | 그 의뢰인이 1~30일에 가진 종류(R14a) |
|---|---|---|---|---|---|---|
| A | `milliner_master.tres` | 모자 장인 클라라 | 05 아고스티노(6단) | 첫 피 | **가산 ③ 큰 칼질 뒤 +10** | 받아 주기 · 지정 부위 |
| B | `dance_baker.tres` | 무용 교사 오르솔라 | 07 굴리엘모(6단) | 무장 해제 둘 | — | 지정 부위 · 첫 피 · 끌어내기 · 관중 앞에서 |
| C | `master_show.tres` | 검술 사범 아고스티노 | 04 세라피나(6단) | 관중 앞에서 둘(소매 스침 · 파고듦 받아냄 — 기본 재주 0) | — | 끌어내기 · 대련 |
| D | `bet_legs.tres` | 노름꾼 가스파로 | 06 베아트리체(6단) | 지정 부위 다리(**스침도 본다** −10) | — | 끌어내기 · 져 주기 · 대련 · 첫 피 · 받아 주기 |
| E | `usurer_seal.tres` | 대금업자 비토리오 | 08 코르넬리아(6단) | 받아 주기 여섯 | — | 지정 부위 · 첫 피 |

- 다섯의 본 조건이 서로 다 다르고(첫 피 · 무장 해제 · 관중 앞에서 · 지정 부위 · 받아 주기), 상대도 다 다르다(05 · 07 · 04 · 06 · 08 — 20~30일 앞 셋에 지금 몰린 02 · 07 · 06 · 03 가운데 02 · 03을 안 쓰고 05 · 04 · 08을 들인다).
- 사용자 결정 필요: **없음**(아래 "사용자 결정 필요" 절).

## 목표와 범위

로드맵 6절 R14b의 완료 기준을 이 계획의 확인으로 옮긴다.

1. **①** 새 판 다섯이 연습 화면 목록에 서고 일정에는 안 닿는다(T641 ①). 날 목록 · `day_schedule.tres` · 걷기 골든 · 이벤트 골든 0줄.
2. **②** 판마다 대본 채점 줄(T490): 아는 손 100(A는 100 + 가산 지킴), 게으른 손은 100이 아니다(A는 100이어도 가산을 못 지킴 — `Twin.perfect`와 같은 뜻, E7).
3. **③** 봇 60판(새 짝마다 두 손): 아는 손 100점 ≥ 30/60 · 평균 30~150초(E9 — 무장 해제 판은 5539 선례), A는 아는 손 가산 지킴 ≥ 30/60. 순간 줄은 두 손 60판(`-Moments`)으로 닿음 · 갈림.
4. **④** R12c 몫을 남김: 다섯 모두 덧조건 0(T559 ⑥ · T575 ⑤의 칸을 안 씀). T404 둘인 열쇠는 **이 나무에서는 하나**(E 받아 주기 × 08 — D3), **스토리 갈래와 합친 뒤에는 둘**(+ B 무장 해제 × 07 — 그쪽의 `giovanna_inlaw`, 합칠 때 `PAIRED` 한 줄 — "스토리 갈래에 알릴 것").
5. **⑤** 단골 다섯(R14a 5572의 의뢰인 목록)에게 하나씩 — 그 의뢰인의 1~30일 다른 판과 **본 조건 종류가 다르다**(T641 ⑤, 위 표 오른쪽 열).
6. **⑥** 새 판끼리, 그리고 같은 상대의 1~30일 판과 (본 조건 · 부위 · 아는 손)이 겹치지 않는다 — T641 ⑥이 손 열쇠로 보고, 보고서에 사람 말 표(D4).
7. **⑦** T582 쌍둥이 래칫(A 31 · B 25)이 안 는다 — 새 판은 일정에 없어 목록이 그대로이고, T641 ②가 두 대본으로 만점이 아님을 미리 박아 R14d가 깔아도 안 늘게 한다.
8. 가산 ③의 첫 진짜 판: T589 ②의 "진짜 판의 가산은 꼭 넷" → 다섯(`milliner_master.tres`).

범위 밖: 날 목록 깔기 · `MIX_PINS` · 걷기 골든(R14d), 순간 줄 없는 판 셋(R14c), 덤(R12e), 새 칸 · 판정 · 뇌 · 그림 · 소리, 결과판 제목 찍기(BACKLOG R14a-1 그대로), 판 R15의 연습 쪽 · 줄 다시 셈(R14m — W3).

## 작업 0 (구현 전에 메인이 — 코드 0줄)

1. 바탕: `git -C C:\godot\bravi-r02b log -1` = `8e020a3e`, `git status` 깨끗. 번호: `docs/DECISIONS.md` 끝이 5572, 테스트 끝이 T640(`twin_alarm_tests.gd` 46행) — 다르면 이 계획의 번호를 차례로 민다.
2. 뼈대 나무 견줌(로드맵 9절): `C:\godot\bravi-story120d`의 그때 가지에서 아래 "미리 셀 것" 표의 파일 가운데 그쪽이 고친 것을 `git -C … diff --stat main -- <파일>`로 본다. 고쳤으면 합칠 때의 행 수만 HANDOFF 알림에 한 줄(이 계획은 그쪽을 안 고친다).
3. T404 열쇠가 비었는지(D3): **두 나무**의 `data/commissions` 아래에서 아래 다섯 열쇠의 단위 수를 Grep으로 센다(본 조건 스크립트 · 상대 파일 · 덧조건 유무).
   - 이 나무(`C:\godot\bravi-r02b`) 기대: A 첫 피 × 05(덧조건 없는) 0 · B 무장 해제 × 07 0 · C 관중 앞에서 × 04 0 · D 지정 부위 다리 × 06 0 · E 받아 주기 × 08 1(`story/guild_matteo`).
   - 뼈대 나무(`C:\godot\bravi-story120d`, 읽기만) 기대(2026-12-29 Grep): A 0(× 05 첫 피는 `watch_ring`뿐인데 금지 덧조건이 있어 열쇠가 다름) · B **1**(`variants/giovanna_inlaw` — 덧조건 없음, 그쪽 `PAIRED`에 없음) · C 0(그쪽 관중 앞에서는 `beatrice_show` × 07 · `town_gown_3` · `relic_3` · `dojo_2`뿐) · D 0(`notary_adele`은 × 05) · E 1(`guild_matteo`).
   - 다르면 멈추고 그 판의 상대를 D1의 예비로 바꿔 이 계획을 고친다(메인 — 차단 둘 이하의 작은 고침). B의 뼈대 나무 1은 기대값이다 — 합칠 때의 몫("스토리 갈래에 알릴 것")으로 풀고 B를 옮기지 않는다(T2 (나)).
4. 상대 단: 05의 6단 `attacks`에 `attack_big_cut`(is_big)가 있음(2026-12-29 읽음 — `opponent_05.tres` 477행). 04 · 07 · 06 · 08의 20~30일 단이 6(04는 `tier_6` `from_day` 15 — `opponent_04.tres` 560~563행, 08은 20일차만 5 — `from_day` 21). 04의 버릇 `habit_whiffed`(헛치게 함 한 번 → 파고드는 찌름, 117~123행)가 모든 단에 있음.
5. 글자 수: 아래 D5의 사연 다섯을 `.length()` 꼴로 센다(줄바꿈 하나 포함) — 기대 모두 280 이하 · 문단 둘. 순간 줄은 56자 안(T593이 실제 글꼴로 다시 잰다).

## 설계 결정 (임시 — 값은 E3대로 판 R18 · R19가 다시 본다)

### D1 — 판 다섯의 고름 (5573)

- **⑤의 "b 몫" = 단골 다섯에게 하나씩, 다섯 판.** R14a의 `walkclientneed`는 20~30일 어긴 자리가 있는 의뢰인을 다섯으로 셌다(어긴 자리 always: 가스파로 3 · 오르솔라 2 · 아고스티노 2 · 클라라 2 · 비토리오 1 = 10). 새 판 하나가 20~30일에 이레 띄워 둘까지 서니 다섯 판이 자리 열을 받칠 수 있고, door 손의 어긴 자리 12와 가스파로의 셋째 자리는 **R14c 몫**(어림 2~4판 — 20-30 위 한계 always 7 · door 9에서 b의 5를 뺀 것)으로 넘긴다.
- **종류는 그 의뢰인이 1~30일에 안 가진 것 가운데, 봇이 재는 것(E6), 15일 뒤 앞 셋에 설 수 있는 것**(져 주기는 15일 뒤 앞 셋에 못 서서 뺌), **다섯이 서로 다르게**.
- **상대는 1~30일에 이미 나오는 01~09에서, T404 열쇠가 빈 짝을 먼저**(아래 D3), 20~30일 앞 셋에 몰린 02(브루노 — `legs_only` · `master_sweep`)는 안 쓴다.
- 고르지 않은 길과 까닭:
  - 클라라 × 06 베아트리체(맞수)로 ③: 첫 피 × 06 열쇠에 `story/market_silvio`가 있어 둘인 열쇠가 하나 더 생기고, 클라라 · 베아트리체 짝이 이미 앞 셋에 다섯 번 선다(`milliner_hold`) — 같은 손님 · 같은 맞수라 덜 낯설다.
  - 오르솔라 · 비토리오 둘 다 무장 해제: 새 판끼리 (본 조건 · 부위 · 아는 손)이 겹쳐 ⑥에 걸린다. 무장 해제는 오르솔라(무도회장에 칼을 맡기는 법 — 사연이 바로 선다)에게, 비토리오는 받아 주기.
  - 대련: 비어 있는 대련 열쇠가 03 · 09뿐인데 03에는 `chains/dojo_1`(대련 셋 + 종 전 × 로렌초, 1~30일 목록에 섬)이 있어 ⑥의 아는 손이 같다. 09(멧돼지)는 단골 다섯의 사연과 안 맞는다.
  - **관중 앞에서의 상대(v2 — D1 검토)**: 박수 둘을 모두 "그 판만의 재주"로(기본 셋 0 — `busker_song` · `straw_stall` 선례), 그리고 박수를 부르는 손이 같은 상대의 1~30일 판 손에 하나 얹은 꼴이 아니게. 재주 열쇠를 상대가 모든 단에서 할 수 있는지(T551 ③ `_tier_can`)로 01~09를 훑었다(2026-12-29 Grep — `meet_after` · `sweep` · `cover_columns` · `feint`):
    - 03 로렌초(v1): 그 판만의 재주가 `habit` · `part`뿐인데 버릇이 스친 부위 트리거(`habit_angry` trigger 3)라 둘 다 "스치기"에서 나온다 — 아는 손이 `after_hatter` · `customs_boots`(스쳐서 뛰어들기를 받아냄)에 하나 얹은 꼴이 된다. 뺌.
    - 06 · 08: 관중 앞에서 열쇠가 이미 찼고(06 `busker_song` · `dojo_2` 둘 — 셋이 되면 T404 실패, 08 `straw_stall` 하나) 그 판만의 재주(06 `feint` · 08 `cover`)도 기존 판과 같다. 02는 앞 셋에 몰림, 09는 사연이 안 맞음.
    - **04 세라피나로**: 그 판만의 재주 `part` · `habit`, 버릇이 헛치게 함 트리거(`habit_whiffed` trigger 1 — 물러서서 헛치게 하면 다음엔 파고들어 찌름)라 스침과 무관하다. 04의 판에 관중 앞에서 · 끌어내기 0(두 나무), 04는 20~30일 앞 셋에 안 몰렸다. `recipe {"part": 1, "habit": 1}` · `clap_part` 3(칼 든 팔 — "소매"). 아고스티노와는 "건너편 의뢰소가 장날마다 칼 구경으로 제자 될 아이들을 데려간다"로 엮인다(지난 결과와 무관 — S3).
    - v1 예비의 잘못: v1의 예비 "관중 앞에서 × 05"는 05가 의뢰인 아고스티노 자신이라 설 수 없다(v1의 잘못).
- 예비(작업 0 ③에서 열쇠가 차 있으면): A → 첫 피 × 09는 안 씀, 06으로 바꾸고 `market_silvio`와 짝 표 한 줄 / B → 무장 해제 × 02 / C → 관중 앞에서 × 01 바르톨로(`recipe {"habit": 1, "part": 1}` — 버릇이 연속 막힘 트리거 "막히면 큰 베기"라 스침과 무관, 01에 관중 앞에서 0) / D → 지정 부위 다리 × 04 / E → 받아 주기 × 05(`story/sheath_adele`와 짝 표). 예비로 바꾸면 그 판의 사연 첫 문단(상대 이름 · 귀띔)을 다시 써야 하므로 메인이 planner를 다시 부른다.

### D2 — 큰 칼질 뒤 가산(③)의 첫 진짜 판 = A (5574)

- **상대 05 아고스티노**: R13d 훑기에서 게으른 손 가산 17/60(03 14 · 06 15 다음으로 낮음 — 03은 첫 피 열쇠가 꽉 참, 06은 D1 첫 줄). 05의 큰 베기는 6단 `attacks` 일곱 가운데 하나(`weight 1.0`)이고 `needs_raised_guard`라 "칼을 들어 막으라"가 사연에 선다. 05는 02가 아니다(5549 — 02에는 BIG_FINISH를 안 얹음).
- **본 조건은 덧조건 없는 첫 피**(5422 — ③은 첫 피 또는 지정 부위, 덧조건 · 덤 · 짝 0, 본 조건 하나). 클라라에게 첫 피는 처음이다(⑤).
- **값 +10 그대로**(E3 · 5522 R17-3). 5423의 r(아는 손 대 게으른 손 시간 비)은 봇이 재어 보고서에 적기만 한다 — r > 1.3이 나와도 값은 바꾸지 않는다(R13r이 값을 다시 볼 때의 자료). `tip_max` 25(⌈25/2⌉ = 13 ≥ 10 — T590 값 규칙).
- **문**: 아는 손(`-BigFinish`) 가산 지킴 ≥ 30/60(로드맵 ③). 게으른 손의 지킴은 INFO — 20/60을 넘으면 보고서 4번에 "판 R19 ③에서 볼 것" 한 줄(5522가 운을 받아들였다 — 판을 빼지 않는다).
- T589 ②의 `with_intent` 목록이 넷 → 다섯. T590 · T637 ③은 그대로 지난다(덧조건 0 · 쌍둥이 대본이 못 지킴 · 사본 없음).

### D3 — T404 둘인 열쇠 하나: 받아 주기 × 08 (5575)

- 받아 주기 열쇠는 01~09 모두에 한 단위 이상이 있다(01 `fathers_sword_3` · 02 `close_baker` · 03 `washer_ledger` · 04 둘(꽉 참) · 05 `sheath_adele` · 06 `milliner_hold` · 07 `amends_leandro` · 08 `guild_matteo` · 09 `relic_2`). 1~30일 목록에 안 서는 판과 짝지어 ⑥을 지키는 곳이 05 · 08 · (07)인데, 05는 A가 쓰니 08.
- `tests/story_tables.gd` `PAIRED`에 `[["guild_matteo.tres", "usurer_seal.tres"], 5575]` 한 줄(16 → 17). `guild_matteo`는 스토리 갈래의 판이라 그쪽에 알린다(아래 "스토리 갈래에 알릴 것").
- 나머지 넷의 열쇠(첫 피 × 05 · 무장 해제 × 07 · 관중 앞에서 × 04 · 지정 부위 다리 × 06)는 2026-12-29 Grep으로 이 나무에서 0 — 작업 0 ③이 두 나무를 다시 본다.
- **합친 뒤의 둘째 짝(v2 — T2 (나))**: 뼈대 나무의 `variants/giovanna_inlaw`(무장 해제 × 07, 덧조건 없음)가 B와 같은 열쇠다. 이 나무에는 그 파일이 없고 이 나무의 둘인 열쇠도 아니라 지금은 넣지 않고(짝 표는 이 나무의 둘인 열쇠 수와 맞아야 한다), 합칠 때 `[["dance_baker.tres", "giovanna_inlaw.tres"], 5575]`를 더한다(합친 뒤 17 → 18줄). B를 옮기지 않는 까닭: 무장 해제를 바로 세우는 사연(무도회장에 칼을 맡기는 법)이 오르솔라 × 07에 묶여 있고, 07 말고 빈 무장 해제 열쇠는 02(앞 셋에 몰림)뿐이다. 둘 다 1~30일 밖의 판끼리라(`giovanna_inlaw`는 2막) ⑥은 그대로다.

### D4 — T641 (5576)

`tests/twin_alarm_tests.gd`에 T586 꼴로 `R14B_BOARDS`(줄기 → `"new"`)와 T641. R14d가 날에 깔면 값을 `"placed"`로 뒤집는다(T586과 같은 길).

- ① 다섯이 불러와지고 `SelectScript.practice_commissions()`에 있고 `Walk._reachable(schedule)`에 없다(`"new"`). `"placed"`면 둘 다에 있다.
- ② `Twin.events_a` · `events_b`로 `Twin.perfect(conditions, modifiers, events, intent)`가 거짓(T582 래칫이 R14d 뒤에도 안 늘게 — 완료 기준 ⑦).
- ③ `Walk.board_meta(c)["plain"]`이 거짓(E7).
- ④ 꼴: `requires_flags` · `sets_flags` · `success_flags` · `excluded_flags` 0, `extra_order` · `partner` null, `modifiers` 0, `door_hint` 비지 않음, 첫 닿음 칸 0, `intent`는 `milliner_master`에만(종류 `BIG_FINISH` · `tip_bonus` 10).
- ⑤ 의뢰인: 1~30일 날 목록(`schedule.day_for(1..30).commissions`)에서 같은 `client_name`인 판들의 본 조건 스크립트 집합에 새 판의 본 조건 스크립트가 없다. 다섯의 의뢰인이 모두 다르다.
- ⑥ 손 열쇠 = `chain_tests.gd` `_combo_key`(459행~)의 꼴(본 조건 스크립트 + 부위 + 덧조건 | 상대 파일)에 가산 종류 · 첫 닿음 부위 · 관중 앞에서의 `recipe` 열쇠(적힌 차례)를 붙인 글. **`twin_alarm_tests.gd` 안에 작은 도우미 `_hand_key(c)`로 다시 짠다** — `ChainTests`의 인스턴스 함수를 불러 쓰지 않는다(다른 테스트 파일의 속을 묶지 않게. `_combo_key`가 바뀌어도 T641은 제 꼴을 지킨다). 새 판 다섯끼리 다 다르고, 같은 상대의 1~30일 판(위 ⑤와 같은 날 목록, 사본은 S0으로 접지 않고 그대로)의 손 열쇠와도 다르다. 판마다 `INFO T641 <줄기> 의뢰인 … 1~30일 종류 […] 같은 상대 1~30일 손 열쇠 […]`를 찍는다(보고서 표의 원본).
- 반증 셋: (a) `bet_legs` 사본의 `client_name`을 "무용 교사 오르솔라"로 → ⑤에 걸림(오르솔라는 지정 부위를 가짐) (b) `master_show` 사본을 다섯에 하나 더 넣은 목록 → ⑥에 걸림 (c) `dance_baker` 사본에 `requires_flags` 한 줄 → ④에 걸림.

### D5 — 사연 · 한마디 · 낌새 (글자 그대로 — 아래 "새 판 다섯" 절)

- 사연은 문단 둘 · 280자 안(T117), 첫 문단에 그 상대의 귀띔 낱말(T349 — 05 "꾸짖" · 07 "붙" · 04 "물러" · 06 "챙" · 08 "빗금"), 04 · 07 판에 "크게 휘두" 없음(`NO_COMMON_HINT` = 02 · 03 · 04 · 07). 조건의 낱말은 귀띔 문장 **밖**에(T572 — 귀띔 문장은 첫 문단에서 그 낱말을 품은 문장 하나).
- 사연만으로 조건을 전부(5297): 본 조건 · 수 · 금함 · 가산의 길과 "더 줌"이 다 글에 있다(각 판 아래 "T572 낱말" 줄).
- 같은 손님 · 다른 부탁(S3): 그 의뢰인의 말투와 동기(클라라의 가게 · 오르솔라의 무도회와 제자 · 아고스티노의 도장 · 가스파로의 노름판 · 비토리오의 저당)를 잇고, **지난 결과와 엮지 않는다**("지난번…" 0, 플래그 0).
- 낌새(`door_hint`): 8~20자 · "다"로 끝 · T621 금지 낱말 0(1~30일에 깔리면 T621이 본다 — 지금 미리 맞춘다).

### D6 — 순간 줄 다섯 (5577 — 잰 값은 실행 뒤 메인이 이 결정 줄에 채움)

- A · B · D에 줄 하나, E에 둘(받아 주기 판은 두 갈래로 해낼 곳이 분명 — `pair_straw` 선례), **C는 0**(v2): 04의 6단 길(`root_t6`의 층층 찌르기 갈래)이 거의 다 `is_big`(`opponent_04.tres` 272~530행)이라 BIG_FINISH가 아무 손에나 서는 말이 되고(5549의 02와 같은 까닭), 아고스티노의 UNTOUCHED · PARRIED 뜻은 `master_sweep`이 이미 썼다(같은 의뢰인은 뜻을 나누지 않음). 줄 없는 판은 "판마다 줄 둘까지"(5536)에 어긋나지 않는다. 줄을 고르는 규칙(5536 · 5542 · 5543 · 5549)과 R13k5 틀 표를 따른다: "때마다" · "N번이나" · "손이 멈추다/무디다" · "틈에" · "끝에" · "~에만 닿았다" · "칼자국이 없다" · "노래가 되다" 0, PARRIED는 받아넘긴 일만 말함, 같은 의뢰인의 이미 있는 줄과 뜻을 안 나눔(클라라 `feather_cut` · 오르솔라 `dance_beat` · `dance_booth` · 아고스티노 `master_sweep`(PARRIED · UNTOUCHED — 그래서 C는 줄 0) · 가스파로 `bet_head`(UNTOUCHED · PARRIED — 그래서 D는 ONLY_PART) · 비토리오 `first_blood_usurer`).
- A의 줄은 INTENT_DONE(가산 판의 첫 해냄 줄 — T593), "더 얹"은 그 줄에만. B는 무장 해제라 BIG_FINISH 못 얹음. E의 UNTOUCHED `count`는 받아낼 수(6)보다 큰 7.
- 문(두 손 60판 `-Moments`): 줄의 닿음(두 손 `holds` 합) ≥ 10이 안 되면 **그 줄을 뺀다**(데이터 한 블록 · `REAL_TABLE`에서 그 판은 줄이 0이 되면 뺌 · BACKLOG 한 줄). 판의 갈림(어느 열쇠든 `fired` 차 ≥ 20)이 안 되면 줄은 두고 보고서에 적는다(5553 선례). 글을 고쳐 다시 재지는 않는다(R14c 또는 R14r 몫).

## 새 판 다섯 (구현자가 글자 그대로 옮긴다)

공통: 꼴은 이웃 판을 본뜬다 — 첫 피 + 가산은 `variants/first_blood_usurer.tres`, 무장 해제는 `porter_bolt.tres`, 관중 앞에서는 `straw_stall.tres`(박수 둘 · `recipe` · `labels` 칸 — 줄 블록은 없음), 지정 부위는 `usurer_hand.tres`, 받아 주기는 `pair_straw.tres`(ext_resource id · `load_steps` · `moment_lines` 블록 · `MomentLine` 열쇠 값 — INTENT_DONE 0 · ONLY_PART 2 · UNTOUCHED 3 · PARRIED 4 · BIG_FINISH 5). 사연의 문단 사이는 `.tres` 글 안의 줄바꿈 하나. **흥정 한마디 둘(`haggle_agree_line` · `haggle_refuse_line`)은 판마다 아래 글로 채운다**(v2 — 이웃 판이 모두 채웠다. 다섯 모두 `haggle_min_stars` > 0). **플래그 칸 0 — 본뜬 판의 `excluded_flags`(`first_blood_usurer`의 `knot.dojo` · `straw_stall`의 `gemma.stall_taken`)는 옮기지 않는다**(T641 ④). 글자 수는 손셈(공백 · 문장부호 포함).

### A — `milliner_master.tres` (클라라 × 05 아고스티노 · 첫 피 + ③)

- 칸: 본 조건 `FirstBloodCondition`(칸 기본값 그대로) · `intent` = `CommissionIntent` `kind = 2` · `tip_bonus = 10` · 상대 `opponent_05.tres` · 무대 `alley.tres` · 그림 `clara.png` · `base_reward = 40` · `tip_max = 25` · `reputation_effect = {"accept": 0, "success": 3, "fail": -1, "win": 1}` · `haggle_min_stars = 4` · 자세 덮어쓰기 없음.
- `client_name` = `모자 장인 클라라`
- `door_hint` = `뜯긴 장식 끈을 손에 감고 있다`(17)
- `dialogue`(100 + 109 = 210자):
  - 첫 문단: `검술 사범 아고스티노가 제자들 모자에서 깃털을 다 떼라 했대요. 칼끝이 흐려진다나요. 그 뒤로 도장 앞을 지나는 손님이 제 가게에는 안 들러요. 그분은 막기만 하면 꾸짖듯 찔러요.`
  - 둘째 문단: `사범님과 겨뤄 피 한 방울만 봐 주세요. 얼굴은 두세요, 어르신이니까요. 그분 큰 칼질은 칼을 들어 막으셔야 해요. 그 뒤 한참 허우적대는 틈을 아껴 두었다가 거기서 끝내 주시면 더 얹어 드릴게요.`
- T572 낱말: 피 "피 한" · 머리 말 "얼굴" · 더 줌 "더 얹" · 큰 칼질 "큰 칼질"(귀띔 문장 = 첫 문단 끝 "꾸짖" 문장).
- `success_line` = `사범님이 제자들 앞에서 손수건을 대셨대요. 깃털 얘기는 쏙 들어갔어요.`
- `partial_line` = `피는 봤는데 얼굴에 났대요. 어르신 얼굴이라 말이 많아요. 그만큼 덜어 낼게요.`
- `fail_line` = `피 한 방울을 못 봤대요. 깃털 탓 말만 맞은 꼴이 됐어요. 보수는 못 드려요.`
- `decline_line` = `알겠어요. 깃털 없는 모자라도 지어 봐야겠네요.`
- `haggle_agree_line` = `좋아요, 그 값에 해요. 대신 얼굴은 꼭 두세요.` · `haggle_refuse_line` = `그건 모자 몇 개 값이에요. 처음 값으로 해요. 덤도 줄일게요.`
- 순간 줄: ① INTENT_DONE(`key = 0`) `사범님 큰 칼질 뒤 빈자리에서 끝내셨다고요. 깃털 탓은 이제 못 하시겠죠. 더 얹었어요.`(49)

### B — `dance_baker.tres` (오르솔라 × 07 굴리엘모 · 무장 해제 둘)

- 칸: 본 조건 `DisarmCondition` `disarms_needed = 2` · `min_margin = 0.5` · `hit_penalty = 40` · `graze_penalty = 0` · `short_penalty = 10` · `short_penalty_max = 25` · `partial_scores = PackedInt32Array(0, 30)`(`porter_bolt`와 같은 값 — T490 줄도 같은 꼴) · 상대 `opponent_07.tres` · 무대 `court.tres` · 그림 `orsola.png` · `base_reward = 35` · `tip_max = 20` · `reputation_effect = {"accept": 0, "success": 3, "fail": -1, "win": 1}` · `haggle_min_stars = 3` · 자세 덮어쓰기 없음.
- `client_name` = `무용 교사 오르솔라`
- `door_hint` = `무도회 초대장을 구겨 쥐고 있다`(17)
- `dialogue`(93 + 99 = 193자):
  - 첫 문단: `제빵사 굴리엘모가 칼을 찬 채 제 무도회에 와서는 춤판 한가운데서 빵값 시비를 걸었어요. 제자들이 겁을 먹고 발을 못 떼요. 그 사람은 붙어 있으면 셋째에 밀친대요.`
  - 둘째 문단: `무도회장엔 칼을 맡기는 법이 있어요. 그 칼을 두 번 떨어뜨리면 문지기가 받아 걸기로 했어요. 피는 안 돼요, 축제 무도회니까요. 칼을 받아넘긴 바로 뒤에 칼 쥔 손을 치세요.`
- T572 낱말: 칼 떨굼 "떨어뜨" · 수 "두 번" · 받아넘 "받아넘" · 피 "피는"(귀띔 문장 = "붙" 문장). "크게 휘두" 0.
- `success_line` = `그 칼이 문지기 벽에 걸렸어요. 제자들이 다시 박자를 맞춰요.`
- `partial_line` = `칼이 한 번뿐이었거나 피를 봤대요. 무도회가 어수선해졌으니 덜어 낼게요.`
- `fail_line` = `칼이 그대로 그 사람 허리에 있어요. 무도회는 오늘도 엉망이에요. 보수는 드릴 수 없어요.`
- `decline_line` = `그래요… 무도회를 하루 쉬어야겠네요.`
- `haggle_agree_line` = `그 값에 해요. 대신 피는 한 방울도 안 돼요.` · `haggle_refuse_line` = `무도회 삯으로는 어려워요. 처음 값으로 해요. 덤도 줄일게요.`
- 순간 줄: ① UNTOUCHED(`key = 3` · `count = 3`) `그 제빵사가 남긴 거라곤 당신 소매에 묻은 밀가루뿐이었대요. 무도회 옷이 멀쩡해요.`(46 — 틀 표 ①의 "그 판에 묶인 꼴": 제빵사의 밀가루)

### C — `master_show.tres` (아고스티노 × 04 세라피나 · 관중 앞에서 둘 — v2에서 상대 · 재주 · 글을 바꿈)

- 칸: 본 조건 `FlourishCondition` `claps_needed = 2` · `recipe = Dictionary[String, int]({"part": 1, "habit": 1})`(적힌 차례 = 글의 차례 — 5211. 기본 셋 0 · 그 판만의 재주 둘 — T551 ② 위주 규칙) · `clap_part = 3`(칼 든 팔 — 말 "소매") · `labels = Dictionary[String, String]({"habit": "파고듦 받아냄"})`(7자 — `straw_stall`의 `labels` 꼴) · 그 밖 칸 기본값(`per_kind` 1 · `short_penalty` 25) · 상대 `opponent_04.tres` · 무대 `piazza.tres` · 그림 `agostino.png` · `base_reward = 30` · `tip_max = 15` · `reputation_effect = {"accept": 0, "success": 2, "fail": -1, "win": 1}` · `haggle_min_stars = 2` · 자세 덮어쓰기 없음.
- `client_name` = `검술 사범 아고스티노`
- `door_hint` = `도장 문패를 옆구리에 끼고 왔다`(17)
- `dialogue`(116 + 116 = 233자 — 다른 판과 같이 줄바꿈 포함):
  - 첫 문단: `건너편 의뢰소의 세라피나가 장날마다 광장에서 칼 구경을 시키고, 도장 칼은 구경거리도 못 된다고 적어 붙였다. 그래서 그 여자와 시범 겨루기를 잡았다. 그 여자는 물러서서 헛치게 하면 다음엔 파고들어 찌른다.`
  - 둘째 문단: `구경꾼 앞에서 박수를 두 번 받아라. 그 여자 소매를 스치면 한 번, 일부러 물러서 헛치게 한 뒤 파고드는 칼을 받아내면 또 한 번이다. 재주마다 박수는 한 번까지다. 박수를 다 받은 다음에 한 칼로 끝내라.`
- T572 낱말: 박수 "박수" · 수 "두 번"(귀띔 문장 = 첫 문단 끝 "물러" 문장). "크게 휘두" 0(04는 `NO_COMMON_HINT`).
- T551 ④ 말(둘째 문단): "구경" · "박수" · "박수를 두 번" · `part` 3의 "소매" · `habit`의 "받아내" · 모두 상한 1이라 "한 번까지" — 다 있음. 판에 없는 머리 · 런지의 말("머리" · "뛰어들") 0("파고드는"은 "뛰어들"이 아님). 숫자 0. (v1 글은 "한 번까지"가 없어 T551 ④에 걸렸다 — 같이 고침.)
- `success_line` = `박수 소리가 도장까지 들리더라. 건너편 벽보는 오늘 밤에 떼일 게다.`
- `partial_line` = `이기긴 했다만 박수가 모자랐다. 시범이 반쪽이니 그만큼은 덜고 주마.`
- `fail_line` = `광장 사람들이 하품을 하더구나. 건너편 벽보 말이 맞은 꼴이 됐다. 값은 없다.`
- `decline_line` = `그래, 알겠다. 시범은 내 늙은 발로 하마.`
- `haggle_agree_line` = `좋다, 그 값에 하마. 대신 박수는 꼭 받아 와라.` · `haggle_refuse_line` = `도장 살림이 빠듯하다. 처음 값으로 하자. 덤도 줄이마.`
- 순간 줄: **없음**(D6 — `moment_lines` 칸을 쓰지 않는다, `REAL_TABLE`에 안 넣음).
- 아는 손: 회수에 소매를 한 번 스침(박수 1) → 그 여자가 찌를 때 늦게 물러서 헛치게 함 → 다음 예비 동작의 파고드는 찌름을 높이를 읽어 막음(박수 2) → 유효타로 끝. 받아넘김 · 머리 스침 · 런지는 "박수 없음"(깎지 않음).

### D — `bet_legs.tres` (가스파로 × 06 베아트리체 · 지정 부위 다리, 스침도 본다)

- 칸: 본 조건 `TargetPartCondition` `target_part = 5` · `graze_penalty = 10` · `hit_penalty = 30` · 상대 `opponent_06.tres` · 무대 `piazza.tres` · 그림 `gasparo.png` · `base_reward = 45` · `tip_max = 25` · `reputation_effect = {"accept": 0, "success": 3, "fail": -1, "win": 1}` · `haggle_min_stars = 2` · 자세 덮어쓰기 없음 · `opponent_wears_hat` 없음.
- `client_name` = `노름꾼 가스파로`
- `door_hint` = `새 배당표를 접었다 폈다 한다`(16)
- `dialogue`(94 + 89 = 184자 — 줄바꿈 포함):
  - 첫 문단: `노름판에 판이 하나 더 섰소. 모자 가게 베아트리체의 다리에 줄이 서느냐 마느냐요. 나는 선다에 걸었소. 그 여자는 소매를 두 번 스치면 챙 베기로 위를 두 번 베오.`
  - 둘째 문단: `이번엔 판이 까다롭소. 줄은 다리에만 서야 하고, 다른 데는 스치기만 해도 배당이 깎이오. 소매도 마찬가지요. 챙 베기는 위로 막고, 칼끝은 다리로만 보내시오.`
- T572 낱말: 부위 "다리에" · 다른 곳 "다른 데" · 스침 금함 "스치기만"(귀띔 문장 = "챙" 문장). `bet_head`의 첫 문장 · "단서가 붙었소"를 안 따름.
- 끝 문장(v2 — D2): 막기의 높이(챙 베기는 위)와 노리는 곳(다리)을 한 문장에서 갈라 말한다 — v1의 "칼끝을 낮게 두시오"는 높은 공격 앞에서 막기를 낮추라는 말로 읽혔다(원칙 4).
- `success_line` = `다리에 줄이 섰고 소매는 말끔했소. 이번 판은 내가 다 쓸었소. 당신 몫도 두둑하오.`
- `partial_line` = `다리에 줄은 섰는데 딴 데를 스쳤다더군. 배당이 줄었으니 깎겠소.`
- `fail_line` = `다리는 멀쩡하더군. 판돈이 날아갔으니 보수도 없소.`
- `decline_line` = `허, 이 좋은 판을 걷어차는군.`
- `haggle_agree_line` = `판돈에서 떼어 주지. 대신 소매는 건드리지 마시오.` · `haggle_refuse_line` = `배당이 그만큼 안 나오오. 처음 값이오. 얹을 것도 줄이겠소.`
- 순간 줄: ① ONLY_PART(`key = 2` · `part = 5`) `다리 말고는 칼이 간 데가 없었다지? 소매에 건 친구는 오늘 노름판에 못 나오겠소.`(46 — "~에만 닿았다" 안 씀, 사연의 소매에 묶음. `bet_head`의 UNTOUCHED · PARRIED와 열쇠 · 뜻이 다름)

### E — `usurer_seal.tres` (비토리오 × 08 코르넬리아 · 받아 주기 여섯)

- 칸: 본 조건 `HoldCondition` `blocks_needed = 6` · `early_touch_penalty = 55` · `early_hint = "아직이오"` · `ready_text = "이제 끝내시오"`(`pair_straw`와 같은 수 — T490 줄도 같은 꼴) · 상대 `opponent_08.tres` · `opponent_posture_max = 7` · `opponent_recover_posture = 3` · 무대 `alley.tres` · 그림 `vittorio.png` · `base_reward = 50` · `tip_max = 20` · `reputation_effect = {"accept": -4, "success": 0, "fail": -1, "win": 1}`(비토리오 판의 꼴) · `haggle_min_stars = 5`.
- `client_name` = `대금업자 비토리오`
- `door_hint` = `봉인 찍힌 창고 열쇠를 흔든다`(16)
- `dialogue`(91 + 81 = 173자):
  - 첫 문단: `세관의 코르넬리아가 내 저당 창고에 봉인을 쳤소. 밀수품이 섞였다나. 항구 법이라며 대리인 판으로 가리자더군. 그 여자는 제복을 세 번 스치면 검사필 빗금을 긋소.`
  - 둘째 문단: `검사관에게 칼부터 대면 관리 모독이오. 칼을 대지 말고 그 칼을 여섯 번 받아 낸 다음에 끝내시오. 봉인은 그날로 풀어야 하니 지면 안 되오.`
- T572 낱말: 받아 "받아" · 수 "여섯 번" · 먼저 댐 금지 "칼을 대지"(귀띔 문장 = "빗금" 문장). `milliner_hold`의 "먼저 칼을 대면 … 시비를 건 꼴" · "지지는 마세요"를 안 따름.
- `success_line` = `봉인이 풀렸소. 검사관도 할 말이 없더군. 창고 열쇠는 다시 내 손에 있소.`
- `partial_line` = `끝은 냈다만 칼부터 댔다지. 관리 모독 소리가 나오니 그만큼 제하겠소.`
- `fail_line` = `봉인이 그대로요. 검사관 장부에 내 이름만 하나 더 올랐소. 한 푼도 없소.`
- `decline_line` = `내 돈이 싫다? 창고는 내가 지키지.`
- `haggle_agree_line` = `더 달라? 봉인만 풀면 치르지. 칼부터 대면 그만큼 제하겠소.` · `haggle_refuse_line` = `저당 창고 하나에 그 값은 없소. 처음 값이오. 얹을 것도 줄이겠소.`
- 순간 줄(차례대로): ① PARRIED(`key = 4` · `count = 3`) `받아넘긴 칼끝이 그 여자 검사필 빗금보다 반듯했다더군. 항구가 한동안 시끄럽겠소.`(45) ② UNTOUCHED(`key = 3` · `count = 7`) `봉인 찍던 그 칼이 당신한테는 도장 자국 하나 못 남겼다더군. 창고 문은 내일 열리오.`(48 — 틀 표 ①의 "그 판에 묶인 꼴": 봉인 도장. `count` 7 > 받아낼 수 6)

### ⑥ 표 — 같은 상대의 1~30일 판과의 견줌 (사람 말 — T641 ⑥의 INFO로 보고서에서 확정)

| 새 판 | 아는 손 | 같은 상대의 1~30일 판(본 조건 — 2026-12-29 읽음) | 겹침 |
|---|---|---|---|
| A × 05 | 큰 베기를 올려 막고 그 회수에서 무너뜨려 첫 피(머리 피함) | `dance_beat`(첫 피 + 덧조건 — 막기만 이어 꾸짖음을 부르지 않기) · `pair_busker`(차례) · `dun_master`(지정 부위 머리) · `spar`(대련) | 없음 — 첫 피는 같아도 `dance_beat`는 덧조건, A는 가산(손 열쇠가 다름) |
| B × 07 | 받아넘긴 직후 칼 든 손, 둘 · 피 없음 | `bet_head`(끌어내기) · `dance_shove`(지정 부위) · `draper_apron`(사본 포함) · `bet_falls`(대련) · `fathers_sword_2`(첫 피) 등 | 없음 — 07에 무장 해제 0 |
| C × 04 | 소매 스침 하나 + 늦게 물러서 헛치게 한 뒤 파고드는 찌름을 높이 읽어 막음 하나 → 끝(받아넘김 · 머리 · 런지는 박수 없음) | 04 판(2026-12-29 읽음 — 1~30일에 서는 것은 T641 INFO가 확정): `proxy_challenge`(첫 피) · `pair_straw` · `appeal_1`(받아 주기) · `porter_bolt`(무장 해제) · `court_beehive` · `noble_ledger` · `dyers_3` · `appeal_3` · `draper_apron_s1_*`(지정 부위) · `ledger_serafina`(대련) | 없음 — 04에 관중 앞에서 · 끌어내기 0. **v1의 03 판과의 차이(D1 (다))**: `after_hatter` · `customs_boots`는 "스쳐서 성나게 → 뛰어들기 받아냄"인데 C는 상대가 04라 스침이 버릇을 부르지 않는다 — 버릇은 물러서기(W/S)로, 스침은 박수 하나로 따로 선다. 버릇 쪽 손은 연습의 시험 판 `trials/r08d_rival_dive`(끌어내기 × 04, 날에 안 섬)와 같고, C는 거기에 소매 스침과 "박수를 다 받기 전엔 안 끝냄"이 얹힌 것 — 날의 판과는 겹치지 않는다 |
| D × 06 | 다리만 스쳐 무너뜨려 다리 유효타, 소매를 안 스침(챙 베기를 안 부름) | `milliner_hold`(받아 주기) · `usurer_hand`(손등) · `sister_hat`(모자) · `rival_milliner`(소매) · `draper_silk`(몸통 + 금지) · `straw_credit`(무장 해제) · `busker_song`(관중 앞에서) | 없음 — 06에 다리 0 |
| E × 08 | 여섯 번 받아 내고 먼저 안 댐 → 끝 | `count_toll` · `customs_dice`(첫 피) · `dance_booth`(끌어내기) · `straw_stall`(관중 앞에서) · `swarm_customs`(대련) | 없음 — 08의 받아 주기 `guild_matteo`는 1~30일에 안 섬(D3) |

새 판끼리: 본 조건이 다섯 다 달라 겹침 0. 손으로도 A(05의 큰 베기를 올려 막고 그 회수에서 첫 피)와 C(물러서 헛치게 함 · 소매 스침)는 C가 큰 칼질을 쓰지 않아 갈린다.

## 미리 셀 것 (지킴 테스트가 막는 수 — 2026-12-29 이 나무에서 Grep)

| 상수 · 목록 | 파일:줄 | 지금 | R14b 뒤 | 까닭 |
|---|---|---|---|---|
| `ROW_COUNT`(T490) | `tests/score_script_tests.gd:18` | 239 | **251** | A 셋 · B 둘 · C 셋 · D 둘 · E 둘 = +12(v2 — C에 "받아넘김은 박수 없음" 줄 하나 더). `KIND_COUNT` 13 그대로 |
| `REAL_TABLE`(T593) | `tests/moment_tests.gd:37` | 35 | **39** | 줄이 있는 판만 — A · B · D · E(C는 줄 0 — D6. 봇 문으로 줄을 뺀 판도 안 넣음) |
| `R09I_RECIPES`(T551 ⑤ · T552) | `tests/flourish_tests.gd:601~608` | 6 | **7** | + `master_show`(v2 — v1이 빠뜨림: `recipe`가 찬 판은 T551 ⑤가 `filled.size() == R09I_RECIPES.size()`로 세어 표에 없으면 실패한다) |
| T552 `_own_events` | `tests/flourish_tests.gd:770~780` | — | 갈래 하나 | `"master_show.tres": return [_att(t, AR.GRAZE, PART.SWORD_ARM)]`(소매 스침 — 기본 갈래의 맞받아 찌름은 이 판에 박수가 아니라 ③ "박수 1/2"에 걸린다). `_off_event`는 기본(머리 스침 — 이 판에 없는 재주라 "박수 없음") 그대로 |
| T541 · T542 | `tests/flourish_tests.gd:228~ · 311~` | — | 그대로 | T541 ⑤ INFO "의뢰 트리의 관중 앞에서 판" +1(`recipe`가 찬 판이라 ② · ④는 건너뜀 — 257행). T542가 04의 모든 단을 새로 본다 — 04는 06 · 08과 같은 `part_effects.tres`라 같은 여유(INFO 줄로 확인, 실패하면 멈추고 보고 — 데이터를 바꾸지 않는다) |
| T589 ② `with_intent` | `tests/intent_tests.gd:207` (205 · 209 글) | 넷 | **다섯** | + `milliner_master.tres`, 글 "진짜 판 넷" → "다섯"(5574) |
| T582 `LAZY_A_PERFECT` · `LAZY_B_PERFECT` | `tests/twin_alarm_tests.gd:17 · 31` | 31 · 25 | 31 · 25 | 일정에 닿는 판만 셈 — 새 판은 안 닿음. T641 ②가 R14d 뒤를 미리 지킴(⑦) |
| `MIX_PINS` · `RELAY_FLOORS` | `tests/story_walk.gd`(989행 근처) | R14a 값 | 그대로 | 날 목록 0줄 |
| `PORTRAITS`(T77) | `tests/counter_art_tests.gd:9~`(45행이 R13 판 줄) | — | +5 | 판 → 그림 |
| `ASSIGNED`(T72) | `tests/stage_tests.gd:11~`(48행이 R13 판 줄) | — | +5 | 판 → 무대(D5의 무대 칸) |
| `T530_FILES` | `tests/disarm_tests.gd:978` | 11 | **12** | + `dance_baker.tres`(짧은 틈 감점을 가진 무장 해제) |
| `PAIRED`(T404) | `tests/story_tables.gd:54~62` | 16 | **17** | + `[["guild_matteo.tres", "usurer_seal.tres"], 5575]`(D3) |
| 04 세라피나 명단 | `tests/fourth_opponent_tests.gd:296 · 297` | 11 | 12 | `draper_apron_s1_kept.tres` 뒤 · `noble_ledger.tres` 앞에 `master_show.tres`(296행 배열 · 297행 실패 글 둘 다, 실패 글 끝 계획 목록에 ` · R14b`). 03 로렌초 명단(`third_opponent_tests.gd`)은 v2에서 0줄 |
| 05 아고스티노 명단 | `tests/fifth_opponent_tests.gd:211 · 212` | 11 | 12 | `dun_master.tres` 뒤 · `pair_busker.tres` 앞에 `milliner_master.tres` |
| 06 베아트리체 명단 | `tests/sixth_opponent_tests.gd:226 · 227` | 19 | 20 | `after_baker.tres` 뒤 · `busker_song.tres` 앞에 `bet_legs.tres` |
| 07 굴리엘모 명단 | `tests/seventh_opponent_tests.gd:255 · 256` | 13 | 14 | `bet_head_pre_hand.tres` 뒤 · `dance_shove.tres` 앞에 `dance_baker.tres` |
| 08 코르넬리아 명단 | `tests/eighth_opponent_tests.gd:166 · 167` | 11 | 12 | 맨 끝(`swarm_customs.tres` 뒤)에 `usurer_seal.tres` |
| T78 판 → 상대 갈래 | `tests/second_opponent_tests.gd:140 · 144 · 158 · 160 · 162` | — | 다섯 줄에 하나씩 | 04 목록(140행)에 `master_show.tres` · 08 목록(144행)에 `usurer_seal.tres` · 05 목록(158행)에 `milliner_master.tres` · 07 목록(160행)에 `dance_baker.tres` · 06 목록(162행)에 `bet_legs.tres` |
| T404 같은 상대 같은 종류 | `tests/chain_tests.gd:596` | 둘인 열쇠 16 | 17 | D3. 나머지 넷의 열쇠는 0 → 1. 스토리 갈래와 합친 뒤에는 18(+ `dance_baker` · `giovanna_inlaw` — D3 둘째 짝) |
| T559 ⑥ · T575 ⑤ | (덧조건 칸) | — | 그대로 | 다섯 모두 덧조건 0 — R12c 몫 그대로 |
| T572 낱말 · `STORY_PENDING` | `tests/story_words_tests.gd:19 · 115~198` | — | 그대로 | 새 판 다섯이 표 그대로 지남(D5 "T572 낱말" 줄). 면제 목록에 안 넣음 |
| T637 · T636 · T638 · T623 · T627 | `intent_tests.gd:309` · `relay_days_tests.gd` | — | 그대로 | 1~30일 날 목록만 봄 — 새 판은 날에 없음 |
| T621 낌새 | `tests/door_preview_tests.gd:22~` | — | 그대로 | 1~30일 판만 봄. 새 판의 `door_hint`는 미리 8~20자 · 금지 낱말 0으로 |
| T349 · T117 · T601 | `habit_tests.gd:595` · `practice_screen_tests.gd` · `counter_pages_tests.gd:213` | — | 그대로 | 첫 문단 귀띔 · 280자 · 문단 둘 · 평균 넘김 1.0~2.0(새 글 다섯은 173~210자) |
| T423 · T424 | `tests/character_tests.gd` | — | 그대로 | 노트의 경로가 있는 파일이어야 함(T423) · 노트에 없는 판은 INFO(T424) — 아래 작업 12가 노트에 더함 |
| 걷기 골든 · 이벤트 골든 | — | — | 그대로 | 날 목록 · 게임 코드 0줄 |

check가 이 표 밖의 목록 단언(판 이름을 늘어놓은 다른 테스트)을 집어내면: 같은 꼴로 그 목록에 한 줄을 더하고(지운 단언 0) 보고서 3번에 파일:줄을 적는다.

## 작업 목록

### C1 — 데이터 · 테스트 (구현자)

| # | 대상 | 고칠 것 | 완료 확인 |
|---|---|---|---|
| 1 | `data/commissions/variants/milliner_master.tres` · `dance_baker.tres` · `master_show.tres` · `bet_legs.tres` · `usurer_seal.tres`(새 파일 다섯) | "새 판 다섯" 절의 칸 · 글 그대로. 꼴은 그 절 머리의 이웃 판 | Godot가 읽음(check의 가져오기 오류 0) · T641 ① |
| 2 | `tests/score_script_tests.gd` | 18행 `ROW_COUNT := 251`. `_rows()`의 `return rows`(672행) 바로 앞에 아래 "T490 줄" 열둘 | T490 PASS |
| 3 | `tests/intent_tests.gd` | 207행 `with_intent`에 `"milliner_master.tres"`, 205행 주석 · 209행 글의 "넷" → "다섯"(R14b 5574) | T589 · T590 PASS(T590 INFO에 `milliner_master 종류 2 값 10 큰 칼질 1`) |
| 4 | `tests/moment_tests.gd` | 37행 `REAL_TABLE`에 `"milliner_master"`, `"dance_baker"`, `"bet_legs"`, `"usurer_seal"`(`master_show`는 줄 0이라 안 넣음 — D6. 봇 문으로 줄이 0이 된 판도 빼고) | T593 PASS(INFO의 가장 긴 줄 · 셈 높이를 보고서에) |
| 5 | `tests/story_tables.gd` | 62행 `PAIRED` 끝에 `[["guild_matteo.tres", "usurer_seal.tres"], 5575]` | T404 PASS(INFO `둘인 열쇠 17 (짝 표 17줄)`) |
| 6 | `tests/disarm_tests.gd` | 978행 `T530_FILES`에 `"dance_baker.tres"` | T530 PASS |
| 7 | `tests/counter_art_tests.gd` | `PORTRAITS`에 `"milliner_master.tres": "clara.png"`, `"dance_baker.tres": "orsola.png"`, `"master_show.tres": "agostino.png"`, `"bet_legs.tres": "gasparo.png"`, `"usurer_seal.tres": "vittorio.png"` | T77 PASS |
| 8 | `tests/stage_tests.gd` | `ASSIGNED`에 `"milliner_master.tres": "alley.tres"`, `"dance_baker.tres": "court.tres"`, `"master_show.tres": "piazza.tres"`, `"bet_legs.tres": "piazza.tres"`, `"usurer_seal.tres": "alley.tres"` | T72 PASS |
| 9 | 상대 명단 다섯(`fourth` · `fifth` · `sixth` · `seventh` · `eighth_opponent_tests.gd` — v2: `third`는 0줄) · `second_opponent_tests.gd`의 판 → 상대 갈래 다섯 줄(140 · 144 · 158 · 160 · 162행) | "미리 셀 것" 표의 자리에 배열 · 실패 글 둘 다 같은 이름을 넣고, 실패 글 끝 계획 목록에 `R14b`. T78 갈래는 표의 행에 이름 하나씩 | 다섯 · T78 PASS |
| 10 | `tests/twin_alarm_tests.gd` | 30행 아래에 `const R14B_BOARDS := {"variants/milliner_master": "new", "variants/dance_baker": "new", "variants/master_show": "new", "variants/bet_legs": "new", "variants/usurer_seal": "new"}`, `list()`에 `{"id": "T641", "name": "R14b 새 판 다섯: 연습에만 · 두 대본으로 만점 아님 · 평범한 판 아님 · 꼴 · 의뢰인의 1~30일 종류와 다름 · 손 열쇠 겹침 0 · 반증", "fn": t641_r14b_boards}`, 함수는 D4 ①~⑥(⑥의 손 열쇠는 이 파일 안 도우미 `_hand_key` — `ChainTests`를 부르지 않음, D4) · 반증 셋(T586 · T637의 도우미 `_stem_of` · `Walk._reachable` · `SelectScript.practice_commissions` · `Twin` · `schedule.day_for`를 그대로 씀) | T641 PASS · INFO 다섯 줄 |
| 11 | `tests/verify.ps1` | 세 자리(`r13k5boothbig`이 서는 곳 셋과 같은 꼴): ① 걸음 → 스크립트 표(127행 아래)에 새 줄 하나 — 열 이름마다 `= 'run_duel_stats.ps1'` ② 걸음 인자 표(651행 `r13k5boothbig = @(…)` 뒤)에 아래 "봇 걸음" 열(주석 한 줄 먼저) ③ 걸러 찍기(771행 뒤)에 같은 꼴의 줄 하나 — 열 이름을 묶고 `'^(stat|score|parts|intent|disarm|habit|flourish|hold|moment),'`. **82행의 `-Stats` 목록(`$steps`)에는 넣지 않는다**(`-Stats` · `-Bots all`이 무거워진다 — 명시한 `-Bots` 이름은 그 목록 없이 돈다, `check.ps1` 767행) | (가) Godot 없이: 열 이름마다 `verify.ps1`에서 Grep `\b<이름>\b`(output_mode count)가 **3줄**(표 · 인자 · 걸러 찍기 — `\b`라 `r14bmaster`가 `r14bmasterlazy`에 안 걸린다), `-ListBots`는 보지 않는다(기본 걸음과 `-Stats` 목록만 찍어 R13 열도 안 나온다 — `verify.ps1` 82 · 84 · 85행). (나) 확인 절의 check 요약에서 `bot.r14b…` 열이 `ran` |
| 12 | `docs/story/characters.md` | "나오는 판" 줄 아홉(행은 어림 — 인물 절에서 `나오는 판`을 Grep)의 끝에 `` · `data/commissions/variants/<파일>.tres` ``: clara(86행) A · orsola(173행) B · agostino(217행) C와 A(C는 "의뢰인" 몫의 `master_sweep.tres` 뒤 · ` / 상대` 앞에, A는 줄 끝 "상대" 몫에) · gasparo(100행) D · vittorio(187행) E · beatrice(145행) D · guglielmo(130행) B · serafina(333행) C(`porter_bolt.tres` 뒤 · ` / 이름만` 앞에) · cornelia(232행) E. lorenzo는 v2에서 0줄. 다른 칸 0줄 | T423 PASS · T424 INFO에 "노트에 없는 판" 0(이 다섯에 대해) |
| 13 | `tests/flourish_tests.gd` | ① 601~608행 `R09I_RECIPES` 끝에 `"res://data/commissions/variants/master_show.tres": {"recipe": {"part": 1, "habit": 1}, "part": 3, "labels": {"habit": "파고듦 받아냄"}, "claps": 2},` ② 770~780행 `_own_events`의 `match`에 `"master_show.tres": return [_att(t, AR.GRAZE, PART.SWORD_ARM)]`(소매 스침 — "미리 셀 것" 표). 이름 · 다른 단언 0줄 | T551 PASS(⑤ "recipe가 찬 판 7") · T552 PASS(③ `master_show` "박수 1/2" · ④ "박수 없음") · T541 · T542 PASS(T542 INFO에 세라피나 1~6단 머리 여유) |

**T490 줄**(작업 2 — `straw_ok` · `straw_held`는 같은 함수의 앞 줄(636 · 658행)에 있다):

```gdscript
	# R14b 새 판 다섯(5573~5576): 아는 손은 100(A는 가산까지), 게으른 손은 100이 못 되거나 가산을 못 지킨다.
	var master_big := VARIANTS + "milliner_master.tres"
	rows.append(_row_i(master_big, "큰 칼질 뒤", _sig_finish([_tell(3.0, false, 0, false, true), _sig_gap(4.0, SR.BLOCKED, 1.3)], 4.5), win, 100, 100, true, true))
	rows.append(_row_i(master_big, "보통 칼질 뒤", _sig_finish([_tell(3.0), _sig_gap(4.0, SR.BLOCKED, 1.3)], 4.5), win, 100, 100, true, false))
	rows.append(_row(master_big, "머리", [_attack(4.0, AR.GRAZE, PART.SWORD_ARM), _attack(8.0, AR.HIT, PART.HEAD)], win, 40, 40, true))
	var dance_baker := VARIANTS + "dance_baker.tres"
	rows.append(_row(dance_baker, "아는 손", straw_ok, win, 100, 100, true))
	rows.append(_row(dance_baker, "게으른 손", [_attack(3.0, AR.GRAZE, PART.SWORD_ARM), _attack(8.0, AR.HIT, PART.SWORD_HAND)], timeout, 0, 70, false))
	var master_show := VARIANTS + "master_show.tres"
	rows.append(_row(master_show, "박수 참", [_attack(4.0, AR.GRAZE, PART.SWORD_ARM), _habit_tell(8.0), _strike(9.0, SR.BLOCKED), _attack(30.0, AR.HIT, PART.TORSO)], win, 100, 100, true))
	rows.append(_row(master_show, "받아넘김은 박수 없음", [_strike(4.0, SR.PARRIED), _attack(8.0, AR.GRAZE, PART.SWORD_ARM), _attack(12.0, AR.HIT, PART.TORSO)], win, 75, 75, true))
	rows.append(_row(master_show, "게으른 손", [_attack(8.0, AR.HIT, PART.TORSO)], win, 50, 50, true))
	var bet_legs := VARIANTS + "bet_legs.tres"
	rows.append(_row(bet_legs, "다리만", [_attack(4.0, AR.GRAZE, PART.LEGS), _attack(8.0, AR.GRAZE, PART.LEGS), _attack(12.0, AR.HIT, PART.LEGS)], win, 100, 100, true))
	rows.append(_row(bet_legs, "소매 스침", [_attack(4.0, AR.GRAZE, PART.SWORD_ARM), _attack(8.0, AR.GRAZE, PART.SWORD_ARM), _attack(12.0, AR.HIT, PART.LEGS)], win, 80, 80, true))
	var usurer_seal := VARIANTS + "usurer_seal.tres"
	rows.append(_row(usurer_seal, "아는 손", straw_held, win, 100, 100, true))
	rows.append(_row(usurer_seal, "게으른 손", [_strike(3.0, SR.BLOCKED), _attack(4.0, AR.GRAZE, PART.TORSO), _attack(8.0, AR.HIT, PART.TORSO)], win, 45, 45, true))
```

- 기댓값의 근거: A의 둘은 `r13d_intent_big` 줄(612~613행)의 꼴을 첫 피로(끝 유효타가 모자 대신 몸통 — `_sig_finish`), "머리"는 첫 피 머리 40. B는 `porter_bolt`와 같은 조건 값이라 같은 두 줄. C는 `town_gown_3`의 부위 스침 꼴(칼 든 손 대신 칼 든 팔) · `straw_stall`(664행)의 버릇 받아냄. "받아넘김은 박수 없음"은 `recipe`에 없는 기본 재주가 박수를 안 부름을 박는다(소매 스침 하나만 박수 — 모자란 하나 −25 = 75, D1 "기본 셋 0"의 지킴). 게으른 손은 박수 둘 모자람 −50. D는 `guild_hat` "다른 곳 스침"(429행) 꼴 −20. E는 `pair_straw`(662 · 663행)와 같은 조건 값이라 같은 두 줄.
- 띠가 안 맞으면(점수 · 끝 이벤트): 기댓값을 고치지 말고 그 판의 칸이 위 "새 판 다섯" 절과 같은지 먼저 본다. 칸이 맞는데 C의 "박수 참"만 어긋나면 `r09e_crowd_guild` "박수 참"처럼 버릇 반응을 타격 여럿(`next_strike`)으로 늘려 맞추고 보고서 3번에 적는다.

**봇 걸음**(작업 11 — 모두 `-Opening 3 -Nine -Runs 60 -Moments -Tier 6`, 20~30일의 단. 주석 한 줄: `# Plan R14b decisions 5573-5577: five practice-only boards, two hands each at tier 6 (days 20-30); not in the -Stats list.`):

| 이름 | 판 | 손(덧인자) | 무엇을 재나 |
|---|---|---|---|
| `r14bmaster` | `milliner_master` | `-Early 0.2 -Counter arm -Finisher top -BigFinish -FinishReact 0.25`(`r13dbig` 꼴) | 아는 손: 100점 · 시간 · 가산 지킴 |
| `r14bmasterlazy` | 〃 | `-Early 0.2 -Counter arm -Finisher top`(`r13dbiglazy` 꼴) | 게으른 손의 가산 지킴(INFO) · r · INTENT_DONE 갈림 |
| `r14bdance` | `dance_baker` | `-Guard parry -Jitter 0.15 -Counter disarm -Finisher off`(`r13k3bolt` 꼴) | 아는 손 · UNTOUCHED |
| `r14bdancemiss` | 〃 | `-Guard parry -Jitter 0.3 -Counter disarm -Finisher off` | 흔들린 손 · UNTOUCHED 갈림 |
| `r14bshow` | `master_show` | `-Guard read -Jitter 0.15 -Provoke recipe -Habits -Route late`(`r13k4busker` 꼴에 `r08ddivewise`의 늦게 물러서기 — 04의 헛치게 함을 부름. `-Provoke recipe`가 소매 스침 전엔 "arm"으로 조준 — `duel_stats.gd` 1111~1120행) | 아는 손: 100점 · 시간 · `flourish,`의 재주마다 판당 박수 |
| `r14bshowstay` | 〃 | `-Guard read -Jitter 0.15 -Provoke recipe -Habits`(물러서지 않는 손) | 버릇을 안 부르는 손 — 파고듦 받아냄의 박수가 물러서기에서 나오는지(INFO, 75점 쪽이 기대) |
| `r14blegs` | `bet_legs` | `-Counter low -Finisher low` | 아는 손 · ONLY_PART |
| `r14blegsarm` | 〃 | `-Counter arm -Finisher low` | 소매를 스치는 손 · ONLY_PART 갈림 |
| `r14bseal` | `usurer_seal` | `-Patient`(`r13k4ledger` 꼴) | 아는 손 · PARRIED · UNTOUCHED |
| `r14bsealparry` | 〃 | `-Patient -Guard parry -Jitter 0.15` | PARRIED 갈림 |

**봇 문**(메인이 요약 · 로그의 `stat,` · `score,` · `intent,` · `moment,` 줄로 가름):

| 판 | 문 | 못 미치면 |
|---|---|---|
| 다섯 모두(아는 손 걸음) | 100점 ≥ 30/60 · 평균 30~150초(E9) | 자세 덮어쓰기를 낮춰 한 번 다시(A · C · D `opponent_posture_max = 7` · `opponent_recover_posture = 3`, E는 5 · 2) — 그래도 못 미치면 그 판을 이 계획에서 빼고(파일 · 표 줄 되돌림) BACKLOG에, R14c가 그 의뢰인의 판을 다시 짓는다 |
| B(무장 해제) | 100점 ≥ 30/60. 평균이 30초 밑이면 5539 선례(무장 해제 둘 판은 14~18초)대로 받아들이고 보고서 3번 | 100점이 모자라면 위와 같음 |
| A(가산 ③) | 아는 손 가산 지킴 ≥ 30/60(로드맵 ③) | 못 미치면 멈추고 메인이 보고 — ③을 다른 상대로 옮길지 planner를 다시 부름(이 계획 안에서 상대를 바꾸지 않는다) |
| A | 게으른 손 가산 지킴 — INFO | 20/60을 넘으면 보고서 4번에 "판 R19 ③에서 볼 것"(5522 — 빼지 않음) |
| C(관중 앞에서) | 아는 손의 `flourish,`에서 소매 스침 · 파고듦 받아냄이 저마다 판당 ≥ 0.5(5219 선례) — INFO. `r14bshowstay`의 100점 수는 INFO(아는 손보다 크게 낮으면 "물러서기가 박수를 부른다"가 선 것) | 판당 < 0.5면 보고서 3번에 적고 판은 둔다(위 "다섯 모두"의 문이 판을 가른다) |
| 순간 줄 다섯(A · B · D · E) | 줄의 닿음(두 손 `holds` 합) ≥ 10 · 판의 갈림(`fired` 차 ≥ 20) | 닿음 미달 → 그 줄을 뺌(D6). 갈림 미달 → 두고 보고 |

### C2 — 문서 (메인 — C1의 확인 뒤)

| 대상 | 고칠 것 |
|---|---|
| `docs/reports/R14b-new-boards-a.md`(새) | CLAUDE.md 10장 꼴. 봇 표(열 걸음 — 100점 · 평균 · 가산 · 순간 줄 holds · fired), ⑤ · ⑥ 표(T641 INFO에서), 이 계획과 다르게 한 것, R14c에 넘길 것 |
| `docs/DECISIONS.md` | 5573~5577(D1~D4 · D6, 5577에 잰 값) |
| `docs/rules/commissions.md` | 170행 "가산을 얹은 진짜 판은 넷 … ③ 큰 칼질 뒤는 연습 판에만" → 다섯, ③ `variants/milliner_master`(클라라 × 05 6단 — 아직 연습에만, R14d가 날에). 103행의 "진짜 판 0개(R13k 전까지)"는 그 줄을 고치는 김에 "진짜 판은 170행"으로. 142행 끝에 "R14b(5577)가 새 판 넷에 줄 다섯 — `REAL_TABLE` 서른아홉(그 판들은 아직 연습에만, `master_show`는 줄 0)" 한 마디. 40행 FLOURISH 단락의 "박수 둘 판" 끝에 "`variants/master_show`(04 세라피나 6단 — `recipe {"part": 1, "habit": 1}` · `clap_part` 3, 연습에만 — R14b 5573)" 한 마디. 162행 단락 아래 한 줄: "R14b(5573): 단골 다섯에게 안 가진 본 조건으로 새 판 하나씩(연습에만 — R14d가 20~30일에)" |
| `docs/BACKLOG.md` | R13m-1 ⑤ 머리에 "진짜 판 지음(R14b — 날에는 R14d)", 새 줄 R14b-N(빼낸 줄 · 판, 게으른 손 가산 > 20 등 — 있을 때만) |
| `docs/PROGRESS.md` · `docs/HANDOFF.md` | 끝에 R14b 줄, 규칙 갈래 문단 · 스토리 알림 블록(아래 절) |

## 확인

세션이 Fable이라 verifier가 돌린다(`docs/rules/workflow.md`). C1 뒤 한 줄(로드맵 6절 R14b "확인의 길" — check · T490 · 새 짝의 `-Bots`):

```
powershell -ExecutionPolicy Bypass -File C:\godot\bravi-r02b\tests\check.ps1 -Turn rules -UntilDone -Budget 450 -Bots r14bmaster,r14bmasterlazy,r14bdance,r14bdancemiss,r14bshow,r14bshowstay,r14blegs,r14blegsarm,r14bseal,r14bsealparry
```

- **무게(v2 — tech 권고 1)**: `tests/verify.ps1`이 바뀌면 check가 도구가 바뀐 것으로 보고 smoke · counter · storygold ×2 · ui 전부 · opponent 전부 · pattern을 고른다(`check.ps1` 545~549행 `Get-ToolNarrowOne`) — 봇 열에 더해 평소보다 무겁다. 이 컴퓨터(16GB)는 처음부터 `$env:BRAVI_TURN_SLOTS = '1'`과 `-UiJobs 1`을 붙여 돌린다(메모리로 꺼지면 같은 줄을 다시 — 캐시에서 이어 감, R14a-3). `-Full -Long`은 R14m 몫.
- **기대 요약**: `CHECK: OK k1-…` · tests 묶음 모두 ALL PASS(T490 · T589 · T590 · T593 · T404 · T530 · T572 · T349 · T541 · T542 · T551 · T552 · T641 · T423 · T72 · T77 · 상대 명단 다섯 포함) · `storygold` · `storygold100` `vs base: same`(골든 그대로) · ui · opponent · pattern 묶음 PASS(게임 코드 0줄이라 바뀌지 않음) · 오류 줄 0 · 봇 열 걸음이 `ran`.
- 봇 문 가운데 "다시" 길(자세 · 줄 빼기)을 탔으면 그 판의 데이터만 고치고 같은 줄을 다시 돌린다(바뀐 판의 걸음만 다시 돈다).
- 보고서에 실을 것: 걸음마다 `stat,`(평균 시간) · `score,`(100점 수) · `intent,`(A 둘) · `moment,`(열쇠별 holds · fired), T641 INFO 다섯, T593 INFO(가장 긴 줄 · 셈 높이), T404 INFO(둘인 열쇠 17).
- 창 · 손맛: 없음(연습 판의 손맛은 판 R19 — R14d 뒤).

커밋: C1(데이터 다섯 + 테스트 열둘 + `verify.ps1` + `characters.md`) → C2(문서). 계획 파일은 C0로 먼저(메인). 가지 `R14b-new-boards-a`, push 안 함.

## 스토리 갈래에 알릴 것 (HANDOFF 스토리 알림 블록에 메인이 옮김)

이 계획이 고치는 공용 파일과 합칠 때의 몫:

| 파일 | 이쪽이 한 것 | 합칠 때 |
|---|---|---|
| `data/commissions/variants/` 새 파일 다섯 | 연습에만(날 0) | 파일 이름은 부딪침 없음. **T404 열쇠는 하나 부딪친다**: `dance_baker`(무장 해제 × 07, 덧조건 없음)가 그쪽 `variants/giovanna_inlaw`와 같은 열쇠 — 합칠 때 `tests/story_tables.gd` `PAIRED`에 `[["dance_baker.tres", "giovanna_inlaw.tres"], 5575]`를 더한다(합친 뒤 둘인 열쇠 18 · 짝 표 18줄 — D3). 나머지 넷의 열쇠는 그쪽에도 비었다(작업 0 ③) |
| `tests/flourish_tests.gd` `R09I_RECIPES` · `_own_events` | + `master_show` 한 줄 · 갈래 하나 | 그쪽의 관중 앞에서 판(`beatrice_show` × 07 — `recipe`가 찬 판)이 그쪽 표에 있으면 두 줄을 다 둔다(T551 ⑤는 표 줄 수 = `recipe`가 찬 판 수) |
| `tests/story_tables.gd` `PAIRED` | + `guild_matteo` · `usurer_seal`(받아 주기 × 08) | **`story/guild_matteo`는 그쪽 판이다** — 그쪽이 그 판의 본 조건 · 상대 · 덧조건을 바꾸면 이 줄이 남아 T404가 "둘인 열쇠 수 ≠ 짝 표"로 실패한다(그때 이 줄을 지움). 코르넬리아에게 받아 주기 판을 더하면 셋이 되어 실패 |
| 상대 명단 다섯(04 · 05 · 06 · 07 · 08) · `PORTRAITS` · `ASSIGNED` · `T530_FILES` · `REAL_TABLE` · `ROW_COUNT` · T589 `with_intent` | 한 줄씩 | 행 수의 합으로 푼다(R08g-2) — `ROW_COUNT`는 두 쪽 더한 수, 명단은 정렬 자리 |
| `docs/story/characters.md` | 아홉 인물의 "나오는 판" 줄 끝에 경로 하나씩(이 줄만 — 나머지 칸은 그쪽) | 같은 줄을 그쪽도 고쳤으면 두 경로를 다 둔다 |
| `tests/verify.ps1` | 봇 걸음 열 · 걸러 찍기 한 줄 | 부딪침 없음(새 이름) |

알릴 글(한 줄): "R14b: 단골 다섯에게 새 판 하나씩 — `milliner_master`(클라라 × 아고스티노, 첫 피 + 큰 칼질 뒤 가산) · `dance_baker`(오르솔라 × 굴리엘모, 무장 해제) · `master_show`(아고스티노 × 세라피나, 관중 앞에서 — 소매 스침 · 파고듦 받아냄) · `bet_legs`(가스파로 × 베아트리체, 다리 · 스침도) · `usurer_seal`(비토리오 × 코르넬리아, 받아 주기 — `guild_matteo`와 T404 짝). 합칠 때 `PAIRED`에 `dance_baker` · `giovanna_inlaw` 한 줄. 아직 연습에만, 20~30일 자리는 R14d."

## 위험

- **W1 ③의 게으른 손이 높음**(05 6단 · 첫 피는 R13d의 1단 · 모자 판과 다름): 문은 아는 손만(D2). 게으른 손 > 20/60은 판 R19 ③이 사람 손으로 가린다.
- **W2 07 무장 해제가 봇에 버거움**(치고 빠지기 · 밀치기): 아는 손 100점 < 30/60이면 판을 빼고 R14c로(봇 문 표). 자세 칸은 무장 해제에 안 듣는다(받아넘김 기회의 문제).
- **W3 연습 목록의 자리가 밀림**: 새 파일 다섯이 `variants/` 정렬 자리에 끼어 판 R15 글의 연습 쪽 · 줄(`docs/HANDOFF_BOARDS.md` 334~)이 어긋날 수 있다 — R14m이 다시 센다(로드맵 W3). 이 계획은 보고서에 다섯의 연습 자리만 적는다.
- **W4 스토리 판과의 짝**(D3): 위 알림 표.
- **W5 순간 줄이 두 줄을 넘음**(T593 실제 글꼴): 같은 뜻 · 같은 그림으로 줄여 보고서에 전 · 후(R13k5 W5 꼴). 틀 표의 낱말을 들이지 않는다.
- **W6 다른 목록 단언**: check가 표 밖의 판 이름 목록을 집어내면 같은 꼴로 한 줄 — "미리 셀 것" 표 아래 줄.
- **W7 C의 손이 봇에 버거움**(v2): 04 6단의 층층 찌르기는 높이를 바꿔 늦게 물러서기 · 높이 읽기가 다 맞아야 버릇 박수가 선다. 아는 손 100점 < 30/60이면 "다섯 모두"의 문(자세를 낮춰 한 번 다시 → 그래도면 판을 빼고 R14c로). 상대를 01(예비)로 바꾸는 것은 이 계획 안에서 하지 않는다 — 메인이 planner를 다시 부른다.

## R14c에 넘길 것

- 이 계획이 쓴 (본 조건 × 상대): 첫 피 + ③ × 05 · 무장 해제 × 07 · 관중 앞에서 × 04 · 지정 부위 다리(스침도) × 06 · 받아 주기 × 08. R14c는 상대 · 종류가 이와 겹치지 않게(로드맵 6절 R14c). 관중 앞에서를 더 짓는다면 01~09 가운데 그 판만의 재주가 스침과 무관하게 둘 서는 상대는 01(바르톨로 — 연속 막힘 버릇)뿐이다(D1 훑기).
- 남은 몫: 가스파로의 셋째 어긴 자리(`bet_head` 20-30에 3) — 둘째 판은 가스파로가 아직 안 가진 무장 해제 · 관중 앞에서 가운데(⑤ — 지정 부위는 이 계획이 줬다), door 손의 어긴 자리 12 − 10, 그리고 이 계획에서 봇 문으로 빠진 판(있으면).
- T642부터 · 결정 5578부터.

## R14d · 판 R19에 넘길 것

- E(`usurer_seal`, 받아 주기 × 08)가 날에 깔리면 판 R19의 볼 것에 한 줄: "E의 손이 클라라의 `milliner_hold`(받아 주기 × 06, 앞 셋에 다섯 번)와 다르게 느껴지는가"(design 권고).
- C(`master_show`)가 날에 깔리면: "물러서 헛치게 하기가 박수를 부르는 재주로 읽히는가(사연의 '일부러 물러서')".

## 검토 대응 (1회차 → v2)

- **D1** (C의 재주가 03 끌어내기 판의 손에 하나 얹은 꼴 · 기본 재주 하나): 상대를 03 → **04 세라피나**로, `recipe` `{"parry": 1, "habit": 1}` → **`{"part": 1, "habit": 1}`**(`clap_part` 3 · `labels` 파고듦 받아냄 — 기본 셋 0, 04의 버릇은 헛치게 함이라 스침과 무관). 고친 절: D1(관중 앞에서의 상대 훑기 · 예비 C를 × 01로 — v1의 예비 × 05는 의뢰인 자신이라 설 수 없음), "새 판 다섯" C(사연 두 문단 · 해냄 · 못 해냄 줄 · 아는 손 · T551 ④ 말), ⑥ 표 C 행((다)의 `after_hatter` · `customs_boots`와의 차이 한 줄 포함), D6(C는 순간 줄 0 — 04의 6단 길이 거의 다 `is_big`이라 BIG_FINISH가 아무 손에나 섬), T490 줄(C 셋 — "받아넘김은 박수 없음" 더함), 봇 걸음(`r14bshowbig` → `r14bshowstay`, 아는 손에 `-Route late`), 봇 문(C 행), "미리 셀 것"(04 명단 · T78 140행 · `R09I_RECIPES` · T541 · T542), 작업 9 · 12 · 13. 03에 남는 재주는 `habit` · `part`뿐이고 둘 다 스침에서 나와 (가)를 03에서 못 채운다.
- **D2** (`bet_legs` 끝 문장이 막기를 낮추라고 읽힘): "챙 베기가 위로 올 때 칼끝을 낮게 두시오." → **"챙 베기는 위로 막고, 칼끝은 다리로만 보내시오."**("다리에" · "다른 데" · "스치기만" 그대로, 181 → 184자). "새 판 다섯" D.
- **T1** (작업 11의 `-ListBots` 확인이 안 됨): 완료 확인을 (가) 열 이름마다 `verify.ps1` Grep `\b<이름>\b` 3줄 (나) check 요약의 `bot.r14b…` `ran`으로 바꾸고, "82행 `-Stats` 목록에는 넣지 않는다"를 적음. 작업 11.
- **T2** (스토리 갈래와 합치면 T404가 깨짐): (나)를 고름 — B는 그대로. 작업 0 ③에 뼈대 나무 Grep(다섯 열쇠 기대값, B는 1 · C × 04는 0), D3에 "합친 뒤의 둘째 짝", 완료 기준 ④를 "이 나무 하나 · 합친 뒤 둘"로, "미리 셀 것" T404 행, "스토리 갈래에 알릴 것" 첫 행 · 알릴 글에 `[["dance_baker.tres", "giovanna_inlaw.tres"], 5575]`.
- 차단 밖에 바꾼 것: v1의 C 사연은 T551 ④의 "한 번까지"가 없었고 `R09I_RECIPES`(T551 ⑤ · T552)도 빠져 실행하면 실패했다 — 같이 고침(작업 13). 권고 반영: 확인 절의 무게와 `-UiJobs 1`(tech 1), T641 ⑥ 손 열쇠는 `twin_alarm_tests.gd` 안 `_hand_key`로 다시 짬(tech 2), 흥정 한마디 열 줄을 채움(tech 3), 본뜬 판의 `excluded_flags`를 옮기지 않음(tech 덧), E · C의 판 R19 볼 것(design).

## 사용자 결정 필요

없음. 보고서 R14a 4번의 알림(새 의뢰가 어림보다 많이 든다)은 답이 없어 잣대(둘 · 이레) 그대로 간다 — 이 계획은 20~30일 몫의 다섯을 짓고 나머지는 R14c · R14e. 판 R15 · R16 · R18은 열린 채.

