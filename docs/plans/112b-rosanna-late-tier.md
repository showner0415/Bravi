# 계획 112b — 2막 늦은 단 ㄱ 둘째: 로산나의 첫 늦은 단 "새 가면"과 c7 문 자리 다시 짜기

- 계획 번호: 112b(112의 덧계획) · 버전 **v1.1** · 2026-12-14 — v1.1 고침(메인): tech T1 — 2939에 "6단 ⑤의 표본" 줄(6단의 `TELL_COUNT` 120 · 바닥 비율 그대로 · 데이터는 안 고침), 확인 ①의 T414 갈래는 그 줄을 따른다(T414 ⑤의 6단이 떨어지면 2938의 셈 · 칸이 아니라 2939의 표본부터)
- 개발 단계: 6단계 뒤 메인 스토리 묶음(진행 중 ①). 로드맵 `docs/plans/097-act2-roadmap.md` 182행(11 로산나 ㉠ 길) · 302행(112 줄). 메인이 대신 고르는 묶음이다.
- 작업 폴더 `C:\godot\bravi-096e2`, 가지 `story-112`(HEAD `95a9bf0` — 112 끝). 믿는 바탕은 `check.ps1 -Long` OK(k1-f6d3b30). 차례 이름 `story-112`. **모든 경로는 이 폴더 기준.**
- 번호: 결정 **2937~2948**. 새 테스트 ID 0(다음 빈 번호 T467은 그대로). 의뢰 트리 189 → **192**, T490 `ROW_COUNT` 206 → **208**, `day_schedule.tres` `load_steps` 295 → **297**, UI 185 · fast 438 그대로.

## 사용자에게 물을 것

- **없다(막는 것 0).** 단계를 넘지 않는다(097 안).
- 사용자 결정(막지 않음 — 메인이 대신 고름, 모두 되돌리기 쉬움):
  - **2937 소식의 자리**: 112가 넘긴 "8장 뒤 소식"은 지금 8장 `league`가 일정의 마지막 장이라 `news_problems` ④가 막는다(`scripts/story/story_text.gd` 396~397행). `scripts/` 0줄을 지켜 **7장 `purse` 뒤 `wait_days` 15**(가장 이른 손 123일차 — 단 다음 날)로 둔다. 9장이 서면 옮길지는 BACKLOG 112b-2.
  - **2938 6단 "새 가면"**: 로산나의 검술 꼴(T414 — 같은 예비 · 같은 이름 · 첫 칸마다 휩쓸기 하나와 이어 베기 하나 · 둘째 칸이 갈림 · 오른 상단 안 씀)을 그대로 지키고, **셋째 첫 칸(왼 아래)에서 갈리는 쌍**을 더한다. 공격 이름은 "가면 놀이" 그대로(T414 ① — 이름까지 같은 예비가 그녀의 놀이다), "새 가면"은 단의 이름으로 문서에만 쓴다.
  - **2942 · 2943 c7의 문**: 문 후보 둘 가운데 `story.open.league`는 쓸 수 없다 — 장이 열릴 때 서는 표시는 `story.open.<장>.<첫날>.<갈래>`이고 장이 끝나면 지워진다(`scripts/story/story_line.gd` 4 · 33 · 452행). 그래서 2막 사본의 문은 **`knot.inn`**(121일차 `inn_3`가 결과와 상관없이 남김 — 문이 서는 날이 곧 단의 날 122).
  - **2941 소문 둘을 `carnival_kept`로 가른 소식 둘**(107 2873 피포의 꼴): 둘 다 "놀이를 새로 짰다"를 공통의 까닭으로 싣는다 — 단은 결과로 갈리지 않고 까닭은 어느 손에도 참이다(2171 · 2635의 "한 줄로 묶음"을 이렇게 읽음).
- 알릴 것: **다음은 113(번호가 바뀜)** — C4 커밋 앞에 `-Full -Long` OK, HANDOFF 1번을 "다음은 113"으로 고쳐 커밋하고 멈춰 `/clear`를 청한다.

## 근거

- **몫의 원본**: 112 계획 `docs/plans/112-act2-late-tiers-a.md` 2924(49행 — 112b = 11 로산나 6단 122일차, c7 문 자리 · 2막 사본 · 소식 둘, 문 후보 둘) · 2928(까닭은 모든 결과에 참 · 093-6). 097 182행(㉠ 길 — 2막 매듭 + `clara_mask` 둘째 사본, 그 사본의 첫 문단이 까닭). BACKLOG 096e3-1(878행) · 102-3(1052행) · 103-2(1055행) · 096d2-2(866행) · 096d-2(861행) · 093-6(750행) · 112-3(1101행) · 112-4(1102행 — 같은 칸 되풀이 고리의 비킴).
- **본뜰 꼴**: 112 v1(작업 0 · C1a/C1b · 확인 ① · V1 · V2 · V2b · P1 · 사다리 · 문서, 띠 2930 · 골든 2931). 112 보고서 `docs/reports/112-act2-late-tiers-a.md` 90행(T122 — 같은 칸 · 같은 높이에 고리 셋이 쌓이면 상단에서 밀착 때 아래 칸으로 넘음, 2936)과 74행(같은 칸 되풀이 고리 둘은 포개져 보임). 107 2873(소식 둘의 꼴 — `data/story/news/pippo_sign_kept.tres` · `pippo_sign.tres`).
- 데이터 · 코드로 확인한 것(트리 `95a9bf0`):
  - **로산나** `data/opponents/opponent_11.tres`(`load_steps=56`): 단 다섯 — 1단 + `tier_2`~`tier_5`(25 · 28 · 31 · 34일차, 532~550행), `[resource]` 552행, `tiers` 583행. 5단 고유 뿌리 `sp4`(513행 — 왼 상단 (0,[0]) 휩쓸기, 예비 1.0 · 회수 1.2 · `is_big` · 무게 2, 사슬 `sw_01` · `sw_12` · `sw_22`, 변주 `cp4` 403 · `sq4` 457 · `cq4` 421). 이어 베기 길(`cp4` · `cq4`)은 회수 0.8 · `tell_hint` "박마다 받아라" · 둘째는 늘 `ct_11`(가운데 허리). 걸음: 휩쓸기 `sw_*` 235~305행(0.6), 이어 베기 `ct_*` 307~365행(0.65). 지금 쓰는 첫 칸은 왼 상단 (0,[0])과 오른 하단 (2,[2]) 둘.
  - **그녀의 꼴을 박은 테스트** `tests/eleventh_opponent_tests.gd`: T413 — `FROM_DAYS` 25행 `[25, 28, 31, 34]`, `TIER_NAMES` 27~33행(단마다 공격 이름), 122행 `tier_count() != 5`, 128~130행 날 → 단, 131행 `style_label`, T113은 `_limit_errors`(214행 → `tenth_opponent_tests.gd` 193행 — 예비가 줄지 않음 · 읽을 양이 늘어남 · 기본과 고유 가운데 한쪽만 바뀜). T414 — ① 모든 고유 길의 예비 포즈 · 팔 · 시간 · 색 · **이름**이 같다(362~378행), ② 첫 칸으로 묶으면 묶음마다 휩쓸기 하나 · 이어 베기 하나 · 둘째 칸이 다르다 · 휩쓸기 수 = 이어 베기 수(382~419행), ③ 이어 베기만 "박마다 받아라"(423행), ④ 오른 상단 (2,[0]) 안 씀(318행), ⑤ 코어로 잰 길별 뽑힘(`TELL_TIERS` 46행 `[0, 1, 3]`). 버릇 반응 (1,[0]) → (1,[2])는 어느 길의 부분열도 아니다(201행, 1656a).
  - **표 · 테스트**: `LATE_TIERS`(`tests/story_tables.gd` 190행, 열두 줄 — 11 없음, 189행 주석 "opponent_11(결정 2635 — 2막 097이 정한다)"). T427(`tests/character_tests.gd` 1341~1395행 — `ladder_max` 기본 16, 로산나의 사다리 끝은 34). T409 ④(`tests/week2_frame_tests.gd` 1653~1658행 — 상대의 `LATE_TIERS` 줄 수만큼 끝 단에서 뺌, 손댈 것 없음). **T196 · `style_tests.gd`의 날 표는 01~09뿐이라 11 줄이 없다**(그녀의 날 표는 위 T413).
  - **봇**(`tests/verify.ps1`): 11을 `last`로 재는 단계 — `rosamask` · `rosamaskwrong` · `rosamaskread`(311~313행, `clara_mask` — 34일차부터의 판), `awning` · `awningwrong`(432 · 433행, `draper_awning` — 63일차). 306 · 416행 주석. `tierclean` · `tierwrong`(141 · 142행)은 모든 상대를 잰다(`run_duel_stats.ps1` 39행). `rosa` · `rosaparry` · `rosaread` · `rosahead`는 단을 박아 둠(1~5). `inn_3` · `marketday_2` · `porter_stage`는 봇 단계가 없다(대본 채점 줄).
  - **그녀가 122일차 뒤 서는 판**: ㉡ `chains/inn_3`(121 — 매듭, `sets_flags` `knot.inn`, 모든 결과), ㉣ `chains/marketday_2`(150, 실비오 합쇼체), 꼬리 `tail_c7`의 `clara_mask` 묶음(`knot.carnival` 손만 — c7은 105 · 112 · 119 · 126 · 133 · 140 …일차).
  - **c7**(`data/days/tail_c7.tres`, `load_steps=17`): 자리 여섯 — ① `bet_head` ② `first_blood_usurer_pre_exam`(excluded `[knot.masterpiece]`) · `usurer_exam`(requires `[knot.masterpiece]`, 마르치아) ③ `legs_only` 2막 셋 ④ `milliner_hold_pre_mask`(excluded `[knot.carnival]`) · `clara_mask`(requires `[knot.carnival]` · excluded `[clara_mask_done]`) · `clara_mask_s1_kept`(requires `[clara_mask_kept, knot.carnival]`) · `clara_mask_s1_failed`(requires `[clara_mask_done, knot.carnival]` · excluded `[clara_mask_kept]`) ⑤ `throw_match` 2막 둘 ⑥ `draper_apron` 2막 둘. 그래서 지금 2막 손 가운데 문이 없는 손은 c7의 ② · ④에서 1막 글(S0)을 본다 — 102-3 · 103-2 · 096d2-2. 2막 S2는 `milliner_hold_s2`(requires `[story.act.2]`) · `first_blood_usurer_s2`(같음)가 c3 · c6에만 선다.
  - **c7의 머리 날 파일**(꼬리 목록을 실은 날): `data/days/day_105` · `day_119` · `day_133` · `day_140` · `day_154` · `day_168.tres`.
  - **문 자리 테스트**: `DOOR_SLOTS`(`story_tables.gd` 157~180행 — 2271 줄 159~160 · 2560 fbu 줄 163~164). `character_tests.gd` ⑧ — `door_problems` 964~985(before의 excluded는 `[문]` 하나), `door_placement_problems` 988~1002(S0은 before 바로 뒤), 1165~1211(표 돌기 · 어김). `week2_frame_tests.gd` — `_flag_sets` 712~785, `_door_day` 813~825(이야기의 `sets_flags`면 그 `from_day` + 1 → `knot.inn`은 122), `_flags_stand` 829~840, T409 ⑤ 1668~1683(문을 요구하는 꼬리 판은 표에 든 것만, 그 문의 날부터 머리 날 목록에 든다), `_door_slot_of` 1690~1697, `_folded_copies` 1727~1743. 같은 판 사본의 등록: `chain_tests.gd` `_same_duel_base` 502~, `stage6_tests.gd` 197~205.
  - **파일 이름을 박은 표**(새 사본이 들어갈 곳 — 짝의 이름으로 Grep): `second_opponent_tests.gd` 162(06) · 168(03) · 178(11), `sixth_opponent_tests.gd` 232~233, `stage_tests.gd` 42~45, `counter_art_tests.gd` 34~39, `audio_tests.gd` T6173 `sly` 1360~1375(`clara_mask` 묶음은 `mus_duel_sly`), `score_script_tests.gd`(`ROW_COUNT` 19행 — before · 같은 글 사본은 줄이 없다, 189행 주석).
  - **소식**: 규칙 `news_problems`(`story_text.gd` 368~ — 글 60자 · 한 문단, `after_chapter`가 마지막 장이면 안 됨, `wait_days` 1 ~ 다음 장 `min_day` − 이 장 `min_day` − 2, 열쇠가 다시 오는 날이면 안 됨). 장: 7장 `purse` `min_day` 108 · 8장 `league` 136(마지막). 7장 뒤 소식은 `league_talk` 6 · `yard_gate` 18. 소식 칸은 `data/day_schedule.tres` `news` 배열.
  - **로산나 노트** `docs/story/characters.md` 234~247행(S1 241 · S2 242 "〔노트만 → 112b〕", 칼과 사연 246, 나오는 판 247). 클라라 82행 · 비토리오 183행이 "c7은 112"를 적고 있다.

