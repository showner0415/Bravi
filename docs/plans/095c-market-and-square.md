# 계획 095c — 장터와 광장: 실비오 S1 · 멧돼지와 마테오 S1, 판 둘 + 소식 하나

- 계획 번호: 095c(095의 덧계획 — 2701이 나눈 셋째 조각, 095 묶음의 마지막) · 버전 **v2** · 2026-12-11(v1 → v2: 1회차 검토 D1 · T1 — 끝의 "검토 대응")
- 개발 단계: 6단계 뒤의 메인 스토리 묶음(진행 중 ①). 로드맵 `docs/plans/091-long-run-roadmap.md`의 095 줄 · 메인이 대신 고르는 묶음.
- 작업 나무: `C:\godot\bravi-095`, 가지 `story-095b`(HEAD `7a72b70` — 095b 끝). `C:\godot\bravi`(096e2 갈래)는 읽지도 고치지도 않는다.
- 번호: 결정 **2725~2739**, 새 테스트 ID 0 · 새 테스트 파일 0(같은 ID의 표 · 줄 · 수 · 명단만 — T410 · T490 · 규칙 갈래 ④ · 상대별 명단).

## 사용자에게 물을 것

- **없다.** 단계를 넘지 않고(091 안), 묶음 범위(2701의 095c 줄)를 바꾸지 않는다. 날 · 상대 · 조건 · 소식과 멧돼지 판의 자리(BACKLOG 095b-1 — (가))는 메인이 위임한 고름이다.
- 다만 095 계획의 "사용자 결정 필요 1"(2701 — 인물을 잇는 판이 넷 + 소식으로 모자라면 095d)은 이 계획이 잰 `walkratio`로 보고서 5번에 넘긴다(2735). 095d는 이 계획에 넣지 않는다.

## 근거

- **095 계획 v1** 60~68행(조각 표 — 095c: 실비오 S1 · 놀라움 × 06, 멧돼지 · 마테오 S1 · 놀라움 × 09, 문 없음), 2701(판 넷 + 소식, 095c가 1막 창 비율을 재고 모자라면 095d 제안), 2704(`boar_drive`의 날은 12~14 그대로, "095c의 새 멧돼지 판도 높은 단을 한 번 더 보인다"), 2707(실비오 · 멧돼지 S1은 **문 없음 · 한 글** — `market_silvio` · `boar_drive`에 `success_flags`를 더하지 않고 결과를 말하지 않는다, 그래서 `boar_drive` 파일(R08e 몫)을 열지 않는다), 166행(복선 두 문장 — `boar_drive` "비키지 말고 가슴께를 먼저 찌르면 멈춰 선다더군요", `saffron_hand` "반죽할 손이니 깊게는 마십시오"), 170~184행(뼈대의 095c 칸 · 공통 · 골든).
- **095b 계획 v1**(`docs/plans/095b-dyers-folk.md`): 이 계획의 꼴 그대로 — 머리 날 파일(꼬리 사본 + 머리, 2715), 날 고르기의 규칙과 표(2714), 소식(2716), 글 표(2717), 노트(2718), 표 · 테스트(2719), 골든 · 걷기(2720), 2722(79~91에서 095c가 쓸 수 있는 머리 날은 83 하나 — 실비오 × 06은 83에만, 멧돼지 × 09는 (가) · (나) · (다)), W1 · W2.
- **095b 보고서**: 걷기 V0 · V1 `band` · `bandend` · `walkchain` · `walkknot` 다름 0(80 · 85는 반반 손의 5장 · 엔딩 창 안이었는데도 엔딩 always 60 · half 81 · halfb 78 그대로), `walkratio` 1-98 always 87/294(30%) · half 1-end 85/243(35%) · always 1-end 72/180(40%), `tale_walk_100_nostory`도 바뀜(문 없는 판이면 당연), 확인 ①②를 끝까지 못 돌림(BACKLOG 095b-2 — 마지막 트리에서 한 번).
- **BACKLOG** 950~953행: 095-1(바꾼 한마디의 화면 — 창에서 못 봄), 095-2(1막 창 비율 → 095c가 잼), 095b-1(멧돼지 판의 자리), 095b-2(확인 ① 대신).
- **노트** `docs/story/characters.md`: `silvio`(419~431행 — S1 426행은 "첫 문단만 market_silvio의 해냄 플래그로 가른다"로 적힘 〔노트만 → 095〕, 놀라움 430행 "바랜 띠를 제 값으로 다시 물들여 베아트리체에게 보낸다", 장점 "조심스러운 셈"), `boar`(248~261행 — 속 251행 〔비침〕, S1 255행 두 갈래 〔노트만 → 095〕, 놀라움 259행 "장부를 든 마테오 앞에 멈춰 선다 — 칼이 아니라 비키지 않은 몸 앞에서", 칼과 사연 260행 "가운데 중단을 맞받아 찌르면 … 조준 표는 머리 · 몸통 · 다리뿐", 단 15~21일차), `matteo`(391~403행 — 속 394행 〔비침〕 "거절의 줄이 … 제가 서야겠죠", S1 398행 〔노트만 → 088〕에 095 몫이 두 갈래로 적힘), `beatrice`(144행 나오는 판).
- **자리 표** `docs/story/characters-audit.md`: 15행(열 차례 — 판 · 문턱 · 겉 · 속 · 장점 · 놀라움 · S0 · S1 · 칼과 사연), 41행(boar 판 2 · 속 △ · 놀라움 × · S1 × — "문턱까지 1은 배정 없음"), 51행(matteo 판 3 · 속 △), 53행(silvio 판 4 · 놀라움 × · S1 ×), 56행(멧돼지는 문턱 4에 하나 모자람), 68행(095 배정 줄).
- 코드 · 데이터로 확인한 것(이 파일을 쓸 때, HEAD `7a72b70`):
  - **일정의 칸**(`data/day_schedule.tres` 202행): 61~78일차 = d61 · d62 · d63 · d64 · `tl_2` · d66 · d67 · `tl_5` · d69 · `tl_7` · `tl_1` · d72 · d73 · d74 · `tl_5` · `tl_6` · `tl_7` · d78, 79 `tb_2` · 80 d80 · 81 `tb_4`. 꼬리의 위상은 15~78일차 `tail_((n − 15) mod 7 + 1)`, 79~98일차 `tail_b(같은 식)`. **61~78의 빈 날은 65(`tail_2`) · 68(`tail_5`) · 70(`tail_7`) · 71(`tail_1`) · 75(`tail_5`) · 76(`tail_6`) · 77(`tail_7`)**. 83일차는 `tb_6`.
  - `load_steps=187`, 날 ext 마지막 `d_day85`(37행), 이야기 ext 마지막 `t_washer_bank`(178행), 소식 ext 마지막 `n_washer_downstream`(198행), `tales` 203행(끝 `ExtResource("t_washer_bank")])`) · `news` 206행(끝 `ExtResource("n_washer_downstream")])`).
  - **꼬리의 앞 판**(의뢰인 × 상대 · 틀): `tail_2` = `draper_apron` 셋(에밀리오 × 07 | 04 **몸통**) → `usurer_hand` | `_s1_done`(비토리오 × 06 손) → `legs_only` 셋. `tail_5` = `bet_head`(가스파로 × 07 머리) → `feather_cut`(클라라 × 01 모자) → `first_blood_usurer` 셋(비토리오 × 03 첫 피). `tail_6`(16판, `load_steps` 19, 이름이 `commissions` 줄 앞 넷과 같은 차례) = `dance_shove` | `dance_shove_s1_done`(오르솔라 × 07 | 05 팔) → `first_blood`(에밀리오 × 01 첫 피) → `sister_hat` 셋 → `first_blood_usurer` 셋 → `throw_bet` 셋 → `milliner_hold_pre_mask` → `clara_mask` 셋. `tail_7` = `bet_head` → `first_blood_usurer` 셋 → `legs_only` 셋. `tail_1` = `usurer_hand` | `_s1_done` → `first_blood` → `legs_only` 셋. `tail_b6`(17판, `load_steps` 20) = `dance_shove` | `dance_shove_s1_done` → `first_blood_pre_gown`(에밀리오 × 01 첫 피) | `draper_gown`(에밀리오 × 12 손) → `sister_hat` 셋 → `first_blood_usurer` 셋 → `throw_bet` 셋 → `milliner_hold_pre_mask` → `clara_mask` 셋. 꼬리에 실비오 · 마테오의 판은 없다(머리 날 파일은 꼬리 전체 사본 + 머리).
  - **열쇠**(T404 `_combo_key` — 조건 스크립트 + 부위 + 상대): 06 = 모자(`sister_hat` 셋) · 받아 주기(`milliner_hold` 셋) · 져 주기(`after_baker`) · 손(`usurer_hand` 둘) · 팔(`rival_milliner` · `lace_2`) · 대련(`pair_baker`) · 머리(`easter_feud`) · 몸통(`draper_silk`) · 다리(`dojo_2`) · 첫 피(`market_silvio`) — **06의 무장 해제는 0**. 09 = 모자 리본(`boar_drive`) · 받아 주기(`relic_2`) — **09의 몸통은 0**(09의 조준 표는 머리 · 몸통 · 다리뿐이라 팔 · 손 · 무장 해제는 걸 수 없다).
  - **09의 단**(`data/opponents/opponent_09.tres` 363~410행): `tier_2` 15 · `tier_3` 19 · `tier_4` 21일차 — **21일차부터 끝 단(4단)**. 06은 096d2의 7단(57일차부터).
  - T349 ④ 낱말 표(`tests/habit_tests.gd` 595행): 06 "챙", 09 "뺌"(낱말 검사를 뺌 — 그래도 `relic_2`처럼 첫 문단에 버릇을 귀띔한다). `NO_COMMON_HINT` [2, 3, 4, 7] — 09는 "크게 휘두"를 써도 된다.
  - 무장 해제 조건 칸(`data/commissions/chains/wedding_1.tres` 10~16행): `disarms_needed 3` · `min_margin 0.5` · `hit_penalty 40` · `graze_penalty 0` · `partial_scores (0, 20, 40)`, 자세 칸 없음(상대 제 값). 몸통 조건 칸(`chains/relic_3.tres` 10~14행): `target_part 2` · `graze_penalty 0` · `hit_penalty 30`, 자세 칸 7 · 3, 무대 `piazza`.
  - T490(`tests/score_script_tests.gd`): `ROW_COUNT 78`(18행) · `KIND_COUNT 10`, 무장 해제 사건 `disarm_ok` · `disarm_bad`(105~113행 — 해냄 win 100 · 실수 timeout 20), 몸통 `relic_3` 줄(145~148행 — 해냄 `[_attack(5.0, AR.GRAZE, PART.HEAD), _attack(9.0, AR.HIT, PART.TORSO)]` win 100 · 실수 `[_attack(5.0, AR.HIT, PART.HEAD), _attack(9.0, AR.HIT, PART.TORSO)]` win 70), 095b 블록 194~200행 · "티 안 나게 지기" 주석 201행.
  - T410(`tests/chain_tests.gd`): `ONE_OFFS` 20행(열한 줄 — `customs_dice: 72`가 끝), `GATED_ONE_OFFS` 22~24행(다섯 줄). `_once_errors`(940행): 의뢰는 `variants/`, 그날 날 파일의 **첫째**, 다른 날 파일에 없음, `decline_returns` · `decline_wait_days` · `until_day` 0, 문 없는 판은 `_gate_errors(id, c, "")`.
  - T409(`tests/week2_frame_tests.gd` 1610행): 머리 날 파일 = 머리 + 그날 꼬리 − 머리 의뢰인을 **15~78일차는 `tail_*`, 79~98일차는 `tail_b*`**로 다시 짓는다 — 61~78의 머리 날 파일도 같은 검사를 받는다(096d2의 `day_66` · `day_73`과 같음).
  - T426 ⑤ 라(`tests/character_tests.gd` 863행): `late_base`는 `tail_b*`에만 — `tail_*` 사본인 61~78의 머리 날 파일에는 `late_base`가 없어 걸리지 않는다.
  - 소식(`scripts/story/story_text.gd` 279 · 286 · 292행): 마지막 장(5장) 뒤에는 둘 수 없고, `wait_days`는 1~(다음 장 첫날 − 이 장 첫날 − 2), 열쇠가 다시 오는 날 금지. 4장 `scar`의 빈 자리는 095b가 5를 쓴 뒤 **6 하나**(2716).
  - 상대별 정확한 명단: `tests/second_opponent_tests.gd` 162행(06) · 166행(09 — `["boar_drive.tres", "relic_2.tres"]`), `tests/sixth_opponent_tests.gd` 232~233행(06을 거는 의뢰 열여섯 — 디렉터리 차례 chains → story → variants, 이름순), `tests/ninth_opponent_tests.gd` 612~618행(⑥ "09를 거는 의뢰는 relic_2 · boar_drive 둘뿐" — 기대 `["relic_2.tres", "boar_drive.tres"]`), `counter_art_tests.gd` `PORTRAITS`(27행에 095b 줄) · `stage_tests.gd` `ASSIGNED`(33행에 095b 줄).
  - 이름 `silvio_band` · `boar_ledger` · `boar_feast` · `day_76` · `day_83` · ext id `d_day76` · `d_day83` · `t_silvio_band` · `t_boar_ledger` · `n_boar_feast`, 결정 2725~2739 — 저장소에 0건(골든 밖).

