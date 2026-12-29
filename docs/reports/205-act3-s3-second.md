# 계획 205 — S3 ㄴ(에밀리오 · 오르솔라 · 비토리오) · 결과로 갈리는 오르솔라 (2026-12-29)

- 계획 `docs/plans/205-act3-s3-second.md` v1.1 · 가지 `story-130`(작업 폴더 `C:\godot\bravi-story120d`) · 결정 3272~3281 · 테스트 T488 · T489
- 검토 2회: 1회차 design APPROVE(권고 — 오르솔라 둘째 문단 "원 밖으로" → "다른 데로": 물러섬 금지로 읽히지 않게) · tech REVISE(T1 — T421 ④ 끝 표시의 닫힌 목록 `long_frame_tests.gd` 489행을 놓침) → 메인이 그 절만 고쳐 v1.1(권고 R-a · R-b · design 권고 받음) → 2회차 tech APPROVE · design 이전 승인 유지
- 커밋: 계획 a57e710a · C1 cb74301e · C2 253fb072 · C3 문서(이 보고서가 든 커밋)

## 1. 한 일

- **새 의뢰 여섯**(`data/commissions/variants/`) — 모두 짝(S2 · S0)과 **같은 판**, 글과 플래그 칸만 다름:

| 파일 | 의뢰인 · 판 | requires | 짝 |
|---|---|---|---|
| `draper_apron_s3` | 에밀리오 × 07 굴리엘모 — 부분 한마디 "깎을 건 깎지만 한 줄 난 몫은 제값이오. 고맙소." | `story.act.2` · `story.act.3` | `draper_apron_s2` |
| `legs_only_s3` | 오르솔라 × 02 브루노, excluded `story.end.draft.kept` — "원 안의 판이 춤으로라도 남는지 보려고요" | `story.act.2` · `story.act.3` | `legs_only_s2` |
| `legs_only_s3_kept` | 같은 판 — 10장 해냄의 손, "예외 한 줄을 원을 그려 보여 줄 거예요" | `story.act.2` · `story.act.3` · `story.end.draft.kept` | `legs_only_s3` |
| `first_blood_usurer_s3` | 비토리오 × 03 로렌초 — 해냄 "걸린 돈이 없으니 셈할 것도 없구려" | `story.act.2` · `story.act.3` | `first_blood_usurer_s2` |
| `first_blood_usurer_s3_pre_exam` | 위의 쌍둥이, excluded `knot.masterpiece` | `story.act.2` · `story.act.3` | `first_blood_usurer_s3` |
| `usurer_exam_s3` | 비토리오 — 대련 × 13 마르치아 | `knot.masterpiece` · `story.act.3` | `usurer_exam` |

- **기존 파일**: 여섯(`draper_apron_s2` · `legs_only_s2` · `legs_only_s2_kept` · `first_blood_usurer_s2` · `usurer_exam` · `first_blood_usurer_s2_pre_exam`)의 excluded 끝에 `story.act.3`.
- **꼬리** `data/days/tail_e1~7.tres`: 묶음 끝에 열여덟 칸(e1 1 · e2 2 · e3 1 · e4 4 · e5 3 · e6 4 · e7 3).
- **테스트**: `tests/story_tables.gd`(`DOOR_SLOTS`의 A · L · V · VX 줄에 `act3_*` 칸 · 새 칸 `act3_end_split: {flag, path}` — L 줄) · `character_tests.gd`(`act3_slot_problems` ⑥ ⑦ · 새 `act3_split_problems` · `s2_split_problems`의 끝 인자 `excluded` · T426 ⑧ 표본 · 새 **T489** — `stage_path_gaps` · `act3_client_gaps`) · `week2_frame_tests.gd`(`_act2_days_errors` · `_act3_line_errors` · 접기 · `_has_s3_copy`를 `contains("_s3")`로 · T487 ④ 목록 · `OPEN3_DRAFT` · 새 **T488**, 단언 22) · `chain_tests.gd`(`_same_duel_base`) · `stage6_tests.gd` · `score_script_tests.gd`(T490 열 줄 · `ROW_COUNT` 446 → 456) · 닫힌 표(`counter_art_` · `stage_` · `second_opponent_` · `seventh_opponent_` · `third_opponent_tests.gd`) · 의뢰 트리의 수 273 → 279(`provoke_` · `sequence_` · `timed_tests.gd`) · `long_frame_tests.gd`(T421 ④ 끝 표시 목록에 `story.end.draft.kept`).
- **골든**: `tests/golden/story_walk_500.txt`(250일차부터).
- **인물 노트**(C2): `docs/story/characters.md`(에밀리오 · 오르솔라 · 비토리오의 S3 줄을 〔판〕으로 · 나오는 판 칸) · `characters-audit.md`(205 줄 4 → 0 · 208 줄 22 → 23).
- **문서**: 결정 3272~3281 · `rules/commissions.md` · BACKLOG(204-4 닫음 · 203-6은 장 계획 207의 몫으로 열어 둠 · 205-1~5) · 로드맵 124 · 판 S-L-7 · PROGRESS · `CLAUDE.md` 9장 · 이 보고서.
- **`scripts/` · `data/opponents/` · `data/day_schedule.tres` 0줄 · 판정 값 0줄.**

