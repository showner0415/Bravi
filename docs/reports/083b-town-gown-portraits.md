# 계획 083b 보고서 — 의뢰인 그림 둘: 산드로 · 페루초

- 계획: `docs/plans/083b-town-gown-portraits.md` v1. 검토 1회 — tech APPROVE(비차단 제안: 찍기 주석 셋도 22로 — 받아들임), design 해당 없음(그림 · 데이터 · 테스트 표만). 최종 판정: APPROVE.
- 날짜: 2026-12-07. 가지 `stage6-content`. 결정 2377~2390(덧줄 2378a · 2379a · 2381a · 2382a · 2383a · 2384a · 2387a · 2388a), 새 테스트 ID 없음.
- 커밋: C0 `71bf585`(계획 v1 · HANDOFF 알림) · C1 `d86c323`(견본 스케치 · 명세 · 바이블 · 프롬프트 둘) · `28ad8d2`(산드로 다시 그리기 프롬프트) · C2 `40d4891`(그림 둘 · 의뢰 넷 · 테스트 셋) · C3(문서).

## 1. 한 일

- **의뢰인 그림 둘**(25 → 27): 산드로(`town_gown_1` · `3` · `4`, `assets/art/clients/sandro.png`) · 페루초(`town_gown_2`, `ferruccio.png` — 상대의 조각은 건드리지 않음). `NO_PORTRAIT`를 083b가 다시 비움(그림 빠짐 0).
- 산드로: 칼을 못 차는 도제 우두머리 — 맨머리, 곱자, 작업 웃옷(바랜 세이지 청록 `#769E85`). 표정 조심 · 뚝심 새 줄 둘. 페루초: 082b의 몸(학생 모자 · 걸친 열린 가운과 빈 겉소매 · 황토 윗옷 · 책)을 허리 위 고객으로, 색은 상대 그대로.
- 생성 3장 / 몫 4(산드로 1 + 다시 그리기 1, 페루초 1), 1장 남김. 산드로의 웃옷 색이 생성에서 넬라 쪽으로 밀려 다시 그렸다(2388a).
- 변경한 파일: `assets/art/clients/sandro.png` · `ferruccio.png` + `.import` 둘 · `assets/MANIFEST.md` · 의뢰 넷 `data/commissions/chains/town_gown_1~4.tres`(각 세 줄) · 테스트 `tests/counter_art_tests.gd`(T77 · T167 · `PORTRAITS` · `NO_PORTRAIT`) · `tests/client_shots.gd` · `tests/run_client_shots.ps1`(찍기 22) · `docs/STYLE_BIBLE.md` 4 · 8절 · `docs/style/STYLE_SPEC.md` · `docs/style/GENERATION.md` · `docs/style/basis/`(원본 둘 + README) · `docs/style/prompts/083b-sandro.txt` · `083b-sandro-2.txt` · `083b-ferruccio.txt` · 견본 스케치.
- 문서(C3): DECISIONS(계획 083b 절) · 이 보고서 · `docs/rules/commissions.md` 15행 · `docs/story/characters-audit.md` · 로드맵 074 · 091 · `docs/HANDOFF_BOARDS.md`(판 S-D · S-L-1 볼 거리) · `docs/BACKLOG.md`(083b-1~4) · `docs/PROGRESS.md` · `CLAUDE.md` 9장 · `docs/HANDOFF.md` · `docs/HANDOFF_HISTORY.md`. `scripts/` · 상대 · 판정 · 일정 · 골든 0줄.

## 2. 직접 실행해서 확인한 것 / 확인 못 한 것

