# 보고서 095b — 염색장 사람들: 토마소 S1 · 넬라 S1 · 소식 둘 (2026-12-10)

계획 `docs/plans/095b-dyers-folk.md` v1, 결정 2710~2722. 가지 `story-095b`(`story-095` + 공용 5ac201b + `story-096e` 55fae74, 작업 나무 `C:\godot\bravi-095`). 커밋: 계획 v1 `1e51242` · 합침 `f85da22` · C1 `6548863` · C3(이 문서의 커밋).
검토 라운드 1 — design APPROVE · tech APPROVE.

## 1. 한 일

- **새 의뢰 둘**(`data/commissions/variants/`): `porter_price` — 품팔이 토마소 × 14 우고, 칼 든 팔 유효타만(스침 감점 0 · 딴 데 유효타 -30), 골목, 문 `knot.dyers`. `washer_bank` — 세탁부 넬라 × 13 마르치아, 첫 피, 광장, 문 `knot.dyers`. 두 의뢰 모두 `success_flags` · `sets_flags` · `excluded_flags` · 짝 없음.
- **이야기 둘**(`data/tales/`): `porter_price`(`from_day` 80) · `washer_bank`(85).
- **머리 날 파일 둘**(새): `data/days/day_80.tres` = `porter_price` + `tail_b3` 13판, `day_85.tres` = `washer_bank` + `tail_b1` 14판.
- **소식 둘**(`data/story/news/`): `dyers_pact`(requires `knot.dyers`)와 `washer_downstream`(excluded `knot.dyers`) — `scar` + 5일, 배타.
- **일정**(`data/day_schedule.tres`): ext 여섯, `load_steps` 181 → 187, `days` 80 · 85번째 칸 `tb_3` → `d_day80` · `tb_1` → `d_day85`(칸 수 518 그대로), `tales` · `news` 끝 둘씩.
- **노트**(`docs/story/characters.md`): 토마소 · 넬라 · 라파엘레 S1 · 나오는 판, 우고 · 마르치아 나오는 판(8줄).
- **표 · 명단**(테스트 함수 0줄 · `scripts/` 0줄 · 상대 파일 0줄): `chain_tests.gd` `GATED_ONE_OFFS` +2줄, `score_script_tests.gd` T490 줄 +4(`ROW_COUNT` 74 → 78), `sequence_tests` · `timed_tests` · `provoke_tests`의 의뢰 수 125 → 127, 명단 `counter_art_tests` `PORTRAITS` · `stage_tests` `ASSIGNED` · `second_opponent_tests` 182 · 184행.
- **골든**: `story_walk_100` · `tale_walk_100` · `tale_walk_100_nostory` · `story_walk_500` 다시 씀.
- **문서(C3)**: `docs/DECISIONS.md`(계획 095b 절 2710~2722 + 실행 줄), `docs/story/characters-audit.md`(토마소 · 넬라 · 라파엘레 · 우고 · 마르치아 줄 · 56 · 68행), `docs/rules/commissions.md`(`GATED_ONE_OFFS` 다섯 줄 · 두 판), `docs/rules/day-and-reputation.md`(머리 날 파일 80 · 85 · 87 · 90일차), `docs/BACKLOG.md`(095b-1 · 095b-2), `docs/HANDOFF_BOARDS.md`(볼 거리), `docs/plans/091-long-run-roadmap.md`, `docs/PROGRESS.md`, `CLAUDE.md` 9장, `docs/HANDOFF.md` · `docs/HANDOFF_HISTORY.md`, 이 보고서.

## 2. 확인한 것 / 못 한 것

