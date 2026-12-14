# 계획 113b — 2막 둘째 꼬리 세트 `tail_d1~7`: 139일차부터 06을 줄이고 15(자노비)를 늘린다

- 계획 번호: 113b · 버전 **v2** (2026-12-15 — 검토 1회차 차단 D1 · T1 · T2 반영)
- 고침 줄(v2): **D1** → 2974 표 · 검산 · 어림(상대별 앞 셋 표) · 2976 표 · 목표 5 · 확인 C2(03 · 07 상한) · 2977 T467 ④ · 위험 R1 · 뒤 계획 ⑦. **T1** → 근거(T409 ③의 정의) · 2974 표의 "날 파일 앞 세 칸" 열 · 검산 ③ · "보는 앞 셋"과 "날 파일 앞 세 칸"을 가름. **T2** → 작업 4(`tests/impact.psd1` 59 · 60행) · 작업 5 기대 줄 · 확인 C1 · 구현자 넘김. 비차단 → T467 ②(`for_flags`) · ④.
- 개발 단계: 6단계(콘텐츠) — 메인 스토리 「칼집의 끈」 2막(로드맵 `docs/plans/097-act2-roadmap.md` 306행), 113의 덧계획
- 작업 자리: 작업 나무 `C:\godot\bravi-096e2`, 가지 `story-113`(끝 **18abeb0** — 113a 끝, 공용 `main` 567e5be를 받은 상태). 모든 경로는 이 나무 기준. 공용 `main`에 넣지 않고 push하지 않는다.
- 번호: 결정 **2973~2977**, 테스트 **T467**(다음 빈 결정 2978 · 다음 빈 테스트 T468). 작업 0이 다시 Grep해 겹치면 다음 빈 번호.
- 다음: 113c(같은 번호의 덧계획 — `/clear` 없이, 컨텍스트 200k 이상이면 끊음).

## 근거

- **결정 2956**(113 — `docs/plans/113-act2-midpoint-check.md` 130~134행): 둘째 세트를 둔다. 첫날 139(자노비 끝 단 138 뒤), `dance_dawn`은 든다, `draper_proxy`(16, 끝 단 192)는 193일차 뒤 또는 T409 ④의 갈래를 바꿈 — 113b가 고름, `bet_witness`(17, 끝 단 248)는 3막 꼬리. 통과(어림): 늘 해냄 · 반반 `walkfoe,99-198`에서 06이 10 이상 줄고 15가 4 이상 늚, T409 ④ · T428 · T429 OK, 띠 그대로.
- **결정 2963**: 되풀이 판에는 덧조건 · 덤 주문을 얹지 않는다(114 몫). **2962 ⑦**: 판 S-L-5가 "베아트리체가 잦다"면 06 줄일 폭 20 이상 · 02도.
- **바탕 수**(113 보고서 표 ③ — 113a 뒤 걷기 골든 same이라 그대로): `walkfoe,<손>,99-198` 06 = 71(always) · 70(half) · 71 · 71 · 70, 15 = 2 · 2 · 3 · 4 · 3, 03 = 27, 13 = 16, 01 = 15, 07 = 29, 02 = 45, 12 = 32. `walkfoeweek2` 최대 5(06).
- **첫 세트의 틀**(102 2816 · 2821, `data/days/tail_c1~7.tres`): 꼬리 판 = 되풀이 의뢰인 여섯(비토리오 · 오르솔라 · 에밀리오 · 이네스 · 가스파로 · 클라라)의 묶음 하나씩, `base_guests = 5`. 일정 `data/day_schedule.tres`는 날 518칸을 낱낱이 적는다 — n일차 꼬리 칸은 `tail_?((n − 15) % 7 + 1)`, 머리 날은 `day_N.tres`(머리 + 그날 꼬리 − 머리 의뢰인). `loop_from = 512`.
- **지켜야 할 단언**(`tests/week2_frame_tests.gd`): T409(`_tail_breadth_errors` 1613~ — ① 꼬리마다 접은 의뢰 6 · 의뢰인 하나씩 · 일곱의 의뢰인 집합이 같음 ② `RECURRING_WIDE` 여섯(`draper_apron` · `bet_head` · `dance_shove` · `sister_hat` · `milliner_hold` · `usurer_hand`)이 꼬리 둘 이상 — `_wide_stems`가 문 자리 before를 same_as로 접음 ③ 꼬리 **날 파일의 거르지 않은 `commissions[0..2]`**(1636~1641행 — 묶음 기준이 아니라 파일 칸 기준, 사본 여러 파일인 묶음은 그 파일 수만큼 칸을 먹는다)에 `BASE_FACES`(44행 — 01 · 02 · 03) 밖 상대 하나 ④ 꼬리의 새 얼굴 판은 `NEW_FACES` 문을 요구 · 모든 되풀이 상대가 그날 끝 단 ⑤ 머리 날 = 머리 + 그 칸 꼬리의 차례(문 · 표시가 걸린 판은 되풀이 묶음 · 문 자리에 든 것만) ⑥ 앞 셋에 져 주기 없음), T406 꼴(`_long_day_errors` — 갈래마다 같은 의뢰인 · 앞 셋 같은 상대 · 이웃한 같은 틀(조건 클래스 + `target_part`) · 손님 셋 이상 · 기준 ≤ 목록), T466(`_act2_days_errors(136, 175)`).
- **113a 뒤의 공용 불변식**(HANDOFF): T546 ⑥ · T559 ⑥ · T551 · T545 ② · T503 · T523 ① · T601 · T117 — 이 계획은 새 의뢰 · 새 글 · 덧조건이 0이라 모두 그대로 지켜진다(작업 0 ⑤가 확인).
- `scripts/`의 `tail_` 참조 0(Grep) — 세트는 데이터와 테스트만으로 갈린다. 코드 0줄.

## 목표와 범위

1. **139~518일차의 꼬리가 `tail_d1~7`이다**(새 파일 일곱, 2973). 99~138일차는 `tail_c1~7` 그대로. `loop_from` 512는 그대로이고 그 칸이 `tail_d1`이 된다.
2. **`tail_d`는 기존 묶음만 다시 짠다 — 새 의뢰 0**(2974): 앞 셋의 06이 이레에 다섯 번 → 두 번, `dance_dawn`(15)이 `tail_d1`의 맨 앞, 문 열린 갈래에서 어느 상대도 앞 셋에 이레 넷 이상 서지 않고 같은 묶음 갈래가 사흘 이어 앞 셋에 서지 않는다(2974 검산 ⑦ ~ ⑨). 의뢰 트리 192 · T490 `ROW_COUNT` 271 · 사연 · 정산 글 0줄.
3. **139일차 뒤 머리 날 파일 여덟(140 · 145 · 150 · 154 · 159 · 163 · 168 · 171)이 `tail_d`의 차례를 싣는다**(2976).
4. **테스트가 넷째 세트를 안다**(2977): `TAIL_D_FROM := 139`, T420 · T189 ③ · T409 창 · T428 · T429를 고치고, 새 **T467**이 139~145일차를 `zanobi_met`이 선 갈래까지 T406 꼴로 본다.
5. **걷기**: 늘 해냄 · 반반의 `walkfoe,99-198`에서 06이 바탕보다 10 이상 줄고(어림 −29) 15가 4 이상 늚(어림 +9), 03은 +6 안(어림 0) · 07은 늘지 않음(어림 −15), 손 여섯 `walkfoeweek2` ≤ 6. 장 첫날(6 · 7 · 8장)과 `walkknot`(always 168 · 171)이 바탕과 같다.
6. **골든**: `tests/golden/story_walk_500.txt`만 다시 쓰고 처음 다른 날 ≥ 139. 100일 골든 셋 · OLD14 · 이벤트 골든 · UI는 그대로.

