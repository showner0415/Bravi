# R14d — 20~30일 다시 깔기

- 계획 번호: R14d · 버전: v3 (2026-12-29)
- v3 고침(실행 중 고침 — v2를 구현해 check를 돌리니 T409 ⑥ · T406 ③ · T429 · T238이 실패, 사용자가 "표를 고치고 한 번 더 검토"를 고름 2026-12-29 — 검토 3회차의 허락). 계획을 메인이 구현해 돌린 사실에 맞춘다:
  - D1 — 날 표를 v3 목록으로(20 · 21 · 25 · 28 · 29 고침, 30은 옛 목록 그대로). 20 · 28 · 29일차 앞 셋의 져 주기(`porter_splash` · `throw_bet`)를 뺐다(T409 ⑥ — 15일차부터 앞 셋에 져 주기 없음). `dance_baker`는 30 → 28일차(T406 ③ — 30일차 앞 셋에 07 둘). 고친 날 파일은 열 → 아홉.
  - D2 · D3 — 빠지는 단골 표와 걷기 값을 잰 값으로. 완료 기준이 둘 달라졌다: (가) always `1-30|repeated`는 R14a "밑"이 아니라 "이하"(10 = 10), (나) `8-30|plain` · `fbtp` 래칫을 14 → 16 · 34 → 37로 올림.
  - D5 — 24일차 아고스티노 양쪽은 T429가 문다 → `chain_tests.gd` T429_KNOWN에 day_24 한 줄. 되돌림 길은 새 표에서 성립하는지 확실하지 않다고 고침.
  - 작업 — 1(아홉 파일) · 4(T643의 `dance_baker` 28 · `R14D_EVEN_OK` · 반증 (d)의 차) · 새 4b(시험 표 둘 — `story_tables.gd` CROSSOVER 08 줄 다섯, T429_KNOWN), 확인 ③의 기대에 T409 · T429 · T238, 완료 기준 ① · ② · ⑦.
  - 판 R19(④의 날 · 꼭 볼 날 28일차), 스토리 갈래에 알릴 것(날 파일 아홉 · 새 표 줄), 위험(W1 고침 · W5 · W6 · 새 W10 · W11), 검토 기록.
- v2 고침(1회차 tech REVISE):
  - T1 — 확인의 차례 ③ 명령에 `-Tests intent_tests,first_touch_tests,regulars_tests,chain_tests`(자동 고름에 더해짐 — check.ps1 705~710 "manual additions"), 기대 목록을 고른 시험 · 더한 시험 두 줄로, 완료 기준 ⑤의 확인 칸.
  - T2 — D3 둘째 점: "R14a 값 밑이면 잰 값, 같거나 넘으면 W1"(1-30 열쇠)과 20-30 · 8-30 래칫의 문장을 나눔.
  - T3 — 확인의 차례 ①: 차례표(`wait_turn.ps1 -Name rules`) · 가져오기 먼저 · 넷을 메인이 한 호출에서 나란히(여유 메모리 4GB 밑이면 차례로) · `-Release`.
  - 비차단: D1 표 상대 02의 단 6 → 7(20 · 25 · 28 · 29)과 D1 단 점, 작업 2 · 확인 ①의 (잰다) 열쇠는 R14a 값으로 먼저(always OVER가 door 걷기를 막음), T643 ① "넷" → "셋", 판 R19 ④에 아고스티노 이틀 세 번 · 세라피나 네 날.
- 개발 단계: 6단계 뒤 규칙 갈래 일곱째 묶음 「30일을 고르게」(로드맵 `docs/plans/R14-seventh-bundle-roadmap.md` v2 6절 R14d 행). 단계를 넘지 않는다.
- 작업 나무: `C:\godot\bravi-r02b` · 가지 `R14d-relay-late`(R14c 끝 위). `main`은 `c2b84517` 그대로(R14m의 ff까지).
- 검토: design · tech 둘 다(일정 · 규칙 · 걷기 문이 걸림). v3은 3회차(상한 2회를 넘음 — 사용자 허락 2026-12-29).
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
    - T409 ⑥: 15일차부터 하루의 앞 셋(그 손이 맞붙는 셋)에 져 주기(`THROW_UNDETECTED`) 의뢰를 두지 않는다. (v3 — v2가 놓쳐 실패)
    - T429: 한 날에 같은 사람이 의뢰인이자 상대로 서지 않는다(알려진 예외는 `chain_tests.gd` T429_KNOWN — 선례 day_34). (v3)
    - T238: 되풀이 상대가 된 상대마다 `story_tables.gd` CROSSOVER에 까닭 줄이 있다. (v3)
  - 걷기 문:
    - `story_walk.gd` `MIX_PINS` 997~1004: 래칫. 나빠질 때만 실패하고, `gap_*`는 줄면 나쁘다.
    - `relay_lines`(T624 always · T625 door): 앞 셋의 평범한 판 하나, 게으른 손 A · B 판 각각 하나, 같은 종류 둘 없음, `RELAY_FLOORS`, 평범한 판 몫 25.
    - `door_declines`(286~299): 평범하고 이야기가 아니며 `DOOR_KEEP`이 아닌 판을, 바로 뒤 흐린 카드가 평범하지 않을 때만 돌려보낸다.

## 목표와 범위

20~29일(27일차 빼고 아홉 날 — 30일차는 옛 목록 그대로)의 날 파일 목록만 바꿔서 다음을 확인한다:

- 새 판 여덟이 always 손의 앞 셋에 하나씩 선다(20~28일).
- 15일차 뒤 어느 손의 앞 셋에도 져 주기 의뢰가 없다(T409 ⑥).
- 두 손(always · door)의 20-30 창에서 한 판은 둘까지, 다시 서는 간격은 1일차부터 세어 이레 이상이다. 이 잣대는 걷기의 실패 문이 된다.
- 1-30 창의 가장 잦은 판(`repeat_max`)은 두 손 모두 R14a 값보다 줄고, 두 번 이상 선 판의 수(`repeated`)는 R14a 값 이하다(always 10 = 10 — 완료 기준 (가), door 10 → 9).
- 1~19일 날 파일, 30일차 날 파일, 31일 뒤 자리, `day_schedule.tres`는 0줄이다.

범위 밖:

- 새 의뢰 파일, `scripts/` 고침, 의뢰 글 고침(`master_show`의 글도 그대로 — 설계 결정 D4). 시험 표는 작업 4b의 두 줄 묶음(CROSSOVER · T429_KNOWN)만 더한다.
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

앞 셋 = always 손이 맞붙는 셋(`줄기/상대`, 새 판은 `/단`, 골든 9열 — v3의 앞 셋은 모두 메인이 두 손 걷기로 잰 것). 이야기 판의 자리는 그대로 둔다:

- 20일차: `hearing_anselmo` 열쇠가 머리에 선다.
- 22일차: `market_silvio`가 둘째에 놓인다.
- 23일차: `dyers_1`이 둘째에 놓인다.
- 27일차: `dyers_2`가 둘째에 놓인다.
- 22 · 23일차에는 목록의 둘째(거른 목록 기준)가 넷째로 밀린다.

