# 보고서 130 — 2막 막간

- 날짜: 2026-12-24 · 가지 **`story-130`**(바탕 `story-129` f3563629) · 작업 폴더 **`C:\godot\bravi-story120d`**
- 계획: `docs/plans/130-act2-interlude.md` v2 · 결정 3177~3192(다음 빈 결정 **3193**, 다음 빈 테스트 **T482**)
- 검토: 2회. 1회차 design REVISE(D1 실비오의 무장 해제가 넷째 · D2 스침도 부위 판 몰림) · tech REVISE(T1 T440 [⑤]의 이야기 자리) → 새 planner v2 → 2회차 design APPROVE · tech APPROVE. 남은 차단 0.
- 커밋: 계획 88456521 · C1 788bf32b · C2 21d92dc1 · C3 문서(이번). 공용에 안 듦 · push 안 함.

## 1. 한 일

판 열하나(의뢰 파일 열셋 · 이야기 열셋 · 날 파일 열).

| 날(늘 해냄) | 파일 | 의뢰인 × 상대 | 조건 |
|---|---|---|---|
| 221 | `variants/adele_agostino_kept` · `_failed` · `_declined` | 아델레 × 05 아고스티노 7단 | 차례 — 칼 든 팔 스침 → 몸통 유효타(보수 55 · 팁 25, 문 `story.end.unended.<끝>`) |
| 229 | `chains/debt_1` | 프루덴차 × 03 로렌초 8단 | 받아 주기 여섯 |
| 231 | `variants/nella_dyke` | 넬라 × 10 바스티아노 | 첫 피 + 찌르기 금지(문 `knot.dyers`) |
| 233 | `chains/fair_1` | 마테오 × 07 굴리엘모 8단 | 칼 든 손 스침도 |
| 236 | `chains/debt_2` | 프루덴차 × 08 코르넬리아 | 다리 스침도 |
| 238 | `variants/silvio_weights` | 실비오 × 04 세라피나 6단 | 받아 주기 다섯 |
| 239 | `chains/fair_2` | 마테오 × 02 브루노 9단 | 대련 세 번(자세 3 · 1) |
| 240 | `variants/benedetto_yard` | 베네데토 × 17 람베르토 | 몸통 스침도 |
| 243 | `chains/debt_3` | 프루덴차 × 16 디아만테 5단 | 칼 든 손 유효타만 |
| 246 | `chains/fair_3` | 마테오 × 18 빈첸차 5단 | 첫 피(끝 — `knot.fair` · `fair_kept`) |
| 248 | `chains/debt_4` | 프루덴차 × 11 로산나 6단 | 무장 해제 세 번(끝 — `knot.debt` · `debt_kept`) |

- 파일(위 열셋은 `data/commissions/` 아래): `data/tales/` 열셋(같은 id) · `data/days/day_229` · `231` · `233` · `236` · `238` · `239` · `240` · `243` · `246` · `248` · `data/day_schedule.tres`(`load_steps` 454). `scripts/` · `data/opponents/` 0줄.
- 테스트 · 도구: 새 T481(`week2_frame_tests.gd`), `chain_tests` · `counter_art_tests` · `disarm_tests` · `overlay_tests` · `score_script_tests` · `sequel_tests` · `stage_tests` · `story_tables` · `story_tests` · `swap_tests` · `long_frame_tests` · `provoke_tests` · `sequence_tests` · `timed_tests` · 상대별 목록 테스트(`second` · `third` · `fourth` · `fifth` · `seventh` · `eighth` · `tenth`) · `impact.psd1` · `story_walk.gd`(창 `241-270`) · `tests/golden/story_walk_500.txt`.
- 문서(C3): `docs/DECISIONS.md` 3177~3192 · `docs/story/characters.md` · `characters-audit.md` · `docs/rules/commissions.md` · `docs/BACKLOG.md` · `docs/PROGRESS.md` · 계획 머리 한 줄 · 로드맵 097 · `docs/HANDOFF.md` · `HANDOFF_HISTORY.md` · `CLAUDE.md` 9장 · 이 보고서.

