# G13 — 움직임 점검 보고서 (2026-12-14)

계획 `docs/plans/G13-motion-audit.md` v1.1 · 그림 곁 갈래 G의 끝 · 결정 7485~7494b · 게임 코드 0줄 · 생성 0장.

## 1. 한 일

- **C1(f0e35e3)**: `tests/ambient_motion_tests.gd`만 — `list()` 한 줄 + 상수 약 22줄 + 함수 14개 약 190줄(T874). 계획 커밋 d79333f.
- **V1**: verifier가 창 모드 probe로 프레임 시간을 쟀다.
- **C2(문서)**: `docs/STYLE_BIBLE.md` 15절 끝에 덧글(굵은 머리 + 번호 목록 일곱, 평문) · `docs/style/tools/README.md`(`propcut.ps1` 줄 + `run_motion_reel.ps1` 안내) · `docs/BACKLOG.md` G13-1~4 · `docs/HANDOFF_BOARDS.md` 판 S-G13 · `docs/DECISIONS.md` 7485~7494b · `docs/PROGRESS.md` · `docs/HANDOFF.md` · `docs/plans/G07-animation-roadmap.md` G13 줄 · 이 보고서. `assets/MANIFEST.md`는 0줄.
- **MANIFEST 센 수**: 감은 눈 `assets/art/clients/blink/` PNG 19 = MANIFEST 줄 19. 무대 `assets/art/stages/` 장 16(무대 본 그림 4 · `_base` 4 · `props` 4 · `air` 4) = MANIFEST 줄 13(`air` 넷은 한 줄에 묶임). 빠짐 0.

## 2. 확인한 것 / 못 한 것

- **T874(7494a)**: PASS, `T874 total ms,1411`. 주인 여덟(카운터 손님 · 짝 · 정산 손님 · 방(카운터) · 방(정산) · 상대 · 무대 층 · 물체)이 모두 켬 180걸음 안에 움직였고 `MotionOff` 뒤 정착 30 · 멈춤 120걸음에서 멈춤 · 쉼. `deferred` 0, 소스 훑기는 문을 읽는 파일 여섯 · 붙이는 파일 넷이 표와 같음. 멈추지 않는 주인 0, 7487의 문은 안 지남(C1b 없음). check OK 트리 2af0fe1(조각 D fast 11 PASS).
- **V1(7494b)** 창 모드 probe 넷 모두 `RESULT: OK`. 띠 값((켬 − 멈춤)의 두 순서 평균, 프레임 평균 / `TIME_PROCESS`, ms): counter-pair 0.066 / −0.208 · alley 0.004 / 0.291 · court 0.011 / 0.084 · piazza 0.028 / 0.670 · dock 0.039 / 0.507 — 모두 1.0 아래로 통과, 다시 재기 0. 켬의 절대 평균은 모두 17.0ms 아래(20ms 문 안). 먼저 잰 구간이 순서와 무관하게 무겁다(가장 긴 프레임 125~148ms · stage의 `TIME_PROCESS` 33~37ms — 창이 처음 뜰 때의 탓, 7424 · 7462와 같은 꼴). 정산은 카운터 쪽 값으로 갈음.
- **V1 줄 스물**:

```
P1 probe,counter-pair,on,589,16.983,148.380,17.719
P1 probe,counter-pair,off,600,16.667,16.667,16.734
P2 probe,counter-pair,off,594,16.851,143.936,18.131
P2 probe,counter-pair,on,600,16.667,16.667,16.731
P3 probe,stage-alley,on,589,16.998,136.148,37.369
P3 probe,stage-alley,off,600,16.667,16.667,16.762
P3 probe,stage-court,on,594,16.843,137.610,33.881
P3 probe,stage-court,off,601,16.666,16.666,16.728
P3 probe,stage-piazza,on,593,16.877,133.327,33.195
P3 probe,stage-piazza,off,601,16.666,16.666,16.756
P3 probe,stage-dock,on,594,16.862,124.995,33.390
P3 probe,stage-dock,off,601,16.666,16.666,16.781
P4 probe,stage-alley,off,589,16.990,141.966,36.837
P4 probe,stage-alley,on,600,16.667,16.667,16.812
P4 probe,stage-court,off,595,16.821,140.745,33.760
P4 probe,stage-court,on,601,16.666,16.666,16.774
P4 probe,stage-piazza,off,595,16.822,133.327,32.518
P4 probe,stage-piazza,on,600,16.667,16.667,17.418
P4 probe,stage-dock,off,596,16.786,140.742,33.014
P4 probe,stage-dock,on,600,16.667,16.667,17.418
```
  (줄 = `probe,장면,켬/멈춤,프레임 수,평균 ms,가장 긴 ms,TIME_PROCESS 평균 ms`)
- **check027**: C2 앞 `V5 checked 820 lines · heads 0 fences 0`, `V7 checked 91 paths · missing-count 0`, `V8 sections ok True · sub13 ok True`, `V9 missing-count 0`. 뒤: `V5 checked 830 lines`(더한 열 줄)만 다르고 나머지 줄은 글자까지 같다(머리 0 · 빠진 경로 0 · 절 번호 그대로).
- **`-Full`**: `check.ps1 -Full` OK — 트리 86acd22(fast 426 · stats 9 ALL PASS, smoke · counter 23 · storygold 42 · storygold100 · 상대 57 · 패턴 125 · UI 165, 부름 둘 — 7494c). `-Full`은 바탕과의 견줌 칸이 n/a라 찍기 SAME은 게임 코드 0줄로 갈음했다.
- **확인 못 한 것**: 창에서의 체감(판 S-G13 — 사용자).

## 3. 계획과 다르게 한 것

- 주인 수는 **여덟**이다(계획 본문의 "일곱"은 센 수가 어긋난 것, 표의 줄은 여덟).
- 폐점의 방 줄은 더하지 않았다 — BACKLOG G13-4.
- 방 · 무대 층 · 물체의 쉼은 `visible` 거짓(물체는 무대 그림이 원 그림으로 돌아옴까지)만 단언하고 `t_now`는 정착 끝값과 같음으로 봤다.
- 상대의 표시 시각은 `return_time + 5`(검토 T1).
- README의 `propcut.ps1` 인자 칸은 계획 문구가 아니라 `propcut.ps1` 머리의 `param`을 따랐다.

## 4. 사용자가 결정할 것

- **판 S-G13**(`docs/HANDOFF_BOARDS.md`): 가 끝 / 나 아직 멈춰 보이는 곳 — 기본 가, 답이 없어도 닫는다.
- **G13 뒤의 다음**(로드맵 G07이 여기서 끝난다): ① G06b(다른 상대의 쳐내진 팔) ② G02-1(`partsclient.ps1`을 다른 상대로 확인) ③ 2막 그림 꾸러미 100b~ ④ BACKLOG G13-1~3 ⑤ 갈래 G를 쉼.
- 판 S-G9(상대의 숨)가 열린 채다.

## 5. 다음 작업 제안

메인의 추천은 ③(2막 그림 꾸러미)이 뼈대 가지의 099를 받아야 시작하니 그 전에는 ① G06b.

검토 2회 · v1 REVISE(T1) → v1.1 APPROVE(tech), design 해당 없음.
