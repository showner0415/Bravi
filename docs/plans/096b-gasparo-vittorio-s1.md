# 계획 096b — 되풀이 입체화 ㄴ: 가스파로 · 비토리오의 S1(같은 판 사본)

- 계획 번호: 096b(096의 덧계획 — 결정 2533 나눔의 둘째 줄) · 버전 **v2** · 2026-12-09
- 변경 이력: v1(2026-12-09) → v2(같은 날, 1회차 검토 — design REVISE D1 · tech APPROVE): 가스파로 해냄 사본의 내기를 바르톨로의 승리를 품는 말로(2548 · 2555 · 사본의 글 · 목표 1 · 2556 노트 · 대신 고른 것), 못 해냄 사본의 첫 문단 날짜를 밝힘, 작업 ⑦에 `done_from_day` 전 날을 일부러 뺀다는 줄. 새 결정 0.
- 개발 단계: 6단계 뒤의 메인 스토리 묶음(진행 중 ①). 로드맵 `docs/plans/091-long-run-roadmap.md`의 096 줄 · 메인이 대신 고르는 묶음.
- 가지: `story-096b`(096 끝 커밋 `df462cb` 위). 믿는 바탕: 096 C3 트리 `96e016f`의 `check.ps1 -Steps storygold500` OK.
- 번호: 결정 **2547~2556**, 새 테스트 0(같은 ID의 표 줄만 더함).

## 사용자에게 물을 것

- **없다.** 단계를 넘지 않고, 묶음 범위(2533의 096b 줄) 안의 고름은 아래 결정으로 대신 골랐다.

## 근거

- **096 계획 v2**(`docs/plans/096-recurring-depth.md`): 2533 096b 줄(가스파로 `throw_bet` kept · failed `same_duel`, 비토리오 `usurer_hand` `knot.dojo` 한 갈래 `same_duel`, 쏠림 문턱을 못 채웠을 때만 `bet_head`의 `foe` 묶음), 2535(한 갈래 = `failed ""` · `kept_flag` = `done_flag`), 2536 · 2537(묶음의 본보기 — 자리 · 문 칸 · `done_from_day`), 2539~2541(열쇠 · 테스트 · 골든 칸 표), 2542(글 규칙), 작업 목록의 C1a/C1b 나눔과 확인 줄의 꼴.
- **096 보고서**(`docs/reports/096-recurring-depth.md`): 문턱 ① 07 `walkfoe,35-54` 14/17/17 → **7/9/8**(≤ 12 통과). 계획에 없던 고침 셋 — `story_tests.gd` 309행 `kept_marks`, T238 `CROSSOVER`(04 · 05가 새로 되풀이 상대가 되어), T410 ② `_gate_errors`(`draper_silk`이 플래그를 남겨). C3 확인 ③에서 T425가 노트의 백틱 맨 이름을 플래그로 읽어 떨어짐(커밋 `df462cb` 메시지).
- **BACKLOG**: 096-3(T198 ⑪ 새 플래그 ≤ 2가 `draper_silk_done` · `clara_mask_done`으로 한도에 닿음), 096-2(W7 세라피나 빈도 — 판의 답을 기다림).
- **결정** 2242(사본의 꼴 · 문 칸 · `same_duel` = 판 값이 S0과 같음), 2243(거절은 데이터 플래그를 남기지 못한다 — 거절한 손은 S0, `throw_match` 묶음의 갈림 `knot.fathers_sword` · `sister_sword_kept`), 2245(바르톨로 `tier_8` 38일차 "끊어 베기", 사본 첫 문단이 그 까닭을 잇는다).
- **노트** `docs/story/characters.md`: `gasparo` S1(94행 — 갈림 `knot.fathers_sword`와 sister_sword의 해냄 표시, 없으면 S0), `vittorio` S1(181행 — 갈림 `knot.dojo` · `dunned_master` 세 상태, 매듭이면 "판값으로 갚는 길"). 자리 표 `docs/story/characters-audit.md` 24 · 27행(둘 다 "096 S1(단계 +1)").
- 코드 · 데이터로 확인한 것(이 파일을 쓸 때):
  - `variants/throw_bet.tres`: 가스파로 × **01** · `alley` · `ThrowUndetectedCondition`(칸 값 없음 — `throw_match.tres`와 같은 기본값) · 보수 65 · 팁 35 · 평판 `{"accept": -6, "success": 0, "fail": -2}` · 흥정 별 2 · 흥정 대답 둘 있음 · 플래그 칸 0. 첫 문단 귀띔 "막히면"(01 — `habit_tests.gd` 595행).
  - `variants/usurer_hand.tres`: 비토리오 × **06** · `court` · `TargetPartCondition` `target_part 4`(칼 든 손) `graze_penalty 0` `hit_penalty 30` · 자세 7 · 3 · 보수 50 · 팁 20 · 평판 `{"accept": -4, "success": 0, "fail": -1, "win": 1}` · 흥정 별 5 · 흥정 대답 없음 · 플래그 칸 0. 첫 문단 귀띔 "챙"(06).
  - `RECURRING_STEPS`(`tests/story_tables.gd` 72~85행): 다섯 줄. T426의 표본 고름(`character_tests.gd` 1002~1008행)은 **첫** `foe` 묶음(에밀리오) · **첫** 한 갈래 묶음(오르솔라)을 쓴다 — 새 줄은 맨 뒤에 붙여야 표본이 그대로다.
  - `_same_duel_base`(`chain_tests.gd` 478~489행) · `_without_same_duel_copies`(`stage6_tests.gd` 184~198행)는 `same_duel_kept` · `same_duel_failed` 칸으로 사본을 S0에 접는다 — 한 갈래 × `same_duel`(비토리오)도 `same_duel_kept true` · `same_duel_failed false`로 받는다. T198 ⑪(`_w2_flags`, 384~395행)은 `sets_flags`만 센다(`chain.` · `knot.` 뺌).
  - T409 ③(`week2_frame_tests.gd` 1454~1459행)은 **거르지 않은** 꼬리 목록의 앞 셋을 본다. 사본을 넣은 뒤 앞 셋: tail_1 `usurer_hand`(06) · `usurer_hand_s1_done`(06) · `first_blood`, tail_4 `usurer_hand` · `_s1_done` · `draper_apron`, tail_2는 그대로, tail_3 · tail_6의 `throw_bet`은 다섯째 · 여덟째라 앞 셋 밖 — 모두 바깥 얼굴(06 · 07)이 남는다. T409 ④는 사본의 `done_from_day` 전 날을 건너뛰고(1484~1487행), 01은 `LATE_TIERS`라 8단 전 날도 끝 단으로 본다(1488~1491행 — `throw_match` 사본이 이미 지나는 길).
  - 자리: `throw_bet`이 있는 꼬리 — tail_1 · tail_3 · tail_4 · tail_6. `usurer_hand`가 있는 꼬리 — tail_1 · tail_2 · tail_4. 머리 날 파일(`day >= done_from_day` — T426 ⑤ (가), `character_tests.gd` 835행): `throw_bet`(37 이상) — `day_38` · `39` · `41` · `43` · `46` · `50` · `52` · `55` · `62` · `64` · `66` · `67` · `69` · `73` · `74` · `78`(열여섯). `usurer_hand`(32 이상) — `day_32` · `36` · `37` · `39` · `43` · `44` · `46` · `50` · `51` · `58` · `64` · `67` · `72` · `74` · `78`(열다섯). 합친 파일 **스물셋**(둘 다 있는 날 여덟: 39 · 43 · 46 · 50 · 64 · 67 · 74 · 78).
  - 옛 14일 일정(`tests/old14.gd`)에는 `fathers_sword_*` · `dojo_*` 이야기가 없어 두 문 표시가 서지 않는다 — OLD14 골든 SAME.
  - 이름 `throw_bet_s1_*` · `usurer_hand_s1_*`, 결정 2547~2556 — 저장소에 0건(골든 밖 Grep).
  - 사본을 S0과 같은 판으로 두는 tests의 명단: `counter_art_tests.gd` `PORTRAITS`(11 · 26 · 32행 꼴), `stage_tests.gd` `ASSIGNED`(13 · 32 · 40행 꼴), `second_opponent_tests.gd` 162행(베아트리체를 거는 파일 — 01은 `else` 갈래라 가스파로 사본은 줄 없음일 것), `sixth_opponent_tests.gd` 226~227행(베아트리체를 거는 의뢰 명단과 메시지). `client_line_tests` · `part_effect_tests` · `reputation_tests` · `injury_tests` 244행의 `throw_bet`은 표본 목록이라 사본을 넣지 않는다(094가 `throw_match` 사본을 넣지 않은 자리).

