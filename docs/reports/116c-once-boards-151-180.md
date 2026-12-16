# 계획 116c — 한 번뿐인 판 묶음 ㄷ(창 151-180일차, 판 여섯) (2026-12-16)

계획 `docs/plans/116c-once-boards-151-180.md` v1(검토 라운드 1 — design APPROVE · tech APPROVE, 둘 다 1회차). 가지 `story-116`(작업 폴더 `C:\godot\bravi-096e2`, 공용에 안 듦 · push 안 함). 계획 8ce55e2 · C1 cdb7ae5 · C2 877bbf8 · C3 문서(이번). 결정 3049~3057.

## 1. 한 일

- **C1 cdb7ae5 — 판 · 이야기 · 날 · 일정 · 표**: 새 의뢰 여섯(`data/commissions/variants/`), 이야기 여섯(`data/tales/`), 날 파일 여섯(`data/days/day_156 · 161 · 170 · 173 · 178 · 180`), `data/day_schedule.tres`(`load_steps` 364), 테스트 표(`ONE_OFFS` · `GATED_ONE_OFFS` · `PAIRED` · `R08E_FILES` · `ROW_COUNT` · 의뢰 트리 · 카운터 그림 · 무대 · 상대 users 표 · T141 · T490 열둘).
- **C2 877bbf8 — 봇 둘 · 걷기 골든**: 봇 `leandro_tally` · `nella_pipe` 60판, `tests/golden/story_walk_500.txt`만 156일차부터 다시 씀. 사다리 · 대체 없음(값 고침 0).
- **C3 — 문서**: `docs/DECISIONS.md`(3049~3057 + 실행 줄) · `docs/rules/commissions.md`(116c 줄 · `R08E_FILES` 스물) · `docs/story/characters.md`(의뢰인 여섯 · 상대 여섯의 "나오는 판" 줄에 판 경로, 조반나 속 〔비침〕 → 〔판〕, 파스콰 속 · 디아만테 겉 · 레안드로 S2에 한 구절) · `docs/story/characters-audit.md`(116c 줄) · `docs/BACKLOG.md`(116-2 닫힘 구절 · 116c-1 · 116c-2 · 116c-3) · `docs/plans/097-act2-roadmap.md` 116 줄 · `docs/HANDOFF_BOARDS.md`(판 S-L-6 덧물음 (러) (머) (버)) · `docs/PROGRESS.md` · 이 보고서 · `CLAUDE.md` 9장 ① · `docs/HANDOFF.md` · `docs/HANDOFF_HISTORY.md`.

판 여섯:

| 날 | 판 | 의뢰인 × 상대 | 조건 | 보수 · 팁 |
|---|---|---|---|---|
| 156 | `ottavia_bread` | 오타비아 × 07 굴리엘모 7단 | 칼 든 팔 스침도 | 50 · 25 |
| 161 | `pasqua_shelf` | 파스콰 × 15 자노비 5단 | 첫 피 | 45 · 25 |
| 170 | `giovanna_silk` | 조반나 × 13 마르치아 6단 | 다리 스침도 | 50 · 25 |
| 173 | `leandro_tally` | 레안드로 × 16 디아만테 4단 | 몸통 유효타만 + 멀리로 물러섬 금지 25(자세 7 · 3, 55 · 30), 문 `knot.leaflet` | 55 · 30 |
| 178 | `nella_pipe` | 넬라 × 02 브루노 8단 | 받아 주기 열 · 먼저 댐 35 | 50 · 25 |
| 180 | `matteo_yard` | 마테오 × 17 람베르토 2단 | 몸통 스침도 | 50 · 25 |

`scripts/` 0줄 · 새 상대 0 · 새 이름 0 · 새 테스트 0.

수: tests 496 · 테스트 파일 106 · `ROW_COUNT` 349 · 의뢰 트리 222 · 상대 18 · UI 199 · `load_steps` 364 · `ONE_OFFS` 38 · `GATED_ONE_OFFS` 10 · `PAIRED` 19줄(INFO T404 둘인 열쇠 19) · `R08E_FILES` 20 · `PATH_LEN` 16 · 장 9. INFO T410: 한 번뿐인 판 38 · 문 달린 판 10 · 장 묶음 판 6. T490 기대: ottavia 100/50 · pasqua 100/40 · giovanna 100/50 · leandro 100/75 · nella 100/65 · matteo 100/50.

## 2. 확인한 것 · 확인 못 한 것

**확인한 것**

- C1 뒤 `check -Long` tests ALL PASS(골든만 DIFF). C2 뒤 `check.ps1 -Long` **CHECK: OK k1-666c4af**(tests A~D ALL PASS · storygold 넷 OK · UI 94 OK).
- `-Full -Long`: CHECK: OK k1-aafbce1(tests A~D · S1 · S2 ALL PASS 496 · smoke · counter 23 · 걷기 골든 넷 OK · storylong 3000 · 상대 찍기 57 · 패턴 167 · UI 199 OK, 7분 02초)
- **걷기(W, V0 → 뒤)**:

