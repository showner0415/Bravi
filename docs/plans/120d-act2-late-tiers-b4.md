# 계획 120d — 2막 늦은 단 ㄴ 넷째: 페루초 7단 「앞당긴 셈」 · 마르치아 7단 「다 읽는 물음」

- 계획 번호: 120d(120의 덧계획) · 버전 **v1.1** · 2026-12-22
- 고침 v1.1(메인 — 검토 1회차 design APPROVE · tech REVISE T1 · T2, 통과 조건대로): **T1** 두 상대 테스트의 `style_label(99)` "6단"은 그대로 두고 7단 기대를 새 날(186 · 202)에 단다 · `day_tiers`에 새 날 둘씩(C1a 두 줄). **T2** 밀착의 창은 예비 × `close_tell_multiplier` 0.8 − 0.12 − `meet_after`라 v1의 값(1.5 · 0.6)은 밀착 0.48로 한계 0.5 밑이었다 → 다 읽는 물음을 **예비 1.6 · `meet_after` 0.6**(교전 0.80 · 밀착 0.56 · 길이 3.0초)으로, 사다리 13 ②는 1.5 · 0.5(교전 0.80 · 밀착 0.58)로(근거 "맞받음의 창" · 목표 2 · 3148 · `READ_TELL` · `_check_read_core` ㉢ · 사다리 · C3의 `duel.md` 문장 · 규칙 갈래 알림). design 권고 둘(막지 않음)도 들임: `widow_1` 해냄 한마디에 "손가락 열 개" 구절을 남김(정본 표) · 볼 거리 ②에 물음 둘. tech 권고 하나: `_check_settle_core`에 빈 줄 · 가린 줄 단언.
- **실행(2026-12-23 — 끝, 보고서 `docs/reports/120d-act2-late-tiers-b4.md`)**: 가지 `story-120d` · 폴더 `C:\godot\bravi-story120d`에서(아래 "작업 폴더" 줄과 다르다 — `C:\godot\bravi`에서 Codex 계획 127이 판정 코드를 고치기 시작해 뗐다). 바탕은 125 뒤 트리 0f11000. **다 읽는 물음은 사다리 13 ①로 길 하나(`qr3a`)** — 아래 3148 · 3151 · "규칙 갈래에 알릴 파일"의 "길 둘 `qr3a` · `qr3b`" · `WANT_MEETS` 6 · `load_steps` 64는 길 하나 · 5 · 63으로 읽는다. 다음 빈 테스트는 T479(125가 T476~T478).
- 개발 단계: 6단계 뒤 메인 스토리 묶음(진행 중 ①). 범위의 원본은 `docs/plans/120-act2-late-tiers-b.md` 3107(120d 줄 · 48행 · 256행) · 로드맵 `docs/plans/097-act2-roadmap.md` 185 · 315 · 354 · 431행. 메인이 대신 고르는 묶음이다.
- 작업 폴더 **`C:\godot\bravi`**, 가지 `story-120`, HEAD `bc34d4b2`(120c C3 — 그 밑에 Codex의 `docs/plans/121-part-strategy.md` v2 WIP `2607fda`가 얹혀 있다). 공용 `main`에는 안 들었다. 차례 이름 `story120d`.
- 번호: 결정 **3145~3157**, 새 테스트 ID 0(다음 빈 번호 **T476** 그대로). 의뢰 트리 251 · T490 `ROW_COUNT` 404 · `ONE_OFFS` 52 · 상대 18 · UI 202 · 장 10 · 일정 `load_steps` 427은 그대로. `data/opponents/opponent_12.tres` `load_steps` 62 → **66**, `data/opponents/opponent_13.tres` 60 → **64**.

## 나눔(머리 — 3145)

브리프의 120d는 "12 페루초 7단 + 놀라움(096e2-2) · 13 마르치아 7단"이었다. **이 계획은 둘로 나눈다.**

- **120d(이 파일)** = 12 페루초 7단(186일차) · 13 마르치아 7단(202일차)과 그 까닭의 글. 120b(02 · 06)와 같은 틀 — 상대 파일 둘 · 표 · 상대 테스트 둘 · 의뢰 글 넷 · 봇 · 골든. 새 의뢰 0.
- **120d2(덧계획, 새 planner)** = 페루초의 놀라움 — `draper_gown`의 S1 사본(해냄 표시 대신 `chain.widow.1`이 문, 3150).
- 까닭: ① 놀라움은 판 사본이라 120d와 결이 다른 몫이 든다 — 새 의뢰 하나, `RECURRING_STEPS` 줄, `draper_gown`의 `excluded_flags`, 187일차 뒤 날 파일 아홉 · 꼬리 둘(`tail_d2` · `tail_d5`)의 목록, 의뢰 트리 · 그림 표 · 무대 표 · 상대 명단 · 대본 채점 줄, 걷기 골든의 판 이름. 상대 둘의 단과 한 커밋 묶음에 넣으면 C1 check가 한 번에 서지 않을 때 어느 쪽인지 가르기 어렵다. ② 재미 검증이 먼저다 — 두 단은 연습 화면에서 바로 손맛을 볼 수 있고, 놀라움은 이야기 몫이다. ③ 둘은 날과 문으로만 이어진다 — 이 계획이 12의 궤적을 `widow_1`(185)로 골라 두면(3146) 120d2는 그 판의 표시를 문으로 쓰기만 하면 된다.
- 따라서 **`-Full -Long`과 `/clear`는 120d2의 문서 커밋 앞 · 뒤로 옮긴다.** 120d → 120d2는 같은 번호라 `/clear` 없이 잇되, 컨텍스트가 200k 이상이면 120d C3 커밋 뒤에 끊는다.

## 사용자에게 물을 것

- **없다(막는 것 0).** 단계를 넘지 않는다(097 안).
- 메인이 대신 고름(막지 않음, 되돌리기 쉬움 — 보고서 4번의 알림으로): **3145** 나눔(놀라움을 120d2로), **3146** 12의 궤적 `widow_1`(185) → 186일차, **3147** 12 7단의 꼴, **3148** 13 7단의 꼴, **3150** 놀라움을 소식이 아니라 `draper_gown`의 사본으로.
- 알릴 것(막지 않음): 120d2 뒤의 다음 계획은 스토리 로드맵의 **121(11장)**인데, 이 가지에 Codex의 다른 계획 `docs/plans/121-part-strategy.md`(부위 전략 WIP)가 같은 번호로 있다(BACKLOG 120c-5). 파일 이름은 달라 덮어쓰지 않지만 결정 · 보고서 · HANDOFF의 "121"이 둘을 가리키게 된다 — 스토리 121을 그대로 쓸지, 스토리 쪽을 다른 번호로 밀지는 120d2 C3 전에 메인 또는 사용자가 정한다. 120d의 일에는 닿지 않는다.

## 근거

