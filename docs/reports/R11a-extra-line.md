# 보고서 R11a — 카운터 덤 글 한 줄 + 넬라 판의 덤 (2026-12-15)

계획 `docs/plans/R11a-extra-line.md` v1.2 · 가지 `R11a-extra-line` · 결정 5300~5311(5300~5304는 로드맵 R11의 줄을 옮긴 것, 5295~5299는 판 R14의 답 몫으로 비움) · 검토 2회(아래 "검토 라운드"). push 안 함 · 공용(`main`)에 아직 안 듦.

## 1. 한 일

- **로드맵 `c4f619f`**(가지 `R11-roadmap`) · **계획 `f181628`**(v1.2) — 문서만.
- **작업 0**(깨끗한 나무): 번호 자리 · 스토리 나무와의 겹침 · 바탕 check · 반증의 기준 수를 봤다(2번).
- **C1 `d97abaa`** — 카운터의 덤 글 한 줄과 말풍선 규칙(데이터 0줄):
  - `scripts/commission/counter.gd`: `EXTRA_OFFER = "덤 주문 — %s"`(맡기 전 한 줄), 새 `EXTRA_HELP = "맡으면 %s, 팁 최대 +%d"`(단추 `ExtraOrder`의 도움말 — 맡은 뒤 비움). 5305.
  - `tests/extra_order_tests.gd`: T558 ① 고침, 옛 `_check_bubble` 지움, 새 T562(말풍선의 필요 높이를 글꼴로 셈 · 반증 ⑤). 5306.
- **C2 `dc73687`** — 6일차 넬라 판에 덤 주문:
  - `data/commissions/variants/washer_ledger.tres`(세탁부 넬라, 받아 주기): 덤 "할 수 있다면 다 받은 뒤에도 찌르지는 말아 주세요." — 찌르기 금지(`kind = 0`), 찌를 때마다 -25, 팁 +10. 해냄 "세라피나가 장부를 뒤져도 찌른 데가 없대요." / 놓침 "세라피나가 찌른 자리에 밑줄을 그었대요." `load_steps` 12, 사연 · 반응 줄은 0줄. 5307.
  - `tests/score_script_tests.gd`(T490 네 줄 — `ROW_COUNT` 171), `tests/extra_order_tests.gd`(돈 표 `washer` · T562의 진짜 하루 꼴), `tests/ui_shots.gd` · `tests/run_ui_shots.ps1`(새 장 `counter-washer-taken` — 161장), `tests/verify.ps1`(봇 걸음 `washx` · `washxarm`), `tests/impact.psd1`(`commissions` 규칙 Ui 두 조각). 5308 · 5309.
- **판 R14의 장**: `-Shots`로 창에서 아홉 장을 찍어 `docs/reports/boards/R14/main-ui0/ui/`의 장 다섯을 갈았다(`counter-washer-ledger.png`를 더해 넷 → 다섯). 5310.
- **C3** — 문서: `docs/DECISIONS.md`(5300~5311), `docs/rules/commissions.md`(덤 주문 단락 — 진짜 판 둘 · 말풍선 규칙 · 카운터 한 줄 · 봇 수), `docs/rules/day-and-reputation.md`(덤 주문의 진짜 판 둘), `docs/BACKLOG.md`(R10d-5 · R10b-5 · R10b-1 닫음, R07-5 한 마디, 새 줄 R11a-2 · R11a-3), `docs/HANDOFF_BOARDS.md`(판 R14 — UI 장 다섯 · 켜는 길의 넬라 판 한 줄, 물음 열셋의 글자 0줄), `docs/PROGRESS.md`, `docs/HANDOFF.md`(규칙 갈래 문단 · 스토리 알림 블록), `docs/HANDOFF_HISTORY.md`(앞 문단), `CLAUDE.md` 9장 ②, 이 보고서.

## 2. 직접 실행해서 확인한 것 / 확인 못 한 것

확인한 것(메인이 `tests/check.ps1`을 전경으로):

