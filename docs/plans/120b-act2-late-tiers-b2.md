# 계획 120b — 2막 늦은 단 ㄴ 둘째: 브루노 9단 「떼어 놓는 휩쓸기」 · 베아트리체 8단 「다시 내민 베기」와 117-4 한마디 맞춤

- 계획 번호: 120b(120의 덧계획) · 버전 **v1** · 2026-12-16
- 개발 단계: 6단계 뒤 메인 스토리 묶음(진행 중 ①). 범위의 원본은 `docs/plans/120-act2-late-tiers-b.md` 3107(120b 줄) · 덧계획 절. 메인이 대신 고르는 묶음이다.
- 작업 폴더 `C:\godot\bravi-096e2`, 가지 `story-120`(HEAD `de27a76` — 120 끝)에서 잇는다. 믿는 바탕 `check.ps1 -Long` OK `k1-cb5c8e6`. 차례 이름 `story120`.
- 번호: 결정 **3119~3129**. 새 테스트 ID 0(다음 빈 번호 T474는 그대로). 의뢰 트리 251 · T490 `ROW_COUNT` 404 · `ONE_OFFS` 52 · 상대 18 · UI 202는 그대로, `data/day_schedule.tres` `load_steps` 424 → **425**(새 소식 하나).

## 사용자에게 물을 것

- **없다(막는 것 0).** 단계를 넘지 않는다(097 안).
- 메인이 대신 고름(막지 않음, 되돌리기 쉬움 — 보고서 4번의 알림으로): **3119** `after_day` 갈래를 짓지 않음(`beatrice_show`는 이야기다), **3120** 브루노 9단의 꼴, **3121** 베아트리체 8단의 꼴, **3122** 까닭의 자리(소식 하나 · 첫 문단 둘 · `beatrice_show` 한마디 넷).
- 알릴 것: 다음은 120c(같은 번호)라 `/clear` 없이 잇는다. 컨텍스트가 200k 이상이면 C3 커밋 뒤에 끊는다. `-Full`은 120d의 문서 커밋 앞.

## 근거

- **범위**: 120 3107 — "120b = 02 브루노 9단(189일차 = `bruno_yard_*` 188 + 1) · 06 베아트리체 8단(206일차 = `beatrice_show` 205 + 1) · 117-4 한마디 맞춤(어긋나면 한마디만)". 규칙은 120과 같다 — 버릇 · 판정 칸 · 기본 공격 0줄, `scripts/` 0줄, 새 포즈 0(2171), T113, T551(관중 앞에서의 재주를 그 상대가 모든 단에서 낼 수 있음), 새 고정 날 판 0, 220 · 222 · 226~240일차는 쓰지 않음.
- **120에서 겪은 것**(보고서 3번): ① 연습 화면 단 고르기 항목 수 단언이 명단에 없어 첫 check가 실패했다(`seventh_opponent_tests.gd` T143 ③) — 이번엔 표에 넣는다(3123). ② 길 이름은 구현자가 지었다 — 이번엔 계획이 정한다. ③ C1 check는 `storygold500`만 FAIL인 채 커밋(C2가 다시 쓰는 자리) — 같은 꼴로 받아들인다.
- 데이터 · 코드로 확인한 것(트리 `de27a76`):
  - **두 궤적 판은 모두 이야기다** — `data/tales/bruno_yard_kept.tres` · `_failed` · `_declined` 모두 `from_day = 188`(요구 플래그 `story.end.rite.kept` / `.failed` / `.declined`), `data/tales/beatrice_show.tres` `from_day = 205`(플래그 없음, 거절 뒤 다시 옴 0). `beatrice_show`는 `data/days/day_205.tres`의 머리이기도 하지만 `sched.tales`에 이야기로 있어 T427 ①(`tests/character_tests.gd` 1500~1502행 — `after_tale`의 `from_day`)이 그대로 읽는다. 늘 해냄 손(골든 `story_walk_500.txt`)은 `bruno_yard_kept`를 189일차, `beatrice_show`를 205일차에 만난다.
  - **02 브루노**(`data/opponents/opponent_02.tres`, 머리 줄 `load_steps=83format=3` — 띄어쓰기 없음): 단 8(4 · 5 · 6 · 7 · 9 · 11 · 53일차, `tiers` 979행). 8단(906~909행)은 앞 휩쓸기 뿌리만 `pattern_sweep_t8`(887행 — 변주 여덟, 둘레 휩쓸기 `sweep_round` · `sweep_round_up` 851 · 869행)이고 되돌려 휩쓸기 뿌리는 7단의 `pattern_sweep_back_t7`(729~746행 — 변주 여섯) 그대로다. 걸음 자원: `sweep_lr_end`(162 — 방향 2 · 높이 [1] · "휩쓸기") · `sweep_rl_end`(186 — 0 · [1] · "되돌려 휩쓸기") · `sweep_lr_low_mid`(240 — 1 · [2] · "휩쓸기") · `sweep_lr_low_end`(252 — 2 · [2] · "휩쓸기") · `sweep_rl_low_mid`(343 — 1 · [2] · "되돌려") · `sweep_rl_low_end`(355 — 0 · [2] · "되돌려"). 가운데에서 시작하는 휩쓸기는 `sweep_vert` · `sweep_back_vert`(524 · 542 — 방향 1, `pose_big_cut_tell`, 쥠 160 · 거둠 −11.5). 096d는 다른 가족 이름의 걸음을 쓸 때 이름만 바꾼 사본을 지었다(`sweep_return_top_mid` 827행 — `sweep_rl_top_mid`의 "휩쓸기" 사본). 색 `Color(0.62, 0.12, 0.5, 1)`.
  - **06 베아트리체**(`data/opponents/opponent_06.tres`, `load_steps=57format=3`): 단 7(7 · 9 · 11 · 13 · 15 · 57일차, `tiers` 660행). 7단 뿌리 `root_t7`(605~622행 — 변주 일곱, 내민 베기 `route_shown` · `route_shown_low` 571 · 588행: 진짜 (왼, 위) → 헛손질 (오, 위) / (가, 위) → 진짜 (가, 중·하) / (오, 하)). 걸음: `s_feint_r_up`(283) · `s_feint_c_up`(250) · `s_real_l_mid`(332 — 0 · [1]) · `s_real_l_low`(234 — 0 · [2]). 헛손질의 한계(`docs/rules/duel.md` 63행): 마지막은 진짜 · 진짜 하나 이상 · 헛손질 둘까지 · 헛손질과 그다음 진짜의 칸이 겹치지 않음. T551(`tests/flourish_tests.gd` 604행): `dojo_2`(06)가 모든 단에 헛손질 · 큰 베기 · 버릇을 요구한다.
  - **2막에 02 · 06이 서는 판**(늘 해냄 손의 골든과 `data/commissions` Grep): 02 — 꼬리 `legs_only_s2*`(늘 해냄 191일차부터 이틀 · 사흘 걸러), 197 `concetta_stall`(이야기, 플래그 없음), 215 `pippo_cap`(이야기, 플래그 없음 — 119c가 "끝 단 8"로 지은 판). 06 — 206 뒤에는 **꼬리뿐**(`sister_hat_s1_kept` 늘 해냄 220 · `usurer_hand_s1_done` 226 · `milliner_hold_s2*` 등). 꼬리 사본의 글은 고치지 않는다(2631 — 99일차부터 같은 글).
  - **소식**: 10장(`draft`, 192)이 일정의 마지막 장이라 그 뒤 소식은 못 세운다(`scripts/story/story_text.gd` 396행 "after_chapter가 마지막 장"). 9장(`rite` 164) 뒤 소식의 자리는 1~26(403행 — 192 − 164 − 2), 지금 1 · 3 · 8 · 10 · 14 · 16, 열쇠가 다시 오는 날 2 · 4(407~411행).
  - **봇**(`tests/verify.ps1`): 02 · 06을 `-Tier last`로 재는 것은 `tierclean` · `tierwrong`(144 · 145행)과 **`r08cfastlast`(465행 — `data/trials/r08c_before_feast.tres`, 02)**. 나머지 02 · 06 판(`hold*` · `wide*` · `once*` · `vet*` · `lace2*` · `dojo2*` · `r09*` · `r10clace2` 등)은 단이 박혀 있다.
  - **테스트 표**: `tests/style_tests.gd` 38 · 42행(`FROM_DAYS` 02 · 06), `tests/week2_frame_tests.gd` 47 · 48행(T196), `tests/sixth_opponent_tests.gd`(25 `FROM_DAYS` · 34 `BAG_SIZES` · 42~51 `ROUTE_SPECS` · 53 `ROUTE_HEAD_NAMES` · 55~63 `TIER_ROUTES` · 65~73 `TIER_NAMES` · 714 · 715 `StyleTierPick` "기대 7"), `tests/story_tables.gd` 220행 `LATE_TIERS`. 02의 단 수를 박은 단언은 찾지 못했다(096d는 `FROM_DAYS` 둘만 고쳤다). `tests/practice_screen_tests.gd` 580행 "기대 9"는 만든 상대(8단 + 1)라 상관없다. 브리프가 짚은 `second_opponent_tests.gd`에는 단 표가 없다(그림 테스트).

