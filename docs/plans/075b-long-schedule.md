# 계획 075b — 긴 일정의 뼈대(날 목록 15~98 · 옛 14일 fixture · 100일 골든)

- 계획 번호: 075b · 버전 **v2** · 2026-12-01 (v1 검토 1회차: design APPROVE, tech REVISE T1 — 아래 "검토 대응")
- 개발 단계: 6단계 뒤의 메인 스토리 묶음(진행 중 ①). 로드맵 `docs/plans/074-story-expansion-roadmap.md` v3의 둘째 계획(075의 덧계획 — 같은 번호라 `/clear` 없이 잇는다, 200k 넘으면 커밋 자리에서 끊는다). 메인이 대신 고르는 묶음.
- 번호: 결정 **2050~2058**, 테스트 **T405 · T406**(새 번호) + T157 · T188 · T189 · T192 · T193 · T198 · T231 · T244~T262 · T308을 같은 ID로 고쳐 씀. 두 나무(`C:\godot\bravi` · `C:\godot\bravi-r02b`)의 `docs/` · `tests/`에 결정 2050~2079 · `T40[5-9]` · `T41\d`가 0이다(이 파일을 쓸 때 Grep). 규칙 갈래는 결정 1980~대를 쓴다.

## 근거

- 로드맵 074 "계획의 차례" 표의 075b 줄(363줄)이 범위다. 결정 2001(날 목록의 꼴 — 82~90줄), 2020의 075b 문단(285~303줄), 2021(옛 저장), 2022(엔딩 뒤의 날), 2027(첫 창은 076c가 채운다).
- 제약:
  - **장의 문 칸은 그대로**(075c의 일). 새 의뢰 · 새 그림 0. 실제 데이터는 날 목록만 늘린다.
  - `OLD14`는 세 겹(`days` · `tales` · `chapters`)을 모두 묶는다(로드맵 v3 T3). 장 시나리오 · T308 · `-Old14` 걷기 · 42일 골든 셋이 모두 이것을 쓴다.
  - 42일 골든 셋(`tests/golden/story_walk_42.txt` · `tale_walk_42.txt` · `tale_walk_42_nostory.txt`)은 지우지 않고 `OLD14`의 골든으로 남긴다 — **SAME**이어야 한다.
  - `tests` 단계 초가 075 앞(288초)의 1.5배(432초) 안.
- 075가 남긴 것(보고서 `docs/reports/075-story-frame.md`): tests 304 · UI 147 · 골든 SAME · V0 tests 288초. 100일 걷기는 한 번에 8~10초(결정 2048). verify의 storygold는 `-Days 42`를 적어 부른다(`tests/verify.ps1:93`).
- 코드로 확인한 것(이 파일을 쓸 때):
  - `DaySchedule`(`scripts/economy/day_schedule.gd`)은 `days`의 원소 정체를 보지 않는다 — 같은 `DayData`를 여러 번 담아도 된다. `scripts/`에서 `days.size()` · `loop_from`을 읽는 곳은 이 파일뿐이다.
  - 실제 일정(`data/day_schedule.tres`): 날 열넷(`day_01`~`day_14`), `loop_from = 8`, 이야기 서른(60줄의 차례), 장 다섯.
  - 장의 옛 문 칸(`data/story/chapter_0N.tres`): sheath 24 · 9 · 5 · 0 / hearing 14 · 5 · 9 · 2 / ledger 16 · 2 · 6 · 2 / scar 16 · 4 · 13 · 3 / edict 20 · 2 · 13 · 3(평판 · 해낸 · 날 · 뜸). `latest_day` · `min_knots` 0, `requires_knots` 빈 것.
  - 되풀이 의뢰 여섯: `first_blood`(에밀리오 · 첫 피 · 바르톨로) · `feather_cut`(클라라 · 모자 · 바르톨로) · `throw_match`(이네스 · 져 주기 · 바르톨로) · `variants/throw_bet`(가스파로 · 져 주기 · 바르톨로) · `variants/legs_only`(오르솔라 · 다리 · 브루노) · `variants/first_blood_usurer`(비토리오 · 첫 피 · 로렌초). 여섯 모두 플래그 칸이 비었다(갈래에 따라 줄이 바뀌지 않는다).
  - `story_walk.walk(hand, days, errs, built)`는 `built`에 장이 있으면 frame 칸을 켠다(`story_walk.gd:258`). 지금 T231 · T244 ②는 `built` 없이 실제 일정을 걷고(frame 꺼짐), 골든을 쓴 러너는 `built = real`로 걸었다(frame 켜짐) — 두 길의 `digest` 줄이 같다는 뜻이다.
  - 시험용 장(`Fixture.schedule` · `without_story`)을 실제 일정 위에 얹는 테스트가 20 · 21 · 24일차를 연다(`story_tests.gd:614~716`, `story_screen_tests.gd:314~543`, `chain_tests.gd:310 · 317`, `ui_shots.gd:1379 · 1388 · 1433 · 1448`). 지금은 그날이 `day_13` · `day_14` · `day_10`이고 075b 뒤에는 꼬리 판이다.
  - (v2: T1 대응) `ui_shots.gd`의 실제 장 UI 장은 `_ch1_schedule()`(1462줄 — `load(Session.SCHEDULE_PATH)`를 `_real_sched`(69줄)에 쥔다) 위에서 찍고, `_ch1_day` · `_ch5_day`(1967줄) · `_ch5_scored_schedule`(1944줄 — `_ch1_schedule().duplicate()`)이 이것을 쓴다. 이 위의 15일차 이상 장: `_counter_ch4_side`(16일차, 1872줄), `_closing_ch5_progress`(15일차, 2024줄), `_closing_ch5_open`(16일차, 2031줄 — 5장이 열린 폐점의 push_error 검사 2035줄), `_counter_ch5_letgo` · `_counter_ch5_base`(17일차 `CH5_FIRST_DAY`), `_counter_ch5_retry1` · `_counter_ch5_retry2`(20 · 23일차). 지금은 day_08~14가 돌지만 C2 뒤에는 tail_1 · 2 · 3 · 6 · 2가 선다. 상수 `CH2_FIRST_DAY 9` · `CH1_DONE_AT 9` · `CH3_FIRST_DAY 11` · `CH2_DONE_AT 15` · `CH4_FIRST_DAY 14` · `CH3_DONE_AT 18` · `CH5_FIRST_DAY 17` · `CH4_DONE_AT 23`(1594~1923줄)은 옛 문 칸에 묶여 있다. 같은 파일의 `_real_first_day()`(930줄)도 실제 일정을 읽지만 1일차만 본다.

