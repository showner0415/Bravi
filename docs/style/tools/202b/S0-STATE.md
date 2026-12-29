# 202b 작업 1 앞 절반(Godot 없는 쪽) — 옮김 상태 (2026-12-29, 커밋 안 함)

생성 0장 · Godot 0번 · check 0번. 다른 컴퓨터에서 이 파일부터 읽는다.

## 끝난 것 / 하다 만 것 / 안 한 것

| 항목 | 상태 | 믿을 수 있나 |
|---|---|---|
| A 자 `mStraight.ps1`(네 값 · ⓓ′ 열 `gap2` · `-Json`) | 끝 | 예(자기 확인 아래) |
| A `lib202b.ps1` · `formula19.ps1` · `mGuard.ps1` | 끝 | 예(V0 · T166 수가 그대로 나옴) |
| A `colPair.ps1`(+tint · ⑥) | 끝 | 대체로. 손셈 견줌은 bartolo · vincenza 두 쌍만 눈으로 |
| A `mVest.ps1` | 끝 | 디아만테 표찰 비는 재현. 다른 칸(ⓐ~ⓓ · 장갑)은 열에 안 대어 봄 |
| A `mHead.ps1` | 끝 | ⓔ 고리의 정의를 "눈 덩이를 둘러싼 8~30px 닫힌 칸"으로 내가 정함. V0 머리도 idle 2개가 나옴(안경이 아닌데) — 정의를 다시 볼 것. ⓐ "머리 칠 몫" = 머리 ÷ (머리 + 몸통 + 다리) 넓이(내가 정함) |
| A `mReach.ps1` | 끝 | 정적 포즈만. V0 탐침(tell 0.35)과 최대 13.6px 어긋남(Q 예비 — 움직임 층을 안 셈) |
| A `measure-v0.ps1`(`-V` · `-SwordPng` · `-SwordJointTip` · `-ProbeDir` + ⓓ · ⓖ · ⓗ 줄) | 끝 | 옛 194줄 그대로 다시 나옴 + 새 22줄. ⓓ는 V0 meta에 `head_pt`가 없어 머리 마스크 상자 가운데로 셈(source 칸) |
| A `probe_v0.gd`의 `--art` · `head_pt` · ⓗ | **안 함** | 파일은 작업 0 그대로 |
| B 견본 `docs/style/samples/202b-nineteenth-opponent.html` | 끝(S0 판정 전) | 눈 판정 안 함. 비교 실루엣(자노비 등 7명) 판 · 디아만테 표찰 자리 확인 · 자노비 고유 예비 장은 없음 |
| C 굽기 · 자르기 | 끝 | `generated/in/202b-in-*.png`는 gitignore — 새 컴퓨터에서 다시 굽는다 |
| C `measure-S0.txt` | **안 씀** | 아래 값은 일부가 **마지막 고침(neck −197.4 · 종이 넓이 식) 전**의 값 |
| D `run-codex.ps1 -DryRun` | **안 함** | |
| E `next-godot.md` | **안 함** | 임시 그림 데이터(`gemma_art_sketch.json`)는 만듦 |

## 자기 확인

- ①ᵍⓑ 네 값: 처음(int 버림) 72칸 중 48 어긋남 → x 구간 끝을 **반올림**하니 70/72 같음. 남은 2칸은 boar 0.15~0.32(표 12.3 / 13.4, 스크립트 14.2 / 15.2). 어떤 연속 x 구간으로도 옛 값이 안 나와 `work0-col.md`의 boar 줄을 14.2 / 15.2로 **표를 고침**(boar는 사람 열의 문턱에 안 듦). README에 까닭을 아직 안 적었다.
- 주 표(ⓐ~ⓕ) 18줄 · `-SelfCheck` 그대로.
- T166 키 18개 그대로, 532.1 → 작은 7 · 큰 10.
- 디아만테 표찰 1047 / 102712 = 1.019%, 32×43.
- V0 칼: 186.4 / 65.0 / .349 · 224.2 / 60 / .268 · 78.9 / 122.6 · 31.8 / 93.0 모두 같음.
- V0 ⓖ: P 날 층 40.2 / 54.1, 기본 찌르기(보통 칼 = blade + sword) 136.5 / 177.9, 차 −96.2 / −123.8 — "Bᵍ의 차 V0 이상"은 기본 찌르기에 날 층이 따로 없어 정의를 골라야 한다.

