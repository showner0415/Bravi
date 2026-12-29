# 계획 R14m: 일곱째 묶음 점검 — "30일을 고르게" (R14e는 판 R18 뒤)

- 버전: **v1.1** (2026-12-29) — design 1회차 APPROVE. 3절 덧의 "판 R16(613~626행)"은 잘못 읽은 것 — 그 표는 닫힌 판 R14이고 판 R16에는 쪽 · 줄이 없어 고치지 않음(실행 중 바로잡음), PROGRESS · 보고서에 "목표 4 ⑥은 셋 중 하나"를 적음(권고 받음).
- 개발 단계: CLAUDE.md 9장의 단계 밖 갈래(규칙 갈래 R). 어느 단계로도 넘어가지 않는다. 게임 코드 0줄 · 데이터 0줄 · 테스트 두 파일의 이름과 매개변수만.
- 작업 나무 `C:\godot\bravi-r02b`, 가지 `R14m-bundle-audit`(바탕 `65a23cb3` = R14d 끝). `main`은 `c2b84517`(`C:\godot\bravi`에 체크아웃, 깨끗) · origin/main도 같음 · push 안 함.
- 사용자 결정(2026-12-29 선택창): **"R14m 점검부터"** — 로드맵 4절의 "R14m 먼저" 갈래. 판 R15 · R16 · R18 · R19는 열린 채, R14e는 판 R18의 답 뒤 따로. 다시 묻지 않는다.
- 검토: design(로드맵 6절 R14m 행). 테스트 고침은 이름 · 안 쓰는 매개변수뿐이라 판정에 안 닿는다.

## 근거

- 로드맵 `docs/plans/R14-seventh-bundle-roadmap.md` v2: 목표 1~5(51~57행), 4절 "R14m 먼저" 갈래(160~165행), 6절 R14m 행(206행), 8절(번호), 9절(뼈대 세션).
- 보고서 `docs/reports/R14a-slot-map.md`(못 박은 값 · 지도) · `R14b-new-boards-a.md` · `R14c-new-boards-b.md` · `R14d-relay-late.md`(날 표 · 잰 값 · 느슨해진 것).
- 결정 5562~5588(`docs/DECISIONS.md` 5189~5228행). 5585가 "약속보다 느슨해진 둘"을 적었다.
- `docs/rules/commissions.md` 162~166행(1~30일 목록의 규칙 — 166행 "못 닿은 것"은 R14d가 이미 "20~30일 창은 닿았다 · 1~19일은 R14e 몫"으로 고쳐 두었다).
- BACKLOG 980(R09f-3) · 1114(R13b-3) · 1139(R13g-6) · 1148(R13i-1) · 1185(R13k5-1) · 1193(R13m-1) · 1196~1208(R14a-1 ~ R14d-4).
- 연습 목록의 차례: `scripts/commission/commission_select.gd:180-184`(`practice_commissions` — `data/trials` 다음 `data/commissions`), `scripts/commission/commission_library.gd:22-40`(`load_tree` — 바로 아래 파일 이름순 → 하위 폴더 이름순으로 내려감), `commission_select.gd:22`(`LIST_ROWS := 5`).

## 목표와 범위

로드맵 206행 그대로다. 이 계획이 끝나면 다음이 서 있다.

1. 목표 1~5의 숫자 표가 "숫자로 섬 / 판이 볼 것 / R14e 남음"으로 갈려 보고서와 PROGRESS에 있고, 약속보다 느슨해진 것이 숨지 않는다(1절).
2. 로드맵 · `commissions.md` · BACKLOG의 R14 줄이 닫히거나 몫이 적혔다. 1-30 창은 **닫지 않는다**(2절).
3. 판 R15의 연습 쪽 · 줄이 지금 목록으로 다시 세어져 있다(3절).
4. 테스트 이름 · 경고 두 줄이 고쳐졌다(4절).
5. 뼈대 세션 알림이 블록 하나다(5절).
6. 묶음의 `check.ps1 -Full -Long`이 OK이고 `main`이 이 가지 끝으로 ff됐다(push 안 함 — 6절).
7. 끝 물음을 사용자에게 선택창으로 묻는다(8절).

범위 밖: R14e(1~19일 날 파일), 판의 답에 따른 고침(R13r · R14r), BACKLOG 2절 91행의 R11a-4 · R13i-7(로드맵이 "이름 · 경고만"이라 했다), 뼈대 나무(`C:\godot\bravi-story120d`, 가지 `story-130` — 계획 207을 하는 중이라 읽기만 함).

## 1. 숫자 표 — 목표 1~5

