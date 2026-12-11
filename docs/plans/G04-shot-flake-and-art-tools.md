# 계획 G04: 찍기 흔들림 + 그림 도구 정리(BACKLOG G03-2 · G03-3 · G02-2)

- 버전: v1 (2026-12-12)
- 개발 단계: CLAUDE.md 9장 — 진행 중 ① 메인 스토리의 곁 세션(그림 곁 갈래 G, 결정 7300 · 7308, 메모 "뼈대 하나 + 곁 세션"). 단계를 넘지 않는다. 판정 · 규칙 · 의뢰 · 일정 0줄, 게임 코드(`scripts/`) 0줄, 이미지 생성 0장, 창이 필요한 확인 0.
- 작업 트리: `C:\godot\bravi-arttools`, 가지 `tools-art`(머리 c208890 — G03 끝). 차례표 이름 `arttools`. 모든 경로는 이 트리 기준이다. 믿는 바탕 트리 `1789cb2`.
- 번호: 결정 **7357~7359**(G 몫 7300~7399, G03이 7356까지 씀). 새 테스트 ID 없음.
- 검토: tech-reviewer 하나(찍기 스크립트 · 도구 · 문서만).

## 근거

- 출발: 사용자 2026-12-12 선택창 "찍기 흔들림 + 도구 정리". BACKLOG 795(G02-2) · 797(G03-2) · 798(G03-3). G01-1(793)은 범위 밖.
- **G03-2의 까닭(확정)** — 코드와 캐시 기록 둘로 못 박았다:
  - `tests/ui_shots.gd` 1570~1587행 `_closing_result_apprentice_full`은 `_tale_hand_day(paths, …, 1)`(1466~1489행)로 하루를 짓는데, `day_number > 1`일 때만 `restore(… "dice_seed": 7 …)`를 부른다. 1일차는 `DayState._init`(`scripts/economy/day_state.gd` 99~101행 `seed_rng.randomize()` → `dice_seed = seed_rng.randi()`)의 무작위 씨앗이 그대로 남는다.
  - 견습의 굴림 `apprentice_roll(slot)`(931~934행)은 `dice_seed`로 씨를 뿌리고, `_apprentice_day`(939~959행)가 `done`(기술 60, `data/economy_rules.tres` 19행) · `pay`를 정한다. 이 값이 ① 찍기의 `state,` 줄(함수의 반환 글 — `jobs` 배열)과 ② 장부 글(`scripts/economy/closing.gd` 241~246행 "해냄 +N" / "놓침", 266~270행 수입 줄)에 실린다 → check.ps1의 `diff 2`(= `state,` 줄 + PNG 줄).
  - 캐시 `C:\godot\.bravi-verify-cache\<트리>\dbb8c8e0803c\ui.closing-result-apprentice-full.h.txt` 열두 트리의 `state,` 줄이 같은 코드에서 `true/false` · `false/true` · `true/true` · `false/false`로 갈린다(1789cb2는 `false/true`). `book,` 줄은 넷 모두 `540,584`로 같다 — 굴림이 접힌 줄 수를 바꾸지 않으니 책 판 검사(`tests/run_ui_shots.ps1` 239행 `$bookShot`)의 뜻은 씨앗과 무관하다.
  - `closing-tale-full`(1557행)도 1일차지만 견습이 없고 흥정 주사위(`haggle_roll`, 623행)는 폐점 장부에 안 나오므로 흔들리지 않는다(캐시 기록도 같음).
  - **뼈대 세션이 이미 같은 고침을 했다**: `C:\godot\bravi-096e2\tests\ui_shots.gd` 1586~1589행(계획 072 실행 ③ — 그 트리 DECISIONS 4838행, 보고서 `072-act1-end.md` 75행)에 `day.owned.append(&"apprentice_hire")` 다음 줄로 주석 한 줄 + `day.dice_seed = 7`. 이 가지(`tools-art`)는 그 커밋을 받지 않아 아직 흔들린다. 같은 고침을 한 바이트도 다르지 않게 옮기면 두 가지를 합칠 때 같은 변경이라 겹치지 않는다.
  - 게임 코드의 씨앗은 설계(새 게임마다 다른 씨앗, 저장에 실림)이지 비결정 버그가 아니다 — 뼈대 세션에 넘길 것 없음.
