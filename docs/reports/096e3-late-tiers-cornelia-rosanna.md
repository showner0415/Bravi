# 보고서 096e3 — 늦은 단 ㄴ 셋째: 코르넬리아 7단 "봉인 가림" · 로산나는 1막 0, 096의 끝 (2026-12-11)

계획 `docs/plans/096e3-late-tiers-cornelia-rosanna.md` v1, 결정 2631~2641. 가지 `story-096e3`(작업 폴더 `C:\godot\bravi-096e2`, 096e2의 가지 `story-096e2-work`에서). 커밋: 계획 `4765977` · C1 `4a5f09b` · C3(문서). C2(사다리)는 없다.
검토 1라운드: design 1회 APPROVE · tech 1회 APPROVE(차단 0).

## 1. 한 일

- **코르넬리아 7단**(`data/opponents/opponent_08.tres`, 51일차부터 = `lace_3` 50 + 1): 길 "봉인 가림" 둘(`seal_d` · `seal_e` — 6단 길 D · E(세 번 두드림)와 칸 · 걸음 · 포즈가 같고 가림 `[0, 1]` · `[2, 1]`만 다름 — 짚은 두 줄을 가리고 마지막 줄을 비운다), 뿌리 `root_t7`, `tier_7`(새 sub_resource 넷, `load_steps` 57 → 61). 새 걸음 · 포즈 0. 길이 2.15 · 읽을 양 +18 · 겹침 6 × 2 = 12 ≥ 10. T113 안.
- **로산나(11) = 1막 0**: 데이터 · 테스트 0줄. `tests/story_tables.gd`의 `LATE_TIERS` 위 주석 한 줄, 노트 `rosanna` S1 〔노트만 → 097〕, BACKLOG 096e3-1, 로드맵 097 줄에 넘김.
- **까닭**(사본 없음): `chains/lace_3` 정산 한마디 셋("검사한 줄은 봉하겠소" — 코르넬리아 자신), `chains/lace_4` · `variants/customs_dice` 첫 문단에 한 문장씩(버릇 귀띔 문장 바로 앞). 새 의뢰 · 사본 · 날 파일 0.
- **표 · 테스트**(`scripts/` 0줄, 새 테스트 ID 0): `tests/story_tables.gd`(`LATE_TIERS` 한 줄 · 주석), `tests/eighth_opponent_tests.gd`(단 표 · 길 I · J · "봉인 가림"의 이름 갈래 · `_seal_errors` · 어김 단언 둘 · 연습 화면 단 수 7), `tests/style_tests.gd` · `tests/week2_frame_tests.gd`(단의 날 51), `tests/verify.ps1`(`hearingtiers` · `matteo4tiers` `'5,6'` · 주석 둘).
- **골든**: `story_walk_100` · `story_walk_500` 다시 씀, 이벤트 골든 08 넷. `tale_walk` 둘 · OLD14 42일 셋은 그대로.
- **노트**(`docs/story/characters.md`): 코르넬리아 S1 〔판〕 · 칼과 사연, 로산나 S1 〔노트만 → 097〕 · 칼과 사연.
- **문서(C3)**: `docs/DECISIONS.md`(계획 096e3 절 · 실행 ①~⑦), `docs/rules/duel.md` 108행, `docs/story/characters-audit.md`, `docs/BACKLOG.md`(096e-1 닫음 · 096e3-1~3), `docs/HANDOFF_BOARDS.md`(볼 거리), 로드맵 091(411 · 416행), `docs/PROGRESS.md`, `CLAUDE.md` 9장 한 구절, `docs/HANDOFF.md`(앞 문단은 `HANDOFF_HISTORY.md` 머리로 · 규칙 갈래 알림 줄), 이 보고서.

## 2. 확인한 것 / 못 한 것

- **바탕**: 096e2의 덜 돈 확인 ③을 먼저 끝냈다 — `check.ps1` 세 번 이어 `CHECK: OK`(트리 df94488).
- **글자 수**: `lace_3` 정산 한마디 해냄 52 · 못 해냄 50 · 부분 45(상한 56). `lace_4` 사연 261(첫 문단 164) · `customs_dice` 241(첫 문단 176)(T117 280 안). 옛 글 인용 Grep 0건.
- **확인 ①**(C1 트리, `-Bots tierclean,tierwrong,hearingtiers,matteo4tiers`, 두 번 이어): 빠른 층 401 · 통계 9 ALL PASS, 스모크 · 카운터 23 · storygold(42) · 상대 찍기 57 · 패턴 찍기 125 · UI 156(바탕과 같음) · 봇 넷 OK, `fail:`은 `storygold100`(골든 다시 쓰기 전)뿐(`storygold500`은 기본 걸음이 아니라 요약에 없음).
- **V1 걷기**: 여섯 갈래 325줄 다름 0.
- **V1 골든**: `story_walk_100` · `story_walk_500`만 바뀜(처음 다른 날 56 · 마지막 72, 다른 줄 둘씩, 08 단 6 → 7 치환으로 설명 안 되는 줄 0), `tale_walk` 둘 · OLD14 42일 셋 그대로. 이벤트 골든 쓰기 전 건너뜀 4(모두 08) → `EVENT DIGEST OK 56 skipped 0`.
- **V2 봇 표**(6단 V0 → 7단, 20판, 띠 안):

