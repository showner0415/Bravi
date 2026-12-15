# 계획 R11r3 — 1막 뒤쪽에 난이도의 길을 얹기

- 계획 번호: R11r3(넷째 묶음의 덧계획 — R11r2 뒤 · R11c 앞. 범위 한 줄은 `docs/plans/R11r2-difficulty-path.md` 끝 "R11r3의 범위" (나), 로드맵 `docs/plans/R11-fourth-bundle-roadmap.md` 53행(R11c의 풀) · 195행(E7) · 258행(R11c 줄))
- 버전: **v1.1** (2026-12-15)
- 고침 v1.1(메인, 검토 1회차 tech T1): 카운터 장이 보통 check에서 안 찍히던 것 — C2에 UI 장 둘(`counter-phys-bell` · `counter-dice-bell`)과 `impact.psd1` Ui 목록 · 장 수를 더하고 확인 ③의 기대를 그 두 장으로 바꿈(`counter-taddeo`는 `client_shots.gd`의 장이라 check의 UI 장이 아니다). 작업 0-1의 안쪽 `git`에 `-C`. design 비차단: D4의 `customs_dice` 문장은 "종이 울리기 전에 끝내"가 한눈에 보이게("대오"를 쓰지 않는다).
- 검토: 1회차 design APPROVE · tech REVISE(T1) → v1.1 2회차 tech APPROVE(design 이전 승인 유지).
- **작업 0의 결과(메인, 2026-12-15)**: 0-2 — `story-113`의 `marketday_4`가 08의 시간 창 판이라 합치면 08이 셋(T559 ⑥) → **`customs_dice` 대신 `physician_3`(74일차 · 05 아고스티노 · 화면 단 6 · 첫 피)**. 05는 `dojo_3` 하나뿐이라 둘이 된다. 아래에서 `customs_dice` · `r11r3lendice` · `counter-dice-bell` · 단 6 · 72일차로 적힌 자리는 `physician_3` · `r11r3lenphys3` · `counter-phys3-bell` · 단 6 · 74일차로 읽는다(T574 표의 `posture`는 [7, 3] 그대로). 0-1 — `story-113`이 `physician_1`의 사연 첫 문단에 한 문장(27자)을, `physician_3`의 `success_line` · `fail_line` · `partial_line`을 고쳤다: `physician_1`의 사연은 253자 안으로 잡고, `physician_3`의 `partial_line`은 합칠 때 두 글을 잇는다(스토리 알림에 적음).
- 개발 단계: CLAUDE.md 9장 단계 밖 갈래(규칙 갈래 R — 진행 중 ②). 어느 단계로도 넘어가지 않는다.
- 작업 나무: `C:/godot/bravi-r02b`, 가지 `R11r2-difficulty-path`(끝 `59fd13e`). 경로는 모두 이 폴더 기준이다. `C:/godot/bravi`는 읽지도 고치지도 않는다. 스토리 가지 `story-113`은 작업 0에서 `git` 명령으로 읽기만 한다.
- 검토: **design · tech 둘 다**(조건 · 값 · 사연 · 일정의 판 + 시험 · 봇 걸음).
- 번호 자리: 결정 5346~, 테스트 T574(남는 T575~T600은 쓰지 않음).

## 근거

