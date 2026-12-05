# 계획 094 — 되풀이 입체화 시범(이네스 · 클라라 · 바르톨로의 S1)과 첫 재미 판 S-L-1

- 계획 번호: 094 · 버전 **v3** · 2026-12-06 (v1 → v2: 1회차 검토 차단 D1 · D2 · T1 · T2 · T3과 tech 비차단 제안 하나를 고침. v2 → v3: 2회차 검토 신규 차단 T4 — 정산 한마디의 두 줄 상한, 통과 조건 (가) · (나)를 둘 다 반영. 검토 상한 2회에 닿아 셋째 검토 없음 — 끝의 "검토 대응")
- 개발 단계: 6단계 뒤의 메인 스토리 묶음(진행 중 ①). 로드맵 `docs/plans/091-long-run-roadmap.md` 결정 2179의 계획(091 뒤 셋째 — 092 → 093 → 094). 메인이 대신 고르는 묶음.
- 번호: 결정 **2241~2254**(메인 묶음은 2200까지 썼고 규칙 갈래가 2201부터 쓴다 — 40칸을 비워 둔다. 작업 0이 두 나무에서 0인지 Grep), 테스트 **T426 · T427**(새), 고쳐 쓰는 것 T409 · T406의 `_flag_sets` · T198 · T404 · 상대별 명단 테스트(같은 ID).

## 사용자에게 물을 것

- **없다.** 단계를 넘지 않는다(로드맵 091 안, 2179 줄 그대로). 판 S-L-1의 물음 넷(2179 v3)은 그대로 두되 ④만 실제 차례에 맞게 넓혔다(v2 — 두 손 모두 8단을 사본보다 먼저 만나니 "못 해낸 손에게 실패 사본이 단을 납득시키는가"를 "37일차 정산의 귀띔이 첫 만남을 납득시키는가, 사본이 메웠는가 — 해냄 · 못 해냄 둘 다"로). 저장 날 하나만 정했다(36일차 → "37일차 아침 = 36일차 폐점 뒤" — 2251). 범위를 좁힌 셋(바르톨로 셋째 갈래의 까닭은 096으로, 거절 플래그 0, 클라라는 기계 확인만)은 위임 안의 작은 결정이라 "대신 고른 것"에 적었다.
- 판 S-L-1은 사용자가 직접 치르는 판이다. 이 계획은 판을 `docs/HANDOFF_BOARDS.md`에 올리기까지이고, 답을 기다리느라 멈추지 않는다(답은 096 · 081의 몫을 정한다 — 2179).

## 근거

- **로드맵 091**: 2179(범위 — 이네스 · 클라라 · 바르톨로의 S0 → S1을 1막 꼬리 세트 안에 두고 날 창과 결과 플래그로 가른다, 새 그림 0, 결과로 갈린 줄은 매듭 37일차 뒤에만 · 판 S-L-1 저장 25 · 36 · 40 · 55, 물음 넷 · 36일차 저장은 094가 정한다 · 이네스 S1이 매듭 뒤 며칠 안에 서게 날 창을 맞춘다), 2170(사본의 꼴 — 사연 · 한마디 넷 · 흥정 둘이 바뀌고 조건 · 상대가 바뀔 수 있음, 갈림 길 ③ 결과 플래그, "만난 횟수" 칸 없음, T192 데이터 규칙 그대로), 2171(늦은 단 — `from_day`는 궤적 판 바로 뒤, T113 그대로, 빠르게가 아니라 결이 다르게, 단은 결과로 갈리지 않고 까닭은 단 뒤 첫 판 사연의 성공 / 실패 사본 양쪽이 진다, `StyleTier.note` 칸 없음, 단을 놓는 계획이 그 날 뒤 봇 판을 다시 잰다), 2167 · 2168(노트 먼저, design 다섯 물음 ⓐ~ⓔ).
- **노트 `docs/story/characters.md`**: `bartolo` S1(늦은 단 37일차 무렵 · 이어 베기의 박이 바뀌는 짝 하나 · 갈림 셋: 해냄 "끊어 베고 다시 쥐어요" / `chain.fathers_sword.3`만 "아버지 칼이 무거워 베기가 길어졌어요" / 둘 다 없음 "막혀도 한 박을 더 이어요"), `ines` S1(꼬리 throw_match · sister_hat의 사본, 해냄 = 대련을 청함 · 못 해냄 = "마지막으로" 한 번 더 져 달라 · 거절 = 094가 플래그를 정함, 부분은 해냄 쪽이라고 적힘), `clara` S1(clara_mask의 사본, 해냄 = 앞문 · "제가 곤란해져요"가 한 번 빠짐, 못 해냄 = 덧문, 거절 = S0 그대로, 079 전에는 서지 않음).
- **자리 표 `docs/story/characters-audit.md`** 54행(094 몫 칸 3 · 이네스 · 클라라 단계 +1) · 17 · 22 · 23행. **093 보고서** 5번(넣을 것 넷), 결정 2195 · 2196.
- 코드 · 데이터로 확인한 것(이 파일을 쓸 때):
  - `Commission`(`scripts/commission/commission.gd` 84~91행): `sets_flags`(정산이면 결과와 상관없이) · `requires_flags` · `excluded_flags` · `success_flags`(충족도 > `tip_floor`). `day_state.gd` 757~766행 — 해냄 = `score > tip_floor`, `data/economy_rules.tres` `tip_floor = 70`. **그래서 부분(문턱 이하)은 해냄 플래그를 받지 못한다** — `sister_sword`의 부분 "칼은 떨어뜨렸는데 팔에 피"(3번 떨굼 100 − 피 40 = 60)는 못 해냄 쪽이다(노트와 다름 — 2243).
  - 거절이 남기는 데이터 플래그는 없다. 이야기를 돌려보내면 코드의 표시(`tale_closed.` · `tale_later.` — `tale_line.gd` 7~9행)만 남는다.
  - `variants/sister_sword.tres`: 바르톨로 01 · 무장 해제 셋 · `sets_flags ["knot.fathers_sword"]` · `requires ["chain.fathers_sword.3"]` · `excluded ["knot.fathers_sword"]`. 이야기 `data/tales/fathers_sword_4.tres` `from_day 37` · `decline_returns 0`. `data/days/day_37.tres`의 첫 자리.
  - `variants/clara_mask.tres`: 로산나 11 · 머리 유효타만 · 자세 7 · 3 · 플래그 0, 날 목록 · 꼬리에 없다.
  - S0 판: `throw_match.tres`(이네스 × 01, 져 주기, 보수 40 · 팁 30, 평판 3 / −1), `variants/sister_hat.tres`(이네스 × 06, 모자 유효타만, 모자 씌움, 자세 7 · 3). 둘 다 플래그 0.
  - 꼬리 판(`data/days/tail_1~7.tres`, 목록 여섯 · `base_guests 5` — 앞에서부터 손님이 오고 여섯째는 별이 높을 때만 오는 덤 자리, `day_data.gd` 6~9행): throw_match는 tail_2(5째) · 4(6째) · 5(5째) · 7(5째), sister_hat은 tail_1(4째) · 3(6째) · 6(3째). 36일차부터 d일차 = `tail_((d − 36) mod 7 + 1)` — 36 tail_1 · **37 day_37** · 38 tail_3 · 39 tail_4 · 40 tail_5 · 41 tail_6 · 42 tail_7 · 55 tail_6.
  - feather_cut(클라라) · first_blood(에밀리오) · throw_bet(가스파로)의 사연은 바르톨로의 모자 · 장터 망신 · 내기와 버릇 · 회수 귀띔뿐이다 — 매듭 뒤의 사실(빈 칼집 / 칼이 아직 허리에)과 어긋나는 문장이 없다.
  - 바르톨로 `data/opponents/opponent_01.tres`: 단 7(`tier_2`~`tier_7`, 4 · 5 · 6 · 7 · 9 · 11일차), 끝 단의 고유는 `t7_four`(네 번 베기, 변주 셋, 예비 0.9, 회수 1.8), 걸음 `step_cut_left` · `step_cut_right`(0.75) · `step_thrust`(0.65), 색 청록, 버릇 "막히면 큰 베기". 카운터의 "상대:" 줄이 단 숫자를 붙인다(`opponent_data.gd` 157~164행 `style_label` — "바르톨로 · 이어 베기 8단").
  - `tests/style_tests.gd`(v2에 더함): T113 `t113_limits`(553~588행)는 단을 따라 **읽을 양이 늘어야** 한다(578~581행 — `_reading_amount`(532행) = 길마다 1 + `cover_columns` 수 + 타격마다 (1 + 높이 수, 빈 heights는 1)). 01의 7단 고유 `t7_four`는 길 넷(뿌리 · `t6_four_b` · `t7_four_c` · `t7_four_d`), 길마다 타격 넷 · 높이 둘(베기 `[0, 1]` · 찌르기 `[1, 2]`) → 1 + 4 × 3 = 13, 묶음 **52**. 패턴 길이는 뿌리의 예비 + 걸음들의 `tell_time`(334~338행, 상한 3.5). `FROM_DAYS[BARTOLO_PATH]`(36~37행 `[4, 5, 6, 7, 9, 11]`)를 T112(233 · 236행) · T115(838행) · `style_label` 단언(310행, d = 40)이 쓴다. T116 (가)(1031행)는 `_last_attacks(bartolo)`(103행 — `tiers`의 끝)에서 "네 번 베기"를 찾는다. `at_tier(n)`의 n은 0이 원본이라 표시 단 − 1이다(7단 = `at_tier(6)` = `tiers[5]`).
  - 이벤트 골든(`tests/event_digest.gd`, `tests/golden/event_digest.txt`): 상대 11 × 단(1 · last) × 봇 둘 = 44줄. 91~108행 — 상대 파일의 데이터 해시가 바뀐 줄은 "INFO 건너뜀"이 된다(01을 고치면 01의 넷).
  - 걷기 골든의 `digest,` 줄(`tests/story_walk.gd` 346행)은 손 · 날 · 지은 줄 · flags · 싸운 수 · 돈 · 평판뿐이다 — 한마디 글은 들지 않는다.
  - 정산의 한마디 구간(`scripts/economy/settlement.gd` 42~48행): 0 이하 `fail_line` · 팁 문턱(70) 이하 `partial_line` · 그 위 `success_line` — 해냄 플래그(> 70)와 같은 문턱이다.
  - 정산 한마디의 길이(v3 — T4): 말풍선은 `settlement.gd` 91~94행 `Rect2(410, 70, 830, 96)` · 글자 20이라 두 줄까지다. 상한은 `tests/client_line_tests.gd` 50행 `SETTLE_MAX := 56`(흥정 대답 `HAGGLE_MAX := 44`, 금지 글자 `FORBIDDEN` 53행), 177행이 `line.length()`(공백 · 문장부호 포함)로 센다. 그 테스트의 `PATHS`(12~48행)에는 `sister_sword` · `sister_hat` · `clara_mask`와 새 사본이 없고, 192~193행이 "서로 다른 fail_line · partial_line 수 = `PATHS` 수"를 단언한다. 지금 `sister_sword`의 세 줄은 해냄 53 · 부분 44 · 못 해냄 35자(손으로 셈).
  - 테스트: T409(`tests/week2_frame_tests.gd` 1360~1418행 — ① 꼬리 판 목록 6 · 의뢰인 겹침 0 ④ 15~98일차 되풀이 판이 `_tier_of(.., 999)` 끝 단 ⑤ 머리 날 파일 = 머리 + 그날 꼬리 − 머리 의뢰인), `_flag_sets()`(같은 파일 681~705행), `FROM_DAYS`(42~45행, 01 = `[4, 5, 6, 7, 9, 11]`), 버릇 귀띔 `tests/habit_tests.gd` 595행 `HINT_WORDS`(01 "막히면" · 06 "챙" · 11 "고쳐 쓰" — 첫 문단).
  - 봇 판: `tests/verify.ps1`의 `father3*` · `father4*`는 `-Tier 7`로 박혀 있다(230~234행). `tierwrong` · `tierclean`은 `-Tier last`(106~107행). 대련 띠는 결정 662(`spar` 평균 35~60초 · 100점 54/60 이상 · 시간 초과 6 이하, `sparwrong` 100점 30/60 이상 · 시간 초과 12 이하).
  - 저장 도구 `tools/play-story-ch1.ps1`: `-Day 20|25|30`(076c — 100일 골든 걷기의 늘 해냄 손의 그날 아침, `user://bravi_story_d<N>_save.json`, `STORY SAVE FRONT` 줄에 앞 손님 셋), 쓰는 쪽은 `tests/story_save_main.gd`.
  - 지금 수: tests 324(조각 A 84 · B 77 · C 82 · D 81) · UI 149 · 이벤트 골든 44 · 골든 일곱 SAME.

