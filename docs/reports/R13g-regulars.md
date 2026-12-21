# 보고서 R13g — 단골의 기억 (2026-12-21 · 22)

계획 `docs/plans/R13g-regulars.md` v2 · 가지 `R13g-regulars` · 결정 5450~5467 · T588 · T598 · T599 · T600 · 커밋 계획 f58c32f → C1 a7d1241 → C2 · C3 9211231

## 1. 한 일

- **틀(C1 a7d1241, 데이터 0줄)**: `Commission.perfect_flags` — 충족도 100(뜻 `intent`이 있는 판은 뜻까지 해냈을 때)에서만 남는 플래그. `DayState.finish_duel`의 해냄 블록 안, 상수 `PERFECT_SCORE`. `TaleLine._makes_flag`는 세 길, T425 `_entry_of`도 읽는다. 칸이 비면 정산의 결과 사전 · 플래그가 글자까지 같다. 새 `tests/regulars_tests.gd` T600.
- **이네스 사다리 1~3(C2)**: 1 `throw_match`(맡으면 다시 안 섬) → 2가 `ines_topple`(대련 · 넘어뜨리기 3 · 자세 2 · 1, 7~9일차 · 완벽 갈래 `ines_topple_proud`) / 2나 `ines_fair`(무장 해제 2, 4~7일차) → 3 `sister_hat` · 사본 `sister_hat_topple` · `sister_hat_fair`. 2가 · 2나는 날마다의 닻 바로 뒤. 순간 줄 둘(T593 `REAL_TABLE` 아홉), T404 PAIRED 두 줄.
- **에밀리오 · 클라라(C3)**: `first_blood` · `feather_cut`에 맡음 / 해냄 플래그, 못 해낸 손에게만 `first_blood_again` · `feather_cut_again`이 한 번. 1~30일 목록 날 파일 27개(`day_02`~`day_30` 가운데 25 + `tail_2` · `tail_6`)에 사본을 S0 바로 뒤로, `day_11` 끝에 `legs_only`(손님 셋).
- **기억 플래그 열넷 · 사본 다섯**(`RECALL_COPIES`), 노트 `docs/story/characters.md`의 ines · bartolo · clara · emilio 절.
- **테스트**: T588(사다리 — 경로 · 닻 · 7일차 자리 · 창마다 앞 셋 · 기억 경로의 불변식 `RECALL_ACCEPTED`) · T598(기억 사본의 규칙) · T599(에밀리오 · 클라라) · T600. `ROW_COUNT` 220 → 224, 봇 걸음 `r13gtopple` · `r13gfair`.
- **걷기 골든 일곱**(`story_walk` 42 · 100 · 500, `tale_walk` 42 · 100과 각 nostory)을 다시 썼다. `event_digest.txt`는 그대로. 바뀐 날 · 판 · 까닭: 1일차에 맡은 판이 2~30일 목록에서 빠지고 뒤 판이 이음 · 못 해낸 손에게 `*_again` 사본이 섬 · 11일차 `legs_only`. 31일 뒤 차이는 D11의 두 까닭(S0이 걸러진 자리를 뒤 판이 이음 / 다시 쓰인 꼬리 날의 사본).
- **바뀐 파일**: 커밋 둘에 `scripts/` 3 · 새 판 `.tres` 일곱(`ines_topple` · `_proud` · `ines_fair` · `sister_hat_topple` · `_fair` · `first_blood_again` · `feather_cut_again`) · 기존 판 다섯 · 날 파일 27 · `tests/` 약 35 · 노트. 문서: DECISIONS 5450~5467 · `docs/rules/commissions.md`("단골의 기억" 절 · 필드 줄) · PROGRESS · BACKLOG R13g-1~6 · 판 R17-12 · HANDOFF.

## 2. 확인한 것 / 못 한 것

- C1 뒤 check OK `k1-4d0ed97` · `-Long` OK `k1-742c6bd`(골든 · UI same).
- C2 · C3 뒤 `check -Long` OK `k1-2b5c1e7` — tests 전부 PASS(A 102 · B 84 · C 134 · D 103), 스모크 · storygold 42 · 100 · 500 · storylong OK, UI 177 same.
- `-Full`: `-Full` OK `k1-2b5c1e7`(R13h의 믿는 바탕)
- 봇 60판(아는 손, 그 창의 마지막 날 단):

| 판 | 단 | 100점 | 기타 | 평균 |
|---|---|---|---|---|
| `ines_topple` | 6단(9일차) | 60 | 무너뜨림 판당 3.00 | 46.9초 |
| `ines_fair` | 5단(7일차) | 56 | 부분 4 · 패배 4 · 시간 초과 0 | 17.8초(해낸 판 17.0초) |

  `ines_fair`는 D9의 문(평균 30~150초)의 아래쪽을 벗어난다 — 무장 해제 판의 선례(결정 2081, 37일차 `father4`도 26.2초 · 보고서 076)대로 받아들인다(5467).
