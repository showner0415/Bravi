# 보고서 095c — 장터와 광장: 마테오 × 멧돼지 · 실비오 × 베아트리체 · 소식 하나 (2026-12-11)

계획 `docs/plans/095c-market-and-square.md` v2, 결정 2725~2739. 가지 `story-095b`(작업 나무 `C:\godot\bravi-095`). 커밋: 계획 v2 `3f8025c` · C1 `46eb1b2` · C3(이 문서의 커밋). 095 묶음의 마지막 덧계획이다.
검토 라운드 2 — 1회차 design REVISE(D1) · tech REVISE(T1) → v2 → 2회차 design APPROVE · tech APPROVE.

## 1. 한 일

- **새 의뢰 둘**(`data/commissions/variants/`): `boar_ledger` — 길드장의 아들 마테오 × 09 멧돼지 4단, 몸통 유효타만(다른 부위 유효타 -30), 광장, 76일차. `silvio_band` — 향신료 상인 실비오 × 06 베아트리체 7단, 무장 해제 셋, 광장, 83일차. 둘 다 플래그 칸 없음 · 문 없음 · 한 글.
- **이야기 둘**(`data/tales/`): `boar_ledger`(`from_day` 76) · `silvio_band`(83).
- **머리 날 파일 둘**(새): `data/days/day_76.tres` = `boar_ledger` + `tail_6` 16판, `data/days/day_83.tres` = `silvio_band` + `tail_b6` 17판.
- **소식**(`data/story/news/boar_feast.tres`): `scar` + 6일, 조건 없음.
- **일정**(`data/day_schedule.tres`): ext 다섯, `load_steps` 187 → 192, `days` 76 · 83번째 칸 → `d_day76` · `d_day83`, `tales` 끝 둘, `news` 끝 하나.
- **노트**(`docs/story/characters.md`): 실비오 · 멧돼지 · 마테오 · 베아트리체.
- **표 · 명단**(테스트 함수 0줄 · `scripts/` 0줄 · 상대 파일 0줄): `chain_tests.gd` `ONE_OFFS` +2, `score_script_tests.gd` T490 줄 +4(`ROW_COUNT` 78 → 82), 의뢰 트리의 수 127 → 129(`sequence_tests` · `timed_tests` · `provoke_tests`), 명단 `counter_art_tests` `PORTRAITS` · `stage_tests` `ASSIGNED` · `second` · `sixth` · `ninth` 상대 테스트.
- **골든**: `story_walk_100` · `tale_walk_100` · `tale_walk_100_nostory` · `story_walk_500` 다시 씀.
- **문서(C3)**: `docs/DECISIONS.md`(계획 095c 절 2725~2739 + 실행 줄), `docs/story/characters-audit.md`(베아트리체 · 멧돼지 · 실비오 · 마테오 줄 · 56 · 68행), `docs/rules/commissions.md`(`ONE_OFFS` 열세 줄 · 두 판), `docs/rules/day-and-reputation.md`(머리 날 파일 83 · 76일차), `docs/BACKLOG.md`(095-2 · 095b-1 · 095b-2 닫음, 095c-1 · 095c-2), `docs/HANDOFF_BOARDS.md`(볼 거리), `docs/plans/091-long-run-roadmap.md`, `docs/PROGRESS.md`, `CLAUDE.md` 9장, `docs/HANDOFF.md` · `docs/HANDOFF_HISTORY.md`, 이 보고서.

## 2. 확인한 것 / 못 한 것

