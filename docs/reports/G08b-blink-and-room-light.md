# 계획 G08b 보고 — 깜빡임 시범(피포) + 방의 빛과 먼지 (2026-12-13)

계획 `docs/plans/G08b-blink-and-room-light.md` v1 · 결정 7415~7424 · T866 · T867 · 가지 `tools-art`(작업 폴더 `C:\godot\bravi-arttools`) · 생성 0장. 검토: 1회차 tech APPROVE(차단 0), design은 해당 없음. 공용에 안 들었고 push 안 했다.

## 1. 한 일

| 커밋 | 내용 |
|---|---|
| `116e60e` | 계획 v1 |
| `a2b4ecd` C1 | 피포의 감은 눈 장 `assets/art/clients/blink/pippo.png` · 덮개 `docs/style/tools/blink-pippo.psd1` · MANIFEST 한 줄 |
| `4df117c` C2 | 깜빡임 — `scripts/ui/client_motion.gd` · `ambient_motion_data.gd` · `data/ambient_motion.tres` · `ambient_motion.gd`(주석 한 줄) · T866 |
| `17fddd3` C3 | 방의 빛과 먼지 — 새 `scripts/ui/room_motion.gd` · `scenes/ui/room_light.gdshader`, `scripts/day_ui.gd` 1줄, 데이터 칸, T867 |
| `fd51331` C4 | 녹화 도구의 덧칸 — `tests/motion_reel.gd` · `tests/run_motion_reel.ps1` |
| `7175aa1` C4b | 녹화 도구가 끝낼 때 장면을 뗌 |
| C5 | 문서: DECISIONS 7415~7424 · BACKLOG(G08-1 덧 · G08-3 닫음 · G08b-1 · 2) · PROGRESS · HANDOFF G 문단 · HANDOFF_BOARDS 판 S-G8 · 이 보고서 |

생긴 것: 피포가 0.12초씩 눈을 감는다(붙은 뒤 0.8~1.8초에 처음, 그 뒤 2.5~6초마다 — 파일 이름으로 씨를 둔 정해진 차례). 카운터 · 정산 · 폐점의 왼쪽 벽 끝(중심 (40, 450) · 반지름 240)에 촛불 빛 웅덩이가 밝기 3% 안쪽으로 일렁이고 그 안에 먼지 28점이 천천히 오른다. 설정의 "움직임"을 끄면 둘 다 멈추고, 테스트 · 헤드리스 찍기에서는 붙지 않는다.

## 2. 확인한 것 / 못 한 것

- `check.ps1`: C1 트리 2132a85 OK(UI 60 same), C2 트리 7babefe OK, C3 트리 eb30e17 OK(빠른 층 418, 걸음 · 상대 57 · 패턴 125 · UI 165 same), **`-Full` 트리 dfcfe13 OK**(빠른 층 418 + 통계 9, 걸음 넷 · 상대 57 · 패턴 125 · UI 165 same).
- 감은 눈 장: facetouch `-Verify` `outside_changed=0 · foreign_color=0 · allow_hits=other:0,protect:0`(안 446 화소), 눈 판정(sonnet) 다섯 물음 통과, `.import`의 `[params]`가 원 그림과 같음.
- 창 해시(verifier, 앞 116e60e → 뒤 fd51331을 이어 찍음): `counter-` 60장 · `settle,pair-,closing,result` 63장 모두 SAME.
- 위상 장: 고친 도구로 두 번 `RESULT: OK`(`counter` 다섯 · `counter-pair` 넷 + `blink,none`). 8초 녹화 `reel,counter,241,2` · `reel,counter-pair,241,0`(`%TEMP%\bravi-G08b\reel\`).
- probe: 0b(방 층 없음) 켬 16.90 · 16.89ms(짝 16.92) / 멈춤 16.67ms, V4 `-First on` 켬 16.87 / 멈춤 16.67, `-First off` 멈춤 16.86 / 켬 16.67. 가장 긴 150ms 프레임은 늘 앞 구간 — G08-3 닫음.
- 눈 판정(sonnet, 위상 장 여섯): 감은 눈 자연스러움 · 눈 밖 같음 · 상자 가장자리 선 · 번쩍임 없음 · 글과 얼굴을 가리는 것 없음. **멈춘 장에서는 빛 웅덩이와 먼지를 눈으로 구별하지 못했다** — 화소로는 그려진다(왼쪽 벽 화소의 60%가 바뀜 · 평균 4.9 · 가장 큰 32).
- 못 한 것: 실제 창에서 움직이는 모습(녹화와 판 S-G8의 사용자 눈으로 갈음 — 계획대로 playtester 없음), 정산 · 폐점 화면의 방 층을 창에서(위상 장은 카운터뿐 — T867이 차례만 봄), C4b 뒤 probe를 다시 돌리지 않음.

## 3. 계획과 다르게 한 것

- 덮개의 지우는 상자 · 눈꺼풀 선을 0a 초안에서 한두 줄 내림(눈썹 보호 상자와 겹침).
- 웅덩이 반지름 0c의 270 → 240(폐점 판에 안 잘리게).
- 계획에 없던 데이터 칸 `dust_color`(벽이 밝아 빛 색 먼지가 안 보임).
- C4b(도구의 종료 고침)가 더해짐. phase 줄 수 판정은 두 장면 다 5.
- 깜빡임 간격은 감음 시작에서 다음 시작까지로 잼.
- C3의 확인 한 번이 C3 · C4를 함께 봤다(C4는 Ignore 파일).

## 4. 사용자가 결정해야 할 것

- **판 S-G8**(`docs/HANDOFF_BOARDS.md`) — 녹화 둘을 보고 ① 숨 ② 서기 · 까딱임 ③ 까딱임의 축 ④ 피포의 깜빡임 ⑤ 방의 빛과 먼지. 기본값은 모두 "가"이고, 답이 없으면 기본값으로 이어 간다. ⑤는 멈춘 장에서 거의 안 보였으니 녹화에서 안 보이면 더 진하게를 고를 수 있다(BACKLOG G08b-1).

## 5. 다음 작업 제안

- G09(상대의 숨) — 로드맵 `docs/plans/G07-animation-roadmap.md`. 판 S-G8의 답은 G10이 값에 옮긴다.

검토 1회 · 최종 판정 tech APPROVE.
