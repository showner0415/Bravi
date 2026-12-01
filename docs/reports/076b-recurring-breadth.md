# 계획 076b 보고서 — 되풀이의 폭(되풀이 의뢰인 여섯 × 베아트리체 · 굴리엘모)

계획 `docs/plans/076b-recurring-breadth.md` v1(두 검토 1회차 승인 — 차단 0), 결정 2087~2096, 테스트 T409. 2026-12-02 끝.
커밋: 작업 0 `83fda82` · C1 `f12c1de` · C2 `7d99508` · C3(문서). 구현 worktree `C:\godot\bravi-076`(가지 `story-076b` — 공용 `stage6-content`에 빨리 감기로 들었다).

## 1. 한 일

- **새 되풀이 판 여섯**(`data/commissions/variants/`, 자세 7 · 3):

| 파일 | 의뢰인 | 상대 | 조건 |
|---|---|---|---|
| `draper_apron` | 포목상 에밀리오 | 07 굴리엘모 | 몸통 · 유효타(스침 0 · 다른 부위 −30) |
| `bet_head` | 노름꾼 가스파로 | 07 굴리엘모 | 머리 |
| `dance_shove` | 무용 교사 오르솔라 | 07 굴리엘모 | 칼 든 팔 |
| `sister_hat` | 바르톨로의 누이 이네스 | 06 베아트리체 | 모자(`opponent_wears_hat`) |
| `milliner_hold` | 모자 가게 클라라 | 06 베아트리체 | 받아 주기(막기 6 · 먼저 댄 칼 −55) |
| `usurer_hand` | 대금업자 비토리오 | 06 베아트리체 | 칼 든 손 |

- **꼬리 판 일곱**(`data/days/tail_1~7`): 판마다 의뢰인 여섯이 하나씩, 앞 셋에 06이나 07, 져 주기는 앞 셋 밖. 앞 셋의 상대 — tail_1 06·01·02 · tail_2 07·06·02 · tail_3 06·03·07 · tail_4 06·07·02 · tail_5 07·01·03 · tail_6 07·01·06 · tail_7 07·03·02.
- **머리 날 파일 여덟**(`day_15 · 17 · 21 · 24 · 27 · 30 · 32 · 37`): 머리 + 그날 꼬리 − 머리 의뢰인.
- **테스트**:
  - `week2_frame_tests.gd`: `THIN_FILTERED_DAYS`와 그 갈래를 지웠고, 새 **T409**(꼬리 판의 폭, 어김 단언 넷)를 더했다.
  - `story_tables.gd`: `CROSSOVER` 8 → 10줄. 머리 주석도 고쳤다.
  - 명단 셋(`second` · `sixth` · `seventh_opponent_tests`), `PORTRAITS`(`counter_art_tests`) · `ASSIGNED`(`stage_tests`).
  - `verify.ps1`: 새 단계 열넷 `wide*`.
  - 100일 골든 셋을 다시 썼다.
- **사다리(C2)**: `milliner_hold` `blocks_needed` 8 → 6.
- **문서**:
  - `docs/DECISIONS.md`: "계획 076b" 절.
  - `docs/rules/day-and-reputation.md`: 꼬리 판 줄.
  - `docs/rules/commissions.md`: 자세 칸 줄.
  - 로드맵 074: 076b "끝", 까닭 표 한 줄, 2012 절 한 줄.
  - `docs/BACKLOG.md`: 076-2 닫음.
  - `docs/HANDOFF_BOARDS.md`: R5c-4 "076b 뒤", S-K-3 "076b 뒤 볼 거리".
  - `docs/PROGRESS.md` · `CLAUDE.md` 9장 · `docs/HANDOFF.md`.

## 2. 직접 실행해서 확인한 것 / 확인 못 한 것