## 목표와 범위

이번 작업으로 확인할 결과:

1. **멧돼지 · 마테오 S1이 판으로 선다**: 모든 손의 76일차 첫 손님으로 길드장의 아들 마테오가 와서, 축일에 한 번 더 여는 광장 몰이에 지난 축제의 그 멧돼지가 풀리는데 엊그제 우리에서 풀린 짐승이 장부를 들고 비키지 않은 제 앞에서 멈춰 섰다고 말하고(놀라움), 이번 리본은 제 손으로 풀 테니 가슴께를 먼저 찔러 세워 달라고 청한다(× 09 몸통 유효타만). 사연은 `boar_drive`의 결과(리본을 끊었는지)를 말하지 않는다.
2. **실비오 S1이 판으로 선다**: 모든 손의 83일차 첫 손님으로 향신료 상인 실비오가 와서, 베아트리체가 제 사프란 물감에 바랬다던 모자 띠를 제 돈으로 다시 물들였는데(놀라움 — 셈 밖의 값) 거저 받는 모양은 못 하겠다는 그녀의 칼만 장터 앞에서 떨궈 달라고 청한다(× 06 무장 해제). 사연은 `market_silvio`의 결과를 말하지 않는다.
3. **소식 하나**(`boar_feast`): 4장 첫날 + 6일 폐점에 "길드가 축일에 광장 몰이를 한 번 더 연다"가 모든 손에 선다(76일차 판의 앞 귀띔 · 멧돼지의 판 셈 +1).
4. 두 판은 문이 없어 모든 손의 76 · 83일차 첫째다. 두 의뢰 모두 `success_flags` · `sets_flags` · `requires_flags` · `excluded_flags` · 짝 없음.
5. 새 의뢰 둘이 T490 대본 채점 줄로 점수 띠를 지난다(봇 단계 0).
6. 걷기로 1막 창의 `walkratio`(30~40% — 081 2320)를 재어 보고서에 적는다(BACKLOG 095-2). 모자라면 095d 제안을 보고서 5번에.
7. 문서까지 쓴 마지막 트리에서 `check.ps1 -Turn story-095c -Budget 450 -Steps storygold500` → `CHECK: OK`, 이어서 095 묶음 끝의 `-Full -Long`(`storylong` 포함) → OK. 골든의 처음 다른 날은 76이고 새로 나타나는 판 이름은 `boar_ledger` · `silvio_band`뿐이다.

범위 밖: 095d(판을 더 세우기), `boar_drive` · `market_silvio` · `saffron_hand` 파일(0줄), 덧조건(`modifiers` — 2737), 새 그림 · 무대 · 상대 파일 · `scripts/` · 봇 단계 · 이벤트 골든 0, 테스트 함수 0줄(표 · 줄 · 수 · 명단만 — 명단은 기대 배열 · 메시지 · 그 함수 머리 주석의 한 줄).

## 설계 결정

2725. **이 계획의 폭**(대신 고름 — 2701의 095c 줄 안): 의뢰 둘(`variants/`), 이야기 둘(`data/tales/`), 머리 날 파일 둘(새 — 하나는 61~78의 `tail_*` 날, 2729), 소식 하나(새), 일정의 칸 둘 · ext 다섯 · `tales` 둘 · `news` 하나, 노트 넷(실비오 · 멧돼지 · 마테오 · 베아트리체 — 끝은 나오는 판만), 표 · 명단 · T490 줄 · 규칙 갈래 ④의 수, 실제 일정 골든 넷. 되돌리기: 쉽다("되돌리기").

2726. **문의 꼴 — 2707 그대로 문 없음 · 한 글**: 두 의뢰 모두 플래그 칸을 두지 않는다(T410 `ONE_OFFS` — `_gate_errors(id, c, "")`). 글은 `market_silvio` · `boar_drive`의 **사연**이 세운 일(장터에서 띠가 바랬다며 조례를 읊은 다툼, 축제 마지막 날 광장에 푼 멧돼지)만 되받고 그 판을 맡았는지 · 이겼는지는 말하지 않는다. 두 판의 거절 = 플래그 없음. 노트의 "첫 문단만 해냄 플래그로 가름"(silvio 426 · boar 255 · matteo 398행)은 2733이 이 꼴로 고친다. 테스트 함수 0줄. 되돌리기: 쉽다.

2727. **실비오의 판 `silvio_band`**(대신 고름 — 상대 · 조건 · 값):

| 날 | 누가 | 왜 지금 우리 가게에 오는가 | 무엇을 걸고 | 조건 × 상대 · 무대 | 노트의 어느 칸 |
|---|---|---|---|---|---|
| 83(`tail_b6`) | 향신료 상인 실비오 | 장터의 다툼 뒤로도 바랜 채 남은 베아트리체의 모자 띠를 제 돈으로 다시 물들였다. 그녀는 거저 받는 모양은 못 한다며, 장터가 보는 앞에서 칼을 떨궈야 받겠다 한다 | 다시 물들인 띠(셈에 없는 값)와 내일도 같은 장터에 설 이웃의 낯 | **무장 해제 × 06 베아트리체**(새 열쇠) · 광장 | S1 · 놀라움(〔노트만 → 095〕 → 〔판〕), 장점이 곧 약점(조심스러운 셈 — `saffron_hand`의 "반죽할 손이니 깊게는 마십시오"를 이번엔 남의 손에 "띠를 꿰맬 손이니 깊게는 마십시오"로 되받는다) |

- 상대: 2714 · 2722 그대로 베아트리체(× 06) — 노트의 S1 · 놀라움이 그녀를 향한다. 06은 096d2의 7단(57일차부터 — 늘 빈 고리로 내밀던 왼 위 첫 칸이 진짜로 온다)이라 83일차 판이 그 단을 일정 밖 한 번 더 보인다. v2: 83일차의 06은 `tier_7`(`opponent_06.tres` 624~627행, `from_day = 57`)이고 그 `root_t7`의 변주 일곱 가운데 `route_shown` · `route_shown_low`(571~603행 — 첫 타에 `feint`가 없다)가 처음 내민 왼 베기를 진짜로 보낸다. 그래서 사연 첫 문단에 "요즘은 처음 내민 칼도 더러 진짜입니다"를 둔다 — `rival_milliner`의 "처음 내민 쪽을 덥석 막지 마세요"로 배운 읽기가 받아넘기기 셋이 필요한 이 판에서 함정이 되는 것을 미리 귀띔하고, 늘이 아니라 "더러"(일곱 가운데 둘)라 데이터의 사실과 맞는다.
- 조건을 고른 까닭: 06의 열쇠 열 가운데 남은 것은 무장 해제뿐이다(근거). 뜻도 맞다 — "칼을 떨군 빈손에 띠를 쥐여 준다"가 셈하던 사람이 셈 밖의 값을 내는 장면이고, 베아트리체의 겉(체면 — 장터가 보는 앞)과 속(못된 이웃 소리를 벗음)이 "거저 받지는 않는다"로 함께 선다. 무장 해제는 받아넘긴 직후 손이라, 진짜 오는 칼을 읽어 받는 관찰의 판이 된다(`market_silvio` "정말 오는 칼만 받으십시오" — 원칙 4).
- 칸: 조건 sub_resource는 `chains/wedding_1.tres` 그대로(`disarm_condition.gd` · 3 · 0.5 · 40 · 0 · 0/20/40), 자세 칸 없음(상대 제 값 — wedding_1 · relic_4와 같음). 값(임시): 보수 50 · 팁 20 · 평판 `{"accept": 1, "success": 3, "fail": -1, "win": 1}` · 흥정 별 3(장사꾼의 셈 — `saffron_hand`와 같음). 무대 광장(`piazza` — 장터, `saffron_hand`와 같음) · 그림 `silvio.png`. 상대 `opponent_06.tres`.

2728. **멧돼지 · 마테오의 판 `boar_ledger`**(대신 고름):

