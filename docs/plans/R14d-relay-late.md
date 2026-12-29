# R14d — 20~30일 다시 깔기

- 계획 번호: R14d · 버전: v2 (2026-12-29)
- v2 고침(1회차 tech REVISE):
  - T1 — 확인의 차례 ③ 명령에 `-Tests intent_tests,first_touch_tests,regulars_tests,chain_tests`(자동 고름에 더해짐 — check.ps1 705~710 "manual additions"), 기대 목록을 고른 시험 · 더한 시험 두 줄로, 완료 기준 ⑤의 확인 칸.
  - T2 — D3 둘째 점: "R14a 값 밑이면 잰 값, 같거나 넘으면 W1"(1-30 열쇠)과 20-30 · 8-30 래칫의 문장을 나눔.
  - T3 — 확인의 차례 ①: 차례표(`wait_turn.ps1 -Name rules`) · 가져오기 먼저 · 넷을 메인이 한 호출에서 나란히(여유 메모리 4GB 밑이면 차례로) · `-Release`.
  - 비차단: D1 표 상대 02의 단 6 → 7(20 · 25 · 28 · 29)과 D1 단 점, 작업 2 · 확인 ①의 (잰다) 열쇠는 R14a 값으로 먼저(always OVER가 door 걷기를 막음), T643 ① "넷" → "셋", 판 R19 ④에 아고스티노 이틀 세 번 · 세라피나 네 날.
- 개발 단계: 6단계 뒤 규칙 갈래 일곱째 묶음 「30일을 고르게」(로드맵 `docs/plans/R14-seventh-bundle-roadmap.md` v2 6절 R14d 행). 단계를 넘지 않는다.
- 작업 나무: `C:\godot\bravi-r02b` · 가지 `R14d-relay-late`(R14c 끝 위). `main`은 `c2b84517` 그대로(R14m의 ff까지).
- 검토: design · tech 둘 다(일정 · 규칙 · 걷기 문이 걸림).
- 근거:
  - 사용자 5563~5566: 판 R18의 답 전에는 20~30일만 · 새 의뢰를 더 깐다 · 한 판 30일에 둘까지, 간격 이레.
  - R14a 지도(`docs/reports/R14a-slot-map.md`): 20-30 창에 깔 수 있는 새 판은 always 일곱 · door 아홉까지. `gap_back_min`은 같은 손이 1일차부터 센다. 단골의 1~19일 마지막 날(always): `legs_only` 19, `bet_head` 17, `master_sweep` 18, `usurer_hand` 18, `first_blood_usurer` 10, `throw_bet` 14, `porter_splash` 13, `milliner_hold` 12. door는 `legs_only` 19, `master_sweep` 18, `milliner_hold` 12, `usurer_hand` 18이다.
  - R14b · R14c(`docs/reports/R14b-new-boards-a.md` · `R14c-new-boards-b.md`, 결정 5573~5583): 새 판 여덟. 연습 화면에만 서고 날은 R14d가 깐다(T641 · T642 ①). 봇이 잰 단은 `bet_crowd` 7, 나머지 6이다. 닮은 짝 넷은 이레 안에 두지 않는다. 밀짚 장수 이름은 「네리나」(5583).
  - 목록 규칙(`docs/rules/commissions.md` 162~172행)과 시험이 무는 것:
    - T406(`week2_frame_tests.gd` 1407~): 15일 뒤 날마다 플래그 묶음 전부에서 ① 같은 의뢰인 둘 없음, ③ 거른 목록 앞 셋의 상대가 서로 다름, ④ 이웃한 같은 틀 없음, ⑤ 기준 손님 5 ≤ 목록.
    - T627: 바닥 길 넷 이상.
    - T623 ⑤: 머리 날 20 · 28에는 이야기 판을 두지 않는다.
    - T638: `porter_bolt`는 17 · 26일차이고, 그 바로 뒤가 `first_blood_usurer`다.
    - T637: 같은 날 같은 가산 종류 둘 없음.
  - 걷기 문:
    - `story_walk.gd` `MIX_PINS` 997~1004: 래칫. 나빠질 때만 실패하고, `gap_*`는 줄면 나쁘다.
    - `relay_lines`(T624 always · T625 door): 앞 셋의 평범한 판 하나, 게으른 손 A · B 판 각각 하나, 같은 종류 둘 없음, `RELAY_FLOORS`, 평범한 판 몫 25.
    - `door_declines`(286~299): 평범하고 이야기가 아니며 `DOOR_KEEP`이 아닌 판을, 바로 뒤 흐린 카드가 평범하지 않을 때만 돌려보낸다.

## 목표와 범위

20~30일(27일차 빼고 열 날)의 날 파일 목록만 바꿔서 다음을 확인한다:

- 새 판 여덟이 always 손의 앞 셋에 하나씩 선다.
- 두 손(always · door)의 20-30 창에서 한 판은 둘까지, 다시 서는 간격은 1일차부터 세어 이레 이상이다. 이 잣대는 걷기의 실패 문이 된다.
- 1-30 창의 반복은 R14a 값보다 줄어든다.
- 1~19일 날 파일, 31일 뒤 자리, `day_schedule.tres`는 0줄이다.

범위 밖:

- 새 의뢰 파일, `scripts/` 고침, 의뢰 글 고침(`master_show`의 글도 그대로 — 설계 결정 D4).
- 1~19일(R14e), 문서 정리 · 로드맵 닫기(R14m).

막히면 넓히지 않고 무엇이 모자란지 적고 멈춘다(위험 W1~W3의 고침 차례).

## 작업 0 (메인, 코드 0줄)

1. 바탕 커밋을 적는다: `git -C C:\godot\bravi-r02b rev-parse HEAD`(R14c 끝).
2. 번호 자리를 확인한다: 결정 5584 · T643이 비었는지 Grep한다(계획을 쓸 때 DECISIONS 마지막은 5583, T643은 HANDOFF에 "다음"으로만 있음).
3. 뼈대 나무 `C:\godot\bravi-story120d`(가지 `story-130`, 읽기만)에서 아래를 확인하고, 바뀌었으면 W7로 보고만 한다:
   - `git log --oneline -3 -- data/days/day_2?.tres data/days/day_30.tres`
   - 새 판 여덟의 파일이 그쪽에 없는지
