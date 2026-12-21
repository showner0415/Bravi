# 계획 R13b2: 스침 감점 넓히기 — 사연이 받쳐 주는 31일 뒤 지정 부위 판

- 계획 번호: R13b2 (여섯째 묶음 "의뢰 재미"의 R13b 덧계획) · 버전: v1.2 · 2026-12-21
  - v1.2(구현 ㄱ 뒤 실측 — 메인이 D5에 "v1.2 실측" 항목 하나를 더함, 전제가 달라져 2회차 검토): `veteran_2`의 충실한 손이 느려지지 않고 빨라졌다(L 79.4 → 52.4초) — 종을 늦추는 대신 80 → 55초로 당긴다. `appeal_2`는 봇 문 미달(24/60)이라 D5 끝줄대로 칸을 끈다(켜는 판 여섯 → 다섯). 다른 절은 그대로.
  - v1.1(검토 전 고침): 사용자 답 둘 — 칼 든 팔 판은 "31일 뒤 둘만 켠다"(`dance_shove_s1_done` · `lace_2`, `carnival_2`는 안 켬 — 켜는 판 넷 → 여섯), 되풀이 판 `usurer_hand_s1_done`은 "켠다"(손맛은 판 R18). R13b의 실측(`guild_hat` +12.5초 · 종 90초로 옮겨 41/60)으로 D5 · W1의 어림을 고침. 계획이 새로 본 것: T426(`character_tests.gd` `same_problems`)이 되풀이 사본의 조건을 S0과 견주어 사본만 켜면 실패한다(v1의 `usurer_hand_s1_done`도) — 작업 7 ④, `pool_mod_tests.gd` T559가 `lace_2`의 `graze_penalty == 0`을 박음 — 작업 7 ③.
- 개발 단계: CLAUDE.md 9장의 단계 밖 갈래(규칙 갈래 — 의뢰 재미 묶음). 어느 단계로도 넘어가지 않는다.
- 작업 나무: `C:\godot\bravi-r02b`, 가지 **`R13b2-graze-wide`**(`R13b-same-foe`의 끝 커밋 — R13b 문서 커밋까지 — 위에서 낸다). **이 파일의 경로는 모두 이 나무 기준**(`C:\godot\bravi`가 아니다).
- 근거:
  - 사용자 답(2026-12-21, 선택창): 물음 "'지정 부위가 아닌 데를 스치면 -10' 칸을 22일차 군모 판(guild_hat) 말고 31일 뒤의 지정 부위 판(예: 31일차 saffron_hand)에도 켤까요?" → **"사연이 받쳐 주는 판 전부"**(설명: 31일 뒤 지정 부위 판 가운데 사연이 "다른 데는 안 된다"고 말하는 판을 다 훑어 켠다). R13b 123~126행의 비차단 물음이 닫힘.
  - 사용자 답(2026-12-21, 선택창 — v1의 "사용자 결정 필요 ①"과 W3): ① 칼 든 팔 판 → **"31일 뒤 둘만 켠다"**(설명: 앞 답 "사연이 받쳐 주는 판 전부"를 글자 그대로, 쌍둥이 수는 그대로) — `dance_shove_s1_done` · `lace_2`만, 1~30일 `carnival_2`는 안 켬(결정 5418 초안). ② `usurer_hand_s1_done`(32~99일에 스무 번 넘게 서는 되풀이 판) → **"켠다"** — 손맛은 판 R18에서 사용자가 보고, 걸리면 칸 하나 · 한 문장만 되돌린다(결정 5419 초안).
  - R13b의 실측(2026-12-21, 메인): `guild_hat`(모자 · 07 브루노 단 7 · 60판) 옛 길 `r11r2lenguild` 평균 71.2초 → 충실한 길 `r13bguildhat`(`-Counter hand -Finisher top -Early 0.2`) **83.7초**(+12.5초 · ×1.18, 판당 모자 스침 7.00). 종 75초에서 충실한 손 100점 21/60(감점 든 판 39) → D5 ②로 **종 90초**(ceil5(1.05 × 83.7)) → 100점 **41/60** · 평균 충족도 90.5. 옛 길은 칸을 켠 뒤 100점 0 · 평균 35.0. 칸은 켠 채로 끝남.
  - R13b `docs/plans/R13b-same-foe.md` v2 — D1(표의 꼴 · 안 켜는 까닭), D3(guild_hat 글의 꼴), D4(T586), D5(종의 차례), 작업 · 봇 · 확인의 꼴. 이 계획은 같은 꼴을 따른다.
  - 로드맵 `docs/plans/R13-commission-play-roadmap.md` v2.1 — E9(칸 켜기: 감점은 있는 값 10 그대로, **지정 부위가 칼 든 팔인 판은 뺀다** — 게으른 손이 저절로 지킨다), E5(충실한 길의 시간 손해 — 재는 것까지 이 계획, 정하는 것은 R13d), E7 · 6절 R13g(단골 이네스 · 클라라 · 에밀리오는 R13g가 판을 손봄), 8절 번호(T586~T587은 R13b 몫 — T587을 이 덧계획이 받음).
  - 사용자 메모: 감점만 늘리는 안은 기본이 아니다(가산이 기본) — 이 넓힘은 사용자가 직접 골랐으니 하되 **잣대 밖으로 더 넓히지 않는다**. 사연만으로 조건을 전부(5297), 날이 갈수록 어렵게(5296), 판 하나 30~180초(원칙 1).
  - 틀의 사실(이 계획이 Grep · Read로 봄 — 2026-12-21, 이 나무):
    - `TargetPartCondition.evaluate`는 `graze_penalty × (지정 부위 밖 스침 수)` + `hit_penalty × (밖 유효타 수)`를 깎는다. 칸은 이미 있다 — **`scripts/` 0줄**.
    - T572(`story_words_tests.gd` 114~119행): 스침을 켠 지정 부위 판은 사연에 "스침 금함" 낱말(`칼끝도` · `스치지도` · `스쳐도` · `스치기만`) 하나와 "다른 곳 말"(`다른 데` · `다른 곳` · `딴 데`)이 있어야 한다. **"건드리지"는 낱말 목록에 없다**(`legs_only`가 `STORY_PENDING`에 든 까닭과 같음).
    - 쪽 수: `dialogue_pages.gd` `SOFT_MAX` 110 — 110을 넘는 문단은 두 조각. 이미 110을 넘는 문단은 몇 자 늘어도(220 안) 쪽 수가 같다.
    - R13b 뒤의 값(메인이 넘김): T582 `LAZY_A_PERFECT` 34 · `LAZY_B_PERFECT` 27, T586 `R13B_BOARDS` 셋, T490 `ROW_COUNT` 202, 의뢰 트리 126, `difficulty_path_tests.gd` `PATH_LEN["guild_hat"] = [83.7, 7, "r13bguildhat"]`, `overlay_tests.gd` `R08E_FILES`의 guild_hat에 `"graze": 10` · 81행 `int(row.get("graze", 0))` 꼴. 걷기 문 `walkpin` 1-7 · 8-30 · 1-30 SAME.
    - T426(`character_tests.gd` 711~733행 `same_problems`, 806행 호출): 되풀이 묶음(`story_tables.gd` `RECURRING_STEPS`)의 사본은 `same_duel_kept`이거나 `foe`가 있으면 조건의 서명(`_condition_sig` 692행 — 저장되는 칸 전부, `graze_penalty` 포함)이 S0과 같아야 한다. `usurer_hand` 줄(100~101행)은 `same_duel_kept: true`, `dance_shove` 줄(95~97행)은 `foe` opponent_05 — 둘 다 걸린다. 뿌리 `usurer_hand`는 `STORY_PENDING`, 뿌리 `dance_shove`(1~30일 · 07)는 R13b D1이 E9로 안 켰다.
    - `pool_mod_tests.gd` T559: `R10C_FILES`(18행)에 `lace_2`, 154행이 `tp.graze_penalty == 0`을 박음. `PRESERVED`(22행) `lace_2` "법도대로면 칼은 제가 들었어야 해요"(`success_line`), 한마디 상한 `SETTLE_MAX`(⑤), 사연에 "찌르"(②). 결정 2542: 오르솔라 사본의 "그만큼 수업을 깎으신대요"는 줄여도 남긴다. `characters.md` 77행이 `lace_2`의 "당번만 아니었으면 모른 척했을 거예요"를 인용.
    - T404 `_combo_key`(`chain_tests.gd` 455행)는 `graze_penalty`를 안 본다 — 짝 표(`PAIRED` 57행 `dance_shove_s1_done` · `town_gown_4`)는 그대로.
    - 날 · 단은 `tests/golden/story_walk_100.txt`의 `walk,always` 줄(판/상대/화면 단)에서 읽었다.