| 목표 | 숫자로 섬 | 판이 볼 것 | R14e 남음 |
|---|---|---|---|
| 1 한 판 30일 둘까지 · 이레 | **20-30 창은 닿음**: 한 판 최대 always 4 → 2 · door 5 → 2, 창 안 간격 1 → 8 · 8, 앞 출현과의 간격(`gap_back_min`) always 1 → 8 · door 1 → 7. `MIX_PINS` 20-30이 두 손 모두 실패 문(2 · 7 · 7, 5585). 1-30 가장 잦은 판 always 7 → 5 · door 9 → 6(래칫) | 판 R19 ①(20~30일에 같은 의뢰 · 손님이 잦았나), 판 R18-5(1~19일) | 1-30 창 `repeat_max` 2 · `gap_min` 7을 실패 문으로(지금 always 5 · 1, door 6 · 1). **느슨 ①**: always 1-30 `repeated`가 10 그대로(완료 기준은 "10 밑" — `R14D_EVEN_OK`가 같음을 허락, BACKLOG R14d-2) |
| 2 평범한 판을 안 늘림 · 같은 손 만점 0 | 하루 앞 셋에 평범한 판 하나까지 · 몫 25% 한도는 지킴(always 24% · door 19%). 같은 손 만점 0은 6절의 걷기 줄(`lazy_a_over` · `lazy_b_over`)로 다시 본다 | 판 R19 ②(새 의뢰들이 서로 다른 싸움이었나) | **느슨 ②**: 8~30일 평범한 판 14 → 16(첫 피 · 지정 부위 34 → 37, 5585). **느슨 ③(5585에 없던 것)**: 몫이 always 22 → 24 · door 18 → 19로 올랐다 — 목표 2의 글("오르지 않고")보다 느슨하고 R14d 완료 기준(≤ 25)은 지킨다. 셋 다 1~19일의 단골을 덜면 내려간다 |
| 3 같은 손님 · 다른 부탁 | 새 의뢰 여덟(R14b 넷 · R14c 넷 — 로드맵 어림 "열 안팎", R14a 위 한계 20-30 7~9). 단골 의뢰인 다섯(클라라 · 오르솔라 · 아고스티노 · 가스파로 · 비토리오)이 모두 1~30일에 처음 갖는 본 조건 판 하나 이상(T641 · T642 ⑤). 새 그림 · 새 상대 · 새 칸 0(밀짚 장수의 이름만 네리나로, 5583), `scripts/` 0줄(작업 0이 git으로 다시 봄) | 판 R19 ④(같은 손님이 다른 부탁을 들고 오는 것), R14d-1(24일차 아고스티노가 의뢰인이자 상대 · 오르솔라 28~30일 사흘) | 1~19일 몫의 새 판(R14a 위 한계 1-19 always 6 · door 7 — R14e가 더 지을지 셈) |
| 4 R13이 남긴 둘 | ⑤ 큰 칼질 뒤 가산의 진짜 판 `milliner_master`가 24일차 앞 셋에 섬(5574 · 5584, 가산 진짜 판 다섯). ⑥ 순간 줄 `after_baker` 둘(5581), `REAL_TABLE` 35 → 40 | 판 R19 ③(가산이 진짜 하루에서 손을 바꿨나), R14b-3(`milliner_master` 시간 비 1.50 · `master_show` 아는 손 26패), R14c-3 | 없음. `return_baker`는 두 손 다 서서 뺐고(5581) `busker_ballad`는 열쇠가 다 차 0(R14c-1 — 다음 묶음 후보) |
| 5 판 R18의 날 안 바뀜 | 1~19일 날 파일 0줄 — 고친 날 파일은 아홉(20~26 · 28 · 29, 5584). 작업 0이 `git diff --stat`으로 다시 봄 | 판 R18 그대로(꼭 볼 날 표 그대로) | R14e가 판 R18의 답 뒤에 1~19일을 깖 |

- 위 값의 출처는 보고서 R14a "못 박은 값" 표와 R14d "잰 값" 표다. 6절의 묶음 확인에서 걷기 줄이 같은 값인지 본다(다르면 그 값으로 이 표를 고치고 보고서 3번에 적는다).

## 2. 줄 닫기 (C2 — 메인 또는 구현자가 문서만)

