# 보고서 076 — 연계 ① 아고스티노의 도장 · ② 아버지의 칼(판 여덟 · 날의 머리 · 4장 매듭 둘)

- 계획 `docs/plans/076-chains-dojo-fathers-sword.md` v2(검토 2회: 1회차 design REVISE D1 · D2 · tech REVISE T1 · T2 → 2회차 둘 다 APPROVE). 결정 2073~2086, 테스트 T408.
- 커밋: 작업 0 `1487235` · C1 `9887168` · C2 `7eb1840` · C3 · C4(이 문서). 구현은 worktree `C:\godot\bravi-076`(가지 `story-076`)에서 하고 `stage6-content`에 빨리 감기로 넣었다.
- 바탕: HEAD `c108ab2`(075c 끝), R05c 들어 있음(`572cee5`), `data/opponents`의 마지막 커밋 `041e939`(V2가 이 버릇 값으로 쟀다).

## 1. 한 일

- **연계 ① `dojo`**(15 · 21 · 27 · 32일차): 아고스티노 대련 × 로렌초 → 오르솔라 다리 유효타만 × 베아트리체 → 비토리오 몸통 유효타만 × 아고스티노 → 아고스티노 모자 유효타만 × 로렌초(입문 시험). 끝 `knot.dojo`.
- **연계 ② `fathers_sword`**(17 · 24 · 30 · 37일차): 이네스 칼 든 팔 유효타만 × 브루노 → 가스파로 첫 피 × 굴리엘모 → 가스파로 받아 주기 × 바르톨로 → 이네스 `sister_sword`(무장 해제 × 바르톨로 — 연습 화면에만 있던 판이 하루에 처음 선다). 끝 `knot.fathers_sword`.
- 4장 `min_knots` 0 → 2.
- 파일:
  - 데이터(새): `data/commissions/chains/dojo_1~4.tres` · `fathers_sword_1~3.tres`, `data/tales/dojo_1~4.tres` · `fathers_sword_1~4.tres`, `data/days/day_15 · 17 · 21 · 24 · 27 · 30 · 32 · 37.tres`.
  - 데이터(고침): `data/day_schedule.tres`(여덟 자리 · 이야기 여덟), `data/commissions/variants/sister_sword.tres`(플래그 세 칸), `data/story/chapter_04.tres`(`min_knots` 2).
  - 테스트: `tests/chain_tests.gd`(T403 · T404 실제 일정, 새 T408), `tests/story_tests.gd`(T238 실제 일정, T407 `scar` 매듭 2), `tests/story_tables.gd`(`CROSSOVER` 여덟 줄), `tests/disarm_tests.gd`(T337), `tests/week2_frame_tests.gd`(T406 깃발 갈래 · `HEADS_FILLED_END` 34 · `THIN_FILTERED_DAYS` · T193 ③ · T194), `tests/stage6_tests.gd`(T198 `_chain_board`), `tests/second` · `third` · `fifth` · `sixth` · `seventh_opponent_tests.gd`(명단), `tests/counter_art_tests.gd` · `tests/stage_tests.gd`(표 줄).
  - 도구: `tests/verify.ps1`(봇 단계 열여덟 `dojo*` · `father*`), `tests/story_save.gd`(`StorySave.chain_flags`), `tests/day_smoke.gd`(긴 일정 다리의 연계 표시 · 30일차 단언), 골든 `tests/golden/story_walk_100.txt` · `tale_walk_100.txt` · `tale_walk_100_nostory.txt`.
  - 문서: `docs/DECISIONS.md`(2073~2086), `docs/rules/commissions.md`(실제 일정의 연계 · `DISARM` 줄 · 4장 매듭), `docs/rules/art-and-folders.md`(`chains/`), 로드맵 074(② 의뢰인 · 머리 없는 날의 끝 · 076 끝), `docs/BACKLOG.md`(076-1~4), `docs/HANDOFF_BOARDS.md`(R5c-4 "076 뒤" · 076c 볼 거리), `docs/PROGRESS.md`, `CLAUDE.md` 9장, `docs/HANDOFF.md`.

## 2. 직접 실행해서 확인한 것 / 확인 못 한 것

