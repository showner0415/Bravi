# 계획 119 — 연계 ㉦ 마지막 칼집 · ㉧ 과부의 첫 피 (2026-12-16)

계획 `docs/plans/119-last-sheath-and-widow.md` v2(검토 라운드 2 — 1회차 design REVISE D1 · tech APPROVE → v2에서 208을 무장 해제 × 18로, 2회차 design APPROVE · tech APPROVE). 가지 `story-119`(작업 폴더 `C:\godot\bravi-096e2`, 바탕 `story-118` db0d299, 공용에 안 듦 · push 안 함). 계획 v2 11881ea · C1 43e84ec · C2 17ad3e3 · C3 문서(이번). 결정 3077~3095(3077~3089 계획 · 3090~3095 실행에서 바뀐 것).

## 1. 한 일

- **C1 43e84ec — 데이터 · 표 · T473 · T490**: 새 파일 서른 — 의뢰 열(`data/commissions/chains/lastsheath_1` · `_2` · `_3` · `widow_1` · `_2` · `_3` · `_4`, `data/commissions/variants/concetta_stall` · `adele_record` · `tomaso_yardgate`), 이야기 열(`data/tales/`의 같은 이름), 날 파일 열(`data/days/day_185` · `190` · `197` · `198` · `201` · `206` · `208` · `210` · `211` · `227`). `data/day_schedule.tres`(`load_steps` 386 → 406). 표와 테스트 열일곱 파일(`tests/` — 아래 목록).
- **C2 17ad3e3 — 봇 · 골든 · 걷기**: 봇 넷(60판), 무장 해제 판 둘을 한 번 → 세 번으로(데이터 · 사연 · `partial_scores` · T490 줄), 골든 `tests/golden/story_walk_500.txt` 다시 씀, `check -Long`의 W 읽기.
- **C3 — 문서**: `docs/DECISIONS.md`(3077~3095 + 커밋 줄 + 실행 줄) · `docs/rules/commissions.md`(계획 119 줄) · `docs/story/characters.md`(도메니코 · 리차르다 칸 일곱씩 〔판〕 · 마르치아 · 루치아 · 타데오 S2 〔판〕 · 나오는 판 여덟 줄) · `docs/story/characters-audit.md`(75 · 76 · 116행) · `docs/style/act2-faces.md`(도메니코 · 리차르다 꾸러미 — 판과 날 · 차림의 단서 · 쓰는 파일) · `docs/BACKLOG.md`(117-1 닫음 · 119-1~119-7) · `docs/plans/097-act2-roadmap.md` 119 줄 · `docs/PROGRESS.md` · `docs/HANDOFF.md` · `docs/HANDOFF_HISTORY.md` · `CLAUDE.md` 9장 ① 한 구절 · 이 보고서.

**선 판 열**(날 · 꼬리 · 의뢰인 × 상대 단 · 조건):

| 날 | 꼬리 | 판 | 의뢰인 × 상대 | 조건 |
|---|---|---|---|---|
| 185 | d3 | `chains/widow_1` | 리차르다 × 12 페루초 6단 | 무장 해제 세 번(문 `story.act.2`) |
| 190 | d1 | `chains/lastsheath_1` | 도메니코 × 08 코르넬리아 끝 단 | 다리 스침도 |
| 197 | d1 | `variants/concetta_stall` | 콘체타 × 02 브루노 | 몸통 스침도(한 번뿐) |
| 198 | d2 | `chains/widow_2` | 리차르다 × 11 로산나 | 대련 세 번 |
| 201 | d5 | `chains/lastsheath_2` | 도메니코 × 13 마르치아 6단 | 받아 주기 여덟 |
| 206 | d3 | `chains/widow_3` | 루치아 × 16 디아만테 5단 | 칼 든 팔 스침도 |
| 208 | d5 | `chains/lastsheath_3` | 도메니코 × 18 빈첸차 5단 | 무장 해제 세 번(끝 판 — `knot.lastsheath` · `lastsheath_kept`) |
| 210 | d7 | `variants/adele_record` | 아델레 × 17 람베르토 3단 | 대련 세 번(한 번뿐) |
| 211 | d1 | `chains/widow_4` | 리차르다 × 15 자노비 5단 | 첫 피 + 멀리로 물러섬 금지 25(끝 판 — `knot.widow` · `widow_kept`, 새 종류 하나) |
| 227 | d3 | `variants/tomaso_yardgate` | 토마소 × 17 람베르토 4단 | 다리 스침도(한 번뿐) |

