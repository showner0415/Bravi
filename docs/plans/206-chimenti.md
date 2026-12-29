# 계획 206 — 새 상대 20 키멘티(돌려 보이기 — 아래서 돌아 오르는 칼은 다 보고 받아 머리를, 위에서 돌아 내리는 칼은 도는 동안 찔러 끊는다 · 단 다섯 · 버릇 "한 바퀴 더" · 색 · 연습 · 되풀이 판 하나 · 노트, 봇 판)

- 계획 번호: 206 · 버전 **v2.1** · 2026-12-29(v1 → v2: 1회차 검토 D1 · T1 · T2 · 권고 — 끝 절 "검토 대응". v2 → v2.1: 2회차 design APPROVE · tech REVISE 신규 T3 — 메인이 통과 조건대로 3292 T652 ③ · C0 "떨어지면"만 고침, 셋째 검토 없이 진행은 사용자 허락 2026-12-29)
- 개발 단계: 6단계(콘텐츠) 안의 메인 스토리 묶음(진행 중 ①, 3막 뼈대 — 로드맵 `docs/plans/124-act3-roadmap.md` v2.1 304행). 9장의 새 단계가 아니다. 그림 0 · 판정 · 뇌 코드 0줄이 목표. `scripts/`는 **뷰의 칸 하나**(C0 — `attack_data.gd` 칸 한 줄 · `opponent_motion.gd` `hold_of` 두 줄, 비면 지금과 한 글자도 다르지 않게 돈다 — 3284 "칼이 팔과 함께 돈다", 설계 결정). 메인이 대신 고르는 묶음이라 고름은 결정 번호 후보로 적는다.
- **작업 나무**: `C:\godot\bravi-story120d`(가지 `story-130`). 모든 경로는 이 나무 아래다. 세션 폴더 `C:\godot\bravi`는 **읽지도 고치지도 않는다**. 믿는 바탕은 205 끝의 `check.ps1 -Full -Long` OK(k1-8e097e8).
- **번호**: 결정 **3282~3294**(실행 중 고름은 3295부터), 테스트 **T650 · T651**(새 파일 `tests/twentieth_opponent_tests.gd`) · **T652**(칼 따름 칸 — `tests/swing_motion_tests.gd`, C0). 되풀이 판의 대본 채점 줄은 있는 T490에 든다. 작업 0 ②가 다시 Grep하고 겹치면 다음 빈 번호.
- **본보기**: `docs/plans/202-gemma.md` v2.2와 보고서 `docs/reports/202-gemma.md`, 데이터 `data/opponents/opponent_19.tres`, 테스트 `tests/nineteenth_opponent_tests.gd`. 이 계획이 "202 NNNN의 꼴"이라 적은 곳은 그 절을 그대로 따르고 다른 것만 적었다.

## 사용자 결정 필요

- 없음(막지 않음 — 메인이 대신 고름). 9장의 단계를 넘지 않고 범위를 넓히지 않는다.
- 알림(막지 않음) 아홉:
  - ① 고유 색은 노트의 "공작 청록"이 아니라 **짙은 공작 청록 `Color(0, 0.14, 0.12)`** — 밝은 청록 띠는 01 · 05 · 08 · 14 · 17과 초록 셋에 막혀 T114의 자리가 없다(3282 셈). 노트의 공작 청록은 옷의 한 색(닳은 금실 테)으로 206b에 남는다.
  - ② 빌린 몸은 **`lorenzo_art.tres`**(3289). 노트가 "로렌초와 실루엣으로 갈림"을 바라니 206b를 207 앞에 권한다.
  - ③ 되풀이 판의 의뢰인은 **이네스**, 조건은 **무장 해제 셋**(3288). 202가 이네스를 버린 까닭("오라버니의 일이라 모르는 칼잡이와 서기 어렵다")이 이 판에서는 거꾸로 까닭이 된다 — 떠돌이의 구경 판에 오라버니가 이름을 넣기 전에 그녀가 판을 잡는다.
  - ④ `NEW_FACES` 줄 · 되풀이 판의 문 자리는 첫 얼굴 판(13장 열쇠)을 짓는 **207로**(3293 — 202 3251과 같은 까닭).
  - ⑤ 노트의 S1은 〔판〕이 아니라 **〔비침〕**(3291 — 연습 화면이 1막에도 열려 있어 되풀이 판 사연이 조례 · 칙령을 말하지 않는다. 207이 13장 글로 〔판〕으로 올린다).
  - ⑥ "칼을 머리 위로 크게 돌린다"는 **머리 위를 넘는 돌림이 아니라 아래를 지나는 큰 돌림(반 바퀴 남짓, 한쪽 끝이 머리 위)**으로 짠다 — 지금의 포즈 섞기는 각을 곧게 섞어(360° 감기 없음) 머리 위를 넘는 돌림을 끝의 되감김 없이 못 그린다(3284).
  - ⑦ 도는 칼(맞받을 길)의 끝 빈틈은 0이 아니라 **0.55** — 202-4("쥐고만 막는 손이 벽 같다")의 대체 ①을 처음부터 쓴다(3283).
  - ⑧ 13장 열쇠(207)의 관중 앞에서는 T551의 위주 규칙(판만의 재주 둘 이상 · 기본 셋은 합쳐 하나까지)을 따르면 "받아넘김 · 머리 · 런지 셋 다"를 한 판의 박수로 쓸 수 없다. 이 계획은 재주 여섯(기본 셋 + 맞받음 · 버릇 · 부위)이 **모든 단에서 다 나오는 값**으로 세우고, 어느 셋을 쓸지는 207이 고른다(3290 띠 ⑤ · ⑥, "넘기는 것").
  - ⑨ **뷰 코드 두 파일**(C0): `AttackData`에 선택 칸 `hold_sword_follows_arm`(기본 거짓)을 더하고 `OpponentMotion.hold_of`가 그 칸이 참일 때만 칼을 팔과 같은 각만큼 돌린다 — 지금은 멈칫까지 팔만 돌고 칼날은 화면 각을 지켜 손목이 꺾인다(1회차 T1). 판정 · 뇌는 이 칸을 읽지 않고, 기존 열아홉의 화면 · 골든 · 테스트는 0 변화(C0의 `-Full` · feel 줄 견줌). 규칙 · 손맛 갈래에 알린다("알릴 파일").
- 손맛으로만 답할 수 있는 물음은 판 **S-L-7에 덧물음 ⑥**으로 얹는다(끝 절 — 막지 않음). 답에 따라 바뀌는 것은 3284의 `meet_after` · 도는 칼의 빈틈 · 다 보인 칼의 빈틈, 3282의 색, 3289의 빌린 몸뿐이다.

## 근거

- **로드맵** `docs/plans/124-act3-roadmap.md`: 136~147(3211 — 20은 떠돌이 끝 칼잡이, 칼의 방향 "구경꾼 앞의 칼 — 크게 보이는 예비(T551)", 첫 얼굴 13장 276일차~), 304(206 행 — 202의 꼴, 완료 기준 202와 같음: 봇 띠 30~180초 · T113 · 상대 테스트 PASS · 연습 화면에서 선다, 곁 206b), 305(207 — 13장 열쇠 관중 앞에서 × 20 · 의뢰인 모데스토 · `NEW_FACES` 20), 317(218 — 16장 tillblood: 다리 유효타만 + 시간 창 × 20), 125(19 · 20은 누구에게도 부림받지 않는다 — 20은 끝 판을 사는 사람), 172(19 · 20의 사다리는 제 계획이), 280(tail_f1~7 381~518 — 19 · 20 되풀이 판 꼬리 자리), 385(받기 전 상대: `pose_openings`를 건드리지 않고 BACKLOG "받을 때"에 적는다, 받기가 19 · 20 · 21을 다시 잰다).
- **노트**: `docs/style/act3-faces.md` `## chimenti`(53~80 — 40대 · 크고 호리호리 · 기름 바른 긴 머리 · 짧은 턱수염 · 닳은 술 달린 망토 · 줄무늬 소매 · 한 색 공작 청록(닳은 금실 테) · 허리의 작은 북과 북채 · 견줄 상대 로렌초(실루엣으로 갈림) · 피할 이웃 빈첸차 해초빛 · 람베르토 푸른 쇳빛 · 빌린 몸 후보 lorenzo / guglielmo · 과장 "칼을 머리 위로 크게 돌려 보인 뒤 듦" · 포즈 열쇠 · `arm_art` · 쓰는 파일은 "206이 채움"), `docs/story/characters.md` `^## chimenti`(780~794 — S1 "이 도시의 조례 소식을 듣고도 오지 않았다(끝 판이 남은 도시만 돈다). 〔노트만 → 206〕", 칼과 사연 〔노트만 → 206〕, "- 예정: 206", 나오는 판 "없음 — 206이 처음 세움"), `docs/story/characters-audit.md` 87(갈래 행) · 141(206 칸 2).
- **규칙**: `docs/rules/duel.md` 56(머리 지키기) · 58(방심과 런지) · 59(빈틈의 확률) · 63 · 65 · 67 · 69(맞받아 찌르기 — 길의 첫 타격이 가운데 중단 한 높이, 창 ≥0.5, 죽은 자리 없음, 회수 ≤0.55, 휩쓸기 · 뛰어들기 · 페인트 · 치고 빠지기 · 송곳 가림 · 올려 막기 · 큰 공격 · 표식과 함께 못 씀) · 110(고유 검술 목록), `docs/rules/commissions.md` 29(DISARM) · 37(PROVOKE) · 38(FLOURISH — 기본 열쇠 parry · head · lunge, 판만의 열쇠 meet · habit · feint · part · sweep · cover, T541 · T551 · T542).
- **코드에서 읽은 것**(읽기만): `scripts/duel/opponent_motion.gd`(예비: 앞 포즈 → `tell_pose`를 예비의 0.2 동안, 그다음 `hold_arm_deg`로 팔 각만 `ease_in_out`으로 hold_end까지 — 휘두름 = min(0.2 × 예비, 0.18 − 0.03) = 0.15라 1.8초 예비의 팔 돌림은 0.36 → 1.65초, 밀착 1.44초는 0.29 → 1.29초. 섞기는 곧은 `lerpf` — 360° 감기 없음. `unwrap_toward`는 꼴이 있는 휘두름 뒤에만), `scripts/duel/swing_motion.gd`(`kind_of` — 찌르기 · 베기 · 큰 공격), `scripts/duel/opponent_view.gd` 756~859(`style_of` · `_pose_for`), `scripts/ai/attack_data.gd` · `habit_data.gd`(칸 목록), `scripts/ai/opponent_brain.gd` 160~249(`resolve_strike` — 막힘이면 회수 그대로, 받아넘김이면 + `parried_recovery_bonus` 0.85, 큰 공격 뒤는 넓은 빈틈), `scripts/duel/duel_core.gd` 262~331(`head_open_at` — `head_big_only`면 큰 공격 뒤 0.9초만 머리), `data/weapons/rapier.tres`(찌르기 준비 0.2 · 베기 0.35 · 높이 배수 2.0 · 회수 0.3 · 패리 창 0.18 · 밀착 준비 배수 0.6).
- **테스트에서 읽은 것**: `tests/style_tests.gd` 326~620(T113 `_check_route` · `_check_habit` · 단의 한계 · 읽을 양, T114 색 문턱), `tests/flourish_tests.gd` 590~804(T551 · T552 — `_tier_can` · `R09I_RECIPES` · `filled.size()` 닫힌 목록), `tests/duel_stats.gd` 9~69 · 169~259(봇 토큰), `tests/nineteenth_opponent_tests.gd` 16~31(경로 상수 · 고유 색), `tests/verify.ps1` 37 · 388~391 · 421~425 · 526 · 527 · 552 · 556 · 688 · 689 · 703 · 705(봇 단계의 네 곳과 관중 판 단계), `tests/disarm_tests.gd` 976~1015(T530 — `T530_FILES` 스물), `tests/audio_tests.gd` 1347~1408(곡 목록 — 빈 칸 판은 목록 밖).
- **BACKLOG**(1385~1409): 202-1(받을 때 19의 줄), 202-2(받아넘기는 손이 자주 짐), 202-4(띠 ④ — 쥐고만 막는 손이 시간에 걸림, 3253으로 받아들임), 203-2(가까이 붙는 버릇이 벌), 203-6(장 계획의 Grep 낱말 — 207 몫), 204-4(모델 파일 이름 · 새 플래그를 `tests/` 전체에서 Grep), 205-4(감사 표의 계획 행 칸을 다 견줌).
- **202의 실제**(`docs/reports/202-gemma.md` 3절): 상대의 T424는 `판 0/4`꼴(변주는 세지 않음 — INFO, 실패 아님), Q의 팔 각을 자노비 실루엣과 겹쳐 152 → 180으로 고침(→ 이 계획의 눈 판정 (마)), 띠 ④ 떨어짐(3253 받아들임 → 3284의 0.55), 빌린 몸 둘째 후보가 색 섞임으로 떨어짐, 버릇의 고개 숙임은 무늬 찍기에 안 잡힘(→ 눈 판정 (바)는 상대 찍기 장으로), C1-B를 나눔.

