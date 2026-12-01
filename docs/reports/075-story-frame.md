# 계획 075 보고서 — 늘린 틀(매듭 · 늦어도의 문 · 연계 칸 · 걷기의 새 줄)

계획 `docs/plans/075-story-frame.md` v1. 결정 2030~2049(`docs/DECISIONS.md` "2026-12-01 — 계획 075"). 커밋: 계획 `dac4128`, C1 · C2 `924d99b`, C3 `251d385`, C4 `24707ba`, C5(문서).

검토: 1회(v1 디자인 APPROVE · 기술 APPROVE, 차단 없음). 최종: 실행 완료.

> **먼저 읽을 것(R2)**: 걷기의 띠를 결정 2004의 새 값으로 바꿨으므로, **실제 일정(base)의 `band,` 줄은 075c 전까지 EARLY로 보인다.** 실제 장의 문 칸이 아직 옛 값(1장 5일차 …)이라서 생기는 예상된 결과다. `band` 줄은 골든도 판정도 아니다. 075c가 문 칸을 옮긴 뒤 OK를 본다.

## 1. 한 일

- **장의 문에 매듭과 늦어도**(`scripts/story/story_chapter.gd` 칸 셋 `min_knots` · `requires_knots` · `latest_day`, `scripts/story/story_line.gd`): 연계 이야기를 맺은 수(`knotted` · `knots` — `knot.<c>` · 판 하나를 돌려보내 닫음 · 마감이 지났는데 끝 표시가 없음)로 문을 막고, 늦어도의 날이 되면 다른 조건이 모자라도 연다(`open_via` → `gates` · `latest`). 실제 장 다섯은 새 칸이 모두 0 · 빔이라 한 줄도 다르게 돌지 않는다.
- **연계 칸** `TaleData.chain`(`scripts/economy/tale_data.gd`).
- **`tales` 인자**: `on_close`(DayState 878줄) · `progress` · `closing_card`(폐점 154줄)에 마지막 인자 `tales := []`.
- **폐점 카드**: 매듭이 걸린 장(M > 0)에서만 " · 매듭 k/M"(`scripts/story/story_text.gd`).
- **저장 읽는 상한** 256 → 1024(`day_state.gd` 84줄), T236은 데이터에서 센 예산(≤ 512).
- **테스트**: 새 `tests/chain_tests.gd`(T400 매듭의 셈 · T401 문 · T402 카드와 DayState 경로 · T403 연계 · 문 칸의 데이터 규칙 · T404 조합 둘까지), 새 표 `tests/story_tables.gd`(`CROSSOVER` 0줄 · `PAIRED` 두 쌍), T238을 까닭 목록으로 고쳐 씀, T168 ③ · T198 ②의 겹침 판정을 T404로 넘김.
- **걷기 도구**(`tests/story_walk.gd` · `story_walk_main.gd` · `story_fixture.gd` · `run_story_walk.ps1`): 새 머리 줄 여덟(`bandend` · `walkknot` · `walkvia` · `walkratio` · `walkgap` · `walkqueue` · `walkchain` · `walkmoney`), 새 띠 · `fail` 열쇠 · `END_LOWER` 60, `WALK_THRESHOLDS`에 매듭 · 늦어도, 시험용 연계 둘(`Fixture.with_chains` — `tfixed` 고정 날 · `tbound` 2장 묶음). `verify.ps1`의 storygold에 `-Days 42`.
- **UI 장** `closing-story-knots`(`tests/ui_shots.gd` · `run_ui_shots.ps1` — 147장).
- **문서**: DECISIONS "계획 075", `docs/rules/commissions.md`(장의 손님 — 매듭 · 늦어도 · 상한 1024), `docs/rules/workflow.md`(걷기의 새 줄), PROGRESS, 이 보고서, HANDOFF.

## 2. 직접 실행해서 확인한 것 / 확인 못 한 것

모두 verifier(차례 `story075`). 메인은 테스트를 돌리지 않았다.

- **V0(고치기 전)**: tests 299/299 [290초], UI 146, 42일 걷기 점수 손 다섯 · declinekey OK.
- **V1 · V2**: `chain_tests` 5/5(`INFO T404 둘인 열쇠 2 (짝 표 2줄)`), tests **304/304** [288초 — V0과 같다], `story golden SAME (84 lines)`, `nostory golden SAME`.
- **V3 견줌(기계)**: 42일 걷기에서 `walk` 210 · `walksum` 5 · `walkchap` 25 · `firstseen` 10(declinekey 42 · 1 · 5 · 10)줄이 V0과 **다른 줄 0**. `band,` 줄은 24 → 36(declinekey 2 → 6)줄, 쉼표 수는 같다(값은 R2대로).
- **V3 frame 100일**(시험용 연계 둘, 손 여섯 — `RESULT: OK (STORY WALK OK 600)`):