범위 밖: `draper_proxy` · `bet_witness`의 꼬리 자리(2975 — 다음 세트로), 02 · 03의 빈도 고름(판 S-L-5 ⑦ 답 뒤), 꼬리 판 수 늘리기(113b2 — S-L-5 ② "지루하다"일 때), 한 번뿐인 판(113c · 113d), 판의 조건 · 덧조건 · 글.

## 설계 결정

### 2973. 넷째 세트의 이름과 틀 — `tail_d1~7`이 139~518일차 전부(**메인이 대신 고름**)

- 이름: 로드맵의 `tail_c2*`는 가칭이다. `tail_c2.tres`가 이미 있고 T409 · T428 · T429가 `"tail_c"` 접두로 세트를 모으니 `tail_c2_1` 꼴은 첫 세트에 섞인다 → **`tail_d1~7`**(b · c 다음 글자). 일정의 ext_resource id `td_1`~`td_7`.
- 틀: 139일차부터 518일차까지 꼬리 칸 전부를 `tail_dK`로(번갈음 아님). 까닭 ① 번갈음(이레마다 c · d)은 06 · 15의 바뀜이 반으로 줄어 통과 어림(06 −13 · 15 +4.5)이 문턱에 걸린다 ② 번갈음은 고리를 14일로 늘려야 해서 `loop_from`과 T420 ③의 식 · `SCHEDULE_PAIRS`가 바뀐다 ③ 3막 · 막간 꼬리는 그 로드맵이 새 세트로 갈아 끼운다(122 · 124). 2956 ③(스무 번 돎)은 c 40일(6바퀴) · d 105일(15바퀴, 2막 끝 ~243)로 나뉜다 — 지루함은 판 S-L-5 ②가 묻고 113b2가 받는다.
- 되돌리기: 쉽다 — 일정의 `td_` 칸을 `tc_`로, 머리 날 여덟을 옛 차례로(`git checkout 18abeb0 -- data/days/day_1{40,45,50,54,59,63,68,71}.tres`).

### 2974. `tail_d1~7`의 차례(**메인이 대신 고름** — 새 의뢰 0, `tail_c`의 묶음을 그대로 씀)

묶음(목록 안의 차례 그대로 — `tail_c` 파일에 있는 것을 베낀다, 경로는 `data/commissions/` 아래):

| 기호 | 의뢰인 | 묶음(차례대로) | 상대 · 틀 |
|---|---|---|---|
| DD | 오르솔라 | `variants/dance_dawn` | 15 · 부위 몸통(2) |
| L | 오르솔라 | `variants/legs_only_pre_act2` · `legs_only_s2` · `legs_only_s2_kept` | 02 · 부위 다리(5) |
| DS | 오르솔라 | `variants/dance_shove` · `dance_shove_s1_done` | 07 · 부위 팔(3) |
| U | 비토리오 | `variants/usurer_hand` · `usurer_hand_s1_done` | 06 · 부위 손(4) |
| V | 비토리오 | `variants/first_blood_usurer_pre_act2` · `first_blood_usurer_s2` | 03 · 첫 피 |
| VX | 비토리오 | `variants/first_blood_usurer_pre_exam` · `usurer_exam` · `first_blood_usurer_s2_pre_exam`(c7 차례) | 03 첫 피 / 13 대련 |
| A | 에밀리오 | `variants/draper_apron_pre_act2` · `draper_apron_s2` | 07 · 부위 몸통(2) |
| G | 에밀리오 | `variants/first_blood_pre_gown` · `draper_gown` | 01 첫 피 / 12 차례 |
| FB | 에밀리오 | `first_blood` | 01 · 첫 피 |
| S | 이네스 | `variants/sister_hat` · `sister_hat_s1_kept` · `sister_hat_s1_failed` | 06 · 부위 모자(1) |
| TM | 이네스 | `variants/throw_match_pre_act2` · `throw_match_s2` | 01 · 져 주기 |
| BH | 가스파로 | `variants/bet_head` | 07 · 끌어내기 |
| BHH | 가스파로 | `variants/bet_head_pre_hand` · `bet_hand` | 07 끌어내기 / 14 부위 손(4) |
| TB | 가스파로 | `variants/throw_bet_pre_act2` · `throw_bet_s2` | 01 · 져 주기 |
| F | 클라라 | `feather_cut` | 01 · 부위 모자(1) |
| M | 클라라 | `variants/milliner_hold_pre_act2` · `milliner_hold_s2` | 06 · 버티기 |
| CM | 클라라 | `variants/milliner_hold_pre_mask` · `clara_mask` · `clara_mask_s1_kept` · `clara_mask_s1_failed` · `clara_mask_s2` · `milliner_hold_s2_pre_mask`(c7 차례) | 06 버티기 / 11 부위 머리(0) |

문(after 파일의 `requires_flags`, Grep으로 확인): G = `knot.town_gown`(12), BHH = `knot.relic`(14), VX = `knot.masterpiece`(13), CM = `knot.carnival`(11 — `clara_mask_s2`는 + `knot.inn`, 2막의 before는 `milliner_hold_s2_pre_mask` 06), DD = `zanobi_met`(사본 없음 — 없으면 빠짐). **문 열린 갈래** = 다섯이 다 선 손(always — `story_walk_500.txt`의 `digest,always,119` · `133`이 `usurer_exam` · `bet_head` · `clara_mask` · `clara_mask_s2`를 보임) + `zanobi_met`. **문 닫힌 갈래** = 넷 다 없음.

**두 "앞 셋"을 가른다**(v2): **보는 앞 셋** = 그 갈래의 표시로 거른 목록의 1 ~ 3번째(묶음 하나 = 한 칸) — T406 꼴 · T409 ⑥ · D1의 (ㄱ) ~ (ㄷ)이 본다. **날 파일 앞 세 칸** = 거르지 않은 `commissions[0..2]`(L은 세 파일 · 02라 혼자 세 칸을 먹는다) — T409 ③만 본다.

