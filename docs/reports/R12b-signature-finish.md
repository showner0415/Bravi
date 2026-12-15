# 보고서 R12b — 장기 뒤에 끝내기 (2026-12-15)

계획 `docs/plans/R12b-signature-finish.md` v2 · 가지 `R12b-signature-finish`(`R12a-tidy` 위) · 결정 5380~5391 · 커밋 계획 3e6579a → C1 73c921a → C2 0f85703 → C2b fc2154b

## 1. 한 일

새 덧조건 하나와 시험 판 셋. 판정 · 뇌 · 이벤트 파일(`duel_core.gd` · `opponent_brain.gd` · `duel_record.gd`) 0줄.

- `scripts/commission/signature_finish_condition.gd`(새) · `commission_condition.gd`(갈고리 `finish_warning`) · `scripts/duel/duel_hud.gd`(`modifier_warning` 두 줄).
- 시험 판 셋 `data/trials/r12b_sig_baker.tres`(레안드로 × 07 굴리엘모) · `r12b_sig_beat.tres`(오르솔라 × 05 아고스티노) · `r12b_sig_cover.tres`(가스파로 × 08 코르넬리아).
- 시험: `tests/signature_finish_tests.gd`(새, T577~T581) · `run_tests.gd` · `score_script_tests.gd`(T490 197줄 · `KIND_COUNT` 13) · `story_words_tests.gd`(`SIG_WORDS` · `SIG_COLOR_WORDS`) · `pool_mod_tests.gd` · `meter_mod_tests.gd`.
- 도구: `tests/duel_bots.gd`(cfg `signature_finish`) · `duel_stats.gd` · `run_duel_stats.ps1` · `verify.ps1`(걸음 여섯) · `impact.psd1` · `ui_shots.gd`(장 둘 `counter-sig-trial` · `duel-sig-out`).
- 문서: `docs/DECISIONS.md`(5380~5391) · `docs/rules/commissions.md` · `docs/rules/duel.md` · `docs/BACKLOG.md`(R12b-1~6) · `docs/PROGRESS.md` · `docs/HANDOFF.md` · `docs/HANDOFF_BOARDS.md`(판 R16) · 이 보고서.

## 2. 확인한 것 / 못 한 것

- `tests\check.ps1 -Turn rules -Budget 450` OK, 열쇠 `k1-10b6a31` — tests A~D ALL PASS(T577~T581 · T490 197줄 포함), 걷기 골든 42 · 100 same, 상대 찍기 57 · 패턴 125 same, UI 168(달라진 장은 새 장 둘뿐, `select`는 same). C1의 check도 ALL PASS(`k1-c90542e`).
- 봇 문(60판씩): 1차 모르는 손 감점 판 07 28 · 03 15 · 08 30(문 30 미달 둘), 03 → 05 갈음 뒤 2차 07 28 · 05 40 · 08 30. 아는 손 100점 60 · 60 · 60(감점 판 0), 아는 손 평균 69.8 · 55.7 · 80.1초(모르는 손 63.2 · 43.0 · 72.1초).
- UI 장 둘의 눈 판정: 통과(sonnet 눈 판정 — 말풍선 · 조건 줄 · 덧말 "장기 밖의 무너짐 — 끝내면 -30"이 칸 안, 겹침 없음. 결투 화면 조건 패널에서 "-30"만 셋째 줄로 떨어짐 — 사소. 장은 `docs/reports/boards/R16/`)
- 못 한 것: 창에서 직접 해 보기(판 R16에서 사용자가), `-Full -Long`(묶음의 것은 R12f).

## 3. 설계 문서와 다르게 구현한 부분과 이유

1. 시험 상대 03 로렌초 → 05 아고스티노(모르는 손 감점 판 15/60 미달, 사용자 "로렌초만 바꾼다", 5389 · 5390). 의뢰인은 오르솔라, `SIG_WORDS`에 `opponent_05: ["엇박"]`, `SIG_COLOR_WORDS`는 빈 표.
2. `verify.ps1`의 출력 필터 줄에도 걸음 여섯을 넣었다(계획에 없던 셋째 자리).
3. T490의 짓기 도우미 `_sig_gap` · `_sig_finish`를 새로 뒀다(기존 `_gap`은 인자 차례가 다름).
4. `_spares_topple(aim, ignore_sig := false)` 한 꼴(tech 2회차 제안).
5. `select` 장은 diff가 아니었다 — 찍기 기록이 연습 화면의 쪽 글을 싣지 않는다(BACKLOG R12b-6).
6. `SIG_VARIANT_EXEMPT`는 빔(T579가 지금 데이터에서 걸린 것 0). 07의 28/60은 문에 2판 모자라지만 오차 범위로 그대로(5389).

## 4. 사용자가 결정할 것

판 R15(넷째 묶음 진짜 판 일곱)와 판 R16(장기 뒤에 끝내기 — `docs/HANDOFF_BOARDS.md`)을 해 보고 답하기. 메인은 대신 고르지 않는다. R12c(진짜 판)는 둘 다 온 뒤에 선다.

## 5. 다음 작업 제안

"판 R15 해 봤어" · "판 R16 해 봤어" → 선택창으로 R15 → R16 차례로 묻고, 답에 따라 R12r(손질) → R12c(진짜 판 고름). 번호 자리는 결정 5392~ · T582~. 묶음의 `-Full -Long`과 공용 · main에 넣기는 R12f.
