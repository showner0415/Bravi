# 계획 102 — 2막 꼬리 `tail_c1~7` · S2 ㄱ(이네스 · 가스파로 · 클라라 — 바르톨로 줄과 이어짐) · 머리 날 단언 · 2막 창의 빈도 재기

- 계획 번호: 102 · 버전 **v2** · 2026-12-13
- v2 고침(검토 1회차): **D1** — "글의 초안" `throw_match_s2` 사연 · 해냄 · 부분 · 흥정 받음, 노트 ines S2 줄, 2817 아래 한 줄(오라버니 몰래를 빼고 오라버니가 아는 판, 봐준 티 없이의 까닭은 구경꾼 앞의 체면). **D2** — "글의 초안" `throw_bet_s2` 사연 · 정산 · 흥정 거절, 노트 gasparo · bartolo S2 줄, 2817 표 가스파로 줄 · 2819 둘째 줄, 알림 ④(판돈 없는 판 → "진다"에 몰린 판을 뒤집는 짜고 치기, 거래 문구는 이네스에게만), 알림 ③에 이네스 해냄 손의 한 줄. **T1** — C3 W 표의 `front` 줄을 둘로(always는 골든 `digest` 줄의 `built`, fail은 c3 날 `front` 첫 칸만, 나머지 2막 전 손은 T456), C2c를 토막이 파일을 직접 쓰는 길로(비차단 제안 받음).
- 개발 단계: 6단계 뒤의 메인 스토리 묶음(진행 중 ①, 2막 뼈대)이고 9장의 새 단계가 아니다. 로드맵 097 차례표 292행(102 줄). 그림 0장. 메인이 대신 고르는 묶음이라 고름은 결정 번호로 적는다.
- 작업 나무: `C:\godot\bravi-096e2`, 가지 `story-102`(`story-101` f284844에서 냄). 이 계획의 모든 경로는 그 나무 아래다. 차례표 이름 `story-096e2`.
- 번호: 결정 **2816~2824**, 테스트 **T456**(2막 꼬리의 날 목록 — `tests/week2_frame_tests.gd`). 작업 0 ②가 다시 Grep하고 겹치면 다음 빈 번호를 쓴다.
- `scripts/`는 **0줄**이다. 고칠 곳을 `scripts/`에서 찾으면 멈추고 메인이 고른다.

## 사용자 결정 필요

막는 것은 없다. 아래 넷은 메인이 대신 고르고(결정 번호), 보고서 4번에 알림으로 적는다.

- **알림 ① 골든**: 걷기 골든 넷(`story_walk_100` · `tale_walk_100` · `tale_walk_100_nostory` · `story_walk_500`)이 **99일차부터** 다르다(100일 골든은 99 · 100일차 두 날). OLD14 · 이벤트 골든은 그대로.
- **알림 ② 머리 날 단언(BACKLOG 092-5)**: T420 · T189 · T192의 날 목록 단언이 99일차 뒤의 칸을 "`day_` 파일이면 건너뛰고, 아니면 `tail_cK`"로 본다. 뒤 계획(106 등)이 99일차 뒤에 머리 날 파일을 넣어도 이 셋은 안 깨진다.
- **알림 ③ S2가 서는 날(2816)**: 6장이 80일차에 열려도 2막 손은 98일차까지 `tail_b*`의 S1을 그대로 보고, S2는 99일차 `tail_c*`부터 선다(로드맵 108행 그대로 — `tail_b*`를 건드리면 80일차부터 골든이 움직인다). 99~115일차에 아직 2막이 아닌 손(걷기에서는 fail · failhurt)은 S2 자리에서 같은 판의 S0 글을 본다(S1 글이 그 열엿새만 빠진다). 그래서 이네스 해냄 손(`sister_sword_kept`)이 그 기간 2막 전이면 대련(`throw_match_s1_kept`) 대신 늦은 사본의 져 주기(`throw_match_pre_act2`)를 본다 — 2막에 들면 S2가 "오라버니가 아는 판"으로 잇는다(D1).
- **알림 ④ 가스파로 S2는 같은 판(져 주기)이다(2819)**: (대련, 바르톨로)은 T404에서 이미 둘이 찼고(`throw_match_s1_kept` · `redirect_serafina_declined` — 짝 표 2655), 가스파로의 바뀜은 글로만 선다(광장의 남은 판돈이 "바르톨로가 진다"에 몰린 판을, 제 돈은 한 푼도 안 걸고 그 녀석 편에서 뒤집는다 — 여전히 짜고 치기라 평판 셈(궂은일)은 S0과 같다). "결과로 갈리는 사람"(로드맵 172행)은 103이 맡는다. 손맛 판(113의 S-L-5)에서 "또 져 주기"가 거슬리면 103b 또는 113이 조건을 바꾼다.

## 근거

- **로드맵 097**: 292행(102 줄 — `tail_c1~7`(99~518일차), 이네스 · 클라라 · 가스파로의 S2 사본(2763), BACKLOG 092-5 · 094-2 · 096d-1 · 096d-2 · 096d2-2, 빈도 줄 다시 재기 096-2 · 080-4 · 080c-7 · 083-2 · 085-1 · 068b-5 · 070-4, 085-4 확인 / 완료 기준 `KNOWN_SHORT` 세 줄 뺌 · T192 · T420 PASS · `walkfoeweek` ≤ 6 · 500일 골든 99일차~만 다름 / 검토 둘 / 알림 골든 · 머리 날 단언). 108행(`tail_b1~7`은 98일차까지, 99일차부터 `tail_c*`, 한 꼬리 안에 S1 쪽 `excluded story.act.2`와 S2 쪽 `requires story.act.2`). 169~177행(2763 — S2 사본 1~2, 거절한 손도 막 표시로 S2에 닿음, 첫 문단이 늦은 단 까닭을 못 받은 손에게도 말이 되게, R08 목록의 S0, 나눔 102 = 꼬리 · 이네스 · 클라라 · 가스파로). 240행(092-5). 341~359행(받는 BACKLOG). 425 · 426행(2760의 문 · R08e · R08f가 바꾼 16판은 글 · 조건을 고치지 않음).
- **099**(배정 표 102~105행): bartolo S2 = "이네스 S2 사본의 상대 — 자노비 쪽에 기욺, 누이가 붙듦", ines · clara S2 = `tail_c*` S2 사본, gasparo S2 = "걸기를 거절, 결과로 갈리는 사람 후보". 자리 표 `docs/story/characters-audit.md` 102행(102 줄 — 칸 4). 노트 `docs/story/characters.md`: `## bartolo` 45(S2 53행) · `## ines` 60(S2 68행 · 나오는 판 72행) · `## clara` 74(S2 82행 · 나오는 판 86행) · `## gasparo` 88(S2 96행 · 나오는 판 100행) · `## beatrice` 132(S1 139행 — 7단 "처음 내민 칼에도 진짜"의 까닭은 `knot.lace` 손에게만).
- **101에서 넘어온 것**: 자노비 되풀이 판 `dance_dawn`에 `requires_flags ["zanobi_met"]`(T428 ②). 6장 첫날 always 80 · half 95 · halfb 98 · fail · failhurt 115 · declinekey 82. 늘 해냄 손의 자노비 단의 날 96 · 110 · 124 · 138. T490 `ROW_COUNT` 130, 의뢰 트리 수 145, UI 167장. `golden_day_diff -MinDay <날> -SkipFrame`. 믿는 바탕 k1-199fc08(`-Full -Long` OK).
- **데이터에서 읽은 것**(계획을 쓸 때):
  - `data/day_schedule.tres` 232행: 79~98일차는 `tb_*`와 머리 날 파일(80 · 83 · 85 · 87 · 90), **99~518일차 420칸은 모두 `tb_((n−15)%7+1)`**, `loop_from` 512(= `tb_1` 자리). 99일차 뒤에 머리 날 파일은 없다. 1행이 `load_steps=226format=3`(띄어쓰기 빠짐).
  - 꼬리 판의 의뢰인은 일곱 모두 같은 여섯(T409 ①). 이 계획의 셋이 서는 자리: 이네스 = `throw_match_s1_late` 묶음(b2 · b4 · b5 · b7) · `sister_hat` 묶음(b1 · b3 · b6), 가스파로 = `throw_bet` 묶음(b1 · b3 · b4 · b6) · `bet_head_pre_hand`/`bet_hand`(b2 · b5) · `bet_head`(b7), 클라라 = `feather_cut`(b1 · b2 · b4 · b5) · `milliner_hold` 묶음(b3) · `milliner_hold_pre_mask`/`clara_mask` 묶음(b6 · b7).
  - 조건 · 상대: `throw_match_s1_late` 져 주기 × 01(court) · `throw_bet` 져 주기 × 01(alley, 평판 accept −6) · `milliner_hold` 버티기 × 06(alley, 블록 6 · 감점 55). `bet_head`는 이미 끌어내기, `draper_gown`은 차례다 — R08e · R08f가 이 가지에 들었다(098이 2c67248을 받음, 2760의 문 열림). 102는 같은 판 사본만 지으니 새 종류를 쓰지 않는다.
  - 같은 판 사본의 T490 줄은 해냄 · 실수 둘(`throw_bet_s1_kept` 197~200행 · `milliner_hold_s1_done` 163~164행의 꼴). 문 자리의 before는 T490 줄이 없다.
  - BACKLOG 085-4는 이미 채워졌다: `story_tables.gd` `CROSSOVER`의 `masterpiece_1~3` · `wedding_1`(13 — 2562), `DOOR_SLOTS`의 `usurer_exam` 문 `knot.masterpiece`(2560). 102가 닫는다.
