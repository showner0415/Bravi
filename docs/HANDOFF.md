# 인수인계 — 2026-12-02 메인 스토리 묶음(「칼집의 끈」) 진행 중 — 077(메인 보강 ㄱ) 끝, 판 S-K-3 손맛 판을 기다림 — 다음은 /clear 뒤 078(새 상대 로산나) · 규칙 갈래 R05c 끝(공용에 듦, 판 R5c를 기다림)

이 파일은 새 세션이 읽고 이어 가기 위한 것이다. 사용자가 "계획 계속 진행해줘"라고 하면 이 파일의 "1. 바로 다음에 할 일"부터 시작한다. 이어 받은 세션은 일을 마칠 때마다 이 파일을 지금 상태로 고치거나, 더 필요 없으면 지운다.

**이 파일은 짧게 둔다**(사용자 지시 2026-11-30 — `/clear` 뒤마다 통째로 읽힌다): 1번에는 갈래마다 지금 문단 하나만 둔다. 새 문단을 적으면 그 갈래의 앞 문단은 `docs/HANDOFF_HISTORY.md`의 "1. 지난 문단" 머리로 옮긴다. 판 · 보류한 값은 `docs/HANDOFF_BOARDS.md`에 둔다. 두 파일은 이어 받을 때 읽지 않고 필요한 것만 Grep으로 찾는다.

- 브랜치: `stage6-content`(2026-11-27 `main`의 R02 커밋에서 갈랐다. 그림 생성의 작업 폴더는 `%TEMP%\bravi-style\041`(판 `board-S0`~`S4`, 재기·굽기의 감싸개 — 042가 본뜬다). 6단계의 커밋은 이 브랜치에 로컬로만 있다 — `main`에 합치기와 푸시는 사용자가 하라고 할 때만).
- 로컬에만 있는 것(저장소에 올라가지 않는다): 참고 자리 `docs/style/reference/`(손 모양 사진 `레이피어 파지.png`와 `레이피어참조.jfif`가 있다. 결정 178·179로 올리지 않는다), 생성 그림 `docs/style/generated/`(021~027의 그림 전부, 손질본 `cut/`, 넣은 그림 `in/`), 글꼴 `docs/style/generated/fonts/`(약 71MB), 옛 도구 `docs/style/generated/tools-before-028/`(물린 자리. 022~024의 옛 도구 일곱도 여기). 판정 도구는 저장소의 `docs/style/tools/`에 있다. 기준 이미지 여덟 장은 `docs/style/basis/`, 게임 애셋은 `assets/`(목록 `assets/MANIFEST.md`).

## 1. 바로 다음에 할 일

> **두 갈래 모두에게(2026-11-30 토큰 줄이기)**: `CLAUDE.md`를 123KB → 16KB로 줄였다. 3 · 4 · 5 · 6 · 7 · 8 · 11장의 세부는 `docs/rules/`(`duel.md` · `commissions.md` · `day-and-reputation.md` · `art-and-folders.md` · `workflow.md`)가 원본이다. 새 규칙 · 수치 · 이력은 그 파일에 쓰고 `CLAUDE.md`에는 요약이 달라질 때만 한 줄. **R05c 가지가 `CLAUDE.md` 3장에 더한 줄은 병합 때 `docs/rules/duel.md`의 같은 자리로 옮기고, `CLAUDE.md`의 충돌은 공용 쪽(요약)을 따른다.**

### 메인 스토리 묶음(이 작업 트리 · `stage6-content`)

