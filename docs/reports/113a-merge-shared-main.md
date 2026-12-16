# 보고서 113a — 공용 `main` 받기(규칙 갈래 둘째 · 셋째 묶음을 이 가지에)

- 2026-12-15 · 가지 `story-113`(작업 폴더 `C:\godot\bravi-096e2`) · 계획 `docs/plans/113a-merge-shared-main.md` v1.1(검토 2회 — 2회차 둘 다 APPROVE) · 결정 2965~2972
- 커밋: 계획 fb1c453 · **C0 2735bb5**(merge — 부모 fb1c453 · 567e5be) · **C1 6880391** · C1 덧 b20ad50 · C3 문서. 공용 `main` · 원격은 그대로(push 0).

## 1. 한 일

- 공용 `main` 567e5be(2c67248 뒤 커밋 80 — R09a~R09i · R10a~R10e)를 merge commit 하나로 받았다.
- **충돌 열다섯**(시험 합치기와 같음), `scripts/` · `data/` 충돌 0.

| 파일 | 푼 꼴 | 누가 |
|---|---|---|
| `CLAUDE.md` · `docs/HANDOFF.md` | 파일 통째 낱말 단위 세 갈래(겹침 0) | 메인 |
| `docs/rules/commissions.md` · `day-and-reputation.md` | 충돌한 긴 줄 아홉을 줄마다 낱말 단위 세 갈래, 두 쪽이 따로 더한 문단은 모두. 손으로 푼 겹침 하나("진짜 판의 덧조건"의 표 문장 — 이 가지의 106 · 107 · 111 괄호 + 공용의 표 셋) | 메인 |
| `docs/BACKLOG.md` | R01-5 줄은 두 쪽의 덧붙임을 한 줄에, 끝 덩이는 두 쪽 모두 | 메인 |
| `docs/DECISIONS.md` | 공용 덩이 → 이 가지 덩이 | 메인 |
| `docs/PROGRESS.md` · `HANDOFF_HISTORY.md` | 두 쪽 모두 | 메인 |
| `tests/impact.psd1` · `run_tests.gd` · `ui_shots.gd` | 두 쪽 줄 모두 | 구현자 |
| `tests/run_ui_shots.ps1` | `$count` 179 | 구현자 |
| `tests/score_script_tests.gd` | 행 모두 · `ROW_COUNT` 271 · `KIND_COUNT` 12, `relic_3`의 옛 두 줄은 공용의 박수 줄로 | 구현자 |
| `tests/stage6_tests.gd` | `_w2_key` — 공용 끌어내기 갈래 먼저, 이 가지 차례 갈래 뒤 | 구현자 |
| `tests/verify.ps1` | 인자 줄 모두, `town2`는 이 가지 `-Tier 7`, 겹치는 `ugobet` 줄은 공용 것 | 구현자 |
| `tests/golden/` | `git checkout 1a8f512 -- tests/golden/` | 메인 |

- **셈식 표**(2968)

| 수 | 바탕 2c67248 | 공용 | 이 가지 | 합 |
|---|---|---|---|---|
| `ROW_COUNT` | 104 | 167 | 208 | **271** |
| `KIND_COUNT` | 10 | 12 | 10 | **12** |
| 의뢰 트리 수 | 124 | 124 | 192 | **192** |
| `$count`(UI 요약) | 156 | 160 | 175(185) | **179(189)** |
| 테스트 | 420 | 449 | 447 | **476** |
| 겹치는 새 테스트 번호 | | T533~T561 | (T467 미만) | 0 |

- **합친 뒤의 고침(2967 · 2969 · 2972)**
  - (가) **2막 져 주기 사본 넷** `variants/throw_bet_pre_act2` · `throw_bet_s2` · `throw_match_pre_act2` · `throw_match_s2`의 `wrong_guard_suspicion` 5 → 0(공용 결정 5121). **2막 판의 플레이가 바뀌는 유일한 곳** — 높이가 틀린 막기의 의심 5가 빠져 채점이 5점 오른다(`score_script`의 s2 줄 95 / 65 → 100 / 70). T426 ④ · T503 · T533 ④(파일 수 7 → 11).
  - **2972(계획에 없던 갈래 — 메인이 대신 고름)**: 공용의 풀 다양성 단언 둘이 이 가지의 판을 잡았다. 데이터는 그대로 두고 미룸 표로 넘겼다(BACKLOG 113a-4).
    - T546 ⑥ "한 번뿐인 판에 덧조건 없는 부위 · 유효타만이 남지 않는다" — `boar_ledger`(76일차) · `porter_price`(80) · `porter_stage`(95) · `usurer_brow`(98) · `gambler_hand`(103) · `pippo_law`(116) · `draper_customs`(132) → `swap_mod_tests.gd` `STORY_PLAIN_ONCE`.
    - T559 ⑥ "같은 상대 같은 덧조건 종류 둘까지" — 03 × 시간 창(`dojo_1` · `hive_verdict` · `letter_2`) · 01 × 금지(`draper_belt` · `hive_hireling` · `letter_1`) → `pool_mod_tests.gd` `STORY_TRIPLES`. 공용이 `dojo_1` · `draper_belt`에 덧조건을 얹으면서 셋이 됐다.
  - **T601**: 합친 직후 `pagestat,0,61,238,65,2.011`(364 글 — 공용이 1막 판의 둘째 문단을 늘려 넉 쪽 글이 45 → 65). E = 4 ≤ 5 → 글 쪽. 고친 뒤 **`pagestat,0,69,230,65,1.989`**.

