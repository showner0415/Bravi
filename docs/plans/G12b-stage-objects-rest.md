# 계획 G12b — 남은 무대 셋의 물체(court · piazza · dock)

- 계획 G12b · **v1** (2026-12-13) · 그림 곁 갈래 G(4단계 아트의 다듬기 — 단계 넘김 없음) · 가지 `tools-art` · 작업 폴더 `C:\godot\bravi-arttools`(모든 경로는 이 폴더 기준). 같은 번호의 덧계획(G12 → G12b), 끝나면 G13으로 번호가 바뀐다.
- 바탕: G12 끝(판 S-G12 닫힘 — 7478a: ① 이어 보임 ② "작게", 간판 `swing_deg` 3 → 1.5, 이동 약 2.34px). 믿는 `-Full` 트리 8641143, 가장 새 check OK 트리 72f2469.
- 번호: 결정 **7479~7484**(모자라면 7484a · b 꼴), 테스트 새 번호 0(T873을 넓힘), 판 **S-G12b**(로드맵 168행), BACKLOG 머리 `G12b-n`.
- 게임 코드 **0줄**(`scripts/` · `scenes/` 0줄). 고치는 코드는 그림 도구 `propcut.ps1`(C0)과 테스트 `stage_motion_tests.gd`의 단언뿐.
- 생성: 목표 **0장**. 상한 G12b 합 6(무대당 2) + 기술 실패 2(로드맵 113행) — 돌리기 전에 메인이 사용자에게 장 수를 알린다.
- 검토: tech 하나(무대 그림 · 도구 · 테스트 — 판정 · 규칙 · 조건 · 일정 · 글 0줄).

## 근거

- 계획 G12(`docs/plans/G12-stage-object-pilot.md`): 후보 표(근거 절 — court 두레박과 밧줄 `210,515,82,167` 축 `250,490` 뒤 밝은 민무늬 벽 · piazza 벽걸이 등 `1505,248,70,75` 축 `1540,252` 뒤 밝은 벽 + 그늘 빗금 · dock 기중기 밧줄 + 갈고리 + 자루 `326,155,108,522` 축 `389,150` 뒤 남색 하늘 · 바다, 2순위 자루만 `328,545,104,130`. 상자는 눈대중 ±10px), 7466(오림 · 메움 · 줄), 7467~7470(층 · 문 · 식 · 데이터 — 이미 코드에 있음), 7471(T873), 7472(녹화 phase 13장), 7473(고침 생성의 꼴).
- 보고서 G12: 간판 seam 0.0029 · `rest_diff` 0 · `CheckRest outside_edge=0` · `airdiff calm_max=0` · `H7=PASS`. 벽걸이 등은 같은 행 메움이 옆의 어두운 둘레선 · 그림자를 퍼 와 얼룩(7476 — Donor 60/30/45 · Dilate 4 모두 실패, 덮개 고침 세 번 소진).
- 로드맵 `G07-animation-roadmap.md` 148~151행(길 ① 오림 + 메움, 하늘은 세로 기울기 ② 고침 생성 무대당 2장 · 휨은 셰이더의 통짜 휨 / "물체가 없는 무대는 물체 없음으로 닫는다"), 113행(G12b 생성 6 + 2), 168행(판 S-G12b — 판 S-G12와 같은 물음).
- 도구 `docs/style/tools/propcut.ps1`(읽은 자리): `Fill` 91~100행(같은 행, `Donor` dx의 1~8배 → 반대쪽 → 가장 가까운 칸), 덮개 읽기 184~200행, `-Patch` 217~222행 — **`-Patch`는 바탕 파일을 덮어쓰고 끝나 `-Verify`가 `base fill diff`로 걸린다**(234행이 다시 낸 줄 메움과 견줌). G12에서는 안 썼다.
- T873(`tests/stage_motion_tests.gd` 424~448행): ①~④는 `props`가 있는 `data/stage_motion/*.tres`를 모두 돈다(`_check_prop_data` 463행~), 무대 단언은 436~438행의 alley 하나. 축 ±20px(500행) · 박자 (0, 1] · 물체 ≤ 4. T871의 세기 단언(`_check_bound` 215행~)은 무대 원 그림 `stage.texture`로 셈 — 바탕 파일과 상관없다.
- `assets/art/stages/air/`에 넷 모두 가림 장이 있다(court · piazza · dock 포함). `dock`은 부르는 의뢰가 아직 없다(MANIFEST 34행) — 게임 창에서 볼 길은 녹화뿐.
- 조용한 상자(화면 x 433~847 = 원 x 650~1270): 세 후보 모두 밖(court 원 x ≤ 292 · piazza ≥ 1505 · dock ≤ 434).

