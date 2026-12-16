# 계획 116b 보고서 — 의뢰인 그림 둘: 노프리 · 카탈도

- 계획: `docs/plans/116b-nofri-cataldo-portraits.md` v1.1. 검토 2회 — 1회차 tech REVISE(T1 — 파스콰 그림 줄의 출처가 C0m이 아니라 C0) → 메인이 v1.1 → 2회차 tech APPROVE, design 해당 없음(의뢰인 그림만). 라운드 수 2. 최종 판정: APPROVE.
- 날짜: 2026-12-16. 작업 폴더 `C:\godot\bravi-arttools`, 가지 `art-116b`(`art-114b` a0f1757에서 냄, 뼈대 `story-116` ff4034f를 받음 — 합침 3569c90). 결정 8258~8284, 새 테스트 ID 없음.
- 커밋: C0m `3569c90`(합침 — 충돌 일곱) · C0 `b938eb2`(합침 뒤 T167 ① — `pasqua_shelf.tres`에 `pasqua.png` 한 줄) · C0p `a7ccb79`(계획 v1.1) · C1 `9f7b1d5`(견본 · 명세 · 바이블 · 프롬프트 둘) · C1b `9ae07e4` · C1c `20e3b07`(카탈도 다시 그리기 프롬프트) · C2 `e09878c`(그림 · 감은 눈 장 · 데이터 · 테스트 · 기록) · C3(문서).

## 1. 한 일

- **의뢰인 그림 둘**(37 → 39, `assets/art/clients/`): 노프리(`vineyard_1` · `vineyard_3` · `vineyard_4`, `nofri.png`) · 카탈도(`ferry_1` · `ferry_2` · `ferry_4`, `cataldo.png`). 116이 `NO_PORTRAIT`에 넣었던 여섯을 비움(`NO_PORTRAIT` 7 → 1, 남은 것은 `rite_lamberto` — 109b2의 몫).
- 노프리: 마른 늙은 포도밭 소작인, 짧게 친 희끗한 머리, 맨살 위 흙 붉은 갈색 조끼(`#8C6257` — 색 규칙 예외, 사용자 판 116b-S0 ①), 어깨에 멘 삽과 물꼬 판자, 표정 새 줄 "머뭇거림". 카탈도: 어깨 넓은 나루 뱃사공, 짙은 곱슬머리 · 짧은 수염 · 맨 팔, 물빛 청록 웃옷(`#50736F`), 비스듬한 삿대와 허리의 삯 주머니, 표정 새 줄 "따짐".
- 생성 4 / 상한 4(노프리 1 · 카탈도 3 — 주머니가 카운터 윗선 아래라 두 번 다시 그림). `gpt-6.2-sol` · `high` · read-only, 설정 해시 같음. 칠 옮김 둘(0장): 노프리 `936355:8C6257;805246:77534A`, 카탈도 `4D6B66:50736F;405954:43605D`.
- 감은 눈 장 둘(`blink/`, 둘 다 "붙임" · 굵기 6): `BLINK_BOXES` 24 → 26. 의뢰인 찍기 표 31 → 33.
- 변경한 파일: `assets/art/clients/nofri.png` · `cataldo.png` · `blink/` 둘 + `.import` · `assets/MANIFEST.md` · 의뢰 여섯 `data/commissions/chains/vineyard_1 · 3 · 4.tres` · `ferry_1 · 2 · 4.tres`(각 세 줄) · `data/commissions/variants/pasqua_shelf.tres`(C0, 한 줄) · `tests/counter_art_tests.gd` · `tests/ambient_motion_tests.gd` · `tests/client_shots.gd` · `tests/run_client_shots.ps1` · `docs/style/`(명세 · GENERATION · prompts · samples · basis · tools 덮개 · `act2-faces.md` 259 · 282행 끝) · `docs/STYLE_BIBLE.md`.
- 문서(C3): `docs/DECISIONS.md`(계획 116b 절 8258~8284) · 이 보고서 · `docs/HANDOFF_BOARDS.md`(판 116b-S0를 114b 절 안에서 제자리로 옮김 + 판 116b) · `docs/BACKLOG.md`(116b-1~6) · `docs/STYLE_BIBLE.md`(4절 의뢰인 문단 · 13.8 둘) · `docs/PROGRESS.md` · `docs/HANDOFF.md` · `docs/HANDOFF_HISTORY.md`. `scripts/` · 일정 · 사연 글 · 골든 0줄. `CLAUDE.md` · 로드맵 097은 0줄(합칠 때 — BACKLOG 116b-1).

## 2. 직접 실행해서 확인한 것 / 확인 못 한 것