## 목표와 범위

**확인할 결과**

1. **잣대 하나로 31일 뒤를 다 훑음**: 31~98일에 닿는 지정 부위 판 전부를 D1 표에 올리고, 잣대(D1)를 지나는 판 넷(`saffron_hand` · `usurer_hand_s1_done` · `veteran_2` · `appeal_2`)과 사용자 답(5418)으로 더한 칼 든 팔 판 둘(`dance_shove_s1_done` · `lace_2`), 모두 **여섯**에 `graze_penalty` 10을 켠다. 판마다 사연 한 문장 · 부분 한마디를 고쳐 "스치기만 해도 / 스치지도"가 읽힌다(T572).
2. **쌍둥이 경보가 준다**: T582 A 만점 목록 34 → **32**(`variants/saffron_hand` · `variants/usurer_hand_s1_done` 빠짐), B는 27 그대로(`appeal_2`는 몸통 지정이라 B 만점이 남는다 — D1, 팔 판 둘은 원래 두 목록 밖 — 쌍둥이 수는 안 줆). 켠 여섯은 새 T587이 지킨다.
3. **봇**: 켠 판마다 충실한 길(지정 부위만 스치는 손, 그날의 화면 단)에서 아는 손 100점 ≥ 30/60 · 평균 30~150초. 손 판 둘은 옛 손(팔 스침)도 나란히 재어 시간 손해(E5)를 R13d에 넘긴다(팔 판 둘은 충실한 손 = 옛 손이라 견줌 걸음 없음). 못 넘는 판은 칸을 끄고 표에 까닭.
4. 지킴 테스트 · 걷기 골든 · 걷기 문 OK(바뀐 값은 까닭을 적고 다시 못 박음).

**범위 밖**: 1~30일 판(R13b의 몫 — 다만 R13b D1이 날 목록만 훑어 놓친 이야기 판을 D1 표 아래에 적어 둠), 그 밖의 칼 든 팔 판(E9 — 1~30일 `carnival_2`는 사용자 답 5418로 안 켬, `raffaele_pond`는 사연이 안 받쳐 줌), 99일 뒤 2막 판(스토리 나무 — "스토리 갈래에게"), 차례 판의 단계(다른 조건), 첫 피의 `risky_graze_penalty`(R13f · R13k).

## 설계 결정

- **D1 잣대와 전수 표**(결정 5415 초안).
  - **잣대(한 줄)**: 사연이 이미 **다른 데에 칼이 닿으면 안 되는 까닭**을 말하는 판만 켠다 — "건드리지 마"처럼 닿음 자체를 막거나, "베면 ~가 된다"처럼 의뢰인에게 생기는 해를 댄다(그 해는 스친 자국에도 같다). **안 켬**: 스침을 허락하는 말("스치고 무너뜨려도 됩니다" · "깊이 베면" · "피를 내면")이 있음 · "다른 데 말고"만 있고 까닭이 없음 · 벌("값을 깎겠소")만 말함 · `STORY_PENDING`(T572가 칸을 막음) · 이미 켜짐 · R13g 단골(이네스 · 클라라 · 에밀리오 — R13g가 판을 손봄) · **칼 든 팔 지정**(E9 — 팔이 가장 쉬운 스침이라 칸이 아무것도 바꾸지 않는다. **예외: 사용자 답 5418 — 31일 뒤 사연이 받쳐 주는 팔 판 둘은 켠다**, 쌍둥이 수는 그대로이고 사연이 말하는 대로 채점한다는 뜻만 선다). 몸통 지정은 켜도 대본 B 만점이 남아 쌍둥이가 안 주지만, 팔 스침으로 무너뜨리던 손은 바뀌므로 잣대대로 켠다.
  - 표(31~98일에 닿는 지정 부위 판 전부 — 날은 `walk,always`의 첫 줄 또는 날 파일, 단은 화면 단):

  | 판(첫날 · 상대/단) | 지정 부위 | 지금 칸 | 사연의 받쳐 주는(또는 막는) 문장 | 켬? | 까닭 · 쌍둥이 |
  |---|---|---|---|---|---|
  | `variants/saffron_hand`(31 · 07/6) | 칼 든 손 | 0 | "다른 데를 베면 저까지 시장에서 쫓겨납니다." | **켬** | 해를 댐. A 만점 빠짐(34 → 33) |
  | `variants/usurer_hand_s1_done`(32~ 되풀이 · 06/6) | 칼 든 손 | 0 | "딴 데를 베면 판이 지저분해지니 그만큼 제하겠소." | **켬** | 해("판이 지저분")를 댐 — 비토리오는 R13g 밖. 사용자 답 5419(되풀이라도 켬 — 손맛은 판 R18). A 만점 빠짐(→ 32). 뿌리 `usurer_hand`는 `STORY_PENDING`이라 0 — 값이 갈림 → T426 칸(작업 7 ④) |
  | `chains/veteran_2`(41 · 11/5) | 다리 | 0 | "다른 곳은 건드리지 마세요." | **켬** | 닿음 자체를 막음. 쌍둥이 목록 밖(A · B 둘 다 원래 아님). 종 80초 — D5 |
  | `chains/appeal_2`(42 · 12/2) | 몸통 | 0 | "법정 판은 가슴의 표만 치고 다른 데는 건드리지 마시오." | **켬** | 닿음 자체를 막음. **B 만점 그대로**(B는 몸통만 스침) — 쌍둥이 수는 안 줆 |
  | `variants/dance_shove_s1_done`(34~ 되풀이 · 05/6) | 칼 든 팔 | 0 | "다른 데를 건드리면 사범님이 그만큼 수업을 깎으신대요." | **켬** | 해를 댐 · 사용자 답 5418(팔). 쌍둥이 목록 밖(수 그대로). **되풀이 사본만 켬** — 뿌리 `dance_shove`(1~30 · 07 굴리엘모)는 R13b D1대로 0이라 값이 갈린다 → T426 칸(작업 7 ④) |
  | `chains/lace_2`(42 · 06/6) | 칼 든 팔 | 0 | "다른 데는 안 돼요, 살갗을 다치면 제가 곤란해져요." | **켬** | 해를 댐 · 사용자 답 5418(팔). 쌍둥이 목록 밖(수 그대로). 찌르기 금지 덧조건(R10c)이 얹힌 판 · `lace_1`(36 차례)과 한 연계. 의뢰인은 클라라지만 연계 ⑥ 판이라 R13g(1~30일 판 · S1 사본) 밖 |
  | `variants/raffaele_pond`(44 · 01/8) | 칼 든 팔 | 0 | "다른 데 말고 칼 든 팔에 한 줄이면 사흘은 칼을 못 들 테니" | 안 켬 | E9 팔 · 까닭이 팔 쪽에만 있음 |
  | `variants/clara_mask`(34 · 41 문 판) | 머리 | 0 | "다른 데를 베면 구경꾼이 야유해요." | 안 켬 | R13g 클라라(`clara_mask_s1_*` 사본을 R13g가 당김). 머리만 스치는 길은 머리 지키기에 막혀 좁다 |
  | `variants/draper_apron_s1_kept` · `_s1_failed`(21~ 되풀이 · 04/6) | 몸통 | 0 | "다른 데를 베면 값을 깎겠소." | 안 켬 | 벌만 · R13g 에밀리오 |
  | `variants/draper_belt`(87 · 01/8) | 몸통 | 0 | "다른 데를 베면 값을 깎겠소." | 안 켬 | 벌만 · 에밀리오(R13g의 손님) |
  | `variants/hive_hireling`(39 · 01/8) | 다리 | 0 | "딴 데 말고 다리에 한 줄만 부탁합니다." | 안 켬 | 까닭 없음 |
  | `chains/veteran_3`(47 · 08/6) | 칼 든 손 | 0 | "그때까진 스치고 무너뜨려도 됩니다." | 안 켬 | 스침 허락 |
  | `variants/bet_hand`(82~ 꼬리 · 14/5) | 칼 든 손 | 0 | "딴 데를 깊이 베면 판이 흐려지니" | 안 켬 | "깊이" — 가벼운 스침 허락 |
  | `usurer_hand` · `feather_cut` · `sister_hat_s1_kept` · `dojo_4` · `dyers_3` · `appeal_3` · `lace_3` · `town_gown_4` · `wedding_3` · `clara_mask_s1_*` | 손 · 모자 · 다리 · 팔 · 몸통 · 머리 | 0 | — | 안 켬 | `STORY_PENDING` |
  | `masterpiece_1`(46) · `story/scar_nino`(46) · `physician_2`(69) · `legs_only_s1_kept`(53~) | 몸통 · 손 · 몸통 · 다리 | 10 | — | — | 이미 켜짐 |

  - **R13b D1이 놓친 1~30일 이야기 판**(R13b는 날 목록만 Grep — 참고로만, 이 계획은 안 켬): `chains/fathers_sword_1`(17 · 팔 · 이네스 · 까닭 없음) · `story/hearing_anselmo`(20 · 모자 · "다른 데 피를 내면" — 피 = 유효타, 스침 허락 쪽 · 스토리 판) · `chains/dyers_1`(23 · 팔 · 까닭 없음) · `chains/carnival_2`(25 · 팔 · "다른 데를 베면 행렬이 판을 싸움으로 보네" — 받쳐 주나 E9 팔 · **안 켬 — 사용자 답 5418 "31일 뒤 둘만"**) · `chains/dojo_3`(27 · 몸통 · "그 전에는 스치고 무너뜨려도 좋으나" — 허락). 잣대를 지나면서 팔이 아닌 판은 없다 — E9의 "1~30일 셋까지"와 부딪치지 않는다.
  - **따로 적음**: 차례 판(`dyers_2` 27 · `hive_pipe` 26 · `easter_feud` 34 · `lace_1` 36 · `draper_gown` 63~)은 `SequenceCondition`이라 이 칸이 없다 — 표 밖. 덧조건 · 덤 주문에는 지정 부위를 담는 것이 없다(금지 · 시간 창 · 밀착에서 끝내기뿐).
  - 되돌리기 쉬움: 판마다 칸 값 · 한 문장 · 한마디 세 줄 + 래칫 줄(되풀이 사본 둘은 T426 칸 한 줄 더).
  - **되풀이 사본만 켜는 것**(결정 5415에 함께): `usurer_hand_s1_done` · `dance_shove_s1_done`은 S0(뿌리)과 같은 판 값이어야 한다는 T426 ④에 걸린다. 사본의 스침 칸만 S0과 갈라도 되게 묶음 줄에 칸 하나(`"graze_copy": 10`)를 더하고, 그 칸이 있으면 조건 서명에서 `graze_penalty`만 빼고 견주며 따로 "사본 10 · S0 0"을 단언한다(작업 7 ④). `same_duel_kept` · `foe`의 뜻(한 판으로 셈 — `stage6_tests` · `chain_tests`)은 그대로.

