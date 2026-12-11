# 089 — 돈 쓸 곳: 가게 물건 여섯 · 하루치 물건 · 갈래 탭 · 사는 손 걷기

- 계획 번호 089, 버전 **v2**(2026-12-11 — 1회차 검토의 차단 D1 · T1~T4 반영)
- 단계: 1~6단계 끝, 진행 중 ① 메인 스토리(로드맵 `docs/plans/091-long-run-roadmap.md` 2178 · 413행, 074 `docs/plans/074-story-expansion-roadmap.md` 2025 · 396행의 089 줄). 단계를 넘지 않는다.
- 번호: 결정 **2666~2676**, 새 테스트 id **T443 · T444 · T445**(088c가 남긴 T443부터)
- 작업 나무 `C:\godot\bravi-096e2`, 가지 `story-089`(바탕 `story-088` 9e67da4 — 믿는 바탕은 트리 `1ec8d37`의 `-Full` OK, 테스트 413). 차례표 이름 `story-096e2`. 걷기 바탕 `C:\godot\bravi-088-gold\c3\walk.txt`(다시 돌리지 않음), 이 계획의 산출 폴더 `C:\godot\bravi-089-gold\`(나무 밖)
- 검토: **두 검토**(경제 · 하루 규칙 — 074 396행. v2부터 판정에 닿는 물건은 없다 — 2670)

## 검토 대응(v2 — 1회차)

- **D1**(패리 수련은 교본을 가진 손에게 효과 0) — 받음. `parry_drill`을 빼고 판정에 안 닿는 훈련 물건 **`master_lessons` 사범의 지도**(ECONOMY `base_bonus_percent` +5 · 600)로 바꿨다(메인이 대신 고름). 까닭과 손셈은 **2670**(DuelRules의 숫자 손잡이 아홉을 하나씩 — 남는 것이 없다), 표는 **2666**, 기준 B의 다듬기 대상은 **2675**. 판정 물건이 없으니 V3 · `-Upgrades`(2673 · 4c)는 뺐다 — 통과 조건 ③의 "판정에 안 닿는 훈련 물건으로 바꾼다 — V3 없음" 길. 415는 그대로(빈틈 확률을 움직이는 이름은 교본 하나 — T444 ①에 `opening_chance_floor` · `opening_day_scale`도 막힌 채). 고친 절: 목표 4 · 2666 · 2670 · 2673 · 2675 · 3a · 3d · C4 · C5 · 확인 · 알릴 말 · R2. 비차단 제안(S-L-2의 "꽃을 매일 사는 것이 귀찮은가" · BACKLOG의 "계속 들인다" 토글)은 **사용자 결정** · **C5**에 받았다.
- **T1**(C3 뒤 실제 목록의 수 · 뜻을 박은 단언) — 받음. **3d**를 파일 · 행마다 다시 썼다(`ward_tests.gd` T310 196 · 201 · 202~212 · 214~223, `_check_closing_screens` 568 · 608, T313 620 · 627 · 664 · 669 · 673, T314 704, `closing_tests.gd` T318 593 · T319 614~617 · 627 · 646 · 687~699). `ward`는 첫 일치(`ward_tests._ward()` 132~137행은 이미 첫 일치 — 그대로)나 id `injury_ward`로. 결정 1240(옛 넷의 값 · 효과 그대로) · 1241(붕대는 둘째 · 교본은 끝)과는 어긋나지 않는다(옛 값을 안 바꾸고 차례가 `medicine_box, injury_ward, …, fencing_manual`). 덧붙여 C2에서 깨지는 줄 하나를 더 찾았다 — `ward_tests.gd` 577~583행(버튼 차례 == 목록 차례)은 탭의 VBox가 갈래마다 나뉘면 트리 차례가 갈래 차례가 되어 C2부터 어긋난다 → **2e**에 넣었다.
- **T2**(스모크) — 받음. **2h**(C2: `day_smoke.gd` 916 · 925행 앞에 그 물건의 탭을 연다)와 **3g**(C3: 854~856 · 860행의 `cheapest` · `front_shop`이 하루치를 건너뜀)를 더했고, **확인**에 "C2 · C3 뒤 smoke OK"를 적었다.
- **T3**(V3의 교본 덤 두 번) — 그 절을 뺐다(D1의 답으로 판정 물건이 없어 V3 · `-Upgrades` · 4c가 없다). `tests/duel_stats.gd` · `run_duel_stats.ps1`은 이 계획이 고치지 않는다.
- **T4**(알릴 파일 표) — 받음. **규칙 갈래에 알릴 파일** 표에 `tests/run_tests.gd` · `tests/impact.psd1` · `tests/ui_shots.gd` · `scripts/ui/help_book.gd` · `tests/story_walk*.gd` · `run_story_walk.ps1` · `tests/day_smoke.gd`를 넣고 "새 테스트 줄은 목록 끝에", `verify.ps1` · `score_script_tests.gd` · `duel_stats.gd`는 "고치지 않음"으로 적었다. **3f**에 `hand-upgrades` 줄. 비차단(확인 절의 Full)도 받아 **확인**을 `workflow.md` 31행 ①(등록 줄 · `TestChunks` · `Rules`만 달라진 diff는 좁게)에 맞췄다.

## 사용자 결정

단계를 넘는 것은 없다. 값 · 물건의 고름은 모두 **메인이 대신 고름**(2666 · 2675)이고 보고서 4번에 남긴다. 1막 끝 판 S-L-2(091 370행 — 평판 · 돈 · 되풀이 단계)가 열리면 사용자가 그 저장으로 값의 느낌을 본다 — 답이 오면 `data/upgrades/`의 값만 고치는 작은 고침(계획 없이 — 결정 7110의 꼴)으로 받는다. S-L-2의 물음에 한 줄 더: **"응접실 꽃을 밤마다 사는 것이 귀찮은가"** — 귀찮다는 답이면 BACKLOG에 미리 적어 둔 "하루치 '계속 들인다' 토글(돈이 모자라는 밤엔 저절로 끊김)"을 작은 고침으로 연다(저장 꼴이 바뀌면 계획으로). 판정에 닿는 훈련 물건이 이번에 없다는 것(2670)도 S-L-2의 보고에 한 줄 — 원하면 DuelRules에 새 값이 생길 때 다시.

## 근거

- 074 2025(345~348행): 결정 47의 틀(물건 하나 = 숫자 하나)에 4갈래마다 하나~둘 · 여섯 안팎, **새 판정 칸 0**(훈련은 이미 있는 규칙의 값 하나만), **되풀이해 쓰는 곳 하나 이상**, 값은 걷기의 `walkmoney`로. 396행: 완료 확인 — 물건을 사는 손을 걷기에 하나 더, 판정이 걸리는 물건의 봇 판 있음 · 없음, 손님 · 팁을 올리는 되풀이 물건은 `walkratio` 있음 · 없음. 71행(완료 기준 10): 늘 해냄 손이 다 사지 못하고 · 반반 손도 30일차 안에 새 물건 하나 · 하루 결투 셋 그대로. 440 · 442행(R15 · R17).
- 091 2178(333~339행): 완료 기준 10의 "엔딩까지"를 **"1막 끝까지 다 사지 못함"**으로 읽는다. 막 로드맵이 막마다 물건 2~3과 되풀이해 쓰는 곳 하나를 더한다 → 089의 틀(탭 · 막을 속성 목록)이 그 몫을 받을 수 있어야 한다. 견습(090)은 2막의 장치 — **089 범위 밖**(견습 갈래 탭은 090이 연다).
- 걷기 바탕 `walkmoney`(c3, 실제 일정 · 손은 사지 않음 · **밑천 999로 걷는다** — `story_walk.gd` 276행): always 7일 2058 · 28일 5420 · 56일 9703 · 63일 10849 · 98일 16071(하루 순이익 약 150~160), half 7일 1339 · 28일 2203 · 56일 3316 · 98일 5049(약 40), fail은 하루 −60(임대료). 실제 새 가게의 밑천은 100(`economy_rules.tres` `starting_money`) — 밑천 100으로 옮기면 always 28일 ≈ 4,520 · 66일 ≈ 10,450, half 30일 ≈ 1,380. 걷기의 점수: always 100 · half 90(번갈아 0) — `story_walk.gd` 35~36행.
- 지금의 틀: `UpgradeData`(`scripts/economy/upgrade_data.gd` — 대상 ECONOMY/DUEL의 숫자 속성 하나에 양을 더함, `unlock_flag` · `lock_note`), `UpgradeCatalog`(배열 차례가 가게의 차례), `DayState`(`owned` = id 목록, `effective_rules()` · `effective_duel_rules()`, 사기는 CLOSING에서만, 저장 `{"version":1, day, money, owned, reputation, dice_seed, flags}`). 물건 다섯 합 350(상비약 30 · 응접실 의자 60 · 누빈 조끼 90 · 검술 교본 120 · 붕대와 부목 50 — 붕대는 `event.injury_duel_lost`로 잠김).
- 가게 화면(`scripts/economy/closing.gd`): `SHOP_RECT` 1216×500, 줄 하나 = 버튼 48 + 사이 10 → **판에 여섯 줄까지**(T317 ③이 판 높이를 본다). 물건 열하나는 안 들어간다 → 갈래 탭(2668). 살 것이 있는 날은 장부 쪽 앞 버튼이 "가게를 본다"(R03d 결정 1263 · 1273).
- 지킬 결정: **415**(빈틈을 올리는 물건 `opening_chance_bonus`는 검술 교본 하나 · 카탈로그의 끝 — `opening_chance_tests.gd` 364~372행이 지킴), 400(패리는 확률에 덤 — `parry_opening_bonus`는 다른 손잡이), 1260 · 1271 · 1274(잠긴 줄 · 잠긴 글의 금지어 "다치 · 부상 · 결투" · 목록 전부가 줄).
- 물건으로 움직이면 안 되는 수(코드로 확인): `tip_floor`는 정산의 "해냄"(`day_state.gd` 770행 — 평판 · `success_flags` · 장의 셈)을 정한다. `haggle_full_pay_score`는 카운터 글에 "100점"으로 박혀 있다(`scripts/commission/counter.gd` 54 · 55행 — 규칙 갈래의 파일). `duels_per_day`는 완료 기준 8. `opening_grace` · `closed_counter_grace`는 섣부른 공격의 판정뿐이라 플레이어 눈에 안 보인다.
- 판 R8 · R08g · R07(규칙 갈래 — 다른 세션): R08g는 `scripts/commission/`의 `DisarmCondition`. 이 계획은 `scripts/commission/`을 고치지 않는다(흥정 물건을 뺀 까닭 — 2666).

## 목표와 범위

이번 계획으로 확인할 결과:

1. 가게에 새 물건 여섯(오래 가는 다섯 + **하루치** 하나)이 서고, 갈래 탭(장비 · 훈련 · 가게)으로 한 탭에 여섯 줄 안에 든다.
2. **되풀이해 쓰는 곳**: 하루치 물건 "응접실 꽃"은 폐점에서 사면 다음 날 하루만 일하고 그날 폐점에 사라져 다시 살 수 있다 — 잘 해내는 날에는 남고 못 해내는 날에는 손해인 값이다(2672의 띠).
3. 걷기(사는 손): 늘 해냄 손이 **1막 끝(66일차 — `END_LIMITS` always)까지 열린 물건을 다 사지 못하고**, 반반 손이 **30일차 안에 새 물건 하나를 산다**. 걷기의 비율 · 장 · 빈 날 줄은 사는 손과 안 사는 손이 **같다**(물건이 하루의 줄을 바꾸지 않는다).
4. **판정에 닿는 새 물건은 없다**(2670 — DuelRules의 손잡이 아홉 가운데 물건이 움직여 뜻이 있는 것이 남지 않음). 새 물건 여섯은 모두 ECONOMY 대상이라 결투 판정 · 판 길이가 그대로이고, T444 ①이 DUEL 대상의 새 물건을 막는다(교본 · 조끼 둘만).
5. 저장 꼴 · 버전은 그대로(하루치는 `owned`에 든 채 저장된다 — 2667). 옛 저장이 그대로 읽힌다.

범위 밖: 견습 고용 · 견습 탭(090), 조건 협상 · 흥정 물건(규칙 갈래 — `counter.gd`의 "100점" 글), 새 판정 칸, 손님 수를 올리는 물건(하루의 줄 · 이야기 차례가 흔들린다 — 2666), 물건의 그림.

## 설계 결정

### 2666. 새 물건 여섯과 값 (메인이 대신 고름 — 값은 2675의 걷기로 한 번 다듬는다)

| id (`data/upgrades/`) | 이름 | 갈래 | 대상 · 속성 · 양 | 값 | 설명(한 줄) | 잠김 |
|---|---|---|---|---|---|---|
| `master_lessons` | 사범의 지도 | 훈련 | ECONOMY `base_bonus_percent` +5 | 600 | 솜씨가 알려져 기본 보수가 5% 늘어난다 | 없음 |
| `fall_drill` | 낙법 수련 | 훈련 | ECONOMY `injury_duel_wards` +1 | 400 | 다쳐도 하루에 한 번 더 그날 결투가 줄지 않는다 | `event.injury_duel_lost` · 글 "몸으로 배울 때가 오면 사범이 부른다" |
| `rent_deal` | 긴 임대 계약 | 가게 | ECONOMY `rent` −10 | 1500 | 임대료가 날마다 10 줄어든다 | 없음 |
| `signboard` | 금박 간판 | 가게 | ECONOMY `base_bonus_percent` +10 | 3500 | 기본 보수가 10% 늘어난다 | 없음 |
| `fine_rapier` | 명장의 칼 | 장비 | ECONOMY `tip_bonus_percent` +20 | 8500 | 손님이 칼을 보고 팁을 20% 더 얹는다 | 없음 |
| `parlor_flowers` | 응접실 꽃 | 가게 | ECONOMY `tip_bonus_percent` +40 · **하루치** | 15 | 내일 하루 팁이 40% 늘어난다 — 날마다 새로 산다 | 없음 |

- 까닭: ① **사다리** — 600(반반 손이 2주쯤에 닿음) · 1500 · 3500 · 8500(늘 해냄 손의 1막 뒤 목표). 옛 다섯(합 350)은 첫 주에 끝난다. ② **판정에 닿는 새 물건은 없다**(v2 — D1, 2670) — 훈련 갈래의 "이미 있는 규칙의 값 하나"(074 346행)는 낙법(`injury_duel_wards`)과 사범의 지도(`base_bonus_percent` — 간판과 같은 속성, 양이 작고 값이 싸서 반반 손의 첫 새 물건 자리)로 채운다. 사범의 지도는 정산의 기본 보수 줄에 바로 보인다(2670의 손셈). 415의 손잡이(`opening_chance_bonus`)는 건드리지 않는다(교본 하나 그대로). ③ **낙법 수련은 074가 예로 든 "막이"** — 붕대와 부목과 같은 표시로 열린다(다친 적 없는 가게에 미리 서면 R03c의 "필요해지면 들어온다"가 깨진다). 둘 다 가지면 하루 두 번까지 결투가 줄지 않는다 — 치료비 · 평판은 그대로라 부상의 무게는 남는다. ④ **명장의 칼 · 금박 간판은 돈으로 보이는 위세** — 판정을 건드리면 415 · 조끼(져 주기가 길어짐)와 겹친다. 정산의 숫자로 바로 보인다. ⑤ 흥정 물건(`haggle_full_pay_score`)은 카운터 글이 "100점"을 박고 있어(규칙 갈래 파일) 뺐다. 손님 수 물건은 `TaleLine`의 줄 · 이야기 차례(`walkgap` · 띠)를 흔들어 뺐다.
- 갈래: 옛 `medicine_box` · `injury_ward`의 `branch`를 2(가게) → **0(장비)**로 옮긴다(화면의 탭 말고는 읽는 곳이 없다 — Grep `\.branch`로 C3에서 확인). 탭마다 장비 4(상비약 · 붕대 · 조끼 · 명장의 칼) · 훈련 3(낙법 · 사범의 지도 · 교본) · 가게 4(의자 · 꽃 · 임대 · 간판).
- 카탈로그 차례(`data/upgrade_catalog.tres`): `medicine_box, injury_ward, padded_vest, fine_rapier, fall_drill, master_lessons, parlor_chair, parlor_flowers, rent_deal, signboard, fencing_manual` — **교본이 끝**(415). 탭 안의 줄은 이 차례를 따른다(화면의 `Buy_*` 트리 차례는 갈래 탭 차례 → 그 안의 목록 차례 — 2e).
- 버튼 글 폭: 이름을 다섯 · 여섯 글자로 둔 것은 "이름 — 값 8500 · 새로 들어왔다"가 `BUY_BUTTON_WIDTH` 500에 들게 하려는 것(T317 ①). 넘으면 이름을 줄이고 버튼을 넓히지 않는다.

### 2667. 하루치 물건 — `owned`에 든 채 저장, 폐점에 들어설 때 빠짐

- `UpgradeData`에 `@export var daily := false`. 참이면: 폐점에서 사면 `owned`에 들고(효과는 다음 날 — 지금의 "효과는 내일부터" 그대로), **다음 폐점에 들어설 때(`_enter_closing`의 끝, 요약을 다 지은 뒤 · `phase = CLOSING` 앞) `owned`에서 빠진다** → 그 폐점의 가게에서 다시 살 수 있다.
- 저장: 꼴 · `SAVE_VERSION`(1) 그대로. 폐점 뒤 저장의 `owned`에는 오늘 밤 산 하루치만, 아침 저장(`saved_state`의 COUNTER · index 0)에는 오늘 일하는 하루치가 든다 — `restore`가 `owned`를 그대로 읽으므로 이어 하기가 맞다. 새 열쇠가 없어 옛 저장은 지금과 똑같이 읽히고, 저장 크기는 `owned`가 목록 수(11)를 넘지 않는다.
- 손님 없이 곧바로 폐점하는 날(`_begin_day` 864행 — 실제 일정에는 없다)은 하루치가 쓰이지 않고 빠진다 — 받아들인다(T443 ⑦이 글자로 지킨다).
- 하루치는 ECONOMY 대상만, 값은 그날 임대료(`rent`) 이하(T444 — 한 번에 큰돈이 되는 하루치를 막는다).
- 되돌리기: 쉽다(필드 하나 · 함수 하나 · `.tres` 하나).

### 2668. 가게의 갈래 탭

- 가게 판의 머리 줄(`head` HBox — "살 것 — 효과는 내일부터" · 탭 · 소지금)에 탭 버튼 `ShopTab_<key>`(키 `gear` · `training` · `interior` · `apprentice`, 글 "장비" · "훈련" · "가게" · "견습")를 **목록에 물건이 있는 갈래만**, 갈래 enum 차례로 세운다. 갈래가 하나뿐인 목록(테스트의 사본 목록 — `_item`의 기본 갈래 INTERIOR)이면 탭 줄을 세우지 않는다 → 사본 목록 테스트는 글자 그대로 돈다.
- 줄은 갈래마다 VBox `ShopRows_<key>`(사이 `SHOP_SEPARATION`)에 들고, 고른 탭의 VBox만 보인다. 갈래가 하나면 그 VBox 하나가 늘 보인다. 버튼 · 설명의 이름(`Buy_<id>` · `Desc_<id>`)과 글은 그대로.
- 한 탭의 줄 상한 `SHOP_TAB_ROWS := 6`(판 높이에서 나온 값 — T317 ③이 탭마다 본다). 실제 목록은 탭마다 **5줄 이하**(T444 — T317이 사본 한 줄을 더해 재는 자리를 남긴다). 막 로드맵이 물건을 더하다 넘치면 갈래를 고르거나 탭을 나눈다(위험 R5).
- 가게 쪽을 열 때(`show_page(SHOP)`) 탭 고르기: ① 오늘 열린 물건(`unlocked_today`)의 첫 물건이 든 탭 ② 이 폐점에서 이미 고른 탭이 있으면 그 탭 ③ 오래 가는 물건 가운데 살 수 있는 첫 물건의 탭 ④ 살 수 있는 첫 물건(하루치 포함)의 탭 ⑤ 첫 탭. 탭을 누르면 그 탭으로 바꾸고 `refresh_shop()`.
- 탭 버튼은 `toggle_mode` + `ButtonGroup`(눌린 꼴은 테마의 pressed). 소리는 기본 버튼 소리.

### 2669. 장부 쪽 앞 버튼은 하루치를 세지 않는다

- `DayState.has_buyable(include_daily := true)` — 거짓이면 하루치를 건너뛴다. `Closing._front_shop_text()`만 `has_buyable(false)`를 부른다. 그래서 하루치만 살 수 있는 밤은 앞 버튼이 "다음 날을 연다"이고 곁 버튼 "가게를 둘러본다"로 꽃을 산다 — R03d의 "살 것이 없는 날은 장부 쪽에서 바로 다음 날"이 날마다 한 번 더 누르기로 바뀌지 않는다.
- 가게 쪽 안내(`_hint_text`)는 지금처럼 `has_buyable()`(하루치 포함)을 쓴다. 하루치는 늘 "다 샀다"가 되지 않으므로 안내는 "살 것이 있다" · "소지금이 모자라" 가운데 하나다(꽃을 산 밤 · 나머지를 다 가진 날만 "다 샀다").

### 2670. 판정에 닿는 새 물건은 없다 · 415는 그대로 (v2 — D1, 메인이 대신 고름)

- **v1의 패리 수련은 죽은 물건이었다**(검토 D1의 손셈, 코드로 다시 확인): 상대 14명의 `opening_chance` 0.8, `opening_day_scale [1.0, 0.9, 0.8]`, `DuelRules.opening_chance_for`(`duel_rules.gd` 29~35행)는 `base × scale + opening_chance_bonus`를 1.0으로 자른다. 패리 판정은 `opponent_brain.gd` 222 · 238행 `roll < chance + parry_opening_bonus`. 교본(+0.15, 값 120 — 첫 주에 산다)을 가진 3일차 이후: 0.64 + 0.15 = 0.79, 패리 덤 0.25를 더해 **1.04 — 이미 늘 열린다**. 패리 수련 +0.10은 1.14로 상한 위만 늘린다(바꾸는 수 0). 교본이 없어도 0.89 → 0.99. 그래서 뺐다.
- **DuelRules의 숫자 손잡이 아홉**(`duel_rules.gd` 6~25행)을 하나씩: `time_limit`(원칙 1) · `stage_day` · `opening_grace` · `closed_counter_grace`(눈에 안 보임) — 2671이 막음. `opening_chance_bonus`(교본 하나 — 415) · `opening_chance_floor` · `opening_day_scale`(빈틈 확률을 다른 이름으로 올림 — 415의 뜻을 우회) — 막음. `parry_opening_bonus` — 위의 손셈으로 0. `player_posture_max` — 조끼(+1)가 이미 쓴다. 둘째 물건은 져 주기(`THROW_UNDETECTED`)를 한 번 더 길게 하고(2666 ④가 피한 겹침) 읽기 대신 버티기를 산다. **남는 손잡이가 없다** → 판정에 닿는 훈련 물건은 이 계획에서 넣지 않는다. 엉킴 · 런지 같은 값은 DuelRules에 없어(무기 · 상대 데이터 쪽) 물건으로 움직이려면 규칙 필드를 새로 내야 한다 — 이 계획의 "새 판정 칸 0"과 맞지 않아 BACKLOG(C5)로 미룬다.
- **대신 훈련 물건 `master_lessons` 사범의 지도**(ECONOMY `base_bonus_percent` +5, 600). 바꾸는 수(손셈 — `day_state.gd` 138행 `round_div(base_reward × (100 + base_bonus_percent), paid, 10000)`): 기본 보수 120 · 충족 100(paid 100) · 평판 덤 0 → **120 → 126**, 간판(+10)과 함께면 132 → 138. 늘 6% 안팎이 정산의 기본 보수 줄에 보인다(0이 아님). 원칙 1 · 4와 판정은 그대로(ECONOMY 대상).
- 되돌리기: 쉽다(`.tres` 하나 · 목록 한 줄 · T310 표 한 줄). 사용자가 판정 물건을 원하면 DuelRules에 새 값이 생기는 계획에서 다시 연다.
- 봇 판은 없다(2673). 074 396행의 "판정이 걸리는 물건의 봇 판"은 걸리는 물건이 없어 해당 없음 — 보고서에 그렇게 적는다.

### 2671. 물건이 움직이면 안 되는 속성 (T444)

- ECONOMY: `duels_per_day`(완료 기준 8) · `tip_floor`(해냄의 셈) · `full_pay_score` · `haggle_full_pay_score`(카운터 글) · `haggle_bonus_percent`(흥정은 규칙 갈래) · `tale_returns_per_day` · `tale_decline_wait_days`(이야기의 줄) · `starting_money` · `injury_duel_cost_by_day`.
- DUEL: `time_limit`(원칙 1) · `stage_day` · `opening_day_scale` · `opening_chance_floor` · `opening_grace` · `closed_counter_grace`(눈에 안 보이는 판정 손잡이). `opening_chance_bonus`는 `fencing_manual` 하나만(415).
- 막 로드맵(2178)이 물건을 더할 때도 T444가 지킨다. 목록을 늘리는 것은 그 계획의 결정으로.

### 2672. 걷기의 사는 손 `-Shop` 과 기준

- `run_story_walk.ps1 -Shop lasting|daily`(없으면 지금 줄 그대로 · 골든 그대로). 있으면 그 실행의 모든 점수 손이: 밑천을 `economy.starting_money`(100)로 시작하고, 저장의 `owned`를 다음 아침에 넘기고(지금은 날마다 `[]`), 폐점에서 정책대로 산다.
  - `lasting`: 열린 오래 가는 물건 가운데 살 수 있는 **가장 싼 것부터**(같은 값이면 목록 차례) 살 수 있는 만큼 되풀이. 하루치는 사지 않는다 — 다 사지 못함(기준 A)을 가장 엄하게 본다.
  - `daily`: 하루치만 밤마다 살 수 있으면 산다. 오래 가는 물건은 사지 않는다 — 하루치 하나의 값을 따로 본다.
- 새 줄(점수 손 · `-Shop`일 때만): `walkbuy,<손>,<날>,<id>,<값>,<산 뒤 소지금>`(오래 가는 물건만) · `walkshop,<손>,<날>,<소지금>,<가진 오래 가는 수>,<열린 오래 가는 수>,<하루치를 산 밤 누계>`(7일마다 + 66일차) · `walkshopend,<손>,<정책>,<열린 것을 다 산 날|->,<66일차 폐점 뒤 못 산 열린 것 수>,<그 값 합>,<089 새 물건을 처음 산 날|->,<잠긴 채 끝난 수>`. "089 새 물건"은 걷기 도구의 상수 `OLD_SHOP_IDS`(옛 다섯) 밖의 id.
- `-Shop`은 `-WriteGolden` · `-CheckGolden` · `-Old14` · 기록 손과 함께 쓰지 않는다(러너가 막는다). 줄 머리에 `INFO,shop,<정책>`.
- 기준(재기 전에 정함):
  - **A**(1막 끝): `-Shop lasting`의 always — `walkshopend`의 "열린 것을 다 산 날"이 `-`이거나 **75 이상**(66 + 걷기가 흥정을 안 하는 몫의 여유 9일), "66일차 못 산 수" ≥ 1.
  - **B**(반반): `-Shop lasting`의 half · halfb — "089 새 물건을 처음 산 날" ≤ **30**.
  - **C**(하루치의 값): `-Shop daily`의 98일차 `walkmoney`와 안 사는 실행의 98일차 `walkmoney − 899`(밑천 차)의 차를 98로 나눈 하루 몫 — always **+3 ~ +15**, half · halfb **−10 ~ +3**(잘 해내는 손에만 남는 값).
  - **D**(줄이 같다): 같은 손에서 `-Shop lasting` · `-Shop daily` 실행의 `walk,` 줄의 소지금 칸을 뺀 나머지 · `walkchap` · `band` · `bandend` · `walkratio` · `walkgap` · `walkqueue` · `walkknot` · `walkfoe` 줄이 안 사는 실행과 **글자까지 같다**. 074 396행의 "`walkratio` 있음 · 없음 견줌"이 이것이다(팁 · 기본 보수 · 임대료만 움직여 손님 수 · 차례가 그대로여야 한다).

### 2673. 봇 판 없음 (v2 — D1 · T3)

- 새 물건이 결투 규칙을 움직이지 않으므로(2670) `-Upgrades` 도구 · V3를 만들지 않는다. 결투 판의 DUEL 규칙은 089 앞과 같다(조끼 · 교본 — T444 ①이 DUEL 대상을 이 둘로 묶는다). `tests/duel_stats.gd` · `run_duel_stats.ps1`은 고치지 않는다.
- 뒤에 판정 물건이 생겨 `-Upgrades`를 만들면 검토 T3의 덫을 지킨다: `opening_chance_bonus`는 한 곳에만 든다(`-Opening`이 날 숫자이면 `bonus_rules`에만, 판 규칙은 기본 값으로 되돌림 — `duel_stats.gd` 267행 주석 · 결정 420). C5가 BACKLOG의 판정 물건 줄에 이 한 줄을 붙인다.

### 2674. 견습 갈래는 090

- 089는 세 갈래(장비 · 훈련 · 가게)만 채운다. `Branch.APPRENTICE` 탭은 090이 첫 물건(견습 고용)을 넣을 때 저절로 선다(2668 — 물건이 있는 갈래만 탭).

### 2675. 값을 다듬는 차례 (메인이 대신 고름 — 한 번만)

- V2의 걷기에서: A가 안 서면 `fine_rapier`의 값을 500씩 올려 A가 설 때까지 다시 걷는다(그 실행만). B가 안 서면 `master_lessons`를 100씩 내린다(400 아래로는 내리지 않고 — 그때는 보고). B를 통과시킨 물건이 무엇인지(`walkbuy`의 첫 089 새 물건 — 낙법이 열린 손이면 낙법 400일 수 있다)를 보고서에 적는다. 둘 다 효과가 보이는 물건이다(2670). C가 띠 밖이면 `parlor_flowers`의 값을 5씩(10 ~ 25 안), 그래도 밖이면 양을 10씩(30 ~ 50 안) 옮긴다.
- 다듬은 값은 2666 표 · 규칙 문서 · 보고서에 옮긴다.

### 2676. 규칙 갈래에 알림

- 아래 "규칙 갈래에 알릴 파일" 절을 커밋 C5의 보고서와 `docs/HANDOFF_BOARDS.md` S-K-4 줄에 옮긴다. BACKLOG R01-5에 "089 끝: 훈련(낙법 · 사범의 지도 — 판정 물건 없음, 2670) · 가게 물건 · 하루치 — 조건 협상 · 흥정 물건은 규칙 갈래" 한 줄.

## 작업 목록

구현은 implementer(Sonnet). Edit로만 고치고 고친 뒤 다시 읽지 않는다. 세션 폴더 밖의 나무라 고칠 범위를 먼저 한 번 Read한다. 범위 밖은 고치지 않고 보고만. 커밋은 메인.

### C1 — 하루치의 틀 (코드 · 테스트, 데이터 0)

| # | 대상 | 할 일 | 완료 확인 |
|---|---|---|---|
| 1a | `scripts/economy/upgrade_data.gd` 24~27행 뒤 | `@export var daily := false` + 한 줄 주석(2667 — "산 다음 날 하루만 일하고 다음 폐점에 들어설 때 가진 것에서 빠진다") | T443 ⑧ |
| 1b | `scripts/economy/day_state.gd` `has_buyable()` 517~524행 | `has_buyable(include_daily := true)` — 거짓이면 `upgrade.daily`를 건너뜀 | T443 ① |
| 1c | 같은 파일 `buy()` 819~825행 뒤 | 새 `func _expire_daily() -> void`: `owned`에서 목록의 하루치 id를 뺀다(차례 유지, 목록에 없는 id는 건드리지 않음) | T443 ③ |
| 1d | 같은 파일 `_enter_closing()` 882~928행 | 928행 `phase = Phase.CLOSING` 바로 앞에서 `_expire_daily()`. 머리 주석 13행에 "하루치는 owned에 든 채 저장된다(2667)" 한 줄 | T443 ③ · ⑦ |
| 1e | 새 `tests/shop_tests.gd` + `tests/run_tests.gd` `TEST_FILES`(목록 끝에 한 줄) + `tests/impact.psd1` `TestChunks`(`C` 줄의 끝, `'fourteenth_opponent_tests'` 뒤 — 규칙 갈래와 합칠 때 끝끼리만 겹치게) | **T443** 하루치: 사본 목록(하루치 D — ECONOMY `tip_bonus_percent` +40 · 값 15, 오래 가는 L — 값 큼)과 `day_tests`의 고정 하루 꼴로 ① 폐점에서 D만 살 수 있을 때 `has_buyable()` 참 · `has_buyable(false)` 거짓 ② D를 산 뒤 `saved_state().owned == ["d"]`, JSON 왕복 → 새 `DayState.restore` → 2일차 `effective_rules().tip_bonus_percent == 40`, 그 아침의 `saved_state().owned`에 "d" ③ 2일차를 폐점까지 — 팁이 1.4배(고정 수로 손셈), 폐점에서 `owns(D)` 거짓 · `can_buy(D)` 참 · 저장의 `owned`에 "d" 없음 ④ 사지 않고 3일차 — 덧붙임 0 ⑤ L은 날을 넘어 남음 ⑥ 옛 저장(옛 다섯 id 꼴 · 하루치 없음)이 읽히고 `saved_state()`의 열쇠 집합이 지금의 일곱 그대로 ⑦ 손님 없는 하루 — `_begin_day`가 곧바로 폐점하면 D가 빠짐 ⑧ `UpgradeData.new().daily == false` | check.ps1의 테스트 줄 T443 OK |

### C2 — 가게 탭 (화면 · 테스트 · 찍기)

| # | 대상 | 할 일 | 완료 확인 |
|---|---|---|---|
| 2a | `scripts/economy/closing.gd` 상수 9~43행 | `SHOP_TAB_ROWS := 6`, 갈래 → [키, 글] 표 `BRANCH_TABS`(2668) | T445 |
| 2b | 같은 파일 `_build_shop()` 277~314행 | 머리 줄에 탭 HBox `ShopTabs`(갈래 둘 이상일 때만), 갈래마다 `ShopRows_<key>` VBox, 줄(row)은 그 VBox에. 탭 버튼 `ShopTab_<key>` — 누르면 `_select_tab(branch)` | T445 ① |
| 2c | 같은 파일 `show_page()` 317~326행 · 새 `_select_tab()` · `_tab_for_open()` | 2668의 탭 고르기 다섯 차례. 고른 탭만 보이게, 탭 버튼의 눌림을 맞춤 | T445 ② ③ |
| 2d | 같은 파일 `_front_shop_text()` 384~388행 | `day.has_buyable(false)`(2669) | T445 ④ |
| 2e | `tests/closing_tests.gd` T317(`t317_layout`, 430~500행 근처) · `tests/ward_tests.gd` `_check_closing_screens` 577~583행 | T317: ① 줄 부모 단언을 "같은 탭의 줄은 같은 부모"로 ③ 판 높이를 탭마다(탭을 하나씩 골라 `get_combined_minimum_size`) — 실제 목록 + 사본 한 줄(사본은 가장 긴 탭의 갈래로) · 머리 줄(탭 포함)의 최소 폭 ≤ 판 안쪽 폭. ward_tests 580~583: `want_names`를 "`Closing.BRANCH_TABS`의 갈래 차례마다 그 갈래의 물건을 목록 차례로"로 짓는다(탭의 VBox가 갈래마다 나뉘어 `find_children`의 트리 차례가 갈래 차례가 된다 — C2의 옛 다섯에서 이미 `vest, manual, medicine, ward, chair`). 뜻(목록 전부가 줄 · 탭 안은 목록 차례)은 그대로 | T317 · T312 OK |
| 2f | 같은 파일 새 **T445** | ① 실제 목록의 폐점: 탭 셋(`ShopTab_gear/training/interior`) · 글 · 갈래 하나인 사본 목록엔 `ShopTabs` 없음 ② 탭을 누르면 그 탭의 줄만 보임 · 다른 탭의 `Buy_*`는 `is_visible_in_tree()` 거짓 ③ 다친 날의 가게는 오늘 열린 첫 물건의 탭으로 열림 · 이 폐점에서 고른 탭은 장부 쪽에 갔다 와도 그대로 ④ 하루치만 살 수 있는 밤: 장부 쪽 앞 버튼이 `Proceed`, 곁 버튼 "가게를 둘러본다" ⑤ 하루치를 산 줄은 "— 샀다", 다음 폐점에 "— 값 15"로 돌아옴(C1의 틀 — 사본 목록) | T445 OK |
| 2g | `tests/ui_shots.gd` 121~124행 목록 · 1243~1378행 | 새 장 넷: `closing-shop-tab-gear` · `closing-shop-tab-training` · `closing-shop-tab-interior`(실제 목록 — 소지금 2000의 3일차) · `closing-result-daily-only`(하루치만 살 수 있는 밤의 장부 쪽 — C3 뒤에 실제 목록으로 찍힘, C2에서는 사본 목록). 옛 장의 글("물건 넷" · "다섯")은 C3에서 고친다. 표가 요구하면 `tests/impact.psd1`에 줄 | check.ps1 `ui` 장 수 +4, 표 검사 통과 |
| 2h | `tests/day_smoke.gd` `_drive_closing_buy_all` 2단(907~921행) · 3단(922~934행) | C2부터 실제 목록이 탭 셋으로 나뉘어 916 · 925행의 `_press_visible("Buy_<id>")`(727~729행 `_visible_button`이 `is_visible_in_tree`를 요구)가 다른 탭의 물건에서 실패한다. 새 작은 함수 `_open_tab_of(scene, upgrade)`: `scene.find_child("ShopTab_%s" % Closing.BRANCH_TABS[upgrade.branch][0])`가 있으면 `_press_visible`로 누른다(없으면 — 갈래 하나 — 아무것도 안 함). 916 · 925행 앞에서 부른다. 882~893행(버튼 수 · 잠긴 줄)과 898~904행(신호 발사)은 숨은 버튼도 `find_child` · `emit`으로 보므로 그대로 | check.ps1 `smoke` OK(C2 뒤) |

### C3 — 물건 여섯 (데이터 · 셈을 박은 테스트 · 도움말)

| # | 대상 | 할 일 | 완료 확인 |
|---|---|---|---|
| 3a | `data/upgrades/` 새 `.tres` 여섯 | 2666 표 그대로(꼴은 `fencing_manual.tres` · 잠김은 `injury_ward.tres`). `parlor_flowers`만 `daily = true` | T34 · T318 · T444 |
| 3b | `data/upgrades/medicine_box.tres` · `injury_ward.tres` | `branch = 0`(장비). 먼저 Grep `\.branch\b`(scripts · tests)로 갈래를 읽는 곳이 closing.gd뿐인지 확인 — 다른 곳이 있으면 고치지 말고 보고 | T444 ③ |
| 3c | `data/upgrade_catalog.tres` | 2666의 차례(교본이 끝), `ext_resource` 여섯 더함, `load_steps` 맞춤 | `opening_chance_tests` (415) OK |
| 3d | 셈을 박은 테스트(아래 **3d 표** — 줄마다 새 단언) | 표의 줄 전부. 기대를 바꾼 곳마다 "089 목록 수" 한 줄 주석은 달지 않는다(값이 목록에서 나오므로) | check.ps1 OK(테스트 줄 T34 · T310 · T312 · T313 · T314 · T318 · T319) |
| 3e | `scripts/ui/help_book.gd` 102~105행 | "가게" 절에 한 줄: "응접실 꽃 같은 하루치 물건은 산 다음 날 하루만 일한다 — 날마다 새로 산다" · "가게는 장비 · 훈련 · 가게 갈래로 나뉜다" 가운데 앞 줄 하나만(도움말 판 높이 테스트가 넘치면 보고) | 도움말 테스트 OK |
| 3f | `tests/shop_tests.gd` 새 **T444** · `tests/impact.psd1` `Rules` | 실제 목록: ① 2671의 막을 속성을 움직이는 물건 0 · `opening_chance_bonus`는 `fencing_manual` 하나 · DUEL 대상은 `padded_vest` · `fencing_manual` 둘뿐(2670 — 판정에 닿는 새 물건 0) ② 하루치는 ECONOMY 대상 · 값 ≤ `economy_rules.tres`의 `rent` ③ 갈래마다 줄 ≤ `Closing.SHOP_TAB_ROWS − 1` · 갈래는 장비 · 훈련 · 가게만(견습은 090) ④ `data/upgrades/`의 `.tres`와 목록이 하나씩 맞음 ⑤ `unlock_flag`가 있는 물건의 `lock_note`가 금지어(`closing_tests` `FORBIDDEN_WORDS`)를 안 씀 — T318이 이미 보면 ⑤는 빼고 T318에 맡긴다. ④가 `"%s/%s" % [UPGRADE_DIR, file]`처럼 `res://` 경로를 지으면 `tests/impact.psd1` `Rules`의 hand 줄 끝(55행 `hand-character-notes` 뒤)에 `@{ Name = 'hand-upgrades'; Glob = @('data/upgrades/*'); Tests = @('shop_tests'); Steps = @(); Ui = @(); Sim = $false }` 한 줄(`workflow.md` 33행 — 표 검사가 막는다) | T444 OK · 표 검사 통과 |
| 3g | `tests/day_smoke.gd` `_drive_closing_buy_all` 0단 854~860행 | `cheapest` · `front_shop`이 하루치를 건너뛴다(2669 — 앞 버튼은 하루치를 세지 않음): 854~856행 고리에서 `upgrade.daily`면 `continue`, 860행의 `not _shop.is_empty()`를 "하루치가 아닌 열린 물건이 있음"으로. 소지금 15~29의 날에 꽃만 살 수 있으면 앞 버튼은 `Proceed` + "가게를 둘러본다"(867행 갈래)가 맞다. 894~897행(1단 — 살 수 없는 버튼의 신호)은 하루치를 포함한 가장 싼 값이 맞으므로 그대로. 2~3단의 "전부 산다"는 꽃도 산다(653행 2일차 아침 `owned.size() == _shop.size()`는 꽃이 2일차 폐점에서야 빠지므로 그대로 선다) | check.ps1 `smoke` OK(C3 뒤) |