- **테스트에서 읽은 것**(고칠 곳):
  - T420(`tests/long_frame_tests.gd` 250~281): ② 92~518번째 칸 = `tail_bK`, ③ 1~1100일차가 옛 식(날 98 · loop_from 92)과 같은 객체, ④ 서로 다른 날 파일 수 = 1~98번째의 것.
  - T189 ②(`tests/week2_frame_tests.gd` 426~430) · T192 ①(900~901): `SCHEDULE_PAIRS`(35행) `[99, 91] · [105, 97] · [106, 91]`이 99일차 = 92번째 하루를 단언. T189 ③(431~461): `tail_` 이름의 파일을 `tail_b`가 아니면 15~78일차 창으로 셈(tail_c를 넣으면 깨짐).
  - T406(1370~1423): 15~98일차, `_flag_sets(98)`, `_flags_stand`. T409(1466~1668): `_tail_breadth_errors(schedule, tails, NEW_FACES, first, last)`를 두 세트에. `_door_day`(794~799)는 그 표시를 `sets_flags`에 둔 이야기의 날 + 1(없으면 9999) — 막 표시는 이야기가 남기지 않아 9999가 된다. `_flags_stand`(803~814)는 `DOOR_SLOTS`의 문이 서기 전 날을 거른다.
  - T426 ⑧(`tests/character_tests.gd` 969~1007 · 1166~1194): 문 자리 줄마다 before는 same_as와 같은 판 · 글자까지 같은 글 · `excluded_flags` = [문] 하나, S0(step_base)은 문을 요구, 목록에서 before 바로 뒤. ⑤ 라(944~953)는 late_base가 `tail_b*`에만.
  - T404 `_same_duel_base`(`tests/chain_tests.gd` 496~519)는 before → same_as 한 번만 옮긴다(same_as가 late_base여도 S0으로 다시 옮기지 않음). stage6의 `_without_same_duel_copies`(`tests/stage6_tests.gd` 184~204)는 before만 접는다.
  - T428(`chain_tests.gd` 1401~1410)의 꼬리 목록 · T429 `_t429_days`(1485~1495)의 접두 `["tail_", "tail_b"]`.
  - 걷기 `walkfoe`(`tests/story_walk.gd` 967~999)는 `RATIO_WINDOWS`(684행)를 1막 끝 날로 자르고, `walkfoeweek`(1002~1037)는 1일차~1막 끝. **99일차 뒤의 창은 지금 재지 못한다.** 부름은 `story_walk_main.gd` 253 · 256행, 순수 함수 시험은 T430(`long_frame_tests.gd` 286~).
  - `KNOWN_SHORT`(`character_tests.gd` 17~26)의 clara · gasparo · ines는 `stages 1`, 단계 수는 노트 S-줄 가운데 있는 `.tres` 경로가 든 줄의 수(534~546).
- **규칙**: `docs/rules/commissions.md` 76행(되풀이 사본 · 꼬리 세트), `docs/rules/day-and-reputation.md` 18행(날의 목록). 사연 280자 · 문단 둘(T117), 버릇 귀띔은 첫 문단, 정산 56자 · 흥정 44자, 숫자 · 큰따옴표 · "치료비" · "어제" 없음.
- **확인 길**: `docs/rules/workflow.md` "확인의 고르기" — `tests/check.ps1 -Turn story-096e2 -Budget 450` 전경(PARTIAL이면 다시), 새 의뢰는 T490 대본 채점 줄, 계획 번호가 바뀌는 커밋 앞에 `-Full -Long`.

## 목표와 범위

이번 작업으로 확인할 결과:

1. **99~518일차의 꼬리가 `tail_c1~7`이다**: `data/days/tail_c1~7.tres`(새)가 `tail_b1~7`의 차례를 그대로 잇되 아래 2의 자리만 바뀐다. 79~98일차(`tail_b*`와 머리 날 파일 다섯)는 0줄. `loop_from` 512는 `tail_c1` 자리.
2. **S2 세 사람이 2막 손에게 선다**(2817): 이네스(c2 · c4 · c5 · c7) · 가스파로(c1 · c3 · c4 · c6) · 클라라(c3 · c6)의 자리가 "2막 문 자리"가 된다 — `story.act.2`가 없는 손에게는 같은 판 before(`*_pre_act2`), 있는 손에게는 S2 사본(`*_s2`). 1막의 매듭을 거절했거나 못 만난 손도 막 표시로 S2에 닿는다(094-2 닫음). 바르톨로의 S2(자노비 쪽에 기욺 · 누이가 붙듦)는 이네스 · 가스파로 사본의 상대와 사연으로 선다.
3. **S2 첫 문단이 늦은 단의 까닭을 모든 손에게 다시 준다**: 이네스 · 가스파로 사본은 바르톨로 8단("베다 끊고 칼을 고쳐 쥐어 한 박을 더"), 클라라 사본은 베아트리체 7단("처음 내민 칼이 진짜일 때")을 버릇 귀띔 앞에 싣는다(096c-1의 글 몫, 096d2의 `knot.lace` 밖 손의 틈).
4. **테스트가 꼬리 세 세트와 99일차 뒤의 머리 날을 안다**(2821): T420 · T189 · T192가 99~518의 칸을 "`day_`면 건너뜀, 아니면 `tail_cK`"로 보고, T406의 꼴을 99~105일차(`tail_c` 한 바퀴)에 돌리는 T456이 `story.act.2` 있음 / 없음을 실제 사본으로 단언한다. T409 · T428 · T429가 `tail_c`를 함께 본다.
5. **`KNOWN_SHORT`의 clara · gasparo · ines 세 줄이 빠지고** `INFO T424`에 셋 모두 단계 3/3.
6. **2막 창의 빈도를 잰다**(2822): 걷기 도구에 `walkfoe`의 99-198 창과 `walkfoeweek2`(99~198일차의 7일 미끄럼 창)를 더하고, `tail_c` 앞(C1 · W0)과 뒤(W)를 견준다. 손 여섯 모두 `walkfoeweek2` ≤ 6. 빈도 줄 일곱에 2막 창의 수를 적고 고름은 113에 둔다.
7. **골든은 99일차부터만 다르다**: `golden_day_diff -MinDay 99`의 99일차 앞 다름 0(`-SkipFrame` 없이), OLD14 · 이벤트 골든 SAME. 6장 첫날(`bandact` 막 2 첫날 줄) 여섯이 101과 같다.
8. **장 밖은 그대로**: `scripts/` 0줄. 데이터는 새 의뢰 여섯 · 새 날 파일 일곱 · `day_schedule.tres` · `dance_dawn.tres` 한 줄뿐.

**범위 밖**: 에밀리오 · 오르솔라 · 비토리오의 S2와 "결과로 갈리는 사람"(103), 096d-1 · 096d-2(상대 02 · 03은 103의 사람 자리 — 103), `tail_c7`의 `milliner_hold_pre_mask` 문 자리(096d2-2의 남은 반 — 112, 2818), `dance_dawn`의 꼬리 자리(113, 2820), 둘째 세트 `tail_c2*`(113), 1막 창(1~98일차)의 빈도 고름(판의 답 — 113).

## 설계 결정

