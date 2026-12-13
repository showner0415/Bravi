# 계획 R08e 보고 — 바꾸기 ㄱ: 기존 의뢰 여덟에 금지 · 시간 창 (2026-12-11)

계획 `docs/plans/R08e-overlay.md` v2 · 결정 5047~5060 · 새 테스트 T523~T525(새 `tests/overlay_tests.gd` · T524는 `practice_screen_tests.gd`) · 가지 `R08e-overlay`(공용 `stage6-content` `dfd2377`에서 냄, 작업 폴더 `C:\godot\bravi-r02b`, 공용에 안 듦 · push 안 함).
검토: design 1회 APPROVE(비차단 — `veteran_2`의 `fail_line`이 `veteran_3`과 어긋남 → 고침), tech 1회 REVISE(T1 — `select-story`가 고르는 판이 바뀌면 그 장은 정상으로 다르다) → 메인이 계획을 고쳐(결정 7110) v2, tech 2회차 APPROVE. 라운드 2, 최종 판정 둘 다 APPROVE.

## 1. 한 일

판 R8의 사용자 답(2026-12-11): 1 "헷갈린다" / 2 "안 가혹하다 · 읽힌다" / 3 "괜찮다" / 4 "조금 무겁긴 한데 나쁘진 않아" / 5 "말 안 해도 돼" / 6 "경고 필요없어" / 12(R08d-5) "좀 싱거워" / 나머지 "알아서 정해주거나 나중에 필요할 때 또 물어봐줄래". 이 계획이 결정 줄 5047~5052로 판 R8을 닫았다.

| 커밋 | 내용 |
|---|---|
| `77776d0` | 계획 v2 |
| `7f412eb` C1 | 걷기 · 연습 화면 · 테스트 틀(데이터 0) — `tests/story_walk.gd` `install_hand`가 덧조건을 비움(5053) · `commission_select.gd`(`help_text` 셋째 인자 · `HELP_DIVE_HOLD` · `pick_commission`이 막는 법을 다시 지음, 5047) · `practice_screen_tests.gd`(T524) · 새 `overlay_tests.gd`(T523) · `boar_drive_tests.gd` T187(`_drive_main`, 5060) · `run_tests.gd` · `impact.psd1` |
| `b9e7dc8` C2 | 여섯 판 — 찌르기 금지 · 물러섬 금지 · 시간 창(06 · 07 밖): `boar_drive` · `hive_hireling` · `guild_hat` · `carnival_2` · `dojo_3` · `veteran_2`, `score_script_tests.gd`(T490 줄 +, `ROW_COUNT`), `manuscript_tests.gd` T75 한도 |
| `33de2bd` C3 | 06 · 07의 `draper_silk` · `saffron_hand`(마지막 데이터 커밋, 5059), `score_script_tests.gd` `ROW_COUNT` 88, UI 바탕 `counter-boar-drive` |
| C4 | 문서 — `docs/DECISIONS.md`(5047~5060 · 실행 ① ②) · `docs/rules/commissions.md`(덧조건 단락) · `CLAUDE.md` 9장 · 로드맵 v4 · `docs/BACKLOG.md` · `docs/PROGRESS.md` · `docs/HANDOFF.md` · `docs/HANDOFF_HISTORY.md` · `docs/HANDOFF_BOARDS.md` · 이 보고서 |

덧조건: 찌르기 금지 `draper_silk` · `saffron_hand`, 물러섬 금지 `boar_drive` · `hive_hireling`(`penalty_per` 25), 시간 창 빨리 `guild_hat`(종 75초) · `carnival_2`(50) · `veteran_2`(80)(`miss_penalty` 30), 늦게 `dojo_3`(60, 50). 본 조건 · 플래그 · 상대 `.tres` · 날 · 일정 · 판정 · 뇌 · 결투 화면 0줄. `docs/story/characters.md` 0줄(조건을 말하는 구절이 없음 — 작업 0 ⑥).

## 2. 직접 실행해서 확인한 것 / 확인 못 한 것

확인한 것(메인이 `tests/check.ps1`을 전경으로):

