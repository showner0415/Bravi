# 계획 203 — 3막 1장 「날짜가 붙은 칙령」 (2026-12-29)

- 계획 `docs/plans/203-chapter12-posted.md` v1.1 · 가지 `story-130`(작업 폴더 `C:\godot\bravi-story120d`) · 결정 3254~3261 · 테스트 T486
- 검토 2회: v1 1회차 design REVISE(D1 — 열쇠 사연의 "두 번"이 두 뜻) · tech REVISE(T1 — 테스트 예외 셋의 바뀐 식이 줄 단위로 없음) → 차단 둘 이하 · 통과 조건이 구체적이라 메인이 그 절만 고쳐 v1.1(결정 7110) → 2회차 둘 다 APPROVE
- 커밋: 바탕 2199acc0 · 계획 9a8b38b4 · C1 34f97535 · C2 c0881b57 · C3 문서(이 보고서가 든 커밋)

## 1. 한 일

- **실제 일정에 3막 1장**: `data/story/chapter_12.tres`(`posted`, `act = 3`, 문 20 · 12 · 250 · 22 · 310 · 매듭 0 · 곁 없음) · 갈래 `fallen`(11장 `kept`) → `base` · 토마소의 증인 줄 넷(10장 끝 표시로 갈림) · 일정 `data/day_schedule.tres`(`load_steps` 454 → 456).
- **열쇠** `data/commissions/story/posted_nino.tres` · `data/tales/posted_nino.tres` — 필경사 니노의 끌어내기(받아낼 수 1) × 젬마 첫 얼굴 · 광장 · 표시 `gemma_met`. `variants/milliner_sleeve.tres`에 문 `gemma_met`, `NEW_FACES`에 `opponent_19`.
- **테스트 · 도구**: T486(`tests/chapter_tests.gd`) · T480 한 줄 · T520 ③ · T545 ⑤ · T526 ③의 한 파일 예외 · T490 대본 두 줄 · 봇 단계 셋 `posted12` · `posted12t3` · `posted12naive` · UI 장 셋 `counter-ch12-key` · `closing-ch12-open` · `closing-ch12-kept` · 저장 날 249 · 250 · 310 · 걷기의 11장 손(`_act2_last_chapter`) · 걷기 골든.
- **문서**: 인물 노트 · 자리 표, 결정, `rules/commissions.md`, BACKLOG(202-5 닫음 · 203-1 · 2 · 4 · 5 · 6), 로드맵 124, 판 S-L-7, PROGRESS, `CLAUDE.md` 9장.
- **`scripts/` · `data/opponents/` · `data/days/` 0줄 · 판정 코드 0줄.**

## 2. 확인한 것 · 확인 못 한 것

**확인한 것**

- **작업 0**: 새 이름 · 결정 겹침 0, 조합 (끌어내기, −1, 19) 0, `CROSSOVER` 줄 불요, `impact.psd1` 더할 줄 0. 글 길이 — 열쇠 사연 216 · 가장 긴 갈래 `base` 58 · 합 275(≤ 280) · 형편 34 · 열림 87 · 끝 글 88 / 75 / 74 · 증인 줄 42 / 44 / 45 / 44, 한도를 넘는 글 0.
- **골든**(다시 쓰기 넷 OK): `golden_day_diff -MinDay 249 -SkipFrame` `RESULT: OK` — `story_walk_100` · `tale_walk_100` · `tale_walk_100_nostory` 다른 열쇠 0, `story_walk_500`은 249~500일차만(254 열쇠 · 그 밖 0). `story_walk_100.txt`는 장 상태 칸이 11 → 12자가 된 것만.
- **W(걷기)** — 12장:

| 손 | 첫날 · 끝 | 연 길 | `bandact` 막 3 첫 줄(띠) | 창 241-270 늘 해냄 셈 |
|---|---|---|---|---|
| always | 250 kept | gates | OK(240-258) | 4/90 |
| half | 250 failed | gates | OK(240-290) | 4/90 |
| halfb | 250 kept | gates | OK(240-290) | 4/90 |
| declinekey | 250 declined(끝난 날 254) | gates | OK(240-270) | 3/90 |
| fail | 310 failed | latest | OK(240-310) | 7/90 |
| failhurt | 310 failed | latest | OK(240-310) | 7/60 |

  - 3막 끝 줄 · `bandfinal`은 EARLY(무시 — 3219). `walkgap2` always 20(251부터).
  - `walkcameo`(12장 끝) 손마다 하나: always · halfb `story.end.draft.kept`, half · fail · failhurt `failed`, declinekey `declined`.
  - 250일차 always의 목록: `posted_nino`(19) · `draper_gown_s1_paid`(12) · `clara_mask_s2`(11), 같은 날 19의 다른 판 0.
