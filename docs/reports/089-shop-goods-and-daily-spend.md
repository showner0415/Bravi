# 089 보고서 — 돈 쓸 곳: 가게 물건 여섯 · 하루치 물건 · 갈래 탭 · 사는 손 걷기 (2026-12-11)

계획 `docs/plans/089-shop-goods-and-daily-spend.md` v2 · 검토 라운드 2(1회 design REVISE D1 · tech REVISE T1~T4 → 2회 design APPROVE · tech APPROVE) · 결정 2666~2676 · 가지 `story-089`(작업 폴더 `C:\godot\bravi-096e2`) · 커밋 계획 `9b47497` · C1 `32970dc` · C2 `16f1d0f` · C3 `9854cb1` · C4 `07f9c09` · C5(문서).

## 1. 한 일

- **물건 여섯**(`data/upgrades/`): 사범의 지도 `master_lessons`(훈련 · 기본 보수 +5% · 600) · 낙법 수련 `fall_drill`(훈련 · `injury_duel_wards` +1 · 400 — 붕대와 같은 표시 `event.injury_duel_lost`로 열림) · 긴 임대 계약 `rent_deal`(가게 · 임대료 −10 · 1500) · 금박 간판 `signboard`(가게 · 기본 보수 +10% · 3500) · 명장의 칼 `fine_rapier`(장비 · 팁 +20% · **9500**) · 응접실 꽃 `parlor_flowers`(가게 · **하루치** · 팁 +40% · 15). 상비약 · 붕대는 가게에서 장비 갈래로 옮김. 카탈로그 11, 차례 `medicine_box, injury_ward, padded_vest, fine_rapier, fall_drill, master_lessons, parlor_chair, parlor_flowers, rent_deal, signboard, fencing_manual`(교본이 끝 — 결정 415).
- **하루치 틀**(C1): `UpgradeData.daily` · `DayState.has_buyable(include_daily)` · `_expire_daily`(폐점에 들어설 때 `owned`에서 빠짐 — 저장 꼴 · 버전 그대로). T443.
- **갈래 탭**(C2): `scripts/economy/closing.gd`의 `BRANCH_TABS` · `ShopTab_*` · `ShopRows_*`(탭마다 줄 여섯까지, 갈래가 하나뿐인 목록은 탭 줄 없음). 앞 버튼 "가게를 본다"는 하루치를 세지 않는다(2669). T445, T317 고침, UI 장 넷 `closing-shop-tab-gear` · `-training` · `-interior` · `closing-result-daily-only`.
- **카탈로그와 단언**(C3): T444(물건이 움직이면 안 되는 속성 · 탭 상한 · 하루치 값 ≤ 임대료), T310 · T313 · T314 · T318 · T319의 실제 목록 단언, 도움말 "가게" 절 한 줄, 스모크 두 줄.
- **걷기**(C4): `run_story_walk.ps1 -Shop lasting|daily` · 새 줄 `walkbuy` · `walkshop` · `walkshopend` · 값 다듬기(명장의 칼 8500 → 9500).
- 판정에 닿는 새 물건 **0** — 물건 여섯이 모두 ECONOMY 대상(DUEL 대상은 조끼 · 교본 둘 — T444 ①).
- 문서(C5): 이 보고서 · `DECISIONS.md` 2666~2676 · `docs/rules/day-and-reputation.md` · `BACKLOG.md`(R01-5 · 089-1~3) · `HANDOFF_BOARDS.md`(S-K-4 · `walkmoney` 곁 표 · S-L-2) · `PROGRESS.md` · 로드맵 074 · `CLAUDE.md` 9장 한 구절 · `HANDOFF.md` · `HANDOFF_HISTORY.md`.

## 2. 직접 실행해서 확인한 것 / 못 한 것

- 커밋마다 `tests\check.ps1` OK. 마지막 코드 트리 `00434f8` — 테스트 416 · 스모크 · 걷기 골든 42 · 100 SAME · 찍기 57 · 125 · UI 162. `-Full`: OK(C5 문서 트리 `7a40137` — 테스트 416 + 통계 층 9 · 스모크 · 걷기 골든 42 · 100 SAME · 찍기 57 · 125 · UI 162, 6분 11초).
- 걷기 V2(100일 · 손 always · half · halfb, 출력 `C:\godot\bravi-089-gold\v2\base.txt` · `lasting.txt` · `daily.txt` · `lasting2.txt`) — 기준은 재기 전에 정했다(계획 2672).

