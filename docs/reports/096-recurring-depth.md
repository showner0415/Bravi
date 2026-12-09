# 계획 096 보고서 — 되풀이 입체화 ㄱ: 에밀리오 · 오르솔라 S1, 굴리엘모 쏠림 풀기

- 계획: `docs/plans/096-recurring-depth.md` v2. 검토 2회 — 1회차 design REVISE(D1) · tech REVISE(T1~T5) → v2 둘 다 APPROVE(차단 0). 최종 판정 APPROVE.
- 날짜: 2026-12-09. 가지 `story-096`. 결정 2533~2546, 새 테스트 ID 없음(같은 ID를 고쳐 씀, 합 350 그대로).
- 커밋: 계획 v2 `62220c8` · C1 `b399d31`(사본 · 꼬리 · 머리 날 · 표 · 테스트 · 골든) · C2 없음(사다리 안 씀) · C3(문서). **믿는 바탕: C1 트리 `27c627f`의 `check.ps1` OK.**

## 1. 한 일

- **사본 셋**: 에밀리오 `variants/draper_apron_s1_kept` · `_s1_failed`(× 04 세라피나, 19일차 문 — `draper_silk`이 새 표시 `draper_silk_done` · `draper_silk_kept`를 남김), 오르솔라 `variants/dance_shove_s1_done`(× 05 아고스티노, `knot.dojo` 한 갈래, 32일차 문). 고친 의뢰: `draper_silk`(플래그 칸 둘) · `draper_apron` · `dance_shove`(`excluded_flags` 한 줄).
- **자리**: 꼬리 여섯(tail_2 · 4 · 7 에밀리오, tail_3 · 5 · 6 오르솔라) · 머리 날 서른(에밀리오 열일곱 · 오르솔라 열셋)에 S0 바로 뒤.
- **묶음 꼴 넓힘 둘**(2535): 한 갈래 묶음(`failed ""`) · `foe` 칸(상대만 바꾼 사본).
- **표 · 테스트**(`scripts/` 0줄): `story_tables.gd`(`RECURRING_STEPS` · `foe` · `PAIRED` 두 줄 · `CROSSOVER` 일곱 줄) · `character_tests.gd`(T426) · `chain_tests.gd`(T404 · T410 · T428) · `stage6_tests.gd`(T198) · `week2_frame_tests.gd`(T409 ④ 사본 날 건너뛰기 · `_flag_sets`) · `score_script_tests.gd`(T490 34 → 38줄) · `story_tests.gd` · 명단(`PORTRAITS` · `ASSIGNED` · t78 · fourth 296 · fifth 211).
- **골든**: 100일 셋 · 500일 다시 씀(OLD14 · 이벤트 골든 그대로).
- **문서(C3)**: `docs/DECISIONS.md` 계획 096 절 · `docs/story/characters.md`(에밀리오 · 오르솔라 S1 · 나오는 판 · 세라피나 · 아고스티노, 에밀리오 거절은 S0으로 고침) · `docs/story/characters-audit.md` · `docs/rules/commissions.md` · `docs/plans/091-long-run-roadmap.md` · `docs/HANDOFF_BOARDS.md`(판 S-L-1 덧물음 ⑤ · `walkfoe` 표) · `docs/BACKLOG.md`(081-1 닫음 · 096-1~3) · `docs/PROGRESS.md` · `CLAUDE.md` 9장 한 구절 · `docs/HANDOFF.md` · `docs/HANDOFF_HISTORY.md`.

## 2. 확인한 것 / 못 한 것

- **확인**: 첫 돌림 FAIL(T238 · T410 · storygold100 · storygold500) → 테스트 고침 뒤 storygold100 · 500만 FAIL → 골든을 쓴 뒤 `check.ps1 -Turn story-096 -Budget 450 -Steps storygold500` → `CHECK: OK`(트리 `27c627f`, 빠른 층 A 32 · B 73 · C 77 · D 76 ALL PASS, storygold 42 · 100 · 500 OK, UI 71 SAME, 7분 45초).
- **완료 기준의 줄**: `walkfoe` 문턱 ① 07 35-54 ≤ 12(7/9/8) ② 04 · 05가 창마다 ≤ 15 ③ `walkfoeweek` ≤ 6 — 모두 통과. `band` · `walkchain` · `walkknot`은 V0과 같음(98줄 다름 0), 걷기 RESULT OK 300.
- **T490 손셈**(새 넷): kept 해냄 [머리 스침, 몸통 유효타] → 100 · 실수 [칼 든 팔 유효타, 몸통 유효타] → 70, dance 해냄 [몸통 스침, 칼 든 팔 유효타] → 100 · 실수 [몸통 유효타, 칼 든 팔 유효타] → 70.
- **확인 못 한 것**: 손맛(사용자의 판 S-L-1), 창 확인 없음(UI · 의뢰인 그림 0 — 사본은 S0 의뢰인의 그림 그대로).

### `walkfoe` 표(손 늘 해냄 / 반반 / 반반b, V0 → V1)

