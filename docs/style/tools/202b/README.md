# 계획 202b의 재기 스크립트와 V0 기록

계획 `docs/plans/202b-gemma-art.md` v1.4 "v1.4 — T4 · T5" 절의 작업 0c(C0t). 작업 0(2026-12-29)이 저장소 밖 `%TEMP%\bravi-style\202b\`에서 쓴 것을 그대로 옮겼다 — 114b의 재기 스크립트가 `%TEMP%`에만 있다가 사라졌기 때문이다. **S0 · S4 · 결정 8514의 "V0과만 견줌"은 이 폴더의 수가 기준이다.** 실행은 `%TEMP%` 사본으로 해도 되지만 돌리기 전에 이 폴더의 파일과 SHA-256이 같은지 본다. `docs/style/.gdignore` 아래라 게임 · 가져오기에 닿지 않는다(`tests/impact.psd1`의 `Ignore`).

V0 = 젬마가 세라피나의 빌린 몸이던 트리(C0g `843cd29d`, 믿는 바탕 `k1-397c766`).

| 파일 | 무엇 | 돌리는 법 |
|---|---|---|
| `mStraight.ps1` | 자 ①ᵍⓐ~ⓕ(몸통 · 다리 · 머리, 팔 · 손 · 칼 · 모자 없이 0°) | `powershell -File mStraight.ps1 -Repo C:\godot\bravi-arttools -Out <폴더> [-SelfCheck]`. **ⓑ의 두 구간 × 좌우 네 값 출력은 아직 없다** — 작업 1이 더하고 `work0-col.md` 99~118행 열여덟 줄이 다시 나오는지로 확인한다(T5) |
| `probe_v0.gd` | 포즈마다 파츠 마스크와 관절 자리를 내는 탐침(재기의 입력) | `godot --path <프로젝트> --script <이 파일> -- --out=<폴더> [--art=res://…/x_art.tres]`. `.gdignore` 폴더 안에서 `--script`로 그대로 도는지는 **아직 안 봤다** — 작업 1의 첫 줄이 보고, 안 되면 `%TEMP%`로 복사해 돌린다고 여기에 적는다 |
| `measure-v0.ps1` | 탐침 마스크와 찍은 장에서 ⑭ᵍ · Bᵍ · `bow` · 틈 · 쥔 점 · 접촉점 · 묻힘의 수 | 입력 폴더는 스크립트 머리의 `$v`(`%TEMP%\bravi-202b\v0`) — S4는 그 줄만 새 폴더로 |
| `ring-v0.ps1` | 자 ⑲ — 패턴 장의 고리 대비 | `measure-v0.ps1`의 `Img` 클래스를 읽어 쓴다(같은 폴더에 있어야 한다) |
| `shoot-v0.ps1` | V0 찍기 묶음(상대 · 실루엣 · 무대 · 패턴 1 · 4 · 5단 · 찍기 M · `select-gemma`)을 차례로 돌린 명령 | 차례 `art202b`를 받은 뒤. S4도 같은 명령 · 같은 인자로 |
| `work0.md` · `work0-col.md` | 작업 0 ①~⑥ · ⑧의 답과 열의 표(사람 열일곱 + 멧돼지, 디아만테 표찰 비 1.02%, 여자 넷의 어깨) | 기록 |
| `work0-v0.md` · `measure-v0.txt` · `ring-v0.txt` | V0의 수(증상 ㉠ ㉡ ㉢ 포함) | 기록 |
| `work0b.md` | 이벤트 골든 C0g의 앞뒤 | 기록 |
| `sha-before.txt` | 열아홉 상대의 그림 데이터 · 애셋 SHA-256(회귀 — 젬마 밖은 끝까지 같아야 한다) | 기록 |
| `v0-sha/*.sha256` | V0 장의 장별 SHA-256(장 자체는 `%TEMP%\bravi-202b\v0\`에만 있다 — 넣지 않았다) | 기록 |
| `v0-sha-pc2/` | 둘째 컴퓨터(2026-12-29)에서 다시 찍은 V0의 장별 SHA와 재기 값. 옛 `v0-sha`와 SHA는 587 / 589장이 다르지만 재기 값은 최대 6 차이 — 이 컴퓨터에서의 화소 · SHA 견줌은 이쪽이 바탕 | 기록 |

정의는 이 스크립트들의 것이다. 104b · 114b의 수와는 이어지지 않는다.

## 작업 1에서 더한 것 (2026-12-29, Godot 없이)

| 파일 | 무엇 |
|---|---|
| `lib202b.ps1` | 새 자들의 공통 읽기(`*_art.tres` · 스케치 json) |
| `mVest.ps1` · `mHead.ps1` · `mGuard.ps1` · `formula19.ps1` · `colPair.ps1` | ⑱ᵍ · ⑤ · ⑳ · 키와 순위 · 짝의 자 |
| `mReach.ps1` | 칼끝 화면 자리. `reach,`는 포즈 그대로, `reach35,`는 탐침이 보이는 꼴. `-Meta work0-v0.md`로 V0 24칸과 견줘 최대 0.07px |
| `measure-S0.txt` | S0 스케치의 수 |
| `next-godot.md` | 차례를 받은 뒤 돌릴 것 |
| `compose.ps1` | Godot 없이 자른 조각을 포즈 각으로 얹어 탐침과 같은 꼴(마스크 · meta.json)을 낸다. `measure-v0.ps1`이 그대로 읽는다. `-Color`면 색 장. 묻힘 · ring은 못 잰다 |
| `s0/` | 굽기 · 자르기 글 파일. `s0/blind.ps1` = 한 색 실루엣 줄(이름 · 번호만 + 열쇠) · 스케치 전신 · 교전 크기 종이 장(`powershell -File s0\blind.ps1`, 스케치 json이 있어야 한다) |

- 옛 `mReach`의 13.6px는 움직임 층 둘이었다: ① 예비 진행 0.35에서 팔 각이 이미 공격의 `hold_arm_deg`로 가는 중(`opponent_motion.tell_pose`, Q는 180 → 160) ② 예비의 마지막 장은 화면이 1.05배(`opponent_view._approach_scale`). 탐침은 `pattern_root`를 안 세워 높이 보정 · 어깨 이동은 없다.
- `work0-col.md`의 boar 줄(0.15~0.32S의 두 값)을 12.3 / 13.4에서 14.2 / 15.2로 고쳤다: `mStraight.ps1`이 x 구간 끝을 반올림하면 72칸 중 70칸이 옛 값 그대로이고, 남은 boar 두 칸은 어떤 연속 x 구간으로도 옛 값이 나오지 않아 스크립트의 값을 적었다. 멧돼지는 사람 열의 문턱에 들지 않는다.
- `mHead`의 고리: V0(세라피나) 대기 머리의 2개는 **안경**이다(그림에 있다). 안경 없는 열 열일곱의 대기 머리는 0. 당황 머리의 흰자 눈도 고리로 세어지므로(열 대부분 2) 대기 머리만 문으로 본다.
- `probe_v0.gd`에 `--art` · `head_pt` · `--bow-head=<도>`를 더했다 — 작업 0의 파일과 SHA가 다르다. 앞 둘은 2026-12-29 탐침에서 돌았고 `--bow-head`는 아직 안 돌렸다.

## A2b를 받은 뒤 (계획 202b v1.15, 내민 칼 예비 전용 팔)

입력: `make-in-aim2.ps1` → `generated/in/202b-in-aim2.png`(1536×1024, A1a와 같은 배율 K=0.42). 뼈(어깨 기준 시트 화소): 팔꿈치 (-126,92) · 손목 (-208,-40) — 위팔 156 · 아래팔 156 · 86°. 위 그림 = 접은 소매, 아래 그림 = 손목 · 주먹 · 칼(430줄 아래). 겹은 A1a처럼 넷(소매 · 주먹 · 날밑 · 날) — 게임 데이터 · 시험의 층 수 · `part`(3 · 4 · -1 · -1) 그대로.

호출(받은 장은 `generated/202b-A2b-gemma-aim.png`, 둘째 장은 `-Try 2` → `…-t2.png`. PowerShell에서 — `-File`은 그림 목록을 한 글자열로 넘기므로 `-Command`):

```powershell
$r = 'C:\godot\bravi-arttools\docs\style'
powershell -NoProfile -ExecutionPolicy Bypass -Command "& '$r\tools\run-codex.ps1' -G A2b -Name gemma-aim -Plan 202b -Images '$r\basis\gemma-arms.png','$r\generated\in\202b-in-aim2.png' -Phrases 'new, original illustration','line weight','Do not add'"
```

그 뒤 차례(모두 `C:\godot\bravi-arttools\docs\style\tools`에서. 생성 0 · Godot 0):

1. `cutarms-gemma-aim.psd1`의 값을 받은 장에 맞춘다(지금은 입력 장의 값): `Joint` = 어깨 둥근 끝의 중심, `Cuff` = 두 그림 사이 빈 줄, `Guard` = 가로대의 중심 · 반길이 · 반폭 · 기울기, `Blade` 상자 · `BladeLine` = 주먹 오른쪽 · 날밑 밖의 세로선, `Move` = 손목 끝이 소맷부리 중심 3px 안에 앉는 이동량. 소매 축이 입력과 다르면 `a2bcand.ps1`의 `$deg`(팔꿈치 → 어깨)도.
2. `powershell -File 202b\a2bcand.ps1 -Cand a2b` — 자르기 → 칠 → 어깨 마개(`capsec.ps1`. `capfade.ps1`은 기운 마개를 못 다룬다) → `%TEMP%\bravi-style\202b\s6\a2b`에 `art.json` · `opp.tres` · `composed\` · `measure.txt`. `recompose,mismatch 0,uncovered 0`인지 본다. 대기는 지금 팔(`armRest`), 새 팔은 P 예비만, 새 팔은 화면 그대로 그렸으므로 P 예비 `arm_deg = 0`(어깨 (3,7)).
3. 구조 장: `powershell -File 202b\structsheet.ps1 -Names now,a2b -Out $env:TEMP\bravi-style\202b\s12\struct.png -Key $env:TEMP\bravi-style\202b\s12\struct-key.txt`(눈 둘).
4. 블라인드 장: `powershell -File 202b\armsheet3.ps1 -Cand a2b -Eye eye24 -Out s12` → `%TEMP%\eye24\a.png`, 열쇠 `s12\key.txt`, 견줌 `s12\split.png`. 물음은 `202b\blind-prompt.txt`(다섯 명).

받았을 때 게임에 넣으며 걸리는 것(`tests/nineteenth_opponent_tests.gd` T879): `GEM_ART_SIZES`의 arm_aim 넷 크기, `GEM_AIM_BLADE_MIN` 174.4(어깨 관절 → 칼끝. 보는 쪽을 겨눈 날은 약 20u라 반드시 걸린다 — 시험의 뜻을 새로 정해야 한다), `armRest`를 더하면 팔 그림 수 3(`GEM_ARM_KEYS` · 세라피나와 같은 수). 주먹 층(`part = 4`)에는 `outline`을 새로 그려야 하고, P 공격의 `hold_arm_deg`도 새 `arm_deg`에 맞춘다.

## A2c를 받은 뒤 (계획 202b v1.16, 지금 팔의 꼴 · 기초 구조만 바로잡기)

입력: `make-in-aim3.ps1` → `generated/in/202b-in-aim3.png`(팔 로컬 좌표 — A1a armAim처럼 날이 아래, 게임의 P 예비 `arm_deg 56`이 기울인다). 어깨 기준 시트 화소: 팔꿈치 (80,134) · 손목 (-76,134) · 주먹 (-112,134) · 칼끝 (-112,443). 위팔 156 = 아래팔 156, 팔꿈치 59°. 프롬프트 `prompts/202b-A2c-gemma-aim.txt`, 넣는 그림 `basis/gemma-arms.png` + 배치 장. 받은 장 `generated/202b-A2c-gemma-aim.png`.

1. `cutarms-gemma-aim-c.psd1`의 값(지금은 입력 장의 값)을 받은 장에 맞춘다. `recompose,mismatch 0,uncovered 0`이 될 때까지(입력 장 시험은 uncovered 77).
2. `202b\trim-a2c.ps1`(받은 장의 아래팔 소매 101열을 뺀 사본 `%TEMP%\bravi-style\202b\s13\sheet-a2c-fit.png`) → `202b\a2bcand.ps1 -Sheet <사본> -Layout <cutarms-gemma-aim-c.psd1> -Cand a2c -PArm 56 -Shx 6 -Shy -6 -CapDeg -119 -Clip`(`tools\`에서) → `%TEMP%\bravi-style\202b\s6\a2c`. `-CapDeg` = 팔꿈치 → 어깨의 조각 안 각. `-Clip` = `armhole.ps1`이 소매 뿌리를 조끼 진동 선에서 잘라 셔츠 어깨 밑에서 나오게 한다(P 예비 한 자세에 맞춘 값).
3. 구조 장: `structsheet.ps1 -Names now,a2c -Out %TEMP%\bravi-style\202b\s13\struct.png -Key …\s13\struct-key.txt`. 블라인드 장: `armsheet3.ps1 -Cand a2c -Eye eye22 -Out s13` → `%TEMP%\eye22\`.

게임에 넣을 때: `gemma_art.tres`의 armAim 층 · `armRest`(지금 값), P 예비 `shoulder` (3,7) → (6,-6). `arm_deg` 56은 그대로.