- **범위**: 120 3107 — "120d = 12 페루초 7단 + 놀라움(096e2-2) · 13 마르치아 7단(202일차)". 120 48행 — "R08f는 이 가지에 들어 있다 — 놀라움은 `draper_gown` 뒤 판의 사본으로 짓는다. 12의 궤적 판은 120d가 고른다(㉢ `leaflet_2` 154 또는 ㉧ `widow_1` 185), 13은 202일차(= ㉦ `lastsheath_2` 201 + 1, 노트 499행, 뒤 판 225 `anselmo_measure`)". 규칙은 120 · 120b · 120c와 같다 — 버릇 · 판정 칸 · 기본 공격 0줄, `scripts/` 0줄, 새 포즈 0(2171), T113, T427 ②(끝 단은 앞 단과 고유 하나만 다름), T551, 새 고정 날 판 0, 220 · 222 · 226~240일차는 쓰지 않음.
- **R08f가 이 가지에 들었다**(브리프의 물음 — 작업 0 전에 확인함): `tests/swap_tests.gd` 37행 `R08F_SWAPPED`에 `draper_gown`이 있고, 18행 `PLANNED_SWAPS`가 "차례 칼 든 팔 → 칼 든 손(유효타)", 42행 `PRESERVED`가 세 구절("교본 첫 장" · "얼굴은 두시오" · "나머지는 학위 날이라나")을 지킨다. 지금 `data/commissions/variants/draper_gown.tres`는 `SequenceCondition`(step_first 3 → step_last 4 `need_hit`), 의뢰인 포목상 에밀리오(`emilio.png`), 무대 `court`, `requires_flags ["knot.town_gown"]`, `success_flags` · `excluded_flags` 없음. 날 파일 83~219일차(머리 날 145 · 149 · … · 219 포함)와 꼬리 `tail_b1` · `b6` · `c1` · `c6` · `d2` · `d5`에 선다. `tests/story_tables.gd` 187 · 188행 `DOOR_SLOTS`에서 `first_blood_pre_gown`(문 없는 손의 같은 판)과 짝인 문 자리의 `step_base`(문 `knot.town_gown`, 2560)이고 `RECURRING_STEPS`에는 없다. → BACKLOG 096e2-2의 "R08f가 조건을 바꾼 뒤"는 이미 찼다. 놀라움을 120d2로 미는 것은 R08f 때문이 아니라 크기 때문이다(3145).
- **이 트리의 바탕**: 121 WIP가 상대 18명의 팔 · 손 스침 2 → 1, `data/part_effects.tres`에 손 스침 뒤 회수 최소 0.55초 · 다리 스침 뒤 접근 0.8초 늦춤, T474 · T475, 이벤트 골든 72줄을 다시 썼다. **096e · 096e2 보고서의 봇 수는 견주지 못한다** — 작업 0ⓓ가 V0을 이 트리에서 다시 잰다. 120c의 `tierclean` · `tierwrong` 수(보고서 120c)는 이 트리의 것이라 견줄 수 있다. 믿는 바탕은 `check -Long` `CHECK: OK` `k1-506353b`(`-Full`은 안 돌렸다 — 120d2 C3 앞).
- 데이터 · 코드로 확인한 것(트리 `bc34d4b2`):
  - **12 페루초**(`data/opponents/opponent_12.tres`, 머리 줄 `load_steps=62format=3` — 띄어쓰기 없는 꼴 그대로): 단 6(41 · 44 · 47 · 50 · 55일차, `tiers` 723행). 5단 뿌리 `d1_t5`(567~584행)의 넘김 길 다섯 — `d0`(420 · (0,[0]) → `st_01` → `st_02` → `st_12`, 가림 [1]) · `d2`(438 · (2,[0]) → `st_21` → `st_22` → `st_12`, 가림 [1]) · `v0`(456) · `v1`(474) · `v2`(492). 6단 뿌리 `d1_t6`(668~685행 — 변주 일곱 = 넘김 다섯 + `k0` · `k1` "교본에 없는 박"), `tier_6`(687~690행). 모든 고유 길: 예비 1.3 · 빈틈 1.0 · 걸음 0.65 · 올리브빛 `Color(0.4, 0.6, 0.15, 1)` · `signature` · 뿌리 무게 2.0, **가림은 늘 마지막 타격의 줄 하나**(`tests/twelfth_opponent_tests.gd` 444~461행 `_shape_errors`). `parried_recovery_bonus 0.85`(711행). 버릇 "교본 첫 장"(칼 든 손 2 → 왼 중 → 오른 중).
  - **13 마르치아**(`data/opponents/opponent_13.tres`, `load_steps=60`): 단 6(49 · 52 · 55 · 58 · 59일차, `tiers` 719행). 6단 뿌리 `qa3_t6`(664~681행 — 뿌리는 맞받을 길 (1,[1]) `meet_after 0.3` · 빈틈 0 · chain `[s02, s22]`, 변주 아홉 = `qb3` · `ha3` · `hb3` · `la3` · `lb3` · `ta3` · `tb3` · `qo3a`(628) · `qo3b`(646)), `tier_6`(683행). 모든 물음 예비 1.3 · 채점 걸음 0.7 · 오디빛 `Color(0.42, 0.05, 0.3)`. 맞받을 길의 빈틈은 0(6단의 "열어 둔 물음"만 0.55). `tests/thirteenth_opponent_tests.gd` 369~427행 `_route_errors`가 예비 1.3 · `meet_after` 0.3 · 빈틈 · 채점 높이를 박았다.
  - **맞받음의 창**(`docs/rules/duel.md` 69행): [예비 시작 + `meet_after`, 타격 − 그 칸의 내 찌르기 예비) — 테스트(`tests/style_tests.gd` 490~496행)와 판정(`duel_core.gd` `meet_window()` — `brain.state_end`)이 함께 쓰는 식은 **창 = 예비 × (밀착이면 `close_tell_multiplier` 0.8) − 내 찌르기 예비(교전 `thrust_windup` 0.2 · 밀착 0.2 × `close_windup_multiplier` 0.6 = 0.12, 몸통의 `windup_extra` 0) − `meet_after`**, 죽은 구간 없음 = `meet_after` ≤ 예비 × 배율 − (내 예비 + 회수 0.3). 마르치아 지금 값(1.3 · 0.3)은 교전 0.80 · 밀착 **0.62**(v1의 0.65 · "멧돼지 밀착 0.55에서 거꾸로 셈"은 틀렸다 — T2). 한계(T113 `_check_meet`): 첫 타격 가운데 중단 하나 · 창 ≥ 0.5 · 죽은 구간 없음 · 빈틈 0.55 이하.
  - **2막에 12 · 13이 서는 판**(골든 `tests/golden/story_walk_500.txt`, 늘 해냄 손): 12 — `leaflet_2` 154 · **`widow_1` 185**(연계 ㉧ 첫째, 의뢰인 통 공방 과부 리차르다, 무장 해제 셋, `requires_flags ["story.act.2"]` · `sets_flags ["chain.widow.1"]`) · `draper_gown`(187 · 191 · 194 · 198 · … 되풀이) · **`taddeo_tent` 213**(한 번뿐인 판, 의사 타데오, 몸통 · 스침도). 13 — `lastsheath_2` 201(연계 ㉦ 둘째, 받아 주기 여덟, `requires_flags ["chain.lastsheath.1"]`) · `usurer_exam`(203 · 210 · 217 · 224 · … 되풀이, 문 `knot.masterpiece`) · **`anselmo_measure` 225**(한 번뿐인 판, 길드장 안셀모, 칼 든 손 · 스침도).
  - **이야기의 날**: `data/tales/widow_1.tres` `from_day = 185`(`chain = &"widow"`), `data/tales/lastsheath_2.tres` `from_day = 201`(`chain = &"lastsheath"`). T427 ①은 `after_tale`의 `from_day`를 읽고 연계 판도 이야기라 그대로 선다(120c의 `ferry_3`과 같은 꼴).
  - **봇**(`tests/verify.ps1`): 12 · 13을 `-Tier last`로 재는 것은 `tierclean` · `tierwrong`(144 · 145행) · `gown` · `gownwrong` · `gownblind`(363~365행, `draper_gown`) · `exam` · `examwrong` · `examblock`(390~392행, `usurer_exam`) · **`phys1`(456행, `physician_1` — 64일차의 판인데 `last`라 7단에 끌려간다)**. 단이 박힌 것(`ferr*` · `marz*` `1,2,3,4,5` · `town4*` · `mast3*` `6` · `5`)은 그대로.
  - **상대 테스트가 박은 것**: `tests/twelfth_opponent_tests.gd` — 25 `FROM_DAYS` · 26~31 `LATE_*` · 33~40 `TIER_NAMES` · 137 · 138 `tier_count() != 6` · 146 `style_label(99)` "6단" · 337 `_layer_errors(sigs, k >= 4)` · 343~346(`k != LATE_TIER_INDEX`면 "6단 밖에 있다") · 367~396 `_check_late_core` · 444~461 `_shape_errors`(가림 = 마지막 타격의 줄) · 588~ `_check_bent`. `tests/thirteenth_opponent_tests.gd` — 26 `FROM_DAYS` · 28~30 `LATE_*` · 32~40 `TIER_NAMES` · 51~55 `ROOT_TELL` · `MEET_AFTER` 등 · 57 · 58 `WANT_MEETS` · `WANT_ASKS` · 135 · 136 · 144 · 392~394(`tier_index != LATE_TIER_INDEX`면 "6단 밖에 있다") · 437~ `_check_bent`.
  - **T551**(`tests/flourish_tests.gd` 601~607행): 12는 `town_gown_3`(재주 `cover` 하나 — 모든 단에 가림 길이 있으면 선다), 13은 `r09e_crowd_guild`(재주 `meet` — 모든 단에 맞받을 길이 있으면 선다). 새 단도 둘 다 그대로다.
  - **막는 법 줄**(`scripts/commission/commission_select.gd` 596~660행): 줄은 칸으로 선다(이어 치기 · 높이 · 가림 · 맞받음 · 밀치기 · 빠지기 · 뛰어들기 · 버릇). 12는 이미 가림 줄, 13은 이미 맞받음 줄이 있다 — 이 계획은 **새 칸을 쓰지 않아 새 줄 0**이다(13에 가림 · 빠지기를 쓰면 다섯 줄 한도에서 버릇 줄이 밀릴 수 있어 고르지 않았다 — 3148).
  - **노트** `docs/story/characters.md`: `ferruccio` S2 470행 · 놀라움 473행 · 칼과 사연 474행 · 나오는 판 475행(`widow_1`이 빠져 있다). `marzia` S2 499행 · 칼과 사연 503행 · 나오는 판 504행.

## 목표와 범위

이번 작업으로 확인할 결과:

1. **페루초가 186일차부터 7단 "앞당긴 셈"** — 넘김(세 층 뒤 이웃 줄을 한 번 더 침)과 **같은 고리 자리**의 길 둘이 끼는데, 송곳은 마지막에 친 줄이 아니라 **처음 연 줄**에 선다. 마지막에 친 줄은 비어 있어, 막은 그 자리에서 바로 치는 손이 닿고 처음 줄로 돌아가는 손이 송곳에 걸린다. 표지(쇠빛 점선 · 송곳 꼭지)와 상태 글 "앞당긴 셈 (1/4)"이 예비 시작에 보인다.
2. **마르치아가 202일차부터 7단 "다 읽는 물음"** — 허리 물음(과녁 틀)의 짝 둘이 끼는데, 물음을 더 오래 들고(예비 1.6) **틀이 점선인 동안이 두 배**(0.6초)다. 그 안에 찌르면 "이르다"(막힐 뿐)이고, 틀이 실선이 된 뒤에 답해야 맞받는다. 창의 폭은 교전에서 6단과 같고(0.80 — 0.3초 늦게 열릴 뿐) 밀착은 0.56이다(6단 0.62, 한계 0.5 이상). 틀과 상태 글 "다 읽는 물음 (1/3)"이 예비 시작에 보인다.
3. 까닭이 단보다 먼저 닿는다 — 12는 185 `widow_1` 정산 한마디 셋 · 213 `taddeo_tent` 첫 문단, 13은 201 `lastsheath_2` 정산 한마디 셋 · 225 `anselmo_measure` 첫 문단.
4. 두 단 모두 T113(읽을 양 12 +20 · 13 +14, 예비가 줄지 않고, 고유 하나만 바뀜) · T427 ①②③ · T551 안. 새 포즈 · 새 걸음 · 새 막는 법 줄 0, `scripts/` 0줄.
5. 봇 판의 다시 잰 수가 이 트리의 V0과 나란히 있고 띠 안이다. 한 번 재기 셋(12 · 13의 새 단이 실제로 서는 한 번뿐인 판 둘 + 가림을 안 읽는 손)의 수가 보고서에 있다. `phys1`은 단을 6으로 박아 V0과 같다.
6. 골든: `story_walk_500`만 다시 쓰고 처음 다른 날 ≥ 186(늘 해냄 손은 187), 다른 칸은 `opponent_12/6 → /7`(186일차부터) · `opponent_13/6 → /7`(202일차부터)뿐. 100일 · OLD14 골든 그대로. 이벤트 골든은 12 · 13 줄만.
7. 걷기 손 여섯의 첫 만남 표(작업 0ⓒ)가 보고서에 있고, 까닭보다 먼저 7단을 만나는 손은 BACKLOG 120-1에 수와 함께 있다.
8. 놀라움의 꼴(3150)과 120d2의 범위가 노트 · BACKLOG 096e2-2 · 로드맵에 적혀 120d2가 제 몫을 안다.

범위 밖: 페루초의 놀라움 판(→ 120d2), `draper_gown` · `usurer_exam`의 글(되풀이 S0 — 120d2가 `draper_gown`만 사본으로 받는다), 새 의뢰 · 이야기 · 날 파일 · 소식 0, 121 WIP의 값(스침 칸 · `part_effects`) 0줄, 04 · 05 · 14의 2막 단(3107 — 0).

## 설계 결정

3145. **나눔 — 120d = 12 · 13의 7단, 120d2 = 놀라움**(대신 고름): 머리의 "나눔" 절. 되돌리기: 쉽다 — 계획 파일의 일.

3146. **12의 궤적 — ㉧ `widow_1`(185) → 7단 186일차**(대신 고름):
- ㉢ `leaflet_2`(154 → 155)를 고르지 않는 까닭: ① 그 판은 `chain.leaflet.1`을 이은 손만 만나고, 155 뒤 첫 12 판이 손마다 `draper_gown`(되풀이 S0 — 글을 못 고침) · `widow_1`로 갈린다. `widow_1` 사연은 지금 어림 266자라 첫 문단에 한 문장(+25)을 더할 자리가 없다(T117 280). ② `leaflet_2`는 R08f로 바꾼 판(`R08F_SWAPPED`)이라 한마디를 고치면 T526의 묶음에 닿는다.
- ㉧의 까닭: ① `widow_1`의 문은 `story.act.2` 하나라 2막의 모든 손이 이 판을 받는다(120c 3134의 `lastsheath_1`과 같은 자리). ② 뜻이 놀라움과 묶인다 — 남편을 "끝을 본 판"에서 잃은 과부의 판에서 학생은 적힌 날까지 기다리다 끝나 버리는 셈도 있다는 것을 보고, 칼에서는 먼저 연 줄부터 닫고(7단) 판 밖에서는 학위 날 전에 가운 값을 치른다(놀라움 — 120d2). 120d2는 이 판의 표시 `chain.widow.1`을 문으로 쓴다(3150). ③ 186 뒤 첫 한 번뿐인 12 판 `taddeo_tent`(213)는 모든 손에게 7단 뒤라 첫 문단 한 문장이 참이다. ④ `widow_1`은 R08 목록 밖이다.
- `tests/story_tables.gd` 220행 `LATE_TIERS` 끝에 `"opponent_12_act2": {"opponent": "opponent_12", "tier": 7, "from_day": 186, "after_tale": "widow_1", "decision": 3147, "ladder_max": 50}`. `ladder_max`는 1막 줄과 같은 값(2~5단이 41~50일차 — 빼면 T427 ③이 사다리 밖으로 잡는다). T427 ③의 같은 상대 빼기(2925)가 6단 줄과 서로를 뺀다.
- 되돌리기: 쉽다 — 한 줄.