- **ⓖ `-Mode act3 -Long`**(실제 12장 + 시험용 13~17장): 손 여섯의 `bandact` 막 3 두 줄 · `bandfinal` 모두 OK, LATE · EARLY 0(always 250 · 17장 380 · final 381 / half 250 · 383 · 384 / halfb 250 · 380 · 381 / fail · failhurt 310 · 456 · 457 / declinekey 250 · 384 · 385).
- **ⓗ 저장**: `-Day 250` `STORY SAVE ACTSHOP hand=always posted_first=250` · `STORY SAVE OK` / `-Day 310` `hand=fail posted_first=310` · OK / `-Day 249` OK.
- **C1 check**(`-Long`): `CHECK: OK` k1-a0d3fb6(셋째 — 부름 셋) — tests fast 428 ALL PASS(A 96 · B 101 · C 147 · D 84 — 고른 몫) · storygold 42 · 100 · 500 · storylong 3000 · UI 210, DIFF 둘(`closing-ch11-kept` · `closing-interlude2-kept` — 12장이 들어 진행 줄이 섬, 기대대로).
  - INFO: `T424 gemma recurring_opponent 판 1/4 모자람 3` · `T441 증인 줄 — 장마다 0/7/0/0/6/2/2/2/2/2/3/4` · `T520 의뢰 트리의 끌어내기 판 9` · `T545 ② 찬 판`에 `posted_nino.tres` · `T404 둘인 열쇠 33` · `pagestat,0,159,293,72,1.834`.
- **끝 확인**: `check -Full -Long` `CHECK: OK` 열쇠 **k1-d9f0e58**(부름 넷 — 첫째 · 셋째 PARTIAL, 둘째는 메모리 부족으로 셸이 꺼져 다시 부름, 넷째 OK) — tests **511** ALL PASS(fast A 109 · B 141 · C 157 · D 95 + stats 5 · 4) · smoke OK · counter 30 · storygold 42 · 100 · 500 · storylong 3000 · opponent 57 · pattern 180 · UI **213**(기존 장 same 210 · 새 장 3, DIFF 0 — C1에서 받은 둘은 바탕이 C1이라 same), `fail: -`. C2 check를 따로 돌리지 않고 이 한 번으로 봤다(3번 5). 이 열쇠의 트리는 C2 코드 + 인물 노트 둘이고, 그 뒤는 확인이 읽지 않는 문서뿐이다.
- **UI 장 셋 눈 판정**(창으로 찍은 세 장, `sonnet`): (가) `counter-ch12-key` 통과 — 꼬리표 "필경사 니노 · 이야기 3막 1장", 사연과 갈래 문단("… 그걸 보고도 여기로 왔대요.")이 쪽 넘김 없이 말풍선 안에 다 들고 조건 줄 "버릇 끌어내기 — …"도 안에 있음, 의뢰인 그림 섬. (나) `closing-ch12-open` 통과 — 머리 "이야기 — 3막 1장 「날짜가 붙은 칙령」", 열림 글이 판 안에 다 듦. (다) `closing-ch12-kept` 통과 — 끝 글과 토마소의 증인 줄 하나가 겹침 없이 섬. 세 장 모두 깨진 글자 · 빈 상자 없음.

**봇 띠**(60판씩. (가) `posted12` 100점 ≥ 36 · 평균 30~120초 · 시간 초과 ≤ 6, (나) `posted12naive` 100점 ≤ 20, (다) `posted12t3` 보고만)