## 목표와 범위

이번 작업으로 확인할 결과:

1. **로산나가 122일차부터 6단 "새 가면"** — 같은 가면 예비(1.0초)에서 갈리는 첫 칸이 둘에서 **셋**(왼 아래가 더해짐)이 되고, 그 첫 칸에서도 휩쓸기 길과 이어 베기 길이 갈린다. 121일차 `inn_3`의 정산 한마디가 하루 먼저 비추고, 7장 뒤 소식 둘(가장 이른 손 123일차) · 150일차 `marketday_2` 첫 문단 · c7의 2막 사본 `clara_mask_s2` 첫 문단이 잇는다.
2. **`LATE_TIERS`가 1막 늦은 단이 없던 상대의 2막 첫 줄을 받는다** — 열세 줄, T427 · T409 ④ OK. 그녀의 꼴(T413 · T414 ①~⑤)이 6단에서도 선다.
3. 6단은 T113 안(예비가 줄지 않고 고유 하나만 바뀜, 길이 ≤ 3.5 · 걸음 ≥ 0.55 · 4타 이하, 읽을 양이 늘어남). 새 걸음 · 새 포즈 · 막는 법 줄 0, 같은 칸에 고리가 되풀이되는 길 0(112-4를 비킴).
4. **c7의 두 문 자리가 2막 손에게 2막 글을 준다** — ② 자리: `knot.masterpiece`가 없는 2막 손은 `first_blood_usurer_s2`와 같은 판 · 같은 글의 사본, ④ 자리: `knot.carnival`이 없는 2막 손은 `milliner_hold_s2`와 같은 판 · 같은 글의 사본, `knot.carnival` · `knot.inn` 손은 로산나 판의 2막 사본. 손마다 자리마다 하나만 선다(⑧ · T409 · T456).
5. 봇 판의 다시 잰 수가 V0과 나란히 있고 띠 안이다. 단을 박은 다섯 단계(`rosamask*` · `awning*`)는 V0과 글자까지 같다.
6. 골든: C1 뒤 `story_walk_500`의 처음 다른 날 ≥ 122(다른 칸은 11의 단 · 소식), C3 뒤 ≥ 105(다른 칸은 c7 자리의 이름과 그 사본이 남기던 표시). OLD14 셋 · 100일 셋 그대로. 이벤트 골든은 11 줄만.
7. BACKLOG 096e3-1 · 102-3 · 103-2가 닫히고 096d2-2 · 096d-2의 c7 몫이 닫힌다. 마지막에 `check.ps1 -Full -Long` OK, HANDOFF "다음은 113".

범위 밖: 02 · 06 · 07의 2막 단(→ 120), `letter_2` · `inn_2`의 종 값(111-4 → 113), 같은 칸 되풀이 고리의 뷰(112-4), 1막 꼬리(34~98일차)의 `milliner_hold_pre_mask` 자리(096d2 2598의 틈 그대로). `scripts/` 0줄, 새 이야기 · 날 파일 · 일정 0, 버릇 · 1단 · 기본 공격 · 판정 칸 0줄(2171).

## 설계 결정

2937. **나눔과 소식의 자리**:
- 112b = 11 로산나 6단(데이터 · 까닭 · 소식) + c7 문 자리(102-3 · 103-2 · 096d2-2 · 096d-2의 c7 몫) + `clara_mask` 2막 사본. 셋째 갈래가 둘째 갈래의 틀 위에 서서 한 계획으로 둔다(c7 ④ 자리의 2막 사본이 로산나 단의 까닭이다). 커밋은 단(C1) · 사다리(C2, 밖일 때만) · 문 자리(C3) · 문서(C4)로 끊어 단의 판정을 먼저 본다(재미 먼저).
- 소식은 8장 뒤가 막혀(`story_text.gd` 396 — 8장이 마지막 장) **7장 `purse` 뒤 `wait_days` 15**: 7장 첫날이 108 이상이라 소식은 늘 123일차 이상 — 단 뒤에만 선다. 15는 기존 6 · 18과 다르고 1~26 안. 열쇠 `purse_nella`가 다시 오는 날과 같으면 작업 0f가 16으로 바꾼다.
- 되돌리기: 쉽다.

2938. **로산나 6단 "새 가면"**(122일차 = `inn_3` 121 + 1):
- 뜻: 판관 여관에서 "칼 닦는 판관"을 가면 놀이로 올리려다 안주인의 판에 선 뒤(`inn_3` — 칼이 떨어졌든 아니든 판관 방 이야기는 거기서 닫혔다), 칙령 앞에서 "놀이냐 결투냐"는 물음을 받은 그녀가 놀이를 **새로 짠다**. 예비는 같고(가면을 고쳐 쓰는 같은 몸짓 — 더 빠르지 않다), 고르는 첫 칸이 하나 는다(낮게 든 칼에서 시작하는 쌍). 노트 "장점이 곧 약점 — 놀이"가 2막에 "같은 가면, 새 판"이 된다.
- **그녀의 꼴을 그대로**(T414): 새 길 둘은 같은 예비 포즈(`pose_mask`) · 팔 150 · 예비 1.0 · 라일락빛 · 이름 "가면 놀이"이고, 첫 칸 **왼 아래 (0,[2])**에서 휩쓸기 하나와 이어 베기 하나가 갈리며 둘째 칸이 다르다(휩쓸기 (1,[2]) · 이어 베기 (1,[1])). 오른 상단 (2,[0]) 0.
- 새 sub_resource 넷(`load_steps` 56 → **60**, 쓰는 자리보다 앞 — `sl6` · `cl6` → `sp6`은 `sp4`(513~530행) 뒤 · `tier_2` 앞, `tier_6`은 `tier_5` 뒤 · `[resource]` 앞):
  - `sl6`(휩쓸기 길): `sp4`의 사본에서 `heights = [2]`, `variants` 지움, `weight = 1.0`(변주의 몫 — `sq4`와 같음), `chain = [sw_12, sw_22, sw_21]` — 왼 아래 → 가운데 아래 → 오른 아래 → 오른 허리. 회수 1.2 · `is_big` · `sweep` · `tell_hint` 없음 그대로.
  - `cl6`(이어 베기 길): `cp4`의 사본에서 `heights = [2]`, `chain = [ct_11, ct_21, ct_00]` — 왼 아래 → 가운데 허리 → 오른 허리 → 왼 위. 회수 0.8 · "박마다 받아라" 그대로.
  - `sp6`: `sp4`의 사본, `variants = [cp4, sq4, cq4, sl6, cl6]`.
  - `tier_6`: `from_day = 122`, `attacks` = `tier_5`의 목록에서 `sp4` → `sp6`. `tiers` 끝에.
- 셈: `sl6` 길이 1.0 + 0.6 × 3 = **2.8**, `cl6` 1.0 + 0.65 × 3 = **2.95**(≤ 3.5), 걸음 0.6 · 0.65(≥ 0.55, 기존 걸음 인스턴스 그대로), 4타. 한 사슬에 같은 걸음 인스턴스 없음. **길 안에 같은 칸이 되풀이되지 않는다**(네 칸이 다 다름 — T122 · 112-4를 비킴). 읽을 양 어림 +18(길마다 1 + 타격마다 (1 + 높이 수) = 9 · 9 — 구현자가 T413의 INFO나 셈으로 보고). 버릇 반응 (1,[0]) → (1,[2])는 두 길 어디의 부분열도 아니다(`cl6`에 (1,[0]) 없음, `sl6`의 (1,[2]) 앞에 (1,[0]) 없음). 새 걸음 · 포즈 0, 막는 법 줄 0(휩쓸기 · 이어 베기의 기존 꼴뿐).
- 판당: 고유 뿌리를 고를 때 여섯 길 가운데 둘(무게 그대로).
- 되돌리기: 쉽다 — 넷을 지우면 5단.

