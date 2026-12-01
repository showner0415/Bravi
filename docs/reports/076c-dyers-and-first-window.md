# 계획 076c 보고서 — 첫 창 채움(⑤ 강 위의 염색장 · 한 번뿐인 판 일곱 · 반반 손의 문)과 첫 재미 판

계획 `docs/plans/076c-dyers-and-first-window.md` v2(검토 2회: 1회차 둘 다 REVISE — D1 · T1 · T2, 2회차 둘 다 APPROVE — 비차단 신규 하나(`install_hand`)는 메인이 실행 전에 계획에서 고침), 결정 2097~2110, 테스트 T410. 2026-12-02 끝.
커밋: 작업 0 `4bbd8a3` · C1 `0621f26` · C3 `27ed8a7` · C4(문서). C2(사다리)는 없다. 구현 worktree `C:\godot\bravi-076`(가지 `story-076c` — 공용 `stage6-content`에 빨리 감기로 들었다).

## 1. 한 일

- **⑤ 강 위의 염색장**(장 묶음 연계, 2장의 곁 셋): `data/commissions/chains/dyers_1~3.tres` · `data/tales/dyers_1~3.tres` — 넬라 × 로렌초(칼 든 팔) · 토마소 × 로렌초(머리) · 라파엘레 × 세라피나(다리, 라파엘레는 색 도형). 2장 첫날 + 3 · 7 · 11일. `data/story/chapter_02.tres` 곁 넷, `chapter_03.tres` `requires_knots ["dyers"]` · `min_knots` 1.
- **한 번뿐인 판 일곱**(`data/commissions/variants/` · `data/tales/`): 19 `draper_silk` · 22 `guild_hat` · 23 `count_toll` · 26 `hive_pipe` · 29 `dance_booth` · 31 `saffron_hand` · 34 `easter_feud`. 날 파일 일곱 `data/days/day_19` · `22` · `23` · `26` · `29` · `31` · `34.tres`, `data/day_schedule.tres`(그 자리 · 이야기 열).
- **반반 손의 문**(C3): 2장 `min_reputation` 20 → 14 · `min_done` 24 → 28.
- **테스트**: 새 T410(`tests/chain_tests.gd`), `tests/story_tests.gd`(`_rule_errors` ③ 넓힘 · T239 어김 단언 · T407 `REAL_REQUIRES` · 2장 줄 · 저장 도구 표 견줌 · T233 명단), `tests/week2_frame_tests.gd`(T194 8~14), `tests/stage6_tests.gd`(T198 ⑨ — `NO_PORTRAIT`), `tests/chapter_tests.gd`, `tests/old14.gd`(곁 거름), 표 · 명단(`story_tables` · `counter_art` · `stage` · `second` · `third` · `fourth` · `sixth` · `seventh` · `eighth_opponent_tests.gd`).
- **도구**: `tests/story_walk.gd` · `story_walk_main.gd` · `run_story_walk.ps1`(새 줄 `walkgapwin`), `tests/verify.ps1`(봇 단계 스물 `dyers*` · `once*`), `tests/story_save.gd`(`chain_flags` 장 묶음 규칙 · 해낸 수 표 `MIN_DONES` · 날 저장 경로 함수 둘), `tests/story_save_main.gd`(`--day=N`), `tools/play-story-ch1.ps1`(`-Day 20|25|30`), `tests/day_smoke.gd`(다시 올 손님 셈), 100일 골든 셋.
- **문서**: `docs/DECISIONS.md`(2097~2110 · 실행 줄), `docs/rules/commissions.md`(장 묶음 연계와 한 번뿐인 판 · 규칙 ③의 예외 · 2장 문 · 3장 매듭), 로드맵 074(076c 끝 · 233줄), `docs/BACKLOG.md`(075c-1 · 076-3 닫음, 076c-1~4), `docs/HANDOFF_BOARDS.md`(S-K-3 "076c 끝 — 첫 재미 판" · R5c-4 "076c 뒤"), 이 보고서, `docs/PROGRESS.md`, `CLAUDE.md` 9장, `docs/HANDOFF.md`.

## 2. 직접 실행해서 확인한 것 / 확인 못 한 것

