# 계획 092 보고서 — 긴 틀(날 목록 518 · 막 표시 · 장 끝 표시 · 상한 4096 · `-Long`)

- 계획 `docs/plans/092-long-frame.md` v2 · 결정 2182~2191 · 2026-12-05 ~ 12-06
- 검토: 2회. 1회차 design APPROVE(2185만) · tech REVISE(T1 · T2), 2회차 tech APPROVE. 최종 판정은 둘 다 승인이다.
- 가지 `story-092`(worktree `C:\godot\bravi-092`)에서 만들어 `stage6-content`에 합쳤다. 커밋: 계획 `a4505e5` · C0 `c7bc6c3` · C1 `b5ba59d` · C2 `ae5b5f2` · C3 `08d4bf9` · C4 `a0d180d` · `e1bfa76` · C5(문서).

## 1. 한 일

- **C0 기준 재기**: `tests/run_tests.gd`에 `BRAVI_TEST_TIMES=1`이면 테스트마다 `time,<id>,<ms>`를 찍게 했다. 변수가 없으면 출력은 그대로다.
- **C1 막 표시 · 장 끝 표시 · 장 이름**
  - `scripts/story/story_chapter.gd`에 `act` 칸을 더했다.
  - `scripts/story/story_line.gd`에 `ACT_PREFIX` · `END_PREFIX` · `act_flag` · `end_flag` · `with_marks` · `act_problems`를 더했다. `_closed()`가 장 끝 표시를 적고, `on_close()`는 두 길 모두 `with_marks`를 거친다.
  - `scripts/story/story_text.gd`에 `chapter_label`을 두고 FMT 일곱의 장 자리를 `%s`로 바꿨다. `chapter_tag(index, chapters)`도 같이 바뀌었다.
  - `scripts/commission/counter.gd:295` 한 줄을 고쳤다.
  - `tests/story_save.gd`가 같은 표시를 넣는다. `tests/story_fixture.gd`에 `with_acts`를 더했다.
  - 새 `tests/golden_mark_diff.ps1`, 새 `tests/long_frame_tests.gd`(T416 · T418 · T419)를 더했다.
  - 깨진 단언을 고쳤다(3번).
  - 골든 셋을 다시 썼다: `story_walk_42` · `story_walk_100` · `tale_walk_100`.
- **C2 날 목록 · 상한**
  - `data/day_schedule.tres`의 `days`를 98칸에서 518칸으로 늘렸다(꼬리 일곱 × 60바퀴). `loop_from`은 92에서 512로 옮겼다.
  - `scripts/economy/day_state.gd:84`의 `FLAG_READ_LIMIT`를 4096으로 올렸다.
  - 되돌이 단언을 고쳤다: `week2_frame_tests.gd`(`SCHEDULE_PAIRS` 이음매 넷 · T189 · `_check_week2_order`) · `day_smoke.gd:1431` · `week_tests.gd:136` · `story_tests.gd`(`ACT1_WINDOW_END` · T236 이름).
  - 새 테스트 T420을 더했다.
- **C3 긴 걷기**
  - `run_story_walk.ps1`에 `-Long`을, `story_walk_main.gd`에 `--long` · `LONG_GOLDEN_DAYS`를 더했다.
  - `story_walk.gd`에 `ACT_BANDS` · `bandact_lines`를 더하고 `ratio_lines`에 `long` 인자를 더했다.
  - `verify.ps1 -Long`이 `storygold500` · `storylong` 단계를 더한다.
  - 새 골든 `tests/golden/story_walk_500.txt`.
  - fixture에 `act_tale` · `story_mark_flags`를 더했고, `week2_frame_tests.gd`에 `_story_mark_flags` · `_flag_sets` 갈래를 더했다.
  - 새 테스트 T417 · T421을 더했다.
