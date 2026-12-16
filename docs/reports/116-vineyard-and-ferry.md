# 계획 116 — 연계 ㉤ 포도밭의 물길 · ㉥ 나루의 셈 (2026-12-16)

계획 `docs/plans/116-vineyard-and-ferry.md` v2.1(검토 라운드 2 — design APPROVE · tech는 2회차 REVISE의 T3을 메인이 v2.1로 반영, 셋째 검토 없음). 가지 `story-116`(116a2에서 이어짐), 작업 폴더 `C:\godot\bravi-096e2`. 결정 3036~3048, 새 테스트 T471. 커밋 계획 9fcb323 · C1 3b3b9d9 · C2 4cdc1f5 · C3(문서).

## 1. 한 일

- **C1 3b3b9d9 — 틀(데이터 전)**: `tests/week2_frame_tests.gd`(새 T471 — `_act2_days_errors(176, 210)`) · `chain_tests.gd`(`HEAD_CHECK_END` 175 → 210) · `verify.ps1`(걸음 둘 `r116lenvine3` · `r116lenferry4` + 679행 거름 목록) · `impact.psd1`(글롭).
- **C2 4cdc1f5 — 데이터 · 표 · 재기 · 골든**: 새 파일 스물넷 — `data/commissions/chains/vineyard_1~4` · `ferry_1~4`, `data/tales/` 같은 이름 여덟, `data/days/day_152 · 155 · 157 · 162 · 175 · 177 · 183 · 187`. `data/day_schedule.tres` · `data/commissions/variants/usurer_wharf.tres`(문 `chain.ferry.1`). 테스트 표: `chain_tests` · `story_tables`(`PAIRED` · `NEW_FACES` · `CHARACTER_KINDS` · `CROSSOVER`) · `character_tests`(`KNOWN_SHORT` 빈 표) · `score_script_tests`(T490 열여섯 줄 · `ROW_COUNT` 337) · `overlay_tests`(`R08E_FILES` 19) · `difficulty_path_tests`(`PATH_LEN` 16) · `provoke_` · `sequence_` · `timed_tests`(의뢰 트리 216) · `counter_art_tests` · `second_` · `third_` · `eighth_opponent_tests` · `stage_tests` · `story_tests` · `verify.ps1`. 골든 `tests/golden/story_walk_500.txt`.
- **C3 — 문서**: `DECISIONS.md`(3036~3048 + 실행 줄) · `story/characters.md`(노프리 · 카탈도 모든 칸 〔판〕 · 예정 줄 둘 뺌, 라파엘레 · 우고 · 베네데토 S1 · S2 · 빈첸차 겉 · 속 · 장점 · S1 · S2 · 놀라움 · 복선 · 나오는 판) · `characters-audit.md` · `style/act2-faces.md`(노프리 · 카탈도 쓰는 파일, 빈첸차) · 로드맵 097의 116 줄 · `HANDOFF_BOARDS.md`(판 S-L-6 덧물음 (거)(너)(더)) · `BACKLOG.md`(116-1~4 · 114-3 덧) · `PROGRESS.md` · 이 보고서 · `HANDOFF.md` · `HANDOFF_HISTORY.md` · `CLAUDE.md` 9장 한 구절.

판 여덟:

| 날 | 판 | 의뢰인 × 상대 | 조건 |
|---|---|---|---|
| 152 | `vineyard_1` | 노프리 × 16 디아만테 3단 | 칼 든 손 스침도 |
| 155 | `ferry_1` | 카탈도 × 18 빈첸차 1단(첫 얼굴, 문 `chain.ferry.1`) | 첫 피 |
| 157 | `vineyard_2` | 라파엘레 × 03 로렌초 8단 | 다리 스침도 |
| 162 | `ferry_2` | 카탈도 × 11 로산나 6단 | 칼 든 팔 스침도 |
| 175 | `vineyard_3` | 노프리 × 17 람베르토 2단 | 첫 피 + **종 뒤 80** |
| 177 | `ferry_3` | 베네데토 × 08 코르넬리아 | 대련 셋(`swarm_customs`와 `PAIRED`) |
| 183 | `vineyard_4` | 노프리 × 16 디아만테 4단 | 첫 피, `knot.vineyard` · `vineyard_kept` |
| 187 | `ferry_4` | 카탈도 × 18 빈첸차 3단 | 몸통 스침도 + **종 전 40**, `knot.ferry` · `ferry_kept` |

`scripts/` 0줄 · 상대 파일 0줄 · 꼬리 파일 0줄(꼬리 d1 날 파일 셋만 `dance_dawn`을 뺌) · 이벤트 골든 0줄.

