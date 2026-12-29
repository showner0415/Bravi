# 계획 204 — 3막 꼬리 `tail_e1~7` · S3 ㄱ(이네스 · 클라라 · 가스파로) · 3막 창의 상대 줄

- 계획 번호: 204 · 버전 **v2** · 2026-12-29
- v2 고침(1회차 검토): **D1** — 가스파로 S3을 걸기 전으로(3265 본문 · 글의 초안 `throw_bet_s3` · 노트 줄 gasparo S3). **T1** — `_flags_stand`가 막 표시를 날로 거름(3268 새 줄 · 작업 5 · V1 기대 · 위험 R2). **T2** — 길 (가): S3 사본의 requires는 대신하는 판의 requires + `act3_gate`(3263 칸 · 까닭, 3264 · 3266의 requires, 3268 T426 ⑧ ①② · T487 ③ (바)). **T3** — T426 ⑧의 자리 1434~1499와 기존 같음 단언 셋의 고침(3268 T426 ⑧ · 작업 0 ⑦ · 작업 5). 비차단(design): `clara_mask_s3` 첫 문장 · "처음으로" 바꿈, 이네스 S3에 코르넬리아 8단 한 문장, 고친 사연의 글자 수(글의 초안 머리 · 위험 R4).
- 개발 단계: 6단계 뒤의 메인 스토리 묶음(진행 중 ①, 3막 「칼 없는 법」)이고 9장의 새 단계가 아니다. 로드맵 `docs/plans/124-act3-roadmap.md` 차례표 302행(204 줄). 그림 0장. "메인이 대신 고름" 묶음이라 고름은 결정 번호로 적는다.
- 작업 나무: `C:\godot\bravi-story120d`, 가지 `story-130`(203 끝 위). 이 계획의 모든 경로는 그 나무 아래다. 세션 폴더 `C:\godot\bravi`는 읽지도 고치지도 않는다.
- 번호: 결정 **3262~3270**, 테스트 **T487**(다음 빈 결정 3271 · 다음 빈 테스트 T488). 작업 0이 겹치면 다음 빈 번호.
- `scripts/` **0줄** · 판정 값 0줄이 기대다. 고칠 곳이 `scripts/`에서 나오면 멈추고 메인이 고른다.

## 사용자 결정 필요

막는 것은 없다. 아래는 메인이 대신 고르고(결정 번호) 보고서 4번에 알림으로 적는다.

- **알림 ① 골든**: `tests/golden/story_walk_500.txt`만 **250일차부터** 다르다. 100일 골든 셋 · OLD14 · 이벤트 골든 76줄 · UI 213장은 그대로가 기대다.
- **알림 ② 머리 날 단언**: T420 · T189 · T409가 250~518일차 칸을 "`day_` 파일이면 건너뜀, 아니면 `tail_eK`"로 본다. 뒤 계획(207 · 208 · 209 …)이 250일차 뒤에 머리 날 파일을 넣을 때는 머리 + `tail_e`의 그 칸 차례(T409 ⑤ — 창 250~518)를 싣는다.
- **알림 ③ 이네스의 S3은 다른 판이다(3264)**: 져 주기 × 바르톨로가 아니라 **칼 든 손 · 스침도 × 08 코르넬리아** — 처음으로 오라버니가 아니라 제 일(제가 자은 실 꾸러미)을 들고 온다. 3막 손에게는 이네스 자리의 져 주기가 사라지고(이레에 다섯 자리), 져 주기는 가스파로 자리 셋만 남는다.
- **알림 ④ 112b-1은 3막에서만 닫힌다(3266)**: `knot.carnival`은 있고 `knot.inn`이 없는 손은 3막(250일차~)에 클라라의 가면 자리에서 S3(`clara_mask_s3` — 여관 · 6단의 까닭을 말하지 않음)을 본다. 2막 창(122~249일차)에서 그 손이 1막 · 막간 글을 보는 틈은 다시 열지 않는다(로드맵 3213 그대로 — 받아들임).
- **알림 ⑤ 판 S-L-7의 저장**: `-Day 310` 저장은 250~309일차의 꼬리가 바뀌어 소지금 · 평판이 달라질 수 있다. 이미 사용자에게 넘겼으면 C3에서 다시 만든다(작업 0 ⑲).

## 근거

- **로드맵 124**: 302행(204 — `tail_e1~7`(250~) · 113b-1 · 112b-1 · 이네스 · 클라라 · 가스파로 S3(3213), 3막 창 `walkfoe` / 완료 기준 T192 · T409 ④ · T420 PASS · `walkfoeweek2` ≤ 6 · 500일 골든 250~만 다름 / 검토 둘 / 알림 골든 · 머리 날 단언). 163~169행(3213 — 250일차부터 `tail_d*` → `tail_e1~7`, 한 꼬리 안에 S2 사본 `excluded ["story.act.3"]`과 S3 사본 `requires ["story.act.3"]`, `draper_proxy` · `bet_witness`, 112b-1은 S3 사본을 `story.act.3`만으로, S3 사본은 여섯마다 1~2 · 첫 문단은 S2를 못 받은 손에게도 말이 되게, 되풀이 의뢰인은 장의 열쇠 · 곁에 쓰지 않음, 나눔 204 = 꼬리 · 이네스 · 클라라 · 가스파로). 208 · 209행(S3 사본 6~12, 꼬리 세트 7). 327행(꼬리는 첫 장 바로 뒤). 346 · 347 · 358행(받는 BACKLOG). 427행(R2 "칙령의 날"의 되풀이 — 같은 꼴이 판으로 다섯을 넘지 않음).
- **203 보고서** 84~92행: 12장이 쓴 날 249(열림) · 250(늘 해냄 열쇠) · 310(늦어도). 꼬리는 250일차부터 12장 열쇠와 같은 날에 서고 머리 판 자리는 장 열쇠가 먼저(250일차 늘 해냄 목록 = `posted_nino` · `draper_gown_s1_paid` · `clara_mask_s2` — 이 계획 뒤 셋째가 `clara_mask_s3`). 창 241-270의 손으로 짠 판 늘 해냄 4/90은 208 · 208c의 몫. `milliner_sleeve`의 꼬리 자리는 222.
- **BACKLOG**: 113b-1(1201행 — `draper_proxy` 에밀리오 자리 + `requires_flags ["diamante_met"]`(2820의 꼴 — before 사본 없음), `bet_witness` 가스파로 자리), 112b-1(1104행 — `knot.carnival`만 있는 손의 c7 자리 ④, 셋째 사본은 `story.act.2`만으로 서고 여관 · 6단을 말하지 않음. 3막에서 받는 길은 계획이 정함), 093-6(750행 — 날로 오르는 단의 까닭 글은 플래그 없는 손에도 말이 되게), 096d2-2(866행 — c7 문 자리의 경위), 113b-2(1202행 — `feather_cut` d7 → d1 이틀, 비차단 · 그대로 둠).
- **데이터에서 읽은 것**(계획을 쓸 때):
  - `data/days/`에 250일차 뒤 머리 날 파일이 없다(마지막 `day_248`). 250~518일차는 모두 꼬리 칸이다 — n일차 칸 = `tail_?((n − 15) % 7 + 1)`, 250 = 5번 · 251 = 6 · 252 = 7 · 253 = 1 · 254 = 2 · 255 = 3 · 256 = 4. `loop_from` 512 = 1번 칸.
  - `tail_d1~7`의 묶음 차례(파일의 `commissions`, 113b 2974 + 120d2의 `draper_gown_s1_paid`): d1 DD · BH · F · U · A · TM, d2 G · L · U · TB · M · TM, d3 FB · BHH · S · DS · V · M, d4 A · L · V · S · TB · F, d5 G · CM · V · TB · L · TM, d6 BHH · L · CM · VX · A · TM, d7 DS · VX · F · TB · A · TM. 기호는 113b 2974 표(DD `dance_dawn` 15 · BH `bet_head` 07 · F `feather_cut` 01 · U `usurer_hand` 06 · A `draper_apron_*` 07 · TM `throw_match_pre_act2`/`_s2` 01 · G `first_blood_pre_gown`/`draper_gown`/`_s1_paid` 01·12 · L `legs_only_*` 02 · TB `throw_bet_pre_act2`/`_s2` 01 · M `milliner_hold_pre_act2`/`_s2` 06 · FB `first_blood` 01 · BHH `bet_head_pre_hand`/`bet_hand` 07·14 · S `sister_hat` 묶음 06 · DS `dance_shove` 묶음 07 · V `first_blood_usurer_pre_act2`/`_s2` 03 · VX `first_blood_usurer_pre_exam`/`usurer_exam`/`first_blood_usurer_s2_pre_exam` 03·13 · CM `milliner_hold_pre_mask`/`clara_mask` 셋/`clara_mask_s2`/`milliner_hold_s2_pre_mask` 06·11).
  - S2 사본의 플래그: `throw_match_s2` · `throw_bet_s2` · `milliner_hold_s2` requires `story.act.2`(excluded 없음), `milliner_hold_s2_pre_mask` requires `story.act.2` · excluded `knot.carnival`, `clara_mask_s2` requires `knot.carnival` · `knot.inn`. `clara_mask` 묶음 셋의 excluded에 `knot.inn`(2943). before(`*_pre_act2` · `milliner_hold_pre_mask`)는 excluded에 `story.act.2`가 있어 3막 손에게 이미 서지 않는다.
  - `draper_proxy`(16 디아만테, 다리 · 광장, 에밀리오)는 플래그 칸이 없다. `bet_witness`(17 람베르토, 칼 든 팔 · 뒷골목, 가스파로)는 이미 requires `lamberto_met`. `diamante_met`은 7장 열쇠 `purse_nella`의 `sets_flags`, `lamberto_met`은 8장 곁 `league_leandro`의 `sets_flags`. 16 끝 단 192일차 · 17 끝 단 248일차 · 둘 다 `LATE_TIERS`에 없음.
  - `tests/story_tables.gd`: `DOOR_SLOTS`(201~226행 — 열 줄, 막 문 `act_gate`/`act_copy`/`act_same_as` · 늦은 문 `late_gate`/`late_copy` · 갈림 `s2_end_split`), `NEW_FACES`(188행), `TAIL_D_FROM := 139`(235행).
  - `tests/week2_frame_tests.gd`: `_tail_breadth_errors`(1706~ — T409 ① 접은 의뢰 6 · 의뢰인 하나씩 · ② `RECURRING_WIDE` 둘 이상 · ③ 날 파일의 거르지 않은 앞 세 칸에 01~03 밖 · ④ 새 얼굴 판의 문 · 끝 단(늦은 단 수만큼 뺌) · ⑤ 머리 날 = 머리 + 그 칸 꼬리 · ⑥ 앞 셋 져 주기 없음), `_door_slot_of`(1800) · `_door_gate_of`(1816) · `_wide_stems`(1844) · `_folded_copies`(1856), T409 창(1885~1895 — tail_d는 `[TAIL_D_FROM, 245]`), `_act2_days_errors`(1495 — `extra_flags`가 있으면 그 표시를 더한 갈래만), `_act_line_errors`(1643 — 막 문 줄만 봄), T467(1584~1635 — 이 계획 T487의 본), T481(1580 — `_act2_days_errors(241, 250)`), T189 ③ 창(460~474행).
  - `tests/long_frame_tests.gd` 271행(T420 ② 접두 식), T430(286~ — 걷기 순수 함수, ⑥ `walkfoeweek2`). `tests/story_walk.gd` 888행 `ACT2_FOE_WINDOW := ["99-198", 99, 198]` · 1152행 `foe_week_window_lines` · 749 · 750행 `ACT3_RATIO_WINDOWS`(골든 밖), `tests/story_walk_main.gd` 295 · 299 · 301행(부름), `tests/run_story_walk.ps1` 89행(줄 거름 — `walkfoeweek2,`까지).