### 2816. `tail_c1~7` = `tail_b`의 차례 + "2막 문 자리"(**메인이 대신 고름** — 로드맵 108행의 꼴을 바꿈)

- 로드맵은 "S1 사본에 `excluded story.act.2`"라 했지만 S1 파일은 `tail_b*`(79~98일차)와 같이 쓴다. 칸을 더하면 80일차부터 2막 손의 `tail_b` 줄이 비어(T406 ⑤ 기준 손님 > 목록) 골든이 80일차부터 움직이고, S1 사본마다 2막 전용 사본을 새로 지으면 세 사람에 열여덟 파일이 든다.
- 그래서 이미 있는 **문 자리 꼴(`DOOR_SLOTS`, 2271)을 문 = `story.act.2`로** 쓴다: 꼬리 자리 하나 = [before(같은 판 사본, `excluded_flags ["story.act.2"]` 하나) · S2 사본(`requires_flags ["story.act.2"]` 하나)]. S1 파일 · `tail_b*` · 머리 날 파일은 0줄이다.
- 값: 2막 전 손은 그 자리에서 같은 판의 S0 글을 본다(S1의 kept · failed 글은 99~115일차에만 빠진다 — 6장 늦어도 115). 판 · 조건 · 상대 · 자리가 같아 앞 셋 · 이웃 틀 · 져 주기 자리의 규칙이 그대로 지켜진다.
- 되돌리기: 쉽다 — `tail_c`의 그 자리를 `tail_b`의 묶음으로 되돌리고 표 줄 셋을 지운다.

### 2817. S2 사본 셋과 before 셋(**메인이 대신 고름**)

| 사람 | 자리 | before(새) — same_as | S2(새) | 판 |
|---|---|---|---|---|
| 이네스 | c2 · c4 · c5 · c7의 `throw_match_s1_late` 묶음 | `variants/throw_match_pre_act2.tres` — `variants/throw_match_s1_late.tres` | `variants/throw_match_s2.tres` | 져 주기 × 01 · court(late와 같은 판) |
| 가스파로 | c1 · c3 · c4 · c6의 `throw_bet` 묶음 | `variants/throw_bet_pre_act2.tres` — `variants/throw_bet.tres` | `variants/throw_bet_s2.tres` | 져 주기 × 01 · alley(throw_bet과 같은 판, 평판도 같음 — accept의 궂은일 셈은 사연의 "몰린 판을 뒤집는 짜고 치기"가 말한다) |
| 클라라 | c3의 `milliner_hold` 묶음 · c6의 `milliner_hold_pre_mask`/`clara_mask` 묶음(2818) | `variants/milliner_hold_pre_act2.tres` — `variants/milliner_hold.tres` | `variants/milliner_hold_s2.tres` | 버티기 × 06 · alley(milliner_hold와 같은 판) |

- **모두 같은 판 사본**: 판 칸(조건 하위 자원 값 · 상대 · 무대 · 자세 칸 · 보수 · 팁 · 평판 · `haggle_min_stars` · 그림 · `duel_music`)은 same_as와 글자까지 같고, 바뀌는 것은 사연 · 정산 넷 · 흥정 둘(same_as에 있을 때만)과 플래그 칸이다. before는 글까지 same_as와 같다(⑧ 가). 조합 셈(T404 · stage6)은 before · S2를 same_as의 S0 단위로 센다(2821).
- 이네스의 sister_hat 자리(c1 · c3 · c6), 가스파로의 `bet_head*` · `bet_hand` 자리(c2 · c5 · c7), 클라라의 feather_cut 자리(c1 · c2 · c4 · c5)는 S1 그대로다. 가스파로가 "처음으로 안 건" 것은 자노비의 판이라 다른 골목 판의 내기와 어긋나지 않는다.
- 사람마다 S2 하나(로드맵 "1~2"의 아래 끝). 둘째 S2는 113의 판 S-L-5 뒤에.
- 같은 져 주기 둘이 같은 날(c4) 서도 동기는 갈린다(D1 · D2): 이네스는 **오라버니가 아는 판**(오라버니와 한 약속 — 한 번 이기면 그 판엔 안 간다, 봐준 티 없이의 까닭은 구경꾼 앞의 체면 — 해냄 손에게는 S1 대련의 이어짐, 못 해냄 · 거절 손에게는 처음 털어놓음 "이제 오라버니한테 숨기는 건 없어요")이고 평판 0, 가스파로는 **"진다"에 몰린 광장 판을 뒤집는 짜고 치기**(제 돈은 안 걸었다 — 이기면 판 몫으로 그 녀석의 빚이 덜어진다)이고 궂은일. "그 판엔 안 간다"는 거래 문구는 이네스에게만 둔다.

### 2818. 클라라의 c6 자리를 2막 문 자리로 — 096d2-2는 c6에서 닫고 c7은 112로(**메인이 대신 고름**)

- `milliner_hold` 묶음은 b3 하나뿐이라 S2가 이레에 한 번이 된다. c6의 `milliner_hold_pre_mask`/`clara_mask` 묶음(끝 자리 — 앞 셋 밖)을 `milliner_hold` 2막 문 자리로 바꾸면 클라라 S2가 c3 · c6 둘에 선다. before가 pre_mask와 같은 판(버티기 × 06)이라 `knot.carnival`이 없는 손의 줄은 판까지 같다. `knot.carnival` 손은 c6에서 로산나(`clara_mask` 묶음) 대신 베아트리체를 만난다 — `tail_c`에서 로산나 판은 c7 하나.
- c6에는 pre_mask가 없으니 096d2-2(문 자리의 S0 글)가 c6에서 닫힌다. c7의 pre_mask 문 자리에 S2를 겹쳐 두려면 문 둘(`knot.carnival` · `story.act.2`)과 S2 사본 둘이 든다 — 로산나의 2막 사본(`clara_mask` 둘째 사본, 096e3-1 ㉠)을 짓는 112가 그 자리를 함께 다시 짠다.
- 되돌리기: 쉽다(c6 한 자리).

### 2819. 가스파로 S2는 같은 판 · "결과로 갈리는 사람"은 103(**메인이 대신 고름** — 099 배정 표의 "후보"를 103으로)

- 조건을 바꾸면 그 자리의 이웃 틀 · T404를 새로 맞춰야 하는데 (대련, 01)은 이미 둘이다(짝 표 2655). 버티기 · 무장 해제 × 01의 빈 칸은 작업 0에서도 셀 수 있지만, 같은 판이면 T490 두 줄 · 자리 규칙이 S0과 같아 계획이 작다.
- 바뀜은 글로 선다: 칙령 소문에 광장 판이 마르고 남은 판돈이 "바르톨로가 진다"에 몰렸다(지면 빚에 몰려 자노비의 판에 이름을 넣는다). 그는 처음으로 한 푼도 걸지 않고 판을 읽어 그 녀석 편에서 그 판을 뒤집는다 — 제 몫 없는 짜고 치기라 궂은일(accept −6)은 그대로 맞는다(노트의 "속의 필요 — 제가 걸었던 사람이 끝까지 서는 것" — 비침에서 판으로, 판돈의 말 없이).
- 로드맵 172행 "결과로 갈리는 사람은 하나 이상"은 2막 장의 끝 표시(`story.end.circuit.*`)로 103의 셋 가운데 하나가 맡는다(103의 작업 0에 넘김).

### 2820. `dance_dawn`은 문만 달고 꼬리에는 넣지 않는다(**메인이 대신 고름** — 101의 넘김 가운데 자리만 113으로)

- `data/commissions/variants/dance_dawn.tres`에 `requires_flags = PackedStringArray("zanobi_met")` 한 줄(101 2807 · T428 ②의 문). 연습 화면은 플래그로 거르지 않으니 그대로 선다.
- 꼬리 자리는 두지 않는다: T409 ④는 꼬리의 되풀이 상대가 **끝 단**이기를 요구하는데 자노비의 단은 138일차에 끝난다(99일차에는 둘째 단). 꼬리에 두려면 138일차 뒤의 세트(113의 `tail_c2*`)이거나 T409 ④의 새 얼굴 갈래를 바꿔야 한다 — 113이 고른다. 오르솔라의 사람 몫(103)과도 겹치지 않는다.

### 2821. 테스트의 틀 — 막 표시 문 · 같은 판 S2 · 세 번째 꼬리 세트 · 99일차 뒤 머리 날(**메인이 대신 고름**, `tests/`만)

