# 계획 096c2 — 되풀이 입체화 ㄹ: 놀라움 이야기 둘(에밀리오 · 오르솔라)

- 계획 번호: 096c2(096의 덧계획 — 2557이 096c에서 나눈 둘째 줄) · 버전 **v1** · 2026-12-09
- 개발 단계: 6단계 뒤의 메인 스토리 묶음(진행 중 ①). 로드맵 `docs/plans/091-long-run-roadmap.md` 411행의 096 줄 · 메인이 대신 고르는 묶음.
- 가지: `story-096c2`(096c 끝 커밋 `f6bdea2` 위, 작업 트리 깨끗). 믿는 바탕: 096c C3 트리의 `check.ps1 -Steps storygold500` OK.
- 번호: 결정 **2568~2578**, 새 테스트 ID 0 · 새 테스트 파일 0(같은 ID의 표 · 줄을 고친다 — T410 · T404 · T490 · 명단).

## 사용자에게 물을 것

- **없다.** 단계를 넘지 않고(091 안), 묶음 범위(2557의 096c2 줄)를 바꾸지 않는다. 문의 꼴(2569)은 메인이 위임한 고름이다.

## 근거

- **096 계획 v2** 57행(096c 줄 — 놀라움 이야기 둘은 `data/tales/`로 한 번만), 80 · 89행(놀라움은 꼬리 사본이 아니라 이야기). **096c 계획 v2** 2557 표의 096c2 줄(문 달린 한 번뿐인 판 · T410 `GATED_ONE_OFFS`, 79일차 뒤 머리 날 파일 둘을 `tail_b*`에서 지음 · 2563의 T409 창이 ⑤를 봄, 대본 채점 줄, 골든, `_gate_errors`의 문 고름), 2563(T409 ⑤ 기대 짓기의 `DOOR_SLOTS` 문 판 통과 — 이 계획이 함수를 다시 열지 않게 한 고침). 096c 보고서(1~78 0 변경, `tail_b1`의 차례 고침). 작업 목록 · 확인 절 · "규칙 갈래에 알릴 파일"은 096c 계획의 꼴을 따른다.
- **080c**(`docs/plans/080c-pond-and-one-offs.md`): 2291 · 2293(한 번뿐인 판의 자리 — 의뢰 `variants/`, 이야기 `data/tales/` 같은 이름, 날 파일 = 머리 + 그날 꼬리 − 머리 의뢰인), 2292(날의 규칙 — 두 줄의 앞 셋 같은 상대 없음 T406 ③ · 져 주기 없음 T409 ⑥ · 이웃한 같은 틀 없음 T406 ④ · T429), 2296(글의 지킬 것 — 사연 ≤ 280자 · 문단 둘, 한마디 ≤ 56자, 아라비아 숫자 · 큰따옴표 · 조건 이름 없음, 버릇 귀띔은 첫 문단 끝 문장), 2299(T410 `GATED_ONE_OFFS` · `_gate_errors`).
- **규칙 문서** `docs/rules/commissions.md` 50행: 이름 있는 인물의 막간 판은 "연계의 매듭 표시(`knot.<연계>`) 하나만 문으로" 가진다.
- **BACKLOG** 096-1(에밀리오 · 오르솔라의 놀라움 → 096c2).
- **노트** `docs/story/characters.md`: `emilio` 놀라움(157행 — `chain.fathers_sword.3` 손, sister_sword의 결과는 묻지 않음, 복선 `first_blood.tres` "다음 장날에도 마주쳐야 하니"), `orsola` 놀라움(171행 — 도장이 다시 열린 뒤 무도회장을 사범의 공개 시합 자리로, 복선 `dojo_2.tres` "마루가 놀면 빚도 안 줄어요") · 장점이 곧 약점(164행 〔비침〕), `bartolo` S0 · S1(50 · 51행), `agostino` 나오는 판(216행).
- 코드 · 데이터로 확인한 것(이 파일을 쓸 때):
  - `tests/chain_tests.gd`: `GATED_ONE_OFFS`(22행 — `raffaele_pond` 한 줄), `_once_errors`(925행 — 15일차 이후 장 · 연계 밖 이야기: `from_day` = 표의 날, 파일 이름 = id, 마감 · 돌아옴 0, 의뢰는 `variants/`, 그날 날 파일의 **첫째**, 다른 날 파일에 없음), `_gate_errors`(976행 — 문은 정확히 `[gate]` 하나, `gate`가 `knot.<c>`이고 `<c>`가 실제 일정 이야기의 `chain`, 그 밖의 플래그 · 짝 없음). T404 `_combo_key`(454행 — 조건 스크립트 + 지정 부위 + 상대 파일), "둘인 열쇠 수 = `PAIRED` 줄 수"(581행).
  - 01 바르톨로의 열쇠(Grep): 첫 피(`first_blood` · `first_blood_poor` — `PAIRED` 813), 모자(`feather_cut`), 져 주기(`throw_match` · `throw_bet` — 813), 받아 주기(`fathers_sword_3`), 무장 해제(`sister_sword`), 팔(`raffaele_pond`), 손(`washer_hand`), 다리(`hive_hireling`), 대련(`throw_match_s1_kept`). **몸통 × 01은 0**.
  - 05 아고스티노의 열쇠: 첫 피(`physician_3` · `dance_beat` — 2514), 몸통(`dojo_3`), 팔(`town_gown_4` · `dance_shove_s1_done` — 2539), 무장 해제(`silvio_scale`), 머리(`dun_master`), 받아 주기(`sheath_adele`), **대련(`spar.tres` 하나)**.
  - `spar.tres`의 조건 칸(`topples_needed 3` · `partial_scores 0, 25, 50` · `wound_score 0` · `hold_hint "치지 마라"`)은 `chains/masterpiece_3.tres`와 같다. `variants/draper_apron.tres`의 조건 칸은 몸통 · `graze_penalty 0` · `hit_penalty 30`(`draper_apron_s1_kept`와 같음 — T490에 줄이 있다).
  - 꼬리 `tail_b1~7`의 목록(의뢰인 × 상대 · 틀, 사본은 `/`): b1 usurer_hand/done(비토리오 × 06 손) · legs_only(오르솔라 × 02 다리) · fb_pre_gown/draper_gown(에밀리오 × 01 첫 피 / × 12 손) · sister_hat+사본(이네스 × 06 모자) · throw_bet+사본(가스파로 × 01) · feather_cut(클라라 × 01 모자) / b2 draper_apron+사본(에밀리오 × 07|04 몸통) · usurer_hand/done · legs_only · bet_pre_hand/bet_hand(가스파로 × 07 머리 / × 14 손) · throw_match_s1_late+사본(이네스 × 01) · feather_cut / b3 milliner_hold(클라라 × 06 받아 주기) · fbu_pre_exam/usurer_exam(비토리오 × 03 첫 피 / × 13 대련) · dance_shove/done(오르솔라 × 07|05 팔) · throw_bet+사본 · first_blood(에밀리오 × 01) · sister_hat+사본 / b4 usurer_hand/done · draper_apron+사본 · legs_only · throw_bet+사본 · feather_cut · throw_match_s1_late+사본 / b5 bet_pre_hand/bet_hand · feather_cut · first_blood_usurer · dance_shove/done · throw_match_s1_late+사본 · first_blood / b6 dance_shove/done · fb_pre_gown/draper_gown · sister_hat+사본 · first_blood_usurer · throw_bet+사본 · milliner_hold_pre_mask/clara_mask(클라라 × 06 / × 11) / b7 bet_head · fbu_pre_exam/usurer_exam · legs_only · milliner_hold_pre_mask/clara_mask · throw_match_s1_late+사본 · draper_apron+사본.
  - 위상: n일차의 꼬리 = `tail_b((n − 15) mod 7 + 1)` — 86 b2 · 87 b3 · 88 b4 · 89 b5 · 90 b6 · 91 b7.
  - `tests/long_frame_tests.gd` T420 ③(263~265행): 99일차부터 옛 식(`91 + posmod(n − 92, 7)`)으로 **92~98번째 칸을 되쓴다** — 그 칸에 머리 날 파일이 서면 ③이 떨어진다. ⑤(255~261행)는 `day_` 파일 칸을 건너뛴다.
  - `tests/character_tests.gd` `late_placement_problems`(863행): `late_base`(`throw_match_s1_late`)는 `tail_b*` 목록에만 서야 한다 — b2 · b4 · b5 · b7로 지은 머리 날 파일은 이것에 걸린다.
  - `tests/story_walk.gd` 18 · 23행: 반반 손의 5장 띠 68~78 · 엔딩 85 이하.
  - `data/day_schedule.tres`: `load_steps=177`, 머리 날 ext는 `d_day78`(33행)이 마지막, 이야기 ext는 `t_customs_dice`(170행)가 마지막, `days`는 192행 한 줄(518칸), `tales`는 193행 한 줄(끝 `ExtResource("t_customs_dice")])`).
  - `tests/score_script_tests.gd` T490 `ROW_COUNT 42` · `KIND_COUNT 6`. 대본 줄은 경로만 바꿔 같은 사건을 쓸 수 있다(087 2515 · 096 2540 · 096b 2553의 꼴).
  - 명단: `tests/counter_art_tests.gd` `PORTRAITS`, `tests/stage_tests.gd` `ASSIGNED`, `tests/fifth_opponent_tests.gd` 211행(05를 거는 의뢰 — `load_tree` 차례), `tests/second_opponent_tests.gd` 158행(05 의뢰 목록).
  - `tests/impact.psd1`: 새 데이터는 기존 글롭(`data/commissions/*` · `data/days/*` · `data/tales/*` · `data/day_schedule.tres`)과 역색인에 든다 — 고칠 줄 0.
  - 이름 `draper_belt` · `dance_hall` · `day_87` · `day_90`, 결정 2568~2578 — 저장소에 0건(골든 밖 Grep — 작업 0b가 다시 본다).

