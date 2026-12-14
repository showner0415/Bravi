# 계획 110 — 2막 3장 「건너편과 한편」 (2026-12-14)

계획 `docs/plans/110-chapter8-league.md` v1.1(검토 2회 — 1회차 design APPROVE · tech REVISE(T1), 2회차 tech APPROVE · design 이전 승인 유지). 가지 `story-110`(`story-109` fa7d1ad에서 냄), 작업 폴더 `C:\godot\bravi-096e2`. 결정 2904~2911(다음 빈 결정 2912), 테스트 T465(다음 빈 테스트 T466).

## 1. 한 일

- **C1 f77fc0b — 8장 데이터 · 소식 · 표 · 골든**: 새 파일 일곱 — `data/story/chapter_08.tres`(id `league` · `act = 2` · 문 20 · 12 · 136 · 22 · 172 · `requires_knots ["letter"]` · `min_knots 1` · 갈래 `bent` → `base` · 증인 줄 둘), 열쇠 `data/tales/league_serafina.tres` · `data/commissions/story/league_serafina.tres`(건너편 의뢰소 세라피나 · 칼 든 팔 유효타만 × 자노비 · 광장), 곁 `data/tales/league_leandro.tres` · `data/commissions/story/league_leandro.tres`(젊은 백작 레안드로 · 첫 피 × 람베르토 · 안뜰 · `sets_flags ["lamberto_met"]`), 소식 `data/story/news/league_talk.tres` · `yard_gate.tres`. `data/day_schedule.tres`(장 · 이야기 둘 · 소식 둘 · `load_steps` 274 → 279 · 1행 띄어쓰기 고침), `data/commissions/variants/bet_witness.tres`(`requires_flags ["lamberto_met"]`). 테스트 표: `tests/story_tables.gd`(`NEW_FACES`의 `opponent_17` — first_tale `league_leandro` · gate `lamberto_met` · 2907) · `story_save.gd` · `story_tests.gd`(장 여덟 · `REAL_GATES` · `REAL_REQUIRES` · `KNOT_TARGET` · `REAL_ORDER`) · `long_frame_tests.gd`(T418 "이야기 2막 3장" · T419) · `story_screen_tests.gd`(T441) · `counter_art_tests.gd`(`PORTRAITS`) · `stage_tests.gd` · `second_opponent_tests.gd` · `audio_tests.gd`(T6173 `grave`) · `score_script_tests.gd`(T490 네 줄 · `ROW_COUNT` 186 → 190) · 의뢰 트리 179 → 181(`provoke_tests` · `sequence_tests` · `timed_tests`). 걷기 골든 넷을 다시 씀.
- **C2 818ebe6 — 봇 띠**: `tests/verify.ps1`에 봇 단계 셋 `league8` · `league8keep` · `league8side`(네 곳 + 거름).
- **C4 1ea172a — UI 장 셋**: `tests/ui_shots.gd` · `tests/run_ui_shots.ps1`(`counter-ch8-key` · `closing-ch8-open` · `closing-ch8-kept`, `$count` 172 → 175).
- **C3 0bbf04f — T465**: `tests/chapter_tests.gd`(8장 데이터 ①~⑦ — 장 · 이야기 칸 · 의뢰 둘 · 사연 · 소식 둘 · 조합 · `bet_witness`의 문). 자세 칸은 열쇠 7 · 3, 곁 7 · 3.
- **C5 — 문서**: `docs/DECISIONS.md`(2904~2911 + 실행 줄) · `docs/rules/commissions.md`(장의 손님 — 7장 뒤 소식 · 8장 구절) · `docs/story/characters.md`(세라피나 · 레안드로 · 자노비 · 람베르토 · 이레네 · 프루덴차 · 디아만테 · 굴리엘모) · `characters-audit.md` · `docs/BACKLOG.md`(105-2 닫음, 101-3 · 100-1 머리 고침, 110-1 · 110-3 · 110-4) · `docs/plans/097-act2-roadmap.md`(110 줄) · `docs/HANDOFF_BOARDS.md`(판 S-L-5 덧물음 (자) (차)) · `docs/PROGRESS.md` · 이 보고서 · `CLAUDE.md` 9장 한 구절 · `docs/HANDOFF.md`.
- `scripts/` 0줄 · `data/opponents/` 0줄 · 날 파일 0줄 · `tests/impact.psd1` 0줄 · 이벤트 골든 0줄(68줄 그대로).

## 2. 확인한 것 · 확인 못 한 것

**확인한 것**