- **표**(`tests/story_tables.gd`): `DOOR_SLOTS`에 줄 셋(`before` · `same_as` · `step_base` = S2 · `gate` = `"story.act.2"` · `"s2_same_duel": true` · `decision` 2817). `TAIL_C_FROM := 99`(머리 주석: "2막 꼬리 tail_c*가 서는 첫날(2816) — 그 앞 칸은 tail_b*"). 표 머리 주석 140행에 "`s2_same_duel`이 참이면 step_base도 same_as와 같은 판 사본이다(2821)" 한 구절.
- **막 표시 문의 날**(`week2_frame_tests.gd` `_door_day`): 문이 `StoryLine.ACT_PREFIX`로 시작하면 실제 일정의 장 가운데 `act`가 그 수인 장들의 `min_day` 가장 작은 값(지금 `story.act.2` → 80). 그 밖은 지금 그대로.
- **같은 판 S2**: T426 ⑧(`character_tests.gd` 1166~)에서 `s2_same_duel`인 줄은 `same_problems(same_as, step_base, true, …)`가 비고, step_base의 사연 첫 문단이 same_as와 다르고, `requires_flags == [gate]` · `excluded_flags` 빔, `line_problems`가 빈다(어김 표본 하나 — 첫 문단이 같은 S2). T404 `_same_duel_base`(`chain_tests.gd` 496~)는 before와 `s2_same_duel` step_base를 same_as로 옮긴 뒤 **한 번 더** 이 함수를 거친다(same_as가 late_base이면 S0으로). stage6 `_without_same_duel_copies`는 `s2_same_duel` step_base도 접는다.
- **세 세트**(092-5): `SCHEDULE_PAIRS`를 `[[7, 6], [8, 7], [14, 13], [15, 14], [98, 97], [99, 98], [105, 104], [106, 98], [518, 517], [519, 511], [525, 517], [526, 511]]`로, T189 ② · T192 ①의 짝 견줌은 두 칸 가운데 하나라도 `day_` 파일이면 건너뜀. T189 ③은 `tail_c`를 셋째 세트(99~105일차 창, 일곱)로. T420 ②: 92~98번째 = `tail_bK`, 99~518번째는 `day_` 파일이면 건너뛰고 아니면 `tail_c((n−15)%7+1)`. ③: 옛 식 견줌을 1~98일차로 줄이고, 99~1100일차는 `day_for(n)`가 새 식(99~518 = n번째, 그 뒤 = 512 + posmod(n − 512, 7)번째)과 같은 객체. ④: 서로 다른 날 파일 = 1~98번째의 것 + `tail_c1~7` + 99번째 뒤의 `day_` 파일. 이름 칸도 고친다.
- **T409 · T428 · T429**: `_tails("tail_c")`로 `_tail_breadth_errors(schedule, tails_c, NEW_FACES, TAIL_C_FROM, TAIL_C_FROM + 6)` 한 번 더(INFO 줄도 셋째 세트), T428 꼬리 목록과 T429 접두에 `tail_c`.
- **T456**(새 — T406의 꼴): 99~105일차, `_flag_sets(105)`, `_flags_stand`로 거른 갈래마다 T406 ①~⑤(같은 의뢰인 · 손님 셋 이상 · 앞 셋 같은 상대 · 이웃 같은 틀 · 기준 ≤ 목록)를 같은 도우미로(T406 본문의 날 하나 검사를 함수로 빼서 둘이 같이 부름). 더해 **실제 사본 단언**: `story.act.2`가 없는 갈래에서는 그 날 목록에 `DOOR_SLOTS`의 막 문 step_base가 0, 있는 갈래에서는 그 줄의 before가 0. 어김 표본 둘(같은 의뢰인 둘 · 막 문 before와 S2가 함께 선 목록).

### 2822. 걷기의 2막 창(**메인이 대신 고름**, `tests/`만)

- `tests/story_walk.gd`: 상수 `ACT2_FOE_WINDOW := ["99-198", 99, 198]`. `foe_lines`는 `RATIO_WINDOWS`를 돈 뒤 이 창을 **1막 끝 날로 자르지 않고** 하나 더 찍는다(마지막 날 < 198이면 줄 없음 — 100일 걷기는 그대로). 새 함수 `foe_week_window_lines(hand, rows, from_day, to_day)` → `walkfoeweek2,<손>,<상대>,<가장 많이 선 날 수>,<그 7일의 첫날>`(창 안 7일 미끄럼, 하루에 둘이어도 하루 — `foe_week_lines`의 셈과 같다), 마지막 날 < to_day면 줄 없음. 기존 줄의 꼴은 바꾸지 않는다.
- `tests/story_walk_main.gd` 256행 곁에서 `foe_week_window_lines(hand, rows, 99, 198)`을 부른다.
- T430(`long_frame_tests.gd` 286~): 200일 합성 줄로 ⑤ 99-198 창이 1막 끝(예: 60)으로 잘리지 않고 찍힘 · 34일 줄에서는 안 찍힘 ⑥ `walkfoeweek2`의 최댓값 · 첫날(손으로 셈한 값) · 198일 앞에서 끝나는 줄은 0줄.
- 골든은 `walk,` · `digest` 줄만 담아 이 줄들에 움직이지 않는다(계획을 쓸 때 `story_walk_500.txt`에 `walkfoe` 0줄).

### 2823. BACKLOG의 처리(**메인이 대신 고름**)

- 닫음: 092-5(2821), 094-2(2817 — 거절 손은 S2로 건너뜀), 085-4(계획을 쓸 때 채워져 있음 — 근거 절).
- 글 몫만: 096c-1(이네스 · 가스파로 S2 첫 문단이 8단의 까닭을 다시 줌 — 38~78일차의 틈은 판 S-L-1 ④의 답 그대로 열어 둠).
- 넘김: 096d-1 · 096d-2 → 103(상대 02 · 03은 오르솔라 · 비토리오 자리), 096d2-2 → c6 닫음 · c7은 112(2818).
- 다시 잼(W의 수를 줄 끝에 덧붙이고 고름은 113): 096-2(04) · 080-4(08) · 080c-7(01) · 083-2(12 — 체칠리아는 의뢰인이라 `walkfoe` 밖, 2막 꼬리에 없음을 적음) · 085-1(13) · 068b-5(`sameopp`) · 070-4(받아 주기는 장 열쇠의 일 — 2막 꼬리에 해당 없음을 적음).
- 새 줄: 102-1(`dance_dawn` 꼬리 자리 — 113, 2820), 102-2(가스파로 S2의 조건 바꿈 후보 — 판 S-L-5, 2819), 102-3(`tail_c`의 로산나 판이 c7 하나 — 112, 2818).

### 2824. 커밋 셋 · 테스트 하나(**메인이 대신 고름**)

- C1(걷기의 2막 창 + 바탕 재기 W0) → C2(데이터 · 표 · 테스트 · 노트 S2 · 골든) → C3(재기 W · 문서). 새 테스트는 T456 하나, 나머지는 기존 테스트의 표 · 단언 고침이다(작업 0 ③의 닫힌 목록).

## 글의 초안

구현자는 글자 그대로 옮긴다. 사연 280자 · 문단 둘, 정산 56자 · 흥정 44자를 넘으면 고치지 말고 보고한다(메인이 줄인다). 사연의 둘째 줄은 `\n` 하나로 가른다(앞 파일의 꼴).

**`throw_match_s2.tres`**(이네스 — 칸은 `throw_match_s1_late.tres`를 그대로 베끼고 `excluded_flags` 줄을 지우고 `requires_flags = PackedStringArray("story.act.2")`):
- 사연: 「칙령이 오면 결투로 빚 갚을 길이 막힌다고, 오라버니가 자노비라는 귀족의 끝을 보는 판에 이름을 넣겠대요. 제가 붙들어 약속을 받았어요. 오라버니는 이어 베다 막혀도 한 박을 더 잇고, 막히면 성질을 못 이기고 크게 휘둘러요.
우리 같은 집 다툼은 법정에 낼 돈이 없어요. 끝을 안 보는 판이라도 남아야 해요. 이 판에서 한 번 이기면 그 판엔 안 간대요. 이제 오라버니한테 숨기는 건 없어요. 져 주세요. 구경꾼 앞이라 봐준 티가 나면 오라버니가 웃음거리가 돼요. 몇 번은 막고 받아쳐 주시고요.」
- 해냄: 「오라버니가 이긴 판 얘기만 해요. 그 판엔 안 간대요. 이젠 제 얘기도 해 볼까 봐요.」(괄호는 옮기지 않음 — S3 "처음으로 저를 위한 의뢰"의 복선, 검토 비차단 제안 받음)
- 부분: 「지기는 지셨는데 구경꾼들이 수군대요. 오라버니가 그 판에서 제대로 이기겠대요. 보수는 덜게요.」
- 못 해냄: 「오라버니가 그 판에 이름을 넣으러 간대요. 부탁드린 건 이게 아니에요. 보수는 못 드려요.」
- 거절: 「…그렇지요. 오라버니는 제가 어떻게든 붙들어 볼게요.」
- 흥정 받음: 「그 값에 해요. 대신 구경꾼 눈에 티가 나면 안 돼요.」 / 흥정 거절: 「그 값은 어려워요. 처음 값으로 해요. 덤도 줄여야겠어요.」