## 목표와 범위

이 계획이 끝나면 다음이 확인된다.

1. **키멘티가 연습 화면에 선다** — `data/opponents/opponent_20.tres`(단 다섯 · 고유 검술 「돌려 보이기」 · 짙은 공작 청록 · 버릇 "한 바퀴 더" · 빌린 몸 `lorenzo_art.tres`), 연습 목록 스무째 줄, 막는 법에 버릇 줄이 남음(R6).
2. **읽는 법이 열아홉과 다르다** — 칼이 도는 **방향**이 갈래다(3283). 예비 첫 장의 칼 자리(아래 / 머리 위)와 칼의 꼴(D는 팔과 한 줄로 곧게 선 칼 — 기본 큰 베기의 머리 위에 눕힌 칼 `armUp`과 다름, D에는 맞받음 점선 틀이 첫 장부터)이 길을 다 말하고, 칼은 팔과 함께 돌며(C0의 칸) 도는 동안 바뀌지 않는다(페인트 없음).
3. **한계가 지켜진다** — T113(타격 사이 0.55 이상 · 4타 · 3.5초 · 단이 올라도 예비가 짧아지지 않음 · 모든 자리가 예비 첫 장에), T114(색), 맞받아 찌르기의 창 · 죽은 자리, (2,0) 피함(1971).
4. **봇 띠** — 읽는 손 40~120초 · 시간 초과 ≤10%(다섯 단), 쥐고만 막는 손이 읽는 손보다 늦음, 관중 앞에서의 여섯 재주가 모든 단에서 나옴(207의 열쇠 판 손셈 — 3290 ⑤ · ⑥), 무장 해제 되풀이 판이 해낼 수 있음.
5. **되풀이 판 하나**(일정 밖 · 연습 화면의 의뢰 목록) — `data/commissions/variants/ines_crowd.tres`(이네스 × 키멘티 · 무장 해제 셋 · 광장).
6. **노트 206 몫** — chimenti 칼과 사연 〔판〕 · S1 〔비침〕, 감사 표 87 · 141, `CHARACTER_KINDS` chimenti → `recurring_opponent`.
7. **테스트 517 ALL PASS**(T650 · T651 · T652 새로), 이벤트 골든 80줄, UI 214장, `-Full -Long` OK, `scripts/`는 C0의 두 파일뿐이고 기존 열아홉의 화면 · 골든 · 테스트 · feel 줄은 C0 앞뒤가 같다.

**범위 밖**: 일정(13장 열쇠 · 문 자리 · `NEW_FACES` · `SAVE_DAYS` — 207), 제 그림(206b), 16장의 판(218), 꼬리 판(222), `pose_openings`(받기 — 3294), 판정 · 뇌 코드.

## 설계 결정 (결정 3282~3294 — 메인이 대신 고름, 실행 줄은 3295부터)

### 3282 폭 · 이름 · 자리 · 색 · 몸

| 칸 | 값 | 까닭 |
|---|---|---|
| 파일 | `data/opponents/opponent_20.tres` | 순번 |
| `display_name` | "키멘티" | 노트 |
| 고유 검술 | 「돌려 보이기」 | 노트의 과장 "칼을 크게 돌려 보인 뒤 듦" — 구경꾼에게 보이는 칼 |
| 고유 색 | **짙은 공작 청록 `Color(0, 0.14, 0.12)`** | 아래 셈 |
| 대체 색 | 검자줏빛 `Color(0.18, 0, 0.2)` | 눈 판정 (나)가 떨어지면 |
| 몸 | `data/opponents/lorenzo_art.tres`(빌린 몸 — 3289) | 키 큰 검객 |
| 무기 | 레이피어(`data/weapons/rapier.tres`) | 1단계 무기 |
| 칼과 사연(`description`) | 글의 초안 ① | 노트 〔판〕 |

**색의 셈**(손으로 — 작업 0 ⑤가 T114의 도움 함수로 다시 잼, 거리는 RGB 거리): 노트의 공작 청록(가운데 밝기)은 01 (0.1,0.85,0.85) · 05 (0.5,0.95,1) · 08 (0.15,0.5,0.45) · 14 (0,0.28,0.34) · 17 (0,0.6,0.75)과 초록 셋 · 빈틈 파랑 사이에 끼어 0.25 문턱을 못 넘는다(202가 같은 띠를 버림). 어둡게 내린 (0, 0.14, 0.12)는 — 14와 0.261 · 18 (0.15,0.45,0)과 0.365 · 09 (0.34,0.30,0.24)와 0.394 · 13 (0.42,0.05,0.3)과 0.466 · 08 · 10과 0.51 · 17과 0.78, 상태 색 · 초록 · 기본 노랑과 0.35 넘음, 색상 0.476은 초록(0.38)과 0.096 · 빈틈 파랑(0.615)과 0.139 · 기본 노랑(0.074~0.144) 밖. 14와의 0.261이 문턱 바로 위라 R2. 어두운 구리(0.45,0.2,0)는 거리는 되나 색상이 기본 노랑 띠에 들어 704(둘째 표식 — 1단의 모든 길에 표식 · 페인트 · 치고 빠지기)를 부르는데 이 검술은 그럴 수 없어 버림.

### 3283 읽는 법이 다른 까닭

**한 줄**: 칼이 도는 방향이 갈래다 — **아래에서 돌아 머리 위로 오르는 칼(다 보인 칼)은 끝까지 보고 받아넘겨 머리를 치고, 위에서 돌아 아래로 내려 겨누는 칼(겨누는 칼)은 도는 동안 가운데를 찔러 끊는다.** 읽는 것은 막는 손의 꼴이 아니라 "언제 · 어디를 칠까"다.

| 상대 | 읽는 것 | 키멘티와 다른 것 |
|---|---|---|
| 19 젬마 | 같은 칸의 두 칼 — 쥐고 막을지 받아넘길지(막는 손의 꼴) | 키멘티는 막는 손이 아니라 **칠 때**를 고른다. 같은 칸 짝이 없다 |
| 15 자노비 | 헛친 뒤 다시 드는 칼(끝 보기) | 키멘티는 예비 동안 도는 칼이 읽을 거리. 다시 들기가 없다 |
| 16 디아만테 | 막힌 수를 센다(합 세기) | 수를 세지 않는다. 한 예비가 한 갈래 |
| 17 람베르토 | 자리 잡기(송곳 가림 · 치고 빠지기) | 가림 · 물러섬이 없다 |
| 18 빈첸차 | 간격과 밀치기(뱃전 밀기) | 간격은 평소대로. 밀치기 없음 |
| 13 마르치아 | 맞받아 찌르기(문답) — 창은 늘 가운데 찌르기 예비 | 겹침: 맞받음을 쓴다. 다름: 맞받을 칼과 **맞받으면 섣부른 칼이 한 예비 꼴(돌림)로 짝지어 나오고 방향으로만 갈린다**. 마르치아는 맞받을지 말지, 키멘티는 어느 쪽으로 도는지 |
| 01 바르톨로 · 머리 지키기 | 큰 공격 뒤 머리 | 다 보인 칼이 큰 공격이라 같은 규칙을 쓴다(새 규칙 아님) |

**손셈**(고유 검술 예비 하나에 "내가 넣는 공격 하나"의 어림 — 빈틈의 확률 p는 날의 배율을 곱해 3일차 뒤 0.64 안팎, 받아넘김 +0.25. 작업 0 ⑥이 opponent_19의 `opening_chance`로 다시 셈):

| 손 | 다 보인 칼 U(큰 공격 · 회수 1.4) | 겨누는 칼 D(맞받음 창 · 회수 0.55) | 예비 하나 어림(1단 U 4 : D 2) |
|---|---|---|---|
| 읽는 손(U 받아넘김 · D 맞받음) | 0.89 + 머리 0.9초 | 스침 확정 + 길 끊김(1.0) | ≈ 0.93 |
| 다 받아넘기는 손 | 0.89 | 받아넘김 → 회수 1.4 · 0.89, 이어 찌르기는 타마다 0.18초 맞춤 | ≈ 0.89 |
| 쥐고만 막는 손 | 0.64 | 0.64(0.55초 짧은 틈 — 찌르기 준비 0.2라 닿음) | ≈ 0.64 |
| 다 맞받는 손 | 섣부른 공격(돌림이 오르는 동안 찌름 — 맞음) | 1.0 | 벌 |

정직한 견줌: 다 받아넘기는 손이 읽는 손에 가깝다(0.89 : 0.93). 차는 위험에 있다 — 받아넘김은 이어 찌르기의 모든 타에서 0.18초를 맞춰야 하고, 맞받음은 길 전체를 한 번에 끊고 스침을 남긴다. 그래서 띠 ②는 쥐는 손과의 차로만 세우고 받아넘기는 손은 수를 적기만 한다(②b, 202-2와 같은 정직).

**반응 싸움이 아닌 까닭**: 갈래는 예비 첫 장에 다 보인다 — U는 칼이 아래(off쪽 낮게)에서, D는 머리 위에서 출발하고, 모든 타격 자리 고리가 첫 장에 선다(T113). **머리 위에서 출발하는 칼은 둘**이다 — D(일반 팔 · 칼이 팔과 한 줄로 곧게 섬 · 맞받음 점선 틀)와 모든 단의 기본 큰 베기(`armUp` 그림 — 칼을 머리 위에 눕혀 듦 · 팔 152 → 160 · 올려 막기 표시). 첫 0.36초 팔 각은 13° 차라 **칼의 꼴과 두 표시**가 가른다 — 눈 판정 (사) · T650 ④가 지키고, 떨어지면 3284 "D와 큰 베기가 안 갈릴 때". 돌림은 1.8초 예비의 0.36 → 1.65초에 걸쳐 한 방향으로만 가고(섞기가 곧아 되돌림이 없다), 맞받음 창(0.5 → 1.6초)이 돌림 시간과 거의 겹친다 — "도는 동안 찌른다"가 글 그대로 맞는다. 예비는 단이 올라도 1.8초(밀착 1.44초)다.

**버린 길**: ① 머리 위를 한 바퀴 넘는 돌림 — 섞기가 ±180을 넘는 날 값을 감지 않아 휘두름 · 돌아옴에서 반대로 되감기는 그림이 난다(3284). ② 돌림 도중 방향을 뒤집는 칼 — 페인트(R01). ③ 돌림 바퀴 수로 타 수를 알리기 — 세는 읽기는 디아만테. ④ 다 보인 칼에 올려 막기 — 쥐는 손이 다 섣부른이 되어 "끝까지 보고 받아라"가 "올려 막아라"로 바뀐다(마르치아 · 바르톨로와 겹침).

### 3284 검술의 꼴

**공통 칸**: 예비 1.8초(모든 단 · 모든 길), 타격 사이 걸음 0.8초, (2,0) 오른 위 타격 없음(1971). 방향 0 왼 · 1 가운데 · 2 오른, 높이 0 위 · 1 가운데 · 2 아래.