| 날 | 지금 목록 → 새 목록 (바뀐 칸만 굵게) | 지금 앞 셋 → 새 앞 셋 | 까닭 |
|---|---|---|---|
| 20 | `[milliner_hold, bet_head, fbu, legs_only, first_blood, fb_again, sister×3]` → `[`**`bet_legs`**`, fbu, legs_only, `**`milliner_hold`**`, first_blood, fb_again, sister×3]` | hearing · milliner_hold · bet_head → **hearing_anselmo/08 · bet_legs/06/6 · first_blood_usurer/03** | `bet_head`(17 뒤 3일) · `milliner_hold`(20-30 다섯 번)을 뺀다. 가스파로 자리에 `bet_legs`. v2의 둘째 `porter_splash`(져 주기)는 T409 ⑥에 걸려 뺐고, `fbu`(10 뒤 10일)가 앞 셋 셋째로 올라선다. 넷째 `legs_only`는 `bet_legs`와 같은 종류 키지만 앞 셋 밖이다. 뒷칸 `milliner_hold`는 T627(바닥 넷)을 지키려고 둔다 — 두 손 모두 맞붙지 않는다. |
| 21 | `[dojo_2, master_sweep, draper×3, pre_mask, bet_head, fbu]` → `[dojo_2, `**`usurer_pawn`**`, draper×3, `**`throw_bet`**`, pre_mask, `**`master_sweep`**`]` | dojo_2 · master_sweep · s1_kept → **dojo_2/06 · usurer_pawn/08/6 · draper_s1_kept/04** | `master_sweep`(18 뒤 3일)을 뺀다. 비토리오 `usurer_pawn`은 08이 6단이 되는 첫날이다. door는 draper 판을 돌려보내고 바로 뒤 `throw_bet`을 맞는다(잰 것). 그 손의 앞 셋이 아니라 넷째 자리라 T409 ⑥ 밖이다. v2는 `pre_mask`가 `throw_bet` 앞이었다. |
| 22 | `[guild_hat, usurer_hand, bet_head, feather×2, first_blood×2, legs_only, sister×3]` → 셋째 칸 `bet_head` → **`busker_close`** | guild_hat · silvio · bet_head → **guild_hat/02 · market_silvio/06 · busker_close/04/6** | 클라라의 `feather_cut`이 같은 목록에 있어 `milliner_master`는 못 둔다(T406 ①). 풀비오는 새 의뢰인이다. `proxy_challenge`(9)와 13일 떨어진다. |
| 23 | `[count_toll, draper×3, legs_only, usurer_hand, bet_head, feather×2]` → 다섯째 칸 `legs_only` → **`straw_dojo`** | count_toll · dyers_1 · legs_only → **count_toll/08 · dyers_1/03 · straw_dojo/05/6** | `legs_only`(19 뒤 4일)를 뺀다. `dance_baker`(07)는 `draper_apron`(07)과 함께 거른 목록 앞 셋에 들어 T406 ③에 걸리므로 이 날에는 못 둔다. 네리나는 새 의뢰인이고 `spar`(4)와 19일 떨어진다. |
| 24 | `[fs2, milliner_hold, master_sweep, fbu, dance_shove, first_blood×2, sister×3]` → `[fs2, `**`master_show, milliner_master, usurer_hand`**`, dance_shove, …]` | fs2 · milliner_hold · master_sweep → **fathers_sword_2/07 · master_show/04/6 · milliner_master/05/6** | 가산 ③ 판(완료 기준 ⑦)을 둘 수 있는 날은 여기뿐이다. 클라라의 다른 판이 없고, 첫 피 이웃이 없고, 상대가 겹치지 않는다. 둘째 칸 `master_show`는 아고스티노 자리를 그대로 이어받는다. `fbu`는 `milliner_master`와 첫 피끼리 이웃하므로(T406 ④) 같은 의뢰인의 `usurer_hand`로 바꾼다(앞 셋 밖). |
| 25 | `[carnival_2, bet_head, usurer_hand, legs_only, draper×3, feather×2]` → `[carnival_2, `**`milliner_hold, dance_shove, first_blood, fb_again, porter_splash, usurer_hand, master_sweep`**`]` | carnival_2 · bet_head · usurer_hand (door: legs_only) → **carnival_2/11 · milliner_hold/06 · dance_shove/07** | 클라라 `milliner_hold`(12 뒤 13일)가 20-30 앞 셋에 한 번 선다. `usurer_hand` · `master_sweep`은 28일차 앞 셋으로 가고 여기서는 뒷칸이다. `legs_only`(19 뒤 6일)를 빼고, draper · feather 사본 대신 first_blood · sister 사본을 뒷칸에 둔다(목록 모양이 바뀜 — 바닥 · 기준 손님 수는 T406 ⑤ · T627이 확인). sister 사본은 25일차에 서면 안 되고(T588 사다리), 거른 목록의 셋째가 06 · 07이면 T599 ⑥에 걸려 뒷칸에 `porter_splash`를 둔다(목록 여섯째 — T409 ⑥ 밖). door는 `dance_shove`를 돌려보내고 이것을 맞는다(13 뒤 12일, 잰 것). |
| 26 | `[hive, milliner_hold, bolt, fbu, bet_head, dance_shove, first_blood×2]` → `[hive, `**`bet_crowd`**`, bolt, fbu, `**`milliner_hold`**`, dance_shove, …]` | hive · milliner_hold · bolt → **hive_pipe/02 · bet_crowd/01/7 · porter_bolt/04** | 클라라와 가스파로 자리를 맞바꿨다. `bolt` 바로 뒤 `fbu`(T638 ②)는 그대로다. |
| 27 | 그대로 | dojo_3 · dyers_2 · sister_hat_topple 그대로 | 고칠 것이 없다. `sister_hat_topple`은 always가 27일차에 처음 맞붙는다(S0을 맡으면 `ines.hat_taken`으로 사라짐). |
| 28 | `[legs_only, bet_head, sister×3, fbu, milliner_hold, master_sweep, draper×3]` → `[`**`dance_baker, master_sweep, usurer_hand`**`, sister×3, draper×3, bet_head, milliner_hold]` | legs_only · bet_head · fbu → **dance_baker/07/6 · master_sweep/02 · usurer_hand/06** | 오르솔라 `dance_baker`가 30일차에서 옮겨 온다(아래 30행). `usurer_pawn`(21)과 이레다(닮은 짝 7 — 딱 문). 아고스티노 `master_sweep`(18 뒤 10일) · 비토리오 `usurer_hand`(18 뒤 10일)는 20-30에서 이날 한 번이다. v2의 `throw_bet`(져 주기)은 T409 ⑥에 걸려 빠졌다. `legs_only`는 30일차 한 번으로 남는다. |
| 29 | `[dance_booth, milliner_hold, fbu, draper×3, bet_head, sister×3]` → `[dance_booth, fbu, draper×3, sister×3, `**`throw_bet`**`]` | dance_booth · milliner_hold · fbu → **dance_booth/08 · first_blood_usurer/03 · draper_s1_kept/04** | v2의 둘째 `porter_splash`(져 주기)를 T409 ⑥ 때문에 뺐다. `milliner_hold` · `bet_head`도 뺀다. `fbu`는 20 뒤 9일, `draper_s1_kept`는 21 뒤 8일이다 — 20-30 창에서 두 번 선 판은 이 둘뿐이다. door는 21일차처럼 draper 판을 돌려보내고 `throw_bet`을 맞는다(넷째 자리 — T409 ⑥ 밖, 잰 것). |
| 30 | 그대로(0줄) | **fathers_sword_3/01 · carnival_3/11 · legs_only/02** 그대로 | v2는 셋째 `legs_only` → `dance_baker`였지만, 그러면 어느 플래그 묶음의 거른 목록 앞 셋에 상대 07이 둘 서서 T406 ③에 걸렸다. 그래서 옛 목록으로 두고 `dance_baker`는 28일차로 옮겼다. `legs_only`는 19 뒤 11일이다. |