- 글자 수: 사연 `ines_topple` 165(83 / 82) · `_proud` 173 · `ines_fair` 186(74 / 112) · `sister_hat_topple` 200 · `_fair` 212 · `first_blood_again` 180 · `feather_cut_again` 229. 한마디 최대 47자 · 흥정 최대 39자.
- 골든에서 본 것: 늘 해내는 손(always)은 9일차에 `ines_topple_proud`, 20일차에 `sister_hat_topple`을 만난다. 기록 손 calm은 2 · 3일차에 `*_again`, 4일차에 `ines_fair`.
- **못 한 것**: UI 찍기 177장이 모두 same이라 새 판의 카운터 화면(말풍선에 사연이 다 들어가는지)은 창에서 못 봤다(글자 수 테스트로만 — BACKLOG R13g-5). 창 손맛은 판 R17-12.

## 3. 계획과 다르게 된 것

1. C2a → C2b → C3을 따로 커밋하라 했으나 **한 커밋으로 합쳤다** — C3이 같은 걷기 기대값을 한 번 더 바꾸므로 기대값 · 골든을 한 번에 맞췄다.
2. `ines_fair` 봇 평균 17.8초를 선례로 받아들임(5467).
3. T262 ⑧("무장 해제는 4 · 5장 열쇠로만")에 `ines_fair` 예외 한 줄 — 계획이 못 본 지킴(5466).
4. 계획 표 밖에서 깨진 장치 · 기대를 고쳤다: T57 · 스모크 · T236 · T233 · T409 · T78 · T514(의뢰 트리 126 → 133, `provoke_tests` · `timed_tests`의 같은 수도) · T154 ③ · T190 · T191 · T193 · T195. `for_flags`가 요구 플래그 있는 판이 든 날에 새 `DayData`를 지어 객체 비교가 깨지던 것은 줄 비교로.
5. T599는 날 집합을 글자로 박지 않고 데이터에서 셈.
6. 구현자가 날 파일 27개를 Edit 대신 스크립트로 고쳤다(diff로 확인함).
7. 22 · 27 · 29일차 · `tail_6`의 차례를 바꿔 불변식을 풀려 했다가 T409 ⑤(날 파일 = 머리 + 꼬리)에 걸려 되돌렸다 — `RECALL_ACCEPTED`로 받아들이고 R13i로(5464).
8. 구현 중 결정 5463(6일차에 다친 손의 넬라가 8일차로) · 5465(`MIX_PINS` 1-7 `twin_b` 2 · 1-30 `repeat_max` 12 — D10의 "+3까지"를 넘어 메인이 고름).
9. UI 찍기 177장이 same이라 새 판의 카운터 화면은 못 봤다.

## 4. 사용자가 결정해야 할 것

1. 2가의 자세를 **2 · 1로 시작**했다(보신 표는 3 · 1) — 3 · 1이 좋으면 값 하나.
2. 6일차에 다친 손의 넬라가 7일차가 아니라 8일차로(5463) — 받아들였다. 되돌릴지.
3. 늘 해내는 손에게 `first_blood_usurer`가 1~30일에 열두 번(전 최대 8) · 22 · 29일차 앞 셋에 같은 상대 둘 — R13i 전까지 이 상태다. R13i를 당길지.
4. 판 R17의 새 물음 **R17-12**(이네스 사다리 · "지난번…" 사본이 손에 어땠나).
5. 돌려보낸 손에게 `throw_match`가 여러 번 서는 것은 그대로(R13i가 "둘까지"로).

## 5. 다음 작업 제안

- **R13h**(문밖 줄 미리 보기 — 카운터에 기다리는 손님의 얼굴 · 이름 · 일의 낌새 한 줄): planner부터 · 검토 둘 다, 가지를 `R13g-regulars` 끝에서, 결정 5468~. 기억 사본의 `door_hint`를 둘지는 R13h가 고른다(S0과 같은 값이면 T598의 판 값 목록에 더한다).
- R13i(1~30일 다시 깔기)는 BACKLOG R13g-1~3과 계획 "다음 덧계획에 넘기는 것"을 받는다.
- **합칠 때**: 스토리 가지(`story-120`)가 날 파일 · `tests/` 표를 고쳤다 — 줄 단위로 합치고, `ROW_COUNT` · `PAIRED` · `REAL_TABLE` · `RECALL_COPIES`는 두 쪽을 더해 다시 센다. 합친 뒤 걷기 골든 `-Write` · `run_event_digest.ps1 -Write`를 한 번, `MIX_PINS`는 그 나무 값으로 다시.

검토 2회 · 1회차 design REVISE(D1 2나 사연에 짧은 틈 감점 · 조준 자리 / D2 새 판 둘의 반쯤 · 못 함 한마디) · tech REVISE(T1 목록을 박은 테스트 / T2 7일차 자리 / T3 꼬리 날은 31일 뒤에도 쓰임 / T4 1일차 셋을 맡은 손의 손님 수) → 새 planner v2 → 2회차 design APPROVE · tech APPROVE.
