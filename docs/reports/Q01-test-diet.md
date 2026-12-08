# 계획 Q01 보고서 — 테스트 덜기 (2026-12-08)

계획 `docs/plans/Q01-test-diet.md` v2.1 · 결정 2490~2499 · 새 테스트 T490 · 가지 `tools-Q01`(작업 나무 `C:\godot\bravi-q01`, `story-086b` `1a9a271`에서 갈림). 검토 2회: tech 1회차 REVISE(T1~T4) → v2, 2회차 T1~T4 해결 · 신규 T5(상대 판정 데이터만 바뀐 커밋이 의뢰 · 일정 독자를 안 고르는 구멍 — 메인이 물은 것) → 통과 조건 그대로 v2.1에 반영, 셋째 검토 없음. design은 해당 없음(도구만).

## 1. 한 일

사용자 지시(2026-12-08): "테스트가 길어지고 낭비된다 — 게임을 플레이하듯이 테스트할 필요 없다, 꼭 필요한 부분만." 메인이 지난 기록을 재 본 것:

- 12-05~08 verifier 99회 · 약 12시간 · Haiku 8,200만 토큰(계획 하나에 6~8회, 1시간 안팎). 메인 토큰의 약 13%가 차례 · 지시문 · 결과 읽기.
- verify 로그 466회(Godot 6.4시간)의 50%가 UI 찍기 152장, 27%가 가져오기(걸음마다 따로 불러 매번 두 번).
- 테스트 한 벌 318개 390초 중 1초 넘는 99개가 333초, 봇 결투 약 3,200판.
- 그림 계획도 판정 0줄인데 테스트 전부 · UI 전부 · 바탕 재기 · 커밋 뒤 재기를 다 돌았다.

만든 것:

| 무엇 | 파일 |
|---|---|
| 바뀐 파일로 고르기 · 역색인 · 표 검사 여섯 · 가져오기 한 번 · 트리 해시 캐시 · 믿음 표지 · `-Budget` 조각 · 25줄 요약 · `-Turn`(차례를 스스로) | 새 `tests/check.ps1`, 새 `tests/impact.psd1` |
| 두 층(`--layer=fast|stats`, `STATS_IDS` 아홉, `-Layer`) | `tests/run_tests.gd` · `tests/run_tests.ps1` |
| UI 거르개(`-Filter`, `--only`, `PREREQ`) | `tests/run_ui_shots.ps1` · `tests/ui_shots.gd` |
| verify 새 인자(`-SkipImport` · `-UiFilter` · `-OpponentPath` · `-PatternOnly` · `-StatsOnly`) — 인자 없으면 출력 그대로 | `tests/verify.ps1` |
| 대본 채점 T490(18줄 — 085 · 086의 여덟 의뢰와 `throw_match`의 해냄 · 실수, 조건 타입 여섯) | 새 `tests/score_script_tests.gd` |
| `counter` 찍기의 종료 누수 고침(아래 3번) | `tests/part_counter_shots.gd` |
| 문서 | `docs/rules/workflow.md`("확인의 고르기" 절 · 표 · 차례 · 예외 줄), `CLAUDE.md` 11장 두 줄, `.claude/agents/verifier.md` 1번, `docs/DECISIONS.md` · `docs/PROGRESS.md` · `docs/BACKLOG.md`(Q01-1~8) · `docs/HANDOFF.md` |

커밋: 계획 `b0c13fb` · C1 `52b0370` · C2 `3ba5269` · C3(문서).

## 2. 직접 실행해서 확인한 것 / 못 한 것

메인이 `check.ps1`로 직접 돌렸다(이 계획에서 처음 쓰는 길).

