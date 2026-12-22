# 계획 G06c: 쳐내진 팔 넓히기 ㄴ — 코르넬리아 · 바스티아노 · 로산나 · 페루초 · 마르치아, 날밑 자를 먼저

- 계획 번호 **G06c** · 버전 **v1.2** (2026-12-22)
- v1.2 고침(메인, 2회차 검토 design APPROVE · tech REVISE T1 신규 — 사용자 2026-12-22 선택창 "고치고 tech 한 번 더"로 3회차를 받음): T1 → 8389 찍기 장면에 `covered_at = brain.state_start` 줄 · `match`의 `parry_cover` 갈래 · `tip_col`을 재는 길. 비차단 → 8389 "걸리면"의 되돌림은 `git checkout HEAD --`로.
- v1.1 고침(메인, 1회차 검토 design REVISE D1 · tech APPROVE): D1 → 새 결정 8389(송곳 가림을 쓰는 08 · 12에 가림 표지와 겹친 장 하나씩 · 눈 판정 물음 ⑦ · 걸리면 칸을 비우고 판에서 물음) + 8387 찍기 M 38 → 40 · 작업 1 · 3 · 6 · 7 · 판 G06c-5 · W8. 비차단 둘: tech — 8384 화소 대응을 반올림에서 `floor`로, design — 8373 ⓒ를 뺀 까닭을 판 맨 위에 한 구절(8388).
- 갈래: 곁 갈래 G(그림). 4단계 "컷아웃 애니메이션"의 다듬기 — 단계를 넘지 않고, `scripts/` · 판정 · 일정 · 사연 · 골든 0줄.
- 작업 폴더 `C:\godot\bravi-arttools` · 가지 `art-G06c`(머리 0598378e = `art-G06b` 끝). 결정 번호 8383부터, 확인 차례 이름 `artG06c`. 모든 경로는 이 나무 기준.

## 근거

- **사용자 지시(2026-12-22 선택창 "G06c 쳐내진 팔")**: 기본은 있는 그림의 칼만 돌리는 합성(생성 0장), 날밑이 주먹에 가리는 상대만 새로 생성, G06b의 다섯은 넣은 그대로 둔다. 이 선택으로 판 G06b의 물음 G06b-3(G06c를 바로 할지)은 "바로"로 닫힌다.
- **물려받는 틀**(계획 `docs/plans/G06b-knocked-arm-rollout.md` v2 · 보고서 `docs/reports/G06b-knocked-arm-rollout.md`, 다시 쓰지 않는다): 합성 꼴과 도구 8371, θ 30 · Sign +1 8372(**교정은 끝났다 — 다시 하지 않는다**), 원칙 4의 견줌 8373(실행한 꼴 그대로 — 그 상대의 `*-hold` · `-engage` 장 전부, `set-NN.txt` · 각도 차 칸은 만들지 않는다), 블라인드 눈 판정 8374, 생성 갈래 8375 · 8380(프롬프트는 "손목을 세게 꺾고 60도" — `docs/style/prompts/G06b-lorenzo-arm2.txt`, BACKLOG G06b-5), 데이터 꼴 8376, 테스트 · 찍기 8377, 판 · 기록 · 뼈대 알림 8378, 주먹 거리 자 8379(합성 `fist=shared`는 한도 없음, 생성 `fist=own`은 0.3), 생성 팔 자르기의 덧칸 `FistLine` · `SleeveCut` 8381, T860 칼 층 단위 줄 8382.
- **G06b에서 미룬 것**: G06b-3(자루 끝 지움이 날밑의 어깨 쪽 끝을 쐐기로 깎음), G06b-4(주먹이 넓은 상대는 합성에서 날밑이 가려짐 — 합성 전에 잰다).
- **이 다섯의 사실**(이 나무에서 읽음, 고치지 않는다):