## 2. 확인한 것 · 확인 못 한 것

**확인한 것**

- **V0**(고치기 전): `CHECK: OK` · `godot runs 0`(k1-7942d55).
- **V1**(k1-94cfb6e, check 부름 2): tests B · C · D ALL PASS, A는 **T489 ② 셋만**(emilio · orsola · vittorio의 S3 — 인물 노트 전의 예정된 실패) · storygold 42 · 100 same · storygold500만 DIFF(251째 줄 — always의 251일차 둘째가 `legs_only_s2_kept` → `legs_only_s3_kept`) · UI 104 DIFF 0.
- **V2**: 골든 다시 씀 — `golddays` 100일 셋 keys 0 · `story_walk_500` first 250 · keys 429 · `RESULT: OK`.
- **끝 확인 V3** `check -Full -Long`: **`CHECK: OK`** 열쇠 **k1-8e097e8**(C1 · C2를 든 트리, 부름 둘 · 11분 15초 — 첫 부름 9분 PARTIAL → 둘째 2분 OK). tests **514** ALL PASS(A 110 · B 143 · C 157 · D 95 · stats 9) · smoke · counter 30 · storygold 42 · 100 · 500 · storylong 3000 · opponent 57 · pattern 180 · UI 213 · `fail: -`. 둘째 부름의 트리는 C3 문서가 쓰인 뒤(dirty)였지만 열쇠는 같다 — 확인이 읽지 않는 문서뿐.
- **걷기**(V3의 storylong 로그):

| 볼 것 | always | half | halfb | fail | failhurt | declinekey | 판정 |
|---|---|---|---|---|---|---|---|
| 12장 첫날(`bandact` 막 3) | 250 | 250 | 250 | 310 | 310 | 250 | 204와 같음 |
| 창 241-270의 셈(`walkratio2`) | 4 | 4 | 4 | 7 | 7 | 3 | 204와 같음 |
| `walkfoeweek2` 최대 | 5 | 5 | 5 | 5 | 5 | 5 | 204와 같음(최대 5) |
| `walkfoeweek3` 최대 | 3 | 3 | 3 | 4 | 4 | 3 | 204와 같음(최대 4) |
| 오르솔라의 첫 S3 판 | 251 `legs_only_s3_kept` | 251 `legs_only_s3` | 251 `legs_only_s3_kept` | 310 `legs_only_s3` | 310 `legs_only_s3` | 251 `legs_only_s3` | 10장을 해낸 손만 `_kept` — 기대대로 |

  `digest,` 줄은 이 로그에 없어(걷기의 그 머리 줄은 `-Long` 묶음이 찍지 않는다) 250일차 목록은 `walk,` 줄의 앞 셋으로 읽었다. `INFO T424` 줄은 요약 · storylong 로그에서 찾지 못했다(배정 수는 자리 표와 T424 · T483 PASS로만 확인). `walkcameo`는 손마다 12줄 — 204 보고서에 견줄 값이 없어 견주지 않았다.

**확인 못 한 것**

- 창에서의 눈 · 손(사용자).
- 봇 띠 — 판 값 0줄이라 돌리지 않았다.

## 3. 계획과 다르게 한 것

1. **마르치아의 귀띔은 7단 문장**(결정 3280). `usurer_exam_s3` 첫 문단에 6단 "틈을 남기는" 문장이 아니라 "요즘은 칼로 내는 물음도 끝까지 다 읽고서야 답을 받는다 하오."(`anselmo_measure.tres` 19행 그대로 — 13은 202일차부터 7단). 로렌초 8단 문장은 데이터의 글자대로 "요즘은 칼을 한 번 더 거두었다 찌른다오."
2. **로렌초 S2의 남은 칸은 208로**(결정 3281). 201의 3237이 205에 배정한 `knot.dojo` 없는 손의 자노비 쪽 한 문장을 planner가 놓쳤고 작업 0이 찾았다. 그 문장은 `knot.dojo` 손에게 거짓이라 V · VX 줄을 한 번 더 가르는 사본 둘과 새 칸이 들고, 비토리오 사연은 이미 218자다. 노트의 꼬리표 `〔노트만 → 208〕`.
3. **인물 노트의 방향과 다르게 섰다**(계획 3274 · 3275의 고름). 오르솔라 S3의 "대련"은 다리 × 브루노 같은 판(대련 × 02 열쇠에 이미 둘이라 T404가 막음), 에밀리오의 "제값"은 판 값이 아니라 부분 한마디의 글이다.
4. V2 ⓓ(`-Long` 한 번)는 따로 돌리지 않고 끝 확인 `-Full -Long`에 합쳤다(인물 노트를 골든 쓰기와 나란히 고쳤다).
5. T488 ⑤ 표본은 `_schedule_with_day` 대신 바꾼 날 목록을 `_act3_line_errors`에 바로 넘긴다(T487 ⑤ ㄴ의 꼴).

