# 인수인계 — 2026-12-02 메인 스토리 묶음(「칼집의 끈」) 진행 중 — 076c(첫 창 채움) 끝, 판 S-K-3 손맛 판을 기다림 — 다음은 /clear 뒤 077(메인 보강 ㄱ) · 규칙 갈래 R05c 끝(공용에 듦, 판 R5c를 기다림)

이 파일은 새 세션이 읽고 이어 가기 위한 것이다. 사용자가 "계획 계속 진행해줘"라고 하면 이 파일의 "1. 바로 다음에 할 일"부터 시작한다. 이어 받은 세션은 일을 마칠 때마다 이 파일을 지금 상태로 고치거나, 더 필요 없으면 지운다.

**이 파일은 짧게 둔다**(사용자 지시 2026-11-30 — `/clear` 뒤마다 통째로 읽힌다): 1번에는 갈래마다 지금 문단 하나만 둔다. 새 문단을 적으면 그 갈래의 앞 문단은 `docs/HANDOFF_HISTORY.md`의 "1. 지난 문단" 머리로 옮긴다. 판 · 보류한 값은 `docs/HANDOFF_BOARDS.md`에 둔다. 두 파일은 이어 받을 때 읽지 않고 필요한 것만 Grep으로 찾는다.

- 브랜치: `stage6-content`(2026-11-27 `main`의 R02 커밋에서 갈랐다. 그림 생성의 작업 폴더는 `%TEMP%\bravi-style\041`(판 `board-S0`~`S4`, 재기·굽기의 감싸개 — 042가 본뜬다). 6단계의 커밋은 이 브랜치에 로컬로만 있다 — `main`에 합치기와 푸시는 사용자가 하라고 할 때만).
- 로컬에만 있는 것(저장소에 올라가지 않는다): 참고 자리 `docs/style/reference/`(손 모양 사진 `레이피어 파지.png`와 `레이피어참조.jfif`가 있다. 결정 178·179로 올리지 않는다), 생성 그림 `docs/style/generated/`(021~027의 그림 전부, 손질본 `cut/`, 넣은 그림 `in/`), 글꼴 `docs/style/generated/fonts/`(약 71MB), 옛 도구 `docs/style/generated/tools-before-028/`(물린 자리. 022~024의 옛 도구 일곱도 여기). 판정 도구는 저장소의 `docs/style/tools/`에 있다. 기준 이미지 여덟 장은 `docs/style/basis/`, 게임 애셋은 `assets/`(목록 `assets/MANIFEST.md`).

## 1. 바로 다음에 할 일

> **두 갈래 모두에게(2026-11-30 토큰 줄이기)**: `CLAUDE.md`를 123KB → 16KB로 줄였다. 3 · 4 · 5 · 6 · 7 · 8 · 11장의 세부는 `docs/rules/`(`duel.md` · `commissions.md` · `day-and-reputation.md` · `art-and-folders.md` · `workflow.md`)가 원본이다. 새 규칙 · 수치 · 이력은 그 파일에 쓰고 `CLAUDE.md`에는 요약이 달라질 때만 한 줄. **R05c 가지가 `CLAUDE.md` 3장에 더한 줄은 병합 때 `docs/rules/duel.md`의 같은 자리로 옮기고, `CLAUDE.md`의 충돌은 공용 쪽(요약)을 따른다.**

### 메인 스토리 묶음(이 작업 트리 · `stage6-content`)

