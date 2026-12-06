# 계획 079b — 클라라 묶음의 꼬리 자리(문 자리)

- 계획 번호: 079b(079의 덧계획) · 버전 **v1** · 2026-12-06
- 개발 단계: 6단계 뒤의 메인 스토리 묶음(진행 중 ①). 079에서 떼어 낸 한 가지(결정 2260, BACKLOG 079-2 — 094-3을 이어받음). 메인이 대신 고르는 묶음이다.
- 번호: 결정 **2271~2274**(079의 끝은 2270, 2201~2240은 규칙 갈래 몫 — 작업 0이 두 나무에서 다시 Grep). 새 테스트 ID 없음 — 같은 ID로 고침: T406 · T409 · T426, 표 `RECURRING_STEPS` · `PAIRED` · 새 표 `DOOR_SLOTS`, 명단 둘(`second` · `sixth`) · 그림 표 · 무대 표.

## 근거

- 문제(2260 · BACKLOG 767행): 079가 `tail_7`의 milliner_hold를 문 달린 `clara_mask` 묶음으로 **바꾸자** 21일차 머리 날(`dojo_2`의 의뢰인 오르솔라 = `legs_only`라 한 자리가 더 빠짐)에서 문이 없는 손의 목록이 4로 줄어 T406 ⑤(기준 손님 5)에, 차례를 바꾸면 앞 셋에 `throw_match`가 와서 T409 ⑥에 걸렸다. 요구: 문이 안 선 손에게도 클라라 자리가 차 있어야 한다.
- 디자인 검토의 조건(079): 로산나의 맨얼굴은 30일차 `carnival_3`에서 처음 — 클라라의 가면 판이 그보다 먼저 서지 않는다. 094의 주의(756행): 사본은 S0 바로 뒤, `done_from_day`는 그 꼬리가 처음 서는 날.
- 데이터에서 확인한 것:
  - 클라라 자리: tail 1 · 2 · 4 · 5는 `feather_cut`, tail 3 · 6 · 7은 `variants/milliner_hold.tres` **한 파일**(머리 날 17 · 24 · 31 · 52 = tail_3 꼴, 27 · 34 · 41 = tail_6 꼴, 21 = tail_7 꼴도 같은 파일). 꼬리 판 d일차 = `tail_((d − 15) mod 7 + 1)` — 30일차 뒤 클라라 꼬리의 첫날은 tail_3 **31**(`day_31`) · tail_6 **34**(`day_34`) · tail_7 **35**(`tl_7`).
  - 로산나(`opponent_11`)의 단 `from_day` 25 · 28 · 31 · 34 — 끝 단(5)은 34일차부터.
  - `clara_mask` 묶음: S0 `sets_flags [clara_mask_done]` · `success_flags [clara_mask_kept]` · `excluded [clara_mask_done]`, 문 칸 없음. kept `requires [clara_mask_kept]`, failed `requires [clara_mask_done]` · `excluded [clara_mask_kept]`.
  - 날 파일이 문에 따라 손님을 갈아 끼우는 장치: `DayData`에는 없다(`commissions` · `base_guests` · `for_flags`뿐). 있는 것은 의뢰의 `requires_flags` · `excluded_flags`이고, 선례 `throw_match` · `sister_hat`(S0 `excluded [knot.fathers_sword]`, 사본 `requires`)처럼 **파일 하나의 excluded는 그 파일이 선 모든 날에 걸린다**. 그래서 꼬리마다 다르게 갈아 끼우려면 파일이 달라야 한다.
  - T426 ⑤ (다)(`character_tests.gd` 896~911행): S0 자신이 done을 남기는 묶음은 `done_from_day` = 문을 남기는 이야기의 `from_day`(30) 뒤에 **그날의 꼬리에 S0이 처음 서는 날**. T409 ④(`week2_frame_tests.gd` 1454~1467행): `NEW_FACES` 상대의 꼬리 · 머리 날 판은 문을 요구하고 `done_from_day`부터 끝 단. ⑤(1468~1487행): 머리 날 파일 = 머리 + 그날 꼬리 − 머리 의뢰인, `requires`가 있는 판은 묶음에 든 것만 `done_from_day` 이상에서. ①(1416~1432행): 사본만 접고 여섯 · 의뢰인 하나씩 · 집합 같음. ②(1439~1444행): `RECURRING_WIDE` 둘 이상의 꼬리.
  - T406(1314~1352행)은 `_flag_sets(98)`(683~733행)의 갈래로 15~98일차를 거르고 `_flags_stand`(754행)는 done · kept 표시만 날로 막는다. **문만 선 갈래(S0이 서는 flags)는 지금 표에 없다.**
  - T428 ②(`chain_tests.gd` 1012~1057행): 18일차 뒤 로산나 판은 이야기이거나 문을 요구, 꼬리의 로산나 판은 모두 문을 요구. T404(486~538행) · T198 ②(`stage6_tests.gd` 224~230행): 같은 조합 열쇠의 두 단위는 `PAIRED`에 있어야 한다.
  - 연습 화면(`commission_select.gd` 157~164행)은 `load_tree`의 모든 의뢰를 줄로 세우고 같은 글이면 " (2)"를 붙인다 — 사본 줄이 이미 그렇게 선다(094).