## 목표와 범위

이번 작업으로 확인할 결과:

1. **이네스가 내 판의 결과로 바뀐 사연으로 온다**: 37일차 매듭(`sister_sword`)을 해낸 손에게는 꼬리의 throw_match · sister_hat 자리에 S1 해냄 사본(throw_match 자리는 져 주기 대신 **대련**)이, 못 해낸 손(부분 포함)에게는 S1 못 해냄 사본이 선다. 거절했거나 못 만난 손은 S0이 그대로 돈다. 늘 해냄 손에게 첫 S1 사본은 38~40일차에 온다.
2. **바르톨로에게 늦은 단 하나(8단, 38일차부터 모든 손)** — 이어 베기에 "고쳐 쥠"의 긴 박이 낀 고유 짝 하나. T113 안(읽을 양이 7단보다 늘어남 — 2245의 셈)이고, 까닭은 단보다 앞선 37일차 매듭 `sister_sword`의 정산 한마디가 먼저 비치고(해냄 / 부분 · 못 해냄 두 갈래) 이네스 throw_match 사본 둘의 첫 문단이 잇는다.
3. **클라라의 S1 사본 둘과 `clara_mask`의 플래그 둘**이 데이터에 서고 기계 확인(T426)을 지난다. 날 목록에는 넣지 않는다 — 079가 `clara_mask`를 꼬리에 넣을 때 사본도 그 바로 뒤에 들고(T426 ⑤가 강제), 클라라 사본을 판에서 보는 것은 079의 판이다.
4. 저장 도구가 판 S-L-1의 저장 넷(25 · 37 · 40 · 55일차 아침, 40 · 55에는 못 해냄 갈래 `-KnotFail`)을 쓰고, 판 S-L-1이 `docs/HANDOFF_BOARDS.md`에 선다.
5. tests **326** ALL PASS(T426 · T427 새), 걷기 `band` · `bandend` · `walkchain` · `walkknot` 그대로, 골든은 처음 다른 날 ≥ 37(37일차는 늘 해냄 손 digest의 flags 칸에 `sister_sword_kept` 하나만 — 기계로 견줌), 이벤트 골든은 01의 넷만 다시 씀, 새 대련 사본이 결정 662의 띠 안.

범위 밖: feather_cut · first_blood · throw_bet의 사본(2246), 바르톨로 셋째 갈래(`chain.fathers_sword.3` 없음)와 매듭을 거절했거나 38일차까지 못 만난 손에게 줄 단의 까닭 · 도시 소식 줄(096 — 2245), 거절을 가르는 플래그(2243), 꼬리 판의 차례 · 날 목록 · 머리 날 파일(2247), 다른 되풀이 인물의 S1 · 늦은 단(096), 게임 코드(`scripts/`) · 새 조건 · 새 그림 · 새 포즈 그림 0.

## 설계 결정

2241. **폭**(**메인이 대신 고름**): 새 의뢰 여섯(`data/commissions/variants/` — 이네스 넷 · 클라라 둘), 고친 의뢰 넷(`throw_match` · `sister_hat` · `sister_sword` · `clara_mask` — 플래그 칸, 그리고 `sister_sword`의 정산 한마디 셋을 단의 귀띔이 든 두 줄 안의 글로 고쳐 씀 — 2245), 꼬리 판 일곱(사본을 S0 바로 뒤에 — 자리만), 상대 파일 하나(`opponent_01` — 단 하나와 그 걸음), 표 둘(`RECURRING_STEPS` · `LATE_TIERS`), 새 테스트 둘(T426 · T427), 고친 테스트(T409 · `_flag_sets` · T198 · T404 · 명단 · `FROM_DAYS`), 봇 단계 둘, 저장 도구, 골든. `scripts/` 0줄 · 새 그림 0 · 머리 날 파일 0 · 날 목록(`day_schedule.tres`) 0. 076b 급.

2242. **사본의 꼴**(096이 그대로 쓴다):
- 이름: `<S0 판>_s<단계>_<kept|failed>.tres`, `data/commissions/variants/`. 이번 여섯: `throw_match_s1_kept` · `throw_match_s1_failed` · `sister_hat_s1_kept` · `sister_hat_s1_failed` · `clara_mask_s1_kept` · `clara_mask_s1_failed`.
- 갈림 셋(한 묶음 = S0 + 사본 둘, 어느 flags에서도 정확히 하나만 선다):
  - S0: `excluded_flags`에 그 묶음의 **정산 표시**(done).
  - kept: `requires_flags`에 **해냄 표시**(kept).
  - failed: `requires_flags`에 done, `excluded_flags`에 kept.
- 자리: 꼬리 판에서 S0 바로 뒤에 kept · failed 차례로. 거른 뒤의 목록에서 사본이 S0의 자리를 그대로 잇는다 — 손님 수 · 앞 셋 · 져 주기 자리(T409 ⑥)가 S0과 같다.
- **같은 판 값**: 의뢰인 이름 · 그림 · 상대 · 무대는 늘 S0과 같다. `same_duel`인 사본은 조건(스크립트와 칸 값) · 자세 두 칸 · 모자 · 보수 · 팁 · 평판 · 흥정 별도 같다 — 바뀌는 것은 사연 · 한마디 넷 · 흥정 둘뿐. 이번에 `same_duel`이 아닌 것은 `throw_match_s1_kept` 하나(대련 — 2243). 까닭: 같은 판이면 되풀이의 빠른 손맛(물음 ③)이 사연만 바꾼 채 남고, 골든 · 봇 판의 다름이 그 하나로 좁혀진다.
- 표: `tests/story_tables.gd`에 `RECURRING_STEPS`(묶음마다 `base` · `kept` · `failed` · `done_flag` · `kept_flag` · `same_duel_kept` · `same_duel_failed` · `done_from_day` · `decision`). `done_from_day`는 done 표시를 남기는 판이 처음 설 수 있는 날이다 — 이네스 묶음 37(`fathers_sword_4`의 `from_day`), 클라라 묶음 −1(done을 남기는 `clara_mask`가 아직 어느 날 목록에도 없다 — 079가 꼬리에 넣을 때 그 꼬리가 처음 서는 날로 고친다). T426 ⑤의 범위를 정한다. T426 · T409 · T198 · T404 · `_flag_sets`가 이 표를 읽는다.
- 조합 셈: `same_duel` 사본은 제 S0과 **한 판**으로 센다(T198 ② ③ · T404 둘인 열쇠의 셈 밖). `same_duel`이 아닌 사본은 새 판으로 센다(대련 × 01은 새 조합 — T198 ②에 든다).
- 사본은 플래그를 남기지 않는다(클라라의 failed만 예외 — 2244). S2부터는 097이 다음 묶음을 연다.
- 되돌리기: 쉽다 — 사본 파일과 꼬리 판의 줄, S0의 `excluded_flags`를 지우면 옛 판이다.

2243. **이네스의 갈림**:
- `variants/sister_sword.tres`에 `success_flags = ["sister_sword_kept"]`. done = `knot.fathers_sword`(이미 있음), kept = `sister_sword_kept`.
- `throw_match.tres` · `variants/sister_hat.tres`에 `excluded_flags = ["knot.fathers_sword"]`. 1~37일차에는 매듭이 없어 아무것도 바뀌지 않는다.
- **부분은 못 해냄 쪽이다**(엔진 — 해냄 플래그는 충족도 > 70만). 노트 `ines` S1의 "부분은 해냄 쪽"을 C3에서 고친다. 그래서 못 해냄 사본의 글은 칼이 어디 있는지 단정하지 않는다("그날 뒤로" — 칼을 떨궜으나 피를 본 손과 칼이 허리에 남은 손 모두에 맞게).
- **거절 플래그는 더하지 않는다**: 돌려보냄은 데이터 플래그를 남기지 못하고(`sets_flags`는 정산에서만), 코드 표시(`tale_closed.fathers_sword_4`)를 데이터의 문으로 쓰는 것은 규칙 갈래의 몫이다. 거절한 손은 S0이 그대로 돈다 — "제가 숨겨 볼게요" 뒤에도 같은 부탁이 오는 것이 거절의 모습이다. 거절의 S1은 097(S2 — 칙령 앞의 이네스)이나 096이 고른다.
- throw_match 자리의 해냄 사본은 **대련**(`SPAR`, 무너뜨림 셋 · 베지 않음)이다(노트 S1 "몰래 짜던 판의 반대는 양쪽이 다 아는 판"). 조건 칸은 `data/commissions/spar.tres`의 조건을 그대로 옮기고 자세 두 칸은 `3 · 3`에서 시작한다(봇 판 2249). 보수 · 팁은 throw_match(40 · 30), 평판은 대련의 꼴(결정 661 — `win` 없음, `{"accept": 0, "success": 4, "fail": -1}`), 흥정 별 4.
- sister_hat 자리의 사본 둘은 `same_duel`(모자 × 06).

2244. **클라라의 갈림 — 데이터만, 꼬리는 079**(**메인이 대신 고름** — HANDOFF ②):
- `variants/clara_mask.tres`에 `sets_flags = ["clara_mask_done"]` · `success_flags = ["clara_mask_kept"]` · `excluded_flags = ["clara_mask_done"]`.
- 사본 둘은 `same_duel`(머리 유효타만 × 11, 자세 7 · 3). **failed 사본에만 `success_flags = ["clara_mask_kept"]`** — 같은 조건을 다시 해내면 가면이 벗겨진 것이니 다음 날부터 해냄 사본이 선다(되찾음). 이네스는 매듭이 닫혀 되찾음이 없다.
- 확인은 기계만(T426 · T117 · T349 · T425). 까닭:
  - 079 전에는 `clara_mask`가 날 목록에 없어 어떤 저장으로도 클라라 사본을 볼 수 없다. 판 S-L-1은 이네스 · 바르톨로로 물음 넷에 답한다.
  - 사본을 지금 쓰면 2179의 범위와 자리 표의 배정(클라라 단계 +1)이 이 계획에서 닫히고, 079는 꼬리에 S0과 사본을 함께 넣기만 하면 된다(T426 ⑤가 빠뜨림을 잡는다).
  - 다른 길(079로 미룸)은 버린다: 079(057 급)가 로산나 연계 둘에 클라라의 갈림까지 지게 된다.
- 079에 넘김: 로산나의 노트(079가 채움)와 사본 글이 어긋나면 079가 사본의 사연 둘을 고친다. 판에서 보는 것은 079의 판이다.