#### 3d 표 — 실제 목록의 수 · 뜻을 박은 단언 (v2 — T1, 행은 v2를 쓸 때 읽은 자리)

"목록 수" = `catalog.upgrades.size()`(11), "막는 물건" = `property == injury_duel_wards`인 물건(붕대 · 낙법), "표시로 잠긴 것" = `unlock_flag == event.injury_duel_lost`인 물건의 id를 목록 차례로(`[injury_ward, fall_drill]`), "잠김 없는 수" = `unlock_flag == ""`인 물건 수(9). 모두 목록에서 세고 숫자를 박지 않는다(T310의 값 표만 예외).

| 파일 · 행 | 지금 | 바꾼 단언 |
|---|---|---|
| `day_tests.gd` T34 605행 | `== 5` | `== 11`(파일 수와의 맞춤은 T444 ④ · T318이 본다) |
| `ward_tests.gd` T310 196행 | `size() == 5` | `size() == 11`(T310은 데이터 표의 테스트라 수를 박는다) |
| T310 197~212행 | 막는 물건 `found.size() == 1`, 그 하나에 대상 · 정수 양 · 값 · 경로 · 잠금 칸, 교본이 끝, 붕대가 둘째 | `found.size() == 2`, 그 둘 **각각**에 204~208행의 단언(대상 ECONOMY · 1 이상의 정수 양 · 값 · 이름 · 설명 · `data/upgrades/` · `unlock_flag == EVENT_FLAG`). 둘째 자리는 id `injury_ward`의 물건으로(`catalog.upgrades.find(<injury_ward>) == 1` — 결정 1241), 교본이 끝(210~211행 그대로 — 415 · 1241) |
| T310 213~223행 | 막는 물건이 아닌 것은 `want`의 넷 안("알려진 넷이 아님") · 값 · 양 | `want`를 아홉으로: `medicine_box [30, -10]` · `parlor_chair [60, 30]` · `padded_vest [90, 1]` · `fencing_manual [120, 0.15]`(옛 넷 그대로 — 결정 1240) · `master_lessons [600, 5]` · `rent_deal [1500, -10]` · `signboard [3500, 10]` · `fine_rapier [8500, 20]` · `parlor_flowers [15, 40]`, 글 "알려진 아홉이 아님". 잠금 칸 빔(219행) 그대로. 4d로 값이 바뀌면 이 표도 함께 |
| `_check_closing_screens` 568 · 569행 | `buttons.size() == 5`, 붕대 줄이 꺼진 잠긴 줄 | `buttons.size() == 목록 수`, 붕대 줄 단언 그대로(`_ward()` 132~137행은 첫 일치라 붕대) · 글 "목록 전부" |
| 같은 함수 608행 | `buttons.size() == 5` | `== 목록 수` |
| (577~583행 차례) | 목록 차례 | C2의 2e에서 이미 갈래 차례로 |
| T313 620 · 621행 | `shop_upgrades().size() == 4` | `== 잠김 없는 수` |
| T313 627 · 628행 | `shop_upgrades().size() == 5` · `unlocked_today() == [ward.id]` | `== 목록 수` · `unlocked_today() == 표시로 잠긴 것` |
| T313 664행 | 다 가진 규칙의 막는 수 `== int(ward.amount)` | `== 막는 물건의 양의 합`(목록에서 더함 — 지금 2) |
| T313 669행 | `injury_wards_left() == int(ward.amount)` · `owned.size() == 5` | `== 막는 물건의 양의 합` · `owned.size() == 목록 수`(아침이라 꽃도 가진 채) |
| T313 673 · 674행 | `shop_upgrades().size() == 4` | `== 잠김 없는 수` |
| T314 704행 | `unlocked_today() == [ward.id]` | `== 표시로 잠긴 것` |
| `closing_tests.gd` T318 593행 | `found == 5` | `found == 목록 수`(파일 수와 목록 수가 같음 — T444 ④와 같은 뜻) |
| T319 614~617행 | 막는 물건 가운데 **마지막**을 `ward`로(새 차례에서는 `fall_drill` — 훈련 탭이라 657행 `_press`가 117행 `is_visible_in_tree`에서 실패) | **첫 일치**에서 `break`(= `injury_ward`, 장비 탭 — 2668 ①이 오늘 열린 첫 물건의 탭을 연다) |
| T319 627행 | `buttons.size() == 5` | `== 목록 수` |
| T319 646행 | `unlocked_today() == [ward.id]` | `== 표시로 잠긴 것` |
| T319 687~699행 ⑤ | 다 가진 날: 버튼 전부 "샀다" · 꺼짐, 안내 `SHOP_HINT_DONE` | 꽃은 폐점에 들어설 때 빠지고(2667) 소지금 999라 다시 살 수 있다 → ⑤를 둘로: (가) 들어선 직후 — 장부 쪽 `Proceed` + "가게를 둘러본다"(695행 그대로 — 2669: 앞 버튼은 하루치를 세지 않음), 가게 쪽에서 **하루치를 뺀** 버튼 전부 "샀다" · 꺼짐, `Buy_parlor_flowers`는 "응접실 꽃 — 값 15"로 눌림(`daily`인 물건을 목록에서 찾아 그 이름 · 값으로), 안내 `SHOP_HINT`(살 것이 있다) (나) 그 꽃을 `_press`(2668 ④가 꽃의 탭을 열므로 보임)한 뒤 — 꽃 줄도 "샀다", 안내 `SHOP_HINT_DONE` |
| `ui_shots.gd` 장 설명 글 1340 · 1353 · 1378행 | "물건 넷" · "다섯" · "여섯" | 목록에 맞는 글(수를 박지 않는 꼴 — "물건 전부" 등) |