- **D2 감점이 겹치는 판의 손셈**(결정 5415에 함께). 값은 **10 그대로**(E9). 여섯 모두 "지정 부위 밖 스침 둘까지는 전액(80)" — guild_hat(종 −30 + 스침)과 같은 꼴이라 과하지 않다.

  | 판 | 감점 | 전액 80 안에서 허락되는 실수 |
  |---|---|---|
  | `saffron_hand` | 스침 −10 · 밖 유효타 −30 · 찌르기 −25(어길 때마다) | 밖 스침 둘, 찌르기 0(찌르기 하나면 75 — 지금과 같음) |
  | `usurer_hand_s1_done` | 스침 −10 · 밖 유효타 −30 | 밖 스침 둘 |
  | `veteran_2` | 스침 −10 · 밖 유효타 −30 · 종 놓침 −30 | 밖 스침 둘, 종 놓침 0(놓치면 70 — 지금과 같음) |
  | `appeal_2` | 스침 −10 · 밖 유효타 −30 · 멀리로 물러섬 −25 | 밖 스침 둘, 물러섬 0 |
  | `dance_shove_s1_done` | 스침 −10 · 밖 유효타 −30 | 밖 스침 둘 |
  | `lace_2` | 스침 −10 · 밖 유효타 −30 · 찌르기 −25(어길 때마다, R10c) | 밖 스침 둘, 찌르기 0(찌르기 하나면 75 — 지금과 같음). 연계 앞 판 `lace_1`(36)은 차례 판이라 스침 칸이 없다 — 이 연계에서 스침이 깎이는 판은 `lace_2` 하나 |

