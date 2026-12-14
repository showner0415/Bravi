# 계획 113b 보고서 — 둘째 꼬리 세트 `tail_d1~7`

2026-12-15, 가지 `story-113`, 작업 폴더 `C:\godot\bravi-096e2`. 공용에 안 듦 · push 안 함. 계획 `docs/plans/113b-second-tail-set.md` v2. 결정 2973~2978(다음 빈 결정 2979 · 다음 빈 테스트 T468).

## 1. 한 일

- **커밋**: 계획 v2 32b2195 · C1 035e818(데이터 · 테스트) · C2 1accb77(골든) · C3 문서(이 묶음).
- **데이터**: 새 `data/days/tail_d1~7.tres`(새 의뢰 0 — `tail_c`의 묶음을 새 차례로), `data/day_schedule.tres`(ext `td_1~7` · `load_steps` 297 → 304 · 139~518일차 꼬리 칸 `tc_` → `td_`), `data/days/day_140 · 145 · 150 · 154 · 159 · 163 · 168 · 171.tres`(머리 뒤 꼬리를 d7 · d5 · d3 · d7 · d5 · d2 · d7 · d3 차례로).
- **테스트**: `tests/story_tables.gd`(`TAIL_D_FROM` 139 · `CROSSOVER` 셋 — 결정 2978), `tests/long_frame_tests.gd`(T420 ② ④), `tests/week2_frame_tests.gd`(T189 ③ · T409 창 `[tails_d, 139, 245]` · `_act2_days_errors`의 `extra_flags` · 새 T467), `tests/chain_tests.gd`(T428 · T429), `tests/impact.psd1`(`hand-act2-tails` 글롭 `tail_d*`), 골든 `tests/golden/story_walk_500.txt`(처음 다른 날 139 · 열쇠 724, 100일 골든 셋은 그대로). 테스트 수 476 → 477.
- **`scripts/` · `data/commissions/` · `data/opponents/` 0줄.**
- **문서**: `docs/DECISIONS.md`(2973~2978 + 실행 줄) · `docs/rules/day-and-reputation.md` · `docs/rules/commissions.md`(한 구절씩) · `docs/story/characters.md`(자노비의 `dance_dawn` · 에밀리오의 `draper_proxy` · 가스파로의 `bet_witness` 괄호) · `docs/BACKLOG.md`(102-1 닫음, 113b-1 · 2 · 3) · `docs/plans/097-act2-roadmap.md`(113b · 122 줄) · `docs/HANDOFF_BOARDS.md`(판 S-L-5) · `docs/PROGRESS.md` · `docs/HANDOFF.md` · `docs/HANDOFF_HISTORY.md`(113a 끝 문단을 옮김) · `CLAUDE.md` 9장 ① 한 구절 · 이 보고서.

### 꼬리 일곱의 날별 표(결정 2974)

묶음: DD `dance_dawn`(15) · L `legs_only_*`(02) · DS `dance_shove`(07) · U `usurer_hand`(06) · V `first_blood_usurer`(03) · VX `usurer_exam`(03 / 13) · A `draper_apron`(07) · G `draper_gown`(01 / 12) · FB `first_blood`(01) · S `sister_hat`(06) · TM `throw_match`(01) · BH `bet_head`(07) · BHH `bet_hand`(07 / 14) · TB `throw_bet`(01) · F `feather_cut`(01) · M `milliner_hold`(06) · CM `clara_mask`(06 / 11).

| 파일 | 1 · 2 · 3(앞 셋) | 4 · 5 · 6 | 보는 앞 셋의 상대(문 열림 / 닫힘) | 139~198일차에 서는 날 |
|---|---|---|---|---|
| `tail_d1` | DD · BH · F | U · A · TM | 15 · 07 · 01 (DD 없는 갈래: 07 · 01 · 06) | 9 (141 … 197) |
| `tail_d2` | G · L · U | TB · M · TM | 12 · 02 · 06 / 01 · 02 · 06 | 9 (163 머리) |
| `tail_d3` | FB · BHH · S | DS · V · M | 01 · 14 · 06 / 01 · 07 · 06 | 8 (150 · 171 머리) |
| `tail_d4` | A · L · V | S · TB · F | 07 · 02 · 03 | 8 |
| `tail_d5` | G · CM · V | TB · L · TM | 12 · 11 · 03 / 01 · 06 · 03 | 8 (145 · 159 머리) |
| `tail_d6` | BHH · L · CM | VX · A · TM | 14 · 02 · 11 / 07 · 02 · 06 | 9 (139 포함) |
| `tail_d7` | DS · VX · F | TB · A · TM | 07 · 13 · 01 / 07 · 03 · 01 | 9 (140 · 154 · 168 머리) |