## 목표와 범위

이번 작업으로 확인할 결과:

1. 실제 일정이 98일(1~14일차 그대로 + 15~98일차 꼬리 판 일곱)이고 98일차 뒤에는 92~98일차가 돈다(`loop_from 92`).
2. `OLD14`(옛 14일의 세 겹)가 지금의 일정 · 이야기 · 장 문 칸을 그대로 재현한다 — 장 시나리오 T244~T262 · T308 · T231 · 42일 골든 셋이 그 위에서 **날의 숫자 · 단언을 고치지 않고** 그대로 돈다(골든 SAME).
3. 걷기 도구가 `-Old14`로 옛 일정을, 기본(`-Days 100`)으로 실제 일정을 걷고, 100일 골든 셋이 새로 선다. verify가 두 골든(OLD14 42일 · 실제 100일)을 견준다.
4. 14일을 박은 테스트가 새 목록에 맞고, 새 불변식(T189 ③)과 15~98일차의 데이터 규칙(T406)이 연계 계획(076~)이 머리를 놓을 자리를 지킨다.
5. `tests` 단계 초가 432초 안, UI 147장 SAME.

범위 밖: 장의 문 칸 · 장 의뢰 다시 재기 · 저장 도구의 날 · 스모크 30 · 60 · 98일차(075c), 연계의 판 · 머리가 선 날의 제 파일(076~), 꼬리 판의 되풀이 폭(076b), 실제 장 UI 장을 실제 일정(새 문 칸) 위로 되돌려 다시 찍는 일(075c 이후 — 075b에서는 `_ch1_schedule()`을 `OLD14`에 묶는다, 2052. v2: T1 대응).

## 설계 결정