## 목표와 범위

이번 작업으로 확인할 결과:

1. **브루노가 189일차부터 9단 "떼어 놓는 휩쓸기"** — 되돌려 휩쓸기 뿌리에 가운데에서 한쪽으로 쓸고 아래로 되짚어 반대쪽 끝까지 가는 4점 길 둘이 낀다. 188 `bruno_yard_*`의 사연("판을 말리는 쪽") · 한마디("떼어 놓는 칼" — 그대로)가 먼저 비추고, 9장 첫날 + 25의 폐점 소식 · 197 `concetta_stall` · 215 `pippo_cap`의 첫 문단이 잇는다.
2. **베아트리체가 206일차부터 8단 "다시 내민 베기"** — 7단 내민 베기와 같은 첫 두 타 뒤에 셋째가 처음 내민 왼 줄로 돌아오는 3타 길 둘이 낀다. 205 `beatrice_show`의 한마디 넷(해냄 · 부분 · 못 해냄 · 거절)이 모든 손에 까닭을 싣는다.
3. 117-4가 닫힌다 — 브루노 한마디는 단과 맞아 그대로, 베아트리체 한마디는 모양 한 구절을 더하고 거절 한마디에 까닭을 더한다.
4. 두 단 모두 T113 · T427(앞 단과 고유 하나만 다름) · T551 안. 새 포즈 0, 새 막는 법 줄 0.
5. 봇 판의 다시 잰 수가 V0과 나란히 있고 띠 안이다. 한 번 재기 여섯(새 단이 실제로 서는 판)의 수가 보고서에 있다.
6. 골든: `story_walk_500`만 다시 쓰고 처음 다른 날 ≥ 189, 다른 칸은 02 · 06의 단 칸뿐. 100일 · OLD14 골든 그대로. 이벤트 골든은 02 · 06 줄만.
7. 걷기 손 여섯의 첫 만남 표(작업 0ⓒ)가 보고서에 있고, 까닭보다 먼저 새 단을 만나는 손은 BACKLOG에 수와 함께 있다.

범위 밖: 08 · 12 · 13의 2막 단과 페루초의 놀라움 · 코르넬리아 S2 사본(→ 120c · 120d). 새 의뢰 · 이야기 · 날 파일 0, 꼬리 사본 글 0줄(2631), `scripts/` 0줄.

## 설계 결정

3119. **표 — `after_day` 갈래는 짓지 않는다**(대신 고름): 120 3107은 `beatrice_show`를 날 파일의 판으로 보고 `after_day` 갈래를 적었으나, 그 판은 이야기 `data/tales/beatrice_show.tres`(205)이기도 해 `after_tale`로 선다. 표 코드 · T427은 고치지 않는다.
- `tests/story_tables.gd` `LATE_TIERS` 끝에 두 줄: `"opponent_02_act2": {"opponent": "opponent_02", "tier": 9, "from_day": 189, "after_tale": "bruno_yard_kept", "decision": 3120}` · `"opponent_06_act2": {"opponent": "opponent_06", "tier": 8, "from_day": 206, "after_tale": "beatrice_show", "decision": 3121}`. 브루노의 궤적은 이야기 셋(9장 끝 표시로 갈림)이라 `from_day`가 같은 `bruno_yard_kept` 하나를 이름으로 든다 — 219행 주석 끝에 " 궤적이 같은 날의 이야기 여럿이면 하나를 든다(opponent_02_act2 — bruno_yard 셋, 결정 3119)."
- T427 ③은 같은 상대의 다른 늦은 단(02 8단 · 06 7단)을 빼는 2925 갈래가 그대로 일한다. T409 ④(`week2_frame_tests.gd` 1750~1753행)도 고칠 것 없음.
- 되돌리기: 쉽다 — 두 줄을 지우면 지금 꼴.