머리 날 여덟(결정 2976): 140 d7 · 145 d5 · 150 d3 · 154 d7 · 159 d5 · 163 d2 · 168 d7 · 171 d3.

어림(139~198일차 60일, 보는 앞 셋의 날 수): 06 43 → 14 · 15 0 → 9 · 03 14 → 14 · 07 41 → 26 · 02 31 → 26 · 01 8 → 23 · 12 18 → 17 · 13 9 → 9 · 14 8 → 17 · 11 0 → 17.

### 걷기 표 — `walkfoe,<손>,99-198`(바탕 → 113b)

| 상대 | 손 | 바탕 → 113b |
|---|---|---|
| 06 | always / half / halfb / declinekey / fail / failhurt | 71 → 42 / 70 → 42 / 71 → 41 / 71 → 42 / 70 → 40 / failhurt → 40 (통과선 −10, 어림 ~42) |
| 15 | always / half / halfb / declinekey / fail / failhurt | 2 → 11 / 2 → 11 / 3 → 12 / 4 → 13 / 3 → 12 / failhurt → 12 (통과선 +4, 어림 ~11) |
| 03 | always / half | 27 → 27 / 26 → 26 (상한 +6) |
| 07 | always / half | 29 → 28 / 28 → 26 (바탕 이하) |
| 01 | always / half | 15 → 30 / 17 → 32 (어림 +6 안) |
| 11 | always / half | 2 → 19 / 2 → 18 |
| 14 | — | 14 → 23 |
| 02 | always / half | 45 → 40 / 44 → 40 |
| 12 | — | 32 → 31 |
| 05 | always / half | 26 → 20 / 28 → 22 |
| 04 | — | 15 → 7 |
| 13 | — | 16 → 16 |

가장 많은 상대는 06 42 · 02 40(41 — fail)로 문턱 60 안. `walkfoeweek2` 최댓값 5(06, 99일차 창 — 139 앞), 손 여섯 모두 ≤ 6. 띠: `bandact,<손>,2`의 6장 첫날(always 80 · half 95 · halfb 98 · fail · failhurt 115 · declinekey 82) · 8장 첫날(136 · 139 · 142 · 172 · 172 · 141)이 113a의 로그와 글자까지 같고, `walkknot,always` 168(15) · 171(16)도 그대로.

### 골든

`tests/golden/story_walk_500.txt`만 139째 줄부터 다르다(처음 다른 날 139 · 열쇠 724). 100일 골든 셋(42 · 100 등)은 same. `check -Long`(k1-2222c39) 골든 넷 same · storylong OK 3000.

### 규칙 갈래에 알릴 파일

- 이 가지가 고친 공용 파일: `tests/week2_frame_tests.gd`(`_act2_days_errors`의 셋째 인자 · T189 ③의 `tail_d` 갈래 · T409 창 · 새 T467), `tests/long_frame_tests.gd`(T420 ② ④), `tests/chain_tests.gd`(T428 · T429), `tests/story_tables.gd`(`TAIL_D_FROM` · `CROSSOVER`), `tests/impact.psd1`, `data/day_schedule.tres`(`load_steps` 297 → 304), `docs/rules/commissions.md` · `day-and-reputation.md`. 합칠 때 다시 셈: `load_steps` 304, 테스트 수 477.
- `tail_d`는 1막 되풀이 판 파일을 그대로 싣는다. 규칙 갈래가 그 판의 조건 클래스나 부위를 바꾸면 T466 · T467(이웃 같은 틀)이 `tail_d`에서 걸릴 수 있다. 덧조건 · 덤 주문을 얹는 것은 이 가지의 2963(되풀이 판에 얹지 않음)과 부딪힌다.

