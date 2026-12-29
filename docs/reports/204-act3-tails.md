# 계획 204 — 3막 꼬리 `tail_e1~7` · S3 ㄱ (2026-12-29)

- 계획 `docs/plans/204-act3-tails.md` v2 · 가지 `story-130`(작업 폴더 `C:\godot\bravi-story120d`) · 결정 3262~3271 · 테스트 T487
- 검토 2회: 1회차 design REVISE(D1 — 가스파로 S3 사연의 "걸었소 / 걸기 전에" 모순) · tech REVISE(T1 — `_flags_stand`가 `story.act.3`을 날로 안 걸러 249일차 앞 시험이 깨짐 · T2 — `[story.act.3]`만 선 갈래에서 before와 S3 사본이 함께 섬 · T3 — T426 ⑧의 기존 같음 단언 셋) → 새 planner가 v2(T2는 길 (가) — S3 사본의 requires = 대신하는 판의 requires + `story.act.3`) → 2회차 design APPROVE · tech APPROVE
- 커밋: 계획 v2 6e7185b7 · C1 acfc31fe · C2 25e85f67 · C3 문서(이 보고서가 든 커밋)

## 1. 한 일

- **새 의뢰 다섯**(`data/commissions/variants/`):

| 파일 | 의뢰인 · 판 | requires | 사연 |
|---|---|---|---|
| `throw_match_s3` | 이네스 × 08 코르넬리아 — 칼 든 손 `target_part` 4 · `graze_penalty` 0 · `hit_penalty` 30(유효타만) · court · 자세 7 · 3 · 40 + 20 | `story.act.2` · `story.act.3` | 237자 |
| `throw_bet_s3` | 가스파로 × 01, S2와 같은 판 | `story.act.2` · `story.act.3` | 206자 |
| `milliner_hold_s3` | 클라라 × 06 버티기, S2와 같은 판 | `story.act.2` · `story.act.3` | 244자 |
| `milliner_hold_s3_pre_mask` | 위의 쌍둥이(글 · 판 값 글자까지 같음), excluded `knot.carnival` | `story.act.2` · `story.act.3` | 244자 |
| `clara_mask_s3` | 클라라 × 11 머리, `knot.inn`을 묻지 않음 | `knot.carnival` · `story.act.3` | 201자 |

- **기존 파일**: S2 쪽 여덟(`throw_match_s2` · `throw_bet_s2` · `milliner_hold_s2` · `milliner_hold_s2_pre_mask` · `clara_mask` · `clara_mask_s1_kept` · `clara_mask_s1_failed` · `clara_mask_s2`)의 excluded 끝에 `story.act.3` · `draper_proxy`에 requires `diamante_met`.
- **꼬리** `data/days/tail_e1~7.tres`: `tail_d`의 차례 + 이네스 · 가스파로 · 클라라 자리 끝에 S3 사본, e5의 가스파로 자리는 `bet_witness`(람베르토, `lamberto_met`), e6의 에밀리오 자리는 `draper_proxy`(디아만테, `diamante_met`), `base_guests` 5.
- **일정** `data/day_schedule.tres`: 250~518일차 269칸이 `tail_e`(250일차 = e5), 249일차까지 0자, `load_steps` 456 → 463.
- **테스트**: `tests/story_tables.gd`(`TAIL_E_FROM` 250 · `DOOR_SLOTS` 네 줄의 `act3_*` 칸 · `CROSSOVER` 19줄) · `week2_frame_tests.gd`(T189 ③ · T409 · 접기 · `_flags_stand`의 막 표시 일반 규칙 · `_act3_line_errors` · `_act3_gated_paths` · 새 T487 ①~⑥ · `OPEN3`) · `character_tests.gd`(T426 ⑧ — 셋의 끝 인자 `act3_gate`, 새 `act3_slot_problems` ①~⑤) · `chain_tests.gd`(T404 `_same_duel_base` · T428 · T429) · `stage6_tests.gd` · `long_frame_tests.gd`(T420 · T430 ⑥b) · `score_script_tests.gd`(T490 여덟 줄) · 의뢰 트리의 수(`sequence_` · `provoke_` · `timed_tests.gd`) · 닫힌 표(`counter_art_` · `stage_` · `second_opponent_` · `sixth_opponent_` · `eighth_opponent_` · `audio_tests.gd` · `commission_tests.gd` T533 ④ 11 → 12) · `tests/impact.psd1`(`hand-act2-tails`의 Glob).
- **걷기 도구 · 골든**: `tests/story_walk.gd`(`ACT3_FOE_WINDOW` · `walkfoe,<손>,250-349` · `foe_week_window_lines`의 끝 인자 `kind`) · `story_walk_main.gd`(`walkfoeweek3`) · `run_story_walk.ps1`(거름) · `tests/golden/story_walk_500.txt`(250일차부터).
- **문서**: 결정, `rules/commissions.md` · `rules/day-and-reputation.md`, BACKLOG(113b-1 닫음 · 112b-1 3막 몫 닫음 · 204-1~7), 로드맵 124, 판 S-L-7, PROGRESS, 인물 노트 · 자리 표.
- **`scripts/` · `data/opponents/` 0줄 · 판정 값 0줄.**

