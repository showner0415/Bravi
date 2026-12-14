# 108 — 2막의 가게: 2막 물건 넷(둘째 견습 · 견습 숙소 · 가게 건물 · 판 기록지) · 2막 걷기의 사는 손 · 판 S-L-4

- 계획 번호 108, 버전 **v2**(2026-12-14)
- v2 고침(1회차 검토 — 모두 수용): **D1** → 목표 1 · 2881 · 2888 · 판 S-L-4 저장 줄 · ⑤(ㄴ) · 3c(79 저장의 수련 확인). **T1** → 근거 "2막 끝 날" · 2886 `walkshopact` 정의 · 1b(`_act_end_day_of`) · 1d · 1f T462 ③. **T2** → 1e(`run_story_walk.ps1` 39행 `ValidatePattern`). **T3** → 새 2j(`run_ui_shots.ps1` 219~228 · 244) · C1 확인 · "규칙 갈래에 알릴 파일" 표. 비차단: 2886 `walkshopact` 칸 하나(건물 말고 다 산 날) · 2880 판 기록지 설명 · 4c BACKLOG 108-3(가게 건물 뒤의 보상) · C2 확인(`PARTIAL` 다시).
- 단계: 1~6단계 끝, 진행 중 ① 메인 스토리 2막(로드맵 `docs/plans/097-act2-roadmap.md` 298행의 108 줄 · 2766 203행 · 43~45행 · 254행 · 429행). 단계를 넘지 않는다.
- 번호: 결정 **2880~2890**, 새 테스트 id **T461 · T462**(둘 다 `tests/shop_tests.gd` 안 — 새 테스트 파일 0)
- 작업 나무 `C:\godot\bravi-096e2`, 가지 `story-108`(바탕 `story-107` 9d5a9b7). 차례표 이름 `story108`. 걷기 산출 폴더 `C:\godot\bravi-108-gold\`(나무 밖)
- 검토: **두 검토**(경제 · 하루 규칙 — 로드맵 298행)

## 근거

- **로드맵 097**: 298행 — 물건 2~3 · 되풀이해 쓰는 곳 하나 · 견습 둘째(090-2 · 2766), 확인은 `walkmoney`로 "2막 끝까지 다 사지 못함" · T444 목록 고침, 판 S-L-4, 규칙 갈래 알림. 203행(2766) — 후보: 견습 둘째, 품삯을 깎는 물건(`apprentice_pay_percent` · `apprentice_wage` — T444의 막을 목록을 고친다), 칙령의 말과 맞는 물건(기록 장부 · 증인석 의자 — **판정에 닿지 않는 것만**, 089 2670). 43~45행 — L-4 꽃 · L-6 값 · L-8 견습 순몫은 그대로(지금 값 위에 물건을 더함), L-5 판정 물건은 두지 않음(BACKLOG 089-1), L-7 견습의 몫은 "답이 다르게 오면 108의 글 한 줄"(판 S-L-2 답 없음 → 글은 그대로). 254행 — 판 S-L-4의 저장 · 물음 ①~④. 11행 D1 — S-L-4 ④에 엘비라(= 디아만테) 관찰.
- **089**(결정 2666~2676): 물건 하나 = 경제 · 판정 규칙의 숫자 하나(결정 47), 하루치 `daily`(다음 폐점에 들어설 때 빠짐, 경제 대상 · 값 ≤ 임대료 60), 갈래 탭(한 탭 실제 줄 5 이하 — T444 ③ · `SHOP_TAB_ROWS` 6), 잠긴 물건도 줄로 서고 설명 자리에 `"아직 들이지 않았다 — " + lock_note`(`closing.gd` 16 · 453~456행 · 결정 1274), 걷기 `-Shop lasting|daily`(`story_walk.gd` 141~160 `_shop`, 1310~1354 `shop_lines` — 기준 날 66 고정). 089 걷기 값: 명장의 칼 9500(다듬음).
- **090**(결정 2677~2688): `EconomyRules.apprentice_jobs · skill · pay_percent · wage`(기본 0, `.tres` 60 · 80 · 8), `UpgradeData.unlock_any` · `requires_owned`, "새로 들어왔다"는 `unlock_any`가 있는 물건만 센다(`day_state.gd` 923~927 `_begin_day` · 994~1001 `_note_opened_any` — 장의 셈 뒤). 견습 탭 둘(들이기 1500 · 수련 1000). 090 걷기(보고서 2번): 늘 해냄 하루 profit 약 245(견습 몫 포함 — 9799/40일), 견습 순몫 +42.5(E2 띠 +15~+45의 위 끝), 반반 61.4 + 39.4 ≈ 100, 반반b ≈ 101. 장부 견습 꼬리(2683)는 최악 566 ≤ 568, 넘치면 `APPRENTICE_SHORT`로 줄임.
- **막 표시**: `story.act.2`는 2막의 첫 장(6장 `circuit`)이 열리는 폐점에 `StoryLine.on_close` → `with_marks`(`story_line.gd` 51~67 · 222~228행)가 적는다 — 늘 해냄 79일차 폐점, 반반 ≈ 94, 못 해냄 114. 그 뒤 `_note_opened_any`(1014행)가 돈다 → `unlock_any = ["story.act.2"]`인 물건은 **새 칸 없이** 그 폐점에 "새로 들어왔다"로 선다.
- **경제 규칙의 손잡이**(`economy_rules.gd`): 물건이 움직일 수 있는 것은 `tip_bonus_percent` · `base_bonus_percent` · `rent` · `medical_fee` · `injury_duel_wards` · `apprentice_jobs` · `apprentice_skill`(+ 이 계획이 여는 `apprentice_wage`). 나머지는 T444가 막는다(2671 · 2687).
- **탭의 자리**(지금): 장비 4(상비약 · 붕대 · 조끼 · 명장의 칼) · 훈련 3(낙법 · 사범 · 교본) · 가게 4(의자 · 꽃 · 임대 · 간판) · 견습 2. 한 탭 5 이하.
- **가게 물건에 그림이 없다**: `UpgradeData`에 그림 칸이 없고 가게 줄은 버튼 글 + 설명 한 줄이다 → 새 그림 0.
- **2막 끝 날**(v2 고침 — T1): 097 2757 · 100행 — 늘 해냄 11장 끝 ≈ 220~226. 실제 일정의 2막 장은 아직 6 · 7장뿐이다. 걷기 `-Mode act2 -Long`은 실제 일정 뒤에 시험용 2막 장을 붙이되 실제 2막 장 수만큼 앞을 빼서(`story_fixture.gd` 165~183 `with_act2` · 2811) 6 · 7장(실제) + 8~11장(시험용, `act = 2`, 문 `story_walk.gd` 791~798 `ACT2_GATES` — 11장 `min_day` 220)이 된다. 그래서 **2막 끝 = 요약에서 `act == 2`인 마지막 장(act2 모드에서는 시험용 11장)의 `end_day`**다. 기존 `Walk._end_day_of(summary)`(1434행)는 `_last_index`(238~242행 — `act <= 1`인 마지막 장)를 써서 **1막 끝(≈ 66)**을 돌려주므로 쓰지 않는다 → 새 `_act_end_day_of(summary, 2)`(1b). 다른 모드(`base` 등)는 시험용 장이 없어 `act == 2`의 마지막이 7장이라 2막 끝이 아니다 → `walkshopact`의 2막 끝은 act2 · act2leak 모드에서만 숫자(1d).
- **규칙 갈래 겹침**: 규칙 갈래 가지 `R10b-extra-order`가 `scripts/economy/day_state.gd`(+61) · `settlement.gd`(+32) · `reputation_rules.gd`를 고쳤다. 이 계획은 셋 다 **0줄**이다(2885).

## 목표와 범위

이번 계획으로 확인할 결과:

1. 가게에 **2막 물건 넷**이 선다 — **둘째 견습**(견습이 하루 셋까지 맡음) · **견습 숙소**(품삯을 깎음) · **가게 건물**(임대료를 크게 깎는 큰 목표) · **판 기록지**(하루치 — 2막의 되풀이해 쓰는 곳). 1막에서는 넷 다 잠긴 줄로만 보인다. 2막이 열리는 폐점(6장이 열리는 날)에는 **기록지 · 건물이 "새로 들어왔다"로 들어오고, 수련을 가졌으면 둘째 견습도 들어온다**(둘이나 셋 — v2 D1). 숙소는 둘째를 들인 뒤 그 자리에서 조용히 열린다(2881).
2. 걷기(`-Mode act2 -Long -Shop lasting`): 늘 해냄 손이 **2막 끝까지 열린 물건을 다 사지 못하고**(가게 건물이 남음), 반반 손도 **2막이 열린 뒤 30일 안에 2막 물건 하나**를 산다.
3. 판 기록지는 잘 해내는 손에만 남는 값이다(089 꽃과 같은 띠). 둘째 견습 뒤의 견습 순몫은 플레이어 하루 벌이의 1/3 아래다.
4. 걷기의 줄(손님 · 차례 · 장 · 비율 · 매듭 · 상대 빈도)은 사는 손 · 안 사는 손에서 **글자까지 같다**. 하루 결투 셋 · 평판 · 판정 그대로.
5. 1막 저장 · 걷기 골든(`storygold` · `storygold100` · `tale_walk_100*` · `story_walk_500` · OLD14)이 글자까지 같다. 저장 꼴 · 버전 · 표시 예산 그대로(새 표시 0).
6. 판 S-L-4가 선다(저장 셋 · 물음 · 앞 계획들의 덧물음 모음).

범위 밖: 판정에 닿는 물건(L-5 — 규칙 갈래), 장부 견습 글 바꾸기(L-7 — 답 없음), 새 그림, 실제 8~11장으로 다시 재기(123의 몫 — R3).

## 설계 결정

모두 **메인이 대신 고름**이고 값은 2887로 한 번 다듬는다.

### 2880. 2막 물건 넷

| id (`data/upgrades/`) | 이름 | 갈래 | 대상 · 속성 · 양 | 값(임시) | 설명(초안) | 잠긴 글(초안) | 열림 |
|---|---|---|---|---|---|---|---|
| `court_record` | 판 기록지 | 장비 | ECONOMY `base_bonus_percent` +20 · **하루치** | 15 | 판을 적어 남기니 손님이 더 낸다 — 내일 하루 기본 보수가 20% 늘어난다. 팁과 달리 덜 해낸 판에도 붙는다(v2 — 꽃과의 차이. 기본 보수는 충족도에 비례하고 팁은 `tip_floor` 위에서만 — `day_state.gd` 134~147 `payout`) | 판을 적어 두는 일이 흔해지면 들어온다 | `unlock_any ["story.act.2"]` |
| `shop_deed` | 가게 건물 | 가게 | ECONOMY `rent` −50 | **V0로 정함**(어림 40000) | 세 든 집을 사들인다 — 임대료가 날마다 50 줄어든다 | 집주인이 팔 마음을 먹으면 살 수 있다 | `unlock_any ["story.act.2"]` |
| `apprentice_second` | 둘째 견습 | 견습 | ECONOMY `apprentice_jobs` +1 | 2000 | 한 사람을 더 들인다 — 돌아간 손님 하나의 판을 더 맡는다 | 견습이 자리를 잡고 일이 늘면 한 사람을 더 들인다 | `unlock_any ["story.act.2"]` · `requires_owned apprentice_drill` |
| `apprentice_lodging` | 견습 숙소 | 견습 | ECONOMY `apprentice_wage` −4 | 1500 | 견습들에게 방을 내준다 — 맡은 판마다 품삯이 4 준다 | 견습이 둘이 되면 방을 내줄 수 있다 | `unlock_any ["story.act.2"]` · `requires_owned apprentice_second` |

- 카탈로그 차례(`data/upgrade_catalog.tres`): `medicine_box, injury_ward, padded_vest, fine_rapier, court_record, fall_drill, master_lessons, parlor_chair, parlor_flowers, rent_deal, signboard, shop_deed, apprentice_hire, apprentice_drill, apprentice_second, apprentice_lodging, fencing_manual` — **교본이 끝**(415 · 1241). 탭 줄: 장비 5 · 훈련 3 · 가게 5 · 견습 4(T444 ③ 5 이하).
- 까닭: ① 견습 둘째(090-2)를 `apprentice_jobs` +1로 — +2면 순몫이 두 배(≈ +85)가 되어 플레이어 하루의 1/3(≈ 65)을 넘는다. ② 품삯 물건은 `apprentice_wage`를 **내리기만**(2882). ③ 칙령의 말과 맞는 물건은 판 기록지 하나로 되풀이해 쓰는 곳을 겸한다(2883) — 증인석 의자는 가게 탭이 차서(5) 뺐다. ④ "2막 끝까지 다 사지 못함"의 손잡이는 가게 건물 하나(2884).
- 이름 · 설명 · 잠긴 글의 폭: "가게 건물 — 값 40000 · 새로 들어왔다"가 `BUY_BUTTON_WIDTH` 500에 든다(T317 ①이 잰다 — 넘으면 이름을 줄이고 버튼을 넓히지 않는다). 설명이 한 줄을 넘으면 구현자가 줄여 보고한다. 잠긴 글의 금지어 `다치 · 부상 · 결투 · 1막 · 2막 · 5장 · 6장`(1271 · 1272 · T447의 꼴).
- 되돌리기: 쉽다(`.tres` 넷 · 목록 네 줄 · 테스트 표).

### 2881. 2막의 문 — 기존 칸 `unlock_any ["story.act.2"]`, 새 칸 0

- 넷 모두 `unlock_any = PackedStringArray("story.act.2")`(하나뿐인 `unlock_any`). `unlock_flag`로 두면 "새로 들어왔다"가 서지 않는다(지금의 셈은 `unlock_any`가 있는 물건만 — 090 2681). 장 끝 표시로 엇갈려 여는 안은 기각 — 같은 표시 하나가 문이고, 판 S-L-4의 저장(108일차)이 넷을 다 볼 수 있게 한다.
- **그 폐점에 실제로 새로 들어오는 것**(v2 D1): `requires_owned`가 문을 하나 더 걸므로 넷이 함께 들어오지 않는다 — 기록지 · 건물은 늘, 둘째 견습은 수련(`apprentice_drill`)을 가진 가게에서만(둘이나 셋, T461 ④의 `[court_record, shop_deed, apprentice_second]`가 셋의 경우). 숙소는 그날 잠겨 있고(`requires_owned apprentice_second`) 둘째를 들인 뒤 조용히 열린다.
- 1막에서: 표시가 없어 넷 다 잠긴 줄로 선다(가게 쪽 화면의 줄이 늘어난다 — 1274 그대로, UI 장 다름은 받아들임 — 확인 절). 하루의 셈 · 걷기 골든은 한 줄도 다르지 않다(안 사는 걷기는 `owned`가 비고, 열림은 장부 · 걷기 줄에 안 실린다).
- 6장이 열리는 폐점: 장부 쪽 앞 버튼이 "새 물건을 본다"가 되고(`_front_shop_text`) 가게 쪽이 오늘 열린 첫 물건의 탭(장비 — 판 기록지)으로 열린다(`_tab_for_open` 그대로). 둘째 견습은 수련을 가진 가게에서만 이때 "새로 들어왔다"이고, 수련을 뒤에 사면 그 자리에서 조용히 열린다(수련과 같은 꼴).
- 되돌리기: 쉽다(`.tres`의 칸).

### 2882. 견습 둘째 · 숙소, T444 목록 고침

- 둘째 견습 = `apprentice_jobs` +1(들이기 2 + 1 = 하루 셋까지). 맡는 손님 · 주사위 · 몫 · 평판 0 · 표시 0은 090 2677 · 2678 그대로(`_apprentice_day`가 `apprentice_jobs`까지 맡는다 — 코드 0줄).
- 견습 숙소 = `apprentice_wage` −4(8 → 4). **T444 고침**: 경제 막을 목록에서 `apprentice_wage`를 빼고 새 단언 ⑤ — `apprentice_wage`를 움직이는 물건은 양이 음수, 그리고 `economy_rules.tres`의 품삯 + 목록의 모든 품삯 양의 합 ≥ **1**(품삯 0의 견습은 덫이 없는 공짜 일손이 되어 090 F의 뜻이 빈다). `apprentice_pay_percent`는 그대로 막힘(몫의 비율은 E2 띠를 바로 우회한다).
- 장부 글(L-7): 그대로 — `APPRENTICE_HEAD` "그중 견습이 맡은 일 — "는 둘에도 읽힌다. 셋을 맡은 날의 꼬리가 길어져 판이 넘칠 수 있다 → 새 UI 장 `closing-result-apprentice-pair`의 `book,` 줄이 **584 이하**인지 본다. 넘치면 `closing.gd` `_build_book`(206행~, 견습 꼬리 241~244행)에서 **맡은 손님이 셋 이상일 때만** 꼬리를 `APPRENTICE_HEAD + APPRENTICE_SHORT`로 줄인다(2683이 미리 둔 갈래 — 이 계획 안에서 구현자가 바꾸고 보고). 둘 이하는 한 글자도 다르지 않다.
- 되돌리기: 쉽다.

### 2883. 되풀이해 쓰는 곳 — 판 기록지(하루치, 장비)

- 089 2667의 하루치 틀 그대로(산 다음 날 하루, 다음 폐점에 들어설 때 빠짐, `owned`에 든 채 저장, 앞 버튼 셈에서 빠짐 — 2669). 꽃(팁)과 겹치지 않게 **기본 보수** 쪽 — 손님 수 · 차례를 안 움직인다(2672 D).
- 손셈(임시 값 +20% · 15): 늘 해냄 하루의 맨 기본 보수 합 ≈ 130 → +26 − 15 ≈ **+11**. 반반은 0점 판에 기본 보수가 없어(번갈아 0) 맨 합 ≈ 65 → +13 − 15 ≈ **−2**. 둘 다 띠 C2 안(2886).
- 값 ≤ 임대료(T444 ② — 기본 규칙의 `rent` 60을 본다. 가게 건물이 깎은 실제 임대료가 아니다).

### 2884. 가게 건물 — "2막 끝까지 다 사지 못함"의 손잡이, 값은 V0로

- 손셈(근거의 090 수): 늘 해냄은 2막이 열리는 79일차 뒤 하루 ≈ 245를 번다. 2막 끝 ≈ 226까지 147일 ≈ 36,000, 둘째 견습 · 숙소(3,500)를 먼저 사고 그 덤(하루 ≈ +15)을 더하면 2막 끝의 소지금 ≈ **33,000**(어림). 그래서 다른 2막 물건을 다 합쳐도 3,500인 이 목록에서 다 사지 못하게 하는 것은 이 한 물건이다.
- 값 P0 = **V0(2886)의 늘 해냄 2막 끝 소지금을 5,000 단위로 올린 값 + 5,000**(어림 40,000). 띠 A2(다 산 날이 2막 끝 + 9 ~ + 150)로 한 번 다듬는다(2887).
- 효과 −50: 임대 계약(−10)과 함께면 임대료 0, 혼자면 10 — 음수가 되지 않는다(T461 ⑦). 늘 해냄에게는 ≈ 800일의 회수라 3막까지 가는 **모을 목표**이고, 숫자 하나(결정 47)를 지킨다. 판 S-L-4 ⑤(ㄱ)이 "목표인가 벽인가"를 묻는다(R2).
- 장부: 임대료 줄이 0이 될 수 있다(`Rent` 줄 · 장부 소리 그대로 — 구현자가 `_play_sounds`가 0에서 깨지지 않는지 본다).

### 2885. 코드 0줄 — `day_state.gd` · `settlement.gd` · `reputation_rules.gd` · `economy_rules.gd` · `upgrade_data.gd`

- 넷 모두 기존 칸(`unlock_any` · `requires_owned` · `daily` · `apprentice_*`)으로 선다. 게임 스크립트의 변경은 2882의 넘침 갈래(`closing.gd` `_build_book`)뿐이고, 그것도 넘칠 때만. 규칙 갈래 R10b의 `day_state.gd` · `settlement.gd` 고침과 겹치는 줄 0.

### 2886. 걷기의 새 정책 · 새 줄 · 기준(재기 전에 정함)

- **정책 `daily:<id>`**: `-Shop daily:court_record` — 그 하루치 하나만 밤마다 산다(오래 가는 것 · 다른 하루치는 안 삼). `daily` · `lasting`은 그대로.
- **2막 물건** = 목록에서 `unlock_any`나 `unlock_flag`에 `StoryLine.act_flag(2)`가 든 물건(걷기 도구의 정적 함수 `act2_item_ids(catalog)` — id 목록을 박지 않는다).
- 새 줄(점수 손 · `-Shop`일 때만, 기존 줄의 칸 0 변경):
  - `walkshopact,<손>,<정책>,<2막 열린 날|->,<2막 끝 날|->,<2막 끝 날에 열린 오래 가는 물건 가운데 못 산 수>,<그 값 합>,<2막 물건(오래 가는 것)을 처음 산 날|->,<가장 비싼 것 말고 2막 물건(오래 가는 것)을 다 산 날|->,<2막 물건을 다 산 날|->,<2막 끝 날의 소지금|->` — "2막 열린 날" = 폐점 뒤 `flags`에 `story.act.2`가 처음 든 날, "2막 끝 날" = `Walk._act_end_day_of(summary, 2)`(v2 T1 — 요약에서 `act == 2`인 마지막 장의 `end_day`, act2 모드에서는 시험용 11장. act2 · act2leak 모드가 아니거나, 장이 없거나, 그 장이 끝나지 않아 0이면 `-` · 그 뒤의 2막 끝에 기대는 칸(못 산 수 · 값 합 · 소지금)도 `-`). "가장 비싼 것 말고 다 산 날"(v2 비차단 — 정보) = `act2_item_ids` 가운데 오래 가는 것에서 값이 가장 큰 하나(지금은 가게 건물 — id를 박지 않는다)를 뺀 나머지가 모두 `owned_ids`에 든 첫 날.
  - `walkapp2,<손>,<둘째 들인 날|->,<숙소 날|->,<그 뒤 일한 날>,<그 뒤 맡음>,<셋을 맡은 날>,<그 뒤 몫>,<그 뒤 품삯>,<그 뒤 하루 순몫×10|->` — "그 뒤" = 둘째를 들인 날보다 뒤의 날, 순몫×10 = `round((몫 − 품삯) × 10 / 일한 날)`.
- 걷기 셋(모두 `-Mode act2 -Long -Hands always,half,halfb`): **V0**(데이터 전 · `-Shop lasting`), **V1**(데이터 뒤 · 안 사는 손), **V2**(데이터 뒤 · `-Shop lasting`), **V3**(데이터 뒤 · `-Shop daily:court_record`).
- 기준:
  - **A2**(2막 끝까지 다 사지 못함 — 완료 기준): V2 always의 `walkshopact` — 못 산 수 ≥ 1 **그리고** 다 산 날이 숫자로 `2막 끝 + 9` ~ `2막 끝 + 150` 안(089 A의 여유 9일 · 3막 안에 닿는 목표). 2막 끝이 `-`면 FAIL로 보고. 2막 끝은 시험용 11장의 끝(근거 "2막 끝 날")이라 097 2757의 띠 220~240 안인지도 함께 적는다 — 밖이면 A2는 그대로 판정하되 보고에 R3로 남긴다.
  - **B2**(반반의 첫 2막 물건): V2 half · halfb — 처음 산 날 ≤ 2막 열린 날 + 30.
  - **C2**(판 기록지의 값): 손마다 W1 = 2막 열린 날 + 1 이상의 첫 7의 배수, W2 = 2막 끝 날 이하의 마지막 7의 배수(half가 2막 끝 `-`면 W2 = 497). 하루 몫 = ((V3 `walkmoney`[W2] − V3[W1]) − (V1[W2] − V1[W1])) ÷ (W2 − W1). always **+3 ~ +15**, half · halfb **−10 ~ +3**(089 C와 같은 띠).
  - **D2**(줄이 같다): 같은 손에서 V1 · V2 · V3의 줄 가운데 머리가 `walkmoney` · `walksum` · `walkbuy` · `walkshop` · `walkshopend` · `walkshopact` · `walkapp` · `walkappend` · `walkapp2` · `INFO`가 **아닌 모든 줄**이 글자까지 같다(`walk` · `walkchap` · `band*` · `walkknot` · `walkvia` · `walkactslot` · `walkratio*` · `walkgap*` · `walkqueue` · `walknews` · `walkcameo` · `walkinterlude` · `walkchain` · `walkfoe*` · `walkshort` …).
  - **E2'**(둘째 뒤의 견습 몫): V2 always `walkapp2`의 순몫×10이 **250 ~ 650**(+25 ~ +65 — 늘 해냄 하루 ≈ 200의 1/3 아래).
  - **E3'**(셋째 자리가 차는가): V2 always 셋을 맡은 날 ≥ 그 뒤 일한 날 / 3. 못 미치면 다듬지 않고 보고(줄 밖 손님 수의 구조 — R1).
  - **F2**(못 해내는 가게의 덫이 아님): V2 half · halfb가 둘째를 들였으면 순몫×10 ≥ 0.
  - **G2**(정보): 2막 열린 날 = `walkchap`의 `circuit` 첫날 − 1. V2 always의 "가장 비싼 것 말고 다 산 날"이 2막 열린 날에서 며칠인지(건물 말고는 2막 안에 다 사는가). V2의 `walkshopend` · `walkappend`가 089 A(다 산 날 `-` 또는 ≥ 75) · 090 E1 · F를 여전히 지키는가(정보 — 2막 물건이 먼저 사여 명장의 칼이 늦어질 뿐).

### 2887. 값을 다듬는 차례(한 번만)

- P0(가게 건물)는 V0로 정한 뒤 데이터를 쓴다. V2에서 A2가 낮으면(다 산 날 < 끝 + 9) +5,000, 높으면(`-` 또는 > 끝 + 150) −5,000 — V2만 다시 걷는다, 세 번까지.
- B2가 안 서면 둘째 견습을 250씩 내린다(1500까지), 그래도 안 서면 보고.
- C2가 띠 밖이면 판 기록지 값을 5씩(10 ~ 30), 그래도 밖이면 양을 5씩(10 ~ 30) — V3만 다시.
- E2'가 650 위면 숙소의 양을 −4 → −2. 그래도 위면 보고. 250 아래 · E3' · F2가 안 서면 보고(다듬지 않음).
- 다듬은 값은 2880 표 · T310 · T461 · 규칙 문서 · 보고서에 옮긴다.

### 2888. 판 S-L-4 — 저장 셋

- `tools\play-story-ch1.ps1 -Day 98 | 108 | 117` — 셋 다 `-Shop lasting`으로 걸어 돈 · 산 물건까지 받는다(073 2706의 꼴).
  - **108**(늘 해냄 — 7장 첫날 아침, 머리는 7장 열쇠 `purse_nella` × 디아만테. 로드맵 254행의 저장 · ㉠ ㉡ 창 88~135의 가운데). 소지금이 가게 건물에 한참 모자란 가게.
  - **117**(반반 — 7장 첫날 아침). 돈이 빠듯한 가게에서 2막 물건을 고르는 맛.
  - **98**(늘 해냄 — `usurer_brow` 98 · `inn_2` 100을 이어 치르는 덧물음 (더) · (파)의 자리).
- 108 · 117은 걸은 뒤 7장 `purse`의 첫날이 저장 날과 같은지 보고(`STORY SAVE ACTSHOP hand=… purse_first=…`), 다르면 FAIL(101 2812의 `ACT_TWO_HANDS` 꼴 — 그 날을 행 하나 더 걸어 본다).
- 판 S-L-3의 `-Day 79` 저장으로 그날을 치르면 폐점에 2막 물건이 "새로 들어왔다"로 선다 — 기록지 · 건물, 그리고 그 저장이 수련을 가졌으면 둘째 견습(v2 D1 — 2881). S-L-4의 물음 ⑤(ㄴ)이 그 장면을 묻는다.
- **79 저장이 수련을 가졌는가**(v2 D1): 79 저장은 늘 해냄 · `lasting`으로 78일차 폐점까지 산 물건을 받는다(`story_save_main.gd` 102~125행 `ACT_TWO_HANDS`). C2 확인 묶음(3c)에서 `-Day 79 -NoPlay`를 함께 돌려 `STORY SAVE OK` 줄의 저장 파일에 `apprentice_drill`이 드는지 verifier가 `Select-String`으로 본다(코드 0줄). 미리 보기는 V0의 `walkbuy,always,<날>,apprentice_drill,…`이 78 이하인지(act2 모드는 80일차 전 장이 실제 일정과 같다 — 참고만). 메인이 그 답으로 판 글의 저장 줄과 ⑤(ㄴ)의 "셋 / 둘"을 한쪽으로 적어 옮긴다.

### 2889. 규칙 갈래에 알림

- 작업 0(시작 전)과 C2(끝)에 아래 "규칙 갈래에 알릴 파일" 절을 `docs/HANDOFF.md` 머리의 규칙 갈래 문단(18행 "규칙 갈래에게 — …" 꼴)으로 옮긴다. BACKLOG R01-5에 "108 끝: 2막 물건 넷(경제 대상 · 판정 0) · T444에서 `apprentice_wage` 풀림(내림만 · 바닥 1)" 한 구절.

### 2890. 그림 0

- 가게 물건은 글로만 선다(근거). 새 그림 생성 0.

## 작업 목록

구현은 implementer(Sonnet), 작업 단위마다 새로. Edit로만 고치고 고친 뒤 다시 읽지 않는다. 세션 폴더 밖의 나무라 고칠 범위를 먼저 한 번 Read한다(아래 줄 범위만 — `story_walk.gd` · `ui_shots.gd`는 크다). 범위 밖은 고치지 않고 보고만. 새 이름은 Grep으로 겹침을 본다. 커밋은 메인. 줄 번호는 v1을 쓸 때 읽은 자리(`story-107` 9d5a9b7)다.

### 작업 0 — 알림(메인, 코드 0줄)

| # | 대상 | 할 일 | 완료 확인 |
|---|---|---|---|
| 0 | `docs/HANDOFF.md` 머리의 규칙 갈래 문단 자리 | "규칙 갈래에게 — 2026-12-14: 108(2막의 가게 — 시작 전, 가지 `story-108`)이 건드릴 공용 파일" + 아래 표의 줄을 한 문단으로. `day_state.gd` · `settlement.gd` · `reputation_rules.gd` 0줄을 앞에 | 문서 커밋 |

### C1 — 걷기 도구 · 데이터 · 테스트

**작업 1(구현자 ①) — 걷기 도구 · T462**

| # | 대상 | 할 일 | 완료 확인 |
|---|---|---|---|
| 1a | `tests/story_walk.gd` 141~160 `_shop` | `policy.begins_with("daily:")`면 그 id의 하루치만 산다(`daily` 갈래 앞에). 140행 주석에 한 구절 | T462 ① |
| 1b | 같은 파일 15~16행 곁 상수 · 1354행 뒤 새 함수 | `const APPRENTICE_SECOND_ID := "apprentice_second"` · `APPRENTICE_LODGING_ID := "apprentice_lodging"`, `static func act2_item_ids(catalog: UpgradeCatalog) -> Array[String]`(2886의 뜻, 목록 차례), `static func shop_act_line(hand: String, policy: String, rows: Array[Dictionary], act2_end: int) -> String`(2886 `walkshopact` — rows는 `owned_ids` · `open_ids` · `buys` · `flags` · `money`만 읽는다). **v2 T1**: 1436행(`_end_day_of`) 뒤에 `static func _act_end_day_of(summary: Array[Dictionary], act: int) -> int` — `int(summary[i].get("act", 1)) == act`인 마지막 줄의 `end_day`, 없거나 0이면 0. 기존 `_end_day_of` · `_last_index`는 건드리지 않는다 | T462 ② ③ |
| 1c | 같은 파일 1400행 뒤 새 함수 | `static func apprentice_second_line(hand: String, rows: Array[Dictionary]) -> String`(2886 `walkapp2` — `app` · `owned_ids`만 읽는다) | T462 ④ |
| 1d | `tests/story_walk_main.gd` 123~129 · 248~252 | ① `--shop`이 `lasting` · `daily` · `daily:<id>`(목록에 있는 하루치 id)만 받게 ② `shop != ""`이면 `walkapp2` 줄, 그리고 `end_summary`가 비지 않으면 `shop_act_line(hand, shop, rows, Walk._act_end_day_of(end_summary, 2) if act2_mode else 0)` 줄을 `apprentice_lines` 뒤에(v2 T1 — 근거 "2막 끝 날") | V0 줄이 서고 always의 2막 끝 칸이 숫자이며 `walkchap`의 11장 끝 날과 같다(1막 끝 ≈ 66이 아니다) |
| 1e | `tests/run_story_walk.ps1` 39행 · 83행 · 머리 주석(15~20행 곁) | **v2 T2**: 39행 `[ValidateSet('', 'lasting', 'daily')]`를 `[ValidatePattern('^(\|lasting\|daily\|daily:[a-z0-9_]+)$')]`로(ASCII만). 거름 정규식에 `walkshopact\|walkapp2`, 주석 한 줄(ASCII — `-Shop daily:<id>` · plan 108) | V0 줄이 거름을 지남. `-Shop daily:court_record`가 매개변수 오류 없이 `--shop=daily:court_record`로 넘어감(V3 파일에 `walkshopact,<손>,daily:court_record,…` 줄이 섬), `-Shop daily:`는 매개변수 오류(`ValidatePattern`은 대소문자를 가리지 않으니 대문자 거름은 1d의 `--shop` 검사가 맡는다) |
| 1f | `tests/shop_tests.gd` 22행 목록 끝 · 새 함수 | **T462** 걷기 도구(사본만): ① 사본 목록(하루치 d1 · d2 · 오래 가는 l)의 폐점에서 `Walk._shop(day, "daily:d2")`가 d2만 산다, `"daily"`는 둘 다, `"lasting"`은 l만 ② `act2_item_ids`가 `unlock_any`에 `story.act.2`가 든 것 · `unlock_flag`가 그것인 것만, 목록 차례 ③ 손으로 지은 rows 다섯 날(3일차 폐점에 `story.act.2`, 4일차에 2막 물건 하나 삼, 끝 날 5)에서 `shop_act_line`의 칸(v2의 "가장 비싼 것 말고 다 산 날" 칸 포함)이 기대 글과 같다, `act2_end` 0이면 2막 끝에 기대는 칸들이 `-`. **v2 T1**: 손으로 지은 summary(act 1 장 둘 — end_day 30 · 66, act 2 장 둘 — end_day 100 · 150)에서 `_act_end_day_of(summary, 2)` == 150 · `_act_end_day_of(summary, 1)` == 66 · 마지막 act 2 장의 end_day가 0이면 0 · act 3은 0, 그리고 같은 summary에서 `_end_day_of`는 66 그대로(기존 뜻이 안 바뀜) ④ `apprentice_second_line`: 둘째를 3일차에 들인 rows에서 그 뒤 칸 · 셋 맡은 날 · 순몫×10이 기대 값 | check 테스트 줄 T462 OK |

- 1의 뒤 **V0**(메인 → verifier, 데이터 전): `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-096e2\tests\run_story_walk.ps1 -Mode act2 -Long -Hands always,half,halfb -Shop lasting` → `C:\godot\bravi-108-gold\v0_lasting.txt`(UTF-8). 읽을 것: always의 `walkshopact` 2막 끝 날(시험용 11장의 끝 — `walkchap`의 11장 끝과 같은지 견줌, ≈ 66이면 1d가 틀렸다) · 그 날의 소지금(2막 물건이 아직 없어 처음 산 날 `-`), 손마다 2막 열린 날. 메인이 P0(2884)를 정해 작업 2에 넘긴다.

**작업 2(구현자 ②) — 데이터 · 테스트 · UI 장**

| # | 대상 | 할 일 | 완료 확인 |
|---|---|---|---|
| 2a | 새 `data/upgrades/court_record.tres` · `shop_deed.tres` · `apprentice_second.tres` · `apprentice_lodging.tres` | 2880 표 그대로(`apprentice_hire.tres` · `parlor_flowers.tres`의 꼴. 갈래 장비 0 · 가게 2 · 견습 3, 가게 건물의 값은 P0) | T461 ① |
| 2b | `data/upgrade_catalog.tres` | ext_resource 넷 더함 · `load_steps` 16 → 20 · 배열을 2880 차례로 | T461 ① · T310 |
| 2c | `tests/shop_tests.gd` T444 132~133 · 149~152 곁 | `economy_blocked`에서 `"apprentice_wage"`를 빼고 ⑤ 품삯 물건은 양 < 0 · 기본 품삯 + 품삯 양의 합 ≥ 1(2882). 126행 주석에 "108 2882" | T444 OK |
| 2d | 같은 파일 · 새 함수 | **T461** 2막 물건의 실제 데이터: ① 넷의 꼴(2880 표의 갈래 · 대상 · 속성 · 양 · `daily` · `unlock_any == ["story.act.2"]` · `requires_owned` · `unlock_flag ""`), 차례(`court_record`가 `fine_rapier` 바로 뒤, `shop_deed`가 `signboard` 바로 뒤, 수련 → 둘째 → 숙소 → 교본(끝)) ② 잠긴 글이 비지 않고 금지어(2880) 없음 ③ 열림 — 실제 목록 · 사본 하루: 표시 없음 → 넷 다 잠김, `story.end.edict.kept`만 → 넷 다 잠김(1막 끝은 2막이 아니다), `story.act.2` → 기록지 · 건물 열림 · 둘째는 수련 없이 잠김 · 수련을 가지면 열림 · 숙소는 둘째를 가진 뒤 ④ 새로 들어왔다 — 들이기 · 수련을 가진 사본 하루(실제 목록)에서 아침에 표시가 없고 낮에 `flags.append("story.act.2")` 뒤 폐점: `unlocked_today()`가 `[court_record, shop_deed, apprentice_second]`(목록 차례), 아침부터 표시가 있으면 비어 있음 ⑤ `story.act.2`가 표시 예산 셈(T236 ④)에 새로 들지 않는다 — 넷의 `unlock_flag`가 비었다 ⑥ 하루치는 기록지 · 꽃 둘뿐이고 둘 다 값 ≤ 임대료 ⑦ 기본 임대료 + 목록의 `rent` 양의 합 ≥ 0 | check T461 OK |
| 2e | `tests/ward_tests.gd` T310 227 · 243~246 | 13 → 17, `want`에 넷(값 · 양 — 다듬은 값), 243행 주석의 수 | T310 OK |
| 2f | `tests/day_tests.gd` T34 605 | 13 → 17 | T34 OK |
| 2g | `tests/apprentice_tests.gd` T447 49 · 63~65 | ① 견습 갈래 2 → 4(들이기 · 수련 · 둘째 · 숙소), 차례 단언을 "들이기 → 수련 → 둘째 → 숙소 → 교본(끝)"으로. 들이기 · 수련의 꼴 단언은 그대로 | T447 OK |
| 2h | `tests/ui_shots.gd` 121~128 목록 · 1484행 뒤 · 1666행 뒤 · 2817행 | 새 장 셋: `closing-shop-act2-gear`(`_closing_shop_tab("gear", "story.act.2")` — 판 기록지가 열린 장비 탭), `closing-shop-act2-apprentice`(들이기 · 수련을 가진 3일차 + `story.act.2`, 견습 탭 — 둘째 열림 · 숙소 잠김. `_closing_shop_tab`에 가진 것 인자가 없으면 그 함수 곁에 작은 변형), `closing-result-apprentice-pair`(`_closing_result_apprentice_full`의 꼴에 붙인 칸 하나를 더하고(`pool[2]`) 들이기 · 둘째를 가져 셋을 맡는 장부). `_book_lines`(2817행)의 조건에 `closing-result-apprentice-pair` | 새 장 셋 · `book,closing-result-apprentice-pair,<글 바닥>,…`의 글 바닥 ≤ 584(넘치면 2882의 갈래 — `closing.gd`를 고치고 보고) |
| 2j | `tests/run_ui_shots.ps1` 218~229 `$shopRules` · 244행 (v2 T3, ASCII만) | 아래 표대로 `buttons` · `minOff`를 고치고 새 장 둘의 규칙 줄을 목록 끝에 더한다. 219행 주석의 수(13 → 17, 14 → 18, 12+ → 16+, 새 장 둘). 244행 `foreach ($bookShot in @(...))`에 `'closing-result-apprentice-pair'` | check `ui` 단계에 `shop,` · `book,` 이유 줄 0 |
| 2i | 그 밖의 실제 목록을 박은 단언 | Grep `upgrade_catalog.tres` · `upgrades.size()` · `_all_upgrade_ids`로 실제 목록의 **수 · 뜻**을 박은 단언을 찾아 고친다(행동을 지키는 단언은 고치지 않고 보고). 물건을 다 가진 장(`ui_shots` 1425 · 1431 · 1488행)은 임대료 0 · 견습 셋이 되어 그림이 바뀐다 — 받아들임 | check 테스트 줄 ALL PASS |

- **2j의 기대 값**(v2 T3). `buttons`는 `Buy_*` 버튼 전부(탭을 가리지 않음 — `ui_shots.gd` 774~784 `_shop_lines`), `minOff`는 꺼진 버튼의 아래 끝. 1막 장(표시 `story.act.2` 없음)에서는 새 넷이 다 잠겨 꺼지므로 기존 아래 끝 + 4:

  | 장 | buttons | minOff | 까닭 |
  |---|---|---|---|
  | `closing-shop-ward` | 13 → 17 | 0 → 4 | 새 잠긴 줄 넷 |
  | `closing-shop-locked` | 13 → 17 | 1 → 5 | 〃 |
  | `closing-shop-six` | 14 → 18 | 0 → 4 | 〃(여섯째 사본은 그대로) |
  | `closing-shop-done` | 13 → 17 | 12 → 16 | 모든 id를 가진 3일차(1425 · 1431행): 오래 가는 것 15가 "샀다", 기록지는 하루치라 폐점에 들어설 때 빠지고 표시가 없어 잠김. 꽃만 살 수 있음 |
  | `closing-shop-tab-gear` · `-tab-training` · `-tab-interior` | 13 → 17 | 0 → 4 | 새 잠긴 줄 넷 |
  | `closing-shop-tab-apprentice` | 13 → 17 | 1 → 5 | 수련 + 새 잠긴 줄 넷 |
  | `closing-shop-act2-gear`(새) | 17 | 3 | 표시만 있고 가진 것 0: 수련 · 둘째 · 숙소가 `requires_owned`로 잠김(기록지 · 건물은 열림 — 건물이 소지금 2000에 꺼지는 것은 아래 끝에 넣지 않는다) |
  | `closing-shop-act2-apprentice`(새) | 17 | 3 | 들이기 · 수련 "샀다" + 숙소 잠김(둘째는 열림 — 소지금은 둘째 값 이상으로 둔다) |

  1막 잠긴 줄(붕대 · 낙법 등)이 날에 따라 더 꺼지는 것은 아래 끝이라 막지 않는다. 실제 값이 표의 까닭과 다르게 나오면(예: 잠긴 줄의 버튼이 꺼지지 않는 꼴) 구현자는 값을 맞추지 말고 보고한다.

- 2의 뒤 **V1 · V2 · V3**(메인 → verifier, 2886): 같은 명령의 `-Shop` 없음 · `-Shop lasting` · `-Shop daily:court_record` → `v1_none.txt` · `v2_lasting.txt` · `v3_daily.txt`. D2는 손마다 세 파일의 줄을 기계로 견준다(머리 거름 뒤 diff — 같은 줄 수 · 다른 줄 0). A2 · B2 · C2 · E2' · E3' · F2 · G2의 수를 표로. 띠 밖이면 2887대로 다듬고 그 실행만 다시(값을 바꾸면 2e · 2d의 기대 값도).

**C1 확인**: `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-096e2\tests\check.ps1 -Turn story108 -Budget 450`(`PARTIAL`이면 같은 명령을 다시). 기대 요약: 테스트 ALL PASS(T444 · T461 · T462 · T310 · T34 · T447), 걷기 골든 넷 · OLD14 SAME, `storylong` OK, UI 단계는 `run_ui_shots.ps1`의 규칙 판정(2j — `shop,` · `book,`) 이유 줄 0이고 그림은 새 장 셋과 **받아들이는 다름**만 — 가게 쪽 장(`closing-shop-ward` · `-locked` · `-done` · `-six` · `-tab-gear` · `-tab-interior` · `-tab-apprentice` — 잠긴 줄이 늘어남), 물건을 다 가진 장부 장(`closing-result-daily-only` 등 — 임대료 0), 6장이 열리는 폐점 장(`closing-ch6-open` — 앞 버튼 "새 물건을 본다"). 그 밖의 장이 다르면 멈추고 보고. 새 장 셋과 다른 장 가운데 셋은 메인이 새 sonnet에게 눈 판정(겹침 · 잘림 · 탭 줄 수 · 장부 넘침)을 맡긴다. 커밋 C1.

### C2 — 판 S-L-4 · 문서

**작업 3(구현자 ③) — 저장 도구**

| # | 대상 | 할 일 | 완료 확인 |
|---|---|---|---|
| 3a | `tests/story_save.gd` 160~165 | `SAVE_DAYS`에 98 · 108 · 117, 새 상수 `SHOP_SAVE_HANDS := {98: ["always", ""], 108: ["always", "purse"], 117: ["half", "purse"]}`(주석 "108 2888 — 사는 손으로 걷고, 장 id가 있으면 그 장의 첫날 = 저장 날") | 3c |
| 3b | `tests/story_save_main.gd` 79~140 `_write_day` | `SHOP_SAVE_HANDS`의 날: 그 손 · `-Shop lasting`으로 걷고(장 id가 있으면 `day_n`일까지 — `act_two`의 꼴로 하루 더, 없으면 `day_n − 1`), `owned_now`를 받고, 장 id가 있으면 `STORY SAVE ACTSHOP hand=… <장>_first=…`를 찍고 첫날 ≠ `day_n`이면 FAIL. 2행 주석의 날 목록 | 3c |
| 3c | `tools/play-story-ch1.ps1` 15~32 | `ValidateSet`에 98 · 108 · 117, 주석 한 줄(ASCII), 22행의 파일 목록 | `-Day 98 -NoPlay` · `-Day 108 -NoPlay` · `-Day 117 -NoPlay`가 `STORY SAVE OK`(108 · 117은 `ACTSHOP … purse_first=108 / 117`). 같은 묶음에서 `-Day 79 -NoPlay`(고치지 않은 날)의 `STORY SAVE OK` 줄이 가리키는 저장 파일에 `apprentice_drill`이 드는지 `Select-String`(v2 D1 — 2888, 판 글 ⑤(ㄴ)의 "셋 / 둘") — 메인이 wait_turn 차례 안에서 verifier에게 |

**문서(메인)**

| # | 대상 | 할 일 |
|---|---|---|
| 4a | `docs/HANDOFF_BOARDS.md` 끝 | **판 S-L-4** 절(아래 "판 S-L-4" 그대로) |
| 4b | `docs/rules/day-and-reputation.md` 13행 · 18행 | 13행: "견습 탭은 … 넷(들이기 · 수련 · 둘째 견습 · 견습 숙소)". 18행의 "물건은 열셋" 문장 뒤: "계획 108이 2막 물건 넷을 더해 열일곱 — 문은 2막의 첫 장이 열리는 폐점(`story.act.2`)이고, 둘째 견습은 수련 뒤 · 숙소는 둘째 뒤에 열린다: 판 기록지(하루치 — 기본 보수), 가게 건물(임대료 −50, 큰 목표), 둘째 견습(하루 셋까지), 견습 숙소(품삯 −4)" — 다듬은 값으로 |
| 4c | `docs/DECISIONS.md` · `docs/BACKLOG.md` · `docs/PROGRESS.md` · 보고서 `docs/reports/108-act2-shop.md` · `docs/HANDOFF.md` | 결정 2880~2890 · 다듬은 값, BACKLOG(R1 · R3 · R4의 줄 · R01-5 구절 · **108-3**(v2 비차단): 가게 건물을 산 뒤 느껴지는 보상 — 장부 머리 한 줄 · 도시 소식 한마디 · 가게 그림의 변화 가운데 하나, 3막 로드맵(124)에 넘김), PROGRESS 끝, HANDOFF 규칙 갈래 문단을 "끝"으로 · 스토리 문단 "다음은 109" |

**C2 확인**: C1과 같은 `check.ps1` 한 줄(저장 도구 · 문서만 — 기대 ALL PASS, UI · 골든 SAME). `tests/story_save.gd` · `story_save_main.gd`는 `tests/impact.psd1`에 없어 check가 전부를 고른다 — 한 번에 안 끝나 `PARTIAL`이 나오면 같은 명령을 다시 부른다(캐시에서 이어 감, impact.psd1은 고치지 않는다). 계획 끝: `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-096e2\tests\check.ps1 -Turn story108 -Full -Long` → OK. 커밋 C2.

## 판 S-L-4 (C2가 `docs/HANDOFF_BOARDS.md`에 옮길 글)

### 판 S-L-4 — 2막 연계 첫 창 · 가게(계획 108, 2026-12-14 — 사용자가 직접 치르는 판. **막지 않는다** — 답이 오기 전에도 109로 가고, 답은 값 · 글의 작은 고침이나 뒤 계획의 몫이 된다)

- **저장**: `tools\play-story-ch1.ps1 -Day 108`(늘 해냄 · 7장 첫날 — 머리 넬라 × 디아만테 받아 주기, 산 물건 · 돈은 사는 손의 걷기 그대로) · `-Day 117`(반반 · 7장 첫날 — 돈이 빠듯한 가게) · `-Day 98`(늘 해냄 — 98 `usurer_brow` · 100 `inn_2`로 이어 치름). 판 S-L-3의 `-Day 79`로 그날을 치르면 폐점에 판 기록지 · 가게 건물이 "새로 들어왔다"로 서고, 그 저장은 수련을 가졌으므로 둘째 견습도 함께 들어온다(셋)[수련이 없으면: "그 저장은 수련이 없어 둘째 견습은 잠긴 채다(둘)" — 메인이 2888의 확인으로 한쪽만 옮긴다]. 견습 숙소는 그날 잠겨 있고 둘째를 들인 뒤에 열린다.
- **물음**(로드맵 097 254행 ①~④ + 108의 ⑤):
  - ① 새 의뢰인이 "이름 있는 사람"으로 기억되는가(108일차부터 이어 치르며).
  - ② 표시 문 달린 판이 다시 온 몫으로 늦게 서는 것이 어색한가.
  - ③ 2막의 물건이 돈 쓸 곳으로 느껴지는가 — 아래 ⑤.
  - ④ 디아만테의 예비 동작 · 버릇이 관찰로 풀리는가 — 박자 맞추기가 되지 않는가(원칙 4). 위 "판 S-L-4의 덧물음 — 디아만테의 합 세기"의 (가)~(자)가 여기에 붙는다.
  - ⑤ 가게(108): (ㄱ) 가게 건물(값 P — 다듬은 값)이 모을 목표로 느껴지는가, 닿지 않는 벽으로 느껴지는가 (ㄴ) `-Day 79`의 폐점에 새로 들어온 물건(셋 / 둘 — 위 저장 줄)이 "새로 들어왔다"로 읽히는가, 그리고 견습 숙소가 둘째를 들인 뒤에야 열리는 것이 읽히는가(잠긴 글로 까닭이 보이는가) (ㄷ) 판 기록지를 꽃과 함께 밤마다 사는 것이 귀찮은가(L-4와 함께 — 089-2 토글) (ㄹ) 둘째 견습 뒤 장부의 "그중 견습이 맡은 일 — …"이 셋을 맡는 날에도 읽히는가(L-7) (ㅁ) 117일차 저장에서 무엇을 먼저 사고 싶었는가.
- **앞 계획의 덧물음**(그 절을 그대로 붙인다): 104 (가)~(자) · 105 (차) (카) · 106 (타) (파) (하) · 107 (거) (너) (더) — 위 "판 S-L-4의 덧물음 — 디아만테의 합 세기" 절의 줄. 날: (파) 100 · (더) 98 · 116 · (타) 124 · (너) 125 · (거) 130 — 98 · 108 저장에서 이어 치른다.
- **답의 갈래**: ⑤(ㄱ) "벽" → 가게 건물 값을 내리거나(작은 고침 — 결정 7110, A2가 깨지면 계획으로) 3막으로 옮김(3막 로드맵 124에 넘김) / (ㄷ) "귀찮다" → BACKLOG 089-2 토글을 연다(계획) / (ㄹ) "안 읽힘" → `closing.gd`의 견습 상수 한 줄(L-7) / ①② → 113(중간 점검)의 몫 / ④ → 104의 덧물음 절의 갈래 그대로.

## 규칙 갈래에 알릴 파일

| 파일 | 이 계획의 고침 | 규칙 갈래 R10b와 |
|---|---|---|
| `scripts/economy/day_state.gd` · `settlement.gd` · `reputation_rules.gd` · `economy_rules.gd` · `upgrade_data.gd` · `scripts/commission/*` · `scripts/duel/*` · `data/duel_rules*` · `data/economy_rules.tres` | **0줄** | 겹침 없음 |
| `scripts/economy/closing.gd` | 0줄이 기본. 셋을 맡은 장부가 넘칠 때만 `_build_book`의 견습 꼬리(241~244행) 갈래 하나(2882) | R10b가 이 파일을 고쳤으면 그 함수만 견줌 |
| `data/upgrades/` 새 넷 · `data/upgrade_catalog.tres` | 2막 물건 넷 · 차례(교본이 끝 그대로) | 물건을 더하는 계획이면 탭 줄 수(장비 · 가게 5 — 꽉 참) |
| `tests/shop_tests.gd` | T444 고침(`apprentice_wage` 풀림 — 내림만 · 바닥 1), T461 · T462 | 새 줄은 목록 끝 |
| `tests/ward_tests.gd` T310 · `tests/day_tests.gd` T34 · `tests/apprentice_tests.gd` T447 | 목록 수 13 → 17 · 표 · 견습 갈래 넷 | 물건을 더하면 같은 자리 |
| `tests/ui_shots.gd` | 새 장 셋 · `_book_lines` 조건 | 새 장은 목록 끝 |
| `tests/run_ui_shots.ps1` | `$shopRules`의 버튼 수 13 → 17(six 14 → 18) · `minOff` +4(done 12 → 16) · 새 장 둘의 규칙 · 244행 책 판 목록에 `closing-result-apprentice-pair`(2j) | 물건을 더하면 같은 자리의 수 |
| `tests/story_walk.gd` · `story_walk_main.gd` · `run_story_walk.ps1` | `-Shop daily:<id>`(39행 `ValidatePattern`) · `walkshopact` · `walkapp2` · 새 `_act_end_day_of` | 기존 줄 칸 0 변경 · `_end_day_of` 그대로 |
| `tests/story_save.gd` · `story_save_main.gd` · `tools/play-story-ch1.ps1` | 저장 날 98 · 108 · 117 | — |
| `tests/run_tests.gd` · `tests/impact.psd1` · `tests/verify.ps1` | 고치지 않음(새 테스트 파일 0) | — |

## 위험

- **R1 셋째 자리가 잘 안 찬다**(E3'): 늘 해냄의 줄 밖 되풀이 손님이 하루 둘 남짓이면 둘째 견습은 약한 물건이다. 다듬지 않고 보고 · 판 S-L-4 ⑤ · BACKLOG(대안: 둘째 견습을 `apprentice_skill` 쪽으로 — 수련과 겹침, 또는 3막에서 손님 수 물건과 함께).
- **R2 가게 건물이 벽**: 3막까지 가는 값이라 2막 안에서는 "못 사는 물건"으로만 보일 수 있다 — S-L-4 ⑤(ㄱ)의 답 갈래.
- **R3 2막 걷기의 8~11장은 시험용**: 2막 끝 날 · 수입이 실제 장과 다를 수 있다. 123(2막 점검)이 실제 장으로 A2를 다시 본다 — BACKLOG 108-1.
- **R4 탭이 찼다**: 장비 · 가게 5, 견습 4 — 3막 물건은 훈련 · 견습 탭이나 탭 나눔(089 R5). BACKLOG 108-2.
- **R5 셋을 맡은 장부의 넘침**: 2882의 갈래로 받는다(이 계획 안).
- **R6 1막 가게 장이 달라짐**: 잠긴 줄 넷이 1막 가게에 선다(1274 — 목록 전부가 줄). 잠긴 글이 2막을 미리 알리는 맛인지 S-L-4가 함께 본다.

## 메인이 대신 고른 것(보고서 4번에 남김)

1. 물건 넷의 고름 · 갈래 · 효과(2880) — 증인석 의자는 뺌, 견습 둘째는 일 +1.
2. 2막의 문은 `story.act.2` 하나(2881) — 그 폐점에 기록지 · 건물, 수련을 가졌으면 둘째 견습이 들어오고 숙소는 둘째 뒤에.
3. 품삯 물건을 위한 T444 고침 — 내림만 · 바닥 1, 몫의 비율은 그대로 막음(2882).
4. 되풀이해 쓰는 곳 = 판 기록지(기본 보수 +20% · 15, 하루치 · 장비)(2883).
5. "다 사지 못함"의 손잡이 = 가게 건물(임대료 −50), 값은 V0로(2884).
6. 장부 견습 글 그대로(L-7 — 답 없음), 넘칠 때만 꼬리 줄임(2882).
7. 판 S-L-4의 저장 날 98 · 108 · 117(2888).
8. 값 다듬기의 차례와 띠(2886 · 2887).