- **D3 글**(구현자는 글자 그대로 옮긴다. 첫 문단 · 버릇 귀띔 · `success_line` · 노트 인용 글은 그대로 — `overlay_tests.gd` `PRESERVED` "반죽할 손이니 깊게는 마십시오" · "칼집에 손이 가면 시험은 끝이에요", `swap_mod_tests.gd` `PRESERVED` "양봉가 쪽 대리 값은 내가 치르겠소.", `characters.md` 422행 "저까지 시장에서 쫓겨납니다", `pool_mod_tests.gd` `PRESERVED` "법도대로면 칼은 제가 들었어야 해요", `characters.md` 77행 "당번만 아니었으면 모른 척했을 거예요", 결정 2542 "그만큼 수업을 깎으신대요"를 깨지 않는다). 숫자 0, 문단 수 그대로. 부분 한마디는 "베었" → "건드렸"(스침과 유효타를 함께 덮음 — 결정 2437의 거꾸로).
  - `saffron_hand` 둘째 문단(어림 112 → 117자 — 이미 110을 넘어 두 조각, 쪽 수 그대로): 끝 문장 "다른 데를 베면 저까지 시장에서 쫓겨납니다." → "**다른 데는 스치기만 해도** 저까지 시장에서 쫓겨납니다." / `partial_line` "손에 긋긴 했는데 칼끝을 썼거나 딴 데를 베었다더군요. 그만큼 덜겠습니다." → "손에 긋긴 했는데 칼끝을 썼거나 딴 데를 건드렸다더군요. 그만큼 덜겠습니다." (사연 전체 어림 227 → 232, T117 안)
  - `usurer_hand_s1_done` 둘째 문단(어림 58 → 63자): "딴 데를 베면 판이 지저분해지니 그만큼 제하겠소." → "**딴 데는 스치기만 해도** 판이 지저분해지니 그만큼 제하겠소." / `partial_line` "손에 긋긴 했는데 딴 데도 베었다지. 얼굴 장사에 흠이 갔소. 제하겠소." → "손에 긋긴 했는데 딴 데도 건드렸다지. 얼굴 장사에 흠이 갔소. 제하겠소."
  - `veteran_2` 둘째 문단(글자 수 그대로): "다른 곳은 건드리지 마세요." → "다른 곳은 **스치지도** 마세요." / `partial_line` "다리는 그었는데 다른 데도 베었거나 종이 먼저 울렸대요. 깎을게요." → "다리는 그었는데 다른 데도 건드렸거나 종이 먼저 울렸대요. 깎을게요."
  - `appeal_2` 둘째 문단(글자 수 그대로 — 어림 114): "법정 판은 가슴의 표만 치고 다른 데는 건드리지 마시오." → "법정 판은 가슴의 표만 치고 다른 데는 **스치지도** 마시오." / `partial_line` "가슴의 표는 섰는데 피를 봤거나 물러섰다더군. 법정이 벌금을 매겼소. 덜겠소." → "가슴의 표는 섰는데 다른 데도 건드렸거나 물러섰다더군. 법정이 벌금을 매겼소. 덜겠소."
  - `dance_shove_s1_done` 둘째 문단(어림 70 → 73자, 110 안): 가운데 문장 "다른 데를 건드리면 사범님이 그만큼 수업을 깎으신대요." → "**다른 데는 스치기만 해도** 사범님이 그만큼 수업을 깎으신대요." / `partial_line`은 그대로("팔에 긋긴 하셨는데 다른 데도 건드리셨네요. 수업이 깎인 만큼 보수도 깎을게요." — 이미 "건드리셨"이라 스침과 유효타를 함께 덮는다). 사연 전체 어림 201 → 204.
  - `lace_2` 둘째 문단(어림 96 → 100자, 110 안): "다른 데는 안 돼요, 살갗을 다치면 제가 곤란해져요." → "다른 데는 **스치지도 마세요**, 살갗을 다치면 제가 곤란해져요." (클라라의 조심스러운 해요체 그대로, "찌르면 …"(T559 ② "찌르")는 그대로) / `partial_line` "소매는 갈랐는데 살갗에 상처가 났거나 찌르셨대요. 법도를 어겼으니 사흘은 제가 서요. 깎을게요." → "소매는 갈랐는데 다른 데를 건드렸거나 찌르셨대요. 법도를 어겼으니 사흘은 제가 서요. 깎을게요." (53자 그대로, `SETTLE_MAX` 56 안). 사연 전체 어림 258 → 262(T117 280 안).
  - 카운터 장은 더하지 않는다: 바뀐 문단이 글자 수 그대로이거나 이미 두 조각이거나(117) 110에서 멀다(63 · 73 · 100) — 쪽 수가 안 바뀌는 것은 작업 0 ③과 `pagestat`(T601)가 본다(R13b D6과 다른 점).

- **D4 래칫 — 새 T587**(결정 5416 초안 — `tests/twin_alarm_tests.gd`에 더함). T586(R13b 판)에 넣지 않는 까닭: T586 ①은 "A · B 둘 다 만점 아님"인데 `appeal_2`는 B 만점이 남는다. 상수 `R13B2_BOARDS := {"variants/saffron_hand": "ab", "variants/usurer_hand_s1_done": "ab", "chains/veteran_2": "ab", "chains/appeal_2": "a", "variants/dance_shove_s1_done": "ab", "chains/lace_2": "ab"}`(글자 = 만점이 아니어야 할 대본 — 팔 판 둘은 원래 대본 A가 칼 쪽 위로 · B가 몸통으로 끝나 만점이 아니었다, ③은 지킴만). 줄마다 ① 본 조건이 `TargetPartCondition`이고 `graze_penalty` == 10 ② `Walk._reachable(실제 일정)`에 있음 ③ 글자의 대본으로 만점 아님(`Twin.perfect` — T586 177~182행의 셈 그대로). `appeal_2`의 B 만점은 T582 `LAZY_B_PERFECT`가 이미 못 박는다.
  - T582: `LAZY_A_PERFECT`에서 `"variants/saffron_hand"` · `"variants/usurer_hand_s1_done"` 두 칸을 뺀다 → **32**. `LAZY_B_PERFECT` 27 그대로.
  - `overlay_tests.gd` `R08E_FILES`: `saffron_hand` · `veteran_2`에 `"graze": 10`(R13b가 만든 칸 — 80~81행 셈 그대로). `swap_mod_tests.gd` `R09F_FILES`의 `appeal_2`에 `"graze": 10`, 93행의 `tp.graze_penalty == 0`을 `tp.graze_penalty == int(row.get("graze", 0))`로(overlay 81행과 같은 꼴).
  - T490(`score_script_tests.gd`): 판마다 "다른 곳 스침" 줄 하나(밖 스침 둘 + 지정 부위 유효타 → 80), 지정 부위 스침으로 고칠 줄 여섯 — 작업 6. `ROW_COUNT` 202 → **208**, `KIND_COUNT` 그대로.
  - `pool_mod_tests.gd` `R10C_FILES`(T559)의 `lace_2`에 `"graze": 10`, 154행을 overlay 81행 꼴로. T426의 `graze_copy` 칸 — D1 끝 "되풀이 사본만 켜는 것".
  - `MIX_PINS`(T584): 문은 1-7 · 8-30 · 1-30 창뿐이고 켠 여섯의 첫날은 모두 31 뒤(`usurer_hand_s1_done`은 `knot.dojo` 뒤 32, `dance_shove_s1_done` 34, `lace_2` 42) — 안 움직일 것. 확인만(확인 ②). 31~90 창의 `walkplain`(평범한 판 몫)은 `usurer_hand_s1_done` · `dance_shove_s1_done`이 평범한 판에서 빠지며 준다(`lace_2`는 덧조건이 있어 원래 평범한 판이 아님) — INFO 줄이라 보고서에 전후만.