| 줄 | 결과 |
|---|---|
| `walkratio2` 151-180 늘 해냄 · 반반 · 반반b · 못 해냄 | 13/90 → **19/90(21%)** |
| `walkratio2` 151-180 다친 손 · 열쇠 거절 손 | 13/60 → 19/60 · 12/90 → 18/90(20%) |
| `walkratio2` 121-150 · 181-210 | V0 그대로(18/90 · 2/90) |
| `walkratio2` 125-175 늘 해냄 · 반반 | 28/153 → 32/153 |
| `walkgap2` 151-180 늘 해냄 · 반반 · 반반b | 3 → **1** |
| `walkgap2` 151-180 열쇠 거절 · 못 해냄 · 다친 손 | 3 → 2 · 4 · 4 |
| `walkgap2` 125-175 | V0 그대로 |
| `walkchap` · `walkknot` · `bandact` · `bandend` · `walkqueue` · `walksum`(소지금 칸만 빼고) | V0과 글자까지 같음(9장 첫날 164 그대로) |
| `walkfoeweek2` | 최댓값 5(16 · 17이 1 → 2, 02 4 · 07 3 · 13 2 · 15 2 그대로) |

- **봇(60판)**: ⓐ `leandro_tally`(16 4단) 평균 45.5초 · 시간 넘김 0 · 100점 60/60 · `modscore` 감점이 든 판 0. ⓑ `nella_pipe`(02 8단) 참는 손(`-Patient`) 82.4초 · 넘김 0 · 100점 60/60, 안 참는 손 69.8초 · 100점 13 · 부분 45 · 0점 2 · 평균 충족도 61.7. 둘 다 띠 안.
- **골든**: `story_walk_500`만 다시 씀 — `golddays,story_walk_500.txt,first,156,last,500,keys,355,other,0`, 100일 골든 셋 다름 0, RESULT OK.

**확인 못 한 것**

- 손맛(판 S-L-6 덧물음 (러) (머) (버) — 사용자).
- 카운터 화면에서 새 사연 여섯의 눈 판정(UI 찍기 DIFF 0 — 실제 일정 151~180을 지나는 장이 없다).

## 3. 설계 문서와 다르게 구현한 부분과 이유

1. **새 결정 3057 — `leandro_tally`에 문 `knot.leaflet` 하나**(`requires_flags`): 16 디아만테가 문 없는 머리 판에 서면 T407 ③(장 `purse`의 `min_day` 108 < 16이 처음 서는 날 173 + 1 — "먼저 만난다")이 떨어진다. `story.act.2`는 T410 ②(문 달린 한 번뿐인 판의 문은 실제 일정 연계의 매듭)가 막아서, 전단 연계 끝 판 `leaflet_4`(171일차, 디아만테와 겨룸)의 매듭으로 걸었다. 그래서 `ONE_OFFS`는 39가 아니라 **38**, `GATED_ONE_OFFS` 9 → **10**. 걷기 손 여섯 모두 173일차에 섰다(창 값이 문 없는 꼴과 같음). 계획 위험 R6(첫 얼굴 앞의 손)은 16에 한해 이 문으로 닫히고 17 람베르토(`matteo_yard`)는 문 없이 그대로다.
2. `tests/seventh_opponent_tests.gd` T141의 굴리엘모 의뢰 기대 목록에 `ottavia_bread.tres`를 더했다(계획의 닫힌 목록이 놓친 줄).
3. `PAIRED` 세 줄은 파일 이름 정렬 순서로 섰다(`close_baker` + `nella_pipe` · `dance_shove` + `ottavia_bread` · `hatter_apprentice` + `pasqua_shelf`).
4. T490 `nella_pipe` 두 줄은 새 배열 `held10` · `rash10`(막기 열 번)로 — 기대 100 · 65.
5. design 검토의 비차단 제안(스침도 세 판 156 · 170 · 180의 둘째 문단이 같은 꼴 — 문장 차례 · 어조 바꾸기)은 글을 바꾸지 않고 판 S-L-6 덧물음으로만 넘겼다(BACKLOG 116c-3).

## 4. 사용자가 결정해야 할 것(없음 — 막는 것 없음, 알림 일곱)