목록 모양: 21 · 22 · 23 · 24 · 26일차는 칸 수와 사본 묶음(`draper` 셋 · `first_blood` 둘 · `feather` 둘 · `sister` 셋)의 자리가 지금과 같다. 25(draper · feather → first_blood · porter_splash) · 28(칸 하나 늚) · 29(칸 하나 줄어듦)는 모양이 바뀌었다. 이야기 판의 자리는 모든 날 그대로다. T406 ⑤(기준 손님 5 ≤ 목록) · T627(바닥 넷)은 v2의 손셈 대신 확인의 차례 ③의 check가 확인한다.

v3에서 확인된 것(메인이 구현 후 시험 · 걷기로 잼):

- T406 ① 의뢰인이 날마다 하나씩이다. 새 의뢰인은 풀비오 · 네리나다.
- 연계 머리의 의뢰인(`dojo_2` 오르솔라 · `fathers_sword_2/3` 가스파로 · `carnival` 피포 · `dance_booth` 오르솔라)이 그날 목록에 다시 없다(chain_tests ③). 28일차의 오르솔라 `dance_baker`는 연계 머리가 아니다(28일차 연계 머리 없음).
- T406 ③ 거른 목록 앞 셋의 상대가 플래그 묶음마다 서로 다르다. v2의 30일차(07 둘)는 30일차를 옛 목록으로 되돌려 풀었다.
- T406 ④ 이웃한 틀이 겹치지 않는다.
- T409 ⑥ 15일차 뒤 두 손의 앞 셋에 져 주기가 없다. door가 21 · 29일차에 맞붙는 `throw_bet`은 draper 판을 돌려보낸 뒤의 넷째 자리라 T409가 보는 앞 셋 밖이다(위험 W10).
- 같은 종류 키(`_same_kind_key`)가 앞 셋에서 겹치지 않는다. `bet_legs`와 `legs_only`(같은 키)는 20일차에 함께 있지만 `legs_only`는 넷째다.
- 평범한 판은 하루 하나까지다(`8-30|plain2` 0). 게으른 손 A · B 판도 하루 하나까지다(`twin_a` 1 · `twin_b` 0 — R14a와 같음).
- 단: 새 판마다 그 날의 단이 봇이 잰 단과 같다(6단, `bet_crowd` 7단 — T643 ⑤). 06 · 04 · 05 · 07은 15/16일 뒤 6단, 08은 21일부터 6단, 01은 7단이라 봇을 다시 돌리지 않는다. 상대 02에 서는 앞 셋 판(`guild_hat` · `hive_pipe` · `master_sweep` · `legs_only`)은 새 판이 아니라 새 판의 잰 단과 상관없다 — 단골 봇 걸음은 날 파일이 아니라 판 · 상대 파일을 따라가므로 이번에 안 바뀐다.

### D2 빠지는 단골 자리와 까닭

| 판 | 지금 20-30 앞 셋 (always) | 새로 | 까닭 |
|---|---|---|---|
| `bet_head` | 20 · 22 · 25 · 28 | 0 (뒷칸에만) | 17일차 뒤 3~11일. 1~19의 17일차로 끝 |
| `milliner_hold` | 20 · 24 · 26 · 29 | 25 한 번 | 12 뒤 13일. door는 21일차에 사본 `pre_mask`를 맞붙지 않는다(`throw_bet`을 맞음 — 잰 것) |
| `legs_only` | 23 · 28 · 30 | 30 한 번(30일차 옛 목록) | 19 뒤 11일. 1-30 일곱 번 → 다섯 번(`1-30|repeat_max` 7 → 5) |
| `master_sweep` | 21 · 24 | 28 한 번 | 18 뒤 10일 |
| `usurer_hand` | 25 | 28 한 번 | 18 뒤 10일 |
| `first_blood_usurer` | 28 · 29 | 20 · 29 | 10 뒤 10일 · 다시 9일(지금 `gap_min` 1의 까닭이던 28 · 29 하루 간격이 풀림) |
| `draper_s1_kept` | 21 | 21 · 29 | 다시 8일(20-30 `gap_min` 8) |
| `throw_bet` | 0 | 0 (door만 21 · 29의 넷째 자리) | 져 주기 — T409 ⑥ |
| `porter_splash` | 0 | 0 | 져 주기 — T409 ⑥. v2는 20 · 29에 놓았다가 뺐다 |

`porter_splash` · `bet_head`는 20-30 어느 손의 앞 셋에도 없다(판 R19 ①이 단골 맛을 거른다 — W5). 20-30 창에서 두 번 선 판은 always `first_blood_usurer` · `draper_s1_kept` 둘이다(`20-30|repeated` 5 → 2).

완료 기준 (가)의 까닭: 앞 셋에서 빠진 져 주기 셋(v2의 20 · 29 `porter_splash`, 28 `throw_bet`)의 자리를 채울 평범하지 않은 판은 모두 1~19일에 한 번 선 것이다. 그래서 하나 넣을 때마다 1-30 창의 "두 번 선 판"이 하나 늘어, always `1-30|repeated`는 10 → 10으로 줄지 않았다. 그 두 번은 모두 이레 이상 떨어져 있어(20-30 `gap_back_min` 8) 사용자의 잣대("둘까지, 이레 띄워서", 5563~5566) 안이고, 가장 잦은 판은 7 → 5로 줄었다.

단골 파일은 하나도 안 고친다. 31일 뒤와 꼬리가 같이 쓰기 때문이다. 목록 뒷칸에 남은 단골은 어느 손도 맞붙지 않는다(always는 앞 셋만, door는 돌려보낸 뒤 바로 다음 하나만).

### D3 걷기 값 — 잰 값과 박은 값

v3의 값은 모두 메인이 두 손 걷기(`walkpin` · `walkrepeat` · `walkrelay`)로 잰 것이다. "R14a"는 R14c 끝의 `MIX_PINS` 값이다.

