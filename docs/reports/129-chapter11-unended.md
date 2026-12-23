# 보고서 129 — 2막 6장(11장) 「끝을 보지 않는 판」

- 날짜: 2026-12-23 · 가지 **`story-129`**(바탕 be4ad777) · 작업 폴더 **`C:\godot\bravi-story120d`**
- 계획: `docs/plans/129-chapter11-unended.md` v1.1 · 결정 3166~3176(다음 빈 결정 **3177**, 다음 빈 테스트 **T481**)
- 검토: 1회차 design APPROVE · tech REVISE(T1 봇 단계를 차례를 받는 `check.ps1 -Bots`로 · T2 `closing-interlude2-kept`의 카드 열쇠는 head · mood 둘) → 메인이 v1.1로 고침(결정 7110) → 2회차 tech APPROVE. design 권고(열쇠 사연에 "끝까지" 한 번)도 반영.
- 커밋: 계획 v1.1 8fab5331 · C1 7c8aca7c · C2 8f6011d9 · C3 문서(이번)

## 1. 한 일

- **11장** `data/story/chapter_11.tres`(id `unended`, 「끝을 보지 않는 판」, 2막 6장): 문 20 · 12 · 220 · 22 · 262, `requires_knots` letter · inn · leaflet · marketday + `min_knots` 4, 갈래 셋(`inked` → `marked` → `base`), 증인 줄 셋, 다시 청함 2 · 사흘, 2막 막간 판 「판관의 장부」(막간 줄 셋).
- **열쇠** `data/tales/unended_zanobi.tres` · `data/commissions/story/unended_zanobi.tres`: 의뢰인 자노비 본인(제 도전장) × 상대 15 자노비 5단 · 광장 · 자세 7 · 3 · 무장 해제 **네 번** · 덧조건 · 덤 없음 · 의뢰인 그림 없음(색 도형 — `NO_PORTRAIT`). 곁 판 0(결정 1579).
- **소식 둘** `data/story/news/zanobi_last_writ.tres`(10장 첫날 + 10) · `irene_binding.tres`(+18) — BACKLOG 118-2 닫음.
- **일정** `data/day_schedule.tres` `load_steps` 427 → 431.
- **코드 한 줄** `scripts/economy/day_state.gd` `interlude_untied()` — 앞 막에서 이미 푼 칼집은 다음 막의 막간 판에서도 풀린 그림(3170). `scripts/duel/` · `scripts/ai/` · `data/opponents/` · `data/days/` 0줄.
- **걷기 도구** `tests/story_walk.gd` `ELEVEN_HANDS`(`ch11lose` · `ch11losedecline` · `ch11worst`) · `CH11_SPAN_LIMIT` 19 · `CH11_STOOD_LIMIT` 9 · `only11_schedule` · `_final_chapter` · `_target_chapter` · `_act_last_of` · `walksum` 끝 칸 `ch11=` · `ch11limit=`, `story_walk_main.gd` · `run_story_walk.ps1 -Mode only11`.
- **테스트** 새 T479(11장 데이터 — `chapter_tests.gd`, 실제 일정을 읽음) · T480(`only11` 도구 — `long_frame_tests.gd`), T407 [④] 한 줄(`ACT2_WINDOW_END` 290), T450 [②](막간 칸을 가진 장 edict · unended), 표 고침(장 11 · `CROSSOVER` 한 줄 · `T530_FILES` · `NO_PORTRAIT` · T6173 등), T490 두 줄(틈 넷 대본 `disarm_four` · `disarm_four_hit`).
- **봇 단계 셋** `unended11` · `unended11wrong` · `unended11naive`(`tests/verify.ps1`).
- **UI 장 여섯** `counter-ch11-key` · `counter-ch11-retry1` · `closing-ch11-open` · `closing-ch11-kept` · `counter-interlude2-kept` · `closing-interlude2-kept`(`run_ui_shots.ps1` `$count` 198).
- **합친 수**: `ROW_COUNT` **408** · 의뢰 트리 **253** · 상대 18 · UI **208** · 장 **11** · `ONE_OFFS` 52 · 일정 `load_steps` **431** · `R08F_SWAPPED` 18.
- **문서(C3)**: `docs/DECISIONS.md` 3166~3176 + 실행 줄 · `docs/BACKLOG.md`(118-2 · 073-1 · 072-2의 129 몫 · 119-3 닫음, 119-1 덧줄, 새 129-1~4) · `docs/HANDOFF_BOARDS.md`(덧물음) · `docs/story/characters.md` · `characters-audit.md` · `docs/rules/commissions.md` · `day-and-reputation.md` · 로드맵 097 · `docs/PROGRESS.md` · `CLAUDE.md` 9장 · `docs/HANDOFF.md` · `HANDOFF_HISTORY.md` · 이 보고서.

## 2. 직접 실행해서 확인한 것 / 확인 못 한 것

