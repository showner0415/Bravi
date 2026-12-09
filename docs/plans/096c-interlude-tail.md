# 계획 096c — 되풀이 입체화 ㄷ: 막간 꼬리 `tail_b*` · 일정 밖 판 셋의 문 자리 · 바르톨로 셋째 갈래

- 계획 번호: 096c(096의 덧계획 — 결정 2533 나눔의 셋째 줄, 이 계획이 다시 096c · 096c2로 나눈다 — 2557) · 버전 **v2** · 2026-12-09
- v2 고친 자리(1회차 검토 — tech T1, 비차단 하나 받음): 2563 · 작업 ⑦ · 완료 기준 4 · W1에 T189 ③ ㉱(`tail_` · `tail_b` 따로 세기), 2563 · ⑦에 T409 ⑤ 기대 짓기의 `DOOR_SLOTS` 문 판 통과(096c2 대비), 2565에 design 비차단의 판단 한 줄(그대로 둠).
- 개발 단계: 6단계 뒤의 메인 스토리 묶음(진행 중 ①). 로드맵 `docs/plans/091-long-run-roadmap.md` 411행의 096 줄 · 메인이 대신 고르는 묶음.
- 가지: `story-096c`(096b 끝 커밋 `7b9e225` 위). 믿는 바탕: 096b C3 트리 `dc252ab`의 `check.ps1 -Steps storygold500` OK.
- 번호: 결정 **2557~2567**, 새 테스트 0(같은 ID를 고쳐 쓴다 — T409 · T189 · T420 · T426 · T404 · T198 · T428 · T238 · `_flag_sets` · 명단).

## 사용자에게 물을 것

- **없다.** 단계를 넘지 않고(091 안), 묶음 범위(2533의 096c 줄)를 바꾸지 않는다 — 096c2로 나눈 것은 같은 몫을 덧계획으로 자른 것뿐이다(2557).

## 근거

- **096 계획 v2**(`docs/plans/096-recurring-depth.md`): 2533 096c 줄(`tail_b*` 79일차부터 — 마지막 머리 날 파일 78 뒤라 T409 ⑤의 머리 날 다시 짓기가 없다, 일정 밖 되풀이 판 셋의 문 자리 · `NEW_FACES` · `CROSSOVER`, 바르톨로 셋째 갈래 · 거절 · 못 만난 손의 8단 까닭 — 날로 거른 S0 사본, 놀라움 이야기 둘, 094 급 · 골든 79일차부터, 날 목록을 고친다), 61~62행(차례의 까닭 · 같은 번호라 `/clear` 없이 · `-Full`은 096e 뒤), 2535(묶음 꼴), 2540 · 2541(테스트 · 골든의 꼴). 096b v2(`docs/plans/096b-gasparo-vittorio-s1.md`)의 작업 목록 · 확인 절 · "규칙 갈래에 알릴 파일" 절을 본뜬다.
- **결정**: 2170 ①(막마다 꼬리 세트 — 날 목록이 그 창에서 그 세트를 가리킨다, S1 = 막간), 2182(날 목록 518 · `loop_from` 512 — 99~518은 꼬리 일곱의 같은 차례, "뒤의 판 계획이 그 칸을 바꾼다"), 2245 · 094 108행(바르톨로 8단 38일차, 셋째 갈래 · 거절 · 못 만난 손의 까닭은 S0에 날로 거를 자리가 없어 `tail_b*`가 싣는다), 2246(꼬리의 나머지 판은 첫 문단을 바꾸지 않는다), 2271 · 2273(문 자리 — `before`는 `same_as`의 같은 판 사본이고 `excluded_flags`에 문 하나, 표 `DOOR_SLOTS`, `PAIRED` 한 줄), 2334 · 2368(`draper_gown` — 에밀리오 × 12 페루초, 일정 밖, 문 자리는 096), 2396(`usurer_exam` — 비토리오 × 13 마르치아, 대련), 2464(`bet_hand` — 가스파로 × 14 우고), 2514(우고는 `bet_hand`가 꼬리에 들기 전까지 되풀이 상대가 아님 — BACKLOG 087-4), 2551(T198 ⑪ — 096c는 done · kept 표시를 새로 남기지 않아 걸리지 않는다).
- **BACKLOG**: 094-1(바르톨로 셋째 갈래 → `tail_b*`), 083-1(`draper_gown` 문 자리), 096-1(놀라움 둘 → 096c2).
- **노트** `docs/story/characters.md`: `bartolo` S1(51행 — 셋째 갈래의 말 "결투장을 하도 내고 다니더니 막혀도 한 박을 더 이어요"), `emilio` S0(152행 — `draper_gown`은 "꼬리는 096"), `ferruccio` · `marzia` · `ugo`(나오는 판).
- 코드 · 데이터로 확인한 것(이 파일을 쓸 때):
  - `scripts/economy/day_schedule.gd`: n ≤ 518이면 `days[n − 1]`, 그 뒤는 `loop_from` 512부터 되돈다. `data/day_schedule.tres` — `load_steps=170`, 꼬리 ext id `tl_1`~`tl_7`(34~40행), `days`(185행 — 한 줄 518칸), `loop_from = 512`. 머리 날 파일은 `day_78`이 마지막이고 79~518일차 칸은 모두 `tl_K`(K = (n − 15) mod 7 + 1)다.
  - 꼬리 일곱의 S0 차례(사본 · 문 자리를 접은 것, 상대): tail_1 `usurer_hand`(06) · `first_blood`(01) · `legs_only`(02) · `sister_hat` · `throw_bet`(01) · `feather_cut`(01) / tail_2 `draper_apron`(07) · `usurer_hand` · `legs_only` · `bet_head`(07) · `throw_match`(01) · `feather_cut` / tail_3 `milliner_hold`(06) · `first_blood_usurer`(03) · `dance_shove`(07) · `throw_bet` · `first_blood` · `sister_hat` / tail_4 `usurer_hand` · `draper_apron` · `legs_only` · `throw_bet` · `feather_cut` · `throw_match` / tail_5 `bet_head` · `feather_cut` · `first_blood_usurer` · `dance_shove` · `throw_match` · `first_blood` / tail_6 `dance_shove` · `first_blood` · `sister_hat` · `first_blood_usurer` · `throw_bet` · `milliner_hold_pre_mask`(→ `clara_mask` 11) / tail_7 `bet_head` · `first_blood_usurer` · `legs_only` · `milliner_hold_pre_mask` · `throw_match` · `draper_apron`. 의뢰인 여섯(에밀리오 · 클라라 · 오르솔라 · 이네스 · 가스파로 · 비토리오)이 꼬리마다 하나씩, `base_guests 5`.
  - 문 자리가 될 `same_as` 셋 — `first_blood.tres`(에밀리오 × 01, 꼬리 1 · 3 · 5 · 6) · `variants/first_blood_usurer.tres`(비토리오 × 03, 꼬리 3 · 5 · 6 · 7) · `variants/bet_head.tres`(가스파로 × 07, 꼬리 2 · 5 · 7)는 플래그 · 짝 칸이 없다(Grep 0). 그 사람의 다른 꼬리 판(`draper_apron` · `usurer_hand` · `throw_bet`)은 묶음의 플래그를 가져 `before`의 `excluded_flags = [문]` 하나(T426 ⑧ 가)를 못 지킨다 — 그래서 이 셋이다. `draper_gown` · `usurer_exam` · `bet_hand`도 플래그 0.
  - 새 얼굴의 문(`tests/story_tables.gd` `NEW_FACES` 92~97행): 12 `knot.town_gown`(`town_gown_4` 54일차) · 13 `knot.masterpiece`(`masterpiece_3` 58일차) · 14 `knot.relic`(`relic_4` 78일차). 끝 단의 `from_day`: 12 = 50 · 13 = 58 · 14 = 74 — 모두 79 전이라 T409 ④(꼬리 판은 끝 단)가 79일차부터 선다.
  - 12 · 13 · 14를 상대로 쓰는 연계 판(T238이 볼 것 — 12 · 13 · 14가 날 목록에 서면 되풀이 상대가 된다): 12 — `appeal_2` · `town_gown_1` · `town_gown_3` · `physician_1`, 13 — `masterpiece_1` · `masterpiece_2` · `masterpiece_3` · `wedding_1`, 14 — `relic_1` · `relic_4` · `physician_2`(`data/commissions/chains/` Grep). 열하나.
  - `tests/week2_frame_tests.gd` T409(`_tail_breadth_errors` 1431~1515행): 15~98일차를 `tails[(n − 15) % 7]`(tail_1~7)과 견줘, 꼬리 파일이 아니면 머리 날 파일로 보고 ⑤(머리 + 그날 꼬리 − 머리 의뢰인)를 따진다 — 79~98일차가 `tail_b*`이면 ⑤가 떨어진다. `_folded_copies`(1545행) · `_wide_stems`(1533행)는 `DOOR_SLOTS`를 읽는다. `_flag_sets`(686행)는 `RECURRING_STEPS`의 갈래와 그 S0의 문만 더한다. ⑤의 기대 짓기(1503~1506행)는 `requires_flags`가 있고 `RECURRING_STEPS`에 없는 판을 건너뛴다 — 문을 단 판 셋이 여기에 든다.
  - 같은 파일 T189 ③ ㉱(`t189_real_schedule` 442~454행): `data/days/`에서 `begins_with("tail_")`인 파일을 세어 `tails == 7`을 단언하고(454행), 저마다 15~98일차에 한 번은 서는지 본다(450행 `range(15, 99)`). `tail_b*`도 이 접두에 걸려 수가 14가 된다.
  - `tests/long_frame_tests.gd` T420 ②(251~253행): 92~518번째 칸이 `tail_%d`인지 본다. ③(옛 식과 같은 객체) · ④(서로 다른 파일 수)는 배열의 칸을 견주므로 그대로 선다.
  - `tests/chain_tests.gd`: T428 ②(`_face_errors` 1091행 · 1159~1160행)는 1~98일차와 `tail_1~7`만 본다. T404(`_same_duel_base` 478행 · `_combo_errors` 493행 — 열쇠의 단위가 셋이면 [①], 둘이면 `PAIRED`에 있어야 하고, 575행이 "둘인 열쇠 수 = `PAIRED` 줄 수"). 지금 `first_blood`의 열쇠는 `first_blood_poor`와, `first_blood_usurer`는 `wedding_2`와 이미 둘이다(`PAIRED` 813 · 2439) — `before` 사본이 따로 단위가 되면 셋이 된다.
  - `tests/stage6_tests.gd` `_without_same_duel_copies`(184~198행), `tests/character_tests.gd` T426(`placement_problems` 822행 · `door_problems` 855행 · `door_placement_problems` 879행 · `_day_lists` 895행 — `tail_`로 시작하는 파일은 꼬리(날 −1)로 읽는다 → `tail_b*`도 꼬리로 읽힌다). ⑧의 `slot_from`은 `step_base`가 `RECURRING_STEPS`의 S0이 아니면 −1 — 꼬리 판에서만 "before 뒤에 S0"을 강제한다.
  - `tests/story_tests.gd` T238(`_recurring` 961행 — 날 목록 전부의 비이야기 판의 의뢰인 · 상대, `_overlap_errors` 981행, 낡은 줄 `_stale_overlap_rows` 1004행).
  - `throw_match.tres`(이네스 × 01 · 져 주기 · `court` · 보수 40 · 팁 30 · 평판 0 · +3 · −1 · 흥정 별 4 · `excluded_flags ["knot.fathers_sword"]`), 사연 첫 문단에 01 귀띔 "막히면".
  - 이름 `tail_b*` · `throw_match_s1_late` · `*_pre_gown` · `*_pre_exam` · `*_pre_hand`, 결정 2557~2567 — 저장소에 0건(골든 밖 Grep — 작업 0b가 다시 본다).