2245. **바르톨로의 늦은 단 — 8단 "끊어 베기"**:
- `opponent_01.tres`에 `tier_8`(`from_day = 38` — 매듭 이야기 `fathers_sword_4`의 `from_day` 37 바로 뒤, 2171). 공격 목록 = `tier_7`의 목록에서 고유 `t7_four` 하나만 새 고유 `t8_regrip`으로 바꾼다(기본은 그대로 — "기본과 고유를 한날에 함께 올리지 않는다").
- `t8_regrip`(이름 "끊어 베기", `signature = true`, 색은 `pose_color` 청록 그대로, 예비 0.9 · 회수 1.8 · 무게 · `is_big` · 뿌리의 `heights [0, 1]`은 `t7_four`와 같음): 길마다 타격 넷 — ① 뿌리의 베기(예비 0.9) → ② 걸음(0.75) → ③ 걸음(0.75, 찌르기면 0.65) → **고쳐 쥠의 긴 박** → ④ 마지막 베기(새 걸음 `step_regrip_left` · `step_regrip_right`). 긴 박은 ④ 걸음의 `tell_time` **1.0**이다.
- 고쳐 쥠 걸음 `step_regrip_*`: `step_cut_left` · `step_cut_right`의 사본(포즈 · 색 · `recovery_time` · 무게 같음)이고 두 칸만 다르다 — `tell_time = 1.0`, `heights = [0, 1, 2]`(위 · 가운데 · 아래). 고쳐 쥔 뒤의 마지막 베기는 아래까지 올 수 있다 — 긴 박 동안 다음 베기의 예비 포즈와 그 높이가 오래 보이니 "결이 다르게"(2171)이고, 읽을 양이 늘어나는 자리다(아래 셈).
- 길 넷(`t7_four`의 네 길 꼴을 따른다 — R 오른쪽 베기 · L 왼쪽 베기 · T 찌르기 · ‖ 고쳐 쥠):
  - `t8_regrip`(뿌리, 방향 2): R → L → R → ‖L
  - `t8_regrip_b`(방향 0): L → R → L → ‖R
  - `t8_regrip_c`(방향 2): R → L → T → ‖R
  - `t8_regrip_d`(방향 0): L → R → T → ‖L
- **T113의 셈**(구현자가 바꾸면 이 셈을 다시 적어 보고):
  - 길이: 베기만 있는 길 0.9 + 0.75 + 0.75 + 1.0 = **3.40**, 찌르기가 낀 길 0.9 + 0.75 + 0.65 + 1.0 = **3.30** — 상한 3.5 안. 걸음 간격 최소 0.65 ≥ 0.55. 예비 0.9는 7단과 같다(이름이 "끊어 베기"로 새라 `_min_tells`가 견줄 짝은 없다).
  - 읽을 양: 길마다 1 + (1 + 2) × 3 + (1 + 3) = **14**, 길 넷 **56** > 7단 `t7_four` **52**. 기본 공격은 같은 자원이니 단 전체의 읽을 양도 8단 = 7단 + 4로 는다(578~581행 통과).
  - 기본은 그대로 · 고유만 바뀜(582~587행 통과), 타격 4 ≤ 4.
- **줄임 사다리**(위험 W3 — 읽을 양 > 52를 지키는 걸음만):
  - 길이가 걸리면(셈으로는 걸리지 않는다) 고쳐 쥠 박 1.0 → 0.95(길이 3.35 · 3.25). 읽을 양 그대로 56.
  - `heights [0, 1, 2]`가 다른 테스트(포즈 · 버릇 · 부위 · 봇)에 걸리면 고쳐 쥠 걸음을 `[0, 1]`로 되돌리고 다섯째 길 `t8_regrip_e`(방향 2: R → T → L → ‖R)를 더한다 — 길 다섯 × 13 = **65** > 52, 길이 3.30.
  - 타격 셋 길(v1의 마지막 걸음)은 버린다 — 길 넷이면 4 × (1 + 3 + 3 + 4) = 44 ≤ 52라 T113이 막는다.
  - 둘 다 걸리면 C1b를 멈추고 메인이 고른다.
- 버릇은 그대로(원칙 4). `mark_shape`(박 막대)는 쓰지 않는다 — 아고스티노의 표지라서다. 긴 박은 사연의 귀띔으로 읽힌다.
- **단은 결과로 갈리지 않는다**(2171): 38일차부터 모든 손에 같은 짝이 선다.
- **까닭이 단보다 먼저 온다**(v2 — D1): 실제 꼬리에서는 이네스 사본보다 바르톨로 판이 먼저 온다(38 tail_3: throw_bet 4째 · first_blood 5째 / 39 tail_4: throw_bet 4째 · feather_cut 5째 / 40 tail_5: feather_cut 2째가 throw_match 5째보다 앞). 그래서 "단 뒤 첫 판"(2171)은 늘 첫 문단을 바꾸지 않는 판(2246)이고, 사본에만 까닭을 실으면 매듭을 치른 모든 손이 8단을 까닭 없이 한~세 번 먼저 만난다. 고른 길: **까닭의 첫 귀띔을 단 하루 전, 37일차 매듭 `sister_sword`의 정산 한마디 안에 둔다** — 매듭을 치른 모든 손이 38일차 전에 본다. 사본의 첫 문단은 같은 까닭을 다시 말해 잇는다. 2171을 "단 뒤 첫 판의 사연"으로 지키는 다른 길(feather_cut · first_blood · throw_bet의 사본)은 2246의 범위를 넓히고 096의 몫을 당겨 버리므로 고르지 않는다.
  - v3(T4): 원래 문장 끝에 한 줄을 더하면 87 · 75 · 65자로 두 줄 상한(`SETTLE_MAX` 56 — 근거)을 넘는다. 그래서 세 줄을 **원래 문장까지 함께 고쳐 써** 귀띔을 넣고 각각 56자 이하로 한다(정본과 글자 수는 "사본의 글"의 `sister_sword` 절, 확인은 T426 ⑦ — 2248).
  - 해냄(`success_line` — 해냄 플래그와 같은 문턱 > 70, 곧 칼 세 번 떨굼 · 피 없음): 빈 칼집으로 돌아온 사실 + "베다가 끊고 칼을 다시 쥠"(고쳐 쥠의 긴 박).
  - 부분 · 못 해냄(`partial_line` · `fail_line` — 문턱 이하): 같은 귀띔 한 마디 "아버지 칼이 무거워 베기가 길어진대요." 부분은 "또 이를 갈아요"를 남겨 못 해냄 사본의 "그날 뒤로 … 이를 갈며"로 잇고, 못 해냄은 "칼은 아직 오라버니 허리에"를 남긴다. 귀띔 한 마디는 칼이 어디 있는지 단정하지 않는다.
  - 사본의 첫 문단(이어받음): kept "칼을 세 번 떨군 뒤로 오라버니는 이어 베다가 한 번 끊고, 칼을 고쳐 쥔 다음 마저 베요." / failed "아버지 칼이 무거워 베기가 길어졌대요. 이어 베다가 한 번 멈칫하고 한 박을 더 베요." 네 글 모두 같은 짝(긴 박 뒤 한 번 더)을 설명한다.
  - 정산 한마디는 걷기 골든의 `digest,` 줄에 들지 않아(근거 — `story_walk.gd` 346행) 2250의 37일차 견줌은 그대로다. `sister_sword`는 `client_line_tests.gd`의 `PATHS`에 없어 그 테스트는 이 글을 보지 않는다 — 길이 · 금지 글자는 T426 ⑦이 본다(`chain_tests.gd` 650행의 금지 글자 확인은 그대로). 그 밖에 글을 박은 테스트는 구현자가 `sister_sword`를 Grep해 명단을 보고한다.
- **범위를 좁힌 것**(**메인이 대신 고름**): 노트의 셋째 갈래(`chain.fathers_sword.3` 없음 — "막혀도 한 박을 더 이어요")와 매듭을 거절했거나 38일차까지 못 만난 손(정산 한마디를 단 전에 보지 못한다)의 까닭은 이 계획에서 싣지 않는다. 그 손들에게는 38일차 이후에도 S0 판뿐인데, S0 판은 1일차부터 서는 판이라 "단 뒤"의 글을 날로 거를 자리가 없다(의뢰에는 날 칸이 없다). 096의 막간 꼬리 세트 `tail_b*`가 날로 거르는 자리이므로 거기서 싣는다. 도시 소식(`StoryNews`)은 장의 첫날에 묶여 있어(손마다 다름) 38일차에 맞출 수 없어 쓰지 않는다. 그 손들도 카운터의 "이어 베기 8단"으로 단이 오른 것은 본다. 판 S-L-1 물음 ④가 앞선 귀띔이 첫 만남을 납득시키는지 묻는다.
- 되돌리기: 쉽다 — `tier_8`과 그 걸음 둘 · 길 넷을 지우고 `sister_sword`의 한마디 셋을 옛 글(근거의 길이 줄 — git에 있음)로 되돌리면 7단에서 머문다.

2246. **S0 꼬리 판 갈아 끼움은 throw_match · sister_hat 둘만**(**메인이 대신 고름** — HANDOFF ③): HANDOFF는 넷(throw_match · sister_hat · feather_cut · first_blood)을 적었지만 노트 `bartolo` S1(093 C3b의 design 점검을 지난 줄)은 "꼬리의 나머지 셋(feather_cut · first_blood · throw_bet)은 첫 문단을 바꾸지 않는다"이다. 셋의 사연을 이 파일을 쓸 때 다시 읽었다 — 모자값 · 장터 망신 · 내기와 버릇("막히면") · 회수("베고 나면 허우적") 귀띔뿐이라 매듭 뒤에도, 8단 뒤에도 맞다(8단은 고유 하나만 바꾸고 버릇 · 기본 공격은 그대로). 그래서 노트를 따른다. 셋의 의뢰인(클라라 · 에밀리오 · 가스파로)의 S1은 096의 몫이다(클라라는 2244의 clara_mask 묶음).

2247. **날 창 — 꼬리 판의 차례는 그대로 둔다**(HANDOFF ⑤ "이네스 S1 사본이 매듭 뒤 며칠 안에"):
- 매듭 37일차 뒤의 이네스 자리: 38 tail_3(sister_hat 6째 — 덤 자리) · 39 tail_4(throw_match 6째 — 덤) · **40 tail_5(throw_match 5째)** · 41 tail_6(sister_hat 3째) · 42 tail_7(throw_match 5째). 손님 여섯(별이 높음)이면 38일차, 다섯이면 40일차에 첫 사본이 선다 — 이레 꼬리의 최대 7일 기다림보다 짧아 맞출 것이 없다. 다만 38~40일차의 바르톨로 판은 손님 수와 상관없이 사본보다 앞에 오므로, 8단의 까닭은 사본의 자리가 아니라 37일차 정산 한마디가 먼저 진다(2245 "까닭이 단보다 먼저 온다").
- 차례를 바꾸면 33일차(tail_5의 첫 날)부터 골든 · T409 ⑥이 흔들리므로 바꾸지 않는다. 확인은 저장 도구의 줄(2251 `STORY SAVE LINE`)로 — 40일차 아침의 두 손(늘 해냄 · `-KnotFail`)에서 이네스 사본이 그날 손님 수 안에 있어야 한다(완료 기준 4). 밖이면 위험 W2의 갈래.

