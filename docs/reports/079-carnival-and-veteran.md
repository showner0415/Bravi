# 계획 079 보고서 — 연계 ③ 사육제의 가면 · ④ 퇴역병 브루노(판 일곱 · 매듭 · 도시 소식 넷)

- 계획: `docs/plans/079-carnival-and-veteran.md` v2. 검토 2회 — 1회차 design REVISE(D1 · D2) · tech REVISE(T1~T6), 2회차 design APPROVE · tech APPROVE.
- 날짜: 2026-12-06. 가지 `story-079`(worktree `C:\godot\bravi-076`). 결정 2255~2270, 새 테스트 T428.
- 커밋: 계획 `698b1d7` · C1a `6d7e801` · C1 `e043ec0` · C2 `4c67219` · C3 `d67f663` · C4(문서).

## 1. 한 일

- **연계 ③ 사육제의 가면 `carnival`**(18 · 25 · 30일차, 의뢰인 피포 × 상대 로산나): 대련(1단) → 칼 든 팔(2단) → 머리(3단). 끝 판을 해내면 `carnival_kept` — 가면이 떨어지고 로산나가 맨얼굴로 절한다(글로만, 그림 0장).
- **연계 ④ 퇴역병 브루노 `veteran`**(36 · 41 · 47 · 52일차): 브루노 × 굴리엘모 첫 피 → 오타비아 × 로산나 다리(5단) → 브루노 × 코르넬리아 칼 든 손 → 오타비아 × 굴리엘모 대련. 끝 판을 해내면 `veteran_kept`.
- **장의 매듭** 3장 2 · 4장 3 · 5장 4. **도시 소식 넷**(끝 판의 결과로 둘 가운데 하나씩): `carnival_face` / `carnival_mask`(3장 뒤 6일), `veteran_sergeant` / `veteran_line`(4장 뒤 8일).
- **인물 노트**: 피포 · 오타비아를 새로, 로산나 · 브루노 · 클라라 · 굴리엘모 · 코르넬리아를 고침.
- **테스트 · 도구**: T428(하루 머리 둘까지 · 새 상대의 되풀이 판은 문을 요구 · 결과 표시는 끝 판에만), 넓힌 규칙(T408 ③ · T409 ④ ⑤ · T426 ① (다)), 봇 단계 열일곱, 골든의 날 견줌 도구 `tests/golden_day_diff.ps1`.

변경한 파일:
- 새 데이터: `data/commissions/chains/carnival_1~3.tres` · `veteran_1~4.tres`, `data/tales/`의 같은 이름 일곱, `data/days/day_18` · `25` · `36` · `41` · `47` · `52.tres`, `data/story/news/carnival_face` · `carnival_mask` · `veteran_sergeant` · `veteran_line.tres`.
- 고친 데이터: `data/day_schedule.tres`, `data/days/day_30.tres`(머리 둘), `data/story/chapter_03~05.tres`(`min_knots`).
- 테스트 · 도구: `tests/chain_tests.gd` · `week2_frame_tests.gd` · `character_tests.gd` · `story_tables.gd` · `story_tests.gd` · `counter_art_tests.gd` · `stage_tests.gd` · `second` · `seventh` · `eighth_opponent_tests.gd` · `day_smoke.gd` · `ui_shots.gd` · `verify.ps1` · 새 `golden_day_diff.ps1`, 골든 `story_walk_100` · `story_walk_500` · `tale_walk_100` · `tale_walk_100_nostory`.
- 문서: `docs/story/characters.md` · `characters-audit.md`, `docs/DECISIONS.md`, `docs/rules/commissions.md`, `docs/BACKLOG.md`, `docs/HANDOFF_BOARDS.md`, `docs/PROGRESS.md`, 로드맵 074 · 091, `CLAUDE.md` 9장, `docs/HANDOFF.md` · `HANDOFF_HISTORY.md`.
- 0줄: 상대 파일 · 판정 · 봇 코드 · `scripts/` 전부, `tail_7` · `day_21` · `clara_mask` 셋(3번).

## 2. 직접 실행해서 확인한 것 / 확인 못 한 것

메인은 테스트 · 게임을 돌리지 않았다. 아래는 verifier가 worktree에서 돌린 결과다(원문 `%TEMP%\bravi-079\v0` · `v1pre` · `v1` · `v1b` · `v2` · `v3` · `v3b`).