**로드맵** `docs/plans/R14-seventh-bundle-roadmap.md`
- 머리 버전 줄 위에 `v2.1 (2026-12-29 — R14m: R14a~R14d 끝 · R14e 남음(판 R18 뒤) · 점검 결과는 계획 R14m 1절)` 한 줄.
- 1절 66행(R14a-2): "일곱 · 여섯 · 넷 번 서는 단골" 칸 끝에 `→ R13i 때 값. R14a 지도: legs_only 7 · 다섯 번 넷 · 네 번 둘, R14d 뒤 1-30 최대 always 5 · door 6(보고서 R14a · R14d)`.
- 한눈에 표: R14b · R14c 행 "다섯 안팎" 뒤에 `(지은 것 넷 · 넷)`, R14a~R14d · R14m 행 번호 칸에 `— 끝`, R14e 행에 `— 남음(판 R18 뒤)`.

**`docs/rules/commissions.md` 166행** — 닫지 않는다. R14d가 쓴 글을 지금 값에 맞추기만 한다.
- 옛 글: `1~19일은 R14e 몫(1-30 지금 최대 5번 · 간격 1 — `MIX_PINS` 1-30 `repeat_max` · `gap_min` 래칫)`
- 새 글: `1-30 창은 R14e 몫(지금 최대 always 5 · door 6번, 간격 1, 두 번 이상 선 판 always 10 · door 9 — `MIX_PINS` 1-30 래칫, 판 R18의 답 뒤)`

**BACKLOG**
- R13m-1(1193행) ① — 닫지 않음. ① 끝에 `(R14m 5590: 20-30 창은 닿음 — 두 손 둘까지 · 이레가 실패 문 5585. 1-30은 R14e 남음 — always 5 · door 6 · 간격 1)`.
- R13m-1 ⑤ — 닫음 표시: `**닫음(R14m 5590) — 24일차 앞 셋에 섬(5584)**`. ⑥ — 닫음 표시: `**닫음(R14m 5590) — after_baker 둘 · return_baker 뺌(5581), busker_ballad는 R14c-1로 남김**`. 줄 머리의 묶음 표시는 `① R14e · ② ③ ④ 그대로`로.
- R13i-1(1148행) 끝: `(R14m: 20-30 닿음, 1-30 R14e — R13m-1 ①)`.
- 닫음(취소선 + `— 닫음(R14m 5592)`): R13b-3(1114) · R13g-6(1139) · R09f-3(980 — 같은 T490 이름, "조건 타입 열"도 4절에서 함께 고침).
- 닫음: R14a-2(1197 — 로드맵 1절 66행 · 한눈에 표를 고침). R14b-1(1199)은 머리가 "닫음"인데 취소선이 없다 — 취소선만.
- 몫 표시(줄 머리의 `**[…]**`를 바꾸거나 끝에 `→ 몫`): R14d-2 · R14d-3 → **R14e**. R14b-3 · R14c-3 · R14d-1 → **판 R19 → R14r**. R14a-3 · R14b-2 · R14d-4 → **도구 갈래**(R14d-4의 `impact.psd1` schedule 규칙 후보 포함). R14a-1 → 그대로(다음에 그 찍기 장을 고칠 때). R14c-1 → **다음 묶음 후보**.
- 1189행 아래에 절 하나: `## 계획 R14m(일곱째 묶음 점검, 2026-12-29)가 닫은 것 · 남긴 것` + 위 가름 한 줄(결정 5590).

## 3. 판 R15의 연습 쪽 · 줄 다시 셈 (W3)

**세는 법**: 연습 의뢰 목록 = `data/trials`의 `load_tree` 뒤에 `data/commissions`의 `load_tree`(`commission_select.gd:180-184`). `load_tree`는 바로 아래 `.tres`를 이름순(`files.sort()` — 글자 코드 차례라 `.` < `_` < 소문자: `bet_head` < `bet_head_pre_hand`) → 하위 폴더 이름순(`chains` → `story` → `variants`)으로 내려간다(`commission_library.gd:22-40`). 한 쪽 다섯 줄(`LIST_ROWS`) — 0부터 센 번호 i의 자리는 **(i ÷ 5 + 1)쪽 (i mod 5 + 1)째**.

**지금 수(2026-12-29 Glob)**: 시험 28(`r08a` ~ `r13f` — R12b 셋 · R13d 셋 · R13f 둘이 2026-12-15 뒤에 늘었고 모두 옛 스물 뒤) → 맨 위 4 → `chains/` 41 → `story/` 8 → `variants/` 95(2026-12-15 71), **합 176**(의뢰 트리 148 = T514 · T517 · T520 ④의 148과 맞음). 셈법 검증: 같은 셈으로 옛 수(20 · 4 · 41 · 8 · 71)를 넣으면 판 R15의 옛 자리 아홉이 모두 그대로 나온다.

