# 계획 G03 보고 — 부두 무대 그림 (2026-12-12)

계획 `docs/plans/G03-dock-stage.md` v1.1 · 결정 7345~7356 · 가지 `tools-art`(작업 폴더 `C:\godot\bravi-arttools`). BACKLOG 057-1의 그림 몫.

## 1. 한 일

| 커밋 | 내용 |
|---|---|
| `1f64b59` C0 | 계획 v1.1 |
| C1 | 견본 스케치 `docs/style/samples/G03-dock.html` · 명세 · 바이블 6절 "야외 넷" · 프롬프트 `docs/style/prompts/G03-S1a-stage-dock.txt` |
| `4a3022d` C2 | `assets/art/stages/dock.png`(1920×1080) · `.import`, `data/stages/dock.tres`, `docs/style/basis/stage-dock.png` · `basis/README.md`, `assets/MANIFEST.md`, `docs/style/GENERATION.md`, `tests/stage_tests.gd` · `opponent_shots.gd` · `run_opponent_shots.ps1` · `feel_shots.gd`(트리 1789cb2) |
| C3 | 문서: DECISIONS 7345~7356 · 바이블 2절 기준 이미지 표 · 74행 손질 줄 · 399행 부두 값 · 명세 같은 줄 · BACKLOG(057-1 줄 끝 · G03-1~3) · PROGRESS · HANDOFF G 문단(앞 문단은 HANDOFF_HISTORY로) · 이 보고서 |

경위: 사용자 선택창 "부두 무대 그림" → 판 S0 스케치(굳은 확인 넘김, 돛대 · 기중기가 십자가 · 교수대로 읽혀 두 번 고쳐 구움) → 생성 2장(a · b, `gpt-6.2-sol` · `high`, 상한 4 가운데 2) → 굳은 확인 · 찍기 · 눈 판정 → 판 S-P 사용자 "b". 다시 그리기 0.

## 2. 직접 실행해서 확인한 것 / 확인 못 한 것

- 작업 0 ③: 세 무대 조용한 구역 L 평균 뒷골목 0.043 · 안뜰 0.057 · 광장 0.050, 창 [0.033, 0.067] · 95번째 ≤ 0.092 · 밝은 가장자리 ≤ 0.803% · 띠 0. 광장의 신호 구역이 이 계획의 1280 장으로 96화소(0.010%)라 H5 문턱은 "96화소 이하".
- 고른 장 b: 상자 x 0 · y 80 · w 1536 · h 864(원본에 회색 띠 없음), SHA-256 871A69C8A7ED37E81A2E36B132995184E475FC7F101EA92A00D6669A61FDBB1A, ⓑ 0.056 · 0.066, ⓒ 0.007%, H5 0화소, H11 0, K1 49,43,32, K5 0.0644, 되줄여 견줌 평균 0.46 · 99번째 8. 버린 장 a: 0.054 · 0.066 · 0% · H5 3화소(굳은 확인은 넘김).
- 찍기: 코르넬리아(후보 a · b 각각) · 로렌초 · 멧돼지 모두 `RESULT: OK (OPPONENT SHOTS OK 28, error lines 0, warning lines 0)`. 판 V-stage 눈 판정 PASS(윤곽 · 상태 색 · 선과 칼끝이 광장보다 나쁘지 않음, 로렌초의 노랑 조준 테두리 읽힘).
- `check.ps1 -Turn arttools -Budget 450` → `CHECK: OK [3m26s]`(테스트 58개 ALL PASS, opponent 57 OK, ui 10 same). `-Full` → `CHECK: OK [7m10s]`(트리 1789cb2 — smoke · counter · storygold · storygold100 · opponent · pattern OK, ui 165장 가운데 `closing-result-apprentice-full` 한 장만 `diff 2`, BACKLOG G03-2).
- 못 한 것: H6 · H7(`lum.ps1 -Rects`에 줄이 없어 조용한 구역 값으로 대신 봄 — G03-3). 멧돼지의 조준 테두리 장은 테두리가 안 보여 판정 불가(손 부위가 없는 상대라 부두의 문제가 아닌 것으로 보임, 광장 장과 견주지는 않았다). 게임 창의 실제 결투(부르는 의뢰가 아직 없음). 환경음은 광장을 빌림(7352).

