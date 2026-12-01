# 계획 071 보고서 — 5장 「끝을 보는 결투」를 실제 일정에 켰다

계획 `docs/plans/071-chapter5.md` v2. 결정 1850~1869(`docs/DECISIONS.md` "2026-12-01 — 계획 071"). 커밋: 계획 `e88dba4`, C1 `42bde92`, C1b `3dff029`, C2 `353dcfb`, C3(문서).

검토: 2회(1회차 디자인 REVISE D-1 · D-2 · 기술 REVISE T-1 → v2, 2회차 둘 다 APPROVE). 실행 중 사용자 답 U1 · U2(2026-12-01). 최종: 실행 완료.

## 1. 한 일

- **5장 「끝을 보는 결투」**(id `edict`, 묶음의 마지막 장): 열쇠 길드장 안셀모의 **무장 해제 × 바스티아노**(광장 — 조례 쪽이 바스티아노를 세워 끝을 보는 결투를 청했고, 피 없이 끝나면 길드가 조례를 고친다). 받아넘긴 틈에 칼 든 손만 쳐서 칼을 **여섯 번** 떨군다(사용자 답 U1). 곁 없음(다시 청하는 장). 문턱 평판 20 · 4장 뒤 해낸 일 2 · 날 13 · 뜸 3. 갈래 `letgo`(4장을 해낸 가게 — 니노가 "이 판도 그렇게 끝나면 자기도 놓겠다") → `base`. 지면 사흘 뒤 두 번까지 다시 청해 온다(다시 청함이 실제 데이터에서 처음 돈다).
- 봇 단계 다섯(`edict5` · `edict5wrong` · `edict5naive` · `edict5low` · `edict5tiers`), `tests/duel_stats.gd`의 감점 칸(스침 감점이 있는 의뢰에서만 "충족도 70 넘음"), 테스트 T261(5장 데이터) · T262(실제 일정의 4장 → 5장과 다시 청함), 걷기 도구의 "마지막 장"(실제 5장에서 엔딩 줄 · 다섯 손이 선다), UI 새 장 열하나, 스모크 5장 다리, 저장 도구 `-Chapter 5` · `-Base` · `-Retry`.
- 바꾼 파일:
  - 새 데이터 셋: `data/story/chapter_05.tres` · `data/tales/edict_anselmo.tres` · `data/commissions/story/edict_anselmo.tres`.
  - 일정: `data/day_schedule.tres`.
  - 테스트: `tests/chapter_tests.gd` · `story_tests.gd` · `story_screen_tests.gd` · `tenth_opponent_tests.gd` · `second_opponent_tests.gd` · `stage_tests.gd` · `counter_art_tests.gd`.
  - 도구: `tests/verify.ps1` · `duel_stats.gd` · `story_walk.gd` · `ui_shots.gd` · `run_ui_shots.ps1` · `day_smoke.gd` · `story_save.gd` · `story_save_main.gd` · `tools/play-story-ch1.ps1`.
  - 골든: `tests/golden/story_walk_42.txt`.
  - 문서: DECISIONS · BACKLOG · PROGRESS · HANDOFF · HANDOFF_HISTORY · HANDOFF_BOARDS · `docs/rules/commissions.md` · `day-and-reputation.md` · `workflow.md` · CLAUDE.md 9장 한 줄 · 이 보고서.
- 게임 스크립트(`scripts/`) 0줄, 상대 파일 0줄(U2가 "두지 않는다"라 `disarm_condition.gd`도 0줄).
- 다른 작품의 인물 · 장면 · 이름을 옮기지 않았다.

## 2. 직접 실행해서 확인한 것 / 확인 못 한 것

모든 실행은 verifier가 했다. 메인은 Godot를 돌리지 않았다.

**마지막 수(V3 · C1b)**
- 테스트 299/299(조각 넷 81 · 57 · 60 · 101).
- 스모크 OK — 이야기 다리 다섯. 16일차 폐점에 `edict`이 열리고 17일차 머리가 "길드장 안셀모 · 이야기 5장".
- storygold SAME(84줄), 이벤트 골든 OK 40.
- UI 146 — C1b 바탕 대비 SAME 135 · NEW 11, `storyfit` 40줄 · `counterfit` 60줄 지남. C1에서 DIFF 3 = `closing-ch4-kept` · `-failed` · `-declined`(4장 끝 글 아래에 "다음 장까지"가 더해짐).
- 지키는 봇 단계(`bastidisarm` · `bastinaive` · `bastidisarmtiers` · `nino4` · `nino4tiers`) V0과 줄까지 같다. 걷기의 frame · only5 · nostory 출력이 V0과 같다. `tale_walk_42.txt` 그대로.

**눈금(C1, 무장 해제 값 3 · 0)**: `edict5` · `edict5naive` · `edict5tiers`가 `bastidisarm` · `bastinaive` · `bastidisarmtiers`와 `,commission=` 칸을 지우면 같다 — 의뢰의 다른 칸이 판을 바꾸지 않았다.

**후보 표**(2단, 읽는 손, 무너진 상대를 치지 않음, 60판)

| 무장 해제 수 | 평균 길이 | 해냄 | 패배 |
|---|---|---|---|
| 3(R04 값) | 22.9초 | 58 | 2 |
| 4 | 29.7초 | 56 | 4 |
| 5 | 35.6초 | 53 | 7 |
| **6(답)** | **43.0초** | **48** | 12 |
| 7 | 48.1초 | 44 | 16 |
| 8 | 53.6초 | 37 | 23 |

- 6 이상이면 도중에 바스티아노가 무너지고(판당 0.88), 그때 치는 봇은 출혈로 해냄이 0이다.
- 스침 감점 10 · 15는 받아넘긴 틈마다 손을 치는 손을 가르지 못했다(짧은 틈의 손 침은 스침으로 세지 않는다). 걸리는 것은 받아넘김이 아닌 빈틈의 스침뿐이었다.