| 기준 | 내용 | 결과 |
|---|---|---|
| **A** 늘 해냄 손이 1막 끝까지 다 사지 못함(다 산 날 `-` 또는 ≥ 75, 66일차에 못 산 것 ≥ 1) | 칼 8500: 다 산 날 **73**(2일 모자람) → 칼 9500으로 한 번 다듬음 → **78일차**, 66일차에 못 산 것 하나(값 9500) | 통과(다듬은 뒤) |
| **B** 반반 손이 30일차 안에 새 물건 하나 | 반반: 첫 089 새 물건 **13일차**(사범의 지도) · halfb **16일차**(사범의 지도) | 통과 |
| **C** 하루치만 사는 걷기 − 안 사는 걷기(98일차 소지금, 밑천 차 899를 뺌)를 98로 나눈 하루 몫 | 늘 해냄 **+9.4**(16098 대 16071 − 899) · half **−2.8**(3879 대 5049 − 899) · halfb **−2.6**(3750 대 4908 − 899) — 띠(+3~+15 / −10~+3) 안 | 통과 |
| **D** 줄이 같다 | 사는 · 안 사는 걷기의 `walkchap` · `band` · `bandend` · `walkratio` · `walkgap` · `walkqueue` · `walkknot` · `walkfoe*` 327줄 SAME(lasting · daily · lasting2 모두) | 통과 |

- 산 날: 늘 해냄 — 옛 넷 1~2일차 · 사범의 지도 **6** · 긴 임대 계약 **13** · 금박 간판 **31** · 명장의 칼 **78**. 반반 — 사범 13 · 임대 45 · 간판 99. halfb — 사범 16 · 임대 49. 두 손 모두 붕대 · 낙법은 잠긴 채 끝남(다치지 않는 손 — 잠긴 채 끝난 수 2). 98일차 소지금: 안 사는 늘 해냄 손 16071, 사는 손 5235.
- **판정 물건 없음 — 074 396의 판정 물건 봇 판은 해당 없음**(`-Upgrades` · V3 없음). `walkratio` 견줌은 D가 한다.
- 새 걷기 "다 산 날"의 뜻은 구현 때 정했다: 66일차 폐점 뒤 열려 있던 오래 가는 물건 전부를 처음 가진 날.
- **못 본 것**: 창에서의 플레이(가게 탭을 손으로 누르기 · 꽃을 밤마다 사는 느낌) — UI 장 넷으로만. 도움말 판 높이는 check가 지남.

## 3. 계획과 다르게 한 것

- ① 패리 수련 `parry_drill`을 빼고 사범의 지도로(검토 D1 — 교본 가진 손은 0.64 + 0.15 + 0.25 = 1.04라 효과 0). 판정에 닿는 새 물건 0이라 봇 판 · `-Upgrades` 없음.
- ② 탭 고르기 차례: 직접 고른 탭이 "오늘 열린 물건의 탭"보다 앞선다(`_tab_for_open` — 2f ③ "고른 탭은 갔다 와도 그대로"와 맞추려고).
- ③ T312: 낙법이 붕대와 같은 표시로 열려 다친 날 "새로 들어왔다"가 두 물건에 붙는다 — 단언을 "오늘 열린 물건에만"으로, 테스트 이름도 고침(3d 표 밖).
- ④ UI 찍기 `$shopRules`의 Buy 버튼 수 5 → 11(six 12) · `closing-shop-done`의 꺼진 수 10(꽃은 다시 살 수 있음) — 계획에 없던 고침.
- ⑤ T443 ⑦: 테스트가 다른 사본 목록의 물건을 넘겨 한 줄 고침.
- ⑥ T445 ⑤는 `_expire_daily`를 직접 불러 흉내(실제 빠짐은 T443).
- ⑦ 걷기의 "다 산 날" 정의(위) — 계획에 없어 구현 때 정함.
- ⑧ 명장의 칼 8500 → 9500(A 73 → 78).
- `closing.gd`의 자리가 계획의 `scripts/ui/`가 아니라 `scripts/economy/`다.

## 4. 사용자가 결정해야 할 것

- 없음(값 · 물건은 메인이 대신 골랐다). 1막 끝 판 S-L-2(091 370행)에 물음 둘을 얹었다: **"응접실 꽃을 밤마다 사는 것이 귀찮은가"**(귀찮으면 BACKLOG 089-2의 "계속 들인다" 토글을 작은 고침으로) · **"판정에 닿는 훈련 물건이 이번에 없다"**는 알림(BACKLOG 089-1 — 원하면 DuelRules에 새 값이 생길 때 다시).
- 사용자 결정 2650(늘 해냄 한도 40% / 42%)은 여전히 답 없음 — (가) 40%로 감. 089는 결투 판을 늘리지 않아 어느 답에도 그대로다.

## 5. 다음 작업 제안

- 090(견습 고용 — 로드맵 074 397행: 화면 밖의 되풀이 판 · 폐점 가게의 견습 탭 `BRANCH_TABS`의 `apprentice`가 이미 있다 · 판정 · 경제가 걸려 두 검토). 가지 `story-089`에서 `story-090`을 낸다. 088 · 089는 공용 `stage6-content`에 안 들었다 — 규칙 갈래와 합칠 때 `run_tests.gd` · `impact.psd1`의 새 줄은 서로 목록 끝에.
- 계획 번호가 바뀌니 `/clear` 뒤 "계획 계속 진행해줘".
