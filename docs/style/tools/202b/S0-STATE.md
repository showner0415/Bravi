# 202b 작업 1 앞 절반(Godot 없는 쪽) — 상태 (2026-12-29, 커밋 안 함)

이 앞 절반은 생성 0장 · check 0번. Godot 탐침 2번(2026-12-29, 둘째는 종이 테두리 선을 뺀 견본) — 걸린 것은 가슴 종이 넓이 0.984%(문턱 0.30~0.61%) 하나, 1단 고리 ⑲는 모형. 다른 컴퓨터에서 이 파일부터 읽는다.

## 끝난 것 / 남은 것

| 항목 | 상태 |
|---|---|
| 자(`mStraight` · `lib202b` · `formula19` · `mGuard` · `colPair` · `mVest` · `mHead`) | 끝. `mHead` ⓔ는 대기 머리만 문(V0의 2개는 안경) |
| `mReach` | 끝 — V0 24칸과 최대 0.07px(팔 각의 hold 섞임 · 마지막 장 1.05배) |
| 견본 스케치 · 굽기 · 자르기 · 견줌 장 14장 | 끝. 눈 판정 안 함 |
| `measure-S0.txt` | 끝. 셈한 문턱은 모두 통과(내민 칼 날 길이는 v1.5로 적기만) |
| `run-codex.ps1 -DryRun` | 끝: `-m gpt-6.3-astra -c model_reasoning_effort=high -s read-only`. 실제 호출 0 |
| `probe_v0.gd`의 `--art` · `head_pt` · `--bow-head` | 끝(Godot으로 확인) |
| `next-godot.md` | 끝 |
| 견줌 줄의 다른 상대 실루엣 일곱(계획 S0 줄) | 끝(`s0/blind.ps1`): `board-S0-sil.png` · `board-S0-sil-blind.png` + `sil-blind-key.txt` · `blind-front.png` · `blind-paper.png`. 종이 0.35% 대안은 `board-S0-paper.png`에 이미 있다. 눈 판정 안 함 |
| 자노비 고유 예비 장 `board-S0-q-zanobi.png` | **없음** — 2026-12-29 기준 `%TEMP%\bravi-202b\v0\pat-all\`에 `opponent_01`만 있고 자노비(`opponent_15`) 장이 아직 없다 |

## 이번에 스케치에서 고친 두 곳(⑭ᵍ의 칼끝 셈에 걸려서)

- `hand_at` (0, 96) → **(0, 112)**, 보통 팔 그림도 16u 길게(V0은 116, 열은 96~116). 96에서는 찌르기~오른 베기 칼끝 거리가 V0의 0.78배(문턱 0.85). 지금 0.863.
- 내민 칼의 날 끝 (1509, 427) → **(1509, 455)**(그 뒤 눈 판정 고침에서 45° 축의 칼로 다시 그림).

## `mStraight.ps1`을 고친 것

`SlopeSide` · `Four`(반올림 구간) 더함, `Measure-Body`에 `Four` · `Gap2`(장화 윗선 아래 10~30줄), 표 파일에 "둘째 읽기" 표(ⓓ′ 칸) 더함, `-Json <스케치 데이터>`면 그 하나만 한 줄로 내고 끝냄. 옛 `Slope`(주 표 ⓑ)는 그대로.

## 블라인드 눈 판정 뒤 한 번 고침(2026-12-29)

- 얼굴: 가는 눈썹 · 속눈썹 선 · 좁힌 턱 · 윗입술과 아랫입술 그늘(표정 ㄱ 뜻 그대로).
- 내민 칼: 폼멜 · 주먹 · 날밑 · 날이 45° 한 축(mkart tip (131,151)). 찌르기 칼도 날이 날밑 가운데에서. 주먹은 손가락 넷 + 엄지, 손목을 그림.
- 어깨: 조끼 진동선 밖에 셔츠 어깨(x 61), 팔 시트의 소매는 어깨 쪽 끝에 선 없음. 어깨 관절 값은 그대로.
- 칼 안 든 팔: basis(diamante · vincenza)처럼 팔꿈치를 내고 등 뒤로(몸통 파츠).
- 장갑(접힌 자락 + 손가락), 종이(접힌 선 + 윗겹, 0.42% 설정 · 42°), 조끼 자락 트임, 장화 윗선 굵게 · 다리 틈 22.
- `cutarms-gemma.psd1`의 찌르기 · 내민 팔 칸을 새 꼴에 맞춤(덮이지 않음 0).
- 남은 눈 거리: P 예비 칼이 "보는 이를 겨눔"보다 비낀 단검으로 읽힘 · 종이가 작은 세모로 읽힘 · 오른 베기 팔이 가슴 위 막대 · 칼 안 든 팔이 거의 안 보임 · 칼 팔 소매의 어깨 끝에 선 없음. 종이 테두리 선(계획 8506 "0")을 눈 때문에 얇게 둠 — 정할 것.

## 스케치에서 굳힌 값(리그 단위, 골반 원점)

neck (0, −198) · shoulder (−54, −149) · hand_at (0, 112) · sword_at (0, 22) · hat_at (0, −98) · 팔 시트 K 0.42 · 몸통 가로 0.94배 · bow 예비 head_deg 22(데이터 안 고침 — 계획 8508). 표정 ㄱ(`q1`, ㄴ `q2` · ㄷ `q3`는 견본에 있음). 색은 계획 8505 첫 후보(D #B67E6E · S #6A6670). 종이 `?paper=0.65,42`(실측 0.573%). 조각 관절 — 몸은 `mkart.ps1`이 cutparts psd에서 읽고, 팔만 손으로 적는다. `cutarms.ps1`에 앞으로 내민 팔의 `FistBottom` 칸. 잰 값은 `measure-S0.txt` 마지막 절.

## 계획과 맞서는 자리(고치지 않음)

- (닫힘 — 계획 v1.5) 내민 칼(armAim) 날 길이는 적기만: **83.3u(2.62×)**. 문은 Bᵍ(≥ 60 / 81px, 탐침 필요)와 눈 (가2).
- ⑭ᵍⓐ · ⓖ의 칼끝은 `hand_at`에 걸린다(계획은 `hand_at`의 값을 정하지 않는다). 내민 칼을 다시 그린 뒤 ⓖ의 P 대 찌르기는 207.2px(문턱 136.9).

## 굽기 · 자르기(작업 폴더 `%TEMP%\bravi-style\202b\s0`)

`s0\`의 파일을 그 폴더로 복사한 뒤:

```
powershell -ExecutionPolicy Bypass -File bake.ps1 -Only in       # in-front · in-parts · in-arms-f85 + generated/in 사본
powershell -ExecutionPolicy Bypass -File mkcut.ps1              # cutparts-sketch.psd1 을 만들고 pieces\ 로 자름
$env:BRAVI_STYLE_WORK="$env:TEMP\bravi-style\202b\s0"
C:\godot\bravi-arttools\docs\style\tools\cutarms.ps1 -Sheet $env:BRAVI_STYLE_WORK\in\in-arms-f85.png -Layout $env:BRAVI_STYLE_WORK\cutarms-gemma.psd1 -Out $env:BRAVI_STYLE_WORK\pieces
powershell -ExecutionPolicy Bypass -File mkart.ps1              # gemma_art_sketch.json
powershell -ExecutionPolicy Bypass -File bake.ps1 -Only boards   # board-S0-*.png 14장
```

`mkart.ps1`의 팔 조각 관절 값은 손으로 적은 것(cutarms 출력의 joint) — 상자가 달라지면 함께 고친다. Godot 없이 재기: `powershell -File compose.ps1 -BowHead 22`. `s0\gemma_art_sketch.json`은 옛 PC의 절대 경로라 다시 만든다. `%TEMP%\bravi-202b\v0\`(V0 장 · 탐침)는 옮겨지지 않는다. `mReach -Meta`는 `work0-v0.md`로도 돌고, `measure-v0.ps1` 자기 확인만 거기 있어야 돈다.

## 다음 첫 걸음

1. 종이 넓이(0.984%)를 메인이 정한다.
2. 눈 판정(블라인드)에 `%TEMP%\eye4\` a · b · c를 넘기고, 사용자에게 `%TEMP%\bravi-202b\s0-show.html`을 띄운다.
3. 자노비 고유 예비 첫 장이 `pat-all\`에 생기면 젬마의 Q · 끝 청하기 예비와 나란히 둔다.

## v1.6 — 종이 뺌 · P 자세 후보 (2026-12-29, 커밋 안 함)

- 가슴의 종이: 견본 기본값 `paper=0`(칸은 남김). 다시 굽고 자름 — `202b-in-front` · `in-parts` · `in-arms-f85`가 종이 없는 새것(`s0\READY-front.txt`). mVest는 `paper,NONE`을 정상으로 낸다. 위의 "종이" 줄 · "다음 첫 걸음" 1은 닫힘.
- P 자세 후보 셋(`?aim=a|b|c`, 기본은 지금): 값 · 문턱은 `measure-S0.txt` 끝 "P 자세 후보". 모두 문턱 통과. 사용자에게 `%TEMP%\bravi-202b\p-show.html`, 블라인드는 `%TEMP%\eye5\`.
- 고른 뒤: 나 · 다면 `in-arms-f85`의 armAim 칸이 달라진다(`?aim=`로 굽고 `cutarms-gemma.psd1`의 ArmAim 값을 새로 잰다). `pose_p_tell.arm_deg` · `hold_arm_deg`를 데이터에서 고친다(가 60/68 · 나 50/58 · 다 60/68) 뒤 8513의 골든 절차. A1(팔 생성)은 고른 뒤.

## v1.7 — 다 자세 · 접어 꽂은 장갑 (2026-12-29, 커밋 안 함. 위의 줄보다 앞선다)

- 견본 기본 `armAim` = 다(`?aim=now`가 옛 그림). P 예비 팔 각 60은 견본에만 — `opponent_19.tres`의 `arm_deg` 60 · `hold_arm_deg` 68은 작업 8.
- 머리: 가운데 가르마 · 빗은 결 · 귀 앞 머리칼(머리와 한 외곽) · 꼬리(받은 전신과 같게). 장갑: 벌어진 손목 자락 두 겹만.
- 당겨 든 팔은 V로 꺾여 cutarms의 행 자르기가 안 된다 → **시트에서 소매(3번)와 손목 · 주먹 · 칼(4번)을 따로 놓았다**(주먹 · 날밑 · 날을 `AIM_DY` 200px 아래로). `gemma_art.tres`의 주먹 · 날밑 · 날 관절 y는 cutarms 출력 + 200. 생성 시트 A1에서는 3번과 4번의 실제 간격을 재서 그 값을 넣는다(200이 아닐 수 있다).
- 프롬프트: P1a(`s0\READY-parts.txt`에 호출 명령) · A1a(자세 글 채움. A1a의 첫 참고 그림은 받은 P1 파츠 시트). 두 파일은 호출 전에 커밋한다(계획 8499).
- 다시 안 구운 것: 견줌 장 `board-S0-*.png` · `p-show` · `s0\cand-*`(옛 그림).