| 판 R15 | 파일 | 번호 i | 옛 자리 | **새 자리** |
|---|---|---|---|---|
| ① | `variants/washer_ledger` | 175 | 29쪽 넷째 | **36쪽 첫째** |
| ② | `variants/bet_falls` | 84 | 16쪽 첫째 | **17쪽 다섯째** |
| ②⑤ 견줌 | `chains/dojo_1` | 38 | 7쪽 첫째 | **8쪽 넷째** |
| ③ | `chains/lace_1` | 48 | 9쪽 첫째 | **10쪽 넷째** |
| ④ | `chains/relic_1` | 58 | 11쪽 첫째 | **12쪽 넷째** |
| ⑤ | `chains/physician_1` | 55 | 10쪽 셋째 | **12쪽 첫째** |
| ⑥ | `variants/customs_dice` | 100 | 18쪽 셋째 | **21쪽 첫째** |
| ⑦ | `chains/physician_3` | 57 | 10쪽 다섯째 | **12쪽 셋째** |
| ⑦ 견줌 | `chains/fathers_sword_1` | 45 | 8쪽 셋째 | **10쪽 첫째** |
| 덤 ⓐ | `throw_match`(맨 위) | 31 | 5쪽 넷째 | **7쪽 둘째** |

C2에서 `docs/HANDOFF_BOARDS.md` 판 R15를 고친다:
- 340행 옛 글 `맨 앞 "시험 · " 스물 = 1~4쪽, 맨 위 넷 = 5쪽` → 새 글 `맨 앞 "시험 · " 스물여덟 = 1~6쪽 셋째, 맨 위 넷 = 6쪽 넷째 ~ 7쪽 둘째`.
- 340행 옛 글 `(시험 20 → 맨 위 4 → `chains/` 41 → `story/` 8 → `variants/` 71 이름순, 합 144 — 2026-12-15 데이터로 다시 센 값,` → 새 글 `(시험 28 → 맨 위 4 → `chains/` 41 → `story/` 8 → `variants/` 95 이름순, 합 176 — 2026-12-29 R14m이 데이터로 다시 센 값,`. 뒤의 "창에서 맞춰 보지 않았다 — 어긋나면 의뢰인 · 상대 이름으로 찾는다"는 그대로.
- 351~359행 "자리(연습)" 칸을 위 표의 새 자리로. 361행 끝에 `쪽 · 줄은 2026-12-29(R14m)에 다시 셈.`
- 확인: 고친 뒤 판 R15 절을 `\d+쪽`으로 Grep — 옛 값(29쪽 · 16쪽 · 9쪽 첫째 · 11쪽 · 18쪽 · 5쪽 넷째)이 판 R15 절(334~361행)에 남지 않음.

**덧 — 판 R16(613~626행)도 같은 셈으로 밀렸다**(로드맵 206행 밖. 열린 판이고 셈이 같아 함께 고치기를 권한다 — 메인이 고름, 빼면 BACKLOG 한 줄 "판 R16 쪽 · 줄 옛 값"): ① `fathers_sword_1` 8쪽 셋째 → **10쪽 첫째** · ② `veteran_3`(68) 13쪽 첫째 → **14쪽 넷째** · ③ `lace_2`(49) 9쪽 둘째 → **10쪽 다섯째** · ④ `masterpiece_2`(53) 10쪽 첫째 → **11쪽 넷째** · ⑤ `dojo_1` 7쪽 첫째 → **8쪽 넷째** · ⑥ `bet_falls` 16쪽 첫째 → **17쪽 다섯째** · 덤 ⓐ `town_gown_3`(64) · `relic_3`(60) · `dojo_2`(39) 12쪽 둘째 · 11쪽 셋째 · 7쪽 둘째 → **13쪽 다섯째 · 13쪽 첫째 · 8쪽 다섯째**. 613행 `맨 앞 "시험 · " 스물 = 1~4쪽` → `맨 앞 "시험 · " 스물여덟 = 1~6쪽 셋째`, `시험 줄이 다섯 늘어 한 쪽씩 밀렸다` → `2026-12-29 R14m이 다시 셈`. 닫힌 판(R10 · R11 · R14 · R17)의 쪽 · 줄은 기록이라 고치지 않는다.

## 4. 이름 · 경고 두 줄 (C1 — 테스트)