## 목표와 범위

이번 작업으로 확인할 결과:

1. **79일차부터 막간 꼬리 세트가 돈다**: 날 목록의 79~518번째 칸이 `tail_b1`~`tail_b7`(같은 위상 — 79일차 = `tail_b2`)을 가리키고, 1~78일차의 날은 한 글자도 바뀌지 않는다(골든 78일차까지 같음).
2. **일정 밖 판 셋이 문이 선 손에게 꼬리로 선다**: `knot.town_gown`이 있는 손은 `tail_b1` · `tail_b6`의 `first_blood` 자리에 `draper_gown`(에밀리오 × 페루초), `knot.masterpiece`가 있는 손은 `tail_b3` · `tail_b7`의 `first_blood_usurer` 자리에 `usurer_exam`(비토리오 × 마르치아), `knot.relic`이 있는 손은 `tail_b2` · `tail_b5`의 `bet_head` 자리에 `bet_hand`(가스파로 × 우고). 문이 없는 손은 같은 판 사본(`before`)으로 지금과 같은 판을 받는다 — 어느 손 · 어느 날에도 의뢰인 자리가 비지 않는다.
3. **바르톨로 8단의 까닭이 셋째 갈래 · 거절 · 못 만난 손에게도 닿는다**: `knot.fathers_sword`가 없는 손은 `tail_b*`의 이네스 자리에서 S0 대신 날로 거른 같은 판 사본 `throw_match_s1_late`(첫 문단이 "막혀도 한 박을 더"를 귀띔)를 받는다. 매듭이 선 손은 지금처럼 S1 사본.
4. 페루초 · 마르치아 · 우고가 되풀이 상대가 되어 그들이 선 연계 판 열하나가 `CROSSOVER`에 든다(T238 OK).
5. `check.ps1 -Turn story-096c -Budget 450 -Steps storygold500` → `CHECK: OK`(골든을 다시 쓴 뒤), 골든은 처음 다른 날이 79이고 새로 나타나는 판 이름이 2564의 일곱뿐이다.

범위 밖: 놀라움 이야기 둘(096c2 — 2557), 늦은 단 · 봇 판(096d · 096e), `draper_gown` · `usurer_exam` · `bet_hand`의 S1 사본(2560), `walkfoe` 문턱(79일차부터라 1막 창 15~74와 안 닿는다 — 기록만). `scripts/` 0줄 · 상대 파일 0 · 새 그림 0 · 봇 단계 0 · 이벤트 골든 0.

## 설계 결정

