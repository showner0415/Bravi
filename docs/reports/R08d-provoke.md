# 계획 R08d 보고 — 버릇 끌어내기 (2026-12-10)

계획 `docs/plans/R08d-provoke.md` v2 · 결정 5034~5046 · 새 테스트 T519~T522(`tests/provoke_tests.gd`) · 가지 `R08d-provoke`(작업 폴더 `C:\godot\bravi-r02b`).
검토: design 1회 REVISE(D1 — 세라피나 판이 물러서기만으로 100점) → v2 APPROVE, tech 1회 APPROVE(v2는 이전 승인 유지). 라운드 2, 최종 판정 둘 다 APPROVE.

## 1. 한 일

| 커밋 | 내용 |
|---|---|
| `6be920c` | 계획 v2 |
| `1e514e5` C1 | 새 `scripts/commission/provoke_condition.gd`(`ProvokeCondition` — 본 조건, 칸 `count` · `short_penalty` · `finish_part` · `hit_penalty`, `walk` · `check_end` · `evaluate` · `describe` · `explain` · `live_meter` · `stagger_hint`) · 조합 열쇠 세 벌(`chain_tests.gd` · `sequel_tests.gd` · `chapter_tests.gd`의 `_combo_key`) · 새 `tests/provoke_tests.gd`(T519 · T521) · `run_tests.gd` · `impact.psd1`. 쓰는 데이터 0. 구현자가 정한 것: `finish_part`가 정해진 판에서 모자(HAT) 유효타는 끝냄도 다른 곳 유효타도 아니고 무시한다 |
| `ecbd022` C2 | 새 `data/trials/r08d_hive_raise.tres`(체칠리아 × 브루노) · `r08d_baker_shove.tres`(레안드로 × 굴리엘모) · `r08d_rival_dive.tres`(가스파로 × 세라피나) · `score_script_tests.gd`(T490 일곱 줄 — `ROW_COUNT` 72 · `KIND_COUNT` 10) · `provoke_tests.gd`(T520 · T522) · 봇 인자 `-Provoke`(`duel_stats.gd` · `duel_bots.gd`의 `finish_gate` · `run_duel_stats.ps1`) · `verify.ps1`(걸음 여덟). `practice_screen_tests.gd` 0줄(T511 그대로 통과). `scripts/` · `scenes/` 0줄 |
| C3 | 문서 — `docs/DECISIONS.md`(5034~5046 · 실행 ①~③) · `docs/rules/commissions.md`(`PROVOKE` 단락) · `CLAUDE.md` 4장 한 구절 · 9장 · `docs/BACKLOG.md`(R08d-1~6 · 874행 한 구절) · `docs/PROGRESS.md` · `docs/HANDOFF.md` · `docs/HANDOFF_HISTORY.md` · 이 보고서 |

기존 의뢰 124 · 상대 · 날 · 일정 · 골든 · 판정(`duel_core.gd`) · 뇌 · 결투 화면 · 연습 화면은 0줄이다(새 본 조건이 조건의 가상 함수만 쓴다).

## 2. 직접 실행해서 확인한 것 / 확인 못 한 것

확인한 것(메인이 `tests/check.ps1 -Turn r08d -Budget 450`을 전경으로):

- **C1**: 빠른 층 네 조각 ALL PASS(트리 `f2656b1`)까지만 — 다른 세션 둘과 테스트 차례가 겹쳐 통계 층 · 스모크 · 찍기 · UI는 C2의 전체 확인에서 함께 봤다(계획과 다르게 한 것).
- **C2**(트리 `bf490fc`): `CHECK: OK` — 테스트 A 79 · B 89 · C 86 · D 101 · 통계 층 9 ALL PASS, 스모크 · counter, 걷기 골든 42 · 100, 상대 찍기 57 · 패턴 찍기 125, **UI 152장 모두 바탕과 같음 — `select` 장도 같음**(계획은 쪽 표시로 한 장이 다를 수 있다고 봤으나 같았다).
- **T521 INFO**(W3): 세라피나 헛치게 함의 여유 최소 0.35초(1단 찌르기). 단마다 여유 0.5초 이상인 공격 수 / 전체 · 가중치 몫 — 1 · 2단 2/3 · 60%, 3 · 4단 2/4 · 50%, 5 · 6단 2/5 · 43%. 문턱 0.30초 위, 어느 단도 0이 아니라 위험 R4 ㉯(페루초로 갈음)는 쓰지 않았다.
- **봇**(`-Bots`, 60판씩, `-Opening 3 -Nine -Habits`) — 5044의 띠와 견줌:

| 걸음 | 손 | 100점 | 0점 | 평균 | 반응 · 비고 |
|---|---|---|---|---|---|
| `r08dleg` | 모르는 손 × 브루노 | 0 | 0(부분 60) | 72.0초 | 반응 0 · 평균 충족도 50.0 |
| `r08dlegwise` | `-Provoke low` | 60/60 | 0 | 59.8초 | 스친 부위 반응 판당 2.00(막힘 2.00 · 맞음 0) |
| `r08dshove` | 모르는 손 × 굴리엘모 | 0 | 0(부분 60) | 63.2초 | 반응 0 |
| `r08dshovewise` | `-Route close -ShoveStep -Provoke on` | 50/60 | 10(패배 10) | 53.4초 | 붙어 있음 반응 판당 4.68 · 빠져서 받음 3.80 · 헛침 0.88 · 밀쳐짐 0 · 무방비 맞음 판당 1.4 |
| `r08ddive` | 모르는 손 × 세라피나 | 0 | 0(부분 60) | 62.0초 | 반응 0 |
| `r08ddivewise` | `-Route late -Provoke on` | 55/60 | 5(패배 5) | 50.1초 | 헛치게 함 반응 판당 5.15 · 막힘 5.15 · 헛침 0 |
| `r08ddiveflee` | 물러서기만(`-HabitDive retreat`) | 0 | 60(전부 시간 초과 150초) | 150초 | 반응 판당 25.97 · 헛침 25.72 · 막힘 0 · 패리 0 |

  - `r08dnatural`(모르는 손, 의뢰 없음): 로렌초 03 스친 부위 반응 판당 1.97(막힘 1.87 · 맞음 0.10) · 63.4초, 코르넬리아 08 2.00(막힘 2.00) · 72.1초, 마르치아 13 2.72(막힘 2.72) · 84.5초 — 모르고 쳐도 판당 약 둘이 저절로 나온다(R08f에 넘김, BACKLOG R08d-3).
  - 5044의 띠(모르는 손 100점 ≤ 20/60, 아는 손 ≥ 36/60 · 평균 ≤ 120초, 물러서기만 ≤ 20/60 · 헛침 > 막힘 + 패리) 모두 안 → **N 2 그대로, 옮기지 않았다**(2-7 안 함).
- **끝 `-Full`**: `check.ps1 -Turn r08d -Full` OK(C3 문서 트리 `be8ed30` — 테스트 A 79 · B 89 · C 86 · D 101 · 통계 층 9 ALL PASS, 스모크 · counter · 걷기 골든 42 · 100 · 상대 찍기 57 · 패턴 찍기 125 · UI 152장이 모두 바탕과 같음). 이 트리(+ 이 줄과 HANDOFF 한 구절)가 다음 계획의 믿는 바탕이다.

확인 못 한 것:

