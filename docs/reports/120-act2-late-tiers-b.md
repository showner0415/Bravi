# 계획 120 — 2막 늦은 단 ㄴ 첫째: 굴리엘모 8단 · 바스티아노 4단 (2026-12-16)

계획 `docs/plans/120-act2-late-tiers-b.md` v2(검토 2회 — 1회차 design REVISE D1 · D2, tech REVISE T1 → v2, 2회차 둘 다 APPROVE). 가지 `story-120`(`story-119` dc4c697에서 냄), 작업 폴더 `C:\godot\bravi-096e2`. 결정 3107~3118, 새 번호 테스트 0(다음 빈 결정 3119, 다음 빈 테스트 T474).

## 검토 라운드

- 1회차: design REVISE — D1 199일차 `lucia_remeasure`에서 4단을 까닭 없이 만남(9장을 202일차에 여는 손), D2 `rite_anselmo` 실패 한마디가 버텨서 진 손에게 틀림. tech REVISE — T1 소식 `bastiano_stand`의 `wait_days` 2가 `news_problems`(열쇠가 다시 오는 날)에 걸림 → 3.
- 새 planner가 v2로 반영(D1: `lucia_remeasure` 첫 문단 끝에 한 문장 · D2: 실패 한마디를 "깨졌거나 그가 끝내 버텼소"로 · T1: 3).
- 2회차: design · tech 둘 다 APPROVE.

## 1. 한 일

- **계획 v2 1b02450**.
- **C1 f9e522c — 노트 · 데이터 · 표 · 글 · 테스트**: `data/opponents/opponent_07.tres`(새 sub_resource 여섯 — `st_line_l` · `st_line_r` · `r_line_l` · `r_line_r` · `root_t8` · `tier_8`, `load_steps` 54 → 60) · `data/opponents/opponent_10.tres`(열넷 — `b7_*` 걸음 · 길 열둘 · `wd7_root` · `tier_4`, 55 → 69) · `data/story/news/guglielmo_line.tres` · `bastiano_stand.tres` · `data/day_schedule.tres`(news 둘, `load_steps` 422 → 424) · 글: `data/commissions/story/rite_anselmo.tres`(한마디 셋 49 · 45 · 46자) · `variants/beatrice_show` · `giovanna_inlaw` · `lucia_remeasure` · `cecilia_drill` · `raffaele_sluice`의 첫 문단 한 문장(사연 245 · 199 · 231 · 208 · 207자, 줄일 꼴 안 씀) · 테스트 `tests/story_tables.gd`(`LATE_TIERS` 두 줄 · `after_chapter` 갈래) · `character_tests.gd`(T427) · `week2_frame_tests.gd`(T196) · `style_tests.gd` · `tenth_opponent_tests.gd`(`FROM_DAYS` · `TIER_NAMES` · `ROUTE_COUNTS` 배열 · T252 · T255) · `seventh_opponent_tests.gd`(`FROM_DAYS` · `BAG_SIZES` · `ROUTE_SPECS` · `TIER_ROUTES` · `TIER_NAMES` · T143 ③) · `docs/story/characters.md`(guglielmo · bastiano · lorenzo S2 구절).
- **C2 872dfe6 — 골든**: `tests/golden/story_walk_500.txt`(165일차부터 100줄) · `tests/golden/event_digest.txt`(07 · 10 여덟 줄). 사다리 없음 — 봇 띠 안.
- **C3 — 문서**(이번): `docs/DECISIONS.md`(3107~3118 + 커밋 줄 + 실행 줄) · `docs/rules/duel.md`(굴리엘모 단 괄호 · 치고 빠지기 줄 · 빌린 손 단 넷 · 4단 구절) · `docs/story/characters-audit.md`(120 배정 줄 · guglielmo · bastiano 줄) · `docs/BACKLOG.md`(093-4 · 112-1 닫음, 093-6 · 096e2-2 · 112-3 · 117-4 · 119-7 한 구절, 새 120-1 · 120-2 · 120-3) · `docs/HANDOFF_BOARDS.md`(계획 120의 볼 거리) · `docs/plans/097-act2-roadmap.md`(315 · 183행) · `docs/PROGRESS.md` · `CLAUDE.md` 9장 진행 줄 ① · `docs/HANDOFF.md` · `docs/HANDOFF_HISTORY.md` · 이 보고서.

단 셈(사다리 안 씀):

| 상대 | 단 · 날 | 새 길 | 길이 | 타격 · 간격 | 판당(뿌리를 고를 때) |
|---|---|---|---|---|---|
| 07 굴리엘모 | 8단 "한 줄 찍기" · 165일차(= 9장 `min_day` 164 + 1) | 둘(한 기둥 위 → 아래 → 가운데, 왼 · 오른) | 2.05초 | 3타 · 0.55 · 0.6 | 열 길 가운데 둘 |
| 10 바스티아노 | 4단 · 165일차(엇박을 내려놓고 굴리엘모 7단 치고 빠지기 뿌리를 빌림) | 여덟 길(판정 값째 사본) | 2.6초(가장 긴 길) | 4타 · 0.55 이상 | 여덟 길 가운데 선 채 찍기 둘 · 치고 빠지기 셋 |

새 포즈 0 · 새 의뢰 0 · 새 날 파일 0 · 막는 법 줄 0 · `scripts/` 0줄 · 버릇 · 판정 값 0줄.

## 2. 직접 실행해서 확인한 것 / 못 한 것