2557. **096c를 둘로 나눈다**(대신 고름 — 2533 096c 줄의 몫 안):

| 계획 | 범위(한 줄) | 크기 · 확인 | 규칙 갈래와 겹침 |
|---|---|---|---|
| **096c**(이 파일) | 막간 꼬리 `tail_b1~7`과 날 목록 79~518, 일정 밖 판 셋의 문 자리(`DOOR_SLOTS` 셋), `CROSSOVER` 열하나, 바르톨로 셋째 갈래 · 거절 · 못 만난 손의 날로 거른 S0 사본 | 094 급 · 테스트 함수 고침 · 골든(79일차부터) | `day_schedule.tres` |
| **096c2** | 놀라움 이야기 둘(에밀리오 · 오르솔라 — `data/tales/`의 문 달린 한 번뿐인 판, T410 `GATED_ONE_OFFS`), 79일차 이후 머리 날 파일 둘(`tail_b*`에서 지음 — 2563의 T409 창이 ⑤를 본다), 대본 채점 줄, 골든. 참고: `_gate_errors`(`chain_tests.gd` 965행)는 문을 `knot.*`만 받는다 — 에밀리오 놀라움의 문(노트 157행 `chain.fathers_sword.3`)을 `knot.fathers_sword`로 고칠지, 함수를 넓힐지 096c2가 고른다 | 096b 급 | `day_schedule.tres`(머리 날 칸 둘) |

- 까닭: 놀라움 둘은 79일차 이후의 머리 날 파일이 필요하고, 그 파일은 `tail_b*`에서 짓는다 — `tail_b*`와 T409의 창이 먼저 서야 한다. 바르톨로 사본은 `tail_b*` 안에만 서는 판이라 함께 둔다. 한 계획에 넷을 다 넣으면 테스트 함수 고침(2563)과 새 의뢰의 채점 · 일정 자리를 한 번에 확인해야 해 실패의 까닭을 가르기 어렵다. 골든은 두 번 흔들리지만 처음 다른 날이 저마다 분명하다(096c 79, 096c2 그 머리 날).
- 096c2 뒤에 096d · 096e. 같은 번호라 `/clear` 없이 잇는다(컨텍스트 200k 이상이면 끊는다 — CLAUDE.md 11장). 되돌리기: 쉽다(계획 파일의 일).

2558. **`tail_b*`의 꼴과 자리**(대신 고름 — 2170 ①):
- 새 날 파일 일곱 `data/days/tail_b1.tres` ~ `tail_b7.tres`. `tail_bK`는 `tail_K`의 사본(차례 · 묶음 사본 · 문 자리 · `base_guests 5` 그대로)에 2560 · 2561의 갈아 끼움만 한 것이다. 096 · 096b의 S1 사본은 막간(S1)의 판이므로 그대로 싣는다.
- 위상: `tail_bK`는 `tail_K`가 서던 칸에 선다(K = (n − 15) mod 7 + 1). 79일차 = `tail_b2`, 99일차 = `tail_b1`, 519일차부터는 `loop_from` 512(`tail_b1`)로 되돈다 — 위상이 그대로라 518 → 519의 이음매도 그대로다.
- 79일차부터인 까닭: 마지막 머리 날 파일이 78이라 79~98일차는 꼬리 칸뿐이다 — 머리 날 파일을 `tail_b`에서 다시 지을 것이 없다(2533). 2막 첫 장 전의 막간 창은 손마다 다르지만(2170 ① — 날 창이 세트를 가리킨다), 097의 `tail_c*`가 그 창을 다시 자른다.
- 이름은 `tail_b`로 시작한다 — `_day_lists`(T426)가 `tail_` 접두로 꼬리를 읽어 고칠 것이 없다.
- 되돌리기: 쉽다 — 날 목록의 `tb_K`를 `tl_K`로 되돌리면 지금과 같은 일정이다.

2559. **날 목록 고침**(`data/day_schedule.tres`):
- ext_resource 일곱 `tb_1` ~ `tb_7`(`res://data/days/tail_bK.tres`)을 `tl_7` 줄(40행) 뒤에, `load_steps` 170 → **177**.
- `days`의 79~518번째 칸(배열 인덱스 78~517, 440칸): `ExtResource("tl_K")` → `ExtResource("tb_K")`(같은 K). 1~78번째 칸 · `loop_from 512` · `tales` · `chapters` · `news`는 0 변경.
- 한 줄 518칸이라 손으로 고치지 않는다(092 C2-1의 꼴): 구현자가 스크래치패드의 PowerShell로 옛 줄에서 새 줄을 지어(78번째 칸까지 그대로, 그 뒤 칸마다 `tl_K` → `tb_K`, 바꾼 칸이 440이고 바꾸기 전 칸이 모두 `tl_K`였는지 · K가 (n − 15) mod 7 + 1과 같은지를 스크립트가 단언) 그 글을 Edit로 넣는다. Bash의 python은 쓰지 않는다. 확인은 T420(2563).

2560. **일정 밖 판 셋의 문 자리**(대신 고름 — 2368 · 2396 · 2464의 "꼬리 자리는 096"):
- 판 셋에 문 한 줄씩(`requires_flags`): `variants/draper_gown.tres` ← `knot.town_gown`, `variants/usurer_exam.tres` ← `knot.masterpiece`, `variants/bet_hand.tres` ← `knot.relic`(`NEW_FACES`의 gate 그대로 — T428 ② · T409 ④). 연습 화면은 플래그로 거르지 않아(`scripts/` Grep — `allowed_by`는 `day_data.gd` · `tale_line.gd`뿐) 연습 목록은 그대로다.
- 같은 판 사본 셋(`before` — 2271 꼴, `same_as`와 판 · 글 · 그림 · 무대가 같고 `excluded_flags`에 그 문 하나): `variants/first_blood_pre_gown.tres`(= `first_blood.tres`, `knot.town_gown`) · `variants/first_blood_usurer_pre_exam.tres`(= `first_blood_usurer`, `knot.masterpiece`) · `variants/bet_head_pre_hand.tres`(= `bet_head`, `knot.relic`).
- 자리(꼬리마다 `before` 바로 뒤에 그 S0 — T426 ⑧ 다): `tail_b1` · `tail_b6`의 `first_blood` → `first_blood_pre_gown` + `draper_gown`, `tail_b3` · `tail_b7`의 `first_blood_usurer` → `first_blood_usurer_pre_exam` + `usurer_exam`, `tail_b2` · `tail_b5`의 `bet_head` → `bet_head_pre_hand` + `bet_hand`. 나머지 자리(`tail_b3` · `b5`의 `first_blood`, `tail_b5` · `b6`의 `first_blood_usurer`, `tail_b7`의 `bet_head`)는 원본 그대로다.
- 자리 고름의 까닭: 판 하나가 꼬리 둘에(T409 ②의 "둘 이상"과 같은 폭) 서고 원본도 남아, 첫날 판(`first_blood`)과 굴리엘모의 마지막 꼬리 판(`bet_head` — 2538 "07이 꼬리에서 아주 사라지지 않게")이 문 선 손에게도 이레마다 한 번 이상 선다. `draper_gown` 둘째 자리 · `usurer_exam` 둘째 자리는 의뢰인 자리의 앞쪽(둘째)이라 문 선 손이 실제로 만난다.
- 앞 셋(근거의 차례로 셈): 갈아 끼움은 한 칸의 상대만 12 · 13 · 14(꼬리마다 한 번씩)로 바꾸므로 T406 ③ · T192(거른 앞 셋에 같은 상대 둘)에 새로 걸릴 수 없고, 거르지 않은 앞 셋(T409 ③ 바깥 얼굴 · ⑥ 져 주기 없음)도 `tail_K`와 같은 얼굴이 남는다(`tail_b5` = 07 · 14 · 01, `tail_b7` = 07 · 03 · 13 등). 작업 0e가 다시 센다.
- **S1 사본은 두지 않는다**(2368의 "S1 사본"을 고침): 세 판은 그 상대의 연계가 끝난 뒤에야 서는 판이라 이미 막간의 판이고, 그 의뢰인의 S1은 096 · 096b의 묶음(`draper_apron` · `usurer_hand` · `throw_bet`)이 진다. 다음 단계(S2)는 097.
- 되돌리기: 쉽다 — 꼬리의 두 칸을 원본 하나로, 판 셋의 `requires_flags`를 지우면 일정 밖으로 돌아간다.

