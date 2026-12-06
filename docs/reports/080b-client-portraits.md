# 계획 080b 보고서 — 의뢰인 그림 다섯

- 계획: `docs/plans/080b-client-portraits.md` v2. 검토 2회 — v1 tech REVISE(T1 의뢰인 찍기 명령이 verify의 `counter` 걸음이 아니라 `tests\run_client_shots.ps1` 직접 실행) → v2 2회차 tech APPROVE. 디자인 검토는 해당 없음(판정 · 일정 · 상대 · `scripts/` 0줄). 최종 판정: APPROVE.
- 날짜: 2026-12-06. 가지 `story-080b`(worktree `C:\godot\bravi-076`). 결정 2302~2316(덧줄 2303a · 2307a · 2308a · 2310a · 2311a · 2313a · 2314a), 새 테스트 ID 없음.
- 커밋: 계획 v2 `5b15d68` · C1 `1f588ab` · HANDOFF 알림 `2d5bf18` · C2 `1c5193e` · C3(문서).

## 1. 한 일

- **의뢰인 그림 다섯**(20 → 25): 피포(`carnival_1~3`) · 라파엘레(`dyers_3` · `raffaele_pond`) · 브루노(`veteran_1` · `veteran_3`) · 로렌초(`lace_1`) · 오타비아(`veteran_2` · `veteran_4`). `NO_PORTRAIT`가 다시 비었다(그림 빠짐 0). 판 S-P의 고름은 사용자 "추천대로": pippo b(귀에 붓) · raffaele a(천을 팔에) · bruno a(군모를 벗어 쥠) · lorenzo a(가슴에 손) · ottavia b(손바닥 멈춤).
- **바르톨로를 뺐다**: 로드맵의 여섯 가운데 그가 `client_name`인 의뢰가 없다(결정 2302). 그를 처음 의뢰인으로 세우는 계획이 그림도 맡는다(BACKLOG 076-1).
- 생성 10장(다섯 × 후보 둘)이 모두 첫 시도에 나왔다. 다시 그리기 0, 쓴 장 10 / 몫 12.
- 새 색: 피포 웃옷 `#595437` · 오타비아 겉옷 `#49536F` · 라파엘레 앞치마 `#674F3E` · 쪽빛 `#4D6285`. 표정 새 줄 다섯(시치미 · 경계 · 자부 · 멋쩍음 · 허세).
- 변경한 파일(C1~C2, `git diff --stat eb1cabd..HEAD` — 48개): `assets/art/clients/` 새 그림 다섯 + `.import` 다섯 · `assets/MANIFEST.md` · 의뢰 열 개(`chains/carnival_1~3` · `dyers_3` · `lace_1` · `veteran_1~4` · `variants/raffaele_pond` — 각 세 줄) · 테스트 `tests/counter_art_tests.gd`(T77 · T167 · `NO_PORTRAIT`) · `tests/stage6_tests.gd`(주석) · `tests/client_shots.gd` · `tests/run_client_shots.ps1`(찍기 20) · `docs/STYLE_BIBLE.md` · `docs/style/STYLE_SPEC.md` · `docs/style/GENERATION.md` · `docs/style/basis/`(원본 다섯 + README) · `docs/style/prompts/080b-*`(열 개) · `docs/style/samples/080b-clients.html` · `docs/story/characters.md` · 계획 · HANDOFF.
- 문서(C3): DECISIONS(계획 080b 절) · 이 보고서 · `docs/rules/commissions.md` · BACKLOG(080-6 닫음, 076-1 고침, 080b-1~4) · 로드맵 074 · 091 · HANDOFF_BOARDS(판 S-P · S-O · K3-2 덧말) · PROGRESS · `CLAUDE.md` 9장 · HANDOFF · HANDOFF_HISTORY. `scripts/` · 상대 파일 · 판정 · 일정 · 골든 0줄.

## 2. 직접 실행해서 확인한 것 / 확인 못 한 것

확인한 것(verifier · 그림 준비 에이전트):

| 확인 | 결과 |
|---|---|
| tests | 329 ALL PASS(조각 84 · 80 · 82 · 83) |
| 의뢰인 찍기 | `CLIENT SHOTS OK 20`(headless · 창, 새 다섯의 상자 80,120,300,450) |
| UI | 149 SAME, DIFF 0 |
| 스모크 · `storygold` · `storygold100` | OK |
| `tests/golden` | diff 0 |
| `.import` 다섯 | uid 있음 · 밉맵 끔 |
| T176 | INFO — `raffaele.png`만 d2 화소 2 |
| 판 S5(눈) | 다섯 모두 이름 글 · 말풍선과 다투지 않고 찌꺼기 · 잘림 없음. 라파엘레 · 오타비아 · 브루노 · 로렌초(모자)가 아델레보다 조금 커 보임(약함 — 막지 않음) |
| 판 S1(굳은 확인) | 걸림은 자의 한계로 메인이 넘김(결정 2314a) — 라파엘레 a 앞치마 ↔ 비토리오 18.5°는 진짜 걸림을 넘긴 것 |

확인 못 한 것:

- 손맛 · 창에서의 실제 흐름(playtester를 부르지 않았다).
- 표정이 뜻대로 읽히는지 — 피포는 시치미보다 가벼운 놀람 쪽이라는 눈 판정이 있다. 사용자 눈이 필요하다.
- 봇 통계 · 결투 기록 골든은 계획대로 돌리지 않았다(판정 0줄).

## 3. 설계 문서와 다르게 구현한 부분과 이유

- 판 S1의 눈 확인을 따로 부르지 않고 그 판의 준비 에이전트(sonnet)가 판 장 한 장을 한 번 보고 함께 판정했다(판마다 새 에이전트는 지켰다).
- 판 S1을 사람마다 생성 직후가 아니라 열 장이 다 나온 뒤에 돌렸다(피포 먼저, 나머지 넷 동시에). 작업 1 · 2도 동시에 돌렸다.
- 바이블 4절 표정 표는 스물다섯이 아니라 23줄이었다(23 + 5 = 28, 결정 2308a).
- 시안 색 둘을 사전 읽기에서 옮겼다(피포 · 라파엘레, 결정 2307a). 스케치 크기를 판 S0 눈 확인 뒤 키웠다(새 다섯이 기존 스물보다 작아 보임, 결정 2310a).
- 실제 일정 골든은 `storygold` · `storygold100` 두 걸음과 `tests/golden` diff 0으로 봤다(넷을 따로 견주지 않음).

## 4. 사용자가 결정해야 할 것

1. 바르톨로를 뺀 것(로드맵의 여섯 → 다섯). 되돌리려면 088b에 한 사람을 더한다.
2. 판 S-P의 뒤집기 — 사람마다 다른 후보로 바꾸는 것은 생성 0장이다(고르지 않은 후보가 로컬 `docs/style/generated/`에 남아 있다).
3. 라파엘레 앞치마 ↔ 비토리오의 색(색조 차 18.5°). 거슬리면 남은 몫 2 안에서 다시 그린다.
4. worktree `C:\godot\bravi-076` · `bravi-092` · `bravi-094`를 지울지.

## 5. 다음 작업 제안

- **081(중간 점검)**: 한 번뿐인 판의 몫 · 35~54일차 23% · 53~55일차 머리 없는 셋 · 바르톨로 빈도. 계획 번호가 바뀌므로 /clear 뒤 "계획 계속 진행해줘".