2939. **늦은 단 표와 그녀의 꼴 테스트**:
- `tests/story_tables.gd` `LATE_TIERS` 끝에 `"opponent_11": {"tier": 6, "from_day": 122, "after_tale": "inn_3", "decision": 2938, "ladder_max": 34}` — 1막 늦은 단이 없으니 **키는 상대 그대로**(2925의 `_act2` 꼴은 둘째 늦은 단에만). `ladder_max` 34 = 그녀의 사다리 끝(5단 34일차 — 12 · 13 · 14 줄의 꼴). 189행 주석 "1막에 늦은 단을 두지 않은 상대: opponent_11(결정 2635 — 2막 097이 정한다)." → "opponent_11은 1막에 늦은 단이 없고 2막 122일차에 첫 늦은 단(키는 상대 그대로 — 결정 2939)."
- `tests/eleventh_opponent_tests.gd`: `FROM_DAYS` 끝에 122, `TIER_NAMES`에 여섯째 줄(다섯째와 같음 — 이름이 그대로라), 122행 `tier_count() != 5` → 6(오류 글 "기대 6"), 128~130행 날 → 단에 121 → 4 · 122 → 5 한 쌍, 131행 `style_label`에 `rosa.style_label(122) != "로산나 · 가면 놀이 6단"` 한 갈래, 59행 T413 이름 "단 다섯" → "단 여섯(6단은 2막 늦은 단 — 112b)", `TELL_TIERS` `[0, 1, 3]` → `[0, 1, 3, 5]`(6단의 여섯 길이 코어에서 바닥 40 × 0.5 ÷ 6 ≈ 3.3번 위로 뽑히는지 — 판당 수의 자동 단언).
- **6단 ⑤의 표본(v1.1 — tech T1)**: 뇌는 뿌리와 변주를 무게 없이 고르게 뽑는다(`opponent_brain.gd` 112~115행 — 길마다 1/6). 표본 40에서 여섯 길 가운데 하나가 바닥 3.3 밑으로 떨어질 확률이 35~40%라, 그것은 데이터가 아니라 표본의 문제다. 그래서 **허용된 테스트 고침**으로: 6단(`TELL_TIERS`의 5)이 ⑤에서 바닥 밑이면 구현자가 `TELL_COUNT`를 6단에만 120으로 올리거나(단마다 수를 고르는 한 갈래) 모든 단에 120으로 올린다 — 바닥 **비율**(수 × 0.5 ÷ 길 수)은 그대로 두고, 기존 단(1 · 2 · 4단)의 결과가 PASS인 채여야 한다. 구현자는 처음부터 6단의 수를 120으로 둔다(떨어진 뒤 고치지 않게). 데이터(길 · 칸 · 무게)는 이 까닭으로 고치지 않는다. 결정 한 줄(2939 덧).
- T427 · T409 ④는 손대지 않는다(표 줄만으로 선다). T196 · `style_tests.gd`의 날 표는 11 줄이 없어 손댈 것 없다.
- 되돌리기: 쉽다.

2940. **까닭이 실리는 자리**(2171 — 단은 결과로 갈리지 않고 까닭은 모든 결과에 참 · 093-6 — 그 연계를 안 겪은 손에도 말이 되게):
- ① 121일차 `chains/inn_3`의 정산 한마디 셋(말하는 이 파스콰 — 하루 전 첫 귀띔, `knot.inn` 손).
- ② c7의 `clara_mask_s2` 첫 문단(`knot.carnival` · `knot.inn` 손 — 2943).
- ③ 7장 뒤 소식 둘(가장 이른 손 123일차 — **모든 손**, `carnival_kept`로 가름 — 2941).
- ④ 150일차 `chains/marketday_2`의 첫 문단(㉣ 손).
- 귀띔은 몸짓과 모양만(몇 초 · 어느 칸인지 말하지 않는다): "놀이를 새로 짰다" · "칼을 낮게 들고 시작한다". 다짐 · 소문 꼴이라 늘 그런다고 하지 않는다(여섯 길 가운데 둘).
- 틈: `knot.carnival`이 있고 `knot.inn`이 없는 손이 7장을 늦게 열면 c7 126 · 133일차의 `clara_mask` S0 · S1(1막 글)에서 6단을 먼저 만날 수 있다 → 위험 W6 · BACKLOG 112b-1.

2941. **소식 둘**(`data/story/news/`, 107 2873의 꼴 — 손마다 하나만 선다):
- `rosanna_face.tres`: `after_chapter = &"purse"` · `wait_days = 15` · `needs_end = ""` · `requires_flags = ["knot.carnival", "carnival_kept"]` · `excluded_flags = []`.
- `rosanna_mask.tres`: 같은 장 · 날, `requires_flags = []` · `excluded_flags = ["carnival_kept"]` — 사육제를 안 치른 손에게도 선다(그녀는 2막에 여관 · 장날 · 구경판에 서는 도시의 얼굴이다. 093-6의 손을 넓게 덮으려고 피포의 `pippo_sign`과 달리 `knot.carnival`을 요구하지 않는다).
- 글은 "글의 정본". `data/day_schedule.tres`의 `news` 배열 끝에 두 줄 · ext_resource 둘 · `load_steps` 295 → 297. T411(`news_problems` 빔 · 고아 0)이 본다.
- 되돌리기: 쉽다 — 두 파일과 두 줄.

2942. **c7 문 자리에 막 문을 겹침**(102-3 · 103-2 · 096d2-2 · 096d-2의 c7 몫 — `DOOR_SLOTS`에 "막 층"):
- 뜻: 지금 문 자리(before → 문 없는 손, step_base → 문 손)에 **막 문 `story.act.2`**를 둘째로 겹친다. 손 넷이 자리마다 하나씩 본다: 문 없음 · 막 없음 → before / 문 없음 · 막 있음 → **막 사본**(2막 S2와 같은 판 · 같은 글) / 문 있음 → step_base(막과 상관없이).
- 새 의뢰 둘(`data/commissions/variants/`, 2막 S2의 글자까지 같은 사본 — `same_as`의 꼴):
  - `milliner_hold_s2_pre_mask.tres` = `milliner_hold_s2.tres`의 사본 + `excluded_flags = ["knot.carnival"]`(requires `["story.act.2"]` 그대로).
  - `first_blood_usurer_s2_pre_exam.tres` = `first_blood_usurer_s2.tres`의 사본 + `excluded_flags = ["knot.masterpiece"]`.
- 고침 둘: `milliner_hold_pre_mask.tres` excluded `["knot.carnival"]` → `["knot.carnival", "story.act.2"]`, `first_blood_usurer_pre_exam.tres` excluded `["knot.masterpiece"]` → `["knot.masterpiece", "story.act.2"]`. 1막 · 막간 꼬리(`tail_6` · `tail_7` · `tail_b3` · `b6` · `b7`)와 그 머리 날 파일은 99일차 전이라 막 문이 없어 달라지지 않는다.
- 표: `DOOR_SLOTS` 2271 줄과 2560 fbu 줄에 칸 셋 — `"act_gate": "story.act.2"`, `"act_copy": <막 사본 경로>`, `"act_same_as": <2막 S2 경로>`.
- 놓임(tail_c7 · 머리 날 파일): 막 사본은 **그 문 자리 묶음의 맨 끝**(② `first_blood_usurer_pre_exam` · `usurer_exam` · **`first_blood_usurer_s2_pre_exam`**, ④는 2943의 차례). 그래서 ⑧ 다(S0은 before 바로 뒤)는 그대로 선다.
- 되돌리기: 쉽다 — 두 사본과 표 칸을 지우고 excluded 둘을 되돌리면 지금 꼴.

2943. **`clara_mask`의 2막 사본 — 늦은 문 `knot.inn`**(096e3-1 ㉠ — 그 사본의 첫 문단이 까닭):
- `data/commissions/variants/clara_mask_s2.tres`: `clara_mask.tres`와 같은 판(상대 · 자세 칸 · 무대 · 조건 · 보수 · 팁 · 평판 · 흥정 별 · `duel_music` `mus_duel_sly` · 초상)에 글은 새것(정본), `requires_flags = ["knot.carnival", "knot.inn"]`, `excluded_flags` · `sets_flags` · `success_flags` 빔(2막 메아리 판 — 뒤 판을 열지 않는다. S1 사본처럼 주마다 다시 선다).
- `clara_mask` 묶음 셋(`clara_mask` · `clara_mask_s1_kept` · `clara_mask_s1_failed`)의 `excluded_flags` 끝에 `"knot.inn"`을 더한다 — 늦은 문 손에게는 2막 사본만 선다. 1막 · 막간 꼬리에서는 `knot.inn`이 없어(122일차 전) 달라지지 않는다.
- 왜 `knot.inn`(2막 매듭)이고 `story.open.league`가 아닌가: 머리 "사용자 결정" 2943 줄. 문이 서는 날(`_door_day` — `inn_3` 121 + 1 = 122)이 단의 날과 같아 "단 뒤에만 참인 문장"을 실을 수 있다(096e3 2631 ③의 틀). 사본을 보는 손은 `inn_3`를 치른 손이라 여관 판을 소문으로 말해도 참이다.
- 표: `DOOR_SLOTS` 2271 줄에 칸 둘 — `"late_gate": "knot.inn"`, `"late_copy": "res://data/commissions/variants/clara_mask_s2.tres"`.
- 놓임(④): `milliner_hold_pre_mask` · `clara_mask` · `clara_mask_s1_kept` · `clara_mask_s1_failed` · **`clara_mask_s2`** · **`milliner_hold_s2_pre_mask`**. `tail_c7.tres` `load_steps` 17 → 20(ext_resource 셋).
- 머리 날 파일: 여섯(`day_105` · `119` · `133` · `140` · `154` · `168`) 가운데 그 자리가 실린 파일마다 같은 차례로 — 막 사본은 모두(99일차 뒤), `clara_mask_s2`는 **122일차 뒤 파일만**(133 · 140 · 154 · 168 — T409 ⑤가 문의 날 전에는 기대 목록에서 뺀다). 머리와 의뢰인이 겹쳐 그 자리가 빠진 파일은 그대로.
- 되돌리기: 쉽다.