2561. **바르톨로 셋째 갈래 · 거절 · 못 만난 손 — 날로 거른 S0 사본**(BACKLOG 094-1, 대신 고름):
- 새 의뢰 `variants/throw_match_s1_late.tres`: `throw_match.tres`의 같은 판 사본(조건 · 상대 · 무대 · 그림 · 보수 · 팁 · 평판 · 흥정 별 · 정산 한마디 넷 · 흥정 둘 · `excluded_flags ["knot.fathers_sword"]` 글자까지 같음)이고 **`dialogue`만 다르다**(2565).
- 자리: `tail_bK`에서 `throw_match`가 서던 자리(`tail_b2` · `b4` · `b5` · `b7`)에 `throw_match_s1_late`, 그 바로 뒤에 `throw_match_s1_kept` · `_s1_failed`(지금 차례). `throw_match` S0은 `tail_b*`에 서지 않는다.
- 갈래 하나로 셋째 갈래(`chain.fathers_sword.3` 없음)와 거절 · 못 만남(칼은 찾았으나 매듭 없음)을 함께 받는다: 노트의 셋째 갈래 말("결투장을 하도 내고 다니더니 막혀도 한 박을 더")은 칼을 찾았는지와 상관없이 참이라 사본 둘로 가르지 않는다(`chain.fathers_sword.3`로 가르면 2242의 "한 줄에 사본 둘까지"를 넘는다).
- 표: `RECURRING_STEPS`의 `throw_match` 줄에 칸 하나 `"late_base": "res://data/commissions/variants/throw_match_s1_late.tres"`(2535 `foe`처럼 선택 칸 — 다른 줄에는 없다). 뜻: `tail_b*`에서 S0 자리를 잇는 같은 판 사본.
- 남는 틈: 38~78일차에는 그 손들이 여전히 S0만 본다(의뢰에 날 칸이 없어서 — 094 108행). 79일차 뒤의 첫 만남부터 까닭이 선다. 판 S-L-1 물음 ④(앞선 귀띔이 첫 만남을 납득시키는가)는 그대로 남는다. BACKLOG에 096c-1로 적는다(2566).
- 되돌리기: 쉽다 — 꼬리의 사본을 `throw_match`로, 표 칸을 지우면 된다.

2562. **`CROSSOVER` 열하나**(`tests/story_tables.gd` — T238): 12 · 13 · 14가 날 목록(`tail_b*`)에 서서 되풀이 상대가 되므로 그들이 선 연계 판이 겹침이 된다. 겹침은 의도다(그 연계가 그 상대의 첫 얼굴이고, 꼬리 판은 그 연계의 끝 표시를 문으로 요구한다 — 2267). 줄: `appeal_2` · `town_gown_1` · `town_gown_3` · `physician_1` → `opponent_12.tres`, `masterpiece_1` · `masterpiece_2` · `masterpiece_3` · `wedding_1` → `opponent_13.tres`, `relic_1` · `relic_4` · `physician_2` → `opponent_14.tres`, 모두 `"decision": 2562`. 주석 한 줄("결정 2562: 일정 밖 판 셋이 `tail_b*`에 서서 12 · 13 · 14가 되풀이 상대가 됨"). 구현자는 T238의 실제 출력(`[실제]` · `[표]`)으로 줄을 맞추고, 근거의 열하나와 다르면 보고한다. `NEW_FACES` · `CHARACTER_KINDS`는 0 변경(셋 다 이미 줄이 있다).

2563. **테스트**(새 ID 0 — 함수를 고친다. `scripts/` 0줄):
- 표(`tests/story_tables.gd`): `const TAIL_B_FROM := 79`(주석 "막간 꼬리 `tail_b*`가 서는 첫날 — 결정 2558"), `DOOR_SLOTS` 맨 뒤에 세 줄(`before` · `same_as` · `step_base` = 판 셋 · `gate` · `decision` 2560), `RECURRING_STEPS` `throw_match` 줄에 `late_base`(2561), `CROSSOVER` 열하나(2562), `PAIRED`에서 `[["milliner_hold.tres", "milliner_hold_pre_mask.tres"], 2273]` 한 줄을 지움(아래 T404).
- **T409**(`week2_frame_tests.gd`): `_tail_breadth_errors`에 날 범위 두 칸(`first_day`, `last_day` — 기본 15 · 98)을 두고, `t409_tail_breadth`가 두 번 부른다 — `tail_1~7`로 15 ~ `TAIL_B_FROM − 1`, `tail_b1~7`로 `TAIL_B_FROM` ~ 98. ①(여섯 의뢰인 · 같은 집합) · ②(`RECURRING_WIDE` 둘 이상) · ③ · ④ · ⑤ · ⑥이 두 세트에 같은 규칙으로 선다. `_tails()`에 접두 칸(`"tail_"` / `"tail_b"`). INFO 줄은 세트마다. 어김 단언 다섯은 첫 세트 그대로이고 하나를 더한다 — 79일차 칸에 `tail_2`를 둔 일정 사본이 둘째 부름에서 ⑤로 잡힌다.
  - ⑤의 기대 짓기(1503~1506행 — tech 비차단을 받음): `requires_flags`가 있는 판이 `RECURRING_STEPS`에 없어도 `DOOR_SLOTS`의 `step_base`이면 건너뛰지 않고, 그 줄의 문을 남기는 이야기의 `from_day` + 1(`_flag_sets`와 같은 날 — 12 = 55 · 13 = 59 · 14 = 79) 이상인 날에 선다고 본다. 096c에서는 79~98일차에 머리 날 파일이 없어 이 길을 실제 일정이 지나지 않는다(어김 단언의 `tail_2`는 의뢰인 여섯이 다 있어 꼬리 판이 모두 걸러진다) — 고침이 첫 세트(15~78)의 ⑤ 결과를 바꾸지 않는지만 확인 ①이 본다(고침은 `RECURRING_STEPS`에 없는 `step_base` — 새 셋 — 에만 걸린다. 옛 줄의 `clara_mask`는 이미 `RECURRING_STEPS`의 `done_from_day` 34로 지나고, 새 셋은 `tail_K`에 없다). 096c2가 79일차 뒤 머리 날 파일을 지을 때 함수를 다시 열지 않게 하는 고침이다.
