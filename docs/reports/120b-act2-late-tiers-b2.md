# 계획 120b — 2막 늦은 단 ㄴ 둘째: 브루노 9단 · 베아트리체 8단 (2026-12-17)

계획 `docs/plans/120b-act2-late-tiers-b2.md` v1(검토 1회차 — design APPROVE · tech APPROVE, 재검토 없음). 가지 `story-120`(`story-120` de27a76에서 이어 감), 작업 폴더 `C:\godot\bravi-096e2`. 결정 3119~3129, 다음 빈 결정 3130 · 다음 빈 테스트 T474. 공용에 안 듦 · push 안 함.

## 검토 라운드

- 라운드 수 1. 1회차 design APPROVE · tech APPROVE. 재검토 없음.
- 최종 판정: APPROVE(계획 v1 04a6cd6 그대로 실행).

## 1. 한 일

- **계획 v1 04a6cd6**.
- **C1 601fc1f — 데이터 · 표 · 글 · 테스트**: `data/opponents/opponent_02.tres`(새 sub_resource 일곱 — `part_r_end` · `part_l_low_mid` · `part_l_low_end` · `sweep_part_r` · `sweep_part_l` · `pattern_sweep_back_t9` · `tier_9`, `load_steps` 83 → 90) · `data/opponents/opponent_06.tres`(넷 — `route_encore` · `route_encore_low` · `root_t8` · `tier_8`, 57 → 61) · 소식 `data/story/news/bruno_apart.tres` + `data/day_schedule.tres`(news 하나, `load_steps` 424 → 425) · 의뢰 글 `variants/concetta_stall.tres` · `variants/pippo_cap.tres`(첫 문단 한 문장) · `variants/beatrice_show.tres`(한마디 넷) · 테스트 표(`story_tables.gd` · `style_tests.gd` · `week2_frame_tests.gd` · `sixth_opponent_tests.gd` — `item_count` 7 → 8) · `tests/verify.ps1`(`r08cfastlast`를 `-Tier 8`로 박음) · 노트 `docs/story/characters.md`.
- **C2 e1dd558 — 골든**: `tests/golden/story_walk_500.txt`(189일차부터 다시 씀) · `tests/golden/event_digest.txt`(02 · 06 여덟 줄). 사다리 없음 — 봇 띠 안.
- **C3 — 문서**(이번): `docs/DECISIONS.md`(3119~3129 + 커밋 줄 + 실행 줄) · `docs/rules/duel.md`(108 · 110행) · `docs/story/characters-audit.md` · `docs/BACKLOG.md`(117-4 닫음 · 112-3 · 093-6 · R08f-2 · 120-1 · 새 120b-2~4) · `docs/HANDOFF_BOARDS.md`(볼 거리) · `docs/plans/097-act2-roadmap.md` · `docs/PROGRESS.md` · `CLAUDE.md` 9장 진행 줄 · `docs/HANDOFF.md` · `docs/HANDOFF_HISTORY.md` · 이 보고서.

단 셈(사다리 안 씀):

| 상대 | 단 · 날 | 새 길 | 길이 | 타격 · 간격 | 판당(뿌리를 고를 때) |
|---|---|---|---|---|---|
| 02 브루노 | 9단 "떼어 놓는 휩쓸기" · 189일차(= `bruno_yard_*` 188 + 1) | 둘(가운데서 한쪽을 밀고 아래로 되짚어 반대쪽 끝까지, 왼 · 오른) | 2.8초 | 4타 · 0.6 | 아홉 길 가운데 둘 |
| 06 베아트리체 | 8단 "다시 내민 베기" · 206일차(= `beatrice_show` 205 + 1) | 둘(같은 첫 두 타 뒤 셋째가 처음 내민 왼 줄로) | 2.15초 | 3타 · 0.6 이상 | 열 길 가운데 둘 |

새 포즈 0 · 새 의뢰 0 · 새 날 파일 0 · 막는 법 줄 0 · `scripts/` 0줄 · 버릇 · 판정 값 0줄.

## 2. 직접 실행해서 확인한 것 / 못 한 것

- V0 `check -Bots tierclean,tierwrong` OK(k1-cb5c8e6). 작업 0: 가지 깨끗, 공용 `main` 7a712c1과 겹침 0(상대 데이터 · 표 · 골든 · 글 모두 빈 출력).
- 걷기 손 표(여섯 손 — 9장 첫날 / `bruno_yard` 날 / `concetta_stall` / `beatrice_show` / 189 뒤 첫 02 판 / 206 뒤 첫 06 판 / 판정 02 · 06):