- 구현자는 이 표 밖에서 실제 목록의 수 · 뜻을 박은 단언을 더 찾으면(R6의 Grep) 고치지 말고 보고한다. 이 표 안의 줄은 고친다(v1의 "뜻이 바뀌면 멈춤"은 이 표의 줄에는 걸지 않는다 — 새 단언을 여기서 정했다).

### C4 — 걷기 도구와 값 재기

| # | 대상 | 할 일 | 완료 확인 |
|---|---|---|---|
| 4a | `tests/story_walk.gd` `_morning()` 130~131행 · `walk()` 263~351행 · `money_lines()` 1028~1034행 근처 | `_morning(..., owned_value := [])`, `walk(hand, days_total, errs, built = null, shop := "")` — `shop != ""`이면 밑천 `economy.starting_money`(276행), 아침에 `owned` 넘김(281행), `_play` 뒤 · `saved_state()` 앞(311행)에서 새 `static func _shop(day, policy) -> Array[Dictionary]`(2672 정책), 저장에서 `owned`를 다음 아침으로(320행 꼴). 줄 칸 `row["buys"]` · `row["owned_lasting"]` · `row["open_lasting"]` · `row["daily_nights"]`. 새 `static func shop_lines(hand, policy, rows) -> PackedStringArray`(2672의 세 줄), 상수 `OLD_SHOP_IDS`. `walk_line` · `digest_line`은 새 칸을 읽지 않는다(골든) | storygold · storygold100 SAME |
| 4b | `tests/story_walk_main.gd`(인자 읽는 곳 · 146~215행 손 고리) · `tests/run_story_walk.ps1` 27 · 68 · 76행 | `--shop=` 읽기 · 막는 짝(2672) · `INFO,shop,` · 손마다 `shop_lines` 찍기. ps1에 `[string]$Shop = ''` → `--shop=$Shop`, 거름 정규식에 `walkbuy|walkshop|walkshopend`. **ps1은 ASCII만**(1행 주석) | `-Shop lasting` 실행이 오류 0 |
| 4d | 값 다듬기(2675) | V2의 결과로 `data/upgrades/`의 `price` · `amount`만. 바뀌면 2666 표와 `ward_tests.gd` T310의 `want` 표(3d 표)를 같은 값으로. T443/T444의 손셈은 사본 목록이라 그대로 | V2 기준 · check.ps1 OK(T310) |