2248. **테스트**:
- **T426(새, `tests/character_tests.gd`) — 되풀이 사본 묶음**(`RECURRING_STEPS`의 줄마다):
  - ① flags {} · {done} · {done, kept}(그리고 다른 묶음의 표시를 함께 가진 갈래)에서 S0 · failed · kept가 정확히 하나씩 차례로 선다(`Commission`의 목록에 서는가 함수).
  - ② 문 칸: S0 `excluded`에 done, kept `requires`에 kept, failed `requires`에 done · `excluded`에 kept.
  - ③ done · kept 표시를 남기는 의뢰가 데이터에 있다(`sets_flags` · `success_flags` — 고아 0).
  - ④ 의뢰인 이름 · 그림 · 상대 · 무대가 S0과 같고, `same_duel`이면 조건(스크립트 경로와 내보낸 칸 값) · `opponent_posture_max` · `opponent_recover_posture` · `opponent_wears_hat` · `base_reward` · `tip_max` · `reputation_effect` · `haggle_min_stars`가 같다.
  - ⑤ 자리(v2 — T3으로 범위를 좁힘):
    - (가) **S0이 있으면 바로 뒤에 kept · failed** — 볼 목록은 꼬리 판(`tail_1~7`) 전부와, 날 번호가 그 묶음의 `done_from_day` 이상인 머리 날 파일(`day_NN`)뿐이다. `done_from_day` 전의 머리 날 파일은 done이 아직 설 수 없어 S0만 있어도 된다(지금 `day_01~34`의 throw_match · sister_hat이 그렇다). 지금 데이터로 보는 머리 날 파일은 이네스 묶음의 `day_37` 하나(throw_match · sister_hat 없음 — 통과), 클라라 묶음(−1)은 머리 날 파일을 보지 않는다.
    - (나) **사본만 선 목록은 없다** — 일정이 쓰는 모든 날 목록(꼬리 · 머리 날 파일 전부)에서 사본은 늘 제 S0 바로 뒤에만 있다.
    - (다) `done_from_day`의 값: 이네스 묶음은 done을 남기는 의뢰(`sister_sword`)를 여는 이야기 `fathers_sword_4`의 `from_day`와 같다. −1인 묶음은 그 S0이 어느 날 목록에도 없다(079가 꼬리에 넣으면 이 단언이 표를 고치게 한다).
  - ⑥ 사연이 S0과 다르고 첫 문단도 다르다.
  - ⑦(v3 — T4) **글의 상한**: 묶음마다 S0 · kept · failed와 ③에서 찾은 done · kept 표시를 남기는 의뢰(이네스 묶음은 `sister_sword`, 클라라 묶음은 `clara_mask` 자신)의 `success_line` · `partial_line` · `fail_line`이 비지 않고 `length()` ≤ `SETTLE_MAX`, 흥정 대답 둘이 ≤ `HAGGLE_MAX`, 세 줄 · 두 대답에 `FORBIDDEN` 글자 0. 상수는 `client_line_tests.gd`를 preload해 그 값을 쓴다(숫자를 새로 박지 않는다 — 말풍선이 바뀌면 한 곳만 고친다). 실패 메시지에 의뢰 · 칸 · 글자 수 · 글을 적는다.
  - 어김 단언 다섯(fixture로): 문 칸 하나를 지운 묶음 · `same_duel`인데 보수가 다른 사본 · 꼬리 fixture에서 S0 뒤가 아닌 자리의 사본(⑤ 나) · **`done_from_day` 이상인 날 번호의 머리 날 fixture에 S0만 있고 사본이 없는 목록**(⑤ 가) · **`SETTLE_MAX` + 1자의 `partial_line`을 가진 사본**(⑦)이 잡힌다. 그리고 같은 S0-만 목록을 `done_from_day` 전의 날 번호로 주면 잡히지 않는다(범위 밖 — 오탐 0).
  - ⑦을 T426에 둔 까닭(`PATHS`에 넣는 길을 버림): 사본은 S0의 글을 그대로 옮기는 칸이 있다(2254 — `throw_match_s1_kept` 밖의 다섯은 `partial_line`, `sister_hat_s1_failed`는 `fail_line`까지) — `PATHS`에 넣으면 192~193행의 "서로 다른 fail_line · partial_line 수 = `PATHS` 수"가 깨져 그 단언을 사본 면제로 고쳐야 한다. T426은 `RECURRING_STEPS`를 따라 돌아 096 · 097의 사본도 줄 더함 없이 상한을 본다. `client_line_tests.gd`는 0줄 고침(preload만 당함).
- **T427(새, `tests/character_tests.gd`) — 늦은 단**(`LATE_TIERS` — `{"opponent_01": {"tier": 8, "from_day": 38, "after_tale": "fathers_sword_4", "decision": 2245}}`):
  - ① 그 단의 `from_day` = `after_tale`의 `from_day` + 1.
  - ② 공격 목록이 바로 앞 단과 고유(`signature`) 하나만 다르고 기본 공격은 같은 자원이다.
  - ③ 그 상대의 늦은 단이 아닌 단은 모두 `from_day` ≤ 16(1주차 사다리)이다.
  - 어김 단언 둘(fixture: 기본까지 바뀐 늦은 단 · `from_day`가 어긋난 늦은 단).
- **고쳐 쓰는 것**:
  - T409(`week2_frame_tests.gd`) ① 꼬리 판 목록 수와 의뢰인 겹침은 `RECURRING_STEPS`의 사본을 S0 하나로 접어 센다. ④ "끝 단"은 `LATE_TIERS`의 단을 뺀 끝 단이다(15~98일차 — 38일차부터 01은 8단이라 "늦은 단을 뺀 끝 단 이상"). ⑤ 머리 날 파일 견줌은 꼬리 판의 `requires_flags`가 빈 판만 본다(사본은 머리 날 파일 37일차까지 설 수 없다).
  - `_flag_sets()`(같은 파일): `RECURRING_STEPS`의 갈래(묶음마다 {done} · {done, kept}, 묶음 둘의 합)를 `base[5]` · `base[6]`에 더한다. 같은 꼴의 `_flag_sets`가 `tests/week_tests.gd`에도 있으면 같이(구현자가 Grep).
  - `FROM_DAYS[1]`(같은 파일 43행): `[4, 5, 6, 7, 9, 11, 38]`.
  - `tests/style_tests.gd`(v2 — T2): `FROM_DAYS[BARTOLO_PATH]`(37행)에 38 → `[4, 5, 6, 7, 9, 11, 38]`. 이 상수를 읽는 T112(233행 단 수와 날 · 236행 −3~39일 `tier_for_day`) · T115(838행) · `style_label` 단언(310행 — d = 40이면 "바르톨로 · 이어 베기 8단"을 기대하게 된다)은 상수를 따라 맞춰지므로 줄을 따로 고치지 않는다. T116 (가)(1031행)는 `_last_attacks(bartolo)` 대신 **7단을 직접** 본다 — `bartolo.tiers[5].attacks`(= `at_tier(6)`. `at_tier(7)`은 8단이다). 단언은 지우지 않는다. 같은 파일에서 `_last_attacks(bartolo)`를 쓰는 다른 줄은 구현자가 Grep해 명단을 보고한다(고칠지는 메인).
  - T198(`tests/stage6_tests.gd`) · T404(짝 · 둘인 열쇠): `same_duel` 사본은 S0과 한 판으로 센다(2242).
  - 상대별 명단 테스트(`second_opponent_tests.gd` 01 · `sixth_opponent_tests.gd` 06 · 열한째 상대의 명단 테스트 11)에 새 판, `tests/counter_art_tests.gd` `PORTRAITS` · `tests/stage_tests.gd` `ASSIGNED`에 여섯 줄.
  - 01의 단 수 · 날을 박은 단언(`tier_count` · `tiers.size()` · 7단)은 구현자가 Grep해 8단으로(연습 화면의 단 고르기 포함).
- 수: tests 324 → **326**.

2249. **봇 판**(075c · 076b의 꼴):
- 새 단계 둘: `ines1spar`(`throw_match_s1_kept.tres`, `-Tier last` = 8단, 나머지 인자는 `verify.ps1`의 `spar` 단계 그대로 — `-Opening 3 -Nine -Finisher off -Runs 60`) · `ines1sparwrong`(같고 `-Miss 0.1`). 띠는 결정 662의 (가) · (나) 그대로.
- 사다리: 밖이면 `throw_match_s1_kept`의 자세 두 칸만 한 걸음씩, 두 걸음까지. 남으면 수를 판에(S-L-1이 "대련이 길다 / 짧다"를 본다).
- 다시 재는 것(새 단 — V0에서 바탕을 먼저 잰다): `tierwrong` · `tierclean`의 01 줄, 그리고 `verify.ps1`에서 01을 `-Tier last`로 재는 단계 전부(구현자가 Grep해 명단을 보고 — `father3*` · `father4*`는 `-Tier 7`로 박혀 있어 그대로). 띠가 있는 단계는 띠 안, 띠 없는 단계는 V0과 나란히 적는다.
- `same_duel` 사본(이네스 넷 가운데 셋 · 클라라 둘)은 따로 재지 않는다 — T426 ④가 S0과 같은 판임을 지키고, S0을 재는 단계가 그 수다.

2250. **골든**(`tests/golden/`):
- 다시 쓰는 것: 100일 셋(`story_walk_100` · `tale_walk_100` · `tale_walk_100_nostory`) · 500일 하나(`story_walk_500`). `OLD14` 42일 셋은 SAME을 기대한다(다르면 아래 기준으로 같이 다시 쓴다).
- **견주는 법**(V1, 일회용 스크립트 — 092 2181의 꼴):
  - 36일차까지: 모든 줄이 글자까지 같다.
  - 37일차: 늘 해냄 · 반반 손 가운데 매듭을 해낸 손의 `digest,` 줄 flags 칸에 `sister_sword_kept`가 더해진 것만 다르다(`sister_sword`의 고쳐 쓴 한마디는 digest 줄에 들지 않는다 — 2245).
  - 38일차부터: 01의 단 칸(`/7` → `/8`) · 사본 이름 · 그 뒤의 돈 · 평판이 다를 수 있다. 처음 다른 날과 다른 줄의 범위를 보고서에 적는다.
  - 하나라도 어긋나면 골든을 들이지 않고 멈춘다.
- **이벤트 골든**(v2 — tech 제안): `opponent_01.tres`를 고치면 01의 넷(단 1 · last × 봇 둘)이 데이터 해시 탓에 "INFO 건너뜀"이 된다(근거). V1에서 쓰기 전에 견줘 **01 밖의 40줄이 모두 SAME이고 건너뜀이 01의 넷뿐**임을 먼저 보고, 그다음 `tests/run_event_digest.ps1 -Write`로 다시 쓰고(파일 전체를 다시 쓰므로 먼저 견줌이 앞선다), 다시 견줘 `EVENT DIGEST OK 44 skipped 0`. 01 밖의 줄이 하나라도 다르면 쓰지 않고 멈춘다.

2251. **저장 도구**(`tools/play-story-ch1.ps1` · `tests/story_save_main.gd`):
- `-Day`의 `ValidateSet`에 37 · 40 · 55를 더한다(20 · 25 · 30 그대로). 뜻은 076c 그대로 — 100일 골든 걷기의 늘 해냄 손의 그날 아침, `user://bravi_story_d<N>_save.json`.
- **37일차 아침 = 36일차 폐점 뒤**를 2179의 "36일차 저장"으로 쓴다. 까닭: 매듭 판 `sister_sword`가 그날 줄의 머리라, 시험하는 사람이 저장을 열자마자 매듭을 해냄 · 못 해냄으로 치르고 이어서 38~40일차로 간다. 36일차 아침이면 꼬리 하루를 더 치러야 매듭에 닿는다.
- `-KnotFail`(새 스위치, `-Day 40` · `-Day 55`와만): 쓴 저장의 flags에서 `sister_sword_kept`를 뺀다(`knot.fathers_sword`는 남김) — 못 해냄 손의 그날 아침. 다른 `-Day`나 `-Chapter`와 함께면 `RESULT: FAIL`. 경로는 `user://bravi_story_d<N>_fail_save.json`.
- 새 줄 `STORY SAVE LINE <날> guests=<그날 오는 손님 수> <id>|<id>|…`(게임과 같은 길로 지은 그날의 줄 전부). `FRONT` 줄은 그대로.
- 머리 주석의 사용 줄을 고친다(ASCII만).

2252. **판 S-L-1**(아래 "판 S-L-1" 절 — `docs/HANDOFF_BOARDS.md`에 C3가 올린다).

2253. **노트 · 자리 표**(C3 — 2195):
- `characters.md`: `ines` S1 — 사본 경로 넷을 백틱으로, 플래그 `sister_sword_kept` · `knot.fathers_sword`를 백틱으로, 부분은 못 해냄 쪽, 거절은 S0 그대로(2243), 〔판〕. `clara` S1 — 사본 경로 둘 · `clara_mask_done` · `clara_mask_kept`를 백틱으로, 되찾음(2244), 〔노트만 → 079〕(데이터에는 있지만 날 목록에 없다). `bartolo` S1 — `tier_8` 38일차 · 갈림 둘의 첫 귀띔이 `sister_sword`의 정산 한마디(37일차 — 단보다 먼저)에, 이어받음이 throw_match 사본에 있음 〔판〕, 셋째 갈래 · 매듭을 거절했거나 38일차까지 못 만난 손의 까닭은 〔노트만 → 096〕(2245), `칼과 사연`의 "단은 4~11일차에 다 오르고 머문다"에 "38일차에 늦은 단 하나". 세 사람의 `나오는 판` 줄.
- `characters-audit.md`: 17 · 22 · 23행(T424 INFO 줄의 새 판 · 단계 수로), 094 배정 줄을 "끝"으로, 096 줄에 "바르톨로 셋째 갈래의 까닭 · 이네스 거절의 S1" 더함, 079 줄에 "clara_mask 꼬리에 넣을 때 사본 둘을 바로 뒤에(T426 ⑤)".

