# 계획 101 — 2막 1장 「지켜보는 사람」 (2026-12-13)

가지 `story-101`(작업 폴더 `C:\godot\bravi-096e2`, `story-100` 2bc7b4e에서 냄 — 공용에 안 듦 · push 안 함). 계획 `docs/plans/101-chapter6-circuit.md` v1.1, 결정 2805~2815, 새 테스트 T455.
검토 2회: v1 design APPROVE · tech REVISE(T1 — 골든 날 견줌 · T2 — 닫힌 목록) → v1.1(메인이 직접 고침, 결정 7110) tech APPROVE(design은 이전 승인 유지). 최종 판정: 통과. design 비차단: 사용자 결정 ①에서 (다)를 더 무겁게 권함(2막의 주제 낱말 "첫 피까지").
커밋: 계획 v1.1 `8f08a31` · C1 `844fa0c` · C2 `a7a04fd` · C3(ㄱ) · C4 `84f0ff7` · C5(문서 — 이 커밋).

## 1. 한 일

실제 일정에 2막의 첫 장을 세웠다. 6장 `data/story/chapter_06.tres`(id `circuit` · 「지켜보는 사람」 · `act = 2` · 문 평판 20 · 해낸 수 12 · 날 80 · 뜸 18 · 늦어도 115 · 매듭 0 · 다시 청함 없음) — 화면의 이름은 "2막 1장"이고 열리는 폐점에 막의 곡이 따라온다(데이터 칸 `act`만, 코드 0줄).

- **열쇠** `data/commissions/story/circuit_adele.tres`: 「공증인 견습 아델레」 · 몸통 유효타만 × 05 아고스티노 · 광장 · 자세 7 · 3 · 보수 50 · 팁 25 · 곡 `mus_duel_grave` · 사연 한 문단 + 갈래 문단(`amended` — 5장 `kept` / `base` — 그 밖). 이야기 `data/tales/circuit_adele.tres`.
- **곁** `data/commissions/story/circuit_prudenza.tres`: 「자노비의 누이 프루덴차」 · 다리 스침도(10 · 30) × 15 자노비 · 골목 · 보수 45 · 팁 20 · 흥정 2 · 그림 없음(색 도형 — 106b) · 사연 259자 · `sets_flags ["zanobi_met"]`. 장 첫날 + 2에 서는 자노비의 첫 얼굴이고 `Tables.NEW_FACES`의 `opponent_15` 줄이 그 표시를 문으로 갖는다(2807). 이야기 `data/tales/circuit_prudenza.tres`.
- **판관 이레네**는 끝 글 셋과 증인 줄 둘(5장 끝 표시 `kept` · `failed`로 갈림)로만 선다. 6장 뒤 소식은 105로(2808).
- **1막 끝 사본 아홉**(`variants/notary_adele_*` · `redirect_serafina_*` · `matteo_signature_*`)의 `excluded_flags`에 `story.act.2`(2809). `data/day_schedule.tres`(`load_steps` 226).
- **도구**(`tests/` · `tools/`만): 걷기의 "1막 끝" = 막 1의 마지막 장(`story_walk.gd` `_last_index` · 요약의 `act` 칸 — 2810), 2막 모드는 실제 2막 장 수 k만큼 시험용 장을 뺌(`story_fixture.gd` `with_act2` · T452 — 2811), `tests/golden_day_diff.ps1 -SkipFrame`(T1 — BACKLOG 083-5 닫음), 저장 날 `-Day 79`(always) · `-Day 114`(fail)와 표 `ACT_TWO_HANDS`(`-Chapter`는 1~5로 막음 — 2812), UI 장 셋 `counter-ch6-key` · `closing-ch6-open` · `closing-ch6-kept`(164 → 167, `_ch5_scored_schedule`을 일반형 `_scored_schedule`로 — 2813).
- **테스트**: 새 T455(`tests/chapter_tests.gd` — 장 · 이야기 칸 · 의뢰 · 귀띔 · 조합 다섯 묶음, 실제 일정의 글 한도 포함). 표 고침: T407 · T441 · T418 · T419 · T239 · T428 · T490 넷(`ROW_COUNT` 126 → 130) · `NEW_FACES` · `CROSSOVER` · `ACT_END_TALES` · 의뢰 트리 143 → 145 · 곡 예외 열여섯 → 열일곱(T6173).

