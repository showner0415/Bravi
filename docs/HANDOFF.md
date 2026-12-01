# 인수인계 — 2026-12-01 메인 스토리 묶음(「칼집의 끈」) 진행 중 — 075(늘린 틀) 끝 — 다음은 /clear 뒤 075b · 규칙 갈래 R05c 끝(공용에 듦, 판 R5c를 기다림)

이 파일은 새 세션이 읽고 이어 가기 위한 것이다. 사용자가 "계획 계속 진행해줘"라고 하면 이 파일의 "1. 바로 다음에 할 일"부터 시작한다. 이어 받은 세션은 일을 마칠 때마다 이 파일을 지금 상태로 고치거나, 더 필요 없으면 지운다.

**이 파일은 짧게 둔다**(사용자 지시 2026-11-30 — `/clear` 뒤마다 통째로 읽힌다): 1번에는 갈래마다 지금 문단 하나만 둔다. 새 문단을 적으면 그 갈래의 앞 문단은 `docs/HANDOFF_HISTORY.md`의 "1. 지난 문단" 머리로 옮긴다. 판 · 보류한 값은 `docs/HANDOFF_BOARDS.md`에 둔다. 두 파일은 이어 받을 때 읽지 않고 필요한 것만 Grep으로 찾는다.

- 브랜치: `stage6-content`(2026-11-27 `main`의 R02 커밋에서 갈랐다. 그림 생성의 작업 폴더는 `%TEMP%\bravi-style\041`(판 `board-S0`~`S4`, 재기·굽기의 감싸개 — 042가 본뜬다). 6단계의 커밋은 이 브랜치에 로컬로만 있다 — `main`에 합치기와 푸시는 사용자가 하라고 할 때만).
- 로컬에만 있는 것(저장소에 올라가지 않는다): 참고 자리 `docs/style/reference/`(손 모양 사진 `레이피어 파지.png`와 `레이피어참조.jfif`가 있다. 결정 178·179로 올리지 않는다), 생성 그림 `docs/style/generated/`(021~027의 그림 전부, 손질본 `cut/`, 넣은 그림 `in/`), 글꼴 `docs/style/generated/fonts/`(약 71MB), 옛 도구 `docs/style/generated/tools-before-028/`(물린 자리. 022~024의 옛 도구 일곱도 여기). 판정 도구는 저장소의 `docs/style/tools/`에 있다. 기준 이미지 여덟 장은 `docs/style/basis/`, 게임 애셋은 `assets/`(목록 `assets/MANIFEST.md`).

## 1. 바로 다음에 할 일

> **두 갈래 모두에게(2026-11-30 토큰 줄이기)**: `CLAUDE.md`를 123KB → 16KB로 줄였다. 3 · 4 · 5 · 6 · 7 · 8 · 11장의 세부는 `docs/rules/`(`duel.md` · `commissions.md` · `day-and-reputation.md` · `art-and-folders.md` · `workflow.md`)가 원본이다. 새 규칙 · 수치 · 이력은 그 파일에 쓰고 `CLAUDE.md`에는 요약이 달라질 때만 한 줄. **R05c 가지가 `CLAUDE.md` 3장에 더한 줄은 병합 때 `docs/rules/duel.md`의 같은 자리로 옮기고, `CLAUDE.md`의 충돌은 공용 쪽(요약)을 따른다.**

### 메인 스토리 묶음(이 작업 트리 · `stage6-content`)

**075(늘린 틀)가 끝났다(2026-12-01). 다음은 `/clear` 뒤 "계획 계속 진행해줘"로 075b(긴 일정의 뼈대)를 planner에게 맡긴다** — 같은 번호의 덧계획이지만 075b가 059 급이라 이 자리에서 끊었다. 075b의 범위는 로드맵 `docs/plans/074-story-expansion-roadmap.md`(30KB 넘음 — Grep으로) "계획의 차례" 표 363줄과 285~303줄(날 목록 15~98 · 꼬리 판 일곱 · `loop_from 92`, `OLD14` 세 겹 fixture(`days` · `tales` · `chapters` — v3 T3) · `-Old14` 걷기, 장 시나리오 T244~T262 · T308을 `OLD14` + `OLD_GATES`로, 14일을 박은 테스트 고침과 새 불변식, 100일 골든 · `-Days` 기본 100 · storygold 두 줄, **장의 문 칸은 그대로**, 완료 확인 tests 단계 초 1.5배 안). 075가 남긴 것: 결정 2030~2049, 테스트 T400~T404(`tests/chain_tests.gd`), 표 `tests/story_tables.gd`, 걷기의 새 머리 줄 여덟 · 새 띠(실제 일정의 `band`는 075c까지 EARLY — 예상), `Fixture.with_chains`, 100일 걷기는 한 번에 8~10초(075b가 verify에 넣어도 된다). 지금 수: tests 304 · UI 147 · story · nostory 골든 SAME · V0 tests 초 290 → 288. 보고서 `docs/reports/075-story-frame.md`. 디자인 비차단 하나(꼭 맺을 연계가 남은 카드의 귀띔)는 실제 장에 `requires_knots`를 처음 넣는 연계 계획이 정한다. worktree `.claude/worktrees/agent-a5b30208249e75d87`은 다 옮겼다(지워도 된다). 그 뒤 075c → 076 …, 끝에 089 · 090 · 072 · 073. 지난 문단은 `docs/HANDOFF_HISTORY.md` 1번 머리.