| 손 | 9장 첫날 | `bruno_yard` | `concetta_stall` | `beatrice_show` | 189 뒤 첫 02 판 | 206 뒤 첫 06 판 | 판정 02 · 06 |
|---|---|---|---|---|---|---|---|
| always | 164 | 189 `kept` | 197 | 205 | 191 `legs_only_s2_kept` | 220 `sister_hat_s1_kept` | OK · OK |
| half | 164 | 189 `failed` | 197 | 205 | 191 `legs_only_s2_kept` | 220 `sister_hat_s1_kept` | OK · OK |
| halfb | 164 | 189 `kept` | 197 | 205 | 191 `legs_only_s2_kept` | 220 `sister_hat_s1_failed` | OK · OK |
| fail | 202 | 203 `failed` | 197 | 205 | 191 `legs_only_s2` | 220 `sister_hat_s1_failed` | **W** · OK |
| failhurt | fail과 같음 | | | | | | **W** · OK |
| declinekey | 164 | 189 `declined` | 197 | 205 | 191 `legs_only_s2` | 220 `sister_hat_s1_kept` | OK · OK |

  W 두 손은 191 · 193 · 195 꼬리 `legs_only_s2`(못 고치는 사본 — 2631)에서 9단을 까닭보다 먼저 만난다 → BACKLOG 120-1에 묶음. 그 두 손의 227일차(소식 `bruno_apart`)에 장 이벤트는 없다(10장 `draft`는 232) — 소식은 빠지지 않는다.
- C1 `check`: tests ALL PASS(A 105 · B 129 · C 147 · D 91), UI 202 same. `storygold500`만 191째 줄부터 FAIL(C2에서 다시 쓰는 자리)인 채 커밋했다. 글자 수: 소식 53(한도 60) · 쇼 해냄 56 · 부분 53 · 못 해냄 56 · 거절 39 · `concetta_stall` 사연 244 · `pippo_cap` 211(한도 280), 옛 한마디 인용 0건.
- V1(20판, 앞 단 → 새 단): `tierclean` 02 89.5 → 87.8초(시간 넘김 0 → 1) · 06 91.8 → 78.1초(0 → 1), `tierwrong` 02 59.8 → 58.6초(패배 17 → 17) · 06 75.8 → 76.6초(패배 12 → 6). 다른 상대 줄은 V0과 글자까지 같음.
- 한 번 재기 여섯(V2b, 60판, 앞 단 / 새 단):

| 판 | 평균 초 | 시간 넘김 | 100점 | 판당 수 |
|---|---|---|---|---|
| ㉮ `legs9` | 87.6 / 87.8 | 0 / 1 | 0 / 0 | 0.37 |
| ㉯ `stall9` | 69.8 / 69.9 | 0 / 0 | 15 / 12 | 0.28 |
| ㉰ `cap9` | 70.3 / 70.4 | 0 / 0 | 0 / 0 | 0.28 |
| ㉱ `hat8` | 69.5 / 68.4 | 0 / 0 | 60 / 60 | 0.85 |
| ㉲ `hand8` | 45.2 / 46.9 | 0 / 0 | 60 / 60 | 0.50 |
| ㉳ `hold8` | 78.9 / 77.3 | 0 / 0 | 60 / 60 | 0.97(쉬워짐 +0) |

  모두 띠 ① ② 안. 띠 ③은 `legs9` · `cap9`이 두 단 모두 100점 0(평균 충족도 20.8 / 21.0 · 38.5 / 38.2 — 봇 인자가 조건을 못 채움)이라 못 쟀다 → BACKLOG 120b-3.
- 판당 수: 02 9단 `tierclean` 6/20 = 0.30 · `tierwrong` 1/20 = 0.05 · 위 표의 셋, 06 8단 `tierclean` 18/20 = 0.90 · `tierwrong` 16/20 = 0.80 · 위 표의 셋 — 모두 1 미만 → BACKLOG 120b-2(무게는 그대로).
- 골든: `golden_day_diff -MinDay 189 -SkipFrame` RESULT OK(100일 셋 다른 줄 0, 500은 first 191 · keys 175 · other 0), 칸 견줌 다른 줄 175(단 칸을 되돌리면 옛 줄과 같지 않은 줄 0, `/opponent_02/9` 첫 날 191 · `/opponent_06/8` 첫 날 220). 이벤트 골든 `EVENT DIGEST OK 72 skipped 0`. 첫 견줌은 옛 폴더에 100일 골든 셋이 없어 `missing file` → `EARLY`로 멈췄고 메인이 사본을 채워 다시 돌렸다(도구 꼴).
- P1(패턴 찍기 눈 판정, 새 sonnet 하위 에이전트, b9 64장 · b8 58장 · e8 40장, 오류 0 · hint overlaps 0): ㉠ OK — 두 길 모두 네 점과 2 → 3의 되짚는 꺾임이 읽힘, 끝 고리 (오, 하)는 오른쪽 아래 패널 윗변에 닿을 뿐 읽힘, (왼, 하)는 패널과 안 겹치고 고리 3 번호가 내 칼자루에 조금 걸침. ㉡ OK — 9단은 기운 "Z", 8단 둘레는 마름모, 7단 되짚는 4점은 한 줄 뒤 왼 위로. ㉢ OK — 고리 1 · 3이 왼 줄 위 · 중 / 위 · 하로 번호 안 겹침, 빈 고리 2는 점선, 7단은 셋째가 가운데 하 · 오른 하라 자리로 갈림.
- 마지막 `check -Long` OK k1-8ad56f2(tests ALL PASS · storygold · storygold100 · storygold500 · storylong OK · 찍기 hint overlaps 0 · UI 202).
- **못 한 것**: `-Full`(계획 — 120d의 문서 커밋 앞) · playtester(계획 0) · 손맛(사용자 몫 — 볼 거리) · `legs9` · `cap9`의 해냄 수 띠 ③.

