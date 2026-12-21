# 계획 119c — 한 번뿐인 판 묶음 ㄹ, 211~225일차 판 여덟 (2026-12-16)

계획 `docs/plans/119c-once-boards-211-225.md` v1.1(검토 라운드 2 — 1회차 design APPROVE · tech REVISE T1 "대련 시범을 3 · 1로 되돌리면 다시 재야 한다" → 메인이 v1.1로 반영, 2회차 tech APPROVE). 가지 `story-119`(작업 폴더 `C:\godot\bravi-096e2`, 바탕 a7525cb, 공용에 안 듦 · push 안 함). 계획 v1.1 e018e49 · C1 b3c645d · C2 3cc37af · C3 문서(이번). 결정 3096~3106(3096~3104 계획 · 3105 · 3106 실행에서 바뀐 것).

## 1. 한 일

- **C1 b3c645d — 데이터 · 표 · 걷기 창**: 새 파일 스물넷 — 의뢰 여덟(`data/commissions/variants/cecilia_drill` · `taddeo_tent` · `pippo_cap` · `cataldo_line` · `ottavia_seal` · `giovanna_inlaw` · `nofri_harvest` · `anselmo_measure`), 이야기 여덟(`data/tales/`의 같은 이름), 날 파일 여덟(`data/days/day_212` · `213` · `215` · `217` · `218` · `219` · `224` · `225`). `data/day_schedule.tres`(`load_steps` 406 → 422). 표와 테스트 열여섯 파일(아래 목록), `tests/story_walk.gd`의 `ACT2_RATIO_WINDOWS`에 `["211-225", 211, 225]` 한 칸.
- **C2 3cc37af — 봇 · 골든 · 걷기**: 봇 셋(60판), 골든 `tests/golden/story_walk_500.txt` 다시 씀(212일차부터 299줄), `check -Long`의 W 읽기.
- **C3 — 문서**: `docs/DECISIONS.md`(3096~3106 + 커밋 줄 + 실행 줄) · `docs/rules/commissions.md`(계획 119c 줄 · `R08E_FILES` 수 줄에 119부터 스물둘 · 119c부터 스물셋) · `docs/story/characters.md`(의뢰인 여덟 · 상대 여덟의 "나오는 판" 열여섯 줄) · `docs/story/characters-audit.md`(119c 줄) · `docs/BACKLOG.md`(119-1 · 119-5 닫음 · 119c-1~119c-4) · `docs/plans/097-act2-roadmap.md` 119 줄 · `docs/PROGRESS.md` · `docs/HANDOFF.md` · `docs/HANDOFF_HISTORY.md` · `CLAUDE.md` 9장 ① 한 구절 · 이 보고서.

**선 판 여덟**(날 · 꼬리 · 판 · 의뢰인 × 상대 그날 화면 단 · 조건 — 모두 `data/commissions/variants/`):

| 날 | 꼬리 | 판 | 의뢰인 × 상대 | 조건 |
|---|---|---|---|---|
| 212 | d2 | `cecilia_drill` | 체칠리아 × 10 바스티아노 3단 | 받아 주기 여섯(문 `knot.appeal`) |
| 213 | d3 | `taddeo_tent` | 타데오 × 12 페루초 6단 | 몸통 스침도 |
| 215 | d5 | `pippo_cap` | 피포 × 02 브루노 8단 | 모자 깃털 스침도(상대가 군모를 씀) |
| 217 | d7 | `cataldo_line` | 카탈도 × 16 디아만테 5단 | 대련 세 번, 자세 4 · 1(문 `knot.ferry`) |
| 218 | d1 | `ottavia_seal` | 오타비아 × 08 코르넬리아 7단 | 첫 피 + 찌르기 금지 25(새 종류 하나) |
| 219 | d2 | `giovanna_inlaw` | 조반나 × 07 굴리엘모 7단 | 무장 해제 세 번 |
| 224 | d7 | `nofri_harvest` | 노프리 × 11 로산나 6단 | 첫 피 |
| 225 | d1 | `anselmo_measure` | 안셀모 × 13 마르치아 6단 | 칼 든 손 스침도 |

**수(전 → 후)**

