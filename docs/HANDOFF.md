# 인수인계 — 2026-12-01 메인 스토리 묶음(「칼집의 끈」) 진행 중 — 070(4장) 끝, 다음은 /clear 뒤 071(5장) · 규칙 갈래 R05c 끝(공용에 듦, 판 R5c를 기다림)

이 파일은 새 세션이 읽고 이어 가기 위한 것이다. 사용자가 "계획 계속 진행해줘"라고 하면 이 파일의 "1. 바로 다음에 할 일"부터 시작한다. 이어 받은 세션은 일을 마칠 때마다 이 파일을 지금 상태로 고치거나, 더 필요 없으면 지운다.

**이 파일은 짧게 둔다**(사용자 지시 2026-11-30 — `/clear` 뒤마다 통째로 읽힌다): 1번에는 갈래마다 지금 문단 하나만 둔다. 새 문단을 적으면 그 갈래의 앞 문단은 `docs/HANDOFF_HISTORY.md`의 "1. 지난 문단" 머리로 옮긴다. 판 · 보류한 값은 `docs/HANDOFF_BOARDS.md`에 둔다. 두 파일은 이어 받을 때 읽지 않고 필요한 것만 Grep으로 찾는다.

- 브랜치: `stage6-content`(2026-11-27 `main`의 R02 커밋에서 갈랐다. 그림 생성의 작업 폴더는 `%TEMP%\bravi-style\041`(판 `board-S0`~`S4`, 재기·굽기의 감싸개 — 042가 본뜬다). 6단계의 커밋은 이 브랜치에 로컬로만 있다 — `main`에 합치기와 푸시는 사용자가 하라고 할 때만).
- 로컬에만 있는 것(저장소에 올라가지 않는다): 참고 자리 `docs/style/reference/`(손 모양 사진 `레이피어 파지.png`와 `레이피어참조.jfif`가 있다. 결정 178·179로 올리지 않는다), 생성 그림 `docs/style/generated/`(021~027의 그림 전부, 손질본 `cut/`, 넣은 그림 `in/`), 글꼴 `docs/style/generated/fonts/`(약 71MB), 옛 도구 `docs/style/generated/tools-before-028/`(물린 자리. 022~024의 옛 도구 일곱도 여기). 판정 도구는 저장소의 `docs/style/tools/`에 있다. 기준 이미지 여덟 장은 `docs/style/basis/`, 게임 애셋은 `assets/`(목록 `assets/MANIFEST.md`).

## 1. 바로 다음에 할 일

> **두 갈래 모두에게(2026-11-30 토큰 줄이기)**: `CLAUDE.md`를 123KB → 16KB로 줄였다. 3 · 4 · 5 · 6 · 7 · 8 · 11장의 세부는 `docs/rules/`(`duel.md` · `commissions.md` · `day-and-reputation.md` · `art-and-folders.md` · `workflow.md`)가 원본이다. 새 규칙 · 수치 · 이력은 그 파일에 쓰고 `CLAUDE.md`에는 요약이 달라질 때만 한 줄. **R05c 가지가 `CLAUDE.md` 3장에 더한 줄은 병합 때 `docs/rules/duel.md`의 같은 자리로 옮기고, `CLAUDE.md`의 충돌은 공용 쪽(요약)을 따른다.**

### 메인 스토리 묶음(이 작업 트리 · `stage6-content`)