수: tests 496(T471 새) · 테스트 파일 106 · `ROW_COUNT` 337 · 의뢰 트리 216 · 상대 18 · UI 199 · 패턴 167 · 상대 찍기 57 · `load_steps` 352 · `ONE_OFFS` 33 · `PAIRED` 16줄 · 장 9 · `PATH_LEN` 16 · `R08E_FILES` 19 · `CROSSOVER` +2. 다음 빈 결정 3049, 다음 빈 테스트 T472(띠 T472~T489).

## 2. 확인한 것 · 확인 못 한 것

**확인한 것**

- `check.ps1 -Long` OK(k1-55051ce): tests ALL PASS, 42 · 100일 골든 same, `storygold500` OK, `storylong` 3000, 상대 57 · 패턴 167 · UI 199 same. `story_walk_500`은 152일차부터만 다름(`golden_day_diff` first 152 · keys 360 · other 0).
- **L 재기**(봇 60판 · `-Early 0.2` — `r116lenvine3` · `r116lenferry4`):

| 판 | 화면 단 | L(초) | 시간 초과 | 종 | 창 | q | 감점 |
|---|---|---|---|---|---|---|---|
| `vineyard_3`(종 뒤) | 2단 | 53.2 | 0 | **80** | [78, 81] | 1.50(종 + L 133.2) | 50 |
| `ferry_4`(종 전) | 3단 | 52.9 | 0 / 60 | **40** | [38, 44] | 0.76 | 30 |

  물러날 길은 두 판 모두 (0)만 — (a) · (c) · (d)를 안 탔다(결정 3042). `STORY_PATH_PENDING`은 빈 채. 봇 평균 충족도: `vineyard_3` 50.0(모르는 손은 60판 모두 일찍 끝내 감점), `ferry_4` 59.2(본 조건 평균 83.7 · 감점이 든 판 49 · 판당 맞음 무방비 0.5).
- **걷기(W)**:

| 줄 | 결과 |
|---|---|
| `walkratio2` 151-180(늘 해냄 · 반반 · halfb · fail) | **13/90(14%)**(failhurt 13/60 · declinekey 12/90) |
| `walkratio2` 181-210 | 2/90(fail 4/90 · failhurt 4/60) |
| `walkgap2` 151-180 | 3(fail · failhurt 4) |
| `walkratio2` 121-150 | 18/90 그대로 |
| 9장 첫날 | 164(always kept · half failed · halfb kept · declinekey 169 declined) · 못 해냄 손 202 — 바탕과 같음 |
| `walkknot,always` | ㉤ 183(17) · ㉥ 187(18) |

**확인 못 한 것**

- 창에서의 손맛(판 S-L-6 덧물음 (거)(너)(더) — 사용자).
- `check.ps1 -Full`은 116c 뒤에 한 번(같은 번호의 덧계획).
- 글이 선 판 여덟의 카운터 장 눈 판정, 노프리 · 카탈도의 그림(곁 116b).

## 3. 설계 문서와 다르게 구현한 부분과 이유

- **끝 판 보수 60 → 55**(`vineyard_4` · `ferry_4`): T145가 법정 대리 의뢰의 보수 60보다 작아야 한다(`marketday_4` · `leaflet_4`와 같은 값). 메인이 고름.
- **`day_155` · `day_162` · `day_183`(꼬리 d1)에서 `dance_dawn`을 뺌**: T409 ⑤ — 문 `zanobi_met`를 요구하는 일정 밖 판은 머리 날 파일에 풀지 않는다. 계획 3039의 맞춤 표는 그 날들의 꼬리 첫 판을 15 자노비로 셌지만 그날의 앞 셋은 머리 · `bet_head` · `feather_cut`이다(BACKLOG 116-4).
- **`CROSSOVER` 줄은 "어림 여덟"이 아니라 둘**(`vineyard_2` × 03 · `ferry_2` × 11): `_overlap_errors`는 되풀이 의뢰에 서는 상대만 본다.
- **걸음 둘을 `verify.ps1` 135행 걸음 표에도 더함**: 계획 C1에 빠져 있어 첫 재기가 unknown step이었다(`$extra` · 681행 거름 목록과 세 곳).
- **덧붙은 표 둘**: `third_opponent_tests.gd` T93 · `eighth_opponent_tests.gd` T163의 기대 목록.
- **T490 손셈**: "다른 데" 세 줄(`vineyard_1` · `vineyard_2` · `ferry_2`)은 본뜬 줄의 50이 아니라 **90**(사건이 다른 부위 스침 하나 — 감점 10), `ferry_3` "피"는 **0**(`wound_score` 0).
- **`ferry_3`의 `reputation_effect`** `{"accept":0,"success":2,"fail":-1,"win":1}`(계획 값 — `swarm_customs`는 success 3).
- **`tier_for_day`는 1부터 세는 단 개수**(계획의 "0부터"는 틀린 말 — `-Tier` 2 · 3은 같다).
- **빈첸차의 문은 `chain.ferry.1`**(114 넘김의 `vincenza_met` 대신 — T428 ② 연계 갈래, 결정 3038 · 3047).
- **`characters.md`의 빈첸차 S0는 〔노트만 → 116〕 그대로**: 어느 판도 그녀의 1막(5장 조례 소식이 항구에 닿지 않음)을 싣지 않는다 — 지어내 〔판〕으로 바꾸지 않았다.
- 검토: 1회차 design REVISE(D1 순례 행렬이 두 번 건넘 · D2 빈첸차의 속) · tech REVISE(T1 `vincenza_met` 문이 T428 ②에 걸림 · T2 물러날 길이 안 닫힘) → v2(새 planner), 2회차 design APPROVE · tech REVISE(신규 T3 — (a) 뒤 (d)의 `ferry_4`가 `ferry_1`과 같은 열쇠) → 통과 조건이 구체적이라 메인이 v2.1로 반영, 셋째 검토 없이 감.