| 것 | 전 | 후 |
|---|---|---|
| 테스트 | 498 | 498 그대로(새 테스트 0) |
| `ROW_COUNT`(T490) | 388 | 404(대본 열여섯) |
| 의뢰 트리 | 243 | 251 |
| `ONE_OFFS` · `GATED_ONE_OFFS` | 46 · 11 | 52 · 13 |
| `T530_FILES` · `R08E_FILES` | 17 · 22 | 18 · 23 |
| `PAIRED` | 23줄 | 24줄(`[["draper_awning.tres", "nofri_harvest.tres"], 3099]`) |
| `NO_PORTRAIT` | 31 | 33(카탈도 · 노프리) · `PORTRAITS` +6 |
| `load_steps` | 406 | 422 |
| 상대 · 장 · UI | 18 · 10 · 202 | 그대로 |

2막 누적 새 종류 13/48 → **14/56(25%)**(3097 ③). `scripts/` · `data/opponents/` 0줄. 다음 빈 결정 3107, 다음 빈 테스트 T474.

변경 파일(`git diff --stat a7525cb HEAD`, C3 앞 — 코드 · 데이터 · 테스트 42개 · 961줄 더함 · 329줄 지움 + 계획 파일):

- 데이터: `data/commissions/variants/` 여덟 · `data/day_schedule.tres` · `data/days/` 여덟 · `data/tales/` 여덟.
- 테스트: `tests/boar_drive_tests.gd` · `chain_tests.gd` · `counter_art_tests.gd` · `disarm_tests.gd` · `eighth_opponent_tests.gd` · `overlay_tests.gd` · `provoke_tests.gd` · `score_script_tests.gd` · `second_opponent_tests.gd` · `sequence_tests.gd` · `seventh_opponent_tests.gd` · `stage_tests.gd` · `story_tables.gd` · `story_walk.gd` · `tenth_opponent_tests.gd` · `timed_tests.gd`.
- 골든: `tests/golden/story_walk_500.txt`(212일차부터 299줄, 앞 다름 0).
- 계획: `docs/plans/119c-once-boards-211-225.md`.
- 문서(C3): 위 한 일의 C3 목록.

## 2. 확인한 것 · 확인 못 한 것

**확인한 것**

- C1 `check -Long` 첫 판은 T407 · T404 · T198 · T227 · T252 다섯이 떨어졌고, 3105 · 3106과 `PAIRED` 글자 차례로 고쳐 ALL PASS.
- C2 `check.ps1 -Long` OK `k1-0094677`(tests ALL PASS · 걷기 골든 넷 same · UI 97 same).
- `-Full -Long`: `OK k1-4e01023`
- **걷기(W, `check -Long` `k1-0094677`)**:

| 줄 | 119 뒤 | 119c 뒤 |
|---|---|---|
| `walkratio2` 211-240 늘 해냄 · 반반 · 반반b · 열쇠 거절 | 2/90 | **10/90(11%)** |
| `walkratio2` 211-240 못 해냄 · 다친 손 | 4/90 · 4/60 | 12/90 · 12/60 |
| `walkratio2` 211-225(새 창) 손 여섯 | — | 모두 9/45(다친 손 9/30) |
| `walkgap2` 211-225(새 창) 손 여섯 | — | **모두 4** |
| `walkgap2` 211-240 늘 해냄 | 15 | 13(못 해냄 · 다친 손 6) |
| `walkratio2` 181-210과 그 앞 창 · `walkchap` · `walkknot` · `walkqueue` · `bandact` · `bandend` · `ending=` · `ch5=` · `walksum`의 `delayed` · `deferred` | — | V0과 같음(`walksum`은 돈 칸만 다름) |
| `walkfoeweek2` 최댓값 | — | 5(≤ 6) |

- **걷기 골든**: `story_walk_500`만 212일차부터 299줄이 바뀜(앞 다름 0), 100일 골든 셋 같음.
- **11장 앞 판 수**(121의 바탕): 192~219일차 사이 반반 손의 머리 판 **열일곱**(192 `draft_nino` · 196 `silvio_pepper` · 197 · 198 · 199 `lucia_remeasure` · 201 · 205 `beatrice_show` · 206 · 208 · 210 · 211 + 119c의 212 · 213 · 215 · 217 · 218 · 219). `walk,half,219`의 해낸 수 누적 칸은 42(로그의 넷째 칸 그대로).
- **봇 60판**(사다리 · 대체 · 3100의 되돌림 안 밟음 — 셋 다 띠 안):