- **U 다 보인 칼**: `is_big` 참 · `needs_raised_guard` 거짓(쥔 막기로 받는다) · `meet_after` 0 · 회수 1.4 · 한 타. `tell_hint` "다 보고 받아라"(귀띔 상자 — 작업 0 ⑦이 다른 상대의 귀띔과 겹치지 않는지 Grep). 큰 공격 표시 "!!"는 있는 규칙대로.
- **D 겨누는 칼**: 첫 타 (1,[1]) 가운데 중단 한 높이 · `meet_after` 0.5 · 회수 **0.55**(맞받음의 상한 그대로 — 202-4 대체 ①을 처음부터) · 휩쓸기 · 뛰어들기 · 페인트 · 치고 빠지기 · 가림 · 올려 막기 · 표식 없음. 맞받음 창: 교전 1.8 − 0.2 − 0.5 = **1.10초**, 밀착 1.44 − 0.12 − 0.5 = **0.82초**(둘 다 ≥0.5). 죽은 자리: 0.5 ≤ 1.8 − (0.2 + 0.3) = 1.3 · 밀착 1.02. `tell_hint` 없음(맞받음 점선 틀이 예비 첫 장부터 선다).

**포즈**(팔 각: 0 늘어뜨림 · ±90 옆 · ±180 위 — opponent_19의 값으로 확인한 꼴. 숫자는 작업 0 ⑥이 opponent_19 · 01 · 03 · 15와 `lorenzo_art.tres`에서 다시 적는다):

손목 각 w = `sword_deg − arm_deg − lean_deg`(뷰가 칼 노드에 거는 지역 각 — `opponent_view.gd` 883). 칼이 팔과 한 줄이면 w ≈ 0.

| 길 | `tell_pose` 팔(칼 · w) | `hold_arm_deg`(따른 칼 · w) | 지나는 곳 | `strike_pose` 팔(칼 · w) | 돌림 |
|---|---|---|---|---|---|
| U | −60(칼 −45 · w +15 — 칼끝이 아래 off쪽) | +150(칼 165 · w +15 — 머리 위에 선 칼) | 0(아래) | 20.8(칼 35.8 · w +15 — 젬마 큰 공격의 팔 각, 칼은 팔의 줄) | 약 210° · 칼도 210° |
| D | +165(칼 165 · w 0 — 팔과 한 줄로 곧게 선 칼) | −45(칼 −45 · w 0 — 앞 아래로 겨눔) | 0(아래) | 찌르기 −50(칼 −180 · w −130 — 젬마 찌르기의 −180 꼴) | 약 210° · 칼도 210° |

- 돌림은 **아래를 지난다**(머리 위를 넘지 않는다). 팔 · 칼의 데이터 값은 모두 −180~180 안, |hold − strike|(팔) ≤ 180 · |따른 칼 − strike 칼| ≤ 180(U 129 · D 135) · 손목의 날 차 |w_strike − w_hold| ≤ 180(U 0 · D 130 — `wrist_short`가 거짓인 THRUST 꼴에서도 먼 길이 없다)이라 되감김이 없다. U의 끝(머리 위에 선 칼)이 "크게 돌려 보인 뒤 듦"을, D의 시작(머리 위)이 "돌려 내려 겨눔"을 맡는다.
- U의 strike 칼 각은 젬마 큰 공격의 −120을 쓰지 않는다 — 따른 칼 165에서 −120은 285°라 값 파일 없는 옛 곡선(`blend` — `SwingMotionData`가 없을 때)에서 먼 길로 돈다.
- 팔 그림은 **일반 팔**(`arm_art` 빈 칸 — 돌아가는 팔 한 장). `armUp` 같은 정지 장은 따로 그린 팔이라 −60으로 돌리면 든 팔 그림이 아래를 가리킨다 — U의 tell에 쓸 수 없다. 그래서 `SwingMotion.kind_of`(swing_motion.gd 13~18 — `armUp`일 때만 BIG)는 U를 **CUT**(왼 · 오른), 가운데 내려치기 `c_u1`을 **THRUST**로 잡는다(1회차 tech 확인 — R1은 확정). 받아들인다: 갈래의 차는 0.15초 휘두름의 몸 기울기 · 어깨 몇 px(`data/swing_motion.tres` — cut 4 · (0,6), thrust −3 · (0,−8), big 6 · (0,4))와 THRUST의 `wrist_short` 거짓뿐이고, 궤적의 굵기는 `is_big`이 정한다(`opponent_view.gd` 1287 — U는 굵은 궤적). 손목의 날 차가 0이라 `wrist_short`도 닿지 않는다. `c_u1`이 내려치기로 읽히는지는 눈 판정 (가).

**칼이 팔과 함께 돈다 — 뷰의 칸 하나(설계 결정 · 판정 아님, 1회차 T1 (다))**: 지금 `OpponentMotion.hold_of`(opponent_motion.gd 47~50)는 `tell_pose`를 베끼고 `arm_deg`만 `hold_arm_deg`로 바꾼다. 뷰는 `sword_deg`를 화면 각으로 그리므로(`_sword.rotation = sword − arm − lean`) 팔이 210° 도는 동안 칼날은 화면 각을 지켜 손목만 210° 꺾인다 — 칼이 팔과 함께 도는 그림이 이 상대의 전부(노트 "돌림이 곧 예비")라 데이터만으로는 서지 않는다.
- 칸: `AttackData`의 포즈 묶음, `hold_arm_deg`(attack_data.gd 26) 바로 뒤에 `@export var hold_sword_follows_arm := false`. 빔(거짓) = 옛 값 — `hold_of`가 한 글자도 다르지 않게 돈다. 기존 `.tres`는 기본값을 적지 않으니 바이트가 같고, 이벤트 골든의 `data_sha`(파일 바이트 — `event_digest.gd` 158~166)도 같다.
- 셈: `hold_of`에서 `arm_deg`를 덮기 전에 `if atk.hold_sword_follows_arm: pose.sword_deg += atk.hold_arm_deg - pose.arm_deg` — 손목 각을 tell 그대로 지킨다. 두 줄.
- 닿는 자리(Grep — `hold_of(`는 둘뿐): ① `OpponentMotion.tell_pose`의 start → hold 섞기(34행 — `lerpf`라 칼이 팔과 같은 비율 · 같은 방향으로 간다, 되감김 없음 — 360° 법이 필요 없다) ② `SwingMotion.swing_pose`(47행 — `wrist_hold`를 hold에서 셈하므로 u 0에서 칼 각 = 따른 칼, hold → 휘두름 이음이 튀지 않는다. 끝 u 1은 `strike_pose` 그대로라 칼끝 접촉점 · 타격 순간은 데이터 그대로). 궤적(`_tr_tip_at` 1170~1177)은 같은 `tell_pose` · `swing_pose`를 불러 그린 칼과 같은 길을 긋는다. 회수(`recover_pose`)는 `strike_pose`에서 시작해 이 칸이 닿지 않는다. `unwrap_toward` · `opponent_view.gd`는 고치지 않는다.
- 판정 · 뇌(`opponent_brain.gd` · `duel_core.gd` · `duel_bots.gd`)는 이 칸을 읽지 않는다 — C0 확인의 Grep. 쓰는 곳은 opponent_20의 고유 검술 뿌리(U · D)뿐 — 기본 · 큰 베기 · 버릇 · 사슬 걸음은 거짓(T650 ④).
- 버린 길: (가) 칼날은 한 각으로 두고 "손이 그리는 호"로 읽힘을 바꿈 — 칼이 얼굴 쪽으로 늘어지는 손목이 나와(U의 hold에서 w −195) 노트의 돌림이 아니다. 이 칸이 떨어지면 쓰는 대체는 (나).
- **대체 (나)(C0에서 되감김 · 튐이 보이거나 코드가 뷰 두세 자리를 넘으면, 또는 눈 판정 (가)가 떨어지면)**: 정지 포즈 둘 — U = 칼을 머리 위에 눕혀 든 장(`armUp`, hold 차 ≤15° — 그러면 `kind_of`가 U를 BIG으로 잡는다), D = 칼끝을 앞 아래로 늘어뜨린 장. 그러면 C0을 되돌리고(두 파일) 읽기는 "높이 든 칼 / 늘어뜨린 칼"이 되며, 3283의 한 줄 · 목표 2를 "칼이 도는 방향"에서 "든 칼의 높이"로 고치고, 자노비 · 젬마 Q와의 실루엣 견줌 (마) · 큰 베기와의 견줌 (사)를 다시 한다(U의 `armUp`이 큰 베기와 같은 그림이 되므로 (사)는 U로 옮겨 본다). 되돌리기 쉽다(포즈 칸 · 두 파일).

**D와 큰 베기가 안 갈릴 때(눈 판정 (사)가 떨어지면 — D1)**: ㄴ 실루엣은 같아도 점선 틀 · 올려 막기 표시로는 갈리면 → 3283 "반응 싸움이 아닌 까닭" · 목표 2의 문장을 "머리 위의 칼은 점선 틀로 가른다"로 고치고 판 S-L-7 ⑥ (가)에 "머리 위에서 내려오는 칼을 큰 베기와 헷갈렸는가"를 더한다(값은 그대로). ㄱ 표시로도 안 갈리면 → 갈래를 거울로: U = +60(칼 쪽 아래) → −150(off쪽 머리 위), D = −165(off쪽 머리 위 — 큰 베기 +152의 반대편, 43°) → +45(칼 쪽 앞 아래). 둘 다 아래를 지나고 |hold − strike| ≤ 180(U 170.8 · D 95), T650 ④의 부호를 뒤집는다. 포즈 칸만이라 되돌리기 쉽다. ㄱ 뒤 (가) · (마) · (사)를 다시 찍는다.

**길 표**(`c` = 키멘티):

| 단 | 길 id | 갈래 | 타격(방향,[높이]) | 무게 | 길이 |
|---|---|---|---|---|---|
| 1 | `c1_root` | U | (0,[0]) | 3 | 1.8 |
| 1 | `c_u2` | U | (2,[1]) | 1 | 1.8 |
| 1 | `c_d1` | D | (1,[1]) | 1 | 1.8 |
| 1 | `c_d10` | D | (1,[1]) → (0,[2]) | 1 | 2.6 |
| 2 · 3 | `c2_root` | U | (0,[0]) | 3 | 1.8 |
| 2 · 3 | `c_u2` · `c_d1` · `c_d10` | 위와 같음 | | 1 | |
| 2 · 3 | `c_u1` | U | (1,[0]) 내려치기 | 1 | 1.8 |
| 2 · 3 | `c_d12` | D | (1,[1]) → (2,[2]) | 1 | 2.6 |
| 2 · 3 | `c_d11` | D | (1,[1]) → (1,[2]) | 1 | 2.6 |
| 4 | `c4_root` | U | (0,[0,1]) 높이 뽑기 | 3 | 1.8 |
| 4 | `c4_u2` | U | (2,[1,2]) | 1 | 1.8 |
| 4 | `c_u1` · `c_d1` · `c_d11` | 위와 같음 | | 1 | |
| 4 | `c4_d10` | D | (1,[1]) → (0,[1,2]) | 1 | 2.6 |
| 4 | `c4_d12` | D | (1,[1]) → (2,[1,2]) | 1 | 2.6 |
| 5 | `c5_root` | U | (0,[0,1]) | 3 | 1.8 |
| 5 | `c4_u2` · `c_u1` · `c_d1` · `c_d11` | 위와 같음 | | 1 | |
| 5 | `c5_d102` | D | (1,[1]) → (0,[2]) → (2,[1]) | 1 | 3.4 |
| 5 | `c5_d120` | D | (1,[1]) → (2,[2]) → (0,[1]) | 1 | 3.4 |

**한계의 셈**: 가장 긴 길 3타 · 3.4초(≤4 · ≤3.5), 걸음 0.8 ≥ max(0.55, 0.2 + 0.18), 회수 1.4 · 0.55(0 또는 ≥0.55), 이음의 뿌리가 올려 막기 아님. 읽을 양(고유 검술만 — Σ 길(1 + Σ 타(1 + 높이 수))): 1단 14 → 2단 27 → 3단 27(기본이 바뀜 — 3286) → 4단 31 → 5단 33, 단마다 고유 검술과 기본 가운데 하나만 바뀐다. 같은 이름의 길은 예비가 짧아지지 않는다(다 1.8). U 비율(무게): 1단 4/6, 2단부터 5/9.

### 3285 단 다섯