| 날 | 누가 | 왜 지금 우리 가게에 오는가 | 무엇을 걸고 | 조건 × 상대 · 무대 | 노트의 어느 칸 |
|---|---|---|---|---|---|
| 76(`tail_6`) | 길드장의 아들 마테오 | 길드가 축일에 광장 몰이를 한 번 더 연다(지난 축제의 그 멧돼지). 엊그제 우리에서 풀린 짐승이 장부를 든 채 비키지 않은 그의 앞에서 멈춰 섰다. 이번 리본은 제 손으로 풀겠다고 아버지께 말했다 | 축일 몰이의 리본(그가 손으로 푼다)과 길드의 값 | **지정 부위 몸통 · 유효타만 × 09 멧돼지**(새 열쇠) · 광장 | 멧돼지 S1 · 놀라움 · 속(〔비침〕 → 〔판〕), 마테오 속(〔비침〕 → 〔판〕) |

- 조건을 고른 까닭: `boar_drive`의 복선 "비키지 말고 가슴께를 먼저 찌르면 멈춰 선다더군요"를 판이 되받는다 — 노트의 칼과 사연(예비 동작 안에 가운데 중단을 맞받아 찌르면 그 길이 끊긴다)이 그대로 조건이 된다. 09의 남은 열쇠(머리 · 몸통 · 다리 · 첫 피 · 대련) 가운데 몸통만 "멈춰 세움"의 말이고, 머리 · 다리는 축일 뒤 숲으로 돌려보낼 짐승을 다치게 하는 판이라 버렸다. 유효타만 판이라 사연은 스침을 금하지 않는다(금지는 "베다"로 — 규칙 문서 61행).
- 2704의 "높은 단을 한 번 더": 09는 21일차부터 끝 단(4단)이라 76일차 판은 4단이다. `relic_2`(67일차 4단)는 `chain.relic.1`이 선 손에만 서므로, 순례 연계를 못 탄 손에게는 이 판이 4단의 멧돼지를 처음 보이는 자리다 — 2704는 (가)로도 선다(2729).
- 칸: 조건 sub_resource와 자세 칸(7 · 3)은 `chains/relic_3.tres` 그대로(몸통 · 유효타만, 다른 부위 유효타 -30), `opponent_wears_hat` 없음(리본은 마테오가 손으로 푼다 — 모자 칸을 쓰지 않는다). 값(임시): 보수 55 · 팁 25 · 평판 `{"accept": 1, "success": 3, "fail": -1, "win": 1}` · 흥정 별 2(`boar_drive`의 값 그대로, 평판만 한 번뿐인 판의 꼴). 무대 광장(`piazza` — 몰이의 자리) · 그림 `matteo.png`. 상대 `opponent_09.tres`.

2729. **날 — 실비오 83, 멧돼지 76(BACKLOG 095b-1의 (가))**(대신 고름. 규칙은 095b 2714 그대로 — 머리가 선 줄 · 뺀 줄 모두 앞 셋 같은 상대 없음(T406 ③) · 이웃한 같은 틀 없음(T406 ④) · 날 파일의 거르지 않은 앞 셋에 져 주기 없음(T409 ⑥) · 앞 셋에 의뢰인이면서 상대인 사람 없음(T429) · 한 날에 한 번뿐인 판 하나이고 그날의 첫째(T410) · 92~98 금지(T420 ③) · `late_base` 꼬리 금지(T426 ⑤ 라)):

- **실비오 × 06(무장 해제)** — 2722 그대로 83(`tail_b6`): 앞 셋 06 · 07 | 05 · 01 | 12, 무장 해제 → 팔(다른 틀), 거르지 않은 앞 셋 `silvio_band` · `dance_shove` · `dance_shove_s1_done`(져 주기 없음), T429 실비오 · 오르솔라 · 에밀리오 / 베아트리체 · 굴리엘모 | 05 · 01 | 12. 됨.
- **멧돼지 × 09(몸통)** — 61~78의 빈 날 일곱을 센 표(지금 트리):

| 날(꼬리) | 앞 셋(머리 · 둘째 · 셋째) | T406 ④(머리 → 둘째) | 그 밖 | 고름 |
|---|---|---|---|---|
| 65(`tail_2`) | 09 · 07 \| 04 · 06 | 몸통 → `draper_apron` 몸통 — **같은 틀** | — | 안 됨 |
| 68(`tail_5`) | 09 · 07 · 01 | 몸통 → 머리 | `relic_2`(67) 바로 다음 날 — 순례 손에 09가 이틀 잇달아 | 안 씀 |
| 70(`tail_7`) | 09 · 07 · 03 | 몸통 → 머리 | 앞뒤 69 · 72가 머리 날(머리 날이 몰림) | 예비 |
| 71(`tail_1`) | 09 · 06 · 01 | 몸통 → 손 | 06이 앞 셋에 — 83일차 06과 겹쳐 06이 잦아짐 | 예비 |
| 75(`tail_5`) | 09 · 07 · 01 | 몸통 → 머리 | 74가 머리 날 | 예비 |
| **76(`tail_6`)** | 09 · 07 \| 05 · 01 | 몸통 → 팔 | 거르지 않은 앞 셋 `boar_ledger` · `dance_shove` · `dance_shove_s1_done`(져 주기 없음), T429 마테오 · 오르솔라 · 에밀리오 / 멧돼지 · 굴리엘모 \| 05 · 바르톨로, `relic_2`와 9일 사이, 앞뒤 75 · 77이 꼬리 날(머리 날 74 · 78 사이 한가운데) | **`boar_ledger`** |
| 77(`tail_7`) | 09 · 07 · 03 | 몸통 → 머리 | 78이 머리 날 | 예비 |

- (가)가 서는 까닭: 테스트 규칙으로는 70 · 71 · 75 · 76 · 77이 모두 되고, 76이 머리 날이 몰리지 않고 06 · 09의 간격도 가장 넓다. 2704의 단(21일차부터 4단)은 61~78 어디서나 끝 단이라 "높은 단을 한 번 더"가 76에서도 선다. 그래서 (나)(T426 ⑤ 라를 넓힘 — 테스트 함수 한 줄 + 어김 단언)와 (다)(095d로 미룸)는 쓰지 않는다.
- 풀어 주는 것: 095 뼈대 183행 "공통"의 "79일차 뒤 머리 날 파일"을 이 판 하나만 푼다. 그 줄의 뜻(높은 단 · 반반 손의 5장 띠 피함) 가운데 단은 위처럼 서고, **5장 · 엔딩 창은 피하지 못한다** — 61~78의 빈 날은 65를 빼면 모두 반반 손의 5장 띠(68~78) 안이다. 095b가 80 · 85(같은 창 안)를 써도 V1의 `band` · `bandend` · `walkchain` · `walkknot` 다름이 0이었고(장의 열쇠는 머리와 따로 선다), 이 판도 그날의 첫째라 같은 결과가 기대다 — 걷기로 본다(W2). 다르면 멈추고 메인이 고른다(그때의 길은 (나) — 86 · 88 · 89 · 91은 창 밖이다. 테스트 함수를 여므로 계획 v2로).
- 차례: 두 판은 서로를 말하지 않아 차례가 이야기에 걸리지 않는다. 모든 손의 79~98 머리 날에 83이, 61~78에 76이 더해진다(`knot.dyers` 손의 79~91은 80 · 83 · 85 · 87 · 90).
- 작업 0e가 꼬리 파일로 이 표를 다시 센다. 다르면 C1a 전에 멈추고 메인이 고른다.

2730. **자리 · 날 파일 · 일정**(095b 2715의 꼴):
- 의뢰 `data/commissions/variants/boar_ledger.tres`(`chains/relic_3.tres`를 떠서) · `silvio_band.tres`(`chains/wedding_1.tres`를 떠서) — 상대 · 무대 · 그림 ext를 바꾸고, 원본 끝의 플래그 줄(`sets_flags` · `requires_flags` · `excluded_flags`)은 **모두 지운다**. 이야기 `data/tales/boar_ledger.tres`(`from_day 76`) · `silvio_band.tres`(`from_day 83`) — `data/tales/porter_price.tres`의 꼴(`chain` · `chapter` 빔, `until_day` · `decline_returns` · `decline_wait_days` 0).
- 날 파일(새, `base_guests 5`): 꼬리 파일을 복사해 머리를 맨 앞에 넣는다(손으로 옮기지 않는다). 꼬리에 두 의뢰인의 판이 없어 빼는 판은 0.
  - `data/days/day_76.tres` = `boar_ledger` + `tail_6`의 목록 전부(16). ext id `107_boar_ledger`, `load_steps` 19 → **20**.
  - `data/days/day_83.tres` = `silvio_band` + `tail_b6`의 목록 전부(17). ext id `108_silvio_band`, `load_steps` 20 → **21**.
  - 기대(T409 ⑤가 꼬리에서 다시 지음 — 76은 `tail_*` 세트, 83은 `tail_b*` 세트): `day_76` = boar_ledger · dance_shove · dance_shove_s1_done · first_blood · sister_hat · sister_hat_s1_kept · sister_hat_s1_failed · first_blood_usurer · first_blood_usurer_s1_kept · first_blood_usurer_s1_failed · throw_bet · throw_bet_s1_kept · throw_bet_s1_failed · milliner_hold_pre_mask · clara_mask · clara_mask_s1_kept · clara_mask_s1_failed, `day_83` = silvio_band · dance_shove · dance_shove_s1_done · first_blood_pre_gown · draper_gown · (그 뒤 `day_76`의 다섯째부터 끝까지와 같은 열셋). 표와 꼬리 파일이 다르면 꼬리 파일이 맞다 — 보고.
- 일정(`data/day_schedule.tres`): ext 다섯 — `d_day76` · `d_day83`(`d_day85` 37행 뒤), `t_boar_ledger` · `t_silvio_band`(`t_washer_bank` 178행 뒤), `n_boar_feast`(`n_washer_downstream` 198행 뒤). `load_steps` 187 → **192**. `days`의 76 · 83번째 칸(인덱스 75 · 82) `ExtResource("tl_6")` · `ExtResource("tb_6")` → `ExtResource("d_day76")` · `ExtResource("d_day83")`. `tales` 끝에 둘(날 차례 — `t_boar_ledger` 먼저), `news` 끝에 하나. 그 밖의 칸 · `loop_from` · `chapters` 0 변경.
  - `days` 한 줄은 8KB가 넘어 095b의 꼴로 한다: 스크래치패드의 PowerShell이 옛 줄을 `ExtResource(...)` 칸으로 나눠 인덱스 75 · 82만 바꾸고, 바꾼 칸이 정확히 둘이며 바꾸기 전 값이 `tl_6` · `tb_6`이었는지를 단언해 출력한 뒤 `ReadAllText` · `WriteAllText`로 쓴다(`tl_6`은 다른 날에도 있으니 글자 바꾸기로 하지 않는다). `tales` · `news` 줄은 Edit(끝 `ExtResource("t_washer_bank")])` · `ExtResource("n_washer_downstream")])`가 하나씩뿐). Bash의 python은 쓰지 않는다. `git diff`로 바뀐 줄이 `load_steps` · ext 다섯 · `days` · `tales` · `news`뿐인지 본다.

