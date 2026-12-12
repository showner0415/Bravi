# 계획 G08 보고 — 움직임의 틀 + 카운터 손님의 몸짓 (2026-12-12)

계획 `docs/plans/G08-ambient-frame.md` v1 · 결정 7400~7414 · 가지 `tools-art`(작업 폴더 `C:\godot\bravi-arttools`) · 생성 0장. 검토: 1회차 tech APPROVE(차단 0), design은 해당 없음(판정 · 의뢰 · 일정 0줄).

## 1. 한 일

| 커밋 | 내용 |
|---|---|
| `fd1b47a` C1 | 틀 · 설정 — `scripts/ui/ambient_motion.gd` · `ambient_motion_data.gd` · `data/ambient_motion.tres` · `scripts/settings.gd`(+32) · `scripts/ui/motion_setting_row.gd` · `settings_screen.gd` 한 줄 · `tests/ambient_motion_tests.gd`(T862 · T865) · `run_tests.gd` · `impact.psd1` · 계획 파일 |
| `5237658` C2 | `scripts/ui/client_motion.gd` · `scenes/ui/client_breath.gdshader` · `scripts/commission/counter.gd`(+3) · T863 · T864 · T865 [데이터] |
| `33f171a` C3 | `tests/motion_reel.gd` · `.tscn` · `tests/run_motion_reel.ps1` |
| `684e24c` C3b | 녹화 프레임 수 판정 |
| C4 | 문서: DECISIONS 7400~7414 · BACKLOG G08-1~5 · PROGRESS · HANDOFF G 문단 · 이 보고서 |

생긴 것: 카운터 손님의 숨(주기 4.2초 · 머리 3px) · 서기(0.35초 · 4px) · 까딱임(말이 흐를 때 1.8초마다) · 짝의 숨(반 주기 늦게). 설정 읽기 탭에 "움직임 켬 · 멈춤" 줄. 테스트 · 찍기에서는 문이 늘 잠겨 화소가 그대로다.

## 2. 확인한 것 / 못 한 것

- `check.ps1 -Turn arttools -Budget 450` OK — C1 트리 05d2b9a(빠른 층 414 + 통계 9), C2 · C3 트리 8c82c44(빠른 층 416, 걸음 smoke · counter · storygold · storygold100 same, 상대 57 · 패턴 125 · UI 165 same).
- 창 찍기 해시(verifier): `settle,pair-,closing,result` 63장 SAME. `duel-,settings,pause,select,menu,title,help` 45장 가운데 SAME 44 · DIFF 1(`settings-reading`, `settings-display`는 SAME). `counter-` 60장은 코드 앞 커밋 a497700을 같은 때 다시 찍은 것과 60장 SAME(몇 시간 전의 바탕과는 38장 DIFF, G08-1). `run_client_shots` 26장은 같은 코드끼리도 흔들려 뺌(G08-2).
- 고정 위상 장 여덟 `RESULT: OK`, 눈 판정(sonnet): k = 2에서 머리 · 모자가 통째로 3px 오름(y 320~380은 2px, 380~440은 1px, 440 아래 0), 카운터와 가린 아래는 그대로, 가장자리 흠 없음. 짝은 네 장 모두 흐림(밝기 평균 130.9 대 앞 손님 153), 짝의 숨은 k = 3에서만 보임(설계대로).
- 8초 녹화 둘: `reel-counter.avi` 35.9MB · `reel-counter-pair.avi` 40.0MB(각 271프레임).
- probe(창, counter): `probe,counter,on,623,16.060,142.830,18.823` · `probe,counter,off,1450,6.900,6.944,2.240`. 켠 구간 평균 16ms · 62fps, 멈춘 구간 7ms · 145fps(판정 없이 기록, G08-3).
- playtester(창, 1일차 손님 셋): 숨 3px · 주기 4.3초쯤 매끄러움 · 줄 · 틈 없음. 서기는 +2.6~3px 내려갔다 0.4초에 돌아옴. 까딱임은 말이 흐를 때만 · 간격 1.8초쯤. "멈춤"이면 8초 동안 한 픽셀도 안 움직이고 "켬"이면 쉼 자리에서 다시. 설정 줄은 읽기 탭 안에 들어감.
- 못 한 것: C3b 뒤 reel 모드를 다시 돌리지 않음(고친 것은 판정 한 줄, 녹화 파일은 이미 나옴) · 짝의 숨을 실제 창에서(못 만남, 녹화로 갈음) · 한 프레임짜리 튐(장 간격 0.2초로는 못 봄) · 버벅임의 체감 · `-Full`(7412 — G08 → G08b는 번호가 안 바뀜).

## 3. 계획과 다르게 한 것

- `settings.gd` 더한 줄이 상한 24가 아니라 32(빈 줄 · 주석 포함).
- T864의 "도는 트윈 0"은 끝없이 도는 트윈(`get_loops_left() == -1`)만 센다 — 카운터의 한 번짜리 트윈 5개가 원래 있다.
- `client_motion.gd`는 글 흐름의 클래스 이름 대신 `Node` + 신호 이름으로 잇는다(소리 갈래의 T6075가 그 이름을 쓰는 파일 목록을 지킴).
- `follow`가 흐름 노드가 유효하지 않으면 말함을 거짓으로 한다. 서기의 방향은 아래(+y).
- 녹화 도구의 AVI 프레임 수 판정을 240±1에서 240..(240 + 2 × fps)로 — 조용한 종료 동안 1초 안팎이 더 녹화된다.
- "움직임" 줄이 화면 탭이 아니라 읽기 탭으로(T862 [넘침] 실패, 0c의 갈림).
- 확인 도중 백그라운드로 넘어간 check가 시스템 메모리 부족으로 세 번 꺼져 다시 돌림(`BRAVI_CHECK_FG_SEC=480` · `-Budget 300`으로 전경 600초 안에 끊기게 함).
- 창 해시의 바탕을 코드 앞 커밋 재찍기로 바꿔 견줌(G08-1).

## 4. 사용자가 결정해야 할 것

- 없음(이 계획은 판을 열지 않는다). 판 S-G8(G08b 뒤)에 묶을 거리: 숨 · 서기 · 까딱임의 값, 까딱임의 축(G08-4).
- 녹화: `C:\Users\shown\AppData\Local\Temp\bravi-G08\reel\reel-counter.avi` · `reel-counter-pair.avi`.

## 5. 다음 작업 제안

- G08b(피포 깜빡임 시범 + 방의 빛과 먼지 — 로드맵 `docs/plans/G07-animation-roadmap.md` 4절). 작업 0에 G08-1(앞뒤 커밋을 이어 찍기) · G08-3(프레임 시간 다시 재기)을 넣는다.