## 2. 확인한 것 · 확인 못 한 것

**확인한 것**

- **V1 첫 check `FAIL`**: 닫힌 표 둘(T78 — `throw_match_s3`의 상대 기대가 01 · T533 ④ — 져 주기 판 12, 기대 11)과 예정된 storygold 500(250째 줄 앞뒤) → 표를 한 줄씩 고침.
- **V2**: 골든 다시 씀(`RESULT: OK` — `golddays` first 250 · last 500 · keys 323, 100일 골든 셋 keys 0) · `check -Long` `CHECK: OK` 열쇠 **k1-dcc3f15**(tests fast 430 ALL PASS · stats 2 · storygold 42 · 100 · 500 · storylong 3000 OK · UI 104 same).
- **걷기**(`-Long`):

| 손 | 12장 첫날 | `walkratio2,241-270` 손으로 짠 판 | `walkfoeweek3` 최대 |
|---|---|---|---|
| always | 250 | 4 | 3 |
| half | 250 | 4 | 3 |
| halfb | 250 | 4 | 3 |
| declinekey | 250 | 3 | 3 |
| fail | 310 | 7 | 4(15, 창 262) |
| failhurt | 310 | 7 | 4(15, 창 262) |

  - 첫날 · `walkratio2`는 203과 같다.
  - `walkfoeweek2` 최대 5(06, 창 99 — fail 손은 02 창 108).
  - `walkfoe,always,250-349`: 02 43 · 01 42 · 11 30 · 12 29 · 14 29 · 03 28 · 06 28 · 07 28 · 05 14 · 13 14 · 15 14 · 19 1(08 · 16 · 17은 앞 셋에 0 — 넷째 뒤라서).
  - 250일차 always의 목록: `posted_nino` · `draper_gown_s1_paid` · `clara_mask_s3` · `first_blood_usurer_s2` · `bet_witness` · `legs_only_s2_kept` · `throw_match_s3`.
  - `bandfinal`은 EARLY(203~218 사이의 정상).
- **끝 확인 V3** `check -Full -Long`: 첫 판 `FAIL` — T423 하나(C2가 디아만테 절의 "나오는 판" 칸에 문 이름 `diamante_met`를 백틱으로 적어 시험이 경로로 읽음 → 백틱 없는 말로 고침). 둘째 판 **`CHECK: OK`** 열쇠 **k1-7942d55**(tests **512** ALL PASS — A 109 · B 142 · C 157 · D 95 · stats 9, smoke · counter 30 · storygold 42 · 100 · 500 · storylong 3000 · opponent 57 · pattern 180 · UI 213, `fail: -`). 그 뒤는 확인이 읽지 않는 문서뿐이다.
- 확인은 모두 verifier가 돌렸다(세션 모델이 Fable — `workflow.md`).

**확인 못 한 것**

- 손맛 — 이네스 S3 × 코르넬리아 8단은 사람이 안 쳐 봤다(판 S-L-7의 볼 거리).
- 봇 단계 없음(새 의뢰는 대본 채점 줄만).
- 새 UI 장 0(눈 판정 없음).