- **인물 노트**(`docs/story/characters.md`): ines S3 70행 · clara S3 84행 · gasparo S3 98행이 〔노트만 → 204〕. 자리 표 `characters-audit.md` 139행(204 — 칸 3). gasparo S0 95행은 `bet_witness`를 "일정 밖 · 연습 화면에서만"으로 적는다.
- **규칙**: `docs/rules/commissions.md` 133행(되풀이 사본 · 문 자리 · 2막 꼬리 · c7 막 문 · 늦은 문), `docs/rules/day-and-reputation.md` 20행(날의 목록 — `tail_d` 139일차부터). 사연 280자 · 문단 둘(T117), 버릇 귀띔은 첫 문단, 사연만으로 조건을 전부(T572 · T601 · T609), 정산 56자 · 흥정 44자, 숫자 · 큰따옴표 · "치료비" · "어제" 없음(T349). 되풀이 판에는 덧조건 · 덤 주문을 얹지 않는다(2963).
- **확인 길**: 세션 모델이 Fable이라 메인은 `check.ps1`을 직접 돌리지 않고 verifier에게 한 명령으로 넘긴다. 믿는 바탕 `check -Full -Long` OK 열쇠 **k1-d9f0e58**(그 뒤는 문서 커밋뿐 — V0은 따로 재지 않는다). 새 의뢰(사본 포함)는 봇 단계 대신 T490 대본 채점 줄.

## 목표와 범위

이번 작업으로 확인할 결과:

1. **250~518일차의 꼬리가 `tail_e1~7`이다**(3262): `data/days/tail_e1~7.tres`(새)가 `tail_d`의 차례를 그대로 잇고, 바뀌는 칸은 아래 2 · 3뿐이다. 1~249일차의 칸 · `tail_d*` · 머리 날 파일은 0줄. `loop_from` 512는 `tail_e1` 자리.
2. **3막 문 자리**(3263): 이네스(TM — e1 · e2 · e5 · e6 · e7) · 가스파로(TB — e2 · e4 · e7) · 클라라(M — e2 · e3, CM — e5 · e6)의 자리에서 `story.act.3`이 선 손에게 S3 사본이, 없는 손에게 지금의 S2(또는 1막 · 막간) 글이 선다. 한 갈래에 한 사본만 선다.
3. **S3 사본 다섯**(3264~3266): 이네스 `throw_match_s3`(칼 든 손 · 스침도 × 08 — 처음으로 제 일), 가스파로 `throw_bet_s3`(같은 판 — 칙령의 날 마지막 배당판), 클라라 `milliner_hold_s3`와 그 쌍둥이 `milliner_hold_s3_pre_mask`(같은 판 · 같은 글 — 기록되는 겨룸의 의뢰서 · 증인 칸에 처음 제 이름) · `clara_mask_s3`(같은 판 — 가면 판, `knot.carnival`만으로 섬). 112b-1이 3막에서 닫힌다.
4. **새 얼굴 둘이 꼬리에 든다**(3267): `draper_proxy`(16)가 e6의 에밀리오 자리(A 대신), `bet_witness`(17)가 e5의 가스파로 자리(TB 대신). `draper_proxy`에 `requires_flags ["diamante_met"]`. 113b-1이 닫힌다.
5. **테스트가 다섯째 세트와 3막 문 자리를 안다**(3268): `TAIL_E_FROM := 250`, T420 · T189 ③ · T409(창 250~518) · T428 · T429 · T426 ⑧ · T404 · stage6의 접기가 `tail_e`와 `act3_*` 칸을 알고, 새 **T487**이 250~256일차를 2막 갈래와 3막 갈래로 T406 꼴에 돌리고 실제 사본 · 어김 표본을 단언한다.
6. **3막 창의 상대 줄**(3269): 걷기 도구에 `walkfoe,<손>,250-349,…`와 `walkfoeweek3`(250~349일차의 7일 미끄럼 창)를 더한다(골든 밖). 손 여섯 모두 `walkfoeweek2` ≤ 6(99~198 — 그대로)이고 `walkfoeweek3` ≤ 6.
7. **골든은 250일차부터만 다르다**: `golden_day_diff -MinDay 250 -SkipFrame`이 `RESULT: OK`(250 앞 다른 열쇠 0). 12장 첫날(`bandact` 막 3 첫 줄) 여섯 · `walkcameo` · 창 241-270 늘 해냄 셈이 203 보고서 표와 같다.
8. **장 밖은 그대로**: `scripts/` 0줄. 데이터는 새 의뢰 다섯 · 새 날 파일 일곱 · `day_schedule.tres` · 기존 의뢰 아홉의 플래그 칸뿐(글 · 판 값 0줄).

**범위 밖**: 에밀리오 · 오르솔라 · 비토리오의 S3과 "결과로 갈리는 사람"(205 — 3263의 칸을 그대로 씀), 2막 창의 112b-1 틈(받아들임), `milliner_sleeve`의 꼬리 자리(222), 둘째 세트 `tail_e2*`(212), 엔딩 뒤 꼬리 `tail_f*`(222), 창 241-270 · 271-300의 손으로 짠 판(208 · 208c · 209), 3막 늦은 단(3214 — 그 계획들), 113b-2(비차단).

## 설계 결정

### 3262. `tail_e1~7` = `tail_d`의 차례 + 3막 문 자리 + 새 얼굴 둘, 250~518일차 전부(**메인이 대신 고름**)

- 이름 `tail_e1~7`(b · c · d 다음 글자, 로드맵 그대로). 일정의 ext_resource id `te_1`~`te_7`. 250일차부터 518일차까지 꼬리 칸 전부(번갈음 없음 — 2973과 같은 까닭). 250 앞에 `story.act.3`이 서는 손은 없다(12장 `min_day` 250 — 249일차 폐점에 열림이 서도 다음 날이 250).
- **앞 셋은 `tail_d`와 같다**: 바뀌는 칸이 모두 넷째 뒤이거나(S3 사본 · `draper_proxy` · `bet_witness`) 같은 자리의 사본(e5 · e6의 CM)이라, 갈래마다 보는 앞 셋의 상대가 `tail_d`와 같다 — 113b가 고른 빈도(2974)를 그대로 잇고, `walkfoeweek3`이 `walkfoeweek2`의 결과 비슷해야 한다(3269).
- 차례(★ = 이 계획이 바꾼 칸, 묶음 안 파일 차례 그대로):

| 파일 | 칸 1~6 | 바뀐 것 |
|---|---|---|
| `tail_e1` | DD · BH · F · U · A · TM★ | TM 뒤에 `throw_match_s3` |
| `tail_e2` | G · L · U · TB★ · M★ · TM★ | TB 뒤 `throw_bet_s3`, M 뒤 `milliner_hold_s3`, TM 뒤 `throw_match_s3` |
| `tail_e3` | FB · BHH · S · DS · V · M★ | M 뒤 `milliner_hold_s3` |
| `tail_e4` | A · L · V · S · TB★ · F | TB 뒤 `throw_bet_s3` |
| `tail_e5` | G · CM★ · V · **BW** · L · TM★ | CM 끝에 `clara_mask_s3` · `milliner_hold_s3_pre_mask`, TB 자리에 `bet_witness`, TM 뒤 `throw_match_s3` |
| `tail_e6` | BHH · L · CM★ · VX · **DP** · TM★ | CM 끝에 `clara_mask_s3` · `milliner_hold_s3_pre_mask`, A 자리에 `draper_proxy`, TM 뒤 `throw_match_s3` |
| `tail_e7` | DS · VX · F · TB★ · A · TM★ | TB 뒤 `throw_bet_s3`, TM 뒤 `throw_match_s3` |

- **검산**(손으로 — T409 · T487이 기계로 다시 본다. 틀은 조건 클래스 + `target_part`):
  - ① 꼬리마다 의뢰인 여섯이 하나씩(e5 가스파로 = BW, e6 에밀리오 = DP), 접은 의뢰 6(3268의 접기).
  - ② `RECURRING_WIDE`: `draper_apron` e1 · e4 · e7(3), `bet_head` e1 · e3 · e6(3 — BHH의 before), `dance_shove` e3 · e7, `sister_hat` e3 · e4, `milliner_hold` e2 · e3 · e5 · e6, `usurer_hand` e1 · e2 — 모두 둘 이상.
  - ③ 날 파일의 거르지 않은 앞 세 칸은 `tail_d`와 같다(e5 · e6의 앞 세 칸은 바뀐 칸 앞) — 일곱 모두 01~03 밖 하나 이상.
  - ④ 새 얼굴 판의 문: DP `diamante_met`(새로 닮), BW `lamberto_met`, `clara_mask_s3` `knot.carnival`, DD · G · BHH · VX · CM은 그대로. 끝 단: 16(192) · 17(248) · 11(122) · 06(206) · 08(178) · 01(106) 모두 250 앞.
  - ⑤ 문 없는 손의 목록: 한 파일에 문만 있고 before가 없는 묶음이 하나뿐이다(e1 DD · e5 BW · e6 DP) — 그 손도 손님 다섯 = `base_guests`. DP와 BW를 한 파일에 두지 않은 까닭이다.
  - ⑥ 이웃한 같은 틀(2막 갈래 · 3막 갈래 · 문 하나 빠진 갈래 모두): e5 V(첫 피) · BW(칼 든 팔) · L(다리) — BW가 없으면 V · L. e6 VX(첫 피 / 대련) · DP(다리) · TM(져 주기 / 칼 든 손) — DP가 없으면 VX · TM. CM의 3막 두 사본은 머리(11) / 버티기(06)로 이웃(G 첫 피 · 차례, V 첫 피 / L 다리 · VX)과 다르다. `throw_match_s3`(칼 든 손)의 이웃은 e1 A 몸통 · e2 M 버티기 · e5 L 다리 · e6 DP 다리 또는 VX · e7 A 몸통 — 모두 다르다(그래서 이네스 S3의 틀을 몸통 · 버티기 · 다리 · 첫 피 · 대련 밖에서 골랐다 — 3264).
  - ⑦ 져 주기: TB(2막 · 3막 둘 다 져 주기)는 e2 · e4 · e7의 넷째 · 다섯째, TM은 2막 갈래에서만 져 주기이고 여섯째 — 보는 앞 셋에 져 주기 없음. e5에서 TB가 빠져 그 파일의 져 주기가 둘 → 하나(2막) / 0(3막).
  - ⑧ 같은 날 같은 상대: `throw_match_s3`의 08은 일곱 파일 어디에도 다른 판이 없다(08은 `tail_d`에 없는 상대). BW의 17 · DP의 16도 그 파일에 하나뿐.