| 창 · 상대 | V0 | V1 |
|---|---|---|
| 35-54 · 07 | 14/17/17 | 7/9/8 |
| 35-54 · 04 | 2/3/3 | 6/8/9 |
| 35-54 · 05 | 2/2/2 | 5/5/5 |
| 35-54 · 08 | 3/2/2 | 3/2/2 |
| 15-34 · 07 | 14/14/14 | 10/11/11 |
| 15-34 · 04 | 2/0/0 | 5/3/3 |
| 15-34 · 05 | 1/1/1 | 2/1/1 |
| 15-34 · 08 | 3/3/3 | 3/3/3 |
| 1-98 · 07 | 68/69/69 | 34/37/35 |
| 1-98 · 04 | 7/7/7 | 26/26/28 |
| 1-98 · 05 | 8/8/8 | 23/21/21 |
| 1-98 · 08 | 10/10/10 | 10/10/10 |
| `walkfoeweek` 07 | 7/6/6 | 5/5/5 |
| `walkfoeweek` 04 | 3/2/2 | 4/3/4 |
| `walkfoeweek` 05 | 3/3/3 | 3/3/3 |
| `walkfoeweek` 08 | 2/3/3 | 2/3/3 |

바탕 07(35-54)은 081 때 잰 19/18/19가 아니라 14/17/17이었다(083~087의 판이 더해져).

**W7 — 세라피나의 빈도**: 1-98에서 04가 7 → 26~28(거의 네 배), 05가 8 → 21~23, 07은 68~69 → 34~37. 창 문턱은 지나지만 라이벌이 98일 동안 네 번째로 잦은 상대(앞은 01 · 06 · 03 · 07)가 됐다. design 검토의 비차단 제안을 받아 04의 "바탕 대비 증가분"을 따로 적었다. 메인의 고름: 그대로 두고 판 S-L-1 덧물음 ⑤로 묻는다(막지 않음). 되돌리기는 `RECURRING_STEPS` 에밀리오 줄의 `foe`와 사본 둘의 상대를 07로(2538).

### 골든 견줌

- 다시 쓴 것: `story_walk_100` · `tale_walk_100` · `tale_walk_100_nostory` · `story_walk_500`. 처음 다른 날 tale 둘 19일차 · story 둘 25일차.
- 허용 칸(지은 줄의 이름 · `이름/상대/단` · 새 표시 둘)을 지운 뒤 다름 0(같아야 하는 칸 — 손 · 날 · 치른 수 · 소지금 · 평판 · 별 · 해낸 수 · 손님 수 · frame의 장 상태 따위 — 다름 0).
- 바뀐 줄 수(diff 추가 줄): story_walk_100 117 · tale_walk_100 164 · tale_walk_100_nostory 164 · story_walk_500 746. OLD14 42일 셋 · 이벤트 골든 그대로.

### 글자 수(`length()`)

| 의뢰 | 사연 | success | partial | fail | decline |
|---|---|---|---|---|---|
| `draper_apron_s1_kept` | 193 | 37 | 31 | 30 | 28 |
| `draper_apron_s1_failed` | 191 | 34 | 31 | 29 | 22 |
| `dance_shove_s1_done` | 201 | 36 | 44 | 37 | 25 |

흥정 대답은 없음(S0에 없음). 모두 T117 280자 · `SETTLE_MAX` 56자 이하.

## 3. 설계와 다르게 한 것 — 계획에 없던 고침 셋(모두 테스트, `scripts/` 0줄)

1. `tests/story_tests.gd` 309행 `kept_marks`에 `draper_silk` → `draper_silk_kept` — 새 표시 때문에 떨어질 단언.
2. T238이 떨어져 `story_tables.gd` `CROSSOVER`에 일곱 줄(`sheath_adele`(05) · `ledger_serafina`(04) · `dyers_3`(04) · `appeal_1`(04) · `appeal_3`(04) · `town_gown_4`(05) · `physician_3`(05), 결정 2538) + `dojo_3`의 `who`에 05.
3. T410 ②가 떨어져(`draper_silk: 문 없는 판에 플래그`) `chain_tests.gd` `_gate_errors`의 문 없는 판 분기를 "모든 sets · success 표시가 `RECURRING_STEPS`의 done · kept 표시면 지남"으로 넓힘(2536).

그 밖에: T198 ⑪(새 플래그 ≤ 2)가 `draper_silk_done` · `clara_mask_done`으로 한도 2에 닿음 — 096b가 `sets_flags`를 더하면 걸린다(BACKLOG 096-3). 사다리(C2)는 쓰지 않음.

## 4. 사용자가 결정해야 할 것

없음 — 막는 것 없음. 다만 W7(세라피나가 보통 판에 자주 서는 것)은 판 S-L-1 덧물음 ⑤로 묻는다(`docs/HANDOFF_BOARDS.md`, 막지 않음 · BACKLOG 096-2).

## 5. 다음 작업 제안

**096b** — 가스파로(`throw_bet` — kept · failed, `same_duel`) · 비토리오(`usurer_hand` — `knot.dojo` 한 갈래, `same_duel`)의 S1. 096의 쏠림 수가 문턱 ①을 채웠으니 가스파로 `bet_head`의 `foe` 묶음(2533의 조건부 몫)은 들 까닭이 없어 보인다 — 096b 계획이 정한다. T198 ⑪의 한도(096-3)를 계획에서 먼저 정한다. 같은 번호의 덧계획이라 `/clear` 없이 잇는다(컨텍스트 200k 이상이면 끊는다). 이어 096c(`tail_b*` · 놀라움 이야기 둘 · 096-1) → 096d → 096e.
