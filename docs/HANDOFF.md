# 인수인계 — 2026-12-02 메인 스토리 묶음(「칼집의 끈」) 진행 중 — 076b(되풀이의 폭) 끝 — 다음은 076c(⑤ 염색장 · 첫 창 채움 · 첫 재미 판) · 규칙 갈래 R05c 끝(공용에 듦, 판 R5c를 기다림)

이 파일은 새 세션이 읽고 이어 가기 위한 것이다. 사용자가 "계획 계속 진행해줘"라고 하면 이 파일의 "1. 바로 다음에 할 일"부터 시작한다. 이어 받은 세션은 일을 마칠 때마다 이 파일을 지금 상태로 고치거나, 더 필요 없으면 지운다.

**이 파일은 짧게 둔다**(사용자 지시 2026-11-30 — `/clear` 뒤마다 통째로 읽힌다): 1번에는 갈래마다 지금 문단 하나만 둔다. 새 문단을 적으면 그 갈래의 앞 문단은 `docs/HANDOFF_HISTORY.md`의 "1. 지난 문단" 머리로 옮긴다. 판 · 보류한 값은 `docs/HANDOFF_BOARDS.md`에 둔다. 두 파일은 이어 받을 때 읽지 않고 필요한 것만 Grep으로 찾는다.

- 브랜치: `stage6-content`(2026-11-27 `main`의 R02 커밋에서 갈랐다. 그림 생성의 작업 폴더는 `%TEMP%\bravi-style\041`(판 `board-S0`~`S4`, 재기·굽기의 감싸개 — 042가 본뜬다). 6단계의 커밋은 이 브랜치에 로컬로만 있다 — `main`에 합치기와 푸시는 사용자가 하라고 할 때만).
- 로컬에만 있는 것(저장소에 올라가지 않는다): 참고 자리 `docs/style/reference/`(손 모양 사진 `레이피어 파지.png`와 `레이피어참조.jfif`가 있다. 결정 178·179로 올리지 않는다), 생성 그림 `docs/style/generated/`(021~027의 그림 전부, 손질본 `cut/`, 넣은 그림 `in/`), 글꼴 `docs/style/generated/fonts/`(약 71MB), 옛 도구 `docs/style/generated/tools-before-028/`(물린 자리. 022~024의 옛 도구 일곱도 여기). 판정 도구는 저장소의 `docs/style/tools/`에 있다. 기준 이미지 여덟 장은 `docs/style/basis/`, 게임 애셋은 `assets/`(목록 `assets/MANIFEST.md`).

## 1. 바로 다음에 할 일

> **두 갈래 모두에게(2026-11-30 토큰 줄이기)**: `CLAUDE.md`를 123KB → 16KB로 줄였다. 3 · 4 · 5 · 6 · 7 · 8 · 11장의 세부는 `docs/rules/`(`duel.md` · `commissions.md` · `day-and-reputation.md` · `art-and-folders.md` · `workflow.md`)가 원본이다. 새 규칙 · 수치 · 이력은 그 파일에 쓰고 `CLAUDE.md`에는 요약이 달라질 때만 한 줄. **R05c 가지가 `CLAUDE.md` 3장에 더한 줄은 병합 때 `docs/rules/duel.md`의 같은 자리로 옮기고, `CLAUDE.md`의 충돌은 공용 쪽(요약)을 따른다.**

### 메인 스토리 묶음(이 작업 트리 · `stage6-content`)