4. 지금 골든 넷을 메인의 스크래치패드 `r14d-golden-before\`에 복사한다(골든 절 ②의 견줌용).

## 설계 결정

### D1 날 표 (20~30일)

앞 셋 = always 손이 맞붙는 셋(`줄기/상대/단`, 골든 9열). 이야기 판의 자리는 그대로 둔다:

- 20일차: `hearing_anselmo` 열쇠가 머리에 선다.
- 22일차: `market_silvio`가 둘째에 놓인다.
- 23일차: `dyers_1`이 둘째에 놓인다.
- 27일차: `dyers_2`가 둘째에 놓인다.
- 22 · 23일차에는 목록의 둘째(거른 목록 기준)가 넷째로 밀린다.

| 날 | 지금 목록 → 새 목록 (바뀐 칸만 굵게) | 지금 앞 셋 → 새 앞 셋 | 까닭 |
|---|---|---|---|
| 20 | `[milliner_hold, bet_head, fbu, legs_only, first_blood, fb_again, sister×3]` → `[`**`bet_legs, porter_splash`**`, fbu, legs_only, first_blood, fb_again, sister×3]` | hearing · milliner_hold · bet_head → **hearing/08/5 · bet_legs/06/6 · porter_splash/02/7** | `bet_head`(17 뒤 3일) · `milliner_hold`(20-30 다섯 번)을 뺀다. 가스파로 자리에 `bet_legs`, 토마소 `porter_splash`(13 뒤 7일). `fbu`는 셋째(거른 목록)로 남아 T406 ③의 상대 03을 지킨다. 앞 셋에는 안 선다. |
| 21 | `[dojo_2, master_sweep, draper×3, pre_mask, bet_head, fbu]` → `[dojo_2, `**`usurer_pawn`**`, draper×3, pre_mask, `**`throw_bet, master_sweep`**`]` | dojo_2 · master_sweep · s1_kept → **dojo_2/06 · usurer_pawn/08/6 · s1_kept/04** (door: s1_kept 대신 pre_mask — 지금과 같음) | `master_sweep`(18 뒤 3일)을 뺀다. 비토리오 `usurer_pawn`은 08이 6단이 되는 첫날이다. 끝 둘은 같은 의뢰인 자리를 바꿔(가스파로 `bet_head` → `throw_bet`, 비토리오 `fbu` → 아고스티노 `master_sweep`) 끌어내기 둘이 이웃하지 않게 한다. |
| 22 | `[guild_hat, usurer_hand, bet_head, feather×2, first_blood×2, legs_only, sister×3]` → 셋째 칸 `bet_head` → **`busker_close`** | guild_hat · silvio · bet_head → **guild_hat/02 · market_silvio/06 · busker_close/04/6** | 클라라의 `feather_cut`이 같은 목록에 있어 `milliner_master`는 못 둔다(T406 ①). 풀비오는 새 의뢰인이다. `proxy_challenge`(9)와 13일 떨어진다. |
| 23 | `[count_toll, draper×3, legs_only, usurer_hand, bet_head, feather×2]` → 다섯째 칸 `legs_only` → **`straw_dojo`** | count_toll · dyers_1 · legs_only → **count_toll/08 · dyers_1/03 · straw_dojo/05/6** | `legs_only`(19 뒤 4일)를 뺀다. `dance_baker`(07)는 `draper_apron`(07)과 함께 거른 목록 앞 셋에 들어 T406 ③에 걸리므로 이 날에는 못 둔다. 네리나는 새 의뢰인이고 `spar`(4)와 19일 떨어진다. |
| 24 | `[fs2, milliner_hold, master_sweep, fbu, dance_shove, first_blood×2, sister×3]` → `[fs2, `**`master_show, milliner_master, usurer_hand`**`, dance_shove, …]` | fs2 · milliner_hold · master_sweep → **fathers_sword_2/07 · master_show/04/6 · milliner_master/05/6** | 가산 ③ 판(완료 기준 ⑦)을 둘 수 있는 날은 여기뿐이다. 클라라의 다른 판이 없고, 첫 피 이웃이 없고, 상대가 겹치지 않는다. 둘째 칸 `master_show`는 아고스티노 자리를 그대로 이어받는다. `fbu`는 `milliner_master`와 첫 피끼리 이웃하므로(T406 ④) 같은 의뢰인의 `usurer_hand`로 바꾼다(앞 셋 밖). |
| 25 | `[carnival_2, bet_head, usurer_hand, legs_only, draper×3, feather×2]` → `[carnival_2, `**`master_sweep`**`, usurer_hand, `**`dance_shove`**`, draper×3, feather×2]` | carnival_2 · bet_head · usurer_hand (door: legs_only) → **carnival_2/11 · master_sweep/02/7 · usurer_hand/06/6** (door도 같음) | `master_sweep`은 18 뒤 7일, `usurer_hand`도 18 뒤 7일이다. 넷째 `legs_only`를 평범한 `dance_shove`로 바꿔 door가 `usurer_hand`를 돌려보내지 않게 한다(`door_declines` — 바로 뒤가 평범함). 그러면 door가 `legs_only`를 25일차에 맞붙지 않는다. |
| 26 | `[hive, milliner_hold, bolt, fbu, bet_head, dance_shove, first_blood×2]` → `[hive, `**`bet_crowd`**`, bolt, fbu, `**`milliner_hold`**`, dance_shove, …]` | hive · milliner_hold · bolt → **hive_pipe/02 · bet_crowd/01/7 · porter_bolt/04** | 클라라와 가스파로 자리를 맞바꿨다. `bolt` 바로 뒤 `fbu`(T638 ②)는 그대로다. |
| 27 | 그대로 | dojo_3 · dyers_2 · sister_hat_topple 그대로 | 고칠 것이 없다. `sister_hat_topple`은 always가 27일차에 처음 맞붙는다(S0을 맡으면 `ines.hat_taken`으로 사라짐). |
| 28 | `[legs_only, bet_head, sister×3, fbu, milliner_hold, master_sweep, draper×3]` → `[legs_only, `**`throw_bet`**`, sister×3, `**`milliner_hold, usurer_hand`**`, master_sweep, draper×3]` | legs_only · bet_head · fbu → **legs_only/02/7 · throw_bet/01/7 · milliner_hold/06/6** (door도 같음) | `legs_only`는 19 뒤 9일이고 20-30에서는 이날 한 번이다. 가스파로 자리 `bet_head` → `throw_bet`(14 뒤 14일). `fbu` 자리에 `milliner_hold`(always 12 뒤 16일, door는 21 `pre_mask` 뒤 7일)를 둔다. 그 뒤에 `usurer_hand`를 둔 것은 평범한 판(8-30 `plain` 14)을 늘리지 않기 위해서다. |
| 29 | `[dance_booth, milliner_hold, fbu, draper×3, bet_head, sister×3]` → 둘째 칸 `milliner_hold` → **`porter_splash`** | dance_booth · milliner_hold · fbu → **dance_booth/08 · porter_splash/02/7 · first_blood_usurer/03/6** | `milliner_hold`는 door가 28일차에 맞붙어 1일 간격이 된다. `porter_splash`는 20일차 뒤 9일이다. `fbu`는 10 뒤 19일로 20-30에서는 이날 한 번이다. |
| 30 | `[fs3, carnival_3, legs_only, draper×3, usurer_hand, feather×2, master_sweep]` → 셋째 칸 `legs_only` → **`dance_baker`** | fs3 · carnival_3 · legs_only → **fathers_sword_3/01 · carnival_3/11 · dance_baker/07/6** | 오르솔라 자리를 이어받는다. `usurer_pawn`(21)과 9일 떨어진다(닮은 짝 이레). |

목록 모양은 그대로 둔다. 날마다 조건 없는 칸의 수, 사본 묶음(`draper` 셋 · `first_blood` 둘 · `feather` 둘 · `sister` 셋)의 자리와 차례, 이야기 판의 자리가 지금과 같다. 그래서 T406 ⑤ · T627(바닥 넷)은 지금과 같은 수다(손셈: 20 4 · 21 5 · 22 4 · 23 5 · 24 4 · 25 4 · 26 6 · 28 6 · 29 5 · 30 4).

손셈으로 확인한 것(시험이 다시 본다):

- T406 ① 의뢰인이 날마다 하나씩이다. 맞바꾼 칸은 대부분 같은 의뢰인 사이고, 새 의뢰인은 풀비오 · 네리나다.
- 연계 머리의 의뢰인(`dojo_2` 오르솔라 · `fathers_sword_2/3` 가스파로 · `carnival` 피포 · `dance_booth` 오르솔라)이 그날 목록에 다시 없다(chain_tests ③).
- T406 ③ 거른 목록 앞 셋의 상대: 20 06·02·03 / 21 06·08·07|04 / 22 02·06·04 / 23 08·07|04·05 / 24 07·04·05 / 25 11·02·06 / 26 02·01·04 / 28 02·01·06 / 29 08·02·03 / 30 01·11·07.
- T406 ④ 이웃한 틀이 겹치지 않는다. 첫 피 · 지정 부위(부위까지) · 견디기 · 끌어내기 · 관중 앞에서 · 무장 해제 · 던지기 · 대련 · 차례를 따로 셌다.
- 앞 셋의 상대가 날마다 서로 다르다. 단, door 21일차의 06 둘(`dojo_2` · `pre_mask`)은 지금도 그렇고 문에 안 걸린다(장의 손님이 아님 — `_same_opponent`).
- 같은 종류 키(`_same_kind_key`)가 겹치지 않는다. `bet_legs`(지정 부위, 평범 아님)와 `legs_only`는 같은 키라 같은 날 앞 셋에 두지 않았다.
- 평범한 판은 하루 하나까지다: 20 hearing · 21 s1_kept · 22 silvio · 23 count_toll · 24 fs2 · 25 usurer_hand · 27 topple · 30 carnival_3, 26 · 28 · 29는 0. 게으른 손 A · B 판도 하루 하나까지다.
- 단: 새 판마다 그 날의 단이 봇이 잰 단과 같다. 06 · 04 · 05 · 07은 15/16일 뒤 6단, 08은 21일부터 6단, 01은 7단이라 봇을 다시 돌리지 않는다(지시 — 잰 단과 같은 판). 상대 02는 20~30일에 7단이지만 02에 서는 판은 단골(`porter_splash` · `master_sweep` · `legs_only`)뿐이라 새 판의 잰 단과 상관없다 — 단골 봇 걸음은 날 파일이 아니라 판 · 상대 파일을 따라가므로 이번에 안 바뀐다.

### D2 빠지는 단골 자리와 까닭

| 판 | 지금 20-30 앞 셋 (always) | 새로 | 까닭 |
|---|---|---|---|
| `bet_head` | 20 · 22 · 25 · 28 | 0 (21 · 23 · 27 · 29의 뒷칸에만) | 17일차 뒤 3~11일. 1-30 `repeated`를 줄이려면 한 번만 서야 한다 — 1~19의 17일차로 끝 |
| `milliner_hold` | 20 · 24 · 26 · 29 | 28 한 번 | door가 21일차에 사본 `pre_mask`로 맞붙어(같은 판으로 묶어 셈) 28일차 앞은 이레가 안 됨 |
| `legs_only` | 23 · 28 · 30 | 28 한 번 | 19일차 뒤 26일차부터. 1-30 일곱 번 → 다섯 번 |
| `master_sweep` | 21 · 24 | 25 한 번 | 18일차 뒤 25일차부터 |
| `usurer_hand` | 25 | 25 그대로 | 18 뒤 7일 |
| `first_blood_usurer` | 28 · 29 | 29 한 번 | 하루 간격(지금 `gap_min` 1의 까닭) |
| `throw_bet` | 0 | 28 한 번 | 14 뒤 14일, `bet_head`가 빠진 가스파로 자리 |
| `porter_splash` | 0 | 20 · 29 | 13 뒤 7일 · 다시 9일. 1~19에 이미 두 번이라 1-30 `repeated`가 안 는다 |

단골 파일은 하나도 안 고친다. 31일 뒤와 꼬리가 같이 쓰기 때문이다. 목록 뒷칸에 남은 단골은 어느 손도 맞붙지 않는다(always는 앞 셋만, door는 돌려보낸 뒤 바로 다음 하나만).

### D3 걷기 값 — 어림과 못 박을 값

어림은 D1 표의 앞 셋으로 센 것이다. **(잰다)**가 붙은 값은 골든 절 ①의 걷기 줄(`walkpin` · `walkrepeat`)로 바꿔 넣는다.

| 열쇠 | 지금 | 어림 | 박을 값 | 성격 |
|---|---|---|---|---|
| `20-30|repeat_max` | 4 | 1 · 2 (`porter_splash`) | **2** | 잣대 문 |
| `20-30|repeated` | 5 | 1 | 1 (잰다) | 래칫 |
| `20-30|gap_min` | 1 | 9 | **7** | 잣대 문(줄면 실패) |
| `20-30|gap_back_min` | 1 | 7 (splash 20↔13 · sweep 25↔18 · usurer_hand 25↔18) | **7** | 잣대 문 |
| `door|20-30|repeat_max` | 5 | 2 (splash · milliner_hold 21사본↔28) | **2** | 잣대 문 |
| `door|20-30|repeated` | 5 | 2 | 2 (잰다) | 래칫 |
| `door|20-30|gap_min` | 1 | 7 | **7** | 잣대 문 |
| `door|20-30|gap_back_min` | 1 | 7 | **7** | 잣대 문 |
| `1-30|repeat_max` | 7 | 5 (legs · usurer_hand · throw_bet) | 5 (잰다, 7 밑이어야) | 래칫 |
| `1-30|repeated` | 10 | 9 (`bet_head` · `milliner_hold`의 반복이 빠지고, `milliner_hold`는 12 · 28로 다시 반복) | 9 (잰다, 10 밑이어야) | 래칫 |
| `1-30|gap_min` | 1 | 1 (legs 15 · 16 — 1~19는 R14e) | 1 | 래칫 |
| `door|1-30|repeat_max` | 9 | 6 (legs 2 · 11 · 15 · 16 · 19 · 28) | 6 (잰다, 9 밑이어야) | 래칫 |
| `door|1-30|repeated` | 10 | 9 | 9 (잰다, 10 밑이어야) | 래칫 |
| `door|1-30|gap_min` | 1 | 1 | 1 | 래칫 |
| `8-30|plain` | 14 | 14 (20-30의 평범한 판 여덟 그대로) | 잰 값 | 래칫 |
| `8-30|fbtp` | 34 | 34 (20-30의 첫 피 · 지정 부위 열일곱 그대로) | 잰 값 | 래칫 |
| `8-30|twin_a` · `twin_b` · `plain2` | 1 · 0 · 0 | 그대로 또는 아래 | 잰 값 | 래칫 |
| `1-7|*` | — | 0줄 | 그대로 | — |

- 잣대 문은 잰 값이 더 좋아도(예: `gap_min` 9) 잣대 값(2 · 7)으로 박는다. 이렇게 하면 R14e · 판 R19 뒤의 손질이 잣대 안에서는 실패하지 않고, 잣대를 넘으면 실패한다. 잰 값은 보고서에 적는다.
- 1-30 래칫 넷(`1-30|repeat_max` · `1-30|repeated` · `door|1-30|repeat_max` · `door|1-30|repeated` — T643 ② · 로드맵 ①이 묻는 열쇠): 잰 값이 R14a 값 밑이면 어림보다 나빠도 잰 값으로 박고 보고한다. R14a 값과 같거나 넘으면 W1 고침 차례로 간다.
- 그 밖의 래칫(20-30 · door 20-30의 `repeated`, 1-30 `gap_min`, `8-30|*`): T643 ②가 묻지 않으니 R14a 값(표의 "지금") 이하면 잰 값으로 박고 보고한다. R14a 값을 넘으면(OVER) W1 고침 차례로 간다. 20-30 `repeated`가 R14a 값과 같으면 목표(새 판으로 반복이 줄어듦)에 못 닿은 것이므로 박되 보고서에 까닭을 적는다.
- `RELAY_FLOORS` · `RELAY_SHARE_MAX` · `PIN_FAIL_WINDOWS`는 0줄이다(완료 기준 ③).
- 바닥 어림:
  - 무장 해제: 3 · 17 · 21 · 26 · 30
  - 관중 앞에서: 9 · 21 · 24 · 26
  - 견디기: 12 · 28 · 30 (door는 21 · 28 · 30)
  - 대련: 4 · 23 외
  - 던지기: 20 · 29 외

### D4 `master_show`의 글과 세라피나 노트 (R14b-3이 넘긴 견줌)

- 세라피나 노트(`docs/story/characters.md` 321~324행)의 겉의 바람은 "맞는 장부", 장점이 곧 약점은 "기록"이다.
- `master_show`의 "장날마다 광장에서 칼 구경을 시키고"는 건너편 의뢰소가 손님을 끄는 장사로 읽을 수 있어, 노트와 맞부딪치지는 않는다. 다만 노트에 없는 낯이다.
- 결정: R14d는 글을 그대로 둔다(범위 — 의뢰 글 0줄). 판 R19 ⑥이 "세라피나가 그 사람답게 읽혔나"를 묻고, 답이 "아니다"면 R14r이 한 줄을 고친다.
- 되돌리기 쉬움(글 한 줄). 결정 5587.

### D5 24일차 — 아고스티노가 한 날에 양쪽

24일차에는 아고스티노가 두 번 나온다: `master_show`에서는 의뢰인(상대 세라피나 04), `milliner_master`에서는 상대(05)다. 시험은 의뢰인 이름만 본다(T406 ①).

가산 ③ 판을 둘 수 있는 날이 24일차뿐이고, 둘째 칸의 다른 후보(D1 까닭 열)는 간격 · 짝 · 의뢰인 규칙에 다 걸린다. 그래서 받아들이고 판 R19 ④에서 묻는다("같은 사람이 아침엔 의뢰인, 낮엔 상대 — 재미 / 어색").

어색하다는 답이면 R14r이 `master_show`를 25일차 둘째로 옮기고 `master_sweep`을 뒤로 민다. 그때 `master_sweep`은 20-30 앞 셋에서 빠진다. 결정 5584에 함께 적는다.

## 작업 목록

구현자(Sonnet)가 할 것은 1~4다. 5 · 6은 메인이 한다. 모든 경로는 `C:\godot\bravi-r02b\` 아래다.

### 1. 날 파일 열 개 — `data/days/day_20.tres` ~ `day_26.tres`, `day_28.tres` ~ `day_30.tres` (`day_27.tres` 안 고침)

- 각 파일의 `commissions = Array[ExtResource("2_commission")]([...])`를 D1 표의 새 목록 차례대로 바꾼다. 줄기와 경로:
  - `variants/`: `bet_legs` · `porter_splash` · `first_blood_usurer` · `legs_only` · `first_blood_again` · `sister_hat` · `sister_hat_topple` · `sister_hat_fair` · `usurer_pawn` · `draper_apron` · `draper_apron_s1_kept` · `draper_apron_s1_failed` · `milliner_hold_pre_mask` · `throw_bet` · `master_sweep` · `guild_hat` · `usurer_hand` · `busker_close` · `feather_cut_again` · `count_toll` · `straw_dojo` · `master_show` · `milliner_master` · `dance_shove` · `hive_pipe` · `bet_crowd` · `porter_bolt` · `milliner_hold` · `dance_booth` · `bet_head` · `dance_baker`
  - 뿌리(`data/commissions/`): `first_blood` · `feather_cut`
  - `chains/`: `dojo_2` · `fathers_sword_2` · `fathers_sword_3` · `carnival_2` · `carnival_3`(`dyers_*`는 날 파일에 없음 — 이야기 줄이 놓는다)
- 쓰이지 않게 된 `[ext_resource]` 줄은 지우고, 새 줄은 그 파일의 기존 id 꼴을 따라 더한다. `load_steps`는 ext 수 + sub 수 + 1로 맞춘다. 경로와 id는 Grep으로 확인한다.
- `base_guests`와 그 밖의 칸은 0줄이다.
- 완료 확인:
  - (구현자) 고친 열 파일의 `commissions` 줄을 Grep으로 뽑아 D1 표와 한 칸씩 견준 표를 보고에 붙인다.
  - (메인) 확인의 차례 ③의 check에서 T406 · T623 · T627 · T633 · T638 OK, `-Tests`로 더한 T637 · T636 · T598 · T588 · T408 OK.

### 2. `tests/story_walk.gd` — `MIX_PINS`(1000~1003행)와 그 위 주석 한 줄

- D3의 "박을 값"에서 굵은 잣대 값(2 · 7)은 그대로 넣는다. **(잰다) 열쇠와 "잰 값" 열쇠는 R14a 값(D3 표의 "지금")을 그대로 둔다** — 어림을 넣으면 always 핀이 OVER일 때 `story_walk_main.gd` 291~293에서 door 걷기 전에 멈춰 door 값을 못 받는다. 메인이 확인의 차례 ①에서 두 손 값을 한 번에 받은 뒤 조인다.
- 주석: `# R14d(5585): 20-30 창(두 손)의 repeat_max 2 · gap_min 7 · gap_back_min 7은 잣대 문 — 잰 값이 더 좋아도 잣대로 둔다(T643 ①).` 993행의 "R14d · R14e가 건다"는 "R14d가 걸었다(5585), 1-30은 R14e"로 줄인다.
- `RELAY_FLOORS` · `RELAY_SHARE_MAX` · `PIN_FAIL_WINDOWS` · `board_meta` · `door_declines`는 0줄이다.
- 완료 확인: `git diff`가 `MIX_PINS`의 네 줄과 주석 둘뿐. check의 걷기 줄에 `walkpin … FAIL`이 없다.