## 목표와 범위

**확인할 결과**
1. court · piazza · dock 가운데 붙인 무대마다, 문이 열린 결투에서 물체 하나가 축을 중심으로 화면 이동 **2~2.5px**로 흔들린다(alley 간판과 같은 세기).
2. 쉼의 합성이 원 그림과 같다(`rest_diff=0`, 화면에서 가장자리 2px 안), 흔들림 끝에서 드러난 자리에 물체의 자국 0. 문이 닫히면 원 그림 그대로(창 해시 `duel-` SAME).
3. 붙이지 못한 무대는 "물체 없음"으로 닫는다(그 `.tres`의 `base` · `props`는 빈 채 — 빛과 공기만). 억지로 붙이지 않는다.

**범위 밖**: 셰이더 휨(7482), alley(G12-1 벽걸이 등 다시 해 보기 · G12-2 흠), G11-1 · G12-3 고침, 판정 · 뇌 · 의뢰 · `data/stages/*` 0줄, 원 그림 PNG 0바이트.

## 설계 결정

- **7479 범위와 차례**: C0 도구 → W1 셋(나란히) → W2 셋 → (G 생성, 조건부) → 가져오기 → C1 데이터 · 테스트 → check → V1 → V2 → V3 → C2 문서 → `-Full` → 판. 무대마다 물체 **하나**(후보 표의 1순위). 무대끼리 덮개 · 바탕 · 오린 장 파일이 따로라 W는 무대마다 따로 붙이고 따로 뺀다 — 한 무대가 "물체 없음"이어도 나머지는 간다. 되돌리기 = 그 무대 `.tres`의 칸 둘을 비움(게임 코드 0줄).
- **7480 메움의 길 — 도구에 `Clone`과 덮개의 `Patch`**(C0, 메인이 대신 고름): 같은 행 메움(`Donor`)은 민무늬 벽에서만 깨끗했다. 등 · 빗금처럼 둘레가 고르지 않은 자리를 생성 없이 메우려면 **2D 조각 복사**가 필요하고, 생성 장을 덮는 길은 지금 `-Verify`와 맞지 않는다. 그래서 `propcut.ps1`의 덮개에 물체마다 두 칸을 더한다.
  - `Clone = dx,dy` — 가림 안의 (x, y)를 원 그림 (x+dx, y+dy)에서 가져온다. 그 자리가 어떤 가림 안이거나 그림 밖이면 그 화소만 같은 행 `Donor` 메움으로 떨어진다. 빗금은 빗금의 주기만큼 비스듬히 옮긴 깨끗한 벽에서, 등은 그림자 · 둘레선이 없는 옆 벽에서 가져온다.
  - `Patch = '<png>'` · `PatchAt = x,y` — 생성 장(7483)을 가림 자리에만 덮는다(지금 `-Patch` CLI와 같은 일, 단 덮개에 적혀 기본 모드와 `-Verify`가 똑같이 다시 낸다).
  - 차례: 같은 행 메움 → `Clone`(있으면) → `Patch`(있으면). `seam_dY`는 마지막 결과로 잰다. 두 칸이 없는 덮개는 지금과 바이트까지 같다(alley 회귀 — C0 확인). `-Patch` CLI는 머리 주석에 "`-Verify`와 맞지 않음 — 덮개의 `Patch`를 쓴다" 한 줄을 달고 남긴다.
  - **무대마다 출발 길**: court = 같은 행(`Donor`, 뒤가 밝은 민무늬 벽 — 간판과 같은 꼴), piazza = **처음부터 `Clone`**(등 · 그늘 빗금 — 7476의 교훈), dock = 같은 행(7482). 덮개 고침은 무대마다 **세 번까지**(`Donor` · `Clone` 값 · `Dilate` · `Keep`을 바꾸는 것 모두 한 번으로 셈). 세 번 다 쓰고도 W2가 "고침"이면 7483(생성) → 그래도 걸리면 "물체 없음".
