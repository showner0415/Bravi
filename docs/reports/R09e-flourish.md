# 보고서 R09e — 본 조건: 관중 앞에서 (2026-12-12)

계획 `docs/plans/R09e-flourish.md` v1.1(라운드 1: design REVISE D1 · tech APPROVE, 라운드 2: design APPROVE · tech 이전 승인 유지). 가지 `R09e-flourish`(바탕 `R09d-modifiers` 787de23), 작업 폴더 `C:\godot\bravi-r02b`. 공용에 안 듦 · push 안 함. 결정 5144~5154, 테스트 T540~T543.

## 1. 한 일

- 새 `scripts/commission/flourish_condition.gd`(`FlourishCondition` — 본 조건, 칸 `claps_needed` 3 · `per_kind` 2 · `short_penalty` 25): 박수를 세 번 받은 뒤 유효타로 끝낸다. 박수의 재주는 받아넘김 · 큰 칼질 뒤 머리 스침 · 런지(사용자 답 R9e-1 가), 같은 재주는 두 번까지. 박수 3 · 2 · 1 · 0이 100 · 75 · 50 · 25. 맞받은 찌름의 머리 스침은 세지 않는다(v1.1). 기록의 기존 키만 읽는다 — `scripts/duel/*` · `commission.gd` · `commission_select.gd` 0줄.
- 시험 의뢰 둘(`data/trials/`): `r09e_crowd_ball`(무용 교사 오르솔라 × 베아트리체 06) · `r09e_crowd_guild`(견직 길드 도제 루치아 × 마르치아 13). 연습 화면의 시험 줄이 열다섯(1~3쪽).
- 테스트: 새 `tests/flourish_tests.gd`(T540 셈 · T541 데이터 규칙 · T542 머리 스침 여유 · T543 결투 화면), T490 새 줄 여섯(`ROW_COUNT` 119 · `KIND_COUNT` 12 · 이름 "마흔일곱"), `run_tests.gd` · `impact.psd1` 등록.
- 봇: `tests/duel_stats.gd`(`--lunge=mid|high` · `--provoke=bighead` · `flourish,` 줄), `run_duel_stats.ps1 -Lunge`, `verify.ps1` 걸음 여덟(`r09eball*` · `r09eguild*`).
- 문서: `docs/rules/commissions.md`(조건 타입 절 `FLOURISH`), `CLAUDE.md` 4장 한 구절 · 9장 진행 중 ②, `docs/DECISIONS.md` 5144~5154, `docs/BACKLOG.md` R09e-1~7, `docs/PROGRESS.md`, `docs/HANDOFF.md`.
- 커밋: 계획 `130d8d8` · C1 `0fb6fa1` · C2 `e4c72df` · C3(이 문서).

## 2. 확인한 것 / 못 한 것

**확인한 것**(`tests\check.ps1 -Turn r09e -Budget 450`, 트리 k1-fdca5e2 — C1 · C2를 합친 트리): `CHECK: OK` — fast 422 · stats 9 ALL PASS, 스모크 OK, 걷기 골든(42 · 100) same, 통계 층 바탕과 같음(새 인자를 안 준 줄 그대로), 상대 찍기 57 · 패턴 125 same, **UI 156 same**(계획은 `select` 한 장이 다를 수 있다고 했으나 같았다).

- T540 ⑦ 조건 글 높이 57(한도 74 — "큰 칼질 뒤 머리"로 바꾼 글도 셋째 줄 안).
- T542 머리 스침 여유: 베아트리체 1~6단 · 마르치아 1~5단 모두 0.25초(W 0.40 · 열림 0.90).
- T541 ⑤ 의뢰 트리의 관중 앞에서 판 0.

**봇 여덟 걸음**(60판씩, `-Opening 3 -Nine`):

| 걸음 | 손 | 100점 | 부분 | 0점 | 평균 판 | 박수를 채운 판 · 시각 | 판당 박수(받 · 머 · 런) |
|---|---|---|---|---|---|---|---|
| `r09eball` | 모르는 손 | 0 | 60 | 0 | 62.8초 | 0 | 0 · 0 · 0 |
| `r09eballwise` | 받아넘김 + 런지 | 59 | 0 | 1 | **29.6초** | 60 · 23.5초 | 2.00 · 0 · 1.00 |
| `r09eballhead` | 머리 + 런지 | 59 | 0 | 1 | 63.9초 | 60 · 35.5초 | 0 · 2.00 · 1.00 |
| `r09eballparry` | 받아넘김만 | 0 | 54 | 6 | 29.2초 | 0 | 2.00 · 0 · 0(되풀이 6.05) |
| `r09eguild` | 모르는 손 | 0 | 59 | 1 | 84.5초 | 0 | 0 · 0 · 0 |
| `r09eguildwise` | 받아넘김 + 런지 | 47 | 0 | 13 | **29.9초** | 58 · 23.1초 | 2.00 · 0 · 0.97 |
| `r09eguildhead` | 머리 + 런지 | 58 | 0 | 2 | 87.7초 | 60 · 50.4초 | 0 · 2.00 · 1.00 |
| `r09eguildparry` | 받아넘김만 | 0 | 41 | 19 | 31.9초 | 0 | 2.00 · 0 · 0(되풀이 7.33) |