- 작업 0: 번호 자리 비어 있음(두 나무). 스토리 나무(`C:\godot\bravi-096e2`)는 갈림(2c67248) 뒤 `washer_ledger.tres` · `day_06.tres` · `counter.gd` · `extra_order_tests.gd`를 고치지 않았고, `tests/impact.psd1` · `run_ui_shots.ps1` · `score_script_tests.gd` · `ui_shots.gd` · `verify.ps1`은 그쪽도 고쳤다(합칠 때 겹침). 반증의 기준 수는 캐시 로그에 둘 다 있었다 — `counter-washer-ledger` · `counter-tale-first` 모두 830x459 · 글 바닥 513. 바탕 check OK(문서만 바뀐 트리 — 열쇠 `k1-320fc52`, 바탕은 trusted · 바뀐 경로 17 모두 ignore).
- C1: 첫 check는 **FAIL** — T562 ⑤a의 셈 높이가 -584(`_bubble_need`가 말풍선 둘레를 `panel.size.y − box.size.y`로 쟀는데 헤드리스의 `box.size.y`가 줄바꿈 전의 묵은 값이었다). 메인이 둘레를 `MarginContainer`의 `margin_top + margin_bottom` + 패널 스타일 최소 높이로 세게 고친 뒤 check OK `k1-b7dc370`(tests 전부 PASS · 골든 same · UI 160 OK). 반증 ⑤a: 옛 두 줄 꼴의 셈 459/513 = 기록 459/513(차이 0). T562 ① 여유: `bet_falls` 31px(409/440) · `r10b_blood_stand` 116px · `r10b_hold_no_thrust` 90px.
- C2: check OK `k1-4991f2f` — tests 전부 PASS, 골든 same, UI 161 OK(새 장 하나는 바탕 없음), counterfit 실패 줄 0, godot runs 34(6분 6초 한 부름). T562: 넬라 판 맡기 전 · 맡은 뒤 435/440 · 글 바닥 489/494 — **여유 5px**(6일차 · 7일차 꼴 같음). 반증 ⑤b: 셈 459/513 = 기록.
- T490 네 줄: 덤 안 맡고 찔러 끝냄 100 · 받고 베어 끝냄 100 · 받고 찔러 끝냄 75 · 받고 헛찌르고 찔러 끝냄 50. 돈 표 `washer`: plain [60,70,62,25] · haggle [72,82,44,26].
- 봇 60판(5308의 문 — 모두 안):
  - `ledger`(덤 없음): 100점 57 · 0점 3 · 평균 68.3초 · 끝 {조건 종료 57, 패배 3}.
  - `washx`(덤 맡음 · 모르는 손): 감점이 든 판 57(> 6) · 덧조건 감점 판당 95.00 · 감점 뒤 100점 0 · 0점 60. `stat,` 줄은 `ledger`와 꼬리표 `,extra`만 다름.
  - `washxarm`(덤 맡음 · 아는 손 `-Counter arm -Finisher arm`): 감점이 든 판 0(≤ 30) · 100점 59 · 부분 0 · 0점 1(100점 + 부분 59 ≥ 57 − 6) · 평균 50.1초 · 끝 {조건 종료 59, 패배 1}.
  - 시간 끝 판 0 · 0.
- 종료 누수 Grep: 0건.
- 창에서 찍은 장 아홉(`-Shots`, check OK): counterfit 실패 0. 판 R14의 장 다섯을 갈았다.
- 눈 판정(새 sonnet 하위 에이전트, 창에서 찍은 여덟 장 — `counter-extra` · `-taken` · `counter-bet-falls` · `counter-washer-ledger` · `-taken` · `-hand` · `counter-tale-first` · `-return`): 모두 통과. 말풍선 글의 넘침 · 잘림 0, 덤 줄은 모두 한 줄, 단추 · 보수 줄과 겹침 0, 깨진 글자 0. 참고 하나 — `counter-tale-return`의 단추 아래 안내 두 줄("이 일은 돌려보내면 다시 오지 않는다" · "다치면 오늘 결투가 하나 준다")이 거의 맞닿는다(겹치지는 않음, 이 계획이 건드린 자리가 아님 — BACKLOG R11a-4).

확인 못 한 것:

