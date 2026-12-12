# 보고서 R09f — 바꾸기 ㄱ: 기존 의뢰에 덧조건만 얹음 (2026-12-13)

계획 `docs/plans/R09f-swap-modifiers.md` v2(검토 2회 — design · tech APPROVE). 가지 `R09e-flourish` 위, push 안 함 · 공용에 안 듦. 결정 5170~5186.

## 1. 한 일

- **C1 틀**(`c095883`, 데이터 0줄): `Commission.describe_compact()` — 덧조건이 둘 이상이면 한 줄로 묶는다(카드 · 카운터 · 결투 화면). K1 · K2가 섰다: 결투 화면 다섯 줄이 패널 바닥을 넘어(160 > 156) 묶은 줄은 짧은 글 `CommissionCondition.short_describe()`("밀착에서 끝내기 -30 / 버릇 피하기 -25씩")를 쓰고 `scripts/duel/duel_hud.gd`도 `describe_compact()`로 그린다. `scripts/commission/commission.gd` · `commission_condition.gd` · `close_finish_condition.gd` · `forbid_condition.gd` · `commission_select.gd` · `counter.gd`, 봇 인자 `--close-at`(`tests/duel_bots.gd` · `duel_stats.gd` · `run_duel_stats.ps1 -CloseAt`), `tests/stage6_tests.gd` `_w2_key`의 덧조건 꼬리, 새 `tests/swap_mod_tests.gd`(T546 · T547 — `tests/run_tests.gd` · `tests/impact.psd1`에 한 줄씩), `tests/overlay_tests.gd`, `tests/verify.ps1` 걸음과 거름 줄.
- **C2**(`01ccbf4`, U1의 답 "라"): `data/commissions/chains/veteran_1.tres`에 밀착에서 끝내기 + 버릇 피하기(둘째 문단 · 못 해냄 한마디, 사연 265자). `variants/pair_hatter`는 실었다가 봇 문 밖이라 되돌림(`tests/pair_tests.gd`도 옛 그대로). `tests/story_tables.gd`(짝 한 줄 뺌) · `tests/score_script_tests.gd`(T490 세 줄) · `tests/manuscript_tests.gd`(T75).
- **C3**(`a502d6c`): `chains/dyers_1.tres`에 밀착에서 끝내기 · `variants/dance_beat.tres`에 버릇 피하기. `variants/bet_hand`는 봇 문 밖이라 뺌(데이터 · T490 · 표를 옛 그대로). `story_tables.gd`(짝 한 줄 뺌 — 14 → 12), T490 새 줄.
- **C4**(`7f3b4c0`): `variants/raffaele_pond.tres`에 빨리(종 50초) · `variants/draper_belt.tres`에 찌르기 금지 · `chains/appeal_2.tres`에 물러섬 금지. T490 `ROW_COUNT` 130.
- **C5**: `docs/DECISIONS.md`(5170~5186) · `docs/rules/commissions.md` · `docs/BACKLOG.md`(R09f-1~6) · `docs/PROGRESS.md` · `docs/HANDOFF.md` · `CLAUDE.md` 9장 · 이 보고서. `tests/verify.ps1`에서 뜻이 없어진 걸음 `r09fhat*` 넷 · `r09fugolate` · `r09fugostep`과 그 거름 줄을 치웠다. `docs/story/characters.md` 0줄(인용 글을 지켰다).

실은 판은 **여섯**(계획은 일곱):

| 판 | 덧조건 | 값 |
|---|---|---|
| `chains/veteran_1`(07 굴리엘모 · 첫 피 · 36일차) | 밀착에서 끝내기 + 버릇 피하기 | -30 / -25씩 |
| `chains/dyers_1` | 밀착에서 끝내기 | -30 |
| `variants/dance_beat`(05 아고스티노 · 12일차) | 버릇 피하기 | -25씩 |
| `variants/raffaele_pond` | 빨리 — 종 50초 | -30 |
| `variants/draper_belt` | 찌르기 금지 | -25씩 |
| `chains/appeal_2`(42일차) | 물러섬 금지 | -25씩 |