2050. **`OLD14` — 옛 14일 fixture**(로드맵 2020 v3 T3를 코드로):
- 자리: 새 파일 `tests/old14.gd`(`extends RefCounted`, 정적 함수만). `tests/story_fixture.gd` 옆이고 그 파일을 고치지 않는다.
- 상수: `DAY_PATHS`(`res://data/days/day_01.tres`~`day_14.tres`), `LOOP_FROM := 8`, `TALE_PATHS`(이야기 서른 — `data/day_schedule.tres` 60줄의 **차례 그대로**: first_blood_poor · close_baker · spar · court_beehive · rival_milliner · pair_hatter · dun_master · washer_ledger · after_hatter · after_baker · noble_baker · spice_armband · return_hatter · return_baker · proxy_challenge · swarm_customs · washer_hand · customs_boots · boar_drive · dance_beat · bet_falls · noble_ledger · sheath_adele · hearing_anselmo · market_silvio · ledger_serafina · amends_leandro · scar_nino · guild_matteo · edict_anselmo, 모두 `res://data/tales/<id>.tres`), `CHAPTER_PATHS`(`res://data/story/chapter_01.tres`~`05`), `OLD_GATES`(장 id → `min_reputation` · `min_done` · `min_day` · `gap_days` — 근거의 다섯 줄, 그리고 모든 장 `latest_day 0` · `min_knots 0` · `requires_knots []`).
- `static func schedule() -> DaySchedule`: 부를 때마다 새 `DaySchedule`. `days` = `DAY_PATHS`를 `load`한 것(실제 자원 그 객체), `loop_from` 8, `tales` = `TALE_PATHS`를 `load`한 것, `chapters` = 장 파일을 `load`해 `duplicate()`한 사본에 `OLD_GATES`의 일곱 칸을 덮어쓴 것. **불러온 장 자원은 고치지 않는다**(사본만 고친다 — 장의 `branches` 등 하위 자원은 사본과 원본이 함께 쓴다, 고치지 않으므로 괜찮다).
- 부르는 쪽이 돌려받은 일정을 쥔다(자원 캐시가 약한 참조 — 기존 테스트의 `_base_schedule` 꼴).
- 사본의 `resource_path`는 비어 있다: 장 파일 경로를 단언하는 줄이 있으면 `CHAPTER_PATHS`로 견준다(지금 `tests/`에 장의 `resource_path`를 단언하는 줄은 없다 — Grep).
- 되돌리기 쉽다: 테스트 도우미 하나.

2051. **꼬리 판 일곱과 98일 목록**(로드맵 2001을 데이터로 — **메인이 대신 고름**, 값은 임시이고 076b가 되풀이의 폭을 섞는다):
- 파일: `data/days/tail_1.tres`~`tail_7.tres`(`DayData`, `base_guests = 5`, 되풀이 여섯을 한 번씩). 연계의 머리가 서는 날의 제 파일은 076~이 `data/days/day_NN.tres`(NN = 그날)로 둔다.
- 목록(의뢰 파일 이름의 줄기, 앞에서부터):

| 꼬리 | 1 | 2 | 3 | 4 | 5 | 6(덤 자리) |
|---|---|---|---|---|---|---|
| tail_1 | first_blood | legs_only | first_blood_usurer | throw_match | feather_cut | throw_bet |
| tail_2 | first_blood_usurer | feather_cut | legs_only | throw_match | first_blood | throw_bet |
| tail_3 | throw_match | first_blood_usurer | legs_only | first_blood | throw_bet | feather_cut |
| tail_4 | legs_only | throw_bet | first_blood_usurer | feather_cut | first_blood | throw_match |
| tail_5 | first_blood_usurer | legs_only | first_blood | throw_bet | feather_cut | throw_match |
| tail_6 | throw_bet | legs_only | first_blood_usurer | feather_cut | throw_match | first_blood |
| tail_7 | legs_only | throw_match | first_blood_usurer | feather_cut | first_blood | throw_bet |

- 짜임의 까닭: 앞 셋은 늘 바르톨로 하나 · 브루노 · 로렌초(같은 상대가 앞 셋에 둘 서지 않는다 — 2001의 데이터 규칙), 같은 조건 틀(첫 피 둘 · 져 주기 둘)이 이웃하지 않는다(T192 ⑥의 꼴), 앞자리의 바르톨로 의뢰인이 꼬리마다 돈다. 덤 자리는 별이 높을 때만 온다.
- `data/day_schedule.tres`의 `days`: 1~14일차 그대로 + 15~98일차는 `tail_((n − 15) mod 7 + 1)` — 15일차 tail_1, 21일차 tail_7, 92~98일차 tail_1~tail_7. `loop_from = 92` → 99일차 = 92번째(tail_1), 105일차 = 98번째(tail_7), 106일차 = 92번째. `tales` · `chapters` 0줄.
- 076c 전까지 실제 게임의 15일차 이후는 되풀이 여섯과 다시 서는 이야기 · 장만 선다(머리 0 — 아래 "알림").
- 되돌리기 쉽다: 목록의 줄과 파일 일곱.

