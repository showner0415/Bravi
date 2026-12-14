# R11b 보고 — 차례 + 밀착의 진짜 판 `lace_1`

계획 `docs/plans/R11b-sequence-close.md` v1.1 · 가지 `R11b-sequence-close` · 결정 5312~5318 · 2026-12-15

## 1. 한 일

- 연계 ⑥ 36일차 `data/commissions/chains/lace_1.tres`(의뢰인 멋쟁이 로렌초 · 상대 08 코르넬리아 6단)를 본 조건 차례(칼 든 팔 스침 → 다리 유효타, 감점 25 · 50 · 30) + 덧조건 밀착에서 끝내기 -30으로 바꿨다(5312).
- 사연 둘째 문단 110자에 조건 셋("먼저 칼 든 팔을 스치고" · "다리를 베" · "코앞")을 담았다. 반쯤(38자) · 못 해냄(32자) 한마디를 고쳤고 첫 문단 · 해냄 · 거절 · 값 · 플래그는 그대로다(5313).
- 테스트: T490 대본 줄 넷(`ROW_COUNT` 175), 새 T563(`tests/pool_mod_tests.gd` — `R11B_FILES` · `R11B_KEEP`), UI 장 `counter-lace-seq`(162장), 봇 걸음 `r11blace` · `r11blacestep`(`tests/verify.ps1`).
- 파일: `data/commissions/chains/lace_1.tres` · `tests/score_script_tests.gd` · `tests/pool_mod_tests.gd` · `tests/swap_tests.gd` · `tests/overlay_tests.gd` · `tests/ui_shots.gd` · `tests/run_ui_shots.ps1` · `tests/impact.psd1` · `tests/verify.ps1` · 문서(`docs/DECISIONS.md` · `docs/rules/commissions.md` · `docs/BACKLOG.md` · `docs/PROGRESS.md` · `docs/HANDOFF.md` · `docs/HANDOFF_HISTORY.md` · `CLAUDE.md` · 이 보고서).
- 커밋: 계획 `c175688` · 판 R14 닫음 `aeb5a72` · C1 `5b3ea24` · C2 `53ac586` · C3(문서). push 안 함, 공용(`main`)에 안 듦.

## 2. 확인

- 작업 0-3 바탕 OK `k1-221a710`(코르넬리아 붙음 중하단 0.14초 ≥ 0.10 — 계획의 어림 0.19와 다름, 붙음 상단 -0.02 · 쪽 평균 넘김 1.996 · 옛 `lace1` 100점 60/60).
- C1 check OK `k1-6beb84d`(첫 check는 FAIL — T526 · T523의 지킴 표, 고친 뒤 tests 전부 PASS · 골든 same · UI 162 OK). counterfit `counter-lace-seq` 830x440 · 글 바닥 494(옛 판과 같음, 한도에 닿음) · 쪽 평균 넘김 1.988 · T563 문단 길이 144 · 110 · 결투 화면 3줄 · 카운터 2줄 · 밀착 판 3. 카운터 장 눈 판정(sonnet) 다섯 항목 통과.
- C2 check OK `k1-1246dfe` · `-Long` OK(걷기 골든 42 · 100 same, 500 · 3000 OK).
- 봇 60판(5315의 문 ⓐ~ⓔ 모두 안): `r11blace`(모르는 손, `lace1`과 `stat,` 줄 글자까지 같음) 감점이 든 판 60 · 100점 0 · 부분 60 · 평균 충족도 52.5 · 본 조건 평균 82.5 · 평균 66.0초 · 조건 종료 60. `r11blacestep`(아는 손) 100점 60 · 감점이 든 판 0 · 평균 48.3초 · 조건 종료 60 · 맞음 0.
- 확인 못 한 것: 창에서의 손맛 · 실제 입력(판 R15의 몫). `-Full`은 안 돌림(계획 번호가 안 바뀜).

## 3. 계획과 다르게 한 것

1. 지킴 테스트 둘(T526 `tests/swap_tests.gd` "표에 없는데 차례 · 끌어내기 조건이 있다" · T523 `tests/overlay_tests.gd` "표에 없는데 덧조건이 있다")이 걸려 두 표의 허용에 `PoolSwap.R11B_FILES`를 더했다(계획의 고칠 파일 목록에 없던 두 파일).
2. `tests/verify.ps1` 332행 주석은 고칠 글이 없어 30행 주석만 고쳤다.
3. `tests/impact.psd1`에 봇 이름 표가 없어 봇 줄은 더하지 않았다.
4. 붙음 중하단 여유는 어림 0.19초가 아니라 실측 0.14초였다(문 ≥ 0.10 안).

## 4. 사용자가 결정할 것

없음. 알릴 것 둘:

- 밀착 판이 36일차 앞 셋에 둘 선다(`veteran_1` + `lace_1`, 5316 — design 검토가 사다리로 받아들임).
- 이 계획 도중 판 R14의 답이 왔다(결정 5295~5299): 값은 그대로 · 날이 갈수록 어렵게 · 사연만으로 조건을 전부 · 13 · 15일차는 비슷한 느낌을 달리 · 덤을 늘림. 그래서 다음 차례가 R11x → R11r → R11c → R11d → 판 R15로 섰다.

## 5. 다음 작업

R11x(선입력 — 5304). planner부터, 봇 띠 `washx` · `betx` · `r11blace` · `r11blacestep`을 다시 잰다. 이어 R11r(5296 난이도의 길 · 5297 기존 의뢰 사연 훑기 · 5298) → R11c(덤 늘리기) → R11d(점검) → 판 R15.

검토 2회 · 최종 APPROVE.
