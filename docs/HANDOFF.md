# 인수인계 — 2026-12-01 메인 스토리 묶음(「칼집의 끈」) 진행 중 — 071(5장) 끝, 다음은 /clear 뒤 072(엔딩과 후일담) · 규칙 갈래 R05c 끝(공용에 듦, 판 R5c를 기다림)

이 파일은 새 세션이 읽고 이어 가기 위한 것이다. 사용자가 "계획 계속 진행해줘"라고 하면 이 파일의 "1. 바로 다음에 할 일"부터 시작한다. 이어 받은 세션은 일을 마칠 때마다 이 파일을 지금 상태로 고치거나, 더 필요 없으면 지운다.

**이 파일은 짧게 둔다**(사용자 지시 2026-11-30 — `/clear` 뒤마다 통째로 읽힌다): 1번에는 갈래마다 지금 문단 하나만 둔다. 새 문단을 적으면 그 갈래의 앞 문단은 `docs/HANDOFF_HISTORY.md`의 "1. 지난 문단" 머리로 옮긴다. 판 · 보류한 값은 `docs/HANDOFF_BOARDS.md`에 둔다. 두 파일은 이어 받을 때 읽지 않고 필요한 것만 Grep으로 찾는다.

- 브랜치: `stage6-content`(2026-11-27 `main`의 R02 커밋에서 갈랐다. 그림 생성의 작업 폴더는 `%TEMP%\bravi-style\041`(판 `board-S0`~`S4`, 재기·굽기의 감싸개 — 042가 본뜬다). 6단계의 커밋은 이 브랜치에 로컬로만 있다 — `main`에 합치기와 푸시는 사용자가 하라고 할 때만).
- 로컬에만 있는 것(저장소에 올라가지 않는다): 참고 자리 `docs/style/reference/`(손 모양 사진 `레이피어 파지.png`와 `레이피어참조.jfif`가 있다. 결정 178·179로 올리지 않는다), 생성 그림 `docs/style/generated/`(021~027의 그림 전부, 손질본 `cut/`, 넣은 그림 `in/`), 글꼴 `docs/style/generated/fonts/`(약 71MB), 옛 도구 `docs/style/generated/tools-before-028/`(물린 자리. 022~024의 옛 도구 일곱도 여기). 판정 도구는 저장소의 `docs/style/tools/`에 있다. 기준 이미지 여덟 장은 `docs/style/basis/`, 게임 애셋은 `assets/`(목록 `assets/MANIFEST.md`).

## 1. 바로 다음에 할 일

> **두 갈래 모두에게(2026-11-30 토큰 줄이기)**: `CLAUDE.md`를 123KB → 16KB로 줄였다. 3 · 4 · 5 · 6 · 7 · 8 · 11장의 세부는 `docs/rules/`(`duel.md` · `commissions.md` · `day-and-reputation.md` · `art-and-folders.md` · `workflow.md`)가 원본이다. 새 규칙 · 수치 · 이력은 그 파일에 쓰고 `CLAUDE.md`에는 요약이 달라질 때만 한 줄. **R05c 가지가 `CLAUDE.md` 3장에 더한 줄은 병합 때 `docs/rules/duel.md`의 같은 자리로 옮기고, `CLAUDE.md`의 충돌은 공용 쪽(요약)을 따른다.**

### 메인 스토리 묶음(이 작업 트리 · `stage6-content`)