**수(전 → 후)**

| 것 | 전 | 후 |
|---|---|---|
| 테스트 | 497 | 498(T473 — 211~240일 창의 날 목록, `tests/week2_frame_tests.gd`) |
| `ROW_COUNT`(T490) | 368 | 388 |
| 의뢰 트리 | 233 | 243 |
| `ONE_OFFS` · `GATED_ONE_OFFS` | 43 · 11 | 46 · 11 |
| `T530_FILES` · `R08E_FILES` | 15 · 21 | 17 · 22 |
| `PAIRED` | 21줄 | 23줄(`[matteo_signature_declined, widow_1]` · `[carnival_1, widow_2]`) |
| `CROSSOVER` | — | +4(lastsheath_2 → 13 · widow_1 → 12 · widow_2 → 11 · widow_4 → 15) |
| `NO_PORTRAIT` · `PORTRAITS` | 24 | 31(리차르다 3 · 도메니코 3 · 콘체타 1) · +3 |
| `load_steps` | 386 | 406 |
| 상대 · UI · `HEAD_CHECK_END` | 18 · 202 · 210 | 그대로 |

다음 빈 결정 3096, 다음 빈 테스트 T474. `scripts/` · `data/opponents/` 0줄(`git diff --stat db0d299..HEAD -- tests data scripts`에 두 자리의 줄이 없다).

변경 파일 목록(`git diff --stat db0d299 HEAD`, C3 앞 — 50개 · 1596줄 더함 · 361줄 지움):

- 데이터: `data/commissions/chains/lastsheath_1.tres` · `lastsheath_2.tres` · `lastsheath_3.tres` · `widow_1.tres` · `widow_2.tres` · `widow_3.tres` · `widow_4.tres` · `data/commissions/variants/adele_record.tres` · `concetta_stall.tres` · `tomaso_yardgate.tres` · `data/day_schedule.tres` · `data/days/day_185.tres` · `day_190.tres` · `day_197.tres` · `day_198.tres` · `day_201.tres` · `day_206.tres` · `day_208.tres` · `day_210.tres` · `day_211.tres` · `day_227.tres` · `data/tales/`의 열(`adele_record` · `concetta_stall` · `lastsheath_1` · `_2` · `_3` · `tomaso_yardgate` · `widow_1` · `_2` · `_3` · `_4`)
- 계획: `docs/plans/119-last-sheath-and-widow.md`
- 테스트: `tests/chain_tests.gd` · `counter_art_tests.gd` · `disarm_tests.gd` · `eighth_opponent_tests.gd` · `fourth_opponent_tests.gd` · `impact.psd1` · `overlay_tests.gd` · `provoke_tests.gd` · `score_script_tests.gd` · `second_opponent_tests.gd` · `sequence_tests.gd` · `stage_tests.gd` · `story_tables.gd` · `story_tests.gd` · `third_opponent_tests.gd` · `timed_tests.gd` · `week2_frame_tests.gd`
- 골든: `tests/golden/story_walk_500.txt`(185일차부터 329줄, 앞 다름 0)
- 문서(C3): 위 한 일의 C3 목록

## 2. 확인한 것 · 확인 못 한 것

**확인한 것**

- C1 `check.ps1` OK(tests ALL PASS · UI 97 same). C2 `check.ps1 -Long` OK `k1-c4360d6`.
- `-Full -Long`: `OK k1-9b8debd`
- **걷기(W, `check -Long` `k1-c4360d6`)**:

