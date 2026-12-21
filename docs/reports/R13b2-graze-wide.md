# 보고서 R13b2 — 스침 감점 넓히기 (2026-12-21)

계획 `docs/plans/R13b2-graze-wide.md` v1.2 · 가지 `R13b2-graze-wide`(`R13b-same-foe` 위) · 결정 5415~5419 · T587 · 커밋 계획 v1.1은 R13b 문서 커밋 `8f65128`에 함께 → C1 `2bc6511`(ㄱ + ㄴ + 계획 v1.2) · `scripts/` 0줄

## 1. 한 일

- 스침 감점 10(`graze_penalty`)을 31일 뒤 지정 부위 판 **다섯**에 켬: `variants/saffron_hand`(31일차) · `variants/usurer_hand_s1_done`(32일~ 되풀이) · `chains/veteran_2`(41) · `variants/dance_shove_s1_done`(34~) · `chains/lace_2`(42). 판마다 사연 한 문장("스치기만 해도" · "스치지도") · 부분 한마디("베었" → "건드렸").
- **`chains/appeal_2`(42일차 · 몸통)는 끔**: 몸통만 찌르는 손 `r13b2appeal`(페루초 단 2) 100점 24/60 · 평균 충족도 92.8로 문 30/60 미달(판당 팔 스침 0.72, 밖 스침이 난 판 36/60 — 가운데 줄 찌르기가 팔에 닿는 것은 손이 고를 수 없다). 계획 D5 끝줄대로 되돌림(`.tres` diff 0).
- **`veteran_2`의 종 80 → 55초**: 다리만 스치는 손 `r13b2vet2`(로산나 단 5)가 평균 52.4초로 옛 길(`r11r2lenvet2` 79.4초)보다 27초 빠르다(계획의 어림은 반대로 느려져 종 ≈ 100). `PATH_LEN`을 새 손으로 고치면 q 1.53이 T573 띠 1 천장 1.10을 넘어 `floor5(1.05 × 52.4)` = 55로(ceil5가 아닌 까닭: 60이면 q 1.145). `PATH_LEN["veteran_2"] = [52.4, 5, "r13b2vet2"]`, T490 "늦음" 줄 시각 100 → 80.
- 시험: T587(`twin_alarm_tests.gd` `R13B2_BOARDS` 다섯), `LAZY_A_PERFECT` 34 → 32 · B 27 그대로, T490 줄 다섯(`ROW_COUNT` 202 → 207) · 해냄 줄 등의 스침 부위를 지정 부위로, `overlay_tests`(saffron · veteran_2) · `pool_mod_tests`(lace_2)의 `graze` 칸, `swap_mod_tests`는 단언 꼴만(`row.get`), 되풀이 사본만 켜는 칸 `graze_copy`(`tests/story_tables.gd`의 `dance_shove` · `usurer_hand` 묶음 줄 + `tests/character_tests.gd` `same_problems` — 칸이 있을 때만 서명에서 `graze_penalty`를 빼고 사본 == 칸 값 · S0 == 0을 따로 단언, T426 자기 시험 어김 열둘 → 열셋).
- 도구: 봇 걸음 여덟 `r13b2saffron` · `r13b2usurer` · `r13b2vet2` · `r13b2appeal`(재는 도구로 남김) · `r13b2saffronarm` · `r13b2usurerarm` · `r13b2shove` · `r13b2lace2`.
- 검토 2회: 1회차(v1.1) design APPROVE · tech APPROVE, 구현 ㄱ 뒤 실측으로 전제가 달라져 메인이 D5를 v1.2로 고침 → 2회차 design APPROVE · tech APPROVE.
- 문서: `docs/DECISIONS.md`(5415~5419) · `docs/PROGRESS.md` · `docs/HANDOFF.md` · `docs/BACKLOG.md`(R13b2-1~7) · `docs/rules/commissions.md`(지정 부위 밖 스침 감점 한 줄 · `veteran_2` 종 55초) · 이 보고서.

## 2. 확인한 것 / 못 한 것