- V0 `check -Bots tierclean,tierwrong` OK(k1-4e01023) — 바탕 로그.
- C1 `check`: tests ALL PASS(A 105 · B 129 · C 147 · D 91), UI 98 same, `storygold` · `storygold100` OK. `storygold500`만 FAIL(165째 줄 — 계획 3114가 C2에서 다시 쓰는 자리)인 채 커밋했다.
- 봇 60판(V1): `tierclean` 07 t7 → t8 평균 92.5 → 90.1초 · 10 t3 → t4 64.1 → 58.2초, `tierwrong` 07 73.5 → 72.2초(패 14 → 13) · 10 56.2 → 56.8초(패 10 → 8), 시간 넘김 모두 0, 다른 상대 줄은 V0과 글자까지 같음.
- 한 번 재기 일곱(앞 단 → 새 단, 평균 판 길이 / 100점 / 진 판): ㉮ apron2 70.7 → 65.8초 / 60 → 60 / 0 · ㉯ head2 70.9 → 66.0초 / 0 → 0 / 0 · ㉰ show8 재주 손 26.5 → 26.8초 / 50 → 51 / 10 → 9 · ㉱ inlaw8 22.4 → 22.5초 / 57 → 58 / 3 → 2 · ㉲ rite4 40.6 → 39.6초 / 60 → 60 / 0 · ㉳ drill4 54.9 → 54.8초 / 60 → 60 / 0(쉬워짐 없음 — 120-4는 만들지 않음) · ㉴ remeasure4 49.7 → 47.1초 / 6 → 6 / 0. 모두 띠 안.
- 판당 수: 07 8단 한 줄 찍기 apron2 0.93 · head2 0.93 · show8 재주 손 0.40 · inlaw8 0.23(1 미만 → BACKLOG 120-2, 무게는 그대로) · 10 4단 rite4 1.42 · drill4 1.73 · remeasure4 1.58.
- 골든: `golddays … first,165,last,498,keys,100,other,0` RESULT OK(다른 칸은 `opponent_07` 7 → 8 98칸 · `opponent_10` 3 → 4 2칸뿐). 이벤트 골든 `EVENT DIGEST OK 72 skipped 0`.
- C2 뒤 `check -Long` `CHECK: OK` k1-cb5c8e6(storygold · storygold100 · storygold500 · storylong OK, 찍기 opponent 57 · pattern 7 OK, hint 겹침 0).
- P1(패턴 찍기 눈 판정, 새 sonnet 하위 에이전트, 07 8단 40장 · 7단 34장 · 10 4단 49장): ㉠ OK — 세 고리가 한 기둥에서 번호가 안 겹치고 읽힘, 다만 오른쪽 길의 아래 2번 고리가 오른쪽 아래 패널 위 가장자리에 걸치고 3번 고리가 작고 흐림(120-3) ㉡ OK — 7단은 세 칸에 흩어지고 8단은 세로로 쌓여 한눈에 갈림 ㉢ OK — 치고 빠지기는 4번 고리 아래 꺾쇠, 선 채 찍기는 없음(몸과 고리의 대비가 약간 약함).
- **못 한 것**: `-Full`(계획 — 120d의 문서 커밋 앞) · playtester(계획 0) · 손맛(사용자 몫 — 볼 거리).

## 3. 계획과 다르게 구현한 것과 이유

- `tests/seventh_opponent_tests.gd` T143 ③ 연습 화면 단 고르기 항목 7 → 8 — 계획의 명단(3112)에 없어 첫 check가 실패했고 메인이 한 줄 고쳤다.
- 작업 0ⓓ의 규칙 갈래 알림을 작업 전이 아니라 C3에서 적었다.
- V2b와 골든 다시 쓰기를 verifier 한 묶음으로, P1은 찍기와 눈 판정을 새 sonnet 하위 에이전트 하나가 했다.
- C1 확인 ①은 `storygold500`만 FAIL인 채 커밋했다(C2에서 다시 쓰는 자리).
- 길 이름 "한 줄 왼쪽" · "한 줄 오른쪽"은 구현자가 지었다(계획은 "한 줄 찍기" 한 이름만).

## 4. 사용자가 결정해야 할 것

- 꼭 필요한 결정 없음. 대신 고른 것: 나눔(120 = 07 · 10, 120b = 02 · 06, 120c = 08 + S2 사본, 120d = 12 + 놀라움 · 13)과 0 셋(04 · 05 · 14) · 113a-4는 받지 않음(3107), 한 줄 찍기의 꼴(3109), 바스티아노가 빌리는 칼(3110), 소식 둘의 날과 첫 귀띔의 자리(3111), 띠 · 사다리(3113).
- 볼 거리(판 아님, `docs/HANDOFF_BOARDS.md`): 연습 화면의 "굴리엘모 8단" · "바스티아노 4단" — 세 고리가 읽히는가, 따라붙는 맛, 소식 · 귀띔이 단을 납득시키는가, 판당 수.
- BACKLOG: 120-1(9장을 늦게 여는 손은 8단을 소식보다 먼저 만남 — 약 37일) · 120-2(한 줄 찍기 판당 수 1 미만 — 무게 올릴지) · 120-3(오른쪽 길 2번 고리 가장자리 · 3번 고리 흐림 — 뷰).

## 5. 다음 작업 제안

- **120b**(planner부터): 02 브루노 9단 189일차 · 06 베아트리체 8단 206일차(`LATE_TIERS`에 `after_day` 갈래) · 117-4 한마디 맞춤. 같은 번호라 `/clear` 없이 잇되 컨텍스트 200k 이상이면 끊는다.
- 그 뒤 120c(08 코르넬리아 8단 + S2 사본) · 120d(12 페루초 7단 + 놀라움 · 13 마르치아 7단 — 문서 커밋 앞 `-Full -Long`, 뒤 `/clear` 다음 121).