- **D5 `veteran_2`의 종은 그대로가 먼저**(결정 5417 초안 — 조건부, R13b D5의 차례). 지금 L 79.4초(`r11r2lenvet2` — 가운데 줄 스침 + 다리 끝내기) · 종 80초(q 1.01). 칸을 켜면 충실한 손은 다리만 스친다. **어림(v1.1 — R13b 실측)**: `guild_hat`의 손해 +12.5초(71.2 → 83.7, ×1.18 — v1의 어림 +20~35보다 작다)를 옮기면 L_vet2 ≈ 92~94초. 종 80은 그 L의 0.85~0.87 — `guild_hat`이 75/83.7 = 0.90에서 21/60이었으니 ①은 못 넘을 공산이 크고 ②로 **종 ≈ 100초**(ceil5(1.05 × 92~94) = 100, q ≈ 1.07 — 천장 1.10 안), "늦음" 줄 125초(150 안). ③(L_vet2 > 114)은 손해가 +34.6초 — `guild_hat`의 2.8배 — 일 때라 공산이 낮다. 다리 줄은 모자 줄과 열리는 빈틈이 달라(W2) 어림일 뿐 — 차례는 아래 그대로 재어 고른다.
  - 차례: ① 새 걸음 `r13b2vet2`에서 아는 손 100점 ≥ 30/60이면 종 80 그대로 ② 모자라면 종을 `ceil5(1.05 × L_vet2)`로(띠 1 천장 1.10 · 바닥 0.70 안) — **T573 · `overlay_tests` · `timed_tests`가 종을 30~120초로 막으니 L_vet2 > 114초면 이 길이 없다**, 또 "늦음" 줄 시각(종 + 25)이 150 안 ③ 다시 재어도 모자라거나 ②가 막히면 칸을 끄고(값 · 문장 · 한마디 · T490 줄 · T587 줄 · `R08E_FILES` 칸을 되돌림) 사용자 결정으로. 어느 쪽이든 T573 `PATH_LEN["veteran_2"]`을 `[L_vet2, 5, "r13b2vet2"]`로(결정 5341 — 손이 바뀌면 다시 잰다).
  - **v1.2 실측(2026-12-21, 구현 ㄱ 뒤 봇 60판 — 위 어림과 차례 ②의 방향이 뒤집혔다)**: `r13b2vet2`(다리만 스침, 로산나 단 5) 종 80에서 100점 60/60 · 평균 **52.4초**(판당 감점 0) — 옛 길 `r11r2lenvet2`(가운데 줄 스침)는 칸을 켠 뒤 100점 0 · 평균 충족도 34.0 · 79.4초. 충실한 손이 27초 **빠르다**(다리 줄이 로산나에게 더 잘 열린다 — W2의 반대쪽). 차례 ①은 지났으나 끝줄의 "`PATH_LEN`을 새 손의 L로"를 따르면 q = 80 / 52.4 = 1.53으로 T573의 띠 1 천장 1.10을 넘는다. 고름: **종을 `floor5(1.05 × 52.4)` = 55초로 당긴다**(q 1.05 — `guild_hat` 90 / 83.7 = 1.075와 같은 자리, 결정 5296 "종 전에는 당기고" · 5341 "손이 바뀌면 다시 잰다"). 종 55로 다시 잰 값: 충실한 손 100점 **42/60** · 평균 충족도 91.0 · 감점 든 판 18(문 30/60 지남 — `guild_hat` 41/60과 같은 꼴). 작업 9 ①은 `"veteran_2": [52.4, 5, "r13b2vet2"]`, ②는 `bell_sec` 80 → 55 · T490 "늦음" 줄 두 칸 105 → 80(종 + 25), "창 안" 줄의 시각이 55 이상이면 55 밑으로. 사연에는 초 숫자가 없어 글은 그대로. 옛 길(가운데 줄 스침 · 79.4초)은 종에도 걸리고 스침 감점에도 걸린다 — 이 판은 "다리만 노려 빨리"가 한 손으로 읽힌다(사연 "다리만 … 다른 곳은 스치지도 마세요 … 종이 울리기 전에"). 되돌리기 쉬움: 종 한 칸 · 길이 표 한 줄 · T490 시각. 판 R18의 물음 후보에 "41일차 `veteran_2`의 종 55초가 손에서 빡빡한가"를 더한다.
  - **v1.2 `appeal_2`는 끈다**: `r13b2appeal`(몸통만 찌르는 손, 페루초 단 2) 100점 24/60 · 평균 충족도 92.8 — 문(30/60) 미달. 몸통만 노려도 판당 0.72번 팔이 스친다(밖 스침이 난 판 36/60 — 가운데 줄 찌르기가 팔에 닿는 것은 손이 고를 수 없다). 아래 줄대로 칸을 끄고 작업 1~7의 그 판 줄을 되돌린다(값 · 문장 · 한마디 · T490 줄 둘 — `ROW_COUNT` 208 → 207 · `R13B2_BOARDS` 줄 · `swap_mod_tests`의 `graze` 칸 — 단언의 `row.get` 꼴은 남김). 사용자 답 "사연이 받쳐 주는 판 전부"에서 빠지는 판 하나 — 보고서 4번에 올린다. 켜는 판은 다섯.
  - 다른 다섯은 종이 없다 — 문을 못 넘으면 칸을 끄고 표에 까닭(되돌림은 같은 줄들). R13b의 "단 4 길"은 쓰지 않는다(이미 날에 깔린 판이라 단을 못 고른다).

## 작업 0에서 볼 것 (메인)

1. 바탕: R13b가 끝났는지(문서 커밋까지) 보고 `git -C C:\godot\bravi-r02b switch -c R13b2-graze-wide R13b-same-foe`. 믿는 키는 R13b 끝의 `-Full`(확인 ⑥) 그대로.
2. ~~R13b 보고서 읽기~~ — **v1.1에서 끝**: 메인이 넘긴 실측(근거 "R13b의 실측")으로 D5 · W1을 고쳤고, `guild_hat`은 칸을 켠 채(종 90) 끝났다. R13b 보고서에서 T490 · T573 · UI에 생긴 일만 한 번 보고, 이 파일과 다르면 구현자 지시문에서 고친다.
3. 번호: 두 나무(`C:\godot\bravi-r02b` · `C:\godot\bravi-096e2`)의 `docs` · `tests`를 `\b541[5-9]\b` · `\bT58[7-9]\b`로 Grep(2026-12-21 계획이 봄 — 둘 다 0줄. `assets/MANIFEST.md` · `docs/style/` 쪽의 숫자는 결정 번호가 아님). 이 계획은 결정 **5415~5419** · T587을 쓴다. R13b가 5414 · T586을 넘겨 썼으면 다음 빈 번호로 이 파일과 구현자 지시문을 바꾼다.
4. 길이 · 쪽: D3의 여섯 문단을 고치기 전 · 뒤로 세어 적는다(어림 112 → 117 · 58 → 63 · 70 → 73 · 96 → 100 · `veteran_2`와 `appeal_2`는 같음). 110 문턱을 새로 넘는 문단이 없음을 적는다 — 있으면 메인이 그 문장을 줄여 구현자 지시문에 넘긴다. R13b 끝의 `pagestat` 줄을 적어 둔다(확인 ①의 견줌).
5. 스토리 나무 견줌(읽기만): `git -C C:\godot\bravi-096e2 log -1 --format=%h story-120`, 그리고 그 가지가 이 계획이 고칠 파일 — `data/commissions/variants/saffron_hand.tres` · `variants/usurer_hand_s1_done.tres` · `chains/veteran_2.tres` · `chains/appeal_2.tres` · `variants/dance_shove_s1_done.tres` · `chains/lace_2.tres` · `tests/twin_alarm_tests.gd` · `score_script_tests.gd` · `overlay_tests.gd` · `swap_mod_tests.gd` · `pool_mod_tests.gd` · `story_tables.gd` · `character_tests.gd` · `difficulty_path_tests.gd` — 을 두 가지의 갈림점 뒤로 고쳤는지(`git -C C:\godot\bravi-096e2 diff --stat $(git -C C:\godot\bravi-096e2 merge-base story-120 R13b-same-foe) story-120 -- <파일들>` — 두 나무가 한 저장소가 아니면 그 나무에서 `git log --oneline -- <파일들>`의 최근 줄로). 판 여섯의 사연을 그쪽이 고쳤으면 그쪽 글 위에 D3의 한 문장만 얹은 글로 메인이 D3을 고친다. 보고서 "합칠 때"에 한 줄.

## 작업 목록

구현은 implementer(Sonnet) 두 번 — **ㄱ**(작업 1~8) → 메인이 확인 ①~③으로 값을 얻음 → **ㄴ**(작업 9, 잰 값 · 끄기만). 판이 여섯이라(가르는 기준 "여섯 넘음"에 안 걸림) ㄱ을 가르지 않는다 — 데이터 여섯 줄 꼴이 같고 테스트 표는 칸 더하기다. 구현자는 아래 줄 범위만 읽는다(30KB 넘는 파일 없음). `scripts/` 0줄.