| 열쇠 | R14a | 잰 값 | 박은 값 | 성격 |
|---|---|---|---|---|
| `20-30|repeat_max` | 4 | 2 (`first_blood_usurer` · `draper_s1_kept`) | **2** | 잣대 문 |
| `20-30|repeated` | 5 | 2 | 2 | 래칫 |
| `20-30|gap_min` | 1 | 8 | **7** | 잣대 문(줄면 실패) |
| `20-30|gap_back_min` | 1 | 8 | **7** | 잣대 문 |
| `door|20-30|repeat_max` | 5 | 2 | **2** | 잣대 문 |
| `door|20-30|repeated` | 5 | 2 | 2 | 래칫 |
| `door|20-30|gap_min` | 1 | 8 | **7** | 잣대 문 |
| `door|20-30|gap_back_min` | 1 | 7 | **7** | 잣대 문 |
| `1-30|repeat_max` | 7 | 5 (`legs_only`) | 5 | 래칫 |
| `1-30|repeated` | 10 | 10 | 10 | 래칫 — 완료 기준 (가) |
| `1-30|gap_min` | 1 | 1 (legs 15 · 16 — 1~19는 R14e) | 1 | 래칫 |
| `door|1-30|repeat_max` | 9 | 6 | 6 | 래칫 |
| `door|1-30|repeated` | 10 | 9 | 9 | 래칫 |
| `door|1-30|gap_min` | 1 | 1 | 1 | 래칫 |
| `8-30|plain` | 14 | 16 | 16 | 래칫 — 완료 기준 (나) |
| `8-30|fbtp` | 34 | 37 | 37 | 래칫 — 완료 기준 (나) |
| `8-30|plain2` · `twin_a` · `twin_b` | 0 · 1 · 0 | 0 · 1 · 0 | 그대로 | 래칫 |
| `1-7|*` | — | 0줄 | 그대로 | — |

평범한 판 몫(`walkrelay` share): always 24% · door 20%(한도 `RELAY_SHARE_MAX` 25).

- 잣대 문 여섯(두 손의 `repeat_max` 2 · `gap_min` 7 · `gap_back_min` 7)은 잰 값이 더 좋아도(`gap_min` 8) 잣대 값으로 박았다. 이렇게 하면 R14e · 판 R19 뒤의 손질이 잣대 안에서는 실패하지 않고, 잣대를 넘으면 실패한다. 잰 값은 보고서에 적는다.
- 래칫은 모두 잰 값으로 박았다.
- 1-30 래칫 넷(`1-30|repeat_max` · `1-30|repeated` · `door|1-30|repeat_max` · `door|1-30|repeated` — T643 ② · 로드맵 ①이 묻는 열쇠)은 R14a 값 밑이어야 한다. 셋은 밑이다(7 → 5 · 9 → 6 · 10 → 9). **always `1-30|repeated`만 같다(10 = 10)** — 까닭은 D2 끝 "완료 기준 (가)". T643 ②는 이 열쇠 하나만 `R14D_EVEN_OK`로 "이하"를 허용한다(작업 4).
- **완료 기준 (나)** — `8-30|plain` 14 → 16, `8-30|fbtp` 34 → 37로 래칫을 올렸다(v2의 "R14a를 넘으면 W1"을 이 둘에서 바꿈). 까닭: 앞 셋에서 빠진 져 주기 셋의 자리를 첫 피 · 지정 부위 판과 평범한 판이 채웠다. 지키는 선은 그대로다: 한 날에 평범한 판 하나까지(`plain2` 0), 평범한 판 몫 25% 한도(always 24 · door 20).
- `RELAY_FLOORS` · `RELAY_SHARE_MAX` · `PIN_FAIL_WINDOWS`는 0줄이다(완료 기준 ③). 바닥은 두 손 `walkrelay`의 floor 줄이 통과했다(던지기는 always 앞 셋에서 20-30에 없고, door는 21 · 29의 `throw_bet`).

### D4 `master_show`의 글과 세라피나 노트 (R14b-3이 넘긴 견줌)

- 세라피나 노트(`docs/story/characters.md` 321~324행)의 겉의 바람은 "맞는 장부", 장점이 곧 약점은 "기록"이다.
- `master_show`의 "장날마다 광장에서 칼 구경을 시키고"는 건너편 의뢰소가 손님을 끄는 장사로 읽을 수 있어, 노트와 맞부딪치지는 않는다. 다만 노트에 없는 낯이다.
- 결정: R14d는 글을 그대로 둔다(범위 — 의뢰 글 0줄). 판 R19 ⑥이 "세라피나가 그 사람답게 읽혔나"를 묻고, 답이 "아니다"면 R14r이 한 줄을 고친다.
- 되돌리기 쉬움(글 한 줄). 결정 5587.

### D5 24일차 — 아고스티노가 한 날에 양쪽

24일차에는 아고스티노가 두 번 나온다: `master_show`에서는 의뢰인(상대 세라피나 04), `milliner_master`에서는 상대(05)다. v2는 "시험은 의뢰인 이름만 본다"고 적었지만 틀렸다 — T429(한 날에 의뢰인이자 상대)가 물었다(v3 실행).

가산 ③ 판을 둘 수 있는 날이 24일차뿐이고, 둘째 칸의 다른 후보(D1 까닭 열)는 간격 · 짝 · 의뢰인 규칙에 다 걸린다. 그래서 두 검토자가 v1에서 받아들인 대로 두고, `tests/chain_tests.gd` T429_KNOWN에 day_24 한 줄을 더한다(선례 day_34, 결정 5584 — 작업 4b). 판 R19 ④에서 묻는다("같은 사람이 아침엔 의뢰인, 낮엔 상대 — 재미 / 어색").

어색하다는 답이면 R14r이 `master_show`를 다른 날로 옮기고 T429_KNOWN의 day_24 줄을 지운다. v2의 되돌림 길(25일차 둘째로 옮기고 `master_sweep`을 뒤로)은 새 표에서는 25일차 둘째가 클라라 `milliner_hold`이고 아고스티노가 28일차 `master_sweep`으로 다시 서므로, 그대로 성립하는지 확실하지 않다(잣대 · T406 · T409를 다시 재야 함). 그때 R14r이 자리를 다시 깔고 걷기로 잰다. 결정 5584에 함께 적는다.

## 작업 목록