- 되돌리기: 쉽다 — 일정의 `te_` 칸을 `td_`로, 새 파일 열둘을 지우고, 기존 아홉의 플래그 칸을 되돌린다(`git checkout <바탕> -- data/commissions/variants/<아홉>`).

### 3263. 3막 문 자리 — `DOOR_SLOTS` 줄에 `act3_*` 칸을 얹는다(**메인이 대신 고름** — 로드맵 3213의 "S2 사본 excluded / S3 사본 requires"를 표의 꼴로)

- **까닭**: 지금의 문 자리 표는 한 줄에 문 하나(+ 막 문 · 늦은 문)다. 3막은 그 위에 또 한 겹이라, 새 줄을 세우면 before(같은 판 · 같은 글의 문 전 사본)를 또 지어야 한다. S2 사본을 고쳐 `story.act.3`을 거르고 S3 사본을 그 줄의 끝에 두면 새 before가 필요 없다.
- **칸**(기존 줄에 더함 — 없는 줄은 한 줄도 다르게 돌지 않는다):
  - `act3_gate`: `"story.act.3"`.
  - `act3_copy`: S3 사본 경로. requires = **그 줄 `step_base`의 requires + `[act3_gate]`**(끝에 더함 — TM · TB · M은 `["story.act.2", "story.act.3"]`, CM은 `["knot.carnival", "story.act.3"]`. 그 상대가 `NEW_FACES`면 그 문이 들어 있어야 한다 — CM의 11은 이미 듦), excluded 없음.
  - `act3_same_duel`: 참이면 `act3_copy`가 그 줄 `step_base`와 같은 판(판 값 — 조건 · 자세 · 모자 · 보수 · 팁 · 평판 · 흥정 별)이다. 거짓이면 의뢰인 이름 · 그림만 같다.
  - `act3_alt` · `act3_alt_same_as`(`act_copy`가 있는 줄만 — 이 계획에서는 CM): 문(`gate`)이 없는 3막 손의 사본 — `act3_alt_same_as`와 같은 판 · 같은 글, requires = `act_copy`의 requires + `[act3_gate]` = `["story.act.2", "story.act.3"]` · excluded = `[gate]` = `["knot.carnival"]`(2942의 `act_copy`와 같은 꼴에 막 문 하나를 더함). CM의 `gate`는 `knot.carnival`이라 requires의 `story.act.2`와 한 파일에서 부딪히지 않는다(`act_copy`는 `gate`가 막 표시가 아닌 줄에만 있다).
- **requires를 대신하는 판에서 물려받는 까닭(T2 — 길 (가))**: 플래그 갈래에는 `[story.act.3]`만 선 손(`_flag_sets` 799행 `base[5]+[mark]`)이 있다. requires가 `[act3_gate]`뿐이면 그 손에게 before(excluded `[story.act.2]` · `[knot.carnival, story.act.2]`)와 S3 사본이 함께 서 같은 의뢰인이 둘이 된다(250일차 e5 — 이네스 · 클라라, `_long_day_errors` ①). before는 대신하는 판(`step_base` · `act_copy`)과 손이 서로 겹치지 않으니, S3 사본이 그 판의 requires를 다 지니면 S3 사본이 서는 손은 before가 서지 않는 손 안에 든다 — 갈래 · before · T426 ⑧ 가를 건드리지 않는 데이터만의 길이고, 장이 차례로만 열리니(3막 손은 늘 `story.act.2`를 가짐) 실제 손과도 같다. (나) `_flag_sets`의 막 갈래를 낮은 막까지 넓히는 길은 T192 · T406이 같이 써서 1~98일차의 갈래가 늘고, (다) before의 excluded에 `story.act.3`을 더하는 길은 before 넷 · T426 ⑧ 가의 "[문] 하나 / [문, 막 문]" 같음을 바꾼다 — 둘 다 짐이 커서 뺐다.
- **거르기의 규칙**: `act3_copy`가 있는 줄에서 `story.act.3` 앞에 서던 판 — `step_base`, `step_base`가 `RECURRING_STEPS`의 S0이면 그 kept · failed, `act_copy`, `late_copy`, `s2_end_split`의 사본 — 의 excluded에 `story.act.3`을 더한다. before는 이미 excluded `story.act.2`(또는 문)라 고치지 않는다(T426 ⑧의 "before excluded = [문] 하나 / [문, 막 문]" 그대로).
- **자리**: `act3_copy` · `act3_alt`는 그 문 자리 묶음의 맨 끝(막 사본 · 늦은 사본 뒤), alt는 copy 바로 뒤. `act3_copy`가 있는 줄의 before가 든 `tail_e` 파일은 모두 그 사본을 싣는다(S2 쪽이 3막 손에게 빠지므로 — 안 실으면 그 의뢰인이 그날 없다). `tail_e` 앞의 파일에는 싣지 않는다.
- **이 계획이 칸을 다는 줄 넷**: TM(`throw_match_pre_act2` 줄 — copy `throw_match_s3`, same_duel 거짓), TB(`throw_bet_pre_act2` 줄 — `throw_bet_s3`, 참), M(`milliner_hold_pre_act2` 줄 — `milliner_hold_s3`, 참), CM(`milliner_hold_pre_mask` 줄 — copy `clara_mask_s3`(requires `knot.carnival` · `story.act.3`), 참, alt `milliner_hold_s3_pre_mask`, alt_same_as `milliner_hold_s3`). 205가 A · L · V · VX 줄에 같은 칸을 단다.
- **손 표(T2 — 다시 셈, 250일차 e5 · 손마다 그 줄에 서는 판이 하나)**:

  | 손의 표시 | TM · TB · M 줄 | CM 줄 |
  |---|---|---|
  | `[]` · `[story.act.3]`(2막 없이 3막 표시만 — 실제로는 없는 손) | before(`*_pre_act2`) | before `milliner_hold_pre_mask` |
  | `[story.act.2]` | S2(`*_s2`) | `milliner_hold_s2_pre_mask` |
  | `[story.act.2, knot.carnival]`(+ done · kept) | S2 | `clara_mask` · `_s1_*`(+ `knot.inn`이면 `clara_mask_s2`) |
  | `[story.act.2, story.act.3]` | S3(`*_s3`) | alt `milliner_hold_s3_pre_mask` |
  | `[story.act.2, story.act.3, knot.carnival]`(± `knot.inn` · done · kept) | S3 | `clara_mask_s3` |
  | `[knot.carnival, story.act.3]`(T487 ②의 덧붙인 갈래에서만) | before | `clara_mask_s3` |

- **excluded `story.act.3`을 더하는 기존 파일 여덟**: `throw_match_s2` · `throw_bet_s2` · `milliner_hold_s2` · `milliner_hold_s2_pre_mask` · `clara_mask` · `clara_mask_s1_kept` · `clara_mask_s1_failed` · `clara_mask_s2`. 이 파일들은 `tail_d*` · 249일차까지의 머리 날에도 있지만 그 날에는 `story.act.3`이 없어 한 줄도 다르게 돌지 않는다(골든 250 앞 다름 0이 확인). 시험의 플래그 갈래에는 249일차 앞에도 `story.act.3`이 든 갈래(`[story.act.3]` · `[act1, act2, act3]`)가 있어, 그 갈래를 날로 거르는 고침이 함께 든다(3268 `_flags_stand` — T1).
- 되돌리기: 쉽다(표 칸 · 플래그 칸).

### 3264. 이네스 S3 `throw_match_s3` — 칼 든 손 · 스침도 × 08 코르넬리아(**메인이 대신 고름**)

- 노트 S3 "처음으로 저를 위한 의뢰 — 오라버니가 아니라 제 다툼"을 판으로: 밤마다 자은 실을 처음 제 몫으로 내다 팔려는데, 성문 세관이 칙령 날짜까지 꾸러미를 묶어 둔다. 검사관은 이의를 대리인 판으로 받는다(`veteran_3`이 세운 관례). 의뢰서의 이름은 "바르톨로의 누이 이네스" 그대로(바뀜은 S4).
- **판 값**: `TargetPartCondition` `target_part = 4`(칼 든 손) · 스침도(그 칸의 이름은 작업 0 ⑳ — `raffaele_sluice` 등 손 스침도 판의 꼴) · `graze_penalty = 0` · `hit_penalty = 30`, 상대 `opponent_08`, 무대 `court`, 자세 7 · 3, `base_reward = 40` · `tip_max = 20` · `reputation_effect = {"accept": 0, "success": 3, "fail": -1, "win": 1}` · `haggle_min_stars = 4`(`milliner_hold_s2`의 되풀이 부위 판 값), 그림 이네스의 것(`throw_match_s2`와 같은 경로), 곡 없음, requires `["story.act.2", "story.act.3"]`(3263 — `step_base`의 requires + 3막 문). 덧조건 · 덤 주문 없음(2963).
- **왜 이 틀 · 이 상대**: ① 이웃 틀(3262 검산 ⑥)이 몸통 · 버티기 · 다리 · 첫 피 · 대련을 막는다 ② 피를 보지 말라던 그녀라 스침으로 끝나도 되는 판 ③ 08은 일곱 파일 어디에도 없는 상대라 같은 날 같은 상대가 겹치지 않고(01 · 02 · 03 · 06 · 07 · 11~17은 그 파일들에 이미 있다), 넷째 뒤라 보는 앞 셋의 빈도를 바꾸지 않는다 ④ 무장 해제는 봇 띠 · T337 ③(받아넘김 기회)의 짐이 커서 뺐다(113c의 대체와 같은 까닭).
- **물러설 길**(작업 0 ⑧): (칼 든 손, 08)의 판이 T404에서 이미 둘이면 칼 든 팔 · 스침도(`target_part = 3`)로 바꾸고 사연의 "도장 찍는 손"을 "도장 찍는 팔"로 — 이웃 틀 검산 ⑥은 팔도 통과한다(e7의 DS 팔은 첫째, e5의 BW 팔은 넷째 · TM 여섯째라 이웃하지 않음). 둘 다 차면 멈추고 메인이 고른다.
- 되돌리기: 쉽다(파일 하나 · 표 칸).

### 3265. 가스파로 S3 `throw_bet_s3` — 같은 판(져 주기 × 01), 칙령의 날 마지막 배당판(**메인이 대신 고름**)

- 노트 S3 "칙령의 날을 두고 연 마지막 배당판 — 판관의 판에 '떨어지되 꺾이지 않는다'를 걸고, 그 전에 정확히 읽을 판 하나를 이 가게에 산다"를 같은 판 사본으로: 그날 끝에 설 판에 "떨어지되 꺾이지 않는다" 쪽에 걸 참이고(아직 걸지 않았다 — D1), 걸기 전에 이 가게 손이 그만큼 정확한지 읽으려고 티 없이 지는 판을 산다(져 주기의 채점 — 티 없이 짐 — 이 곧 "떨어지되 꺾이지 않음"이다).
- **판관의 이름 · 17장의 일은 말하지 않는다**: 250일차에 손은 칙령의 날에 무슨 판이 서는지 모른다(이레네의 놀라움 — 17장). 사연은 "그날 끝에 설 판"까지만.
- 판 값은 `throw_bet_s2`와 같다(평판 accept −6 그대로 — 궂은일). requires `["story.act.2", "story.act.3"]`(3263). 첫 문단은 바르톨로 9단의 귀띔("베다 끊고 칼을 고쳐 쥐어 한 박을 더")과 버릇(막히면 크게)을 S2와 같은 말로 다시 싣는다.
- 바르톨로의 3막(연계 ㉫ — 208)이 칼을 맡기는 쪽이라, 사연은 그의 앞날을 단정하지 않는다(위험 R3).

