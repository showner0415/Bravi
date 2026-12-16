# 계획 113d 보고서 — 한 번뿐인 판 묶음 ㄴ(창 121-150일차, 판 여섯)

2026-12-15, 가지 `story-113`, 작업 폴더 `C:\godot\bravi-096e2`. 공용에 안 듦 · push 안 함. 계획 `docs/plans/113d-once-boards-121-150.md` v1.2. 결정 2989~2998(다음 빈 결정 2999 · 다음 빈 테스트 T468).

## 1. 한 일

- **커밋**: 계획 v1.2 5e48080 · C1 73e6c82(데이터 · 테스트 표) · C2 3e1397e(골든 · 봇) · C3 문서(이 묶음).
- **데이터**: 새 날 파일 여섯(`data/days/day_126 · 129 · 131 · 137 · 143 · 149`), 새 의뢰 여섯(`data/commissions/variants/`), 새 이야기 여섯(`data/tales/`), `data/day_schedule.tres`(날 여섯 자리 · 이야기 여섯 · `load_steps` 318 → 330).
- **`scripts/` 0줄.** 새 테스트 0(T468 비움, 477 그대로).
- **판 여섯**(모두 문 없는 고정 날. 대체 · 사다리는 서지 않았다):

| 날 | 꼬리 | id | 의뢰인 × 상대 | 조건 |
|---|---|---|---|---|
| 126 | c7 | `adele_pass` | 공증인 견습 아델레 × 14 우고 | 첫 피 |
| 129 | c3 | `pippo_smoke` | 피포 × 07 굴리엘모 | 몸통 유효타만 + 밀착에서 끝내기(30) |
| 131 | c5 | `gambler_tent` | 노름꾼 가스파로 × 13 마르치아 | 무장 해제 셋 |
| 137 | c4 | `orsola_moot` | 무용 교사 오르솔라 × 12 페루초 | 다리 · 스침도 |
| 143 | d3 | `hive_boar` | 체칠리아 × 09 멧돼지 | 받아 주기 여덟 |
| 149 | d2 | `dojo_zanobi` | 검술 사범 아고스티노 × 15 자노비(5단) | 대련 셋 |

- 머리 날 파일에서 뺀 줄(T409 ⑤): 131은 `bet_head_pre_hand` · `bet_hand`, 137은 `legs_only_*` 셋. 나머지 넷은 뺄 줄이 없다.
- **테스트**: `tests/score_script_tests.gd`(T490 `ROW_COUNT` 297 · `KIND_COUNT` 12), `tests/swap_mod_tests.gd`(`R09F_FILES` 여덟), `tests/disarm_tests.gd`(`T530_FILES` 열넷), `tests/chain_tests.gd`(`ONE_OFFS` 33), `tests/counter_art_tests.gd`, `tests/stage_tests.gd`, `tests/provoke_tests.gd` · `sequence_tests.gd` · `timed_tests.gd`(의뢰 트리 205), `second_` · `seventh_` · `ninth_opponent_tests.gd`, `tests/story_tables.gd`(`PAIRED` 15줄 — 아래 3번 ①), 골든 `tests/golden/story_walk_500.txt`(126일차부터).
- **문서**: `docs/DECISIONS.md`(2989~2998 + 실행 줄) · `docs/rules/commissions.md`(한 번뿐인 판 단락 · R09f 여덟째 · 무장 해제 판 목록) · `docs/story/characters.md`(의뢰인 여섯 · 상대 여섯의 "나오는 판" 줄, 아고스티노 S2 · S3 · 자노비 S2 줄의 한 구절) · `docs/BACKLOG.md`(113c-5 닫음, 113d-1~5) · `docs/plans/097-act2-roadmap.md`(113d 줄) · `docs/HANDOFF_BOARDS.md`(판 S-L-5 덧물음 ㄹ ㅁ ㅂ) · `docs/PROGRESS.md` · `docs/plans/113d-once-boards-121-150.md`(실행 줄) · `CLAUDE.md` 9장 ① 한 구절 · `docs/HANDOFF.md` · `docs/HANDOFF_HISTORY.md` · 이 보고서.

## 2. 직접 실행해서 확인한 것 / 확인 못 한 것