## 3. 계획과 다르게 한 것

- 판 S-P의 판(`board-SP.html`)은 새 sonnet 대신 메인이 HTML로 짰다(이미지를 읽지 않고 경로만).
- 굳은 확인의 눈 판정을 재기와 같은 sonnet이 했다(후보마다 한 장).
- 띠 행 재기 대신 "띠 없음" 확인 뒤 가운데 상자.
- H5 문턱을 계획 글의 0.006%가 아니라 이 계획의 1280 장으로 잰 96화소(0.010%)로 못 박음.
- 작업 2의 프롬프트는 `Colors:`의 C-ST2 문장만 바꾸고 뒤 두 문장은 본보기 그대로.
- 검토 2회: tech REVISE(T1 · T2) → APPROVE, design 해당 없음.

## 4. 사용자가 결정해야 할 것

- 메인이 대신 고른 것의 되돌리기 여부(계획 152행): 부두의 꼴(7347), 새 색 없음(7348), 같은 프롬프트 두 장(7349), 굳은 확인의 자(7350), 환경음 광장 빌리기(7352), T72의 INFO 줄(7353).
- 고른 b의 약한 거슬림 둘: 오른쪽 건물 모서리의 가는 빗금, 먼 물가의 뾰족한 탑 둘. 거슬리면 알려 주면 `Change:` 한 줄로 다시 그린다(상한 4 가운데 2 남음).
- MANIFEST 상태 `generated` → `final` 판정.
- 뼈대 세션이 판단할 `lace_1` · `lace_3`(곳 말 없음)의 무대.
- 알림 — 이 가지는 공용에 안 들었고 push 안 했다.

## 5. 다음 작업 제안

뼈대 세션(`C:\godot\bravi-096e2`)에 넘길 것(공용에 합친 뒤, 줄 번호는 그 트리에서 Grep으로 다시 본다):

| 의뢰 | 지금 무대 | 제안 |
|---|---|---|
| `variants/swarm_customs.tres`(분봉, 코르넬리아) | 안뜰 | 부두로 — 7행 path `court.tres` → `dock.tres`(id `5_stage` 그대로) |
| `variants/spice_armband.tres`(완장) | 뒷골목 | 부두로 — 7행 `alley.tres` → `dock.tres` |
| `variants/customs_boots.tres`(장화, 로렌초) | 광장 | 부두로 — 7행 `piazza.tres` → `dock.tres` |
| `chains/lace_1.tres` · `lace_3.tres` | 안뜰 · 광장 | 뼈대가 판단(부두가 맞을 수 있음) |
| `dance_booth` · `customs_dice` · `count_toll` · `draper_apron_s1_*` · `veteran_3` · `guild_matteo` · `hearing_anselmo` · `lace_2` · `lace_4` | — | 그대로 |

- 함께 고칠 것: `tests/stage_tests.gd` `ASSIGNED`(바꾼 판마다), 결정 966의 무대 수 문장(광장 11 · 뒷골목 10 · 안뜰 7 → 새 셈)은 새 결정 줄로, BACKLOG 057-1 닫음. 바꾼 뒤 T72의 `INFO … dock.tres`가 사라지는지 본다.
- 확인만: 그 셋의 UI 장은 `counter-*`뿐이라 무대가 바뀌어도 SAME, 골든은 무대를 적지 않는다.

다음 G 계획은 정해진 것 없음(결정 번호 7357부터). 남은 몫: BACKLOG G03-1(소리) · G03-2(찍기) · G03-3(도구).

검토 2회 — tech REVISE(T1 · T2) → APPROVE, design 해당 없음.