- C1 OK(트리 `8852b7a` — Full 고름, 걷기 골든 42 · 100 같음, UI 156 바탕과 같음), C2 OK(트리 `1e88d15`), C3 OK(트리 `a3c0a15`).
- **계획 끝 `check.ps1 -Full -Long` OK(트리 `a3c0a15`)**: 테스트 A 79 · B 99 · C 85 · D 141 · 통계 9 ALL PASS, 스모크, 걷기 골든 42 · 100 · 500 · 3000일 걷기 OK, 상대 찍기 57 · 패턴 125 · UI 156. C4는 문서만이라 이 트리가 믿는 바탕이다.
- T523 ⑦ INFO: `select-story`가 고르는 판은 C1 · C2 · C3 모두 `feather_cut`(5줄) 그대로 — `select-story` 장은 바탕과 같음.
- 덧조건 없는 부위 · 유효타만 파일 **56 → 48**을 직접 다시 셌다(`data/commissions`의 `.tres`에서 `graze_penalty = 0`이고 `script = ExtResource("3_target_part")`를 쓰고 `modifiers = `가 없는 파일). `graze_penalty = 0` 파일은 63(부위 56 · 무장 해제 7), 그 가운데 덧조건이 있는 것은 이 계획의 여덟(모두 부위 판)뿐이라 부위 56 − 8 = 48이 맞다. 덧조건 파일 전체 8 · 의뢰 파일 124 그대로.
- **봇**(60판씩, `-Opening 3 -Nine`, 그날의 단) — 종의 판단(5054):

| 걸음 | 판 · 상대 단 · 종 | 평균 | 100점 · 부분 · 0점 | 평균 충족도 | 감점이 든 판 | 몫 |
|---|---|---|---|---|---|---|
| `oncehat` | `guild_hat`, 02 7단, 75초 | 71.2초 | 36 · 24 · 0 | 88.0 | 24 | 지킨 60% (띠 40~70 안) |
| `carn2` | `carnival_2`, 11 2단, 50초 | 47.3초 | 41 · 19 · 0 | 90.5 | 19 | 지킨 68% (안) |
| `vet2` | `veteran_2`, 11 5단, 80초 | 79.4초 | 36 · 24 · 0 | 88.0 | 24 | 지킨 60% (안) |
| `dojo3` | `dojo_3`, 05 6단, 늦게 60초 | 45.5초 | 7 · 53 · 0 | 55.8 | 53 | 어김 88% (50% 이상 안), 60 + 45.5 ≤ 120 |
| `drive` | `boar_drive`, 09 1단 | — | 60 · 0 · 0 | — | 0 | 금지를 못 잼 |
| `apiary` | `hive_hireling`, 01 8단 | — | 60 · 0 · 0 | — | 0 | 금지를 못 잼(봇이 멀리로 안 물러섬) |
| `oncesaffron` | `saffron_hand`, 07 6단 | 48.2초 | 60 · 0 · 0 | — | 0 | 봇이 과녁만 침 |
| `oncesilk` | `draper_silk`, 06 6단 | 66.3초 | 0 · 11 · 49 | 6.7 | 60 | 덧조건 감점 판당 93.33 — 금지를 모르고 가운데 찌르기로 몸통을 노리는 봇의 바닥 |

  - **종은 넷 모두 처음 값 그대로, 옮기지 않았다**(L도 옛 수와 같음 — 위험 R5 안 섬).
  - 금지 넷의 수는 바닥일 뿐(BACKLOG R08e-3). 한 번뿐인 `draper_silk` 19일차가 사람 판에서 가혹한지는 다음 손맛 판(BACKLOG R08e-4).
- **작업 0 ③의 갈림**: (라) — `story-088` · `story-095b` · `story-096e2` · `story-096e3`는 여덟 판 파일 · `boar_drive_tests.gd` · `story_walk.gd` · `commission_select.gd` · `practice_screen_tests.gd`를 안 고쳤다. 고친 것은 `data/opponents/opponent_05 · 06 · 07.tres`(늦은 단)와 `tests/score_script_tests.gd`(5~19줄 — 합칠 때 `ROW_COUNT` · 이름 줄이 겹침, 두 쪽 줄을 다 살리고 수를 더함)뿐이라 계획 그대로 가고, 05 · 06 · 07의 늦은 단이 공용에 든 뒤 `dojo3` · `oncesilk` · `oncesaffron` 걸음을 다시 잰다(BACKLOG R08e-2).