## 목표와 범위

이번 작업으로 확인할 결과:

1. **가스파로가 아버지 칼 연계의 결과로 바뀐 사연으로 온다**: `knot.fathers_sword`(37일차 정산부터)가 선 손에서 꼬리 · 머리 날의 `throw_bet` 자리에, `sister_sword_kept`가 있으면 해냄 사본(칼을 세 번 떨군 바르톨로를 두고 판이 "또 떨군다"에 몰렸을 때 "그 녀석이 칼을 끝까지 쥐고 이긴다"에 건 노름꾼), 없으면 못 해냄 사본(무거운 아버지 칼 때문에 판이 "무게에 진다"로 쏠려도 "또 그 녀석이 이긴다"에 건 노름꾼). 두 내기 모두 바르톨로의 승리를 품어, 내가 져 주는 채점(THROW_UNDETECTED)과 맞는다는 까닭이 선다. 매듭이 없는 손(거절 · 못 만남 · 연계를 못 끝냄)은 S0 그대로다.
2. **비토리오가 도장 연계의 끝으로 바뀐 사연으로 온다**: `knot.dojo`(33일차 아침부터)가 있는 손에는 `usurer_hand` 자리에 사본 하나(도장 빚을 광장 시합으로 셈한 뒤 베아트리체의 밀린 세도 판으로 셈하는 대금업자)가 서고, 없는 손은 S0 그대로다.
3. 사본은 모두 `same_duel`이라 **결투 · 채점 · 상대 쏠림이 바뀌지 않는다**: 걷기의 `walkfoe` · `walkfoeweek` · `walkfoesum` · `band` · `walkchain` · `walkknot` 줄이 096 V1과 글자까지 같고, 골든은 지은 줄의 이름 칸만 다르다(2554).
4. `check.ps1 -Turn story-096b -Budget 450 -Steps storygold500` → `CHECK: OK`(골든을 다시 쓴 뒤).

범위 밖: 가스파로 `bet_head`의 `foe` 묶음(2550), 비토리오 `first_blood_usurer`의 사본 · `dunned_master` 갈래(2549), 096c~096e의 몫(2533). `scripts/` 0줄 · 상대 파일 0 · `day_schedule.tres` 0 · 새 그림 0 · 봇 단계 0 · 이벤트 골든 0 · tests의 함수 0줄 목표(표 · 명단의 줄만).

## 설계 결정

2547. **096b의 폭**(096보다 작다): 새 의뢰 셋(`variants/throw_bet_s1_kept.tres` · `throw_bet_s1_failed.tres` · `usurer_hand_s1_done.tres`), 고친 S0 둘(`throw_bet` · `usurer_hand` — `excluded_flags` 한 줄씩), 꼬리 다섯(tail_1 · 2 · 3 · 4 · 6 — 자리만), 머리 날 파일 스물셋(근거의 목록 — 자리만), 표 줄(`RECURRING_STEPS` 둘 · T490 넷 · 명단 넷 곳), 골든(100일 셋 · 500일). 플래그를 남기는 의뢰 0 · `foe` 0 · `PAIRED` · `CROSSOVER` 줄 0(2553).