| 확인 | 결과 |
|---|---|
| tests | 333/333 ALL PASS(조각 84 · 84 · 82 · 83), T77 · T167 · T176 · T198 PASS |
| 가져오기 | 오류 0, `.import` 둘 uid 있음 · 밉맵 끔 |
| 의뢰인 찍기 | headless OK 22 · 창 OK 22, `counter-sandro` · `counter-ferruccio` 모두 (80,120) 300×450 |
| 스모크 · `storygold` · `storygold100` · `storygold500` | OK · SAME |
| `nostory`(Old14 42일) · 100일 nostory · 이벤트 골든 48 | SAME |
| 판 S0 | 굳은 확인 30/30, 눈 7줄 중 6 PASS → 페루초 가운 스케치만 고쳐 30/30 · 눈 PASS(약하게) |
| 판 S1a · S1a2 · S1b | 산드로 14/16(곱자 긴 팔은 자의 한계 · 웃옷 색은 그림 탓) → 다시 그림 16/16 · 페루초 29/29, 눈 PASS |
| 판 S5(창) | 이름 글 · 말풍선과 안 다툼, 찌꺼기 없음, 스물일곱 줄에서 화풍 · 크기 튀지 않음 |
| UI 150 | SAME 87 · DIFF 63 — 63장 모두 세 상자(그만두기 · 멈춤 화면의 "N일차" 숫자, 설정의 음량 값) 안. 사용자 저장 · 음량이 새는 것이라 083b 탓이 아님(2387a) |

확인 못 한 것:

- `tale_walk_100`의 견줌 — `run_story_walk.ps1 -CheckGolden`이 tale 골든을 견주는 길이 없다(같은 걷기의 storygold100은 SAME). BACKLOG 083b-3.
- 손맛 · 창에서의 실제 흐름 · 표정이 뜻대로 읽히는지(사용자 눈).
- 봇 통계 · 결투 기록 골든은 계획대로 돌리지 않았다(판정 0줄).

## 3. 설계 문서와 다르게 구현한 부분과 이유

- UI 150이 모두 바탕과 같다는 기대(2387)가 63장 DIFF로 어긋났다. 까닭은 UI 찍기가 사용자의 저장 · 음량을 읽어서이고(2387a), 이 계획의 의뢰는 UI 장에 서지 않는다 — 받아들이고 BACKLOG로.
- 산드로 시안 색을 작업 0에서 옮겼다(`#658C7C` → `#779E7D`, 2381a), 다시 그려 `#769E85`로 닫음.
- 페루초 스케치를 판 S0 눈 판정 뒤 한 번 고쳤다(가운이 앞이 열린 조끼로 읽혀서).
- 어깨 폭 문턱은 가운을 세지 않고 황토 윗옷 + 살로 쟀다(2384a).
- 생성 감싸개에 `-First`(직전 그림을 넣는 그림으로)를 덧붙였다(2383a).

## 4. 사용자가 결정해야 할 것

- **꼭 정할 것 없음**(위임 묶음 — 결정 2377~2390은 메인이 대신 고름 · 임시). 메인이 대신 고른 것: 후보 없이 한 장씩(2378 · 2385), 페루초의 색을 지킴 — 토마소 · 아고스티노와 겹침을 실루엣으로(2379), 산드로의 꼴 · 곱자 · 맨머리 · 세이지 청록(2380 · 2381), 표정 조심 · 뚝심(2382).
- **판 S-D**(`%TEMP%\bravi-083b\board-SD.html`, 넣기 전 두 그림): 띄움 · 막지 않음. 반대하면 남은 몫 1장으로 그 사람만 다시(그림 파일 · MANIFEST의 sha256 · 원본 줄만 바꾸는 덧커밋).
- BACKLOG로 넘긴 둘에 대한 물음: 083b-1(UI 찍기가 사용자 저장 · 음량이 새는 것 — 규칙 갈래와 함께 쓰는 도구라 R 계획이나 메인 덧계획으로 고칠지) · 083b-2(`.claude/worktrees/` 안 오래된 gitlink 둘을 지울지).

## 5. 다음 작업 제안

- **084(새 상대 N3 마르치아 — 길드의 시험관, 높이 막기 + 맞받아 찌르기, 결정 2012)**: 계획 번호가 바뀌므로 `/clear` 뒤 "계획 계속 진행해줘". 084b가 그 그림.
- 판 S-L-1에 볼 거리 한 줄 더했다: 38일차부터 산드로, 43일차 페루초가 그림으로 선다 — 의뢰인 페루초가 결투의 페루초와 같은 사람으로 읽히는가.