| 단 | 날 | 바뀌는 것 | 쓰는 자리 |
|---|---|---|---|
| 1 | 276 | — | 13장 첫 얼굴(207) |
| 2 | 302 | 고유 검술(길 일곱) | |
| 3 | 328 | 기본(겹찌르기) | |
| 4 | 354 | 고유 검술(높이 뽑기) | 16장 열쇠(218) |
| 5 | 380 | 고유 검술(세 타) | 꼬리 tail_f(381~518) |

날의 꼴은 `opponent_19.tres`의 `tiers` 칸 꼴을 그대로 옮긴다. 연습 화면은 다섯 단을 다 연다(19와 같음).

### 3286 기본

`opponent_19.tres`의 기본(바르톨로 사본)과 큰 베기(`is_big` · 올려 막기 — 모든 단)를 그대로 옮기고, 3단에 겹찌르기를 더한다(202 3244의 꼴). `complacent_time` 20(방심 · 런지 — T541), `part_effects`는 opponent_19와 같은 자원(`head_big_only` — 작업 0 ⑥이 확인), `aim_table` 없음 — **다리를 막지 않는다**(218의 다리 유효타). `openings` 빈 칸(3226 · 3252 · 3294).

### 3287 버릇 "한 바퀴 더"

| 칸 | 값 |
|---|---|
| 트리거 | `GRAZED_PART` · 부위 `HEAD` · 수 2 · `reset_on_touched` 거짓 |
| 반응 | 두 타 (2,[2]) → (0,[0]) — 오른 아래에서 왼 위로. 큰 공격 아님(머리가 다시 열려 버릇이 맴돌지 않게) |
| 시간 | 예비 1.8 · 걸음 0.8 · 회수 1.2 |
| 색 | 기본 베기 색(opponent_19 버릇의 `pose_color` 꼴 — 작업 0 ⑥) |
| 포즈 | 칼을 오른 아래에 늘어뜨리고 고개를 쳐든다(팔 돌림 ≤60° — U · D의 큰 돌림과 몸으로 갈림, 눈 판정 (바)) |
| `tell_hint` | "한 바퀴 더" |
| `description` | "얼굴을 두 번 스치면 한 바퀴 더 돌린다 — 오른 아래에서 왼 위로 두 번, 막아라"(작업 0 ⑦이 막는 법 줄의 앞머리를 적는다) |
| T349 ④ 낱말 | `HINT_WORDS[20] = "한 바퀴"` |

**까닭**: 트리거 넷은 15~19가 다 쓴다. (트리거 · 부위 · 수)로는 겹치지 않는다 — 11 로산나 머리 1 · 17 람베르토 아무 곳 2와 다르다. 머리는 다 보인 칼 · 큰 베기 뒤 0.9초에만 열리니(`head_big_only`) **읽는 손만 버릇을 부른다**(BACKLOG 117-6 — 모르는 손은 못 부름). 얼굴을 건드리면 더 크게 돌리는 것은 구경꾼 앞의 허영(노트)과 맞고, 207의 관중 앞에서에서 머리 → 버릇의 이음이 된다. 반응 (2,[2]) → (0,[0])은 고유 검술 길의 어느 차례 부분열과도 같지 않다(`c5_d120`의 (2,[2]) → (0,[1])은 높이가 다름 — T650 ⑦).

### 3288 되풀이 판 — 이네스의 구경 판

| 칸 | 값 |
|---|---|
| 파일 | `data/commissions/variants/ines_crowd.tres`(작업 0 ②가 이름 Grep 0을 확인) |
| 의뢰인 | `sister_sword.tres`의 `client_name` 글자 그대로 · 그림 `ines.png` |
| 상대 · 무대 | `opponent_20.tres` · `piazza` |
| 조건 | `DisarmCondition` 셋 — 칸 값은 `sister_sword.tres`의 것 그대로(짧은 틈 10 · 25 · 스침 0 · `min_margin` 등) |
| 플래그 · 덧조건 · 덤 · 뜻 · 짝 · 문밖의 낌새 | 없음(일정 밖 — 문 자리는 207 · 222) |
| `duel_music` | 빈 칸(평소 곡 — T6173 목록 안 바뀜) |
| 보수 · 팁 · 평판 | `gambler_tent.tres`(무장 해제 셋)의 값 |
| 자세 칸 | `gambler_tent.tres`의 `opponent_posture_max` 7 · 회복 3을 옮긴다 — 같은 무장 해제 셋이라 시간의 꼴이 같고, 높은 자세 칸이 섣부른 유효타("피는 보지 말고요")를 줄인다. 봇 `chiines`가 잰다(띠 ⑦). 되돌리기 쉬움(칸) |

**까닭**: 되풀이 의뢰인 여섯 가운데 이네스만 새 상대(19~)의 되풀이 판이 없다. 그녀의 겉은 "칼 떨구기"(노트)이고, 오라버니(바르톨로)가 떠돌이의 구경 판에 이름을 넣으려 하는 것이 모르는 칼잡이 앞에 서는 까닭이 된다(202가 이네스를 버린 까닭을 뒤집음). 무장 해제는 읽기를 보여 준다 — U를 받아넘기면 회수 1.4 + 0.85의 넓은 빈틈에 칼 든 손(여유 ≥0.5), D는 맞받아 끊으면 스침만 남고(스침은 채점하지 않는다) 받아넘기면 짧은 틈 위험. 칙령 · 조례 · 판관 · 끝 판을 말하지 않는다(연습 화면이 1막에도 열림).

### 3289 빌린 몸 · 꾸러미

- `lorenzo_art.tres`(키 큰 검객 — 노트의 "크고 호리호리"). `tests/stage6_tests.gd` 13 `ART_PENDING`에 opponent_20. 우려: 로렌초도 3막에 선다(208) — 같은 얼굴 둘. 206b를 207 앞에 권한다. 눈 판정 (라)가 떨어지면 `guglielmo_art.tres`(그때 (나)를 다시).
- `docs/style/act3-faces.md` `## chimenti`의 "포즈 열쇠 · `arm_art` · 쓰는 파일" 줄을 채운다 — 쓰는 파일 `opponent_20.tres` · `ines_crowd.tres`(의뢰인 이네스 — 그림 있음), 포즈 열쇠는 3284 표의 U · D · 버릇, `arm_art`는 "일반 팔(돌림 — 칼이 팔과 한 줄로 따라 돈다, `hold_sword_follows_arm`)", 과장 줄에 "돌림은 아래를 지난다 — 머리 위를 넘지 않음(3284)".

### 3290 봇 판

`tests/verify.ps1` 다섯 자리(37 머리 설명 · 92 `-Stats` 목록 · 136 단계 → 스크립트 표 · 421~425 거름 줄 · 688 `$extra` — 1회차 tech가 짚은 줄)에 `gem*` 뒤로. `$extra`의 `chi*` 일곱은 다른 단계를 가리키지 않고 **인자를 다 적은 배열**로 둔다(`chicrowd` · `chiguild`도 526 · 556행의 인자를 펼쳐 적는다). 공통 인자 `-Opponent res://data/opponents/opponent_20.tres -Opening 3 -Nine -Tier 1,2,3,4,5 -Runs 40`.

| 단계 | 덧인자 | 거름 |
|---|---|---|
| `chi` | `-Guard read -Meet mid -Habits` | `stat\|habit\|meet` |
| `chihold` | `-Guard hold` | `stat\|habit` |
| `chiparry` | `-Guard parry -Jitter 0.15` | `stat\|habit` |
| `chiclumsy` | `-Guard read -Meet start -MeetJitter 0.25` | `stat\|habit\|meet` |
| `chicrowd` | 526행 `r09eballall`의 인자 + `-Opponent …opponent_20.tres -Tier 1,4 -Habits`(단과 몫은 공통을 덮음) | `stat\|score\|flourish\|habit` |
| `chiguild` | 556행 `r09iguildall`의 인자 + `-Opponent …opponent_20.tres -Tier 1,4`(`-Provoke mid`를 `bighead`로) | `stat\|score\|flourish\|habit\|meet` |
| `chiines` | `-Commission res://data/commissions/variants/ines_crowd.tres -Guard parry -Jitter 0.15 -Counter disarm -Finisher off -Meet mid -Tier 1,5` | `stat\|score` |

`-Guard read`가 맞받음과 함께 쓸 수 있는지, `-Counter disarm`과 `-Meet mid`가 같이 서는지는 작업 0 ⑧이 `duel_stats.gd` 169~259 · `duel_bots.gd`에서 확인한다(안 되면 그 덧인자를 빼고 표를 고친다 — 메인).

**띠**:

| # | 띠 | 기준 |
|---|---|---|
| ① | `chi` 평균 | 다섯 단 다 40~120초, 시간 초과 ≤10% |
| ② | `chihold` 평균 | 1단 · 5단에서 `chi` × 1.15 이상 |
| ②b | `chiparry` · `chiclumsy` | 수만 적는다(진 판 · 평균 · 내가 맞은 수) — 3283 정직. **걸림줄**: 1 · 5단 어느 하나에서 `chiparry` 평균이 `chi` 평균보다 짧으면(다 받아넘기는 손이 읽는 손보다 빠름) 보고서와 BACKLOG 206-6에 따로 적고 판 S-L-7 ⑥ (나)를 먼저 묻는다 — 사다리는 타지 않는다 |
| ③ | 버릇 | `chicrowd` 1 · 4단 `habit` ≥0.3/판. 버릇은 머리를 치는 `chicrowd`에서만 불린다 — `chi` · `chihold`의 `habit`은 0이 맞다(1회차 tech 확인 — 적기만) |
| ④ | 시간 초과 | `chihold` · `chiparry` ≤25% |
| ⑤ | `chicrowd` | 1 · 4단 100점 ≥30/60, parry · head · lunge 각 ≥0.5/판 |
| ⑥ | `chiguild` | 1 · 4단 100점 ≥30/60, meet ≥0.5/판 |
| ⑦ | `chiines` | 1 · 5단 해냄(100점) ≥50%, 평균 30~180초 |

**사다리**(차례대로, 떨어진 띠에 맞는 걸음만, 걸음마다 바뀐 단계만 다시):
1. ② 떨어짐 → D 회수 0.55 → 0(맞받음 조건 안 · T113 "0 또는 ≥0.55").
2. ① 길거나 ④ 떨어짐 → U 회수 1.4 → 1.6, 뿌리 무게 3 → 4.
3. ① 짧음 → U 회수 1.4 → 1.2.
4. ⑥ 떨어짐 → `meet_after` 0.5 → 0.4(죽은 자리 · 창 다시 셈 — 교전 1.2 · 밀착 0.92).
5. ⑤의 head 떨어짐 → 뿌리 무게 3 → 4(2와 같은 칸이면 한 번만).
6. ⑦ 떨어짐 → 이 판만 무장 해제 셋 → 둘(T530 · T490 기대 함께).
- 멈춤: 같은 띠가 두 걸음 뒤에도 떨어지면 멈추고 메인이 고른다. ④만 남으면 202 3253처럼 수를 적고 받아들인다(BACKLOG 206-2).
- 걸음마다 구현자가 `opponent_20.tres`의 그 칸과 T650 · T651의 기대 값을 같이 바꾼다.

### 3291 노트

- `docs/story/characters.md` `^## chimenti`: 이름 줄의 "(opponent_20 — 206이 세움)" → "(opponent_20)", "- 예정: 206" 줄 지움, **칼과 사연** 〔노트만 → 206〕 → 〔판〕(`opponent_20.tres` `description` · 연습 화면), **S1** 〔노트만 → 206〕 → 〔비침〕(`ines_crowd` 둘째 문단 "판이 큰 도시만 돈다던 사람" — 조례는 말하지 않음, 〔판〕은 207의 13장 글), 나오는 판 "없음 — 206이 처음 세움" → "`variants/ines_crowd`(일정 밖 · 연습)". `^## ines` 나오는 판에 `ines_crowd` 한 줄.
- `docs/story/characters-audit.md` 87: 86행(gemma)의 꼴로 "예정 → 상대 20(`opponent_20` · 되풀이 상대 `recurring_opponent` — 206 끝, 되풀이 판 `ines_crowd` 일정 밖)" · 고칠 계획 "**206 끝**(연습 화면 — 칼과 사연 〔판〕 · S1 〔비침〕) · 207". 141: "206 **끝**(날짜, 결정 3282~3294) | 2 → 0 | **끝** — chimenti 칼과 사연 〔판〕 · S1 〔비침〕(S1 〔판〕은 207이 덤으로 — 202 · 203의 꼴)". 142(207 행)의 수는 바꾸지 않는다(203의 덤 꼴).
- `tests/story_tables.gd` 152 `"chimenti": "planned"` → `"recurring_opponent"`, 141 주석에 "206: chimenti는 recurring_opponent(결정 3291)".
- 깨지지 않는 꼴: T422~T425 · T483(202 3249와 같음). T424의 chimenti `판 0/4`는 INFO(202 보고 3절).