| 상대 | armUp 칼 PNG(테스트 크기) · `joint` · `tip` | 주먹 PNG · `joint` | 단위(층 셋 같음) | 비고 |
|---|---|---|---|---|
| 08 코르넬리아 | 158×557 · (78, 913) · (72.5, 2.5) | **116×78** · (56, 356) | 0.355 | 주먹이 열 가운데 가장 작다(G06b-3을 볼 첫 자리). T185 `OTHER_ART_SHA`에 있음. 찍기 K5 · K6(K 묶음 — 이 계획과 무관) |
| 10 바스티아노 | 153×551 · (76.5, 919.9) · (78.5, 2.5) | 133×109 · (66.5, 368.9) | 0.38 | 자루 끝 원반이 소매 조각에(`cutarms-bastiano.psd1` 3행) |
| 11 로산나 | 161×556 · (78.5, 915) · (81.5, 2.5) | 145×100 · (70.5, 359) | 0.3 | 주먹은 크림색 장갑(`cutarms-rosanna.psd1`의 `Glove` 칸 — G01에서 옛 `cutarms-glove`를 합침, 결정 7302). 자루 끝 고리(y 683~717)와 팔뚝 장갑이 소매 조각에 |
| 12 페루초 | 157×554 · (78, 907.8) · (76.5, 2.5) | 137×95 · (68, 353.8) | 0.32 | 맨 주먹, 자루 끝 고리가 소매 조각에 |
| 13 마르치아 | 163×557 · (82, 918.2) · (78.5, 9.5) | 144×94 · (74, 361.2) | 0.295 | 맨살, 자루 끝이 소매 조각에 |

  - 다섯 모두 `rotation_deg = 180.0`, 층 셋 `layer_up_sword`(part −1 · `tip`) / `layer_up`(3) / `layer_up_fist`(4 · `outline`), `load_steps=50`, 마지막 ext id `25_aim_blade` → 새 ext id `26_knocked_sword` · `load_steps` 53(브루노와 같은 꼴). 칼과 주먹의 단위가 같아 `knockarm.ps1`의 단위 검사(135행)를 그대로 지난다.
  - **칼 조각의 꼴**: 다섯 모두(G06b 다섯도) 칼 PNG는 칼끝부터 날밑 아래 띠(`cutarms`의 `Grip`)에서 끝나고, `SwordJoint − FistJoint`의 y가 칼 PNG의 높이와 같다(551~557) — 주먹은 칼 PNG 바로 아래에서 시작하고, 쥔 점 P는 칼 가운데 선의 아래 끝(`knockarm.ps1` 67행의 `tmax`)에 선다. 자루 끝은 칼 조각이 아니라 소매 조각에 있어 돌지 않는다. 그러니 **8371의 자루 끝 지움이 지우는 것은 자루 끝이 아니라 돌아간 날밑의 아래 모서리뿐**이다(G06b-3의 쐐기).
  - 견줌용 G06b 쪽 주먹(테스트 크기): 브루노 132×117 · **로렌초 131×140(합성 FAIL ⑤)** · 아고스티노 137×101 · 베아트리체 140×108 · 굴리엘모 140×107. 주먹 크기만으로는 로렌초가 갈리지 않는다(베아트리체 · 굴리엘모가 더 넓다) — 날밑 쪽을 함께 재야 하는 까닭(8384).