**`tests/score_script_tests.gd` 24행(T490 이름)** — 수가 든 낱말을 뺀다(줄 수 · 종류 수는 `ROW_COUNT` 260 · `KIND_COUNT` 13이 이미 지킨다 — 새 판마다 이름이 또 어긋나지 않게).
- 옛 글: `"name": "대본 채점: 의뢰 쉰다섯 ×(해냄 · 실수 · 차례 어김 · 종의 앞뒤 · 버릇 받아냄 · 박수) — 점수 띠와 판이 끝나는 이벤트, 조건 타입 열"`
- 새 글: `"name": "대본 채점: 의뢰마다 대본(해냄 · 실수 · 차례 어김 · 종의 앞뒤 · 버릇 받아냄 · 박수) — 점수 띠와 판이 끝나는 이벤트, 모든 조건 타입을 덮음(수는 ROW_COUNT · KIND_COUNT)"`
- 부르는 쪽: id `T490`과 `fn`은 그대로라 `run_tests.gd`의 목록 · `check.ps1`의 고름에 안 닿는다. 저장소에서 "의뢰 쉰다섯"은 이 줄과 문서(BACKLOG · 보고서 R13b · 계획 R08d · R09h)뿐(Grep 2026-12-29) — 문서는 기록이라 BACKLOG만 닫는다. 테스트 출력의 이름 줄이 바뀌어 tests 묶음의 `vs base`가 한 줄 diff로 보일 수 있다(실패 아님).

**`tests/week2_frame_tests.gd`(R13g-6)** — 매개변수 `eighth`는 **두 함수 모두** 안 쓴다(R13g가 `eighth_now`로 바꾼 뒤). 넷을 고친다.
- 484행 `	_check_seven_to_eight(errs, schedule, rules, eighth)` → `	_check_seven_to_eight(errs, schedule, rules)`
- 487행 `	_check_tomorrow(errs, schedule, rules, eighth)` → `	_check_tomorrow(errs, schedule, rules)`
- 503행 `func _check_seven_to_eight(errs: Array[String], schedule: DaySchedule, rules: EconomyRules, eighth: PackedStringArray) -> void:` → `func _check_seven_to_eight(errs: Array[String], schedule: DaySchedule, rules: EconomyRules) -> void:`
- 536행 `func _check_tomorrow(errs: Array[String], schedule: DaySchedule, rules: EconomyRules, eighth: PackedStringArray) -> void:` → `func _check_tomorrow(errs: Array[String], schedule: DaySchedule, rules: EconomyRules) -> void:`
- 482행 `var eighth`는 483행이 쓰니 그대로. 두 함수를 부르는 곳은 484 · 487행뿐(Grep `_check_seven_to_eight|_check_tomorrow` — 구현자가 다시 본다).

## 5. 뼈대 세션 알림 — 블록 하나 (C2 — `docs/HANDOFF.md`)

HANDOFF 83 · 85 · 87 · 89행의 R14d · R14c · R14b · R14a 알림 넷을 지우고 블록 하나로 바꾼다. 원본은 넷의 글과 각 계획의 "스토리 갈래에 알릴 것" 절 — 새 글을 짓지 않고 옮겨 모은다. 그 아래의 R13 블록은 그대로("R13 블록과 R14 블록을 한 번에 받는다" — 로드맵 9절).

머리: `> **스토리 갈래에게 — 2026-12-29: 일곱째 묶음 R14a~R14d · R14m이 건드린 공용 파일(공용 main <ff 해시>에 듦, 결정 5568~5593). 1~30일은 규칙 갈래, 31일 뒤와 91일 뒤는 그쪽(로드맵 R14 9절).**`