2052. **`OLD14`를 쓰는 테스트**(로드맵의 목록 + 한 갈래 넓힘 — **메인이 대신 고름**):
- 로드맵대로: `chapter_tests.gd`(T244~T262 — `_base_schedule`을 읽는 다섯 자리 80 · 163 · 615 · 696 · 772와 그 밖에 이 파일이 실제 일정을 읽는 모든 자리), `story_tests.gd` T231(`Walk.walk`에 `Old14.schedule()`을 넘긴다), `tale_tests.gd` T308(아래), 걷기 도구의 `-Old14`.
- T308: `_walk` · `_remaining` · `_walk_until_done` · `t308_walk`와 T308만 부르는 도우미가 읽는 일정(`load(Session.SCHEDULE_PATH)` 1277 · 1323 · 1336 · 1355 · 1417 · 1463 · 1510 · 1527 · 1564줄)과 그 안의 `_real_day()`(1286 · 1543줄)를 `OLD14`로. 새 도우미 `_old14_day()`(같은 `OLD14` 일정을 쥔 채 `DayState`를 짓는다)를 두고, T305 · T307이 부르는 `_real_day()`는 그대로 둔다(1~14일차만 본다).
- **넓힘**: 시험용 장을 얹는 바탕(`Fixture.schedule` · `Fixture.without_story`의 `base`)도 테스트에서는 `OLD14`다 — `story_tests.gd`의 `_base()`(485줄), `story_screen_tests.gd`의 `_base()`(64줄), `chain_tests.gd`의 `_base()`(240줄), `ui_shots.gd`의 `_story_schedule()` · `_knot_schedule()`(1307 · 1313줄). 까닭: 이 테스트들은 20 · 21 · 24일차를 열고(근거), 그날의 목록은 연계 계획(076~)마다 바뀐다. 이 테스트가 보는 것은 시험용 장의 틀이지 실제 달력이 아니므로 옛 14일 위에 묶어 두면 076~이 이 테스트를 다시 쓰지 않는다. UI 147장이 SAME으로 남는 길이기도 하다.
- **실제 장 UI 장의 바탕**(v2: T1 대응): `ui_shots.gd`의 `_ch1_schedule()`(1462줄)도 `OLD14`다 — `_real_sched`에 `load(Session.SCHEDULE_PATH)` 대신 `Old14.schedule()`을 쥔다(지금의 쥐는 꼴 그대로 — 처음 부를 때 한 번 짓고 같은 객체를 돌려준다. 변수 이름은 그대로). 까닭: `CH*_FIRST_DAY` · `CH*_DONE_AT` 상수가 옛 문 칸에 묶여 있고(근거), 15 · 16 · 17 · 20 · 23일차 장이 C2 뒤에 꼬리 판을 보면 결과 · 돌려보냄 · 만나지 못한 손님 줄과 손님 수가 바뀌어 UI 147 SAME이 깨진다. `_ch1_day` · `_ch5_day` · `_ch5_scored_schedule`(사본의 바탕)은 `_ch1_schedule()`을 부르므로 0줄 변경으로 따라온다. 장 사본의 `resource_path`가 비는 것(2050)은 이 파일에 장의 경로를 보는 줄이 없어 걸리지 않는다(장은 `_ch1_chapter().id` 등 id로만 본다 — Grep). `_real_first_day()`(930줄, 1일차)는 그대로 둔다.
- 실제 일정 그대로 두는 것: 걷기 도구의 frame · only5(실제 달력 위의 새 틀을 재는 도구 — `-Old14`를 주면 그때만 옛 일정), `story_tests.gd:291`(실제 이야기 데이터의 셈), 1~14일차만 보는 테스트(T157 · T158 · T190 · T191 · T194 · T305 · T307, `sequel*` · `pair` · `hold` · `court_noble` · `boar_drive` · `habit` · `tenth_opponent` 등), 98일을 모두 도는 정적 검사(`reputation_tests.gd:285` · `day_tests.gd:966` · `commission_tests.gd:439` · `week2_frame_tests.gd:897` · `part_tests.gd:279` · `pair_tests.gd:621` · `tenth_opponent_tests.gd:141` · `stage6_tests.gd:138` — 단언이 14를 박지 않았고 꼬리 판도 같은 규칙을 지킨다).
- 되돌리기 쉽다: 부르는 줄만 바꾼다.

2053. **걷기 도구**(`tests/story_walk_main.gd` · `tests/run_story_walk.ps1`):
- `-Old14`(러너 인자 `--old14`): 걷는 바탕을 `Old14.schedule()`로 바꾼다. 모든 모드(base · frame · only5 · `-NoStory`)가 그 바탕 위에서 지금처럼 짓는다. `_print_firstseen`도 걷는 바탕의 날을 본다.
- `-Days` 기본 **100**(ps1 `param`의 기본값과 러너의 기본값 둘 다).
- 골든의 날 수 N: `-Old14`면 42, 아니면 100. 골든 경로는 `tale_walk_<N>.txt` · `tale_walk_<N>_nostory.txt` · `story_walk_<N>.txt`. `-WriteGolden` · `-CheckGolden`은 `-Days`가 N일 때만 받는다(아니면 지금처럼 FAIL 한 줄). `-NoStory` 기록 손 셋의 자동 비교(지금 166~176줄)도 N과 그 경로로.
- 새 머리 줄 0 — 출력 거름 정규식(ps1 60줄)은 그대로다. ps1 머리 주석의 예시를 `-Old14` · 100일로 고친다.
- `story_walk.gd`는 고치지 않는 것이 목표다. 아래 위험 W1이 나면 `walk()`에 frame을 끄는 기본 인자 하나만 더한다(옛 호출은 그대로 돈다).