- **끝 확인**: `check -Full -Long` `CHECK: OK` 열쇠 **k1-9bd2a2c**(C2 트리) — tests 505 ALL PASS(A 108 · B 139 · C 154 · D 95 · 통계 9) · smoke · counter · storygold 42 · 100 · 500 · storylong 3000 · opponent 57 · pattern 167 OK · UI 208(기존 202 same · 새 6). C1 뒤 `check -Long` OK k1-201f6d8.
- **골든**: `story_walk_500`만 219일차부터 달라짐(keys 283 · other 0 — 계획의 어림은 202일차), 100일 골든 셋은 날 줄 같음(`story_walk_100`은 frame 칸만), OLD14 · 이벤트 골든 그대로.
- **도구 재기** `-Mode only11` — 셋 모두 `ch11limit=OK`(가장 나쁜 손 19일 · 아홉 번 = 한도와 꼭 맞음). 실제 일정 `-Long -Hands ch11worst`: `ch11=220/failed/238/18/9/3` OK.

| 손(only11) | `ch11=` |
|---|---|
| `ch11lose` | 2/failed/8/6/3/3 |
| `ch11losedecline` | 2/declined/9/7/4/1 |
| `ch11worst` | 2/failed/21/19/9/3 |

- **걷기**(실제 일정 500일, 손 여섯). `bandact … 2 … unended` 손 여섯 모두 OK.

| 손 | 11장 첫날 | 끝 · 끝난 날 | 2막 막간 판 | `walkratio2` 211-240 |
|---|---|---|---|---|
| always | 220 | kept 220 | 221(`story.end.draft.kept\|lamberto_met`) | 11/90 |
| half | 220 | kept 223 | 224 | 12/90 |
| halfb | 220 | kept 220 | 221 | 11/90 |
| declinekey | 220 | declined 224 | 225 | 10/90 |
| fail | 262 | failed 268 | 269(`story.act.2`) | 12/90 |
| failhurt | 262 | failed 268 | 269(`story.act.2`) | 12/60 |

- 소식: always 202 · 210 / fail 242 · 250. 220일차 always의 목록에 자노비가 꼬리 판과 겹치지 않음(위험 R6 해당 없음).
- **봇 띠**(60판, 상대 15 5단 — 띠 평균 40~120초 · 시간 초과 6 이하 · 해냄 36 이상):

| 무장 해제 | 손 | 평균 | 100점 | 부분 | 0점 | 패배 | 평균 충족도 | 비고 |
|---|---|---|---|---|---|---|---|---|
| 세 번 | 아는 손 | 29.0초 | 55 | 4 | 1 | 5 | 93.3 | 띠 아래 → 사다리 한 걸음 |
| 세 번 | 모르는 손(naive) | — | 0 | 59 | — | — | 67~73 | |
| **네 번** | 아는 손 | **36.5초** | **48** | 11 | 1 | **12** | 86.3 | 시간 초과 0 · 판당 받아넘긴 틈 7.62(짧은 틈 239 / 457) |
| 네 번 | 모르는 손(naive) | — | 0 | 59 | — | — | 67.2 | |

  `unended11wrong`(`-Miss 0.1`)은 아는 손과 수가 같다 — `-Miss`는 막는 높이를 틀릴 확률인데 이 봇은 `-Guard parry`라 높이를 쓰지 않는다(이 판에서는 가르지 못하는 단계).
- **UI 눈 판정**: 새 장 여섯을 `run_ui_shots.ps1 -Shots … -Filter`로 따로 찍어(`UI SHOTS OK 6`, 오류 줄 0) 새 `sonnet` 하위 에이전트가 판정 — (가) ~ (바) 모두 통과: 꼬리표 "이야기 2막 6장" · "다시 청해 왔다", 사연의 "칼을 네 번 떨어뜨려" · "…곧장 다시 든다오."가 잘리지 않음, 폐점 머리 "2막 6장 「끝을 보지 않는 판」"과 증인 줄 둘(프루덴차 · 리차르다)이 판 안, 2막 막간 판은 풀린 칼집 · 카드는 head · mood 둘. 걸림 아님 둘은 BACKLOG 129-5.
- **확인 못 한 것**: 사람 손의 손맛(판 S-L-6).

## 3. 설계 문서와 다르게 구현한 부분과 이유

1. **무장 해제 세 번 → 네 번**(3174의 사다리 한 걸음). 한 걸음 뒤에도 평균 36.5초로 계획의 띠 40초에 못 미침 — 값은 넷으로 두고(원칙 1의 30~180초 안 · 해냄 48 ≥ 36) BACKLOG 129-4 · 판 S-L-6 덧물음으로. 사연 "세 번" → "네 번", `partial_scores`는 (0, 20, 40) 그대로(셋 떨어뜨리면 40).
2. 귀띔 끝 문장 "나는 곧장 다시 드오" → "나는 곧장 다시 든다오"(T349가 상대 15의 귀띔 낱말 "다시 든"을 본다).
3. `counter-ch11-key`의 갈래는 `base`가 아니라 가장 긴 `inked`(62자).
4. 계획 표에 없던 고침: `story_tests.gd` 296 · 299행 · `second_opponent_tests.gd` 186행 · `story_tables.gd` `CROSSOVER` 한 줄 · `run_ui_shots.ps1` `$storyKinds` 셋 · `ui_shots.gd` `_check_interlude_panel`에 장 id 인자(기본 `CH5_ID`). 일정의 `tales` · `news` 새 줄은 배열 끝이 아니라 `t_draft_oddone` · `n_market_quiet` 바로 뒤. `impact.psd1` 0줄.
5. 창 211-240의 몫: 로드맵 3104의 +2가 아니라 +1(10 → 11/90 — 곁 판 0), 남은 8은 130이 진다(3173).
6. T479가 처음에 옛 14일 틀(`Old14.schedule()`)을 읽어 떨어졌다 — 실제 일정으로 고침(테스트만).
7. 이 컴퓨터의 사정: 작업 폴더의 `.godot` 들여오기 캐시가 처음 만들어지던 때 골든 다시 쓰기의 첫 실행이 `import step` 오류로 한 번 떨어졌고(다시 돌리니 통과), check는 메모리 부족으로 여러 번 `[killed]` · PARTIAL을 거쳐 이어 돌렸다.