3120. **브루노 9단 "떼어 놓는 휩쓸기"**(189일차 = `bruno_yard_*` 188 + 1):
- 뜻: 2막의 그는 "칼을 차고 판을 말리는 쪽"(`bruno_yard_*` 사연)이고, 한마디가 "휘두르던 칼을 이젠 떼어 놓는 데" · "떼어 놓는 칼은 더 익혀야겠소"를 깔았다(117 3065 — 세 결과 모두 그 칼을 익히는 중이라는 말이라 9단의 그날에도 참이다). 8단(둘레 휩쓸기 — 한 바퀴 돌아 처음 줄로)에서 한 걸음: **가운데에 끼어든 칼이 한쪽을 밀어내고, 아래로 되짚어 반대쪽 끝까지 민다.** 휩쓸기 가운데 처음으로 길의 양 끝을 다 치고 방향을 한 번 뒤집는 길이다. 더 빠르지 않고 결이 다르다(2171).
- **되돌려 휩쓸기 뿌리에 넣는다**: 8단은 앞 휩쓸기에만 길을 더했다(`docs/rules/duel.md` 110행 "앞 휩쓸기가 더 자주 나온다"). 이번엔 되돌려 쪽이라 쏠림이 덜하고, T427 ②(고유 하나만)를 지킨다.
- 새 sub_resource 일곱(`load_steps` 83 → **90** — 머리 줄은 숫자만 바꾼다. 차례 걸음 셋 → 뿌리 둘 → `pattern_sweep_back_t9` → `tier_9`, 자리는 `tier_8`(906~909행) 뒤 · `raise_up` 앞):
  - 걸음 `part_r_end`: `sweep_lr_end`의 사본(방향 2 · 높이 [1] · `pose_sweep_lr_end` · 쥠 −41.9 · 0.6), `attack_name = "되돌려 휩쓸기"`.
  - 걸음 `part_l_low_mid`: `sweep_lr_low_mid`의 사본(1 · [2] · `pose_sweep_lr_mid` · −15.6 · 0.6), 이름 "되돌려 휩쓸기".
  - 걸음 `part_l_low_end`: `sweep_lr_low_end`의 사본(2 · [2] · `pose_sweep_lr_end` · −41.9 · 0.6), 이름 "되돌려 휩쓸기". (셋은 096d `sweep_return_top_mid`의 꼴 — 가족 이름만 다른 사본.)
  - 뿌리 `sweep_part_r`: `attack_name = "떼어 놓는 휩쓸기"`, 방향 1 · `heights = [1]` · 예비 1.0 · 회수 1.8 · 무게 1.0 · `is_big` · `sweep` · `signature`, 포즈 · 쥠 · 거둠은 `sweep_vert`(`pose_big_cut_tell` 160 · `pose_big_cut_strike` −11.5), 색 같음, `chain = [part_r_end, sweep_rl_low_mid, sweep_rl_low_end]`.
  - 뿌리 `sweep_part_l`: 같음, `chain = [sweep_rl_end, part_l_low_mid, part_l_low_end]`.
  - `pattern_sweep_back_t9`: `pattern_sweep_back_t7`의 사본, `variants` = 7단의 여섯 + `sweep_part_r` · `sweep_part_l`.
  - `tier_9`: `from_day = 189`, `attacks` = `tier_8`의 목록에서 `pattern_sweep_back_t7` → `pattern_sweep_back_t9`. `tiers` 끝에.
- 셈: 칸 (가, 중) → (오, 중) → (가, 하) → (왼, 하) · (가, 중) → (왼, 중) → (가, 하) → (오, 하) — 한 길에 같은 칸 0, 이웃 줄로만 옮김. 길이 1.0 + 0.6 × 3 = **2.8초**(≤ 3.5) · 4타 · 타격 사이 0.6. "되돌려 휩쓸기"의 가장 짧은 예비는 그대로 0.6, 새 이름의 예비 1.0. 새 포즈 0, 막는 법 줄 0(휩쓸기 줄이 이미 있다).
- 판당: 되돌려 휩쓸기 뿌리를 고를 때 아홉 길 가운데 둘(무게 그대로).
- 그날 화면 단이 바뀌는 판(8 → 9): 189일차부터의 꼬리 `legs_only_s2*`, 197 `concetta_stall`, 215 `pippo_cap`.
- 되돌리기: 쉽다 — 일곱을 지우면 8단.

3121. **베아트리체 8단 "다시 내민 베기"**(206일차 = `beatrice_show` 205 + 1):
- 뜻: 205일차 그녀는 끝을 보지 않는 판을 광장에 팔고, 한마디가 "다음엔 제 칼도 구경꾼 앞에서 보여 줄래요"를 깔았다. 구경꾼 앞의 칼은 박수 받은 수를 **한 번 더** 보여 준다. 7단(늘 빈 고리이던 왼 위 첫 칸이 진짜)에서 한 걸음: 같은 첫 두 타 — 진짜 왼 위, 헛손질 — 뒤에 셋째가 **처음 내민 왼 줄로 돌아온다**. 읽을 것은 셋째 고리의 자리 하나다(같은 시작, 다른 끝). 노트 S3("기록되는 판 앞에서 속임을 거둔다")보다 앞이라 헛손질은 남긴다.
- 새 sub_resource 넷(`load_steps` 57 → **61**, 숫자만. 차례 `route_encore` · `route_encore_low` → `root_t8` → `tier_8`, 자리는 `tier_7`(624~627행) 뒤 · `[resource]` 앞):
  - `route_encore`: `route_shown`의 사본(방향 0 · 높이 [0] · 예비 0.9 · 회수 1.2 · 무게 2 · `signature` · `feint` 없음 · 포즈 · 색 같음), `attack_name = "다시 내민 베기"`, `chain = [s_feint_r_up, s_real_l_mid]`.
  - `route_encore_low`: `route_shown_low`의 사본, 이름 같음, `chain = [s_feint_c_up, s_real_l_low]`.
  - `root_t8`: `root_t7`의 사본(이름 "속임 베기" 그대로), `variants` = 7단의 일곱 + `route_encore` · `route_encore_low`.
  - `tier_8`: `from_day = 206`, `attacks` = `tier_7`의 목록에서 `root_t7` → `root_t8`. `tiers` 끝에.
- 셈: 칸 (왼, 위) → 헛(오, 위) → (왼, 중) · (왼, 위) → 헛(가, 위) → (왼, 하). 길이 0.9 + 0.6 + 0.65 = **2.15초** · 3타 · 타격 사이 ≥ 0.6. 헛손질 한계(마지막 진짜 · 헛손질 하나 · 헛손질과 다음 진짜의 칸 다름) 안. 한 길에 같은 칸 0. T551: 8단에도 헛손질 · 큰 베기 · 버릇이 있다. 새 포즈 0, 막는 법 줄 0.
- 판당: 속임 베기 뿌리를 고를 때 열 길 가운데 둘(무게 그대로).
- 그날 화면 단이 바뀌는 판(7 → 8): 206일차부터의 꼬리 `sister_hat*` · `usurer_hand*` · `milliner_hold*`(2막 손의 꼬리 날 파일의 06 판 모두).
- 되돌리기: 쉽다 — 넷을 지우면 7단.

3122. **까닭이 실리는 자리**(2171 · 093-6 · 120 D1 — 새 단을 처음 만나는 판 앞이나 그 판의 첫 문단, 한마디는 모든 결과에 참):
- **브루노**:
  - ① 188 `bruno_yard_*`(이야기, 모든 9장 끝 표시) — 사연 둘째 문단 "나는 칼을 차고 판을 말리는 쪽이오"(거절 손도 듣는다) · 한마디 셋 "떼어 놓는 칼"(117 그대로 — 117-4: 단과 맞아 고치지 않음).
  - ② 새 소식 `data/story/news/bruno_apart.tres` — `after_chapter = &"rite"` · `wait_days = 25`(늘 해냄 189일차 = 9단 첫날의 폐점) · `needs_end = ""` · 표시 없음. 25는 자리 1~26 안이고 열쇠가 다시 오는 날 2 · 4와 9장 뒤 소식 여섯(1 · 3 · 8 · 10 · 14 · 16)을 비킨다. 걸리면 멈추고 메인이 고른다(24 · 26 가운데). `data/day_schedule.tres`: ext_resource 하나(`n_bruno_apart`, 283행 `n_bastiano_stand`의 꼴) · `news` 배열(434행) 끝에 하나 · `load_steps` 424 → 425.
  - ③ 197 `concetta_stall` 첫 문단 · ④ 215 `pippo_cap` 첫 문단 — 버릇 귀띔 문장("그 아저씨는 다리를 …" · "그 사람은 다리를 …") **바로 앞**에 한 문장(120 3117의 자리). 둘 다 플래그 없는 이야기라 모든 손이 만난다. 197은 9장을 늦게 여는 손(아래)이 9단을 만나는 첫 **고칠 수 있는** 판이다.
  - 손마다(작업 0ⓒ가 걷기로 확인): 9장 164 손(늘 해냄 · 반반 · 반반b) — yard 188~189 → 소식 189 → 첫 꼬리 191. 9장 열쇠 거절 손(169) — yard 188~ → 첫 꼬리 191 → 소식 194. **9장 202 손(못 해냄 · 다친 손)** — yard는 9장 끝 표시 뒤(≥ 202), 소식 227이라 189~197의 꼬리에서 9단을 까닭 없이 먼저 만날 수 있다. 꼬리 사본은 못 고치므로(2631) 197 `concetta_stall`이 그 손의 첫 까닭이다 — 받아들이고 BACKLOG 120b-1(120-1의 꼴, 구간 약 8일)로.