| 판 | 손 | 평균 | 100점 | 그 밖 |
|---|---|---|---|---|
| `cecilia_drill`(받아 주기 여섯 × 10 3단) | 참는 손(띠) | 54.9초 | 60/60 | 시간 넘김 0 · 받아냄 채운 판 60(채운 시각 평균 10.0초) |
| `cecilia_drill` | 안 참는 손(보고만) | 49.7초 | 25/60 | 부분 35 · 평균 77.3 · 먼저 댄 칼 판당 0.65 |
| `cataldo_line`(대련 세 번 자세 4 · 1 × 16 5단) | 띠 | 50.8초 | 60/60 | 진 판 0 |
| `cataldo_line` | `-Miss 0.1`(보고만) | 54.3초 | 46/60 | 부분 8 · 0점 6 · 진 판 14 · 평균 80.8 |
| `giovanna_inlaw`(무장 해제 세 번 × 07 7단) | 읽는 손 `-Counter disarm`(띠) | 22.4초 | 57/60 | 진 판 3 · 시간 넘김 0 |
| `giovanna_inlaw` | 모르는 손 `disarm_naive`(보고만) | — | 9/60 | 부분 51 · 평균 81.9 |

  대련 자세 4 · 1은 띠 안이라 **4 · 1로 둔다**(BACKLOG 119-5의 결론 — 2막 대련의 기준으로 올릴지는 122 · 2막 점검 123, 122는 다시 시범하지 않음). 재지 않은 다섯(몸통 · 모자 · 칼 든 손 스침도 · 첫 피 + 찌르기 금지 · 첫 피 × 11)은 같은 꼴이 띠 안에서 섰다.

**확인 못 한 것**

- 손맛(판 S-L-6 덧물음 넷 — 4번).
- 그림 없는 의뢰인 둘(카탈도 · 노프리)이 색 도형으로 서는 화면의 어울림(116b).
- 새 UI 장은 없다(UI 202 바뀜 0) — 눈 판정 0.

## 3. 설계 문서와 다르게 구현한 부분과 이유

1. **문 둘 — `cecilia_drill`에 `knot.appeal`, `cataldo_line`에 `knot.ferry`**(결정 3105): 계획은 여덟 모두 문 없음이었으나, 장의 열쇠 상대인 10 · 16을 문 없는 판으로 하루 머리에 세우면 T407 ③(장의 `min_day`가 열쇠 상대의 처음 서는 날 + 1 이상) · T252(바스티아노는 장 · 이야기로만 선다)에 걸렸다. 117 `lucia_remeasure`(3062)의 꼴 — 문 달린 한 번뿐인 판은 이야기로 친다. 문은 그 의뢰인의 실제 연계 매듭(T410 ②): 체칠리아 = ⑦ 항소, 카탈도 = ㉥ 나루. 그래서 `ONE_OFFS`는 계획의 54가 아니라 **52**, `GATED_ONE_OFFS` 11 → **13**, `BASTIANO_ONE_OFFS`에 `cecilia_drill.tres`. 걷기에서는 손 여섯 모두(못 해냄 · 다친 손 포함) 두 판이 섰다. 계획과 두 검토가 놓친 것이다.
2. **T227 닫힌 목록에 `pippo_cap.tres`**(결정 3106): `tests/boar_drive_tests.gd` ④는 `target_label`이 있는 의뢰의 닫힌 목록이고 `pippo_cap`의 조건 글에 부위 이름("깃털")이 들어간다. `PAIRED`의 새 줄은 글자 차례.
3. **그날 화면 단**(작업 0 ⑥의 실제 값): 212 바스티아노 **3단**(계획은 끝 단으로 어림) · 213 페루초 6단 · 215 브루노 8단 · 217 디아만테 5단 · 218 코르넬리아 7단 · 219 굴리엘모 7단 · 224 로산나 6단 · 225 마르치아 6단.
4. **그림 id · 날 파일의 작은 것**: `pippo_cap`의 그림 id는 `6_portrait`(금지를 빼 id가 당겨짐 · `load_steps` 8), `ottavia_seal`은 `letter_1`에 그림 줄이 없어 `7_portrait`을 새로(`load_steps` 10). `tail_d1`에는 `dance_dawn`이 맨 앞에 있고 본 `day_211`에는 없다 — `day_218` · `day_225`는 `day_211`을 본으로 `dance_dawn` 없이.
5. **T490**: `pippo_cap`은 `ottavia_bread` 줄의 부위만 모자로(100 / 50 — `feather_cut` · `pair_hatter` 줄이 그 파일에 없음), `cataldo_line`은 `widow_2` · `adele_record`의 대련 루프 목록에 한 항목, `giovanna_inlaw`는 `widow_1`의 무장 해제 세 번 배열 그대로. 상대별 목록은 `second` · `tenth` · `seventh` · `eighth_opponent_tests.gd`, 의뢰 트리 수 251은 `provoke` · `sequence` · `timed_tests.gd` 세 곳에서 고침.