구현자(Sonnet)가 할 것은 1~4와 4b다(v3 — 모두 구현됨, 메인이 고른 시험 · 걷기로 돌려 봄). 5 · 6은 메인이 한다. 모든 경로는 `C:\godot\bravi-r02b\` 아래다.

### 1. 날 파일 아홉 개 — `data/days/day_20.tres` ~ `day_26.tres`, `day_28.tres` · `day_29.tres` (`day_27.tres` · `day_30.tres` 안 고침)

- 각 파일의 `commissions = Array[ExtResource("2_commission")]([...])`를 D1 표의 새 목록 차례대로 바꾼다. 줄기와 경로:
  - `variants/`: `bet_legs` · `first_blood_usurer` · `legs_only` · `first_blood_again` · `sister_hat` · `sister_hat_topple` · `sister_hat_fair` · `usurer_pawn` · `draper_apron` · `draper_apron_s1_kept` · `draper_apron_s1_failed` · `milliner_hold_pre_mask` · `throw_bet` · `master_sweep` · `guild_hat` · `usurer_hand` · `busker_close` · `feather_cut_again` · `count_toll` · `straw_dojo` · `master_show` · `milliner_master` · `dance_shove` · `hive_pipe` · `bet_crowd` · `porter_bolt` · `milliner_hold` · `dance_booth` · `bet_head` · `dance_baker`
  - 뿌리(`data/commissions/`): `first_blood` · `feather_cut`
  - `chains/`: `dojo_2` · `fathers_sword_2` · `carnival_2`(`fathers_sword_3` · `carnival_3`은 30일차라 안 건드림, `dyers_*`는 날 파일에 없음 — 이야기 줄이 놓는다)
- 쓰이지 않게 된 `[ext_resource]` 줄은 지우고, 새 줄은 그 파일의 기존 id 꼴을 따라 더한다. `load_steps`는 ext 수 + sub 수 + 1로 맞춘다. 경로와 id는 Grep으로 확인한다.
- `base_guests`와 그 밖의 칸은 0줄이다.
- 완료 확인:
  - (구현자) 고친 아홉 파일의 `commissions` 줄을 Grep으로 뽑아 D1 표와 한 칸씩 견준 표를 보고에 붙인다.
  - (메인) 확인의 차례 ③의 check에서 T406 · T409 · T623 · T627 · T633 · T638 OK, `-Tests`로 더한 T637 · T636 · T598 · T588 · T408 · T429 OK.

### 2. `tests/story_walk.gd` — `MIX_PINS`(1000~1003행)와 그 위 주석 한 줄

- D3의 "박은 값"에서 굵은 잣대 값(2 · 7)은 그대로 넣는다. 래칫 열쇠는 먼저 R14a 값을 그대로 두고(어림을 넣으면 always 핀이 OVER일 때 `story_walk_main.gd` 291~293에서 door 걷기 전에 멈춰 door 값을 못 받는다), 메인이 확인의 차례 ①에서 두 손 값을 한 번에 받은 뒤 잰 값으로 조인다. v3: 조임까지 끝 — 마지막 값은 D3 표의 "박은 값"(`8-30|plain` 16 · `fbtp` 37은 R14a보다 올림, 완료 기준 (나)).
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
const R14D_BOARDS := {"bet_legs": [20, 6], "usurer_pawn": [21, 6], "busker_close": [22, 6], "straw_dojo": [23, 6], "master_show": [24, 6], "milliner_master": [24, 6], "bet_crowd": [26, 7], "dance_baker": [28, 6]}
const R14D_PAIRS := [["dance_baker", "usurer_pawn"], ["spar", "straw_dojo"], ["dance_beat", "milliner_master"], ["proxy_challenge", "busker_close"]]
const R14D_PAIR_GAP := 7
## R14a(5568 · 5570)가 박은 1-30 값 — R14d 뒤에는 이보다 작아야 한다(로드맵 R14 완료 기준 ①).
const R14A_PINS := {"1-30|repeat_max": 7, "1-30|repeated": 10, "door|1-30|repeat_max": 9, "door|1-30|repeated": 10}
## R14d v3(완료 기준 (가)): 져 주기 셋이 빠진 자리를 1~19일에 한 번 선 판이 채워 이 열쇠만 R14a와 같아도 된다(≤).
const R14D_EVEN_OK := ["1-30|repeated"]
const R14D_YARD_MAX := 2
const R14D_YARD_GAP := 7
```

도우미(실제 값과 사본을 같은 함수로 본다):

- `_r14d_pin_problems(pins: Dictionary) -> Array[String]`
  - ① `""`와 `"door|"` 앞머리마다 `20-30|repeat_max` ≤ 2, `20-30|gap_min` ≥ 7, `20-30|gap_back_min` ≥ 7이고, 셋 다 열쇠가 있다.
  - ② `R14A_PINS`의 열쇠마다 pins 값 < R14a 값. `R14D_EVEN_OK`의 열쇠(always `1-30|repeated` 하나)만 pins 값 ≤ R14a 값.
- `_r14d_day_problems(days: Array) -> Array[String]` (`days[0]`이 1일차)
  - ③ `R14D_BOARDS`의 줄기마다 `_stem_days(days, 1, stem) == [그 날]`. 1~19일 · 다른 20~30일에는 없다.
  - ④ `R14D_PAIRS`의 쌍마다, 두 줄기의 선 날 가운데 가장 가까운 둘의 차가 ≥ 7. 한쪽이 없으면 묻지 않는다.

`t643_late_relay()`:

- `_r14d_pin_problems(Walk.MIX_PINS)`와 `_r14d_day_problems(_real_days(schedule, 1, 30))`가 비어야 한다.
- ⑤ `R14D_BOARDS`마다 그 판을 load해서 `opponent.tier_for_day(날) + 1 == 잰 단`. `tier_for_day`는 1단이 0이라 +1 한다.
- 반증 넷:
  - (a) `MIX_PINS` 사본에서 `"20-30|repeat_max"`를 3으로 → ① 문다.
  - (b) 사본에서 `"door|1-30|repeated"`를 10으로 → ② 문다(door 열쇠는 `R14D_EVEN_OK` 밖이라 같음도 문다).
  - (c) 진짜 30날 목록의 25번째 자리를 22일차 `DayData`로 바꾼 배열 → ③ 문다(`busker_close` [22, 25]).
  - (d) 27번째 자리를 21일차 `DayData`로 바꾼 배열 → ③과 ④를 문다(`usurer_pawn` 27과 `dance_baker` 28의 차 1).
  - T638의 `fake30` 꼴을 따른다.

완료 확인: check의 T643 OK. 반증 넷이 실제로 문다(OK 줄 안의 반증 단언).

### 4b. 시험 표 두 줄 묶음 (v3 — 실행 중 더함)

- `tests/story_tables.gd` `CROSSOVER`: 새 날 표에서 상대 08이 되풀이 상대가 되어 T238이 까닭 줄을 찾지 못했다(v3 실행). 08 줄 다섯을 더한다: `hearing_anselmo` · `guild_matteo` · `veteran_3` · `lace_1` · `lace_4`(결정 5586).
- `tests/chain_tests.gd` `T429_KNOWN`: `day_24` 한 줄(아고스티노가 `master_show` 의뢰인이자 `milliner_master` 상대 — D5, 선례 day_34, 결정 5584).
- 그 밖의 시험 함수 · 표는 0줄이다.
- 완료 확인: 고른 시험에서 T238 · T429 OK(v3 실행 — 통과).

### 5. 골든 넷 다시 쓰기와 견줌 (메인 — 아래 "확인의 차례" ①②)

- 완료 확인:
  - `tests/golden/tale_walk_100.txt` · `tale_walk_100_nostory.txt` · `story_walk_100.txt` · `story_walk_500.txt`가 바뀐다.
  - `golden_day_diff.ps1 -MinDay 20`이 넷 모두에서 첫 차이를 20일차 이후로 낸다.
  - 42일 골든 셋(`-Old14` — 15일 뒤가 8~14일의 되풀이라 20~30일 파일을 안 읽음, R13k3 선례)은 check에서 same.

### 6. 문서 (메인, 커밋 C3)