| 파일 | 1 · 2 · 3(앞 셋) | 4 · 5 · 6 | 보는 앞 셋의 상대(문 열림 / 닫힘) | 날 파일 앞 세 칸(거르지 않음 — T409 ③) | 139~198일차에 서는 날(머리 날 포함) |
|---|---|---|---|---|---|
| `tail_d1` | **DD** · BH · F | U · A · TM | 15 · 07 · 01 (DD 없는 갈래: 07 · 01 · 06) | `dance_dawn` **15** · `bet_head` 07 · `feather_cut` 01 | 9 (141 … 197, 머리 날 없음) |
| `tail_d2` | G · L · **U** | TB · M · TM | 12 · 02 · **06** / 01 · 02 · 06 | `first_blood_pre_gown` 01 · `draper_gown` **12** · `legs_only_pre_act2` 02 | 9 (163 머리) |
| `tail_d3` | FB · BHH · **S** | DS · V · M | 01 · 14 · **06** / 01 · 07 · 06 | `first_blood` 01 · `bet_head_pre_hand` **07** · `bet_hand` 14 | 8 (150 · 171 머리) |
| `tail_d4` | A · L · V | S · TB · F | 07 · 02 · 03 | `draper_apron_pre_act2` **07** · `draper_apron_s2` 07 · `legs_only_pre_act2` 02 | 8 |
| `tail_d5` | G · CM · V | TB · L · TM | 12 · 11 · 03 / 01 · 06 · 03 | `first_blood_pre_gown` 01 · `draper_gown` **12** · `milliner_hold_pre_mask` 06 | 8 (145 · 159 머리) |
| `tail_d6` | BHH · L · CM | VX · A · TM | 14 · 02 · 11 / 07 · 02 · 06 | `bet_head_pre_hand` **07** · `bet_hand` 14 · `legs_only_pre_act2` 02 | 9 (139 포함) |
| `tail_d7` | DS · VX · F | TB · A · TM | 07 · 13 · 01 / 07 · 03 · 01 | `dance_shove` **07** · `dance_shove_s1_done` 07 · `first_blood_usurer_pre_exam` 03 | 9 (140 · 154 · 168 머리) |

- **검산**(v2에서 손으로 다시 — T467 · T466 · T409가 기계로 다시 본다. 틀: DD · A 몸통, L 다리, DS 팔, U 손, BHH 끌어내기 / 손, BH 끌어내기, S · F 모자, CM 버티기 / 머리, M 버티기, V · FB 첫 피, G 첫 피 / 차례, VX 첫 피 / 대련, TM · TB 져 주기):
  - ① 꼬리마다 의뢰인 여섯이 하나씩(오르솔라 DD · L · DS, 비토리오 U · V · VX, 에밀리오 A · G · FB, 이네스 S · TM, 가스파로 BH · BHH · TB, 클라라 F · M · CM), 접은 의뢰 6.
  - ② `RECURRING_WIDE`: draper_apron d1 · d4 · d6 · d7, bet_head d1 · d3 · d6(BHH의 before가 접힘), dance_shove d3 · d7, sister_hat d3 · d4, milliner_hold d2 · d3 · d5 · d6(CM의 before), usurer_hand d1 · d2 — 모두 둘 이상.
  - ③ **T409 ③ — 날 파일 앞 세 칸**(거르지 않음, 위 표의 열): 일곱 모두 01 ~ 03 밖 하나 이상(굵은 칸). L은 어느 파일에서도 맨 앞이 아니고(맨 앞이면 02 · 02 · 02), 맨 앞은 DD · G(둘째 칸 12) · FB 뒤 BHH(둘째 칸 07) · A · BHH · DS — v1의 d2 · d4(L 맨 앞)가 걸리던 자리.
  - ④ **T406 꼴 — 보는 앞 셋 같은 상대 없음**: 문 열림 · 닫힘 두 갈래 모두(위 표의 열) · 문 하나만 닫힌 갈래(같은 파일에 같은 집안 — 01: F · FB · G의 before, 07: DS · A · BH · BHH의 before, 06: U · S · M · CM의 before — 이 둘 서지 않으니 어느 섞임도 같음) · d1의 DD 없는 갈래(BH 07 · F 01 · U 06).
  - ⑤ **이웃한 같은 틀 없음**(문 두 갈래 모두): 몸통 DD · A(d1 1 · 5번째), 모자 S · F(d4 4 · 6번째 — TB가 사이), 손 U와 BHH는 한 파일에 같이 없음(d1의 가스파로는 BH), 첫 피끼리 — d3 FB(1) · V(5), d5 G(1) · V(3)은 CM이 사이, d6 VX(4) · A(5), d7 VX(2) 둘레 DS · F. DD 없는 d1도 BH · F · U · A · TM으로 같음.
  - ⑥ **T409 ⑥ — 져 주기(TM · TB)는 모두 넷째 뒤**, 둘인 판(d2 TB · M · TM, d5 TB · L · TM, d7 TB · A · TM)은 사이에 하나. DD 없는 d1의 보는 앞 셋(BH · F · U)에도 없음.
  - ⑦ **D1 (ㄱ) — 상대별, 보는 앞 셋에 선 파일 수(이레 중)**: 문 열린 갈래 — 15 1(d1) · 07 3(d1 · d4 · d7) · 01 3(d1 · d3 · d7) · 02 3(d2 · d4 · d6) · 12 2(d2 · d5) · 06 2(d2 · d3) · 14 2(d3 · d6) · 03 2(d4 · d5) · 11 2(d5 · d6) · 13 1(d7) → **모두 셋 이하**. D1이 센 꼴(V · VX를 함께 03)로도 03 = 3(d4 · d5 · d7). DD 없는 갈래는 06이 3(d1 · d2 · d3)으로 셋 이하. **문 닫힌 갈래는 셋 이하가 산술로 불가**: 21칸 가운데 15 ≤ 1 · 02 ≤ 3(L은 문이 없어 열린 갈래의 상한이 그대로)이라 나머지 17칸이 07 · 06 · 03 · 01 넷에 들어 최댓값 ≥ 5 — 이 표는 07 5 · 01 5 · 06 4 · 03 3 · 02 3 · 15 1로 그 하한이다. 문 하나만 닫힌 갈래마다 넷 미만을 요구하면 네 집안이 모두 ≤ 3이어야 해 16칸까지만 채운다(21 > 16) — 그래서 (ㄱ)은 문 열린 갈래(always 손 — 2974 어림과 걷기 판정이 보는 갈래)에서 단언한다.
  - ⑧ **D1 (ㄴ) — 같은 묶음 갈래가 보는 앞 셋에 사흘 이어 서지 않음**(묶음 갈래: V · VX 하나, BH · BHH 하나, M · CM 하나, G · FB 하나 — 문 닫힌 갈래에서 둘 다 에밀리오의 01 첫 피, 나머지는 기호 하나씩. 고리 d7 → d1을 센다): L d2 · d4 · d6(이음 1), G · FB d2 · d3 · d5(2), BH · BHH d1 · d3 · d6(1), V · VX d4 · d5 · d7(2), F d7 · d1(2), M · CM d5 · d6(2), U d2(DD 없는 갈래 d1 · d2 — 2), 나머지 하나씩 → **가장 긴 이음 2**. 상대로 세어도 문 열린 갈래에서 사흘 이음 없음(07 · 01은 d7 → d1의 2). 예외 하나: DD 없는 갈래에서 상대 06이 d1 U · d2 U · d3 S로 사흘(묶음 갈래로는 U 2 · S 1) — `circuit_prudenza`를 거절한 손뿐이라 받아 둔다(걷기 손 여섯은 모두 `zanobi_met`, R2).
  - ⑨ **D1 (ㄷ) — 보는 앞 셋의 두 칸 이상이 같은 묶음 갈래인 두 파일 없음**: 파일마다 묶음 갈래 짝 셋 — d1 DD-BB · DD-F · BB-F, d2 GF-L · GF-U · L-U, d3 GF-BB · GF-S · BB-S, d4 A-L · A-VV · L-VV, d5 GF-MC · GF-VV · MC-VV, d6 BB-L · BB-MC · L-MC, d7 DS-VV · DS-F · VV-F(BB = BH · BHH, GF = G · FB, VV = V · VX, MC = M · CM) — **짝 21개가 모두 다르다**. DD 없는 d1(BB-F · BB-U · F-U)도 다른 파일과 겹치지 않음.
  - **머리 날**: 2976 표의 "앞 셋" · "이웃" 열.
