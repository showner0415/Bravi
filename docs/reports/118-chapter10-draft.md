# 계획 118 — 2막 5장 「칙령의 초안」(10장) (2026-12-16)

계획 `docs/plans/118-chapter10-draft.md` v2(검토 라운드 2 — 1회차 design REVISE D1 · tech APPROVE → v2 열쇠를 차례로, 2회차 design APPROVE · tech APPROVE). 가지 `story-118`(작업 폴더 `C:\godot\bravi-096e2`, 바탕 `story-117` 51833e6, 공용에 안 듦 · push 안 함). 계획 v2 95fd04e · C1 2452b32 · C2 6f2bff0 · C3 문서(이번). 결정 3068~3076.

## 1. 한 일

- **C1 2452b32 — 데이터 · 소식 · 표 · T490 · 골든**: 새 파일 아홉 — 장 `data/story/chapter_10.tres`, 이야기 `data/tales/draft_nino.tres` · `draft_oddone.tres`, 의뢰 `data/commissions/story/draft_nino.tres` · `draft_oddone.tres`, 소식 `data/story/news/nino_pen.tres` · `diamante_towns.tres` · `leaflet_posted.tres` · `market_quiet.tres`. `data/day_schedule.tres`(`load_steps` 379 → 386, 1행 빈칸 고침). 열쇠 `draft_nino` = 필경사 니노 × 16 디아만테 5단, 차례 몸통 스침 → 다리 유효타(감점 25 · 50 · 30), 자세 7 · 3, 법정. 곁 `draft_oddone` = 이름 없는 "부두 짐꾼" × 18 빈첸차 4단, 받아 주기 여섯(먼저 댄 칼 35), 자세 7 · 3, 뒷골목, 그림 없음. 문 20 · 12 · 192 · 22 · 232, `requires_knots ["letter", "inn", "leaflet"]` · `min_knots 3`, 갈래 `settled` · `base`, 증인 줄 둘(넬라 `story.end.purse.kept` · 모데스토 `leaflet_kept`).
- **C2 6f2bff0 — 봇 띠 · T472 · UI 장**: `tests/chapter_tests.gd` T472, `tests/verify.ps1` 봇 단계 넷(`draft10` · `draft10wrong` · `draft10side` · `draft10rash`), `tests/ui_shots.gd` · `run_ui_shots.ps1`(UI 장 셋 — `counter-ch10-key` · `closing-ch10-open` · `closing-ch10-kept`).
- **C3 — 문서**: `docs/DECISIONS.md`(3068~3076 + 커밋 줄 + 실행 줄) · `docs/rules/commissions.md`(33 · 35 · 112행) · `docs/story/characters.md`(니노 · 디아만테 · 빈첸차 · 이레네 · 넬라 · 모데스토 · 콘체타 열네 곳) · `docs/story/characters-audit.md`(일곱 줄 + 배정 118 끝) · `docs/BACKLOG.md`(111-3 · 115-3 닫음, 112-1 · 117-1 한 구절, 118-1 · 118-2 · 118-5) · `docs/plans/097-act2-roadmap.md` 118 줄 · `docs/HANDOFF_BOARDS.md`(판 S-L-6 덧물음 (ㄱ) (ㄴ) (ㄷ)) · `docs/PROGRESS.md` · 이 보고서. (`CLAUDE.md` · `docs/HANDOFF.md` · `HANDOFF_HISTORY.md`는 메인이 고친다.)

합친 수: 테스트 496 → 497(T472) · 테스트 파일 106 · `ROW_COUNT` 363 → 368 · 의뢰 트리 231 → 233 · 상대 18 · UI 199 → 202(`$count` 189 → 192) · `load_steps` 386 · 장 9 → 10 · `PAIRED` 21줄 그대로 · `R08F_SWAPPED` 16 → 17 · `UNNAMED` 0 → 1 · 나머지(`ONE_OFFS` 43 · `GATED_ONE_OFFS` 11 · `ACT_END_TALES` 5줄 · `R08E_FILES` 21 · `R09I_RECIPES` 5 · `PATH_LEN` 16)는 그대로. 다음 빈 결정 3077, 다음 빈 테스트 T473. `scripts/` · `data/opponents/` · `data/days/` 0줄.