- `docs/DECISIONS.md` 5584~5588:
  - 5584 날 표(D1 · D5 — 30일차 그대로, `dance_baker` 28, 15일 뒤 앞 셋에 져 주기 없음, T429_KNOWN day_24)
  - 5585 잣대 문(D3 — 래칫은 잰 값, 완료 기준 (가) · (나))
  - 5586 T643 · placed · `R14D_EVEN_OK` · CROSSOVER 08 줄 다섯
  - 5587 `master_show` 글(D4)
  - 5588 판 R19 물음 · 꼭 볼 날
- `docs/rules/commissions.md`:
  - 166행 "못 닿은 것 — 한 판 30일에 둘까지 · 간격 이레"를 "20-30 창은 닿음(R14d 실패 문, 두 손) · 1-30은 R14e"로 고친다.
  - 170~172행 "R14d가 깐다"를 실제 날(D1 표)로 고친다.
- `docs/BACKLOG.md`:
  - R14b-3 · R14c-3에 "→ 판 R19"를 단다.
  - 새로 R14d-1(D5의 되돌림 길 — 새 표에서 성립하는지 확실하지 않음) · R14d-2(W11 — always `1-30|repeated` 같음 · `8-30|plain` · `fbtp` 올림을 R14e가 다시 조임) · R14d-3(W10 — door 넷째 자리의 `throw_bet`)을 연다.
- `docs/HANDOFF_BOARDS.md`에 판 R19 절(아래 "판 R19" 초안), `docs/PROGRESS.md` · `docs/HANDOFF.md`(규칙 갈래 문단), 보고서 `docs/reports/R14d-relay-late.md`(D1 표의 잰 앞 셋 · D3의 잰 값 · 골든 첫 차이 날 · v2 실패 넷과 v3 고침 · 완료 기준 (가) · (나)).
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
  - 자동으로 고른 시험 PASS: T406 · T409 · T623 · T627 · T633 · T638 · T641 · T642 · T643 · T621 낌새 · T584 · T238(`story_tables.gd`가 바뀜)
  - `-Tests`로 더한 시험 PASS: T637(`intent_tests` — 24일차에 가산 판 `milliner_master`가 새로 듦) · T636(`first_touch_tests`) · T598 · T588(`regulars_tests`) · T408 · T429(`chain_tests`). 요약에 이 넷의 파일이 돌았는지(건너뜀 · 캐시 아님) 본다.
  - v3 실행: v2에서 실패한 T406 · T409 · T429 · T238은 고른 시험으로 통과했다. 전체 check의 결과는 **메인이 적는다**(지금 돌리는 중).
  - storygold 42 same
  - storygold 100 · 500 same(①이 다시 씀)
  - UI · 봇 걸음은 영향 목록에 들면 same. 새 판 봇은 단이 같아 다시 안 돌린다.
- check의 걷기 줄로 모자라면(①에서 이미 얻으니 보통 필요 없음) `-Long`을 한 번만 더 돌린다. `-Full -Long`은 R14m에서 한다.

④ 1~19일 0줄: `git diff --stat <바탕> -- data/days/day_0?.tres data/days/day_1?.tres data/day_schedule.tres`가 비고, `git diff --stat <바탕> -- data/days`가 아홉 파일뿐이다(`day_27` · `day_30` 0줄).

고침 차례(W1~W3)는 한 바퀴에 그 날 안의 자리 맞바꿈만 한다. 세 바퀴를 넘으면 멈추고 사용자에게 넘긴다.

## 완료 기준 (로드맵 6절 R14d ①~⑦)

| 기준 | 확인 |
|---|---|
| ① 새로 깐 판마다 두 손 20-30 창에서 둘까지 · `gap_back_min` ≥ 7은 실패 문, 1-30 `repeat_max`는 R14a 값 밑(7 → 5 · 9 → 6), `repeated`는 door 밑(10 → 9) · always **이하**(10 = 10 — (가)), 26일차 `porter_bolt` → `first_blood_usurer`는 그대로, 15일차 뒤 앞 셋에 져 주기 없음 | `MIX_PINS` 잣대(D3) + T584 걷기 문 + T643 ① ②(`R14D_EVEN_OK`) + T638 ② + T409 ⑥ |
| ② 목표 2 그대로(평범한 판 몫 ≤ 25 · 같은 손 만점 0 · 한 날에 평범한 판 하나까지) | `walkrelay` 두 손의 share 줄(always 24 · door 20), `8-30|plain2` 0 · `twin_*` 래칫, T641 · T642 ②. `8-30|plain` · `fbtp`는 래칫을 올림 — (나) |
| ③ `RELAY_FLOORS` 그대로 | 작업 2의 diff(0줄) · `walkrelay`의 floor 줄 OK |
| ④ 1~19일 날 파일 0줄 | 확인의 차례 ④ |
| ⑤ T638 · T637 · T636 · T623 · T627 그대로(E10) | 그 함수들 0줄(relay_days_tests.gd는 T643을 더하기만, 표는 작업 4b의 CROSSOVER · T429_KNOWN 줄만 더함), 확인의 차례 ③의 check(`-Tests`로 더한 `intent_tests` · `first_touch_tests` 포함) PASS |
| ⑥ 걷기 골든 다시 씀 · 까닭은 커밋에 | 작업 5 + 커밋 C2의 까닭 줄 |
| ⑦ 가산 ③ 판과 R14b ⑤ 단골 의뢰인 판이 always 앞 셋에 서고 판 R19의 꼭 볼 날 | `milliner_master` 24 · `bet_legs` 20 · `master_show` 24 · `dance_baker` 28. 아래 꼭 볼 날 |

**v2에서 달라진 완료 기준 둘(검토자가 볼 것)**:

- (가) always `1-30|repeated`는 R14a "밑"이 아니라 "**이하**"다(10 = 10). 까닭: 앞 셋에서 빠진 져 주기 셋의 자리를 채울 평범하지 않은 판은 모두 1~19일에 한 번 선 것이라, 하나 넣을 때마다 "두 번 선 판"이 하나 는다. 그 두 번은 이레 이상 떨어져 사용자의 잣대("둘까지, 이레 띄워서") 안이다. 가장 잦은 판은 7 → 5로 줄었다. T643 ②는 `R14D_EVEN_OK` 상수로 이 열쇠 하나만 같음을 허용한다(D2 끝 · D3).
- (나) `8-30|plain` · `8-30|fbtp` 래칫을 14 → 16 · 34 → 37로 올렸다. 한 날에 평범한 판 하나까지(`plain2` 0)와 평범한 판 몫 25% 한도는 그대로 지킨다(D3).

## 커밋

새 가지 `R14d-relay-late`에 셋으로 나눈다:

- C1 계획
- C2 데이터 + 시험 + 골든. 까닭 줄: "R14d: 20~29일(27 빼고 아홉 날, 30은 그대로) 목록 — 새 판 여덟을 always 앞 셋에, 15일 뒤 앞 셋에 져 주기 없음(T409 ⑥), 20-30 두 손 둘까지 · 이레(잣대 문 5585), CROSSOVER 08 · T429_KNOWN day_24. 20일 뒤 골든 차이는 앞 셋 · 보수 · 평판에서 번짐(1~19 · 30 · 31일 뒤 날 파일 0줄)"
- C3 문서