### 합친 수

tests **506**(A 108 · B 140 · C 154 · D 95 · 통계 9) · `ROW_COUNT` **434** · 의뢰 트리 **266** · 상대 18 · UI 208 · 장 11 · `ONE_OFFS` **54** · `GATED_ONE_OFFS` +1(`nella_dyke`) · 일정 `load_steps` **454** · `R08F_SWAPPED` **21** · `R08E_FILES` +1(`nella_dyke`) · `T530_FILES` +1(`debt_4`) · `PORTRAITS` +9 · `NO_PORTRAIT` +4(`debt_1~4`).

## 2. 직접 실행해서 확인한 것 / 확인 못 한 것

- **끝 확인**: `check -Full -Long -UntilDone` `CHECK: OK` 열쇠 **k1-364a7b0**(C2 트리) — tests 506 ALL PASS · smoke · counter · storygold 42 · 100 · 500 · storylong 3000 · opponent 57 · pattern 167 OK · UI 208(`select-story`만 다름 — 새 판 때문).
- C1의 첫 check는 실패 열셋(표에 새 판을 안 적음 열 · 3번의 ② ③ ④)이었고 고친 뒤 통과.
- **봇**(60판씩, 띠 평균 ≤ 120초 · 시간 넘김 ≤ 6 · 100점 ≥ 36 — 모두 띠 안, 사다리 · 대체 0, 시간 넘김 모두 0):

| 판 | 상대 · 단 | 인자 | 평균 | 100점 | 덧 |
|---|---|---|---|---|---|
| 손님 판 | 05 · 7 | `-Habits -Counter arm` | 89.3초 | 60 | |
| `debt_1` | 03 · 8 | `-Patient` | 78.5초 | 53(진 판 7) | 참지 않는 손 100점 20 · 부분 34 |
| `silvio_weights` | 04 · 6 | `-Patient` | 74.2초 | 60 | 참지 않는 손 100점 34 · 부분 26 |
| `debt_4` | 11 · 6 | `-Guard parry -Jitter 0.15 -Counter disarm` | 26.1초 | 53(진 판 7 · 부분 5) | |
| `fair_3` | 18 · 5 | 기본 | 64.7초 | 56(진 판 4) | |
| `fair_2` | 02 · 9 | `-Finisher off` | 57.9초 | 60 | |

- **걷기**(W 표 — `check -Long`의 storylong):

| 줄 | 129 | 130 |
|---|---|---|
| `walkratio2` 211-240(always · half · halfb · declinekey · fail /90, failhurt /60) | 11 · 12 · 11 · 10 · 12, 12 | **19** · 20 · 19 · 18 · 19, 19 |
| `walkgap2` 211-240 | — | always · half · halfb 2 · declinekey · fail · failhurt 4 |
| `walkratio2` 241-270(새 창) | 없음 | always · half · halfb · declinekey 3 /90, fail 7 /90, failhurt 7 /60 |
| 손님 판이 선 날 | 없음 | always 221 · half 224 · halfb 221 · declinekey 225 · fail · failhurt 269 |
| `walkknot,always` | 129 값 | 그 위에 `fair` 246 · `debt` 248(always 매듭 22) |
| 11장(첫날 → 끝 날) | 같음 | always 220 kept 220 · half 220 → 223 · halfb 220 → 220 · declinekey 220 → 224 declined · fail · failhurt 262 → 268 failed |

- **골든**: `story_walk_500`만 다시 씀 — 221일차부터 달라짐(늘 해냄 손에 손님 판 221). 100일 골든 셋 · OLD14 · 이벤트 · 결투 골든 그대로.
- **확인 못 한 것**: 창에서의 플레이(playtester 안 부름) · 손맛(사용자 — 판 S-L-6). 대체 판 `debt_2`의 봇 값.