## 2. 확인한 것 / 못 한 것

- `tests/check.ps1 -Turn r09f`: C1 OK(k1-aa836b7 — fast 426 · stats 9 · 골든 same · UI 156 same), C2 OK(k1-fe5e0b2 — fast 311 · 걸음 여섯 · UI 156 same), C3 OK(k1-b823218 — fast 355 · 골든 · UI same), C4 OK(k1-0a6fd1c — fast 355 · 걷기 골든 42 · 100 same · UI same).
- 계획 끝의 `check.ps1 -Full -Long` OK(2026-12-13, 트리 40e2b58 · k1-aa6826b — fast 426 · stats 6 파일 · smoke · counter 23 · 골든 42 · 100 · 500 same · 걷기 3000 · 상대 57 · 패턴 125 · UI 156, fail 0 — C5의 `verify.ps1` 걸음 치우기도 이 확인을 거쳤다).
- 봇(60판씩, `-Bots`):

| 판 | 걸음(손) | 감점 판 | 패배 | 평균 판 길이 | 문 · 기대 |
|---|---|---|---|---|---|
| `veteran_1` | `r09fvetstep`(붙음 — 문) | A 0 · B 0 | 0 | 71.5초 | 문 안(100점 60/60) |
| `veteran_1` | `r09fvet`(모르는 손) | A 60 | — | — | 기대 ≥ 50 맞음 |
| `veteran_1` | `r09fvetstay`(머묾) | B 60 | 36 | — | 기대 ≥ 30 맞음 |
| `dyers_1` | `r09fdyersstep`(붙음 — 문) | 0 | 0 | 37.7초 | 문 안 |
| `dyers_1` | `dyers1`(모르는 손) | A 18 | — | — | **기대 ≥ 50 밖**(INFO) |
| `dance_beat` | `r09fdanceparry`(사연대로 — 문) | B 1 | 14 | **28.9초** | 감점 · 패배는 문 안, **판 길이는 띠 30~180 밖 1.1초** |
| `dance_beat` | `r09fdance`(쥐는 손) | B 43 | — | — | 사연대로의 손보다 많음 |
| `raffaele_pond` | `pond`(종 50초) | 지킨 몫 44/60 = 73% | — | L 46.1초 | **띠 40~70 밖**(40초면 21/60 = 35%) |
| `draper_belt` | `r09fbelt`(모르는 손) | 60(0점 52) | — | — | INFO |
| `appeal_2` | `r09fappeal` | 0 | — | — | INFO |
| `appeal_2` | `r09fappeallate` | 44 | — | 143.3초 | INFO — 60판 모두 0점(시간 초과 16판은 본 조건 0, 끝낸 44판은 물러섬 감점으로 0) |
| (뺌) `pair_hatter` A + B | 늦게 붙기 `-CloseAt 2` · `1` | 44 · 37 | — | — | 문 ≤ 30 밖 → 되돌림 |
| (뺌) `bet_hand` A | `r09fugolate` `-CloseAt 2` · `1` | 34 · 36 | — | — | 문 ≤ 6 밖 → 뺌 |

  "—"는 HANDOFF에 수가 안 적힌 칸이다(걸음 로그에 있다).