- **글자 수**: `boar_ledger` 사연 264(144 / 119 / 줄바꿈 1), `silvio_band` 사연 260(161 / 98 / 1), 소식 `boar_feast` 50. 한마디는 모두 한도 안(정산 56 · 흥정 44 — 구현자가 `.Length`로 셈).
- **작업 0**: 걷기 바탕은 095b V1의 `%TEMP%\bravi-095b\v1-walk.txt`를 그대로 씀(그 뒤 `data` · `scripts` 변경 0 — V0 생략). 새 이름 · 결정 번호 겹침 0.
- **확인 ①**(C1b 뒤, 트리 `d183544`, 한 번): 빠른 층 401(A 79 · B 98 · C 85 · D 139) · 통계 층 9 ALL PASS, `fail: -`, `CHECK: PARTIAL`(나머지 걸음은 예산으로 남김 — 계획대로 다시 돌리지 않음).
- **걷기 V1 ①**(`run_story_walk.ps1 -Mode base -Hands always,half,halfb`): `RESULT: OK`(STORY WALK OK 300, error lines 0). `walkchain` · `walkknot` 다름 0. 바탕과 다른 줄 69(`C:\Users\shown\AppData\Local\Temp\bravi-095c\walk-diff.txt`). 바탕 → 새:
  - `band,half,ch5` 78 → **77**(띠 68~78 OK), `band,half,end` 81 → **77**(85 이하 OK), `bandend,half` 81 → **77**(60~85 OK), `band,half+halfb,ch5` 78/75 → 77/75, `band,half+halfb,end` 81/78 → 77/78. `halfb`(ch5 75 · 엔딩 78) · `always`(엔딩 60)의 띠 줄은 그대로. **W2가 걸렸다 — 3번.**
  - `walksum` ch5: half `78/kept/81/3/2/1` → `77/kept/77/0/1/0`, always · halfb 그대로. 돈 칸: always 16309 → 16356 · half 5126 → 5129 · halfb 4902 → 4940.
  - `walkratio` 1막 창(1-end, 095-2): always 72/180(40%) → 72/180(40%), half 85/243(35%) → 83/231(36%), halfb 84/234(36%) → 85/234(36%). 1-98 창: always 87/294 → 89/294(30%), half 88 → 89/294(30%), halfb 88 → 90/294(30 → 31%). **세 손 모두 30% 이상 → 095-2 닫음, 095d 제안 없음**(결정 2735의 기준). 다만 55-74 창은 half · halfb 16/60(27%)로 그대로다.
  - `walkfoe`(1-98): 06 always 56 → 55 · half 55 → 54 · halfb 56 → 55, 09 모두 2 → 3, 01(바르톨로) half만 51 → 52(always · halfb 그대로). 1-end 창: half 06 44 → 39 · 09 2 → 3 · 04 22 → 20 · 02 16 → 14 · 13 5 → 4 · 14 4 → 2 · 10 3 → 2, halfb 06 42 → 41 · 09 2 → 3. `walkfoeweek` half: 10 `2,75` → `1,54` · 14 `2,74` → `1,56`. `walkfoesum,half,1-end` SAME(243 → 231 · 둘 다 SAME).
  - `walknews`의 `boar_feast`: always 52 · half 66 · halfb 65일차 — 세 손 모두 76 앞(W4 안 걸림).