| 줄 | 118 뒤 | 119 뒤 |
|---|---|---|
| `walkratio2` 181-210 늘 해냄 · 반반 · 반반b · 못 해냄 | 11/90 | **19/90(21%)** — 이 창은 닫힘 |
| `walkratio2` 181-210 열쇠 거절 | 10/90 | 18/90 |
| `walkratio2` 181-210 다친 손 | 11/60 | 19/60 |
| `walkratio2` 211-240 늘 해냄 · 반반 · 반반b · 열쇠 거절 | 0/90 | **2/90** — 119c · 121 · 122가 채움 |
| `walkratio2` 211-240 못 해냄 · 다친 손 | — | 4/90 · 4/60 |
| `walkgap2` 181-210 늘 해냄 · 반반 · 반반b · 열쇠 거절 | 5 | 3(못 해냄 · 다친 손 4) |
| `walkgap2` 211-240 늘 해냄 | — | 15 |
| 매듭 `walkknot,always` | — | `lastsheath` 208(19) · `widow` 211(20) |
| 10장 첫날 · 결과(손 여섯) | 192 kept · failed · kept · declined 197, 232 · 232 | 모두 같음 |

- **걷기 골든**: `story_walk_500`만 185일차부터 329줄이 바뀜(앞 다름 0).
- **봇 60판**(사다리 · 대체는 봇에서 안 밟음 — 무장 해제의 수만 바꿈):

| 판 | 손 | 평균 | 100점 | 그 밖 |
|---|---|---|---|---|
| `widow_1`(무장 해제 세 번 × 12 6단) | 읽는 손 `-Counter disarm` | 29.3초 | 51/60 | 부분 8 · 진 판 9 · 평균 충족도 89.7 |
| `widow_1` | 서툰 손 `disarm_naive`(보고만) | — | 3/60 | 평균 72.8 |
| `lastsheath_3`(무장 해제 세 번 × 18 5단) | 읽는 손 | 24.1초 | 50/60 | 부분 9 · 진 판 10 · 평균 87.7 · 시간 넘김 0 |
| `lastsheath_2`(받아 주기 여덟 × 13 6단) | 참는 손 | 91.3초 | 57/60 | 시간 넘김 3 · 받아냄 채운 판 60/60 |
| `lastsheath_2` | 안 참는 손(보고만) | 79.6초 | 31/60 | 부분 27 · 평균 77.4 |
| `widow_4`(첫 피 + 물러섬 금지 × 15 5단) | 아는 손 | 75.6초 | 60/60 | 감점이 든 판 0(봇은 덧조건을 모름) |

  무장 해제의 수를 고른 재기(읽는 손 평균): 한 번 12.6초 · 10.0초, 두 번 21.6초 · 16.9초, 세 번 29.3초 · 24.1초(`widow_1` · `lastsheath_3`). 계획의 띠(평균 ≤ 120초 · 시간 넘김 ≤ 6 · 100점 ≥ 36) 안.

**확인 못 한 것**

- 손맛(판 S-L-6 덧물음 넷 — 4번).
- 그림 없는 의뢰인 셋(도메니코 · 리차르다 · 콘체타)이 색 도형으로 서는 화면의 어울림(119b · 111b).
- 새 UI 장은 없다(카운터 · 폐점의 새 꼴 0) — 눈 판정 0.

## 3. 설계 문서와 다르게 구현한 부분과 이유