- **테스트에 걸리는 곳**: T860 `tests/hit_art_tests.gd` 15행 `KNOCKED_STEMS`(지금 여섯) · 170 · 179 · 190 · 194행의 글. T185 `tests/ninth_opponent_tests.gd` 262~271행 — 다섯 가운데 **코르넬리아(267행)만** 들어 있다. 열다섯째~열여덟째 상대 테스트의 null 줄은 자노비 · 디아만테 · 람베르토 · 빈첸차의 것이라 0줄, 여덟째 · 열째~열셋째 상대 테스트(T166 · T256 · T415 · T433 · T436)는 이름 붙인 PNG의 크기와 `arm_arts`만 보고 폴더의 파일 수를 세지 않는다(Grep: 그 파일들의 `get_files`는 `data/opponents`만 돈다). 열여섯째 T801 · 열여덟째는 코르넬리아 · 마르치아와 `arm_arts.size()`만 견준다 — 쳐내진 팔은 `arm_arts`에 안 든다(7371). 찍기 묶음 M은 `tests/feel_shots.gd` 7 · 178~183행 · `tests/run_feel_shots.ps1` 10 · 50행(`M = 23`).
- **이 컴퓨터**: 다른 컴퓨터에서 옮겨 왔다. `%TEMP%\bravi-G06b\`(판 · 찍은 장 · 기준 장)와 `docs/style/generated/`가 없다 — 견줌 장은 `%TEMP%\bravi-G06c\` 아래에 새로 찍는다. 생성 원본 시트 `docs/style/basis/<이름>-arms.png` 다섯은 저장소에 있다. `check.ps1`의 믿는 바탕 캐시도 없을 수 있어 **첫 부름이 전부로 넓어질 수 있다**(작업 0에서 깨끗한 나무로 먼저 한 번 돌려 바탕을 세운다).

## 목표와 범위

1. 08 · 10 · 11 · 12 · 13의 **열린 패리 순간**(w ≥ 0.25, 0.225초)에 칼이 쳐내진 팔이 보인다 — 찍기 M에서 다섯 모두 `groups=[armKnocked]`, 0.3초 뒤 장에서 빠짐, 무장 해제가 앞섬, `tip_dx`가 바르톨로(−42.4)와 같은 부호.
2. 다섯 모두 **먼저 합성**(생성 0장). 합성 전에 날밑 자(8384)로 가림을 예고하고, 받고 버리는 것은 블라인드 눈 판정(8374)이 정한다. 눈 판정에 걸린 상대만 생성한다.
3. G06b-3의 쐐기가 이 다섯에서 보이는지 눈으로 확인하고, 보이면 그 상대만 지움을 끈다(8385).
4. 판 G06c 한 장에 **열 명**(G06b 다섯 + G06c 다섯)을 함께 띄워 G06b의 열린 물음을 이어서 묻는다(8388).
5. 게임 코드 0줄. 바뀌는 것: 도구 하나(`knockarm.ps1` — 재기 모드와 덧칸 하나) · 값 파일 하나 · 새 PNG 다섯(+ `.import`) · 그림 데이터 다섯 · 테스트 둘 · 찍기 묶음 M · 문서. 걸음 골든 · UI · 상대 찍기 · 패턴 찍기는 same.

**범위 밖**: G06b 다섯과 바르톨로의 그림(넣은 그대로 — 판에 보이기만), 04 세라피나(대조군)와 14~18(G06d), 맞은 표정, 문턱 0.25 · 길이 0.225초(판 G06-1).

## 설계 결정

### 8383. 다섯은 모두 합성부터, 자는 예고만

- 다섯 모두 θ 30 · Sign +1(8372)로 합성한다. 상대마다 각도를 다시 고르지 않는다(판의 G06c-2가 묻는다).
- 차례: 자(8384)로 가림을 예고 → 메인이 예상 생성 장 수를 사용자에게 알림 → 합성 다섯 → 찍기 → 눈 판정 → 걸린 상대만 지움 끄기(8385) 또는 생성(8386). 가림이 예고된 상대도 합성과 눈 판정을 건너뛰지 않는다(합성은 0장이라 싸고, 눈이 먼저다 — 109b3-2 · 8238의 차례). 예고와 눈이 엇갈리면 눈을 따르고 엇갈림을 판과 보고에 적는다.
- 임시 · 되돌리기 쉬움: 상대의 `arm_knocked` 칸만 지우면 옛 동작(7371).

### 8384. 날밑 자 — `knockarm.ps1 -Measure`, 문턱은 결과를 아는 여섯으로

- **도구**: `knockarm.ps1`에 스위치 `-Measure`를 더한다. 8371과 같은 좌표 · `u` · P · `o` · 돌림을 쓰되 PNG를 쓰지 않고, `knock,` 줄 다음에 한 줄을 더 낸다:
  `guard,<Name>,bw=,guard_rows=,guard_w=,fist_w=,ratio=,guard_px=,guard_hidden=,guard_erased=`
  - 축 자리 s(p) = (P − p)·`u`(칼끝 쪽이 양), 가로 t(p) = (p − P)·`v`(`v` ⟂ `u`), L = |P − `SwordTip`|. 1px 띠마다 원 칼 알파(> 0)의 t 폭.
  - `bw` = s ∈ [0.45L, 0.55L] 띠들의 폭의 가운데값(칼날 너비).
  - **날밑 띠** = s ∈ [0, s_g], s_g = s ≤ 0.25L 안에서 폭 ≥ 1.5 × `bw`인 가장 먼 띠. `guard_rows` = 띠 수(0이면 "못 잼" — 그 상대는 눈만), `guard_w` = 띠 안 최대 폭, `fist_w` = 주먹 알파(8371의 오프셋으로 칼 좌표에 놓은 것)의 t 폭, `ratio` = `fist_w` / `guard_w`.
  - `guard_px` = 날밑 띠 안의 원 칼 화소 가운데 주먹 알파 밖인 것(armUp에서 보이는 날밑). 각 화소의 가운데를 P에 대해 `Sign × Deg` 돌리고 `o`를 더한 값의 `floor`(지움 규칙이 출력 화소 (X, Y)의 가운데 X + 0.5를 쓰는 것과 같은 칸 — 반올림하면 반 화소가 밀린다)가 주먹 알파 안이면 가림, 그 자리가 8371 지움 규칙(①~④)에 지워지면 지움. `guard_hidden` = 가림 / `guard_px`(소수 셋째 자리), `guard_erased` = 지움 화소 수.
  - `-Measure`가 없으면 출력은 옛 도구와 바이트까지 같다(작업 1의 확인).
- **문턱 정하기**: `knockarm-G06b.psd1`의 여섯 줄(`bartolo-cal30` PASS · bruno · agostino · beatrice · guglielmo PASS · **lorenzo FAIL ⑤**)을 같은 자로 잰다.
  - 로렌초의 `guard_hidden`이 다섯 PASS의 최댓값보다 크면 문턱 H = 두 값의 가운데. G06c의 상대가 H 이상이면 "가림 예고".
  - 갈리지 않으면 `ratio`로 같은 방법(로렌초가 PASS 다섯의 최솟값보다 작으면 가운데). 둘 다 갈리지 않으면 자는 이 일에 못 쓴다 — 기록하고 다섯을 눈만으로 가른다(BACKLOG G06b-4를 "자가 못 가름"으로 닫음).
  - 실패 표본이 로렌초 하나라 문턱은 약하다. 그래서 예고로만 쓴다(8383). 결과(여섯의 값 · H · 다섯의 예고)는 `%TEMP%\bravi-G06c\ruler.txt`와 판의 맨 위 줄에, 값과 문턱은 결정 기록에 남겨 G06d가 같은 자를 쓴다.

### 8385. 날밑의 쐐기(G06b-3) — 보이면 그 상대만 지움을 끈다

- 사실(근거의 "칼 조각의 꼴"): 이 꼴의 칼 PNG에는 쥔 점 아래 자루가 없어, 지움 규칙이 깎는 것은 돌아간 날밑의 아래 모서리뿐이다. G06b에서는 주먹 층에 가려 안 보였다. 주먹이 가장 작은 코르넬리아(116×78)에서 처음 보일 수 있다.
- **확인 줄**: 자의 `guard_erased`(지움 화소 수)를 상대마다 판에 적고, 눈 판정 ⑤에 날밑 둘레 3배 자른 장을 따로 주어 "날밑 끝이 깎이거나 잘려 보이는가"를 묻는다(8374의 ⑤에 한 구절을 더함).
- **보이면**: 그 상대의 값 파일 줄에 `Erase = $false`를 더하고(도구가 지움 단계 ①~④를 건너뜀 — 칸이 없으면 옛 동작, `pommel_erased=0`이 그 줄의 표시) 그 상대만 다시 합성 → 찍기 M 세 줄 → 눈 판정(⑤ · ⑥만 다시, 블라인드 그대로). 꺼도 자루 끝이 소맷부리 옆으로 새로 삐져나올 일은 없다(자루 끝은 소매 조각에 있다). 꺼서 돌아간 날밑 모서리가 주먹 옆으로 튀어나와 보이면 ⑤에 걸린 것으로 보고 생성(8386).
- 기본은 G06b처럼 지움을 켠 채다(G06b 넷이 그 꼴로 눈 판정을 지났다). G06b 다섯은 다시 만들지 않는다.
- **버린 길**: 다섯 모두 미리 끔(눈으로 검증된 꼴을 근거 없이 바꿈), 지움 규칙을 날밑만 빼게 다시 설계(자루 끝이 칼 조각에 없는 한 끄는 것과 같다).

### 8386. 생성 갈래 — 눈 판정에 걸린 상대만

- 8375 · 8380 · 8381 그대로, 다른 것만: 프롬프트 `docs/style/prompts/G06c-<이름>-arm<n>.txt`는 `G06b-lorenzo-arm2.txt`를 본으로 상대의 시트 설명만 바꾸고 걸린 줄을 막는 한 줄을 더한다. 입력 `docs/style/basis/<이름>-arms.png`. 호출 `run-codex.ps1 -Plan G06c -G <이름> -Name arm<n> -Images <입력>`(스크립트 30행이 `gpt-6.3-astra` · `model_reasoning_effort=high` · read-only를 붙임 — 먼저 `-DryRun`). 프롬프트는 호출 전에 커밋. **장 수 상한 없음, 호출마다 그 앞에** 메인이 사용자에게 한 줄로 알린다("이번 1장 — <이름> arm<n>, 이 계획에서 쓴 장 n, 모델 `gpt-6.3-astra` · 추론 `high`"), `%TEMP%\bravi-G06c\gen-log.md`에 먼저 적는다. 이 컴퓨터에서 Codex 로그인이 안 되어 있으면 멈추고 보고한다.
- 자르기: 값 파일 `docs/style/tools/cutarms-G06c-<이름>.psd1` = `cutarms-G06b-lorenzo.psd1`의 꼴 + 그 상대 `cutarms-<이름>.psd1`의 피부 · 장갑 칸(로산나는 `Glove = @(222, 255, 215, 255, 198, 255)`를 꼭 옮긴다 — 없으면 크림색 장갑 주먹이 피부 검사에 안 걸려 잘못 잘린다). `FistLine` · `SleeveCut`은 필요할 때만. 같은 사람의 띠 · `rotation_deg` · 데이터 꼴은 로렌초와 같다(층 셋 새 PNG).
- 멈춤 줄은 8375 그대로(같은 상대가 셋째 장까지 원칙 4에 걸리면 칸을 비운 채 닫고 G06d로 — 사용자가 더 돌릴지 고름).

**예상 장 수**(메인이 작업 2 뒤 사용자에게 알리는 값): 기대 **0장**. 자가 가림을 예고한 상대마다 1~2장(로렌초가 2장), 최악 다섯 × 2 = 10장 안팎. 상한은 없다.

### 8387. 테스트와 찍기

- **T860**: `KNOCKED_STEMS`에 `opponent_08` · `opponent_10` · `opponent_11` · `opponent_12` · `opponent_13`(열하나). 170 · 179 · 190 · 194행 글의 "G06b 다섯 + 바르톨로"를 "G06b · G06c 열 + 바르톨로"로. 검사 꼴은 0줄(생성 상대는 8382의 "제 소매 층" 갈래로 이미 선다).
- **T185**: 267행 코르넬리아 해시 한 줄만 새 파일 값으로.
- **찍기 묶음 M**: 180행 목록 뒤에 다섯 쌍(`cornelia` 08 · `bastiano` 10 · `rosanna` 11 · `ferruccio` 12 · `marzia` 13) → M24~M38(상대마다 parry · parry-0.3s · parry-disarm) + 가림과 겹친 장 둘 `M39-cornelia-parry-cover` · `M40-ferruccio-parry-cover`(8389). `run_feel_shots.ps1` 50행 `M = 23` → `40`, 10행 · `feel_shots.gd` 7행 · 178행 주석의 수. 앞 서른여덟의 판정 줄 · INFO 칸은 그대로.
- **바뀌지 않는 것**(기대 — 작업 0의 Grep으로 다시 확인): T861, 여덟째 · 열째~열셋째 · 열다섯째~열여덟째 상대 테스트, `tests/run_tests.gd` · `impact.psd1`(`hit_art_tests`가 들어 있음), `opponent_art_tests.gd`의 MANIFEST 대조는 새 PNG마다 MANIFEST 줄이 있으면 선다.

### 8389. 송곳 가림과 겹치는 빈틈 — 08 코르넬리아 · 12 페루초만 (v1.1, D1)

- **까닭**: 두 상대는 송곳 가림을 쓴다(`opponent_08.tres` · `opponent_12.tres`의 `cover_columns`). 가림 길의 끝 타격을 열린 패리로 받으면 회수 동안 `CoverMarks`가 가린 줄을 실선 · 빗금 · 송곳 꼭지로 그리고(`scripts/duel/cover_marks.gd` 29~33행 — 회수 중은 `covered_dirs`, `live`), 쳐내진 팔이 같은 빈틈의 첫 0.225초에 함께 뜬다. 이 빈틈에서 플레이어가 읽을 것은 비운 줄이다(`docs/rules/duel.md` 67 · 106행). 바깥으로 기운 칼이 세로줄을 가로지르면 그 읽기를 흐릴 수 있다(원칙 4 · 타격감 "읽기를 가리지 않는다"). 8373의 견줌(예비 버팀)과 M의 parry 장면(찌르기나 `attacks[0]`의 회수 — 가림 없음)은 이 겹침을 못 본다. 나머지 셋(10 · 11 · 13)은 가림을 쓰지 않는다.
- **찍기 장 둘**(`tests/feel_shots.gd`만 — 테스트 파일, `scripts/` 0줄): `M39-cornelia-parry-cover`(`opponent_08`) · `M40-ferruccio-parry-cover`(`opponent_12`), 새 종류 `parry_cover`. 장면 = `_pose_m`의 parry 꼴에서 공격만 바꾼다 — 그 상대의 고유 검술 가운데 `cover_columns`가 있는 첫 공격(1421~1425행 `own_cover`의 고름과 같음)으로 회수에 넣고(`States.put(core, RECOVERY, atk, 0.5, ENGAGE)` — 08은 `root_t1` 가린 줄 `[2]`, 12는 `a1_t1` `[1]`, 둘 다 기본 `attacks`에 있다), **그 바로 뒤 · 첫 `_frame` 앞에 `core.covered_dirs = atk.cover_columns.duplicate()`와 `core.covered_at = core.brain.state_start` 두 줄을 건다**(v1.2, T1 — `CoverMarks.cover_marks_of`가 회수에서 `live`를 주는 조건은 `spike_live()` 하나이고 그것은 `covered_at == brain.state_start`다, `duel_core.gd` 280~281행. `States.put`은 `covered_at`을 안 건드려 `covered_dirs`만 걸면 표지가 빈 사전이 된다). 그 뒤 PARRIED 사건을 넣는다. 그런 공격이 없으면 `SKIP`이 아니라 FAIL(`NO COVER ATTACK` — 두 상대는 있어야 한다). 판정 줄 = parry와 같은 줄(`_pose_m`의 `match`에 `"parry", "parry_cover":` 갈래 — 갈래가 없으면 검사 없이 PASS한다. 칸이 비면 "지금"의 줄로 PASS, 칸이 있으면 `groups=[armKnocked]`) + `CoverMarks.cover_marks_of(core)`가 비지 않고 `live`이며 `CoverMarks` 노드가 보이는지. INFO 칸 `cover=<가린 줄>` · `tip_col=<칼끝이 놓인 세로줄 0~2 또는 -1(셋 밖)>`(판정에 안 씀 — 칸이 있어 쳐내진 팔이 보일 때는 `_m_tip_dx`와 같은 길로 칼 층의 `sprite.to_global(layer.tip + sprite.offset).x`, 아니면 `opp.sword_tip_global().x`; 쳐내진 팔은 `arm_arts`에 없어 `sword_tip_global()`이 엉뚱한 칼끝을 준다. 열 폭은 화면 너비 ÷ 3 — `cover_marks.gd` 42행과 같음).
- **눈 판정 물음 ⑦**(이 두 상대에만, 8374에 더함 — 받는 장에 M39 · M40의 r1 장과 같은 장면의 r0 장(칸 없음)을 더함): "칼이 가린 줄이나 비운 줄을 가리키거나 가려서 표지와 다르게 읽히는가 — 없음 / 어느 줄". 통과는 "없음".
- **걸리면**: 그 상대는 **칸을 비운 채 둔다**(넣지 않음 — `arm_knocked` 칸 · PNG · MANIFEST 줄 · `KNOCKED_STEMS`에서 뺌, 옛 동작 7371. 작업 5가 ⑦보다 먼저 그 `*_art.tres`를 고치므로 줄을 손으로 지우지 않고 `git checkout HEAD -- data/opponents/<이름>_art.tres`로 바이트까지 되돌린다 — 코르넬리아는 T185 267행의 옛 해시가 그래야 맞는다, 그 줄도 옛 값으로. 칸을 비워도 M39 · M40은 "지금"의 줄로 PASS하고 M 수 40은 그대로다) 그리고 판 G06c-5에 걸린 장과 줄을 올려 사용자에게 묻는다. 생성(8386)으로 보내지 않는다 — 겹침은 칼이 바깥으로 기운 꼴 자체에서 나오고 생성 팔은 더 눕는다(로렌초 38도). ⑦에만 걸리고 나머지가 통과면 합성 PNG는 `%TEMP%\bravi-G06c\held\<이름>\`에 남겨 판의 답 "넣음"이 데이터 몇 줄로 끝나게 한다.
- 버린 길: 가림 회수에서만 쳐내진 팔을 안 띄움(`opponent_view.gd` 코드 — 이 계획의 코드 0줄을 깬다, 판의 답이 그것을 고르면 새 계획).

### 8388. 판 G06c — 열 명을 한 장에, G06b의 물음을 이어받음

- 까닭: 판 G06b의 HTML이 이 컴퓨터에 없고, 찍기 M(40장)을 다시 찍으면 G06b 다섯의 장이 함께 나온다. 같은 쳐내진 팔을 열 명 나란히 보는 편이 기울기 · 합성 / 생성의 물음에 답하기 쉽다.
- **판**: `%TEMP%\bravi-G06c\board-G06c.html`, 메인이 `start`로 띄운다(메인은 장을 Read하지 않는다 — HTML은 그림 준비가 쓴다). 맨 위 = 날밑 자의 표(열하나 + 문턱 H, 예고와 눈 판정의 엇갈림)와 한 구절 "armUp 예비 표시 `set-NN.txt` · 각도 차 칸(8373 ⓒ)은 G06b에서 판정에 쓰지 않아 뺐다 — 견줌은 `*-hold` · `-engage` 장 전부". 코르넬리아 · 페루초 줄에는 가림과 겹친 장(M39 · M40의 r0 · r1)과 ⑦의 판정 줄(8389). 그 아래 열 줄: G06c 다섯은 지금(r0) · parry · 0.3초 뒤 · 3배 자른 장(주먹 · 소맷부리 · 날밑) · 눈 판정 줄 · 수 줄(`fist=` · `fist_d` · `tip_dx` · `guard_hidden` · `guard_erased`) · 합성 / 지움 끔 / 생성 n장. G06b 다섯은 같은 칸에서 지금(r0) 칸을 빼고 눈 판정 줄은 결정 8374 · 8380의 글을 옮긴다(다시 판정하지 않음). 베아트리체 · 굴리엘모 줄에 G06b-6(소매 윗끝 · 손목 이음 애매)을 적는다.
- **물음**(기본값 = 넣은 그대로, 계획은 답을 기다리지 않고 닫는다): G06c-1 열 명 가운데 뺄 상대(G06b-1을 이어받음). G06c-2 합성 상대들의 칼 기울기 — 이대로 30 / 45 / 20(G06b-2를 이어받음, 합성 모두에 같게). G06c-3 합성 상대 가운데 로렌초처럼 생성으로 바꿀 상대(G06b-4를 이어받음). G06c-4 다음 — G06d 바로 / 판 G06-1을 손으로 쳐 본 뒤. G06c-5(⑦에 걸린 상대가 있을 때만) 그 상대 — 비운 채 / 넣음 / 가림 회수에서만 안 띄우는 새 계획(8389).
- 판 G06b는 "판 G06c로 옮김(G06b-1 · 2 · 4), G06b-3은 2026-12-22 선택창에서 '바로'로 닫힘"으로 고친다.
- 뼈대 알림(8378 ③ 그대로 + 더함): 다섯 `*_art.tres`의 `arm_knocked` 칸 · T185 코르넬리아 해시 · 찍기 M 40장 — BACKLOG G06b-n 줄을 G06c까지 넓힌다.

## 작업 목록

일손은 G06b와 같다: 도구 · 테스트 · 데이터는 Sonnet 구현자(Edit로만, 작업 폴더 밖 경로 금지), 자르기 · 재기 · 자른 장 · 판 HTML은 판마다 새 `sonnet` 그림 준비(돌려주는 것은 판정 줄만, 출력은 `%TEMP%\bravi-G06c\` 아래), 눈 판정은 상대마다 새 `sonnet`(이름 가림), 창 찍기는 verifier(메인이 먼저 `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-arttools\tests\wait_turn.ps1 -Name artG06c -MaxWaitSec 0`을 백그라운드로 걸고 TURN 뒤에 넘김, 끝나면 실패해도 `-Release`). 메인은 이미지를 Read하지 않는다.

| # | 작업 | 대상 | 완료 확인 |
|---|---|---|---|
| 0 | 바탕(메인) | 가지 · `git status` · `%TEMP%\bravi-G06c\` 만듦 · Grep: T860 15 · 170 · 179 · 190 · 194행, T185 267행, `feel_shots.gd` 7 · 178~183행, `run_feel_shots.ps1` 10 · 50행, 다섯 `*_art.tres`의 `load_steps` · 마지막 ext id, `impact.psd1`의 `hit_art_tests`, 8387 "바뀌지 않는 것"의 `get_files` 줄. 그 뒤 깨끗한 나무에서 빠른 확인 한 번(바탕 캐시 세우기) | `%TEMP%\bravi-G06c\base.txt`에 줄 번호 · 값. 머리가 0598378e이고 깨끗. 빠른 확인 OK(`PARTIAL`이면 같은 명령을 다시). 깨끗한 나무에서 FAIL이면 이 컴퓨터의 사정 — 멈추고 보고 |
| 1 | C1 도구 · 찍기 틀(구현자) | `docs/style/tools/knockarm.ps1`(`-Measure` 8384 · `Erase` 칸 8385), 새 `docs/style/tools/knockarm-G06c.psd1`(다섯 줄 — 값은 위 표, `Deg = 30` · `Sign = 1`), `tests/feel_shots.gd` · `tests/run_feel_shots.ps1`(8387 · 8389의 `parry_cover` 장 둘) | ⓐ 고치기 전 도구(`git show HEAD:docs/style/tools/knockarm.ps1`을 `%TEMP%\bravi-G06c\old\`에)와 고친 도구를 `knockarm-G06b.psd1`의 bruno · agostino · beatrice · guglielmo 줄로 돌려 출력 PNG 바이트 · `knock,` 줄이 같음, 옛 도구의 출력이 저장소의 `arm_knocked_sword.png`와 같은지도 적음(다르면 이 컴퓨터의 GDI+ 차 — 적고 계속). ⓑ `-Measure`가 PNG를 안 씀. ⓒ `Erase = $false` 줄(selftest 사본)에서 `pommel_erased=0`. ⓓ 빠른 확인 OK |
| 2 | 날밑 자(그림 준비) | `-Measure`로 `knockarm-G06b.psd1` 여섯 줄 + `knockarm-G06c.psd1` 다섯 줄 | `%TEMP%\bravi-G06c\ruler.txt`에 열하나의 `guard,` 줄 · 문턱 H(또는 "못 가름") · 다섯의 예고. 메인이 예상 생성 장 수를 사용자에게 한 줄로 알림 |
| 3 | 기준 찍기 r0 · 견줌 세트(verifier) | `run_feel_shots.ps1 -Group M -Shots %TEMP%\bravi-G06c\shots\r0`, 다섯마다 `run_opponent_shots.ps1 -Opponent res://data/opponents/opponent_NN.tres -Shots %TEMP%\bravi-G06c\opp\NN` · `run_pattern_shots.ps1 -Only opponent_NN -Tier last -Shots %TEMP%\bravi-G06c\pat\NN` | M `FEEL SHOTS OK 40`(G06c 다섯과 M39 · M40은 칸이 없어 "지금"의 줄로 PASS — M39 · M40은 표지가 `live`로 서고 `cover=` 칸이 비지 않음, 바르톨로 · G06b 다섯은 G06b 보고의 `tip_dx`와 같은 부호). 찍기 도구 둘은 각자의 `OK` 줄 |
| 4 | 합성 다섯(그림 준비) | `knockarm.ps1 -Layout docs/style/tools/knockarm-G06c.psd1 -Only <이름> -Out assets/art/opponents/<이름>` 다섯 | 줄마다 `blobs=1` · `holes=0` · `tip`이 주먹에서 가장 먼 불투명 화소(7378 ⓒ) · `pommel_erased`. `measure-4.txt`에 |
| 5 | C2 데이터 · 테스트(구현자) | 다섯 `*_art.tres`(8376 꼴, ext id `26_knocked_sword` · `load_steps` 53, `.import`는 그 상대 `arm_up_sword.png.import`와 `[params]` 같음), `hit_art_tests.gd`(T860), `ninth_opponent_tests.gd`(T185 267행), `assets/MANIFEST.md` 다섯 줄(G06b 꼴 + 값 파일 `knockarm-G06c.psd1`) | 빠른 확인 OK — 아래 "확인 줄" |
| 6 | 찍기 r1(verifier) | `-Group M -Shots %TEMP%\bravi-G06c\shots\r1` | `FEEL SHOTS OK 40`: 다섯의 parry 줄과 M39 · M40 `groups=[armKnocked]` · `fist=shared`, parry-0.3s 줄은 `armKnocked`가 빠짐, parry-disarm PASS. 다섯의 `tip_dx`가 음수(바르톨로와 같은 부호) — 아니면 그 상대 줄만 `Sign = -1`로 4~6을 다시 |
| 7 | 눈 판정(상대마다 새 sonnet) | 8374의 장 · 물음(견줌 세트 = 작업 3의 `*-hold` · `-engage` 전부, 기준 = r1의 M4 바르톨로 K1) + ⑤에 날밑 3배 장과 "깎임 · 가림" 구절(8385), 08 · 12에는 M39 · M40의 r0 · r1 장과 물음 ⑦(8389) | 상대마다 판정 줄 하나. 통과는 끝. ⑦에 걸리면 8389(칸을 비움 · 판 G06c-5 — 생성으로 안 보냄). ⑤의 깎임만 걸리면 8385(지움 끔 → 그 상대 M 세 줄 · ⑤⑥ 다시). 가림 · ②~④ · 끔 뒤 ⑤는 작업 8 |
| 8 | 걸린 상대만 생성(메인 Codex → 그림 준비 → 구현자 → verifier → 눈 판정) | 8386. 그 상대 데이터를 생성 꼴로, 합성 PNG는 지움 | 그 상대 M 세 줄 PASS(`fist=own` · `fist_d` ≤ 0.3 × `fist_w`) · 눈 판정 통과. 멈춤 줄에 닿으면 칸 · PNG · MANIFEST 줄을 빼고 T860 `KNOCKED_STEMS`에서 지움 |
| 9 | 끝 확인(메인) | 빠른 확인에 `-Full` | 아래 "확인 줄"의 `-Full` 기대 |
| 10 | 판 · 문서(그림 준비 → 메인) | 판 HTML(8388, 장은 r1 · 마지막 r) → 메인이 `start` · C3 문서 | 판이 떠 있음(답은 기다리지 않음), 문서 커밋 |

