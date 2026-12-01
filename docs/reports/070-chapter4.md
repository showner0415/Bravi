# 계획 070 보고서 — 4장 「다친 손」을 실제 일정에 켰다

계획 `docs/plans/070-chapter4.md` v3. 결정 1830~1842 · 1842a~j(`docs/DECISIONS.md` "2026-12-01 — 계획 070"). 커밋: 계획 `baeaf4b` · v3 `62c635a`, C1 `b3578c0`, C1b `56670b9`, C1c `66c7786`, C2 `9bc9512`, C3(문서).

검토: 2회(1회차 디자인 APPROVE · 기술 REVISE T1 → v2, 2회차 기술 APPROVE · 디자인 이전 승인 유지). 실행 중 T238이 걸려 사용자 답 U1로 v3(다시 검토하지 않음). 최종: 실행 완료.

## 1. 한 일

- **4장 「다친 손」**(id `scar`): 열쇠 옛 결투사 니노의 **칼 든 손 · 스침도 × 바스티아노**(뒷골목, 손등에 가져가지 않는 줄 하나, 그 밖에는 스치지도 않는다), 곁 길드장의 아들 마테오의 **받아 주기 × 코르넬리아**(4장 첫날 + 2, 조례대로 청한 관리의 칼을 먼저 대지 않고 다 받아 준다). 문턱 평판 16 · 3장 뒤 해낸 일 4 · 날 13 · 뜸 3. 갈래 `page`(3장을 해낸 가게 — 니노가 장부 한 쪽을 짚는다) → `base`. 앞 장의 끝을 읽는 갈래가 실제 데이터에서 처음 돈다.
- 판의 값: 열쇠 자세 7 · 3 → **9 · 4**(사다리 두 걸음 — 바스티아노 제 값), 곁 받아냄 8 · 자세 6 · 3 · 감점 45(3장 곁의 사다리 뒤 값에서 시작, 띠 안이라 사다리 0). 4장 띠는 40~80초로 고쳤다(결정 1838).
- 봇 단계 아홉(`nino4` · `nino4wrong` · `nino4naive` · `nino4tiers` · `nino4parry` · `matteo4` · `matteo4wrong` · `matteo4rash` · `matteo4tiers`), 테스트 T259(4장 데이터) · T260(실제 일정의 3장 → 4장), UI 새 장 아홉, 스모크 4장 다리, 저장 도구 `-Chapter 4` · `-Base`.
- 바꾼 파일:
  - 새 데이터 다섯: `data/story/chapter_04.tres` · `data/tales/scar_nino.tres` · `data/tales/guild_matteo.tres` · `data/commissions/story/scar_nino.tres` · `data/commissions/story/guild_matteo.tres`.
  - 일정: `data/day_schedule.tres`.
  - 테스트: `tests/chapter_tests.gd` · `story_tests.gd` · `story_screen_tests.gd` · `tenth_opponent_tests.gd` · `second_opponent_tests.gd` · `third_opponent_tests.gd` · `eighth_opponent_tests.gd`, C1의 목록 테스트.
  - 도구: `tests/verify.ps1` · `ui_shots.gd` · `run_ui_shots.ps1` · `day_smoke.gd` · `story_save.gd` · `story_save_main.gd` · `tools/play-story-ch1.ps1`.
  - 골든: `tests/golden/story_walk_42.txt`.
  - 문서: DECISIONS · BACKLOG · PROGRESS · HANDOFF · HANDOFF_BOARDS · `docs/rules/commissions.md` · `day-and-reputation.md` · `workflow.md` · CLAUDE.md 9장 한 줄 · 이 보고서.
- 게임 스크립트(`scripts/`) 0줄, 상대 파일 0줄.

## 2. 직접 실행해서 확인한 것 / 확인 못 한 것

모든 실행은 verifier가 했다. 메인은 Godot를 돌리지 않았다.

**V2 결과**
- 테스트: 292/292(조각 넷 94 · 81 · 57 · 60).
- 스모크: OK. 이야기 다리 넷 — 4장은 13일차 폐점에 열리고 14일차 머리가 니노다.
- storygold: SAME(84줄).
- 이벤트 골든: OK 40.
- UI 135장, B1 대비:
  - SAME 123.
  - DIFF 3 — D_close: `closing-ch3-kept` · `-failed` · `-declined`. 3장 끝 글 아래에 "다음 장까지"가 더해진 것이다.
  - NEW 9.
  - `storyfit` 33줄과 `counterfit` 56줄이 지났다.
- 봇 단계: 지키는 여덟, `nino4*` 다섯, `matteo4*` 넷, `hearing`이 바탕과 줄까지 같다.

**골든 견줌**
- 장 상태 칸의 넷째 글자와 `guild_matteo` 항목을 지운 뒤 견줬다. 처음 다른 줄은 12일차다.
- 12일차에 바뀐 칸은 `all_but_day`에 `scar`가 선 것 하나뿐이다. 그날은 평판 · 해낸 일이 차고 날만 막힌 날이다.
- 앞 셋 · 평판 · 해낸 수 · 1~3장 상태 · 다른 곁 항목은 그대로다.
- 4장은 13일차 폐점에 열린다. 계획은 "열린 폐점 이후"를 바랐는데, 그 하루 앞의 이 칸만 다르다. T260 ⑦이 지키는 꼴이라 받아들였다.
- `tale_walk_42.txt`는 다시 써도 같았다.

**걷기 표**