2944. **문 자리 테스트의 틀**(2942 · 2943의 칸 — 1막 줄은 한 글자도 다르게 돌지 않게, 칸이 없는 줄은 지금 그대로):
- `tests/story_tables.gd` `DOOR_SLOTS` 머리 주석(157행) 끝에 한 문장: "`act_gate`(막 문)가 있으면 before의 excluded는 [gate, act_gate]이고 막 문만 선 손에게 `act_copy`(`act_same_as`와 같은 판 · 같은 글, requires [act_gate] · excluded [gate])가 선다. `late_gate`(늦은 문)가 있으면 step_base 묶음(S0 · kept · failed)의 excluded에 late_gate가 들고 문과 늦은 문이 선 손에게 `late_copy`(step_base와 같은 판, 첫 문단이 다름, requires [gate, late_gate])가 선다. 둘 다 그 문 자리 묶음의 맨 끝(결정 2942 · 2943)."
- `tests/character_tests.gd` ⑧:
  - `door_problems`(964~985): `act_gate`가 있으면 ⑧ 가의 기대 excluded를 `[gate, act_gate]`로, ⑧ 나의 손에 `[act_gate]`(before · S0 둘 다 안 섬)과 `[gate, act_gate]`(S0만)을 더한다. 인자 꼴은 구현자가 고르되(사전 `slot`을 넘겨도 됨) 칸이 없는 줄의 결과는 지금과 같아야 한다.
  - **⑧ 바**(새 함수 — 막 사본): `act_copy`가 `act_same_as`와 같은 판(`same_problems(..., true)`) · 글 일곱 칸이 같음(⑧ 가의 texts 꼴) · requires `[act_gate]` · excluded `[gate]` · 손 넷 중 `[act_gate]`에만 선다.
  - **⑧ 사**(새 함수 — 늦은 사본): `late_copy`가 step_base와 같은 판 · 첫 문단이 step_base · kept · failed와 다름 · requires `[gate, late_gate]` · excluded 빔 · `line_problems` 빔, step_base · kept · failed의 excluded에 late_gate, 손 `[gate, late_gate]` · `[gate, late_gate, done]` · `[gate, late_gate, done, kept]`에는 `late_copy`만, `[gate]` · `[gate, done]`에는 `late_copy`가 안 섬.
  - **놓임**: 목록에 `late_copy`가 있으면 step_base 묶음의 마지막(failed, 없으면 kept, 없으면 S0) 바로 뒤, `act_copy`가 있으면 before가 있고 `act_copy`가 그 자리 묶음(before · step_base와 그 사본들 · `late_copy`)의 바로 뒤.
  - 어김 단언 둘(1211행 뒤): excluded를 비운 막 사본을 ⑧ 바가 잡는다 · 첫 문단을 S0과 같게 한 늦은 사본을 ⑧ 사가 잡는다.
- `tests/week2_frame_tests.gd`:
  - `_folded_copies`(1727): before가 목록에 있으면 `act_copy` · `late_copy`도 접는다(T409 ① 여섯).
  - `_door_slot_of`(1690) · T409 ⑤(1668~1677): `act_copy`는 `_door_day(act_gate)`부터, `late_copy`는 `_door_day(late_gate)`(= 122)부터 기대 목록에 든다 — 문의 날을 고를 때 그 사본의 문(`act_gate` / `late_gate`)을 쓴다.
  - `_flag_sets`(712~785): `late_gate`가 있는 줄은 그 날이 `_door_day(late_gate)` 이상일 때 `base[5]` · `base[6]`에 `[gate, late_gate]` · `[gate, late_gate, done]` · `[gate, late_gate, done, kept]`(그 묶음의 표시)를 붙인 갈래를 더하고 `all_marks`에도 `late_gate`. `_flags_stand`(829): `late_gate`는 그 날 전에 서지 않는다. (`act_gate`는 막 표시라 이미 `_story_mark_flags`가 갈래로 낸다.)
- `tests/chain_tests.gd` `_same_duel_base`(502~): `act_copy` 파일은 `act_same_as`의 같은 판 단위로, `late_copy` 파일은 step_base의 단위로.
- `tests/stage6_tests.gd`(197~205): 문 자리 줄의 `act_copy` · `late_copy`를 같은 판 사본으로 센다.
- **이름을 박은 표**(구현자가 짝의 이름 `milliner_hold_s2.tres` · `first_blood_usurer_s2.tres` · `clara_mask_s1_failed.tres`로 `tests/`를 Grep — 같은 줄 · 같은 차례 규칙으로 새 이름을 더하고 명단을 보고): `second_opponent_tests.gd` 162 · 168 · 178, `sixth_opponent_tests.gd` 232~233(정렬), `stage_tests.gd`(`piazza.tres` 등 짝과 같은 무대), `counter_art_tests.gd`(`clara.png` · `vittorio.png`), `audio_tests.gd` T6173 `sly`(`clara_mask_s2` 한 줄 — 같은 판이라 곡도 같다, 102 2817 주석의 꼴). 그 밖에서 떨어지는 표는 명단만 보고하고 메인이 고른다(지우거나 느슨하게 하지 않는다).
- `tests/score_script_tests.gd` T490: `clara_mask_s2` 두 줄 — "해냄"(머리 유효타 한 번 → 100) · "실수"(다른 부위 유효타 한 번 뒤 머리 → `hit_penalty` 30이면 70). 같은 조건의 기존 줄 꼴을 그대로 쓰고 수는 조건 칸으로 구현자가 확인해 보고. `ROW_COUNT` 206 → 208. 막 사본 둘은 글까지 `act_same_as`와 같아 줄이 없다(189행 주석의 before 꼴 — 주석에 한 구절 더함).
- 의뢰 트리 수 189를 박은 단언이 있으면(Grep) 192로.
- 되돌리기: 쉽다 — 칸이 없는 줄은 지금과 같게 돌고, 칸을 지우면 갈래가 쉰다.

2945. **봇 단계의 단 · 봇 판**(112 2929 · 2930의 꼴):
- **단 고정**(`tests/verify.ps1`): 11을 `last`로 재던 옛 판을 그 판이 서는 날의 단 **5**로 — `rosamask` · `rosamaskwrong` · `rosamaskread`(311~313행 — `clara_mask` S0은 34~121일차가 제 자리) · `awning` · `awningwrong`(432 · 433행 — 63일차) `'last'` → `'5'`. 306행 주석 "rosamask* = the recurring commission clara_mask.tres at the last tier" → "… at tier 5 = Rosanna's 5th (plan 112b: tier 6 starts on day 122)", 416행 주석 "03/07/11 last" → "03/07 last, 11 at tier 5 for awning* (plan 112b)". **다섯 단계는 V0과 글자까지 같아야 한다.** `tierclean` · `tierwrong`은 `last` 그대로(새 단을 잰다). `rosa` · `rosaparry` · `rosaread` · `rosahead`는 단을 박아 두어 손대지 않는다.
- **다시 재는 단계 열**(`check.ps1 -Bots`): `tierclean` · `tierwrong`(11 줄만 읽음) · `rosamask` · `rosamaskwrong` · `rosamaskread` · `awning` · `awningwrong`.
- **한 번 재기**(V2b — verifier, 커밋 없음, 새 단계 0, `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-096e2\tests\run_duel_stats.ps1 <인자>` 하나씩, 앞 단 줄이 V0 쪽):
  - ㉮ `inn3`: `-Commission res://data/commissions/chains/inn_3.tres -Opening 3 -Nine -Runs 60 -Tier 5,6 -Guard parry -Jitter 0.15 -Counter disarm -Finisher off`(`relic4`의 꼴 — 무장 해제) — 121일차엔 5단, 늦게 만난 손은 6단.
  - ㉯ `mkt2`: `-Commission res://data/commissions/chains/marketday_2.tres -Opening 3 -Nine -Runs 60 -Tier 5,6`에 칼 든 손을 노리는 봇 손(도구의 손 · 마무리 인자 가운데 칼 든 손 — 없으면 `-Counter arm -Finisher arm`) — 6단이 실제로 서는 판(150일차).
  - ㉰ `rosaread6`: `-Opponent res://data/opponents/opponent_11.tres -Opening 3 -Nine -Tier 5,6 -Runs 40 -Guard read -Jitter 0.15` — 읽는 손(휩쓸기는 쥐고 이어 베기는 박마다 받아넘김)이 새 쌍을 읽는가(`routes,` 줄).
  - ㉱ `mask2`(C3 뒤): `-Commission res://data/commissions/variants/clara_mask_s2.tres -Opening 3 -Nine -Runs 60 -Tier 5,6 -Finisher head` — 2막 사본(`rosamask`의 꼴).
  - 인자가 도구에 맞지 않으면 verifier가 고친 인자와 까닭을 보고한다 — 두 단을 같은 인자로 재는 것만 지키면 된다.
- 띠(임시, 2930과 같음): ① 평균 판 길이 30~180초 · 앞 단 + 15초 이하 ② 시간 초과 앞 단 + 3 이하 ③ 해냄(100점) 수 앞 단 − 6 이상(㉮ · ㉯ · ㉱). `tierclean` · `tierwrong` · ㉰는 ①②만.
- **판당 수**: 로산나의 길은 이름이 모두 "가면 놀이"라 `routes,` 줄의 열쇠로 새 쌍을 가를 수 있으면 그 합 ÷ 판 수, 가를 수 없으면 verifier가 그렇게 적고 T414 ⑤의 6단 INFO 줄(여섯 길의 뽑힌 수)을 대신 적는다. 바닥 밖은 T414 ⑤가 FAIL로 잡는다.
- **사다리**(C2 — 띠 밖일 때만, 두 걸음까지, 커밋 없이 하나씩): ① `cl6`의 사슬 끝 `ct_00`을 빼 3타(2.3초) ② 그래도 밖이면 `sl6`의 사슬 끝 `sw_21`을 빼 3점. 그래도 밖이면 멈추고 메인이 고른다. **쌍은 빼지 않는다**(T414 ② — 첫 칸마다 휩쓸기 하나 · 이어 베기 하나).
- ㉮ · ㉯의 5단 줄이 밖이면 그 판의 일(106 · 111)이라 BACKLOG에 적기만 한다.

2946. **골든**(두 번 — 단과 문 자리를 따로 견준다):
- **C1 뒤**(단 · 소식): `tests/golden/story_walk_500.txt` 하나를 다시 쓴다. 견줌 ① `tests\golden_day_diff.ps1 -Before <옛 폴더> -After <새 폴더> -MinDay 122` → `RESULT: OK`(`EARLY`면 되돌리고 멈춤). 견줌 ②(스크래치패드의 일회용 스크립트 — 112 2931 꼴): 옛 · 새의 같은 줄에서 다른 칸이 `opponent_11/5 → /6`(122일차부터)과, 있으면 소식 칸(123일차부터 `rosanna_face` / `rosanna_mask`)뿐 — 이름 · 돈 · 평판 · 싸운 수 · flags는 같아야 한다. 밖이면 되돌리고 멈춘다.
- **이벤트 골든**(C1): `tests\run_event_digest.ps1 -SkipImport` → 건너뜀이 11 줄뿐 · 다른 줄 SAME → `-Write` → 다시 견줘 `EVENT DIGEST OK <줄 수> skipped 0`. 11 밖이 다르면 쓰지 않고 멈춘다.
- **C3 뒤**(문 자리): `story_walk_500` 다시 쓰기. 견줌 ① `-MinDay 105`. 견줌 ②: 다른 칸이 c7 자리의 이름 바뀜 — `first_blood_usurer_pre_exam` → `first_blood_usurer_s2_pre_exam`, `milliner_hold_pre_mask` → `milliner_hold_s2_pre_mask`, `clara_mask` · `clara_mask_s1_kept` · `clara_mask_s1_failed` → `clara_mask_s2`(126일차부터) — 과 그 바뀜으로 안 남게 된 표시(`clara_mask_done` · `clara_mask_kept`)뿐. 돈 · 평판 · 싸운 수 · 상대 · 단은 같아야 한다(같은 판 사본). 밖이면 되돌리고 멈춘다. 이벤트 골든은 C3에서 그대로여야 한다.
- 두 번 모두 OLD14 셋 · 100일 셋은 그대로(바뀜이 105일차부터) — check의 `storygold` · `storygold100` OK, `git status -- tests/golden`에 `story_walk_500.txt`(와 C1의 `event_digest.txt`)만.