| # | 대상 | 할 일 | 완료 확인 |
|---|---|---|---|
| 1 | `data/commissions/variants/saffron_hand.tres` | 14행 `graze_penalty = 0` → `10`, 26행 끝 문장 · 41행 `partial_line`(D3) | T572 · T523 PASS |
| 2 | `data/commissions/variants/usurer_hand_s1_done.tres` | 13행 → `10`, 20행 둘째 문단 · 34행 `partial_line`(D3) | T572 PASS |
| 3 | `data/commissions/chains/veteran_2.tres` | 14행 → `10`, 27행 한 문장 · 42행 `partial_line`(D3). 종(20행)은 ㄱ에서 건드리지 않음 | T572 · T523 · T573 PASS |
| 4 | `data/commissions/chains/appeal_2.tres` | 14행 → `10`, 25행 한 문장 · 40행 `partial_line`(D3) | T572 · T546 PASS |
| 4b | `data/commissions/variants/dance_shove_s1_done.tres` | 13행 → `10`, 20행 둘째 문단의 가운데 문장(D3). `partial_line`(34행)은 그대로 | T572 · T426(작업 7 ④ 뒤) PASS |
| 4c | `data/commissions/chains/lace_2.tres` | 14행 → `10`, 25행 둘째 문단의 둘째 문장 · 40행 `partial_line`(D3). 덧조건(17~19행)은 그대로 | T572 · T559(작업 7 ③ 뒤) · T117 PASS |
| 5 | `tests/twin_alarm_tests.gd` | ① `LAZY_A_PERFECT`(16~25행)에서 두 칸을 뺀다(D4) ② 27행 아래에 `R13B2_BOARDS`(주석 한 줄 — "T587의 판(결정 5415 · 5416): 글자는 만점이 아니어야 할 대본") ③ `list()`의 T586 줄 뒤에 T587 줄(이름 "R13b2 판: 사연이 받쳐 주어 스침 감점을 켠 여섯은 graze_penalty 10 · 일정에 닿음 · 표의 대본으로 만점이 아니다") ④ `t587_r13b2_boards()` — `t586_r13b_boards`(162~190행)의 셈을 그대로 쓴다(겹치는 몇 줄을 작은 함수로 빼도 됨, T586의 글자 · 결과는 그대로) | T582(목록 32 · 27) · T586 · T587 PASS |
| 6 | `tests/score_script_tests.gd` | ① `usurer_hand_s1_done` "해냄"(197행)의 스침 `PART.TORSO` → `PART.SWORD_HAND`(100 그대로) ② `saffron_hand` "해냄"(399행)의 스침 `PART.SWORD_ARM, left` → `PART.SWORD_HAND, right`(100 그대로) ③ `veteran_2` "창 안" · "늦음"(418 · 420행)의 스침 `PART.TORSO` → `PART.LEGS`(100 · 70 그대로) ④ 새 줄 넷 "다른 곳 스침"(각 판의 기존 줄 바로 뒤, 주석 한 줄 `# R13b2(결정 5415): 지정 부위가 아닌 데를 스치면 -10씩(둘 -20).`): `usurer_hand_s1_done` 몸통 스침 둘(5.0 · 7.0) + 손 유효타 9.0 → 80 · `saffron_hand` 팔 스침 둘(5.0 · 7.0, `left`) + 손 유효타 9.0(`right`) → 80 · `veteran_2` 몸통 스침 둘(6.0 · 10.0) + 다리 유효타 20.0(창 안, 끝 시각 20.0) → 80 · `appeal_2` 팔 스침 둘(5.0 · 7.0) + 몸통 유효타 9.0 → 80 · `dance_shove_s1_done` 몸통 스침 둘(5.0 · 7.0) + 팔 유효타 9.0 → 80 · `lace_2` 몸통 스침 둘(5.0 · 7.0, `left`) + 팔 유효타 9.0(`right`) → 80 — 모두 `win, 80, 80, true` ⑤ `ROW_COUNT` 202 → **208** ⑥ `dance_shove_s1_done` "해냄"(187~188행)의 스침 `PART.TORSO` → `PART.SWORD_ARM`(100 그대로) ⑦ `lace_2` "해냄"(333~334행)의 스침 `PART.TORSO, left` → `PART.SWORD_ARM, right`(100 그대로). 다른 줄(찌름 · 실수 · 물러섬)은 스침이 없어 그대로(`lace_2` "찌름"은 막힘 · 유효타라 75 그대로) | T490 PASS |
| 7 | 표 넷 | ① `tests/overlay_tests.gd` `R08E_FILES` 20 · 24행에 `"graze": 10`, 80행 주석을 `# R13b decision 5410 · R13b2 decision 5415: graze_penalty turned on (guild_hat, saffron_hand, veteran_2).`로 ② `tests/swap_mod_tests.gd` 25행 `appeal_2`에 `"graze": 10`, 93행의 `tp.graze_penalty == 0` → `tp.graze_penalty == int(row.get("graze", 0))`, 그 줄 위에 주석 `# R13b2 decision 5415: appeal_2 turns on graze_penalty.` ③ `tests/pool_mod_tests.gd` `R10C_FILES` 18행 `lace_2`에 `"graze": 10`, 154행의 `tp.graze_penalty == 0` → `tp.graze_penalty == int(row.get("graze", 0))`, 그 줄 위에 주석 `# R13b2 decision 5415 · 5418: lace_2 turns on graze_penalty.` ④ T426 — `tests/story_tables.gd` `RECURRING_STEPS`의 `dance_shove` 줄(95~97행)과 `usurer_hand` 줄(100~101행)에 `"graze_copy": 10`(줄 끝 주석 `# R13b2 5415 · 5418 · 5419 — 사본만 스침 감점 10, S0은 0`), `tests/character_tests.gd` — `_condition_sig`(692행) · `_conditions_sig`(702행)에 빼는 칸 이름 목록 인자(기본 빈 목록)를 더하고, `same_problems`(711행)에 `graze_copy := 0` 인자: 0보다 크면 "conditions" 견줌을 `graze_penalty`를 뺀 서명으로 하고, 사본 첫 조건(`TargetPartCondition`)의 `graze_penalty == graze_copy` · S0의 것 == 0을 따로 단언(어긋나면 `[④] … graze_copy` 글), 806행 호출에 `int(step.get("graze_copy", 0))`를 넘김(810행 failed 쪽은 0 그대로 — 두 묶음 모두 failed 없음). T426의 자기 시험 "어김 열둘"은 그대로 | T523 · T546 · T559 · T426 PASS(T426 어김 수 그대로). 그 밖에 `graze_penalty == 0`이나 조건 서명을 이 여섯에 박은 표가 실패하면 같은 꼴로 칸을 더하고 표 이름을 보고(범위 밖 고침은 하지 않음 — 계획이 Grep으로 본 `sequel2_tests` · `hold_tests` · `chapter_tests` · `swap_tests` ⑤(부위만 봄) · T404 `_combo_key`(스침 칸 안 봄)는 이 여섯에 안 걸린다). 행 번호는 2026-12-21 이 나무의 어림 — 판 이름으로 Grep해 맞춘다 |
| 8 | `tests/verify.ps1` | 걸음 여덟 — 이름 표(121행 줄 끝, `r13bsplash4` 뒤), 인자 표(538행 `r13bsplash4` 뒤 — 주석 `# Plan R13b2 decision 5415 · 5417 · 5418: the six boards with graze_penalty on (each at its day's screen tier; *arm = the old arm-graze hand for E5); not in the -Stats list.` 한 줄), 649행 꼴의 출력 줄(`'^(stat|score|modscore|parts),'`). 인자는 아래 "봇 걸음" | `-DryRun` OK |
| 9 | 구현자 ㄴ — 잰 값 · 끄기 | ① `tests/difficulty_path_tests.gd` 14행 `"veteran_2": [L_vet2, 5, "r13b2vet2"]` ② D5가 종을 옮기면 `veteran_2.tres` 20행 `bell_sec`와 작업 6 ③의 "늦음" 줄 시각(종 + 25 — 두 칸), `docs`는 메인 ③ 문을 못 넘은 판은 작업 1~7의 그 판 줄을 되돌림(값 · 문장 · 한마디 · T490 "다른 곳 스침" 줄과 "해냄" 줄의 부위 · `ROW_COUNT` · `LAZY_A_PERFECT` 칸 · `R13B2_BOARDS` 줄 · 표 칸 · 되풀이 사본이면 `graze_copy` 칸 — 함수 고침은 남겨도 됨) ④ (조건부 — 기대는 할 일 없음) 확인 ②의 `walkpin`이 `UNDER`면 `tests/story_walk.gd` `MIX_PINS`의 그 칸만. 다른 줄 0 | 확인 ④ |