- **06**: 보는 앞 셋에 U(d2 3번째) · S(d3 3번째) 둘 — `tail_c`의 다섯(c1 U · c2 U · c3 M · c4 U · c6 S)에서 셋을 넷째 뒤로. 둘 다 3번째라 머리 날(163 · 150 · 171)에는 앞 셋에서 빠진다. 06 판은 일곱 묶음 그대로 선다(②가 요구). CM은 문 열린 갈래에서 11.
- **`dance_dawn`은 d1 하나, 맨 앞**: 15가 이레에 한 번 — 13 · 14(100일에 14~16번)와 같은 결. 둘(d1 · d4)이면 +17로 2막 맞수가 꼬리에서 둘째로 잦은 상대가 된다. 문(`zanobi_met`, 2820)은 그대로이고 **before 사본을 두지 않는다**: 문은 `circuit_prudenza`(6장 곁)를 맡으면 남고(`sets_flags` — 결과와 상관없음), 걷기 손 여섯이 모두 맡는다. 곁을 거절한 손은 그날 오르솔라가 없어 손님 다섯(= `base_guests`)이 된다. 새 before는 새 의뢰 · T490 줄 · 문 자리 표 줄이 드는데 그 손 하나를 위한 값이 작다. 머리 날 파일에는 d1 칸이 없어(139~198) T409 ⑤의 "묶음 밖 문 판은 머리 날에 안 섬"과 부딪히지 않는다.
- **d2의 차례**(G가 맨 앞, U는 3번째): 163일차 머리 `leaflet_3`(05 · 부위 손 4) 바로 뒤가 G(첫 피 / 차례)라 손 판이 붙지 않고, 그날 U는 앞 셋에서 빠진다. 머리 날이 드는 d3 · d5 · d7도 같은 꼴로 골랐다(2976 표).
- **어림**(D1 (ㄹ) — 문 열린 갈래, 139~198일차 60일의 보는 앞 셋, 날 수. 머리 날은 머리 + 꼬리 앞 둘이라 꼬리의 3번째가 빠진다. 머리 8칸은 바탕과 같아 뺌. 꼬리 칸 합은 셋 다 172):

| 상대 | `tail_c`(바탕) | v1 | **v2** | v2 − 바탕 | v2 파일(이레 중) |
|---|---|---|---|---|---|
| 06 | 43 | 17 | **14** | **−29** | 2 |
| 15 | 0 | 9 | **9** | **+9** | 1 |
| 03 | 14 | 24 | **14** | **0** | 2 |
| 07 | 41 | 35 | **26** | **−15** | 3 |
| 02 | 31 | 31 | 26 | −5 | 3 |
| 01 | 8 | 16 | 23 | +15 | 3 |
| 12 | 18 | 17 | 17 | −1 | 2 |
| 13 | 9 | 15 | 9 | 0 | 1 |
| 14 | 8 | 8 | 17 | +9 | 2 |
| 11 | 0 | 0 | 17 | +17 | 2 |

  v2의 날 수: d1(9일) 15 · 07 · 01, d2(9, 163 머리) 12 9 · 02 9 · 06 8, d3(8, 150 · 171 머리) 01 8 · 14 8 · 06 6, d4(8) 07 · 02 · 03 8씩, d5(8, 145 · 159 머리) 12 8 · 11 8 · 03 6, d6(9) 14 · 02 · 11, d7(9, 140 · 154 · 168 머리) 07 9 · 13 9 · 01 6. 바탕 열은 v1 어림의 바뀜을 거꾸로 셈. 가장 잦은 상대가 06 43일 → 07 · 02 26일로 고르게.
  99-198 창(근거의 바탕에 바뀜을 그대로 더함): 06 71 → ~42, 15 2 → ~11, 03 27 → ~27, 07 29 → ~14, 01 15 → ~30, 02 45 → ~40(문턱 60 안). 바탕의 07(앞 셋 41일인데 walkfoe 29)처럼 봇은 앞 셋을 다 받지 않으니 실제 폭은 어림보다 작을 수 있다 — 06 −10의 문턱과는 거리가 넉넉하다. 2962 ⑦의 "20 이상"도 넘는다.
- 되돌리기: 쉽다 — 일곱 파일의 차례만.

### 2975. `draper_proxy` · `bet_witness`는 넣지 않는다 — 다음 꼬리 세트로(**메인이 대신 고름** — 2956의 두 길 가운데 "193일차 뒤"를 다음 세트로 미룸)

- `draper_proxy`(16)는 192일차에 끝 단이다. `tail_d`는 139일차부터라 꼬리에 두면 T409 ④(꼬리의 되풀이 상대는 그날 끝 단 — 2091 · 2092, 되풀이 판의 봇 띠를 끝 단으로 쟀다)에 걸린다. 193일차에 또 다른 세트를 두면 파일 일곱과 테스트 창이 한 번 더 들고, T409 ④의 새 얼굴 갈래를 넓히면 끝 단으로 잰 되풀이 판이 중간 단으로 매주 서서 그 규칙을 믿는 모든 세트에 번진다. 15 · 06의 통과에는 16이 들지 않는다.
- 그래서 **193일차 뒤에 서는 다음 꼬리 세트**(122의 막간 꼬리 230~270일차 또는 3막 로드맵 124의 3막 꼬리 — 먼저 서는 쪽)가 `draper_proxy`를 에밀리오 자리에, `bet_witness`(17, 끝 단 248 — 2956대로 3막)를 가스파로 자리에 둔다. 그때 `draper_proxy`에 `requires_flags = ["diamante_met"]`를 단다(2820의 꼴 — 지금 달면 연습 화면 밖의 쓰임을 이 계획이 따로 봐야 한다).
- BACKLOG 102-1을 닫고 **113b-1**("`draper_proxy`(문 `diamante_met`을 다는 것 포함) · `bet_witness`의 꼬리 자리 — 193일차 뒤 다음 세트, 122 또는 124")을 둔다. 로드맵 097 317행(122)의 "막간 동안의 꼬리(`tail_c*` 그대로)"를 "`tail_d*` 그대로 — 막간 세트를 새로 두면 `draper_proxy` · `bet_witness`(113b-1)"로.
- 되돌리기: 쉽다(넣을 때 `tail_d`의 에밀리오 · 가스파로 칸 하나씩).

### 2976. 머리 날 파일 여덟을 `tail_d`의 차례로(**메인이 대신 고름**)