2947. **노트 · 문서 · 확인 · 알림**:
- 노트(C1a — `docs/story/characters.md`, 백틱에는 데이터에 있는 경로 · 플래그만, 경로가 C3에서야 생기는 것은 C3에서):
  - `rosanna` S1(241행): 끝의 "〔노트만 → 112b〕" 앞 문장들을 두고 끝에 " 112b가 2막에 세웠다 — 122일차 6단 새 가면(같은 가면 예비에서 왼 아래 첫 칸의 쌍이 더해진다). 까닭의 첫 귀띔은 121일차 `data/commissions/chains/inn_3.tres`의 정산 한마디('놀이를 새로 짜겠대요'), 7장 뒤 소식 `data/story/news/rosanna_face.tres`(`carnival_kept`) · `data/story/news/rosanna_mask.tres`(그 밖)와 150일차 `data/commissions/chains/marketday_2.tres` 첫 문단이 잇는다. 맨얼굴은 판 밖의 소문이다." + 표지 〔판〕.
  - `rosanna` S2(242행): "(방향)"을 지우고 "칙령 앞에서 가면 결투가 '놀이냐 결투냐'는 물음이 된다. 판관의 여관에서 끝을 보지 않는 판의 가장 오랜 꼴로 선 판이 `data/commissions/chains/inn_3.tres`(106)이고, 그 뒤 클라라의 계단 판이 2막 사본(C3에서 경로 `data/commissions/variants/clara_mask_s2.tres` — `knot.carnival` · `knot.inn` 손)으로 선다." + 〔판〕. C1a에서는 사본 경로 없이 "C3에서"만 두고, C3의 구현자가 경로를 넣는다.
  - 칼과 사연(246행) "1막에 늦은 단은 없다(096e3 2635)." → "… 없고(096e3 2635), 2막 122일차에 첫 늦은 단(6단 새 가면 — 112b)이 선다." 나오는 판(247행) 끝에 C3에서 ` · 2막 사본 data/commissions/variants/clara_mask_s2.tres`(백틱).
  - C3: `clara` S2(82행) 끝 "c7의 문 자리 S2는 112(102 2818)." → "c7은 112b가 막 문을 겹쳐 2막 손 가운데 `knot.carnival`이 없는 손에게 `data/commissions/variants/milliner_hold_s2_pre_mask.tres`(같은 판 · 같은 글)를, `knot.carnival` · `knot.inn` 손에게 로산나 판의 2막 사본 `data/commissions/variants/clara_mask_s2.tres`를 세운다(2942 · 2943)." `vittorio` S2(183행) 끝 "c7의 마르치아 문 자리는 112(103 2825 · 2826)." → "c7의 마르치아 문 자리는 112b가 막 문을 겹쳐 `knot.masterpiece`가 없는 2막 손에게 `data/commissions/variants/first_blood_usurer_s2_pre_exam.tres`(같은 판 · 같은 글)를 세운다(2942)."
  - 옛 글 인용: 구현자가 `docs/story/` · `tests/`에서 바꿀 구절("묻지도 옮기지도 말라고 적어 걸었어요" · "선반 위 글은 그대로" · "가면을 스치면 고쳐 쓰고 가운데를 위아래로 찌른다더군요" 앞뒤)을 Grep — 인용이 있으면 명단을 보고하고 메인이 정본을 고친다(남기는 쪽으로).
- 자리 표 `docs/story/characters-audit.md`(C4): `INFO T424`의 rosanna · clara · vittorio · pasqua · silvio 줄, 112b 배정 줄.
- 문서(C4 — 메인): `docs/DECISIONS.md` "계획 112b" 절(2937~2948 한 줄씩 + 실행 줄), `docs/rules/duel.md` 104행(로산나 가면 놀이 단락 끝 "계획 078 — 그림은 078b까지 바르톨로의 몸)" 앞에 ", 2막 122일차 늦은 단 '새 가면'은 왼 아래에서 갈리는 셋째 쌍 — 계획 112b") · 108행(가면 놀이 단 사슬 "1막에 늦은 단은 없다 — 계획 096e3 2635" 뒤에 ". 그 뒤 122일차에 늦은 단 하나, 6단 \"새 가면\"(왼 아래 첫 칸의 휩쓸기 · 이어 베기 쌍을 더해 여섯 — 계획 112b 2938)"), `docs/rules/commissions.md` 76행(문 자리 단락) 끝에 한 문장(막 문 · 늦은 문을 겹친 문 자리 — 2942 · 2943), 노트 · 자리 표, `docs/BACKLOG.md`(닫음: 096e3-1 · 102-3 · 103-2, c7 몫 닫음: 096d2-2 · 096d-2, 112-3의 112b 몫 · 093-6에 한 구절, 새 112b-1 · 112b-2 · 112b-3 — "위험"에서), `docs/HANDOFF_BOARDS.md`(볼 거리 — 2948 끝), 로드맵 097 302행 112 줄 끝("112b 끝 — 11 로산나 6단 122일차 · c7 문 자리 · 2막 사본 · 소식 둘(7장 뒤)") · 182행, `docs/PROGRESS.md` 끝, 이 폴더 `CLAUDE.md` 9장 진행 줄의 한 구절("… 112 끝 · 112b 끝. 다음은 113"), `docs/HANDOFF.md`(1번 "다음은 113", 메인 스토리 문단, 규칙 갈래 알림 줄), `docs/HANDOFF_HISTORY.md` 머리에 옛 문단.
- 확인: 메인의 `check.ps1` 한 줄(봇은 `-Bots`, 500일 골든은 `-Long`), 긴 견줌(봇 V0 ↔ 새 · 한 번 재기 · 걷기 · 골든 · 이벤트 골든)은 verifier, 새 쌍의 예비 시작이 읽히는가는 패턴 찍기를 새 sonnet 하위 에이전트가 판정(P1). playtester 0.
- **`-Full -Long`과 `/clear`**: 다음이 113(번호가 바뀜)이라 C4 커밋 앞에 `check.ps1 -Turn story-112 -Budget 450 -Full -Long` OK, 커밋 뒤 HANDOFF 1번 "다음은 113" 커밋, 멈춰 `/clear` 뒤 "계획 계속 진행해줘"를 청한다.

2948. **글**(아래 "글의 정본"이 정본. 사연은 T117 280자 · 문단 둘, 첫 문단 끝 문장은 버릇 귀띔, 아라비아 숫자 · 조건 이름 없음):
- 정산 한마디는 `SETTLE_MAX` 56 안(`length()` — 공백 · 문장부호 포함), `FORBIDDEN` 글자 0. 괄호의 수는 손으로 센 어림이다 — 구현자가 `length()`를 보고하고, 넘으면 귀띔 구절("놀이를 새로 짜겠대요")을 남기고 앞을 줄인다.
- 첫 문단의 새 문장은 버릇 귀띔 문장 **바로 앞**(끝 문장은 그대로). 둘째 문단 · 한마디 · 흥정 줄은 그대로(새 사본 `clara_mask_s2`는 정본대로).
- 소식은 60자 · 한 문단 · "~고 한다. ~나." 꼴(기존 소식과 같은 말투), 판관 · 칙령을 말하지 않는다.
- 볼 거리(C4가 `docs/HANDOFF_BOARDS.md`에): 연습 화면의 "로산나 6단"이나 `tools/play-story-ch1.ps1 -Day 126`(c7) · `-Day 150`(`marketday_2`)으로 켜서 ① 왼 아래에서 갈리는 새 쌍이 예비 시작에 점선(휩쓸기)이냐 번호 고리(이어 베기)냐로 한눈에 갈리는가, 기존 두 쌍과 섞여도 첫 칸으로 바로 갈리는가 ② 읽기가 늘었을 뿐 반응 싸움이 되지 않았는가(예비는 그대로 1.0초) ③ 정산 귀띔(121) · 소식(123~) · `marketday_2`(150) · `clara_mask_s2`(126~)가 단을 납득시키는가 ④ 판당 수 · T414 ⑤의 6단 INFO를 곁에.

### 글의 정본

**`chains/inn_3.tres`(고침 — 정산 한마디 셋)** — 말하는 이: 파스콰(의뢰인, 해요체). 보이는 칸: 로산나 S2(6단의 까닭, 단 하루 전) · 파스콰의 놀라움(제 입이 연 소문을 제 손으로 닫음 — 결과와 상관없이 그대로 둔다).

| 칸 | v1 정본(어림) | 남긴 것 · 뺀 것 | 인용이 있으면 |
|---|---|---|---|
| 해냄 | "칼은 선반에 올랐어요. 판관 방 얘기는 묻지도 옮기지도 말라 적었고요. 로산나는 놀이를 새로 짜겠대요."(56) | 칼이 선반에 · 묻지도 옮기지도 말라 · 귀띔. 뺀 것: "문간 선반 위에" · "적어 걸었어요" | "칼은 올랐어요. 판관 방 이야기는 묻지도 옮기지도 말라고 적어 걸었어요. 로산나는 새로 짜겠대요."(54) |
| 부분 | "칼은 떨궜는데 피를 봤어요. 덜게요. 선반 글은 걸었고, 로산나는 놀이를 새로 짜겠대요."(49) | 피를 봄(무장 해제의 피격 감점) · 덜어 냄 · 선반 글 · 귀띔 | — |
| 못 해냄 | "칼은 못 떨궜어요. 로산나는 놀이를 새로 짜겠대요. 판관 방 얘기는 접을게요. 값은 못 드려요."(53) | 못 떨굼 · 귀띔 · 그래도 이야기를 닫음 · 값 없음. 뺀 것: "문간 선반 위에, … 적어 걸었어요" | — |

