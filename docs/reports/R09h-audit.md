# 보고서 R09h — 둘째 묶음 점검 (2026-12-13)

계획 `docs/plans/R09h-audit.md` v2(검토 1회차 tech APPROVE · design REVISE D1~D3 → v2 design APPROVE). 가지 `R09h-audit`, 바탕 `R09g-swap-main` bfdd2f7. 문서만 — 코드 · 데이터 · 테스트 · 도구 0줄.

## 1. 한 일

- **점검표**(계획 1절, 결정 5198): 로드맵 `docs/plans/R09-second-bundle-roadmap.md`의 스물일곱 줄 — 닿음 21 · 닫음 2 · 남음 4.
  - 닫음 둘: 로드맵의 R09e2(장기 꺾기 — 판 R9-0-1이 가라 서지 않음) · 무결(예비로만, 쓰인 판 0).
  - 남음 넷: 새 조건 후보 D · F · G · H(R09h-2) · 스토리와 합칠 때의 겹침(R09g-5) · 게이지 판의 덧조건(R08e-5) · 박수 소리 임시(R09h-1).
- **바꾼 판**: 둘째 묶음의 열 판 = 로드맵 4절 표의 여덟 + 더한 둘(`veteran_1` · `dance_beat`), 뺀 둘(`pair_hatter` · `bet_hand`). 같은 판 32 → 24(로드맵의 어림 22와 다른 까닭은 5198). 첫 묶음까지 치면 R08e 덧조건 여덟 · R08f 본 조건 일곱 · R09 열이고 서로 겹치지 않는다.
- **규칙 문서**(결정 5200): `docs/rules/commissions.md` 여섯 곳(D1~D6), `CLAUDE.md` 4장 요약 줄의 묶음 표시 · 9장 ② 줄. `duel.md` · `day-and-reputation.md`는 어긋남 0.
- **BACKLOG**(결정 5201): 열린 줄 서른일곱 — 닫음 18 · 판 R11로 7 · 그대로 11(셋에 덧붙임) · 스토리 알림 1. 새 절과 새 줄 R09h-1~3.
- **R09f-5**(결정 5199): 한 날에 덧조건 판 둘은 12일차뿐, 바꾼 판이 앞 셋에 둘인 날은 19 · 21 · 49일차(손에 따라 42일차) — 받아들임.
- **판 R11**(결정 5202): `docs/HANDOFF_BOARDS.md` — 꼭 볼 판 열 · 덤 셋 · 물음 열셋 · 곁 여섯.
- **스토리 갈래 알림**(결정 5203): HANDOFF의 흩어진 알림을 한 블록으로, 옛 알림 ④를 바로잡음.

바뀐 파일: `CLAUDE.md` · `docs/rules/commissions.md` · `docs/BACKLOG.md` · `docs/HANDOFF_BOARDS.md` · `docs/DECISIONS.md` · `docs/PROGRESS.md` · `docs/HANDOFF.md` · `docs/HANDOFF_HISTORY.md` · `docs/plans/R09-second-bundle-roadmap.md` · `docs/plans/R09h-audit.md`(새) · 이 보고서(새).

## 2. 확인한 것 / 못 한 것

- `tests/check.ps1 -Turn r09h -Budget 450`: 결과는 아래 "확인 줄".
- Grep으로 본 것: G2(23일차의 `bet_head`는 일곱째 — 뺌, 42일차는 둘째 — 남김) · G3(R09의 열은 `R08E_FILES` · `R08F_SWAPPED`에 없음) · G4("맞음" 금지 `kind = 2`를 쓰는 의뢰 0 — 고칠 것 없음) · G5(⑩ 세관 검사관 코르넬리아, 덤 ⓒ의 상대 07 굴리엘모). BACKLOG의 취소선 없는 `^- R09` 줄 21(계획의 기대와 같음).
- 못 한 것: 판 R11의 쪽 · 줄은 파일 차례로 센 것이고 창에서 맞춰 보지 않았다. 바꾼 열 판의 손맛은 봇으로만 봤다(판 R11).

확인 줄: `CHECK: OK`(2026-12-13, 열쇠 k1-1227b03 — 바뀐 열 경로 모두 문서라 고른 테스트 0 · Godot 0회).

## 3. 계획과 다르게 한 것

- 5199의 날에서 23일차를 뺐다(G2 — 계획이 메인에게 넘긴 가름).
- 판 R11의 켜는 길을 `C:/godot/bravi/play.ps1`(main)로 적었다 — 둘째 묶음이 main에 들어 있다.
- G1은 보고서 R09g 2번의 수(같은 판 24)를 그대로 썼다.

## 4. 사용자가 결정해야 할 것

- **끝 물음**(선택창): 판 R11 먼저 / 셋째 묶음 / 닫음. → **답(2026-12-13, 결정 5205): 판 R11 먼저.**
- 판 R11의 물음 열셋 — 판을 해 본 뒤.

## 5. 다음 작업 제안

끝 물음의 답대로: 판 R11(사용자가 해 본 뒤 고칠 거리가 나오면 덧계획 하나) / 셋째 묶음(새 로드맵 — 후보는 BACKLOG R09h-2) / 닫음(규칙 갈래를 닫고 스토리 갈래만).