- C1 · C2 · C4를 함께 `check.ps1 -Long` OK(k1-900eca9): fast 371 ALL PASS, smoke · counter · storygold 셋 · storylong OK, 상대 57 · 패턴 154, UI 185장 — 새 장 셋, 기존 장은 `closing-ch7-kept` 한 장만 다름(8장이 들어 선 다음 장 진행 줄 — 받음, BACKLOG 105-2 닫힘). C3 `check.ps1` OK(k1-4ddc6ca).
- 골든 날 견줌(`golden_day_diff -MinDay 114 -SkipFrame`): `RESULT: OK` — `story_walk_100` · `tale_walk_100` · `tale_walk_100_nostory` 다름 0(first − · keys 0), `story_walk_500`은 first 135 · last 500 · keys 369 · other 0(135 = 8장이 열리는 폐점).
- 걷기(`-Long`의 storylong 로그):

| 손 | 8장 첫날 | 열린 길 | 곁 `league_leandro` 첫날 |
|---|---|---|---|
| always | 136(kept) | 문 | 138 |
| declinekey | 136(declined, 끝 141) | 문 | 138 |
| half | 139 | 문 | 141 |
| halfb | 142 | 문 | 144 |
| fail · failhurt | 172 | 늦어도 | 174 |

  늘 해냄 · 반반 손은 늦어도로 열리지 않았다(위험 R1 없음). 곁은 모두 8장 첫날 + 2. 람베르토의 첫 얼굴 날은 늘 해냄 138일차 — 109의 가정(136 안팎)과 맞아 단의 날 164 · 192 · 220 · 248은 그대로다(2907).
- 봇 띠(40판씩) — 띠 통과, 사다리 0걸음 · 값 고침 0:

| 단계 | 단 | 평균 초 | 시간 초과 | 평균 점수 | 100점 판 | 팔 유효타 판당 | 받아치기 판당 |
|---|---|---|---|---|---|---|---|
| `league8` | 4 | 72.3 | 0 | 100.0 | 40 | 1.00 | — |
| `league8` | 5 | 73.9 | 0 | 100.0 | 40 | 1.00 | — |
| `league8keep` | 4 | 135.0 | 19 | 52.5 | 21 | — | — |
| `league8keep` | 5 | 136.4 | 20 | 50.0 | 20 | — | — |
| `league8side` | 1 | 48.7 | 0 | 100 | 40 | — | 2.00 |
| `league8side` | 2 | 50.2 | 0 | 100 | 40 | — | 2.15 |

  `league8`은 띠 ①②③ 통과. `league8keep`(쥐고만 버티는 손)은 띠가 아니라 보고만 — 같은 단의 `league8`보다 길고(버티기의 벌) 절반이 시간 초과다(BACKLOG 110-1 · 판 S-L-5 (차)). `league8side`의 빠짐 판당 2.10 · 2.88, 가림 판당 1.95 · 1.33(닿은 몫 1.00) — 띠 통과라 BACKLOG 110-2는 만들지 않았다.
- T465(8장 데이터 ①~⑦) 통과. `INFO T424`: serafina 14/4 · leandro 8/4 · zanobi 4/4 · prudenza 6/4 · irene 4/4 모자람 0, lamberto 2/4 · diamante 2/4(모자람 2씩 — 막 점검 전, 꼬리 · 115 · 118이 채움). `INFO T404` 둘인 열쇠 15(바탕과 같음). `INFO T441` 증인 줄 장마다 0/7/0/0/6/2/2/2.
- UI 눈 판정(새 sonnet, 새 장 셋): (가) `counter-ch8-key` — 꼬리표 "이야기 2막 3장", 사연 둘째 문단(`bent`)이 잘리지 않음 (나) `closing-ch8-open` — 머리 "2막 3장 「건너편과 한편」" (다) `closing-ch8-kept` — 끝 글 + 증인 줄 둘(디아만테 · 프루덴차). 모두 통과 · 깨짐 없음.
- 계획 끝의 `check.ps1 -Full -Long`: 아래 "끝 확인" 줄.

**확인 못 한 것**

- 손맛: 첫 피 × 람베르토 · 칼 든 팔 유효타만 × 자노비 4단(판 S-L-5 덧물음 (자) (차) — 113).
- 6장 · 8장 열쇠가 같은 꼴(유효타만)로 느껴지는가(사용자 결정 ①).
- 사람이 물러선 람베르토를 따라붙는가(사연의 "물러서면 따라붙게"로 족한가).
- fail · failhurt 손이 8장을 문(164)이 아니라 늦어도(172)로 연 까닭은 재지 않았다(BACKLOG 110-4 — 113 점검).

**끝 확인**: 문서 뒤 `check.ps1 -Turn story110 -Full -Long -Budget 450` → 첫 부름 FAIL(T423 — 람베르토 노트의 "나오는 판" 줄에 경로 아닌 백틱 `lamberto_met`. 글로 풀어 고침) → 다시 `CHECK: OK`(k1-465e6ee — fast 437 · stats 9 ALL PASS · smoke · counter · storygold 셋 · storylong · opponent 57 · pattern 154 · UI 185, 6분 11초). 이 트리가 111의 믿는 바탕이다.