2254. **글**(사본 여섯 — 사연은 T117 280자 · 문단 둘, 첫 문단에 그 상대의 귀띔 낱말 — 01 "막히면" · 06 "챙" · 11 "고쳐 쓰"):
- 아래 "사본의 글" 표가 사연과 한마디의 정본이다. 부분 한마디와 흥정 둘은 표에 없으면 S0의 것을 옮기되 S1의 사실과 어긋나는 낱말만 고친다(구현자 → 메인이 diff로 본다).
- 280자를 넘으면 둘째 문단부터 줄인다. 귀띔 낱말 · 단의 까닭 문장 · "이번엔 오라버니도 알아요" · "덧문" · "앞문"은 남긴다.
- (v3 — T4) 정산 한마디 셋은 각각 `SETTLE_MAX` 56자 이하, 흥정 대답은 `HAGGLE_MAX` 44자 이하(공백 · 문장부호 포함 `length()` — T426 ⑦). 아래 글마다 손으로 센 글자 수를 괄호에 적었다. 구현자는 `length()`의 실제 값을 보고하고, 넘으면 귀띔 · "또 이를 갈아요" · "칼은 아직 오라버니 허리에" · "앞문" · "덧문"을 남기고 나머지를 줄인다.

### 사본의 글(2254의 정본)

노트의 어느 칸을 이 판이 보이는가(2167의 이어짐 칸)를 판마다 적는다.

**`sister_sword`(고침 — 정산 한마디 셋을 원래 문장까지 고쳐 씀, 2245 · v3 T4)** — 보이는 칸: 바르톨로 S1 · 칼과 사연(8단의 까닭의 첫 귀띔, 단 하루 전).

| 칸 | 지금(글자 수) | v3 정본(글자 수) | 남긴 것 · 뺀 것 |
|---|---|---|---|
| 해냄 `success_line` | "칼이 골목 돌바닥에 떨어지는 소리가 났대요. 오라버니가 빈 칼집만 차고 들어왔어요. 고맙습니다."(53) | "오라버니가 빈 칼집만 차고 왔어요. 밤엔 마당에서 베다가 끊고 칼을 다시 쥐네요. 고맙습니다."(52) | 빈 칼집(사본 kept의 "빈 칼집을 차고 온 날 밤"이 잇는다) · 귀띔 "베다가 끊고 칼을 다시 쥠" · 인사. 뺀 것: 돌바닥에 떨어지는 소리 |
| 부분 `partial_line` | "칼은 떨어뜨렸는데 오라버니 팔에 피가 났어요. 또 이를 갈아요. 다는 못 드려요."(44) | "칼은 떨궜는데 피가 났다고 또 이를 갈아요. 아버지 칼이 무거워 베기가 길어진대요."(46) | "또 이를 갈아요"(못 해냄 사본의 "이를 갈며"로 이어짐) · 귀띔. 뺀 것: "다는 못 드려요"(깎인 보수는 정산 화면의 돈 줄이 보인다) |
| 못 해냄 `fail_line` | "칼은 아직 오라버니 허리에 있어요. 부탁드린 건 이게 아니에요."(35) | "칼은 아직 오라버니 허리에 있어요. 아버지 칼이 무거워 베기가 길어진대요."(41) | "칼은 아직 오라버니 허리에" · 귀띔(부분과 같은 한 마디). 뺀 것: "부탁드린 건 이게 아니에요" |

- 다른 칸(사연 · 거절 · 흥정)은 그대로.
- 해냄의 "밤엔"은 낮에 골목에서 떨군 칼을 그날 밤 다시 쥐었다는 뜻이다 — 칼이 집에 돌아왔는지는 사본 kept(첫 문단 "칼을 세 번 떨군 뒤로 … 칼을 고쳐 쥔 다음")와 같은 정도로만 말한다.

**`throw_match_s1_kept`** — 이네스 × 01, 대련(2243). 보이는 칸: 이네스 S1 해냄 · 속의 필요(처음 터놓음) · 장점이 곧 약점(몰래의 반대), 바르톨로 S1 · 칼과 사연(8단의 까닭).
- 사연 첫 문단: "이번엔 오라버니도 알아요. 빈 칼집을 차고 온 날 밤, 처음으로 둘이 터놓고 얘기했거든요. 칼을 세 번 떨군 뒤로 오라버니는 이어 베다가 한 번 끊고, 칼을 고쳐 쥔 다음 마저 베요. 막히면 성질을 못 이기고 크게 휘두르는 건 그대로고요."
- 둘째 문단: "이번엔 져 주지 마세요. 오라버니가 먼저 청한 대련이에요. 세 번 무너뜨리되 베지는 마세요. 끊긴 박에서 서둘러 누르면 받아넘기지 못하고 막기만 돼요."
- 해냄: "세 번 무너지고도 오라버니가 웃었대요. 이번엔 저도 옆에서 같이 웃었어요."
- 부분: "대련이라더니 한 번 베였다고 오라버니가 투덜대요. 다는 못 드려요."
- 못 해냄: "대련이 흐지부지 끝났어요. 오라버니가 봐준 거냐고 물어요. 보수는 못 드려요."
- 거절: "…그래요. 오라버니한테는 제가 말할게요. 이젠 둘 다 아는 일이니까요."
- 흥정 받음: "알겠어요, 그 값에 해요. 오라버니 몫도 제가 낼게요." · 흥정 거절: S0 그대로.

**`throw_match_s1_failed`** — 이네스 × 01, 져 주기(`same_duel`). 보이는 칸: 이네스 S1 못 해냄 · 장점이 곧 약점(뒷수습이 깊어짐), 바르톨로 S1(8단의 까닭 — 못 해냄 쪽).
- 첫 문단: "그날 뒤로 오라버니가 이를 갈며 결투장을 더 내고 다녀요. 아버지 칼이 무거워 베기가 길어졌대요. 이어 베다가 한 번 멈칫하고 한 박을 더 베요. 막히면 성질을 못 이기고 크게 휘두르고요."
- 둘째 문단: "마지막으로 한 번만 더 져 주세요. 봐준 티가 나면 더 날뛰어요. 몇 번은 막고 받아쳐 주시되, 이겨 버리시면 안 돼요."
- 해냄: "오라버니가 또 이겼다고 동네를 돌아요. 이번이 마지막이라고, 저는 그렇게 믿을래요."
- 못 해냄: "오라버니는 내일도 결투장을 들고 나가겠지요. 보수는 못 드려요."
- 거절: "…그렇지요. 몇 번째 부탁인지 저도 세다 말았어요."
- 부분 · 흥정 둘: S0 그대로.

**`sister_hat_s1_kept`** — 이네스 × 06, 모자(`same_duel`). 보이는 칸: 이네스 S1 해냄 · 속의 필요(혼자 지던 뒷수습을 둘이).
- 첫 문단: "오라버니가 베아트리체 외상을 제 입으로 털어놓고 갚겠다고 했어요. 그런데 그 여자는 값보다 망신이 먼저래요. 이번엔 오라버니도 알고 맡기는 거예요. 그 여자는 소매를 두 번 스치면 챙 베기로 위를 두 번 베요."
- 둘째 문단: "모자만 떨어뜨려 주세요. 모자 가게 주인이 제 모자를 떨구면 망신은 그쪽 몫이니까요. 살갗은 건드리지 마세요. 외상은 둘이서 갚을게요."
- 해냄: "모자가 굴렀대요. 오라버니가 그 자리에서 외상 장부를 내밀었고요. 둘이서 갚기로 했어요."
- 못 해냄: "모자가 그대로예요. 그래도 이번엔 오라버니랑 같이 고개를 숙였어요. 보수는 못 드려요."
- 거절: "알겠어요. 오라버니랑 둘이 가서 빌어 볼게요."
- 부분 · 흥정 둘: S0 그대로.

**`sister_hat_s1_failed`** — 이네스 × 06, 모자(`same_duel`). 보이는 칸: 이네스 S1 못 해냄 · 장점이 곧 약점("오라버니는 아무것도 몰라요"가 이어짐).
- 첫 문단: "오라버니가 결투장을 내러 다니느라 베아트리체 외상이 더 불었어요. 이번엔 광장에서 장부를 읽겠대요. 그 여자는 소매를 두 번 스치면 챙 베기로 위를 두 번 베요."
- 둘째 문단: "그 여자 모자만 떨어뜨려 주세요. 오라버니 귀에 들어가면 또 칼을 차고 나설 테니, 이번에도 저 혼자 맡기는 거예요. 살갗에는 상처를 내지 마세요."
- 해냄: "모자가 진흙에 굴렀대요. 오라버니는 아직 몰라요. 그게 맞는 건지는 모르겠어요."
- 거절: "알겠어요. 외상은 또 제가 어떻게든 갚아 볼게요."
- 못 해냄 · 부분 · 흥정 둘: S0 그대로.

**`clara_mask_s1_kept`** — 클라라 × 11, 머리 유효타만(`same_duel`). 보이는 칸: 클라라 S1 해냄 · 속의 필요(제 가게 앞 — "앞문"), 장점이 곧 약점("제가 곤란해져요"가 빠짐).
- 첫 문단(v2 — D2): "지난번 판 뒤로 구경하던 사람 몇이 제 가게에 들러 모자를 써 보고, 몇은 사 갔어요. 로산나가 또 판을 벌인다길래 이번엔 쫓지 않고 제 가게 앞으로 불렀어요. 그 여자는 가면을 스치면 고쳐 쓰고 위아래로 찔러요."
- 쓰는 기준(D2): 로산나의 "한 번의 놀라움"(노트 `rosanna` — 복선 `clara_mask` "맨얼굴이 드러나면 구경꾼도 흩어질 거예요", 갚음 "흩어지지 않는다")은 079의 사육제 끝 판이 갚는다. 그래서 두 클라라 사본은 맨얼굴 · 가면이 벗겨진 순간에 대한 구경꾼의 반응을 말하지 않고, 클라라 쪽의 사실(구경꾼 몇이 제 가게 모자를 써 봄 · 삼, 그래서 앞문으로 부름)만 말한다. 노트 `clara` S1의 "구경꾼이 손님이 된 것"은 이 기준과 맞아 그대로 둔다.
- 둘째 문단: "앞문을 열어 두고 볼게요. 가면은 그 여자가 무너진 뒤에야 벗겨지니 서두르지 마세요. 다른 데를 베면 손님들이 야유해요."
- 해냄(v2 — D2): "가면이 계단에 굴렀대요. 오늘은 앞문으로 모자를 셋이나 팔았어요."
- 못 해냄: "가면이 그대로예요. 그래도 앞문은 열어 둘게요. 보수는 못 드려요."
- 거절: "그래요. 오늘은 앞문만 열어 두고 볼게요."
- 부분 · 흥정 둘: S0 그대로(흥정 낱말에 "뒷문"이 있으면 고침).

**`clara_mask_s1_failed`** — 클라라 × 11, 머리 유효타만(`same_duel`, `success_flags ["clara_mask_kept"]`). 보이는 칸: 클라라 S1 못 해냄 · 장점이 곧 약점(덧문 · 뒷문으로 물러섬).
- 첫 문단: "가면은 그대로고 구경판은 더 커졌어요. 요즘은 덧문을 내리고 뒷문으로만 손님을 받아요. 그 여자는 가면을 스치면 고쳐 쓰고 위아래로 찔러요."
- 둘째 문단: "한 번만 더 부탁드려요. 무너뜨린 뒤에 가면만 벗겨 주세요. 다른 데를 베면 구경꾼이 야유하고, 그러면 제가 곤란해져요."
- 해냄: "가면이 계단에 굴렀대요. 덧문을 올렸어요. 고맙습니다."
- 못 해냄: "가면이 아직 그 여자 얼굴에 있어요. 덧문을 하루 더 내려야겠네요. 보수는 못 드려요."
- 거절: "그래요. 오늘도 덧문을 내리고 뒷문으로 받을게요."
- 부분 · 흥정 둘: S0 그대로.