- **사용자 결정**(뒤집지 않는다): 5345(U1의 답 "나" — 61~98일차의 판 둘~셋에 종 전에 · 대련 + 종을 띠 2 값으로 새로, 41 · 44일차 종은 그대로 5295) · 5340(띠 2 = 61~150일차: 종 전에 · 대련 + 종 q ≤ 0.95, 바닥 0.70, 대련의 몫 G = `topples_needed` × `opponent_posture_max` ≥ 12, L 30~130 · 종 30~120) · 5296 ③(대련은 **자세 수를 늘려** 어렵게, 늘린 만큼 종도 얼마쯤 늦게) · 5297(사연 글만으로 조건을 전부 — T572) · 5329(사연에 숫자 · 종의 초를 쓰지 않는다) · 5299(덤 늘리기는 R11c).
- **띠와 시험**: `docs/rules/commissions.md` 51행 "난이도의 길" — 잣대 q = 종 / L, L = 그날 화면 단의 봇 평균 판 길이(`-Early 0.2`, 60판), 표 `PATH_LEN`(`tests/difficulty_path_tests.gd` 8~17행, 꼴 `[L, 화면 단, 걸음]`, 단 = `tier_for_day(첫날) + 1`). T573의 첫날은 날 목록(`data/day_schedule.tres` `days`, 번호는 칸의 차례)과 장 밖 이야기의 `from_day`이고, **한 판이 두 띠에 서면 실패**한다(5342) — 그래서 꼬리(`tl_*` · `tb_*`)에 든 판은 고를 수 없다(1~518일차에 되풀이).
- **시간 창의 관례**: 빨리(BEFORE) `miss_penalty` 30(T523 ② · T560 ① — 늦으면 70점, 전액 기준 80 아래), 사연 둘째 문단에 "종" · "전에"(T517 ③ · T560 ②), 결정 5054 · 5283(종은 봇 L로 정한다). 첫 피 + 빨리는 시험 `r08c_before_feast`가 이미 쓴 짝이고, 대련 + 빨리는 짝 표 ○(`tests/meter_mod_tests.gd` `PAIRS` SPAR — `dojo_1`이 진짜 판).
- **지킴 표**: T523 ①(`tests/overlay_tests.gd` 66~67행) — `modifiers`가 있는 판은 `R08E_FILES`(부위 판만) · `R09F_FILES` · `R10C_FILES` · `R10C2_FILES` · `R11B_FILES` 중 하나에 있어야 한다. T559 ⑥(`tests/pool_mod_tests.gd` 154~178행) — 나무 전체에서 같은 상대 · 같은 덧조건 종류(금지 · 시간 창 · 밀착)는 판 둘까지. T561 ⑥(`tests/extra_order_tests.gd` 835행) — 덤 판은 `modifiers`가 비어야 한다(→ 이 계획이 덧조건을 얹은 판에 R11c는 덤을 못 얹는다). T526은 차례 · 끌어내기 판만 보므로 이 계획에 안 걸린다.
- **이 나무의 시간 창 판과 상대**(T559 ⑥의 자리): 02 브루노 — `fathers_sword_1` · `guild_hat`(찼음), 11 로산나 — `carnival_2` · `veteran_2`(찼음), 03 `dojo_1`, 05 `dojo_3`, 01 `raffaele_pond`, 08 `veteran_3`. 12 페루초 · 14 우고는 0.
- **상대의 단**(`data/opponents/*.tres` `from_day`): 12 페루초 41 · 44 · 47 · 50 → 64일차 화면 단 5. 08 코르넬리아 11 · 15 · 17 · 19 · 21 → 72일차 화면 단 6. (T573이 어긋나면 잡는다.)

### 61~98일차의 판과 가름

날 목록에서 61~98일차의 날 파일 칸은 61 · 62 · 63 · 64 · 66 · 67 · 69 · 72 · 73 · 74 · 78 · 87 · 90뿐이고 나머지는 꼬리다. 날마다 첫 칸이 한 번뿐인 판이고 그 뒤는 되풀이 풀이다(되풀이 풀은 1~98일차에 두루 서서 두 띠 — 못 고른다).

**"규칙 갈래 판"의 뜻(이 계획)**: 61~150일차 안에서만 서고(날 파일 하나 + 장 밖 이야기 `from_day` ≥ 61, 꼬리 · 되풀이에 없음), T572 면제 목록 `STORY_PENDING` 밖이고, 스토리 가지가 고치지 않는 판(작업 0-1로 확인 — R11r이 사연을 고친 스무 판 가운데 `lace_4` · `relic_4`가 story-113과 겹친 꼴을 피한다). 규칙 갈래가 1막 스토리 판의 값을 바꾼 전례는 R10c(`fathers_sword_1` · `dojo_1` · `veteran_3`)다.

## 판 고름 — R11r3과 R11c를 함께

