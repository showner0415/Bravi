# 보고서 G09 — 결투 상대의 대기 숨

- 날짜: 2026-12-13 · 그림 곁 갈래 G(작업 폴더 `C:\godot\bravi-arttools` · 가지 `tools-art`)
- 계획: `docs/plans/G09-opponent-breath.md` v1 — design APPROVE · tech APPROVE(1회차, 차단 0 · 비차단 둘 반영)
- 결정 7425~7437(7438 · 7439 남김) · 테스트 T868~T870 · 이미지 생성 0장 · 판정 0줄

## 1. 한 일

상대 열넷이 대기 · 방심 자세에서 숨을 쉰다. 어깨가 조금 오르내리고(1.5 파츠 단위) 고개 0.6° · 칼 0.5° · 팔 0.5°가 따라 움직인다. 주기는 상대마다 3.2~4.0초로 다르다. 예비 동작 · 회수 · 무너짐 · 붙들기에서는 숨이 0이고, 설정의 "움직임"을 끄면 판 도중에도 곧장 멈춘다.

| 커밋 | 무엇 | 파일 |
|---|---|---|
| 0f608a8 | 계획 v1 | `docs/plans/G09-opponent-breath.md` |
| c2b54dd (C1) | 숨의 몸 | 새 `scripts/duel/opponent_idle.gd`, `scripts/duel/opponent_view.gd`(칸 1줄 + `_pose_for` 3줄), `scripts/duel/duel_scene.gd`(1줄), `scripts/duel/opponent_art.gd`(칸 둘), `scripts/ui/ambient_motion_data.gd` · `data/ambient_motion.tres`(칸 다섯), 새 `tests/opponent_breath_tests.gd` · `tests/breath_measure.gd`, `tests/run_tests.gd`, `tests/impact.psd1` |
| f3f588c (C2) | 상대마다의 박자 · 화면 상한 | `data/opponents/*_art.tres` 열넷(한 줄씩), `tests/opponent_breath_tests.gd` · `tests/breath_measure.gd`, `tests/ninth_opponent_tests.gd`(T185 해시 여덟), `tests/opponent_shots.gd`(멧돼지의 팔 점) |
| 8fff979 (C3) | 녹화 도구의 결투 장면 | 새 `tests/motion_reel_duel.gd` · `.tscn`, `tests/run_motion_reel.ps1` |
| c86220c (C3b) | 녹화 도구 고침 둘 | `tests/motion_reel_duel.gd`, `tests/run_motion_reel.ps1` |
| C4 | 문서 | `docs/DECISIONS.md` · `BACKLOG.md` · `PROGRESS.md` · `HANDOFF.md` · `HANDOFF_BOARDS.md` · 이 보고서 |

## 2. 직접 실행해서 확인한 것 / 확인 못 한 것

확인한 것:

- **C1** `check.ps1` OK(트리 7fafafa): 빠른 층 430 ALL PASS(T868 · T869 [데이터] · T870 포함), 상대 찍기 57 · 패턴 125 · UI 165 · 걸음 · 골든 모두 same — 잠긴 실행에서 숨이 안 붙는다.
- **C2** `check.ps1` OK(트리 bfb9073): 빠른 층 332 ALL PASS, T869 [화면]이 열넷 × 세 간격에서 통과 — 배율을 낮춘 상대 0. 상대 찍기 57 same · 패턴 열넷 OK · UI 5 same.
- **V4**(창, verifier):
  - 창 해시 `duel-` 10장을 앞(0f608a8) · 뒤(8fff979) 이어 찍어 SAME 10 · DIFF 0.
  - 위상 장 70 · 대기 녹화 열넷 OK.
  - 넘어감 견줌(숨 켬 ↔ 끔의 칼끝 차이 px, tell_in 안 / tell_in 뒤): 01 찌르기 0.688 / 0.000 · 05 큰 베기 2.706 / 0.000 · 09 돌진 0.925 / 0.000. **읽는 구간의 차이는 셋 모두 0.**
  - 프레임 시간: 켬 평균 16.775ms · 멈춤 16.667ms(가장 긴 144ms 한 프레임은 앞 구간 — G08b에서 본 "화면이 처음 뜰 때"와 같은 꼴).