(v1의 4c — `duel_stats.gd`의 `-Upgrades` — 는 v2에서 뺐다. 2673)

### C5 — 문서 (메인)

- `docs/rules/day-and-reputation.md` 11 · 13 · 16행: 물건 열하나 · 갈래 탭 · 하루치(2667) · 앞 버튼(2669) · "아직 없는 것"에서 바뀐 것 없음.
- `docs/DECISIONS.md` 2666~2676, `docs/BACKLOG.md` R01-5 한 줄 · 미룬 것 — 그 가운데 둘(v2): ① "판정에 닿는 훈련 물건 — DuelRules에 물건이 움직일 만한 값이 남지 않음(2670: 패리 덤은 교본 손에게 상한 위 · 자세 칸은 조끼 · 나머지는 415 · 2671). 엉킴 · 런지 같은 값이 규칙 필드가 되는 계획에서 다시. `-Upgrades` 봇 도구를 만들 때는 교본 덤을 한 곳에만(2673)" ② "하루치 '계속 들인다' 토글 — S-L-2에서 꽃 사기가 귀찮다는 답이면(돈이 모자라는 밤엔 저절로 끊김)", `docs/HANDOFF_BOARDS.md` S-K-4 줄(089 끝 · 081 판의 (다) 물음에 답이 섰음) · 357행 근처 표에 사는 손 표, `docs/PROGRESS.md` 끝, 보고서 `docs/reports/089-shop-goods-and-daily-spend.md`(걷기 표 A~D · 다듬은 값 · "판정 물건 없음 — 074 396의 봇 판 해당 없음" 한 줄), `docs/plans/074` 396행의 089 줄 "끝", HANDOFF "다음은 090".