### 3266. 클라라 S3 — `milliner_hold_s3`(+ 쌍둥이 `milliner_hold_s3_pre_mask`) · `clara_mask_s3`, 112b-1의 3막 몫(**메인이 대신 고름**)

- 노트 S3 "기록되는 판에 대리인을 세우되, 의뢰서와 증인 칸에 처음 제 이름을 적는다"를 같은 판 사본 둘로 — 칙령 날짜가 붙은 뒤로 조합 겨룸 · 계단 판도 판관 장부에 적힌다.
- `milliner_hold_s3`(버티기 × 06, M 자리 · requires `["story.act.2", "story.act.3"]`), `milliner_hold_s3_pre_mask`(같은 판 · 같은 글, CM 자리에서 `knot.carnival`이 없는 3막 손 — requires `["story.act.2", "story.act.3"]` · excluded `["knot.carnival"]`), `clara_mask_s3`(머리 × 11, CM 자리에서 `knot.carnival`이 선 3막 손 — requires `["knot.carnival", "story.act.3"]`, **`knot.inn`을 요구하지 않는다**). requires의 꼴은 3263(대신하는 판의 requires + 3막 문 — T2).
- **112b-1**: 3막에서는 `knot.carnival` · `knot.inn` 유무와 상관없이 CM 자리의 모든 손이 S3 글을 본다(가면 판 또는 진열창 겨룸). 그래서 `clara_mask_s3`은 여관 판 · 6단의 까닭을 말하지 않고, 6단은 몸짓으로만 귀띔한다(2940의 꼴 — "칼을 낮게 들고 시작하기도"). 로산나는 3막에도 꼬리에 남는다(CM 두 파일).
- 첫 문단의 베아트리체 귀띔은 버릇 + 8단의 몸짓(작업 0 ⑬이 120b가 쓴 말을 옮김 — 120b-1의 "쇼를 늦게 만난 손"에게도 닿게, 093-6).
- 판 값은 각각 `milliner_hold_s2` · `clara_mask_s2`와 같다. 흥정 글은 S2 파일에 있으면 새로 쓰고, 없으면 두지 않는다.
- **"처음"은 M 자리 글에만(design 비차단)**: `knot.carnival` 손은 한 주에 S3 둘(M · CM)을 본다. 둘 다 "처음으로 제 이름을 적었어요"면 "처음"을 두 번 듣는다. 그런데 어느 쪽을 먼저 보는지는 손마다 다르다 — 250일차(e5)에 12장을 연 손은 CM(e5 · e6)을 먼저, 310일차(e2)에 연 손은 M(e2 · e3)을 먼저 본다. 그래서 `clara_mask_s3`은 "이번에도"처럼 앞을 가정하는 말 대신, 어느 차례로 봐도 맞는 "이제 제 이름을 적어요"로 쓰고, 첫 문장도 "칙령 날짜가 붙…"이 아닌 말로 연다(위험 R4).

### 3267. `draper_proxy`는 e6, `bet_witness`는 e5 — 문 없는 손은 그 의뢰인이 그날 없다(**메인이 대신 고름**, 2820의 꼴)

- e6의 A(`draper_apron` — 다른 셋 e1 · e4 · e7에 남음) 자리에 DP, e5의 TB(져 주기 — e2 · e4 · e7에 남음) 자리에 BW. 둘 다 다섯째 · 넷째라 보는 앞 셋 밖.
- **e7이 아닌 까닭**: e7의 A 자리에 DP를 두면 문이 없는 손의 목록에서 TB · TM이 이웃해 져 주기끼리 붙는다(2막 갈래). e6은 DP가 빠져도 VX · TM(첫 피 / 대련 · 져 주기)이다.
- **before 사본을 두지 않는다**: `diamante_met`은 7장 열쇠, `lamberto_met`은 8장 곁을 맡아 정산하면 남는다. 걷기 손 여섯 가운데 그 판을 거절하는 손이 있으면 그날 손님이 다섯(= `base_guests`)이 된다 — 2974의 DD와 같은 꼴(새 before는 의뢰 · T490 줄 · 표 줄이 드는데 그 손 하나를 위한 값이 작다).
- `draper_proxy.tres`에 `requires_flags = PackedStringArray("diamante_met")` 한 줄(글 · 판 값 0줄). 연습 화면은 플래그를 보지 않아 그대로다(작업 0 ⑥이 확인).
- 되돌리기: 쉽다.

### 3268. 테스트의 틀(**메인이 대신 고름**, `tests/`만)

- **표**(`tests/story_tables.gd`): `const TAIL_E_FROM := 250`(235행 뒤, 머리 주석 "3막 꼬리 tail_e*가 서는 첫날(3262) — 그 앞 칸은 tail_d*"). `DOOR_SLOTS` 머리 주석(200행)에 `act3_*` 칸의 뜻 한 문장(3263)과 네 줄의 칸.
- **T420**(`long_frame_tests.gd`): ② 271행 식에 `"tail_e" if n >= Tables.TAIL_E_FROM else …`를 맨 앞에, ③(옛 식과 같은 객체)과 ④ `used_want`에 `tail_e1~7`, 이름 줄의 창 글.
- **T189 ③**(`week2_frame_tests.gd` 460~474): `is_e` 갈래를 `is_d`보다 먼저 — tail_e 창 `TAIL_E_FROM~518`, tail_d 창 `TAIL_D_FROM~TAIL_E_FROM−1`, `tails_e` 세기 7. 460행 주석.
- **T409**(1885~1895): `var tails_e := _tails("tail_e")`, 창 `[tails_e, Tables.TAIL_E_FROM, 518]`을 더하고 tail_d 창을 `[tails_d, TAIL_D_FROM, Tables.TAIL_E_FROM − 1]`로 넓힌다(246 · 248일차 머리 날까지 — 3270). INFO 목록 · 1892행 주석.
- **접기**: `_folded_copies`(before가 목록에 있으면 `act3_copy` · `act3_alt`도 접음) · `_door_slot_of`(두 사본도 그 줄) · `_door_gate_of`(두 사본은 `act3_gate`) · `_step_start`(그대로 — 두 사본은 `RECURRING_STEPS`에 없음).
- **`_flags_stand`**(`week2_frame_tests.gd` 861~874 — T1): 함수 끝 `return true` 앞에, 갈래의 표시 가운데 막 표시(`StoryLine.ACT_PREFIX`로 시작하고 뒤가 정수인 것 — 801행과 같은 판별) **전부**마다 `day < _door_day(표시)`이면 false. `_door_day`는 막 표시를 그 막 장의 `min_day`로 본다(848행 — `story.act.3` = 250). 막 표시를 낱낱이 적지 않고 일반 규칙으로 두어 205 · 222에서 막 표시가 늘어도 다시 손대지 않는다. 주석 한 줄 "막 표시는 RECURRING_STEPS · DOOR_SLOTS의 문 칸에 없을 수 있다(204 3268 — story.act.3)".
  - 까닭: `adele_agostino_*` 셋의 excluded `story.act.3` 때문에 `_flag_sets`(796~808)에 이미 `base[5]+[story.act.3]` · `base[5]+[act1, act2, act3]` 갈래가 있다. 지금은 `story.act.3`을 거르는 판이 그 셋뿐이라 249일차 앞에서도 지나갔지만, S2 여덟에 excluded `story.act.3`을 더하면 `[act1, act2, act3]` 갈래에서 before(excluded act.2)와 S2(excluded act.3)가 같은 날 함께 빠진다(예: tail_d2는 TB · M · TM이 빠져 3칸 → `[②]` · `[⑤]`).
  - 영향: 거르는 갈래가 늘 뿐이라 새 실패는 없다. `story.act.1`은 어느 의뢰도 묻지 않아(`data/` Grep — `chapter_05.tres`의 `flag` 칸뿐) 그 날짜의 갈래 목록이 다른 갈래와 같고, `story.act.2`가 든 갈래는 이미 870행(DOOR_SLOTS의 `gate`)이 같은 날로 거른다. T406(15~98) · T456 · T460 · T466 · T467 · T471 · T473 · T481의 249일차까지에서는 `story.act.3` 갈래가 빠지고, 250일차(T481의 끝날 · T487)부터 다시 선다.
- **`_act_line_errors`**(1643): `act3_copy`가 있는 줄마다 — 플래그에 `act3_gate`가 있으면 3263 "거르기의 규칙"의 판이 0, 없으면 `act3_copy` · `act3_alt`가 0, 그리고 `act3_copy`와 `act3_alt`가 한 목록에 함께 서지 않고, before와 `act3_copy` · `act3_alt`도 한 목록에 함께 서지 않는다(T2 — `[story.act.3]`만 선 갈래의 겹침을 잡는 줄). 막 문 줄만 보던 거름(1647행 `begins_with(ACT_PREFIX)`)은 이 갈래에서는 문의 종류와 상관없이 본다(CM 줄의 문은 `knot.carnival`).
- **T426 ⑧ — 기존 같음 단언 셋의 고침(T3)**: T426 ⑧의 몸은 `character_tests.gd` **1434~1499**의 `DOOR_SLOTS` 고리다(v1이 적은 969~1007 · 1166~1194는 틀린 자리). excluded `story.act.3`을 더하면 아래 셋이 바로 깨지니, 줄에 `act3_copy`가 있으면 기대 excluded에 `act3_gate`를 끝에 더해 본다(구현자가 파일에 더하는 차례 — 기존 칸 끝 — 와 같은 차례라 `PackedStringArray`의 `!=`가 그대로 맞다).
  - **1448 → 1609 `s2_same_duel_problems`**(throw_match_s2 · throw_bet_s2 · milliner_hold_s2): 1445~1447의 `s2_excluded`를 만든 뒤 `if slot.has("act3_copy"): s2_excluded.append(String(slot["act3_gate"]))`. 함수는 고침 0.
  - **1486 → 1182 `act_copy_problems`**(milliner_hold_s2_pre_mask): 끝 인자 `act3_gate := ""`를 더하고 1486의 부름이 `String(slot.get("act3_gate", ""))`를 넘긴다. 1182의 기대 excluded를 `[gate]`(act3_gate가 있으면 `[gate, act3_gate]`)로, 1184의 손 표에 act3_gate가 있으면 `[[act_gate, act3_gate], false]`를 더한다(3막 손에게 막 사본이 서지 않음).
  - **1495 → 1205 `late_copy_problems`**(clara_mask_s2): 끝 인자 `act3_gate := ""`, 1495의 부름이 같은 값을 넘긴다. 1205의 기대 excluded를 빔(act3_gate가 있으면 `[act3_gate]`)으로, 1211의 손 표에 act3_gate가 있으면 `[[gate, late_gate, act3_gate], false]`를 더한다.
  - **1442 → 1120 `door_problems`**: before는 고치지 않으니 1133의 같음은 그대로다. 끝 인자 `act3_gate := ""`만 더해, 있으면 손 `[gate, act3_gate]`(막 문이 있으면 `[gate, act_gate, act3_gate]`)에서 before · S0 둘 다 서지 않는다를 본다(S0 `clara_mask` · S2 `*_s2`가 3막 손에게 빠짐).
  - **1077 `late_problems`**: 고침 0 — `late_base`는 `throw_match_s1_late` 하나(`story_tables.gd` 162행)이고 그 S0 `throw_match`는 여덟 파일 밖이다. clara_mask 묶음에는 late_base가 없다.
