# 인수인계 — 2026-11-30 메인 스토리 묶음(「칼집의 끈」) 진행 중 — 069b 끝, 다음은 /clear 뒤 068b 또는 070 · 규칙 갈래 R05c 진행 중(다른 세션)

이 파일은 새 세션이 읽고 이어 가기 위한 것이다. 사용자가 "계획 계속 진행해줘"라고 하면 이 파일의 "1. 바로 다음에 할 일"부터 시작한다. 이어 받은 세션은 일을 마칠 때마다 이 파일을 지금 상태로 고치거나, 더 필요 없으면 지운다.

**이 파일은 짧게 둔다**(사용자 지시 2026-11-30 — `/clear` 뒤마다 통째로 읽힌다): 1번에는 갈래마다 지금 문단 하나만 둔다. 새 문단을 적으면 그 갈래의 앞 문단은 `docs/HANDOFF_HISTORY.md`의 "1. 지난 문단" 머리로 옮긴다. 판 · 보류한 값은 `docs/HANDOFF_BOARDS.md`에 둔다. 두 파일은 이어 받을 때 읽지 않고 필요한 것만 Grep으로 찾는다.

- 브랜치: `stage6-content`(2026-11-27 `main`의 R02 커밋에서 갈랐다. 그림 생성의 작업 폴더는 `%TEMP%\bravi-style\041`(판 `board-S0`~`S4`, 재기·굽기의 감싸개 — 042가 본뜬다). 6단계의 커밋은 이 브랜치에 로컬로만 있다 — `main`에 합치기와 푸시는 사용자가 하라고 할 때만).
- 로컬에만 있는 것(저장소에 올라가지 않는다): 참고 자리 `docs/style/reference/`(손 모양 사진 `레이피어 파지.png`와 `레이피어참조.jfif`가 있다. 결정 178·179로 올리지 않는다), 생성 그림 `docs/style/generated/`(021~027의 그림 전부, 손질본 `cut/`, 넣은 그림 `in/`), 글꼴 `docs/style/generated/fonts/`(약 71MB), 옛 도구 `docs/style/generated/tools-before-028/`(물린 자리. 022~024의 옛 도구 일곱도 여기). 판정 도구는 저장소의 `docs/style/tools/`에 있다. 기준 이미지 여덟 장은 `docs/style/basis/`, 게임 애셋은 `assets/`(목록 `assets/MANIFEST.md`).

## 1. 바로 다음에 할 일

> **두 갈래 모두에게(2026-11-30 토큰 줄이기)**: `CLAUDE.md`를 123KB → 16KB로 줄였다. 3 · 4 · 5 · 6 · 7 · 8 · 11장의 세부는 `docs/rules/`(`duel.md` · `commissions.md` · `day-and-reputation.md` · `art-and-folders.md` · `workflow.md`)가 원본이다. 새 규칙 · 수치 · 이력은 그 파일에 쓰고 `CLAUDE.md`에는 요약이 달라질 때만 한 줄. **R05c 가지가 `CLAUDE.md` 3장에 더한 줄은 병합 때 `docs/rules/duel.md`의 같은 자리로 옮기고, `CLAUDE.md`의 충돌은 공용 쪽(요약)을 따른다.**

### 메인 스토리 묶음(이 작업 트리 · `stage6-content`)