- **C4 재기**: 새 `tests/long_frame_probe.gd` · `tests/run_frame_probe.ps1`. 길 A 시험 스크립트는 저장소 밖 `%TEMP%\bravi-092\probe300.ps1`에 두었고 커밋하지 않았다.
- **C5 문서**: `docs/DECISIONS.md`(2182~2191) · `docs/rules/day-and-reputation.md` 날 목록 줄 · `docs/rules/commissions.md`(표시 한 줄 · 상한 4096 · 장 이름) · BACKLOG 092-1~5 · PROGRESS · 로드맵 091의 092 줄 · CLAUDE.md 9장 · HANDOFF.

## 2. 직접 실행해서 확인한 것 / 확인 못 한 것

모두 verifier가 돌렸다. 결과 원문은 `%TEMP%\bravi-092\`에 있다.

| 잰 값 | 값 |
|---|---|
| T0(C0, 314개) | 440.8초 — 조각 165.4 · 134.3 · 104.8 · 36.3 |
| T2(C2 뒤) | 437.5초 |
| C3 뒤 | 150.3 + 141.2 + 95.4 + 36.1 = 423.0초 |
| C4 뒤 | 1.5배(661초) 안 |
| W100(100일 한 손) | 3.6초 |
| W500(500일 한 손) | 8.1초 |
| `build_now`(이야기 48 · flags 약 40) | 1.499ms |
| `build_full`(이야기 420 · flags 1481) | **243.351ms — 넘침**(문턱 100ms, 500 × 차이 = 약 121초 > 0.5 × W500) |
| flags 2048 저장 · 읽기 | 19.6ms · 137,309바이트 |
| flags 4096 저장 · 읽기 | 69.0ms · 274,525바이트 |
| T_A(머리 날 파일 300) | 430.8초 ≤ 1.5 × T0 → **길 A** |

- **tests**: 320/320 ALL PASS(A 84 · B 73 · C 82 · D 81). C1 · C2 · C3 · C4 뒤 모두 통과했고, C4는 시험을 되돌린 뒤에 다시 돌렸다.
- **골든 견줌(C1)** — `golden_mark_diff.ps1` 결과 `MARKDIFF OK`:
  - SAME: `tale_walk_42` · `tale_walk_42_nostory` · `tale_walk_100_nostory`
  - MARKS: `story_walk_42`(84줄 중 39줄) · `story_walk_100`(200줄 중 97줄) · `tale_walk_100`(300줄 중 258줄)
  - 첫 표시는 `story_walk_42` 46행(4일차 폐점 — 1장이 열린 날), `story_walk_100` 104행, `tale_walk_100` 15행.
- **날 목록(C2)**: 100일 골든 둘을 다시 써도 `git diff --exit-code -- tests/golden`이 0이었다. 날 목록은 1~100일을 한 글자도 바꾸지 않는다.
- **verify**: `smoke,storygold,storygold100`가 C1 · C2 · C3 뒤 모두 OK이고, C3 뒤 출력은 C2와 같은 줄이다.
- **500일**:
  - `story_walk_500.txt`가 두 번 다 SAME(1000줄)이었다.
  - `verify -Only storylong -Long`이 OK였다. 1막 끝 `bandact`는 여섯 모두 OK다(always 60 · half 77 · halfb 78 · fail 86 · failhurt 86 · declinekey 67). `walkratio`는 47줄이다.
  - `-Mode only5 -Long`은 OK였다. 그 손들은 `ACT_BANDS`에 띠가 없어 `bandact` 줄이 없다.
- **UI 149장**: C1 뒤 두 찍기가 C0의 첫 찍기와 해시가 같다(DIFF 0).
  - 계획이 바탕으로 정한 C0의 둘째 찍기(`ui-before`)만 카운터 장 59장이 달랐다. 그래서 `-Baseline ui-before`의 견줌은 `HASH SAME 90 DIFF 59`였다.
  - 같은 코드의 찍기끼리도 이렇게 갈리므로, 메인이 네 벌의 해시를 직접 견줘 C1이 화면을 바꾸지 않았다고 판정했다(BACKLOG 092-3).
- **길 A 시험**: probe_099~398을 넣었을 때 T420 ② · T189 ② · T192 ①이 FAIL했다. 꼬리 칸을 박은 단언이라 예상한 실패이고, 머리 날 파일을 넣을 계획이 고친다(BACKLOG 092-5). 되돌린 뒤 `git status`는 깨끗하다.
- **확인 못 한 것**: 게임 창 플레이는 하지 않았다(화면 글은 1막에서 0글자 바뀜 — UI 해시로 확인). 이벤트 골든 44는 결투 코드 · 상대 데이터를 건드리지 않아 따로 돌리지 않았다(`tests/golden/event_digest.txt`는 0 변경).

## 3. 설계 문서와 다르게 구현한 부분과 이유

- **테스트 번호를 하나씩 밀었다**: 계획 T415~T420을 T416~T421로 지었다. T415는 승인된 078b 계획이 잡아 두었다. 계획 공통 줄의 "겹치면 다음 빈 번호로"를 따랐다.
- **깨진 단언의 고친 자리**:
  - `story_tests.gd:175`(T232) · `:828`(T236 ②), `chain_tests.gd:203` · `205` · `209`(T401): `== x`를 `== Line.with_marks(x, chapters)`로 바꿨다.
  - `chapter_tests.gd`의 T246 · T247 · T250 · T258 · T260 · T262: `CARD_HEAD_FMT` · `TITLE_FMT` · `WAIT_DAY_FMT`에 숫자 대신 `"N장"`을 넣었다(327 · 331 · 394 · 465 · 471 · 474 · 483 · 535 · 538 · 928 · 940 · 996 · 999 · 1234 · 1246 · 1283 · 1461 · 1467 · 1470 · 1481 · 1531 · 1534행).
  - `story_screen_tests.gd:170`(T240 `_label`)도 같은 꼴로 고쳤다.
  - T244(`pair_tests.gd`) · T308 · T407 · `chain_tests.gd:335`는 깨지지 않아 그대로 두었다.
- **2191의 T236 고침 셋을 하지 않았다**: ① `marks`에 표시를 더하는 것, ④ 셈 `chapters.size() * 2 + 막 수`, `_same_set`의 `Dictionary`가 그 셋이다. 구현자가 단언이 상수를 읽는 것만 보고 넘겼고, 메인이 보고서를 쓰며 발견했다. T236은 통과하고 시간도 0.47초다. 2 · 3막 장을 더할 097이 함께 고친다(BACKLOG 092-4).
- **UI 견줌의 바탕**: 계획은 C0의 둘째 찍기를 바탕으로 했다. 그 장이 혼자 달라 메인이 네 벌을 직접 견줬다(2번).
- **`story_mark_flags`가 짝 의뢰의 flags도 모은다**: 2188은 의뢰 · 이야기 · 소식만 말했다. 짝도 같은 날에 서는 의뢰라 걸리면 같은 뜻이고, 지금 데이터는 0이다.
- **`commissions.md`의 상한 1024 → 4096**: 계획의 알릴 파일 목록에는 없었지만 사실과 달라져 고쳤다.

## 4. 사용자가 결정해야 할 것

없다. 2182 · 2185 · 2189는 메인이 대신 골랐다.

- **길 A**: 머리 날 파일은 파일을 늘리는 길로 간다. 092b는 열지 않는다.
- **`TaleLine.build` 넘침(BACKLOG 092-2)**: 규칙 갈래에 제안한다. 규칙 갈래(R06 · R07)가 받을지, 096 · 097 앞에 메인 스토리 쪽 덧계획으로 고칠지는 그때 정한다. 이야기가 ~200을 넘기 전이면 된다.

판 S-K-3 · S-M · S-L · R5c는 여전히 사용자의 답을 기다린다.

## 5. 다음 작업 제안

- **093 인물 노트 · 감사**: `docs/story/characters.md` 스물일곱, 평면 자리 표, 다시 쓰기 배정. 두 검토.
- 그 뒤 094(되풀이 입체화 시범 · 첫 재미 판 S-L-1) → 078b(로산나의 그림) → 079 ….
- 097은 design 제안을 받는다(092 "뒤 계획에 넘길 것"): 2막 첫 장이 열리는 순간을 보여 주고, "2막 1장"으로 머리 줄이 넘치는지 본다.