| 손 | 장 첫날(1~5) | 열린 길 | 엔딩 · bandend | 매듭(tfixed · tbound 맺은 날) | walkratio 1-end |
|---|---|---|---|---|---|
| always | 8 · 20 · 33 · 46 · 60 | 모두 gates | 60 · OK | 14 · 27 | 54% |
| half | 9 · 26 · 42 · 58 · 74 | 모두 gates | 77 · OK | 14 · 33 | 53% |
| halfb | 9 · 25 · 41 · 57 · 73 | 모두 gates | 76 · OK | 14 · 32 | 53% |
| fail · failhurt | 16 · 34 · 50 · 66 · 80 | 모두 latest | 86 · OK | 14 · 41 | — |
| declinekey | 8 · 21 · 36 · 50 · 64 | 모두 gates | 68 · OK | 14 · 28 | — |

  계획의 기대 셋이 모두 섰다: always의 마지막 매듭 2 · 모두 gates, fail의 latest, 3장은 늘 `tbound`의 매듭 날 뒤(27<33 · 33<42 · 32<41 · 41<50 · 28<36). `walkmoney`는 손마다 열넷이다. `walkratio`는 엔딩에서 잘려 열흘 미만인 창을 뺐다(always는 넷, fail은 여섯).
- **실행 시간(로드맵 303줄)** — 075b가 verify에 무엇을 넣을지 고르는 근거:

| 걷기 | 초 | 결과 |
|---|---|---|
| frame 100일 · 손 여섯 | 10 | OK 600 |
| base 100일 · 점수 손 다섯 | 10 | OK 500 |
| base 100일 · declinekey | 8 | OK 100 |
| only5 100일 · 5장 손 셋 | 9 | OK 300 |

- **V4 UI**: `UI SHOTS OK 147`, `HASH SAME 146 DIFF 0 NEW 1 GONE 0`. 새 장의 카드 글은 '다음 장까지 — 평판 8/24 · 해낸 일 0/3 · 매듭 1/2'이고 storyfit은 판 안이다.
- **V5 전체 verify**: `VERIFY: OK (tests, smoke, opponent, ui, pattern, counter, storygold) [536s]` — tests 304/304 [288초] · smoke · 상대 찍기 57 · UI 147 [168초] · 패턴 91 · 부위 반격 23 · `story golden SAME (84 lines)`.
- **확인 못 한 것**: 창에서 본 것은 없다(계획에 playtester 걸음 없음 — 카드는 UI 장이 본다). 실제 데이터에 연계가 없으니 실제 게임에서 매듭이 움직이는 것은 076부터 본다.

## 3. 설계 문서와 다르게 구현한 부분과 이유

- C1과 C2를 한 커밋으로 묶었다(결정 2046) — 두 묶음이 `story_tests.gd` · `chain_tests.gd`를 함께 고쳐 파일로 가를 수 없었다.
- T402 ③ · ④는 `Fixture.with_chains`(C3에서 생김) 대신 `chain_tests.gd` 안의 작은 일정(`tfixed` 판 하나)을 쓴다.
- 걷기의 `blocked` · `frame_summary`에도 `tales` 인자를 넘긴다(결정 2047 — 2034와 같은 뜻). 빈 `walkvia`는 `-`로 적는다.
- T404에 "둘인 열쇠 수 == `PAIRED` 줄 수" 단언 하나를 더했다(새 짝을 표에 적지 않으면 알린다).
- UI 장의 카드에 평판이 20/24가 아니라 8/24로 찍혔다. 그 장의 저장을 거쳐 평판이 다르게 읽히는 것으로 보이나 까닭은 캐지 않았다. 이 장이 보는 것은 " · 매듭 1/2"이고 그 글은 단언(`push_error`)이 지킨다.
- `T236 FLAGS` 줄의 칸이 `seen, tales, unlocks, chapters, total`로 바뀌었다(읽는 도구 없음 — Grep).

## 4. 사용자가 결정해야 할 것

없음. 카드의 글(결정 2035)과 `fail` 띠(2038)는 메인이 대신 고른 범위이고 값만 바꾸면 되돌린다. 디자인 검토의 비차단 하나는 연계 계획으로 넘긴다: `requires_knots`가 남아 있으면 다른 연계를 많이 맺어도 카드가 "매듭 1/2"로 보이니, 실제 장에 꼭 맺을 연계를 처음 넣는 계획(076~)이 기다리는 연계를 한 줄 귀띔할지 정한다.

## 5. 다음 작업 제안

- **075b(긴 일정의 뼈대)**: 날 목록 15~98(꼬리 판 일곱 · `loop_from 92`), `OLD14` 세 겹 fixture · `-Old14` 걷기, 장 시나리오를 `OLD14` 위로, 100일 골든 · `-Days` 기본 100. 100일 걷기가 한 번에 10초 안팎이라 verify에 넣어도 tests 단계(약 290초)에 견주어 작다.
- 그다음 075c(장을 새 띠로 — R2의 EARLY가 OK로 돌아오는 자리).