- **T426 ⑧ — 새 단언**(같은 1434~1499 고리의 끝, 1498 `door_copy_placement_problems` 부름 앞): `act3_copy`가 있는 줄마다 ① copy의 requires == `step_base`의 requires + `[act3_gate]`(글자 · 차례까지 — 3263, T2) · 상대가 `NEW_FACES`면 그 gate가 requires에 듦 · excluded 빔, 손 표 — `[act3_gate]`에서 copy는 서지 않고 before는 선다 · `step_base`의 requires에서 copy가 서지 않는다 · `step_base`의 requires + `[act3_gate]`에서 copy가 선다 ② alt의 requires == `act_copy`의 requires + `[act3_gate]`(= `[act_gate, act3_gate]`) · excluded = `[gate]`, 손 표 — `[act3_gate]` 거짓 · `[act_gate]` 거짓 · `[act_gate, act3_gate]` 참 · `[gate, act_gate, act3_gate]` 거짓 · `act3_alt_same_as`와 판 값 · 사연 · 한마디가 글자까지 같음 ③ 거르기의 규칙의 판마다 excluded에 `act3_gate` ④ `act3_same_duel` 참이면 copy와 `step_base`의 판 값이 같음, 거짓이면 의뢰인 이름 · 그림만 같음 ⑤ 자리 — before가 든 `tail_e` 파일마다 copy(와 alt)가 그 묶음의 맨 끝에 있고, `TAIL_E_FROM` 앞에 서는 날 파일에는 없음.
- **T404 `_same_duel_base`**(`chain_tests.gd` 496~519) · stage6 `_without_same_duel_copies`(`stage6_tests.gd` 184~204): `act3_same_duel` 참인 copy는 그 줄의 `step_base`가 접히는 열쇠로, alt는 `act3_alt_same_as`가 접히는 열쇠로 접는다(같은 판 사본이 둘인 열쇠를 늘리지 않게). `throw_match_s3`은 제 열쇠(칼 든 손, 08)로 센다.
- **T428**(`chain_tests.gd` 1433~1438): `tail_e%d` 일곱을 `tails`에. **T429**(1521행): 접두 목록에 `"tail_e"`.
- **T487**(새, `week2_frame_tests.gd` — T481 뒤, 이름 "3막 꼬리의 한 바퀴(250~256일차): 2막 갈래 · 3막 갈래의 T406 꼴 · 3막 문 자리의 실제 사본 · 새 얼굴 둘 · 어김 표본"):
  - ① `_act2_days_errors(Tables.TAIL_E_FROM, Tables.TAIL_E_FROM + 6)`가 빈다(3막 전 손 — 늦게 여는 손은 310일차까지 이 갈래).
  - ② `_act2_days_errors(Tables.TAIL_E_FROM, Tables.TAIL_E_FROM + 6, PackedStringArray(["story.act.3"]))`가 빈다(모든 갈래에 `story.act.3`을 더하므로 `story.act.2` 없는 갈래 — `[]` · `[knot.carnival]` 꼴 — 도 3263 손 표의 첫 줄 · 끝 줄로 지나야 한다).
  - ③ 실제 사본 — `schedule.day_for(250).for_flags(flags)`(e5)로: (가) `OPEN3 = ["story.act.2", "story.act.3", "zanobi_met", "diamante_met", "lamberto_met", "knot.town_gown", "knot.relic", "knot.masterpiece", "knot.carnival", "knot.inn"]`이면 `clara_mask_s3` · `bet_witness` · `throw_match_s3`이 있고 `clara_mask_s2` · `throw_match_s2`가 없다 (나) (가)에서 `knot.inn`을 빼면 그대로 `clara_mask_s3`이고 `clara_mask`(S0) · `clara_mask_s1_*`이 없다 — 112b-1의 3막 몫 (다) (가)에서 `knot.carnival`을 빼면 `milliner_hold_s3_pre_mask`이고 `clara_mask_s3`이 없다 (라) (가)에서 `story.act.3`을 빼면 `clara_mask_s2` · `throw_match_s2`이고 S3 사본 0 (마) (가)에서 `lamberto_met`을 빼면 `bet_witness`가 없고 거른 목록이 5칸 (바) **`["story.act.3"]`만 선 갈래**(T2 — `_flag_sets` 799행의 그 갈래)이면 `throw_match_pre_act2` · `milliner_hold_pre_mask`가 있고 `throw_match_s3` · `throw_match_s2` · `milliner_hold_s3_pre_mask` · `clara_mask_s3`이 없으며, 같은 플래그로 250일차 `_long_day_errors`를 돌린 줄에 `[① ]`이 0.
  - ④ 251일차(e6): `diamante_met`이 있으면 `draper_proxy`가 다섯째, 없으면 목록에 없고 거른 목록 5칸 · 넷째 · 다섯째가 VX 묶음 · TM 묶음.
  - ⑤ 어김 표본 — (ㄱ) e6 목록 사본에서 DP를 L 바로 뒤(셋째)로 옮겨 `_schedule_with_day`로 251일차에 끼우고 `OPEN3` 갈래로 `_long_day_errors`를 돌리면 `[④]`(다리 · 다리 이웃)가 잡힌다 (ㄴ) e5 목록에서 `clara_mask_s2`를 excluded `story.act.3`이 없는 사본(`duplicate()` 후 excluded 비움)으로 바꾸면 `_act_line_errors`가 `OPEN3`에서 잡는다 (ㄷ) e5 목록에서 `throw_match_s3`을 requires가 `["story.act.3"]`뿐인 사본(`duplicate()` 후 requires 바꿈 — v1의 꼴)으로 바꿔 `_schedule_with_day`로 250일차에 끼우고 `["story.act.3"]` 갈래로 `_long_day_errors`를 돌리면 `[① ]`(이네스 둘)이 잡힌다 — T2의 겹침을 잡는 줄이 살아 있음.
  - ⑥ 문이 다 열린 3막 갈래(`OPEN3`)로 `tail_e1~7`을 거르면 파일마다 6칸이고, 보는 앞 셋의 상대가 같은 표시 묶음(`story.act.3` 뺌)으로 거른 `tail_dK`의 앞 셋과 같다(3262 "앞 셋은 tail_d와 같다"의 기계 단언).
  - 등록은 `run_tests.gd`의 그 파일 목록 꼴대로. 테스트 수 511 → 512.
- **`tests/impact.psd1`**: `hand-act2-tails`의 `Glob`에 `'data/days/tail_e*'`(`tail_d*` 다음), 주석 끝에 "204 (decision 3262): tail_e* (days 250+) feed the same tests and the 500-day golden." 한 문장.
- T456 · T460 · T466 · T467 · T471 · T473 · T481은 본문 0줄이지만 `_flags_stand` 고침(T1)과 `_act_line_errors`의 새 줄을 거쳐 돈다 — V1의 기대 목록에 든다. 249일차까지는 `story.act.3` 갈래가 걸러지고, T481의 250일차에는 `[story.act.3]` · `[act1, act2, act3]` 갈래가 3263 손 표대로 지나야 한다.
- 그 밖은 0줄이 기대: `SCHEDULE_PAIRS` · T192(작업 0 ⑤가 250 뒤 단언을 찾으면 같은 꼴로 고침 — T192는 `_flags_stand`를 부르지 않는다).
- 되돌리기: 쉽다(테스트 · 표 줄).

### 3269. 3막 창의 상대 줄 — `walkfoe` 250-349 · `walkfoeweek3`(**메인이 대신 고름**, 도구 · 골든 밖)

- `tests/story_walk.gd`: `const ACT3_FOE_WINDOW := ["250-349", 250, 349]`(888행 뒤)와 `walkfoe` 줄을 같은 꼴로(1134~1147행 블록을 창 하나 더). `foe_week_window_lines`에 끝 인자 `kind: String = "walkfoeweek2"`를 더해 줄 머리를 그것으로 — 기존 부름은 그대로. `story_walk_main.gd` 295행 뒤에 `Walk.foe_week_window_lines(hand, rows, 250, 349, "walkfoeweek3")`.
- **골든 밖**: 새 줄은 `ACT3_RATIO_WINDOWS`(301행)처럼 storylong 로그에만 찍히고 골든 파일에 들지 않는다(그 부름 자리의 꼴을 따름 — 작업 0 ⑮가 `walkfoe` 99-198 줄이 골든에 드는지 확인하고, 들면 새 줄은 들지 않는 길로).
- `tests/run_story_walk.ps1` 89행 거름에 `walkfoeweek3`.
- T430(`long_frame_tests.gd` 286~): ⑥ 뒤에 `kind` 인자 한 줄 — `foe_week_window_lines("h", long_rows, 99, 198, "walkfoeweek3")`의 줄 머리가 `walkfoeweek3,`이고 나머지 칸이 `want_week2`와 같다. `ACT3_FOE_WINDOW`의 `walkfoe` 줄은 같은 블록이라 ④의 꼴(99-198)로 한 줄.
- 창 250-349 — 12장을 250일차에 여는 손 넷은 3막 꼬리, 310일차에 여는 손 둘(fail · failhurt)은 앞 60일이 2막 갈래다. 둘 다 `tail_e`의 앞 셋이라 문턱은 같다(≤ 6).

### 3270. T409의 `tail_d` 창을 249일차까지(**메인이 대신 고름**)

- 113b는 2막 끝을 243 안팎으로 보고 `[tails_d, 139, 245]`로 잘랐다. 그 뒤 246 · 248일차 머리 날 파일이 섰고 249일차까지 `tail_d` 칸이라, 창을 `TAIL_E_FROM − 1`(249)로 넓혀 T409 ⑤가 그 머리 날도 보게 한다.
- **물러설 길**: 넓힌 창에서 246 · 248일차가 ⑤ · ⑥에 걸리면 이 계획의 목적 밖이라 245로 되돌리고 BACKLOG 204-1에 실패 줄을 적는다(그 머리 날 계획의 몫).

## 글의 초안

구현자가 이 글을 그대로 쓰고, 한도(작업 0 ⑫)를 넘거나 조건 낱말 규칙(작업 0 ⑪)에 걸리면 뜻을 지키며 줄인다 — 고친 글은 보고에 원문과 나란히. 줄바꿈 하나 = 문단 둘. 따옴표 · 숫자 없음.