1. **`lastsheath_1`은 첫 피가 아니라 다리 스침도 × 08**(3084의 대체, 결정 3090): 첫 피 × 08 열쇠가 `count_toll` · `customs_dice`로 이미 둘이었다. 그래서 이 창의 첫 피(덧조건 없음)는 0, 부위 스침도는 넷(다리 190 · 몸통 197 · 칼 든 팔 206 · 다리 227).
2. **`widow_2`의 상대는 05 아고스티노가 아니라 11 로산나**(3084의 대체, 결정 3091): 대련 × 05가 이미 둘이었다. 귀띔은 11의 원문 꼴. `PAIRED` `[carnival_1, widow_2]`.
3. **`adele_record`의 상대는 04 세라피나가 아니라 17 람베르토**(메인이 대신 고름, 결정 3092): 대련 × 04는 3장 열쇠 `ledger_serafina`와 조합이 같아 T257 ⑤에 걸린다(장 열쇠는 `PAIRED`로 못 넘김). 03 로렌초는 210일(d7) 앞 셋에 03이 이미 있어 T471 ③. 14 · 10은 대련이 장 열쇠, 06은 205일 머리. 세라피나는 사연의 한 구절("건너편 세라피나 가게는 그런 판을 이젠 안 받는대요")로 남겼다. 결과로 람베르토가 210 · 227에 두 번 선다(17일 사이) — "열 판의 상대가 모두 다름"(3082)이 깨졌다.
4. **끝 판 둘(`lastsheath_3` · `widow_4`)의 보수 60 → 55**(결정 3093): T145 — 법정 대리 판 60보다 낮아야 하고, 다른 연계 끝 판(`ferry_4` 등)과 같은 값. 팁 30 그대로.
5. **무장 해제 한 번 → 세 번**(`widow_1` · `lastsheath_3`, 메인이 대신 고름, 결정 3094): 읽는 손 60판 평균이 한 번 12.6초 · 10.0초, 두 번 21.6초 · 16.9초로 원칙 1(한 판 30~180초)의 바닥 아래였다. 세 번(트리의 다른 무장 해제 판과 같은 값, `partial_scores` 0 · 20 · 40)의 값은 2번의 봇 표. 검토자가 승인한 "한 번"의 색다름은 사라졌다.
6. **`-Early 0.2` 줄은 버림**(결정 3095): `-Guard parry`와 함께면 봇에 닿지 않아 값이 읽는 손 줄과 줄마다 같았다. 빈첸차의 시간 넘김(BACKLOG 114-3)은 이 판에서 0/60.
7. 그 밖의 작은 것: `lastsheath_2` 사연 "물음 여덟을" → "여덟 번을"(T572의 수 낱말), `widow_4` 못 해냄 한마디 "부탁대로는 못 됐어요"(계획 300행의 조건부 규칙), `adele_record`의 `PAIRED` 줄 없음(대련 × 17은 0) · `CROSSOVER` 줄 없음.

## 4. 사용자가 결정해야 할 것(꼭 필요한 것은 없음 — 알림 아홉)

1. **창 211-240의 20%는 119c · 121 · 122가 함께 닫는다**(지금 2/90 — BACKLOG 119-1).
2. **자노비가 11장 아흐레 앞 211일에 선다**(`widow_4`).
3. **열흘 규칙 어김 둘**: 자노비 204 → 211(못 해냄 길) · 브루노 189 의뢰인 → 197 상대(BACKLOG 119-2).
4. **㉦ ㉧은 11장 `requires_knots`에 안 넣었다** — 121이 `widow_kept`를 고른다(BACKLOG 119-3).
5. **루치아가 199 · 206에 이레 사이로 의뢰인 두 번**(199는 문을 연 손만).
6. **무장 해제 한 번 → 세 번**(3번의 5 — BACKLOG 119-6).
7. **`adele_record`의 상대가 람베르토로**(세라피나는 구절만) · 람베르토가 210 · 227에 두 번.
8. **이 창의 부위 스침도 넷 · 무장 해제 셋**(185 · 196 · 208).
9. **새 종류는 `widow_4` 하나**(첫 피 + 멀리로 물러섬 금지 — 2막 누적 13/48 = 27%).

**판 S-L-6(123)의 덧물음 넷**(HANDOFF_BOARDS가 아니라 여기에 적어 123이 모은다): ① 리차르다의 끝 판(제 손으로 청한 첫 피)이 놀라움으로 읽히나 ② 도메니코의 빈 칼집이 「칼집의 끈」과 맞물려 읽히나 ③ 받아 주기 여덟 × 마르치아의 길이 ④ 자노비가 11장 앞에 한 번 더 서는 것이 11장의 첫 만남을 무디게 하나.

## 5. 다음 작업 제안

**다음은 119c**(planner부터 — 211~225일에 한 번뿐인 판 7~8, 틀은 결정 3089). 같은 번호의 덧계획이라 그대로 잇되, 컨텍스트가 길면 끊는다.

## 규칙 갈래에 알릴 파일

규칙 갈래(작업 폴더 `bravi-r02b`)가 이 가지를 받을 때(또는 이 가지가 공용을 받을 때) 부딪칠 곳이다.

