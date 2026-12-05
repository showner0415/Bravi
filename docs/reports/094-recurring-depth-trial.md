# 계획 094 보고서 — 되풀이 입체화 시범(이네스 · 클라라 · 바르톨로의 S1)과 첫 재미 판 S-L-1

- 계획 `docs/plans/094-recurring-depth-trial.md` v3 · 2026-12-06 · 결정 2241~2254 · T426 · T427
- 검토 2회: 1회차 design REVISE(D1 · D2) · tech REVISE(T1 · T2 · T3) → v2 → 2회차 design APPROVE · tech REVISE(신규 T4 — 통과 조건이 구체적이라 셋째 검토 없이 v3에 반영). 최종 판정: 실행함.
- 커밋: 계획 `b9f67f7` · C1 `3bb8969` · C2 `d669ee0` · C3(문서). 작업은 worktree `C:\godot\bravi-094`(가지 `story-094`)에서 하고 `stage6-content`에 합쳤다.

## 1. 한 일

- **이네스의 S1**(2243): `variants/sister_sword.tres`에 `success_flags ["sister_sword_kept"]`, 정산 한마디 셋을 바르톨로의 바뀐 박을 비치는 두 줄 글로 고쳐 씀(해냄 52 · 부분 46 · 못 해냄 41자). `throw_match.tres` · `variants/sister_hat.tres`에 `excluded_flags ["knot.fathers_sword"]`. 새 사본 넷 `variants/throw_match_s1_kept`(대련) · `_s1_failed`(져 주기 "마지막으로") · `sister_hat_s1_kept` · `_s1_failed`.
- **클라라의 S1**(2244 — 데이터만): `variants/clara_mask.tres`에 플래그 셋, 새 사본 둘 `clara_mask_s1_kept` · `_s1_failed`(failed는 다시 해내면 해냄으로 — 되찾음). 날 목록에는 없다(079).
- **바르톨로 늦은 단**(2245): `data/opponents/opponent_01.tres`에 `tier_8`(38일차) "끊어 베기" — 걸음 `step_regrip_left/right`(tell 1.0 · heights [0,1,2]), 길 넷 `t8_regrip` · `_b` · `_c` · `_d`. 7단과 고유 하나만 다르다.
- **꼬리 판 일곱** `data/days/tail_1~7.tres`: throw_match · sister_hat 바로 뒤에 kept · failed.
- **표 · 테스트**: `tests/story_tables.gd` `RECURRING_STEPS` · `LATE_TIERS`, `tests/character_tests.gd` T426 · T427, 고친 것 — `week2_frame_tests.gd`(T409 ① ④ ⑤ · `_flag_sets(day)` · `FROM_DAYS` · T192 · T406의 날 넘김), `style_tests.gd`(`FROM_DAYS` · T116 (가)), `story_tests.gd`(T233 기대 표), `stage6_tests.gd`(T198), `chain_tests.gd`(T404), `counter_art_tests.gd` · `stage_tests.gd` · `second_opponent_tests.gd` · `sixth_opponent_tests.gd`(명단).
- **도구**: `tests/verify.ps1` 단계 `ines1spar` · `ines1sparwrong`, 저장 도구 `tools/play-story-ch1.ps1` · `tests/story_save_main.gd` · `tests/story_save.gd`(`-Day 37|40|55`, `-KnotFail`, `STORY SAVE LINE`).
- **골든**: `tests/golden/story_walk_42` · `story_walk_100` · `tale_walk_100` · `tale_walk_100_nostory` · `story_walk_500` · `event_digest.txt`(01 넷)를 다시 씀.
- **C2 사다리**: `throw_match_s1_kept`의 자세 3 · 3 → 2 · 1(두 걸음).
- **문서(C3)**: 노트 `docs/story/characters.md`(bartolo · ines · clara의 S1 · 칼과 사연 · 나오는 판), 자리 표 `docs/story/characters-audit.md`, `docs/rules/duel.md`(106 · 108행), `docs/rules/commissions.md`(되풀이 사본 · 늦은 단), `docs/DECISIONS.md`(계획 094 절), `docs/HANDOFF_BOARDS.md`(판 S-L-1), `docs/BACKLOG.md`(094-1~4), `docs/PROGRESS.md`, `docs/plans/091-long-run-roadmap.md`(094 끝), `CLAUDE.md` 9장, `docs/HANDOFF.md`.

## 2. 직접 실행해서 확인한 것 / 확인 못 한 것

확인한 것(모두 verifier · playtester가 worktree에서 돌림):