| 날 | 판 | 상대 | 본 조건 | R11r3 | R11c에 남김 | 까닭 |
|---|---|---|---|---|---|---|
| 62 | `chains/relic_1` | 14 우고 | 첫 피 | — | 띠 2 덤 후보 | 우고의 첫 얼굴 판 — 처음 보는 상대에 서두르기를 얹으면 관찰보다 반응이 된다(원칙 4). 덤은 맡지 않을 수 있으니 R11c가 정한다 |
| 63 | `variants/draper_awning` | 11 로산나 | 다리 | — | 띠 2 덤 후보 | 11에 시간 창 판이 이미 둘(T559 ⑥). 같은 상대 · 같은 다리 + 종 판(`veteran_2`)과도 겹친다 — 덤이면 시간 창 말고 다른 종류로 |
| 64 | `chains/physician_1` | 12 페루초 | 대련 | **대련 + 종 전에** | — | 1막 뒤쪽의 유일한 한 번뿐인 대련 판. 15일차 `dojo_1`(G 9 · q 1.04)의 같은 종류가 자세 칸과 종으로 어려워진다(5296 ③) |
| 72 | `variants/customs_dice` | 08 코르넬리아 | 첫 피 | **종 전에** | — | 08의 시간 창은 47일차 `veteran_3`(종 뒤) 하나라 자리가 있다. 같은 상대가 이번엔 서두르게 한다(5298 "상대에 따라 다르게"의 반대쪽 — 같은 상대, 다른 시간). 64일차와 여드레 떨어져 같은 손이 잇달지 않는다 |
| 73 | `chains/relic_3` | 11 | 관중 앞에서 | — | — | 짝 표의 FLOURISH 줄이 비었다(덧조건 · 덤 다 안 됨) |
| 74 | `chains/physician_3` | 05 아고스티노 | 첫 피 | — | 띠 2 덤 후보 | 72일차와 이틀 사이 같은 "첫 피 + 서두르기"를 피한다(5298). 작업 0-2에서 08이 막히면 `customs_dice` 대신 이 판(05는 `dojo_3` 하나라 자리 있음) |
| 87 | `variants/draper_belt` | 01 | 몸통 + 찌르기 금지 | — | — | 덧조건이 이미 있다(R09F_FILES — 둘째 덧조건은 5172 꼴만, T561 ⑥으로 덤도 안 됨) |
| 61 · 66 · 67 · 69 · 78 · 90 | `wedding_2` · `wedding_3` · `relic_2` · `physician_2` · `relic_4` · `dance_hall` | — | — | — | — | `STORY_PENDING`이거나 story-113이 고친 판 — 스토리 갈래의 글 |
| 87 · 90 | `usurer_exam` · `draper_gown` · `*_pre_*` 사본 | — | — | — | (되풀이 판 — S2 다의 몫) | 꼬리에도 서서 두 띠 이상(T573 실패) |

**R11c planner에게 넘길 "남긴 판"**: 원래 풀 `rival_milliner`(5) · `lace_3`(50) · `bet_hand`(꼬리 · 14) — 셋 다 이 계획이 안 건드린다. `lace_1`은 R11b로 밀착 덧조건이 섰으니 T561 ⑥에 걸린다(덤을 얹으려면 R11c가 ⑥을 다룬다). 띠 2 덤(덤의 틀 표 둘째 줄)을 1막 안에서 보이려면 후보는 `relic_1`(62) · `draper_awning`(63) · `physician_3`(74) — 이 계획의 두 판(`physician_1` · `customs_dice`)은 덧조건이 서서 덤 불가. 같은 날 앞 셋에 덧조건 판과 덤 판이 함께 서는지는 R11c 작업 0이 센다(64 · 72일차의 앞 셋).

## 목표와 범위

- 64일차 `physician_1`(대련 + 종 전에, G 12)과 72일차 `customs_dice`(첫 피 + 종 전에)가 띠 2 값으로 서고, T573이 두 판을 띠 2로 잰다 — 1막 안에서 같은 종류의 판이 15 · 17 · 41일차(q 1.01~1.04)보다 빡빡해진다(q ≤ 0.95).
- 두 판의 사연이 종을 말한다(T572 · T517 ③), 정산 한마디가 늦음을 덮는다.
- 범위 밖: 41 · 44일차 종(5295), 덤(R11c), 2막 판 넷(BACKLOG R11r2-1 — 스토리 갈래), 상수 · `scripts/` (0줄이 목표 — 코드가 필요해지면 멈추고 보고).