**정산 한마디의 글자 수(v3 — T4, 손으로 셈 · 상한 56)** — 사본 여섯의 글은 위 그대로이고 모두 상한 안이라 고치지 않았다. "S0"은 S0의 글을 옮긴 칸이다(S0의 글도 같은 수 — T426 ⑦이 S0도 본다).

| 의뢰 | 해냄 | 부분 | 못 해냄 |
|---|---|---|---|
| `throw_match`(S0) | 51 | 52 | 47 |
| `throw_match_s1_kept` | 41 | 36 | 41 |
| `throw_match_s1_failed` | 45 | 52(S0) | 34 |
| `sister_hat`(S0) | 29 | 34 | 39 |
| `sister_hat_s1_kept` | 49 | 34(S0) | 47 |
| `sister_hat_s1_failed` | 43 | 34(S0) | 39(S0) |
| `clara_mask`(S0) | 34 | 37 | 41 |
| `clara_mask_s1_kept` | 36 | 37(S0) | 36 |
| `clara_mask_s1_failed` | 30 | 37(S0) | 46 |
| `sister_sword`(v3) | 52 | 46 | 41 |

가장 긴 줄은 52자(여유 4). 손으로 센 수와 `length()`가 하나라도 다르면 구현자가 실제 값을 보고서에 적고, 56을 넘는 줄만 2254의 줄임 규칙으로 고친다.

## 작업 목록

구현은 Sonnet 구현자(worktree — 메인이 정함)가 하고, Godot를 돌리는 확인은 모두 verifier(Haiku)의 V 단계, 창은 playtester의 P 단계다. **메인 · 구현자는 테스트 · Godot를 직접 돌리지 않는다**(구현자는 고친 파일과 diff 요약만 돌려준다).