**076c(첫 창 채움 — ⑤ 강 위의 염색장 · 한 번뿐인 판 일곱 · 반반 손의 문)가 끝났다(2026-12-02 — 보고서 `docs/reports/076c-dyers-and-first-window.md`, 결정 2097~2110, 커밋 작업 0 `4bbd8a3` · C1 `0621f26` · C3 `27ed8a7` · C4). 다음은 077(메인 보강 ㄱ — 바스티아노 신념형 · 니노 필경사 · 주인공의 과거, 4 · 5장 · 2장의 글, 도시 소식 칸). 077의 계획부터(planner — 로드맵 `docs/plans/074-story-expansion-roadmap.md`(30KB 넘음 — Grep으로) "계획의 차례" 표의 077 줄 · 결정 2016 · 2017 · BACKLOG 075c-3).** **판 S-K-3 "076c 끝 — 첫 재미 판"은 사용자의 답을 기다린다**(`tools\play-story-ch1.ps1 -Day 20|25|30` — 답은 DECISIONS "계획 076c" 끝 · 판 · 보고서 4번에, 문서 커밋 하나. 077은 답을 기다리지 않는다. 답이 K3-1 나 · 다 · 덧물음 나 · K3-2 다면 081 · 080b의 로드맵 줄을 고칠 계획을 고른다). 076c가 남긴 것: ⑤ `dyers`는 2장의 곁 셋(23 · 27 · 31일차 — 늘 해냄), 3장 `requires_knots ["dyers"]` · `min_knots` 1, **장 이야기에 제 연계의 끝 표시 허용**(규칙 ③의 예외 — T239), 한 번뿐인 판 일곱(19 · 22 · 23 · 26 · 29 · 31 · 34, `variants/` — T410 `ONE_OFFS`), **2장 문 평판 14 · 해낸 일 28**(2107 — 저장 도구는 `tests/story_save.gd` `MIN_DONES` 표, T407이 `MIN_DAYS` · `MIN_DONES`를 데이터와 견준다 — 장 문을 고치는 계획은 그 표도 고친다), 걷기 프리셋 `ch1early`의 2장 줄은 실제와 다르다(BACKLOG 076c-2 — 문 칸 걷기는 `-Gates 'ch1early,ch2=14/28/20/6/34,…'`로 시작), 스모크의 다시 올 손님 셈은 장의 첫날로 거른다. 지금 수: tests 310(조각 A 84 · B 65 · C 82 · D 79) · UI 147 · 골든 다섯 SAME, `walkratio,15-34` 늘 해냄 33 · 반반 30 · 반반(b) 30%, 반반 손의 장 모두 띠 안. **메모리**: 남은 메모리 2GB 안팎 — tests는 `run_tests.ps1 -Only`에 **조각의 파일 이름 전부**를 쉼표로 넘겨 전경(timeout 600000)으로(결정 2061 — 처음과 끝 파일 둘만 넘기면 그 둘만 돈다; 076c가 `%TEMP%\bravi-076c\shardA~D.txt`에 목록을 만들어 둠. 조각 A `project_tests`~`manuscript_tests` 20개 · B `counter_art_tests`~`feint_tests` 20개 · C `sixth_opponent_tests`~`closing_tests` 22개 · D `tale_tests`~`chain_tests` 10개, `run_tests.gd`의 `TEST_FILES` 차례). verifier의 봇 단계 출력은 한글 칸이 깨지니 숫자 칸만 읽는다. 끝난 verifier가 백그라운드 감시를 남겨 같은 보고를 되풀이하면 TaskStop으로 멈춘다(차례표는 `-Status`로 본다). 구현 worktree `C:\godot\bravi-076`(가지 `story-076` · `story-076b` · `story-076c` — 공용에 빨리 감기로 들었다, 다시 써도 되고 지워도 된다 · 지우는 것은 사용자에게 묻고). worktree `.claude/worktrees/agent-*`(둘)은 옛 것이라 지워도 된다(사용자에게 묻고). 그 뒤 078 …, 끝에 089 · 090 · 072 · 073. 지난 문단은 `docs/HANDOFF_HISTORY.md` 1번 머리.