모두 verifier(Haiku)가 차례표 `story-076c`로 돌렸다. 결과 파일은 `%TEMP%\bravi-076c\`.

| 완료 기준 | 결과 |
|---|---|
| 1 ⑤ | T410 PASS(INFO 한 번뿐인 판 7 · 장 묶음 판 3), `walkchain` dyers 늘 해냄 · 늘 거절 23 → 31, 3장은 모든 손에서 ⑤의 매듭 뒤, `_rule_errors` ③ 어김 단언 PASS |
| 2 한 번뿐인 판 | T410 · T406 · T409 · T194 PASS |
| 3 걷기(C3 뒤) | `walkratio,15-34` 늘 해냄 20/60(33%) · 반반 18/60(30%) · 반반(b) 18/60(30%), `walkgapwin,15-34` 세 손 1, `band,half+halfb` 2~5장 · 엔딩 모두 OK, `walkvia` `latest`는 늘 못 해냄 두 손뿐. 늘 해냄 장 첫날 5 · 20 · 33 · 46 · 60 · 엔딩 60 그대로 |
| 4 봇 | 열 단계 모두 (가) 띠 안 — 아래 표 |
| 5 | tests **310** ALL PASS(84 · 65 · 82 · 79), 스모크 OK, 저장 도구 열하나 OK, `OLD14` 42일 골든 셋 SAME, 100일 골든 셋 다시 씀 · `storygold100` SAME, UI 147 — DIFF 다섯(`select*`) |
| 6 | 판 S-K-3 "076c 끝"을 세웠다 — 사용자의 손맛 판은 아직 |

- 100일 골든의 처음 다른 날: C1 — `tale_walk_100` · `_nostory` 19일차(첫 한 번뿐인 판), `story_walk_100`은 1일차부터 곁 상태 칸에 `dyers_1~3`이 붙음(날의 내용은 19일차부터). C3 — `story_walk_100` 13일차 한 줄(2장 문의 준비 칸 `hearing` → `-`, 해낸 수 28이 아직 안 참).
- 날 저장 셋의 앞 셋 = 골든 `walk,always,N`: 20 `hearing_anselmo/08 · dance_shove/07 · first_blood/01`, 25 `usurer_hand/06 · draper_apron/07 · legs_only/02`, 30 `fathers_sword_3/01 · draper_apron/07 · usurer_hand/06` — 글자까지 같다. `-Day 20 -Chapter 2`는 거절 · 파일 안 씀.
- UI DIFF 다섯은 sonnet 하위 에이전트의 눈 판정으로 쪽 수 1/11 → 1/13뿐(배치 · 글 그대로).

**V2 봇 판**(끝 단, `-Opening 3 -Nine -Runs 60`):

| 단계 | 상대 · 단 | 평균 | 100점 | 끝 | `wrong` 평균 · 조건 종료 |
|---|---|---|---|---|---|
| `dyers1` | 03 로렌초 6 · 팔 | 37.3초 | 60 | 조건 60 | 33.3초 · 39 |
| `dyers2` | 03 6 · 머리 | 55.9초 | 54 | 조건 54 · 패배 6 | 39.6초 · **18** |
| `dyers3` | 04 세라피나 6 · 다리 | 68.8초 | 60 | 조건 60 | 55.5초 · **16** |
| `oncesilk` | 06 베아트리체 6 · 몸통 | 66.3초 | 60 | 조건 60 | 63.9초 · 39 |
| `oncehat` | 02 브루노 7 · 모자 | 71.2초 | 60 | 조건 60 | 58.2초 · **22** |
| `oncetoll` | 08 코르넬리아 6 · 첫 피 | 66.0초 | 60 | 조건 60 | 57.0초 · **25** |
| `oncepipe` | 02 7 · 손 | 47.7초 | 60 | 조건 60 | 47.8초 · 38 |
| `oncebooth` | 08 6 · 몸통 | 66.0초 | 60 | 조건 60 | 57.0초 · **25** |
| `oncesaffron` | 07 굴리엘모 6 · 손 | 48.2초 | 60 | 조건 60 | 50.1초 · 43 |
| `oncefeud` | 06 6 · 머리 | 66.5초 | 60 | 조건 60 | 64.0초 · 39 |

시간 초과는 스무 단계 모두 0. `wrong` 다섯(굵게)은 (나) 띠 ≥ 30 밖 — 고치지 않는 줄(2081), 수는 BACKLOG 076c-1 · 판에. 견줌의 줄: `dojo1` · `dojo4`(03) · `widehat` 66.8초(06) · `wideshove`(07) · `father1` 48.0초(02 팔)와 같은 결.

**V3 문 칸 걷기**(사본, 손 여섯): g0 `ch1early`(= 실제) V1과 0줄 다름 · g1 2장 14/27 → 반반(b) 2장 25 EARLY만 남음 · g2~g4(3~5장도 내림) 나아지지 않음 · g5 · g6 2장 해낸 수 30 → 반반 2장 28 → 3~5장 LATE · 28% · **g7 14/28 → 모두 OK** · g8 14/29 → 모두 OK(반반 5장 78, 띠 끝). g7을 골랐다.

확인 못 한 것: 손맛 · 템포 · 재미(사용자의 손맛 판 — 4번), 게임 창에서의 흐름(playtester는 부르지 않았다 — 창에서만 볼 새 화면이 없다).

## 3. 설계 문서와 다르게 구현한 부분과 이유

- **2장 문의 해낸 수 28**: 계획의 사다리는 24 → 27 → 30이었는데, 27은 반반(b)이 하루 이르고 30은 반반이 하루 늦어 3~5장이 늦어지고 비율이 28%로 떨어졌다. 두 걸음 범위 안의 사잇값 28이 모든 기준을 채워 골랐다(결정 2107). 3~5장 문은 고치지 않았다.
- **저장 도구의 해낸 수 표**(계획 밖, C3): 장 저장은 "장마다 해낸 수 24"를 박아 두어(`TALLY_STEP 27`) 2장 문이 28이 되자 스모크의 2장 열림 다리가 떨어졌다. 장마다의 표 `MIN_DONES`(9 · 28 · 24 · 24 · 24)로 바꿨고, 주석이 말하던 "T407이 지킨다"가 실제로는 없어 T407에 `MIN_DAYS` · `MIN_DONES`와 데이터의 견줌을 더했다. 장 저장의 해낸 수가 2장 36 → 40, 3장 63 → 67, 4장 90 → 94, 5장 117 → 121이 된다(도구 주석도 고침).
- **스모크의 다시 올 손님 셈**: 스모크가 따로 세는 값은 이야기의 `from_day`만 봐서, ⑤의 첫 판(끝 표시가 있는 장 이야기)을 2장이 열리기 전부터 셌다. 게임(`TaleLine._stands_from`)처럼 장의 첫날로 거르게 했다(장 밖 이야기는 그대로).
- **떨어진 옛 단언 둘**(W3의 꼴, 단언은 살림): T233의 장 이야기 명단 여덟 → 열하나, T198 ⑨는 그림 빠짐 목록(`NO_PORTRAIT`)을 빠짐으로 세지 않음.
- **날 저장의 앞 셋은 OK 줄 끝이 아니라 따로 `STORY SAVE FRONT` 줄**: ps1이 `STORY SAVE OK` 줄을 정확히 하나로 읽기 때문(구현자).
- **흥정 별**: `hive_pipe` 3(체칠리아의 기존 두 의뢰가 0 · 3으로 갈려 나중 판을 따름). `dyers_3` 성공 한마디의 오타 "그였소" → "그어졌소".
- 메인이 직접 고친 것(작은 테스트 · 도구 · 데이터 몇 줄 — 장 파일 두 칸, T407, 스모크 셈, 저장 도구 표, ps1 주석). 나머지 코드는 Sonnet 구현자 넷.

## 4. 사용자가 결정해야 할 것

- **판 S-K-3 "076c 끝" — 첫 재미 판**(직접 해 보고 답한다): `powershell -ExecutionPolicy Bypass -File tools\play-story-ch1.ps1 -Day 20`(또는 `25` · `30`) — 늘 해냄 손의 그날 아침, 영업 세이브와 따로. 물음 K3-1 밀도(+ 조건이 같은 손으로 느껴지는가) · K3-2 ⑤의 흐름 · 라파엘레 색 도형 · K3-3 얼굴 · K3-4 메인을 잊었는가 · K3-5 앞 계획의 볼 거리. 돈은 걷기 값이고 업그레이드는 없다(가게에서 산다).
- 메인이 대신 고른 것(되돌리기 쉬움): 판 열(로드맵 7~8을 넘음 — 2097), 한 번뿐인 판 일곱의 날 · 의뢰인 · 상대(2100), 칸 · 글(2104 — 임시), 2장 문 14 · 28(2107), 연습 화면 장의 DIFF 받아들임(2108 가).
- 판 R5c(규칙 갈래)의 답으로 06 · 08이 바뀌면 한 번뿐인 판 넷(`oncesilk*` · `oncefeud*` · `oncetoll*` · `oncebooth*`)을 다시 잰다(판 R5c-4 "076c 뒤").

## 5. 다음 작업 제안

- **077 메인 보강 ㄱ**(바스티아노 신념형 · 니노 필경사 · 주인공의 과거 — 4 · 5장 · 2장의 글, 도시 소식 칸): 손맛 판의 답을 기다리지 않고 시작할 수 있다. 계획 번호가 바뀌므로 이 보고 뒤 `/clear`.
- 손맛 판의 답이 "북적인다" · "모자라다" · "조건이 같은 손"이면 081의 한 번뿐인 판 몫과 조건을 고친다. "색 도형이 거슬린다"면 080b(라파엘레 그림)를 당긴다.
- BACKLOG 076c-2(`ch1early` 프리셋이 실제 2장과 다름)는 다음 문 칸 걷기 때.

라운드: 검토 2회(1회차 REVISE · REVISE, 2회차 APPROVE · APPROVE). 최종 판정: 완료 기준 1~5 충족, 6은 판을 세웠고 사용자의 답을 기다린다.
