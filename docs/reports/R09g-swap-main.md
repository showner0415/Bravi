# 보고서 R09g — 바꾸기 ㄴ: 기존 의뢰의 본 조건을 새 종류로 (2026-12-13)

계획 `docs/plans/R09g-swap-main.md` v1.1(검토 — design APPROVE, tech 1회차 REVISE T1 → 메인이 계획 절을 고쳐 v1.1(결정 7110) → 2회차 APPROVE). 가지 `R09g-swap-main`(바탕 478fe90), push 안 함. 결정 5187~5197.

## 1. 한 일

- **계획 v1.1**(`9b3b880`): tech T1 — T175 부분 줄의 타격 차례(끝 부위 유효타 뒤의 이벤트는 `ProvokeCondition.walk()`가 걷지 않는다)를 계획 절에서 고쳤다. design의 권고(U1의 추천을 "다"로)는 U1이 안 열려 쓰이지 않았다.
- **C1 틀**(`4698f7b`, 데이터 0줄): 새 `tests/swap_main_tests.gd`(T548 데이터 · T549 결투 화면 — `tests/run_tests.gd` · `tests/impact.psd1`), `tests/stage6_tests.gd` `_w2_key`(끌어내기의 `finish_part ≥ 0`이면 부위 조각에), T526 ① · T542 고침, 봇 걸음 `r09g*` 아홉(`tests/verify.ps1`).
- **C2 관중 앞에서 셋**(`bd4759c`): `data/commissions/chains/town_gown_3.tres` · `relic_3.tres` · `dojo_2.tres` — 본 조건을 `FlourishCondition`으로, 사연 둘째 문단 · 한마디. T490 줄(`tests/score_script_tests.gd`). `verify.ps1` 걸음 이름 표 한 줄 고침(3번 ①).
- **C3 끌어내기**(`941f5ab`): `data/commissions/variants/customs_boots.tres` — 본 조건을 `ProvokeCondition`으로(N 3 · 끝 부위 다리 · 25 · 30 · 발동 조건 글), 사연 둘째 문단 · 한마디. `tests/sequel2_tests.gd` T173~T175, T490 `ROW_COUNT` 130 → 136.
- **C4 발동 조건 글 다섯**(`a29e8e9`, BACKLOG R09e2-3 닫음): `variants/bet_head.tres` · `bet_head_pre_hand.tres` · `data/trials/r08d_baker_shove.tres` · `r08d_hive_raise.tres` · `r08d_rival_dive.tres`의 `trigger_note`, 07 판 셋의 둘째 문단("일부러 붙어서"). T545 ② ⑤ 고침.
- **C5**: `docs/DECISIONS.md`(5187~5197) · `docs/rules/commissions.md`(`PROVOKE` · `FLOURISH` 단락) · `docs/BACKLOG.md`(R09e2-3 닫음 · R09g-1~6) · `docs/PROGRESS.md` · `docs/HANDOFF.md`(앞 문단은 `docs/HANDOFF_HISTORY.md` 머리로) · `CLAUDE.md` 9장 · 이 보고서. `docs/story/characters.md` 0줄(인용 글을 지켰다).

바꾼 판은 **넷**(계획대로, 되돌린 판 0 — R09f의 여섯과 합쳐 열 판):

| 판 | 상대 · 날 | 옛 조건 | 새 조건 | 값 |
|---|---|---|---|---|
| `chains/town_gown_3` | 12 페루초 4단 · 49일차 | 다리 유효타 | 관중 앞에서 | 클래스 기본값(박수 3 · 한 번까지 · -25) |
| `chains/relic_3` | 11 로산나 5단 · 73일차 | 몸통 유효타 | 관중 앞에서 | 클래스 기본값 |
| `chains/dojo_2` | 06 베아트리체 6단 · 21일차 | 다리 유효타 | 관중 앞에서 | 클래스 기본값 |
| `variants/customs_boots` | 03 로렌초 4단 · 11일차 | 다리 유효타 | 끌어내기 | N 3 · 끝 부위 다리 · 모자람 25 · 다른 곳 유효타 30 · "상대를 어디든 3번 스치면" |

덧조건 없음, 무대 · 상대 · 자세 칸 그대로, 사연은 둘째 문단만(276 · 277 · 270자 — `town_gown_3` · `relic_3` · `dojo_2`).