### 3. `tests/twin_alarm_tests.gd` — 새 판 여덟을 "placed"로

- 32 · 34행: `R14B_BOARDS` · `R14C_BOARDS`의 값 여덟을 모두 `"placed"`로 바꾼다. 31 · 33행 주석은 "R14d가 20~30일에 깔았다(5586)"로 고친다.
- `_r14b_day_boards()`(825~835): `_stem_of(board)`가 `R14B_BOARDS` 또는 `R14C_BOARDS`의 열쇠인 판은 빼고 모은다.
  - 까닭 주석 한 줄: `# R14d(5586): 깔린 새 판이 제 자신 · 서로와 견주어 ⑤ · ⑥이 물지 않게 — 견줄 것은 R14b · R14c 때의 1~30일 판.`
  - 반증 a(오르솔라로 바꾼 사본)는 그대로 문다 — `legs_only`가 남아 있음.
- 952 · 1072행 주석의 "R14d가 깔면"은 "R14d가 깔았다"로 고친다.
- 완료 확인: check의 T641 · T642 OK(① 일정에 닿음 = placed, ⑤ · ⑥ · 반증 셋).

### 4. `tests/relay_days_tests.gd` — 새 시험 T643

머리 주석에 T643 한 줄을 더하고, `list()`에 아래 항목을 더한다:

```
{"id": "T643", "name": "R14d 20~30일: 20-30 창 두 손의 잣대 문(둘 · 이레) · 1-30 반복이 R14a 밑 · 새 판 여덟은 20~30일의 한 날에만 · 닮은 짝 이레 · 그 날의 단 = 잰 단 · 반증", "fn": t643_late_relay}
```

상수:

```
const Walk := preload("res://tests/story_walk.gd")
## R14d(5584 · 5586): 새 판 여덟의 날과 봇이 잰 단(1단 = 1).
const R14D_BOARDS := {"bet_legs": [20, 6], "usurer_pawn": [21, 6], "busker_close": [22, 6], "straw_dojo": [23, 6], "master_show": [24, 6], "milliner_master": [24, 6], "bet_crowd": [26, 7], "dance_baker": [30, 6]}
const R14D_PAIRS := [["dance_baker", "usurer_pawn"], ["spar", "straw_dojo"], ["dance_beat", "milliner_master"], ["proxy_challenge", "busker_close"]]
const R14D_PAIR_GAP := 7
## R14a(5568 · 5570)가 박은 1-30 값 — R14d 뒤에는 이보다 작아야 한다(로드맵 R14 완료 기준 ①).
const R14A_PINS := {"1-30|repeat_max": 7, "1-30|repeated": 10, "door|1-30|repeat_max": 9, "door|1-30|repeated": 10}
const R14D_YARD_MAX := 2
const R14D_YARD_GAP := 7
```