- C1의 첫 확인에서 T404 ② · T198 ②가 떨어졌고 `PAIRED` 세 줄로 고쳤다(아래 3번 ①). C2 뒤 `check -Long` **OK**(k1-5270d5b — tests ALL PASS 403 · 걷기 골든 넷 same · storylong OK 3000 · UI 82 same). 마지막 `check -Full -Long` **OK**(k1-0158200 — tests A 105 · B 118 · C 150 · D 95 · S1 5 · S2 4 = 477 ALL PASS, 걸음 · 골든 넷 same · 상대 57 · 패턴 154 · UI 189 · storylong OK 3000).
- **골든**: `tests/golden/story_walk_500.txt`만 다시 썼다(golddays first 126 · last 500 · keys 383 · other 0, 126일차 앞 다름 0). 100일 골든 셋 · OLD14는 그대로다.
- **걷기**(V0 f790910 → C1 뒤): `walkratio2,<손>,121-150` always 12/90(13%) → **18/90(20% — 여유 0)** · half 13 → 19(21%) · halfb 13 → 19 · fail 13 → 19 · failhurt 13/60 → 19/60 · declinekey 11 → 17(19%). `walkratio2,always,125-175` 15/153 → 21/153 · `88-135` 27/144 → 30/144 · 91-120은 그대로(18/90). `walkgap2,<손>,125-175`: half · halfb · fail · failhurt 6(134) → **4(155)** · always 4(141) → 4(155) · declinekey 4(134) → 4(155). `walkgap2,<손>,121-150`: half · halfb 6(134) → 3(134) · always 4(141) → 3(146). 남은 4일 빈 날은 155일차부터다(창 밖 — 114의 바탕). `walkchap` · `walkqueue` · `walkknot` · `bandact` · `bandend`는 V0과 같고 `walksum`의 delayed · deferred도 같다(소지금만 다름 — always 75286 → 75405). `walkfoe,always,99-198`: 06 40 → 38 · 02 39 → 37 · 12 31 → 32 · 07 29 → 30 · 13 16 → 17 · 15 12 → 13 · 09 1 → 2 · 05 19 → 18. `walkfoeweek2` 최대 5(06, 99일차 — 그대로).
- **작업 0 ⑧(BACKLOG 113c-5)**: 갈래 (나). 걷기 손 `half`는 `tests/story_walk.gd` 228행 `settled % 2`(치른 판 수의 짝 · 홀)로 해냄을 정해서 113c가 판 일곱을 더하자 열쇠 판의 차례가 뒤집혔다. 날 자리 탓이 아니다. 113d 뒤에도 `walkchap`은 손 여섯 모두 V0과 같다(always purse 108 · league 136, half 120 failed · 142 failed, halfb 120 · 142 kept). 113c-5를 닫았다(결정 2997).
- **봇**(60판, `-Tier last`):
  - ⓐ `pippo_smoke`(07 7단): 아는 손(`-CloseFinish -FinishReact 0.25`) 평균 71.4초 · 100점 60/60 · 덧조건 감점 0. 모르는 손 평균 70.7초 · 60판 모두 70점(감점 30).
  - ⓑ `dojo_zanobi`(15 5단, `-Finisher off`): 평균 80.7초 · 100점 60/60. `-Miss 0.1` 손은 평균 61.2초 · 패배 40 · 조건 종료 20 · 100점 20 · 부분 24 · 0점 16 · 평균 충족 47.9.
  - ⓒ `gambler_tent`(13 6단): 읽는 손 평균 28.7초 · 조건 종료 55 · 패배 5 · 100점 55 · 평균 충족 94.0. 모르는 손(`disarm_naive`) 100점 2 · 부분 57 · 평균 충족 74.6.
  - 126 · 137 · 143은 재지 않았다(같은 짝 `relic_1` · `relic_2`와 같은 부위 조건 꼴이 이미 서 있음 — 2995).
- **열쇠 · 상한**: T404 둘인 열쇠 12 → 15(`first_blood` × 14 · `hold` × 09 · `disarm` × 13 — 셋째는 못 선다). T559 ⑥ 07 × 밀착이 `veteran_1` + `pippo_smoke`로 상한 2에 닿았다.
- **꼬리 창의 남은 자리**(tech 검산): `tail_c7` 112 · `tail_c3` 108 · 115 · 122 · 136 · `tail_c5` 110 · 117 · 138 · `tail_c4` 109 · 123 · `tail_c2` 135(안 씀) · `tail_c6` 104, `tail_d2` · `tail_d3`은 156 · 157 등.
- **합친 수**(다음 판의 바탕): T490 `ROW_COUNT` 297 · `KIND_COUNT` 12 · 의뢰 트리 205 · `day_schedule.tres` `load_steps` 330(tales 147) · `R08E_FILES` 17 · `R09F_FILES` 8 · `T530_FILES` 14 · `ONE_OFFS` 33 · `PAIRED` 15줄 · 테스트 477 · UI 189 · 패턴 154 · 상대 57.
- **확인 못 한 것**: 창에서의 손맛(여섯 판이 맛인가 답답한가 — 판 S-L-5 덧물음 ㄹ ㅁ ㅂ, 사용자). playtester는 돌리지 않았다. 사연의 글자 넘침은 T601 · T117로만 보았다(창에서 눈으로 보지 않음).