| 날 | 칸 | 머리(상대 · 틀) | 새 목록 | 보는 앞 셋(문 열림 / 닫힘) | 머리 · 꼬리 첫 묶음의 이웃 |
|---|---|---|---|---|---|
| 140 | d7 | `chains/marketday_1`(01 · 다리) | 머리 + d7 전부(DS · VX · F · TB · A · TM) | 01 · 07 · 13 / 01 · 07 · 03 | 다리 · 팔 |
| 145 | d5 | `chains/leaflet_1`(13 · 팔) | 머리 + d5 전부(G · CM · V · TB · L · TM) | 13 · 12 · 11 / 13 · 01 · 06 | 팔 · 첫 피 / 차례 |
| 150 | d3 | `chains/marketday_2`(11 · 손) | 머리 + d3 전부(FB · BHH · S · DS · V · M) | 11 · 01 · 14 / 11 · 01 · 07 | 손 · 첫 피 |
| 154 | d7 | `chains/leaflet_2`(12 · 차례) | 머리 + d7 전부 | 12 · 07 · 13 / 12 · 07 · 03 | 차례 · 팔 |
| 159 | d5 | `chains/marketday_3`(04 · 머리) | 머리 + d5 전부 | 04 · 12 · 11 / 04 · 01 · 06 | 머리 · 첫 피 / 차례 |
| 163 | d2 | `chains/leaflet_3`(05 · 손) | 머리 + d2 전부(G · L · U · TB · M · TM) | 05 · 12 · 02 / 05 · 01 · 02 | 손 · 첫 피 / 차례 |
| 168 | d7 | `chains/marketday_4`(08 · 첫 피 + 시간 창) | 머리 + d7 전부 | 08 · 07 · 13 / 08 · 07 · 03 | 첫 피 · 팔 |
| 171 | d3 | `chains/leaflet_4`(16 · 무장 해제) | 머리 + d3 전부 | 16 · 01 · 14 / 16 · 01 · 07 | 무장 해제 · 첫 피 |

- 머리 의뢰인(콘체타 · 모데스토 · 실비오 · 산드로)은 꼬리 여섯과 겹치지 않아 빼는 묶음이 없다. 검산(v2, 두 갈래): 머리 상대가 그날 꼬리 앞 둘에 없다 — 140의 01은 d7 앞 둘(DS · VX)에 01 집안이 없어서, 145의 13은 d5에 VX가 없어서, 150의 11은 d3 앞 둘에 CM이 없어서, 154의 12는 d7 앞 둘에 G가 없어서. 이웃 틀은 위 표의 마지막 열로 모두 다르다(163 · 150의 손 머리 뒤에 손 판 U · BHH가 오지 않음, 159의 머리 부위 뒤에 CM이 오지 않음). 머리 날에는 꼬리의 3번째(d2 U · d3 S · d5 V · d7 F)가 앞 셋에서 빠진다(2974 어림에 셈). 머리 칸 · `base_guests`는 그대로, 꼬리 부분과 ext_resource만 바뀐다.
- 111 2915의 "꼬리 맞춤 표"(머리 날을 고를 때 쓴 `tail_c` 앞 셋)는 이 표가 잇는다 — 머리 날의 자리는 그대로.

### 2977. 테스트의 틀(**메인이 대신 고름**, `tests/`만)

- **표**(`tests/story_tables.gd` 188행 뒤): `const TAIL_D_FROM := 139` — 머리 주석 "2막 둘째 꼬리 tail_d*가 서는 첫날(2973) — 그 앞 칸은 tail_c*".
- **T420**(`tests/long_frame_tests.gd` 21 · 260~296행): ② 기대 접두를 `"tail_d" if n >= Tables.TAIL_D_FROM else ("tail_c" if n >= Tables.TAIL_C_FROM else "tail_b")`로, 주석에 2973. ④ `used_want`에 `tail_d1~7`(tail_c1~7은 그대로 — 99~138일차에 선다). 이름 줄(21행)의 "99~518번째 tail_cK"를 "99~138번째 tail_cK · 139~518번째 tail_dK"로, "tail_c1~7"을 "tail_c1~7 · tail_d1~7"로.
- **T189 ③ ㉱**(`week2_frame_tests.gd` 448~472행): `is_d := file.begins_with("tail_d")` 갈래와 `tails_d` 세기(기대 7 — 지금의 `tails_c == 7` 단언 꼴로 한 줄), 창은 tail_d = `TAIL_D_FROM~518`, tail_c = `TAIL_C_FROM~TAIL_D_FROM−1`(c1~c7은 106~112일차에 모두 선다). `else` 갈래(`tail_K`)에 tail_d가 섞이지 않게 is_d를 먼저 본다. 455행 주석을 같이.
- **T409**(1781~1809행): `var tails_d := _tails("tail_d")`. 창 `[tails_c, 136, 175]`를 `[tails_c, 136, Tables.TAIL_D_FROM − 1]`과 `[tails_d, Tables.TAIL_D_FROM, 245]`(2막 끝 ~243까지 — 116 · 119의 머리 날도 이 창이 본다)로 바꾸고, 1794행 INFO 목록도 같게. 1789행 주석에 "넷째 세트(2973): tail_d1~7은 TAIL_D_FROM~245일차".
- **`_act2_days_errors`**(1478행): 셋째 인자 `extra_flags: PackedStringArray = PackedStringArray()`. 비어 있지 않으면 `flag_lists`의 모든 갈래에 extra_flags를 더한 갈래**만** 본다(바탕 갈래는 T456 · T460 · T466이 이미 본다). 기존 셋 호출은 그대로.
- **T467**(새, `week2_frame_tests.gd` — T466 뒤, 이름 "2막 둘째 꼬리의 한 바퀴(139~145일차): `zanobi_met`이 선 갈래마다 T406 꼴 · `dance_dawn`이 선 날과 빠진 날 · 어김 표본"): ① `_act2_days_errors(Tables.TAIL_D_FROM, Tables.TAIL_D_FROM + 6, PackedStringArray(["zanobi_met"]))`가 빈다 ② 실제 사본 단언 — `schedule.day_for(141).for_flags(flags).commissions`(v2 — `_act_line_errors`는 막 문 자리만 봐서 쓰지 않는다. 이름은 구현자가 `scripts/economy/day_data.gd`에서 Grep, 다르면 T456 ②가 쓰는 거르는 도우미)로, 141일차(`tail_d1`)의 거른 목록 맨 앞이 `zanobi_met` 갈래에서 `dance_dawn`이고 없는 갈래에서 `dance_dawn`이 목록에 없으며 맨 앞이 `bet_head`다 ③ 어김 표본 — `tail_d1` 목록 사본에서 DD를 A 바로 앞(넷째 — BH · F · U · DD · A · TM)으로 옮긴 날을 `_schedule_with_day`로 141일차에 끼우고 `zanobi_met` 갈래로 `_long_day_errors`를 돌리면 `[④]`(몸통 · 몸통 이웃)가 잡힌다 ④ 2974 검산 ⑦의 기계 단언(v2, D1 (ㄱ)) — 문 열린 표시 묶음 `OPEN = ["story.act.2", "zanobi_met", "knot.town_gown", "knot.relic", "knot.masterpiece", "knot.carnival", "knot.inn"]`로 `tail_d1~7`을 거르고, 파일마다 거른 목록이 6칸인지 먼저 본 뒤(아니면 "[T467 ④] tail_dK 거른 목록 n칸"을 내고 끝 — 구현자는 빠진 묶음의 사본이 요구하는 표시를 `OPEN`에 더해 맞춘다. 단언의 수는 바꾸지 않는다) 앞 셋의 상대를 파일 수로 세어 모두 ≤ 3, 06 = 2, 15 = 1. 같은 묶음 갈래의 이음 (ㄴ) · 짝 (ㄷ)은 묶음 갈래 표가 테스트에 박혀야 해서 기계로 두지 않고 검산 ⑧ · ⑨로 둔다. 등록은 `run_tests.gd`의 그 파일 목록 꼴대로.
- **T428**(`chain_tests.gd` 1433~1438행): `tail_d%d` 일곱을 `tails`에 더함. **T429**(1521행): 접두 목록에 `"tail_d"`.
- 그 밖은 0줄: T456 · T460 · T466 · `SCHEDULE_PAIRS` · T192 · `character_tests.gd` 943행(is_b 창)은 tail_d와 만나지 않는다. 테스트 수 476 → 477 — 수를 단언하는 곳이 있으면(작업 0 ⑥) 같이.
- 되돌리기: 쉽다(테스트 · 표 줄).