## `mStraight.ps1`을 고친 것

`SlopeSide` · `Four`(반올림 구간) 더함, `Measure-Body`에 `Four` · `Gap2`(장화 윗선 아래 10~30줄), 표 파일에 "둘째 읽기" 표(ⓓ′ 칸) 더함, `-Json <스케치 데이터>`면 그 하나만 한 줄로 내고 끝냄. 옛 `Slope`(주 표 ⓑ)는 그대로.

## 스케치에서 굳힌 값(리그 단위, 골반 원점)

neck.y −197.4 · shoulder (−50, −168) · hand_at (0, 96) · sword_at (0, −1) · hat_at (0, −98) · 팔 시트 K 0.42. 표정 ㄱ(`q1`, ㄴ `q2` · ㄷ `q3`는 견본에 있음). 색은 계획 8505 첫 후보(D #B67E6E · S #6A6670). 종이 0.45% · 45°(`?paper=`). 칼 관절은 날밑 칠 아래 끝 바로 밑.

마지막 고침 전 잰 값: S 119 · W 111 · H 115 · W/S .933 · H/S .966 · 어깨 네 값 6.3 / 6.3 / 5.5 / 5.5 · ⓓ′ 14 · F/S .924 · 장화선 .344@121 · 대칭 0/1/1. 키 532.07(neck −197.4) · 머리 가운데 257.1 · 모자 꼭대기 331.4 · 모자/머리 폭 1.06 · 꽁지 13%. 칼 187.4(1.005) · 날밑/날 .235 · 든 칼 222.8 · 찌르기 78.0 · 날밑 긴 축 83.2 / 59.4. colPair fail 0/18 · 풀빛 색조 이동 53.9 · 상태 색 거리 D ≥ .346 · 대비 살~L .209 · L~D .253. 살 갈래 ⓐⓑⓒ 통과. 조각 재조립 다름 0 · 안 덮임 1px. 장갑 1.79%.
종이(**식을 바꾼 뒤 다시 안 잼** — `mVest`를 먼저 돌릴 것): 바꾸기 전 0.362% · 상자 채움 .49 · 원형도 .26 · 축 44.8° · 위 36% / 아래 42.5% · 접촉점까지 17u.
다리 접촉점은 셈으로만 확인(x 0, y ≈ 99.7, 바지 칠이 y 120까지).

## 계획과 맞서는 자리(고치지 않음)

- **내민 칼(armAim) 날 길이 ↔ Bᵍ**: 굳은 문턱 "V0의 0.92~1.05"(날밑 무게중심 → 끝 31.8u = 29.3~33.4u)와 Bᵍ ≥ 60 / 81px(날이 70u 남짓 보여야 함)를 함께 못 넘는다. V0은 컵 날밑이라 무게중심이 날 가운데 가깝다. 스케치는 Bᵍ 쪽: 112.8u(3.55×). V0 날 층 상자 기준(약 61u)으로 정의해도 밀착 81px에 모자란다.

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

`mkart.ps1`의 조각 관절 값은 손으로 적은 것(cutparts · cutarms 출력의 joint). 조각 상자가 달라지면 함께 고친다. `s0\gemma_art_sketch.json`은 옛 PC의 절대 경로라 다시 만든다. `%TEMP%\bravi-202b\v0\`(V0 장 · 탐침)는 옮겨지지 않는다 — `mReach -Meta` · `measure-v0.ps1` 자기 확인은 거기 있어야 돈다.

## 다음 첫 걸음

1. 위 명령으로 다시 굽고 자른 뒤 `mStraight -Json` · `mVest` · `mGuard` · `mHead` · `formula19 -Art` · `colPair`를 돌려 `measure-S0.txt`를 쓴다(종이 먼저).
2. `run-codex.ps1 -DryRun`(모델 줄 `gpt-6.3-astra` · `high` 확인).
3. `probe_v0.gd`에 `--art=<json 또는 res://>`(Image.load_from_file → ImageTexture, `take_over_path`로 파일 이름을 살려야 `_cls`가 부류를 안다)와 `m["head_pt"]`를 더하고 `next-godot.md`를 쓴다. README에 새 자 · boar 줄의 까닭을 적는다.