발동 조건 글 다섯(C4):

| 판 | `trigger_note` | 사연 |
|---|---|---|
| `bet_head` · `bet_head_pre_hand` · `r08d_baker_shove` | "붙은 채 상대가 2번 치면" | 둘째 문단 "일부러 붙어서" — 225 · 225 · 197자 |
| `r08d_hive_raise` | "상대 다리를 2번 스치면" | 그대로 |
| `r08d_rival_dive` | "물러서서 1번 헛치게 하면" | 그대로 |

짧은 꼴은 쓰지 않았다(T545 ③ 조건 글 높이 여덟 판 모두 57 ≤ 57.5). T545 ② 찬 판 여덟 · 빈 판 0.

## 2. 확인한 것 / 못 한 것

- `tests/check.ps1 -Turn r09g`: C1 OK(k1-4b27873 — UI 156 same), C2 OK(k1-fb1b013 — fast · 골든 42 · 100 same · UI 156 same), C3 OK(k1-7e250d4 — fast 357 · 골든 same · UI same), C4 OK(k1-1227b03 — fast 357 · 골든 same · UI 10).
- 계획 끝의 `check.ps1 -Full -Long` OK(2026-12-13, 트리 2c111c4 · k1-1227b03 — fast 428 · stats 9 · smoke · counter 23 · 골든 42 · 100 · 500 · 걷기 3000 · 상대 57 · 패턴 125 · UI 156, fail 0). C4의 의뢰 선택 화면 장 일곱은 견줄 바탕이 없어(n/a) 눈 판정을 못 했다 — 카드 글 높이는 T545 ③ · T548 ⑤가 지킨다.
- **1절의 셈**(T548 ⑥ INFO — 단언 없음):

| 셈 | 규칙 | R09f 끝 | R09g 끝 |
|---|---|---|---|
| 덧조건 없는 부위 · 유효타만 **파일** | 의뢰 트리에서 본 조건이 `TargetPartCondition` 하나 · `graze_penalty ≤ 0` · `modifiers` 빔(T546 ⑥과 같은 규칙) | 36(T546 ⑦) | **32**(-4 — 바꾼 판 넷) |
| **같은 판** | 그 파일의 줄기를 `_s1_` · `_pre_`가 처음 나오는 자리 앞까지 자른 이름의 집합 크기(사본을 한 판으로) | — | **24** |
| **한 번뿐인 판** | 그 가운데 `ChainTests.ONE_OFFS` · `GATED_ONE_OFFS`에 든 줄기 | 0 | **0** |
| 의뢰 트리의 관중 앞에서 · 끌어내기(파일) | 본 조건의 클래스 | 0 · 4 | **3 · 5** |

  "—"는 R09f가 재지 않은 칸이다(같은 판 수는 T548 ⑥이 처음 센다).
- 봇(60판씩, `-Bots` — 띠는 결정 5194):

| 판 | 걸음(손) | 100점 | 평균 판 길이 | 패배 | 띠 · 기대 |
|---|---|---|---|---|---|
| `town_gown_3` | `r09gtownall`(세 재주 손 — 띠) | 48 | 52.7초 | 12 | 띠 안(≥ 30 · 30~180초) |
| `town_gown_3` | `r09gtown`(모르는 손) | 0(모두 25점) | 74.0초 | — | INFO — 기대 0 맞음 |
| `relic_3` | `r09grelicall`(세 재주 손 — 띠) | 58 | 44.3초 | 2 | 띠 안 |
| `relic_3` | `r09grelic`(모르는 손) | 0(모두 25점) | 79.4초 | — | INFO — 기대 0 맞음 |
| `dojo_2` | `r09gdojoall`(세 재주 손 — 띠) | 55 | 44.8초 | 5 | 띠 안 |
| `dojo_2` | `r09gdojo`(모르는 손) | 0(모두 25점) | 66.3초 | — | INFO — 기대 0 맞음 |
| `customs_boots` | `r09gboot`(모르는 손 — 띠) | 0(부분 59 · 평균 충족도 47.1) | — | — | 띠 안(≤ 20), 반응 판당 1.00 |
| `customs_boots` | `r09gbootwise`(아는 손 — 띠) | 48 | 83.5초 | 11(시간 초과 1) | 띠 안(≥ 36 · ≤ 120초), 반응 판당 2.85 |
| `customs_boots` | `r09gbootflee`(물러서기만 손) | **33** | 106.4초 | 15(시간 초과 12) | **기대 ≤ 20 밖**(INFO — 그대로 둠) |
| `customs_boots` | `boot` · `bootwrong`(옛 걸음) | — | 39.2초 · 36.4초 | 1 · 26 | `stat,` 줄이 C1의 바탕 재기와 글자까지 같음(조건 종료 59 · 34 — 5064 흐름 불변) |

  "—"는 받은 수에 없는 칸이다(걸음 로그에 있다). 모두 띠 안이라 N 3 그대로, 자세 칸을 안 옮겼고 U1은 열리지 않았다.