변경 파일(`git diff --stat 2bc7b4e`, C5 문서 포함 · 53개):

- 데이터(15): `data/story/chapter_06.tres` · `data/tales/circuit_adele.tres` · `data/tales/circuit_prudenza.tres` · `data/commissions/story/circuit_adele.tres` · `data/commissions/story/circuit_prudenza.tres` · `data/day_schedule.tres` · `data/commissions/variants/notary_adele_{kept,failed,declined}.tres` · `redirect_serafina_{kept,failed,declined}.tres` · `matteo_signature_{kept,failed,declined}.tres`
- 테스트 · 도구(26): `tests/chapter_tests.gd` · `tests/story_walk.gd` · `tests/story_fixture.gd` · `tests/long_frame_tests.gd` · `tests/golden_day_diff.ps1` · `tests/story_save.gd` · `tests/story_save_main.gd` · `tools/play-story-ch1.ps1` · `tests/ui_shots.gd` · `tests/run_ui_shots.ps1` · `tests/story_tables.gd` · `tests/story_tests.gd` · `tests/chain_tests.gd` · `tests/story_screen_tests.gd` · `tests/score_script_tests.gd` · `tests/stage6_tests.gd` · `tests/stage_tests.gd` · `tests/audio_tests.gd` · `tests/counter_art_tests.gd` · `tests/fifth_opponent_tests.gd` · `tests/second_opponent_tests.gd` · `tests/provoke_tests.gd` · `tests/sequence_tests.gd` · `tests/timed_tests.gd` · `tests/golden/story_walk_100.txt` · `tests/golden/story_walk_500.txt`
- 문서(12): `docs/plans/101-chapter6-circuit.md` · `docs/plans/097-act2-roadmap.md` · `docs/rules/commissions.md` · `docs/rules/day-and-reputation.md` · `docs/DECISIONS.md` · `docs/BACKLOG.md` · `docs/PROGRESS.md` · `docs/HANDOFF_BOARDS.md` · `docs/story/characters.md` · `docs/story/characters-audit.md` · `docs/style/act2-faces.md` · 이 보고서(`CLAUDE.md` · `docs/HANDOFF.md`는 메인이 따로)
- `scripts/` diff 0.

## 2. 확인한 것 · 확인 못 한 것

- C1 `CHECK: OK`(k1-f863494 — fast 111 · storygold · storygold100 same) · C2 `CHECK: OK`(k1-b7c2740 — fast 359 · UI 171) · C3 ㄱ · C4 `CHECK: OK`(k1-fb5f9a5 — fast 427 · stats 9 · smoke · counter · opponent 57 · pattern 126 · UI 174: same 171 · 새 3) · 같은 열쇠 `-Long` OK(storygold500 · storylong 3000).
- **계획 끝의 `-Full -Long`**: 문서 커밋 뒤 돌림 — 결과는 HANDOFF에.
- **골든 날 견줌**: `story_walk_100` · `story_walk_500`을 다시 썼다. `golden_day_diff -MinDay 79 -SkipFrame` → `RESULT: OK`. `-MinDay 80 -SkipFrame`은 EARLY(79 하나), 스위치 없이는 1일차부터 다름(frame 칸 — 정상). `tale_walk_100` · `tale_walk_100_nostory`는 바뀌지 않음(keys 0). 이벤트 골든 그대로.
- **W — 손 여섯 긴 걷기**(`check.ps1 -Long`의 `storylong` 로그):