## 4. 사용자가 결정해야 할 것(꼭 필요한 것은 없음 — 알림)

계획의 사용자 결정 ①~⑤는 메인이 대신 골랐다.

1. **판 수 여덟 · 날 여덟 · 새 걷기 창 211-225**(3096 — 결정 ①).
2. **조건의 몫**(3097 — 결정 ② ④): 새 종류는 첫 피 + 찌르기 금지 하나(2막 14/56), 덧조건 없는 유효타만 0 · 져 주기 0.
3. **대련 자세 4 · 1 시범**(3100 — 결정 ③)은 띠 안이라 4 · 1로 뒀다.
4. **의뢰인 여덟의 다음 걸음**(3098 — 결정 ⑤).
5. **문 둘**(`knot.appeal` · `knot.ferry`, 3105) — 계획의 "문 없음"에서 바뀜.
6. **사연의 "스치기만 해도 되오 · 되네"**(119c의 213 · 215 · 225와 기존 `lastsheath_1` · `giovanna_silk` · `modesto_playbill` · `raffaele_sluice`)가 지정 부위를 스치면 판이 끝난다고 읽히지만, 스침도 판은 지정 부위의 유효타로만 끝난다(`target_part_condition.gd`의 `check_end`, `docs/rules/commissions.md` 28행). 글을 고칠지 판 S-L-6(123) 또는 규칙 갈래에서(BACKLOG 119c-3 — 사연만으로 조건을 전부 5297과 닿음).
7. **`giovanna_inlaw` 평균 22.4초**는 원칙 1(한 판 30~180초 — 20~30초 바닥) 언저리다(BACKLOG 119c-4, 119-6과 같은 꼴 — 봇의 읽는 손은 사람보다 빠르다).

**판 S-L-6(123)의 덧물음 넷**(HANDOFF_BOARDS는 고치지 않고 여기에 적어 123이 모은다): ① 211~225일차의 머리 판 여덟이 날이 갈수록 어려워졌는가(3101의 차례 — 앞 셋 규칙 하나, 가운데 둘 몫과 도구, 뒤 셋 읽기와 정확함) ② 대련 자세 4(`cataldo_line`)가 맛인가 늘어짐인가(봇 ⓑ: 50.8초 · 100점 60/60, 서툰 손 `-Miss 0.1`은 54.3초 · 진 판 14) ③ 연계를 거절한 손에게 조반나의 사돈 · 피포의 도제가 어색한가 ④ 같은 의뢰인이 앞선 판과 같은 조건을 다시 내미는 것(타데오 몸통 스침도 · 체칠리아 받아 주기 · 조반나 무장 해제)이 이 인물의 색인가 되풀이인가.

## 5. 다음 작업 제안

**다음은 120**(2막 늦은 단 ㄴ — planner부터). 계획 번호가 바뀌는 자리라 `/clear` 뒤 "계획 계속 진행해줘".

## 규칙 갈래에 알릴 파일

규칙 갈래(작업 폴더 `bravi-r02b`)가 이 가지를 받을 때(또는 이 가지가 공용을 받을 때) 부딪칠 곳이다.