- **T189 ③ ㉱**(`week2_frame_tests.gd` `t189_real_schedule` 442~454행 — tech T1): 접두를 둘로 나눠 센다. `tail_b`로 시작하면 `tails_b`에 세고 `TAIL_B_FROM`~98일차(`range(TAIL_B_FROM, 99)`)에 한 번은 서는지, 그 밖의 `tail_`이면 `tails`에 세고 15~`TAIL_B_FROM − 1`일차(`range(15, TAIL_B_FROM)`)에 한 번은 서는지 본다. 단언 둘 — `tails == 7`("tail_K.tres가 %d (기대 7)") · `tails_b == 7`("tail_bK.tres가 %d (기대 7)"). ㉰(고아)는 그대로. 7은 결정 2170 ①(세트 하나 = 꼬리 일곱)의 수라 두 세트 모두 7로 박는다.
- **T420**(`long_frame_tests.gd` ②): 92~518번째 칸의 기대를 `tail_b%d`로(같은 K). ⑤ 한 줄 더 — 15~78번째 칸의 꼬리 칸은 `tail_%d`, 79~98번째는 `tail_b%d`(머리 날 파일이 아닌 칸).
- **T428 ②**(`chain_tests.gd` 1159~1160행): `_face_errors`에 넘기는 꼬리를 `tail_1~7` + `tail_b1~7`로. `_t429_days`(1241행)도 `tail_b1~7`을 모은다.
- **T426**(`character_tests.gd`): ① `late_base`가 있는 줄은 그 사본이 S0과 같은 판(`same_problems(base, late, true)`)이고 문 칸이 글자까지 같으며 `dialogue` 밖의 글 여섯 칸(정산 한마디 넷 · 흥정 둘)이 같다 ⑤ `placement_problems`는 목록에 S0이 없고 `late_base`가 있으면 그것을 S0 자리로 본다. 새 단언 — `late_base`는 `tail_b*` 파일에만, S0은 `tail_b*`에 없다 ⑦ 글 상한에 `late_base` ⑧ 새 문 자리 셋은 함수 고침 없이 지난다(`slot_from` −1 → 꼬리에서만 강제). 어김 하나 — `tail_1`에 `late_base`를 둔 목록 사본.
- **T404 · T198**(`chain_tests.gd` `_same_duel_base`, `stage6_tests.gd` `_without_same_duel_copies`): `DOOR_SLOTS`의 `before`는 `same_as`와, `late_base`는 그 줄의 S0과 한 단위로 접는다(같은 판 사본이라 — 2242 `same_duel`과 같은 까닭). 그래서 `first_blood` · `first_blood_usurer`의 열쇠가 셋이 되지 않는다. 같은 까닭으로 `milliner_hold`와 그 사본도 한 단위가 되어 "둘인 열쇠 = `PAIRED` 줄 수"(575행)를 맞추려 `PAIRED`의 2273 줄을 지운다(되돌리기: 접기를 빼고 줄을 되살림). T404 사본 단언(591 · 596행 꼴)에 하나 — `before` + `same_as` + 같은 열쇠의 판 하나가 둘인 열쇠 하나.
- **`_flag_sets`**(`week2_frame_tests.gd` 686행): `step_base`가 `RECURRING_STEPS`의 S0이 아닌 `DOOR_SLOTS` 줄의 문(`knot.town_gown` · `knot.masterpiece` · `knot.relic`)을 갈래로 — 문 하나씩 · 셋 다 · 셋 다 + `all_marks`(base[5] · base[6] 위에). 날이 주어지면 그 문을 남기는 이야기의 `from_day` + 1부터(2273의 T406 꼴). 이로써 T406 · T192가 문 선 손의 `tail_b` 목록을 본다.
- 명단: 새 의뢰 넷의 `PORTRAITS`(`counter_art_tests.gd` — `same_as`의 그림) · `ASSIGNED`(`stage_tests.gd` — `same_as`의 무대), 01 · 03 · 07을 거는 의뢰 명단 테스트(구현자가 `first_blood_usurer.tres` · `bet_head.tres` · `throw_match_s1_kept`가 든 tests를 Grep — 096b ⑤의 꼴).
- T490: 줄 0 — 새 의뢰 넷은 같은 판 사본이라 제 S0의 단위이고, T426 ① ⑧이 판 값이 같음을 지킨다(2540의 failed 사본과 같은 까닭). 문을 단 판 셋은 이미 대본 줄이 있거나(`bet_hand`) 봇 판을 지났다(082 · 084).
- 고칠 것이 없어야 하는 것: T198 ⑪(새 `sets_flags` · `success_flags` 0 — 2551), T410(새 이야기 0), T428 ③, `story_tests.gd` 309행 `kept_marks`. 떨어지면 데이터를 먼저 의심한다.
- 범위 밖의 떨어짐: 15~98일차를 `tail_%d`로 박은 다른 테스트가 나오면 같은 꼴(79일차부터 `tail_b`)로 고치고 명단을 보고한다. 수를 박은 곳이면 고치지 말고 보고(메인이 고른다).

2564. **골든**(`tests/golden/`):
- 다시 쓰는 것: `story_walk_100` · `tale_walk_100` · `tale_walk_100_nostory` · `story_walk_500`. `OLD14` 42일 셋 SAME(옛 14일 일정에 `tail_b*`가 없다), 이벤트 골든 그대로(상대 파일 0).
- 견줌 ① — 날: `tests/golden_day_diff.ps1 -Before <옛> -After <새> -MinDay 79` → 골든마다 `RESULT: OK`(78일차까지 `walk` · `digest` 줄이 글자까지 같음). `EARLY`면 새 골든을 `golden-old`로 되돌리고 멈춘다.
- 견줌 ② — 새 이름(스크래치패드의 일회용 스크립트): 새 골든의 `digest` 지은 줄 · `walk` 앞 셋 칸에 나오는 의뢰 이름 집합에서 옛 골든의 집합을 뺀 것이 일곱 `{first_blood_pre_gown, draper_gown, first_blood_usurer_pre_exam, usurer_exam, bet_head_pre_hand, bet_hand, throw_match_s1_late}`의 부분 집합이다. 이름 밖의 다름(돈 · 평판 · 싸운 수)은 문 선 손이 다른 판을 받아 79일차부터 생길 수 있다 — 막지 않고 골든마다 처음 다른 날 · 바뀐 줄 수 · 새 이름별 줄 수를 보고서에.
- 기대: 처음 다른 날 **79**(넷 모두 — 79일차 = `tail_b2`, `bet_head`가 모든 손에서 `bet_head_pre_hand` 또는 `bet_hand`로 이름이 바뀐다).

