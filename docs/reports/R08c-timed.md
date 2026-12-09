# 계획 R08c 보고 — 시간 창 (2026-12-09)

계획 `docs/plans/R08c-timed.md` v2 · 결정 5023~5033 · 새 테스트 T516~T518(`tests/timed_tests.gd`) · 가지 `R08c-timed`(작업 폴더 `C:\godot\bravi-r02b`).
검토: design 1회 APPROVE · tech 1회 REVISE(T1 — 늦게 쪽 종 옮기기 방향) → v2 APPROVE. 라운드 2, 최종 판정 둘 다 APPROVE.

## 1. 한 일

| 커밋 | 내용 |
|---|---|
| `6d29998` | 계획 v2 |
| `5c0f506` C1 | 새 `scripts/commission/timed_condition.gd`(`TimedCondition` — `kind` BEFORE/AFTER · `bell_sec` · `miss_penalty`, `missed` · `penalty` · `describe` · `explain` · `clock_mark`) · `commission_condition.gd`에 다섯째 가상 함수 `clock_mark`(기본 "") · `duel_hud.gd`에 정적 함수 `time_text`와 시간 줄 한 줄 · 새 `tests/timed_tests.gd`(T516 · T518 ①~④) · `run_tests.gd` · `impact.psd1`. 쓰는 데이터 0 |
| `75967d7` C2 | 새 `data/trials/r08c_before_feast.tres`(마테오 × 02 브루노, 첫 피 + 빨리) · `r08c_after_bell.tres`(비토리오 × 05 아고스티노, 첫 피 + 늦게 종 60 · 감점 50) · `score_script_tests.gd`(T490 65줄 · 종류 9) · `practice_screen_tests.gd` T511(고른 뒤 찾기) · `timed_tests.gd`(T517 · T518 ⑤) · `verify.ps1`(걸음 넷). `scripts/` · `scenes/` 0줄 |
| C3 | 문서 — `docs/DECISIONS.md`(5023~5033 · 실행 ①~③) · `docs/rules/commissions.md`(시간 창 단락) · `CLAUDE.md` 4장 한 구절 · 9장 · `docs/BACKLOG.md`(R08c-1~7 · R08a-4 한 줄) · `docs/PROGRESS.md` · `docs/HANDOFF.md` · `docs/HANDOFF_HISTORY.md` · 이 보고서 |

기존 의뢰 124 · 상대 · 날 · 일정 · 골든 · 판정(`duel_core.gd`) · 뇌는 0줄이다. 결투 화면은 `duel_hud.gd`의 시간 줄 한 줄뿐(시간 창 덧조건이 없으면 글자까지 그대로).

## 2. 직접 실행해서 확인한 것 / 확인 못 한 것

확인한 것(모두 `tests/check.ps1 -Turn r08c -Budget 450`, 메인이 전경으로):

- **C1**(트리 `954db8b`): `CHECK: OK` — 테스트 네 조각(A 79 · B 89 · C 86 · D 96) · 통계 층 9 · 스모크 · 걷기 골든 42 · 100 · 찍기 · UI 152장이 바탕과 같음.
- **C2**(트리 `710ca66`): `CHECK: OK` — D 97, 나머지 같음. UI 152장 모두 바탕과 같음(`select` 포함 — 계획은 한 장이 다를 것이라 했으나 헤드리스 견줌에서 같았다, R08b 때와 같다. 바탕 다시 잡기 없음).
- **봇 바탕**(종을 모르는 손, 60판씩, `-Opening 3 -Nine` — 5031의 띠와 견줌):
  - `r08cfast` 종 45초: 100점 0 · 감점이 든 판 60/60 · 평균 72.0초 → 지킨 몫 0%(띠 40~70% 밖). **종을 55초로 한 번 옮김(2-6)** → 100점 10 · 감점이 든 판 50/60(지킨 몫 17%) · 평균 충족도 75.0 · 평균 72.0초. 여전히 띠 밖 — 그대로 두고 BACKLOG R08c-2.
  - `r08cfastlast`(브루노 8단): 종 45초에서 60/60 감점 · 평균 87.6초 → 55초에서 100점 3 · 감점이 든 판 57/60(지킨 몫 5%, 띠 20% 이상 밖) · 평균 충족도 71.5.
  - `r08cslow` 종 60초: 100점 4 · 감점이 든 판 56/60(어김 몫 93% — 띠 50% 이상 안) · 평균 충족도 53.3 · 평균 43.0초 → `60 + 43.0 = 103 ≤ 120`이 서서 옮기지 않음.
  - `r08athrustarm`(R08a-4 재기 — 찌르기 금지 × 마르치아, `-Counter arm`): 60판 모두 조건 종료 · 평균 65.2초(30~180 안) · 덧조건 감점 판당 25.00 · 감점이 든 판 60(판마다 찌르기 한 번 — 마무리가 가운데로 가는 봇으로 보임, 까닭은 재지 않음) · 평균 충족도 75.0.