- T546 ⑦ INFO(C4 로그): 결투 화면 · 카운터 줄 수 — `veteran_1` 4 · 2, `dyers_1` 4 · 3, `dance_beat` 3 · 2, `raffaele_pond` 4 · 3, `draper_belt` 4 · 2, `appeal_2` 4 · 2. 덧조건 없는 부위 · 유효타만 파일 36, 한 번뿐인 판 0. T547 ④ INFO: 덧조건 둘인 사본의 결투 화면 조건 4줄 · 바닥 138.0(패널 바닥 156 안).
- K1 · K2: 둘 다 섰다(1번 C1).
- **못 한 것**: ① 화면 판정 — UI 찍기 장이 모두 바탕과 같았다. 덧조건 둘이 선 `veteran_1`의 카운터 · 결투 화면은 찍는 장이 없어 계획의 그림 판정 하위 에이전트를 부르지 않았다. T547 ③④(메모리 사본으로 카드 줄 수 · 결투 화면 줄 수와 바닥)가 지킨다(BACKLOG R09f-6). ② 한 날 앞 셋에 덧조건 판이 둘 이상 서는 날의 수(작업 0-5, W6)는 **안 잼**(R09f-5). ③ 창 · 손으로 본 것은 없다(playtester 안 부름) — 손맛은 판 R11.

## 3. 계획과 다르게 한 것

- **`pair_hatter` 대신 `veteran_1`**(U1의 답 "라" — 사용자 2026-12-12 선택창, 5183). 계획의 `pair_hatter` 몫(5177의 맞물림 · R09f-1 물음 · 스토리 알림)은 `veteran_1`로 읽는다. 결투 화면 "다섯 줄" 물음은 빠진다.
- **`bet_hand`를 뺐다**(위임 5178) — 판 수 7 → 6. 상단 과녁의 밀착에서 끝내기는 늦게 붙기로도 봇 문 밖이다(R09f-2).
- **`dance_beat`를 문 밖인데 남겼다**(5184 — 메인이 계획의 문을 벗어나 고름): 사연대로의 손 평균 28.9초(띠 바닥 30초 밖 1.1초). 계획은 "밖이면 뺀다"였다. 까닭: 판 길이는 덧조건이 아니라 결투의 성질이고(덧조건은 판정에 안 간다), 빼면 버릇 피하기 진짜 판이 `veteran_1` 하나만 남는다.
- **종 50초 그대로**(5185): 73% → 40초 35%, 둘 다 띠 밖이라 계획의 규칙대로 처음 값.
- **결투 화면도 묶은 한 줄**(K2): 계획 본문은 결투 화면을 한 줄씩 두었으나 다섯 줄이 패널 바닥을 넘어 계획의 "넘치면" 길로 갔다.
- 계획이 못 짚은 고침: `tests/manuscript_tests.gd` T75가 HUD 조건 글 높이를 `describe_compact()`로 잰다.
- 안 한 것: T490 이름의 "의뢰 마흔일곱"(세는 법 불명 — R09f-3).

## 4. 사용자가 결정해야 할 것

- ① **`dance_beat`를 남긴 것** — "빼라"면 그 판만 되돌린다(그러면 버릇 피하기 진짜 판은 `veteran_1` 하나).
- ② **`raffaele_pond`의 종 50초** — 봇 지킨 몫 73%(띠 위). 45초가 후보(판 R11에서 해 보고).
- ③ (알림) 판 수는 **여섯** — 로드맵 표의 여섯 + `dance_beat` − `bet_hand`, `pair_hatter` 자리는 `veteran_1`.
- ④ (알림) 버릇 피하기 진짜 판은 **둘**(`veteran_1` · `dance_beat`) — 5113 "새 종류마다 둘 이상" 그대로. 밀착에서 끝내기는 둘(`veteran_1` · `dyers_1`)이고 둘 다 붙음이다 — 상단 과녁의 늦게 붙기는 진짜 판에 없다.
- ⑤ (판 R11의 물음 — BACKLOG R09f-1) `veteran_1`의 붙음과 묶은 한 줄이 읽혔나 · `dance_beat` 꾸짖음 피하기 · `dyers_1`의 붙음이 모르고 해도 되는가(모르는 손 감점 18/60).

## 5. 다음 작업 제안

- **R09g**(바꾸기 ㄴ — `docs/plans/R09-second-bundle-roadmap.md`의 R09g 절, planner부터). `trigger_note` 넓히기(R09e2-3)를 함께 본다(5179).