**071(5장 「끝을 보는 결투」)을 끝냈다 — 실제 일정에 1~5장이 켜졌다(5장이 묶음의 마지막 장). 다음은 072(엔딩과 후일담 — 064 차례 표: 엔딩 화면 갈래 둘 · 칼집의 끝 모습 · `story.ending.` · `story.apprentice_asked` · 후일담 손님 둘 · 처음 화면의 "후일담"). 번호가 바뀌므로 `/clear` 뒤 "계획 계속 진행해줘"로 시작한다.**(2026-12-01. 계획 `docs/plans/071-chapter5.md` v2, 결정 1850~1869, 보고서 `docs/reports/071-chapter5.md`, 커밋 계획 `e88dba4` · C1 `42bde92` · C1b `3dff029` · C2 `353dcfb` · 문서). 5장: id `edict`, 열쇠 길드장 안셀모의 무장 해제 × 바스티아노 2단(광장, 칼 여섯 번 — 사용자 답 U1, 스침 감점 0 — U2), 곁 없음, 문턱 20 · 2 · 13 · 3, 갈래 `letgo`(4장 `kept`) → `base`, 다시 청함 2 · 사흘. **072가 받는 것**(1862): 끝 표시 `story.done.edict.<첫날>.<kept|failed|declined>.<n>`(첫날은 마지막 판의 날), 엔딩은 `StoryLine.ending()`의 세 값(`kept` → 끈을 풀다, `failed` · `declined` → 묶인 채로 — 1558), 5장 끝 글이 그 갈래로 이어진다. 072가 고칠 것: T262 ⑥(5장 뒤의 조용함 — 카드가 비고 `title_name`이 빈 글, BACKLOG 071-1), 엔딩 날 기준은 걷기 표(늘 해냄 17 · 반반 19/20 · 거절 손 33 · `ch5worst` 35 — 결정 1868). 072는 처음 화면 · 저장의 표시를 건드리니 규칙 갈래에 알린다. 지금 수: 테스트 **299/299**(조각 넷 81 · 57 · 60 · 101 — 조각 이름은 `%TEMP%\bravi-070\v0\chunks.txt`의 줄 머리 `N: `를 떼고) · 스모크 OK(이야기 다리 다섯) · UI 146(바탕 `%TEMP%\bravi-071\v3\ui`) · storygold SAME · 골든 `OK 40`. 봇 단계 `edict5*` 다섯(`-Finisher off` — 43.0초 · 해냄 48/60). **규칙 갈래에 알릴 것**(떠 있지 않아 여기와 보고서로): `DISARM`이 하루 일정에 처음 선다(5장 열쇠 하나, 이네스는 연습 그대로 — `disarm_condition.gd` 0줄), T349 ④가 새 의뢰 하나(상대 10, "막히면"), `verify.ps1`에 `edict5*` 다섯, R06 뒤 RM에서 `edict5*`도 다시 잰다(071-4 패배 12). 071은 05 · 06 · 08과 BACKLOG R05c-1 · R05c-2를 건드리지 않았다(판 R5c 대기 — 사용자 2026-12-01 "지금은 게임을 직접 플레이해볼 수 없어"로 071을 먼저 했다). **판 S-J**(나중에 사용자가 볼 것)는 `docs/HANDOFF_BOARDS.md`. 빨리 보는 길: `powershell -ExecutionPolicy Bypass -File tools\play-story-ch1.ps1 -Chapter 5`(16일차 아침, `-Base`는 `base` 문단, `-Retry`는 한 번 진 뒤 다시 청해 온 아침).

### 규칙 갈래(R05c 끝 — 공용에 들었다)

**R05c(세 상대의 제 버릇)를 끝내고 공용 `stage6-content`에 넣었다(2026-12-01). 판 R5c를 기다린다 — 사용자가 직접 해 보고 답한다, 메인은 대신 고르지 않는다(결정 1962). 답 전에는 R06을 시작하지 않는다.** 계획 `docs/plans/R05c-habits.md` v2, 결정 1950~1979, 보고서 `docs/reports/R05c-habits.md`, 판 `docs/HANDOFF_BOARDS.md` "판 R5c", 미룬 것 BACKLOG R05c-1~6. 커밋: C1 `8a3b0bb` · C2 `1afb5e2` · `f2fbf4d` · `f704631` · 손잡이 `308d156`(06 · 08 큰 베기 무게 1 → 2) · 합침 `041e939` · C3(문서). 지금 수: 테스트 297(조각 넷 81 · 57 · 60 · 99) · 골든 OK 40 · storygold SAME · UI 135 — 결과 `%TEMP%\bravi-R05c\after4\`(손잡이 뒤) · `merge\`(합친 나무). **판 R5c를 물을 때**: 묶음 K 장 `%TEMP%\bravi-R05c\after3\feelK` 여섯과 보고서 2번의 견줌의 표를 띄우고(`start`), 메인이 게임을 켜(`play.ps1`) 사용자가 직접 해 본 뒤 선택 창으로 묻는다. 답은 DECISIONS "계획 R05c" 끝(1980~)과 판 · 보고서 4번에 적고 커밋 C4(R5c-2 "나"면 꾸짖는 찌르기 색을 노랑으로 — 데이터 한 칸, 골든 05 네 줄의 data_sha 다시). 그다음 R06 → R07. worktree `C:\godot\bravi-r05b`(r05c-impl) · `%TEMP%\bravi-R05c\c2`(r05c-habits)는 더 쓰지 않는다(지우는 것은 사용자에게 묻고).

## 2. 그 밖 (이 파일은 1번만 둔다 — 2026-11-30)

- 보류한 결정과 판: `docs/HANDOFF_BOARDS.md`. 고칠 거리: `docs/BACKLOG.md`.
- 다른 컴퓨터용 작업 규칙(메인은 테스트 · 게임을 직접 돌리지 않는다 등): `docs/rules/workflow.md` 끝.
- 옛 실행 확인 기록과 지난 문단: `docs/HANDOFF_HISTORY.md`.
- 커밋에 넣지 않은 것: `.codex/`와 `AGENTS.md`: 사용자의 파일이고 원래 컴퓨터에만 있다.
- 커밋에 넣지 않은 것: playtester가 남긴 실행 로그와 화면 캡처: 저장소 밖의 임시 폴더에 있다.