- "놀이를 새로 짜겠대요"는 모든 결과에 참이다 — 칼이 떨어졌든 아니든 그날 판관 방 이야기는 안주인의 글로 닫혔고, 그 놀이를 못 올리게 된 그녀가 놀이를 새로 짠다. 다음 날부터의 6단(새 첫 칸)을 그 말이 먼저 비춘다.

**`chains/marketday_2.tres`(고침 — 첫 문단에 한 문장)** — 말하는 이: 실비오(합쇼체). 넣는 자리: "가면을 스치면 고쳐 쓰고 가운데를 위아래로 찌른다더군요." 바로 앞.
- 새 문장: "요즘은 놀이를 새로 짜서 칼을 낮게 들고 시작하기도 한답니다."(31) — 사연이 280자를 넘으면 "요즘은 칼을 낮게 들고 시작하기도 한답니다."(22).
- 모든 손에 참인지: 150일차 판(㉣ 손)이고 6단은 122일차부터. "한답니다"는 전해 들은 말이라 ㉡을 안 겪은 손에게도 참이다.

**`variants/clara_mask_s2.tres`(새 — 2943)** — 말하는 이: 클라라(해요체, 2막의 그녀 — "끝을 보지 않는 겨룸도 법도예요"의 사람). 보는 손: `knot.carnival` · `knot.inn`(여관 판을 치른 손이라 소문으로 말해도 참).
- 사연 첫 문단: "칙령 뒤로 로산나의 계단 판을 두고 놀이냐 결투냐 말이 많아요. 여관 판 뒤로 놀이를 새로 짰는지, 요즘은 칼을 낮게 들고 시작하는 길도 있대요. 그 여자는 가면을 스치면 고쳐 쓰고 위아래로 찔러요."
- 둘째 문단: "이번엔 판관께 보여도 될 놀이로 끝내 주세요. 가면은 그 여자가 무너진 뒤에야 벗겨지니 서두르지 마세요. 다른 데를 베면 구경꾼이 야유해요."(조건 — 머리 유효타 · 무너진 뒤 · 다른 부위 감점 — 의 설명은 S0과 같은 뜻)
- 해냄 "가면이 계단에 굴렀대요. 놀이로 끝났다고들 해요." · 부분 "가면 말고 딴 데도 베었대요. 결투 같았다니 깎을게요." · 못 해냄 "가면이 그대로예요. 놀이냐 결투냐 말만 늘었네요. 보수는 못 드려요." · 거절 "그래요. 계단 판은 오늘도 그냥 둘게요." · 흥정 줄은 `clara_mask.tres` 그대로.
- 첫 문단은 S0 · kept · failed의 첫 문단과 다르다(⑧ 사). 사연 전체 280자 안(어림 175).

**`data/story/news/rosanna_face.tres`(새)**: "피포 공방 뒷마당에서 로산나가 맨얼굴로 낮은 칼을 익힌다고 한다. 판에서는 여전히 가면이라나."(52) — `carnival_kept` 손(사육제 끝 판에서 그녀의 맨얼굴 절을 본 손). 피포 소식 `pippo_sign_kept`("간판 아래 자리 … 맨얼굴의 옛 도제")와 이어진다. 판에서는 가면이다(노트 240행 — 맨얼굴을 판에 세우지 않는다).

**`data/story/news/rosanna_mask.tres`(새)**: "가면 놀이패의 로산나가 가면을 새로 맞췄다고 한다. 놀이도 새로 짰다나."(40) — 그 밖의 모든 손.

## 작업 목록

구현은 Sonnet 구현자(메인이 작업 폴더를 정함), 메인은 diff만 본다. **`scripts/` 0줄.** 테스트 함수 손댐은 2939 · 2944의 것뿐 — 그 밖을 고쳐야 하면 멈추고 보고.