3147. **페루초 7단 "앞당긴 셈"**(186일차 = `widow_1` 185 + 1):
- 뜻: 교본은 "마지막에 친 줄을 닫으라"고 한다(학칙은 "학위 받는 날에 갚으라"고 한다). 끝을 본 판에서 남편을 잃은 과부의 판을 치른 뒤, 학생은 셈을 끝까지 미루지 않는다 — **먼저 연 줄부터 닫는다.** 칼의 줄과 높이와 박은 교본 그대로이고 송곳의 자리만 앞당겨진다. 더 빠르지 않고 결이 다르다(2171).
- **새 sub_resource 넷**(`load_steps` 62 → **66** — 머리 줄은 숫자만 바꾼다, 지금의 `load_steps=62format=3` 꼴도 그대로. 차례: 길 `e0` · `e2` → 뿌리 `d1_t7` → `tier_7`, 자리는 `tier_6`(687~690행) 뒤 · `[resource]`(692행) 앞):
  - 길 `e0`: `d0`(420~436행)의 사본, 다른 것은 `attack_name = "앞당긴 셈"` · `cover_columns = [0]`뿐(방향 0 · `heights [0]` · 예비 1.3 · 빈틈 1.0 · 무게 1 · `signature` · 왼 베기 포즈 · 올리브빛 · chain `[st_01, st_02, st_12]`). 칸: (0,0) → (0,1) → (0,2) → (1,2).
  - 길 `e2`: `d2`(438~454행)의 사본, `attack_name = "앞당긴 셈"` · `cover_columns = [2]`. 칸: (2,0) → (2,1) → (2,2) → (1,2).
  - `d1_t7`: `d1_t6`(668~685행)의 사본, `variants` 끝에 `e0` · `e2`(무게 2 그대로, 뿌리 자신은 그대로).
  - `tier_7`: `from_day = 186`, `attacks` = `tier_6`(690행)의 목록에서 `d1_t6` → `d1_t7` 하나만. `tiers`(723행) 끝에.
- 셈: 길이 1.3 + 0.65 × 3 = **3.25초**(≤ 3.5) · 4타 · 타격 사이 0.65(≥ 0.55) · 빈틈 1.0(≥ 0.9 — 송곳 가림의 한계). 새 이름이라 `_min_tells`의 짝이 없고 "교본대로"의 예비 1.3은 그대로. 읽을 양: 길마다 1 + 가림 1 + (1 + 1) × 4 = 10 → **+20**. 새 걸음 0(같은 `st_*`를 쓴다), 새 포즈 0. 오른 상단 (2,0)으로 시작하는 `e2`는 귀띔이 없어 1971에 닿지 않는다(`d2`와 같음).
- **같은 고리 자리를 일부러 쓴다**: `e0` · `e2`의 고리는 5단부터 있는 `d0` · `d2`와 칸이 같고 표지 자리만 다르다(`d0` · `d2`는 가운데 줄 [1]을 가림). 이 상대의 1~6단은 늘 "마지막에 친 줄이 닫힌다"였으므로 손은 고리의 꼴만 보고 송곳을 짐작해 왔다. 7단은 **꼴로 짐작하던 것을 표지로 읽게** 한다 — 같은 넘김 꼴에서 송곳이 가운데(넘어간 줄)에 섰으면 처음 줄 · 반대쪽 줄로, 처음 줄에 섰으면 가운데 · 반대쪽 줄로 친다. 표지는 첫 예비부터 끝 타격의 판정까지 서 있고(`duel.md` 67행), 빈틈 동안의 귀띔 "송곳 — 빈 줄: …"이 빈 줄을 말한다. 반응 싸움이 아니다(원칙 4).
- **6단의 답과 겹치지 않는 까닭**(120c D1의 교훈): 6단 "교본에 없는 박"의 새것은 **박**이었다 — 셋째 앞에서 한 박을 더 쉬니 쥔 막기는 그대로이고 놓칠 수 있는 것은 셋째의 받아넘김 박뿐이었다. 송곳은 1~6단 모두 마지막에 친 줄에 섰고, 그래서 "막은 줄에서 옮겨 친다"가 이 상대의 하나뿐인 반격 자리였다. 7단의 새것은 **반격의 자리**다 — 처음으로 **마지막에 친 줄이 비고**, 막은 자리에 머무는 손이 닿고, 이 상대에게서 익힌 "옮겨 친다"는 손이 절반(처음 줄 쪽)은 걸린다. 박 · 높이 · 막는 손은 6단과 같다. 그래서 답이 앞 단의 답과 같지 않다. (코르넬리아 8단 "서명 가림"도 처음 줄을 비우지만 다른 상대의 다른 검술이고, 그녀는 처음부터 가림 길이 여럿이었다 — 페루초에게는 첫 뒤집음이다.)
- 버릇과의 겹침: "교본 첫 장"((0,[1]) → (2,[1]))은 새 길에 (2,1)이 없어 부분열이 아니다. 새 칸 0.
- 얼마나 나오나: 가방 무게 합 9(찌르기 3 · 왼 · 오른 · 큰 베기 · 겹찌르기 1 · 고유 2), 고유 2/9, 그 가운데 앞당긴 셈 2/10 → 공격의 약 **4.4%**(13 6단 "열어 둔 물음"과 같은 몫 — 판당 1.1~1.5였다). 판당 수는 V1 · V2b에서 꼭 뽑는다(1 미만이면 BACKLOG 120d-2, 무게는 그대로).
- 다른 판에 닿는 것: `draper_gown`(칼 든 팔 → 칼 든 손 유효타)은 손이 칼 쪽 상단이라 `e0`(왼 줄을 가림) 뒤에 손을 노리면 송곳에 걸릴 수 있다 — `gown*` 봇이 잰다(띠 ③). `taddeo_tent`(몸통)는 가운데 줄이 늘 비어 닿지 않는다.
- 되돌리기: 쉽다 — 넷을 지우면 6단.

3148. **마르치아 7단 "다 읽는 물음"**(202일차 = `lastsheath_2` 201 + 1):
- 뜻: 견직 길드가 보낸 시험관으로 "물음이 정해진" 받아 주기 여덟을 치른 뒤, 그녀는 물음을 끝까지 다 읽고 나서야 답을 받는다. 물음은 더 오래 들리고, 틀은 그만큼 늦게 실선이 된다. 6단에서 그녀가 무르게 된 것(답하지 않은 응시자에게도 틈)과 짝으로, 7단은 **답하는 응시자에게 기다림을 묻는다.** 더 빠르지 않고 더 기다린다(2171).
- **새 sub_resource 넷**(`load_steps` 60 → **64**. 차례: 길 `qr3a` · `qr3b` → 뿌리 `qa3_t7` → `tier_7`, 자리는 `tier_6`(683행 블록) 뒤 · `[resource]`(688행) 앞):
  - 길 `qr3a`: `qo3a`(628~644행)의 사본, 다른 것은 `attack_name = "다 읽는 물음"` · `tell_time = 1.6` · `meet_after = 0.6` · `recovery_time = 0.0`(방향 1 · `heights [1]` · 무게 1 · `signature` · 찌르기 포즈 · 오디빛 · chain `[s02, s22]`).
  - 길 `qr3b`: `qo3b`(646~662행)의 사본에 같은 넷(chain `[s22, s02]`).
  - `qa3_t7`: `qa3_t6`(664~681행)의 사본, `variants` 끝에 `qr3a` · `qr3b`(무게 2 그대로, 뿌리 자신은 그대로 — 예비 1.3 · `meet_after` 0.3).
  - `tier_7`: `from_day = 202`, `attacks` = `tier_6`의 목록에서 `qa3_t6` → `qa3_t7` 하나만. `tiers`(719행) 끝에.
- 셈(v1.1 — T2): 길이 1.6 + 0.7 + 0.7 = **3.0초**(≤ 3.5) · 3타 · 걸음 0.7 · 빈틈 0. 창 = 예비 × 배율 − 내 찌르기 예비 − 0.6 → 교전 1.6 − 0.2 − 0.6 = **0.80**(6단과 같은 폭 — 0.3초 늦게 열릴 뿐) · 밀착 1.6 × 0.8 − 0.12 − 0.6 = **0.56**(≥ 0.5, 6단은 0.62). 이른 구간(틀이 점선)은 0.3 → **0.6초**. 죽은 구간 없음: 교전 0.6 ≤ 1.6 − (0.2 + 0.3) = 1.1 · 밀착 0.6 ≤ 1.28 − (0.12 + 0.3) = 0.86 — `_check_meet`이 잰다. 예비 1.6은 "문답"의 예비(1.3)가 아니라 새 이름의 것이라 `_min_tells`가 줄지 않는다(새 이름이 7단에만 있다). 읽을 양: 길마다 1 + (1 + 1) × 3 = 7 → **+14**. 새 걸음 0 · 새 포즈 0.
- **6단의 답과 겹치지 않는 까닭**: 6단 "열어 둔 물음"의 새것은 **막는 손의 덤**이었다 — 틀이 서도 답하지 않고 채점까지 다 받은 손에게 짧은 틈(0.55)이 남았다. 답하는 손에게는 바뀐 것이 없었다(창은 1~6단 모두 예비 시작 + 0.3). 7단의 새것은 **답하는 손의 때**다 — 처음으로 틀이 늦게 실선이 되고, 익힌 때에 찌르는 손은 "이르다"에 막힌다. 막는 손은 5단 맞받을 길과 같다(빈틈 0 — 마지막 채점을 받아넘기면 지금 규칙의 덤). 그래서 6단과 답도 손도 다르다. 표지는 지금 규칙의 것(점선 → 실선과 쐐기 → 사라짐 · 귀띔 "이르다" · "찔러 맞받아라")이고 막는 법의 맞받음 줄("틀이 점선이면 이르고")이 이미 그대로 참이다.
- **고르지 않은 꼴**(기록): ① 틀 없는 물음에 빈틈 0(받아넘겨야만 연다) — 맞받을 길을 막기만 한 손의 받아넘김 덤과 답이 같다. ② 송곳 가림 · 빠지기 · 올려 막기 — 13에 새 칸이라 막는 법 줄이 늘어 다섯 줄 한도에서 버릇 줄이 밀릴 수 있다(람베르토 2903의 꼴). ③ 채점 높이 규칙 바꿈(허리 → 위) — 고리 자리만 다르고 고를 것이 없다.
- 버릇과의 겹침: 되묻기((1,1) → (2,1) → (0,1))는 채점이 아래라 부분열이 아니다. 새 칸 0.
- 얼마나 나오나: 가방 무게 합 9, 문답 2/9, 그 가운데 다 읽는 물음 2/12 → 공격의 약 **3.7%**. 판당 수는 V1 · V2b에서(1 미만이면 BACKLOG 120d-2).
- 다른 판에 닿는 것: `usurer_exam`(대련 3)은 맞받음이 스침이라 답하는 손의 이른 찌름이 대련의 흐름을 늦출 수 있다 — `exam` 봇(`-Meet mid`, 창 가운데를 찌름)이 잰다. `anselmo_measure`(칼 든 손)는 맞받음과 닿지 않는다.
- 되돌리기: 쉽다 — 넷을 지우면 6단.