## 설계 결정

- **D1 판 둘**(5345의 "둘~셋" 가운데 둘): 위 표. 셋째(`physician_3`)는 72일차와 같은 손이 이틀 사이라 빼고 R11c 후보로 남긴다. 되돌리기 쉬움(판 하나 더하기).
- **D2 `physician_1`의 손잡이 = 자세 칸**(임시): `opponent_posture_max` 3 → 4, `opponent_recover_posture` 2 → 3. `topples_needed` 3 · `partial_scores` · `wound_score`는 그대로. G = 3 × 4 = 12(띠 2 문). 무너뜨리는 스침이 3+2+2 = 7번 → 4+3+3 = 10번. 까닭: 5296 ③의 말("자세 수를 늘려")에 가장 가깝고, 사연 · 한마디의 "세 번"을 안 고친다(T572 수 묶음 · 정산 한마디 그대로), 4번 무너뜨림은 나무에 전례가 없어 `partial_scores` 값까지 새로 정해야 한다. 되돌리기 쉬움(두 값). 갈음(무너뜨릴 수 3 → 4)은 판 R15에서 "자세 칸이 느껴졌나"의 답이 아니오일 때.
- **D3 종 = 5초 단위 내림(0.95 × L)**: `bell = 5 × floor(0.95 × L / 5)`. 이 값이 30 이상이고 0.70 × L 이상이어야 한다(바닥) — 아니면 멈춤. L은 작업 2에서 잰다(값은 잰 뒤에 정한다). 감점 30(빨리의 관례). 대련 판의 종은 늘린 자세 칸으로 잰 L에서 나오므로 5296 ③의 "늘린 만큼 종도 늦게"가 저절로 든다.
- **D4 사연**: 첫 문단(버릇 귀띔)은 글자 그대로. 둘째 문단 끝에 종 한 문장(숫자 · 초 없음, "종이 울리기 전에" 꼴 — T572 `BEFORE_WORDS` · T517 ③ "종" · "전에"). 둘째 문단 ≤ 110자(R10c-7 · T601), 전체 ≤ 280자 · 문단 둘(T117). 시작 글(design 검토 · 구현자가 길이를 재며 다듬는다):
  - `physician_1` 둘째 문단 뒤에: "다만 원로가 저녁 종이 울리기 전에 회관 문을 잠그니, 그 전에 끝내시오." (어림 둘째 문단 ≈ 100자 · 전체 ≈ 255자)
  - `customs_dice` 둘째 문단 뒤에: "성문 종이 울리기 전에 끝내 주시오, 순례객이 빠지면 판이 깨지오." (v1.1 — 둘째 문단 110자 · 전체 280자 안에서 구현자가 재며 맞춘다. 어림 둘째 문단 ≈ 92자 · 전체 ≈ 240자)
- **D5 정산 한마디**: `partial_line`이 늦음을 덮게(전례 `dojo_1` "세 번이 모자랐거나 종이 먼저 울렸다"). 시작 글 — `physician_1` "세 번이 안 됐거나 종이 먼저 울렸소. 모자란 만큼 덜겠소." · `customs_dice` "얼굴에서 피를 봤거나 종을 넘겼다더군. 셈이 깔끔하지 않소. 깎겠소." 길이 ≤ `ClientLines.SETTLE_MAX`. `success_line` · `fail_line` · `decline_line`은 그대로.
- **D6 지킴 표 = 새 시험 T574**(`tests/difficulty_path_tests.gd` 안, 새 파일 없음): 표 `R11R3_FILES`가 두 판을 못 박고 T523 ①이 이 표를 받아들인다(R10C2_FILES에 넣지 않는다 — 그 표는 R10c ㄴ의 판이고 T560 ①이 "덤 없음 · R10d와 안 겹침"을 그 계획의 뜻으로 본다).