## 4. 사용자가 결정해야 할 것 (모두 막지 않음)

- ① 오르솔라는 2막(103)에 이어 **또** 갈리는 사람이다(갈리는 장 · 물음은 다름 — 6장 끝 → 10장 끝).
- ② 세 사람의 S3은 **모두 같은 판 · 글만 다르다**(204의 이네스는 다른 판이었다).
- ③ 오르솔라의 S3은 노트 방향의 대련이 아니다(3275).
- ④ 에밀리오의 "제값"은 글로만 선다 — 부분이면 보수는 그대로 깎인다(3274).
- ⑤ 로렌초 S2의 남은 칸을 208로 넘겼다(3281).
- ⑥ 500일 골든이 250일차부터 다시 쓰였다. 100일 골든 셋은 그대로.
- ⑦ 판 S-L-7의 `-Day 310` 저장은 250일차 뒤의 꼬리 목록이 또 바뀌어, 명령을 다시 치면 새로 쓴다. 볼 거리는 `tools\play-story-ch1.ps1 -Day 250`.

## 5. 다음 작업 제안

- **206**(새 상대 20 — 202의 꼴, 구경꾼 앞의 칼, 곁 206b · 알림 — 로드맵 304행) · 곁 **202b**(젬마의 그림).
- 합친 수(205 뒤): tests 512 → **514** · `ROW_COUNT` 446 → **456** · 의뢰 트리 273 → **279** · 상대 19 · UI 213 · 장 12 · `ONE_OFFS` 54 · 일정 `load_steps` 463 · `R08F_SWAPPED` 22 · `NEW_FACES` 9 · `SAVE_DAYS` 27 · 이벤트 골든 76줄 · 져 주기 판 12(그대로) · 다음 결정 **3282** · 테스트 **T650**.

## 206 · 뒤 계획에 넘기는 것

- **206 · 207 · 208 · 209**: 250일차 뒤 머리 날 파일은 머리 + `tail_e`의 그 칸 차례(204 그대로). `tail_e`의 A · L · V · VX 묶음은 사본이 하나 · 둘 늘어 있다.
- **208**: 로렌초 S2의 남은 칸(3281 · BACKLOG 205-2), 204-2.
- **209 · 216**: 결과로 갈리는 사람을 더 세우려면 연계 밖 판의 사본 둘(3215) 또는 `act3_end_split` 칸.
- **212**: `tail_e2*` 여부, G · FB 자리의 1막 글(BACKLOG 205-1).
- **214 · 217**: 02 · 03 · 07 · 13에 3막 단을 두면 S3 사본의 귀띔 문장을 그 단 뒤 첫 판 꼴로 다시 본다(093-6).
- **222**: 엔딩 뒤 `tail_f*` — S3 사본의 excluded `story.interlude.3`과 `act3_end_split`의 4막 꼴.
- **BACKLOG**: 205-1(G · FB 자리의 1막 글) · 205-2(로렌초 S2 → 208) · 205-3(`usurer_exam`의 6단 귀띔) · 205-4(계획의 배정 표 대조) · 205-5(로렌초 7단 구절).

## 규칙 · 손맛 · 도구 갈래에 알릴 파일

- **규칙 갈래의 테스트**: `tests/score_script_tests.gd`(T490 열 줄 · `ROW_COUNT` 456 — 합칠 때 수를 더한다), 의뢰 트리의 수 279(`sequence_tests.gd` · `provoke_tests.gd` · `timed_tests.gd`).
- **표 · 이야기 테스트**: `tests/story_tables.gd`(`DOOR_SLOTS`의 `act3_*` · `act3_end_split`), `week2_frame_tests.gd`(`_act2_days_errors` · `_act3_line_errors` · 접기 · T487 ④ · T488), `character_tests.gd`(T426 ⑧ · `s2_split_problems` · T489), `chain_tests.gd` · `stage6_tests.gd` · `long_frame_tests.gd`(T421 ④), `counter_art_tests.gd` · `stage_tests.gd` · `second_opponent_tests.gd` · `seventh_opponent_tests.gd` · `third_opponent_tests.gd`.
- **골든**: `tests/golden/story_walk_500.txt`(250일차부터). 걷기 도구는 0줄.
- **데이터**: `data/days/tail_e1~7.tres`, `data/commissions/variants/`의 새 여섯 · 고친 여섯.

## 라운드 수와 최종 판정

- 검토 2라운드 — design APPROVE · tech APPROVE(v1.1).
- 최종 판정(끝 확인 V3): `CHECK: OK` k1-8e097e8 — 완료 기준 "되풀이 의뢰인 여섯 단계 넷"은 T489 PASS로 섰다.