- **못 한 것**: ① 게임 창(playtester) — 관중 앞에서 진짜 판과 `customs_boots`의 카운터 카드 · 결투 화면은 T549(사본)와 UI 찍기(`counter-customs-boots` 한 장 — 바탕과 같음)로만 봤다. ② 손맛은 판 R11(사용자). ③ 계획 끝의 `-Full -Long`은 이 보고서를 쓸 때 돌리는 중이다.

## 3. 계획과 다르게 한 것

- ① C1에서 `tests/verify.ps1`의 걸음 이름 표(128행)에 `r09g*` 아홉이 빠져 봇이 "unknown step"으로 실패 — C2 커밋에 한 줄 고쳤다.
- ② `tests/impact.psd1`은 계획에 없던 조각 묶음 C에도 새 테스트를 넣었다.
- ③ T490 새 여섯 줄은 반복문 한 번으로 넣었다.
- ④ 계획의 UI 장 이름 `counter-cornelia`는 없는 장 — `counter-customs-boots`만 찍었다(BACKLOG R09g-4).
- ⑤ C2 check 전에 바탕 봇 재기가 메모리 부족으로 한 번 꺼져 다시 돌렸다(C2 구현 뒤 — `customs_boots`는 C2가 건드리지 않아 바탕과 같다).
- ⑥ 다른 세션(`C:\godot\bravi`의 "계획 계속")이 같은 폴더에 R09g 계획을 따로 쓰기 시작했다가 멈췄다 — 그 파일은 그 세션이 치웠고 이 폴더에 남은 것은 없다.
- ⑦ 작업 0-4 · 0-6 · 0-7은 기술 검토가 대신 확인한 것으로 갈음했다(0-7의 U1 예비 후보는 U1이 안 열려 적지 않았다).

## 4. 사용자가 결정해야 할 것

답이 꼭 필요한 것은 없다 — 아래는 알림이고, 손맛의 물음은 판 R11(BACKLOG R09g-1)에서 묻는다.

- ① (알림) `dojo_2`는 연습의 `r09e_crowd_ball`과 의뢰인 · 상대 · 무대가 같다 — 지루하면 판 R11에서 말해 주면 그 판만 되돌리거나 바꾼다.
- ② (알림) `customs_boots`의 끌어내기 N은 **3**(같은 상대 `after_hatter`는 사용자 값 2) — 봇 띠 안이라 그대로 두었다.
- ③ (알림) R09e2가 "그대로"로 둔 끌어내기 판 다섯에도 발동 조건 글을 채웠다 — 끌어내기 판은 모두 조건 글에서 발동 조건을 말한다(5192).
- ④ (알림) `customs_boots`의 물러서기만 손 `r09gbootflee` 100점 33/60 — 기대 ≤ 20 밖이나 INFO라 그대로 두었다(`after_hatter`의 38도 받아들였다, BACKLOG R09g-2).
- ⑤ (알림) 1절의 셈 — 덧조건 없는 부위 · 유효타만 파일 32 · 같은 판 24 · 한 번뿐인 판 0(2번 표).

## 5. 다음 작업 제안

- 계획 끝의 `check.ps1 -Full -Long` OK 뒤 R09g를 R09a~R09f와 같은 길로 공용(`stage6-content`)과 `main`에 올린다(사용자 2026-12-13 "규칙 갈래 작업한 거 다 게임에 직접 적용 — 메인 브랜치에", push 안 함).
- **R09h**(점검 — `docs/plans/R09-second-bundle-roadmap.md`의 R09h 줄, planner부터, 문서만. 넘긴 것은 BACKLOG R09g-6) → **판 R11**(사용자가 직접 — BACKLOG R09f-1 · R09g-1).