## 목표와 범위

이번 작업으로 확인할 결과:

1. **에밀리오의 놀라움이 판으로 선다**: `knot.fathers_sword`가 있는 손의 87일차 첫 손님으로 포목상 에밀리오가 와서, 장터에서 제 이름을 더럽혔던 바르톨로(× 01)의 결투장을 받아 달라 하고 그 아버지 칼에 맬 새 칼띠 감을 외상으로 대겠다 한다(해냄 · 못 해냄 · 돌려보냄 모두 외상은 선다).
2. **오르솔라의 놀라움이 판으로 선다**: `knot.dojo`가 있는 손의 90일차 첫 손님으로 무용 교사 오르솔라가 와서, 제 무도회장 마루를 사범 아고스티노(× 05)의 공개 시합 자리로 내주고 그 시합의 상대(무너뜨림 셋, 베지 않음)를 청한다.
3. 문이 없는 손에게는 두 날이 그날 꼬리(`tail_b3` · `tail_b6`)에서 그 의뢰인의 판만 뺀 목록으로 돈다 — 의뢰인 자리가 비지 않고 앞 셋 규칙(T406 · T409)을 지킨다.
4. 새 의뢰 둘이 T490 대본 채점 줄(해냄 · 실수)로 점수 띠를 지난다(봇 단계 0).
5. `check.ps1 -Turn story-096c2 -Budget 450 -Steps storygold500` → `CHECK: OK`(골든을 다시 쓴 뒤). 골든은 처음 다른 날이 87이고 새로 나타나는 판 이름이 `draper_belt` · `dance_hall`뿐이다.

범위 밖: 늦은 단(096d · 096e), 페루초의 놀라움(096e), 새 그림 · 새 무대 · 상대 파일 · `scripts/` · 봇 단계 · 이벤트 골든 0, 테스트 함수 고침 0(표 · 줄만).

## 설계 결정

2568. **이 계획의 폭**(대신 고름 — 2557의 096c2 줄 안): 의뢰 둘(`variants/`), 이야기 둘(`data/tales/`), 머리 날 파일 둘(새), 일정의 칸 둘 · ext 넷 · `tales` 둘, 노트 넷(에밀리오 · 오르솔라 · 바르톨로 · 아고스티노), 표 · 명단 · T490 줄, 실제 일정 골든 넷. 두 의뢰 모두 결과 표시(`success_flags`) · `sets_flags` · `excluded_flags` · 짝 없음 — 문 하나뿐(2569). 되돌리기: 쉽다(아래 "되돌리기").

2569. **문의 꼴 — `knot.fathers_sword`로 바꾸고 `_gate_errors`는 넓히지 않는다**(메인이 위임한 고름):
- 에밀리오의 판: `requires_flags = ["knot.fathers_sword"]`. 오르솔라의 판: `["knot.dojo"]`.
- 까닭 ① 규칙 문서(`commissions.md` 50행)가 이미 "막간 판의 문은 연계의 매듭 표시(`knot.<연계>`) 하나"라 정했고, 지금 데이터의 모든 문(`GATED_ONE_OFFS` · `NEW_FACES` · `DOOR_SLOTS`)이 그 꼴이다 — 문의 꼴을 하나로 둔다. ② 뜻이 노트와 어긋나지 않는다: `knot.fathers_sword`는 sister_sword를 정산하면 **결과와 상관없이** 선다(노트 50행) — "sister_sword의 결과는 묻지 않는다"가 그대로 참이고, 그 손은 모두 칼을 되찾은(`chain.fathers_sword.3`) 손이다. sister_sword의 세 갈래 한마디(빈 칼집 + 밤에 다시 쥠 / 아직 허리에 / 떨궜는데 피)도 모두 바르톨로가 그 칼을 가진 손이다. ③ 테스트 함수 0줄 — `_gate_errors` · T406 `_flag_sets`(이미 `knot.fathers_sword`를 갈래로 돈다)를 열지 않는다.
- 잃는 손: 칼을 되찾았으나 끝 판(sister_sword)을 거절했거나 못 만난 손. 이 손은 이네스 S1 사본도 못 받고 79일차부터 `throw_match_s1_late`(096c 2561)를 받는 "매듭 없는 손"이라, 놀라움을 매듭 선 손에 두는 편이 막간의 갈림과 맞다. 노트 157행을 이 꼴로 고친다(2575).
- 버린 길: `_gate_errors`에 `chain.<c>.<n>` 꼴을 더함(n ≤ 연계 길이 검사 · 어김 단언 하나 · 규칙 문서 고침이 따라붙어 검토 거리가 늘고, 얻는 것은 위 잃는 손 하나).
- 되돌리기: 쉽다 — 의뢰의 문 한 줄 · `GATED_ONE_OFFS`의 gate · 노트 한 줄(함수를 넓히는 길은 그때 연다).