## 작업 목록

### 작업 0 — 겹침 확인(읽기만, 고침 0)

| # | 할 일 | 완료 확인 |
|---|---|---|
| 0-1 | `git -C C:/godot/bravi-r02b diff --stat $(git -C C:/godot/bravi-r02b merge-base R11r2-difficulty-path story-113) story-113 -- data/commissions/chains/physician_1.tres data/commissions/variants/customs_dice.tres data/tales/physician_1.tres data/tales/customs_dice.tres` | 빈 출력이면 진행. 고친 줄이 있으면 그 칸(`dialogue` · `partial_line` 등)을 보고서에 적고, 사연 칸이면 멈추고 메인에게(합칠 때 글이 부딪친다) |
| 0-2 | `git -C C:/godot/bravi-r02b grep -l timed_condition story-113 -- data/commissions` → 나온 판마다 `git show story-113:<경로>`의 `opponents/opponent_NN` 줄 | 08에 시간 창 판이 이 나무 밖으로 하나라도 있으면(합치면 08이 셋 — T559 ⑥) `customs_dice` 대신 `physician_3`(05 — 같은 셈으로 05도 본다), 그것도 막히면 `relic_1`(14). 12에 둘 이상이면 멈추고 메인에게. 결과 줄을 보고서에 |
| 0-3 | Grep: 두 판의 첫 문단 · 바꿀 `partial_line`의 글이 `docs/story/characters.md` · `tests/`에 인용되는지, `physician_1`의 `opponent_posture_max`를 못 박은 시험이 있는지(`Grep "physician_1" tests/` · `Grep "opponent_posture_max" tests/`) | 인용이 있으면 그 글을 남긴다(첫 문단은 어차피 그대로). 자세 칸을 못 박은 시험이 있으면 C1에서 그 줄을 같이 고치고 보고서 3번에 |

### C1 — `physician_1`의 자세 칸 · L 재는 걸음

| 대상 | 고칠 것 | 완료 확인 |
|---|---|---|
| `data/commissions/chains/physician_1.tres` | 23 · 24행 `opponent_posture_max = 4` · `opponent_recover_posture = 3`(D2). 다른 줄 0 | `git diff --stat`이 두 줄 |
| `tests/verify.ps1` | ① `$scripts` 해시(128행 `r11r2len*` 줄 꼴)에 `r11r3lenphys1 = 'run_duel_stats.ps1'; r11r3lendice = 'run_duel_stats.ps1'` ② 535행 뒤에 `$extra['r11r3lenphys1'] = @('-Commission', 'res://data/commissions/chains/physician_1.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '5', '-Finisher', 'off', '-Early', '0.2')`(413행 `phys1`의 손 + 그날 화면 단) · `$extra['r11r3lendice'] = @('-Commission', 'res://data/commissions/variants/customs_dice.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6', '-Early', '0.2')`(첫 피 — 기본 손 `-Counter mid`) ③ 614행 출력 거름 목록에 두 이름(`^(stat|score|modscore),`). 작업 0-2에서 판이 바뀌면 걸음 이름 · 경로 · 단을 그 판으로 | 확인 ①(아래)이 `unknown step` 없이 두 걸음의 `stat,` 줄을 낸다 |

- C1 완료 확인: 확인 ① OK 뒤 커밋. `phys1`(`-Stats` 묶음 · 413행) 줄이 자세 칸 때문에 달라지는 것은 기대다(못 박은 값 없음 — 작업 0-3).

### 작업 2 — L을 재고 종을 정함(고침 0, 값만 적는다)

- 확인 ②로 두 걸음을 돌려 `stat,` 줄의 평균 판 길이 L과 100점 판 수를 적는다.
- 종 = D3의 셈. 멈춤 줄(메인에게 보고, 값 · 상수 0줄): ⓐ L이 30~130 밖 ⓑ 종 < 30 또는 종 < 0.70 × L ⓒ 100점 판 < 30/60(그 손이 상대를 못 읽는다 — `customs_dice`는 `-Counter arm`으로 한 번만 다시 재고, 그래도 밖이면 멈춤).

### C2 — 덧조건 · 사연 · 시험