2731. **소식 하나 — `boar_feast`**(대신 고름 — 뼈대가 "필요하면 하나"로 맡김):
- `data/story/news/boar_feast.tres`: `after_chapter = &"scar"`, `wait_days = 6`, `needs_end = ""`, `requires_flags = []`, `excluded_flags = []`.
- 둔 까닭: ① 76일차 판의 "축일에 몰이를 한 번 더 연대요"를 앞서 귀띔한다(소식이 판보다 먼저 — 늘 해냄 손은 52일차 언저리). ② 자리 표의 멧돼지는 판 둘(`boar_drive` · `relic_2`)에 이 계획의 판 하나로 3이라 문턱 4에 하나 모자라고 배정이 없다(56행). 이름이 낱말 머리로 든 소식("멧돼지를")이 판 셈 +1이라 문턱에 닿는다. 파일 하나 · ext 하나 · `news` 한 칸, 테스트 0줄.
- 자리의 까닭: 소식은 5장 뒤에 둘 수 없다(`story_text.gd` 279행). 4장 `scar`의 빈 자리는 095b가 5를 쓴 뒤 6 하나(열쇠 `scar_nino`가 다시 오는 날 2 · 4, 나머지는 쓰임 — 095b 2716). 76일차 앞이어야 뜻이 서는데, 4장 첫날은 5장 첫날(60 — 반반 손은 그보다 늦음)보다 앞이고 반반 손의 5장 띠가 68~78이라 4장 첫날 + 6은 76보다 앞이 기대다 — 걷기의 `walknews`로 본다(W4).
- 자리 표의 셈(낱말 머리): `boar_feast` 멧돼지 +1. 그래서 멧돼지는 뼈대의 2 → 3이 아니라 **2 → 4**다(판 하나 + 소식 하나).
- 되돌리기: 쉽다(파일 · ext · `news` 한 칸 · 노트 한 구절 — 멧돼지는 3/4로 돌아간다).

2732. **글**(초안 — 값 · 글은 임시. 구현자가 그대로 넣고 T117 · 한마디 길이(정산 56 · 흥정 44) · 소식 60자 · 버릇 귀띔으로 잰다. 넘치면 고치지 말고 보고 — 메인이 줄인다):

| 의뢰 | 사연(첫 문단 / 둘째 문단) | 해냄 | 못 해냄 | 부분 | 돌려보냄 | 흥정 받음 / 거절 |
|---|---|---|---|---|---|---|
| `boar_ledger`(해요체 — `boar_drive` 그대로) | 길드장의 아들 마테오예요. 길드가 축일에 광장 몰이를 한 번 더 연대요. 지난 축제의 그 멧돼지로요. 엊그제 우리에서 그 짐승이 풀렸는데, 장부를 들고 서 있던 제 앞에서 멈춰 섰어요. 비키지 않았을 뿐인데요. 세 번 막히면 엄니를 크게 휘두르는 짐승이에요. / 이번 리본은 제 손으로 풀겠다고 아버지께 말씀드렸어요. 저는 장부를 든 채 비키지 않을 테니, 가슴께를 먼저 찔러 세워 주세요. 머리나 다리를 베면 길드가 값을 깎아요. 축일이 끝나면 숲으로 돌려보낼 짐승이거든요. | 가슴께에 한 번, 짐승이 제 앞에서 멈춰 섰어요. 리본은 제 손으로 풀었습니다. | 짐승이 멈추지 않았어요. 그래도 저는 비키지 않았습니다. 값은 못 드려요. | 멈춰 서긴 했는데 다른 데도 베셨다면서요? 길드가 값을 깎았어요. | 그럼 이번엔 제가 서 볼게요. 장부를 든 채로요. | 축일 돈이니 얹어 드리죠. 대신 머리랑 다리는 베지 마세요. / 길드 장부는 이제 제가 봐요. 처음 값으로 하죠. |
| `silvio_band`(합쇼체 — `market_silvio` · `saffron_hand` 그대로) | 향신료 상인 실비오입니다. 모자 가게 베아트리체가 제 사프란 물감에 띠가 바랬다며 장터에서 조례를 읊은 일이 있었지요. 그 띠들을 제 돈으로 다시 물들였습니다. 셈에는 없는 값입니다. 그 여자는 소매를 두 번 스치면 챙 베기로 위를 두 번 벱니다. 요즘은 처음 내민 칼도 더러 진짜입니다. / 그런데 거저 받는 모양은 못 하겠답니다. 장터가 보는 앞에서 칼을 떨궈야 받겠다는군요. 칼만 떨궈 주십시오. 빈손이어야 띠를 쥐여 드리지요. 띠를 꿰맬 손이니 깊게는 마십시오. | 칼이 떨어진 빈손에 띠를 쥐여 드렸습니다. 장터가 다 봤지요. 값은 여기 있습니다. | 칼은 끝까지 그 손에 있었습니다. 띠는 제 가판에 걸어 두지요. 값은 없습니다. | 칼이 떨어지긴 했는데 뒷말이 남았습니다. 띠 하나는 또 물들여야겠군요. 덜겠습니다. | 그러시지요. 띠는 이름 없이 그 가게 문 앞에 두고 오겠습니다. | 좋습니다, 그 값에 하지요. 대신 깊게는 베지 마십시오. / 물감 값은 이미 셈 밖으로 냈습니다. 처음 값으로 하지요. |

| 소식 | 글(한 문단, 60자 안) |
|---|---|
| `boar_feast` | 길드가 축일에 광장 몰이를 한 번 더 연다고 한다. 지난 축제의 그 멧돼지를 다시 푼다나. |

- 어림 글자 수: 사연 약 250 · 258(문단 둘 — `silvio_band`는 v2에서 공백 포함으로 셈: 첫 문단 159 · 둘째 97 · 문단 사이 2. v1의 "베지는 마십시오. 띠에 피가 묻으면 또 물들여야 하니까요."를 되받는 한 문장으로 바꾸고 첫 문단에 06의 7단 귀띔 한 문장을 더함 — 둘 다 넣고 피 문장까지 남기면 280에 붙어 뺐다), 한마디 모두 56자 안 · 흥정 44자 안(`silvio_band` 받음 33), 소식 약 47. 되받음(D1): `silvio_band` 둘째 문단 "띠를 꿰맬 손이니 깊게는 마십시오" · 흥정 받음 "대신 깊게는 베지 마십시오" ← `saffron_hand` "반죽할 손이니 깊게는 마십시오"(무장 해제는 스침 0 · 유효타 40이라 "깊게는"이 판정과 맞는다). 버릇 귀띔: 06 "챙"(첫 문단 끝에서 둘째 문장 — T349 ④, 끝 문장은 7단 귀띔 "요즘은 처음 내민 칼도 더러 진짜입니다" — 2727), 09는 낱말 검사를 빼지만 `relic_2`처럼 첫 문단 끝에 "세 번 막히면 엄니를 크게 휘두르는". 아라비아 숫자 · 큰따옴표 · 조건 이름(첫 피 · 받아 주기 · 대련 · 무장 해제 · 져 주기) 없음. 유효타만 판(`boar_ledger`)의 금지는 "베다"로만(규칙 문서 61행 — "멀쩡해야" 같은 스침까지 막는 말을 쓰지 않는다).
- 갈래로 훑음(이 파일을 쓸 때 한 번):
  - `boar_ledger` × `boar_drive`의 모든 갈래: 해냄("돼지는 멀쩡하고요") · 부분(옆구리 칼자국) · 못 해냄(리본이 정수리에) · 돌려보냄 모두 짐승은 살아 있고 축제의 몰이는 있었다 — "지난 축제의 그 멧돼지"가 참이다. 리본을 누가 끊었는지는 말하지 않는다(2707). `relic_2`(숲에서 내려오는 짐승, 축제의 그 짐승인지는 말하지 않음)와는 "축일이 끝나면 숲으로 돌려보낼 짐승"이 두 판을 잇지도 가르지도 않는다.
  - `silvio_band` × `market_silvio`의 모든 갈래: "조례를 읊은 일이 있었지요"는 그 판 **사연**의 사실이라 맡았든 돌려보냈든 참이다. 첫 피로 다툼이 끝났는지는 말하지 않고, "띠들"이 바랜 채 남은 것은 어느 갈래와도 어긋나지 않는다. 베아트리체의 늦은 단(`lace_4` 매듭)이나 `hatter_rematch` 갈림은 말하지 않는다.
  - `boar_feast` × 모든 손: 4장이 선 손이면 몰이 판을 못 만난 손에도 "지난 축제"는 도시의 일이다.
- 다섯 물음(2168): ⓐ 실비오 — 겉(손해를 셈해 받던 사람이 셈 밖의 값을 받아 주기를 바람) / 속(장터가 보는 앞에서 셈이 바른 사람 — "장터가 다 봤지요"), 마테오 — 겉(길드의 값 · 몰이) / 속(장부 넘기는 손이 아니라 제 이름 — "제 손으로" · "비키지 않았습니다"), 멧돼지 — 속(마테오가 보는 아버지의 기대 — 비키지 않은 몸 앞에서 멈춤) ⓑ 조심스러운 셈(`saffron_hand` "반죽할 손이니 깊게는 마십시오" → 이번엔 남의 손을 셈해 "띠를 꿰맬 손이니 깊게는 마십시오" · 흥정 받음 "대신 깊게는 베지 마십시오"), 반듯함(장부를 든 채 서는 반듯함), 곧음(곧게 달려드는 짐승이 비키지 않은 몸 앞에 멈춤) ⓒ 갈림은 빈손에 띠 / 칼이 그 손에, 멈춰 섬 / 멈추지 않음 — **바뀜은 모든 갈래에 선다**: 실비오는 못 해냄에도 띠를 가판에 걸고 돌려보내도 이름 없이 문 앞에 두고, 마테오는 못 해냄에도 "저는 비키지 않았습니다", 돌려보내도 "제가 서 볼게요" ⓓ 바뀜: `saffron_hand` 돌려보냄 "사프란은 자물쇠 달린 상자에"(손해를 제 몫으로 잠금) → 셈 밖의 값을 이름 없이 내놓음, `boar_drive` 돌려보냄 "그럼 제가 직접 광장에 서야 합니까?" → "그럼 이번엔 제가 서 볼게요", 흥정 거절 "길드 장부는 아버지가 봅니다" → "이제 제가 봐요" ⓔ 베아트리체의 옳음(거저 받지 않는 체면 — 장터 앞에서 칼로 정한 모양이어야 받는다)은 판의 글이 말한다.