담을 항목:
1. **걷기 도구**(R14a): `story_walk.gd` · `story_walk_main.gd` · `run_story_walk.ps1` · `twin_alarm_tests.gd`(T583 20-30 줄 · T639 · T640) — 사본 접기 · door 손(`door|<창>|<잣대>`) · 20-30 창 · 지도 줄. 합친 뒤 31-90 · 91-225 창의 INFO 값이 접기로 달라 보일 수 있음(골든 그대로).
2. **새 의뢰 여덟**(R14b · R14c): `variants/milliner_master` · `dance_baker` · `master_show` · `bet_legs` · `usurer_pawn` · `bet_crowd` · `straw_dojo` · `busker_close` + `after_baker`의 `moment_lines`. 밀짚 장수는 「네리나」(id `nerina` · 플래그 `nerina.*` · `clients/nerina.png`), 그쪽 상대 19 「젬마」는 그대로(5583).
3. **날 파일 아홉**(R14d): `day_20`~`day_26` · `day_28` · `day_29`를 이쪽 것으로. `day_27` · `day_30` · `day_schedule.tres` · 31일 뒤 · `LATE_SLOTS_HASH` 0줄. 15일 뒤 앞 셋에 져 주기 없음(T409 ⑥)을 그쪽 목록도 지킴.
4. **걷기 문**: `MIX_PINS` 20-30 두 손 2 · 7 · 7 실패 문(5585), 1-30 래칫. 그쪽이 20~30일 목록에 판을 더하면 문다.
5. **표 · 수는 두 쪽의 합으로**: `ROW_COUNT` 239 → 260 · `REAL_TABLE` 35 → 40 · `PAIRED` 16 → 17 · `R09I_RECIPES` 6 → 8 · 의뢰 트리의 수 140 → 148(T514 · T517 · T520) · T589 ② 가산 진짜 판 다섯 · `T530_FILES` · `PORTRAITS` · `ASSIGNED` · 상대 명단(`second` T78 · `fourth` ~ `seventh`) · `overlay_tests` `R14C_FILES` · `pair_tests` 정산 구간 · `story_tables` `CROSSOVER` 08 줄 다섯(5586) · `chain_tests` `T429_KNOWN` `day_24`(5584) · T641 · T642 placed · T643 `R14D_EVEN_OK` · `tests/verify.ps1` 봇 걸음 `r14b*` 여덟 · `r14c*` 열.
6. **인물 노트**: `docs/story/characters.md` "나오는 판" 줄(R14b 일곱 · R14c 여덟) — 이 줄만 이쪽.
7. **그쪽 판에 걸리는 것**: `chains/lace_4`(무장 해제 × 08)가 `usurer_pawn`과 짝(5579 — 바꾸면 짝 줄도), 받아 주기 × 08은 그쪽 `guild_matteo`의 열쇠라 이쪽이 안 씀(5575).
8. **합칠 때의 차례**: `PAIRED`에 `[["dance_baker.tres", "giovanna_inlaw.tres"], 5575]` 한 줄(두 쪽 짝 표의 합 + 1) → 걷기 골든 넷 `-WriteGolden` → `run_event_digest.ps1 -Write` → `MIX_PINS` 래칫 열쇠를 합친 나무 값으로 다시 잼(잣대 열쇠 2 · 7은 그대로).
9. **R14m**: 테스트 이름 · 매개변수 두 파일(`score_script_tests.gd` T490 이름 · `week2_frame_tests.gd`) — 그쪽이 같은 줄을 고쳤으면 이쪽 글로.
10. **남음**: R14e가 1~19일 날 파일을 바꾸면 이 블록에 줄 하나를 더한다(로드맵 165행).

## 6. 묶음의 확인 · ff

- **작업 0(Godot 0 — 메인이 git · Grep)**: ① `git -C C:\godot\bravi-r02b log --oneline c2b84517..HEAD`가 R14 로드맵 → R14a~R14d만 ② `git diff --stat c2b84517..HEAD -- data/days/`가 `day_20`~`26` · `28` · `29` 아홉뿐(목표 5) ③ `git diff --stat c2b84517..HEAD -- scripts/`가 0(목표 3 — 0이 아니면 그 줄을 보고서 3번에) ④ `git -C C:\godot\bravi status` 깨끗 · `git merge-base --is-ancestor main R14m-bundle-audit` 참 ⑤ 뼈대 나무 `C:\godot\bravi-story120d\docs\DECISIONS.md`를 `559[0-9]`로 Grep — 겹치면 이 계획의 번호를 다음 빈 자리로 민다.
- **C0** 이 계획 커밋 → **C1** 4절 테스트 두 파일(`R14m C1: 테스트 이름 · 안 쓰는 매개변수`).
- **확인(C1 뒤 한 번)**: 메인이 전경으로 `$env:BRAVI_TURN_SLOTS='1'; powershell -ExecutionPolicy Bypass -File C:\godot\bravi-r02b\tests\check.ps1 -Turn rules -Full -Long -Budget 450 -UiJobs 1`. `PARTIAL`이면 같은 명령(캐시에서 이어 감). 요약이 안 생긴 채 끝나면(메모리 — R13m-3) 표와 Godot 프로세스를 보고 같은 명령.
  - 통과: `CHECK: OK`, tests ALL PASS(`PASS T490` 포함 · 경고 줄에 `eighth` 없음), smoke · counter · opponent · pattern · ui same, storygold 42 · 100 · 500 · storylong same(골든 그대로 — 데이터 0줄).
  - 걷기 줄(걸음이 실제로 돈 바퀴의 `<LogDir>\main-storygold100\storygold100.log` · storylong 로그): `walkpin` 1-30 · 20-30의 always · door 줄이 모두 `SAME`(OVER · UNPINNED 0), `walkrelay`의 `lazy_a_over` · `lazy_b_over` 0(예외 12일차), 몫 always 24 · door 19. 1절과 다르면 1절 표를 그 값으로 고친다.
