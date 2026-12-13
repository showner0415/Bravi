# 계획 105 — 2막 2장 「법정에 못 가는 사람들」 (2026-12-13)

계획 `docs/plans/105-chapter7-purse.md` v1(검토 1회 — design APPROVE · tech APPROVE). 가지 `story-105`(`story-104` c0bf002에서 냄), 작업 폴더 `C:\godot\bravi-096e2`. 결정 2846~2854(다음 빈 결정 2855), 테스트 T459(다음 빈 테스트 T460).

## 1. 한 일

- **C1 10cbf6c — 7장 데이터 · 소식 · 표 · 골든**: `data/story/chapter_07.tres`(id `purse` · `act = 2` · 문 20 · 12 · 108 · 22 · 142 · 갈래 `watched` → `base` · 증인 줄 둘), 열쇠 `data/tales/purse_nella.tres` · `data/commissions/story/purse_nella.tres`(세탁부 넬라 · 받아 주기 8합 × 디아만테 · 안뜰 · `sets_flags ["diamante_met"]`), 곁 `data/tales/purse_tomaso.tres` · `data/commissions/story/purse_tomaso.tres`(품팔이 토마소 · 대련 × 우고 · 골목), 소식 `data/story/news/circuit_draft.tres` · `gate_escort.tres`, `data/day_schedule.tres`(장 · 이야기 둘 · 소식 둘 · `load_steps` 238). 테스트 표: `tests/story_tables.gd`(`NEW_FACES` · `CROSSOVER`) · `story_save.gd` · `story_tests.gd`(장 일곱 · T407) · `long_frame_tests.gd`(T418 · T419) · `story_screen_tests.gd`(T441) · `counter_art_tests.gd` · `stage_tests.gd` · `second_opponent_tests.gd` · `audio_tests.gd`(T6173) · `score_script_tests.gd`(T490 네 줄 · `ROW_COUNT` 150) · 의뢰 트리 161(`provoke_tests` · `sequence_tests` · `timed_tests`). 골든 `tests/golden/story_walk_100.txt` · `story_walk_500.txt`.
- **C2 ce91362 — 봇 띠**: `tests/verify.ps1`에 봇 단계 셋 `purse7` · `purse7rash` · `purse7tiers`(세 곳 + 거름 + 머리 주석).
- **C3 c567c9c — T459**: `tests/chapter_tests.gd`(7장 데이터 — 장 · 이야기 칸 · 의뢰 둘 · 사연 · 소식 둘). 이벤트 골든 견줌.
- **C4 274332f — UI 장 셋**: `tests/ui_shots.gd` · `tests/run_ui_shots.ps1`(`counter-ch7-key` · `closing-ch7-open` · `closing-ch7-kept`, `$count` 171).
- **C5 — 문서**: `docs/DECISIONS.md`(2846~2854) · `docs/rules/commissions.md`(장의 손님 7장 구절 · 장 데이터 규칙 ③의 예외) · `docs/story/characters.md` · `characters-audit.md` · `docs/BACKLOG.md`(087-1 · 101-1 · 104-6 닫음, 105-2 · 105-3) · `docs/plans/097-act2-roadmap.md`(105 줄) · `docs/HANDOFF_BOARDS.md`(판 S-L-4 덧물음 (차) (카)) · `docs/PROGRESS.md` · 이 보고서 · `CLAUDE.md` 9장 한 구절 · `docs/HANDOFF.md`.
- `scripts/` · 상대 · 날 파일 0줄.

## 2. 확인한 것 · 확인 못 한 것

**확인한 것**

- C1 `check.ps1 -Long` OK(k1-3f7394c): 테스트 넷 조각 ALL PASS, 걷기 골든 넷 · OLD14 같음, `storylong` OK, UI 175장 가운데 `closing-ch6-kept` 한 장만 다름(다음 장 진행 줄 — 받음).
- 골든 날 견줌(`golden_day_diff -MinDay 85 -SkipFrame`): `RESULT: OK` — `tale_walk_100` · `tale_walk_100_nostory` 같음, `story_walk_100`은 frame 칸만, `story_walk_500`은 107일차(7장이 열리는 폐점)부터 397칸.
- 걷기(`-Long`의 `walkchap` · `walkvia` · `walksum`):