2570. **에밀리오의 판 `draper_belt`**(대신 고름 — 상대 · 조건 · 값):

| 날 | 누가 | 왜 지금 우리 가게에 오는가 | 무엇을 걸고 | 조건 × 상대 · 무대 | 노트의 어느 칸 |
|---|---|---|---|---|---|
| 87(`tail_b3`) | 포목상 에밀리오 | 아버지 칼을 찾아 들뜬 바르톨로가 그의 가게 앞에 결투장을 내밀었다(노트 46행 "아버지 칼을 찾자 들떠서 아무에게나 또 낸다") | 체면(결투장에 답함) — 그리고 판과 상관없이 칼띠 감의 외상 | **지정 부위 몸통 · 유효타만 × 01 바르톨로**(새 열쇠) · 광장 | 놀라움(노트만 → 판), 속의 필요(원수도 다음 장날의 손님), 장점이 곧 약점(외상도 장부에 적는 바른 셈) |

- 상대를 고른 까닭: 놀라움의 상대가 첫날의 원수 그 사람이라야 읽힌다. 몸통 × 01은 열쇠 0이라 `PAIRED` 줄 없음. 칼띠는 허리에 걸려 "그 띠가 걸린 허리에 한 줄"로 조건이 이야기와 붙는다. 87일차의 01은 끝 단 8(38일차부터).
- 칸: 조건 sub_resource · 자세 칸 · 값 칸(보수 35 · 팁 15 · 평판 `{"accept": 0, "success": 3, "fail": -1, "win": 1}` · 흥정 별 3 · 자세 7 · 3)은 `variants/draper_apron.tres` 그대로(에밀리오의 몸통 판). 무대 · 그림은 `first_blood.tres`의 것(광장 `piazza` · `emilio.png`). 상대 `opponent_01.tres`.

2571. **오르솔라의 판 `dance_hall`**(대신 고름):

| 날 | 누가 | 왜 지금 우리 가게에 오는가 | 무엇을 걸고 | 조건 × 상대 · 무대 | 노트의 어느 칸 |
|---|---|---|---|---|---|
| 90(`tail_b6`) | 무용 교사 오르솔라 | 장날마다 광장에 자리가 없어 다시 연 도장의 공개 시합이 밀린다 — 사범의 마루를 빌리려 다투던 그녀가 제 무도회장 마루를 내주고, 제자들이 봐주는 사범의 상대를 산다 | 공개 시합(구경 값은 도장 빚으로) | **대련 × 05 아고스티노**(`spar.tres`와 열쇠를 나눔 — `PAIRED` 한 줄) · 안뜰 | 놀라움(노트만 → 판), 장점이 곧 약점(〔비침〕 → 〔판〕 — 같은 빠른 셈 "마루가 놀면"이 이번엔 사범을 돕는다), 속의 필요(춤과 칼이 한 마루에) |

- 조건을 고른 까닭: 내일도 가르칠 사범의 공개 시합이라 베지 않는 판이 맞고(`spar.tres` "상처는 안 된다"), 05의 비어 있는 열쇠(손 · 다리)는 무릎을 앓는 늙은 사범(`physician_3`)을 구경꾼 앞에서 긋는 판이 되어 인물과 어긋난다. 열쇠를 나누는 `spar.tres`는 연계 판이 아니라 T404 ③에 걸리지 않는다.
- 칸: 조건 sub_resource와 자세 칸(3 · 3)은 `spar.tres` 그대로(같은 상대 · 같은 판 — 조건 칸은 `masterpiece_3`과도 같다). 값 칸(보수 35 · 팁 20 · 평판 `{"accept": 0, "success": 3, "fail": -1, "win": 1}` · 흥정 별 3)은 `variants/dance_shove_s1_done.tres` 그대로(오르솔라의 막간 판). 무대 · 그림은 `dance_shove_s1_done`의 것(안뜰 `court` · `orsola.png` — 새 무대 0). 상대 `opponent_05.tres`.

2572. **날의 까닭**(대신 고름. 규칙은 080c 2292 그대로 — 머리가 선 줄 · 머리를 뺀 줄 모두 앞 셋 같은 상대 없음(T406 ③) · 날 파일과 머리를 뺀 줄의 날 목록 앞 셋에 져 주기 없음(T409 ⑥ — 걸러진 줄의 셋째도 본다) · 이웃한 같은 틀 없음(T406 ④) · T429. 더해서 이 창의 둘 — 92~98칸 금지(T420 ③), `late_base`가 든 꼬리 금지(T426 ⑤ 라를 열지 않음). 반반 손의 5장 띠 · 엔딩(85 이하)을 피해 86일차부터):

| 날(꼬리) | 에밀리오 × 01(몸통) | 오르솔라 × 05(대련) | 고름 |
|---|---|---|---|
| 79~85 | — | — | 반반 손의 5장 · 엔딩 창 — 비움 |
| 86(b2) | 줄에 01이 셋(사본 · feather_cut), `late_base` | usurer_hand → bet_hand 손 · 손 이웃(T406 ④), `late_base` | 비움 |
| 87(b3) | **됨** — 선 줄 01 · 06 · 03\|13, 뺀 줄 06 · 03\|13 · 07\|05, 몸통 → 받아 주기 | 뺀 줄 셋째가 throw_bet(져 주기) | **`draper_belt`** |
| 88(b4) | 뺀 줄 셋째가 throw_bet, `late_base` | 같음 | 비움 |
| 89(b5) | 앞 셋에 feather_cut(01)이 또(T406 ③) | 됨이나 `late_base` · 87과 이틀 | 비움 |
| 90(b6) | 됨(예비) | **됨** — 선 줄 05 · 01\|12 · 06, 뺀 줄 01\|12 · 06 · 03, 대련 → 첫 피 \| 손 | **`dance_hall`** |
| 91(b7) | `late_base` | `late_base`, 문 선 손의 앞 셋에 대련 둘 | 비움 |
| 92~98 | T420 ③ | T420 ③ | 금지 |

- T429(앞 셋의 사람): 87 — 에밀리오 · 클라라 · 비토리오 / 바르톨로 · 베아트리체 · 로렌초\|마르치아, 90 — 오르솔라 · 에밀리오 · 이네스 / 아고스티노 · 바르톨로\|페루초 · 베아트리체. 의뢰인이면서 상대인 사람 없음.
- 같은 날 바르톨로는 87일차에 둘(머리 · throw_bet), 90일차에 둘(문 없는 손의 fb_pre_gown · throw_bet) — 꼬리의 바르톨로 몫(꼬리마다 둘 이상)과 같은 폭이다.
- 작업 0e가 꼬리 파일로 이 표를 다시 센다. 다르면 C1a 전에 멈추고 메인이 고른다(예비: 에밀리오 90 · 오르솔라 없음은 범위를 줄이므로 고르지 않는다 — 다시 짠다).