### 봇 걸음 (작업 8 — `run_duel_stats.ps1`, 모두 `-Opening 3 -Nine -Runs 60 -Early 0.2`, `-Tier`는 그 판 첫날의 화면 단 — `r11r2len*`과 같은 셈)

| 이름 | 의뢰 | 다른 인자 | 볼 것 |
|---|---|---|---|
| `r13b2saffron` | `res://data/commissions/variants/saffron_hand.tres` | `-Tier 6 -Counter hand -Finisher top`(모자 없는 상대의 칼 쪽 윗줄 = 손만 스침, 찌르지 않음) | 아는 손 100점 ≥ 30/60 · 평균 30~150초 · `parts` 줄의 밖 스침 판 수 |
| `r13b2usurer` | `res://data/commissions/variants/usurer_hand_s1_done.tres` | `-Tier 6 -Counter hand -Finisher top` | 같음 |
| `r13b2vet2` | `res://data/commissions/chains/veteran_2.tres` | `-Tier 5 -Counter low -Finisher low`(다리 줄만) | 같음 + 평균 판 길이 L_vet2(D5) |
| `r13b2appeal` | `res://data/commissions/chains/appeal_2.tres` | `-Tier 2 -Counter thrust`(대본 B의 손 — 몸통만, 물러서지 않음) | 같음 |
| `r13b2saffronarm` | `saffron_hand` | `-Tier 6 -Counter arm -Finisher top`(옛 손 — 팔 스침) | 문 없음. 100점 수가 크게 주는지(칸이 문다) · 평균 길이 — E5 견줌 |
| `r13b2usurerarm` | `usurer_hand_s1_done` | `-Tier 6 -Counter arm -Finisher top` | 같음 |
| `r13b2shove` | `res://data/commissions/variants/dance_shove_s1_done.tres` | `-Tier 6 -Counter arm -Finisher arm`(팔만 — 충실한 손 = 옛 손) | 아는 손 100점 ≥ 30/60 · 평균 30~150초 · `parts` 줄의 밖 스침 판 수 |
| `r13b2lace2` | `res://data/commissions/chains/lace_2.tres` | `-Tier 6 -Counter arm -Finisher arm`(팔만 · 찌르지 않음) | 같음. 베아트리체의 버릇(소매 두 번 스침 → 챙 베기)을 충실한 손이 부르는 판 — 지금과 같음 |
| (기존) `r11r2lenvet2` | `veteran_2` | 그대로 | 칸을 켠 뒤 옛 길의 점수 · 길이 — E5 견줌 |

- 팔 판 둘은 옛 손 견줌 걸음이 없다(충실한 손이 곧 옛 손 — 시간 손해 0에 가깝다). 기존 걸음은 다시 쓰지 못한다: `lace2`(337행)는 같은 판 · 단 · 손이지만 `-Early 0.2`가 없고(R11x 앞의 손 — 이 계획의 다른 걸음과 길이를 견줄 수 없음), `wideshove`(274행)는 뿌리 `dance_shove`(07 굴리엘모)라 다른 판이다. 그래서 새 걸음 둘.

## 확인 (메인 — 모두 `C:\godot\bravi-r02b`에서 전경, `PARTIAL`이면 같은 명령을 다시)

| # | 명령 | 기대 요약 |
|---|---|---|
| ① | `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-r02b\tests\check.ps1 -Turn rules -Budget 450` (ㄱ 뒤) | `CHECK: OK`(verify.ps1이 바뀌어 Full로 돈다) — T426 · T490 · T523 · T546 · T559 · T572 · T573 · T582 · T586 · T587 · T601 PASS, `storygold` · `storygold100` SAME, `pagestat` 줄이 R13b 끝의 값과 같음. UI는 SAME이 기대 — 바뀐 장이 있으면 그 장이 여섯 판의 조건 글을 담은 장(예: `client_shots.gd`의 `counter-ottavia`)인지 메인이 이름으로 보고, 새 sonnet 에이전트에게 "조건 글 한 줄 말고 바뀐 곳 없음 · 잘림 없음"의 판정 줄만 받는다. 여섯 판과 무관한 장이 바뀌면 FAIL로 본다 |
| ② | `… check.ps1 -Turn rules -Long -Budget 450 -LogDir C:\godot\.bravi-r13b2-log1` | `storygold500` SAME. 단계 로그 `main-storygold500\storygold500.log`를 `^walkpin,` · `^walkplain,`로 Grep — `walkpin` 1-7 · 8-30 · 1-30 `SAME`(D4), `walkplain` 31~90 창의 전후 수를 보고서에(INFO). `UNDER`면 작업 9 ④, `FAIL` 없음 |
| ③ | `… check.ps1 -Turn rules -Base HEAD -Head HEAD -Bots r13b2saffron,r13b2usurer,r13b2vet2,r13b2appeal,r13b2shove,r13b2lace2,r13b2saffronarm,r13b2usurerarm,r11r2lenvet2 -Budget 450` | 걸음마다 OK, `score,` · `stat,` · `parts,` 줄로 봇 표의 문. 못 넘는 판은 D5 · 작업 9 ③ |
| ④ | ㄴ 뒤 `… check.ps1 -Turn rules -Budget 450` (종을 옮겼거나 판을 껐으면 `-Long … -LogDir C:\godot\.bravi-r13b2-log2`도) | `CHECK: OK` — T573이 새 L로 PASS, T582 · T587이 끈 판을 뺀 목록으로 PASS, `walkpin` SAME |
| ⑤ | 문서 커밋 앞 `… check.ps1 -Turn rules -Full -Budget 450` | `CHECK: OK`(다음 덧계획의 바탕 키) |

- 로그 폴더는 나무 밖. 커밋은 계획 · 코드/데이터(ㄱ과 ㄴ을 따로 둬도 됨) · 문서로 나눈다.
- 문서 커밋(메인): `docs/DECISIONS.md` 5415~5419, `docs/rules/commissions.md` 28행("스침도 보는 의뢰는 드물게 둔다(지금은 …)")에 잣대 한 줄(팔 판의 예외 5418 포함)과 켠 여섯 · 41행 `veteran_2`의 종(옮겼으면), `docs/PROGRESS.md`, 보고서 `docs/reports/R13b2-graze-wide.md`(D1 표의 결과 · 봇 표 · E5 견줌 · 합칠 때, 4번에 판 R18의 물음 후보 — "다음 덧계획에 넘기는 것"), HANDOFF. `commission_tests` INFO "스침도 보는 의뢰가 가장 적은가"의 전후를 보고서에(여섯이 늘어 "아니오"로 뒤집힐 수 있다 — 단언 아님, 28행의 "드물게"와 함께 적는다).

## 완료 기준

1. 켠 판(여섯, 또는 끈 판을 뺀 수)이 `graze_penalty` 10이고 사연 · 부분 한마디가 D3대로 — T572 · T117 · T523 · T546 · T559 PASS, 되풀이 사본 둘의 S0 견줌이 `graze_copy`로 PASS(T426), 쪽 수 그대로(`pagestat` 같음).
2. 쌍둥이 경보: `LAZY_A_PERFECT` 32(R13b 34), `LAZY_B_PERFECT` 27 — T582 PASS. T587(여섯 줄) PASS.
3. 봇: 켠 판마다 아는 손 100점 ≥ 30/60 · 평균 30~150초. 보고서에 손 판 둘의 옛 손(`*arm`)과 새 손, `veteran_2`의 옛 길(`r11r2lenvet2`)과 새 길의 100점 수 · 평균 길이를 나란히(E5 — R13d가 정함). 종을 옮겼으면 새 종(30~120) · "늦음" 줄 시각이 150 안임을 함께.
4. T490(208줄) · T573 PASS, `storygold*` SAME, `walkpin` SAME, `scripts/` 0줄(`git diff --stat <가지 바탕> -- scripts`가 빔).