| 단계 | 평균 판 길이(초) | 승 · 시간 초과 | 봉인 가림 판당 |
|---|---|---|---|
| `tierclean`(08) | 77.6 → 79.4 | 승 20 → 20 · 0 | 0.80 |
| `tierwrong`(08) | 62.6 → 65.5 | 승 6 → 7 · 0 | 0.80 |
| `hearingtiers` · `matteo4tiers` | V0과 글자까지 같음 | | |

- **V2b 한 번 재기**(60판): `lace4` 25.3 → 25.4초 · 100점 59 → 59 · 판당 0.22 / `dice` 66.0 → 64.7초 · 100점 60 → 60 · 0.82 / `coverblind`(가림 안 읽는 손) 85.4 → 81.7초 · 100점 60 → 59(시간 초과 1) · 0.87 · 판당 걸림 2.50 → 2.12(안 읽는 손이 덜 걸림 — 뜻한 결). 모두 띠 안, 사다리 없음. 판당 1 미만은 BACKLOG 096e3-2.
- **P1**(sonnet 눈 판정, 장은 `%TEMP%\bravi-096e3\pat-t7` · `pat-t6`): ㉠~㉣ OK. 눈 판정이 ㉠의 두 줄 표지(송곳 꼭지 둘)를 흐릿하게 읽어 메인이 `opponent_08-t7-p0-l8-engage.png` 한 장을 직접 봄 — 꼭지 왼 · 가운데, 3번 고리는 표지 없는 오른 줄, 상태 글 "봉인 가림 (1/3) · 왼쪽 상단"(BACKLOG 096e3-3).
- **확인 ③**(C3 문서 트리의 `check.ps1 -Full`): 세 번 이어 돌려 `CHECK: OK`(문서 트리 fadd46d — 빠른 층 401 · 통계 9 ALL PASS, 스모크 · 카운터 23 · storygold 42 · storygold100 · 상대 찍기 57 · 패턴 찍기 125 · UI 156 모두 OK · 바탕과 같음, fail 0). `INFO T424`는 cornelia `main 판 12/4 모자람 0` · rosanna `recurring_opponent 판 6/4 모자람 0`(새 의뢰 0이라 수는 그대로). 이 칸을 채운 커밋 트리는 문서 줄만 다르다.
- **못 한 것**: 창에서의 플레이(playtester 0 — 계획대로), 손맛(봉인 가림이 "표지를 읽은 것"으로 느껴지는가 — 볼 거리).

## 3. 계획과 다르게 한 것

- C1a와 C1b를 차례가 아니라 함께 돌렸다(파일이 겹치지 않아서 — 메인이 diff를 한 번에 봄).
- `_seal_errors`에 6단 길 목록 인자 `prev_routes`를 더했다(tech 검토 제안).
- P1의 패턴 찍기는 verifier가 `run_pattern_shots.ps1 -Only opponent_08 -Tier last/6 -Shots`로 따로 찍었다(tech 제안 — check의 찍기는 PNG를 안 남김).
- `golden_day_diff.ps1`은 파일이 아니라 폴더를 받는다.
- 확인 ①에서 떨어진 것은 `storygold100`뿐, UI 156장은 바탕과 모두 같다.
- 테스트 손댐은 계획대로다(옛 단언을 지우거나 느슨하게 한 것 0).

## 4. 사용자가 결정해야 할 것

- 없다(막는 물음 0). 볼 거리는 `docs/HANDOFF_BOARDS.md` "096e3이 더한 볼 거리". 알릴 것: 공용 `stage6-content`에 넣을 때는 가지 `story-096e3`을.

## 5. 다음 작업 제안

- **088**(1막 메인 인물 다시 쓰기 — 아델레 · 안셀모 · 니노 · 바스티아노 · 세라피나 · 마테오). 096이 끝났다. 번호가 바뀌어 `/clear` 뒤 "계획 계속 진행해줘". 갈래 095(`bravi-095`, 095c)와 규칙 갈래(판 R8)는 따로다.
- 덧걸음: 097이 로산나의 첫 늦은 단(096e3-1)과 코르넬리아 S2 소문 둘을 맡는다. 096e3-2의 첫 후보는 `root_t7`에서 길 D · E를 봉인 가림으로 바꾸기.

라운드 수 1 · 최종 판정: design APPROVE · tech APPROVE.