2733. **인물 노트**(091 2167 — **C1a의 첫 걸음**, 데이터와 같은 커밋. 백틱에는 데이터에 있는 플래그 · 경로만 — 새 파일은 같은 걸음에서 지으므로 백틱으로 쓴다. 한 사람씩 Edit):
- **`silvio`** S1(426행)을 "베아트리체가 사프란 물감에 바랬다던 모자 띠를 제 돈으로 다시 물들이고, 거저 받는 모양은 못 하겠다는 그녀의 칼만 장터가 보는 앞에서 떨궈 달라 청한다(`data/commissions/variants/silvio_band.tres`, 83일차 — 베아트리체 7단). 문 없음 · 한 글(095 2707) — market_silvio의 결과를 말하지 않고 그 사연의 다툼(띠가 바랬다며 읊은 조례)만 되받는다. 못 해냄에도 띠를 제 가판에 걸고, 돌려보내도 이름 없이 그 가게 문 앞에 둔다. 이 판의 거절 = 플래그 없음. 〔판〕"으로. 놀라움(430행)의 끝 "〔노트만 → 095〕"를 "판은 `data/commissions/variants/silvio_band.tres` 사연 '그 띠들을 제 돈으로 다시 물들였습니다. 셈에는 없는 값입니다', 복선의 되받음은 둘째 문단 '띠를 꿰맬 손이니 깊게는 마십시오' · 흥정 받음 '대신 깊게는 베지 마십시오'(saffron_hand '반죽할 손이니 깊게는 마십시오'). 〔판〕"으로(복선 두 줄은 그대로). 나오는 판(431행)에 `data/commissions/variants/silvio_band.tres`.
- **`boar`** 속(251행) 끝에 "`data/commissions/variants/boar_ledger.tres` '장부를 들고 서 있던 제 앞에서 멈춰 섰어요. 비키지 않았을 뿐인데요' — 그 기대는 칼이 아니라 비키지 않은 몸 앞에서 멈춘다." 〔비침〕 → 〔판〕. S1(255행)을 "길드가 축일에 광장 몰이를 한 번 더 열고 지난 축제의 그 짐승이 다시 풀린다 — 마테오가 이번 리본은 제 손으로 풀겠다며, 장부를 든 채 비키지 않을 테니 가슴께를 먼저 찔러 세워 달라 청한다(`data/commissions/variants/boar_ledger.tres`, 76일차 — 4단). 앞서 4장 첫날 + 6일 폐점에 소식 `data/story/news/boar_feast.tres`. 문 없음 · 한 글(095 2707) — boar_drive의 결과(리본을 누가 끊었는지)를 말하지 않는다. 이 판의 거절 = 플래그 없음, 마테오 S1과 같은 판이다. 〔판〕"으로. 놀라움(259행)의 끝 "〔노트만 → 095〕"를 "판은 `data/commissions/variants/boar_ledger.tres` 첫 문단(엊그제 우리에서 풀린 짐승이 장부를 든 마테오 앞에 멈춤). 〔판〕"으로. 칼과 사연(260행)의 "⑪ 둘째 판(67일차)은 4단이다"를 "⑪ 둘째 판(67일차)과 축일 몰이 판(76일차, 몸통 — 가운데 중단을 맞받아 찌르는 바로 그 길)은 4단이다"로. 나오는 판(261행)에 `data/commissions/variants/boar_ledger.tres` · 소식 `data/story/news/boar_feast.tres`.
- **`matteo`** 속(394행) 끝에 "`data/commissions/variants/boar_ledger.tres` '이번 리본은 제 손으로 풀겠다고 아버지께 말씀드렸어요' · 거절 '그럼 이번엔 제가 서 볼게요'." 〔비침〕 → 〔판〕. S1(398행)의 095 몫("095가 이듬해 몰이를 … 첫 문단만 boar_drive의 해냄 플래그(095가 더함)로 가른다)")을 "095c의 축일 몰이 판(`data/commissions/variants/boar_ledger.tres`, 76일차 — 멧돼지 S1과 같은 판, 문 없음 · 한 글)"로 바꾸고, 088 몫과 끝의 "〔노트만 → 088〕"는 그대로 둔다(뼈대 180행 — 마테오 S1 · 놀라움은 088의 것). 나오는 판(403행)에 `data/commissions/variants/boar_ledger.tres`.
- **`beatrice`** 나오는 판(144행)의 의뢰인 · 상대 목록(꼬리 앞)에 `data/commissions/variants/silvio_band.tres`. S1(096d2의 7단 줄)은 고치지 않는다.
- 노트에 "〔노트만 → 095〕"가 실비오 · 멧돼지의 S1 · 놀라움에 남지 않고, 세 절 어디에도 "해냄 플래그(095가 더함)"가 남지 않는다(C1a 확인 — Grep). 자리 표(`characters-audit.md`)는 C3가 `INFO T424`로.

2734. **표 · 테스트**(새 ID 0 · 테스트 함수의 논리 0줄 — 표 · 줄 · 수 · 명단만. `scripts/` 0줄):
- **T410**(`tests/chain_tests.gd` 20행): `ONE_OFFS` 끝(`"customs_dice": 72` 뒤)에 `"boar_ledger": 76, "silvio_band": 83`. 줄 끝 주석이 없으면 더하지 않는다. INFO가 "한 번뿐인 판 13(표 13줄) · 문 달린 판 5(표 5줄)"이 된다.
- **T404**: `PAIRED` 0줄(몸통 × 09 · 무장 해제 × 06은 새 열쇠).
- **T490**(`tests/score_script_tests.gd`): 095b 블록(194~200행) 뒤 · "티 안 나게 지기" 주석(201행) 앞에 주석 한 줄("095c의 한 번뿐인 판 둘(결정 2734): boar_ledger는 relic_3(몸통 · 유효타만, 다른 부위 유효타 -30)의, silvio_band는 wedding_1 · relic_4(무장 해제 셋)의 사건 · 띠를 경로만 바꿔 쓴다")과 줄 넷 — `boar_ledger` 해냄 `[_attack(5.0, AR.GRAZE, PART.HEAD), _attack(9.0, AR.HIT, PART.TORSO)]` win 100~100 끝남 · 실수 `[_attack(5.0, AR.HIT, PART.HEAD), _attack(9.0, AR.HIT, PART.TORSO)]` win 70~70 끝남, `silvio_band` 해냄 `disarm_ok` win 100~100 끝남 · 실수 `disarm_bad` timeout 20~20 안 끝남. `ROW_COUNT` 78 → **82**, `KIND_COUNT` 10 그대로.
- **규칙 갈래 ④ "의뢰 트리의 수"**: `tests/sequence_tests.gd` · `tests/timed_tests.gd` · `tests/provoke_tests.gd`의 127 → **129**(기대 값과 메시지의 수 둘 다 — 095b가 고친 자리를 Grep).
- **명단**(끝이나 이름 차례에 더함):
  - `tests/counter_art_tests.gd` `PORTRAITS` — 095b 줄(27행) 뒤에 `"boar_ledger.tres": "matteo.png", "silvio_band.tres": "silvio.png",`.
  - `tests/stage_tests.gd` `ASSIGNED` — 095b 줄(33행) 뒤에 `"boar_ledger.tres": "piazza.tres", "silvio_band.tres": "piazza.tres",`.
  - `tests/second_opponent_tests.gd` 162행(06 목록) 끝에 `"silvio_band.tres"`, 166행(09 목록) 끝에 `"boar_ledger.tres"`.
  - `tests/sixth_opponent_tests.gd` 232 · 233행: 기대 배열과 메시지에 `silvio_band.tres`를 `rival_milliner.tres` 뒤 · `sister_hat.tres` 앞에(variants 이름순), 메시지 끝의 계획 목록에 "095c".
  - `tests/ninth_opponent_tests.gd` 612 · 618행: 머리 주석을 "relic_2 · boar_drive · boar_ledger 셋뿐(058c · 087 · 095c)"으로, 기대 배열을 `["relic_2.tres", "boar_drive.tres", "boar_ledger.tres"]`로, 메시지의 기대도 같이.
  - 두 차례(sixth · ninth)는 `CommissionLibrary.load_tree`의 차례(chains → story → variants, 이름순)에서 센 기대다. 테스트 출력의 실제 차례가 다르면 그 차례로 고치고 보고한다(뜻은 "그 상대를 거는 의뢰의 정확한 명단").
  - 구현자는 `boar_drive.tres` · `relic_2.tres` · `market_silvio.tres` · `easter_feud.tres` · `washer_bank.tres`가 든 tests를 Grep해 06 · 09나 한 번뿐인 판을 거는 다른 정확한 명단 · 수가 있으면 같은 꼴로 더하고 명단을 보고한다(`client_shots.gd`는 찍기 목록이라 고치지 않는다).
- 고칠 것이 없어야 하는 것(떨어지면 데이터를 먼저 의심): T409(① ~ ⑥ — `day_76`은 `tail_*` 세트, `day_83`은 `tail_b*` 세트에서 ⑤가 다시 지음), T406(①~⑤), T420(② ③ ⑤), T426(⑤ 가 · 나 · 라 — 두 날 파일은 꼬리 사본이라 사본 차례 그대로, `late_base` 없음), T428(머리 하나 · 06 · 09는 새 얼굴이 아님) · T429(`T429_KNOWN` 0줄), T411(INFO "소식 20줄 · 장마다 1/2/5/12/0") · T412, T117 · T349(06 "챙"), `client_line_tests`(정산 56 · 흥정 44), T601, T305 · T196(마감 없음), T238, T422~T425(노트), `boar_drive_tests`(12일차 앞 셋 — 그대로).
- 범위 밖의 떨어짐: 61~78의 머리 날 파일 수나 소식 수를 박은 테스트 · 도구가 나오면 고치지 말고 보고(메인이 고른다).