## 목표와 범위

이번 작업으로 확인할 결과:
1. 사육제를 끝까지 치른 손(`knot.carnival`)은 **34일차부터** 꼬리 6 · 7과 그 꼴의 머리 날(34 · 41)의 클라라 자리에서 가면 판 묶음(S0 → 사본)을 만나고, 문이 없는 손은 같은 자리에서 지금의 milliner_hold 판(같은 판)을 그대로 만난다. 어느 flags · 어느 날에도 클라라 자리는 비지 않고 하나다(T406 ①이 문 갈래까지 본다).
2. 34일차 전에는 어느 손에게도 가면 판이 서지 않는다 — 맨얼굴은 30일차 `carnival_3`이 먼저, 가면 판은 나흘 뒤 로산나 끝 단에서.
3. 상대 파일 · 판정 · 봇 코드 · `milliner_hold.tres` · tail_3과 그 머리 날(17 · 24 · 31 · 52) · `clara_mask` 묶음의 글은 0줄.

범위 밖: `clara_mask` 글 고침, 연습 화면에서 같은 판 사본 줄 숨기기(BACKLOG 제안), 클라라 S2 이후.

## 설계 결정

- **D1 (2271) 고른 꼴 — 문 자리**(메인이 대신 고름):
  - 새 파일 `data/commissions/variants/milliner_hold_pre_mask.tres` = `milliner_hold.tres`의 복사 + `excluded_flags = PackedStringArray("knot.carnival")` 한 줄(판 값 · 글 · 그림 · 무대 모두 같다 — 문 없는 손에게는 지금과 같은 판).
  - `tail_6` · `tail_7`: milliner_hold 자리에 `milliner_hold_pre_mask`, **바로 뒤에** `clara_mask` · `clara_mask_s1_kept` · `clara_mask_s1_failed`.
  - 머리 날: `day_34` · `day_41`(tail_6 꼴, 34 이상)은 같은 넷, `day_21` · `day_27`(34 전)은 milliner_hold → `milliner_hold_pre_mask`만(T409 ⑤가 34 전의 묶음을 뺀다). 차례는 그대로라 T409 ⑥ · T406 ⑤가 079 이전과 같다.
  - `clara_mask` · `_s1_kept` · `_s1_failed`의 `requires_flags`에 `knot.carnival`(사본은 제 표시 뒤에 하나 더 — T409 ④ · T428 ②가 모든 로산나 꼬리 판에 문을 요구).
  - `RECURRING_STEPS` 클라라 `done_from_day` −1 → **34**(T426 ⑤ (다)가 셈하는 값과 같다 — tail_3에는 묶음이 없으므로 31이 아니라 tail_6의 34).
  - 갈래마다 서는 것: 문 없음 → `pre_mask` / 문 → S0 / 문 + done → failed / 문 + kept → kept. 문 있는 손의 31일차(tail_3 꼴)는 milliner_hold 그대로라 빈 날이 없다.
  - 까닭: 34일차는 로산나 끝 단 첫날(T409 ④를 느슨하게 하지 않음)이고 `carnival_3`(머리 × 11 — `PAIRED`의 짝)과 나흘 떨어진다. 빈 날 0, 원본 milliner_hold 0줄.
  - 되돌리기: 쉽다 — 새 파일 하나 · 날 파일 여섯 · 묶음 셋의 문 칸 · 표 줄. 사본 파일이 하나 는다는 것이 대가다.