**v2 사연의 잰 값**(계획이 손으로 셈 — `String.length()` 꼴, 공백 · 문장부호 · 줄바꿈 하나를 셈. 작업 0 ⑫가 실제 식으로 다시 잼): `throw_match_s3` **226** · `throw_bet_s3` **206** · `clara_mask_s3` **201** · `milliner_hold_s3` **217 + 〔8단〕 문장**(앞 공백 포함 63자까지면 280 안). 넷 모두 문단 둘. T349(`habit_tests.gd` 595 `HINT_WORDS` · 597 `NO_COMMON_HINT`): 첫 문단에 08 "빗금" · 01 "막히면" · 06 "챙" · 11 "고쳐 쓰"가 있고, "크게 휘두"는 01(금지 목록 2 · 3 · 4 · 7 밖)의 `throw_bet_s3`에만 있다. 사연만으로 조건 전부(5297): 이네스 — 칼 든 손 · 스치기만 해도 · 다른 데를 깊이 베면 무효, 가스파로 — 져 주기 · 티 · 막으며 받아치기, 클라라 M — 여섯 번 받기 · 먼저 칼을 대지 않기 · 지지 않기, 클라라 CM — 얼굴 · 무너진 뒤 · 다른 데를 베지 않기(둘째 문단은 v1 그대로).

**`throw_match_s3`**(이네스 × 08, 3264) — 같은 판 사본이 아니라 흥정 글도 새로 쓴다. v2: 버릇 문장 뒤에 코르넬리아 8단(서명 가림)의 몸짓 한 문장 — `lastsheath_1`의 "칼도 서명하듯 비스듬히 긋는다"를 옮김(093-6 — 몸짓과 모양만, 버릇 귀띔 문장은 그대로 첫 문단에).
- 사연: 바르톨로의 누이 이네스예요. 이번엔 오라버니 일이 아니라 제 일이에요. 밤마다 자은 실을 처음 제 몫으로 내다 팔려는데, 성문 세관이 칙령 날짜까지 꾸러미를 묶어 두겠대요. 검사관 코르넬리아는 제복을 세 번 스치면 검사필 빗금을 그어요. 요즘은 칼도 서명하듯 비스듬히 긋는대요.⏎이의는 대리인 판으로 받는대요. 도장 찍는 손에 한 줄이면 돼요, 스치기만 해도 돼요. 다른 데를 깊이 베면 이의가 무효예요.
- 해냄: 검사관이 꾸러미 끈을 풀어 줬어요. 처음으로 제 몫을 받았어요.
- 부분: 손에 긋긴 했는데 딴 데도 베었대요. 꾸러미는 반만 풀렸어요. 덜게요.
- 못 해냄: 손등은 멀쩡했대요. 꾸러미는 그대로 묶였어요. 보수는 못 드려요.
- 돌려보냄: 그래요. 제 일은 제가 어떻게든 해 볼게요.
- 흥정 받음: 좋아요. 제 몫으로 버는 돈이니 제가 정할게요.
- 흥정 거절: 처음 버는 제 몫이에요. 처음 값으로 해 주세요.

**`throw_bet_s3`**(가스파로 × 01 져 주기, 같은 판, 3265)
- 사연: 칙령 날짜가 붙자 광장에 마지막 배당판이 섰소. 그날 끝에 설 판에 나는 떨어지되 꺾이지 않는다는 쪽에 걸 참이오. 걸기 전에 이 가게 손이 그만큼 정확한지 읽어야겠소. 바르톨로 그 녀석은 베다 끊고 칼을 고쳐 쥐어 한 박을 더 잇고, 막히면 성질을 못 이기고 크게 휘두르오.⏎그 녀석한테 져 주시오. 티가 나면 내가 잘못 읽은 셈이니, 몇 번은 막으며 받아쳐 주시오.
- 해냄: 티 없이 떨어졌소. 이만하면 그날 판도 읽겠소. 당신 몫이오.
- 부분: 지긴 졌는데 연기가 서툴렀소. 내 셈도 그만큼 흔들리니 깎겠소.
- 못 해냄: 판대로 그 녀석이 졌소. 읽을 게 없으니 몫도 없소.
- 돌려보냄: 허, 마지막 판은 내 눈으로만 읽으라는 거군.
- 흥정 받음: 좋소. 마지막 판돈이니 그 값도 셈에 넣지.
- 흥정 거절: 허, 마지막 판이오. 처음 값이오. 덤은 줄어들 줄 아시오.

**`milliner_hold_s3` = `milliner_hold_s3_pre_mask`**(클라라 × 06 버티기, 같은 판 · 두 파일 글자까지 같음, 3266) — `〔8단〕`은 작업 0 ⑬이 옮긴 베아트리체 8단의 몸짓 한 문장(못 찾으면 그 문장을 빼고 S2의 7단 문장 "그 여자는 처음 내민 칼이 진짜일 때가 있대요."를 둔다).
- 사연: 칙령 날짜가 붙은 뒤로는 조합 겨룸도 판관 장부에 적힌대요. 건너편 베아트리체와의 진열창 겨룸에 대리인은 세우지만, 의뢰서와 증인 칸엔 처음으로 제 이름을 적었어요. 〔8단〕 그 여자는 소매를 두 번 스치면 챙 베기로 위를 두 번 베요.⏎적히는 겨룸이니 법도대로 해요. 그 여자 칼을 여섯 번 다 받아 주고 나서 가볍게 끝내 주세요. 먼저 칼을 대면 제 이름에 흠이 가요. 그렇다고 지지는 마세요.
- 해냄: 그 여자가 지쳐 돌아갔어요. 장부에 제 이름이 처음 적혔대요.
- 부분: 먼저 칼이 닿았다고 장부에 적혔대요. 제 이름 옆이라 깎을게요.
- 못 해냄: 겨룸이 흐지부지된 채 장부에 적혔어요. 보수는 못 드려요.
- 돌려보냄: 그래요. 이름은 적어 뒀으니 겨룸은 다음 장날로 미룰게요.
- 흥정 글: `milliner_hold_s2`에 없으면 두지 않는다.

**`clara_mask_s3`**(클라라 × 11 머리, 같은 판, 3266 — 여관 판을 말하지 않는다)
- 사연(v2 — 첫 문장을 칙령 말머리에서 바꾸고 "처음으로 … 적었어요"를 "이제 … 적어요"로, 3266 "처음은 M 자리 글에만"): 판관 장부가 로산나의 계단 판까지 적는대요. 그래서 의뢰서와 증인 칸엔 이제 제 이름을 적어요. 요즘은 칼을 낮게 들고 시작하기도 한대요. 그 여자는 가면을 스치면 고쳐 쓰고 위아래로 찔러요.⏎적혀도 부끄럽지 않은 놀이로 끝내 주세요. 가면은 그 여자가 무너진 뒤에야 벗겨지니, 서두르지 말고 그 얼굴에 한 줄을 내 주세요. 다른 데를 베면 구경꾼이 야유해요.
- 해냄: 가면이 계단에 굴렀대요. 장부엔 놀이로, 제 이름 옆에 적혔어요.
- 부분: 가면 말고 딴 데도 베었대요. 결투라 적힐까 봐 깎을게요.
- 못 해냄: 가면이 그대로예요. 제 이름만 장부에 남았네요. 보수는 못 드려요.
- 돌려보냄: 그래요. 이름은 적어 뒀으니 계단 판은 다음에 볼게요.
- 흥정 글: `clara_mask_s2`에 없으면 두지 않는다.

**인물 노트의 줄**(C2 — 〔노트만 → 204〕를 〔판〕으로, 경로는 백틱):
- ines S3: "250일차부터 3막 꼬리(tail_e1 · e2 · e5 · e6 · e7)의 이네스 자리에서 `story.act.3`이 선 손에게 `data/commissions/variants/throw_match_s3.tres`(칼 든 손 · 스침도 × 코르넬리아)가 선다. 처음으로 오라버니가 아니라 제 일 — 밤마다 자은 실 꾸러미를 성문 세관이 칙령 날짜까지 묶어 둔 것 — 을 들고 와 이의의 대리인 판을 청한다(의뢰서의 이름은 그대로, 바뀜은 S4). 돌려보내면 '제 일은 제가 어떻게든'. 3막 전 손은 같은 자리에서 S2를 본다(204 3264). 〔판〕"
- clara S3: "250일차부터 3막 꼬리의 클라라 자리(M — e2 · e3, 가면 자리 — e5 · e6)에서 `story.act.3`이 선 손에게 `data/commissions/variants/milliner_hold_s3.tres`(버티기 × 베아트리체)가, 가면 자리에서는 `knot.carnival` 손에게 `data/commissions/variants/clara_mask_s3.tres`(머리 × 로산나 — `knot.inn`을 묻지 않아 여관 판을 못 본 손도 받는다, 112b-1)와 그 밖의 손에게 같은 판 · 같은 글 `data/commissions/variants/milliner_hold_s3_pre_mask.tres`가 선다. 칙령 날짜 뒤로 겨룸 · 계단 판이 판관 장부에 적히자, 대리인은 세우되 의뢰서와 증인 칸에 처음 제 이름을 적는다(204 3266). 〔판〕"
- gasparo S3: "250일차부터 3막 꼬리(tail_e2 · e4 · e7)의 가스파로 자리에서 `story.act.3`이 선 손에게 같은 판 사본 `data/commissions/variants/throw_bet_s3.tres`(져 주기 × 바르톨로)가 선다. 칙령 날짜가 붙자 선 마지막 배당판에서 그날 끝에 설 판에 '떨어지되 꺾이지 않는다'를 걸 참이라, 걸기 전에 이 가게 손을 읽으려 티 없이 지는 판을 산다. e5의 가스파로 자리는 `data/commissions/variants/bet_witness.tres`(람베르토, `lamberto_met`)가 잇는다(204 3265 · 3267). 〔판〕" — 그리고 S0 줄 95행의 `bet_witness` "(람베르토 — 109, 일정 밖 · 연습 화면에서만, 문 자리는 2막 계획)"을 "(람베르토 — 109, 250일차부터 3막 꼬리 tail_e5 — 204)"로.
- 나오는 판 칸에 더함: ines `throw_match_s3`, clara `milliner_hold_s3` · `milliner_hold_s3_pre_mask` · `clara_mask_s3`, gasparo `throw_bet_s3`, bartolo(꼬리에서 상대로만) `throw_bet_s3`, beatrice `milliner_hold_s3` · `milliner_hold_s3_pre_mask`, rosanna `clara_mask_s3`, cornelia `throw_match_s3`, emilio · diamante · lamberto는 `draper_proxy` · `bet_witness`가 "일정 밖"으로 적힌 자리가 있으면 그 말을 "250일차부터 3막 꼬리 tail_e6 / tail_e5"로(작업 0 ⑭가 줄을 잡음).
- 자리 표 `characters-audit.md` 139행 204 줄 끝 칸에 "끝(2026-12-29, 결정 3262~3270)".

## 작업 목록

### 작업 0 — 사실 표(메인이 `sonnet` 하나에게 맡김, Grep · Read만, 고침 0)

메인은 아래 물음을 그대로 넘기고 답을 스크래치패드 `<스크래치패드>\204\facts.md` 한 파일로 받는다(물음마다 파일:줄 · 값 · 한 줄 답). 구현자에게는 그 파일 경로를 넘긴다. 모든 경로는 `C:\godot\bravi-story120d` 아래.