## 3. 계획과 다르게 한 것

1. **이네스 S3의 사연**(결정 3271 — 검토 뒤의 고침). 계획 3264는 "칼 든 손 · 스침도"라 부르며 `graze_penalty = 0`을 적었고 초안 사연은 "스치기만 해도 돼요"였다. `TargetPartCondition`은 지정 부위에 유효타가 있어야 끝나고 `graze_penalty` 0은 "유효타만 본다"(스침은 어디든 셈하지 않음)라 그 문장은 어느 값으로도 참이 아니다(작업 0 ⑳). 값(0 · 30)은 계획대로 두고 둘째 문단을 "이의는 대리인 판으로 받는대요. 도장 찍는 손등에 한 줄을 내 주세요. 스치는 건 어디든 셈하지 않는대요. 다른 데를 깊이 베면 이의가 무효예요."로 고쳤다. "손에"는 T572의 부위 낱말에 없어 "손등에".
2. **클라라 M의 S3 귀띔**: 베아트리체 8단(다시 내민 베기)의 3인칭 귀띔 문장이 데이터에 없어(작업 0 ⑬) 계획의 물러설 길대로 S2의 7단 문장 "그 여자는 처음 내민 칼이 진짜일 때가 있대요."를 썼다.
3. 작업 0의 닫힌 목록이 놓친 표 — 본뜬 S2 파일 이름을 하나씩 적은 표 여섯과 T533의 수. 구현자 B가 넷을 짚고 V1이 둘을 잡았다.
4. T487 ④는 "넷째가 VX 묶음"을 `usurer_exam` · `first_blood_usurer_*` 가운데 하나로, ⑤ ㄱ은 `draper_proxy`를 `legs_only*` 마지막 칸 바로 뒤에 꽂는 꼴로, ⑤ ㄴ · ㄷ은 `duplicate()` 사본에 `set_path_cache`(이 저장소에서 처음 쓰는 메서드 — Godot 4.7.2에서 통과)로.
5. `CROSSOVER` 19줄(작업 0 ㉑ — 08 · 16 · 17이 처음으로 꼬리에 서서 T238이 요구, 결정 번호는 08의 줄 3264 · 16과 17의 줄 3267).
6. T490 줄은 판 넷 × 둘 = 여덟(쌍둥이는 S2 쌍둥이처럼 줄 없음).
7. 구현을 셋(데이터 / 표 · 테스트 / 걷기 도구)으로 나눠 나란히 돌렸다(계획은 한 구현자에게 한 번에).

## 4. 사용자가 결정해야 할 것 (모두 막지 않음)

- ① 골든은 `story_walk_500.txt`만 **250일차부터** 다르다. 100일 골든 셋 · 이벤트 골든 76줄 · UI 213장은 그대로.
- ② 테스트(T420 · T189 · T409)가 250~518일차 칸을 "`day_` 파일이면 건너뜀, 아니면 `tail_eK`"로 본다. 뒤 계획이 250일차 뒤에 머리 날 파일을 넣을 때는 머리 + `tail_e`의 그 칸 차례를 싣는다.
- ③ 이네스의 S3은 **다른 판**이다 — 져 주기 × 바르톨로가 아니라 칼 든 손 × 코르넬리아로, 처음으로 오라버니가 아니라 제 일을 들고 온다. 3막 손에게는 이네스 자리의 져 주기가 사라지고 져 주기는 가스파로 자리에만 남는다.
- ④ 112b-1은 3막에서만 닫힌다 — `knot.carnival`은 있고 `knot.inn`이 없는 손은 3막에 클라라의 가면 자리에서 S3를 본다. 2막 창의 틈은 다시 열지 않는다.
- ⑤ 판 S-L-7의 `-Day 310` 저장은 250~309일차의 꼬리가 바뀌어 소지금 · 평판이 달라질 수 있다 — 명령을 다시 치면 새로 쓴다.
- ⑥ **이네스 S3의 조건 문장을 검토 뒤에 메인이 고쳤다**(3271 — 유효타만). "스침으로 끝나도 되는 판"이라는 계획의 뜻은 조건의 꼴에 없어 못 섰다. 되돌리기 쉽다(파일 하나 · T490 두 줄). BACKLOG 204-1.
- ⑦ 클라라 M S3의 귀띔은 7단 문장이다(BACKLOG 204-3).
- 여전히 기다리는 것: 판 S-L-7 · 판 S-L-6.

