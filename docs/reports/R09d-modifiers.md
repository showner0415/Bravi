# 보고서 R09d — 덧조건 둘: 밀착에서 끝내기 · 버릇 피하기 (2026-12-12)

계획 `docs/plans/R09d-modifiers.md` v2.2(라운드 1: design REVISE D1 · tech REVISE T1, 라운드 2: design APPROVE · tech REVISE T2 — 통과 조건대로 반영, 셋째 검토 없음). 가지 `R09d-modifiers`(작업 폴더 `C:\godot\bravi-r02b`, 바탕 `R09c-grim-oath` 6a6f6a4). 커밋: C0 0feb54d(v1) · 6b76754(v2) · a8bb6af(v2.1) · C1 2ceb650 · C2 5f7c143.

## 1. 한 일

- 새 `scripts/commission/close_finish_condition.gd`(`CloseFinishCondition`, `miss_penalty` 30) — 판을 끝낸 유효타의 간격이 밀착이 아니면 한 판에 한 번 깎는다(5130 · 5131).
- `ForbidCondition.Kind.HABIT`(값 3, `penalty_per` 25) · `ForbidCondition.avoidable` · `avoids_habit()`(`CommissionCondition` · `Commission`) — 버릇 반응의 예비 동작마다 깎는다. 어김 글은 최근 사건 줄만(5134 · 5135).
- `commission_select.gd`: `HELP_AVOID` · `help_text`의 넷째 인자 — 버릇 피하기 판의 막는 법 칸이 "버릇 피하기 — …"를 싣는다(5137). R07-1 거둠(5138).
- 시험 의뢰 넷(`data/trials/`): `r09d_close_mask`(피포 × 로산나 11) · `r09d_close_legs`(오타비아 × 바르톨로 01, 다리 유효타만) · `r09d_avoid_scold`(산드로 × 아고스티노 05) · `r09d_avoid_shove`(조반나 × 굴리엘모 07). 연습 목록 맨 앞 시험 줄이 아홉에서 열셋.
- 테스트: 새 `tests/close_avoid_tests.gd`(T535~T539), T490 새 줄 여덟(`ROW_COUNT` 113), T525 덧조건 9.
- 봇: `--close-finish` · `--finish-react`(`run_duel_stats.ps1 -CloseFinish` · `-FinishReact`), `verify.ps1` 걸음 아홉. 봇의 걸음 갈래에 한 줄(막기를 쥔 채로는 못 걸어 `close_finish` 마무리 중엔 막기를 풀고 걷는다).
- 덤: `commission.gd`의 `success_flags` 주석을 고쳐 BACKLOG R09c-2를 닫았다(5143).
- 문서: DECISIONS 5130~5143, `docs/rules/commissions.md`, CLAUDE.md 4장 덧조건 구절, BACKLOG R09d-1~8, PROGRESS, HANDOFF.

## 2. 확인한 것 / 못 한 것

- C1 `tests/check.ps1 -Turn r09d -Budget 450` OK(k1-0be1cec — fast 415 · stats 9 · 걷기 골든 42 · 100 same · 스모크 · 카운터 · 상대 57 · 패턴 125 · UI 156 same). C2 OK(k1-0f8172f — fast 418(A 99 · B 107 · C 121 · D 91) · stats 9 · 골든 same · UI 156 same, 연습 목록 `select` 장도 같음).
- 봇(60판씩, 모두 `-Opening 3 -Nine`, 아는 손은 `-FinishReact 0.25`):