- **베아트리체**: 206 뒤에 06이 서는 판은 꼬리뿐이라 첫 문단에 실을 자리가 없다. 그래서 205 `beatrice_show`(플래그 없는 이야기 — 모든 손이 만난다)의 **한마디 넷**이 싣는다:
  - 해냄 · 부분 · 못 해냄 — 117의 "다음엔 제 칼도 (구경꾼 앞에서) 보여 줄래요"를 두고 모양 한 구절 "처음 내민 쪽으로 한 번 더요"를 더한다(세 결과 모두 그녀의 다음 계획이라 참 — 120 D2). 117-4: 단과 어긋나지 않으나 06의 모양을 실을 다른 자리가 없어 한마디를 고친다.
  - 거절(`decline_line`) — 지금 "그럼 구경값은 콘체타 좌판에나 보태라죠."에 까닭 한 문장 "다음엔 제 칼도 보여 줄래요."를 더한다(거절 손 — 120 ③). 모양은 싣지 않는다(길이).
  - 손마다: 쇼를 205일차(또는 다시 온 날)에 만난 손은 206 뒤 첫 06 판(늘 해냄 220 꼬리) 앞에 까닭을 듣는다. 쇼를 206 뒤로 미뤄 만난 손이 그 앞에 06 꼬리를 만나면 W2 · BACKLOG 120b-1에 수를 적는다(작업 0ⓒ).
- 귀띔 구절은 몸짓과 모양만(몇 초 · 어느 칸인지 말하지 않는다), 소문 · 짐작 꼴(아홉 · 열 길 가운데 둘이라 늘 그런다고 하지 않는다): 브루노 "싸움을 떼어 놓듯 가운데서 양쪽으로" · "둘 사이에 끼어들어 양쪽으로", 베아트리체 "처음 내민 쪽으로 한 번 더".

3123. **테스트 · 봇 단계의 단**(120 3112와 같음 — 고칠 표를 미리 적는다):
- `tests/style_tests.gd` 38행 끝에 189 · 42행 끝에 206(T113). `tests/week2_frame_tests.gd` 47행 `2:` 끝에 189 · 48행 `6:` 끝에 206(T196).
- `tests/sixth_opponent_tests.gd`: 25 `FROM_DAYS` 끝에 206 · 34 `BAG_SIZES` 끝에 11(8단 가방은 7단과 같은 꼴) · `ROUTE_SPECS`에 `"다시 내민 베기": [[0, [0], false, 0.9], [2, [0], true, 0.6], [0, [1], false, 0.65]]` · `"다시 내민 베기 낮게": [[0, [0], false, 0.9], [1, [0], true, 0.6], [0, [2], false, 0.65]]` · `ROUTE_HEAD_NAMES`에 두 키 → "다시 내민 베기"(52행 주석에 "8단도(계획 120b)") · `TIER_ROUTES` 여덟째 줄 = 일곱째 + 두 이름 · `TIER_NAMES` 여덟째 줄 = 일곱째와 같음 · **714 · 715행 `item_count != 7` → 8, 글 "기대 7" → "기대 8"**(120에서 빠졌던 꼴).
- 02의 연습 화면 항목 수는 `style_tests.gd` 909행이 `tier_count()`와 견주어 고칠 것 없음. 나머지는 C1b ⑨의 Grep 명단으로만(`tests/` · `tests/fixtures/` · `tests/verify.ps1`에서 `opponent_02` · `opponent_06` · `BRUNO_PATH` · `BEATRICE_PATH` · `tier_count` · `item_count` · `"단이` · `53` · `57` · `둘레 휩쓸기` · `내민 베기`) — 기본 규칙은 120 3112(옛 끝 단의 결을 뜻하면 단 번호로 박고, "끝 단"을 뜻하면 새 단으로, 지우거나 느슨하게 하지 않음). 갈리면 메인이 고른다.
- `tests/verify.ps1` 465행 `r08cfastlast`의 `'-Tier', 'last'` → `'-Tier', '8'`(3112의 규칙 — 그 판의 옛 단으로 박아 V0과 글자까지 같게. 규칙 갈래의 줄이라 알림에 적는다). `tierclean` · `tierwrong`은 새 단을 잰다.

3124. **봇 판**(120 3113의 꼴):
- **다시 재는 단계**(`check.ps1 -Bots tierclean,tierwrong`): 02 · 06 줄만 달라지고 다른 상대 줄은 V0과 글자까지 같다(같지 않으면 멈춤).
- **한 번 재기 여섯**(V2b — verifier, 커밋 없음, 새 단계 0, `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-096e2\tests\run_duel_stats.ps1 <인자>` 하나씩, 앞 단의 줄이 V0 쪽). 인자는 `tests/verify.ps1`의 같은 판 걸음에서 `-Tier`만 바꾼 꼴이고, 같은 판 걸음이 없는 것은 같은 조건의 걸음 꼴을 적었다:
  - ㉮ `legs9`: `-Commission res://data/commissions/variants/legs_only_s2_kept.tres -Opening 3 -Nine -Runs 60 -Tier 8,9 -Finisher low` — 꼬리(다리 · `noble` 155행 꼴).
  - ㉯ `stall9`: `-Commission res://data/commissions/variants/concetta_stall.tres -Opening 3 -Nine -Runs 60 -Tier 8,9` — 몸통(`court` 152행 꼴).
  - ㉰ `cap9`: `-Commission res://data/commissions/variants/pippo_cap.tres -Opening 3 -Nine -Runs 60 -Tier 8,9 -Finisher top` — 모자(`oncehat` 299행 꼴, 02가 모자를 쓴 판).
  - ㉱ `hat8`: `-Commission res://data/commissions/variants/sister_hat_s1_kept.tres -Opening 3 -Nine -Runs 60 -Tier 7,8 -Finisher top` — 꼬리(`widehat` 282행 꼴).
  - ㉲ `hand8`: `-Commission res://data/commissions/variants/usurer_hand_s1_done.tres -Opening 3 -Nine -Runs 60 -Tier 7,8 -Counter hand -Finisher top` — 꼬리(`widehand` 287행 꼴).
  - ㉳ `hold8`: `-Commission res://data/commissions/variants/milliner_hold_s2.tres -Opening 3 -Nine -Runs 60 -Tier 7,8 -Patient` — 꼬리 받아 주기(`widehold` 284행 꼴).
  - 인자가 도구 · 판에 맞지 않으면 verifier가 고친 인자와 까닭을 보고한다 — 두 단을 같은 인자로 재는 것만 지키면 된다.