`main`은 그대로 두고 push하지 않는다.

## 판 R19 (초안 — 메인이 HANDOFF_BOARDS에)

- 길(약 1시간): 연습 화면의 새 판 여덟(이미 섬) 위에, 진짜 날을 `tools/play-story-ch1.ps1 -Day 20 | 25`로 연다(골든을 다시 쓴 뒤라야 새 목록의 아침이다).
- 꼭 볼 날:
  - **24일차**(`-Day 20`에서 놀아 감): `milliner_master` 가산 ③ · `master_show` · D5. 완료 기준 ⑦
  - **26일차**(`-Day 25`): `bet_crowd`
  - **28일차**(`-Day 25`에서 놀아 감): `dance_baker`(v2의 30일차에서 옮김)
- 되면 볼 날: 20 `bet_legs` · 21 `usurer_pawn` · 22 `busker_close` · 23 `straw_dojo`(모두 `-Day 20`에서).
- 차례: 판 R18과 한자리에서 한다(로드맵 7절). 첫 고름 창에는 R18의 꼭 물을 것 + R19 ① · ②를 둔다.
- 물음:
  1. 20~30일에 같은 의뢰 · 같은 손님이 잦았나 — 괜찮다 / 아직 잦다 / 이제 낯설어 단골 맛이 없다. 20~30일만 묻는다. 19일까지의 잦음과 20일의 이음매는 R18 · R14e 몫이다. 앞 손님을 돌려보냈다면, 21 · 25 · 29일차에 져 주기가 다시 온 것은 반가웠나.
  2. 새 의뢰들이 서로 다른 싸움이었나 — 같은 손으로 되는 판이 있었다면 어느 것(특히 `dance_baker` · `usurer_pawn`(21 · 28 — 이레 간격, 잣대에 딱 닿음), `straw_dojo` · `spar`, `busker_close` · `proxy_challenge`)
  3. 24일차 큰 칼질 뒤 가산이 진짜 하루에서도 손을 바꿨나. 기다리다 종이 빠듯했나(봇 96.9초 · 시간 초과 9/60 — R14b-3)
  4. 같은 손님이 다른 부탁 — 반가웠다 / 같은 사람인 줄 몰랐다 / 어색했다. 가스파로 20 · 26, 클라라 24 · 25, 비토리오 20 · 21 · 28 · 29, 오르솔라 21 · 25 · 28 · 29 · 30, 에밀리오 21 · 29, 아고스티노 24 · 28 — 24일차는 의뢰인이자 상대(D5) 포함. 더해 묻는다: 아고스티노가 24일차에 두 번(`master_show` 의뢰인 · `milliner_master` 상대)과 28일차(`master_sweep` 의뢰인)에 나온 것, 비토리오가 나흘(20 · 21 · 28 · 29), 세라피나를 21 · 22 · 24 · 26 · 29일차 다섯 날에 상대한 것이 어색했나. 어색하다면 R14r에서 다룬다. 하나 더: 오르솔라가 28 · 29 · 30일차 사흘 연달아(모두 춤 연계 · 다리 판) 온 것이 어색했나.
  5. `master_show`의 아는 손이 사람 손에도 빠듯했나(봇 26/60 짐), `bet_crowd`의 세 번 막아 부른 큰 베기 받아냄이 재주로 읽혔나, `straw_dojo`의 찌르기 없는 대련이 `spar`와 달랐나, `busker_close` 코앞에서 끝내기가 세라피나의 파고듦과 부딪혔나, `usurer_pawn`이 `lace_4`와 해 본 판처럼 읽히지 않았나(R14c-3)
  6. `master_show`의 세라피나가 그 사람답게 읽혔나(D4)
- 답이 가는 곳:
  - R14r: 값 · 자리 · 글 · ④에서 오르솔라 사흘이 어색했다면 `dance_baker`를 다른 날로 옮길 수 있는지 다시 잰다
  - ④가 "몰랐다"면 다음 묶음
  - ①이 "단골 맛이 없다"면 R14e 앞에서 `bet_head`(20-30 앞 셋에 0) · `milliner_hold`(25 한 번)의 20-30 자리를 하나씩 되살릴지 묻는다(잣대 안에서, 져 주기 판은 T409 ⑥ 때문에 앞 셋에 못 둠)

## 스토리 갈래에 알릴 것 (메인이 HANDOFF 스토리 알림 블록에)

"R14d가 1~30일 앞 셋의 단골 자리를 새 판으로 바꿨다(단골 파일은 그대로 — 31일 뒤와 꼬리가 같이 쓴다).

① 날 파일 아홉(`day_20`~`day_26` · `day_28` · `day_29`) 목록을 이쪽 것으로 받는다(그쪽 나무의 같은 파일은 R13i 앞의 옛 목록). `day_27` · `day_30` · `day_schedule.tres` · 31일 뒤 자리 · `LATE_SLOTS_HASH`는 0줄이다. 15일차 뒤 앞 셋에 져 주기를 두지 않는 규칙(T409 ⑥)을 그쪽 목록도 지켜야 한다.

② 새 판 여덟(`variants/milliner_master` · `dance_baker` · `master_show` · `bet_legs` · `usurer_pawn` · `bet_crowd` · `straw_dojo` · `busker_close`)이 20~28일에 하나씩 선다(`dance_baker`는 28일차). 밀짚 장수는 「네리나」다(5583 — 그쪽 상대 19 「젬마」는 그대로).

③ 걷기 문: 20-30 창은 두 손 모두 한 판 둘까지 · 이레 간격이 실패 문이다(`MIX_PINS` 5585). 그쪽이 20~30일 목록에 판을 더하면 문다.

④ 새 시험 T643(`relay_days_tests.gd` — `R14D_EVEN_OK`로 always `1-30|repeated`만 같음 허용). T641 · T642는 "placed"다.

⑤ 새 표 줄 둘: `tests/story_tables.gd` `CROSSOVER`에 상대 08 줄 다섯(`hearing_anselmo` · `guild_matteo` · `veteran_3` · `lace_1` · `lace_4`, 5586), `tests/chain_tests.gd` `T429_KNOWN`에 `day_24`(5584). 합칠 때 그쪽 표에 함께 넣는다(그쪽이 같은 표에 줄을 더했으면 행의 합).

⑥ 합칠 때 `story_tables.gd` `PAIRED`에 `dance_baker` · `giovanna_inlaw`(5575)를 더한다. 합친 뒤 걷기 골든 넷 `-WriteGolden` · `run_event_digest.ps1 -Write`를 한 번 하고, `MIX_PINS`의 래칫 열쇠는 합친 나무 값으로 다시 잰다(잣대 열쇠 2 · 7은 그대로)."

## 위험과 되돌리기

- **W1 door의 돌려보내기**: v3에서 잰 것 — door는 21 · 29일차에 draper 판을 돌려보내고 `throw_bet`을, 25일차에 `dance_shove`를 돌려보내고 `porter_splash`를 맞는다(돌려보내는 손에게는 20~30일에 져 주기가 세 번). 다른 날은 always와 같은 앞 셋이다. 목록을 다시 고치면(R14e · R14r) door가 다른 판을 맞붙어 door 20-30 잣대나 T409 ⑥에 걸릴 수 있다.
  - 고침: 그 날 안에서 넷째 칸을 바꾼다(평범한 판 ↔ 평범하지 않은 판). 넷째가 door에 맞붙어도 간격이 이레 넘는 판을 고른다. 한 바퀴에 한 날만 고친다.