2735. **골든 · 걷기의 기대 · 1막 창 비율(BACKLOG 095-2)**:
- 다시 씀: `story_walk_100` · `tale_walk_100` · `tale_walk_100_nostory` · `story_walk_500`. `OLD14` 42일 셋 · 이벤트 골든은 SAME(소식은 골든에 실리지 않는다).
- 견줌 ① — 날: `tests/golden_day_diff.ps1 -Before <옛> -After <새> -MinDay 76` → 골든마다 `RESULT: OK`(75일차까지 글자까지 같음). `EARLY`면 새 골든을 `golden-old`로 되돌리고 멈춘다.
- 견줌 ② — 새 이름(스크래치패드의 일회용 스크립트, 095b V1 ③과 같은 꼴): 새 골든의 `digest` 지은 줄 · `walk` 앞 셋 칸의 이름 집합 − 옛 집합 ⊆ `{boar_ledger, silvio_band}`.
- 기대: 두 판 모두 문이 없어 **네 골든 모두** 처음 다른 날 76(76보다 앞이면 W3로 멈춤, 095b에서 `tale_walk_100_nostory`도 이야기 판을 받았다). 이름 밖의 다름(돈 · 평판 · 싸운 수)은 76일차부터 — 골든마다 처음 다른 날 · 바뀐 줄 수 · 새 이름별 줄 수를 보고서에.
- 걷기(`tests/run_story_walk.ps1 -Mode base -Hands always,half,halfb`): `RESULT OK`. 바탕(작업 0d)과 견줘 `band` · `bandend` · `walkchain` · `walkknot` 다름 0이어야 한다(W2). 다른 줄은 `walkfoe` · `walkfoeweek`(09 · 06이 늘고 그날 꼬리의 셋째 얼굴이 하나씩 줄어듦), `walkratio`, `walksum`(돈), `walknews`의 새 줄(`boar_feast`)만.
- **`walkratio`(095-2)**: 보고서에 1-98 창과 1막 창(1-end — 손마다 1막이 끝나는 날까지)의 손으로 짠 판 비율을 세 손 모두 바탕 → 새로 적는다(095b 뒤 바탕: always 1-98 87/294(30%) · 1-end 72/180(40%), half 1-end 85/243(35%)). 1막 창은 always의 1막이 60일차에 끝나 76 · 83이 들지 않고, half(81) · halfb(78)는 76이 든다. **판정**: 세 손의 1막 창이 모두 30% 이상이면 095-2를 닫는다. 하나라도 30% 밑이면 보고서 5번에 095d 제안(판을 몇 더 세울지 · 어느 인물인지는 095d의 planner가 — 이 계획은 넣지 않음)을 넣고 095-2는 열어 둔다.
- 보고서에 `walkfoe` · `walkfoeweek`(바르톨로 · 06 · 09 — 뼈대의 공통 줄)의 수와 `walknews`의 `boar_feast` 날(세 손)을 적는다.

2736. **다른 갈래와의 겹침 · 확인의 고르기 · 문서**:
- 겹침: 아래 "다른 갈래에 알릴 파일". 상대 파일 0줄.
- 확인(BACKLOG 095b-2의 교훈 — 차례표를 여러 세션이 나눠 쓴다): **`CHECK: OK`까지 돌리는 것은 문서까지 쓴 마지막 트리에서 한 번**이다. 그 앞의 확인 ①(C1 뒤)은 데이터 오류를 골든 쓰기 전에 잡는 한 번뿐인 걸음으로, 빠른 층 결과가 나오면 `PARTIAL`이어도 다시 돌리지 않는다. verifier는 긴 견줌(V0 · V1 — 걷기와 골든)에만, playtester 0(새 화면 0 — 사연 길이는 T117 · T601), 봇 단계 · 통계 층 0(T490 줄로).
- **`-Full`**: 095c는 095 묶음의 마지막 덧계획이라 이 계획의 끝이 계획 번호가 바뀌는 자리다. 마지막 트리의 `-Steps storygold500` OK 뒤에 같은 트리에서 `check.ps1 -Turn story-095c -Budget 450 -Full -Long` → `CHECK: OK`. `-Full`만으로는 `storylong`이 돌지 않는다(`tests/check.ps1` 443행 — `storygold500` · `storylong`은 `-Long`에서만 넣고, `-Full`은 448행의 기본 걸음만 더한다. 463행이 둘을 `-Full` 경로에도 붙인다). 그래서 `-Long`을 같이 붙여 095b W5의 못 해냄 · 다친 손 늦은 엔딩을 여기서 본다. 보고서에 `storylong`의 `bandact,` · `walkratio,` 줄(못 해냄 · 다친 손)을 옮긴다. 그 뒤 HANDOFF를 "다음은 /clear 뒤 (메인이 고르는 다음 계획)"로 고쳐 커밋하고 멈춰 `/clear`를 청한다(CLAUDE.md 11장).
- C3 문서: `docs/DECISIONS.md` "계획 095c" 절(2725~2739 한 줄씩 + 실행 줄), `docs/story/characters-audit.md`(실비오 · 멧돼지 · 마테오 · 베아트리체 줄의 수 · 칸 — `INFO T424`, 기대 실비오 4 → 5 · 멧돼지 2 → 4 · 마테오 3 → 4 · 베아트리체 +1, 칸 실비오 놀라움 · S1 × → ○, 멧돼지 속 △ → ○ · 놀라움 · S1 × → ○, 마테오 속 △ → ○(S1은 088 몫으로 × 그대로), 56행의 "멧돼지는 그 뒤에도 문턱 4에 하나 모자라고 배정이 없다"를 "095c가 판 하나 · 소식 하나로 4", 68행 095 배정 줄에 "095c 끝(멧돼지 · 마테오 S1 76 · 실비오 S1 83 · 소식 하나 — 결정 2725~2739)"와 멧돼지 "+1(→ 2)"를 "+2(→ 4)"로, 51행 마테오의 고칠 계획 "088 S1 · 놀라움(+1 → 4)"를 "(+1 → 5)"로), `docs/rules/commissions.md` 62행(`ONE_OFFS` "(아홉 줄)" → "(열세 줄)" — 지금 열한 줄이라 묵은 수를 같이 고침, 095c의 두 판 한 구절 — 76 `boar_ledger` · 83 `silvio_band`, 문 없음), `docs/rules/day-and-reputation.md` 16행(머리 날 파일에 83(`silvio_band` + `tail_b6`)과 61~78 창의 76(`boar_ledger` + `tail_6`) 한 구절), `docs/BACKLOG.md`(2738), `docs/HANDOFF_BOARDS.md`(볼 거리 한 줄 — `-Day 76`: 몸통 × 09 4단(엄니 휘두르기와 함께)이 읽히는가, `-Day 83`: 무장 해제 셋 × 06 7단(진짜로 오는 첫 칸)이 버거운가), 로드맵 091의 095 줄("095c 끝(2725~2739) — 095 묶음 끝"), `docs/PROGRESS.md` 끝, `CLAUDE.md` 9장 진행 줄의 한 구절(메인이), `docs/HANDOFF.md`(스토리 095 갈래 문단 + 알림 줄 — 작업 0c).

2737. **버린 길**(대신 고름):
- **덧조건(`modifiers` — 금지 "멀리로 물러섬")을 `boar_ledger`에**: "비키지 말고"와 꼭 맞지만, 덧조건은 판 R8(사용자가 직접 — 답 전 R08e 금지)이 아직 판정하지 않은 틀이라 스토리 판에 먼저 쓰지 않는다. 판 R8 뒤 R08e · f가 기존 의뢰를 바꿀 때 이 판도 후보로 보고에 적는다(BACKLOG 한 구절 — 2738).
- **실비오 × 06에 차례 · 시간 창 · 끌어내기(R08b~d)**: 같은 까닭.
- **멧돼지 판을 (나) · (다)로**: 2729.
- **`market_silvio` · `boar_drive`에 해냄 플래그를 더해 첫 문단을 가름**: 2707이 버림.
- 되돌리기: 해당 없음.

2738. **BACKLOG**(C3):
- 095b-1 닫음 — (가) 76일차(2729).
- 095-2 — 2735의 판정대로 닫거나 095d 제안으로 남김.
- 095b-2 닫음 — 095b 보고서가 마지막 트리의 `CHECK: OK`를 적었고, 095c는 처음부터 마지막 트리 한 번의 차례로 짰다(2736).
- 095-1(창에서 못 본 것)은 그대로 — 이 계획도 playtester 0. 볼 거리는 HANDOFF_BOARDS.
- 새 줄 095c-1 **[판 R8 뒤]** `boar_ledger`에 덧조건 "멀리로 물러섬 금지"를 얹을지(2737) — R08e · f의 보고에서 본다.

2739. (예비 — 실행 중 생기는 결정에 쓴다. 안 쓰면 DECISIONS에 적지 않는다.)

## 작업 목록

구현은 Sonnet 구현자(작업 나무 `C:\godot\bravi-095`), 메인은 diff만 본다. **`scripts/` 0줄 · 테스트 함수의 논리 0줄**(고쳐야 하면 멈추고 보고).

- 구현자에게: Edit로만 고치고 고친 뒤 다시 읽지 않는다(새 파일은 Write — 파일 하나씩), **편집은 파일 하나 · 표 한 줄씩 작게**, `.tres`의 `load_steps` · ext id를 맞춘다, 불러온 자원은 고치지 않는다, 새 이름(파일 · ext id · 결정 번호)을 Grep해 겹치지 않게, 범위 밖의 떨어짐은 고치지 말고 보고, 기존 `walk` · `digest` 줄의 칸 0 변경, 사연 · 한마디 · 소식의 `length()`를 보고. `C:\godot\bravi`(다른 세션의 나무)는 읽지도 고치지도 않는다.
- 차례: verifier 묶음(V0 · V1) 앞에 메인이 `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-095\tests\wait_turn.ps1 -Name story-095c -MaxWaitSec 0`을 백그라운드로 걸어 "TURN"을 받고 같은 이름을 넘긴다(차례표 `C:\godot\.bravi-test-queue`는 하나). 끝나면(실패해도) `-Release`. `check.ps1 -Turn story-095c`는 차례를 스스로 받는다. 폴링 · `sleep` 금지.

### 작업 0 — 바탕(메인)