3149. **까닭이 실리는 자리**(2171 · 093-6 · 120c 3137의 꼴 — 새 단을 처음 만나는 판 앞이나 그 판의 첫 문단, 한마디는 모든 결과에 참):
- 12 ① 185 `widow_1`(2막의 모든 손이 받는 판) — 정산 한마디 셋(해냄 · 부분 · 못 해냄)에 리차르다가 전하는 학생의 말 "셈도 칼도 먼저 연 것부터 닫겠다"(어느 결과든 학생의 다음 다짐이라 참 — 셈은 120d2의 놀라움을 미리 비춘다). 거절 한마디는 그대로. ② 213 `taddeo_tent` 첫 문단 — 버릇 귀띔 문장("그 학생은 칼 든 손을 두 번 스치면 …") **바로 앞**에 한 문장(끝 문장 그대로 — T349). 186 뒤의 한 번뿐인 12 판이라 모든 손에 참이다.
- 13 ① 201 `lastsheath_2`(`lastsheath_1`을 이은 손) — 정산 한마디 셋에 도메니코가 전하는 시험관의 말 "물음은 끝까지 읽고서 답을 받겠다". ② 225 `anselmo_measure` 첫 문단 — 버릇 귀띔 문장("그 사람은 허리를 두 번 스치면 되묻는다 하오.") 바로 앞에 한 문장.
- 그대로 두는 판: `draper_gown` · `usurer_exam`(되풀이 S0 — 186 · 202 앞의 손에게도 같은 글로 서서 고칠 수 없다. `draper_gown`은 120d2의 사본이 `widow_1`을 치른 손에게 까닭과 놀라움을 함께 싣는다), `leaflet_2` · `physician_1` · `watch_gown`(186 앞).
- 귀띔 구절은 몸짓과 모양만(몇 초 · 어느 칸인지 말하지 않음), 소문 · 짐작 꼴: "먼저 연 줄부터 닫는다" · "끝까지 읽고서야 답을 받는다". 둘 다 열에 둘 · 열둘에 둘이라 "늘"이라 하지 않는다.
- 되돌리기: 쉽다 — 의뢰 넷의 줄을 git의 옛것으로.

3150. **놀라움(096e2-2)의 꼴 — 소식이 아니라 `draper_gown`의 사본, 120d2가 짓는다**(대신 고름):
- 놀라움: "학위 날을 기다리지 않고 에밀리오의 남은 가운 값을 제 발로 치른다"(노트 473행). 그 자리 `draper_gown`은 되풀이 판이고 사연이 지금도 "셈을 미루오"다.
- **소식으로 갈리지 않는 까닭**: 소식(120c 3136의 꼴)은 폐점 카드의 한 줄이고 판을 바꾸지 않는다. "가운 값을 치렀다고 한다"는 소식 뒤에도 같은 손의 꼬리에 `draper_gown`이 "셈을 미루오"로 계속 서므로 이야기가 어긋난다. 놀라움은 그 판을 갈아 끼워야 선다.
- **120c 3136과 갈리는 까닭**: 3136이 판 사본을 포기한 것은 그 판이 **연계 판**이라 연계 판의 사본 규칙(`_chain_errors` ① ② ③ · `ACT_END_TALES`의 chain 금지 · T410)이 없어서였다. `draper_gown`은 연계 판이 아니라 되풀이 판이고, 되풀이 판의 사본은 시험된 틀이 있다 — `tests/story_tables.gd` `RECURRING_STEPS`(한 갈래 사본 `failed ""`, 문이 다른 판의 표시인 `dance_shove` → `dance_shove_s1_done`(`knot.dojo`) · `milliner_hold` → `milliner_hold_s1_done`(`knot.lace`))과, 문 자리의 `step_base`이면서 되풀이 묶음인 `clara_mask`(T426 ⑧ · `door_copy_placement_problems`)가 앞례다. 새 규칙 없이 표 한 줄과 사본 하나로 선다.
- **120d2에 넘기는 꼴**(그 planner가 확인하고 고칠 수 있음): 새 의뢰 `data/commissions/variants/draper_gown_s1_paid.tres`(에밀리오 · `emilio.png` · `court` — 그림 빠짐 0, `same_duel_kept true` → 차례 칼 든 팔 → 칼 든 손 그대로, 첫 문단이 놀라움 — "그 학생이 학위 날을 기다리지 않고 남은 가운 값을 제 발로 치르고 갔소" + 그래도 판이 서는 까닭 + 7단 귀띔 + 버릇 귀띔, `PRESERVED`의 "교본 첫 장" · "얼굴은 두시오"는 둘째 문단에 남김, 결과와 상관없이), `RECURRING_STEPS` 한 줄(`base` `draper_gown` · `kept` 그 사본 · `failed ""` · `done_flag` = `kept_flag` = `chain.widow.1` · `done_from_day` 185 · `same_duel_kept true`), `draper_gown`에 `excluded_flags ["chain.widow.1"]`(R08f 파일 — T526의 묶음 확인), 사본은 `requires_flags ["knot.town_gown", "chain.widow.1"]`, 187일차 뒤 날 파일(187 · 191 · 198 · 201 · 205 · 208 · 212 · 215 · 219 — 작업 0에서 다시 셈) · 꼬리 `tail_d2` · `tail_d5`의 목록에 `draper_gown` 바로 뒤, 표(`counter_art_tests.gd` · `stage_tests.gd` 지도 · `second_opponent_tests.gd` 180행 명단 · 의뢰 트리 251 → 252 · 대본 채점 줄이 드는지), 걷기 골든(187일차부터 늘 해냄 손의 판 이름 `draper_gown` → 사본), 노트 473행 〔판〕. 창별 "늘 해냄" 몫은 이야기 판이 아니라 움직이지 않을 것으로 본다(120d2가 `walkratio2`로 확인).
- 120d2가 확인할 물음: ① `done_flag`가 `knot.*`나 제 정산 표시가 아니라 연계 첫 판의 표시(`chain.widow.1`)여도 `RECURRING_STEPS` 검사가 서는가 — 안 서면 갈래: 120d2 planner가 `widow_1`에 새 표시 하나를 더하거나(연계 판의 `sets_flags` — `_chain_errors` ②를 먼저 확인) 한 번뿐인 판 + `excluded_flags`로 바꾼다. ② `sets_flags`가 받은 판에만 서는가(거절한 손에게는 S0 그대로 — 뜻으로 맞다: 과부의 판을 함께 치른 손만 놀라움을 본다).
- 되돌리기: 쉽다 — 120d에서는 노트 · BACKLOG 한 줄뿐.

3151. **테스트 · 표**(테스트 함수는 두 상대 파일만 고친다. 다른 파일은 표 한 줄씩):
- `tests/story_tables.gd` 220행 `LATE_TIERS` 끝에 3146의 줄과 `"opponent_13_act2": {"opponent": "opponent_13", "tier": 7, "from_day": 202, "after_tale": "lastsheath_2", "decision": 3148, "ladder_max": 58}`. 219행 주석 끝에 " 연계 판의 늦은 단 셋째 · 넷째도 after_tale(opponent_12_act2 — widow_1, opponent_13_act2 — lastsheath_2, 결정 3146 · 3148)."
- `tests/twelfth_opponent_tests.gd`:
  - 표: 25 `FROM_DAYS` 끝에 186. 33~40 `TIER_NAMES` 일곱째 줄 = 여섯째와 같음(뿌리 · 기본 이름이 같다 — 새 길은 변주). 31행 뒤에 `## 7단 앞당긴 셈(결정 3147): 넘김과 같은 칸에서 송곳만 처음 연 줄에 선다.` · `const SETTLE_NAME := "앞당긴 셈"` · `const SETTLE_TIER_INDEX := 6` · `const WANT_SETTLE := 2`.
  - 137 · 138행: `tier_count() != 6` → `!= 7`, 글 "기대 7". **146행 `style_label(99)` "6단"은 그대로 둔다**(v1.1 — T1: `style_label(day)`는 `tier_for_day(day)`를 따르고 99일차는 6단이다). 143~145행 `day_tiers`: 배열 끝에 `ferr.tier_for_day(185), ferr.tier_for_day(186)`, 기대 끝에 `5, 6`, 글의 날 목록 끝에 "· 185 · 186". 146 · 147행 뒤에 한 덩이: `if ferr.style_label(186) != "페루초 · 교본대로 7단":` → `errs.append("style_label(186) '%s' (기대 '페루초 · 교본대로 7단')" % ferr.style_label(186))`(`eighth_opponent_tests.gd` 184~191행 꼴).
  - 343~346행: `if k != LATE_TIER_INDEX and late_count > 0` → **`if k < LATE_TIER_INDEX and late_count > 0`**, 글 "'%s' 길이 %d단 앞에 있다", `elif k == LATE_TIER_INDEX` → **`elif k >= LATE_TIER_INDEX`**(7단도 `k0` · `k1`을 품는다). 같은 블록 뒤에 같은 꼴로 `SETTLE_NAME`의 셈: `k < SETTLE_TIER_INDEX`면 "%d단부터 선다", `k >= SETTLE_TIER_INDEX`면 `WANT_SETTLE`개.
  - 444~461행 `_shape_errors`: `want_cover` = `[int(strikes[0].direction)] if route.attack_name == SETTLE_NAME else [int(strikes.back().direction)]`. 주석 444행의 "가림은 마지막 타격의 방향 하나" 뒤에 "(앞당긴 셈은 첫 타격의 방향 — 결정 3147)".
  - 새 함수 `_check_settle_core(errs, ferr, lists)`(`_check_late_core` 뒤, 꼴은 `_check_late_core` 그대로): 7단의 `SETTLE_NAME` 길마다 쥔 손에 넷이 다 막히고, 타격 사이가 0.65, 끝 빈틈 1.0, **마지막 STRIKE의 `cover`가 `[첫 타격의 방향]`**. 그리고(v1.1 — tech 권고, W2 · W3의 근거를 데이터로) 빈틈에 **마지막 타격의 줄**(`e0`이면 방향 1)을 치면 가림에 걸리지 않고 **첫 타격의 줄**(방향 0)을 치면 걸린다(`eighth_opponent_tests.gd` T164의 "읽는 손은 빈 줄로" 꼴 — 도움 함수가 맞지 않으면 구현자가 가장 가까운 꼴로 쓰고 보고한다). 개수 `WANT_SETTLE`. `t432_by_the_book` 362행 뒤에서 부른다.
  - `_check_bent`(588행~) 끝에 어김 단언: 7단 `SETTLE_NAME` 길의 `duplicate()`에 `cover_columns = [1]`(마지막 줄)을 주어 `_shape_errors`가 잡는지. 데이터는 고치지 않는다.