- 띠(120 3113과 같음): ① 평균 판 길이 앞 단 + 15초 이하 · 30~180초(앞 단이 이미 30초 아래면 바닥은 보고만) ② 시간 초과 앞 단 + 3 이하 ③ 해냄(100점) 수 앞 단 − 6 이상(㉮~㉳). `tierclean` · `tierwrong`은 ①②만.
- **쉬워짐 보기**(막지 않음): ㉳(받아 주기)에서 100점 수가 6 넘게 오르면 볼 거리와 BACKLOG 120b-3.
- **판당 수**(꼭 뽑는다): `routes,` 줄에서 "떼어 놓는 휩쓸기"(㉮~㉰ · `tierclean`의 02) · "다시 내민 베기"(㉱~㉳ · `tierclean`의 06)로 시작하는 열쇠의 합 ÷ 그 앞 `stat,` 줄의 판 수. 1 미만이면 BACKLOG 120b-2(무게는 그대로 — 120-2의 꼴).
- **사다리**(C2 — 띠 밖일 때만, 상대마다 두 걸음까지, 커밋 없이): 02 ① `sweep_part_l` 빼기(읽을 양은 여전히 늚) ② 그래도 밖이면 멈추고 메인이 고른다. 06 ① `route_encore_low` 빼기 ② 같음.

3125. **골든**(120 3114의 꼴): `tests/golden/story_walk_500.txt` 하나만 다시 쓴다(OLD14 셋 · 100일 셋은 그대로 — `git status`에 없어야). 견줌 ① `golden_day_diff.ps1 -MinDay 189 -SkipFrame` → `RESULT: OK`(`EARLY`면 되돌리고 멈춤 — 늘 해냄 손의 첫 02 판은 191). 견줌 ② 칸 — 다른 칸이 `opponent_02/8 → /9`(189일차부터) · `opponent_06/7 → /8`(206일차부터)뿐, 이름 · 돈 · 평판 · 싸운 수 · flags 칸 같음(소식은 골든 줄에 안 실린다 — 112b). 이벤트 골든 `run_event_digest.ps1 -SkipImport` → 건너뜀이 02 · 06 줄뿐 → `-Write` → `EVENT DIGEST OK <줄 수> skipped 0`. 밖이면 쓰지 않고 멈춘다.

3126. **노트 · 자리 표**(C1a — `docs/story/characters.md`, 백틱에는 데이터에 있는 경로 · 플래그만):
- `bruno` S2(110행) 끝에 " 189일차에 2막 늦은 단(9단 떼어 놓는 휩쓸기 — 가운데서 한쪽을 밀고 아래로 되짚어 반대쪽 끝까지). 까닭은 같은 사본 셋의 사연('판을 말리는 쪽') · 한마디('떼어 놓는 칼'), `data/story/news/bruno_apart.tres`(9장 첫날 + 25), `data/commissions/variants/concetta_stall.tres` · `data/commissions/variants/pippo_cap.tres`의 첫 문단이 잇는다. 꼬리 사본의 글은 그대로다(120b 3122)." 칼과 사연(114행)의 "53일차에 늦은 단 하나." 뒤에 " 189일차에 둘째(9단 떼어 놓는 휩쓸기)." 나오는 판 줄 끝에 소식 경로.
- `beatrice` S2(140행)의 "2막 늦은 단은 그 판 뒤 120(112 2924)." → "206일차에 2막 늦은 단(8단 다시 내민 베기 — 내민 첫 칸 뒤 셋째가 처음 내민 왼 줄로 돌아온다). 까닭은 그 판의 한마디 넷(해냄 · 부분 · 못 해냄 '처음 내민 쪽으로 한 번 더', 거절 '다음엔 제 칼도 보여 줄래요')이 모든 손에 싣는다. 206 뒤 그녀가 서는 판은 꼬리뿐이라 글은 그대로다(120b 3122)." 칼과 사연(144행)의 "57일차에 늦은 단 하나." 뒤에 " 206일차에 둘째(8단 다시 내민 베기)."
- `docs/story/characters-audit.md`(C3): `INFO T424`의 bruno · beatrice 줄, 120 배정 줄에 "120b 끝 — 02 · 06".
- 옛 글 인용: 구현자가 `docs/story/` · `tests/`에서 `beatrice_show`의 옛 한마디 구절("하품하고 흩어졌어요" · "다 차진 않았어요" · "콘체타 좌판에나")을 Grep(계획 쓸 때 `docs/plans/117-linking-boards-b.md`의 초안 줄 말고 0). 인용이 있으면 그 구절을 남기는 쪽으로 정본의 "줄일 꼴"을 쓴다. 첫 문단 둘은 문장을 더하기만 한다.

3127. **겹침 · 확인 · 문서 · 커밋**(120 3116의 꼴):
- 겹침(작업 0ⓑ — 결정 2760): 공용 `main`을 fetch해 `git diff --stat HEAD...main -- data/opponents/opponent_02.tres data/opponents/opponent_06.tres data/day_schedule.tres tests/story_tables.gd tests/style_tests.gd tests/week2_frame_tests.gd tests/sixth_opponent_tests.gd tests/verify.ps1 tests/golden data/commissions/variants/concetta_stall.tres data/commissions/variants/pippo_cap.tres data/commissions/variants/beatrice_show.tres`. 상대 데이터는 빈 출력이어야 한다(아니면 멈춤). 테스트 파일이 겹치면 줄 범위만 보고.
- 확인: 메인의 `check.ps1` 한 줄(봇은 `-Bots`, 500일 골든은 `-Long`), 긴 견줌(걷기 손 표 · 봇 V0 ↔ 새 · 한 번 재기 · 골든 · 이벤트 골든)은 verifier, 패턴 찍기 눈 판정은 새 sonnet 하위 에이전트(P1). playtester 0.
- 커밋 셋: C1 데이터 · 표 · 글 · 테스트 → C2 봇의 수 · 골든 · 이벤트 골든(사다리를 밟았으면 그 값) → C3 문서. **`-Full` 없음 · `/clear` 없음**(다음은 120c). 컨텍스트가 200k 이상이면 C3 커밋 뒤에 끊는다.
- C3 문서: `docs/DECISIONS.md` "계획 120b" 절(3119~3129 한 줄씩 + 실행 줄), `docs/rules/duel.md`(108행 브루노 괄호 "8단 \"둘레 휩쓸기\" — 계획 096d 2581" 뒤에 ", 그 뒤 189일차 9단 \"떼어 놓는 휩쓸기\" — 계획 120b 3120", 베아트리체 괄호 "7단 \"내민 베기\", 계획 096d2 2595" 뒤에 ", 그 뒤 206일차 8단 \"다시 내민 베기\" — 계획 120b 3121", 110행 휩쓸기 "→ 한 바퀴 도는 4점(…)" 뒤에 " → 가운데서 한쪽을 밀고 아래로 되짚어 반대쪽 끝까지 가는 4점(2막 늦은 단 \"떼어 놓는 휩쓸기\" — 189일차, 되돌려 휩쓸기의 길 둘)", 속임 베기 "→ 첫 칸이 진짜인 내민 베기(늦은 단)" 뒤에 " → 같은 첫 두 타 뒤 셋째가 처음 내민 왼 줄로 돌아오는 다시 내민 베기(2막 늦은 단 — 206일차)"), 노트 · 자리 표(3126), `docs/BACKLOG.md`(117-4 닫음 · 112-3에 "120b 몫 닫음(결정 3119~)" · 093-6에 "120b: 브루노는 소식 하나 · 첫 문단 둘, 베아트리체는 궤적 판 한마디 넷 — 202 손 · 쇼를 늦게 만난 손은 120b-1" · R08f-2에 "02 9단 · 06 8단이 이 가지에 듦(120b)" · 새 120b-N), `docs/HANDOFF_BOARDS.md`(볼 거리 — 3128 끝), 로드맵 `docs/plans/097-act2-roadmap.md` 315행 120 줄에 "120b 끝 — 02 · 06", 120 계획의 덧계획 줄은 고치지 않는다(이 계획이 3119로 받는다), `docs/PROGRESS.md` 끝, 이 작업 폴더의 `CLAUDE.md` 9장 진행 줄의 한 구절("… 120 끝 · 120b 끝. 다음은 120c"), `docs/HANDOFF.md`(다음은 120c — `/clear` 없이 잇되 200k 이상이면 끊는다).