| 손 | 7장 첫날 | 열린 길 | 곁 `purse_tomaso` 첫날 |
|---|---|---|---|
| always | 108 | 문 | 110 |
| declinekey | 108 | 문 | 110 |
| half | 117 | 문 | 119 |
| halfb | 120 | 문 | 122 |
| fail · failhurt | 142 | 늦어도 | 144 |

  늘 해냄 · 반반 손은 늦어도로 열리지 않았다(위험 R1 없음). 6장 · 막 1 줄(`ending=` · `ch5=`)은 105 앞과 같다. 늘 해냄 108이라 디아만테 단의 날은 그대로(2852).
- 봇 띠(60판 · `-Opening 3` · `-Nine` · `-Habits`) — 띠 ①~④ 통과, 사다리 0걸음:

| 단계 | 단 | 평균 초 | 시간 초과 | 평균 점수 | 100점 판 | 한 걸음 판당 | 게이지 다 찬 판 |
|---|---|---|---|---|---|---|---|
| `purse7` | 1 | 54.8 | 0 | 100.0 | 60 | 3.82 | 60(평균 18.1초) |
| `purse7rash` | 1 | 41.9 | 0 | 48.8 | 9 | 2.93 | 60(먼저 댄 칼 판당 1.48) |
| `purse7tiers` | 2 | 53.1 | 0 | 100.0 | 60 | 3.68 | 60 |

- 이벤트 골든 `EVENT DIGEST OK 64 skipped 0`.
- C2 · C3 `check.ps1` OK(k1-6ca5eab — 테스트 364 ALL PASS · 걸음 · UI 175), C4 OK(k1-5c70a08 — UI 178: 기존 175 같음 · 새 셋).
- UI 눈 판정(새 sonnet, 창으로 찍은 세 장): (가) `counter-ch7-key` OK — 꼬리표 "세탁부 넬라 · 이야기 2막 2장", 사연 두 문단이 종이 안 (나) `closing-ch7-open` OK — 머리 "이야기 — 2막 2장 「법정에 못 가는 사람들」" (다) `closing-ch7-kept` OK — 끝 글 + 증인 줄 둘(이레네 · 페루초), 겹침 · 잘림 없음. 사소: 줄 끝 한 글자 넘김("두었/다").
- 계획 끝의 `check.ps1 -Full -Long`: 아래 "끝 확인" 줄.

**확인 못 한 것**

- 손맛: 받아 주기 × 디아만테(한 걸음 뒤의 빈 시간) · 대련 × 우고(판 S-L-4 덧물음 (차) (카)). 대련 × 우고는 봇 단계 없이 대본 채점 줄(T490)로만 봤다.
- 창에서의 실제 흐름(7장 카운터 → 결투 → 정산 → 폐점)은 playtester를 부르지 않았다.

**끝 확인**: `check.ps1 -Full -Long` `CHECK: OK`(k1-3df0dd3 — 테스트 fast 431 · stats 9 ALL PASS, smoke · counter · storygold 셋 · storylong OK, 상대 57 · 패턴 139, UI 178 같음). `INFO T424`: nella 8 · tomaso 5 · ferruccio 12 · ugo 7 · irene 4 · diamante 1(모자람 3 — 118 · 꼬리 계획이 채움).

## 3. 계획과 다르게 한 것

- `CROSSOVER`에는 `purse_tomaso`의 우고(14) 한 줄만 — 의뢰인 넬라 · 토마소를 적은 줄은 T238이 "실제로 겹치지 않는다"로 떨어져 뺐다.
- `tests/story_save.gd`의 7장 해낸 수 칸은 12(문 칸) — 앞 세션의 구현이 뜸 22를 적어 둔 것을 고쳤다.
- `tests/impact.psd1` 0줄 — 7장 파일 · 새 장 셋은 기존 글롭 · 접두가 이미 고른다.
- C2와 C3의 확인을 check 한 번으로 함께 돌렸다(커밋은 따로).
- 골든의 첫 다름이 85일차(소식 ①)가 아니라 107일차다 — 소식 날의 줄은 frame 칸에만 섰다(`-SkipFrame`).