| 대상 | 고칠 것 | 완료 확인 |
|---|---|---|
| `physician_1.tres` · `customs_dice.tres` | `dojo_1.tres` 꼴(9행 · 18~22행 · 35행): `[ext_resource type="Script" path="res://scripts/commission/timed_condition.gd" id="7_timed"]`, `[sub_resource id="modifier_x"]`(`kind = 0` · `bell_sec = <작업 2의 종>` · `miss_penalty = 30`), `modifiers = Array[ExtResource("2_condition")]([SubResource("modifier_x")])`, `load_steps` 8 → 10. 둘째 문단 끝에 D4 문장, `partial_line`을 D5로 | Godot가 두 파일을 로드(확인 ③의 테스트가 PASS) |
| `tests/difficulty_path_tests.gd` | ① `PATH_LEN`에 `"physician_1": [L, 5, "r11r3lenphys1"]` · `"customs_dice": [L, 6, "r11r3lendice"]`(L은 작업 2, 소수 한 자리) ② 새 시험 **T574** `R11R3_FILES`(아래) | T573 PASS · INFO 열 줄(두 판 "띠 2") · T574 PASS |
| `tests/overlay_tests.gd` | 67행 T523 ①의 받아들이는 표에 `DifficultyPath.R11R3_FILES.has(stem)`(파일 머리에 `preload("res://tests/difficulty_path_tests.gd")`) | T523 PASS |
| `tests/score_script_tests.gd` | 늦음 줄 둘: `physician_1` "늦음" `[_stagger(종-20), _stagger(종-10), _stagger(종+15)]` · `win, 70, 70, true, 종+16`, `customs_dice` "늦음" `[_attack(6.0, AR.GRAZE, PART.TORSO), _attack(종+15, AR.HIT, PART.TORSO)]` · `win, 70, 70, true, 종+15`(dojo_1 · guild_hat 줄 꼴). 기존 `physician_1` "해냄"(168행) · 155행 묶음의 `customs_dice` 두 줄은 그대로 100 · 40이 기대 — `_row`의 끝 시각 기본값이 종 안인지 읽고, 아니면 해냄 줄에 끝 시각 인자를 단다. `ROW_COUNT` 176 → 178 | T490 PASS · 줄 178 |
| `tests/story_words_tests.gd` | 고칠 것 없음이 기대(두 판은 `STORY_PENDING` 밖이고 D4가 `BEFORE_WORDS`를 담는다) | T572 PASS · INFO의 B 판 수가 그대로 |
| `tests/impact.psd1` | 고칠 것 없음이 기대(T574는 R11r2가 이미 등록한 파일 안 — 5342). 확인 ③ 전에 `check.ps1 -Turn r11r3 -DryRun`이 두 `.tres` 변경으로 `difficulty_path_tests` · `overlay_tests` · `score_script_tests` · `story_words_tests` · `pool_mod_tests` · `meter_mod_tests`를 고르는지 본다 | 안 고르면 그 규칙에 한 줄 더하고 보고서 3번 |
| `tests/ui_shots.gd` · `tests/run_ui_shots.ps1` · `tests/impact.psd1` (v1.1 — T1) | UI 장 둘을 `_counter_lace_seq` 꼴(`_counter_sequel(<경로 상수>, <날>, [], "<머리 글>")`, 1229행 · 등록 185행)로 더한다: `counter-phys-bell`(`physician_1`, 64일차) · `counter-dice-bell`(`customs_dice`, 72일차). `run_ui_shots.ps1` 91행 `$count` 162 → 164(장 수를 적은 다른 자리는 Grep `162`로 찾아 함께). `impact.psd1` 38행 `commissions` 규칙의 `Ui` 목록에 두 이름 | `check.ps1 -Turn r11r3 -DryRun`의 고른 UI 장에 두 이름이 뜬다 · 표 검사 종료 2가 아님 |

**T574 `R11R3_FILES`**(줄기 → 값; 판이 작업 0-2로 바뀌면 그 판으로):