2054. **verify의 골든 두 줄**(`tests/verify.ps1`):
- `storygold`(이름 그대로) = `-Mode base -Hands always -CheckGolden -Old14 -Days 42` → `story_walk_42.txt`(OLD14 골든).
- 새 단계 `storygold100` = `-Mode base -Hands always -CheckGolden -Days 100` → `story_walk_100.txt`. 기본 `$steps`에 `storygold` 뒤로 더하고 `$scripts`에 `run_story_walk.ps1`, 결과 줄 거름(235줄)에 함께 든다. 머리 주석 7줄과 92줄의 설명을 고친다.
- `tale_walk_100*.txt`는 verify가 견주지 않는다: 연계 계획이 다시 쓰고 `git diff`로 바뀐 날 범위를 보고한다(로드맵 2020 301줄). 늘 해냄의 100일은 `storygold100`이 지킨다.

2055. **고칠 테스트와 새 테스트**:
- 로드맵의 목록(2020 294~300줄)과 그 밖에서 Grep으로 찾은 것을 함께 적는다:

| 테스트 · 자리 | 지금 | 075b |
|---|---|---|
| T157 ① `week_tests.gd:136` | 날 14 | 98, 1~7일차의 파일 · 목록은 그대로 |
| T157 ① `week_tests.gd:148 · 149`(로드맵 목록 밖) | 15 · 22일차 = day_08 | 15일차 = 15번째(`days[14]`), 22일차 = 22번째(`days[21]`) |
| T188 ③(합성 일정) | 날 열넷 · 8 | 그대로 + 한 갈래 "날 98 · loop_from 92: 99 → 92번째 · 105 → 98번째 · 106 → 92번째" |
| T189 ① ② `week2_frame_tests.gd:394~401` | `loop_from 8`, 1~30일차, 15 · 22 = 8번째 | `loop_from 92`, 1~120일차의 식, 쌍 [7 · 7번째], [8 · 8번째], [14 · 14번째], [15 · 15번째], [98 · 98번째], [99 · 92번째], [105 · 98번째], [106 · 92번째] |
| T189 ③ `:402~410` | `.tres` 수 == 날 수 == 14 | **새 불변식**: ㉮ 1~14번째는 `day_01`~`day_14`(서로 다른 제 파일) ㉯ 일정이 가리키는 서로 다른 파일 수 ≤ 날 수 ㉰ `data/days`의 모든 `.tres`가 일정에 한 번 이상(고아 0) ㉱ `tail_*.tres`가 일곱이고 저마다 15~98일차에 한 번 이상 |
| T192 ① `:723 · 728` | 14 · 8, 쌍 15 · 22 = 8번째 | 98 · 92, 쌍은 T189와 같게. 1~14일차의 파일 단언(726 · 727)과 ② WEEK2 · ③~⑦(8~14일차)은 그대로("1~14일차의 줄은 그대로"인 칸) |
| T193 ③ `:869~871`(로드맵 목록 밖) | 15 · 16일차 줄 = 8 · 9일차 줄 | 15 · 16일차 줄에 `DaySchedule.tales`의 의뢰가 없다(꼬리 판). ①이 이미 "일정을 플래그로 거른 줄"을 본다 |
| T198 ⑩ `stage6_tests.gd:334`(로드맵의 314 · 316 자리) | 8번째 하루부터 끝까지 날마다 처음 서는 의뢰 | 처음 서는 의뢰의 단언을 8~14번째 하루로(`i >= 7 and i < 14`). 325줄의 "14 이상"은 그대로 |
| T231 · T244~T262 · T308 | 실제 일정 | `OLD14`(2052) — 날 · 단언 0줄 변경 |