- **D2 (2272) 버린 대안**(한 줄씩):
  - ㄱ. BACKLOG 후보 그대로(milliner_hold 자체를 문으로 거르고 꼬리 3 · 6 · 7 모두에 묶음): T426 ⑤ (다)가 `done_from_day` 31(tail_3)을 강제 → `day_31`에 가면 판이 로산나 4단으로 서서 T409 ④ 실패, 그리고 `carnival_3` 바로 다음 날 같은 조합.
  - ㄴ. 묶음을 6 · 7에만 두고 milliner_hold를 문으로 거름: 한 파일이라 tail_3 꼴의 31 · 38 · 45 · 52 …에서 문 있는 손의 클라라가 빈다.
  - ㄷ. tail_3의 클라라를 `feather_cut`으로: 모든 손의 17 · 24일차 판이 바뀌고(milliner_hold 첫 만남 17 → 21) tail_3에 바르톨로 판이 셋.
  - ㄹ. 원본 milliner_hold에 문을 걸고 tail_3 쪽을 사본으로: 원본을 고치고 17 · 24일차 파일 · 골든이 더 일찍 바뀐다.
  - ㅁ. ㄱ + T409 ④를 "끝 단 첫날부터"로 느슨하게: 31일차의 같은 조합 이어짐이 남고 끝 단 규칙을 깎는다.
- **D3 (2273) 테스트의 셈**:
  - 표 `DOOR_SLOTS`(`tests/story_tables.gd`, `NEW_FACES` 아래): `[{"before": ".../variants/milliner_hold_pre_mask.tres", "same_as": ".../variants/milliner_hold.tres", "step_base": ".../variants/clara_mask.tres", "gate": "knot.carnival", "decision": 2271}]`. 주석 한 줄: 새 얼굴의 되풀이 묶음이 문이 선 손에게 이어받는 자리 — before는 같은 판의 사본이고 excluded에 문 하나.
  - T409 ① `_folded_copies`: 같은 목록에 before가 있으면 그 step_base도 접는다(S0이 before의 자리를 잇는다 — 사본이 S0의 자리를 잇는 2242의 꼴). ② · INFO의 셈: before를 same_as의 이름으로 센다(milliner_hold 꼬리 셋 그대로).
  - T406: `_flag_sets`의 묶음 줄에 **문만 선 갈래**(`base[5] + door` · `base[6] + door`)를 더하고, `_flags_stand`는 문 표시를 가진 갈래를 **문이 설 수 있는 날**(실제 일정에서 그 표시를 `sets_flags`에 가진 이야기의 `from_day` + 1 — 지금 31, 없으면 서지 않음)부터만 세운다. 079를 막은 21일차 ⑤를 문 갈래로 보지 않게 하는 줄이고, 31~33일차는 문 갈래로도 본다(그 날들의 목록에는 문에 걸리는 판이 없다). 문 날은 t406에서 한 번 셈해 둔다.
  - T426 ⑧(새 절, 같은 ID — 이름 끝 "어김 다섯" → "문 자리 · 어김 일곱"): `DOOR_SLOTS`의 줄마다 (가) before는 same_as와 같은 판(`same_problems(same_as, before, true, …)` 빈 목록 + `dialogue` · 한마디 넷(success · partial · fail · decline) · 흥정 글 둘이 같음), before의 flags는 `excluded_flags == [gate]`뿐, step_base의 `requires_flags`에 gate (나) flags `[]` → before만 서고 S0은 안 섬, `[gate]` → S0만 서고 before는 안 섬 (다) `_day_lists()`의 모든 목록에서 S0이 있으면 before 바로 뒤, before가 있는 꼬리 판과 `done_from_day` 이상의 머리 날에는 S0이 바로 뒤에. 어김 둘(사본 목록, 불러온 자원은 고치지 않음): `[S0, before]` 차례 → (다), 꼬리 표본 `[before]`만 → (다).
  - `PAIRED` 한 줄 `[["milliner_hold.tres", "milliner_hold_pre_mask.tres"], 2273]`(T404 짝 수 · T198 ② — 같은 열쇠의 두 파일). 같은 판을 한 단위로 접는 길(`chain_tests._same_duel_base` · `stage6_tests._without_same_duel_copies`를 `DOOR_SLOTS`로)은 두 파일을 고쳐야 해서 버렸다.
  - 명단 · 표에 새 파일 한 줄씩: `second_opponent_tests.gd` 162행(베아트리체 목록), `sixth_opponent_tests.gd` 226 · 227행(`load_tree` 차례 — `milliner_hold.tres` 바로 뒤), `counter_art_tests.gd` 그림 표(`clara.png`), `stage_tests.gd` 무대 표(`alley.tres`).