도우미(실제 값과 사본을 같은 함수로 본다):

- `_r14d_pin_problems(pins: Dictionary) -> Array[String]`
  - ① `""`와 `"door|"` 앞머리마다 `20-30|repeat_max` ≤ 2, `20-30|gap_min` ≥ 7, `20-30|gap_back_min` ≥ 7이고, 셋 다 열쇠가 있다.
  - ② `R14A_PINS`의 열쇠마다 pins 값 < R14a 값.
- `_r14d_day_problems(days: Array) -> Array[String]` (`days[0]`이 1일차)
  - ③ `R14D_BOARDS`의 줄기마다 `_stem_days(days, 1, stem) == [그 날]`. 1~19일 · 다른 20~30일에는 없다.
  - ④ `R14D_PAIRS`의 쌍마다, 두 줄기의 선 날 가운데 가장 가까운 둘의 차가 ≥ 7. 한쪽이 없으면 묻지 않는다.

`t643_late_relay()`:

- `_r14d_pin_problems(Walk.MIX_PINS)`와 `_r14d_day_problems(_real_days(schedule, 1, 30))`가 비어야 한다.
- ⑤ `R14D_BOARDS`마다 그 판을 load해서 `opponent.tier_for_day(날) + 1 == 잰 단`. `tier_for_day`는 1단이 0이라 +1 한다.
- 반증 넷:
  - (a) `MIX_PINS` 사본에서 `"20-30|repeat_max"`를 3으로 → ① 문다.
  - (b) 사본에서 `"door|1-30|repeated"`를 10으로 → ② 문다.
  - (c) 진짜 30날 목록의 25번째 자리를 22일차 `DayData`로 바꾼 배열 → ③ 문다(`busker_close` [22, 25]).
  - (d) 27번째 자리를 21일차 `DayData`로 바꾼 배열 → ③과 ④를 문다(`usurer_pawn` 27과 `dance_baker` 30의 차 3).
  - T638의 `fake30` 꼴을 따른다.