3128. **글**(아래 "글의 정본"이 정본. 아라비아 숫자 · 조건 이름 없음):
- 한도: 정산 한마디 `SETTLE_MAX` 56(`tests/client_line_tests.gd` 50행 — `length()`, 공백 · 문장부호 포함), 거절 한마디도 56 안(관례), 사연 T117 280자 · 문단 둘, 소식 `NEWS_MAX` 60 · id 24자, `FORBIDDEN` 글자 0. 괄호의 수는 손으로 센 어림 — 구현자가 `length()`를 보고하고 넘으면 "줄일 꼴"을 쓴다.
- 첫 문단 둘의 새 문장은 버릇 귀띔 문장 바로 앞(끝 문장은 그대로 — T349). 새 문장에 조건 낱말 · 버릇 낱말("깃털" · "모자" · "스치" · "몸통" · "한 줄" · "다리")과 "크게 휘두"(02 `NO_COMMON_HINT`)를 쓰지 않는다 — 119c R4의 규칙. "휩쓸"도 쓰지 않는다(관중 앞에서의 재주 낱말).
- 말씨: 콘체타 · 베아트리체 해요체, 피포 하게체, 소식은 "…고 한다. …나." 꼴.
- 볼 거리(C3가 `docs/HANDOFF_BOARDS.md`에): 연습 화면의 "브루노 9단" · "베아트리체 8단"이나 `tools/play-story-ch1.ps1 -Day 210`으로 꼬리 판에서 ① 떼어 놓는 휩쓸기의 되짚는 길이 예비 시작에 읽히고, 쥐고 끄는 손이 방향을 한 번 뒤집는 맛이 서는가 ② 다시 내민 베기의 셋째 고리를 보고 손을 옮기는 맛이 7단 내민 베기와 갈리는가, 반응 싸움이 아닌가 ③ 소식 · 첫 문단 · 쇼 한마디가 단을 납득시키는가 ④ 판당 수를 곁에.

3129. **판 · 알림**: 새 판 없음(볼 거리만). 규칙 갈래 알림은 아래 "규칙 갈래에 알릴 파일"을 작업 0ⓓ에서 HANDOFF 규칙 갈래 알림 줄로.

### 글의 정본

| 자리 | 지금 | 새 글(어림 자 수) | 줄일 꼴 |
|---|---|---|---|
| 새 `data/story/news/bruno_apart.tres` `text` | — | 브루노가 옛 결투장 터 문 앞에서 칼로 싸움을 말린다고 한다. 가운데서 양쪽으로 떼어 놓는다나.(55) | 브루노가 터 문 앞에서 칼로 싸움을 말린다고 한다. 가운데서 양쪽으로 떼어 놓는다나. |
| `variants/concetta_stall.tres` 첫 문단 — "그 아저씨는 다리를 두 번 스치면 …" 앞 | — | 요즘 아저씨 칼은 싸움을 떼어 놓듯 가운데서 양쪽으로 쓸어요.(+33 — 사연 어림 209 → 242) | 요즘 아저씨 칼은 가운데서 양쪽으로 쓸어요. |
| `variants/pippo_cap.tres` 첫 문단 — "그 사람은 다리를 두 번 스치면 …" 앞 | — | 요즘 그 사람 칼은 둘 사이에 끼어들어 양쪽으로 쓸어 낸다네.(+36 — 어림 178 → 214. 197과 같은 문장을 되풀이하지 않는다 — 119c의 규칙) | 그 사람 칼은 사이에 끼어들어 양쪽으로 쓸어 낸다네. |
| `variants/beatrice_show.tres` `success_line` | 박수가 광장을 돌았어요. 다음엔 제 칼도 구경꾼 앞에서 보여 줄래요. | 박수가 광장을 돌았어요. 다음엔 제 칼도 구경꾼 앞에서 보여 줄래요. 처음 내민 쪽으로 한 번 더요.(56) | 박수가 광장을 돌았어요. 다음엔 제 칼도 보여 줄래요. 처음 내민 쪽으로 한 번 더요. |
| 같은 파일 `partial_line` | 박수는 났는데 다 차진 않았어요. 조금 덜게요. 다음엔 제 칼도 구경꾼 앞에서 보여 줄래요. | 박수가 덜 찼어요. 조금 덜게요. 다음엔 제 칼도 보여 줄래요. 처음 내민 쪽으로 한 번 더요.(53) | — |
| 같은 파일 `fail_line` | 구경꾼이 하품하고 흩어졌어요. 값은 못 드려요. 그래도 다음엔 제 칼도 구경꾼 앞에서 보여 줄래요. | 구경꾼이 하품했어요. 값은 못 드려요. 다음엔 제 칼도 보여 줄래요. 처음 내민 쪽으로 한 번 더요.(55) | 구경꾼이 하품했어요. 값은 없어요. 다음엔 제 칼도 보여 줄래요. 처음 내민 쪽으로 한 번 더요. |
| 같은 파일 `decline_line` | 그럼 구경값은 콘체타 좌판에나 보태라죠. | 그럼 구경값은 콘체타 좌판에나 보태라죠. 다음엔 제 칼도 보여 줄래요.(39) | — |

- `bruno_yard_*` 세 파일의 한마디는 고치지 않는다(117-4 — "떼어 놓는 칼"이 9단과 맞다).
- `beatrice_show`의 사연 · 흥정 줄은 그대로(사연은 굴리엘모 8단 귀띔으로 이미 어림 250자).

## 작업 목록

### 작업 0 — 바탕(메인 + verifier)