- **tests 328 ALL PASS**(A 84 · B 80 · C 82 · D 82). 규칙만 넓힌 뒤(C1a)에는 327 그대로였다.
- **스모크 OK**, **저장 도구 일곱** `RESULT: OK (written, not started)`.
- **골든**: `OLD14` 42일 SAME(84줄) · nostory SAME. 실제 일정 넷은 C1에서 다시 썼고 넷 모두 처음 다른 날이 18일차(`golden_day_diff` `RESULT: OK`). C3 뒤 다시 써도 0줄 변화. `storygold100` · `storygold500` SAME.
- **걷기**(완료 기준 3 · 4):

| 손 | 장 첫날(1~5) | 엔딩 | V0과 견줌 |
|---|---|---|---|
| 늘 해냄 | 5 · 20 · 33 · 46 · 60 | 60 | 같음, 다섯 장 모두 `gates` |
| 반반(half) | 7 · 27 · 44 · 60 · 78 | 81 | V0은 7 · 26 · 42 · 58 · 74 · 77 — 띠 안, 5장은 띠 끝 |
| 반반(halfb) | 7 · 27 · 43 · 59 · 77 | 80 | 띠 안 |
| 늘 거절 | 5 · 20 · 35 · 49 · 63 | 67 | 띠 안 |
| 못 해냄 | 16 · 34 · 50 · 66 · 80 | 86 | 띠 안, 모두 `latest` |

  늘 해냄 손: 연계 ③ 18 → 30 · ④ 36 → 52, 매듭 30일차 1 → 31일차 2 → 32일차 3 → 37일차 4 → 52일차 5, 소식 39일차 `carnival_face` · 54일차 `veteran_sergeant`.
- **봇 판**(60판씩, 띠는 결정 2081):

| 단계 | 상대 · 단 | 평균 | 100점 | 띠 |
|---|---|---|---|---|
| `carn1` 대련 | 로산나 1 | 57.9초(사다리 전 99.7) | 60 | 안 |
| `carn2` 팔 | 로산나 2 | 47.3초 | 60 | 안 |
| `carn3` 머리 | 로산나 3 | 75.9초 | 60 | 안 |
| `vet1` 첫 피 | 굴리엘모 6 | 70.7초 | 60 | 안 |
| `vet2` 다리 | 로산나 5 | 79.4초 | 60 | 안(80초까지) |
| `vet3` 칼 든 손 | 코르넬리아 6 | 47.4초 | 60 | 안 |
| `vet4` 대련 | 굴리엘모 6 | 54.4초(사다리 전 94.9) | 60 | 안 |

  서두른 손 `carn1naive` · `vet4naive`는 100점 0. 틀리는 손(`wrong`)의 100점은 33 · 42 · 17 · 31 · 17 · 44 · 41. 짝의 길이: `vet1` 70.7 / `fathers_sword_2` 70.7, `carn3` 75.9 / `clara_mask` 79.6, `vet4` 54.4 / `bet_falls` 49.8.
- **UI 149장 OK**. 078b 바탕과 C1 뒤 DIFF 27(연습 선택 6 · 폐점 21), C3 뒤 C1과 DIFF 13(폐점). 눈 판정(Sonnet, 쌍 여덟): 배치 문제 없음 — "다시 올 손님" 수, 36일차 장의 손님 줄(브루노가 머리에 섬), "다음 장까지"의 매듭 n/m.

확인 못 한 것:
- 손맛(사용자): 새 판 일곱의 느낌, 30일차 머리 둘, 로산나를 18일차에 처음 만나는 흐름 — 판 S-O(`docs/HANDOFF_BOARDS.md`).
- 이벤트 골든 44 · 결투 골든 여덟은 따로 찍힌 줄을 받지 못했다(그것을 보는 테스트는 328 안에서 통과했고, 상대 파일 · 판정은 0줄이다).
- UI 찍기의 5장 장면이 문을 4로 올린 직후 매듭 3으로도 열린 까닭(BACKLOG 079-4).

## 3. 설계 문서와 다르게 구현한 부분과 이유

