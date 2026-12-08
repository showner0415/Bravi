# 계획 096b 보고서 — 되풀이 입체화 ㄱ 둘째: 가스파로 · 비토리오 S1

- 계획: `docs/plans/096b-gasparo-vittorio-s1.md` v2. 검토: tech 1회 APPROVE, design 1회차 REVISE(D1 — 가스파로 해냄 사본의 내기가 "칼이 안 뽑힌다"라 바르톨로의 승리를 품지 않아 채점과 어긋남) → v2 APPROVE(비차단 문구 둘은 메인이 고침). 최종 판정 APPROVE.
- 날짜: 2026-12-09. 가지 `story-096b`. 결정 2547~2556, 새 테스트 ID 없음(같은 ID를 고쳐 씀, 합 350 그대로).
- 커밋: 계획 v2 `c22f328` · C1 `5eeeb91`(사본 · 꼬리 · 머리 날 · 표 · 테스트 · 골든) · C3(문서). **믿는 바탕: C1 트리 `6b6b179`의 `check.ps1` OK.**

## 1. 한 일

- **사본 셋**: 가스파로 `variants/throw_bet_s1_kept` · `_s1_failed`(× 01 바르톨로, `same_duel`, 갈림 `knot.fathers_sword` · `sister_sword_kept`, 37일차 문), 비토리오 `variants/usurer_hand_s1_done`(× 06 베아트리체, `same_duel_kept`, `knot.dojo` 한 갈래, 32일차 문). 고친 S0 둘(`throw_bet` · `usurer_hand`)은 `excluded_flags` 한 줄씩.
- **D1의 고침**: 내기가 바르톨로의 승리를 품는다 — 해냄 사본은 "칼을 끝까지 쥐고 이긴다", 못 해냄 사본은 "또 그 녀석이 이긴다", 실패 한마디는 "깨끗이 이기지 못했으니"(내가 이긴 판도, 져 주기가 들킨 판도 덮는다).
- **자리**: 꼬리 다섯(throw_bet tail_1 · 3 · 4 · 6, usurer_hand tail_1 · 2 · 4) · 머리 날 스물셋(throw_bet 열여섯 · usurer_hand 열다섯, 겹치는 날은 한 파일)에 S0 바로 뒤.
- **표 · 테스트**(`scripts/` 0줄): `RECURRING_STEPS` 맨 뒤 두 줄 · T490 38 → 42줄 · 명단 넷(`PORTRAITS` · `ASSIGNED` · second 162 · sixth 226 · 227). 096에서 걸린 자리 다섯(`kept_marks` · `CROSSOVER` · `_gate_errors` · `PAIRED` · T198 ⑪) 0줄 — 계획 밖 고침 0.
- **문서(C3)**: `docs/DECISIONS.md` 계획 096b 절 · `docs/story/characters.md`(가스파로 · 비토리오 S1 〔판〕 · 나오는 판, 94행의 내기 말 고침, 비토리오는 `dunned_master`만 있는 손을 S0으로) · `docs/story/characters-audit.md` · `docs/plans/091-long-run-roadmap.md` · `docs/BACKLOG.md`(096-3) · `docs/PROGRESS.md` · `CLAUDE.md` 9장 한 구절 · `docs/HANDOFF.md` · `docs/HANDOFF_HISTORY.md`.

## 2. 확인한 것 / 못 한 것

- **확인**: ① `check.ps1`의 storygold100 · 500만 FAIL(기대대로) → 골든을 쓴 뒤 ② `CHECK: OK`(트리 `6b6b179`, 빠른 층 A 32 · B 73 · C 77 · D 76 ALL PASS, storygold 42 · 100 · 500 OK, UI 71 SAME). 확인 ③(노트를 고친 뒤)은 메인이 커밋 앞에 돌린다.
- **완료 기준의 줄**: T426 · T490(42줄) · T409 · T406 · T192 · T404 · T198 · T428 · T410 · T238 · T117 OK. `walkfoe` · `walkfoeweek` · `walkfoesum` · `band` · `walkchain` · `walkknot` 줄이 096 V1 바탕과 다름 0(325줄), 걷기 RESULT OK 300.
- **T490**(새 넷): 기대 값은 손셈이 아니라 S0의 기존 대본 줄(`THROW_PATH` · `bet_hand`)의 사건 · 띠를 옮김(조건 값이 S0과 같아서). `throw_bet_s1_kept` 해냄 95/95(최종 33.0) · 실수 65/65(18.0), `usurer_hand_s1_done` 해냄 100 · 실수 70.
- **T198 ⑪**(BACKLOG 096-3): 096b는 `sets_flags`를 더하지 않아 안 걸림. 2551의 결정(한도를 올리지 않고, 다음에 되풀이 표시를 새로 남기는 계획이 그 표시를 셈 밖에 둠)을 096-3에 적고 열어 둠. 096-2는 그대로(096b는 04를 늘리지 않음 — 걷기 다름 0).
- **확인 못 한 것**: 손맛(사용자의 판 S-L-1), 창 확인 없음(UI · 의뢰인 그림 0 — 사본은 S0 의뢰인의 그림 그대로).

### 골든 견줌

- 다시 쓴 것: `story_walk_100` · `tale_walk_100` · `tale_walk_100_nostory` · `story_walk_500`. 처음 다른 날 36(넷 모두).
- 바뀐 줄 수(diff 추가 줄): story_walk_100 76 · tale_walk_100 94 · tale_walk_100_nostory 94 · story_walk_500 533. 사본 이름을 S0으로 되돌리면 다름 0(바뀐 것은 지은 줄의 이름뿐). OLD14 42일 셋 · 이벤트 골든 그대로.

### 글자 수(`length()`)

| 의뢰 | 사연(첫 · 둘째 문단) | success | fail | decline | partial |
|---|---|---|---|---|---|
| `throw_bet_s1_kept` | 244(159 · 84) | 41 | 43 | 32 | 50(S0) |
| `throw_bet_s1_failed` | 244(159 · 84) | 33 | 43 | 32 | 50(S0) |
| `usurer_hand_s1_done` | 204(145 · 58) | 37 | 41 | 26 | 40(S0) |

흥정은 S0 그대로. 가스파로 둘째 문단 84는 계획 어림 ~75보다 길지만 T117 280자 안.

## 3. 설계와 다르게 한 것

없음 — 계획 밖 고침 0, `scripts/` 0줄. 둘째 문단 글자 수가 어림보다 긴 것만 위에 적었다.

## 4. 사용자가 결정해야 할 것

없음 — 막는 것 없음. 사본의 손맛(져 주기 판의 내기 말, 비토리오의 "판으로 셈")은 판 S-L-1이 본다.

## 5. 다음 작업 제안

**096c** — 막간 꼬리 세트 `tail_b*` · 일정 밖 되풀이 판 셋(`draper_gown` · `usurer_exam` · `bet_hand`)의 문 자리 · `NEW_FACES` · `CROSSOVER` · 바르톨로 셋째 갈래(BACKLOG 094-1) · 에밀리오 · 오르솔라의 놀라움(BACKLOG 096-1). 같은 번호(096)의 덧계획이라 `/clear` 없이 잇는다(컨텍스트 200k 이상이면 끊는다). 이어 096d → 096e.