- **골든**: `tests/golden/story_walk_500.txt`(185일차부터 329줄). UI 장은 0(202 그대로).
- **표**: `tests/score_script_tests.gd`(T490 스무 줄 · `ROW_COUNT` 388 — 합칠 때 수를 더한다), `tests/overlay_tests.gd`(`R08E_FILES` 22 — `widow_4` 첫 피 + 금지 kind 1), `tests/disarm_tests.gd`(`T530_FILES` 17 — `widow_1.tres` · `lastsheath_3.tres`), 의뢰 트리의 수 243(`provoke_tests.gd` · `sequence_tests.gd` · `timed_tests.gd`), `tests/story_tables.gd`(`PAIRED` 23줄 · `CROSSOVER` +4 · `CHARACTER_KINDS`의 `domenico` · `ricciarda` `main`), `tests/chain_tests.gd`(`CHAIN_DAYS` · `CHAIN_KEPT` · `ACT2_CHAINS` · `ONE_OFFS` 46), `tests/counter_art_tests.gd`(`NO_PORTRAIT` 31 · `PORTRAITS` +3), 상대별 의뢰 목록(`second` · `third` · `fourth` · `eighth_opponent_tests.gd`), `tests/stage_tests.gd`, `tests/story_tests.gd`(`kept_marks` 두 줄), `tests/week2_frame_tests.gd`(T473), `tests/impact.psd1`(날 글롭 한 줄).
- **데이터**: `data/day_schedule.tres`(날 · 이야기 열씩, `load_steps` 406 — 손으로 합침). `scripts/` · `data/opponents/` 0줄.
- **조합 · 종류**: 둘이 된 열쇠가 둘 는다 — 무장 해제 × 12(`matteo_signature_*` + `widow_1`) · 대련 × 11(`carnival_1` + `widow_2`), 셋째 판은 못 선다(T404). 새 열쇠 하나씩: 다리 스침도 × 08 · 몸통 스침도 × 02 · 받아 주기 × 13(덧조건 없음) · 칼 든 팔 스침도 × 16 · 무장 해제 × 18 · 대련 × 17 · 첫 피 + 금지 kind 1 × 15 · 다리 스침도 × 17. 덤 주문 · 시간 창은 0 — 규칙 갈래의 덤 · 시간 창 띠와 부딪히지 않는다. 사연 열은 T572(5297)를 이 가지에서 지난다.

## 넘기는 것

- **119c**(211~225의 한 번뿐인 판 7~8 — 결정 3089): `walkratio2,always,211-240`을 2/90에서 10/90 이상으로, 남은 몫(18/90까지)을 여유 +1까지 적어 121 · 122에 넘긴다. 쓴 날 185 · 190 · 197 · 198 · 201 · 206 · 208 · 210 · 211 · 227. 람베르토는 210 · 227, 자노비는 211에 섰다. 2막 대련 자세 4 이상의 시범 하나(BACKLOG 119-5).
- **120**(2막 늦은 단 ㄴ): 12 페루초 6단(185) · 13 마르치아 6단(201) · 16 디아만테 5단(206) · 18 빈첸차 5단(208) · 15 자노비 5단(211) · 17 람베르토 3단(210) · 4단(227)이 이 계획의 화면 단이다 — 늦은 단을 두면 그 뒤. 세라피나가 상대로 서는 2막 판은 아직 없다(BACKLOG 119-7).
- **121**(11장): `widow_kept` · ㉧ 매듭 `knot.widow`를 증인 줄 · `requires_knots`에 쓸지 고른다(BACKLOG 119-3). 자노비가 211에 의뢰인이 건 첫 피 판의 상대로 섰다 — 11장의 놀라움은 건드리지 않았다.
- **122**(2막 막간): 창 211-240의 남은 몫, `lastsheath_kept`(도메니코의 빈 칼집).
- **곁 세션**: **119b** — 도메니코 · 리차르다의 의뢰인 그림(꾸러미 `docs/style/act2-faces.md` — 판과 날 · 차림의 단서, BACKLOG 119-4). 콘체타는 111b를 합칠 때.
- **123**(판 S-L-6): 위 4번의 덧물음 넷, BACKLOG 119-2 · 119-6.

검토 라운드 2 · 최종 판정 design APPROVE · tech APPROVE.