## 위험

- **W1 `veteran_2`의 충실한 길이 종을 못 넘김**: 옛 L이 이미 79.4초이고 종 80초다. R13b 실측(+12.5초)을 옮긴 어림 L_vet2 ≈ 92~94초 — 종 80 그대로(①)는 못 넘을 공산이 크고 **D5 ②(종 ≈ 100)가 기대 길**이다(`guild_hat`이 같은 차례로 21/60 → 41/60). L_vet2 > 114초(손해 +34.6초, `guild_hat`의 2.8배)면 종을 옮길 자리가 없다(종 상한 120) — 그때는 칸을 끄고 사용자 결정. 공산은 v1보다 낮다.
- **W2 로산나(11)의 다리**: 로산나의 버릇은 가면 스침에 걸리니 다리만 스치는 손은 버릇을 안 부른다. 다만 다리 줄이 빈틈마다 열리는지는 잰 적이 없다 — `parts` 줄의 다리 스침 수로 본다.
- **W3 되풀이 판의 무게**: `usurer_hand_s1_done`은 32~99일에 스무 번 넘게 선다(`walk,always`) — 사용자 답 5419로 켠다. 아는 손이 문을 넘어도 손맛은 봇이 못 잰다 — 판 R18에서 사용자가 보고, 걸리면 칸 하나 · 한 문장만 되돌린다("다음 덧계획에 넘기는 것"). `dance_shove_s1_done`(34~ 되풀이)도 자주 서지만 충실한 손이 옛 손이라 손맛이 덜 바뀐다.
- **W4 합칠 때 부딪침**: 판 여섯 · 표 여덟(`twin_alarm` · `score_script` · `overlay` · `swap_mod` · `pool_mod` · `story_tables` · `character_tests` · `difficulty_path`)은 스토리 나무에도 있다(작업 0 ⑤). 그쪽이 사연을 안 고쳤으면 이쪽 글이 이긴다. `story_tables.gd` `RECURRING_STEPS`는 그쪽이 2막 사본 줄을 더했을 공산이 크다 — 줄 단위로 합치고 `graze_copy` 칸 둘만 얹는다.
- **W5 lace_2 카드 줄 수**: `lace_2`는 덧조건(찌르기 금지)이 있는 판이라 스침 구절이 붙은 조건 글이 카드 줄 상한(T559 ④ `COND_LINES`)을 넘을 수 있다 — 같은 꼴(덧조건 + 스침)인 `saffron_hand` · `guild_hat`이 넘지 않으면 괜찮을 것. 넘으면 칸을 끄고(작업 9 ③) 표에 까닭 — 카드 글 고침은 범위 밖.

## 사용자 결정 필요

- **없음 — 닫힘**(2026-12-21 선택창 답):
  - ① 사연이 받쳐 주는 칼 든 팔 판 → **"31일 뒤 둘만 켠다"**(결정 5418 초안): `dance_shove_s1_done` · `lace_2`를 켬(D1 · D3 · 작업 4b · 4c), `carnival_2`(1~30일)는 안 켬.
  - ② 되풀이 판 `usurer_hand_s1_done` → **"켠다"**(결정 5419 초안): 그대로 켜고 손맛은 판 R18에서(W3).
- 결정 번호 초안: 5415 잣대 · 전수 표 · 손셈 · 되풀이 사본의 `graze_copy`(D1 · D2) / 5416 T587(D4) / 5417 `veteran_2`의 종 차례(D5) / 5418 사용자 답 ① / 5419 사용자 답 ②.
- 다음 단계로 넘어가는 결정은 없다.

## 스토리 갈래에게 (알림 — 이 계획은 스토리 나무를 고치지 않는다)

- **잣대**(결정 5415): 사연이 이미 다른 데에 칼이 닿으면 안 되는 까닭(닿음 자체를 막음 · 의뢰인에게 생기는 해)을 말하는 지정 부위 판에만 `graze_penalty` 10, 사연에 "스치기만 해도 / 스치지도" 한 문장(T572 낱말), 부분 한마디 "베었" → "건드렸". 스침 허락 · 까닭 없음 · 벌만 · 칼 든 팔(E9 — 예외는 사용자 답 5418의 31일 뒤 둘뿐) · `STORY_PENDING` · R13g 단골은 안 켬. 손 · 모자 판만 대본 A 만점이 빠지고, 몸통 판은 B 만점이 남는다. 되풀이 사본만 켜면 T426 묶음 줄에 `graze_copy` 칸.
- **같은 파일 여섯**(`saffron_hand` · `usurer_hand_s1_done` · `veteran_2` · `appeal_2` · `dance_shove_s1_done` · `lace_2`)은 이쪽이 고친다 — 합칠 때 그쪽이 사연을 안 고쳤으면 이쪽 글을 쓴다.
- **그쪽에만 있는 지정 부위 판(`graze_penalty` 0) 스물둘**(2026-12-21 `C:\godot\bravi-096e2` Grep — 날은 안 셈): 머리 `chains/marketday_3` · `variants/clara_mask_s2` · `draper_customs` · `pippo_law` · `usurer_brow` / 몸통 `story/circuit_adele` · `variants/boar_ledger` · `dance_dawn` · `draper_apron_pre_act2` · `draper_apron_s2` · `hive_verdict` · `leandro_tally` · `pippo_smoke` · `usurer_wharf` / 칼 든 팔 `story/league_serafina` · `variants/bet_witness` · `giovanna_chest` · `porter_price` / 칼 든 손 `chains/marketday_2` · `variants/gambler_hand` / 다리 `variants/draper_proxy` · `porter_stage`. 이 가운데 팔 넷은 E9로, 에밀리오(`draper_*`) · 클라라(`clara_mask_s2`) 판은 R13g로, `story/` 둘은 표만 — 나머지를 잣대로 훑어 켤지는 그쪽 몫(판마다 사연 한 문장 · T572 · T490 줄 · 봇 한 걸음).

## 다음 덧계획에 넘기는 것

- R13d: 손 판 둘(`*arm` 대 새 손)과 `veteran_2`(옛 길 대 새 길)의 시간 손해를 E5의 정함에 넣는다(`guild_hat` +12.5초와 함께, 팔 판 둘은 손해 0).
- R13g: D1 표의 `clara_mask` · `draper_apron_s1_*` · `draper_belt` 줄 — 단골 판을 손볼 때 사연이 잣대를 지나게 되면 그때 켠다. 클라라의 `lace_2`(연계 ⑥)는 이 계획이 켰다 — R13g가 클라라 사다리에 당기면 칸을 그대로 둔다.
- **판 R18의 물음 후보**(사용자 답 5419): "`usurer_hand_s1_done`(비토리오의 칼 든 손, 32~99일 되풀이)의 스침 감점 −10 — 손맛이 괜찮은가?" 걸리면 되돌릴 것은 칸 하나(`graze_penalty` 13행 → 0) · 한 문장(20행 "딴 데는 스치기만 해도" → "딴 데를 베면")과 그에 딸린 줄(34행 한마디 · T490 두 줄 · `ROW_COUNT` · `LAZY_A_PERFECT` 칸 · `R13B2_BOARDS` 줄 · `graze_copy` 칸).
- 번호: 이 계획이 5415~5419 · T587을 쓴다. 다음 덧계획(R13d)은 결정 5420~, 로드맵 8절대로 T589~(T588은 R13g 몫).