### 3292 테스트 · 닫힌 목록 · 커밋

새 파일 `tests/twentieth_opponent_tests.gd`(`nineteenth_opponent_tests.gd`의 꼴 — 경로 상수 · `_ten._limit_errors`로 T113), `run_tests.gd` 65 뒤 한 줄, `impact.psd1` 97 `TestChunks`에 `'twentieth_opponent_tests'` · 90 뒤 `opponent_20 = @{ Art = 'lorenzo'; Ui = @() }`(C1-A — 그 장은 아직 없어 `run_ui_shots.ps1` 146 `no shot matched -Filter`로 FAIL하므로), C2 ②가 `Ui = @('select-chimenti')`로 바꾼다.

- **T650 키멘티 데이터**: ① 읽힘 · 이름 · 단 다섯과 날 276 · 302 · 328 · 354 · 380 ② T113(`_ten._limit_errors`) · 단마다 하나만 바뀜 · 읽을 양 14 · 27 · 27 · 31 · 33(기본 몫은 INFO) ③ T114 거리 · 색상(INFO에 가까운 셋) — 견줄 상대는 01~**19**(본 `nineteenth_opponent_tests.gd` 337~347의 목록에 19를 더해 적는다) ④ 돌림: 고유 검술 뿌리마다 |tell 팔 − hold 팔| ≥150, U hold ≥140, D tell ≥150, 데이터의 팔 · 칼 날 값 −180~180, |hold 팔 − strike 팔| ≤180 · 고유 검술의 길(뿌리와 변주 — U · D 모두)은 `hold_sword_follows_arm` 참, 그 밖(기본 · 큰 베기 · 겹찌르기 · 버릇 반응 · 사슬의 둘째 타 뒤 걸음)은 거짓 · 손목 각(3284 포즈 표의 w): tell의 |wrap(w)| ≤30(칼이 팔과 한 줄), `OpponentMotion.hold_of`의 w = tell의 w(±0.5 — 따름이 섰다), |w_strike − w_hold|(날 차, wrap 없이) ≤180, |`hold_of` 칼 − strike 칼| ≤180 · **D1**: D 뿌리 tell의 `arm_art`가 그 단 기본 큰 베기 tell의 `arm_art`(`armUp`)와 다르고, `data/opponents/lorenzo_art.tres`의 `arm_arts`에 `armUp`이 있다(없으면 큰 베기가 일반 팔로 떨어져 D와 같은 꼴), 두 tell의 팔 각 차는 INFO ⑤ U: `is_big` · 올려 막기 아님 · `meet_after` 0 · 회수 ≥1.2 / D: 첫 타 (1,[1]) 한 높이 · `meet_after` > 0 · 회수 ≤0.55 · 교전 · 밀착 창 ≥0.5 · 죽은 자리 없음 ⑥ 어느 타도 (2,0) 아님 ⑦ 버릇: 칸 값 · (트리거, 부위, 수)가 01~19 모두와 다름 · 반응이 고유 검술 길의 차례 부분열 아님 · `tell_hint` ⑧ `part_effects`가 opponent_19와 같음 · 다리 막음 없음 · `complacent_time` > 0 · 모든 단에 `is_big`(T541 전제) · 모든 단에서 여섯 재주(parry · head · lunge · meet · habit · part)가 서는 칸(T551 `_tier_can`의 조건을 옮김) ⑨ `openings` 빈 칸 ⑩ `ines_crowd`: 칸 값(3288) · 사연 ≤280자 · 문단 둘 · 첫 문단에 "한 바퀴" · 숫자 없음 · "칙령" "조례" "판관" "끝 판" 없음 · 한마디 ≤56자 · 일정 파일이 가리키지 않음 · `DisarmCondition` 값이 `sister_sword`와 같음.
- **T651 키멘티의 판**(DuelCore 장면 — 202 T485 ②의 꼴): (가) U를 쥐고 막음 → 회수 1.4 · 머리 0.9초 열림 (나) U 받아넘김 → 넓은 빈틈 (다) U 예비 중 찌름 → 섣부른 (라) D 창 안 찌름 → 맞받음(스침 + 길 끊김 — 둘째 타 없음) (마) D 창 앞 찌름 → 해 없는 막힘 (바) D 쥐고 막음 → 회수 0.55 틈에 찌르기가 닿음 (사) 머리 스침 둘 → 다음 예비가 버릇 (2,[2]) → (0,[0]) (아) 밀착 D 창 ≥0.5 (자) `ines_crowd`: U 받아넘김 뒤 칼 든 손 → 무장 해제 하나. 어김 ③: 사본을 바꿔 떨어져야 함 — D 첫 타 (0,[1]) · U에 `meet_after` · 버릇 부위를 아무 곳으로(17과 같아짐) · hold 날 값 200 · D 뿌리 tell에 `armUp`(D1 단언) · U 뿌리의 `hold_sword_follows_arm` 거짓(손목 단언).
- **T652 칼 따름 칸**(`tests/swing_motion_tests.gd` — 그 파일의 등록 꼴, C0): ① 빔 = 옛 값 — 01~19와 `Select.load_spare_attacks()`의 모든 공격(뿌리 · 변주 · 사슬 걸음 · 버릇 반응 · 모든 단)에서 칸이 거짓이고 `hold_of(atk)`의 칼 · 팔 · 고개 · 기울기 · 어깨가 `tell_pose`의 것(팔만 `hold_arm_deg`)과 같다 ② 참 — 만든 공격(tell 팔 −60 · 칼 −45 · hold 150 · strike 팔 20.8 · 칼 35.8 · 방향 왼)에서 `hold_of` 칼 165, `tell_pose`를 tell_in ~ hold_end 사이 스무 점에서 뽑아 손목 각이 ±0.5 안 한 값 · 팔 각이 한 방향으로만 감 ③ 이음 — 같은 공격을 `swing_motion.tres`의 cut · thrust · big 꼴과 null(옛 곡선) 넷으로: hold_end 앞뒤 0.001의 칼 각 차 ≤2°, 휘두름 구간의 모든 걸음(1/60초)에서 손목 각 w(= 칼 − 팔 − 기울기)가 w_hold와 w_strike 사이 ±0.5(만든 공격은 둘 다 15), 끝(진행 1)이 `strike_pose` 칼 ±0.5, null 꼴에서 칼 각이 한 방향으로만 감. **칼의 화면 각에는 걸음 한계를 두지 않는다**(T3 — 찌르기 꼴은 원래 한 걸음에 약 140°, 베기 · 큰 공격도 55~65° 움직인다) ④ 칸을 거짓으로 돌린 사본은 ①과 같은 값(옛 곡선) — 어김: 칸 참인데 손목이 꺾이면 FAIL.
- **닫힌 목록**(작업 0 ①이 Grep으로 더 찾는다 — 줄 번호는 이 계획이 연 곳만):

| 파일 · 자리 | 고침 | 커밋 |
|---|---|---|
| `scripts/ai/attack_data.gd` 26 뒤 · `scripts/duel/opponent_motion.gd` 47~50 | 칸 `hold_sword_follows_arm` 한 줄(+ 까닭 주석 한 줄) · `hold_of` 두 줄(3284) | C0 |
| `tests/swing_motion_tests.gd` | T652 | C0 |
| `tests/pattern_shots.gd` 18 둘레 · 49~59 · `tests/run_pattern_shots.ps1` 20~28 · 62 | `--progress=<a,b,…>` / `-Progress` — 비면 지금 그대로(`PROGRESS` 0.35 · 장 이름 그대로), 주면 모드 없는 장(길 · `-raise-engage`)을 그 진행마다 한 장씩, 이름 끝 `-q<백분율>`. 모드 장(-early · -hit · -open)은 그대로 | C0 |
| `tests/pattern_cell_tests.gd` 504~509 | 19 → 20, `trials[19]`이 `CHIMENTI_PATH`, 주석 "스무째 키멘티 — 계획 206" | C1-A |
| `tests/stage6_tests.gd` 13 | `ART_PENDING` + `opponent_20.tres` | C1-A |
| `tests/event_digest.gd` 30 · `tests/golden/event_digest.txt` | 목록 + opponent_20, 골든 +4줄(C2) | C1-A · C2 |
| `tests/habit_tests.gd` 595 · 622 | `HINT_WORDS` 20 "한 바퀴" · `range(1, 20)` → `range(1, 21)` | C1-A |
| `tests/story_tables.gd` 141 · 152 | 3291 | C1-B |
| `tests/feel_shots.gd` 1000 · `tests/swing_motion_tests.gd` 492 | 고칠 것 없음 — `range(1, 21)`은 상대 목록이 아니다(feel_shots는 궤적의 스무 점 — 1회차 tech 확인) | — |
| `tests/counter_art_tests.gd`(`PORTRAITS`) | `"ines_crowd.tres": "ines.png"` | C1-B |
| `tests/second_opponent_tests.gd` 194 둘레 | opponent_20 갈래를 **새로 더하고** `ines_crowd.tres`를 그 갈래에 | C1-B |
| `tests/stage_tests.gd` 42 | `"ines_crowd.tres": "piazza.tres"` | C1-B |
| `tests/disarm_tests.gd` 978 | `T530_FILES` 20 → 21 | C1-B |
| `tests/score_script_tests.gd` 19 · 174~176(젬마 줄의 자리 꼴) · 798~799(`gambler_tent` 두 줄) 뒤 | `gambler_tent` 두 줄의 꼴로 `ines_crowd` 해냄 · 실수(자세 칸 7 · 회복 3 — 3288), `ROW_COUNT` 456 → 458 | C1-B |
| `tests/provoke_tests.gd` 333 · `tests/sequence_tests.gd` 194 · `tests/timed_tests.gd` 240 | 의뢰 트리 279 → 280 | C1-B |
| `tests/ui_shots.gd` 193 · 839~862 · `tests/run_ui_shots.ps1` 33 · 105 | `select-chimenti`(`_select_gemma`의 꼴) · `$count` 213 → 214 · 주석 한 줄 | C2 |
| `tests/impact.psd1` `opponent_20` 줄 | `Ui = @()` → `Ui = @('select-chimenti')`(T2) | C2 |
| `tests/verify.ps1` 37 · 92 · 136 · 421~425 · 688 | 3290 단계 일곱(`$extra`는 인자를 다 적은 배열) | C2 |

  바뀌지 않음(Grep으로 확인만): `tests/chapter_tests.gd` 2063~2079 `NEW_FACES`(207), `tests/story_tables.gd` 217 첫 얼굴 표(203이 19를 넣음 — 20은 207), `tests/flourish_tests.gd` `R09I_RECIPES` · `filled.size()`(새 관중 판 없음), `tests/audio_tests.gd` 곡 목록(빈 칸), `tests/disarm_tests.gd` T337 ②(`sister_sword`를 가리키지 않음), `tests/nineteenth_opponent_tests.gd` 347 둘레의 견줌 목록(작업 0 ①이 20을 더해야 하는지 읽음).

**기대 수**(205 끝 → 206 끝): 테스트 514 → **517**(C0 515 · C1-A 517) · 상대 19 → **20** · 의뢰 트리 279 → **280** · `ROW_COUNT` 456 → **458** · UI 213 → **214** · 이벤트 골든 76 → **80** · `T530_FILES` 20 → **21**. 그대로: 장 12 · `ONE_OFFS` 54 · `load_steps` 463 · `NEW_FACES` 9 · `SAVE_DAYS` 27 · 노트 머리 56 · 져 주기 판 12 · `storygold*` SAME · `storylong` 그대로(일정에 새지 않음).