| 판 | 첫 문단 | 덜어 낸 것 |
|---|---|---|
| `clara_mask_s2` | 111 → 109자 | "시작하는 길도 있대요" → "시작하기도 한대요" |
| `notary_adele_kept` · `_declined` · `_failed` | 111 → 110자 | "사무소의 견습" → "사무소 견습" |
| `bet_witness` | 112 → 109자 | "늙은이가 하나 있소" → "늙은이가 있소" |

- **0-7(늦은 단)**: 06 `tier_7`(`root_t7` feint · 큰 베기) · 12 `tier_6`(`d1_t6` cover · 큰 베기) · 11 `tier_6`(`sp6` sweep · 큰 베기) — 재주의 뿌리 다 있음, T551 · T542 · T541 통과.
- **0-10(바뀐 1막 판 × 이 가지의 글)**: 공용이 조건을 바꾼 판 열아홉(관중 앞에서 셋 `dojo_2` · `relic_3` · `town_gown_3`, 끌어내기로 바뀐 `customs_boots`, 덧조건이 얹힌 열하나, 덤 `bet_falls`, 글만 바뀐 둘, 종 값 `carnival_2`) × 이 가지에만 있는 글 175 파일 — **어긋남 0**. 이 가지가 고친 칸은 `bet_falls`의 `fail_line` · `bet_hand`의 사연 한 문장뿐이고 새 조건과 맞는다(완료 기준 4의 예외 0).
- 문서: DECISIONS 2965~2972 + 실행 줄, PROGRESS, BACKLOG(113a-2 · 113a-4), 로드맵 097의 113a 줄, `CLAUDE.md` 9장 ① 한 구절, HANDOFF(스토리 문단 · "규칙 갈래에게" 새 문단 · 앞 문단은 HISTORY 머리로).

## 2. 확인한 것 / 못 한 것

- **`check.ps1 -Full -Long` → `CHECK: OK`(k1-34dca8d)**: tests A 105 · B 117 · C 150 · D 95 · S1 5 · S2 4 = **476 ALL PASS**, `storygold` · `storygold100` · `storygold500` same, `storylong: OK (STORY WALK OK 3000, error lines 0)`, 이벤트 골든 same, 상대 57 · 패턴 154 · UI 189 OK. `-Budget 450`으로 세 번 이어 돌림(차례 기다림 · 예산).
- merge: `git log --merges -1` = 2735bb5, merge-base(story-113, main) = 567e5be. 공용 `main` = 567e5be 그대로.
- 못 한 것: 창에서 보기(새 종류 판 · 덤 주문의 카운터 장)는 하지 않았다 — 공용에서 본 화면이고 이 가지의 판은 새 종류를 쓰지 않는다. UI 장의 눈 판정 없음(2969 (나)가 아니었음).

## 3. 계획과 다르게 한 것

1. **2972** — 계획 2967 (다)는 늦은 단만 내다봤다. 풀의 꼴을 보는 단언 둘은 "만날 수 없음"으로 가를 수 없어, 되돌리는 대신 이름 표로 넘겼다(데이터 0줄, 표가 낡으면 실패, 표 밖의 판에는 단언 그대로).
2. 0-10의 판은 열하나가 아니라 조건 · 글이 바뀐 열아홉을 다 봤다.
3. `verify.ps1` `town2` 줄은 공용의 `-Tier last`가 아니라 이 가지의 `-Tier 7`.
4. T601은 E = 4인데 다섯 문단을 줄였다(`notary_adele` 셋이 같은 글이라 함께).
5. C1 덧 커밋 하나(미룸 표의 열쇠 꼴 — `res://…|…` 문자열이 check 색인의 `GetFileName` 예외를 냄).

## 4. 사용자가 결정할 것(막지 않음)

- **2972의 미룸 표**: 판 일곱 · 조합 둘을 (ㄱ) 지금대로 113c · 113d · 120이 그 판을 건드릴 때 푼다 / (ㄴ) 따로 한 계획으로 지금 푼다(2막 판 아홉 안팎의 조건에 덧조건을 얹거나 종류를 바꿈) / (ㄷ) 두 단언을 1막 판으로 좁힌다(규칙 갈래의 뜻을 바꿈).
- 113의 알림 셋은 그대로 열려 있다(비율 목표 · 판 S-L-5 — 공용 받기의 때는 이 계획으로 닫힘).

## 5. 다음

- 113b(둘째 꼬리 세트 `tail_c2*`, 2956) → 113c → 113d → 114.

## 규칙 갈래에 알릴 파일

- merge-base가 567e5be가 됐다. 합친 수: `ROW_COUNT` 271 · `KIND_COUNT` 12 · 의뢰 트리 192 · `$count` 179 · 테스트 476.
- 이 가지가 공용 테스트에 남긴 것: `swap_mod_tests.gd` `STORY_PLAIN_ONCE` · `pool_mod_tests.gd` `STORY_TRIPLES`(2972), `commission_tests.gd`(T503 이름 · T533 ④ 11), `score_script_tests.gd`(s2 줄 100 / 70 · T490 이름), `stage6_tests.gd` `_w2_key`, `verify.ps1` `town2`.
- 값 칸: 2막 져 주기 사본 넷 `wrong_guard_suspicion` 0.
- 공용 쪽에서 본 것: `chains/appeal_2` · `variants/draper_belt` · `raffaele_pond` 1행 `load_steps=10format=3`(고치지 않음).
- `scripts/` 이 가지 쪽 고침 0줄.