| # | 할 일 | 완료 확인 |
|---|---|---|
| 0a | `git status` 깨끗 · HEAD `7a72b70` 또는 그 뒤(`story-095b`) | 보고서에 HEAD |
| 0b | 이 나무와 `git grep`(가지 `story-096e` · `stage6-content` — 그 밖에 이 나무가 아는 공용 가지)으로 `silvio_band` · `boar_ledger` · `boar_feast` · `day_76` · `day_83` · ext id(`107_boar_ledger` · `108_silvio_band` · `d_day76` · `d_day83` · `t_boar_ledger` · `t_silvio_band` · `n_boar_feast`) · 결정 2725~2739가 0인지(골든 밖) | 0건 |
| 0c | 아래 "다른 갈래에 알릴 파일"을 HANDOFF의 알림 줄로(C3와 함께 — 095b와 같음) | C3 커밋 |
| 0d | **걷기 바탕**: `%TEMP%\bravi-095b\v1-walk.txt`(095b V1 ①)가 있고 `git diff --stat 6548863 HEAD -- data scripts tests/run_story_walk.ps1`이 비었으면 그 파일을 바탕으로 쓴다. 아니면 **V0**(verifier, 지금 트리 — C1 전): `tests/run_story_walk.ps1 -Mode base -Hands always,half,halfb` → `walkfoe,` · `walkfoeweek,` · `walkfoesum,` · `walkratio,` · `walknews,` · `band,` · `bandend,` · `walkchain,` · `walkknot,` · `walksum,` 줄을 `%TEMP%\bravi-095c\v0-walk.txt`(UTF-8)로 | 바탕 파일 경로 · `RESULT OK` |
| 0e | `git diff --stat 7a72b70 -- data/days data/day_schedule.tres data/story/news`가 비었는지, 근거의 열쇠 둘(몸통 × 09 = 0 · 무장 해제 × 06 = 0)과 2729의 앞 셋(`tail_6` · `tail_b6`의 `commissions` 줄 첫 셋, 그리고 표의 다른 줄 — `tail_2` 첫째가 몸통)을 다시 Grep. 다르면 2729 · 2734를 다시 세고, 문제가 있으면 C1a 전에 멈춤(메인이 고름) | 빈 diff · 열쇠 둘 · 앞 셋 |

### C1 — 노트 · 데이터 · 표 · 골든

구현자는 두 걸음 — **C1a**(①~⑦ 노트와 데이터) → 메인이 diff를 보고 → **C1b**(새 구현자에게 경로 · 계획 버전 · C1a의 diff 요약을 넘김, ⑧~⑩ 표와 명단).

| # | 걸음 | 파일 | 할 일 | 확인 |
|---|---|---|---|---|
| ① | C1a | `docs/story/characters.md` | 2733의 네 사람(한 사람씩 Edit) | T422~T425 · Grep(〔노트만 → 095〕 · "해냄 플래그(095가 더함)" 0) |
| ② | C1a | 새 `data/commissions/variants/boar_ledger.tres` | `chains/relic_3.tres`를 떠서 상대 ext `opponent_09.tres` · 그림 `matteo.png`(무대 `piazza` · 조건 · 자세 칸 그대로), 2728의 값 · 2732의 글(흥정 줄 둘을 더함), 플래그 줄 셋을 지움 | T117 · T410 ② · T404 |
| ③ | C1a | 새 `data/commissions/variants/silvio_band.tres` | `chains/wedding_1.tres`를 떠서 상대 `opponent_06.tres` · 무대 `piazza.tres` · 그림 `silvio.png`(조건 그대로, 자세 칸 없음), 2727의 값 · 2732의 글(흥정 줄 둘을 더함 — 원본에 `haggle_agree_line` · `haggle_refuse_line`이 없고 떨어뜨리는 테스트도 없으니 구현자가 Grep으로 두 칸이 든 것을 확인), 플래그 줄을 지움 | T117 · T349 ④("챙") · T410 ② · Grep(`haggle_agree_line` · `haggle_refuse_line` 각 1, "깊게는 마십시오" 1) |
| ④ | C1a | 새 `data/tales/boar_ledger.tres` · `silvio_band.tres`(하나씩) | `data/tales/porter_price.tres`의 꼴, `from_day` 76 · 83 | T410 ② |
| ⑤ | C1a | 새 `data/story/news/boar_feast.tres` | `data/story/news/dyers_pact.tres`의 꼴, 2731의 칸 · 2732의 글 | T411 · T424 |
| ⑥ | C1a | 새 `data/days/day_76.tres` · `day_83.tres`(하나씩) | 2730 — 꼬리 파일을 떠서 머리를 앞에 | T409 ⑤ ⑥ · T406 · T426 |
| ⑦ | C1a | `data/day_schedule.tres` | 2730 — ext 다섯 · `load_steps` 192 · `days` 두 칸(PowerShell, 단언 출력을 보고) · `tales` 둘 · `news` 하나 | T420 · T410 · T411 |
| ⑧ | C1b | `tests/chain_tests.gd` | `ONE_OFFS` 두 칸(2734) | T410 |
| ⑨ | C1b | `tests/score_script_tests.gd` · `sequence_tests.gd` · `timed_tests.gd` · `provoke_tests.gd` | 주석 하나 · 줄 넷 · `ROW_COUNT` 82, ④의 수 129(2734) | T490 · 규칙 갈래 ④ |
| ⑩ | C1b | `counter_art_tests` · `stage_tests` · `second_opponent_tests` · `sixth_opponent_tests` · `ninth_opponent_tests` · (Grep으로 찾은 명단) | 2734 명단 | 그 테스트 |