1. **판은 여섯, 창 181-191의 판은 0**(3049): 181-210은 117 · 118 · 119의 몫이라 그 계획들의 날을 먼저 막지 않는다.
2. **같은 상대가 가까운 날에 다시 선다**(3050): 람베르토 175 → 180, 디아만테 152 · 173 · 183, 자노비 149 · 161 · 166. 되풀이로 느껴지는지는 판 S-L-6 덧물음.
3. **새 종류는 여섯 가운데 하나**(3050): 몸통 유효타만 + 멀리로 물러섬 금지 × 16. 115~ 판의 새 종류 7/29(24%).
4. **둘인 열쇠가 셋 는다**(3052): 첫 피 × 15 · 받아 주기 × 02 · 칼 든 팔 × 07 — 셋째 판이 못 선다.
5. **굴리엘모의 새벽 빵 줄을 두 판(156 · 170)이 나눠 쓴다**(3051): 서로의 결과를 말하지 않는다.
6. **파스콰는 그림이 없다**(3053): `pasqua_shelf`는 `client_portrait` 비움 · `NO_PORTRAIT` 한 줄. 106b를 합칠 때 옮긴다(BACKLOG 116c-2).
7. **`leandro_tally`의 문 `knot.leaflet`**(3057): 위 3번 1.

## 5. 다음 작업 제안

**다음은 117**(로드맵 `docs/plans/097-act2-roadmap.md` 117 줄 — 인물을 잇는 판 ㄴ: 한 번뿐인 판 3~4를 그때 가장 낮은 30일 창에, 결과로 갈리는 둘째 사람, 노트에 없는 판 셋). planner부터. 다음 빈 결정 3058 · 다음 빈 테스트 T472. 계획 번호가 바뀌는 자리라 커밋 뒤 `/clear`.

## 규칙 갈래에 알릴 파일

규칙 갈래(작업 폴더 `bravi-r02b`)가 이 가지를 받을 때(또는 이 가지가 공용을 받을 때) 부딪칠 곳이다.

- **골든**: `tests/golden/story_walk_500.txt`(156일차부터).
- **표 · 테스트**: `tests/score_script_tests.gd`(T490 열둘 · `ROW_COUNT` 349 · `held10` · `rash10`), `tests/overlay_tests.gd`(`R08E_FILES` 스물 — 규칙 갈래가 이 표에 줄을 더했으면 손으로 합침), `tests/story_tables.gd`(`PAIRED` 19줄), `tests/chain_tests.gd`(`ONE_OFFS` 38 · `GATED_ONE_OFFS` 10), `tests/counter_art_tests.gd`(`PORTRAITS` +5 · `NO_PORTRAIT` +1), `tests/stage_tests.gd`(+6), `tests/second_opponent_tests.gd`(상대 users 표), `tests/seventh_opponent_tests.gd`(T141 굴리엘모 기대 목록), `tests/provoke_tests.gd` · `sequence_tests.gd` · `timed_tests.gd`(의뢰 트리 222).
- **데이터**: `data/day_schedule.tres`(날 여섯 자리 · 이야기 여섯 · `load_steps` 364 — 손으로 합침), 새 날 파일 여섯, 새 의뢰 여섯(`data/commissions/variants/`), 새 이야기 여섯(`data/tales/`).
- **조합 · 덧조건**: 이 계획이 쓴 덧조건은 멀리로 물러섬 금지 × 16(몸통 유효타만 위) 하나다(T559 ⑥ — 16 × 물러섬 1). **둘이 된 열쇠 셋**에 규칙 갈래가 판을 더하면 T404가 떨어진다. 새 조건 타입 · `scripts/`는 0줄이다. 규칙 갈래의 R11r(사연 훑기)이 들어오면 여섯 사연을 그 도구로 다시 훑는다.

## 넘기는 것

- **117 · 118 · 119**(창 181-210): 이 계획은 181-210에 판을 두지 않았다. `walkratio2,<손>,181-210`(V0 그대로 — 늘 해냄 2/90)과 `walkgap2` · `walkfoe` 값을 넘긴다. 둘이 된 열쇠 셋은 셋째가 못 선다.
- **117**(브루노 S2): `nella_pipe`(178)의 브루노는 빨래 줄 아래 눌러앉은 사람이다 — 결투를 말리는 쪽에 칼을 차고 서는 S2는 117의 몫 그대로.
- **118**(10장): `leandro_tally`(173)의 디아만테는 상대가 산 칼로 "물러선 걸음까지 기록에" 적는 사람으로만 섰다. 판값을 낸 쪽의 셈 · 판값을 돌려줌은 118의 몫 그대로. 반반 손의 10장(192 가정) 앞 짝 · 홀은 바뀌지 않았다(166 뒤 넷).
- **121**(11장 — 자노비): `pasqua_shelf`(161)에서 자노비는 첫 피에 멈추고도 칼을 끝내 맡기지 않는다 — 끝까지를 고집한 채. 한 번의 놀라움은 121 그대로.
- **106b 합침**: `pasqua_shelf`의 `client_portrait`와 `NO_PORTRAIT` → `PORTRAITS` 한 줄(BACKLOG 116c-2).
- **123**(판 S-L-6): HANDOFF_BOARDS의 덧물음 (러) (머) (버).