- **D4 (2274) 받아들이는 바뀜**: 연습 화면 목록 한 줄("모자 장인 클라라 · 베아트리체 (2)" — 094 사본 줄의 선례), 실제 일정 골든의 처음 다른 날 20 또는 21(`tl_6` · `day_21`의 지은 줄 이름), `clara_mask` 글 0줄 — 노트(`characters.md` 241행 "맨얼굴은 그 판보다 앞선 끝 판에서 처음")와 2257("사육제 뒤에도 판에서는 가면")이 34일차 자리와 그대로 맞는다.

## 작업 목록

구현은 Sonnet 구현자 한 번(worktree — 작업 0 ①)이 하고 고친 파일과 diff 요약만 돌려준다. **메인 · 구현자는 테스트 · Godot를 돌리지 않는다 — 실행은 모두 verifier.** V 단계마다 메인이 먼저 `powershell -ExecutionPolicy Bypass -File C:\godot\bravi\tests\wait_turn.ps1 -Name story-079b -MaxWaitSec 0`을 백그라운드로 걸어 TURN을 받고 같은 이름을 verifier에 넘기며, 끝나면(실패해도) `-Release`. tests는 조각 넷(A · B · C · D)을 전경으로(2061), 출력은 UTF-8 파일, 판정 줄만 돌려받는다.

### 작업 0 — 바탕(메인)
| # | 할 일 | 확인 |
|---|---|---|
| ① | `git status` 깨끗, HEAD `2499734`(또는 그 뒤 문서 커밋). worktree는 079가 쓴 캐시 데운 `C:\godot\bravi-076`에 가지 `story-079b`를 그 커밋에서(094-4 — UI 찍기는 worktree에서) | 출력 |
| ② | 두 나무(`C:\godot\bravi` · `C:\godot\bravi-r02b`)에서 Grep: 결정 2271~2274 · `DOOR_SLOTS` · `milliner_hold_pre_mask` | 0. 겹치면 다음 빈 번호 · 이름 |
| ③ | 아래 "규칙 갈래에 알릴 파일"을 HANDOFF의 알림 줄로 커밋 | 커밋 |
| ④ | UI 바탕: 079 V3의 S3 장이 남아 있으면 그 폴더, 없으면 **V0**(verifier, worktree): `tests/verify.ps1 -Only ui -Shots <S0>` → 149장 | 바탕 폴더 |

### C1 — 데이터 · 테스트(구현자 한 번)
| 걸음 | 파일 | 할 일 | 확인 |
|---|---|---|---|
| ① | `data/commissions/variants/milliner_hold_pre_mask.tres`(새) | `milliner_hold.tres`를 그대로 옮기고 끝에 `excluded_flags = PackedStringArray("knot.carnival")` 한 줄(D1) | T426 ⑧ (가) |
| ② | `data/commissions/variants/clara_mask.tres` · `clara_mask_s1_kept.tres` · `clara_mask_s1_failed.tres` | `requires_flags`: S0 `("knot.carnival")`(새 줄), kept `("clara_mask_kept", "knot.carnival")`, failed `("clara_mask_done", "knot.carnival")`. 다른 칸 0줄 | T426 ① ② · T428 ② · T409 ④ |
| ③ | `data/days/tail_6.tres` · `tail_7.tres` | milliner_hold 자리에 `pre_mask` · `clara_mask` · `_s1_kept` · `_s1_failed` 차례(ext_resource · `load_steps`) | T409 · T426 ⑤ ⑧ |
| ④ | `data/days/day_34.tres` · `day_41.tres` | 같은 넷 | T409 ⑤ · T426 ⑤ (가) |
| ⑤ | `data/days/day_21.tres` · `day_27.tres` | milliner_hold → `pre_mask`(같은 자리) | T409 ⑤ ⑥ · T406 ⑤ |
| ⑥ | `tests/story_tables.gd` | `RECURRING_STEPS` 클라라 `done_from_day` 34(끝 주석 "079b로 넘김 …"을 "079b 2271 — 꼬리 6 · 7의 문 자리"로), `DOOR_SLOTS`(D3), `PAIRED` 한 줄 | T426 ⑤ (다) · T404 · T198 |
| ⑦ | `tests/week2_frame_tests.gd` | `_folded_copies` · T409 ② 셈 · `_flag_sets`의 문만 선 갈래 · `_flags_stand`의 문 날(D3) | T406 · T409 |
| ⑧ | `tests/character_tests.gd` | T426 ⑧ · 어김 둘 · 이름(D3) | T426 |
| ⑨ | `tests/second_opponent_tests.gd` · `sixth_opponent_tests.gd` · `counter_art_tests.gd` · `stage_tests.gd` | 새 파일 한 줄씩(D3) | 그 테스트 |
| ⑩ | `tests/golden/` 실제 일정 넷 | V1 ④가 쓴다 | V1 ④ |