**`throw_bet_s2.tres`**(가스파로 — `throw_bet.tres`를 베끼고 `excluded_flags` 줄을 지우고 `requires_flags = PackedStringArray("story.act.2")`):
- 사연: 「칙령 소문에 광장 판이 말랐소. 남은 판돈은 죄다 바르톨로 그 녀석이 진다에 몰렸소. 지면 빚에 몰려 자노비라는 귀족의 끝을 보는 판에 이름을 넣을 거요. 그자는 베다 끊고 칼을 고쳐 쥐어 한 박을 더 잇고, 막히면 성질을 못 이기고 크게 휘두르오.
나는 처음으로 한 푼도 안 걸었소. 그 녀석이 이기면 판 몫으로 빚이 덜어지오. 몰린 판을 뒤집는 짜고 치기요, 알고 하는 부탁이오. 져 주시오. 티가 나면 판이 엎어지니 몇 번은 막고 받아쳐 주시오.」
- 해냄: 「판이 뒤집혀 다들 이를 가오. 그 녀석은 빚을 덜었고, 나는 한 푼도 못 벌었소. 개운하구려.」
- 부분: 「지긴 졌는데 연기가 서툴렀소. 판에서 수군대오. 당신 몫도 그만큼 깎이오.」
- 못 해냄: 「판대로 그 녀석이 졌소. 빚에 몰려 그 판에 이름을 넣으러 갔소. 몫은 없소.」
- 거절: 「허, 제 몫 없는 부탁은 칼잡이도 마다하는군.」
- 흥정 받음: 「좋소, 그 값에 하지. 내 주머니에서 나가는 돈이오.」 / 흥정 거절: 「허, 내 몫도 없는 판이오. 처음 값이오. 덤은 줄어들 줄 아시오.」

**`milliner_hold_s2.tres`**(클라라 — `milliner_hold.tres`를 베끼고 `excluded_flags` 줄을 지우고 `requires_flags = PackedStringArray("story.act.2")`, 흥정 줄은 same_as처럼 두지 않음):
- 사연: 「칙령이 조합의 대리 겨룸까지 막는다는 말에, 건너편 베아트리체와의 진열창 겨룸을 이번엔 제가 먼저 법도대로 청했어요. 그 여자는 처음 내민 칼이 진짜일 때가 있대요. 그 여자는 소매를 두 번 스치면 챙 베기로 위를 두 번 베요.
끝을 보지 않는 겨룸도 법도예요. 그 여자 칼을 다 받아 주고 나서 가볍게 끝내 주세요. 먼저 칼을 대면 제가 법도를 어긴 꼴이 돼요. 그렇다고 지지는 마세요.」
- 해냄: 「그 여자가 지쳐 돌아갔어요. 끝까지 안 가도 겨룸은 끝난다고들 해요.」
- 부분: 「먼저 칼이 닿았다고들 해요. 제가 법도를 어긴 꼴이 됐으니 깎을게요.」
- 못 해냄: 「그 여자가 아직 칼을 들고 서 있어요. 겨룸이 흐지부지됐네요. 보수는 못 드려요.」
- 거절: 「그래요. 겨룸은 다음 장날로 미뤄 둘게요.」

**before 셋**(`*_pre_act2.tres`): same_as 파일을 글자까지 그대로 베끼고 `requires_flags` · `excluded_flags` 줄만 `excluded_flags = PackedStringArray("story.act.2")` 하나로(⑧ 가). `throw_match_pre_act2`는 `throw_match_s1_late`의 글(096c — 8단 귀띔) 그대로다.

**노트 S2 줄**(`docs/story/characters.md` — C2에서 구현자가 그 줄 전체를 바꾼다. T424 단계 셈이 읽는다):
- `## ines` S2(68행): 「  - S2 2막: 99일차부터 2막 꼬리(tail_c2 · c4 · c5 · c7)의 이네스 자리에서 `story.act.2`가 선 손에게 같은 판 사본 `data/commissions/variants/throw_match_s2.tres`(져 주기 × 바르톨로)가 선다. 칙령이 오면 결투로 빚 갚을 길이 막힌다며 오라버니가 자노비의 끝을 보는 판에 이름을 넣으려 하고 그녀가 붙들어 약속을 받는다(이 판에서 한 번 이기면 그 판엔 안 간다) — "우리 같은 집 다툼은 법정에 낼 돈이 없어요, 끝을 안 보는 판이라도 남아야 해요"(칼을 싫어하던 그녀가 끝을 보지 않는 판을 지키는 쪽의 말을 한다). 몰래 짜던 판이 아니라 오라버니가 아는 판이다 — "이제 오라버니한테 숨기는 건 없어요"(S1 해냄 손에게는 대련 뒤의 이어짐, 못 해냄 · 거절 손에게는 처음 털어놓음), 봐준 티 없이는 구경꾼 앞에서 오라버니가 웃음거리가 되지 않게 하려는 것이다. 해냄 한마디 "이젠 제 얘기도 해 볼까 봐요"가 S3의 복선. 1막 매듭을 거절했거나 못 만난 손도 막 표시로 닿는다(094-2). 2막 전 손은 그 자리에서 같은 판 `data/commissions/variants/throw_match_pre_act2.tres`(096c의 늦은 사본 글)를 본다. 첫 문단이 바르톨로 8단의 박을 다시 귀띔한다. sister_hat 자리(c1 · c3 · c6)는 S1 그대로(102 2816 · 2817). 〔판〕」
- `## clara` S2(82행): 「  - S2 2막: 99일차부터 2막 꼬리 c3 · c6의 클라라 자리에서 `story.act.2`가 선 손에게 같은 판 사본 `data/commissions/variants/milliner_hold_s2.tres`(버티기 × 베아트리체)가 선다. 칙령이 조합의 대리 겨룸까지 막는다는 말에, 법도를 피하던 그녀가 진열창 겨룸을 제가 먼저 법도대로 청하고 "끝을 보지 않는 겨룸도 법도예요"라 한다. 첫 문단이 베아트리체 7단("처음 내민 칼이 진짜일 때")을 `knot.lace` 밖 손에게도 귀띔한다. 2막 전 손은 같은 판 `data/commissions/variants/milliner_hold_pre_act2.tres`를 본다. c6은 로산나 문 자리 대신 이 자리다 — c7의 문 자리 S2는 112(102 2818). 〔판〕」
- `## gasparo` S2(96행): 「  - S2 2막: 99일차부터 2막 꼬리 c1 · c3 · c4 · c6의 가스파로 자리에서 `story.act.2`가 선 손에게 같은 판 사본 `data/commissions/variants/throw_bet_s2.tres`(져 주기 × 바르톨로)가 선다. 칙령 소문에 광장 노름판이 마르고 남은 판돈이 "바르톨로가 진다"에 몰리자(지면 빚에 몰려 자노비의 끝을 보는 판에 이름을 넣는다), 그가 처음으로 한 푼도 걸지 않고 그 녀석 편에서 몰린 판을 뒤집어 달라 한다 — "몰린 판을 뒤집는 짜고 치기요, 알고 하는 부탁이오"(제 몫 없는 짜고 치기라 궂은일 셈은 S0과 같다. 속의 필요 — 제가 걸었던 사람이 서는 것을 보는 것 — 가 판돈의 말 없이 드러난다). 2막 전 손은 같은 판 `data/commissions/variants/throw_bet_pre_act2.tres`를 본다. 결과로 갈리는 S2는 103으로(102 2819). 〔판〕」
- `## bartolo` S2(53행): 「  - S2 2막: 칙령이 결투로 빚 갚을 길을 막자 그가 자노비의 끝을 보는 판에 이름을 넣으려 한다 — 이네스의 `data/commissions/variants/throw_match_s2.tres`(누이가 붙듦)와 가스파로의 `data/commissions/variants/throw_bet_s2.tres`("진다"에 몰린 판)의 사연이 말하고, 두 판의 상대로 선다. 99일차부터 2막 꼬리(102). 〔판〕」