- **7481 무대별 덮개의 출발값**(W1이 재어 고침, 상자는 ±10px 눈대중):
  - **court 두레박**: `Box`는 밧줄이 걸이(도르래 · 가로대)에서 나오는 자리부터 — 위 끝을 축 y 490 쪽으로 올려 잡는다(후보 상자 위 끝 515는 축보다 25px 아래). 걸이 · 우물 돌 테두리는 `Keep` 또는 상자 밖. **두레박이 우물 테두리 등 벽이 아닌 것 앞에 겹치면** 그 자리를 벽으로 메우면 틀린 그림이 된다 — W1이 먼저 보고, 겹치면 `Clone`(같은 테두리의 다른 자리)으로, 안 되면 7483 또는 "물체 없음". reach ≈ 190 → 이동 2~2.5px는 약 **0.9~1.1도**.
  - **piazza 벽걸이 등**: 팔걸이는 `Keep`(alley 등과 같은 꼴 — 팔은 벽에 남고 등 몸통만 흔들림). 등이 벽에 드리운 **그림자는 물체에 넣지 않는다**(벽에 남음 — 넣으면 그림자가 같이 흔들려 붙은 판처럼 보인다). 그림자가 등 몸통에 붙어 가림이 갈라지지 않으면 `Keep` 상자로 떼고 W1이 줄에 적는다. reach ≈ 75~80 → **1.1~1.4도**.
  - **dock 밧줄 · 갈고리 · 자루**: `Box` 위 끝은 밧줄이 도르래에서 나오는 자리(축 y 150 바로 아래). 도르래는 상자 밖(돌지 않는다). 축 x는 밧줄 위 끝의 가운데에 맞춘다(후보 389는 상자 326~434 안 — W1이 밧줄 화소로 다시 잰다). `Bg`는 하늘 · 바다의 여러 높이에서 잰 색 여럿 + `Tol`. reach ≈ 530 → **약 0.35~0.41도**.
  - 셋 모두: 박자는 alley(`hz_a` 0.5 · `hz_b` 0.7 · `mix` 0.4)와 다르게 — court `hz_a` 0.35~0.45, piazza 0.55~0.7, dock 0.2~0.3(긴 시계추라 느리게), `hz_b`는 `hz_a`보다 크고 ≤ 1, `mix` 0.3~0.5. `swing_deg`는 W1이 `move_px` 줄을 보고 2.0~2.5px가 되게 정한다(덮개 `SwingDeg`와 `.tres`가 같은 값).
  - `rest_diff`의 누적(G12-5)은 무대마다 물체 하나라 안 걸린다.