모두 verifier가 돌렸다(메인은 Godot를 돌리지 않았다). 결과 파일은 `%TEMP%\bravi-076b\`에 있다.

- **tests 309 ALL PASS**: 조각 D 78 · C 82 · B 65 · A 84. C1 뒤와 C2 뒤에 두 번 돌렸다. T409 · T406 · T238(10줄) · T404 · T408은 PASS다. **조각의 초는 출력에 찍히지 않아 재지 못했다**(완료 기준 5의 "283초의 1.5배 안"은 확인 못 함).
- **골든**:
  - OLD14 42일 골든 셋은 SAME이다(storygold · nostory).
  - 100일 골든 셋을 다시 썼다. 처음 다른 줄은 셋 다 15일차다. 예: `walk,always,15` — 옛 줄은 `dojo_1|first_blood|legs_only`, 새 줄은 `dojo_1|usurer_hand|first_blood`.
  - 그 뒤 `storygold100`은 SAME이다.
- **스모크 · 저장 도구**: 스모크 OK, 저장 도구 일곱 `RESULT: OK (written, not started)`.
- **UI 147**:
  - C1 뒤(V0 견줌): SAME 142 · DIFF 5. DIFF 다섯은 받아들이기로 한 연습 화면 장 그대로다 — `select` · `select-story` · `select-spare` · `select-bastiano` · `select-posture`.
  - sonnet 판정은 "바뀐 것은 의뢰 쪽 수 1/9 → 1/11뿐, 종합 OK"다. `select-story`에서 첫 카드의 포커스 테두리 하나가 달라 보이는데, 목록과 상관없는 찍는 순간의 차이로 본다.
  - C2 뒤(C1과 견줌): SAME 147 · DIFF 0.
- **걷기**(실제 일정, 손 여섯, V0과 나란히):
  - 늘 해냄 · 늘 거절 · 실패 손의 `band` · `bandend` · `walkvia` · `walkchain` · `walkgap` 줄은 0줄 바뀌었다. 장 첫날 다섯과 엔딩도 076 그대로다.
  - 반반 손만 바뀌었다:

| 줄 | V0 | V1 |
|---|---|---|
| 2장(띠 26~32) | 34일차 LATE | 24일차 EARLY |
| `walkvia` hearing · scar | `latest` | `gates` |
| `walkratio,15-34` | 8 | 9 |
| `walkratio,35-54` | 4 | 3 |

  - 까닭: 앞 셋의 되풀이 판이 바뀌어 반반 손이 맡는 판의 평판이 달라졌고, 2장 문이 일찍 찼다. 장 판이 앞 창으로 옮겨 `walkratio`도 그만큼 옮겼다. `band,half+halfb`는 V0 · V1 모두 NO다.
- **봇 판 V2**(6단, 60판):

| 단계 | 평균 | 끝 | 100점 | 띠 | 견줌(076, 같은 상대 · 단) |
|---|---|---|---|---|---|
| `wideapron` | 70.7초 | 조건 종료 60 | 60 | (가) 안 | `father2` 07 첫 피 70.7초 |
| `wideapronwrong` | 64.7초 | 조건 31 · 패배 29 | 31 | (나) 안 | |
| `widehead` | 70.9초 | 60 | 60 | (가) 안 | |
| `wideheadwrong` | 64.8초 | 31 · 29 | 31 | (나) 안 | |
| `wideshove` | 48.3초 | 60 | 60 | (가) 팔 안 | `father1` 02 팔 48.0초 |
| `wideshovewrong` | 50.4초 | 43 · 17 | 43 | (나) 안 | |
| `widehat` | 66.8초 | 60 | 60 | (가) 안 | `dojo2` 06 다리 66.4초 |
| `widehatwrong` | 64.2초 | 39 · 21 | 39 | (나) 안 | |
| `widehold` | 82.1 → **77.2초** | 60 | 60 · 채운 판 60 | (마) 밖 → 사다리 한 걸음 뒤 안 | |
| `wideholdwrong` | 69.0초 | 34 · 26 | 34 | (바) 안 | |
| `wideholdrash` | 66.3초 | 60 | 19 · 부분 25 · 0점 16 | 수만 | |
| `widehand` | 45.1초 | 60 | 60 | (가) 안 | |
| `widehandwrong` | 46.1초 | 53 · 7 | 53 | (나) 안 | |
| `widehandnaive` | 66.8초 | 60 | 60 | 수만 | |

  - 시간 초과는 모든 단계에서 0이다.
  - `wideholdwrong` · `wideholdrash`는 C2 뒤에 다시 잰 수다(C2 앞은 33 · 27 / 13 · 22 · 25).
- **확인 못 한 것**:
  - 손맛(076c 끝 판의 몫).
  - 판 R5c의 답 뒤 06의 버릇 값(그 계획의 몫).
  - tests 조각의 초.
  - V2 출력의 한글 칸이 코드 페이지 탓에 깨져 숫자만 읽었다. 판정에 쓴 숫자 칸은 멀쩡하다.

## 3. 설계 문서와 다르게 구현한 부분과 이유

- 실행 중 바꾼 것은 없다.
- `bet_head` 사연의 끝 문장은 디자인 검토의 권고대로 "다른 데를 먼저 베면 값을 깎겠소"로 바꿨다. 초안의 "판이 무르게 되오"는 채점(판을 깨지 않고 −30)보다 센 말이었다.
- 구현자가 고른 것:
  - 못 해냄 · 부분 한마디는 구현자가 썼다(2094의 규칙 — 숫자 · 큰따옴표 · 화면 말 없음).
  - T409 어김 단언의 사본 날은 구현자가 골랐다(30일차 꼬리 차례 바꿈 · 17일차 앞 셋에 `throw_bet`).
- W1(15일차 넘게 실제 일정을 걷는 테스트의 떨어짐)은 0건이었다. 구현자가 찾은 기대 줄은 `story_tests.gd` `_first_seen`과 그것을 쓰는 T253 ④(앞 셋의 상대가 처음 서는 날)뿐이고, 둘 다 PASS했다.

## 4. 사용자가 결정해야 할 것

- **없다**(계획을 막는 것). 메인이 대신 고른 것:
  - 2087 폭.
  - 2088 상대를 06 · 07로. 장의 열쇠 상대와 멧돼지는 버렸다.
  - 2091 꼬리 판의 차례.
  - 2092 `THIN_FILTERED_DAYS` 지움.
  - 2094 칸 · 글.
  - 2095 (가) 연습 화면 장의 DIFF.
- 판에 더한 것(076c 끝 손맛 판에서 함께 본다):
  - **S-K-3 "076b 뒤 볼 거리"**: 늦은 날 되풀이에 베아트리체 · 굴리엘모가 서는데 같은 얼굴이 거슬리는가. 되돌리기는 의뢰 파일 여섯 · 꼬리 판 · 표 넷이다.
  - **같은 곳**: `usurer_hand`를 가운데 줄로 받아도 봇이 100점 60이다. 손 노리기가 쉬운가.
  - **R5c-4 "076b 뒤"**: 판 R5c의 답으로 06이 바뀌면 `widehat*` · `widehold*` · `widehand*`를 다시 잰다.

## 5. 다음 작업 제안

- **076c**(⑤ 강 위의 염색장 · 첫 창 채움 · 첫 재미 판): 로드맵 074의 076c 줄. 15~34일차 손으로 짠 판 30%, 33~36일차의 머리, 반반 손의 `band,half` · `walkvia latest 0`(이번에 hearing · scar는 `gates`가 됐다), 끝에 사용자 손맛 판(저장 20 · 25 · 30일차). 06 · 07을 상대로 쓰는 한 번뿐인 판에는 `CROSSOVER` 줄이 필요하다(2089).
- 정리 거리(사용자에게 물음): 다 쓴 worktree `C:\godot\bravi-076`(가지 `story-076` · `story-076b`)과 옛 `.claude/worktrees/agent-*` 둘을 지워도 된다.

검토 라운드 1회 — design APPROVE · tech APPROVE(차단 0, 권고 하나 반영).