## 2. 직접 실행해서 확인한 것 / 확인 못 한 것

- C1 `check`(k1-9c91be7): tests ALL PASS · UI 79 same · 골든 42 · 100 same · `storygold500`만 DIFF(139째 줄).
- C2 `check -Long` OK(k1-2222c39): tests ALL PASS · 골든 넷 same · storylong OK 3000. 골든 폴더 통째 베낌 뒤 `RESULT: OK`(차례 `story113b`).
- 마지막 `check.ps1 -Full -Long` OK(k1-4b135f6 — tests 477 ALL PASS · 골든 넷 same · storylong OK 3000 · 상대 57 · 패턴 154 · UI 189). 첫 부름은 T423 실패(인물 노트의 자노비 줄에 백틱으로 적은 꼬리 파일 이름을 판 경로로 읽음) — 글자를 풀어 써 고친 뒤 OK.
- 걷기 `walkfoe,99-198` 손 여섯 · `walkfoeweek2` · `bandact` · `walkknot`(위 표).
- **확인 못 한 것**: 창에서의 손맛 — 꼬리가 덜 지루한가(판 S-L-5 ②, 사용자).

## 3. 계획과 다르게 한 부분과 이유

1. **T238 표 세 줄(결정 2978)**: `dance_dawn`이 `tail_d1`에 서며 15(자노비)가 되풀이 상대가 되어 T238(장 · 연계 이야기의 되풀이 인물은 까닭 목록에)이 실패했다. `CROSSOVER`에 `circuit_prudenza` · `league_serafina` · `letter_4`(상대 15) 세 줄을 더했다(2562와 같은 꼴, 계획이 놓친 것).
2. **골든 걸음**: 작업 6의 ⓐ가 `story_walk_500.txt` 하나만 베끼게 적혀 `golden_day_diff.ps1`이 나머지 셋을 "missing file"로 쳐 `RESULT: EARLY`가 났다(verifier가 골든을 되돌림). 골든 폴더를 통째로 베껴 다시 돌려 `RESULT: OK`. 다음 계획의 골든 걸음은 "골든 폴더 전체를 베낀다"로 적는다.
3. 계획의 "바탕 18abeb0" 위에 계획 커밋이 먼저 섰다.

받아들인 한계(design 2회차): 연계 문 넷이 다 닫힌 갈래에서는 07 · 01이 앞 셋에 이레 다섯(새 의뢰 0의 범위에서 산술로 못 줄임), `circuit_prudenza`를 거절해 `dance_dawn`이 빠진 갈래에서는 06이 d1 → d3 사흘 이어 섬.

비차단 제안(BACKLOG): **113b-1** `draper_proxy` · `bet_witness`의 꼬리 자리(다음 꼬리 세트 122 또는 124) · **113b-2** `feather_cut`이 고리 d7 → d1에서 이틀 이어 앞 셋에 섬 · **113b-3** `dance_shove`가 `knot.dojo`에서 05로 바뀌는데 표 · 검산 ⑦ · T467 ④의 OPEN은 07로만 셈.

검토: 2회. 1회차 design REVISE(D1 — 06이 빠진 자리를 03이 메움) · tech REVISE(T1 — d2 · d4가 T409 ③에 걸림, T2 — C1에서 storygold500이 돎 · impact.psd1 글롭) → 새 planner가 v2로 → 2회차 둘 다 APPROVE.

## 4. 사용자가 결정해야 할 것

없음(막지 않음). 알림: 판 S-L-5의 저장 150 · 164 · 165일차는 이제 `tail_d`를 보니 113b 뒤에는 다시 만들어 쓴다 · 물음 ②(꼬리가 지루한가)는 둘째 세트를 두고 묻는 것이 된다(지루하면 113b2).

## 5. 다음 작업 제안

113c(한 번뿐인 판 91-120, 7판 — planner부터) → 113d → 114. 113c의 머리 날이 139~150일차에 서면 그날 꼬리는 `tail_dK`(2976의 꼴)이고, 141 · 148일차(d1)는 피한다. 계획 번호가 바뀌니 `/clear` 뒤 "계획 계속 진행해줘".