- **C2** 문서(2 · 3 · 5 · 7절의 글, 보고서, DECISIONS 5589~5593, PROGRESS, HANDOFF, HANDOFF_HISTORY, CLAUDE.md 9장 ②). 문서는 check의 열쇠를 바꾸지 않으니 C2 뒤 다시 돌리지 않는다.
- **ff**: `git -C C:\godot\bravi merge --ff-only R14m-bundle-audit` → `git -C C:\godot\bravi log -1`이 C2 해시. push 안 함. HANDOFF 블록 머리의 `<ff 해시>`는 C2 안에서 "이 가지 끝(C2)"으로 적는다(ff는 해시를 바꾸지 않는다).

## 7. 메인이 쓰는 글

**CLAUDE.md 9장 ② 줄(77행)** — 굵은 머리만 바꾸고 뒤 이력 목록 끝에 일곱째를 더한다.
- 머리 옛 글: `일곱째 묶음 "30일을 고르게"(로드맵 … R14a → R14b · R14c → R14d → 판 R19 → R14e(판 R18의 답 뒤) → R14m), R14a(…) · R14b · R14c(…) 끝, 다음은 R14d. 판 R18은 열린 채(결정 5562)`
- 머리 새 글: `일곱째 묶음 "30일을 고르게"(로드맵 `docs/plans/R14-seventh-bundle-roadmap.md` — 같은 의뢰는 30일에 둘까지 · 이레 띄워서) R14a~R14d → R14m(점검) 끝 — 20~30일은 닿음, R14e(1~19일)는 판 R18의 답 뒤 남음. 판 R15 · R16 · R18 · R19는 열린 채`
- 이력 끝(`편 고르기 하나 더.` 뒤): `일곱째 묶음 R14a~R14d → R14m — 걷기의 반복 셈(door 손 · 사본 접기), 단골에게 다른 부탁인 새 의뢰 여덟, 20~30일 다시 깔기.` 남은 것 괄호에 `R14*-N`, 판 목록에 `R19`.

**HANDOFF 규칙 갈래 문단(79 · 81행)** — R14d 문단은 `docs/HANDOFF_HISTORY.md` 머리로.
- 머리: `### 규칙 갈래(일곱째 묶음 "30일을 고르게" — R14m 끝 · 공용 main에 듦, R14e는 판 R18 뒤, 판 R15 · R16 · R18 · R19 열린 채)`
- 문단 뼈대: **R14m 끝**(날짜 · 나무 · 가지 · C0~C2 해시 · `main` ff 해시 · push 안 함 · `-Full -Long` OK 열쇠 · 결정 5589~5593 · 다음 빈 결정 5594 · T644) → **다음 첫 걸음**: 끝 물음의 답(8절) — "판 R18/R19 해 봤어"면 `HANDOFF_BOARDS.md`의 그 물음을 선택창으로 → R18의 답 → **R14e**(planner부터, 검토 둘 다, 판 R18의 답에 "고친다"가 있으면 R13r과 한 계획 — 로드맵 164행, 가지는 그때의 `main` 위 `R14e-…`, 끝은 `check.ps1 -Turn rules -Long` 한 번과 ff) · R19의 "고친다" → R14r → **R14e가 받을 것**: R14d-2 · R14d-3 · R13m-1 ① · `commissions.md` 166행 닫기 · 뼈대 블록의 1~19일 줄 → **배운 것**: R14d 문단의 "날 표는 먼저 돌려 본다 · 날 파일을 바꾸면 `-Tests 'intent_tests,first_touch_tests,regulars_tests,chain_tests,story_tests'` · 골든 넷" 줄을 옮김.

**보고서 `docs/reports/R14m-bundle-audit.md` 뼈대**: 1 한 일(1절 숫자 표 · 닫은 줄 · 판 R15 쪽 · 줄 · 테스트 두 줄 · 블록 하나 · ff) / 2 확인(check 열쇠 · 걷기 줄 값 · 작업 0의 git 결과) / 3 다르게 한 것(느슨 ③을 새로 적음 · 판 R16을 넣었는지) / 4 사용자 결정(끝 물음 · 열린 판 넷) / 5 다음(끝 물음의 답대로).

**PROGRESS 한 줄**: `- R14m(2026-12-29): 일곱째 묶음 점검 — 20~30일 창은 한 의뢰 둘까지 · 이레가 실패 문(1-30 최대 7 → 5), 새 의뢰 여덟 · 큰 칼질 뒤 가산의 진짜 판, 느슨해진 셋(되풀이 판 10 · 8~30일 평범한 판 16 · 몫 24%)은 R14e로, 순간 줄은 셋 중 하나(`after_baker`)만, 판 R15 쪽 · 줄 다시 셈, 공용 main ff(push 안 함). R14e는 판 R18 뒤.`