## 3. 계획과 다르게 한 것

- **fail · failhurt의 8장 첫날이 172**(계획의 기대는 164 — 문). 문이 아니라 `latest_day`로 열렸다. 통과 기준 "172 이하"에는 들어 멈추지 않았다. 곁도 174일차(계획의 어림 166)라 못 해내는 손은 람베르토를 2단으로 처음 만난다. BACKLOG 110-4.
- `CROSSOVER`는 0줄 — 같은 이름의 기존 장 이야기 `ledger_serafina` · `amends_leandro`도 이름 줄이 없고 T238이 통과한다.
- `tests/impact.psd1` 0줄 — 8장 파일 · 새 장 셋은 기존 글롭 · 접두가 이미 고른다.
- 커밋의 차례가 C1 · C2 · C4 · C3이다 — 구현자를 나란히 돌려 C4가 C3보다 먼저 들었다. C1 · C2 · C4의 확인은 check 한 번으로 함께 돌렸다(커밋은 따로).
- T490 네 줄의 자리는 v1의 170행 뒤가 아니라 176행(`customs_dice` 루프) 뒤다(검토 T1 — v1.1에서 고침).
- 인물 노트: 자리 표의 110 줄이 적어 둔 **굴리엘모 S2(8장 증인 줄)는 서지 않았다** — 8장 증인 줄 둘은 디아만테 · 프루덴차가 맡았다(2905). 노트의 표시를 〔노트만 → 115〕로 옮겼다(115 planner가 받을지 고른다).

## 4. 사용자가 결정해야 할 것(모두 막지 않음 — 기본값으로 갔다)

- ① **8장 열쇠의 조건 = 칼 든 팔 유효타만 × 자노비(로드맵 그대로)**(2904 · BACKLOG 101-3): 6장 열쇠가 몸통 유효타만이라 2막 열쇠가 6 · 8장에서 같은 꼴이 된다. 8장의 첫 피는 곁이 맡게 해 장 안에서 꼴을 갈랐다. 다른 길: 열쇠를 첫 피 × 15로 바꾸고 곁을 다른 꼴로 — 의뢰 한 파일의 조건 · 사연의 "칼 든 팔" 두 문장 · 정산 한마디 넷 · 해낸 끝 글의 첫 문장 · T490 두 줄 · T465 ③ ④ · 봇 단계 `league8*`의 `-Finisher`가 바뀐다. 손맛은 판 S-L-5 (차).
- ② **곁의 조건 = 첫 피 × 람베르토**(2906 — 로드맵 80행 "몸통 스침도"와 다름): 스침도는 가린 줄의 빈틈마다 "흘려보내라"를 강요하고, 몸통 유효타만은 가운데 줄이 자주 가리며 6장 열쇠와 같은 꼴이다. 다른 길로 가면 의뢰 한 파일의 조건 · 사연 둘째 문단 · T490 두 줄 · T465 ③ · 봇 단계 `league8side`가 바뀐다. 손맛은 판 S-L-5 (자).
- ③ **곁의 무대 = 있는 그림 `court`(이름 "안뜰")를 "옛 결투장 터"로 부름**(2906): 새 무대 그림은 2막 범위 밖(2768). 7장이 같은 그림을 "법정 안뜰"로 불렀다.
- ④ **`bet_witness`의 문 = `lamberto_met`(이 계획), 꼬리 자리는 113**(2907): 문만 지금 달았다. 꼬리 자리는 T409 ④와 람베르토의 끝 단 248일차가 걸려 113(`tail_c2*` — BACKLOG 102-1과 같은 줄)으로.
- ⑤ **검토의 T1을 메인이 직접 고쳤다**(결정 7110의 길 — 차단 하나 · 통과 조건이 구체적): 새 planner 없이 계획 파일의 그 절을 고쳐 v1.1, 2회차 tech 재검토는 그대로 받았다.
- ⑥ **못 해내는 손의 8장 첫날이 172(늦어도)**: 기대 164와 다르지만 통과 기준 안이라 그대로 갔다. 문 값(098의 사용자 답)은 고치지 않았다. 113 점검이 까닭을 보고, 고칠 것이 있으면 그때 묻는다(BACKLOG 110-4).
- 손맛 물음은 판 S-L-5(113이 지음)의 덧물음 (자) (차).

## 5. 다음 작업 제안

- 111(연계 ㉢ 인쇄소의 낱장 · ㉣ 마른 장날, 125~175일차) — 8장 창(136~172)과 겹치는 판의 날을 8장이 든 걷기로 다시 본다.
- 곁 세션: 109b(람베르토의 그림) 시작 가능 — 그가 실제 일정에 처음 서는 날은 늘 해냄 138일차.

## 규칙 갈래에 알릴 파일