- **G03-3** — `docs/style/tools/lum.ps1`(25행)은 `[Lum]::Sig` 한 줄과 `-Rects`의 상자마다 `mean · p95 · max` 줄만 낸다. 판정 줄이 없다. 바이블 13.6(650행)의 H6 · H7: H6 = 극장 금지(사람 · 동물 · 아치 · 커튼 …, 계획 021 524행 — **눈 판정**), H7 = 1280×720에 맞춘 뒤 조용한 구역(x 433~847 · y 62~683)의 L 평균 ≤ 0.20 · 95번째 ≤ 0.30, 그림 전체의 신호 구역 ≤ 0.5%, x 290~990의 L 평균은 자료(021 525행). G03의 ⓒ(x 290~990 · y 61~720의 L ≥ 0.40 비) · ⓓ(맨 위 · 아래 세 행의 회색 띠 216,215,215 ±10 비)는 `%TEMP%\bravi-G03\edge-band.ps1`(26행, 저장소 밖)이 냈다. 기준값은 `%TEMP%\bravi-G03\measure-base.txt`(아래 작업 2의 기대 표).
- **G02-2** — v1 스크립트(`%TEMP%\bravi-G02\an.ps1` · `an.cs` · `color31.ps1` · `ex2.ps1` …)는 083b 때 만든 손 상자 · 경로 · 색이 박힌 일회용이고, v1 길은 v2(파츠 합성, 결정 7344)로 바뀌었다. 눈썹 들림 셈은 이미 `clientmeasure.ps1`에 있다(105~121행 `Brows`, 487행 키 `brow_lift = 왼/오른` Fh, 부호 "안쪽 끝이 높으면 +" — G02 ⓔ와 같은 뜻). 문턱은 인물의 표정 줄마다 다르다(차분 −0.02~+0.03, 근심인 클라라 · 이네스는 0.08~0.10이 맞음 — 결정 2450a).

## 목표와 범위

1. 이 가지에서 `closing-result-apprentice-full`이 같은 트리에서 몇 번을 다시 찍어도 같다(`vs prev: same`). 고친 두 줄이 뼈대 가지의 줄과 바이트로 같다.
2. `lum.ps1 -Stage` 한 번으로 무대 장의 H7 판정 줄 · H6 알림 줄 · G03의 ⓑ(조용한 구역) · ⓒ · ⓓ 값이 key=value로 나온다. 옛 쓰임(`-Img -Rects`)의 출력은 바이트 그대로. `edge-band.ps1`은 저장소에 들이지 않는다(그 셈이 `-Stage`로 들어온다).
3. G02-2는 "안 옮김"으로 닫고, README의 `clientmeasure.ps1` 줄에 `brow_lift`의 뜻 · 부호 · "문턱은 계획이"를 한 문장.

범위 밖: G01-1, 082b-1(`counter-dun-master` 흔들림 — 다른 장), 게임 코드, 다른 찍기 장의 씨앗, 바이블 · 명세 본문.

## 설계 결정