## 작업 목록

**작업 0 — 구현자 앞에 메인이**(Grep · Read만, 고침 0):
① `git -C C:\godot\bravi-096e2 log -1 --format=%h`가 18abeb0이고 트리가 깨끗(이 계획 커밋은 그 위). ② `docs/DECISIONS.md` 끝에서 2973~2977 · `tests/`에서 `"T467"`이 비었는지. ③ `data/days/`에 `tail_d*`가 없음. ④ `tail_c1~7`의 목록이 이 계획 2974 묶음 표의 차례와 같은지(묶음 안 차례 — 특히 VX · CM은 c7, L은 c1). 다르면 파일 쪽을 따르고 표를 고친다. ⑤ 쓰는 의뢰 서른일곱 파일(2974 묶음 표)에 `modifiers` · `extra_order`가 없는지(Grep — 2963 · T523 ①. 있으면 그 칸은 그대로 두되 T559 ⑥ · T546 ⑥의 미룸 표에 걸리는지 본다 — 새로 짓는 판이 없으니 걸리지 않을 것). ⑥ `tests/`에서 테스트 총수 476을 단언하는 곳(`476` Grep), `tests/impact.psd1`에서 `tail_c`를 이름으로 든 손이 60행 `hand-act2-tails` 밖에도 있는지(있으면 작업 4에 더함). ⑧ `scripts/economy/day_data.gd`에서 `for_flags`(T467 ② · ④)의 이름과 인자. ⑦ 판 S-L-5의 저장 `-Day 150 · 164 · 165`(2962)를 이미 만들어 사용자에게 넘겼는지 HANDOFF_BOARDS에서 — 넘겼으면 C3 문서에 "113b 뒤 다시 만듦" 한 줄.