- ① `git -C C:\godot\bravi-story120d log -1 --format=%h` · `status --short`(깨끗한가) · 가지 이름이 `story-130`인가.
- ② `docs/DECISIONS.md`에 3262~3270이 없는가, `tests/`에 `"T487"`이 없는가.
- ③ `data/days/`에 `tail_e*`가 없고, 250 이상의 `day_*.tres`가 없는가.
- ④ `tail_d1~7.tres`의 `commissions` 파일 차례(stem 목록, 파일마다 한 줄) — 이 계획 근거의 묶음 차례와 다르면 그 차이.
- ⑤ `tests/`에서 다음 낱말의 모든 줄(파일:줄 · 그 줄이 단언하는 값): `tail_d` · `TAIL_D_FROM` · `"tail_` · `SCHEDULE_PAIRS` · `days.size()` · `chapters.size() ==` · `chapter_of` · `schedule.chapters[` · `load_steps` · `456` · `268` · `438` · `511` · `249` · `250` · `518` · `loop_from`. 그 가운데 일정의 날 수 · 표 · 꼬리 세트 · 의뢰 트리 수 · `ROW_COUNT` · 테스트 총수를 세는 단언만 따로 표로(203은 T233의 표를 놓쳤다 — BACKLOG 203-6).
- ⑥ 고칠 기존 의뢰 아홉(`throw_match_s2` · `throw_bet_s2` · `milliner_hold_s2` · `milliner_hold_s2_pre_mask` · `clara_mask` · `clara_mask_s1_kept` · `clara_mask_s1_failed` · `clara_mask_s2` · `draper_proxy`)의 지금 `requires_flags` · `excluded_flags` 줄, 그리고 `scripts/`에서 연습 화면이 의뢰 목록을 모을 때 `requires_flags`를 보는지(`requires_flags` Grep — 보는 곳이 연습이면 3267의 "연습 화면 그대로"가 틀린다).
- ⑦ `tests/character_tests.gd` T426 ⑧(몸은 1434~1499의 `DOOR_SLOTS` 고리, 부르는 함수 `door_problems` 1120 · `act_copy_problems` 1171 · `late_copy_problems` 1192 · `s2_same_duel_problems` 1603 · `door_copy_placement_problems` 1230)에서 — 이 줄 번호가 지금 파일과 맞는지와, `DOOR_SLOTS`의 각 칸(`before` · `same_as` · `step_base` · `act_*` · `late_*` · `s2_end_split`)을 읽는 줄과, 그 가운데 `requires_flags` · `excluded_flags`를 **같음**(==)으로 보는 단언의 줄.
- ⑧ T404(`tests/chain_tests.gd`)가 세는 열쇠의 정의(조건 클래스 · `target_part` · 상대 · 덧조건 · 유효타만 칸 가운데 무엇)와 `_same_duel_base`(496~519) · `stage6_tests.gd` `_without_same_duel_copies`(184~204)의 줄. 그 정의로 (칼 든 손 · 스침도, opponent_08) · (칼 든 팔 · 스침도, opponent_08) 열쇠에 지금 든 의뢰 파일 목록.
- ⑨ 의뢰 파일을 닫힌 목록 · 수로 세는 표: `tests/swap_tests.gd` `PLANNED_SWAPS` · `R08F_SWAPPED`, `tests/overlay_tests.gd` `R08E_FILES`, `tests/disarm_tests.gd` `T530_FILES`, `sequence_tests` · `timed_tests` · `provoke_tests`의 트리 수, 그 밖에 `load_tree` 결과의 크기를 단언하는 곳 — 줄 · 지금 값 · 그 표에 `throw_bet*` · `throw_match*` · `milliner_hold*` · `clara_mask*` · `draper_proxy` · `bet_witness`가 드는지, 새 TARGET_PART · THROW · HOLD 판 하나가 그 표에 들어야 하는지의 기준 한 줄.
- ⑩ `tests/score_script_tests.gd`(T490)의 `ROW_COUNT` 줄과 `throw_bet_s2` · `milliner_hold_s2` · `milliner_hold_s2_pre_mask` · `clara_mask_s2` · 손 스침도 판 하나(`raffaele_sluice` 또는 다른 덧조건 없는 손 스침도 판)의 대본 줄(줄 번호 · 꼴).
- ⑪ 사연의 조건 낱말 규칙(T572 · T601 · T609 · T514 등 — `tests/`에서 사연 낱말을 보는 함수): TARGET_PART(손 · 스침도) · THROW · HOLD(수) · 머리 판이 사연에 꼭 가져야 할 낱말과 갖지 말아야 할 낱말.
- ⑫ 글 한도: T117(사연 글자 · 문단), T426의 `SETTLE_MAX`, 흥정 글 한도, T349의 금지 낱말 — 상수와 셈의 식(공백을 세는지). 그 식으로 이 계획 "글의 초안"의 글마다 글자 수.
- ⑬ `data/commissions/`에서 베아트리체 8단(206일차, "다시 내민 베기")을 귀띔하는 사연 · 한마디 문장(Grep `다시 내밀` · `다시 내민` · 120b의 `beatrice_show` 사연) — 한 문장을 그대로.
- ⑭ `docs/story/characters.md`에서 `draper_proxy` · `bet_witness` · `일정 밖` · `throw_match_s2` · `milliner_hold_s2_pre_mask`가 든 줄(줄 번호와 사람 절).
- ⑮ `tests/story_walk.gd` 880~900 · 1095~1150 · `story_walk_main.gd` 285~305: `walkfoe` 99-198 줄과 `walkfoeweek2` 줄이 골든 파일에 드는지(골든을 쓰는 함수가 어느 줄을 고르는지), `ACT3_RATIO_WINDOWS` 줄이 골든 밖인 까닭(어느 갈래로 찍히는지).
- ⑯ `tests/impact.psd1`의 `hand-act2-tails` 줄과 그 앞 주석.
- ⑰ T420(`long_frame_tests.gd` 250~300) · T189 ③(`week2_frame_tests.gd` 440~480) · T409(1880~1950) · T428(`chain_tests.gd` 1425~1445) · T429(1510~1525) · T481 · T467의 등록 줄(`run_tests.gd` 또는 그 파일 머리 표)과 본문 줄 범위.
- ⑱ `week2_frame_tests.gd`의 `_flag_sets`가 `story.act.3` · `diamante_met` · `lamberto_met`을 갈래에 넣는가(넣는 길 한 줄).
- ⑲ `docs/HANDOFF_BOARDS.md`의 판 S-L-7 절에 저장(`-Day 310`)을 사용자에게 넘겼다는 줄이 있는가.
- ⑳ `scripts/commission/target_part_condition.gd`의 `@export` 칸(유효타만 / 스침도를 가르는 칸 이름과 기본값), `sister_hat` · 손 스침도 판의 그 칸 값.
- ㉑ T238(`story_tests.gd` 985~1052): `opponent_08` · `opponent_16` · `opponent_17`이 이미 날 목록의 이야기 아닌 판에 서는가(`_recurring`의 `paths`에 드는가 — `day_*.tres` · `tail_*.tres`가 싣는 의뢰의 상대로 셈). 안 서던 상대면 그 상대를 쓰는 장 · 연계 이야기 id 목록(`CROSSOVER`에 줄이 들 후보).

### 커밋과 작업

| 커밋 | 작업 | 누가 | 대상 | 완료 확인 |
|---|---|---|---|---|
| **C1** 데이터 · 표 · 테스트 · 도구 | 1. 새 의뢰 다섯 | 구현자 | `data/commissions/variants/throw_match_s3.tres` · `throw_bet_s3.tres` · `milliner_hold_s3.tres` · `milliner_hold_s3_pre_mask.tres` · `clara_mask_s3.tres` — 같은 판 넷은 그 S2 파일을 베껴 글 · 플래그 칸만(3263 · 3265 · 3266), `throw_match_s3`은 3264의 판 값 · `veteran_3`의 조건 꼴(⑳의 스침도 칸). 글은 "글의 초안" | 구현자 보고에 파일마다 requires · excluded · 사연 글자 수 한 줄 |
| | 2. 기존 의뢰 아홉 | 구현자 | 3263의 여덟에 excluded `"story.act.3"`(기존 칸 끝에 더함 — 칸이 없으면 새 줄), `draper_proxy.tres`에 `requires_flags = PackedStringArray("diamante_met")`. 글 · 판 값 0줄 | `git diff --stat`이 아홉 파일 · 한두 줄씩 |
| | 3. 꼬리 일곱 | 구현자 | `data/days/tail_e1~7.tres`(새) — `tail_dK`를 베껴 3262 표대로(파일 칸 차례 = 묶음 차례, ext_resource는 쓰는 것만, `base_guests = 5`) | 구현자 보고에 파일마다 stem 차례 한 줄 |
| | 4. 일정 | 구현자 | `data/day_schedule.tres`: `tail_e1~7` ext_resource 일곱(id `te_1`~`te_7`, `td_` 줄들 뒤), 머리 `load_steps` 456 → 463. `days`의 250번째 칸부터 끝까지의 `td_` → `te_`(줄이 길면 스크래치패드의 PowerShell 한 번 — 250번째 칸 자리에서 갈라 뒤쪽만 바꾸고 UTF-8 BOM 없이 · 줄 끝 그대로). 249번째 칸까지 0자 | T420 ② ④ |
| | 5. 표 · 테스트 | 구현자 | 3268 전부 — `tests/story_tables.gd` · `long_frame_tests.gd` · `week2_frame_tests.gd`(T189 ③ · T409 · 접기 · `_flags_stand`(T1) · `_act_line_errors` · T487) · `character_tests.gd`(T426 ⑧ — 1442 · 1448 · 1486 · 1495의 부름과 기존 같음 단언 셋 1182 · 1205 · 1609 · 손 표 1184 · 1211의 고침(T3), 새 단언 ①~⑤) · `chain_tests.gd`(T404 · T428 · T429) · `stage6_tests.gd` · `score_script_tests.gd`(새 다섯의 대본 줄 — ⑩의 꼴, `ROW_COUNT` 438 → 438 + 줄 수) · ⑤ · ⑨에서 나온 수의 단언(의뢰 트리 268 → 273, 테스트 수 511 → 512 등) · ㉑에서 나온 `CROSSOVER` 줄 · `tests/impact.psd1` | 아래 V1 |
| | 6. 걷기 도구 | 구현자 | 3269 — `tests/story_walk.gd` · `story_walk_main.gd` · `run_story_walk.ps1` 89행 · T430 | V1의 T430 PASS |
| | 7. check | verifier(메인이 한 명령으로) | — | V1 |
| | 8. 골든 · 걷기 | verifier(메인이 `wait_turn.ps1 -Name story204`를 백그라운드로 받은 뒤 한 번에) | V2 | V2 |
| **C2** 인물 노트 | 9. 노트 · 자리 표 | 구현자 | `docs/story/characters.md`(ines · clara · gasparo S3 · gasparo S0 · 나오는 판 — "글의 초안"의 노트 줄), `docs/story/characters-audit.md` 139행 | V3(테스트가 노트를 읽음 — T422 · T423 · T424 · T425) |
| | 10. 끝 확인 | verifier | — | V3 |
| **C3** 문서 | 11. 문서 | 메인 | `docs/DECISIONS.md` 3262~3270 한 줄씩, `docs/BACKLOG.md`(113b-1 닫음 · 112b-1 3막 몫 닫음 — 2막 틈은 받아들임, 새 줄 204-N), `docs/rules/commissions.md` 133행(3막 꼬리 · 3막 문 자리 한 문장), `docs/rules/day-and-reputation.md` 20행(250일차부터 `tail_e1~7`), 로드맵 124 302행 끝 표시, `docs/PROGRESS.md` 끝, `docs/HANDOFF.md`, 판 S-L-7 저장(⑲가 넘겼다고 하면 `-Day 310` 다시 만듦 한 줄), 보고서 `docs/reports/204-act3-tails.md` | Grep으로 각 줄이 섬 |