모두 verifier(`tests/wait_turn.ps1 -Name story-076` 차례)가 돌렸다. 결과 폴더 `%TEMP%\bravi-076\`.

- **V0(바탕, 본 나무)**: UI 147 OK, 걷기 여섯 손 OK.
- **V1-pre(C1a — T238 · T403 · T404를 실제 일정으로, 데이터 0줄)**: 84 · 65 · 82 · 76 = **307 ALL PASS**(새 worktree의 첫 가져오기가 글꼴 · UI 그림 오류 줄로 한 번 FAIL — 두 번째 가져오기는 깨끗했다).
- **V1(C1 뒤)**: 첫 실행 조각 d에서 T194 FAIL(2주차 이야기를 `from_day >= 8`로만 골라 연계 판 일곱이 `variants/` 밖이라 떨어짐 — W1, 결정 2086). 고친 뒤 84 · 65 · 82 · 77 = **308 ALL PASS**. T408 OK("고정 날 연계 판 8 (표 2줄)"), T238 까닭 표 8줄, T404 둘인 열쇠 2 = 짝 표 2. `storygold`(OLD14 42일) SAME 84줄, OLD14 nostory OK, 100일 골든 셋을 다시 씀(셋 다 **15일차부터** 다름) → `storygold100` SAME 200줄, 스모크 OK.
- **걷기(V1 · V3 같음)**: 장 첫날 · 엔딩이 V0(075c)과 글자까지 같다 — 늘 해냄 5 · 20 · 33 · 46 · 60 · 엔딩 60, 늘 거절 5 · 20 · 34 · 48 · 62 · 엔딩 66, `band` · `bandend` OK(반반 손의 2~5장 LATE는 075c 그대로 — 076c 몫). 모든 손 `walkchain` dojo 15 → 32 · fathers_sword 17 → 37, `walkknot` 32일차 1 · 37일차 2. `walkratio,15-34` 늘 해냄 10/60 = **17%**(V0 3/60 = 5%), 반반 13%, `walkgap` 늘 해냄 11.
- **V2 봇 판(6 · 7단, 60판)**:

| 단계 | 평균 초 | 끝 | 100점 | 띠 판정 |
|---|---|---|---|---|
| `dojo1`(대련) | 72.5 → **43.1**(사다리 뒤) | 조건 종료 52 → 57 · 패배 8 → 3 | 52 → 57 | (다) 밖 → 자세 3 · 3 → 3 · 1 한 걸음으로 안 |
| `dojo1wrong` | 46.8 → 36.4 | 조건 종료 11 → 30 | 11 → 30 | (나) 안(사다리 뒤) |
| `dojo1naive` | 22.7 | — | 0 | (다′) 안 |
| `dojo2`(다리 × 06) | 66.4 | 조건 종료 60 | 60 | (가) 안 |
| `dojo2wrong` | 63.9 | 조건 종료 39 | 39 | (나) 안 |
| `dojo3`(몸통 × 05) | 45.5 | 조건 종료 60 | 60 | (가) 안 |
| `dojo3wrong` | 45.5 | 조건 종료 39 | 39 | (나) 안 |
| `dojo4`(모자 × 03) | 56.1 | 조건 종료 54 · 패배 6 | 54 | (가) 안 |
| `dojo4wrong` | 39.6 | 조건 종료 18 | 18 | (나) 밖 — 수만 |
| `father1`(팔 × 02) | 48.0 | 조건 종료 60 | 60 | (가) 안 |
| `father1wrong` | 48.3 | 조건 종료 38 | 38 | (나) 안 |
| `father2`(첫 피 × 07) | 70.7 | 조건 종료 60 | 60 | (가) 안 |
| `father2wrong` | 64.7 | 조건 종료 31 | 31 | (나) 안 |
| `father3`(받아 주기 × 01) | 77.4 | 채운 판 60 | 60 | (마) 안 |
| `father3wrong` | 64.5 | 조건 종료 16 | 16 | (바) 밖 — 수만 |
| `father3rash` | 65.8 | 먼저 댄 칼 판당 0.82 | 20 → 20(감점 45 → 55 뒤) | (사) 밖 — 한 걸음 뒤에도 20, 판에 |
| `father4`(무장 해제 × 01) | 26.2 | 해냄 56 · 패배 4 · 시간 초과 0 | 56 | (아) 안 — 평균 30초 아래, 판에 |
| `father4naive` | 26.2 | 해냄 56 | 56 | 수만(`father4`와 같은 수) |

- **V2″(사다리 뒤)**: 308 ALL PASS, `storygold` · `storygold100` SAME.
- **V3(C3 — 4장 매듭 2 뒤)**: 77 · 84 · 65 · 82 = **308 ALL PASS**, 스모크 OK(이야기 다리 다섯 · 긴 일정 다리), `storygold` SAME, 100일 골든 셋을 다시 써도 바뀐 줄 0(C1 골든 그대로) → `storygold100` SAME, 저장 도구 일곱(`-Chapter 1~5` · `-Retry` · `-Base`) `RESULT: OK (written, not started)`, 걷기는 V1과 같음.
- **UI 찍기**: V1(C1 뒤) 147장 OK. V0과 견주면 DIFF 51 — 연습 화면 다섯(`select` · `select-story` · `select-spare` · `select-bastiano` · `select-posture` — 의뢰 목록 5번째 줄이 아고스티노 카드로, 쪽 수 1/8 → 1/9, sonnet 판정)과 카운터 46장. 카운터 46장은 의뢰인이 미끄러져 들어온 자리만 다르다(V0은 왼쪽 끝에 잘림 — 제자리에 서기 전에 찍힘, V1은 제자리. 대사 · 판은 같다 — sonnet 판정). 데이터 탓이 아니다(BACKLOG 076-4). V3(C2 · C3 뒤) 147 OK, V1과 **SAME 147 · DIFF 0**(한 번은 메모리 부족으로 꺼져 다시 돌렸다).
- **확인 못 한 것**: 손맛(사용자 — 076c 끝의 손맛 판에서), 게임 창의 실제 흐름(playtester를 부르지 않았다 — 창에서만 보일 새 화면이 없다).

## 3. 설계 문서와 다르게 구현한 부분과 이유

- **T406 ③ 예외(결정 2086)**: 21 · 27일차는 그날 의뢰인의 되풀이 판을 빼면 꼬리에 상대가 둘뿐이라, 앞 판을 못 맡아 머리가 걸러진 줄에서 "앞 셋에 같은 상대 없음"을 지킬 수 없다. 데이터로 세 번째 상대를 채울 의뢰가 없어(새 되풀이 판은 076b 몫) 그 갈래에서만 ③을 건너뛴다(`THIN_FILTERED_DAYS`). 076b가 비운다(BACKLOG 076-2).
- **T194(결정 2086)**: 2주차 이야기 데이터 검사가 `from_day >= 8`로만 골라 연계 판까지 보았다 — 연계 판을 뺐다(2085와 같은 뜻, 연계의 규칙은 T403 · T408).
- **T238 "[되풀이]"**도 실제 일정을 읽게 했다(계획은 "[실제]" · "[표]"만 적었다 — 같은 뜻의 실제 검사라 함께).
- **V2″의 UI 찍기**는 V3 ⑦로 미뤘다(사다리 값이 연습 카드의 자세 칸에 닿을 뿐이라 한 번에 봄).
- `day_smoke.gd`의 30일차는 새 손님 수를 박지 않고 `fathers_sword_3`이 줄에 있는지만 단언한다(차례가 바뀌어도 흔들리지 않게).

## 4. 사용자가 결정해야 할 것

- **꼭 정할 것은 없다**(단계 넘김 · 묶음 범위는 로드맵 074 안). 판 R5c는 여전히 사용자 몫이고 076을 막지 않는다 — 답으로 05 · 06이 바뀌면 `dojo2*` · `dojo3*`를 다시 잰다(판 R5c-4 "076 뒤").
- 메인이 대신 고른 것: 2074 · 2075(사람 · 조건 · 날 · 글), 바르톨로를 의뢰인에서 뺌(그림 0 — BACKLOG 076-1), 2076(`sister_sword` 그대로 · 1466을 바꿈), 2077(폴더 `chains/`), 2079(실제 검사를 실제 일정으로), 2080(`HEADS_FILLED_END` 34), 2081 · 사다리(`dojo_1` 3 · 1, `fathers_sword_3` 감점 55), 2083(연습 화면 장 DIFF), 2085 · 2086(테스트의 거름).
- 076c 손맛 판에서 볼 것(판 S-K-3 "076 뒤 볼 거리"): 무장 해제가 37일차에 처음 섬(봇 26초), 바르톨로가 30 · 37일차에 거푸 상대로 섬, `father3rash` 100점 20.

## 5. 다음 작업 제안

- **076b 되풀이의 폭**(로드맵 차례): 기존 되풀이 의뢰인 여섯 × 다른 기존 상대의 되풀이 판 여섯 안팎을 꼬리 판에 섞는다 — 21 · 27일차의 `THIN_FILTERED_DAYS`를 비우는 것을 완료 기준에 넣는다(076-2).
- 그 뒤 076c(⑤ 염색장 + 한 번뿐인 판, 15~34일차 30%, 33~36일차 머리, 반반 손의 늦어도) → 손맛 판.