- **차례**: V · P 단계마다 메인이 먼저 `powershell -ExecutionPolicy Bypass -File C:\godot\bravi\tests\wait_turn.ps1 -Name story-094 -MaxWaitSec 0`을 백그라운드로 걸어 "TURN" 알림을 받고, 같은 이름을 하위 에이전트에 넘긴다(한 번만 부르고 기다리지 않는다). 끝나면(실패해도) `-Release`. 폴링 · `sleep` 금지.
- **tests는 조각 넷을 전경으로**(결정 2061): `tests/run_tests.ps1 -Only`, timeout 600000, 둘째부터 `-SkipImport`, 조각마다 PASS 수와 초. 메모리 부족으로 꺼지면 그 조각을 다시 돌고 실패로 세지 않는다.
- verifier의 출력은 UTF-8 파일(`%TEMP%\bravi-094\`)로 받고 판정 줄만 돌려받는다. 봇 판 단계는 한 번에 하나.
- 구현자에게: Edit로만 고치고 고친 뒤 다시 읽지 않는다, `.tres`의 `load_steps` · ext_resource id를 맞춘다, 불러온 자원은 고치지 않는다(사본), 새 이름(파일 여섯 · 플래그 셋 · `t8_regrip*` · `step_regrip_*` · `done_from_day` · `RECURRING_STEPS` · `LATE_TIERS` · `ines1spar*` · `-KnotFail`)을 Grep해 겹치지 않게, **편집은 파일 하나 · 표 한 줄씩 작게**, 범위 밖의 떨어짐은 고치지 말고 보고(메인이 고른다), 기존 `walk` · `digest` 줄의 칸 0 변경.

### 작업 0 — 바탕(메인)
- `git status`가 깨끗하고 HEAD가 `e3d1e48`(093 C5) 또는 그 뒤, `data/opponents/opponent_01.tres`의 마지막 커밋(보고서에).
- 두 나무(`C:\godot\bravi` · `C:\godot\bravi-r02b`)에서 결정 2241~2254 · `T426` · `T427` · 위의 새 이름이 0인지 Grep.
- 아래 "규칙 갈래에 알릴 파일"을 HANDOFF의 알림 줄로 커밋.
- **V0**(verifier): ① `tests/verify.ps1 -Only ui -Shots <S0>` → UI 149장(바탕). ② `tests/run_story_walk.ps1 -Mode base -Hands always,half,halfb,declinekey,fail,failhurt` → `band` · `bandend` · `walkvia` · `walkchain` · `walkknot` · `walkratio` · `walkgap` 줄을 파일로. ③ 2249의 "다시 재는 것" 단계를 지금(7단)으로 하나씩 — `stat,` · `score,` 줄을 파일로(구현자가 C1a에서 돌려줄 명단을 기다리지 않도록 메인이 `verify.ps1`에서 `'-Tier', 'last'`를 Grep해 01을 재는 단계를 먼저 고른다).

### C1 — 사본 · 늦은 단 · 테스트 · 저장 도구 · 골든

구현자는 두 걸음으로 나눈다 — **C1a**(이네스 · 클라라, ①~⑧) → 메인이 diff를 보고 → **C1b**(새 구현자에게 경로 · 계획 버전 · C1a의 diff 요약을 넘김, ⑨~⑮). V1은 C1b 뒤에 한 번.

| # | 걸음 | 파일 | 할 일 | 확인 |
|---|---|---|---|---|
| ① | C1a | `data/commissions/variants/sister_sword.tres` | `success_flags ["sister_sword_kept"]`(2243), `success_line` · `partial_line` · `fail_line`을 "사본의 글"의 `sister_sword` 표 v3 정본으로 통째로 바꿈(2245 — 끝에 덧붙이지 않는다), 세 줄의 `length()`를 보고, 글을 박은 테스트를 Grep해 명단 보고 | T426 ③ · **T426 ⑦(세 줄 ≤ `SETTLE_MAX` 56)** · T425(C3 뒤) · `chain_tests.gd` 650행(금지 글자) |
| ② | C1a | `data/commissions/throw_match.tres` · `variants/sister_hat.tres` | `excluded_flags ["knot.fathers_sword"]` | T426 ② |
| ③ | C1a | `data/commissions/variants/clara_mask.tres` | `sets_flags ["clara_mask_done"]` · `success_flags ["clara_mask_kept"]` · `excluded_flags ["clara_mask_done"]`(2244) | T426 ② ③ |
| ④ | C1a | `variants/throw_match_s1_kept` · `_s1_failed` · `sister_hat_s1_kept` · `_s1_failed` · `clara_mask_s1_kept` · `_s1_failed.tres`(파일 하나씩) | 2242 · 2243 · 2244의 칸, "사본의 글"의 글 | T117 · T349 · T426 ④ ⑥ ⑦ |
| ⑤ | C1a | `tests/story_tables.gd` | `RECURRING_STEPS` 세 줄(throw_match · sister_hat — `done_from_day` 37, clara_mask — −1, 2242) | T426 |
| ⑥ | C1a | `tests/character_tests.gd` | **T426**(목록 등록 · 함수 · ⑤ (가)~(다) · ⑦ 글의 상한(`client_line_tests.gd`의 `SETTLE_MAX` · `HAGGLE_MAX` · `FORBIDDEN`을 preload로) · 어김 단언 다섯과 범위 밖 오탐 0 한 줄) | T426 |
| ⑦ | C1a | `tests/stage6_tests.gd`(T198) · T404가 있는 파일 · `tests/counter_art_tests.gd` `PORTRAITS` · `tests/stage_tests.gd` `ASSIGNED` · 상대별 명단 테스트(01 · 06 · 11) | 2248의 "고쳐 쓰는 것"(사본 면제 · 표 여섯 줄 · 명단) | 그 테스트 |
| ⑧ | C1a | `tests/week2_frame_tests.gd` · (있으면) `tests/week_tests.gd` | `_flag_sets` 갈래, T409 ① ⑤ | T406 · T409 |
| ⑨ | C1b | `data/opponents/opponent_01.tres` | `step_regrip_left` · `step_regrip_right`(`tell_time 1.0` · `heights [0, 1, 2]`) · `t8_regrip` · `_b` · `_c` · `_d`(길 넷) · `tier_8`(2245), `tiers` 배열 끝에. 보고에 T113의 셈(길이 · 읽을 양 56 > 52)과 사다리를 썼는지 | T113(읽을 양 ↑ 포함) · T114 · T427 |
| ⑩ | C1b | `tests/story_tables.gd` · `tests/character_tests.gd` | `LATE_TIERS` 한 줄, **T427**(목록 등록 · 함수 · 어김 단언 둘) | T427 |
| ⑪ | C1b | `tests/week2_frame_tests.gd` | T409 ④(늦은 단을 뺀 끝 단), `FROM_DAYS[1]`에 38 | T409 · `FROM_DAYS` 테스트 |
| ⑪b | C1b | `tests/style_tests.gd` | `FROM_DAYS[BARTOLO_PATH]`(37행)에 38(T112 · T115 · 310행 `style_label`의 d = 40 → 8단은 상수를 따름) | T112 · T115 · `style_label` 단언 |
| ⑪c | C1b | `tests/style_tests.gd` | T116 (가)(1031행): `_last_attacks(bartolo)` → `bartolo.tiers[5].attacks`(7단 — `at_tier(6)`), 단언은 그대로. `_last_attacks(bartolo)`를 쓰는 다른 줄을 Grep해 명단 보고(고치지 않음) | T116 |
| ⑫ | C1b | (Grep) | 01의 단 수 · 날 · 7단을 박은 단언(`tier_count` · `tiers.size()` · 연습 화면) → 8단 | 그 테스트 |
| ⑬ | C1b | `data/days/tail_1~7.tres` | throw_match · sister_hat 바로 뒤에 kept · failed(ext_resource 더함, 다른 줄 · `base_guests` 그대로) | T426 ⑤ · T406 · T409 |
| ⑭ | C1b | `tests/verify.ps1` | `ines1spar` · `ines1sparwrong`(2249 — 단계 표 · 줄 거름 · 머리 주석, 076b ⑤의 다섯 곳) | V2가 뜸 |
| ⑮ | C1b | `tools/play-story-ch1.ps1` · `tests/story_save_main.gd` | 2251(`-Day` 37 · 40 · 55, `-KnotFail`, `STORY SAVE LINE`) | V1 ⑦ |
| ⑯ | C1b | (보고) | `load(Session.SCHEDULE_PATH)`로 37일차 넘게 실제 일정을 걷는 테스트와 `tests/day_smoke.gd`의 긴 일정 다리(60 · 98)가 01의 단 칸 · 꼬리 의뢰 이름에 기대는 줄을 적어 돌려준다(고치지 않음) | W1 |

- **V1**(verifier, 차례 `story-094`):
  ① tests 조각 넷 → **326** ALL PASS, 조각마다 수와 초. T426(⑦ 글의 상한 포함) · T427 · T409 · T113 · T112 · T116 OK 줄, T424 INFO의 bartolo · ines · clara 줄(판 · 단계)을 옮긴다.
  ② `tests/verify.ps1 -Only storygold` → `OLD14` 42일 셋 SAME(다르면 ④의 견줌에 넣는다).
  ③ `tests/run_story_walk.ps1 -Mode base -Hands always,half,halfb,declinekey,fail,failhurt` → V0의 줄과 나란히. `walkknot`의 fathers_sword 날 · `band` · `bandend` · `walkchain`이 같아야 한다.
  ④ V1a — 골든 쓰기 전 지금 파일을 `%TEMP%\bravi-094\golden-old\`에 복사 → 100일 셋(`-Mode base -WriteGolden` · `-Mode base -NoStory -WriteGolden` · `-Mode base -Hands always -WriteGolden` — 076b V1 ④의 세 명령) · 500일(`-Long`의 쓰기 명령 — 092 보고서의 것) → `RESULT: OK` 넷. 2250의 견줌 스크립트(스크래치패드)로 옛 · 새를 견줘 골든마다 처음 다른 날 · 37일차의 다른 칸 · 38일차부터 다른 줄의 범위를 적는다. 어긋나면 멈춤.
  ⑤ `tests/verify.ps1 -Only storygold100` · 500일 견줌(`-CheckGolden` 500) → SAME.
  ⑥ `tests/verify.ps1 -Only smoke` → OK.
  ⑥b 이벤트 골든(2250): `tests/run_event_digest.ps1 -SkipImport`(쓰기 전) → INFO 건너뜀이 01의 넷(`opponent_01` 단 1 · last × 봇 둘)뿐이고 `EVENT DIGEST OK 44 skipped 4` — 01 밖 줄이 다르면(`FAIL`) 쓰지 않고 멈춤. 그다음 `-Write` → `EVENT DIGEST WRITTEN 44`, 다시 견줌 → `EVENT DIGEST OK 44 skipped 0`.
  ⑦ 저장 도구 `-NoPlay`: `-Chapter 1~5`(076b V1 ⑦의 일곱) · `-Day 20 · 25 · 30 · 37 · 40 · 55` · `-Day 40 -KnotFail` · `-Day 55 -KnotFail` → `RESULT: OK` 열다섯, 그리고 `-Day 37 -KnotFail`이 `RESULT: FAIL`. `STORY SAVE LINE` 줄을 옮긴다 — 37일차 머리 `sister_sword`, 40일차 두 손에서 이네스 사본(늘 해냄 `throw_match_s1_kept` · `-KnotFail` `throw_match_s1_failed`)이 `guests=` 안, 55일차 두 손에서 `sister_hat_s1_*`가 `guests=` 안.
  ⑧ `tests/verify.ps1 -Only ui -Shots <S1>` → 149장, S0과 기계로 견줌. DIFF는 연습 화면 장(새 의뢰 여섯이 `variants/` 이름순으로 끼고, 01의 단 고르기에 8단)뿐이어야 한다 — 장 이름과 바뀐 것을 적는다. (`ui_shots.gd`에는 `sister_sword`의 정산 장이 없다. 그 한마디가 말풍선 두 줄 안인지는 화면이 아니라 T426 ⑦의 길이 상한이 본다 — 상한 56이 그 말풍선의 두 줄에서 나온 값이다.)
  ⑨ `git status --porcelain -- tests/golden` → 100일 셋 · 500일 · `event_digest.txt`(과 ②가 다르면 42일 셋)만.
- 커밋 **C1**.

### V2 — 봇 판(커밋 없음)
- 한 번에 하나: `tests/verify.ps1 -Stats -Only <단계>` — `ines1spar` · `ines1sparwrong`, 그리고 V0 ③에서 잰 단계를 새 단(8단)으로. 단계마다 `stat,` · `score,` 줄을 옮긴다.
- 메인이 2249의 띠로 읽고 보고서의 V2 표("단계 · 단 · 수 · 띠 판정 · V0의 수")에 적는다.

### C2 — 사다리(밖일 때만)
| 파일 | 할 일 | 확인 |
|---|---|---|
| `data/commissions/variants/throw_match_s1_kept.tres` | 자세 두 칸 가운데 하나를 한 걸음(2249) | V2′ |

- **V2′**: `ines1spar` · `ines1sparwrong`를 다시(한 번에 하나). 걸음은 커밋 없이(두 걸음까지).
- **V2″**(C2가 있었을 때만, 커밋 전): tests 조각 넷 → 326, `storygold` · `storygold100` SAME(의뢰 칸은 걷기에 닿지 않는다 — 075c V4). UI는 연습 카드의 자세 칸이 보이는 장만 달라도 된다.
- 커밋 **C2**(한 번).

### P1 — 창(playtester, 창에서만 볼 것 셋)
`tools/play-story-ch1.ps1 -Day 40`으로 연 게임에서:
1. 카운터에서 이네스의 해냄 사본(대련) 카드의 사연 첫 문단이 끝까지 보이고(잘림 없음), "상대:" 줄이 "바르톨로 · 이어 베기 8단"이다.
2. 그 판(또는 같은 날 바르톨로 판)에서 "끊어 베기"가 나올 때 번호 고리 넷이 예비 동작 시작에 다 보이고(넷째 — 고쳐 쥠 뒤 베기의 높이도, 아래 칸일 때 포함), 고쳐 쥠의 긴 박 동안 넷째 베기의 예비 포즈가 화면에 남아 있다(장면 둘을 찍음).
3. 대련 사본의 무너뜨림 칸("무너뜨림 k/3")이 뜬다.
- 판정 줄만 돌려받는다. 손맛(긴 박이 읽히는가)은 판 S-L-1의 몫이다.

### C3 — 문서(메인)
- `docs/DECISIONS.md`: "계획 094" 절 — 2241~2254 한 줄씩 + 실행 줄(V2 표의 요약 · 사다리 걸음 · 골든의 처음 다른 날 · 단 셈의 결과(길 수 · 고쳐 쥠의 높이 · 길이 · 읽을 양, 사다리를 썼는지) · tests 수와 초).
- `docs/rules/duel.md` 106행 "바르톨로·브루노는 7단(…)" → 바르톨로는 7단 뒤 38일차에 늦은 단 하나(8단 "끊어 베기" — 2245), 108행의 이어 베기 진화 줄 끝에 "→ 고쳐 쥠의 긴 박이 낀 네 번 베기(늦은 단)".
- `docs/rules/commissions.md`: 되풀이 사본의 꼴 한 문단(이름 · 갈림 셋 · 자리 · `same_duel` · 표 `RECURRING_STEPS` · T426 — 2242), "이름 있는 인물" 절에 "늦은 단은 `LATE_TIERS`(T427)".
- 노트 · 자리 표: 2253.
- `docs/plans/091-long-run-roadmap.md`: 차례표 094 줄에 "끝(보고서 · 결정 2241~2254)", 2179 끝에 "094: 36일차 저장은 37일차 아침(2251), 8단의 까닭은 37일차 매듭 정산 한마디가 먼저 · 사본이 이어받음, 물음 ④는 두 손 모두로 넓힘, 바르톨로 셋째 갈래 · 거절 · 못 만난 손의 까닭은 096(2245)" 한 줄.
- `docs/HANDOFF_BOARDS.md`: 판 S-L-1(아래 절 그대로), 사다리 밖 수(있으면).
- `docs/BACKLOG.md`: 094-1 바르톨로 셋째 갈래 · 거절 손의 단 까닭(→ 096 `tail_b*`), 094-2 이네스 거절의 S1(→ 096 · 097, 코드 표시를 데이터 문으로 쓸지 규칙 갈래와), 094-3 클라라 사본을 꼬리에(→ 079, T426 ⑤), V2에서 밖으로 남은 수(있으면).
- `docs/reports/094-recurring-depth-trial.md`(10장 형식): 완료 기준의 줄, V2 표, 골든 견줌, 걷기, T424 INFO, UI DIFF 장, P1 판정, 저장 줄.
- **V3**(verifier, 노트 · 자리 표를 고친 뒤 커밋 전): `tests/run_tests.ps1 -Only character` → T422~T427 OK(T425가 노트의 새 백틱 플래그 셋 · 사본 경로를 본다), `INFO T424`의 bartolo · ines · clara 줄을 자리 표에 옮긴다.
- `docs/PROGRESS.md` 끝 · `CLAUDE.md` 9장 진행 줄("094 끝, 판 S-L-1 대기, 다음은 078b") · `docs/HANDOFF.md`(다음은 078b — 번호가 바뀌므로 커밋 뒤 멈추고 `/clear`를 청한다).
- 커밋 **C3**.

## 완료 기준

1. T426 OK — 묶음 셋(throw_match · sister_hat · clara_mask)이 flags {} · {done} · {done, kept}에서 S0 · failed · kept를 하나씩 세우고, 문 칸 · 같은 판 값 · 자리(⑤ — 꼬리 판 전부와 `done_from_day` 이상의 머리 날 파일에서 S0 바로 뒤, 사본만 선 목록 0)가 맞고, **⑦ 묶음 셋의 S0 · 사본 여섯과 `sister_sword` · `clara_mask`의 정산 한마디 세 줄이 모두 `SETTLE_MAX`(56) 이하 · 흥정 대답이 `HAGGLE_MAX`(44) 이하 · 금지 글자 0**이고, 어김 단언 다섯이 잡고 범위 밖 fixture는 잡지 않는다. 클라라 사본은 어느 날 목록에도 없다. `sister_sword` 세 줄의 `length()`가 보고서에 있다.
2. T427 OK — 01의 `tier_8` `from_day` 38 = `fathers_sword_4` 37 + 1, 7단과 고유 하나만 다르다. T113 OK — **8단의 읽을 양이 7단보다 늘어남**(고유 묶음 56 > 52, 사다리의 다섯째 길이면 65 — 보고서에 셈), 길이 ≤ 3.5. T114 · T112 · T115 · T116 OK(T116 (가)는 7단의 "네 번 베기"를 본다).
3. T409(고친 ① ④ ⑤) · T406 · T198 · T404 · T117 · T349 · 명단 · `PORTRAITS` · `ASSIGNED` OK, tests **326** ALL PASS(조각 넷의 초 합이 075b 283초의 1.5배 안).
4. 저장 도구 열다섯 OK · `-Day 37 -KnotFail` FAIL, 37일차 머리 `sister_sword`, 40일차 두 손과 55일차 두 손에서 이네스 S1 사본(해냄 · 못 해냄이 손대로)이 그날 손님 수 안.
5. 걷기의 `band` · `bandend` · `walkchain` · `walkknot`이 V0과 같고, 골든 견줌이 2250대로(36일차까지 같음 · 37일차는 `sister_sword_kept`만 · 처음 다른 날 ≥ 37), 100일 셋 · 500일을 새로 쓰고 SAME, 이벤트 골든은 쓰기 전 견줌에서 01 밖 40줄 SAME · 건너뜀 01의 넷뿐 → `-Write` 뒤 `OK 44 skipped 0`, 스모크 OK.
6. V2: `ines1spar` · `ines1sparwrong`가 결정 662의 띠 안이거나 사다리 두 걸음 뒤의 수가 판에 있고, 새 단으로 다시 잰 01 단계의 수가 V0과 나란히 보고서에 있다.
7. UI 149 — DIFF는 연습 화면 장뿐. P1 셋 OK.
8. 노트 셋 · 자리 표가 2253대로 고쳐지고 T425 OK(노트 백틱의 새 플래그 셋이 데이터에 있음), 판 S-L-1이 `docs/HANDOFF_BOARDS.md`에 있다.

## 판 S-L-1

사용자가 직접 치르는 첫 재미 판(2179). C3가 `docs/HANDOFF_BOARDS.md`에 이 절을 옮긴다. 계획을 막지 않는다.

- **저장 넷과 차례**(`tools/play-story-ch1.ps1`, 모두 늘 해냄 손의 아침):
  1. `-Day 25` — S0의 이네스(throw_match)와 7단 바르톨로를 먼저 본다(물음 ①의 바탕). 이네스가 그날 줄에 없으면 꼬리 하루를 더 친다(`STORY SAVE LINE`을 메인이 미리 알려 준다).
  2. `-Day 37` — 머리의 매듭 `sister_sword`를 **해냄**으로 치르고(정산 한마디 속의 귀띔을 읽는다) 38~40일차를 이어 친다. 저장을 다시 열어 이번엔 **못 해냄**(칼을 못 떨구거나 피를 봄)으로 치르고 다시 38~40일차. 두 번 모두 38~40일차에 꼬리의 바르톨로 판(throw_bet · first_blood · feather_cut)에서 8단 "끊어 베기"를 이네스 사본보다 먼저 만난다 — 그 첫 만남의 날 · 판과 느낌을 적는다(물음 ④).
  3. `-Day 40` · `-Day 40 -KnotFail` — 2에서 이어 치지 못했으면 여기서 두 갈래의 첫 사본을 바로 본다.
  4. `-Day 55` (· `-Day 55 -KnotFail`) — 몇 주 뒤에도 사본과 8단이 되풀이로 기분 좋은지.
- **물음 넷**:
  1. 같은 얼굴(이네스)이 바뀐 사연으로 오는 것을 알아차렸는가.
  2. 그 바뀜이 내가 37일차에 한 판 때문이라고 느껴졌는가(해냄 · 못 해냄 둘 다).
  3. 사연이 바뀌어도 되풀이의 빠른 손맛이 남는가(대련으로 바뀐 판이 길거나 낯설지 않은가).
  4. 두 손 모두 38~40일차에 8단 바르톨로를 이네스 사본보다 먼저 만난다. 37일차 정산의 귀띔(해냄 "밤엔 마당에서 베다가 끊고 칼을 다시 쥐네요" · 부분 · 못 해냄 "아버지 칼이 무거워 베기가 길어진대요")이 그 첫 만남을 납득시켰는가, 아니면 첫 만남이 어색했고 뒤에 온 사본이 까닭을 메웠는가(해냄 · 못 해냄 둘 다 — 2245).
- 덧물음(막지 않음): 끊어 베기의 긴 박이 예비 동작과 사연의 귀띔으로 읽혔는가(반응 싸움이 되지 않았는가 — 원칙 4).
- 답이 정하는 것: 096의 몫(되풀이 의뢰인 여섯 · 상대 다섯의 S1을 같은 꼴로 늘릴지, 바르톨로 셋째 갈래 · 소식 줄이 필요한지), 081 중간 점검의 096 몫(2180). 판 S-K-3(076c)이 아직 답을 기다리면 메인이 같은 판(25일차 저장을 함께 씀)에 묶을 수 있다.

## 위험

- **W1 37일차 넘게 실제 일정을 걷는 테스트 · 스모크의 떨어짐**: 01의 단 칸(7 → 8)과 꼬리 판의 사본이 바뀐다. C1 ⑯의 목록과 V1 ① ⑥에서 드러난다. 단언이 옛 7단을 뜻하면 `-Tier`나 날로 박고, 실제 줄이 뜻이면 새 줄로 — 메인이 고르고 보고서 3번에 적는다(단언을 지우지 않는다).
- **W2 첫 사본이 손님 수 밖**: 40일차에 tale 끼움 · 손님 수 탓으로 이네스 사본이 `guests=` 밖이면(V1 ⑦), 판의 저장을 41일차(tail_6 — sister_hat 3째)로 바꾸고 물음 그대로 둔다. 꼬리 차례를 바꾸는 길(33일차부터 골든이 흔들림)은 이 계획에서 고르지 않고 보고서 4번에 남긴다.
- **W3 끊어 베기가 T113이나 다른 테스트에 걸림**: 2245의 줄임 사다리(길이면 고쳐 쥠 박 0.95 · 높이 셋이 걸리면 `[0, 1]`로 되돌리고 다섯째 길 — 둘 다 읽을 양 > 52를 지킨다, 타격 셋 길은 44라 쓰지 않는다). 둘 다 걸리면 C1b를 멈추고 메인이 고른다.
- **W4 R06이 져 주기를 고침**: 규칙 갈래의 R06이 `throw_match`의 조건을 고치면 T426 ④가 `throw_match_s1_failed`와 어긋남을 잡는다 — R06이 사본도 같이 고친다(알림). 094가 먼저 끝나면 R06이, R06이 먼저면 094의 C1a가 R06의 값으로 사본을 쓴다.
- **W5 골든의 다름이 넓음**: 37일차에 `sister_sword_kept` 밖의 칸이 다르면(예: 해냄 평판이 바뀜) 멈춘다 — 플래그 칸은 정산 값을 바꾸지 않아야 한다. 38일차부터의 다름은 받아들이되 범위를 적는다.
- **W6 메모리**: 백그라운드 verify가 중단되면 전경 · 한 단계씩(2061). 중단된 단계는 실패로 세지 않고 다시 돈다.

## 규칙 갈래에 알릴 파일(작업 0 — HANDOFF의 알림 줄로)

- `data/opponents/opponent_01.tres` — 늦은 단 `tier_8`(38일차)과 걸음 둘(`step_regrip_*`) · 고유 길 넷(`t8_regrip` · `_b` · `_c` · `_d`)을 더한다. 이벤트 골든의 01 넷을 다시 쓴다. 버릇 · 기본 공격 · 판정 칸은 0줄. R06 · R07이 01을 고치면 `tier_8`이 `tier_7`과 고유 하나만 다른 꼴(T427 ②)을 지킨다.
- `data/commissions/throw_match.tres`(`excluded_flags` 한 줄)와 새 `variants/throw_match_s1_failed.tres`(같은 판 — 져 주기). **R06이 져 주기 의뢰를 고치면 사본도 같은 값으로**(T426 ④가 잡는다). 새 `throw_match_s1_kept.tres`는 대련이라 R06과 무관.
- `data/commissions/variants/sister_sword.tres`(플래그 칸 · 정산 한마디 셋을 고쳐 씀 — 56자 상한은 T426 ⑦) · `sister_hat.tres` · `clara_mask.tres`(플래그 칸만), 새 사본 다섯.
- `data/days/tail_1~7.tres`(사본을 S0 바로 뒤에 — 거른 목록의 차례는 그대로).
- 테스트: `tests/week2_frame_tests.gd`(T409 · `_flag_sets` · `FROM_DAYS`), `tests/style_tests.gd`(`FROM_DAYS[BARTOLO_PATH]` · T116 (가)), `tests/golden/event_digest.txt`(01의 넷), `tests/stage6_tests.gd`(T198), T404의 파일, `tests/story_tables.gd`(`RECURRING_STEPS` · `LATE_TIERS`), `tests/character_tests.gd`(T426 · T427), 상대별 명단(01 · 06 · 11), `PORTRAITS` · `ASSIGNED`, `tests/verify.ps1`(단계 둘), `tests/story_save_main.gd` · `tools/play-story-ch1.ps1`, 골든 100일 셋 · 500일.
- `docs/rules/duel.md` 106 · 108행(바르톨로의 단), `docs/rules/commissions.md`(되풀이 사본 문단).

## 대신 고른 것

- 2241 폭(076b 급 — 새 의뢰 여섯, 상대 파일 하나, 코드 0).
- 2242 사본의 꼴(이름 `<S0>_s1_<kept|failed>`, 문 칸 셋, S0 바로 뒤, `same_duel`, 표 `RECURRING_STEPS`) — 096이 그대로 쓴다.
- 2243 이네스: `sister_sword_kept`, 부분은 못 해냄 쪽(엔진의 문턱 — 노트를 고침), 거절 플래그 0(S0 그대로), throw_match 자리의 해냄 사본은 대련.
- 2244 클라라: 플래그 둘을 지금 더하고 사본 둘을 지금 쓰되 날 목록에는 079가 넣는다. 확인은 기계만. failed 사본의 되찾음.
- 2245 바르톨로: 8단 "끊어 베기" 38일차(길 넷 · 고쳐 쥠 걸음의 높이 셋 — 읽을 양 56 > 52), 까닭의 첫 귀띔은 37일차 `sister_sword` 정산 한마디 안(단보다 먼저 — v3에서 세 줄을 56자 안으로 고쳐 씀), 이네스 throw_match 사본 둘이 이어받음. 셋째 갈래 · 거절 · 38일차까지 못 만난 손의 까닭과 소식 줄은 096.
- 2246 S0 갈아 끼움은 throw_match · sister_hat 둘(노트를 따름 — HANDOFF의 feather_cut · first_blood는 글이 매듭 뒤에도 맞아 그대로).
- 2247 꼬리 차례 그대로(첫 사본 38~40일차).
- 2251 "36일차 저장" = 37일차 아침, `-KnotFail`.
- 결정 번호 2241~2254(규칙 갈래 2201~와 40칸 띄움).

## 검토 대응(1회차 → v2)

- **D1 수용 — 통과 조건 (나)에 (가)의 물음 고침을 더함**: 2245 "까닭이 단보다 먼저 온다"(`sister_sword` 해냄 · 부분 · 못 해냄 한마디 끝의 귀띔 한 줄, 고른 근거 — 2171을 지키고 2246을 넓히지 않음), "사본의 글"의 `sister_sword` 절, 2245 "범위를 좁힌 것"(거절 · 38일차까지 못 만난 손 → 096), 2247 끝 줄, 2250 37일차(한마디는 digest에 없음 — `story_walk.gd` 346행), 2253 bartolo, 작업 ①, 판 S-L-1 차례 2 · 물음 ④, 목표 2, 대신 고른 것.
- **D2 수용**: "사본의 글" `clara_mask_s1_kept`의 첫 문단과 해냄 한마디를 클라라 쪽 사실(써 봄 · 삼 · 앞문으로 팖)로 바꾸고 쓰는 기준 한 줄(맨얼굴 · 가면이 벗겨진 순간의 구경꾼 반응은 079 몫).
- **T1 수용**: 2245 — 길 넷(`t8_regrip` · `_b` · `_c` · `_d`) · 고쳐 쥠 걸음 `heights [0, 1, 2]`로 읽을 양 56 > 52, 길이 3.40 / 3.30의 셈, 사다리를 "읽을 양 > 52 안"으로 다시 짬(박 0.95 · 다섯째 길 65, 타격 셋 길 44는 버림). 근거의 `style_tests.gd` 줄, 작업 ⑨, 완료 기준 2("T113 읽을 양 ↑"), W3, P1 2.
- **T2 수용**: 2248 "고쳐 쓰는 것"의 `style_tests.gd` 줄, 작업 ⑪b(`FROM_DAYS[BARTOLO_PATH]`에 38 — T112 · T115 · 310행 d = 40의 8단은 상수를 따름) · ⑪c(T116 (가)를 `tiers[5]` = `at_tier(6)`로, 단언 유지, `_last_attacks(bartolo)` 명단 보고), V1 ①, 완료 기준 2.
- **T3 수용**: 2242 표에 `done_from_day`(이네스 37 · 클라라 −1), 2248 T426 ⑤를 (가) 꼬리 전부 + `done_from_day` 이상의 머리 날 파일 · (나) 사본만 선 목록 0 · (다) 표 값 검사로, 어김 단언을 넷(범위 안 머리 날 fixture 더함)과 범위 밖 오탐 0 한 줄로, 작업 ⑤ ⑥, 완료 기준 1.
- **tech 비차단(이벤트 골든) 반영**: 근거, 2250 "이벤트 골든", V1 ⑥b(쓰기 전 견줌 → `-Write` → 다시 견줌), V1 ⑨, 완료 기준 5, 규칙 갈래 알림.

## 검토 대응(2회차 → v3)

2회차: design APPROVE, tech REVISE(신규 차단 T4 하나, T1~T3 해결). 검토 상한 2회에 닿아 셋째 검토 없이 통과 조건 (가) · (나)를 둘 다 반영했다(DECISIONS 074 · 053 · 057 · 058의 관행).

- **T4 (가) 수용**: "사본의 글" `sister_sword` 절을 표로 — 세 줄을 원래 문장까지 고쳐 써 52 · 46 · 41자(지금 53 · 44 · 35, 귀띔을 끝에 붙이던 v2는 87 · 75 · 65). 귀띔(해냄 "베다가 끊고 칼을 다시 쥐네요" / 부분 · 못 해냄 "아버지 칼이 무거워 베기가 길어진대요")과 부분의 "또 이를 갈아요" · 못 해냄의 "칼은 아직 오라버니 허리에"는 남김. 사본 여섯과 S0 셋의 정산 한마디 글자 수 표를 더함(모두 52 이하 — 글은 고치지 않음). 2245의 귀띔 줄 · 되돌리기, 2241, 2254의 상한 줄, 근거의 길이 줄, 판 S-L-1 차례 2 · 물음 ④의 인용, 대신 고른 것 2245, 규칙 갈래 알림.
- **T4 (나) 수용 — T426 ⑦을 고름**: 2248 T426 ⑦(묶음의 S0 · 사본 · 표시를 남기는 의뢰의 정산 세 줄 ≤ `SETTLE_MAX`, 흥정 ≤ `HAGGLE_MAX`, `FORBIDDEN` 0 — 상수는 `client_line_tests.gd` preload) · 어김 단언 다섯째(57자 `partial_line`) · `PATHS`를 버린 까닭(S0 글을 옮긴 사본이 192~193행 "서로 다른 수"를 깨뜨림), 작업 ① ④ ⑥의 확인 칸, 완료 기준 1, V1 ①. tests 수는 326 그대로(T426 안의 항목).
- **V1 ⑧ "(있으면)" 지움**: `ui_shots.gd`에 `sister_sword` 정산 장이 없음을 적고 길이는 T426 ⑦이 본다고 바로잡음.