변경 파일 목록(`git diff --stat 51833e6 HEAD`, C3 앞 — 31개 · 1658줄 더함 · 944줄 지움):

- 데이터: `data/commissions/story/draft_nino.tres` · `draft_oddone.tres` · `data/day_schedule.tres` · `data/story/chapter_10.tres` · `data/story/news/diamante_towns.tres` · `leaflet_posted.tres` · `market_quiet.tres` · `nino_pen.tres` · `data/tales/draft_nino.tres` · `draft_oddone.tres`
- 계획: `docs/plans/118-chapter10-draft.md`
- 테스트: `tests/audio_tests.gd` · `chapter_tests.gd` · `counter_art_tests.gd` · `long_frame_tests.gd` · `provoke_tests.gd` · `run_ui_shots.ps1` · `score_script_tests.gd` · `second_opponent_tests.gd` · `sequence_tests.gd` · `stage_tests.gd` · `story_save.gd` · `story_screen_tests.gd` · `story_tables.gd` · `story_tests.gd` · `swap_tests.gd` · `timed_tests.gd` · `ui_shots.gd` · `verify.ps1`
- 골든: `tests/golden/story_walk_100.txt`(frame 칸) · `tests/golden/story_walk_500.txt`(191일차부터)
- 문서(C3): 위 한 일의 C3 목록

## 2. 확인한 것 · 확인 못 한 것

**확인한 것**