## 확인

- 커밋마다(C1 · C2 · C3 · C4 뒤): `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn story-096e2 -Budget 450` (전경, `PARTIAL`이면 같은 명령)
  - 기대: `CHECK: OK`. C1 뒤 테스트 414(T443), C2 뒤 415(T445) · `ui` 장 +4 · **`smoke` OK**(2h), C3 뒤 416(T444) · **`smoke` OK**(3g). `storygold` · `storygold100` SAME(C3 · C4 — 걷기는 물건을 사지 않으므로 골든이 안 바뀐다).
  - 고름(`tests/impact.psd1` · `workflow.md` 31행 ①): C1 · C2 · C3은 `scripts/*` · `data/upgrades/*` · `data/upgrade_catalog.tres`가 `FullFast`라 테스트 전부 · `smoke` · `ui`를 돈다. C1의 `run_tests.gd`(등록 줄만) · `impact.psd1`(`TestChunks`만)과 C3의 `impact.psd1`(`Rules` 한 줄만)은 좁은 고름 ①의 꼴이라 `Full`로 넓히지 않는다(요약의 `tool-diff:` 줄로 확인 — 꼴이 아니면 전부로 넓어지고 그대로 받는다). C4는 `tests/story_walk*.gd` · `run_story_walk.ps1`만(`golden-walk` 줄 — `storygold` · `storygold100`). v2에서 `duel_stats.gd`를 고치지 않으므로 통계 층(`Full`)은 C1~C4에서 돌지 않는다.
  - 계획 번호가 바뀌는 커밋 앞(C5 뒤): 같은 줄에 `-Full` — 이 계획의 유일한 전부 부름.