- **tests 326/326**(조각 A 84 · B 79 · C 82 · D 81, 133 · 129 · 71 · 28초 — C2 뒤). 처음 돌림에서 T192 · T406 · T233이 걸려 고쳤다(3번).
- **T426 · T427 · T113 · T112 · T116 · T409 · T198 · T404 PASS**. V3(노트 고친 뒤) `character_tests` 6/6 — 첫 돌림에서 T425가 노트의 백틱 `tier_8`을 플래그로 읽어 걸려 백틱을 뺐다. `INFO T424`: bartolo 판 4/4 · ines 판 8/4 단계 2/3 · clara 판 6/4 단계 2/3, 배정 079 칸 7(클라라 S1이 옮겨 옴) · 096 칸 13.
- **T113 셈**: `t8_regrip` 길 넷 3.40 · 3.40 · 3.30 · 3.30초, 걸음 간격 최소 0.65, 읽을 양 14 × 4 = 56(7단 52). 사다리(W3) 쓰지 않음.
- **골든 견줌**(일회용 스크립트 — 36일차까지 같음 · 37일차는 digest flags에 `sister_sword_kept` 하나 · 38일차부터 범위):

| 골든 | 처음 다른 줄(날) | 36일차까지 | 37일차 | 38일차~ |
|---|---|---|---|---|
| `story_walk_42`(OLD14) | 38 | 0 | 0 | 5줄(38~42 — 01의 `/7` → `/8`) |
| `tale_walk_42` · `_nostory` | 없음 | 0 | 0 | 0 |
| `story_walk_100` | 37(digest) | 0 | 1(`+sister_sword_kept`) | 90줄(38~100) |
| `tale_walk_100` · `_nostory` | 38 | 0 | 0 | 126줄씩(38~100) |
| `story_walk_500` | 37(digest) | 0 | 1(`+sister_sword_kept`) | 661줄(38~500) |

  다시 쓴 뒤 `storygold` · `storygold100` · `storygold500` SAME.
- **이벤트 골든**: 쓰기 전 견줌 `OK 44 skipped 4`(건너뜀은 01의 넷뿐, 01 밖 40줄 SAME) → `-Write` → `OK 44 skipped 0`.
- **걷기**(`always,half,halfb,declinekey,fail,failhurt`): `band` · `bandend` · `walkvia` · `walkchain` · `walkknot` · `walkratio` · `walkgap` 줄 155줄이 V0과 0줄 다름.
- **스모크** OK.
- **저장 도구** 열여섯: 장 일곱 · `-Day 20/25/30/37/40/55` · `-Day 40/55 -KnotFail` OK, `-Day 37 -KnotFail` FAIL(기대대로). `STORY SAVE LINE`:
  - 37: `guests=6 sister_sword|draper_apron|usurer_hand|legs_only|bet_head|feather_cut`
  - 40: `guests=6 bet_head|feather_cut|first_blood_usurer|dance_shove|throw_match_s1_kept|first_blood` (`-KnotFail` — `throw_match_s1_failed`)
  - 55: `guests=6 dance_shove|first_blood|sister_hat_s1_kept|first_blood_usurer|throw_bet|milliner_hold` (`-KnotFail` — `sister_hat_s1_failed`)
- **V2 봇 판**:

| 단계 | 단 | V0(7단) | 094 | 띠(결정 662) | 판정 |
|---|---|---|---|---|---|
| `tierwrong` 01 | 8 | 69.0초 · 4승 16패 | 69.6초 · 5승 15패 | 없음 | 나란히 |
| `tierclean` 01 | 8 | 90.8초 · 19승 · 시간 초과 1 | 89.6초 · 19승 · 시간 초과 1 | 없음 | 나란히 |
| `ines1spar`(자세 3 · 3) | 8 | — | 90.9초 · 100점 59/60 · 시간 초과 1 | 35~60초 · 54 이상 · 6 이하 | 밖(길이) |
| `ines1sparwrong`(3 · 3) | 8 | — | 68.7초 · 100점 14/60 | 30 이상 · 12 이하 | 밖 |
| `ines1spar`(2 · 3 — 한 걸음) | 8 | — | 62.3초 · 100점 60 | | 밖(길이) |
| `ines1sparwrong`(2 · 3) | 8 | — | 100점 24 | | 밖 |
| **`ines1spar`(2 · 1 — 두 걸음)** | 8 | — | **46.4초 · 100점 60 · 시간 초과 0** | | **안** |
| **`ines1sparwrong`(2 · 1)** | 8 | — | **49.4초 · 100점 35 · 시간 초과 0** | | **안** |

- **UI 149장**: 078의 장(`%TEMP%\bravi-078\S1\ui`)과 견줘 DIFF 11 — 연습 선택 여섯(의뢰 목록 "1/13" → "1/14") · 4 · 5장 폐점 다섯(돌려보낸 손님 줄이 이네스 사본의 거절 대사 "외상은 **또** 제가 어떻게든 갚아 볼게요"). 나머지 138장 같음.
- **P1(playtester, 40일차 저장)**: ① 이네스 대련 사본 카드 — 사연 두 문단이 다 보이고 "상대: 바르톨로 · 이어 베기 8단" OK. ③ "무너뜨림 0/3" OK. ② 끊어 베기 — 예비 시작에 번호 고리 넷이 다 보임(아래 칸 포함) OK, 4번 고리 아래 끝이 조준 HUD 판 윗변에 닿을락 말락.