2565. **글**(`throw_match_s1_late`의 `dialogue` — T117 280자 · 문단 둘, 첫 문단에 01 귀띔 "막히면", 따옴표 없음. 나머지 글 여섯 칸은 S0 글자 그대로 — 2561):
- 첫 문단(~95): "오라버니가 결투장을 하도 내고 다니더니, 이어 베다가 막혀도 한 박을 더 이어요. 한 번 끊겼다고 끝난 줄 알면 안 돼요. 막히면 성질을 못 이기고 크게 휘두르는 건 그대로고요."
- 둘째 문단(~80): "한 번만 이기면 그만둘 거라고 저는 아직 믿어요. 져 주세요. 봐준 티가 나면 더 날뛰니, 몇 번은 막고 받아쳐 주시되 이겨 버리시면 안 돼요."
- 보이는 칸: 바르톨로 S1 셋째 갈래(노트 51행의 말) · 장점이 곧 약점(놓지 않는 손 — 막혀도 이어 감), 이네스 S0의 믿음("한 번만 이기면")이 아직 그대로인 손. 아버지 칼은 말하지 않는다(칼을 찾은 손 · 못 찾은 손 모두에 참).
- 8단 "끊어 베기"의 높이(마지막 베기가 아래까지 온다 — 노트 51행)는 넣지 않는다: 같은 짝 S1 사본 둘(`throw_match_s1_kept` · `_s1_failed`)의 첫 문단도 "한 박을 더" · "마저 베요"만 말하고 높이는 말하지 않아(design 1회차 비차단, 2026-12-09 Grep) 세 사본의 귀띔 폭을 맞춘다.
- 280자를 넘으면 둘째 문단부터 줄이고, 귀띔 문장 · "한 박을 더 이어요" · "끝난 줄 알면 안 돼요"는 남긴다. 구현자는 `length()`를 보고한다.

2566. **노트 · 자리 표 · 규칙 문서 · BACKLOG**(C3, 메인):
- `characters.md`: `bartolo` S1(51행) — 셋째 갈래 · 거절 · 못 만남의 까닭을 〔판〕으로(`data/commissions/variants/throw_match_s1_late.tres`, 79일차부터 `tail_b*`, 38~78일차의 틈). `emilio` S0(152행)의 "꼬리는 096"을 "79일차부터 `knot.town_gown`이 선 손의 꼬리(`tail_b*`)"로, `vittorio` · `gasparo`의 `usurer_exam` · `bet_hand` 줄도 같은 꼴(문 `knot.masterpiece` · `knot.relic`). `ines`의 나오는 판에 새 사본, `ferruccio` · `marzia` · `ugo`의 나오는 판에 꼬리 자리 한 줄. 백틱은 파일 경로와 데이터의 플래그만(T425 — 096 확인 ③).
- `characters-audit.md`: 바르톨로 · 이네스 · 에밀리오 · 비토리오 · 가스파로 · 페루초 · 마르치아 · 우고 줄의 수(확인 ③의 `INFO T424`), 76행 096 배정 줄에 "096c 끝(`tail_b*` · 문 자리 셋 · 바르톨로 셋째 갈래)".
- `docs/rules/day-and-reputation.md` 16행(날 목록 줄): "79~518일차는 막간 꼬리 `tail_b1~7`이 같은 차례로 잇고(계획 096c) 519일차부터 512일차로 돌아온다".
- `docs/rules/commissions.md`의 되풀이 사본 문단(61행 근처)에 한 줄: 날로 거른 S0 사본(`late_base` — 꼬리 세트에서만 S0 자리를 잇는 같은 판 사본)과 새 얼굴의 문 자리 셋.
- `docs/BACKLOG.md`: 094-1 닫음(2561), 083-1 닫음(2560 — S1 사본은 두지 않음), 087-4 닫음(우고가 되풀이 상대가 됨), 새 096c-1(셋째 갈래 · 거절 손의 38~78일차 틈 — 판 S-L-1 ④가 답하면 다시 본다). 096-1은 096c2로 열어 둔다.
- 로드맵 091 411행 096 줄에 "096c 끝(2557~2567) · 다음 096c2".

2567. **규칙 갈래와의 겹침 · 확인의 고르기**:
- 겹침: `data/day_schedule.tres`(아래 "규칙 갈래에 알릴 파일"). 상대 파일 0. 새 사본의 첫 문단이 01의 버릇과 8단의 박을 귀띔한다 — R06 · R07이 01의 버릇이나 `tier_8`을 고치면 그 문장도(096b 2556과 같음). 문을 단 판 셋 · `before` 셋은 조건 값을 바꾸지 않는다 — 조건 스크립트를 고치면 T426 ① ⑧이 어긋남을 잡는다.
- 확인: 자동 확인은 메인의 `check.ps1` 한 줄(`-Steps storygold500` — 기본 고름은 500일 골든을 안 돈다, 2546). verifier는 긴 견줌(V1 — 걷기 기록과 골든)에만. playtester 0(새 화면 0 — 사연 길이는 T117 · T426 ⑦). 봇 단계 · 통계 층 · 대본 줄 0(2563). 계획 번호가 바뀌는 자리(096e 뒤)가 아니라 `-Full` 없음.

## 작업 목록

구현은 Sonnet 구현자(메인이 worktree를 정함), 메인은 diff만 본다. **`scripts/` 0줄**(고쳐야 하면 멈추고 보고).

- 구현자에게: Edit로만 고치고 고친 뒤 다시 읽지 않는다(새 파일은 Write — 파일 하나씩), `.tres`의 `load_steps` · ext_resource id를 맞춘다, 불러온 자원은 고치지 않는다(테스트의 사본은 `duplicate()`), 새 이름(파일 열하나 · ext id · `TAIL_B_FROM` · `late_base`)을 Grep해 겹치지 않게, **편집은 파일 하나 · 표 한 줄씩 작게**, 범위 밖의 떨어짐은 고치지 말고 보고, 기존 `walk` · `digest` 줄의 칸 0 변경.
- ext id(파일마다 Grep해 겹침 0): `96_fb_pre_gown` · `97_draper_gown` · `98_fbu_pre_exam` · `99_usurer_exam` · `100_bet_pre_hand` · `101_bet_hand` · `102_match_late`, 날 목록 `tb_1`~`tb_7`.
- 차례: verifier 묶음(V1) 앞에 메인이 `powershell -ExecutionPolicy Bypass -File C:\godot\bravi\tests\wait_turn.ps1 -Name story-096c -MaxWaitSec 0`을 백그라운드로 걸어 "TURN"을 받고 같은 이름을 넘긴다. 끝나면(실패해도) `-Release`. `check.ps1 -Turn story-096c`는 차례를 스스로 받는다. 폴링 · `sleep` 금지.

### 작업 0 — 바탕(메인)

| # | 할 일 | 완료 확인 |
|---|---|---|
| 0a | `git status` 깨끗 · HEAD `7b9e225` 또는 그 뒤(`story-096c`) | 보고서에 HEAD |
| 0b | 두 작업 트리(`git worktree list`)에서 결정 2557~2567 · 새 파일 이름 열하나 · ext id · `TAIL_B_FROM` · `late_base`가 0인지 Grep(골든 밖) | 0건 |
| 0c | 아래 "규칙 갈래에 알릴 파일"을 HANDOFF 규칙 갈래 알림 줄로(계획 커밋과 함께) | 커밋 |
| 0d | 걷기의 바탕: `Test-Path $env:TEMP\bravi-096b\v1-walk.txt`. 있으면 그 파일(096b C1 트리 `6b6b179` — 그 뒤 C3는 문서만), 없으면 `%TEMP%\bravi-096\v1-walk.txt`(096b가 다름 0을 확인한 바탕) | 바탕 파일 경로 |
| 0e | `git diff --stat 7b9e225 -- data/days data/day_schedule.tres` 가 비었는지. 비지 않았으면 근거의 꼬리 차례와 `day_78`이 마지막 머리 날 파일인지 다시 Grep해 2560의 자리 · 앞 셋을 다시 센다 | 빈 diff, 또는 다시 센 표(문제가 있으면 C1a 전에 멈추고 메인이 고름) |

