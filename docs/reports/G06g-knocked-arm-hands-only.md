# 계획 G06g 보고 — 쳐내진 팔의 주먹만 (2026-12-24)

계획 `docs/plans/G06g-knocked-arm-hands-only.md` v1.1(검토 2회 — 1회 REVISE, 2회 design APPROVE · tech APPROVE). 가지 `art-G06e`, 작업 폴더 `C:\godot\bravi-arttools`, push 안 함. 판 G06f-P의 답("고치기 전에서 손가락 개수랑 손 방향만 고치는걸로")을 따른 덧계획이다. **끝 판 G06g를 띄웠다(막지 않음).**

## 1. 한 일

- **되돌림(C1 `4cd4347a`)**: G06e · G06f의 핀 틀과 시범 둘의 새 팔을 G06d(`54994f42`) 꼴로. `lorenzo-arms-knocked.png` 기준 시트도 함께(8471).
- **도구(C1b `ddf59c54`)**: `fistfix.ps1`(주먹 뒤집기 · 맞추기) · `shotdiff.ps1`(주먹 상자 밖 화소 차이) · `fistjudge.ps1` + `fistjudge-M.psd1`, `feel_shots.gd`의 `fist_box`.
- **시범 셋(C2-P)**: 06 베아트리체(뒤집기) · 10 바스티아노 · 18 빈첸차(다시 그림) → 막는 판 G06g-P. 답에 따라 바스티아노는 뒤집은 주먹으로(`ddb98153`).
- **나머지(C2-B)**: 여덟을 주먹만 다시 그려 넣음(02 · 03 · 07 · 11 · 12 · 13 · 14 · 15). 05 아고스티노는 고친 장이 옛 것보다 못해 넣지 않음. MANIFEST 여덟 줄 · T185 해시 셋(`43049b45`).
- **결과**: 열일곱 가운데 열하나를 바꿈. 04 · 16 · 17 · 08 · 01 · 05는 그대로.
- **생성 12장**(`gpt-6.3-astra` · high) — 쓴 9 · 버린 3, 막힌 요청 0.
- **문서(C3)**: DECISIONS 8456~8463 · 8470~8480, GENERATION "계획 G06g", BACKLOG(G06f 줄 정리 · G06g-1~5 · G06g-n), HANDOFF_BOARDS, HANDOFF, HANDOFF_HISTORY, PROGRESS, 이 보고서.

바뀐 파일(`git diff --stat 2982a587 HEAD -- . ':!docs/plans'` — 62개, C3 문서는 빼고 셈):

- `scripts/duel/arm_art.gd` · `opponent_art.gd` · `opponent_view.gd`(G06f 줄을 뺌)
- `data/opponents/{bastiano,beatrice,bruno,ferruccio,guglielmo,lorenzo,marzia,rosanna,ugo,vincenza,zanobi}_art.tres`
- `assets/art/opponents/` — `{bastiano,beatrice,bruno,marzia,rosanna,ugo,zanobi}/arm_knocked_fist.png`(+ `.import`, 새) · `{ferruccio,vincenza}/arm_knocked_fist.png` · `guglielmo/arm_knocked_fist.png`(+ `.import`) · `arm_knocked_sword.png` · `arm_knocked.png`(지움) · `lorenzo/arm_knocked{,_fist,_sword}.png`
- `assets/MANIFEST.md`
- `tests/feel_shots.gd` · `hit_art_tests.gd` · `ninth_opponent_tests.gd`
- `docs/style/tools/fistfix.ps1` · `shotdiff.ps1` · `fistjudge.ps1` · `fistjudge-M.psd1`(새) · `README.md`
- `docs/style/prompts/G06g-*.txt` 열둘(새) · `docs/style/basis/lorenzo-arms-knocked.png`
- `docs/HANDOFF.md` · `HANDOFF_BOARDS.md` · `HANDOFF_HISTORY.md`

## 2. 확인한 것 / 못 한 것

확인한 것:

- **r1(시범 셋)**: `check.ps1` OK k1-cea9a50, 창 없는 찍기 M `FEEL SHOTS OK 79`, 창 찍기 OK 79. r0b ↔ r1 차이는 일곱 장(M18 · M27 · M56 · M61 · M67 · M70 · M79)뿐, 모두 `outside=0`.
- **r2(바스티아노 다시 그린 쪽 · 빈첸차 다시 맞춤)**: `check.ps1` OK k1-043e0ec, OK 79 둘, 같은 일곱 장 · `outside=0`.
- **r3(아홉을 모두 넣은 트리 — 아고스티노의 시도 포함)**: `check.ps1` 7번에 `CHECK: OK` k1-8e2721d, tests A 91 · B 115 · C 123 · D 52 ALL PASS, opponent 57 · pattern 19 · ui OK, T185 PASS. 창 없는 찍기 `FEEL SHOTS OK 79`(오류 0 · 경고 0), 창 찍기 OK 79. r0b 대비 `diff>0` 29장은 모두 열두 상대의 쳐내진 팔 장, 01 · 04 · 08 · 16 · 17은 차이 0, 29장 모두 `outside=0`.
- **눈 판정**(이름 가림, 상대마다 새 sonnet, 3배, 전 → 뒤):

| 상대 | 판정 |
|---|---|
| 02 브루노 | 엄지1+넷(단추가 덧마디) → 엄지1+넷(단추로 읽힘) · 오른손(약) · 쥠 |
| 03 로렌초 | 넷 + 엄지 불분명 → 엄지1+넷 · 오른손 · 쥠 |
| 07 굴리엘모 | 엄지 불분명 → 엄지1+넷 · 오른손 · 쥠 |
| 11 로산나 | 엄지 불분명 → 엄지1+넷 · 오른손 · 쥠(날밑 고리가 엄지 옆에 조금) |
| 12 페루초 | 엄지 없음 → 엄지1+넷 · 오른손 · 쥠 |
| 13 마르치아 | 엄지 없음 → 엄지1+넷 · 모름 · 쥠 |
| 14 우고 | 끊긴 엄지 → 엄지1+넷 · 오른손 · 쥠 |
| 15 자노비 | 엄지 불분명 → 엄지1+넷 · 모름 · 쥠 |

  시범 셋: 빈첸차 엄지1+넷 · 3배 오른손 · 쥠, 바스티아노(다시 그린 것) 엄지1+넷 · 쥠, 베아트리체(뒤집기)는 전과 같음. 주먹 밖 변화(d)는 열둘 모두 "없음".

- **끝 `-Full`**: 2026-12-29에 마침 — 트리 d33efb4 `CHECK: OK` k1-a9b1116(tests A 118 · B 139 · C 157 · D 95 · S1 5 · S2 4 ALL PASS, 걸음 · ui 202 OK)

확인 못 한 것:

- 창에서의 손맛 · 실제 판에서 스치듯 보이는 0.225초의 인상(사용자).
- 손 방향 — 판정자가 못 가린다(8476). 1배는 모두 "모름".

## 3. 계획과 다르게 한 것

1. 기준 시트 `lorenzo-arms-knocked.png`도 되돌림(8471).
2. 메인이 바로 고친 한 줄들(8472 — `feel_shots.gd` 파스 오류 · `$PSScriptRoot` · README).
3. 손 방향(b)을 통과 줄에서 뺌(8476).
4. 바스티아노: 메인이 넣어 둔 다시 그린 주먹 → 사용자 답으로 뒤집은 주먹(8473).
5. 로렌초의 요청에 팔 시트를 붙이지 않음(8477).
6. MANIFEST · T185를 묶어서 한 커밋(8479).
7. 아고스티노는 고칠 목록에 있었으나 넣지 않음(8477).

## 4. 사용자가 결정해야 할 것

판 `%TEMP%\bravi-G06g\board-G06g.html`(막지 않음). 기본은 모두 첫 갈래.

1. **G06g-5 쥠만 걸린 셋(04 · 16 · 17)** — 그대로 / 주먹을 다시 그림 / 칼 자리는 G06h에서.
2. **G06g-6 08 코르넬리아** — 그대로 / 엄지를 그려 넣음.
3. **G06g-7 01 바르톨로** — 그대로 / 다시 그림.
4. **G06g-8 05 아고스티노** — 그대로 / 다시 청함.
5. **G06g-9 소매 층의 단추** — 그대로 / G06h에서 함께 / 따로.
6. **G06g-10 바꾼 열하나 가운데 되돌릴 것** — 없음 / 어느 상대.

## 5. 다음 작업 제안

- 곁 계획 **G06h — 받아넘긴 순간의 움직임**(사용자 2026-12-24 "움직임 계획을 먼저", BACKLOG G06f-4): planner부터.
- 곁가지: BACKLOG G06g-2(아고스티노) · G06g-3(단추) · G06g-4(6배의 흠), G06f-6 ① · ③(눈 판정 재료).