2573. **자리 · 날 파일 · 일정**(080c 2293의 꼴):
- 의뢰 `data/commissions/variants/draper_belt.tres` · `dance_hall.tres`, 이야기 `data/tales/draper_belt.tres`(`from_day 87`) · `dance_hall.tres`(`from_day 90`) — `raffaele_pond` 이야기 파일의 꼴(`chain` · `chapter` 빔, `until_day` · `decline_returns` · `decline_wait_days` 0).
- 날 파일(새, `base_guests 5`): 구현자는 꼬리 파일을 복사해 머리를 맨 앞에 넣고 그 의뢰인의 판만 뺀다(손으로 옮기지 않는다).
  - `data/days/day_87.tres` = `draper_belt` + `tail_b3`의 목록에서 `first_blood`(ext `7_first_blood`)만 뺌.
  - `data/days/day_90.tres` = `dance_hall` + `tail_b6`의 목록에서 `dance_shove` · `dance_shove_s1_done`(ext `3_dance_shove` · `92_dance_done`)만 뺌.
  - 새 ext id: 날 파일 안 `103_draper_belt` · `104_dance_hall`. `load_steps`는 ext 수에 맞춘다.
  - 기대(T409 ⑤가 꼬리에서 다시 지음 — 문 판 `usurer_exam` · `draper_gown`은 2563의 `_door_day`로 지남): `day_87` = draper_belt · milliner_hold · fbu_pre_exam · usurer_exam · dance_shove · dance_shove_s1_done · throw_bet · throw_bet_s1_kept · throw_bet_s1_failed · sister_hat · sister_hat_s1_kept · sister_hat_s1_failed, `day_90` = dance_hall · first_blood_pre_gown · draper_gown · sister_hat · 사본 둘 · first_blood_usurer · throw_bet · 사본 둘 · milliner_hold_pre_mask · clara_mask · 사본 둘. 표와 꼬리 파일이 다르면 꼬리 파일이 맞다 — 보고.
- 일정(`data/day_schedule.tres`): ext 넷 — `d_day87` · `d_day90`(`d_day78` 33행 뒤), `t_draper_belt` · `t_dance_hall`(`t_customs_dice` 170행 뒤). `load_steps` 177 → **181**. `days`의 87 · 90번째 칸(인덱스 86 · 89) `ExtResource("tb_3")` · `ExtResource("tb_6")` → `ExtResource("d_day87")` · `ExtResource("d_day90")`. `tales` 끝에 둘(날 차례). 그 밖의 칸 · `loop_from` · `chapters` · `news` 0 변경.
  - `days` 한 줄은 8KB가 넘어 096c 보고서 3번의 꼴로 한다: 스크래치패드의 PowerShell이 옛 줄에서 두 칸만 바꾸고, 바꾼 칸이 정확히 둘이며 바꾸기 전 값이 `tb_3` · `tb_6`이었는지를 단언해 출력한 뒤 `ReadAllText` · `WriteAllText`로 쓴다. `tales` 줄은 Edit(끝 `ExtResource("t_customs_dice")])`가 하나뿐). Bash의 python은 쓰지 않는다. `git diff`로 바뀐 줄이 `load_steps` · ext 넷 · `days` · `tales`뿐인지 본다.

2574. **글**(초안 — 값 · 글은 임시. 구현자가 그대로 넣고 T117 · 한마디 길이 · 버릇 귀띔으로 잰다. 넘치면 고치지 말고 보고 — 메인이 줄인다):

| 의뢰 | 사연(첫 문단 / 둘째 문단) | 해냄 | 못 해냄 | 부분 | 돌려보냄 | 흥정 받음 / 거절 |
|---|---|---|---|---|---|---|
| `draper_belt`(하오체 — `first_blood` · `draper_apron` 그대로) | 장터에서 내 이름을 더럽혔던 그 바르톨로가 아버지 칼을 찾았다더니, 들떠서 내 가게 앞에 결투장을 내밀었소. 칼집을 맨 띠가 낡아 걸을 때마다 덜렁대더군. 그자는 공격이 막히면 성질을 못 이기고 크게 휘두르오. / 그 띠가 걸린 허리에 한 줄만 그어 주시오. 다른 데를 베면 값을 깎겠소. 새 칼띠 감은 내가 외상으로 대 주겠소. 장부에는 적어 두지만, 다음 장날에도 마주칠 사람이니. | 띠가 끊겼다 하오. 새 칼띠 감은 외상 장부에 적었소. 값은 다음 장날에 받겠소. | 띠는 멀쩡하더군. 그래도 칼띠 감은 외상으로 대 주었소. 보수는 없소. | 허리에 긋긴 했는데 딴 데도 건드렸다지. 칼띠 감은 대 주었소. 보수는 깎겠소. | 그렇소? 결투장은 접어 두라 하리다. 칼띠 감은 그래도 외상으로 대 주고. | 외상 장부까지 펴 놓은 사람한테 값을 올리시는군. 좋소. / 셈이 맞지 않소. 처음 값으로 하오. |
| `dance_hall`(해요체 — `dojo_2` · `dance_shove_s1_done` 그대로) | 광장은 장날마다 자리가 없어 사범님 공개 시합이 자꾸 밀렸어요. 그래서 제 무도회장 마루를 내드렸어요. 사범님 도장 마루를 빌리겠다고 다투던 제가요. 그분은 막기만 하면 꾸짖듯 찔러요. / 구경꾼은 진짜 칼을 보러 오는데 제자들은 사범님을 봐줘요. 세 번 무너뜨리시되 베지는 마세요, 내일도 가르치셔야 하니까요. 박자는 제 제자들이 북으로 맞출게요. 마루가 놀면 빚도 안 줄잖아요. | 세 번 무너지실 때마다 북이 맞았어요. 다음 시합도 제 마루에서 하신대요. | 시합이 흐트러졌어요. 마루는 그래도 계속 내드려요. 보수는 못 드려요. | 무너지긴 하셨는데 세 번이 안 됐어요. 북이 빈 만큼 덜게요. | 그래요. 마루는 그래도 비워 둘게요. 상대는 사범님이 찾으시겠죠. | 좋아요, 그 값에 해요. 대신 북 박자에 맞춰 주세요. / 마루를 내준 것도 저예요. 처음 값으로 해요. |