**076c 진행 중(2026-12-02 — 계획 `docs/plans/076c-dyers-and-first-window.md` v2, 두 검토 2회차 승인, 구현 worktree `C:\godot\bravi-076` 가지 `story-076c`, 차례 이름 `story-076c`).** **076b(되풀이의 폭)가 끝났다(2026-12-02 — 보고서 `docs/reports/076b-recurring-breadth.md`, 결정 2087~2096, 커밋 작업 0 `83fda82` · C1 `f12c1de` · C2 `7d99508` · C3). 다음은 076c(⑤ 강 위의 염색장 · 첫 창 채움 · 첫 재미 판 — 같은 번호의 덧계획). 076c의 계획부터(planner — 로드맵 `docs/plans/074-story-expansion-roadmap.md`(30KB 넘음 — Grep으로) "계획의 차례" 표의 076c 줄 · 판 S-K-3과 그 "076 뒤 · 076b 뒤 볼 거리" · BACKLOG 076-1 · 076-3).** 076b가 남긴 것: 되풀이 의뢰 열둘(1주차 여섯 + `variants/`의 `draper_apron` · `bet_head` · `dance_shove` × 07 굴리엘모, `sister_hat` · `milliner_hold` · `usurer_hand` × 06 베아트리체), 꼬리 판 일곱은 의뢰인 여섯이 하나씩 · 앞 셋에 06이나 07 · 져 주기는 앞 셋 밖(T409가 지킨다 — 연계 계획이 머리 날 파일을 더하면 "머리 + 그날 꼬리 − 머리 의뢰인"을 T409 ⑤가 본다), `THIN_FILTERED_DAYS`는 지웠다, `CROSSOVER` 10줄(**06 · 07을 상대로 쓰는 장 · 연계 · 한 번뿐인 판은 줄이 든다** — 2089), 명단 테스트 셋(`second` · `sixth` · `seventh`), 봇 단계 `wide*` 열넷(사다리 `milliner_hold` 막기 6). 걷기: 늘 해냄 · 늘 거절은 076 그대로, 반반 손은 2장이 34 → 24일차(EARLY — 띠 26~32 밖)이고 hearing · scar가 `gates`로 열림, `walkratio,half,15-34` 9/60. 지금 수: tests 309(조각 D 78 · C 82 · B 65 · A 84) · UI 147 · 골든 다섯 SAME. **메모리**: 남은 메모리 2GB 안팎 — tests는 `run_tests.ps1 -Only`의 조각 넷을 전경(timeout 600000)으로(결정 2061, 조각 이름은 `run_tests.gd`의 `TEST_FILES` 차례 — D `tale_tests`~`chain_tests` · C `sixth_opponent_tests`~`closing_tests` · B `counter_art_tests`~`feint_tests` · A `project_tests`~`manuscript_tests`). 조각 출력에는 초가 찍히지 않는다. verifier의 봇 단계 출력은 한글 칸이 깨지니 숫자 칸만 읽는다. 구현 worktree `C:\godot\bravi-076`(가지 `story-076` · `story-076b` — 공용에 빨리 감기로 들었다, 다시 써도 되고 지워도 된다 · 지우는 것은 사용자에게 묻고). worktree `.claude/worktrees/agent-*`(둘)은 옛 것이라 지워도 된다(사용자에게 묻고). 그 뒤 077 …, 끝에 089 · 090 · 072 · 073. 지난 문단은 `docs/HANDOFF_HISTORY.md` 1번 머리.