- **7482 dock은 통짜 회전, 휨 없음**(G12 7469가 G12b로 미룸 — 메인이 대신 고름, 권고 그대로): 이동 2.3px에서 밧줄 위쪽의 움직임은 1px도 안 되고 아래 자루만 2px 남짓이라 휨과 통짜 회전의 차가 화면에서 1px 안팎이다. 휨은 셰이더 · 새 칸이 필요해 코드 0줄을 깬다. 판 S-G12b ②에서 "밋밋하다"가 오면 BACKLOG `G12b-n`(휨)으로. 메움: 하늘은 세로 기울기(행마다 같은 색 띠)라 **같은 행 메움이 기울기에 맞는다**. 바다 · 물결도 가로 띠 무늬라 같은 행이 맞되, 둑 · 배 같은 물체가 자루 뒤에 있으면 W1이 그 행만 `Donor` 방향을 그 물체 반대로. **가는 밧줄의 반짝임**(0.4도 회전에서 2~3px 굵기 선의 거르기 떨림)이 V2 · 녹화에서 보이면 대안 하나만: 2순위 "자루만"(밧줄 · 갈고리는 바탕에 남고 자루가 갈고리 끝을 축으로 1.5~2도) — 이것도 덮개 고침 세 번 안에서 센다.
- **7483 고침 생성(조건부)**: W2가 무대의 메움을 덮개 고침 세 번 뒤에도 "고침"으로 보면, 메인이 사용자에게 장 수를 알리고 Codex CLI(`gpt-6.2-sol` · 추론 `high`)에 물체 둘레 조각을 넣어 "물체만 지운 같은 벽 · 하늘(걸이 · 도르래는 남김)" 장 1 → 덮개의 `Patch` · `PatchAt` → W2 다시. 걸리면 둘째 장(무대당 2, G12b 합 6 + 기술 실패 2). 남김은 G03 꼴 — 프롬프트 `docs/style/prompts/G12b-<무대>-base.txt` · 원본 `docs/style/basis/` · MANIFEST 줄. 그래도 걸리면 그 무대는 "물체 없음".
- **7484 데이터 · 테스트 · 확인 · 판**:
  - 데이터: 붙인 무대의 `data/stage_motion/<무대>.tres`에 `base` · `props`(alley.tres의 꼴). `.import`는 가져오기가 만든 것에서 7470의 칸만(바탕 `compress/mode=0` · `mipmaps/generate=false`, 오린 장은 더해 `process/fix_alpha_border=false`).
  - T873: 436~438행의 alley 단언을 무대 표 하나로 — 붙인 무대는 "`props` ≥ 1 · `base` 있음", "물체 없음"으로 닫은 무대는 "`props` 빔 · `base` null"(나중에 반쯤 붙은 파일을 막는다). ①~⑤의 몸은 그대로(이미 모든 파일을 돈다).
  - **G11 단언과 물결 가림**: T871의 세기 · 가운데 단언은 원 그림으로 셈해 바탕이 바뀌어도 그대로다. 공기 층(`StageAir`)은 늘 `Stage + 1`이고 물체 층이 `Background`의 마지막이라, 물체가 공기 가림(`assets/art/stages/air/<무대>.png`)과 겹치면 그 자리의 빛 · 반짝임은 물체 **뒤에** 깔린다(물체 위의 반짝임이 사라짐). W1이 오린 상자 안 가림 장의 0 아닌 화소 수를 `air_overlap_px=`로 적고, 0이 아니면 V2가 "물체 위에 있던 반짝임이 사라져 티 나는가"를 본다 — 티 나면 `G12b-n`(고치지 않음, 화면 크기에서 1~2px 띠).
  - 실행 기록 7484a~c(무대마다 한 줄 — crop · pivot · reach · swing · 이동 px · 메움 길(`Donor` / `Clone` / 생성 N장) · seam · `air_overlap_px` · `CheckRest` · `airdiff` · `lum` · 눈 판정, 또는 "물체 없음"과 까닭) — C2가 쓴다.
  - 판 **S-G12b**: 볼 것 = 스크래치패드의 HTML 한 장(무대마다 원 · 바탕 · 쉼 · ±각의 4배 조각과 화면 크기 ±각 합성 — 메인이 `start`) + 녹화 무대마다 8초 + court · piazza는 `play.ps1` 연습에서 그 무대가 나오는 판(고를 수 있으면 — dock은 부르는 의뢰가 없어 녹화만). 물음은 붙인 무대마다 ① 원 그림과 이어 보이는가: 가 그렇다 / 나 티 난다(다시 — 생성 상한 안에서) — **기본 가** ② 흔들림: 가 이대로 / 나 작게(`swing_deg` 반) / 다 크게(이동 6px까지 — T873 ③) — **기본 가**. 옮김은 G12 7474와 같다(값 고침 + check 한 번).

## 작업 목록

구현자(Sonnet) · 그림 준비 sonnet은 "읽을 범위"만 읽는다. Edit로만 고치고 다시 읽지 않는다. 범위 밖은 보고만. 커밋은 확인 OK 뒤 메인이. 시작 전에 메인이 Grep `^- 74(79|8[0-4])` (`docs/DECISIONS.md`) · `S-G12b`(계획 · 로드맵 · HANDOFF 밖) · `Clone` · `PatchAt`(`docs/style/tools/`) — 차 있으면 다음 빈 칸.

**check 한 줄**(메인, 전경): `$env:BRAVI_CHECK_FG_SEC=480; powershell -ExecutionPolicy Bypass -File C:\godot\bravi-arttools\tests\check.ps1 -Turn arttools -Budget 300` — `PARTIAL`이면 같은 명령을 다시, 걸리면 `fail:` 줄을 들고 멈춘다.

**W의 통과 기준**(무대마다): `seam_dY ≤ 0.01` · `rest_diff=0` · `-Verify` → `VERIFY OK rest_diff=0` · `move_px` 2.0~2.5 · 덮개 고침 ≤ 3 · W2 "붙임".

### C0 — 도구(구현자 하나) — 커밋 C0
| # | 파일(읽을 범위) | 할 것 | 확인 |
|---|---|---|---|
| 1 | `docs/style/tools/propcut.ps1`(1~16 · 86~100 · 176~222 · 227~235행) | 7480: 덮개 `Clone` · `Patch` · `PatchAt`, `Fill` 뒤에 적용(기본 모드와 `-Verify`가 같은 함수로), 머리 주석 두 줄(덮개 키 · `-Patch` CLI 주의). 줄에 `fill=row|clone|patch` 꼬리 하나 | 아래 C0 확인 |
| 2 | `docs/style/tools/prop-example.psd1`(전부) | `Clone`의 쓰임 한 줄을 주석으로 | — |