## 작업 목록

구현은 Sonnet 구현자가 한다(묶음 하나에 새로 하나 — 경로 · 계획 버전 · 앞 묶음의 diff 요약을 넘긴다). 메인은 diff를 보고 `tests/check.ps1`을 전경으로 돈다. 걷기 · 골든 쓰기처럼 check 밖의 Godot 부름은 verifier(차례 `story-096e2` — 메인이 먼저 `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-096e2\tests\wait_turn.ps1 -Name story-096e2 -MaxWaitSec 0`을 백그라운드로 걸어 TURN을 받고 같은 이름을 넘긴다, 끝나면 실패해도 `-Release`, 폴링 · `sleep` 금지, 출력은 스크래치패드의 UTF-8 파일).

- **확인 한 줄**: `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn story-096e2 -Budget 450`(작업 나무에서, timeout 600000). `CHECK: PARTIAL`이면 같은 명령을 다시. 기대 요약은 묶음마다 아래에.
- **구현자에게 줄 것**: 불러온 자원은 고치지 않는다. 새 이름은 Grep해 겹치지 않게. `.tres`의 `load_steps`(= ext_resource 수 + sub_resource 수 + 1)와 id를 맞추고 1행을 `load_steps=NN format=3`(띄어쓰기 하나)로. 새 파일은 본뜰 파일의 칸 차례를 따른다. Edit로 작게 고치고 다시 Read하지 않는다. 작업 나무 밖은 고치지 않는다. 떨어진 단언은 고치지 말고 보고한다. 글은 "글의 초안"을 글자 그대로. 찍는 줄의 꼴은 바꾸지 않는다. 범위 밖은 보고만. 30KB 넘는 파일(`week2_frame_tests.gd` · `character_tests.gd` · `chain_tests.gd` · `characters.md` 등)은 Grep으로 자리를 찾아 그 범위만 읽는다.

### 작업 0 — 바탕(메인)

| # | 할 일 | 결과 |
|---|---|---|
| ① | `git status`가 깨끗하고 가지가 `story-102`(f284844에서 냄)인지, 다른 가지 · 작업 폴더에 102의 진행분이 없는지(`git branch -a --list "*102*"`) 보고 바탕 커밋 `<B>`를 적는다. 믿는 바탕 k1-199fc08 | `<B>` |
| ② | Grep(`docs/` 밖): 결정 2816~2824(`docs/DECISIONS.md`), `"T456"`, `tail_c` · `TAIL_C_FROM` · `throw_match_s2` · `throw_match_pre_act2` · `throw_bet_s2` · `throw_bet_pre_act2` · `milliner_hold_s2` · `milliner_hold_pre_act2` · `s2_same_duel` · `walkfoeweek2` · `99-198` · `ACT2_FOE_WINDOW` — 계획을 쓸 때 모두 0. 2760의 문: `data/`에 `provoke_condition` · `sequence_condition`이 있음(계획을 쓸 때 `bet_head` · `draper_gown`) → 보고에 "문 열림 — 102는 같은 판 사본이라 새 종류 0". `docs/BACKLOG.md`에서 092-5 · 094-2 · 096c-1 · 096d-1 · 096d-2 · 096d2-2 · 085-4 · 096-2 · 080-4 · 080c-7 · 083-2 · 085-1 · 068b-5 · 070-4 줄을 다시 읽는다(097 "넘겨받은 몫의 자리") | 모두 0, 겹치면 다음 빈 번호 · 이름 |
| ③ | 고칠 테스트의 닫힌 목록 — Grep(`tests/`): `"throw_bet.tres"` · `"throw_match_s1_late.tres"` · `"milliner_hold.tres"` · `milliner_hold_pre_mask` · `DOOR_SLOTS` · `_door_day` · `tail_b` · `TAIL_B_FROM` · `begins_with("tail_` · `SCHEDULE_PAIRS` · `== 145` · `ROW_COUNT` · `KNOWN_SHORT` · `dance_dawn` · `foe_week_lines`. 계획을 쓸 때 안 것: `story_tables.gd` 140~153 · `week2_frame_tests.gd` 35 · 426~461 · 693~814 · 900~901 · 1370~1423 · 1428~1668, `long_frame_tests.gd` 250~281 · 286~, `character_tests.gd` 17~26 · 944~953 · 969~1007 · 1166~1194, `chain_tests.gd` 496~519 · 1401~1410 · 1485~1495, `stage6_tests.gd` 184~204, `score_script_tests.gd` 19 · 163 · 197~200 · 254~257, `counter_art_tests.gd` 11 · 29(`PORTRAITS`), `stage_tests.gd` 13 · 35(`ASSIGNED`), `second_opponent_tests.gd` 162(베아트리체 명단 — 바르톨로 명단도 같은 파일에서 찾는다), `sixth_opponent_tests.gd` 232~233, 의뢰 트리 수 145(`provoke_tests.gd` 270 · `sequence_tests.gd` 193 · `timed_tests.gd` 239), `story_walk.gd` 684 · 967~1037, `story_walk_main.gd` 253~256. 의뢰 파일을 다 돌며 "어느 날 목록에도 없으면 일정 밖 표에 있어야" 같은 단언이 있는지(`dance_dawn`이 든 표) | C1 · C2에서 고칠 줄의 닫힌 목록 |
| ④ | `tests/impact.psd1`: `data/days/` · `data/commissions/variants/`의 새 파일이 고르는 단계(걷기 골든 · `storylong` 등)와 `week2_frame_tests.gd`의 조각(T456). 의뢰인 찍기(`run_client_shots.ps1`)와 UI 찍기가 의뢰 트리 · 꼬리 파일을 도는지 | C2의 `impact.psd1` 줄 · UI 기대(NEW 장 수) |
| ⑤ | 노트 줄 번호 다시 확인(`characters.md` — `## bartolo` S2 · `## ines` S2 · 나오는 판 · `## clara` · `## gasparo` · `## beatrice` 나오는 판) | C2의 노트 자리 |

### C1 — 걷기의 2막 창(구현자 A) + 바탕 재기 W0(verifier)

| # | 파일 | 할 일 |
|---|---|---|
| ① | `tests/story_walk.gd` | 2822 — `ACT2_FOE_WINDOW`, `foe_lines`의 끝에 그 창(1막 끝으로 자르지 않음), 새 함수 `foe_week_window_lines`. 머리 주석은 한 줄씩(까닭: 1막 창은 1막 끝까지라 2막 꼬리를 못 잼 — 102 2822) |
| ② | `tests/story_walk_main.gd` | 256행 곁에서 `foe_week_window_lines(hand, rows, 99, 198)`의 줄을 같은 출력으로 |
| ③ | `tests/long_frame_tests.gd` | T430 ⑤ ⑥(2822)과 이름 칸 한 구절 |

- **확인**: check 한 줄 → `CHECK: OK`. 기대: tests 수 그대로 ALL PASS(T430 포함), 걷기 골든 넷 · OLD14 SAME. `git diff --stat <B> -- scripts/ data/` → 빈다. 커밋 C1.
- **W0 — 바탕 재기**(verifier, C1 커밋 뒤): `tests\run_story_walk.ps1 -Mode base -Long -Hands always,half,halfb,fail,failhurt,declinekey` → UTF-8 파일. 메인이 손마다 `walkfoe,<손>,99-198,…`(상대별 수) · `walkfoeweek2` · `walksum`의 `sameopp=` · `bandact,<손>,2,…` 첫날을 표로 옮겨 둔다(`tail_b`가 99일차 뒤에도 도는 바탕 — C3 W와 견줄 값). `walkfoeweek2`가 7인 상대가 있으면 그 상대 · 손 · 첫날을 적는다(2816의 자리는 그대로 — 판정은 C3 W).

### C2 — 데이터 · 표 · 테스트 · 노트 S2 · 골든(구현자 B + 구현자 C + verifier)

