# R11x 보고 — 선입력

계획 `docs/plans/R11x-input-buffer.md` v1.1 · 가지 `R11x-input-buffer` · 결정 5319~5327 · 2026-12-15

## 1. 한 일

- 내 예비 동작 · 회수 · 걸음 중에 누른 W · S · 좌클릭을 칸 하나에 맡아 두었다가 READY가 되면 한 번 쓴다(`scripts/duel/duel_core.gd`). 맡는 시간은 `data/duel_rules.tres`의 `input_buffer_time` 0.3초(0이면 끔 — 클래스 기본은 0).
- 버리는 때: 우클릭을 누름 · 상대 예비 동작의 시작 · 판 끝 · 상한을 넘음. 우클릭(막기 · 패리)은 맡지 않는다. 새 이벤트 · 기록 키 0, HUD · 장면 0줄.
- 쏘는 자리는 READY가 된 시각의 전이를 다 다룬 뒤 — 결과가 "READY 그 시각의 새 누름"과 이벤트 글자까지 같다(T569).
- 테스트: 새 `tests/input_buffer_tests.gd`(T564~T571), 옛 T12(플레이어 상태표)는 칸을 끈 사본으로(5326 — 기대값 0줄).
- 봇 도구: 봇 cfg 열쇠 `early_press`, 통계 인자 `--early` · `--no-buffer` · `--add-close`, 줄 `buffer,`, 새 걸음 스물(`r11xlace0` · `r11xlace` · `r11xlaceoff` · `r11xwash0` · `r11xwash` · `r11xwashoff` · `r11xlacestep` · `r11xbet` · `r11xc<판>` · `r11xc<판>buf` 열둘), `tests/check.ps1`의 봇 줄 거름에 `buffer`.
- 파일: `scripts/duel/duel_core.gd` · `scripts/duel/duel_rules.gd` · `data/duel_rules.tres` · `tests/input_buffer_tests.gd`(새) · `tests/core_tests.gd` · `tests/duel_bots.gd` · `tests/event_digest.gd` · `tests/golden/event_digest.txt` · `tests/duel_stats.gd` · `tests/run_duel_stats.ps1` · `tests/verify.ps1` · `tests/check.ps1` · `tests/run_tests.gd` · `tests/impact.psd1`, 문서(`docs/rules/duel.md` · `CLAUDE.md` 3장 · DECISIONS · BACKLOG · PROGRESS · HANDOFF · 이 보고서).
- 커밋: 계획 `976a436` · C1 `629f7dc` · C2 `0bc1529` · C3(문서). push 안 함, 공용(`main`)에 안 듦.
- 검토 2회: 1회차 design APPROVE · tech REVISE(T1 봇 `early` 손의 꺼내기 · 막기, T2 T569의 견줌 쪽) → 메인이 통과 조건대로 고침(v1.1) → 2회차 tech APPROVE(design은 이전 승인 유지).

## 2. 확인

- 작업 0: 바탕 check OK `k1-1246dfe`(봇 여섯). Grep 가름 — 봇 · 이벤트 골든 · 걷기 · 대본에 READY 밖 누름이 없다(거르지 않는 자리는 시험 cfg `attack_at`과 밀치기를 막은 뒤의 받아치기 하나 — 0.45초 앞이라 상한 밖). **갈림 가**.
- C1 check OK `k1-1168cb2`: tests 전부 PASS(T564~T571 · T113 · T213~T220 포함), 걸음 · 상대 찍기 57 · 패턴 125 · UI 162 · 걷기 골든 42 · 100 same, 옛 봇 여섯(`washx` · `betx` · `r11blace` · `r11blacestep` · `pairhat` · `ugobet`) same. 첫 check의 FAIL은 T12(예상한 갈림)와 새 시험의 통과 반환값 꼴("OK"가 아니라 빈 글) — 고친 뒤 통과.
- 이벤트 골든: `duel_rules.tres`의 해시가 `data_sha` 칸에 들어 한 번 다시 썼다(`RESULT: OK (EVENT DIGEST WRITTEN 56)`). 경로 · 단 · 봇 · `digest` · `count` 다섯 칸이 바탕과 글자까지 같고 `INFO buffer` 줄 0.
- C2 check OK `k1-a0e5bf6`. 봇 60판:

| 문 | 결과 |
|---|---|
| ⓐ 섣부른 공격이 줄지 않음 | 공격당 섣부름 `r11xlace` 0.000 = `r11xlaceoff` 0.000, `r11xwash` 0.000 = `r11xwashoff` 0.000 — 안 |
| ⓑ 판 길이 | 선입력 손의 걸음 47.7~68.5초 · 시간 끝 0 — 안. 견줌용 두 문 걸음(`r11xchat` · `r11xchand` · `r11xchive` · `r11xcgown`)은 시간 끝 50~56/60 — 선입력 전의 옛 손이 상단 밀착 마무리를 못 하는 R09f-2의 꼴 그대로 |
| ⓒ R11b의 띠 | `r11xlace` 감점이 든 판 60(≥ 30) · 평균 충족도 52.5 · 66.0초(옛 줄과 같음), `r11xlacestep` 100점 60 · 감점 0 · 47.8초(옛 48.3초) — 안 |
| ⓓ R11a · R10d의 띠 | `r11xwash` = `washx`(감점 판 57 · 68.3초), `r11xbet` = `betx`(100점 35 · 감점 판 25 · 49.8초 — 종을 지킨 몫 58%, 띠 40~70% 안) |
| ⓔ 버려진 수 | 맡기 전 판당 1.00(`lace_1`) · 0.95(`washer_ledger`) → 맡은 뒤 0 · 0. `tell` · `guard` · `expired` 0 |
| ⓕ 상단 밀착 마무리 | `pair_hatter` 100점 4 → 60(48.3초) · `bet_hand` 3 → 60(66.7초) · `draper_gown` 1 → 60(68.5초) — 선다. `dyers_2`(39 → 39) · `easter_feud`(47 → 47)는 그대로, `hive_pipe`는 본 조건 0점이라 못 잼 |

- 확인 못 한 것: 창에서의 손맛 · 실제 입력(판 R15 ⑤). `-Full -Long`은 안 돌림(계획 번호가 안 바뀜 — R11d에서).

## 3. 계획과 다르게 한 것

1. 봇 cfg 열쇠 이름을 `early`에서 `early_press`로 — `"early"`가 맞받음 값과 통계 칸에 이미 쓰인다(작업 0-1). 통계 인자는 `--early` 그대로.
2. 쏘는 자리를 "그 전이를 다룬 반복의 끝"에서 "그 시각의 전이를 다 다룬 뒤"로(v1.1, tech 비차단을 받음) — 같은 시각의 시간 끝 · 엉킴 가득과의 겹침이 없어졌다.
3. 문 ⓐ의 1차 견줌을 같은 손의 켜짐 · 끔 짝으로(v1.1, design 비차단).
4. 봇의 미리 누름은 걸음 · 공격만이고 돌아오는 W는 옛 길 그대로다. 한 상태에서 한 번만 시도한다(칸이 꺼진 판에서 `refused`가 tick마다 오르지 않게).
5. 맡은 입력을 쏜 순간 READY가 아니게 됐으면(같은 시각의 엉킴 가득이 밀쳐 냄) 그 누름이 다시 칸에 들어가 낡는다 — `used`는 1 오른다. 결과는 새 누름과 같다(이벤트 없음).
6. T570 ③은 단 1 · `first_blood` 줄만 견준다(이름에 적음).
7. `tests/check.ps1`의 봇 줄 거름에 `buffer`를 더했다(계획의 고칠 파일에 없던 한 줄 — 줄이 캐시 기록에 안 남아서).
8. 모르는 손 봇은 미리 누를 것이 판당 하나뿐이라 ⓔ의 띠가 얇다(BACKLOG R11x-5).

## 4. 사용자가 결정할 것

없음. 알릴 것:

- 상단 밀착 마무리가 `pair_hatter` · `bet_hand` · `draper_gown`에서 선다 — 얹을지는 R11c(덤 늘리기) · 판 R15에서 묻는다(BACKLOG R09f-2).
- 판 R15 ⑤에 넘긴 손맛 물음: ㄱ. 회수 끝 · 걸음 중의 W · 좌클릭이 씹히지 않았나 ㄴ. 예비 동작을 보고 기다리는 손이 그대로였나 ㄷ. 상대 예비 동작이 시작되어 미리 누른 것이 사라졌을 때 억울했나 ㄹ. 미리 누른 공격이 늦게 · 제멋대로 나간 것 같았나(그렇다면 내 칼 쪽 표시 — R11x-2) ㅁ. 무너뜨린 뒤 붙어 끝내기가 한 손으로 이어졌나.
- 지금 바로 해 보려면 `play.ps1`(작업 폴더 `C:\godot\bravi-r02b`).

## 5. 다음 작업 제안

R11r(판 R14의 고침 — 5296 날이 갈수록 어렵게 · 5297 사연만으로 조건을 전부 · 5298 13 · 15일차를 다르게) → R11c(덤 늘리기) → R11d(점검 · `-Full -Long` · 공용) → 판 R15.