## 3. 계획과 다르게 한 것과 이유

1. **`debt_2`: 대련 × 08 → 다리 · 스침도 × 08**(자세 7 · 3). 대련 × 08은 `ferry_3` · `swarm_customs`가 이미 둘이라 셋째 단위 — 3185의 대체 규칙(`lastsheath_1`과 `PAIRED`). 사연 둘째 문단 · 해냄 · 부분 한마디를 메인이 다시 씀. 그 때문에 스침도 부위 판이 233 · 236 · 240 셋(이틀 내리는 없음), 대련은 239 하나. 봇 ⓒ는 재지 않음(같은 꼴 `lastsheath_1`이 띠 안).
2. **`nella_dyke`에 문 `knot.dyers`**(결정 3191, 메인이 대신 고름): 문 없는 판이면 바스티아노가 231일차 머리에 서서 T237 · T407 [③](장의 열쇠 상대는 장보다 먼저 만난다 — scar 46 · edict 60 · rite 164)가 깨진다. `ONE_OFFS` 55 → 54, `GATED_ONE_OFFS` +1. 염색장 연계를 못 맺은 손에는 안 선다.
3. **T168 [③]이 짝 표(`PAIRED`)에 적힌 겹침을 받음**(3192): `fair_2`(대련 × 02)가 `return_hatter`와 조합이 같음. 짝 표에 없는 겹침은 그대로 실패.
4. **보수 60 → 55 다섯**(`debt_4` · `fair_3` · 손님 판 셋) — T145(법정 대리 의뢰의 60이 가장 높다) · 로드맵 L-14 "막간 손님 판 보수 55".
5. 손님 판 셋의 둘째 문단에 "몸통은 먼저 스쳐도 흠이에요." 한 문장(T514 ③ — 차례 판의 금지 낱말).
6. `PAIRED`는 계획의 넷이 아니라 아홉 줄(계획이 몰랐던 겹침 셋: `fair_1` · `fair_3` · `benedetto_yard`).
7. `chain_tests.gd` `_chain_errors` [①]의 창 상한 240 → 250, `CROSSOVER` 네 줄, `R08F_SWAPPED` 18 → 21(손님 판 셋 — T526), `debt_4`의 T490 못 미침 줄은 "피 먼저 → 60"(`widow_1` 꼴).
8. 걷기 `walkgap2,declinekey,211-240`이 4(계획 기대 3 이하 — 열쇠 거절 손은 220부터 나흘, 손님 판이 225에 섬). BACKLOG 130-3.
9. `golden_day_diff.ps1 -MinDay 221`이 첫 다름을 220으로 찍어 `RESULT: EARLY` — 줄을 직접 견주니 221일차 줄 하나부터 다름(도구의 날 세기 한 칸). BACKLOG 130-4.

## 4. 사용자가 결정해야 할 것

막는 것은 없다.

- **판 S-L-6(131)의 덧물음 넷**: ① 막간 손님 판(6장 열쇠와 같은 짝)이 2막을 닫는 판으로 읽히나 ② 프루덴차의 "한 줄만 남았다" · 마테오의 "대리인 칸은 비우고요"가 3막을 기다리게 하나 ③ 스침도 부위 판 셋(233 손 · 236 다리 · 240 몸통)이 같은 판으로 느껴지나 ④ 아델레가 210 · 221에 열하루 사이로 서는 것.
- **알림 — 프루덴차 그림 없음**: ㉨ 넷이 `NO_PORTRAIT`(곁 106b를 합칠 때).
- **가지 합침의 때**: `story-130` → `story-120`, Codex 127 · 128 · `duel-126`과의 차례(129에서 넘어온 물음 그대로).
- **3막 번호 띠**: 131이 끝날 때.

## 5. 다음 작업 제안

- **131 — 2막 점검**: `/clear` 뒤 새 planner부터.
- 곁: 프루덴차 그림(106b)의 합침.