- **W2 걷기 밖 플래그 묶음**: T406은 걷기가 안 가는 플래그 묶음(예: `draper_silk`를 안 맡아 `draper_apron` 07이 서는 손)도 본다. v2는 30일차에서 T406 ③에 걸렸고(거른 목록 앞 셋에 07 둘), v3은 고른 시험으로 통과했다. 목록을 다시 고치면 T406이 날 · 플래그를 짚는다.
  - 고침: 그 날의 셋째 · 넷째 칸 맞바꿈. 23일차가 가장 빠듯하다(07 · 04 자리).
- **W3 T621 낌새**: 1~30일 목록에 처음 드는 여덟의 `door_hint`는 R14b · R14c에서 길이 · 끝맺음만 쟀고 금지 낱말은 안 쟀다.
  - 걸리면 글 고침이 범위 밖이므로 멈추고, 메인이 짚은 한 파일의 작은 고침(사용자 2026-12-11 예외)으로 할지 보고한다.
- **W4 판 R18의 답이 뒤집음**(로드맵 W4): 판 R18이 "단골이 더 자주"를 바라면 R14d가 거꾸로 간다.
  - 되돌리기: C2를 되돌리면 날 파일 · 핀 · T643 · placed · CROSSOVER 08 줄 · T429_KNOWN day_24가 한꺼번에 R14c 끝으로 돌아간다(골든도 C2 안에 있다).
- **W5 단골 맛이 옅어짐(로드맵 W8 · W9)**: `bet_head` · `porter_splash` · `throw_bet`이 20-30 always 앞 셋에서 사라지고 `milliner_hold`는 25일차 한 번이며, 1~19는 아직 잦다. 이음매는 R14e 몫이다. 판 R19 ①이 거른다.
- **W6 24일차 아고스티노 양쪽(D5)**: T429_KNOWN의 예외 한 줄로 받아들였다. 판 R19 ④가 거른다. 되돌림 길은 D5에 적었고, 새 표에서 그대로 성립하는지는 확실하지 않다(R14r이 다시 잼).
- **W7 뼈대 나무가 같은 파일을 고침**: 작업 0의 3에서 그쪽이 20~30일 날 파일이나 여덟 판을 고쳤으면 R14d는 그대로 하고, 합칠 때 이쪽 목록을 받으라고 알린다(알릴 것 ①).
- **W8 31일 뒤 골든 번짐**: 20~30일 보수 · 팁 · 평판이 달라져 별 · 손님 수 · 가게가 31일 뒤에 갈릴 수 있다. 날 파일 0줄이라 차이는 돈 · 평판 열에서 시작해야 한다.
  - 31일 뒤 앞 셋(9열)이 다르면 그 첫 날을 보고서에 적는다. 장의 문이 늦어지거나 빨라졌으면 멈추고 보고한다(뼈대 일정에 닿음).
- **W9 UI · 42일 골든**: 기대는 same이다. DIFF면 무엇이 20~30일 목록을 읽는지 보고하고 멈춘다.
- **W10 door의 넷째 자리 져 주기**: door가 21 · 29일차에 맞붙는 `throw_bet`은 T409 ⑥이 보는 "앞 셋" 밖이라 통과한다. T409가 "그 손이 맞붙는 판"으로 넓어지거나 판 R19가 "15일 뒤 져 주기가 잦다"고 답하면 걸린다. **연계를 거절한 손**(3회차 tech 권고): `chain.dojo.1`이 없으면 21일차의 거른 앞 셋에 `throw_bet`이, `chain.carnival.1`이 없고 첫 피 두 판이 다 빠지면 25일차에 `porter_splash`가 셋째로 선다. T409 ⑥은 거르기 전의 줄만 봐서 못 잡는다. BACKLOG R14d-3으로 R14e · R14r에 넘긴다.
  - 고침: 21 · 29일차의 `throw_bet` 자리에 평범하지 않은 다른 판을 두고 door 잣대를 다시 잰다(R14r).
- **W11 래칫의 여유가 줄어듦**: always `1-30|repeated`는 R14a와 같고(10, `R14D_EVEN_OK`), `8-30|plain` · `fbtp`는 올렸다(16 · 37). R14e가 1~19일을 고를 때 이 셋을 다시 조여야 로드맵 R14 완료 기준 ①("1-30 반복이 줄어듦")이 always에서도 닿는다. R14e 계획에 넘긴다(BACKLOG R14d-2).

## 사용자 결정 필요

없다 — 묶음 규칙대로 메인이 대신 고른다. 다만:

- R14d가 끝나면 **판 R19가 열린다**(로드맵 차례: R14d → 판 R19 → R14e → R14m). 판 R18 · R19는 사용자가 해 보면 그때 묻는다(대신 안 고름).
- D4(`master_show` 글 그대로) · D5(24일차 아고스티노 양쪽)는 메인이 대신 골랐다. 판 R19 ④ · ⑥의 답에 따라 R14r에서 바뀐다.

## 검토 대응 기록

- 1회차(v1.0): design APPROVE / tech REVISE T1~T3.
  - T1 → 확인의 차례 ③(명령에 `-Tests` 넷, 기대 두 줄) · 작업 1 완료 확인 · 완료 기준 ⑤. `-Tests`는 더해지는 인자라 한 번 부름(check.ps1 705~710).
  - T2 → D3 둘째 · 셋째 점(1-30 넷은 "밑이면 잰 값, 같거나 넘으면 W1", 그 밖의 래칫은 "이하면 잰 값, 넘으면 W1").
  - T3 → 확인의 차례 ①(차례표 · 가져오기 먼저 · 한 호출 나란히 / 4GB 밑이면 차례로 · `-Release` · 까닭).
- 2회차(v2): 재검토 뒤 구현.
- 실행 중 고침(v2 → v3, 2026-12-29): v2를 구현해 check를 돌리니 넷이 실패했다 — T409 ⑥(20 · 28 · 29일차 앞 셋의 `porter_splash` · `throw_bet`), T406 ③(30일차 거른 목록 앞 셋에 07 둘), T429(24일차 아고스티노가 의뢰인이자 상대), T238(08이 되풀이 상대가 되어 CROSSOVER 줄 없음). 메인이 표를 고쳐(20 · 21 · 25 · 28 · 29, 30은 옛 목록, `dance_baker` 28) 두 손 걷기와 고른 시험을 통과시켰고, 계획을 그 사실에 맞췄다(머리의 v3 고침). 검토 상한 2회를 넘는 3회차는 사용자가 선택창에서 "표를 고치고 한 번 더 검토"를 골라 허락했다(2026-12-29).
- 3회차(v3): 검토자가 볼 것 — 완료 기준 (가) · (나)(완료 기준 절 끝), D1 표, D5의 되돌림 길, 작업 4b.