**077(메인 보강 ㄱ — 바스티아노 신념형 · 니노 필경사 · 주인공의 과거 · 도시 소식 칸)이 끝났다(2026-12-02 — 보고서 `docs/reports/077-main-story-reinforce-a.md`, 결정 2112~2123, 커밋 계획 `288ef41` · C1 `222e011` · C2 `1ecc8d5` · C3 `10169ac` · C4). 다음은 /clear 뒤 078(새 상대 N1 로산나 — 검술 · 단 · 버릇 · 색 · 연습 · 되풀이 판 하나 · 색 도형, 봇 판). 078의 계획부터(planner — 로드맵 `docs/plans/074-story-expansion-roadmap.md`(30KB 넘음 — Grep으로) "계획의 차례" 표의 078 줄 · 결정 2012 · 2013 표의 로산나 줄).** 사용자 방향(2026-12-02, 결정 2111): 연계 이야기는 옴니버스 — 에피소드마다 따로 서되 다른 이야기 · 메인의 인물을 끌어와도 되고, 다른 에피소드의 일은 매듭 플래그로 거른 한 줄로 비칠 수 있다. **판 S-K-3 "076c 끝 — 첫 재미 판"은 아직 사용자의 답을 기다린다**(`tools\play-story-ch1.ps1 -Day 20|25|30` — 답은 DECISIONS "계획 076c" 끝 · 판 · 076c 보고서 4번에, 078은 기다리지 않는다). 판 S-L(077 새 글 읽기)도 막지 않는다. 077이 남긴 것: 도시 소식 `StoryNews`(`data/story/news/`, `DaySchedule.news`, 장 첫날 + `wait_days`의 폐점, `needs_end` 칸) — **연계 계획마다 제 소식 줄 하나~둘을 `requires_flags`의 `knot.<연계>`로 걸러 더하고 T411이 데이터 규칙(`StoryText.news_problems`)을 본다**, 걷기 줄 `walknews`, 장 이야기 UI 장은 이제 실제 일정 위(`tests/ui_shots.gd` `_ch1_schedule` = 실제 일정 — 장 문을 고치는 계획은 그 장들의 날 · 해낸 수가 어긋나면 `closing-chN-open`의 오류 줄이 잡는다), UI 장 수 148(`tests/run_ui_shots.ps1` `$count` — 장을 더하는 계획은 그 수와 storyfit · wearhit 명단을 함께 고친다). 지금 수: tests 312(조각 A 84 · B 65 · C 82 · D 81) · UI 148 · 골든 다섯 SAME. **메모리**: tests는 `run_tests.ps1 -Only`에 조각의 파일 이름 전부를 쉼표로 넘겨 전경(timeout 600000)으로(결정 2061, 목록 `%TEMP%\bravi-076c\shardA~D.txt`). UI 찍기는 4분 남짓이라 verifier의 한 호출을 넘겨 백그라운드로 넘어간다 — verifier에게 "완료 알림을 기다린 뒤 읽고, 미완료로 끝내지 말라"고 적는다. 찍은 장은 `<Shots>\ui\` 아래에 있다(견줌의 `-Baseline` · `-Shots`에 `\ui`까지). 구현 worktree `C:\godot\bravi-076`(가지 `story-076` · `story-076b` · `story-076c` · `story-077` — 공용에 빨리 감기로 들었다, 다시 써도 되고 지워도 된다 · 지우는 것은 사용자에게 묻고). worktree `.claude/worktrees/agent-*`(둘)은 옛 것이라 지워도 된다(사용자에게 묻고). 그 뒤 079 …, 끝에 089 · 090 · 072 · 073. 지난 문단은 `docs/HANDOFF_HISTORY.md` 1번 머리.

> **규칙 갈래에게 — 계획 078(새 상대 로산나)이 건드리는 파일(2026-12-02, 진행 중 — 가지 `story-078`에서 만들어 공용에 넣는다. 계획 `docs/plans/078-rosanna.md` "규칙 갈래에 알릴 파일" · 077의 알림은 `docs/HANDOFF_HISTORY.md` 1번 머리)**: 새 `data/opponents/opponent_11.tres`(열한째 상대 — 빌린 몸 `bartolo_art`, 기본 공격은 바르톨로의 사본이라 바르톨로를 고쳐도 따라가지 않는다) · `data/commissions/variants/clara_mask.tres` · `tests/eleventh_opponent_tests.gd`(T413 · T414). 고침: `tests/duel_stats.gd`(`-Guard read` 갈래 하나) · `run_duel_stats.ps1` · `verify.ps1`(`rosa*` 단계 일곱) · `event_digest.gd`와 골든 끝 · `habit_tests.gd`(T349 ④ 11 줄) · `pattern_cell_tests.gd`(박힌 상대 수) · `stage6_tests.gd` · `counter_art_tests.gd` · `stage_tests.gd` · `borrowed_hands.gd` 명단 · `run_tests.gd` · `ui_shots.gd` · `run_ui_shots.ps1`(끝 한 장 `select-rosanna`). **게임 코드(`scripts/`)와 다른 상대 파일 0줄.** 상대 폴더를 도는 테스트 · 봇 단계에 열한째가 든다 — R06 · R07이 상대마다 칸을 더하거나 상대 수를 박으면 11을 넣는다. `style_tests.gd` 도우미 머리를 바꾸면 `eleventh_opponent_tests.gd`도 걸린다. 같은 줄(verify 단계 목록 · 골든 끝 · UI 목록 끝)은 먼저 든 쪽 뒤에 붙인다. 결정 2124~2133.

### 규칙 갈래(R05c 끝 — 공용에 들었다)

**R05c(세 상대의 제 버릇)를 끝내고 공용 `stage6-content`에 넣었다(2026-12-01). 판 R5c를 기다린다 — 사용자가 직접 해 보고 답한다, 메인은 대신 고르지 않는다(결정 1962). 답 전에는 R06을 시작하지 않는다.** 계획 `docs/plans/R05c-habits.md` v2, 결정 1950~1979, 보고서 `docs/reports/R05c-habits.md`, 판 `docs/HANDOFF_BOARDS.md` "판 R5c", 미룬 것 BACKLOG R05c-1~6. 커밋: C1 `8a3b0bb` · C2 `1afb5e2` · `f2fbf4d` · `f704631` · 손잡이 `308d156`(06 · 08 큰 베기 무게 1 → 2) · 합침 `041e939` · C3(문서). 지금 수: 테스트 297(조각 넷 81 · 57 · 60 · 99) · 골든 OK 40 · storygold SAME · UI 135 — 결과 `%TEMP%\bravi-R05c\after4\`(손잡이 뒤) · `merge\`(합친 나무). **판 R5c를 물을 때**: 묶음 K 장 `%TEMP%\bravi-R05c\after3\feelK` 여섯과 보고서 2번의 견줌의 표를 띄우고(`start`), 메인이 게임을 켜(`play.ps1`) 사용자가 직접 해 본 뒤 선택 창으로 묻는다. 답은 DECISIONS "계획 R05c" 끝(1980~)과 판 · 보고서 4번에 적고 커밋 C4(R5c-2 "나"면 꾸짖는 찌르기 색을 노랑으로 — 데이터 한 칸, 골든 05 네 줄의 data_sha 다시). 그다음 R06 → R07. worktree `C:\godot\bravi-r05b`(r05c-impl) · `%TEMP%\bravi-R05c\c2`(r05c-habits)는 더 쓰지 않는다(지우는 것은 사용자에게 묻고).

## 2. 그 밖 (이 파일은 1번만 둔다 — 2026-11-30)

- 보류한 결정과 판: `docs/HANDOFF_BOARDS.md`. 고칠 거리: `docs/BACKLOG.md`.
- 다른 컴퓨터용 작업 규칙(메인은 테스트 · 게임을 직접 돌리지 않는다 등): `docs/rules/workflow.md` 끝.
- 옛 실행 확인 기록과 지난 문단: `docs/HANDOFF_HISTORY.md`.
- 커밋에 넣지 않은 것: `.codex/`와 `AGENTS.md`: 사용자의 파일이고 원래 컴퓨터에만 있다.
- 커밋에 넣지 않은 것: playtester가 남긴 실행 로그와 화면 캡처: 저장소 밖의 임시 폴더에 있다.