- 단추 도움말이 창에서 마우스를 올렸을 때 실제로 뜨는 모습 — 테스트는 `tooltip_text` 값만 본다.
- 손맛(진짜 하루에서 넬라의 덤을 고르고 찌르지 않고 받아 주는 판) — 사용자, 판 R14 · R15.
- `-Full`은 돌리지 않았다(계획 번호가 안 바뀜 — 묶음의 `-Full -Long`은 R11d의 몫).

## 3. 설계 문서와 다르게 구현한 부분과 이유

- **T562의 둘레 셈을 고쳤다**(C1). 계획의 식(배치 뒤 말풍선 높이 − 상자 높이)은 헤드리스에서 상자 높이가 묵은 값이라 음수를 냈다. 둘레를 여백 + 패널 스타일 최소 높이로 센다. 위험 R2의 "식을 한 번 손봄"에 들지 않는다 — 줄 높이 식이 아니라 둘레의 버그이고, 기준 수에 맞춘 것이 아니다(고친 뒤 반증의 차이 0).
- **바탕의 열쇠가 계획과 달랐다** — 계획은 `k1-22961da`를 적었고 실제는 `k1-320fc52`(문서만 바뀐 트리, 바탕은 trusted).
- `_money`에 플래그 한 줄은 넣지 않았다 — 필요 없었다(T556 ⑩ PASS).
- 반증 ⑤b는 6일차에만 — 7일차의 옛 수는 기록에 없어 한도 문만 둔다.
- `R10D_TALE_*` 상수는 따로 두지 않았다(같은 값).
- 문서(C3): 5300~5304는 로드맵의 글자 그대로 옮겼다. `commissions.md`의 넷째 고침(봇 띠 줄)에는 잰 수를 적었다.

## 4. 사용자가 결정해야 할 것

새로 물을 것은 없다(W2 · W3 · W4 모두 안 터짐 — design 검토가 W3을 차단으로 보지 않았다). 알림 셋(답은 필요 없음):

1. **넬라 판은 6일차다** — 4일차 저장에서 이틀이면 진짜 하루의 덤을 본다. 판 R14의 덤 물음(R14-6 · 8 · 9)을 이 판으로도 답할 수 있다.
2. **덤을 맡고 평소처럼 찌르면 찌를 때마다 -25다** — 봇의 모르는 손은 60판 모두 0점이었다. 감점 25가 센지는 판에서 봐 달라(BACKLOG R11a-3).
3. **선입력 R11x를 판 R14 뒤로 옮긴 것은 메인이 대신 골랐다**(5304) — 반대면 말해 달라.

판 R14(`docs/HANDOFF_BOARDS.md`)는 열린 채다 — "판 R14 해 봤어"라 하면 선택창으로 묻는다.

## 5. 다음 작업 제안

- **R11b**(차례 + 밀착에서 끝내기의 진짜 판 — 36일차 `chains/lace_1`, 08 코르넬리아 · 다리를 '칼 든 팔 스침 → 다리 유효타' 차례 + 밀착 끝내기로). 작업 0이 상대가 뛰어들지 않는지 확인, 검토는 둘 다, 연계 ⑥의 판이라 스토리 세션에 알린다.
- 그 뒤 판 R14 앞에서 멈춘다(5303) → R11x(선입력) → R11r · R11c(답에 따라) → R11d → 판 R15.
- 스토리 세션에 알릴 것(HANDOFF의 알림 블록): `washer_ledger.tres`의 덤 칸 · 카운터 덤 글의 꼴 · 테스트 도구 다섯 파일의 겹침 · 새 번호(결정 5300~5311 · T562 · UI 장 161 · T490 `ROW_COUNT` 171).

## 검토 라운드

- 로드맵 R11: 1회차 design REVISE(D1 · D2) · tech REVISE(T1 · T2) → 새 planner가 v1.2 → 2회차 둘 다 APPROVE.
- R11a: 1회차 design REVISE(D1 — 봇의 문) · tech REVISE(T1 — ⑤b의 기준 수) → 메인이 v1.1로 고침 → 2회차 design APPROVE · tech REVISE(신규 T2 — 봇의 문이 읽을 수가 출력에 없음). 통과 조건 (가)를 그대로 반영해 v1.2, 셋째 검토는 없다.