- 어림 글자 수: 사연 약 200 · 205(문단 둘), 한마디 모두 56자 안. 버릇 귀띔은 첫 문단 끝 문장(01 "막히면" · 05 "꾸짖"). 아라비아 숫자 · 큰따옴표 · 조건 이름(대련 · 받아 주기 · 져 주기 · 첫 피 · 무장 해제) 없음, 피를 그리지 않음.
- 두 갈래로 훑음(이 파일을 쓸 때 한 번):
  - `draper_belt` × 문 선 손의 갈래(sister_sword 해냄 · 부분 · 못 해냄, 첫날 판을 맡았는지): "장터에서 내 이름을 더럽혔던"은 `first_blood`의 사연이 세운 일이라 첫날 판을 거절한 손에도 참이다("첫날 판을 다시"처럼 그 판을 치렀다고 단정하는 말은 버림). "아버지 칼을 찾았다더니"는 `knot.fathers_sword` 손 모두(2569). "칼집을 맨 띠"는 sister_sword 해냄 손("빈 칼집만 차고 왔어요" 뒤에도 칼을 다시 쥠)에서도 참이다. 8단의 박(높이)은 말하지 않는다(096c 2565와 같은 폭).
  - `dance_hall` × `knot.dojo` 손의 갈래(dojo_2 해냄 · 못 해냄, 오르솔라 S1을 맡았는지): "도장 마루를 빌리겠다고 다투던 제가요"는 dojo_2를 치른 모든 손에 참이다(그 마루를 얻었다고 말하지 않는다). 발 수업(S1 사본)은 말하지 않는다. "빚"은 dojo_3의 "구경 값으로 빚을 갚기로"(모든 `knot.dojo` 손)를 잇는다.
- 다섯 물음(2168): ⓐ 에밀리오 — 겉(결투장에 답해 체면을 지킴) / 속(원수도 다음 장날의 손님), 오르솔라 — 겉(공개 시합을 열게 함) / 속(춤과 칼이 한 마루에서 같은 무게로) ⓑ 바른 셈(외상도 장부에 — "다른 데를 베면 값을 깎겠소"), 빠른 셈(마루가 놀면 — 이번엔 남의 빚을 위해) ⓒ 해냄 · 못 해냄의 갈림은 띠가 끊김 / 멀쩡함, 무너짐 셋에 북이 맞음 / 흐트러짐 — **놀라움(외상 · 마루)은 모든 갈래에 선다** ⓓ 바뀜: `first_blood` "얼굴은 건드리지 마시오. 다음 장날에도 마주쳐야 하니"(피 한 방울로 셈하던 사람)가 외상을 트는 사람으로, `dojo_2` "사범님께는 미안하지만 마루가 놀면"(사범의 마루를 빌리던 사람)이 제 마루를 내주는 사람으로 ⓔ 바르톨로의 옳음(아버지 칼을 찾은 이의 들뜬 결투장), 아고스티노의 옳음(봐주지 않는 상대와 내일의 수업)은 판의 글이 말한다.

2575. **인물 노트**(091 2167 — **C1a의 첫 걸음**, 데이터와 같은 커밋. 백틱에는 데이터에 있는 플래그 · 경로만 — 새 파일은 같은 걸음에서 지으므로 백틱으로 쓴다):
- **`emilio`**: 놀라움(157행)을 "장터에서 제 이름을 더럽혔던 바르톨로가 아버지 칼을 찾고 그에게 결투장을 내밀자, 칼집을 맨 낡은 띠를 보고 새 칼띠 감을 외상으로 대 준다 — 판의 결과와 상관없이(해냄 · 못 해냄 · 돌려보냄 모두). `data/commissions/variants/draper_belt.tres`(87일차, `knot.fathers_sword`가 있는 손에서만 — 칼을 되찾고 누이의 끝 판까지 치른 손, sister_sword의 결과는 묻지 않는다. 끝 판을 거절했거나 못 만난 손에는 서지 않는다 — 096c2 2569). 복선은 `data/commissions/first_blood.tres` '다음 장날에도 마주쳐야 하니'(그는 원수도 다음 장날의 손님으로 본다). 〔판〕"으로. S1(153행) 끝에 "79일차 뒤 한 번뿐인 판 `data/commissions/variants/draper_belt.tres`(87일차 — 놀라움)." 나오는 판에 경로.
- **`orsola`**: 놀라움(171행)을 "도장이 다시 열린 뒤, 사범의 도장 마루를 빌리겠다고 다투던 그녀가 제 무도회장 마루를 사범의 공개 시합 자리로 내주고 제자들의 북으로 박을 맞춘다 — `data/commissions/variants/dance_hall.tres`(90일차, `knot.dojo`가 있는 손에서만, 해냄 · 못 해냄 모두 마루는 계속 내준다). 복선은 `data/commissions/chains/dojo_2.tres` '마루가 놀면 빚도 안 줄어요'(그녀는 마루를 소유가 아니라 쓰임으로 본다 — 이번엔 제 마루로 그 말을 되받는다). 〔판〕"으로. 장점이 곧 약점(164행) 끝에 "`data/commissions/variants/dance_hall.tres`에서 같은 셈이 '마루가 놀면 빚도 안 줄잖아요'로 사범의 빚을 돕는다." 〔비침〕 → 〔판〕. S1(167행) 끝에 "79일차 뒤 한 번뿐인 판 `data/commissions/variants/dance_hall.tres`(90일차 — 놀라움)." 나오는 판에 경로.
- **`bartolo`**: S1(51행) 끝에 "87일차, `knot.fathers_sword` 손에서 포목상 에밀리오의 한 번뿐인 판 상대로 선다 — 아버지 칼에 맬 칼띠 감을 외상으로 받는다(`data/commissions/variants/draper_belt.tres`)." 나오는 판에 경로(상대). 속(〔비침〕)은 그대로 — 외상은 빚을 말하지 않는다.
- **`agostino`**: 나오는 판의 상대 쪽에 `data/commissions/variants/dance_hall.tres`. S1(〔노트만 → 096〕 — 늦은 단은 096e)은 고치지 않는다.
- 노트에 "놀라움 … 〔노트만 → 096〕"이 에밀리오 · 오르솔라에 남지 않는다(C1a 확인 — Grep). 자리 표(`characters-audit.md`)는 C3가 `INFO T424`로.