- **7357 찍기 흔들림의 까닭과 고침**: 까닭은 근거의 첫 항목(1일차 손 일정의 무작위 `dice_seed` → 견습 굴림). 고침은 `tests/ui_shots.gd` `_closing_result_apprentice_full` 안 두 줄 — 뼈대 가지(계획 072)의 줄을 **바이트 그대로** 옮긴다(합칠 때 같은 변경). "모두 해냄"인 씨앗을 고르는 안은 버림: 책 판의 바닥이 넷 모두 540이라 얻는 것이 없고 뼈대의 줄과 갈라져 합칠 때 겹친다. 되돌리기 두 줄 삭제.
- **7358 `lum.ps1 -Stage`**(작업 2의 꼴): 무대 판정의 셈을 한 도구로 모은다. 상대적 창(ⓑ의 [최소 − 0.01, 최대 + 0.01], ⓒ의 최대 + 0.5%p, H5의 "광장 이하")은 계획마다 다를 수 있어 도구는 **값만** 내고 판정 줄은 바이블의 굳은 문턱인 H7 하나만 낸다. H6은 도구로 못 재니 `H6=EYE` 알림 줄. 입력이 1280×720이 아니면 16:9일 때 그림 전체를 HighQualityBicubic으로 1280×720에 줄여 잰다(G03 작업 0 ③의 꼴 — `measure-base.txt` 1행). 되돌리기는 파일 하나.
- **7359 G02-2 안 옮김**: v1 스크립트는 일회용(손 상자 · 경로 박힘)이고 v1 길은 7344로 닫혔다. 눈썹 들림의 셈은 이미 `clientmeasure.ps1`의 `brow_lift`이고, 문턱은 표정 줄마다 달라(2450a) 도구에 박으면 근심 인물에서 틀린다. README에 한 문장만.

## 작업

| # | 대상 | 할 일 | 완료 확인 |
|---|---|---|---|
| 1 | `tests/ui_shots.gd` `_closing_result_apprentice_full`(1570~1587행) **만** | 구현자가 먼저 `C:\godot\bravi-096e2\tests\ui_shots.gd` 1586~1589행을 Read해 두 줄(탭 하나 들여쓰기의 주석 `# 1일차는 restore를 안 거쳐 씨앗이 달리기마다 달랐다 — 견습의 굴림이 기록 줄에 실린다.`와 `day.dice_seed = 7`)을 바이트 그대로 옮겨, 이 트리 1582행 `day.owned.append(&"apprentice_hire")`와 1583행 `day.decline()` 사이에 넣는다. 그 밖의 줄 · 함수 · 표(128행)는 건드리지 않는다. 다른 장에 씨앗을 박지 않는다 | 구현자 보고: 두 트리에서 그 함수의 본문(그 `func` 줄부터 `return` 줄까지)을 Grep `-A 20`으로 뽑아 같음(메인이 diff로 본다). 아래 "확인" ①② |
| 2 | `docs/style/tools/lum.ps1` | ① 고치기 **전에** 옛 출력을 받아 둔다: `lum.ps1 -Img %TEMP%\bravi-G03\court-1280.png -Rects 'q,433,62,847,683;m,290,0,990,720'` → 스크래치 `lum-old.txt`. ② `param([string]$Img, [string]$Rects, [switch]$Stage)`. `-Stage`가 없으면 24~25행 그대로(출력 바이트 같음). ③ `-Stage`: 16:9 아니면 `ERROR` 한 줄과 `exit 2`. 1280×720 아니면 그림 전체를 `System.Drawing` HighQualityBicubic으로 1280×720에 줄여 임시 PNG(끝에 지움)로 잰다. 줄(ASCII, 이 차례): `size=1280x720`, (줄였으면) `scaled_from=<w>x<h>`, `sig_px=<n>`, `sig_ratio=<F5>`(기존 `Sig`의 정의), `quiet_mean=<F3>` · `quiet_p95=<F3>` · `quiet_max=<F3>`(x 433..846 · y 62..682 — 기존 `Rect(…,433,62,847,683)`과 같은 끝 제외 · 같은 p95 첨자), `mid290_mean=<F3>`(x 290..989 · y 0..719), `bright_ratio=<F5>`(x 290..989 · y 61..719의 L ≥ 0.40 비 — `edge-band.ps1` 15행과 같은 셈), `band_top=<F5>` · `band_bottom=<F5>` · `band_max=<F5>`(맨 위 · 아래 세 행의 채널마다 216,215,215 ±10 — `edge-band.ps1` 17~20행), `H7=PASS\|FAIL`(quiet_mean ≤ 0.20 그리고 quiet_p95 ≤ 0.30 그리고 sig_ratio ≤ 0.005), `H6=EYE`. `-Rects`도 주면 그 뒤에 옛 꼴의 상자 줄. 2행 주석에 "G04 7358: -Stage" 한 줄. 파일은 ASCII(PowerShell 5.1) | 구현자가 돌려 출력을 스크래치 파일로 받고 판정 줄만 보고(Godot 안 씀): (a) ①과 같은 명령의 새 출력이 `lum-old.txt`와 `fc.exe /b` 같음. (b) `-Stage`를 `%TEMP%\bravi-G03\alley-1280.png` · `court-1280.png` · `piazza-1280.png` · `S1b\dock-1280.png`에: 아래 기대 표와 정확히 같음. (c) `-Stage`를 `assets/art/stages/alley.png` · `court.png` · `piazza.png` · `dock.png`(1920×1080)에: `scaled_from=1920x1080`, 값이 (b)와 L ±0.002 · `bright_ratio` ±0.0005 · `sig_px` ±10 안, `H7=PASS` 넷. (d) 16:9 아닌 장(`assets/art/clients/bartolo.png`, 450×675)에 `ERROR` 줄과 exit 2 |
| 3 | `docs/style/tools/README.md` 14행 · 22행 | 14행 `lum.ps1` 줄: 하는 일 "무대 가운데의 밝기. `-Stage`는 H7 판정 · H6 알림 · 조용한 구역 · 290~990 띠 · 밝은 가장자리(G03 ⓒ) · 위아래 회색 띠(ⓓ)를 key=value로(1280×720이 아니면 줄여서, 결정 7358)", 판정 칸 "H5 · H7(H6은 눈)", 인자 칸 "`-Img -Rects 'name,x0,y0,x1,y1;…'`, `-Img -Stage`". 22행 끝에 한 문장: "`brow_lift`(눈썹 들림 `왼/오른` Fh, 안쪽 끝이 높으면 +)는 값만 낸다 — 문턱은 인물의 표정 줄마다 계획이 정한다(결정 7359)" | 메인이 diff로 읽음 |