> **규칙 갈래에게 — 계획 076c가 건드리는 파일(2026-12-02, 진행 중 — 가지 `story-076c`, 공용에 빨리 감기로 든다. 계획 `docs/plans/076c-dyers-and-first-window.md` "규칙 갈래에 알릴 파일" · 076b의 알림은 `docs/HANDOFF_HISTORY.md` 1번 머리)**: `data/story/chapter_02.tres`(`side_tales` 넷) · `chapter_03.tres`(`requires_knots` · `min_knots`, 문 칸이 바뀔 수 있다) — 장의 문을 건드리는 R 쪽 계획은 이 칸을 살려 합친다. 새 날 파일 `data/days/day_19` · `22` · `23` · `26` · `29` · `31` · `34.tres`와 `data/day_schedule.tres`(그 자리 · `tales` 열) — 져 주기는 꼬리 판 그대로 앞 셋 밖이라 R06이 날 목록을 건드리지 않아도 된다. 새 의뢰 열(`chains/dyers_1~3` · `variants/` 일곱) — **06 베아트리체(`draper_silk` · `easter_feud`) · 08 코르넬리아(`count_toll` · `dance_booth`)를 상대로 한 넷은 판 R5c의 답에 묶인다**(06 · 08이 바뀌면 `oncesilk*` · `oncefeud*` · `oncetoll*` · `oncebooth*`를 다시 재고 귀띔 문장을 본다, T349 ④). 져 주기 · 무장 해제 0, 상대 파일 0줄. 테스트: `tests/story_tests.gd`(`_rule_errors` ③ · T407), `chapter_tests` · `chain_tests`(T410) · `week2_frame_tests`(T194) · `story_tables` · `old14` · `story_save` · `story_save_main` · `story_walk` · `story_walk_main` · `run_story_walk.ps1` · `verify.ps1`(단계 스물) · 명단 테스트(`counter_art` · `stage` · `second` · `third` · `fourth` · `sixth` · `seventh` · `eighth_opponent_tests.gd` — 겹치면 076c의 명단 줄을 살려 합친다), `tools/play-story-ch1.ps1`(`-Day`). 결정 2097~2110 · T410.

### 규칙 갈래(R05c 끝 — 공용에 들었다)

**R05c(세 상대의 제 버릇)를 끝내고 공용 `stage6-content`에 넣었다(2026-12-01). 판 R5c를 기다린다 — 사용자가 직접 해 보고 답한다, 메인은 대신 고르지 않는다(결정 1962). 답 전에는 R06을 시작하지 않는다.** 계획 `docs/plans/R05c-habits.md` v2, 결정 1950~1979, 보고서 `docs/reports/R05c-habits.md`, 판 `docs/HANDOFF_BOARDS.md` "판 R5c", 미룬 것 BACKLOG R05c-1~6. 커밋: C1 `8a3b0bb` · C2 `1afb5e2` · `f2fbf4d` · `f704631` · 손잡이 `308d156`(06 · 08 큰 베기 무게 1 → 2) · 합침 `041e939` · C3(문서). 지금 수: 테스트 297(조각 넷 81 · 57 · 60 · 99) · 골든 OK 40 · storygold SAME · UI 135 — 결과 `%TEMP%\bravi-R05c\after4\`(손잡이 뒤) · `merge\`(합친 나무). **판 R5c를 물을 때**: 묶음 K 장 `%TEMP%\bravi-R05c\after3\feelK` 여섯과 보고서 2번의 견줌의 표를 띄우고(`start`), 메인이 게임을 켜(`play.ps1`) 사용자가 직접 해 본 뒤 선택 창으로 묻는다. 답은 DECISIONS "계획 R05c" 끝(1980~)과 판 · 보고서 4번에 적고 커밋 C4(R5c-2 "나"면 꾸짖는 찌르기 색을 노랑으로 — 데이터 한 칸, 골든 05 네 줄의 data_sha 다시). 그다음 R06 → R07. worktree `C:\godot\bravi-r05b`(r05c-impl) · `%TEMP%\bravi-R05c\c2`(r05c-habits)는 더 쓰지 않는다(지우는 것은 사용자에게 묻고).

## 2. 그 밖 (이 파일은 1번만 둔다 — 2026-11-30)

- 보류한 결정과 판: `docs/HANDOFF_BOARDS.md`. 고칠 거리: `docs/BACKLOG.md`.
- 다른 컴퓨터용 작업 규칙(메인은 테스트 · 게임을 직접 돌리지 않는다 등): `docs/rules/workflow.md` 끝.
- 옛 실행 확인 기록과 지난 문단: `docs/HANDOFF_HISTORY.md`.
- 커밋에 넣지 않은 것: `.codex/`와 `AGENTS.md`: 사용자의 파일이고 원래 컴퓨터에만 있다.
- 커밋에 넣지 않은 것: playtester가 남긴 실행 로그와 화면 캡처: 저장소 밖의 임시 폴더에 있다.