- **T405 `OLD14`의 꼴**(`week2_frame_tests.gd`에 — 일정 테스트의 도우미를 함께 쓴다): ① `days` 14가 `DAY_PATHS` 그대로이고 실제 일정의 1~14번째와 **같은 객체**(1~14일차를 고치는 계획이 생기면 여기서 먼저 떨어진다 — 로드맵 290줄), `loop_from` 8, 15일차 = 8번째 · 22일차 = 8번째 ② `tales` 30, 모두 불러지고 id가 파일 줄기와 같고 서로 다르며, `chapter`가 있는 이야기의 장 id가 `chapters`의 id 안 ③ `chapters` 다섯의 id 차례 sheath · hearing · ledger · scar · edict, 문 칸이 `OLD_GATES` 그대로(일곱 칸) ④ 짓기 전후로 `load`한 장 다섯의 문 칸이 같고(불러온 자원을 고치지 않음), `chapters`의 원소가 불러온 자원과 다른 객체.
- **T406 15~98일차의 날 목록**(`week2_frame_tests.gd`, T192 ③ · ④ · ⑥의 꼴을 넓힘 — 2001 86줄): `_flag_sets()`의 갈래마다 15~98일차에 ① 같은 의뢰인이 둘 없다 ② 별 1~5 모두 손님 셋 이상 ③ 거른 줄의 앞 셋에 같은 상대가 둘 없다 ④ 같은 조건 틀이 이웃하지 않는다(`_class_key`) ⑤ `base_guests` ≤ 목록 길이. 그리고 ⑥ **머리 없는 날**(2001 v2): 1일차~`HEADS_FILLED_END`에서 머리(그날 목록의 의뢰 가운데 `schedule.tales`의 의뢰와 `TaleLine.same`인 것) 0인 날이 넷 이어지지 않는다 — 상수 `HEADS_FILLED_END := 14`(주석: 076c가 34로 민다) ⑦ 92~98일차 목록에 연계 판(`TaleData.chain`이 빈 글이 아닌 이야기의 의뢰)이 없다(2022 — 마지막 주에는 연계의 머리가 서지 않는다).
- "한 날에 처음 서는 것 둘까지"는 꼬리 판에 새것이 없어 075b가 단언하지 않는다 — 첫 새 판을 놓는 076이 T406에 더한다.

2056. **실행 시간**: V0에서 `tests` 단계 초를 같은 날 다시 재고(075의 288초와 함께 적는다), V2의 초가 V0의 1.5배 안이어야 한다. 넘으면 범인(`days.size()`만큼 걷는 테스트 — Grep 목록)을 `OLD14`로 묶고 보고서에 적는다. T308은 `OLD14`라 걷는 날 수가 지금과 같다.

2057. **옛 저장 · 엔딩 뒤**(로드맵 2021 · 2022 그대로): 15일차 이상의 개발용 저장은 새 목록의 그날(꼬리 판)로 이어진다 — 보고서에 적는다. 저장 도구(`-Chapter N`)의 날은 075c.

2058. **커밋**: C0 계획 · C1 `OLD14`와 그 위로 옮김(실제 데이터 0줄 — 골든 SAME) · C2 날 목록 98과 고친 테스트 · 100일 골든 · C3 문서. C1을 먼저 두는 까닭: 데이터가 바뀌기 전에 `OLD14`가 지금의 일정을 그대로 재현함을 따로 확인한다(C1의 verify가 지금 골든과 SAME).

## 작업 목록

구현은 Sonnet 구현자(worktree)가 하고, Godot를 돌리는 확인은 verifier의 V 단계다. V 단계마다 메인이 먼저 `tests/wait_turn.ps1`의 차례를 백그라운드로 잡는다(CLAUDE.md 11장).

### 작업 0 — 번호 · 바탕(메인)
- 두 나무의 `docs/` · `tests/`에 결정 2050~2058 · T405 · T406이 아직 0인지 다시 Grep. `git status`가 깨끗하고 HEAD가 `e0fed95`(또는 075 문서 뒤)인지.
- **V0**(verifier): `tests/verify.ps1 -Only tests,ui -Shots <S0>` → tests 304 OK와 그 초, UI 147장(바탕). 완료: 두 단계 OK, 초를 적음.

### C1 — `OLD14`와 그 위로 옮김(데이터 0줄)
| 파일 | 할 일 | 확인 |
|---|---|---|
| `tests/old14.gd`(새) | 2050의 상수와 `schedule()` | T405 |
| `tests/week2_frame_tests.gd` | T405를 목록과 함수로 더함 | T405 OK |
| `tests/chapter_tests.gd` | 실제 일정을 읽는 모든 자리 → `Old14.schedule()`(2052). 날 · 단언 0줄 | T244~T262 OK |
| `tests/story_tests.gd` | T231의 `Walk.walk`에 `OLD14`, `_base()` → `OLD14` | T231 등 OK |
| `tests/story_screen_tests.gd` · `tests/chain_tests.gd` | `_base()` → `OLD14` | 그 파일의 테스트 OK |
| `tests/tale_tests.gd` | T308의 일정 → `OLD14`, `_old14_day()`(2052) | T308 OK, 걷는 날 수 그대로 |
| `tests/ui_shots.gd` | `_story_schedule()` · `_knot_schedule()`의 바탕 → `OLD14`, `_ch1_schedule()`이 `_real_sched`에 `Old14.schedule()`을 쥠(2052 — v2: T1 대응) | UI 147 SAME(V1 ① · V2 ①) |
| `tests/story_walk_main.gd` · `tests/run_story_walk.ps1` | 2053 전부 | 아래 V1 |
| `tests/verify.ps1` | `storygold`의 인자 → `-Old14 -Days 42`(2054 첫 줄) | V1 storygold SAME |