## 3. 계획과 다르게 한 부분과 이유

1. **`tests/story_tables.gd` `PAIRED`에 세 줄**: 계획 C1b 표에 없던 표다. `adele_pass`+`relic_1` · `hive_boar`+`relic_2` · `gambler_tent`+`wedding_1`(결정 번호 2990)을 메인이 더했다 — T404 ②와 T198 ②가 첫 확인에서 떨어져서다(둘인 열쇠 12 → 15). 검토는 거치지 않았다.
2. **`gambler_tent`의 무장 해제를 그대로 두었다**: 봇 길이(읽는 손 평균 28.7초)는 계획이 옮긴 069의 띠(60~120초)보다 짧다. 그 띠는 무장 해제 여섯의 장 판 것이고, 같은 꼴(셋)인 `inn_3`이 25.9초 · 100점 53으로 서 있어(112b 보고서) **메인이 무장 해제를 그대로 두었다**(해냄 55/60 ≥ 36 · 시간 초과 0 · 모르는 손 100점 2/60). 계획의 글자대로면 대체(몸통 스침도) 자리다 — 사용자가 뒤집을 수 있다(BACKLOG 113d-2).
3. **대련 띠를 옮기지 못했다**: 2995 ⓑ는 `purse_tomaso`(105)의 봇 줄을 옮기라 했으나 105는 대본 채점 줄로만 보아 봇 기록이 없다. 깨끗한 손의 수(평균 80.7초 · 100점 60/60)로 판정했고 사다리는 타지 않았다. 놓치는 손의 수는 BACKLOG 113d-1.
4. 판 S-L-5의 덧물음 글자: 계획 C3은 (ㄷ) (ㄹ)이라 적었으나 113c가 (ㄷ)까지 써서 (ㄹ) (ㅁ)으로 적고, `gambler_tent`의 물음 (ㅂ)을 더했다.

검토: 2회. 1회차 v1 — design REVISE D1(149 `dojo_zanobi`가 아고스티노 S3의 법도 구절과 자노비의 한 번의 놀라움을 미리 씀) · tech REVISE T1(무장 해제 × 13 열쇠는 `wedding_1`이 이미 하나 — INFO 기대값) → 메인이 v1.1로 반영(D1은 갈래 (나): 짝은 그대로, 자노비는 끝까지를 고집한 채로 · 법도 구절을 뺌. 비차단 둘 — `adele_pass` "제 이름이" · 126 날 파일은 `tail_c7`을 베낌). 2회차 — design APPROVE · tech REVISE 신규 T2(인물 노트에 적을 때 백틱 안은 경로 꼴 — T425) → 메인이 통과 조건대로 v1.2, 셋째 검토 없음.

## 4. 사용자가 결정해야 할 것

**막는 것 없음.** 아래는 알림이다(기본값으로 갔다).

1. **져 주기 0**(결정 2991 — 2981 그대로): 한 번뿐인 판은 목록 첫째라 T409 ⑥에 걸린다. 길은 BACKLOG 113c-1.
2. **피포 13일 · 체칠리아 18일 · 멧돼지 13일 · 페루초 21일 만에 다시 선다**: 다툼 · 무대 · 조건은 모두 다르다. 되풀이로 느껴지는지는 판 S-L-5 덧물음 (ㄹ).
3. **`gambler_tent`의 무장 해제를 계획의 띠 글자와 달리 두었다**(위 3번 2, BACKLOG 113d-2 — 뒤집을 수 있음. 뒤집으면 몸통 스침도). 판 S-L-5 덧물음 (ㅂ).
4. **`dojo_zanobi` — 놓치는 손의 패배 40/60**(BACKLOG 113d-1). 깨끗한 손은 60/60이다. 매서우면 `opponent_posture_max` 3 → 2. 판 S-L-5 덧물음 (ㅁ).
5. **늘 해냄 비율의 여유가 0**이다(121-150도 18/90 = 꼭 20%, BACKLOG 113d-4). 한 판이 걸러지면 20% 아래가 된다.
6. **2회차 신규 차단 T2를 셋째 검토 없이 반영했고, `PAIRED` 세 줄을 검토 없이 더했다**(테스트 통과로만 판정).
7. **16 디아만테 · 17 람베르토는 쓰지 않았고(2987), 새 종류는 여섯 가운데 하나**(밀착에서 끝내기 × 07 — 113c · d 열셋 가운데 셋, 23%).