| 손 | 6장 첫날(`bandact` 막 2 첫날) | 띠 | 곁 `circuit_prudenza` 첫날 | 5장 끝 날 | `ch5=` |
|---|---|---|---|---|---|
| always | 80 | 78~86 OK | 82 | 60 | kept |
| half | 95 | 78~105 OK | 97 | 77 | kept |
| halfb | 98 | 78~105 OK | 100 | 80 | kept |
| fail | 115 | 78~115 OK | 117 | 86 | failed |
| failhurt | 115 | 78~115 OK | 117 | 86 | failed |
| declinekey | 82 | 78~92 OK | 84 | 68 | declined |

  - 막 1 줄(`bandend` · `bandact …,1,edict`)은 여섯 모두 OK — 101 앞의 값과 같다(2810이 선다). 막 2 끝 줄의 EARLY는 무시(로드맵 245행).
  - 곁의 첫날은 모두 장 첫날 + 2. 걷기의 `sides=` 못 만남 칸은 곁을 못 만난 근거로 읽지 않는다(곁 의뢰에 `sets_flags`가 있어 그 칸은 늘 0 — 계획 v1.1).
  - 1막 끝 사본(`notary_adele_` · `redirect_serafina_` · `matteo_signature_` · `anselmo_bastiano_`)이 앞줄에 선 날은 손마다 6장 첫날 앞에 4일(R5 — 0인 손 없음).
  - 저장 날 79 · 114 = always · fail의 첫날 − 1(2812의 기대 값 그대로).
- **확인 못 한 것**(BACKLOG 101-4 — **판 S-L-3을 켜기 전에 해야 한다**): 저장 쓰기 셋(`tools\play-story-ch1.ps1 -Day 79 -NoPlay` · `-Day 114 -NoPlay` · `-Day 61 -NoPlay`의 `STORY SAVE OK`)과 새 UI 장 셋의 눈 판정. verifier 묶음의 차례 기다림(백그라운드 셸)이 메모리 부족으로 두 번 꺼져 못 돌렸다. 손맛 · 글의 무게는 판 S-L-3의 몫.

## 3. 계획과 다르게 한 것

- **① T198의 열쇠에 덧조건 꼬리**: T198 ②가 `dojo_3`(몸통 × 05 + 시간 창)과 6장 열쇠를 같은 조합으로 잡았다 — T198의 `_w2_key`가 덧조건을 안 셌다. main의 R09f(결정 5176)가 이미 고친 `_w2_key`(덧조건 꼬리)를 `tests/stage6_tests.gd`에 글자 그대로 옮겼다(공용을 받을 때 같은 줄). `PAIRED`에는 줄을 더하지 않았다(T404의 열쇠는 원래 덧조건을 센다).
- **② T198 ⑪**: `_w2_flags`가 `NEW_FACES`의 문 표시(`zanobi_met`)를 세지 않는다.
- **③ 골든의 첫 다름은 80이 아니라 79일차**: 6장이 79일차 폐점에 열리며 그날의 표시 줄(digest)에 `story.act.2` · `story.open.circuit.80.amended`가 선다(장의 첫날은 80). 그래서 견줌은 `-MinDay 79`. `tale_walk_100`은 계획의 예상과 달리 바뀌지 않았다.
- **④ T243**(`story_screen_tests.gd` 588행)은 옛 14일 일정(`Old14`)을 보니 장 수 5 그대로 — 계획의 닫힌 목록이 잘못 짚었다. 6장의 글 한도는 T455가 실제 일정으로 잰다.
- **⑤ `CROSSOVER`에 `circuit_adele` 한 줄**(T238 — 아고스티노가 되풀이 의뢰와 겹침, 2805): 계획에 없던 표.
- **⑥ 2811의 "`-Act2Gates`의 빠진 장 이름은 무시"**는 `act2_gates_table`(`story_walk.gd`)이 늘 여섯 장의 표를 지어 이미 그렇다 — 0줄. C1에서 `story_save_main.gd`도 0줄(120행이 이미 `_end_day_of`를 거친다).
- **⑦ 2814 — 단의 날을 옮기지 않음**: 늘 해냄 손의 곁 첫날이 82라 `opponent_15.tres`는 0줄(이벤트 골든 그대로).
- **⑧ 로드맵 097과 다른 둘**(계획이 고른 것): 6장 뒤 소식은 105로(2808), 열쇠는 첫 피가 아니라 몸통 유효타만(2805).

## 4. 사용자가 결정해야 할 것

막는 것 없음(기본값으로 갔다).

- **① 6장 열쇠의 조합**(2805 · BACKLOG 101-2): 지금 **(가)** 몸통 유효타만 × 아고스티노. **(나)** 첫 피 × 다른 상대. **(다)** 공용 main(R09g까지 — bfdd2f7)을 받고 첫 피 × 아고스티노(덧계획 101a) — design-reviewer가 권함.
- **② 판 S-L-3**(`docs/HANDOFF_BOARDS.md` — 물음 다섯 + 099 · 100의 곁 물음): 답을 기다리지 않고 102로 간다. 켜기 전에 BACKLOG 101-4.
- **③ 그대로 열린 것**: 판 S-L-2 · `fathers_sword_1`의 말씨 · BACKLOG 095c-2(76일차 판의 자리).