### 3293 일정 · `NEW_FACES` · 문 자리 → 207

202 3251과 같은 까닭(첫 얼굴 판이 그 장의 글과 함께 선다). 206은 일정 · `day_schedule` · 장 · 꼬리를 건드리지 않는다.

### 3294 받기 전

`pose_openings`를 쓰지 않고 `openings`는 빈 칸(3226 · 3252). BACKLOG 206-1 "받을 때 20의 줄"(받기가 19 · 20 · 21을 다시 잼 — 로드맵 385).

## 글의 초안

① **칼과 사연**(`description`, 연습 화면): "광장마다 판을 벌이는 떠돌이. 칼을 크게 돌려 보인 뒤에야 든다 — 아래서 돌아 머리 위에 서면 내려치고, 위에서 돌아 내려오면 찌른다. 구경꾼이 없으면 칼을 뽑지 않는다는 말이 있다." (작업 0 ⑦이 다른 상대의 `description` 길이 상한을 확인)

② **`ines_crowd` 사연**(두 문단 · 280자 안 — T650 ⑩이 셈):
- 첫 문단: "떠돌이 칼잡이 키멘티가 광장에 구경 판을 벌였어요. 칼이 아래서 돌아 머리 위에 서면 내려치고, 위에서 돌아 내려오면 찔러요. 내려오는 동안 가운데를 찌르면 끊긴대요. 얼굴을 두 번 스치면 한 바퀴 더 돌린대요."
- 둘째 문단: "판이 큰 도시만 돈다던 사람이 우리 광장에 선 건 오라버니 이름을 판에 올리려서예요. 그 전에 제가 잡았어요. 받아넘긴 바로 뒤 칼 든 손을 쳐서 칼만 세 번 떨궈 주세요. 오라버니도 칼을 세 번 놓친 사람 판엔 이름을 안 걸 거예요. 피는 보지 말고요."
- 손셈(공백 · 문장부호 포함): 첫 문단 118 · 둘째 142 · 문단 사이 2 = **262**(≤280). 칼을 떨구는 까닭(셋 놓친 판엔 이름을 안 건다)이 둘째 문단의 반 줄 — 1회차 design 권고.
- 조건이 사연에 다 있다(5297): 무장 해제(칼만 떨궈) · 셋(세 번) · 받아넘김 뒤 칼 든 손 · 피 없음(유효타 감점). 버릇 귀띔은 첫 문단.

③ **한마디**(≤56자): "오라버니가 이름 적기 전에요. 칼만, 피는 안 돼요."

④ 버릇 `description` · `tell_hint`는 3287, U의 `tell_hint` "다 보고 받아라"는 3284.

글은 design 검토가 이네스 노트(`^## ines`)와 견준다 — 오라버니를 아끼는 누이라는 겉과 어긋나면 둘째 문단만 고친다.

## 작업 목록

- **확인 한 줄**(메인이 전경으로, 작업 나무 `C:\godot\bravi-story120d`에서): `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn story206 -Budget 450`(봇은 끝에 `-Bots <이름,…>`, 끝 커밋 앞은 `-Full -Long`). `PARTIAL`이면 같은 명령을 다시.
- **찍기**(verifier — 메인이 `wait_turn.ps1 -Name story206 -MaxWaitSec 0`을 백그라운드로 건 뒤, 끝나면 `-Release`): `tests\run_pattern_shots.ps1 -Only opponent_20 -Tier 1 -Progress 0.2,0.28,0.35,0.5,0.72,0.9 -Shots <S1>` · `-Tier 4` · `-Tier 5`(한 번에 하나 — 진행 0.2 = 0.36초 예비 첫 장 · 0.28 = 0.5초 맞받음 창이 열리는 때 · 0.35 = 옛 장 · 0.5 · 0.72 돌림 가운데 · 0.9 멈칫 끝 0.917 앞. `-Progress`는 C0이 연다. 큰 베기는 `-raise-engage` 장), 견줌 장 `-Only opponent_15 -Tier 1` · `-Only opponent_19 -Tier 1` · `-Only opponent_14 -Tier 1`(장 하나씩). 눈 판정은 새 `sonnet`이 경로와 볼 것을 받아 판정 줄만 낸다.

### 작업 0 — 읽기만(메인 또는 `sonnet`, 고침 0 — 결과는 스크래치패드의 표 하나)

| # | 할 일 | 완료 확인 |
|---|---|---|
| ① | `tests/` 전체 Grep: `opponent_19` · `nineteenth` · `milliner_sleeve` · `gemma` · `GEMMA`(17파일 — `chapter_tests` · `counter_art_tests` · `event_digest.gd` · `golden/event_digest.txt` · `golden/story_walk_500.txt` · `impact.psd1` · `nineteenth_opponent_tests` · `pattern_cell_tests` · `run_tests` · `run_ui_shots.ps1` · `score_script_tests` · `second_opponent_tests` · `stage6_tests` · `stage_tests` · `story_tables` · `ui_shots` · `verify.ps1`)와 `sister_sword` · `gambler_tent` · `ines.png`(이네스 판의 목록). 3292 닫힌 목록 표에 없는 자리가 나오면 표에 더한다. `feel_shots.gd` 995~1005 · `swing_motion_tests.gd` 488~498 · `nineteenth_opponent_tests.gd` 340~350 · `chain_tests.gd` 755~770(같은 `client_name`의 견줌)을 읽어 20 · `ines_crowd`에 바라는 것을 적는다. BACKLOG 204-4 · 205-4의 꼴 | 표에 파일 · 줄 · 고침 · 커밋이 다 섬 |
| ② | 새 이름 Grep 0: `opponent_20` · `twentieth` · `CHIMENTI` · `ines_crowd` · `select-chimenti` · `돌려 보이기` · `한 바퀴 더` · `다 보고 받아라` · verify.ps1의 `'chi` 단계(`chimenti`는 `story_tables.gd` 139 · 152만). 결정 3282~3294 · `T650` · `T651`이 비었는지(`docs/DECISIONS.md` · `tests/`) | 0 또는 다음 빈 번호 |
| ③ | 바탕 수: 무늬 찍기 수, `INFO T424`의 줄, UI 213 | 표에 |
| ④ | UI에서 바뀔 이름: 연습 화면의 상대 목록 · 의뢰 목록을 찍는 장(스무째 줄 · `ines_crowd` 한 줄이 더 선다)과 `select-chimenti` | 이름 목록 — 그 밖 DIFF는 0이어야 함 |
| ⑤ | 색: T114의 도움 함수(`style_tests.gd` 326~620)로 3282 두 후보의 거리 · 색상 차를 다시 셈 | 3282 셈과 같거나, 다르면 메인이 고름 |
| ⑥ | 값 옮기기: `opponent_19.tres`의 기본 자원 · 큰 베기 · `tiers` 꼴 · `part_effects`(`head_big_only` 확인) · `complacent_time` · `opening_chance` · 버릇 `pose_color`, `opponent_19` · `01` · `03` · `15`의 팔 각(3284 표의 −60 · 150 · 165 · −45 · 20.8 · −50 확인), `lorenzo_art.tres`의 `arm_art` 열쇠(`armUp` · `armThrust` · `armAim` — 1회차에 Grep으로 본 셋), opponent_19 큰 베기의 tell · hold(152 `armUp` → 160)와 `tell_in`, 3284 포즈 표의 칼 각 · 손목 각을 그 규칙(tell |w| ≤30 · 날 차 ≤180 · 따른 칼과 strike 칼 ≤180)으로 확정. `kind_of`는 U = CUT · `c_u1` = THRUST로 이미 확인됨 | 3284 포즈 표의 값이 확정 — 다르면 메인이 고름(R1) |
| ⑦ | 글: `tell_hint` · `description`의 길이 상한과 겹침, 막는 법 줄의 어림(다섯 단마다 — U · D · 큰 베기 · 겹찌르기 · 버릇)과 버릇 줄의 앞머리 | 줄 수와 버릇 줄이 그 단에 남는지 — 줄 수는 `help_text`가 스스로 줄이니 R6은 "버릇 줄이 빠지는가"만 |
| ⑧ | 봇 토큰: `-Guard read`와 `-Meet mid`, `-Counter disarm`과 `-Meet mid`가 함께 서는지(`duel_stats.gd` 169~259 · `duel_bots.gd`) | 3290 표 확정 |
| ⑨ | 202 3246이 `milliner_sleeve`를 연습 화면의 의뢰 목록에 세운 길(그 절을 읽어 옮김) | `ines_crowd`가 같은 길 |
| ⑩ | feel 줄 바탕(verifier — 차례 `story206`, C0 앞 트리): `tests\run_feel_shots.ps1 -Group G`(헤드리스 — PNG 없이 줄만)의 `feel,` 줄을 스크래치패드 UTF-8 파일로. `hold_sword_follows_arm`의 Grep 0도 | 줄 수 · 파일 경로를 적음(C0 확인이 견줌) |

### C0 — 칼이 팔과 함께 도는 칸(구현자 A, `sonnet` — 3284 "칼이 팔과 함께 돈다")

| # | 대상 | 할 일 |
|---|---|---|
| ① | `scripts/ai/attack_data.gd` 26 뒤 | `@export var hold_sword_follows_arm := false` + 까닭 주석 한 줄("참이면 멈칫까지 칼이 팔과 같은 각만큼 돈다(손목 각을 지킴) — 거짓이면 옛 꼴. 결정 3284") |
| ② | `scripts/duel/opponent_motion.gd` `hold_of`(47~50) | `arm_deg`를 덮기 전에 `if atk.hold_sword_follows_arm: pose.sword_deg += atk.hold_arm_deg - pose.arm_deg`. 다른 함수 · `swing_motion.gd` · `opponent_view.gd`는 손대지 않는다 |
| ③ | `tests/swing_motion_tests.gd` | T652(3292) |
| ④ | `tests/pattern_shots.gd` · `tests/run_pattern_shots.ps1` | `--progress` / `-Progress`(3292 닫힌 목록의 줄) |

- **확인**: check 한 줄 → `CHECK: OK`. `scripts/ai/*`가 impact의 `Full`이라 전부 돈다(`PARTIAL`이면 다시). 기대: 테스트 514 → **515** ALL PASS, `storygold*` · event digest · smoke · counter · opponent · pattern · ui **213** 모두 same(기존 열아홉의 화면 0 변화). verifier(차례 `story206`): 작업 0 ⑩의 명령을 다시 → `feel,` 줄이 바탕 파일과 글자까지 같음. Grep: `hold_sword_follows_arm`은 `attack_data.gd` · `opponent_motion.gd` · `tests/`에만(판정 · 뇌 · 봇 파일 0). `git diff --stat <바탕> -- scripts/` → 두 파일 · 4줄 안팎.
- 떨어지면(같지 않은 줄 · T652 ③의 이음이나 손목 각이 벗어남 — 휘두름의 칼 화면 각이 한 걸음에 크게 가는 것은 튐이 아니다, T3): 구현자는 고치지 않고 보고, 메인은 3284 대체 (나)로 내리고 C0을 되돌린다. 커밋 "206 C0".

### C1-A — 상대 데이터 · 상대 테스트(구현자 A, `sonnet`)

| # | 대상 | 할 일 |
|---|---|---|
| ① | `data/opponents/opponent_20.tres`(새) | 3282 · 3284 · 3285 · 3286 · 3287 · 글의 초안 ① · ④, 작업 0 ⑥의 값 |
| ② | `tests/twentieth_opponent_tests.gd`(새) · `tests/run_tests.gd` · `tests/impact.psd1` | T650 ①~⑨ · T651 (가)~(아) · 어김 ③(3292) |
| ③ | 3292 표의 C1-A 줄 | 닫힌 목록 |
| ④ | `docs/rules/duel.md` 110 | 고유 검술 목록에 "20 키멘티 「돌려 보이기」 — 도는 방향이 갈래" 한 줄 |