## 4. 사용자가 결정해야 할 것

막는 것은 없다.

- **알림 ① 창 211-240의 몫**: 이 계획은 +1이다(3173). 남은 8은 130.
- **알림 ② 자노비의 의뢰인 그림은 색 도형**(3166): 곁 100b에 그림이 있으면 합칠 때 `client_portrait` 한 칸과 `NO_PORTRAIT` → `PORTRAITS` 한 줄, 없으면 곁 129b(BACKLOG 129-1).
- **알림 ③ 2막 막간 판의 칼집 그림**(3170): 1막을 해낸 가게는 2막 막간 판도 풀린 칼집이다. 규칙 갈래와 함께 쓰는 파일 한 줄.
- **열쇠의 단(BACKLOG 075c-2)**: 늦어도(262)로 연 손의 열쇠 단도 5단이라 같은 단이다.
- **가지 합침**: `story-129` → `story-120`의 때와 127 · 128 · `duel-126`과의 차례.
- 판: 새 판 없음. 판 S-L-6의 덧물음(`docs/HANDOFF_BOARDS.md` — 무장 해제 네 번의 무게 · 놀라움 · 막간 판 · `widow_4`).

### 알릴 파일 — 규칙 갈래 · 곁 세션 · 손맛 갈래

- **코드**: `scripts/economy/day_state.gd` `interlude_untied()`(한 줄 · 까닭 주석 한 줄).
- **골든 · UI**: `tests/golden/story_walk_500.txt`(219일차부터) · `story_walk_100.txt`(frame 칸), UI 장(`closing-ch10-kept`의 진행 줄 · 새 여섯 · `tests/ui_shots.gd` · `run_ui_shots.ps1` `$count` 198).
- **표**: `disarm_tests.gd`(`T530_FILES`) · `score_script_tests.gd`(T490 두 줄 · `ROW_COUNT` 408) · 의뢰 트리 253(`provoke_tests.gd` · `sequence_tests.gd` · `timed_tests.gd`) · `audio_tests.gd`(T6173) · `counter_art_tests.gd`(`NO_PORTRAIT`) · `stage_tests.gd` · `story_tests.gd` · `story_screen_tests.gd` · `chapter_tests.gd` · `long_frame_tests.gd` · `story_tables.gd`(`CROSSOVER`) · `tests/verify.ps1`(봇 단계 셋).
- **걷기 도구**: `story_walk.gd` · `story_walk_main.gd` · `run_story_walk.ps1`.
- **데이터 · 규칙**: `data/day_schedule.tres`(장 · 이야기 · 소식 — 손으로 합침) · `docs/rules/commissions.md` · `day-and-reputation.md`.
- **조합**: (무장 해제, −, 15)가 이제 하나. 덤 주문 · 시간 창 · 덧조건 0.
- **손맛 갈래**: `data/opponents/opponent_15.tres`는 고치지 않았다. 128의 `pose_openings`가 반격 부위를 바꾸면 `unended11` 봇 띠를 다시 잰다(129-3).

### 넘기는 것

- **130**(2막 막간): 창 211-240의 남은 몫 8, 막간 손님 판 `story.end.unended.*` 사본 셋, 막간 연계 둘(230~270일차), 한 번뿐인 판, 막간 동안의 꼬리. 11장이 쓴 날 220(늘 해냄)과 다시 청한 날(+3 · +6), 10장 뒤 소식 날 202 · 210. 막간 줄(니노 · 람베르토 · 자노비)과 겹치지 않는 사람을 막간 손님 판에. `lastsheath_kept`는 이 계획이 쓰지 않았다.
- **131**(2막 점검): 판 S-L-6 덧물음, 075c-2(늦어도 손의 열쇠 단 5단), BACKLOG 129-3 · 129-4.
- **3막 로드맵(124)**: 2막의 두 끝과 막간 제목 「판관의 장부」, 자노비가 다시 청함 문단 · 해낸 끝에서 물은 "첫 피까지", 칼집은 1막의 끝 그대로(3170), 자노비 6단은 없음.
- **곁 세션**: 129-1.

## 5. 다음 작업 제안

- **130 — 2막 막간**: `/clear` 뒤 새 planner부터.
- 곁: 129-1(자노비 의뢰인 그림).