확인 못 한 것:

- **P1 ② 고쳐 쥠의 긴 박 동안 넷째 베기의 예비 포즈**: playtester가 첫 타를 막지 못해 패턴이 첫 타에서 끊겨(맞으면 이어짐이 끊기는 기존 동작) 긴 박까지 간 판이 없었다. 패턴 찍기 도구는 예비 시작만 찍는다. 코드로는 걸음마다 제 `tell_time` 동안 제 `tell_pose`를 보이는 같은 길이라 긴 박 1.0초 동안 넷째 베기(`pose_cut_*_tell`)가 보일 것이다 — 판 S-L-1의 덧물음이 손으로 본다.
- 손맛 · 물음 넷은 판 S-L-1(사용자).
- 클라라 사본은 날 목록에 없어 판에서 볼 수 없다(079).

## 3. 설계 문서와 다르게 구현한 부분과 이유

- **UI DIFF가 연습 화면 장만이 아니다**: 4 · 5장 폐점 장 다섯도 바뀌었다. 폐점 픽스처의 flags가 매듭 뒤라 꼬리의 sister_hat 자리에 못 해냄 사본이 서고 그 거절 대사가 보인다 — 데이터대로의 동작이라 받아들였다.
- **UI 견줌의 바탕**: V0을 이 작업 트리(`C:\godot\bravi`)에서 찍었더니 078의 장과도 46장(카운터의 의뢰인 자리 · 벽의 칼)이 달랐다. 같은 커밋의 worktree는 078의 장과 같아 078의 장을 바탕으로 판정했다(BACKLOG 094-4).
- **T192 · T406 · T233을 고침**(계획 표 밖): `_flag_sets()`가 되풀이 갈래를 모든 날에 얹어 1~36일차 머리 날 파일(S0만 있음)에서 S0이 빠진 목록을 봤다 — `_flag_sets(day)`와 `_step_stands` · `_flags_stand`로 `done_from_day` 이전 날에는 그 갈래를 얹지 않게. T233은 의뢰의 `success_flags` 기대 표에 세 파일을 더함. 단언은 약하게 하지 않았다.
- **`tests/story_save.gd`를 고침**(계획 표 밖): 다른 날 저장을 막는 함수가 20 · 25 · 30만 알아 `SAVE_DAYS` · `day_fail_path`를 더함.
- **`tests/week_tests.gd`의 `_flag_sets`는 고치지 않음**(계획은 "있으면 같이"): 1~14일차만 보는데 되풀이 갈래는 37일차 전에 설 수 없다.
- **C2 사다리 두 걸음**: 한 걸음(최대 3 → 2)으로는 길이 62.3초 · 틀리는 손 24로 띠 밖이라 회복 2 → 1까지 갔다. 대련 사본은 "무너뜨린 뒤 한 번 스치면 다시 무너짐"이 되어 S0 대련(아고스티노 3 · 3)보다 가볍다 — 판 S-L-1 물음 ③이 본다.
- **P1 ②의 긴 박은 눈으로 못 봄**(2번).

## 4. 사용자가 결정해야 할 것

- **판 S-L-1**(`docs/HANDOFF_BOARDS.md` — 첫 재미 판, 계획을 막지 않는다): 저장 `tools\play-story-ch1.ps1 -Day 25 · 37 · 40 · 55`(40 · 55는 `-KnotFail`로 못 해냄 갈래). 물음 넷 — ① 같은 얼굴의 바뀐 사연을 알아차리는가 ② 그 바뀜이 37일차의 내 판 때문이라고 느껴지는가 ③ 대련으로 바뀐 판이 되풀이의 빠른 손맛을 남기는가 ④ 38~40일차에 8단 바르톨로를 사본보다 먼저 만나는데 37일차 정산 귀띔이 그 첫 만남을 납득시키는가. 덧물음: 고쳐 쥠의 긴 박이 읽히는가. 답이 096의 몫을 정한다. S-K-3 · S-M도 여전히 기다린다.
- worktree `C:\godot\bravi-094` · `C:\godot\bravi-092`를 지울지.

## 5. 다음 작업 제안

- **078b(로산나의 그림)** — 로드맵의 차례(094 → 078b → 079). 계획 번호가 바뀌므로 `/clear` 뒤 "계획 계속 진행해줘".
- 079가 `clara_mask`를 꼬리에 넣을 때 사본 둘을 S0 바로 뒤에, `RECURRING_STEPS`의 클라라 `done_from_day`를 그 날로(BACKLOG 094-3).
- 096이 바르톨로 셋째 갈래 · 거절 손의 까닭과 이네스 거절의 S1을 정한다(094-1 · 094-2) — 판 S-L-1의 답을 보고.