> **규칙 갈래에게 — 계획 075b가 건드리는 파일(2026-12-01, 계획 `docs/plans/075b-long-schedule.md` v2)**: 075의 것(`tale_data.gd` · `day_state.gd` · `closing.gd` 등, 결정 2030~2049)은 공용에 들었다(`e0fed95`). 075b: `data/day_schedule.tres`(날 98 · `loop_from 92`) · 새 `data/days/tail_1~7.tres` · 새 `tests/old14.gd` · `tests/tale_tests.gd`(T308의 일정 → OLD14) · `tests/verify.ps1`(`storygold`를 `-Old14 -Days 42`로, 새 단계 `storygold100`) · `tests/ui_shots.gd`(`_story_schedule` · `_knot_schedule` · `_ch1_schedule`의 바탕 → OLD14) · `tests/story_walk_main.gd` · `tests/run_story_walk.ps1`(`-Old14`, `-Days` 기본 100) · `chapter_tests` · `story_tests` · `story_screen_tests` · `chain_tests` · `week_tests` · `week2_frame_tests` · `stage6_tests`. 결정 2050~2058 · 테스트 T405 · T406. **꼬리 판이 `throw_match` · `throw_bet`을 담는다 — R06이 져 주기 의뢰를 고치면 100일 골든 셋과 OLD14 42일 골든 셋을 그 계획이 다시 쓴다.** 같은 줄을 고치고 있으면 HANDOFF에 적어 차례를 맞춘다 — 합칠 때 두 쪽 줄을 다 둔다.

### 규칙 갈래(R05c 끝 — 공용에 들었다)

**R05c(세 상대의 제 버릇)를 끝내고 공용 `stage6-content`에 넣었다(2026-12-01). 판 R5c를 기다린다 — 사용자가 직접 해 보고 답한다, 메인은 대신 고르지 않는다(결정 1962). 답 전에는 R06을 시작하지 않는다.** 계획 `docs/plans/R05c-habits.md` v2, 결정 1950~1979, 보고서 `docs/reports/R05c-habits.md`, 판 `docs/HANDOFF_BOARDS.md` "판 R5c", 미룬 것 BACKLOG R05c-1~6. 커밋: C1 `8a3b0bb` · C2 `1afb5e2` · `f2fbf4d` · `f704631` · 손잡이 `308d156`(06 · 08 큰 베기 무게 1 → 2) · 합침 `041e939` · C3(문서). 지금 수: 테스트 297(조각 넷 81 · 57 · 60 · 99) · 골든 OK 40 · storygold SAME · UI 135 — 결과 `%TEMP%\bravi-R05c\after4\`(손잡이 뒤) · `merge\`(합친 나무). **판 R5c를 물을 때**: 묶음 K 장 `%TEMP%\bravi-R05c\after3\feelK` 여섯과 보고서 2번의 견줌의 표를 띄우고(`start`), 메인이 게임을 켜(`play.ps1`) 사용자가 직접 해 본 뒤 선택 창으로 묻는다. 답은 DECISIONS "계획 R05c" 끝(1980~)과 판 · 보고서 4번에 적고 커밋 C4(R5c-2 "나"면 꾸짖는 찌르기 색을 노랑으로 — 데이터 한 칸, 골든 05 네 줄의 data_sha 다시). 그다음 R06 → R07. worktree `C:\godot\bravi-r05b`(r05c-impl) · `%TEMP%\bravi-R05c\c2`(r05c-habits)는 더 쓰지 않는다(지우는 것은 사용자에게 묻고).

## 2. 그 밖 (이 파일은 1번만 둔다 — 2026-11-30)

- 보류한 결정과 판: `docs/HANDOFF_BOARDS.md`. 고칠 거리: `docs/BACKLOG.md`.
- 다른 컴퓨터용 작업 규칙(메인은 테스트 · 게임을 직접 돌리지 않는다 등): `docs/rules/workflow.md` 끝.
- 옛 실행 확인 기록과 지난 문단: `docs/HANDOFF_HISTORY.md`.
- 커밋에 넣지 않은 것: `.codex/`와 `AGENTS.md`: 사용자의 파일이고 원래 컴퓨터에만 있다.
- 커밋에 넣지 않은 것: playtester가 남긴 실행 로그와 화면 캡처: 저장소 밖의 임시 폴더에 있다.