5150의 기대와 견줌: 모르는 손 100점 0/60(≤ 6 — 맞음, 모두 25점), `*wise` 100점 59 · 47(≥ 30 — 맞음), `*parry` 100점 0(맞음 — 75점), `*head` 59 · 58(마르치아에게도 머리 스침이 선다 — 위험 R2의 걱정보다 좋다). **`*wise`의 평균 판 길이 29.6 · 29.9초는 30초 바닥에 0.1~0.4초 모자란다(위험 R1)** — 사용자에게 물었고 답은 "그대로 두고 판 R10에서 직접 본다"(결정 5153). `r09eguildwise`의 0점 13은 패배다(받아넘기려다 맞음 — 마르치아의 패턴).

**확인 못 한 것**: 창 확인(playtester P1~P3 · 판정 넷)은 하지 않았다 — 다음이 사용자가 직접 하는 판 R10이라 거기로 넘겼다(BACKLOG R09e-5). 손맛 · 값은 판 R10.

## 3. 계획과 다르게 한 것

- `describe` 글의 "머리 스침"을 "큰 칼질 뒤 머리"로(v1.1 덧붙임 — 높이 57로 한도 안). `CLAP_NAMES`(결과 줄 · 상대 위 글)는 "머리 스침" 그대로.
- 루치아 판 둘째 문단 "뛰어드는 찌르기" → "뛰어들어 찌르는 칼"(말 규칙 낱말 "뛰어들"을 맞추려고 — 구현자).
- 구현자가 `duel_stats.gd`의 `--lunge` 갈래를 한 칸 더 들여써 로드 검사에서 걸렸다 — 메인이 고쳤다.
- C1 뒤의 확인은 "큰 칼질 뒤 머리"로 바꾸기 전 트리(k1-43ac25c)에서 OK였고, 바꾼 뒤는 C2와 합친 트리에서 다시 쟀다(C1 커밋의 트리만 따로 재지는 않았다 — C2는 시험 도구만).
- playtester를 부르지 않았다(위).
- 평균 판 길이 R1: 계획의 선택지(박수 2번 / 같은 재주 3번 / 그대로)는 "아는 손이 못 채움"의 것이라, 짧은 쪽에 맞는 선택지(그대로 / 박수 4번 / 같은 재주 1번)로 바꿔 물었다.

## 4. 사용자가 결정해야 할 것

- **판 R10**(사용자가 직접): 연습 화면 3쪽의 시험 의뢰 다섯(R09d 셋 · R09e 둘)과 2쪽 끝의 R09d 하나를 해 보고 BACKLOG `[판 R10의 물음]`(R09a-1 · 2, R09b-1, R09c-1, R09d-1~5, R09e-1~4 · 7)에 답한다 — 물음은 선택창으로 드린다.

## 5. 다음

판 R10 → 그 답으로 R09f · R09g(기존 판 열 안팎을 새 종류로 바꾸기 — 관중 앞에서 후보는 `chains/town_gown_3` · `relic_3` · `dojo_2`) → R09h(점검).

## 스토리 갈래에 알릴 파일

- 두 갈래가 함께 고치는 것: `tests/score_script_tests.gd`(이 나무 `ROW_COUNT` 119 · `KIND_COUNT` 12 · 이름 "마흔일곱" — 합칠 때 두 갈래의 줄 수를 더한다), `tests/run_tests.gd`(`close_avoid_tests.gd` 뒤 한 줄), `tests/impact.psd1`(`TestChunks` · `trials` 규칙).
- 이 갈래만: 새 `scripts/commission/flourish_condition.gd` · `tests/flourish_tests.gd`, `tests/verify.ps1` · `duel_stats.gd` · `run_duel_stats.ps1`(안 주면 줄 그대로).
- 새 `data/trials/r09e_*.tres` 둘 — 연습 목록의 시험 줄이 열다섯(1~3쪽이 모두 시험), 진짜 의뢰의 `CommissionPick` 번호가 둘 더 밀린다.
- 새 판이 관중 앞에서를 쓸 때: 본 조건에만 · 덧조건 없음 · 상대는 방심이 있고 모든 단에 큰 공격(5147), 사연 말 규칙(5148). R09g가 `chains/town_gown_3` · `relic_3` · `dojo_2`를 갈음할 후보다 — 스토리가 그 파일을 고치려면 먼저 알릴 것.