완료 확인: check의 T643 OK. 반증 넷이 실제로 문다(OK 줄 안의 반증 단언).

### 5. 골든 넷 다시 쓰기와 견줌 (메인 — 아래 "확인의 차례" ①②)

- 완료 확인:
  - `tests/golden/tale_walk_100.txt` · `tale_walk_100_nostory.txt` · `story_walk_100.txt` · `story_walk_500.txt`가 바뀐다.
  - `golden_day_diff.ps1 -MinDay 20`이 넷 모두에서 첫 차이를 20일차 이후로 낸다.
  - 42일 골든 셋(`-Old14` — 15일 뒤가 8~14일의 되풀이라 20~30일 파일을 안 읽음, R13k3 선례)은 check에서 same.

### 6. 문서 (메인, 커밋 C3)

- `docs/DECISIONS.md` 5584~5588:
  - 5584 날 표(D1 · D5)
  - 5585 잣대 문(D3)
  - 5586 T643 · placed
  - 5587 `master_show` 글(D4)
  - 5588 판 R19 물음 · 꼭 볼 날
- `docs/rules/commissions.md`:
  - 166행 "못 닿은 것 — 한 판 30일에 둘까지 · 간격 이레"를 "20-30 창은 닿음(R14d 실패 문, 두 손) · 1-30은 R14e"로 고친다.
  - 170~172행 "R14d가 깐다"를 실제 날(D1 표)로 고친다.
- `docs/BACKLOG.md`:
  - R14b-3 · R14c-3에 "→ 판 R19"를 단다.
  - 새로 R14d-1(D5의 되돌림 길) · R14d-2(위험의 잰 값이 어림과 다른 것이 있으면)를 연다.
- `docs/HANDOFF_BOARDS.md`에 판 R19 절(아래 "판 R19" 초안), `docs/PROGRESS.md` · `docs/HANDOFF.md`(규칙 갈래 문단), 보고서 `docs/reports/R14d-relay-late.md`(D1 표의 잰 앞 셋 · D3의 잰 값 · 골든 첫 차이 날).
- 완료 확인: 커밋 C3에 코드 0줄.

## 확인의 차례 (메인)

① 골든 넷 다시 쓰기(작업 1~4가 끝난 뒤, 메인이 직접):

- 차례: 먼저 `powershell -ExecutionPolicy Bypass -File C:\godot\bravi\tests\wait_turn.ps1 -Name rules -MaxWaitSec 0`을 **백그라운드로** 걸어 "TURN" 알림을 받는다. ①이 끝나면(실패해도) 같은 명령에 `-Release`를 붙여 놓는다. ③의 check는 차례를 스스로 받으니 그 앞에 놓는다.
- 가져오기를 먼저 혼자 끝낸다: 첫 명령 하나만 `-SkipImport` 없이 돌리거나 `--import`를 한 번 돌리고, 그것이 끝난 뒤에만 나머지를 띄운다.
- 그 뒤 넷을 `-SkipImport`로 돌린다(서로 기대지 않는다):
  - `C:\godot\bravi-r02b\tests\run_story_walk.ps1 -Mode base -Days 100 -WriteGolden`
  - `… -Days 100 -NoStory -WriteGolden`
  - `… -Days 100 -Hands always -WriteGolden`
  - `… -Long -Hands always -WriteGolden`
- 돌리는 꼴: 메인이 한 호출 안에서 넷을 나란히 띄우고(각자 로그 파일을 스크래치패드에), 넷을 다 기다린 뒤 종료 코드 넷과 로그를 본다. 시작 전에 여유 메모리를 보고 4GB 밑이면 차례로 돌린다. 까닭: 100일 걷기 하나가 몇 초~십몇 초(2026-12-29 이 컴퓨터에서 넷을 차례로 돌려 모두 OK, 여유 메모리 6.6GB)라 긴 묶음이 아니어서 verifier에 넘기지 않는다.
- `-Hands always -Days 100`의 출력에 always와 door의 `walkpin` · `walkrepeat` · `walkrelay` · `walkslot` 줄이 함께 나온다(`story_walk_main.gd` 286~323 — 골든을 쓴 뒤에 찍힘). 작업 2가 (잰다) 열쇠를 R14a 값으로 두었으니 always 핀이 OVER로 멈추지 않고 두 손 값이 한 번에 나온다. 여기서 D3의 (잰다) 값을 얻는다.
- 잰 값으로 `MIX_PINS`의 (잰다) · "잰 값" 열쇠를 메인이 조인다(그 줄들만 — 차단 없는 작은 고침, 넣는 규칙은 D3 둘째 · 셋째 점). 잣대 넘음이나 D3이 W1로 보내는 값이면 W1의 고침 차례로 간다. 조인 뒤의 확인은 ③의 걷기 줄이 한다.

② 견줌:

- `tests/golden_day_diff.ps1 -Before <스크래치패드>\r14d-golden-before -After tests\golden -MinDay 20`
- 넷 다 첫 차이가 20일차 이후여야 한다. 19일차 이하에서 다르면 멈추고 보고한다(1~19일 0줄인데 갈렸음 — 무엇이 앞날을 읽었는지).
- 골든 `story_walk_100.txt`의 20~30일 9열(앞 셋)을 D1 표의 새 앞 셋과 견준다(`Select-String '^walk,always,(2\d|30),'`).

③ 자동 확인: `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-r02b\tests\check.ps1 -Turn rules -Budget 450 -Tests intent_tests,first_touch_tests,regulars_tests,chain_tests`

- `-Tests`가 붙는 까닭: 역색인이 `day_schedule.tres` → 날 파일을 따라가지 않아(check.ps1 283~300) 날 파일만 바뀌면 이 넷이 자동으로 골라지지 않는다. `-Tests`는 자동 고름에 더해지므로(check.ps1 705~710 "manual additions") 한 번 부르면 된다.
- 전경으로 한 번 돌린다(조각을 함께 돌림). `PARTIAL`이면 같은 명령을 다시 돌린다.
- 메모리가 모자라면 `$env:BRAVI_TURN_SLOTS='1'`을 쓴다.
- 기대:
  - 자동으로 고른 시험 PASS: T406 · T623 · T627 · T633 · T638 · T641 · T642 · T643 · T621 낌새 · T584
  - `-Tests`로 더한 시험 PASS: T637(`intent_tests` — 24일차에 가산 판 `milliner_master`가 새로 듦) · T636(`first_touch_tests`) · T598 · T588(`regulars_tests`) · T408(`chain_tests`). 요약에 이 넷의 파일이 돌았는지(건너뜀 · 캐시 아님) 본다.
  - storygold 42 same
  - storygold 100 · 500 same(①이 다시 씀)
  - UI · 봇 걸음은 영향 목록에 들면 same. 새 판 봇은 단이 같아 다시 안 돌린다.
