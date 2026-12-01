# 인수인계 — 2026-12-01 메인 스토리 묶음(「칼집의 끈」) 진행 중 — 076(연계 ① 도장 · ② 아버지의 칼) 끝 — 다음은 /clear 뒤 076b(되풀이의 폭) · 규칙 갈래 R05c 끝(공용에 듦, 판 R5c를 기다림)

이 파일은 새 세션이 읽고 이어 가기 위한 것이다. 사용자가 "계획 계속 진행해줘"라고 하면 이 파일의 "1. 바로 다음에 할 일"부터 시작한다. 이어 받은 세션은 일을 마칠 때마다 이 파일을 지금 상태로 고치거나, 더 필요 없으면 지운다.

**이 파일은 짧게 둔다**(사용자 지시 2026-11-30 — `/clear` 뒤마다 통째로 읽힌다): 1번에는 갈래마다 지금 문단 하나만 둔다. 새 문단을 적으면 그 갈래의 앞 문단은 `docs/HANDOFF_HISTORY.md`의 "1. 지난 문단" 머리로 옮긴다. 판 · 보류한 값은 `docs/HANDOFF_BOARDS.md`에 둔다. 두 파일은 이어 받을 때 읽지 않고 필요한 것만 Grep으로 찾는다.

- 브랜치: `stage6-content`(2026-11-27 `main`의 R02 커밋에서 갈랐다. 그림 생성의 작업 폴더는 `%TEMP%\bravi-style\041`(판 `board-S0`~`S4`, 재기·굽기의 감싸개 — 042가 본뜬다). 6단계의 커밋은 이 브랜치에 로컬로만 있다 — `main`에 합치기와 푸시는 사용자가 하라고 할 때만).
- 로컬에만 있는 것(저장소에 올라가지 않는다): 참고 자리 `docs/style/reference/`(손 모양 사진 `레이피어 파지.png`와 `레이피어참조.jfif`가 있다. 결정 178·179로 올리지 않는다), 생성 그림 `docs/style/generated/`(021~027의 그림 전부, 손질본 `cut/`, 넣은 그림 `in/`), 글꼴 `docs/style/generated/fonts/`(약 71MB), 옛 도구 `docs/style/generated/tools-before-028/`(물린 자리. 022~024의 옛 도구 일곱도 여기). 판정 도구는 저장소의 `docs/style/tools/`에 있다. 기준 이미지 여덟 장은 `docs/style/basis/`, 게임 애셋은 `assets/`(목록 `assets/MANIFEST.md`).

## 1. 바로 다음에 할 일

> **두 갈래 모두에게(2026-11-30 토큰 줄이기)**: `CLAUDE.md`를 123KB → 16KB로 줄였다. 3 · 4 · 5 · 6 · 7 · 8 · 11장의 세부는 `docs/rules/`(`duel.md` · `commissions.md` · `day-and-reputation.md` · `art-and-folders.md` · `workflow.md`)가 원본이다. 새 규칙 · 수치 · 이력은 그 파일에 쓰고 `CLAUDE.md`에는 요약이 달라질 때만 한 줄. **R05c 가지가 `CLAUDE.md` 3장에 더한 줄은 병합 때 `docs/rules/duel.md`의 같은 자리로 옮기고, `CLAUDE.md`의 충돌은 공용 쪽(요약)을 따른다.**

### 메인 스토리 묶음(이 작업 트리 · `stage6-content`)