- ⓐ 가지 `story-120`의 HEAD가 `de27a76`인지(`git log -1`), 작업 나무가 깨끗한지.
- ⓑ 겹침(3127)의 `git diff --stat` — 상대 데이터 빈 출력.
- ⓒ **걷기 손 표**(verifier — 메인이 `wait_turn.ps1 -Name story120 -MaxWaitSec 0`을 백그라운드로 받고 이름을 넘김, 끝나면 `-Release`): `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-096e2\tests\run_story_walk.ps1 -Mode base -Long`(여섯 손 — `storylong`과 같은 걸음)의 출력을 스크래치패드에 UTF-8로. `walk,` · `walkchap,` 줄에서 손마다 한 줄: 9장 첫날 · `bruno_yard_*` 날 · `concetta_stall` 날 · `beatrice_show` 날 · 189일차 이후 첫 `/opponent_02/` 판(이름 · 날) · 206일차 이후 첫 `/opponent_06/` 판(이름 · 날). 판정: 02는 첫 판의 날이 그 손의 `bruno_yard_*` 날 이후거나 그 판이 `concetta_stall`이면 OK, 06은 첫 판의 날이 `beatrice_show` 날 이후면 OK. OK가 아닌 손은 그 첫 판이 꼬리 사본이면 W(3122 — BACKLOG 120b-1에 손 · 구간)로 두고, **꼬리 · 1막 판이 아닌 고칠 수 있는 판이면 멈추고 메인이 3128의 규칙으로 그 판 첫 문단에 한 문장을 더할지 고른다.** 판이 바뀌는 일이 아니라 V0 나무에서 잰다(단 칸만 다를 뿐 판의 차례는 같다).
- ⓓ V0: `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-096e2\tests\check.ps1 -Turn story120 -Budget 450 -Bots tierclean,tierwrong` → `CHECK: OK`, 봇 로그와 `tests/golden/story_walk_500.txt` · `tests/golden/event_digest.txt`의 사본을 스크래치패드에.
- ⓔ "규칙 갈래에 알릴 파일"을 `docs/HANDOFF.md` 규칙 갈래 알림 줄로(작업 전에 — 120은 C3로 밀렸다).
- 완료 확인: 손 표 여섯 줄 · V0 로그 두 개가 스크래치패드에 있고, 겹침 출력이 보고에 한 줄.

### C1 — 노트 · 데이터 · 표 · 글 · 테스트(구현자 — Sonnet, Edit로만, 줄 범위를 지시문에)

- C1a 노트(3126) — 데이터보다 먼저.
- C1b ① `data/opponents/opponent_02.tres`(3120 — 일곱, `load_steps` 83 → 90) ② `data/opponents/opponent_06.tres`(3121 — 넷, 57 → 61) ③ `tests/story_tables.gd` `LATE_TIERS` 두 줄 · 219행 주석(3119) ④ `tests/style_tests.gd` · `tests/week2_frame_tests.gd` · `tests/sixth_opponent_tests.gd`(3123의 표 — 715행 "기대 8" 포함) ⑤ 소식 `data/story/news/bruno_apart.tres`(`bastiano_stand.tres`의 꼴) · `data/day_schedule.tres`(3122, `load_steps` 424 → 425) ⑥ 글 — 정본 표 그대로(3128) ⑦ `tests/verify.ps1` 465행(3123) ⑧ Grep 명단(3123) — 기본 규칙이 뚜렷한 것은 고치고, 갈리는 것만 줄 번호 · 지금 값 · 제안과 함께 보고. 소식 id를 이름으로 세는 테스트가 있으면(`guglielmo_line`을 Grep — 계획 쓸 때 `tests/` 0) 같은 꼴로 더한다.
- 구현자 보고: 두 상대 파일의 `load_steps` 수, 정본 표 일곱 줄의 `length()`(사연 둘은 고친 뒤 `dialogue.length()`도), 고친 테스트 파일 · 줄, ⑧의 명단.
- 완료 확인 ①(메인): `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-096e2\tests\check.ps1 -Turn story120 -Budget 450` → 기대 요약 `CHECK: OK`이거나 `storygold500`만 FAIL(C2가 다시 쓰는 자리 — 120 보고서의 꼴), tests ALL PASS(T427 · T409 · T196 · T113 · T136 · T137 · T138 · T551 · T349 · T572 · T601 · T609 ④ ⑥ — `bubblestat` 줄을 보고에 — · 소식 검사 `news_problems` 포함) · UI 202 same · 상대 · 패턴 찍기는 02 · 06의 새 · 바뀐 장만 다름(P1로). `PARTIAL`이면 같은 명령을 다시. 실패가 ⑧의 명단 밖이면 멈추고 메인이 고른다.
- 커밋 C1.

### V1 — 봇 다시 재기(메인)

- `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-096e2\tests\check.ps1 -Turn story120 -Budget 450 -Bots tierclean,tierwrong` → 02 · 06 줄과 V0을 견준 표(평균 판 길이 · 시간 초과 · 판당 수). 다른 상대 줄이 V0과 글자까지 같은지는 verifier가 기계로 견준다(V2b와 한 묶음).
- 완료 확인: 띠 ①② 안(밖이면 C2 사다리).

### V2b — 한 번 재기 여섯(verifier — 작업 0ⓒ와 같은 차례 받기 · 놓기)

- 3124의 ㉮~㉳를 하나씩(출력은 UTF-8 파일), 단마다 평균 판 길이 · 시간 초과 · 100점 · 진 판 · 판당 수의 표. V1의 다른 상대 줄 견줌도 여기서.
- 완료 확인: 표 여섯 줄 + 띠 판정. 밖이면 C2 사다리. ㉳가 6 넘게 쉬워지면 3124 "쉬워짐 보기".

### P1 — 패턴 찍기 판정(새 sonnet 하위 에이전트, 메인은 장을 Read하지 않는다)

- 볼 장: 확인 ①이 다르다고 낸 02 · 06의 패턴 · 상대 찍기 장(없으면 `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-096e2\tests\run_pattern_shots.ps1 -Only opponent_02 -Tier 9 -Shots <스크래치 폴더>` · `-Only opponent_06 -Tier 8`, 견줄 앞 단은 `-Tier 8` · `-Tier 7`). 볼 것: ㉠ 02 9단 두 길 — 예비 시작 장에 네 점과 되짚어 꺾이는 길이 다 읽히고, 끝 점 (오, 하) · (왼, 하)의 고리가 아래 패널에 가리지 않는가 ㉡ 8단 둘레 휩쓸기 · 7단 되짚는 4점과 한눈에 갈리는가 ㉢ 06 8단 두 길 — 고리 1 · 3이 같은 왼 줄에서 번호가 겹치지 않고 빈 고리 2와 갈리며, 7단 내민 베기와 셋째 자리로 갈리는가. 판정 줄만 받는다.
- 완료 확인: ㉠~㉢ 판정 줄. ㉡ · ㉢이 안 되면 뷰 BACKLOG(120-3의 꼴 — 120b-4)로 넘기고 길은 빼지 않는다. ㉠에서 고리가 칸 자체를 가리면 메인이 사다리 ①을 고른다.

### C2 — 사다리 · 골든(구현자 + verifier)

- 띠 밖이면 3124의 사다리(커밋 없이 다시 재고, 안이면 그 값으로).
- 골든(3125): `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-096e2\tests\run_story_walk.ps1 -Mode base -Long -Hands always -WriteGolden` → `golden_day_diff.ps1 -MinDay 189 -SkipFrame` + 칸 견줌 → 이벤트 골든.
- 완료 확인: `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-096e2\tests\check.ps1 -Turn story120 -Budget 450 -Long` → `CHECK: OK`(storygold · storygold100 · storygold500 · storylong OK, tests ALL PASS). `git status`에 100일 · OLD14 골든 없음.
- 커밋 C2.

### C3 — 문서(메인)

- 3127의 C3 목록. 보고서 `docs/reports/120b-act2-late-tiers-b2.md`(손 표 여섯 줄 · 한 번 재기 표 · 판당 수 · P1 판정 줄).
- 완료 확인: 커밋 C3, HANDOFF 1번이 "다음은 120c".

## 완료 기준