```
const R11R3_FILES := {
	"physician_1": {"cond": "SPAR", "keep": {"topples_needed": 3, "wound_score": 0}, "posture": [4, 3], "bell": <종>},
	"customs_dice": {"cond": "FIRST_BLOOD", "keep": {}, "posture": [7, 3], "bell": <종>},
}
```

T574가 보는 것: ① 본 조건 하나(그 클래스 · `keep` 값) · 덧조건 하나 = `TimedCondition` 빨리 · 종 = 표 · 감점 30 · `extra_order == null` · `partner == null` ② 자세 칸 두 값 = 표 ③ 사연 ≤ 280자 · 문단 둘 · 숫자 없음 · 첫 문단 = 상수(지금 글 그대로 — `LACE1_FIRST` 꼴) · 둘째 문단에 "종" · "전에" · 둘째 문단 ≤ 110자 ④ `partial_line`에 "종" · 한마디 넷 ≤ `ClientLines.SETTLE_MAX` ⑤ 카드 조건 줄 ≤ `SelectScript.COND_LINES` ⑥ `PATH_LEN`에 줄이 있고 첫날의 띠가 2. 반증 하나: 메모리 사본의 둘째 문단에서 종 문장을 지우면 ③이 잡는다.

- C2 완료 확인: 확인 ③ OK 뒤 커밋.

### C3 — 문서

| 대상 | 고칠 것 |
|---|---|
| `docs/DECISIONS.md` | 5346(판 고름과 "규칙 갈래 판"의 뜻 · R11c에 남긴 판) · 5347(D2 자세 칸) · 5348(잰 L · 종 · q) · 5349(T574) · 5350(확인) — 차례로 |
| `docs/rules/commissions.md` | 51행 "난이도의 길" 끝에 한 문장: 1막 띠 2 판 둘(64 `physician_1` 대련 + 종 · G 12, 72 `customs_dice` 첫 피 + 종 — 결정 5345 · 5346) |
| `docs/BACKLOG.md` | R11r2-U1 · 그 답 줄에 "→ R11r3(5346~)", 새 R11r3-1(판 R15 물음: 64 · 72일차가 15 · 17 · 41일차보다 빡빡하게 느껴졌나, 자세 칸 4가 보였나 — D2 갈음) · R11r3-2(R11c에 남긴 판 — 위 표) |
| `docs/PROGRESS.md` 끝 · `docs/reports/R11r3-act1-late-path.md` · `docs/HANDOFF.md`(규칙 갈래 문단 · 스토리 갈래 알림 블록 — 아래 절) · CLAUDE.md 9장 ② 한 줄(R11r3 끝) | 관례대로 |

- C3 완료 확인: 문서 커밋 뒤 `check.ps1 -Turn r11r3 -Budget 450`이 `godot runs 0`.

## 확인

명령은 모두 `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-r02b\tests\check.ps1 -Turn r11r3 -Budget 450 …`을 **전경**으로, `PARTIAL`이면 같은 명령을 다시.

| # | 때 | 덧인자 | 기대 요약 |
|---|---|---|---|
| ① | C1 고친 뒤 | (없음) | `CHECK: OK` · tests 전부 PASS · 걷기 골든 same · UI same(자세 칸은 카운터에 안 찍힌다 — 다르면 장 이름을 보고) |
| ② | ① 뒤 | `-Bots r11r3lenphys1,r11r3lendice` | 두 걸음이 `unknown step` 없이 `stat,` 줄 · 평균 L 30~130 · 100점 판 ≥ 30/60 — 작업 2의 멈춤 줄 |
| ③ | C2 고친 뒤 | (없음) | `CHECK: OK` · T573 PASS(INFO 열 줄, 두 판 띠 2 · q ≤ 0.95) · T574 PASS · T490 178줄 · T523 · T559 · T553 · T554 · T572 PASS · 걷기 골든 same(걷기의 가짜 기록은 덧조건 감점 0 — T525) · UI는 새 장 둘 `counter-phys-bell` · `counter-dice-bell`만 새로 찍히고(바탕 없음) 나머지 same이 기대(UI 164) — 메인이 `-Shots <폴더>`로 그 두 장을 PNG로 받아 새 `sonnet` 하위 에이전트에게 눈 판정(말풍선 · 조건 글이 넘치지 않는가 — R10d의 `washer_ledger` 넘침 사례). 넘치면 사연 문장을 줄이고 ③을 다시 |
| ④ | ③ 뒤 | `-Bots r11r3lenphys1,r11r3lendice` | `stat,` 줄이 ②와 같다(봇은 종을 모른다) · `modscore,` 줄로 종을 넘긴 판의 몫을 적는다 — 지킨 몫(100점 판 가운데 감점 없는 판)을 보고서에 INFO로. 25% 밑이면 멈추고 메인에게(사람이 서둘러도 반응 싸움이 된다 — 원칙 4) |
| ⑤ | C3 커밋 뒤(묶음의 끝) | `-Full -Long` | `CHECK: OK` · storylong 골든 same · 통계 층이 `physician_1`의 줄을 다르게 내면 그 까닭(D2)을 보고서에 |