- **확인**: check 한 줄 → `CHECK: OK`. 기대: 테스트 515 → **517** ALL PASS, T650 · T651 INFO(색 거리 · 읽을 양 · 창), stage6 INFO `ART_PENDING`에 opponent_20, 기존 T113 · T114 · T349 ④ · T422 · T423 · T483 · T652 PASS, `storygold*` SAME, 무늬 찍기 수는 작업 0 ③에서 늘어난 수를 적음. UI는 이 커밋에서 돌지 않는다(`opponent_20`의 impact가 `Ui = @()` — T2), 목록 장의 DIFF는 C2. `git diff --stat <C0> -- scripts/` → 빔.
- **찍기와 눈 판정**(차례 `story206`): 장 — 위 "찍기"의 `-Progress` 여섯 진행으로 1단 `c1_root` · `c_d1` · `-raise-engage`(기본 큰 베기), D 줄의 `-early` · `-hit`(`pattern_shots.gd` 126~135 — `-hit`은 뿌리 줄에만 서니 서는 것만), 4단 `c_u1` · `c4_d10`, 5단 `c5_d102`(진행 0.35만), 대기 장, 견줌 장 셋. 볼 것: (가) U(아래에서 출발 · 오르는 칼)와 D(머리 위에서 출발 · 내리는 칼)가 예비 첫 장(0.2)에서 갈리고 가운데 장(0.5 · 0.72)에서 도는 방향이 읽히는가 — **칼이 팔과 한 줄로 함께 도는가(꺾인 손목 · 얼굴 쪽으로 늘어진 칼 없음)**, 칼이 끝(0.9)에서 되감기지 않는가, `c_u1`의 휘두름(THRUST 꼴)이 내려치기로 읽히는가, `-hit` 장에서 칼이 엉뚱한 자리로 튀지 않는가(마르치아 · 젬마의 맞받음 뒤와 같은 꼴이면 통과) (나) 짙은 공작 청록이 빌린 몸 위 · 광장 바탕에서 보이고 우고(14)의 색과 갈리는가 (다) 4 · 5단의 높이 뽑기 · 셋째 고리와 D의 맞받음 점선 틀이 첫 장에 다 서는가 (라) 로렌초의 몸이 연습 목록에서 "다른 사람"으로 읽히는가(기록 — 206b) (마) U의 끝(머리 위)이 자노비의 다 연 어깨 · 젬마의 Q · 제 큰 베기와 출발 자리 · 돌림으로 갈리는가 (바) 버릇의 예비(늘어뜨린 칼 · 쳐든 고개)가 U · D와 갈리는가(무늬 찍기에 버릇이 안 잡히면 T651 (사) INFO로 대신하고 판 S-L-7 ⑥으로) (사) **D와 기본 큰 베기(D1)**: D의 예비 첫 장(0.2 = 0.36초)과 0.28 장(0.5초 — 맞받음 창이 열리는 때)이 같은 진행의 제 큰 베기 장(`-raise-engage-q20` · `-q28`)과 ⓐ 실루엣(팔과 한 줄로 선 칼 / 머리 위에 눕힌 칼 `armUp`) ⓑ 점선 틀(D만) ⓒ 올려 막기 표시(큰 베기만)로 갈리는가 — ⓐ와 ⓑⓒ를 따로 적는다. (가) · (마)가 떨어지면 3284 대체 (나)(정지 포즈 둘)로 바꾸고 다시 찍는다. (사)가 ⓐ만 떨어지면 3284 "D와 큰 베기가 안 갈릴 때" ㄴ(문장), ⓐ · ⓑⓒ 다 떨어지면 ㄱ(거울)로 바꾸고 (가) · (마) · (사)를 다시 찍는다. (나)가 떨어지면 3282 대체 색, (라)가 "헷갈림"이면 `guglielmo_art.tres`(그때 (나)를 다시).
- 커밋 "206 C1-A".

### C1-B — 되풀이 판 · 노트(구현자 B — 새로, 경로 · 계획 버전 · C1-A diff 요약을 넘김)

| # | 대상 | 할 일 |
|---|---|---|
| ① | `data/commissions/variants/ines_crowd.tres`(새) | 3288 · 글의 초안 ② · ③, 작업 0 ⑨의 길 |
| ② | `tests/twentieth_opponent_tests.gd` | T650 ⑩ · T651 (자) |
| ③ | 3292 표의 C1-B 줄 · `tests/story_tables.gd` 141 · 152 | 닫힌 목록 · 3291 |
| ④ | `docs/story/characters.md` `^## chimenti` · `^## ines`, `docs/story/characters-audit.md` 87 · 141, `docs/style/act3-faces.md` `## chimenti`(메인 또는 `sonnet` — 절 이름과 칸 이름을 넘김) | 3291 · 3289의 꼬리 |

- **확인**: check 한 줄 → `CHECK: OK`. 기대: 테스트 517 ALL PASS, T490 **458**줄, 의뢰 트리 **280**, T530 집합 21, `INFO T424` chimenti(`판 0/4` — INFO) · ines, T422~T425 · T483 PASS, `storygold*` SAME(일정에 새지 않음). UI는 impact의 `commissions` 규칙이 고르는 장(`select-many` · `select-story` · `select-posture` · `counter-…`)만 돈다 — DIFF는 그 가운데 작업 0 ④의 이름(의뢰 목록에 `ines_crowd` 줄 · C1-A에서 안 돈 상대 목록 스무째 줄)만. 연습 화면 장 전부의 견줌은 C2의 `-Ui select`.
- T651 (자)가 떨어지면 구현자는 고치지 않고 보고, 메인은 봇 `chiines`(C2)의 수를 먼저 보고 3288 · 3290 사다리 6을 고른다. 커밋 "206 C1-B".

### C2 — 봇 · 골든 · 연습 화면 장(구현자 C + verifier)

| # | 대상 | 할 일 |
|---|---|---|
| ① | `tests/verify.ps1` | 3290의 단계 일곱을 다섯 자리(37 · 92 · 136 · 421~425 · 688 — `$extra`는 인자를 다 적은 배열)에(머리 설명 "Plan 206: the twentieth opponent Chimenti (opponent_20, opening 3, tiers 1..5). chi = read + meet mid; chihold = hold; chiparry = parry; chiclumsy = meet start; chicrowd / chiguild = FLOURISH boards on opponent_20; chiines = ines_crowd disarm." 꼴 · `gem*` 뒤 목록 · 표 · `$extra`와 거름 줄). ASCII만 |
| ② | `tests/ui_shots.gd` · `tests/run_ui_shots.ps1` · `tests/impact.psd1` | `select-chimenti`(`_select_gemma`의 꼴 — opponent_20, 1단). 버릇 줄 없음이면 `push_error`(줄 수는 `help_text`가 스스로 줄이니 적기만 — R6). `$count` 214 · 머리 주석 한 줄. impact `opponent_20`의 `Ui = @()` → `@('select-chimenti')`(T2 — 장이 생기는 이 커밋에서) |

- **봇 확인**: check 한 줄 끝에 `-Bots chi,chihold,chiparry,chiclumsy,chicrowd,chiguild,chiines` → `CHECK: OK`(PARTIAL이면 다시). "unknown step"이면 다섯 자리 가운데 빠진 곳. 메인이 3290 띠 표로 판정, 기존 봇 단계 줄은 같다.
- **사다리**: 3290대로. 걸음마다 구현자 C가 `opponent_20.tres`의 그 칸과 T650 · T651의 기대를 같이 바꾸고, 바뀐 단계만 다시.
- **이벤트 골든**(verifier, 차례 `story206`, 사다리 뒤): `tests\run_event_digest.ps1` → `opponent_20` 네 줄을 UTF-8 파일로, 메인이 `tests/golden/event_digest.txt` 끝에 붙인 뒤 같은 호출 안에서 다시 → `EVENT DIGEST OK 80 skipped 0`. 기존 줄은 글자까지 같다.
- **UI 확인**: check 한 줄 끝에 `-Ui select`(연습 화면의 장 모두 — 상대 목록 · 의뢰 목록 · 새 `select-chimenti`) → `CHECK: OK`, 오류 줄 0, DIFF는 작업 0 ④의 이름과 새 장뿐(그 밖 0). 전수 UI **214**는 C3의 `-Full`에서. **눈 판정**(새 `sonnet` — `select-chimenti`): 막는 법이 잘리지 않음 · 버릇 줄이 읽힘 · 목록 스무 줄이 겹치지 않음. 커밋 "206 C2".

### C3 — 문서와 끝 확인(메인)

- `docs/DECISIONS.md` 3282~3294 한 줄씩(실행 줄은 3295부터 — 사다리 · 눈 판정 · 작업 0의 값).
- `docs/BACKLOG.md`: **206-1**(받을 때 20의 줄 — 3294), 206-2(띠 ④가 남으면 — 3253 꼴), 206-3(빌린 몸 — 206b를 207 앞에), 206-4(207 관중 판의 재주 고름 — "넘기는 것"), 206-5(218의 다리 손셈), 206-6(띠 ②b 걸림줄이 걸리면 — `chiparry`가 `chi`보다 짧은 단과 수), 눈 판정 · 사다리에서 남은 것.
- `docs/HANDOFF_BOARDS.md` 판 S-L-7에 덧물음 ⑥(아래).
- `docs/PROGRESS.md` 끝 · 보고서 `docs/reports/206-chimenti.md`(check 요약 · 띠 표 — 단마다 일곱 단계 나란히(평균 · 시간 초과 · 진 판 · 버릇 · 맞받음 · 재주별) · 3283 손셈과의 견줌 · 눈 판정 줄 · UI DIFF 목록 · 막는 법 줄 수 · "넘기는 것"의 실제 값).
- **끝 확인**: check 한 줄에 `-Full -Long` → `CHECK: OK`. 기대 수는 3292. 커밋 "206 C3". `docs/HANDOFF.md`는 메인이 11장대로.

## 알릴 파일

- 고칠 것: `scripts/ai/attack_data.gd`(칸 한 줄 · 주석 한 줄) · `scripts/duel/opponent_motion.gd`(`hold_of` 두 줄) · `tests/swing_motion_tests.gd` · `tests/pattern_shots.gd` · `tests/run_pattern_shots.ps1` · `tests/impact.psd1`(C1-A · C2) · `data/opponents/opponent_20.tres`(새) · `data/commissions/variants/ines_crowd.tres`(새) · `tests/twentieth_opponent_tests.gd`(새) · 3292 닫힌 목록의 테스트 파일들 · `tests/verify.ps1` · `tests/ui_shots.gd` · `tests/run_ui_shots.ps1` · `tests/golden/event_digest.txt` · `docs/rules/duel.md` · `docs/story/characters.md` · `docs/story/characters-audit.md` · `docs/style/act3-faces.md` · `docs/DECISIONS.md` · `docs/BACKLOG.md` · `docs/HANDOFF_BOARDS.md` · `docs/PROGRESS.md` · `docs/reports/206-chimenti.md`.
- 고치지 않음: `scripts/`의 C0 두 파일 밖(판정 · 뇌 · `opponent_view.gd` · `swing_motion.gd` 0줄) · `data/day_schedule.tres` · `data/story/` · `data/commissions/story/` · `data/opponents/opponent_01~19.tres` · `data/opponents/*_art.tres` · `data/swing_motion.tres`.
- **규칙 · 손맛 갈래에 알릴 것**(공용에 합칠 때 — 메인이 보고서 4번과 HANDOFF에): `scripts/ai/attack_data.gd`의 새 칸 `hold_sword_follows_arm`과 `scripts/duel/opponent_motion.gd` `hold_of`의 두 줄(결정 3284). 손맛 갈래가 `hold_of` · `swing_pose`(R02c · H03 휘두름)를 고친 가지와 합치면 겹칠 수 있다 — 칸이 비면 옛 꼴이라 합침은 줄의 합, T652가 지킨다.
- 곁 세션(206b — 결정 8200~8399 · T850~T899): `act3-faces.md` `## chimenti`의 꾸러미가 그 입력.

## 넘기는 것