- **글자 수**: `porter_price` 사연 234(126 / 108) · 해냄 42 · 못 해냄 44 · 부분 35 · 돌려보냄 32 · 흥정 받음 35 · 거절 31. `washer_bank` 사연 245(146 / 99) · 43 · 37 · 38 · 26 · 29 · 31. 소식 `dyers_pact` 49 · `washer_downstream` 52. 글은 계획 초안 그대로(줄인 것 0).
- **걷기**(`run_story_walk.ps1 -Mode base -Hands always,half,halfb`, 구현 전 V0 · 뒤 V1 모두 `RESULT: OK`, STORY WALK OK 300, error lines 0): `band` · `bandend` · `walkchain` · `walkknot` 다름 0(W2 안 걸림 — 엔딩 always 60 · half 81 · halfb 78 그대로, 한도 85 안). 다른 줄 47(그 가운데 `walkfoe` · `walkfoeweek` 30): `walkratio` 1-98 always 85/294(29%) → 87/294(30%) · half 86 → 88 · halfb 86 → 88, half의 1-end 84/243 → 85/243(35% 그대로), always 1-end 72/180(40%) 그대로. `walkfoe,always,1-98`: 13이 10 → 11, 14가 6 → 7, 05가 22 → 21, 12가 9 → 8. `walknews`의 `dyers_pact`: always 51일차 · half 65 · halfb 64(세 손 모두 약조 소식을 봄). `walksum` 돈 칸: always 16320 → 16309 · half 5125 → 5126 · halfb 4914 → 4902.
- **골든**(`golden_day_diff.ps1 -MinDay 80` → `RESULT: OK`): `story_walk_100` 처음 다른 날 80 · 끝 100 · 바뀐 열쇠 23, `tale_walk_100` 80~85 · 4, `tale_walk_100_nostory` 80~100 · 63, `story_walk_500` 80~500 · 423. 79일차까지 글자까지 같음. 새 이름은 넷 모두 `porter_price` · `washer_bank`뿐. `OLD14` 셋 · 이벤트 골든은 SAME.
- **`INFO T424`**: 토마소 2 → 3/4(모자람 1) · 넬라 3 → 6/4(모자람 0) · 라파엘레 3/4(모자람 1) · 우고 5/4 · 마르치아 5/4. `INFO T411` 소식 19줄 · 장마다 1/2/5/11/0.
- **`check.ps1`**: 가지를 낸 뒤 합친 트리 `088d9e5` — 빠른 층 401 · 통계 층 9 · 스모크 · 카운터 · 골든 42 · 100 · 상대 57장 · 패턴 125장 OK, UI 92/156장까지 바탕과 같음(남은 64장은 다른 세션과 차례를 나눠 써 끝까지 못 돌림). C1 트리(골든 쓰기 전 `c4e37a6`): 빠른 층 401 ALL PASS · 통계 층 · 스모크 · 카운터 OK. 골든을 다시 쓴 트리 `674190a`: 빠른 층 401 ALL PASS · 통계 층 9 ALL PASS. 마지막 트리(문서까지)의 `check.ps1 -Turn story-095b -Budget 450 -Steps storygold500`: `CHECK: OK`(트리 `52726cb` — 빠른 층 401 · 통계 층 9 ALL PASS, 스모크 · 카운터 · 골든 42 · 100 · 500 · 상대 57장 · 패턴 125장 OK, UI 156장 모두 바탕과 같음 — 연습 목록 장도 SAME. 그 뒤 고친 것은 이 줄과 HANDOFF의 같은 줄 · 커밋 해시뿐). 확인 ③ 도중 뒤로 넘어간 셸이 메모리 부족으로 한 번 꺼졌고 사용자 말로 전경에서 이어 돌렸다.
- **못 한 것**: 게임 창 · 손맛(80일차 팔 × 우고 6단과 버릇의 발목 베기 · 85일차 첫 피 × 마르치아 6단), 사연 · 한마디의 화면 넘침(길이 테스트로만), 못 해냄 · 다친 손의 늦은 엔딩(W5 — 095c 뒤 `-Full`). playtester 0(새 화면 0).

## 3. 설계 문서와 다르게 한 것

- 096d2가 공용에 들기 전이라 `story-096e`(096d2 · 096e 포함)를 직접 받아 가지 `story-095b`를 냄(사용자 "95b 진행해줘").
- 작업 0c(알림 줄)를 계획 커밋이 아니라 C3에 함.
- 확인 ①(골든 쓰기 전 `check.ps1` 끝까지) · 확인 ②를 따로 끝까지 돌리지 않고(차례표를 096e2 세션과 나눠 써 한 번에 한 걸음씩) 빠른 층 · 통계 층까지만 보고 V1로 넘어감 — 마지막 트리에서 한 번에 OK까지 본다(BACKLOG 095b-2).
- `tale_walk_100_nostory`도 바뀜(계획은 SAME일 수 있다고 봄 — 처음 다른 날 80이라 기대 안).

## 4. 사용자가 결정할 것

- 없음(값 · 글은 임시 — 손맛 판에서). 볼 거리는 `docs/HANDOFF_BOARDS.md`의 095b 줄(`-Day 80` · `-Day 85`).

## 5. 다음

- **095c**: 실비오 S1 × 06은 83일차, 멧돼지 × 09 판의 자리는 BACKLOG 095b-1의 (가) · (나) · (다) 가운데 고름(결정 2725~2739, 같은 번호의 덧계획 — planner부터). `-Full`은 095c 뒤.

## 검토 라운드 1 — design APPROVE · tech APPROVE