### C1 — 데이터 · 표 · 테스트 · 골든

구현자는 두 걸음 — **C1a**(①~⑥ 데이터와 표의 줄) → 메인이 diff를 보고 → **C1b**(새 구현자에게 경로 · 계획 버전 · C1a의 diff 요약을 넘김, ⑦~⑫ 테스트 함수).

| # | 걸음 | 파일 | 할 일 | 확인 |
|---|---|---|---|---|
| ① | C1a | `variants/draper_gown.tres` · `usurer_exam.tres` · `bet_hand.tres` | `requires_flags` 한 줄씩(2560) | T426 ⑧ · T428 ② |
| ② | C1a | 새 `variants/first_blood_pre_gown.tres` · `first_blood_usurer_pre_exam.tres` · `bet_head_pre_hand.tres`(파일 하나씩) | `same_as`를 떠서 `excluded_flags` 한 줄만 더함(그 밖의 칸 · 조건 sub_resource · 그림 · 무대 · 상대 그대로) | T426 ⑧ 가 나 |
| ③ | C1a | 새 `variants/throw_match_s1_late.tres` | `throw_match.tres`를 떠서 `dialogue`만 2565로. `length()` 보고 | T117 · T426 ① ⑦ · 버릇 귀띔 |
| ④ | C1a | 새 `data/days/tail_b1.tres` ~ `tail_b7.tres`(파일 하나씩) | `tail_K`를 떠서 2560 · 2561의 갈아 끼움(`before` + S0 두 칸, `throw_match` → `throw_match_s1_late`), `load_steps` 맞춤. 셋째 파일마다 보고 없이 이어 감 | T409 ①~⑥(둘째 세트) · T426 ⑤ ⑧ |
| ⑤ | C1a | `data/day_schedule.tres` | 2559 — ext 일곱 · `load_steps` 177 · `days` 79~518번째 칸(PowerShell로 지은 줄을 Edit로, 스크립트의 단언 출력을 보고) | T420 |
| ⑥ | C1a | `tests/story_tables.gd` | `TAIL_B_FROM` · `DOOR_SLOTS` 세 줄 · `late_base` 칸 · `CROSSOVER` 열하나 · `PAIRED` 2273 줄 지움(2563) | T238 · T426 ⑧ |
| ⑦ | C1b | `tests/week2_frame_tests.gd` | T409 두 세트 · 어김 하나 · ⑤ 기대 짓기의 `DOOR_SLOTS` 문 판 통과(2563), T189 ③ ㉱의 두 접두 세기(2563), `_flag_sets`의 문 자리 갈래 | T409 · T189 · T406 · T192 |
| ⑧ | C1b | `tests/long_frame_tests.gd` | T420 ② 기대 · ⑤ 한 줄 | T420 |
| ⑨ | C1b | `tests/chain_tests.gd` | T428 ②의 꼬리 열넷, `_t429_days`, `_same_duel_base`의 `before` · `late_base` 접기, T404 사본 단언 하나 | T428 · T429 · T404 |
| ⑩ | C1b | `tests/stage6_tests.gd` · `tests/character_tests.gd` | `_without_same_duel_copies`의 접기, T426 ① ⑤ ⑦과 새 단언 · 어김 하나 | T198 · T426 |
| ⑪ | C1b | `PORTRAITS` · `ASSIGNED` · 01 · 03 · 07 명단 | 새 의뢰 넷의 줄(2563 명단) | 그 테스트 |
| ⑫ | C1b | (보고) | `tail_%d` · 15~98일차 꼬리 식을 박은 다른 tests · 도구를 Grep해 명단(같은 꼴이면 고치고, 수를 박은 곳이면 보고만) · 2563 "고칠 것이 없어야 하는 것"의 diff 0줄 | W1 |