**076(연계 ① 아고스티노의 도장 · ② 아버지의 칼)이 끝났다(2026-12-01 — 보고서 `docs/reports/076-chains-dojo-fathers-sword.md`, 결정 2073~2086, 커밋 작업 0 `1487235` · C1 `9887168` · C2 `7eb1840` · C3 · C4). 다음은 076b(되풀이의 폭 — 같은 번호의 덧계획이지만 컨텍스트가 커서 이 자리에서 끊었다). `/clear` 뒤 "계획 계속 진행해줘"로 076b의 계획부터(planner — 로드맵 `docs/plans/074-story-expansion-roadmap.md`(30KB 넘음 — Grep으로) "계획의 차례" 표의 076b 줄 + BACKLOG 076-2: 21 · 27일차 `THIN_FILTERED_DAYS`를 비우는 것을 완료 기준에).** 076이 남긴 것: 연계 의뢰 폴더 `data/commissions/chains/`, 이야기 `data/tales/<연계>_<n>.tres`, 머리 날 파일 `day_15 · 17 · 21 · 24 · 27 · 30 · 32 · 37`(머리 + 그날 꼬리 − 그 의뢰인의 되풀이 판), 끝 판 `sister_sword`가 37일차에 섬, 4장 `min_knots` 2(T407 `REAL_GATES` · `StorySave.chain_flags`가 연계 표시를 아침 깃발에 더함 — 다음 연계 계획이 매듭을 올리면 같은 셋을 고친다), T238 · T403 · T404가 실제 일정을 읽음 · T408(`CHAIN_DAYS` — 연계 계획마다 줄을 더함) · 까닭 표 `CROSSOVER`(되풀이 인물이 서면 한 줄), T198 · T194는 연계 판을 거름, `HEADS_FILLED_END` 34(33~36일차 머리 없는 넷 — 076c 몫), 상대별 의뢰 명단 테스트 다섯은 `load_tree` 차례로 새 의뢰를 넣어야 한다, 봇 단계 `dojo*` · `father*` 열여덟(사다리 `dojo_1` 3 · 1, `fathers_sword_3` 감점 55, 밖 수는 BACKLOG 076-3). 걷기: 장 첫날 · 엔딩은 075c 그대로, `walkratio,15-34` 늘 해냄 17%. 지금 수: tests 308(조각 84 · 65 · 82 · 77) · UI 147 · 골든 다섯 SAME. 구현 worktree `C:\godot\bravi-076`(가지 `story-076` — 공용에 빨리 감기로 들었다, 지워도 된다 · 사용자에게 묻고). 새 worktree는 첫 가져오기가 글꼴 · UI 그림 오류로 한 번 FAIL하니 조각 하나를 한 번 더 돌린다. **메모리**: 남은 메모리 2GB 안팎 — tests는 `run_tests.ps1 -Only`의 조각 넷을 전경(timeout 600000)으로(결정 2061, 조각 목록은 075b 보고서 2번). verifier가 timeout을 넘기면 저절로 백그라운드로 넘어가 이어 알린다 — 기다리면 된다. worktree `.claude/worktrees/agent-*`(둘)은 옛 것이라 지워도 된다(사용자에게 묻고). 그 뒤 076c(⑤ 염색장 · 첫 창 채움 · 손맛 판) …, 끝에 089 · 090 · 072 · 073. 지난 문단은 `docs/HANDOFF_HISTORY.md` 1번 머리.

> **규칙 갈래에게 — 계획 076이 건드리는 파일(2026-12-01, 계획 `docs/plans/076-chains-dojo-fathers-sword.md` v2 "규칙 갈래에 알릴 파일")**: 075c의 것(장 문 칸 · `verify.ps1 -Tier` · T407 등, 결정 2064~2072)은 공용에 들었다(옛 알림은 `docs/HANDOFF_HISTORY.md` 1번 머리). 076: **하루 일정에 서는 무장 해제가 둘이 된다** — `data/commissions/variants/sister_sword.tres`(플래그 세 칸만, 조건 · 값 0줄)가 37일차 머리에 서고 `tests/disarm_tests.gd` T337 ① · ②를 고친다(`DisarmCondition`의 판정 · 값을 바꾸면 `father4*`를 다시 잰다). 새 폴더 `data/commissions/chains/`(의뢰 일곱 — `load_tree`를 도는 R 쪽 테스트 · T349 ④의 귀띔 낱말에 든다) · `data/tales/dojo_1~4` · `fathers_sword_1~4` · `data/days/day_15` 등 여덟 · `data/day_schedule.tres` · `data/story/chapter_04.tres`(`min_knots` 2). 테스트: `tests/verify.ps1`(새 `-Stats` 단계 열여덟 `dojo*` · `father*`), **상대별 의뢰 명단 `tests/second` · `third` · `fifth` · `sixth` · `seventh_opponent_tests.gd`**(`fifth` · `sixth`는 R05c가 05 · 06을 고칠 때 겹칠 수 있다 — 076의 명단 줄을 살려 합친다), `tests/stage6_tests.gd`(T198 ③ · ⑪ — `_chain_board`), `tests/week2_frame_tests.gd`(T406 · T193), `tests/chain_tests.gd` · `tests/story_tests.gd`(T238 · T403 · T404 · T407 · 새 T408), `tests/story_tables.gd`, `tests/counter_art_tests.gd` · `tests/stage_tests.gd`, `tests/story_save.gd` · `tests/day_smoke.gd`, 100일 골든 셋. **상대 파일(`data/opponents/`)은 건드리지 않는다** — 판 R5c의 답으로 05 · 06 값이 바뀌면 그 계획이 `dojo2*` · `dojo3*`를 다시 재고 귀띔 문장을 본다. 076의 새 의뢰에 져 주기는 없다(R06이 져 주기를 고치면 100일 · 42일 골든은 그쪽이 다시 쓴다 — 075b부터). 결정 2073~2085 · 테스트 T408. 같은 줄을 고치고 있으면 HANDOFF에 적어 차례를 맞춘다 — 합칠 때 두 쪽 줄을 다 둔다.