- 구현자에게: 새 이름(`Old14` · `_old14_day` · `--old14`)을 Grep해 겹치지 않게, 불러온 자원은 고치지 않는다, 범위 밖에서 걸린 것은 고치지 말고 보고. `ui_shots.gd`에서 `load(Session.SCHEDULE_PATH)`가 남는 자리는 `_real_first_day()`(930줄) 하나여야 한다(Grep — v2: T1 대응).
- **V1**(verifier): ① `tests/verify.ps1 -Shots <S1>` → `VERIFY: OK`, tests **305**, `storygold`의 "story golden SAME", S1이 S0과 147장 모두 같음(기계로 견줌) ② `tests/run_story_walk.ps1 -Mode base -Old14 -Days 42 -NoStory -Hands calm,hurt,decline` → "nostory golden SAME" ③ `git diff --stat -- data tests/golden`이 빔.
- 커밋 C1.

### C2 — 날 목록 98 · 고친 테스트 · 100일 골든
| 파일 | 할 일 | 확인 |
|---|---|---|
| `data/days/tail_1.tres`~`tail_7.tres`(새) | 2051의 표(`day_08.tres`의 꼴 — `DayData`, 의뢰 여섯, `base_guests = 5`) | T406 · T189 ㉱ |
| `data/day_schedule.tres` | `days` 98(2051의 차례), `loop_from = 92`. `tales` · `chapters` 0줄 | T189 · T192 |
| `tests/week_tests.gd` | T157 ①(2055 표) | T157 OK |
| `tests/week2_frame_tests.gd` | T188 · T189 · T192 ① · T193 ③(2055 표), T406 더함 | 그 테스트 OK |
| `tests/stage6_tests.gd` | T198 ⑩의 범위(2055 표) | T198 OK |
| `tests/verify.ps1` | `storygold100` 단계(2054) | V2 |
| `tests/golden/story_walk_100.txt` · `tale_walk_100.txt` · `tale_walk_100_nostory.txt`(새) | V2a가 쓴다 | V2 |

- **V2a**(verifier — 골든 쓰기): `tests/run_story_walk.ps1 -Mode base -WriteGolden`(기록 손 셋 → `tale_walk_100.txt`) · `-Mode base -NoStory -WriteGolden`(→ `tale_walk_100_nostory.txt`) · `-Mode base -Hands always -WriteGolden`(→ `story_walk_100.txt`). 셋 모두 `RESULT: OK`.
- **V2**(verifier): ① `tests/verify.ps1 -Shots <S2>` → `VERIFY: OK`, tests **306**, `storygold` SAME, `storygold100` SAME, `tests` 단계 초 ≤ V0 × 1.5, S2가 S0과 147장 같음(15일차 이상의 실제 장 UI 장 포함 — 바탕이 모두 `OLD14`라 C2의 날 목록을 보지 않는다. 다른 장이 있으면 그 장의 일정이 `OLD14`에서 오는지 먼저 본다 — v2: T1 대응) ② V1 ②를 다시 → SAME ③ `git status --porcelain -- tests/golden`이 새 파일 셋뿐(42일 셋은 손대지 않음) ④ 보고용: `tests/run_story_walk.ps1 -Mode base -Hands always,half,halfb,fail,failhurt,declinekey`(100일)의 `band` · `bandend` · `walkvia` · `walkratio` · `walkgap` · `walkqueue` 줄(늘 해냄 · 반반 · halfb)과 `-Mode frame -Hands always,half,halfb,fail,failhurt,declinekey`의 `bandend` · `walkvia` 줄, 두 실행의 초. 실제 일정의 `band`가 EARLY인 것은 예상(075c 전 — 결정 2038)이고 판정하지 않는다.
- 커밋 C2.

### C3 — 문서(메인)
- `docs/DECISIONS.md`: 2050~2058 한 줄씩 + 실행 중에 생긴 결정.
- `docs/rules/day-and-reputation.md` · `docs/rules/commissions.md`: "15일차" · "loop_from" · "날 열넷"이 걸린 줄(Grep — `day-and-reputation.md:16` 등)을 98일 · 꼬리 판 · `loop_from 92`로. 규칙의 뜻은 바뀌지 않는다.
- `docs/reports/075b-long-schedule.md`(10장 형식): 초 전후, V2 ④의 줄, 2057(옛 저장), 아래 "알림", 2055 표에서 목록 밖이던 것(T157 148 · 149, T193 ③)의 처리.
- `docs/PROGRESS.md` 끝 · `CLAUDE.md` 9장의 진행 줄("075b 끝, 다음은 075c") · `docs/HANDOFF.md`(다음은 075c — 같은 번호라 `/clear` 없이, 200k 넘으면 끊는다).
- 커밋 C3.