- **확인 ①**(메인): `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn story-096c -Budget 450 -Steps storygold500` → 기대: `fail:` 줄이 `storygold100` · `storygold500`(골든 — 다시 쓰기 전)뿐이고 `storygold`(42일) OK, 고른 테스트 조각 · 스모크 OK, UI 장은 SAME이거나 다름이 연습 화면의 의뢰 목록 장(새 의뢰 넷이 `variants/` 이름순으로 낌)뿐. 다른 `fail:`이 있으면 구현자에게 돌려보낸다.
- **V1**(verifier, 차례 `story-096c`, 명령 하나씩, 출력은 UTF-8 파일):
  ① `tests/run_story_walk.ps1 -Mode base -Hands always,half,halfb` → `walkfoe,` · `walkfoeweek,` · `walkfoesum,` · `band,` · `walkchain,` · `walkknot,` 줄을 `%TEMP%\bravi-096c\v1-walk.txt`로. 판정 줄: 걷기 `RESULT OK`, 0d의 바탕과 다른 줄을 기계로 뽑아 목록(기대: `walkfoe` 15-34 · 35-54 · 55-74 줄은 다름 0 — 78일차까지 같은 일정. 79일차 이후를 덮는 줄(`1-98` 창 · 주 · 띠 · 끝 날)은 다를 수 있다 — 기록만, 07 · 12 · 13 · 14의 수를 판정 줄에).
  ② 골든 쓰기 전 지금 파일을 `%TEMP%\bravi-096c\golden-old\`에 복사 → 100일 셋(`-Mode base -WriteGolden` · `-Mode base -NoStory -WriteGolden` · `-Mode base -Hands always -WriteGolden`) · 500일(`-Long`의 쓰기 명령 — 096b V1 ②와 같은 명령) → `RESULT: OK` 넷.
  ③ 2564의 견줌 ①(`golden_day_diff.ps1 -MinDay 79` — 골든마다 `RESULT: OK`) · ②(새 이름 집합 ⊆ 일곱)와 골든마다 처음 다른 날 · 바뀐 줄 수 · 새 이름별 줄 수. 하나라도 어긋나면 새 골든을 `golden-old`로 되돌리고 멈춤.
  ④ `git status --porcelain -- tests/golden` → 100일 셋 · 500일만.
- **확인 ②**(메인): 같은 `check.ps1 ... -Steps storygold500` 한 줄 → 마지막 줄 `CHECK: OK`(`storygold100` · `storygold500` OK).
- 커밋 **C1**.

### C3 — 문서(메인)

- `docs/DECISIONS.md`: "계획 096c" 절 — 2557~2567 한 줄씩 + 실행 줄(골든의 처음 다른 날 · 바뀐 줄 수 · 새 이름별 줄 수, V1 ①의 다른 줄, 사연 글자 수, 날 목록 스크립트의 단언, `check.ps1` 요약).
- 2566의 노트 · 자리 표 · 규칙 문서 두 줄 · BACKLOG · 로드맵 091.
- `docs/reports/096c-interlude-tail.md`(10장 형식): 완료 기준의 줄, 골든 견줌, 글자 수, 고친 테스트 함수의 명단, `check.ps1` 요약.
- **확인 ③**(메인, 노트를 고친 뒤 커밋 전): 같은 `check.ps1 ... -Steps storygold500` 한 줄 → `CHECK: OK`(T425가 노트의 새 백틱을 본다), 요약의 `INFO T424` 여덟 사람의 줄을 자리 표에.
- `docs/PROGRESS.md` 끝 · `CLAUDE.md` 9장 진행 줄의 한 구절("096c 끝 — 다음은 096c2") · `docs/HANDOFF.md`(다음은 096c2 — 같은 번호라 `/clear` 없이 잇되, 컨텍스트 200k 이상이면 이 커밋 뒤에 끊는다).
- 커밋 **C3**.

## 완료 기준

1. 날 목록: T420 OK — 79~518번째 칸이 `tail_bK`(같은 위상), 1~78번째 칸 0 변경, `loop_from` 512 그대로.
2. T409 두 세트(15~78 `tail_1~7` · 79~98 `tail_b1~7`) ①~⑥ OK, T406 · T192가 문 선 손의 갈래(`_flag_sets`)까지 보고 OK.
3. T426 OK — 문 자리 넷(옛 하나 + 새 셋)이 ⑧ 가 나 다를 지나고, `throw_match_s1_late`는 S0과 같은 판 · 같은 문 칸 · `dialogue`만 다르고 `tail_b*`에만 선다. 묶음 일곱의 옛 단언 그대로.
4. T238(까닭 표 +11) · T189 ③ ㉱(`tail_K` 7 · `tail_bK` 7, 저마다 제 창에 섬) · T428(꼬리 열넷) · T404(둘인 열쇠 = `PAIRED` 줄 수, 2273 줄 지움) · T198 · T420 · T117 · 버릇 귀띔 · 명단 OK. 2563 "고칠 것이 없어야 하는 것"의 diff 0줄.
5. 골든: 넷을 새로 쓰고 78일차까지 글자까지 같음(`-MinDay 79` OK), 새 이름 ⊆ 일곱, 처음 다른 날 79. `OLD14` 셋 · 이벤트 골든 SAME.
6. 마지막 트리에서 `check.ps1 -Turn story-096c -Budget 450 -Steps storygold500` → `CHECK: OK`.
7. 노트(백틱은 파일 경로 · 실제 플래그만) · 자리 표 · 규칙 문서 두 줄 · BACKLOG가 2566대로.

## 위험

- **W1 꼬리 식을 박은 테스트 · 도구**: 15~98일차를 `tail_%d`로 셈하거나 `tail_` 접두로 꼬리 수를 박은 곳이 근거의 다섯(T409 · T189 · T420 · T428 · `_t429_days`) 밖에도 있을 수 있다(`character_tests.gd` 963행은 done을 S0이 남기는 묶음에만 쓰여 해당 없음). ⑫의 명단과 확인 ①이 잡는다 — 같은 뜻이면 `TAIL_B_FROM`으로 고치고, 수를 박은 곳이면 보고(메인이 고름).
- **W2 78일차 전의 골든이 다름**: 날 목록 스크립트가 78번째 칸까지 건드렸거나 걷기가 뒷날 목록을 미리 읽는 것 — 멈추고 까닭을 보고서에. `tb_K` 위상이 틀리면 T420 ②가 먼저 잡는다.
- **W3 문 선 손의 띠**: 79일차부터 문 선 손이 다른 판(보수 · 상대)을 받아 `band` · `walkchain`의 끝 날 · 돈이 조금 달라질 수 있다. 걷기 `RESULT OK`가 지켜지면 받아들이고 수를 보고서에, `RESULT`가 떨어지면 멈추고 메인이 고른다(되돌리기 — 2560의 자리를 꼬리 하나로 줄임).
- **W4 T404 접기의 폭**: `before`를 `same_as`와 한 단위로 접으면 옛 `milliner_hold` 짝이 한 단위가 된다(2273 줄을 지우는 까닭). 다른 열쇠의 둘인 수가 바뀌면(575행) 구현자는 접기를 넓히지 말고 보고한다.
- **W5 규칙 갈래가 `day_schedule.tres`를 고침**: 아래 절. 겹치면 096c가 공용 커밋을 받은 뒤 ⑤의 스크립트를 다시 돌린다(스크립트는 칸의 위상만 보므로 다른 줄의 고침과 섞이지 않는다).
- **W6 메모리**: `check.ps1`은 전경으로, PARTIAL이면 같은 명령을 다시. verifier의 걷기는 한 명령씩.

## 규칙 갈래에 알릴 파일(작업 0c — HANDOFF의 알림 줄로)

- `data/day_schedule.tres`: ext_resource 일곱(`tb_1`~`tb_7`) · `load_steps` 177 · `days`의 79~518번째 칸이 `tail_bK`로(1~78번째 · `loop_from` · `tales` · `chapters` · `news` 0 변경). 규칙 갈래가 날 목록의 칸을 고치면 79번째부터는 `tail_bK`를 기준으로.
- 새 `data/days/tail_b1~7.tres`(꼬리의 막간 세트 — `tail_K`의 사본 + 갈아 끼움). 꼬리 판을 고치는 규칙 갈래의 변경은 `tail_K`와 `tail_bK`에 함께.
- `data/commissions/variants/draper_gown.tres` · `usurer_exam.tres` · `bet_hand.tres`(`requires_flags` 한 줄), 새 `first_blood_pre_gown` · `first_blood_usurer_pre_exam` · `bet_head_pre_hand`(× 01 · 03 · 07, 같은 판 사본) · `throw_match_s1_late`(× 01, 같은 판 사본 — 첫 문단이 01의 버릇과 8단의 박을 귀띔). 조건 스크립트나 원본의 값을 고치면 사본도(T426 ① ⑧).
- 테스트: `tests/story_tables.gd`(`TAIL_B_FROM` · `DOOR_SLOTS` · `late_base` · `CROSSOVER` · `PAIRED`), `week2_frame_tests.gd`(T409 · T189 · `_flag_sets`), `long_frame_tests.gd`(T420), `chain_tests.gd`(T428 · T404 · `_t429_days`), `stage6_tests.gd`, `character_tests.gd`(T426), 명단, 골든 100일 셋 · 500일.
- `docs/rules/day-and-reputation.md` 16행 · `docs/rules/commissions.md`의 되풀이 사본 문단(C3 — 메인이 고친다).
- 096c도 상대 파일 0줄이다(096d · 096e의 늦은 단 겹침은 096 계획 2545 그대로).

## 대신 고른 것

- 2557 나눔(096c · 096c2), 2558 `tail_b*`의 꼴(꼬리 사본 + 갈아 끼움, 같은 위상), 2560 문 자리의 `same_as`(그 사람의 플래그 없는 꼬리 판) · 자리(판마다 꼬리 둘, 원본 하나 남김) · S1 사본 없음, 2561 사본 하나로 셋째 갈래와 거절 · 못 만남을 함께, 2563 `before` · `late_base`를 T404 · T198에서 접고 `PAIRED` 2273 줄을 지움.