- **끝**(C3 문서 트리): `check.ps1 -Full` → `CHECK: OK`(트리 `d1f0c90` — A 79 · B 89 · C 86 · D 97 · 통계 층 9 · 스모크 · 걷기 골든 · 찍기 · UI 152가 바탕과 같음). 이 뒤의 덧 커밋은 이 줄과 HANDOFF 한 구절뿐이다.

확인 못 한 것:

- **playtester는 못 했다** — 차례를 기다리던 백그라운드 셸이 메모리 부족으로 꺼졌고(다른 세션이 테스트 중) 다시 걸지 않았다. 계획의 P1~P4 · 덤 줄 전부가 창에서 못 본 것이다(시간 줄이 잘리지 않는지 · "종 울림"으로 바뀌는 순간 · 결과 줄 · 목록 다섯 줄 · 2쪽 첫 줄). 글 · 셈은 T516 · T518 · T490이 지키고 폭은 T518 ④가 글꼴로 잰다. BACKLOG R08c-7.
- 종을 아는 손의 판 길이 · 빨리를 서두르는 손의 해낼 수 있는 비율(봇이 종을 모른다 — BACKLOG R08c-5).

## 3. 설계 문서와 다르게 구현한 부분과 이유

- 로드맵의 "덧조건 틀의 가상 함수 넷 위에"와 달리 다섯째 `clock_mark`를 더했다(5026 — 시간 줄이 덧조건이 무엇인지 모르고 읽게 하려는 것).
- UI 바탕 `select`가 한 장 다를 것이라 적었으나 헤드리스 견줌에서는 같았다 — 바탕 다시 잡기 없음(R08b와 같음).
- playtester를 못 했다(위).
- `.tres`의 `timed_condition.gd` ext_resource에 uid를 실었다(`sequence_condition.gd` 꼴).
- 빨리 종을 45 → 55초로 한 번 옮겼다(5031의 한 번 규칙). 사연 · T490 줄은 그대로.

## 4. 사용자가 결정해야 할 것

지금은 없다(손맛은 판 R8). 판 R8(R08d 뒤)에 붙일 물음이 BACKLOG R08c-1~4에 쌓였다: 늦게가 받아 주기와 다른 손으로 느껴지는가 · 종 전에 무너진 상대 앞에서 참는 것이 재미인가 함정인가 · 빨리 종 55초가 맞는가(봇 지킨 몫이 띠 밖) · 30 · 50 한 번 깎기 대 초마다 깎기 · "종까지 N초"가 읽히는가.

## 5. 다음 작업 제안

- **R08d 버릇 끌어내기**: 로드맵 `docs/plans/R08-quest-variety-roadmap.md` 247행이 범위의 원본 — 새 `scripts/commission/provoke_condition.gd`, 시험 의뢰 셋 `data/trials/r08d_*.tres`, T490 대본 줄, 봇 `habit,` 줄로 문턱의 근거. 번호 자리: 결정 5034~5199, 테스트 T519~T529. 끝나면 공용 `stage6-content`에 합치고 스토리 갈래에 알린다(결정 2208).

## 스토리 갈래에 알릴 파일

`docs/HANDOFF.md`의 "스토리 갈래에게 — 2026-12-09: R08c" 줄이 원본이다. 요점: 새 `scripts/commission/timed_condition.gd`(쓰는 데이터는 `data/trials/`뿐) · `commission_condition.gd`의 가상 함수 `clock_mark`(기본 "") · `duel_hud.gd`의 `time_text`(시간 창이 없으면 글자까지 그대로), 연습 목록 맨 앞 시험 줄이 넷에서 여섯(`CommissionPick` 번호가 둘 더 밀리고 여섯째가 2쪽으로 넘는다), T490은 65줄 · 종류 9 위에서 더한다, UI 바탕 `select`. 시간 창 판 사연의 말 규칙(5029)은 새 시간 창 판을 쓸 때 따른다.