| 커밋 | 작업 | 누가 | 대상 | 완료 확인 |
|---|---|---|---|---|
| **C1** 데이터 · 테스트 | 1. 꼬리 일곱 | 구현자 | `data/days/tail_d1.tres`~`tail_d7.tres`(새) — `tail_c` 파일의 꼴(`DayData`, `base_guests = 5`)로 2974 표의 차례, ext_resource는 쓰는 것만 | 각 파일의 `commissions` 차례가 표와 같다(구현자 보고에 파일마다 stem 차례 한 줄) |
| | 2. 일정 | 구현자 | `data/day_schedule.tres`: 71행 뒤에 `tail_d1~7` ext_resource 일곱(id `td_1`~`td_7`), 머리 `load_steps` 297 → 304(머리 줄의 `297format` 꼴을 숫자만 바꿈). `days`(303행): 139일차 칸 `ExtResource("tc_6"), ExtResource("d_day140")`의 `tc_6` → `td_6`, `ExtResource("d_day140")` **뒤의 모든** `tc_` → `td_`. 303행이 길어 Edit 대신 스크래치패드의 PowerShell 한 번(`d_day140` 자리에서 둘로 갈라 뒤쪽만 `-replace '"tc_', '"td_'`, UTF-8 BOM 없이 · 줄 끝 그대로)도 된다 | T420 ② ④ |
| | 3. 머리 날 여덟 | 구현자 | `data/days/day_140 · 145 · 150 · 154 · 159 · 163 · 168 · 171.tres` — 머리 칸(`300_head`) 다음을 2976 표의 꼬리 전부로, 쓰지 않게 된 ext_resource는 지우고 `load_steps`를 맞춘다 | T409 ⑤(`[tails_d, 139, 245]`) · T466 |
| | 4. 테스트 | 구현자 | 2977 — `tests/story_tables.gd` · `long_frame_tests.gd` · `week2_frame_tests.gd`(T189 ③ · T409 · `_act2_days_errors` · T467) · `chain_tests.gd`(T428 · T429) · **`tests/impact.psd1`**(v2, T2 ⓑ — 60행 `hand-act2-tails`의 `Glob`에 `'data/days/tail_d*'`를 `'data/days/tail_c*'` 다음에 더함, 59행 주석 끝에 "113b (decision 2973): tail_d* (days 139+) feed the same tests and the 500-day golden." 한 문장 — 113c · 116 · 119가 `tail_d*`만 고쳐도 storygold500 · `stage6_tests`가 골라지게) · 작업 0 ⑥에서 나온 곳 | 아래 C1 check · `impact.psd1`은 Grep `tail_d\*`가 60행에 섬 |
| | 5. check | 메인 | — | `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-096e2\tests\check.ps1 -Turn story113b -Budget 450` → 기대(v2, T2 ⓐ): **tests ALL PASS**(T409 · T420 · T189 · T428 · T429 · T456 · T460 · T466 · T467 · T406 · T404 · T426 포함) · UI DIFF 0 · 100일 storygold same · **storygold500만 DIFF**(`hand-act2-tails`가 `data/day_schedule.tres`로 `-Long` 없이도 storygold500을 고른다 — `check.ps1` 650행. 139일차부터 꼬리가 바뀌니 다른 것이 맞고, 다시 쓰기는 C2 작업 6). 그래서 이 걸음의 머리 줄은 `CHECK: OK`가 아니어도 되고, **storygold500 밖의 DIFF · FAIL이 0**이면 통과 — 그 DIFF의 처음 다른 날이 139 앞이면 실패(C2의 `EARLY`와 같은 뜻). `PARTIAL`이면 같은 명령을 다시. 실패가 이 계획의 단언이면 구현자에게 실패 줄을 넘겨 한 번 고침(C1b), 두 번째도 실패면 멈추고 메인이 2974의 차례를 다시 본다(아래 위험 R1) |
| **C2** 골든 · 걷기 | 6. 골든 다시 쓰기 | verifier(메인이 `wait_turn.ps1 -Name story113b`를 백그라운드로 받은 뒤, 한 번에 하나) | ⓐ `tests/golden/story_walk_500.txt`를 스크래치패드 `gold113b\before\`에 베낌 ⓑ `C:\godot\bravi-096e2\tests\run_story_walk.ps1 -Mode base -Long -Hands always -WriteGolden` ⓒ `C:\godot\bravi-096e2\tests\golden_day_diff.ps1 -Before <스크래치패드>\gold113b\before -After C:\godot\bravi-096e2\tests\golden -MinDay 139 -SkipFrame` → `golddays` 줄과 `RESULT` | `RESULT: OK`(139일차 앞 다름 0). `EARLY`면 새 골든을 ⓐ로 되돌리고 멈춘다(메인이 까닭 — 일정 칸이 139 앞에서 바뀜). 끝나면 `-Release` |
| | 7. 걷기 재기 | 메인 | `check.ps1 -Turn story113b -Budget 450 -Long` | `CHECK: OK`(storygold 셋 same · storylong OK). storylong 로그에서 손 여섯의 `walkfoe,<손>,99-198,*` · `walkfoeweek2,*` · `bandact,<손>,2,*` · 장 첫날 · `walkknot` 줄을 보고서 표로(바탕은 근거의 113 표 ③). 판정은 아래 "확인" |
| **C3** 문서 | 8. 문서 | 메인 | 아래 "문서" | Grep으로 각 줄이 섬 |
| 끝 | 9. 마지막 확인 | 메인 | `check.ps1 -Turn story113b -Budget 450 -Full -Long` | `CHECK: OK`(tests 477 ALL PASS · 걷기 골든 넷 same · OLD14 same · storylong OK · 상대 57 · 패턴 154 · UI DIFF 0). 커밋 뒤 HANDOFF "다음은 113c" |

**구현자(Sonnet)에게 넘길 것**: 이 계획의 경로 · 버전, 2974 · 2976 · 2977 절, 작업 1~4의 대상 파일. 범위는 `data/days/tail_d1~7.tres`(새) · `data/day_schedule.tres` · `data/days/day_{140,145,150,154,159,163,168,171}.tres` · `tests/story_tables.gd` · `tests/long_frame_tests.gd` · `tests/week2_frame_tests.gd` · `tests/chain_tests.gd` · `tests/impact.psd1`(59 · 60행만, v2)(+ 작업 0 ⑥이 짚은 줄)뿐 — `data/commissions/` · `scripts/` · 골든은 0줄. 지시문의 관례(`implementer-briefing`): 세션 밖 나무라 고칠 범위를 offset · limit으로 한 번 Read한 뒤 Edit, 고친 뒤 다시 읽지 않음, `week2_frame_tests.gd`는 위 줄 번호 범위만, 새 이름(`TAIL_D_FROM` · `tails_d` · `t467_*`)은 먼저 Grep, 범위 밖에서 걸리는 것은 고치지 않고 보고.

## 확인

- **C1**: 위 작업 5의 기대 줄(v2) — tests ALL PASS · UI DIFF 0 · 100일 골든 same이고 DIFF는 storygold500 하나. storygold500은 `-Long` 밖이어도 `hand-act2-tails`가 `data/day_schedule.tres`로 고르므로 C1에서 돈다(v1의 "돌지 않는다"는 틀림 — T2). C1 커밋은 골든을 다시 쓰기 전이라 그 DIFF를 안고 들어가고, C2 작업 6 · 7이 닫는다. storygold500 DIFF만으로 C1b · R1로 가지 않는다.
- **C2 — 걷기의 판정**(손 여섯, 바탕 = 113 보고서 표 ③):
  - 통과: always · half 모두 `walkfoe,…,99-198`의 06이 바탕보다 **10 이상** 적고(기대 ~42), 15가 **4 이상** 많다(기대 ~11). 나머지 넷 손은 적기만(같은 쪽이어야 함 — 다르면 보고서에 까닭).
  - 손 여섯 `walkfoeweek2` ≤ 6.
  - 띠: `bandact,<손>,2` 첫날과 6 · 7 · 8장 첫날이 바탕과 같다(모두 139 앞). `walkknot` always 168 · 171.
  - **03 · 07의 상한(v2, D1 (ㄹ))**: always · half의 `walkfoe,…,99-198`에서 03의 증가 ≤ **+6**(어림 0), 07은 바탕 이하(어림 −15). 앞 셋 칸이 는 01 · 11 · 14(어림 +15 · +17 · +9)는 각 바탕 + 어림 + 6 안. 넘으면 보고서에 그 상대 · 손 · 수를 적고 2974 표를 다시 본다(아래 "못 넘으면").
  - 다른 상대가 문턱 60을 넘지 않는다(어림 가장 큰 02 ~40). 넘으면 보고서에 적고 BACKLOG 113b-2(판 S-L-5 ⑦과 함께).
- **못 넘으면**(C1b 한 걸음까지, 커밋 없이 다시 재고 C2를 되풀이): 06 폭이 모자라면(어림 −29라 봇이 앞 셋을 거의 받지 않을 때뿐) 메인은 차례를 고치지 않고 숫자를 들고 멈춘다 — 보는 앞 셋의 06은 이미 둘이고 더 빼면 검산 ⑦ ~ ⑨의 짝을 다시 짜야 해서 새 검토가 든다. 15가 모자라면(어림 +9) R2(문)부터 본다 — 문 탓이 아니면 DD를 둘째 파일에 두는 일은 검산 ⑨의 DD 짝과 DD 없는 갈래의 앞 셋을 다시 짜야 해서 이 계획에서 하지 않는다. 03 · 07 상한을 넘으면 같은 까닭으로 고치지 않고 보고한다. 그래도 밖이면 멈추고 숫자를 들고 사용자에게(완료 기준을 바꾸지 않는다).
- **끝**: 작업 9의 기대 줄. `git diff --stat 18abeb0 -- scripts/ data/commissions/ data/opponents/`가 빈다.

## 문서(C3, 메인)

- `docs/DECISIONS.md` 2973~2977 한 줄씩 + 실행 줄(06 · 15의 99-198 수 손 여섯, `walkfoeweek2` 최댓값, 골든 처음 다른 날, check 열쇠, 다음 빈 결정 2978 · 테스트 T468).
- `docs/rules/day-and-reputation.md`(날의 목록 — "99일차부터 `tail_c*`" 줄)에 "139일차부터 `tail_d*`(113b)" 한 구절, `docs/rules/commissions.md`(102가 더한 `tail_c1~7` 구절)에 같은 한 구절.
- `docs/story/characters.md`: `## orsola`의 나오는 판 줄에 "`dance_dawn` — 139일차부터 꼬리 `tail_d1`"(Grep `dance_dawn`), `## emilio` · `## gasparo`에 `draper_proxy` · `bet_witness`의 꼬리 자리가 있으면 "113b-1로 미룸".
- `docs/BACKLOG.md`: 102-1 닫음(취소선 + "113b 2974 · 2975"), 새 **113b-1**(2975), 113b-2는 날 때만.
- `docs/plans/097-act2-roadmap.md` 306행 113b 줄에 "끝(…, 결정 2973~2977, `tail_d1~7`)", 317행 122 줄의 꼬리 구절(2975).
- `docs/HANDOFF_BOARDS.md` 판 S-L-5: 저장 150 · 164 · 165가 `tail_d`를 본다는 한 줄(작업 0 ⑦이면 다시 만듦), 물음 ②는 둘째 세트를 두고 묻는 것이 됨.
- `docs/PROGRESS.md` 끝, `docs/HANDOFF.md`(스토리 문단 "113b 끝 — 다음 113c", 앞 문단은 HANDOFF_HISTORY 머리로, 아래 "규칙 갈래에 알릴 파일"을 "규칙 갈래에게" 문단에), `CLAUDE.md` 9장 ①에 "113b(둘째 꼬리 `tail_d`) 끝" 한 구절, 보고서 `docs/reports/113b-second-tail-set.md`(꼬리 표 · 걷기 표 · 골든).