## 5. 다음 작업 제안

- **102**(2막 꼬리 · S2 ㄱ — 로드맵 097 292행): 자노비 판(`dance_dawn` 등)에 `requires_flags ["zanobi_met"]`.
- **곁 세션 101b**(아델레 바뀜 그림 — 열쇠 의뢰의 `client_portrait` 칸 하나 · `PORTRAITS` 줄) · **100b**(자노비의 그림): 둘 다 시작 가능.
- 번호: 다음 빈 결정 2816, 다음 빈 테스트 T456.

## 102 · 105 · 110 · 101b에 넘기는 것

- **102**: `dance_dawn` 등 자노비 판에 `requires_flags ["zanobi_met"]`(2807 — T428 ②가 잡는다). 단의 날은 96 · 110 · 124 · 138 그대로(2814).
- **105**(7장): 6장 뒤 도시 소식 둘(이레네 첫 소식 · BACKLOG 087-1 — 2808), 6장이 마지막이 아니게 되며 걷기 골든의 끝이 다시 바뀜(BACKLOG 101-1), `chapter_wait_days`의 꼴. 노트 `## irene`의 속 · S0 · S2.
- **110**(8장): 열쇠의 조건을 첫 피 × 15로 바꿀지(BACKLOG 101-3), 자노비 S2의 남은 몫.
- **106**: 노트 `## prudenza`의 S0 · S1 · S2 나머지 · 놀라움(복선 "먼저 쓴 이름은 지웠고요"는 곁 사연에 섰다).

## 규칙 갈래에 알릴 파일

규칙 갈래(R09 — 작업 폴더 `bravi-r02b`)가 이 가지를 받을 때(또는 이 가지가 공용을 받을 때) 부딪칠 곳.

- **골든**: `tests/golden/story_walk_100.txt` · `story_walk_500.txt`(79일차 폐점부터 — `tale_walk_100`은 그대로), UI 장(`closing-interlude-kept`에 진행 줄 · 새 셋 `counter-ch6-key` · `closing-ch6-open` · `closing-ch6-kept`, `run_ui_shots.ps1`의 `$count` 167).
- **표**: `tests/score_script_tests.gd`(T490 네 줄 · `ROW_COUNT` 130 — 규칙 갈래의 줄과 합칠 때 수를 더한다. main은 R09g에서 136), `tests/story_tables.gd`(`ACT_END_TALES`의 `extra_excluded` 세 줄 · `NEW_FACES`의 `opponent_15` · `CROSSOVER`의 `circuit_adele`), `tests/chain_tests.gd`(`_face_errors`), `tests/story_tests.gd`(`_chain_flags_only` · T407), 의뢰 트리의 수 145(`provoke_tests.gd` · `sequence_tests.gd` · `timed_tests.gd` 등).
- **`tests/stage6_tests.gd`의 `_w2_key`**: main R09f(결정 5176)의 덧조건 꼬리를 글자 그대로 옮겼다 — 합칠 때 같은 줄이어야 한다(다르면 main 쪽을 따른다). T198 ⑪의 `_w2_flags`는 `NEW_FACES`의 문 표시를 세지 않는다.
- **`tests/audio_tests.gd`의 곡 예외**: 열여섯 → 열일곱(T6173 — `circuit_adele`의 `mus_duel_grave`). 규칙 갈래가 곡 예외를 더했으면 수를 합친다.
- **데이터**: 1막 끝 사본 아홉의 `excluded_flags`(규칙 갈래가 덧조건을 얹었으면 칸이 다르니 손으로 합침 — 098이 `matteo_signature_*`에 짧은 틈 감점을 달았다), `data/day_schedule.tres`(`load_steps` 226).
- **조합**: (몸통 유효타만, 05) · (다리 스침도, 15)가 이제 하나씩 — 규칙 갈래가 같은 조합의 판을 더하면 T404. `dojo_3`(몸통 × 05 + 시간 창)과는 덧조건으로 갈린다.