**C0 확인**(메인, Godot 없음): ① `propcut.ps1 -Stem alley -Spec docs\style\tools\prop-alley.psd1 -OutDir %TEMP%\bravi-G12b\c0` → 줄이 G12와 같고(`seam_dY=0.0029` · `rest_diff=0`) `%TEMP%\bravi-G12b\c0\alley_base.png` · `props\alley-boot_sign.png`가 저장소의 두 파일과 **해시 같음** ② `-Verify -OutDir C:\godot\bravi-arttools\assets\art\stages`로 alley `VERIFY OK` ③ alley 덮개 사본에 `Clone = 0,-40`을 더해 `%TEMP%`로 돌려 `fill=clone` 줄이 나오고 같은 사본의 `-Verify`(같은 `%TEMP%` OutDir)가 OK. 그 뒤 check 한 줄(docs뿐).

### W — 오림과 메움(그림 준비 sonnet, Godot 없음, 무대마다 새 에이전트 — 셋을 나란히) — 결과는 C1에 실림
| # | 누가 | 읽을 범위 · 할 것 | 내는 것 |
|---|---|---|---|
| W1-court / W1-piazza / W1-dock | sonnet 하나씩(새로) | 읽을 범위: 이 계획의 7480 · 7481(그 무대 줄) · 7482(dock만), `prop-alley.psd1`(16줄 — 꼴), `propcut.ps1` 1~11행. ① 원 그림의 후보 둘레를 재어(벽 · 하늘 색, 겹치는 것, 축) 덮개 `docs/style/tools/prop-<무대>.psd1` ② `propcut.ps1 -Stem <무대> -Spec … -OutDir C:\godot\bravi-arttools\assets\art\stages -Preview %TEMP%\bravi-G12b\W1-<무대>` ③ `SwingDeg`로 이동 2.0~2.5px, 박자는 7481 ④ `-Verify` ⑤ 오린 상자 안 `assets/art/stages/air/<무대>.png`의 0 아닌 화소 수(가림 장은 원 그림의 정수분의 일 — 크기를 재어 옮김) | 한 줄: crop · pivot · reach · swing · `move_px` · `seam_dY` · `fill=` · Donor/Clone · 박자 · `air_overlap_px` · 고침 횟수. 파일 `assets/art/stages/props/<무대>-<이름>.png` · `<무대>_base.png` · 덮개. 기준을 못 넘으면 "물체 없음 — 까닭"과 함께 바탕 · 오린 장을 지우고 덮개만 남김 |
| W2-<무대> | sonnet 하나씩(새로, W1과 다름) | 읽을 범위: W1 줄과 `-Preview` 폴더의 4배 조각 넷 · 화면 ±각 합성. ⓐ 가림이 물체를 다 담았나(테두리 · 밧줄 · 사슬이 벽에 안 남음) ⓑ 걸이 · 도르래 · 팔걸이가 그대로 ⓒ 드러난 자리에 물체의 자국 · 얼룩 0 ⓓ 메운 자리가 이웃과 이어지나(빗금 · 물결의 끊김 · 반복) ⓔ 축이 맞아 매달린 것으로 읽히나 ⓕ dock만: 가는 밧줄이 ±각 합성에서 끊기거나 계단져 보이나 | "붙임 / 고침(어디를)". 고침이면 그 무대의 W1 덮개만 고쳐 한 번 더(새 W1 · W2, 고침 ≤ 3) → 7483 → "물체 없음" |

W가 끝나면 메인이 가져오기만 돌린다: `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-arttools\tests\check.ps1 -Turn arttools -Base HEAD -Head HEAD -Tests stage_motion_tests`(새 PNG의 `.import`가 생김 — 이때는 데이터가 없어 T873은 그대로 통과).

