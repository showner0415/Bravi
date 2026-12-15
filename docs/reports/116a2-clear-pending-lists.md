# 보고서 116a2 — 임시 목록 둘 비우기

- 날짜: 2026-12-15 · 계획 `docs/plans/116a2-clear-pending-lists.md` v1 · 가지 `story-116`(작업 폴더 `C:\godot\bravi-096e2`)
- 검토 1회: design APPROVE · tech APPROVE(비차단 제안 둘 반영 — `legs_only_pre_act2` 귀띔 문장은 되돌림 / `inn_2`는 `STORY_PATH_PENDING`에서 같이 뺌)
- 공용에 넣지 않았고 push하지 않았다.

## 1. 한 일

| 커밋 | 내용 |
|---|---|
| cfcbc82 | 계획 v1 |
| C1 · C2 · C3a 77db69e | 사연의 조건 말을 R11r 꼴로 고침(판 41: 사본 18 + 원본 22 + `inn_2`), 임시 목록 비움 |
| C3b 7322252 | `inn_2` · `hive_verdict`의 종 · 자세 칸, 테스트 표 |
| C4 | 문서(이 보고서 · DECISIONS 3030~3035 · PROGRESS · BACKLOG · HANDOFF_BOARDS · HANDOFF · HANDOFF_HISTORY · CLAUDE.md 9장 ① · 로드맵 097) |

- **글(3030 · 3033)**: 사본은 원본과 같은 문장을 같은 자리에 둔다. 280자에 닿는 `matteo_signature_declined` · `_failed`("그 군모 판 뒤로, " · "길드 장부가 아니라 ")와 `throw_match_s2`("구경꾼 앞이라 ")는 곁가지 구절만 덜었다. 가장 긴 판 `silvio_band` 275 · `matteo_signature_kept` 271 · `throw_match_s2` 270 · `leaflet_3` · `boar_ledger` 269. 판마다의 옛 → 새 구절은 계획 "글 표"를 본다.
- **`inn_2`(3031)**: 종 뒤 60 → 종 전 70 · 감점 50 → 30, 자세 칸 7 · 3 그대로. 사연 둘째 문단 · `success_line` · `partial_line`이 바뀜. R08E kind 1 → 0, T490 두 줄을 `letter_2` 꼴로(줄 수 그대로). 봇 60판(`r116aleninn2`, 13 로산나 6단, `-Early 0.2`): 평균 79.6초(그대로) · q 0.88 · 종 70을 지킨 판 24 / 60(문턱 6) · 100점 22 · 평균 충족도 78.7.
- **`hive_verdict`(3032)**: 종 뒤를 지키고 자세 칸 7 · 3 → 5 · 3. 다시 잰 L 45.5초(03 로렌초 8단, `r116alenhive` 60판 — 앞 65.3), 종 B는 [62, 89]의 가장 작은 5의 배수 **65**(q 1.43 · 종 + L 110.5). 물러날 길(종 전 55)은 안 탔다. 봇: 종을 지킨 판 12 / 60 · 100점 11 · 평균 충족도 58.3(읽는 손은 종을 안 보고 일찍 끝내니 감점이 든 판 48).
- **목록(3034)**: `STORY_PATH_PENDING`은 빈 `{}`(틀은 남김), `PATH_LEN["hive_verdict"]` = [45.5, 8, "r116alenhive"]. `STORY_BRANCH_PENDING`은 45 → **4**(아래 3절).
- `scripts/` 0줄, 새 테스트 0. 수(테스트 495 · `ROW_COUNT` 321 · 의뢰 트리 208 · UI 199 · `PATH_LEN` 14)는 116a와 같다. 다음 빈 결정 3036, 테스트 띠 T471~T489 그대로.

## 2. 확인한 것 · 못 한 것

- 확인: `check.ps1 -Full -Long` OK(k1-2194006 — tests ALL PASS(fast A 108 · B 130 · C 153 · D 95 · stats 9 = 495) · 걷기 골든 `storygold` · `storygold100` · `storygold500` same · `storylong` 3000 OK · 상대 57 · 패턴 167 · UI 199 OK). 걷기 골든 · 이벤트 골든은 다시 쓰지 않았다(그대로 통과).
- 못 한 것: 글이 바뀐 판의 카운터 장 눈 판정은 하지 않았다(UI 장의 바탕 견줌이 n/a — 말풍선 넘침은 T601 · T609 통과로 갈음). 손맛(`inn_2` 종 전 70 · `hive_verdict` 종까지 참기)은 사용자 몫.

## 3. 계획과 다르게 한 것

- **`STORY_BRANCH_PENDING`은 0이 아니라 4(결정 3035)**: 문 사본 넷 `legs_only_pre_act2` · `milliner_hold_pre_act2` · `throw_bet_pre_act2` · `throw_match_pre_act2`는 T426 ⑧ 가(`tests/story_tables.gd`의 `same_as` — 문 자리의 before는 원본과 글자까지 같아야 한다)가 1막 원본 `legs_only` · `milliner_hold` · `throw_bet` · `throw_match_s1_late`에 묶는다. 원본 넷은 공용 `STORY_PENDING`(R11r-1, 규칙 갈래의 몫)에 있어 이 가지가 고치지 않는다. 첫 check에서 T426이 실패해 넷의 글을 되돌리고 목록에 남겼다. 규칙 갈래가 원본을 고치면 합치는 쪽이 사본 넷에 같은 글을 옮기고 목록에서 뺀다.
- 계획의 "작업 1 · 2를 커밋 둘로"는 목록을 한 번에 비우느라 한 커밋 묶음(C1 · C2 · C3a)으로 했다.

## 4. 사용자가 결정할 것

꼭 필요한 것 없음. 알림: 2막 판 둘의 값이 바뀌었다 — `inn_2`는 종 뒤가 종 전으로, `hive_verdict`는 자세 칸 5 · 종 65. 손맛은 판 S-L-6 덧물음(`docs/HANDOFF_BOARDS.md`).

## 5. 다음 작업 제안

116(연계 ㉤ 포도밭의 물길 · ㉥ 나루의 셈) — planner부터, 검토는 둘 다. 로드맵 097 311행.

## 규칙 갈래에 알릴 파일

- `tests/story_words_tests.gd`: `STORY_BRANCH_PENDING` 4(위 문 사본 넷). 원본 넷을 고치면 사본에 같은 글을 옮기고 목록에서 뺀다.
- `tests/difficulty_path_tests.gd`: `PATH_LEN` hive 줄, `STORY_PATH_PENDING` `{}`, `inn_2` 줄 그대로.
- `tests/overlay_tests.gd`: `R08E_FILES` `inn_2` kind 0.
- `tests/score_script_tests.gd`: `inn_2` 두 줄, hive 주석.
- 데이터: 이 가지에만 있는 판 41 + `hive_verdict`.