| 손 | 4장 첫날 | 4장 끝 | 곁 첫날 |
|---|---|---|---|
| always | 14 | kept | 16 |
| half | 16 | failed | 18 |
| halfb | 17 | failed | 19 |
| declinekey | 24 | 28일차에 declined | 26 |

- 열쇠는 1 · 1 · 2 · 3단을, 곁은 3 · 4 · 5 · 6단을 만난다. 1838에서 잰 단과 맞다.
- 1~3장 첫날은 068b와 같다.
- 같은 날 같은 상대의 수도 068b와 같다.

**넬라와 한 표**(같은 자리, 다른 칼)

| 판 | 평균 | 시간 초과 | 100점 | 손 밖 스침 | 안 읽는 손 100점 |
|---|---|---|---|---|---|
| 손등 `washhand`(바르톨로 6단) | 45.0초 | 0 | 60 | 0 | 0 |
| 4장 `nino4`(바스티아노 1단) | 39.9초 | 0 | 60 | 0 | 0 |
| 4장 2단 · 3단 | 52.2 · 50.6초 | 0 | 60 | 0 | — |

**나머지 판의 수**
- `nino4wrong`: 44.4초, 조건 종료 50 · 패배 10.
- `nino4parry`(받아넘기는 손): 33.1초, 100점 49 · 패배 11. 쥐고 막는 손보다 빠르고 위험하다.
- `matteo4`: 62.3초, 100점 60, 채운 판 60.
- `matteo4wrong`: 조건 종료 31 · 패배 29.
- `matteo4rash`: 100점 6. 띠 ≤ 6에 딱 맞다.
- `matteo4tiers`: 59.7~64.2초.

**저장 도구**
- `-Chapter 4`와 `-Chapter 4 -Base`는 4장 파일 하나만 쓴다.
- 막아야 할 넷은 FAIL했다.
- `-Chapter 3 -Bent`는 그대로 OK다.
- 영업 · 플레이테스트 저장의 수정 시각은 바뀌지 않았다.

**글과 눈**
- 두 귀띔이 상대 데이터의 버릇과 맞다. 바스티아노 · 코르넬리아 둘 다 지금은 연속 막힘 3 → 큰 베기다.
- 장 넷의 눈 판정(sonnet)은 모두 PASS다.

**확인 못 한 것**
- 게임 창에서 손으로 4장을 플레이하지 않았다. 손맛은 사용자 몫이다(판 S-I-2).


**V3**(문서 커밋 `995a8b2` 뒤): 테스트 292/292 · storygold SAME · 스모크 OK · UI SAME 135 · DIFF 0(V2 대비).

## 3. 설계 문서와 다르게 구현한 부분과 이유

- **곁 의뢰를 대련 × 로렌초에서 받아 주기 × 코르넬리아로 바꿨다**(사용자 답 U1). 로렌초는 결정 1559(되풀이 의뢰의 상대 셋은 메인 스토리에 쓰지 않는다)에 어긋나 T238이 떨어졌다. 두 검토도 놓친 자리다.
- **`nino4` 39.9초는 띠(40~80)에 0.1 모자란다.** 사다리 끝이 바스티아노 제 값이라 더 올리지 않았다. 9 · 3과 9 · 4의 수가 같은데, 봇이 무너짐 회복 칸을 쓰지 않기 때문이다. 원칙 1의 30초 안이다(BACKLOG 070-2).
- 골든의 첫 DIFF가 계획의 "열린 폐점 이후"보다 하루 이르다(12일차 `all_but_day`). 위 2번에 적은 대로 받아들였다.
- 구현자가 `day_schedule.tres` 첫 줄의 빈칸 하나를 빠뜨렸다. 메인이 실행 전에 고쳤다.

## 4. 사용자가 결정해야 할 것

- 막는 것은 없다.
- 나중에 볼 판은 **S-I**(`docs/HANDOFF_BOARDS.md`)다: 글, 4장의 손맛과 넬라 한 표, 곁의 손맛과 받아 주기가 장마다 이어지는 것, 진행, RM의 자리.
- 빨리 보는 길: `powershell -ExecutionPolicy Bypass -File tools\play-story-ch1.ps1 -Chapter 4`(`-Base`를 더하면 `base` 문단).

## 5. 다음 작업 제안

- **071(5장 — 무장 해제 × 바스티아노, 안셀모가 조례 쪽의 도전장을 들고 온다)**: 번호가 바뀌므로 `/clear` 뒤 "계획 계속 진행해줘"로 시작한다.
- 071이 받는 것:
  - 4장의 끝 표시 `story.done.scar.*`.
  - 5장 갈래 `after_chapter = &"scar"` · `after_end = "kept"`.
  - T260 ⑥ 고침(070-1).
  - 5장 띠(069-7의 5장 몫).
- **규칙 세션(R05c)에 알릴 것**(결정 1842):
  - 곁의 상대가 코르넬리아(08)다. R05c가 들면 `guild_matteo` 귀띔을 "빗금" 문장으로 함께 고친다(070-3).
  - `matteo4*` · `hearing`의 수가 움직인다.
  - `eighth_opponent_tests.gd`의 코르넬리아 목록에 `guild_matteo.tres`가 들었다.
  - `verify.ps1`에 단계가 아홉 늘었다.
  - UI가 9장 늘고 `closing-ch3-*` 셋이 바뀌었다.

다른 작품의 인물 · 장면 · 이름을 옮기지 않았다.