1. 확인 ①과 C2의 `check.ps1`이 OK(C2는 `-Long`).
2. 02 9단이 189일차, 06 8단이 206일차에 서고(T427 ① `after_tale`), T113 · T136~T138 · T551 안, 새 포즈 · 막는 법 줄 0.
3. V1: 다른 상대 줄은 V0과 글자까지 같고 02 · 06 줄은 띠 안(또는 사다리 뒤의 수가 볼 거리에).
4. V2b: 여섯 판의 두 단 수와 판당 수가 보고서에 있고 띠 안(또는 사다리 · BACKLOG 120b-2).
5. 골든 견줌 ① ② OK, 이벤트 골든 OK, 100일 · OLD14 골든 그대로.
6. P1 ㉠~㉢의 판정 줄(안 되는 것은 BACKLOG로 넘겨도 완료).
7. 정본 일곱 줄의 `length()`가 한도 안, 소식 검사 PASS, 117-4 닫힘.
8. 작업 0ⓒ의 손 표가 보고서에 있고, 까닭보다 먼저 새 단을 만나는 손이 BACKLOG 120b-1에 있다(없으면 "없음").

## 위험

- **W1 9장을 늦게 여는 손의 브루노** — 못 해냄 · 다친 손(9장 202)은 `bruno_yard_*`를 9장 끝 뒤에 만나 189~197의 꼬리에서 9단을 까닭 없이 먼저 만날 수 있다. 첫 까닭은 197 `concetta_stall`(모든 손). 꼬리 사본은 못 고친다(2631). 받아들이고 BACKLOG 120b-1(120-1과 같은 갈래 — 꼬리 사본 한 문장이나 소식의 자리는 다음 판을 쓰는 계획이 고른다).
- **W2 베아트리체의 까닭이 한 판에만 있다** — 206 뒤 06의 판이 꼬리뿐이라 까닭은 205 쇼의 한마디 넷이 전부다. 쇼를 206 뒤로 미뤄 만난 손이 그 앞에 06 꼬리를 만나면 까닭 없이 8단을 본다(작업 0ⓒ가 센다). 거절 손은 모양 귀띔 없이 까닭만 듣는다.
- **W3 브루노 9단이 드물 수 있다** — 되돌려 휩쓸기 뿌리는 무게 1이고 아홉 길 가운데 둘이라 판당 수가 1 아래일 수 있다(120-2의 꼴). 무게는 그대로, BACKLOG 120b-2.
- **W4 되짚는 휩쓸기의 읽기** — 길이 가운데를 두 번 지나(중 · 하) 길 그림이 겹쳐 보일 수 있고, 끝 점 (오, 하) · (왼, 하)는 아래 모서리 패널 곁이다(120-3). P1 ㉠.
- **W5 다시 내민 베기의 고리 1 · 3** — 같은 왼 줄 위 · 중 / 위 · 하라 번호가 세로로 가깝다. P1 ㉢.
- **W6 한마디가 한도에 붙는다** — 쇼 해냄 56 · 못 해냄 55. 넘으면 줄일 꼴(해냄은 "구경꾼 앞에서"를 덜어 117의 구절이 한 자리 줄어든다 — 뜻은 남는다).
- **W7 06의 단언이 많다** — 096d2 W1의 꼴(`sixth_opponent_tests.gd` 표 여섯 + 715행). 3123이 미리 적었고 나머지는 ⑧ 명단.
- **W8 공용 겹침** — 공용 `main`이 02 · 06 · 표 파일을 고쳤으면 작업 0에서 멈춘다.

## 규칙 갈래에 알릴 파일(작업 0ⓔ — HANDOFF의 알림 줄로)

- `data/opponents/opponent_02.tres` — `tier_9`(189일차): 되돌려 휩쓸기 뿌리 `pattern_sweep_back_t9`에 길 둘 "떼어 놓는 휩쓸기"(`sweep_part_r` · `sweep_part_l`) · 걸음 사본 셋(`part_*`). 버릇 · 기본 공격 · 판정 칸 0줄. `-Tier last`로 재는 02 봇(`tierclean` · `tierwrong`)은 새 단이 들고, **`r08cfastlast`는 `-Tier 8`로 박았다**(`tests/verify.ps1` 465행 — 합칠 때 그 줄).
- `data/opponents/opponent_06.tres` — `tier_8`(206일차): 길 둘 "다시 내민 베기"(`route_encore` · `route_encore_low`) · 뿌리 `root_t8`. `dojo_2`(관중 앞에서 — 헛손질 재주)는 모든 단에서 그대로 선다(T551). R08f-2: 02 · 06의 2막 늦은 단이 이 가지에 들었다.
- 의뢰 글: `data/commissions/variants/concetta_stall.tres` · `pippo_cap.tres`(첫 문단 한 문장 — 버릇 귀띔 문장은 그대로), `beatrice_show.tres`(한마디 넷). 사연을 고친 판은 T349 · T572 · T601 · T609에 걸린다.
- 소식: `data/story/news/bruno_apart.tres`, `data/day_schedule.tres`(news 하나 · `load_steps` 425 — 합칠 때 다시 셈).
- 테스트: `tests/story_tables.gd`(`LATE_TIERS` 둘) · `tests/style_tests.gd` · `tests/week2_frame_tests.gd`(날 표) · `tests/sixth_opponent_tests.gd`(8단 표 · 항목 8) · C1b ⑧이 고친 파일. `scripts/` 0줄.

## 되돌리기

- 02: sub_resource 일곱과 `tiers`의 `tier_9`를 지우면 8단. 06: 넷과 `tier_8`을 지우면 7단. 표 두 줄, 소식 하나(+ 일정의 news 하나), 글 세 파일, `r08cfastlast` 한 줄 — 모두 C1 · C2 커밋을 되돌리면 된다. 골든은 V0 사본.

## 대신 고른 것(보고서 4번의 알림)

- 3119 — `after_day` 갈래 없이 `after_tale`(`beatrice_show`는 이야기), 브루노는 사본 셋 가운데 `bruno_yard_kept`를 이름으로.
- 3120 — 브루노 9단의 꼴(가운데서 한쪽을 밀고 아래로 되짚어 반대쪽 끝까지 — 4타 · 길 둘, 되돌려 휩쓸기 뿌리에).
- 3121 — 베아트리체 8단의 꼴(내민 베기와 같은 첫 두 타 뒤 셋째가 처음 내민 왼 줄로 — 3타 · 길 둘, 헛손질은 남김).
- 3122 — 까닭의 자리(브루노: 소식 9장 + 25 · 첫 문단 둘 · 117 한마디 그대로, 베아트리체: 쇼 한마디 넷), 202 손의 브루노 구간은 BACKLOG 120b-1.
- 3123 · 3124 — `r08cfastlast`를 8단으로 박음, 띠 · 사다리(02 `sweep_part_l` · 06 `route_encore_low` 빼기).

## 덧계획(범위 한 줄씩 — 120 3107 그대로)

- **120c**: 08 코르넬리아 8단 + 노트 227행 S2의 늦은 단 첫 판 사본(2장 끝으로 갈림). 120b C3 뒤 새 planner.
- **120d**: 12 페루초 7단 + 놀라움(096e2-2) · 13 마르치아 7단. 문서 커밋 앞에 `-Full -Long`, 그 뒤 `/clear`(다음 121).