| # | 누가 | 파일 | 할 일 |
|---|---|---|---|
| C2a | 구현자 B | `data/commissions/variants/` 새 여섯: `throw_match_pre_act2` · `throw_match_s2` · `throw_bet_pre_act2` · `throw_bet_s2` · `milliner_hold_pre_act2` · `milliner_hold_s2` | 2817 · "글의 초안" |
| C2b | 구현자 B | `data/days/tail_c1~7.tres`(새 — `tail_bK`를 베낌) | 2816 · 2817 · 2818의 자리 바꿈만: c1 · c3 · c4 · c6의 `throw_bet` · `throw_bet_s1_kept` · `throw_bet_s1_failed` 셋 → `throw_bet_pre_act2` · `throw_bet_s2`, c2 · c4 · c5 · c7의 `throw_match_s1_late` · `throw_match_s1_kept` · `throw_match_s1_failed` 셋 → `throw_match_pre_act2` · `throw_match_s2`, c3의 `milliner_hold` · `milliner_hold_s1_done` → `milliner_hold_pre_act2` · `milliner_hold_s2`, c6의 `milliner_hold_pre_mask` · `clara_mask` · `clara_mask_s1_kept` · `clara_mask_s1_failed` → `milliner_hold_pre_act2` · `milliner_hold_s2`. 자리(목록의 몇째)는 바뀐 묶음이 있던 자리 그대로, 쓰지 않게 된 ext_resource는 지운다. `base_guests` 그대로 |
| C2c | 구현자 B | `data/day_schedule.tres` | ext_resource `tc_1~7`을 `tb_7` 줄(54행) 뒤에, 1행 `load_steps`를 +7로 하고 띄어쓰기를 고침(`load_steps=NN format=3`). `days`의 99~518번째 칸(배열의 99번째 원소부터 420개)을 `ExtResource("tc_K")`(K = (n − 15) % 7 + 1)로 — 1~98번째는 글자까지 그대로. 손으로 420칸을 치지 말고 Edit의 old/new로 그 줄(약 10KB)을 다시 쓰지도 않는다 — 스크래치패드의 PowerShell 한 토막이 파일을 읽어 `days` 줄을 짓고 직접 쓴다(`[IO.File]::WriteAllText(<경로>, <글>, (New-Object Text.UTF8Encoding($false)))` — BOM 없이). 쓰기 전에 토막이 견준다: 앞 98칸이 옛 줄과 글자까지 같음 · 칸 수 518 · 99번째 칸이 `ExtResource("tc_1")`. 하나라도 어긋나면 쓰지 않고 보고한다. ext_resource · `load_steps`는 Edit로 |
| C2d | 구현자 B | `data/commissions/variants/dance_dawn.tres` | 2820 — 끝에 `requires_flags = PackedStringArray("zanobi_met")` |
| C2e | 구현자 C(새로) | `tests/story_tables.gd` · `tests/week2_frame_tests.gd` · `tests/long_frame_tests.gd` · `tests/character_tests.gd` · `tests/chain_tests.gd` · `tests/stage6_tests.gd` · `tests/impact.psd1` | 2821 전부(표 셋 줄 · `TAIL_C_FROM` · `_door_day` 막 문 · T426 ⑧ `s2_same_duel` · `_same_duel_base` 두 번 거침 · `_without_same_duel_copies` · `SCHEDULE_PAIRS`와 `day_` 건너뜀 · T189 ③ · T420 ② ③ ④ · T409 · T428 · T429 · T456(목록의 T409 줄 뒤에 한 줄) · `KNOWN_SHORT`의 clara · gasparo · ines 세 줄 지움 · `impact.psd1`(작업 0 ④)) |
| C2f | 구현자 C(같은 호출) | `tests/score_script_tests.gd` · `tests/counter_art_tests.gd` · `tests/stage_tests.gd` · `tests/second_opponent_tests.gd` · `tests/sixth_opponent_tests.gd` · 트리 수 셋 · 작업 0 ③의 나머지 명단 | T490 여섯 줄(아래) · `ROW_COUNT` 130 → 136, `PORTRAITS`(ines · gasparo · clara 각 둘), `ASSIGNED`(court 둘 · alley 넷), 바르톨로 · 베아트리체 명단에 새 파일, 트리 수 145 → 151 |
| C2g | 구현자 C(같은 호출) | `docs/story/characters.md` | "글의 초안"의 노트 S2 줄 넷을 그 줄 전체로 바꾸고, 나오는 판(ines · clara · gasparo — 제 S2 · before, bartolo — "꼬리에서 상대로만"에 `throw_match_s2` · `throw_bet_s2` · 두 before, beatrice — 같은 자리에 `milliner_hold_s2` · `milliner_hold_pre_act2`)에 경로를 더한다 |
| C2h | verifier | `tests/golden/` 넷 | 아래 "골든 다시 쓰기" |