- check의 걷기 줄로 모자라면(①에서 이미 얻으니 보통 필요 없음) `-Long`을 한 번만 더 돌린다. `-Full -Long`은 R14m에서 한다.

④ 1~19일 0줄: `git diff --stat <바탕> -- data/days/day_0?.tres data/days/day_1?.tres data/day_schedule.tres`가 비고, `git diff --stat <바탕> -- data/days`가 열 파일뿐이다.

고침 차례(W1~W3)는 한 바퀴에 그 날 안의 자리 맞바꿈만 한다. 세 바퀴를 넘으면 멈추고 사용자에게 넘긴다.

## 완료 기준 (로드맵 6절 R14d ①~⑦)

| 기준 | 확인 |
|---|---|
| ① 새로 깐 판마다 두 손 20-30 창에서 둘까지 · `gap_back_min` ≥ 7은 실패 문, 1-30 `repeat_max` · `repeated`는 R14a 값 밑, 26일차 `porter_bolt` → `first_blood_usurer`는 그대로 | `MIX_PINS` 잣대(D3) + T584 걷기 문 + T643 ① ② + T638 ② |
| ② 목표 2 그대로(평범한 판 몫 ≤ 25 · 같은 손 만점 0) | `walkrelay` 두 손의 share 줄, `8-30|twin_*` 래칫, T641 · T642 ② |
| ③ `RELAY_FLOORS` 그대로 | 작업 2의 diff(0줄) · `walkrelay`의 floor 줄 OK |
| ④ 1~19일 날 파일 0줄 | 확인의 차례 ④ |
| ⑤ T638 · T637 · T636 · T623 · T627 그대로(E10) | 그 함수들 0줄(relay_days_tests.gd는 T643을 더하기만), 확인의 차례 ③의 check(`-Tests`로 더한 `intent_tests` · `first_touch_tests` 포함) PASS |
| ⑥ 걷기 골든 다시 씀 · 까닭은 커밋에 | 작업 5 + 커밋 C2의 까닭 줄 |
| ⑦ 가산 ③ 판과 R14b ⑤ 단골 의뢰인 판이 always 앞 셋에 서고 판 R19의 꼭 볼 날 | `milliner_master` 24 · `bet_legs` 20 · `master_show` 24 · `dance_baker` 30. 아래 꼭 볼 날 |

## 커밋

새 가지 `R14d-relay-late`에 셋으로 나눈다:

- C1 계획
- C2 데이터 + 시험 + 골든. 까닭 줄: "R14d: 20~30일(27 빼고) 목록 — 새 판 여덟을 always 앞 셋에, 20-30 두 손 둘까지 · 이레(잣대 문 5585). 20일 뒤 골든 차이는 앞 셋 · 보수 · 평판에서 번짐(1~19 · 31일 뒤 날 파일 0줄)"
- C3 문서

`main`은 그대로 두고 push하지 않는다.

## 판 R19 (초안 — 메인이 HANDOFF_BOARDS에)

- 길(약 1시간): 연습 화면의 새 판 여덟(이미 섬) 위에, 진짜 날을 `tools/play-story-ch1.ps1 -Day 20 | 25 | 30`으로 연다(골든을 다시 쓴 뒤라야 새 목록의 아침이다).
- 꼭 볼 날:
  - **24일차**(`-Day 20`에서 놀아 감): `milliner_master` 가산 ③ · `master_show` · D5. 완료 기준 ⑦
  - **26일차**(`-Day 25`): `bet_crowd`
  - **30일차**(`-Day 30`): `dance_baker`
- 되면 볼 날: 20 `bet_legs` · 21 `usurer_pawn` · 22 `busker_close` · 23 `straw_dojo`(모두 `-Day 20`에서).
- 차례: 판 R18과 한자리에서 한다(로드맵 7절). 첫 고름 창에는 R18의 꼭 물을 것 + R19 ① · ②를 둔다.
- 물음:
  1. 20~30일에 같은 의뢰 · 같은 손님이 잦았나 — 괜찮다 / 아직 잦다 / 이제 낯설어 단골 맛이 없다. 20~30일만 묻는다. 19일까지의 잦음과 20일의 이음매는 R18 · R14e 몫이다.
  2. 새 의뢰들이 서로 다른 싸움이었나 — 같은 손으로 되는 판이 있었다면 어느 것(특히 `dance_baker` · `usurer_pawn`(9일 간격), `straw_dojo` · `spar`, `busker_close` · `proxy_challenge`)
  3. 24일차 큰 칼질 뒤 가산이 진짜 하루에서도 손을 바꿨나. 기다리다 종이 빠듯했나(봇 96.9초 · 시간 초과 9/60 — R14b-3)
  4. 같은 손님이 다른 부탁 — 반가웠다 / 같은 사람인 줄 몰랐다 / 어색했다. 가스파로 20 · 26 · 28, 클라라 24 · 28, 비토리오 21 · 25 · 29, 오르솔라 30, 아고스티노 24 — 24일차의 의뢰인이자 상대(D5) 포함. 더해 묻는다: 아고스티노가 24 · 25일차 이틀에 세 번(24 `master_show` 의뢰인 · `milliner_master` 상대, 25 `master_sweep` 의뢰인) 나온 것, 세라피나를 21 · 22 · 24 · 26일차에 상대한 것이 어색했나. 어색하다면 R14r에서 다룬다.
  5. `master_show`의 아는 손이 사람 손에도 빠듯했나(봇 26/60 짐), `bet_crowd`의 세 번 막아 부른 큰 베기 받아냄이 재주로 읽혔나, `straw_dojo`의 찌르기 없는 대련이 `spar`와 달랐나, `busker_close` 코앞에서 끝내기가 세라피나의 파고듦과 부딪혔나, `usurer_pawn`이 `lace_4`와 해 본 판처럼 읽히지 않았나(R14c-3)
  6. `master_show`의 세라피나가 그 사람답게 읽혔나(D4)
