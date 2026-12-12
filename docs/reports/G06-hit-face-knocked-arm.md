# 계획 G06 보고 — 맞은 표정 머리 · 쳐내진 팔 (2026-12-12)

계획 `docs/plans/G06-hit-face-knocked-arm.md` v1 · 결정 7370~7385 · 가지 `tools-art`(작업 폴더 `C:\godot\bravi-arttools`). BACKLOG H03-4. 시범 상대 바르톨로. 이미지 생성 5장(상한 6). 검토: 1회차 design · tech 모두 APPROVE(차단 0). 판 S-G6 · S-G6b의 답: 맞은 표정 "지금처럼 각도만", 쳐내진 팔 K1.

## 1. 한 일

| 커밋 | 내용 |
|---|---|
| `8cec04c` C0 | 계획 |
| `f8a58f6` C1 | `opponent_art.gd`의 칸 `head_hit` · `arm_knocked` · 상수 `HIT_ART_MIN_W` 0.25 · 함수 `head_for_hit` · `arm_key_for_hit` · `all_arm_arts`, `opponent_view.gd` 여섯 자리(+7/−2, `_hit_moment`), `facetouch.ps1`의 `Stamp.Crop`, T861(`tests/hit_art_tests.gd`), `run_tests.gd` · `impact.psd1` |
| `1b69649` C1b | 프롬프트 넷 |
| `8632ace` C1b2 | 프롬프트 arm3 |
| `fdef24e` C2 | 쳐내진 팔 K1의 조각 셋 · `bartolo_art.tres`의 `arm_knocked` 칸 · T860 · T185 해시 · 찍기 묶음 M 8장 · 값 파일 · 생성 원본 · MANIFEST · GENERATION · 바이블 5절 |
| C3 | 문서: DECISIONS 7370~7385 · BACKLOG(H03-4 덧줄, G06-1~5) · PROGRESS · HANDOFF G 문단 · HANDOFF_BOARDS · 이 보고서 |

판의 답(사용자 선택창): S-G6-1 맞은 표정 = 지금처럼 각도만(T1 · T2 · G1 · G2 모두 버림 — `head_hit` 칸은 코드에 남고 비어 있음), S-G6-2 쳐내진 팔 = 다시 → S-G6b = K1. 메인의 추천은 T1 · K3이었다. 생성 5장: face1 · face2(버림), arm1(씀 = K1), arm2(K2 버림), arm3(K3 버림). 눈 판정(이름 가림): 머리는 T1이 "아파함"으로 가장 또렷했고, 팔 K1 · K2는 "쳐내짐이 약함"이나 큰 베기 예비 동작과는 안 헷갈림, K3은 또렷. K1의 값: `K = 0.30`, 소매 30.0 · 주먹 40.5(+6.9%) · 선 3.0 · 어깨 → 주먹 96.5 단위, `rotation_deg` 178.05, `fist_d` 8.59(한도 11.9).

## 2. 확인한 것 / 못 한 것

- `check.ps1 -Turn arttools -Budget 450 -Full` OK(트리 `7c6cfc1`, 빠른 층 412 + 통계 9, 걸음 smoke · counter · storygold · storygold100 same, 상대 찍기 57 · 패턴 125 · UI 165 same).
- 찍기 묶음 M(창, verifier): r1(T1 + K1) · r2(T2 + K2) · r3(G1) · r4(G2) 8줄 PASS, r5(K3)는 첫 시도 M4 · M6 FAIL(`fist_d` 10.96 > 9.96) → 배율 0.31로 PASS.
- 못 한 것: C1의 V0(칸만 넣은 상태의 확인 — `check.ps1`이 가져오기 · 로드 검사 뒤 시스템 메모리 부족으로 꺼짐, 칸이 빈 옛 동작은 T861 ⑨와 `-Full`의 다른 상대 찍기 same으로 대신). 넣은 조합(K1 + 머리 칸 없음) 그대로의 묶음 M 마지막 장은 따로 안 찍음(r1 · r5가 각각 PASS). playtester 안 돌림(손맛은 사용자).

## 3. 계획과 다르게 한 것

- 계획이 기대한 "DIFF 일곱 장"이 안 나옴 — 헤드리스 찍기의 해시 줄이 머리 텍스처 · 팔 묶음을 담지 않아 모두 same(G06-5).
- T185(`tests/ninth_opponent_tests.gd`의 `OTHER_ART_SHA`)가 `bartolo_art.tres` 해시를 박아 두어 새 값 `141cff05…`로 고침(계획에 없던 파일). T861 ⑨는 칸을 비운 사본으로 잼.
- `fist_d`는 회전이 아니라 어깨 → 주먹 길이와 `hand_at`(105)의 차 — 계획 7377의 "rotation_deg만 고쳐 다시"는 맞지 않아 단위 배율로 풂.
- `cutarms.ps1`에 덧칸 `FistBox`를 붙여 K3을 살렸으나 K1이 골라져 되돌림(G06-3). 새 PNG의 `.import`는 `arm_up.png.import`와 같게 `mipmaps/generate=true`로 고침.
- 생성 장이 부탁한 칼 기울기를 따르지 않음(60도 → 28.5도, 35도 → 24.9도, 75도 → 85도, G06-4).

## 4. 사용자가 결정해야 할 것

- ① G06-1: K1을 손으로 쳐 보고 그대로 둘지 · 뺄지 · 문턱 0.25 · 길이 0.225초를 바꿀지(눈 판정은 "쳐내짐이 약함").
- ② 다른 상대로 넓힐지(덧계획 G06b, 팔만).

## 5. 다음 작업 제안

- 다음 G 계획은 정해진 것 없음(결정 7386부터). 후보: G06b(넓히기), G02-1(`partsclient.ps1`을 다른 상대로), 뼈대 097의 "곁 세션의 몫"이 서면 그것.
- 뼈대 세션에 넘길 것 없음(알림만): `opponent_view.gd` 여섯 자리 +7/−2는 규칙 갈래 R09와 합칠 때 겹칠 수 있다(작업 0에서 R09 쪽 그 줄들은 같았음). T185의 바르톨로 해시 줄 · `impact.psd1`의 `hand-art-data` · `TestChunks` D도 합칠 때 볼 줄.