- `tests/thirteenth_opponent_tests.gd`:
  - 표: 26 `FROM_DAYS` 끝에 202. 32~40 `TIER_NAMES` 일곱째 줄 = 여섯째와 같음. 57 `WANT_MEETS` 끝에 **6**(4 + 2), 58 `WANT_ASKS` 끝에 2. 30행 뒤에 `## 7단 다 읽는 물음(결정 3148): 맞받을 길에 예비 1.6 · meet_after 0.6 · 빈틈 0.` · `const READ_NAME := "다 읽는 물음"` · `const READ_TELL := 1.6` · `const READ_MEET_AFTER := 0.6` · `const READ_TIER_INDEX := 6`.
  - 135 · 136행: `tier_count() != 6` → `!= 7`, 글 "기대 7". **144행 `style_label(99)` "6단"은 그대로 둔다**(v1.1 — T1). 141~143행 `day_tiers`: 배열 끝에 `marz.tier_for_day(201), marz.tier_for_day(202)`, 기대 끝에 `5, 6`, 글의 날 목록 끝에 "· 201 · 202". 144 · 145행 뒤에 한 덩이: `if marz.style_label(202) != "마르치아 · 문답 7단":` → `errs.append("style_label(202) '%s' (기대 '마르치아 · 문답 7단')" % marz.style_label(202))`.
  - `_route_errors` 390~402행: 예비의 기대 = `READ_TELL if route.attack_name == READ_NAME else ROOT_TELL`, `meet_after`의 기대 = `READ_MEET_AFTER if READ_NAME else MEET_AFTER`, 393행 `tier_index != LATE_TIER_INDEX` → **`tier_index < LATE_TIER_INDEX`**(글 "6단 앞에 있다" — 7단도 `qo3a` · `qo3b`를 품는다), 같은 꼴로 `READ_NAME`은 `tier_index < READ_TIER_INDEX`면 "7단부터 선다". `want_gap`은 `READ_NAME`이면 0.0(지금 식이 그대로 0을 낸다 — 확인만). `READ_NAME` 길이 맞받을 길(`meet_after > 0`)이 아니면 잡는다.
  - 새 함수 `_check_read_core(errs, marz, lists)`(코어 — `_measure_tier` · `_check_met`의 도움 함수를 쓴다): 7단의 `READ_NAME` 길마다 ㉠ 예비 시작 + **0.45초**에 첫 타격의 칸을 찌르면 맞받음이 아니다(이벤트에 `meet` 열쇠 없음, 길이 이어져 채점 둘이 오고 쥔 막기에 막힌다 — 5단 맞받을 길에서는 같은 때가 맞받음이다) ㉡ 창 가운데(`DuelCore.meet_window()`의 가운데)에 찌르면 맞받음(뒤따르는 채점이 오지 않음) ㉢ 창의 폭이 교전 **0.80** ± `TIME_TOL`(v1.1 — T2. ㉠의 0.45초는 그대로 — 새 `meet_after` 0.6보다 작고 5단의 0.3보다 크다). 개수 2. `t435_ask_and_answer` 332행 뒤에서 부른다. 도움 함수가 맞지 않으면 구현자가 가장 가까운 꼴로 쓰고 보고한다.
  - `_check_bent`(437행~) 끝에 어김 단언: 7단 `READ_NAME` 길의 `duplicate()`에 `tell_time = 1.3`을 주어 `_route_errors`가 잡는지, `meet_after = 0.3`을 주어 잡는지.
- `tests/verify.ps1` 456행 `phys1`: `'-Tier', 'last'` → **`'-Tier', '6'`**(`physician_1`은 64일차 판 — 096e2가 `town4*`를 박은 꼴). 358행 주석 줄은 그대로.
- 고칠 것이 없어야 하는 것(떨어지면 데이터를 먼저 의심): T427(`LATE_TIERS` 열여덟 줄 → 스무 줄), T113(`_ten._limit_errors` · `_check_meet`), T114, T164 · T165(가림 코어), T117 · 버릇 귀띔, T409 ④, T551, T136~T138, 막는 법 한도, T422~T425, `pattern_cell_tests`, T404 · T426(사본 0), T490(새 의뢰 0).
- Grep 명단(C1b ⑥ — `tests/` · `tests/fixtures/` · `tests/verify.ps1`에서 `opponent_12` · `opponent_13` · `FERRUCCIO_PATH` · `MARZIA_PATH` · `tier_count` · `item_count` · `교본에 없는 박` · `열어 둔 물음` · `LATE_TIER_INDEX` · `"단이` · `6단`): 기본 규칙은 120 3112 — 옛 끝 단의 결을 뜻하면 단 번호로 박고, "끝 단"을 뜻하면 새 단으로, 지우거나 느슨하게 하지 않음. 갈리면 메인이 고른다.
- 되돌리기: 쉽다 — 표 줄과 함수 둘 · 상수.

3152. **봇 판**(120c 3139의 꼴 — **V0은 이 트리에서 다시 잰 값**):
- **다시 재는 단계**(`check.ps1 -Bots`): `tierclean,tierwrong,gown,gownwrong,gownblind,exam,examwrong,examblock,phys1`. `tierclean` · `tierwrong`은 12 · 13 줄만 달라지고 다른 상대 줄은 V0과 글자까지 같다(같지 않으면 멈춤). `phys1`은 단을 6으로 박았으니 V0(`last` = 6)과 수가 같다(단 표기가 줄에 찍히면 그 칸만 다름).
- **한 번 재기 셋**(V2b — verifier, 커밋 없음, 새 단계 0, `powershell -ExecutionPolicy Bypass -File C:\godot\bravi\tests\run_duel_stats.ps1 <인자>` 하나씩, 앞 단(6)의 줄이 V0 쪽):
  - ㉮ `tent7`: `-Commission res://data/commissions/variants/taddeo_tent.tres -Opening 3 -Nine -Runs 60 -Tier 6,7` — 213, 몸통 · 스침도(기본 봇).
  - ㉯ `measure7`: `-Commission res://data/commissions/variants/anselmo_measure.tres -Opening 3 -Nine -Runs 60 -Tier 6,7 -Finisher top -Meet mid` — 225, 칼 든 손 · 스침도, 답하는 손.
  - ㉰ `ferr7blind`: `-Opponent res://data/opponents/opponent_12.tres -Opening 3 -Nine -Runs 40 -Tier 6,7 -Spike 1` — 가림을 안 읽는 손(`ferrblind`의 인자에서 `-Tier`만). `cover,` 줄의 판당 걸림 수를 6 → 7로 견준다.
  - 인자가 도구 · 판에 맞지 않으면 verifier가 고친 인자와 까닭을 보고한다 — 두 단을 같은 인자로 재는 것만 지키면 된다.
- 띠(120b 3124 · 120c 3139와 같음): ① 평균 판 길이 앞 단 + 15초 이하 · 30~180초(앞 단이 이미 30초 아래면 바닥은 보고만) ② 시간 초과 앞 단 + 3 이하 ③ 해냄(100점) 수 앞 단 − 6 이상(`gown*` · `exam*` · ㉮ ㉯). `tierclean` · `tierwrong` · ㉰는 ①②만. 판이 두 단 모두 100점 0이면 ③은 못 잼으로 적는다.
- **판당 수**(꼭 뽑는다): `routes,` 줄에서 "앞당긴 셈" · "다 읽는 물음"으로 시작하는 열쇠의 합 ÷ 그 앞 `stat,` 줄의 판 수(`tierclean` · `tierwrong`의 12 · 13 줄, `gown*` · `exam*`, ㉮~㉰). ㉰는 `cover,` 걸림 수도 — 안 읽는 손의 걸림이 7단에서 늘거나 줄어든 몫을 그대로 적는다(앞당긴 셈은 마지막 줄을 비우므로 안 읽고 그 자리를 치는 손은 덜 걸릴 수 있다 — 결이 맞다). 1 미만이면 BACKLOG 120d-2.
- **쉬워짐 보기**(막지 않음): 12 7단은 막은 자리에서 치는 손이 닿는 길이라 `tierclean`의 12 줄이 앞 단보다 짧아질 수 있다 — 숫자만 보고서에.
- **사다리**(C2 — 띠 밖일 때만, 커밋 없이, 두 걸음까지): 12 ① `e2` 빼기(`d1_t7` 변주 · `WANT_SETTLE` 1 — 읽을 양은 +10으로 여전히 늚) ② 그래도 밖이면 멈추고 메인이 고른다. 13 ① `qr3b` 빼기(`WANT_MEETS` 7단 5) ② 그래도 밖이면 `qr3a`를 예비 1.5 · `meet_after` 0.5(v1.1 — T2: 창 교전 1.5 − 0.2 − 0.5 = 0.80 · 밀착 1.2 − 0.12 − 0.5 = 0.58, 이른 구간 0.5 · 길이 2.9초. `READ_TELL` · `READ_MEET_AFTER`와 `_check_read_core` ㉠의 이른 찌름 0.45 → 0.4도 함께)로 — 그래도 밖이면 멈춤.

3153. **골든**(120c 3140의 꼴): `tests/golden/story_walk_500.txt` 하나만 다시 쓴다(OLD14 셋 · 100일 셋은 그대로 — `git status`에 없어야). 견줌 ① `golden_day_diff.ps1 -MinDay 186 -SkipFrame` → `RESULT: OK`(`EARLY`면 되돌리고 멈춤 — 늘 해냄 손의 첫 12 7단 판은 187 `draper_gown`, 첫 13 7단 판은 203 `usurer_exam`, 185 `widow_1` · 201 `lastsheath_2`는 6단 그대로). 견줌 ② 칸 — 다른 칸이 `opponent_12/6 → /7`(186일차부터) · `opponent_13/6 → /7`(202일차부터)뿐, 이름 · 돈 · 평판 · 싸운 수 · flags 칸 같음. 이벤트 골든 `run_event_digest.ps1 -SkipImport` → 건너뜀이 12 · 13 줄뿐 → `-Write` → `EVENT DIGEST OK <줄 수> skipped 0`(121 WIP가 쓴 72줄 · 120c의 08 줄이 바탕). 밖이면 쓰지 않고 멈춘다.

3154. **노트 · 자리 표**(C1a — `docs/story/characters.md`, 백틱에는 데이터에 있는 경로만 · 플래그는 백틱 없이 말로 — 노트 꼴 14행):
- `ferruccio` S2(470행) 끝 "〔판〕" 앞에 " 186일차에 2막 늦은 단(7단 앞당긴 셈 — 넘김과 같은 칸에서 송곳을 마지막에 친 줄이 아니라 처음 연 줄에 세운다). 까닭은 185일차 `data/commissions/chains/widow_1.tres`의 정산 한마디 셋('셈도 칼도 먼저 연 것부터 닫겠다' — 끝을 본 판에서 남편을 잃은 과부의 판), 213일차 `data/commissions/variants/taddeo_tent.tres`의 첫 문단이 싣는다."
- 놀라움(473행) 끝의 "096e2가 R08f 뒤로 미뤘다(`draper_gown`이 R08f 목록 — 096e2 2623)." 뒤에 " R08f는 이 가지에 들었다. 120d가 꼴을 정했다 — `draper_gown`의 한 갈래 사본(문은 과부의 판 첫째의 표시, 185일차부터), 짓기는 120d2(3150)." 꼬리표는 〔노트만 → 120d2〕로.
- 칼과 사연(474행) "55일차에 늦은 단 하나(교본에 없는 박 — 셋째 앞에서 한 박을 쉰다)" 뒤에 ", 186일차에 둘째(앞당긴 셈 — 송곳을 처음 연 줄에 세워 마지막에 친 줄을 비운다. 셈을 적힌 날까지 미루지 않게 된 학생의 칼이다)".
- 나오는 판(475행): "`data/commissions/variants/taddeo_tent.tres`(213일차 — 상대)" 앞에 "㉧ `data/commissions/chains/widow_1.tres`(185일차 — 상대) · "(119가 빠뜨린 것 — T424 INFO의 셈).
- `marzia` S2(499행) 끝 "〔판〕" 앞에 " 202일차에 2막 늦은 단(7단 다 읽는 물음 — 허리 물음을 더 오래 들고 틀이 늦게 실선이 된다. 이르게 답하면 막힐 뿐이다). 까닭은 같은 판의 정산 한마디 셋('물음은 끝까지 읽고서 답을 받겠다'), 225일차 `data/commissions/variants/anselmo_measure.tres`의 첫 문단이 싣는다."
- 칼과 사연(503행) "59일차에 늦은 단 하나" 뒤에 "이고 202일차에 둘째(다 읽는 물음 — 정해진 물음 여덟을 치른 뒤 물음을 끝까지 다 읽고서야 답을 받는다)".
- 옛 글 인용: 구현자가 `docs/story/` · `tests/`에서 `widow_1`의 옛 한마디 구절("손가락 열 개" · "공방 문의 글은 그대로" · "다친 데 없이" · "결투장은 장부에 남았대요"), `lastsheath_2`의 구절("물음 여덟이 끝나자" · "물음이 정해진 판이라 따질 것도 없더군" · "잣대대로 했다 하더이다" · "끈은 그대로 쓰겠소"), `taddeo_tent` · `anselmo_measure` 첫 문단을 Grep(노트 499행이 "물음이 정해진 판이라 따질 것도 없더군" · "시험관은 잣대대로 했다 하더이다"를 인용 — 정본이 둘 다 남긴다). 인용이 깨지면 그 구절을 남기는 쪽으로 정본의 "줄일 꼴"을 쓴다.
- `docs/story/characters-audit.md`(C3): `INFO T424`의 ferruccio 줄(나오는 판 +1), 120 배정 줄의 "12 · 13은 120d" → "**120d 끝 — 12 · 13**(놀라움은 120d2 — 3150)".