### 규칙 갈래(R05c 끝 — 공용에 들었다)

**R05c(세 상대의 제 버릇)를 끝내고 공용 `stage6-content`에 넣었다(2026-12-01). 판 R5c를 기다린다 — 사용자가 직접 해 보고 답한다, 메인은 대신 고르지 않는다(결정 1962). 답 전에는 R06을 시작하지 않는다.** 계획 `docs/plans/R05c-habits.md` v2, 결정 1950~1979, 보고서 `docs/reports/R05c-habits.md`, 판 `docs/HANDOFF_BOARDS.md` "판 R5c", 미룬 것 BACKLOG R05c-1~6. 커밋: C1 `8a3b0bb` · C2 `1afb5e2` · `f2fbf4d` · `f704631` · 손잡이 `308d156`(06 · 08 큰 베기 무게 1 → 2) · 합침 `041e939` · C3(문서). 지금 수: 테스트 297(조각 넷 81 · 57 · 60 · 99) · 골든 OK 40 · storygold SAME · UI 135 — 결과 `%TEMP%\bravi-R05c\after4\`(손잡이 뒤) · `merge\`(합친 나무). **판 R5c를 물을 때**: 묶음 K 장 `%TEMP%\bravi-R05c\after3\feelK` 여섯과 보고서 2번의 견줌의 표를 띄우고(`start`), 메인이 게임을 켜(`play.ps1`) 사용자가 직접 해 본 뒤 선택 창으로 묻는다. 답은 DECISIONS "계획 R05c" 끝(1980~)과 판 · 보고서 4번에 적고 커밋 C4(R5c-2 "나"면 꾸짖는 찌르기 색을 노랑으로 — 데이터 한 칸, 골든 05 네 줄의 data_sha 다시). 그다음 R06 → R07. worktree `C:\godot\bravi-r05b`(r05c-impl) · `%TEMP%\bravi-R05c\c2`(r05c-habits)는 더 쓰지 않는다(지우는 것은 사용자에게 묻고).

## 2. 그 밖 (이 파일은 1번만 둔다 — 2026-11-30)

- 보류한 결정과 판: `docs/HANDOFF_BOARDS.md`. 고칠 거리: `docs/BACKLOG.md`.
- 다른 컴퓨터용 작업 규칙(메인은 테스트 · 게임을 직접 돌리지 않는다 등): `docs/rules/workflow.md` 끝.
- 옛 실행 확인 기록과 지난 문단: `docs/HANDOFF_HISTORY.md`.
- 커밋에 넣지 않은 것: `.codex/`와 `AGENTS.md`: 사용자의 파일이고 원래 컴퓨터에만 있다.
- 커밋에 넣지 않은 것: playtester가 남긴 실행 로그와 화면 캡처: 저장소 밖의 임시 폴더에 있다.