- 구현자에게: 불러온 자원은 고치지 않는다(어김은 사본), `.tres`의 `load_steps` · ext_resource id를 맞춘다, `milliner_hold.tres` · `tail_3` · `day_17` · `day_24` · `day_31` · `day_52`는 0줄, 상대 파일 · `scripts/` · `tests/duel_stats.gd` · `tests/verify.ps1`은 0줄, 테스트를 지우지 않는다. 다른 단언이 떨어질 길을 보면 고치지 말고 보고(메인이 고른다). 새 주석은 까닭 한 줄만.
- **V1**(verifier, C1 뒤 — 커밋 전):
  ① tests 조각 넷 → **328** ALL PASS(A 84 · B 80 · C 82 · D 82, 초 합). T406 · T409 · T426 · T428 · T404 · T198 · T233 · 명단 둘 · 그림 표 · 무대 표의 OK 줄과 T409 INFO(새 판이 선 꼬리 판 수 — `milliner_hold` 3) · T404 INFO(짝 표 여섯 줄) · T428 INFO 줄.
  ② `tests/verify.ps1 -Only smoke` → OK(긴 일정 다리 30 · 60 · 98 포함).
  ③ `tests/verify.ps1 -Only storygold` → `OLD14` 42일 SAME, `tests/run_story_walk.ps1 -Mode base -Old14 -Days 42 -NoStory -Hands calm,hurt,decline` → nostory SAME.
  ④ 골든 쓰기(079 V1 ⑤의 꼴): 0. 네 골든(`story_walk_100` · `tale_walk_100` · `tale_walk_100_nostory` · `story_walk_500`)을 `C:\godot\bravi-079b-gold\c0\`로 `Copy-Item` 1. `-Mode base -WriteGolden` · `-Mode base -NoStory -WriteGolden` · `-Mode base -Hands always -WriteGolden` · `-Mode base -Hands always -Long -WriteGolden` → `RESULT: OK` 넷 2. `tests\golden_day_diff.ps1 -Before C:\godot\bravi-079b-gold\c0 -After tests\golden -MinDay 20` → `golddays,` 넷과 `RESULT: OK`(`EARLY`면 멈추고 메인에게 — 20일차 전에 무엇이 샜는지) 3. `-Only storygold100,storygold500` → SAME.
  ⑤ 골든 속 확인(새 골든의 `<손>,<날>,<지은 줄>,<flags>,…` 줄을 PowerShell로 읽어 수만): (가) 34일차 전 줄의 지은 줄에 `clara_mask` 0 (나) 지은 줄에 `clara_mask`(묶음 셋 어느 것이든)가 있는 줄은 모두 앞날 flags에 `knot.carnival` (다) 지은 줄에 `milliner_hold_pre_mask`가 있는 줄은 모두 앞날 flags에 `knot.carnival` 없음 (라) always 손의 35 · 42 · 49일차 지은 줄에 묶음 하나씩(없으면 그 줄의 손님 수와 함께 적는다 — 메인이 까닭을 본다).
  ⑥ `tests/run_story_walk.ps1 -Mode base -Hands always,half,halfb,declinekey,fail,failhurt` → `band` · `bandend` · `walkchain` · `walkknot` · `walknews` 줄이 079 실행 줄 ④와 같음(늘 해냄 5 · 20 · 33 · 46 · 60 · 엔딩 60, 반반 27 · 44 · 60 · 78 · 엔딩 81, 늘 거절 5 · 20 · 35 · 49 · 63 · 엔딩 67, 못 해냄 엔딩 86, `walkchain` ③ 18 → 30 · ④ 36 → 52).
  ⑦ `tests/verify.ps1 -Only storylong` → 끝까지 돌고 `bandact,` · `walkratio,` 줄(수만 옮김).
  ⑧ `tests/verify.ps1 -Only ui -Shots <S1>` → 149, 바탕(작업 0 ④)과 기계로 견줌 → DIFF 장 이름.
  ⑨ `git diff --stat`(worktree) → C1 표의 파일 · 새 파일 · `tests/golden/` 넷만.
- 커밋 C1(완료 기준 1~5).

### C2 — 문서(메인)
- `docs/DECISIONS.md`: "계획 079b" 절 — 2271~2274 한 줄씩 + 실행 줄(tests 수와 초, 골든의 처음 다른 날 · 다른 열쇠 수, V1 ⑤ 넷의 수, 걷기 띠, UI DIFF 장).
- `docs/rules/commissions.md`: 48행 괄호 "(T428 ② — 클라라의 가면 판을 꼬리에 넣는 것은 079b)" → "(클라라의 가면 판은 꼬리 6 · 7의 문 자리에서 34일차부터 — 079b)", 58행(되풀이 사본) 끝에 한 문장: "새 얼굴의 묶음은 **문 자리**로 꼬리에 선다 — 같은 꼬리 판에 문 전 판(같은 판의 사본, `excluded_flags`에 문 하나)을 두고 바로 뒤에 S0 · kept · failed. 표 `DOOR_SLOTS`, T426 ⑧(079b 2271)."
- `docs/story/characters.md`: clara 76 · 77행("아직 어느 날 목록에도 서지 않는다" · "079b에서 정한다" → 꼬리 6 · 7의 문 자리, 34일차부터, 문은 `knot.carnival`), 82행 나오는 판에 `data/commissions/variants/milliner_hold_pre_mask.tres`. rosanna 236 · 243행의 "079b에서" 줄도 같은 뜻으로. `docs/story/characters-audit.md`에서 "079b"를 Grep해 그 줄만.
- `docs/BACKLOG.md`: 079-2 닫음, 새 079b-1 **[화면] 연습 화면의 같은 판 사본 줄** — `milliner_hold_pre_mask` · 되풀이 사본이 " (2)" · " (3)" 줄로 선다. 같은 판(`DOOR_SLOTS` · same_duel 사본)은 S0 하나로 접을지 UI 계획이 고른다.
- `docs/HANDOFF_BOARDS.md`: 079가 적은 "클라라 S0이 35일차부터 · 사본은 42일차부터"를 "34 · 35일차부터"로, 다음 손맛 판(081 · S-L-1 다시 열기)의 볼 거리에 한 줄 — "34일차 클라라의 계단 판: 사육제 끝 판 나흘 뒤 같은 머리 판이 되풀이로 느껴지는가".
- `docs/plans/074-story-expansion-roadmap.md` · `091-long-run-roadmap.md`에서 "079b"를 Grep해 그 줄 끝에 "끝".
- `docs/reports/079b-clara-tail-slot.md`(10장 형식), `docs/PROGRESS.md` 끝, `CLAUDE.md` 9장 진행 줄("다음은 079b(…) → 080" → "079b(클라라 문 자리) 끝. 다음은 080"), `docs/HANDOFF.md`(다음은 080 — 번호가 바뀌므로 보고 · 문서 커밋 뒤 멈추고 `/clear`를 청한다).
- 커밋 C2.

## 완료 기준

1. T426 OK — 클라라 묶음 `done_from_day` 34, ⑧(문 자리)과 어김 일곱이 잡힘. T409 OK — 꼬리 6 · 7의 클라라(`pre_mask` + 묶음)가 하나로 접히고 milliner_hold가 꼬리 셋에 선다고 세며, 21 · 27일차 파일에는 `pre_mask`만, 34 · 41일차 파일에는 `pre_mask` → S0 → kept → failed. T406 OK — 문만 선 갈래(31일차부터)에서도 의뢰인 하나씩 · 손님 셋 이상 · 기준 손님 ≤ 목록.
2. T428 · T404 · T198 · T233 · 명단 둘 · 그림 표 · 무대 표 OK, tests **328** ALL PASS(조각 넷의 수와 초).
3. 스모크 OK, `OLD14` 42일 골든 · nostory SAME, 실제 일정 골든 넷을 새로 쓰고 `golden_day_diff.ps1 -MinDay 20` `RESULT: OK`, `storygold100` · `storygold500` SAME.
4. V1 ⑤ (가)~(다)가 0 어김, (라)가 셋 다 있음(없으면 까닭이 보고서에). V1 ⑥의 띠가 079 실행 줄 ④와 같다.
5. UI 149 — DIFF는 연습 선택 장 안뿐(밖이면 메인이 sonnet 하위 에이전트에게 그 장과 바탕을 주어 판정 줄을 받고 보고서 3번에). `git diff --stat`이 C1 표 밖의 파일 0.

## 위험

- **W1 `_flag_sets`를 쓰는 다른 단언의 떨어짐**: 문만 선 갈래는 `_flag_sets(day)`가 묶음이 서는 날(34) 이상일 때만 더해진다 — T194(`_flag_sets(tale.from_day)`, 1022행)가 34일차 이상 이야기의 목록을 문 갈래로도 본다. 떨어지면 단언을 지우지 않고, 그 목록이 실제로 틀렸는지(클라라 둘 · 빈 자리) 먼저 보고 메인이 고른다.
- **W2 목록 길이**: `tail_7`이 열한 줄, `day_41`이 열두 줄이 된다. 테스트에 날 이름(21 · 27 · 34 · 41 · tail_6 · tail_7)을 건 단언은 `long_frame_tests.gd` T417(20 · 41일차 — 이야기 자리만 봄)뿐이었다(이 파일을 쓸 때 Grep). 목록 길이의 상한을 보는 단언이 떨어지면 보고.
- **W3 걷기의 띠**: 클라라 자리는 꼬리 6 · 7에서 넷째 · 여섯째 뒤라 앞 셋 밖이고, 판 값이 milliner_hold와 같다(S0 · 사본도 보수 40 · 평판 +3/−1). V1 ⑥이 079와 다르면 멈추고 메인에게(`walkqueue` 줄로 까닭).
- **W4 UI 바탕**(094-4): 이 작업 트리의 찍기가 바탕과 어긋날 수 있다 — 바탕과 견줌은 같은 worktree에서.
- **W5 문 없는 손이 가면 판을 끝내 못 봄**(2260의 대가 그대로): 사육제를 돌려보내거나 끝까지 치르지 않은 손은 클라라의 계단 판 · 사본을 보지 않는다. 의도한 갈림이고 고치지 않는다.
- **W6 메모리**: 백그라운드 verify가 중단되면 전경 · 한 단계씩(2061). 중단된 단계는 실패로 세지 않고 다시 돈다.

## 규칙 갈래에 알릴 파일(작업 0 ③ — HANDOFF의 알림 줄로)

- 테스트: `tests/story_tables.gd`(`RECURRING_STEPS` 클라라 줄 · `PAIRED` 한 줄 · 새 `DOOR_SLOTS`), `tests/week2_frame_tests.gd`(`_folded_copies` · T409 ② · `_flag_sets` · `_flags_stand`), `tests/character_tests.gd`(T426 ⑧ · 이름), `tests/second_opponent_tests.gd` · `tests/sixth_opponent_tests.gd`(베아트리체 명단), `tests/counter_art_tests.gd` · `tests/stage_tests.gd`(표 한 줄씩), `tests/golden/` 실제 일정 넷.
- 데이터: `data/commissions/variants/milliner_hold_pre_mask.tres`(새 — `load_tree`를 쓰는 R 쪽 검사와 연습 화면에 든다), `clara_mask*.tres` 셋(문 칸), `data/days/tail_6` · `tail_7` · `day_21` · `day_27` · `day_34` · `day_41`.
- **상대 파일 · 판정 · 봇 코드(`data/opponents/` · `scripts/` · `tests/duel_stats.gd` · `tests/verify.ps1`)는 079b가 건드리지 않는다.** 규칙 갈래가 06(베아트리체)이나 11(로산나)을 바꿔도 이 계획의 판 값은 원본과 같은 사본이라 따라간다.
- 같은 줄을 고치면 먼저 든 쪽 뒤에 붙인다(`PAIRED` 끝 · 명단 차례 · 골든).

## 판 제안(사용자 결정 아님)

- 새 판은 세우지 않는다. `docs/HANDOFF_BOARDS.md`의 다음 손맛 판(081 · S-L-1 다시 열기)에 볼 거리 한 줄만 얹는다(C2) — "34일차 클라라의 계단 판".