3155. **겹침 · 확인 · 문서 · 커밋**(120c 3142의 꼴):
- 겹침(작업 0ⓑ — 결정 2760): 공용 `main`을 fetch해 `git diff --stat HEAD...main -- data/opponents/opponent_12.tres data/opponents/opponent_13.tres data/commissions/chains/widow_1.tres data/commissions/chains/lastsheath_2.tres data/commissions/variants/taddeo_tent.tres data/commissions/variants/anselmo_measure.tres tests/story_tables.gd tests/twelfth_opponent_tests.gd tests/thirteenth_opponent_tests.gd tests/verify.ps1 tests/golden`. 상대 데이터는 빈 출력이어야 한다(아니면 멈춤). 테스트 파일이 겹치면 줄 범위만 보고.
- 확인: `check.ps1` 한 줄(봇은 `-Bots`, 500일 골든은 `-Long`)은 메인이 verifier에게 한 명령으로 넘긴다(이 세션의 메인은 테스트를 돌리지 않는다). 긴 견줌(걷기 손 표 · 봇 V0 ↔ 새 · 한 번 재기 · 골든 · 이벤트 골든)도 verifier, 패턴 찍기 눈 판정은 새 sonnet 하위 에이전트(P1). playtester 0.
- 커밋 셋: C1 노트 · 데이터 · 표 · 글 · 테스트 → C2 봇의 수 · 골든 · 이벤트 골든(사다리를 밟았으면 그 값) → C3 문서. **`-Full` 없음 · `/clear` 없음**(다음은 120d2 — 3145). 컨텍스트가 200k 이상이면 C3 커밋 뒤에 끊는다. 121 WIP의 파일은 이 계획의 커밋에 넣지 않는다(`git add`는 이 계획이 고친 파일만).
- C3 문서: `docs/DECISIONS.md` "계획 120d" 절(3145~3157 한 줄씩 + 실행 줄), `docs/rules/duel.md` 114행(교본대로 괄호의 "그 뒤 55일차에 늦은 단 하나, 6단 \"교본에 없는 박\" — 계획 096e2 2620" 뒤에 ", 그 뒤 186일차 7단 \"앞당긴 셈\"(넘김과 같은 칸에서 송곳을 처음 연 줄에 세워 마지막에 친 줄을 비운다 — 계획 120d 3147)", 같은 줄 끝 "→ 6단 교본에 없는 박 둘(…)" 뒤에 " → 7단 앞당긴 셈 둘(186일차 — 왼 · 오른 줄의 넘김 꼴, 송곳은 처음 줄)", 문답 괄호의 "6단 \"열어 둔 물음\" — 계획 096e 2608" 뒤에 ", 그 뒤 202일차 7단 \"다 읽는 물음\" — 계획 120d 3148", "→ 6단 열어 둔 물음 둘(…)" 뒤에 " → 7단 다 읽는 물음 둘(202일차 — 맞받을 길에 예비 1.6 · `meet_after` 0.6, 틀이 점선인 동안이 두 배)"), 같은 파일 69행 끝 "(계획 096e 2608)." 뒤에 " 그 뒤의 다 읽는 물음은 예비 1.6 · `meet_after` 0.6 — 이른 구간이 0.6초이고 창은 교전 0.80(6단과 같은 폭) · 밀착 0.56이다(계획 120d 3148)."(사다리 13 ②를 밟았으면 그 값으로) · 노트 · 자리 표(3154) · `docs/BACKLOG.md`(096e2-2 끝에 " 120d(3150): R08f는 들었다 — 꼴은 `draper_gown`의 한 갈래 사본(문 chain.widow.1), 120d2가 짓는다.", 120-1에 "120d: " 한 줄(작업 0ⓒ의 W 손 · 구간, 없으면 "해당 없음"), 새 120d-1(P1이 넘긴 뷰가 있으면) · 120d-2(판당 수 1 미만이면) · 120d-3(볼 거리에서 앞당긴 셈이 "넘김과 갈리지 않는다"거나 다 읽는 물음이 "덫 같다"로 오면 — 2막 점검 123이 고름)), `docs/HANDOFF_BOARDS.md`(볼 거리 — 3156 끝), 로드맵 `docs/plans/097-act2-roadmap.md` 315행 120 줄의 "**120c 끝 — 08**" 뒤에 " · **120d 끝 — 12 · 13**(놀라움은 120d2)" · 185행 끝에 " 120d(3150): R08f가 들어 120d2가 사본으로 짓는다." · 354행 오른 칸 "120(또는 그 뒤 첫 계획) · 3막" → "120d2", `docs/PROGRESS.md` 끝, 이 작업 폴더의 `CLAUDE.md` 9장 진행 줄의 한 구절("… 120c(…) 끝 · 120d(페루초 7단 앞당긴 셈 186일차 · 마르치아 7단 다 읽는 물음 202일차) 끝. 다음은 120d2(페루초의 놀라움 — `draper_gown` 사본)"), `docs/HANDOFF.md`(다음은 120d2 — `/clear` 없이 잇되 200k 이상이면 끊는다, 다음 빈 결정 3158 · 다음 빈 테스트 T476, 120d2 C3 앞에 `-Full -Long` · 뒤에 `/clear`, 121 번호 겹침 알림 한 줄).
- 되돌리기: 쉽다.

3156. **글**(아래 "글의 정본"이 정본. 아라비아 숫자 · 조건 이름 없음):
- 한도: 사연 T117 280자 · 문단 둘, `FORBIDDEN` 글자 0. 정산 한마디는 그 파일 stem이 `SETTLE_MAX`(56)를 재는 표(`tests/client_line_tests.gd` · `difficulty_path_tests.gd` · `pool_mod_tests.gd` · `extra_order_tests.gd` · `character_tests.gd` ⑦)에 있으면 56 안, 없으면 지금 그 파일의 가장 긴 한마디(`widow_1` 해냄 어림 66 · `lastsheath_2` 해냄 어림 61) 이하 — 구현자가 Grep으로 고르고 `length()`를 보고한다. 괄호의 수는 손으로 센 어림.
- 첫 문단의 새 문장은 버릇 귀띔 문장 바로 앞(끝 문장 그대로 — T349). 새 문장에 그 판의 조건 낱말 · 버릇 낱말과 고유 검술의 이름 낱말을 쓰지 않는다(119c R4 · 120c 3143의 규칙): `taddeo_tent` — "허리" · "스치" · "손" · "교본" · "송곳" · "가림", `anselmo_measure` — "손" · "스치" · "허리" · "되묻" · "문답". 12 · 13에 `NO_COMMON_HINT` 같은 금지 낱말 표가 있으면(구현자가 Grep) 그것도.
- 말씨: 리차르다 해요체, 타데오 · 도메니코 · 안셀모 하오체.
- 볼 거리(C3가 `docs/HANDOFF_BOARDS.md`에): 연습 화면의 "페루초 7단" · "마르치아 7단"이나 `tools/play-story-ch1.ps1 -Day 213`(`taddeo_tent`) · `-Day 225`(`anselmo_measure`)로 ① 앞당긴 셈의 송곳이 예비 시작에 처음 줄에 서는 것이 읽히는가 — **같은 꼴의 넘김(가운데에 송곳)과 표지로 갈려 읽히는가, 아니면 꼴을 외운 손이 배신당한 느낌인가**, 막은 자리에서 바로 치는 반격이 시원한가 ② 다 읽는 물음의 틀이 점선으로 오래 서 있는 것이 "기다려라"로 읽히는가, "이르다"가 덫처럼 느껴지는가(뒤쪽이면 BACKLOG 120d-3), **마르치아를 박자로 찔렀는가 틀을 보고 찔렀는가 · 6단과 차이를 느꼈는가**("못 느꼈다"도 120d-3 — 봇 `-Meet mid`는 창 가운데를 찔러 이 차이를 못 잰다, v1.1 design 권고) ③ 두 단이 앞 단(교본에 없는 박 · 열어 둔 물음)과 다르게 느껴지는가 ④ 정산 한마디 · 첫 문단이 단을 납득시키는가 ⑤ 판당 수를 곁에.

3157. **판 · 알림**: 새 판 없음(볼 거리만). 규칙 갈래 알림은 아래 "규칙 갈래에 알릴 파일"을 작업 0ⓔ에서 HANDOFF 규칙 갈래 알림 줄로.

### 글의 정본

| 자리 | 지금 | 새 글(어림 자 수) | 줄일 꼴 |
|---|---|---|---|
| `chains/widow_1.tres` `success_line` | 판은 없던 걸로 적혔어요. 도제 녀석은 분해하지만 손가락 열 개가 다 붙어 있어요. 공방 문의 글은 그대로 둘 거예요.(66) | 판은 없던 걸로 적혔어요. 도제 손가락 열 개도, 문의 글도 그대로예요. 학생은 셈도 칼도 먼저 연 것부터 닫겠대요.(어림 65 — v1.1 design 권고: 의뢰인의 따뜻한 한 박 "손가락 열 개"를 남긴다. `length()`가 66을 넘으면 v1의 꼴 "판은 없던 걸로 적혔어요. 그 학생은 셈도 칼도 먼저 연 것부터 닫겠대요. 공방 문의 글은 그대로 둘 거예요."(61)로) | 판은 없던 걸로 적혔어요. 학생은 셈도 칼도 먼저 연 것부터 닫겠대요. 문의 글은 그대로예요. |
| 같은 파일 `fail_line` | 판이 섰고, 끝났어요. 도제는 다친 데 없이 돌아왔지만 결투장은 장부에 남았대요. 값은 못 드려요.(54) | 판이 섰고, 결투장은 장부에 남았대요. 그 학생은 셈도 칼도 먼저 연 것부터 닫겠대요. 값은 못 드려요.(57) | 결투장은 장부에 남았대요. 학생은 셈도 칼도 먼저 연 것부터 닫겠대요. 값은 못 드려요. |
| 같은 파일 `partial_line` | 칼은 떨어졌는데 피를 봤대요. 덜겠어요.(21) | 칼은 떨어졌는데 피를 봤대요. 그 학생은 셈도 칼도 먼저 연 것부터 닫겠대요. 덜겠어요.(48) | — |
| `variants/taddeo_tent.tres` 첫 문단 — "그 학생은 칼 든 손을 …" 앞 | — | 요즘은 칼도 먼저 연 줄부터 닫는다 하오.(+25) | — |
| `chains/lastsheath_2.tres` `success_line` | 물음 여덟이 끝나자 시험관이 잣대를 끈에 대 보고 표를 찍었소. 물음이 정해진 판이라 따질 것도 없더군.(61) | 시험관이 표를 찍었소. 물음이 정해진 판이라 따질 것도 없더군. 물음은 끝까지 읽고서 답을 받겠다더이다.(60) | 표를 찍었소. 물음이 정해진 판이라 따질 것도 없더군. 물음은 끝까지 읽고서 답을 받겠다더이다. |
| 같은 파일 `fail_line` | 표는 못 받았소. 시험관은 잣대대로 했다 하더이다. 끈은 그대로 쓰겠소. 값은 못 주오.(48) | 표는 못 받았소. 시험관은 잣대대로 했다 하더이다. 물음은 끝까지 읽고서 답을 받겠다더군. 값은 못 주오.(58) | 표는 못 받았소. 시험관은 잣대대로 했다 하더이다. 물음은 끝까지 읽겠다더군. 값은 못 주오. |
| 같은 파일 `partial_line` | 물음은 다 받았는데 부탁한 대로는 아니었다 하오. 덜겠소.(33) | 물음은 다 받았는데 부탁한 대로는 아니었다 하오. 시험관은 물음을 끝까지 읽겠다더군. 덜겠소.(51) | — |
| `variants/anselmo_measure.tres` 첫 문단 — "그 사람은 허리를 …" 앞 | — | 요즘은 칼로 내는 물음도 끝까지 다 읽고서야 답을 받는다 하오.(+36 — 사연 어림 155 → 191) | 물음도 끝까지 읽고서야 답을 받는다 하오. |