## 4. 사용자가 결정해야 할 것(모두 막지 않음 — 기본값으로 갔다)

- ① **이네스를 7장 곁에서 뺐다**(2848): S2는 102의 꼬리 사본 `throw_match_s2`가 이미 세웠다. 장 곁을 하나 더 두려면 덧계획 105c(BACKLOG 105-3).
- ② **토마소 곁의 상대 = 우고**(2848): 116(우고 S2)이 "상단 호위로 선 우고"를 이어받는다. 다른 상대가 낫다면 의뢰 한 파일 · T490 · T459 ③의 작은 고침.
- ③ **"법정" 무대 = 있는 그림 `court`**(2846): 글은 "법정 안뜰". 새 무대 그림은 2막 범위 밖(2768).
- 손맛 물음은 판 S-L-4(108이 지음)의 덧물음 (차) (카).

## 5. 다음 작업 제안

- 106(연계 ㉠ ㉡, 88~135일차) — 7장 창(108~142)과 겹치는 판의 날을 7장이 든 걷기로 다시 본다.
- 곁 세션: 104b(디아만테의 그림) · 101b · 100b 시작 가능.

## 규칙 갈래에 알릴 파일

- **골든**: `tests/golden/story_walk_100.txt`(frame 칸) · `story_walk_500.txt`(107일차부터), UI 장(`closing-ch6-kept`의 진행 줄 · 새 셋, `run_ui_shots.ps1`의 `$count` 171 — check 묶음 178).
- **표**: `tests/score_script_tests.gd`(T490 네 줄 · `ROW_COUNT` 150 — 합칠 때 수를 더한다), `tests/story_tables.gd`(`NEW_FACES`의 `opponent_16` · `CROSSOVER`의 `purse_tomaso`), `tests/audio_tests.gd`(T6173 `grave` 하나 더), 의뢰 트리 161(`provoke_tests.gd` · `sequence_tests.gd` · `timed_tests.gd`), `tests/story_tests.gd`(T407 · 장 목록), `tests/second_opponent_tests.gd`(T78 명단), `tests/counter_art_tests.gd` · `stage_tests.gd`(표 끝), `tests/chapter_tests.gd`(T459), `tests/verify.ps1`(봇 단계 셋 — 세 곳 + 거름).
- **데이터**: `data/day_schedule.tres`(장 · 이야기 · 소식 — 손으로 합침).
- **조합**: (받아 주기, −, 16) · (대련, −, 14)가 이제 하나씩 — 같은 조합의 판을 더하면 T404. 덧조건 "버릇을 부름 금지"는 디아만테의 판에 어울리지 않는다(받아 주기에서 연속 막힘은 늘 찬다).

## 넘기는 것

- **106**: 7장 창과 겹치는 판의 날 · `walkgap` · `walkqueue`를 다시 본다. 로드맵 213행의 곁 수가 하나 줄었다(2848).
- **108**(가게 · 판 S-L-4): 판의 저장 날 — 7장 열쇠 날 아침(107일차 폐점을 치르는 저장), 덧물음 (차) (카).
- **110**(8장): 7장 뒤 소식 · 7장 끝 카드의 진행 줄(BACKLOG 105-2).
- **116**(우고 S2): 7장 곁의 "상단 호위로 선 우고"를 이어받는다.
- **118**(10장 × 디아만테): (받아 주기, −, 16)이 하나 — 다시 받아 주기를 고르면 짝 표(`PAIRED`). 놀라움의 복선은 7장 끝 글 둘의 "누가 냈는지까지".
- **119**(타데오 S2): BACKLOG 087-1의 타데오 몫(`physician_queue`).