**DECISIONS**: 5589 숫자 표와 느슨해진 셋(셋째는 5585에 없던 몫 22 → 24) · 5590 BACKLOG · 로드맵 줄의 가름(1-30은 안 닫음) · 5591 판 R15(· R16) 쪽 · 줄 다시 셈과 세는 법 · 5592 T490 이름에서 수를 뺌 · `eighth` 매개변수 · 5593 묶음 확인 · ff · 끝 물음. 끝 물음의 답은 그때의 빈 번호(5594~).

## 8. 끝 물음 (선택창 — 메인은 대신 고르지 않는다)

알림 줄(물음 위에, 고를 거리 아님): `R14e(1~19일 다시 깔기)는 남아 있습니다 — 판 R18의 답 뒤에 합니다.`

물음 "일곱째 묶음 점검이 끝났습니다. 다음은 무엇을 할까요?"
- **판 R18 · R19 먼저** — 새 가게로 1~14일(덧 15~19일) → 20일차 저장에서 20~30일, 어림 2시간 반(로드맵 7절의 한자리 차례). 답 뒤에 R14e, 고칠 거리가 있으면 R13r · R14r.
- **다음 묶음** — 여덟째 묶음의 로드맵부터(planner, 범위 물음 먼저). 판은 열린 채, R14e는 판 R18 뒤에 그대로 남는다.
- **R12의 남은 것** — R12r · R12c · R12d · R12e는 판 R15 · R16의 답이 있어야 시작한다. 고르시면 판 R15(연습만 어림 40~50분, 6일차까지 1시간 10분) · 판 R16을 먼저 해 보시게 된다.

## 작업 목록

| # | 대상 | 완료 확인 |
|---|---|---|
| 0 | git · Grep(6절 작업 0) | ①~⑤ 결과를 보고서 2번에 |
| 1 | 계획 커밋(C0) | `git log -1` |
| 2 | `tests/score_script_tests.gd` 24행 · `tests/week2_frame_tests.gd` 484 · 487 · 503 · 536행(4절) — C1 | Grep `의뢰 쉰다섯` 0 · `eighth: PackedStringArray` 0 · 6절 확인의 `PASS T490` · T190 PASS |
| 3 | 묶음 확인(6절) | `CHECK: OK` · 걷기 줄 값이 1절과 같음 |
| 4 | 로드맵 · `commissions.md` 166행 · BACKLOG(2절) | Grep: R13m-1 ①에 "R14e 남음", ⑤ · ⑥ 닫음, R13b-3 · R13g-6 · R09f-3 · R14a-2 취소선, R14d-2에 R14e |
| 5 | `HANDOFF_BOARDS.md` 판 R15(+ 판 R16 — 메인이 고름)(3절) | 판 R15 절의 `\d+쪽`이 3절 표의 새 값뿐 |
| 6 | HANDOFF 블록 하나 · 규칙 갈래 문단 · HISTORY 머리(5 · 7절) | 83~89행의 R14 블록이 하나 · R13 블록 그대로 |
| 7 | CLAUDE.md 9장 ② · 보고서 · PROGRESS · DECISIONS 5589~5593(7절) — C2 | `git show --stat`에 문서만 |
| 8 | `main` ff(6절) | `C:\godot\bravi`의 `git log -1`이 C2 · push 안 함 |
| 9 | 끝 물음(8절) | 선택창으로 물음 · 답은 5594~ |

## 위험

- 묶음 확인이 메모리로 꺼짐(R13m-3 · R14a-3): `BRAVI_TURN_SLOTS=1` · `-UiJobs 1`, 요약 없이 끝나면 같은 명령. 걷기 줄이 캐시 바퀴 로그에 없을 수 있다 — 걸음이 실제로 돈 바퀴의 로그에서 읽는다.
- 쪽 · 줄은 창에서 맞춰 보지 않았다(옛 셈과 같은 한계) — 판 R15의 "어긋나면 의뢰인 · 상대 이름으로 찾는다"를 남긴다. 판의 답 전에 새 파일이 `data/trials` · `data/commissions`에 더해지면 다시 센다(R14e가 새 판을 지으면 그 계획이 판 R15 · R16 자리를 다시 셈).
- 뼈대 나무가 그 사이 `main`을 받으면 블록의 "합칠 때" 줄이 이미 된 일일 수 있다 — 작업 0에서 `git -C C:\godot\bravi-story120d log -1 --oneline`만 보고, 받았으면 블록 머리에 한 줄.

## 사용자 결정 필요

- 8절 끝 물음 하나(선택창). 그 밖에 새로 정할 것은 없다 — 판 R15 · R16 · R18 · R19는 열린 채, R14e의 자리는 로드맵 4절이 정했다.