- **playtester(창 확인 P1~P5)**: P1 통과(연습 목록 2쪽 `2/27`의 첫 넷이 시험 줄 넷 · 다섯째 "모자 장인 클라라 · 바르톨로"에 시험 머리말 없음, 끌어내기 카드 셋의 사연 두 문단 · 조건 글 두 줄이 잘림 · 겹침 없음), P2는 시작 HUD만(조건 칸 아래 게이지 글 "버릇 받아냄 0/2", 조건 글 잘림 없음), **P2 뒷부분 · P3 · P4 · P5 · 덤 줄은 못 봤다** — 창 도구의 손이 예비 동작에 맞춰 막지 못해 첫 판을 10초에 졌고(R08b-4 · R08c-6과 같은 일), 멈춤 창이 상대를 가려 한 걸음씩 가는 길도 없었다. 게임 로그 ERROR · WARNING 0줄. 못 본 것(게이지가 "1/2"로 바뀌는 순간 · 무너짐 귀띔 · 결과 줄 · 세라피나 판에서 물러섬을 누르는 데 쫓기는 느낌)은 판 R8에서 사용자가 본다. 글 · 셈은 T519 · T520 · T522 · T490이 지킨다. BACKLOG R08d-6.
- 사람 손의 판 길이 · 받아낸 순간을 알아채는가(BACKLOG R08d-1 · R08d-4).

## 3. 설계 문서와 다르게 구현한 부분과 이유

- C1의 확인을 빠른 층까지만 했다(차례가 겹침 — 위). 통계 층 · 스모크 · 찍기 · UI는 C2에서 함께 봤다.
- UI 바탕 `select`가 한 장 다를 것이라 적었으나 헤드리스 견줌에서 같았다 — 바탕 다시 잡기 없음(R08b · R08c와 같음).
- 구현자가 `finish_part`가 정해진 판에서 모자 유효타를 무시하게 했다(계획은 모자 단계를 `opponent_wears_hat`로만 막았다). 쓰는 의뢰가 아직 없다(R08f가 쓴다).
- N을 옮기지 않았다(띠 모두 안).

## 4. 사용자가 결정해야 할 것

**다음은 판 R8**: 사용자가 직접 연습 화면의 시험 의뢰 아홉(시험 줄이 여섯에서 아홉)을 해 보고 BACKLOG의 `[판 R8의 물음]` 줄들(R08a~R08d의 쌓인 것 — R08d-1 끌어내기의 손맛 · R08d-2 값 · R08d-5 R04-3)에 답한다. 메인이 대신 고르지 않는다. 답 뒤 R08e → R08f → R07.

## 5. 다음 작업 제안

- **판 R8** → R08e(시간 창 · 덧조건으로 기존 의뢰 바꾸기) → R08f(끌어내기로 기존 의뢰 바꾸기 — `after_hatter` · `dance_booth` · `dance_shove` · `masterpiece_1`, 넘기는 것은 계획 R08d "넘기는 것") → R07(점검). 번호 자리: 결정 5047~5199, 테스트 T523~T529. 로드맵 `docs/plans/R08-quest-variety-roadmap.md`.
- 스토리 갈래는 R08d가 공용에 든 뒤 096d2를 다시 열 수 있다(결정 2208).

## 스토리 갈래에 알릴 파일

`docs/HANDOFF.md`의 "스토리 갈래에게 — 2026-12-10: R08d" 줄이 원본이다. 요점: 새 `scripts/commission/provoke_condition.gd`(쓰는 데이터는 `data/trials/`뿐) · 새 `data/trials/r08d_*.tres` 셋(연습 목록 맨 앞 시험 줄이 여섯에서 아홉 — `CommissionPick` 번호가 셋 더 밀리고 진짜 의뢰의 첫 줄이 2쪽 둘째에서 다섯째로) · `score_script_tests.gd`(`ROW_COUNT` 72 · `KIND_COUNT` 10 위에서 더한다) · 조합 열쇠 세 벌의 끌어내기 갈래 · 새 `tests/provoke_tests.gd` · 봇 `-Provoke` · `verify.ps1` 걸음 여덟. 끌어내기 판 사연의 말 규칙(5040)과 데이터 규칙(5039 — 연속 막힘 상대 금지)은 새 끌어내기 판을 쓸 때 따른다. R08e · f가 고칠 기존 의뢰 열일곱은 로드맵 256행 둘레의 목록.