- **playtester 창 확인(계획 확인 C2-4 — 커밋 `33de2bd`, P1~P4 모두 통과, 게임 로그 오류 0)**: T523 ⑤ INFO가 여덟 판 모두 "결투 조건 글 4줄"이라 창에서 봤다.
  - P1 `boar_drive` 결투: 조건 글 4줄이 판 안에 다 보이고 간격 글 · 엉킴 막대 · 상대 이름 줄과 겹치지 않는다. 조준 칸의 "뒤로 물러서면 -25"도 칸 안.
  - P2 `dojo_3` · `guild_hat` 결투: 4줄이 들고 오른쪽 위 "남은 시간 … · 종까지 N초"와 방심 막대와 떨어져 읽힌다.
  - P3 연습 화면: 로렌초 + 물러섬 금지 시험 의뢰에서 뛰어들기 줄이 "막아라" 꼴로 바뀌고 다른 의뢰에서 돌아온다(`boar_drive` · `hive_hireling`을 골라도 바뀜). 칸은 늘 3줄 · 높이 그대로. 버릇 줄이 "버릇 — 성난 뛰어들기"로 짧아지는 것은 5047의 뜻한 동작.
  - P4 `boar_drive` · `hive_hireling`의 카드 사연이 칸 안에 들고 조건 줄 · 버튼과 겹치지 않는다.
  - **참고(BACKLOG R08e-5)**: 16pt 4줄은 화면에서 y 132쯤까지 내려와 게이지 자리(y 128)에 닿는다. 이번 여덟은 게이지가 없는 조건(부위 + 금지 · 시간 창)이라 겹침이 없지만, 게이지가 뜨는 본 조건(받아 주기 · 대련 · 무장 해제 · 차례 · 끌어내기 · 져 주기)에 덧조건을 얹으면 겹친다 — 그런 판은 지금 데이터에 없다.

확인 못 한 것:

- 결투를 끝까지 치른 뒤의 감점 표시 · 정산 화면(창에서는 시작 HUD만 봄 — 셈은 T490 대본 줄이 지킨다).
- 사람 손의 판 느낌(BACKLOG R08e-4).

## 3. 계획 · 설계 문서와 다르게 구현한 부분과 이유

- **T75**(`tests/manuscript_tests.gd` — HUD 조건 글 높이 74 안)가 C2에서 여섯 판 모두 76으로 걸렸다(유효타만 부위 판의 조건 글 3줄 + 덧조건 1줄 = 4줄). 계획이 못 본 테스트다. 덧조건 판만 한도 76으로 고쳤다. 화면 코드 0줄. 창에서는 넷째 줄이 게이지 자리(y 128)에 닿으나 이번 여덟은 게이지가 없어 겹침이 없다(BACKLOG R08e-5).
- `veteran_2`의 `fail_line`은 v2의 글(design 검토 비차단 지적 — `veteran_3`과 맞춤). `veteran_2`는 늦게가 아니라 빨리(5055 — 계획이 로드맵 5-2를 갈음한 것으로 로드맵 v4에 적음).
- 글자 수를 줄인 판은 없다(사연 274 · 265 · 217 · 251 · 267 · 260 · 225 · 227자).
- DECISIONS의 5047~5060은 R08d의 실행 줄 ③ 뒤에 놓았다(5046 줄과 R08d 실행 줄 사이가 아니라 그 블록 뒤).
- C1~C3의 `check.ps1` 요약은 메인이 받은 것을 그대로 옮겼다(문서 담당이 직접 돌리지 않음).

## 4. 사용자가 결정해야 할 것

없다. 알림만:

- `veteran_2`를 늦게에서 빨리로 바꿨다(5055). 늦게 판은 `dojo_3` 하나, 로산나(11)가 빨리 둘(`carnival_2` · `veteran_2`). 되돌림 길은 늦게 45초 또는 이 판을 빼고 7판.
- 봇이 금지를 지키지 못해 `draper_silk` 봇 수는 0점 49/60의 바닥이다 — 한 번뿐인 판(19일차)이 사람 판에서 가혹한지는 다음 손맛 판에서 본다(BACKLOG R08e-3 · 4). 고칠 길(종 · 값 · 금지 종류)은 그 판의 답을 보고 R08g가 물을 수 있다.
- 판 R8의 R08d-5(무장 해제의 짧은 틈)는 덧계획 R08g로 갔다(5051).

## 5. 다음 작업 제안

- **R08f**(본 조건 갈음 — 차례 · 끌어내기 8판 9파일, `bet_head` + `bet_head_pre_hand` · `draper_gown` · `easter_feud` · `dyers_2` · `after_hatter` · `dance_booth` · `dance_shove` · `masterpiece_1`). 번호 자리: 결정 5061~5199, 테스트 T526~T529, `ROW_COUNT` 88에서 시작. 같은 번호 R08이라 `/clear` 없이 이을 수 있으나 컨텍스트가 길면 끊는다.
- 그 뒤 R08g(무장 해제의 짧은 틈 — 판정 · 조건) → R07(점검).
- 스토리 갈래는 R08e가 공용에 든 뒤 알림 줄(HANDOFF)의 파일을 보면 된다.

라운드 2, 최종 판정 둘 다 APPROVE.