- `widow_1`의 사연 · 거절 · 흥정 줄은 그대로. 해냄의 "손가락 열 개"는 v1.1부터 남는다("도제 녀석은 분해하지만"만 빠진다 — 줄일 꼴을 쓰면 구절째 빠진다). 그 구절과 못 해냄의 "도제는 다친 데 없이 돌아왔지만"은 3154의 인용 Grep에 걸리면 그 문장을 남기고 줄일 꼴을 쓴다. `widow_2` 이후 판이 이 구절을 이어받는지도 Grep(이어받으면 남김).
- `lastsheath_2`의 사연 · 거절 · 흥정 줄은 그대로. 노트 499행이 인용하는 두 구절은 정본이 남긴다. 해냄의 "물음 여덟이 끝나자 · 잣대를 끈에 대 보고"는 `lastsheath_3` 이후가 이어받는지 Grep.
- `taddeo_tent` 첫 문단(어림 125자)에 +25, 사연 어림 180 → 205. `anselmo_measure`는 위 표.
- `draper_gown` · `usurer_exam` · `leaflet_2` · `physician_1`의 글은 그대로.

## 작업 목록

### 작업 0 — 바탕(메인 + verifier)

- ⓐ 믿는 바탕은 메인이 알린 이 트리의 `check -Long` `CHECK: OK` `k1-506353b`다. 가지 `story-120`의 HEAD가 `bc34d4b2`인지(`git log -1`), 작업 나무가 깨끗한지.
- ⓑ 겹침(3155)의 `git diff --stat` — 상대 데이터 빈 출력.
- ⓒ **걷기 손 표**(verifier — 메인이 `powershell -ExecutionPolicy Bypass -File C:\godot\bravi\tests\wait_turn.ps1 -Name story120d -MaxWaitSec 0`을 백그라운드로 받고 이름을 넘김, 끝나면 `-Release`): `powershell -ExecutionPolicy Bypass -File C:\godot\bravi\tests\run_story_walk.ps1 -Mode base -Long`(여섯 손)의 출력을 스크래치패드에 UTF-8로. `walk,` 줄에서 손마다 두 줄:
  - 12: `widow_1`을 받은 날(없으면 "-") · 186일차 이후 첫 `/opponent_12/` 판(이름 · 날). 판정: 그 손이 그 판 전에 `widow_1`을 받았거나 첫 판이 `taddeo_tent`면 OK. 첫 판이 `draper_gown`(그 전에 `widow_1`을 안 받음)이거나 늦게 받은 `widow_1` 자체면 W(3149 — BACKLOG 120-1에 손 · 구간, `draper_gown` 쪽은 120d2가 사본으로 덜어 준다).
  - 13: `lastsheath_2`를 받은 날(없으면 "-") · 202일차 이후 첫 `/opponent_13/` 판. 판정: 그 전에 `lastsheath_2`를 받았거나 첫 판이 `anselmo_measure`면 OK. `usurer_exam`(그 전에 `lastsheath_2`를 안 받음)이거나 늦은 `lastsheath_2` 자체면 W.
  - **그 밖의 판이면 멈추고 메인이 3156의 규칙으로 그 판 첫 문단에 한 문장을 더할지 고른다.** 판이 바뀌는 일이 아니라 V0 나무에서 잰다(단 칸만 다를 뿐 판의 차례는 같다).
- ⓓ V0(verifier — 같은 차례 이름): `powershell -ExecutionPolicy Bypass -File C:\godot\bravi\tests\check.ps1 -Turn story120d -Budget 300 -Bots tierclean,tierwrong,gown,gownwrong,gownblind,exam,examwrong,examblock,phys1` → 기대 요약 `CHECK: OK`(`PARTIAL`이면 같은 명령을 다시 — 캐시에서 이어 감). 봇 로그와 `tests/golden/story_walk_500.txt` · `tests/golden/event_digest.txt`의 사본을 스크래치패드에. 이어서 한 번 재기 셋(3152 ㉮~㉰)을 **`-Tier 6`만** 같은 인자로 재 둔다 — V2b의 6단 줄과 견줄 바탕이다(6단 데이터는 바뀌지 않는다. 같지 않으면 막지 않고 두 수를 함께 적는다).
- ⓔ "규칙 갈래에 알릴 파일"을 `docs/HANDOFF.md` 규칙 갈래 알림 줄로(작업 전에).
- 완료 확인: 손 표 열두 줄 · V0 로그(봇 아홉 단계 + 한 번 재기 6단 셋)가 스크래치패드에 있고, 겹침 출력이 보고에 한 줄.

### C1 — 노트 · 데이터 · 표 · 글 · 테스트(구현자 — Sonnet, Edit로만, 줄 범위를 지시문에)

- C1a 노트(3154) — 데이터보다 먼저.
- C1b ① `data/opponents/opponent_12.tres`(3147 — 넷, `load_steps` 62 → 66) ② `data/opponents/opponent_13.tres`(3148 — 넷, `load_steps` 60 → 64) ③ 글 — 정본 표 그대로(`chains/widow_1.tres` 한마디 셋 · `chains/lastsheath_2.tres` 한마디 셋 · `variants/taddeo_tent.tres` · `variants/anselmo_measure.tres` 첫 문단, 3156) ④ `tests/story_tables.gd` `LATE_TIERS` 두 줄 · 219행 주석(3146 · 3151) ⑤ `tests/twelfth_opponent_tests.gd` · `tests/thirteenth_opponent_tests.gd`(3151 — 상수 · 단 수 · "앞에 있다" 갈래 · `_shape_errors` · `_route_errors` · 코어 함수 둘 · 어김 단언 넷) ⑥ `tests/verify.ps1` 456행 `phys1`의 단 ⑦ Grep 명단(3151) — 기본 규칙이 뚜렷한 것은 고치고, 갈리는 것만 줄 번호 · 지금 값 · 제안과 함께 보고.
- 구현자 보고: 두 상대 파일의 `load_steps` 수, 정본 표 여덟 줄의 `length()`(첫 문단을 고친 둘은 고친 뒤 `dialogue.length()`도), 한마디 상한을 고른 근거(3156 — 어느 표에 stem이 있었나), 고친 테스트 파일 · 줄, ⑦의 명단, 인용 Grep(3154) 결과.
- 완료 확인 ①(verifier — 메인이 한 명령으로 넘김): `powershell -ExecutionPolicy Bypass -File C:\godot\bravi\tests\check.ps1 -Turn story120d -Budget 300` → 기대 요약 `CHECK: OK`(`storygold500`은 `-Long`일 때만 돌고 이벤트 골든은 check의 걸음이 아니라, 두 골든의 다름은 C2의 다시 쓰기 앞에서만 보인다), tests ALL PASS(T427 · T409 · T113 · T114 · T136~T138 · T164 · T165 · T117 · T349 · T572 · T601 · T609 ④ ⑥ — `bubblestat` 줄을 보고에 — · T431 · T432 · T434 · T435 · T551 포함, 테스트 수 500 그대로) · UI 202 same · 상대 · 패턴 찍기는 12 · 13의 새 · 바뀐 장만 다름(P1로). `PARTIAL`이면 같은 명령을 다시. 실패가 ⑦의 명단 밖이면 멈추고 메인이 고른다.
- 커밋 C1.

### V1 — 봇 다시 재기(verifier)

- `powershell -ExecutionPolicy Bypass -File C:\godot\bravi\tests\check.ps1 -Turn story120d -Budget 300 -Bots tierclean,tierwrong,gown,gownwrong,gownblind,exam,examwrong,examblock,phys1` → 기대 요약 `CHECK: OK`. 12 · 13 줄과 V0(작업 0ⓓ)을 견준 표(단계 · 줄 · 평균 판 길이 · 시간 초과 · 해냄 수 · 판당 수 · 3152 띠 판정). 다른 상대 줄이 V0과 글자까지 같은지, `phys1`이 V0과 같은지 기계로 견준다.
- 완료 확인: 띠 ①②③ 안(밖이면 C2 사다리).

### V2b — 한 번 재기 셋(verifier — 작업 0ⓒ와 같은 차례 받기 · 놓기)

- 3152의 ㉮~㉰를 하나씩 `-Tier 6,7`로(출력은 UTF-8 파일), 단마다 평균 판 길이 · 시간 초과 · 100점 · 진 판 · 판당 수(㉰는 `cover,` 걸림 수도)의 표. 6단 줄이 작업 0ⓓ의 6단 줄과 같은지 한 줄.
- 완료 확인: 표 세 줄 + 띠 판정. 밖이면 C2 사다리.

### P1 — 패턴 찍기 판정(새 sonnet 하위 에이전트, 메인은 장을 Read하지 않는다)

- 볼 장: 확인 ①이 다르다고 낸 12 · 13의 패턴 · 상대 찍기 장(없으면 `powershell -ExecutionPolicy Bypass -File C:\godot\bravi\tests\run_pattern_shots.ps1 -Only opponent_12 -Tier 7 -Shots <스크래치 폴더>` · `-Only opponent_13 -Tier 7`, 견줄 앞 단은 `-Tier 6`). 볼 것: ㉠ 12 `e0` · `e2` — 예비 시작 장에 고리 넷이 한 줄 세 층 + 가운데 아래로 서고, 쇠빛 점선 · 송곳 꼭지가 **처음 줄**(`e0` 왼 · `e2` 오른)에 서며 가운데 줄에는 표지가 없는가, 상태 글 "앞당긴 셈 (1/4)" ㉡ 같은 꼴의 `d0` · `d2`(송곳이 가운데) 장과 한눈에 갈리는가 ㉢ 13 `qr3a` · `qr3b` — 예비 시작 장에 과녁 틀이 점선으로 서고 상태 글 "다 읽는 물음 (1/3)"(도구가 시각을 받으면 0.45초 장은 점선 · 0.7초 장은 실선과 쐐기) ㉣ 표지 · 고리 · 틀이 아래 패널 · 내 칼자루에 가리지 않는가(120b-4의 꼴). 판정 줄만 받는다.
- 완료 확인: ㉠~㉣ 판정 줄. ㉡ · ㉣이 안 되면 뷰 BACKLOG 120d-1로 넘기고 길은 빼지 않는다. ㉠ · ㉢에서 표지가 줄 · 칸을 못 가리키면 멈추고 메인이 고른다(표지는 지금 규칙의 것 — 새 표지 0).

### C2 — 사다리 · 골든(구현자 + verifier)

