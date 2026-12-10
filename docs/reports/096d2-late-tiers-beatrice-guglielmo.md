# 보고서 096d2 — 늦은 단 ㄱ 둘째: 베아트리체 7단 · 굴리엘모 7단과 그 까닭 (2026-12-10)

계획 `docs/plans/096d2-late-tiers-beatrice-guglielmo.md` v1, 결정 2593~2605. 가지 `story-096d2`(공용 `stage6-content` — 096d · R08d · U01 위). 커밋: 계획 v1 + HANDOFF 알림(0c) `fefa133` · C1 `17b616b` · C3(문서). C2(사다리)는 없다.
검토 1라운드: design 1회 APPROVE · tech 1회 APPROVE(차단 0, 비차단 제안 하나씩).

## 1. 한 일

- **베아트리체 7단**(`data/opponents/opponent_06.tres`, 57일차부터 = `lace_4` 56 + 1): 길 "내민 베기" 둘(`route_shown` — 왼상 > 오상~ > 중중 · 중하 / `route_shown_low` — 왼상 > 중상~ > 오하), 뿌리 `root_t7`, `tier_7`. 6단까지 늘 헛손질이던 왼 위 첫 칸이 진짜로 온다. 6단 걸음을 다시 엮음 — 새 걸음 · 포즈 0, `load_steps` 53 → 57.
- **굴리엘모 7단**(`data/opponents/opponent_07.tres`, 67일차부터 = `wedding_3` 66 + 1): 길 "선 채 찍기" 둘(`r_gate3` · `r_gate4` — 세 번 · 네 번 찍기에서 `withdraw`만 뺌, 빈틈 1.3 그대로), 뿌리 `root_t7`, `tier_7`. `load_steps` 50 → 54. 버릇 · 밀치기 · 기본 공격 · 판정 칸 0줄.
- **까닭**: `chains/lace_4` · `chains/wedding_3` 정산 한마디 셋씩, `variants/milliner_hold`에 `excluded_flags ["knot.lace"]`, 새 한 갈래 사본 `variants/milliner_hold_s1_done`(`requires_flags ["knot.lace"]`, 조건 값은 S0 그대로), 날 파일 다섯(`tail_3` · `tail_b3` · `day_66` · `day_73` · `day_87`)에 S0 바로 뒤 자리.
- **표 · 명단**(`scripts/` 0줄): `tests/story_tables.gd`(`LATE_TIERS` 둘 · `RECURRING_STEPS` 하나), `week2_frame_tests.gd` · `style_tests.gd`(`FROM_DAYS`), `score_script_tests.gd`(T490 둘 — `ROW_COUNT` 74), `counter_art_tests.gd` · `stage_tests.gd` · `second_opponent_tests.gd` · `sixth_opponent_tests.gd`(명단), `sixth_` · `seventh_opponent_tests.gd`(7단 줄 — 3번), `sequence_` · `timed_` · `provoke_tests.gd`(의뢰 수 125 — 3번), `tests/verify.ps1`(`wed3*` `-Tier 6` · `markettiers` · `amendstiers` `'5,6'`).
- **골든**: 100일 셋 · 500일 다시 씀, 이벤트 골든 06 · 07 여덟 줄. OLD14 42일 셋은 그대로.
- **노트 셋**(`docs/story/characters.md`): 베아트리체 · 굴리엘모 S1 〔판〕, 클라라 · 베아트리체 나오는 판에 사본.
- **문서(C3)**: `docs/DECISIONS.md`(계획 096d2 절 · 실행 ①~⑦), `docs/rules/duel.md`(61 · 63 · 106 · 108행), `docs/rules/commissions.md`(되풀이 사본 문단), `docs/story/characters-audit.md`, `docs/BACKLOG.md`(096d2-1~5), `docs/HANDOFF_BOARDS.md`(볼 거리), 로드맵 091, `docs/PROGRESS.md`, `CLAUDE.md` 9장 한 구절, `docs/HANDOFF.md`.

## 2. 확인한 것 / 못 한 것

- **단 셈**(사다리 없음): 06 길이 0.9 + 0.6 + 0.65 = 2.15초 · 타격 3 · 간격 0.6 · 0.65 · 읽을 양 +15. 07 길이 2.05초(3타) · 2.6초(4타) · 간격 0.55 이상 · 읽을 양 +18 · 빈틈 1.3. 예비 0.9초 그대로.
- **글자 수**: 정산 한마디 `lace_4` 48 · 52 · 55, `wedding_3` 51 · 50 · 51, 사본 해냄 49 · 거절 26(상한 56). 사본 사연 222자(139 / 82, 문단 둘 — T117 안), 첫 문단 끝 문장이 06 "챙" 귀띔.
- **확인 ①**(트리 `60d6493`, `verify.ps1`을 고쳐 Full로 고름, `-Bots` 넷): fast A 79 · B 98 · C 86 · D 101 PASS · stats 9 PASS · smoke · counter · `storygold`(OLD14) OK · 상대 찍기 57 · 패턴 찍기 125 · UI 156 같음. `storygold100`만 FAIL(다시 쓰기 전 — 57째 줄부터, 기대한 것).
- **V1 걷기**: 여섯 갈래 줄 325 ↔ 325, 다름 0.
- **V1 골든**: 넷 쓰기 `RESULT: OK`. `golden_day_diff -MinDay 57` → OK — 처음 다른 날 `story_walk_100` 57(키 43) · `tale_walk_100` · `_nostory` 59(12) · `story_walk_500` 57(444), 다른 칸(other) 0. 이벤트 골든: 쓰기 전 건너뜀 여덟이 모두 06 · 07 → 쓰기 → `EVENT DIGEST OK 56 skipped 0`. `git status`의 골든은 다섯(OLD14 셋 없음).
- **V2 봇 표**(V0 → 새, 띠 2601):