- **확인 ①**(메인, C1b 뒤, `C:\godot\bravi-095`에서 — **한 번**): `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn story-095c -Budget 450 -Steps storygold500` → 기대: 빠른 층 · 통계 층 ALL PASS(`story_screen_tests`가 고른 조각에 없으면 같은 줄에 `-Tests story_screen_tests`를 더해 한 번), `fail:`은 `storygold100` · `storygold500`(골든 — 다시 쓰기 전)뿐. 빠른 층이 끝났으면 `PARTIAL`이어도 다시 돌리지 않고 V1로 간다(2736). 다른 `fail:`이 있으면 구현자에게 돌려보낸다(T406 · T409 · T426 · T429이면 2729의 표부터 다시 본다).
- **V1**(verifier, 차례 `story-095c`, 명령 하나씩, 출력은 UTF-8 파일 `%TEMP%\bravi-095c\`):
  ① `tests/run_story_walk.ps1 -Mode base -Hands always,half,halfb` → 0d와 같은 줄을 `v1-walk.txt`로. 판정 줄: 걷기 `RESULT OK`, 바탕과 다른 줄을 기계로 뽑아 목록(방향 "바탕 → 새"), 기대는 2735 — `band` · `bandend` · `walkchain` · `walkknot`이 다르면 여기서 멈춘다(W2). `walknews`의 `boar_feast` 날이 어느 손에서든 76 이상이면 멈춘다(W4). `walkratio` 줄은 그대로 옮긴다(2735 판정은 메인이).
  ② 골든 쓰기 전 지금 파일을 `golden-old\`에 복사 → 100일 셋(`-Mode base -WriteGolden` · `-Mode base -NoStory -WriteGolden` · `-Mode base -Hands always -WriteGolden`) · 500일(`-Long`의 쓰기 명령 — 095b V1 ②와 같은 명령) → `RESULT: OK` 넷. `OLD14` 셋은 쓰지 않는다.
  ③ 2735의 견줌 ①(`-MinDay 76`) · ②와 골든마다 처음 다른 날 · 바뀐 줄 수 · 새 이름별 줄 수. 하나라도 어긋나면 새 골든을 `golden-old`로 되돌리고 멈춤.
  ④ `git status --porcelain -- tests/golden` → 100일 셋 · 500일 넷.
- 커밋 **C1**(데이터 · 표 · 골든 — 확인은 C3 뒤 한 번).

### C3 — 문서(메인)

- 2736의 문서 목록. `docs/reports/095c-market-and-square.md`(10장 형식): 완료 기준의 줄, 2729의 고름(76 · 83)과 센 표, 2731의 소식, 골든 견줌, 걷기의 다른 줄 · `walkratio` 판정(095-2) · `walkfoe` · `walknews`, 글자 수, `check.ps1` 요약 둘(`-Steps storygold500` · `-Full -Long`), `storylong`의 `bandact,` · `walkratio,` 줄(못 해냄 · 다친 손 — W5), 5번에 095d 제안 여부.
- **확인 ②**(메인, 자리 표 · 규칙 문서 · 보고서를 고친 뒤 커밋 전 — **마지막 트리에서 한 번 OK까지**): `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn story-095c -Budget 450 -Steps storygold500` → `CHECK: OK`(`PARTIAL`이면 같은 명령을 다시 — 캐시에서 이어 감), 요약의 `INFO T424` 네 사람 줄을 자리 표에(기대: 2736).
- **확인 ③ `-Full -Long`**(메인, 같은 트리): `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn story-095c -Budget 450 -Full -Long` → `CHECK: OK`(`PARTIAL`이면 같은 명령을 다시). 요약에 `storylong` 걸음이 있는지 보고, 그 `bandact,` · `walkratio,` 줄(못 해냄 · 다친 손)을 보고서에 옮긴다. `storylong`이 떨어지면(W5) 고치지 말고 보고서 · HANDOFF에 적고 메인이 고른다.
- 보고서의 확인 줄과 HANDOFF의 같은 줄 · 커밋 해시만 확인 뒤에 고친다(095b와 같음 — 그 밖의 파일을 고치면 확인 ②부터 다시).
- 커밋 **C3** → HANDOFF "다음은 …" 커밋 → 멈춰 `/clear`를 청한다(계획 번호가 바뀌는 자리).

## 완료 기준

1. 76일차: 모든 손의 첫 손님이 `boar_ledger`(마테오 × 09 몸통 유효타만), 83일차: 모든 손의 첫 손님이 `silvio_band`(실비오 × 06 무장 해제). 그 밖의 목록은 그날 꼬리(`tail_6` · `tail_b6`)와 같다. T409 · T406 · T426 · T428 · T429 OK.
2. T410 OK — 한 번뿐인 판 13(표 13줄) · 문 달린 판 5, 두 판의 플래그 · 짝 0. `_gate_errors` · `_once_errors` diff 0줄.
3. 소식: `boar_feast`가 `scar` + 6에 서고 T411(INFO 20줄 · 1/2/5/12/0) · T412 OK, 걷기의 `walknews`에 세 손 모두 76일차 앞의 `boar_feast` 줄.
4. T404(`PAIRED` 0줄 변경) · T490(82줄, 새 넷이 띠 안) · 규칙 갈래 ④(129) · T117 · T349 · `client_line_tests` · 명단(second · sixth · ninth · PORTRAITS · ASSIGNED) · T420 OK.
5. 노트: 실비오 · 멧돼지의 S1 · 놀라움이 〔판〕이고 "〔노트만 → 095〕" · "해냄 플래그(095가 더함)"가 세 절에 남지 않음, 멧돼지 · 마테오의 속이 〔판〕, 마테오 S1은 088 몫으로 〔노트만 → 088〕, 베아트리체 나오는 판에 새 경로. T422~T425 OK.
6. 골든: 바뀐 넷을 새로 쓰고 75일차까지 글자까지 같음(`-MinDay 76` OK), 새 이름 ⊆ `{boar_ledger, silvio_band}`. `OLD14` 셋 · 이벤트 골든 SAME. 걷기 `RESULT OK`, `band` · `bandend` · `walkchain` · `walkknot` 다름 0.
7. 보고서에 `walkratio` 1막 창의 판정(095-2 — 닫음 또는 095d 제안).
8. 마지막 트리에서 `check.ps1 -Turn story-095c -Budget 450 -Steps storygold500` → `CHECK: OK`, 이어서 `check.ps1 -Turn story-095c -Budget 450 -Full -Long`(`storylong` 포함) → `CHECK: OK`, 보고서에 `storylong`의 `bandact,` · `walkratio,` 줄(못 해냄 · 다친 손).

## 위험

- **W1 꼬리 위의 앞 셋 규칙**: 2729의 셈은 꼬리 파일의 지금 차례에 기댄다(작업 0e). 확인 ①에서 T406 ③ · ④나 T409 ⑥ · T429가 떨어지면 날을 옮기지 말고 메인에게 — 멧돼지의 예비 날은 70 · 71 · 75 · 77(2729 표), 실비오는 83뿐이다.
- **W2 반반 손의 5장 · 엔딩 창**: 76은 반반 손의 5장 띠(68~78) 안, 83은 엔딩 창(85 이하) 안이다. 095b의 80 · 85처럼 다름 0이 기대지만, V1 ①의 `band` · `bandend` · `walkchain` · `walkknot`이 다르거나 `END_LIMITS`(반반 85)를 넘으면 멈추고 보고한다. 메인이 고른다 — 멧돼지가 까닭이면 (나)(86 · 88 · 89 · 91, T426 ⑤ 라를 넓힘 — 계획 v2), 실비오가 까닭이면 83을 빼고 095d로.
- **W3 76일차 전의 골든이 다름**: 날 목록 스크립트가 다른 칸을 건드렸거나 소식이 골든에 실리는 것 — 멈추고 까닭을 보고서에. 칸 위치가 틀리면 T409 ⑤ · T410 ②("첫째가 아니다")가 먼저 잡는다.
- **W4 소식이 판보다 늦음**: 4장이 늦게 선 손에서 4장 첫날 + 6이 76일차 이상이면 "한 번 더 연다"가 몰이 뒤에 온다. V1 ①에서 그러면 멈추고, 메인이 소식을 빼거나(파일 · ext · `news` 한 칸 · 노트 한 구절 — 멧돼지 3/4) 글을 때와 상관없는 말로 바꾼다.
- **W5 엔딩 한도 100인 손**: 못 해냄 · 다친 손은 76 · 83일차 판으로 평판 · 끝낸 수가 바뀌어 늦은 엔딩이 움직일 수 있다 — 확인 ③ `-Full -Long`의 `storylong`에서 본다(095b W5도 여기서 — `-Full`만으로는 `storylong`이 돌지 않는다, 2736).
- **W6 다른 갈래가 같은 파일을 고침**: 아래 절. 겹치면 095c가 그 커밋을 받은 뒤 ⑥ · ⑦을 다시 짓는다(두 날 파일은 꼬리의 사본이라 `tail_6` · `tail_b6`이 바뀌면 같이 고친다).
- **W7 연습 목록 장**: 새 의뢰 둘이 연습 선택 목록에 낀다(095b에서는 SAME이었다) — 다른 UI 장의 DIFF면 멈춘다.
- **W8 메모리**: `check.ps1`은 전경으로, `PARTIAL`이면 같은 명령을 다시. verifier의 걷기는 한 명령씩.

## 다른 갈래에 알릴 파일

(작업 0c — HANDOFF의 알림 줄로. 합칠 때는 **늦게 드는 쪽이 골든을 다시 쓰고, 수 · 명단은 합친 트리에서 다시 센다**.)

- **096e2 · 096e3(스토리, `C:\godot\bravi`)**: `data/day_schedule.tres`(ext 다섯 `d_day76` · `d_day83` · `t_boar_ledger` · `t_silvio_band` · `n_boar_feast`, `load_steps` 187 → 192, `days`의 76 · 83번째 칸, `tales` 끝 둘 · `news` 끝 하나 — 095b의 여섯과 함께), 새 `data/days/day_76.tres`(= `boar_ledger` + `tail_6`) · `day_83.tres`(= `silvio_band` + `tail_b6`) — `tail_6` · `tail_b6`을 고치는 변경은 이 두 파일에도. 76 · 83일차의 앞 셋에 05(`dance_shove_s1_done`)가 서므로 096e2의 05 늦은 단과 096e3의 단은 골든 76일차 뒤를 함께 흔든다. 노트 `characters.md`의 `silvio` S1 · 놀라움 · 나오는 판, `boar` 속 · S1 · 놀라움 · 칼과 사연 · 나오는 판, `matteo` 속 · S1(095 몫) · 나오는 판, `beatrice` 나오는 판(S1 줄은 0), `characters-audit.md`의 네 줄 · 51 · 56 · 68행. 테스트 `chain_tests.gd`(`ONE_OFFS` 끝 둘), `score_script_tests.gd`(`ROW_COUNT` 78 → 82 — 줄 넷은 095b 블록 뒤), `second_opponent_tests.gd` 162 · 166행, `sixth_opponent_tests.gd` 232 · 233행, `ninth_opponent_tests.gd` 612 · 618행, `counter_art_tests` · `stage_tests` 명단, 골든 100일 셋 · 500일. `CLAUDE.md` 9장 · HANDOFF · PROGRESS · DECISIONS 끝은 함께 더한다(합칠 때 공용 줄 먼저).
- **R08e · f(규칙)**: 새 의뢰 둘로 "의뢰 트리의 수"가 127 → 129(`sequence_tests` · `timed_tests` · `provoke_tests`)이고 T490 `ROW_COUNT`가 +4 — 합칠 때 다시 센다. 095c도 `boar_drive` · `market_silvio` · `saffron_hand`는 0줄이지만 새 판이 그 **사연**에 기댄다: `boar_drive` 첫 문단(축제 마지막 날 광장에 멧돼지를 풂 · 정수리 리본)과 둘째 문단 "비키지 말고 가슴께를 먼저 찌르면 멈춰 선다더군요"(095c가 되받은 복선), `market_silvio`의 "띠가 바랬다며 … 옛 조례를 읊었습니다", `saffron_hand` "반죽할 손이니 깊게는 마십시오". 이 문장들을 지우면 노트 `boar` · `silvio`의 복선과 새 판의 글을 같은 커밋에서 맞춘다. 머리 옆 꼬리 판의 틀: 76일차 `boar_ledger`(몸통) · 83일차 `silvio_band`(무장 해제) 바로 뒤가 `dance_shove` | `dance_shove_s1_done`(팔) — 이 판의 조건을 몸통 · 무장 해제로 바꾸면 T406 ④가 떨어진다. 06을 무장 해제로, 09를 몸통으로 거는 의뢰를 새로 만들면 T404 열쇠가 겹친다(`PAIRED`). 06 · 09를 거는 의뢰를 더하면 sixth · ninth · second 명단도. `boar_ledger`에 덧조건을 얹을지는 BACKLOG 095c-1(2737).
- **095d(있다면)**: 61~78의 빈 날은 70 · 71 · 75 · 77이 남는다(2729 표 — 65는 몸통 판이면 안 됨, 68은 `relic_2` 다음 날). 79~91의 머리 날 자리는 0(80 · 83 · 85 · 87 · 90이 참) — 더 늦게 세우려면 (나).
- 095c도 상대 파일 0줄이다.

## 되돌리기

- 날 목록의 두 칸을 `tl_6` · `tb_6`로, ext 다섯 · `tales` 둘 · `news` 하나를 지우면 095b의 일정이다. 의뢰 · 이야기 · 날 파일 · 소식 일곱은 지운다(골든은 095b의 것으로). `ONE_OFFS` 두 칸 · T490 넷 · ④의 수 · 명단을 되돌린다. 노트는 095b의 것으로. 소식 `boar_feast`만 빼려면 파일 · ext · `news` 한 칸 · 멧돼지 노트 한 구절(멧돼지 3/4).

## 대신 고른 것

- 2726 문 없음 · 한 글(2707 그대로), 2727 실비오 × 06 베아트리체 무장 해제(06의 마지막 빈 열쇠 — 칼을 떨군 빈손에 다시 물들인 띠), 2728 마테오 × 09 몸통 유효타만(`boar_drive`의 "가슴께를 먼저"를 되받음), 2729 날 83 · 76(멧돼지는 BACKLOG 095b-1의 (가) — 61~78의 빈 날 가운데 앞 셋 규칙 · 간격으로 76, 단은 21일차부터 4단이라 2704가 선다, 5장 창은 걷기로 봄), 2731 소식 `boar_feast`(4장 + 6 — 멧돼지 2 → 4로 문턱에 닿음), 2732 글 · 값(임시), 2735 1막 창 비율의 판정 기준(세 손 모두 30% 이상이면 095-2 닫음), 2737 덧조건을 쓰지 않음(판 R8 전).

## 검토 대응

v1 → v2(1회차 — design REVISE · tech REVISE):

- **D1**(수용): 2732 표 `silvio_band` 사연 둘째 문단의 "베지는 마십시오. 띠에 피가 묻으면 또 물들여야 하니까요." → "띠를 꿰맬 손이니 깊게는 마십시오.", 흥정 받음 "대신 베지는 마십시오." → "대신 깊게는 베지 마십시오."(`saffron_hand` "반죽할 손이니 깊게는 마십시오"를 손 · 깊게 그대로 되받음). 같은 뜻으로 2727 표의 "그 밖" 칸 · 2732 ⓑ · 2732 글자 수 줄 · 2733 실비오 놀라움 줄을 고침. 사연 258자(159 · 97 · 사이 2) · 문단 둘.
- **D 권고**(수용): 2727 상대 줄에 83일차 06 = `tier_7`의 사실(변주 일곱 가운데 `route_shown` · `route_shown_low` 둘이 첫 타를 진짜로 보냄)을 적고, 사연 첫 문단 끝에 "요즘은 처음 내민 칼도 더러 진짜입니다"(늘이 아니라 "더러" — 데이터와 맞춤). "챙" 귀띔은 첫 문단에 그대로(T349 ④).
- **T1**(수용): 목표 7 · 2736 `-Full` 줄 · 작업 목록의 보고서 줄 · 확인 ③ · 완료 기준 8 · W5의 명령을 `check.ps1 -Turn story-095c -Budget 450 -Full -Long`으로(`tests/check.ps1` 443 · 448 · 463행 근거를 2736에), 보고서에 `storylong`의 `bandact,` · `walkratio,` 줄을 옮긴다고 적음.
- **T 권고**(수용): 작업 목록 C1 ③에 "흥정 줄 둘을 더함"과 Grep 확인(`haggle_agree_line` · `haggle_refuse_line` 각 1)을 더함.
