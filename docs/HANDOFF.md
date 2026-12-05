# 인수인계 — 2026-12-05 메인 스토리 묶음 — 사용자 방향 바뀜(엔딩 300~500일 · 막 셋 · 모든 인물 입체), 새 로드맵 091 승인 — 다음은 /clear 뒤 092(긴 틀) · 규칙 갈래 R05c 끝(공용에 듦, 판 R5c를 기다림)

이 파일은 새 세션이 읽고 이어 가기 위한 것이다. 사용자가 "계획 계속 진행해줘"라고 하면 이 파일의 "1. 바로 다음에 할 일"부터 시작한다. 이어 받은 세션은 일을 마칠 때마다 이 파일을 지금 상태로 고치거나, 더 필요 없으면 지운다.

**이 파일은 짧게 둔다**(사용자 지시 2026-11-30 — `/clear` 뒤마다 통째로 읽힌다): 1번에는 갈래마다 지금 문단 하나만 둔다. 새 문단을 적으면 그 갈래의 앞 문단은 `docs/HANDOFF_HISTORY.md`의 "1. 지난 문단" 머리로 옮긴다. 판 · 보류한 값은 `docs/HANDOFF_BOARDS.md`에 둔다. 두 파일은 이어 받을 때 읽지 않고 필요한 것만 Grep으로 찾는다.

- 브랜치: `stage6-content`(2026-11-27 `main`의 R02 커밋에서 갈랐다. 그림 생성의 작업 폴더는 `%TEMP%\bravi-style\041`(판 `board-S0`~`S4`, 재기·굽기의 감싸개 — 042가 본뜬다). 6단계의 커밋은 이 브랜치에 로컬로만 있다 — `main`에 합치기와 푸시는 사용자가 하라고 할 때만).
- 로컬에만 있는 것(저장소에 올라가지 않는다): 참고 자리 `docs/style/reference/`(손 모양 사진 `레이피어 파지.png`와 `레이피어참조.jfif`가 있다. 결정 178·179로 올리지 않는다), 생성 그림 `docs/style/generated/`(021~027의 그림 전부, 손질본 `cut/`, 넣은 그림 `in/`), 글꼴 `docs/style/generated/fonts/`(약 71MB), 옛 도구 `docs/style/generated/tools-before-028/`(물린 자리. 022~024의 옛 도구 일곱도 여기). 판정 도구는 저장소의 `docs/style/tools/`에 있다. 기준 이미지 여덟 장은 `docs/style/basis/`, 게임 애셋은 `assets/`(목록 `assets/MANIFEST.md`).

## 1. 바로 다음에 할 일

> **두 갈래 모두에게(2026-11-30 토큰 줄이기)**: `CLAUDE.md`를 123KB → 16KB로 줄였다. 3 · 4 · 5 · 6 · 7 · 8 · 11장의 세부는 `docs/rules/`(`duel.md` · `commissions.md` · `day-and-reputation.md` · `art-and-folders.md` · `workflow.md`)가 원본이다. 새 규칙 · 수치 · 이력은 그 파일에 쓰고 `CLAUDE.md`에는 요약이 달라질 때만 한 줄. **R05c 가지가 `CLAUDE.md` 3장에 더한 줄은 병합 때 `docs/rules/duel.md`의 같은 자리로 옮기고, `CLAUDE.md`의 충돌은 공용 쪽(요약)을 따른다.**

### 메인 스토리 묶음(이 작업 트리 · `stage6-content`)

**2026-12-05 사용자 방향이 바뀌었다 — 엔딩 300~500일 · 메인은 막 셋(「칼집의 끈」 5장 = 1막, 2 · 3막은 사용자가 고른 「칼 없는 법」 — 순회 판관 이레네 · 젊은 귀족 루도비코) · 이름 있는 모든 인물을 입체적으로**(기준 글 `docs/story/expansion-2026-12-05.md` — 입체의 네 기준, 결정 2156~2160). 새 로드맵 **091**(`docs/plans/091-long-run-roadmap.md` v3, 두 검토 2회차 APPROVE, 결정 2161~2181 — 30KB 넘음, Grep으로)이 074를 잇는다(074의 틀 · 남은 계획은 091이 고친 것 빼고 산다 — 2180). 띠 (나): 늘 해냄 엔딩 380~420 · 반반 470 안, 장은 모두 17 안팎. **다음은 /clear 뒤 092(긴 틀 — 091 "계획의 차례" 표의 092 줄: 날 목록 ~520 · `loop_from` · 막 표시 `story.act.<n>` · 장 끝 표시 `story.end.<장>.<끝>`(1막 장에도 — 2181, 골든 여섯을 다시 쓰고 98일차까지는 flags 칸의 그 두 접두만 다름을 기계로 견줌, 어긋나면 들이지 않고 멈춤) · 상한 4096 · `-Long` · `bandact` · 500일 골든 · `TaleLine.build` 시간 · 되돌이 단언 셋 · T192 `_flag_sets`). 092의 계획부터(planner), 두 검토.** 그 뒤 093(인물 노트 `docs/story/characters.md` · 평면 자리 감사) → 094(되풀이 입체화 시범 · 첫 재미 판 S-L-1 — 저장 25 · 36 · 40 · 55, 디자인 제안 둘은 091 2179 "094에 넘길 것") → 078b(로산나의 그림 — v1 승인 그대로, 결정 2134~2155 자리) → 079 …. 078b · 078 이전의 남은 것(판 S-K-3 · S-M · S-L 손맛 판은 아직 사용자의 답을 기다림, tests 314 · UI 149 · 이벤트 골든 44, 메모리 · 차례표 · verifier 지시의 주의, worktree 정리)은 `docs/HANDOFF_HISTORY.md` 1번 머리의 "078 끝" 문단에 그대로 있다 — 092 전에 Grep으로 필요한 줄만. 092는 규칙 갈래와 골든 · `day_state.gd` 한 줄 · 규칙 파일 두 줄이 겹치니 시작 전에 아래 알림을 고쳐 적는다(091 "규칙 갈래에 알릴 파일").