## 위험

- **W1 frame 칸**: T231 · T244 ②가 `OLD14`(장이 있다)를 넘기면 frame이 켜진다. 근거대로 `digest` 줄은 같아야 하지만 다르면(골든 DIFF) `walk()`에 frame을 끄는 기본 인자를 더하고 그 두 테스트만 끈다(2053 끝 줄). 시간은 날마다 사본 하나를 더 읽는 만큼 는다.
- **W2 장 사본**: `duplicate()`한 장을 다른 자리에서 불러온 장과 객체로 견주는 단언이 있으면 떨어진다. 구현자가 `chapter_tests.gd`에서 장을 `==`로 견주는 줄을 Grep하고, 걸리면 id로 견준다(보고).
- **W3 목록 밖의 떨어짐**: V2에서 이 계획이 적지 않은 테스트가 15일차 이상 때문에 떨어지면 — 1~14일차만 볼 뜻이면 `OLD14`로, 98일 모두가 뜻이면 꼬리 판이 그 규칙을 지키게 고칠지 메인이 고르고 보고서에 적는다. 꼬리 판의 표(2051)를 바꾸면 T406이 함께 본다.
- **W4 INFO 줄**: `reputation_tests` · `commission_tests`가 날마다 INFO 한 줄을 찍어 98줄이 된다. 통과 조건이 아니므로 그대로 둔다.

## 규칙 갈래에 알릴 파일(시작 전에 메인이 HANDOFF의 알림 줄로)

- `tests/tale_tests.gd`(T308의 일정 읽기 — R03b의 시험), `tests/verify.ps1`(`storygold` 인자 · 새 `storygold100` 단계 — 규칙 갈래가 `-Stats` 단계를 더하는 파일), `tests/ui_shots.gd`(세 함수의 바탕 — `_story_schedule` · `_knot_schedule` · `_ch1_schedule`, v2), `data/day_schedule.tres`(날 목록 98).
- 꼬리 판이 되풀이 의뢰 여섯(특히 `throw_match` · `throw_bet`)을 담는다: R06이 져 주기 의뢰를 고치면 100일 골든 셋과 — 1~14일차도 그 의뢰를 담으므로 — `OLD14` 골든 셋을 그 계획이 다시 쓴다(로드맵 2020 291줄의 꼴). 값은 그때의 나무(로드맵 표의 규칙 세션 칸 "아니오").

## 알림(막지 않음 — 보고서 4번에)

- 076c 전까지 실제 게임의 15일차 이후에는 되풀이 여섯과 다시 서는 이야기 · 장만 선다(머리 없는 날이 84일). 1장~5장의 문은 옛 값이라 지금처럼 17일차 무렵 끝난다. 손맛 판은 076c 끝이다(결정 2027).
- (v2) 075b~076b 사이에 실제 게임의 18일차 이후를 만져 보는 것은 페이스 판단의 근거가 되지 않는다(꼬리 판의 짜임은 임시이고 076b가 섞는다).
- (v2 — 075c에 넘김) 2052의 "날 · 단언 0줄 변경"은 일정의 바탕만 지킨다. 장 데이터 테스트(T249 ① · T257 ① · T259 ① 등)는 장 파일을 `load(HEARING_PATH)`처럼 직접 읽어 문턱(14 · 5 · 9 · 2 등)을 단언하고, ⑥ · ⑤의 `each.min_day + chapter_wait_days`는 실제 장 파일의 값과 `OLD14` 일정의 `_first_seen_day`를 섞는다. 075b에서는 두 값이 같아 녹색이지만 075c가 문 칸을 바꾸면 함께 떨어진다 — 075c가 그 자리를 `OLD_GATES`로 읽을지 새 값으로 고쳐 쓸지 정한다.
- 메인이 대신 고른 것: 2051(꼬리 판의 짜임과 차례), 2052의 넓힘(시험용 장의 바탕 · 실제 장 UI 장의 바탕 `_ch1_schedule`도 `OLD14` — 후자는 v2 T1의 (가)), 2053(`-Days` 기본 100 · 골든 날 수 N의 규칙), 2054(`storygold`는 OLD14, 새 `storygold100`). 꼭 사용자가 정해야 할 것은 없다.

## 검토 대응

- 1회차(v1 → v2): design APPROVE. tech T1(C2 뒤 `_ch1_schedule` 위의 15일차 이상 UI 장이 꼬리 판을 봐 V2 ①의 147 SAME이 깨짐) — (가)를 택함(메인 결정): 근거(새 줄), 범위 밖, 2052(새 줄 "실제 장 UI 장의 바탕"), C1 표의 `ui_shots.gd` 줄과 구현자 줄, V2 ①, 규칙 갈래에 알릴 파일, 알림을 고침.