- 답이 가는 곳:
  - R14r: 값 · 자리 · 글
  - ④가 "몰랐다"면 다음 묶음
  - ①이 "단골 맛이 없다"면 R14e 앞에서 `bet_head` · `milliner_hold`의 20-30 자리를 하나씩 되살릴지 묻는다(잣대 안에서)

## 스토리 갈래에 알릴 것 (메인이 HANDOFF 스토리 알림 블록에)

"R14d가 1~30일 앞 셋의 단골 자리를 새 판으로 바꿨다(단골 파일은 그대로 — 31일 뒤와 꼬리가 같이 쓴다).

① 날 파일 `day_20`~`day_26` · `day_28`~`day_30` 목록을 이쪽 것으로 받는다(그쪽 나무의 같은 파일은 R13i 앞의 옛 목록). `day_schedule.tres` · 31일 뒤 자리 · `LATE_SLOTS_HASH`는 0줄이다.

② 새 판 여덟(`variants/milliner_master` · `dance_baker` · `master_show` · `bet_legs` · `usurer_pawn` · `bet_crowd` · `straw_dojo` · `busker_close`)이 20~30일에 하나씩 선다. 밀짚 장수는 「네리나」다(5583 — 그쪽 상대 19 「젬마」는 그대로).

③ 걷기 문: 20-30 창은 두 손 모두 한 판 둘까지 · 이레 간격이 실패 문이다(`MIX_PINS` 5585). 그쪽이 20~30일 목록에 판을 더하면 문다.

④ 새 시험 T643(`relay_days_tests.gd`). T641 · T642는 "placed"다.

⑤ 합칠 때 `story_tables.gd` `PAIRED`에 `dance_baker` · `giovanna_inlaw`(5575)를 더한다. 합친 뒤 걷기 골든 넷 `-WriteGolden` · `run_event_digest.ps1 -Write`를 한 번 하고, `MIX_PINS`의 래칫 열쇠는 합친 나무 값으로 다시 잰다(잣대 열쇠 2 · 7은 그대로)."

## 위험과 되돌리기

- **W1 door의 돌려보내기가 어림과 다름**: 25일차는 `usurer_hand` 뒤가 평범한 `dance_shove`라 돌려보내지 않는다는 어림이고, 21 · 28일차는 `pre_mask` · `milliner_hold`를 맞붙는다는 어림이다. `door_declines`의 `reachable`이 바로 다음 칸이 아니면 door가 다른 판을 맞붙어 door 20-30 잣대에 걸릴 수 있다.
  - 고침: 그 날 안에서 넷째 칸을 바꾼다(평범한 판 ↔ 평범하지 않은 판). 넷째가 door에 맞붙어도 간격이 이레 넘는 판(`fbu` 25 · `throw_bet` 25 등)을 고른다. 한 바퀴에 한 날만 고친다.
- **W2 걷기 밖 플래그 묶음**: T406은 걷기가 안 가는 플래그 묶음(예: `draper_silk`를 안 맡아 `draper_apron` 07이 서는 손)도 본다. D1의 손셈은 그 묶음까지 셌지만, 어긋나면 T406이 날 · 플래그를 짚는다.
  - 고침: 그 날의 셋째 · 넷째 칸 맞바꿈. 23일차가 가장 빠듯하다(07 · 04 자리).
- **W3 T621 낌새**: 1~30일 목록에 처음 드는 여덟의 `door_hint`는 R14b · R14c에서 길이 · 끝맺음만 쟀고 금지 낱말은 안 쟀다.
  - 걸리면 글 고침이 범위 밖이므로 멈추고, 메인이 짚은 한 파일의 작은 고침(사용자 2026-12-11 예외)으로 할지 보고한다.
- **W4 판 R18의 답이 뒤집음**(로드맵 W4): 판 R18이 "단골이 더 자주"를 바라면 R14d가 거꾸로 간다.
  - 되돌리기: C2를 되돌리면 날 파일 · 핀 · T643 · placed가 한꺼번에 R14c 끝으로 돌아간다(골든도 C2 안에 있다).
- **W5 단골 맛이 옅어짐(로드맵 W8 · W9)**: `bet_head` · `milliner_hold`가 20-30 앞 셋에서 거의 사라지고, 1~19는 아직 잦다. 이음매는 R14e 몫이다. 판 R19 ①이 거른다.
- **W6 24일차 아고스티노 양쪽(D5)**: 판 R19 ④가 거른다. 되돌림 길은 D5에 적었다.
- **W7 뼈대 나무가 같은 파일을 고침**: 작업 0의 3에서 그쪽이 20~30일 날 파일이나 여덟 판을 고쳤으면 R14d는 그대로 하고, 합칠 때 이쪽 목록을 받으라고 알린다(알릴 것 ①).
- **W8 31일 뒤 골든 번짐**: 20~30일 보수 · 팁 · 평판이 달라져 별 · 손님 수 · 가게가 31일 뒤에 갈릴 수 있다. 날 파일 0줄이라 차이는 돈 · 평판 열에서 시작해야 한다.
  - 31일 뒤 앞 셋(9열)이 다르면 그 첫 날을 보고서에 적는다. 장의 문이 늦어지거나 빨라졌으면 멈추고 보고한다(뼈대 일정에 닿음).
- **W9 UI · 42일 골든**: 기대는 same이다. DIFF면 무엇이 20~30일 목록을 읽는지 보고하고 멈춘다.

## 사용자 결정 필요

없다 — 묶음 규칙대로 메인이 대신 고른다. 다만:

- R14d가 끝나면 **판 R19가 열린다**(로드맵 차례: R14d → 판 R19 → R14e → R14m). 판 R18 · R19는 사용자가 해 보면 그때 묻는다(대신 안 고름).
- D4(`master_show` 글 그대로) · D5(24일차 아고스티노 양쪽)는 메인이 대신 골랐다. 판 R19 ④ · ⑥의 답에 따라 R14r에서 바뀐다.

## 검토 대응 기록

- 1회차(v1.0): design APPROVE / tech REVISE T1~T3.
  - T1 → 확인의 차례 ③(명령에 `-Tests` 넷, 기대 두 줄) · 작업 1 완료 확인 · 완료 기준 ⑤. `-Tests`는 더해지는 인자라 한 번 부름(check.ps1 705~710).
  - T2 → D3 둘째 · 셋째 점(1-30 넷은 "밑이면 잰 값, 같거나 넘으면 W1", 그 밖의 래칫은 "이하면 잰 값, 넘으면 W1").
  - T3 → 확인의 차례 ①(차례표 · 가져오기 먼저 · 한 호출 나란히 / 4GB 밑이면 차례로 · `-Release` · 까닭).