| 단계 | 받아낼 수 | 100점 | 평균 초 | 시간 초과 | 끝 | 버릇 반응 판당 | 받아냄(막힘 + 패리) | 맞음 |
|---|---|---|---|---|---|---|---|---|
| `posted12`(1단) | 2 | 16 | 35.5 | 0 | 조건 종료 16 · 패배 44 | 2.23 | 0.15 + 0.77 | 1.32 |
| `posted12t3`(3단) | 2 | 11 | 36.1 | 0 | 조건 종료 11 · 패배 49 | 2.17 | 0.25 + 0.75 | 1.17 |
| `posted12naive` | 2 | 0(부분 59) | 31.8 | 0 | 조건 종료 59 · 패배 1 | 0 | 0 | 0 |
| `posted12`(1단) | **1** | **27** | 30.7 | 0 | 조건 종료 27 · 패배 33 | 1.93 | 0.15 + 0.70 | 1.08 |
| `posted12t3`(3단) | **1** | 27 | 31.3 | 0 | 조건 종료 27 · 패배 33 | 1.87 | 0.18 + 0.63 | 1.05 |
| `posted12naive` | **1** | 0(부분 59, 평균 충족도 73.8) | 31.8 | 0 | 조건 종료 59 · 패배 1 | 0 | 0 | 0 |

- **사다리 한 걸음**(3258): (가)가 16 < 36이라 `count` 2 → 1(사연 "한 번 받아내" · `PLANNED_SWAPS` · T490 두 줄 — 반응 하나 100 · 물러섬 75 · T486의 `POSTED_COUNT`). 걸음 뒤에도 (가) 27 < 36 — 값을 두고 BACKLOG 203-2 · 판 S-L-7 ④ 덧물음으로. (나) 통과.
- 까닭의 읽기: 붙어서 버릇을 부르는 길이 젬마에게 맞는 길이라(판당 반응 1.9 가운데 받아냄 0.85 · 맞음 1.08) 받아낼 수를 줄여도 33/60을 진다. 202의 `gemclose`(BACKLOG 202-5)와 같은 뿌리다. 젬마의 값 · 자세 칸 · 감점은 바꾸지 않았다.

**확인 못 한 것**

- 손맛(판 S-L-7 — 사용자).
- 끌어내기가 사람 손에도 벌처럼 느껴지는가(봇은 사람이 아니다).

## 3. 계획과 다르게 한 것

1. 사다리 한 걸음 — 받아낼 수 1, 그리고 띠 (가) 밖인 채 받음.
2. T233의 장 이름 열 · 이야기 → 장 표를 고침(작업 0의 닫힌 목록 밖 — BACKLOG 203-6). C1 check 첫 부름이 이것으로 FAIL했고, 둘째 부름은 다른 세션의 찍기와 겹쳐 메모리 부족으로 셸이 꺼져 결과가 없었다.
3. `tests/verify.ps1`의 `$scripts` 표에도 봇 셋을 넣음(계획은 `$extra`와 출력 거름만 — 없으면 `FAIL (unknown step)`).
4. `tests/run_ui_shots.ps1`의 `$storyShots` 목록 · storyfit 종류 표(계획에 없던 두 자리).
5. 확인의 차례 — 테스트가 읽는 인물 노트를 먼저 고치고 C2 check와 끝 확인을 `-Full -Long` 한 번으로 묶음(이 컴퓨터에서 전체 확인 한 번이 15~25분).
6. 로드맵 301행의 "12장 뒤 소식"은 207로(3256).
7. 봇은 1 · 3단(202가 넘긴 1 · 2단과 다름 — 알림 ③).
8. C1 check의 tests 수는 고른 428(계획의 기대 510은 전체 수 — 전체는 끝 확인).

## 4. 사용자가 결정해야 할 것 (모두 막지 않음)

- 알림 ① 젬마의 첫 얼굴이 빌린 몸(세라피나 — 안경 · 장부)으로 선다 ② 12장 뒤 소식은 207이 짓는다 ③ 열쇠의 봇 판은 1 · 3단 ④ 열쇠 사연이 한 문단 216자.
- ㉤ 봇 띠 (가) 밖을 받은 것(받아낼 수 1 — BACKLOG 203-2, 판 S-L-7 ④ 덧물음)이 괜찮은가.
- 판 S-L-7(3막 첫 재미 판 — 저장 날 249 · 250 · 310, `tools\play-story-ch1.ps1 -Day 250` 등. 글은 `docs/HANDOFF_BOARDS.md`).
- 여전히 기다리는 것: 판 S-L-7 ③ · 띠 ④(3253) · 판 S-L-6.

## 5. 다음 작업 제안