- **골든**: ② `story_walk_100` · `tale_walk_100` · `tale_walk_100_nostory` · `story_walk_500` 네 골든 `RESULT: OK`. ③ `golden_day_diff.ps1 -MinDay 76`: `story_walk_100` 처음 다른 날 76 · 끝 100 · 바뀐 열쇠 27, `tale_walk_100` 76~100 · 29, `tale_walk_100_nostory` 76~100 · 29, `story_walk_500` 76~500 · 427, `RESULT: OK`(75일차까지 글자까지 같음). 새 이름은 넷 모두 `boar_ledger` · `silvio_band`뿐. `OLD14` 셋 · 이벤트 골든은 쓰지 않음(SAME).
- **`INFO T424`**(기대값 — 확인 ②의 INFO 줄로 맞댐): 실비오 4 → 5 · 멧돼지 2 → 4(판 하나 + 소식 하나) · 마테오 3 → 4 · 베아트리체 +1(11 → 12).
- 확인 ②: `check.ps1 -Turn story-095c -Budget 450 -Steps storygold500` → `CHECK: OK`(트리 `847cb0b` — 빠른 층 401 · 통계 층 9 · 스모크 · 카운터 · 골든 42 · 100 · 500 · 상대 57장 · 패턴 125장 · UI 156장 모두 바탕과 같음, `INFO T424` 실비오 5 · 멧돼지 4 · 마테오 4 · 베아트리체 12)
- 확인 ③: 같은 트리에서 `check.ps1 -Turn story-095c -Budget 450 -Full -Long` → `CHECK: OK`(`storylong` STORY WALK OK 3000 — 못 해냄 `fail` · 다친 손 `failhurt` 모두 5장 80(띠 1~80) · 엔딩 86(100 이하), `bandact,fail,1,edict,86,60-100,OK` · `bandact,failhurt,1,edict,86,60-100,OK`, `walkratio` 1-end `fail` 89/258(34%) · `failhurt` 89/172(52%) · `declinekey` 73/204(36%), 1-98 `declinekey` 84/294(29%))
- **못 한 것**: 게임 창 · 손맛(76일차 몸통 × 멧돼지 4단, 83일차 무장 해제 × 베아트리체 7단), 사연 · 한마디의 화면 넘침(길이 테스트로만 — BACKLOG 095-1 그대로). playtester 0(새 화면 0).

## 3. 설계 문서와 다르게 한 것

- **W2가 걸려 완료 기준 6의 "`band` · `bandend` 다름 0"을 못 채웠다**(결정 2739). 반반 손의 5장 열쇠가 78 → 77, 엔딩이 81 → 77로 당겨졌다. 띠(68~78 · 85 이하)는 모두 OK이고 엔딩은 늦어진 것이 아니라 당겨졌다. 76일차에 판 하나가 더 서서 번갈아 해내는 손의 차례가 한 칸 밀리면서, 5장 열쇠를 한 번 지고 사흘 걸려 끝내던 손이 첫날에 끝낸 것으로 **보인다**(까닭은 메인의 추정). 계획은 "다르면 멈추고 메인이 고른다 — 예: (나)"였고, 메인이 **76일차 그대로**를 골랐다 — (나)는 T426 ⑤ 라를 고치는 계획 v3가 필요한데 검토 2회 상한을 이미 썼다. 되돌리기: 쉽다.
- 계획 2727 · 2732의 흥정 받음 줄을 "대신 깊게는 베지 마십시오"로(design 2회차의 비차단 제안, 메인이 반영).
- BACKLOG에 계획 2738의 095c-1 말고 095c-2(W2)를 더했다.

## 4. 사용자가 결정할 것

- **76일차 그대로 둘지, (나)로 86 · 88 · 89 · 91 가운데로 옮길지.** 그대로 두면 반반 손의 5장이 77일차에, 엔딩이 77일차에 끝난다(띠 안). 옮기려면 T426 ⑤ 라를 넓히는 덧계획 095d가 든다(테스트 함수 한 줄 + 어김 단언). BACKLOG 095c-2 · `HANDOFF_BOARDS.md`.
- 값 · 글은 임시(손맛 판에서). 볼 거리는 `docs/HANDOFF_BOARDS.md`의 095c 줄(`-Day 76` · `-Day 83`).

## 5. 다음 작업 제안

- 095 묶음은 끝났다(095d 제안 없음 — 위 결정만 사용자 몫). 이 가지(`story-095b`)는 096e가 공용에 든 뒤에 공용에 합친다. 합칠 때는 늦게 드는 쪽이 골든을 다시 쓰고 수 · 명단은 합친 트리에서 다시 센다.
- 스토리 쪽 다음은 096e2 · 096e3(다른 세션이 진행 중), 규칙 갈래는 판 R8(사용자) 차례. 메인이 `/clear` 뒤 고르는 다음 계획.

## 검토 라운드 2 — design APPROVE · tech APPROVE (최종 판정)