### 확인 줄

- 빠른 확인: `$env:BRAVI_CHECK_FG_SEC='480'; powershell -ExecutionPolicy Bypass -File C:\godot\bravi-arttools\tests\check.ps1 -Turn artG06c -Budget 300` 전경, `PARTIAL`이면 같은 명령을 다시(캐시에서 이어 감). 첫 부름은 바탕 캐시가 없어 전부로 넓어질 수 있다(작업 0). 기대: OK — `hit_art_tests`(T860 · T861) · `ninth_opponent_tests`(T185) · 여덟째 · 열째~열셋째 · 열여섯째 · 열여덟째 상대 테스트 · `opponent_art_tests` PASS, 걸음 골든 same, UI same.
- 끝: 같은 명령에 `-Full`(같은 번호의 덧계획이지만 G06b가 그렇게 닫았다). 기대: OK, 테스트 ALL PASS · 스모크 · 카운터 23 · 걷기 골든 42 · 100 · 상대 찍기 57 · 패턴 167 · UI 202 same(G06b 끝과 같은 수). DIFF가 나면 그 장을 판에 적고 까닭을 본다.

### 커밋 단위

- **C0p** 이 계획(검토 뒤 판).
- **C1** `knockarm.ps1` · `knockarm-G06c.psd1` · `feel_shots.gd` · `run_feel_shots.ps1`. 작업 1 뒤.
- **C2** 새 PNG(+ `.import`) · 다섯 `*_art.tres` · `hit_art_tests.gd` · `ninth_opponent_tests.gd` · `MANIFEST.md` · `STYLE_BIBLE.md` 5절의 G06b 줄에 "G06c 다섯"(Grep `ArmKnocked`). 작업 5~7 뒤. 걸린 상대는 빼고 먼저 커밋해도 된다 — 그때 T860 · T185 · MANIFEST도 넣은 상대만.
- **C2e-<이름>** 지움을 끈 상대(값 파일 한 줄 · PNG · MANIFEST의 sha256). 지움은 `joint` · `tip` · 캔버스를 안 바꾸니 `*_art.tres`와 T185는 0줄 — `knock,` 줄의 `size` · `joint` · `tip`이 앞과 같은지 본다.
- **C2g-<이름>** 생성 상대: 프롬프트(호출 전) → 조각 · 값 파일 · 데이터 · GENERATION · basis(통과 뒤).
- **C3** 문서: `docs/DECISIONS.md` 8383~(실행에서 생긴 것은 뒤 번호, 자의 여섯 값 · H를 적음), `docs/BACKLOG.md`(G06-2 · G06b-2에 "G06c 다섯 넣음, 남은 것은 G06d", G06b-3 · G06b-4 닫거나 고침, G06b-n 넓힘, 새 `G06c-n`), `docs/HANDOFF_BOARDS.md`(판 G06c · 판 G06b 옮김 표시), `docs/PROGRESS.md` 끝, `docs/HANDOFF.md` G 문단, 보고서 `docs/reports/G06c-knocked-arm-rollout-2.md`. 커밋마다 생성 중 저장소가 깨끗한지 본다.