- 띠 밖이면 3152의 사다리(커밋 없이 다시 재고, 안이면 그 값으로).
- 골든(3153 — verifier, 같은 차례 이름): `powershell -ExecutionPolicy Bypass -File C:\godot\bravi\tests\run_story_walk.ps1 -Mode base -Long -Hands always -WriteGolden` → `powershell -ExecutionPolicy Bypass -File C:\godot\bravi\tests\golden_day_diff.ps1 -MinDay 186 -SkipFrame` + 칸 견줌 → `powershell -ExecutionPolicy Bypass -File C:\godot\bravi\tests\run_event_digest.ps1 -SkipImport` → `-Write`.
- 바뀔 줄의 예상: `story_walk_500.txt`의 늘 해냄 손 — 187일차부터 `draper_gown/opponent_12/6` → `/7`(191 · 194 · 198 · … · 그 뒤 모든 `draper_gown`)과 213 `taddeo_tent`, 203일차부터 `usurer_exam/opponent_13/6` → `/7`(210 · 217 · 224 · …)과 225 `anselmo_measure`. 185 · 201일차 줄은 그대로. 이벤트 골든은 12 · 13 줄만(끝 단 줄).
- 완료 확인: `powershell -ExecutionPolicy Bypass -File C:\godot\bravi\tests\check.ps1 -Turn story120d -Budget 300 -Long` → 기대 요약 `CHECK: OK`(storygold · storygold100 · storygold500 · storylong OK, tests ALL PASS). `git status`에 100일 · OLD14 골든 없음.
- 커밋 C2.

### C3 — 문서(메인)

- 3155의 C3 목록. 보고서 `docs/reports/120d-act2-late-tiers-b4.md`(손 표 · V0 ↔ 새 · 한 번 재기 표 · 판당 수 · P1 판정 줄 · 대신 고른 것 다섯).
- 완료 확인: 커밋 C3, HANDOFF 1번이 "다음은 120d2".

## 완료 기준

1. 확인 ①과 C2의 `check.ps1`이 `CHECK: OK`(C2는 `-Long`).
2. 12 7단이 186일차(T427 ① `after_tale` `widow_1`), 13 7단이 202일차(`after_tale` `lastsheath_2`)에 서고, T113 · T136~T138 · T551 안, 새 코어 단언 둘(`_check_settle_core` · `_check_read_core`)과 어김 단언 넷이 서고, 새 포즈 · 걸음 · 막는 법 줄 0.
3. V1: 다른 상대 줄은 V0과 글자까지 같고 `phys1`은 V0과 같으며 12 · 13 줄은 띠 안(또는 사다리 뒤의 수가 볼 거리에).
4. V2b: 세 판의 두 단 수와 판당 수가 보고서에 있고 띠 안(또는 사다리 · BACKLOG 120d-2).
5. 골든 견줌 ① ② OK, 이벤트 골든 OK, 100일 · OLD14 골든 그대로.
6. P1 ㉠~㉣의 판정 줄(안 되는 것은 BACKLOG로 넘겨도 완료 — ㉠ · ㉢ 제외).
7. 정본 여덟 줄의 `length()`가 한도 안, 노트의 ferruccio · marzia 칸이 새 단을 품고, 놀라움 칸이 〔노트만 → 120d2〕.
8. 작업 0ⓒ의 손 표가 보고서에 있고, 까닭보다 먼저 7단을 만나는 손이 BACKLOG 120-1에 있다(없으면 "해당 없음").
9. BACKLOG 096e2-2 · 로드맵 185 · 315 · 354행이 120d2를 가리킨다.

## 위험

- **W1 되풀이 S0이 첫 7단 판인 손** — `widow_1`을 받지 않은 `knot.town_gown` 손은 187일차 뒤 `draper_gown`에서, `lastsheath_2`를 받지 않은 `knot.masterpiece` 손은 203일차 뒤 `usurer_exam`에서 까닭 없이 7단을 먼저 만난다. 두 판은 6단 손에게도 같은 글로 서서 고치지 않는다(096e2 2622의 꼴). 작업 0ⓒ가 세고 BACKLOG 120-1에 묶는다. `draper_gown` 쪽은 120d2의 사본이 `widow_1`을 받은 손에게만 덜어 준다 — 받지 않은 손은 그대로 남는다.
- **W2 같은 꼴 다른 송곳** — 앞당긴 셈은 넘김 `d0` · `d2`와 고리 자리가 같아 표지와 상태 글만 다르다. 일부러 꼴 대신 표지를 읽게 한 것이다(3147). 표지가 작아 갈리지 않으면 P1 ㉡ · 볼 거리 ①, 사다리가 아니라 BACKLOG 120d-3(2막 점검 123이 꼴을 바꿀지 고름).
- **W3 막는 법 글** — 가림 줄은 "막은 뒤 다른 줄로 옮겨 쳐라"인데 앞당긴 셈은 막은 줄에 머무는 손이 닿는다. 글은 `scripts/duel/duel_hud.gd`의 상수라 이 계획에서 고치지 않는다(`scripts/` 0줄). 빈틈 동안의 귀띔 "송곳 — 빈 줄: …"이 빈 줄을 바로 말하고, 코르넬리아 8단(첫 줄이 빔)도 같은 글로 섰다. 볼 거리 ①에서 헷갈림이 나오면 BACKLOG 120d-3에 묶는다.
- **W4 "이르다"의 덫** — 다 읽는 물음은 익힌 때에 답하는 손을 "이르다"로 막는다. 대가는 없지만(막힐 뿐) 창을 놓치면 마지막 채점까지 받아야 하고 빈틈은 0이다. 틀이 점선으로 0.6초 서고 예비 포즈가 0.2초 길어 보인다고 보지만(원칙 4), 봇의 해냄 수(`exam` · ㉯)가 떨어질 수 있다 — 띠 ③, 사다리 13 ②.
- **W5 드묾** — 두 새 길은 공격의 4.4% · 3.7%라 판당 수가 1 아래일 수 있다(096e3-2 · 120b-2 · 120c-2의 꼴). 무게는 그대로, BACKLOG 120d-2.
- **W6 바탕이 121 WIP 위** — V0을 다시 잰다(작업 0ⓓ). 이 계획의 커밋에 121 파일을 넣지 않는다.
- **W7 한마디의 인용** — `widow_1` · `lastsheath_2`의 옛 구절을 노트 · 다른 판 · 테스트가 이어받을 수 있다. 3154의 Grep이 걸리면 그 구절을 남기는 줄일 꼴.
- **W8 `phys1`의 단** — `last` → `6`으로 박는다. 다른 값이 나오면 `last`가 이미 6이 아니었다는 뜻이니 멈추고 보고.
- **W9 공용 겹침** — 공용 `main`이 12 · 13 · 표 파일을 고쳤으면 작업 0에서 멈춘다.
- **W10 120d2의 꼴이 서지 않을 수 있다** — `chain.widow.1`을 되풀이 사본의 문으로 쓰는 앞례가 없다(3150 ①). 서지 않아도 120d의 단 · 글은 그대로 서고(`widow_1` 한마디의 "셈도"는 놀라움 없이도 참 — 학생의 다짐), 120d2 planner가 갈래를 고른다.

## 규칙 갈래에 알릴 파일(작업 0ⓔ — HANDOFF의 알림 줄로)

- `data/opponents/opponent_12.tres` — `tier_7`(186일차): 뿌리 `d1_t7`에 길 둘 "앞당긴 셈"(`e0` · `e2` — `d0` · `d2`와 같은 칸, 가림 [0] · [2]로 처음 연 줄). 버릇 · 기본 공격 · 판정 칸 · 121의 스침 칸 0줄. 규칙 갈래가 12를 고치면 `tier_7`이 `tier_6`과 고유 하나만 다른 꼴(T427 ②)을 지킨다.
- `data/opponents/opponent_13.tres` — `tier_7`(202일차): 뿌리 `qa3_t7`에 길 둘 "다 읽는 물음"(`qr3a` · `qr3b` — 맞받을 길에 예비 1.6 · `meet_after` 0.6 · 빈틈 0 — 밀착의 창이 0.56이라 `close_tell_multiplier` · 내 찌르기 예비 · `close_windup_multiplier`를 바꾸면 한계 0.5에 걸릴 수 있다). `_check_meet`의 창 · 죽은 구간 규칙을 바꾸면 이 길도 본다.
- 의뢰 글: `data/commissions/chains/widow_1.tres` · `chains/lastsheath_2.tres`(한마디 셋씩) · `variants/taddeo_tent.tres` · `variants/anselmo_measure.tres`(첫 문단 한 문장 — 버릇 귀띔 문장은 그대로). 사연을 고친 판은 T349 · T572 · T601 · T609에 걸린다.
- 봇: `tests/verify.ps1` `phys1`의 단 `last` → `6`. 12 · 13을 `last`로 재는 걸음은 `tierclean` · `tierwrong` · `gown*` · `exam*`이고 수가 바뀐다.
- 테스트: `tests/story_tables.gd`(`LATE_TIERS` 두 줄) · `tests/twelfth_opponent_tests.gd` · `tests/thirteenth_opponent_tests.gd`(7단 표 · 상수 · 갈래 · 코어 단언) · C1b ⑦이 고친 파일. `scripts/` 0줄.
- 120d2 예고: `data/commissions/variants/draper_gown.tres`(R08f 파일)에 `excluded_flags`가 붙을 예정 — 규칙 갈래가 이 판을 고치면 HANDOFF 알림 줄로.

## 되돌리기

- 12 · 13: 상대 파일마다 sub_resource 넷과 `tiers`의 `tier_7`을 지우면 6단. 글 네 파일, 표 · 테스트 · `verify.ps1` 한 줄 — 모두 C1 · C2 커밋을 되돌리면 된다. 골든은 V0 사본.

## 대신 고른 것(보고서 4번의 알림)

- 3145 — 나눔: 놀라움을 120d2로(새 의뢰 · 되풀이 표 · 날 파일 아홉 · 꼬리 둘이 드는 몫이라 단 둘과 한 커밋 묶음에 넣지 않음). `-Full -Long` · `/clear`는 120d2 C3로.
- 3146 — 12의 궤적 ㉧ `widow_1` → 186일차(㉢ `leaflet_2`가 아닌 까닭: 문이 `chain.leaflet.1`이라 손이 갈리고, 뒤 판 `widow_1` 사연에 자리가 없고, R08f로 바꾼 판이다).
- 3147 — 12 7단의 꼴(넘김과 같은 칸, 송곳만 처음 연 줄 — 반격 자리의 첫 뒤집음).
- 3148 — 13 7단의 꼴(맞받을 길의 이른 구간을 두 배로 — 답하는 손의 때. 빈틈 0 받기 · 가림 · 빠지기 · 높이 규칙 바꿈은 고르지 않음).
- 3150 — 놀라움을 소식이 아니라 `draper_gown`의 한 갈래 사본(문 `chain.widow.1`)으로 — 소식이면 되풀이 판의 "셈을 미루오"와 어긋난다. **메인이 받지 않으면** 120d2를 소식 하나(그리고 `draper_gown`은 그대로)로 줄일 수 있으나, 그때는 이야기의 어긋남을 BACKLOG에 남긴다.

## 덧계획(범위 한 줄씩)

- **120d2**: 페루초의 놀라움 — `draper_gown`의 한 갈래 사본 `draper_gown_s1_paid`(문 `chain.widow.1`, 185일차부터, 같은 판 · 첫 문단이 놀라움과 7단 귀띔), `RECURRING_STEPS` 한 줄, 187일차 뒤 날 파일 · `tail_d2` · `tail_d5`, 표 · 골든(3150의 목록). 120d C3 뒤 새 planner. 문서 커밋 앞에 `-Full -Long`, 그 뒤 `/clear`(다음 121 — Codex WIP `docs/plans/121-part-strategy.md`와의 번호 겹침은 그 전에 메인이 정한다).