- **V2a `-DryRun`**: 086b C2 범위 → 상대 `opponent_14`의 찍기 · `ui(select-ugo)` · 의뢰 · 일정 독자(T5) · `storygold*`, FULL · 통계 층 없음. `scripts/duel/duel_core.gd` → FULL + 통계 층. 계획 파일 → 고를 것 없음. `characters.md` · `MANIFEST.md` → `character_tests` · `ninth_opponent_tests`. `ugo_art.tres` → 의뢰 독자 · `storygold*` 없음. 085 범위 → `FullFast`(그 범위의 `duel_hud.gd`) — 계획과 다름(3번).
- **V2b `-Full`**: OK — 빠른 층 331(76 · 86 · 85 · 84) + 통계 층 9 = **340**, 스모크 · `counter` · storygold 42 · 100 · 상대 57 · 패턴 125 · UI 152 OK. 전경 조각 셋(8분 37초 · 8분 26초 · 45초).
- **V2c** 같은 트리 다시: `cache: hit 243/243 | godot runs 0`, 5초.
- **V2d** UI 여섯 조각(앞 장 붙어 17장) + `fourteenth` `-NoCache`: 앞 기록과 same, 51초.
- **V2e** 086b C2 범위 `-NoCache`: OK, 71파일 · 약 9분 20초 — **4분 목표를 넘었다**. 까닭: 범위에 상대 판정 파일 `opponent_14.tres`가 있어 T5의 넓은 고름(R8 — 느려질 뿐), 그리고 그때 다른 프로그램이 메모리 2.9GB · CPU 54%를 써 조각 B가 아침(약 120초)보다 느렸다(200초). 거르개는 더하지 않았다(계획대로 보고만). 그림만 바뀐 경우(`assets/` + `ugo_art.tres`)는 33파일을 고른다.
- **V3** 커밋 뒤 인자 없이: 바탕 `3ba5269 (trusted)` · 바뀐 것 0 · Godot 0 · 4초.
- **통계 층 아홉이 따로 돌면 12초**(전체 묶음 안에서는 약 120초였다 — BACKLOG Q01-5).
- 못 한 것: `-Shots`(창 PNG) · `-Bots` 실제 실행, 다른 세션과 차례가 겹친 경우의 `-Turn`.

## 3. 설계와 다르게 한 것과 까닭

1. **`-Budget` · `-UiBatch`와 전경 실행**(계획 밖, 사용자 결정): 첫 `-Full`을 백그라운드로 돌리다가 세션이 쉬는 동안 메모리가 모자라 Claude Code가 셸을 껐다. 사용자가 선택 창에서 "짧게 끊어 전경으로"를 골랐다. 예산이 지나면 새 단위를 시작하지 않고 `CHECK: PARTIAL`(종료 4), 다시 부르면 캐시에서 이어 간다. 계획 D10의 "백그라운드로"는 "전경으로"가 됐다.
2. **`counter` 찍기 고침**(계획 밖): 12-02(ElevenLabs 효과음)부터 손대지 않은 HEAD에서도 종료 누수 ERROR로 FAIL이었다(verifier가 이 걸음을 거의 돌리지 않아 숨었다 — 바로 `-Full`이 잡을 종류). 이것이 남으면 어떤 트리도 믿음 표지를 못 받아 Q01이 늘 전부를 돈다. 도구에서만 고쳤다(소리 멈춤 · 실제 1초 기다림 · `Beeper` 정적 캐시 비움, `scripts/` 0줄). 다섯 번 연속 깨끗.
3. **화면 코드는 `FullFast`**: `scripts/duel/*` 가운데 통계 층 봇이 싣지 않는 화면 파일(`duel_hud.gd` 등)은 빠른 층 전부만. 그래서 085 범위는 계획의 "FULL 없음"은 지키되 상대 · 패턴 찍기 전부를 고른다.
4. **그림 한 단계는 직접 싣는 테스트만**: 폴더를 읽는 테스트까지 따라가 그림 PNG 하나가 33파일을 고르던 것을 좁혔다. 그래도 이벤트 골든 도우미가 상대 열넷을 경로로 실어 33으로 남는다(BACKLOG Q01-3).
5. **`scripts/`의 경로 상수도 역색인에**(구현 중 찾은 구멍 — `Session.XXX_PATH`처럼 테스트에 `res://` 글자가 없는 경로).
6. `PREREQ`에 `help*` 여섯을 더했다(`_help()`가 `pair-closing`의 상태를 읽는다).

## 4. 사용자가 결정해야 할 것

- 없음(이 계획 안). 미룬 것은 BACKLOG Q01-1~8 — 특히 Q01-5(묶음 안에서 테스트가 10배 느려지는 까닭)는 고치면 빠른 층 자체가 짧아질 수 있다.

## 5. 다음 작업 제안

- 086b 작업 12(V4)부터 새 길로: `tests\check.ps1 -Turn story-086b -Budget 450` — 086b C2 커밋 트리를 다시 재지 않아도 되는지(Q01 C2의 트리와 다르니 처음 한 번은 고른 만큼 돈다).
- Q01-5 조사(러너의 상태 놓기) — 도구 갈래의 작은 계획으로.
