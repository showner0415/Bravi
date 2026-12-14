# 계획 111 — 연계 ㉢ 인쇄소의 낱장 · ㉣ 마른 장날 (2026-12-14)

계획 `docs/plans/111-leaflet-and-marketday.md` v1(검토 1회 — design APPROVE · tech APPROVE, 차단 0). 가지 `story-111`(`story-110` 3c09743에서 냄), 작업 폴더 `C:\godot\bravi-096e2`. 결정 2912~2923, 새 테스트 T466. 커밋 계획 0ea3ad4 · C1 f0ceb72 · C2 d8d09c4 · C3(문서).

## 1. 한 일

- **C1 f0ceb72 — 걷기 창 · 테스트 틀(데이터 전)**: `tests/story_walk.gd`(`ACT2_CHAIN_WINDOWS`에 `125-175`) · `long_frame_tests.gd`(T430 ⑦ 단언) · `week2_frame_tests.gd`(새 T466 · T409 tail_c 136~175) · `chain_tests.gd`(`HEAD_CHECK_END` 175) · `impact.psd1`(글롭 넷).
- **C2 d8d09c4 — 데이터 · 표 · 골든**: 새 파일 스물넷 — `data/commissions/chains/leaflet_1~4` · `marketday_1~4`, `data/tales/` 같은 이름 여덟, `data/days/day_140 · 145 · 150 · 154 · 159 · 163 · 168 · 171`. `data/day_schedule.tres`(날 여덟 자리 · 이야기 여덟 · `load_steps` 279 → 295). 테스트 표: `chain_tests` · `story_tables` · `counter_art_tests` · `score_script_tests`(T490 열여섯 줄 · `ROW_COUNT` 206) · `provoke_` · `sequence_` · `timed_tests`(의뢰 트리 189) · `overlay_tests` · `swap_tests` · `story_tests` · `disarm_tests` · `second_` · `fourth_` · `fifth_` · `eighth_opponent_tests` · `stage_tests` · `stage6_tests`. 골든 `tests/golden/story_walk_500.txt`.
- **C3 — 문서**: `DECISIONS.md`(2912~2923 + 실행 줄) · `rules/commissions.md` · `story/characters.md`(modesto · concetta 〔판〕, sandro · silvio S2, 상대 여덟의 나오는 판) · `characters-audit.md` · `style/act2-faces.md` · 로드맵 097의 111 줄 · `HANDOFF_BOARDS.md`(판 S-L-5 덧물음 (카)(타)(파)) · `BACKLOG.md`(111-2~5 · 098-3 덧) · `PROGRESS.md` · 이 보고서 · `CLAUDE.md` 9장 한 구절.

판 여덟(로드맵의 "알도 · 테레사"는 2780으로 바뀐 이름 모데스토 · 콘체타다):

| 날 | 판 | 의뢰인 × 상대 | 조건 |
|---|---|---|---|
| 140 | `marketday_1` | 콘체타 × 01 바르톨로 | 다리 스침도 |
| 145 | `leaflet_1` | 모데스토 × 13 마르치아 | 칼 든 팔 스침도 |
| 150 | `marketday_2` | 실비오 × 11 로산나 | 칼 든 손 유효타만 |
| 154 | `leaflet_2` | 산드로 × 12 페루초 | 차례(다리 스침 → 몸통 유효타) |
| 159 | `marketday_3` | 콘체타 × 04 세라피나 | 머리 유효타만 |
| 163 | `leaflet_3` | 모데스토 × 05 아고스티노 | 칼 든 손 스침도 |
| 168 | `marketday_4` | 콘체타 × 08 코르넬리아 | 첫 피 + 시간 창(종 70초 전), `knot.marketday` · `marketday_kept` |
| 171 | `leaflet_4` | 모데스토 × 16 디아만테 | 무장 해제, `knot.leaflet` · `leaflet_kept` |

`scripts/` 0줄 · 상대 파일 0줄 · 꼬리 파일 0줄 · 이벤트 골든 0줄.

## 2. 확인한 것 · 확인 못 한 것

**확인한 것**

- C1 `check.ps1 -Long` OK(k1-7b0ee27): tests ALL PASS, 걷기 골든 넷 같음.
- C2 + 문서 트리 `check.ps1 -Long` OK(k1-93a16cb): fast 373 ALL PASS, `storygold` · `storygold100` · `storygold500` · `storylong` OK, UI 82장 통과.
- 골든 날 견줌(`golden_day_diff -MinDay 140 -SkipFrame`): `RESULT: OK` — 100일 골든 셋 다름 0, `story_walk_500`은 first 140 · last 500 · keys 374 · other 0.
- 걷기(W — `storylong` 로그, 바탕 V0과 견줌):

| 줄 | always | declinekey | half | halfb | fail | failhurt |
|---|---|---|---|---|---|---|
| `walkgap2` 125-175(앞 → 뒤) | 37 → **4** | 37 → **4** | 34 → 5 | 31 → 6 | 27 → 6 | 27 → 6 |
| `walkratio2` 125-175 % | 5 → 10 | 4 → 9 | 5 → 10 | 5 → 10 | 6 → 11 | 9 → 17 |
| 매듭 `marketday` · `leaflet` | 168 · 171 | 168 · 171 | 168 · 171 | 168 · 171 | 168 · 171 | 168 · 171 |

  장 첫날 · 곁 첫날 · `walkratio2` 88-135 · `walkqueue` · `bandact` · `bandend`는 손 여섯 모두 바탕과 같다(fail · failhurt의 8장 172 그대로 — 위험 R1 없음). `walkfoeweek2`는 04 세라피나만 1 → 2(기준 6 이하).