**069b(바스티아노의 그림)를 끝냈다 — 그는 제 몸으로 선다. 다음 계획은 번호가 바뀌므로(069 → 068b 또는 070) `/clear` 뒤 "계획 계속 진행해줘"로 시작한다(CLAUDE.md 11장, 사용자 지시 2026-11-30). 규칙 세션의 R05b가 공용 나무에 들었으면 068b(3장)가 먼저, 아니면 070(4장)**(2026-11-30. 계획 `docs/plans/069b-bastiano-art.md` v2.1, 결정 1780~1806 · 1806a · 1806b, 보고서 `docs/reports/069b-bastiano-art.md`, 커밋 `4374775` · `bc7f30e` · `8ed7d00`(멈춤의 문서) · `a388de6`(A1b · A1c 프롬프트) · C2 `e31e128` · 문서). 팔 시트는 A1a가 폭력 거름에 두 번 막힌 뒤 포즈 말을 누그러뜨린 A1b가 첫 번에 통과했다(쓴 장 3 / 몫 5, 다시 그리기 0 — 다음 상대의 팔 시트는 A1b의 말로). 애셋 `assets/art/opponents/bastiano/` 스물한 장, `data/opponents/bastiano_art.tres`, `opponent_10.tres`의 art 한 줄, T256, `ART_PENDING` 빔, 골든 37~40행의 `data_sha`만. 지금 수: 테스트 **282/282**(조각 넷 79 · 58 · 57 · 88 — 조각 목록은 `run_tests.gd`의 차례를 넷으로 나눈 것) · 스모크 OK · UI SAME 117 · storygold SAME · 골든 `OK 40 skipped 0`. **규칙 세션(bravi-e6)과**: R05b(`r05b-habits`)의 ff 합침을 이 계획의 문서 커밋 뒤로 미뤄 달라고 했다 — 문서 커밋 뒤 알렸다. 합칠 때 겹치는 파일은 `tests/golden/event_digest.txt`(069b는 37~40행)와 문서들이다. **나중에 사용자가 볼 판 S-G**(3번이 아니라 여기 — 계획의 "나중에 사용자가 볼 판" 절이 본문): S-G-1 인물(망토 · 오디빛 · 응시, 바르톨로와 갈리는가) · S-G-2 망토의 쪽과 니노 · S-G-3 망토가 몸통 부위(BACKLOG 069b-3) · S-G-4 빌린 손의 예비가 그의 몸에서 주인의 것으로 읽히는가(고친 포즈 0) · **S-G-5 쪽빛 예비와 무대(묻힘 광장 0.029 · 뒷골목 0.040 · 법정 0.006 — 셋 다 0.10 아래, BACKLOG 069b-4)** · S-G-6 바랜 오디빛(069b-2) · S-G-7 응시 · S-G-8 키 548.4(둘째) · S-G-9 의뢰의 모자 · 그리고 겨누기 팔의 긴 소매(069b-5). 판 그림은 작업 폴더 `%TEMP%\bravi-style\069b\board-S3.png` · `board-S4-*.png`. 069의 S-F-4(빌린 몸)는 닫혔다. 빨리 보는 길: 처음 화면 → 연습 → 상대 둘째 쪽 "바스티아노 · 빌린 손".

### 규칙 갈래(다른 세션 · R05c는 `r05c-impl` · `r05c-data`)