- 구현자에게: Edit로만 고치고 고친 뒤 다시 읽지 않는다. **편집은 파일 하나 · 표 한 줄 · sub_resource 하나씩 작게.** 작업 폴더 `C:\godot\bravi-096e2`의 파일은 고칠 범위를 한 번 Read한 뒤 Edit(Grep은 Read로 치지 않는다), 긴 문서(`characters.md` · `BACKLOG.md`)와 30KB 넘는 테스트 파일은 통째로 읽지 않고 이 계획이 적은 줄 범위만. `.tres`의 `load_steps`를 맞추고 새 sub_resource는 쓰는 자리보다 앞에. 불러온 자원은 고치지 않는다(테스트는 `duplicate()`). 새 이름(`sl6` · `cl6` · `sp6` · `tier_6`(11 안) · `clara_mask_s2` · `milliner_hold_s2_pre_mask` · `first_blood_usurer_s2_pre_exam` · `rosanna_face` · `rosanna_mask` · `act_gate` · `act_copy` · `act_same_as` · `late_gate` · `late_copy` · ⑧ 바 · ⑧ 사 · 결정 2937~2948)을 Grep해 겹치지 않게. 사본은 원본 파일을 통째로 옮겨 쓰고 이 계획이 적은 칸만 바꾼다. 범위 밖의 떨어짐은 고치지 말고 보고. 기존 `walk` · `digest` 줄의 칸 0 변경. 사연 · 한마디 · 소식의 `length()`를 보고. `duel_music` 줄은 사본째 같게(`clara_mask_s2`만 `mus_duel_sly`).
- 차례: verifier 묶음 앞에 메인이 `powershell -ExecutionPolicy Bypass -File C:\godot\bravi\tests\wait_turn.ps1 -Name story-112 -MaxWaitSec 0`을 백그라운드로 걸어 "TURN"을 받고 같은 이름을 넘긴다. 끝나면(실패해도) `-Release`. `check.ps1 -Turn story-112`는 차례를 스스로 받는다. 폴링 · `sleep` 금지. verifier에게는 이 작업 폴더의 스크립트를 절대 경로로 준다. 출력은 UTF-8 파일 `%TEMP%\bravi-112b\`.

### 작업 0 — 바탕(메인)

| # | 할 일 | 완료 확인 |
|---|---|---|
| 0a | `git status` 깨끗 · HEAD `95a9bf0` 또는 그 뒤(`story-112`), `opponent_11` · `inn_3` · `marketday_2` · `tail_c7`의 마지막 커밋 | 보고서에 HEAD · 커밋 |
| 0b | 작업 트리들(`git worktree list`)에서 새 이름(위 목록) · 결정 2937~2948이 0인지 Grep | 0건 |
| 0c | 겹침(결정 2760): 공용 `main`을 fetch해 `git diff --stat HEAD...main -- data/opponents/opponent_11.tres data/commissions/chains/inn_3.tres data/commissions/chains/marketday_2.tres data/commissions/variants/clara_mask.tres data/commissions/variants/clara_mask_s1_kept.tres data/commissions/variants/clara_mask_s1_failed.tres data/commissions/variants/milliner_hold_pre_mask.tres data/commissions/variants/first_blood_usurer_pre_exam.tres data/days/tail_c7.tres data/day_schedule.tres tests` — 데이터는 빈 출력이어야 한다. 테스트 파일이 겹치면 줄 범위만 보고(합치지 않음 — `story_tables.gd` · `verify.ps1`은 112에서 이미 겹침). "규칙 갈래에 알릴 파일"을 HANDOFF 규칙 갈래 알림 줄로(계획 커밋과 함께) | 커밋 · 겹침 판정 한 줄 |
| 0d | **V0 봇 바탕**(지금 트리 — C1b 전): `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn story-112 -Budget 450 -Base HEAD -Head HEAD -Bots tierclean,tierwrong,rosamask,rosamaskwrong,rosamaskread,awning,awningwrong`. `PARTIAL`이면 같은 명령을 다시. 로그의 `stat,` · `score,` · `routes,` · `parts,` 줄을 verifier가 뽑기만 해 `%TEMP%\bravi-112b\v0-bots.txt`로 | 파일 경로 · 단계마다 판정 줄 |
| 0e | **V0 걷기**(verifier): `C:\godot\bravi-096e2\tests\run_story_walk.ps1 -Mode act2 -Long` → `walkfoe,` · `band,` · `walkchain,` · `walkknot,` 줄을 `%TEMP%\bravi-112b\v0-walk.txt`로 | 파일 경로 |
| 0f | `data/tales/purse_nella.tres`의 `decline_returns` · `decline_wait_days`로 소식 `wait_days` 15가 열쇠가 다시 오는 날이 아닌지(맞으면 16 — 2937) | 한 줄 |

### C1 — 단 · 까닭 · 소식

구현자는 두 걸음 — **C1a**(①~④) → 메인이 diff → **C1b**(새 구현자, ⑤~⑨). 각 구현자에게 경로 · 계획 버전 · 앞 걸음의 diff 요약을 넘긴다.

| # | 걸음 | 파일 | 할 일 | 확인 |
|---|---|---|---|---|
| ① | C1a | `docs/story/characters.md` 241 · 242 · 246행 | 2947의 rosanna 셋(한 줄씩 Edit — 사본 경로는 넣지 않음) + 옛 구절 Grep 명단 | T422~T425 |
| ② | C1a | `chains/inn_3.tres` | 정산 한마디 셋을 "글의 정본"으로 통째로. ①의 명단에 인용이 있으면 "인용이 있으면" 칸으로. 세 줄의 `length()` 보고 | 구현자 보고(≤ 56) · T490 |
| ③ | C1a | `chains/marketday_2.tres` | 첫 문단의 버릇 귀띔 문장 바로 앞에 한 문장. 사연 전체 · 첫 문단의 `length()` 보고 | T117 · 버릇 귀띔 |
| ④ | C1a | `data/story/news/rosanna_face.tres` · `rosanna_mask.tres`(새, `pippo_sign_kept.tres`의 꼴) · `data/day_schedule.tres`(ext_resource 둘 · `news` 끝 두 줄 · `load_steps` 295 → 297) | 2941 · 정본. 글의 `length()` 보고 | T411 · T412 |
| ⑤ | C1b | `data/opponents/opponent_11.tres` | 2938(새 sub_resource 넷, `tiers` 끝 · `load_steps` 56 → 60). 보고에 셈(길이 2.8 · 2.95 · 읽을 양 · 걸음 0.6 · 0.65 · 길별 칸 줄) | T413 · T414 · T427 |
| ⑥ | C1b | `tests/story_tables.gd` | `LATE_TIERS` 한 줄 · 189행 주석(2939) | T427 · T409 ④ |
| ⑦ | C1b | `tests/eleventh_opponent_tests.gd` | 2939의 `FROM_DAYS` · `TIER_NAMES` · 단 수 · 날 → 단 · `style_label` · T413 이름 · `TELL_TIERS` | T413 · T414 |
| ⑧ | C1b | `tests/verify.ps1` 306 · 311~313 · 416 · 432 · 433행 | 2945의 단 고정 다섯 · 주석 둘 | 다섯 단계가 V0과 같음(V2) |
| ⑨ | C1b | (Grep · 보고) | 로산나의 단 수 · 끝 단 · 끝 단의 길 목록 · 옛 끝 단(5단)을 박은 단언(연습 화면의 단 고르기, `pattern_cell_tests`, `ui_shots`, `meet_tests` 등) — ⑦ 밖의 명단만(고치지 않음) | W1 |

- **확인 ①**(메인, C1b 뒤): `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn story-112 -Budget 450 -Long -Bots tierclean,tierwrong,rosamask,rosamaskwrong,rosamaskread,awning,awningwrong` → 기대 요약: `fail:` 줄이 `storygold500`(골든 — 다시 쓰기 전)과, 있으면 이벤트 골든뿐. **`storygold`(OLD14) · `storygold100`은 OK**, `storylong` OK. 고른 테스트 조각 · 스모크 · 통계 층 · 11 찍기(상대 · 패턴) OK, 봇 단계는 VERIFY 판정이 OK. UI 장은 SAME(바뀐 글이 보이는 장이 있으면 그 장만 다름) — 그 밖이면 멈춤. 패턴 찍기의 장 수가 11에서 늘면 그대로 받는다(P1이 본다). `PARTIAL`이면 같은 명령을 다시(고름이 Full이라 한두 번 날 수 있다). 다른 `fail:`이면 구현자에게 돌려보낸다(T413 · T414 · T113이면 2938의 셈 · 칸부터, T427 · T409면 2939의 표부터, T411이면 2941의 칸부터).
- **V1**(verifier, 차례 `story-112`, 명령 하나씩):
  ① 0e와 같은 명령 → 같은 넷 갈래 줄을 0e와 기계로 견줌 — 기대 **다름 0**(돈 · 판 · 매듭은 단과 상관없다). 다르면 그 줄 이름을 보고(소식이 걷기 줄에 실리면 그 줄만 다를 수 있다 — 메인이 고른다).
  ② 골든 쓰기 전 지금 파일을 `%TEMP%\bravi-112b\golden-c0\`에 복사 → `story_walk_500` 다시 쓰기(112 V1 ②와 같은 명령의 500일 것만) → `RESULT: OK`. OLD14 · 100일은 쓰지 않는다.
  ③ 2946 C1의 견줌 ① · ②와 처음 다른 날 · 바뀐 줄 수 · 칸 종류별 수. 하나라도 어긋나면 새 골든을 옛것으로 되돌리고 멈춤.
  ④ 이벤트 골든(2946 — 쓰기 전 견줌 → `-Write` → 다시 견줌).
  ⑤ `git status --porcelain -- tests/golden` → `story_walk_500.txt`와 `event_digest.txt`만.
- **V2**(verifier, 커밋 없음): 확인 ①의 봇 로그에서 일곱 단계의 `stat,` · `score,` · `routes,` · `parts,` 줄을 0d와 나란히 "단계 · 줄 · 평균 길이 · 시간 초과 · 해냄 수(`tierclean` · `tierwrong`은 −) · V0의 수 · 2945 띠 판정 · 판당 수" 표로. 단을 박은 다섯은 V0과 글자까지 같은지 한 줄.
- **V2b**(verifier, 커밋 없음): 2945의 ㉮ · ㉯ · ㉰를 하나씩 → 앞 단 줄 대 새 단 줄을 같은 꼴의 표로. 확인 ①의 로그에서 T414 ⑤의 6단 INFO 줄(여섯 길의 뽑힌 수)도 옮긴다.
- **P1**(눈 판정 — 새 sonnet 하위 에이전트, 메인은 장을 읽지 않는다): 확인 ①의 11 패턴 찍기(또는 verifier의 `C:\godot\bravi-096e2\tests\run_pattern_shots.ps1 -Only opponent_11 -Tier 6`)에서 `sl6` · `cl6`의 예비 시작 장과, 견줌으로 5단 `sp4` · `cp4`의 예비 시작 장 — 볼 것: ㉠ `cl6`: 번호 고리 넷(왼 아래 · 가운데 허리 · 오른 허리 · 왼 위)이 예비 시작에 다 보이고 상태 글이 "가면 놀이"다 ㉡ `sl6`: 점선 길(왼 아래 → 가운데 아래 → 오른 아래 → 오른 허리)이 첫 장부터 보이고 `cl6`과 첫 장에서 갈린다 ㉢ 새 고리 · 점선이 HUD · 내 손 · 패리 띠 · 상태 글을 덮지 않는다(왼 아래 칸은 그녀가 처음 쓰는 첫 칸이다) ㉣ 고리가 같은 칸에 포개지지 않는다. 하나라도 밖이면 멈추고 메인이 고른다(뷰의 일이면 BACKLOG, 길이면 사다리와 같은 갈래). 판정 줄만.
- 커밋 **C1**(골든 · 이벤트 골든 포함 — V2 · V2b가 밖이면 C2 뒤에 한 번에).

### C2 — 사다리(밖일 때만)

| 파일 | 할 일 | 확인 |
|---|---|---|
| `opponent_11.tres` | 2945의 사다리 한 걸음씩(두 걸음까지, 커밋 없이) | V2′ |

- **V2′**: 밖이던 단계를 다시(한 번에 하나). 걸음 뒤 **확인 ①을 다시**(T113 · T414 · 골든은 단 칸만이라 그대로여야 한다 — 이벤트 골든 11 줄은 다시 씀).
- 커밋 **C2**(한 번).

### C3 — c7 문 자리 · 2막 사본

구현자 두 걸음 — **C3a**(데이터 ①~⑤) → 메인이 diff → **C3b**(새 구현자, 테스트 ⑥~⑪).

| # | 걸음 | 파일 | 할 일 | 확인 |
|---|---|---|---|---|
| ① | C3a | `variants/milliner_hold_s2_pre_mask.tres` · `variants/first_blood_usurer_s2_pre_exam.tres`(새) | 2942 — 짝의 통째 사본 + excluded 하나 | ⑧ 바 |
| ② | C3a | `variants/clara_mask_s2.tres`(새) | 2943 · 정본. 사연 · 한마디의 `length()` 보고 | ⑧ 사 · T117 · T490 |
| ③ | C3a | `variants/milliner_hold_pre_mask.tres` · `first_blood_usurer_pre_exam.tres` · `clara_mask.tres` · `clara_mask_s1_kept.tres` · `clara_mask_s1_failed.tres`(하나씩) | excluded에 한 칸씩(2942 · 2943) | ⑧ 가 나 · T426 |
| ④ | C3a | `data/days/tail_c7.tres` · `day_105` · `day_119` · `day_133` · `day_140` · `day_154` · `day_168.tres`(하나씩) | 2942 · 2943의 놓임(`clara_mask_s2`는 133 · 140 · 154 · 168과 꼬리만), `load_steps`. 파일마다 바뀐 목록 보고 | T409 ① ⑤ · ⑧ |
| ⑤ | C3a | `docs/story/characters.md` 82 · 183 · 242 · 247행 | 2947의 C3 몫(경로 넣기) | T422~T425 |
| ⑥ | C3b | `tests/story_tables.gd` | `DOOR_SLOTS` 두 줄의 칸 · 157행 주석(2944) | ⑧ |
| ⑦ | C3b | `tests/character_tests.gd` | 2944의 ⑧ 가 나 갈래 · ⑧ 바 · ⑧ 사 · 놓임 · 어김 둘 | ⑧ 전부 |
| ⑧ | C3b | `tests/week2_frame_tests.gd` | 2944의 `_folded_copies` · `_door_slot_of`/T409 ⑤ · `_flag_sets` · `_flags_stand` | T409 · T456 · T406 |
| ⑨ | C3b | `tests/chain_tests.gd` · `tests/stage6_tests.gd`(하나씩) | 2944의 같은 판 등록 | 조합 열쇠 · 6단계 판 수 |
| ⑩ | C3b | 이름을 박은 표들 · `tests/score_script_tests.gd` | 2944의 명단 Grep → 한 줄씩 더함, T490 두 줄 · `ROW_COUNT` 208 · 189행 주석, 의뢰 트리 수 | 표마다 · T490 |
| ⑪ | C3b | (보고) | ⑥~⑩ 밖에서 떨어질 만한 표(Grep `milliner_hold_pre_mask` · `first_blood_usurer_pre_exam` · `clara_mask_s1`의 이름 목록) — 명단만 | W3 |

- **확인 ②**(메인, C3b 뒤): `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn story-112 -Budget 450 -Long` → 기대 요약: `fail:` 줄이 `storygold500`뿐, 테스트 ALL PASS, `storygold` · `storygold100` · `storylong` OK, UI SAME. `PARTIAL`이면 다시. 다른 `fail:`이면 구현자에게(⑧이면 2942 · 2943의 칸, T409면 놓임 · 머리 날 파일, 표면 ⑩).
- **V3**(verifier, 차례 `story-112`): ① 0e의 걷기 → C1 뒤(V1 ①)와 견줌 — 기대 다름 0(같은 판 사본이라 상대 · 단 · 돈이 같다). ② 골든 복사(`golden-c1\`) → `story_walk_500` 다시 쓰기 ③ 2946 C3의 견줌 ① · ② ④ 이벤트 골든 `-SkipImport` 견줌만 → `OK … skipped 0`(쓰지 않음) ⑤ `git status --porcelain -- tests/golden` → `story_walk_500.txt`만.
- **V2b ㉱**(verifier, 커밋 없음): 2945 ㉱ → 표 한 줄.
- 커밋 **C3**(골든 포함).

### C4 — 문서(메인)

- 2947의 문서 목록. `docs/reports/112b-rosanna-late-tier.md`(10장 형식): 완료 기준의 줄, 단 셈의 결과(길 · 길이 · 읽을 양, 사다리를 썼는지), V2 · V2b 표 · T414 ⑤ 6단 INFO, 골든 두 번의 견줌, 한마디 · 사연 · 소식 글자 수, P1 판정, c7 손 넷의 표(자리 ② · ④), `check.ps1` 요약, 113 · 117 · 120에 넘기는 줄.
- **확인 ③**(메인, 문서를 고친 뒤 커밋 전): `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn story-112 -Budget 450 -Full -Long` → `CHECK: OK`(`PARTIAL`이면 같은 명령을 다시). 요약의 `INFO T424` 줄을 자리 표에.
- 커밋 **C4**. 그 뒤 HANDOFF 1번 "다음은 113"을 커밋하고 멈춰 `/clear`를 청한다(번호가 바뀜).

## 완료 기준

1. T413 OK(단 여섯 · 122일차 · 이름 표 여섯 줄 · T113 — 예비 그대로 · 읽을 양 늘어남 · 고유만 바뀜), T414 ①~⑤ OK(6단의 첫 칸 셋 · 쌍마다 휩쓸기 하나 · 이어 베기 하나 · 오른 상단 0 · 여섯 길 모두 바닥 위), T427 열세 줄 OK(11 6단 122 = `inn_3` 121 + 1, `ladder_max` 34), T409 ④ OK. 새 걸음 · 포즈 · 막는 법 줄 0.
2. 정산 한마디 세 줄 · `clara_mask_s2` 한마디가 56자 안(구현자 보고), `marketday_2` 첫 문단에 한 문장 · 사연 280자 · 문단 둘 · 첫 문단 끝이 버릇 귀띔, 소식 둘 60자 안, T117 · 버릇 귀띔 · T490 · T411 OK.
3. c7: 손 넷(자리 ② — 없음 / 막 / 마르치아 문 / 둘 다, 자리 ④ — 없음 / 막 / 사육제 문 / 사육제 문 + 여관 매듭)이 자리마다 하나씩 본다 — ⑧ 가~사 · T409 ①(여섯) ⑤ · T456 · T406 OK, 어김 단언 둘이 잡는다. 1막 · 막간 꼬리의 목록 · 판정은 그대로(골든 OLD14 · 100일 그대로).
4. 걷기 다름 0(C1 · C3). 골든 두 번의 견줌 ① · ② OK(C1 처음 다른 날 ≥ 122 · 단과 소식 칸만, C3 ≥ 105 · c7 이름과 그 표시만). 이벤트 골든 C1 `OK … skipped 0`(다시 쓴 줄은 11뿐), C3 그대로. 단을 박은 다섯 단계가 V0과 글자까지 같다.
5. V2 · V2b 표가 보고서에 있고 줄마다 2945의 띠 안이거나 사다리 두 걸음 뒤의 수가 볼 거리에. 판당 수(또는 T414 ⑤ INFO)가 표에.
6. P1 판정 OK(㉠~㉣). duel.md · commissions.md에 한 구절씩.
7. 노트가 2947대로(로산나 S1 · S2 〔판〕, 클라라 · 비토리오의 c7 줄), BACKLOG 096e3-1 · 102-3 · 103-2 닫음 · 096d2-2 · 096d-2의 c7 몫 닫음 · 112b-1~3, 마지막 트리에서 `check.ps1 -Turn story-112 -Budget 450 -Full -Long` → `CHECK: OK`, HANDOFF "다음은 113".

## 위험

- **W1 끝 단을 박은 테스트**: 로산나의 단 수(다섯)를 박은 곳은 T413이 안다(2939가 고침). 모르는 곳은 C1 ⑨의 명단과 확인 ①에서 드러난다 — 단언이 옛 끝 단의 결을 뜻하면 단 번호 5로, 실제 끝 단이 뜻이면 6으로 메인이 고르고 보고서 3번에 적는다(지우거나 느슨하게 하지 않는다).
- **W2 문 자리 틀의 손댐(tech 검토가 볼 곳)**: ⑧ · `_folded_copies` · `_door_slot_of` · `_flag_sets` · `_same_duel_base` · stage6에 갈래가 는다. 칸(`act_*` · `late_*`)이 없는 문 자리 여덟 줄은 한 글자도 다르게 돌지 않아야 한다 — 기존 어김 단언(⑧ 다 둘 · ⑧ 라 · ⑧ 마 셋)이 그대로 PASS이고 새 어김 둘이 잡는다. 갈래가 커져 C3b가 한 번에 안 끝나면 ⑥~⑧ / ⑨~⑪로 다시 나눈다(커밋은 C3 하나).
- **W3 파일 이름을 박은 표**: 2944의 명단 밖에서 새 사본 셋이 표에 없다고 떨어질 수 있다 — 같은 줄의 꼴로 더하고 명단을 보고서에(기대 목록을 느슨하게 하지 않는다).
- **W4 소식이 7장 뒤**: 112가 적은 "8장 뒤"와 다르다(2937 — 지금은 막힌다). 7장을 늦게 연 손은 소식도 늦다(첫날 + 15). 9장이 서면 8장 뒤로 옮길지는 BACKLOG 112b-2.
- **W5 늦게 만난 `inn_3`**: 121일차를 놓쳐 뒤에 만난 손은 6단의 그녀와 싸운 뒤 "놀이를 새로 짜겠대요"를 듣는다(다짐 꼴이라 어긋나지는 않는다 — 112 `letter_2`와 같은 결).
- **W6 까닭이 얇은 손**: `knot.carnival`이 있고 `knot.inn`이 없는 손이 7장을 늦게 열면 c7 126 · 133일차의 1막 글 판에서 6단을 먼저 만난다. 소식(모든 손)이 곧 따라온다 → BACKLOG 112b-1(c7 S0 · S1의 2막 글은 3막 로드맵이 고를지).
- **W7 골든의 다름이 넓음**: 2946 ②의 칸 밖이 다르면 멈춘다. 122일차(C1) · 105일차(C3) 전이 다르면 데이터를 먼저 의심. OLD14 · 100일이 바뀌면 멈춘다.
- **W8 확인의 길이**: 확인 ①은 상대 파일 · `verify.ps1`이 바뀌어 고름이 Full이고, ③은 `-Full -Long`이라 `-Budget 450`에서 `PARTIAL`이 한두 번 난다 — 같은 명령을 전경으로 다시. verifier는 한 명령씩.

## 규칙 갈래에 알릴 파일(작업 0c — HANDOFF의 알림 줄로)

- `data/opponents/opponent_11.tres` — 2막 늦은 단 `tier_6`(122일차): 새 쌍 `sl6`(휩쓸기) · `cl6`(이어 베기) — 왼 아래 첫 칸, 뿌리 `sp6`. 버릇 · 1단 · 기본 공격 · 판정 칸 0줄. 11을 `-Tier last`로 재는 규칙 갈래의 봇(단 없는 것은 1단)은 새 단이 든다. 규칙 갈래가 11을 고치면 T414(첫 칸마다 휩쓸기 하나 · 이어 베기 하나)와 T427 ②(앞 단과 고유 하나만 다름)를 지킨다.
- 의뢰: `chains/inn_3.tres`(정산 한마디 셋) · `chains/marketday_2.tres`(첫 문단에 한 문장), 새 `variants/clara_mask_s2.tres` · `variants/milliner_hold_s2_pre_mask.tres` · `variants/first_blood_usurer_s2_pre_exam.tres`, excluded를 더한 `variants/milliner_hold_pre_mask.tres` · `first_blood_usurer_pre_exam.tres` · `clara_mask.tres` · `clara_mask_s1_kept.tres` · `clara_mask_s1_failed.tres`(규칙 갈래의 R08 목록에 이 다섯이 있으면 excluded 칸이 겹친다 — 합칠 때 둘 다 남긴다).
- 날 · 소식: `data/days/tail_c7.tres` · `day_105` · `119` · `133` · `140` · `154` · `168`, `data/story/news/rosanna_face.tres` · `rosanna_mask.tres`, `data/day_schedule.tres`(`news` 두 줄).
- 테스트: `tests/story_tables.gd`(`LATE_TIERS` 줄 · `DOOR_SLOTS` 칸 다섯), `tests/character_tests.gd`(⑧ 바 · 사), `tests/week2_frame_tests.gd`, `tests/chain_tests.gd`, `tests/stage6_tests.gd`, `tests/eleventh_opponent_tests.gd`, `tests/score_script_tests.gd`(`ROW_COUNT` 208), 이름 표들(2944), `tests/verify.ps1`(`rosamask*` · `awning*` `-Tier 5`).
- 이벤트 골든의 11 줄, 골든 `story_walk_500`(OLD14 · 100일은 그대로).
- `docs/rules/duel.md` · `docs/rules/commissions.md`(C4 — 메인이 고친다).

## 되돌리기

- 단: `tier_6`과 새 sub_resource 넷을 지우고 `LATE_TIERS` 줄 · `eleventh_opponent_tests`의 표를 되돌리면 5단. `verify.ps1`의 고정 단은 그대로 두어도 같은 수다.
- 까닭: `inn_3` · `marketday_2`의 줄을 git의 옛것으로, 소식 두 파일과 `day_schedule` 두 줄을 지운다.
- 문 자리: 새 사본 셋 · 표 칸 다섯을 지우고 excluded 다섯 · `tail_c7` · 머리 날 파일 여섯을 git의 옛것으로. 테스트의 갈래는 칸이 없으면 쉬어 남겨도 같다. 골든 · 이벤트 골든은 git에서.

## 대신 고른 것

- 2937 112b = 단 · 까닭 · 소식 + c7 문 자리 + `clara_mask` 2막 사본, 커밋은 단을 먼저. 소식은 7장 뒤 15일(8장 뒤는 지금 막힘).
- 2938 로산나 6단 "새 가면" — 셋째 첫 칸(왼 아래)의 휩쓸기 · 이어 베기 쌍, 이름은 "가면 놀이" 그대로, 길 안의 칸이 다 다름(112-4 비킴).
- 2939 `LATE_TIERS` 키는 상대 그대로(첫 늦은 단) · `ladder_max` 34, T414 ⑤에 6단을 더해 판당 수를 자동으로 단언.
- 2940 까닭은 `inn_3` 정산 · `marketday_2` 첫 문단 · 소식 둘(모든 손) · `clara_mask_s2` 첫 문단.
- 2941 소문 둘은 `carnival_kept`로 가른 소식 둘, 그 밖 손은 사육제를 안 치른 손까지.
- 2942 c7 두 자리에 막 문을 겹친 막 사본(2막 S2와 같은 판 · 같은 글).
- 2943 `clara_mask`의 2막 사본은 늦은 문 `knot.inn`(`story.open.league`는 표시 꼴상 문이 될 수 없음).
- 2944 `DOOR_SLOTS`의 칸 다섯과 ⑧ 바 · 사, 칸이 없는 줄은 그대로.
- 2945 `rosamask*` · `awning*`을 5단으로 박고, 한 번 재기 넷(`inn_3` · `marketday_2` · 읽는 손 · `clara_mask_s2`), 사다리는 사슬 끝만 줄이고 쌍은 빼지 않음.