2576. **표 · 테스트**(새 ID 0 · 테스트 함수 0줄 — 표와 줄만. `scripts/` 0줄):
- **T410**(`tests/chain_tests.gd` 22행): `GATED_ONE_OFFS`에 `"draper_belt": {"day": 87, "gate": "knot.fathers_sword"}` · `"dance_hall": {"day": 90, "gate": "knot.dojo"}`(주석 "결정 2299 · 2576"). INFO가 "문 달린 판 3(표 3줄)"이 된다. 어김 단언(`raffaele_pond` 사본) 그대로.
- **T404**(`tests/story_tables.gd` `PAIRED`): `[["dance_hall.tres", "spar.tres"], 2571]` 한 줄. `draper_belt`는 열쇠 0이라 줄 없음. INFO "둘인 열쇠"가 하나 는다(= 줄 수).
- **T490**(`tests/score_script_tests.gd`): 줄 넷 — 096b 블록 뒤에 주석 한 줄("096c2의 놀라움 둘(결정 2576): 조건 칸이 draper_apron · spar(= masterpiece_3)와 같아 같은 사건을 경로만 바꿔 쓴다")과 `draper_belt` 해냄 `[_attack(5.0, GRAZE, HEAD), _attack(9.0, HIT, TORSO)]` win 100~100 끝남 · 실수 `[_attack(5.0, HIT, SWORD_ARM), _attack(9.0, HIT, TORSO)]` win 70~70 끝남(`draper_apron_s1_kept` 줄과 같음), `dance_hall` 해냄 · 실수는 `masterpiece_3` 두 줄의 사건 · 띠 그대로(100 끝남 / 시간 다 됨 50 안 끝남). `ROW_COUNT` 42 → **46**, `KIND_COUNT` 6 그대로. 이름 칸의 수("열일곱")는 이미 어긋나 있으나 고치지 않는다(범위 밖 — 보고만).
- **명단**: `PORTRAITS`(`counter_art_tests.gd`) `"draper_belt.tres": "emilio.png"` · `"dance_hall.tres": "orsola.png"`, `ASSIGNED`(`stage_tests.gd`) `piazza.tres` · `court.tres`, `fifth_opponent_tests.gd` 211~212행(기대 목록의 `variants/` 이름순 자리 — `dance_beat.tres` 뒤에 `dance_hall.tres`, 오류 문구의 계획 목록에 "096c2"), `second_opponent_tests.gd` 158행의 05 목록에 `dance_hall.tres`. 구현자는 `raffaele_pond.tres` · `dance_shove_s1_done.tres` · `spar.tres`가 든 tests를 Grep해 01 · 05를 거는 다른 정확한 명단 · 수가 있으면 같은 꼴로 더하고 명단을 보고한다.
- 고칠 것이 없어야 하는 것(떨어지면 데이터를 먼저 의심): T409(두 세트 ① ~ ⑥ — 87 · 90의 머리 날 파일을 ⑤가 꼬리에서 다시 지음), T406(①~⑤ — 문 선 손 · 없는 손의 두 줄, `HEADS_FILLED_END` 78 그대로), T420(② ③ ⑤ — 87 · 90은 92 앞), T426(⑤ ⑧ — 두 날 파일에 `late_base` 없음, 사본 · 문 자리 차례 그대로), T428 · T429(`T429_KNOWN` 0줄), T238(이야기 판은 보지 않음 — `CROSSOVER` 0줄), T198 ⑪(새 표시 0), T117 · 버릇 귀띔(`habit_tests`), T305 · T196(마감 없음), T233, T422~T425(노트), `_gate_errors`.
- 범위 밖의 떨어짐: 79일차 뒤 머리 날 파일이 없다고 박은 테스트 · 도구가 나오면 고치지 말고 보고(메인이 고른다).

2577. **골든 · 걷기의 기대**:
- 다시 씀: `story_walk_100` · `tale_walk_100` · `tale_walk_100_nostory` · `story_walk_500`. `OLD14` 42일 셋 · 이벤트 골든은 SAME.
- 견줌 ① — 날: `tests/golden_day_diff.ps1 -Before <옛> -After <새> -MinDay 87` → 골든마다 `RESULT: OK`(86일차까지 글자까지 같음). `EARLY`면 새 골든을 `golden-old`로 되돌리고 멈춘다.
- 견줌 ② — 새 이름(스크래치패드의 일회용 스크립트, 096c 2564의 꼴): 새 골든의 `digest` 지은 줄 · `walk` 앞 셋 칸의 이름 집합 − 옛 집합 ⊆ `{draper_belt, dance_hall}`.
- 기대: 처음 다른 날 **87**(넷 모두 — 문 선 손은 머리가 서고, 문 없는 손도 `first_blood`가 빠진 목록이라 다름). 이름 밖의 다름(돈 · 평판 · 싸운 수)은 87일차부터 생긴다 — 막지 않고 골든마다 처음 다른 날 · 바뀐 줄 수 · 새 이름별 줄 수를 보고서에.
- 걷기(`tests/run_story_walk.ps1 -Mode base -Hands always,half,halfb`): `RESULT OK`, 바탕(작업 0d)과 다른 줄은 79일차 뒤를 덮는 줄(`walkfoe` 1-98 · 1-end 창 · 주)만이어야 한다 — `walkfoe` 15-34 · 35-54 · 55-74 · `band` · `walkchain` · `walkknot` 다름 0(반반 손의 엔딩 ≤ 85 앞). 01 · 05의 1-98 수를 판정 줄에.

2578. **규칙 갈래와의 겹침 · 확인의 고르기 · 문서**:
- 겹침: `data/day_schedule.tres`(칸 둘 · ext 넷 · `tales`), 새 `day_87` · `day_90`(꼬리 `tail_b3` · `tail_b6`의 사본 + 머리 — 규칙 갈래가 그 꼬리를 고치면 두 날 파일도 같이). 상대 파일 0. 새 사연의 첫 문단이 01("막히면") · 05("꾸짖")의 버릇을 귀띔한다 — R06 · R07(또는 096e)이 그 버릇을 고치면 그 문장도. 096e가 05에 늦은 단을 더하면 `dance_hall`(90일차)의 판 손맛이 바뀐다 — 096e의 볼 거리.
- 확인: 자동 확인은 메인의 `check.ps1` 한 줄(`-Steps storygold500`), verifier는 긴 견줌(V1 — 걷기와 골든)에만, playtester 0(새 화면 0 — 사연 길이는 T117), 봇 단계 · 통계 층 0(T490 줄로). 계획 번호가 바뀌는 자리(096e 뒤)가 아니라 **`-Full` 없음**.
- C3 문서: `docs/DECISIONS.md` "계획 096c2" 절(2568~2578 한 줄씩 + 실행 줄), `docs/story/characters-audit.md`(에밀리오 · 오르솔라 · 바르톨로 · 아고스티노 줄의 수 — `INFO T424`, 096 배정 줄에 "096c2 끝(놀라움 둘)"), `docs/rules/commissions.md` 50행(`GATED_ONE_OFFS` "(한 줄)" → "(세 줄)", 096c2의 두 판 한 구절 — 87 `draper_belt` · 90 `dance_hall`, 문은 그대로 `knot.*`), `docs/rules/day-and-reputation.md` 16행(79~518의 `tail_b*` 가운데 87 · 90일차는 머리 날 파일), `docs/BACKLOG.md`(096-1 닫음), `docs/HANDOFF_BOARDS.md`(볼 거리 한 줄 — `-Day 87|90`: 두 놀라움이 읽히는가, 몸통 × 8단 바르톨로 · 대련 × 05의 손맛), 로드맵 091 411행 096 줄("096c2 끝(2568~2578) · 다음 096d"), `docs/PROGRESS.md` 끝, `CLAUDE.md` 9장 진행 줄의 한 구절("096c2 끝 — 다음은 096d"), `docs/HANDOFF.md`(다음은 096d — 같은 번호라 `/clear` 없이 잇되 컨텍스트 200k 이상이면 이 커밋 뒤에 끊는다).

## 작업 목록

구현은 Sonnet 구현자(메인이 worktree를 정함), 메인은 diff만 본다. **`scripts/` 0줄 · 테스트 함수 0줄**(고쳐야 하면 멈추고 보고).