**R05c(아고스티노 · 베아트리체 · 코르넬리아의 제 버릇) 실행 중 — 컨텍스트 200k로 C2 직전에 끊었다(2026-11-30). 다음은 결정 1960의 손잡이 한 번부터.** 계획 `docs/plans/R05c-habits.md` v2(가지 `r05c-habits` 020de57 — 검토 2회: 1회차 디자인 REVISE D1 · 기술 REVISE T1 · T2 → v2, 2회차 둘 다 APPROVE. 사용자 답 U1 가 · U2 가). 결정 1950~1970 · T352~T356. 커밋된 갈래: **C1** `r05c-impl` 8a3b0bb(worktree `C:\godot\bravi-r05b` — 옛 규칙 사본 · 묶음 K · T352~T354, **V1 통과**: 봇 판 · 골든 · 타격감 · UI 117 해시 모두 V0와 같음, 테스트 290) → **C2 후보** `r05c-data` 1afb5e2 · f2fbf4d · f704631(worktree `%TEMP%\bravi-R05c\c2` — 세 상대 데이터 · 사연 열하나 · 데이터에 기대는 테스트 · T349 고쳐 씀 · T355 · T356 · 골든 05 · 06 · 08 열둘). 세 버릇: 아고스티노 꾸짖는 찌르기(연속 막힘 3 · reset_on_touched 참 → 가운데 중단 올려 막기, 주황) · 베아트리체 챙 베기(소매 스침 2 → **왼 상단 두 번**) · 코르넬리아 검사필 빗금(몸통 스침 3 → **왼 하단 → 가운데 상단**). 두 칸은 V2에서 바꿨다 — 오른 상단 칸에 귀띔이 있으면 귀띔 상자가 그 칸의 패리 띠를 덮어 T124 ③이 떨어진다(글 길이로 못 피함). 빗금의 오른 하단 → 왼 상단은 변주 p_e의 부분열. 계획 2.3과 결정 1953의 칸 서술은 C3에서 고친다. 큰 베기는 세 상대 가방의 인덱스 3 · 무게 1. **V2 재실행**(결과 `%TEMP%\bravi-R05c\after3\`): 테스트 292 통과 · 골든 OK 40 · K 여섯 PASS · UI 14장만 다름(작업 0 ⑥의 목록 안) · G1~G3과 다른 상대 줄 V0와 같음 · 1장 `sheath*` 띠 안(51.6 → 52.8초, 채운 판 60). **걸린 것 — 지킴 ④(시간 초과가 V0보다 늘지 않는다)**: 베아트리체 `market` 0 → 1 · `marketbite` 1 → 8(85.8 → 100.9초) · `markettiers` 5단 0 → 3 · 6단 0 → 2, 코르넬리아 `hearingblind` 0 → 3(75 → 90초) · `swarmblind` 0 → 3(65 → 93초)(`hearingtiers` 3 · 6단 58 → 71초). **다음 할 일**: ① 결정 1960 — 판이 길어진 06 · 08의 큰 베기 무게 1 → 2(가방 +1 — sixth · eighth의 `BAG_SIZES` · T355 ②의 무게 기대를 함께), 06 · 08의 W1과 테스트 · 골든(data_sha) 다시. 그래도 밖이면 고치지 않고 판 R5c-4에 ② V2 통과면 C2를 `r05c-habits`로 모은다(r05c-habits ← r05c-impl ← r05c-data — 셋은 한 줄로 이어져 있다) ③ C3 문서(작업 7 — 문서 자리는 678baa8의 새 꼴: 이 문단 · `docs/PROGRESS.md` 끝 · `docs/HANDOFF_BOARDS.md`에 판 R5c, 계획이 CLAUDE.md 3장에 더하라던 버릇 · 올려 막기 줄은 `docs/rules/duel.md`의 "상대 AI" · "공방 규칙" 절에, 4장의 `dialogue` 줄은 `docs/rules/commissions.md`에 — CLAUDE.md에는 요약이 달라질 때만 한 줄) ④ 판 R5c(묶음 K의 장 `%TEMP%\bravi-R05c\after3\feelK`을 띄우고 사용자가 직접) ⑤ 합침 — 공용은 edc3325 · acc30fd · 563238e 뒤로 나아갔다. V0 바탕은 `%TEMP%\bravi-R05c\before\`, V1은 `after1\`. `C:\godot\bravi-r05b`에 R05b 중간본 stash 하나(지워도 된다). 차례표 이름 `r05c-habits`.

## 2. 그 밖 (이 파일은 1번만 둔다 — 2026-11-30)

- 보류한 결정과 판: `docs/HANDOFF_BOARDS.md`. 고칠 거리: `docs/BACKLOG.md`.
- 다른 컴퓨터용 작업 규칙(메인은 테스트 · 게임을 직접 돌리지 않는다 등): `docs/rules/workflow.md` 끝.
- 옛 실행 확인 기록과 지난 문단: `docs/HANDOFF_HISTORY.md`.
- 커밋에 넣지 않은 것: `.codex/`와 `AGENTS.md`: 사용자의 파일이고 원래 컴퓨터에만 있다.
- 커밋에 넣지 않은 것: playtester가 남긴 실행 로그와 화면 캡처: 저장소 밖의 임시 폴더에 있다.