- **207(13장 열쇠 — 관중 앞에서 × 키멘티, 의뢰인 모데스토)**: 손셈 — 받아넘김은 U마다(예비의 5/9 · 1단 4/6) 0.18초 창, 머리는 U · 큰 베기 뒤 0.9초 창에서 머리 높이 베기 준비 0.4초와 여유 0.25(T542 바닥 그대로 — 더 줄일 수 없음), 런지는 멀리에서 20초 방심 뒤 한 판에 한 번(`complacent_time` 20). 셋 다 모든 단에서 선다(T650 ⑧). 다만 T551은 판만의 재주가 든 판에 "기본 셋은 합쳐 하나까지 · 판만의 둘 이상"을 바란다 — "받아넘김 · 머리 · 런지 셋"을 박수로 쓰려면 판만의 재주 없는 판(`r09e_crowd_ball`의 꼴 — 띠 ⑤)으로, "판만의 재주 위주"를 지키려면 {맞받음 · 버릇 · 받아넘김}(`r09e_crowd_guild`의 꼴 — 띠 ⑥)으로. 어느 쪽인지는 207이 고르고, 띠 ⑤ · ⑥의 수를 근거로 쓴다. 13장 글에서 chimenti S1 〔비침〕 → 〔판〕(203의 덤 꼴), `NEW_FACES` 20, 첫 얼굴 표(`story_tables.gd` 217 꼴), BACKLOG 203-6의 낱말(`chapters.size() ==` · `chapter_of` · `schedule.chapters[`). **`ines_crowd`의 문 자리는 13장 첫 얼굴 뒤에만** 둔다(사연이 키멘티를 아는 사람의 말 — 첫 얼굴 앞에 서면 손님이 모르는 칼잡이를 귀띔한다).
- **218(16장 — 다리 유효타만 + 판관의 종 전 × 20, 4단 354)**: 다리를 막지 않는다(T650 ⑧). D의 둘째 타가 아래(`c4_d10` · `c4_d12`의 [1,2] · `c_d11`)라 받아넘긴 뒤 다리를 노릴 틈은 U의 넓은 빈틈이 주로 — 종 전 시간 창의 손셈은 218이 봇으로(BACKLOG 206-5).
- **222(꼬리 — chimenti S4)** · tail_f(381~518): 5단 380부터. `ines_crowd`를 꼬리에 세우면 문 자리는 13장 첫 얼굴(207) 뒤에만(207 줄과 같은 까닭).
- **받기(NNNa)**: BACKLOG 206-1 — `pose_openings` · `openings`를 20에 맞게, 19 · 20 · 21을 다시 잼.
- **206b**: 제 그림 — 207이 일정에 서기 전에 권함(로렌초와 같은 얼굴).

## 위험

- **R1 돌림이 돌림으로 안 읽힘**(3284): 칼날이 안 돌던 것(1회차 T1 — 확정)은 C0의 칸으로 고친다. 남은 것: 0.15초 휘두름 · `kind_of`가 U를 CUT(`c_u1`은 THRUST)으로 잡음(확정 — 차는 몸 기울기 · 어깨 몇 px라 받아들임). C0 확인(T652 · feel 줄) · 눈 판정 (가) · (마) → 떨어지면 대체 (나) 정지 포즈(포즈 칸 + C0 되돌림 — 되돌리기 쉬움).
- **R11 D와 기본 큰 베기의 첫 장**(D1 — 3283): 둘 다 머리 위에서 출발, 첫 0.36초 팔 각 13° 차. 칼의 꼴(`armUp` / 곧게 선 칼) · 두 표시로 가른다 — T650 ④ · 눈 판정 (사) → ㄴ 문장 · ㄱ 거울(3284).
- **R12 칸이 판정에 새어 듦**(C0): 판정 · 뇌가 이 칸을 읽으면 봇 · 골든이 바뀐다. C0의 Grep · `-Full`(event digest · storygold same)이 막는다.
- **R2 어두운 색**(3282): 빌린 몸의 어두운 옷 위에서 안 보일 수 있고 우고와 0.261. 눈 판정 (나) → 검자줏빛. 둘 다 떨어지면 멈추고 메인이 고른다(색 자리가 거의 참).
- **R3 다 받아넘기는 손 ≈ 읽는 손**(3283): 0.89 : 0.93. ②b로 적고 판 S-L-7 ⑥ (나).
- **R4 D의 0.55 틈이 쥐는 손을 넉넉히**: 띠 ② → 사다리 1.
- **R5 시간 초과**(202-4): 사다리 2, 남으면 3253 꼴(BACKLOG 206-2).
- **R6 막는 법의 버릇 줄**: `commission_select.gd` `help_text`(574~664)는 갈래마다 한 줄이라 4~5줄이고 넘치면 스스로 줄인다(1회차 tech 확인) — 줄 수는 위험이 아니다. 진짜 위험은 줄일 때 **버릇 줄이 빠지는 것** — C2 ②의 `push_error`가 잡는다. 걸리면 멈추고 메인이 고른다(후보: 3단 겹찌르기를 빼고 3단의 바뀜을 고유 검술로 — 읽을 양 다시 셈).
- **R7 빌린 몸**(3289): 206b.
- **R8 207의 재주 고름**(T551): 넘기는 것.
- **R9 이네스의 글**: 오라버니를 아끼는 누이의 겉과 "그 전에 제가 잡았어요"가 맞는지 — design 검토.
- **R10 버릇이 드묾**: 머리는 큰 공격 뒤 0.9초에만 열려 버릇이 판에 한 번도 안 설 수 있다. 띠 ③이 떨어지면 데이터는 그대로 두고(수 1은 로산나와 겹침) 207은 버릇 없는 재주 묶음으로 — 기록.

## 메인이 대신 고름

| 결정 | 고른 것 | 되돌리기 |
|---|---|---|
| 3282 | 짙은 공작 청록 · 대체 검자줏빛 | 쉬움(색 칸) |
| 3283 · 3284 | 도는 방향이 갈래 · 아래를 지나는 돌림 · D 회수 0.55 | 포즈 · 회수 칸은 쉬움, 갈래 자체는 계획 다시 |
| 3284 칼 따름 | 뷰의 칸 하나(T1 (다)) — 대체 (나) 정지 포즈 · D1 대체 ㄴ 문장 · ㄱ 거울 | 쉬움(칸이 비면 옛 꼴 · 두 파일 되돌림) |
| 3288 자세 칸 | `gambler_tent`의 7 · 3 | 쉬움(칸) |
| 3285 | 276 · 302 · 328 · 354 · 380 | 쉬움(207 · 218이 다시 맞출 수 있음) |
| 3286 | 19의 기본 + 3단 겹찌르기 | 쉬움 |
| 3287 | 머리 스침 둘 → 한 바퀴 더 | 쉬움(칸) — 트리거 바꿈은 T650 ⑦ 다시 |
| 3288 | 이네스 · 무장 해제 셋 · 광장 | 보통(닫힌 목록 여럿) |
| 3289 | `lorenzo_art.tres` | 쉬움 |
| 3290 | 단계 일곱 · 띠 · 사다리 | 쉬움 |
| 3291 | S1 〔비침〕 · 207이 〔판〕 | 쉬움 |
| 3293 · 3294 | 일정 · 받기는 다음 계획 | — |

## 판 S-L-7 덧물음 ⑥(막지 않음)

"키멘티(연습 화면 · 1단과 4단): (가) 칼이 아래서 오를 때 기다려 받아넘기고, 위에서 내릴 때 도는 동안 찌르게 되는가 — 도는 방향이 보이는가 (나) 그냥 다 받아넘겨도 되는 것 같은가 (다) 색이 보이는가 (라) 얼굴을 두 번 스쳐 '한 바퀴 더'를 불러 봤는가." 답이 바꾸는 것: (가) 아니오 → 3284 `meet_after` · 대체 포즈, (나) 예 → D 회수 0.55 → 0 또는 이어 찌르기 한 타 더, (다) 아니오 → 3282 대체 색, (라) 못 불렀다 → 3287 수 · 207의 재주 묶음. 3289의 몸은 206b의 판에서 묻는다.

## 검토 대응

### 1회차(v1 → v2) — design REVISE(D1) · tech REVISE(T1 · T2)

- **D1**(D의 첫 장 ≈ 기본 큰 베기): 3283 "반응 싸움이 아닌 까닭"에 머리 위의 칼 둘과 가르는 것(칼의 꼴 · 점선 틀 · 올려 막기 표시) · 목표 2 문장 · 3284 "D와 큰 베기가 안 갈릴 때"(대체 ㄴ 문장 · ㄱ 거울) · T650 ④ D1 단언(`arm_art` 다름 + `lorenzo_art`에 `armUp`) · 찍기 줄과 C1-A 장(`-Progress 0.2,0.28,…` · `-raise-engage-q20` · `-q28`) · 눈 판정 (사) · R11 · C0 ④(`pattern_shots`의 `--progress` — 지금 도구는 진행 0.35 한 순간만 찍는다).
- **T1**(칼날이 돌지 않음): (다)를 고름 — 3284 "칼이 팔과 함께 돈다"(칸 · 셈 · 닿는 자리 · 버린 길 (가) · 대체 (나)), 3284 포즈 표에 칼 각 · 손목 각 열, `kind_of`의 CUT · THRUST를 받아들인 까닭, 새 작업 C0 · T652 · 작업 0 ⑩(feel 줄 바탕), T650 ④ 손목 단언, 눈 판정 (가)에 "꺾인 손목 · 늘어진 칼 없음" · `c_u1`, R1 · R12, 머리 · 알림 ⑨ · 목표 7 · 알릴 파일 · 메인이 대신 고름의 "`scripts/` 0줄"을 모두 고침.
- **T2**(C1-A의 `select-chimenti`): 3292 impact 줄을 C1-A `Ui = @()` · C2 ② `@('select-chimenti')`로, 닫힌 목록에 C2의 impact 줄, C1-A 확인에서 UI 기대를 빼고, C1-B는 `commissions` 규칙이 고르는 장만, C2 UI 확인은 `-Ui select`로.
- 권고 — design ① 띠 ②b 걸림줄 · BACKLOG 206-6, ② `ines_crowd` 둘째 문단 반 줄(262자 손셈), ③ 넘기는 것 207 · 222의 문 자리. tech 1) T650 ③ 01~19, 2) 3282 몸 경로, 3) R6 · 작업 0 ⑦ · C2 ② · 목표 1, 4) 닫힌 목록 feel_shots · swing_motion_tests 줄 "고칠 것 없음", 5) 3290 · C2 ① · 닫힌 목록의 verify.ps1 다섯 자리 · `$extra` 배열, 6) 띠 ③, 7) 닫힌 목록 second_opponent · score_script 줄 · 3288 자세 칸 줄.

### 2회차(v2 → v2.1) — design APPROVE · tech REVISE(신규 T3)

- **T3**(T652 ③의 "한 걸음 칼 각 차 ≤40°"는 바른 구현도 FAIL — 휘두름 곡선이 원래 그만큼 간다): 걸음 한계를 손목 각으로 옮김(3292 T652 ③ · C0 "떨어지면"). design 비차단 제안: 대체 ㄴ으로 가면 판 S-L-7 ⑥ (가)의 답을 207의 첫 얼굴 판에서 꼭 받는다. tech 비차단: 큰 베기의 `tell_time`이 1.8이 아니면 눈 판정 (사)에 "같은 진행이지 같은 초가 아니다"를 적는다.

### v2에서 바뀐 전제(재검토는 이 줄들만)

- `scripts/` 0줄 → **두 파일 4줄 안팎**(`attack_data.gd` 칸 + 주석 · `opponent_motion.gd` `hold_of`). `scripts/ai/*`가 impact `Full`이라 C0의 check는 전부 돈다. 판정 · 뇌 · `opponent_view.gd` · `swing_motion.gd`는 여전히 0줄.
- 커밋이 넷 → **다섯**(C0 · C1-A · C1-B · C2 · C3). 테스트 514 → **517**(C0 515).
- 3284 포즈 표: U의 strike 칼이 젬마 −120 → **35.8**(팔의 줄), D의 strike 칼 180 → **−180**. tell의 칼 각이 새로 정해짐(U −45 · D 165).
- 무늬 찍기 도구에 `--progress` / `-Progress`(비면 지금 그대로) — v1의 "예비 첫 장 · 가운데 장 · 끝 장"은 지금 도구로 찍을 수 없었다.
- `ines_crowd` 사연 둘째 문단 한 문장 더(262자), 자세 칸 7 · 회복 3(`gambler_tent`).
- verify.ps1 고칠 자리: 네 곳 → 다섯 자리(37 · 92 · 136 · 421~425 · 688).