- 구현자에게: Edit로만 고치고 고친 뒤 다시 읽지 않는다(새 파일은 Write — 파일 하나씩), **편집은 파일 하나 · 표 한 줄씩 작게**, `.tres`의 `load_steps` · ext id를 맞춘다, 불러온 자원은 고치지 않는다(테스트의 사본은 `duplicate()`), 새 이름(파일 · ext id · 결정 번호)을 Grep해 겹치지 않게, 범위 밖의 떨어짐은 고치지 말고 보고, 기존 `walk` · `digest` 줄의 칸 0 변경, 사연 · 한마디의 `length()`를 보고.
- 차례: verifier 묶음(V1) 앞에 메인이 `powershell -ExecutionPolicy Bypass -File C:\godot\bravi\tests\wait_turn.ps1 -Name story-096c2 -MaxWaitSec 0`을 백그라운드로 걸어 "TURN"을 받고 같은 이름을 넘긴다. 끝나면(실패해도) `-Release`. `check.ps1 -Turn story-096c2`는 차례를 스스로 받는다. 폴링 · `sleep` 금지.

### 작업 0 — 바탕(메인)

| # | 할 일 | 완료 확인 |
|---|---|---|
| 0a | `git status` 깨끗 · HEAD `f6bdea2` 또는 그 뒤(`story-096c2`) | 보고서에 HEAD |
| 0b | 두 작업 트리(`git worktree list`)에서 `draper_belt` · `dance_hall` · `day_87` · `day_90` · ext id(`103_draper_belt` · `104_dance_hall` · `d_day87` · `d_day90` · `t_draper_belt` · `t_dance_hall`) · 결정 2568~2578이 0인지 Grep(골든 밖) | 0건 |
| 0c | 아래 "규칙 갈래에 알릴 파일"을 HANDOFF 규칙 갈래 알림 줄로(계획 커밋과 함께) | 커밋 |
| 0d | 걷기의 바탕: `Test-Path $env:TEMP\bravi-096c\v1-walk.txt`. 없으면 096c C1 트리(`e957732`)에서 V1 ①을 먼저 돌려 바탕을 짓는다 | 바탕 파일 경로 |
| 0e | `git diff --stat f6bdea2 -- data/days data/day_schedule.tres`가 비었는지, 근거의 열쇠 둘(몸통 × 01 = 0 · 대련 × 05 = `spar.tres` 하나)을 다시 Grep. 비지 않았거나 다르면 2572 · 2576을 다시 세고, 문제가 있으면 C1a 전에 멈춤(메인이 고름) | 빈 diff · 열쇠 둘 |

### C1 — 노트 · 데이터 · 표 · 골든

구현자는 두 걸음 — **C1a**(①~⑥ 노트와 데이터) → 메인이 diff를 보고 → **C1b**(새 구현자에게 경로 · 계획 버전 · C1a의 diff 요약을 넘김, ⑦~⑨ 표와 명단).

| # | 걸음 | 파일 | 할 일 | 확인 |
|---|---|---|---|---|
| ① | C1a | `docs/story/characters.md` | 2575의 네 사람(한 사람씩 Edit) | T422~T425 |
| ② | C1a | 새 `variants/draper_belt.tres` | `draper_apron.tres`를 떠서 2570의 칸(상대 01 · 무대 · 그림은 `first_blood`의 것) · 2574의 글 · `requires_flags ["knot.fathers_sword"]`, `excluded_flags` 줄은 지움 | T117 · 버릇 귀띔 · T410 ②문 |
| ③ | C1a | 새 `variants/dance_hall.tres` | `dance_shove_s1_done.tres`를 떠서 조건 sub_resource · 자세 칸을 `spar.tres`의 것으로, 2574의 글, `requires_flags ["knot.dojo"]` 그대로 | 같음 |
| ④ | C1a | 새 `data/tales/draper_belt.tres` · `dance_hall.tres`(하나씩) | `raffaele_pond` 이야기 파일의 꼴, `from_day` 87 · 90 | T410 ② |
| ⑤ | C1a | 새 `data/days/day_87.tres` · `day_90.tres`(하나씩) | 2573 — 꼬리 파일을 떠서 머리를 앞에, 그 의뢰인의 판만 뺌 | T409 ⑤ ⑥ · T406 · T426 |
| ⑥ | C1a | `data/day_schedule.tres` | 2573 — ext 넷 · `load_steps` 181 · `days` 두 칸(PowerShell, 단언 출력을 보고) · `tales` 둘 | T420 · T410 |
| ⑦ | C1b | `tests/chain_tests.gd` · `tests/story_tables.gd` | `GATED_ONE_OFFS` 두 줄 · `PAIRED` 한 줄(2576) | T410 · T404 |
| ⑧ | C1b | `tests/score_script_tests.gd` | 줄 넷 · `ROW_COUNT` 46(2576) | T490 |
| ⑨ | C1b | `counter_art_tests` · `stage_tests` · `fifth_opponent_tests` · `second_opponent_tests` · (Grep으로 찾은 명단) | 2576 명단 | 그 테스트 |