- C1 `check.ps1 -Long` OK `k1-4b2e02b`(tests ALL PASS · 걷기 골든 넷 OK · storylong OK). C2 `check.ps1` OK `k1-8a6228e`(tests ALL PASS · UI 202 · smoke · counter · opponent · pattern OK).
- `-Full -Long`: `CHECK: OK` `k1-f19c019`(tests A~D · S1 · S2 ALL PASS, smoke · counter · 걷기 골든 넷 · storylong · opponent · pattern OK, UI 202)
- **걷기(W)**: 10장 첫날 — 늘 해냄 192 kept `gates` · 반반 192 failed `gates` · 반반b 192 kept `gates` · 열쇠 거절 192(declined, 닫힌 날 197) `gates` · 못 해냄 232 `latest` · 다친 손 232 `latest`. 곁 첫날 194(늘 해냄). `walkratio2` 181-210: 늘 해냄 · 반반 · 반반b · 못 해냄 11/90(12%) · 다친 손 11/60 · 열쇠 거절 10/90, `walkgap2` 5. 192일차 목록 `draft_nino/16/5 | first_blood/01/9 | bet_hand/14/6`, 194일차 `draper_gown/12/6 | draft_oddone/18/4 | first_blood_usurer_s2/03/8` — 꼬리에 같은 상대 없음(BACKLOG 118-4는 만들지 않음).
- **걷기 골든**: `story_walk_500`만 191일차~500일차가 바뀜(172일차 앞 다름 0, frame 칸 밖 other 0), `story_walk_100` · `tale_walk_100` · `tale_walk_100_nostory`는 같음.
- **봇 60판(사다리 안 밟음 — BACKLOG 118-3은 만들지 않음)**:
  - `draft10`(아는 손) 평균 49.6초 · 시간 초과 0 · 100점 60/60 · 평균 100.0
  - `draft10wrong`(다리 먼저) 50.0초 · **0점 60/60 · 평균 0.0** — 몸통 단계를 한 번도 안 거쳐 차례가 안 참. 아는 손보다 100 낮음, 띠 (가') 그대로
  - `draft10side`(참는 손) 62.4초 · 100점 58 · 0점 2(패배 2) · 평균 96.7 · 받아냄 채운 판 60
  - `draft10rash` 51.7초 · 100점 15 · 부분 39 · 0점 6 · 평균 60.8 · 먼저 댄 칼 판당 1.12 — `side`보다 낮아 먼저 댄 칼의 벌이 섬
  - 알림거리: 아는 손이 100점 60/60이라 열쇠가 쉬울 수 있다 — 판 S-L-6 덧물음에 한 구절(BACKLOG 118-5).
- **UI 눈 판정(새 장 셋)**: 셋 다 통과 — `counter-ch10-key` 꼬리표 "필경사 니노 · 이야기 2막 5장" · 사연 문단 둘이 말풍선 안, `closing-ch10-open` 머리 "이야기 — 2막 5장 「칙령의 초안」", `closing-ch10-kept` 끝 글과 증인 줄 둘(넬라 · 모데스토)이 겹치지 않음(오른쪽 칸 아래가 많이 빔)

**확인 못 한 것**

- 손맛(판 S-L-6 덧물음 (ㄱ) (ㄴ) (ㄷ) — 사용자).
- 곁 의뢰인 "부두 짐꾼"의 색 도형 화면의 어울림(그림은 118b).

## 3. 설계 문서와 다르게 구현한 부분과 이유

1. **곁 의뢰인은 이름 없는 직함 "부두 짐꾼"**(계획의 "오도네"가 아님). 까닭: T422가 이름 있는 의뢰인에게 인물 표 · 노트를 요구하는데 한 판뿐인 사람에게 궤적을 지우지 않으려고 `tests/story_tables.gd`의 `UNNAMED`에 `"부두 짐꾼"`을 넣었다(이 표의 첫 쓰임). 사연 첫 문장은 "부두에서 짐 지는 사람이오." 파일 이름은 `draft_oddone` 그대로. 인물 노트에 오도네 절은 만들지 않았다. BACKLOG 118-1은 "부두 짐꾼의 그림".
2. `nino.png`를 「옛 결투사 니노」 · 「필경사 니노」 두 이름이 써서 T167이 떨어져 `tests/counter_art_tests.gd`의 `RENAMED`에 `nino.png` 한 줄(아델레와 같은 꼴).
3. T514 ③(`tests/sequence_tests.gd`)의 한 문단 읽기는 모든 판이 아니라 **파일 이름이 `draft_nino.tres`일 때만**(tech 검토 2회차 비차단 제안을 받음).
4. `CROSSOVER` 줄은 더하지 않았다(T238이 요구하지 않음). `tests/impact.psd1` 0줄. `scripts/` · `data/opponents/` · `data/days/` 0줄.
5. `verify.ps1`의 출력 거름이 계획보다 조금 넓다(`draft10` · `draft10side`는 `^(stat|score|hold|habit),`, `draft10wrong` · `draft10rash`는 `^(stat|score|hold),`) — 줄이 더 보일 뿐.
6. 일정 1행이 `load_steps=379format=3`(빈칸 빠짐)이던 것을 `load_steps=386 format=3`으로 고쳤다.

## 4. 사용자가 결정해야 할 것(꼭 필요한 것은 없음 — 알림 다섯)

1. **10장 열쇠가 차례**(새 종류 몫 12/38 = 32%, 3071): 곁은 덤 · 시간 창 · 덧조건 0. 119가 2할 안팎으로 낮춘다.
2. **곁 의뢰인은 이름 없는 "부두 짐꾼"이고 그림이 없어 색 도형으로 선다**(118b — BACKLOG 118-1).
3. **니노는 4장을 거절한 손에게도 10장 열쇠로 선다**: 1막의 "거절하면 다시 오지 않는다"는 제 손의 판(4장)의 일이었고 10장은 필경사로서 초안 때문에 온다. 사연은 4장의 끝을 말하지 않는다.
4. **디아만테의 놀라움이 두 끝에서 같다**(판값을 돌려주고 진 쪽 줄에 제 이름): 갈림은 판관의 끝 줄(지우지 않음 / 점 하나)뿐 — 판 S-L-6 덧물음 (ㄴ).
5. **아는 손 100점 60/60**: 열쇠가 쉬울 수 있다(BACKLOG 118-5, 판 S-L-6 덧물음 (ㄱ)).

## 5. 다음 작업 제안

**다음은 119**(연계 ㉦ ㉧ + 한 번뿐인 판, 185~235일차 — 창 181-210의 남은 몫 7). planner부터, 검토는 둘 다. 계획 번호가 바뀌는 자리라 커밋 뒤 `/clear` 뒤 "메인 계획 계속".

## 규칙 갈래에 알릴 파일

규칙 갈래(작업 폴더 `bravi-r02b`)가 이 가지를 받을 때(또는 이 가지가 공용을 받을 때) 부딪칠 곳이다.

- **골든**: `tests/golden/story_walk_500.txt`(191일차부터) · `story_walk_100.txt`(frame 칸 — 장 상태 열이 열 칸 · 곁 이야기 목록에 `draft_oddone`), UI 장(`closing-ch9-kept`의 진행 줄 · 새 셋 `counter-ch10-key` · `closing-ch10-open` · `closing-ch10-kept`, `tests/ui_shots.gd`의 10장 열, `run_ui_shots.ps1`의 `$count` 192).
- **표**: `tests/score_script_tests.gd`(T490 다섯 줄 · `ROW_COUNT` 368 — 합칠 때 수를 더한다), `tests/swap_tests.gd`(`PLANNED_SWAPS` · `R08F_SWAPPED`에 `draft_nino` — 17판), `tests/sequence_tests.gd`(T514 ③ — `draft_nino.tres`만 사연 한 문단에서 봄, 3076 · 위험 R11), 의뢰 트리의 수 233(`provoke_tests.gd` · `sequence_tests.gd` · `timed_tests.gd`), `tests/audio_tests.gd`(T6173 `grave` 하나 더), `tests/counter_art_tests.gd`(`RENAMED`에 `nino.png`), `tests/story_tables.gd`(`UNNAMED`에 "부두 짐꾼"), 상대별 의뢰 목록, `tests/stage_tests.gd`, `tests/story_tests.gd` · `story_save.gd` · `long_frame_tests.gd` · `story_screen_tests.gd`(장 목록), `tests/chapter_tests.gd`(T472), `tests/verify.ps1`(봇 단계 넷 — 네 곳 + 거름).
- **데이터**: `data/day_schedule.tres`(장 · 이야기 · 소식 · 1행 — 손으로 합침).
- **조합 · 종류**: (차례 첫 단계 몸통, −, 16) · (받아 주기, 18)이 이제 하나씩 — 차례 판 가운데 처음으로 첫 단계가 몸통이고, 갈래 있는 장 열쇠로 선 첫 차례 판이다. 덤 주문 · 시간 창 · 덧조건은 0(3071) — 규칙 갈래의 덤 · 시간 창 띠와 부딪히지 않는다. 두 사연은 T572(5297) · T514 ③을 이 가지에서 지난다. 규칙 갈래가 T514 ③의 같은 줄을 고쳤으면 합칠 때 손으로 맞춘다.

## 넘기는 것

- **119**(연계 ㉦ ㉧ + 한 번뿐인 판, 185~235일차): 창 181-210의 남은 몫 7(BACKLOG 117-1 — 118 뒤 늘 해냄 11/90), 192 · 194일차는 10장 열쇠 · 곁(니노 · 디아만테 · 부두 짐꾼 · 빈첸차)이 쓴다 — 머리 날과 사람을 피한다. 새 종류의 몫(3071 — 118 뒤 12/38 = 32%, 2954 ②의 2할 안팎으로 낮춤). 디아만테는 173 · 183 · 192일차에 섰다 — 119의 × 16 판은 몸통 · 칼 든 손 · 다리 끝내기를 되도록 피한다. 9장 뒤 소식이 172 · 174 · 178 · 180(늘 해냄)에 선다 — 소식은 판을 밀지 않는다. 로렌초 8단 까닭 한 문장(112-1).
- **120**(2막 늦은 단 ㄴ): 16 디아만테는 192일차 끝 단(5단)으로 10장 열쇠에 섰다 — 늦은 단을 두면 그 뒤. 18 빈첸차는 194일차 4단으로 곁에 섰다(5단 206).
- **121**(11장): 10장 끝 뒤 소식 · 10장 끝 카드의 진행 줄(BACKLOG 118-2), ㉣ `marketday`를 11장 매듭에(2773). 디아만테가 판값을 돌려준 일이 3막 S3(판값을 낸 쪽 없이 처음 선다)의 앞자리다.
- **곁 세션**: **118b** — 부두 짐꾼의 의뢰인 그림(생성 1장 — BACKLOG 118-1). 그가 처음 서는 날은 늘 해냄 194일차.
- **123**(판 S-L-6): HANDOFF_BOARDS의 덧물음 (ㄱ) (ㄴ) (ㄷ), BACKLOG 118-5.

검토 라운드 2 · 최종 판정 design APPROVE · tech APPROVE.