| 걸음 | 손 | 결과 |
|---|---|---|
| `r09dmaskclose`(로산나) | 머묾(`-Route close`) | 패배 52 · 조건 종료 8 · 감점 판 7 · 평균 9.8 · 42.0초 |
| `r09dlegsclose`(바르톨로) | 머묾 | 패배 49 · 감점 판 8 · 평균 14.3 · 42.9초 |
| `r09dmaskstep` | 붙음(`--close-finish`, 중단 찌르기) | 100점 58/60(시간 초과 2) · 감점 판 0 · 평균 96.7 · 98.1초 |
| `r09dlegsstep` | 붙음(다리 베기) | 100점 60/60 · 감점 판 0 · 평균 100.0 · 74.0초 |
| `r09dmask` · `r09dlegs` | 모르는 손(교전에서 그냥 끝냄) | 감점 판 58/60 · 평균 67.7 / 60/60 · 70.0 |
| `r09dscold` | B 아고스티노 모르는 손 | 감점 판 28/60 · 감점 판당 16.25 · 100점 32 · 평균 83.8 · 연속 막힘 반응 판당 0.65 |
| `r09dshove` | B 굴리엘모 모르는 손(교전) | **감점 판 0/60 · 100점 60** |
| `r09dshoveclose` | B 굴리엘모 밀착 손 | 감점 판 29/60 · 감점 판당 44.17 · 평균 4.2(패배 많음) · 붙어 있음 반응 판당 4.13 |

- 머묾의 밀착 무방비 맞음은 판당 2.7 — 위험 R1(감점 판 > 6/60)에 걸려 사용자 답으로 붙음을 가르치는 손으로 정했다(5132).
- 손셈(T535 ⑨ INFO, REACT 0.25 · 문마다, 바르톨로 · 로산나 모든 단): 머묾 상단 0.53 · 중하단 0.69초 / 붙음 상단 -0.02 · 중하단 0.14초. 단언은 붙음 중하단 ≥ 0.10.
- 못 한 것: playtester P1~P4(창 확인)는 하지 않았다 — 판 R10에서 사용자가(BACKLOG R09d-6에 볼 것을 옮겼다).

## 3. 설계 문서와 다르게 한 것

- 계획 v2의 가르치는 손 "머묾"을 사용자 답(2026-12-12 선택창 "무너뜨린 뒤 붙어서 끝내기")으로 **붙음**으로 바꿨다. 사연 둘째 문단 · T535 ④ · ⑨의 단언도 그에 맞췄다(5132 · 5139).
- `KIND_COUNT`는 11 그대로(HABIT은 FORBID로 셈) · `ROW_COUNT` 113 · T490 이름 "마흔다섯" · T525 덧조건 9.
- 메인이 손으로 고친 것: 구현자가 잘못 끼운 줄 둘(`forbid_condition.gd`의 HABIT 갈래가 `avoidable` 안에 들어감 · `commission_select.gd` 들여쓰기 — 로드 검사가 잡음), `tests/close_avoid_tests.gd`의 `Session` 상수 선언 빠짐, T539 ① — 다리 판 `r09d_close_legs`의 조건 글이 4줄이라 단언을 "≤ 4줄"로(덧조건 판은 넷째 줄까지 — T75의 76 · R08e-5의 규칙).

## 4. 사용자가 결정해야 할 것

- 지금은 없음. 판 R10에서 물을 것(BACKLOG): R09d-1 밀착에서 끝내기의 손맛(붙는 손이 급했나 · 상단으로 끝내려다 놓쳤나) · R09d-2 A의 값과 표시(감점 30 · 늘 서 있는 조준 덧말) · R09d-3 아고스티노 버릇 피하기가 이름뿐이었나 · R09d-4 **굴리엘모 07 판이 이름뿐이었나**(모르는 손 감점 판 0/60 — 이름뿐이면 07을 빼거나 뇌의 셈을 고치는 새 계획) · R09d-5 B의 값과 글(어김 글이 최근 사건 줄에만 서는 것).

## 5. 다음 작업 제안

- R09e — 관중 앞에서(새 조건 셋째). 새 가지를 `R09d-modifiers`에서 내고 planner부터(로드맵 `docs/plans/R09-second-bundle-roadmap.md`의 R09e 줄 · 3절 C행, design · tech 둘 다 검토).