- C1 안에서 구현자는 1 → 2 → 3 → 4 → 5 → 6 차례로 하고, 한 번에 넘긴다. V1이 이 계획의 단언으로 실패하면 실패 줄을 넘겨 한 번 고침(C1b), 둘째도 실패면 멈추고 메인이 3262의 차례 · 3263의 칸을 다시 본다(위험 R1).
- C2를 V3 앞에 두는 까닭: T422~T425가 인물 노트를 읽어 캐시 열쇠가 바뀐다 — 노트를 고친 뒤의 확인이 끝 확인이 된다.

## 확인

모든 명령은 `Set-Location C:\godot\bravi-story120d` 뒤. verifier가 돌리고 요약 줄만 돌려준다. `PARTIAL`이면 같은 명령을 다시(캐시에서 이어 감).

- **V1**(C1 작업 7): `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-story120d\tests\check.ps1 -Turn story204 -Budget 450`
  - 기대: tests **ALL PASS**(고른 몫 — T409 · T420 · T189 · T426 · T404 · T428 · T429 · T430 · T456 · T460 · T466 · T467 · T471 · T473 · T481 · **T487** · T406 · T238 · T490 · T117 · T349 · T572 · T601 · T609 포함) · UI DIFF 0 · 100일 storygold same · **storygold500만 DIFF**(처음 다른 날 ≥ 250 — `hand-act2-tails`가 고름). 머리 줄이 `CHECK: OK`가 아니어도 storygold500 밖의 DIFF · FAIL이 0이면 통과. storygold500의 처음 다른 날이 250 앞이면 실패.
  - UI DIFF가 `counter-ch12-key` · `closing-ch12-*`에만 서면(250일차 목록의 셋째가 `clara_mask_s3`이 됨) 메인이 장 셋을 `sonnet`에게 눈 판정으로 넘겨 "목록 글만 다름"이면 받고 UI 기준을 다시 쓴다(보고 3번에 적음).
- **V2**(C1 작업 8, 차례를 받은 verifier 한 번):
  - ⓐ `tests\golden\`의 `story_walk_100.txt` · `tale_walk_100.txt` · `tale_walk_100_nostory.txt` · `story_walk_500.txt`를 스크래치패드 `gold204\before\`에 베낌
  - ⓑ `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-story120d\tests\run_story_walk.ps1 -Mode base -Long -Hands always -WriteGolden`
  - ⓒ `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-story120d\tests\golden_day_diff.ps1 -Before <스크래치패드>\gold204\before -After C:\godot\bravi-story120d\tests\golden -MinDay 250 -SkipFrame` → `golddays` 줄 넷과 `RESULT`
  - 기대: `RESULT: OK`, 100일 골든 셋 `keys 0`, `story_walk_500`은 250일차 앞 `keys 0`. `EARLY`면 새 골든을 ⓐ로 되돌리고 멈춘다(메인이 까닭 — 249 앞 칸이 바뀜). 끝나면(실패해도) `wait_turn.ps1 -Name story204 -Release`.
  - ⓓ 이어서 `check.ps1 -Turn story204 -Budget 450 -Long` → `CHECK: OK`(storygold 셋 same · storylong OK). storylong 로그에서 손 여섯의 `bandact,<손>,3,*`(첫 줄) · `walkfoe,<손>,250-349,*` · `walkfoeweek2,*` · `walkfoeweek3,*` · `walkratio2`의 241-270 줄 · `walkcameo` · `walkgap2` 줄과, `digest,always,250`의 목록을 보고서 표로.
- **V3**(C2 작업 10 — 계획 번호가 바뀌는 커밋 앞): `check.ps1 -Turn story204 -Budget 450 -Full -Long` → **`CHECK: OK`**, tests **512** ALL PASS, UI 213, `fail: -`. `INFO T424`에서 ines · clara · gasparo의 S3 칸이 〔판〕으로 셈(배정 204 = 0).

**판정**(V2 ⓓ의 줄로):

| 볼 것 | 통과 |
|---|---|
| `bandact` 막 3 첫 줄 | 손 여섯이 203 보고서 표와 같다(always · half · halfb · declinekey 250, fail · failhurt 310) |
| `walkcameo` · 창 241-270 늘 해냄 셈 | 203 보고서와 같다(4 · 4 · 4 · 3 · 7 · 7) |
| `walkfoeweek2` | 손 여섯 모두 ≤ 6(99~198 — 바뀌지 않아야 함) |
| `walkfoeweek3` | 손 여섯 모두 ≤ 6. 넘는 상대가 있으면 그 상대 · 창 첫날을 보고 — 앞 셋이 `tail_d`와 같으니(T487 ⑥) 넘으면 `tail_d`의 창에서 이미 그랬는지 `walkfoeweek2` 견줌으로 가리고, 이 계획이 만든 넘침이면 실패 |
| `walkfoe,<손>,250-349` | 보고만(16 · 17 · 08이 앞 셋에 0 근처 — 넷째 뒤라서) |
| 250일차 always 목록 | `posted_nino` · `draper_gown_s1_paid` · `clara_mask_s3`(203의 셋째 `clara_mask_s2`가 바뀜) |

## 위험

- **R1 표 칸의 새 겹**: `act3_*` 칸은 접기 · 문 자리 · 같은 판 셈 넷(`_folded_copies` · `_act_line_errors` · T426 ⑧ · T404)이 함께 알아야 한다. 하나라도 빠지면 T409 ①("접은 의뢰 7") · T404("둘인 열쇠 셋") · T426이 잡는다 — 그 실패 줄이 곧 빠진 곳이다. 둘째 고침도 실패하면 메인이 3263을 "새 문 자리 줄"(before를 새로 짓는 꼴)로 바꿀지 본다.
- **R2 기존 파일 여덟의 excluded**: `tail_d*` · 249 앞 머리 날이 같은 파일을 싣는다. `story.act.3`이 249 앞에 서는 길이 있으면(시험 장 `-Mode act3` 등) 그 걷기에서 S2 글이 빠진다 — 실제 일정은 12장 `min_day` 250이라 없다. 골든 250 앞 다름 0이 게임 쪽을 지키지만 시험의 플래그 갈래는 잡지 못한다(1회차 T1 — 갈래에는 249 앞에도 `story.act.3`이 든다). 그 몫은 `_flags_stand`의 막 표시 거름(3268)과 T456 · T460 · T466 · T467 · T471 · T473 · T481이 지킨다. 그 거름이 막 표시가 든 갈래를 너무 많이 빼서 2막 창의 겹침을 놓칠 걱정은 작다 — `story.act.2` 갈래는 이미 같은 날로 걸러지고, `story.act.1`은 어느 의뢰도 보지 않는다.
- **R3 글이 뒤 계획과 엇갈림**: 가스파로 S3은 바르톨로를, 이네스 S3은 칙령 날짜를 말한다. 바르톨로가 ㉫(208, 260~300일차)에서 칼을 맡긴 뒤에도 `throw_bet_s3`이 그를 상대로 세운다 — 208이 바르톨로의 칼을 맡기는 판을 지으면 그 뒤 날의 가스파로 자리를 둘째 세트(`tail_e2*` — 212)나 결과 사본으로 바꿀지 정한다(BACKLOG 204-2). 이 계획의 글은 그의 앞날을 단정하지 않는다.
- **R4 "칙령의 날"의 되풀이(로드맵 R2)**: v2에서 칙령 날짜로 여는 사연은 둘(가스파로 · 클라라 M)이고, 이네스는 셋째 문장에서 말하며, `clara_mask_s3`은 판관 장부로만 연다(design 비차단). 꼴은 서로 다르다(묶인 꾸러미 · 배당판 · 기록되는 겨룸) — 판으로 서는 같은 꼴(구경꾼 줄 · 증인석)은 0. design 검토가 본다.
- **R5 이네스의 S3이 여섯째 자리**: TM은 `tail_d`에서도 여섯째라 별이 낮은 날에는 손님 줄 밖일 수 있다(2막의 S2도 같았다). 판 S-L-8 ④("S3 사본이 내 판 때문에로 읽히는가")가 묻는다.
- **R6 08의 쓰임**: 코르넬리아는 판이 많은 상대다(의뢰 열여덟). 꼬리에서는 이네스 자리 한 칸이라 앞 셋 빈도는 그대로다. ㉑이 T238의 줄을 요구하면 그 줄만 더한다.
- **R7 늦은 단과 T409 ④**: 3막 계획이 `tail_e`의 상대(01 · 02 · 03 · 06 · 07 · 08 · 11~17)에 250일차 뒤 늦은 단을 더하면 `LATE_TIERS`에 줄을 더해야 T409 ④가 선다(지금까지의 꼴 — 112 · 120).

## 뒤 계획 · 알릴 파일

**뒤 계획에 넘기는 것**
- **205**: A(`draper_apron`) · L(`legs_only` — `s2_end_split` 사본도 거르기의 규칙에 듦) · V · VX 줄에 `act3_*` 칸을 달고 사본을 `tail_e`에 싣는다(3263의 꼴 그대로, T426 ⑧ · T487이 그대로 본다). "결과로 갈리는 사람"은 205.
- **207 · 208 · 209**: 250일차 뒤 머리 날 파일은 머리 + `tail_e`의 그 칸 차례(T409 ⑤ 창 250~518). 머리 상대가 그날 꼬리 앞 둘에 없게(2976의 꼴).
- **212**: `tail_e2*` 여부(판 S-L-8 ③), BACKLOG 204-2(바르톨로 ㉫ 뒤의 가스파로 자리).
- **222**: `milliner_sleeve`의 꼬리 자리(문 `gemma_met`), 엔딩 뒤 `tail_f*`(S3 사본 excluded `story.interlude.3` — 3263의 칸에 `act4`를 더하는 꼴이 될 수 있음).

**규칙 · 도구 갈래에 알릴 파일**(그 갈래가 같은 파일을 고칠 때 받기 `NNNa`의 충돌 자리)
- `tests/story_tables.gd`(`TAIL_E_FROM` · `DOOR_SLOTS`의 `act3_*`), `tests/week2_frame_tests.gd`(T189 ③ · T409 · 접기 · `_act_line_errors` · T487), `tests/long_frame_tests.gd`(T420 · T430), `tests/chain_tests.gd`(T404 · T428 · T429), `tests/character_tests.gd`(T426 ⑧), `tests/stage6_tests.gd`, `tests/score_script_tests.gd`(`ROW_COUNT`), `tests/story_walk.gd` · `story_walk_main.gd` · `run_story_walk.ps1`(`walkfoeweek3`), `tests/impact.psd1`, `tests/golden/story_walk_500.txt`(250일차부터), `data/day_schedule.tres`(250~518 칸).