## 위험

- **R1 — 표의 검산이 T406 꼴의 갈래 하나를 놓침**: 문 자리의 사본(예: CM의 `milliner_hold_s2_pre_mask`, VX의 act 사본)이 앞 셋 · 이웃을 바꾸는 갈래. T466 · T467이 잡는다. 고침은 그 꼬리 안 차례 바꿈이고, 바꿀 때 2974의 ②(넓이) · ③(날 파일 앞 세 칸 — L을 맨 앞에 두지 않음) · 06 앞 셋 둘 · DD 맨 앞 · ⑦ ~ ⑨(상대 셋 이하 · 사흘 이음 없음 · 짝 겹침 없음)를 지키고 검산 줄을 보고서에 다시 적는다. 4 ~ 6번째끼리의 바꿈은 ⑦ ~ ⑨를 건드리지 않는다.
- **R2 — 15가 늘지 않음**: `zanobi_met`은 곁 `circuit_prudenza`를 맡아야 남는다. 걷기 손 여섯은 모두 맡는다(`_declines_now` — 거절은 `decline` 손뿐). 15가 +4에 못 미치면 R2부터 본다(`walkfoe`의 15가 그대로면 문 탓).
- **R3 — 걷기의 뒤 계획 기대가 움직임**: 113c · 113d(91~150일차 한 번뿐인 판)의 머리 날이 139~150일차에 서면 `tail_d`의 차례를 싣는다. 116 · 119의 머리 날도 T409 `[tails_d, 139, 245]`가 본다.

## 되돌림

- 막히면(C1b 뒤에도 C1 check 실패 · C2의 `EARLY` · 걷기 통과 못 함): `git log --oneline 18abeb0..HEAD`와 실패 줄을 보고서에 옮기고 `git reset --hard <이 계획 커밋>`(로컬 가지 · push 안 함), BACKLOG 113b-3 "둘째 꼬리 세트 — 실패 줄", 113c로 넘어갈지는 메인이 보고와 함께(113c는 `tail_c`를 그대로 실음).

## 규칙 갈래에 알릴 파일(HANDOFF "규칙 갈래에게" 문단으로)

- 이 가지가 고친 공용 파일: `tests/week2_frame_tests.gd`(`_act2_days_errors`의 셋째 인자 · T189 ③의 tail_d 갈래 · T409 창 · 새 T467), `tests/long_frame_tests.gd`(T420 ② ④), `tests/chain_tests.gd`(T428 · T429), `tests/story_tables.gd`(`TAIL_D_FROM`), `data/day_schedule.tres`(`load_steps` 297 → 304 · ext 일곱 · 139~518 칸), `docs/rules/commissions.md` · `day-and-reputation.md`(한 구절씩). 합칠 때 다시 셈: `load_steps`, 테스트 수 477.
- `tail_d`는 1막 되풀이 판 파일(`feather_cut` · `first_blood` · `variants/sister_hat` · `usurer_hand` · `bet_head` · `dance_shove` 등)을 그대로 싣는다. 규칙 갈래가 그 판의 **조건 클래스나 부위**를 바꾸면 T466 · T467(이웃 같은 틀)이 `tail_d`에서 걸릴 수 있다 — 합치는 쪽이 그 꼬리의 차례를 다시 본다. 덧조건 · 덤 주문을 얹는 것은 이 가지의 2963(되풀이 판에 얹지 않음)과 부딪히니 그때 알린다.

## 뒤 계획에 넘길 것

- **113c · 113d**: 139~150일차에 머리 날을 두면 그날 꼬리는 `tail_dK`(2976의 꼴 — 머리 + 그 칸 꼬리 − 머리 의뢰인, 묶음 밖 문 판 `dance_dawn`은 머리 날에 안 실음). 머리의 상대 · 틀이 그 꼬리 앞 두 묶음과 부딪히지 않게(2974 표의 앞 셋 칸). 141 · 148일차(d1)에 머리를 두면 DD가 빠져 15가 그만큼 준다 — 피하는 편.
- **113b2**(판 S-L-5 ② "지루하다"일 때): `tail_d`의 판 수를 늘림 — 새 되풀이 사본이 드는 계획.
- **116 · 119**: 150~235일차 머리 날은 `tail_d`를 싣고 T409 `[tails_d, 139, 245]`가 본다.
- **120**: 02 · 06 · 07의 늦은 단(200일차 언저리)이 서도 `tail_d`의 그 판은 T409 ④의 늦은 단 빼기(LATE_TIERS)로 그대로 통과한다 — 늦은 단 표에 줄을 더할 때 `tail_d` 창 끝(245)을 확인.
- **122 · 124**: 113b-1(`draper_proxy` · `bet_witness`, 193일차 뒤 다음 세트). 122의 막간 꼬리는 새 세트를 두지 않으면 `tail_d` 그대로.
- **123**: 06 빈도(이 계획의 실측) · 07 · 02 · 01(앞 셋 26 · 26 · 23일로 가장 잦은 셋)의 쏠림 여부를 2막 점검 표에.
- **판 S-L-5 ⑦**: "베아트리체가 잦다"는 이미 −29로 받았다. "브루노(02)가 잦다"면 `tail_d`의 L 넷(앞 셋 d2 · d4 · d6, 뒤 d5) 가운데 앞 셋의 하나를 DS로 — 덧고침, 그때 2974 검산 ⑦ ~ ⑨를 다시.

## 검토 대응 기록

- **1회차 D1**(06 자리를 03이 메움 · 사흘 이음 · 짝 겹침): 2974 표를 다시 짬 — 검산 ⑦(문 열린 갈래에서 상대 모두 파일 셋 이하, 문 닫힌 갈래는 산술 하한 5를 적음) · ⑧(묶음 갈래 이음 최대 2, d7 → d1 포함) · ⑨(짝 21개 모두 다름), 어림의 상대별 표(03 바뀜 0), 확인 C2의 03 · 07 상한, T467 ④, 2976 표.
- **1회차 T1**(L 맨 앞이 T409 ③에 걸림): 근거 ③의 정의를 "날 파일의 거르지 않은 앞 세 칸"으로, 2974 표에 그 열, 검산 ③, "보는 앞 셋"과 가름. L은 어느 파일에서도 맨 앞이 아니다. d2 맨 앞은 G(163 손 머리 뒤 손 판 없음).
- **1회차 T2**(C1에서 storygold500이 돈다): 작업 5 · 확인 C1의 기대를 "storygold500만 DIFF"로, 작업 4 · 구현자 넘김에 `impact.psd1` 59 · 60행(`tail_d*`).

## 사용자 결정 필요

없음 — 2973~2977은 메인이 대신 고른다(되돌리기 쉬움). 판 S-L-5의 답(② · ⑦)은 113b2 · 덧고침으로 받는다.