**작업 2 (b)의 기대 표**(`measure-base.txt` · G03 보고서 19행):

| 장 | quiet_mean | quiet_p95 | sig_px | bright_ratio | band_max | H7 |
|---|---|---|---|---|---|---|
| alley-1280 | 0.043 | 0.072 | 0 | 0.00000 | 0.00000 | PASS |
| court-1280 | 0.057 | 0.062 | 0 | 0.00303 | 0.00000 | PASS |
| piazza-1280 | 0.050 | 0.070 | 96 | 0.00000 | 0.00000 | PASS |
| S1b\dock-1280 | 0.056 | 0.066 | 0 | 0.00007 | 0.00000 | PASS |

`%TEMP%\bravi-G03\`의 장이 지워졌으면 (b)는 건너뛰고 (c)의 값을 기대 표와 ±오차로 견주고 보고에 적는다(위험 R3).

## 확인

명령은 모두 메인이 전경으로, `PARTIAL`이면 같은 명령을 다시.

1. **흔들림(작업 1 뒤, 커밋 전)** — 같은 명령을 **네 번**: `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn arttools -Budget 450 -Base HEAD -Head HEAD -Ui closing-result-apprentice-full -NoCache`. 기대: 넷 모두 `CHECK: OK`, 둘째~넷째의 UI 줄 `(vs prev: same)`. 첫째는 `vs base`/`vs prev` 어느 쪽이든 많아야 `diff 2`(`state,` · PNG 줄, 1789cb2의 `false/true`와 씨앗 7의 결과가 다르면). 넷째 뒤 그 트리의 기록 파일 `state,` 줄이 넷 모두 같은 `jobs`이고 `book,closing-result-apprentice-full,540,584`. (옛 코드라면 네 번 연속 같을 확률 ≈ 2.4% — 0.36⁴ + 2·0.24⁴ + 0.16⁴.)
2. **C1 앞** — `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn arttools -Budget 450`. `tests/ui_shots.*`는 `run-ui` 규칙(impact 42행)이라 UI 전부가 고른다. 기대: `CHECK: OK`, UI는 `closing-result-apprentice-full` 하나만 `vs base` 다름(많아야 diff 2), 나머지 SAME. 다른 장이 다르면(예: 082b-1의 `counter-dun-master`) 같은 트리 `-NoCache -Ui <그 장>`으로 한 번 다시 찍어 흔들림인지 보고 보고서에만 적는다(이 계획에서 안 고침).
3. **C2 앞** — 작업 2의 (a)~(d)를 구현자 보고로. `docs/*`는 impact의 Ignore라 check.ps1이 고를 것이 없다 — 돌리지 않는다.
4. **C3 앞(계획 끝)** — `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn arttools -Budget 450 -Full`을 `PARTIAL`이 아닐 때까지. 기대: `CHECK: OK`, 골든 · 상대 찍기 SAME, UI는 2와 같은 꼴.

## 커밋

- **C1** `tests/ui_shots.gd` 두 줄(작업 1) — 확인 1 · 2 뒤.
- **C2** `docs/style/tools/lum.ps1` · `README.md`(작업 2 · 3) — 확인 3 뒤.
- **C3** 문서(아래) — 확인 4 뒤. 계획 번호가 바뀌니 HANDOFF 커밋 뒤 멈추고 `/clear`를 청한다.

## 문서(C3)

- `docs/DECISIONS.md`: 7357 · 7358 · 7359(위 설계 결정의 한 줄씩) + 실행 줄(확인 1의 네 번 결과 · `jobs` 값, 작업 2 (b)(c)의 잰 값과 오차).
- `docs/BACKLOG.md` 797 · 798 · 795 줄 끝에 닫음: G03-2 "**닫음(G04, 2026-12-12 — 1일차 손 일정의 무작위 `dice_seed`, 뼈대 072의 두 줄을 바이트 그대로, 결정 7357)**", G03-3 "**닫음(G04 — `lum.ps1 -Stage`, `edge-band.ps1`은 들이지 않음, 7358)**", G02-2 "**닫음(G04 — 안 옮김, `brow_lift`는 이미 `clientmeasure.ps1`에, 문턱은 계획이, 7359)**".
- 보고서 `docs/reports/G04-shot-flake-and-art-tools.md`(CLAUDE.md 10장 꼴). 4번에: 뼈대 072를 아직 받지 않은 다른 가지(규칙 · 도구 갈래)도 이 장이 흔들린다 — 뼈대나 이 가지를 받을 때 사라진다는 알림.
- `docs/PROGRESS.md` 끝 한 문단, `docs/HANDOFF.md`의 G 문단: "G04 끝, 다음 G 계획은 정해진 것 없음(결정 7360부터)".

## 합칠 때 겹칠 수 있는 줄

- `tests/ui_shots.gd` `_closing_result_apprentice_full`의 `day.owned.append(&"apprentice_hire")` 다음 두 줄 — 뼈대 가지(072 이후)와 **같은 두 줄**이라 겹치지 않는다. 바이트가 다르면(주석 · 들여쓰기 · 대시) 겹친다 → 작업 1의 확인이 막는다.
- `docs/DECISIONS.md` 끝 · `BACKLOG.md` 795~798 · `PROGRESS.md` 끝 · `HANDOFF.md` G 문단 — G 갈래의 늘 겹치는 자리(앞 G 계획과 같음).

## 위험

- **R1** UI 전부(작업 1이 고르는 `run-ui`)가 450초에 안 끝나 `PARTIAL`이 여러 번 — 같은 명령을 다시(캐시에서 이어 감).
- **R2** 씨앗 7의 결과가 1789cb2 기록과 달라 첫 견줌에 `diff 2` — 예상된 다름, 보고서에 한 줄.
- **R3** `%TEMP%\bravi-G03\`의 1280 장이 지워짐 → 작업 2 (b)를 건너뛰고 (c)를 오차로 견줌. (c)의 줄인 값이 오차를 넘으면(G03의 줄이기 설정과 다름) 오차를 넓히지 말고 값을 보고하고, 1280 입력의 셈이 맞는 것으로 도구를 받아들인다(줄이기는 편의).
- **R4** 구현자가 `lum.ps1`의 옛 출력 꼴을 건드림 → 작업 2 (a)의 `fc.exe /b`가 막는다.