- **V1 찍기 장의 눈**(C2 · C3 뒤, 메인): 새 장 넷과 `closing-shop-ward` · `closing-shop-done`을 새 sonnet 하위 에이전트에게 — 볼 것: 탭 줄이 제목 · 소지금과 겹치지 않음, 고른 탭이 눌린 꼴로 구별됨, 줄 넷 안팎이 판 안, "새로 들어왔다"가 보이는 탭. 사용자에게는 `start`로만.
- **V2 걷기**(C4 뒤, verifier — 차례는 메인이 `wait_turn.ps1 -Name story-096e2`를 백그라운드로 받고 넘김, 출력은 `C:\godot\bravi-089-gold\v2\`에 UTF-8):
  1. `tests\run_story_walk.ps1 -SkipImport -Mode base -Days 100 -Hands always,half,halfb` → `base.txt`(안 사는 실행)
  2. 같은 줄 + `-Shop lasting` → `lasting.txt`
  3. 같은 줄 + `-Shop daily` → `daily.txt`
  - 보고할 것: `walkshopend` 줄 전부, `walkbuy` 줄 전부(always · half), 98일차 `walkmoney` 셋, 기준 A · B · C의 판정 줄, 기준 D — 1과 2 · 1과 3의 견줌(2672 D의 줄 머리만 골라, `walk,` 줄은 소지금 칸을 빼고) SAME|DIFF와 DIFF면 첫 다른 줄.
  - 기준이 안 서면 메인이 2675대로 값을 고치고 그 실행만 다시(한 번).
- V3(봇 판)는 v2에서 없다(2673 — 판정에 닿는 새 물건 0, T444 ①이 지킴).
- playtester는 부르지 않는다(탭 · 사기 · 하루치의 흐름은 T445 · T443이 누르기로 본다). 손맛(값이 즐거운가)은 사용자 — S-L-2.

## 규칙 갈래에 알릴 파일

규칙 갈래(다른 세션 — 지금 R08g `scripts/commission/disarm_condition.gd`의 `short_penalty`, 그 뒤 R07 점검)와 겹칠 수 있는 파일. 089는 `scripts/commission/`을 고치지 않는다.

| 파일 | 089가 고치는 것 | 겹침 |
|---|---|---|
| `scripts/economy/day_state.gd` | `has_buyable` 인자 · `_expire_daily` · `_enter_closing` 끝 한 줄 | R03 갈래의 파일 — 같은 함수를 고치면 합칠 때 손으로 |
| `scripts/economy/closing.gd` | 가게 판(`_build_shop` · `show_page` · `refresh_shop` 둘레 · `_front_shop_text`) | R03d의 파일 |
| `scripts/economy/upgrade_data.gd` · `data/upgrades/*` · `data/upgrade_catalog.tres` | `daily` 필드 · 물건 여섯 · 두 물건의 갈래 · 차례 | 규칙 갈래가 물건을 더하면 T444 · 탭 상한을 지킨다 |
| `tests/run_tests.gd` | `TEST_FILES` 끝에 `shop_tests` 한 줄 | **새 테스트 줄은 목록 끝에** — R08g가 `disarm_tests` 같은 줄을 더하면 끝끼리 겹친다(합칠 때 두 줄 다 남김) |
| `tests/impact.psd1` | `TestChunks` `C` 줄 끝에 `shop_tests` · `Rules` 끝에 `hand-upgrades` 한 줄(3f — 지으면) | 같음 — **새 줄은 끝에**. `Full` · `FullFast` 등 다른 키는 안 고침 |
| `tests/closing_tests.gd` · `tests/ward_tests.gd` · `tests/day_tests.gd`(T34) | 실제 목록의 수를 목록에서 셈 · T319 `ward`는 첫 일치 · ⑤ 둘로 · 버튼 차례는 갈래 차례(3d 표 · 2e) | R03 갈래의 테스트 |
| `tests/day_smoke.gd` | 사기 전에 탭을 엶(2h) · 앞 버튼 셈이 하루치를 건너뜀(3g) | 하루 스모크 — 규칙 갈래가 폐점 흐름을 고치면 같은 함수 |
| `tests/ui_shots.gd` | 새 장 넷(121~124행 목록 · 1243~1378행) · 옛 장의 설명 글 | 장 목록의 끝에 더함 — 규칙 갈래가 장을 더하면 끝끼리 |
| `scripts/ui/help_book.gd` | "가게" 절 한 줄(102~105행) | 도움말 — 규칙 갈래가 조건 · 덧조건 절을 고치면 다른 절 |
| `tests/story_walk.gd` · `tests/story_walk_main.gd` · `tests/run_story_walk.ps1` | `-Shop`(인자 끝에 더함) · 새 줄 셋 · `walk()`의 인자 끝 | 걷기 도구 — 규칙 갈래가 걷기에 손을 더하면 인자 끝끼리 |
| 고치지 않음 | `tests/verify.ps1` · `tests/score_script_tests.gd` · `tests/duel_stats.gd` · `tests/run_duel_stats.ps1`(v2 — `-Upgrades` 없음) | — |
| `docs/rules/day-and-reputation.md` | 가게 · 업그레이드 줄 | 규칙 문서 — 합칠 때 그 줄만 |
| `docs/BACKLOG.md` R01-5 | 089 끝 한 줄 | 나눔(훈련 · 견습은 074, 조건 협상은 규칙 갈래) 그대로 |

알릴 말: "결투 규칙 · 경제 규칙에 숫자 속성을 더하면 물건이 그것을 움직일 수 있다 — 막아야 하는 것은 T444의 목록(2671)에 더해 달라. 089의 새 물건은 모두 경제 규칙 대상이라 결투 판정은 그대로다(DUEL 대상은 조끼 · 교본 둘 — T444 ①). 덧: 교본을 가진 3일차 이후 패리는 늘 빈틈을 연다(0.64 + 0.15 + 0.25 = 1.04 — 089 2670) — 패리 덤 · 빈틈 확률을 다시 재는 규칙 계획에 참고. `run_tests.gd` · `impact.psd1`의 새 줄은 서로 목록 끝에."

## 위험

- **R1 탭이 새 물건을 숨긴다** — 다친 날 열린 붕대 · 낙법이 다른 탭에 있으면 못 본다. 2668의 탭 고르기 ①(오늘 열린 첫 물건의 탭)과 T445 ③.
- **R2 훈련 갈래가 결투 손맛을 안 바꾼다**(v2) — 판정 물건이 없어 훈련은 낙법(부상 막이) · 사범의 지도(돈) · 교본뿐이다. 받아들인다(2670 — 남는 손잡이가 없다). S-L-2의 보고에 한 줄, BACKLOG(C5 ①).
- **R3 하루치가 흐름을 늘린다** — 2669(앞 버튼은 하루치를 세지 않음). 반대로 꽃을 잊기 쉬움 — 받아들인다(되풀이 물건은 고를 것이지 의무가 아니다).
- **R4 걷기와 실제 플레이의 돈 차** — 걷기는 흥정 · 부상 · 져 주기 판의 감점이 없다. A의 75일 여유와 S-L-2의 사용자 판이 받는다.
- **R5 막마다 물건이 늘면 탭이 찬다**(2178 — 막마다 2~3) — 지금 4 · 3 · 4줄, 상한 6. 2막 로드맵이 갈래를 고를 때 T444 ③이 막는다.
- **R6 실제 목록의 수를 박은 테스트가 더 있다** — 3d 표는 Grep(`CATALOG_PATH` · `upgrades.size()` · `shop_upgrades().size()` · `unlocked_today() ==` · `WARD_PROPERTY` · `ward.amount` · `"Buy_`)과 그 행을 읽어 지은 것. 구현자가 C2 · C3에서 같은 Grep을 다시 돌려, 3d 표 · 2e · 2h · 3g 밖의 곳은 고치지 말고 보고한다. 숨은 버튼을 `emit`으로 누르는 곳(`audio_tests.gd` 1731행 · `day_tests.gd` T36 — 사본 목록은 갈래 하나라 탭 없음)은 탭과 무관해 그대로.
- **R7 규칙 갈래와 합칠 때** — 위 표. 089 가지는 공용에 바로 들지 않으므로(스토리 갈래의 차례) 합칠 때 메인이 이 표로 본다.