- 원칙 1: 두 판 모두 종 전에라 판 길이는 시간 제한 150초 안(종 뒤 판이 없어 "종 + L ≤ 135"는 해당 없음). 원칙 2: 늦으면 70점(보수 깎임) — 지면 0이 아니라 충족도.
- 손맛 · 창: 없음. 64 · 72일차가 빡빡하게 느껴졌는지는 판 R15(BACKLOG R11r3-1).

## 위험

- **R1 L이 짧아 종이 바닥 밑**: 첫 피 판은 L이 짧을 수 있다(0.95 × L의 5초 내림이 30 밑이면 L < 약 36초). 작업 2 멈춤 ⓑ — 메인이 다른 판(`physician_3`)이나 반올림 규칙을 정한다.
- **R2 자세 칸 4가 판정 · 화면에 처음**: 대련 판의 자세 칸은 모두 3이었다(첫 피 판에는 7도 있다). 게이지 · 자세 칸 줄의 자리(T554)가 넘치면 확인 ③에서 잡힌다 — 그때는 D2를 무너뜨릴 수 쪽으로 갈지 메인에게.
- **R3 합칠 때 T559 ⑥**: 스토리 가지의 2막 시간 창 판이 08 · 12를 쓰면 합친 나무에서 셋이 된다 — 작업 0-2가 먼저 보고 알림에 적는다.
- **R4 이야기 판의 첫날**: 두 판은 이야기(`data/tales/*.tres`, `until_day = 0`)라 못 만나면 다시 선다 — 151일차 뒤에 다시 서도 T573은 `from_day`만 본다(BACKLOG R11r2-4와 같은 몫, 지금 판이 띠 3에서 서는 일은 손님이 계속 안 받을 때뿐).

## 스토리 갈래에 알릴 것(보고 · HANDOFF 알림 블록)

- 고친 의뢰 둘: `data/commissions/chains/physician_1.tres`(자세 칸 4 · 3, 덧조건 블록 · `ext_resource` 한 줄 · `load_steps`, 둘째 문단 끝 한 문장, `partial_line`) · `data/commissions/variants/customs_dice.tres`(덧조건 블록 · `ext_resource` · `load_steps`, 둘째 문단 끝 한 문장, `partial_line`). 첫 문단 · 성공 · 실패 · 거절 한마디 · 플래그 0줄. 작업 0-2로 판이 바뀌면 그 판.
- 시험: `tests/difficulty_path_tests.gd`(`PATH_LEN` 두 줄 + T574 `R11R3_FILES`), `tests/overlay_tests.gd`(T523 ① 한 줄 + preload), `tests/score_script_tests.gd`(늦음 두 줄, `ROW_COUNT` 178), `tests/verify.ps1`(걸음 `r11r3lenphys1` · `r11r3lendice` 세 자리).
- T559 ⑥: 이제 08 코르넬리아(`veteran_3` · `customs_dice`)와 12 페루초(`physician_1`)에 시간 창 판이 있다 — 08에는 더 못 얹는다.
- 이 두 판에는 덤(R11c)을 못 얹는다(T561 ⑥).
- `scripts/` · 상대 · 일정 · 골든 0줄.