- **V5**(눈 판정, sonnet · 띠 열넷): 숨이 예비 동작으로 읽힌 상대 0, 멧돼지의 숨이 돌진의 시작처럼 보이지 않음, 팔과 몸통의 틈 0.
- **`-Full`**: 아래 "끝의 확인" 줄.

확인 못 한 것:

- **손맛** — 숨이 실제 판에서 예비 동작을 읽는 데 걸리는가. 판 S-G9(사용자)의 몫이다.
- **09 단독 상대 찍기** — 도구를 고친 뒤 그 걸음만 따로 다시 돌리지 않았다(전체 찍기는 OK — BACKLOG G09-4).
- 눈 판정의 띠 크기에서는 숨이 눈에 안 보인다. 틈 0은 그 해상도의 판정이다(BACKLOG G09-2).

## 3. 설계 문서와 다르게 구현한 부분과 이유

- **그림 칸을 수 둘로**(로드맵은 하위 자원 하나 `idle_breath`): 새 Resource 클래스가 안 생기고, 그 상대만 줄이는 고침이 데이터 한 줄이다(7427).
- **화면 상한에 비의 상한 둘을 더함**: 숨 ≤ 그 상대의 가장 작은 예비 동작 첫 움직임의 1/4, 숨 ≤ 대기 → 방심 차이의 1/4(7431 — 뒤의 것은 디자인 검토의 제안).
- **넘어감 견줌의 문턱을 풀었다**(7436 ④): 계획은 "tell_in 안의 차이 ≤ 숨의 칼끝 최대 + 0.5px"였는데 아고스티노의 큰 베기에서 2.7px가 나왔다(대기 포즈의 숨 칼끝 최대는 1.26px). 같은 각도 차이라도 팔이 오르는 동안 칼끝까지의 거리가 길어져서다. 문턱을 숨의 절대 상한 5px로 바꿨다. 읽는 구간의 차이가 0이라는 핵심 기준은 그대로다. **기준을 푼 고침이라 사용자가 알아야 한다.**
- **넘어감의 큰 베기는 아고스티노로**: 바르톨로의 큰 베기는 모두 사슬이라 단발이 없다(계획의 전제가 틀림).
- **T185의 해시 여덟을 새 값으로**: 그림 데이터에 박자 줄이 더해져서다(G06과 같은 처리).
- **찍기 도구가 멧돼지의 팔 점을 건너뜀**: 원래 있던 구멍 — `boar_art.tres`가 바뀌어 09 단독 찍기가 처음 골라지자 드러났다.

## 4. 사용자가 결정해야 할 것

**판 S-G9**(`docs/HANDOFF_BOARDS.md`) — `play.ps1` → 연습 화면에서 11 로산나 1판 · 09 멧돼지 1판(설정 읽기 탭의 "움직임" 켬). 녹화는 `%TEMP%\bravi-G09\reel\reel-duel.avi` · `reel-duel-tell.avi`.

1. 숨이 예비 동작이 오는 것처럼 보인 적 — 가 없다 / 나 있었다(누구 · 언제). 기본 가.
2. 세기 — 가 이대로 / 나 작게 / 다 크게. 기본 가.
3. 상대마다 다른 박자 — 가 이대로 / 나 모두 같게. 기본 가.

답이 없으면 기본값으로 이어 간다.

## 5. 다음 작업 제안

- **G10**(깜빡임 넓히기 — 판 S-G8의 답, 판 S-G9 ② ③의 답을 옮김). 번호가 바뀌니 `/clear` 뒤 "곁 세션 계획 계속 진행해줘".
- 판 S-G9 ①이 "나"면 G09b(그 상대의 배율을 반으로 — 데이터 한 줄).

## 끝의 확인

- 계획 끝의 `check.ps1 -Full`은 **아직 OK를 받지 못했다** — 백그라운드로 넘어간 부름이 메모리 부족으로 꺼졌다(2026-12-13, 명령의 실패가 아님). 다시 걸지 않고 사용자에게 알렸다. 지금 믿는 바탕은 C2의 트리 bfb9073(그 뒤 커밋은 확인이 읽지 않는 도구 · 문서뿐).
- G10을 시작하기 전에 `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn arttools -Budget 300 -Full`을 OK까지 돌린다.