## 4. 사용자가 결정해야 할 것(없음 — 모두 막지 않음, 기본값으로 갔다)

알림 ①~⑤ + 실행에서 일어난 둘:

1. **창 181-210은 이 계획 혼자 20%로 못 올린다**(3036): 151-180은 116 + 116c가 20% 이상(116 뒤 13/90 → 116c가 18/90 이상), 181-210은 116이 +2(2/90)만 내고 117 · 118 · 119가 닫는다. 다른 길: 116c를 둘로(116d).
2. **113a 종류(덤 주문 · 관중 앞에서 · 밀착에서 끝내기 · 버릇을 부름 금지)를 쓰지 않음**(3041): 새 종류는 시간 창 둘뿐.
3. **빈첸차에게 종 전 판**(3042 · `ferry_4`): BACKLOG 114-3을 규칙을 바꾸지 않고 판 하나로 건드린다. 114-3의 답이 오면 L을 다시 잰다.
4. **`ferry_3`(베네데토 × 코르넬리아 대련)이 `swarm_customs`와 조합 열쇠를 나눠 쓴다**(3043 — `PAIRED` 한 줄).
5. **도시 소식 없음**(9장이 마지막 장인 동안 — BACKLOG 115-3): 결과 표시 `vineyard_kept` · `ferry_kept`만, 소식은 118로.
6. **끝 판 보수 55**(3번 첫 항목) · **155 · 162 · 183일차에서 `dance_dawn`을 뺌**(BACKLOG 116-4).

판 S-L-6 덧물음 셋(`HANDOFF_BOARDS.md`): (거) 노프리의 놀라움이 읽히는가 · (너) 빈첸차 첫 얼굴에서 끝 판까지의 변화(첫 얼굴 뒤 2단까지 9일 — BACKLOG 116-3) · (더) 종 전 판이 빈첸차 앞의 물러서는 손을 바꾸는가(종 뒤 `vineyard_3`의 널널함 · 빠듯함도 — BACKLOG 116-1).

## 5. 다음 작업 제안

- **116c**(같은 번호의 덧계획 — planner부터, 검토는 둘 다): 한 번뿐인 판 5~6으로 창 151-180을 18/90 이상으로(결정 3048). 넘기는 것 절의 117 · 118 · 119 · 122 · 123 몫과 BACKLOG 116-2.
- 곁 **116b**(노프리 · 카탈도의 의뢰인 그림 — `NO_PORTRAIT` 여섯, `docs/style/act2-faces.md`)는 시작할 수 있다.

## 규칙 갈래에 알릴 파일

`tests/score_script_tests.gd`(`ROW_COUNT` 337 · T490 열여섯 줄) · `tests/overlay_tests.gd`(`R08E_FILES` 19) · `tests/difficulty_path_tests.gd`(`PATH_LEN` 16) · `tests/verify.ps1`(걸음 둘 · 135행 걸음 표 · `$extra` · 681행 거름 목록) · `tests/story_tables.gd`(`PAIRED` 16줄 · `NEW_FACES` · `CHARACTER_KINDS` · `CROSSOVER`) · `tests/impact.psd1` 62행 · `tests/third_opponent_tests.gd`(T93) · `tests/eighth_opponent_tests.gd`(T163) · `data/commissions/variants/usurer_wharf.tres`(문 한 줄 `chain.ferry.1`) · `data/day_schedule.tres`(`load_steps` 352) · 걷기 골든 `story_walk_500`(152일차~). **`scripts/` 0줄.**

검토 라운드 2, 최종 판정 design APPROVE · tech는 2회차 REVISE(T3)를 메인이 v2.1로 반영(셋째 검토 없음).