- **골든**: `tests/golden/story_walk_500.txt`(212일차부터 299줄). UI 장은 0(202 그대로).
- **표 · 테스트**: `tests/score_script_tests.gd`(T490 열여섯 · `ROW_COUNT` 404), `tests/overlay_tests.gd`(`R08E_FILES` 스물셋 — 규칙 갈래가 이 표에 줄을 더했으면 손으로 합침), `tests/disarm_tests.gd`(`T530_FILES` 18), `tests/story_tables.gd`(`PAIRED` 24줄), `tests/chain_tests.gd`(`ONE_OFFS` 52 · `GATED_ONE_OFFS` 13 · `BASTIANO_ONE_OFFS`), `tests/boar_drive_tests.gd`(T227 닫힌 목록 `pippo_cap`), `tests/counter_art_tests.gd`(`PORTRAITS` +6 · `NO_PORTRAIT` 33), `tests/stage_tests.gd`, 의뢰 트리 251(`provoke_tests.gd` · `sequence_tests.gd` · `timed_tests.gd`), 상대별 목록(`second` · `tenth` · `seventh` · `eighth_opponent_tests.gd`), `tests/story_walk.gd`(`ACT2_RATIO_WINDOWS` 한 칸 — 걷기 줄 `211-225`가 손마다 둘 늚).
- **데이터**: `data/day_schedule.tres`(날 여덟 자리 · 이야기 여덟 · `load_steps` 422 — 손으로 합침), 새 날 파일 여덟, 새 의뢰 여덟(`data/commissions/variants/`), 새 이야기 여덟(`data/tales/`).
- **조합 · 덧조건**: 이 계획이 쓴 덧조건은 찌르기 금지 × 08(첫 피 위) 하나다(T559 ⑥ — 08 × 금지 둘). **둘이 된 열쇠 하나**(첫 피 × 11)에 규칙 갈래가 판을 더하면 T404가 떨어진다. 대련 × 16은 자세 4 · 1 그대로. 새 조건 타입 · `scripts/`는 0줄이다.

## 넘기는 것

- **211-240의 남은 몫**(3104 · BACKLOG 119-1): 목표 19/90(18 + 여유 1)에서 119c 10 · **121 +2**(11장 220 · 곁 222 가정) · **122 +7**(226~240의 한 번뿐인 판 · 막간 판). 119c가 9에 멈췄다면 +8이었다. 122가 쓸 수 있는 날(d1 · d2 · d3 · d5 · d7, 227 빼고): 226 · 229 · 231 · 232 · 233 · 234 · 236 · 238 · 239 · 240(못 해냄 · 다친 손은 232 · 234가 10장 · 곁). `walkgap2,always,211-240`은 119c 뒤에도 228~240(13)이 가장 길다 — 122가 채운다.
- **열흘 규칙의 바탕**(121 · 122): 119c의 머리 상대와 날 — 10 212 · 12 213 · 02 215 · 16 217 · 08 218 · 07 219 · 11 224 · 13 225. 15 · 17 · 18은 이 창에서 쓰지 않았다.
- **120**(늦은 단 ㄴ): 위 3번의 화면 단 여덟을 늦은 단 목록에 더한다. `ottavia_seal`의 코르넬리아는 S2(〔노트만 → 120〕)를 건드리지 않았다 — 늦은 단 첫 판 사본은 120 그대로. 세라피나가 상대로 서는 2막 판은 아직 없다(BACKLOG 119-7).
- **121**(11장): 192~219일차 사이 머리 판 수 열일곱 · 반반 손의 해낸 수 누적 42, `widow_kept` · ㉧ 매듭(BACKLOG 119-3). 자노비 · 220 · 222는 비워 두었다.
- **122**(2막 막간): 위 몫, 대련 자세는 4 · 1의 결론대로(122가 다시 시범하지 않음 — 기준으로 올릴지는 122 · 123), `lastsheath_kept`.
- **곁 116b 합침**: `cataldo_line` · `nofri_harvest`의 `client_portrait`와 `NO_PORTRAIT` → `PORTRAITS` 두 줄(BACKLOG 119c-2).
- **123**(판 S-L-6): 위 4번의 덧물음 넷, BACKLOG 119c-3 · 119c-4.
- **새로 안 것**: 장의 열쇠 상대(10 · 16 등 하루 머리에 안 서던 상대)를 한 번뿐인 판에 세우려면 문을 단다 — 작업 0에서 T407 ③ · T252를 먼저 본다.

검토 라운드 2 · 최종 판정 design APPROVE · tech APPROVE.