- **204**(3막 꼬리 · S3 ㄱ — `tail_e1~7` · 이네스 · 클라라 · 가스파로 S3, 로드맵 302행) · 곁 **202b**(젬마의 그림).
- 합친 수(203 뒤): tests 510 → **511**(끝 확인이 셈 — fast 502 + stats 9) · `ROW_COUNT` 436 → **438** · 의뢰 트리 267 → **268** · 상대 19 · UI 210 → **213** · 장 11 → **12** · `ONE_OFFS` 54 · 일정 `load_steps` 454 → **456** · `R08F_SWAPPED` 21 → **22** · `NEW_FACES` 8 → **9** · `SAVE_DAYS` 24 → **27** · 노트 머리 56 · 이벤트 골든 76줄(돌리지 않음) · 다음 결정 **3262** · 테스트 **T487**.

## 204 · 207 · 뒤 계획에 넘기는 것

- **204**: 12장이 쓴 날 249(열림) · 250(늘 해냄 열쇠) · 310(늦어도). `tail_e*`는 250일차부터 12장 열쇠와 같은 날에 선다 — 머리 판 자리는 장 열쇠가 먼저.
- **207**: 12장 뒤 소식(10장 끝의 빈 짝 둘 · 젬마 S0의 옛 동무), 12장 끝 카드의 다음 장 진행 줄, 작업 0 ③의 Grep 낱말(BACKLOG 203-6).
- **208 · 208c**: 창 241-270의 남은 몫(늘 해냄 4/90 → 18/90).
- **211**: 젬마 3단(302일차). 그녀의 도전장은 12장 끝 글에서 떼지 않은 채다.
- **213**: 놀라움의 복선 "숨기지 않고 붙였으니 거둘 때도 그러겠대요"(`posted_nino` 사연).
- **222**: `milliner_sleeve`의 꼬리 자리(문 `gemma_met`).
- **받기 NNNa**: BACKLOG 203-4.

## 규칙 · 손맛 · 도구 갈래에 알릴 파일

- **규칙 갈래의 테스트**: `tests/provoke_tests.gd`(T520 ③ · T545 ⑤ — `posted_nino`만 첫 문단, T520 ④ 의뢰 트리 268), `tests/swap_tests.gd`(`PLANNED_SWAPS` · `R08F_SWAPPED` 22 · T526 ③), `tests/score_script_tests.gd`(T490 두 줄 · `ROW_COUNT` 438 — 합칠 때 수를 더한다), 의뢰 트리의 수 268(`sequence_tests.gd` · `timed_tests.gd` 등), `tests/verify.ps1`(`$extra` · `$scripts`의 봇 셋 · 거름 한 줄).
- **걷기 · 찍기 도구**: `tests/story_walk.gd`(`_act2_last_chapter` · `_target_chapter`), `tests/long_frame_tests.gd`(T418 · T480 등), `tests/story_tests.gd`(T233 · T407), `tests/ui_shots.gd`(12장 열 · `_closing_interlude2_kept`), `tests/run_ui_shots.ps1`(`$count` 213 · `$storyShots` · storyfit 종류), `tests/story_save.gd` · `tools/play-story-ch1.ps1`(저장 날 셋).
- **골든**: `tests/golden/story_walk_500.txt`(249일차부터) · `story_walk_100.txt`(frame 칸), UI 장(11장 뒤 상태의 DIFF 둘 · 새 셋).
- **데이터**: `data/day_schedule.tres`(장 · 이야기 · 1행 — 손으로 합침), `data/commissions/variants/milliner_sleeve.tres`(`requires_flags`).
- **표**: `tests/story_tables.gd`(`NEW_FACES`), `tests/story_screen_tests.gd`(T523), `tests/counter_art_tests.gd` · `stage_tests.gd` · `audio_tests.gd` · `second_opponent_tests.gd`, `tests/chapter_tests.gd`(T486). `tests/impact.psd1`은 고치지 않았다(기존 접두가 새 장 셋을 덮는다).
- **손맛 갈래 · 받기**: `opponent_19.tres`는 고치지 않았다. 휩쓸기 · 패리 · 받아넘김의 덤 · 엉킴 판정이나 `read` · `-Provoke` 봇을 바꾸면 이 띠가 바뀐다.
- **곁 세션(그림)**: 202b — 젬마가 실제 일정에 처음 서는 날은 늘 해냄 250일차. 니노의 그림은 있는 `nino.png` 그대로.