1. **클라라 묶음의 꼬리 자리(BACKLOG 094-3)를 079b로 넘겼다**(결정 2260). 계획대로 `tail_7`의 milliner_hold를 문 달린 `clara_mask` 묶음으로 바꾸면 21일차가 깨진다 — 그날 도장 판의 의뢰인이 legs_only와 같아 한 자리가 더 빠져, 남는 넷이 기준 손님 다섯에 모자라고(T406 ⑤) 어떤 차례로도 앞 셋에 져 주기나 굴리엘모 둘이 든다(T409 ⑥). 다시 설계해야 하는 문제이고 검토 2회를 이미 써서 떼었다. 완료 기준 2(T409 · T426의 클라라 줄)는 079b의 몫이 된다. 인물 노트에는 "꼬리 자리는 079b에서"로 적었다.
2. **로드맵과 다른 것**(계획 단계에서 대신 고름): 사육제 첫 판 18일차(22~24 아님), 사육제 마감 없음(T305), `veteran_1`은 받아 주기가 아닌 첫 피(T257), 매듭 "+1씩"을 3장 2 · 4장 3 · 5장 4로.
3. **사다리 한 걸음**: 대련 둘의 회복 자세 3 → 1. 계획 표의 "3 · 3"이 앞선 연계 대련(`dojo_1` · `bet_falls`)의 3 · 1과 달랐다.
4. **못 해냄 · 부분 한마디**는 계획에 글이 없어 구현이 썼다(임시).
5. **까닭 표 `CROSSOVER`**: 로산나 줄 넷과 의뢰인 브루노 줄은 넣지 않았다(둘 다 되풀이 판으로 서지 않아 표 검사에 걸린다). 12 → 14줄.
6. **T428 ①은 15일차부터** 본다(손으로 짠 첫 두 주는 이야기 판이 줄 가운데에도 선다). `CHAIN_KEPT`에 기존 `fathers_sword` → `sister_sword_kept`를 넣었다.
7. **UI의 DIFF**가 계획의 "연습 화면 장뿐"보다 넓다(폐점 장) — 폐점 픽스처가 실제 일정을 걷기 때문이다. 픽스처의 매듭도 새 문에 맞췄다(`tests/ui_shots.gd`).
8. **W5(매듭 되돌림)를 쓰지 않았다**: 반반 손이 V0보다 밀렸지만 매듭을 올리기 전에 이미 그 값이라 되돌려도 달라지지 않는다.
9. worktree는 `C:\godot\bravi-079`가 아니라 캐시가 데워진 `C:\godot\bravi-076`을 다시 썼고, UI 바탕은 078b가 같은 나무에서 찍은 149장을 썼다. 계획의 T168 ③ "넷"의 이름은 오기였다(테스트 0줄).

## 4. 사용자가 결정해야 할 것

막는 것은 없다. 메인이 대신 고른 것(결정 2256 · 2257 · 2259 · 2260 · 2261 · 2262 · 2264 · 2265 · 2266 · 2270)은 판 S-O에서 손으로 볼 수 있다.

- 반반 손의 5장이 띠 끝(78일차, 띠 68~78)에 닿았다 — 080이 머리를 더 세우기 전에 띠를 넓힐지 머리 날을 겹칠지(BACKLOG 079-3, 080의 V0에서 메인이 먼저 본다).
- 피포 · 오타비아 · 의뢰인 브루노는 080b까지 그림 없이(색 도형) 카운터에 선다(로드맵 074의 차례).
- worktree `C:\godot\bravi-076`(가지 `story-079`) · `C:\godot\bravi-092` · `C:\godot\bravi-094`를 지울지.

## 5. 다음 작업 제안

- **079b**: 클라라 묶음의 꼬리 자리(BACKLOG 079-2) — "사육제 전에는 milliner_hold, 뒤에는 가면 판"처럼 문이 안 선 손에게도 클라라 자리가 차는 꼴. 남은 발판: 표 `NEW_FACES`, T409 ④ ⑤ · T426 ① (다) · T428 ②.
- 그다음 080(연계 ⑥ 밀수 레이스).

## 6. 끝의 확인

검토 2회, 최종 판정 design APPROVE · tech APPROVE. tests 328 · UI 149 · 실제 일정 골든 넷 SAME(새로 씀) · `OLD14` 골든 SAME.