- **T490 여섯 줄**(`score_script_tests.gd` — 같은 판이라 same_as의 사건 · 띠를 경로만 바꿔 씀, 2553의 꼴): `throw_match_s2` · `throw_bet_s2`는 `THROW_PATH`의 해냄(95) · 실수(65) 두 줄과 같은 사건(254~257행), `milliner_hold_s2`는 `milliner_hold_s1_done`의 `held` 100 · `rash` 45 두 줄(163~164행). before 셋은 줄이 없다. 머리 주석 한 줄(102의 같은 판 S2 — 결정 2817). 띠가 다르면 구현자는 고치지 말고 보고한다.
- **먼저 check**(골든 쓰기 전): check 한 줄 → 기대는 걷기 골든 단계만 DIFF, 나머지 ALL PASS(T456 포함). 다른 것이 떨어지면 C2a~C2g를 고친다.
- **골든 다시 쓰기**(verifier, 한 번에 하나): ⓐ `tests/golden/`의 넷(`story_walk_100.txt` · `tale_walk_100.txt` · `tale_walk_100_nostory.txt` · `story_walk_500.txt`)을 스크래치패드 `gold102\before\`에 베낌 ⓑ `tests\run_story_walk.ps1 -Mode base -WriteGolden` ⓒ `-Mode base -NoStory -WriteGolden` ⓓ `-Mode base -Hands always -WriteGolden` ⓔ `-Mode base -Long -Hands always -WriteGolden` ⓕ `tests\golden_day_diff.ps1 -Before <스크래치패드>\gold102\before -After tests\golden -MinDay 99`(`-SkipFrame` 없이) → `golddays` 줄 넷과 `RESULT`. 기대: 넷 모두 99일차 앞 다름 0(100일 골든은 99 · 100일차만 다름). **99일차 앞이 다르면** 멈추고 메인이 까닭을 찾는다(위험 R2).
- **확인**: check 한 줄을 `-Long`과 함께(`... -Budget 450 -Long`) → `CHECK: OK`. 기대: tests +1(T456) ALL PASS, `INFO T424`에 clara · gasparo · ines `단계 3/3`이고 `표가 낡음` · `표 밖 모자람` 0, `INFO T409`가 세 세트, 걷기 골든 넷 SAME, OLD14 · 이벤트 골든 SAME, UI는 작업 0 ④의 기대대로. `git diff --stat <B> -- scripts/` → 빈다. 커밋 C2(골든 넷 포함).

### C3 — 재기 W · 문서(verifier + 메인)

1. **W — 걷기**(verifier): `tests\run_story_walk.ps1 -Mode base -Long -Hands always,half,halfb,fail,failhurt,declinekey` → UTF-8 파일. 메인이 줄 읽기만 한다:

| 줄 | 판정 |
|---|---|
| `walkfoeweek2,<손>,<상대>,<수>,<첫날>` | 손 여섯 · 모든 상대 ≤ 6. 7이면 멈추고 메인이 고른다(위험 R1) |
| `walkfoe,<손>,99-198,<상대>,<수>` | W0과 견준 표(상대 01 · 04 · 06 · 08 · 11 · 12 · 13 · 14 · 15)를 보고서에 — 판정 없음, 2823의 빈도 줄에 덧붙임 |
| `walksum`의 `sameopp=` | W0과 견줌(068b-5) |
| `bandact,<손>,2,circuit,<첫날>,…` | 여섯 모두 101과 같다(80 · 95 · 98 · 115 · 115 · 82). 막 2 끝 줄의 `EARLY`는 무시(로드맵 245행) |
| (W 밖 — C2에서 다시 쓴 `tests/golden/story_walk_500.txt`) `digest,always,99~105,…`의 `built` | 일곱 날(c1~c7 한 바퀴)을 합쳐 `throw_match_s2` · `throw_bet_s2` · `milliner_hold_s2`가 모두 있고 `*_pre_act2`가 하나도 없다. `front`는 거른 목록의 앞 셋뿐이고 꼬리 판은 앞 셋에 져 주기를 두지 않아(T409 ⑥) `throw_*`를 볼 수 없으니 이 줄로 본다(`digest`는 always 한 손일 때만 모아진다 — `story_walk_main.gd` `only_always`) |
| `walk,fail,<날>,…`의 `front` 첫 칸 (101 · 108일차 — 99~114 가운데 c3 날, K = (n − 15) % 7 + 1) | `milliner_hold_pre_act2`. 보고서에 날 둘. 2막 전 손의 나머지(`throw_*_pre_act2` · c6의 클라라 자리)는 T456이 날 목록을 단언하므로 걷기에서 보지 않는다. 첫 칸이 클라라 판이 아니면(문 · 거름으로 밀림) 판정 없는 보고 줄로 내리고 보고서에 그 날의 `front`를 옮긴다 |

2. **문서**(메인):
- `docs/DECISIONS.md` 2816~2824 한 줄씩(실행 줄: W의 `walkfoeweek2` 최댓값 · 6장 첫날 여섯 · 골든 날 견줌).
- `docs/rules/commissions.md` 76행에 한 구절: "99~518일차는 2막 꼬리 `tail_c1~7`(102) — `tail_b`의 차례에서 이네스 · 가스파로 · 클라라의 자리 일부가 2막 문 자리(문 `story.act.2` — 문이 없으면 같은 판 before, 있으면 S2 사본)". `docs/rules/day-and-reputation.md` 18행(날의 목록)에 "99일차부터 `tail_c*`" 한 구절.
- `docs/story/characters-audit.md` 102행 → "**끝**(2026-12-…, 결정 2816~2824)", 칸 4 채움(바르톨로 · 이네스 · 클라라 · 가스파로 S2 〔판〕).
- `docs/story/characters.md`: C2 check의 `INFO T424 … 노트에 없는 판` 줄이 가리키는 경로를 그 사람의 나오는 판에(자노비가 사연에 이름으로 든 두 판 포함 — 줄이 없으면 0).
- `docs/BACKLOG.md`: 2823대로(닫음 셋 · 글 몫 · 넘김 · 다시 잼의 수 · 새 줄 102-1~3), 097 "넘김" 줄(998행)의 그 항목들 끝에 "102 끝" 표시.
- `docs/plans/097-act2-roadmap.md` 292행 102 줄에 "끝(…)" 한 구절(2막 문 자리 꼴 2816 · 가스파로 같은 판 2819 · `dance_dawn` 꼬리 113으로 2820).
- `docs/PROGRESS.md` 끝 · 보고서 `docs/reports/102-act2-tails.md`(check 요약 · 골든 날 견줌 · W0/W 표 · 빈도 줄의 2막 수 · 알림 ①~④).
- `CLAUDE.md` 9장 진행 중 ① 줄에 "102(2막 꼬리 `tail_c` · S2 ㄱ — 이네스 · 가스파로 · 클라라) 끝, 다음은 103".
- **번호가 바뀌는 커밋 앞**: `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn story-096e2 -Full -Long -Budget 450`을 OK까지(PARTIAL이면 다시). 그 뒤 `docs/HANDOFF.md` 1번 "다음은 103" 커밋, 멈춰 `/clear`를 청한다(CLAUDE.md 11장).

## 완료 기준

- 목표와 범위 1~8이 모두 확인됨: 끝의 `check.ps1 -Full -Long` `CHECK: OK`(tests +1 ALL PASS — T192 · T420 · T189 · T406 · T409 · T426 · T456 포함, 걷기 골든 넷 SAME · OLD14 SAME · 이벤트 골든 SAME), `KNOWN_SHORT`에 clara · gasparo · ines 줄 없음, C3 W 표의 판정이 모두 맞음(`walkfoeweek2` ≤ 6 · 6장 첫날 여섯 그대로), `golden_day_diff -MinDay 99`의 99일차 앞 다름 0, `git diff --stat <B> -- scripts/` 빈다, `git diff --stat <B> -- data/days/tail_b* data/days/day_*` 빈다.

## 위험

- **R1 — `walkfoeweek2` 7**: 굴리엘모(07)는 `tail_b`에서 이미 일곱 꼬리 가운데 여섯의 앞 셋에 선다(b2~b7). 머리 판이 c1 날에 07을 앞 셋에 세우면 7이 된다. W0에서 이미 7이면 2816 탓이 아니다 — 메인이 그 상대가 앞 셋에 서는 `tail_c` 하나에서 그 판을 넷째 뒤로 옮기는 덧고침(T406 ③ ④ · T456을 다시 봄)을 고르거나 113으로 넘긴다(완료 기준을 바꾸면 사용자 알림).
- **R2 — 99일차 앞이 다름**: `tail_b*` · 머리 날 파일 · S1 파일이 0줄이고 새 의뢰는 99일차 뒤의 목록에만 있으니 99일차 앞은 같아야 한다. 다르면 `day_schedule.tres` 232행의 앞 98칸이 바뀌었는지부터 본다.
- **R3 — 2막 전 손의 6장 첫날**: c6에서 `knot.carnival` 손의 판이 로산나 → 베아트리체로 바뀌어 99~114일차의 해낸 수가 달라질 수 있다. 6장은 늦어도 115라 fail · failhurt의 첫날은 115 그대로여야 한다. 다르면 멈춘다.
- **R4 — 조합 셈의 새는 곳**: `_same_duel_base`가 두 번 거치지 않으면 (져 주기, 01)이 셋째 단위가 되어 T404 ①이 떨어진다. 데이터가 아니라 그 함수를 고친다.
- **R5 — 글 길이**: 초안은 손으로 센 값(사연 203~226자)이다. 넘으면 메인이 첫 문단의 앞 구절을 줄인다.
- **R6 — 452칸의 손 고침**: `days` 줄을 손으로 고치면 칸이 밀린다. C2c의 토막과 T420 ② · T189 ②가 잡는다.

## 규칙 갈래에 알릴 파일

규칙 갈래(R09 — 작업 폴더 `bravi-r02b`)가 이 가지를 받을 때 부딪칠 곳. C3 보고서와 HANDOFF에 적는다.

- 데이터: `data/day_schedule.tres`(99~518칸 · ext_resource 일곱), `data/days/tail_c1~7.tres`(새 — 규칙 갈래가 `tail_b*`의 판에 덧조건을 얹으면 `tail_c*`의 같은 판에도), 새 의뢰 여섯(same_as가 규칙 갈래에서 바뀌면 before · S2의 판 칸도 같이 — T426 ⑧이 잡는다), `dance_dawn.tres`의 문.
- 표: `tests/story_tables.gd`(`DOOR_SLOTS` 셋 줄 · `TAIL_C_FROM`), `tests/score_script_tests.gd`(T490 여섯 줄 · `ROW_COUNT` 136), 의뢰 트리 수 151, `week2_frame_tests.gd`(`SCHEDULE_PAIRS` · T456), `long_frame_tests.gd`(T420), `story_walk.gd`(2막 창).
- 골든: 걷기 골든 넷(99일차~).

## 103 · 112 · 113에 넘기는 것

- **103**: 같은 꼴(2816 — 문 `story.act.2`의 문 자리 · 같은 판 S2 · `s2_same_duel`)로 에밀리오 · 오르솔라 · 비토리오. 096d-1(02 브루노 · 03 로렌초의 까닭 — 오르솔라 `legs_only` · 비토리오 `first_blood_usurer` 자리의 S2 첫 문단), 096d-2(`first_blood_usurer_pre_exam` 문 자리), **결과로 갈리는 사람 하나**(2819 — `story.end.circuit.*`로 가르는 사본 둘). `tail_c`의 자리 표는 이 계획 2817.
- **112**: c7의 `milliner_hold_pre_mask` 문 자리(096d2-2의 남은 반)와 로산나의 `clara_mask` 둘째 사본(096e3-1 ㉠)을 함께 — `tail_c`에서 로산나 판은 c7 하나(2818).
- **113**: `dance_dawn`의 꼬리 자리(2820 — 138일차 뒤 세트 또는 T409 ④의 새 얼굴 갈래), 둘째 세트 `tail_c2*`, 빈도 줄 일곱의 고름(2823 — C3 W의 2막 수), 가스파로 S2의 조건 바꿈 후보(102-2).