## 5. 다음 작업 제안

- **205**(S3 ㄴ — 에밀리오 · 오르솔라 · 비토리오 S3, 결과로 갈리는 사람 하나 이상, 로드맵 303행) · 곁 **202b**(젬마의 그림).
- 합친 수(204 뒤): tests 511 → **512** · `ROW_COUNT` 438 → **446** · 의뢰 트리 268 → **273** · 상대 19 · UI 213 · 장 12 · `ONE_OFFS` 54 · 일정 `load_steps` 456 → **463** · `R08F_SWAPPED` 22 · `NEW_FACES` 9 · `SAVE_DAYS` 27 · 이벤트 골든 76줄(그대로) · 다음 결정 **3272** · 테스트 **T488**.

## 205 · 뒤 계획에 넘기는 것

- **205**: A(`draper_apron`) · L(`legs_only` — `s2_end_split` 사본도 거르기의 규칙에 든다) · V · VX 줄에 `act3_*` 칸을 달고 사본을 `tail_e`에 싣는다(3263의 꼴 — T426 ⑧ · T487이 그대로 본다). "결과로 갈리는 사람"은 205. 작업 0의 Grep은 BACKLOG 204-4.
- **207 · 208 · 209**: 250일차 뒤 머리 날 파일은 머리 + `tail_e`의 그 칸 차례(T409 ⑤ 창 250~518). 머리 상대가 그날 꼬리 앞 둘에 없게(2976의 꼴).
- **208**: 바르톨로가 칼을 맡긴 뒤의 가스파로 S3(BACKLOG 204-2).
- **212**: `tail_e2*` 여부(판 S-L-8 ③), BACKLOG 204-2.
- **222**: `milliner_sleeve`의 꼬리 자리(문 `gemma_met`), 엔딩 뒤 `tail_f*`(S3 사본 excluded `story.interlude.3` — 3263의 칸에 `act4`를 더하는 꼴이 될 수 있음).
- **BACKLOG**: 204-1(이네스 S3의 조건) · 204-2(가스파로 자리) · 204-3(베아트리체 8단 귀띔) · 204-4(닫힌 목록) · 204-5(`_flag_sets`의 새 얼굴 문) · 204-6(이네스 S3은 여섯째 자리) · 204-7(늦은 단과 `LATE_TIERS`).

## 규칙 · 손맛 · 도구 갈래에 알릴 파일

- **규칙 갈래의 테스트**: `tests/score_script_tests.gd`(T490 여덟 줄 · `ROW_COUNT` 446 — 합칠 때 수를 더한다), 의뢰 트리의 수 273(`sequence_tests.gd` · `provoke_tests.gd` · `timed_tests.gd`), `tests/commission_tests.gd`(T533 ④ 12).
- **표 · 이야기 테스트**: `tests/story_tables.gd`(`TAIL_E_FROM` · `DOOR_SLOTS`의 `act3_*` · `CROSSOVER`), `week2_frame_tests.gd`(T189 ③ · T409 · 접기 · `_act3_line_errors` · T487), `long_frame_tests.gd`(T420 · T430), `chain_tests.gd`(T404 · T428 · T429), `character_tests.gd`(T426 ⑧), `stage6_tests.gd`, `counter_art_tests.gd` · `stage_tests.gd` · `audio_tests.gd` · `second_opponent_tests.gd` · `sixth_opponent_tests.gd` · `eighth_opponent_tests.gd`, `tests/impact.psd1`.
- **걷기 도구 · 골든**: `tests/story_walk.gd` · `story_walk_main.gd` · `run_story_walk.ps1`(`walkfoeweek3`), `tests/golden/story_walk_500.txt`(250일차부터).
- **데이터**: `data/day_schedule.tres`(250~518 칸 — 손으로 합침), `data/days/tail_e1~7.tres`, `data/commissions/variants/`의 고친 아홉.