2548. **가스파로 묶음**(`throw_bet` — 대신 고름, 노트 94행을 고쳐 — 2556):
- done = `knot.fathers_sword`, kept = `sister_sword_kept`(둘 다 이미 있음 — `throw_match` · `sister_hat` 묶음과 같은 갈림, 2243). `same_duel_kept true` · `same_duel_failed true` · `done_from_day` **37**(`sister_sword` 이야기의 `from_day` — `throw_match` 줄과 같음).
- 문 칸(2242): `throw_bet`에 `excluded_flags = PackedStringArray("knot.fathers_sword")`, kept 사본 `requires_flags = PackedStringArray("sister_sword_kept")`, failed 사본 `requires_flags = PackedStringArray("knot.fathers_sword")` · `excluded_flags = PackedStringArray("sister_sword_kept")`.
- **거절 · 못 만난 손은 S0**(2243). 부분은 못 해냄 쪽(엔진 문턱 > 70 — 2243과 같음).
- **내기는 바르톨로의 승리를 품는다**(v2 — 1회차 D1, "주문 = 결투 조건"): 판은 여전히 져 주기(`same_duel`, THROW_UNDETECTED)라 내기가 맞는 길은 "내가 들키지 않게 져 주고 칼을 건드리지 않음" 하나여야 한다. 해냄 사본: 판이 "또 떨군다"에 몰렸을 때 가스파로는 **그 녀석이 칼을 끝까지 쥐고 이긴다는 쪽**에 건다 — 내가 이기면(첫 피) 내기가 지고, 칼을 쳐 떨궈도 진다(둘째 문단의 "칼은 건드리지 말고" · "이겨 버리면 우리 둘 다 끝이오"의 까닭). 못 해냄 사본: 판이 "무게에 진다"에 몰려도 **또 그 녀석이 이긴다는 쪽**. 노트 94행의 "칼이 안 뽑힌다"는 쓰지 않는다(칼집에서 못 뽑는다로 읽히고 연계의 "떨군다"와 어긋남 — C3가 노트를 이 말로 고친다, 2556). 실패 한마디는 "깨끗이 이기지 못했으니" — 내가 이긴 판도, 져 주기가 들킨 판(바르톨로가 이겼으나 판이 수상함 — 둘째 문단의 "판이 깨끗하오")도 덮는다. 둘 다 가스파로의 속(제가 건 사람이 끝까지 서는 것)을 판돈의 말로 비춘다.
- 첫 문단은 바르톨로 8단(2245 — 38일차부터, 사본이 설 수 있는 첫날과 같다)의 까닭을 잇는다: 해냄은 `throw_match_s1_kept`의 "한 번 끊고 칼을 고쳐 쥔 다음 마저", 못 해냄은 `throw_match_s1_failed`의 "한 번 멈칫하고 한 박을 더"와 같은 말.
- 되돌리기: 쉽다 — 표 줄 · 사본 둘 · S0의 한 줄 · 날 파일의 자리를 지우면 S0만 돈다.

2549. **비토리오 묶음**(`usurer_hand` — 한 갈래, 대신 고름):
- done = `knot.dojo`(이미 있음 — `dojo_4` 정산이면 결과와 상관없이). 표 줄은 2535 한 갈래 꼴에 `same_duel_kept true` · `same_duel_failed false` · `failed ""` · `kept_flag` = `knot.dojo` · `done_from_day` **32**(`dojo_4` 이야기의 `from_day` — 오르솔라 줄과 같음). `foe` 없음.
- 문 칸: `usurer_hand`에 `excluded_flags = PackedStringArray("knot.dojo")`, 사본 `requires_flags = PackedStringArray("knot.dojo")`.
- **노트와 다른 것**: 노트 181행은 `knot.dojo` · `dunned_master` 세 상태(매듭 / `dunned_master`만 / 둘 다 없음)를 그렸다. 096b는 **매듭 하나만** 사본으로 갈라, `dunned_master`만 있는 손과 둘 다 없는 손은 S0이다. 까닭: 한 S0에 표 줄은 하나라 셋째 사본은 2242 · 2535 꼴(한 줄에 사본 둘까지 · 한 flags에 하나)을 넘고, S0의 사연("갚을 날만 되면 칼부터 뽑으니 말이 안 통하오")이 이미 "냉정한 셈"이라 `dunned_master`만 있는 손에도 어긋나지 않는다. C3가 노트를 고친다(2555).
- `first_blood_usurer`(비토리오 × 03, 받으면 평판이 깎인다)는 사본을 두지 않는다 — 2533의 096b 줄이 `usurer_hand`만 잡았고, 그 판은 `PAIRED`(`wedding_2`)와 WEEK1 명단에 묶여 있어 손이 커진다. 거기 S1이 필요하면 097의 몫으로 노트에 둔다.
- 되돌리기: 쉽다(2548과 같음).

2550. **`bet_head`의 `foe` 묶음은 넣지 않는다**(2533의 조건부 몫): 096 V1에서 문턱 ① 07 `walkfoe,35-54`가 7/9/8(≤ 12)이라 조건(문턱 ①을 못 채움)이 서지 않는다. `bet_head`는 07이 꼬리에서 아주 사라지지 않게 남긴 판이다(2538). 096b의 사본은 모두 `same_duel`이라 상대별 수를 바꾸지 않으므로 W7(BACKLOG 096-2 — 세라피나 빈도)도 늘리지 않는다. 되돌리기: 판 S-L-1이 굴리엘모를 더 덜어 달라고 하면 096c 이후에 같은 꼴(`foe` 줄)로.

2551. **T198 ⑪(BACKLOG 096-3) — 규칙을 지금 정하고 고침은 걸리는 계획에서**: 096b는 `sets_flags` · `success_flags`를 더하지 않는다(문 표시 셋은 이미 있다) — ⑪의 셈은 2 그대로라 테스트를 고치지 않는다. 다음에 `RECURRING_STEPS`의 done · kept 표시를 새로 남기는 계획은 **한도를 올리지 않고, `RECURRING_STEPS`가 이름 붙인 done · kept 표시를 ⑪의 셈 밖에 둔다**(`_w2_flags`에서 표의 `done_flag` · `kept_flag`를 `known`에 더함). 까닭: ⑪은 2주차 묶음의 제멋대로 플래그를 막는 단언인데, 되풀이 묶음의 표시는 표와 T426이 따로 지킨다 — `same_duel` 사본을 T198 셈 밖에 둔 094의 까닭과 같다. 한도를 올리면 묶음마다 다시 올려야 한다. BACKLOG 096-3에 이 결정을 적고 열어 둔다(C3). 되돌리기: 쉽다.