### C1 — 데이터 · 테스트 · 문서 줄(구현자 하나) — 커밋 C1
| # | 파일(읽을 범위) | 할 것 | 확인 |
|---|---|---|---|
| 1 | `data/stage_motion/alley.tres`(전부 — 꼴) · 붙인 무대의 `.tres` · 새 PNG의 `.import` | 7484: `base` · `props`(ext_resource의 uid는 `.import`에서), 값은 W1 줄. `.import`는 7470의 칸만 | T873 ①~④ |
| 2 | `tests/stage_motion_tests.gd`(424~448행) | 7484의 무대 표 단언(436~438행을 바꿈) | `ALL PASS` |
| 3 | `assets/MANIFEST.md`(33~36행) | 붙인 무대마다 바탕 · 오린 장 두 줄(alley 줄의 꼴 · 메움 길 · 생성 N장) | — |

**C1 확인**(메인): check 한 줄. 기대: ALL PASS(T871~T873), `load:` 오류 0, 상대 걸음 · `duel-` UI 헤드리스 줄 same(잠김), `CHECK: OK`.

### V — 확인(Godot 차례: 메인이 `wait_turn.ps1 -Name arttools`를 백그라운드로, 끝나면 `-Release`)
| # | 누가 | 할 것 | 기대 |
|---|---|---|---|
| V1 | 메인(붙인 무대마다) | `run_motion_reel.ps1 -Scene stage -Mode phase -Stages <무대> -Out %TEMP%\bravi-G12b\phase-<무대>` → `propcut.ps1 -Stem <무대> -Spec … -CheckRest -Closed …-closed.png -Zero …-0.png` → `airdiff.ps1 -Base …-0.png -Img …-swing±.png -Calm 433,847` → `lum.ps1 -Stage` 0 · swing± → `-Mode reel -Stages <무대> -Out %TEMP%\bravi-G12b\reel-<무대>` | phase 13장 `RESULT: OK`, `outside_edge=0`, `calm_max=0`(`diff_max` 기록), `H7=PASS` · quiet 세 값 0과 같음, reel `RESULT: OK` |
| V2 | sonnet 하나(새로, 무대 셋을 한 번에) | phase 0 · swing± 장의 물체 둘레 4배 조각을 원과 견줌: W2 ⓒ ⓓ ⓔ ⓕ를 게임 화면에서 다시 + ⓖ 빛 · 반짝임 층과 어긋나 보이는 곳(`air_overlap_px` ≠ 0이면 물체 위의 반짝임이 사라진 티) | 무대마다 "붙임 / 고침". 고침이면 그 무대만 W로(고침 · 생성 상한 안) |
| V3 | verifier | 창 `duel-` 해시 — 앞(이 계획 커밋)은 임시 `git worktree` + `.godot` 복사, 뒤(C1)를 같은 때 이어 찍음(G12 V3의 길) | `SAME` 전부 · DIFF 0 |

playtester는 부르지 않는다(코드 0줄 — 도중 끔 · 켬 · 다시 열기는 G12 V3에서 봤다).

### C2 — 문서(메인) — 커밋 C2
`docs/DECISIONS.md` 7479~7484(+ 7484a~c), `BACKLOG.md`(`G12b-n` — 물체 없음으로 닫은 무대 · 휨 · 반짝임 티 등 나온 것만), `PROGRESS.md`, `HANDOFF.md`(다음은 판 S-G12b → G13) · `HANDOFF_HISTORY.md`, `HANDOFF_BOARDS.md`(판 S-G12b), 보고서 `docs/reports/G12b-stage-objects-rest.md`, 로드맵 113행 끝 표시. 그 뒤 **`check.ps1 -Full`**(같은 환경 변수, G13 앞 — 번호가 바뀐다) → 보고서 2번에 트리 · 결과.

### 판 — 7484. 답이 없으면 기본값으로 닫고 G13(`/clear` 뒤).

## 위험

- **court의 두레박이 우물 테두리 앞**: 벽이 아닌 것 앞이면 같은 행 메움이 틀린 그림을 만든다 — W1이 먼저 보고 7481의 길로.
- **piazza의 빗금 끊김**: `Clone`의 dx,dy가 빗금 주기와 어긋나면 사선이 끊긴다 — W2 ⓓ, 고침 세 번 안에서 dx,dy를 고침.
- **dock 밧줄의 떨림**: 0.4도 회전의 가는 선 — V2 ⓕ · 녹화, 대안은 7482의 "자루만".
- **도구 회귀**: `Clone` · `Patch`가 없는 덮개가 바뀌면 alley가 깨진다 — C0 확인 ①의 해시 견줌.
- **메모리**: 다른 세션과 겹치면 check의 셸이 꺼진다 — `BRAVI_CHECK_FG_SEC=480` · `-Budget 300`, 꺼지면 사용자에게 알리고 다시.