**070(4장 「다친 손」)을 끝냈다 — 실제 일정에 1 · 2 · 3 · 4장이 켜졌다. 다음은 071(5장 — 무장 해제 × 바스티아노, 안셀모가 조례 쪽의 도전장을 들고 온다 — 064 차례 표). 번호가 바뀌므로 `/clear` 뒤 "계획 계속 진행해줘"로 시작한다** **(2026-12-01 덧: R05c가 공용에 들었다 — 아래 "규칙 세션에 알릴 것"은 R05c의 합침이 다 했다(결정 1976). 071은 테스트 297 · UI 135(R05c로 15장이 바뀐 바탕 — `%TEMP%\bravi-R05c\merge\ui`)에서 시작하고, 코르넬리아는 이제 "제복을 세 번 스치면 검사필 빗금"이다. BACKLOG R05c-1(`markettiers` 5단 82.9초) · R05c-2(`matteo4rash` 100점 16)는 이야기 단계의 띠 밖이라 071이 볼 몫이다.)**(2026-12-01. 계획 `docs/plans/070-chapter4.md` v3, 결정 1830~1842 · 1842a~j, 보고서 `docs/reports/070-chapter4.md`, 커밋 계획 `baeaf4b` · v3 `62c635a` · C1 `b3578c0` · C1b `56670b9` · C1c `66c7786` · C2 `9bc9512` · 문서). 4장: 열쇠 옛 결투사 니노의 칼 든 손 · 스침도 × 바스티아노 1단(id `scar`, 뒷골목, 자세 9 · 4, 문턱 16 · 4 · 13 · 3, 갈래 `page`(3장 `kept` — `after_chapter` · `after_end`) → `base`), 곁 마테오의 받아 주기 × 코르넬리아(4장 첫날 + 2 — 사용자 답 U1, 결정 1559로 로렌초를 버림). 끝 표시 `story.done.scar.<첫날>.<kept|failed|declined>.<n>` — **071의 5장 갈래는 `after_chapter = &"scar"` · `after_end = "kept"` 하나와 입력 없는 갈래 하나**(1841). 071이 고칠 것: T260 ⑥(4장 뒤의 조용함 — 070이 T258 ⑥을 고친 꼴로), 점수 손 줄 골든 다시 씀(장 상태 칸이 다섯 글자가 된다 — 1839의 지운 견줌 꼴), 5장 띠(BACKLOG 069-7의 5장 몫). 지금 수: 테스트 **292/292**(조각 넷 94 · 81 · 57 · 60 — 조각 이름은 `%TEMP%\bravi-070\v0\chunks.txt`의 줄 머리 `N: `를 떼고, 4번 조각에 `story_tests` · `chapter_tests` 등) · 스모크 OK · UI 135 · storygold SAME · 골든 `OK 40`. 봇 단계 `nino4*` 다섯 · `matteo4*` 넷(4장 띠 40~80초 — `nino4` 39.9초는 0.1 모자람, BACKLOG 070-2). **규칙 세션에 알릴 것**(이 세션에서 떠 있지 않아 여기와 보고서로 — R05c 가지 `r05c-impl`(`C:\godot\bravi-r05b`) · `r05c-data`(`%TEMP%\bravi-R05c\c2`)): 열쇠는 상대 10(T349 ④ 낱말 표에 10이 없으면 01과 같이), 곁은 **코르넬리아(08)** — R05c가 들면 `guild_matteo` 사연 첫 문단의 끝 문장을 "그분은 제복을 세 번 스치면 빗금을 그어요."로 함께 고치고(T259 ④가 08의 `habits[0].trigger`로 낱말을 고른다 — BACKLOG 070-3) `matteo4*` · `hearing`을 R05c의 움직일 단계에 넣는다, `eighth_opponent_tests.gd` 코르넬리아 목록에 `guild_matteo.tres`(덮지 않게), `verify.ps1`에 단계 아홉, UI가 9장 늘고 `closing-ch3-*` 셋이 바뀐다. R06에: 겹치는 파일 없음, RM에서 `nino4*` · `matteo4*`도 다시 잰다. **판 S-I**(나중에 사용자가 볼 것)는 `docs/HANDOFF_BOARDS.md`. 빨리 보는 길: `powershell -ExecutionPolicy Bypass -File tools\play-story-ch1.ps1 -Chapter 4`(13일차 아침, `-Base`를 더하면 `base` 문단).

### 규칙 갈래(R05c 끝 — 공용에 들었다)

**R05c(세 상대의 제 버릇)를 끝내고 공용 `stage6-content`에 넣었다(2026-12-01). 판 R5c를 기다린다 — 사용자가 직접 해 보고 답한다, 메인은 대신 고르지 않는다(결정 1962). 답 전에는 R06을 시작하지 않는다.** 계획 `docs/plans/R05c-habits.md` v2, 결정 1950~1979, 보고서 `docs/reports/R05c-habits.md`, 판 `docs/HANDOFF_BOARDS.md` "판 R5c", 미룬 것 BACKLOG R05c-1~6. 커밋: C1 `8a3b0bb` · C2 `1afb5e2` · `f2fbf4d` · `f704631` · 손잡이 `308d156`(06 · 08 큰 베기 무게 1 → 2) · 합침 `041e939` · C3(문서). 지금 수: 테스트 297(조각 넷 81 · 57 · 60 · 99) · 골든 OK 40 · storygold SAME · UI 135 — 결과 `%TEMP%\bravi-R05c\after4\`(손잡이 뒤) · `merge\`(합친 나무). **판 R5c를 물을 때**: 묶음 K 장 `%TEMP%\bravi-R05c\after3\feelK` 여섯과 보고서 2번의 견줌의 표를 띄우고(`start`), 메인이 게임을 켜(`play.ps1`) 사용자가 직접 해 본 뒤 선택 창으로 묻는다. 답은 DECISIONS "계획 R05c" 끝(1980~)과 판 · 보고서 4번에 적고 커밋 C4(R5c-2 "나"면 꾸짖는 찌르기 색을 노랑으로 — 데이터 한 칸, 골든 05 네 줄의 data_sha 다시). 그다음 R06 → R07. worktree `C:\godot\bravi-r05b`(r05c-impl) · `%TEMP%\bravi-R05c\c2`(r05c-habits)는 더 쓰지 않는다(지우는 것은 사용자에게 묻고).

## 2. 그 밖 (이 파일은 1번만 둔다 — 2026-11-30)

- 보류한 결정과 판: `docs/HANDOFF_BOARDS.md`. 고칠 거리: `docs/BACKLOG.md`.
- 다른 컴퓨터용 작업 규칙(메인은 테스트 · 게임을 직접 돌리지 않는다 등): `docs/rules/workflow.md` 끝.
- 옛 실행 확인 기록과 지난 문단: `docs/HANDOFF_HISTORY.md`.
- 커밋에 넣지 않은 것: `.codex/`와 `AGENTS.md`: 사용자의 파일이고 원래 컴퓨터에만 있다.
- 커밋에 넣지 않은 것: playtester가 남긴 실행 로그와 화면 캡처: 저장소 밖의 임시 폴더에 있다.