2552. **자리와 앞 셋**: 사본은 S0 바로 뒤(`throw_bet` 뒤에 kept · failed, `usurer_hand` 뒤에 done). 어느 flags에서도 S0과 사본 가운데 하나만 서고 상대가 같아, 거른 목록의 앞 셋(T192 · T406 ③) · `walkfoe` · 끝 단(T409 ④)이 바뀌지 않는다. 거르지 않은 꼬리의 앞 셋(T409 ③)은 근거의 표대로 바깥 얼굴이 남는다. ext_resource id는 `93_bet_kept` · `94_bet_failed` · `95_usurer_done`(096의 `90~92` 다음 — 구현자가 파일마다 Grep해 겹침 0을 본다).

2553. **테스트**(새 ID 0 · 함수 0줄 목표):
- `tests/story_tables.gd` `RECURRING_STEPS` **맨 뒤에** 두 줄(가스파로 2548 · 비토리오 2549, `decision` 2548 · 2549). 맨 뒤라야 T426의 표본(첫 `foe` 묶음 · 첫 한 갈래 묶음)이 그대로다.
- T490(`tests/score_script_tests.gd`): 대본 넷 — `throw_bet_s1_kept` 해냄 · 실수(`THROW_PATH` 두 줄과 같은 `_throw_events` · 끝 까닭 · 띠 95 · 65 — 조건 칸이 같은 기본값), `usurer_hand_s1_done` 해냄 · 실수(`bet_hand` 두 줄과 같은 사건 — 칼 든 손 유효타 → 100, 몸통 유효타 → 칼 든 손 유효타 → 70). `ROW_COUNT` 38 → **42**. 구현자가 두 조건 스크립트로 손셈해 보고하고, 다르면 셈한 값으로 띠를 쓰고 까닭을 보고한다. failed 사본의 대본은 두지 않는다(같은 단위 — T426 ④가 조건이 S0과 같음을 지킨다, 2540).
- 명단: `PORTRAITS`(사본 둘 `gasparo.png` · 하나 `vittorio.png`), `ASSIGNED`(가스파로 둘 `alley.tres` · 비토리오 `court.tres`), `second_opponent_tests.gd` 162행 목록에 `usurer_hand_s1_done.tres`, `sixth_opponent_tests.gd` 226행 명단과 227행 메시지에 `usurer_hand_s1_done.tres`(그 명단의 차례 규칙대로 — 메시지의 계획 열에 "096b"). 01을 거는 의뢰 명단 테스트가 있으면(구현자가 `throw_match_s1_kept`가 든 tests를 Grep — 근거의 목록 밖에서 나오면) 같은 꼴로.
- **고칠 것이 없어야 하는 것**(096에서 걸린 셋 · 둘 — 같은 꼴이 096b에서는 서지 않는 까닭): ① `story_tests.gd` 309행 `kept_marks` — `success_flags`를 더하지 않는다. ② T238 `CROSSOVER` — 사본의 상대가 S0과 같아(01 · 06은 이미 되풀이 상대) 되풀이 인물 집합이 그대로다. ③ T410 ② `_gate_errors` — 문 없는 판에 플래그를 더하지 않는다. ④ T404 `PAIRED` — `same_duel` 사본은 S0의 단위라 새 열쇠 0. ⑤ T198 ⑪ — 2551. 확인 ①에서 이 가운데 하나라도 떨어지면 구현자가 데이터를 잘못 쓴 신호다 — 표를 넓히지 말고 데이터를 2548 · 2549와 견줘 본 뒤 보고한다(테스트를 넓혀야 한다는 결론이면 메인이 고르고 결정 줄을 단다).
- T426 · T409 · `_flag_sets`는 표 줄만으로 는다. 한 갈래 × `same_duel`은 처음인 짝이라, 구현자가 확인 ①의 T426 OK와 함께 `same_problems`가 비토리오 사본을 `same_duel`로 견줬는지(어김 표본은 그대로) 한 줄 보고한다.

2554. **골든**(`tests/golden/` — 2541보다 좁은 칸 표):
- 다시 쓰는 것: `story_walk_100` · `tale_walk_100` · `tale_walk_100_nostory` · `story_walk_500`. `OLD14` 42일 셋 SAME, 이벤트 골든 그대로.
- **바뀔 수 있는 칸은 지은 줄의 이름 하나뿐**: `digest` 줄의 이름 칸(`throw_bet` → `throw_bet_s1_kept` · `_s1_failed`, `usurer_hand` → `usurer_hand_s1_done`), `walk,` 줄 앞 셋 칸 `이름/상대/단`의 **이름 부분만**. flags · 상대 · 단 · `같은 상대` · 돈 · 평판 · 싸운 수 · 손님 수 · frame의 다른 칸은 모두 같아야 한다(새 플래그 0, `same_duel`).
- 견주는 법(스크래치패드의 일회용 스크립트): 새 파일에서 `throw_bet_s1_kept` · `throw_bet_s1_failed` → `throw_bet`, `usurer_hand_s1_done` → `usurer_hand`로 되돌린 뒤(긴 이름 먼저) 옛 파일과 **글자까지 같음**. 날의 범위 기대: 32일차까지 글자까지 같고, 처음 다른 날 ≥ 33(비토리오 — `knot.dojo`), 가스파로 이름은 38일차부터.
- 어긋나면 새 골든을 `golden-old`로 되돌리고 멈춘다(W2).