- **확인 ①**(메인, C1b 뒤): `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn story-096c2 -Budget 450 -Steps storygold500` → 기대 요약: `fail:` 줄이 `storygold100` · `storygold500`(골든 — 다시 쓰기 전)뿐이고 `storygold`(42일) OK, 고른 테스트 조각 · 스모크 OK, UI 장은 SAME이거나 다름이 연습 화면의 의뢰 목록 장(새 의뢰 둘이 `variants/` 이름순으로 낌)뿐. `PARTIAL`이면 같은 명령을 다시. 다른 `fail:`이 있으면 구현자에게 돌려보낸다(T406 · T409 · T426이면 2572의 표부터 다시 본다).
- **V1**(verifier, 차례 `story-096c2`, 명령 하나씩, 출력은 UTF-8 파일):
  ① `tests/run_story_walk.ps1 -Mode base -Hands always,half,halfb` → `walkfoe,` · `walkfoeweek,` · `walkfoesum,` · `band,` · `walkchain,` · `walkknot,` 줄을 `%TEMP%\bravi-096c2\v1-walk.txt`로. 판정 줄: 걷기 `RESULT OK`, 0d의 바탕과 다른 줄을 기계로 뽑아 목록(기대는 2577 — 방향은 "바탕 → 새"로 적는다).
  ② 골든 쓰기 전 지금 파일을 `%TEMP%\bravi-096c2\golden-old\`에 복사 → 100일 셋(`-Mode base -WriteGolden` · `-Mode base -NoStory -WriteGolden` · `-Mode base -Hands always -WriteGolden`) · 500일(`-Long`의 쓰기 명령 — 096c V1 ②와 같은 명령) → `RESULT: OK` 넷.
  ③ 2577의 견줌 ①(`-MinDay 87`) · ②와 골든마다 처음 다른 날 · 바뀐 줄 수 · 새 이름별 줄 수. 하나라도 어긋나면 새 골든을 `golden-old`로 되돌리고 멈춤.
  ④ `git status --porcelain -- tests/golden` → 100일 셋 · 500일만.
- **확인 ②**(메인): 같은 `check.ps1 ... -Steps storygold500` 한 줄 → 마지막 줄 `CHECK: OK`(`storygold100` · `storygold500` OK).
- 커밋 **C1**.

### C3 — 문서(메인)

- 2578의 문서 목록. `docs/reports/096c2-surprise-tales.md`(10장 형식): 완료 기준의 줄, 2569의 고름과 까닭, 골든 견줌, 글자 수, `check.ps1` 요약.
- **확인 ③**(메인, 자리 표 · 규칙 문서를 고친 뒤 커밋 전): 같은 `check.ps1 ... -Steps storygold500` 한 줄 → `CHECK: OK`, 요약의 `INFO T424` 네 사람의 줄을 자리 표에.
- 커밋 **C3**.

## 완료 기준

1. 87일차: `knot.fathers_sword`가 있는 손의 첫 손님이 `draper_belt`(에밀리오 × 01 몸통), 없는 손은 `tail_b3`에서 `first_blood`만 빠진 목록. 90일차: `knot.dojo`가 있는 손의 첫 손님이 `dance_hall`(오르솔라 × 05 대련), 없는 손은 `tail_b6`에서 오르솔라 판만 빠진 목록. T409 · T406 · T426 · T428 · T429 OK.
2. T410 OK — 문 달린 판 셋(표 셋), 두 판의 문이 `knot.*` 하나이고 그 밖의 플래그 · 짝 0. `_gate_errors` diff 0줄.
3. T404(둘인 열쇠 = `PAIRED` 줄 수, `dance_hall` · `spar` 한 줄) · T490(46줄, 새 넷이 띠 안) · T117 · 버릇 귀띔 · 명단 · T420 OK.
4. 노트: 에밀리오 · 오르솔라의 놀라움이 〔판〕이고 "〔노트만 → 096〕"이 그 두 줄에 남지 않음, 오르솔라 장점이 곧 약점 〔판〕, 바르톨로 · 아고스티노의 나오는 판에 새 경로. T422~T425 OK.
5. 골든: 넷을 새로 쓰고 86일차까지 글자까지 같음(`-MinDay 87` OK), 새 이름 ⊆ `{draper_belt, dance_hall}`, 처음 다른 날 87. `OLD14` 셋 · 이벤트 골든 SAME. 걷기 `RESULT OK`, `walkfoe` 15-74 창 · `band` · `walkchain` · `walkknot` 다름 0.
6. 마지막 트리에서 `check.ps1 -Turn story-096c2 -Budget 450 -Steps storygold500` → `CHECK: OK`.

## 위험

- **W1 꼬리 위의 앞 셋 규칙**: 2572의 셈은 꼬리 파일의 지금 차례에 기댄다(096c가 `tail_b1`을 고쳤듯 차례가 바뀌었으면 다시 센다 — 작업 0e). 확인 ①에서 T406 ③ · ④나 T409 ⑥이 떨어지면 날을 2572 표의 다음 "됨"으로 옮기지 말고 메인에게 — 예비 자리가 없다(87 · 90만 셋째 규칙 · `late_base` · T420 ③을 함께 지난다).
- **W2 86일차 전의 골든이 다름**: 날 목록 스크립트가 다른 칸을 건드렸거나 걷기가 뒷날 목록을 미리 읽는 것 — 멈추고 까닭을 보고서에. 칸 위치가 틀리면 T420 ⑤ · T410 ②("첫째가 아니다")가 먼저 잡는다.
- **W3 못 해냄 · 다친 손의 띠**: 엔딩 한도가 100인 손은 87 · 90일차 판으로 평판 · 끝낸 수가 바뀌어 5장 · 엔딩 날이 움직일 수 있다(걷기의 세 손 밖 — `storylong`에서만 보임). 이번 확인 밖이라 기록만 하고, 다음 `-Full`(096e 뒤)에서 본다.
- **W4 연습 목록 장**: 새 의뢰 둘이 연습 선택 목록에 낀다 — 다른 UI 장의 DIFF면 멈춘다(096c는 SAME이었다).
- **W5 규칙 갈래가 `tail_b3` · `tail_b6` · `day_schedule.tres`를 고침**: 아래 절. 겹치면 096c2가 공용 커밋을 받은 뒤 ⑤ · ⑥을 다시 짓는다(두 날 파일은 꼬리의 사본이라 같이 고친다).
- **W6 메모리**: `check.ps1`은 전경으로, `PARTIAL`이면 같은 명령을 다시. verifier의 걷기는 한 명령씩.

## 규칙 갈래에 알릴 파일(작업 0c — HANDOFF의 알림 줄로)

- `data/day_schedule.tres`: ext 넷(`d_day87` · `d_day90` · `t_draper_belt` · `t_dance_hall`) · `load_steps` 181 · `days`의 87 · 90번째 칸이 머리 날 파일(나머지 79~518 · `loop_from` · `chapters` · `news` 0 변경) · `tales` 끝 둘.
- 새 `data/days/day_87.tres`(= `draper_belt` + `tail_b3` − `first_blood`) · `day_90.tres`(= `dance_hall` + `tail_b6` − 오르솔라 판 둘). 꼬리 `tail_b3` · `tail_b6`을 고치는 변경은 이 두 파일에도.
- 새 `data/commissions/variants/draper_belt.tres`(× 01 몸통, 문 `knot.fathers_sword`, 첫 문단이 01의 버릇 "막히면" 귀띔) · `dance_hall.tres`(× 05 대련, 문 `knot.dojo`, 첫 문단이 05의 버릇 "꾸짖" 귀띔), 새 `data/tales/draper_belt.tres` · `dance_hall.tres`. 01 · 05의 버릇이나 조건 스크립트를 고치면 이 사연 · T490 줄도.
- 테스트: `tests/chain_tests.gd`(`GATED_ONE_OFFS`), `tests/story_tables.gd`(`PAIRED`), `tests/score_script_tests.gd`(T490 `ROW_COUNT` 46), 명단(`counter_art_tests` · `stage_tests` · `fifth_opponent_tests` · `second_opponent_tests`), 골든 100일 셋 · 500일.
- `docs/rules/commissions.md` 50행 · `docs/rules/day-and-reputation.md` 16행(C3 — 메인이 고친다).
- 096c2도 상대 파일 0줄이다.

## 되돌리기

- 날 목록의 두 칸을 `tb_3` · `tb_6`으로, ext 넷 · `tales` 둘을 지우면 096c의 일정이다. 의뢰 · 이야기 · 날 파일 여섯은 지운다(골든은 096c의 것으로). 표의 세 줄(`GATED_ONE_OFFS` 둘 · `PAIRED` 하나) · T490 넷 · 명단을 지운다. 노트는 096c의 것으로.

## 대신 고른 것

- 2569 문을 `knot.fathers_sword`로(함수를 넓히지 않음), 2570 에밀리오 × 01 몸통(외상은 모든 갈래에), 2571 오르솔라 × 05 대련(`PAIRED` 한 줄), 2572 날 87 · 90(꼬리 b3 · b6 — `late_base` 없는 꼬리, 92 앞, 반반 엔딩 뒤), 2574 글(임시).