- 봇 띠(`marketday_4`, 코르넬리아 7단 · 40판): 평균 67.8초 · 시간 초과 0. 종 55초면 100점 10판(25%), **70초면 26판(65%)** — 띠 40~70% 안.

**확인 못 한 것**

- 계획 끝의 `check.ps1 -Full -Long`은 이 보고서를 쓴 뒤 돌린다 — 결과는 HANDOFF 커밋 글에.
- 손맛(판 S-L-5 덧물음 (카) `leaflet_2`의 장부 차례가 손에 잡히는가 · (타) `marketday_4`의 종 전 첫 피가 급한 맛인가 · (파) 콘체타의 줄기가 읽히는가).
- 나머지 일곱 판의 봇 띠는 재지 않았다(새 상대 · 새 규칙이 없어 T490 대본 채점 줄로 갈음 — 계획대로).
- 모데스토 · 콘체타의 그림(곁 111b) · 목소리(BACKLOG 111-2).

## 3. 설계 문서와 다르게 구현한 부분과 이유

- **`marketday_4`의 종 55 → 70초**: 계획은 `letter_2`의 55초를 옮겨 적었다. design 검토의 권고대로 그날 단의 봇 띠를 재니 지킨 몫이 25%라, 결정 5054의 셈(봇 판 길이를 5초 단위로 올림)으로 고쳤다.
- **T198 ②의 열쇠 고침**(`tests/stage6_tests.gd` `_w2_key` +3줄): 계획의 열쇠 검사는 T404 기준이었는데, T198 ②의 열쇠는 차례의 단계를 읽지 않아 `leaflet_2`와 `draper_gown`(둘 다 차례 × 페루초, 첫 단계는 다리 / 칼 든 팔)을 같은 조합으로 봤다. T404처럼 첫 단계의 부위로 가르게 했다(짝 표에 올리지 않음).
- **163일차를 못 박음**: 계획의 "c2 둘째 자리의 상대가 05면 161로"는 tech 검토가 06임을 확인해 지웠다.
- 계획 목록에 없던 표를 더 고쳤다: `fourth_` · `fifth_` · `eighth_opponent_tests.gd`의 상대별 의뢰 목록, `second_opponent_tests.gd`의 상대 배정 줄, `stage_tests.gd`의 무대 표.
- C1에서 파스 오류 한 번(`long_frame_tests.gd`의 변수 이름 겹침 — 메인이 이름을 바꿈), C3에서 T425 한 번(인물 노트 S2 줄의 짧은 판 이름 백틱 셋 — 경로 꼴로 바꿈).

## 4. 사용자가 결정해야 할 것(모두 막지 않음 — 권고안으로 갔다)

1. 판 여덟 · 한 번뿐인 판 0(연계마다 넷).
2. 둘째 판의 의뢰인을 산드로 · 실비오로 — 실비오 판을 돌려보내면 ㉣이 닫힌다.
3. ㉣ 셋째 판의 상대는 세라피나(8장 직후 남의 시비에 산 칼로 선다).
4. 도시 소식은 두지 않고 115 · 118로 넘김(BACKLOG 111-3).
5. `marketday_4`의 종 70초(위 3번) — 같은 55초를 재지 않고 쓴 `letter_2` · `inn_2`도 재 볼지(BACKLOG 111-4).

## 5. 다음 작업 제안

- **112**(2막 늦은 단 ㄱ — 01 · 02 · 03 · 06 · 07 · 11의 2막 단, 로드맵 097 302행). 가지 `story-111`에서 `story-112`를 낸다.
- 곁 **111b**(모데스토 · 콘체타의 의뢰인 그림 — `NO_PORTRAIT`의 의뢰 여섯, `docs/style/act2-faces.md`)는 시작할 수 있다.

## 규칙 갈래에 알릴 파일

새 `data/commissions/chains/leaflet_*` · `marketday_*` · `data/tales/` 같은 이름 · `data/days/day_140 · 145 · 150 · 154 · 159 · 163 · 168 · 171`, `data/day_schedule.tres`(날 여덟 자리 · `tales` 끝 여덟 줄 · `load_steps` 295). 조합 (다리 스침도, 01) · (칼 든 팔 스침도, 13) · (칼 든 손 유효타만, 11) · (차례 첫 단계 다리, 12) · (머리 유효타만, 04) · (칼 든 손 스침도, 05) · (첫 피 + 시간 창 종 전, 08) · (무장 해제, 16)을 썼다. 테스트 `stage6_tests.gd`(`_w2_key` — 차례 판은 첫 단계의 부위로 가름. R09f 5176이 고친 같은 함수) · `score_script_tests.gd`(T490 `ROW_COUNT` 206 — 합칠 때 다시 셈) · 의뢰 트리 수 189(`provoke_` · `sequence_` · `timed_tests` — 합칠 때 다시 셈) · `overlay_tests.gd`(`R08E_FILES` 열여섯) · `swap_tests.gd`(`R08F_SWAPPED` · `PLANNED_SWAPS`) · `chain_tests.gd` · `story_tables.gd` · `story_tests.gd` · `counter_art_tests.gd` · `stage_tests.gd` · `disarm_tests.gd` · `second_` · `fourth_` · `fifth_` · `eighth_opponent_tests.gd` · `week2_frame_tests.gd`(T466) · `long_frame_tests.gd` · `story_walk.gd` · `impact.psd1`(`hand-act2-link-window` 글롭), 걷기 골든 `story_walk_500`(140일차~). **`scripts/` 0줄.**

검토 1회, 최종 판정 design APPROVE · tech APPROVE.