**C1b 뒤의 5장 판**: `edict5` 43.0초 · 해냄 48/60 · 시간 초과 0, `edict5wrong` 같음, `edict5naive` 48(같음 — 071-2), `edict5low` 42.1초 · 47, `edict5tiers` 1단 42.1초 · 35(수만) · 3단 42.6초 · 43. 띠 40~90초 · 해냄 ≥ 36 안.

**출혈 한 번의 표**(쳐냄을 다 채운 판, 출혈 40 · `tip_floor` 70): 출혈 0 → 100(해냄, `kept`) / 1 → 60(해냄 아님 → 사흘 뒤 다시 청함, 셋째면 `failed`) / 2 이상 → 20 이하 / 쳐냄 모자람 → 0 · 20 · 40. T261 ③이 "출혈 하나면 해냄이 아니다"를 못 박는다.

**걷기 표**: 5장 첫날 — 늘 해냄 17(`letgo`, 그날 kept) · 반반 19 · 반반(b) 20 · 열쇠를 계속 돌려보낸 손 29(declined 33) · 늘 못 해냄 열리지 않음. `band` 모두 OK. 다섯 손: `ch5lose` 17 → `failed` 23 · `ch5losedecline` → `declined` 24 · `ch5worst` → `failed` 35(날 18 · 선 9 — 한도 안). 1~4장 첫날은 070과 같다.

**표시 예산**: 실제 일정의 이야기 30(장의 이야기 여덟), 의뢰 38. T236(표시 예산)이 지난다.

**눈 판정**(새 sonnet 하위 에이전트, 넷 모두 통과): `closing-ch4-kept`(진행 줄이 붉어 눈에 띄나 가장 작다) · `closing-ch5-retry` · `counter-ch5-letgo`(가장 긴 사연 — 두 문단이 칸 안) · `counter-ch5-retry1`(" · 다시 청해 왔다").

**확인 못 한 것**: 게임 창에서 손으로 5장을 해 보지 않았다 — 판 S-J-2(사용자). 사람이 "무너졌을 때 치지 않기"를 읽는지는 봇이 말할 수 없다(071-3).

## 3. 설계 문서와 다르게 구현한 부분과 이유

- **열쇠 보수 60 → 55**: T145 ①이 "법정 대리 의뢰의 보수 60이 다른 모든 의뢰보다 크다"를 지킨다. 계획의 60은 임시 값이었다.
- **봇 단계 `edict5*`에 `-Finisher off`**(C1b): 수 6에서 무너짐이 생기고, 기본 봇은 무너진 바스티아노를 쳐 출혈을 낸다. "읽는 손"은 치지 않는 손이어야 띠가 뜻을 가져 메인이 더했다. C1의 눈금(값 3 · 0)은 계획대로 기본 봇으로 쟀다.
- **T244 ③ 한 줄**(메인이 고침): 시험용 장이 얹혔는지를 실제 이야기 수와 견주던 단언이, 실제 이야기가 30이 되며 같아져 걸렸다. 장 밖 이야기 수와 견주게 바꿨다.
- **T78**: 표에 없는 의뢰는 바르톨로를 기대하던 표에 `edict_anselmo`를 바스티아노로 더했다(작업 0의 조사가 계획 목록 밖에서 찾았다).
- **켜 보기를 따로 돌지 않았다**: 작업 2의 "일정 두 줄만 넣고 실패 집합을 받는" 걸음을 구현과 합쳤다. 작업 0의 조사로 실패 집합을 미리 알았고, UI DIFF(D_close) · 테스트 실패는 V2에서 그대로 받았다.
- **D_practice가 없었다**: 연습 화면의 `select*` 장이 바뀌리라 했으나 SAME이었다.
- **T261**: "먼저 만난다"는 곁 이야기에만 걸어 와서 곁이 없는 5장에는 넣지 않았다. 숫자 검사는 끝 글 · 다시 청함 · 사연 · 문단에(형편 · 열림 글은 빼고).
- **`-Chapter 5 -Base -Retry`**는 `story.open.edict.17.base.1` — 구현이 고른 조합이다.

## 4. 사용자가 결정해야 할 것

- **판 S-J**(`docs/HANDOFF_BOARDS.md` — 계획을 막지 않는다): 글 · 5장의 판(여섯 번 · 무너짐 때 치지 않기) · 진행 · 광장의 대비.
- **판 R5c**(규칙 갈래 — 그대로 대기): 이 계획은 05 · 06 · 08과 BACKLOG R05c-1 · R05c-2를 건드리지 않았다. 판 R5c의 답은 5장의 판(상대 10)을 움직이지 않는다.

## 5. 다음 작업 제안

- **072 엔딩과 후일담**(064 차례): 엔딩 화면(갈래 둘 — `StoryLine.ending()`의 `kept` / `failed` · `declined`), 칼집의 끝 모습, 후일담 손님 둘, 처음 화면의 "후일담". T262 ⑥을 고친다(BACKLOG 071-1). 처음 화면 · 저장의 표시를 건드리니 규칙 갈래에 알린다.
- 계획 번호가 바뀌므로 `/clear` 뒤 "계획 계속 진행해줘".
- **규칙 갈래에 알릴 것**: `DISARM`이 하루 일정에 처음 선다(5장 열쇠 하나 — 이네스는 연습 그대로). T349 ④가 새 의뢰 하나를 본다(상대 10, "막히면"). `edict5*` 다섯이 `verify.ps1`에 들었다. R06 뒤 RM에서 `edict5*`도 다시 잰다(071-4 패배 12).