## 5. 다음 작업 제안

**114**(로드맵 097의 114 줄 — 새 상대 로베르타(18): 100의 꼴 · 항구 의뢰소, 밀치기 줄 086c, 되풀이 판에 덧조건 · 덤 주문을 얹지 않음, 곁 114b). planner부터. 계획 번호가 바뀌는 자리라 마지막 `-Full -Long`과 HANDOFF 커밋 뒤 멈추고 `/clear`를 청한다. 바탕은 위 `walkgap2,<손>,125-175` 4(155일차부터)와 `walkfoe` 값이다.

---

- **라운드 수**: 검토 2회(셋째 검토 없음). **최종 판정**: `check -Long` OK(k1-5270d5b — tests ALL PASS 403 · 걷기 골든 넷 same · storylong OK 3000 · UI 82 same), 마지막 `check -Full -Long` **OK**(k1-0158200 — tests A 105 · B 118 · C 150 · D 95 · S1 5 · S2 4 = 477 ALL PASS, 걸음 · 골든 넷 same · 상대 57 · 패턴 154 · UI 189 · storylong OK 3000).
- **규칙 갈래에 알릴 파일**: 골든 `tests/golden/story_walk_500.txt`(126일차부터 — 100일 골든 셋은 그대로). 표 · 테스트 `tests/score_script_tests.gd`(T490 `ROW_COUNT` 297 — 합칠 때 다시 셈), 의뢰 트리 205(`provoke_tests` · `sequence_tests` · `timed_tests` — 합칠 때 다시 셈), `tests/swap_mod_tests.gd`(`R09F_FILES` 여덟 — 규칙 갈래가 이 표에 줄을 더했으면 손으로 합침), `tests/disarm_tests.gd`(`T530_FILES` 열넷), `tests/chain_tests.gd`(`ONE_OFFS` 33), `tests/counter_art_tests.gd`(`PORTRAITS` +6), `tests/stage_tests.gd`(+6), `second_` · `seventh_` · `ninth_opponent_tests.gd`, `tests/story_tables.gd`(`PAIRED` 15줄). 데이터 `data/day_schedule.tres`(날 여섯 자리 · 이야기 여섯 · `load_steps` 330 — 손으로 합침), 새 날 파일 여섯(`data/days/day_126` · `129` · `131` · `137` · `143` · `149`), 새 의뢰 여섯(`data/commissions/variants/`), 새 이야기 여섯(`data/tales/`). 덧조건은 밀착에서 끝내기 × 07(몸통 유효타만 위) 하나다 — T559 ⑥ 07 밀착 2(상한)라 규칙 갈래가 07에 밀착 판을 더하면 떨어진다. 같은 열쇠 둘: `first_blood` × 14 · `hold` × 09 · `disarm` × 13(T404 상한 — 셋째는 못 섬). 새 조건 타입 · `scripts/`는 0줄이다. R11r(사연 훑기)이 들어오면 여섯 사연을 그 도구로 다시 훑는다.
- **넘기는 것**: 114 — `walkgap2,125-175` 4(155일차부터 빈 날) · `walkfoe`의 07 · 12 늚(12 페루초는 103 · 116 · 137 머리 셋) · 07의 밀착은 상한 · 15의 문 없는 판은 118 · 149 둘 · 꼬리 창의 남은 자리(위 2번) · 같은 열쇠가 둘이 되면 `tests/story_tables.gd` `PAIRED`를 C1 표에 넣는다 · 대련 판의 봇 바탕은 이제 `dojo_zanobi`의 수. 11장 · 121 — `dojo_zanobi`(149)에서 자노비는 대련을 받아들이지 않고 끝까지를 고집한 채 세 번 꺾인다. 한 번의 놀라움과 아고스티노 S3("무너진 사람을 치는 건 싸움"으로 자노비의 판을 말림)은 그대로 그 계획들의 몫이다(`docs/story/characters.md`의 아고스티노 S2 · S3 · 자노비 S2 줄에 적음). 오르솔라 S2의 갈림(103) — `orsola_moot`는 문 없는 판이라 S2 결과를 말하지 않는다. 결과를 잇는 판은 문 달린 판(연계)의 몫이다. 3막 로드맵 — 져 주기를 한 번뿐인 판으로 세우지 못하는 틀(BACKLOG 113c-1)을 연계 판 쪽에서 푼다.