## 위험

- **W1 합성이 예비 동작으로 읽힘(원칙 4)**: G06b W1 그대로 — 견줌 세트와 눈 판정 ②, 걸리면 생성.
- **W2 날밑 가림**: 자가 예고하고 눈이 정한다(8383 · 8384). 실패 표본이 하나라 예고가 틀릴 수 있다 — 엇갈림은 기록만.
- **W3 날밑 쐐기(G06b-3)**: 코르넬리아에서 가장 먼저 — 8385.
- **W4 로산나의 크림색 장갑 · 자루 끝 고리**: 자루 끝 고리가 소매 조각에 있어 칼만 돌면 고리는 제자리다(G06b 넷도 같은 꼴로 ⑤를 지났다). 밝은 장갑 위의 날밑 대비가 다를 수 있다 — ⑤가 본다. 생성으로 가면 `Glove` 칸을 옮긴다(8386).
- **W5 찍기 장면이 그 상대에서 열린 패리를 못 만듦**(상대의 고유 검술 때문에): M 줄이 장면 까닭으로 FAIL이면 메인이 멈추고 `feel_shots.gd`의 장면만 고친다(테스트 파일 — `scripts/` 0줄은 그대로).
- **W6 새 컴퓨터**: 바탕 캐시 · `%TEMP%` 장 없음(작업 0 · 3), GDI+ 바이트 차(작업 1 ⓐ), Codex 로그인(8386).
- **W7 합칠 때의 겹침**: 다섯 `*_art.tres` · T185 코르넬리아 해시 · 찍기 M — 8388의 뼈대 알림.
- **W8 송곳 가림 표지와 겹침(08 · 12)**: 8389 — 겹친 장 둘과 물음 ⑦, 걸리면 칸을 비우고 판에서 묻는다. 찍기는 한 순간의 장이라 0.225초 동안 움직이는 읽기는 못 본다(사용자 손 — 판에 적음).

## 사용자 결정 필요

막는 것 없음 — 계획은 판의 답을 기다리지 않고 닫는다(기본값 = 넣은 그대로).

- **판 G06c(이 계획 끝에 띄움)**: G06c-1 열 명 가운데 뺄 상대, G06c-2 합성의 칼 기울기(30 / 45 / 20), G06c-3 합성을 생성으로 바꿀 상대, G06c-4 G06d를 바로 할지 · G06-1 뒤에 할지, G06c-5(코르넬리아 · 페루초가 ⑦에 걸렸을 때만) 그 상대를 비운 채 둘지. 답에 따라 데이터 몇 줄의 덧계획(G06c2), 생성 몇 장, 또는 G06d.
- **판 G06-1(열린 채)**: K1을 손으로 쳐 본 답이 오면 열한 명이 함께 바뀐다.
- **조건부**: 생성 갈래의 멈춤 줄(8386)에 닿으면 더 돌릴지 · G06d로 미룰지(메인의 기본은 미룸).