> **규칙 갈래에게 — 계획 077이 건드릴 파일(2026-12-02, 구현은 가지 `story-077` → 공용에 빨리 감기. 계획 `docs/plans/077-main-story-reinforce-a.md` "규칙 갈래에 알릴 파일" · 076c의 알림은 `docs/HANDOFF_HISTORY.md` 1번 머리)**: `scripts/economy/closing.gd`(`closing_card` 호출의 인자 · `rows` 한 줄 — 도시 소식), `scripts/economy/day_schedule.gd`(칸 `news` 하나), `data/day_schedule.tres`(`news` 목록), `scripts/story/story_text.gd`(`news_for` · `closing_card`의 마지막 인자 `news := []`), 새 `scripts/story/story_news.gd` · `data/story/news/`, 장 글(`data/story/chapter_02` · `04` · `05.tres`, `data/commissions/story/edict_anselmo` · `guild_matteo` · `scar_nino.tres` — 글 칸만), `tests/ui_shots.gd`(장 이야기 열을 실제 일정으로 · 목록 끝 한 장 `closing-story-news` — 규칙 갈래가 UI 장을 더하면 먼저 든 쪽 뒤에 붙인다), `tests/story_screen_tests.gd`(T411 · T412), `tests/story_walk.gd` · `story_walk_main.gd` · `run_story_walk.ps1`(`walknews`). 상대 · 판정 · 봇 파일 0줄. 결정 2112~2123.

### 규칙 갈래(R05c 끝 — 공용에 들었다)

**R05c(세 상대의 제 버릇)를 끝내고 공용 `stage6-content`에 넣었다(2026-12-01). 판 R5c를 기다린다 — 사용자가 직접 해 보고 답한다, 메인은 대신 고르지 않는다(결정 1962). 답 전에는 R06을 시작하지 않는다.** 계획 `docs/plans/R05c-habits.md` v2, 결정 1950~1979, 보고서 `docs/reports/R05c-habits.md`, 판 `docs/HANDOFF_BOARDS.md` "판 R5c", 미룬 것 BACKLOG R05c-1~6. 커밋: C1 `8a3b0bb` · C2 `1afb5e2` · `f2fbf4d` · `f704631` · 손잡이 `308d156`(06 · 08 큰 베기 무게 1 → 2) · 합침 `041e939` · C3(문서). 지금 수: 테스트 297(조각 넷 81 · 57 · 60 · 99) · 골든 OK 40 · storygold SAME · UI 135 — 결과 `%TEMP%\bravi-R05c\after4\`(손잡이 뒤) · `merge\`(합친 나무). **판 R5c를 물을 때**: 묶음 K 장 `%TEMP%\bravi-R05c\after3\feelK` 여섯과 보고서 2번의 견줌의 표를 띄우고(`start`), 메인이 게임을 켜(`play.ps1`) 사용자가 직접 해 본 뒤 선택 창으로 묻는다. 답은 DECISIONS "계획 R05c" 끝(1980~)과 판 · 보고서 4번에 적고 커밋 C4(R5c-2 "나"면 꾸짖는 찌르기 색을 노랑으로 — 데이터 한 칸, 골든 05 네 줄의 data_sha 다시). 그다음 R06 → R07. worktree `C:\godot\bravi-r05b`(r05c-impl) · `%TEMP%\bravi-R05c\c2`(r05c-habits)는 더 쓰지 않는다(지우는 것은 사용자에게 묻고).

## 2. 그 밖 (이 파일은 1번만 둔다 — 2026-11-30)

- 보류한 결정과 판: `docs/HANDOFF_BOARDS.md`. 고칠 거리: `docs/BACKLOG.md`.
- 다른 컴퓨터용 작업 규칙(메인은 테스트 · 게임을 직접 돌리지 않는다 등): `docs/rules/workflow.md` 끝.
- 옛 실행 확인 기록과 지난 문단: `docs/HANDOFF_HISTORY.md`.
- 커밋에 넣지 않은 것: `.codex/`와 `AGENTS.md`: 사용자의 파일이고 원래 컴퓨터에만 있다.
- 커밋에 넣지 않은 것: playtester가 남긴 실행 로그와 화면 캡처: 저장소 밖의 임시 폴더에 있다.