| 단계 | 줄 | 평균 판 길이(초) | 시간 초과 | 100점 | 판당 수 | 띠 |
|---|---|---|---|---|---|---|
| `tierclean` | 06 | 89.2 → 91.8 | 1 → 0 | — | 내민 1.55 | 안 |
| `tierclean` | 07 | 86.9 → 92.5 | 0 → 0 | — | 선 채 1.5 | 안 |
| `tierwrong` | 06 | 84.3 → 75.8 | 0 → 0 | — | 내민 1.35 이상 | 안 |
| `tierwrong` | 07 | 77.6 → 73.5 | 0 → 0 | — | 선 채 1.2 | 안 |
| `widehold7`(`milliner_hold`) | 06 | 77.2 → 78.9 | 0 → 0 | 60 → 60 | 내민 1.52 | 안 |
| `widehead7`(`bet_head`) | 07 | 70.9 → 70.9 | 0 → 0 | 60 → 60 | 선 채 1.12 | 안 |
| `wed3` · `wed3wrong` | 07(6단) | V0과 글자까지 같음 | | | | 안 |

  `tierwrong`은 패배가 늘었다(06 7 → 12 · 07 12 → 14, 20판 · 실수율 0.10의 손) — 띠의 칸은 아니고 판이 짧아진 까닭이다. `tierwrong` 06의 판당 수는 로그 줄이 잘려 앞 세 열쇠의 합(27/20)이다.
- **P1**(sonnet 눈 판정, 패턴 찍기 여덟 장): ㉠ 내민 베기의 1번 고리가 실선이고 속임 베기의 점선 1번과 한눈에 갈림 — OK ㉡ 내민 베기는 왼쪽 위 칸에 초록 테두리 — OK ㉢ 선 채 찍기의 마지막 고리 아래 꺾쇠 없음 · 치고 빠지기에는 있음 — OK ㉣ 고리 3 · 3 · 4개가 다 보이고 상태 글자("내민 베기 (1/3)" · "선 채 찍기 (1/3)" · "(1/4)")와 안 겹침 — OK(1번 고리가 위쪽 HUD 판에 걸리나 읽힌다).
- **확인 ③**(문서 뒤 트리 `3deabae` — 그 뒤 이 줄만 고침): `check.ps1 -Turn story-096d2 -Budget 450` → `CHECK: OK`. fast A 79 · B 98 · C 86 · D 101 PASS · stats 9 PASS · smoke · counter · `storygold` · `storygold100` OK · 상대 찍기 57 · 패턴 찍기 125 · UI 156 모두 바탕과 같음. `-Full`은 096e 뒤.
- **못 한 것**: 창에서의 플레이(playtester 0 — 계획대로), 선 채 찍기의 "자리의 대가"(밀치기 수 · 밀착에서 시작한 예비 수 — BACKLOG 096d2-3), 손맛(볼 거리).

## 3. 계획과 다르게 한 것

- **테스트 함수에 손댐**(계획은 0줄): 끝 단을 6단으로 박은 `sixth_` · `seventh_opponent_tests.gd`가 떨어져(T136 · T138 · T141 · T142 · T143 — 위험 W1) 표에 7단 줄을 더했다. 새 길의 이름("내민 베기" · "선 채 찍기")이 고유 이름과 달라 이름 견줌 두 곳이 새 표 `ROUTE_HEAD_NAMES`를 보게 했다. "6단" 단언은 그대로 두고 "7단" 확인을 더했다(지우거나 느슨하게 한 단언 0).
- **규칙 갈래 테스트 셋**(T514 · T517 · T520)의 의뢰 수 124 → 125: 계획이 못 본 겹침. HANDOFF 알림 줄에 더했다.
- **`markettiers` · `amendstiers`도 `'5,6'`으로**(tech 검토 제안).
- 계획 70행의 빈틈 "0.9"는 오타라 1.3으로, T490 실수 띠는 45로(tech 검토의 손셈과 같다).
- design 검토의 제안(07의 밀치기 수 견줌)은 재지 못해 BACKLOG로.

## 4. 사용자가 결정해야 할 것

- 없다(막는 물음 0). 볼 거리는 `docs/HANDOFF_BOARDS.md` "096d2가 더한 볼 거리" — 내민 베기가 길든 손만 벌하는지, 선 채 찍기가 결로 느껴지는지, 굴리엘모의 까닭이 한마디 하나로 충분한지.

## 5. 다음 작업 제안

- 096e(05 · 08 · 11~14의 늦은 단 — 같은 번호의 덧계획). `-Full`은 096e 뒤(097 앞).
- R08f 뒤의 덧걸음: 굴리엘모 `bet_head` S1 사본(096d2-1).