- **골든**: `tests/golden/story_walk_100.txt`(frame 칸) · `story_walk_500.txt`(135일차부터), UI 장(`closing-ch7-kept`의 진행 줄 · 새 셋 `counter-ch8-key` · `closing-ch8-open` · `closing-ch8-kept`, `run_ui_shots.ps1`의 `$count` 175 — check 묶음 185).
- **표**: `tests/score_script_tests.gd`(T490 네 줄 · `ROW_COUNT` 190 — 합칠 때 수를 더한다), `tests/story_tables.gd`(`NEW_FACES`의 `opponent_17` — `CROSSOVER`는 0줄), `tests/audio_tests.gd`(T6173 `grave` 하나 더), 의뢰 트리 181(`provoke_tests.gd` · `sequence_tests.gd` · `timed_tests.gd`), `tests/story_tests.gd`(T407 · `REAL_GATES` · `REAL_REQUIRES` · `KNOT_TARGET` · `REAL_ORDER` · 장 목록), `tests/story_save.gd`, `tests/long_frame_tests.gd`(T418 · T419), `tests/story_screen_tests.gd`(T441), `tests/second_opponent_tests.gd`(T78), `tests/stage_tests.gd` · `counter_art_tests.gd`(표 끝), `tests/chapter_tests.gd`(T465), `tests/verify.ps1`(봇 단계 셋 — 네 곳 + 거름), `tests/ui_shots.gd`(8장 열 · `_ch8_scheds`).
- **데이터**: `data/day_schedule.tres`(장 · 이야기 · 소식 · 1행 `load_steps=279 format=3` — 손으로 합침), `data/commissions/variants/bet_witness.tres`(`requires_flags` 한 칸).
- **조합**: (칼 든 팔 유효타만, 칼 든 팔, 15) · (첫 피, −, 17)이 이제 하나씩 — 같은 조합의 판을 더하면 T404. 덧조건 "버릇을 부름 금지"는 람베르토의 판에 어울리지 않는다(109 — 반격 자체를 막는다).

## 넘기는 것

- **111**(연계 ㉢ ㉣, 125~175일차): 8장 창(136~172)과 겹치는 판의 날 · `walkgap` · `walkqueue`를 8장이 든 걷기로 다시 본다. 8장은 연계 ㉠ 하나만 요구한다(㉢ ㉣은 9 · 10장 몫 — 로드맵 278행).
- **112**(2막 늦은 단 ㄱ — 6~8장 뒤): 자노비는 8장 열쇠에서 4 · 5단으로 섰다(2904 — `league8` 72.3 · 73.9초).
- **113**(2막 중간 점검 · 판 S-L-5): 판의 저장 날 — 8장 곁 날 아침(늘 해냄 137일차의 폐점을 치르는 저장 → 138일차 아침, 2812의 꼴로 `ACT_TWO_HANDS`에 8장 줄), 덧물음 (자) (차). `bet_witness`(문 `lamberto_met` — 2907) · `dance_dawn` · `draper_proxy`의 꼬리 자리(BACKLOG 102-1). 못 해내는 손이 8장을 늦어도 172로 여는 까닭(BACKLOG 110-4 — `walkvia` · `walkshort`). 버티는 손의 시간 초과 절반(110-1).
- **115**(9장 — 람베르토 의뢰인): 놀라움 "마지막 줄만 빼고 청함"의 복선이 8장 곁 사연에 섰다("그다음은 늙은이가 잊었소"). 노트 S1(처음 한 번 문을 닫음)은 115의 글로. 굴리엘모 S2(광장 판의 증인)가 8장에 서지 않아 〔노트만 → 115〕로 넘어왔다. 8장 뒤 소식 · 8장 끝 카드의 진행 줄(BACKLOG 110-3). 로드맵 213행의 곁 수(8장 곁 하나).
- **121**(11장): 자노비가 받은 줄이 다리 → 다리 → 칼 든 팔로 올라왔다(2904) — 무장 해제의 앞자리. 프루덴차 증인 줄은 `letter_kept`로 갈림(8장에서도).
- **곁 세션 109b**: 람베르토의 그림 — 그가 실제 일정에 처음 서는 날은 늘 해냄 138일차. 그 전까지 빌린 몸(브루노).

## 라운드 수 · 최종 판정

- 검토 2회(상한 안). 1회차: design APPROVE · tech REVISE(T1 — T490 네 줄을 `first_ok` 선언 앞에 두면 파스 오류). v1.1: 메인이 통과 조건대로 고침(네 줄을 176행 뒤로, 권고 둘 반영 — 곁 사연 둘째 문단 "물러서면 따라붙게." · C4의 `_ch8_scheds`). 2회차: tech APPROVE · design 이전 승인 유지.
- 최종 판정: **APPROVE**(design · tech). 남은 차단 없음.