## 3. 계획과 다르게 구현한 것과 이유

- 없음. 사다리 안 밟음. 새 테스트 0.

## 4. 사용자가 결정해야 할 것

- 꼭 필요한 결정 없음. 대신 고른 것: `after_day` 갈래 없이 `after_tale`(`beatrice_show`는 이야기, 브루노는 사본 셋 가운데 `bruno_yard_kept`를 이름으로 — 3119), 브루노 9단의 꼴(가운데서 한쪽을 밀고 아래로 되짚어 반대쪽 끝까지 — 3120), 베아트리체 8단의 꼴(내민 베기와 같은 첫 두 타 뒤 셋째가 처음 내민 왼 줄로 — 3121), 까닭의 자리(브루노: 소식 9장 + 25 · 첫 문단 둘 · 117 한마디 그대로, 베아트리체: 쇼 한마디 넷 — 3122), `r08cfastlast`를 `-Tier 8`로 박음 · 띠 · 사다리(3123 · 3124).
- 볼 거리(판 아님, `docs/HANDOFF_BOARDS.md`): 연습 화면의 "브루노 9단" · "베아트리체 8단" — 되짚는 길이 읽히는가 · 셋째 고리를 보고 손을 옮기는 맛이 7단과 갈리는가 · 소식 · 첫 문단 · 한마디가 단을 납득시키는가 · 판당 수.
- BACKLOG: 117-4 닫음 · 120-1(9장을 202일차에 여는 두 손이 9단을 까닭보다 먼저 만남) · 120b-2(판당 수 1 미만) · 120b-3(`legs9` · `cap9` 해냄 수를 못 쟀음) · 120b-4(끝 고리가 패널 윗변에 닿음 · 칼자루에 걸침 — 뷰).

## 5. 다음 작업 제안

- **120c**(planner부터): 08 코르넬리아 8단 — 궤적 ㉣ `marketday_4` 168 또는 ㉥ `ferry_3` 177 + 노트 227행 S2의 늦은 단 첫 판 사본. 같은 번호라 `/clear` 없이 잇되 컨텍스트 200k 이상이면 끊는다.
- 그 뒤 120d(12 페루초 7단 + 놀라움 · 13 마르치아 7단 — 문서 커밋 앞 `-Full -Long`, 뒤 `/clear` → 121).

## 규칙 갈래에 알릴 파일

- `data/opponents/opponent_02.tres` — `tier_9`(189일차): 되돌려 휩쓸기 뿌리 `pattern_sweep_back_t9`에 길 둘 "떼어 놓는 휩쓸기"(`sweep_part_r` · `sweep_part_l`) · 걸음 사본 셋(`part_*`). 버릇 · 기본 공격 · 판정 칸 0줄. `-Tier last`로 재는 02 봇(`tierclean` · `tierwrong`)은 새 단이 들고, **`r08cfastlast`는 `-Tier 8`로 박았다**(`tests/verify.ps1` 465행 — 합칠 때 그 줄).
- `data/opponents/opponent_06.tres` — `tier_8`(206일차): 길 둘 "다시 내민 베기"(`route_encore` · `route_encore_low`) · 뿌리 `root_t8`. `dojo_2`(관중 앞에서 — 헛손질 재주)는 모든 단에서 그대로 선다(T551). R08f-2: 02 · 06의 2막 늦은 단이 이 가지에 들었다.
- 의뢰 글: `data/commissions/variants/concetta_stall.tres` · `pippo_cap.tres`(첫 문단 한 문장 — 버릇 귀띔 문장은 그대로), `beatrice_show.tres`(한마디 넷). 사연을 고친 판은 T349 · T572 · T601 · T609에 걸린다.
- 소식: `data/story/news/bruno_apart.tres`, `data/day_schedule.tres`(news 하나 · `load_steps` 425 — 합칠 때 다시 셈).
- 테스트: `tests/story_tables.gd`(`LATE_TIERS` 둘) · `tests/style_tests.gd` · `tests/week2_frame_tests.gd`(날 표) · `tests/sixth_opponent_tests.gd`(8단 표 · 항목 8) · C1b ⑧이 고친 파일. `scripts/` 0줄.