- ① check OK `k1-0ff366e`(ㄱ 뒤 — UI 171장 전부 same, 조건 글 장도 안 바뀜).
- ② 봇 아홉 → 종 55 임시 재기 → ㄴ 뒤 `check -Long` OK `k1-5ed2f39`(tests 전부 PASS, storygold · 100 · 500 · storylong same, `walkpin` 1-7 · 8-30 · 1-30 전부 SAME — `MIX_PINS` 안 고침, UI 171 same). INFO 줄 31-90 창: 평범한 판 `plain` 106 → 71 · `twin_a` 23 → 13.
- ③ `-Full` OK `k1-5ed2f39`(같은 트리 — 통계 층까지 전부 PASS). R13d의 믿는 바탕.
- 못 한 것: 창에서의 손맛(되풀이 판 · 종 55초) — 판 R18에서 사용자가. design 1회차의 비차단 제안 "버릇 발동 수를 옛 길 · 새 길로 봇 표에"는 걸음에 `-Habits`가 없어 못 잼(BACKLOG R13b2-5). 사연 문단 글자 수는 따로 세지 않고 T117 · T601(쪽 수) PASS로 갈음.

### 봇 표(60판씩, `-Early 0.2`, 충실한 손 / 옛 팔 스침 손)

| 판 · 길 | 종 | 100점 | 평균 | 비고 |
|---|---|---|---|---|
| `saffron_hand`(단 6) 충실한 손 | — | 60/60 | 48.2초 | |
| `saffron_hand` 옛 팔 스침 손 | — | 0 | 48.6초 · 충족도 60.0 | 시간 손해 없음 |
| `usurer_hand_s1_done`(단 6) 충실한 손 | — | 60/60 | 45.1초 | |
| `usurer_hand_s1_done` 옛 손 | — | 0 | 41.5초 · 충족도 60.0 | +3.6초 |
| `dance_shove_s1_done` 충실한 손(= 옛 손) | — | 60/60 | 50.3초 | 시간 손해 0 |
| `lace_2` 충실한 손(= 옛 손) | — | 60/60 | 41.2초 | 시간 손해 0 |
| `veteran_2` 새 길 `r13b2vet2`(로산나 단 5) | 80 | 60/60 | 52.4초 | 종 80은 q 1.53 — T573 천장 밖 |
| `veteran_2` 새 길 | 55 | 42/60 | 충족도 91.0 | 감점 든 판 18 |
| `veteran_2` 옛 길 `r11r2lenvet2` | 55 | 0 | 79.4초 · 충족도 19.0 | 감점 든 판 54 |
| `appeal_2` `r13b2appeal`(페루초 단 2) | — | 24/60 | 충족도 92.8 | 문 30/60 미달 → 끔 |

## 3. 설계 문서와 다르게 구현한 부분과 이유

1. 켜는 판 여섯 → **다섯**(`appeal_2` 뺌 — 봇 문 미달, 계획 D5 끝줄).
2. `veteran_2`의 종이 늦춰지지 않고 **당겨짐**(v1.1의 어림과 반대 — 충실한 손이 더 빠름, v1.2).
3. T426 자기 시험에 어김 한 줄을 더함(tech 1회차 제안 — 열둘 → 열셋).
4. ㄱ · ㄴ을 한 커밋으로.

### 합칠 때

스토리 가지 `story-120`(2607fda)은 켠 판 다섯의 `.tres`를 안 고쳤다. `character_tests.gd` · `story_tables.gd` · `pool_mod_tests.gd` · `swap_mod_tests.gd`는 그쪽도 고쳐서 줄 단위로 합친다. 2막 판에 같은 잣대를 대는 일은 계획의 "스토리 갈래에게" 절(잣대 한 줄 · 그쪽 후보 판 스물둘)을 따른다.

## 4. 사용자가 결정해야 할 것

지금 막는 결정은 없음. 알릴 것 둘(둘 다 판 R18의 물음 후보 — 되돌리기 쉬움):

- `appeal_2`가 빠짐: 사연은 "다른 데는 건드리지 마시오"라 말하는데 스침 감점은 없다(BACKLOG R13b2-3 — 사연의 그 구절을 부드럽게 / 그 판에서만 팔 스침을 빼는 칸을 둠 / 그대로). 사용자 답 "사연이 받쳐 주는 판 전부"에서 빠진 판 하나.
- 41일차 `veteran_2`의 종 55초가 손에서 빡빡한가(BACKLOG R13b2-2).

판 R15 · R16은 "아직 — 열어 둔다"(열린 채).

## 5. 다음 작업 제안

R13d(가산 틀 "뜻대로 깎기" — planner부터 · 검토 둘 다, 결정 5420~ · T589~(T588은 R13g 몫), 입력: BACKLOG R13b-2 · R13b2-4 · R13b2-6와 "가산은 팁 상한을 올리는 통로" 메모).