| 확인 | 결과 |
|---|---|
| 판 S0(스케치, 사용자 선택창) | ① 노프리 조끼 (가) 흙 붉은 갈색 · 규칙 예외 ② 카탈도 청록 ③ 이대로 |
| 판 S1 노프리 | 첫 장 통과 → 칠 옮김 → 눈 통과 |
| 판 S1 · S1b · S1c 카탈도 | 첫 장 주머니 y 604~620 > 590 · 눈썹 높이 차 0.060 Fh, 둘째 장 주머니 약 620 · 구멍 하나, 셋째 장 주머니 y 562 · 구멍 0 · 눈썹 높이 차 0.032 — 통과 |
| 감은 눈 W1 · W2 | 둘 다 붙임, `-Verify` 세 값 0 |
| `check.ps1 -Full` | OK k1-75627a0 — tests ALL PASS(A 118 · B 137 · C 157 · D 95 · S1 5 · S2 4), 스모크, 카운터 23, 걷기 골든 42 · 100 same, 상대 57, 패턴 167, UI 199. 합친 바탕의 check는 k1-015aede |

확인 못 한 것: 창 찍기 `run_client_shots.ps1 -Shots`(33장)와 S5 playtester의 눈 확인(BACKLOG 116b-6) · 손으로 한 플레이 · 깜빡임의 움직이는 모습.

## 3. 설계 문서와 다르게 구현한 부분과 이유

- 카탈도가 다시 그리기 둘을 다 써 셋째 장으로 받았다(8259 "사람과 상관없이 쓴다" 안 — 119b의 몫은 안 당김).
- 판 116b용 별도 HTML을 만들지 않고 띄운 `board-S0.html` · `board-S1c.html`을 판의 장으로 썼다(8283).
- 표정 줄 수는 바이블 46 + 명세 1 = 47에 새 둘(계획의 어림 48은 틀림 — 8276, BACKLOG 116b-5).
- 도구 사본의 사람별 표지 구역을 새로 짰다(`%TEMP%\bravi-116b\boards-s1-116b.ps1` — BACKLOG 116b-4).
- 합침 충돌 일곱의 풀이: 문서 넷은 양쪽 다 남김, `counter_art_tests.gd` · `impact.psd1`은 양쪽을 다 실음, 이벤트 골든은 뼈대 줄에 상대 15~18의 `data_sha`만 셸로 다시 셈(8277).
- 판 116b-S0를 C1이 HANDOFF_BOARDS의 114b 절 한가운데에 넣은 것을 C3에서 114b 절 뒤로 옮겼다.

## 4. 사용자가 결정해야 할 것

- **꼭 정할 것 없음**(위임 묶음 — 8258~8273은 메인이 대신 고름 · 임시, ①만 사용자가 골랐다).
- **판 116b**(`%TEMP%\bravi-116b\board-S1c.html` · `board-S0.html`): 막지 않음, 기본값 모두 "이대로". 물음 다섯 — ① 노프리의 색(규칙 예외) ② 카탈도의 색 ③ 얼굴 · 소품 ④ 갈림 ⑤ 눈 높이 · 감은 눈. 반대하면 의뢰인 몫이 0이라(남은 4는 119b) 칠 옮김이면 덧계획 116b2, 그림이면 몫을 늘릴지 사용자가 정한다.
- **색 규칙을 좁힐지**(BACKLOG 116b-n) — 119b 앞 · 3막 앞. 노프리가 규칙 6개에 걸린 예외다.
- 막지 않는 볼 거리: 블라인드가 카탈도를 "짐꾼 · 대장장이 · 부두 일꾼"으로 읽음 · 눈썹과 눈 사이 약 0.13 Fh · 팔 두꺼움 · 노프리 삽날이 삽 · 국자 사이 · 표정이 침울(BACKLOG 116b-2).

## 5. 다음 작업 제안

- 다음은 사용자가 고른다: 109b2(`rite_lamberto` — 람베르토의 의뢰인 그림) · 119b(뼈대 119 뒤 — 시작 가능, 남은 의뢰인 몫 4) · 114b2 · 109b4 · G06b.
- 119b의 색: 갈색 띠(0~40°)와 청록(169~178°)이 찼다. 노프리의 예외로 갈색 칸은 규칙을 만족하는 점이 더 없다 — 119b 앞에 규칙을 좁힐지 먼저 정한다(116b-n).
- 뼈대가 `art-116b`를 합칠 때: 결정 8284 · BACKLOG 116b-1 — `art-116b`는 `art-114b`와 `story-116`까지를 통째로 담는다. `CLAUDE.md` 9장 · 로드맵 097의 116 줄과 385행 · BACKLOG 116c-2의 닫기는 합칠 때 단다.

## 검토 라운드

라운드 수 2 · 1회차 tech REVISE(T1) · 2회차 tech APPROVE · design 해당 없음.