> **규칙 갈래에게 — 2026-12-05: 078b는 091의 차례(092 → 093 → 094 뒤)로 미뤘다. 먼저 올 092는 `scripts/economy/day_state.gd` `FLAG_READ_LIMIT` 한 줄 · `docs/rules/day-and-reputation.md` 날 목록 줄 · `docs/rules/commissions.md` 이야기 손님 절 한 줄 · 골든 여섯(100일 셋 · `OLD14` 42일 셋 — 규칙 갈래의 골든 변경이 들어온 뒤에 다시 쓴다)을 건드린다(091 "규칙 갈래에 알릴 파일" — 092가 시작할 때 이 줄을 고쳐 적는다).** 아래는 078b가 미뤄지기 전의 알림 그대로다. **계획 078b(로산나의 그림)가 건드릴 파일(2026-12-02 — 계획 `docs/plans/078b-rosanna-art.md` "규칙 갈래에 알릴 파일" · 078의 알림은 `docs/HANDOFF_HISTORY.md` 1번 머리)**: 새 `data/opponents/rosanna_art.tres` · `assets/art/opponents/rosanna/`(스물한 장) · `docs/style/basis/rosanna-*.png` · `docs/style/tools/cutparts-rosanna.psd1` · `cutarms-rosanna.psd1` · `docs/style/prompts/078b-*.txt`. 고침: `data/opponents/opponent_11.tres`(7행 `art` 경로 한 줄 — 걸리면 포즈 표시 값), `tests/eleventh_opponent_tests.gd`(T415 · T413 ⑦), `tests/stage6_tests.gd`(`ART_PENDING := []`), `tests/golden/event_digest.txt`(**41~44행의 넷째 칸 `data_sha`만** — R05c가 고친 17~24 · 29~32행과 떨어진다), 화풍 문서(STYLE_BIBLE · STYLE_SPEC · GENERATION · MANIFEST · README 둘 — 덧붙임). **게임 코드(`scripts/`) · 찍기 도구 · 다른 상대 파일 0줄.** 로산나가 T166 · T256의 사람 키 순위에 새로 든다(키 521~535) — 사람의 키를 바꾸는 계획은 그녀를 센다. 같은 줄을 고치면 먼저 든 쪽 뒤에 붙인다. 결정 2134~2155 · T415.

### 규칙 갈래(R05c 끝 — 공용에 들었다)

**R05c(세 상대의 제 버릇)를 끝내고 공용 `stage6-content`에 넣었다(2026-12-01). 판 R5c를 기다린다 — 사용자가 직접 해 보고 답한다, 메인은 대신 고르지 않는다(결정 1962). 답 전에는 R06을 시작하지 않는다.** 계획 `docs/plans/R05c-habits.md` v2, 결정 1950~1979, 보고서 `docs/reports/R05c-habits.md`, 판 `docs/HANDOFF_BOARDS.md` "판 R5c", 미룬 것 BACKLOG R05c-1~6. 커밋: C1 `8a3b0bb` · C2 `1afb5e2` · `f2fbf4d` · `f704631` · 손잡이 `308d156`(06 · 08 큰 베기 무게 1 → 2) · 합침 `041e939` · C3(문서). 지금 수: 테스트 297(조각 넷 81 · 57 · 60 · 99) · 골든 OK 40 · storygold SAME · UI 135 — 결과 `%TEMP%\bravi-R05c\after4\`(손잡이 뒤) · `merge\`(합친 나무). **판 R5c를 물을 때**: 묶음 K 장 `%TEMP%\bravi-R05c\after3\feelK` 여섯과 보고서 2번의 견줌의 표를 띄우고(`start`), 메인이 게임을 켜(`play.ps1`) 사용자가 직접 해 본 뒤 선택 창으로 묻는다. 답은 DECISIONS "계획 R05c" 끝(1980~)과 판 · 보고서 4번에 적고 커밋 C4(R5c-2 "나"면 꾸짖는 찌르기 색을 노랑으로 — 데이터 한 칸, 골든 05 네 줄의 data_sha 다시). 그다음 R06 → R07. worktree `C:\godot\bravi-r05b`(r05c-impl) · `%TEMP%\bravi-R05c\c2`(r05c-habits)는 더 쓰지 않는다(지우는 것은 사용자에게 묻고).

## 2. 그 밖 (이 파일은 1번만 둔다 — 2026-11-30)

- 보류한 결정과 판: `docs/HANDOFF_BOARDS.md`. 고칠 거리: `docs/BACKLOG.md`.
- 다른 컴퓨터용 작업 규칙(메인은 테스트 · 게임을 직접 돌리지 않는다 등): `docs/rules/workflow.md` 끝.
- 옛 실행 확인 기록과 지난 문단: `docs/HANDOFF_HISTORY.md`.
- 커밋에 넣지 않은 것: `.codex/`와 `AGENTS.md`: 사용자의 파일이고 원래 컴퓨터에만 있다.
- 커밋에 넣지 않은 것: playtester가 남긴 실행 로그와 화면 캡처: 저장소 밖의 임시 폴더에 있다.