2555. **글**(사본 셋 — 아래 "사본의 글"이 정본. T117 280자 · 문단 둘, 첫 문단에 귀띔 낱말 — 01 "막히면" · 06 "챙", 정산 한마디 셋 ≤ `SETTLE_MAX` 56 · 흥정 대답 ≤ `HAGGLE_MAX` 44 · `FORBIDDEN` 0 — T426 ⑦). 표에 없는 칸(부분 · 흥정)은 S0 그대로. 06 사본에 "크게 휘두"를 쓰지 않는다. 280자를 넘으면 둘째 문단부터 줄이고, 귀띔 문장과 "칼을 끝까지 쥐고 이긴다" · "또 그 녀석이 이긴다" · "깨끗이 이기지 못했으니"(v2 — 2548의 내기 말) · "판으로 셈" · "구경 값"은 남긴다. 구현자는 `length()`를 보고한다. 따옴표(" ' 「」)는 쓰지 않는다.

2556. **노트 · 자리 표 · 규칙 갈래 · 확인**(C3와 작업 0):
- `characters.md`: `gasparo` S1 줄(94행)을 〔판〕으로 — 사본 경로 둘(백틱 **파일 경로**), 갈림 `knot.fathers_sword` · `sister_sword_kept`, 해냄 / 못 해냄의 한 줄씩, 거절 · 못 만남 = S0. 그 줄의 "그 녀석 칼이 안 뽑힌다에 걸었소"는 "판이 또 떨군다에 몰렸을 때 그 녀석이 칼을 끝까지 쥐고 이긴다에 걸었소"로, 못 해냄은 "또 그 녀석이 이긴다에 걸었소"로 고친다(2548 v2). `vittorio` S1 줄을 〔판〕으로 — 사본 경로, `knot.dojo` 한 갈래, **`dunned_master`만 있는 손 · 둘 다 없는 손은 S0**(2549 — 노트의 세 상태를 고침). 두 사람의 `나오는 판`에 사본. 백틱에는 파일 경로와 데이터에 있는 플래그만(`throw_bet`처럼 맨 이름을 백틱에 쓰면 T425가 플래그로 읽어 떨어진다 — 096 확인 ③).
- `characters-audit.md` 24 · 27행(가스파로 · 비토리오 — "096b 끝(S1 사본 …)", 수 칸은 확인 ③의 `INFO T424`), 76행 096 배정 줄에 "096b 끝(가스파로 · 비토리오 S1)".
- `docs/rules/commissions.md`: 고치지 않는다(새 꼴 없음 — 한 갈래 × `same_duel`은 2535 문단의 두 칸으로 이미 쓸 수 있다).
- 규칙 갈래와의 겹침: 상대 파일 0. 사본 첫 문단이 01 · 06의 버릇과 바르톨로 8단의 박을 귀띔한다 — R06 · R07이 01 · 06의 버릇이나 01 `tier_8`을 고치면 그 문장도(`HINT_WORDS`가 버릇 낱말을, 사람이 8단 문장을 본다). 사본은 S0의 조건을 그대로 쓴다 — 조건 스크립트나 두 S0의 값을 고치면 사본도(T426 ④).
- 확인의 고르기: 자동 확인은 메인의 `check.ps1` 한 줄(`-Steps storygold500` — 기본 고름은 500일 골든을 돌리지 않는다, 2546). verifier는 긴 견줌(V1 — 걷기와 골든)에만. playtester 0(사연 길이는 T117 · T426 ⑦). 봇 단계 · 통계 층 0(T490 대본 줄). 계획 번호가 바뀌는 자리(096e 뒤)가 아니라 `-Full` 없음.

### 사본의 글(2555의 정본)

괄호는 손으로 센 어림 글자 수다.

**`throw_bet_s1_kept`** — 가스파로 × 01, 져 주기(S0의 조건 · 값 그대로, `alley`). 보이는 칸: 가스파로 S1 해냄 · 속의 필요(제가 건 사람이 끝까지 서는 것 — 비침에서 판으로) · 장점이 곧 약점(판을 읽는 눈 — 판이 쏠린 반대에 건다, 정은 판돈의 말로만), 바르톨로 8단의 까닭(2245).
- 첫 문단(~157): "이네스 부탁에 그 녀석이 아버지 칼을 세 번 떨궜다는 소문이 돌아, 판이 또 떨군다는 쪽에 몰렸소. 나는 그 녀석이 칼을 끝까지 쥐고 이긴다는 쪽에 크게 걸었소. 그자는 이어 베다가 한 번 끊고 칼을 고쳐 쥔 다음 마저 베오. 막히면 성질을 못 이기고 크게 휘두르는 건 그대로라 하오."
- 둘째 문단(~75): "져 주시오. 칼은 건드리지 말고, 금방 쓰러지거나 가만히 서서 맞지도 마시오. 몇 번은 막고 받아쳐야 판이 깨끗하오. 이겨 버리면 우리 둘 다 끝이오."
- 해냄(~41): "하! 그 녀석이 칼을 끝까지 쥐고 이겼소. 판이 뒤집혔소. 약속한 몫이오."
- 못 해냄(~43): "그 녀석이 깨끗이 이기지 못했으니 판돈이 날아갔소. 당신 몫도 같이 날아갔소."
- 거절(~30): "허, 이번 판만은 깨끗이 걸었는데. 칼잡이가 여기뿐이겠소?"
- 부분 · 흥정 둘: S0 그대로.

**`throw_bet_s1_failed`** — 가스파로 × 01, 같은 판. 보이는 칸: 가스파로 S1 못 해냄(이네스의 부탁이 틀어진 뒤 아버지 칼을 찬 바르톨로) · 속의 필요 · 장점이 곧 약점.
- 첫 문단(~163): "이네스 부탁이 틀어진 뒤로 그 녀석이 아버지 칼을 차고 결투장을 더 내고 다니오. 칼이 무거워 이어 베다가 한 번 멈칫하고 한 박을 더 벤다니, 판은 무게에 진다는 쪽에 몰렸소. 나는 또 그 녀석이 이긴다는 쪽에 크게 걸었소. 막히면 성질을 못 이기고 크게 휘두르는 건 그대로라 하오."
- 둘째 문단: kept와 같다.
- 해냄(~30): "하! 무거운 칼로도 이겼다고 판이 뒤집혔소. 약속한 몫이오."
- 못 해냄: kept와 같다.
- 거절(~27): "허, 깨끗한 척하시긴. 그 녀석 판은 내가 끝까지 보겠소."
- 부분 · 흥정 둘: S0 그대로.

**`usurer_hand_s1_done`** — 비토리오 × 06, 칼 든 손 한 줄(S0의 조건 · 값 그대로, `court`). 보이는 칸: 비토리오 S1(공개 시합으로 셈한 뒤의 "판값으로 갚는 길") · 속의 필요(사람이 아니라 셈이 끝나는 것) · 장점이 곧 약점(솔직한 셈 — 구경 값까지 셈에 넣는다), 베아트리체 버릇.
- 첫 문단(~150): "도장 빚을 광장 시합으로 셈하고 나니 셈이 깔끔하더군. 그래서 베아트리체의 밀린 세도 판으로 셈하기로 했소. 구경 값은 세에서 빼 주고, 내 쪽 대리가 그 여자 손등에 한 줄을 그으면 판이 끝나오. 그 여자는 소매를 두 번 스치면 챙 베기로 위를 두 번 베오."
- 둘째 문단(~60): "얼굴은 두시오. 구경꾼은 모자 가게 얼굴도 보러 오니. 딴 데를 베면 판이 지저분해지니 그만큼 제하겠소."
- 해냄(~34): "손등에 한 줄, 깔끔한 판이었소. 구경 값으로 세가 반은 메워졌소."
- 못 해냄(~37): "손이 멀쩡하니 판이 안 끝났소. 세도 구경 값도 그대로요. 한 푼도 없소."
- 거절(~24): "판으로 셈하자는데 싫다? 그럼 장부로 셈하리다."
- 부분: S0 그대로("…딴 데도 베었다지. 얼굴 장사에 흠이 갔소. 제하겠소." — 둘째 문단의 "제하겠소"와 맞는다). 흥정 대답: S0에 없음.

## 작업 목록

구현은 Sonnet 구현자(메인이 worktree를 정함), 메인은 diff만 본다. **`scripts/` 0줄**, tests는 표 · 명단의 줄만(함수를 고쳐야 하면 멈추고 보고 — 2553).

- 구현자에게: Edit로만 고치고 고친 뒤 다시 읽지 않는다, `.tres`의 `load_steps` · ext_resource id를 맞춘다(날 파일은 사본 수만큼 `load_steps` +1 · +2 · +3), 불러온 자원은 고치지 않는다, 새 이름(파일 셋 · id `93_bet_kept` · `94_bet_failed` · `95_usurer_done`)을 Grep해 겹치지 않게, **편집은 파일 하나 · 표 한 줄씩 작게**, 범위 밖의 떨어짐은 고치지 말고 보고, 기존 `walk` · `digest` 줄의 칸 0 변경.
- 차례: verifier 묶음(V1) 앞에 메인이 `powershell -ExecutionPolicy Bypass -File C:\godot\bravi\tests\wait_turn.ps1 -Name story-096b -MaxWaitSec 0`을 백그라운드로 걸어 "TURN"을 받고 같은 이름을 넘긴다. 끝나면(실패해도) `-Release`. `check.ps1 -Turn story-096b`는 차례를 스스로 받는다. 폴링 · `sleep` 금지.

### 작업 0 — 바탕(메인)

| # | 할 일 | 완료 확인 |
|---|---|---|
| 0a | `git status` 깨끗 · HEAD `df462cb` 또는 그 뒤(`story-096b`) | 보고서에 HEAD |
| 0b | 두 작업 트리(`git worktree list`)에서 결정 2547~2556 · 새 파일 이름 셋 · id 셋이 0인지 Grep | 0건 |
| 0c | 아래 "규칙 갈래에 알릴 파일"을 HANDOFF 규칙 갈래 알림 줄로(계획 커밋과 함께) | 커밋 |
| 0d | 걷기의 바탕: `Test-Path $env:TEMP\bravi-096\v1-walk.txt`. 있으면 그 파일이 바탕(096 C1 트리 `27c627f` — 그 뒤 C3는 문서만). 없으면 C1a 전에 verifier로 V0(`tests/run_story_walk.ps1 -Mode base -Hands always,half,halfb` → 같은 줄을 `%TEMP%\bravi-096b\v0-walk.txt`) | 바탕 파일 경로 |
| 0e | `git diff --stat df462cb -- data/days` 가 비었는지(근거의 자리 목록이 지금 트리와 맞는지). 비지 않았으면 `throw_bet` · `usurer_hand`의 날 파일 목록을 다시 Grep해 고친 목록을 구현자에게 | 빈 diff, 또는 다시 뽑은 목록 |

### C1 — 사본 · 표 · 테스트 · 날 목록 · 골든

구현자는 두 걸음 — **C1a**(①~⑤) → 메인이 diff를 보고 → **C1b**(새 구현자에게 경로 · 계획 버전 · C1a의 diff 요약을 넘김, ⑥~⑨).

| # | 걸음 | 파일 | 할 일 | 확인 |
|---|---|---|---|---|
| ① | C1a | `data/commissions/variants/throw_bet.tres` · `usurer_hand.tres` | `excluded_flags` 한 줄씩(2548 · 2549) | T426 ② |
| ② | C1a | `variants/throw_bet_s1_kept.tres` · `throw_bet_s1_failed.tres` · `usurer_hand_s1_done.tres`(파일 하나씩) | S0을 사본으로 떠서 문 칸과 "사본의 글"의 글만 바꿈(그 밖의 칸 · 조건 sub_resource · 그림 · 무대 · 상대 그대로). 사연 · 한마디 `length()` 보고 | T117 · T349 · T426 ④ ⑥ ⑦ · 버릇 귀띔 |
| ③ | C1a | `tests/story_tables.gd` | `RECURRING_STEPS` **맨 뒤에** 두 줄(2548 · 2549 — `foe` 칸 없음) | T426 |
| ④ | C1a | `tests/score_script_tests.gd` | 대본 넷 · `ROW_COUNT` 42 · 손셈 보고(2553) | T490 |
| ⑤ | C1a | `tests/counter_art_tests.gd` `PORTRAITS` · `tests/stage_tests.gd` `ASSIGNED` · `tests/second_opponent_tests.gd` 162행 · `tests/sixth_opponent_tests.gd` 226 · 227행 | 새 판 셋의 줄(2553 명단) | 그 테스트 |
| ⑤b | C1a | (보고) | 096에서 걸린 자리 다섯(2553 "고칠 것이 없어야 하는 것" ①~⑤ — `story_tests.gd` 309행 · `CROSSOVER` · `chain_tests.gd` `_gate_errors` · `PAIRED` · `stage6_tests.gd` `_w2_flags`)을 손대지 않았음을 보고. 01을 거는 의뢰 명단 테스트를 Grep해 있으면 ⑤에 더함 | diff에 그 파일들 0줄 |
| ⑥ | C1b | `data/days/tail_1` · `tail_3` · `tail_4` · `tail_6` | `throw_bet` 바로 뒤에 `93_bet_kept` · `94_bet_failed`(다른 줄 · `base_guests` 그대로) | T426 ⑤ · T409 ①③ · T406 |
| ⑥b | C1b | `data/days/tail_1` · `tail_2` · `tail_4` | `usurer_hand` 바로 뒤에 `95_usurer_done` | 같음 |
| ⑦ | C1b | 머리 날 파일 열여섯(근거의 `throw_bet` 목록) | `throw_bet` 바로 뒤에 사본 둘 — **파일 하나씩**, 셋째 파일마다 보고 없이 이어 감. `done_from_day` 전 날(`day_34` 등 — 0e · 이 줄의 Grep에 나와도)은 일부러 넣지 않는다(T426 ⑤ (가)는 37 이상만, ⑧의 32 전 날도 같음) | T426 ⑤ (가) · T406 |
| ⑧ | C1b | 머리 날 파일 열다섯(근거의 `usurer_hand` 목록 — `day_32` 포함) | `usurer_hand` 바로 뒤에 사본 하나. 둘 다 있는 여덟 파일은 ⑦과 같은 편집 차례에 함께(`load_steps` +3) | 같음 |
| ⑨ | C1b | (보고) | `throw_bet` · `usurer_hand`의 이름이나 01 · 06 판 수를 박은 테스트 · 도구를 Grep해 명단(고치지 않음) | W1 |

- **확인 ①**(메인): `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn story-096b -Budget 450 -Steps storygold500` → 기대: `fail:` 줄이 `storygold100` · `storygold500`(골든 — 다시 쓰기 전)뿐이고 `storygold`(42일) OK, 고른 테스트 조각 · 스모크 OK, UI 장은 SAME이거나 다름이 연습 화면의 의뢰 목록 장(새 사본 셋이 `variants/` 이름순으로 낌)뿐. 다른 `fail:`이 있으면 구현자에게 돌려보낸다 — 2553 ①~⑤의 자리면 데이터부터 본다.
- **V1**(verifier, 차례 `story-096b`, 명령 하나씩, 출력은 UTF-8 파일):
  ① `tests/run_story_walk.ps1 -Mode base -Hands always,half,halfb` → `walkfoe,` · `walkfoeweek,` · `walkfoesum,` · `band,` · `walkchain,` · `walkknot,` 줄을 `%TEMP%\bravi-096b\v1-walk.txt`로. 판정 줄: 0d의 바탕과 **다른 줄 수 0**(기계로 견줌). 걷기 `RESULT OK`.
  ② 골든 쓰기 전 지금 파일을 `%TEMP%\bravi-096b\golden-old\`에 복사 → 100일 셋(`-Mode base -WriteGolden` · `-Mode base -NoStory -WriteGolden` · `-Mode base -Hands always -WriteGolden`) · 500일(`-Long`의 쓰기 명령 — 096 V1 ②와 같은 명령) → `RESULT: OK` 넷.
  ③ 2554의 견줌 스크립트(스크래치패드)로 골든마다: 처음 다른 날, 이름이 바뀐 줄 수, 되돌린 뒤 다른 줄 수(0이어야 함). 0이 아니면 새 골든을 `golden-old`로 되돌리고 멈춤.
  ④ `git status --porcelain -- tests/golden` → 100일 셋 · 500일만.
- **확인 ②**(메인): 같은 `check.ps1 ... -Steps storygold500` 한 줄 → 마지막 줄 `CHECK: OK`(`storygold100` · `storygold500` OK).
- 커밋 **C1**.

### C3 — 문서(메인)

- `docs/DECISIONS.md`: "계획 096b" 절 — 2547~2556 한 줄씩 + 실행 줄(골든의 처음 다른 날과 이름이 바뀐 줄 수, `walkfoe` 다름 0, 사연 · 한마디 글자 수, T490 손셈, `check.ps1` 요약).
- 2556의 노트 · 자리 표, 로드맵 091 차례표의 096 줄에 "096b 끝(2547~2556)".
- `docs/BACKLOG.md`: 096-3에 2551의 결정(셈 밖 — 고침은 done · kept 표시를 처음 더하는 계획에서) · "096b는 더하지 않음"을 적고 열어 둔다. 096-2는 그대로(096b는 04를 늘리지 않음 — V1 ①).
- `docs/reports/096b-gasparo-vittorio-s1.md`(10장 형식): 완료 기준의 줄, 골든 견줌, 글자 수, `check.ps1` 요약.
- **확인 ③**(메인, 노트를 고친 뒤 커밋 전): 같은 `check.ps1 ... -Steps storygold500` 한 줄 → `CHECK: OK`(T425가 노트의 새 백틱을 본다), 요약의 `INFO T424` 가스파로 · 비토리오 줄을 자리 표에.
- `docs/PROGRESS.md` 끝 · `CLAUDE.md` 9장 진행 줄의 한 구절("096b 끝 — 다음은 096c") · `docs/HANDOFF.md`(다음은 096c — 같은 번호라 `/clear` 없이 잇되, 컨텍스트 200k 이상이면 이 커밋 뒤에 끊는다).
- 커밋 **C3**.

## 완료 기준

1. T426 OK — 묶음 일곱(옛 다섯 + 가스파로 · 비토리오)이 갈래마다 하나씩 서고, 가스파로는 {} → S0 · {done} → failed · {done, kept} → kept, 비토리오는 {} → S0 · {done} → 사본, 사본의 판 값이 S0과 같고(`same_duel`), 자리(꼬리 다섯 · 머리 날 스물셋에서 S0 바로 뒤)와 글 상한이 맞는다. 표본 · 어김 단언 그대로.
2. T490(42줄) · T409 · T406 · T192 · T404 · T198 · T428 · T410 · T238 · T117 · T349 · 버릇 귀띔 · 명단 · `PORTRAITS` · `ASSIGNED` OK, 2553 ①~⑤의 파일 diff 0줄.
3. V1 ①: `walkfoe` 무리의 줄이 바탕과 다름 0.
4. 골든: 100일 셋 · 500일을 새로 쓰고, 이름을 되돌린 뒤 옛 골든과 글자까지 같음(처음 다른 날 ≥ 33), `OLD14` 셋 SAME.
5. 마지막 트리에서 `check.ps1 -Turn story-096b -Budget 450 -Steps storygold500` → `CHECK: OK`.
6. 노트(백틱은 파일 경로 · 실제 플래그만) · 자리 표 · BACKLOG 096-3이 2551 · 2556대로.

## 위험

- **W1 이름이나 판 수를 박은 테스트**: 01 · 06의 명단이나 `throw_bet`을 쓰는 표본이 사본을 셀 수 있다. ⑨의 명단과 확인 ①이 잡는다 — 명단 테스트면 ⑤의 꼴로 더하고, 수를 박은 곳이면 고치지 말고 보고(메인이 고름).
- **W2 골든의 이름 밖 칸이 다름**: `same_duel`이라 생기지 않아야 한다. 생기면 사본의 판 값이 S0과 어긋났거나(T426 ④가 먼저 잡아야 함) 걷기의 손이 의뢰 이름에 기댄 것 — 멈추고 까닭을 보고서에, 메인이 고른다.
- **W3 한 갈래 × `same_duel`이 처음인 짝**: 표를 읽는 함수(`_same_duel_base` · `_without_same_duel_copies` · `_flag_sets` · T409 ④ · T426)가 `failed ""`를 `same_duel_failed false`로 건너뛴다는 것을 근거에서 읽었지만, 떨어지면 구현자는 함수를 고치지 말고 보고한다(메인이 한 줄 고침을 고르고 결정 줄을 단다).
- **W4 규칙 갈래가 01 · 06의 버릇이나 01 `tier_8`을 고침**: 2556. 096b가 먼저 끝나면 규칙 갈래가 사본의 첫 문단도, 규칙 갈래가 먼저면 C1a가 그 값으로 쓴다.
- **W5 메모리**: `check.ps1`은 전경으로, PARTIAL이면 같은 명령을 다시. verifier의 걷기는 한 명령씩.

## 규칙 갈래에 알릴 파일(작업 0c — HANDOFF의 알림 줄로)

- `data/commissions/variants/throw_bet.tres` · `usurer_hand.tres`(`excluded_flags` 한 줄), 새 `throw_bet_s1_kept` · `throw_bet_s1_failed`(× 01) · `usurer_hand_s1_done`(× 06). 사본은 S0의 조건 값을 그대로 쓴다 — **규칙 갈래가 `ThrowUndetectedCondition` · `TargetPartCondition`이나 두 S0의 값을 고치면 사본도 같은 값으로**(T426 ④). 첫 문단이 01 · 06의 버릇과 바르톨로 8단의 박을 귀띔한다 — 바꾸면 그 문장도.
- `data/days/tail_1 · 2 · 3 · 4 · 6.tres` · 머리 날 파일 스물셋(자리만).
- 테스트: `tests/story_tables.gd`(`RECURRING_STEPS` 두 줄), `tests/score_script_tests.gd`(T490 42줄), `PORTRAITS` · `ASSIGNED` · `second_opponent_tests.gd` · `sixth_opponent_tests.gd`의 명단, 골든 100일 셋 · 500일.
- 096b도 상대 파일 0줄이다(096d · 096e의 늦은 단 겹침은 096 계획 2545 그대로).

## 대신 고른 것

- 2548 가스파로 — 갈림을 `throw_match` 묶음과 같은 `knot.fathers_sword` · `sister_sword_kept`로, 내기는 바르톨로의 승리를 품는 말로(해냄 "칼을 끝까지 쥐고 이긴다" · 못 해냄 "또 그 녀석이 이긴다", v2 D1).

## 검토 대응(1회차 → v2)

- **D1**(design — 내기가 채점과 맞지 않음): 2548 넷째 줄(내기는 바르톨로의 승리를 품는다) · 2555 남길 말 · "사본의 글" `throw_bet_s1_kept` 첫 문단 · 해냄 · 못 해냄 한마디, `throw_bet_s1_failed` 첫 문단, 목표 1, 2556 노트 94행 고침, 대신 고른 것. 바뀐 내기 문장: "나는 그 녀석이 칼을 끝까지 쥐고 이긴다는 쪽에 크게 걸었소."(못 해냄 사본 "나는 또 그 녀석이 이긴다는 쪽에 크게 걸었소."). 비차단 둘(design "그날 뒤로" → "이네스 부탁이 틀어진 뒤로", tech ⑦의 `day_34` 줄)도 받았다.
- 2549 비토리오 — `knot.dojo` 한 갈래(노트의 `dunned_master` 갈래는 S0으로 — 노트를 고침), `first_blood_usurer`는 사본 없음.
- 2550 `bet_head`의 `foe` 묶음을 넣지 않음.
- 2551 T198 ⑪ — 한도는 그대로, 다음에 done · kept 표시를 더하는 계획이 그 표시를 셈 밖에 둔다.
- 2554 골든 견줌을 이름 칸 하나로 좁힘.
